# DLL 651 (id 0x81BA): DFP_LaserBeam (objects: DFP_LaserBeam)
# text 0xB90, rodata 0x10, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFP_LaserBeam_ctor
dll_dtor   DFP_LaserBeam_dtor
dll_export DFP_LaserBeam_setup  # 0
dll_export DFP_LaserBeam_control  # 1
dll_export DFP_LaserBeam_update  # 2
dll_export DFP_LaserBeam_print  # 3
dll_export DFP_LaserBeam_free  # 4
dll_export DFP_LaserBeam_getModelFlags  # 5
dll_export DFP_LaserBeam_getStateSize  # 6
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
got_import func_80041328, 0x40
got_import func_800032C4, 0x44
got_import func_8003E18C, 0x48
got_import bcopy, 0x4C
got_import func_800418E8, 0x50
got_import dllFree, 0x54
got_import func_8003DA40, 0x58
dll_gp_relocs
    .word DFP_LaserBeam_setup
    .word DFP_LaserBeam_control
    .word DFP_LaserBeam_print
    .word DFP_LaserBeam_free
dll_data_relocs
dll_got_end

dll_text

glabel DFP_LaserBeam_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_LaserBeam_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_LaserBeam_setup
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
glabel DFP_LaserBeam_control
/* 0108 */ lui    $gp, 0x0
/* 010C */ ori    $gp, $gp, 0x0
/* 0110 */ nop
/* 0114 */ addiu  $sp, $sp, -0x70
/* 0118 */ sw     $ra, 0x2C($sp)
/* 011C */ sw     $gp, 0x28($sp)
/* 0120 */ or     $a1, $a0, $zero
/* 0124 */ lw     $v1, 0xB8($a1)
/* 0128 */ lw     $t7, GOT_D_8008C950($gp)
/* 012C */ lw     $v0, 0x4C($a1)
/* 0130 */ lh     $t6, 0x30($v1)
/* 0134 */ lbu    $t7, 0x0($t7)
/* 0138 */ subu   $t8, $t6, $t7
/* 013C */ sh     $t8, 0x30($v1)
/* 0140 */ lw     $t9, GOT_func_800147EC($gp)
/* 0144 */ lh     $a0, 0x1E($v0)
/* 0148 */ sw     $a1, 0x70($sp)
/* 014C */ sw     $v1, 0x68($sp)
/* 0150 */ jalr   $t9
/* 0154 */ sw     $v0, 0x6C($sp)
/* 0158 */ lw     $gp, 0x28($sp)
/* 015C */ bnez   $v0, .L39C
/* 0160 */ lw     $v1, 0x68($sp)
/* 0164 */ lh     $v0, 0x30($v1)
/* 0168 */ bgezl  $v0, .L1A4
/* 016C */ lh     $t2, 0x32($v1)
/* 0170 */ lbu    $t9, 0x29($v1)
/* 0174 */ addiu  $t0, $zero, 0x190
/* 0178 */ addiu  $t1, $zero, 0x113
/* 017C */ bnel   $t9, $zero, .L198
/* 0180 */ sh     $t1, 0x30($v1)
/* 0184 */ mtc1   $zero, $f4
/* 0188 */ sh     $t0, 0x30($v1)
/* 018C */ b      .L198
/* 0190 */ swc1   $f4, 0x20($v1)
/* 0194 */ sh     $t1, 0x30($v1)
.L198:
/* 0198 */ b      .L39C
/* 019C */ sb     $zero, 0x4D($v1)
/* 01A0 */ lh     $t2, 0x32($v1)
.L1A4:
/* 01A4 */ slt    $at, $v0, $t2
/* 01A8 */ beql   $at, $zero, .L3A0
/* 01AC */ lbu    $t0, 0x28($v1)
/* 01B0 */ lbu    $t3, 0x4D($v1)
/* 01B4 */ bnel   $t3, $zero, .L25C
/* 01B8 */ lh     $v0, 0x30($v1)
/* 01BC */ lw     $t4, 0x4($v1)
/* 01C0 */ bnez   $t4, .L208
/* 01C4 */ nop
/* 01C8 */ lw     $t5, GOT_D_8008C9A4($gp)
/* 01CC */ sw     $zero, 0x10($sp)
/* 01D0 */ sw     $zero, 0x14($sp)
/* 01D4 */ lw     $t5, 0x0($t5)
/* 01D8 */ sw     $zero, 0x18($sp)
/* 01DC */ sw     $v1, 0x68($sp)
/* 01E0 */ lw     $t6, 0x0($t5)
/* 01E4 */ lw     $a0, 0x70($sp)
/* 01E8 */ addiu  $a1, $zero, 0x2BC
/* 01EC */ lw     $t9, 0xC($t6)  # D_8008C9A4[2]
/* 01F0 */ addiu  $a2, $zero, 0x7F
/* 01F4 */ addiu  $a3, $v1, 0x4
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x28($sp)
/* 0204 */ lw     $v1, 0x68($sp)
.L208:
/* 0208 */ lw     $v0, GOT_data($gp)
/* 020C */ addiu  $t7, $zero, 0x1
/* 0210 */ sb     $t7, 0x4D($v1)
/* 0214 */ lw     $v0, %lo(data_0)($v0)
/* 0218 */ addiu  $t8, $zero, -0x1
/* 021C */ beql   $v0, $zero, .L25C
/* 0220 */ lh     $v0, 0x30($v1)
/* 0224 */ sw     $t8, 0x10($sp)
/* 0228 */ sw     $zero, 0x14($sp)
/* 022C */ sw     $v1, 0x68($sp)
/* 0230 */ lw     $t0, 0x0($v0)
/* 0234 */ lui    $a3, 0x1
/* 0238 */ ori    $a3, $a3, 0x4
/* 023C */ lw     $t9, 0x4($t0)
/* 0240 */ lw     $a0, 0x70($sp)
/* 0244 */ addiu  $a1, $zero, 0xE
/* 0248 */ jalr   $t9
/* 024C */ or     $a2, $zero, $zero
/* 0250 */ lw     $gp, 0x28($sp)
/* 0254 */ lw     $v1, 0x68($sp)
/* 0258 */ lh     $v0, 0x30($v1)
.L25C:
/* 025C */ slti   $at, $v0, 0x28
/* 0260 */ beql   $at, $zero, .L2F8
/* 0264 */ slti   $at, $v0, 0x8C
/* 0268 */ lw     $a0, 0x4($v1)
/* 026C */ beql   $a0, $zero, .L2B0
/* 0270 */ lwc1   $f0, 0x20($v1)
/* 0274 */ lbu    $t1, 0x29($v1)
/* 0278 */ addiu  $at, $zero, 0x1
/* 027C */ bnel   $t1, $at, .L2B0
/* 0280 */ lwc1   $f0, 0x20($v1)
/* 0284 */ lw     $t2, GOT_D_8008C9A4($gp)
/* 0288 */ sw     $v1, 0x68($sp)
/* 028C */ lw     $t2, 0x0($t2)
/* 0290 */ lw     $t3, 0x0($t2)
/* 0294 */ lw     $t9, 0x1C($t3)  # D_8008C9A4[6]
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $v1, 0x68($sp)
/* 02A4 */ lw     $gp, 0x28($sp)
/* 02A8 */ sw     $zero, 0x4($v1)
/* 02AC */ lwc1   $f0, 0x20($v1)
.L2B0:
/* 02B0 */ mtc1   $zero, $f6
/* 02B4 */ nop
/* 02B8 */ c.le.s $f6, $f0
/* 02BC */ nop
/* 02C0 */ bc1fl  .L3A0
/* 02C4 */ lbu    $t0, 0x28($v1)
/* 02C8 */ lbu    $t4, 0x29($v1)
/* 02CC */ bnel   $t4, $zero, .L3A0
/* 02D0 */ lbu    $t0, 0x28($v1)
/* 02D4 */ lw     $at, GOT_ro($gp)
/* 02D8 */ lwc1   $f8, %lo(ro_0)($at)
/* 02DC */ lw     $at, GOT_D_8008C958($gp)
/* 02E0 */ lwc1   $f10, 0x0($at)
/* 02E4 */ mul.s  $f18, $f8, $f10
/* 02E8 */ sub.s  $f4, $f0, $f18
/* 02EC */ b      .L39C
/* 02F0 */ swc1   $f4, 0x20($v1)
/* 02F4 */ slti   $at, $v0, 0x8C
.L2F8:
/* 02F8 */ beql   $at, $zero, .L368
/* 02FC */ lui    $at, 0x3F80
/* 0300 */ lbu    $t5, 0x4D($v1)
/* 0304 */ addiu  $at, $zero, 0x1
/* 0308 */ bnel   $t5, $at, .L3A0
/* 030C */ lbu    $t0, 0x28($v1)
/* 0310 */ lw     $v0, GOT_data($gp)
/* 0314 */ addiu  $t6, $zero, 0x2
/* 0318 */ sb     $t6, 0x4D($v1)
/* 031C */ lw     $v0, %lo(data_0)($v0)
/* 0320 */ addiu  $t7, $zero, -0x1
/* 0324 */ beql   $v0, $zero, .L3A0
/* 0328 */ lbu    $t0, 0x28($v1)
/* 032C */ sw     $t7, 0x10($sp)
/* 0330 */ sw     $zero, 0x14($sp)
/* 0334 */ sw     $v1, 0x68($sp)
/* 0338 */ lw     $t8, 0x0($v0)
/* 033C */ lui    $a3, 0x1
/* 0340 */ ori    $a3, $a3, 0x4
/* 0344 */ lw     $t9, 0x4($t8)
/* 0348 */ lw     $a0, 0x70($sp)
/* 034C */ addiu  $a1, $zero, 0xE
/* 0350 */ jalr   $t9
/* 0354 */ or     $a2, $zero, $zero
/* 0358 */ lw     $gp, 0x28($sp)
/* 035C */ b      .L39C
/* 0360 */ lw     $v1, 0x68($sp)
/* 0364 */ lui    $at, 0x3F80
.L368:
/* 0368 */ mtc1   $at, $f6
/* 036C */ lwc1   $f0, 0x20($v1)
/* 0370 */ c.le.s $f0, $f6
/* 0374 */ nop
/* 0378 */ bc1fl  .L3A0
/* 037C */ lbu    $t0, 0x28($v1)
/* 0380 */ lw     $at, GOT_ro($gp)
/* 0384 */ lwc1   $f8, %lo(ro_4)($at)
/* 0388 */ lw     $at, GOT_D_8008C958($gp)
/* 038C */ lwc1   $f10, 0x0($at)
/* 0390 */ mul.s  $f18, $f8, $f10
/* 0394 */ add.s  $f4, $f0, $f18
/* 0398 */ swc1   $f4, 0x20($v1)
.L39C:
/* 039C */ lbu    $t0, 0x28($v1)
.L3A0:
/* 03A0 */ beql   $t0, $zero, .L3F4
/* 03A4 */ lw     $t7, 0x6C($sp)
/* 03A8 */ lw     $a0, 0x4($v1)
/* 03AC */ lui    $at, 0x42FE
/* 03B0 */ beql   $a0, $zero, .L3F4
/* 03B4 */ lw     $t7, 0x6C($sp)
/* 03B8 */ lwc1   $f6, 0x20($v1)
/* 03BC */ mtc1   $at, $f8
/* 03C0 */ lw     $t5, GOT_D_8008C9A4($gp)
/* 03C4 */ sw     $v1, 0x68($sp)
/* 03C8 */ mul.s  $f10, $f6, $f8
/* 03CC */ lw     $t5, 0x0($t5)
/* 03D0 */ lw     $t6, 0x0($t5)
/* 03D4 */ trunc.w.s $f18, $f10
/* 03D8 */ lw     $t9, 0x14($t6)  # D_8008C9A4[4]
/* 03DC */ mfc1   $t3, $f18
/* 03E0 */ jalr   $t9
/* 03E4 */ andi   $a1, $t3, 0xFF
/* 03E8 */ lw     $gp, 0x28($sp)
/* 03EC */ lw     $v1, 0x68($sp)
/* 03F0 */ lw     $t7, 0x6C($sp)
.L3F4:
/* 03F4 */ lw     $t0, 0x70($sp)
/* 03F8 */ lw     $t9, GOT_func_80016144($gp)
/* 03FC */ lh     $t8, 0x1A($t7)
/* 0400 */ mtc1   $t8, $f4
/* 0404 */ nop
/* 0408 */ cvt.s.w $f6, $f4
/* 040C */ swc1   $f6, 0x64($sp)
/* 0410 */ lh     $a0, 0x0($t0)
/* 0414 */ jalr   $t9
/* 0418 */ sw     $v1, 0x68($sp)
/* 041C */ lw     $gp, 0x28($sp)
/* 0420 */ lw     $t1, 0x70($sp)
/* 0424 */ swc1   $f0, 0x48($sp)
/* 0428 */ lw     $t9, GOT_func_80016110($gp)
/* 042C */ lh     $a0, 0x0($t1)
/* 0430 */ jalr   $t9
/* 0434 */ nop
/* 0438 */ lw     $v0, 0x70($sp)
/* 043C */ swc1   $f0, 0x44($sp)
/* 0440 */ lwc1   $f10, 0x48($sp)
/* 0444 */ lwc1   $f8, 0xC($v0)
/* 0448 */ lwc1   $f4, 0x14($v0)
/* 044C */ lw     $gp, 0x28($sp)
/* 0450 */ mul.s  $f18, $f8, $f10
/* 0454 */ lw     $t9, GOT_func_80023914($gp)
/* 0458 */ mul.s  $f6, $f4, $f0
/* 045C */ add.s  $f8, $f18, $f6
/* 0460 */ neg.s  $f10, $f8
/* 0464 */ jalr   $t9
/* 0468 */ swc1   $f10, 0x40($sp)
/* 046C */ lw     $gp, 0x28($sp)
/* 0470 */ lw     $v1, 0x68($sp)
/* 0474 */ or     $a1, $v0, $zero
/* 0478 */ lw     $a2, GOT_D_8008C950($gp)
/* 047C */ lb     $t2, 0x2B($v1)
/* 0480 */ lbu    $t3, 0x0($a2)
/* 0484 */ subu   $t4, $t2, $t3
/* 0488 */ sb     $t4, 0x2B($v1)
/* 048C */ lb     $t5, 0x2B($v1)
/* 0490 */ bgezl  $t5, .L4A0
/* 0494 */ lwc1   $f4, 0xC($v0)
/* 0498 */ sb     $zero, 0x2B($v1)
/* 049C */ lwc1   $f4, 0xC($v0)
.L4A0:
/* 04A0 */ lwc1   $f18, 0x48($sp)
/* 04A4 */ lwc1   $f8, 0x44($sp)
/* 04A8 */ lwc1   $f10, 0x14($v0)
/* 04AC */ mul.s  $f6, $f4, $f18
/* 04B0 */ lbu    $a0, 0x4E($v1)
/* 04B4 */ addiu  $at, $zero, 0x1
/* 04B8 */ mul.s  $f4, $f8, $f10
/* 04BC */ lwc1   $f8, 0x40($sp)
/* 04C0 */ add.s  $f18, $f6, $f4
/* 04C4 */ beq    $a0, $at, .L4EC
/* 04C8 */ add.s  $f2, $f18, $f8
/* 04CC */ mtc1   $zero, $f10
/* 04D0 */ nop
/* 04D4 */ c.lt.s $f10, $f2
/* 04D8 */ nop
/* 04DC */ bc1fl  .L518
/* 04E0 */ lh     $t0, 0x2E($v1)
/* 04E4 */ beql   $a0, $zero, .L518
/* 04E8 */ lh     $t0, 0x2E($v1)
.L4EC:
/* 04EC */ lh     $t6, 0x2E($v1)
/* 04F0 */ lbu    $t9, 0x0($a2)
/* 04F4 */ subu   $t7, $t6, $t9
/* 04F8 */ sh     $t7, 0x2E($v1)
/* 04FC */ lh     $t8, 0x2E($v1)
/* 0500 */ bgezl  $t8, .L548
/* 0504 */ lbu    $t6, 0x29($v1)
/* 0508 */ sh     $zero, 0x2E($v1)
/* 050C */ b      .L544
/* 0510 */ sb     $zero, 0x29($v1)
/* 0514 */ lh     $t0, 0x2E($v1)
.L518:
/* 0518 */ lbu    $t1, 0x0($a2)
/* 051C */ addiu  $t4, $zero, 0x3C
/* 0520 */ addiu  $t5, $zero, 0x1
/* 0524 */ addu   $t2, $t0, $t1
/* 0528 */ sh     $t2, 0x2E($v1)
/* 052C */ lh     $t3, 0x2E($v1)
/* 0530 */ slti   $at, $t3, 0x3D
/* 0534 */ bnel   $at, $zero, .L548
/* 0538 */ lbu    $t6, 0x29($v1)
/* 053C */ sh     $t4, 0x2E($v1)
/* 0540 */ sb     $t5, 0x29($v1)
.L544:
/* 0544 */ lbu    $t6, 0x29($v1)
.L548:
/* 0548 */ addiu  $t8, $zero, 0x1
/* 054C */ bnel   $t6, $zero, .L568
/* 0550 */ sb     $t8, 0x28($v1)
/* 0554 */ lbu    $t9, 0x4D($v1)
/* 0558 */ andi   $t7, $t9, 0x3
/* 055C */ b      .L568
/* 0560 */ sb     $t7, 0x28($v1)
/* 0564 */ sb     $t8, 0x28($v1)
.L568:
/* 0568 */ lw     $t0, 0x6C($sp)
/* 056C */ lw     $t9, GOT_func_800147EC($gp)
/* 0570 */ lh     $a0, 0x1E($t0)
/* 0574 */ sw     $a1, 0x34($sp)
/* 0578 */ jalr   $t9
/* 057C */ sw     $v1, 0x68($sp)
/* 0580 */ lw     $gp, 0x28($sp)
/* 0584 */ lw     $v1, 0x68($sp)
/* 0588 */ beqz   $v0, .L594
/* 058C */ lw     $a1, 0x34($sp)
/* 0590 */ sb     $zero, 0x28($v1)
.L594:
/* 0594 */ lb     $t1, 0x2B($v1)
/* 0598 */ bnez   $t1, .L5A4
/* 059C */ nop
/* 05A0 */ sh     $zero, 0x2C($v1)
.L5A4:
/* 05A4 */ beql   $a1, $zero, .L700
/* 05A8 */ lbu    $t0, 0x28($v1)
/* 05AC */ lb     $t2, 0x2B($v1)
/* 05B0 */ bnel   $t2, $zero, .L700
/* 05B4 */ lbu    $t0, 0x28($v1)
/* 05B8 */ lbu    $t3, 0x28($v1)
/* 05BC */ beql   $t3, $zero, .L700
/* 05C0 */ lbu    $t0, 0x28($v1)
/* 05C4 */ lb     $t4, 0x2A($v1)
/* 05C8 */ lw     $a0, 0x70($sp)
/* 05CC */ lui    $at, 0x40A0
/* 05D0 */ mtc1   $t4, $f6
/* 05D4 */ mtc1   $at, $f18
/* 05D8 */ lwc1   $f8, 0x10($a1)
/* 05DC */ cvt.s.w $f4, $f6
/* 05E0 */ lwc1   $f10, 0x10($a0)
/* 05E4 */ lui    $at, 0x41C8
/* 05E8 */ sub.s  $f2, $f8, $f10
/* 05EC */ add.s  $f0, $f4, $f18
/* 05F0 */ c.lt.s $f2, $f0
/* 05F4 */ nop
/* 05F8 */ bc1fl  .L700
/* 05FC */ lbu    $t0, 0x28($v1)
/* 0600 */ mtc1   $at, $f6
/* 0604 */ nop
/* 0608 */ add.s  $f4, $f0, $f6
/* 060C */ neg.s  $f18, $f4
/* 0610 */ c.lt.s $f18, $f2
/* 0614 */ nop
/* 0618 */ bc1fl  .L700
/* 061C */ lbu    $t0, 0x28($v1)
/* 0620 */ lwc1   $f12, 0xC($a1)
/* 0624 */ lwc1   $f8, 0xC($a0)
/* 0628 */ lwc1   $f14, 0x14($a1)
/* 062C */ lwc1   $f10, 0x14($a0)
/* 0630 */ sub.s  $f0, $f12, $f8
/* 0634 */ lwc1   $f8, 0x64($sp)
/* 0638 */ lui    $at, 0x427C
/* 063C */ sub.s  $f2, $f14, $f10
/* 0640 */ mul.s  $f6, $f0, $f0
/* 0644 */ nop
/* 0648 */ mul.s  $f4, $f2, $f2
/* 064C */ add.s  $f18, $f6, $f4
/* 0650 */ mul.s  $f10, $f8, $f8
/* 0654 */ lwc1   $f8, 0x44($sp)
/* 0658 */ lwc1   $f6, 0x48($sp)
/* 065C */ c.lt.s $f18, $f10
/* 0660 */ nop
/* 0664 */ bc1f   .L6FC
/* 0668 */ nop
/* 066C */ mul.s  $f4, $f12, $f6
/* 0670 */ lwc1   $f6, 0x40($sp)
/* 0674 */ mtc1   $zero, $f16
/* 0678 */ mul.s  $f18, $f8, $f14
/* 067C */ add.s  $f10, $f4, $f18
/* 0680 */ add.s  $f2, $f10, $f6
/* 0684 */ c.lt.s $f2, $f16
/* 0688 */ mov.s  $f0, $f2
/* 068C */ bc1fl  .L69C
/* 0690 */ mtc1   $at, $f2
/* 0694 */ neg.s  $f0, $f2
/* 0698 */ mtc1   $at, $f2
.L69C:
/* 069C */ nop
/* 06A0 */ c.lt.s $f2, $f0
/* 06A4 */ nop
/* 06A8 */ bc1fl  .L6B8
/* 06AC */ sub.s  $f0, $f2, $f0
/* 06B0 */ mov.s  $f0, $f2
/* 06B4 */ sub.s  $f0, $f2, $f0
.L6B8:
/* 06B8 */ lbu    $t9, 0x4C($v1)
/* 06BC */ addiu  $at, $zero, 0x1
/* 06C0 */ add.s  $f8, $f0, $f0
/* 06C4 */ trunc.w.s $f4, $f8
/* 06C8 */ mfc1   $t6, $f4
/* 06CC */ bne    $t9, $at, .L6FC
/* 06D0 */ sh     $t6, 0x2C($v1)
/* 06D4 */ lw     $t7, GOT_D_8008C9B8($gp)
/* 06D8 */ sw     $v1, 0x68($sp)
/* 06DC */ lw     $t7, 0x0($t7)
/* 06E0 */ lw     $t8, 0x0($t7)
/* 06E4 */ lw     $t9, 0x18($t8)  # D_8008C9B8[5]
/* 06E8 */ jalr   $t9
/* 06EC */ nop
/* 06F0 */ lw     $v1, 0x68($sp)
/* 06F4 */ lw     $gp, 0x28($sp)
/* 06F8 */ sb     $zero, 0x4C($v1)
.L6FC:
/* 06FC */ lbu    $t0, 0x28($v1)
.L700:
/* 0700 */ mtc1   $zero, $f16
/* 0704 */ lw     $a0, 0x70($sp)
/* 0708 */ bnel   $t0, $zero, .L754
/* 070C */ lui    $at, 0x3F80
/* 0710 */ lbu    $t1, 0x4C($v1)
/* 0714 */ addiu  $at, $zero, 0x1
/* 0718 */ bnel   $t1, $at, .L754
/* 071C */ lui    $at, 0x3F80
/* 0720 */ lw     $t2, GOT_D_8008C9B8($gp)
/* 0724 */ sw     $v1, 0x68($sp)
/* 0728 */ lw     $t2, 0x0($t2)
/* 072C */ lw     $t3, 0x0($t2)
/* 0730 */ lw     $t9, 0x18($t3)  # D_8008C9B8[5]
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ lw     $v1, 0x68($sp)
/* 0740 */ lw     $gp, 0x28($sp)
/* 0744 */ mtc1   $zero, $f16
/* 0748 */ sb     $zero, 0x4C($v1)
/* 074C */ lw     $a0, 0x70($sp)
/* 0750 */ lui    $at, 0x3F80
.L754:
/* 0754 */ swc1   $f16, 0x8($v1)
/* 0758 */ swc1   $f16, 0x10($v1)
/* 075C */ swc1   $f16, 0x18($v1)
/* 0760 */ swc1   $f16, 0xC($v1)
/* 0764 */ swc1   $f16, 0x14($v1)
/* 0768 */ mtc1   $at, $f2
/* 076C */ lwc1   $f18, 0x64($sp)
/* 0770 */ lw     $at, GOT_ro($gp)
/* 0774 */ addiu  $t4, $zero, 0x8
/* 0778 */ sb     $t4, 0x2A($v1)
/* 077C */ swc1   $f18, 0x1C($v1)
/* 0780 */ lwc1   $f10, %lo(ro_8)($at)
/* 0784 */ lw     $at, GOT_D_8008C958($gp)
/* 0788 */ lwc1   $f4, 0x98($a0)
/* 078C */ lwc1   $f6, 0x0($at)
/* 0790 */ mul.s  $f8, $f10, $f6
/* 0794 */ add.s  $f18, $f4, $f8
/* 0798 */ swc1   $f18, 0x98($a0)
/* 079C */ lwc1   $f0, 0x98($a0)
/* 07A0 */ c.lt.s $f2, $f0
/* 07A4 */ nop
/* 07A8 */ bc1fl  .L7BC
/* 07AC */ lw     $ra, 0x2C($sp)
/* 07B0 */ sub.s  $f10, $f0, $f2
/* 07B4 */ swc1   $f10, 0x98($a0)
/* 07B8 */ lw     $ra, 0x2C($sp)
.L7BC:
/* 07BC */ addiu  $sp, $sp, 0x70
/* 07C0 */ jr     $ra
/* 07C4 */ nop

# export 2
glabel DFP_LaserBeam_update
/* 07C8 */ sw     $a0, 0x0($sp)
/* 07CC */ jr     $ra
/* 07D0 */ nop

# export 3
glabel DFP_LaserBeam_print
/* 07D4 */ lui    $gp, 0x0
/* 07D8 */ ori    $gp, $gp, 0x0
/* 07DC */ nop
/* 07E0 */ addiu  $sp, $sp, -0x70
/* 07E4 */ sw     $s2, 0x2C($sp)
/* 07E8 */ sw     $s1, 0x28($sp)
/* 07EC */ or     $s1, $a0, $zero
/* 07F0 */ or     $s2, $a1, $zero
/* 07F4 */ sw     $ra, 0x34($sp)
/* 07F8 */ sw     $gp, 0x30($sp)
/* 07FC */ sw     $s0, 0x24($sp)
/* 0800 */ sw     $a2, 0x78($sp)
/* 0804 */ sw     $a3, 0x7C($sp)
/* 0808 */ lw     $s0, 0xB8($s1)
/* 080C */ or     $a0, $s2, $zero
/* 0810 */ addiu  $a1, $zero, 0xFF
/* 0814 */ lbu    $t6, 0x28($s0)
/* 0818 */ addiu  $a2, $zero, 0xFF
/* 081C */ beql   $t6, $zero, .LA8C
/* 0820 */ lw     $ra, 0x34($sp)
/* 0824 */ lw     $t9, GOT_func_80041328($gp)
/* 0828 */ addiu  $t7, $zero, 0xFF
/* 082C */ sw     $t7, 0x10($sp)
/* 0830 */ jalr   $t9
/* 0834 */ addiu  $a3, $zero, 0xFF
/* 0838 */ lwc1   $f4, 0xC($s1)
/* 083C */ lw     $gp, 0x30($sp)
/* 0840 */ mtc1   $zero, $f16
/* 0844 */ swc1   $f4, 0x50($sp)
/* 0848 */ lwc1   $f6, 0x10($s1)
/* 084C */ or     $a0, $s2, $zero
/* 0850 */ lw     $a1, 0x78($sp)
/* 0854 */ swc1   $f6, 0x54($sp)
/* 0858 */ lwc1   $f8, 0x14($s1)
/* 085C */ addiu  $a2, $sp, 0x44
/* 0860 */ lui    $a3, 0x3F80
/* 0864 */ swc1   $f8, 0x58($sp)
/* 0868 */ lh     $t8, 0x0($s1)
/* 086C */ sh     $t8, 0x44($sp)
/* 0870 */ lh     $t9, 0x2($s1)
/* 0874 */ sh     $t9, 0x46($sp)
/* 0878 */ lh     $t3, 0x4($s1)
/* 087C */ lw     $t9, GOT_func_800032C4($gp)
/* 0880 */ sh     $t3, 0x48($sp)
/* 0884 */ lwc1   $f10, 0x20($s0)
/* 0888 */ sw     $zero, 0x14($sp)
/* 088C */ swc1   $f16, 0x10($sp)
/* 0890 */ jalr   $t9
/* 0894 */ swc1   $f10, 0x4C($sp)
/* 0898 */ lui    $at, 0x4100
/* 089C */ mtc1   $at, $f4
/* 08A0 */ lwc1   $f18, 0x98($s1)
/* 08A4 */ lui    $at, 0x4780
/* 08A8 */ mtc1   $at, $f8
/* 08AC */ mul.s  $f6, $f18, $f4
/* 08B0 */ lw     $gp, 0x30($sp)
/* 08B4 */ lw     $a1, 0x0($s0)
/* 08B8 */ lui    $a3, 0x8000
/* 08BC */ lw     $t9, GOT_func_8003E18C($gp)
/* 08C0 */ addiu  $t5, $zero, 0x1
/* 08C4 */ sw     $t5, 0x18($sp)
/* 08C8 */ mul.s  $f10, $f6, $f8
/* 08CC */ ori    $a3, $a3, 0x7
/* 08D0 */ sw     $zero, 0x14($sp)
/* 08D4 */ or     $a0, $s2, $zero
/* 08D8 */ or     $a2, $zero, $zero
/* 08DC */ trunc.w.s $f16, $f10
/* 08E0 */ mfc1   $v0, $f16
/* 08E4 */ jalr   $t9
/* 08E8 */ sw     $v0, 0x10($sp)
/* 08EC */ lw     $gp, 0x30($sp)
/* 08F0 */ lw     $t6, 0x7C($sp)
/* 08F4 */ lw     $s1, 0x80($sp)
/* 08F8 */ lw     $t9, GOT_bcopy($gp)
/* 08FC */ lw     $a0, GOT_data($gp)
/* 0900 */ lw     $v0, 0x0($t6)
/* 0904 */ lw     $a1, 0x0($s1)
/* 0908 */ addiu  $a2, $zero, 0x40
/* 090C */ addiu  $a0, $a0, %lo(data_8)
/* 0910 */ jalr   $t9
/* 0914 */ sw     $v0, 0x6C($sp)
/* 0918 */ lw     $gp, 0x30($sp)
/* 091C */ lw     $a3, 0x0($s2)
/* 0920 */ lui    $t8, 0x100
/* 0924 */ ori    $t8, $t8, 0x4008
/* 0928 */ addiu  $t7, $a3, 0x8
/* 092C */ sw     $t7, 0x0($s2)
/* 0930 */ sw     $t8, 0x0($a3)
/* 0934 */ lw     $t9, 0x7C($sp)
/* 0938 */ lui    $at, 0x8000
/* 093C */ lw     $t3, 0x0($t9)
/* 0940 */ addu   $t4, $t3, $at
/* 0944 */ sw     $t4, 0x4($a3)
/* 0948 */ lw     $t9, GOT_func_800418E8($gp)
/* 094C */ or     $a0, $s2, $zero
/* 0950 */ lw     $a1, 0x0($s1)
/* 0954 */ jalr   $t9
/* 0958 */ addiu  $a2, $zero, 0x2
/* 095C */ lw     $t5, 0x0($s1)
/* 0960 */ lw     $v0, 0x6C($sp)
/* 0964 */ lw     $gp, 0x30($sp)
/* 0968 */ addiu  $t6, $t5, 0x40
/* 096C */ sw     $t6, 0x0($s1)
/* 0970 */ lwc1   $f18, 0x8($s0)
/* 0974 */ lwc1   $f6, 0x10($s0)
/* 0978 */ lwc1   $f10, 0x18($s0)
/* 097C */ trunc.w.s $f4, $f18
/* 0980 */ lwc1   $f18, 0xC($s0)
/* 0984 */ addiu  $v1, $zero, 0xFF
/* 0988 */ trunc.w.s $f8, $f6
/* 098C */ mfc1   $a0, $f4
/* 0990 */ lwc1   $f6, 0x14($s0)
/* 0994 */ trunc.w.s $f16, $f10
/* 0998 */ lwc1   $f10, 0x1C($s0)
/* 099C */ sh     $a0, 0x0($v0)
/* 09A0 */ lb     $t4, 0x2A($s0)
/* 09A4 */ mfc1   $a1, $f8
/* 09A8 */ trunc.w.s $f8, $f6
/* 09AC */ mfc1   $t8, $f16
/* 09B0 */ addu   $t5, $a1, $t4
/* 09B4 */ sh     $t5, 0x2($v0)
/* 09B8 */ mfc1   $t0, $f8
/* 09BC */ sb     $v1, 0xF($v0)
/* 09C0 */ sb     $v1, 0xE($v0)
/* 09C4 */ sll    $t6, $t0, 16
/* 09C8 */ sra    $t0, $t6, 16
/* 09CC */ sb     $v1, 0xD($v0)
/* 09D0 */ sb     $v1, 0xC($v0)
/* 09D4 */ sh     $zero, 0xA($v0)
/* 09D8 */ sh     $zero, 0x8($v0)
/* 09DC */ sh     $a0, 0x10($v0)
/* 09E0 */ sh     $t8, 0x4($v0)
/* 09E4 */ lb     $t6, 0x2A($s0)
/* 09E8 */ trunc.w.s $f4, $f18
/* 09EC */ addiu  $t2, $zero, 0x400
/* 09F0 */ subu   $t7, $a1, $t6
/* 09F4 */ sh     $t7, 0x12($v0)
/* 09F8 */ mfc1   $a3, $f4
/* 09FC */ sb     $v1, 0x1F($v0)
/* 0A00 */ sb     $v1, 0x1E($v0)
/* 0A04 */ sb     $v1, 0x1D($v0)
/* 0A08 */ sb     $v1, 0x1C($v0)
/* 0A0C */ sh     $t2, 0x1A($v0)
/* 0A10 */ sh     $zero, 0x18($v0)
/* 0A14 */ sh     $t8, 0x14($v0)
/* 0A18 */ sh     $a3, 0x20($v0)
/* 0A1C */ lb     $t8, 0x2A($s0)
/* 0A20 */ trunc.w.s $f16, $f10
/* 0A24 */ addiu  $a0, $zero, 0x1400
/* 0A28 */ addu   $t9, $t0, $t8
/* 0A2C */ sh     $t9, 0x22($v0)
/* 0A30 */ mfc1   $t1, $f16
/* 0A34 */ sb     $v1, 0x2F($v0)
/* 0A38 */ sb     $v1, 0x2E($v0)
/* 0A3C */ sb     $v1, 0x2D($v0)
/* 0A40 */ sb     $v1, 0x2C($v0)
/* 0A44 */ sh     $a0, 0x28($v0)
/* 0A48 */ sh     $zero, 0x2A($v0)
/* 0A4C */ sh     $a3, 0x30($v0)
/* 0A50 */ sh     $t1, 0x24($v0)
/* 0A54 */ lb     $t3, 0x2A($s0)
/* 0A58 */ sb     $v1, 0x3F($v0)
/* 0A5C */ sb     $v1, 0x3E($v0)
/* 0A60 */ subu   $t4, $t0, $t3
/* 0A64 */ sh     $t4, 0x32($v0)
/* 0A68 */ sb     $v1, 0x3D($v0)
/* 0A6C */ sb     $v1, 0x3C($v0)
/* 0A70 */ sh     $t2, 0x3A($v0)
/* 0A74 */ sh     $a0, 0x38($v0)
/* 0A78 */ sh     $t1, 0x34($v0)
/* 0A7C */ lw     $t5, 0x7C($sp)
/* 0A80 */ addiu  $v0, $v0, 0x40
/* 0A84 */ sw     $v0, 0x0($t5)
/* 0A88 */ lw     $ra, 0x34($sp)
.LA8C:
/* 0A8C */ lw     $s0, 0x24($sp)
/* 0A90 */ lw     $s1, 0x28($sp)
/* 0A94 */ lw     $s2, 0x2C($sp)
/* 0A98 */ jr     $ra
/* 0A9C */ addiu  $sp, $sp, 0x70

# export 4
glabel DFP_LaserBeam_free
/* 0AA0 */ lui    $gp, 0x0
/* 0AA4 */ ori    $gp, $gp, 0x0
/* 0AA8 */ nop
/* 0AAC */ addiu  $sp, $sp, -0x28
/* 0AB0 */ sw     $ra, 0x1C($sp)
/* 0AB4 */ sw     $gp, 0x18($sp)
/* 0AB8 */ sw     $a1, 0x2C($sp)
/* 0ABC */ or     $a2, $a0, $zero
/* 0AC0 */ lw     $t6, 0xB8($a2)
/* 0AC4 */ sw     $t6, 0x24($sp)
/* 0AC8 */ lw     $a1, 0x4($t6)
/* 0ACC */ beqz   $a1, .LAFC
/* 0AD0 */ nop
/* 0AD4 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 0AD8 */ sw     $a2, 0x28($sp)
/* 0ADC */ or     $a0, $a1, $zero
/* 0AE0 */ lw     $t8, 0x0($t8)
/* 0AE4 */ lw     $t9, 0x0($t8)
/* 0AE8 */ lw     $t9, 0x1C($t9)  # D_8008C9A4[6]
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ lw     $gp, 0x18($sp)
/* 0AF8 */ lw     $a2, 0x28($sp)
.LAFC:
/* 0AFC */ lw     $t0, GOT_D_8008C9B8($gp)
/* 0B00 */ or     $a0, $a2, $zero
/* 0B04 */ lw     $t0, 0x0($t0)
/* 0B08 */ lw     $t1, 0x0($t0)
/* 0B0C */ lw     $t9, 0x18($t1)  # D_8008C9B8[5]
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ lw     $gp, 0x18($sp)
/* 0B1C */ lw     $t9, GOT_dllFree($gp)
/* 0B20 */ lw     $a0, GOT_data($gp)
/* 0B24 */ jalr   $t9
/* 0B28 */ lw     $a0, %lo(data_0)($a0)
/* 0B2C */ lw     $t2, 0x24($sp)
/* 0B30 */ lw     $gp, 0x18($sp)
/* 0B34 */ lw     $a0, 0x0($t2)
/* 0B38 */ beql   $a0, $zero, .LB54
/* 0B3C */ lw     $t3, 0x24($sp)
/* 0B40 */ lw     $t9, GOT_func_8003DA40($gp)
/* 0B44 */ jalr   $t9
/* 0B48 */ nop
/* 0B4C */ lw     $gp, 0x18($sp)
/* 0B50 */ lw     $t3, 0x24($sp)
.LB54:
/* 0B54 */ sw     $zero, 0x0($t3)
/* 0B58 */ lw     $ra, 0x1C($sp)
/* 0B5C */ jr     $ra
/* 0B60 */ addiu  $sp, $sp, 0x28

# export 5
glabel DFP_LaserBeam_getModelFlags
/* 0B64 */ sw     $a0, 0x0($sp)
/* 0B68 */ or     $v0, $zero, $zero
/* 0B6C */ jr     $ra
/* 0B70 */ nop

# export 6
glabel DFP_LaserBeam_getStateSize
/* 0B74 */ sw     $a0, 0x0($sp)
/* 0B78 */ sw     $a1, 0x4($sp)
/* 0B7C */ addiu  $v0, $zero, 0x50
/* 0B80 */ jr     $ra
/* 0B84 */ nop
/* 0B88 */ nop
/* 0B8C */ nop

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
