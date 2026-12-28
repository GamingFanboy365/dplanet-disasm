# DLL 515 (id 0x8132): SHswapstone (objects: SHswapstone)
# text 0xD80, rodata 0xD0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SHswapstone_ctor
dll_dtor   SHswapstone_dtor
dll_export SHswapstone_setup  # 0
dll_export SHswapstone_control  # 1
dll_export SHswapstone_update  # 2
dll_export SHswapstone_print  # 3
dll_export SHswapstone_free  # 4
dll_export SHswapstone_getModelFlags  # 5
dll_export SHswapstone_getStateSize  # 6
dll_header_end

dll_got
got_import trackGetMapAt, 0x10
got_import bitTableGet, 0x14
got_import bitTableSet, 0x18
got_import objSetAnim, 0x1C
got_import D_8008C958, 0x20
got_import objAdvanceAnim, 0x24
got_import objDrawModel, 0x28
got_import objGetPlayer, 0x2C
got_import objGetAttachPoint, 0x30
got_import func_8000F44C, 0x34
got_import menuRequest, 0x38
got_import gDLL_gameplay, 0x3C
got_import mapWarp, 0x40
got_import func_8000F45C, 0x44
got_import gDLL_screen, 0x48
got_import joyGetStickSteps, 0x4C
dll_gp_relocs
    .word SHswapstone_setup
    .word SHswapstone_control
    .word SHswapstone_print
    .word SHswapstone_getModelFlags
    .word SHswapstone_seqCallback
    .word SHswapstone_endCallback
    .word SHswapstone_checkChoice
    .word SHswapstone_getSpirit
    .word SHswapstone_hasItem
dll_data_relocs
dll_got_end

dll_text

glabel SHswapstone_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHswapstone_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHswapstone_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ lbu    $t6, 0x1A($a1)
/* 0038 */ lw     $t8, GOT_text($gp)
/* 003C */ lw     $v1, 0xB8($a0)
/* 0040 */ sll    $t7, $t6, 8
/* 0044 */ addiu  $t8, $t8, %lo(SHswapstone_seqCallback)
/* 0048 */ sh     $t7, 0x0($a0)
/* 004C */ sw     $t8, 0xBC($a0)
/* 0050 */ lw     $t9, GOT_trackGetMapAt($gp)
/* 0054 */ lwc1   $f12, 0xC($a0)
/* 0058 */ lwc1   $f14, 0x14($a0)
/* 005C */ sw     $a0, 0x28($sp)
/* 0060 */ jalr   $t9
/* 0064 */ sw     $v1, 0x24($sp)
/* 0068 */ addiu  $at, $zero, 0xE
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ lw     $v1, 0x24($sp)
/* 0074 */ bne    $v0, $at, .LAC
/* 0078 */ lw     $a0, 0x28($sp)
/* 007C */ lbu    $t2, 0x2($v1)
/* 0080 */ addiu  $t9, $zero, 0x883
/* 0084 */ addiu  $t0, $zero, 0x3EB
/* 0088 */ addiu  $t1, $zero, 0x884
/* 008C */ ori    $t3, $t2, 0x4
/* 0090 */ sh     $t9, 0x6($v1)
/* 0094 */ sh     $t0, 0x8($v1)
/* 0098 */ sh     $t1, 0xA($v1)
/* 009C */ sb     $t3, 0x2($v1)
/* 00A0 */ addiu  $t4, $zero, 0x1
/* 00A4 */ b      .LC8
/* 00A8 */ sb     $t4, 0xAD($a0)
.LAC:
/* 00AC */ addiu  $t5, $zero, 0x15A
/* 00B0 */ addiu  $t6, $zero, 0x886
/* 00B4 */ addiu  $t7, $zero, 0x3EA
/* 00B8 */ sh     $t5, 0x6($v1)
/* 00BC */ sh     $t6, 0x8($v1)
/* 00C0 */ sh     $t7, 0xA($v1)
/* 00C4 */ sb     $zero, 0xAD($a0)
.LC8:
/* 00C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00CC */ addiu  $a0, $zero, 0x887
/* 00D0 */ sw     $v1, 0x24($sp)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lw     $gp, 0x18($sp)
/* 00E0 */ beqz   $v0, .L114
/* 00E4 */ lw     $v1, 0x24($sp)
/* 00E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00EC */ addiu  $a0, $zero, 0x15A
/* 00F0 */ sw     $v1, 0x24($sp)
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ beqz   $v0, .L114
/* 0104 */ lw     $v1, 0x24($sp)
/* 0108 */ addiu  $t8, $zero, 0x1
/* 010C */ b      .L118
/* 0110 */ sb     $t8, 0x4($v1)
.L114:
/* 0114 */ sb     $zero, 0x4($v1)
.L118:
/* 0118 */ lw     $t9, GOT_bitTableSet($gp)
/* 011C */ lh     $a0, 0x8($v1)
/* 0120 */ or     $a1, $zero, $zero
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ lw     $ra, 0x1C($sp)
/* 0134 */ addiu  $sp, $sp, 0x28
/* 0138 */ jr     $ra
/* 013C */ nop

# export 1
glabel SHswapstone_control
/* 0140 */ lui    $gp, 0x0
/* 0144 */ ori    $gp, $gp, 0x0
/* 0148 */ nop
/* 014C */ addiu  $sp, $sp, -0x28
/* 0150 */ sw     $ra, 0x1C($sp)
/* 0154 */ sw     $gp, 0x18($sp)
/* 0158 */ lw     $t6, 0xB8($a0)
/* 015C */ sw     $t6, 0x24($sp)
/* 0160 */ lbu    $t8, 0x4($t6)
/* 0164 */ bnel   $t8, $zero, .L200
/* 0168 */ lh     $t2, 0xA0($a0)
/* 016C */ lh     $t9, 0xA0($a0)
/* 0170 */ addiu  $at, $zero, 0xC
/* 0174 */ addiu  $a1, $zero, 0xC
/* 0178 */ beq    $t9, $at, .L19C
/* 017C */ nop
/* 0180 */ lw     $t9, GOT_objSetAnim($gp)
/* 0184 */ addiu  $a2, $zero, 0x0
/* 0188 */ or     $a3, $zero, $zero
/* 018C */ jalr   $t9
/* 0190 */ sw     $a0, 0x28($sp)
/* 0194 */ lw     $gp, 0x18($sp)
/* 0198 */ lw     $a0, 0x28($sp)
.L19C:
/* 019C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 01A0 */ lw     $a2, GOT_D_8008C958($gp)
/* 01A4 */ lui    $a1, 0x3C03
/* 01A8 */ ori    $a1, $a1, 0x126F
/* 01AC */ or     $a3, $zero, $zero
/* 01B0 */ jalr   $t9
/* 01B4 */ lw     $a2, 0x0($a2)
/* 01B8 */ lw     $gp, 0x18($sp)
/* 01BC */ addiu  $a0, $zero, 0x887
/* 01C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ beqz   $v0, .L268
/* 01D0 */ lw     $gp, 0x18($sp)
/* 01D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01D8 */ addiu  $a0, $zero, 0x15A
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ beqz   $v0, .L268
/* 01E8 */ lw     $gp, 0x18($sp)
/* 01EC */ lw     $t1, 0x24($sp)
/* 01F0 */ addiu  $t0, $zero, 0x1
/* 01F4 */ b      .L268
/* 01F8 */ sb     $t0, 0x4($t1)
/* 01FC */ lh     $t2, 0xA0($a0)
.L200:
/* 0200 */ or     $a1, $zero, $zero
/* 0204 */ beqz   $t2, .L228
/* 0208 */ nop
/* 020C */ lw     $t9, GOT_objSetAnim($gp)
/* 0210 */ addiu  $a2, $zero, 0x0
/* 0214 */ or     $a3, $zero, $zero
/* 0218 */ jalr   $t9
/* 021C */ sw     $a0, 0x28($sp)
/* 0220 */ lw     $gp, 0x18($sp)
/* 0224 */ lw     $a0, 0x28($sp)
.L228:
/* 0228 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 022C */ lw     $a2, GOT_D_8008C958($gp)
/* 0230 */ lui    $a1, 0x3C03
/* 0234 */ ori    $a1, $a1, 0x126F
/* 0238 */ or     $a3, $zero, $zero
/* 023C */ jalr   $t9
/* 0240 */ lw     $a2, 0x0($a2)
/* 0244 */ lw     $gp, 0x18($sp)
/* 0248 */ addiu  $a0, $zero, 0x887
/* 024C */ lw     $t9, GOT_bitTableGet($gp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ bnez   $v0, .L268
/* 025C */ lw     $gp, 0x18($sp)
/* 0260 */ lw     $t3, 0x24($sp)
/* 0264 */ sb     $zero, 0x4($t3)
.L268:
/* 0268 */ lw     $ra, 0x1C($sp)
/* 026C */ addiu  $sp, $sp, 0x28
/* 0270 */ jr     $ra
/* 0274 */ nop

# export 2
glabel SHswapstone_update
/* 0278 */ sw     $a0, 0x0($sp)
/* 027C */ jr     $ra
/* 0280 */ nop

# export 3
glabel SHswapstone_print
/* 0284 */ lui    $gp, 0x0
/* 0288 */ ori    $gp, $gp, 0x0
/* 028C */ nop
/* 0290 */ addiu  $sp, $sp, -0x40
/* 0294 */ sw     $ra, 0x24($sp)
/* 0298 */ sw     $gp, 0x20($sp)
/* 029C */ sw     $s0, 0x1C($sp)
/* 02A0 */ sw     $a1, 0x44($sp)
/* 02A4 */ sw     $a2, 0x48($sp)
/* 02A8 */ sw     $a3, 0x4C($sp)
/* 02AC */ lb     $t7, 0x57($sp)
/* 02B0 */ lw     $t6, 0xB8($a0)
/* 02B4 */ lw     $a1, 0x44($sp)
/* 02B8 */ beqz   $t7, .L3B0
/* 02BC */ sw     $t6, 0x2C($sp)
/* 02C0 */ lw     $t9, GOT_objDrawModel($gp)
/* 02C4 */ lui    $at, 0x3F80
/* 02C8 */ mtc1   $at, $f4
/* 02CC */ lw     $t8, 0x50($sp)
/* 02D0 */ lw     $a2, 0x48($sp)
/* 02D4 */ lw     $a3, 0x4C($sp)
/* 02D8 */ sw     $a0, 0x40($sp)
/* 02DC */ sw     $t8, 0x10($sp)
/* 02E0 */ jalr   $t9
/* 02E4 */ swc1   $f4, 0x14($sp)
/* 02E8 */ lw     $gp, 0x20($sp)
/* 02EC */ lw     $t9, GOT_objGetPlayer($gp)
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x20($sp)
/* 02FC */ beqz   $v0, .L3B0
/* 0300 */ or     $s0, $v0, $zero
/* 0304 */ lw     $t9, 0x68($v0)
/* 0308 */ or     $a0, $v0, $zero
/* 030C */ lw     $t0, 0x0($t9)
/* 0310 */ lw     $t9, 0x8C($t0)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ beqz   $v0, .L3B0
/* 0320 */ lw     $gp, 0x20($sp)
/* 0324 */ lw     $t1, 0x2C($sp)
/* 0328 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 032C */ addiu  $t2, $sp, 0x30
/* 0330 */ lbu    $a1, 0x0($t1)
/* 0334 */ sw     $zero, 0x14($sp)
/* 0338 */ sw     $t2, 0x10($sp)
/* 033C */ lw     $a0, 0x40($sp)
/* 0340 */ addiu  $a2, $sp, 0x38
/* 0344 */ jalr   $t9
/* 0348 */ addiu  $a3, $sp, 0x34
/* 034C */ lw     $t3, 0x68($s0)
/* 0350 */ lw     $gp, 0x20($sp)
/* 0354 */ or     $a0, $s0, $zero
/* 0358 */ lw     $t4, 0x0($t3)
/* 035C */ lw     $a1, 0x38($sp)
/* 0360 */ lw     $a2, 0x34($sp)
/* 0364 */ lw     $t9, 0x108($t4)
/* 0368 */ lw     $a3, 0x30($sp)
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $t5, 0x50($sp)
/* 0378 */ addiu  $t6, $zero, -0x1
/* 037C */ sw     $t6, 0x14($sp)
/* 0380 */ sw     $t5, 0x10($sp)
/* 0384 */ lw     $t7, 0x68($s0)
/* 0388 */ lw     $gp, 0x20($sp)
/* 038C */ or     $a0, $s0, $zero
/* 0390 */ lw     $t8, 0x0($t7)
/* 0394 */ lw     $a1, 0x44($sp)
/* 0398 */ lw     $a2, 0x48($sp)
/* 039C */ lw     $t9, 0x10($t8)
/* 03A0 */ lw     $a3, 0x4C($sp)
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lw     $gp, 0x20($sp)
.L3B0:
/* 03B0 */ lw     $ra, 0x24($sp)
/* 03B4 */ lw     $s0, 0x1C($sp)
/* 03B8 */ addiu  $sp, $sp, 0x40
/* 03BC */ jr     $ra
/* 03C0 */ nop

# export 4
glabel SHswapstone_free
/* 03C4 */ sw     $a0, 0x0($sp)
/* 03C8 */ sw     $a1, 0x4($sp)
/* 03CC */ jr     $ra
/* 03D0 */ nop

# export 5
glabel SHswapstone_getModelFlags
/* 03D4 */ lui    $gp, 0x0
/* 03D8 */ ori    $gp, $gp, 0x0
/* 03DC */ nop
/* 03E0 */ addiu  $sp, $sp, -0x20
/* 03E4 */ sw     $ra, 0x1C($sp)
/* 03E8 */ sw     $gp, 0x18($sp)
/* 03EC */ lw     $t9, GOT_trackGetMapAt($gp)
/* 03F0 */ lwc1   $f12, 0xC($a0)
/* 03F4 */ lwc1   $f14, 0x14($a0)
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ addiu  $at, $zero, 0xE
/* 0404 */ bne    $v0, $at, .L414
/* 0408 */ lw     $gp, 0x18($sp)
/* 040C */ b      .L418
/* 0410 */ addiu  $v1, $zero, 0x1
.L414:
/* 0414 */ or     $v1, $zero, $zero
.L418:
/* 0418 */ sll    $v0, $v1, 11
/* 041C */ ori    $t6, $v0, 0x400
/* 0420 */ or     $v0, $t6, $zero
/* 0424 */ lw     $ra, 0x1C($sp)
/* 0428 */ addiu  $sp, $sp, 0x20
/* 042C */ jr     $ra
/* 0430 */ nop

# export 6
glabel SHswapstone_getStateSize
/* 0434 */ sw     $a0, 0x0($sp)
/* 0438 */ sw     $a1, 0x4($sp)
/* 043C */ addiu  $v0, $zero, 0xC
/* 0440 */ jr     $ra
/* 0444 */ nop

# Events: change player, return to warps, warp 0x56, options menu 0x10.
glabel SHswapstone_seqCallback
/* 0448 */ lui    $gp, 0x0
/* 044C */ ori    $gp, $gp, 0x0
/* 0450 */ nop
/* 0454 */ addiu  $sp, $sp, -0x30
/* 0458 */ sw     $s1, 0x18($sp)
/* 045C */ or     $s1, $a2, $zero
/* 0460 */ sw     $ra, 0x2C($sp)
/* 0464 */ sw     $gp, 0x28($sp)
/* 0468 */ sw     $s4, 0x24($sp)
/* 046C */ sw     $s3, 0x20($sp)
/* 0470 */ sw     $s2, 0x1C($sp)
/* 0474 */ sw     $s0, 0x14($sp)
/* 0478 */ sw     $a1, 0x34($sp)
/* 047C */ sw     $a3, 0x3C($sp)
/* 0480 */ lw     $t9, GOT_func_8000F44C($gp)
/* 0484 */ lw     $s2, 0xB8($a0)
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ addiu  $at, $zero, 0x10
/* 0494 */ beq    $v0, $at, .L4B0
/* 0498 */ lw     $gp, 0x28($sp)
/* 049C */ lw     $t9, GOT_menuRequest($gp)
/* 04A0 */ addiu  $a0, $zero, 0x10
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lw     $gp, 0x28($sp)
.L4B0:
/* 04B0 */ lw     $t6, GOT_text($gp)
/* 04B4 */ lw     $t7, GOT_text($gp)
/* 04B8 */ lb     $t8, 0x62($s1)
/* 04BC */ addiu  $t6, $t6, %lo(SHswapstone_checkChoice)
/* 04C0 */ addiu  $t7, $t7, %lo(SHswapstone_endCallback)
/* 04C4 */ sw     $t6, 0xF8($s1)
/* 04C8 */ beqz   $t8, .L54C
/* 04CC */ sw     $t7, 0xF4($s1)
/* 04D0 */ lbu    $t9, 0x2($s2)
/* 04D4 */ andi   $t0, $t9, 0xFFFC
/* 04D8 */ lw     $t9, GOT_text($gp)
/* 04DC */ sb     $t0, 0x2($s2)
/* 04E0 */ addiu  $t9, $t9, %lo(SHswapstone_getSpirit)
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ beqz   $v0, .L500
/* 04F0 */ lw     $gp, 0x28($sp)
/* 04F4 */ lbu    $t1, 0x2($s2)
/* 04F8 */ ori    $t2, $t1, 0x1
/* 04FC */ sb     $t2, 0x2($s2)
.L500:
/* 0500 */ lw     $t9, GOT_text($gp)
/* 0504 */ addiu  $t9, $t9, %lo(SHswapstone_hasItem)
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ beqz   $v0, .L524
/* 0514 */ lw     $gp, 0x28($sp)
/* 0518 */ lbu    $t3, 0x2($s2)
/* 051C */ ori    $t4, $t3, 0x2
/* 0520 */ sb     $t4, 0x2($s2)
.L524:
/* 0524 */ sb     $zero, 0x62($s1)
/* 0528 */ lw     $t9, GOT_bitTableGet($gp)
/* 052C */ lh     $a0, 0x6($s2)
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ beqz   $v0, .L54C
/* 053C */ lw     $gp, 0x28($sp)
/* 0540 */ lbu    $t5, 0x9D($s1)
/* 0544 */ ori    $t6, $t5, 0x4
/* 0548 */ sb     $t6, 0x9D($s1)
.L54C:
/* 054C */ lbu    $v0, 0x98($s1)
/* 0550 */ or     $s4, $s1, $zero
/* 0554 */ blezl  $v0, .LA40
/* 0558 */ lbu    $t6, 0x1($s2)
/* 055C */ lw     $s0, GOT_gDLL_gameplay($gp)
/* 0560 */ lbu    $t7, 0x8E($s4)
.L564:
/* 0564 */ addiu  $t8, $t7, -0x3
/* 0568 */ sltiu  $at, $t8, 0xE
/* 056C */ beql   $at, $zero, .LA2C
/* 0570 */ addu   $v1, $v0, $s1
/* 0574 */ lw     $at, GOT_ro($gp)
/* 0578 */ sll    $t8, $t8, 2
/* 057C */ addu   $at, $at, $t8
/* 0580 */ lw     $t8, %lo(jtbl_0)($at)
/* 0584 */ addu   $t8, $t8, $gp
/* 0588 */ jr     $t8
/* 058C */ nop
.L590:
/* 0590 */ sb     $zero, 0x0($s2)
/* 0594 */ lbu    $v0, 0x98($s1)
/* 0598 */ b      .LA2C
/* 059C */ addu   $v1, $v0, $s1
.L5A0:
/* 05A0 */ addiu  $t9, $zero, 0x1
/* 05A4 */ sb     $t9, 0x0($s2)
/* 05A8 */ lbu    $v0, 0x98($s1)
/* 05AC */ b      .LA2C
/* 05B0 */ addu   $v1, $v0, $s1
.L5B4:
/* 05B4 */ lw     $t0, 0x0($s0)
/* 05B8 */ lw     $t1, 0x0($t0)
/* 05BC */ lw     $t9, 0x74($t1)  # gDLL_gameplay[28]
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ lw     $t3, 0x0($s0)
/* 05CC */ addiu  $t2, $zero, 0x1
/* 05D0 */ subu   $s3, $t2, $v0
/* 05D4 */ lw     $t4, 0x0($t3)
/* 05D8 */ lw     $gp, 0x28($sp)
/* 05DC */ andi   $a0, $s3, 0xFF
/* 05E0 */ lw     $t9, 0x78($t4)  # gDLL_gameplay[29]
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lbu    $t5, 0x2($s2)
/* 05F0 */ lw     $gp, 0x28($sp)
/* 05F4 */ andi   $t6, $t5, 0x4
/* 05F8 */ beql   $t6, $zero, .L6D4
/* 05FC */ lw     $t4, 0x0($s0)
/* 0600 */ lw     $t7, 0x0($s0)
/* 0604 */ addiu  $a0, $zero, 0x7
/* 0608 */ or     $a1, $zero, $zero
/* 060C */ lw     $t8, 0x0($t7)
/* 0610 */ addiu  $a2, $zero, 0x1
/* 0614 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lw     $t0, 0x0($s0)
/* 0624 */ lw     $gp, 0x28($sp)
/* 0628 */ addiu  $a0, $zero, 0x7
/* 062C */ lw     $t1, 0x0($t0)
/* 0630 */ addiu  $a1, $zero, 0x7
/* 0634 */ addiu  $a2, $zero, 0x1
/* 0638 */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ lw     $t2, 0x0($s0)
/* 0648 */ lw     $gp, 0x28($sp)
/* 064C */ addiu  $a0, $zero, 0x7
/* 0650 */ lw     $t3, 0x0($t2)
/* 0654 */ addiu  $a1, $zero, 0x1
/* 0658 */ lw     $t9, 0x44($t3)  # gDLL_gameplay[16]
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lw     $gp, 0x28($sp)
/* 0668 */ addiu  $a0, $zero, 0x277
/* 066C */ lw     $t9, GOT_bitTableGet($gp)
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ beqz   $v0, .L6B4
/* 067C */ lw     $gp, 0x28($sp)
/* 0680 */ lw     $t9, GOT_bitTableGet($gp)
/* 0684 */ addiu  $a0, $zero, 0x178
/* 0688 */ jalr   $t9
/* 068C */ nop
/* 0690 */ bnez   $v0, .L6B4
/* 0694 */ lw     $gp, 0x28($sp)
/* 0698 */ lw     $t9, GOT_bitTableSet($gp)
/* 069C */ addiu  $a0, $zero, 0x885
/* 06A0 */ addiu  $a1, $zero, 0x1
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ b      .L72C
/* 06B0 */ lw     $gp, 0x28($sp)
.L6B4:
/* 06B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 06B8 */ lh     $a0, 0xA($s2)
/* 06BC */ addiu  $a1, $zero, 0x1
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ b      .L72C
/* 06CC */ lw     $gp, 0x28($sp)
/* 06D0 */ lw     $t4, 0x0($s0)
.L6D4:
/* 06D4 */ addiu  $a0, $zero, 0xE
/* 06D8 */ or     $a1, $zero, $zero
/* 06DC */ lw     $t5, 0x0($t4)
/* 06E0 */ addiu  $a2, $zero, 0x1
/* 06E4 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 06E8 */ jalr   $t9
/* 06EC */ nop
/* 06F0 */ lw     $t6, 0x0($s0)
/* 06F4 */ lw     $gp, 0x28($sp)
/* 06F8 */ addiu  $a0, $zero, 0xE
/* 06FC */ lw     $t7, 0x0($t6)
/* 0700 */ addiu  $a1, $zero, 0x2
/* 0704 */ lw     $t9, 0x44($t7)  # gDLL_gameplay[16]
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lw     $gp, 0x28($sp)
/* 0714 */ lh     $a0, 0xA($s2)
/* 0718 */ addiu  $a1, $zero, 0x1
/* 071C */ lw     $t9, GOT_bitTableSet($gp)
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ lw     $gp, 0x28($sp)
.L72C:
/* 072C */ lw     $t0, GOT_data($gp)
/* 0730 */ lw     $t9, GOT_mapWarp($gp)
/* 0734 */ sll    $t8, $s3, 1
/* 0738 */ addiu  $t0, $t0, %lo(data_4)
/* 073C */ addu   $t1, $t8, $t0
/* 0740 */ lhu    $a0, 0x0($t1)
/* 0744 */ jalr   $t9
/* 0748 */ or     $a1, $zero, $zero
/* 074C */ lbu    $v0, 0x98($s1)
/* 0750 */ lw     $gp, 0x28($sp)
/* 0754 */ b      .LA2C
/* 0758 */ addu   $v1, $v0, $s1
.L75C:
/* 075C */ lw     $t2, 0x0($s0)
/* 0760 */ lw     $t3, 0x0($t2)
/* 0764 */ lw     $t9, 0x74($t3)  # gDLL_gameplay[28]
/* 0768 */ jalr   $t9
/* 076C */ nop
/* 0770 */ lw     $gp, 0x28($sp)
/* 0774 */ or     $s3, $v0, $zero
/* 0778 */ lw     $t9, GOT_text($gp)
/* 077C */ addiu  $t9, $t9, %lo(SHswapstone_getSpirit)
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ slti   $at, $v0, 0x41
/* 078C */ bnez   $at, .L7A8
/* 0790 */ lw     $gp, 0x28($sp)
/* 0794 */ addiu  $at, $zero, 0x80
/* 0798 */ beql   $v0, $at, .L858
/* 079C */ lw     $t2, 0x0($s0)
/* 07A0 */ b      .L8B4
/* 07A4 */ nop
.L7A8:
/* 07A8 */ slti   $at, $v0, 0x21
/* 07AC */ bnez   $at, .L7C8
/* 07B0 */ addiu  $t4, $v0, -0x1
/* 07B4 */ addiu  $at, $zero, 0x40
/* 07B8 */ beql   $v0, $at, .L7F4
/* 07BC */ lw     $t5, 0x0($s0)
/* 07C0 */ b      .L8B4
/* 07C4 */ nop
.L7C8:
/* 07C8 */ sltiu  $at, $t4, 0x20
/* 07CC */ beqz   $at, .L8B4
/* 07D0 */ nop
/* 07D4 */ lw     $at, GOT_ro($gp)
/* 07D8 */ sll    $t4, $t4, 2
/* 07DC */ addu   $at, $at, $t4
/* 07E0 */ lw     $t4, %lo(jtbl_38)($at)
/* 07E4 */ addu   $t4, $t4, $gp
/* 07E8 */ jr     $t4
/* 07EC */ nop
.L7F0:
/* 07F0 */ lw     $t5, 0x0($s0)
.L7F4:
/* 07F4 */ addiu  $a0, $zero, 0x17
/* 07F8 */ addiu  $a1, $zero, 0x1
/* 07FC */ lw     $t6, 0x0($t5)
/* 0800 */ lw     $t9, 0x44($t6)  # gDLL_gameplay[16]
/* 0804 */ jalr   $t9
/* 0808 */ nop
/* 080C */ lw     $t7, 0x0($s0)
/* 0810 */ lw     $gp, 0x28($sp)
/* 0814 */ addiu  $a0, $zero, 0xA
/* 0818 */ lw     $t8, 0x0($t7)
/* 081C */ addiu  $a1, $zero, 0x1
/* 0820 */ lw     $t9, 0x44($t8)  # gDLL_gameplay[16]
/* 0824 */ jalr   $t9
/* 0828 */ nop
/* 082C */ lw     $t0, 0x0($s0)
/* 0830 */ lw     $gp, 0x28($sp)
/* 0834 */ addiu  $a0, $zero, 0xB
/* 0838 */ lw     $t1, 0x0($t0)
/* 083C */ addiu  $a1, $zero, 0x3
/* 0840 */ lw     $t9, 0x44($t1)  # gDLL_gameplay[16]
/* 0844 */ jalr   $t9
/* 0848 */ nop
/* 084C */ b      .L8B4
/* 0850 */ lw     $gp, 0x28($sp)
.L854:
/* 0854 */ lw     $t2, 0x0($s0)
.L858:
/* 0858 */ addiu  $a0, $zero, 0x17
/* 085C */ addiu  $a1, $zero, 0x1
/* 0860 */ lw     $t3, 0x0($t2)
/* 0864 */ lw     $t9, 0x44($t3)  # gDLL_gameplay[16]
/* 0868 */ jalr   $t9
/* 086C */ nop
/* 0870 */ lw     $t4, 0x0($s0)
/* 0874 */ lw     $gp, 0x28($sp)
/* 0878 */ addiu  $a0, $zero, 0xA
/* 087C */ lw     $t5, 0x0($t4)
/* 0880 */ addiu  $a1, $zero, 0x1
/* 0884 */ lw     $t9, 0x44($t5)  # gDLL_gameplay[16]
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ lw     $t6, 0x0($s0)
/* 0894 */ lw     $gp, 0x28($sp)
/* 0898 */ addiu  $a0, $zero, 0xB
/* 089C */ lw     $t7, 0x0($t6)
/* 08A0 */ addiu  $a1, $zero, 0x2
/* 08A4 */ lw     $t9, 0x44($t7)  # gDLL_gameplay[16]
/* 08A8 */ jalr   $t9
/* 08AC */ nop
/* 08B0 */ lw     $gp, 0x28($sp)
.L8B4:
/* 08B4 */ lw     $t0, GOT_data($gp)
/* 08B8 */ lw     $t9, GOT_mapWarp($gp)
/* 08BC */ sll    $t8, $s3, 1
/* 08C0 */ addiu  $t0, $t0, %lo(data_0)
/* 08C4 */ addu   $t1, $t8, $t0
/* 08C8 */ lhu    $a0, 0x0($t1)
/* 08CC */ jalr   $t9
/* 08D0 */ or     $a1, $zero, $zero
/* 08D4 */ lbu    $v0, 0x98($s1)
/* 08D8 */ lw     $gp, 0x28($sp)
/* 08DC */ b      .LA2C
/* 08E0 */ addu   $v1, $v0, $s1
.L8E4:
/* 08E4 */ lbu    $t2, 0x1($s2)
/* 08E8 */ xori   $t3, $t2, 0x1
/* 08EC */ sb     $t3, 0x1($s2)
/* 08F0 */ lbu    $v0, 0x98($s1)
/* 08F4 */ b      .LA2C
/* 08F8 */ addu   $v1, $v0, $s1
.L8FC:
/* 08FC */ lw     $t4, 0x0($s0)
/* 0900 */ lw     $t5, 0x0($t4)
/* 0904 */ lw     $t9, 0x74($t5)  # gDLL_gameplay[28]
/* 0908 */ jalr   $t9
/* 090C */ nop
/* 0910 */ lw     $t8, 0x0($s0)
/* 0914 */ addiu  $t6, $zero, 0x1
/* 0918 */ subu   $a0, $t6, $v0
/* 091C */ lw     $t0, 0x0($t8)
/* 0920 */ andi   $t7, $a0, 0xFF
/* 0924 */ lw     $gp, 0x28($sp)
/* 0928 */ lw     $t9, 0x78($t0)  # gDLL_gameplay[29]
/* 092C */ or     $a0, $t7, $zero
/* 0930 */ jalr   $t9
/* 0934 */ nop
/* 0938 */ lw     $t1, 0x0($s0)
/* 093C */ lw     $gp, 0x28($sp)
/* 0940 */ addiu  $a0, $zero, 0x17
/* 0944 */ lw     $t2, 0x0($t1)
/* 0948 */ addiu  $a1, $zero, 0x1
/* 094C */ lw     $t9, 0x44($t2)  # gDLL_gameplay[16]
/* 0950 */ jalr   $t9
/* 0954 */ nop
/* 0958 */ lw     $t3, 0x0($s0)
/* 095C */ lw     $gp, 0x28($sp)
/* 0960 */ addiu  $a0, $zero, 0xE
/* 0964 */ lw     $t4, 0x0($t3)
/* 0968 */ addiu  $a1, $zero, 0x2
/* 096C */ lw     $t9, 0x44($t4)  # gDLL_gameplay[16]
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lw     $gp, 0x28($sp)
/* 097C */ addiu  $a0, $zero, 0x1
/* 0980 */ lw     $t9, GOT_menuRequest($gp)
/* 0984 */ jalr   $t9
/* 0988 */ nop
/* 098C */ lw     $gp, 0x28($sp)
/* 0990 */ addiu  $a0, $zero, 0x2
/* 0994 */ or     $a1, $zero, $zero
/* 0998 */ lw     $t9, GOT_mapWarp($gp)
/* 099C */ jalr   $t9
/* 09A0 */ nop
/* 09A4 */ lbu    $v0, 0x98($s1)
/* 09A8 */ lw     $gp, 0x28($sp)
/* 09AC */ b      .LA2C
/* 09B0 */ addu   $v1, $v0, $s1
.L9B4:
/* 09B4 */ lw     $t9, GOT_mapWarp($gp)
/* 09B8 */ addiu  $a0, $zero, 0x56
/* 09BC */ or     $a1, $zero, $zero
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ lbu    $v0, 0x98($s1)
/* 09CC */ lw     $gp, 0x28($sp)
/* 09D0 */ b      .LA2C
/* 09D4 */ addu   $v1, $v0, $s1
.L9D8:
/* 09D8 */ lw     $t9, GOT_func_8000F44C($gp)
/* 09DC */ jalr   $t9
/* 09E0 */ nop
/* 09E4 */ addiu  $at, $zero, 0x10
/* 09E8 */ bne    $v0, $at, .LA1C
/* 09EC */ lw     $gp, 0x28($sp)
/* 09F0 */ lw     $t9, GOT_func_8000F45C($gp)
/* 09F4 */ jalr   $t9
/* 09F8 */ nop
/* 09FC */ lw     $t5, 0x0($v0)
/* 0A00 */ lbu    $a0, 0x8E($s4)
/* 0A04 */ lw     $gp, 0x28($sp)
/* 0A08 */ lw     $t9, 0x10($t5)
/* 0A0C */ addiu  $a0, $a0, -0xD
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ lw     $gp, 0x28($sp)
.LA1C:
/* 0A1C */ lbu    $v0, 0x98($s1)
/* 0A20 */ b      .LA2C
/* 0A24 */ addu   $v1, $v0, $s1
.LA28:
/* 0A28 */ addu   $v1, $v0, $s1
.LA2C:
/* 0A2C */ addiu  $s4, $s4, 0x1
/* 0A30 */ sltu   $at, $s4, $v1
/* 0A34 */ bnel   $at, $zero, .L564
/* 0A38 */ lbu    $t7, 0x8E($s4)
/* 0A3C */ lbu    $t6, 0x1($s2)
.LA40:
/* 0A40 */ beql   $t6, $zero, .LA6C
/* 0A44 */ or     $v0, $zero, $zero
/* 0A48 */ lw     $t7, GOT_gDLL_screen($gp)
/* 0A4C */ or     $a0, $zero, $zero
/* 0A50 */ lw     $t7, 0x0($t7)
/* 0A54 */ lw     $t8, 0x0($t7)
/* 0A58 */ lw     $t9, 0x4($t8)  # gDLL_screen[0]
/* 0A5C */ jalr   $t9
/* 0A60 */ nop
/* 0A64 */ lw     $gp, 0x28($sp)
/* 0A68 */ or     $v0, $zero, $zero
.LA6C:
/* 0A6C */ lw     $ra, 0x2C($sp)
/* 0A70 */ lw     $s0, 0x14($sp)
/* 0A74 */ lw     $s1, 0x18($sp)
/* 0A78 */ lw     $s2, 0x1C($sp)
/* 0A7C */ lw     $s3, 0x20($sp)
/* 0A80 */ lw     $s4, 0x24($sp)
/* 0A84 */ jr     $ra
/* 0A88 */ addiu  $sp, $sp, 0x30

# Asks for menu 1.
glabel SHswapstone_endCallback
/* 0A8C */ lui    $gp, 0x0
/* 0A90 */ ori    $gp, $gp, 0x0
/* 0A94 */ nop
/* 0A98 */ addiu  $sp, $sp, -0x20
/* 0A9C */ sw     $ra, 0x1C($sp)
/* 0AA0 */ sw     $gp, 0x18($sp)
/* 0AA4 */ sw     $a0, 0x20($sp)
/* 0AA8 */ sw     $a1, 0x24($sp)
/* 0AAC */ sw     $a2, 0x28($sp)
/* 0AB0 */ lw     $t9, GOT_menuRequest($gp)
/* 0AB4 */ addiu  $a0, $zero, 0x1
/* 0AB8 */ jalr   $t9
/* 0ABC */ nop
/* 0AC0 */ lw     $gp, 0x18($sp)
/* 0AC4 */ lw     $ra, 0x1C($sp)
/* 0AC8 */ addiu  $sp, $sp, 0x20
/* 0ACC */ jr     $ra
/* 0AD0 */ nop

# Conditions 20 to 24 of the sequence: stick left, right or up, by the option flags.
glabel SHswapstone_checkChoice
/* 0AD4 */ lui    $gp, 0x0
/* 0AD8 */ ori    $gp, $gp, 0x0
/* 0ADC */ nop
/* 0AE0 */ addiu  $sp, $sp, -0x28
/* 0AE4 */ sw     $ra, 0x1C($sp)
/* 0AE8 */ sw     $gp, 0x18($sp)
/* 0AEC */ sw     $a1, 0x2C($sp)
/* 0AF0 */ sw     $a2, 0x30($sp)
/* 0AF4 */ or     $a3, $a0, $zero
/* 0AF8 */ lw     $t9, GOT_joyGetStickSteps($gp)
/* 0AFC */ lw     $v0, 0xB8($a3)
/* 0B00 */ or     $a0, $zero, $zero
/* 0B04 */ addiu  $a1, $sp, 0x23
/* 0B08 */ addiu  $a2, $sp, 0x22
/* 0B0C */ jalr   $t9
/* 0B10 */ sw     $v0, 0x24($sp)
/* 0B14 */ lw     $t6, 0x30($sp)
/* 0B18 */ lw     $gp, 0x18($sp)
/* 0B1C */ lw     $v0, 0x24($sp)
/* 0B20 */ addiu  $t7, $t6, -0x14
/* 0B24 */ sltiu  $at, $t7, 0x5
/* 0B28 */ beql   $at, $zero, .LBF4
/* 0B2C */ or     $v0, $zero, $zero
/* 0B30 */ lw     $at, GOT_ro($gp)
/* 0B34 */ sll    $t7, $t7, 2
/* 0B38 */ addu   $at, $at, $t7
/* 0B3C */ lw     $t7, %lo(jtbl_B8)($at)
/* 0B40 */ addu   $t7, $t7, $gp
/* 0B44 */ jr     $t7
/* 0B48 */ nop
.LB4C:
/* 0B4C */ lb     $t8, 0x23($sp)
/* 0B50 */ bgezl  $t8, .LBF4
/* 0B54 */ or     $v0, $zero, $zero
/* 0B58 */ lbu    $t9, 0x2($v0)
/* 0B5C */ andi   $t0, $t9, 0x3
/* 0B60 */ bnel   $t0, $zero, .LBF4
/* 0B64 */ or     $v0, $zero, $zero
/* 0B68 */ b      .LBF4
/* 0B6C */ addiu  $v0, $zero, 0x1
.LB70:
/* 0B70 */ lb     $t1, 0x23($sp)
/* 0B74 */ bgezl  $t1, .LBF4
/* 0B78 */ or     $v0, $zero, $zero
/* 0B7C */ lbu    $t2, 0x2($v0)
/* 0B80 */ andi   $t3, $t2, 0x3
/* 0B84 */ beql   $t3, $zero, .LBF4
/* 0B88 */ or     $v0, $zero, $zero
/* 0B8C */ b      .LBF4
/* 0B90 */ addiu  $v0, $zero, 0x1
.LB94:
/* 0B94 */ lb     $t4, 0x23($sp)
/* 0B98 */ blezl  $t4, .LBF4
/* 0B9C */ or     $v0, $zero, $zero
/* 0BA0 */ lbu    $t5, 0x2($v0)
/* 0BA4 */ andi   $t6, $t5, 0x1
/* 0BA8 */ beql   $t6, $zero, .LBF4
/* 0BAC */ or     $v0, $zero, $zero
/* 0BB0 */ b      .LBF4
/* 0BB4 */ addiu  $v0, $zero, 0x1
.LBB8:
/* 0BB8 */ lb     $t7, 0x23($sp)
/* 0BBC */ blezl  $t7, .LBF4
/* 0BC0 */ or     $v0, $zero, $zero
/* 0BC4 */ lbu    $t8, 0x2($v0)
/* 0BC8 */ andi   $t9, $t8, 0x1
/* 0BCC */ bnel   $t9, $zero, .LBF4
/* 0BD0 */ or     $v0, $zero, $zero
/* 0BD4 */ b      .LBF4
/* 0BD8 */ addiu  $v0, $zero, 0x1
.LBDC:
/* 0BDC */ lb     $t0, 0x22($sp)
/* 0BE0 */ blezl  $t0, .LBF4
/* 0BE4 */ or     $v0, $zero, $zero
/* 0BE8 */ b      .LBF4
/* 0BEC */ addiu  $v0, $zero, 0x1
/* 0BF0 */ or     $v0, $zero, $zero
.LBF4:
/* 0BF4 */ lw     $ra, 0x1C($sp)
/* 0BF8 */ addiu  $sp, $sp, 0x28
/* 0BFC */ jr     $ra
/* 0C00 */ nop

# Which of the four spirit bits the player has; other bits for Sabre and Krystal.
glabel SHswapstone_getSpirit
/* 0C04 */ lui    $gp, 0x0
/* 0C08 */ ori    $gp, $gp, 0x0
/* 0C0C */ nop
/* 0C10 */ addiu  $sp, $sp, -0x28
/* 0C14 */ sw     $ra, 0x1C($sp)
/* 0C18 */ sw     $gp, 0x18($sp)
/* 0C1C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0C20 */ lw     $t6, 0x0($t6)
/* 0C24 */ lw     $t7, 0x0($t6)
/* 0C28 */ lw     $t9, 0x74($t7)  # gDLL_gameplay[28]
/* 0C2C */ jalr   $t9
/* 0C30 */ nop
/* 0C34 */ lw     $gp, 0x18($sp)
/* 0C38 */ sw     $v0, 0x24($sp)
/* 0C3C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0C40 */ jalr   $t9
/* 0C44 */ nop
/* 0C48 */ lw     $t8, 0x68($v0)
/* 0C4C */ lw     $gp, 0x18($sp)
/* 0C50 */ or     $a0, $v0, $zero
/* 0C54 */ lw     $t0, 0x0($t8)
/* 0C58 */ addiu  $a1, $zero, 0xFF
/* 0C5C */ lw     $t9, 0x9C($t0)
/* 0C60 */ jalr   $t9
/* 0C64 */ nop
/* 0C68 */ lw     $t1, 0x24($sp)
/* 0C6C */ lw     $gp, 0x18($sp)
/* 0C70 */ andi   $t6, $v0, 0x1
/* 0C74 */ bnez   $t1, .LCC0
/* 0C78 */ lw     $ra, 0x1C($sp)
/* 0C7C */ andi   $t2, $v0, 0x2
/* 0C80 */ beqz   $t2, .LC90
/* 0C84 */ andi   $t3, $v0, 0x8
/* 0C88 */ b      .LD04
/* 0C8C */ addiu  $v0, $zero, 0x2
.LC90:
/* 0C90 */ beqz   $t3, .LCA0
/* 0C94 */ andi   $t4, $v0, 0x40
/* 0C98 */ b      .LD04
/* 0C9C */ addiu  $v0, $zero, 0x8
.LCA0:
/* 0CA0 */ beqz   $t4, .LCB0
/* 0CA4 */ andi   $t5, $v0, 0x10
/* 0CA8 */ b      .LD04
/* 0CAC */ addiu  $v0, $zero, 0x40
.LCB0:
/* 0CB0 */ beql   $t5, $zero, .LD04
/* 0CB4 */ or     $v0, $zero, $zero
/* 0CB8 */ b      .LD04
/* 0CBC */ addiu  $v0, $zero, 0x10
.LCC0:
/* 0CC0 */ beqz   $t6, .LCD0
/* 0CC4 */ andi   $t7, $v0, 0x4
/* 0CC8 */ b      .LD04
/* 0CCC */ addiu  $v0, $zero, 0x1
.LCD0:
/* 0CD0 */ beqz   $t7, .LCE0
/* 0CD4 */ andi   $t8, $v0, 0x20
/* 0CD8 */ b      .LD04
/* 0CDC */ addiu  $v0, $zero, 0x4
.LCE0:
/* 0CE0 */ beqz   $t8, .LCF0
/* 0CE4 */ andi   $t0, $v0, 0x80
/* 0CE8 */ b      .LD04
/* 0CEC */ addiu  $v0, $zero, 0x20
.LCF0:
/* 0CF0 */ beql   $t0, $zero, .LD04
/* 0CF4 */ or     $v0, $zero, $zero
/* 0CF8 */ b      .LD04
/* 0CFC */ addiu  $v0, $zero, 0x80
/* 0D00 */ or     $v0, $zero, $zero
.LD04:
/* 0D04 */ jr     $ra
/* 0D08 */ addiu  $sp, $sp, 0x28

# Bit 0x2E8 or 0x123 is set.
glabel SHswapstone_hasItem
/* 0D0C */ lui    $gp, 0x0
/* 0D10 */ ori    $gp, $gp, 0x0
/* 0D14 */ nop
/* 0D18 */ addiu  $sp, $sp, -0x20
/* 0D1C */ sw     $ra, 0x1C($sp)
/* 0D20 */ sw     $gp, 0x18($sp)
/* 0D24 */ lw     $t9, GOT_bitTableGet($gp)
/* 0D28 */ addiu  $a0, $zero, 0x2E8
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ beqz   $v0, .LD44
/* 0D38 */ lw     $gp, 0x18($sp)
/* 0D3C */ b      .LD68
/* 0D40 */ addiu  $v0, $zero, 0x1
.LD44:
/* 0D44 */ lw     $t9, GOT_bitTableGet($gp)
/* 0D48 */ addiu  $a0, $zero, 0x123
/* 0D4C */ jalr   $t9
/* 0D50 */ nop
/* 0D54 */ beqz   $v0, .LD64
/* 0D58 */ lw     $gp, 0x18($sp)
/* 0D5C */ b      .LD68
/* 0D60 */ addiu  $v0, $zero, 0x1
.LD64:
/* 0D64 */ or     $v0, $zero, $zero
.LD68:
/* 0D68 */ lw     $ra, 0x1C($sp)
/* 0D6C */ addiu  $sp, $sp, 0x20
/* 0D70 */ jr     $ra
/* 0D74 */ nop
/* 0D78 */ nop
/* 0D7C */ nop

dll_rodata
jtbl_0:
    .gpword .L590
    .gpword .L5A0
    .gpword .LA28
    .gpword .L5B4
    .gpword .L75C
    .gpword .LA28
    .gpword .L8FC
    .gpword .L8E4
    .gpword .LA28
    .gpword .L9B4
    .gpword .L9D8
    .gpword .L9D8
    .gpword .L9D8
    .gpword .L9D8
jtbl_38:
    .gpword .L854
    .gpword .L7F0
    .gpword .L8B4
    .gpword .L854
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L7F0
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L7F0
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L8B4
    .gpword .L854
jtbl_B8:
    .gpword .LB4C
    .gpword .LB70
    .gpword .LB94
    .gpword .LBB8
    .gpword .LBDC
    .word 0x00000000

dll_data
data_0:
    .word 0x00050006
data_4:
    .word 0x000F000E
    .word 0x00000000
    .word 0x00000000
