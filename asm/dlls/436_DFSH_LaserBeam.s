# DLL 436 (id 0x80E3): DFSH_LaserBeam (objects: DFSH_LaserBeam)
# text 0xDA0, rodata 0x10, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFSH_LaserBeam_ctor
dll_dtor   DFSH_LaserBeam_dtor
dll_export DFSH_LaserBeam_setup  # 0
dll_export DFSH_LaserBeam_control  # 1
dll_export DFSH_LaserBeam_update  # 2
dll_export DFSH_LaserBeam_print  # 3
dll_export DFSH_LaserBeam_free  # 4
dll_export DFSH_LaserBeam_getModelFlags  # 5
dll_export DFSH_LaserBeam_getStateSize  # 6
dll_header_end

dll_got
got_import func_80031620, 0x10
got_import func_800155C4, 0x14
got_import dllLoad, 0x18
got_import func_8003CD7C, 0x1C
got_import D_8008C950, 0x20
got_import func_800147EC, 0x24
got_import D_8008C9A4, 0x28
got_import D_8008C958, 0x2C
got_import func_80016144, 0x30
got_import func_80016110, 0x34
got_import func_80023914, 0x38
got_import D_8008C9B8, 0x3C
got_import D_8008C9C4, 0x40
got_import func_8003168C, 0x44
got_import func_80014670, 0x48
got_import func_800032C4, 0x4C
got_import func_80041328, 0x50
got_import func_8003E18C, 0x54
got_import bcopy, 0x58
got_import func_800418E8, 0x5C
got_import dllFree, 0x60
got_import func_8003DA40, 0x64
dll_gp_relocs
    .word DFSH_LaserBeam_setup
    .word DFSH_LaserBeam_control
    .word DFSH_LaserBeam_print
    .word DFSH_LaserBeam_free
dll_data_relocs
dll_got_end

dll_text

glabel DFSH_LaserBeam_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFSH_LaserBeam_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFSH_LaserBeam_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $s0, 0x14($sp)
/* 003C */ sw     $a0, 0x20($sp)
/* 0040 */ sw     $a1, 0x24($sp)
/* 0044 */ lw     $t9, GOT_func_80031620($gp)
/* 0048 */ lw     $s0, 0xB8($a2)
/* 004C */ sw     $a2, 0x20($sp)
/* 0050 */ or     $a0, $a2, $zero
/* 0054 */ jalr   $t9
/* 0058 */ addiu  $a1, $zero, 0x2
/* 005C */ lw     $t6, 0x24($sp)
/* 0060 */ lw     $a2, 0x20($sp)
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ lb     $t7, 0x18($t6)
/* 006C */ addiu  $a0, $zero, -0x50
/* 0070 */ addiu  $a1, $zero, 0x50
/* 0074 */ sll    $t8, $t7, 8
/* 0078 */ sh     $t8, 0x0($a2)
/* 007C */ lw     $t9, GOT_func_800155C4($gp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ addiu  $t9, $v0, 0x190
/* 0090 */ sh     $t9, 0x30($s0)
/* 0094 */ sb     $zero, 0x4D($s0)
/* 0098 */ lw     $t9, GOT_dllLoad($gp)
/* 009C */ addiu  $a0, $zero, 0x1029
/* 00A0 */ addiu  $a1, $zero, 0x1
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ mtc1   $zero, $f4
/* 00B4 */ addiu  $t2, $zero, 0x118
/* 00B8 */ lw     $at, GOT_data($gp)
/* 00BC */ sw     $v0, %lo(data_0)($at)
/* 00C0 */ swc1   $f4, 0x20($s0)
/* 00C4 */ lw     $t0, 0x24($sp)
/* 00C8 */ lw     $t3, 0x0($s0)
/* 00CC */ lb     $t1, 0x19($t0)
/* 00D0 */ sh     $t2, 0x32($s0)
/* 00D4 */ bnez   $t3, .LF4
/* 00D8 */ sb     $t1, 0x4E($s0)
/* 00DC */ lw     $t9, GOT_func_8003CD7C($gp)
/* 00E0 */ addiu  $a0, $zero, 0x2E
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x18($sp)
/* 00F0 */ sw     $v0, 0x0($s0)
.LF4:
/* 00F4 */ lw     $ra, 0x1C($sp)
/* 00F8 */ lw     $s0, 0x14($sp)
/* 00FC */ addiu  $sp, $sp, 0x20
/* 0100 */ jr     $ra
/* 0104 */ nop

# export 1
glabel DFSH_LaserBeam_control
/* 0108 */ lui    $gp, 0x0
/* 010C */ ori    $gp, $gp, 0x0
/* 0110 */ nop
/* 0114 */ addiu  $sp, $sp, -0x70
/* 0118 */ sw     $ra, 0x2C($sp)
/* 011C */ sw     $gp, 0x28($sp)
/* 0120 */ sw     $s0, 0x24($sp)
/* 0124 */ or     $a1, $a0, $zero
/* 0128 */ lw     $s0, 0xB8($a1)
/* 012C */ lw     $t7, GOT_D_8008C950($gp)
/* 0130 */ lw     $v0, 0x4C($a1)
/* 0134 */ lh     $t6, 0x30($s0)
/* 0138 */ lbu    $t7, 0x0($t7)
/* 013C */ subu   $t8, $t6, $t7
/* 0140 */ sh     $t8, 0x30($s0)
/* 0144 */ lw     $t9, GOT_func_800147EC($gp)
/* 0148 */ lh     $a0, 0x1E($v0)
/* 014C */ sw     $a1, 0x70($sp)
/* 0150 */ jalr   $t9
/* 0154 */ sw     $v0, 0x6C($sp)
/* 0158 */ bnez   $v0, .L3F4
/* 015C */ lw     $gp, 0x28($sp)
/* 0160 */ lh     $v0, 0x30($s0)
/* 0164 */ bgezl  $v0, .L1D8
/* 0168 */ lh     $t4, 0x32($s0)
/* 016C */ lbu    $t9, 0x29($s0)
/* 0170 */ addiu  $t0, $zero, 0x190
/* 0174 */ addiu  $t3, $zero, 0x113
/* 0178 */ bnel   $t9, $zero, .L1CC
/* 017C */ sh     $t3, 0x30($s0)
/* 0180 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 0184 */ sh     $t0, 0x30($s0)
/* 0188 */ sw     $zero, 0x18($sp)
/* 018C */ lw     $t1, 0x0($t1)
/* 0190 */ sw     $zero, 0x14($sp)
/* 0194 */ sw     $zero, 0x10($sp)
/* 0198 */ lw     $t2, 0x0($t1)
/* 019C */ lw     $a0, 0x70($sp)
/* 01A0 */ addiu  $a1, $zero, 0x2BB
/* 01A4 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 01A8 */ addiu  $a2, $zero, 0x7F
/* 01AC */ or     $a3, $zero, $zero
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ mtc1   $zero, $f4
/* 01BC */ lw     $gp, 0x28($sp)
/* 01C0 */ b      .L1CC
/* 01C4 */ swc1   $f4, 0x20($s0)
/* 01C8 */ sh     $t3, 0x30($s0)
.L1CC:
/* 01CC */ b      .L3F4
/* 01D0 */ sb     $zero, 0x4D($s0)
/* 01D4 */ lh     $t4, 0x32($s0)
.L1D8:
/* 01D8 */ slt    $at, $v0, $t4
/* 01DC */ beql   $at, $zero, .L3F8
/* 01E0 */ lbu    $t5, 0x28($s0)
/* 01E4 */ lbu    $t5, 0x4D($s0)
/* 01E8 */ bnel   $t5, $zero, .L2C4
/* 01EC */ lh     $v0, 0x30($s0)
/* 01F0 */ lw     $t6, 0x4($s0)
/* 01F4 */ bnel   $t6, $zero, .L238
/* 01F8 */ lbu    $t0, 0x29($s0)
/* 01FC */ lw     $t7, GOT_D_8008C9A4($gp)
/* 0200 */ sw     $zero, 0x10($sp)
/* 0204 */ sw     $zero, 0x14($sp)
/* 0208 */ lw     $t7, 0x0($t7)
/* 020C */ sw     $zero, 0x18($sp)
/* 0210 */ lw     $a0, 0x70($sp)
/* 0214 */ lw     $t8, 0x0($t7)
/* 0218 */ addiu  $a1, $zero, 0x2BC
/* 021C */ addiu  $a2, $zero, 0x7F
/* 0220 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 0224 */ addiu  $a3, $s0, 0x4
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x28($sp)
/* 0234 */ lbu    $t0, 0x29($s0)
.L238:
/* 0238 */ bnez   $t0, .L278
/* 023C */ nop
/* 0240 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 0244 */ sw     $zero, 0x10($sp)
/* 0248 */ sw     $zero, 0x14($sp)
/* 024C */ lw     $t1, 0x0($t1)
/* 0250 */ sw     $zero, 0x18($sp)
/* 0254 */ lw     $a0, 0x70($sp)
/* 0258 */ lw     $t2, 0x0($t1)
/* 025C */ addiu  $a1, $zero, 0x2BA
/* 0260 */ addiu  $a2, $zero, 0x7F
/* 0264 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 0268 */ or     $a3, $zero, $zero
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x28($sp)
.L278:
/* 0278 */ lw     $v0, GOT_data($gp)
/* 027C */ addiu  $t3, $zero, 0x1
/* 0280 */ sb     $t3, 0x4D($s0)
/* 0284 */ lw     $v0, %lo(data_0)($v0)
/* 0288 */ addiu  $t4, $zero, -0x1
/* 028C */ beql   $v0, $zero, .L2C4
/* 0290 */ lh     $v0, 0x30($s0)
/* 0294 */ sw     $t4, 0x10($sp)
/* 0298 */ sw     $zero, 0x14($sp)
/* 029C */ lw     $t5, 0x0($v0)
/* 02A0 */ lui    $a3, 0x1
/* 02A4 */ ori    $a3, $a3, 0x4
/* 02A8 */ lw     $t9, 0x4($t5)
/* 02AC */ lw     $a0, 0x70($sp)
/* 02B0 */ addiu  $a1, $zero, 0xA
/* 02B4 */ jalr   $t9
/* 02B8 */ or     $a2, $zero, $zero
/* 02BC */ lw     $gp, 0x28($sp)
/* 02C0 */ lh     $v0, 0x30($s0)
.L2C4:
/* 02C4 */ slti   $at, $v0, 0x28
/* 02C8 */ beql   $at, $zero, .L358
/* 02CC */ slti   $at, $v0, 0x8C
/* 02D0 */ lw     $a0, 0x4($s0)
/* 02D4 */ beql   $a0, $zero, .L310
/* 02D8 */ lwc1   $f0, 0x20($s0)
/* 02DC */ lbu    $t6, 0x29($s0)
/* 02E0 */ addiu  $at, $zero, 0x1
/* 02E4 */ bnel   $t6, $at, .L310
/* 02E8 */ lwc1   $f0, 0x20($s0)
/* 02EC */ lw     $t7, GOT_D_8008C9A4($gp)
/* 02F0 */ lw     $t7, 0x0($t7)
/* 02F4 */ lw     $t8, 0x0($t7)
/* 02F8 */ lw     $t9, 0x1C($t8)  # D_8008C9A4[6]
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x28($sp)
/* 0308 */ sw     $zero, 0x4($s0)
/* 030C */ lwc1   $f0, 0x20($s0)
.L310:
/* 0310 */ mtc1   $zero, $f6
/* 0314 */ nop
/* 0318 */ c.le.s $f6, $f0
/* 031C */ nop
/* 0320 */ bc1fl  .L3F8
/* 0324 */ lbu    $t5, 0x28($s0)
/* 0328 */ lbu    $t0, 0x29($s0)
/* 032C */ bnel   $t0, $zero, .L3F8
/* 0330 */ lbu    $t5, 0x28($s0)
/* 0334 */ lw     $at, GOT_ro($gp)
/* 0338 */ lwc1   $f8, %lo(ro_0)($at)
/* 033C */ lw     $at, GOT_D_8008C958($gp)
/* 0340 */ lwc1   $f10, 0x0($at)
/* 0344 */ mul.s  $f4, $f8, $f10
/* 0348 */ sub.s  $f6, $f0, $f4
/* 034C */ b      .L3F4
/* 0350 */ swc1   $f6, 0x20($s0)
/* 0354 */ slti   $at, $v0, 0x8C
.L358:
/* 0358 */ beql   $at, $zero, .L3C0
/* 035C */ lui    $at, 0x3F80
/* 0360 */ lbu    $t1, 0x4D($s0)
/* 0364 */ addiu  $at, $zero, 0x1
/* 0368 */ bnel   $t1, $at, .L3F8
/* 036C */ lbu    $t5, 0x28($s0)
/* 0370 */ lw     $v0, GOT_data($gp)
/* 0374 */ addiu  $t2, $zero, 0x2
/* 0378 */ sb     $t2, 0x4D($s0)
/* 037C */ lw     $v0, %lo(data_0)($v0)
/* 0380 */ addiu  $t3, $zero, -0x1
/* 0384 */ beql   $v0, $zero, .L3F8
/* 0388 */ lbu    $t5, 0x28($s0)
/* 038C */ sw     $t3, 0x10($sp)
/* 0390 */ sw     $zero, 0x14($sp)
/* 0394 */ lw     $t4, 0x0($v0)
/* 0398 */ lui    $a3, 0x1
/* 039C */ ori    $a3, $a3, 0x4
/* 03A0 */ lw     $t9, 0x4($t4)
/* 03A4 */ lw     $a0, 0x70($sp)
/* 03A8 */ addiu  $a1, $zero, 0xB
/* 03AC */ jalr   $t9
/* 03B0 */ or     $a2, $zero, $zero
/* 03B4 */ b      .L3F4
/* 03B8 */ lw     $gp, 0x28($sp)
/* 03BC */ lui    $at, 0x3F80
.L3C0:
/* 03C0 */ mtc1   $at, $f8
/* 03C4 */ lwc1   $f0, 0x20($s0)
/* 03C8 */ c.le.s $f0, $f8
/* 03CC */ nop
/* 03D0 */ bc1fl  .L3F8
/* 03D4 */ lbu    $t5, 0x28($s0)
/* 03D8 */ lw     $at, GOT_ro($gp)
/* 03DC */ lwc1   $f10, %lo(ro_4)($at)
/* 03E0 */ lw     $at, GOT_D_8008C958($gp)
/* 03E4 */ lwc1   $f4, 0x0($at)
/* 03E8 */ mul.s  $f6, $f10, $f4
/* 03EC */ add.s  $f8, $f0, $f6
/* 03F0 */ swc1   $f8, 0x20($s0)
.L3F4:
/* 03F4 */ lbu    $t5, 0x28($s0)
.L3F8:
/* 03F8 */ beql   $t5, $zero, .L444
/* 03FC */ lw     $t3, 0x6C($sp)
/* 0400 */ lw     $a0, 0x4($s0)
/* 0404 */ lui    $at, 0x42FE
/* 0408 */ beql   $a0, $zero, .L444
/* 040C */ lw     $t3, 0x6C($sp)
/* 0410 */ lwc1   $f10, 0x20($s0)
/* 0414 */ mtc1   $at, $f4
/* 0418 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 041C */ mul.s  $f6, $f10, $f4
/* 0420 */ lw     $t1, 0x0($t1)
/* 0424 */ lw     $t2, 0x0($t1)
/* 0428 */ trunc.w.s $f8, $f6
/* 042C */ lw     $t9, 0x14($t2)  # D_8008C9A4[4]
/* 0430 */ mfc1   $t8, $f8
/* 0434 */ jalr   $t9
/* 0438 */ andi   $a1, $t8, 0xFF
/* 043C */ lw     $gp, 0x28($sp)
/* 0440 */ lw     $t3, 0x6C($sp)
.L444:
/* 0444 */ lw     $t9, GOT_func_80016144($gp)
/* 0448 */ lw     $t5, 0x70($sp)
/* 044C */ lh     $t4, 0x1A($t3)
/* 0450 */ mtc1   $t4, $f10
/* 0454 */ nop
/* 0458 */ cvt.s.w $f4, $f10
/* 045C */ swc1   $f4, 0x64($sp)
/* 0460 */ jalr   $t9
/* 0464 */ lh     $a0, 0x0($t5)
/* 0468 */ lw     $gp, 0x28($sp)
/* 046C */ lw     $t6, 0x70($sp)
/* 0470 */ swc1   $f0, 0x48($sp)
/* 0474 */ lw     $t9, GOT_func_80016110($gp)
/* 0478 */ lh     $a0, 0x0($t6)
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $v0, 0x70($sp)
/* 0488 */ swc1   $f0, 0x44($sp)
/* 048C */ lwc1   $f8, 0x48($sp)
/* 0490 */ lwc1   $f6, 0xC($v0)
/* 0494 */ lwc1   $f4, 0x14($v0)
/* 0498 */ lw     $gp, 0x28($sp)
/* 049C */ mul.s  $f10, $f6, $f8
/* 04A0 */ lw     $t9, GOT_func_80023914($gp)
/* 04A4 */ mul.s  $f6, $f4, $f0
/* 04A8 */ add.s  $f8, $f10, $f6
/* 04AC */ neg.s  $f4, $f8
/* 04B0 */ jalr   $t9
/* 04B4 */ swc1   $f4, 0x40($sp)
/* 04B8 */ lw     $gp, 0x28($sp)
/* 04BC */ sw     $v0, 0x34($sp)
/* 04C0 */ lb     $t7, 0x2B($s0)
/* 04C4 */ lw     $a0, GOT_D_8008C950($gp)
/* 04C8 */ lbu    $t8, 0x0($a0)
/* 04CC */ subu   $t0, $t7, $t8
/* 04D0 */ sb     $t0, 0x2B($s0)
/* 04D4 */ lb     $t1, 0x2B($s0)
/* 04D8 */ bgezl  $t1, .L4E8
/* 04DC */ lwc1   $f10, 0xC($v0)
/* 04E0 */ sb     $zero, 0x2B($s0)
/* 04E4 */ lwc1   $f10, 0xC($v0)
.L4E8:
/* 04E8 */ lwc1   $f6, 0x48($sp)
/* 04EC */ lwc1   $f4, 0x44($sp)
/* 04F0 */ lbu    $v1, 0x4E($s0)
/* 04F4 */ mul.s  $f8, $f10, $f6
/* 04F8 */ lwc1   $f10, 0x14($v0)
/* 04FC */ addiu  $at, $zero, 0x1
/* 0500 */ mul.s  $f6, $f4, $f10
/* 0504 */ lwc1   $f10, 0x40($sp)
/* 0508 */ add.s  $f4, $f8, $f6
/* 050C */ beq    $v1, $at, .L534
/* 0510 */ add.s  $f2, $f4, $f10
/* 0514 */ mtc1   $zero, $f8
/* 0518 */ nop
/* 051C */ c.lt.s $f8, $f2
/* 0520 */ nop
/* 0524 */ bc1fl  .L560
/* 0528 */ lh     $t5, 0x2E($s0)
/* 052C */ beql   $v1, $zero, .L560
/* 0530 */ lh     $t5, 0x2E($s0)
.L534:
/* 0534 */ lh     $t2, 0x2E($s0)
/* 0538 */ lbu    $t9, 0x0($a0)
/* 053C */ subu   $t3, $t2, $t9
/* 0540 */ sh     $t3, 0x2E($s0)
/* 0544 */ lh     $t4, 0x2E($s0)
/* 0548 */ bgezl  $t4, .L590
/* 054C */ lbu    $t2, 0x29($s0)
/* 0550 */ sh     $zero, 0x2E($s0)
/* 0554 */ b      .L58C
/* 0558 */ sb     $zero, 0x29($s0)
/* 055C */ lh     $t5, 0x2E($s0)
.L560:
/* 0560 */ lbu    $t6, 0x0($a0)
/* 0564 */ addiu  $t0, $zero, 0x3C
/* 0568 */ addiu  $t1, $zero, 0x1
/* 056C */ addu   $t7, $t5, $t6
/* 0570 */ sh     $t7, 0x2E($s0)
/* 0574 */ lh     $t8, 0x2E($s0)
/* 0578 */ slti   $at, $t8, 0x3D
/* 057C */ bnel   $at, $zero, .L590
/* 0580 */ lbu    $t2, 0x29($s0)
/* 0584 */ sh     $t0, 0x2E($s0)
/* 0588 */ sb     $t1, 0x29($s0)
.L58C:
/* 058C */ lbu    $t2, 0x29($s0)
.L590:
/* 0590 */ addiu  $t4, $zero, 0x1
/* 0594 */ bnel   $t2, $zero, .L5B0
/* 0598 */ sb     $t4, 0x28($s0)
/* 059C */ lbu    $t9, 0x4D($s0)
/* 05A0 */ andi   $t3, $t9, 0x3
/* 05A4 */ b      .L5B0
/* 05A8 */ sb     $t3, 0x28($s0)
/* 05AC */ sb     $t4, 0x28($s0)
.L5B0:
/* 05B0 */ lw     $t9, GOT_func_800147EC($gp)
/* 05B4 */ lw     $t5, 0x6C($sp)
/* 05B8 */ jalr   $t9
/* 05BC */ lh     $a0, 0x1E($t5)
/* 05C0 */ beqz   $v0, .L5CC
/* 05C4 */ lw     $gp, 0x28($sp)
/* 05C8 */ sb     $zero, 0x28($s0)
.L5CC:
/* 05CC */ lb     $t6, 0x2B($s0)
/* 05D0 */ bnel   $t6, $zero, .L5E0
/* 05D4 */ lw     $a1, 0x34($sp)
/* 05D8 */ sh     $zero, 0x2C($s0)
/* 05DC */ lw     $a1, 0x34($sp)
.L5E0:
/* 05E0 */ beql   $a1, $zero, .L908
/* 05E4 */ lbu    $t6, 0x28($s0)
/* 05E8 */ lb     $t7, 0x2B($s0)
/* 05EC */ bnel   $t7, $zero, .L908
/* 05F0 */ lbu    $t6, 0x28($s0)
/* 05F4 */ lbu    $t8, 0x28($s0)
/* 05F8 */ beql   $t8, $zero, .L908
/* 05FC */ lbu    $t6, 0x28($s0)
/* 0600 */ lb     $t0, 0x2A($s0)
/* 0604 */ lw     $a2, 0x70($sp)
/* 0608 */ lui    $at, 0x40A0
/* 060C */ mtc1   $t0, $f6
/* 0610 */ mtc1   $at, $f10
/* 0614 */ lwc1   $f8, 0x10($a1)
/* 0618 */ cvt.s.w $f4, $f6
/* 061C */ lwc1   $f6, 0x10($a2)
/* 0620 */ lui    $at, 0x41C8
/* 0624 */ sub.s  $f0, $f8, $f6
/* 0628 */ add.s  $f16, $f4, $f10
/* 062C */ c.lt.s $f0, $f16
/* 0630 */ nop
/* 0634 */ bc1fl  .L908
/* 0638 */ lbu    $t6, 0x28($s0)
/* 063C */ mtc1   $at, $f4
/* 0640 */ nop
/* 0644 */ add.s  $f10, $f16, $f4
/* 0648 */ neg.s  $f8, $f10
/* 064C */ c.lt.s $f8, $f0
/* 0650 */ nop
/* 0654 */ bc1fl  .L908
/* 0658 */ lbu    $t6, 0x28($s0)
/* 065C */ lwc1   $f12, 0xC($a1)
/* 0660 */ lwc1   $f6, 0xC($a2)
/* 0664 */ lwc1   $f14, 0x14($a1)
/* 0668 */ lwc1   $f4, 0x14($a2)
/* 066C */ sub.s  $f0, $f12, $f6
/* 0670 */ lui    $at, 0x427C
/* 0674 */ sub.s  $f2, $f14, $f4
/* 0678 */ mul.s  $f10, $f0, $f0
/* 067C */ lwc1   $f4, 0x64($sp)
/* 0680 */ mul.s  $f8, $f2, $f2
/* 0684 */ add.s  $f6, $f10, $f8
/* 0688 */ mul.s  $f10, $f4, $f4
/* 068C */ lwc1   $f8, 0x48($sp)
/* 0690 */ c.lt.s $f6, $f10
/* 0694 */ lwc1   $f6, 0x44($sp)
/* 0698 */ bc1fl  .L908
/* 069C */ lbu    $t6, 0x28($s0)
/* 06A0 */ mul.s  $f4, $f12, $f8
/* 06A4 */ mtc1   $zero, $f18
/* 06A8 */ mtc1   $at, $f12
/* 06AC */ mul.s  $f10, $f6, $f14
/* 06B0 */ lwc1   $f6, 0x40($sp)
/* 06B4 */ add.s  $f8, $f4, $f10
/* 06B8 */ add.s  $f2, $f8, $f6
/* 06BC */ c.lt.s $f2, $f18
/* 06C0 */ mov.s  $f0, $f2
/* 06C4 */ bc1fl  .L6D4
/* 06C8 */ c.lt.s $f12, $f0
/* 06CC */ neg.s  $f0, $f2
/* 06D0 */ c.lt.s $f12, $f0
.L6D4:
/* 06D4 */ nop
/* 06D8 */ bc1fl  .L6E8
/* 06DC */ sub.s  $f0, $f12, $f0
/* 06E0 */ mov.s  $f0, $f12
/* 06E4 */ sub.s  $f0, $f12, $f0
.L6E8:
/* 06E8 */ lbu    $t9, 0x4C($s0)
/* 06EC */ addiu  $at, $zero, 0x1
/* 06F0 */ add.s  $f4, $f0, $f0
/* 06F4 */ trunc.w.s $f10, $f4
/* 06F8 */ mfc1   $t2, $f10
/* 06FC */ bne    $t9, $at, .L740
/* 0700 */ sh     $t2, 0x2C($s0)
/* 0704 */ lw     $t3, GOT_D_8008C9B8($gp)
/* 0708 */ swc1   $f2, 0x3C($sp)
/* 070C */ swc1   $f16, 0x4C($sp)
/* 0710 */ lw     $t3, 0x0($t3)
/* 0714 */ or     $a0, $a2, $zero
/* 0718 */ lw     $t4, 0x0($t3)
/* 071C */ lw     $t9, 0x18($t4)  # D_8008C9B8[5]
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ lw     $gp, 0x28($sp)
/* 072C */ lwc1   $f2, 0x3C($sp)
/* 0730 */ lwc1   $f16, 0x4C($sp)
/* 0734 */ sb     $zero, 0x4C($s0)
/* 0738 */ mtc1   $zero, $f18
/* 073C */ lw     $a1, 0x34($sp)
.L740:
/* 0740 */ c.lt.s $f2, $f16
/* 0744 */ nop
/* 0748 */ bc1fl  .L908
/* 074C */ lbu    $t6, 0x28($s0)
/* 0750 */ neg.s  $f8, $f16
/* 0754 */ lwc1   $f4, 0x48($sp)
/* 0758 */ c.lt.s $f8, $f2
/* 075C */ nop
/* 0760 */ bc1fl  .L908
/* 0764 */ lbu    $t6, 0x28($s0)
/* 0768 */ lwc1   $f6, 0x80($a1)
/* 076C */ lwc1   $f8, 0x44($sp)
/* 0770 */ lui    $at, 0x41A0
/* 0774 */ mul.s  $f10, $f6, $f4
/* 0778 */ lwc1   $f6, 0x88($a1)
/* 077C */ mul.s  $f4, $f8, $f6
/* 0780 */ lwc1   $f6, 0x40($sp)
/* 0784 */ add.s  $f8, $f10, $f4
/* 0788 */ add.s  $f0, $f8, $f6
/* 078C */ c.lt.s $f0, $f18
/* 0790 */ nop
/* 0794 */ bc1fl  .L7B0
/* 0798 */ mtc1   $at, $f4
/* 079C */ lui    $at, 0xC1A0
/* 07A0 */ mtc1   $at, $f10
/* 07A4 */ b      .L7B8
/* 07A8 */ swc1   $f10, 0x38($sp)
/* 07AC */ mtc1   $at, $f4
.L7B0:
/* 07B0 */ nop
/* 07B4 */ swc1   $f4, 0x38($sp)
.L7B8:
/* 07B8 */ lw     $t5, 0x68($a1)
/* 07BC */ or     $a0, $a1, $zero
/* 07C0 */ lw     $t6, 0x0($t5)
/* 07C4 */ lw     $t9, 0xCC($t6)
/* 07C8 */ jalr   $t9
/* 07CC */ nop
/* 07D0 */ addiu  $at, $zero, 0x1D7
/* 07D4 */ beq    $v0, $at, .L8EC
/* 07D8 */ lw     $gp, 0x28($sp)
/* 07DC */ lw     $t7, GOT_D_8008C9A4($gp)
/* 07E0 */ sw     $zero, 0x10($sp)
/* 07E4 */ sw     $zero, 0x14($sp)
/* 07E8 */ lw     $t7, 0x0($t7)
/* 07EC */ sw     $zero, 0x18($sp)
/* 07F0 */ lw     $a0, 0x70($sp)
/* 07F4 */ lw     $t8, 0x0($t7)
/* 07F8 */ addiu  $a1, $zero, 0x228
/* 07FC */ addiu  $a2, $zero, 0x7F
/* 0800 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 0804 */ or     $a3, $zero, $zero
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ lw     $gp, 0x28($sp)
/* 0814 */ or     $v1, $zero, $zero
.L818:
/* 0818 */ lw     $t9, GOT_func_80023914($gp)
/* 081C */ sw     $v1, 0x30($sp)
/* 0820 */ jalr   $t9
/* 0824 */ nop
/* 0828 */ lw     $gp, 0x28($sp)
/* 082C */ addiu  $t0, $zero, -0x1
/* 0830 */ sw     $t0, 0x10($sp)
/* 0834 */ lw     $t1, GOT_D_8008C9C4($gp)
/* 0838 */ sw     $zero, 0x14($sp)
/* 083C */ or     $a0, $v0, $zero
/* 0840 */ lw     $t1, 0x0($t1)
/* 0844 */ addiu  $a1, $zero, 0x28B
/* 0848 */ or     $a2, $zero, $zero
/* 084C */ lw     $t2, 0x0($t1)
/* 0850 */ addiu  $a3, $zero, 0x4
/* 0854 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 0858 */ jalr   $t9
/* 085C */ nop
/* 0860 */ lw     $v1, 0x30($sp)
/* 0864 */ addiu  $at, $zero, 0x4
/* 0868 */ lw     $gp, 0x28($sp)
/* 086C */ addiu  $v1, $v1, 0x1
/* 0870 */ bne    $v1, $at, .L818
/* 0874 */ nop
/* 0878 */ lwc1   $f0, 0x38($sp)
/* 087C */ lwc1   $f6, 0x48($sp)
/* 0880 */ lw     $t3, 0x34($sp)
/* 0884 */ lbu    $v1, 0x4E($s0)
/* 0888 */ mul.s  $f10, $f6, $f0
/* 088C */ lwc1   $f8, 0xC($t3)
/* 0890 */ lui    $a1, 0x6
/* 0894 */ addiu  $at, $zero, 0x1
/* 0898 */ ori    $a1, $a1, 0x3
/* 089C */ add.s  $f4, $f8, $f10
/* 08A0 */ swc1   $f4, 0x40($s0)
/* 08A4 */ lwc1   $f8, 0x44($sp)
/* 08A8 */ lw     $t4, 0x34($sp)
/* 08AC */ mul.s  $f10, $f8, $f0
/* 08B0 */ lwc1   $f6, 0x14($t4)
/* 08B4 */ add.s  $f4, $f6, $f10
/* 08B8 */ beqz   $v1, .L8C8
/* 08BC */ swc1   $f4, 0x48($s0)
/* 08C0 */ bnel   $v1, $at, .L8E4
/* 08C4 */ addiu  $t5, $zero, 0x14
.L8C8:
/* 08C8 */ lw     $t9, GOT_func_8003168C($gp)
/* 08CC */ lw     $a0, 0x34($sp)
/* 08D0 */ addiu  $a2, $s0, 0x34
/* 08D4 */ jalr   $t9
/* 08D8 */ or     $a3, $zero, $zero
/* 08DC */ lw     $gp, 0x28($sp)
/* 08E0 */ addiu  $t5, $zero, 0x14
.L8E4:
/* 08E4 */ b      .L904
/* 08E8 */ sb     $t5, 0x2B($s0)
.L8EC:
/* 08EC */ lw     $t9, GOT_func_80014670($gp)
/* 08F0 */ addiu  $a0, $zero, 0x468
/* 08F4 */ addiu  $a1, $zero, 0x1
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ lw     $gp, 0x28($sp)
.L904:
/* 0904 */ lbu    $t6, 0x28($s0)
.L908:
/* 0908 */ mtc1   $zero, $f18
/* 090C */ lw     $a2, 0x70($sp)
/* 0910 */ bnel   $t6, $zero, .L958
/* 0914 */ lui    $at, 0x3F80
/* 0918 */ lbu    $t7, 0x4C($s0)
/* 091C */ addiu  $at, $zero, 0x1
/* 0920 */ bnel   $t7, $at, .L958
/* 0924 */ lui    $at, 0x3F80
/* 0928 */ lw     $t8, GOT_D_8008C9B8($gp)
/* 092C */ or     $a0, $a2, $zero
/* 0930 */ lw     $t8, 0x0($t8)
/* 0934 */ lw     $t0, 0x0($t8)
/* 0938 */ lw     $t9, 0x18($t0)  # D_8008C9B8[5]
/* 093C */ jalr   $t9
/* 0940 */ nop
/* 0944 */ lw     $gp, 0x28($sp)
/* 0948 */ sb     $zero, 0x4C($s0)
/* 094C */ mtc1   $zero, $f18
/* 0950 */ lw     $a2, 0x70($sp)
/* 0954 */ lui    $at, 0x3F80
.L958:
/* 0958 */ swc1   $f18, 0x8($s0)
/* 095C */ swc1   $f18, 0x10($s0)
/* 0960 */ swc1   $f18, 0x18($s0)
/* 0964 */ swc1   $f18, 0xC($s0)
/* 0968 */ swc1   $f18, 0x14($s0)
/* 096C */ mtc1   $at, $f2
/* 0970 */ lwc1   $f8, 0x64($sp)
/* 0974 */ lw     $at, GOT_ro($gp)
/* 0978 */ addiu  $t1, $zero, 0x8
/* 097C */ sb     $t1, 0x2A($s0)
/* 0980 */ swc1   $f8, 0x1C($s0)
/* 0984 */ lwc1   $f6, %lo(ro_8)($at)
/* 0988 */ lw     $at, GOT_D_8008C958($gp)
/* 098C */ lwc1   $f8, 0x98($a2)
/* 0990 */ lwc1   $f10, 0x0($at)
/* 0994 */ mul.s  $f4, $f6, $f10
/* 0998 */ add.s  $f6, $f8, $f4
/* 099C */ swc1   $f6, 0x98($a2)
/* 09A0 */ lwc1   $f0, 0x98($a2)
/* 09A4 */ c.lt.s $f2, $f0
/* 09A8 */ nop
/* 09AC */ bc1fl  .L9C0
/* 09B0 */ lw     $ra, 0x2C($sp)
/* 09B4 */ sub.s  $f10, $f0, $f2
/* 09B8 */ swc1   $f10, 0x98($a2)
/* 09BC */ lw     $ra, 0x2C($sp)
.L9C0:
/* 09C0 */ lw     $s0, 0x24($sp)
/* 09C4 */ addiu  $sp, $sp, 0x70
/* 09C8 */ jr     $ra
/* 09CC */ nop

# export 2
glabel DFSH_LaserBeam_update
/* 09D0 */ sw     $a0, 0x0($sp)
/* 09D4 */ jr     $ra
/* 09D8 */ nop

# export 3
glabel DFSH_LaserBeam_print
/* 09DC */ lui    $gp, 0x0
/* 09E0 */ ori    $gp, $gp, 0x0
/* 09E4 */ nop
/* 09E8 */ addiu  $sp, $sp, -0x70
/* 09EC */ sw     $s2, 0x2C($sp)
/* 09F0 */ sw     $s0, 0x24($sp)
/* 09F4 */ or     $s0, $a0, $zero
/* 09F8 */ or     $s2, $a1, $zero
/* 09FC */ sw     $ra, 0x34($sp)
/* 0A00 */ sw     $gp, 0x30($sp)
/* 0A04 */ sw     $s1, 0x28($sp)
/* 0A08 */ sw     $a2, 0x78($sp)
/* 0A0C */ sw     $a3, 0x7C($sp)
/* 0A10 */ lw     $s1, 0xB8($s0)
/* 0A14 */ lbu    $t6, 0x28($s1)
/* 0A18 */ beql   $t6, $zero, .LC9C
/* 0A1C */ lw     $ra, 0x34($sp)
/* 0A20 */ lwc1   $f4, 0xC($s0)
/* 0A24 */ mtc1   $zero, $f16
/* 0A28 */ or     $a0, $s2, $zero
/* 0A2C */ swc1   $f4, 0x50($sp)
/* 0A30 */ lwc1   $f6, 0x10($s0)
/* 0A34 */ lw     $a1, 0x78($sp)
/* 0A38 */ addiu  $a2, $sp, 0x44
/* 0A3C */ swc1   $f6, 0x54($sp)
/* 0A40 */ lwc1   $f8, 0x14($s0)
/* 0A44 */ lui    $a3, 0x3F80
/* 0A48 */ swc1   $f8, 0x58($sp)
/* 0A4C */ lh     $t7, 0x0($s0)
/* 0A50 */ sh     $t7, 0x44($sp)
/* 0A54 */ lh     $t8, 0x2($s0)
/* 0A58 */ sh     $t8, 0x46($sp)
/* 0A5C */ lh     $t9, 0x4($s0)
/* 0A60 */ sh     $t9, 0x48($sp)
/* 0A64 */ lw     $t9, GOT_func_800032C4($gp)
/* 0A68 */ lwc1   $f10, 0x20($s1)
/* 0A6C */ sw     $zero, 0x14($sp)
/* 0A70 */ swc1   $f16, 0x10($sp)
/* 0A74 */ jalr   $t9
/* 0A78 */ swc1   $f10, 0x4C($sp)
/* 0A7C */ lui    $at, 0x4100
/* 0A80 */ mtc1   $at, $f4
/* 0A84 */ lwc1   $f18, 0x98($s0)
/* 0A88 */ lui    $at, 0x4780
/* 0A8C */ mtc1   $at, $f8
/* 0A90 */ mul.s  $f6, $f18, $f4
/* 0A94 */ lw     $gp, 0x30($sp)
/* 0A98 */ addiu  $t5, $zero, 0xFF
/* 0A9C */ sw     $t5, 0x10($sp)
/* 0AA0 */ lw     $t9, GOT_func_80041328($gp)
/* 0AA4 */ or     $a0, $s2, $zero
/* 0AA8 */ addiu  $a1, $zero, 0xFF
/* 0AAC */ mul.s  $f10, $f6, $f8
/* 0AB0 */ addiu  $a2, $zero, 0xFF
/* 0AB4 */ addiu  $a3, $zero, 0xFF
/* 0AB8 */ trunc.w.s $f16, $f10
/* 0ABC */ mfc1   $t4, $f16
/* 0AC0 */ jalr   $t9
/* 0AC4 */ sw     $t4, 0x40($sp)
/* 0AC8 */ lw     $gp, 0x30($sp)
/* 0ACC */ lw     $t6, 0x40($sp)
/* 0AD0 */ lw     $a1, 0x0($s1)
/* 0AD4 */ lw     $t9, GOT_func_8003E18C($gp)
/* 0AD8 */ lui    $a3, 0x8000
/* 0ADC */ addiu  $t7, $zero, 0x1
/* 0AE0 */ sw     $t7, 0x18($sp)
/* 0AE4 */ ori    $a3, $a3, 0x7
/* 0AE8 */ sw     $zero, 0x14($sp)
/* 0AEC */ or     $a0, $s2, $zero
/* 0AF0 */ or     $a2, $zero, $zero
/* 0AF4 */ jalr   $t9
/* 0AF8 */ sw     $t6, 0x10($sp)
/* 0AFC */ lw     $gp, 0x30($sp)
/* 0B00 */ lw     $t8, 0x7C($sp)
/* 0B04 */ lw     $s0, 0x80($sp)
/* 0B08 */ lw     $t9, GOT_bcopy($gp)
/* 0B0C */ lw     $a0, GOT_data($gp)
/* 0B10 */ lw     $v0, 0x0($t8)
/* 0B14 */ lw     $a1, 0x0($s0)
/* 0B18 */ addiu  $a2, $zero, 0x40
/* 0B1C */ addiu  $a0, $a0, %lo(data_8)
/* 0B20 */ jalr   $t9
/* 0B24 */ sw     $v0, 0x6C($sp)
/* 0B28 */ lw     $gp, 0x30($sp)
/* 0B2C */ lw     $a3, 0x0($s2)
/* 0B30 */ lui    $t3, 0x100
/* 0B34 */ ori    $t3, $t3, 0x4008
/* 0B38 */ addiu  $t9, $a3, 0x8
/* 0B3C */ sw     $t9, 0x0($s2)
/* 0B40 */ sw     $t3, 0x0($a3)
/* 0B44 */ lw     $t4, 0x7C($sp)
/* 0B48 */ lui    $at, 0x8000
/* 0B4C */ lw     $t5, 0x0($t4)
/* 0B50 */ addu   $t6, $t5, $at
/* 0B54 */ sw     $t6, 0x4($a3)
/* 0B58 */ lw     $t9, GOT_func_800418E8($gp)
/* 0B5C */ or     $a0, $s2, $zero
/* 0B60 */ lw     $a1, 0x0($s0)
/* 0B64 */ jalr   $t9
/* 0B68 */ addiu  $a2, $zero, 0x2
/* 0B6C */ lw     $t7, 0x0($s0)
/* 0B70 */ lw     $v0, 0x6C($sp)
/* 0B74 */ lw     $gp, 0x30($sp)
/* 0B78 */ addiu  $t8, $t7, 0x40
/* 0B7C */ sw     $t8, 0x0($s0)
/* 0B80 */ lwc1   $f6, 0x10($s1)
/* 0B84 */ lwc1   $f18, 0x8($s1)
/* 0B88 */ lwc1   $f10, 0x18($s1)
/* 0B8C */ trunc.w.s $f8, $f6
/* 0B90 */ lwc1   $f6, 0x14($s1)
/* 0B94 */ addiu  $v1, $zero, 0xFF
/* 0B98 */ trunc.w.s $f4, $f18
/* 0B9C */ mfc1   $a1, $f8
/* 0BA0 */ lwc1   $f18, 0xC($s1)
/* 0BA4 */ trunc.w.s $f16, $f10
/* 0BA8 */ mfc1   $a0, $f4
/* 0BAC */ lwc1   $f10, 0x1C($s1)
/* 0BB0 */ sll    $t6, $a1, 16
/* 0BB4 */ sra    $a1, $t6, 16
/* 0BB8 */ sh     $a0, 0x0($v0)
/* 0BBC */ lb     $t6, 0x2A($s1)
/* 0BC0 */ mfc1   $t3, $f16
/* 0BC4 */ sb     $v1, 0xF($v0)
/* 0BC8 */ addu   $t7, $a1, $t6
/* 0BCC */ sh     $t7, 0x2($v0)
/* 0BD0 */ sb     $v1, 0xE($v0)
/* 0BD4 */ sb     $v1, 0xD($v0)
/* 0BD8 */ sb     $v1, 0xC($v0)
/* 0BDC */ sh     $zero, 0xA($v0)
/* 0BE0 */ sh     $zero, 0x8($v0)
/* 0BE4 */ sh     $a0, 0x10($v0)
/* 0BE8 */ sh     $t3, 0x4($v0)
/* 0BEC */ lb     $t8, 0x2A($s1)
/* 0BF0 */ trunc.w.s $f4, $f18
/* 0BF4 */ addiu  $t2, $zero, 0x400
/* 0BF8 */ subu   $t9, $a1, $t8
/* 0BFC */ sh     $t9, 0x12($v0)
/* 0C00 */ mfc1   $a3, $f4
/* 0C04 */ sb     $v1, 0x1F($v0)
/* 0C08 */ sb     $v1, 0x1E($v0)
/* 0C0C */ sb     $v1, 0x1D($v0)
/* 0C10 */ sb     $v1, 0x1C($v0)
/* 0C14 */ sh     $t2, 0x1A($v0)
/* 0C18 */ sh     $zero, 0x18($v0)
/* 0C1C */ sh     $t3, 0x14($v0)
/* 0C20 */ sh     $a3, 0x20($v0)
/* 0C24 */ lb     $t3, 0x2A($s1)
/* 0C28 */ trunc.w.s $f8, $f6
/* 0C2C */ addiu  $a0, $zero, 0x1400
/* 0C30 */ sb     $v1, 0x2F($v0)
/* 0C34 */ trunc.w.s $f16, $f10
/* 0C38 */ mfc1   $t0, $f8
/* 0C3C */ sb     $v1, 0x2E($v0)
/* 0C40 */ sb     $v1, 0x2D($v0)
/* 0C44 */ mfc1   $t1, $f16
/* 0C48 */ addu   $t4, $t0, $t3
/* 0C4C */ sh     $t4, 0x22($v0)
/* 0C50 */ sb     $v1, 0x2C($v0)
/* 0C54 */ sh     $a0, 0x28($v0)
/* 0C58 */ sh     $zero, 0x2A($v0)
/* 0C5C */ sh     $a3, 0x30($v0)
/* 0C60 */ sh     $t1, 0x24($v0)
/* 0C64 */ lb     $t5, 0x2A($s1)
/* 0C68 */ sb     $v1, 0x3F($v0)
/* 0C6C */ sb     $v1, 0x3E($v0)
/* 0C70 */ subu   $t6, $t0, $t5
/* 0C74 */ sh     $t6, 0x32($v0)
/* 0C78 */ sb     $v1, 0x3D($v0)
/* 0C7C */ sb     $v1, 0x3C($v0)
/* 0C80 */ sh     $t2, 0x3A($v0)
/* 0C84 */ sh     $a0, 0x38($v0)
/* 0C88 */ sh     $t1, 0x34($v0)
/* 0C8C */ lw     $t7, 0x7C($sp)
/* 0C90 */ addiu  $v0, $v0, 0x40
/* 0C94 */ sw     $v0, 0x0($t7)
/* 0C98 */ lw     $ra, 0x34($sp)
.LC9C:
/* 0C9C */ lw     $s0, 0x24($sp)
/* 0CA0 */ lw     $s1, 0x28($sp)
/* 0CA4 */ lw     $s2, 0x2C($sp)
/* 0CA8 */ jr     $ra
/* 0CAC */ addiu  $sp, $sp, 0x70

# export 4
glabel DFSH_LaserBeam_free
/* 0CB0 */ lui    $gp, 0x0
/* 0CB4 */ ori    $gp, $gp, 0x0
/* 0CB8 */ nop
/* 0CBC */ addiu  $sp, $sp, -0x28
/* 0CC0 */ sw     $ra, 0x1C($sp)
/* 0CC4 */ sw     $gp, 0x18($sp)
/* 0CC8 */ sw     $a1, 0x2C($sp)
/* 0CCC */ or     $a2, $a0, $zero
/* 0CD0 */ lw     $t6, 0xB8($a2)
/* 0CD4 */ sw     $t6, 0x24($sp)
/* 0CD8 */ lw     $a1, 0x4($t6)
/* 0CDC */ beqz   $a1, .LD0C
/* 0CE0 */ nop
/* 0CE4 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 0CE8 */ sw     $a2, 0x28($sp)
/* 0CEC */ or     $a0, $a1, $zero
/* 0CF0 */ lw     $t8, 0x0($t8)
/* 0CF4 */ lw     $t9, 0x0($t8)
/* 0CF8 */ lw     $t9, 0x1C($t9)  # D_8008C9A4[6]
/* 0CFC */ jalr   $t9
/* 0D00 */ nop
/* 0D04 */ lw     $gp, 0x18($sp)
/* 0D08 */ lw     $a2, 0x28($sp)
.LD0C:
/* 0D0C */ lw     $t0, GOT_D_8008C9B8($gp)
/* 0D10 */ or     $a0, $a2, $zero
/* 0D14 */ lw     $t0, 0x0($t0)
/* 0D18 */ lw     $t1, 0x0($t0)
/* 0D1C */ lw     $t9, 0x18($t1)  # D_8008C9B8[5]
/* 0D20 */ jalr   $t9
/* 0D24 */ nop
/* 0D28 */ lw     $gp, 0x18($sp)
/* 0D2C */ lw     $t9, GOT_dllFree($gp)
/* 0D30 */ lw     $a0, GOT_data($gp)
/* 0D34 */ jalr   $t9
/* 0D38 */ lw     $a0, %lo(data_0)($a0)
/* 0D3C */ lw     $t2, 0x24($sp)
/* 0D40 */ lw     $gp, 0x18($sp)
/* 0D44 */ lw     $a0, 0x0($t2)
/* 0D48 */ beql   $a0, $zero, .LD64
/* 0D4C */ lw     $t3, 0x24($sp)
/* 0D50 */ lw     $t9, GOT_func_8003DA40($gp)
/* 0D54 */ jalr   $t9
/* 0D58 */ nop
/* 0D5C */ lw     $gp, 0x18($sp)
/* 0D60 */ lw     $t3, 0x24($sp)
.LD64:
/* 0D64 */ sw     $zero, 0x0($t3)
/* 0D68 */ lw     $ra, 0x1C($sp)
/* 0D6C */ jr     $ra
/* 0D70 */ addiu  $sp, $sp, 0x28

# export 5
glabel DFSH_LaserBeam_getModelFlags
/* 0D74 */ sw     $a0, 0x0($sp)
/* 0D78 */ or     $v0, $zero, $zero
/* 0D7C */ jr     $ra
/* 0D80 */ nop

# export 6
glabel DFSH_LaserBeam_getStateSize
/* 0D84 */ sw     $a0, 0x0($sp)
/* 0D88 */ sw     $a1, 0x4($sp)
/* 0D8C */ addiu  $v0, $zero, 0x50
/* 0D90 */ jr     $ra
/* 0D94 */ nop
/* 0D98 */ nop
/* 0D9C */ nop

dll_rodata
ro_0:
    .word 0x3B2A64C3  # 0.0026f
ro_4:
    .word 0x3D54FDF4  # 0.052f
ro_8:
    .word 0x3D23D70A  # 0.04f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
data_8:
    .word 0x40000103  # 2.00006f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40000302  # 2.00018f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
