# DLL 315 (id 0x806A): sidefoodbagGene (objects: sidefoodbagGene)
# text 0x5F0, rodata 0x20, data 0x90, bss 0x0
.include "dll.inc"

dll_header 13, 1, 1
dll_ctor   sidefoodbagGene_ctor
dll_dtor   sidefoodbagGene_dtor
dll_export sidefoodbagGene_setup  # 0
dll_export sidefoodbagGene_control  # 1
dll_export sidefoodbagGene_update  # 2
dll_export sidefoodbagGene_print  # 3
dll_export sidefoodbagGene_free  # 4
dll_export sidefoodbagGene_getModelFlags  # 5
dll_export sidefoodbagGene_getStateSize  # 6
dll_export sidefoodbagGene_hasBag  # 7
dll_export sidefoodbagGene_findNearest  # 8
dll_export sidefoodbagGene_removeThrown  # 9
dll_export sidefoodbagGene_updateSize  # 10
dll_export sidefoodbagGene_addFood  # 11
dll_export sidefoodbagGene_takeFood  # 12
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import dllLoad, 0x14
got_import bitTableSet, 0x18
got_import gDLL_hud, 0x1C
got_func   sidefoodbagGene_updateSize, 0x20
got_func   sidefoodbagGene_takeFood, 0x24
got_func   sidefoodbagGene_addFood, 0x28
got_import dllFree, 0x2C
dll_gp_relocs
    .word sidefoodbagGene_setup
    .word sidefoodbagGene_control
    .word sidefoodbagGene_free
    .word sidefoodbagGene_findNearest
    .word sidefoodbagGene_removeThrown
    .word sidefoodbagGene_updateSize
    .word sidefoodbagGene_addFood
    .word sidefoodbagGene_takeFood
dll_data_relocs
dll_got_end

dll_text

glabel sidefoodbagGene_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel sidefoodbagGene_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel sidefoodbagGene_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a0, 0x30($sp)
/* 0038 */ sw     $a1, 0x34($sp)
/* 003C */ sw     $a2, 0x38($sp)
/* 0040 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0044 */ lw     $t6, 0x30($sp)
/* 0048 */ lw     $t7, 0x0($t7)
/* 004C */ lw     $s0, 0xB8($t6)
/* 0050 */ lw     $t8, 0x0($t7)
/* 0054 */ lw     $t9, 0x74($t8)  # gDLL_gameplay[28]
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ addiu  $a0, $zero, 0x38
/* 0068 */ addiu  $a1, $zero, 0xA
/* 006C */ lw     $t9, GOT_dllLoad($gp)
/* 0070 */ sw     $v0, 0x24($sp)
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lw     $a2, 0x24($sp)
/* 0084 */ sw     $v0, 0x0($s0)
/* 0088 */ sb     $zero, 0x10($s0)
/* 008C */ addiu  $v0, $zero, 0x14
/* 0090 */ or     $a1, $zero, $zero
/* 0094 */ or     $v1, $s0, $zero
/* 0098 */ or     $a0, $s0, $zero
.L9C:
/* 009C */ sw     $zero, 0x14($v1)
/* 00A0 */ sh     $zero, 0x64($a0)
/* 00A4 */ sw     $zero, 0x18($v1)
/* 00A8 */ sh     $zero, 0x66($a0)
/* 00AC */ sw     $zero, 0x1C($v1)
/* 00B0 */ sh     $zero, 0x68($a0)
/* 00B4 */ sw     $zero, 0x20($v1)
/* 00B8 */ addiu  $a1, $a1, 0x4
/* 00BC */ sh     $zero, 0x6A($a0)
/* 00C0 */ addiu  $v1, $v1, 0x10
/* 00C4 */ bne    $a1, $v0, .L9C
/* 00C8 */ addiu  $a0, $a0, 0x8
/* 00CC */ bnez   $a2, .LF0
/* 00D0 */ addiu  $at, $zero, 0x1
/* 00D4 */ addiu  $t0, $zero, 0x9
/* 00D8 */ addiu  $t1, $zero, 0x24
/* 00DC */ addiu  $t2, $zero, 0xA6
/* 00E0 */ sh     $t0, 0x4($s0)
/* 00E4 */ sh     $t1, 0x6($s0)
/* 00E8 */ b      .L10C
/* 00EC */ sh     $t2, 0x8($s0)
.LF0:
/* 00F0 */ bne    $a2, $at, .L10C
/* 00F4 */ addiu  $t3, $zero, 0xAA
/* 00F8 */ addiu  $t4, $zero, 0xF1
/* 00FC */ addiu  $t5, $zero, 0xFE
/* 0100 */ sh     $t3, 0x4($s0)
/* 0104 */ sh     $t4, 0x6($s0)
/* 0108 */ sh     $t5, 0x8($s0)
.L10C:
/* 010C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0110 */ sh     $zero, 0xA($s0)
/* 0114 */ lw     $t6, 0x0($t6)
/* 0118 */ lw     $t7, 0x0($t6)
/* 011C */ lw     $t9, 0xA8($t7)  # gDLL_gameplay[41]
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ sw     $v0, 0xC($s0)
/* 0130 */ addiu  $a0, $zero, 0x200
/* 0134 */ lw     $t9, GOT_bitTableSet($gp)
/* 0138 */ addiu  $a1, $zero, 0x1
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x18($sp)
/* 0148 */ addiu  $a0, $zero, 0x22C
/* 014C */ addiu  $a1, $zero, 0x1
/* 0150 */ lw     $t9, GOT_bitTableSet($gp)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $t8, 0x0($s0)
/* 0160 */ lw     $gp, 0x18($sp)
/* 0164 */ lw     $a0, 0xC($s0)
/* 0168 */ lw     $t0, 0x0($t8)
/* 016C */ lw     $a1, GOT_data($gp)
/* 0170 */ lw     $t9, 0x24($t0)
/* 0174 */ addiu  $a1, $a1, %lo(data_0)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $v0, 0x30($sp)
/* 0184 */ lw     $gp, 0x18($sp)
/* 0188 */ lhu    $t1, 0xB0($v0)
/* 018C */ ori    $t2, $t1, 0x2000
/* 0190 */ sh     $t2, 0xB0($v0)
/* 0194 */ lw     $ra, 0x1C($sp)
/* 0198 */ lw     $s0, 0x14($sp)
/* 019C */ jr     $ra
/* 01A0 */ addiu  $sp, $sp, 0x30

# export 1
glabel sidefoodbagGene_control
/* 01A4 */ lui    $gp, 0x0
/* 01A8 */ ori    $gp, $gp, 0x0
/* 01AC */ nop
/* 01B0 */ addiu  $sp, $sp, -0x48
/* 01B4 */ sw     $s0, 0x18($sp)
/* 01B8 */ lw     $s0, GOT_gDLL_hud($gp)
/* 01BC */ sw     $ra, 0x34($sp)
/* 01C0 */ sw     $gp, 0x30($sp)
/* 01C4 */ sw     $s5, 0x2C($sp)
/* 01C8 */ sw     $s4, 0x28($sp)
/* 01CC */ sw     $s3, 0x24($sp)
/* 01D0 */ sw     $s2, 0x20($sp)
/* 01D4 */ sw     $s1, 0x1C($sp)
/* 01D8 */ sw     $a0, 0x48($sp)
/* 01DC */ lw     $t7, 0x0($s0)
/* 01E0 */ lw     $t6, 0x48($sp)
/* 01E4 */ lw     $a0, GOT_data($gp)
/* 01E8 */ lw     $t8, 0x0($t7)
/* 01EC */ addiu  $a1, $zero, 0x6
/* 01F0 */ lw     $s3, 0xB8($t6)
/* 01F4 */ lw     $t9, 0x24($t8)  # gDLL_hud[8]
/* 01F8 */ addiu  $a0, $a0, %lo(data_78)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $t0, 0x0($s0)
/* 0208 */ lw     $gp, 0x30($sp)
/* 020C */ or     $s4, $v0, $zero
/* 0210 */ lw     $t1, 0x0($t0)
/* 0214 */ lw     $t9, 0x2C($t1)  # gDLL_hud[10]
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ sw     $v0, 0x38($sp)
/* 0228 */ lw     $a0, 0x48($sp)
/* 022C */ lw     $t9, GOT_sidefoodbagGene_updateSize($gp)
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ addiu  $at, $zero, -0x1
/* 023C */ beq    $s4, $at, .L324
/* 0240 */ lw     $gp, 0x30($sp)
/* 0244 */ lw     $s5, GOT_data($gp)
/* 0248 */ or     $s0, $zero, $zero
/* 024C */ addiu  $s2, $zero, 0xA
/* 0250 */ addiu  $s5, $s5, %lo(data_0)
.L254:
/* 0254 */ lw     $t2, 0xC($s3)
/* 0258 */ sll    $t3, $s0, 1
/* 025C */ addu   $t4, $t2, $t3
/* 0260 */ lhu    $v1, 0x78($t4)
/* 0264 */ beql   $v1, $zero, .L328
/* 0268 */ lw     $t5, 0x0($s3)
/* 026C */ lw     $t5, 0x0($s3)
/* 0270 */ or     $s1, $v1, $zero
/* 0274 */ or     $a0, $v1, $zero
/* 0278 */ lw     $t6, 0x0($t5)
/* 027C */ lw     $t9, 0x28($t6)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ multu  $v0, $s2
/* 028C */ addiu  $s0, $s0, 0x1
/* 0290 */ andi   $t4, $s0, 0xFFFF
/* 0294 */ slti   $at, $t4, 0x1E
/* 0298 */ lw     $gp, 0x30($sp)
/* 029C */ mflo   $t7
/* 02A0 */ addu   $t8, $s5, $t7
/* 02A4 */ lh     $t0, 0x6($t8)
/* 02A8 */ bne    $s4, $t0, .L31C
/* 02AC */ nop
/* 02B0 */ lw     $v0, 0x38($sp)
/* 02B4 */ addiu  $at, $zero, 0x200
/* 02B8 */ beq    $v0, $at, .L2D0
/* 02BC */ addiu  $at, $zero, 0x22C
/* 02C0 */ beql   $v0, $at, .L328
/* 02C4 */ lw     $t5, 0x0($s3)
/* 02C8 */ b      .L328
/* 02CC */ lw     $t5, 0x0($s3)
.L2D0:
/* 02D0 */ lw     $t1, 0x0($s3)
/* 02D4 */ lw     $a0, 0x48($sp)
/* 02D8 */ or     $a1, $s1, $zero
/* 02DC */ lw     $t2, 0x0($t1)
/* 02E0 */ addiu  $a2, $s3, 0x10
/* 02E4 */ or     $a3, $s5, $zero
/* 02E8 */ lw     $t9, 0x4($t2)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ beqz   $v0, .L324
/* 02F8 */ lw     $gp, 0x30($sp)
/* 02FC */ lw     $t9, GOT_sidefoodbagGene_takeFood($gp)
/* 0300 */ sll    $a1, $s4, 16
/* 0304 */ sra    $t3, $a1, 16
/* 0308 */ or     $a1, $t3, $zero
/* 030C */ jalr   $t9
/* 0310 */ lw     $a0, 0x48($sp)
/* 0314 */ b      .L324
/* 0318 */ lw     $gp, 0x30($sp)
.L31C:
/* 031C */ bnez   $at, .L254
/* 0320 */ or     $s0, $t4, $zero
.L324:
/* 0324 */ lw     $t5, 0x0($s3)
.L328:
/* 0328 */ lw     $s5, GOT_data($gp)
/* 032C */ lw     $a0, 0xC($s3)
/* 0330 */ lw     $t6, 0x0($t5)
/* 0334 */ addiu  $a1, $s5, %lo(data_0)
/* 0338 */ lw     $t9, 0x10($t6)
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $gp, 0x30($sp)
/* 0348 */ beqz   $v0, .L368
/* 034C */ andi   $v1, $v0, 0xFFFF
/* 0350 */ lw     $t9, GOT_sidefoodbagGene_addFood($gp)
/* 0354 */ lw     $a0, 0x48($sp)
/* 0358 */ or     $a1, $v1, $zero
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $gp, 0x30($sp)
.L368:
/* 0368 */ lw     $ra, 0x34($sp)
/* 036C */ lw     $s0, 0x18($sp)
/* 0370 */ lw     $s1, 0x1C($sp)
/* 0374 */ lw     $s2, 0x20($sp)
/* 0378 */ lw     $s3, 0x24($sp)
/* 037C */ lw     $s4, 0x28($sp)
/* 0380 */ lw     $s5, 0x2C($sp)
/* 0384 */ jr     $ra
/* 0388 */ addiu  $sp, $sp, 0x48

# export 2
glabel sidefoodbagGene_update
/* 038C */ sw     $a0, 0x0($sp)
/* 0390 */ jr     $ra
/* 0394 */ nop

# export 3
glabel sidefoodbagGene_print
/* 0398 */ sw     $a0, 0x0($sp)
/* 039C */ sw     $a1, 0x4($sp)
/* 03A0 */ sw     $a2, 0x8($sp)
/* 03A4 */ sw     $a3, 0xC($sp)
/* 03A8 */ jr     $ra
/* 03AC */ nop

# export 4
glabel sidefoodbagGene_free
/* 03B0 */ lui    $gp, 0x0
/* 03B4 */ ori    $gp, $gp, 0x0
/* 03B8 */ nop
/* 03BC */ addiu  $sp, $sp, -0x20
/* 03C0 */ sw     $a1, 0x24($sp)
/* 03C4 */ or     $a1, $a0, $zero
/* 03C8 */ sw     $ra, 0x1C($sp)
/* 03CC */ sw     $gp, 0x18($sp)
/* 03D0 */ sw     $a0, 0x20($sp)
/* 03D4 */ lw     $t9, GOT_dllFree($gp)
/* 03D8 */ lw     $v0, 0xB8($a1)
/* 03DC */ jalr   $t9
/* 03E0 */ lw     $a0, 0x0($v0)
/* 03E4 */ lw     $gp, 0x18($sp)
/* 03E8 */ lw     $ra, 0x1C($sp)
/* 03EC */ addiu  $sp, $sp, 0x20
/* 03F0 */ jr     $ra
/* 03F4 */ nop

# export 5
glabel sidefoodbagGene_getModelFlags
/* 03F8 */ sw     $a0, 0x0($sp)
/* 03FC */ or     $v0, $zero, $zero
/* 0400 */ jr     $ra
/* 0404 */ nop

# export 6
glabel sidefoodbagGene_getStateSize
/* 0408 */ sw     $a0, 0x0($sp)
/* 040C */ sw     $a1, 0x4($sp)
/* 0410 */ addiu  $v0, $zero, 0x8C
/* 0414 */ jr     $ra
/* 0418 */ nop

# same code as foodbagGeneral_hasBag: has the player any food bag?
# export 7
glabel sidefoodbagGene_hasBag
/* 041C */ lw     $v0, 0xB8($a0)
/* 0420 */ lhu    $t6, 0xA($v0)
/* 0424 */ or     $v0, $zero, $zero
/* 0428 */ beqz   $t6, .L438
/* 042C */ nop
/* 0430 */ jr     $ra
/* 0434 */ addiu  $v0, $zero, 0x1
.L438:
/* 0438 */ jr     $ra
/* 043C */ nop

# passes on to foodbagFindNearest with its list of thrown food
# export 8
glabel sidefoodbagGene_findNearest
/* 0440 */ lui    $gp, 0x0
/* 0444 */ ori    $gp, $gp, 0x0
/* 0448 */ nop
/* 044C */ addiu  $sp, $sp, -0x20
/* 0450 */ sw     $ra, 0x1C($sp)
/* 0454 */ sw     $gp, 0x18($sp)
/* 0458 */ lw     $v0, 0xB8($a0)
/* 045C */ lw     $t6, 0x0($v0)
/* 0460 */ addiu  $a3, $v0, 0x10
/* 0464 */ lw     $t7, 0x0($t6)
/* 0468 */ lw     $t9, 0x8($t7)
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x18($sp)
/* 0478 */ lw     $ra, 0x1C($sp)
/* 047C */ addiu  $sp, $sp, 0x20
/* 0480 */ jr     $ra
/* 0484 */ nop

# passes on to foodbagRemoveThrown
# export 9
glabel sidefoodbagGene_removeThrown
/* 0488 */ lui    $gp, 0x0
/* 048C */ ori    $gp, $gp, 0x0
/* 0490 */ nop
/* 0494 */ addiu  $sp, $sp, -0x20
/* 0498 */ sw     $ra, 0x1C($sp)
/* 049C */ sw     $gp, 0x18($sp)
/* 04A0 */ or     $a2, $a0, $zero
/* 04A4 */ or     $a3, $a1, $zero
/* 04A8 */ lw     $v0, 0xB8($a2)
/* 04AC */ or     $a0, $a3, $zero
/* 04B0 */ lw     $t6, 0x0($v0)
/* 04B4 */ addiu  $a1, $v0, 0x10
/* 04B8 */ lw     $t7, 0x0($t6)
/* 04BC */ lw     $t9, 0xC($t7)
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x18($sp)
/* 04CC */ lw     $ra, 0x1C($sp)
/* 04D0 */ addiu  $sp, $sp, 0x20
/* 04D4 */ jr     $ra
/* 04D8 */ nop

# same code as foodbagGeneral_updateSize: asks for the size of the bags found
# export 10
glabel sidefoodbagGene_updateSize
/* 04DC */ lui    $gp, 0x0
/* 04E0 */ ori    $gp, $gp, 0x0
/* 04E4 */ nop
/* 04E8 */ addiu  $sp, $sp, -0x28
/* 04EC */ sw     $ra, 0x1C($sp)
/* 04F0 */ sw     $gp, 0x18($sp)
/* 04F4 */ or     $a1, $a0, $zero
/* 04F8 */ lw     $v1, 0xB8($a1)
/* 04FC */ sw     $v1, 0x24($sp)
/* 0500 */ lw     $t6, 0x0($v1)
/* 0504 */ addiu  $a0, $v1, 0x4
/* 0508 */ lw     $t7, 0x0($t6)
/* 050C */ lw     $t9, 0x20($t7)
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lw     $v1, 0x24($sp)
/* 051C */ lw     $gp, 0x18($sp)
/* 0520 */ sh     $v0, 0xA($v1)
/* 0524 */ lw     $ra, 0x1C($sp)
/* 0528 */ jr     $ra
/* 052C */ addiu  $sp, $sp, 0x28

# puts food in the sidekick's bag
# export 11
glabel sidefoodbagGene_addFood
/* 0530 */ lui    $gp, 0x0
/* 0534 */ ori    $gp, $gp, 0x0
/* 0538 */ nop
/* 053C */ addiu  $sp, $sp, -0x20
/* 0540 */ sw     $ra, 0x1C($sp)
/* 0544 */ sw     $gp, 0x18($sp)
/* 0548 */ sw     $a0, 0x20($sp)
/* 054C */ sw     $a1, 0x24($sp)
/* 0550 */ lw     $t6, 0x20($sp)
/* 0554 */ lw     $a3, GOT_data($gp)
/* 0558 */ lw     $a0, 0x24($sp)
/* 055C */ lw     $v0, 0xB8($t6)
/* 0560 */ addiu  $a3, $a3, %lo(data_0)
/* 0564 */ lw     $t7, 0x0($v0)
/* 0568 */ lhu    $a1, 0xA($v0)
/* 056C */ lw     $a2, 0xC($v0)
/* 0570 */ lw     $t8, 0x0($t7)
/* 0574 */ lw     $t9, 0x14($t8)
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ lw     $gp, 0x18($sp)
/* 0584 */ lw     $ra, 0x1C($sp)
/* 0588 */ addiu  $sp, $sp, 0x20
/* 058C */ jr     $ra
/* 0590 */ nop

# same code as foodbagGeneral_takeFood: takes the food of a game bit out of the bag
# export 12
glabel sidefoodbagGene_takeFood
/* 0594 */ lui    $gp, 0x0
/* 0598 */ ori    $gp, $gp, 0x0
/* 059C */ nop
/* 05A0 */ addiu  $sp, $sp, -0x20
/* 05A4 */ sw     $ra, 0x1C($sp)
/* 05A8 */ sw     $gp, 0x18($sp)
/* 05AC */ sw     $a1, 0x24($sp)
/* 05B0 */ or     $a3, $a0, $zero
/* 05B4 */ lw     $v0, 0xB8($a3)
/* 05B8 */ lw     $a2, GOT_data($gp)
/* 05BC */ lh     $a0, 0x26($sp)
/* 05C0 */ lw     $t6, 0x0($v0)
/* 05C4 */ lw     $a1, 0xC($v0)
/* 05C8 */ addiu  $a2, $a2, %lo(data_0)
/* 05CC */ lw     $t7, 0x0($t6)
/* 05D0 */ lw     $t9, 0x18($t7)
/* 05D4 */ jalr   $t9
/* 05D8 */ nop
/* 05DC */ lw     $gp, 0x18($sp)
/* 05E0 */ lw     $ra, 0x1C($sp)
/* 05E4 */ addiu  $sp, $sp, 0x20
/* 05E8 */ jr     $ra
/* 05EC */ nop

dll_rodata
ro_0:
    .asciz "submenu %d\n"
    .balign 4
    .asciz "add food %d\n"
    .balign 4
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFF07D0
    .word 0x02010004
    .word 0x012E0400
    .word 0x17700201
    .word 0x00040169
    .word 0x04001770
    .word 0x01010000
    .word 0x01D00400
    .word 0x17700201
    .word 0x002001D6
    .word 0x04011770
    .word 0x02010020
    .word 0x01ED0401
    .word 0x75300101
    .word 0x000001FD
    .word 0x04010000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_78:
    .word 0x0000012E
    .word 0x00000169
    .word 0x000001D0
    .word 0x000001D6
    .word 0x000001ED
    .word 0x000001FD
