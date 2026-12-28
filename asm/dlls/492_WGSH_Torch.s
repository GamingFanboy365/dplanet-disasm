# DLL 492 (id 0x811B): WGSH_Torch (objects: WGSH_Torch)
# text 0xBF0, rodata 0x20, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WGSH_Torch_ctor
dll_dtor   WGSH_Torch_dtor
dll_export WGSH_Torch_setup  # 0
dll_export WGSH_Torch_control  # 1
dll_export WGSH_Torch_update  # 2
dll_export WGSH_Torch_print  # 3
dll_export WGSH_Torch_free  # 4
dll_export WGSH_Torch_getModelFlags  # 5
dll_export WGSH_Torch_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import func_80023914, 0x14
got_import func_8001621C, 0x18
got_import gDLL_amsfx, 0x1C
got_import func_800456AC, 0x20
got_import func_800147EC, 0x24
got_import func_80060B20, 0x28
got_import D_8008C950, 0x2C
got_import func_80025F40, 0x30
got_import func_80014670, 0x34
got_import dllFree, 0x38
got_import gDLL_partfx, 0x3C
got_import gDLL_modgfx, 0x40
got_import gDLL_expgfx, 0x44
got_import func_800037D8, 0x48
got_import sqrtf, 0x4C
got_import func_80007EE0, 0x50
got_import func_80008048, 0x54
got_import mathRnd, 0x58
dll_gp_relocs
    .word WGSH_Torch_setup
    .word WGSH_Torch_control
    .word WGSH_Torch_print
    .word WGSH_Torch_free
dll_data_relocs
dll_got_end

dll_text

glabel WGSH_Torch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WGSH_Torch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WGSH_Torch_setup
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
/* 00B4 */ lwc1   $f16, %lo(ro_14)($at)
/* 00B8 */ swc1   $f16, 0x8($s0)
.LBC:
/* 00BC */ lb     $t5, 0x19($a2)
/* 00C0 */ sb     $zero, 0x10($v1)
/* 00C4 */ sb     $zero, 0x13($v1)
/* 00C8 */ sb     $t5, 0xF($v1)
/* 00CC */ lh     $t9, 0x1E($a2)
/* 00D0 */ lui    $at, 0xC000
/* 00D4 */ mtc1   $at, $f18
/* 00D8 */ sw     $t9, 0x0($v1)
/* 00DC */ addiu  $at, $zero, 0x1
/* 00E0 */ swc1   $f18, 0x54($sp)
/* 00E4 */ lbu    $v0, 0xF($v1)
/* 00E8 */ beql   $v0, $zero, .L104
/* 00EC */ sb     $t8, 0x10($v1)
/* 00F0 */ beql   $v0, $at, .L170
/* 00F4 */ lh     $t2, 0x1C($a2)
/* 00F8 */ b      .L198
/* 00FC */ sh     $zero, 0x8($v1)
/* 0100 */ sb     $t8, 0x10($v1)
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
/* 012C */ bnel   $t6, $zero, .L198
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
/* 0164 */ b      .L194
/* 0168 */ lw     $v1, 0x30($sp)
/* 016C */ lh     $t2, 0x1C($a2)
.L170:
/* 0170 */ sb     $zero, 0x11($v1)
/* 0174 */ sb     $zero, 0x12($v1)
/* 0178 */ andi   $t3, $t2, 0xFF
/* 017C */ sll    $t4, $t3, 2
/* 0180 */ addu   $t4, $t4, $t3
/* 0184 */ sll    $t4, $t4, 3
/* 0188 */ addiu  $t5, $t4, 0x398
/* 018C */ sh     $t5, 0xC($v1)
/* 0190 */ sb     $t2, 0x13($v1)
.L194:
/* 0194 */ sh     $zero, 0x8($v1)
.L198:
/* 0198 */ lw     $ra, 0x24($sp)
/* 019C */ lw     $s0, 0x1C($sp)
/* 01A0 */ addiu  $sp, $sp, 0x60
/* 01A4 */ jr     $ra
/* 01A8 */ nop

# export 1
glabel WGSH_Torch_control
/* 01AC */ lui    $gp, 0x0
/* 01B0 */ ori    $gp, $gp, 0x0
/* 01B4 */ nop
/* 01B8 */ addiu  $sp, $sp, -0x78
/* 01BC */ sw     $ra, 0x2C($sp)
/* 01C0 */ sw     $gp, 0x28($sp)
/* 01C4 */ sw     $s0, 0x24($sp)
/* 01C8 */ sw     $a0, 0x78($sp)
/* 01CC */ lw     $t8, GOT_data($gp)
/* 01D0 */ lw     $t6, 0x78($sp)
/* 01D4 */ addiu  $t7, $sp, 0x3C
/* 01D8 */ addiu  $t8, $t8, %lo(data_14)
/* 01DC */ lw     $at, 0x0($t8)
/* 01E0 */ lw     $t1, 0x4($t8)
/* 01E4 */ lw     $s0, 0xB8($t6)
/* 01E8 */ sw     $at, 0x0($t7)
/* 01EC */ sw     $t1, 0x4($t7)
/* 01F0 */ lw     $t1, 0xC($t8)
/* 01F4 */ lw     $at, 0x8($t8)
/* 01F8 */ sw     $t1, 0xC($t7)
/* 01FC */ sw     $at, 0x8($t7)
/* 0200 */ lw     $t9, GOT_func_80023914($gp)
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $gp, 0x28($sp)
/* 0210 */ lw     $a1, 0x78($sp)
/* 0214 */ addiu  $a0, $v0, 0x18
/* 0218 */ lw     $t9, GOT_func_8001621C($gp)
/* 021C */ addiu  $a1, $a1, 0x18
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $a0, 0x4($s0)
/* 022C */ lw     $gp, 0x28($sp)
/* 0230 */ lui    $at, 0x42B4
/* 0234 */ bnel   $a0, $zero, .L2A4
/* 0238 */ mtc1   $at, $f6
/* 023C */ lui    $at, 0x42B4
/* 0240 */ mtc1   $at, $f4
/* 0244 */ nop
/* 0248 */ c.lt.s $f0, $f4
/* 024C */ nop
/* 0250 */ bc1f   .L2E4
/* 0254 */ nop
/* 0258 */ lbu    $t2, 0x10($s0)
/* 025C */ beqz   $t2, .L2E4
/* 0260 */ nop
/* 0264 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0268 */ sw     $zero, 0x10($sp)
/* 026C */ sw     $zero, 0x14($sp)
/* 0270 */ lw     $t3, 0x0($t3)
/* 0274 */ sw     $zero, 0x18($sp)
/* 0278 */ lw     $a0, 0x78($sp)
/* 027C */ lw     $t4, 0x0($t3)
/* 0280 */ addiu  $a1, $zero, 0x1D3
/* 0284 */ addiu  $a2, $zero, 0x7F
/* 0288 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 028C */ addiu  $a3, $s0, 0x4
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ b      .L2E4
/* 029C */ lw     $gp, 0x28($sp)
/* 02A0 */ mtc1   $at, $f6
.L2A4:
/* 02A4 */ nop
/* 02A8 */ c.le.s $f6, $f0
/* 02AC */ nop
/* 02B0 */ bc1f   .L2E4
/* 02B4 */ nop
/* 02B8 */ lbu    $t5, 0x10($s0)
/* 02BC */ beqz   $t5, .L2E4
/* 02C0 */ nop
/* 02C4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 02C8 */ lw     $t6, 0x0($t6)
/* 02CC */ lw     $t0, 0x0($t6)
/* 02D0 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lw     $gp, 0x28($sp)
/* 02E0 */ sw     $zero, 0x4($s0)
.L2E4:
/* 02E4 */ lw     $t9, GOT_func_800456AC($gp)
/* 02E8 */ lw     $a0, 0x78($sp)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x28($sp)
/* 02F8 */ addiu  $a0, $zero, 0x1D1
/* 02FC */ lw     $t9, GOT_func_800147EC($gp)
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x28($sp)
/* 030C */ lh     $a1, 0xC($s0)
/* 0310 */ or     $a2, $v0, $zero
/* 0314 */ lw     $t9, GOT_func_80060B20($gp)
/* 0318 */ lw     $a0, GOT_ro($gp)
/* 031C */ jalr   $t9
/* 0320 */ addiu  $a0, $a0, %lo(ro_0)
/* 0324 */ lh     $v1, 0xC($s0)
/* 0328 */ lw     $gp, 0x28($sp)
/* 032C */ addiu  $at, $zero, 0x1
/* 0330 */ blezl  $v1, .L34C
/* 0334 */ lbu    $v0, 0xF($s0)
/* 0338 */ lw     $t7, GOT_D_8008C950($gp)
/* 033C */ lbu    $t7, 0x0($t7)
/* 0340 */ subu   $t8, $v1, $t7
/* 0344 */ sh     $t8, 0xC($s0)
/* 0348 */ lbu    $v0, 0xF($s0)
.L34C:
/* 034C */ beql   $v0, $zero, .L824
/* 0350 */ lw     $ra, 0x2C($sp)
/* 0354 */ bne    $v0, $at, .L820
/* 0358 */ lui    $at, 0xC000
/* 035C */ mtc1   $at, $f8
/* 0360 */ or     $a1, $zero, $zero
/* 0364 */ or     $a2, $zero, $zero
/* 0368 */ swc1   $f8, 0x5C($sp)
/* 036C */ lbu    $t1, 0x10($s0)
/* 0370 */ or     $a3, $zero, $zero
/* 0374 */ sb     $t1, 0x12($s0)
/* 0378 */ lw     $t9, GOT_func_80025F40($gp)
/* 037C */ lw     $a0, 0x78($sp)
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ bnez   $v0, .L3A4
/* 038C */ lw     $gp, 0x28($sp)
/* 0390 */ lh     $v1, 0xC($s0)
/* 0394 */ beqz   $v1, .L40C
/* 0398 */ slti   $at, $v1, 0x15
/* 039C */ beql   $at, $zero, .L410
/* 03A0 */ lbu    $t1, 0x10($s0)
.L3A4:
/* 03A4 */ lbu    $t2, 0x10($s0)
/* 03A8 */ addiu  $t3, $zero, 0x1
/* 03AC */ addiu  $t6, $zero, 0x3E8
/* 03B0 */ subu   $t4, $t3, $t2
/* 03B4 */ andi   $t5, $t4, 0xFF
/* 03B8 */ beqz   $t5, .L3C4
/* 03BC */ sb     $t4, 0x10($s0)
/* 03C0 */ sh     $t6, 0xA($s0)
.L3C4:
/* 03C4 */ lh     $t0, 0xC($s0)
/* 03C8 */ beql   $t0, $zero, .L410
/* 03CC */ lbu    $t1, 0x10($s0)
/* 03D0 */ lw     $at, GOT_data($gp)
/* 03D4 */ sh     $zero, 0xC($s0)
/* 03D8 */ addiu  $t9, $zero, 0x3
/* 03DC */ sb     $t9, %lo(data_0)($at)
/* 03E0 */ lbu    $t8, 0x13($s0)
/* 03E4 */ addiu  $t7, $zero, 0x12C
/* 03E8 */ addiu  $at, $zero, 0x2
/* 03EC */ bne    $t8, $at, .L40C
/* 03F0 */ sh     $t7, 0xA($s0)
/* 03F4 */ lw     $t9, GOT_func_80014670($gp)
/* 03F8 */ addiu  $a0, $zero, 0x1D1
/* 03FC */ addiu  $a1, $zero, 0x1
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lw     $gp, 0x28($sp)
.L40C:
/* 040C */ lbu    $t1, 0x10($s0)
.L410:
/* 0410 */ beql   $t1, $zero, .L44C
/* 0414 */ lbu    $v1, 0x10($s0)
/* 0418 */ lh     $v0, 0xA($s0)
/* 041C */ beql   $v0, $zero, .L44C
/* 0420 */ lbu    $v1, 0x10($s0)
/* 0424 */ lw     $t3, GOT_D_8008C950($gp)
/* 0428 */ lbu    $t3, 0x0($t3)
/* 042C */ subu   $t2, $v0, $t3
/* 0430 */ sh     $t2, 0xA($s0)
/* 0434 */ lh     $t4, 0xA($s0)
/* 0438 */ bgtzl  $t4, .L44C
/* 043C */ lbu    $v1, 0x10($s0)
/* 0440 */ sh     $zero, 0xA($s0)
/* 0444 */ sb     $zero, 0x10($s0)
/* 0448 */ lbu    $v1, 0x10($s0)
.L44C:
/* 044C */ beql   $v1, $zero, .L4B0
/* 0450 */ lbu    $t7, 0x12($s0)
/* 0454 */ lh     $t5, 0x8($s0)
/* 0458 */ bgtzl  $t5, .L4B0
/* 045C */ lbu    $t7, 0x12($s0)
/* 0460 */ lbu    $t6, 0x11($s0)
/* 0464 */ beql   $t6, $zero, .L4B0
/* 0468 */ lbu    $t7, 0x12($s0)
/* 046C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0470 */ sb     $zero, 0x11($s0)
/* 0474 */ sw     $zero, 0x18($sp)
/* 0478 */ lw     $t0, 0x0($t0)
/* 047C */ sw     $zero, 0x14($sp)
/* 0480 */ sw     $zero, 0x10($sp)
/* 0484 */ lw     $t9, 0x0($t0)
/* 0488 */ lw     $a0, 0x78($sp)
/* 048C */ addiu  $a1, $zero, 0x424
/* 0490 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0494 */ addiu  $a2, $zero, 0x7F
/* 0498 */ or     $a3, $zero, $zero
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $gp, 0x28($sp)
/* 04A8 */ lbu    $v1, 0x10($s0)
/* 04AC */ lbu    $t7, 0x12($s0)
.L4B0:
/* 04B0 */ beql   $t7, $v1, .L824
/* 04B4 */ lw     $ra, 0x2C($sp)
/* 04B8 */ beql   $v1, $zero, .L6D4
/* 04BC */ lw     $a0, 0x4($s0)
/* 04C0 */ lw     $t9, GOT_dllLoad($gp)
/* 04C4 */ addiu  $a0, $zero, 0x1011
/* 04C8 */ addiu  $a1, $zero, 0x1
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ sw     $v0, 0x64($sp)
/* 04D8 */ lbu    $t8, 0x13($s0)
/* 04DC */ addiu  $t6, $zero, -0x1
/* 04E0 */ addiu  $t0, $sp, 0x3C
/* 04E4 */ sll    $t1, $t8, 1
/* 04E8 */ addiu  $t3, $t1, 0x19D
/* 04EC */ sw     $t3, 0x40($sp)
/* 04F0 */ lbu    $t2, 0x13($s0)
/* 04F4 */ sw     $t0, 0x14($sp)
/* 04F8 */ sw     $t6, 0x10($sp)
/* 04FC */ sll    $t4, $t2, 1
/* 0500 */ addiu  $t5, $t4, 0x19E
/* 0504 */ sw     $t5, 0x44($sp)
/* 0508 */ lw     $t9, 0x0($v0)
/* 050C */ lui    $a3, 0x1
/* 0510 */ lw     $gp, 0x28($sp)
/* 0514 */ lw     $t9, 0x4($t9)
/* 0518 */ ori    $a3, $a3, 0x4
/* 051C */ lw     $a0, 0x78($sp)
/* 0520 */ addiu  $a1, $zero, 0x1
/* 0524 */ jalr   $t9
/* 0528 */ addiu  $a2, $sp, 0x4C
/* 052C */ lw     $gp, 0x28($sp)
/* 0530 */ lw     $a0, 0x64($sp)
/* 0534 */ lw     $t9, GOT_dllFree($gp)
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ lw     $gp, 0x28($sp)
/* 0544 */ or     $v1, $zero, $zero
.L548:
/* 0548 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 054C */ addiu  $t7, $zero, -0x1
/* 0550 */ sw     $t7, 0x10($sp)
/* 0554 */ lw     $t8, 0x0($t8)
/* 0558 */ sw     $zero, 0x14($sp)
/* 055C */ sw     $v1, 0x68($sp)
/* 0560 */ lw     $t1, 0x0($t8)
/* 0564 */ lw     $a0, 0x78($sp)
/* 0568 */ addiu  $a1, $zero, 0x1A3
/* 056C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0570 */ or     $a2, $zero, $zero
/* 0574 */ or     $a3, $zero, $zero
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ lw     $v1, 0x68($sp)
/* 0584 */ addiu  $at, $zero, 0x64
/* 0588 */ lw     $gp, 0x28($sp)
/* 058C */ addiu  $v1, $v1, 0x1
/* 0590 */ bne    $v1, $at, .L548
/* 0594 */ nop
/* 0598 */ lw     $a0, 0x0($s0)
/* 059C */ addiu  $at, $zero, -0x1
/* 05A0 */ beq    $a0, $at, .L5D4
/* 05A4 */ nop
/* 05A8 */ lw     $t9, GOT_func_800147EC($gp)
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ bnez   $v0, .L5D4
/* 05B8 */ lw     $gp, 0x28($sp)
/* 05BC */ lw     $t9, GOT_func_80014670($gp)
/* 05C0 */ lw     $a0, 0x0($s0)
/* 05C4 */ addiu  $a1, $zero, 0x1
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ lw     $gp, 0x28($sp)
.L5D4:
/* 05D4 */ lw     $t3, GOT_data($gp)
/* 05D8 */ lb     $t3, %lo(data_0)($t3)
/* 05DC */ bnez   $t3, .L614
/* 05E0 */ nop
/* 05E4 */ lbu    $t2, 0x13($s0)
/* 05E8 */ bnez   $t2, .L614
/* 05EC */ nop
/* 05F0 */ lw     $t9, GOT_func_800147EC($gp)
/* 05F4 */ lw     $a0, 0x0($s0)
/* 05F8 */ jalr   $t9
/* 05FC */ nop
/* 0600 */ beqz   $v0, .L614
/* 0604 */ lw     $gp, 0x28($sp)
/* 0608 */ lw     $at, GOT_data($gp)
/* 060C */ addiu  $t4, $zero, 0x1
/* 0610 */ sb     $t4, %lo(data_0)($at)
.L614:
/* 0614 */ lw     $t5, GOT_data($gp)
/* 0618 */ addiu  $at, $zero, 0x1
/* 061C */ lb     $t5, %lo(data_0)($t5)
/* 0620 */ bne    $t5, $at, .L65C
/* 0624 */ nop
/* 0628 */ lbu    $t6, 0x13($s0)
/* 062C */ addiu  $at, $zero, 0x1
/* 0630 */ bne    $t6, $at, .L65C
/* 0634 */ nop
/* 0638 */ lw     $t9, GOT_func_800147EC($gp)
/* 063C */ lw     $a0, 0x0($s0)
/* 0640 */ jalr   $t9
/* 0644 */ nop
/* 0648 */ beqz   $v0, .L65C
/* 064C */ lw     $gp, 0x28($sp)
/* 0650 */ lw     $at, GOT_data($gp)
/* 0654 */ addiu  $t0, $zero, 0x2
/* 0658 */ sb     $t0, %lo(data_0)($at)
.L65C:
/* 065C */ lw     $t7, GOT_data($gp)
/* 0660 */ addiu  $at, $zero, 0x2
/* 0664 */ lb     $t7, %lo(data_0)($t7)
/* 0668 */ bnel   $t7, $at, .L6C0
/* 066C */ addiu  $t9, $zero, 0x1
/* 0670 */ lbu    $t8, 0x13($s0)
/* 0674 */ addiu  $at, $zero, 0x2
/* 0678 */ bnel   $t8, $at, .L6C0
/* 067C */ addiu  $t9, $zero, 0x1
/* 0680 */ lw     $t9, GOT_func_800147EC($gp)
/* 0684 */ lw     $a0, 0x0($s0)
/* 0688 */ jalr   $t9
/* 068C */ nop
/* 0690 */ beqz   $v0, .L6BC
/* 0694 */ lw     $gp, 0x28($sp)
/* 0698 */ lw     $t9, GOT_func_80014670($gp)
/* 069C */ addiu  $a0, $zero, 0x1D1
/* 06A0 */ addiu  $a1, $zero, 0x1
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ lw     $gp, 0x28($sp)
/* 06B0 */ addiu  $t1, $zero, 0x3
/* 06B4 */ lw     $at, GOT_data($gp)
/* 06B8 */ sb     $t1, %lo(data_0)($at)
.L6BC:
/* 06BC */ addiu  $t9, $zero, 0x1
.L6C0:
/* 06C0 */ addiu  $t3, $zero, 0x1
/* 06C4 */ sb     $t9, 0x11($s0)
/* 06C8 */ b      .L820
/* 06CC */ sh     $t3, 0x8($s0)
/* 06D0 */ lw     $a0, 0x4($s0)
.L6D4:
/* 06D4 */ beqz   $a0, .L6FC
/* 06D8 */ nop
/* 06DC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 06E0 */ lw     $t2, 0x0($t2)
/* 06E4 */ lw     $t4, 0x0($t2)
/* 06E8 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ lw     $gp, 0x28($sp)
/* 06F8 */ sw     $zero, 0x4($s0)
.L6FC:
/* 06FC */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 0700 */ lw     $a0, 0x78($sp)
/* 0704 */ lw     $t5, 0x0($t5)
/* 0708 */ lw     $t6, 0x0($t5)
/* 070C */ lw     $t9, 0x18($t6)  # gDLL_modgfx[5]
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x28($sp)
/* 071C */ lw     $a0, 0x78($sp)
/* 0720 */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 0724 */ lw     $t0, 0x0($t0)
/* 0728 */ lw     $t7, 0x0($t0)
/* 072C */ lw     $t9, 0x14($t7)  # gDLL_expgfx[4]
/* 0730 */ jalr   $t9
/* 0734 */ nop
/* 0738 */ lw     $a0, 0x0($s0)
/* 073C */ addiu  $at, $zero, -0x1
/* 0740 */ lw     $gp, 0x28($sp)
/* 0744 */ beq    $a0, $at, .L778
/* 0748 */ nop
/* 074C */ lw     $t9, GOT_func_800147EC($gp)
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ beqz   $v0, .L778
/* 075C */ lw     $gp, 0x28($sp)
/* 0760 */ lw     $t9, GOT_func_80014670($gp)
/* 0764 */ lw     $a0, 0x0($s0)
/* 0768 */ or     $a1, $zero, $zero
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ lw     $gp, 0x28($sp)
.L778:
/* 0778 */ lw     $v0, GOT_data($gp)
/* 077C */ addiu  $at, $zero, 0x1
/* 0780 */ lb     $v0, %lo(data_0)($v0)
/* 0784 */ bnel   $v0, $at, .L7A8
/* 0788 */ addiu  $at, $zero, 0x2
/* 078C */ lbu    $t8, 0x13($s0)
/* 0790 */ bnel   $t8, $zero, .L7A8
/* 0794 */ addiu  $at, $zero, 0x2
/* 0798 */ lw     $at, GOT_data($gp)
/* 079C */ or     $v0, $zero, $zero
/* 07A0 */ sb     $zero, %lo(data_0)($at)
/* 07A4 */ addiu  $at, $zero, 0x2
.L7A8:
/* 07A8 */ bnel   $v0, $at, .L7D0
/* 07AC */ addiu  $at, $zero, 0x3
/* 07B0 */ lbu    $t1, 0x13($s0)
/* 07B4 */ addiu  $at, $zero, 0x1
/* 07B8 */ bnel   $t1, $at, .L7D0
/* 07BC */ addiu  $at, $zero, 0x3
/* 07C0 */ lw     $at, GOT_data($gp)
/* 07C4 */ or     $v0, $zero, $zero
/* 07C8 */ sb     $zero, %lo(data_0)($at)
/* 07CC */ addiu  $at, $zero, 0x3
.L7D0:
/* 07D0 */ bnel   $v0, $at, .L824
/* 07D4 */ lw     $ra, 0x2C($sp)
/* 07D8 */ lbu    $t3, 0x13($s0)
/* 07DC */ addiu  $at, $zero, 0x2
/* 07E0 */ bnel   $t3, $at, .L824
/* 07E4 */ lw     $ra, 0x2C($sp)
/* 07E8 */ lw     $t9, GOT_func_800147EC($gp)
/* 07EC */ addiu  $a0, $zero, 0x1D5
/* 07F0 */ jalr   $t9
/* 07F4 */ nop
/* 07F8 */ bnez   $v0, .L820
/* 07FC */ lw     $gp, 0x28($sp)
/* 0800 */ lw     $t9, GOT_func_80014670($gp)
/* 0804 */ addiu  $a0, $zero, 0x1D1
/* 0808 */ or     $a1, $zero, $zero
/* 080C */ jalr   $t9
/* 0810 */ nop
/* 0814 */ lw     $gp, 0x28($sp)
/* 0818 */ lw     $at, GOT_data($gp)
/* 081C */ sb     $zero, %lo(data_0)($at)
.L820:
/* 0820 */ lw     $ra, 0x2C($sp)
.L824:
/* 0824 */ lw     $s0, 0x24($sp)
/* 0828 */ addiu  $sp, $sp, 0x78
/* 082C */ jr     $ra
/* 0830 */ nop

# export 2
glabel WGSH_Torch_update
/* 0834 */ sw     $a0, 0x0($sp)
/* 0838 */ jr     $ra
/* 083C */ nop

# export 3
glabel WGSH_Torch_print
/* 0840 */ lui    $gp, 0x0
/* 0844 */ ori    $gp, $gp, 0x0
/* 0848 */ nop
/* 084C */ addiu  $sp, $sp, -0xA0
/* 0850 */ sw     $s0, 0x20($sp)
/* 0854 */ or     $s0, $a0, $zero
/* 0858 */ sw     $ra, 0x2C($sp)
/* 085C */ sw     $gp, 0x28($sp)
/* 0860 */ sw     $s1, 0x24($sp)
/* 0864 */ sw     $a1, 0xA4($sp)
/* 0868 */ sw     $a2, 0xA8($sp)
/* 086C */ sw     $a3, 0xAC($sp)
/* 0870 */ lb     $t8, 0xB7($sp)
/* 0874 */ lw     $s1, 0xB8($s0)
/* 0878 */ bnel   $t8, $zero, .L890
/* 087C */ lbu    $t0, 0x10($s1)
/* 0880 */ sh     $zero, 0x8($s1)
/* 0884 */ b      .LB08
/* 0888 */ sb     $zero, 0xE($s1)
/* 088C */ lbu    $t0, 0x10($s1)
.L890:
/* 0890 */ addiu  $t1, $zero, 0x1
/* 0894 */ beql   $t0, $zero, .LB0C
/* 0898 */ lw     $ra, 0x2C($sp)
/* 089C */ sb     $t1, 0xE($s1)
/* 08A0 */ lw     $t9, GOT_func_800037D8($gp)
/* 08A4 */ jalr   $t9
/* 08A8 */ nop
/* 08AC */ lwc1   $f18, 0xC($v0)
/* 08B0 */ lwc1   $f8, 0xC($s0)
/* 08B4 */ lw     $gp, 0x28($sp)
/* 08B8 */ sub.s  $f4, $f18, $f8
/* 08BC */ lw     $t9, GOT_sqrtf($gp)
/* 08C0 */ swc1   $f4, 0x70($sp)
/* 08C4 */ lwc1   $f6, 0x10($s0)
/* 08C8 */ lwc1   $f10, 0x10($v0)
/* 08CC */ sub.s  $f16, $f10, $f6
/* 08D0 */ lwc1   $f10, 0x70($sp)
/* 08D4 */ swc1   $f16, 0x74($sp)
/* 08D8 */ lwc1   $f8, 0x14($s0)
/* 08DC */ lwc1   $f18, 0x14($v0)
/* 08E0 */ mul.s  $f6, $f10, $f10
/* 08E4 */ lwc1   $f16, 0x74($sp)
/* 08E8 */ sub.s  $f4, $f18, $f8
/* 08EC */ sw     $v0, 0x98($sp)
/* 08F0 */ mul.s  $f18, $f16, $f16
/* 08F4 */ swc1   $f4, 0x78($sp)
/* 08F8 */ lwc1   $f4, 0x78($sp)
/* 08FC */ mul.s  $f10, $f4, $f4
/* 0900 */ add.s  $f8, $f6, $f18
/* 0904 */ jalr   $t9
/* 0908 */ add.s  $f12, $f10, $f8
/* 090C */ lui    $at, 0x4248
/* 0910 */ mtc1   $at, $f16
/* 0914 */ lw     $gp, 0x28($sp)
/* 0918 */ lw     $v1, 0x98($sp)
/* 091C */ c.lt.s $f16, $f0
/* 0920 */ mov.s  $f2, $f0
/* 0924 */ lui    $at, 0x4200
/* 0928 */ bc1fl  .LA70
/* 092C */ lh     $v0, 0x8($s1)
/* 0930 */ mtc1   $at, $f0
/* 0934 */ lui    $at, 0xC1A0
/* 0938 */ mtc1   $at, $f12
/* 093C */ lui    $at, 0x3F80
/* 0940 */ mtc1   $at, $f6
/* 0944 */ lwc1   $f18, 0x70($sp)
/* 0948 */ lwc1   $f10, 0x74($sp)
/* 094C */ div.s  $f2, $f6, $f2
/* 0950 */ lwc1   $f16, 0x78($sp)
/* 0954 */ lw     $t9, GOT_func_80007EE0($gp)
/* 0958 */ addiu  $a0, $sp, 0x64
/* 095C */ addiu  $a1, $sp, 0x90
/* 0960 */ mul.s  $f4, $f18, $f2
/* 0964 */ nop
/* 0968 */ mul.s  $f8, $f10, $f2
/* 096C */ nop
/* 0970 */ mul.s  $f6, $f16, $f2
/* 0974 */ swc1   $f4, 0x70($sp)
/* 0978 */ swc1   $f4, 0x30($sp)
/* 097C */ mul.s  $f18, $f4, $f0
/* 0980 */ swc1   $f8, 0x74($sp)
/* 0984 */ mul.s  $f10, $f8, $f0
/* 0988 */ swc1   $f6, 0x78($sp)
/* 098C */ mul.s  $f16, $f6, $f0
/* 0990 */ swc1   $f18, 0x64($sp)
/* 0994 */ swc1   $f10, 0x68($sp)
/* 0998 */ swc1   $f16, 0x6C($sp)
/* 099C */ lwc1   $f4, 0xC($s0)
/* 09A0 */ add.s  $f4, $f4, $f18
/* 09A4 */ swc1   $f4, 0x64($sp)
/* 09A8 */ lwc1   $f18, 0x10($s0)
/* 09AC */ add.s  $f4, $f18, $f10
/* 09B0 */ swc1   $f4, 0x68($sp)
/* 09B4 */ lwc1   $f18, 0x14($s0)
/* 09B8 */ lwc1   $f4, 0x30($sp)
/* 09BC */ add.s  $f10, $f18, $f16
/* 09C0 */ mul.s  $f18, $f4, $f12
/* 09C4 */ nop
/* 09C8 */ mul.s  $f16, $f8, $f12
/* 09CC */ swc1   $f10, 0x6C($sp)
/* 09D0 */ mul.s  $f10, $f6, $f12
/* 09D4 */ swc1   $f18, 0x58($sp)
/* 09D8 */ swc1   $f16, 0x5C($sp)
/* 09DC */ swc1   $f10, 0x60($sp)
/* 09E0 */ lwc1   $f4, 0xC($v1)
/* 09E4 */ add.s  $f8, $f4, $f18
/* 09E8 */ swc1   $f8, 0x58($sp)
/* 09EC */ lwc1   $f6, 0x10($v1)
/* 09F0 */ add.s  $f4, $f6, $f16
/* 09F4 */ swc1   $f4, 0x5C($sp)
/* 09F8 */ lwc1   $f18, 0x14($v1)
/* 09FC */ add.s  $f8, $f18, $f10
/* 0A00 */ jalr   $t9
/* 0A04 */ swc1   $f8, 0x60($sp)
/* 0A08 */ lw     $gp, 0x28($sp)
/* 0A0C */ addiu  $a0, $sp, 0x58
/* 0A10 */ addiu  $a1, $sp, 0x88
/* 0A14 */ lw     $t9, GOT_func_80007EE0($gp)
/* 0A18 */ jalr   $t9
/* 0A1C */ nop
/* 0A20 */ lw     $gp, 0x28($sp)
/* 0A24 */ addiu  $a0, $sp, 0x90
/* 0A28 */ addiu  $a1, $sp, 0x88
/* 0A2C */ lw     $t9, GOT_func_80008048($gp)
/* 0A30 */ addiu  $a2, $sp, 0x80
/* 0A34 */ or     $a3, $zero, $zero
/* 0A38 */ jalr   $t9
/* 0A3C */ sw     $zero, 0x10($sp)
/* 0A40 */ bnez   $v0, .LA6C
/* 0A44 */ lw     $gp, 0x28($sp)
/* 0A48 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0A4C */ sb     $zero, 0xE($s1)
/* 0A50 */ or     $a0, $s0, $zero
/* 0A54 */ lw     $t2, 0x0($t2)
/* 0A58 */ lw     $t3, 0x0($t2)
/* 0A5C */ lw     $t9, 0x14($t3)  # gDLL_expgfx[4]
/* 0A60 */ jalr   $t9
/* 0A64 */ nop
/* 0A68 */ lw     $gp, 0x28($sp)
.LA6C:
/* 0A6C */ lh     $v0, 0x8($s1)
.LA70:
/* 0A70 */ blezl  $v0, .LA90
/* 0A74 */ lbu    $t6, 0xE($s1)
/* 0A78 */ lw     $t4, GOT_D_8008C950($gp)
/* 0A7C */ lbu    $t4, 0x0($t4)
/* 0A80 */ subu   $t5, $v0, $t4
/* 0A84 */ b      .LB08
/* 0A88 */ sh     $t5, 0x8($s1)
/* 0A8C */ lbu    $t6, 0xE($s1)
.LA90:
/* 0A90 */ lui    $at, 0x40A0
/* 0A94 */ addiu  $t7, $zero, -0x1
/* 0A98 */ beqz   $t6, .LAE8
/* 0A9C */ nop
/* 0AA0 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0AA4 */ mtc1   $zero, $f0
/* 0AA8 */ mtc1   $at, $f6
/* 0AAC */ lw     $t8, 0x0($t8)
/* 0AB0 */ sw     $t7, 0x10($sp)
/* 0AB4 */ sw     $zero, 0x14($sp)
/* 0AB8 */ swc1   $f0, 0x4C($sp)
/* 0ABC */ swc1   $f0, 0x54($sp)
/* 0AC0 */ swc1   $f6, 0x50($sp)
/* 0AC4 */ lw     $t0, 0x0($t8)
/* 0AC8 */ or     $a0, $s0, $zero
/* 0ACC */ addiu  $a1, $zero, 0x1F7
/* 0AD0 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0AD4 */ addiu  $a2, $sp, 0x40
/* 0AD8 */ addiu  $a3, $zero, 0x12
/* 0ADC */ jalr   $t9
/* 0AE0 */ nop
/* 0AE4 */ lw     $gp, 0x28($sp)
.LAE8:
/* 0AE8 */ lw     $t9, GOT_mathRnd($gp)
/* 0AEC */ addiu  $a0, $zero, -0xA
/* 0AF0 */ addiu  $a1, $zero, 0xA
/* 0AF4 */ jalr   $t9
/* 0AF8 */ nop
/* 0AFC */ lw     $gp, 0x28($sp)
/* 0B00 */ addiu  $t1, $v0, 0x3C
/* 0B04 */ sh     $t1, 0x8($s1)
.LB08:
/* 0B08 */ lw     $ra, 0x2C($sp)
.LB0C:
/* 0B0C */ lw     $s0, 0x20($sp)
/* 0B10 */ lw     $s1, 0x24($sp)
/* 0B14 */ jr     $ra
/* 0B18 */ addiu  $sp, $sp, 0xA0

# export 4
glabel WGSH_Torch_free
/* 0B1C */ lui    $gp, 0x0
/* 0B20 */ ori    $gp, $gp, 0x0
/* 0B24 */ nop
/* 0B28 */ addiu  $sp, $sp, -0x28
/* 0B2C */ sw     $ra, 0x1C($sp)
/* 0B30 */ sw     $gp, 0x18($sp)
/* 0B34 */ sw     $a0, 0x28($sp)
/* 0B38 */ sw     $a1, 0x2C($sp)
/* 0B3C */ lw     $t6, 0x28($sp)
/* 0B40 */ lw     $v0, 0xB8($t6)
/* 0B44 */ lw     $a1, 0x4($v0)
/* 0B48 */ beqz   $a1, .LB7C
/* 0B4C */ nop
/* 0B50 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0B54 */ sw     $v0, 0x24($sp)
/* 0B58 */ or     $a0, $a1, $zero
/* 0B5C */ lw     $t7, 0x0($t7)
/* 0B60 */ lw     $t8, 0x0($t7)
/* 0B64 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0B68 */ jalr   $t9
/* 0B6C */ nop
/* 0B70 */ lw     $v0, 0x24($sp)
/* 0B74 */ lw     $gp, 0x18($sp)
/* 0B78 */ sw     $zero, 0x4($v0)
.LB7C:
/* 0B7C */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0B80 */ lw     $a0, 0x28($sp)
/* 0B84 */ lw     $t0, 0x0($t0)
/* 0B88 */ lw     $t1, 0x0($t0)
/* 0B8C */ lw     $t9, 0x18($t1)  # gDLL_modgfx[5]
/* 0B90 */ jalr   $t9
/* 0B94 */ nop
/* 0B98 */ lw     $gp, 0x18($sp)
/* 0B9C */ lw     $a0, 0x28($sp)
/* 0BA0 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0BA4 */ lw     $t2, 0x0($t2)
/* 0BA8 */ lw     $t3, 0x0($t2)
/* 0BAC */ lw     $t9, 0x18($t3)  # gDLL_expgfx[5]
/* 0BB0 */ jalr   $t9
/* 0BB4 */ nop
/* 0BB8 */ lw     $gp, 0x18($sp)
/* 0BBC */ lw     $ra, 0x1C($sp)
/* 0BC0 */ addiu  $sp, $sp, 0x28
/* 0BC4 */ jr     $ra
/* 0BC8 */ nop

# export 5
glabel WGSH_Torch_getModelFlags
/* 0BCC */ sw     $a0, 0x0($sp)
/* 0BD0 */ addiu  $v0, $zero, 0x1
/* 0BD4 */ jr     $ra
/* 0BD8 */ nop

# export 6
glabel WGSH_Torch_getStateSize
/* 0BDC */ sw     $a0, 0x0($sp)
/* 0BE0 */ sw     $a1, 0x4($sp)
/* 0BE4 */ addiu  $v0, $zero, 0x14
/* 0BE8 */ jr     $ra
/* 0BEC */ nop

dll_rodata
ro_0:
    .asciz "first %d door %d\n"
    .balign 4
ro_14:
    .word 0x3DCCCCCD  # 0.1f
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
