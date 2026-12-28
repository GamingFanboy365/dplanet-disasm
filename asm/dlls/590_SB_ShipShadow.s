# DLL 590 (id 0x817D): SB_ShipShadow (objects: SB_ShipShadow, WL_Galleon)
# text 0x980, rodata 0x30, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SB_ShipShadow_ctor
dll_dtor   SB_ShipShadow_dtor
dll_export SB_ShipShadow_setup  # 0
dll_export SB_ShipShadow_control  # 1
dll_export SB_ShipShadow_update  # 2
dll_export SB_ShipShadow_print  # 3
dll_export SB_ShipShadow_free  # 4
dll_export SB_ShipShadow_getModelFlags  # 5
dll_export SB_ShipShadow_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import func_80023A00, 0x14
got_import hitLinesEnable, 0x18
got_import gDLL_gameplay, 0x1C
got_import objGetPlayer, 0x20
got_import objSetCarrier, 0x24
got_import gDLL_animseq, 0x28
got_import objDrawModel, 0x2C
got_import gDLL_screen, 0x30
got_import dllFree, 0x34
got_import D_8008C950, 0x38
got_import bitTableSet, 0x3C
got_import envLightFxStart, 0x40
got_import gDLL_dll23, 0x44
dll_gp_relocs
    .word SB_ShipShadow_setup
    .word SB_ShipShadow_control
    .word SB_ShipShadow_print
    .word SB_ShipShadow_free
    .word SB_ShipShadow_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel SB_ShipShadow_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_ShipShadow_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_ShipShadow_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s2, 0x20($sp)
/* 002C */ sw     $s1, 0x1C($sp)
/* 0030 */ or     $s1, $a0, $zero
/* 0034 */ or     $s2, $a1, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $s3, 0x24($sp)
/* 0044 */ sw     $s0, 0x18($sp)
/* 0048 */ sw     $a2, 0x38($sp)
/* 004C */ lw     $t9, GOT_bitTableGet($gp)
/* 0050 */ lw     $s0, 0xB8($s1)
/* 0054 */ addiu  $a0, $zero, 0x78
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ bnez   $v0, .L130
/* 0064 */ lw     $gp, 0x28($sp)
/* 0068 */ lh     $t6, 0x46($s1)
/* 006C */ addiu  $at, $zero, 0x188
/* 0070 */ beql   $t6, $at, .L134
/* 0074 */ lw     $ra, 0x2C($sp)
/* 0078 */ lw     $t9, GOT_func_80023A00($gp)
/* 007C */ or     $a0, $s1, $zero
/* 0080 */ addiu  $a1, $zero, 0x5A
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $gp, 0x28($sp)
/* 0090 */ lwc1   $f4, 0xC($s1)
/* 0094 */ addiu  $t0, $zero, 0x9
/* 0098 */ lw     $t7, GOT_text($gp)
/* 009C */ or     $a0, $zero, $zero
/* 00A0 */ or     $a1, $s1, $zero
/* 00A4 */ addiu  $t7, $t7, %lo(SB_ShipShadow_seqCallback)
/* 00A8 */ sw     $t7, 0xBC($s1)
/* 00AC */ lb     $t8, 0x18($s2)
/* 00B0 */ sw     $t0, 0xDC($s1)
/* 00B4 */ or     $a2, $zero, $zero
/* 00B8 */ sll    $t9, $t8, 8
/* 00BC */ sh     $t9, 0x0($s1)
/* 00C0 */ swc1   $f4, 0x4($s0)
/* 00C4 */ lwc1   $f6, 0x10($s1)
/* 00C8 */ swc1   $f6, 0x8($s0)
/* 00CC */ lwc1   $f8, 0x14($s1)
/* 00D0 */ swc1   $f8, 0xC($s0)
/* 00D4 */ lh     $t1, 0x0($s1)
/* 00D8 */ sh     $t1, 0x12($s0)
/* 00DC */ lhu    $t2, 0xB0($s1)
/* 00E0 */ ori    $t3, $t2, 0x8
/* 00E4 */ sh     $t3, 0xB0($s1)
/* 00E8 */ lw     $t9, GOT_hitLinesEnable($gp)
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ lw     $gp, 0x28($sp)
/* 00F8 */ or     $s0, $zero, $zero
/* 00FC */ addiu  $s3, $zero, 0x5
/* 0100 */ lw     $s2, GOT_gDLL_gameplay($gp)
.L104:
/* 0104 */ lw     $t4, 0x0($s2)
/* 0108 */ lbu    $a0, 0x34($s1)
/* 010C */ or     $a1, $s0, $zero
/* 0110 */ lw     $t5, 0x0($t4)
/* 0114 */ or     $a2, $zero, $zero
/* 0118 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ addiu  $s0, $s0, 0x1
/* 0128 */ bne    $s0, $s3, .L104
/* 012C */ lw     $gp, 0x28($sp)
.L130:
/* 0130 */ lw     $ra, 0x2C($sp)
.L134:
/* 0134 */ lw     $s0, 0x18($sp)
/* 0138 */ lw     $s1, 0x1C($sp)
/* 013C */ lw     $s2, 0x20($sp)
/* 0140 */ lw     $s3, 0x24($sp)
/* 0144 */ jr     $ra
/* 0148 */ addiu  $sp, $sp, 0x30

# export 1
glabel SB_ShipShadow_control
/* 014C */ lui    $gp, 0x0
/* 0150 */ ori    $gp, $gp, 0x0
/* 0154 */ nop
/* 0158 */ addiu  $sp, $sp, -0x30
/* 015C */ sw     $s0, 0x14($sp)
/* 0160 */ or     $s0, $a0, $zero
/* 0164 */ sw     $ra, 0x1C($sp)
/* 0168 */ sw     $gp, 0x18($sp)
/* 016C */ lw     $t6, GOT_data($gp)
/* 0170 */ lw     $t9, GOT_bitTableGet($gp)
/* 0174 */ addiu  $a0, $zero, 0x78
/* 0178 */ lw     $t6, %lo(data_10)($t6)
/* 017C */ jalr   $t9
/* 0180 */ sw     $t6, 0x20($sp)
/* 0184 */ bnez   $v0, .L4DC
/* 0188 */ lw     $gp, 0x18($sp)
/* 018C */ lh     $t7, 0x46($s0)
/* 0190 */ addiu  $at, $zero, 0x188
/* 0194 */ addiu  $t8, $zero, 0x80
/* 0198 */ bne    $t7, $at, .L1A8
/* 019C */ nop
/* 01A0 */ b      .L4DC
/* 01A4 */ sb     $t8, 0x36($s0)
.L1A8:
/* 01A8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ sw     $v0, 0x28($sp)
/* 01B8 */ lw     $t9, 0xB8($s0)
/* 01BC */ lw     $gp, 0x18($sp)
/* 01C0 */ addiu  $a0, $zero, 0x429
/* 01C4 */ sw     $t9, 0x24($sp)
/* 01C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ beqz   $v0, .L258
/* 01D8 */ lw     $gp, 0x18($sp)
/* 01DC */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 01E0 */ lbu    $a0, 0x34($s0)
/* 01E4 */ addiu  $a1, $zero, 0x2
/* 01E8 */ lw     $t0, 0x0($t0)
/* 01EC */ lw     $t1, 0x0($t0)
/* 01F0 */ lw     $t9, 0x4C($t1)  # gDLL_gameplay[18]
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ beqz   $v0, .L2E8
/* 0200 */ lw     $gp, 0x18($sp)
/* 0204 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 0208 */ lbu    $a0, 0x34($s0)
/* 020C */ addiu  $a1, $zero, 0x1
/* 0210 */ lw     $t2, 0x0($t2)
/* 0214 */ or     $a2, $zero, $zero
/* 0218 */ lw     $t3, 0x0($t2)
/* 021C */ lw     $t9, 0x50($t3)  # gDLL_gameplay[19]
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $gp, 0x18($sp)
/* 022C */ lbu    $a0, 0x34($s0)
/* 0230 */ addiu  $a1, $zero, 0x2
/* 0234 */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 0238 */ or     $a2, $zero, $zero
/* 023C */ lw     $t4, 0x0($t4)
/* 0240 */ lw     $t5, 0x0($t4)
/* 0244 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ b      .L2E8
/* 0254 */ lw     $gp, 0x18($sp)
.L258:
/* 0258 */ lw     $t9, GOT_bitTableGet($gp)
/* 025C */ addiu  $a0, $zero, 0xD0
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ bnez   $v0, .L2E8
/* 026C */ lw     $gp, 0x18($sp)
/* 0270 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0274 */ lbu    $a0, 0x34($s0)
/* 0278 */ addiu  $a1, $zero, 0x2
/* 027C */ lw     $t6, 0x0($t6)
/* 0280 */ lw     $t7, 0x0($t6)
/* 0284 */ lw     $t9, 0x4C($t7)  # gDLL_gameplay[18]
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ bnez   $v0, .L2E8
/* 0294 */ lw     $gp, 0x18($sp)
/* 0298 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 029C */ lbu    $a0, 0x34($s0)
/* 02A0 */ addiu  $a1, $zero, 0x1
/* 02A4 */ lw     $t8, 0x0($t8)
/* 02A8 */ addiu  $a2, $zero, 0x1
/* 02AC */ lw     $t0, 0x0($t8)
/* 02B0 */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x18($sp)
/* 02C0 */ lbu    $a0, 0x34($s0)
/* 02C4 */ addiu  $a1, $zero, 0x2
/* 02C8 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 02CC */ addiu  $a2, $zero, 0x1
/* 02D0 */ lw     $t1, 0x0($t1)
/* 02D4 */ lw     $t2, 0x0($t1)
/* 02D8 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lw     $gp, 0x18($sp)
.L2E8:
/* 02E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 02EC */ addiu  $a0, $zero, 0xD0
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ bnez   $v0, .L388
/* 02FC */ lw     $gp, 0x18($sp)
/* 0300 */ lw     $t3, 0x24($sp)
/* 0304 */ lbu    $t4, 0x10($t3)
/* 0308 */ bnez   $t4, .L3EC
/* 030C */ nop
/* 0310 */ lw     $t9, GOT_bitTableGet($gp)
/* 0314 */ addiu  $a0, $zero, 0x429
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ bnez   $v0, .L3EC
/* 0324 */ lw     $gp, 0x18($sp)
/* 0328 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 032C */ lbu    $a0, 0x34($s0)
/* 0330 */ addiu  $a1, $zero, 0x1
/* 0334 */ lw     $t5, 0x0($t5)
/* 0338 */ addiu  $a2, $zero, 0x1
/* 033C */ lw     $t6, 0x0($t5)
/* 0340 */ lw     $t9, 0x50($t6)  # gDLL_gameplay[19]
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x18($sp)
/* 0350 */ lbu    $a0, 0x34($s0)
/* 0354 */ addiu  $a1, $zero, 0x2
/* 0358 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 035C */ addiu  $a2, $zero, 0x1
/* 0360 */ lw     $t7, 0x0($t7)
/* 0364 */ lw     $t8, 0x0($t7)
/* 0368 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $t1, 0x24($sp)
/* 0378 */ lw     $gp, 0x18($sp)
/* 037C */ addiu  $t0, $zero, 0x1
/* 0380 */ b      .L3EC
/* 0384 */ sb     $t0, 0x10($t1)
.L388:
/* 0388 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 038C */ lbu    $a0, 0x34($s0)
/* 0390 */ addiu  $a1, $zero, 0x4
/* 0394 */ lw     $t2, 0x0($t2)
/* 0398 */ lw     $t3, 0x0($t2)
/* 039C */ lw     $t9, 0x4C($t3)  # gDLL_gameplay[18]
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ bnez   $v0, .L3D8
/* 03AC */ lw     $gp, 0x18($sp)
/* 03B0 */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 03B4 */ lbu    $a0, 0x34($s0)
/* 03B8 */ addiu  $a1, $zero, 0x4
/* 03BC */ lw     $t4, 0x0($t4)
/* 03C0 */ addiu  $a2, $zero, 0x1
/* 03C4 */ lw     $t5, 0x0($t4)
/* 03C8 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lw     $gp, 0x18($sp)
.L3D8:
/* 03D8 */ lw     $t6, 0x24($sp)
/* 03DC */ lbu    $t7, 0x10($t6)
/* 03E0 */ beqz   $t7, .L3EC
/* 03E4 */ nop
/* 03E8 */ sb     $zero, 0x10($t6)
.L3EC:
/* 03EC */ lw     $t9, GOT_bitTableGet($gp)
/* 03F0 */ addiu  $a0, $zero, 0xA4
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ beqz   $v0, .L40C
/* 0400 */ lw     $gp, 0x18($sp)
/* 0404 */ addiu  $t8, $zero, 0xA
/* 0408 */ sw     $t8, 0xDC($s0)
.L40C:
/* 040C */ bnez   $v0, .L478
/* 0410 */ lw     $a0, 0x28($sp)
/* 0414 */ lui    $at, 0xC2F2
/* 0418 */ mtc1   $at, $f4
/* 041C */ lui    $at, 0x42E8
/* 0420 */ mtc1   $at, $f6
/* 0424 */ lui    $at, 0x40A0
/* 0428 */ mtc1   $at, $f8
/* 042C */ swc1   $f4, 0xC($a0)
/* 0430 */ swc1   $f6, 0x10($a0)
/* 0434 */ swc1   $f8, 0x14($a0)
/* 0438 */ lw     $t9, GOT_objSetCarrier($gp)
/* 043C */ or     $a1, $s0, $zero
/* 0440 */ or     $a2, $zero, $zero
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $a0, 0x28($sp)
/* 0450 */ lw     $gp, 0x18($sp)
/* 0454 */ lw     $t1, 0x68($a0)
/* 0458 */ lw     $t2, 0x0($t1)
/* 045C */ lw     $t9, 0x114($t2)
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ lw     $gp, 0x18($sp)
/* 046C */ addiu  $t3, $zero, 0x1
/* 0470 */ b      .L4DC
/* 0474 */ sw     $t3, 0xE0($s0)
.L478:
/* 0478 */ lw     $t4, 0xE0($s0)
/* 047C */ addiu  $at, $zero, 0x1
/* 0480 */ lw     $v0, 0x24($sp)
/* 0484 */ bnel   $t4, $at, .L4E0
/* 0488 */ lw     $ra, 0x1C($sp)
/* 048C */ lwc1   $f10, 0x4($v0)
/* 0490 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0494 */ or     $a0, $zero, $zero
/* 0498 */ swc1   $f10, 0xC($s0)
/* 049C */ lwc1   $f16, 0x8($v0)
/* 04A0 */ or     $a1, $s0, $zero
/* 04A4 */ addiu  $a2, $zero, -0x1
/* 04A8 */ swc1   $f16, 0x10($s0)
/* 04AC */ lwc1   $f18, 0xC($v0)
/* 04B0 */ swc1   $f18, 0x14($s0)
/* 04B4 */ lh     $t5, 0x12($v0)
/* 04B8 */ sh     $t5, 0x0($s0)
/* 04BC */ lw     $t7, 0x0($t7)
/* 04C0 */ lw     $t6, 0x0($t7)
/* 04C4 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lw     $gp, 0x18($sp)
/* 04D4 */ addiu  $t8, $zero, 0x2
/* 04D8 */ sw     $t8, 0xE0($s0)
.L4DC:
/* 04DC */ lw     $ra, 0x1C($sp)
.L4E0:
/* 04E0 */ lw     $s0, 0x14($sp)
/* 04E4 */ addiu  $sp, $sp, 0x30
/* 04E8 */ jr     $ra
/* 04EC */ nop

# export 2
glabel SB_ShipShadow_update
/* 04F0 */ sw     $a0, 0x0($sp)
/* 04F4 */ jr     $ra
/* 04F8 */ nop

# export 3
glabel SB_ShipShadow_print
/* 04FC */ lui    $gp, 0x0
/* 0500 */ ori    $gp, $gp, 0x0
/* 0504 */ nop
/* 0508 */ addiu  $sp, $sp, -0x28
/* 050C */ sw     $ra, 0x24($sp)
/* 0510 */ sw     $gp, 0x20($sp)
/* 0514 */ sw     $a0, 0x28($sp)
/* 0518 */ sw     $a1, 0x2C($sp)
/* 051C */ sw     $a2, 0x30($sp)
/* 0520 */ sw     $a3, 0x34($sp)
/* 0524 */ lw     $t9, GOT_bitTableGet($gp)
/* 0528 */ addiu  $a0, $zero, 0x78
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ lw     $gp, 0x20($sp)
/* 0538 */ bnez   $v0, .L5C8
/* 053C */ lw     $a0, 0x28($sp)
/* 0540 */ lb     $t6, 0x3F($sp)
/* 0544 */ beql   $t6, $zero, .L5CC
/* 0548 */ lw     $ra, 0x24($sp)
/* 054C */ lh     $t7, 0x46($a0)
/* 0550 */ addiu  $at, $zero, 0x188
/* 0554 */ lw     $a1, 0x2C($sp)
/* 0558 */ bne    $t7, $at, .L574
/* 055C */ lw     $a2, 0x30($sp)
/* 0560 */ lw     $t8, 0x30($a0)
/* 0564 */ lw     $t9, 0xDC($t8)
/* 0568 */ slti   $at, $t9, 0x7
/* 056C */ beql   $at, $zero, .L5CC
/* 0570 */ lw     $ra, 0x24($sp)
.L574:
/* 0574 */ lw     $t9, GOT_objDrawModel($gp)
/* 0578 */ lui    $at, 0x3F80
/* 057C */ mtc1   $at, $f4
/* 0580 */ lw     $t0, 0x38($sp)
/* 0584 */ lw     $a3, 0x34($sp)
/* 0588 */ swc1   $f4, 0x14($sp)
/* 058C */ jalr   $t9
/* 0590 */ sw     $t0, 0x10($sp)
/* 0594 */ lw     $gp, 0x20($sp)
/* 0598 */ lw     $t1, GOT_data($gp)
/* 059C */ lb     $t1, %lo(data_0)($t1)
/* 05A0 */ beql   $t1, $zero, .L5CC
/* 05A4 */ lw     $ra, 0x24($sp)
/* 05A8 */ lw     $t2, GOT_gDLL_screen($gp)
/* 05AC */ addiu  $a0, $zero, 0x1
/* 05B0 */ lw     $t2, 0x0($t2)
/* 05B4 */ lw     $t3, 0x0($t2)
/* 05B8 */ lw     $t9, 0x4($t3)  # gDLL_screen[0]
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ lw     $gp, 0x20($sp)
.L5C8:
/* 05C8 */ lw     $ra, 0x24($sp)
.L5CC:
/* 05CC */ addiu  $sp, $sp, 0x28
/* 05D0 */ jr     $ra
/* 05D4 */ nop

# export 4
glabel SB_ShipShadow_free
/* 05D8 */ lui    $gp, 0x0
/* 05DC */ ori    $gp, $gp, 0x0
/* 05E0 */ nop
/* 05E4 */ addiu  $sp, $sp, -0x20
/* 05E8 */ sw     $ra, 0x1C($sp)
/* 05EC */ sw     $gp, 0x18($sp)
/* 05F0 */ lh     $t6, 0x46($a0)
/* 05F4 */ addiu  $at, $zero, 0x188
/* 05F8 */ beql   $t6, $at, .L648
/* 05FC */ lw     $ra, 0x1C($sp)
/* 0600 */ lw     $v0, 0xB8($a0)
/* 0604 */ lbu    $t7, 0x10($v0)
/* 0608 */ beqz   $t7, .L61C
/* 060C */ nop
/* 0610 */ bnez   $a1, .L61C
/* 0614 */ nop
/* 0618 */ sb     $zero, 0x10($v0)
.L61C:
/* 061C */ lw     $a0, GOT_data($gp)
/* 0620 */ lw     $a0, %lo(data_8)($a0)
/* 0624 */ beql   $a0, $zero, .L648
/* 0628 */ lw     $ra, 0x1C($sp)
/* 062C */ lw     $t9, GOT_dllFree($gp)
/* 0630 */ jalr   $t9
/* 0634 */ nop
/* 0638 */ lw     $gp, 0x18($sp)
/* 063C */ lw     $at, GOT_data($gp)
/* 0640 */ sw     $zero, %lo(data_8)($at)
/* 0644 */ lw     $ra, 0x1C($sp)
.L648:
/* 0648 */ addiu  $sp, $sp, 0x20
/* 064C */ jr     $ra
/* 0650 */ nop

# export 5
glabel SB_ShipShadow_getModelFlags
/* 0654 */ sw     $a0, 0x0($sp)
/* 0658 */ or     $v0, $zero, $zero
/* 065C */ jr     $ra
/* 0660 */ nop

# export 6
glabel SB_ShipShadow_getStateSize
/* 0664 */ sw     $a0, 0x0($sp)
/* 0668 */ sw     $a1, 0x4($sp)
/* 066C */ addiu  $v0, $zero, 0x14
/* 0670 */ jr     $ra
/* 0674 */ nop

# sequence callback; events set the ship's state 10-13, map groups and light effects
glabel SB_ShipShadow_seqCallback
/* 0678 */ lui    $gp, 0x0
/* 067C */ ori    $gp, $gp, 0x0
/* 0680 */ nop
/* 0684 */ addiu  $sp, $sp, -0x48
/* 0688 */ sw     $s1, 0x20($sp)
/* 068C */ sw     $s0, 0x1C($sp)
/* 0690 */ or     $s0, $a0, $zero
/* 0694 */ or     $s1, $a2, $zero
/* 0698 */ sw     $ra, 0x44($sp)
/* 069C */ sw     $fp, 0x40($sp)
/* 06A0 */ sw     $gp, 0x3C($sp)
/* 06A4 */ sw     $s7, 0x38($sp)
/* 06A8 */ sw     $s6, 0x34($sp)
/* 06AC */ sw     $s5, 0x30($sp)
/* 06B0 */ sw     $s4, 0x2C($sp)
/* 06B4 */ sw     $s3, 0x28($sp)
/* 06B8 */ sw     $s2, 0x24($sp)
/* 06BC */ sw     $a1, 0x4C($sp)
/* 06C0 */ sw     $a3, 0x54($sp)
/* 06C4 */ lw     $t6, GOT_D_8008C950($gp)
/* 06C8 */ lw     $at, GOT_data($gp)
/* 06CC */ addiu  $t7, $zero, -0x1
/* 06D0 */ lbu    $t6, 0x0($t6)
/* 06D4 */ or     $s2, $zero, $zero
/* 06D8 */ or     $s3, $s1, $zero
/* 06DC */ sw     $t6, %lo(data_C)($at)
/* 06E0 */ lbu    $v1, 0x98($s1)
/* 06E4 */ sh     $t7, 0x7A($s1)
/* 06E8 */ sb     $zero, 0x62($s1)
/* 06EC */ blez   $v1, .L8C4
/* 06F0 */ addiu  $s7, $zero, 0xB
/* 06F4 */ lw     $s5, GOT_data($gp)
/* 06F8 */ addiu  $fp, $zero, 0x1
/* 06FC */ addiu  $s6, $zero, 0xA
/* 0700 */ lw     $s4, GOT_gDLL_gameplay($gp)
/* 0704 */ addiu  $s5, $s5, %lo(data_0)
.L708:
/* 0708 */ lbu    $t8, 0x8E($s3)
/* 070C */ addiu  $t9, $t8, -0x1
/* 0710 */ sltiu  $at, $t9, 0x9
/* 0714 */ beql   $at, $zero, .L8B8
/* 0718 */ addiu  $s2, $s2, 0x1
/* 071C */ lw     $at, GOT_ro($gp)
/* 0720 */ sll    $t9, $t9, 2
/* 0724 */ addu   $at, $at, $t9
/* 0728 */ lw     $t9, %lo(jtbl_0)($at)
/* 072C */ addu   $t9, $t9, $gp
/* 0730 */ jr     $t9
/* 0734 */ nop
.L738:
/* 0738 */ sw     $s6, 0xDC($s0)
/* 073C */ b      .L8B4
/* 0740 */ lbu    $v1, 0x98($s1)
.L744:
/* 0744 */ sw     $s7, 0xDC($s0)
/* 0748 */ b      .L8B4
/* 074C */ lbu    $v1, 0x98($s1)
.L750:
/* 0750 */ addiu  $t0, $zero, 0xC
/* 0754 */ sw     $t0, 0xDC($s0)
/* 0758 */ b      .L8B4
/* 075C */ lbu    $v1, 0x98($s1)
.L760:
/* 0760 */ addiu  $t1, $zero, 0xD
/* 0764 */ sw     $t1, 0xDC($s0)
/* 0768 */ b      .L8B4
/* 076C */ lbu    $v1, 0x98($s1)
.L770:
/* 0770 */ lw     $t2, 0x0($s4)
/* 0774 */ lbu    $a0, 0x34($s0)
/* 0778 */ or     $a1, $fp, $zero
/* 077C */ lw     $t3, 0x0($t2)
/* 0780 */ or     $a2, $zero, $zero
/* 0784 */ lw     $t9, 0x50($t3)  # gDLL_gameplay[19]
/* 0788 */ jalr   $t9
/* 078C */ nop
/* 0790 */ lw     $t4, 0x0($s4)
/* 0794 */ lw     $gp, 0x3C($sp)
/* 0798 */ lbu    $a0, 0x34($s0)
/* 079C */ lw     $t5, 0x0($t4)
/* 07A0 */ addiu  $a1, $zero, 0x2
/* 07A4 */ or     $a2, $zero, $zero
/* 07A8 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 07AC */ jalr   $t9
/* 07B0 */ nop
/* 07B4 */ lw     $t6, 0x0($s4)
/* 07B8 */ lw     $gp, 0x3C($sp)
/* 07BC */ lbu    $a0, 0x34($s0)
/* 07C0 */ lw     $t7, 0x0($t6)
/* 07C4 */ addiu  $a1, $zero, 0x4
/* 07C8 */ or     $a2, $zero, $zero
/* 07CC */ lw     $t9, 0x50($t7)  # gDLL_gameplay[19]
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ lw     $gp, 0x3C($sp)
/* 07DC */ addiu  $a0, $zero, 0xD1
/* 07E0 */ or     $a1, $zero, $zero
/* 07E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 07E8 */ jalr   $t9
/* 07EC */ nop
/* 07F0 */ lw     $gp, 0x3C($sp)
/* 07F4 */ b      .L8B4
/* 07F8 */ lbu    $v1, 0x98($s1)
.L7FC:
/* 07FC */ lw     $t9, GOT_envLightFxStart($gp)
/* 0800 */ or     $a0, $s0, $zero
/* 0804 */ or     $a1, $s0, $zero
/* 0808 */ addiu  $a2, $zero, 0x77
/* 080C */ or     $a3, $zero, $zero
/* 0810 */ sw     $zero, 0x10($sp)
/* 0814 */ jalr   $t9
/* 0818 */ sw     $zero, 0x14($sp)
/* 081C */ lw     $gp, 0x3C($sp)
/* 0820 */ or     $a0, $s0, $zero
/* 0824 */ or     $a1, $s0, $zero
/* 0828 */ lw     $t9, GOT_envLightFxStart($gp)
/* 082C */ addiu  $a2, $zero, 0x78
/* 0830 */ or     $a3, $zero, $zero
/* 0834 */ sw     $zero, 0x10($sp)
/* 0838 */ jalr   $t9
/* 083C */ sw     $zero, 0x14($sp)
/* 0840 */ lw     $gp, 0x3C($sp)
/* 0844 */ or     $a0, $s0, $zero
/* 0848 */ or     $a1, $s0, $zero
/* 084C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0850 */ addiu  $a2, $zero, 0x80
/* 0854 */ or     $a3, $zero, $zero
/* 0858 */ sw     $zero, 0x10($sp)
/* 085C */ jalr   $t9
/* 0860 */ sw     $zero, 0x14($sp)
/* 0864 */ lw     $gp, 0x3C($sp)
/* 0868 */ b      .L8B4
/* 086C */ lbu    $v1, 0x98($s1)
.L870:
/* 0870 */ lw     $t8, GOT_gDLL_dll23($gp)
/* 0874 */ or     $a0, $zero, $zero
/* 0878 */ addiu  $a1, $zero, 0x1E
/* 087C */ lw     $t8, 0x0($t8)
/* 0880 */ addiu  $a2, $zero, 0x50
/* 0884 */ lw     $t0, 0x0($t8)
/* 0888 */ lw     $t9, 0x14($t0)  # gDLL_dll23[4]
/* 088C */ jalr   $t9
/* 0890 */ nop
/* 0894 */ lw     $gp, 0x3C($sp)
/* 0898 */ b      .L8B4
/* 089C */ lbu    $v1, 0x98($s1)
.L8A0:
/* 08A0 */ sb     $fp, 0x0($s5)
/* 08A4 */ b      .L8B4
/* 08A8 */ lbu    $v1, 0x98($s1)
.L8AC:
/* 08AC */ sb     $zero, 0x0($s5)
/* 08B0 */ lbu    $v1, 0x98($s1)
.L8B4:
/* 08B4 */ addiu  $s2, $s2, 0x1
.L8B8:
/* 08B8 */ slt    $at, $s2, $v1
/* 08BC */ bnez   $at, .L708
/* 08C0 */ addiu  $s3, $s3, 0x1
.L8C4:
/* 08C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 08C8 */ lw     $s4, GOT_gDLL_gameplay($gp)
/* 08CC */ addiu  $a0, $zero, 0x429
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ beqz   $v0, .L94C
/* 08DC */ lw     $gp, 0x3C($sp)
/* 08E0 */ lw     $t1, 0x0($s4)
/* 08E4 */ lbu    $a0, 0x34($s0)
/* 08E8 */ addiu  $a1, $zero, 0x2
/* 08EC */ lw     $t2, 0x0($t1)
/* 08F0 */ lw     $t9, 0x4C($t2)  # gDLL_gameplay[18]
/* 08F4 */ jalr   $t9
/* 08F8 */ nop
/* 08FC */ beqz   $v0, .L94C
/* 0900 */ lw     $gp, 0x3C($sp)
/* 0904 */ lw     $t3, 0x0($s4)
/* 0908 */ lbu    $a0, 0x34($s0)
/* 090C */ addiu  $a1, $zero, 0x1
/* 0910 */ lw     $t4, 0x0($t3)
/* 0914 */ or     $a2, $zero, $zero
/* 0918 */ lw     $t9, 0x50($t4)  # gDLL_gameplay[19]
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ lw     $t5, 0x0($s4)
/* 0928 */ lw     $gp, 0x3C($sp)
/* 092C */ lbu    $a0, 0x34($s0)
/* 0930 */ lw     $t6, 0x0($t5)
/* 0934 */ addiu  $a1, $zero, 0x2
/* 0938 */ or     $a2, $zero, $zero
/* 093C */ lw     $t9, 0x50($t6)  # gDLL_gameplay[19]
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $gp, 0x3C($sp)
.L94C:
/* 094C */ or     $v0, $zero, $zero
/* 0950 */ lw     $ra, 0x44($sp)
/* 0954 */ lw     $s0, 0x1C($sp)
/* 0958 */ lw     $s1, 0x20($sp)
/* 095C */ lw     $s2, 0x24($sp)
/* 0960 */ lw     $s3, 0x28($sp)
/* 0964 */ lw     $s4, 0x2C($sp)
/* 0968 */ lw     $s5, 0x30($sp)
/* 096C */ lw     $s6, 0x34($sp)
/* 0970 */ lw     $s7, 0x38($sp)
/* 0974 */ lw     $fp, 0x40($sp)
/* 0978 */ jr     $ra
/* 097C */ addiu  $sp, $sp, 0x48

dll_rodata
jtbl_0:
    .gpword .L738
    .gpword .L7FC
    .gpword .L870
    .gpword .L750
    .gpword .L760
    .gpword .L770
    .gpword .L8A0
    .gpword .L8AC
    .gpword .L744
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
data_8:
    .word 0x00000000
data_C:
    .word 0x00000003
data_10:
    .word 0xE49C44FF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
