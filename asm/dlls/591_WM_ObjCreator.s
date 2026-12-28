# DLL 591 (id 0x817E): WM_ObjCreator (objects: WM_ObjCreator)
# text 0xDF0, rodata 0x30, data 0x0, bss 0x10
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WM_ObjCreator_ctor
dll_dtor   WM_ObjCreator_dtor
dll_export WM_ObjCreator_setup  # 0
dll_export WM_ObjCreator_control  # 1
dll_export WM_ObjCreator_update  # 2
dll_export WM_ObjCreator_print  # 3
dll_export WM_ObjCreator_free  # 4
dll_export WM_ObjCreator_getModelFlags  # 5
dll_export WM_ObjCreator_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_800311E4, 0x14
got_import func_800233F4, 0x18
got_import func_800213EC, 0x1C
got_import D_8008C950, 0x20
got_import func_800155C4, 0x24
got_import func_80014670, 0x28
got_import D_8008C9C4, 0x2C
got_import func_80035000, 0x30
dll_gp_relocs
    .word WM_ObjCreator_control
    .word WM_ObjCreator_print
dll_data_relocs
dll_got_end

dll_text

glabel WM_ObjCreator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WM_ObjCreator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WM_ObjCreator_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x1E($a1)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ sll    $t7, $t6, 8
/* 0028 */ sh     $t7, 0x0($a0)
/* 002C */ lh     $t8, 0x18($a1)
/* 0030 */ sh     $t8, 0x0($v0)
/* 0034 */ lh     $t9, 0x1C($a1)
/* 0038 */ sh     $t9, 0x2($v0)
/* 003C */ lh     $t0, 0x2($v0)
/* 0040 */ sh     $t0, 0x4($v0)
/* 0044 */ lb     $t1, 0x1F($a1)
/* 0048 */ sh     $t1, 0x6($v0)
/* 004C */ jr     $ra
/* 0050 */ nop

# export 1
glabel WM_ObjCreator_control
/* 0054 */ lui    $gp, 0x0
/* 0058 */ ori    $gp, $gp, 0x0
/* 005C */ nop
/* 0060 */ addiu  $sp, $sp, -0x88
/* 0064 */ sw     $s1, 0x20($sp)
/* 0068 */ or     $s1, $a0, $zero
/* 006C */ sw     $ra, 0x2C($sp)
/* 0070 */ sw     $gp, 0x28($sp)
/* 0074 */ sw     $s2, 0x24($sp)
/* 0078 */ sw     $s0, 0x1C($sp)
/* 007C */ lw     $t6, 0x4C($s1)
/* 0080 */ sw     $t6, 0x84($sp)
/* 0084 */ lhu    $t8, 0x1A($t6)
/* 0088 */ lw     $s2, 0xB8($s1)
/* 008C */ sltiu  $at, $t8, 0x9
/* 0090 */ beql   $at, $zero, .LD3C
/* 0094 */ lw     $ra, 0x2C($sp)
/* 0098 */ lw     $at, GOT_ro($gp)
/* 009C */ sll    $t8, $t8, 2
/* 00A0 */ addu   $at, $at, $t8
/* 00A4 */ lw     $t8, %lo(jtbl_0)($at)
/* 00A8 */ addu   $t8, $t8, $gp
/* 00AC */ jr     $t8
/* 00B0 */ nop
.LB4:
/* 00B4 */ lw     $t9, 0xE0($s1)
/* 00B8 */ or     $s0, $zero, $zero
/* 00BC */ bnez   $t9, .L14C
/* 00C0 */ nop
/* 00C4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00C8 */ addiu  $s0, $zero, 0x1
/* 00CC */ addiu  $a0, $zero, 0x78
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ beqz   $v0, .LE4
/* 00DC */ lw     $gp, 0x28($sp)
/* 00E0 */ or     $s0, $zero, $zero
.LE4:
/* 00E4 */ lw     $t9, GOT_func_800311E4($gp)
/* 00E8 */ addiu  $a0, $zero, 0x4
/* 00EC */ addiu  $a1, $sp, 0x60
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $t1, 0x60($sp)
/* 00FC */ lw     $gp, 0x28($sp)
/* 0100 */ sw     $zero, 0x64($sp)
/* 0104 */ blez   $t1, .L14C
/* 0108 */ nop
/* 010C */ beqz   $s0, .L14C
/* 0110 */ sll    $t2, $t1, 2
/* 0114 */ addu   $a0, $t2, $v0
/* 0118 */ or     $v1, $v0, $zero
/* 011C */ addiu  $a1, $zero, 0x139
/* 0120 */ lw     $t3, 0x0($v1)
.L124:
/* 0124 */ addiu  $v1, $v1, 0x4
/* 0128 */ sltu   $at, $v1, $a0
/* 012C */ lh     $t4, 0x46($t3)
/* 0130 */ bne    $a1, $t4, .L13C
/* 0134 */ nop
/* 0138 */ or     $s0, $zero, $zero
.L13C:
/* 013C */ beqz   $at, .L14C
/* 0140 */ nop
/* 0144 */ bnel   $s0, $zero, .L124
/* 0148 */ lw     $t3, 0x0($v1)
.L14C:
/* 014C */ beql   $s0, $zero, .LD3C
/* 0150 */ lw     $ra, 0x2C($sp)
/* 0154 */ lw     $t9, GOT_func_800233F4($gp)
/* 0158 */ addiu  $a0, $zero, 0x24
/* 015C */ addiu  $a1, $zero, 0x139
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $t0, 0x84($sp)
/* 016C */ lw     $gp, 0x28($sp)
/* 0170 */ addiu  $t9, $zero, -0x1
/* 0174 */ lwc1   $f4, 0x8($t0)
/* 0178 */ addiu  $t1, $zero, 0x2
/* 017C */ or     $a0, $v0, $zero
/* 0180 */ swc1   $f4, 0x8($v0)
/* 0184 */ lwc1   $f6, 0xC($t0)
/* 0188 */ addiu  $a1, $zero, 0x5
/* 018C */ addiu  $a3, $zero, -0x1
/* 0190 */ swc1   $f6, 0xC($v0)
/* 0194 */ lwc1   $f8, 0x10($t0)
/* 0198 */ swc1   $f8, 0x10($v0)
/* 019C */ lbu    $t5, 0x4($t0)
/* 01A0 */ sb     $t5, 0x4($v0)
/* 01A4 */ lbu    $t6, 0x5($t0)
/* 01A8 */ sb     $t6, 0x5($v0)
/* 01AC */ lbu    $t7, 0x6($t0)
/* 01B0 */ sb     $t7, 0x6($v0)
/* 01B4 */ lbu    $t8, 0x7($t0)
/* 01B8 */ sh     $t9, 0x1E($v0)
/* 01BC */ sh     $t1, 0x1A($v0)
/* 01C0 */ sb     $t8, 0x7($v0)
/* 01C4 */ lb     $t2, 0x1E($t0)
/* 01C8 */ sb     $t2, 0x18($v0)
/* 01CC */ lw     $t9, GOT_func_800213EC($gp)
/* 01D0 */ lw     $t3, 0x30($s1)
/* 01D4 */ lb     $a2, 0xAC($s1)
/* 01D8 */ jalr   $t9
/* 01DC */ sw     $t3, 0x10($sp)
/* 01E0 */ beqz   $v0, .L1F0
/* 01E4 */ lw     $gp, 0x28($sp)
/* 01E8 */ addiu  $t4, $zero, 0x8
/* 01EC */ sw     $t4, 0xDC($v0)
.L1F0:
/* 01F0 */ addiu  $t5, $zero, 0x1
/* 01F4 */ b      .LD38
/* 01F8 */ sw     $t5, 0xE0($s1)
.L1FC:
/* 01FC */ lw     $t9, GOT_func_800147EC($gp)
/* 0200 */ lh     $a0, 0x0($s2)
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ bnez   $v0, .L224
/* 0210 */ lw     $gp, 0x28($sp)
/* 0214 */ lh     $t6, 0x0($s2)
/* 0218 */ addiu  $at, $zero, -0x1
/* 021C */ bnel   $t6, $at, .LD3C
/* 0220 */ lw     $ra, 0x2C($sp)
.L224:
/* 0224 */ lw     $t8, GOT_D_8008C950($gp)
/* 0228 */ lh     $t7, 0x4($s2)
/* 022C */ lbu    $t8, 0x0($t8)
/* 0230 */ subu   $t9, $t7, $t8
/* 0234 */ sh     $t9, 0x4($s2)
/* 0238 */ lh     $t1, 0x4($s2)
/* 023C */ bgtzl  $t1, .LD3C
/* 0240 */ lw     $ra, 0x2C($sp)
/* 0244 */ lw     $t9, GOT_func_800233F4($gp)
/* 0248 */ addiu  $a0, $zero, 0x28
/* 024C */ addiu  $a1, $zero, 0x263
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ addiu  $t2, $zero, 0x20
/* 0260 */ addiu  $t3, $zero, 0x2
/* 0264 */ addiu  $t4, $zero, 0xFF
/* 0268 */ sb     $t2, 0x4($v0)
/* 026C */ sb     $t3, 0x5($v0)
/* 0270 */ sb     $t4, 0x7($v0)
/* 0274 */ lwc1   $f10, 0xC($s1)
/* 0278 */ addiu  $t5, $zero, 0x50
/* 027C */ addiu  $t6, $zero, 0x10F
/* 0280 */ swc1   $f10, 0x8($v0)
/* 0284 */ lwc1   $f16, 0x10($s1)
/* 0288 */ addiu  $t7, $zero, -0x1
/* 028C */ or     $s0, $v0, $zero
/* 0290 */ swc1   $f16, 0xC($v0)
/* 0294 */ lwc1   $f18, 0x14($s1)
/* 0298 */ sh     $t5, 0x20($v0)
/* 029C */ sh     $t6, 0x1E($v0)
/* 02A0 */ sh     $t7, 0x22($v0)
/* 02A4 */ swc1   $f18, 0x10($v0)
/* 02A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 02AC */ addiu  $a0, $zero, -0x1F4
/* 02B0 */ addiu  $a1, $zero, 0x1F4
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x28($sp)
/* 02C0 */ addiu  $t8, $v0, 0x5DC
/* 02C4 */ sh     $t8, 0x18($s0)
/* 02C8 */ sh     $zero, 0x1A($s0)
/* 02CC */ lw     $t9, GOT_func_800155C4($gp)
/* 02D0 */ addiu  $a0, $zero, -0x1F4
/* 02D4 */ addiu  $a1, $zero, 0x1F4
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ addiu  $t9, $v0, 0x5DC
/* 02E8 */ sh     $t9, 0x1C($s0)
/* 02EC */ lw     $t9, GOT_func_800213EC($gp)
/* 02F0 */ lw     $t1, 0x30($s1)
/* 02F4 */ lb     $a2, 0xAC($s1)
/* 02F8 */ or     $a0, $s0, $zero
/* 02FC */ addiu  $a1, $zero, 0x5
/* 0300 */ addiu  $a3, $zero, -0x1
/* 0304 */ jalr   $t9
/* 0308 */ sw     $t1, 0x10($sp)
/* 030C */ lw     $gp, 0x28($sp)
/* 0310 */ beqz   $v0, .L348
/* 0314 */ or     $s0, $v0, $zero
/* 0318 */ lw     $t9, GOT_func_800155C4($gp)
/* 031C */ or     $a0, $zero, $zero
/* 0320 */ addiu  $a1, $zero, 0xA
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ mtc1   $v0, $f4
/* 0330 */ lui    $at, 0x4120
/* 0334 */ mtc1   $at, $f8
/* 0338 */ cvt.s.w $f6, $f4
/* 033C */ lw     $gp, 0x28($sp)
/* 0340 */ add.s  $f10, $f6, $f8
/* 0344 */ swc1   $f10, 0x24($s0)
.L348:
/* 0348 */ lw     $t9, GOT_func_800155C4($gp)
/* 034C */ or     $a0, $zero, $zero
/* 0350 */ lh     $a1, 0x6($s2)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lh     $t2, 0x2($s2)
/* 0360 */ lw     $gp, 0x28($sp)
/* 0364 */ addu   $t3, $v0, $t2
/* 0368 */ b      .LD38
/* 036C */ sh     $t3, 0x4($s2)
.L370:
/* 0370 */ lw     $t9, GOT_func_800147EC($gp)
/* 0374 */ lh     $a0, 0x0($s2)
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ bnez   $v0, .L398
/* 0384 */ lw     $gp, 0x28($sp)
/* 0388 */ lh     $t4, 0x0($s2)
/* 038C */ addiu  $at, $zero, -0x1
/* 0390 */ bnel   $t4, $at, .LD3C
/* 0394 */ lw     $ra, 0x2C($sp)
.L398:
/* 0398 */ lw     $t6, GOT_D_8008C950($gp)
/* 039C */ lh     $t5, 0x4($s2)
/* 03A0 */ lbu    $t6, 0x0($t6)
/* 03A4 */ subu   $t7, $t5, $t6
/* 03A8 */ sh     $t7, 0x4($s2)
/* 03AC */ lh     $t8, 0x4($s2)
/* 03B0 */ bgtzl  $t8, .LD3C
/* 03B4 */ lw     $ra, 0x2C($sp)
/* 03B8 */ lw     $t9, GOT_func_800233F4($gp)
/* 03BC */ addiu  $a0, $zero, 0x24
/* 03C0 */ addiu  $a1, $zero, 0x275
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x28($sp)
/* 03D0 */ or     $s0, $v0, $zero
/* 03D4 */ addiu  $a0, $zero, -0x7F
/* 03D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 03DC */ addiu  $a1, $zero, 0x7E
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x28($sp)
/* 03EC */ sb     $v0, 0x18($s0)
/* 03F0 */ addiu  $a0, $zero, -0x64
/* 03F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 03F8 */ addiu  $a1, $zero, 0x64
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ mtc1   $v0, $f16
/* 0408 */ lwc1   $f4, 0xC($s1)
/* 040C */ lw     $gp, 0x28($sp)
/* 0410 */ cvt.s.w $f18, $f16
/* 0414 */ addiu  $a0, $zero, -0x64
/* 0418 */ addiu  $a1, $zero, 0x64
/* 041C */ add.s  $f6, $f18, $f4
/* 0420 */ swc1   $f6, 0x8($s0)
/* 0424 */ lwc1   $f8, 0x10($s1)
/* 0428 */ swc1   $f8, 0xC($s0)
/* 042C */ lw     $t9, GOT_func_800155C4($gp)
/* 0430 */ jalr   $t9
/* 0434 */ nop
/* 0438 */ mtc1   $v0, $f10
/* 043C */ lwc1   $f18, 0x14($s1)
/* 0440 */ lw     $gp, 0x28($sp)
/* 0444 */ cvt.s.w $f16, $f10
/* 0448 */ addiu  $t9, $zero, 0x31
/* 044C */ addiu  $t1, $zero, 0xC8
/* 0450 */ sh     $t9, 0x1A($s0)
/* 0454 */ sh     $t1, 0x1C($s0)
/* 0458 */ or     $a0, $s0, $zero
/* 045C */ add.s  $f4, $f16, $f18
/* 0460 */ addiu  $a1, $zero, 0x5
/* 0464 */ addiu  $a3, $zero, -0x1
/* 0468 */ swc1   $f4, 0x10($s0)
/* 046C */ lw     $t9, GOT_func_800213EC($gp)
/* 0470 */ lw     $t2, 0x30($s1)
/* 0474 */ lb     $a2, 0xAC($s1)
/* 0478 */ jalr   $t9
/* 047C */ sw     $t2, 0x10($sp)
/* 0480 */ beqz   $v0, .L49C
/* 0484 */ lw     $gp, 0x28($sp)
/* 0488 */ lw     $t3, GOT_bss($gp)
/* 048C */ lw     $at, GOT_bss($gp)
/* 0490 */ lw     $t3, %lo(bss_0)($t3)
/* 0494 */ addiu  $t4, $t3, 0x1
/* 0498 */ sw     $t4, %lo(bss_0)($at)
.L49C:
/* 049C */ lw     $t9, GOT_func_800155C4($gp)
/* 04A0 */ or     $a0, $zero, $zero
/* 04A4 */ lh     $a1, 0x6($s2)
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ lh     $t5, 0x2($s2)
/* 04B4 */ lw     $gp, 0x28($sp)
/* 04B8 */ addu   $t6, $v0, $t5
/* 04BC */ b      .LD38
/* 04C0 */ sh     $t6, 0x4($s2)
.L4C4:
/* 04C4 */ lw     $t9, GOT_func_800147EC($gp)
/* 04C8 */ lh     $a0, 0x0($s2)
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ bnez   $v0, .L4EC
/* 04D8 */ lw     $gp, 0x28($sp)
/* 04DC */ lh     $t7, 0x0($s2)
/* 04E0 */ addiu  $at, $zero, -0x1
/* 04E4 */ bnel   $t7, $at, .LD3C
/* 04E8 */ lw     $ra, 0x2C($sp)
.L4EC:
/* 04EC */ lw     $t9, GOT_D_8008C950($gp)
/* 04F0 */ lh     $t8, 0x4($s2)
/* 04F4 */ lbu    $t9, 0x0($t9)
/* 04F8 */ subu   $t1, $t8, $t9
/* 04FC */ sh     $t1, 0x4($s2)
/* 0500 */ lh     $t2, 0x4($s2)
/* 0504 */ bgtzl  $t2, .LD3C
/* 0508 */ lw     $ra, 0x2C($sp)
/* 050C */ lw     $t9, GOT_func_800233F4($gp)
/* 0510 */ addiu  $a0, $zero, 0x38
/* 0514 */ addiu  $a1, $zero, 0x4AC
/* 0518 */ jalr   $t9
/* 051C */ nop
/* 0520 */ lw     $gp, 0x28($sp)
/* 0524 */ or     $s0, $v0, $zero
/* 0528 */ lh     $a0, 0x0($s2)
/* 052C */ lw     $t9, GOT_func_80014670($gp)
/* 0530 */ or     $a1, $zero, $zero
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ lw     $gp, 0x28($sp)
/* 0540 */ addiu  $a0, $zero, -0x7F
/* 0544 */ addiu  $a1, $zero, 0x7E
/* 0548 */ lw     $t9, GOT_func_800155C4($gp)
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x28($sp)
/* 0558 */ sb     $v0, 0x2A($s0)
/* 055C */ lwc1   $f6, 0xC($s1)
/* 0560 */ addiu  $t4, $zero, 0x1
/* 0564 */ or     $a0, $s0, $zero
/* 0568 */ swc1   $f6, 0x8($s0)
/* 056C */ lwc1   $f8, 0x10($s1)
/* 0570 */ addiu  $a1, $zero, 0x5
/* 0574 */ addiu  $a3, $zero, -0x1
/* 0578 */ swc1   $f8, 0xC($s0)
/* 057C */ lwc1   $f10, 0x14($s1)
/* 0580 */ swc1   $f10, 0x10($s0)
/* 0584 */ lh     $t3, 0x0($s2)
/* 0588 */ sh     $t4, 0x22($s0)
/* 058C */ sh     $t3, 0x18($s0)
/* 0590 */ lw     $t9, GOT_func_800213EC($gp)
/* 0594 */ lw     $t5, 0x30($s1)
/* 0598 */ lb     $a2, 0xAC($s1)
/* 059C */ jalr   $t9
/* 05A0 */ sw     $t5, 0x10($sp)
/* 05A4 */ beqz   $v0, .L5E4
/* 05A8 */ lw     $gp, 0x28($sp)
/* 05AC */ lw     $t7, GOT_D_8008C9C4($gp)
/* 05B0 */ addiu  $t6, $zero, -0x1
/* 05B4 */ sw     $t6, 0x10($sp)
/* 05B8 */ lw     $t7, 0x0($t7)
/* 05BC */ sw     $zero, 0x14($sp)
/* 05C0 */ or     $a0, $s1, $zero
/* 05C4 */ lw     $t8, 0x0($t7)
/* 05C8 */ addiu  $a1, $zero, 0x1C3
/* 05CC */ or     $a2, $zero, $zero
/* 05D0 */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 05D4 */ addiu  $a3, $zero, 0x2
/* 05D8 */ jalr   $t9
/* 05DC */ nop
/* 05E0 */ lw     $gp, 0x28($sp)
.L5E4:
/* 05E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 05E8 */ or     $a0, $zero, $zero
/* 05EC */ lh     $a1, 0x6($s2)
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lh     $t1, 0x2($s2)
/* 05FC */ lw     $gp, 0x28($sp)
/* 0600 */ addu   $t2, $v0, $t1
/* 0604 */ b      .LD38
/* 0608 */ sh     $t2, 0x4($s2)
.L60C:
/* 060C */ lw     $t9, GOT_func_800147EC($gp)
/* 0610 */ lh     $a0, 0x0($s2)
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ bnez   $v0, .L634
/* 0620 */ lw     $gp, 0x28($sp)
/* 0624 */ lh     $t3, 0x0($s2)
/* 0628 */ addiu  $at, $zero, -0x1
/* 062C */ bnel   $t3, $at, .LD3C
/* 0630 */ lw     $ra, 0x2C($sp)
.L634:
/* 0634 */ lw     $t5, GOT_D_8008C950($gp)
/* 0638 */ lh     $t4, 0x4($s2)
/* 063C */ lbu    $t5, 0x0($t5)
/* 0640 */ subu   $t6, $t4, $t5
/* 0644 */ sh     $t6, 0x4($s2)
/* 0648 */ lh     $t7, 0x4($s2)
/* 064C */ bgtzl  $t7, .LD3C
/* 0650 */ lw     $ra, 0x2C($sp)
/* 0654 */ lw     $t9, GOT_func_800233F4($gp)
/* 0658 */ addiu  $a0, $zero, 0x28
/* 065C */ addiu  $a1, $zero, 0x263
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $gp, 0x28($sp)
/* 066C */ addiu  $t8, $zero, 0x4
/* 0670 */ addiu  $t9, $zero, 0x2
/* 0674 */ sb     $t8, 0x4($v0)
/* 0678 */ sb     $t9, 0x5($v0)
/* 067C */ lw     $t1, 0x84($sp)
/* 0680 */ or     $s0, $v0, $zero
/* 0684 */ addiu  $a0, $zero, -0x28
/* 0688 */ lwc1   $f16, 0x8($t1)
/* 068C */ addiu  $a1, $zero, 0x28
/* 0690 */ swc1   $f16, 0x8($v0)
/* 0694 */ lw     $t9, GOT_func_800155C4($gp)
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ mtc1   $v0, $f18
/* 06A4 */ lw     $t0, 0x84($sp)
/* 06A8 */ lw     $gp, 0x28($sp)
/* 06AC */ cvt.s.w $f4, $f18
/* 06B0 */ lwc1   $f6, 0xC($t0)
/* 06B4 */ addiu  $a0, $zero, -0x28
/* 06B8 */ addiu  $a1, $zero, 0x28
/* 06BC */ add.s  $f8, $f4, $f6
/* 06C0 */ swc1   $f8, 0xC($s0)
/* 06C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ mtc1   $v0, $f10
/* 06D4 */ lw     $t0, 0x84($sp)
/* 06D8 */ lw     $gp, 0x28($sp)
/* 06DC */ cvt.s.w $f16, $f10
/* 06E0 */ lwc1   $f18, 0x10($t0)
/* 06E4 */ addiu  $t2, $zero, 0x64
/* 06E8 */ addiu  $t3, $zero, 0x10F
/* 06EC */ addiu  $t4, $zero, -0x1
/* 06F0 */ sh     $t2, 0x20($s0)
/* 06F4 */ add.s  $f4, $f16, $f18
/* 06F8 */ sh     $t3, 0x1E($s0)
/* 06FC */ sh     $t4, 0x22($s0)
/* 0700 */ addiu  $a0, $zero, -0x1F4
/* 0704 */ swc1   $f4, 0x10($s0)
/* 0708 */ lw     $t9, GOT_func_800155C4($gp)
/* 070C */ addiu  $a1, $zero, 0x1F4
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x28($sp)
/* 071C */ addiu  $t5, $v0, 0x5DC
/* 0720 */ sh     $t5, 0x18($s0)
/* 0724 */ lw     $t9, GOT_func_800155C4($gp)
/* 0728 */ addiu  $a0, $zero, -0x1F4
/* 072C */ addiu  $a1, $zero, 0x1F4
/* 0730 */ jalr   $t9
/* 0734 */ nop
/* 0738 */ lw     $gp, 0x28($sp)
/* 073C */ addiu  $t6, $v0, 0x5DC
/* 0740 */ sh     $t6, 0x1C($s0)
/* 0744 */ lw     $t9, GOT_func_800213EC($gp)
/* 0748 */ lw     $t7, 0x30($s1)
/* 074C */ lb     $a2, 0xAC($s1)
/* 0750 */ or     $a0, $s0, $zero
/* 0754 */ addiu  $a1, $zero, 0x5
/* 0758 */ addiu  $a3, $zero, -0x1
/* 075C */ jalr   $t9
/* 0760 */ sw     $t7, 0x10($sp)
/* 0764 */ lw     $gp, 0x28($sp)
/* 0768 */ beqz   $v0, .L7A0
/* 076C */ or     $s0, $v0, $zero
/* 0770 */ lw     $t9, GOT_func_800155C4($gp)
/* 0774 */ or     $a0, $zero, $zero
/* 0778 */ addiu  $a1, $zero, 0xA
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ mtc1   $v0, $f8
/* 0788 */ lui    $at, 0xC1F0
/* 078C */ mtc1   $at, $f6
/* 0790 */ cvt.s.w $f10, $f8
/* 0794 */ lw     $gp, 0x28($sp)
/* 0798 */ sub.s  $f16, $f6, $f10
/* 079C */ swc1   $f16, 0x24($s0)
.L7A0:
/* 07A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 07A4 */ or     $a0, $zero, $zero
/* 07A8 */ lh     $a1, 0x6($s2)
/* 07AC */ jalr   $t9
/* 07B0 */ nop
/* 07B4 */ lh     $t8, 0x2($s2)
/* 07B8 */ lw     $gp, 0x28($sp)
/* 07BC */ addu   $t9, $v0, $t8
/* 07C0 */ b      .LD38
/* 07C4 */ sh     $t9, 0x4($s2)
.L7C8:
/* 07C8 */ lw     $t9, GOT_func_800147EC($gp)
/* 07CC */ lh     $a0, 0x0($s2)
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ bnez   $v0, .L7EC
/* 07DC */ lw     $gp, 0x28($sp)
/* 07E0 */ lh     $t1, 0x0($s2)
/* 07E4 */ addiu  $at, $zero, -0x1
/* 07E8 */ bne    $t1, $at, .LD38
.L7EC:
/* 07EC */ addiu  $v0, $zero, 0x2
/* 07F0 */ sw     $v0, 0x64($sp)
/* 07F4 */ lw     $v0, 0x64($sp)
.L7F8:
/* 07F8 */ lw     $t9, GOT_func_800233F4($gp)
/* 07FC */ addiu  $a0, $zero, 0x28
/* 0800 */ addiu  $v0, $v0, -0x1
/* 0804 */ sw     $v0, 0x64($sp)
/* 0808 */ jalr   $t9
/* 080C */ addiu  $a1, $zero, 0x263
/* 0810 */ lw     $gp, 0x28($sp)
/* 0814 */ addiu  $t2, $zero, 0x20
/* 0818 */ addiu  $t3, $zero, 0x2
/* 081C */ addiu  $t4, $zero, 0xFF
/* 0820 */ sb     $t2, 0x4($v0)
/* 0824 */ sb     $t3, 0x5($v0)
/* 0828 */ sb     $t4, 0x7($v0)
/* 082C */ lwc1   $f18, 0xC($s1)
/* 0830 */ addiu  $t5, $zero, 0x190
/* 0834 */ addiu  $t6, $zero, 0xF
/* 0838 */ swc1   $f18, 0x8($v0)
/* 083C */ lwc1   $f4, 0x10($s1)
/* 0840 */ addiu  $t7, $zero, 0x222
/* 0844 */ or     $a0, $v0, $zero
/* 0848 */ swc1   $f4, 0xC($v0)
/* 084C */ lwc1   $f8, 0x14($s1)
/* 0850 */ sh     $t5, 0x20($v0)
/* 0854 */ sh     $t6, 0x1E($v0)
/* 0858 */ sh     $t7, 0x22($v0)
/* 085C */ sh     $zero, 0x18($v0)
/* 0860 */ sh     $zero, 0x1A($v0)
/* 0864 */ sh     $zero, 0x1C($v0)
/* 0868 */ sb     $zero, 0x24($v0)
/* 086C */ swc1   $f8, 0x10($v0)
/* 0870 */ lw     $t9, GOT_func_800213EC($gp)
/* 0874 */ lw     $t8, 0x30($s1)
/* 0878 */ lb     $a2, 0xAC($s1)
/* 087C */ addiu  $a1, $zero, 0x5
/* 0880 */ addiu  $a3, $zero, -0x1
/* 0884 */ jalr   $t9
/* 0888 */ sw     $t8, 0x10($sp)
/* 088C */ lw     $gp, 0x28($sp)
/* 0890 */ beqz   $v0, .L974
/* 0894 */ or     $s0, $v0, $zero
/* 0898 */ lw     $v0, 0xB8($v0)
/* 089C */ addiu  $a0, $zero, -0x23
/* 08A0 */ addiu  $a1, $zero, 0x23
/* 08A4 */ lbu    $t9, 0x120($v0)
/* 08A8 */ ori    $t1, $t9, 0x2
/* 08AC */ sb     $t1, 0x120($v0)
/* 08B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08B4 */ jalr   $t9
/* 08B8 */ nop
/* 08BC */ lw     $gp, 0x28($sp)
/* 08C0 */ mtc1   $v0, $f6
/* 08C4 */ addiu  $a0, $zero, -0x23
/* 08C8 */ lw     $at, GOT_ro($gp)
/* 08CC */ cvt.s.w $f10, $f6
/* 08D0 */ addiu  $a1, $zero, 0x23
/* 08D4 */ lwc1   $f16, %lo(ro_24)($at)
/* 08D8 */ mul.s  $f18, $f10, $f16
/* 08DC */ swc1   $f18, 0x24($s0)
/* 08E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lw     $gp, 0x28($sp)
/* 08F0 */ mtc1   $v0, $f4
/* 08F4 */ mtc1   $zero, $f0
/* 08F8 */ lw     $at, GOT_ro($gp)
/* 08FC */ cvt.s.w $f8, $f4
/* 0900 */ lw     $t3, GOT_D_8008C9C4($gp)
/* 0904 */ lwc1   $f6, %lo(ro_28)($at)
/* 0908 */ lui    $at, 0x3F80
/* 090C */ swc1   $f0, 0x28($s0)
/* 0910 */ mtc1   $at, $f16
/* 0914 */ mul.s  $f10, $f8, $f6
/* 0918 */ addiu  $t2, $zero, -0x1
/* 091C */ or     $a0, $s0, $zero
/* 0920 */ addiu  $a1, $zero, 0x1A7
/* 0924 */ addiu  $a2, $sp, 0x44
/* 0928 */ lui    $a3, 0x1
/* 092C */ swc1   $f10, 0x2C($s0)
/* 0930 */ sh     $zero, 0x44($sp)
/* 0934 */ sh     $zero, 0x46($sp)
/* 0938 */ sh     $zero, 0x48($sp)
/* 093C */ swc1   $f16, 0x4C($sp)
/* 0940 */ lwc1   $f18, 0x24($s0)
/* 0944 */ lw     $t3, 0x0($t3)
/* 0948 */ swc1   $f18, 0x50($sp)
/* 094C */ lwc1   $f4, 0x2C($s0)
/* 0950 */ sw     $zero, 0x14($sp)
/* 0954 */ sw     $t2, 0x10($sp)
/* 0958 */ swc1   $f0, 0x54($sp)
/* 095C */ swc1   $f4, 0x58($sp)
/* 0960 */ lw     $t4, 0x0($t3)
/* 0964 */ lw     $t9, 0x8($t4)  # D_8008C9C4[1]
/* 0968 */ jalr   $t9
/* 096C */ nop
/* 0970 */ lw     $gp, 0x28($sp)
.L974:
/* 0974 */ lw     $t5, 0x64($sp)
/* 0978 */ bnel   $t5, $zero, .L7F8
/* 097C */ lw     $v0, 0x64($sp)
/* 0980 */ lw     $t9, GOT_func_80014670($gp)
/* 0984 */ lh     $a0, 0x0($s2)
/* 0988 */ or     $a1, $zero, $zero
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ b      .LD38
/* 0998 */ lw     $gp, 0x28($sp)
.L99C:
/* 099C */ lw     $t9, GOT_func_800147EC($gp)
/* 09A0 */ lh     $a0, 0x0($s2)
/* 09A4 */ jalr   $t9
/* 09A8 */ nop
/* 09AC */ bnez   $v0, .L9C4
/* 09B0 */ lw     $gp, 0x28($sp)
/* 09B4 */ lh     $t6, 0x0($s2)
/* 09B8 */ addiu  $at, $zero, -0x1
/* 09BC */ bnel   $t6, $at, .LD3C
/* 09C0 */ lw     $ra, 0x2C($sp)
.L9C4:
/* 09C4 */ lw     $t8, GOT_D_8008C950($gp)
/* 09C8 */ lh     $t7, 0x4($s2)
/* 09CC */ lbu    $t8, 0x0($t8)
/* 09D0 */ subu   $t1, $t7, $t8
/* 09D4 */ sh     $t1, 0x4($s2)
/* 09D8 */ lh     $t2, 0x4($s2)
/* 09DC */ bgtzl  $t2, .LD3C
/* 09E0 */ lw     $ra, 0x2C($sp)
/* 09E4 */ lw     $t9, GOT_func_800233F4($gp)
/* 09E8 */ addiu  $a0, $zero, 0x28
/* 09EC */ addiu  $a1, $zero, 0x263
/* 09F0 */ jalr   $t9
/* 09F4 */ nop
/* 09F8 */ lw     $gp, 0x28($sp)
/* 09FC */ addiu  $t3, $zero, 0x4
/* 0A00 */ addiu  $t4, $zero, 0x2
/* 0A04 */ sb     $t3, 0x4($v0)
/* 0A08 */ sb     $t4, 0x5($v0)
/* 0A0C */ lw     $t9, GOT_func_800155C4($gp)
/* 0A10 */ or     $s0, $v0, $zero
/* 0A14 */ addiu  $a0, $zero, -0x28
/* 0A18 */ jalr   $t9
/* 0A1C */ addiu  $a1, $zero, 0x28
/* 0A20 */ mtc1   $v0, $f8
/* 0A24 */ lw     $t9, 0x84($sp)
/* 0A28 */ lw     $gp, 0x28($sp)
/* 0A2C */ cvt.s.w $f6, $f8
/* 0A30 */ lwc1   $f10, 0x8($t9)
/* 0A34 */ or     $a0, $zero, $zero
/* 0A38 */ addiu  $a1, $zero, 0x14
/* 0A3C */ add.s  $f16, $f6, $f10
/* 0A40 */ swc1   $f16, 0x8($s0)
/* 0A44 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A48 */ jalr   $t9
/* 0A4C */ nop
/* 0A50 */ mtc1   $v0, $f18
/* 0A54 */ lw     $t5, 0x84($sp)
/* 0A58 */ lw     $gp, 0x28($sp)
/* 0A5C */ cvt.s.w $f4, $f18
/* 0A60 */ lwc1   $f8, 0xC($t5)
/* 0A64 */ addiu  $a0, $zero, -0x28
/* 0A68 */ addiu  $a1, $zero, 0x28
/* 0A6C */ add.s  $f6, $f4, $f8
/* 0A70 */ swc1   $f6, 0xC($s0)
/* 0A74 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A78 */ jalr   $t9
/* 0A7C */ nop
/* 0A80 */ mtc1   $v0, $f10
/* 0A84 */ lw     $t6, 0x84($sp)
/* 0A88 */ lw     $gp, 0x28($sp)
/* 0A8C */ cvt.s.w $f16, $f10
/* 0A90 */ lwc1   $f18, 0x10($t6)
/* 0A94 */ addiu  $t7, $zero, 0x1C2
/* 0A98 */ sh     $t7, 0x20($s0)
/* 0A9C */ or     $a0, $zero, $zero
/* 0AA0 */ addiu  $a1, $zero, 0x2
/* 0AA4 */ add.s  $f4, $f16, $f18
/* 0AA8 */ swc1   $f4, 0x10($s0)
/* 0AAC */ lw     $t9, GOT_func_800155C4($gp)
/* 0AB0 */ jalr   $t9
/* 0AB4 */ nop
/* 0AB8 */ lw     $gp, 0x28($sp)
/* 0ABC */ addiu  $t8, $v0, 0x1CC
/* 0AC0 */ addiu  $t1, $zero, -0x1
/* 0AC4 */ sh     $t8, 0x1E($s0)
/* 0AC8 */ sh     $t1, 0x22($s0)
/* 0ACC */ lw     $t9, GOT_func_800155C4($gp)
/* 0AD0 */ addiu  $a0, $zero, -0x1F4
/* 0AD4 */ addiu  $a1, $zero, 0x1F4
/* 0AD8 */ jalr   $t9
/* 0ADC */ nop
/* 0AE0 */ lw     $gp, 0x28($sp)
/* 0AE4 */ addiu  $t2, $v0, 0x5DC
/* 0AE8 */ sh     $t2, 0x18($s0)
/* 0AEC */ lw     $t9, GOT_func_800155C4($gp)
/* 0AF0 */ addiu  $a0, $zero, -0x1F4
/* 0AF4 */ addiu  $a1, $zero, 0x1F4
/* 0AF8 */ jalr   $t9
/* 0AFC */ nop
/* 0B00 */ lw     $gp, 0x28($sp)
/* 0B04 */ addiu  $t3, $v0, 0x5DC
/* 0B08 */ sh     $t3, 0x1C($s0)
/* 0B0C */ lw     $t9, GOT_func_800213EC($gp)
/* 0B10 */ lw     $t4, 0x30($s1)
/* 0B14 */ lb     $a2, 0xAC($s1)
/* 0B18 */ or     $a0, $s0, $zero
/* 0B1C */ addiu  $a1, $zero, 0x5
/* 0B20 */ addiu  $a3, $zero, -0x1
/* 0B24 */ jalr   $t9
/* 0B28 */ sw     $t4, 0x10($sp)
/* 0B2C */ lw     $gp, 0x28($sp)
/* 0B30 */ or     $a0, $zero, $zero
/* 0B34 */ lh     $a1, 0x6($s2)
/* 0B38 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B3C */ jalr   $t9
/* 0B40 */ nop
/* 0B44 */ lh     $t9, 0x2($s2)
/* 0B48 */ lw     $gp, 0x28($sp)
/* 0B4C */ addu   $t5, $v0, $t9
/* 0B50 */ b      .LD38
/* 0B54 */ sh     $t5, 0x4($s2)
.LB58:
/* 0B58 */ lw     $t9, GOT_func_800147EC($gp)
/* 0B5C */ lh     $a0, 0x0($s2)
/* 0B60 */ jalr   $t9
/* 0B64 */ nop
/* 0B68 */ bnez   $v0, .LB80
/* 0B6C */ lw     $gp, 0x28($sp)
/* 0B70 */ lh     $t6, 0x0($s2)
/* 0B74 */ addiu  $at, $zero, -0x1
/* 0B78 */ bnel   $t6, $at, .LD3C
/* 0B7C */ lw     $ra, 0x2C($sp)
.LB80:
/* 0B80 */ lw     $t9, GOT_func_800233F4($gp)
/* 0B84 */ addiu  $a0, $zero, 0x24
/* 0B88 */ addiu  $a1, $zero, 0x2BC
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ lw     $gp, 0x28($sp)
/* 0B98 */ or     $s0, $v0, $zero
/* 0B9C */ addiu  $a0, $zero, -0x104
/* 0BA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BA4 */ addiu  $a1, $zero, 0x104
/* 0BA8 */ jalr   $t9
/* 0BAC */ nop
/* 0BB0 */ mtc1   $v0, $f8
/* 0BB4 */ lwc1   $f10, 0xC($s1)
/* 0BB8 */ lw     $gp, 0x28($sp)
/* 0BBC */ cvt.s.w $f6, $f8
/* 0BC0 */ lui    $at, 0x4348
/* 0BC4 */ mtc1   $at, $f4
/* 0BC8 */ addiu  $a0, $zero, -0x50
/* 0BCC */ addiu  $a1, $zero, 0x50
/* 0BD0 */ add.s  $f16, $f6, $f10
/* 0BD4 */ swc1   $f16, 0x8($s0)
/* 0BD8 */ lwc1   $f18, 0x10($s1)
/* 0BDC */ add.s  $f8, $f18, $f4
/* 0BE0 */ swc1   $f8, 0xC($s0)
/* 0BE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BE8 */ jalr   $t9
/* 0BEC */ nop
/* 0BF0 */ mtc1   $v0, $f6
/* 0BF4 */ lwc1   $f16, 0x14($s1)
/* 0BF8 */ lw     $gp, 0x28($sp)
/* 0BFC */ cvt.s.w $f10, $f6
/* 0C00 */ addiu  $t7, $zero, 0x20
/* 0C04 */ addiu  $t8, $zero, 0x2
/* 0C08 */ addiu  $t1, $zero, 0xFF
/* 0C0C */ addiu  $t2, $zero, -0x1
/* 0C10 */ sb     $t7, 0x4($s0)
/* 0C14 */ add.s  $f18, $f10, $f16
/* 0C18 */ sb     $t8, 0x5($s0)
/* 0C1C */ sb     $t1, 0x7($s0)
/* 0C20 */ sh     $t2, 0x1E($s0)
/* 0C24 */ swc1   $f18, 0x10($s0)
/* 0C28 */ lh     $t3, 0x0($s1)
/* 0C2C */ or     $a0, $s0, $zero
/* 0C30 */ addiu  $a1, $zero, 0x5
/* 0C34 */ sra    $t4, $t3, 8
/* 0C38 */ sb     $t4, 0x18($s0)
/* 0C3C */ lw     $t9, 0x30($s1)
/* 0C40 */ lb     $a2, 0xAC($s1)
/* 0C44 */ addiu  $a3, $zero, -0x1
/* 0C48 */ sw     $t9, 0x10($sp)
/* 0C4C */ lw     $t9, GOT_func_800213EC($gp)
/* 0C50 */ jalr   $t9
/* 0C54 */ nop
/* 0C58 */ lw     $gp, 0x28($sp)
/* 0C5C */ addiu  $a0, $zero, 0x2
/* 0C60 */ addiu  $a1, $zero, 0x5
/* 0C64 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C68 */ jalr   $t9
/* 0C6C */ nop
/* 0C70 */ lw     $gp, 0x28($sp)
/* 0C74 */ beqz   $v0, .LD20
/* 0C78 */ or     $s0, $v0, $zero
.LC7C:
/* 0C7C */ lw     $t9, GOT_func_800155C4($gp)
/* 0C80 */ lui    $at, 0x3F80
/* 0C84 */ mtc1   $at, $f4
/* 0C88 */ sh     $zero, 0x44($sp)
/* 0C8C */ sh     $zero, 0x46($sp)
/* 0C90 */ sh     $zero, 0x48($sp)
/* 0C94 */ addiu  $a0, $zero, -0xC8
/* 0C98 */ addiu  $a1, $zero, 0xC8
/* 0C9C */ jalr   $t9
/* 0CA0 */ swc1   $f4, 0x4C($sp)
/* 0CA4 */ mtc1   $v0, $f8
/* 0CA8 */ lw     $gp, 0x28($sp)
/* 0CAC */ addiu  $a0, $zero, -0x14
/* 0CB0 */ cvt.s.w $f6, $f8
/* 0CB4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CB8 */ addiu  $a1, $zero, 0x14
/* 0CBC */ jalr   $t9
/* 0CC0 */ swc1   $f6, 0x50($sp)
/* 0CC4 */ mtc1   $v0, $f10
/* 0CC8 */ lw     $gp, 0x28($sp)
/* 0CCC */ lui    $at, 0x4348
/* 0CD0 */ cvt.s.w $f16, $f10
/* 0CD4 */ lw     $t6, GOT_D_8008C9C4($gp)
/* 0CD8 */ mtc1   $at, $f18
/* 0CDC */ addiu  $t5, $zero, -0x1
/* 0CE0 */ lw     $t6, 0x0($t6)
/* 0CE4 */ sw     $t5, 0x10($sp)
/* 0CE8 */ swc1   $f16, 0x58($sp)
/* 0CEC */ sw     $zero, 0x14($sp)
/* 0CF0 */ swc1   $f18, 0x54($sp)
/* 0CF4 */ lw     $t7, 0x0($t6)
/* 0CF8 */ lui    $a3, 0x1
/* 0CFC */ ori    $a3, $a3, 0x2
/* 0D00 */ lw     $t9, 0x8($t7)  # D_8008C9C4[1]
/* 0D04 */ or     $a0, $s1, $zero
/* 0D08 */ addiu  $a1, $zero, 0x1A6
/* 0D0C */ jalr   $t9
/* 0D10 */ addiu  $a2, $sp, 0x44
/* 0D14 */ addiu  $s0, $s0, -0x1
/* 0D18 */ bnez   $s0, .LC7C
/* 0D1C */ lw     $gp, 0x28($sp)
.LD20:
/* 0D20 */ lw     $t9, GOT_func_80014670($gp)
/* 0D24 */ lh     $a0, 0x0($s2)
/* 0D28 */ or     $a1, $zero, $zero
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ lw     $gp, 0x28($sp)
.LD38:
/* 0D38 */ lw     $ra, 0x2C($sp)
.LD3C:
/* 0D3C */ lw     $s0, 0x1C($sp)
/* 0D40 */ lw     $s1, 0x20($sp)
/* 0D44 */ lw     $s2, 0x24($sp)
/* 0D48 */ jr     $ra
/* 0D4C */ addiu  $sp, $sp, 0x88

# export 2
glabel WM_ObjCreator_update
/* 0D50 */ sw     $a0, 0x0($sp)
/* 0D54 */ jr     $ra
/* 0D58 */ nop

# export 3
glabel WM_ObjCreator_print
/* 0D5C */ lui    $gp, 0x0
/* 0D60 */ ori    $gp, $gp, 0x0
/* 0D64 */ nop
/* 0D68 */ addiu  $sp, $sp, -0x28
/* 0D6C */ sw     $ra, 0x24($sp)
/* 0D70 */ sw     $gp, 0x20($sp)
/* 0D74 */ lb     $t6, 0x3F($sp)
/* 0D78 */ lw     $t7, 0x38($sp)
/* 0D7C */ lui    $at, 0x3F80
/* 0D80 */ beql   $t6, $zero, .LDA4
/* 0D84 */ lw     $ra, 0x24($sp)
/* 0D88 */ lw     $t9, GOT_func_80035000($gp)
/* 0D8C */ mtc1   $at, $f18
/* 0D90 */ sw     $t7, 0x10($sp)
/* 0D94 */ jalr   $t9
/* 0D98 */ swc1   $f18, 0x14($sp)
/* 0D9C */ lw     $gp, 0x20($sp)
/* 0DA0 */ lw     $ra, 0x24($sp)
.LDA4:
/* 0DA4 */ addiu  $sp, $sp, 0x28
/* 0DA8 */ jr     $ra
/* 0DAC */ nop

# export 4
glabel WM_ObjCreator_free
/* 0DB0 */ sw     $a0, 0x0($sp)
/* 0DB4 */ sw     $a1, 0x4($sp)
/* 0DB8 */ jr     $ra
/* 0DBC */ nop

# export 5
glabel WM_ObjCreator_getModelFlags
/* 0DC0 */ sw     $a0, 0x0($sp)
/* 0DC4 */ or     $v0, $zero, $zero
/* 0DC8 */ jr     $ra
/* 0DCC */ nop

# export 6
glabel WM_ObjCreator_getStateSize
/* 0DD0 */ sw     $a0, 0x0($sp)
/* 0DD4 */ sw     $a1, 0x4($sp)
/* 0DD8 */ addiu  $v0, $zero, 0x8
/* 0DDC */ jr     $ra
/* 0DE0 */ nop
/* 0DE4 */ nop
/* 0DE8 */ nop
/* 0DEC */ nop

dll_rodata
jtbl_0:
    .gpword .LB4
    .gpword .L1FC
    .gpword .L60C
    .gpword .LD38
    .gpword .L7C8
    .gpword .L370
    .gpword .LB58
    .gpword .L99C
    .gpword .L4C4
ro_24:
    .word 0x3DCCCCCD  # 0.1f
ro_28:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000

dll_bss
bss_0: .space 0x10
