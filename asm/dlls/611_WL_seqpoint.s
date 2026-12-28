# DLL 611 (id 0x8192): WL_seqpoint (objects: WL_seqpoint)
# text 0x1240, rodata 0x5D0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WL_seqpoint_ctor
dll_dtor   WL_seqpoint_dtor
dll_export WL_seqpoint_setup  # 0
dll_export WL_seqpoint_control  # 1
dll_export WL_seqpoint_update  # 2
dll_export WL_seqpoint_print  # 3
dll_export WL_seqpoint_free  # 4
dll_export WL_seqpoint_getModelFlags  # 5
dll_export WL_seqpoint_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023914, 0x10
got_import func_800147EC, 0x14
got_import func_80014670, 0x18
got_import func_8001621C, 0x1C
got_import gDLL_animseq, 0x20
got_import func_80035000, 0x24
got_import gDLL_gameplay, 0x28
got_import func_80060B20, 0x2C
dll_gp_relocs
    .word WL_seqpoint_setup
    .word WL_seqpoint_control
    .word WL_seqpoint_print
    .word WL_seqpoint_func_4B4
dll_data_relocs
dll_got_end

dll_text

glabel WL_seqpoint_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_seqpoint_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_seqpoint_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t6, GOT_text($gp)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ addiu  $t6, $t6, %lo(WL_seqpoint_func_4B4)
/* 0034 */ sw     $t6, 0xBC($a0)
/* 0038 */ lb     $t7, 0x18($a1)
/* 003C */ sll    $t8, $t7, 8
/* 0040 */ sh     $t8, 0x0($a0)
/* 0044 */ lh     $t9, 0x1A($a1)
/* 0048 */ mtc1   $t9, $f4
/* 004C */ nop
/* 0050 */ cvt.s.w $f6, $f4
/* 0054 */ swc1   $f6, 0x0($v0)
/* 0058 */ lh     $t0, 0x1C($a1)
/* 005C */ sb     $zero, 0xD($v0)
/* 0060 */ sh     $t0, 0x8($v0)
/* 0064 */ lb     $t1, 0x19($a1)
/* 0068 */ sb     $t1, 0xE($v0)
/* 006C */ lh     $t2, 0x1E($a1)
/* 0070 */ sh     $t2, 0x4($v0)
/* 0074 */ lh     $t3, 0x20($a1)
/* 0078 */ sb     $zero, 0xC($v0)
/* 007C */ sh     $zero, 0xA($v0)
/* 0080 */ sh     $t3, 0x6($v0)
/* 0084 */ jr     $ra
/* 0088 */ nop

# export 1
glabel WL_seqpoint_control
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x28
/* 009C */ sw     $ra, 0x1C($sp)
/* 00A0 */ sw     $gp, 0x18($sp)
/* 00A4 */ sw     $s0, 0x14($sp)
/* 00A8 */ sw     $a0, 0x28($sp)
/* 00AC */ lw     $t9, GOT_func_80023914($gp)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $a3, 0x28($sp)
/* 00BC */ addiu  $a2, $zero, -0x1
/* 00C0 */ lw     $gp, 0x18($sp)
/* 00C4 */ lw     $s0, 0xB8($a3)
/* 00C8 */ or     $v1, $v0, $zero
/* 00CC */ lh     $a0, 0x6($s0)
/* 00D0 */ beql   $a2, $a0, .L14C
/* 00D4 */ lbu    $t9, 0xD($s0)
/* 00D8 */ lbu    $t6, 0xD($s0)
/* 00DC */ beqz   $t6, .L11C
/* 00E0 */ nop
/* 00E4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ bnez   $v0, .L40C
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ lw     $t9, GOT_func_80014670($gp)
/* 00FC */ lh     $a0, 0x6($s0)
/* 0100 */ addiu  $a1, $zero, 0x1
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ addiu  $t7, $zero, 0x1
/* 0114 */ b      .L40C
/* 0118 */ sb     $t7, 0xD($s0)
.L11C:
/* 011C */ lw     $t9, GOT_func_800147EC($gp)
/* 0120 */ sw     $v1, 0x24($sp)
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ lw     $v1, 0x24($sp)
/* 0134 */ beqz   $v0, .L148
/* 0138 */ addiu  $a2, $zero, -0x1
/* 013C */ addiu  $t8, $zero, 0x1
/* 0140 */ b      .L40C
/* 0144 */ sb     $t8, 0xD($s0)
.L148:
/* 0148 */ lbu    $t9, 0xD($s0)
.L14C:
/* 014C */ lw     $a3, 0x28($sp)
/* 0150 */ bnel   $t9, $zero, .L410
/* 0154 */ lw     $ra, 0x1C($sp)
/* 0158 */ lbu    $t0, 0xE($s0)
/* 015C */ sltiu  $at, $t0, 0x6
/* 0160 */ beql   $at, $zero, .L410
/* 0164 */ lw     $ra, 0x1C($sp)
/* 0168 */ lw     $at, GOT_ro($gp)
/* 016C */ sll    $t0, $t0, 2
/* 0170 */ addu   $at, $at, $t0
/* 0174 */ lw     $t0, %lo(jtbl_508)($at)
/* 0178 */ addu   $t0, $t0, $gp
/* 017C */ jr     $t0
/* 0180 */ nop
.L184:
/* 0184 */ lw     $t9, GOT_func_8001621C($gp)
/* 0188 */ addiu  $a0, $a3, 0x18
/* 018C */ addiu  $a1, $v1, 0x18
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lwc1   $f4, 0x0($s0)
/* 019C */ lw     $gp, 0x18($sp)
/* 01A0 */ c.lt.s $f0, $f4
/* 01A4 */ nop
/* 01A8 */ bc1fl  .L410
/* 01AC */ lw     $ra, 0x1C($sp)
/* 01B0 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 01B4 */ lh     $a0, 0x8($s0)
/* 01B8 */ lw     $a1, 0x28($sp)
/* 01BC */ lw     $t1, 0x0($t1)
/* 01C0 */ addiu  $a2, $zero, -0x1
/* 01C4 */ lw     $t2, 0x0($t1)
/* 01C8 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x18($sp)
/* 01D8 */ addiu  $t3, $zero, 0x1
/* 01DC */ b      .L40C
/* 01E0 */ sb     $t3, 0xD($s0)
.L1E4:
/* 01E4 */ lh     $a0, 0x4($s0)
/* 01E8 */ beql   $a2, $a0, .L410
/* 01EC */ lw     $ra, 0x1C($sp)
/* 01F0 */ lw     $t9, GOT_func_800147EC($gp)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ beqz   $v0, .L40C
/* 0200 */ lw     $gp, 0x18($sp)
/* 0204 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0208 */ lh     $a0, 0x8($s0)
/* 020C */ lw     $a1, 0x28($sp)
/* 0210 */ lw     $t4, 0x0($t4)
/* 0214 */ addiu  $a2, $zero, -0x1
/* 0218 */ lw     $t5, 0x0($t4)
/* 021C */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $gp, 0x18($sp)
/* 022C */ addiu  $t6, $zero, 0x1
/* 0230 */ b      .L40C
/* 0234 */ sb     $t6, 0xD($s0)
.L238:
/* 0238 */ lw     $t9, GOT_func_8001621C($gp)
/* 023C */ addiu  $a0, $a3, 0x18
/* 0240 */ addiu  $a1, $v1, 0x18
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lwc1   $f6, 0x0($s0)
/* 0250 */ lw     $gp, 0x18($sp)
/* 0254 */ addiu  $a2, $zero, -0x1
/* 0258 */ c.lt.s $f0, $f6
/* 025C */ nop
/* 0260 */ bc1fl  .L410
/* 0264 */ lw     $ra, 0x1C($sp)
/* 0268 */ lh     $a0, 0x4($s0)
/* 026C */ beql   $a2, $a0, .L410
/* 0270 */ lw     $ra, 0x1C($sp)
/* 0274 */ lw     $t9, GOT_func_800147EC($gp)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ beqz   $v0, .L40C
/* 0284 */ lw     $gp, 0x18($sp)
/* 0288 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 028C */ lh     $a0, 0x8($s0)
/* 0290 */ lw     $a1, 0x28($sp)
/* 0294 */ lw     $t7, 0x0($t7)
/* 0298 */ addiu  $a2, $zero, -0x1
/* 029C */ lw     $t8, 0x0($t7)
/* 02A0 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x18($sp)
/* 02B0 */ addiu  $t0, $zero, 0x1
/* 02B4 */ b      .L40C
/* 02B8 */ sb     $t0, 0xD($s0)
.L2BC:
/* 02BC */ lw     $t9, GOT_func_8001621C($gp)
/* 02C0 */ addiu  $a0, $a3, 0x18
/* 02C4 */ addiu  $a1, $v1, 0x18
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lwc1   $f8, 0x0($s0)
/* 02D4 */ lw     $gp, 0x18($sp)
/* 02D8 */ addiu  $a2, $zero, -0x1
/* 02DC */ c.lt.s $f0, $f8
/* 02E0 */ nop
/* 02E4 */ bc1fl  .L410
/* 02E8 */ lw     $ra, 0x1C($sp)
/* 02EC */ lh     $a0, 0x4($s0)
/* 02F0 */ beql   $a2, $a0, .L410
/* 02F4 */ lw     $ra, 0x1C($sp)
/* 02F8 */ lw     $t9, GOT_func_800147EC($gp)
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ bnez   $v0, .L40C
/* 0308 */ lw     $gp, 0x18($sp)
/* 030C */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0310 */ lh     $a0, 0x8($s0)
/* 0314 */ lw     $a1, 0x28($sp)
/* 0318 */ lw     $t1, 0x0($t1)
/* 031C */ addiu  $a2, $zero, -0x1
/* 0320 */ lw     $t2, 0x0($t1)
/* 0324 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $gp, 0x18($sp)
/* 0334 */ lh     $a0, 0x4($s0)
/* 0338 */ addiu  $a1, $zero, 0x1
/* 033C */ lw     $t9, GOT_func_80014670($gp)
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x18($sp)
/* 034C */ addiu  $t3, $zero, 0x1
/* 0350 */ b      .L40C
/* 0354 */ sb     $t3, 0xD($s0)
.L358:
/* 0358 */ lh     $a0, 0x4($s0)
/* 035C */ beql   $a2, $a0, .L410
/* 0360 */ lw     $ra, 0x1C($sp)
/* 0364 */ lw     $t9, GOT_func_800147EC($gp)
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ bnez   $v0, .L40C
/* 0374 */ lw     $gp, 0x18($sp)
/* 0378 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 037C */ lh     $a0, 0x8($s0)
/* 0380 */ lw     $a1, 0x28($sp)
/* 0384 */ lw     $t4, 0x0($t4)
/* 0388 */ addiu  $a2, $zero, -0x1
/* 038C */ lw     $t5, 0x0($t4)
/* 0390 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $gp, 0x18($sp)
/* 03A0 */ lh     $a0, 0x4($s0)
/* 03A4 */ addiu  $a1, $zero, 0x1
/* 03A8 */ lw     $t9, GOT_func_80014670($gp)
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ lw     $gp, 0x18($sp)
/* 03B8 */ addiu  $t6, $zero, 0x1
/* 03BC */ b      .L40C
/* 03C0 */ sb     $t6, 0xD($s0)
.L3C4:
/* 03C4 */ lh     $a0, 0x4($s0)
/* 03C8 */ beql   $a2, $a0, .L410
/* 03CC */ lw     $ra, 0x1C($sp)
/* 03D0 */ lw     $t9, GOT_func_800147EC($gp)
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ beqz   $v0, .L40C
/* 03E0 */ lw     $gp, 0x18($sp)
/* 03E4 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 03E8 */ lh     $a0, 0x8($s0)
/* 03EC */ lw     $a1, 0x28($sp)
/* 03F0 */ lw     $t7, 0x0($t7)
/* 03F4 */ addiu  $a2, $zero, -0x1
/* 03F8 */ lw     $t8, 0x0($t7)
/* 03FC */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lw     $gp, 0x18($sp)
.L40C:
/* 040C */ lw     $ra, 0x1C($sp)
.L410:
/* 0410 */ lw     $s0, 0x14($sp)
/* 0414 */ addiu  $sp, $sp, 0x28
/* 0418 */ jr     $ra
/* 041C */ nop

# export 2
glabel WL_seqpoint_update
/* 0420 */ sw     $a0, 0x0($sp)
/* 0424 */ jr     $ra
/* 0428 */ nop

# export 3
glabel WL_seqpoint_print
/* 042C */ lui    $gp, 0x0
/* 0430 */ ori    $gp, $gp, 0x0
/* 0434 */ nop
/* 0438 */ addiu  $sp, $sp, -0x28
/* 043C */ sw     $ra, 0x24($sp)
/* 0440 */ sw     $gp, 0x20($sp)
/* 0444 */ lb     $t6, 0x3F($sp)
/* 0448 */ lw     $t7, 0x38($sp)
/* 044C */ lui    $at, 0x3F80
/* 0450 */ beql   $t6, $zero, .L474
/* 0454 */ lw     $ra, 0x24($sp)
/* 0458 */ lw     $t9, GOT_func_80035000($gp)
/* 045C */ mtc1   $at, $f18
/* 0460 */ sw     $t7, 0x10($sp)
/* 0464 */ jalr   $t9
/* 0468 */ swc1   $f18, 0x14($sp)
/* 046C */ lw     $gp, 0x20($sp)
/* 0470 */ lw     $ra, 0x24($sp)
.L474:
/* 0474 */ addiu  $sp, $sp, 0x28
/* 0478 */ jr     $ra
/* 047C */ nop

# export 4
glabel WL_seqpoint_free
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ sw     $a1, 0x4($sp)
/* 0488 */ jr     $ra
/* 048C */ nop

# export 5
glabel WL_seqpoint_getModelFlags
/* 0490 */ sw     $a0, 0x0($sp)
/* 0494 */ or     $v0, $zero, $zero
/* 0498 */ jr     $ra
/* 049C */ nop

# export 6
glabel WL_seqpoint_getStateSize
/* 04A0 */ sw     $a0, 0x0($sp)
/* 04A4 */ sw     $a1, 0x4($sp)
/* 04A8 */ addiu  $v0, $zero, 0x10
/* 04AC */ jr     $ra
/* 04B0 */ nop

glabel WL_seqpoint_func_4B4
/* 04B4 */ lui    $gp, 0x0
/* 04B8 */ ori    $gp, $gp, 0x0
/* 04BC */ nop
/* 04C0 */ addiu  $sp, $sp, -0x38
/* 04C4 */ sw     $ra, 0x34($sp)
/* 04C8 */ sw     $gp, 0x30($sp)
/* 04CC */ sw     $s5, 0x2C($sp)
/* 04D0 */ sw     $s4, 0x28($sp)
/* 04D4 */ sw     $s3, 0x24($sp)
/* 04D8 */ sw     $s2, 0x20($sp)
/* 04DC */ sw     $s1, 0x1C($sp)
/* 04E0 */ sw     $s0, 0x18($sp)
/* 04E4 */ sw     $a1, 0x3C($sp)
/* 04E8 */ sw     $a2, 0x40($sp)
/* 04EC */ sw     $a3, 0x44($sp)
/* 04F0 */ lw     $t9, GOT_func_80023914($gp)
/* 04F4 */ lw     $s1, 0xB8($a0)
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ lw     $a0, 0x40($sp)
/* 0504 */ lw     $gp, 0x30($sp)
/* 0508 */ addiu  $t6, $zero, -0x1
/* 050C */ lbu    $t7, 0x98($a0)
/* 0510 */ or     $s2, $v0, $zero
/* 0514 */ sh     $t6, 0x7A($a0)
/* 0518 */ beqz   $t7, .L120C
/* 051C */ sb     $zero, 0x62($a0)
/* 0520 */ or     $s0, $a0, $zero
/* 0524 */ addiu  $s5, $zero, 0x3
/* 0528 */ addiu  $s4, $zero, 0x2
/* 052C */ addiu  $s3, $zero, 0x1
/* 0530 */ lhu    $t8, 0x8($s1)
.L534:
/* 0534 */ sltiu  $at, $t8, 0x16
/* 0538 */ beql   $at, $zero, .L11F8
/* 053C */ sb     $zero, 0x8E($s0)
/* 0540 */ lw     $at, GOT_ro($gp)
/* 0544 */ sll    $t8, $t8, 2
/* 0548 */ addu   $at, $at, $t8
/* 054C */ lw     $t8, %lo(jtbl_520)($at)
/* 0550 */ addu   $t8, $t8, $gp
/* 0554 */ jr     $t8
/* 0558 */ nop
.L55C:
/* 055C */ lbu    $v1, 0x8E($s0)
/* 0560 */ beq    $v1, $s4, .L580
/* 0564 */ nop
/* 0568 */ beq    $v1, $s5, .L59C
/* 056C */ addiu  $at, $zero, 0xA
/* 0570 */ beql   $v1, $at, .L5BC
/* 0574 */ lw     $t9, 0x68($s2)
/* 0578 */ b      .L11F8
/* 057C */ sb     $zero, 0x8E($s0)
.L580:
/* 0580 */ lw     $t9, GOT_func_80014670($gp)
/* 0584 */ addiu  $a0, $zero, 0x125
/* 0588 */ addiu  $a1, $zero, 0x1
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ b      .L11F4
/* 0598 */ lw     $gp, 0x30($sp)
.L59C:
/* 059C */ lw     $t9, GOT_func_80014670($gp)
/* 05A0 */ addiu  $a0, $zero, 0x125
/* 05A4 */ or     $a1, $zero, $zero
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ b      .L11F4
/* 05B4 */ lw     $gp, 0x30($sp)
/* 05B8 */ lw     $t9, 0x68($s2)
.L5BC:
/* 05BC */ or     $a0, $s2, $zero
/* 05C0 */ or     $a1, $s3, $zero
/* 05C4 */ lw     $t0, 0x0($t9)
/* 05C8 */ or     $a2, $s3, $zero
/* 05CC */ lw     $t9, 0xA0($t0)
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $gp, 0x30($sp)
/* 05DC */ addiu  $a0, $zero, 0x1FC
/* 05E0 */ addiu  $a1, $zero, 0x1
/* 05E4 */ lw     $t9, GOT_func_80014670($gp)
/* 05E8 */ jalr   $t9
/* 05EC */ nop
/* 05F0 */ b      .L11F4
/* 05F4 */ lw     $gp, 0x30($sp)
.L5F8:
/* 05F8 */ lbu    $v0, 0x8E($s0)
/* 05FC */ beql   $v0, $zero, .L11F8
/* 0600 */ sb     $zero, 0x8E($s0)
/* 0604 */ sb     $v0, 0xC($s1)
/* 0608 */ lbu    $t1, 0x8E($s0)
/* 060C */ bnel   $s3, $t1, .L11F8
/* 0610 */ sb     $zero, 0x8E($s0)
/* 0614 */ lw     $t9, GOT_func_80014670($gp)
/* 0618 */ lh     $a0, 0x4($s1)
/* 061C */ or     $a1, $zero, $zero
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ b      .L11F4
/* 062C */ lw     $gp, 0x30($sp)
.L630:
/* 0630 */ lbu    $v0, 0x8E($s0)
/* 0634 */ beql   $v0, $zero, .L11F8
/* 0638 */ sb     $zero, 0x8E($s0)
/* 063C */ sb     $v0, 0xC($s1)
/* 0640 */ lbu    $t2, 0x8E($s0)
/* 0644 */ bnel   $s3, $t2, .L11F8
/* 0648 */ sb     $zero, 0x8E($s0)
/* 064C */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 0650 */ addiu  $a0, $zero, 0x1D
/* 0654 */ addiu  $a1, $zero, 0x9
/* 0658 */ lw     $t3, 0x0($t3)
/* 065C */ lw     $t4, 0x0($t3)
/* 0660 */ lw     $t9, 0x44($t4)  # gDLL_gameplay[16]
/* 0664 */ jalr   $t9
/* 0668 */ nop
/* 066C */ lw     $gp, 0x30($sp)
/* 0670 */ addiu  $a0, $zero, 0x367
/* 0674 */ addiu  $a1, $zero, 0x1
/* 0678 */ lw     $t9, GOT_func_80014670($gp)
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x30($sp)
/* 0688 */ addiu  $a0, $zero, 0x368
/* 068C */ addiu  $a1, $zero, 0x1
/* 0690 */ lw     $t9, GOT_func_80014670($gp)
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ lw     $gp, 0x30($sp)
/* 06A0 */ addiu  $a0, $zero, 0x366
/* 06A4 */ or     $a1, $zero, $zero
/* 06A8 */ lw     $t9, GOT_func_80014670($gp)
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ b      .L11F4
/* 06B8 */ lw     $gp, 0x30($sp)
.L6BC:
/* 06BC */ lbu    $v0, 0x8E($s0)
/* 06C0 */ beql   $v0, $zero, .L11F8
/* 06C4 */ sb     $zero, 0x8E($s0)
/* 06C8 */ sb     $v0, 0xC($s1)
/* 06CC */ lbu    $v1, 0x8E($s0)
/* 06D0 */ beq    $v1, $s3, .L6F8
/* 06D4 */ nop
/* 06D8 */ beq    $v1, $s4, .L714
/* 06DC */ nop
/* 06E0 */ beq    $v1, $s5, .L730
/* 06E4 */ addiu  $at, $zero, 0x4
/* 06E8 */ beq    $v1, $at, .L74C
/* 06EC */ nop
/* 06F0 */ b      .L11F8
/* 06F4 */ sb     $zero, 0x8E($s0)
.L6F8:
/* 06F8 */ lw     $t9, GOT_func_80014670($gp)
/* 06FC */ addiu  $a0, $zero, 0x1D2
/* 0700 */ addiu  $a1, $zero, 0x1
/* 0704 */ jalr   $t9
/* 0708 */ nop
/* 070C */ b      .L11F4
/* 0710 */ lw     $gp, 0x30($sp)
.L714:
/* 0714 */ lw     $t9, GOT_func_80014670($gp)
/* 0718 */ addiu  $a0, $zero, 0x1D2
/* 071C */ or     $a1, $zero, $zero
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ b      .L11F4
/* 072C */ lw     $gp, 0x30($sp)
.L730:
/* 0730 */ lw     $t9, GOT_func_80014670($gp)
/* 0734 */ addiu  $a0, $zero, 0x227
/* 0738 */ addiu  $a1, $zero, 0x1
/* 073C */ jalr   $t9
/* 0740 */ nop
/* 0744 */ b      .L11F4
/* 0748 */ lw     $gp, 0x30($sp)
.L74C:
/* 074C */ lw     $t9, GOT_func_80014670($gp)
/* 0750 */ addiu  $a0, $zero, 0x227
/* 0754 */ or     $a1, $zero, $zero
/* 0758 */ jalr   $t9
/* 075C */ nop
/* 0760 */ lw     $t5, 0x68($s2)
/* 0764 */ lw     $gp, 0x30($sp)
/* 0768 */ or     $a0, $s2, $zero
/* 076C */ lw     $t6, 0x0($t5)
/* 0770 */ addiu  $a1, $zero, 0x40
/* 0774 */ or     $a2, $zero, $zero
/* 0778 */ lw     $t9, 0xA0($t6)
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ lw     $gp, 0x30($sp)
/* 0788 */ addiu  $a0, $zero, 0x222
/* 078C */ addiu  $a1, $zero, 0x1
/* 0790 */ lw     $t9, GOT_func_80014670($gp)
/* 0794 */ jalr   $t9
/* 0798 */ nop
/* 079C */ b      .L11F4
/* 07A0 */ lw     $gp, 0x30($sp)
.L7A4:
/* 07A4 */ lbu    $v0, 0x8E($s0)
/* 07A8 */ beql   $v0, $zero, .L7B8
/* 07AC */ lbu    $v1, 0xC($s1)
/* 07B0 */ sb     $v0, 0xC($s1)
/* 07B4 */ lbu    $v1, 0xC($s1)
.L7B8:
/* 07B8 */ beq    $v1, $s3, .L7D0
/* 07BC */ nop
/* 07C0 */ beq    $v1, $s4, .L7E8
/* 07C4 */ nop
/* 07C8 */ b      .L11F8
/* 07CC */ sb     $zero, 0x8E($s0)
.L7D0:
/* 07D0 */ lw     $t9, GOT_func_80060B20($gp)
/* 07D4 */ lw     $a0, GOT_ro($gp)
/* 07D8 */ jalr   $t9
/* 07DC */ addiu  $a0, $a0, %lo(ro_14)
/* 07E0 */ b      .L11F4
/* 07E4 */ lw     $gp, 0x30($sp)
.L7E8:
/* 07E8 */ lw     $t9, GOT_func_80060B20($gp)
/* 07EC */ lw     $a0, GOT_ro($gp)
/* 07F0 */ jalr   $t9
/* 07F4 */ addiu  $a0, $a0, %lo(ro_28)
/* 07F8 */ b      .L11F4
/* 07FC */ lw     $gp, 0x30($sp)
.L800:
/* 0800 */ lbu    $v0, 0x8E($s0)
/* 0804 */ beql   $v0, $zero, .L11F8
/* 0808 */ sb     $zero, 0x8E($s0)
/* 080C */ sb     $v0, 0xC($s1)
/* 0810 */ lbu    $v1, 0x8E($s0)
/* 0814 */ beq    $v1, $s3, .L83C
/* 0818 */ nop
/* 081C */ beq    $v1, $s4, .L858
/* 0820 */ nop
/* 0824 */ beq    $v1, $s5, .L874
/* 0828 */ addiu  $at, $zero, 0x4
/* 082C */ beq    $v1, $at, .L890
/* 0830 */ nop
/* 0834 */ b      .L11F8
/* 0838 */ sb     $zero, 0x8E($s0)
.L83C:
/* 083C */ lw     $t9, GOT_func_80014670($gp)
/* 0840 */ addiu  $a0, $zero, 0x1CF
/* 0844 */ addiu  $a1, $zero, 0x1
/* 0848 */ jalr   $t9
/* 084C */ nop
/* 0850 */ b      .L11F4
/* 0854 */ lw     $gp, 0x30($sp)
.L858:
/* 0858 */ lw     $t9, GOT_func_80014670($gp)
/* 085C */ addiu  $a0, $zero, 0x1CF
/* 0860 */ or     $a1, $zero, $zero
/* 0864 */ jalr   $t9
/* 0868 */ nop
/* 086C */ b      .L11F4
/* 0870 */ lw     $gp, 0x30($sp)
.L874:
/* 0874 */ lw     $t9, GOT_func_80014670($gp)
/* 0878 */ addiu  $a0, $zero, 0x227
/* 087C */ addiu  $a1, $zero, 0x1
/* 0880 */ jalr   $t9
/* 0884 */ nop
/* 0888 */ b      .L11F4
/* 088C */ lw     $gp, 0x30($sp)
.L890:
/* 0890 */ lw     $t9, GOT_func_80014670($gp)
/* 0894 */ addiu  $a0, $zero, 0x227
/* 0898 */ or     $a1, $zero, $zero
/* 089C */ jalr   $t9
/* 08A0 */ nop
/* 08A4 */ lw     $gp, 0x30($sp)
/* 08A8 */ addiu  $a0, $zero, 0x221
/* 08AC */ addiu  $a1, $zero, 0x1
/* 08B0 */ lw     $t9, GOT_func_80014670($gp)
/* 08B4 */ jalr   $t9
/* 08B8 */ nop
/* 08BC */ lw     $t7, 0x68($s2)
/* 08C0 */ lw     $gp, 0x30($sp)
/* 08C4 */ or     $a0, $s2, $zero
/* 08C8 */ lw     $t8, 0x0($t7)
/* 08CC */ addiu  $a1, $zero, 0x20
/* 08D0 */ or     $a2, $zero, $zero
/* 08D4 */ lw     $t9, 0xA0($t8)
/* 08D8 */ jalr   $t9
/* 08DC */ nop
/* 08E0 */ lw     $gp, 0x30($sp)
/* 08E4 */ addiu  $a0, $zero, 0x31D
/* 08E8 */ addiu  $a1, $zero, 0x1
/* 08EC */ lw     $t9, GOT_func_80014670($gp)
/* 08F0 */ jalr   $t9
/* 08F4 */ nop
/* 08F8 */ lw     $gp, 0x30($sp)
/* 08FC */ addiu  $a0, $zero, 0x31E
/* 0900 */ addiu  $a1, $zero, 0x1
/* 0904 */ lw     $t9, GOT_func_80014670($gp)
/* 0908 */ jalr   $t9
/* 090C */ nop
/* 0910 */ lw     $gp, 0x30($sp)
/* 0914 */ addiu  $a0, $zero, 0x31C
/* 0918 */ addiu  $a1, $zero, 0x1
/* 091C */ lw     $t9, GOT_func_80014670($gp)
/* 0920 */ jalr   $t9
/* 0924 */ nop
/* 0928 */ b      .L11F4
/* 092C */ lw     $gp, 0x30($sp)
.L930:
/* 0930 */ lbu    $v0, 0x8E($s0)
/* 0934 */ beql   $v0, $zero, .L11F8
/* 0938 */ sb     $zero, 0x8E($s0)
/* 093C */ sb     $v0, 0xC($s1)
/* 0940 */ lbu    $v1, 0x8E($s0)
/* 0944 */ beq    $v1, $s3, .L96C
/* 0948 */ nop
/* 094C */ beq    $v1, $s4, .L988
/* 0950 */ nop
/* 0954 */ beq    $v1, $s5, .L9A4
/* 0958 */ addiu  $at, $zero, 0x4
/* 095C */ beq    $v1, $at, .L9C0
/* 0960 */ nop
/* 0964 */ b      .L11F8
/* 0968 */ sb     $zero, 0x8E($s0)
.L96C:
/* 096C */ lw     $t9, GOT_func_80014670($gp)
/* 0970 */ addiu  $a0, $zero, 0x125
/* 0974 */ addiu  $a1, $zero, 0x1
/* 0978 */ jalr   $t9
/* 097C */ nop
/* 0980 */ b      .L11F4
/* 0984 */ lw     $gp, 0x30($sp)
.L988:
/* 0988 */ lw     $t9, GOT_func_80014670($gp)
/* 098C */ addiu  $a0, $zero, 0x125
/* 0990 */ or     $a1, $zero, $zero
/* 0994 */ jalr   $t9
/* 0998 */ nop
/* 099C */ b      .L11F4
/* 09A0 */ lw     $gp, 0x30($sp)
.L9A4:
/* 09A4 */ lw     $t9, GOT_func_80014670($gp)
/* 09A8 */ addiu  $a0, $zero, 0x227
/* 09AC */ addiu  $a1, $zero, 0x1
/* 09B0 */ jalr   $t9
/* 09B4 */ nop
/* 09B8 */ b      .L11F4
/* 09BC */ lw     $gp, 0x30($sp)
.L9C0:
/* 09C0 */ lw     $t9, GOT_func_80014670($gp)
/* 09C4 */ addiu  $a0, $zero, 0x227
/* 09C8 */ or     $a1, $zero, $zero
/* 09CC */ jalr   $t9
/* 09D0 */ nop
/* 09D4 */ lw     $gp, 0x30($sp)
/* 09D8 */ addiu  $a0, $zero, 0x21F
/* 09DC */ addiu  $a1, $zero, 0x1
/* 09E0 */ lw     $t9, GOT_func_80014670($gp)
/* 09E4 */ jalr   $t9
/* 09E8 */ nop
/* 09EC */ lw     $t0, 0x68($s2)
/* 09F0 */ lw     $gp, 0x30($sp)
/* 09F4 */ or     $a0, $s2, $zero
/* 09F8 */ lw     $t1, 0x0($t0)
/* 09FC */ or     $a1, $s4, $zero
/* 0A00 */ or     $a2, $zero, $zero
/* 0A04 */ lw     $t9, 0xA0($t1)
/* 0A08 */ jalr   $t9
/* 0A0C */ nop
/* 0A10 */ lw     $gp, 0x30($sp)
/* 0A14 */ addiu  $a0, $zero, 0x231
/* 0A18 */ addiu  $a1, $zero, 0x1
/* 0A1C */ lw     $t9, GOT_func_80014670($gp)
/* 0A20 */ jalr   $t9
/* 0A24 */ nop
/* 0A28 */ lw     $gp, 0x30($sp)
/* 0A2C */ addiu  $a0, $zero, 0x232
/* 0A30 */ addiu  $a1, $zero, 0x1
/* 0A34 */ lw     $t9, GOT_func_80014670($gp)
/* 0A38 */ jalr   $t9
/* 0A3C */ nop
/* 0A40 */ lw     $gp, 0x30($sp)
/* 0A44 */ addiu  $a0, $zero, 0x316
/* 0A48 */ addiu  $a1, $zero, 0x1
/* 0A4C */ lw     $t9, GOT_func_80014670($gp)
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ b      .L11F4
/* 0A5C */ lw     $gp, 0x30($sp)
.LA60:
/* 0A60 */ lbu    $v0, 0x8E($s0)
/* 0A64 */ beql   $v0, $zero, .L11F8
/* 0A68 */ sb     $zero, 0x8E($s0)
/* 0A6C */ sb     $v0, 0xC($s1)
/* 0A70 */ lbu    $t2, 0x8E($s0)
/* 0A74 */ addiu  $t3, $t2, -0x1
/* 0A78 */ sltiu  $at, $t3, 0x5
/* 0A7C */ beql   $at, $zero, .L11F8
/* 0A80 */ sb     $zero, 0x8E($s0)
/* 0A84 */ lw     $at, GOT_ro($gp)
/* 0A88 */ sll    $t3, $t3, 2
/* 0A8C */ addu   $at, $at, $t3
/* 0A90 */ lw     $t3, %lo(jtbl_578)($at)
/* 0A94 */ addu   $t3, $t3, $gp
/* 0A98 */ jr     $t3
/* 0A9C */ nop
.LAA0:
/* 0AA0 */ lw     $t9, GOT_func_80014670($gp)
/* 0AA4 */ addiu  $a0, $zero, 0x125
/* 0AA8 */ addiu  $a1, $zero, 0x1
/* 0AAC */ jalr   $t9
/* 0AB0 */ nop
/* 0AB4 */ b      .L11F4
/* 0AB8 */ lw     $gp, 0x30($sp)
.LABC:
/* 0ABC */ lw     $t9, GOT_func_80014670($gp)
/* 0AC0 */ addiu  $a0, $zero, 0x125
/* 0AC4 */ or     $a1, $zero, $zero
/* 0AC8 */ jalr   $t9
/* 0ACC */ nop
/* 0AD0 */ b      .L11F4
/* 0AD4 */ lw     $gp, 0x30($sp)
.LAD8:
/* 0AD8 */ lw     $t9, GOT_func_80014670($gp)
/* 0ADC */ addiu  $a0, $zero, 0x227
/* 0AE0 */ addiu  $a1, $zero, 0x1
/* 0AE4 */ jalr   $t9
/* 0AE8 */ nop
/* 0AEC */ b      .L11F4
/* 0AF0 */ lw     $gp, 0x30($sp)
.LAF4:
/* 0AF4 */ lw     $t9, GOT_func_80014670($gp)
/* 0AF8 */ addiu  $a0, $zero, 0x21B
/* 0AFC */ addiu  $a1, $zero, 0x1
/* 0B00 */ jalr   $t9
/* 0B04 */ nop
/* 0B08 */ b      .L11F4
/* 0B0C */ lw     $gp, 0x30($sp)
.LB10:
/* 0B10 */ lw     $t9, GOT_func_80014670($gp)
/* 0B14 */ addiu  $a0, $zero, 0x227
/* 0B18 */ or     $a1, $zero, $zero
/* 0B1C */ jalr   $t9
/* 0B20 */ nop
/* 0B24 */ lw     $gp, 0x30($sp)
/* 0B28 */ addiu  $a0, $zero, 0x21B
/* 0B2C */ addiu  $a1, $zero, 0x1
/* 0B30 */ lw     $t9, GOT_func_80014670($gp)
/* 0B34 */ jalr   $t9
/* 0B38 */ nop
/* 0B3C */ lw     $t4, 0x68($s2)
/* 0B40 */ lw     $gp, 0x30($sp)
/* 0B44 */ or     $a0, $s2, $zero
/* 0B48 */ lw     $t5, 0x0($t4)
/* 0B4C */ or     $a1, $s3, $zero
/* 0B50 */ or     $a2, $zero, $zero
/* 0B54 */ lw     $t9, 0xA0($t5)
/* 0B58 */ jalr   $t9
/* 0B5C */ nop
/* 0B60 */ lw     $gp, 0x30($sp)
/* 0B64 */ addiu  $a0, $zero, 0x231
/* 0B68 */ addiu  $a1, $zero, 0x1
/* 0B6C */ lw     $t9, GOT_func_80014670($gp)
/* 0B70 */ jalr   $t9
/* 0B74 */ nop
/* 0B78 */ lw     $gp, 0x30($sp)
/* 0B7C */ addiu  $a0, $zero, 0x232
/* 0B80 */ addiu  $a1, $zero, 0x1
/* 0B84 */ lw     $t9, GOT_func_80014670($gp)
/* 0B88 */ jalr   $t9
/* 0B8C */ nop
/* 0B90 */ lw     $gp, 0x30($sp)
/* 0B94 */ addiu  $a0, $zero, 0x277
/* 0B98 */ addiu  $a1, $zero, 0x1
/* 0B9C */ lw     $t9, GOT_func_80014670($gp)
/* 0BA0 */ jalr   $t9
/* 0BA4 */ nop
/* 0BA8 */ b      .L11F4
/* 0BAC */ lw     $gp, 0x30($sp)
.LBB0:
/* 0BB0 */ lbu    $v0, 0x8E($s0)
/* 0BB4 */ beql   $v0, $zero, .L11F8
/* 0BB8 */ sb     $zero, 0x8E($s0)
/* 0BBC */ sb     $v0, 0xC($s1)
/* 0BC0 */ lbu    $v1, 0x8E($s0)
/* 0BC4 */ beq    $v1, $s3, .LBEC
/* 0BC8 */ nop
/* 0BCC */ beq    $v1, $s4, .LC08
/* 0BD0 */ nop
/* 0BD4 */ beq    $v1, $s5, .LC24
/* 0BD8 */ addiu  $at, $zero, 0x4
/* 0BDC */ beq    $v1, $at, .LC40
/* 0BE0 */ nop
/* 0BE4 */ b      .L11F8
/* 0BE8 */ sb     $zero, 0x8E($s0)
.LBEC:
/* 0BEC */ lw     $t9, GOT_func_80014670($gp)
/* 0BF0 */ addiu  $a0, $zero, 0x12B
/* 0BF4 */ addiu  $a1, $zero, 0x1
/* 0BF8 */ jalr   $t9
/* 0BFC */ nop
/* 0C00 */ b      .L11F4
/* 0C04 */ lw     $gp, 0x30($sp)
.LC08:
/* 0C08 */ lw     $t9, GOT_func_80014670($gp)
/* 0C0C */ addiu  $a0, $zero, 0x12B
/* 0C10 */ or     $a1, $zero, $zero
/* 0C14 */ jalr   $t9
/* 0C18 */ nop
/* 0C1C */ b      .L11F4
/* 0C20 */ lw     $gp, 0x30($sp)
.LC24:
/* 0C24 */ lw     $t9, GOT_func_80014670($gp)
/* 0C28 */ addiu  $a0, $zero, 0x227
/* 0C2C */ addiu  $a1, $zero, 0x1
/* 0C30 */ jalr   $t9
/* 0C34 */ nop
/* 0C38 */ b      .L11F4
/* 0C3C */ lw     $gp, 0x30($sp)
.LC40:
/* 0C40 */ lw     $t9, GOT_func_80014670($gp)
/* 0C44 */ addiu  $a0, $zero, 0x227
/* 0C48 */ or     $a1, $zero, $zero
/* 0C4C */ jalr   $t9
/* 0C50 */ nop
/* 0C54 */ lw     $gp, 0x30($sp)
/* 0C58 */ addiu  $a0, $zero, 0x21C
/* 0C5C */ addiu  $a1, $zero, 0x1
/* 0C60 */ lw     $t9, GOT_func_80014670($gp)
/* 0C64 */ jalr   $t9
/* 0C68 */ nop
/* 0C6C */ lw     $t6, 0x68($s2)
/* 0C70 */ lw     $gp, 0x30($sp)
/* 0C74 */ or     $a0, $s2, $zero
/* 0C78 */ lw     $t7, 0x0($t6)
/* 0C7C */ addiu  $a1, $zero, 0x4
/* 0C80 */ or     $a2, $zero, $zero
/* 0C84 */ lw     $t9, 0xA0($t7)
/* 0C88 */ jalr   $t9
/* 0C8C */ nop
/* 0C90 */ lw     $gp, 0x30($sp)
/* 0C94 */ addiu  $a0, $zero, 0x231
/* 0C98 */ addiu  $a1, $zero, 0x1
/* 0C9C */ lw     $t9, GOT_func_80014670($gp)
/* 0CA0 */ jalr   $t9
/* 0CA4 */ nop
/* 0CA8 */ lw     $gp, 0x30($sp)
/* 0CAC */ addiu  $a0, $zero, 0x232
/* 0CB0 */ addiu  $a1, $zero, 0x1
/* 0CB4 */ lw     $t9, GOT_func_80014670($gp)
/* 0CB8 */ jalr   $t9
/* 0CBC */ nop
/* 0CC0 */ lw     $gp, 0x30($sp)
/* 0CC4 */ addiu  $a0, $zero, 0x317
/* 0CC8 */ addiu  $a1, $zero, 0x1
/* 0CCC */ lw     $t9, GOT_func_80014670($gp)
/* 0CD0 */ jalr   $t9
/* 0CD4 */ nop
/* 0CD8 */ b      .L11F4
/* 0CDC */ lw     $gp, 0x30($sp)
.LCE0:
/* 0CE0 */ lbu    $v0, 0x8E($s0)
/* 0CE4 */ beql   $v0, $zero, .L11F8
/* 0CE8 */ sb     $zero, 0x8E($s0)
/* 0CEC */ sb     $v0, 0xC($s1)
/* 0CF0 */ lbu    $v1, 0x8E($s0)
/* 0CF4 */ beq    $v1, $s3, .LD1C
/* 0CF8 */ nop
/* 0CFC */ beq    $v1, $s4, .LD38
/* 0D00 */ nop
/* 0D04 */ beq    $v1, $s5, .LD54
/* 0D08 */ addiu  $at, $zero, 0x4
/* 0D0C */ beq    $v1, $at, .LD70
/* 0D10 */ nop
/* 0D14 */ b      .L11F8
/* 0D18 */ sb     $zero, 0x8E($s0)
.LD1C:
/* 0D1C */ lw     $t9, GOT_func_80014670($gp)
/* 0D20 */ addiu  $a0, $zero, 0x143
/* 0D24 */ addiu  $a1, $zero, 0x1
/* 0D28 */ jalr   $t9
/* 0D2C */ nop
/* 0D30 */ b      .L11F4
/* 0D34 */ lw     $gp, 0x30($sp)
.LD38:
/* 0D38 */ lw     $t9, GOT_func_80014670($gp)
/* 0D3C */ addiu  $a0, $zero, 0x143
/* 0D40 */ or     $a1, $zero, $zero
/* 0D44 */ jalr   $t9
/* 0D48 */ nop
/* 0D4C */ b      .L11F4
/* 0D50 */ lw     $gp, 0x30($sp)
.LD54:
/* 0D54 */ lw     $t9, GOT_func_80014670($gp)
/* 0D58 */ addiu  $a0, $zero, 0x227
/* 0D5C */ addiu  $a1, $zero, 0x1
/* 0D60 */ jalr   $t9
/* 0D64 */ nop
/* 0D68 */ b      .L11F4
/* 0D6C */ lw     $gp, 0x30($sp)
.LD70:
/* 0D70 */ lw     $t9, GOT_func_80014670($gp)
/* 0D74 */ addiu  $a0, $zero, 0x227
/* 0D78 */ or     $a1, $zero, $zero
/* 0D7C */ jalr   $t9
/* 0D80 */ nop
/* 0D84 */ lw     $gp, 0x30($sp)
/* 0D88 */ addiu  $a0, $zero, 0x21D
/* 0D8C */ addiu  $a1, $zero, 0x1
/* 0D90 */ lw     $t9, GOT_func_80014670($gp)
/* 0D94 */ jalr   $t9
/* 0D98 */ nop
/* 0D9C */ lw     $t8, 0x68($s2)
/* 0DA0 */ lw     $gp, 0x30($sp)
/* 0DA4 */ or     $a0, $s2, $zero
/* 0DA8 */ lw     $t0, 0x0($t8)
/* 0DAC */ addiu  $a1, $zero, 0x8
/* 0DB0 */ or     $a2, $zero, $zero
/* 0DB4 */ lw     $t9, 0xA0($t0)
/* 0DB8 */ jalr   $t9
/* 0DBC */ nop
/* 0DC0 */ lw     $gp, 0x30($sp)
/* 0DC4 */ addiu  $a0, $zero, 0x2F5
/* 0DC8 */ addiu  $a1, $zero, 0x1
/* 0DCC */ lw     $t9, GOT_func_80014670($gp)
/* 0DD0 */ jalr   $t9
/* 0DD4 */ nop
/* 0DD8 */ lw     $gp, 0x30($sp)
/* 0DDC */ addiu  $a0, $zero, 0x2F6
/* 0DE0 */ addiu  $a1, $zero, 0x1
/* 0DE4 */ lw     $t9, GOT_func_80014670($gp)
/* 0DE8 */ jalr   $t9
/* 0DEC */ nop
/* 0DF0 */ lw     $gp, 0x30($sp)
/* 0DF4 */ addiu  $a0, $zero, 0x318
/* 0DF8 */ addiu  $a1, $zero, 0x1
/* 0DFC */ lw     $t9, GOT_func_80014670($gp)
/* 0E00 */ jalr   $t9
/* 0E04 */ nop
/* 0E08 */ b      .L11F4
/* 0E0C */ lw     $gp, 0x30($sp)
.LE10:
/* 0E10 */ lbu    $v0, 0x8E($s0)
/* 0E14 */ beql   $v0, $zero, .L11F8
/* 0E18 */ sb     $zero, 0x8E($s0)
/* 0E1C */ b      .L11F4
/* 0E20 */ sb     $v0, 0xC($s1)
.LE24:
/* 0E24 */ lbu    $v0, 0x8E($s0)
/* 0E28 */ beql   $v0, $zero, .LE38
/* 0E2C */ lbu    $v1, 0xC($s1)
/* 0E30 */ sb     $v0, 0xC($s1)
/* 0E34 */ lbu    $v1, 0xC($s1)
.LE38:
/* 0E38 */ beq    $v1, $s3, .LE58
/* 0E3C */ nop
/* 0E40 */ beq    $v1, $s4, .LE70
/* 0E44 */ nop
/* 0E48 */ beq    $v1, $s5, .LE88
/* 0E4C */ nop
/* 0E50 */ b      .L11F8
/* 0E54 */ sb     $zero, 0x8E($s0)
.LE58:
/* 0E58 */ lw     $t9, GOT_func_80060B20($gp)
/* 0E5C */ lw     $a0, GOT_ro($gp)
/* 0E60 */ jalr   $t9
/* 0E64 */ addiu  $a0, $a0, %lo(ro_4C)
/* 0E68 */ b      .L11F4
/* 0E6C */ lw     $gp, 0x30($sp)
.LE70:
/* 0E70 */ lw     $t9, GOT_func_80060B20($gp)
/* 0E74 */ lw     $a0, GOT_ro($gp)
/* 0E78 */ jalr   $t9
/* 0E7C */ addiu  $a0, $a0, %lo(ro_6C)
/* 0E80 */ b      .L11F4
/* 0E84 */ lw     $gp, 0x30($sp)
.LE88:
/* 0E88 */ lw     $t9, GOT_func_80060B20($gp)
/* 0E8C */ lw     $a0, GOT_ro($gp)
/* 0E90 */ jalr   $t9
/* 0E94 */ addiu  $a0, $a0, %lo(ro_90)
/* 0E98 */ lw     $gp, 0x30($sp)
/* 0E9C */ lw     $t9, GOT_func_80060B20($gp)
/* 0EA0 */ lw     $a0, GOT_ro($gp)
/* 0EA4 */ jalr   $t9
/* 0EA8 */ addiu  $a0, $a0, %lo(ro_AC)
/* 0EAC */ b      .L11F4
/* 0EB0 */ lw     $gp, 0x30($sp)
.LEB4:
/* 0EB4 */ lbu    $v0, 0x8E($s0)
/* 0EB8 */ beql   $v0, $zero, .LEC8
/* 0EBC */ lbu    $t1, 0xC($s1)
/* 0EC0 */ sb     $v0, 0xC($s1)
/* 0EC4 */ lbu    $t1, 0xC($s1)
.LEC8:
/* 0EC8 */ addiu  $t2, $t1, -0x1
/* 0ECC */ sltiu  $at, $t2, 0x6
/* 0ED0 */ beql   $at, $zero, .L11F8
/* 0ED4 */ sb     $zero, 0x8E($s0)
/* 0ED8 */ lw     $at, GOT_ro($gp)
/* 0EDC */ sll    $t2, $t2, 2
/* 0EE0 */ addu   $at, $at, $t2
/* 0EE4 */ lw     $t2, %lo(jtbl_58C)($at)
/* 0EE8 */ addu   $t2, $t2, $gp
/* 0EEC */ jr     $t2
/* 0EF0 */ nop
.LEF4:
/* 0EF4 */ lw     $t9, GOT_func_80060B20($gp)
/* 0EF8 */ lw     $a0, GOT_ro($gp)
/* 0EFC */ jalr   $t9
/* 0F00 */ addiu  $a0, $a0, %lo(ro_C0)
/* 0F04 */ b      .L11F4
/* 0F08 */ lw     $gp, 0x30($sp)
.LF0C:
/* 0F0C */ lw     $t9, GOT_func_80060B20($gp)
/* 0F10 */ lw     $a0, GOT_ro($gp)
/* 0F14 */ jalr   $t9
/* 0F18 */ addiu  $a0, $a0, %lo(ro_DC)
/* 0F1C */ b      .L11F4
/* 0F20 */ lw     $gp, 0x30($sp)
.LF24:
/* 0F24 */ lw     $t9, GOT_func_80060B20($gp)
/* 0F28 */ lw     $a0, GOT_ro($gp)
/* 0F2C */ jalr   $t9
/* 0F30 */ addiu  $a0, $a0, %lo(ro_100)
/* 0F34 */ lw     $gp, 0x30($sp)
/* 0F38 */ lw     $t9, GOT_func_80060B20($gp)
/* 0F3C */ lw     $a0, GOT_ro($gp)
/* 0F40 */ jalr   $t9
/* 0F44 */ addiu  $a0, $a0, %lo(ro_12C)
/* 0F48 */ lw     $gp, 0x30($sp)
/* 0F4C */ lw     $t9, GOT_func_80060B20($gp)
/* 0F50 */ lw     $a0, GOT_ro($gp)
/* 0F54 */ jalr   $t9
/* 0F58 */ addiu  $a0, $a0, %lo(ro_150)
/* 0F5C */ b      .L11F4
/* 0F60 */ lw     $gp, 0x30($sp)
.LF64:
/* 0F64 */ lw     $t9, GOT_func_80060B20($gp)
/* 0F68 */ lw     $a0, GOT_ro($gp)
/* 0F6C */ jalr   $t9
/* 0F70 */ addiu  $a0, $a0, %lo(ro_174)
/* 0F74 */ b      .L11F4
/* 0F78 */ lw     $gp, 0x30($sp)
.LF7C:
/* 0F7C */ lw     $t9, GOT_func_80060B20($gp)
/* 0F80 */ lw     $a0, GOT_ro($gp)
/* 0F84 */ jalr   $t9
/* 0F88 */ addiu  $a0, $a0, %lo(ro_198)
/* 0F8C */ lw     $gp, 0x30($sp)
/* 0F90 */ lw     $t9, GOT_func_80060B20($gp)
/* 0F94 */ lw     $a0, GOT_ro($gp)
/* 0F98 */ jalr   $t9
/* 0F9C */ addiu  $a0, $a0, %lo(ro_1AC)
/* 0FA0 */ b      .L11F4
/* 0FA4 */ lw     $gp, 0x30($sp)
.LFA8:
/* 0FA8 */ lw     $t9, GOT_func_80060B20($gp)
/* 0FAC */ lw     $a0, GOT_ro($gp)
/* 0FB0 */ jalr   $t9
/* 0FB4 */ addiu  $a0, $a0, %lo(ro_1D0)
/* 0FB8 */ lw     $gp, 0x30($sp)
/* 0FBC */ lw     $t9, GOT_func_80060B20($gp)
/* 0FC0 */ lw     $a0, GOT_ro($gp)
/* 0FC4 */ jalr   $t9
/* 0FC8 */ addiu  $a0, $a0, %lo(ro_1F0)
/* 0FCC */ b      .L11F4
/* 0FD0 */ lw     $gp, 0x30($sp)
.LFD4:
/* 0FD4 */ lbu    $v0, 0x8E($s0)
/* 0FD8 */ beql   $v0, $zero, .LFE8
/* 0FDC */ lbu    $v1, 0xC($s1)
/* 0FE0 */ sb     $v0, 0xC($s1)
/* 0FE4 */ lbu    $v1, 0xC($s1)
.LFE8:
/* 0FE8 */ beq    $v1, $s3, .L1000
/* 0FEC */ nop
/* 0FF0 */ beq    $v1, $s4, .L1018
/* 0FF4 */ nop
/* 0FF8 */ b      .L11F8
/* 0FFC */ sb     $zero, 0x8E($s0)
.L1000:
/* 1000 */ lw     $t9, GOT_func_80060B20($gp)
/* 1004 */ lw     $a0, GOT_ro($gp)
/* 1008 */ jalr   $t9
/* 100C */ addiu  $a0, $a0, %lo(ro_21C)
/* 1010 */ b      .L11F4
/* 1014 */ lw     $gp, 0x30($sp)
.L1018:
/* 1018 */ lw     $t9, GOT_func_80060B20($gp)
/* 101C */ lw     $a0, GOT_ro($gp)
/* 1020 */ jalr   $t9
/* 1024 */ addiu  $a0, $a0, %lo(ro_240)
/* 1028 */ lw     $gp, 0x30($sp)
/* 102C */ lw     $t9, GOT_func_80060B20($gp)
/* 1030 */ lw     $a0, GOT_ro($gp)
/* 1034 */ jalr   $t9
/* 1038 */ addiu  $a0, $a0, %lo(ro_274)
/* 103C */ b      .L11F4
/* 1040 */ lw     $gp, 0x30($sp)
.L1044:
/* 1044 */ lbu    $v0, 0x8E($s0)
/* 1048 */ beql   $v0, $zero, .L1058
/* 104C */ lbu    $t3, 0xC($s1)
/* 1050 */ sb     $v0, 0xC($s1)
/* 1054 */ lbu    $t3, 0xC($s1)
.L1058:
/* 1058 */ addiu  $t4, $t3, -0x1
/* 105C */ sltiu  $at, $t4, 0x8
/* 1060 */ beql   $at, $zero, .L11F8
/* 1064 */ sb     $zero, 0x8E($s0)
/* 1068 */ lw     $at, GOT_ro($gp)
/* 106C */ sll    $t4, $t4, 2
/* 1070 */ addu   $at, $at, $t4
/* 1074 */ lw     $t4, %lo(jtbl_5A4)($at)
/* 1078 */ addu   $t4, $t4, $gp
/* 107C */ jr     $t4
/* 1080 */ nop
.L1084:
/* 1084 */ lw     $t9, GOT_func_80060B20($gp)
/* 1088 */ lw     $a0, GOT_ro($gp)
/* 108C */ jalr   $t9
/* 1090 */ addiu  $a0, $a0, %lo(ro_290)
/* 1094 */ b      .L11F4
/* 1098 */ lw     $gp, 0x30($sp)
.L109C:
/* 109C */ lw     $t9, GOT_func_80060B20($gp)
/* 10A0 */ lw     $a0, GOT_ro($gp)
/* 10A4 */ jalr   $t9
/* 10A8 */ addiu  $a0, $a0, %lo(ro_2B4)
/* 10AC */ lw     $gp, 0x30($sp)
/* 10B0 */ lw     $t9, GOT_func_80060B20($gp)
/* 10B4 */ lw     $a0, GOT_ro($gp)
/* 10B8 */ jalr   $t9
/* 10BC */ addiu  $a0, $a0, %lo(ro_2D0)
/* 10C0 */ lw     $gp, 0x30($sp)
/* 10C4 */ lw     $t9, GOT_func_80060B20($gp)
/* 10C8 */ lw     $a0, GOT_ro($gp)
/* 10CC */ jalr   $t9
/* 10D0 */ addiu  $a0, $a0, %lo(ro_2F8)
/* 10D4 */ lw     $gp, 0x30($sp)
/* 10D8 */ lw     $t9, GOT_func_80060B20($gp)
/* 10DC */ lw     $a0, GOT_ro($gp)
/* 10E0 */ jalr   $t9
/* 10E4 */ addiu  $a0, $a0, %lo(ro_31C)
/* 10E8 */ lw     $gp, 0x30($sp)
/* 10EC */ lw     $t9, GOT_func_80060B20($gp)
/* 10F0 */ lw     $a0, GOT_ro($gp)
/* 10F4 */ jalr   $t9
/* 10F8 */ addiu  $a0, $a0, %lo(ro_348)
/* 10FC */ b      .L11F4
/* 1100 */ lw     $gp, 0x30($sp)
.L1104:
/* 1104 */ lw     $t9, GOT_func_80060B20($gp)
/* 1108 */ lw     $a0, GOT_ro($gp)
/* 110C */ jalr   $t9
/* 1110 */ addiu  $a0, $a0, %lo(ro_378)
/* 1114 */ lw     $gp, 0x30($sp)
/* 1118 */ lw     $t9, GOT_func_80060B20($gp)
/* 111C */ lw     $a0, GOT_ro($gp)
/* 1120 */ jalr   $t9
/* 1124 */ addiu  $a0, $a0, %lo(ro_39C)
/* 1128 */ b      .L11F4
/* 112C */ lw     $gp, 0x30($sp)
.L1130:
/* 1130 */ lw     $t9, GOT_func_80060B20($gp)
/* 1134 */ lw     $a0, GOT_ro($gp)
/* 1138 */ jalr   $t9
/* 113C */ addiu  $a0, $a0, %lo(ro_3C0)
/* 1140 */ b      .L11F4
/* 1144 */ lw     $gp, 0x30($sp)
.L1148:
/* 1148 */ lw     $t9, GOT_func_80060B20($gp)
/* 114C */ lw     $a0, GOT_ro($gp)
/* 1150 */ jalr   $t9
/* 1154 */ addiu  $a0, $a0, %lo(ro_3E4)
/* 1158 */ lw     $gp, 0x30($sp)
/* 115C */ lw     $t9, GOT_func_80060B20($gp)
/* 1160 */ lw     $a0, GOT_ro($gp)
/* 1164 */ jalr   $t9
/* 1168 */ addiu  $a0, $a0, %lo(ro_410)
/* 116C */ b      .L11F4
/* 1170 */ lw     $gp, 0x30($sp)
.L1174:
/* 1174 */ lw     $t9, GOT_func_80060B20($gp)
/* 1178 */ lw     $a0, GOT_ro($gp)
/* 117C */ jalr   $t9
/* 1180 */ addiu  $a0, $a0, %lo(ro_434)
/* 1184 */ lw     $gp, 0x30($sp)
/* 1188 */ lw     $t9, GOT_func_80060B20($gp)
/* 118C */ lw     $a0, GOT_ro($gp)
/* 1190 */ jalr   $t9
/* 1194 */ addiu  $a0, $a0, %lo(ro_45C)
/* 1198 */ b      .L11F4
/* 119C */ lw     $gp, 0x30($sp)
.L11A0:
/* 11A0 */ lw     $t9, GOT_func_80060B20($gp)
/* 11A4 */ lw     $a0, GOT_ro($gp)
/* 11A8 */ jalr   $t9
/* 11AC */ addiu  $a0, $a0, %lo(ro_484)
/* 11B0 */ b      .L11F4
/* 11B4 */ lw     $gp, 0x30($sp)
.L11B8:
/* 11B8 */ lw     $t9, GOT_func_80060B20($gp)
/* 11BC */ lw     $a0, GOT_ro($gp)
/* 11C0 */ jalr   $t9
/* 11C4 */ addiu  $a0, $a0, %lo(ro_49C)
/* 11C8 */ lw     $gp, 0x30($sp)
/* 11CC */ lw     $t9, GOT_func_80060B20($gp)
/* 11D0 */ lw     $a0, GOT_ro($gp)
/* 11D4 */ jalr   $t9
/* 11D8 */ addiu  $a0, $a0, %lo(ro_4C4)
/* 11DC */ lw     $gp, 0x30($sp)
/* 11E0 */ lw     $t9, GOT_func_80060B20($gp)
/* 11E4 */ lw     $a0, GOT_ro($gp)
/* 11E8 */ jalr   $t9
/* 11EC */ addiu  $a0, $a0, %lo(ro_4E4)
/* 11F0 */ lw     $gp, 0x30($sp)
.L11F4:
/* 11F4 */ sb     $zero, 0x8E($s0)
.L11F8:
/* 11F8 */ lw     $t5, 0x40($sp)
/* 11FC */ addiu  $s0, $s0, 0x1
/* 1200 */ lbu    $t6, 0x98($t5)
/* 1204 */ bnel   $t6, $zero, .L534
/* 1208 */ lhu    $t8, 0x8($s1)
.L120C:
/* 120C */ or     $v0, $zero, $zero
/* 1210 */ lw     $ra, 0x34($sp)
/* 1214 */ lw     $s0, 0x18($sp)
/* 1218 */ lw     $s1, 0x1C($sp)
/* 121C */ lw     $s2, 0x20($sp)
/* 1220 */ lw     $s3, 0x24($sp)
/* 1224 */ lw     $s4, 0x28($sp)
/* 1228 */ lw     $s5, 0x2C($sp)
/* 122C */ jr     $ra
/* 1230 */ addiu  $sp, $sp, 0x38
/* 1234 */ nop
/* 1238 */ nop
/* 123C */ nop

dll_rodata
ro_0:
    .asciz "starting seq %d\n"
    .balign 4
ro_14:
    .asciz "\t\tWhat is it ? ...\n"
    .balign 4
ro_28:
    .asciz "\t\tI Can Feel Something Strange !\n"
    .balign 4
ro_4C:
    .asciz "\t\tRandorn...  Are You There ??\n"
    .balign 4
ro_6C:
    .asciz "\t\tBe Careful..Skeetas Everywhere !\n"
    .balign 4
ro_90:
    .asciz "\t\tStay Close to a Torch!\n"
    .balign 4
ro_AC:
    .asciz "\t\tLight Kills Them\n"
    .balign 4
ro_C0:
    .asciz "\t\tKrystal! How Is My Son?\n"
    .balign 4
ro_DC:
    .asciz "\t\tSabre Is Just Glad Your Alive\n"
    .balign 4
ro_100:
    .asciz "\t\tWhen His Brother Died I blamed Myself\n"
    .balign 4
ro_12C:
    .asciz "\t\tI Couldn't Face Being A Father\n"
    .balign 4
ro_150:
    .asciz "\t\tUntil I Found You My Dear Girl\n"
    .balign 4
ro_174:
    .asciz "\t\tHe Understands Why You Left Him\n"
    .balign 4
ro_198:
    .asciz "\t\tHe Is A Good Son\n"
    .balign 4
ro_1AC:
    .asciz "\t\tI've Yet To See Him To Apologise\n"
    .balign 4
ro_1D0:
    .asciz "\t\tHe Has Already Forgiven You\n"
    .balign 4
ro_1F0:
    .asciz "\t\tWhen This Is Over You Shall Be Reunited!\n"
    .balign 4
ro_21C:
    .asciz "\t\tWhat's happening to you Randorn?\n"
    .balign 4
ro_240:
    .asciz "\t\tThere's not much energy left in this Mountain\n"
    .balign 4
ro_274:
    .asciz "\t\tI'm dying..I need food\n"
    .balign 4
ro_290:
    .asciz "\t\tDo You Remember How We Got Here?\n"
    .balign 4
ro_2B4:
    .asciz "\t\tOf Course I Remember...\n"
    .balign 4
ro_2D0:
    .asciz "\t\tBack On Our Own Planet We Found A\n"
    .balign 4
ro_2F8:
    .asciz "\t\tStrange Room In The Lost City..\n"
    .balign 4
ro_31C:
    .asciz "\t\tThere We Uncovered A Message From The\n"
    .balign 4
ro_348:
    .asciz "\t\tKing EarthWalker, Begging Us To Help Him.\n"
    .balign 4
ro_378:
    .asciz "\t\tAnd Then I Entered A Wormhole\n"
    .balign 4
ro_39C:
    .asciz "\t\tAnd Arrived On Dinosaur Planet\n"
    .balign 4
ro_3C0:
    .asciz "\t\tYou Followed Later With Sabre\n"
    .balign 4
ro_3E4:
    .asciz "\t\tYes, We Ended Up In A Chamber Beneath\n"
    .balign 4
ro_410:
    .asciz "\t\tOne Of The Earthwalker Temples\n"
    .balign 4
ro_434:
    .asciz "\t\tUnless You Can Find A Cure For Me\n"
    .balign 4
ro_45C:
    .asciz "\t\tI'm Not Going To Last Much Longer\n"
    .balign 4
ro_484:
    .asciz "\t\tBut What Can We Do\n"
    .balign 4
ro_49C:
    .asciz "\t\tThere Must Be A Similiar Room Here\n"
    .balign 4
ro_4C4:
    .asciz "\t\tThat Will Allow Us To Return\n"
    .balign 4
ro_4E4:
    .asciz "\t\tEither You Or Sabre Must Find It\n"
    .balign 4
jtbl_508:
    .gpword .L184
    .gpword .L1E4
    .gpword .L238
    .gpword .L2BC
    .gpword .L358
    .gpword .L3C4
jtbl_520:
    .gpword .LA60
    .gpword .LE10
    .gpword .L11F4
    .gpword .L11F4
    .gpword .LE24
    .gpword .LEB4
    .gpword .LBB0
    .gpword .L11F4
    .gpword .L11F4
    .gpword .L11F4
    .gpword .LCE0
    .gpword .LFD4
    .gpword .L11F4
    .gpword .L1044
    .gpword .L930
    .gpword .L800
    .gpword .L7A4
    .gpword .L6BC
    .gpword .L630
    .gpword .L5F8
    .gpword .L11F4
    .gpword .L55C
jtbl_578:
    .gpword .LAA0
    .gpword .LABC
    .gpword .LAD8
    .gpword .LB10
    .gpword .LAF4
jtbl_58C:
    .gpword .LEF4
    .gpword .LF0C
    .gpword .LF24
    .gpword .LF64
    .gpword .LF7C
    .gpword .LFA8
jtbl_5A4:
    .gpword .L1084
    .gpword .L109C
    .gpword .L1104
    .gpword .L1130
    .gpword .L1148
    .gpword .L1174
    .gpword .L11A0
    .gpword .L11B8
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
