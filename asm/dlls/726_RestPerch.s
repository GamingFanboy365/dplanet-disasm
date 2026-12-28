# DLL 726 (id 0x8205): RestPerch (objects: RestPerch)
# text 0x600, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 11, 1, 0
dll_ctor   RestPerch_ctor
dll_dtor   RestPerch_dtor
dll_export RestPerch_setup  # 0
dll_export RestPerch_control  # 1
dll_export RestPerch_update  # 2
dll_export RestPerch_print  # 3
dll_export RestPerch_free  # 4
dll_export RestPerch_getModelFlags  # 5
dll_export RestPerch_getStateSize  # 6
dll_export RestPerch_kyteCommand  # 7
dll_export RestPerch_emptyExport8  # 8
dll_export RestPerch_kyteQuery  # 9
dll_export RestPerch_getKyteTargetType  # 10
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import gDLL_walkgroups, 0x14
got_import D_8008C950, 0x18
got_import bitTableGet, 0x1C
got_import func_8002394C, 0x20
got_import bitTableSet, 0x24
got_import objDrawModel, 0x28
got_import objRemoveFromGroup, 0x2C
got_import mathRnd, 0x30
got_import D_8008C958, 0x34
got_import objGetPlayer, 0x38
got_import sqrtf, 0x3C
got_import func_80060B20, 0x40
dll_gp_relocs
    .word RestPerch_setup
    .word RestPerch_control
    .word RestPerch_print
    .word RestPerch_free
    .word RestPerch_kyteCommand
    .word RestPerch_kyteQuery
    .word RestPerch_updatePlayerSpeed
dll_data_relocs
dll_got_end

dll_text

glabel RestPerch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel RestPerch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel RestPerch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ addiu  $a1, $zero, 0x30
/* 0040 */ sb     $zero, 0x18($v0)
/* 0044 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0048 */ sw     $v0, 0x24($sp)
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $v0, 0x24($sp)
/* 0058 */ lui    $at, 0x4416
/* 005C */ lw     $v1, 0x2C($sp)
/* 0060 */ mtc1   $at, $f4
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ addiu  $t6, $zero, -0x1
/* 006C */ sw     $t6, 0x0($v0)
/* 0070 */ swc1   $f4, 0x8($v0)
/* 0074 */ lbu    $t7, 0x1D($v1)
/* 0078 */ lui    $at, 0x4F80
/* 007C */ mtc1   $t7, $f6
/* 0080 */ bgez   $t7, .L94
/* 0084 */ cvt.s.w $f8, $f6
/* 0088 */ mtc1   $at, $f10
/* 008C */ nop
/* 0090 */ add.s  $f8, $f8, $f10
.L94:
/* 0094 */ swc1   $f8, 0x14($v0)
/* 0098 */ lbu    $t8, 0x1E($v1)
/* 009C */ lui    $at, 0x4F80
/* 00A0 */ mtc1   $t8, $f16
/* 00A4 */ bgez   $t8, .LB8
/* 00A8 */ cvt.s.w $f18, $f16
/* 00AC */ mtc1   $at, $f4
/* 00B0 */ nop
/* 00B4 */ add.s  $f18, $f18, $f4
.LB8:
/* 00B8 */ swc1   $f18, 0x10($v0)
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ addiu  $sp, $sp, 0x28
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 1
glabel RestPerch_control
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x28
/* 00DC */ sw     $ra, 0x1C($sp)
/* 00E0 */ sw     $gp, 0x18($sp)
/* 00E4 */ lw     $v1, 0xB8($a0)
/* 00E8 */ lw     $a2, 0x4C($a0)
/* 00EC */ addiu  $at, $zero, 0x1
/* 00F0 */ lbu    $v0, 0x18($v1)
/* 00F4 */ beqz   $v0, .L11C
/* 00F8 */ nop
/* 00FC */ beq    $v0, $at, .L154
/* 0100 */ addiu  $at, $zero, 0x2
/* 0104 */ beq    $v0, $at, .L1D4
/* 0108 */ addiu  $at, $zero, 0x3
/* 010C */ beq    $v0, $at, .L194
/* 0110 */ nop
/* 0114 */ b      .L278
/* 0118 */ nop
.L11C:
/* 011C */ lw     $t6, GOT_gDLL_walkgroups($gp)
/* 0120 */ lhu    $a1, 0x1A($a2)
/* 0124 */ sw     $v1, 0x24($sp)
/* 0128 */ lw     $t6, 0x0($t6)
/* 012C */ lw     $t7, 0x0($t6)
/* 0130 */ lw     $t9, 0x34($t7)  # gDLL_walkgroups[12]
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $v1, 0x24($sp)
/* 0140 */ lw     $gp, 0x18($sp)
/* 0144 */ addiu  $t8, $zero, 0x2
/* 0148 */ sw     $v0, 0xC($v1)
/* 014C */ b      .L278
/* 0150 */ sb     $t8, 0x18($v1)
.L154:
/* 0154 */ lw     $v0, 0x0($v1)
/* 0158 */ addiu  $a0, $zero, -0x1
/* 015C */ beq    $a0, $v0, .L278
/* 0160 */ nop
/* 0164 */ lw     $t0, GOT_D_8008C950($gp)
/* 0168 */ addiu  $t3, $zero, 0x2
/* 016C */ lui    $at, 0x4416
/* 0170 */ lbu    $t0, 0x0($t0)
/* 0174 */ subu   $t1, $v0, $t0
/* 0178 */ bgez   $t1, .L278
/* 017C */ sw     $t1, 0x0($v1)
/* 0180 */ mtc1   $at, $f4
/* 0184 */ sw     $a0, 0x0($v1)
/* 0188 */ sb     $t3, 0x18($v1)
/* 018C */ b      .L278
/* 0190 */ swc1   $f4, 0x8($v1)
.L194:
/* 0194 */ lw     $t9, GOT_bitTableGet($gp)
/* 0198 */ addiu  $a0, $zero, 0x46E
/* 019C */ sw     $v1, 0x24($sp)
/* 01A0 */ jalr   $t9
/* 01A4 */ sw     $a2, 0x20($sp)
/* 01A8 */ lw     $a2, 0x20($sp)
/* 01AC */ lw     $gp, 0x18($sp)
/* 01B0 */ lw     $v1, 0x24($sp)
/* 01B4 */ lhu    $t4, 0x1A($a2)
/* 01B8 */ addiu  $t5, $zero, 0x1
/* 01BC */ beq    $v0, $t4, .L278
/* 01C0 */ nop
/* 01C4 */ sb     $t5, 0x18($v1)
/* 01C8 */ lhu    $t6, 0x1A($a2)
/* 01CC */ b      .L278
/* 01D0 */ sw     $t6, 0x4($v1)
.L1D4:
/* 01D4 */ lwc1   $f6, 0x8($v1)
/* 01D8 */ lwc1   $f8, 0x10($v1)
/* 01DC */ c.lt.s $f6, $f8
/* 01E0 */ nop
/* 01E4 */ bc1f   .L278
/* 01E8 */ nop
/* 01EC */ lw     $t9, GOT_func_8002394C($gp)
/* 01F0 */ sw     $v1, 0x24($sp)
/* 01F4 */ sw     $a2, 0x20($sp)
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x18($sp)
/* 0204 */ lw     $v1, 0x24($sp)
/* 0208 */ lw     $a2, 0x20($sp)
/* 020C */ beqz   $v0, .L278
/* 0210 */ or     $a0, $v0, $zero
/* 0214 */ sw     $v1, 0x24($sp)
/* 0218 */ sw     $a2, 0x20($sp)
/* 021C */ lw     $t7, 0x68($v0)
/* 0220 */ or     $a1, $zero, $zero
/* 0224 */ lw     $t9, 0x0($t7)
/* 0228 */ lw     $t9, 0x6C($t9)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x18($sp)
/* 0238 */ lw     $v1, 0x24($sp)
/* 023C */ bnez   $v0, .L278
/* 0240 */ lw     $a2, 0x20($sp)
/* 0244 */ lw     $t9, GOT_bitTableSet($gp)
/* 0248 */ lhu    $a1, 0x1A($a2)
/* 024C */ sw     $a2, 0x20($sp)
/* 0250 */ sw     $v1, 0x24($sp)
/* 0254 */ jalr   $t9
/* 0258 */ addiu  $a0, $zero, 0x46E
/* 025C */ lw     $a2, 0x20($sp)
/* 0260 */ lw     $v1, 0x24($sp)
/* 0264 */ lw     $gp, 0x18($sp)
/* 0268 */ lhu    $t8, 0x1A($a2)
/* 026C */ addiu  $t0, $zero, 0x3
/* 0270 */ sb     $t0, 0x18($v1)
/* 0274 */ sw     $t8, 0x4($v1)
.L278:
/* 0278 */ lw     $t9, GOT_text($gp)
/* 027C */ addiu  $a0, $v1, 0x8
/* 0280 */ addiu  $t9, $t9, %lo(RestPerch_updatePlayerSpeed)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x18($sp)
/* 0290 */ lw     $ra, 0x1C($sp)
/* 0294 */ addiu  $sp, $sp, 0x28
/* 0298 */ jr     $ra
/* 029C */ nop

# export 2
glabel RestPerch_update
/* 02A0 */ sw     $a0, 0x0($sp)
/* 02A4 */ jr     $ra
/* 02A8 */ nop

# export 3
glabel RestPerch_print
/* 02AC */ lui    $gp, 0x0
/* 02B0 */ ori    $gp, $gp, 0x0
/* 02B4 */ nop
/* 02B8 */ addiu  $sp, $sp, -0x28
/* 02BC */ sw     $ra, 0x24($sp)
/* 02C0 */ sw     $gp, 0x20($sp)
/* 02C4 */ lb     $t6, 0x3F($sp)
/* 02C8 */ lw     $t7, 0x38($sp)
/* 02CC */ lui    $at, 0x3F80
/* 02D0 */ beql   $t6, $zero, .L2F4
/* 02D4 */ lw     $ra, 0x24($sp)
/* 02D8 */ lw     $t9, GOT_objDrawModel($gp)
/* 02DC */ mtc1   $at, $f18
/* 02E0 */ sw     $t7, 0x10($sp)
/* 02E4 */ jalr   $t9
/* 02E8 */ swc1   $f18, 0x14($sp)
/* 02EC */ lw     $gp, 0x20($sp)
/* 02F0 */ lw     $ra, 0x24($sp)
.L2F4:
/* 02F4 */ addiu  $sp, $sp, 0x28
/* 02F8 */ jr     $ra
/* 02FC */ nop

# export 4
glabel RestPerch_free
/* 0300 */ lui    $gp, 0x0
/* 0304 */ ori    $gp, $gp, 0x0
/* 0308 */ nop
/* 030C */ addiu  $sp, $sp, -0x20
/* 0310 */ sw     $ra, 0x1C($sp)
/* 0314 */ sw     $gp, 0x18($sp)
/* 0318 */ sw     $a1, 0x24($sp)
/* 031C */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0320 */ addiu  $a1, $zero, 0x30
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x18($sp)
/* 0330 */ lw     $ra, 0x1C($sp)
/* 0334 */ addiu  $sp, $sp, 0x20
/* 0338 */ jr     $ra
/* 033C */ nop

# export 5
glabel RestPerch_getModelFlags
/* 0340 */ sw     $a0, 0x0($sp)
/* 0344 */ or     $v0, $zero, $zero
/* 0348 */ jr     $ra
/* 034C */ nop

# export 6
glabel RestPerch_getStateSize
/* 0350 */ sw     $a0, 0x0($sp)
/* 0354 */ sw     $a1, 0x4($sp)
/* 0358 */ addiu  $v0, $zero, 0x1C
/* 035C */ jr     $ra
/* 0360 */ nop

# 5: Kyte has landed: random rest time, sets the bit of its spot
# export 7
glabel RestPerch_kyteCommand
/* 0364 */ lui    $gp, 0x0
/* 0368 */ ori    $gp, $gp, 0x0
/* 036C */ nop
/* 0370 */ addiu  $sp, $sp, -0x28
/* 0374 */ sw     $ra, 0x1C($sp)
/* 0378 */ sw     $gp, 0x18($sp)
/* 037C */ addiu  $at, $zero, 0x5
/* 0380 */ lw     $v1, 0xB8($a0)
/* 0384 */ bne    $a1, $at, .L3E4
/* 0388 */ or     $a2, $zero, $zero
/* 038C */ lw     $t9, GOT_mathRnd($gp)
/* 0390 */ or     $a0, $zero, $zero
/* 0394 */ addiu  $a1, $zero, 0x3E8
/* 0398 */ jalr   $t9
/* 039C */ sw     $v1, 0x24($sp)
/* 03A0 */ lw     $v1, 0x24($sp)
/* 03A4 */ lw     $gp, 0x18($sp)
/* 03A8 */ addiu  $t6, $v0, 0x3E8
/* 03AC */ lw     $t8, 0xC($v1)
/* 03B0 */ addiu  $t7, $zero, 0x1
/* 03B4 */ sw     $t6, 0x0($v1)
/* 03B8 */ sb     $t7, 0x18($v1)
/* 03BC */ lh     $a0, 0x32($t8)
/* 03C0 */ addiu  $at, $zero, -0x1
/* 03C4 */ beql   $a0, $at, .L3E4
/* 03C8 */ addiu  $a2, $zero, 0x1
/* 03CC */ lw     $t9, GOT_bitTableSet($gp)
/* 03D0 */ addiu  $a1, $zero, 0x1
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $gp, 0x18($sp)
/* 03E0 */ addiu  $a2, $zero, 0x1
.L3E4:
/* 03E4 */ or     $v0, $a2, $zero
/* 03E8 */ lw     $ra, 0x1C($sp)
/* 03EC */ addiu  $sp, $sp, 0x28
/* 03F0 */ jr     $ra
/* 03F4 */ nop

# returns 0
# export 8
glabel RestPerch_emptyExport8
/* 03F8 */ sw     $a0, 0x0($sp)
/* 03FC */ sw     $a1, 0x4($sp)
/* 0400 */ sw     $a2, 0x8($sp)
/* 0404 */ or     $v0, $zero, $zero
/* 0408 */ jr     $ra
/* 040C */ nop

# 1 height above Kyte, 2 rest time from the placement, 3 whether the player moves fast
# export 9
glabel RestPerch_kyteQuery
/* 0410 */ lui    $gp, 0x0
/* 0414 */ ori    $gp, $gp, 0x0
/* 0418 */ nop
/* 041C */ addiu  $sp, $sp, -0x20
/* 0420 */ sw     $ra, 0x1C($sp)
/* 0424 */ sw     $gp, 0x18($sp)
/* 0428 */ sw     $a2, 0x28($sp)
/* 042C */ lw     $t9, GOT_func_8002394C($gp)
/* 0430 */ sw     $a0, 0x20($sp)
/* 0434 */ sw     $a1, 0x24($sp)
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ lw     $a0, 0x20($sp)
/* 0444 */ lw     $a1, 0x24($sp)
/* 0448 */ lw     $gp, 0x18($sp)
/* 044C */ or     $a2, $v0, $zero
/* 0450 */ lw     $v1, 0xB8($a0)
/* 0454 */ beqz   $a1, .L480
/* 0458 */ lw     $a3, 0x4C($a0)
/* 045C */ addiu  $at, $zero, 0x1
/* 0460 */ beq    $a1, $at, .L488
/* 0464 */ addiu  $at, $zero, 0x2
/* 0468 */ beq    $a1, $at, .L4A4
/* 046C */ addiu  $at, $zero, 0x3
/* 0470 */ beq    $a1, $at, .L4B4
/* 0474 */ or     $v0, $zero, $zero
/* 0478 */ b      .L4E4
/* 047C */ nop
.L480:
/* 0480 */ b      .L4E4
/* 0484 */ or     $v0, $zero, $zero
.L488:
/* 0488 */ lwc1   $f4, 0x10($a0)
/* 048C */ lwc1   $f6, 0x10($a2)
/* 0490 */ lw     $t6, 0x28($sp)
/* 0494 */ addiu  $v0, $zero, 0x1
/* 0498 */ sub.s  $f8, $f4, $f6
/* 049C */ b      .L4E4
/* 04A0 */ swc1   $f8, 0x0($t6)
.L4A4:
/* 04A4 */ lbu    $v0, 0x1C($a3)
/* 04A8 */ sll    $t7, $v0, 4
/* 04AC */ b      .L4E4
/* 04B0 */ or     $v0, $t7, $zero
.L4B4:
/* 04B4 */ lwc1   $f10, 0x14($v1)
/* 04B8 */ lwc1   $f16, 0x8($v1)
/* 04BC */ or     $v0, $zero, $zero
/* 04C0 */ c.lt.s $f10, $f16
/* 04C4 */ nop
/* 04C8 */ bc1f   .L4D4
/* 04CC */ nop
/* 04D0 */ addiu  $v0, $zero, 0x1
.L4D4:
/* 04D4 */ bnel   $v0, $zero, .L4E8
/* 04D8 */ lw     $ra, 0x1C($sp)
/* 04DC */ b      .L4E4
/* 04E0 */ or     $v0, $zero, $zero
.L4E4:
/* 04E4 */ lw     $ra, 0x1C($sp)
.L4E8:
/* 04E8 */ addiu  $sp, $sp, 0x20
/* 04EC */ jr     $ra
/* 04F0 */ nop

# 4: target for perching
# export 10
glabel RestPerch_getKyteTargetType
/* 04F4 */ sw     $a0, 0x0($sp)
/* 04F8 */ addiu  $v0, $zero, 0x4
/* 04FC */ jr     $ra
/* 0500 */ nop

# running average of the player's speed (debug text " AVG %f ")
glabel RestPerch_updatePlayerSpeed
/* 0504 */ lui    $gp, 0x0
/* 0508 */ ori    $gp, $gp, 0x0
/* 050C */ nop
/* 0510 */ addiu  $sp, $sp, -0x38
/* 0514 */ sw     $ra, 0x1C($sp)
/* 0518 */ sw     $gp, 0x18($sp)
/* 051C */ sw     $a0, 0x38($sp)
/* 0520 */ lw     $at, GOT_D_8008C958($gp)
/* 0524 */ lw     $t6, 0x38($sp)
/* 0528 */ lw     $t9, GOT_objGetPlayer($gp)
/* 052C */ lwc1   $f4, 0x0($at)
/* 0530 */ lui    $at, 0x42F0
/* 0534 */ mtc1   $at, $f6
/* 0538 */ lui    $at, 0x3F80
/* 053C */ mtc1   $at, $f10
/* 0540 */ div.s  $f8, $f4, $f6
/* 0544 */ lwc1   $f2, 0x0($t6)
/* 0548 */ sub.s  $f16, $f10, $f8
/* 054C */ mul.s  $f2, $f2, $f16
/* 0550 */ jalr   $t9
/* 0554 */ swc1   $f2, 0x24($sp)
/* 0558 */ lwc1   $f18, 0xC($v0)
/* 055C */ lwc1   $f4, 0x80($v0)
/* 0560 */ lw     $gp, 0x18($sp)
/* 0564 */ sub.s  $f6, $f18, $f4
/* 0568 */ lw     $t9, GOT_sqrtf($gp)
/* 056C */ swc1   $f6, 0x2C($sp)
/* 0570 */ lwc1   $f8, 0x84($v0)
/* 0574 */ lwc1   $f10, 0x10($v0)
/* 0578 */ sub.s  $f16, $f10, $f8
/* 057C */ lwc1   $f10, 0x2C($sp)
/* 0580 */ swc1   $f16, 0x30($sp)
/* 0584 */ lwc1   $f4, 0x88($v0)
/* 0588 */ lwc1   $f18, 0x14($v0)
/* 058C */ mul.s  $f8, $f10, $f10
/* 0590 */ lwc1   $f16, 0x30($sp)
/* 0594 */ sub.s  $f6, $f18, $f4
/* 0598 */ mul.s  $f18, $f16, $f16
/* 059C */ swc1   $f6, 0x34($sp)
/* 05A0 */ lwc1   $f6, 0x34($sp)
/* 05A4 */ mul.s  $f10, $f6, $f6
/* 05A8 */ add.s  $f4, $f8, $f18
/* 05AC */ jalr   $t9
/* 05B0 */ add.s  $f12, $f10, $f4
/* 05B4 */ lw     $gp, 0x18($sp)
/* 05B8 */ lwc1   $f2, 0x24($sp)
/* 05BC */ lw     $a1, 0x38($sp)
/* 05C0 */ lw     $at, GOT_D_8008C958($gp)
/* 05C4 */ lw     $a0, GOT_ro($gp)
/* 05C8 */ lwc1   $f16, 0x0($at)
/* 05CC */ addiu  $a0, $a0, %lo(ro_40)
/* 05D0 */ div.s  $f8, $f0, $f16
/* 05D4 */ add.s  $f2, $f2, $f8
/* 05D8 */ swc1   $f2, 0x0($a1)
/* 05DC */ lw     $t9, GOT_func_80060B20($gp)
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ lw     $gp, 0x18($sp)
/* 05EC */ lw     $ra, 0x1C($sp)
/* 05F0 */ addiu  $sp, $sp, 0x38
/* 05F4 */ jr     $ra
/* 05F8 */ nop
/* 05FC */ nop

dll_rodata
ro_0:
    .asciz " Kyte Landed Action "
    .balign 4
    .asciz "\n\n Setting Used Bit \n\n"
    .balign 4
    .asciz " DURATION %i "
    .balign 4
ro_40:
    .asciz " AVG %f "
    .balign 4
    .word 0x00000000
