# DLL 275 (id 0x8042): SC_warppoint (objects: SC_warppoint, WM_WarpPoint, WarpPoint, RestartPoint)
# text 0x920, rodata 0x70, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SC_warppoint_ctor
dll_dtor   SC_warppoint_dtor
dll_export SC_warppoint_setup  # 0
dll_export SC_warppoint_control  # 1
dll_export SC_warppoint_update  # 2
dll_export SC_warppoint_print  # 3
dll_export SC_warppoint_free  # 4
dll_export SC_warppoint_getModelFlags  # 5
dll_export SC_warppoint_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import D_8008C950, 0x14
got_import D_800B4A5E, 0x18
got_import sqrtf, 0x1C
got_import gDLL_animseq, 0x20
got_import D_80092A78, 0x24
got_import vec3fDistance, 0x28
got_import mapWarp, 0x2C
got_import bitTableGet, 0x30
got_import bitTableSet, 0x34
dll_gp_relocs
    .word SC_warppoint_setup
    .word SC_warppoint_control
    .word SC_warppoint_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel SC_warppoint_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_warppoint_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_warppoint_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t6, GOT_text($gp)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ addiu  $t9, $zero, 0x1E
/* 0034 */ addiu  $t6, $t6, %lo(SC_warppoint_seqCallback)
/* 0038 */ sw     $t6, 0xBC($a0)
/* 003C */ lbu    $t7, 0x18($a1)
/* 0040 */ addiu  $t5, $zero, 0x1
/* 0044 */ sll    $t8, $t7, 8
/* 0048 */ sh     $t8, 0x0($a0)
/* 004C */ sh     $t9, 0x0($v0)
/* 0050 */ lb     $t0, 0x1E($a1)
/* 0054 */ sll    $t1, $t0, 2
/* 0058 */ mtc1   $t1, $f4
/* 005C */ nop
/* 0060 */ cvt.s.w $f6, $f4
/* 0064 */ swc1   $f6, 0x8($v0)
/* 0068 */ lh     $t2, 0x20($a1)
/* 006C */ sh     $t2, 0x2($v0)
/* 0070 */ lb     $t3, 0x1B($a1)
/* 0074 */ sh     $t3, 0x4($v0)
/* 0078 */ lb     $t4, 0x1C($a1)
/* 007C */ beql   $t4, $zero, .L90
/* 0080 */ sb     $t5, 0xC($v0)
/* 0084 */ b      .L90
/* 0088 */ sb     $zero, 0xC($v0)
/* 008C */ sb     $t5, 0xC($v0)
.L90:
/* 0090 */ lb     $t6, 0x1D($a1)
/* 0094 */ addiu  $at, $zero, 0x2
/* 0098 */ bne    $t6, $at, .LA4
/* 009C */ nop
/* 00A0 */ sh     $zero, 0x0($v0)
.LA4:
/* 00A4 */ jr     $ra
/* 00A8 */ nop

# export 1
glabel SC_warppoint_control
/* 00AC */ lui    $gp, 0x0
/* 00B0 */ ori    $gp, $gp, 0x0
/* 00B4 */ nop
/* 00B8 */ addiu  $sp, $sp, -0x40
/* 00BC */ sw     $ra, 0x1C($sp)
/* 00C0 */ sw     $gp, 0x18($sp)
/* 00C4 */ sw     $s0, 0x14($sp)
/* 00C8 */ or     $a3, $a0, $zero
/* 00CC */ lw     $t6, 0x4C($a3)
/* 00D0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00D4 */ sw     $t6, 0x38($sp)
/* 00D8 */ lw     $s0, 0xB8($a3)
/* 00DC */ jalr   $t9
/* 00E0 */ sw     $a3, 0x40($sp)
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ lh     $t7, 0x0($s0)
/* 00EC */ lw     $a3, 0x40($sp)
/* 00F0 */ lw     $t8, GOT_D_8008C950($gp)
/* 00F4 */ or     $v1, $v0, $zero
/* 00F8 */ lbu    $t8, 0x0($t8)
/* 00FC */ subu   $t9, $t7, $t8
/* 0100 */ sh     $t9, 0x0($s0)
/* 0104 */ lh     $t0, 0x0($s0)
/* 0108 */ bgezl  $t0, .L118
/* 010C */ lw     $t1, 0x38($sp)
/* 0110 */ sh     $zero, 0x0($s0)
/* 0114 */ lw     $t1, 0x38($sp)
.L118:
/* 0118 */ lbu    $t2, 0x1D($t1)
/* 011C */ sltiu  $at, $t2, 0x5
/* 0120 */ beql   $at, $zero, .L82C
/* 0124 */ lw     $ra, 0x1C($sp)
/* 0128 */ lw     $at, GOT_ro($gp)
/* 012C */ sll    $t2, $t2, 2
/* 0130 */ addu   $at, $at, $t2
/* 0134 */ lw     $t2, %lo(jtbl_50)($at)
/* 0138 */ addu   $t2, $t2, $gp
/* 013C */ jr     $t2
/* 0140 */ nop
.L144:
/* 0144 */ lw     $t3, GOT_D_800B4A5E($gp)
/* 0148 */ lh     $t3, 0x0($t3)
/* 014C */ bltzl  $t3, .L234
/* 0150 */ lw     $t3, 0x38($sp)
/* 0154 */ lwc1   $f4, 0xC($v1)
/* 0158 */ lwc1   $f6, 0xC($a3)
/* 015C */ lwc1   $f8, 0x10($v1)
/* 0160 */ lwc1   $f10, 0x10($a3)
/* 0164 */ sub.s  $f0, $f4, $f6
/* 0168 */ lwc1   $f16, 0x14($v1)
/* 016C */ lwc1   $f18, 0x14($a3)
/* 0170 */ sub.s  $f2, $f8, $f10
/* 0174 */ mul.s  $f4, $f0, $f0
/* 0178 */ lw     $t9, GOT_sqrtf($gp)
/* 017C */ sub.s  $f14, $f16, $f18
/* 0180 */ mul.s  $f6, $f2, $f2
/* 0184 */ sw     $a3, 0x40($sp)
/* 0188 */ sw     $v1, 0x3C($sp)
/* 018C */ mul.s  $f10, $f14, $f14
/* 0190 */ add.s  $f8, $f4, $f6
/* 0194 */ jalr   $t9
/* 0198 */ add.s  $f12, $f8, $f10
/* 019C */ lbu    $t4, 0xC($s0)
/* 01A0 */ lw     $gp, 0x18($sp)
/* 01A4 */ lw     $v1, 0x3C($sp)
/* 01A8 */ bnez   $t4, .L230
/* 01AC */ lw     $a3, 0x40($sp)
/* 01B0 */ lw     $t5, 0x38($sp)
/* 01B4 */ lb     $t6, 0x1C($t5)
/* 01B8 */ beql   $t6, $zero, .L234
/* 01BC */ lw     $t3, 0x38($sp)
/* 01C0 */ lwc1   $f16, 0x8($s0)
/* 01C4 */ c.lt.s $f0, $f16
/* 01C8 */ nop
/* 01CC */ bc1fl  .L234
/* 01D0 */ lw     $t3, 0x38($sp)
/* 01D4 */ lw     $t7, 0x30($a3)
/* 01D8 */ lw     $t8, 0x30($v1)
/* 01DC */ bnel   $t7, $t8, .L234
/* 01E0 */ lw     $t3, 0x38($sp)
/* 01E4 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 01E8 */ lh     $a0, 0x4($s0)
/* 01EC */ sw     $a3, 0x40($sp)
/* 01F0 */ lw     $t9, 0x0($t9)
/* 01F4 */ sw     $v1, 0x3C($sp)
/* 01F8 */ or     $a1, $a3, $zero
/* 01FC */ lw     $t0, 0x0($t9)
/* 0200 */ addiu  $a2, $zero, -0x1
/* 0204 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x18($sp)
/* 0214 */ addiu  $t1, $zero, 0x2
/* 0218 */ lw     $v1, 0x3C($sp)
/* 021C */ lw     $at, GOT_D_80092A78($gp)
/* 0220 */ lw     $a3, 0x40($sp)
/* 0224 */ addiu  $t2, $zero, 0x1
/* 0228 */ sb     $t1, 0x0($at)
/* 022C */ sb     $t2, 0xC($s0)
.L230:
/* 0230 */ lw     $t3, 0x38($sp)
.L234:
/* 0234 */ lb     $t4, 0x1A($t3)
/* 0238 */ bltzl  $t4, .L82C
/* 023C */ lw     $ra, 0x1C($sp)
/* 0240 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0244 */ addiu  $a0, $a3, 0x18
/* 0248 */ addiu  $a1, $v1, 0x18
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lwc1   $f18, 0x8($s0)
/* 0258 */ lw     $gp, 0x18($sp)
/* 025C */ c.lt.s $f0, $f18
/* 0260 */ nop
/* 0264 */ bc1fl  .L82C
/* 0268 */ lw     $ra, 0x1C($sp)
/* 026C */ lw     $t9, GOT_mapWarp($gp)
/* 0270 */ lw     $t5, 0x38($sp)
/* 0274 */ addiu  $a1, $zero, 0x1
/* 0278 */ jalr   $t9
/* 027C */ lb     $a0, 0x1A($t5)
/* 0280 */ b      .L828
/* 0284 */ lw     $gp, 0x18($sp)
.L288:
/* 0288 */ lwc1   $f4, 0xC($v1)
/* 028C */ lwc1   $f6, 0xC($a3)
/* 0290 */ lwc1   $f8, 0x10($v1)
/* 0294 */ lwc1   $f10, 0x10($a3)
/* 0298 */ sub.s  $f0, $f4, $f6
/* 029C */ lwc1   $f16, 0x14($v1)
/* 02A0 */ lwc1   $f18, 0x14($a3)
/* 02A4 */ sub.s  $f2, $f8, $f10
/* 02A8 */ mul.s  $f4, $f0, $f0
/* 02AC */ lw     $t9, GOT_sqrtf($gp)
/* 02B0 */ sub.s  $f14, $f16, $f18
/* 02B4 */ mul.s  $f6, $f2, $f2
/* 02B8 */ sw     $a3, 0x40($sp)
/* 02BC */ sw     $v1, 0x3C($sp)
/* 02C0 */ mul.s  $f10, $f14, $f14
/* 02C4 */ add.s  $f8, $f4, $f6
/* 02C8 */ jalr   $t9
/* 02CC */ add.s  $f12, $f8, $f10
/* 02D0 */ lw     $gp, 0x18($sp)
/* 02D4 */ lw     $v1, 0x3C($sp)
/* 02D8 */ lw     $a3, 0x40($sp)
/* 02DC */ lw     $t6, GOT_D_800B4A5E($gp)
/* 02E0 */ mov.s  $f2, $f0
/* 02E4 */ lw     $t7, 0x38($sp)
/* 02E8 */ lh     $t6, 0x0($t6)
/* 02EC */ bltzl  $t6, .L374
/* 02F0 */ lh     $t4, 0x0($s0)
/* 02F4 */ lb     $t8, 0x1C($t7)
/* 02F8 */ lui    $at, 0x42C8
/* 02FC */ beql   $t8, $zero, .L374
/* 0300 */ lh     $t4, 0x0($s0)
/* 0304 */ mtc1   $at, $f16
/* 0308 */ nop
/* 030C */ c.lt.s $f0, $f16
/* 0310 */ nop
/* 0314 */ bc1fl  .L374
/* 0318 */ lh     $t4, 0x0($s0)
/* 031C */ lw     $t0, 0x30($a3)
/* 0320 */ lw     $t9, 0x30($v1)
/* 0324 */ bnel   $t0, $t9, .L374
/* 0328 */ lh     $t4, 0x0($s0)
/* 032C */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0330 */ sw     $a3, 0x40($sp)
/* 0334 */ swc1   $f2, 0x24($sp)
/* 0338 */ lw     $t1, 0x0($t1)
/* 033C */ addiu  $a0, $zero, 0x1
/* 0340 */ or     $a1, $a3, $zero
/* 0344 */ lw     $t2, 0x0($t1)
/* 0348 */ addiu  $a2, $zero, -0x1
/* 034C */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x18($sp)
/* 035C */ addiu  $t3, $zero, 0x2
/* 0360 */ lw     $a3, 0x40($sp)
/* 0364 */ lw     $at, GOT_D_80092A78($gp)
/* 0368 */ lwc1   $f2, 0x24($sp)
/* 036C */ sb     $t3, 0x0($at)
/* 0370 */ lh     $t4, 0x0($s0)
.L374:
/* 0374 */ lw     $t5, 0x38($sp)
/* 0378 */ bnel   $t4, $zero, .L82C
/* 037C */ lw     $ra, 0x1C($sp)
/* 0380 */ lb     $t6, 0x1E($t5)
/* 0384 */ mtc1   $t6, $f18
/* 0388 */ nop
/* 038C */ cvt.s.w $f4, $f18
/* 0390 */ c.lt.s $f2, $f4
/* 0394 */ nop
/* 0398 */ bc1fl  .L82C
/* 039C */ lw     $ra, 0x1C($sp)
/* 03A0 */ lb     $v0, 0x1A($t5)
/* 03A4 */ bltzl  $v0, .L82C
/* 03A8 */ lw     $ra, 0x1C($sp)
/* 03AC */ bltzl  $v0, .L82C
/* 03B0 */ lw     $ra, 0x1C($sp)
/* 03B4 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 03B8 */ or     $a0, $zero, $zero
/* 03BC */ or     $a1, $a3, $zero
/* 03C0 */ lw     $t7, 0x0($t7)
/* 03C4 */ addiu  $a2, $zero, -0x1
/* 03C8 */ lw     $t8, 0x0($t7)
/* 03CC */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ b      .L828
/* 03DC */ lw     $gp, 0x18($sp)
.L3E0:
/* 03E0 */ lwc1   $f0, 0x8($s0)
/* 03E4 */ mtc1   $zero, $f6
/* 03E8 */ nop
/* 03EC */ c.eq.s $f6, $f0
/* 03F0 */ nop
/* 03F4 */ bc1tl  .L45C
/* 03F8 */ mov.s  $f2, $f0
/* 03FC */ lwc1   $f8, 0x18($v1)
/* 0400 */ lwc1   $f10, 0x18($a3)
/* 0404 */ lwc1   $f16, 0x1C($v1)
/* 0408 */ lwc1   $f18, 0x1C($a3)
/* 040C */ sub.s  $f0, $f8, $f10
/* 0410 */ lwc1   $f4, 0x20($v1)
/* 0414 */ lwc1   $f6, 0x20($a3)
/* 0418 */ sub.s  $f2, $f16, $f18
/* 041C */ mul.s  $f8, $f0, $f0
/* 0420 */ lw     $t9, GOT_sqrtf($gp)
/* 0424 */ sub.s  $f14, $f4, $f6
/* 0428 */ mul.s  $f10, $f2, $f2
/* 042C */ sw     $a3, 0x40($sp)
/* 0430 */ sw     $v1, 0x3C($sp)
/* 0434 */ mul.s  $f18, $f14, $f14
/* 0438 */ add.s  $f16, $f8, $f10
/* 043C */ jalr   $t9
/* 0440 */ add.s  $f12, $f16, $f18
/* 0444 */ lw     $gp, 0x18($sp)
/* 0448 */ lw     $v1, 0x3C($sp)
/* 044C */ lw     $a3, 0x40($sp)
/* 0450 */ b      .L45C
/* 0454 */ mov.s  $f2, $f0
/* 0458 */ mov.s  $f2, $f0
.L45C:
/* 045C */ lw     $t9, GOT_bitTableGet($gp)
/* 0460 */ lh     $a0, 0x2($s0)
/* 0464 */ swc1   $f2, 0x24($sp)
/* 0468 */ sw     $a3, 0x40($sp)
/* 046C */ jalr   $t9
/* 0470 */ sw     $v1, 0x3C($sp)
/* 0474 */ lw     $gp, 0x18($sp)
/* 0478 */ lw     $v1, 0x3C($sp)
/* 047C */ lw     $a3, 0x40($sp)
/* 0480 */ beqz   $v0, .L4FC
/* 0484 */ lwc1   $f2, 0x24($sp)
/* 0488 */ lbu    $t0, 0xC($s0)
/* 048C */ lw     $t1, 0x38($sp)
/* 0490 */ bnel   $t0, $zero, .L500
/* 0494 */ lbu    $t8, 0xC($s0)
/* 0498 */ lb     $t2, 0x1C($t1)
/* 049C */ beql   $t2, $zero, .L500
/* 04A0 */ lbu    $t8, 0xC($s0)
/* 04A4 */ lwc1   $f4, 0x8($s0)
/* 04A8 */ c.le.s $f2, $f4
/* 04AC */ nop
/* 04B0 */ bc1fl  .L500
/* 04B4 */ lbu    $t8, 0xC($s0)
/* 04B8 */ lw     $t3, 0x30($a3)
/* 04BC */ lw     $t4, 0x30($v1)
/* 04C0 */ bnel   $t3, $t4, .L500
/* 04C4 */ lbu    $t8, 0xC($s0)
/* 04C8 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 04CC */ lh     $a0, 0x4($s0)
/* 04D0 */ or     $a1, $a3, $zero
/* 04D4 */ lw     $t6, 0x0($t6)
/* 04D8 */ addiu  $a2, $zero, -0x1
/* 04DC */ lw     $t5, 0x0($t6)
/* 04E0 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lw     $gp, 0x18($sp)
/* 04F0 */ addiu  $t7, $zero, 0x1
/* 04F4 */ b      .L828
/* 04F8 */ sb     $t7, 0xC($s0)
.L4FC:
/* 04FC */ lbu    $t8, 0xC($s0)
.L500:
/* 0500 */ addiu  $at, $zero, 0x1
/* 0504 */ bnel   $t8, $at, .L82C
/* 0508 */ lw     $ra, 0x1C($sp)
/* 050C */ lw     $t9, GOT_bitTableGet($gp)
/* 0510 */ lh     $a0, 0x2($s0)
/* 0514 */ swc1   $f2, 0x24($sp)
/* 0518 */ jalr   $t9
/* 051C */ nop
/* 0520 */ lw     $gp, 0x18($sp)
/* 0524 */ beqz   $v0, .L828
/* 0528 */ lwc1   $f2, 0x24($sp)
/* 052C */ lh     $t0, 0x0($s0)
/* 0530 */ bnel   $t0, $zero, .L82C
/* 0534 */ lw     $ra, 0x1C($sp)
/* 0538 */ lwc1   $f6, 0x8($s0)
/* 053C */ lw     $t1, 0x38($sp)
/* 0540 */ c.le.s $f2, $f6
/* 0544 */ nop
/* 0548 */ bc1fl  .L82C
/* 054C */ lw     $ra, 0x1C($sp)
/* 0550 */ lb     $t2, 0x1A($t1)
/* 0554 */ bltzl  $t2, .L82C
/* 0558 */ lw     $ra, 0x1C($sp)
/* 055C */ lw     $t9, GOT_bitTableSet($gp)
/* 0560 */ lh     $a0, 0x2($s0)
/* 0564 */ or     $a1, $zero, $zero
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $gp, 0x18($sp)
/* 0574 */ lw     $t3, 0x38($sp)
/* 0578 */ or     $a1, $zero, $zero
/* 057C */ lw     $t9, GOT_mapWarp($gp)
/* 0580 */ lb     $a0, 0x1A($t3)
/* 0584 */ jalr   $t9
/* 0588 */ nop
/* 058C */ b      .L828
/* 0590 */ lw     $gp, 0x18($sp)
.L594:
/* 0594 */ lwc1   $f8, 0xC($v1)
/* 0598 */ lwc1   $f10, 0xC($a3)
/* 059C */ lwc1   $f16, 0x10($v1)
/* 05A0 */ lwc1   $f18, 0x10($a3)
/* 05A4 */ sub.s  $f0, $f8, $f10
/* 05A8 */ lwc1   $f4, 0x14($v1)
/* 05AC */ lwc1   $f6, 0x14($a3)
/* 05B0 */ sub.s  $f2, $f16, $f18
/* 05B4 */ mul.s  $f8, $f0, $f0
/* 05B8 */ lw     $t9, GOT_sqrtf($gp)
/* 05BC */ sub.s  $f14, $f4, $f6
/* 05C0 */ mul.s  $f10, $f2, $f2
/* 05C4 */ sw     $a3, 0x40($sp)
/* 05C8 */ sw     $v1, 0x3C($sp)
/* 05CC */ mul.s  $f18, $f14, $f14
/* 05D0 */ add.s  $f16, $f8, $f10
/* 05D4 */ jalr   $t9
/* 05D8 */ add.s  $f12, $f16, $f18
/* 05DC */ lw     $gp, 0x18($sp)
/* 05E0 */ lh     $a0, 0x2($s0)
/* 05E4 */ swc1   $f0, 0x24($sp)
/* 05E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ lw     $gp, 0x18($sp)
/* 05F8 */ lw     $v1, 0x3C($sp)
/* 05FC */ lw     $a3, 0x40($sp)
/* 0600 */ beqz   $v0, .L828
/* 0604 */ lwc1   $f2, 0x24($sp)
/* 0608 */ lbu    $t4, 0xC($s0)
/* 060C */ lw     $t6, 0x38($sp)
/* 0610 */ bnel   $t4, $zero, .L82C
/* 0614 */ lw     $ra, 0x1C($sp)
/* 0618 */ lb     $t5, 0x1C($t6)
/* 061C */ beql   $t5, $zero, .L82C
/* 0620 */ lw     $ra, 0x1C($sp)
/* 0624 */ lwc1   $f4, 0x8($s0)
/* 0628 */ c.lt.s $f2, $f4
/* 062C */ nop
/* 0630 */ bc1fl  .L82C
/* 0634 */ lw     $ra, 0x1C($sp)
/* 0638 */ lw     $t9, 0x30($a3)
/* 063C */ lw     $t7, 0x30($v1)
/* 0640 */ bnel   $t9, $t7, .L82C
/* 0644 */ lw     $ra, 0x1C($sp)
/* 0648 */ lw     $t9, GOT_bitTableSet($gp)
/* 064C */ lh     $a0, 0x2($s0)
/* 0650 */ sw     $a3, 0x40($sp)
/* 0654 */ jalr   $t9
/* 0658 */ or     $a1, $zero, $zero
/* 065C */ lw     $gp, 0x18($sp)
/* 0660 */ lw     $a1, 0x40($sp)
/* 0664 */ lh     $a0, 0x4($s0)
/* 0668 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 066C */ addiu  $a2, $zero, -0x1
/* 0670 */ lw     $t8, 0x0($t8)
/* 0674 */ lw     $t0, 0x0($t8)
/* 0678 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x18($sp)
/* 0688 */ addiu  $t1, $zero, 0x1
/* 068C */ b      .L828
/* 0690 */ sb     $t1, 0xC($s0)
.L694:
/* 0694 */ lwc1   $f0, 0x8($s0)
/* 0698 */ mtc1   $zero, $f6
/* 069C */ nop
/* 06A0 */ c.eq.s $f6, $f0
/* 06A4 */ nop
/* 06A8 */ bc1tl  .L710
/* 06AC */ mov.s  $f2, $f0
/* 06B0 */ lwc1   $f8, 0x18($v1)
/* 06B4 */ lwc1   $f10, 0x18($a3)
/* 06B8 */ lwc1   $f16, 0x1C($v1)
/* 06BC */ lwc1   $f18, 0x1C($a3)
/* 06C0 */ sub.s  $f0, $f8, $f10
/* 06C4 */ lwc1   $f4, 0x20($v1)
/* 06C8 */ lwc1   $f6, 0x20($a3)
/* 06CC */ sub.s  $f2, $f16, $f18
/* 06D0 */ mul.s  $f8, $f0, $f0
/* 06D4 */ lw     $t9, GOT_sqrtf($gp)
/* 06D8 */ sub.s  $f14, $f4, $f6
/* 06DC */ mul.s  $f10, $f2, $f2
/* 06E0 */ sw     $a3, 0x40($sp)
/* 06E4 */ sw     $v1, 0x3C($sp)
/* 06E8 */ mul.s  $f18, $f14, $f14
/* 06EC */ add.s  $f16, $f8, $f10
/* 06F0 */ jalr   $t9
/* 06F4 */ add.s  $f12, $f16, $f18
/* 06F8 */ lw     $gp, 0x18($sp)
/* 06FC */ lw     $v1, 0x3C($sp)
/* 0700 */ lw     $a3, 0x40($sp)
/* 0704 */ b      .L710
/* 0708 */ mov.s  $f2, $f0
/* 070C */ mov.s  $f2, $f0
.L710:
/* 0710 */ lw     $t2, GOT_D_800B4A5E($gp)
/* 0714 */ lh     $t2, 0x0($t2)
/* 0718 */ bltz   $t2, .L7A4
/* 071C */ nop
/* 0720 */ lbu    $t3, 0xC($s0)
/* 0724 */ lw     $t4, 0x38($sp)
/* 0728 */ bnez   $t3, .L7A4
/* 072C */ nop
/* 0730 */ lb     $t6, 0x1C($t4)
/* 0734 */ beqz   $t6, .L7A4
/* 0738 */ nop
/* 073C */ lwc1   $f4, 0x8($s0)
/* 0740 */ c.lt.s $f2, $f4
/* 0744 */ nop
/* 0748 */ bc1f   .L7A4
/* 074C */ nop
/* 0750 */ lw     $t5, 0x30($a3)
/* 0754 */ lw     $t7, 0x30($v1)
/* 0758 */ bne    $t5, $t7, .L7A4
/* 075C */ nop
/* 0760 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0764 */ lh     $a0, 0x4($s0)
/* 0768 */ swc1   $f2, 0x24($sp)
/* 076C */ lw     $t8, 0x0($t8)
/* 0770 */ or     $a1, $a3, $zero
/* 0774 */ addiu  $a2, $zero, -0x1
/* 0778 */ lw     $t0, 0x0($t8)
/* 077C */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lw     $gp, 0x18($sp)
/* 078C */ addiu  $t1, $zero, 0x2
/* 0790 */ lwc1   $f2, 0x24($sp)
/* 0794 */ lw     $at, GOT_D_80092A78($gp)
/* 0798 */ addiu  $t2, $zero, 0x1
/* 079C */ sb     $t1, 0x0($at)
/* 07A0 */ sb     $t2, 0xC($s0)
.L7A4:
/* 07A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 07A8 */ lh     $a0, 0x2($s0)
/* 07AC */ swc1   $f2, 0x24($sp)
/* 07B0 */ jalr   $t9
/* 07B4 */ nop
/* 07B8 */ lw     $gp, 0x18($sp)
/* 07BC */ beqz   $v0, .L828
/* 07C0 */ lwc1   $f2, 0x24($sp)
/* 07C4 */ lh     $t3, 0x0($s0)
/* 07C8 */ bnel   $t3, $zero, .L82C
/* 07CC */ lw     $ra, 0x1C($sp)
/* 07D0 */ lwc1   $f6, 0x8($s0)
/* 07D4 */ lw     $t4, 0x38($sp)
/* 07D8 */ c.le.s $f2, $f6
/* 07DC */ nop
/* 07E0 */ bc1fl  .L82C
/* 07E4 */ lw     $ra, 0x1C($sp)
/* 07E8 */ lb     $t6, 0x1A($t4)
/* 07EC */ bltzl  $t6, .L82C
/* 07F0 */ lw     $ra, 0x1C($sp)
/* 07F4 */ lw     $t9, GOT_bitTableSet($gp)
/* 07F8 */ lh     $a0, 0x2($s0)
/* 07FC */ or     $a1, $zero, $zero
/* 0800 */ jalr   $t9
/* 0804 */ nop
/* 0808 */ lw     $gp, 0x18($sp)
/* 080C */ lw     $t5, 0x38($sp)
/* 0810 */ addiu  $a1, $zero, 0x1
/* 0814 */ lw     $t9, GOT_mapWarp($gp)
/* 0818 */ lb     $a0, 0x1A($t5)
/* 081C */ jalr   $t9
/* 0820 */ nop
/* 0824 */ lw     $gp, 0x18($sp)
.L828:
/* 0828 */ lw     $ra, 0x1C($sp)
.L82C:
/* 082C */ lw     $s0, 0x14($sp)
/* 0830 */ addiu  $sp, $sp, 0x40
/* 0834 */ jr     $ra
/* 0838 */ nop

# export 2
glabel SC_warppoint_update
/* 083C */ sw     $a0, 0x0($sp)
/* 0840 */ jr     $ra
/* 0844 */ nop

# export 3
glabel SC_warppoint_print
/* 0848 */ sw     $a1, 0x4($sp)
/* 084C */ sw     $a2, 0x8($sp)
/* 0850 */ sw     $a3, 0xC($sp)
/* 0854 */ lb     $t6, 0x17($sp)
/* 0858 */ beqz   $t6, .L860
/* 085C */ nop
.L860:
/* 0860 */ jr     $ra
/* 0864 */ nop

# export 4
glabel SC_warppoint_free
/* 0868 */ sw     $a0, 0x0($sp)
/* 086C */ sw     $a1, 0x4($sp)
/* 0870 */ jr     $ra
/* 0874 */ nop

# export 5
glabel SC_warppoint_getModelFlags
/* 0878 */ sw     $a0, 0x0($sp)
/* 087C */ addiu  $v0, $zero, 0x1
/* 0880 */ jr     $ra
/* 0884 */ nop

# export 6
glabel SC_warppoint_getStateSize
/* 0888 */ sw     $a0, 0x0($sp)
/* 088C */ sw     $a1, 0x4($sp)
/* 0890 */ addiu  $v0, $zero, 0x10
/* 0894 */ jr     $ra
/* 0898 */ nop

# sequence command 1: warps to its target
glabel SC_warppoint_seqCallback
/* 089C */ lui    $gp, 0x0
/* 08A0 */ ori    $gp, $gp, 0x0
/* 08A4 */ nop
/* 08A8 */ addiu  $sp, $sp, -0x20
/* 08AC */ sw     $ra, 0x1C($sp)
/* 08B0 */ sw     $gp, 0x18($sp)
/* 08B4 */ sw     $a1, 0x24($sp)
/* 08B8 */ sw     $a3, 0x2C($sp)
/* 08BC */ lw     $v0, 0x4C($a0)
/* 08C0 */ addiu  $at, $zero, 0x2
/* 08C4 */ lb     $t6, 0x1D($v0)
/* 08C8 */ beql   $t6, $at, .L910
/* 08CC */ or     $v0, $zero, $zero
/* 08D0 */ lbu    $t7, 0x8D($a2)
/* 08D4 */ addiu  $at, $zero, 0x1
/* 08D8 */ bnel   $t7, $at, .L910
/* 08DC */ or     $v0, $zero, $zero
/* 08E0 */ lb     $a0, 0x1A($v0)
/* 08E4 */ bltzl  $a0, .L910
/* 08E8 */ or     $v0, $zero, $zero
/* 08EC */ lw     $t9, GOT_mapWarp($gp)
/* 08F0 */ addiu  $a1, $zero, 0x1
/* 08F4 */ sw     $a2, 0x28($sp)
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ lw     $a2, 0x28($sp)
/* 0904 */ lw     $gp, 0x18($sp)
/* 0908 */ sb     $zero, 0x8D($a2)
/* 090C */ or     $v0, $zero, $zero
.L910:
/* 0910 */ lw     $ra, 0x1C($sp)
/* 0914 */ addiu  $sp, $sp, 0x20
/* 0918 */ jr     $ra
/* 091C */ nop

dll_rodata
ro_0:
    .asciz "\tbit %d  set %d %d %d %d %d %f %f %x\n"
    .balign 4
    .asciz "\tdoseq warp %x %d\n"
    .balign 4
    .asciz "\tdowarp warp %x %d\n"
    .balign 4
jtbl_50:
    .gpword .L144
    .gpword .L288
    .gpword .L3E0
    .gpword .L594
    .gpword .L694
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
