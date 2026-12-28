# DLL 220 (id 0x800B): Chuka (objects: Chuka)
# text 0x900, rodata 0x30, data 0x20, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   Chuka_ctor
dll_dtor   Chuka_dtor
dll_export Chuka_setup  # 0
dll_export Chuka_control  # 1
dll_export Chuka_update  # 2
dll_export Chuka_print  # 3
dll_export Chuka_free  # 4
dll_export Chuka_getModelFlags  # 5
dll_export Chuka_getStateSize  # 6
dll_export Chuka_receiveOrder  # 7
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objFindTexture, 0x14
got_import mathRnd, 0x18
got_import D_8008C958, 0x1C
got_import objGetPlayer, 0x20
got_import sqrtf, 0x24
got_import arctan2f, 0x28
got_import gDLL_amsfx, 0x2C
got_import objGetHit, 0x30
got_import gDLL_baddiecontrol, 0x34
got_import bitTableSet, 0x38
got_import objDrawModel, 0x3C
got_import objNewPlacement, 0x40
got_import objSetupObject, 0x44
got_import objHitsOff, 0x48
dll_gp_relocs
    .word Chuka_setup
    .word Chuka_control
    .word Chuka_print
    .word Chuka_receiveOrder
    .word Chuka_throwIceBall
    .word Chuka_vanish
dll_data_relocs
dll_got_end

dll_text

glabel Chuka_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Chuka_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Chuka_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ or     $a3, $a0, $zero
/* 0038 */ lbu    $t6, 0xAF($a3)
/* 003C */ lw     $a2, 0xB8($a3)
/* 0040 */ addiu  $at, $zero, -0x1
/* 0044 */ ori    $t7, $t6, 0x8
/* 0048 */ sb     $t7, 0xAF($a3)
/* 004C */ lh     $t8, 0x18($a1)
/* 0050 */ sh     $t8, 0x10($a2)
/* 0054 */ lh     $t9, 0x10($a2)
/* 0058 */ beq    $t9, $at, .LAC
/* 005C */ sw     $t9, 0x20($sp)
/* 0060 */ or     $a0, $t9, $zero
/* 0064 */ lw     $t9, GOT_bitTableGet($gp)
/* 0068 */ sw     $a1, 0x2C($sp)
/* 006C */ sw     $a2, 0x24($sp)
/* 0070 */ jalr   $t9
/* 0074 */ sw     $a3, 0x28($sp)
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ lw     $a1, 0x2C($sp)
/* 0080 */ lw     $a2, 0x24($sp)
/* 0084 */ beqz   $v0, .LAC
/* 0088 */ lw     $a3, 0x28($sp)
/* 008C */ lw     $t9, GOT_text($gp)
/* 0090 */ or     $a0, $a3, $zero
/* 0094 */ or     $a1, $a2, $zero
/* 0098 */ addiu  $t9, $t9, %lo(Chuka_vanish)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ b      .L108
/* 00A8 */ lw     $gp, 0x18($sp)
.LAC:
/* 00AC */ lbu    $t1, 0x29($a1)
/* 00B0 */ sll    $t2, $t1, 3
/* 00B4 */ sh     $t2, 0x6($a2)
/* 00B8 */ lh     $t3, 0x22($a1)
/* 00BC */ sh     $t3, 0xA($a2)
/* 00C0 */ lbu    $t4, 0x32($a1)
/* 00C4 */ sb     $t4, 0xC($a2)
/* 00C8 */ lb     $t6, 0x28($a1)
/* 00CC */ sll    $t7, $t6, 2
/* 00D0 */ subu   $t7, $t7, $t6
/* 00D4 */ sll    $t7, $t7, 3
/* 00D8 */ subu   $t7, $t7, $t6
/* 00DC */ sll    $t7, $t7, 2
/* 00E0 */ subu   $t7, $t7, $t6
/* 00E4 */ sll    $t7, $t7, 1
/* 00E8 */ sh     $t7, 0x8($a2)
/* 00EC */ lbu    $t8, 0x2F($a1)
/* 00F0 */ sb     $t8, 0xD($a2)
/* 00F4 */ lb     $t9, 0x27($a1)
/* 00F8 */ sb     $t9, 0xE($a2)
/* 00FC */ lb     $t0, 0x2A($a1)
/* 0100 */ sll    $t1, $t0, 8
/* 0104 */ sh     $t1, 0x0($a3)
.L108:
/* 0108 */ lw     $ra, 0x1C($sp)
/* 010C */ addiu  $sp, $sp, 0x28
/* 0110 */ jr     $ra
/* 0114 */ nop

# export 1
glabel Chuka_control
/* 0118 */ lui    $gp, 0x0
/* 011C */ ori    $gp, $gp, 0x0
/* 0120 */ nop
/* 0124 */ addiu  $sp, $sp, -0x78
/* 0128 */ sw     $s1, 0x2C($sp)
/* 012C */ or     $s1, $a0, $zero
/* 0130 */ sw     $ra, 0x34($sp)
/* 0134 */ sw     $gp, 0x30($sp)
/* 0138 */ sw     $s0, 0x28($sp)
/* 013C */ lw     $s0, 0xB8($s1)
/* 0140 */ lbu    $t6, 0x4($s0)
/* 0144 */ andi   $t7, $t6, 0x2
/* 0148 */ bnel   $t7, $zero, .L660
/* 014C */ lw     $ra, 0x34($sp)
/* 0150 */ lw     $t9, GOT_objFindTexture($gp)
/* 0154 */ or     $a0, $s1, $zero
/* 0158 */ or     $a1, $zero, $zero
/* 015C */ jalr   $t9
/* 0160 */ or     $a2, $zero, $zero
/* 0164 */ lui    $at, 0x4180
/* 0168 */ mtc1   $at, $f2
/* 016C */ lwc1   $f0, 0x0($s0)
/* 0170 */ lw     $gp, 0x30($sp)
/* 0174 */ c.lt.s $f0, $f2
/* 0178 */ nop
/* 017C */ bc1f   .L220
/* 0180 */ nop
/* 0184 */ trunc.w.s $f4, $f0
/* 0188 */ addiu  $at, $zero, 0xA
/* 018C */ mfc1   $v1, $f4
/* 0190 */ nop
/* 0194 */ bne    $v1, $at, .L1B8
/* 0198 */ nop
/* 019C */ lwc1   $f6, 0x0($s0)
/* 01A0 */ lbu    $t9, 0x4($s0)
/* 01A4 */ trunc.w.s $f8, $f6
/* 01A8 */ ori    $t0, $t9, 0x1
/* 01AC */ sb     $t0, 0x4($s0)
/* 01B0 */ mfc1   $v1, $f8
/* 01B4 */ nop
.L1B8:
/* 01B8 */ lw     $t2, GOT_data($gp)
/* 01BC */ lui    $at, 0x3F80
/* 01C0 */ mtc1   $at, $f16
/* 01C4 */ addiu  $t2, $t2, %lo(data_0)
/* 01C8 */ addu   $t3, $v1, $t2
/* 01CC */ lbu    $t4, 0x0($t3)
/* 01D0 */ sll    $t5, $t4, 8
/* 01D4 */ sw     $t5, 0x0($v0)
/* 01D8 */ lwc1   $f10, 0x0($s0)
/* 01DC */ add.s  $f18, $f10, $f16
/* 01E0 */ swc1   $f18, 0x0($s0)
/* 01E4 */ lwc1   $f4, 0x0($s0)
/* 01E8 */ c.eq.s $f2, $f4
/* 01EC */ nop
/* 01F0 */ bc1f   .L264
/* 01F4 */ nop
/* 01F8 */ lw     $t9, GOT_mathRnd($gp)
/* 01FC */ addiu  $a0, $zero, 0x10
/* 0200 */ addiu  $a1, $zero, 0xF5
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ mtc1   $v0, $f6
/* 0210 */ lw     $gp, 0x30($sp)
/* 0214 */ cvt.s.w $f8, $f6
/* 0218 */ b      .L264
/* 021C */ swc1   $f8, 0x0($s0)
.L220:
/* 0220 */ lw     $at, GOT_D_8008C958($gp)
/* 0224 */ lwc1   $f2, 0x0($at)
/* 0228 */ lui    $at, 0x437F
/* 022C */ mtc1   $at, $f10
/* 0230 */ nop
/* 0234 */ sub.s  $f16, $f10, $f0
/* 0238 */ c.le.s $f2, $f16
/* 023C */ nop
/* 0240 */ bc1fl  .L258
/* 0244 */ mtc1   $zero, $f4
/* 0248 */ add.s  $f18, $f0, $f2
/* 024C */ b      .L260
/* 0250 */ swc1   $f18, 0x0($s0)
/* 0254 */ mtc1   $zero, $f4
.L258:
/* 0258 */ nop
/* 025C */ swc1   $f4, 0x0($s0)
.L260:
/* 0260 */ sw     $zero, 0x0($v0)
.L264:
/* 0264 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lwc1   $f6, 0xC($v0)
/* 0274 */ lwc1   $f8, 0xC($s1)
/* 0278 */ lwc1   $f10, 0x14($v0)
/* 027C */ lwc1   $f16, 0x14($s1)
/* 0280 */ sub.s  $f0, $f6, $f8
/* 0284 */ lw     $gp, 0x30($sp)
/* 0288 */ sw     $v0, 0x60($sp)
/* 028C */ sub.s  $f2, $f10, $f16
/* 0290 */ mul.s  $f18, $f0, $f0
/* 0294 */ lw     $t9, GOT_sqrtf($gp)
/* 0298 */ mul.s  $f4, $f2, $f2
/* 029C */ jalr   $t9
/* 02A0 */ add.s  $f12, $f18, $f4
/* 02A4 */ cfc1   $t6, $31
/* 02A8 */ addiu  $v0, $zero, 0x1
/* 02AC */ ctc1   $v0, $31
/* 02B0 */ lw     $gp, 0x30($sp)
/* 02B4 */ lw     $a0, 0x60($sp)
/* 02B8 */ cvt.w.s $f6, $f0
/* 02BC */ lui    $at, 0x4F00
/* 02C0 */ cfc1   $v0, $31
/* 02C4 */ nop
/* 02C8 */ andi   $v0, $v0, 0x78
/* 02CC */ beql   $v0, $zero, .L31C
/* 02D0 */ mfc1   $v0, $f6
/* 02D4 */ mtc1   $at, $f6
/* 02D8 */ addiu  $v0, $zero, 0x1
/* 02DC */ sub.s  $f6, $f0, $f6
/* 02E0 */ ctc1   $v0, $31
/* 02E4 */ nop
/* 02E8 */ cvt.w.s $f6, $f6
/* 02EC */ cfc1   $v0, $31
/* 02F0 */ nop
/* 02F4 */ andi   $v0, $v0, 0x78
/* 02F8 */ bnez   $v0, .L310
/* 02FC */ nop
/* 0300 */ mfc1   $v0, $f6
/* 0304 */ lui    $at, 0x8000
/* 0308 */ b      .L328
/* 030C */ or     $v0, $v0, $at
.L310:
/* 0310 */ b      .L328
/* 0314 */ addiu  $v0, $zero, -0x1
/* 0318 */ mfc1   $v0, $f6
.L31C:
/* 031C */ nop
/* 0320 */ bltz   $v0, .L310
/* 0324 */ nop
.L328:
/* 0328 */ sh     $v0, 0x66($sp)
/* 032C */ lhu    $v1, 0x6($s0)
/* 0330 */ andi   $t7, $v0, 0xFFFF
/* 0334 */ ctc1   $t6, $31
/* 0338 */ slt    $at, $t7, $v1
/* 033C */ beql   $at, $zero, .L528
/* 0340 */ lbu    $t6, 0x4($s0)
/* 0344 */ lhu    $t8, 0x12($s0)
/* 0348 */ slt    $at, $t8, $v1
/* 034C */ bnel   $at, $zero, .L368
/* 0350 */ lbu    $t0, 0x4($s0)
/* 0354 */ mtc1   $zero, $f8
/* 0358 */ addiu  $t9, $zero, 0x5
/* 035C */ sb     $t9, 0x4($s0)
/* 0360 */ swc1   $f8, 0x0($s0)
/* 0364 */ lbu    $t0, 0x4($s0)
.L368:
/* 0368 */ andi   $t1, $t0, 0x5
/* 036C */ beql   $t1, $zero, .L574
/* 0370 */ lhu    $t1, 0x66($sp)
/* 0374 */ lwc1   $f10, 0x18($a0)
/* 0378 */ lwc1   $f16, 0x18($s1)
/* 037C */ lw     $t9, GOT_arctan2f($gp)
/* 0380 */ sub.s  $f18, $f10, $f16
/* 0384 */ swc1   $f18, 0x40($sp)
/* 0388 */ lwc1   $f6, 0x1C($s1)
/* 038C */ lwc1   $f4, 0x1C($a0)
/* 0390 */ lwc1   $f12, 0x40($sp)
/* 0394 */ sub.s  $f8, $f4, $f6
/* 0398 */ swc1   $f8, 0x44($sp)
/* 039C */ lwc1   $f16, 0x20($s1)
/* 03A0 */ lwc1   $f10, 0x20($a0)
/* 03A4 */ sub.s  $f18, $f10, $f16
/* 03A8 */ swc1   $f18, 0x48($sp)
/* 03AC */ jalr   $t9
/* 03B0 */ lwc1   $f14, 0x48($sp)
/* 03B4 */ lh     $t2, 0x0($s1)
/* 03B8 */ ori    $at, $zero, 0x8001
/* 03BC */ lw     $gp, 0x30($sp)
/* 03C0 */ andi   $t3, $t2, 0xFFFF
/* 03C4 */ subu   $v1, $v0, $t3
/* 03C8 */ slt    $at, $v1, $at
/* 03CC */ bnez   $at, .L3E0
/* 03D0 */ ori    $t4, $zero, 0xFFFF
/* 03D4 */ lui    $at, 0xFFFF
/* 03D8 */ ori    $at, $at, 0x1
/* 03DC */ addu   $v1, $v1, $at
.L3E0:
/* 03E0 */ slti   $at, $v1, -0x8000
/* 03E4 */ beqz   $at, .L3F0
/* 03E8 */ ori    $at, $zero, 0xFFFF
/* 03EC */ addu   $v1, $v1, $at
.L3F0:
/* 03F0 */ lhu    $a0, 0x8($s0)
/* 03F4 */ andi   $v0, $v1, 0xFFFF
/* 03F8 */ slt    $at, $v0, $a0
/* 03FC */ bnez   $at, .L414
/* 0400 */ subu   $t5, $t4, $a0
/* 0404 */ andi   $t6, $t5, 0xFFFF
/* 0408 */ slt    $at, $t6, $v0
/* 040C */ beqz   $at, .L4E4
/* 0410 */ nop
.L414:
/* 0414 */ lw     $t9, GOT_mathRnd($gp)
/* 0418 */ or     $a0, $zero, $zero
/* 041C */ addiu  $a1, $zero, 0x63
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lbu    $t7, 0xD($s0)
/* 042C */ lw     $gp, 0x30($sp)
/* 0430 */ slt    $at, $v0, $t7
/* 0434 */ bnez   $at, .L44C
/* 0438 */ nop
/* 043C */ lbu    $t8, 0x4($s0)
/* 0440 */ andi   $t9, $t8, 0x4
/* 0444 */ beqz   $t9, .L4A4
/* 0448 */ nop
.L44C:
/* 044C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0450 */ sw     $zero, 0x10($sp)
/* 0454 */ sw     $zero, 0x14($sp)
/* 0458 */ lw     $t0, 0x0($t0)
/* 045C */ sw     $zero, 0x18($sp)
/* 0460 */ lw     $a1, GOT_data($gp)
/* 0464 */ lw     $t1, 0x0($t0)
/* 0468 */ or     $a0, $s1, $zero
/* 046C */ addiu  $a2, $zero, 0x7F
/* 0470 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0474 */ or     $a3, $zero, $zero
/* 0478 */ lhu    $a1, %lo(data_18+2)($a1)
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x30($sp)
/* 0488 */ or     $a0, $s1, $zero
/* 048C */ lw     $t9, GOT_text($gp)
/* 0490 */ addiu  $t9, $t9, %lo(Chuka_throwIceBall)
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ b      .L570
/* 04A0 */ lw     $gp, 0x30($sp)
.L4A4:
/* 04A4 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 04A8 */ sw     $zero, 0x10($sp)
/* 04AC */ sw     $zero, 0x14($sp)
/* 04B0 */ lw     $t2, 0x0($t2)
/* 04B4 */ sw     $zero, 0x18($sp)
/* 04B8 */ lw     $a1, GOT_data($gp)
/* 04BC */ lw     $t3, 0x0($t2)
/* 04C0 */ or     $a0, $s1, $zero
/* 04C4 */ addiu  $a2, $zero, 0x7F
/* 04C8 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 04CC */ or     $a3, $zero, $zero
/* 04D0 */ lhu    $a1, %lo(data_10+2)($a1)
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ b      .L570
/* 04E0 */ lw     $gp, 0x30($sp)
.L4E4:
/* 04E4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 04E8 */ sw     $zero, 0x10($sp)
/* 04EC */ sw     $zero, 0x14($sp)
/* 04F0 */ lw     $t4, 0x0($t4)
/* 04F4 */ sw     $zero, 0x18($sp)
/* 04F8 */ lw     $a1, GOT_data($gp)
/* 04FC */ lw     $t5, 0x0($t4)
/* 0500 */ or     $a0, $s1, $zero
/* 0504 */ addiu  $a2, $zero, 0x7F
/* 0508 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 050C */ or     $a3, $zero, $zero
/* 0510 */ lhu    $a1, %lo(data_10+2)($a1)
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ b      .L570
/* 0520 */ lw     $gp, 0x30($sp)
/* 0524 */ lbu    $t6, 0x4($s0)
.L528:
/* 0528 */ andi   $t7, $t6, 0x1
/* 052C */ beql   $t7, $zero, .L574
/* 0530 */ lhu    $t1, 0x66($sp)
/* 0534 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0538 */ sw     $zero, 0x10($sp)
/* 053C */ sw     $zero, 0x14($sp)
/* 0540 */ lw     $t8, 0x0($t8)
/* 0544 */ sw     $zero, 0x18($sp)
/* 0548 */ lw     $a1, GOT_data($gp)
/* 054C */ lw     $t0, 0x0($t8)
/* 0550 */ or     $a0, $s1, $zero
/* 0554 */ addiu  $a2, $zero, 0x7F
/* 0558 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 055C */ or     $a3, $zero, $zero
/* 0560 */ lhu    $a1, %lo(data_10+2)($a1)
/* 0564 */ jalr   $t9
/* 0568 */ nop
/* 056C */ lw     $gp, 0x30($sp)
.L570:
/* 0570 */ lhu    $t1, 0x66($sp)
.L574:
/* 0574 */ or     $a0, $s1, $zero
/* 0578 */ addiu  $a1, $sp, 0x5C
/* 057C */ sh     $t1, 0x12($s0)
/* 0580 */ lw     $t9, GOT_objGetHit($gp)
/* 0584 */ addiu  $a2, $sp, 0x54
/* 0588 */ addiu  $a3, $sp, 0x50
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ addiu  $at, $zero, 0xF
/* 0598 */ bne    $v0, $at, .L650
/* 059C */ lw     $gp, 0x30($sp)
/* 05A0 */ lbu    $t2, 0xC($s0)
/* 05A4 */ addiu  $t3, $t2, -0x1
/* 05A8 */ andi   $t4, $t3, 0xFF
/* 05AC */ bgtz   $t4, .L650
/* 05B0 */ sb     $t3, 0xC($s0)
/* 05B4 */ lw     $t9, GOT_text($gp)
/* 05B8 */ or     $a0, $s1, $zero
/* 05BC */ or     $a1, $s0, $zero
/* 05C0 */ addiu  $t9, $t9, %lo(Chuka_vanish)
/* 05C4 */ jalr   $t9
/* 05C8 */ nop
/* 05CC */ lw     $gp, 0x30($sp)
/* 05D0 */ or     $a0, $s1, $zero
/* 05D4 */ lh     $a1, 0xA($s0)
/* 05D8 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 05DC */ addiu  $a2, $zero, -0x1
/* 05E0 */ addiu  $a3, $zero, 0x1
/* 05E4 */ lw     $t5, 0x0($t5)
/* 05E8 */ lw     $t6, 0x0($t5)
/* 05EC */ lw     $t9, 0x4C($t6)  # gDLL_baddiecontrol[18]
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lw     $gp, 0x30($sp)
/* 05FC */ sw     $zero, 0x10($sp)
/* 0600 */ sw     $zero, 0x14($sp)
/* 0604 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0608 */ sw     $zero, 0x18($sp)
/* 060C */ lw     $a1, GOT_data($gp)
/* 0610 */ lw     $t7, 0x0($t7)
/* 0614 */ or     $a0, $s1, $zero
/* 0618 */ addiu  $a2, $zero, 0x7F
/* 061C */ lw     $t8, 0x0($t7)
/* 0620 */ or     $a3, $zero, $zero
/* 0624 */ lhu    $a1, %lo(data_1C+2)($a1)
/* 0628 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lw     $gp, 0x30($sp)
/* 0638 */ lh     $a0, 0x10($s0)
/* 063C */ addiu  $a1, $zero, 0x1
/* 0640 */ lw     $t9, GOT_bitTableSet($gp)
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ lw     $gp, 0x30($sp)
.L650:
/* 0650 */ lbu    $t0, 0x4($s0)
/* 0654 */ andi   $t1, $t0, 0xFFFA
/* 0658 */ sb     $t1, 0x4($s0)
/* 065C */ lw     $ra, 0x34($sp)
.L660:
/* 0660 */ lw     $s0, 0x28($sp)
/* 0664 */ lw     $s1, 0x2C($sp)
/* 0668 */ jr     $ra
/* 066C */ addiu  $sp, $sp, 0x78

# export 2
glabel Chuka_update
/* 0670 */ sw     $a0, 0x0($sp)
/* 0674 */ jr     $ra
/* 0678 */ nop

# export 3
glabel Chuka_print
/* 067C */ lui    $gp, 0x0
/* 0680 */ ori    $gp, $gp, 0x0
/* 0684 */ nop
/* 0688 */ addiu  $sp, $sp, -0x28
/* 068C */ sw     $ra, 0x24($sp)
/* 0690 */ sw     $gp, 0x20($sp)
/* 0694 */ lb     $t6, 0x3F($sp)
/* 0698 */ lw     $t7, 0x38($sp)
/* 069C */ lui    $at, 0x3F80
/* 06A0 */ beql   $t6, $zero, .L6C4
/* 06A4 */ lw     $ra, 0x24($sp)
/* 06A8 */ lw     $t9, GOT_objDrawModel($gp)
/* 06AC */ mtc1   $at, $f18
/* 06B0 */ sw     $t7, 0x10($sp)
/* 06B4 */ jalr   $t9
/* 06B8 */ swc1   $f18, 0x14($sp)
/* 06BC */ lw     $gp, 0x20($sp)
/* 06C0 */ lw     $ra, 0x24($sp)
.L6C4:
/* 06C4 */ addiu  $sp, $sp, 0x28
/* 06C8 */ jr     $ra
/* 06CC */ nop

# export 4
glabel Chuka_free
/* 06D0 */ sw     $a0, 0x0($sp)
/* 06D4 */ sw     $a1, 0x4($sp)
/* 06D8 */ jr     $ra
/* 06DC */ nop

# export 5
glabel Chuka_getModelFlags
/* 06E0 */ sw     $a0, 0x0($sp)
/* 06E4 */ or     $v0, $zero, $zero
/* 06E8 */ jr     $ra
/* 06EC */ nop

# export 6
glabel Chuka_getStateSize
/* 06F0 */ sw     $a0, 0x0($sp)
/* 06F4 */ sw     $a1, 0x4($sp)
/* 06F8 */ addiu  $v0, $zero, 0x14
/* 06FC */ jr     $ra
/* 0700 */ nop

# order 0x80 from its projectile that hit: plays sound 0x492
# export 7
glabel Chuka_receiveOrder
/* 0704 */ lui    $gp, 0x0
/* 0708 */ ori    $gp, $gp, 0x0
/* 070C */ nop
/* 0710 */ addiu  $sp, $sp, -0x30
/* 0714 */ sw     $a1, 0x34($sp)
/* 0718 */ andi   $t6, $a1, 0xFF
/* 071C */ or     $a1, $t6, $zero
/* 0720 */ sw     $ra, 0x2C($sp)
/* 0724 */ sw     $gp, 0x28($sp)
/* 0728 */ addiu  $at, $zero, 0x80
/* 072C */ bnel   $a1, $at, .L76C
/* 0730 */ lw     $ra, 0x2C($sp)
/* 0734 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0738 */ sw     $zero, 0x10($sp)
/* 073C */ sw     $zero, 0x14($sp)
/* 0740 */ lw     $t7, 0x0($t7)
/* 0744 */ sw     $zero, 0x18($sp)
/* 0748 */ addiu  $a1, $zero, 0x492
/* 074C */ lw     $t8, 0x0($t7)
/* 0750 */ addiu  $a2, $zero, 0x7F
/* 0754 */ or     $a3, $zero, $zero
/* 0758 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 075C */ jalr   $t9
/* 0760 */ nop
/* 0764 */ lw     $gp, 0x28($sp)
/* 0768 */ lw     $ra, 0x2C($sp)
.L76C:
/* 076C */ addiu  $sp, $sp, 0x30
/* 0770 */ jr     $ra
/* 0774 */ nop

# creates object 0x2CB with a speed that reaches the player in 42 ticks
glabel Chuka_throwIceBall
/* 0778 */ lui    $gp, 0x0
/* 077C */ ori    $gp, $gp, 0x0
/* 0780 */ nop
/* 0784 */ addiu  $sp, $sp, -0x38
/* 0788 */ sw     $s0, 0x1C($sp)
/* 078C */ or     $s0, $a0, $zero
/* 0790 */ sw     $ra, 0x24($sp)
/* 0794 */ sw     $gp, 0x20($sp)
/* 0798 */ lw     $t9, GOT_objNewPlacement($gp)
/* 079C */ lw     $t6, 0xB8($s0)
/* 07A0 */ addiu  $a0, $zero, 0x24
/* 07A4 */ addiu  $a1, $zero, 0x2CB
/* 07A8 */ jalr   $t9
/* 07AC */ sw     $t6, 0x34($sp)
/* 07B0 */ lwc1   $f4, 0xC($s0)
/* 07B4 */ lw     $gp, 0x20($sp)
/* 07B8 */ addiu  $t7, $zero, 0x2
/* 07BC */ swc1   $f4, 0x8($v0)
/* 07C0 */ lwc1   $f6, 0x10($s0)
/* 07C4 */ addiu  $t8, $zero, 0x4
/* 07C8 */ addiu  $t9, $zero, 0xFF
/* 07CC */ swc1   $f6, 0xC($v0)
/* 07D0 */ lwc1   $f8, 0x14($s0)
/* 07D4 */ sb     $t7, 0x4($v0)
/* 07D8 */ sb     $t8, 0x5($v0)
/* 07DC */ sb     $t9, 0x7($v0)
/* 07E0 */ swc1   $f8, 0x10($v0)
/* 07E4 */ lw     $t9, GOT_objSetupObject($gp)
/* 07E8 */ sw     $zero, 0x10($sp)
/* 07EC */ or     $a0, $v0, $zero
/* 07F0 */ addiu  $a1, $zero, 0x5
/* 07F4 */ addiu  $a2, $zero, -0x1
/* 07F8 */ jalr   $t9
/* 07FC */ addiu  $a3, $zero, -0x1
/* 0800 */ beqz   $v0, .L890
/* 0804 */ lw     $gp, 0x20($sp)
/* 0808 */ lw     $t9, GOT_objGetPlayer($gp)
/* 080C */ sw     $v0, 0x2C($sp)
/* 0810 */ jalr   $t9
/* 0814 */ nop
/* 0818 */ lwc1   $f10, 0xC($v0)
/* 081C */ lwc1   $f16, 0xC($s0)
/* 0820 */ lui    $at, 0x4228
/* 0824 */ mtc1   $at, $f0
/* 0828 */ sub.s  $f18, $f10, $f16
/* 082C */ lw     $v1, 0x2C($sp)
/* 0830 */ lw     $gp, 0x20($sp)
/* 0834 */ lui    $at, 0x4F80
/* 0838 */ div.s  $f4, $f18, $f0
/* 083C */ swc1   $f4, 0x24($v1)
/* 0840 */ lw     $t0, 0x34($sp)
/* 0844 */ lwc1   $f6, 0x10($v0)
/* 0848 */ lbu    $t1, 0xE($t0)
/* 084C */ mtc1   $t1, $f8
/* 0850 */ bgez   $t1, .L864
/* 0854 */ cvt.s.w $f10, $f8
/* 0858 */ mtc1   $at, $f16
/* 085C */ nop
/* 0860 */ add.s  $f10, $f10, $f16
.L864:
/* 0864 */ add.s  $f18, $f6, $f10
/* 0868 */ lwc1   $f4, 0x10($s0)
/* 086C */ sub.s  $f8, $f18, $f4
/* 0870 */ div.s  $f16, $f8, $f0
/* 0874 */ swc1   $f16, 0x28($v1)
/* 0878 */ lwc1   $f10, 0x14($s0)
/* 087C */ lwc1   $f6, 0x14($v0)
/* 0880 */ sw     $s0, 0xC4($v1)
/* 0884 */ sub.s  $f18, $f6, $f10
/* 0888 */ div.s  $f4, $f18, $f0
/* 088C */ swc1   $f4, 0x2C($v1)
.L890:
/* 0890 */ lw     $ra, 0x24($sp)
/* 0894 */ lw     $s0, 0x1C($sp)
/* 0898 */ addiu  $sp, $sp, 0x38
/* 089C */ jr     $ra
/* 08A0 */ nop

# switches hits off, hides the object and sets flag 2, with which control does nothing
glabel Chuka_vanish
/* 08A4 */ lui    $gp, 0x0
/* 08A8 */ ori    $gp, $gp, 0x0
/* 08AC */ nop
/* 08B0 */ addiu  $sp, $sp, -0x20
/* 08B4 */ sw     $ra, 0x1C($sp)
/* 08B8 */ sw     $gp, 0x18($sp)
/* 08BC */ sw     $a1, 0x24($sp)
/* 08C0 */ lw     $t9, GOT_objHitsOff($gp)
/* 08C4 */ sw     $a0, 0x20($sp)
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ lw     $a0, 0x20($sp)
/* 08D4 */ lw     $v0, 0x24($sp)
/* 08D8 */ lw     $gp, 0x18($sp)
/* 08DC */ lh     $t6, 0x6($a0)
/* 08E0 */ ori    $t7, $t6, 0x4000
/* 08E4 */ sh     $t7, 0x6($a0)
/* 08E8 */ lbu    $t8, 0x4($v0)
/* 08EC */ ori    $t9, $t8, 0x2
/* 08F0 */ sb     $t9, 0x4($v0)
/* 08F4 */ lw     $ra, 0x1C($sp)
/* 08F8 */ jr     $ra
/* 08FC */ addiu  $sp, $sp, 0x20

dll_rodata
ro_0:
    .asciz "BADDIE:Chuka Unknown message [%d]\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00010102
    .word 0x02020202
    .word 0x02020202
    .word 0x02010100
data_10:
    .word 0x00000491
    .word 0x00000492
data_18:
    .word 0x00000493
data_1C:
    .word 0x000004B1
