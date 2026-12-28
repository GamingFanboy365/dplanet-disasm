# DLL 604 (id 0x818B): WL_WallTorch (objects: WL_WallTorch)
# text 0xA70, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WL_WallTorch_ctor
dll_dtor   WL_WallTorch_dtor
dll_export WL_WallTorch_setup  # 0
dll_export WL_WallTorch_control  # 1
dll_export WL_WallTorch_update  # 2
dll_export WL_WallTorch_print  # 3
dll_export WL_WallTorch_free  # 4
dll_export WL_WallTorch_getModelFlags  # 5
dll_export WL_WallTorch_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import dllFree, 0x14
got_import func_80023914, 0x18
got_import func_8001621C, 0x1C
got_import gDLL_amsfx, 0x20
got_import func_800233F4, 0x24
got_import func_800213EC, 0x28
got_import func_80022338, 0x2C
got_import func_80025F40, 0x30
got_import gDLL_partfx, 0x34
got_import func_800147EC, 0x38
got_import func_80014670, 0x3C
got_import gDLL_modgfx, 0x40
got_import gDLL_expgfx, 0x44
got_import func_80035000, 0x48
got_import D_80092A70, 0x4C
got_import D_80092A74, 0x50
got_import func_80002D14, 0x54
got_import func_80002E94, 0x58
got_import func_8005DD4C, 0x5C
got_import func_800036A4, 0x60
got_import D_8008C950, 0x64
got_import func_8005DE94, 0x68
got_import mathRnd, 0x6C
dll_gp_relocs
    .word WL_WallTorch_setup
    .word WL_WallTorch_control
    .word WL_WallTorch_print
    .word WL_WallTorch_free
dll_data_relocs
dll_got_end

dll_text

glabel WL_WallTorch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_WallTorch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_WallTorch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x50
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ sw     $a2, 0x58($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s0, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $a1, 0x54($sp)
/* 0044 */ lb     $t7, 0x18($a2)
/* 0048 */ lw     $v0, 0xB8($s0)
/* 004C */ addiu  $t6, $zero, 0x1
/* 0050 */ sll    $t8, $t7, 10
/* 0054 */ sh     $t8, 0x0($s0)
/* 0058 */ lh     $v1, 0x1A($a2)
/* 005C */ blez   $v1, .L80
/* 0060 */ nop
/* 0064 */ mtc1   $v1, $f4
/* 0068 */ lui    $at, 0x3900
/* 006C */ mtc1   $at, $f8
/* 0070 */ cvt.s.w $f6, $f4
/* 0074 */ mul.s  $f10, $f6, $f8
/* 0078 */ b      .L8C
/* 007C */ swc1   $f10, 0x8($s0)
.L80:
/* 0080 */ lw     $at, GOT_ro($gp)
/* 0084 */ lwc1   $f16, %lo(ro_0)($at)
/* 0088 */ swc1   $f16, 0x8($s0)
.L8C:
/* 008C */ lb     $t9, 0x19($a2)
/* 0090 */ lui    $at, 0xC000
/* 0094 */ mtc1   $at, $f18
/* 0098 */ sb     $t9, 0xA($v0)
/* 009C */ lh     $t1, 0x1E($a2)
/* 00A0 */ sw     $t1, 0x10($v0)
/* 00A4 */ lh     $t2, 0x1C($a2)
/* 00A8 */ andi   $t3, $t2, 0x2
/* 00AC */ sra    $t4, $t3, 1
/* 00B0 */ sb     $t4, 0xAD($s0)
/* 00B4 */ swc1   $f18, 0x44($sp)
/* 00B8 */ lbu    $t5, 0xA($v0)
/* 00BC */ bnel   $t5, $zero, .L15C
/* 00C0 */ lhu    $t2, 0xB0($s0)
/* 00C4 */ sb     $t6, 0xB($v0)
/* 00C8 */ lw     $t9, GOT_dllLoad($gp)
/* 00CC */ sw     $a2, 0x54($sp)
/* 00D0 */ addiu  $a0, $zero, 0x1011
/* 00D4 */ jalr   $t9
/* 00D8 */ addiu  $a1, $zero, 0x1
/* 00DC */ lw     $a2, 0x54($sp)
/* 00E0 */ lw     $gp, 0x20($sp)
/* 00E4 */ or     $t0, $v0, $zero
/* 00E8 */ lh     $v1, 0x1C($a2)
/* 00EC */ addiu  $t9, $zero, -0x1
/* 00F0 */ andi   $t7, $v1, 0x4
/* 00F4 */ beqz   $t7, .L104
/* 00F8 */ andi   $t8, $v1, 0x1
/* 00FC */ b      .L114
/* 0100 */ addiu  $a1, $zero, 0x2
.L104:
/* 0104 */ beqz   $t8, .L114
/* 0108 */ or     $a1, $zero, $zero
/* 010C */ b      .L114
/* 0110 */ addiu  $a1, $zero, 0x1
.L114:
/* 0114 */ sw     $t9, 0x10($sp)
/* 0118 */ sw     $zero, 0x14($sp)
/* 011C */ sw     $t0, 0x4C($sp)
/* 0120 */ lw     $t1, 0x0($t0)
/* 0124 */ lui    $a3, 0x1
/* 0128 */ ori    $a3, $a3, 0x4
/* 012C */ lw     $t9, 0x4($t1)
/* 0130 */ or     $a0, $s0, $zero
/* 0134 */ addiu  $a2, $sp, 0x34
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x20($sp)
/* 0144 */ lw     $a0, 0x4C($sp)
/* 0148 */ lw     $t9, GOT_dllFree($gp)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x20($sp)
/* 0158 */ lhu    $t2, 0xB0($s0)
.L15C:
/* 015C */ ori    $t3, $t2, 0x2000
/* 0160 */ sh     $t3, 0xB0($s0)
/* 0164 */ lw     $ra, 0x24($sp)
/* 0168 */ lw     $s0, 0x1C($sp)
/* 016C */ jr     $ra
/* 0170 */ addiu  $sp, $sp, 0x50

# export 1
glabel WL_WallTorch_control
/* 0174 */ lui    $gp, 0x0
/* 0178 */ ori    $gp, $gp, 0x0
/* 017C */ nop
/* 0180 */ addiu  $sp, $sp, -0x70
/* 0184 */ sw     $s0, 0x28($sp)
/* 0188 */ or     $s0, $a0, $zero
/* 018C */ sw     $ra, 0x34($sp)
/* 0190 */ sw     $gp, 0x30($sp)
/* 0194 */ sw     $s1, 0x2C($sp)
/* 0198 */ lw     $t9, GOT_func_80023914($gp)
/* 019C */ lw     $s1, 0xB8($s0)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x30($sp)
/* 01AC */ addiu  $a0, $v0, 0x18
/* 01B0 */ addiu  $a1, $s0, 0x18
/* 01B4 */ lw     $t9, GOT_func_8001621C($gp)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $a0, 0x4($s1)
/* 01C4 */ lw     $gp, 0x30($sp)
/* 01C8 */ mov.s  $f2, $f0
/* 01CC */ bnez   $a0, .L240
/* 01D0 */ lui    $at, 0x42B4
/* 01D4 */ lui    $at, 0x42B4
/* 01D8 */ mtc1   $at, $f4
/* 01DC */ nop
/* 01E0 */ c.lt.s $f0, $f4
/* 01E4 */ nop
/* 01E8 */ bc1fl  .L290
/* 01EC */ lw     $a0, 0x0($s1)
/* 01F0 */ lbu    $t6, 0xB($s1)
/* 01F4 */ beql   $t6, $zero, .L290
/* 01F8 */ lw     $a0, 0x0($s1)
/* 01FC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0200 */ sw     $zero, 0x10($sp)
/* 0204 */ sw     $zero, 0x14($sp)
/* 0208 */ lw     $t7, 0x0($t7)
/* 020C */ sw     $zero, 0x18($sp)
/* 0210 */ swc1   $f2, 0x68($sp)
/* 0214 */ lw     $t8, 0x0($t7)
/* 0218 */ or     $a0, $s0, $zero
/* 021C */ addiu  $a1, $zero, 0x1D3
/* 0220 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0224 */ addiu  $a2, $zero, 0x7F
/* 0228 */ addiu  $a3, $s1, 0x4
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x30($sp)
/* 0238 */ b      .L28C
/* 023C */ lwc1   $f2, 0x68($sp)
.L240:
/* 0240 */ mtc1   $at, $f6
/* 0244 */ nop
/* 0248 */ c.le.s $f6, $f0
/* 024C */ nop
/* 0250 */ bc1fl  .L290
/* 0254 */ lw     $a0, 0x0($s1)
/* 0258 */ lbu    $t0, 0xB($s1)
/* 025C */ beql   $t0, $zero, .L290
/* 0260 */ lw     $a0, 0x0($s1)
/* 0264 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0268 */ swc1   $f2, 0x68($sp)
/* 026C */ lw     $t1, 0x0($t1)
/* 0270 */ lw     $t2, 0x0($t1)
/* 0274 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x30($sp)
/* 0284 */ lwc1   $f2, 0x68($sp)
/* 0288 */ sw     $zero, 0x4($s1)
.L28C:
/* 028C */ lw     $a0, 0x0($s1)
.L290:
/* 0290 */ lui    $at, 0x4296
/* 0294 */ beql   $a0, $zero, .L2B4
/* 0298 */ lbu    $v0, 0xA($s1)
/* 029C */ lhu    $t3, 0xB0($a0)
/* 02A0 */ andi   $t4, $t3, 0x40
/* 02A4 */ beql   $t4, $zero, .L2B4
/* 02A8 */ lbu    $v0, 0xA($s1)
/* 02AC */ sw     $zero, 0x0($s1)
/* 02B0 */ lbu    $v0, 0xA($s1)
.L2B4:
/* 02B4 */ beql   $v0, $zero, .L2D4
/* 02B8 */ mtc1   $at, $f8
/* 02BC */ addiu  $at, $zero, 0x1
/* 02C0 */ beql   $v0, $at, .L3A8
/* 02C4 */ lui    $at, 0xC000
/* 02C8 */ b      .L6AC
/* 02CC */ lw     $ra, 0x34($sp)
/* 02D0 */ mtc1   $at, $f8
.L2D4:
/* 02D4 */ lui    $at, 0x42BE
/* 02D8 */ c.lt.s $f2, $f8
/* 02DC */ nop
/* 02E0 */ bc1fl  .L36C
/* 02E4 */ mtc1   $at, $f4
/* 02E8 */ lw     $t5, 0x0($s1)
/* 02EC */ bnel   $t5, $zero, .L36C
/* 02F0 */ mtc1   $at, $f4
/* 02F4 */ lw     $t9, GOT_func_800233F4($gp)
/* 02F8 */ addiu  $a0, $zero, 0x28
/* 02FC */ addiu  $a1, $zero, 0x263
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x30($sp)
/* 030C */ addiu  $t6, $zero, 0x2
/* 0310 */ sb     $t6, 0x4($v0)
/* 0314 */ lwc1   $f10, 0xC($s0)
/* 0318 */ addiu  $t7, $zero, 0x8C
/* 031C */ addiu  $t8, $zero, -0x1
/* 0320 */ swc1   $f10, 0x8($v0)
/* 0324 */ lwc1   $f16, 0x10($s0)
/* 0328 */ or     $a0, $v0, $zero
/* 032C */ addiu  $a1, $zero, 0x5
/* 0330 */ swc1   $f16, 0xC($v0)
/* 0334 */ lwc1   $f18, 0x14($s0)
/* 0338 */ sh     $t7, 0x1E($v0)
/* 033C */ sh     $t8, 0x22($v0)
/* 0340 */ swc1   $f18, 0x10($v0)
/* 0344 */ lw     $t9, GOT_func_800213EC($gp)
/* 0348 */ lw     $t0, 0x30($s0)
/* 034C */ lb     $a2, 0xAC($s0)
/* 0350 */ addiu  $a3, $zero, -0x1
/* 0354 */ jalr   $t9
/* 0358 */ sw     $t0, 0x10($sp)
/* 035C */ lw     $gp, 0x30($sp)
/* 0360 */ b      .L6A8
/* 0364 */ sw     $v0, 0x0($s1)
/* 0368 */ mtc1   $at, $f4
.L36C:
/* 036C */ nop
/* 0370 */ c.le.s $f4, $f2
/* 0374 */ nop
/* 0378 */ bc1fl  .L6AC
/* 037C */ lw     $ra, 0x34($sp)
/* 0380 */ lw     $a0, 0x0($s1)
/* 0384 */ beql   $a0, $zero, .L6AC
/* 0388 */ lw     $ra, 0x34($sp)
/* 038C */ lw     $t9, GOT_func_80022338($gp)
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x30($sp)
/* 039C */ b      .L6A8
/* 03A0 */ sw     $zero, 0x0($s1)
/* 03A4 */ lui    $at, 0xC000
.L3A8:
/* 03A8 */ mtc1   $at, $f6
/* 03AC */ or     $a0, $s0, $zero
/* 03B0 */ or     $a1, $zero, $zero
/* 03B4 */ swc1   $f6, 0x54($sp)
/* 03B8 */ lbu    $t1, 0xB($s1)
/* 03BC */ or     $a2, $zero, $zero
/* 03C0 */ or     $a3, $zero, $zero
/* 03C4 */ sb     $t1, 0xD($s1)
/* 03C8 */ lw     $t9, GOT_func_80025F40($gp)
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ beqz   $v0, .L3EC
/* 03D8 */ lw     $gp, 0x30($sp)
/* 03DC */ lbu    $t2, 0xB($s1)
/* 03E0 */ addiu  $t9, $zero, 0x1
/* 03E4 */ subu   $t3, $t9, $t2
/* 03E8 */ sb     $t3, 0xB($s1)
.L3EC:
/* 03EC */ lbu    $v1, 0xB($s1)
/* 03F0 */ beql   $v1, $zero, .L454
/* 03F4 */ lbu    $t8, 0xD($s1)
/* 03F8 */ lh     $t4, 0x8($s1)
/* 03FC */ bgtzl  $t4, .L454
/* 0400 */ lbu    $t8, 0xD($s1)
/* 0404 */ lbu    $t5, 0xC($s1)
/* 0408 */ beql   $t5, $zero, .L454
/* 040C */ lbu    $t8, 0xD($s1)
/* 0410 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0414 */ sb     $zero, 0xC($s1)
/* 0418 */ sw     $zero, 0x18($sp)
/* 041C */ lw     $t6, 0x0($t6)
/* 0420 */ sw     $zero, 0x14($sp)
/* 0424 */ sw     $zero, 0x10($sp)
/* 0428 */ lw     $t7, 0x0($t6)
/* 042C */ or     $a0, $s0, $zero
/* 0430 */ addiu  $a1, $zero, 0x424
/* 0434 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0438 */ addiu  $a2, $zero, 0x7F
/* 043C */ or     $a3, $zero, $zero
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ lw     $gp, 0x30($sp)
/* 044C */ lbu    $v1, 0xB($s1)
/* 0450 */ lbu    $t8, 0xD($s1)
.L454:
/* 0454 */ beql   $t8, $v1, .L6AC
/* 0458 */ lw     $ra, 0x34($sp)
/* 045C */ beql   $v1, $zero, .L5E4
/* 0460 */ lw     $a0, 0x4($s1)
/* 0464 */ lw     $t9, GOT_dllLoad($gp)
/* 0468 */ addiu  $a0, $zero, 0x1011
/* 046C */ addiu  $a1, $zero, 0x1
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ addiu  $t0, $zero, -0x1
/* 047C */ sw     $v0, 0x5C($sp)
/* 0480 */ sw     $t0, 0x10($sp)
/* 0484 */ sw     $zero, 0x14($sp)
/* 0488 */ lw     $t1, 0x0($v0)
/* 048C */ lui    $a3, 0x1
/* 0490 */ lw     $gp, 0x30($sp)
/* 0494 */ lw     $t9, 0x4($t1)
/* 0498 */ ori    $a3, $a3, 0x4
/* 049C */ or     $a0, $s0, $zero
/* 04A0 */ addiu  $a1, $zero, 0x1
/* 04A4 */ jalr   $t9
/* 04A8 */ addiu  $a2, $sp, 0x44
/* 04AC */ lw     $gp, 0x30($sp)
/* 04B0 */ lw     $a0, 0x5C($sp)
/* 04B4 */ lw     $t9, GOT_dllFree($gp)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x30($sp)
/* 04C4 */ or     $v1, $zero, $zero
.L4C8:
/* 04C8 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 04CC */ addiu  $t2, $zero, -0x1
/* 04D0 */ sw     $t2, 0x10($sp)
/* 04D4 */ lw     $t3, 0x0($t3)
/* 04D8 */ sw     $zero, 0x14($sp)
/* 04DC */ sw     $v1, 0x60($sp)
/* 04E0 */ lw     $t4, 0x0($t3)
/* 04E4 */ or     $a0, $s0, $zero
/* 04E8 */ addiu  $a1, $zero, 0x1A3
/* 04EC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 04F0 */ or     $a2, $zero, $zero
/* 04F4 */ or     $a3, $zero, $zero
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ lw     $v1, 0x60($sp)
/* 0504 */ addiu  $at, $zero, 0x64
/* 0508 */ lw     $gp, 0x30($sp)
/* 050C */ addiu  $v1, $v1, 0x1
/* 0510 */ bne    $v1, $at, .L4C8
/* 0514 */ nop
/* 0518 */ lw     $a0, 0x10($s1)
/* 051C */ addiu  $at, $zero, -0x1
/* 0520 */ beql   $a0, $at, .L558
/* 0524 */ lw     $t7, 0x0($s1)
/* 0528 */ lw     $t9, GOT_func_800147EC($gp)
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ bnez   $v0, .L554
/* 0538 */ lw     $gp, 0x30($sp)
/* 053C */ lw     $t9, GOT_func_80014670($gp)
/* 0540 */ lw     $a0, 0x10($s1)
/* 0544 */ addiu  $a1, $zero, 0x1
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $gp, 0x30($sp)
.L554:
/* 0554 */ lw     $t7, 0x0($s1)
.L558:
/* 0558 */ addiu  $t5, $zero, 0x1
/* 055C */ addiu  $t6, $zero, 0x1
/* 0560 */ sb     $t5, 0xC($s1)
/* 0564 */ bnez   $t7, .L6A8
/* 0568 */ sh     $t6, 0x8($s1)
/* 056C */ lw     $t9, GOT_func_800233F4($gp)
/* 0570 */ addiu  $a0, $zero, 0x28
/* 0574 */ addiu  $a1, $zero, 0x263
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ lw     $gp, 0x30($sp)
/* 0584 */ addiu  $t8, $zero, 0x2
/* 0588 */ sb     $t8, 0x4($v0)
/* 058C */ lwc1   $f8, 0xC($s0)
/* 0590 */ addiu  $t0, $zero, 0x12A
/* 0594 */ addiu  $t1, $zero, -0x1
/* 0598 */ swc1   $f8, 0x8($v0)
/* 059C */ lwc1   $f10, 0x10($s0)
/* 05A0 */ or     $a0, $v0, $zero
/* 05A4 */ addiu  $a1, $zero, 0x5
/* 05A8 */ swc1   $f10, 0xC($v0)
/* 05AC */ lwc1   $f16, 0x14($s0)
/* 05B0 */ sh     $t0, 0x1E($v0)
/* 05B4 */ sh     $t1, 0x22($v0)
/* 05B8 */ swc1   $f16, 0x10($v0)
/* 05BC */ lw     $t9, GOT_func_800213EC($gp)
/* 05C0 */ lw     $t2, 0x30($s0)
/* 05C4 */ lb     $a2, 0xAC($s0)
/* 05C8 */ addiu  $a3, $zero, -0x1
/* 05CC */ jalr   $t9
/* 05D0 */ sw     $t2, 0x10($sp)
/* 05D4 */ lw     $gp, 0x30($sp)
/* 05D8 */ b      .L6A8
/* 05DC */ sw     $v0, 0x0($s1)
/* 05E0 */ lw     $a0, 0x4($s1)
.L5E4:
/* 05E4 */ beqz   $a0, .L60C
/* 05E8 */ nop
/* 05EC */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 05F0 */ lw     $t3, 0x0($t3)
/* 05F4 */ lw     $t4, 0x0($t3)
/* 05F8 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x30($sp)
/* 0608 */ sw     $zero, 0x4($s1)
.L60C:
/* 060C */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 0610 */ or     $a0, $s0, $zero
/* 0614 */ lw     $t5, 0x0($t5)
/* 0618 */ lw     $t6, 0x0($t5)
/* 061C */ lw     $t9, 0x18($t6)  # gDLL_modgfx[5]
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ lw     $gp, 0x30($sp)
/* 062C */ or     $a0, $s0, $zero
/* 0630 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 0634 */ lw     $t7, 0x0($t7)
/* 0638 */ lw     $t8, 0x0($t7)
/* 063C */ lw     $t9, 0x14($t8)  # gDLL_expgfx[4]
/* 0640 */ jalr   $t9
/* 0644 */ nop
/* 0648 */ lw     $a0, 0x10($s1)
/* 064C */ addiu  $at, $zero, -0x1
/* 0650 */ lw     $gp, 0x30($sp)
/* 0654 */ beql   $a0, $at, .L68C
/* 0658 */ lw     $a0, 0x0($s1)
/* 065C */ lw     $t9, GOT_func_800147EC($gp)
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ beqz   $v0, .L688
/* 066C */ lw     $gp, 0x30($sp)
/* 0670 */ lw     $t9, GOT_func_80014670($gp)
/* 0674 */ lw     $a0, 0x10($s1)
/* 0678 */ or     $a1, $zero, $zero
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x30($sp)
.L688:
/* 0688 */ lw     $a0, 0x0($s1)
.L68C:
/* 068C */ beql   $a0, $zero, .L6AC
/* 0690 */ lw     $ra, 0x34($sp)
/* 0694 */ lw     $t9, GOT_func_80022338($gp)
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x30($sp)
/* 06A4 */ sw     $zero, 0x0($s1)
.L6A8:
/* 06A8 */ lw     $ra, 0x34($sp)
.L6AC:
/* 06AC */ lw     $s0, 0x28($sp)
/* 06B0 */ lw     $s1, 0x2C($sp)
/* 06B4 */ jr     $ra
/* 06B8 */ addiu  $sp, $sp, 0x70

# export 2
glabel WL_WallTorch_update
/* 06BC */ sw     $a0, 0x0($sp)
/* 06C0 */ jr     $ra
/* 06C4 */ nop

# export 3
glabel WL_WallTorch_print
/* 06C8 */ lui    $gp, 0x0
/* 06CC */ ori    $gp, $gp, 0x0
/* 06D0 */ nop
/* 06D4 */ addiu  $sp, $sp, -0x88
/* 06D8 */ sw     $s0, 0x20($sp)
/* 06DC */ or     $s0, $a0, $zero
/* 06E0 */ sw     $ra, 0x2C($sp)
/* 06E4 */ sw     $gp, 0x28($sp)
/* 06E8 */ sw     $s1, 0x24($sp)
/* 06EC */ lb     $t6, 0x9F($sp)
/* 06F0 */ lw     $s1, 0xB8($s0)
/* 06F4 */ lw     $t7, 0x98($sp)
/* 06F8 */ bnez   $t6, .L708
/* 06FC */ lui    $at, 0x3F80
/* 0700 */ b      .L93C
/* 0704 */ sh     $zero, 0x8($s1)
.L708:
/* 0708 */ lw     $t9, GOT_func_80035000($gp)
/* 070C */ mtc1   $at, $f4
/* 0710 */ or     $a0, $s0, $zero
/* 0714 */ sw     $t7, 0x10($sp)
/* 0718 */ jalr   $t9
/* 071C */ swc1   $f4, 0x14($sp)
/* 0720 */ lbu    $t8, 0xB($s1)
/* 0724 */ lw     $gp, 0x28($sp)
/* 0728 */ addiu  $a3, $sp, 0x74
/* 072C */ beql   $t8, $zero, .L940
/* 0730 */ lw     $ra, 0x2C($sp)
/* 0734 */ lw     $at, GOT_D_80092A70($gp)
/* 0738 */ lwc1   $f10, 0x14($s0)
/* 073C */ lwc1   $f6, 0xC($s0)
/* 0740 */ lwc1   $f8, 0x0($at)
/* 0744 */ lw     $at, GOT_D_80092A74($gp)
/* 0748 */ lwc1   $f14, 0x10($s0)
/* 074C */ addiu  $t9, $sp, 0x70
/* 0750 */ lwc1   $f16, 0x0($at)
/* 0754 */ sw     $t9, 0x10($sp)
/* 0758 */ sub.s  $f12, $f6, $f8
/* 075C */ lw     $t9, GOT_func_80002D14($gp)
/* 0760 */ addiu  $t0, $sp, 0x6C
/* 0764 */ sub.s  $f0, $f10, $f16
/* 0768 */ sw     $t0, 0x14($sp)
/* 076C */ swc1   $f12, 0x80($sp)
/* 0770 */ swc1   $f14, 0x7C($sp)
/* 0774 */ mfc1   $a2, $f0
/* 0778 */ jalr   $t9
/* 077C */ swc1   $f0, 0x78($sp)
/* 0780 */ lw     $gp, 0x28($sp)
/* 0784 */ addiu  $t1, $sp, 0x58
/* 0788 */ sw     $t1, 0x10($sp)
/* 078C */ lw     $t9, GOT_func_80002E94($gp)
/* 0790 */ lwc1   $f12, 0x74($sp)
/* 0794 */ lwc1   $f14, 0x70($sp)
/* 0798 */ lw     $a2, 0x6C($sp)
/* 079C */ addiu  $a3, $sp, 0x5C
/* 07A0 */ jalr   $t9
/* 07A4 */ sw     $zero, 0x14($sp)
/* 07A8 */ lw     $gp, 0x28($sp)
/* 07AC */ lw     $a0, 0x5C($sp)
/* 07B0 */ lw     $a1, 0x58($sp)
/* 07B4 */ lw     $t9, GOT_func_8005DD4C($gp)
/* 07B8 */ or     $a2, $s0, $zero
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ lw     $gp, 0x28($sp)
/* 07C8 */ sw     $v0, 0x50($sp)
/* 07CC */ lw     $a2, 0x14($s0)
/* 07D0 */ lw     $t9, GOT_func_800036A4($gp)
/* 07D4 */ lwc1   $f14, 0x10($s0)
/* 07D8 */ lwc1   $f12, 0xC($s0)
/* 07DC */ addiu  $t2, $sp, 0x64
/* 07E0 */ addiu  $t3, $sp, 0x60
/* 07E4 */ sw     $t3, 0x14($sp)
/* 07E8 */ sw     $t2, 0x10($sp)
/* 07EC */ jalr   $t9
/* 07F0 */ addiu  $a3, $sp, 0x68
/* 07F4 */ lui    $at, 0x41A0
/* 07F8 */ mtc1   $at, $f0
/* 07FC */ lwc1   $f18, 0x68($sp)
/* 0800 */ lwc1   $f6, 0x64($sp)
/* 0804 */ lwc1   $f10, 0x60($sp)
/* 0808 */ mul.s  $f4, $f18, $f0
/* 080C */ lwc1   $f2, 0x78($sp)
/* 0810 */ lw     $gp, 0x28($sp)
/* 0814 */ mul.s  $f8, $f6, $f0
/* 0818 */ lwc1   $f12, 0x80($sp)
/* 081C */ lw     $t9, GOT_func_80002D14($gp)
/* 0820 */ mul.s  $f16, $f10, $f0
/* 0824 */ lwc1   $f14, 0x7C($sp)
/* 0828 */ addiu  $t4, $sp, 0x70
/* 082C */ addiu  $t5, $sp, 0x6C
/* 0830 */ sw     $t5, 0x14($sp)
/* 0834 */ sw     $t4, 0x10($sp)
/* 0838 */ addiu  $a3, $sp, 0x74
/* 083C */ add.s  $f2, $f2, $f16
/* 0840 */ add.s  $f12, $f12, $f4
/* 0844 */ mfc1   $a2, $f2
/* 0848 */ jalr   $t9
/* 084C */ add.s  $f14, $f14, $f8
/* 0850 */ lw     $gp, 0x28($sp)
/* 0854 */ addiu  $t6, $sp, 0x54
/* 0858 */ sw     $t6, 0x14($sp)
/* 085C */ lw     $t9, GOT_func_80002E94($gp)
/* 0860 */ lwc1   $f12, 0x74($sp)
/* 0864 */ lwc1   $f14, 0x70($sp)
/* 0868 */ lw     $a2, 0x6C($sp)
/* 086C */ or     $a3, $zero, $zero
/* 0870 */ jalr   $t9
/* 0874 */ sw     $zero, 0x10($sp)
/* 0878 */ lh     $v0, 0x8($s1)
/* 087C */ lw     $gp, 0x28($sp)
/* 0880 */ blez   $v0, .L89C
/* 0884 */ nop
/* 0888 */ lw     $t7, GOT_D_8008C950($gp)
/* 088C */ lbu    $t7, 0x0($t7)
/* 0890 */ subu   $t8, $v0, $t7
/* 0894 */ b      .L93C
/* 0898 */ sh     $t8, 0x8($s1)
.L89C:
/* 089C */ lw     $t9, GOT_func_8005DE94($gp)
/* 08A0 */ lw     $a0, 0x5C($sp)
/* 08A4 */ lw     $a1, 0x58($sp)
/* 08A8 */ jalr   $t9
/* 08AC */ nop
/* 08B0 */ beqz   $v0, .L91C
/* 08B4 */ lw     $gp, 0x28($sp)
/* 08B8 */ lw     $v0, 0x54($sp)
/* 08BC */ lw     $t9, 0x50($sp)
/* 08C0 */ blez   $v0, .L91C
/* 08C4 */ slt    $at, $v0, $t9
/* 08C8 */ beqz   $at, .L91C
/* 08CC */ addiu  $t0, $zero, -0x1
/* 08D0 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 08D4 */ mtc1   $zero, $f0
/* 08D8 */ lui    $at, 0x4150
/* 08DC */ mtc1   $at, $f18
/* 08E0 */ lw     $t1, 0x0($t1)
/* 08E4 */ sw     $t0, 0x10($sp)
/* 08E8 */ sw     $zero, 0x14($sp)
/* 08EC */ swc1   $f0, 0x44($sp)
/* 08F0 */ swc1   $f0, 0x4C($sp)
/* 08F4 */ swc1   $f18, 0x48($sp)
/* 08F8 */ lw     $t2, 0x0($t1)
/* 08FC */ or     $a0, $s0, $zero
/* 0900 */ addiu  $a1, $zero, 0x1F7
/* 0904 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0908 */ addiu  $a2, $sp, 0x38
/* 090C */ addiu  $a3, $zero, 0x12
/* 0910 */ jalr   $t9
/* 0914 */ nop
/* 0918 */ lw     $gp, 0x28($sp)
.L91C:
/* 091C */ lw     $t9, GOT_mathRnd($gp)
/* 0920 */ addiu  $a0, $zero, -0xA
/* 0924 */ addiu  $a1, $zero, 0xA
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ lw     $gp, 0x28($sp)
/* 0934 */ addiu  $t3, $v0, 0x3C
/* 0938 */ sh     $t3, 0x8($s1)
.L93C:
/* 093C */ lw     $ra, 0x2C($sp)
.L940:
/* 0940 */ lw     $s0, 0x20($sp)
/* 0944 */ lw     $s1, 0x24($sp)
/* 0948 */ jr     $ra
/* 094C */ addiu  $sp, $sp, 0x88

# export 4
glabel WL_WallTorch_free
/* 0950 */ lui    $gp, 0x0
/* 0954 */ ori    $gp, $gp, 0x0
/* 0958 */ nop
/* 095C */ addiu  $sp, $sp, -0x28
/* 0960 */ sw     $ra, 0x1C($sp)
/* 0964 */ sw     $gp, 0x18($sp)
/* 0968 */ sw     $a0, 0x28($sp)
/* 096C */ sw     $a1, 0x2C($sp)
/* 0970 */ lw     $t6, 0x28($sp)
/* 0974 */ lw     $v0, 0xB8($t6)
/* 0978 */ lw     $a2, 0x4($v0)
/* 097C */ beql   $a2, $zero, .L9B0
/* 0980 */ lw     $t0, 0x2C($sp)
/* 0984 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0988 */ sw     $v0, 0x24($sp)
/* 098C */ or     $a0, $a2, $zero
/* 0990 */ lw     $t7, 0x0($t7)
/* 0994 */ lw     $t8, 0x0($t7)
/* 0998 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 099C */ jalr   $t9
/* 09A0 */ nop
/* 09A4 */ lw     $gp, 0x18($sp)
/* 09A8 */ lw     $v0, 0x24($sp)
/* 09AC */ lw     $t0, 0x2C($sp)
.L9B0:
/* 09B0 */ bnel   $t0, $zero, .L9E0
/* 09B4 */ lbu    $t1, 0xA($v0)
/* 09B8 */ lw     $a0, 0x0($v0)
/* 09BC */ beql   $a0, $zero, .L9E0
/* 09C0 */ lbu    $t1, 0xA($v0)
/* 09C4 */ lw     $t9, GOT_func_80022338($gp)
/* 09C8 */ sw     $v0, 0x24($sp)
/* 09CC */ jalr   $t9
/* 09D0 */ nop
/* 09D4 */ lw     $gp, 0x18($sp)
/* 09D8 */ lw     $v0, 0x24($sp)
/* 09DC */ lbu    $t1, 0xA($v0)
.L9E0:
/* 09E0 */ bnez   $t1, .LA08
/* 09E4 */ nop
/* 09E8 */ lw     $t2, GOT_gDLL_modgfx($gp)
/* 09EC */ lw     $a0, 0x28($sp)
/* 09F0 */ lw     $t2, 0x0($t2)
/* 09F4 */ lw     $t3, 0x0($t2)
/* 09F8 */ lw     $t9, 0x18($t3)  # gDLL_modgfx[5]
/* 09FC */ jalr   $t9
/* 0A00 */ nop
/* 0A04 */ lw     $gp, 0x18($sp)
.LA08:
/* 0A08 */ lw     $t4, GOT_gDLL_expgfx($gp)
/* 0A0C */ lw     $a0, 0x28($sp)
/* 0A10 */ lw     $t4, 0x0($t4)
/* 0A14 */ lw     $t5, 0x0($t4)
/* 0A18 */ lw     $t9, 0x18($t5)  # gDLL_expgfx[5]
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ lw     $gp, 0x18($sp)
/* 0A28 */ lw     $ra, 0x1C($sp)
/* 0A2C */ addiu  $sp, $sp, 0x28
/* 0A30 */ jr     $ra
/* 0A34 */ nop

# export 5
glabel WL_WallTorch_getModelFlags
/* 0A38 */ lw     $v1, 0x4C($a0)
/* 0A3C */ lh     $v0, 0x1C($v1)
/* 0A40 */ andi   $t6, $v0, 0x2
/* 0A44 */ sll    $t7, $t6, 10
/* 0A48 */ ori    $v0, $t7, 0x401
/* 0A4C */ jr     $ra
/* 0A50 */ nop

# export 6
glabel WL_WallTorch_getStateSize
/* 0A54 */ sw     $a0, 0x0($sp)
/* 0A58 */ sw     $a1, 0x4($sp)
/* 0A5C */ addiu  $v0, $zero, 0x14
/* 0A60 */ jr     $ra
/* 0A64 */ nop
/* 0A68 */ nop
/* 0A6C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
