# DLL 783 (id 0x823E): WCTile (objects: WCTile)
# text 0x5D0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCTile_ctor
dll_dtor   WCTile_dtor
dll_export WCTile_setup  # 0
dll_export WCTile_control  # 1
dll_export WCTile_update  # 2
dll_export WCTile_print  # 3
dll_export WCTile_free  # 4
dll_export WCTile_getModelFlags  # 5
dll_export WCTile_getStateSize  # 6
dll_header_end

dll_got
got_import objFindNearestInGroup, 0x10
got_import D_8008C958, 0x14
got_import gDLL_newday, 0x18
got_import bitTableGet, 0x1C
got_import D_8008C950, 0x20
got_import objDrawModel, 0x24
dll_gp_relocs
    .word WCTile_setup
    .word WCTile_control
    .word WCTile_print
dll_data_relocs
dll_got_end

dll_text

glabel WCTile_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCTile_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCTile_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lui    $at, 0x41C8
/* 002C */ mtc1   $at, $f6
/* 0030 */ lwc1   $f4, 0xC($a1)
/* 0034 */ lw     $t8, 0x50($a0)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ add.s  $f8, $f4, $f6
/* 0040 */ swc1   $f8, 0x10($a0)
/* 0044 */ lb     $t6, 0x19($a1)
/* 0048 */ sb     $t6, 0xAD($a0)
/* 004C */ lb     $t7, 0xAD($a0)
/* 0050 */ lb     $t9, 0x5D($t8)
/* 0054 */ slt    $at, $t7, $t9
/* 0058 */ bnel   $at, $zero, .L68
/* 005C */ lh     $t0, 0x1A($a1)
/* 0060 */ sb     $zero, 0xAD($a0)
/* 0064 */ lh     $t0, 0x1A($a1)
.L68:
/* 0068 */ sh     $t0, 0xC($v0)
/* 006C */ lw     $v1, 0x64($a0)
/* 0070 */ lw     $t1, 0x30($v1)
/* 0074 */ ori    $t2, $t1, 0x810
/* 0078 */ sw     $t2, 0x30($v1)
/* 007C */ sb     $zero, 0x36($a0)
/* 0080 */ jr     $ra
/* 0084 */ nop

# export 1
glabel WCTile_control
/* 0088 */ lui    $gp, 0x0
/* 008C */ ori    $gp, $gp, 0x0
/* 0090 */ nop
/* 0094 */ addiu  $sp, $sp, -0x48
/* 0098 */ sw     $s1, 0x24($sp)
/* 009C */ or     $s1, $a0, $zero
/* 00A0 */ sw     $ra, 0x2C($sp)
/* 00A4 */ sw     $gp, 0x28($sp)
/* 00A8 */ sw     $s0, 0x20($sp)
/* 00AC */ lw     $at, GOT_ro($gp)
/* 00B0 */ lwc1   $f4, %lo(ro_0)($at)
/* 00B4 */ swc1   $f4, 0x44($sp)
/* 00B8 */ lw     $s0, 0xB8($s1)
/* 00BC */ lw     $t6, 0x0($s0)
/* 00C0 */ bnez   $t6, .LEC
/* 00C4 */ nop
/* 00C8 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 00CC */ addiu  $a0, $zero, 0xA
/* 00D0 */ or     $a1, $s1, $zero
/* 00D4 */ jalr   $t9
/* 00D8 */ addiu  $a2, $sp, 0x44
/* 00DC */ lw     $gp, 0x28($sp)
/* 00E0 */ sw     $v0, 0x0($s0)
/* 00E4 */ b      .L4FC
/* 00E8 */ sb     $zero, 0x36($s1)
.LEC:
/* 00EC */ lw     $at, GOT_D_8008C958($gp)
/* 00F0 */ lh     $t1, 0x0($s1)
/* 00F4 */ lwc1   $f6, 0x0($at)
/* 00F8 */ lui    $at, 0x4334
/* 00FC */ mtc1   $at, $f8
/* 0100 */ addiu  $at, $zero, 0x5
/* 0104 */ mul.s  $f10, $f6, $f8
/* 0108 */ trunc.w.s $f16, $f10
/* 010C */ mfc1   $t8, $f16
/* 0110 */ nop
/* 0114 */ sll    $t9, $t8, 16
/* 0118 */ sra    $t0, $t9, 16
/* 011C */ addu   $t2, $t1, $t0
/* 0120 */ sh     $t2, 0x0($s1)
/* 0124 */ lh     $t3, 0xE($s0)
/* 0128 */ beql   $t3, $at, .L1DC
/* 012C */ lhu    $t4, 0xE($s0)
/* 0130 */ lw     $t4, GOT_gDLL_newday($gp)
/* 0134 */ addiu  $a0, $sp, 0x40
/* 0138 */ lw     $t4, 0x0($t4)
/* 013C */ lw     $t5, 0x0($t4)
/* 0140 */ lw     $t9, 0x24($t5)  # gDLL_newday[8]
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ sb     $v0, 0x3B($sp)
/* 0150 */ lb     $t6, 0xAD($s1)
/* 0154 */ addiu  $at, $zero, 0x1
/* 0158 */ lw     $gp, 0x28($sp)
/* 015C */ bne    $t6, $at, .L1A0
/* 0160 */ nop
/* 0164 */ lw     $t9, GOT_bitTableGet($gp)
/* 0168 */ addiu  $a0, $zero, 0x812
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ beqz   $v0, .L188
/* 0178 */ lw     $gp, 0x28($sp)
/* 017C */ addiu  $t7, $zero, 0x5
/* 0180 */ b      .L1D8
/* 0184 */ sh     $t7, 0xE($s0)
.L188:
/* 0188 */ lbu    $t8, 0x3B($sp)
/* 018C */ addiu  $t1, $zero, 0x3
/* 0190 */ beql   $t8, $zero, .L1DC
/* 0194 */ lhu    $t4, 0xE($s0)
/* 0198 */ b      .L1D8
/* 019C */ sh     $t1, 0xE($s0)
.L1A0:
/* 01A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01A4 */ addiu  $a0, $zero, 0x813
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ beqz   $v0, .L1C4
/* 01B4 */ lw     $gp, 0x28($sp)
/* 01B8 */ addiu  $t0, $zero, 0x5
/* 01BC */ b      .L1D8
/* 01C0 */ sh     $t0, 0xE($s0)
.L1C4:
/* 01C4 */ lbu    $t2, 0x3B($sp)
/* 01C8 */ addiu  $t3, $zero, 0x3
/* 01CC */ bnel   $t2, $zero, .L1DC
/* 01D0 */ lhu    $t4, 0xE($s0)
/* 01D4 */ sh     $t3, 0xE($s0)
.L1D8:
/* 01D8 */ lhu    $t4, 0xE($s0)
.L1DC:
/* 01DC */ sltiu  $at, $t4, 0x6
/* 01E0 */ beqz   $at, .L450
/* 01E4 */ nop
/* 01E8 */ lw     $at, GOT_ro($gp)
/* 01EC */ sll    $t4, $t4, 2
/* 01F0 */ addu   $at, $at, $t4
/* 01F4 */ lw     $t4, %lo(jtbl_4)($at)
/* 01F8 */ addu   $t4, $t4, $gp
/* 01FC */ jr     $t4
/* 0200 */ nop
.L204:
/* 0204 */ lb     $t5, 0xAD($s1)
/* 0208 */ addiu  $at, $zero, 0x1
/* 020C */ bnel   $t5, $at, .L278
/* 0210 */ lw     $t3, 0x0($s0)
/* 0214 */ lw     $t9, 0x0($s0)
/* 0218 */ lh     $a0, 0xC($s0)
/* 021C */ addiu  $a1, $s0, 0x8
/* 0220 */ lw     $t6, 0x68($t9)
/* 0224 */ addiu  $a2, $s0, 0xA
/* 0228 */ lw     $t7, 0x0($t6)
/* 022C */ lw     $t9, 0x30($t7)
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lh     $a1, 0x8($s0)
/* 023C */ lh     $a2, 0xA($s0)
/* 0240 */ addiu  $t8, $s1, 0x14
/* 0244 */ sw     $t8, 0x10($sp)
/* 0248 */ lw     $t1, 0x0($s0)
/* 024C */ lw     $gp, 0x28($sp)
/* 0250 */ or     $a0, $s1, $zero
/* 0254 */ lw     $t0, 0x68($t1)
/* 0258 */ addiu  $a3, $s1, 0xC
/* 025C */ lw     $t2, 0x0($t0)
/* 0260 */ lw     $t9, 0x20($t2)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ b      .L2D0
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ lw     $t3, 0x0($s0)
.L278:
/* 0278 */ lh     $a0, 0xC($s0)
/* 027C */ addiu  $a1, $s0, 0x8
/* 0280 */ lw     $t4, 0x68($t3)
/* 0284 */ addiu  $a2, $s0, 0xA
/* 0288 */ lw     $t5, 0x0($t4)
/* 028C */ lw     $t9, 0x4C($t5)
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lh     $a1, 0x8($s0)
/* 029C */ lh     $a2, 0xA($s0)
/* 02A0 */ addiu  $t6, $s1, 0x14
/* 02A4 */ sw     $t6, 0x10($sp)
/* 02A8 */ lw     $t7, 0x0($s0)
/* 02AC */ lw     $gp, 0x28($sp)
/* 02B0 */ or     $a0, $s1, $zero
/* 02B4 */ lw     $t8, 0x68($t7)
/* 02B8 */ addiu  $a3, $s1, 0xC
/* 02BC */ lw     $t1, 0x0($t8)
/* 02C0 */ lw     $t9, 0x3C($t1)
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x28($sp)
.L2D0:
/* 02D0 */ addiu  $t0, $zero, 0x1
/* 02D4 */ b      .L4FC
/* 02D8 */ sh     $t0, 0xE($s0)
.L2DC:
/* 02DC */ b      .L4FC
/* 02E0 */ sb     $zero, 0x36($s1)
.L2E4:
/* 02E4 */ b      .L4FC
/* 02E8 */ sb     $zero, 0x36($s1)
.L2EC:
/* 02EC */ lw     $t3, GOT_D_8008C950($gp)
/* 02F0 */ lbu    $t2, 0x36($s1)
/* 02F4 */ lbu    $t3, 0x0($t3)
/* 02F8 */ sll    $t4, $t3, 3
/* 02FC */ subu   $v0, $t2, $t4
/* 0300 */ bgezl  $v0, .L310
/* 0304 */ andi   $t5, $v0, 0xFF
/* 0308 */ or     $v0, $zero, $zero
/* 030C */ andi   $t5, $v0, 0xFF
.L310:
/* 0310 */ bnez   $t5, .L4FC
/* 0314 */ sb     $v0, 0x36($s1)
/* 0318 */ lb     $t6, 0xAD($s1)
/* 031C */ addiu  $at, $zero, 0x1
/* 0320 */ lbu    $t7, 0x3B($sp)
/* 0324 */ bnel   $t6, $at, .L3A0
/* 0328 */ lbu    $t6, 0x3B($sp)
/* 032C */ bnel   $t7, $zero, .L500
/* 0330 */ lw     $ra, 0x2C($sp)
/* 0334 */ lw     $t8, 0x0($s0)
/* 0338 */ lh     $a0, 0xC($s0)
/* 033C */ addiu  $a1, $s0, 0x8
/* 0340 */ lw     $t1, 0x68($t8)
/* 0344 */ addiu  $a2, $s0, 0xA
/* 0348 */ lw     $t9, 0x0($t1)
/* 034C */ lw     $t9, 0x30($t9)
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lh     $a1, 0x8($s0)
/* 035C */ lh     $a2, 0xA($s0)
/* 0360 */ addiu  $t0, $s1, 0x14
/* 0364 */ sw     $t0, 0x10($sp)
/* 0368 */ lw     $t3, 0x0($s0)
/* 036C */ lw     $gp, 0x28($sp)
/* 0370 */ or     $a0, $s1, $zero
/* 0374 */ lw     $t2, 0x68($t3)
/* 0378 */ addiu  $a3, $s1, 0xC
/* 037C */ lw     $t4, 0x0($t2)
/* 0380 */ lw     $t9, 0x20($t4)
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x28($sp)
/* 0390 */ addiu  $t5, $zero, 0x4
/* 0394 */ b      .L4FC
/* 0398 */ sh     $t5, 0xE($s0)
/* 039C */ lbu    $t6, 0x3B($sp)
.L3A0:
/* 03A0 */ beql   $t6, $zero, .L500
/* 03A4 */ lw     $ra, 0x2C($sp)
/* 03A8 */ lw     $t7, 0x0($s0)
/* 03AC */ lh     $a0, 0xC($s0)
/* 03B0 */ addiu  $a1, $s0, 0x8
/* 03B4 */ lw     $t8, 0x68($t7)
/* 03B8 */ addiu  $a2, $s0, 0xA
/* 03BC */ lw     $t1, 0x0($t8)
/* 03C0 */ lw     $t9, 0x4C($t1)
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lh     $a1, 0x8($s0)
/* 03D0 */ lh     $a2, 0xA($s0)
/* 03D4 */ addiu  $t0, $s1, 0x14
/* 03D8 */ sw     $t0, 0x10($sp)
/* 03DC */ lw     $t3, 0x0($s0)
/* 03E0 */ lw     $gp, 0x28($sp)
/* 03E4 */ or     $a0, $s1, $zero
/* 03E8 */ lw     $t2, 0x68($t3)
/* 03EC */ addiu  $a3, $s1, 0xC
/* 03F0 */ lw     $t4, 0x0($t2)
/* 03F4 */ lw     $t9, 0x3C($t4)
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lw     $gp, 0x28($sp)
/* 0404 */ addiu  $t5, $zero, 0x4
/* 0408 */ b      .L4FC
/* 040C */ sh     $t5, 0xE($s0)
.L410:
/* 0410 */ lw     $t7, GOT_D_8008C950($gp)
/* 0414 */ lbu    $t6, 0x36($s1)
/* 0418 */ addiu  $t0, $zero, 0x1
/* 041C */ lbu    $t7, 0x0($t7)
/* 0420 */ sll    $t8, $t7, 3
/* 0424 */ addu   $v0, $t6, $t8
/* 0428 */ slti   $at, $v0, 0xC9
/* 042C */ bnel   $at, $zero, .L43C
/* 0430 */ andi   $t1, $v0, 0xFF
/* 0434 */ addiu  $v0, $zero, 0xC8
/* 0438 */ andi   $t1, $v0, 0xFF
.L43C:
/* 043C */ slti   $at, $t1, 0xC8
/* 0440 */ bnez   $at, .L4FC
/* 0444 */ sb     $v0, 0x36($s1)
/* 0448 */ b      .L4FC
/* 044C */ sh     $t0, 0xE($s0)
.L450:
/* 0450 */ lw     $t2, GOT_D_8008C950($gp)
/* 0454 */ lbu    $t3, 0x36($s1)
/* 0458 */ lbu    $t2, 0x0($t2)
/* 045C */ sll    $t4, $t2, 3
/* 0460 */ addu   $v0, $t3, $t4
/* 0464 */ slti   $at, $v0, 0xC9
/* 0468 */ bnel   $at, $zero, .L478
/* 046C */ lb     $t9, 0xAD($s1)
/* 0470 */ addiu  $v0, $zero, 0xC8
/* 0474 */ lb     $t9, 0xAD($s1)
.L478:
/* 0478 */ addiu  $at, $zero, 0x1
/* 047C */ sb     $v0, 0x36($s1)
/* 0480 */ bnel   $t9, $at, .L4C8
/* 0484 */ lw     $t0, 0x0($s0)
/* 0488 */ lw     $t5, 0x0($s0)
/* 048C */ lh     $a0, 0x8($s0)
/* 0490 */ lh     $a1, 0xA($s0)
/* 0494 */ lw     $t7, 0x68($t5)
/* 0498 */ lw     $t6, 0x0($t7)
/* 049C */ lw     $t9, 0x2C($t6)
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lh     $t8, 0xC($s0)
/* 04AC */ lw     $gp, 0x28($sp)
/* 04B0 */ addiu  $t1, $zero, 0x2
/* 04B4 */ beql   $t8, $v0, .L500
/* 04B8 */ lw     $ra, 0x2C($sp)
/* 04BC */ b      .L4FC
/* 04C0 */ sh     $t1, 0xE($s0)
/* 04C4 */ lw     $t0, 0x0($s0)
.L4C8:
/* 04C8 */ lh     $a0, 0x8($s0)
/* 04CC */ lh     $a1, 0xA($s0)
/* 04D0 */ lw     $t2, 0x68($t0)
/* 04D4 */ lw     $t3, 0x0($t2)
/* 04D8 */ lw     $t9, 0x48($t3)
/* 04DC */ jalr   $t9
/* 04E0 */ nop
/* 04E4 */ lh     $t4, 0xC($s0)
/* 04E8 */ lw     $gp, 0x28($sp)
/* 04EC */ addiu  $t5, $zero, 0x2
/* 04F0 */ beql   $t4, $v0, .L500
/* 04F4 */ lw     $ra, 0x2C($sp)
/* 04F8 */ sh     $t5, 0xE($s0)
.L4FC:
/* 04FC */ lw     $ra, 0x2C($sp)
.L500:
/* 0500 */ lw     $s0, 0x20($sp)
/* 0504 */ lw     $s1, 0x24($sp)
/* 0508 */ jr     $ra
/* 050C */ addiu  $sp, $sp, 0x48

# export 2
glabel WCTile_update
/* 0510 */ sw     $a0, 0x0($sp)
/* 0514 */ jr     $ra
/* 0518 */ nop

# export 3
glabel WCTile_print
/* 051C */ lui    $gp, 0x0
/* 0520 */ ori    $gp, $gp, 0x0
/* 0524 */ nop
/* 0528 */ addiu  $sp, $sp, -0x28
/* 052C */ sw     $ra, 0x24($sp)
/* 0530 */ sw     $gp, 0x20($sp)
/* 0534 */ lb     $t6, 0x3F($sp)
/* 0538 */ lw     $t7, 0x38($sp)
/* 053C */ lui    $at, 0x3F80
/* 0540 */ beql   $t6, $zero, .L564
/* 0544 */ lw     $ra, 0x24($sp)
/* 0548 */ lw     $t9, GOT_objDrawModel($gp)
/* 054C */ mtc1   $at, $f18
/* 0550 */ sw     $t7, 0x10($sp)
/* 0554 */ jalr   $t9
/* 0558 */ swc1   $f18, 0x14($sp)
/* 055C */ lw     $gp, 0x20($sp)
/* 0560 */ lw     $ra, 0x24($sp)
.L564:
/* 0564 */ addiu  $sp, $sp, 0x28
/* 0568 */ jr     $ra
/* 056C */ nop

# export 4
glabel WCTile_free
/* 0570 */ sw     $a0, 0x0($sp)
/* 0574 */ sw     $a1, 0x4($sp)
/* 0578 */ jr     $ra
/* 057C */ nop

# export 5
glabel WCTile_getModelFlags
/* 0580 */ lw     $v0, 0x4C($a0)
/* 0584 */ lw     $t6, 0x50($a0)
/* 0588 */ lb     $v1, 0x19($v0)
/* 058C */ lb     $t7, 0x5D($t6)
/* 0590 */ slt    $at, $v1, $t7
/* 0594 */ bnel   $at, $zero, .L5A4
/* 0598 */ sll    $v0, $v1, 11
/* 059C */ or     $v1, $zero, $zero
/* 05A0 */ sll    $v0, $v1, 11
.L5A4:
/* 05A4 */ ori    $t8, $v0, 0x400
/* 05A8 */ or     $v0, $t8, $zero
/* 05AC */ jr     $ra
/* 05B0 */ nop

# export 6
glabel WCTile_getStateSize
/* 05B4 */ sw     $a0, 0x0($sp)
/* 05B8 */ sw     $a1, 0x4($sp)
/* 05BC */ addiu  $v0, $zero, 0x10
/* 05C0 */ jr     $ra
/* 05C4 */ nop
/* 05C8 */ nop
/* 05CC */ nop

dll_rodata
ro_0:
    .word 0x47C35000  # 100000f
jtbl_4:
    .gpword .L204
    .gpword .L450
    .gpword .L2DC
    .gpword .L2EC
    .gpword .L410
    .gpword .L2E4
    .word 0x00000000
