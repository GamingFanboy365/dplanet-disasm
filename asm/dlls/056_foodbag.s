# DLL 56 (id 0x38): foodbag (what is in the food bag: creates, finds and ages food)
# text 0xB20, rodata 0x30, data 0x60, bss 0x0
.include "dll.inc"

dll_header 10, 1, 1
dll_ctor   foodbag_ctor
dll_dtor   foodbag_dtor
dll_export foodbagThrow  # 0
dll_export foodbagFindNearest  # 1
dll_export foodbagRemoveThrown  # 2
dll_export foodbagUpdate  # 3
dll_export foodbagAdd  # 4
dll_export foodbagTake  # 5
dll_export foodbagRemoveAt  # 6
dll_export foodbagGetSize  # 7
dll_export foodbagUpdateBits  # 8
dll_export foodbagKindIndex  # 9
dll_header_end

dll_got
got_func   foodbagKindIndex, 0x10
got_import objGetPlayer, 0x14
got_import objFreeObject, 0x18
got_import objNewPlacement, 0x1C
got_import objSetupObject, 0x20
got_import hitLinesMove, 0x24
got_import vec3fDistanceSquared, 0x28
got_import D_8008C958, 0x2C
got_func   foodbagRemoveAt, 0x30
got_func   foodbagUpdateBits, 0x34
got_import bitTableGet, 0x38
got_import bitTableSet, 0x3C
dll_gp_relocs
    .word foodbagThrow
    .word foodbagFindNearest
    .word foodbagRemoveThrown
    .word foodbagUpdate
    .word foodbagAdd
    .word foodbagTake
    .word foodbagRemoveAt
    .word foodbagGetSize
    .word foodbagUpdateBits
dll_data_relocs
dll_got_end

dll_text

glabel foodbag_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel foodbag_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Creates a food object at the player, up to 20.
# export 0
glabel foodbagThrow
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a2, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $a0, 0x38($sp)
/* 003C */ sw     $a1, 0x3C($sp)
/* 0040 */ sw     $a3, 0x44($sp)
/* 0044 */ lw     $t9, GOT_foodbagKindIndex($gp)
/* 0048 */ lw     $a0, 0x3C($sp)
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $t6, 0x44($sp)
/* 0058 */ sll    $t7, $v0, 2
/* 005C */ addu   $t7, $t7, $v0
/* 0060 */ sll    $t7, $t7, 1
/* 0064 */ sw     $v0, 0x28($sp)
/* 0068 */ addu   $t8, $t6, $t7
/* 006C */ lh     $t9, 0x8($t8)
/* 0070 */ addiu  $at, $zero, -0x1
/* 0074 */ lw     $gp, 0x20($sp)
/* 0078 */ beq    $t9, $at, .L1A0
/* 007C */ or     $v0, $zero, $zero
/* 0080 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lbu    $t0, 0x0($s0)
/* 0090 */ addiu  $at, $zero, 0x14
/* 0094 */ lw     $gp, 0x20($sp)
/* 0098 */ addiu  $t1, $t0, 0x1
/* 009C */ div    $zero, $t1, $at
/* 00A0 */ mfhi   $t2
/* 00A4 */ andi   $t3, $t2, 0xFF
/* 00A8 */ sll    $t4, $t3, 2
/* 00AC */ sb     $t2, 0x0($s0)
/* 00B0 */ addu   $t5, $s0, $t4
/* 00B4 */ lw     $a0, 0x4($t5)
/* 00B8 */ or     $v1, $v0, $zero
/* 00BC */ beql   $a0, $zero, .LE0
/* 00C0 */ lw     $t7, 0x28($sp)
/* 00C4 */ lw     $t9, GOT_objFreeObject($gp)
/* 00C8 */ sw     $v0, 0x2C($sp)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x20($sp)
/* 00D8 */ lw     $v1, 0x2C($sp)
/* 00DC */ lw     $t7, 0x28($sp)
.LE0:
/* 00E0 */ lw     $t6, 0x44($sp)
/* 00E4 */ addiu  $a0, $zero, 0x20
/* 00E8 */ sll    $t8, $t7, 2
/* 00EC */ addu   $t8, $t8, $t7
/* 00F0 */ sll    $t8, $t8, 1
/* 00F4 */ addu   $t9, $t6, $t8
/* 00F8 */ lh     $a1, 0x8($t9)
/* 00FC */ lw     $t9, GOT_objNewPlacement($gp)
/* 0100 */ sw     $v1, 0x2C($sp)
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $v1, 0x2C($sp)
/* 0110 */ lw     $gp, 0x20($sp)
/* 0114 */ addiu  $t0, $zero, 0xFF
/* 0118 */ addiu  $t1, $zero, 0x2
/* 011C */ sb     $t0, 0x7($v0)
/* 0120 */ sb     $t1, 0x4($v0)
/* 0124 */ lwc1   $f4, 0xC($v1)
/* 0128 */ or     $a0, $v0, $zero
/* 012C */ addiu  $a1, $zero, 0x1
/* 0130 */ swc1   $f4, 0x8($v0)
/* 0134 */ lwc1   $f6, 0x10($v1)
/* 0138 */ addiu  $a2, $zero, -0x1
/* 013C */ addiu  $a3, $zero, -0x1
/* 0140 */ swc1   $f6, 0xC($v0)
/* 0144 */ lwc1   $f8, 0x14($v1)
/* 0148 */ swc1   $f8, 0x10($v0)
/* 014C */ lh     $t2, 0x0($v1)
/* 0150 */ sb     $zero, 0x19($v0)
/* 0154 */ sb     $zero, 0x18($v0)
/* 0158 */ sb     $t2, 0x1A($v0)
/* 015C */ lw     $t3, 0x38($sp)
/* 0160 */ lw     $t9, GOT_objSetupObject($gp)
/* 0164 */ lw     $t4, 0x30($t3)
/* 0168 */ jalr   $t9
/* 016C */ sw     $t4, 0x10($sp)
/* 0170 */ lbu    $t5, 0x0($s0)
/* 0174 */ lw     $gp, 0x20($sp)
/* 0178 */ sll    $t7, $t5, 2
/* 017C */ addu   $t6, $s0, $t7
/* 0180 */ sw     $v0, 0x4($t6)
/* 0184 */ lbu    $t9, 0x0($s0)
/* 0188 */ lw     $t8, 0x3C($sp)
/* 018C */ addiu  $v0, $zero, 0x1
/* 0190 */ sll    $t0, $t9, 1
/* 0194 */ addu   $t1, $s0, $t0
/* 0198 */ b      .L1A0
/* 019C */ sh     $t8, 0x54($t1)
.L1A0:
/* 01A0 */ lw     $ra, 0x24($sp)
/* 01A4 */ lw     $s0, 0x1C($sp)
/* 01A8 */ addiu  $sp, $sp, 0x38
/* 01AC */ jr     $ra
/* 01B0 */ nop

# Nearest food object of some kinds that is free and visible.
# export 1
glabel foodbagFindNearest
/* 01B4 */ lui    $gp, 0x0
/* 01B8 */ ori    $gp, $gp, 0x0
/* 01BC */ nop
/* 01C0 */ addiu  $sp, $sp, -0xD0
/* 01C4 */ sw     $s7, 0x50($sp)
/* 01C8 */ sw     $s6, 0x4C($sp)
/* 01CC */ sw     $s5, 0x48($sp)
/* 01D0 */ sw     $s4, 0x44($sp)
/* 01D4 */ sw     $s3, 0x40($sp)
/* 01D8 */ or     $s3, $a3, $zero
/* 01DC */ or     $s4, $a1, $zero
/* 01E0 */ addiu  $s5, $sp, 0x74
/* 01E4 */ or     $s6, $a2, $zero
/* 01E8 */ or     $s7, $a0, $zero
/* 01EC */ sw     $ra, 0x5C($sp)
/* 01F0 */ sw     $fp, 0x58($sp)
/* 01F4 */ sw     $gp, 0x54($sp)
/* 01F8 */ sw     $s2, 0x3C($sp)
/* 01FC */ sw     $s1, 0x38($sp)
/* 0200 */ sw     $s0, 0x34($sp)
/* 0204 */ sdc1   $f20, 0x28($sp)
/* 0208 */ lw     $t6, GOT_data($gp)
/* 020C */ or     $t0, $s5, $zero
/* 0210 */ addiu  $t6, $t6, %lo(data_0)
/* 0214 */ addiu  $t9, $t6, 0x48
.L218:
/* 0218 */ lw     $at, 0x0($t6)
/* 021C */ addiu  $t6, $t6, 0xC
/* 0220 */ addiu  $t0, $t0, 0xC
/* 0224 */ sw     $at, -0xC($t0)
/* 0228 */ lw     $at, -0x8($t6)
/* 022C */ sw     $at, -0x8($t0)
/* 0230 */ lw     $at, -0x4($t6)
/* 0234 */ bne    $t6, $t9, .L218
/* 0238 */ sw     $at, -0x4($t0)
/* 023C */ lw     $at, 0x0($t6)
/* 0240 */ or     $s1, $zero, $zero
/* 0244 */ addiu  $fp, $sp, 0x68
/* 0248 */ sw     $at, 0x0($t0)
/* 024C */ lw     $t9, 0x4($t6)
/* 0250 */ lw     $at, GOT_ro($gp)
/* 0254 */ sw     $t9, 0x4($t0)
/* 0258 */ lwc1   $f20, %lo(ro_1C)($at)
/* 025C */ sll    $t1, $s1, 1
.L260:
/* 0260 */ addu   $t2, $s3, $t1
/* 0264 */ lhu    $t3, 0x54($t2)
/* 0268 */ sll    $s2, $s1, 2
/* 026C */ addu   $s0, $s3, $s2
/* 0270 */ and    $t4, $t3, $s6
/* 0274 */ beql   $t4, $zero, .L314
/* 0278 */ addiu  $s1, $s1, 0x1
/* 027C */ lw     $t5, 0x4($s0)
/* 0280 */ addiu  $t9, $zero, 0x8
/* 0284 */ mfc1   $a2, $f20
/* 0288 */ lwc1   $f4, 0xC($t5)
/* 028C */ addiu  $t6, $zero, -0x1
/* 0290 */ addiu  $t0, $zero, 0xFF
/* 0294 */ swc1   $f4, 0x68($sp)
/* 0298 */ lw     $t8, 0x4($s0)
/* 029C */ addiu  $a0, $s4, 0xC
/* 02A0 */ or     $a1, $fp, $zero
/* 02A4 */ lwc1   $f6, 0x10($t8)
/* 02A8 */ or     $a3, $zero, $zero
/* 02AC */ swc1   $f6, 0x6C($sp)
/* 02B0 */ lw     $t7, 0x4($s0)
/* 02B4 */ lwc1   $f8, 0x14($t7)
/* 02B8 */ sw     $t9, 0x18($sp)
/* 02BC */ lw     $t9, GOT_hitLinesMove($gp)
/* 02C0 */ sw     $zero, 0x24($sp)
/* 02C4 */ sw     $t0, 0x20($sp)
/* 02C8 */ sw     $t6, 0x1C($sp)
/* 02CC */ sw     $s7, 0x14($sp)
/* 02D0 */ sw     $zero, 0x10($sp)
/* 02D4 */ jalr   $t9
/* 02D8 */ swc1   $f8, 0x70($sp)
/* 02DC */ bnez   $v0, .L310
/* 02E0 */ lw     $gp, 0x54($sp)
/* 02E4 */ lw     $a0, 0x4($s0)
/* 02E8 */ lw     $t1, 0x68($a0)
/* 02EC */ lw     $t2, 0x0($t1)
/* 02F0 */ lw     $t9, 0x20($t2)
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ bnez   $v0, .L310
/* 0300 */ lw     $gp, 0x54($sp)
/* 0304 */ lw     $t3, 0x4($s0)
/* 0308 */ addu   $t4, $s5, $s2
/* 030C */ sw     $t3, 0x0($t4)
.L310:
/* 0310 */ addiu  $s1, $s1, 0x1
.L314:
/* 0314 */ sll    $t5, $s1, 16
/* 0318 */ sra    $s1, $t5, 16
/* 031C */ slti   $at, $s1, 0x14
/* 0320 */ bnel   $at, $zero, .L260
/* 0324 */ sll    $t1, $s1, 1
/* 0328 */ lw     $at, GOT_ro($gp)
/* 032C */ addiu  $s0, $zero, -0x1
/* 0330 */ or     $s1, $zero, $zero
/* 0334 */ addiu  $s2, $zero, -0x1
/* 0338 */ lwc1   $f20, %lo(ro_20)($at)
/* 033C */ sll    $t7, $s1, 2
.L340:
/* 0340 */ addu   $t6, $s5, $t7
/* 0344 */ lw     $v0, 0x0($t6)
/* 0348 */ beql   $v0, $zero, .L390
/* 034C */ addiu  $s1, $s1, 0x1
/* 0350 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0354 */ addiu  $a0, $s4, 0x18
/* 0358 */ addiu  $a1, $v0, 0x18
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ beq    $s0, $s2, .L37C
/* 0368 */ lw     $gp, 0x54($sp)
/* 036C */ c.le.s $f0, $f20
/* 0370 */ nop
/* 0374 */ bc1fl  .L390
/* 0378 */ addiu  $s1, $s1, 0x1
.L37C:
/* 037C */ sll    $s0, $s1, 16
/* 0380 */ sra    $t0, $s0, 16
/* 0384 */ mov.s  $f20, $f0
/* 0388 */ or     $s0, $t0, $zero
/* 038C */ addiu  $s1, $s1, 0x1
.L390:
/* 0390 */ sll    $t1, $s1, 16
/* 0394 */ sra    $s1, $t1, 16
/* 0398 */ slti   $at, $s1, 0x14
/* 039C */ bnel   $at, $zero, .L340
/* 03A0 */ sll    $t7, $s1, 2
/* 03A4 */ bne    $s0, $s2, .L3B4
/* 03A8 */ ldc1   $f20, 0x28($sp)
/* 03AC */ b      .L3C0
/* 03B0 */ or     $v0, $zero, $zero
.L3B4:
/* 03B4 */ sll    $t9, $s0, 2
/* 03B8 */ addu   $t3, $s5, $t9
/* 03BC */ lw     $v0, 0x0($t3)
.L3C0:
/* 03C0 */ lw     $ra, 0x5C($sp)
/* 03C4 */ lw     $s0, 0x34($sp)
/* 03C8 */ lw     $s1, 0x38($sp)
/* 03CC */ lw     $s2, 0x3C($sp)
/* 03D0 */ lw     $s3, 0x40($sp)
/* 03D4 */ lw     $s4, 0x44($sp)
/* 03D8 */ lw     $s5, 0x48($sp)
/* 03DC */ lw     $s6, 0x4C($sp)
/* 03E0 */ lw     $s7, 0x50($sp)
/* 03E4 */ lw     $fp, 0x58($sp)
/* 03E8 */ jr     $ra
/* 03EC */ addiu  $sp, $sp, 0xD0

# Deletes a food object and its place in the list.
# export 2
glabel foodbagRemoveThrown
/* 03F0 */ lui    $gp, 0x0
/* 03F4 */ ori    $gp, $gp, 0x0
/* 03F8 */ nop
/* 03FC */ addiu  $sp, $sp, -0x28
/* 0400 */ sw     $ra, 0x1C($sp)
/* 0404 */ sw     $gp, 0x18($sp)
/* 0408 */ or     $v1, $zero, $zero
/* 040C */ or     $a2, $a1, $zero
/* 0410 */ addiu  $v0, $zero, 0x14
.L414:
/* 0414 */ lw     $t6, 0x4($a2)
/* 0418 */ bnel   $a0, $t6, .L460
/* 041C */ addiu  $v1, $v1, 0x1
/* 0420 */ lw     $t9, GOT_objFreeObject($gp)
/* 0424 */ sw     $v1, 0x24($sp)
/* 0428 */ sw     $a1, 0x2C($sp)
/* 042C */ jalr   $t9
/* 0430 */ sw     $a2, 0x20($sp)
/* 0434 */ lw     $v1, 0x24($sp)
/* 0438 */ lw     $a1, 0x2C($sp)
/* 043C */ lw     $a2, 0x20($sp)
/* 0440 */ lw     $gp, 0x18($sp)
/* 0444 */ sll    $t7, $v1, 1
/* 0448 */ addu   $t8, $a1, $t7
/* 044C */ sw     $zero, 0x4($a2)
/* 0450 */ sh     $zero, 0x54($t8)
/* 0454 */ b      .L46C
/* 0458 */ addiu  $v0, $zero, 0x1
/* 045C */ addiu  $v1, $v1, 0x1
.L460:
/* 0460 */ bne    $v1, $v0, .L414
/* 0464 */ addiu  $a2, $a2, 0x4
/* 0468 */ or     $v0, $zero, $zero
.L46C:
/* 046C */ lw     $ra, 0x1C($sp)
/* 0470 */ addiu  $sp, $sp, 0x28
/* 0474 */ jr     $ra
/* 0478 */ nop

# Per frame: ages the contents; what is too old turns into something else.
# export 3
glabel foodbagUpdate
/* 047C */ lui    $gp, 0x0
/* 0480 */ ori    $gp, $gp, 0x0
/* 0484 */ nop
/* 0488 */ addiu  $sp, $sp, -0x38
/* 048C */ sw     $s4, 0x24($sp)
/* 0490 */ sw     $s2, 0x1C($sp)
/* 0494 */ or     $s2, $a0, $zero
/* 0498 */ or     $s4, $a1, $zero
/* 049C */ sw     $ra, 0x2C($sp)
/* 04A0 */ sw     $gp, 0x28($sp)
/* 04A4 */ sw     $s3, 0x20($sp)
/* 04A8 */ sw     $s1, 0x18($sp)
/* 04AC */ sw     $s0, 0x14($sp)
/* 04B0 */ or     $s0, $zero, $zero
/* 04B4 */ lw     $v1, GOT_D_8008C958($gp)
.L4B8:
/* 04B8 */ sll    $t6, $s0, 2
/* 04BC */ addu   $v0, $s2, $t6
/* 04C0 */ lwc1   $f4, 0x0($v0)
/* 04C4 */ lwc1   $f6, 0x0($v1)
/* 04C8 */ addiu  $s0, $s0, 0x1
/* 04CC */ andi   $t7, $s0, 0xFFFF
/* 04D0 */ add.s  $f8, $f4, $f6
/* 04D4 */ slti   $at, $t7, 0xC
/* 04D8 */ or     $s0, $t7, $zero
/* 04DC */ bnez   $at, .L4B8
/* 04E0 */ swc1   $f8, 0x0($v0)
/* 04E4 */ or     $s0, $zero, $zero
/* 04E8 */ addiu  $s3, $zero, 0xA
.L4EC:
/* 04EC */ sll    $t8, $s0, 1
/* 04F0 */ addu   $s1, $s2, $t8
/* 04F4 */ lhu    $v0, 0x78($s1)
/* 04F8 */ beql   $v0, $zero, .L5B4
/* 04FC */ addiu  $s0, $s0, 0x1
/* 0500 */ lw     $t9, GOT_foodbagKindIndex($gp)
/* 0504 */ or     $a0, $v0, $zero
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ andi   $t9, $v0, 0xFF
/* 0514 */ multu  $t9, $s3
/* 0518 */ sll    $t3, $s0, 2
/* 051C */ lw     $gp, 0x28($sp)
/* 0520 */ addu   $t4, $s2, $t3
/* 0524 */ lui    $at, 0x4F80
/* 0528 */ mflo   $t0
/* 052C */ addu   $t1, $s4, $t0
/* 0530 */ lhu    $t2, 0x0($t1)
/* 0534 */ mtc1   $t2, $f10
/* 0538 */ bgez   $t2, .L54C
/* 053C */ cvt.s.w $f16, $f10
/* 0540 */ mtc1   $at, $f18
/* 0544 */ nop
/* 0548 */ add.s  $f16, $f16, $f18
.L54C:
/* 054C */ lwc1   $f4, 0x0($t4)
/* 0550 */ c.lt.s $f16, $f4
/* 0554 */ nop
/* 0558 */ bc1fl  .L5B4
/* 055C */ addiu  $s0, $s0, 0x1
/* 0560 */ lw     $t9, GOT_foodbagKindIndex($gp)
/* 0564 */ lhu    $a0, 0x78($s1)
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ andi   $t5, $v0, 0xFF
/* 0574 */ multu  $t5, $s3
/* 0578 */ lw     $gp, 0x28($sp)
/* 057C */ andi   $a0, $s0, 0xFF
/* 0580 */ or     $a2, $s2, $zero
/* 0584 */ lw     $t9, GOT_foodbagRemoveAt($gp)
/* 0588 */ or     $a3, $s4, $zero
/* 058C */ mflo   $t6
/* 0590 */ addu   $t7, $s4, $t6
/* 0594 */ lhu    $t8, 0x4($t7)
/* 0598 */ sh     $t8, 0x34($sp)
/* 059C */ jalr   $t9
/* 05A0 */ lhu    $a1, 0x78($s1)
/* 05A4 */ lw     $gp, 0x28($sp)
/* 05A8 */ b      .L5C8
/* 05AC */ lhu    $v0, 0x34($sp)
/* 05B0 */ addiu  $s0, $s0, 0x1
.L5B4:
/* 05B4 */ andi   $t9, $s0, 0xFFFF
/* 05B8 */ slti   $at, $t9, 0xC
/* 05BC */ bnez   $at, .L4EC
/* 05C0 */ or     $s0, $t9, $zero
/* 05C4 */ or     $v0, $zero, $zero
.L5C8:
/* 05C8 */ lw     $ra, 0x2C($sp)
/* 05CC */ lw     $s0, 0x14($sp)
/* 05D0 */ lw     $s1, 0x18($sp)
/* 05D4 */ lw     $s2, 0x1C($sp)
/* 05D8 */ lw     $s3, 0x20($sp)
/* 05DC */ lw     $s4, 0x24($sp)
/* 05E0 */ jr     $ra
/* 05E4 */ addiu  $sp, $sp, 0x38

# Puts food in, if there is room.
# export 4
glabel foodbagAdd
/* 05E8 */ lui    $gp, 0x0
/* 05EC */ ori    $gp, $gp, 0x0
/* 05F0 */ nop
/* 05F4 */ addiu  $sp, $sp, -0x28
/* 05F8 */ sw     $s0, 0x14($sp)
/* 05FC */ or     $s0, $a0, $zero
/* 0600 */ sw     $ra, 0x1C($sp)
/* 0604 */ sw     $gp, 0x18($sp)
/* 0608 */ lw     $t9, GOT_foodbagKindIndex($gp)
/* 060C */ or     $a0, $s0, $zero
/* 0610 */ sw     $a1, 0x2C($sp)
/* 0614 */ sw     $a2, 0x30($sp)
/* 0618 */ sw     $a3, 0x34($sp)
/* 061C */ jalr   $t9
/* 0620 */ sb     $zero, 0x27($sp)
/* 0624 */ lw     $a2, 0x30($sp)
/* 0628 */ lw     $gp, 0x18($sp)
/* 062C */ lw     $a1, 0x2C($sp)
/* 0630 */ lhu    $t6, 0x78($a2)
/* 0634 */ lw     $a3, 0x34($sp)
/* 0638 */ lb     $t0, 0x27($sp)
/* 063C */ beqz   $t6, .L674
/* 0640 */ or     $t1, $v0, $zero
/* 0644 */ addiu  $t0, $t0, 0x1
.L648:
/* 0648 */ sll    $t7, $t0, 24
/* 064C */ sra    $t0, $t7, 24
/* 0650 */ bnel   $t0, $a1, .L664
/* 0654 */ sll    $t9, $t0, 1
/* 0658 */ b      .L71C
/* 065C */ or     $v0, $zero, $zero
/* 0660 */ sll    $t9, $t0, 1
.L664:
/* 0664 */ addu   $t2, $a2, $t9
/* 0668 */ lhu    $t3, 0x78($t2)
/* 066C */ bnel   $t3, $zero, .L648
/* 0670 */ addiu  $t0, $t0, 0x1
.L674:
/* 0674 */ sll    $t4, $v0, 2
/* 0678 */ addu   $t4, $t4, $v0
/* 067C */ sll    $t4, $t4, 1
/* 0680 */ addu   $t5, $a3, $t4
/* 0684 */ lbu    $a0, 0x3($t5)
/* 0688 */ subu   $t6, $a1, $t0
/* 068C */ sll    $t7, $t6, 24
/* 0690 */ sra    $t8, $t7, 24
/* 0694 */ slt    $at, $t8, $a0
/* 0698 */ beqz   $at, .L6A8
/* 069C */ nop
/* 06A0 */ b      .L71C
/* 06A4 */ or     $v0, $zero, $zero
.L6A8:
/* 06A8 */ blez   $a0, .L6F0
/* 06AC */ or     $v1, $zero, $zero
/* 06B0 */ sll    $t9, $t1, 2
/* 06B4 */ addu   $t9, $t9, $t1
/* 06B8 */ sll    $t9, $t9, 1
/* 06BC */ sll    $t2, $t0, 1
/* 06C0 */ addu   $a0, $a2, $t2
/* 06C4 */ addu   $v0, $a3, $t9
/* 06C8 */ sll    $t3, $v1, 1
.L6CC:
/* 06CC */ addu   $t4, $a0, $t3
/* 06D0 */ sh     $s0, 0x78($t4)
/* 06D4 */ lbu    $t7, 0x3($v0)
/* 06D8 */ addiu  $v1, $v1, 0x1
/* 06DC */ sll    $t5, $v1, 24
/* 06E0 */ sra    $v1, $t5, 24
/* 06E4 */ slt    $at, $v1, $t7
/* 06E8 */ bnel   $at, $zero, .L6CC
/* 06EC */ sll    $t3, $v1, 1
.L6F0:
/* 06F0 */ mtc1   $zero, $f4
/* 06F4 */ sll    $t8, $t0, 2
/* 06F8 */ addu   $t9, $a2, $t8
/* 06FC */ swc1   $f4, 0x0($t9)
/* 0700 */ lw     $t9, GOT_foodbagUpdateBits($gp)
/* 0704 */ or     $a0, $a2, $zero
/* 0708 */ or     $a1, $a3, $zero
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ lw     $gp, 0x18($sp)
/* 0718 */ addiu  $v0, $zero, 0x1
.L71C:
/* 071C */ lw     $ra, 0x1C($sp)
/* 0720 */ lw     $s0, 0x14($sp)
/* 0724 */ addiu  $sp, $sp, 0x28
/* 0728 */ jr     $ra
/* 072C */ nop

# Takes out the food that belongs to a game bit.
# export 5
glabel foodbagTake
/* 0730 */ lui    $gp, 0x0
/* 0734 */ ori    $gp, $gp, 0x0
/* 0738 */ nop
/* 073C */ addiu  $sp, $sp, -0x38
/* 0740 */ sw     $s2, 0x20($sp)
/* 0744 */ sll    $s2, $a0, 16
/* 0748 */ sra    $t6, $s2, 16
/* 074C */ sw     $s5, 0x2C($sp)
/* 0750 */ sw     $s4, 0x28($sp)
/* 0754 */ or     $s4, $a1, $zero
/* 0758 */ or     $s5, $a2, $zero
/* 075C */ or     $s2, $t6, $zero
/* 0760 */ sw     $ra, 0x34($sp)
/* 0764 */ sw     $gp, 0x30($sp)
/* 0768 */ sw     $s3, 0x24($sp)
/* 076C */ sw     $s1, 0x1C($sp)
/* 0770 */ sw     $s0, 0x18($sp)
/* 0774 */ sw     $a0, 0x38($sp)
/* 0778 */ or     $s0, $zero, $zero
/* 077C */ addiu  $s3, $zero, 0xA
.L780:
/* 0780 */ sll    $t7, $s0, 1
/* 0784 */ lw     $t9, GOT_foodbagKindIndex($gp)
/* 0788 */ addu   $t8, $s4, $t7
/* 078C */ lhu    $s1, 0x78($t8)
/* 0790 */ jalr   $t9
/* 0794 */ or     $a0, $s1, $zero
/* 0798 */ andi   $t9, $v0, 0xFF
/* 079C */ multu  $t9, $s3
/* 07A0 */ lw     $gp, 0x30($sp)
/* 07A4 */ mflo   $t0
/* 07A8 */ addu   $t1, $s5, $t0
/* 07AC */ lh     $t2, 0x6($t1)
/* 07B0 */ beq    $s2, $t2, .L7CC
/* 07B4 */ nop
/* 07B8 */ addiu  $s0, $s0, 0x1
/* 07BC */ andi   $t3, $s0, 0xFF
/* 07C0 */ slti   $at, $t3, 0x1E
/* 07C4 */ bnez   $at, .L780
/* 07C8 */ or     $s0, $t3, $zero
.L7CC:
/* 07CC */ lw     $t9, GOT_foodbagRemoveAt($gp)
/* 07D0 */ andi   $a0, $s0, 0xFF
/* 07D4 */ andi   $a1, $s1, 0xFFFF
/* 07D8 */ or     $a2, $s4, $zero
/* 07DC */ jalr   $t9
/* 07E0 */ or     $a3, $s5, $zero
/* 07E4 */ lw     $gp, 0x30($sp)
/* 07E8 */ lw     $ra, 0x34($sp)
/* 07EC */ lw     $s0, 0x18($sp)
/* 07F0 */ lw     $s1, 0x1C($sp)
/* 07F4 */ lw     $s2, 0x20($sp)
/* 07F8 */ lw     $s3, 0x24($sp)
/* 07FC */ lw     $s4, 0x28($sp)
/* 0800 */ lw     $s5, 0x2C($sp)
/* 0804 */ jr     $ra
/* 0808 */ addiu  $sp, $sp, 0x38

# Takes out what is at a place and moves the rest up.
# export 6
glabel foodbagRemoveAt
/* 080C */ lui    $gp, 0x0
/* 0810 */ ori    $gp, $gp, 0x0
/* 0814 */ nop
/* 0818 */ addiu  $sp, $sp, -0x20
/* 081C */ sw     $a1, 0x24($sp)
/* 0820 */ andi   $t6, $a1, 0xFFFF
/* 0824 */ or     $a1, $t6, $zero
/* 0828 */ sw     $ra, 0x1C($sp)
/* 082C */ sw     $gp, 0x18($sp)
/* 0830 */ sw     $a0, 0x20($sp)
/* 0834 */ sw     $a3, 0x2C($sp)
/* 0838 */ lw     $t9, GOT_foodbagKindIndex($gp)
/* 083C */ or     $a0, $a1, $zero
/* 0840 */ sw     $a2, 0x28($sp)
/* 0844 */ jalr   $t9
/* 0848 */ nop
/* 084C */ lw     $a3, 0x2C($sp)
/* 0850 */ sll    $t7, $v0, 2
/* 0854 */ addu   $t7, $t7, $v0
/* 0858 */ sll    $t7, $t7, 1
/* 085C */ addu   $t8, $a3, $t7
/* 0860 */ lbu    $a1, 0x23($sp)
/* 0864 */ lbu    $t9, 0x3($t8)
/* 0868 */ lw     $gp, 0x18($sp)
/* 086C */ lw     $a2, 0x28($sp)
/* 0870 */ addu   $v1, $t9, $a1
/* 0874 */ andi   $t0, $v1, 0xFF
/* 0878 */ slti   $at, $t0, 0x1E
/* 087C */ or     $v1, $t0, $zero
/* 0880 */ beqz   $at, .L8D8
/* 0884 */ andi   $a0, $a1, 0xFF
.L888:
/* 0888 */ sll    $t1, $v1, 2
/* 088C */ addu   $t2, $a2, $t1
/* 0890 */ lwc1   $f4, 0x0($t2)
/* 0894 */ sll    $t3, $a0, 2
/* 0898 */ sll    $t5, $v1, 1
/* 089C */ addu   $t4, $a2, $t3
/* 08A0 */ addiu  $v1, $v1, 0x1
/* 08A4 */ addu   $t6, $a2, $t5
/* 08A8 */ sll    $t8, $a0, 1
/* 08AC */ swc1   $f4, 0x0($t4)
/* 08B0 */ lhu    $t7, 0x78($t6)
/* 08B4 */ addiu  $a0, $a0, 0x1
/* 08B8 */ andi   $t0, $v1, 0xFF
/* 08BC */ slti   $at, $t0, 0x1E
/* 08C0 */ andi   $t1, $a0, 0xFF
/* 08C4 */ addu   $t9, $a2, $t8
/* 08C8 */ or     $a0, $t1, $zero
/* 08CC */ or     $v1, $t0, $zero
/* 08D0 */ bnez   $at, .L888
/* 08D4 */ sh     $t7, 0x78($t9)
.L8D8:
/* 08D8 */ lw     $t9, GOT_foodbagUpdateBits($gp)
/* 08DC */ or     $a0, $a2, $zero
/* 08E0 */ or     $a1, $a3, $zero
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lw     $gp, 0x18($sp)
/* 08F0 */ lw     $ra, 0x1C($sp)
/* 08F4 */ addiu  $sp, $sp, 0x20
/* 08F8 */ jr     $ra
/* 08FC */ nop

# 10, 20 or 30 places by the bags found.
# export 7
glabel foodbagGetSize
/* 0900 */ lui    $gp, 0x0
/* 0904 */ ori    $gp, $gp, 0x0
/* 0908 */ nop
/* 090C */ addiu  $sp, $sp, -0x20
/* 0910 */ sw     $s0, 0x14($sp)
/* 0914 */ or     $s0, $a0, $zero
/* 0918 */ sw     $ra, 0x1C($sp)
/* 091C */ sw     $gp, 0x18($sp)
/* 0920 */ lw     $t9, GOT_bitTableGet($gp)
/* 0924 */ lhu    $a0, 0x4($s0)
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ beqz   $v0, .L970
/* 0934 */ lw     $gp, 0x18($sp)
/* 0938 */ lw     $t9, GOT_bitTableSet($gp)
/* 093C */ lhu    $a0, 0x2($s0)
/* 0940 */ addiu  $a1, $zero, 0x1
/* 0944 */ jalr   $t9
/* 0948 */ nop
/* 094C */ lw     $gp, 0x18($sp)
/* 0950 */ lhu    $a0, 0x0($s0)
/* 0954 */ addiu  $a1, $zero, 0x1
/* 0958 */ lw     $t9, GOT_bitTableSet($gp)
/* 095C */ jalr   $t9
/* 0960 */ nop
/* 0964 */ lw     $gp, 0x18($sp)
/* 0968 */ b      .L9CC
/* 096C */ addiu  $v0, $zero, 0x1E
.L970:
/* 0970 */ lw     $t9, GOT_bitTableGet($gp)
/* 0974 */ lhu    $a0, 0x2($s0)
/* 0978 */ jalr   $t9
/* 097C */ nop
/* 0980 */ beqz   $v0, .L9A8
/* 0984 */ lw     $gp, 0x18($sp)
/* 0988 */ lw     $t9, GOT_bitTableSet($gp)
/* 098C */ lhu    $a0, 0x0($s0)
/* 0990 */ addiu  $a1, $zero, 0x1
/* 0994 */ jalr   $t9
/* 0998 */ nop
/* 099C */ lw     $gp, 0x18($sp)
/* 09A0 */ b      .L9CC
/* 09A4 */ addiu  $v0, $zero, 0x14
.L9A8:
/* 09A8 */ lw     $t9, GOT_bitTableGet($gp)
/* 09AC */ lhu    $a0, 0x0($s0)
/* 09B0 */ jalr   $t9
/* 09B4 */ nop
/* 09B8 */ beqz   $v0, .L9C8
/* 09BC */ lw     $gp, 0x18($sp)
/* 09C0 */ b      .L9CC
/* 09C4 */ addiu  $v0, $zero, 0xA
.L9C8:
/* 09C8 */ or     $v0, $zero, $zero
.L9CC:
/* 09CC */ lw     $ra, 0x1C($sp)
/* 09D0 */ lw     $s0, 0x14($sp)
/* 09D4 */ addiu  $sp, $sp, 0x20
/* 09D8 */ jr     $ra
/* 09DC */ nop

# Counts each food and writes the numbers to game bits.
# export 8
glabel foodbagUpdateBits
/* 09E0 */ lui    $gp, 0x0
/* 09E4 */ ori    $gp, $gp, 0x0
/* 09E8 */ nop
/* 09EC */ addiu  $sp, $sp, -0x48
/* 09F0 */ sw     $s4, 0x24($sp)
/* 09F4 */ sw     $s3, 0x20($sp)
/* 09F8 */ sw     $s2, 0x1C($sp)
/* 09FC */ or     $s2, $a0, $zero
/* 0A00 */ addiu  $s3, $sp, 0x3C
/* 0A04 */ or     $s4, $a1, $zero
/* 0A08 */ sw     $ra, 0x2C($sp)
/* 0A0C */ sw     $gp, 0x28($sp)
/* 0A10 */ sw     $s1, 0x18($sp)
/* 0A14 */ sw     $s0, 0x14($sp)
/* 0A18 */ lw     $t6, GOT_data($gp)
/* 0A1C */ or     $s0, $zero, $zero
/* 0A20 */ addiu  $t6, $t6, %lo(data_50)
/* 0A24 */ lw     $at, 0x0($t6)
/* 0A28 */ sw     $at, 0x0($s3)
/* 0A2C */ lw     $t9, 0x4($t6)
/* 0A30 */ sw     $t9, 0x4($s3)
/* 0A34 */ lw     $at, 0x8($t6)
/* 0A38 */ sw     $at, 0x8($s3)
/* 0A3C */ lhu    $t0, 0x78($s2)
/* 0A40 */ beql   $t0, $zero, .LA94
/* 0A44 */ addiu  $s0, $zero, 0x1
/* 0A48 */ lhu    $s1, 0x78($s2)
.LA4C:
/* 0A4C */ lw     $t9, GOT_foodbagKindIndex($gp)
/* 0A50 */ or     $a0, $s1, $zero
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ addu   $v1, $s3, $v0
/* 0A60 */ lbu    $t1, 0x0($v1)
/* 0A64 */ addiu  $s0, $s0, 0x1
/* 0A68 */ andi   $t3, $s0, 0xFF
/* 0A6C */ lw     $gp, 0x28($sp)
/* 0A70 */ sll    $t4, $t3, 1
/* 0A74 */ addiu  $t2, $t1, 0x1
/* 0A78 */ sb     $t2, 0x0($v1)
/* 0A7C */ addu   $t5, $s2, $t4
/* 0A80 */ lhu    $s1, 0x78($t5)
/* 0A84 */ or     $s0, $t3, $zero
/* 0A88 */ bnez   $s1, .LA4C
/* 0A8C */ nop
/* 0A90 */ addiu  $s0, $zero, 0x1
.LA94:
/* 0A94 */ addiu  $s1, $zero, 0xA
.LA98:
/* 0A98 */ multu  $s0, $s1
/* 0A9C */ mflo   $t8
/* 0AA0 */ addu   $t7, $s4, $t8
/* 0AA4 */ lh     $a0, 0x6($t7)
/* 0AA8 */ blezl  $a0, .LACC
/* 0AAC */ addiu  $s0, $s0, 0x1
/* 0AB0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0AB4 */ addu   $t6, $s3, $s0
/* 0AB8 */ lbu    $a1, 0x0($t6)
/* 0ABC */ jalr   $t9
/* 0AC0 */ nop
/* 0AC4 */ lw     $gp, 0x28($sp)
/* 0AC8 */ addiu  $s0, $s0, 0x1
.LACC:
/* 0ACC */ andi   $t9, $s0, 0xFF
/* 0AD0 */ slti   $at, $t9, 0xC
/* 0AD4 */ bnez   $at, .LA98
/* 0AD8 */ or     $s0, $t9, $zero
/* 0ADC */ lw     $ra, 0x2C($sp)
/* 0AE0 */ lw     $s0, 0x14($sp)
/* 0AE4 */ lw     $s1, 0x18($sp)
/* 0AE8 */ lw     $s2, 0x1C($sp)
/* 0AEC */ lw     $s3, 0x20($sp)
/* 0AF0 */ lw     $s4, 0x24($sp)
/* 0AF4 */ jr     $ra
/* 0AF8 */ addiu  $sp, $sp, 0x48

# Number of the highest bit: place of a kind in the table.
# export 9
glabel foodbagKindIndex
/* 0AFC */ beqz   $a0, .LB14
/* 0B00 */ or     $v1, $zero, $zero
.LB04:
/* 0B04 */ sra    $t6, $a0, 1
/* 0B08 */ addiu  $v1, $v1, 0x1
/* 0B0C */ bnez   $t6, .LB04
/* 0B10 */ or     $a0, $t6, $zero
.LB14:
/* 0B14 */ or     $v0, $v1, $zero
/* 0B18 */ jr     $ra
/* 0B1C */ nop

dll_rodata
ro_0:
    .asciz "about to place object %d\n"
    .balign 4
ro_1C:
    .word 0x3DCCCCCD  # 0.1f
ro_20:
    .word 0x461C4000  # 10000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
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
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_50:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
