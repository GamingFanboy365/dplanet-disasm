# DLL 308 (id 0x8063): CFPrisonLock (objects: CFPrisonLock, CFPowerLock, CFDoubleSwitch, CCExplosiveDoor, WCTeethBowl, DIMLever, DIMSnowHornShac, DIMUseObject ... (23))
# text 0x5A0, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFPrisonLock_ctor
dll_dtor   CFPrisonLock_dtor
dll_export CFPrisonLock_setup  # 0
dll_export CFPrisonLock_control  # 1
dll_export CFPrisonLock_update  # 2
dll_export CFPrisonLock_print  # 3
dll_export CFPrisonLock_free  # 4
dll_export CFPrisonLock_getModelFlags  # 5
dll_export CFPrisonLock_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import gDLL_hud, 0x18
got_import gDLL_animseq, 0x1C
got_import bitTableSet, 0x20
got_import joyMaskButtons, 0x24
got_import objUpdateDefPoints, 0x28
got_import objDrawModel, 0x2C
got_import objFreeObjectType, 0x30
dll_gp_relocs
    .word CFPrisonLock_setup
    .word CFPrisonLock_control
    .word CFPrisonLock_update
    .word CFPrisonLock_print
    .word CFPrisonLock_free
    .word CFPrisonLock_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CFPrisonLock_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFPrisonLock_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFPrisonLock_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lbu    $t6, 0x18($a3)
/* 0044 */ lw     $t2, GOT_text($gp)
/* 0048 */ lw     $t5, 0x50($a2)
/* 004C */ sll    $t7, $t6, 8
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ lbu    $t8, 0x19($a3)
/* 0058 */ addiu  $t2, $t2, %lo(CFPrisonLock_seqCallback)
/* 005C */ sll    $t9, $t8, 8
/* 0060 */ sh     $t9, 0x2($a2)
/* 0064 */ lbu    $t0, 0x1A($a3)
/* 0068 */ sw     $t2, 0xBC($a2)
/* 006C */ sll    $t1, $t0, 8
/* 0070 */ sh     $t1, 0x4($a2)
/* 0074 */ lb     $t3, 0x21($a3)
/* 0078 */ sb     $t3, 0xAD($a2)
/* 007C */ lb     $t4, 0xAD($a2)
/* 0080 */ lb     $t6, 0x5D($t5)
/* 0084 */ slt    $at, $t4, $t6
/* 0088 */ bnel   $at, $zero, .L98
/* 008C */ lw     $t7, 0xB8($a2)
/* 0090 */ sb     $zero, 0xAD($a2)
/* 0094 */ lw     $t7, 0xB8($a2)
.L98:
/* 0098 */ lw     $t9, GOT_bitTableGet($gp)
/* 009C */ sw     $t7, 0x24($sp)
/* 00A0 */ lh     $a0, 0x1C($a3)
/* 00A4 */ sw     $a3, 0x2C($sp)
/* 00A8 */ jalr   $t9
/* 00AC */ sw     $a2, 0x28($sp)
/* 00B0 */ lw     $t8, 0x24($sp)
/* 00B4 */ lw     $gp, 0x18($sp)
/* 00B8 */ lw     $a0, 0x28($sp)
/* 00BC */ sb     $v0, 0x0($t8)
/* 00C0 */ lw     $t9, GOT_objAddObjectType($gp)
/* 00C4 */ addiu  $a1, $zero, 0x11
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $a3, 0x2C($sp)
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ lw     $a2, 0x28($sp)
/* 00DC */ lbu    $t9, 0x1B($a3)
/* 00E0 */ lw     $t1, 0x24($sp)
/* 00E4 */ andi   $t0, $t9, 0x1
/* 00E8 */ beql   $t0, $zero, .L104
/* 00EC */ lw     $ra, 0x1C($sp)
/* 00F0 */ lbu    $t2, 0x0($t1)
/* 00F4 */ beql   $t2, $zero, .L104
/* 00F8 */ lw     $ra, 0x1C($sp)
/* 00FC */ sb     $zero, 0x36($a2)
/* 0100 */ lw     $ra, 0x1C($sp)
.L104:
/* 0104 */ addiu  $sp, $sp, 0x28
/* 0108 */ jr     $ra
/* 010C */ nop

# export 1
glabel CFPrisonLock_control
/* 0110 */ lui    $gp, 0x0
/* 0114 */ ori    $gp, $gp, 0x0
/* 0118 */ nop
/* 011C */ addiu  $sp, $sp, -0x28
/* 0120 */ sw     $s0, 0x14($sp)
/* 0124 */ or     $s0, $a0, $zero
/* 0128 */ sw     $ra, 0x1C($sp)
/* 012C */ sw     $gp, 0x18($sp)
/* 0130 */ lw     $t6, 0xB8($s0)
/* 0134 */ lw     $t9, GOT_bitTableGet($gp)
/* 0138 */ sw     $t6, 0x24($sp)
/* 013C */ lw     $v1, 0x4C($s0)
/* 0140 */ lh     $a0, 0x1C($v1)
/* 0144 */ jalr   $t9
/* 0148 */ sw     $v1, 0x20($sp)
/* 014C */ lw     $t7, 0x24($sp)
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ lw     $v1, 0x20($sp)
/* 0158 */ bnez   $v0, .L2E8
/* 015C */ sb     $v0, 0x0($t7)
/* 0160 */ lbu    $t8, 0xAF($s0)
/* 0164 */ addiu  $at, $zero, -0x1
/* 0168 */ andi   $t9, $t8, 0xFFF7
/* 016C */ sb     $t9, 0xAF($s0)
/* 0170 */ lh     $a0, 0x22($v1)
/* 0174 */ beql   $a0, $at, .L1D4
/* 0178 */ lbu    $t8, 0xAF($s0)
/* 017C */ lw     $t9, GOT_bitTableGet($gp)
/* 0180 */ sw     $v1, 0x20($sp)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x18($sp)
/* 0190 */ beqz   $v0, .L1A8
/* 0194 */ lw     $v1, 0x20($sp)
/* 0198 */ lbu    $t0, 0xAF($s0)
/* 019C */ andi   $t1, $t0, 0xFFEF
/* 01A0 */ b      .L1E0
/* 01A4 */ sb     $t1, 0xAF($s0)
.L1A8:
/* 01A8 */ lbu    $t2, 0xAF($s0)
/* 01AC */ ori    $t3, $t2, 0x10
/* 01B0 */ sb     $t3, 0xAF($s0)
/* 01B4 */ lbu    $t4, 0x1B($v1)
/* 01B8 */ ori    $t7, $t3, 0x8
/* 01BC */ andi   $t5, $t4, 0x10
/* 01C0 */ beql   $t5, $zero, .L1E4
/* 01C4 */ lbu    $t0, 0xAF($s0)
/* 01C8 */ b      .L1E0
/* 01CC */ sb     $t7, 0xAF($s0)
/* 01D0 */ lbu    $t8, 0xAF($s0)
.L1D4:
/* 01D4 */ addiu  $at, $zero, -0x11
/* 01D8 */ and    $t9, $t8, $at
/* 01DC */ sb     $t9, 0xAF($s0)
.L1E0:
/* 01E0 */ lbu    $t0, 0xAF($s0)
.L1E4:
/* 01E4 */ andi   $t1, $t0, 0x1
/* 01E8 */ beql   $t1, $zero, .L3A8
/* 01EC */ lw     $ra, 0x1C($sp)
/* 01F0 */ lh     $a0, 0x1E($v1)
/* 01F4 */ addiu  $at, $zero, -0x1
/* 01F8 */ beql   $a0, $at, .L22C
/* 01FC */ lb     $a0, 0x20($v1)
/* 0200 */ lw     $t2, GOT_gDLL_hud($gp)
/* 0204 */ sw     $v1, 0x20($sp)
/* 0208 */ lw     $t2, 0x0($t2)
/* 020C */ lw     $t3, 0x0($t2)
/* 0210 */ lw     $t9, 0x20($t3)  # gDLL_hud[7]
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x18($sp)
/* 0220 */ beqz   $v0, .L3A4
/* 0224 */ lw     $v1, 0x20($sp)
/* 0228 */ lb     $a0, 0x20($v1)
.L22C:
/* 022C */ addiu  $at, $zero, -0x1
/* 0230 */ beql   $a0, $at, .L268
/* 0234 */ lbu    $v0, 0x1B($v1)
/* 0238 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 023C */ sw     $v1, 0x20($sp)
/* 0240 */ or     $a1, $s0, $zero
/* 0244 */ lw     $t4, 0x0($t4)
/* 0248 */ addiu  $a2, $zero, -0x1
/* 024C */ lw     $t5, 0x0($t4)
/* 0250 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $gp, 0x18($sp)
/* 0260 */ lw     $v1, 0x20($sp)
/* 0264 */ lbu    $v0, 0x1B($v1)
.L268:
/* 0268 */ andi   $t6, $v0, 0x4
/* 026C */ bnel   $t6, $zero, .L298
/* 0270 */ andi   $t7, $v0, 0x8
/* 0274 */ lw     $t9, GOT_bitTableSet($gp)
/* 0278 */ lh     $a0, 0x1C($v1)
/* 027C */ sw     $v1, 0x20($sp)
/* 0280 */ jalr   $t9
/* 0284 */ addiu  $a1, $zero, 0x1
/* 0288 */ lw     $v1, 0x20($sp)
/* 028C */ lw     $gp, 0x18($sp)
/* 0290 */ lbu    $v0, 0x1B($v1)
/* 0294 */ andi   $t7, $v0, 0x8
.L298:
/* 0298 */ beqz   $t7, .L2BC
/* 029C */ lw     $t0, 0x24($sp)
/* 02A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 02A4 */ lh     $a0, 0x22($v1)
/* 02A8 */ or     $a1, $zero, $zero
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ b      .L2CC
/* 02B8 */ lw     $gp, 0x18($sp)
.L2BC:
/* 02BC */ addiu  $t8, $zero, 0x1
/* 02C0 */ sb     $t8, 0x0($t0)
/* 02C4 */ addiu  $t1, $zero, 0x1
/* 02C8 */ sw     $t1, 0xDC($s0)
.L2CC:
/* 02CC */ lw     $t9, GOT_joyMaskButtons($gp)
/* 02D0 */ or     $a0, $zero, $zero
/* 02D4 */ ori    $a1, $zero, 0x8000
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ b      .L3A4
/* 02E4 */ lw     $gp, 0x18($sp)
.L2E8:
/* 02E8 */ lw     $t2, 0xDC($s0)
/* 02EC */ bnel   $t2, $zero, .L39C
/* 02F0 */ lbu    $t5, 0xAF($s0)
/* 02F4 */ lb     $t3, 0x20($v1)
/* 02F8 */ addiu  $at, $zero, -0x1
/* 02FC */ beql   $t3, $at, .L394
/* 0300 */ addiu  $t4, $zero, 0x1
/* 0304 */ lh     $a1, 0x24($v1)
/* 0308 */ beql   $a1, $zero, .L394
/* 030C */ addiu  $t4, $zero, 0x1
/* 0310 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0314 */ sw     $v1, 0x20($sp)
/* 0318 */ or     $a0, $s0, $zero
/* 031C */ lw     $t4, 0x0($t4)
/* 0320 */ lw     $t5, 0x0($t4)
/* 0324 */ lw     $t9, 0x54($t5)  # gDLL_animseq[20]
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $v1, 0x20($sp)
/* 0334 */ lw     $gp, 0x18($sp)
/* 0338 */ addiu  $a2, $zero, 0x1
/* 033C */ lbu    $v0, 0x1B($v1)
/* 0340 */ andi   $t6, $v0, 0x20
/* 0344 */ beqz   $t6, .L350
/* 0348 */ andi   $t7, $v0, 0x40
/* 034C */ addiu  $a2, $zero, 0x3
.L350:
/* 0350 */ beqz   $t7, .L360
/* 0354 */ andi   $t0, $v0, 0x80
/* 0358 */ ori    $t8, $a2, 0x4
/* 035C */ or     $a2, $t8, $zero
.L360:
/* 0360 */ beqz   $t0, .L36C
/* 0364 */ ori    $t1, $a2, 0x8
/* 0368 */ or     $a2, $t1, $zero
.L36C:
/* 036C */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0370 */ lb     $a0, 0x20($v1)
/* 0374 */ or     $a1, $s0, $zero
/* 0378 */ lw     $t2, 0x0($t2)
/* 037C */ lw     $t3, 0x0($t2)
/* 0380 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x18($sp)
/* 0390 */ addiu  $t4, $zero, 0x1
.L394:
/* 0394 */ sw     $t4, 0xDC($s0)
/* 0398 */ lbu    $t5, 0xAF($s0)
.L39C:
/* 039C */ ori    $t6, $t5, 0x8
/* 03A0 */ sb     $t6, 0xAF($s0)
.L3A4:
/* 03A4 */ lw     $ra, 0x1C($sp)
.L3A8:
/* 03A8 */ lw     $s0, 0x14($sp)
/* 03AC */ addiu  $sp, $sp, 0x28
/* 03B0 */ jr     $ra
/* 03B4 */ nop

# export 2
glabel CFPrisonLock_update
/* 03B8 */ lui    $gp, 0x0
/* 03BC */ ori    $gp, $gp, 0x0
/* 03C0 */ nop
/* 03C4 */ addiu  $sp, $sp, -0x20
/* 03C8 */ sw     $ra, 0x1C($sp)
/* 03CC */ sw     $gp, 0x18($sp)
/* 03D0 */ lw     $t6, 0x50($a0)
/* 03D4 */ lw     $t7, 0x44($t6)
/* 03D8 */ andi   $t8, $t7, 0x1
/* 03DC */ beql   $t8, $zero, .L404
/* 03E0 */ lw     $ra, 0x1C($sp)
/* 03E4 */ lw     $t9, 0x74($a0)
/* 03E8 */ beql   $t9, $zero, .L404
/* 03EC */ lw     $ra, 0x1C($sp)
/* 03F0 */ lw     $t9, GOT_objUpdateDefPoints($gp)
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x18($sp)
/* 0400 */ lw     $ra, 0x1C($sp)
.L404:
/* 0404 */ addiu  $sp, $sp, 0x20
/* 0408 */ jr     $ra
/* 040C */ nop

# export 3
glabel CFPrisonLock_print
/* 0410 */ lui    $gp, 0x0
/* 0414 */ ori    $gp, $gp, 0x0
/* 0418 */ nop
/* 041C */ addiu  $sp, $sp, -0x28
/* 0420 */ sw     $ra, 0x24($sp)
/* 0424 */ sw     $gp, 0x20($sp)
/* 0428 */ lb     $t6, 0x3F($sp)
/* 042C */ lw     $t7, 0x38($sp)
/* 0430 */ lui    $at, 0x3F80
/* 0434 */ beql   $t6, $zero, .L458
/* 0438 */ lw     $ra, 0x24($sp)
/* 043C */ lw     $t9, GOT_objDrawModel($gp)
/* 0440 */ mtc1   $at, $f18
/* 0444 */ sw     $t7, 0x10($sp)
/* 0448 */ jalr   $t9
/* 044C */ swc1   $f18, 0x14($sp)
/* 0450 */ lw     $gp, 0x20($sp)
/* 0454 */ lw     $ra, 0x24($sp)
.L458:
/* 0458 */ addiu  $sp, $sp, 0x28
/* 045C */ jr     $ra
/* 0460 */ nop

# export 4
glabel CFPrisonLock_free
/* 0464 */ lui    $gp, 0x0
/* 0468 */ ori    $gp, $gp, 0x0
/* 046C */ nop
/* 0470 */ addiu  $sp, $sp, -0x20
/* 0474 */ sw     $ra, 0x1C($sp)
/* 0478 */ sw     $gp, 0x18($sp)
/* 047C */ sw     $a1, 0x24($sp)
/* 0480 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0484 */ addiu  $a1, $zero, 0x11
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ lw     $gp, 0x18($sp)
/* 0494 */ lw     $ra, 0x1C($sp)
/* 0498 */ addiu  $sp, $sp, 0x20
/* 049C */ jr     $ra
/* 04A0 */ nop

# export 5
glabel CFPrisonLock_getModelFlags
/* 04A4 */ sw     $a0, 0x0($sp)
/* 04A8 */ or     $v0, $zero, $zero
/* 04AC */ jr     $ra
/* 04B0 */ nop

# export 6
glabel CFPrisonLock_getStateSize
/* 04B4 */ sw     $a0, 0x0($sp)
/* 04B8 */ sw     $a1, 0x4($sp)
/* 04BC */ addiu  $v0, $zero, 0x1
/* 04C0 */ jr     $ra
/* 04C4 */ nop

# command 1 sets its bit, command 2 jumps to a frame of the sequence
glabel CFPrisonLock_seqCallback
/* 04C8 */ lui    $gp, 0x0
/* 04CC */ ori    $gp, $gp, 0x0
/* 04D0 */ nop
/* 04D4 */ addiu  $sp, $sp, -0x28
/* 04D8 */ sw     $ra, 0x1C($sp)
/* 04DC */ sw     $gp, 0x18($sp)
/* 04E0 */ sw     $a1, 0x2C($sp)
/* 04E4 */ sw     $a3, 0x34($sp)
/* 04E8 */ lbu    $t6, 0xAF($a0)
/* 04EC */ lw     $v1, 0x4C($a0)
/* 04F0 */ ori    $t7, $t6, 0x8
/* 04F4 */ sb     $t7, 0xAF($a0)
/* 04F8 */ lbu    $v0, 0x8D($a2)
/* 04FC */ beql   $v0, $zero, .L58C
/* 0500 */ or     $v0, $zero, $zero
/* 0504 */ lbu    $t8, 0x1B($v1)
/* 0508 */ addiu  $at, $zero, 0x1
/* 050C */ andi   $t9, $t8, 0x4
/* 0510 */ beql   $t9, $zero, .L548
/* 0514 */ addiu  $at, $zero, 0x2
/* 0518 */ bne    $v0, $at, .L544
/* 051C */ addiu  $a1, $zero, 0x1
/* 0520 */ lw     $t9, GOT_bitTableSet($gp)
/* 0524 */ lh     $a0, 0x1C($v1)
/* 0528 */ sw     $a2, 0x30($sp)
/* 052C */ jalr   $t9
/* 0530 */ sw     $v1, 0x24($sp)
/* 0534 */ lw     $a2, 0x30($sp)
/* 0538 */ lw     $gp, 0x18($sp)
/* 053C */ lw     $v1, 0x24($sp)
/* 0540 */ lbu    $v0, 0x8D($a2)
.L544:
/* 0544 */ addiu  $at, $zero, 0x2
.L548:
/* 0548 */ bnel   $v0, $at, .L588
/* 054C */ sb     $zero, 0x8D($a2)
/* 0550 */ lh     $a1, 0x24($v1)
/* 0554 */ beql   $a1, $zero, .L588
/* 0558 */ sb     $zero, 0x8D($a2)
/* 055C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0560 */ sw     $a2, 0x30($sp)
/* 0564 */ or     $a0, $a2, $zero
/* 0568 */ lw     $t0, 0x0($t0)
/* 056C */ lw     $t1, 0x0($t0)
/* 0570 */ lw     $t9, 0x58($t1)  # gDLL_animseq[21]
/* 0574 */ jalr   $t9
/* 0578 */ nop
/* 057C */ lw     $gp, 0x18($sp)
/* 0580 */ lw     $a2, 0x30($sp)
/* 0584 */ sb     $zero, 0x8D($a2)
.L588:
/* 0588 */ or     $v0, $zero, $zero
.L58C:
/* 058C */ lw     $ra, 0x1C($sp)
/* 0590 */ addiu  $sp, $sp, 0x28
/* 0594 */ jr     $ra
/* 0598 */ nop
/* 059C */ nop

dll_rodata
ro_0:
    .asciz "USEOBJ.c: modelno out of range romdefno=%d\n"
    .balign 4
    .word 0x00000000
