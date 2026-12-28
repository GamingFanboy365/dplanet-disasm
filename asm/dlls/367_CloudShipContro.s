# DLL 367 (id 0x809E): CloudShipContro (objects: CloudShipContro)
# text 0xFE0, rodata 0x20, data 0x30, bss 0x180
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CloudShipContro_ctor
dll_dtor   CloudShipContro_dtor
dll_export CloudShipContro_setup  # 0
dll_export CloudShipContro_control  # 1
dll_export CloudShipContro_update  # 2
dll_export CloudShipContro_print  # 3
dll_export CloudShipContro_free  # 4
dll_export CloudShipContro_getModelFlags  # 5
dll_export CloudShipContro_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import gDLL_curves, 0x14
got_import objPopMessage, 0x18
got_import objSendMessage, 0x1C
got_import objSendMessageToAll, 0x20
got_import objDrawModel, 0x24
got_import carrierToWorld, 0x28
got_import mathRnd, 0x2C
dll_gp_relocs
    .word CloudShipContro_ctor
    .word CloudShipContro_setup
    .word CloudShipContro_control
    .word CloudShipContro_print
    .word CloudShipContro_free
    .word CloudShipContro_countGuards
    .word CloudShipContro_updateGuards
    .word CloudShipContro_startSpecial
    .word CloudShipContro_updateSpecial
    .word CloudShipContro_chooseNextPoint
dll_data_relocs
dll_got_end

dll_text

glabel CloudShipContro_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $at, GOT_data($gp)
/* 0014 */ addiu  $t6, $zero, 0x1
/* 0018 */ sb     $t6, %lo(data_0)($at)
/* 001C */ jr     $ra
/* 0020 */ nop

glabel CloudShipContro_dtor
/* 0024 */ sw     $a0, 0x0($sp)
/* 0028 */ jr     $ra
/* 002C */ nop

# export 0
glabel CloudShipContro_setup
/* 0030 */ lui    $gp, 0x0
/* 0034 */ ori    $gp, $gp, 0x0
/* 0038 */ nop
/* 003C */ addiu  $sp, $sp, -0x20
/* 0040 */ sw     $ra, 0x1C($sp)
/* 0044 */ sw     $gp, 0x18($sp)
/* 0048 */ sw     $a1, 0x24($sp)
/* 004C */ sw     $a2, 0x28($sp)
/* 0050 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0054 */ addiu  $a1, $zero, 0xA
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $ra, 0x1C($sp)
/* 0068 */ addiu  $sp, $sp, 0x20
/* 006C */ jr     $ra
/* 0070 */ nop

# export 1
glabel CloudShipContro_control
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x78
/* 0084 */ sw     $s1, 0x20($sp)
/* 0088 */ lw     $s1, GOT_data($gp)
/* 008C */ sw     $s3, 0x28($sp)
/* 0090 */ or     $s3, $a0, $zero
/* 0094 */ sw     $ra, 0x44($sp)
/* 0098 */ sw     $fp, 0x40($sp)
/* 009C */ sw     $gp, 0x3C($sp)
/* 00A0 */ sw     $s7, 0x38($sp)
/* 00A4 */ sw     $s6, 0x34($sp)
/* 00A8 */ sw     $s5, 0x30($sp)
/* 00AC */ sw     $s4, 0x2C($sp)
/* 00B0 */ sw     $s2, 0x24($sp)
/* 00B4 */ sw     $s0, 0x1C($sp)
/* 00B8 */ addiu  $s1, $s1, %lo(data_0)
/* 00BC */ lb     $t6, 0x0($s1)
/* 00C0 */ sw     $zero, 0x68($sp)
/* 00C4 */ beqz   $t6, .L174
/* 00C8 */ nop
/* 00CC */ lw     $s0, GOT_gDLL_curves($gp)
/* 00D0 */ addiu  $a0, $zero, 0x4
/* 00D4 */ lw     $t7, 0x0($s0)
/* 00D8 */ lw     $t8, 0x0($t7)
/* 00DC */ lw     $t9, 0x40($t8)  # gDLL_curves[15]
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x3C($sp)
/* 00EC */ addiu  $a0, $zero, 0x2
/* 00F0 */ lw     $at, GOT_bss($gp)
/* 00F4 */ sw     $v0, %lo(bss_0)($at)
/* 00F8 */ lw     $t0, 0x0($s0)
/* 00FC */ lw     $t1, 0x0($t0)
/* 0100 */ lw     $t9, 0x40($t1)  # gDLL_curves[15]
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x3C($sp)
/* 0110 */ lw     $t2, GOT_bss($gp)
/* 0114 */ lw     $at, GOT_bss($gp)
/* 0118 */ lw     $t2, %lo(bss_0)($t2)
/* 011C */ sw     $v0, %lo(bss_4)($at)
/* 0120 */ addiu  $at, $zero, -0x1
/* 0124 */ beq    $t2, $at, .L144
/* 0128 */ nop
/* 012C */ lw     $t9, GOT_text($gp)
/* 0130 */ or     $a0, $s3, $zero
/* 0134 */ addiu  $t9, $t9, %lo(CloudShipContro_countGuards)
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x3C($sp)
.L144:
/* 0144 */ lw     $t3, GOT_bss($gp)
/* 0148 */ addiu  $at, $zero, -0x1
/* 014C */ lw     $t3, %lo(bss_4)($t3)
/* 0150 */ beql   $t3, $at, .L174
/* 0154 */ sb     $zero, 0x0($s1)
/* 0158 */ lw     $t9, GOT_text($gp)
/* 015C */ or     $a0, $s3, $zero
/* 0160 */ addiu  $t9, $t9, %lo(CloudShipContro_startSpecial)
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $gp, 0x3C($sp)
/* 0170 */ sb     $zero, 0x0($s1)
.L174:
/* 0174 */ lw     $t9, GOT_objPopMessage($gp)
/* 0178 */ lw     $at, GOT_data($gp)
/* 017C */ or     $a0, $s3, $zero
/* 0180 */ addiu  $a1, $sp, 0x74
/* 0184 */ addiu  $a2, $sp, 0x70
/* 0188 */ addiu  $a3, $sp, 0x68
/* 018C */ jalr   $t9
/* 0190 */ sb     $zero, %lo(data_4)($at)
/* 0194 */ beqz   $v0, .L598
/* 0198 */ lw     $gp, 0x3C($sp)
/* 019C */ lw     $fp, GOT_data($gp)
/* 01A0 */ lw     $s5, GOT_bss($gp)
/* 01A4 */ lui    $s7, 0xF
/* 01A8 */ lui    $s4, 0xF
/* 01AC */ ori    $s4, $s4, 0x6
/* 01B0 */ ori    $s7, $s7, 0x7
/* 01B4 */ addiu  $s6, $zero, 0x1
/* 01B8 */ addiu  $fp, $fp, %lo(data_8)
/* 01BC */ addiu  $s5, $s5, %lo(bss_90)
.L1C0:
/* 01C0 */ lw     $a0, 0x74($sp)
/* 01C4 */ lui    $at, 0xFFF0
/* 01C8 */ ori    $at, $at, 0xFFFC
/* 01CC */ addu   $t4, $a0, $at
/* 01D0 */ sltiu  $at, $t4, 0x7
/* 01D4 */ beqz   $at, .L538
/* 01D8 */ nop
/* 01DC */ lw     $at, GOT_ro($gp)
/* 01E0 */ sll    $t4, $t4, 2
/* 01E4 */ addu   $at, $at, $t4
/* 01E8 */ lw     $t4, %lo(jtbl_0)($at)
/* 01EC */ addu   $t4, $t4, $gp
/* 01F0 */ jr     $t4
/* 01F4 */ nop
.L1F8:
/* 01F8 */ lw     $t6, 0x70($sp)
/* 01FC */ lb     $t5, 0xAC($s3)
/* 0200 */ lui    $a1, 0xF
/* 0204 */ lb     $t7, 0xAC($t6)
/* 0208 */ ori    $a1, $a1, 0x3
/* 020C */ bne    $t5, $t7, .L578
/* 0210 */ nop
/* 0214 */ lb     $v1, 0x0($fp)
/* 0218 */ or     $a0, $zero, $zero
/* 021C */ blez   $v1, .L260
/* 0220 */ sll    $t2, $v1, 3
/* 0224 */ lw     $t8, GOT_bss($gp)
/* 0228 */ sll    $t0, $v1, 3
/* 022C */ or     $s2, $t6, $zero
/* 0230 */ addiu  $s0, $t8, %lo(bss_90)
/* 0234 */ addu   $v0, $t0, $s0
/* 0238 */ lw     $t1, 0x0($s0)
.L23C:
/* 023C */ lw     $t9, 0x68($sp)
/* 0240 */ bnel   $s2, $t1, .L254
/* 0244 */ addiu  $s0, $s0, 0x8
/* 0248 */ sh     $t9, 0x4($s0)
/* 024C */ or     $a0, $s6, $zero
/* 0250 */ addiu  $s0, $s0, 0x8
.L254:
/* 0254 */ sltu   $at, $s0, $v0
/* 0258 */ bnel   $at, $zero, .L23C
/* 025C */ lw     $t1, 0x0($s0)
.L260:
/* 0260 */ bnez   $a0, .L284
/* 0264 */ lw     $s2, 0x70($sp)
/* 0268 */ lw     $t3, 0x68($sp)
/* 026C */ addu   $v0, $s5, $t2
/* 0270 */ addiu  $t4, $v1, 0x1
/* 0274 */ sw     $s2, 0x0($v0)
/* 0278 */ sb     $zero, 0x6($v0)
/* 027C */ sb     $t4, 0x0($fp)
/* 0280 */ sh     $t3, 0x4($v0)
.L284:
/* 0284 */ lw     $t9, GOT_objSendMessage($gp)
/* 0288 */ or     $a0, $s2, $zero
/* 028C */ or     $a2, $s3, $zero
/* 0290 */ jalr   $t9
/* 0294 */ or     $a3, $zero, $zero
/* 0298 */ b      .L578
/* 029C */ lw     $gp, 0x3C($sp)
.L2A0:
/* 02A0 */ lb     $v1, 0x0($fp)
/* 02A4 */ or     $s1, $zero, $zero
/* 02A8 */ blez   $v1, .L578
/* 02AC */ nop
/* 02B0 */ lw     $s0, GOT_bss($gp)
/* 02B4 */ addiu  $s0, $s0, %lo(bss_90)
.L2B8:
/* 02B8 */ lw     $t5, 0x68($sp)
/* 02BC */ lh     $t7, 0x4($s0)
/* 02C0 */ or     $a1, $s7, $zero
/* 02C4 */ bnel   $t5, $t7, .L2F0
/* 02C8 */ addiu  $s1, $s1, 0x1
/* 02CC */ sb     $zero, 0x6($s0)
/* 02D0 */ lw     $t9, GOT_objSendMessage($gp)
/* 02D4 */ lw     $a0, 0x0($s0)
/* 02D8 */ or     $a2, $s3, $zero
/* 02DC */ jalr   $t9
/* 02E0 */ or     $a3, $zero, $zero
/* 02E4 */ lw     $gp, 0x3C($sp)
/* 02E8 */ lb     $v1, 0x0($fp)
/* 02EC */ addiu  $s1, $s1, 0x1
.L2F0:
/* 02F0 */ slt    $at, $s1, $v1
/* 02F4 */ bnez   $at, .L2B8
/* 02F8 */ addiu  $s0, $s0, 0x8
/* 02FC */ b      .L578
/* 0300 */ nop
.L304:
/* 0304 */ lb     $v1, 0x0($fp)
/* 0308 */ or     $s1, $zero, $zero
/* 030C */ blez   $v1, .L578
/* 0310 */ nop
/* 0314 */ lw     $s0, GOT_bss($gp)
/* 0318 */ addiu  $s0, $s0, %lo(bss_90)
.L31C:
/* 031C */ lw     $t0, 0x68($sp)
/* 0320 */ lh     $t8, 0x4($s0)
/* 0324 */ or     $a1, $s4, $zero
/* 0328 */ bnel   $t0, $t8, .L354
/* 032C */ addiu  $s1, $s1, 0x1
/* 0330 */ sb     $zero, 0x6($s0)
/* 0334 */ lw     $t9, GOT_objSendMessage($gp)
/* 0338 */ lw     $a0, 0x0($s0)
/* 033C */ or     $a2, $s3, $zero
/* 0340 */ jalr   $t9
/* 0344 */ or     $a3, $zero, $zero
/* 0348 */ lw     $gp, 0x3C($sp)
/* 034C */ lb     $v1, 0x0($fp)
/* 0350 */ addiu  $s1, $s1, 0x1
.L354:
/* 0354 */ slt    $at, $s1, $v1
/* 0358 */ bnez   $at, .L31C
/* 035C */ addiu  $s0, $s0, 0x8
/* 0360 */ b      .L578
/* 0364 */ nop
.L368:
/* 0368 */ lb     $v1, 0x0($fp)
/* 036C */ or     $a3, $s6, $zero
/* 0370 */ blez   $v1, .L3CC
/* 0374 */ nop
/* 0378 */ lw     $t6, GOT_bss($gp)
/* 037C */ sll    $t1, $v1, 3
/* 0380 */ lw     $s2, 0x70($sp)
/* 0384 */ addiu  $s0, $t6, %lo(bss_90)
/* 0388 */ addu   $v0, $t1, $s0
/* 038C */ lw     $t9, 0x0($s0)
.L390:
/* 0390 */ bnel   $s2, $t9, .L3A0
/* 0394 */ lw     $t2, 0x68($sp)
/* 0398 */ sb     $s6, 0x6($s0)
/* 039C */ lw     $t2, 0x68($sp)
.L3A0:
/* 03A0 */ lh     $t3, 0x4($s0)
/* 03A4 */ bnel   $t2, $t3, .L3C0
/* 03A8 */ addiu  $s0, $s0, 0x8
/* 03AC */ lb     $t4, 0x6($s0)
/* 03B0 */ bnel   $t4, $zero, .L3C0
/* 03B4 */ addiu  $s0, $s0, 0x8
/* 03B8 */ or     $a3, $zero, $zero
/* 03BC */ addiu  $s0, $s0, 0x8
.L3C0:
/* 03C0 */ sltu   $at, $s0, $v0
/* 03C4 */ bnel   $at, $zero, .L390
/* 03C8 */ lw     $t9, 0x0($s0)
.L3CC:
/* 03CC */ beqz   $a3, .L578
/* 03D0 */ nop
/* 03D4 */ blez   $v1, .L578
/* 03D8 */ or     $s1, $zero, $zero
/* 03DC */ lw     $s0, GOT_bss($gp)
/* 03E0 */ addiu  $s0, $s0, %lo(bss_90)
.L3E4:
/* 03E4 */ lw     $t5, 0x68($sp)
/* 03E8 */ lh     $t7, 0x4($s0)
/* 03EC */ or     $a1, $s4, $zero
/* 03F0 */ bnel   $t5, $t7, .L41C
/* 03F4 */ addiu  $s1, $s1, 0x1
/* 03F8 */ sb     $zero, 0x6($s0)
/* 03FC */ lw     $t9, GOT_objSendMessage($gp)
/* 0400 */ lw     $a0, 0x0($s0)
/* 0404 */ or     $a2, $s3, $zero
/* 0408 */ jalr   $t9
/* 040C */ or     $a3, $zero, $zero
/* 0410 */ lw     $gp, 0x3C($sp)
/* 0414 */ lb     $v1, 0x0($fp)
/* 0418 */ addiu  $s1, $s1, 0x1
.L41C:
/* 041C */ slt    $at, $s1, $v1
/* 0420 */ bnez   $at, .L3E4
/* 0424 */ addiu  $s0, $s0, 0x8
/* 0428 */ b      .L578
/* 042C */ nop
.L430:
/* 0430 */ lw     $t0, GOT_data($gp)
/* 0434 */ lw     $s2, 0x70($sp)
/* 0438 */ lw     $t0, %lo(data_C)($t0)
/* 043C */ bnel   $s2, $t0, .L454
/* 0440 */ lb     $v1, 0x0($fp)
/* 0444 */ lw     $at, GOT_data($gp)
/* 0448 */ b      .L578
/* 044C */ sw     $zero, %lo(data_C)($at)
/* 0450 */ lb     $v1, 0x0($fp)
.L454:
/* 0454 */ or     $s1, $zero, $zero
/* 0458 */ blez   $v1, .L490
/* 045C */ addiu  $t2, $v1, -0x1
/* 0460 */ lw     $t8, GOT_bss($gp)
/* 0464 */ lw     $t8, %lo(bss_90)($t8)
/* 0468 */ beql   $s2, $t8, .L494
/* 046C */ sb     $t2, 0x0($fp)
/* 0470 */ addiu  $s1, $s1, 0x1
.L474:
/* 0474 */ slt    $at, $s1, $v1
/* 0478 */ beqz   $at, .L490
/* 047C */ sll    $t1, $s1, 3
/* 0480 */ addu   $t6, $s5, $t1
/* 0484 */ lw     $t9, 0x0($t6)
/* 0488 */ bnel   $s2, $t9, .L474
/* 048C */ addiu  $s1, $s1, 0x1
.L490:
/* 0490 */ sb     $t2, 0x0($fp)
.L494:
/* 0494 */ lb     $a3, 0x0($fp)
/* 0498 */ sll    $t4, $s1, 3
/* 049C */ slt    $at, $s1, $a3
/* 04A0 */ beqz   $at, .L578
/* 04A4 */ sll    $t3, $a3, 3
/* 04A8 */ lw     $t5, GOT_bss($gp)
/* 04AC */ addu   $v0, $s5, $t3
/* 04B0 */ lw     $v1, 0x0($v0)
/* 04B4 */ addiu  $t5, $t5, %lo(bss_90)
/* 04B8 */ addu   $a2, $t4, $t5
/* 04BC */ lh     $a0, 0x4($v0)
/* 04C0 */ lb     $a1, 0x6($v0)
.L4C4:
/* 04C4 */ addiu  $v0, $v0, -0x8
/* 04C8 */ sltu   $at, $a2, $v0
/* 04CC */ sw     $v1, 0x0($v0)
/* 04D0 */ sh     $a0, 0x4($v0)
/* 04D4 */ bnez   $at, .L4C4
/* 04D8 */ sb     $a1, 0x6($v0)
/* 04DC */ b      .L578
/* 04E0 */ nop
.L4E4:
/* 04E4 */ lw     $s2, 0x70($sp)
/* 04E8 */ lw     $at, GOT_data($gp)
/* 04EC */ b      .L578
/* 04F0 */ sw     $s2, %lo(data_C)($at)
.L4F4:
/* 04F4 */ lw     $v0, GOT_bss($gp)
/* 04F8 */ lw     $a0, 0x70($sp)
/* 04FC */ lw     $t7, 0x68($sp)
/* 0500 */ addiu  $v0, $v0, %lo(bss_138)
/* 0504 */ addiu  $t0, $zero, -0x1
/* 0508 */ sw     $t0, 0x8($v0)
/* 050C */ sb     $s6, 0xC($v0)
/* 0510 */ sw     $a0, 0x0($v0)
/* 0514 */ sw     $t7, 0x4($v0)
/* 0518 */ lw     $t9, GOT_objSendMessage($gp)
/* 051C */ lui    $a1, 0xF
/* 0520 */ ori    $a1, $a1, 0x3
/* 0524 */ or     $a2, $s3, $zero
/* 0528 */ jalr   $t9
/* 052C */ or     $a3, $zero, $zero
/* 0530 */ b      .L578
/* 0534 */ lw     $gp, 0x3C($sp)
.L538:
/* 0538 */ lw     $a1, GOT_data($gp)
/* 053C */ lw     $t1, GOT_bss($gp)
/* 0540 */ lw     $s2, 0x70($sp)
/* 0544 */ addiu  $a1, $a1, %lo(data_4)
/* 0548 */ lb     $v1, 0x0($a1)
/* 054C */ addiu  $t1, $t1, %lo(bss_8)
/* 0550 */ lw     $t6, 0x68($sp)
/* 0554 */ sll    $t8, $v1, 2
/* 0558 */ subu   $t8, $t8, $v1
/* 055C */ sll    $t8, $t8, 2
/* 0560 */ addu   $v0, $t8, $t1
/* 0564 */ addiu  $t9, $v1, 0x1
/* 0568 */ sw     $a0, 0x0($v0)
/* 056C */ sb     $t9, 0x0($a1)
/* 0570 */ sw     $s2, 0x4($v0)
/* 0574 */ sw     $t6, 0x8($v0)
.L578:
/* 0578 */ lw     $t9, GOT_objPopMessage($gp)
/* 057C */ or     $a0, $s3, $zero
/* 0580 */ addiu  $a1, $sp, 0x74
/* 0584 */ addiu  $a2, $sp, 0x70
/* 0588 */ jalr   $t9
/* 058C */ addiu  $a3, $sp, 0x68
/* 0590 */ bnez   $v0, .L1C0
/* 0594 */ lw     $gp, 0x3C($sp)
.L598:
/* 0598 */ lw     $t2, GOT_bss($gp)
/* 059C */ addiu  $at, $zero, -0x1
/* 05A0 */ lw     $t2, %lo(bss_0)($t2)
/* 05A4 */ beq    $t2, $at, .L5C4
/* 05A8 */ nop
/* 05AC */ lw     $t9, GOT_text($gp)
/* 05B0 */ or     $a0, $s3, $zero
/* 05B4 */ addiu  $t9, $t9, %lo(CloudShipContro_updateGuards)
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ lw     $gp, 0x3C($sp)
.L5C4:
/* 05C4 */ lw     $t3, GOT_bss($gp)
/* 05C8 */ addiu  $at, $zero, -0x1
/* 05CC */ lw     $t3, %lo(bss_4)($t3)
/* 05D0 */ beq    $t3, $at, .L5F0
/* 05D4 */ nop
/* 05D8 */ lw     $t9, GOT_text($gp)
/* 05DC */ or     $a0, $s3, $zero
/* 05E0 */ addiu  $t9, $t9, %lo(CloudShipContro_updateSpecial)
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x3C($sp)
.L5F0:
/* 05F0 */ lw     $t4, GOT_data($gp)
/* 05F4 */ addiu  $a0, $zero, 0xB1
/* 05F8 */ addiu  $a1, $zero, 0x4
/* 05FC */ lw     $t4, %lo(data_C)($t4)
/* 0600 */ or     $a2, $s3, $zero
/* 0604 */ bnel   $t4, $zero, .L628
/* 0608 */ lw     $ra, 0x44($sp)
/* 060C */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 0610 */ lui    $a3, 0xF
/* 0614 */ ori    $a3, $a3, 0x9
/* 0618 */ jalr   $t9
/* 061C */ sw     $zero, 0x10($sp)
/* 0620 */ lw     $gp, 0x3C($sp)
/* 0624 */ lw     $ra, 0x44($sp)
.L628:
/* 0628 */ lw     $s0, 0x1C($sp)
/* 062C */ lw     $s1, 0x20($sp)
/* 0630 */ lw     $s2, 0x24($sp)
/* 0634 */ lw     $s3, 0x28($sp)
/* 0638 */ lw     $s4, 0x2C($sp)
/* 063C */ lw     $s5, 0x30($sp)
/* 0640 */ lw     $s6, 0x34($sp)
/* 0644 */ lw     $s7, 0x38($sp)
/* 0648 */ lw     $fp, 0x40($sp)
/* 064C */ jr     $ra
/* 0650 */ addiu  $sp, $sp, 0x78

# export 2
glabel CloudShipContro_update
/* 0654 */ sw     $a0, 0x0($sp)
/* 0658 */ jr     $ra
/* 065C */ nop

# export 3
glabel CloudShipContro_print
/* 0660 */ lui    $gp, 0x0
/* 0664 */ ori    $gp, $gp, 0x0
/* 0668 */ nop
/* 066C */ addiu  $sp, $sp, -0x28
/* 0670 */ sw     $ra, 0x24($sp)
/* 0674 */ sw     $gp, 0x20($sp)
/* 0678 */ lb     $t6, 0x3F($sp)
/* 067C */ lw     $t7, 0x38($sp)
/* 0680 */ lui    $at, 0x3F80
/* 0684 */ beql   $t6, $zero, .L6A8
/* 0688 */ lw     $ra, 0x24($sp)
/* 068C */ lw     $t9, GOT_objDrawModel($gp)
/* 0690 */ mtc1   $at, $f18
/* 0694 */ sw     $t7, 0x10($sp)
/* 0698 */ jalr   $t9
/* 069C */ swc1   $f18, 0x14($sp)
/* 06A0 */ lw     $gp, 0x20($sp)
/* 06A4 */ lw     $ra, 0x24($sp)
.L6A8:
/* 06A8 */ addiu  $sp, $sp, 0x28
/* 06AC */ jr     $ra
/* 06B0 */ nop

# export 4
glabel CloudShipContro_free
/* 06B4 */ lui    $gp, 0x0
/* 06B8 */ ori    $gp, $gp, 0x0
/* 06BC */ nop
/* 06C0 */ addiu  $sp, $sp, -0x20
/* 06C4 */ sw     $ra, 0x1C($sp)
/* 06C8 */ sw     $gp, 0x18($sp)
/* 06CC */ sw     $a1, 0x24($sp)
/* 06D0 */ or     $a2, $a0, $zero
/* 06D4 */ lw     $t9, GOT_objSendMessage($gp)
/* 06D8 */ lw     $a0, GOT_data($gp)
/* 06DC */ lui    $a1, 0xF
/* 06E0 */ ori    $a1, $a1, 0x8
/* 06E4 */ or     $a3, $zero, $zero
/* 06E8 */ jalr   $t9
/* 06EC */ lw     $a0, %lo(data_C)($a0)
/* 06F0 */ lw     $gp, 0x18($sp)
/* 06F4 */ lw     $ra, 0x1C($sp)
/* 06F8 */ addiu  $sp, $sp, 0x20
/* 06FC */ jr     $ra
/* 0700 */ nop

# export 5
glabel CloudShipContro_getModelFlags
/* 0704 */ sw     $a0, 0x0($sp)
/* 0708 */ or     $v0, $zero, $zero
/* 070C */ jr     $ra
/* 0710 */ nop

# export 6
glabel CloudShipContro_getStateSize
/* 0714 */ sw     $a0, 0x0($sp)
/* 0718 */ sw     $a1, 0x4($sp)
/* 071C */ or     $v0, $zero, $zero
/* 0720 */ jr     $ra
/* 0724 */ nop

# counts the guards of the table whose route can be found
glabel CloudShipContro_countGuards
/* 0728 */ lui    $gp, 0x0
/* 072C */ ori    $gp, $gp, 0x0
/* 0730 */ nop
/* 0734 */ addiu  $sp, $sp, -0x30
/* 0738 */ sw     $ra, 0x2C($sp)
/* 073C */ sw     $gp, 0x28($sp)
/* 0740 */ sw     $s4, 0x24($sp)
/* 0744 */ sw     $s3, 0x20($sp)
/* 0748 */ sw     $s2, 0x1C($sp)
/* 074C */ sw     $s1, 0x18($sp)
/* 0750 */ sw     $s0, 0x14($sp)
/* 0754 */ sw     $a0, 0x30($sp)
/* 0758 */ lw     $t6, GOT_data($gp)
/* 075C */ addiu  $s4, $zero, -0x1
/* 0760 */ lh     $t6, %lo(data_10)($t6)
/* 0764 */ bltzl  $t6, .L7D4
/* 0768 */ lw     $ra, 0x2C($sp)
/* 076C */ lw     $s0, GOT_data($gp)
/* 0770 */ lw     $s2, GOT_bss($gp)
/* 0774 */ lw     $s1, GOT_bss($gp)
/* 0778 */ lw     $s3, GOT_gDLL_curves($gp)
/* 077C */ addiu  $s0, $s0, %lo(data_10)
/* 0780 */ addiu  $s2, $s2, %lo(bss_0)
/* 0784 */ addiu  $s1, $s1, %lo(bss_158)
/* 0788 */ lw     $t7, 0x0($s3)
.L78C:
/* 078C */ lw     $a0, 0x0($s2)
/* 0790 */ or     $a1, $s4, $zero
/* 0794 */ lw     $t8, 0x0($t7)
/* 0798 */ lb     $a2, 0x3($s0)
/* 079C */ or     $a3, $zero, $zero
/* 07A0 */ lw     $t9, 0x44($t8)  # gDLL_curves[16]
/* 07A4 */ jalr   $t9
/* 07A8 */ nop
/* 07AC */ beq    $v0, $s4, .L7C0
/* 07B0 */ lw     $gp, 0x28($sp)
/* 07B4 */ lb     $t0, 0x0($s1)
/* 07B8 */ addiu  $t1, $t0, 0x1
/* 07BC */ sb     $t1, 0x0($s1)
.L7C0:
/* 07C0 */ lh     $t2, 0x8($s0)
/* 07C4 */ addiu  $s0, $s0, 0x8
/* 07C8 */ bgezl  $t2, .L78C
/* 07CC */ lw     $t7, 0x0($s3)
/* 07D0 */ lw     $ra, 0x2C($sp)
.L7D4:
/* 07D4 */ lw     $s0, 0x14($sp)
/* 07D8 */ lw     $s1, 0x18($sp)
/* 07DC */ lw     $s2, 0x1C($sp)
/* 07E0 */ lw     $s3, 0x20($sp)
/* 07E4 */ lw     $s4, 0x24($sp)
/* 07E8 */ jr     $ra
/* 07EC */ addiu  $sp, $sp, 0x30

# answers the guards' messages: hello, next route point, gone
glabel CloudShipContro_updateGuards
/* 07F0 */ lui    $gp, 0x0
/* 07F4 */ ori    $gp, $gp, 0x0
/* 07F8 */ nop
/* 07FC */ addiu  $sp, $sp, -0x48
/* 0800 */ sw     $s3, 0x20($sp)
/* 0804 */ or     $s3, $a0, $zero
/* 0808 */ sw     $ra, 0x3C($sp)
/* 080C */ sw     $fp, 0x38($sp)
/* 0810 */ sw     $gp, 0x34($sp)
/* 0814 */ sw     $s7, 0x30($sp)
/* 0818 */ sw     $s6, 0x2C($sp)
/* 081C */ sw     $s5, 0x28($sp)
/* 0820 */ sw     $s4, 0x24($sp)
/* 0824 */ sw     $s2, 0x1C($sp)
/* 0828 */ sw     $s1, 0x18($sp)
/* 082C */ sw     $s0, 0x14($sp)
/* 0830 */ lw     $v0, GOT_data($gp)
/* 0834 */ lui    $fp, 0xF
/* 0838 */ ori    $fp, $fp, 0x1
/* 083C */ lb     $v0, %lo(data_4)($v0)
/* 0840 */ sw     $zero, 0x44($sp)
/* 0844 */ lui    $s7, 0xE
/* 0848 */ blez   $v0, .L9AC
/* 084C */ addiu  $s6, $zero, 0xD
/* 0850 */ lw     $v1, GOT_bss($gp)
/* 0854 */ lui    $s4, 0xF
/* 0858 */ ori    $s4, $s4, 0x3
/* 085C */ addiu  $s5, $zero, 0xC
/* 0860 */ lb     $v1, %lo(bss_158)($v1)
.L864:
/* 0864 */ blez   $v1, .L998
/* 0868 */ or     $s2, $zero, $zero
/* 086C */ lw     $t6, 0x44($sp)
/* 0870 */ lw     $t8, GOT_bss($gp)
/* 0874 */ lw     $s0, GOT_bss($gp)
/* 0878 */ sll    $t7, $t6, 2
/* 087C */ subu   $t7, $t7, $t6
/* 0880 */ sll    $t7, $t7, 2
/* 0884 */ addiu  $t8, $t8, %lo(bss_8)
/* 0888 */ addu   $s1, $t7, $t8
/* 088C */ addiu  $s0, $s0, %lo(bss_160)
.L890:
/* 0890 */ lw     $t9, 0x4($s1)
/* 0894 */ lw     $t0, 0x0($s0)
/* 0898 */ bnel   $t9, $t0, .L984
/* 089C */ addiu  $s2, $s2, 0x1
/* 08A0 */ lw     $v0, 0x0($s1)
/* 08A4 */ beql   $v0, $s5, .L8D0
/* 08A8 */ lw     $a0, 0x8($s1)
/* 08AC */ beql   $v0, $s6, .L900
/* 08B0 */ lw     $a0, 0x8($s1)
/* 08B4 */ beq    $v0, $s7, .L974
/* 08B8 */ nop
/* 08BC */ beq    $v0, $fp, .L92C
/* 08C0 */ nop
/* 08C4 */ b      .L984
/* 08C8 */ addiu  $s2, $s2, 0x1
/* 08CC */ lw     $a0, 0x8($s1)
.L8D0:
/* 08D0 */ or     $a1, $s4, $zero
/* 08D4 */ or     $a2, $s3, $zero
/* 08D8 */ sw     $a0, 0x0($s0)
/* 08DC */ lw     $t9, GOT_objSendMessage($gp)
/* 08E0 */ or     $a3, $zero, $zero
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lw     $gp, 0x34($sp)
/* 08F0 */ lw     $v1, GOT_bss($gp)
/* 08F4 */ b      .L980
/* 08F8 */ lb     $v1, %lo(bss_158)($v1)
/* 08FC */ lw     $a0, 0x8($s1)
.L900:
/* 0900 */ or     $a1, $s4, $zero
/* 0904 */ or     $a2, $s3, $zero
/* 0908 */ sw     $a0, 0x0($s0)
/* 090C */ lw     $t9, GOT_objSendMessage($gp)
/* 0910 */ or     $a3, $zero, $zero
/* 0914 */ jalr   $t9
/* 0918 */ nop
/* 091C */ lw     $gp, 0x34($sp)
/* 0920 */ lw     $v1, GOT_bss($gp)
/* 0924 */ b      .L980
/* 0928 */ lb     $v1, %lo(bss_158)($v1)
.L92C:
/* 092C */ lw     $t9, GOT_text($gp)
/* 0930 */ or     $a0, $s0, $zero
/* 0934 */ or     $a1, $zero, $zero
/* 0938 */ addiu  $t9, $t9, %lo(CloudShipContro_chooseNextPoint)
/* 093C */ jalr   $t9
/* 0940 */ lb     $a2, 0xC($s0)
/* 0944 */ lw     $gp, 0x34($sp)
/* 0948 */ lui    $a1, 0xF
/* 094C */ ori    $a1, $a1, 0x2
/* 0950 */ lw     $t9, GOT_objSendMessage($gp)
/* 0954 */ lw     $a0, 0x0($s0)
/* 0958 */ or     $a2, $s3, $zero
/* 095C */ jalr   $t9
/* 0960 */ lw     $a3, 0x4($s0)
/* 0964 */ lw     $gp, 0x34($sp)
/* 0968 */ lw     $v1, GOT_bss($gp)
/* 096C */ b      .L980
/* 0970 */ lb     $v1, %lo(bss_158)($v1)
.L974:
/* 0974 */ lw     $v1, GOT_bss($gp)
/* 0978 */ sw     $zero, 0x0($s0)
/* 097C */ lb     $v1, %lo(bss_158)($v1)
.L980:
/* 0980 */ addiu  $s2, $s2, 0x1
.L984:
/* 0984 */ slt    $at, $s2, $v1
/* 0988 */ bnez   $at, .L890
/* 098C */ addiu  $s0, $s0, 0x10
/* 0990 */ lw     $v0, GOT_data($gp)
/* 0994 */ lb     $v0, %lo(data_4)($v0)
.L998:
/* 0998 */ lw     $t3, 0x44($sp)
/* 099C */ addiu  $t4, $t3, 0x1
/* 09A0 */ slt    $at, $t4, $v0
/* 09A4 */ bnez   $at, .L864
/* 09A8 */ sw     $t4, 0x44($sp)
.L9AC:
/* 09AC */ lw     $ra, 0x3C($sp)
/* 09B0 */ lw     $s0, 0x14($sp)
/* 09B4 */ lw     $s1, 0x18($sp)
/* 09B8 */ lw     $s2, 0x1C($sp)
/* 09BC */ lw     $s3, 0x20($sp)
/* 09C0 */ lw     $s4, 0x24($sp)
/* 09C4 */ lw     $s5, 0x28($sp)
/* 09C8 */ lw     $s6, 0x2C($sp)
/* 09CC */ lw     $s7, 0x30($sp)
/* 09D0 */ lw     $fp, 0x38($sp)
/* 09D4 */ jr     $ra
/* 09D8 */ addiu  $sp, $sp, 0x48

# marks one more walker when route tag 2 exists
glabel CloudShipContro_startSpecial
/* 09DC */ lui    $gp, 0x0
/* 09E0 */ ori    $gp, $gp, 0x0
/* 09E4 */ nop
/* 09E8 */ addiu  $sp, $sp, -0x20
/* 09EC */ sw     $ra, 0x1C($sp)
/* 09F0 */ sw     $gp, 0x18($sp)
/* 09F4 */ sw     $a0, 0x20($sp)
/* 09F8 */ lw     $t6, GOT_gDLL_curves($gp)
/* 09FC */ lw     $a0, GOT_bss($gp)
/* 0A00 */ lw     $t6, 0x0($t6)
/* 0A04 */ lw     $a0, %lo(bss_4)($a0)
/* 0A08 */ lw     $t7, 0x0($t6)
/* 0A0C */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ beqz   $v0, .LA2C
/* 0A1C */ lw     $gp, 0x18($sp)
/* 0A20 */ lw     $at, GOT_bss($gp)
/* 0A24 */ addiu  $t8, $zero, 0x1
/* 0A28 */ sb     $t8, %lo(bss_130)($at)
.LA2C:
/* 0A2C */ lw     $ra, 0x1C($sp)
/* 0A30 */ addiu  $sp, $sp, 0x20
/* 0A34 */ jr     $ra
/* 0A38 */ nop

# same as for the guards for route tag 2; reports the end of the route to another object
glabel CloudShipContro_updateSpecial
/* 0A3C */ lui    $gp, 0x0
/* 0A40 */ ori    $gp, $gp, 0x0
/* 0A44 */ nop
/* 0A48 */ addiu  $sp, $sp, -0x88
/* 0A4C */ sw     $s2, 0x2C($sp)
/* 0A50 */ or     $s2, $a0, $zero
/* 0A54 */ sw     $ra, 0x4C($sp)
/* 0A58 */ sw     $fp, 0x48($sp)
/* 0A5C */ sw     $gp, 0x44($sp)
/* 0A60 */ sw     $s7, 0x40($sp)
/* 0A64 */ sw     $s6, 0x3C($sp)
/* 0A68 */ sw     $s5, 0x38($sp)
/* 0A6C */ sw     $s4, 0x34($sp)
/* 0A70 */ sw     $s3, 0x30($sp)
/* 0A74 */ sw     $s1, 0x28($sp)
/* 0A78 */ sw     $s0, 0x24($sp)
/* 0A7C */ lw     $v0, GOT_data($gp)
/* 0A80 */ lui    $s7, 0xF
/* 0A84 */ ori    $s7, $s7, 0x3
/* 0A88 */ lb     $v0, %lo(data_4)($v0)
/* 0A8C */ sw     $zero, 0x84($sp)
/* 0A90 */ addiu  $fp, $zero, 0xC
/* 0A94 */ blez   $v0, .LD34
/* 0A98 */ lui    $s6, 0xF
/* 0A9C */ lw     $a0, GOT_bss($gp)
/* 0AA0 */ ori    $s6, $s6, 0x2
/* 0AA4 */ lw     $s5, GOT_gDLL_curves($gp)
/* 0AA8 */ lb     $a0, %lo(bss_130)($a0)
.LAAC:
/* 0AAC */ blez   $a0, .LD20
/* 0AB0 */ or     $s4, $zero, $zero
/* 0AB4 */ lw     $t6, 0x84($sp)
/* 0AB8 */ lw     $t8, GOT_bss($gp)
/* 0ABC */ lw     $s0, GOT_bss($gp)
/* 0AC0 */ sll    $t7, $t6, 2
/* 0AC4 */ subu   $t7, $t7, $t6
/* 0AC8 */ sll    $t7, $t7, 2
/* 0ACC */ addiu  $t8, $t8, %lo(bss_8)
/* 0AD0 */ addu   $s3, $t7, $t8
/* 0AD4 */ addiu  $s0, $s0, %lo(bss_138)
.LAD8:
/* 0AD8 */ lw     $v1, 0x4($s3)
/* 0ADC */ lw     $t9, 0x0($s0)
/* 0AE0 */ bnel   $v1, $t9, .LD0C
/* 0AE4 */ addiu  $s4, $s4, 0x1
/* 0AE8 */ lw     $v0, 0x0($s3)
/* 0AEC */ or     $s1, $v1, $zero
/* 0AF0 */ addiu  $at, $zero, 0xD
/* 0AF4 */ beql   $v0, $fp, .LB24
/* 0AF8 */ lw     $a0, 0x8($s3)
/* 0AFC */ beq    $v0, $at, .LB50
/* 0B00 */ lui    $at, 0xE
/* 0B04 */ beq    $v0, $at, .LCDC
/* 0B08 */ lui    $at, 0xF
/* 0B0C */ ori    $at, $at, 0x1
/* 0B10 */ beql   $v0, $at, .LB84
/* 0B14 */ lw     $t2, 0x0($s5)
/* 0B18 */ b      .LD0C
/* 0B1C */ addiu  $s4, $s4, 0x1
/* 0B20 */ lw     $a0, 0x8($s3)
.LB24:
/* 0B24 */ or     $a1, $s7, $zero
/* 0B28 */ or     $a2, $s2, $zero
/* 0B2C */ sw     $a0, 0x0($s0)
/* 0B30 */ lw     $t9, GOT_objSendMessage($gp)
/* 0B34 */ or     $a3, $zero, $zero
/* 0B38 */ jalr   $t9
/* 0B3C */ nop
/* 0B40 */ lw     $gp, 0x44($sp)
/* 0B44 */ lw     $a0, GOT_bss($gp)
/* 0B48 */ b      .LD08
/* 0B4C */ lb     $a0, %lo(bss_130)($a0)
.LB50:
/* 0B50 */ lw     $a0, 0x8($s3)
/* 0B54 */ or     $a1, $s7, $zero
/* 0B58 */ or     $a2, $s2, $zero
/* 0B5C */ sw     $a0, 0x0($s0)
/* 0B60 */ lw     $t9, GOT_objSendMessage($gp)
/* 0B64 */ or     $a3, $zero, $zero
/* 0B68 */ jalr   $t9
/* 0B6C */ nop
/* 0B70 */ lw     $gp, 0x44($sp)
/* 0B74 */ lw     $a0, GOT_bss($gp)
/* 0B78 */ b      .LD08
/* 0B7C */ lb     $a0, %lo(bss_130)($a0)
/* 0B80 */ lw     $t2, 0x0($s5)
.LB84:
/* 0B84 */ lw     $a0, 0x4($s0)
/* 0B88 */ lw     $t3, 0x0($t2)
/* 0B8C */ lw     $t9, 0x1C($t3)  # gDLL_curves[6]
/* 0B90 */ jalr   $t9
/* 0B94 */ nop
/* 0B98 */ beqz   $v0, .LC94
/* 0B9C */ lw     $gp, 0x44($sp)
/* 0BA0 */ lb     $t4, 0x19($v0)
/* 0BA4 */ addiu  $at, $zero, 0x16
/* 0BA8 */ bne    $t4, $at, .LC94
/* 0BAC */ nop
/* 0BB0 */ lw     $t5, 0x8($s0)
/* 0BB4 */ addiu  $at, $zero, -0x1
/* 0BB8 */ beq    $t5, $at, .LC94
/* 0BBC */ nop
/* 0BC0 */ lw     $t6, 0x4($s0)
/* 0BC4 */ addiu  $a3, $sp, 0x70
/* 0BC8 */ addiu  $t7, $sp, 0x6C
/* 0BCC */ sw     $t6, 0x8($s0)
/* 0BD0 */ lw     $v0, 0x30($s2)
/* 0BD4 */ addiu  $t8, $sp, 0x68
/* 0BD8 */ beql   $v0, $zero, .LC0C
/* 0BDC */ lwc1   $f4, 0xC($s1)
/* 0BE0 */ lw     $t9, GOT_carrierToWorld($gp)
/* 0BE4 */ lwc1   $f12, 0xC($s1)
/* 0BE8 */ lwc1   $f14, 0x10($s1)
/* 0BEC */ lw     $a2, 0x14($s1)
/* 0BF0 */ sw     $v0, 0x18($sp)
/* 0BF4 */ sw     $t8, 0x14($sp)
/* 0BF8 */ jalr   $t9
/* 0BFC */ sw     $t7, 0x10($sp)
/* 0C00 */ b      .LC20
/* 0C04 */ lw     $gp, 0x44($sp)
/* 0C08 */ lwc1   $f4, 0xC($s1)
.LC0C:
/* 0C0C */ swc1   $f4, 0x70($sp)
/* 0C10 */ lwc1   $f6, 0x10($s1)
/* 0C14 */ swc1   $f6, 0x6C($sp)
/* 0C18 */ lwc1   $f8, 0x14($s1)
/* 0C1C */ swc1   $f8, 0x68($sp)
.LC20:
/* 0C20 */ lw     $t0, 0x0($s5)
/* 0C24 */ lwc1   $f12, 0x70($sp)
/* 0C28 */ lwc1   $f14, 0x6C($sp)
/* 0C2C */ lw     $t1, 0x0($t0)
/* 0C30 */ lw     $a2, 0x68($sp)
/* 0C34 */ lb     $a3, 0xAC($s2)
/* 0C38 */ lw     $t9, 0x48($t1)  # gDLL_curves[17]
/* 0C3C */ jalr   $t9
/* 0C40 */ nop
/* 0C44 */ lw     $gp, 0x44($sp)
/* 0C48 */ sw     $v0, 0x4($s0)
/* 0C4C */ lw     $a0, 0x0($s0)
/* 0C50 */ lw     $t9, GOT_objSendMessage($gp)
/* 0C54 */ or     $a1, $s6, $zero
/* 0C58 */ or     $a2, $s2, $zero
/* 0C5C */ jalr   $t9
/* 0C60 */ or     $a3, $v0, $zero
/* 0C64 */ lw     $gp, 0x44($sp)
/* 0C68 */ lui    $a1, 0xF
/* 0C6C */ ori    $a1, $a1, 0xA
/* 0C70 */ lw     $t9, GOT_objSendMessage($gp)
/* 0C74 */ lw     $a0, GOT_data($gp)
/* 0C78 */ lw     $a2, 0x0($s0)
/* 0C7C */ lw     $a3, 0x4($s0)
/* 0C80 */ jalr   $t9
/* 0C84 */ lw     $a0, %lo(data_C)($a0)
/* 0C88 */ lw     $gp, 0x44($sp)
/* 0C8C */ b      .LCD0
/* 0C90 */ sw     $zero, 0x0($s0)
.LC94:
/* 0C94 */ lw     $t9, GOT_text($gp)
/* 0C98 */ or     $a0, $s0, $zero
/* 0C9C */ or     $a1, $zero, $zero
/* 0CA0 */ addiu  $t9, $t9, %lo(CloudShipContro_chooseNextPoint)
/* 0CA4 */ jalr   $t9
/* 0CA8 */ lb     $a2, 0xC($s0)
/* 0CAC */ lw     $gp, 0x44($sp)
/* 0CB0 */ lw     $a0, 0x0($s0)
/* 0CB4 */ or     $a1, $s6, $zero
/* 0CB8 */ lw     $t9, GOT_objSendMessage($gp)
/* 0CBC */ or     $a2, $s2, $zero
/* 0CC0 */ lw     $a3, 0x4($s0)
/* 0CC4 */ jalr   $t9
/* 0CC8 */ nop
/* 0CCC */ lw     $gp, 0x44($sp)
.LCD0:
/* 0CD0 */ lw     $a0, GOT_bss($gp)
/* 0CD4 */ b      .LD08
/* 0CD8 */ lb     $a0, %lo(bss_130)($a0)
.LCDC:
/* 0CDC */ lw     $t2, 0x0($s5)
/* 0CE0 */ sw     $zero, 0x0($s0)
/* 0CE4 */ lw     $a0, GOT_bss($gp)
/* 0CE8 */ lw     $t3, 0x0($t2)
/* 0CEC */ lw     $a0, %lo(bss_4)($a0)
/* 0CF0 */ lw     $t9, 0x1C($t3)  # gDLL_curves[6]
/* 0CF4 */ jalr   $t9
/* 0CF8 */ nop
/* 0CFC */ lw     $gp, 0x44($sp)
/* 0D00 */ lw     $a0, GOT_bss($gp)
/* 0D04 */ lb     $a0, %lo(bss_130)($a0)
.LD08:
/* 0D08 */ addiu  $s4, $s4, 0x1
.LD0C:
/* 0D0C */ slt    $at, $s4, $a0
/* 0D10 */ bnez   $at, .LAD8
/* 0D14 */ addiu  $s0, $s0, 0x10
/* 0D18 */ lw     $v0, GOT_data($gp)
/* 0D1C */ lb     $v0, %lo(data_4)($v0)
.LD20:
/* 0D20 */ lw     $t4, 0x84($sp)
/* 0D24 */ addiu  $t5, $t4, 0x1
/* 0D28 */ slt    $at, $t5, $v0
/* 0D2C */ bnez   $at, .LAAC
/* 0D30 */ sw     $t5, 0x84($sp)
.LD34:
/* 0D34 */ lw     $ra, 0x4C($sp)
/* 0D38 */ lw     $s0, 0x24($sp)
/* 0D3C */ lw     $s1, 0x28($sp)
/* 0D40 */ lw     $s2, 0x2C($sp)
/* 0D44 */ lw     $s3, 0x30($sp)
/* 0D48 */ lw     $s4, 0x34($sp)
/* 0D4C */ lw     $s5, 0x38($sp)
/* 0D50 */ lw     $s6, 0x3C($sp)
/* 0D54 */ lw     $s7, 0x40($sp)
/* 0D58 */ lw     $fp, 0x48($sp)
/* 0D5C */ jr     $ra
/* 0D60 */ addiu  $sp, $sp, 0x88

# next route point: along the tag, or one of the ways of a kind but not back
glabel CloudShipContro_chooseNextPoint
/* 0D64 */ lui    $gp, 0x0
/* 0D68 */ ori    $gp, $gp, 0x0
/* 0D6C */ nop
/* 0D70 */ addiu  $sp, $sp, -0x60
/* 0D74 */ sw     $s0, 0x18($sp)
/* 0D78 */ sll    $s0, $a2, 24
/* 0D7C */ sra    $t6, $s0, 24
/* 0D80 */ sw     $s1, 0x1C($sp)
/* 0D84 */ or     $s1, $a0, $zero
/* 0D88 */ or     $s0, $t6, $zero
/* 0D8C */ sw     $ra, 0x24($sp)
/* 0D90 */ sw     $gp, 0x20($sp)
/* 0D94 */ sw     $a1, 0x64($sp)
/* 0D98 */ sw     $a2, 0x68($sp)
/* 0D9C */ lw     $t7, GOT_gDLL_curves($gp)
/* 0DA0 */ lw     $a0, 0x4($s1)
/* 0DA4 */ lw     $t7, 0x0($t7)
/* 0DA8 */ lw     $t8, 0x0($t7)
/* 0DAC */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 0DB0 */ jalr   $t9
/* 0DB4 */ nop
/* 0DB8 */ lw     $gp, 0x20($sp)
/* 0DBC */ beqz   $v0, .LFCC
/* 0DC0 */ or     $t0, $v0, $zero
/* 0DC4 */ lbu    $t1, 0x31($v0)
/* 0DC8 */ or     $a2, $zero, $zero
/* 0DCC */ or     $a3, $zero, $zero
/* 0DD0 */ beq    $s0, $t1, .LDF0
/* 0DD4 */ or     $a1, $t0, $zero
/* 0DD8 */ lbu    $t2, 0x32($v0)
/* 0DDC */ beq    $s0, $t2, .LDF0
/* 0DE0 */ nop
/* 0DE4 */ lbu    $t3, 0x33($v0)
/* 0DE8 */ bne    $s0, $t3, .LF68
/* 0DEC */ nop
.LDF0:
/* 0DF0 */ lw     $a0, 0x1C($a1)
/* 0DF4 */ bltzl  $a0, .LE6C
/* 0DF8 */ addiu  $a3, $a3, 0x4
/* 0DFC */ lw     $t4, GOT_gDLL_curves($gp)
/* 0E00 */ sw     $a1, 0x30($sp)
/* 0E04 */ sw     $a2, 0x58($sp)
/* 0E08 */ lw     $t4, 0x0($t4)
/* 0E0C */ sw     $a3, 0x34($sp)
/* 0E10 */ lw     $t5, 0x0($t4)
/* 0E14 */ lw     $t9, 0x1C($t5)  # gDLL_curves[6]
/* 0E18 */ jalr   $t9
/* 0E1C */ nop
/* 0E20 */ lbu    $t6, 0x31($v0)
/* 0E24 */ lw     $gp, 0x20($sp)
/* 0E28 */ lw     $a1, 0x30($sp)
/* 0E2C */ lw     $a2, 0x58($sp)
/* 0E30 */ beq    $s0, $t6, .LE50
/* 0E34 */ lw     $a3, 0x34($sp)
/* 0E38 */ lbu    $t7, 0x32($v0)
/* 0E3C */ beql   $s0, $t7, .LE54
/* 0E40 */ lw     $t1, 0x1C($a1)
/* 0E44 */ lbu    $t8, 0x33($v0)
/* 0E48 */ bnel   $s0, $t8, .LE6C
/* 0E4C */ addiu  $a3, $a3, 0x4
.LE50:
/* 0E50 */ lw     $t1, 0x1C($a1)
.LE54:
/* 0E54 */ sll    $t2, $a2, 2
/* 0E58 */ addiu  $t3, $sp, 0x44
/* 0E5C */ addu   $t4, $t2, $t3
/* 0E60 */ addiu  $a2, $a2, 0x1
/* 0E64 */ sw     $t1, 0x0($t4)
/* 0E68 */ addiu  $a3, $a3, 0x4
.LE6C:
/* 0E6C */ slti   $at, $a3, 0x14
/* 0E70 */ bnez   $at, .LDF0
/* 0E74 */ addiu  $a1, $a1, 0x4
/* 0E78 */ bnez   $a2, .LE8C
/* 0E7C */ addiu  $v0, $zero, 0x1
/* 0E80 */ addiu  $v1, $zero, -0x1
/* 0E84 */ b      .LFCC
/* 0E88 */ sw     $v1, 0x4($s1)
.LE8C:
/* 0E8C */ bne    $a2, $v0, .LED4
/* 0E90 */ slti   $at, $a2, 0x2
/* 0E94 */ lw     $t5, 0x64($sp)
/* 0E98 */ lw     $t6, 0x44($sp)
/* 0E9C */ bnel   $t5, $v0, .LEC4
/* 0EA0 */ lw     $t7, 0x4($s1)
/* 0EA4 */ lw     $t9, 0x8($s1)
/* 0EA8 */ addiu  $v1, $zero, -0x1
/* 0EAC */ bnel   $t9, $t6, .LEC4
/* 0EB0 */ lw     $t7, 0x4($s1)
/* 0EB4 */ sw     $v1, 0x4($s1)
/* 0EB8 */ b      .LFCC
/* 0EBC */ sw     $v1, 0x8($s1)
/* 0EC0 */ lw     $t7, 0x4($s1)
.LEC4:
/* 0EC4 */ sw     $t7, 0x8($s1)
/* 0EC8 */ lw     $t8, 0x44($sp)
/* 0ECC */ b      .LFCC
/* 0ED0 */ sw     $t8, 0x4($s1)
.LED4:
/* 0ED4 */ bnel   $at, $zero, .LFD0
/* 0ED8 */ lw     $ra, 0x24($sp)
/* 0EDC */ blez   $a2, .LF30
/* 0EE0 */ or     $v1, $zero, $zero
/* 0EE4 */ addiu  $v0, $sp, 0x44
.LEE8:
/* 0EE8 */ lw     $t2, 0x8($s1)
/* 0EEC */ lw     $t3, 0x0($v0)
/* 0EF0 */ addiu  $a0, $a2, -0x1
/* 0EF4 */ slt    $at, $v1, $a0
/* 0EF8 */ bnel   $t2, $t3, .LF24
/* 0EFC */ addiu  $v1, $v1, 0x1
/* 0F00 */ beqz   $at, .LF20
/* 0F04 */ or     $a2, $a0, $zero
.LF08:
/* 0F08 */ lw     $t1, 0x4($v0)
/* 0F0C */ addiu  $v1, $v1, 0x1
/* 0F10 */ slt    $at, $v1, $a0
/* 0F14 */ addiu  $v0, $v0, 0x4
/* 0F18 */ bnez   $at, .LF08
/* 0F1C */ sw     $t1, -0x4($v0)
.LF20:
/* 0F20 */ addiu  $v1, $v1, 0x1
.LF24:
/* 0F24 */ slt    $at, $v1, $a2
/* 0F28 */ bnez   $at, .LEE8
/* 0F2C */ addiu  $v0, $v0, 0x4
.LF30:
/* 0F30 */ lw     $t4, 0x4($s1)
/* 0F34 */ or     $a0, $zero, $zero
/* 0F38 */ addiu  $a1, $a2, -0x1
/* 0F3C */ sw     $t4, 0x8($s1)
/* 0F40 */ lw     $t9, GOT_mathRnd($gp)
/* 0F44 */ jalr   $t9
/* 0F48 */ nop
/* 0F4C */ sll    $t5, $v0, 2
/* 0F50 */ addiu  $t9, $sp, 0x44
/* 0F54 */ addu   $t6, $t5, $t9
/* 0F58 */ lw     $t7, 0x0($t6)
/* 0F5C */ lw     $gp, 0x20($sp)
/* 0F60 */ b      .LFCC
/* 0F64 */ sw     $t7, 0x4($s1)
.LF68:
/* 0F68 */ lw     $t8, GOT_gDLL_curves($gp)
/* 0F6C */ lw     $a0, 0x4($s1)
/* 0F70 */ lb     $a2, 0xC($s1)
/* 0F74 */ lw     $t8, 0x0($t8)
/* 0F78 */ sw     $t0, 0x3C($sp)
/* 0F7C */ addiu  $a1, $zero, -0x1
/* 0F80 */ lw     $t2, 0x0($t8)
/* 0F84 */ addiu  $a3, $sp, 0x40
/* 0F88 */ lw     $t9, 0x44($t2)  # gDLL_curves[16]
/* 0F8C */ jalr   $t9
/* 0F90 */ nop
/* 0F94 */ addiu  $v1, $zero, -0x1
/* 0F98 */ lw     $gp, 0x20($sp)
/* 0F9C */ beq    $v0, $v1, .LFCC
/* 0FA0 */ lw     $t0, 0x3C($sp)
/* 0FA4 */ lw     $t3, 0x40($sp)
/* 0FA8 */ beql   $t3, $v1, .LFD0
/* 0FAC */ lw     $ra, 0x24($sp)
/* 0FB0 */ lw     $t1, 0x4($s1)
/* 0FB4 */ sw     $t1, 0x8($s1)
/* 0FB8 */ lw     $t4, 0x40($sp)
/* 0FBC */ sll    $t5, $t4, 2
/* 0FC0 */ addu   $t6, $t0, $t5
/* 0FC4 */ lw     $t7, 0x1C($t6)
/* 0FC8 */ sw     $t7, 0x4($s1)
.LFCC:
/* 0FCC */ lw     $ra, 0x24($sp)
.LFD0:
/* 0FD0 */ lw     $s0, 0x18($sp)
/* 0FD4 */ lw     $s1, 0x1C($sp)
/* 0FD8 */ jr     $ra
/* 0FDC */ addiu  $sp, $sp, 0x60

dll_rodata
jtbl_0:
    .gpword .L1F8
    .gpword .L368
    .gpword .L304
    .gpword .L2A0
    .gpword .L430
    .gpword .L4E4
    .gpword .L4F4
    .word 0x00000000

dll_data
data_0:
    .word 0x01000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
data_C:
    .word 0x00000000
data_10:
    .word 0x00110001
    .word 0x3F800000  # 1f
    .word 0x00110002
    .word 0x3F800000  # 1f
    .word 0xFFFF0000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x88
bss_90: .space 0xA0
bss_130: .space 0x8
bss_138: .space 0x20
bss_158: .space 0x8
bss_160: .space 0x20
