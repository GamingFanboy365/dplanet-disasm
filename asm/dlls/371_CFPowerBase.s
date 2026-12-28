# DLL 371 (id 0x80A2): CFPowerBase (objects: CFPowerBase)
# text 0x580, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFPowerBase_ctor
dll_dtor   CFPowerBase_dtor
dll_export CFPowerBase_setup  # 0
dll_export CFPowerBase_control  # 1
dll_export CFPowerBase_update  # 2
dll_export CFPowerBase_print  # 3
dll_export CFPowerBase_free  # 4
dll_export CFPowerBase_getModelFlags  # 5
dll_export CFPowerBase_getStateSize  # 6
dll_header_end

dll_got
got_import objSetModelNo, 0x10
got_import objAllocMessages, 0x14
got_import bitTableGet, 0x18
got_import gDLL_animseq, 0x1C
got_import gDLL_hud, 0x20
got_import bitTableSet, 0x24
got_import objDrawModel, 0x28
got_import objPopMessage, 0x2C
got_import objSendMessage, 0x30
dll_gp_relocs
    .word CFPowerBase_setup
    .word CFPowerBase_control
    .word CFPowerBase_print
    .word CFPowerBase_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CFPowerBase_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFPowerBase_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFPowerBase_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x18($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s1, 0x1C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lb     $t6, 0x18($a1)
/* 0044 */ lw     $s1, 0xB8($s0)
/* 0048 */ addiu  $at, $zero, 0x54
/* 004C */ sll    $t7, $t6, 8
/* 0050 */ sh     $t7, 0x0($s0)
/* 0054 */ lh     $t8, 0x1E($a1)
/* 0058 */ sh     $t8, 0x0($s1)
/* 005C */ lh     $v0, 0x0($s1)
/* 0060 */ beq    $v0, $at, .L84
/* 0064 */ addiu  $at, $zero, 0x55
/* 0068 */ beq    $v0, $at, .L8C
/* 006C */ addiu  $t9, $zero, 0x1
/* 0070 */ addiu  $at, $zero, 0x56
/* 0074 */ beq    $v0, $at, .LAC
/* 0078 */ addiu  $t0, $zero, 0x2
/* 007C */ b      .LC8
/* 0080 */ nop
.L84:
/* 0084 */ b      .LC8
/* 0088 */ sb     $zero, 0x6($s1)
.L8C:
/* 008C */ sb     $t9, 0x6($s1)
/* 0090 */ lw     $t9, GOT_objSetModelNo($gp)
/* 0094 */ or     $a0, $s0, $zero
/* 0098 */ addiu  $a1, $zero, 0x2
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ b      .LC8
/* 00A8 */ lw     $gp, 0x20($sp)
.LAC:
/* 00AC */ sb     $t0, 0x6($s1)
/* 00B0 */ lw     $t9, GOT_objSetModelNo($gp)
/* 00B4 */ or     $a0, $s0, $zero
/* 00B8 */ addiu  $a1, $zero, 0x1
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $gp, 0x20($sp)
.LC8:
/* 00C8 */ lw     $t1, GOT_text($gp)
/* 00CC */ or     $a0, $s0, $zero
/* 00D0 */ addiu  $a1, $zero, 0x2
/* 00D4 */ addiu  $t1, $t1, %lo(CFPowerBase_seqCallback)
/* 00D8 */ sw     $t1, 0xBC($s0)
/* 00DC */ lw     $t9, GOT_objAllocMessages($gp)
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ lh     $a0, 0x4($s1)
/* 00F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ beqz   $v0, .L114
/* 0100 */ lw     $gp, 0x20($sp)
/* 0104 */ lbu    $t2, 0xAF($s0)
/* 0108 */ andi   $t3, $t2, 0xFFEF
/* 010C */ b      .L120
/* 0110 */ sb     $t3, 0xAF($s0)
.L114:
/* 0114 */ lbu    $t4, 0xAF($s0)
/* 0118 */ ori    $t5, $t4, 0x10
/* 011C */ sb     $t5, 0xAF($s0)
.L120:
/* 0120 */ lw     $ra, 0x24($sp)
/* 0124 */ lw     $s0, 0x18($sp)
/* 0128 */ lw     $s1, 0x1C($sp)
/* 012C */ jr     $ra
/* 0130 */ addiu  $sp, $sp, 0x28

# export 1
glabel CFPowerBase_control
/* 0134 */ lui    $gp, 0x0
/* 0138 */ ori    $gp, $gp, 0x0
/* 013C */ nop
/* 0140 */ addiu  $sp, $sp, -0x28
/* 0144 */ sw     $s1, 0x1C($sp)
/* 0148 */ or     $s1, $a0, $zero
/* 014C */ sw     $ra, 0x24($sp)
/* 0150 */ sw     $gp, 0x20($sp)
/* 0154 */ sw     $s0, 0x18($sp)
/* 0158 */ lw     $s0, 0xB8($s1)
/* 015C */ addiu  $at, $zero, 0x54
/* 0160 */ addiu  $t6, $zero, 0x51
/* 0164 */ lh     $v0, 0x0($s0)
/* 0168 */ beq    $v0, $at, .L18C
/* 016C */ addiu  $at, $zero, 0x55
/* 0170 */ beq    $v0, $at, .L194
/* 0174 */ addiu  $t7, $zero, 0x52
/* 0178 */ addiu  $at, $zero, 0x56
/* 017C */ beq    $v0, $at, .L19C
/* 0180 */ addiu  $t8, $zero, 0x53
/* 0184 */ b      .L1A0
/* 0188 */ nop
.L18C:
/* 018C */ b      .L1A0
/* 0190 */ sh     $t6, 0x4($s0)
.L194:
/* 0194 */ b      .L1A0
/* 0198 */ sh     $t7, 0x4($s0)
.L19C:
/* 019C */ sh     $t8, 0x4($s0)
.L1A0:
/* 01A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01A4 */ lh     $a0, 0x4($s0)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ beqz   $v0, .L1C8
/* 01B4 */ lw     $gp, 0x20($sp)
/* 01B8 */ lbu    $t9, 0xAF($s1)
/* 01BC */ andi   $t0, $t9, 0xFFEF
/* 01C0 */ b      .L1D4
/* 01C4 */ sb     $t0, 0xAF($s1)
.L1C8:
/* 01C8 */ lbu    $t1, 0xAF($s1)
/* 01CC */ ori    $t2, $t1, 0x10
/* 01D0 */ sb     $t2, 0xAF($s1)
.L1D4:
/* 01D4 */ lh     $t3, 0x2($s0)
/* 01D8 */ bnel   $t3, $zero, .L25C
/* 01DC */ lbu    $t2, 0xAF($s1)
/* 01E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01E4 */ lh     $a0, 0x0($s0)
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ beqz   $v0, .L258
/* 01F4 */ lw     $gp, 0x20($sp)
/* 01F8 */ lbu    $t4, 0xAF($s1)
/* 01FC */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0200 */ addiu  $t6, $zero, 0x1
/* 0204 */ ori    $t5, $t4, 0x8
/* 0208 */ sb     $t5, 0xAF($s1)
/* 020C */ sh     $t6, 0x2($s0)
/* 0210 */ lw     $t7, 0x0($t7)
/* 0214 */ or     $a0, $s1, $zero
/* 0218 */ addiu  $a1, $zero, 0x1DE
/* 021C */ lw     $t8, 0x0($t7)
/* 0220 */ lw     $t9, 0x54($t8)  # gDLL_animseq[20]
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x20($sp)
/* 0230 */ lb     $a0, 0x6($s0)
/* 0234 */ or     $a1, $s1, $zero
/* 0238 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 023C */ addiu  $a2, $zero, 0x3
/* 0240 */ lw     $t0, 0x0($t0)
/* 0244 */ lw     $t1, 0x0($t0)
/* 0248 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lw     $gp, 0x20($sp)
.L258:
/* 0258 */ lbu    $t2, 0xAF($s1)
.L25C:
/* 025C */ andi   $t3, $t2, 0x1
/* 0260 */ beql   $t3, $zero, .L2DC
/* 0264 */ lw     $ra, 0x24($sp)
/* 0268 */ lw     $t4, GOT_gDLL_hud($gp)
/* 026C */ lh     $a0, 0x4($s0)
/* 0270 */ lw     $t4, 0x0($t4)
/* 0274 */ lw     $t5, 0x0($t4)
/* 0278 */ lw     $t9, 0x20($t5)  # gDLL_hud[7]
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ beqz   $v0, .L2D8
/* 0288 */ lw     $gp, 0x20($sp)
/* 028C */ lbu    $t6, 0xAF($s1)
/* 0290 */ or     $a1, $zero, $zero
/* 0294 */ ori    $t7, $t6, 0x8
/* 0298 */ sb     $t7, 0xAF($s1)
/* 029C */ lw     $t9, GOT_bitTableSet($gp)
/* 02A0 */ lh     $a0, 0x4($s0)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x20($sp)
/* 02B0 */ lb     $a0, 0x6($s0)
/* 02B4 */ or     $a1, $s1, $zero
/* 02B8 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 02BC */ addiu  $a2, $zero, -0x1
/* 02C0 */ lw     $t8, 0x0($t8)
/* 02C4 */ lw     $t0, 0x0($t8)
/* 02C8 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x20($sp)
.L2D8:
/* 02D8 */ lw     $ra, 0x24($sp)
.L2DC:
/* 02DC */ lw     $s0, 0x18($sp)
/* 02E0 */ lw     $s1, 0x1C($sp)
/* 02E4 */ jr     $ra
/* 02E8 */ addiu  $sp, $sp, 0x28

# export 2
glabel CFPowerBase_update
/* 02EC */ sw     $a0, 0x0($sp)
/* 02F0 */ jr     $ra
/* 02F4 */ nop

# export 3
glabel CFPowerBase_print
/* 02F8 */ lui    $gp, 0x0
/* 02FC */ ori    $gp, $gp, 0x0
/* 0300 */ nop
/* 0304 */ addiu  $sp, $sp, -0x28
/* 0308 */ sw     $ra, 0x24($sp)
/* 030C */ sw     $gp, 0x20($sp)
/* 0310 */ lb     $t6, 0x3F($sp)
/* 0314 */ lw     $t7, 0x38($sp)
/* 0318 */ lui    $at, 0x3F80
/* 031C */ beql   $t6, $zero, .L340
/* 0320 */ lw     $ra, 0x24($sp)
/* 0324 */ lw     $t9, GOT_objDrawModel($gp)
/* 0328 */ mtc1   $at, $f18
/* 032C */ sw     $t7, 0x10($sp)
/* 0330 */ jalr   $t9
/* 0334 */ swc1   $f18, 0x14($sp)
/* 0338 */ lw     $gp, 0x20($sp)
/* 033C */ lw     $ra, 0x24($sp)
.L340:
/* 0340 */ addiu  $sp, $sp, 0x28
/* 0344 */ jr     $ra
/* 0348 */ nop

# export 4
glabel CFPowerBase_free
/* 034C */ sw     $a0, 0x0($sp)
/* 0350 */ sw     $a1, 0x4($sp)
/* 0354 */ jr     $ra
/* 0358 */ nop

# export 5
glabel CFPowerBase_getModelFlags
/* 035C */ sw     $a0, 0x0($sp)
/* 0360 */ addiu  $v0, $zero, 0x1
/* 0364 */ jr     $ra
/* 0368 */ nop

# export 6
glabel CFPowerBase_getStateSize
/* 036C */ sw     $a0, 0x0($sp)
/* 0370 */ sw     $a1, 0x4($sp)
/* 0374 */ addiu  $v0, $zero, 0x8
/* 0378 */ jr     $ra
/* 037C */ nop

# answers the main crystal's question for its number once its sequence is far enough
glabel CFPowerBase_seqCallback
/* 0380 */ lui    $gp, 0x0
/* 0384 */ ori    $gp, $gp, 0x0
/* 0388 */ nop
/* 038C */ addiu  $sp, $sp, -0x58
/* 0390 */ sw     $s2, 0x1C($sp)
/* 0394 */ sw     $s1, 0x18($sp)
/* 0398 */ or     $s1, $a0, $zero
/* 039C */ or     $s2, $a2, $zero
/* 03A0 */ sw     $ra, 0x3C($sp)
/* 03A4 */ sw     $fp, 0x38($sp)
/* 03A8 */ sw     $gp, 0x34($sp)
/* 03AC */ sw     $s7, 0x30($sp)
/* 03B0 */ sw     $s6, 0x2C($sp)
/* 03B4 */ sw     $s5, 0x28($sp)
/* 03B8 */ sw     $s4, 0x24($sp)
/* 03BC */ sw     $s3, 0x20($sp)
/* 03C0 */ sw     $s0, 0x14($sp)
/* 03C4 */ sw     $a1, 0x5C($sp)
/* 03C8 */ sw     $a3, 0x64($sp)
/* 03CC */ lw     $t9, GOT_objPopMessage($gp)
/* 03D0 */ lw     $s0, 0xB8($s1)
/* 03D4 */ sw     $zero, 0x48($sp)
/* 03D8 */ or     $a0, $s1, $zero
/* 03DC */ addiu  $a1, $sp, 0x4C
/* 03E0 */ addiu  $a2, $sp, 0x50
/* 03E4 */ jalr   $t9
/* 03E8 */ addiu  $a3, $sp, 0x48
/* 03EC */ beqz   $v0, .L538
/* 03F0 */ lw     $gp, 0x34($sp)
/* 03F4 */ lui    $s6, 0xA
/* 03F8 */ lui    $s5, 0x11
/* 03FC */ lui    $s4, 0x11
/* 0400 */ lui    $s3, 0x11
/* 0404 */ ori    $s3, $s3, 0x1
/* 0408 */ ori    $s4, $s4, 0x2
/* 040C */ ori    $s5, $s5, 0x3
/* 0410 */ ori    $s6, $s6, 0x5
/* 0414 */ addiu  $fp, $zero, 0x55
/* 0418 */ addiu  $s7, $zero, 0x56
.L41C:
/* 041C */ lw     $v0, 0x4C($sp)
/* 0420 */ beq    $v0, $s6, .L500
/* 0424 */ nop
/* 0428 */ beql   $v0, $s3, .L44C
/* 042C */ lh     $t6, 0x0($s0)
/* 0430 */ beql   $v0, $s4, .L48C
/* 0434 */ lh     $t8, 0x0($s0)
/* 0438 */ beql   $v0, $s5, .L4C8
/* 043C */ lh     $t0, 0x0($s0)
/* 0440 */ b      .L518
/* 0444 */ nop
/* 0448 */ lh     $t6, 0x0($s0)
.L44C:
/* 044C */ addiu  $at, $zero, 0x54
/* 0450 */ bne    $t6, $at, .L518
/* 0454 */ nop
/* 0458 */ lh     $t7, 0x64($s2)
/* 045C */ lw     $a0, 0x50($sp)
/* 0460 */ slti   $at, $t7, 0x1CD
/* 0464 */ bnez   $at, .L518
/* 0468 */ nop
/* 046C */ lw     $t9, GOT_objSendMessage($gp)
/* 0470 */ or     $a1, $s3, $zero
/* 0474 */ or     $a2, $s1, $zero
/* 0478 */ jalr   $t9
/* 047C */ or     $a3, $zero, $zero
/* 0480 */ b      .L518
/* 0484 */ lw     $gp, 0x34($sp)
/* 0488 */ lh     $t8, 0x0($s0)
.L48C:
/* 048C */ bne    $fp, $t8, .L518
/* 0490 */ nop
/* 0494 */ lh     $t9, 0x64($s2)
/* 0498 */ lw     $a0, 0x50($sp)
/* 049C */ slti   $at, $t9, 0x1CD
/* 04A0 */ bnez   $at, .L518
/* 04A4 */ nop
/* 04A8 */ lw     $t9, GOT_objSendMessage($gp)
/* 04AC */ or     $a1, $s4, $zero
/* 04B0 */ or     $a2, $s1, $zero
/* 04B4 */ jalr   $t9
/* 04B8 */ or     $a3, $zero, $zero
/* 04BC */ b      .L518
/* 04C0 */ lw     $gp, 0x34($sp)
/* 04C4 */ lh     $t0, 0x0($s0)
.L4C8:
/* 04C8 */ bne    $s7, $t0, .L518
/* 04CC */ nop
/* 04D0 */ lh     $t1, 0x64($s2)
/* 04D4 */ lw     $a0, 0x50($sp)
/* 04D8 */ slti   $at, $t1, 0x1CD
/* 04DC */ bnez   $at, .L518
/* 04E0 */ nop
/* 04E4 */ lw     $t9, GOT_objSendMessage($gp)
/* 04E8 */ or     $a1, $s5, $zero
/* 04EC */ or     $a2, $s1, $zero
/* 04F0 */ jalr   $t9
/* 04F4 */ or     $a3, $zero, $zero
/* 04F8 */ b      .L518
/* 04FC */ lw     $gp, 0x34($sp)
.L500:
/* 0500 */ lw     $t9, GOT_bitTableSet($gp)
/* 0504 */ lh     $a0, 0x0($s0)
/* 0508 */ addiu  $a1, $zero, 0x1
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lw     $gp, 0x34($sp)
.L518:
/* 0518 */ lw     $t9, GOT_objPopMessage($gp)
/* 051C */ or     $a0, $s1, $zero
/* 0520 */ addiu  $a1, $sp, 0x4C
/* 0524 */ addiu  $a2, $sp, 0x50
/* 0528 */ jalr   $t9
/* 052C */ addiu  $a3, $sp, 0x48
/* 0530 */ bnez   $v0, .L41C
/* 0534 */ lw     $gp, 0x34($sp)
.L538:
/* 0538 */ lh     $t2, 0x2($s0)
/* 053C */ lw     $s0, 0x14($sp)
/* 0540 */ lw     $s1, 0x18($sp)
/* 0544 */ beqz   $t2, .L554
/* 0548 */ lw     $s2, 0x1C($sp)
/* 054C */ b      .L558
/* 0550 */ addiu  $v0, $zero, 0x1
.L554:
/* 0554 */ or     $v0, $zero, $zero
.L558:
/* 0558 */ lw     $ra, 0x3C($sp)
/* 055C */ lw     $s3, 0x20($sp)
/* 0560 */ lw     $s4, 0x24($sp)
/* 0564 */ lw     $s5, 0x28($sp)
/* 0568 */ lw     $s6, 0x2C($sp)
/* 056C */ lw     $s7, 0x30($sp)
/* 0570 */ lw     $fp, 0x38($sp)
/* 0574 */ jr     $ra
/* 0578 */ addiu  $sp, $sp, 0x58
/* 057C */ nop
