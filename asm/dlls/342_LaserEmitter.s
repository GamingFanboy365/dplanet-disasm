# DLL 342 (id 0x8085): LaserEmitter (objects: LaserEmitter)
# text 0x680, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   LaserEmitter_ctor
dll_dtor   LaserEmitter_dtor
dll_export LaserEmitter_setup  # 0
dll_export LaserEmitter_control  # 1
dll_export LaserEmitter_update  # 2
dll_export LaserEmitter_print  # 3
dll_export LaserEmitter_free  # 4
dll_export LaserEmitter_getModelFlags  # 5
dll_export LaserEmitter_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import D_8008C950, 0x14
got_import bitTableGet, 0x18
got_import vec3fRotate, 0x1C
got_import gDLL_partfx, 0x20
got_import D_8008C958, 0x24
got_import gDLL_modgfx, 0x28
got_import gDLL_expgfx, 0x2C
got_import dllLoad, 0x30
got_import dllFree, 0x34
dll_gp_relocs
    .word LaserEmitter_setup
    .word LaserEmitter_control
    .word LaserEmitter_free
    .word LaserEmitter_seqCallback
    .word LaserEmitter_emit
dll_data_relocs
dll_got_end

dll_text

glabel LaserEmitter_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel LaserEmitter_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel LaserEmitter_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t6, GOT_text($gp)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ addiu  $t6, $t6, %lo(LaserEmitter_seqCallback)
/* 0034 */ sw     $t6, 0xBC($a0)
/* 0038 */ lh     $t7, 0x1E($a1)
/* 003C */ sh     $t7, 0x0($v0)
/* 0040 */ lh     $t8, 0x20($a1)
/* 0044 */ sh     $t8, 0x2($v0)
/* 0048 */ lh     $t9, 0x1A($a1)
/* 004C */ sh     $t9, 0x8($v0)
/* 0050 */ lh     $t0, 0x1C($a1)
/* 0054 */ sh     $t0, 0x6($v0)
/* 0058 */ lb     $t1, 0x24($a1)
/* 005C */ sll    $t2, $t1, 8
/* 0060 */ sh     $t2, 0x0($a0)
/* 0064 */ lb     $t3, 0x23($a1)
/* 0068 */ sll    $t4, $t3, 8
/* 006C */ sh     $t4, 0x2($a0)
/* 0070 */ lb     $t5, 0x22($a1)
/* 0074 */ sll    $t6, $t5, 8
/* 0078 */ sh     $t6, 0x4($a0)
/* 007C */ sb     $zero, 0xE($v0)
/* 0080 */ jr     $ra
/* 0084 */ nop

# export 1
glabel LaserEmitter_control
/* 0088 */ lui    $gp, 0x0
/* 008C */ ori    $gp, $gp, 0x0
/* 0090 */ nop
/* 0094 */ addiu  $sp, $sp, -0x80
/* 0098 */ sw     $s0, 0x20($sp)
/* 009C */ or     $s0, $a0, $zero
/* 00A0 */ sw     $ra, 0x2C($sp)
/* 00A4 */ sw     $gp, 0x28($sp)
/* 00A8 */ sw     $s1, 0x24($sp)
/* 00AC */ lw     $t7, GOT_data($gp)
/* 00B0 */ lw     $v1, 0x4C($s0)
/* 00B4 */ lw     $s1, 0xB8($s0)
/* 00B8 */ addiu  $t7, $t7, %lo(data_0)
/* 00BC */ lw     $at, 0x0($t7)
/* 00C0 */ addiu  $t6, $sp, 0x4C
/* 00C4 */ lw     $t0, 0x4($t7)
/* 00C8 */ sw     $at, 0x0($t6)
/* 00CC */ lw     $at, 0x8($t7)
/* 00D0 */ sw     $t0, 0x4($t6)
/* 00D4 */ sw     $at, 0x8($t6)
/* 00D8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00DC */ sw     $v1, 0x78($sp)
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x28($sp)
/* 00EC */ beqz   $v0, .L474
/* 00F0 */ lw     $v1, 0x78($sp)
/* 00F4 */ beql   $v1, $zero, .L478
/* 00F8 */ lw     $ra, 0x2C($sp)
/* 00FC */ lw     $a1, GOT_D_8008C950($gp)
/* 0100 */ lb     $t1, 0x27($v1)
/* 0104 */ addiu  $v0, $zero, 0x64
/* 0108 */ lbu    $t2, 0x0($a1)
/* 010C */ lh     $t5, 0x0($s0)
/* 0110 */ addiu  $at, $zero, -0x1
/* 0114 */ multu  $t1, $t2
/* 0118 */ lh     $t1, 0x2($s0)
/* 011C */ mflo   $t3
/* 0120 */ nop
/* 0124 */ nop
/* 0128 */ multu  $t3, $v0
/* 012C */ mflo   $t4
/* 0130 */ addu   $t9, $t5, $t4
/* 0134 */ sh     $t9, 0x0($s0)
/* 0138 */ lb     $t8, 0x26($v1)
/* 013C */ lbu    $t6, 0x0($a1)
/* 0140 */ multu  $t8, $t6
/* 0144 */ lh     $t8, 0x4($s0)
/* 0148 */ mflo   $t7
/* 014C */ nop
/* 0150 */ nop
/* 0154 */ multu  $t7, $v0
/* 0158 */ mflo   $t0
/* 015C */ addu   $t2, $t1, $t0
/* 0160 */ sh     $t2, 0x2($s0)
/* 0164 */ lb     $t3, 0x25($v1)
/* 0168 */ lbu    $t5, 0x0($a1)
/* 016C */ multu  $t3, $t5
/* 0170 */ mflo   $t4
/* 0174 */ nop
/* 0178 */ nop
/* 017C */ multu  $t4, $v0
/* 0180 */ mflo   $t9
/* 0184 */ addu   $t6, $t8, $t9
/* 0188 */ sh     $t6, 0x4($s0)
/* 018C */ lh     $a0, 0x0($s1)
/* 0190 */ beql   $a0, $at, .L1B0
/* 0194 */ lh     $t7, 0x4($s1)
/* 0198 */ lw     $t9, GOT_bitTableGet($gp)
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ beqz   $v0, .L474
/* 01A8 */ lw     $gp, 0x28($sp)
/* 01AC */ lh     $t7, 0x4($s1)
.L1B0:
/* 01B0 */ bnel   $t7, $zero, .L478
/* 01B4 */ lw     $ra, 0x2C($sp)
/* 01B8 */ lw     $t9, GOT_bitTableGet($gp)
/* 01BC */ lh     $a0, 0x2($s1)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x28($sp)
/* 01CC */ addiu  $t1, $zero, 0x1
/* 01D0 */ beqz   $v0, .L1DC
/* 01D4 */ lw     $a1, GOT_D_8008C950($gp)
/* 01D8 */ sh     $t1, 0x4($s1)
.L1DC:
/* 01DC */ lh     $v0, 0x6($s1)
/* 01E0 */ addiu  $t2, $zero, 0x78
/* 01E4 */ bgez   $v0, .L200
/* 01E8 */ nop
/* 01EC */ bgez   $v0, .L22C
/* 01F0 */ nop
/* 01F4 */ lw     $t0, 0xDC($s0)
/* 01F8 */ bgtz   $t0, .L22C
/* 01FC */ nop
.L200:
/* 0200 */ lw     $t9, GOT_text($gp)
/* 0204 */ sb     $zero, 0xE($s1)
/* 0208 */ sh     $t2, 0xA($s1)
/* 020C */ addiu  $t9, $t9, %lo(LaserEmitter_emit)
/* 0210 */ jalr   $t9
/* 0214 */ or     $a0, $s0, $zero
/* 0218 */ lh     $t3, 0x6($s1)
/* 021C */ lw     $gp, 0x28($sp)
/* 0220 */ negu   $t5, $t3
/* 0224 */ b      .L24C
/* 0228 */ sw     $t5, 0xDC($s0)
.L22C:
/* 022C */ bgezl  $v0, .L250
/* 0230 */ lh     $t9, 0xA($s1)
/* 0234 */ lw     $v0, 0xDC($s0)
/* 0238 */ blezl  $v0, .L250
/* 023C */ lh     $t9, 0xA($s1)
/* 0240 */ lbu    $t4, 0x0($a1)
/* 0244 */ subu   $t8, $v0, $t4
/* 0248 */ sw     $t8, 0xDC($s0)
.L24C:
/* 024C */ lh     $t9, 0xA($s1)
.L250:
/* 0250 */ bnel   $t9, $zero, .L268
/* 0254 */ mtc1   $zero, $f0
/* 0258 */ lh     $t6, 0xC($s1)
/* 025C */ beql   $t6, $zero, .L478
/* 0260 */ lw     $ra, 0x2C($sp)
/* 0264 */ mtc1   $zero, $f0
.L268:
/* 0268 */ lui    $at, 0x3F80
/* 026C */ mtc1   $at, $f4
/* 0270 */ swc1   $f0, 0x40($sp)
/* 0274 */ swc1   $f0, 0x44($sp)
/* 0278 */ swc1   $f0, 0x48($sp)
/* 027C */ swc1   $f4, 0x3C($sp)
/* 0280 */ lh     $t7, 0x4($s0)
/* 0284 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0288 */ addiu  $a0, $sp, 0x34
/* 028C */ sh     $t7, 0x38($sp)
/* 0290 */ lh     $t1, 0x2($s0)
/* 0294 */ addiu  $a1, $sp, 0x4C
/* 0298 */ sh     $t1, 0x36($sp)
/* 029C */ lh     $t0, 0x0($s0)
/* 02A0 */ jalr   $t9
/* 02A4 */ sh     $t0, 0x34($sp)
/* 02A8 */ lw     $gp, 0x28($sp)
/* 02AC */ lui    $at, 0x3F80
/* 02B0 */ lwc1   $f6, 0x4C($sp)
/* 02B4 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 02B8 */ lwc1   $f8, 0x50($sp)
/* 02BC */ lwc1   $f10, 0x54($sp)
/* 02C0 */ mtc1   $at, $f16
/* 02C4 */ lw     $t3, 0x0($t3)
/* 02C8 */ addiu  $t2, $zero, -0x1
/* 02CC */ sh     $zero, 0x38($sp)
/* 02D0 */ sh     $zero, 0x36($sp)
/* 02D4 */ sh     $zero, 0x34($sp)
/* 02D8 */ sw     $t2, 0x10($sp)
/* 02DC */ sw     $zero, 0x14($sp)
/* 02E0 */ swc1   $f6, 0x40($sp)
/* 02E4 */ swc1   $f8, 0x44($sp)
/* 02E8 */ swc1   $f10, 0x48($sp)
/* 02EC */ swc1   $f16, 0x3C($sp)
/* 02F0 */ lw     $t5, 0x0($t3)
/* 02F4 */ or     $a0, $s0, $zero
/* 02F8 */ addiu  $a1, $zero, 0x534
/* 02FC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0300 */ addiu  $a2, $sp, 0x34
/* 0304 */ addiu  $a3, $zero, 0x1
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x28($sp)
/* 0314 */ addiu  $t4, $zero, -0x1
/* 0318 */ sw     $t4, 0x10($sp)
/* 031C */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0320 */ sw     $zero, 0x14($sp)
/* 0324 */ or     $a0, $s0, $zero
/* 0328 */ lw     $t8, 0x0($t8)
/* 032C */ addiu  $a1, $zero, 0x534
/* 0330 */ addiu  $a2, $sp, 0x34
/* 0334 */ lw     $t6, 0x0($t8)
/* 0338 */ addiu  $a3, $zero, 0x1
/* 033C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ addiu  $t7, $zero, -0x1
/* 0350 */ sw     $t7, 0x10($sp)
/* 0354 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0358 */ sw     $zero, 0x14($sp)
/* 035C */ or     $a0, $s0, $zero
/* 0360 */ lw     $t1, 0x0($t1)
/* 0364 */ addiu  $a1, $zero, 0x534
/* 0368 */ addiu  $a2, $sp, 0x34
/* 036C */ lw     $t0, 0x0($t1)
/* 0370 */ addiu  $a3, $zero, 0x1
/* 0374 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x28($sp)
/* 0384 */ addiu  $t2, $zero, -0x1
/* 0388 */ sw     $t2, 0x10($sp)
/* 038C */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0390 */ sw     $zero, 0x14($sp)
/* 0394 */ or     $a0, $s0, $zero
/* 0398 */ lw     $t3, 0x0($t3)
/* 039C */ addiu  $a1, $zero, 0x535
/* 03A0 */ addiu  $a2, $sp, 0x34
/* 03A4 */ lw     $t5, 0x0($t3)
/* 03A8 */ addiu  $a3, $zero, 0x1
/* 03AC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lh     $v1, 0xC($s1)
/* 03BC */ lw     $gp, 0x28($sp)
/* 03C0 */ beql   $v1, $zero, .L418
/* 03C4 */ lh     $v0, 0xA($s1)
/* 03C8 */ lw     $at, GOT_D_8008C958($gp)
/* 03CC */ lwc1   $f18, 0x0($at)
/* 03D0 */ trunc.w.s $f4, $f18
/* 03D4 */ mfc1   $t7, $f4
/* 03D8 */ nop
/* 03DC */ subu   $t1, $v1, $t7
/* 03E0 */ sh     $t1, 0xC($s1)
/* 03E4 */ lh     $t0, 0xC($s1)
/* 03E8 */ bgtzl  $t0, .L418
/* 03EC */ lh     $v0, 0xA($s1)
/* 03F0 */ lw     $t2, GOT_gDLL_modgfx($gp)
/* 03F4 */ sh     $zero, 0xC($s1)
/* 03F8 */ or     $a0, $s0, $zero
/* 03FC */ lw     $t2, 0x0($t2)
/* 0400 */ lw     $t3, 0x0($t2)
/* 0404 */ lw     $t9, 0x2C($t3)  # gDLL_modgfx[10]
/* 0408 */ jalr   $t9
/* 040C */ nop
/* 0410 */ lw     $gp, 0x28($sp)
/* 0414 */ lh     $v0, 0xA($s1)
.L418:
/* 0418 */ beql   $v0, $zero, .L478
/* 041C */ lw     $ra, 0x2C($sp)
/* 0420 */ lw     $at, GOT_D_8008C958($gp)
/* 0424 */ addiu  $t0, $zero, 0x3C
/* 0428 */ lwc1   $f6, 0x0($at)
/* 042C */ trunc.w.s $f8, $f6
/* 0430 */ mfc1   $t6, $f8
/* 0434 */ nop
/* 0438 */ subu   $t7, $v0, $t6
/* 043C */ sh     $t7, 0xA($s1)
/* 0440 */ lh     $t1, 0xA($s1)
/* 0444 */ bgtzl  $t1, .L478
/* 0448 */ lw     $ra, 0x2C($sp)
/* 044C */ lw     $t2, GOT_gDLL_modgfx($gp)
/* 0450 */ sh     $zero, 0xA($s1)
/* 0454 */ sh     $t0, 0xC($s1)
/* 0458 */ lw     $t2, 0x0($t2)
/* 045C */ or     $a0, $s0, $zero
/* 0460 */ lw     $t3, 0x0($t2)
/* 0464 */ lw     $t9, 0x2C($t3)  # gDLL_modgfx[10]
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lw     $gp, 0x28($sp)
.L474:
/* 0474 */ lw     $ra, 0x2C($sp)
.L478:
/* 0478 */ lw     $s0, 0x20($sp)
/* 047C */ lw     $s1, 0x24($sp)
/* 0480 */ jr     $ra
/* 0484 */ addiu  $sp, $sp, 0x80

# export 2
glabel LaserEmitter_update
/* 0488 */ sw     $a0, 0x0($sp)
/* 048C */ jr     $ra
/* 0490 */ nop

# export 3
glabel LaserEmitter_print
/* 0494 */ sw     $a0, 0x0($sp)
/* 0498 */ sw     $a1, 0x4($sp)
/* 049C */ sw     $a2, 0x8($sp)
/* 04A0 */ sw     $a3, 0xC($sp)
/* 04A4 */ jr     $ra
/* 04A8 */ nop

# export 4
glabel LaserEmitter_free
/* 04AC */ lui    $gp, 0x0
/* 04B0 */ ori    $gp, $gp, 0x0
/* 04B4 */ nop
/* 04B8 */ addiu  $sp, $sp, -0x20
/* 04BC */ sw     $ra, 0x1C($sp)
/* 04C0 */ sw     $gp, 0x18($sp)
/* 04C4 */ sw     $a0, 0x20($sp)
/* 04C8 */ sw     $a1, 0x24($sp)
/* 04CC */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 04D0 */ lw     $a0, 0x20($sp)
/* 04D4 */ lw     $t6, 0x0($t6)
/* 04D8 */ lw     $t7, 0x0($t6)
/* 04DC */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ lw     $gp, 0x18($sp)
/* 04EC */ lw     $a0, 0x20($sp)
/* 04F0 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 04F4 */ lw     $t8, 0x0($t8)
/* 04F8 */ lw     $t0, 0x0($t8)
/* 04FC */ lw     $t9, 0x14($t0)  # gDLL_modgfx[4]
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lw     $gp, 0x18($sp)
/* 050C */ lw     $ra, 0x1C($sp)
/* 0510 */ addiu  $sp, $sp, 0x20
/* 0514 */ jr     $ra
/* 0518 */ nop

# export 5
glabel LaserEmitter_getModelFlags
/* 051C */ sw     $a0, 0x0($sp)
/* 0520 */ or     $v0, $zero, $zero
/* 0524 */ jr     $ra
/* 0528 */ nop

# export 6
glabel LaserEmitter_getStateSize
/* 052C */ sw     $a0, 0x0($sp)
/* 0530 */ sw     $a1, 0x4($sp)
/* 0534 */ addiu  $v0, $zero, 0x10
/* 0538 */ jr     $ra
/* 053C */ nop

# same code as AreaFXEmit_seqCallback: event 1 lets it emit once
glabel LaserEmitter_seqCallback
/* 0540 */ lui    $gp, 0x0
/* 0544 */ ori    $gp, $gp, 0x0
/* 0548 */ nop
/* 054C */ addiu  $sp, $sp, -0x30
/* 0550 */ sw     $s2, 0x20($sp)
/* 0554 */ sw     $s1, 0x1C($sp)
/* 0558 */ or     $s1, $a2, $zero
/* 055C */ or     $s2, $a0, $zero
/* 0560 */ sw     $ra, 0x2C($sp)
/* 0564 */ sw     $gp, 0x28($sp)
/* 0568 */ sw     $s3, 0x24($sp)
/* 056C */ sw     $s0, 0x18($sp)
/* 0570 */ sw     $a1, 0x34($sp)
/* 0574 */ sw     $a3, 0x3C($sp)
/* 0578 */ lbu    $v0, 0x98($s1)
/* 057C */ or     $s0, $zero, $zero
/* 0580 */ addiu  $s3, $zero, 0x1
/* 0584 */ blez   $v0, .L5C8
.L588:
/* 0588 */ addu   $t6, $s1, $s0
/* 058C */ lbu    $t7, 0x8E($t6)
/* 0590 */ bnel   $s3, $t7, .L5B8
/* 0594 */ addiu  $s0, $s0, 0x1
/* 0598 */ lw     $t9, GOT_text($gp)
/* 059C */ or     $a0, $s2, $zero
/* 05A0 */ addiu  $t9, $t9, %lo(LaserEmitter_emit)
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ lw     $gp, 0x28($sp)
/* 05B0 */ lbu    $v0, 0x98($s1)
/* 05B4 */ addiu  $s0, $s0, 0x1
.L5B8:
/* 05B8 */ andi   $t8, $s0, 0xFF
/* 05BC */ slt    $at, $t8, $v0
/* 05C0 */ bnez   $at, .L588
/* 05C4 */ or     $s0, $t8, $zero
.L5C8:
/* 05C8 */ or     $v0, $zero, $zero
/* 05CC */ lw     $ra, 0x2C($sp)
/* 05D0 */ lw     $s0, 0x18($sp)
/* 05D4 */ lw     $s1, 0x1C($sp)
/* 05D8 */ lw     $s2, 0x20($sp)
/* 05DC */ lw     $s3, 0x24($sp)
/* 05E0 */ jr     $ra
/* 05E4 */ addiu  $sp, $sp, 0x30

# loads its modgfx effect (number + 0x1000), starts it once and frees it
glabel LaserEmitter_emit
/* 05E8 */ lui    $gp, 0x0
/* 05EC */ ori    $gp, $gp, 0x0
/* 05F0 */ nop
/* 05F4 */ addiu  $sp, $sp, -0x30
/* 05F8 */ sw     $ra, 0x24($sp)
/* 05FC */ sw     $gp, 0x20($sp)
/* 0600 */ sw     $a0, 0x30($sp)
/* 0604 */ lw     $t6, 0x30($sp)
/* 0608 */ lw     $t9, GOT_dllLoad($gp)
/* 060C */ addiu  $a1, $zero, 0x1
/* 0610 */ lw     $v0, 0xB8($t6)
/* 0614 */ lh     $a0, 0x8($v0)
/* 0618 */ addiu  $a0, $a0, 0x1000
/* 061C */ andi   $t7, $a0, 0xFFFF
/* 0620 */ jalr   $t9
/* 0624 */ or     $a0, $t7, $zero
/* 0628 */ addiu  $t8, $zero, -0x1
/* 062C */ sw     $v0, 0x28($sp)
/* 0630 */ sw     $t8, 0x10($sp)
/* 0634 */ sw     $zero, 0x14($sp)
/* 0638 */ lw     $t9, 0x0($v0)
/* 063C */ lw     $gp, 0x20($sp)
/* 0640 */ lw     $a0, 0x30($sp)
/* 0644 */ lw     $t9, 0x4($t9)
/* 0648 */ or     $a1, $zero, $zero
/* 064C */ or     $a2, $zero, $zero
/* 0650 */ jalr   $t9
/* 0654 */ addiu  $a3, $zero, 0x4
/* 0658 */ lw     $gp, 0x20($sp)
/* 065C */ lw     $a0, 0x28($sp)
/* 0660 */ lw     $t9, GOT_dllFree($gp)
/* 0664 */ jalr   $t9
/* 0668 */ nop
/* 066C */ lw     $gp, 0x20($sp)
/* 0670 */ lw     $ra, 0x24($sp)
/* 0674 */ addiu  $sp, $sp, 0x30
/* 0678 */ jr     $ra
/* 067C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x42E60000  # 115f
    .word 0x00000000
