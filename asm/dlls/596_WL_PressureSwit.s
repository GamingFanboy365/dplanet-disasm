# DLL 596 (id 0x8183): WL_PressureSwit (objects: WL_PressureSwit)
# text 0x6A0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WL_PressureSwit_ctor
dll_dtor   WL_PressureSwit_dtor
dll_export WL_PressureSwit_setup  # 0
dll_export WL_PressureSwit_control  # 1
dll_export WL_PressureSwit_update  # 2
dll_export WL_PressureSwit_print  # 3
dll_export WL_PressureSwit_free  # 4
dll_export WL_PressureSwit_getModelFlags  # 5
dll_export WL_PressureSwit_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetPlayer, 0x14
got_import vec3fDistance, 0x18
got_import gDLL_amsfx, 0x1C
got_import gDLL_gameplay, 0x20
got_import objGetSidekick, 0x24
got_import bitTableSet, 0x28
got_import D_8008C958, 0x2C
got_import objDrawModel, 0x30
dll_gp_relocs
    .word WL_PressureSwit_setup
    .word WL_PressureSwit_control
    .word WL_PressureSwit_print
    .word WL_PressureSwit_free
dll_data_relocs
dll_got_end

dll_text

glabel WL_PressureSwit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_PressureSwit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_PressureSwit_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $t6, GOT_text($gp)
/* 0040 */ lw     $v1, 0xB8($a2)
/* 0044 */ addiu  $t6, $t6, %lo(WL_PressureSwit_seqCallback)
/* 0048 */ sw     $t6, 0xBC($a2)
/* 004C */ lb     $t7, 0x18($a1)
/* 0050 */ sll    $t8, $t7, 8
/* 0054 */ sh     $t8, 0x0($a2)
/* 0058 */ lw     $t9, GOT_bitTableGet($gp)
/* 005C */ lh     $a0, 0x1C($a1)
/* 0060 */ sw     $a2, 0x28($sp)
/* 0064 */ sw     $a1, 0x2C($sp)
/* 0068 */ jalr   $t9
/* 006C */ sw     $v1, 0x24($sp)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $v1, 0x24($sp)
/* 0078 */ lw     $a1, 0x2C($sp)
/* 007C */ beqz   $v0, .LA0
/* 0080 */ lw     $a2, 0x28($sp)
/* 0084 */ lui    $at, 0x41C8
/* 0088 */ mtc1   $at, $f6
/* 008C */ lwc1   $f4, 0xC($a1)
/* 0090 */ addiu  $t9, $zero, 0x1E
/* 0094 */ sub.s  $f8, $f4, $f6
/* 0098 */ swc1   $f8, 0x10($a2)
/* 009C */ sb     $t9, 0x4($v1)
.LA0:
/* 00A0 */ sb     $zero, 0x5($v1)
/* 00A4 */ lw     $ra, 0x1C($sp)
/* 00A8 */ addiu  $sp, $sp, 0x28
/* 00AC */ jr     $ra
/* 00B0 */ nop

# export 1
glabel WL_PressureSwit_control
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x60
/* 00C4 */ sw     $s0, 0x28($sp)
/* 00C8 */ or     $s0, $a0, $zero
/* 00CC */ sw     $ra, 0x34($sp)
/* 00D0 */ sw     $gp, 0x30($sp)
/* 00D4 */ sw     $s1, 0x2C($sp)
/* 00D8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x30($sp)
/* 00E8 */ lw     $t6, 0x4C($s0)
/* 00EC */ addiu  $a0, $s0, 0x18
/* 00F0 */ lw     $t9, GOT_vec3fDistance($gp)
/* 00F4 */ sw     $t6, 0x4C($sp)
/* 00F8 */ lw     $s1, 0xB8($s0)
/* 00FC */ sb     $zero, 0x46($sp)
/* 0100 */ sw     $a0, 0x3C($sp)
/* 0104 */ jalr   $t9
/* 0108 */ addiu  $a1, $v0, 0x18
/* 010C */ lui    $at, 0x42C8
/* 0110 */ mtc1   $at, $f4
/* 0114 */ lw     $gp, 0x30($sp)
/* 0118 */ addiu  $t7, $zero, 0x1
/* 011C */ c.lt.s $f4, $f0
/* 0120 */ nop
/* 0124 */ bc1fl  .L134
/* 0128 */ lb     $t8, 0x4($s1)
/* 012C */ sb     $t7, 0x46($sp)
/* 0130 */ lb     $t8, 0x4($s1)
.L134:
/* 0134 */ addiu  $t9, $t8, -0x1
/* 0138 */ sb     $t9, 0x4($s1)
/* 013C */ lb     $t2, 0x4($s1)
/* 0140 */ bgezl  $t2, .L154
/* 0144 */ lw     $v1, 0x58($s0)
/* 0148 */ sb     $zero, 0x4($s1)
/* 014C */ sb     $zero, 0x5($s1)
/* 0150 */ lw     $v1, 0x58($s0)
.L154:
/* 0154 */ lb     $v0, 0x10F($v1)
/* 0158 */ blez   $v0, .L244
/* 015C */ nop
/* 0160 */ blez   $v0, .L2B8
/* 0164 */ or     $t0, $zero, $zero
/* 0168 */ or     $t1, $zero, $zero
/* 016C */ addu   $t3, $v1, $t1
.L170:
/* 0170 */ lw     $v0, 0x100($t3)
/* 0174 */ lwc1   $f8, 0x10($s0)
/* 0178 */ lw     $at, GOT_ro($gp)
/* 017C */ lwc1   $f6, 0x10($v0)
/* 0180 */ addiu  $t4, $zero, 0x5
/* 0184 */ lwc1   $f10, %lo(ro_0)($at)
/* 0188 */ sub.s  $f0, $f6, $f8
/* 018C */ c.lt.s $f10, $f0
/* 0190 */ nop
/* 0194 */ bc1fl  .L1A4
/* 0198 */ lb     $t5, 0x5($s1)
/* 019C */ sb     $t4, 0x4($s1)
/* 01A0 */ lb     $t5, 0x5($s1)
.L1A4:
/* 01A4 */ bnel   $t5, $zero, .L224
/* 01A8 */ lw     $v1, 0x58($s0)
/* 01AC */ beql   $v0, $zero, .L224
/* 01B0 */ lw     $v1, 0x58($s0)
/* 01B4 */ lh     $t6, 0x46($v0)
/* 01B8 */ addiu  $at, $zero, 0x146
/* 01BC */ lb     $t7, 0x46($sp)
/* 01C0 */ bnel   $t6, $at, .L224
/* 01C4 */ lw     $v1, 0x58($s0)
/* 01C8 */ bnel   $t7, $zero, .L21C
/* 01CC */ addiu  $t2, $zero, 0x1
/* 01D0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 01D4 */ sw     $zero, 0x10($sp)
/* 01D8 */ sw     $zero, 0x14($sp)
/* 01DC */ lw     $t8, 0x0($t8)
/* 01E0 */ sw     $zero, 0x18($sp)
/* 01E4 */ sw     $t0, 0x40($sp)
/* 01E8 */ sw     $t1, 0x3C($sp)
/* 01EC */ lw     $t9, 0x0($t8)
/* 01F0 */ or     $a0, $s0, $zero
/* 01F4 */ addiu  $a1, $zero, 0xB89
/* 01F8 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 01FC */ addiu  $a2, $zero, 0x7F
/* 0200 */ or     $a3, $zero, $zero
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $gp, 0x30($sp)
/* 0210 */ lw     $t0, 0x40($sp)
/* 0214 */ lw     $t1, 0x3C($sp)
/* 0218 */ addiu  $t2, $zero, 0x1
.L21C:
/* 021C */ sb     $t2, 0x5($s1)
/* 0220 */ lw     $v1, 0x58($s0)
.L224:
/* 0224 */ addiu  $t0, $t0, 0x1
/* 0228 */ addiu  $t1, $t1, 0x4
/* 022C */ lb     $t3, 0x10F($v1)
/* 0230 */ slt    $at, $t0, $t3
/* 0234 */ bnel   $at, $zero, .L170
/* 0238 */ addu   $t3, $v1, $t1
/* 023C */ b      .L2B8
/* 0240 */ nop
.L244:
/* 0244 */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 0248 */ lb     $a0, 0xAC($s0)
/* 024C */ lw     $t4, 0x0($t4)
/* 0250 */ lw     $t5, 0x0($t4)
/* 0254 */ lw     $t9, 0x40($t5)  # gDLL_gameplay[15]
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ addiu  $at, $zero, 0x3
/* 0264 */ bne    $v0, $at, .L2B8
/* 0268 */ lw     $gp, 0x30($sp)
/* 026C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ beqz   $v0, .L2B8
/* 027C */ lw     $gp, 0x30($sp)
/* 0280 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0284 */ lw     $a0, 0x3C($sp)
/* 0288 */ addiu  $a1, $v0, 0x18
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lui    $at, 0x4248
/* 0298 */ mtc1   $at, $f16
/* 029C */ lw     $gp, 0x30($sp)
/* 02A0 */ addiu  $t6, $zero, 0x5
/* 02A4 */ c.lt.s $f0, $f16
/* 02A8 */ nop
/* 02AC */ bc1f   .L2B8
/* 02B0 */ nop
/* 02B4 */ sb     $t6, 0x4($s1)
.L2B8:
/* 02B8 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 02BC */ lb     $a0, 0xAC($s0)
/* 02C0 */ lw     $t7, 0x0($t7)
/* 02C4 */ lw     $t8, 0x0($t7)
/* 02C8 */ lw     $t9, 0x40($t8)  # gDLL_gameplay[15]
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ addiu  $at, $zero, 0x1
/* 02D8 */ bne    $v0, $at, .L3BC
/* 02DC */ lw     $gp, 0x30($sp)
/* 02E0 */ lb     $t2, 0x46($sp)
/* 02E4 */ bnel   $t2, $zero, .L3C0
/* 02E8 */ lb     $t5, 0x4($s1)
/* 02EC */ lb     $t3, 0x4($s1)
/* 02F0 */ lw     $t4, 0x4C($sp)
/* 02F4 */ beqz   $t3, .L38C
/* 02F8 */ nop
/* 02FC */ lwc1   $f18, 0xC($t4)
/* 0300 */ lwc1   $f4, 0x10($s0)
/* 0304 */ lui    $at, 0x4020
/* 0308 */ mtc1   $at, $f6
/* 030C */ sub.s  $f0, $f18, $f4
/* 0310 */ lui    $at, 0x40A0
/* 0314 */ c.lt.s $f6, $f0
/* 0318 */ nop
/* 031C */ bc1f   .L358
/* 0320 */ nop
/* 0324 */ mtc1   $at, $f8
/* 0328 */ nop
/* 032C */ c.lt.s $f0, $f8
/* 0330 */ nop
/* 0334 */ bc1f   .L358
/* 0338 */ nop
/* 033C */ lw     $t9, GOT_bitTableSet($gp)
/* 0340 */ addiu  $a0, $zero, 0x905
/* 0344 */ addiu  $a1, $zero, 0x1
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ b      .L3BC
/* 0354 */ lw     $gp, 0x30($sp)
.L358:
/* 0358 */ lw     $t9, GOT_bitTableGet($gp)
/* 035C */ addiu  $a0, $zero, 0x905
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ beqz   $v0, .L3BC
/* 036C */ lw     $gp, 0x30($sp)
/* 0370 */ lw     $t9, GOT_bitTableSet($gp)
/* 0374 */ addiu  $a0, $zero, 0x905
/* 0378 */ or     $a1, $zero, $zero
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ b      .L3BC
/* 0388 */ lw     $gp, 0x30($sp)
.L38C:
/* 038C */ lw     $t9, GOT_bitTableGet($gp)
/* 0390 */ addiu  $a0, $zero, 0x905
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ beqz   $v0, .L3BC
/* 03A0 */ lw     $gp, 0x30($sp)
/* 03A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 03A8 */ addiu  $a0, $zero, 0x905
/* 03AC */ or     $a1, $zero, $zero
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x30($sp)
.L3BC:
/* 03BC */ lb     $t5, 0x4($s1)
.L3C0:
/* 03C0 */ or     $v0, $zero, $zero
/* 03C4 */ lw     $v1, 0x4C($sp)
/* 03C8 */ beqz   $t5, .L4A4
/* 03CC */ lui    $at, 0x3E00
/* 03D0 */ lui    $at, 0x40A0
/* 03D4 */ mtc1   $at, $f16
/* 03D8 */ lwc1   $f10, 0xC($v1)
/* 03DC */ lwc1   $f2, 0x10($s0)
/* 03E0 */ lui    $at, 0x3E00
/* 03E4 */ sub.s  $f0, $f10, $f16
/* 03E8 */ c.lt.s $f2, $f0
/* 03EC */ nop
/* 03F0 */ bc1fl  .L450
/* 03F4 */ mtc1   $at, $f16
/* 03F8 */ lui    $at, 0x3E80
/* 03FC */ mtc1   $at, $f18
/* 0400 */ lw     $at, GOT_D_8008C958($gp)
/* 0404 */ lwc1   $f4, 0x0($at)
/* 0408 */ mul.s  $f6, $f18, $f4
/* 040C */ add.s  $f8, $f2, $f6
/* 0410 */ swc1   $f8, 0x10($s0)
/* 0414 */ lwc1   $f10, 0x10($s0)
/* 0418 */ c.lt.s $f0, $f10
/* 041C */ nop
/* 0420 */ bc1f   .L42C
/* 0424 */ nop
/* 0428 */ swc1   $f0, 0x10($s0)
.L42C:
/* 042C */ lw     $t9, GOT_bitTableSet($gp)
/* 0430 */ lh     $a0, 0x1C($v1)
/* 0434 */ sb     $v0, 0x47($sp)
/* 0438 */ jalr   $t9
/* 043C */ addiu  $a1, $zero, 0x1
/* 0440 */ lw     $gp, 0x30($sp)
/* 0444 */ b      .L508
/* 0448 */ lb     $v0, 0x47($sp)
/* 044C */ mtc1   $at, $f16
.L450:
/* 0450 */ lw     $at, GOT_D_8008C958($gp)
/* 0454 */ lwc1   $f18, 0x0($at)
/* 0458 */ mul.s  $f4, $f16, $f18
/* 045C */ sub.s  $f6, $f2, $f4
/* 0460 */ swc1   $f6, 0x10($s0)
/* 0464 */ lwc1   $f8, 0x10($s0)
/* 0468 */ c.lt.s $f8, $f0
/* 046C */ nop
/* 0470 */ bc1f   .L49C
/* 0474 */ nop
/* 0478 */ swc1   $f0, 0x10($s0)
/* 047C */ lw     $t9, GOT_bitTableSet($gp)
/* 0480 */ lh     $a0, 0x1C($v1)
/* 0484 */ sb     $v0, 0x47($sp)
/* 0488 */ jalr   $t9
/* 048C */ addiu  $a1, $zero, 0x1
/* 0490 */ lw     $gp, 0x30($sp)
/* 0494 */ b      .L508
/* 0498 */ lb     $v0, 0x47($sp)
.L49C:
/* 049C */ b      .L508
/* 04A0 */ addiu  $v0, $zero, 0x1
.L4A4:
/* 04A4 */ mtc1   $at, $f10
/* 04A8 */ lw     $at, GOT_D_8008C958($gp)
/* 04AC */ lwc1   $f4, 0x10($s0)
/* 04B0 */ lwc1   $f16, 0x0($at)
/* 04B4 */ mul.s  $f18, $f10, $f16
/* 04B8 */ add.s  $f6, $f4, $f18
/* 04BC */ swc1   $f6, 0x10($s0)
/* 04C0 */ lw     $t6, 0x4C($sp)
/* 04C4 */ lwc1   $f8, 0x10($s0)
/* 04C8 */ lwc1   $f0, 0xC($t6)
/* 04CC */ c.lt.s $f0, $f8
/* 04D0 */ nop
/* 04D4 */ bc1fl  .L4E8
/* 04D8 */ addiu  $v0, $zero, 0x1
/* 04DC */ b      .L4E8
/* 04E0 */ swc1   $f0, 0x10($s0)
/* 04E4 */ addiu  $v0, $zero, 0x1
.L4E8:
/* 04E8 */ lw     $t7, 0x4C($sp)
/* 04EC */ lw     $t9, GOT_bitTableSet($gp)
/* 04F0 */ or     $a1, $zero, $zero
/* 04F4 */ lh     $a0, 0x1C($t7)
/* 04F8 */ jalr   $t9
/* 04FC */ sb     $v0, 0x47($sp)
/* 0500 */ lw     $gp, 0x30($sp)
/* 0504 */ lb     $v0, 0x47($sp)
.L508:
/* 0508 */ beql   $v0, $zero, .L55C
/* 050C */ lw     $a0, 0x0($s1)
/* 0510 */ lw     $t8, 0x0($s1)
/* 0514 */ bnel   $t8, $zero, .L588
/* 0518 */ lw     $ra, 0x34($sp)
/* 051C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0520 */ sw     $zero, 0x10($sp)
/* 0524 */ sw     $zero, 0x14($sp)
/* 0528 */ lw     $t9, 0x0($t9)
/* 052C */ sw     $zero, 0x18($sp)
/* 0530 */ or     $a0, $s0, $zero
/* 0534 */ lw     $t2, 0x0($t9)
/* 0538 */ addiu  $a1, $zero, 0x1E1
/* 053C */ addiu  $a2, $zero, 0x7F
/* 0540 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0544 */ or     $a3, $s1, $zero
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ b      .L584
/* 0554 */ lw     $gp, 0x30($sp)
/* 0558 */ lw     $a0, 0x0($s1)
.L55C:
/* 055C */ beql   $a0, $zero, .L588
/* 0560 */ lw     $ra, 0x34($sp)
/* 0564 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0568 */ lw     $t3, 0x0($t3)
/* 056C */ lw     $t4, 0x0($t3)
/* 0570 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 0574 */ jalr   $t9
/* 0578 */ nop
/* 057C */ lw     $gp, 0x30($sp)
/* 0580 */ sw     $zero, 0x0($s1)
.L584:
/* 0584 */ lw     $ra, 0x34($sp)
.L588:
/* 0588 */ lw     $s0, 0x28($sp)
/* 058C */ lw     $s1, 0x2C($sp)
/* 0590 */ jr     $ra
/* 0594 */ addiu  $sp, $sp, 0x60

# export 2
glabel WL_PressureSwit_update
/* 0598 */ sw     $a0, 0x0($sp)
/* 059C */ jr     $ra
/* 05A0 */ nop

# export 3
glabel WL_PressureSwit_print
/* 05A4 */ lui    $gp, 0x0
/* 05A8 */ ori    $gp, $gp, 0x0
/* 05AC */ nop
/* 05B0 */ addiu  $sp, $sp, -0x28
/* 05B4 */ sw     $ra, 0x24($sp)
/* 05B8 */ sw     $gp, 0x20($sp)
/* 05BC */ lb     $t6, 0x3F($sp)
/* 05C0 */ lw     $t7, 0x38($sp)
/* 05C4 */ lui    $at, 0x3F80
/* 05C8 */ beql   $t6, $zero, .L5EC
/* 05CC */ lw     $ra, 0x24($sp)
/* 05D0 */ lw     $t9, GOT_objDrawModel($gp)
/* 05D4 */ mtc1   $at, $f18
/* 05D8 */ sw     $t7, 0x10($sp)
/* 05DC */ jalr   $t9
/* 05E0 */ swc1   $f18, 0x14($sp)
/* 05E4 */ lw     $gp, 0x20($sp)
/* 05E8 */ lw     $ra, 0x24($sp)
.L5EC:
/* 05EC */ addiu  $sp, $sp, 0x28
/* 05F0 */ jr     $ra
/* 05F4 */ nop

# export 4
glabel WL_PressureSwit_free
/* 05F8 */ lui    $gp, 0x0
/* 05FC */ ori    $gp, $gp, 0x0
/* 0600 */ nop
/* 0604 */ addiu  $sp, $sp, -0x20
/* 0608 */ sw     $ra, 0x1C($sp)
/* 060C */ sw     $gp, 0x18($sp)
/* 0610 */ sw     $a1, 0x24($sp)
/* 0614 */ lw     $v0, 0xB8($a0)
/* 0618 */ lw     $a1, 0x0($v0)
/* 061C */ beql   $a1, $zero, .L648
/* 0620 */ lw     $ra, 0x1C($sp)
/* 0624 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0628 */ or     $a0, $a1, $zero
/* 062C */ lw     $t6, 0x0($t6)
/* 0630 */ lw     $t7, 0x0($t6)
/* 0634 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x18($sp)
/* 0644 */ lw     $ra, 0x1C($sp)
.L648:
/* 0648 */ addiu  $sp, $sp, 0x20
/* 064C */ jr     $ra
/* 0650 */ nop

# export 5
glabel WL_PressureSwit_getModelFlags
/* 0654 */ sw     $a0, 0x0($sp)
/* 0658 */ or     $v0, $zero, $zero
/* 065C */ jr     $ra
/* 0660 */ nop

# export 6
glabel WL_PressureSwit_getStateSize
/* 0664 */ sw     $a0, 0x0($sp)
/* 0668 */ sw     $a1, 0x4($sp)
/* 066C */ addiu  $v0, $zero, 0x8
/* 0670 */ jr     $ra
/* 0674 */ nop

# sequence callback; only sets the flags
glabel WL_PressureSwit_seqCallback
/* 0678 */ sw     $a0, 0x0($sp)
/* 067C */ sw     $a1, 0x4($sp)
/* 0680 */ sw     $a3, 0xC($sp)
/* 0684 */ addiu  $t6, $zero, -0x1
/* 0688 */ sh     $t6, 0x7A($a2)
/* 068C */ sb     $zero, 0x62($a2)
/* 0690 */ or     $v0, $zero, $zero
/* 0694 */ jr     $ra
/* 0698 */ nop
/* 069C */ nop

dll_rodata
ro_0:
    .word 0x410E6666  # 8.9f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
