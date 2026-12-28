# DLL 348 (id 0x808B): texscroll (objects: texscroll)
# text 0x690, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   texscroll_ctor
dll_dtor   texscroll_dtor
dll_export texscroll_setup  # 0
dll_export texscroll_control  # 1
dll_export texscroll_update  # 2
dll_export texscroll_print  # 3
dll_export texscroll_free  # 4
dll_export texscroll_getModelFlags  # 5
dll_export texscroll_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import D_8008C950, 0x14
got_import trackFindBlock, 0x18
got_import trackGetBlockByIndex, 0x1C
got_import objDrawModel, 0x20
got_import mapSetupGetList, 0x24
got_import func_8003E960, 0x28
dll_gp_relocs
    .word texscroll_setup
    .word texscroll_control
    .word texscroll_print
    .word texscroll_findTexture
dll_data_relocs
dll_got_end

dll_text

glabel texscroll_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel texscroll_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel texscroll_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ lw     $a3, 0xB8($a0)
/* 0034 */ addiu  $t6, $zero, 0x1
/* 0038 */ beql   $a3, $zero, .L98
/* 003C */ lw     $ra, 0x1C($sp)
/* 0040 */ sh     $t6, 0x2($a3)
/* 0044 */ lb     $t7, 0x1E($a1)
/* 0048 */ sh     $t7, 0x4($a3)
/* 004C */ lb     $t8, 0x1F($a1)
/* 0050 */ sw     $zero, 0xC($a3)
/* 0054 */ sb     $zero, 0x18($a3)
/* 0058 */ sh     $t8, 0x6($a3)
/* 005C */ lh     $t9, 0x1A($a1)
/* 0060 */ bnez   $a2, .L70
/* 0064 */ sh     $t9, 0x14($a3)
/* 0068 */ sh     $zero, 0x8($a3)
/* 006C */ sh     $zero, 0xA($a3)
.L70:
/* 0070 */ lw     $t9, GOT_text($gp)
/* 0074 */ or     $a1, $a3, $zero
/* 0078 */ sw     $a3, 0x24($sp)
/* 007C */ addiu  $t9, $t9, %lo(texscroll_findTexture)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $a3, 0x24($sp)
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ sh     $zero, 0x2($a3)
/* 0094 */ lw     $ra, 0x1C($sp)
.L98:
/* 0098 */ addiu  $sp, $sp, 0x28
/* 009C */ jr     $ra
/* 00A0 */ nop

# export 1
glabel texscroll_control
/* 00A4 */ lui    $gp, 0x0
/* 00A8 */ ori    $gp, $gp, 0x0
/* 00AC */ nop
/* 00B0 */ addiu  $sp, $sp, -0x48
/* 00B4 */ sw     $s0, 0x14($sp)
/* 00B8 */ or     $s0, $a0, $zero
/* 00BC */ sw     $ra, 0x3C($sp)
/* 00C0 */ sw     $fp, 0x38($sp)
/* 00C4 */ sw     $gp, 0x34($sp)
/* 00C8 */ sw     $s7, 0x30($sp)
/* 00CC */ sw     $s6, 0x2C($sp)
/* 00D0 */ sw     $s5, 0x28($sp)
/* 00D4 */ sw     $s4, 0x24($sp)
/* 00D8 */ sw     $s3, 0x20($sp)
/* 00DC */ sw     $s2, 0x1C($sp)
/* 00E0 */ sw     $s1, 0x18($sp)
/* 00E4 */ lw     $s6, 0xB8($s0)
/* 00E8 */ addiu  $at, $zero, -0x1
/* 00EC */ lh     $a1, 0x14($s6)
/* 00F0 */ beq    $a1, $at, .L110
/* 00F4 */ nop
/* 00F8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00FC */ or     $a0, $a1, $zero
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ beqz   $v0, .L4C4
/* 010C */ lw     $gp, 0x34($sp)
.L110:
/* 0110 */ lw     $s2, GOT_D_8008C950($gp)
/* 0114 */ lw     $t6, 0xC($s6)
/* 0118 */ lbu    $t7, 0x0($s2)
/* 011C */ addu   $t8, $t6, $t7
/* 0120 */ sw     $t8, 0xC($s6)
/* 0124 */ lw     $t9, GOT_trackFindBlock($gp)
/* 0128 */ lw     $a2, 0x14($s0)
/* 012C */ lwc1   $f14, 0x10($s0)
/* 0130 */ jalr   $t9
/* 0134 */ lwc1   $f12, 0xC($s0)
/* 0138 */ lw     $gp, 0x34($sp)
/* 013C */ or     $a0, $v0, $zero
/* 0140 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $gp, 0x34($sp)
/* 0150 */ bnez   $v0, .L16C
/* 0154 */ or     $s1, $v0, $zero
/* 0158 */ addiu  $t9, $zero, 0x1
/* 015C */ addiu  $t6, $zero, 0x1
/* 0160 */ sh     $t9, 0x2($s6)
/* 0164 */ b      .L4C4
/* 0168 */ sb     $t6, 0x19($s6)
.L16C:
/* 016C */ lbu    $t7, 0x19($s6)
/* 0170 */ beql   $t7, $zero, .L19C
/* 0174 */ lh     $a0, 0x0($s6)
/* 0178 */ lw     $t9, GOT_text($gp)
/* 017C */ or     $a0, $s0, $zero
/* 0180 */ or     $a1, $s6, $zero
/* 0184 */ addiu  $t9, $t9, %lo(texscroll_findTexture)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x34($sp)
/* 0194 */ sb     $zero, 0x19($s6)
/* 0198 */ lh     $a0, 0x0($s6)
.L19C:
/* 019C */ lbu    $t8, 0x4A($s1)
/* 01A0 */ slt    $at, $a0, $t8
/* 01A4 */ bnel   $at, $zero, .L1B8
/* 01A8 */ lw     $t9, 0x0($s1)
/* 01AC */ sh     $zero, 0x0($s6)
/* 01B0 */ lh     $a0, 0x0($s6)
/* 01B4 */ lw     $t9, 0x0($s1)
.L1B8:
/* 01B8 */ sll    $t6, $a0, 2
/* 01BC */ subu   $t6, $t6, $a0
/* 01C0 */ sll    $t6, $t6, 2
/* 01C4 */ addu   $t7, $t9, $t6
/* 01C8 */ lw     $v0, 0x0($t7)
/* 01CC */ lbu    $v1, 0x0($s2)
/* 01D0 */ lh     $t6, 0x2($s6)
/* 01D4 */ lbu    $t1, 0x0($v0)
/* 01D8 */ lbu    $t2, 0x1($v0)
/* 01DC */ lh     $a1, 0x4($s6)
/* 01E0 */ sll    $t8, $t1, 6
/* 01E4 */ sll    $t9, $t2, 6
/* 01E8 */ or     $t1, $t8, $zero
/* 01EC */ or     $t2, $t9, $zero
/* 01F0 */ lh     $a2, 0x6($s6)
/* 01F4 */ or     $a3, $v1, $zero
/* 01F8 */ beqz   $t6, .L2D4
/* 01FC */ or     $t0, $v1, $zero
/* 0200 */ beqz   $a1, .L268
/* 0204 */ sll    $t8, $t8, 4
/* 0208 */ div    $zero, $t8, $a1
/* 020C */ mflo   $t9
/* 0210 */ lw     $t7, 0xC($s6)
/* 0214 */ bnez   $a1, .L220
/* 0218 */ nop
/* 021C */ break  7
.L220:
/* 0220 */ addiu  $at, $zero, -0x1
/* 0224 */ bne    $a1, $at, .L238
/* 0228 */ lui    $at, 0x8000
/* 022C */ bne    $t8, $at, .L238
/* 0230 */ nop
/* 0234 */ break  6
.L238:
/* 0238 */ div    $zero, $t7, $t9
/* 023C */ mfhi   $t6
/* 0240 */ addu   $a3, $v1, $t6
/* 0244 */ bnez   $t9, .L250
/* 0248 */ nop
/* 024C */ break  7
.L250:
/* 0250 */ addiu  $at, $zero, -0x1
/* 0254 */ bne    $t9, $at, .L268
/* 0258 */ lui    $at, 0x8000
/* 025C */ bne    $t7, $at, .L268
/* 0260 */ nop
/* 0264 */ break  6
.L268:
/* 0268 */ beqz   $a2, .L2D0
/* 026C */ sll    $t7, $t2, 4
/* 0270 */ div    $zero, $t7, $a2
/* 0274 */ mflo   $t9
/* 0278 */ lw     $t8, 0xC($s6)
/* 027C */ bnez   $a2, .L288
/* 0280 */ nop
/* 0284 */ break  7
.L288:
/* 0288 */ addiu  $at, $zero, -0x1
/* 028C */ bne    $a2, $at, .L2A0
/* 0290 */ lui    $at, 0x8000
/* 0294 */ bne    $t7, $at, .L2A0
/* 0298 */ nop
/* 029C */ break  6
.L2A0:
/* 02A0 */ div    $zero, $t8, $t9
/* 02A4 */ mfhi   $t6
/* 02A8 */ addu   $t0, $v1, $t6
/* 02AC */ bnez   $t9, .L2B8
/* 02B0 */ nop
/* 02B4 */ break  7
.L2B8:
/* 02B8 */ addiu  $at, $zero, -0x1
/* 02BC */ bne    $t9, $at, .L2D0
/* 02C0 */ lui    $at, 0x8000
/* 02C4 */ bne    $t8, $at, .L2D0
/* 02C8 */ nop
/* 02CC */ break  6
.L2D0:
/* 02D0 */ sh     $zero, 0x2($s6)
.L2D4:
/* 02D4 */ multu  $a1, $a3
/* 02D8 */ lh     $s7, 0x8($s6)
/* 02DC */ lh     $fp, 0xA($s6)
/* 02E0 */ or     $s4, $zero, $zero
/* 02E4 */ mflo   $a1
/* 02E8 */ addu   $s7, $s7, $a1
/* 02EC */ andi   $t7, $s7, 0x3
/* 02F0 */ multu  $a2, $t0
/* 02F4 */ sh     $t7, 0x8($s6)
/* 02F8 */ mflo   $a2
/* 02FC */ addu   $fp, $fp, $a2
/* 0300 */ andi   $t8, $fp, 0x3
/* 0304 */ sh     $t8, 0xA($s6)
/* 0308 */ lh     $t9, 0x30($s1)
/* 030C */ lw     $v0, 0xC($s1)
/* 0310 */ lw     $s5, 0x4($s1)
/* 0314 */ andi   $t6, $t9, 0x1
/* 0318 */ sll    $t7, $t6, 2
/* 031C */ addu   $t8, $s1, $t7
/* 0320 */ lw     $s3, 0x20($t8)
/* 0324 */ sw     $s1, 0x44($sp)
/* 0328 */ lh     $t6, 0x36($s1)
/* 032C */ or     $t9, $s1, $zero
/* 0330 */ or     $t3, $v0, $zero
/* 0334 */ blezl  $t6, .L4C8
/* 0338 */ lw     $ra, 0x3C($sp)
/* 033C */ lh     $t7, 0x0($s6)
.L340:
/* 0340 */ lbu    $t8, 0x12($t3)
/* 0344 */ or     $t0, $zero, $zero
/* 0348 */ or     $a1, $zero, $zero
/* 034C */ bne    $t7, $t8, .L4A8
/* 0350 */ or     $a3, $zero, $zero
/* 0354 */ lh     $a2, 0x4($t3)
/* 0358 */ lh     $v1, 0x1C($t3)
/* 035C */ addiu  $a0, $zero, 0x1
/* 0360 */ or     $s1, $zero, $zero
/* 0364 */ slt    $at, $a2, $v1
/* 0368 */ beqz   $at, .L408
/* 036C */ or     $s2, $zero, $zero
/* 0370 */ sll    $t9, $a2, 4
/* 0374 */ addu   $v0, $s5, $t9
/* 0378 */ sra    $t4, $s7, 2
/* 037C */ sra    $t5, $fp, 2
/* 0380 */ negu   $ra, $t1
/* 0384 */ negu   $s0, $t2
.L388:
/* 0388 */ lh     $t6, 0x8($v0)
/* 038C */ lh     $t8, 0xA($v0)
/* 0390 */ or     $t0, $t0, $a0
/* 0394 */ addu   $t7, $t6, $t4
/* 0398 */ sh     $t7, 0x8($v0)
/* 039C */ lh     $v1, 0x8($v0)
/* 03A0 */ addu   $t9, $t8, $t5
/* 03A4 */ sh     $t9, 0xA($v0)
/* 03A8 */ slt    $at, $t1, $v1
/* 03AC */ beqz   $at, .L3B8
/* 03B0 */ sll    $t6, $a0, 1
/* 03B4 */ or     $a1, $a1, $a0
.L3B8:
/* 03B8 */ slt    $at, $v1, $ra
/* 03BC */ beql   $at, $zero, .L3CC
/* 03C0 */ lh     $v1, 0xA($v0)
/* 03C4 */ or     $a1, $a1, $a0
/* 03C8 */ lh     $v1, 0xA($v0)
.L3CC:
/* 03CC */ slt    $at, $t2, $v1
/* 03D0 */ beql   $at, $zero, .L3E0
/* 03D4 */ slt    $at, $v1, $s0
/* 03D8 */ or     $a3, $a3, $a0
/* 03DC */ slt    $at, $v1, $s0
.L3E0:
/* 03E0 */ beql   $at, $zero, .L3F0
/* 03E4 */ lh     $v1, 0x1C($t3)
/* 03E8 */ or     $a3, $a3, $a0
/* 03EC */ lh     $v1, 0x1C($t3)
.L3F0:
/* 03F0 */ addiu  $a2, $a2, 0x1
/* 03F4 */ addiu  $v0, $v0, 0x10
/* 03F8 */ slt    $at, $a2, $v1
/* 03FC */ bnez   $at, .L388
/* 0400 */ or     $a0, $t6, $zero
/* 0404 */ lh     $a2, 0x4($t3)
.L408:
/* 0408 */ bne    $a1, $t0, .L414
/* 040C */ slt    $at, $a2, $v1
/* 0410 */ addiu  $s1, $zero, 0x1
.L414:
/* 0414 */ bne    $a3, $t0, .L420
/* 0418 */ sll    $t7, $a2, 4
/* 041C */ addiu  $s2, $zero, 0x1
.L420:
/* 0420 */ beqz   $at, .L4A8
/* 0424 */ addu   $v0, $s5, $t7
.L428:
/* 0428 */ beqz   $s1, .L450
/* 042C */ nop
/* 0430 */ lh     $v1, 0x8($v0)
/* 0434 */ slt    $at, $t1, $v1
/* 0438 */ beqz   $at, .L44C
/* 043C */ addu   $t9, $v1, $t1
/* 0440 */ subu   $t8, $v1, $t1
/* 0444 */ b      .L450
/* 0448 */ sh     $t8, 0x8($v0)
.L44C:
/* 044C */ sh     $t9, 0x8($v0)
.L450:
/* 0450 */ beql   $s2, $zero, .L47C
/* 0454 */ lh     $t9, 0x8($v0)
/* 0458 */ lh     $v1, 0xA($v0)
/* 045C */ slt    $at, $t2, $v1
/* 0460 */ beqz   $at, .L474
/* 0464 */ addu   $t7, $v1, $t2
/* 0468 */ subu   $t6, $v1, $t2
/* 046C */ b      .L478
/* 0470 */ sh     $t6, 0xA($v0)
.L474:
/* 0474 */ sh     $t7, 0xA($v0)
.L478:
/* 0478 */ lh     $t9, 0x8($v0)
.L47C:
/* 047C */ sll    $t8, $a2, 4
/* 0480 */ addu   $v1, $t8, $s3
/* 0484 */ sh     $t9, 0x8($v1)
/* 0488 */ lh     $t6, 0xA($v0)
/* 048C */ addiu  $a2, $a2, 0x1
/* 0490 */ addiu  $v0, $v0, 0x10
/* 0494 */ sh     $t6, 0xA($v1)
/* 0498 */ lh     $t7, 0x1C($t3)
/* 049C */ slt    $at, $a2, $t7
/* 04A0 */ bnez   $at, .L428
/* 04A4 */ nop
.L4A8:
/* 04A8 */ lw     $t8, 0x44($sp)
/* 04AC */ addiu  $s4, $s4, 0x1
/* 04B0 */ addiu  $t3, $t3, 0x18
/* 04B4 */ lh     $t9, 0x36($t8)
/* 04B8 */ slt    $at, $s4, $t9
/* 04BC */ bnel   $at, $zero, .L340
/* 04C0 */ lh     $t7, 0x0($s6)
.L4C4:
/* 04C4 */ lw     $ra, 0x3C($sp)
.L4C8:
/* 04C8 */ lw     $s0, 0x14($sp)
/* 04CC */ lw     $s1, 0x18($sp)
/* 04D0 */ lw     $s2, 0x1C($sp)
/* 04D4 */ lw     $s3, 0x20($sp)
/* 04D8 */ lw     $s4, 0x24($sp)
/* 04DC */ lw     $s5, 0x28($sp)
/* 04E0 */ lw     $s6, 0x2C($sp)
/* 04E4 */ lw     $s7, 0x30($sp)
/* 04E8 */ lw     $fp, 0x38($sp)
/* 04EC */ jr     $ra
/* 04F0 */ addiu  $sp, $sp, 0x48

# export 2
glabel texscroll_update
/* 04F4 */ sw     $a0, 0x0($sp)
/* 04F8 */ jr     $ra
/* 04FC */ nop

# export 3
glabel texscroll_print
/* 0500 */ lui    $gp, 0x0
/* 0504 */ ori    $gp, $gp, 0x0
/* 0508 */ nop
/* 050C */ addiu  $sp, $sp, -0x28
/* 0510 */ sw     $ra, 0x24($sp)
/* 0514 */ sw     $gp, 0x20($sp)
/* 0518 */ lb     $t6, 0x3F($sp)
/* 051C */ lw     $t7, 0x38($sp)
/* 0520 */ lui    $at, 0x3F80
/* 0524 */ beql   $t6, $zero, .L548
/* 0528 */ lw     $ra, 0x24($sp)
/* 052C */ lw     $t9, GOT_objDrawModel($gp)
/* 0530 */ mtc1   $at, $f18
/* 0534 */ sw     $t7, 0x10($sp)
/* 0538 */ jalr   $t9
/* 053C */ swc1   $f18, 0x14($sp)
/* 0540 */ lw     $gp, 0x20($sp)
/* 0544 */ lw     $ra, 0x24($sp)
.L548:
/* 0548 */ addiu  $sp, $sp, 0x28
/* 054C */ jr     $ra
/* 0550 */ nop

# export 4
glabel texscroll_free
/* 0554 */ sw     $a0, 0x0($sp)
/* 0558 */ sw     $a1, 0x4($sp)
/* 055C */ jr     $ra
/* 0560 */ nop

# export 5
glabel texscroll_getModelFlags
/* 0564 */ sw     $a0, 0x0($sp)
/* 0568 */ or     $v0, $zero, $zero
/* 056C */ jr     $ra
/* 0570 */ nop

# export 6
glabel texscroll_getStateSize
/* 0574 */ sw     $a0, 0x0($sp)
/* 0578 */ sw     $a1, 0x4($sp)
/* 057C */ addiu  $v0, $zero, 0x1C
/* 0580 */ jr     $ra
/* 0584 */ nop

# finds the place of its texture in the list of the map block
glabel texscroll_findTexture
/* 0588 */ lui    $gp, 0x0
/* 058C */ ori    $gp, $gp, 0x0
/* 0590 */ nop
/* 0594 */ addiu  $sp, $sp, -0x38
/* 0598 */ sw     $ra, 0x1C($sp)
/* 059C */ sw     $gp, 0x18($sp)
/* 05A0 */ sw     $a1, 0x3C($sp)
/* 05A4 */ lw     $t6, 0x4C($a0)
/* 05A8 */ lw     $t9, GOT_trackFindBlock($gp)
/* 05AC */ sw     $t6, 0x24($sp)
/* 05B0 */ lw     $a2, 0x14($a0)
/* 05B4 */ lwc1   $f14, 0x10($a0)
/* 05B8 */ jalr   $t9
/* 05BC */ lwc1   $f12, 0xC($a0)
/* 05C0 */ lw     $gp, 0x18($sp)
/* 05C4 */ or     $a0, $v0, $zero
/* 05C8 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ lw     $gp, 0x18($sp)
/* 05D8 */ bnez   $v0, .L5F0
/* 05DC */ or     $a2, $v0, $zero
/* 05E0 */ lw     $t8, 0x3C($sp)
/* 05E4 */ addiu  $t7, $zero, 0x1
/* 05E8 */ b      .L680
/* 05EC */ sb     $t7, 0x19($t8)
.L5F0:
/* 05F0 */ lw     $t9, GOT_mapSetupGetList($gp)
/* 05F4 */ addiu  $a0, $zero, 0xE
/* 05F8 */ sw     $a2, 0x34($sp)
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x18($sp)
/* 0608 */ beqz   $v0, .L680
/* 060C */ lw     $a2, 0x34($sp)
/* 0610 */ lw     $t9, 0x24($sp)
/* 0614 */ lh     $t0, 0x18($t9)
/* 0618 */ lw     $t9, GOT_func_8003E960($gp)
/* 061C */ sll    $t1, $t0, 2
/* 0620 */ addu   $t2, $v0, $t1
/* 0624 */ lw     $a0, 0x0($t2)
/* 0628 */ sw     $a2, 0x34($sp)
/* 062C */ jalr   $t9
/* 0630 */ negu   $a0, $a0
/* 0634 */ lw     $gp, 0x18($sp)
/* 0638 */ beqz   $v0, .L680
/* 063C */ lw     $a2, 0x34($sp)
/* 0640 */ lbu    $a1, 0x4A($a2)
/* 0644 */ or     $a0, $zero, $zero
/* 0648 */ lw     $t4, 0x3C($sp)
/* 064C */ blez   $a1, .L674
/* 0650 */ nop
/* 0654 */ lw     $v1, 0x0($a2)
.L658:
/* 0658 */ lw     $t3, 0x0($v1)
/* 065C */ beq    $v0, $t3, .L674
/* 0660 */ nop
/* 0664 */ addiu  $a0, $a0, 0x1
/* 0668 */ slt    $at, $a0, $a1
/* 066C */ bnez   $at, .L658
/* 0670 */ addiu  $v1, $v1, 0xC
.L674:
/* 0674 */ beql   $a0, $a1, .L684
/* 0678 */ lw     $ra, 0x1C($sp)
/* 067C */ sh     $a0, 0x0($t4)
.L680:
/* 0680 */ lw     $ra, 0x1C($sp)
.L684:
/* 0684 */ addiu  $sp, $sp, 0x38
/* 0688 */ jr     $ra
/* 068C */ nop

dll_rodata
ro_0:
    .asciz "TEXSCROLL: no scroll table\n"
    .balign 4
    .asciz "TEXSCROLL: cannot find texture '%d'\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
