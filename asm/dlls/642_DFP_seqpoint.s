# DLL 642 (id 0x81B1): DFP_seqpoint (objects: DFP_seqpoint)
# text 0x6B0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFP_seqpoint_ctor
dll_dtor   DFP_seqpoint_dtor
dll_export DFP_seqpoint_setup  # 0
dll_export DFP_seqpoint_control  # 1
dll_export DFP_seqpoint_update  # 2
dll_export DFP_seqpoint_print  # 3
dll_export DFP_seqpoint_free  # 4
dll_export DFP_seqpoint_getModelFlags  # 5
dll_export DFP_seqpoint_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import bitTableGet, 0x14
got_import bitTableSet, 0x18
got_import vec3fDistance, 0x1C
got_import gDLL_animseq, 0x20
got_import objDrawModel, 0x24
got_import gDLL_gameplay, 0x28
dll_gp_relocs
    .word DFP_seqpoint_setup
    .word DFP_seqpoint_control
    .word DFP_seqpoint_print
    .word DFP_seqpoint_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DFP_seqpoint_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_seqpoint_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_seqpoint_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t6, GOT_text($gp)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ addiu  $t6, $t6, %lo(DFP_seqpoint_seqCallback)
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
/* 005C */ sh     $t0, 0x8($v0)
/* 0060 */ lb     $t1, 0x19($a1)
/* 0064 */ sb     $t1, 0xE($v0)
/* 0068 */ lh     $t2, 0x1E($a1)
/* 006C */ sh     $t2, 0x4($v0)
/* 0070 */ lh     $t3, 0x20($a1)
/* 0074 */ sh     $t3, 0x6($v0)
/* 0078 */ lhu    $t4, 0xB0($a0)
/* 007C */ ori    $t5, $t4, 0x2000
/* 0080 */ sh     $t5, 0xB0($a0)
/* 0084 */ jr     $ra
/* 0088 */ nop

# export 1
glabel DFP_seqpoint_control
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x28
/* 009C */ sw     $ra, 0x1C($sp)
/* 00A0 */ sw     $gp, 0x18($sp)
/* 00A4 */ sw     $s0, 0x14($sp)
/* 00A8 */ sw     $a0, 0x28($sp)
/* 00AC */ lw     $t9, GOT_objGetPlayer($gp)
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
/* 00E4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ bnez   $v0, .L40C
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 00FC */ lh     $a0, 0x6($s0)
/* 0100 */ addiu  $a1, $zero, 0x1
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ addiu  $t7, $zero, 0x1
/* 0114 */ b      .L40C
/* 0118 */ sb     $t7, 0xD($s0)
.L11C:
/* 011C */ lw     $t9, GOT_bitTableGet($gp)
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
/* 0174 */ lw     $t0, %lo(jtbl_0)($at)
/* 0178 */ addu   $t0, $t0, $gp
/* 017C */ jr     $t0
/* 0180 */ nop
.L184:
/* 0184 */ lw     $t9, GOT_vec3fDistance($gp)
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
/* 01F0 */ lw     $t9, GOT_bitTableGet($gp)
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
/* 0238 */ lw     $t9, GOT_vec3fDistance($gp)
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
/* 0274 */ lw     $t9, GOT_bitTableGet($gp)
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
/* 02BC */ lw     $t9, GOT_vec3fDistance($gp)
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
/* 02F8 */ lw     $t9, GOT_bitTableGet($gp)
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
/* 033C */ lw     $t9, GOT_bitTableSet($gp)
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
/* 0364 */ lw     $t9, GOT_bitTableGet($gp)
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
/* 03A8 */ lw     $t9, GOT_bitTableSet($gp)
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
/* 03D0 */ lw     $t9, GOT_bitTableGet($gp)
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
glabel DFP_seqpoint_update
/* 0420 */ sw     $a0, 0x0($sp)
/* 0424 */ jr     $ra
/* 0428 */ nop

# export 3
glabel DFP_seqpoint_print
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
/* 0458 */ lw     $t9, GOT_objDrawModel($gp)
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
glabel DFP_seqpoint_free
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ sw     $a1, 0x4($sp)
/* 0488 */ jr     $ra
/* 048C */ nop

# export 5
glabel DFP_seqpoint_getModelFlags
/* 0490 */ sw     $a0, 0x0($sp)
/* 0494 */ or     $v0, $zero, $zero
/* 0498 */ jr     $ra
/* 049C */ nop

# export 6
glabel DFP_seqpoint_getStateSize
/* 04A0 */ sw     $a0, 0x0($sp)
/* 04A4 */ sw     $a1, 0x4($sp)
/* 04A8 */ addiu  $v0, $zero, 0x10
/* 04AC */ jr     $ra
/* 04B0 */ nop

# sequence callback; event 1 of point type 1 switches map groups 5, 6 and 7 off
glabel DFP_seqpoint_seqCallback
/* 04B4 */ lui    $gp, 0x0
/* 04B8 */ ori    $gp, $gp, 0x0
/* 04BC */ nop
/* 04C0 */ addiu  $sp, $sp, -0x40
/* 04C4 */ sw     $s5, 0x2C($sp)
/* 04C8 */ sw     $s1, 0x1C($sp)
/* 04CC */ or     $s1, $a0, $zero
/* 04D0 */ or     $s5, $a2, $zero
/* 04D4 */ sw     $ra, 0x3C($sp)
/* 04D8 */ sw     $gp, 0x38($sp)
/* 04DC */ sw     $s7, 0x34($sp)
/* 04E0 */ sw     $s6, 0x30($sp)
/* 04E4 */ sw     $s4, 0x28($sp)
/* 04E8 */ sw     $s3, 0x24($sp)
/* 04EC */ sw     $s2, 0x20($sp)
/* 04F0 */ sw     $s0, 0x18($sp)
/* 04F4 */ sw     $a1, 0x44($sp)
/* 04F8 */ sw     $a3, 0x4C($sp)
/* 04FC */ lbu    $t7, 0x98($s5)
/* 0500 */ lw     $s7, 0xB8($s1)
/* 0504 */ addiu  $t6, $zero, -0x1
/* 0508 */ sh     $t6, 0x7A($s5)
/* 050C */ sb     $zero, 0x62($s5)
/* 0510 */ blez   $t7, .L678
/* 0514 */ or     $s4, $zero, $zero
/* 0518 */ or     $s2, $s5, $zero
/* 051C */ addiu  $s6, $zero, 0x2
/* 0520 */ addiu  $s3, $zero, 0x1
/* 0524 */ lw     $s0, GOT_gDLL_gameplay($gp)
/* 0528 */ lh     $t8, 0x8($s7)
.L52C:
/* 052C */ bnel   $s3, $t8, .L660
/* 0530 */ sb     $zero, 0x8E($s2)
/* 0534 */ lbu    $t9, 0x8E($s2)
/* 0538 */ bnel   $s3, $t9, .L660
/* 053C */ sb     $zero, 0x8E($s2)
/* 0540 */ lw     $t0, 0x0($s0)
/* 0544 */ lb     $a0, 0xAC($s1)
/* 0548 */ lw     $t1, 0x0($t0)
/* 054C */ lw     $t9, 0x40($t1)  # gDLL_gameplay[15]
/* 0550 */ jalr   $t9
/* 0554 */ nop
/* 0558 */ bne    $s3, $v0, .L5D0
/* 055C */ lw     $gp, 0x38($sp)
/* 0560 */ lw     $t2, 0x0($s0)
/* 0564 */ lb     $a0, 0xAC($s1)
/* 0568 */ addiu  $a1, $zero, 0x5
/* 056C */ lw     $t3, 0x0($t2)
/* 0570 */ or     $a2, $zero, $zero
/* 0574 */ lw     $t9, 0x50($t3)  # gDLL_gameplay[19]
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ lw     $t4, 0x0($s0)
/* 0584 */ lw     $gp, 0x38($sp)
/* 0588 */ lb     $a0, 0xAC($s1)
/* 058C */ lw     $t5, 0x0($t4)
/* 0590 */ addiu  $a1, $zero, 0x6
/* 0594 */ or     $a2, $zero, $zero
/* 0598 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ lw     $t6, 0x0($s0)
/* 05A8 */ lw     $gp, 0x38($sp)
/* 05AC */ lb     $a0, 0xAC($s1)
/* 05B0 */ lw     $t7, 0x0($t6)
/* 05B4 */ addiu  $a1, $zero, 0x7
/* 05B8 */ or     $a2, $zero, $zero
/* 05BC */ lw     $t9, 0x50($t7)  # gDLL_gameplay[19]
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ b      .L65C
/* 05CC */ lw     $gp, 0x38($sp)
.L5D0:
/* 05D0 */ lw     $t8, 0x0($s0)
/* 05D4 */ lb     $a0, 0xAC($s1)
/* 05D8 */ lw     $t0, 0x0($t8)
/* 05DC */ lw     $t9, 0x40($t0)  # gDLL_gameplay[15]
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ bne    $s6, $v0, .L65C
/* 05EC */ lw     $gp, 0x38($sp)
/* 05F0 */ lw     $t1, 0x0($s0)
/* 05F4 */ lb     $a0, 0xAC($s1)
/* 05F8 */ addiu  $a1, $zero, 0x5
/* 05FC */ lw     $t2, 0x0($t1)
/* 0600 */ or     $a2, $zero, $zero
/* 0604 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ lw     $t3, 0x0($s0)
/* 0614 */ lw     $gp, 0x38($sp)
/* 0618 */ lb     $a0, 0xAC($s1)
/* 061C */ lw     $t4, 0x0($t3)
/* 0620 */ addiu  $a1, $zero, 0x6
/* 0624 */ or     $a2, $zero, $zero
/* 0628 */ lw     $t9, 0x50($t4)  # gDLL_gameplay[19]
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lw     $t5, 0x0($s0)
/* 0638 */ lw     $gp, 0x38($sp)
/* 063C */ lb     $a0, 0xAC($s1)
/* 0640 */ lw     $t6, 0x0($t5)
/* 0644 */ addiu  $a1, $zero, 0x7
/* 0648 */ or     $a2, $zero, $zero
/* 064C */ lw     $t9, 0x50($t6)  # gDLL_gameplay[19]
/* 0650 */ jalr   $t9
/* 0654 */ nop
/* 0658 */ lw     $gp, 0x38($sp)
.L65C:
/* 065C */ sb     $zero, 0x8E($s2)
.L660:
/* 0660 */ lbu    $t7, 0x98($s5)
/* 0664 */ addiu  $s4, $s4, 0x1
/* 0668 */ addiu  $s2, $s2, 0x1
/* 066C */ slt    $at, $s4, $t7
/* 0670 */ bnel   $at, $zero, .L52C
/* 0674 */ lh     $t8, 0x8($s7)
.L678:
/* 0678 */ or     $v0, $zero, $zero
/* 067C */ lw     $ra, 0x3C($sp)
/* 0680 */ lw     $s0, 0x18($sp)
/* 0684 */ lw     $s1, 0x1C($sp)
/* 0688 */ lw     $s2, 0x20($sp)
/* 068C */ lw     $s3, 0x24($sp)
/* 0690 */ lw     $s4, 0x28($sp)
/* 0694 */ lw     $s5, 0x2C($sp)
/* 0698 */ lw     $s6, 0x30($sp)
/* 069C */ lw     $s7, 0x34($sp)
/* 06A0 */ jr     $ra
/* 06A4 */ addiu  $sp, $sp, 0x40
/* 06A8 */ nop
/* 06AC */ nop

dll_rodata
jtbl_0:
    .gpword .L184
    .gpword .L1E4
    .gpword .L238
    .gpword .L2BC
    .gpword .L358
    .gpword .L3C4
    .word 0x00000000
    .word 0x00000000
