# DLL 468 (id 0x8103): MMSH_Torch (objects: MMSH_Torch)
# text 0xB00, rodata 0x10, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   MMSH_Torch_ctor
dll_dtor   MMSH_Torch_dtor
dll_export MMSH_Torch_setup  # 0
dll_export MMSH_Torch_control  # 1
dll_export MMSH_Torch_update  # 2
dll_export MMSH_Torch_print  # 3
dll_export MMSH_Torch_free  # 4
dll_export MMSH_Torch_getModelFlags  # 5
dll_export MMSH_Torch_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import func_80023914, 0x14
got_import func_8001621C, 0x18
got_import gDLL_amsfx, 0x1C
got_import func_800456AC, 0x20
got_import func_80025F40, 0x24
got_import D_8008C950, 0x28
got_import dllFree, 0x2C
got_import gDLL_partfx, 0x30
got_import func_800147EC, 0x34
got_import func_80014670, 0x38
got_import gDLL_modgfx, 0x3C
got_import gDLL_expgfx, 0x40
got_import func_800037D8, 0x44
got_import sqrtf, 0x48
got_import func_80007EE0, 0x4C
got_import func_80008048, 0x50
got_import mathRnd, 0x54
dll_gp_relocs
    .word MMSH_Torch_setup
    .word MMSH_Torch_control
    .word MMSH_Torch_print
    .word MMSH_Torch_free
dll_data_relocs
dll_got_end

dll_text

glabel MMSH_Torch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MMSH_Torch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MMSH_Torch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x60
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ sw     $a2, 0x68($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s0, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $a1, 0x64($sp)
/* 0044 */ lw     $t7, GOT_data($gp)
/* 0048 */ addiu  $t6, $sp, 0x34
/* 004C */ addiu  $t8, $zero, 0x1
/* 0050 */ addiu  $t7, $t7, %lo(data_4)
/* 0054 */ lw     $at, 0x0($t7)
/* 0058 */ lw     $t1, 0x4($t7)
/* 005C */ addiu  $a0, $zero, 0x1011
/* 0060 */ sw     $at, 0x0($t6)
/* 0064 */ sw     $t1, 0x4($t6)
/* 0068 */ lw     $t1, 0xC($t7)
/* 006C */ lw     $at, 0x8($t7)
/* 0070 */ sw     $t1, 0xC($t6)
/* 0074 */ sw     $at, 0x8($t6)
/* 0078 */ lb     $t3, 0x18($a2)
/* 007C */ lw     $v1, 0xB8($s0)
/* 0080 */ sll    $t4, $t3, 10
/* 0084 */ sh     $t4, 0x0($s0)
/* 0088 */ lh     $v0, 0x1A($a2)
/* 008C */ blez   $v0, .LB0
/* 0090 */ nop
/* 0094 */ mtc1   $v0, $f4
/* 0098 */ lui    $at, 0x3900
/* 009C */ mtc1   $at, $f8
/* 00A0 */ cvt.s.w $f6, $f4
/* 00A4 */ mul.s  $f10, $f6, $f8
/* 00A8 */ b      .LBC
/* 00AC */ swc1   $f10, 0x8($s0)
.LB0:
/* 00B0 */ lw     $at, GOT_ro($gp)
/* 00B4 */ lwc1   $f16, %lo(ro_0)($at)
/* 00B8 */ swc1   $f16, 0x8($s0)
.LBC:
/* 00BC */ lb     $t5, 0x19($a2)
/* 00C0 */ sb     $zero, 0xE($v1)
/* 00C4 */ sb     $zero, 0x11($v1)
/* 00C8 */ sb     $t5, 0xD($v1)
/* 00CC */ lh     $t9, 0x1E($a2)
/* 00D0 */ lui    $at, 0xC000
/* 00D4 */ mtc1   $at, $f18
/* 00D8 */ sw     $t9, 0x0($v1)
/* 00DC */ addiu  $at, $zero, 0x1
/* 00E0 */ swc1   $f18, 0x54($sp)
/* 00E4 */ lbu    $v0, 0xD($v1)
/* 00E8 */ beql   $v0, $zero, .L104
/* 00EC */ sb     $t8, 0xE($v1)
/* 00F0 */ beql   $v0, $at, .L170
/* 00F4 */ lh     $t2, 0x1C($a2)
/* 00F8 */ b      .L180
/* 00FC */ sh     $zero, 0x8($v1)
/* 0100 */ sb     $t8, 0xE($v1)
.L104:
/* 0104 */ lw     $t9, GOT_dllLoad($gp)
/* 0108 */ sw     $a2, 0x64($sp)
/* 010C */ sw     $v1, 0x30($sp)
/* 0110 */ jalr   $t9
/* 0114 */ addiu  $a1, $zero, 0x1
/* 0118 */ lw     $a2, 0x64($sp)
/* 011C */ lw     $gp, 0x20($sp)
/* 0120 */ lw     $v1, 0x30($sp)
/* 0124 */ lh     $t6, 0x1C($a2)
/* 0128 */ addiu  $t7, $zero, -0x1
/* 012C */ bnel   $t6, $zero, .L180
/* 0130 */ sh     $zero, 0x8($v1)
/* 0134 */ sw     $t7, 0x10($sp)
/* 0138 */ sw     $zero, 0x14($sp)
/* 013C */ sw     $v1, 0x30($sp)
/* 0140 */ lw     $t1, 0x0($v0)
/* 0144 */ lui    $a3, 0x1
/* 0148 */ ori    $a3, $a3, 0x4
/* 014C */ lw     $t9, 0x4($t1)
/* 0150 */ or     $a0, $s0, $zero
/* 0154 */ or     $a1, $zero, $zero
/* 0158 */ jalr   $t9
/* 015C */ addiu  $a2, $sp, 0x44
/* 0160 */ lw     $gp, 0x20($sp)
/* 0164 */ b      .L17C
/* 0168 */ lw     $v1, 0x30($sp)
/* 016C */ lh     $t2, 0x1C($a2)
.L170:
/* 0170 */ sb     $zero, 0xF($v1)
/* 0174 */ sb     $zero, 0x10($v1)
/* 0178 */ sb     $t2, 0x11($v1)
.L17C:
/* 017C */ sh     $zero, 0x8($v1)
.L180:
/* 0180 */ lw     $ra, 0x24($sp)
/* 0184 */ lw     $s0, 0x1C($sp)
/* 0188 */ addiu  $sp, $sp, 0x60
/* 018C */ jr     $ra
/* 0190 */ nop

# export 1
glabel MMSH_Torch_control
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ addiu  $sp, $sp, -0x78
/* 01A4 */ sw     $ra, 0x2C($sp)
/* 01A8 */ sw     $gp, 0x28($sp)
/* 01AC */ sw     $s0, 0x24($sp)
/* 01B0 */ sw     $a0, 0x78($sp)
/* 01B4 */ lw     $t8, GOT_data($gp)
/* 01B8 */ lw     $t6, 0x78($sp)
/* 01BC */ addiu  $t7, $sp, 0x3C
/* 01C0 */ addiu  $t8, $t8, %lo(data_14)
/* 01C4 */ lw     $at, 0x0($t8)
/* 01C8 */ lw     $t1, 0x4($t8)
/* 01CC */ lw     $s0, 0xB8($t6)
/* 01D0 */ sw     $at, 0x0($t7)
/* 01D4 */ sw     $t1, 0x4($t7)
/* 01D8 */ lw     $t1, 0xC($t8)
/* 01DC */ lw     $at, 0x8($t8)
/* 01E0 */ sw     $t1, 0xC($t7)
/* 01E4 */ sw     $at, 0x8($t7)
/* 01E8 */ lw     $t9, GOT_func_80023914($gp)
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $gp, 0x28($sp)
/* 01F8 */ lw     $a1, 0x78($sp)
/* 01FC */ addiu  $a0, $v0, 0x18
/* 0200 */ lw     $t9, GOT_func_8001621C($gp)
/* 0204 */ addiu  $a1, $a1, 0x18
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $a0, 0x4($s0)
/* 0214 */ lw     $gp, 0x28($sp)
/* 0218 */ lui    $at, 0x42B4
/* 021C */ bnel   $a0, $zero, .L28C
/* 0220 */ mtc1   $at, $f6
/* 0224 */ lui    $at, 0x42B4
/* 0228 */ mtc1   $at, $f4
/* 022C */ nop
/* 0230 */ c.lt.s $f0, $f4
/* 0234 */ nop
/* 0238 */ bc1f   .L2CC
/* 023C */ nop
/* 0240 */ lbu    $t2, 0xE($s0)
/* 0244 */ beqz   $t2, .L2CC
/* 0248 */ nop
/* 024C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0250 */ sw     $zero, 0x10($sp)
/* 0254 */ sw     $zero, 0x14($sp)
/* 0258 */ lw     $t3, 0x0($t3)
/* 025C */ sw     $zero, 0x18($sp)
/* 0260 */ lw     $a0, 0x78($sp)
/* 0264 */ lw     $t4, 0x0($t3)
/* 0268 */ addiu  $a1, $zero, 0x1D3
/* 026C */ addiu  $a2, $zero, 0x7F
/* 0270 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0274 */ addiu  $a3, $s0, 0x4
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ b      .L2CC
/* 0284 */ lw     $gp, 0x28($sp)
/* 0288 */ mtc1   $at, $f6
.L28C:
/* 028C */ nop
/* 0290 */ c.le.s $f6, $f0
/* 0294 */ nop
/* 0298 */ bc1f   .L2CC
/* 029C */ nop
/* 02A0 */ lbu    $t5, 0xE($s0)
/* 02A4 */ beqz   $t5, .L2CC
/* 02A8 */ nop
/* 02AC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 02B0 */ lw     $t6, 0x0($t6)
/* 02B4 */ lw     $t0, 0x0($t6)
/* 02B8 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ lw     $gp, 0x28($sp)
/* 02C8 */ sw     $zero, 0x4($s0)
.L2CC:
/* 02CC */ lw     $t9, GOT_func_800456AC($gp)
/* 02D0 */ lw     $a0, 0x78($sp)
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lbu    $v1, 0xD($s0)
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ addiu  $at, $zero, 0x1
/* 02E8 */ beql   $v1, $zero, .L72C
/* 02EC */ lw     $ra, 0x2C($sp)
/* 02F0 */ bne    $v1, $at, .L728
/* 02F4 */ lui    $at, 0xC000
/* 02F8 */ mtc1   $at, $f8
/* 02FC */ or     $a1, $zero, $zero
/* 0300 */ or     $a2, $zero, $zero
/* 0304 */ swc1   $f8, 0x5C($sp)
/* 0308 */ lbu    $t7, 0xE($s0)
/* 030C */ or     $a3, $zero, $zero
/* 0310 */ sb     $t7, 0x10($s0)
/* 0314 */ lw     $t9, GOT_func_80025F40($gp)
/* 0318 */ lw     $a0, 0x78($sp)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ beqz   $v0, .L34C
/* 0328 */ lw     $gp, 0x28($sp)
/* 032C */ lbu    $t8, 0xE($s0)
/* 0330 */ addiu  $t1, $zero, 0x1
/* 0334 */ addiu  $t4, $zero, 0x2BC
/* 0338 */ subu   $t2, $t1, $t8
/* 033C */ andi   $t3, $t2, 0xFF
/* 0340 */ beqz   $t3, .L34C
/* 0344 */ sb     $t2, 0xE($s0)
/* 0348 */ sh     $t4, 0xA($s0)
.L34C:
/* 034C */ lbu    $t5, 0xE($s0)
/* 0350 */ beql   $t5, $zero, .L38C
/* 0354 */ lbu    $v1, 0xE($s0)
/* 0358 */ lh     $v0, 0xA($s0)
/* 035C */ beql   $v0, $zero, .L38C
/* 0360 */ lbu    $v1, 0xE($s0)
/* 0364 */ lw     $t6, GOT_D_8008C950($gp)
/* 0368 */ lbu    $t6, 0x0($t6)
/* 036C */ subu   $t0, $v0, $t6
/* 0370 */ sh     $t0, 0xA($s0)
/* 0374 */ lh     $t9, 0xA($s0)
/* 0378 */ bgtzl  $t9, .L38C
/* 037C */ lbu    $v1, 0xE($s0)
/* 0380 */ sh     $zero, 0xA($s0)
/* 0384 */ sb     $zero, 0xE($s0)
/* 0388 */ lbu    $v1, 0xE($s0)
.L38C:
/* 038C */ beql   $v1, $zero, .L3F0
/* 0390 */ lbu    $t3, 0x10($s0)
/* 0394 */ lh     $t7, 0x8($s0)
/* 0398 */ bgtzl  $t7, .L3F0
/* 039C */ lbu    $t3, 0x10($s0)
/* 03A0 */ lbu    $t1, 0xF($s0)
/* 03A4 */ beql   $t1, $zero, .L3F0
/* 03A8 */ lbu    $t3, 0x10($s0)
/* 03AC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 03B0 */ sb     $zero, 0xF($s0)
/* 03B4 */ sw     $zero, 0x18($sp)
/* 03B8 */ lw     $t8, 0x0($t8)
/* 03BC */ sw     $zero, 0x14($sp)
/* 03C0 */ sw     $zero, 0x10($sp)
/* 03C4 */ lw     $t2, 0x0($t8)
/* 03C8 */ lw     $a0, 0x78($sp)
/* 03CC */ addiu  $a1, $zero, 0x424
/* 03D0 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 03D4 */ addiu  $a2, $zero, 0x7F
/* 03D8 */ or     $a3, $zero, $zero
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ lw     $gp, 0x28($sp)
/* 03E8 */ lbu    $v1, 0xE($s0)
/* 03EC */ lbu    $t3, 0x10($s0)
.L3F0:
/* 03F0 */ beql   $t3, $v1, .L72C
/* 03F4 */ lw     $ra, 0x2C($sp)
/* 03F8 */ beql   $v1, $zero, .L618
/* 03FC */ lw     $a0, 0x4($s0)
/* 0400 */ lw     $t9, GOT_dllLoad($gp)
/* 0404 */ addiu  $a0, $zero, 0x1011
/* 0408 */ addiu  $a1, $zero, 0x1
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ sw     $v0, 0x64($sp)
/* 0418 */ lbu    $t4, 0x11($s0)
/* 041C */ addiu  $t8, $zero, -0x1
/* 0420 */ addiu  $t2, $sp, 0x3C
/* 0424 */ sll    $t5, $t4, 1
/* 0428 */ addiu  $t6, $t5, 0x19D
/* 042C */ sw     $t6, 0x40($sp)
/* 0430 */ lbu    $t0, 0x11($s0)
/* 0434 */ sw     $t2, 0x14($sp)
/* 0438 */ sw     $t8, 0x10($sp)
/* 043C */ sll    $t7, $t0, 1
/* 0440 */ addiu  $t1, $t7, 0x19E
/* 0444 */ sw     $t1, 0x44($sp)
/* 0448 */ lw     $t9, 0x0($v0)
/* 044C */ lui    $a3, 0x1
/* 0450 */ lw     $gp, 0x28($sp)
/* 0454 */ lw     $t9, 0x4($t9)
/* 0458 */ ori    $a3, $a3, 0x4
/* 045C */ lw     $a0, 0x78($sp)
/* 0460 */ addiu  $a1, $zero, 0x1
/* 0464 */ jalr   $t9
/* 0468 */ addiu  $a2, $sp, 0x4C
/* 046C */ lw     $gp, 0x28($sp)
/* 0470 */ lw     $a0, 0x64($sp)
/* 0474 */ lw     $t9, GOT_dllFree($gp)
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lw     $gp, 0x28($sp)
/* 0484 */ or     $v1, $zero, $zero
.L488:
/* 0488 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 048C */ addiu  $t3, $zero, -0x1
/* 0490 */ sw     $t3, 0x10($sp)
/* 0494 */ lw     $t4, 0x0($t4)
/* 0498 */ sw     $zero, 0x14($sp)
/* 049C */ sw     $v1, 0x68($sp)
/* 04A0 */ lw     $t5, 0x0($t4)
/* 04A4 */ lw     $a0, 0x78($sp)
/* 04A8 */ addiu  $a1, $zero, 0x1A3
/* 04AC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 04B0 */ or     $a2, $zero, $zero
/* 04B4 */ or     $a3, $zero, $zero
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $v1, 0x68($sp)
/* 04C4 */ addiu  $at, $zero, 0xC8
/* 04C8 */ lw     $gp, 0x28($sp)
/* 04CC */ addiu  $v1, $v1, 0x1
/* 04D0 */ bne    $v1, $at, .L488
/* 04D4 */ nop
/* 04D8 */ lw     $a0, 0x0($s0)
/* 04DC */ addiu  $at, $zero, -0x1
/* 04E0 */ beq    $a0, $at, .L514
/* 04E4 */ nop
/* 04E8 */ lw     $t9, GOT_func_800147EC($gp)
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ bnez   $v0, .L514
/* 04F8 */ lw     $gp, 0x28($sp)
/* 04FC */ lw     $t9, GOT_func_80014670($gp)
/* 0500 */ lw     $a0, 0x0($s0)
/* 0504 */ addiu  $a1, $zero, 0x1
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ lw     $gp, 0x28($sp)
.L514:
/* 0514 */ lw     $v1, GOT_data($gp)
/* 0518 */ addiu  $v1, $v1, %lo(data_0)
/* 051C */ lb     $t6, 0x0($v1)
/* 0520 */ bnel   $t6, $zero, .L560
/* 0524 */ lb     $t7, 0x0($v1)
/* 0528 */ lbu    $t0, 0x11($s0)
/* 052C */ bnel   $t0, $zero, .L560
/* 0530 */ lb     $t7, 0x0($v1)
/* 0534 */ lw     $t9, GOT_func_800147EC($gp)
/* 0538 */ lw     $a0, 0x0($s0)
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ lw     $gp, 0x28($sp)
/* 0548 */ lw     $v1, GOT_data($gp)
/* 054C */ beqz   $v0, .L55C
/* 0550 */ addiu  $v1, $v1, %lo(data_0)
/* 0554 */ addiu  $v0, $zero, 0x1
/* 0558 */ sb     $v0, 0x0($v1)
.L55C:
/* 055C */ lb     $t7, 0x0($v1)
.L560:
/* 0560 */ addiu  $v0, $zero, 0x1
/* 0564 */ bnel   $v0, $t7, .L5A4
/* 0568 */ lb     $t2, 0x0($v1)
/* 056C */ lbu    $t1, 0x11($s0)
/* 0570 */ bnel   $v0, $t1, .L5A4
/* 0574 */ lb     $t2, 0x0($v1)
/* 0578 */ lw     $t9, GOT_func_800147EC($gp)
/* 057C */ lw     $a0, 0x0($s0)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x28($sp)
/* 058C */ addiu  $t8, $zero, 0x2
/* 0590 */ lw     $v1, GOT_data($gp)
/* 0594 */ beqz   $v0, .L5A0
/* 0598 */ addiu  $v1, $v1, %lo(data_0)
/* 059C */ sb     $t8, 0x0($v1)
.L5A0:
/* 05A0 */ lb     $t2, 0x0($v1)
.L5A4:
/* 05A4 */ addiu  $at, $zero, 0x2
/* 05A8 */ addiu  $v0, $zero, 0x1
/* 05AC */ bnel   $t2, $at, .L604
/* 05B0 */ addiu  $v0, $zero, 0x1
/* 05B4 */ lbu    $t3, 0x11($s0)
/* 05B8 */ bnel   $v0, $t3, .L604
/* 05BC */ addiu  $v0, $zero, 0x1
/* 05C0 */ lw     $t9, GOT_func_800147EC($gp)
/* 05C4 */ lw     $a0, 0x0($s0)
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ beqz   $v0, .L600
/* 05D4 */ lw     $gp, 0x28($sp)
/* 05D8 */ lw     $t9, GOT_func_80014670($gp)
/* 05DC */ addiu  $a0, $zero, 0x58C
/* 05E0 */ addiu  $a1, $zero, 0x1
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x28($sp)
/* 05F0 */ addiu  $t4, $zero, 0x3
/* 05F4 */ lw     $v1, GOT_data($gp)
/* 05F8 */ addiu  $v1, $v1, %lo(data_0)
/* 05FC */ sb     $t4, 0x0($v1)
.L600:
/* 0600 */ addiu  $v0, $zero, 0x1
.L604:
/* 0604 */ addiu  $t5, $zero, 0x1
/* 0608 */ sb     $t5, 0xF($s0)
/* 060C */ b      .L728
/* 0610 */ sh     $v0, 0x8($s0)
/* 0614 */ lw     $a0, 0x4($s0)
.L618:
/* 0618 */ beqz   $a0, .L640
/* 061C */ nop
/* 0620 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0624 */ lw     $t9, 0x0($t9)
/* 0628 */ lw     $t6, 0x0($t9)
/* 062C */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0630 */ jalr   $t9
/* 0634 */ nop
/* 0638 */ lw     $gp, 0x28($sp)
/* 063C */ sw     $zero, 0x4($s0)
.L640:
/* 0640 */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0644 */ lw     $a0, 0x78($sp)
/* 0648 */ lw     $t0, 0x0($t0)
/* 064C */ lw     $t7, 0x0($t0)
/* 0650 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ lw     $gp, 0x28($sp)
/* 0660 */ lw     $a0, 0x78($sp)
/* 0664 */ lw     $t1, GOT_gDLL_expgfx($gp)
/* 0668 */ lw     $t1, 0x0($t1)
/* 066C */ lw     $t8, 0x0($t1)
/* 0670 */ lw     $t9, 0x14($t8)  # gDLL_expgfx[4]
/* 0674 */ jalr   $t9
/* 0678 */ nop
/* 067C */ lw     $a0, 0x0($s0)
/* 0680 */ addiu  $at, $zero, -0x1
/* 0684 */ lw     $gp, 0x28($sp)
/* 0688 */ beq    $a0, $at, .L6BC
/* 068C */ nop
/* 0690 */ lw     $t9, GOT_func_800147EC($gp)
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ beqz   $v0, .L6BC
/* 06A0 */ lw     $gp, 0x28($sp)
/* 06A4 */ lw     $t9, GOT_func_80014670($gp)
/* 06A8 */ lw     $a0, 0x0($s0)
/* 06AC */ or     $a1, $zero, $zero
/* 06B0 */ jalr   $t9
/* 06B4 */ nop
/* 06B8 */ lw     $gp, 0x28($sp)
.L6BC:
/* 06BC */ lw     $v1, GOT_data($gp)
/* 06C0 */ addiu  $at, $zero, 0x1
/* 06C4 */ addiu  $v1, $v1, %lo(data_0)
/* 06C8 */ lb     $v0, 0x0($v1)
/* 06CC */ bnel   $v0, $at, .L6EC
/* 06D0 */ addiu  $at, $zero, 0x3
/* 06D4 */ lbu    $t2, 0x11($s0)
/* 06D8 */ bnel   $t2, $zero, .L6EC
/* 06DC */ addiu  $at, $zero, 0x3
/* 06E0 */ sb     $zero, 0x0($v1)
/* 06E4 */ lb     $v0, 0x0($v1)
/* 06E8 */ addiu  $at, $zero, 0x3
.L6EC:
/* 06EC */ bnel   $v0, $at, .L72C
/* 06F0 */ lw     $ra, 0x2C($sp)
/* 06F4 */ lbu    $t3, 0x11($s0)
/* 06F8 */ addiu  $at, $zero, 0x1
/* 06FC */ bnel   $t3, $at, .L72C
/* 0700 */ lw     $ra, 0x2C($sp)
/* 0704 */ lw     $t9, GOT_func_80014670($gp)
/* 0708 */ addiu  $a0, $zero, 0x58C
/* 070C */ or     $a1, $zero, $zero
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x28($sp)
/* 071C */ lw     $v1, GOT_data($gp)
/* 0720 */ addiu  $v1, $v1, %lo(data_0)
/* 0724 */ sb     $zero, 0x0($v1)
.L728:
/* 0728 */ lw     $ra, 0x2C($sp)
.L72C:
/* 072C */ lw     $s0, 0x24($sp)
/* 0730 */ addiu  $sp, $sp, 0x78
/* 0734 */ jr     $ra
/* 0738 */ nop

# export 2
glabel MMSH_Torch_update
/* 073C */ sw     $a0, 0x0($sp)
/* 0740 */ jr     $ra
/* 0744 */ nop

# export 3
glabel MMSH_Torch_print
/* 0748 */ lui    $gp, 0x0
/* 074C */ ori    $gp, $gp, 0x0
/* 0750 */ nop
/* 0754 */ addiu  $sp, $sp, -0xA0
/* 0758 */ sw     $s0, 0x20($sp)
/* 075C */ or     $s0, $a0, $zero
/* 0760 */ sw     $ra, 0x2C($sp)
/* 0764 */ sw     $gp, 0x28($sp)
/* 0768 */ sw     $s1, 0x24($sp)
/* 076C */ sw     $a1, 0xA4($sp)
/* 0770 */ sw     $a2, 0xA8($sp)
/* 0774 */ sw     $a3, 0xAC($sp)
/* 0778 */ lb     $t8, 0xB7($sp)
/* 077C */ lw     $s1, 0xB8($s0)
/* 0780 */ bnel   $t8, $zero, .L798
/* 0784 */ lbu    $t0, 0xE($s1)
/* 0788 */ sh     $zero, 0x8($s1)
/* 078C */ b      .LA10
/* 0790 */ sb     $zero, 0xC($s1)
/* 0794 */ lbu    $t0, 0xE($s1)
.L798:
/* 0798 */ addiu  $t1, $zero, 0x1
/* 079C */ beql   $t0, $zero, .LA14
/* 07A0 */ lw     $ra, 0x2C($sp)
/* 07A4 */ sb     $t1, 0xC($s1)
/* 07A8 */ lw     $t9, GOT_func_800037D8($gp)
/* 07AC */ jalr   $t9
/* 07B0 */ nop
/* 07B4 */ lwc1   $f18, 0xC($v0)
/* 07B8 */ lwc1   $f8, 0xC($s0)
/* 07BC */ lw     $gp, 0x28($sp)
/* 07C0 */ sub.s  $f4, $f18, $f8
/* 07C4 */ lw     $t9, GOT_sqrtf($gp)
/* 07C8 */ swc1   $f4, 0x70($sp)
/* 07CC */ lwc1   $f6, 0x10($s0)
/* 07D0 */ lwc1   $f10, 0x10($v0)
/* 07D4 */ sub.s  $f16, $f10, $f6
/* 07D8 */ lwc1   $f10, 0x70($sp)
/* 07DC */ swc1   $f16, 0x74($sp)
/* 07E0 */ lwc1   $f8, 0x14($s0)
/* 07E4 */ lwc1   $f18, 0x14($v0)
/* 07E8 */ mul.s  $f6, $f10, $f10
/* 07EC */ lwc1   $f16, 0x74($sp)
/* 07F0 */ sub.s  $f4, $f18, $f8
/* 07F4 */ sw     $v0, 0x98($sp)
/* 07F8 */ mul.s  $f18, $f16, $f16
/* 07FC */ swc1   $f4, 0x78($sp)
/* 0800 */ lwc1   $f4, 0x78($sp)
/* 0804 */ mul.s  $f10, $f4, $f4
/* 0808 */ add.s  $f8, $f6, $f18
/* 080C */ jalr   $t9
/* 0810 */ add.s  $f12, $f10, $f8
/* 0814 */ lui    $at, 0x4248
/* 0818 */ mtc1   $at, $f16
/* 081C */ lw     $gp, 0x28($sp)
/* 0820 */ lw     $v1, 0x98($sp)
/* 0824 */ c.lt.s $f16, $f0
/* 0828 */ mov.s  $f2, $f0
/* 082C */ lui    $at, 0x4200
/* 0830 */ bc1fl  .L978
/* 0834 */ lh     $v0, 0x8($s1)
/* 0838 */ mtc1   $at, $f0
/* 083C */ lui    $at, 0xC1A0
/* 0840 */ mtc1   $at, $f12
/* 0844 */ lui    $at, 0x3F80
/* 0848 */ mtc1   $at, $f6
/* 084C */ lwc1   $f18, 0x70($sp)
/* 0850 */ lwc1   $f10, 0x74($sp)
/* 0854 */ div.s  $f2, $f6, $f2
/* 0858 */ lwc1   $f16, 0x78($sp)
/* 085C */ lw     $t9, GOT_func_80007EE0($gp)
/* 0860 */ addiu  $a0, $sp, 0x64
/* 0864 */ addiu  $a1, $sp, 0x90
/* 0868 */ mul.s  $f4, $f18, $f2
/* 086C */ nop
/* 0870 */ mul.s  $f8, $f10, $f2
/* 0874 */ nop
/* 0878 */ mul.s  $f6, $f16, $f2
/* 087C */ swc1   $f4, 0x70($sp)
/* 0880 */ swc1   $f4, 0x30($sp)
/* 0884 */ mul.s  $f18, $f4, $f0
/* 0888 */ swc1   $f8, 0x74($sp)
/* 088C */ mul.s  $f10, $f8, $f0
/* 0890 */ swc1   $f6, 0x78($sp)
/* 0894 */ mul.s  $f16, $f6, $f0
/* 0898 */ swc1   $f18, 0x64($sp)
/* 089C */ swc1   $f10, 0x68($sp)
/* 08A0 */ swc1   $f16, 0x6C($sp)
/* 08A4 */ lwc1   $f4, 0xC($s0)
/* 08A8 */ add.s  $f4, $f4, $f18
/* 08AC */ swc1   $f4, 0x64($sp)
/* 08B0 */ lwc1   $f18, 0x10($s0)
/* 08B4 */ add.s  $f4, $f18, $f10
/* 08B8 */ swc1   $f4, 0x68($sp)
/* 08BC */ lwc1   $f18, 0x14($s0)
/* 08C0 */ lwc1   $f4, 0x30($sp)
/* 08C4 */ add.s  $f10, $f18, $f16
/* 08C8 */ mul.s  $f18, $f4, $f12
/* 08CC */ nop
/* 08D0 */ mul.s  $f16, $f8, $f12
/* 08D4 */ swc1   $f10, 0x6C($sp)
/* 08D8 */ mul.s  $f10, $f6, $f12
/* 08DC */ swc1   $f18, 0x58($sp)
/* 08E0 */ swc1   $f16, 0x5C($sp)
/* 08E4 */ swc1   $f10, 0x60($sp)
/* 08E8 */ lwc1   $f4, 0xC($v1)
/* 08EC */ add.s  $f8, $f4, $f18
/* 08F0 */ swc1   $f8, 0x58($sp)
/* 08F4 */ lwc1   $f6, 0x10($v1)
/* 08F8 */ add.s  $f4, $f6, $f16
/* 08FC */ swc1   $f4, 0x5C($sp)
/* 0900 */ lwc1   $f18, 0x14($v1)
/* 0904 */ add.s  $f8, $f18, $f10
/* 0908 */ jalr   $t9
/* 090C */ swc1   $f8, 0x60($sp)
/* 0910 */ lw     $gp, 0x28($sp)
/* 0914 */ addiu  $a0, $sp, 0x58
/* 0918 */ addiu  $a1, $sp, 0x88
/* 091C */ lw     $t9, GOT_func_80007EE0($gp)
/* 0920 */ jalr   $t9
/* 0924 */ nop
/* 0928 */ lw     $gp, 0x28($sp)
/* 092C */ addiu  $a0, $sp, 0x90
/* 0930 */ addiu  $a1, $sp, 0x88
/* 0934 */ lw     $t9, GOT_func_80008048($gp)
/* 0938 */ addiu  $a2, $sp, 0x80
/* 093C */ or     $a3, $zero, $zero
/* 0940 */ jalr   $t9
/* 0944 */ sw     $zero, 0x10($sp)
/* 0948 */ bnez   $v0, .L974
/* 094C */ lw     $gp, 0x28($sp)
/* 0950 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0954 */ sb     $zero, 0xC($s1)
/* 0958 */ or     $a0, $s0, $zero
/* 095C */ lw     $t2, 0x0($t2)
/* 0960 */ lw     $t3, 0x0($t2)
/* 0964 */ lw     $t9, 0x14($t3)  # gDLL_expgfx[4]
/* 0968 */ jalr   $t9
/* 096C */ nop
/* 0970 */ lw     $gp, 0x28($sp)
.L974:
/* 0974 */ lh     $v0, 0x8($s1)
.L978:
/* 0978 */ blezl  $v0, .L998
/* 097C */ lbu    $t6, 0xC($s1)
/* 0980 */ lw     $t4, GOT_D_8008C950($gp)
/* 0984 */ lbu    $t4, 0x0($t4)
/* 0988 */ subu   $t5, $v0, $t4
/* 098C */ b      .LA10
/* 0990 */ sh     $t5, 0x8($s1)
/* 0994 */ lbu    $t6, 0xC($s1)
.L998:
/* 0998 */ lui    $at, 0x40A0
/* 099C */ addiu  $t7, $zero, -0x1
/* 09A0 */ beqz   $t6, .L9F0
/* 09A4 */ nop
/* 09A8 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 09AC */ mtc1   $zero, $f0
/* 09B0 */ mtc1   $at, $f6
/* 09B4 */ lw     $t8, 0x0($t8)
/* 09B8 */ sw     $t7, 0x10($sp)
/* 09BC */ sw     $zero, 0x14($sp)
/* 09C0 */ swc1   $f0, 0x4C($sp)
/* 09C4 */ swc1   $f0, 0x54($sp)
/* 09C8 */ swc1   $f6, 0x50($sp)
/* 09CC */ lw     $t0, 0x0($t8)
/* 09D0 */ or     $a0, $s0, $zero
/* 09D4 */ addiu  $a1, $zero, 0x1F7
/* 09D8 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 09DC */ addiu  $a2, $sp, 0x40
/* 09E0 */ addiu  $a3, $zero, 0x12
/* 09E4 */ jalr   $t9
/* 09E8 */ nop
/* 09EC */ lw     $gp, 0x28($sp)
.L9F0:
/* 09F0 */ lw     $t9, GOT_mathRnd($gp)
/* 09F4 */ addiu  $a0, $zero, -0xA
/* 09F8 */ addiu  $a1, $zero, 0xA
/* 09FC */ jalr   $t9
/* 0A00 */ nop
/* 0A04 */ lw     $gp, 0x28($sp)
/* 0A08 */ addiu  $t1, $v0, 0x3C
/* 0A0C */ sh     $t1, 0x8($s1)
.LA10:
/* 0A10 */ lw     $ra, 0x2C($sp)
.LA14:
/* 0A14 */ lw     $s0, 0x20($sp)
/* 0A18 */ lw     $s1, 0x24($sp)
/* 0A1C */ jr     $ra
/* 0A20 */ addiu  $sp, $sp, 0xA0

# export 4
glabel MMSH_Torch_free
/* 0A24 */ lui    $gp, 0x0
/* 0A28 */ ori    $gp, $gp, 0x0
/* 0A2C */ nop
/* 0A30 */ addiu  $sp, $sp, -0x28
/* 0A34 */ sw     $ra, 0x1C($sp)
/* 0A38 */ sw     $gp, 0x18($sp)
/* 0A3C */ sw     $a0, 0x28($sp)
/* 0A40 */ sw     $a1, 0x2C($sp)
/* 0A44 */ lw     $t6, 0x28($sp)
/* 0A48 */ lw     $v0, 0xB8($t6)
/* 0A4C */ lw     $a1, 0x4($v0)
/* 0A50 */ beqz   $a1, .LA84
/* 0A54 */ nop
/* 0A58 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0A5C */ sw     $v0, 0x24($sp)
/* 0A60 */ or     $a0, $a1, $zero
/* 0A64 */ lw     $t7, 0x0($t7)
/* 0A68 */ lw     $t8, 0x0($t7)
/* 0A6C */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0A70 */ jalr   $t9
/* 0A74 */ nop
/* 0A78 */ lw     $v0, 0x24($sp)
/* 0A7C */ lw     $gp, 0x18($sp)
/* 0A80 */ sw     $zero, 0x4($v0)
.LA84:
/* 0A84 */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0A88 */ lw     $a0, 0x28($sp)
/* 0A8C */ lw     $t0, 0x0($t0)
/* 0A90 */ lw     $t1, 0x0($t0)
/* 0A94 */ lw     $t9, 0x18($t1)  # gDLL_modgfx[5]
/* 0A98 */ jalr   $t9
/* 0A9C */ nop
/* 0AA0 */ lw     $gp, 0x18($sp)
/* 0AA4 */ lw     $a0, 0x28($sp)
/* 0AA8 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0AAC */ lw     $t2, 0x0($t2)
/* 0AB0 */ lw     $t3, 0x0($t2)
/* 0AB4 */ lw     $t9, 0x18($t3)  # gDLL_expgfx[5]
/* 0AB8 */ jalr   $t9
/* 0ABC */ nop
/* 0AC0 */ lw     $gp, 0x18($sp)
/* 0AC4 */ lw     $ra, 0x1C($sp)
/* 0AC8 */ addiu  $sp, $sp, 0x28
/* 0ACC */ jr     $ra
/* 0AD0 */ nop

# export 5
glabel MMSH_Torch_getModelFlags
/* 0AD4 */ sw     $a0, 0x0($sp)
/* 0AD8 */ addiu  $v0, $zero, 0x1
/* 0ADC */ jr     $ra
/* 0AE0 */ nop

# export 6
glabel MMSH_Torch_getStateSize
/* 0AE4 */ sw     $a0, 0x0($sp)
/* 0AE8 */ sw     $a1, 0x4($sp)
/* 0AEC */ addiu  $v0, $zero, 0x14
/* 0AF0 */ jr     $ra
/* 0AF4 */ nop
/* 0AF8 */ nop
/* 0AFC */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x000003E7
    .word 0x0000019D
    .word 0x0000019E
    .word 0x00000028
data_14:
    .word 0x000003E7
    .word 0x0000008C
    .word 0x0000008D
    .word 0x00000028
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
