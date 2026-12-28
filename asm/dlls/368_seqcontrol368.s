# DLL 368 (id 0x809F): seqcontrol368 (starts sequence 0-8 by its type, bits 0x41, 0x61, 0x66, 0x20A; no object definition uses this DLL)
# text 0x670, rodata 0x40, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   seqcontrol368_ctor
dll_dtor   seqcontrol368_dtor
dll_export seqcontrol368_setup  # 0
dll_export seqcontrol368_control  # 1
dll_export seqcontrol368_update  # 2
dll_export seqcontrol368_print  # 3
dll_export seqcontrol368_free  # 4
dll_export seqcontrol368_getModelFlags  # 5
dll_export seqcontrol368_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableGet, 0x14
got_import gDLL_animseq, 0x18
got_import bitTableSet, 0x1C
got_import D_800B4A5E, 0x20
got_import objGetPlayer, 0x24
got_import D_80092A78, 0x28
got_import objDrawModel, 0x2C
got_import gDLL_screenfade, 0x30
got_import objPopMessage, 0x34
got_import envLightFxStart, 0x38
dll_gp_relocs
    .word seqcontrol368_setup
    .word seqcontrol368_control
    .word seqcontrol368_print
    .word seqcontrol368_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel seqcontrol368_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel seqcontrol368_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel seqcontrol368_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t6, GOT_text($gp)
/* 003C */ sh     $zero, 0x0($a0)
/* 0040 */ addiu  $a1, $zero, 0x2
/* 0044 */ addiu  $t6, $t6, %lo(seqcontrol368_seqCallback)
/* 0048 */ sw     $t6, 0xBC($a0)
/* 004C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $ra, 0x1C($sp)
/* 0060 */ addiu  $sp, $sp, 0x20
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 1
glabel seqcontrol368_control
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ addiu  $sp, $sp, -0x20
/* 007C */ sw     $s0, 0x14($sp)
/* 0080 */ or     $s0, $a0, $zero
/* 0084 */ sw     $ra, 0x1C($sp)
/* 0088 */ sw     $gp, 0x18($sp)
/* 008C */ lw     $v0, 0x4C($s0)
/* 0090 */ lbu    $t6, 0x19($v0)
/* 0094 */ sltiu  $at, $t6, 0x8
/* 0098 */ beql   $at, $zero, .L380
/* 009C */ lw     $ra, 0x1C($sp)
/* 00A0 */ lw     $at, GOT_ro($gp)
/* 00A4 */ sll    $t6, $t6, 2
/* 00A8 */ addu   $at, $at, $t6
/* 00AC */ lw     $t6, %lo(jtbl_0)($at)
/* 00B0 */ addu   $t6, $t6, $gp
/* 00B4 */ jr     $t6
/* 00B8 */ nop
.LBC:
/* 00BC */ lw     $t9, GOT_bitTableGet($gp)
/* 00C0 */ addiu  $a0, $zero, 0x41
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ bnez   $v0, .L37C
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 00D8 */ addiu  $a0, $zero, 0x1
/* 00DC */ or     $a1, $s0, $zero
/* 00E0 */ lw     $t7, 0x0($t7)
/* 00E4 */ addiu  $a2, $zero, -0x1
/* 00E8 */ lw     $t8, 0x0($t7)
/* 00EC */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ b      .L37C
/* 0100 */ sw     $zero, 0xDC($s0)
.L104:
/* 0104 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0108 */ addiu  $a0, $zero, 0x2
/* 010C */ or     $a1, $s0, $zero
/* 0110 */ lw     $t0, 0x0($t0)
/* 0114 */ addiu  $a2, $zero, -0x1
/* 0118 */ lw     $t1, 0x0($t0)
/* 011C */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ b      .L37C
/* 0130 */ sw     $zero, 0xDC($s0)
.L134:
/* 0134 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0138 */ addiu  $a0, $zero, 0x3
/* 013C */ or     $a1, $s0, $zero
/* 0140 */ lw     $t2, 0x0($t2)
/* 0144 */ addiu  $a2, $zero, -0x1
/* 0148 */ lw     $t3, 0x0($t2)
/* 014C */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x18($sp)
/* 015C */ b      .L37C
/* 0160 */ sw     $zero, 0xDC($s0)
.L164:
/* 0164 */ lw     $t4, 0xE0($s0)
/* 0168 */ bnel   $t4, $zero, .L380
/* 016C */ lw     $ra, 0x1C($sp)
/* 0170 */ lw     $t9, GOT_bitTableGet($gp)
/* 0174 */ addiu  $a0, $zero, 0x61
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ beqz   $v0, .L37C
/* 0184 */ lw     $gp, 0x18($sp)
/* 0188 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 018C */ addiu  $a0, $zero, 0x4
/* 0190 */ or     $a1, $s0, $zero
/* 0194 */ lw     $t5, 0x0($t5)
/* 0198 */ addiu  $a2, $zero, -0x1
/* 019C */ lw     $t6, 0x0($t5)
/* 01A0 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x18($sp)
/* 01B0 */ addiu  $t7, $zero, 0x1
/* 01B4 */ sw     $zero, 0xDC($s0)
/* 01B8 */ b      .L37C
/* 01BC */ sw     $t7, 0xE0($s0)
.L1C0:
/* 01C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01C4 */ addiu  $a0, $zero, 0x67
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ bnez   $v0, .L37C
/* 01D4 */ lw     $gp, 0x18($sp)
/* 01D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 01DC */ addiu  $a0, $zero, 0x66
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ beqz   $v0, .L37C
/* 01EC */ lw     $gp, 0x18($sp)
/* 01F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01F4 */ addiu  $a0, $zero, 0x67
/* 01F8 */ addiu  $a1, $zero, 0x1
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $gp, 0x18($sp)
/* 0208 */ addiu  $a0, $zero, 0x5
/* 020C */ or     $a1, $s0, $zero
/* 0210 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0214 */ addiu  $a2, $zero, -0x1
/* 0218 */ lw     $t8, 0x0($t8)
/* 021C */ lw     $t0, 0x0($t8)
/* 0220 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x18($sp)
/* 0230 */ b      .L37C
/* 0234 */ sw     $zero, 0xDC($s0)
.L238:
/* 0238 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 023C */ addiu  $a0, $zero, 0x6
/* 0240 */ or     $a1, $s0, $zero
/* 0244 */ lw     $t1, 0x0($t1)
/* 0248 */ addiu  $a2, $zero, -0x1
/* 024C */ lw     $t2, 0x0($t1)
/* 0250 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ b      .L37C
/* 0260 */ lw     $gp, 0x18($sp)
.L264:
/* 0264 */ lw     $t3, GOT_D_800B4A5E($gp)
/* 0268 */ addiu  $at, $zero, -0x1
/* 026C */ lh     $t3, 0x0($t3)
/* 0270 */ beql   $t3, $at, .L380
/* 0274 */ lw     $ra, 0x1C($sp)
/* 0278 */ lw     $t4, 0xDC($s0)
/* 027C */ bnel   $t4, $zero, .L380
/* 0280 */ lw     $ra, 0x1C($sp)
/* 0284 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lwc1   $f4, 0xC($v0)
/* 0294 */ lwc1   $f6, 0xC($s0)
/* 0298 */ lwc1   $f8, 0x10($v0)
/* 029C */ lwc1   $f10, 0x10($s0)
/* 02A0 */ sub.s  $f0, $f4, $f6
/* 02A4 */ lwc1   $f16, 0x14($v0)
/* 02A8 */ lwc1   $f18, 0x14($s0)
/* 02AC */ sub.s  $f2, $f8, $f10
/* 02B0 */ mul.s  $f4, $f0, $f0
/* 02B4 */ lw     $gp, 0x18($sp)
/* 02B8 */ sub.s  $f12, $f16, $f18
/* 02BC */ mul.s  $f6, $f2, $f2
/* 02C0 */ lw     $at, GOT_ro($gp)
/* 02C4 */ mul.s  $f10, $f12, $f12
/* 02C8 */ lwc1   $f16, %lo(ro_20)($at)
/* 02CC */ add.s  $f8, $f4, $f6
/* 02D0 */ add.s  $f0, $f8, $f10
/* 02D4 */ c.lt.s $f0, $f16
/* 02D8 */ nop
/* 02DC */ bc1fl  .L380
/* 02E0 */ lw     $ra, 0x1C($sp)
/* 02E4 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 02E8 */ addiu  $a0, $zero, 0x7
/* 02EC */ or     $a1, $s0, $zero
/* 02F0 */ lw     $t5, 0x0($t5)
/* 02F4 */ addiu  $a2, $zero, -0x1
/* 02F8 */ lw     $t6, 0x0($t5)
/* 02FC */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x18($sp)
/* 030C */ addiu  $t7, $zero, 0x2
/* 0310 */ addiu  $t8, $zero, 0x1
/* 0314 */ lw     $at, GOT_D_80092A78($gp)
/* 0318 */ sb     $t7, 0x0($at)
/* 031C */ b      .L37C
/* 0320 */ sw     $t8, 0xDC($s0)
.L324:
/* 0324 */ lw     $t9, GOT_bitTableGet($gp)
/* 0328 */ addiu  $a0, $zero, 0x20A
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ beqz   $v0, .L37C
/* 0338 */ lw     $gp, 0x18($sp)
/* 033C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0340 */ addiu  $a0, $zero, 0x8
/* 0344 */ or     $a1, $s0, $zero
/* 0348 */ lw     $t0, 0x0($t0)
/* 034C */ addiu  $a2, $zero, -0x1
/* 0350 */ lw     $t1, 0x0($t0)
/* 0354 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x18($sp)
/* 0364 */ addiu  $a0, $zero, 0x20A
/* 0368 */ or     $a1, $zero, $zero
/* 036C */ lw     $t9, GOT_bitTableSet($gp)
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x18($sp)
.L37C:
/* 037C */ lw     $ra, 0x1C($sp)
.L380:
/* 0380 */ lw     $s0, 0x14($sp)
/* 0384 */ addiu  $sp, $sp, 0x20
/* 0388 */ jr     $ra
/* 038C */ nop

# export 2
glabel seqcontrol368_update
/* 0390 */ sw     $a0, 0x0($sp)
/* 0394 */ jr     $ra
/* 0398 */ nop

# export 3
glabel seqcontrol368_print
/* 039C */ lui    $gp, 0x0
/* 03A0 */ ori    $gp, $gp, 0x0
/* 03A4 */ nop
/* 03A8 */ addiu  $sp, $sp, -0x28
/* 03AC */ sw     $ra, 0x24($sp)
/* 03B0 */ sw     $gp, 0x20($sp)
/* 03B4 */ lb     $t6, 0x3F($sp)
/* 03B8 */ lw     $t7, 0x38($sp)
/* 03BC */ lui    $at, 0x3F80
/* 03C0 */ beql   $t6, $zero, .L3E4
/* 03C4 */ lw     $ra, 0x24($sp)
/* 03C8 */ lw     $t9, GOT_objDrawModel($gp)
/* 03CC */ mtc1   $at, $f18
/* 03D0 */ sw     $t7, 0x10($sp)
/* 03D4 */ jalr   $t9
/* 03D8 */ swc1   $f18, 0x14($sp)
/* 03DC */ lw     $gp, 0x20($sp)
/* 03E0 */ lw     $ra, 0x24($sp)
.L3E4:
/* 03E4 */ addiu  $sp, $sp, 0x28
/* 03E8 */ jr     $ra
/* 03EC */ nop

# export 4
glabel seqcontrol368_free
/* 03F0 */ sw     $a0, 0x0($sp)
/* 03F4 */ sw     $a1, 0x4($sp)
/* 03F8 */ jr     $ra
/* 03FC */ nop

# export 5
glabel seqcontrol368_getModelFlags
/* 0400 */ sw     $a0, 0x0($sp)
/* 0404 */ or     $v0, $zero, $zero
/* 0408 */ jr     $ra
/* 040C */ nop

# export 6
glabel seqcontrol368_getStateSize
/* 0410 */ sw     $a0, 0x0($sp)
/* 0414 */ sw     $a1, 0x4($sp)
/* 0418 */ or     $v0, $zero, $zero
/* 041C */ jr     $ra
/* 0420 */ nop

# type 0 fades out and in around a sequence and sets bit 0x41; type 6 sets the camera
glabel seqcontrol368_seqCallback
/* 0424 */ lui    $gp, 0x0
/* 0428 */ ori    $gp, $gp, 0x0
/* 042C */ nop
/* 0430 */ addiu  $sp, $sp, -0x40
/* 0434 */ sw     $s0, 0x20($sp)
/* 0438 */ or     $s0, $a0, $zero
/* 043C */ sw     $ra, 0x2C($sp)
/* 0440 */ sw     $gp, 0x28($sp)
/* 0444 */ sw     $s1, 0x24($sp)
/* 0448 */ sw     $a1, 0x44($sp)
/* 044C */ sw     $a2, 0x48($sp)
/* 0450 */ sw     $a3, 0x4C($sp)
/* 0454 */ lw     $v0, 0x4C($s0)
/* 0458 */ lbu    $t6, 0x19($v0)
/* 045C */ sltiu  $at, $t6, 0x7
/* 0460 */ beql   $at, $zero, .L5D4
/* 0464 */ lw     $t6, 0xE0($s0)
/* 0468 */ lw     $at, GOT_ro($gp)
/* 046C */ sll    $t6, $t6, 2
/* 0470 */ addu   $at, $at, $t6
/* 0474 */ lw     $t6, %lo(jtbl_24)($at)
/* 0478 */ addu   $t6, $t6, $gp
/* 047C */ jr     $t6
/* 0480 */ nop
.L484:
/* 0484 */ lw     $t7, 0xDC($s0)
/* 0488 */ bnez   $t7, .L4F0
/* 048C */ nop
/* 0490 */ lw     $t9, GOT_bitTableGet($gp)
/* 0494 */ addiu  $a0, $zero, 0x41
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ bnez   $v0, .L4F0
/* 04A4 */ lw     $gp, 0x28($sp)
/* 04A8 */ lw     $t9, GOT_bitTableGet($gp)
/* 04AC */ addiu  $a0, $zero, 0x42
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ beqz   $v0, .L4F0
/* 04BC */ lw     $gp, 0x28($sp)
/* 04C0 */ lw     $t8, GOT_gDLL_screenfade($gp)
/* 04C4 */ addiu  $a0, $zero, 0x1E
/* 04C8 */ addiu  $a1, $zero, 0x1
/* 04CC */ lw     $t8, 0x0($t8)
/* 04D0 */ lw     $t9, 0x0($t8)
/* 04D4 */ lw     $t9, 0x8($t9)  # gDLL_screenfade[1]
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lw     $gp, 0x28($sp)
/* 04E4 */ addiu  $v0, $zero, 0x1
/* 04E8 */ sw     $v0, 0xDC($s0)
/* 04EC */ sw     $v0, 0xE0($s0)
.L4F0:
/* 04F0 */ lw     $t9, GOT_objPopMessage($gp)
/* 04F4 */ or     $a0, $s0, $zero
/* 04F8 */ addiu  $a1, $sp, 0x34
/* 04FC */ addiu  $a2, $sp, 0x38
/* 0500 */ jalr   $t9
/* 0504 */ or     $a3, $zero, $zero
/* 0508 */ beqz   $v0, .L5D0
/* 050C */ lw     $gp, 0x28($sp)
/* 0510 */ lui    $s1, 0xA
/* 0514 */ ori    $s1, $s1, 0x5
.L518:
/* 0518 */ lw     $t0, 0x34($sp)
/* 051C */ bne    $t0, $s1, .L560
/* 0520 */ nop
/* 0524 */ lw     $t9, GOT_bitTableSet($gp)
/* 0528 */ addiu  $a0, $zero, 0x41
/* 052C */ addiu  $a1, $zero, 0x1
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ lw     $gp, 0x28($sp)
/* 053C */ or     $a0, $s0, $zero
/* 0540 */ or     $a1, $s0, $zero
/* 0544 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0548 */ addiu  $a2, $zero, 0x18
/* 054C */ or     $a3, $zero, $zero
/* 0550 */ sw     $zero, 0x10($sp)
/* 0554 */ jalr   $t9
/* 0558 */ sw     $zero, 0x14($sp)
/* 055C */ lw     $gp, 0x28($sp)
.L560:
/* 0560 */ lw     $t9, GOT_objPopMessage($gp)
/* 0564 */ or     $a0, $s0, $zero
/* 0568 */ addiu  $a1, $sp, 0x34
/* 056C */ addiu  $a2, $sp, 0x38
/* 0570 */ jalr   $t9
/* 0574 */ or     $a3, $zero, $zero
/* 0578 */ bnez   $v0, .L518
/* 057C */ lw     $gp, 0x28($sp)
/* 0580 */ b      .L5D4
/* 0584 */ lw     $t6, 0xE0($s0)
.L588:
/* 0588 */ lw     $t1, 0x48($sp)
/* 058C */ addiu  $v0, $zero, 0x1
/* 0590 */ lbu    $t2, 0x8D($t1)
/* 0594 */ bnel   $v0, $t2, .L5D4
/* 0598 */ lw     $t6, 0xE0($s0)
/* 059C */ lw     $t3, GOT_gDLL_animseq($gp)
/* 05A0 */ addiu  $a0, $zero, 0x59
/* 05A4 */ or     $a1, $zero, $zero
/* 05A8 */ lw     $t3, 0x0($t3)
/* 05AC */ or     $a2, $zero, $zero
/* 05B0 */ addiu  $a3, $zero, 0x78
/* 05B4 */ lw     $t4, 0x0($t3)
/* 05B8 */ lw     $t9, 0x50($t4)  # gDLL_animseq[19]
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ lw     $t5, 0x48($sp)
/* 05C8 */ lw     $gp, 0x28($sp)
/* 05CC */ sb     $zero, 0x8D($t5)
.L5D0:
/* 05D0 */ lw     $t6, 0xE0($s0)
.L5D4:
/* 05D4 */ beql   $t6, $zero, .L650
/* 05D8 */ lw     $t4, 0x48($sp)
/* 05DC */ lw     $t7, GOT_gDLL_screenfade($gp)
/* 05E0 */ lw     $t7, 0x0($t7)
/* 05E4 */ lw     $t8, 0x0($t7)
/* 05E8 */ lw     $t9, 0x14($t8)  # gDLL_screenfade[4]
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ beqz   $v0, .L64C
/* 05F8 */ lw     $gp, 0x28($sp)
/* 05FC */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0600 */ or     $a0, $zero, $zero
/* 0604 */ or     $a1, $s0, $zero
/* 0608 */ lw     $t0, 0x0($t0)
/* 060C */ addiu  $a2, $zero, -0x1
/* 0610 */ lw     $t1, 0x0($t0)
/* 0614 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lw     $gp, 0x28($sp)
/* 0624 */ addiu  $a0, $zero, 0x1E
/* 0628 */ addiu  $a1, $zero, 0x1
/* 062C */ lw     $t2, GOT_gDLL_screenfade($gp)
/* 0630 */ lw     $t2, 0x0($t2)
/* 0634 */ lw     $t3, 0x0($t2)
/* 0638 */ lw     $t9, 0xC($t3)  # gDLL_screenfade[2]
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ lw     $gp, 0x28($sp)
/* 0648 */ sw     $zero, 0xE0($s0)
.L64C:
/* 064C */ lw     $t4, 0x48($sp)
.L650:
/* 0650 */ or     $v0, $zero, $zero
/* 0654 */ sb     $zero, 0x62($t4)
/* 0658 */ lw     $ra, 0x2C($sp)
/* 065C */ lw     $s0, 0x20($sp)
/* 0660 */ lw     $s1, 0x24($sp)
/* 0664 */ jr     $ra
/* 0668 */ addiu  $sp, $sp, 0x40
/* 066C */ nop

dll_rodata
jtbl_0:
    .gpword .LBC
    .gpword .L104
    .gpword .L134
    .gpword .L164
    .gpword .L1C0
    .gpword .L238
    .gpword .L264
    .gpword .L324
ro_20:
    .word 0x46AFC800  # 22500f
jtbl_24:
    .gpword .L484
    .gpword .L5D0
    .gpword .L5D0
    .gpword .L5D0
    .gpword .L5D0
    .gpword .L5D0
    .gpword .L588
