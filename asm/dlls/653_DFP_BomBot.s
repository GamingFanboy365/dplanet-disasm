# DLL 653 (id 0x81BC): DFP_BomBot (objects: DFP_BomBot)
# text 0x610, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFP_BomBot_ctor
dll_dtor   DFP_BomBot_dtor
dll_export DFP_BomBot_setup  # 0
dll_export DFP_BomBot_control  # 1
dll_export DFP_BomBot_update  # 2
dll_export DFP_BomBot_print  # 3
dll_export DFP_BomBot_free  # 4
dll_export DFP_BomBot_getModelFlags  # 5
dll_export DFP_BomBot_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import func_80023914, 0x14
got_import D_8008C958, 0x18
got_import func_80022338, 0x1C
got_import func_8001621C, 0x20
got_import gDLL_amsfx, 0x24
got_import func_80060B20, 0x28
got_import gDLL_partfx, 0x2C
got_import func_80016298, 0x30
got_import func_80025F40, 0x34
got_import func_80014670, 0x38
got_import func_800147EC, 0x3C
got_import func_80035000, 0x40
got_import gDLL_modgfx, 0x44
got_import gDLL_expgfx, 0x48
dll_gp_relocs
    .word DFP_BomBot_setup
    .word DFP_BomBot_control
    .word DFP_BomBot_print
    .word DFP_BomBot_free
dll_data_relocs
dll_got_end

dll_text

glabel DFP_BomBot_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_BomBot_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_BomBot_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ or     $a3, $a0, $zero
/* 0040 */ lb     $t7, 0x18($a2)
/* 0044 */ lw     $v0, 0xB8($a3)
/* 0048 */ addiu  $a0, $zero, 0x1003
/* 004C */ sll    $t8, $t7, 10
/* 0050 */ sh     $t8, 0x0($a3)
/* 0054 */ lb     $t9, 0x19($a2)
/* 0058 */ addiu  $a1, $zero, 0x1
/* 005C */ sb     $t9, 0xA($v0)
/* 0060 */ lh     $t0, 0x1E($a2)
/* 0064 */ sh     $t0, 0x4($v0)
/* 0068 */ lh     $t1, 0x20($a2)
/* 006C */ sh     $t1, 0x6($v0)
/* 0070 */ lw     $t9, GOT_dllLoad($gp)
/* 0074 */ sw     $a3, 0x20($sp)
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ lw     $a3, 0x20($sp)
/* 0088 */ lw     $at, GOT_data($gp)
/* 008C */ sw     $v0, %lo(data_0)($at)
/* 0090 */ lhu    $t2, 0xB0($a3)
/* 0094 */ ori    $t3, $t2, 0x2000
/* 0098 */ sh     $t3, 0xB0($a3)
/* 009C */ lw     $ra, 0x1C($sp)
/* 00A0 */ jr     $ra
/* 00A4 */ addiu  $sp, $sp, 0x20

# export 1
glabel DFP_BomBot_control
/* 00A8 */ lui    $gp, 0x0
/* 00AC */ ori    $gp, $gp, 0x0
/* 00B0 */ nop
/* 00B4 */ addiu  $sp, $sp, -0x58
/* 00B8 */ sw     $s0, 0x28($sp)
/* 00BC */ or     $s0, $a0, $zero
/* 00C0 */ sw     $ra, 0x34($sp)
/* 00C4 */ sw     $gp, 0x30($sp)
/* 00C8 */ sw     $s1, 0x2C($sp)
/* 00CC */ lw     $t9, GOT_func_80023914($gp)
/* 00D0 */ lw     $s1, 0xB8($s0)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lh     $v1, 0x8($s1)
/* 00E0 */ lw     $gp, 0x30($sp)
/* 00E4 */ or     $a2, $v0, $zero
/* 00E8 */ beqz   $v1, .L144
/* 00EC */ nop
/* 00F0 */ lw     $v0, GOT_D_8008C958($gp)
/* 00F4 */ lwc1   $f4, 0x0($v0)
/* 00F8 */ trunc.w.s $f6, $f4
/* 00FC */ mfc1   $t7, $f6
/* 0100 */ nop
/* 0104 */ sll    $t8, $t7, 16
/* 0108 */ sra    $t9, $t8, 16
/* 010C */ subu   $t0, $v1, $t9
/* 0110 */ sh     $t0, 0x8($s1)
/* 0114 */ lh     $t1, 0x8($s1)
/* 0118 */ slti   $at, $t1, 0x2
/* 011C */ beql   $at, $zero, .L4C8
/* 0120 */ lw     $ra, 0x34($sp)
/* 0124 */ lw     $t9, GOT_func_80022338($gp)
/* 0128 */ or     $a0, $s0, $zero
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ lw     $gp, 0x30($sp)
/* 0138 */ addiu  $t2, $zero, 0x1
/* 013C */ b      .L4C4
/* 0140 */ sh     $t2, 0x8($s1)
.L144:
/* 0144 */ beql   $v0, $zero, .L4C8
/* 0148 */ lw     $ra, 0x34($sp)
/* 014C */ lw     $t9, GOT_func_8001621C($gp)
/* 0150 */ addiu  $a1, $s0, 0x18
/* 0154 */ sw     $a1, 0x40($sp)
/* 0158 */ jalr   $t9
/* 015C */ addiu  $a0, $a2, 0x18
/* 0160 */ swc1   $f0, 0x4C($sp)
/* 0164 */ lw     $a0, 0x0($s1)
/* 0168 */ lw     $gp, 0x30($sp)
/* 016C */ lui    $at, 0x42B4
/* 0170 */ bnel   $a0, $zero, .L1D4
/* 0174 */ mtc1   $at, $f10
/* 0178 */ lui    $at, 0x42B4
/* 017C */ mtc1   $at, $f8
/* 0180 */ nop
/* 0184 */ c.lt.s $f0, $f8
/* 0188 */ nop
/* 018C */ bc1f   .L208
/* 0190 */ nop
/* 0194 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0198 */ sw     $zero, 0x10($sp)
/* 019C */ sw     $zero, 0x14($sp)
/* 01A0 */ lw     $t3, 0x0($t3)
/* 01A4 */ sw     $zero, 0x18($sp)
/* 01A8 */ or     $a0, $s0, $zero
/* 01AC */ lw     $t4, 0x0($t3)
/* 01B0 */ addiu  $a1, $zero, 0x424
/* 01B4 */ addiu  $a2, $zero, 0x7F
/* 01B8 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 01BC */ or     $a3, $s1, $zero
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ b      .L208
/* 01CC */ lw     $gp, 0x30($sp)
/* 01D0 */ mtc1   $at, $f10
.L1D4:
/* 01D4 */ nop
/* 01D8 */ c.le.s $f10, $f0
/* 01DC */ nop
/* 01E0 */ bc1f   .L208
/* 01E4 */ nop
/* 01E8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 01EC */ lw     $t5, 0x0($t5)
/* 01F0 */ lw     $t6, 0x0($t5)
/* 01F4 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x30($sp)
/* 0204 */ sw     $zero, 0x0($s1)
.L208:
/* 0208 */ lw     $t9, GOT_func_80060B20($gp)
/* 020C */ lw     $a0, GOT_ro($gp)
/* 0210 */ lw     $a1, 0xDC($s0)
/* 0214 */ addiu  $a2, $sp, 0x4C
/* 0218 */ jalr   $t9
/* 021C */ addiu  $a0, $a0, %lo(ro_0)
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ addiu  $t7, $zero, -0x1
/* 0228 */ sw     $t7, 0x10($sp)
/* 022C */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0230 */ sw     $zero, 0x14($sp)
/* 0234 */ or     $a0, $s0, $zero
/* 0238 */ lw     $t8, 0x0($t8)
/* 023C */ addiu  $a1, $zero, 0x5EF
/* 0240 */ or     $a2, $zero, $zero
/* 0244 */ lw     $t0, 0x0($t8)
/* 0248 */ addiu  $a3, $zero, 0x4
/* 024C */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $t1, 0xDC($s0)
/* 025C */ lw     $gp, 0x30($sp)
/* 0260 */ beql   $t1, $zero, .L2D0
/* 0264 */ lbu    $v0, 0xA($s1)
/* 0268 */ lw     $t9, GOT_func_80016298($gp)
/* 026C */ lw     $a1, 0x4C($s0)
/* 0270 */ lw     $a0, 0x40($sp)
/* 0274 */ jalr   $t9
/* 0278 */ addiu  $a1, $a1, 0x8
/* 027C */ swc1   $f0, 0x4C($sp)
/* 0280 */ lw     $t2, 0xDC($s0)
/* 0284 */ lw     $gp, 0x30($sp)
/* 0288 */ mtc1   $t2, $f16
/* 028C */ nop
/* 0290 */ cvt.s.w $f18, $f16
/* 0294 */ c.lt.s $f18, $f0
/* 0298 */ nop
/* 029C */ bc1fl  .L2D0
/* 02A0 */ lbu    $v0, 0xA($s1)
/* 02A4 */ mtc1   $zero, $f0
/* 02A8 */ lwc1   $f4, 0x24($s0)
/* 02AC */ lwc1   $f8, 0x28($s0)
/* 02B0 */ lwc1   $f16, 0x2C($s0)
/* 02B4 */ sub.s  $f6, $f0, $f4
/* 02B8 */ sub.s  $f10, $f0, $f8
/* 02BC */ swc1   $f6, 0x24($s0)
/* 02C0 */ sub.s  $f18, $f0, $f16
/* 02C4 */ swc1   $f10, 0x28($s0)
/* 02C8 */ swc1   $f18, 0x2C($s0)
/* 02CC */ lbu    $v0, 0xA($s1)
.L2D0:
/* 02D0 */ addiu  $at, $zero, 0x1
/* 02D4 */ or     $a0, $s0, $zero
/* 02D8 */ beqz   $v0, .L2F0
/* 02DC */ nop
/* 02E0 */ beq    $v0, $at, .L3A4
/* 02E4 */ nop
/* 02E8 */ b      .L470
/* 02EC */ lw     $v0, 0xDC($s0)
.L2F0:
/* 02F0 */ lw     $t9, GOT_func_80025F40($gp)
/* 02F4 */ or     $a1, $zero, $zero
/* 02F8 */ or     $a2, $zero, $zero
/* 02FC */ jalr   $t9
/* 0300 */ or     $a3, $zero, $zero
/* 0304 */ beqz   $v0, .L39C
/* 0308 */ lw     $gp, 0x30($sp)
/* 030C */ lw     $t4, GOT_data($gp)
/* 0310 */ addiu  $t3, $zero, -0x1
/* 0314 */ sw     $t3, 0x10($sp)
/* 0318 */ lw     $t4, %lo(data_0)($t4)
/* 031C */ sw     $zero, 0x14($sp)
/* 0320 */ or     $a0, $s0, $zero
/* 0324 */ lw     $t5, 0x0($t4)
/* 0328 */ addiu  $a1, $zero, 0x1
/* 032C */ or     $a2, $zero, $zero
/* 0330 */ lw     $t9, 0x4($t5)
/* 0334 */ addiu  $a3, $zero, 0x2
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $gp, 0x30($sp)
/* 0344 */ sw     $zero, 0x10($sp)
/* 0348 */ sw     $zero, 0x14($sp)
/* 034C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0350 */ sw     $zero, 0x18($sp)
/* 0354 */ or     $a0, $s0, $zero
/* 0358 */ lw     $t6, 0x0($t6)
/* 035C */ addiu  $a1, $zero, 0x6B6
/* 0360 */ addiu  $a2, $zero, 0x7F
/* 0364 */ lw     $t7, 0x0($t6)
/* 0368 */ or     $a3, $zero, $zero
/* 036C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x30($sp)
/* 037C */ addiu  $t8, $zero, 0x64
/* 0380 */ sh     $t8, 0x8($s1)
/* 0384 */ lw     $t9, GOT_func_80014670($gp)
/* 0388 */ lh     $a0, 0x4($s1)
/* 038C */ addiu  $a1, $zero, 0x1
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x30($sp)
.L39C:
/* 039C */ b      .L470
/* 03A0 */ lw     $v0, 0xDC($s0)
.L3A4:
/* 03A4 */ lw     $t9, GOT_func_800147EC($gp)
/* 03A8 */ lh     $a0, 0x6($s1)
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ beqz   $v0, .L46C
/* 03B8 */ lw     $gp, 0x30($sp)
/* 03BC */ lw     $t9, GOT_func_80025F40($gp)
/* 03C0 */ or     $a0, $s0, $zero
/* 03C4 */ or     $a1, $zero, $zero
/* 03C8 */ or     $a2, $zero, $zero
/* 03CC */ jalr   $t9
/* 03D0 */ or     $a3, $zero, $zero
/* 03D4 */ beqz   $v0, .L46C
/* 03D8 */ lw     $gp, 0x30($sp)
/* 03DC */ lw     $t1, GOT_data($gp)
/* 03E0 */ addiu  $t0, $zero, -0x1
/* 03E4 */ sw     $t0, 0x10($sp)
/* 03E8 */ lw     $t1, %lo(data_0)($t1)
/* 03EC */ sw     $zero, 0x14($sp)
/* 03F0 */ or     $a0, $s0, $zero
/* 03F4 */ lw     $t2, 0x0($t1)
/* 03F8 */ addiu  $a1, $zero, 0x1
/* 03FC */ or     $a2, $zero, $zero
/* 0400 */ lw     $t9, 0x4($t2)
/* 0404 */ addiu  $a3, $zero, 0x2
/* 0408 */ jalr   $t9
/* 040C */ nop
/* 0410 */ lw     $gp, 0x30($sp)
/* 0414 */ sw     $zero, 0x10($sp)
/* 0418 */ sw     $zero, 0x14($sp)
/* 041C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0420 */ sw     $zero, 0x18($sp)
/* 0424 */ or     $a0, $s0, $zero
/* 0428 */ lw     $t3, 0x0($t3)
/* 042C */ addiu  $a1, $zero, 0x6B6
/* 0430 */ addiu  $a2, $zero, 0x7F
/* 0434 */ lw     $t4, 0x0($t3)
/* 0438 */ or     $a3, $zero, $zero
/* 043C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ lw     $gp, 0x30($sp)
/* 044C */ addiu  $t5, $zero, 0x64
/* 0450 */ sh     $t5, 0x8($s1)
/* 0454 */ lw     $t9, GOT_func_80014670($gp)
/* 0458 */ lh     $a0, 0x4($s1)
/* 045C */ addiu  $a1, $zero, 0x1
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ lw     $gp, 0x30($sp)
.L46C:
/* 046C */ lw     $v0, 0xDC($s0)
.L470:
/* 0470 */ beql   $v0, $zero, .L4C8
/* 0474 */ lw     $ra, 0x34($sp)
/* 0478 */ lw     $v0, GOT_D_8008C958($gp)
/* 047C */ lwc1   $f4, 0x24($s0)
/* 0480 */ lwc1   $f10, 0xC($s0)
/* 0484 */ lwc1   $f6, 0x0($v0)
/* 0488 */ lwc1   $f18, 0x28($s0)
/* 048C */ mul.s  $f8, $f4, $f6
/* 0490 */ add.s  $f16, $f10, $f8
/* 0494 */ lwc1   $f10, 0x10($s0)
/* 0498 */ swc1   $f16, 0xC($s0)
/* 049C */ lwc1   $f4, 0x0($v0)
/* 04A0 */ lwc1   $f16, 0x2C($s0)
/* 04A4 */ mul.s  $f6, $f18, $f4
/* 04A8 */ add.s  $f8, $f10, $f6
/* 04AC */ lwc1   $f10, 0x14($s0)
/* 04B0 */ swc1   $f8, 0x10($s0)
/* 04B4 */ lwc1   $f18, 0x0($v0)
/* 04B8 */ mul.s  $f4, $f16, $f18
/* 04BC */ add.s  $f6, $f10, $f4
/* 04C0 */ swc1   $f6, 0x14($s0)
.L4C4:
/* 04C4 */ lw     $ra, 0x34($sp)
.L4C8:
/* 04C8 */ lw     $s0, 0x28($sp)
/* 04CC */ lw     $s1, 0x2C($sp)
/* 04D0 */ jr     $ra
/* 04D4 */ addiu  $sp, $sp, 0x58

# export 2
glabel DFP_BomBot_update
/* 04D8 */ sw     $a0, 0x0($sp)
/* 04DC */ jr     $ra
/* 04E0 */ nop

# export 3
glabel DFP_BomBot_print
/* 04E4 */ lui    $gp, 0x0
/* 04E8 */ ori    $gp, $gp, 0x0
/* 04EC */ nop
/* 04F0 */ addiu  $sp, $sp, -0x28
/* 04F4 */ sw     $ra, 0x24($sp)
/* 04F8 */ sw     $gp, 0x20($sp)
/* 04FC */ lw     $v0, 0xB8($a0)
/* 0500 */ lw     $t7, 0x38($sp)
/* 0504 */ lui    $at, 0x3F80
/* 0508 */ lh     $t6, 0x8($v0)
/* 050C */ bnel   $t6, $zero, .L530
/* 0510 */ lw     $ra, 0x24($sp)
/* 0514 */ lw     $t9, GOT_func_80035000($gp)
/* 0518 */ mtc1   $at, $f18
/* 051C */ sw     $t7, 0x10($sp)
/* 0520 */ jalr   $t9
/* 0524 */ swc1   $f18, 0x14($sp)
/* 0528 */ lw     $gp, 0x20($sp)
/* 052C */ lw     $ra, 0x24($sp)
.L530:
/* 0530 */ addiu  $sp, $sp, 0x28
/* 0534 */ jr     $ra
/* 0538 */ nop

# export 4
glabel DFP_BomBot_free
/* 053C */ lui    $gp, 0x0
/* 0540 */ ori    $gp, $gp, 0x0
/* 0544 */ nop
/* 0548 */ addiu  $sp, $sp, -0x28
/* 054C */ sw     $ra, 0x1C($sp)
/* 0550 */ sw     $gp, 0x18($sp)
/* 0554 */ sw     $a0, 0x28($sp)
/* 0558 */ sw     $a1, 0x2C($sp)
/* 055C */ lw     $t6, 0x28($sp)
/* 0560 */ lw     $v0, 0xB8($t6)
/* 0564 */ lw     $a1, 0x0($v0)
/* 0568 */ beqz   $a1, .L59C
/* 056C */ nop
/* 0570 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0574 */ sw     $v0, 0x24($sp)
/* 0578 */ or     $a0, $a1, $zero
/* 057C */ lw     $t7, 0x0($t7)
/* 0580 */ lw     $t8, 0x0($t7)
/* 0584 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lw     $v0, 0x24($sp)
/* 0594 */ lw     $gp, 0x18($sp)
/* 0598 */ sw     $zero, 0x0($v0)
.L59C:
/* 059C */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 05A0 */ lw     $a0, 0x28($sp)
/* 05A4 */ lw     $t0, 0x0($t0)
/* 05A8 */ lw     $t1, 0x0($t0)
/* 05AC */ lw     $t9, 0x18($t1)  # gDLL_modgfx[5]
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ lw     $gp, 0x18($sp)
/* 05BC */ lw     $a0, 0x28($sp)
/* 05C0 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 05C4 */ lw     $t2, 0x0($t2)
/* 05C8 */ lw     $t3, 0x0($t2)
/* 05CC */ lw     $t9, 0x18($t3)  # gDLL_expgfx[5]
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $gp, 0x18($sp)
/* 05DC */ lw     $ra, 0x1C($sp)
/* 05E0 */ addiu  $sp, $sp, 0x28
/* 05E4 */ jr     $ra
/* 05E8 */ nop

# export 5
glabel DFP_BomBot_getModelFlags
/* 05EC */ sw     $a0, 0x0($sp)
/* 05F0 */ or     $v0, $zero, $zero
/* 05F4 */ jr     $ra
/* 05F8 */ nop

# export 6
glabel DFP_BomBot_getStateSize
/* 05FC */ sw     $a0, 0x0($sp)
/* 0600 */ sw     $a1, 0x4($sp)
/* 0604 */ addiu  $v0, $zero, 0xC
/* 0608 */ jr     $ra
/* 060C */ nop

dll_rodata
ro_0:
    .asciz "to %d range %f\n"
    .balign 4

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
