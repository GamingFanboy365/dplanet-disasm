# DLL 435 (id 0x80E2): DFSH_Spirit (objects: DFSH_Spirit, DFSH_SpiritPriz, MMSH_Spirit, MMSH_SpiritPriz, ECSH_SpiritPriz, ECSH_SpiritCup, ECSH_Spirit, GPSH_SpiritPriz ... (17))
# text 0x940, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFSH_Spirit_ctor
dll_dtor   DFSH_Spirit_dtor
dll_export DFSH_Spirit_setup  # 0
dll_export DFSH_Spirit_control  # 1
dll_export DFSH_Spirit_update  # 2
dll_export DFSH_Spirit_print  # 3
dll_export DFSH_Spirit_free  # 4
dll_export DFSH_Spirit_getModelFlags  # 5
dll_export DFSH_Spirit_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_animseq, 0x10
got_import dllLoad, 0x14
got_import D_8008C954, 0x18
got_import func_80021150, 0x1C
got_import func_80022338, 0x20
got_import func_800233F4, 0x24
got_import func_800213EC, 0x28
got_import gDLL_partfx, 0x2C
got_import func_80003800, 0x30
got_import func_80035000, 0x34
got_import mathRnd, 0x38
got_import dllFree, 0x3C
dll_gp_relocs
    .word DFSH_Spirit_setup
    .word DFSH_Spirit_control
    .word DFSH_Spirit_print
    .word DFSH_Spirit_free
dll_data_relocs
dll_got_end

dll_text

glabel DFSH_Spirit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFSH_Spirit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFSH_Spirit_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ lui    $at, 0x3F80
/* 002C */ mtc1   $at, $f0
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ or     $a3, $a0, $zero
/* 0040 */ addiu  $v1, $zero, -0x1
/* 0044 */ lw     $a2, 0xB8($a3)
/* 0048 */ lh     $t6, 0x1A($a1)
/* 004C */ lui    $at, 0x4F80
/* 0050 */ sh     $v1, 0x7A($a2)
/* 0054 */ sh     $t6, 0x76($a2)
/* 0058 */ lbu    $t7, 0x24($a1)
/* 005C */ mtc1   $t7, $f4
/* 0060 */ bgez   $t7, .L74
/* 0064 */ cvt.s.w $f6, $f4
/* 0068 */ mtc1   $at, $f8
/* 006C */ nop
/* 0070 */ add.s  $f6, $f6, $f8
.L74:
/* 0074 */ add.s  $f10, $f6, $f0
/* 0078 */ sw     $v1, 0x28($a2)
/* 007C */ div.s  $f16, $f0, $f10
/* 0080 */ swc1   $f16, 0x24($a2)
/* 0084 */ lw     $v0, 0xDC($a3)
/* 0088 */ bnez   $v0, .LE0
/* 008C */ nop
/* 0090 */ lh     $t8, 0x18($a1)
/* 0094 */ addiu  $at, $zero, 0x1
/* 0098 */ beq    $t8, $at, .LE0
/* 009C */ nop
/* 00A0 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 00A4 */ sw     $a1, 0x2C($sp)
/* 00A8 */ sw     $a3, 0x28($sp)
/* 00AC */ lw     $t9, 0x0($t9)
/* 00B0 */ or     $a0, $a2, $zero
/* 00B4 */ lw     $t0, 0x0($t9)
/* 00B8 */ lw     $t9, 0x1C($t0)  # gDLL_animseq[6]
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $a1, 0x2C($sp)
/* 00C8 */ lw     $a3, 0x28($sp)
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ lh     $t1, 0x18($a1)
/* 00D4 */ addiu  $t2, $t1, 0x1
/* 00D8 */ b      .L17C
/* 00DC */ sw     $t2, 0xDC($a3)
.LE0:
/* 00E0 */ beql   $v0, $zero, .L180
/* 00E4 */ lh     $v0, 0x46($a3)
/* 00E8 */ lh     $t3, 0x18($a1)
/* 00EC */ addiu  $t4, $t3, 0x1
/* 00F0 */ beql   $v0, $t4, .L180
/* 00F4 */ lh     $v0, 0x46($a3)
/* 00F8 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 00FC */ sw     $a1, 0x2C($sp)
/* 0100 */ sw     $a2, 0x24($sp)
/* 0104 */ lw     $t5, 0x0($t5)
/* 0108 */ sw     $a3, 0x28($sp)
/* 010C */ or     $a0, $a2, $zero
/* 0110 */ lw     $t6, 0x0($t5)
/* 0114 */ lw     $t9, 0x24($t6)  # gDLL_animseq[8]
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $a1, 0x2C($sp)
/* 0124 */ addiu  $v1, $zero, -0x1
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ lh     $v0, 0x18($a1)
/* 0130 */ lw     $a2, 0x24($sp)
/* 0134 */ lw     $a3, 0x28($sp)
/* 0138 */ beql   $v1, $v0, .L178
/* 013C */ addiu  $t0, $v0, 0x1
/* 0140 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0144 */ sw     $a1, 0x2C($sp)
/* 0148 */ sw     $a3, 0x28($sp)
/* 014C */ lw     $t7, 0x0($t7)
/* 0150 */ or     $a0, $a2, $zero
/* 0154 */ lw     $t8, 0x0($t7)
/* 0158 */ lw     $t9, 0x1C($t8)  # gDLL_animseq[6]
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $a1, 0x2C($sp)
/* 0168 */ lw     $gp, 0x18($sp)
/* 016C */ lw     $a3, 0x28($sp)
/* 0170 */ lh     $v0, 0x18($a1)
/* 0174 */ addiu  $t0, $v0, 0x1
.L178:
/* 0178 */ sw     $t0, 0xDC($a3)
.L17C:
/* 017C */ lh     $v0, 0x46($a3)
.L180:
/* 0180 */ addiu  $at, $zero, 0x203
/* 0184 */ sb     $zero, 0x37($a3)
/* 0188 */ beq    $v0, $at, .L1CC
/* 018C */ sb     $zero, 0x36($a3)
/* 0190 */ addiu  $at, $zero, 0x1CE
/* 0194 */ beq    $v0, $at, .L1CC
/* 0198 */ addiu  $at, $zero, 0x1D9
/* 019C */ beq    $v0, $at, .L1CC
/* 01A0 */ addiu  $at, $zero, 0x1DF
/* 01A4 */ beq    $v0, $at, .L1CC
/* 01A8 */ addiu  $at, $zero, 0x1E8
/* 01AC */ beq    $v0, $at, .L1CC
/* 01B0 */ addiu  $at, $zero, 0x235
/* 01B4 */ beq    $v0, $at, .L1CC
/* 01B8 */ addiu  $at, $zero, 0x23E
/* 01BC */ beq    $v0, $at, .L1CC
/* 01C0 */ addiu  $at, $zero, 0x218
/* 01C4 */ bnel   $v0, $at, .L1F0
/* 01C8 */ lw     $ra, 0x1C($sp)
.L1CC:
/* 01CC */ lw     $t9, GOT_dllLoad($gp)
/* 01D0 */ addiu  $a0, $zero, 0x102D
/* 01D4 */ addiu  $a1, $zero, 0x1
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x18($sp)
/* 01E4 */ lw     $at, GOT_data($gp)
/* 01E8 */ sw     $v0, %lo(data_0)($at)
/* 01EC */ lw     $ra, 0x1C($sp)
.L1F0:
/* 01F0 */ addiu  $sp, $sp, 0x28
/* 01F4 */ jr     $ra
/* 01F8 */ nop

# export 1
glabel DFSH_Spirit_control
/* 01FC */ lui    $gp, 0x0
/* 0200 */ ori    $gp, $gp, 0x0
/* 0204 */ nop
/* 0208 */ addiu  $sp, $sp, -0x80
/* 020C */ sw     $s1, 0x24($sp)
/* 0210 */ or     $s1, $a0, $zero
/* 0214 */ sw     $ra, 0x2C($sp)
/* 0218 */ sw     $gp, 0x28($sp)
/* 021C */ sw     $s0, 0x20($sp)
/* 0220 */ lw     $t6, 0xB8($s1)
/* 0224 */ sw     $t6, 0x60($sp)
/* 0228 */ lw     $v0, 0x4C($s1)
/* 022C */ beql   $v0, $zero, .L590
/* 0230 */ lw     $ra, 0x2C($sp)
/* 0234 */ lh     $t7, 0x18($v0)
/* 0238 */ addiu  $at, $zero, -0x1
/* 023C */ beql   $t7, $at, .L590
/* 0240 */ lw     $ra, 0x2C($sp)
/* 0244 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0248 */ lw     $a1, GOT_D_8008C954($gp)
/* 024C */ or     $a0, $s1, $zero
/* 0250 */ lw     $t8, 0x0($t8)
/* 0254 */ lbu    $a1, 0x0($a1)
/* 0258 */ lw     $t9, 0x0($t8)
/* 025C */ lw     $t9, 0x14($t9)  # gDLL_animseq[4]
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x28($sp)
/* 026C */ beqz   $v0, .L380
/* 0270 */ sw     $v0, 0x7C($sp)
/* 0274 */ lh     $t3, 0xB4($s1)
/* 0278 */ addiu  $t2, $zero, -0x2
/* 027C */ addiu  $a0, $sp, 0x7C
/* 0280 */ bnel   $t2, $t3, .L384
/* 0284 */ lw     $t6, 0x60($sp)
/* 0288 */ lw     $a2, 0xB8($s1)
/* 028C */ lw     $t9, GOT_func_80021150($gp)
/* 0290 */ addiu  $a1, $sp, 0x5C
/* 0294 */ lb     $s0, 0x63($a2)
/* 0298 */ jalr   $t9
/* 029C */ sw     $zero, 0x68($sp)
/* 02A0 */ lw     $t4, 0x5C($sp)
/* 02A4 */ lw     $gp, 0x28($sp)
/* 02A8 */ lw     $t1, 0x68($sp)
/* 02AC */ addiu  $t2, $zero, -0x2
/* 02B0 */ or     $a3, $zero, $zero
/* 02B4 */ blez   $t4, .L31C
/* 02B8 */ sw     $zero, 0x7C($sp)
/* 02BC */ or     $a1, $v0, $zero
/* 02C0 */ addiu  $t0, $zero, 0x10
.L2C4:
/* 02C4 */ lw     $v1, 0x0($a1)
/* 02C8 */ lw     $t7, 0x7C($sp)
/* 02CC */ lh     $a0, 0xB4($v1)
/* 02D0 */ bne    $s0, $a0, .L2DC
/* 02D4 */ nop
/* 02D8 */ or     $t1, $v1, $zero
.L2DC:
/* 02DC */ bnel   $t2, $a0, .L308
/* 02E0 */ lw     $t9, 0x5C($sp)
/* 02E4 */ lh     $t5, 0x44($v1)
/* 02E8 */ bnel   $t0, $t5, .L308
/* 02EC */ lw     $t9, 0x5C($sp)
/* 02F0 */ lw     $a2, 0xB8($v1)
/* 02F4 */ lb     $t6, 0x63($a2)
/* 02F8 */ bnel   $s0, $t6, .L308
/* 02FC */ lw     $t9, 0x5C($sp)
/* 0300 */ addiu  $a3, $a3, 0x1
/* 0304 */ lw     $t9, 0x5C($sp)
.L308:
/* 0308 */ addiu  $t8, $t7, 0x1
/* 030C */ sw     $t8, 0x7C($sp)
/* 0310 */ slt    $at, $t8, $t9
/* 0314 */ bnez   $at, .L2C4
/* 0318 */ addiu  $a1, $a1, 0x4
.L31C:
/* 031C */ slti   $at, $a3, 0x2
/* 0320 */ beql   $at, $zero, .L368
/* 0324 */ addiu  $v0, $zero, -0x1
/* 0328 */ beql   $t1, $zero, .L368
/* 032C */ addiu  $v0, $zero, -0x1
/* 0330 */ lh     $t3, 0xB4($t1)
/* 0334 */ addiu  $v0, $zero, -0x1
/* 0338 */ beql   $v0, $t3, .L368
/* 033C */ addiu  $v0, $zero, -0x1
/* 0340 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0344 */ sh     $v0, 0xB4($t1)
/* 0348 */ or     $a0, $s0, $zero
/* 034C */ lw     $t4, 0x0($t4)
/* 0350 */ lw     $t5, 0x0($t4)
/* 0354 */ lw     $t9, 0x4C($t5)  # gDLL_animseq[18]
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x28($sp)
/* 0364 */ addiu  $v0, $zero, -0x1
.L368:
/* 0368 */ sh     $v0, 0xB4($s1)
/* 036C */ lw     $t9, GOT_func_80022338($gp)
/* 0370 */ or     $a0, $s1, $zero
/* 0374 */ jalr   $t9
/* 0378 */ nop
/* 037C */ lw     $gp, 0x28($sp)
.L380:
/* 0380 */ lw     $t6, 0x60($sp)
.L384:
/* 0384 */ addiu  $s0, $zero, 0x1
/* 0388 */ addiu  $at, $zero, 0x3
/* 038C */ lbu    $v0, 0x8D($t6)
/* 0390 */ beq    $s0, $v0, .L3A0
/* 0394 */ nop
/* 0398 */ bnel   $v0, $at, .L460
/* 039C */ addiu  $at, $zero, 0x2
.L3A0:
/* 03A0 */ lw     $t9, GOT_func_800233F4($gp)
/* 03A4 */ addiu  $a0, $zero, 0x28
/* 03A8 */ addiu  $a1, $zero, 0x263
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ lw     $gp, 0x28($sp)
/* 03B8 */ addiu  $v1, $zero, 0xFF
/* 03BC */ sb     $v1, 0x6($v0)
/* 03C0 */ sb     $v1, 0x7($v0)
/* 03C4 */ lwc1   $f4, 0xC($s1)
/* 03C8 */ or     $a0, $v0, $zero
/* 03CC */ addiu  $t3, $zero, 0x1CB
/* 03D0 */ swc1   $f4, 0x8($v0)
/* 03D4 */ lwc1   $f6, 0x10($s1)
/* 03D8 */ addiu  $t4, $zero, 0x1CF
/* 03DC */ addiu  $t5, $zero, -0x1
/* 03E0 */ swc1   $f6, 0xC($v0)
/* 03E4 */ lwc1   $f8, 0x14($s1)
/* 03E8 */ sh     $zero, 0x20($v0)
/* 03EC */ swc1   $f8, 0x10($v0)
/* 03F0 */ lw     $t7, 0x60($sp)
/* 03F4 */ lbu    $t8, 0x8D($t7)
/* 03F8 */ bnel   $s0, $t8, .L40C
/* 03FC */ sh     $t4, 0x1E($v0)
/* 0400 */ b      .L40C
/* 0404 */ sh     $t3, 0x1E($v0)
/* 0408 */ sh     $t4, 0x1E($v0)
.L40C:
/* 040C */ sh     $t5, 0x22($a0)
/* 0410 */ sh     $zero, 0x18($a0)
/* 0414 */ sh     $zero, 0x1A($a0)
/* 0418 */ sh     $zero, 0x1C($a0)
/* 041C */ sb     $zero, 0x24($a0)
/* 0420 */ lw     $t9, 0x30($s1)
/* 0424 */ lb     $a2, 0xAC($s1)
/* 0428 */ addiu  $a1, $zero, 0x5
/* 042C */ sw     $t9, 0x10($sp)
/* 0430 */ lw     $t9, GOT_func_800213EC($gp)
/* 0434 */ addiu  $a3, $zero, -0x1
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ lw     $gp, 0x28($sp)
/* 0444 */ lw     $t6, 0x60($sp)
/* 0448 */ lw     $s0, GOT_data($gp)
/* 044C */ addiu  $s0, $s0, %lo(data_4)
/* 0450 */ sw     $v0, 0x0($s0)
/* 0454 */ b      .L498
/* 0458 */ sb     $zero, 0x8D($t6)
/* 045C */ addiu  $at, $zero, 0x2
.L460:
/* 0460 */ bne    $v0, $at, .L498
/* 0464 */ nop
/* 0468 */ lw     $s0, GOT_data($gp)
/* 046C */ addiu  $s0, $s0, %lo(data_4)
/* 0470 */ lw     $a0, 0x0($s0)
/* 0474 */ beql   $a0, $zero, .L494
/* 0478 */ lw     $t7, 0x60($sp)
/* 047C */ lw     $t9, GOT_func_80022338($gp)
/* 0480 */ jalr   $t9
/* 0484 */ nop
/* 0488 */ lw     $gp, 0x28($sp)
/* 048C */ sw     $zero, 0x0($s0)
/* 0490 */ lw     $t7, 0x60($sp)
.L494:
/* 0494 */ sb     $zero, 0x8D($t7)
.L498:
/* 0498 */ lw     $s0, GOT_data($gp)
/* 049C */ addiu  $s0, $s0, %lo(data_4)
/* 04A0 */ lw     $a0, 0x0($s0)
/* 04A4 */ beql   $a0, $zero, .L4D0
/* 04A8 */ lh     $v0, 0x46($s1)
/* 04AC */ lwc1   $f10, 0xC($s1)
/* 04B0 */ swc1   $f10, 0xC($a0)
/* 04B4 */ lw     $t8, 0x0($s0)
/* 04B8 */ lwc1   $f16, 0x10($s1)
/* 04BC */ swc1   $f16, 0x10($t8)
/* 04C0 */ lw     $t3, 0x0($s0)
/* 04C4 */ lwc1   $f18, 0x14($s1)
/* 04C8 */ swc1   $f18, 0x14($t3)
/* 04CC */ lh     $v0, 0x46($s1)
.L4D0:
/* 04D0 */ addiu  $at, $zero, 0x203
/* 04D4 */ beq    $v0, $at, .L514
/* 04D8 */ addiu  $at, $zero, 0x1CE
/* 04DC */ beq    $v0, $at, .L514
/* 04E0 */ addiu  $at, $zero, 0x1D9
/* 04E4 */ beq    $v0, $at, .L514
/* 04E8 */ addiu  $at, $zero, 0x1DF
/* 04EC */ beq    $v0, $at, .L514
/* 04F0 */ addiu  $at, $zero, 0x1E8
/* 04F4 */ beq    $v0, $at, .L514
/* 04F8 */ addiu  $at, $zero, 0x235
/* 04FC */ beq    $v0, $at, .L514
/* 0500 */ addiu  $at, $zero, 0x23E
/* 0504 */ beq    $v0, $at, .L514
/* 0508 */ addiu  $at, $zero, 0x218
/* 050C */ bnel   $v0, $at, .L590
/* 0510 */ lw     $ra, 0x2C($sp)
.L514:
/* 0514 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 0518 */ lwc1   $f4, 0x8($s1)
/* 051C */ addiu  $t4, $zero, -0x1
/* 0520 */ lw     $t5, 0x0($t5)
/* 0524 */ sw     $t4, 0x10($sp)
/* 0528 */ sw     $zero, 0x14($sp)
/* 052C */ swc1   $f4, 0x44($sp)
/* 0530 */ lw     $t9, 0x0($t5)
/* 0534 */ addiu  $s0, $sp, 0x3C
/* 0538 */ or     $a2, $s0, $zero
/* 053C */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 0540 */ or     $a0, $s1, $zero
/* 0544 */ addiu  $a1, $zero, 0x545
/* 0548 */ jalr   $t9
/* 054C */ addiu  $a3, $zero, 0x2
/* 0550 */ lw     $gp, 0x28($sp)
/* 0554 */ addiu  $t6, $zero, -0x1
/* 0558 */ sw     $t6, 0x10($sp)
/* 055C */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0560 */ sw     $zero, 0x14($sp)
/* 0564 */ or     $a0, $s1, $zero
/* 0568 */ lw     $t7, 0x0($t7)
/* 056C */ addiu  $a1, $zero, 0x546
/* 0570 */ or     $a2, $s0, $zero
/* 0574 */ lw     $t8, 0x0($t7)
/* 0578 */ addiu  $a3, $zero, 0x2
/* 057C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x28($sp)
/* 058C */ lw     $ra, 0x2C($sp)
.L590:
/* 0590 */ lw     $s0, 0x20($sp)
/* 0594 */ lw     $s1, 0x24($sp)
/* 0598 */ jr     $ra
/* 059C */ addiu  $sp, $sp, 0x80

# export 2
glabel DFSH_Spirit_update
/* 05A0 */ sw     $a0, 0x0($sp)
/* 05A4 */ jr     $ra
/* 05A8 */ nop

# export 3
glabel DFSH_Spirit_print
/* 05AC */ lui    $gp, 0x0
/* 05B0 */ ori    $gp, $gp, 0x0
/* 05B4 */ nop
/* 05B8 */ addiu  $sp, $sp, -0x28
/* 05BC */ sw     $ra, 0x24($sp)
/* 05C0 */ sw     $gp, 0x20($sp)
/* 05C4 */ sw     $a0, 0x28($sp)
/* 05C8 */ sw     $a1, 0x2C($sp)
/* 05CC */ sw     $a2, 0x30($sp)
/* 05D0 */ sw     $a3, 0x34($sp)
/* 05D4 */ lw     $t9, GOT_func_80003800($gp)
/* 05D8 */ jalr   $t9
/* 05DC */ nop
/* 05E0 */ lw     $a0, 0x28($sp)
/* 05E4 */ addiu  $at, $zero, 0x1E0
/* 05E8 */ lw     $gp, 0x20($sp)
/* 05EC */ lh     $t6, 0x46($a0)
/* 05F0 */ bnel   $t6, $at, .L614
/* 05F4 */ lb     $t0, 0x3F($sp)
/* 05F8 */ beql   $v0, $zero, .L614
/* 05FC */ lb     $t0, 0x3F($sp)
/* 0600 */ lh     $t7, 0x0($v0)
/* 0604 */ ori    $t8, $zero, 0xFFFF
/* 0608 */ subu   $t9, $t8, $t7
/* 060C */ sh     $t9, 0x0($a0)
/* 0610 */ lb     $t0, 0x3F($sp)
.L614:
/* 0614 */ lw     $a1, 0x2C($sp)
/* 0618 */ lw     $a2, 0x30($sp)
/* 061C */ beqz   $t0, .L824
/* 0620 */ lw     $t1, 0x38($sp)
/* 0624 */ lw     $t9, GOT_func_80035000($gp)
/* 0628 */ lui    $at, 0x3F80
/* 062C */ mtc1   $at, $f4
/* 0630 */ lw     $a3, 0x34($sp)
/* 0634 */ sw     $t1, 0x10($sp)
/* 0638 */ jalr   $t9
/* 063C */ swc1   $f4, 0x14($sp)
/* 0640 */ lw     $v1, 0x28($sp)
/* 0644 */ lw     $gp, 0x20($sp)
/* 0648 */ lbu    $t2, 0x36($v1)
/* 064C */ beql   $t2, $zero, .L828
/* 0650 */ lw     $ra, 0x24($sp)
/* 0654 */ lh     $v0, 0x46($v1)
/* 0658 */ addiu  $at, $zero, 0x1CE
/* 065C */ beq    $v0, $at, .L66C
/* 0660 */ addiu  $at, $zero, 0x235
/* 0664 */ bnel   $v0, $at, .L6D0
/* 0668 */ addiu  $at, $zero, 0x1D9
.L66C:
/* 066C */ lw     $t9, GOT_mathRnd($gp)
/* 0670 */ or     $a0, $zero, $zero
/* 0674 */ addiu  $a1, $zero, 0x1
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ sll    $t3, $v0, 16
/* 0684 */ sra    $t4, $t3, 16
/* 0688 */ beqz   $t4, .L824
/* 068C */ lw     $gp, 0x20($sp)
/* 0690 */ lw     $t6, GOT_data($gp)
/* 0694 */ addiu  $t5, $zero, -0x1
/* 0698 */ sw     $t5, 0x10($sp)
/* 069C */ lw     $t6, %lo(data_0)($t6)
/* 06A0 */ sw     $zero, 0x14($sp)
/* 06A4 */ lw     $a0, 0x28($sp)
/* 06A8 */ lw     $t8, 0x0($t6)
/* 06AC */ or     $a1, $zero, $zero
/* 06B0 */ or     $a2, $zero, $zero
/* 06B4 */ lw     $t9, 0x4($t8)
/* 06B8 */ addiu  $a3, $zero, 0x4
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ b      .L824
/* 06C8 */ lw     $gp, 0x20($sp)
/* 06CC */ addiu  $at, $zero, 0x1D9
.L6D0:
/* 06D0 */ beq    $v0, $at, .L6E0
/* 06D4 */ addiu  $at, $zero, 0x23E
/* 06D8 */ bnel   $v0, $at, .L744
/* 06DC */ addiu  $at, $zero, 0x1DF
.L6E0:
/* 06E0 */ lw     $t9, GOT_mathRnd($gp)
/* 06E4 */ or     $a0, $zero, $zero
/* 06E8 */ addiu  $a1, $zero, 0x1
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ sll    $t7, $v0, 16
/* 06F8 */ sra    $t0, $t7, 16
/* 06FC */ beqz   $t0, .L824
/* 0700 */ lw     $gp, 0x20($sp)
/* 0704 */ lw     $t2, GOT_data($gp)
/* 0708 */ addiu  $t1, $zero, -0x1
/* 070C */ sw     $t1, 0x10($sp)
/* 0710 */ lw     $t2, %lo(data_0)($t2)
/* 0714 */ sw     $zero, 0x14($sp)
/* 0718 */ lw     $a0, 0x28($sp)
/* 071C */ lw     $t3, 0x0($t2)
/* 0720 */ addiu  $a1, $zero, 0x1
/* 0724 */ or     $a2, $zero, $zero
/* 0728 */ lw     $t9, 0x4($t3)
/* 072C */ addiu  $a3, $zero, 0x4
/* 0730 */ jalr   $t9
/* 0734 */ nop
/* 0738 */ b      .L824
/* 073C */ lw     $gp, 0x20($sp)
/* 0740 */ addiu  $at, $zero, 0x1DF
.L744:
/* 0744 */ beq    $v0, $at, .L754
/* 0748 */ addiu  $at, $zero, 0x1E8
/* 074C */ bnel   $v0, $at, .L7B8
/* 0750 */ addiu  $at, $zero, 0x203
.L754:
/* 0754 */ lw     $t9, GOT_mathRnd($gp)
/* 0758 */ or     $a0, $zero, $zero
/* 075C */ addiu  $a1, $zero, 0x1
/* 0760 */ jalr   $t9
/* 0764 */ nop
/* 0768 */ sll    $t4, $v0, 16
/* 076C */ sra    $t5, $t4, 16
/* 0770 */ beqz   $t5, .L824
/* 0774 */ lw     $gp, 0x20($sp)
/* 0778 */ lw     $t8, GOT_data($gp)
/* 077C */ addiu  $t6, $zero, -0x1
/* 0780 */ sw     $t6, 0x10($sp)
/* 0784 */ lw     $t8, %lo(data_0)($t8)
/* 0788 */ sw     $zero, 0x14($sp)
/* 078C */ lw     $a0, 0x28($sp)
/* 0790 */ lw     $t7, 0x0($t8)
/* 0794 */ addiu  $a1, $zero, 0x2
/* 0798 */ or     $a2, $zero, $zero
/* 079C */ lw     $t9, 0x4($t7)
/* 07A0 */ addiu  $a3, $zero, 0x4
/* 07A4 */ jalr   $t9
/* 07A8 */ nop
/* 07AC */ b      .L824
/* 07B0 */ lw     $gp, 0x20($sp)
/* 07B4 */ addiu  $at, $zero, 0x203
.L7B8:
/* 07B8 */ beq    $v0, $at, .L7C8
/* 07BC */ addiu  $at, $zero, 0x218
/* 07C0 */ bnel   $v0, $at, .L828
/* 07C4 */ lw     $ra, 0x24($sp)
.L7C8:
/* 07C8 */ lw     $t9, GOT_mathRnd($gp)
/* 07CC */ or     $a0, $zero, $zero
/* 07D0 */ addiu  $a1, $zero, 0x1
/* 07D4 */ jalr   $t9
/* 07D8 */ nop
/* 07DC */ sll    $t0, $v0, 16
/* 07E0 */ sra    $t1, $t0, 16
/* 07E4 */ beqz   $t1, .L824
/* 07E8 */ lw     $gp, 0x20($sp)
/* 07EC */ lw     $t3, GOT_data($gp)
/* 07F0 */ addiu  $t2, $zero, -0x1
/* 07F4 */ sw     $t2, 0x10($sp)
/* 07F8 */ lw     $t3, %lo(data_0)($t3)
/* 07FC */ sw     $zero, 0x14($sp)
/* 0800 */ lw     $a0, 0x28($sp)
/* 0804 */ lw     $t4, 0x0($t3)
/* 0808 */ addiu  $a1, $zero, 0x3
/* 080C */ or     $a2, $zero, $zero
/* 0810 */ lw     $t9, 0x4($t4)
/* 0814 */ addiu  $a3, $zero, 0x4
/* 0818 */ jalr   $t9
/* 081C */ nop
/* 0820 */ lw     $gp, 0x20($sp)
.L824:
/* 0824 */ lw     $ra, 0x24($sp)
.L828:
/* 0828 */ addiu  $sp, $sp, 0x28
/* 082C */ jr     $ra
/* 0830 */ nop

# export 4
glabel DFSH_Spirit_free
/* 0834 */ lui    $gp, 0x0
/* 0838 */ ori    $gp, $gp, 0x0
/* 083C */ nop
/* 0840 */ addiu  $sp, $sp, -0x20
/* 0844 */ sw     $ra, 0x1C($sp)
/* 0848 */ sw     $gp, 0x18($sp)
/* 084C */ sw     $a0, 0x20($sp)
/* 0850 */ sw     $a1, 0x24($sp)
/* 0854 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0858 */ lw     $t6, 0x20($sp)
/* 085C */ lw     $t7, 0x0($t7)
/* 0860 */ lw     $a0, 0xB8($t6)
/* 0864 */ lw     $t8, 0x0($t7)
/* 0868 */ lw     $t9, 0x24($t8)  # gDLL_animseq[8]
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ lw     $t0, 0x20($sp)
/* 0878 */ addiu  $at, $zero, 0x203
/* 087C */ lw     $gp, 0x18($sp)
/* 0880 */ lh     $v0, 0x46($t0)
/* 0884 */ beq    $v0, $at, .L8C4
/* 0888 */ addiu  $at, $zero, 0x1CE
/* 088C */ beq    $v0, $at, .L8C4
/* 0890 */ addiu  $at, $zero, 0x1D9
/* 0894 */ beq    $v0, $at, .L8C4
/* 0898 */ addiu  $at, $zero, 0x1DF
/* 089C */ beq    $v0, $at, .L8C4
/* 08A0 */ addiu  $at, $zero, 0x1E8
/* 08A4 */ beq    $v0, $at, .L8C4
/* 08A8 */ addiu  $at, $zero, 0x235
/* 08AC */ beq    $v0, $at, .L8C4
/* 08B0 */ addiu  $at, $zero, 0x23E
/* 08B4 */ beq    $v0, $at, .L8C4
/* 08B8 */ addiu  $at, $zero, 0x218
/* 08BC */ bnel   $v0, $at, .L8DC
/* 08C0 */ lw     $t1, 0x24($sp)
.L8C4:
/* 08C4 */ lw     $t9, GOT_dllFree($gp)
/* 08C8 */ lw     $a0, GOT_data($gp)
/* 08CC */ jalr   $t9
/* 08D0 */ lw     $a0, %lo(data_0)($a0)
/* 08D4 */ lw     $gp, 0x18($sp)
/* 08D8 */ lw     $t1, 0x24($sp)
.L8DC:
/* 08DC */ bnel   $t1, $zero, .L910
/* 08E0 */ lw     $ra, 0x1C($sp)
/* 08E4 */ lw     $a0, GOT_data($gp)
/* 08E8 */ lw     $a0, %lo(data_4)($a0)
/* 08EC */ beql   $a0, $zero, .L910
/* 08F0 */ lw     $ra, 0x1C($sp)
/* 08F4 */ lw     $t9, GOT_func_80022338($gp)
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ lw     $gp, 0x18($sp)
/* 0904 */ lw     $at, GOT_data($gp)
/* 0908 */ sw     $zero, %lo(data_4)($at)
/* 090C */ lw     $ra, 0x1C($sp)
.L910:
/* 0910 */ addiu  $sp, $sp, 0x20
/* 0914 */ jr     $ra
/* 0918 */ nop

# export 5
glabel DFSH_Spirit_getModelFlags
/* 091C */ sw     $a0, 0x0($sp)
/* 0920 */ addiu  $v0, $zero, 0x9
/* 0924 */ jr     $ra
/* 0928 */ nop

# export 6
glabel DFSH_Spirit_getStateSize
/* 092C */ sw     $a0, 0x0($sp)
/* 0930 */ sw     $a1, 0x4($sp)
/* 0934 */ addiu  $v0, $zero, 0x144
/* 0938 */ jr     $ra
/* 093C */ nop

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
