# DLL 673 (id 0x81D0): DBbignest (objects: DBbignest)
# text 0x670, rodata 0x60, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DBbignest_ctor
dll_dtor   DBbignest_dtor
dll_export DBbignest_setup  # 0
dll_export DBbignest_control  # 1
dll_export DBbignest_update  # 2
dll_export DBbignest_print  # 3
dll_export DBbignest_free  # 4
dll_export DBbignest_getModelFlags  # 5
dll_export DBbignest_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_animseq, 0x14
got_import objDrawModel, 0x18
got_import bitTableSet, 0x1C
got_import objGetGroup, 0x20
got_import vec3fDistanceXZ, 0x24
dll_gp_relocs
    .word DBbignest_setup
    .word DBbignest_control
    .word DBbignest_print
    .word DBbignest_seqCallback
    .word DBbignest_countEggs
dll_data_relocs
dll_got_end

dll_text

glabel DBbignest_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBbignest_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBbignest_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ lw     $v1, 0xB8($a0)
/* 0038 */ addiu  $t6, $zero, 0x1
/* 003C */ lw     $t9, GOT_text($gp)
/* 0040 */ sb     $t6, 0x1($v1)
/* 0044 */ lbu    $t7, 0x1F($a1)
/* 0048 */ addiu  $t9, $t9, %lo(DBbignest_seqCallback)
/* 004C */ sw     $t9, 0xBC($a0)
/* 0050 */ sll    $t8, $t7, 8
/* 0054 */ sh     $t8, 0x0($a0)
/* 0058 */ lbu    $v0, 0x21($a1)
/* 005C */ addiu  $t0, $zero, 0x40
/* 0060 */ lui    $at, 0x4F80
/* 0064 */ bnel   $v0, $zero, .L78
/* 0068 */ mtc1   $v0, $f4
/* 006C */ sb     $t0, 0x21($a1)
/* 0070 */ andi   $v0, $t0, 0xFF
/* 0074 */ mtc1   $v0, $f4
.L78:
/* 0078 */ bgez   $v0, .L8C
/* 007C */ cvt.s.w $f6, $f4
/* 0080 */ mtc1   $at, $f8
/* 0084 */ nop
/* 0088 */ add.s  $f6, $f6, $f8
.L8C:
/* 008C */ lui    $at, 0x3C80
/* 0090 */ mtc1   $at, $f10
/* 0094 */ mtc1   $zero, $f18
/* 0098 */ lui    $at, 0x3F80
/* 009C */ mul.s  $f16, $f6, $f10
/* 00A0 */ swc1   $f16, 0x8($a0)
/* 00A4 */ lwc1   $f0, 0x8($a0)
/* 00A8 */ c.eq.s $f18, $f0
/* 00AC */ nop
/* 00B0 */ bc1fl  .LCC
/* 00B4 */ lw     $t1, 0x50($a0)
/* 00B8 */ mtc1   $at, $f4
/* 00BC */ nop
/* 00C0 */ swc1   $f4, 0x8($a0)
/* 00C4 */ lwc1   $f0, 0x8($a0)
/* 00C8 */ lw     $t1, 0x50($a0)
.LCC:
/* 00CC */ addiu  $at, $zero, -0x1
/* 00D0 */ lwc1   $f8, 0x4($t1)
/* 00D4 */ mul.s  $f6, $f0, $f8
/* 00D8 */ swc1   $f6, 0x8($a0)
/* 00DC */ lh     $a2, 0x1A($a1)
/* 00E0 */ beql   $a2, $at, .L110
/* 00E4 */ sb     $zero, 0x0($v1)
/* 00E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00EC */ or     $a0, $a2, $zero
/* 00F0 */ sw     $v1, 0x24($sp)
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ lw     $v1, 0x24($sp)
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ b      .L114
/* 0108 */ sb     $v0, 0x0($v1)
/* 010C */ sb     $zero, 0x0($v1)
.L110:
/* 0110 */ sb     $zero, 0x36($a0)
.L114:
/* 0114 */ sb     $zero, 0x2($v1)
/* 0118 */ lw     $ra, 0x1C($sp)
/* 011C */ addiu  $sp, $sp, 0x28
/* 0120 */ jr     $ra
/* 0124 */ nop

# export 1
glabel DBbignest_control
/* 0128 */ lui    $gp, 0x0
/* 012C */ ori    $gp, $gp, 0x0
/* 0130 */ nop
/* 0134 */ addiu  $sp, $sp, -0x28
/* 0138 */ sw     $s0, 0x14($sp)
/* 013C */ or     $s0, $a0, $zero
/* 0140 */ sw     $ra, 0x1C($sp)
/* 0144 */ sw     $gp, 0x18($sp)
/* 0148 */ lw     $v1, 0xB8($s0)
/* 014C */ lw     $v0, 0x4C($s0)
/* 0150 */ addiu  $a2, $zero, -0x1
/* 0154 */ lbu    $t6, 0x1($v1)
/* 0158 */ beqz   $t6, .L1E8
/* 015C */ nop
/* 0160 */ sb     $zero, 0x1($v1)
/* 0164 */ lh     $a1, 0x1C($v0)
/* 0168 */ beql   $a1, $zero, .L1B4
/* 016C */ lb     $a0, 0x1E($v0)
/* 0170 */ lbu    $t7, 0x0($v1)
/* 0174 */ beql   $t7, $zero, .L1B4
/* 0178 */ lb     $a0, 0x1E($v0)
/* 017C */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0180 */ sw     $v0, 0x20($sp)
/* 0184 */ sw     $v1, 0x24($sp)
/* 0188 */ lw     $t8, 0x0($t8)
/* 018C */ or     $a0, $s0, $zero
/* 0190 */ lw     $t9, 0x0($t8)
/* 0194 */ lw     $t9, 0x54($t9)  # gDLL_animseq[20]
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ lw     $gp, 0x18($sp)
/* 01A4 */ lw     $v0, 0x20($sp)
/* 01A8 */ lw     $v1, 0x24($sp)
/* 01AC */ addiu  $a2, $zero, 0x1
/* 01B0 */ lb     $a0, 0x1E($v0)
.L1B4:
/* 01B4 */ addiu  $at, $zero, -0x1
/* 01B8 */ beq    $a0, $at, .L1E8
/* 01BC */ nop
/* 01C0 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 01C4 */ sw     $v1, 0x24($sp)
/* 01C8 */ or     $a1, $s0, $zero
/* 01CC */ lw     $t0, 0x0($t0)
/* 01D0 */ lw     $t1, 0x0($t0)
/* 01D4 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x18($sp)
/* 01E4 */ lw     $v1, 0x24($sp)
.L1E8:
/* 01E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 01EC */ addiu  $a0, $zero, 0x425
/* 01F0 */ sw     $v1, 0x24($sp)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $gp, 0x18($sp)
/* 0200 */ bnez   $v0, .L224
/* 0204 */ lw     $v1, 0x24($sp)
/* 0208 */ lw     $t9, GOT_text($gp)
/* 020C */ or     $a0, $s0, $zero
/* 0210 */ addiu  $a1, $v1, 0x2
/* 0214 */ addiu  $t9, $t9, %lo(DBbignest_countEggs)
/* 0218 */ jalr   $t9
/* 021C */ addiu  $a2, $zero, 0x2
/* 0220 */ lw     $gp, 0x18($sp)
.L224:
/* 0224 */ lw     $ra, 0x1C($sp)
/* 0228 */ lw     $s0, 0x14($sp)
/* 022C */ addiu  $sp, $sp, 0x28
/* 0230 */ jr     $ra
/* 0234 */ nop

# export 2
glabel DBbignest_update
/* 0238 */ sw     $a0, 0x0($sp)
/* 023C */ jr     $ra
/* 0240 */ nop

# export 3
glabel DBbignest_print
/* 0244 */ lui    $gp, 0x0
/* 0248 */ ori    $gp, $gp, 0x0
/* 024C */ nop
/* 0250 */ addiu  $sp, $sp, -0x28
/* 0254 */ sw     $ra, 0x24($sp)
/* 0258 */ sw     $gp, 0x20($sp)
/* 025C */ lb     $t6, 0x3F($sp)
/* 0260 */ lw     $t7, 0x38($sp)
/* 0264 */ lui    $at, 0x3F80
/* 0268 */ beql   $t6, $zero, .L28C
/* 026C */ lw     $ra, 0x24($sp)
/* 0270 */ lw     $t9, GOT_objDrawModel($gp)
/* 0274 */ mtc1   $at, $f18
/* 0278 */ sw     $t7, 0x10($sp)
/* 027C */ jalr   $t9
/* 0280 */ swc1   $f18, 0x14($sp)
/* 0284 */ lw     $gp, 0x20($sp)
/* 0288 */ lw     $ra, 0x24($sp)
.L28C:
/* 028C */ addiu  $sp, $sp, 0x28
/* 0290 */ jr     $ra
/* 0294 */ nop

# export 4
glabel DBbignest_free
/* 0298 */ sw     $a0, 0x0($sp)
/* 029C */ sw     $a1, 0x4($sp)
/* 02A0 */ jr     $ra
/* 02A4 */ nop

# export 5
glabel DBbignest_getModelFlags
/* 02A8 */ sw     $a0, 0x0($sp)
/* 02AC */ or     $v0, $zero, $zero
/* 02B0 */ jr     $ra
/* 02B4 */ nop

# export 6
glabel DBbignest_getStateSize
/* 02B8 */ sw     $a0, 0x0($sp)
/* 02BC */ sw     $a1, 0x4($sp)
/* 02C0 */ addiu  $v0, $zero, 0x3
/* 02C4 */ jr     $ra
/* 02C8 */ nop

# sequence callback; opens or closes by its bits, watches the eggs until bit 0x425 is set
glabel DBbignest_seqCallback
/* 02CC */ lui    $gp, 0x0
/* 02D0 */ ori    $gp, $gp, 0x0
/* 02D4 */ nop
/* 02D8 */ addiu  $sp, $sp, -0x28
/* 02DC */ sw     $ra, 0x1C($sp)
/* 02E0 */ sw     $gp, 0x18($sp)
/* 02E4 */ sw     $s0, 0x14($sp)
/* 02E8 */ sw     $a0, 0x28($sp)
/* 02EC */ sw     $a1, 0x2C($sp)
/* 02F0 */ sw     $a2, 0x30($sp)
/* 02F4 */ sw     $a3, 0x34($sp)
/* 02F8 */ lw     $t6, 0x28($sp)
/* 02FC */ addiu  $at, $zero, 0x1
/* 0300 */ lw     $s0, 0xB8($t6)
/* 0304 */ lw     $a1, 0x4C($t6)
/* 0308 */ lbu    $v1, 0x0($s0)
/* 030C */ bnez   $v1, .L36C
/* 0310 */ nop
/* 0314 */ lw     $t9, GOT_bitTableGet($gp)
/* 0318 */ lh     $a0, 0x18($a1)
/* 031C */ sw     $a1, 0x20($sp)
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ lw     $gp, 0x18($sp)
/* 032C */ beqz   $v0, .L3A0
/* 0330 */ lw     $a1, 0x20($sp)
/* 0334 */ lh     $a0, 0x22($a1)
/* 0338 */ addiu  $at, $zero, -0x1
/* 033C */ beql   $a0, $at, .L364
/* 0340 */ addiu  $t7, $zero, 0x2
/* 0344 */ lw     $t9, GOT_bitTableGet($gp)
/* 0348 */ sw     $a1, 0x20($sp)
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ lw     $gp, 0x18($sp)
/* 0358 */ beqz   $v0, .L3A0
/* 035C */ lw     $a1, 0x20($sp)
/* 0360 */ addiu  $t7, $zero, 0x2
.L364:
/* 0364 */ b      .L3A0
/* 0368 */ sb     $t7, 0x0($s0)
.L36C:
/* 036C */ bnel   $v1, $at, .L3A4
/* 0370 */ lbu    $v1, 0x0($s0)
/* 0374 */ lw     $t9, GOT_bitTableGet($gp)
/* 0378 */ lh     $a0, 0x18($a1)
/* 037C */ sw     $a1, 0x20($sp)
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ lw     $gp, 0x18($sp)
/* 038C */ bnez   $v0, .L3A0
/* 0390 */ lw     $a1, 0x20($sp)
/* 0394 */ addiu  $t8, $zero, 0x3
/* 0398 */ sb     $t8, 0x0($s0)
/* 039C */ sb     $zero, 0x2($s0)
.L3A0:
/* 03A0 */ lbu    $v1, 0x0($s0)
.L3A4:
/* 03A4 */ addiu  $at, $zero, 0x2
/* 03A8 */ lw     $t9, 0x30($sp)
/* 03AC */ bnel   $v1, $at, .L3F8
/* 03B0 */ addiu  $at, $zero, 0x3
/* 03B4 */ lbu    $t0, 0x8D($t9)
/* 03B8 */ addiu  $at, $zero, 0x2
/* 03BC */ addiu  $t1, $zero, 0x1
/* 03C0 */ bne    $t0, $at, .L434
/* 03C4 */ nop
/* 03C8 */ sb     $t1, 0x0($s0)
/* 03CC */ lh     $a0, 0x1A($a1)
/* 03D0 */ addiu  $at, $zero, -0x1
/* 03D4 */ beq    $a0, $at, .L434
/* 03D8 */ nop
/* 03DC */ lw     $t9, GOT_bitTableSet($gp)
/* 03E0 */ addiu  $a1, $zero, 0x1
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ b      .L434
/* 03F0 */ lw     $gp, 0x18($sp)
/* 03F4 */ addiu  $at, $zero, 0x3
.L3F8:
/* 03F8 */ bne    $v1, $at, .L434
/* 03FC */ lw     $t2, 0x30($sp)
/* 0400 */ lbu    $t3, 0x8D($t2)
/* 0404 */ addiu  $v0, $zero, 0x1
/* 0408 */ bne    $v0, $t3, .L434
/* 040C */ nop
/* 0410 */ sb     $zero, 0x0($s0)
/* 0414 */ lh     $a0, 0x1A($a1)
/* 0418 */ beq    $v0, $a0, .L434
/* 041C */ nop
/* 0420 */ lw     $t9, GOT_bitTableSet($gp)
/* 0424 */ or     $a1, $zero, $zero
/* 0428 */ jalr   $t9
/* 042C */ nop
/* 0430 */ lw     $gp, 0x18($sp)
.L434:
/* 0434 */ lw     $t9, GOT_bitTableGet($gp)
/* 0438 */ addiu  $a0, $zero, 0x425
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ bnez   $v0, .L468
/* 0448 */ lw     $gp, 0x18($sp)
/* 044C */ lw     $t9, GOT_text($gp)
/* 0450 */ lw     $a0, 0x28($sp)
/* 0454 */ addiu  $a1, $s0, 0x2
/* 0458 */ addiu  $t9, $t9, %lo(DBbignest_countEggs)
/* 045C */ jalr   $t9
/* 0460 */ addiu  $a2, $zero, 0x2
/* 0464 */ lw     $gp, 0x18($sp)
.L468:
/* 0468 */ lbu    $v1, 0x0($s0)
/* 046C */ lw     $ra, 0x1C($sp)
/* 0470 */ xori   $v0, $v1, 0x2
/* 0474 */ sltiu  $v0, $v0, 0x1
/* 0478 */ sltiu  $v0, $v0, 0x1
/* 047C */ beql   $v0, $zero, .L494
/* 0480 */ lw     $s0, 0x14($sp)
/* 0484 */ xori   $v0, $v1, 0x3
/* 0488 */ sltiu  $v0, $v0, 0x1
/* 048C */ sltiu  $v0, $v0, 0x1
/* 0490 */ lw     $s0, 0x14($sp)
.L494:
/* 0494 */ jr     $ra
/* 0498 */ addiu  $sp, $sp, 0x28

# counts the eggs (group 0x26) inside, pulls near ones in, sets bits 0x424 and 0x425
glabel DBbignest_countEggs
/* 049C */ lui    $gp, 0x0
/* 04A0 */ ori    $gp, $gp, 0x0
/* 04A4 */ nop
/* 04A8 */ addiu  $sp, $sp, -0x70
/* 04AC */ sw     $s2, 0x34($sp)
/* 04B0 */ or     $s2, $a0, $zero
/* 04B4 */ sw     $ra, 0x44($sp)
/* 04B8 */ sw     $gp, 0x40($sp)
/* 04BC */ sw     $s4, 0x3C($sp)
/* 04C0 */ sw     $s3, 0x38($sp)
/* 04C4 */ sw     $s1, 0x30($sp)
/* 04C8 */ sw     $s0, 0x2C($sp)
/* 04CC */ sdc1   $f24, 0x20($sp)
/* 04D0 */ sdc1   $f22, 0x18($sp)
/* 04D4 */ sdc1   $f20, 0x10($sp)
/* 04D8 */ sw     $a1, 0x74($sp)
/* 04DC */ sw     $a2, 0x78($sp)
/* 04E0 */ lw     $t9, GOT_objGetGroup($gp)
/* 04E4 */ or     $s3, $zero, $zero
/* 04E8 */ addiu  $a0, $zero, 0x26
/* 04EC */ jalr   $t9
/* 04F0 */ addiu  $a1, $sp, 0x60
/* 04F4 */ lw     $t6, 0x60($sp)
/* 04F8 */ lw     $gp, 0x40($sp)
/* 04FC */ or     $s1, $zero, $zero
/* 0500 */ blez   $t6, .L5D4
/* 0504 */ lui    $at, 0x4288
/* 0508 */ mtc1   $at, $f24
/* 050C */ lui    $at, 0x4234
/* 0510 */ mtc1   $at, $f22
/* 0514 */ lw     $at, GOT_ro($gp)
/* 0518 */ addiu  $s4, $s2, 0x18
/* 051C */ or     $s0, $v0, $zero
/* 0520 */ lwc1   $f20, %lo(ro_50)($at)
.L524:
/* 0524 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0528 */ lw     $a1, 0x0($s0)
/* 052C */ or     $a0, $s4, $zero
/* 0530 */ jalr   $t9
/* 0534 */ addiu  $a1, $a1, 0x18
/* 0538 */ c.lt.s $f0, $f22
/* 053C */ lw     $gp, 0x40($sp)
/* 0540 */ bc1fl  .L57C
/* 0544 */ c.lt.s $f0, $f24
/* 0548 */ lw     $v0, 0x0($s0)
/* 054C */ lwc1   $f6, 0x10($s2)
/* 0550 */ lwc1   $f4, 0x10($v0)
/* 0554 */ c.lt.s $f4, $f6
/* 0558 */ nop
/* 055C */ bc1fl  .L5C0
/* 0560 */ lw     $t9, 0x60($sp)
/* 0564 */ lbu    $t7, 0xAF($v0)
/* 0568 */ addiu  $s3, $s3, 0x1
/* 056C */ ori    $t8, $t7, 0x8
/* 0570 */ b      .L5BC
/* 0574 */ sb     $t8, 0xAF($v0)
/* 0578 */ c.lt.s $f0, $f24
.L57C:
/* 057C */ nop
/* 0580 */ bc1fl  .L5C0
/* 0584 */ lw     $t9, 0x60($sp)
/* 0588 */ lw     $v0, 0x0($s0)
/* 058C */ lwc1   $f8, 0xC($s2)
/* 0590 */ lwc1   $f0, 0xC($v0)
/* 0594 */ lwc1   $f2, 0x14($v0)
/* 0598 */ sub.s  $f10, $f8, $f0
/* 059C */ mul.s  $f16, $f10, $f20
/* 05A0 */ add.s  $f18, $f0, $f16
/* 05A4 */ swc1   $f18, 0xC($v0)
/* 05A8 */ lwc1   $f4, 0x14($s2)
/* 05AC */ sub.s  $f6, $f4, $f2
/* 05B0 */ mul.s  $f8, $f6, $f20
/* 05B4 */ add.s  $f10, $f2, $f8
/* 05B8 */ swc1   $f10, 0x14($v0)
.L5BC:
/* 05BC */ lw     $t9, 0x60($sp)
.L5C0:
/* 05C0 */ addiu  $s1, $s1, 0x1
/* 05C4 */ addiu  $s0, $s0, 0x4
/* 05C8 */ slt    $at, $s1, $t9
/* 05CC */ bnez   $at, .L524
/* 05D0 */ nop
.L5D4:
/* 05D4 */ lw     $t0, 0x74($sp)
/* 05D8 */ andi   $s0, $s3, 0xFF
/* 05DC */ lbu    $v0, 0x0($t0)
/* 05E0 */ slt    $at, $v0, $s0
/* 05E4 */ beql   $at, $zero, .L618
/* 05E8 */ lbu    $t4, 0x7B($sp)
/* 05EC */ lw     $t9, GOT_bitTableSet($gp)
/* 05F0 */ addiu  $a0, $zero, 0x424
/* 05F4 */ addiu  $a1, $zero, 0x1
/* 05F8 */ jalr   $t9
/* 05FC */ nop
/* 0600 */ lw     $t1, 0x74($sp)
/* 0604 */ lw     $gp, 0x40($sp)
/* 0608 */ lbu    $t2, 0x0($t1)
/* 060C */ addiu  $t3, $t2, 0x1
/* 0610 */ sb     $t3, 0x0($t1)
/* 0614 */ lbu    $t4, 0x7B($sp)
.L618:
/* 0618 */ bnel   $s3, $t4, .L63C
/* 061C */ lw     $t5, 0x74($sp)
/* 0620 */ lw     $t9, GOT_bitTableSet($gp)
/* 0624 */ addiu  $a0, $zero, 0x425
/* 0628 */ addiu  $a1, $zero, 0x1
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lw     $gp, 0x40($sp)
/* 0638 */ lw     $t5, 0x74($sp)
.L63C:
/* 063C */ sb     $s3, 0x0($t5)
/* 0640 */ lw     $ra, 0x44($sp)
/* 0644 */ ldc1   $f20, 0x10($sp)
/* 0648 */ ldc1   $f22, 0x18($sp)
/* 064C */ ldc1   $f24, 0x20($sp)
/* 0650 */ lw     $s0, 0x2C($sp)
/* 0654 */ lw     $s1, 0x30($sp)
/* 0658 */ lw     $s2, 0x34($sp)
/* 065C */ lw     $s3, 0x38($sp)
/* 0660 */ lw     $s4, 0x3C($sp)
/* 0664 */ jr     $ra
/* 0668 */ addiu  $sp, $sp, 0x70
/* 066C */ nop

dll_rodata
ro_0:
    .asciz " Egg Added "
    .balign 4
    .asciz " Egg Count %i "
    .balign 4
    .asciz " Egg taken Away "
    .balign 4
    .asciz " Have Dropped off All the eggs "
    .balign 4
ro_50:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
