# DLL 480 (id 0x810F): DBSH_Torch (objects: DBSH_Torch)
# text 0xBC0, rodata 0x10, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBSH_Torch_ctor
dll_dtor   DBSH_Torch_dtor
dll_export DBSH_Torch_setup  # 0
dll_export DBSH_Torch_control  # 1
dll_export DBSH_Torch_update  # 2
dll_export DBSH_Torch_print  # 3
dll_export DBSH_Torch_free  # 4
dll_export DBSH_Torch_getModelFlags  # 5
dll_export DBSH_Torch_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import func_80023914, 0x14
got_import func_8001621C, 0x18
got_import gDLL_amsfx, 0x1C
got_import func_800456AC, 0x20
got_import D_8008C950, 0x24
got_import func_80025F40, 0x28
got_import func_80014670, 0x2C
got_import dllFree, 0x30
got_import gDLL_partfx, 0x34
got_import func_800147EC, 0x38
got_import gDLL_modgfx, 0x3C
got_import gDLL_expgfx, 0x40
got_import func_800037D8, 0x44
got_import sqrtf, 0x48
got_import func_80007EE0, 0x4C
got_import func_80008048, 0x50
got_import mathRnd, 0x54
dll_gp_relocs
    .word DBSH_Torch_setup
    .word DBSH_Torch_control
    .word DBSH_Torch_print
    .word DBSH_Torch_free
dll_data_relocs
dll_got_end

dll_text

glabel DBSH_Torch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBSH_Torch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBSH_Torch_setup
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
glabel DBSH_Torch_control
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
/* 02F4 */ lh     $v1, 0xC($s0)
/* 02F8 */ lw     $gp, 0x28($sp)
/* 02FC */ addiu  $at, $zero, 0x1
/* 0300 */ blezl  $v1, .L31C
/* 0304 */ lbu    $v0, 0xF($s0)
/* 0308 */ lw     $t7, GOT_D_8008C950($gp)
/* 030C */ lbu    $t7, 0x0($t7)
/* 0310 */ subu   $t8, $v1, $t7
/* 0314 */ sh     $t8, 0xC($s0)
/* 0318 */ lbu    $v0, 0xF($s0)
.L31C:
/* 031C */ beql   $v0, $zero, .L7F4
/* 0320 */ lw     $ra, 0x2C($sp)
/* 0324 */ bne    $v0, $at, .L7F0
/* 0328 */ lui    $at, 0xC000
/* 032C */ mtc1   $at, $f8
/* 0330 */ or     $a1, $zero, $zero
/* 0334 */ or     $a2, $zero, $zero
/* 0338 */ swc1   $f8, 0x5C($sp)
/* 033C */ lbu    $t1, 0x10($s0)
/* 0340 */ or     $a3, $zero, $zero
/* 0344 */ sb     $t1, 0x12($s0)
/* 0348 */ lw     $t9, GOT_func_80025F40($gp)
/* 034C */ lw     $a0, 0x78($sp)
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ bnez   $v0, .L374
/* 035C */ lw     $gp, 0x28($sp)
/* 0360 */ lh     $v1, 0xC($s0)
/* 0364 */ beqz   $v1, .L3DC
/* 0368 */ slti   $at, $v1, 0x15
/* 036C */ beql   $at, $zero, .L3E0
/* 0370 */ lbu    $t1, 0x10($s0)
.L374:
/* 0374 */ lbu    $t2, 0x10($s0)
/* 0378 */ addiu  $t3, $zero, 0x1
/* 037C */ addiu  $t6, $zero, 0x3E8
/* 0380 */ subu   $t4, $t3, $t2
/* 0384 */ andi   $t5, $t4, 0xFF
/* 0388 */ beqz   $t5, .L394
/* 038C */ sb     $t4, 0x10($s0)
/* 0390 */ sh     $t6, 0xA($s0)
.L394:
/* 0394 */ lh     $t0, 0xC($s0)
/* 0398 */ beql   $t0, $zero, .L3E0
/* 039C */ lbu    $t1, 0x10($s0)
/* 03A0 */ lw     $at, GOT_data($gp)
/* 03A4 */ sh     $zero, 0xC($s0)
/* 03A8 */ addiu  $t9, $zero, 0x3
/* 03AC */ sb     $t9, %lo(data_0)($at)
/* 03B0 */ lbu    $t8, 0x13($s0)
/* 03B4 */ addiu  $t7, $zero, 0x12C
/* 03B8 */ addiu  $at, $zero, 0x2
/* 03BC */ bne    $t8, $at, .L3DC
/* 03C0 */ sh     $t7, 0xA($s0)
/* 03C4 */ lw     $t9, GOT_func_80014670($gp)
/* 03C8 */ addiu  $a0, $zero, 0x472
/* 03CC */ addiu  $a1, $zero, 0x1
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $gp, 0x28($sp)
.L3DC:
/* 03DC */ lbu    $t1, 0x10($s0)
.L3E0:
/* 03E0 */ beql   $t1, $zero, .L41C
/* 03E4 */ lbu    $v1, 0x10($s0)
/* 03E8 */ lh     $v0, 0xA($s0)
/* 03EC */ beql   $v0, $zero, .L41C
/* 03F0 */ lbu    $v1, 0x10($s0)
/* 03F4 */ lw     $t3, GOT_D_8008C950($gp)
/* 03F8 */ lbu    $t3, 0x0($t3)
/* 03FC */ subu   $t2, $v0, $t3
/* 0400 */ sh     $t2, 0xA($s0)
/* 0404 */ lh     $t4, 0xA($s0)
/* 0408 */ bgtzl  $t4, .L41C
/* 040C */ lbu    $v1, 0x10($s0)
/* 0410 */ sh     $zero, 0xA($s0)
/* 0414 */ sb     $zero, 0x10($s0)
/* 0418 */ lbu    $v1, 0x10($s0)
.L41C:
/* 041C */ beql   $v1, $zero, .L480
/* 0420 */ lbu    $t7, 0x12($s0)
/* 0424 */ lh     $t5, 0x8($s0)
/* 0428 */ bgtzl  $t5, .L480
/* 042C */ lbu    $t7, 0x12($s0)
/* 0430 */ lbu    $t6, 0x11($s0)
/* 0434 */ beql   $t6, $zero, .L480
/* 0438 */ lbu    $t7, 0x12($s0)
/* 043C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0440 */ sb     $zero, 0x11($s0)
/* 0444 */ sw     $zero, 0x18($sp)
/* 0448 */ lw     $t0, 0x0($t0)
/* 044C */ sw     $zero, 0x14($sp)
/* 0450 */ sw     $zero, 0x10($sp)
/* 0454 */ lw     $t9, 0x0($t0)
/* 0458 */ lw     $a0, 0x78($sp)
/* 045C */ addiu  $a1, $zero, 0x424
/* 0460 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0464 */ addiu  $a2, $zero, 0x7F
/* 0468 */ or     $a3, $zero, $zero
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x28($sp)
/* 0478 */ lbu    $v1, 0x10($s0)
/* 047C */ lbu    $t7, 0x12($s0)
.L480:
/* 0480 */ beql   $t7, $v1, .L7F4
/* 0484 */ lw     $ra, 0x2C($sp)
/* 0488 */ beql   $v1, $zero, .L6A4
/* 048C */ lw     $a0, 0x4($s0)
/* 0490 */ lw     $t9, GOT_dllLoad($gp)
/* 0494 */ addiu  $a0, $zero, 0x1011
/* 0498 */ addiu  $a1, $zero, 0x1
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ sw     $v0, 0x64($sp)
/* 04A8 */ lbu    $t8, 0x13($s0)
/* 04AC */ addiu  $t6, $zero, -0x1
/* 04B0 */ addiu  $t0, $sp, 0x3C
/* 04B4 */ sll    $t1, $t8, 1
/* 04B8 */ addiu  $t3, $t1, 0x19D
/* 04BC */ sw     $t3, 0x40($sp)
/* 04C0 */ lbu    $t2, 0x13($s0)
/* 04C4 */ sw     $t0, 0x14($sp)
/* 04C8 */ sw     $t6, 0x10($sp)
/* 04CC */ sll    $t4, $t2, 1
/* 04D0 */ addiu  $t5, $t4, 0x19E
/* 04D4 */ sw     $t5, 0x44($sp)
/* 04D8 */ lw     $t9, 0x0($v0)
/* 04DC */ lui    $a3, 0x1
/* 04E0 */ lw     $gp, 0x28($sp)
/* 04E4 */ lw     $t9, 0x4($t9)
/* 04E8 */ ori    $a3, $a3, 0x4
/* 04EC */ lw     $a0, 0x78($sp)
/* 04F0 */ addiu  $a1, $zero, 0x1
/* 04F4 */ jalr   $t9
/* 04F8 */ addiu  $a2, $sp, 0x4C
/* 04FC */ lw     $gp, 0x28($sp)
/* 0500 */ lw     $a0, 0x64($sp)
/* 0504 */ lw     $t9, GOT_dllFree($gp)
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ lw     $gp, 0x28($sp)
/* 0514 */ or     $v1, $zero, $zero
.L518:
/* 0518 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 051C */ addiu  $t7, $zero, -0x1
/* 0520 */ sw     $t7, 0x10($sp)
/* 0524 */ lw     $t8, 0x0($t8)
/* 0528 */ sw     $zero, 0x14($sp)
/* 052C */ sw     $v1, 0x68($sp)
/* 0530 */ lw     $t1, 0x0($t8)
/* 0534 */ lw     $a0, 0x78($sp)
/* 0538 */ addiu  $a1, $zero, 0x1A3
/* 053C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0540 */ or     $a2, $zero, $zero
/* 0544 */ or     $a3, $zero, $zero
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $v1, 0x68($sp)
/* 0554 */ addiu  $at, $zero, 0xC8
/* 0558 */ lw     $gp, 0x28($sp)
/* 055C */ addiu  $v1, $v1, 0x1
/* 0560 */ bne    $v1, $at, .L518
/* 0564 */ nop
/* 0568 */ lw     $a0, 0x0($s0)
/* 056C */ addiu  $at, $zero, -0x1
/* 0570 */ beq    $a0, $at, .L5A4
/* 0574 */ nop
/* 0578 */ lw     $t9, GOT_func_800147EC($gp)
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ bnez   $v0, .L5A4
/* 0588 */ lw     $gp, 0x28($sp)
/* 058C */ lw     $t9, GOT_func_80014670($gp)
/* 0590 */ lw     $a0, 0x0($s0)
/* 0594 */ addiu  $a1, $zero, 0x1
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ lw     $gp, 0x28($sp)
.L5A4:
/* 05A4 */ lw     $t3, GOT_data($gp)
/* 05A8 */ lb     $t3, %lo(data_0)($t3)
/* 05AC */ bnez   $t3, .L5E4
/* 05B0 */ nop
/* 05B4 */ lbu    $t2, 0x13($s0)
/* 05B8 */ bnez   $t2, .L5E4
/* 05BC */ nop
/* 05C0 */ lw     $t9, GOT_func_800147EC($gp)
/* 05C4 */ lw     $a0, 0x0($s0)
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ beqz   $v0, .L5E4
/* 05D4 */ lw     $gp, 0x28($sp)
/* 05D8 */ lw     $at, GOT_data($gp)
/* 05DC */ addiu  $t4, $zero, 0x1
/* 05E0 */ sb     $t4, %lo(data_0)($at)
.L5E4:
/* 05E4 */ lw     $t5, GOT_data($gp)
/* 05E8 */ addiu  $at, $zero, 0x1
/* 05EC */ lb     $t5, %lo(data_0)($t5)
/* 05F0 */ bne    $t5, $at, .L62C
/* 05F4 */ nop
/* 05F8 */ lbu    $t6, 0x13($s0)
/* 05FC */ addiu  $at, $zero, 0x1
/* 0600 */ bne    $t6, $at, .L62C
/* 0604 */ nop
/* 0608 */ lw     $t9, GOT_func_800147EC($gp)
/* 060C */ lw     $a0, 0x0($s0)
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ beqz   $v0, .L62C
/* 061C */ lw     $gp, 0x28($sp)
/* 0620 */ lw     $at, GOT_data($gp)
/* 0624 */ addiu  $t0, $zero, 0x2
/* 0628 */ sb     $t0, %lo(data_0)($at)
.L62C:
/* 062C */ lw     $t7, GOT_data($gp)
/* 0630 */ addiu  $at, $zero, 0x2
/* 0634 */ lb     $t7, %lo(data_0)($t7)
/* 0638 */ bnel   $t7, $at, .L690
/* 063C */ addiu  $t9, $zero, 0x1
/* 0640 */ lbu    $t8, 0x13($s0)
/* 0644 */ addiu  $at, $zero, 0x2
/* 0648 */ bnel   $t8, $at, .L690
/* 064C */ addiu  $t9, $zero, 0x1
/* 0650 */ lw     $t9, GOT_func_800147EC($gp)
/* 0654 */ lw     $a0, 0x0($s0)
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ beqz   $v0, .L68C
/* 0664 */ lw     $gp, 0x28($sp)
/* 0668 */ lw     $t9, GOT_func_80014670($gp)
/* 066C */ addiu  $a0, $zero, 0x472
/* 0670 */ addiu  $a1, $zero, 0x1
/* 0674 */ jalr   $t9
/* 0678 */ nop
/* 067C */ lw     $gp, 0x28($sp)
/* 0680 */ addiu  $t1, $zero, 0x3
/* 0684 */ lw     $at, GOT_data($gp)
/* 0688 */ sb     $t1, %lo(data_0)($at)
.L68C:
/* 068C */ addiu  $t9, $zero, 0x1
.L690:
/* 0690 */ addiu  $t3, $zero, 0x1
/* 0694 */ sb     $t9, 0x11($s0)
/* 0698 */ b      .L7F0
/* 069C */ sh     $t3, 0x8($s0)
/* 06A0 */ lw     $a0, 0x4($s0)
.L6A4:
/* 06A4 */ beqz   $a0, .L6CC
/* 06A8 */ nop
/* 06AC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 06B0 */ lw     $t2, 0x0($t2)
/* 06B4 */ lw     $t4, 0x0($t2)
/* 06B8 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ lw     $gp, 0x28($sp)
/* 06C8 */ sw     $zero, 0x4($s0)
.L6CC:
/* 06CC */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 06D0 */ lw     $a0, 0x78($sp)
/* 06D4 */ lw     $t5, 0x0($t5)
/* 06D8 */ lw     $t6, 0x0($t5)
/* 06DC */ lw     $t9, 0x18($t6)  # gDLL_modgfx[5]
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ lw     $gp, 0x28($sp)
/* 06EC */ lw     $a0, 0x78($sp)
/* 06F0 */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 06F4 */ lw     $t0, 0x0($t0)
/* 06F8 */ lw     $t7, 0x0($t0)
/* 06FC */ lw     $t9, 0x14($t7)  # gDLL_expgfx[4]
/* 0700 */ jalr   $t9
/* 0704 */ nop
/* 0708 */ lw     $a0, 0x0($s0)
/* 070C */ addiu  $at, $zero, -0x1
/* 0710 */ lw     $gp, 0x28($sp)
/* 0714 */ beq    $a0, $at, .L748
/* 0718 */ nop
/* 071C */ lw     $t9, GOT_func_800147EC($gp)
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ beqz   $v0, .L748
/* 072C */ lw     $gp, 0x28($sp)
/* 0730 */ lw     $t9, GOT_func_80014670($gp)
/* 0734 */ lw     $a0, 0x0($s0)
/* 0738 */ or     $a1, $zero, $zero
/* 073C */ jalr   $t9
/* 0740 */ nop
/* 0744 */ lw     $gp, 0x28($sp)
.L748:
/* 0748 */ lw     $v0, GOT_data($gp)
/* 074C */ addiu  $at, $zero, 0x1
/* 0750 */ lb     $v0, %lo(data_0)($v0)
/* 0754 */ bnel   $v0, $at, .L778
/* 0758 */ addiu  $at, $zero, 0x2
/* 075C */ lbu    $t8, 0x13($s0)
/* 0760 */ bnel   $t8, $zero, .L778
/* 0764 */ addiu  $at, $zero, 0x2
/* 0768 */ lw     $at, GOT_data($gp)
/* 076C */ or     $v0, $zero, $zero
/* 0770 */ sb     $zero, %lo(data_0)($at)
/* 0774 */ addiu  $at, $zero, 0x2
.L778:
/* 0778 */ bnel   $v0, $at, .L7A0
/* 077C */ addiu  $at, $zero, 0x3
/* 0780 */ lbu    $t1, 0x13($s0)
/* 0784 */ addiu  $at, $zero, 0x1
/* 0788 */ bnel   $t1, $at, .L7A0
/* 078C */ addiu  $at, $zero, 0x3
/* 0790 */ lw     $at, GOT_data($gp)
/* 0794 */ or     $v0, $zero, $zero
/* 0798 */ sb     $zero, %lo(data_0)($at)
/* 079C */ addiu  $at, $zero, 0x3
.L7A0:
/* 07A0 */ bnel   $v0, $at, .L7F4
/* 07A4 */ lw     $ra, 0x2C($sp)
/* 07A8 */ lbu    $t3, 0x13($s0)
/* 07AC */ addiu  $at, $zero, 0x2
/* 07B0 */ bnel   $t3, $at, .L7F4
/* 07B4 */ lw     $ra, 0x2C($sp)
/* 07B8 */ lw     $t9, GOT_func_800147EC($gp)
/* 07BC */ addiu  $a0, $zero, 0x474
/* 07C0 */ jalr   $t9
/* 07C4 */ nop
/* 07C8 */ bnez   $v0, .L7F0
/* 07CC */ lw     $gp, 0x28($sp)
/* 07D0 */ lw     $t9, GOT_func_80014670($gp)
/* 07D4 */ addiu  $a0, $zero, 0x472
/* 07D8 */ or     $a1, $zero, $zero
/* 07DC */ jalr   $t9
/* 07E0 */ nop
/* 07E4 */ lw     $gp, 0x28($sp)
/* 07E8 */ lw     $at, GOT_data($gp)
/* 07EC */ sb     $zero, %lo(data_0)($at)
.L7F0:
/* 07F0 */ lw     $ra, 0x2C($sp)
.L7F4:
/* 07F4 */ lw     $s0, 0x24($sp)
/* 07F8 */ addiu  $sp, $sp, 0x78
/* 07FC */ jr     $ra
/* 0800 */ nop

# export 2
glabel DBSH_Torch_update
/* 0804 */ sw     $a0, 0x0($sp)
/* 0808 */ jr     $ra
/* 080C */ nop

# export 3
glabel DBSH_Torch_print
/* 0810 */ lui    $gp, 0x0
/* 0814 */ ori    $gp, $gp, 0x0
/* 0818 */ nop
/* 081C */ addiu  $sp, $sp, -0xA0
/* 0820 */ sw     $s0, 0x20($sp)
/* 0824 */ or     $s0, $a0, $zero
/* 0828 */ sw     $ra, 0x2C($sp)
/* 082C */ sw     $gp, 0x28($sp)
/* 0830 */ sw     $s1, 0x24($sp)
/* 0834 */ sw     $a1, 0xA4($sp)
/* 0838 */ sw     $a2, 0xA8($sp)
/* 083C */ sw     $a3, 0xAC($sp)
/* 0840 */ lb     $t8, 0xB7($sp)
/* 0844 */ lw     $s1, 0xB8($s0)
/* 0848 */ bnel   $t8, $zero, .L860
/* 084C */ lbu    $t0, 0x10($s1)
/* 0850 */ sh     $zero, 0x8($s1)
/* 0854 */ b      .LAD8
/* 0858 */ sb     $zero, 0xE($s1)
/* 085C */ lbu    $t0, 0x10($s1)
.L860:
/* 0860 */ addiu  $t1, $zero, 0x1
/* 0864 */ beql   $t0, $zero, .LADC
/* 0868 */ lw     $ra, 0x2C($sp)
/* 086C */ sb     $t1, 0xE($s1)
/* 0870 */ lw     $t9, GOT_func_800037D8($gp)
/* 0874 */ jalr   $t9
/* 0878 */ nop
/* 087C */ lwc1   $f18, 0xC($v0)
/* 0880 */ lwc1   $f8, 0xC($s0)
/* 0884 */ lw     $gp, 0x28($sp)
/* 0888 */ sub.s  $f4, $f18, $f8
/* 088C */ lw     $t9, GOT_sqrtf($gp)
/* 0890 */ swc1   $f4, 0x70($sp)
/* 0894 */ lwc1   $f6, 0x10($s0)
/* 0898 */ lwc1   $f10, 0x10($v0)
/* 089C */ sub.s  $f16, $f10, $f6
/* 08A0 */ lwc1   $f10, 0x70($sp)
/* 08A4 */ swc1   $f16, 0x74($sp)
/* 08A8 */ lwc1   $f8, 0x14($s0)
/* 08AC */ lwc1   $f18, 0x14($v0)
/* 08B0 */ mul.s  $f6, $f10, $f10
/* 08B4 */ lwc1   $f16, 0x74($sp)
/* 08B8 */ sub.s  $f4, $f18, $f8
/* 08BC */ sw     $v0, 0x98($sp)
/* 08C0 */ mul.s  $f18, $f16, $f16
/* 08C4 */ swc1   $f4, 0x78($sp)
/* 08C8 */ lwc1   $f4, 0x78($sp)
/* 08CC */ mul.s  $f10, $f4, $f4
/* 08D0 */ add.s  $f8, $f6, $f18
/* 08D4 */ jalr   $t9
/* 08D8 */ add.s  $f12, $f10, $f8
/* 08DC */ lui    $at, 0x4248
/* 08E0 */ mtc1   $at, $f16
/* 08E4 */ lw     $gp, 0x28($sp)
/* 08E8 */ lw     $v1, 0x98($sp)
/* 08EC */ c.lt.s $f16, $f0
/* 08F0 */ mov.s  $f2, $f0
/* 08F4 */ lui    $at, 0x4200
/* 08F8 */ bc1fl  .LA40
/* 08FC */ lh     $v0, 0x8($s1)
/* 0900 */ mtc1   $at, $f0
/* 0904 */ lui    $at, 0xC1A0
/* 0908 */ mtc1   $at, $f12
/* 090C */ lui    $at, 0x3F80
/* 0910 */ mtc1   $at, $f6
/* 0914 */ lwc1   $f18, 0x70($sp)
/* 0918 */ lwc1   $f10, 0x74($sp)
/* 091C */ div.s  $f2, $f6, $f2
/* 0920 */ lwc1   $f16, 0x78($sp)
/* 0924 */ lw     $t9, GOT_func_80007EE0($gp)
/* 0928 */ addiu  $a0, $sp, 0x64
/* 092C */ addiu  $a1, $sp, 0x90
/* 0930 */ mul.s  $f4, $f18, $f2
/* 0934 */ nop
/* 0938 */ mul.s  $f8, $f10, $f2
/* 093C */ nop
/* 0940 */ mul.s  $f6, $f16, $f2
/* 0944 */ swc1   $f4, 0x70($sp)
/* 0948 */ swc1   $f4, 0x30($sp)
/* 094C */ mul.s  $f18, $f4, $f0
/* 0950 */ swc1   $f8, 0x74($sp)
/* 0954 */ mul.s  $f10, $f8, $f0
/* 0958 */ swc1   $f6, 0x78($sp)
/* 095C */ mul.s  $f16, $f6, $f0
/* 0960 */ swc1   $f18, 0x64($sp)
/* 0964 */ swc1   $f10, 0x68($sp)
/* 0968 */ swc1   $f16, 0x6C($sp)
/* 096C */ lwc1   $f4, 0xC($s0)
/* 0970 */ add.s  $f4, $f4, $f18
/* 0974 */ swc1   $f4, 0x64($sp)
/* 0978 */ lwc1   $f18, 0x10($s0)
/* 097C */ add.s  $f4, $f18, $f10
/* 0980 */ swc1   $f4, 0x68($sp)
/* 0984 */ lwc1   $f18, 0x14($s0)
/* 0988 */ lwc1   $f4, 0x30($sp)
/* 098C */ add.s  $f10, $f18, $f16
/* 0990 */ mul.s  $f18, $f4, $f12
/* 0994 */ nop
/* 0998 */ mul.s  $f16, $f8, $f12
/* 099C */ swc1   $f10, 0x6C($sp)
/* 09A0 */ mul.s  $f10, $f6, $f12
/* 09A4 */ swc1   $f18, 0x58($sp)
/* 09A8 */ swc1   $f16, 0x5C($sp)
/* 09AC */ swc1   $f10, 0x60($sp)
/* 09B0 */ lwc1   $f4, 0xC($v1)
/* 09B4 */ add.s  $f8, $f4, $f18
/* 09B8 */ swc1   $f8, 0x58($sp)
/* 09BC */ lwc1   $f6, 0x10($v1)
/* 09C0 */ add.s  $f4, $f6, $f16
/* 09C4 */ swc1   $f4, 0x5C($sp)
/* 09C8 */ lwc1   $f18, 0x14($v1)
/* 09CC */ add.s  $f8, $f18, $f10
/* 09D0 */ jalr   $t9
/* 09D4 */ swc1   $f8, 0x60($sp)
/* 09D8 */ lw     $gp, 0x28($sp)
/* 09DC */ addiu  $a0, $sp, 0x58
/* 09E0 */ addiu  $a1, $sp, 0x88
/* 09E4 */ lw     $t9, GOT_func_80007EE0($gp)
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $gp, 0x28($sp)
/* 09F4 */ addiu  $a0, $sp, 0x90
/* 09F8 */ addiu  $a1, $sp, 0x88
/* 09FC */ lw     $t9, GOT_func_80008048($gp)
/* 0A00 */ addiu  $a2, $sp, 0x80
/* 0A04 */ or     $a3, $zero, $zero
/* 0A08 */ jalr   $t9
/* 0A0C */ sw     $zero, 0x10($sp)
/* 0A10 */ bnez   $v0, .LA3C
/* 0A14 */ lw     $gp, 0x28($sp)
/* 0A18 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0A1C */ sb     $zero, 0xE($s1)
/* 0A20 */ or     $a0, $s0, $zero
/* 0A24 */ lw     $t2, 0x0($t2)
/* 0A28 */ lw     $t3, 0x0($t2)
/* 0A2C */ lw     $t9, 0x14($t3)  # gDLL_expgfx[4]
/* 0A30 */ jalr   $t9
/* 0A34 */ nop
/* 0A38 */ lw     $gp, 0x28($sp)
.LA3C:
/* 0A3C */ lh     $v0, 0x8($s1)
.LA40:
/* 0A40 */ blezl  $v0, .LA60
/* 0A44 */ lbu    $t6, 0xE($s1)
/* 0A48 */ lw     $t4, GOT_D_8008C950($gp)
/* 0A4C */ lbu    $t4, 0x0($t4)
/* 0A50 */ subu   $t5, $v0, $t4
/* 0A54 */ b      .LAD8
/* 0A58 */ sh     $t5, 0x8($s1)
/* 0A5C */ lbu    $t6, 0xE($s1)
.LA60:
/* 0A60 */ lui    $at, 0x40A0
/* 0A64 */ addiu  $t7, $zero, -0x1
/* 0A68 */ beqz   $t6, .LAB8
/* 0A6C */ nop
/* 0A70 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0A74 */ mtc1   $zero, $f0
/* 0A78 */ mtc1   $at, $f6
/* 0A7C */ lw     $t8, 0x0($t8)
/* 0A80 */ sw     $t7, 0x10($sp)
/* 0A84 */ sw     $zero, 0x14($sp)
/* 0A88 */ swc1   $f0, 0x4C($sp)
/* 0A8C */ swc1   $f0, 0x54($sp)
/* 0A90 */ swc1   $f6, 0x50($sp)
/* 0A94 */ lw     $t0, 0x0($t8)
/* 0A98 */ or     $a0, $s0, $zero
/* 0A9C */ addiu  $a1, $zero, 0x1F7
/* 0AA0 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0AA4 */ addiu  $a2, $sp, 0x40
/* 0AA8 */ addiu  $a3, $zero, 0x12
/* 0AAC */ jalr   $t9
/* 0AB0 */ nop
/* 0AB4 */ lw     $gp, 0x28($sp)
.LAB8:
/* 0AB8 */ lw     $t9, GOT_mathRnd($gp)
/* 0ABC */ addiu  $a0, $zero, -0xA
/* 0AC0 */ addiu  $a1, $zero, 0xA
/* 0AC4 */ jalr   $t9
/* 0AC8 */ nop
/* 0ACC */ lw     $gp, 0x28($sp)
/* 0AD0 */ addiu  $t1, $v0, 0x3C
/* 0AD4 */ sh     $t1, 0x8($s1)
.LAD8:
/* 0AD8 */ lw     $ra, 0x2C($sp)
.LADC:
/* 0ADC */ lw     $s0, 0x20($sp)
/* 0AE0 */ lw     $s1, 0x24($sp)
/* 0AE4 */ jr     $ra
/* 0AE8 */ addiu  $sp, $sp, 0xA0

# export 4
glabel DBSH_Torch_free
/* 0AEC */ lui    $gp, 0x0
/* 0AF0 */ ori    $gp, $gp, 0x0
/* 0AF4 */ nop
/* 0AF8 */ addiu  $sp, $sp, -0x28
/* 0AFC */ sw     $ra, 0x1C($sp)
/* 0B00 */ sw     $gp, 0x18($sp)
/* 0B04 */ sw     $a0, 0x28($sp)
/* 0B08 */ sw     $a1, 0x2C($sp)
/* 0B0C */ lw     $t6, 0x28($sp)
/* 0B10 */ lw     $v0, 0xB8($t6)
/* 0B14 */ lw     $a1, 0x4($v0)
/* 0B18 */ beqz   $a1, .LB4C
/* 0B1C */ nop
/* 0B20 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0B24 */ sw     $v0, 0x24($sp)
/* 0B28 */ or     $a0, $a1, $zero
/* 0B2C */ lw     $t7, 0x0($t7)
/* 0B30 */ lw     $t8, 0x0($t7)
/* 0B34 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0B38 */ jalr   $t9
/* 0B3C */ nop
/* 0B40 */ lw     $v0, 0x24($sp)
/* 0B44 */ lw     $gp, 0x18($sp)
/* 0B48 */ sw     $zero, 0x4($v0)
.LB4C:
/* 0B4C */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0B50 */ lw     $a0, 0x28($sp)
/* 0B54 */ lw     $t0, 0x0($t0)
/* 0B58 */ lw     $t1, 0x0($t0)
/* 0B5C */ lw     $t9, 0x18($t1)  # gDLL_modgfx[5]
/* 0B60 */ jalr   $t9
/* 0B64 */ nop
/* 0B68 */ lw     $gp, 0x18($sp)
/* 0B6C */ lw     $a0, 0x28($sp)
/* 0B70 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0B74 */ lw     $t2, 0x0($t2)
/* 0B78 */ lw     $t3, 0x0($t2)
/* 0B7C */ lw     $t9, 0x18($t3)  # gDLL_expgfx[5]
/* 0B80 */ jalr   $t9
/* 0B84 */ nop
/* 0B88 */ lw     $gp, 0x18($sp)
/* 0B8C */ lw     $ra, 0x1C($sp)
/* 0B90 */ addiu  $sp, $sp, 0x28
/* 0B94 */ jr     $ra
/* 0B98 */ nop

# export 5
glabel DBSH_Torch_getModelFlags
/* 0B9C */ sw     $a0, 0x0($sp)
/* 0BA0 */ addiu  $v0, $zero, 0x1
/* 0BA4 */ jr     $ra
/* 0BA8 */ nop

# export 6
glabel DBSH_Torch_getStateSize
/* 0BAC */ sw     $a0, 0x0($sp)
/* 0BB0 */ sw     $a1, 0x4($sp)
/* 0BB4 */ addiu  $v0, $zero, 0x14
/* 0BB8 */ jr     $ra
/* 0BBC */ nop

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
