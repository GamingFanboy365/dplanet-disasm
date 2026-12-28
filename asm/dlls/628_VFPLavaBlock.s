# DLL 628 (id 0x81A3): VFPLavaBlock (objects: VFPLavaBlock, VFP_Platform1)
# text 0xB30, rodata 0x40, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   VFPLavaBlock_ctor
dll_dtor   VFPLavaBlock_dtor
dll_export VFPLavaBlock_setup  # 0
dll_export VFPLavaBlock_control  # 1
dll_export VFPLavaBlock_update  # 2
dll_export VFPLavaBlock_print  # 3
dll_export VFPLavaBlock_free  # 4
dll_export VFPLavaBlock_getModelFlags  # 5
dll_export VFPLavaBlock_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableSet, 0x10
got_import bitTableGet, 0x14
got_import D_8008C958, 0x18
got_import gDLL_amsfx, 0x1C
got_import objDrawModel, 0x20
got_import gDLL_expgfx, 0x24
dll_gp_relocs
    .word VFPLavaBlock_setup
    .word VFPLavaBlock_control
    .word VFPLavaBlock_print
    .word VFPLavaBlock_free
    .word VFPLavaBlock_controlSlide
dll_data_relocs
dll_got_end

dll_text

glabel VFPLavaBlock_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFPLavaBlock_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFPLavaBlock_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lw     $v0, 0xB8($a2)
/* 0044 */ addiu  $at, $zero, 0x3C0
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ sh     $t7, 0x0($a2)
/* 0050 */ lh     $t8, 0x20($a1)
/* 0054 */ sb     $zero, 0x2($v0)
/* 0058 */ sh     $t8, 0x0($v0)
/* 005C */ lb     $t9, 0x19($a1)
/* 0060 */ sb     $t9, 0x3($v0)
/* 0064 */ lh     $t0, 0x46($a2)
/* 0068 */ bnel   $t0, $at, .L90
/* 006C */ lhu    $t1, 0xB0($a2)
/* 0070 */ lw     $t9, GOT_bitTableSet($gp)
/* 0074 */ lh     $a0, 0x0($v0)
/* 0078 */ sw     $a2, 0x20($sp)
/* 007C */ jalr   $t9
/* 0080 */ addiu  $a1, $zero, 0x1
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ lw     $a2, 0x20($sp)
/* 008C */ lhu    $t1, 0xB0($a2)
.L90:
/* 0090 */ ori    $t2, $t1, 0x2000
/* 0094 */ sh     $t2, 0xB0($a2)
/* 0098 */ lw     $ra, 0x1C($sp)
/* 009C */ jr     $ra
/* 00A0 */ addiu  $sp, $sp, 0x20

# export 1
glabel VFPLavaBlock_control
/* 00A4 */ lui    $gp, 0x0
/* 00A8 */ ori    $gp, $gp, 0x0
/* 00AC */ nop
/* 00B0 */ addiu  $sp, $sp, -0x38
/* 00B4 */ sw     $ra, 0x2C($sp)
/* 00B8 */ sw     $gp, 0x28($sp)
/* 00BC */ lw     $t0, 0xB8($a0)
/* 00C0 */ addiu  $at, $zero, 0x63
/* 00C4 */ lw     $v1, 0x4C($a0)
/* 00C8 */ lbu    $v0, 0x3($t0)
/* 00CC */ beql   $v0, $at, .L708
/* 00D0 */ lw     $ra, 0x2C($sp)
/* 00D4 */ lh     $t6, 0x46($a0)
/* 00D8 */ addiu  $at, $zero, 0x3C0
/* 00DC */ bnel   $t6, $at, .L100
/* 00E0 */ lbu    $t7, 0x2($t0)
/* 00E4 */ lw     $t9, GOT_text($gp)
/* 00E8 */ addiu  $t9, $t9, %lo(VFPLavaBlock_controlSlide)
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ b      .L704
/* 00F8 */ lw     $gp, 0x28($sp)
/* 00FC */ lbu    $t7, 0x2($t0)
.L100:
/* 0100 */ sltiu  $at, $t7, 0x6
/* 0104 */ beql   $at, $zero, .L708
/* 0108 */ lw     $ra, 0x2C($sp)
/* 010C */ lw     $at, GOT_ro($gp)
/* 0110 */ sll    $t7, $t7, 2
/* 0114 */ addu   $at, $at, $t7
/* 0118 */ lw     $t7, %lo(jtbl_0)($at)
/* 011C */ addu   $t7, $t7, $gp
/* 0120 */ jr     $t7
/* 0124 */ nop
.L128:
/* 0128 */ lw     $t9, GOT_bitTableGet($gp)
/* 012C */ lh     $a0, 0x0($t0)
/* 0130 */ sw     $t0, 0x30($sp)
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x28($sp)
/* 0140 */ beqz   $v0, .L704
/* 0144 */ lw     $t0, 0x30($sp)
/* 0148 */ addiu  $t8, $zero, 0x1
/* 014C */ b      .L704
/* 0150 */ sb     $t8, 0x2($t0)
.L154:
/* 0154 */ lh     $a1, 0x4($t0)
/* 0158 */ beqz   $a1, .L190
/* 015C */ nop
/* 0160 */ lw     $at, GOT_D_8008C958($gp)
/* 0164 */ lwc1   $f4, 0x0($at)
/* 0168 */ trunc.w.s $f6, $f4
/* 016C */ mfc1   $t3, $f6
/* 0170 */ nop
/* 0174 */ subu   $t4, $a1, $t3
/* 0178 */ sh     $t4, 0x4($t0)
/* 017C */ lh     $t5, 0x4($t0)
/* 0180 */ bgtzl  $t5, .L708
/* 0184 */ lw     $ra, 0x2C($sp)
/* 0188 */ b      .L704
/* 018C */ sh     $zero, 0x4($t0)
.L190:
/* 0190 */ bnez   $v0, .L264
/* 0194 */ addiu  $at, $zero, 0x3
/* 0198 */ lui    $at, 0x4270
/* 019C */ mtc1   $at, $f12
/* 01A0 */ lwc1   $f2, 0x10($v1)
/* 01A4 */ lwc1   $f0, 0x14($a0)
/* 01A8 */ addiu  $t6, $zero, 0x2
/* 01AC */ sub.s  $f8, $f2, $f12
/* 01B0 */ c.eq.s $f8, $f0
/* 01B4 */ nop
/* 01B8 */ bc1fl  .L21C
/* 01BC */ c.eq.s $f2, $f0
/* 01C0 */ sb     $t6, 0x2($t0)
/* 01C4 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 01C8 */ sw     $t0, 0x30($sp)
/* 01CC */ sw     $a0, 0x38($sp)
/* 01D0 */ lw     $t7, 0x0($t7)
/* 01D4 */ sw     $v1, 0x34($sp)
/* 01D8 */ sw     $zero, 0x18($sp)
/* 01DC */ sw     $zero, 0x14($sp)
/* 01E0 */ sw     $zero, 0x10($sp)
/* 01E4 */ lw     $t8, 0x0($t7)
/* 01E8 */ addiu  $a1, $zero, 0x6EB
/* 01EC */ addiu  $a2, $zero, 0x7F
/* 01F0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 01F4 */ or     $a3, $zero, $zero
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $v1, 0x34($sp)
/* 0204 */ lw     $a0, 0x38($sp)
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ lw     $t0, 0x30($sp)
/* 0210 */ lwc1   $f2, 0x10($v1)
/* 0214 */ lwc1   $f0, 0x14($a0)
/* 0218 */ c.eq.s $f2, $f0
.L21C:
/* 021C */ addiu  $t1, $zero, 0x3
/* 0220 */ bc1fl  .L708
/* 0224 */ lw     $ra, 0x2C($sp)
/* 0228 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 022C */ sb     $t1, 0x2($t0)
/* 0230 */ sw     $zero, 0x18($sp)
/* 0234 */ lw     $t2, 0x0($t2)
/* 0238 */ sw     $zero, 0x14($sp)
/* 023C */ sw     $zero, 0x10($sp)
/* 0240 */ lw     $t3, 0x0($t2)
/* 0244 */ addiu  $a1, $zero, 0x6EB
/* 0248 */ addiu  $a2, $zero, 0x7F
/* 024C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0250 */ or     $a3, $zero, $zero
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ b      .L704
/* 0260 */ lw     $gp, 0x28($sp)
.L264:
/* 0264 */ bne    $v0, $at, .L334
/* 0268 */ lui    $at, 0x4270
/* 026C */ mtc1   $at, $f12
/* 0270 */ lwc1   $f2, 0x8($v1)
/* 0274 */ lwc1   $f0, 0xC($a0)
/* 0278 */ addiu  $t4, $zero, 0x2
/* 027C */ sub.s  $f10, $f2, $f12
/* 0280 */ c.eq.s $f10, $f0
/* 0284 */ nop
/* 0288 */ bc1fl  .L2EC
/* 028C */ c.eq.s $f2, $f0
/* 0290 */ sb     $t4, 0x2($t0)
/* 0294 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0298 */ sw     $t0, 0x30($sp)
/* 029C */ sw     $a0, 0x38($sp)
/* 02A0 */ lw     $t5, 0x0($t5)
/* 02A4 */ sw     $v1, 0x34($sp)
/* 02A8 */ sw     $zero, 0x18($sp)
/* 02AC */ sw     $zero, 0x14($sp)
/* 02B0 */ sw     $zero, 0x10($sp)
/* 02B4 */ lw     $t6, 0x0($t5)
/* 02B8 */ addiu  $a1, $zero, 0x6EB
/* 02BC */ addiu  $a2, $zero, 0x7F
/* 02C0 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 02C4 */ or     $a3, $zero, $zero
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $v1, 0x34($sp)
/* 02D4 */ lw     $a0, 0x38($sp)
/* 02D8 */ lw     $gp, 0x28($sp)
/* 02DC */ lw     $t0, 0x30($sp)
/* 02E0 */ lwc1   $f2, 0x8($v1)
/* 02E4 */ lwc1   $f0, 0xC($a0)
/* 02E8 */ c.eq.s $f2, $f0
.L2EC:
/* 02EC */ addiu  $t7, $zero, 0x3
/* 02F0 */ bc1fl  .L708
/* 02F4 */ lw     $ra, 0x2C($sp)
/* 02F8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 02FC */ sb     $t7, 0x2($t0)
/* 0300 */ sw     $zero, 0x18($sp)
/* 0304 */ lw     $t8, 0x0($t8)
/* 0308 */ sw     $zero, 0x14($sp)
/* 030C */ sw     $zero, 0x10($sp)
/* 0310 */ lw     $t1, 0x0($t8)
/* 0314 */ addiu  $a1, $zero, 0x6EB
/* 0318 */ addiu  $a2, $zero, 0x7F
/* 031C */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0320 */ or     $a3, $zero, $zero
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ b      .L704
/* 0330 */ lw     $gp, 0x28($sp)
.L334:
/* 0334 */ lui    $at, 0x4270
/* 0338 */ mtc1   $at, $f12
/* 033C */ lwc1   $f2, 0x10($v1)
/* 0340 */ lwc1   $f0, 0x14($a0)
/* 0344 */ addiu  $t2, $zero, 0x4
/* 0348 */ add.s  $f16, $f2, $f12
/* 034C */ c.eq.s $f16, $f0
/* 0350 */ nop
/* 0354 */ bc1fl  .L3B8
/* 0358 */ c.eq.s $f2, $f0
/* 035C */ sb     $t2, 0x2($t0)
/* 0360 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0364 */ sw     $t0, 0x30($sp)
/* 0368 */ sw     $a0, 0x38($sp)
/* 036C */ lw     $t3, 0x0($t3)
/* 0370 */ sw     $v1, 0x34($sp)
/* 0374 */ sw     $zero, 0x18($sp)
/* 0378 */ sw     $zero, 0x14($sp)
/* 037C */ sw     $zero, 0x10($sp)
/* 0380 */ lw     $t4, 0x0($t3)
/* 0384 */ addiu  $a1, $zero, 0x6EB
/* 0388 */ addiu  $a2, $zero, 0x7F
/* 038C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0390 */ or     $a3, $zero, $zero
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $v1, 0x34($sp)
/* 03A0 */ lw     $a0, 0x38($sp)
/* 03A4 */ lw     $gp, 0x28($sp)
/* 03A8 */ lw     $t0, 0x30($sp)
/* 03AC */ lwc1   $f2, 0x10($v1)
/* 03B0 */ lwc1   $f0, 0x14($a0)
/* 03B4 */ c.eq.s $f2, $f0
.L3B8:
/* 03B8 */ addiu  $t5, $zero, 0x5
/* 03BC */ bc1fl  .L708
/* 03C0 */ lw     $ra, 0x2C($sp)
/* 03C4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 03C8 */ sb     $t5, 0x2($t0)
/* 03CC */ sw     $zero, 0x18($sp)
/* 03D0 */ lw     $t6, 0x0($t6)
/* 03D4 */ sw     $zero, 0x14($sp)
/* 03D8 */ sw     $zero, 0x10($sp)
/* 03DC */ lw     $t7, 0x0($t6)
/* 03E0 */ addiu  $a1, $zero, 0x6EB
/* 03E4 */ addiu  $a2, $zero, 0x7F
/* 03E8 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 03EC */ or     $a3, $zero, $zero
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ b      .L704
/* 03FC */ lw     $gp, 0x28($sp)
.L400:
/* 0400 */ addiu  $at, $zero, 0x3
/* 0404 */ bnel   $v0, $at, .L460
/* 0408 */ lwc1   $f0, 0x14($a0)
/* 040C */ lwc1   $f0, 0xC($a0)
/* 0410 */ lwc1   $f18, 0x8($v1)
/* 0414 */ c.lt.s $f0, $f18
/* 0418 */ nop
/* 041C */ bc1fl  .L460
/* 0420 */ lwc1   $f0, 0x14($a0)
/* 0424 */ lw     $at, GOT_D_8008C958($gp)
/* 0428 */ addiu  $t8, $zero, 0x1
/* 042C */ lwc1   $f4, 0x0($at)
/* 0430 */ add.s  $f6, $f0, $f4
/* 0434 */ swc1   $f6, 0xC($a0)
/* 0438 */ lwc1   $f8, 0xC($a0)
/* 043C */ lwc1   $f2, 0x8($v1)
/* 0440 */ c.le.s $f2, $f8
/* 0444 */ nop
/* 0448 */ bc1fl  .L708
/* 044C */ lw     $ra, 0x2C($sp)
/* 0450 */ swc1   $f2, 0xC($a0)
/* 0454 */ b      .L704
/* 0458 */ sb     $t8, 0x2($t0)
/* 045C */ lwc1   $f0, 0x14($a0)
.L460:
/* 0460 */ lwc1   $f10, 0x10($v1)
/* 0464 */ c.lt.s $f0, $f10
/* 0468 */ nop
/* 046C */ bc1fl  .L708
/* 0470 */ lw     $ra, 0x2C($sp)
/* 0474 */ lw     $at, GOT_D_8008C958($gp)
/* 0478 */ addiu  $t1, $zero, 0x1
/* 047C */ lwc1   $f16, 0x0($at)
/* 0480 */ add.s  $f18, $f0, $f16
/* 0484 */ swc1   $f18, 0x14($a0)
/* 0488 */ lwc1   $f4, 0x14($a0)
/* 048C */ lwc1   $f2, 0x10($v1)
/* 0490 */ c.le.s $f2, $f4
/* 0494 */ nop
/* 0498 */ bc1fl  .L708
/* 049C */ lw     $ra, 0x2C($sp)
/* 04A0 */ swc1   $f2, 0x14($a0)
/* 04A4 */ b      .L704
/* 04A8 */ sb     $t1, 0x2($t0)
.L4AC:
/* 04AC */ addiu  $at, $zero, 0x3
/* 04B0 */ bne    $v0, $at, .L51C
/* 04B4 */ lui    $at, 0x4270
/* 04B8 */ mtc1   $at, $f12
/* 04BC */ lwc1   $f6, 0x8($v1)
/* 04C0 */ lwc1   $f0, 0xC($a0)
/* 04C4 */ sub.s  $f8, $f6, $f12
/* 04C8 */ c.lt.s $f8, $f0
/* 04CC */ nop
/* 04D0 */ bc1fl  .L520
/* 04D4 */ lui    $at, 0x4270
/* 04D8 */ lw     $at, GOT_D_8008C958($gp)
/* 04DC */ addiu  $t2, $zero, 0x1
/* 04E0 */ addiu  $t3, $zero, 0xC8
/* 04E4 */ lwc1   $f10, 0x0($at)
/* 04E8 */ sub.s  $f16, $f0, $f10
/* 04EC */ swc1   $f16, 0xC($a0)
/* 04F0 */ lwc1   $f18, 0x8($v1)
/* 04F4 */ lwc1   $f4, 0xC($a0)
/* 04F8 */ sub.s  $f2, $f18, $f12
/* 04FC */ c.le.s $f4, $f2
/* 0500 */ nop
/* 0504 */ bc1fl  .L708
/* 0508 */ lw     $ra, 0x2C($sp)
/* 050C */ swc1   $f2, 0xC($a0)
/* 0510 */ sb     $t2, 0x2($t0)
/* 0514 */ b      .L704
/* 0518 */ sh     $t3, 0x4($t0)
.L51C:
/* 051C */ lui    $at, 0x4270
.L520:
/* 0520 */ mtc1   $at, $f12
/* 0524 */ lwc1   $f6, 0x10($v1)
/* 0528 */ lwc1   $f0, 0x14($a0)
/* 052C */ sub.s  $f8, $f6, $f12
/* 0530 */ c.lt.s $f8, $f0
/* 0534 */ nop
/* 0538 */ bc1fl  .L708
/* 053C */ lw     $ra, 0x2C($sp)
/* 0540 */ lw     $at, GOT_D_8008C958($gp)
/* 0544 */ addiu  $t4, $zero, 0x1
/* 0548 */ addiu  $t5, $zero, 0xC8
/* 054C */ lwc1   $f10, 0x0($at)
/* 0550 */ sub.s  $f16, $f0, $f10
/* 0554 */ swc1   $f16, 0x14($a0)
/* 0558 */ lwc1   $f18, 0x10($v1)
/* 055C */ lwc1   $f4, 0x14($a0)
/* 0560 */ sub.s  $f2, $f18, $f12
/* 0564 */ c.le.s $f4, $f2
/* 0568 */ nop
/* 056C */ bc1fl  .L708
/* 0570 */ lw     $ra, 0x2C($sp)
/* 0574 */ swc1   $f2, 0x14($a0)
/* 0578 */ sb     $t4, 0x2($t0)
/* 057C */ b      .L704
/* 0580 */ sh     $t5, 0x4($t0)
.L584:
/* 0584 */ addiu  $at, $zero, 0x3
/* 0588 */ bnel   $v0, $at, .L5E4
/* 058C */ lwc1   $f0, 0x14($a0)
/* 0590 */ lwc1   $f0, 0xC($a0)
/* 0594 */ lwc1   $f6, 0x8($v1)
/* 0598 */ c.lt.s $f6, $f0
/* 059C */ nop
/* 05A0 */ bc1fl  .L5E4
/* 05A4 */ lwc1   $f0, 0x14($a0)
/* 05A8 */ lw     $at, GOT_D_8008C958($gp)
/* 05AC */ addiu  $t6, $zero, 0x1
/* 05B0 */ lwc1   $f8, 0x0($at)
/* 05B4 */ sub.s  $f10, $f0, $f8
/* 05B8 */ swc1   $f10, 0xC($a0)
/* 05BC */ lwc1   $f16, 0xC($a0)
/* 05C0 */ lwc1   $f2, 0x8($v1)
/* 05C4 */ c.le.s $f16, $f2
/* 05C8 */ nop
/* 05CC */ bc1fl  .L708
/* 05D0 */ lw     $ra, 0x2C($sp)
/* 05D4 */ swc1   $f2, 0xC($a0)
/* 05D8 */ b      .L704
/* 05DC */ sb     $t6, 0x2($t0)
/* 05E0 */ lwc1   $f0, 0x14($a0)
.L5E4:
/* 05E4 */ lwc1   $f18, 0x10($v1)
/* 05E8 */ c.lt.s $f18, $f0
/* 05EC */ nop
/* 05F0 */ bc1fl  .L708
/* 05F4 */ lw     $ra, 0x2C($sp)
/* 05F8 */ lw     $at, GOT_D_8008C958($gp)
/* 05FC */ addiu  $t7, $zero, 0x1
/* 0600 */ lwc1   $f4, 0x0($at)
/* 0604 */ sub.s  $f6, $f0, $f4
/* 0608 */ swc1   $f6, 0x14($a0)
/* 060C */ lwc1   $f8, 0x14($a0)
/* 0610 */ lwc1   $f2, 0x10($v1)
/* 0614 */ c.le.s $f8, $f2
/* 0618 */ nop
/* 061C */ bc1fl  .L708
/* 0620 */ lw     $ra, 0x2C($sp)
/* 0624 */ swc1   $f2, 0x14($a0)
/* 0628 */ b      .L704
/* 062C */ sb     $t7, 0x2($t0)
.L630:
/* 0630 */ addiu  $at, $zero, 0x3
/* 0634 */ bne    $v0, $at, .L6A0
/* 0638 */ lui    $at, 0x4270
/* 063C */ mtc1   $at, $f12
/* 0640 */ lwc1   $f10, 0x8($v1)
/* 0644 */ lwc1   $f0, 0xC($a0)
/* 0648 */ add.s  $f16, $f10, $f12
/* 064C */ c.lt.s $f0, $f16
/* 0650 */ nop
/* 0654 */ bc1fl  .L6A4
/* 0658 */ lui    $at, 0x4270
/* 065C */ lw     $at, GOT_D_8008C958($gp)
/* 0660 */ addiu  $t8, $zero, 0xC8
/* 0664 */ lwc1   $f18, 0x0($at)
/* 0668 */ add.s  $f4, $f0, $f18
/* 066C */ swc1   $f4, 0xC($a0)
/* 0670 */ lwc1   $f6, 0x8($v1)
/* 0674 */ lwc1   $f8, 0xC($a0)
/* 0678 */ add.s  $f2, $f6, $f12
/* 067C */ c.le.s $f2, $f8
/* 0680 */ nop
/* 0684 */ bc1fl  .L708
/* 0688 */ lw     $ra, 0x2C($sp)
/* 068C */ swc1   $f2, 0xC($a0)
/* 0690 */ addiu  $t9, $zero, 0x1
/* 0694 */ sb     $t9, 0x2($t0)
/* 0698 */ b      .L704
/* 069C */ sh     $t8, 0x4($t0)
.L6A0:
/* 06A0 */ lui    $at, 0x4270
.L6A4:
/* 06A4 */ mtc1   $at, $f12
/* 06A8 */ lwc1   $f10, 0x10($v1)
/* 06AC */ lwc1   $f0, 0x14($a0)
/* 06B0 */ add.s  $f16, $f10, $f12
/* 06B4 */ c.lt.s $f0, $f16
/* 06B8 */ nop
/* 06BC */ bc1fl  .L708
/* 06C0 */ lw     $ra, 0x2C($sp)
/* 06C4 */ lw     $at, GOT_D_8008C958($gp)
/* 06C8 */ addiu  $t1, $zero, 0x1
/* 06CC */ addiu  $t2, $zero, 0xC8
/* 06D0 */ lwc1   $f18, 0x0($at)
/* 06D4 */ add.s  $f4, $f0, $f18
/* 06D8 */ swc1   $f4, 0x14($a0)
/* 06DC */ lwc1   $f6, 0x10($v1)
/* 06E0 */ lwc1   $f8, 0x14($a0)
/* 06E4 */ add.s  $f2, $f6, $f12
/* 06E8 */ c.le.s $f2, $f8
/* 06EC */ nop
/* 06F0 */ bc1fl  .L708
/* 06F4 */ lw     $ra, 0x2C($sp)
/* 06F8 */ swc1   $f2, 0x14($a0)
/* 06FC */ sb     $t1, 0x2($t0)
/* 0700 */ sh     $t2, 0x4($t0)
.L704:
/* 0704 */ lw     $ra, 0x2C($sp)
.L708:
/* 0708 */ addiu  $sp, $sp, 0x38
/* 070C */ jr     $ra
/* 0710 */ nop

# export 2
glabel VFPLavaBlock_update
/* 0714 */ sw     $a0, 0x0($sp)
/* 0718 */ jr     $ra
/* 071C */ nop

# export 3
glabel VFPLavaBlock_print
/* 0720 */ lui    $gp, 0x0
/* 0724 */ ori    $gp, $gp, 0x0
/* 0728 */ nop
/* 072C */ addiu  $sp, $sp, -0x28
/* 0730 */ sw     $ra, 0x24($sp)
/* 0734 */ sw     $gp, 0x20($sp)
/* 0738 */ lb     $t6, 0x3F($sp)
/* 073C */ lw     $v0, 0xB8($a0)
/* 0740 */ beql   $t6, $zero, .L77C
/* 0744 */ lw     $ra, 0x24($sp)
/* 0748 */ lbu    $t7, 0x3($v0)
/* 074C */ addiu  $at, $zero, 0x63
/* 0750 */ lw     $t8, 0x38($sp)
/* 0754 */ beql   $t7, $at, .L77C
/* 0758 */ lw     $ra, 0x24($sp)
/* 075C */ lw     $t9, GOT_objDrawModel($gp)
/* 0760 */ lui    $at, 0x3F80
/* 0764 */ mtc1   $at, $f18
/* 0768 */ sw     $t8, 0x10($sp)
/* 076C */ jalr   $t9
/* 0770 */ swc1   $f18, 0x14($sp)
/* 0774 */ lw     $gp, 0x20($sp)
/* 0778 */ lw     $ra, 0x24($sp)
.L77C:
/* 077C */ addiu  $sp, $sp, 0x28
/* 0780 */ jr     $ra
/* 0784 */ nop

# export 4
glabel VFPLavaBlock_free
/* 0788 */ lui    $gp, 0x0
/* 078C */ ori    $gp, $gp, 0x0
/* 0790 */ nop
/* 0794 */ addiu  $sp, $sp, -0x20
/* 0798 */ sw     $ra, 0x1C($sp)
/* 079C */ sw     $gp, 0x18($sp)
/* 07A0 */ sw     $a1, 0x24($sp)
/* 07A4 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 07A8 */ lw     $t6, 0x0($t6)
/* 07AC */ lw     $t7, 0x0($t6)
/* 07B0 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ lw     $gp, 0x18($sp)
/* 07C0 */ lw     $ra, 0x1C($sp)
/* 07C4 */ addiu  $sp, $sp, 0x20
/* 07C8 */ jr     $ra
/* 07CC */ nop

# export 5
glabel VFPLavaBlock_getModelFlags
/* 07D0 */ sw     $a0, 0x0($sp)
/* 07D4 */ or     $v0, $zero, $zero
/* 07D8 */ jr     $ra
/* 07DC */ nop

# export 6
glabel VFPLavaBlock_getStateSize
/* 07E0 */ sw     $a0, 0x0($sp)
/* 07E4 */ sw     $a1, 0x4($sp)
/* 07E8 */ addiu  $v0, $zero, 0x6
/* 07EC */ jr     $ra
/* 07F0 */ nop

# moves 120 to and fro along z while its bit is set, else back to its place
glabel VFPLavaBlock_controlSlide
/* 07F4 */ lui    $gp, 0x0
/* 07F8 */ ori    $gp, $gp, 0x0
/* 07FC */ nop
/* 0800 */ addiu  $sp, $sp, -0x28
/* 0804 */ sw     $ra, 0x1C($sp)
/* 0808 */ sw     $gp, 0x18($sp)
/* 080C */ or     $a1, $a0, $zero
/* 0810 */ lw     $v1, 0xB8($a1)
/* 0814 */ lw     $t9, GOT_bitTableGet($gp)
/* 0818 */ lw     $a2, 0x4C($a1)
/* 081C */ lh     $a0, 0x0($v1)
/* 0820 */ sw     $a1, 0x28($sp)
/* 0824 */ sw     $v1, 0x20($sp)
/* 0828 */ jalr   $t9
/* 082C */ sw     $a2, 0x24($sp)
/* 0830 */ lw     $gp, 0x18($sp)
/* 0834 */ lw     $v1, 0x20($sp)
/* 0838 */ lw     $a1, 0x28($sp)
/* 083C */ bnez   $v0, .L84C
/* 0840 */ lw     $a2, 0x24($sp)
/* 0844 */ addiu  $t6, $zero, 0x6
/* 0848 */ sb     $t6, 0x2($v1)
.L84C:
/* 084C */ lbu    $t7, 0x2($v1)
/* 0850 */ sltiu  $at, $t7, 0x7
/* 0854 */ beql   $at, $zero, .LB18
/* 0858 */ lw     $ra, 0x1C($sp)
/* 085C */ lw     $at, GOT_ro($gp)
/* 0860 */ sll    $t7, $t7, 2
/* 0864 */ addu   $at, $at, $t7
/* 0868 */ lw     $t7, %lo(jtbl_18)($at)
/* 086C */ addu   $t7, $t7, $gp
/* 0870 */ jr     $t7
/* 0874 */ nop
.L878:
/* 0878 */ lwc1   $f2, 0x14($a1)
/* 087C */ lwc1   $f0, 0x10($a2)
/* 0880 */ c.lt.s $f2, $f0
/* 0884 */ nop
/* 0888 */ bc1fl  .L8C4
/* 088C */ c.lt.s $f0, $f2
/* 0890 */ lw     $at, GOT_D_8008C958($gp)
/* 0894 */ lwc1   $f4, 0x0($at)
/* 0898 */ add.s  $f6, $f2, $f4
/* 089C */ swc1   $f6, 0x14($a1)
/* 08A0 */ lwc1   $f8, 0x14($a1)
/* 08A4 */ lwc1   $f0, 0x10($a2)
/* 08A8 */ c.le.s $f0, $f8
/* 08AC */ nop
/* 08B0 */ bc1fl  .LB18
/* 08B4 */ lw     $ra, 0x1C($sp)
/* 08B8 */ b      .LB14
/* 08BC */ swc1   $f0, 0x14($a1)
/* 08C0 */ c.lt.s $f0, $f2
.L8C4:
/* 08C4 */ nop
/* 08C8 */ bc1f   .L900
/* 08CC */ nop
/* 08D0 */ lw     $at, GOT_D_8008C958($gp)
/* 08D4 */ lwc1   $f10, 0x0($at)
/* 08D8 */ sub.s  $f16, $f2, $f10
/* 08DC */ swc1   $f16, 0x14($a1)
/* 08E0 */ lwc1   $f18, 0x14($a1)
/* 08E4 */ lwc1   $f0, 0x10($a2)
/* 08E8 */ c.le.s $f18, $f0
/* 08EC */ nop
/* 08F0 */ bc1fl  .LB18
/* 08F4 */ lw     $ra, 0x1C($sp)
/* 08F8 */ b      .LB14
/* 08FC */ swc1   $f0, 0x14($a1)
.L900:
/* 0900 */ lw     $t9, GOT_bitTableGet($gp)
/* 0904 */ lh     $a0, 0x0($v1)
/* 0908 */ sw     $v1, 0x20($sp)
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ lw     $gp, 0x18($sp)
/* 0918 */ beqz   $v0, .LB14
/* 091C */ lw     $v1, 0x20($sp)
/* 0920 */ addiu  $t8, $zero, 0x3
/* 0924 */ b      .LB14
/* 0928 */ sb     $t8, 0x2($v1)
.L92C:
/* 092C */ lw     $t9, GOT_bitTableGet($gp)
/* 0930 */ lh     $a0, 0x0($v1)
/* 0934 */ sw     $v1, 0x20($sp)
/* 0938 */ jalr   $t9
/* 093C */ nop
/* 0940 */ lw     $gp, 0x18($sp)
/* 0944 */ beqz   $v0, .LB14
/* 0948 */ lw     $v1, 0x20($sp)
/* 094C */ addiu  $t9, $zero, 0x3
/* 0950 */ b      .LB14
/* 0954 */ sb     $t9, 0x2($v1)
.L958:
/* 0958 */ lh     $v0, 0x4($v1)
/* 095C */ beql   $v0, $zero, .L998
/* 0960 */ lbu    $t6, 0x3($v1)
/* 0964 */ lw     $at, GOT_D_8008C958($gp)
/* 0968 */ lwc1   $f4, 0x0($at)
/* 096C */ trunc.w.s $f6, $f4
/* 0970 */ mfc1   $t3, $f6
/* 0974 */ nop
/* 0978 */ subu   $t4, $v0, $t3
/* 097C */ sh     $t4, 0x4($v1)
/* 0980 */ lh     $t5, 0x4($v1)
/* 0984 */ bgtzl  $t5, .LB18
/* 0988 */ lw     $ra, 0x1C($sp)
/* 098C */ b      .LB14
/* 0990 */ sh     $zero, 0x4($v1)
/* 0994 */ lbu    $t6, 0x3($v1)
.L998:
/* 0998 */ lui    $at, 0x42F0
/* 099C */ bnel   $t6, $zero, .L9FC
/* 09A0 */ mtc1   $at, $f12
/* 09A4 */ lui    $at, 0x42F0
/* 09A8 */ mtc1   $at, $f12
/* 09AC */ lwc1   $f0, 0x10($a2)
/* 09B0 */ lwc1   $f2, 0x14($a1)
/* 09B4 */ addiu  $t7, $zero, 0x2
/* 09B8 */ sub.s  $f8, $f0, $f12
/* 09BC */ addiu  $t8, $zero, 0x3
/* 09C0 */ c.eq.s $f8, $f2
/* 09C4 */ nop
/* 09C8 */ bc1fl  .L9E0
/* 09CC */ add.s  $f10, $f0, $f12
/* 09D0 */ sb     $t7, 0x2($v1)
/* 09D4 */ lwc1   $f0, 0x10($a2)
/* 09D8 */ lwc1   $f2, 0x14($a1)
/* 09DC */ add.s  $f10, $f0, $f12
.L9E0:
/* 09E0 */ c.eq.s $f10, $f2
/* 09E4 */ nop
/* 09E8 */ bc1fl  .LB18
/* 09EC */ lw     $ra, 0x1C($sp)
/* 09F0 */ b      .LB14
/* 09F4 */ sb     $t8, 0x2($v1)
/* 09F8 */ mtc1   $at, $f12
.L9FC:
/* 09FC */ lwc1   $f0, 0x10($a2)
/* 0A00 */ lwc1   $f2, 0x14($a1)
/* 0A04 */ addiu  $t0, $zero, 0x5
/* 0A08 */ sub.s  $f16, $f0, $f12
/* 0A0C */ c.eq.s $f16, $f2
/* 0A10 */ nop
/* 0A14 */ bc1fl  .LA30
/* 0A18 */ add.s  $f18, $f0, $f12
/* 0A1C */ addiu  $t9, $zero, 0x4
/* 0A20 */ sb     $t9, 0x2($v1)
/* 0A24 */ lwc1   $f0, 0x10($a2)
/* 0A28 */ lwc1   $f2, 0x14($a1)
/* 0A2C */ add.s  $f18, $f0, $f12
.LA30:
/* 0A30 */ c.eq.s $f18, $f2
/* 0A34 */ nop
/* 0A38 */ bc1fl  .LB18
/* 0A3C */ lw     $ra, 0x1C($sp)
/* 0A40 */ b      .LB14
/* 0A44 */ sb     $t0, 0x2($v1)
.LA48:
/* 0A48 */ lui    $at, 0x42F0
/* 0A4C */ mtc1   $at, $f12
/* 0A50 */ lwc1   $f4, 0x10($a2)
/* 0A54 */ lwc1   $f2, 0x14($a1)
/* 0A58 */ add.s  $f6, $f4, $f12
/* 0A5C */ c.lt.s $f2, $f6
/* 0A60 */ nop
/* 0A64 */ bc1fl  .LB18
/* 0A68 */ lw     $ra, 0x1C($sp)
/* 0A6C */ lw     $at, GOT_D_8008C958($gp)
/* 0A70 */ addiu  $t1, $zero, 0x1
/* 0A74 */ addiu  $t2, $zero, 0x14
/* 0A78 */ lwc1   $f8, 0x0($at)
/* 0A7C */ add.s  $f10, $f2, $f8
/* 0A80 */ swc1   $f10, 0x14($a1)
/* 0A84 */ lwc1   $f16, 0x10($a2)
/* 0A88 */ lwc1   $f18, 0x14($a1)
/* 0A8C */ add.s  $f0, $f16, $f12
/* 0A90 */ c.le.s $f0, $f18
/* 0A94 */ nop
/* 0A98 */ bc1fl  .LB18
/* 0A9C */ lw     $ra, 0x1C($sp)
/* 0AA0 */ swc1   $f0, 0x14($a1)
/* 0AA4 */ sb     $t1, 0x2($v1)
/* 0AA8 */ b      .LB14
/* 0AAC */ sh     $t2, 0x4($v1)
.LAB0:
/* 0AB0 */ lui    $at, 0x42F0
/* 0AB4 */ mtc1   $at, $f12
/* 0AB8 */ lwc1   $f4, 0x10($a2)
/* 0ABC */ lwc1   $f2, 0x14($a1)
/* 0AC0 */ sub.s  $f6, $f4, $f12
/* 0AC4 */ c.lt.s $f6, $f2
/* 0AC8 */ nop
/* 0ACC */ bc1fl  .LB18
/* 0AD0 */ lw     $ra, 0x1C($sp)
/* 0AD4 */ lw     $at, GOT_D_8008C958($gp)
/* 0AD8 */ addiu  $t3, $zero, 0x1
/* 0ADC */ addiu  $t4, $zero, 0x14
/* 0AE0 */ lwc1   $f8, 0x0($at)
/* 0AE4 */ sub.s  $f10, $f2, $f8
/* 0AE8 */ swc1   $f10, 0x14($a1)
/* 0AEC */ lwc1   $f16, 0x10($a2)
/* 0AF0 */ lwc1   $f18, 0x14($a1)
/* 0AF4 */ sub.s  $f0, $f16, $f12
/* 0AF8 */ c.le.s $f18, $f0
/* 0AFC */ nop
/* 0B00 */ bc1fl  .LB18
/* 0B04 */ lw     $ra, 0x1C($sp)
/* 0B08 */ swc1   $f0, 0x14($a1)
/* 0B0C */ sb     $t3, 0x2($v1)
/* 0B10 */ sh     $t4, 0x4($v1)
.LB14:
/* 0B14 */ lw     $ra, 0x1C($sp)
.LB18:
/* 0B18 */ addiu  $sp, $sp, 0x28
/* 0B1C */ jr     $ra
/* 0B20 */ nop
/* 0B24 */ nop
/* 0B28 */ nop
/* 0B2C */ nop

dll_rodata
jtbl_0:
    .gpword .L128
    .gpword .L154
    .gpword .L400
    .gpword .L4AC
    .gpword .L584
    .gpword .L630
jtbl_18:
    .gpword .L92C
    .gpword .L958
    .gpword .LA48
    .gpword .LAB0
    .gpword .LB14
    .gpword .LB14
    .gpword .L878
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
