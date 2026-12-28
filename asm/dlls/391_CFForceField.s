# DLL 391 (id 0x80B6): CFForceField (objects: CFForceField)
# text 0x780, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFForceField_ctor
dll_dtor   CFForceField_dtor
dll_export CFForceField_setup  # 0
dll_export CFForceField_control  # 1
dll_export CFForceField_update  # 2
dll_export CFForceField_print  # 3
dll_export CFForceField_free  # 4
dll_export CFForceField_getModelFlags  # 5
dll_export CFForceField_getStateSize  # 6
dll_header_end

dll_got
got_import objFindTexture, 0x10
got_import bitTableGet, 0x14
got_import D_8008C950, 0x18
got_import bitTableSet, 0x1C
got_import objFreeObject, 0x20
got_import D_8008C958, 0x24
got_import objDrawModel, 0x28
got_import sqrtf, 0x2C
got_import mathRnd, 0x30
got_import hitTrackGetHeights, 0x34
dll_gp_relocs
    .word CFForceField_setup
    .word CFForceField_control
    .word CFForceField_print
    .word CFForceField_calcWidth
    .word CFForceField_randomiseGlow
    .word CFForceField_getHeightAboveGround
dll_data_relocs
dll_got_end

dll_text

glabel CFForceField_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFForceField_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFForceField_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t9, GOT_objFindTexture($gp)
/* 0044 */ lw     $a3, 0xB8($s0)
/* 0048 */ or     $a0, $s0, $zero
/* 004C */ or     $a1, $zero, $zero
/* 0050 */ or     $a2, $zero, $zero
/* 0054 */ jalr   $t9
/* 0058 */ sw     $a3, 0x24($sp)
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ beqz   $v0, .L6C
/* 0064 */ lw     $a3, 0x24($sp)
/* 0068 */ sw     $zero, 0x0($v0)
.L6C:
/* 006C */ lw     $t9, GOT_text($gp)
/* 0070 */ or     $a0, $s0, $zero
/* 0074 */ sw     $a3, 0x24($sp)
/* 0078 */ addiu  $t9, $t9, %lo(CFForceField_getHeightAboveGround)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $v1, 0x2C($sp)
/* 0088 */ mtc1   $zero, $f14
/* 008C */ lw     $a3, 0x24($sp)
/* 0090 */ lwc1   $f12, 0x1C($v1)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ lui    $at, 0x437F
/* 009C */ c.eq.s $f14, $f12
/* 00A0 */ addiu  $t7, $zero, 0xFF
/* 00A4 */ addiu  $t8, $zero, 0x1
/* 00A8 */ or     $a0, $a3, $zero
/* 00AC */ bc1tl  .LD0
/* 00B0 */ lbu    $v0, 0x18($v1)
/* 00B4 */ mtc1   $at, $f4
/* 00B8 */ lw     $t6, 0x50($s0)
/* 00BC */ div.s  $f2, $f12, $f4
/* 00C0 */ lwc1   $f6, 0x4($t6)
/* 00C4 */ mul.s  $f8, $f6, $f2
/* 00C8 */ swc1   $f8, 0x8($s0)
/* 00CC */ lbu    $v0, 0x18($v1)
.LD0:
/* 00D0 */ lui    $at, 0x4F80
/* 00D4 */ mtc1   $v0, $f10
/* 00D8 */ bgez   $v0, .LEC
/* 00DC */ cvt.s.w $f2, $f10
/* 00E0 */ mtc1   $at, $f16
/* 00E4 */ nop
/* 00E8 */ add.s  $f2, $f2, $f16
.LEC:
/* 00EC */ c.lt.s $f2, $f0
/* 00F0 */ lui    $at, 0x4120
/* 00F4 */ bc1fl  .L110
/* 00F8 */ mtc1   $at, $f0
/* 00FC */ beql   $v0, $zero, .L110
/* 0100 */ mtc1   $at, $f0
/* 0104 */ b      .L114
/* 0108 */ mov.s  $f0, $f2
/* 010C */ mtc1   $at, $f0
.L110:
/* 0110 */ nop
.L114:
/* 0114 */ sh     $zero, 0x1C($a3)
/* 0118 */ swc1   $f0, 0x0($a3)
/* 011C */ swc1   $f0, 0xC($a3)
/* 0120 */ lwc1   $f18, 0x10($s0)
/* 0124 */ lw     $at, GOT_ro($gp)
/* 0128 */ lw     $t9, GOT_text($gp)
/* 012C */ sub.s  $f4, $f18, $f0
/* 0130 */ sh     $t7, 0x24($a3)
/* 0134 */ sb     $t8, 0x26($a3)
/* 0138 */ swc1   $f14, 0x14($a3)
/* 013C */ swc1   $f4, 0x10($a3)
/* 0140 */ lwc1   $f6, %lo(ro_0)($at)
/* 0144 */ addiu  $t9, $t9, %lo(CFForceField_randomiseGlow)
/* 0148 */ jalr   $t9
/* 014C */ swc1   $f6, 0x18($a3)
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ lw     $ra, 0x1C($sp)
/* 0158 */ lw     $s0, 0x14($sp)
/* 015C */ addiu  $sp, $sp, 0x28
/* 0160 */ jr     $ra
/* 0164 */ nop

# export 1
glabel CFForceField_control
/* 0168 */ lui    $gp, 0x0
/* 016C */ ori    $gp, $gp, 0x0
/* 0170 */ nop
/* 0174 */ addiu  $sp, $sp, -0x28
/* 0178 */ sw     $ra, 0x1C($sp)
/* 017C */ sw     $gp, 0x18($sp)
/* 0180 */ sw     $a0, 0x28($sp)
/* 0184 */ lw     $t6, 0x28($sp)
/* 0188 */ lw     $t9, GOT_bitTableGet($gp)
/* 018C */ addiu  $a0, $zero, 0x43
/* 0190 */ lw     $a3, 0xB8($t6)
/* 0194 */ jalr   $t9
/* 0198 */ sw     $a3, 0x24($sp)
/* 019C */ lw     $gp, 0x18($sp)
/* 01A0 */ beqz   $v0, .L1C0
/* 01A4 */ lw     $a3, 0x24($sp)
/* 01A8 */ lbu    $t7, 0x26($a3)
/* 01AC */ addiu  $t8, $zero, 0x64
/* 01B0 */ beqz   $t7, .L1C0
/* 01B4 */ nop
/* 01B8 */ sb     $zero, 0x26($a3)
/* 01BC */ sh     $t8, 0x28($a3)
.L1C0:
/* 01C0 */ lw     $t9, GOT_objFindTexture($gp)
/* 01C4 */ lw     $a0, 0x28($sp)
/* 01C8 */ or     $a1, $zero, $zero
/* 01CC */ or     $a2, $zero, $zero
/* 01D0 */ jalr   $t9
/* 01D4 */ sw     $a3, 0x24($sp)
/* 01D8 */ lw     $gp, 0x18($sp)
/* 01DC */ beqz   $v0, .L22C
/* 01E0 */ lw     $a3, 0x24($sp)
/* 01E4 */ lw     $t0, GOT_D_8008C950($gp)
/* 01E8 */ lw     $t9, 0x0($v0)
/* 01EC */ lbu    $t0, 0x0($t0)
/* 01F0 */ sll    $t1, $t0, 6
/* 01F4 */ addu   $v1, $t9, $t1
/* 01F8 */ slti   $at, $v1, 0x801
/* 01FC */ bnel   $at, $zero, .L20C
/* 0200 */ lh     $t2, 0x8($v0)
/* 0204 */ or     $v1, $zero, $zero
/* 0208 */ lh     $t2, 0x8($v0)
.L20C:
/* 020C */ sw     $v1, 0x0($v0)
/* 0210 */ addiu  $t3, $t2, -0x10
/* 0214 */ sh     $t3, 0x8($v0)
/* 0218 */ lh     $t4, 0x8($v0)
/* 021C */ slti   $at, $t4, -0x3E0
/* 0220 */ beql   $at, $zero, .L230
/* 0224 */ lh     $t5, 0x1C($a3)
/* 0228 */ sh     $zero, 0x8($v0)
.L22C:
/* 022C */ lh     $t5, 0x1C($a3)
.L230:
/* 0230 */ lw     $t7, GOT_D_8008C950($gp)
/* 0234 */ mtc1   $zero, $f2
/* 0238 */ addiu  $t6, $t5, 0x200
/* 023C */ sh     $t6, 0x1C($a3)
/* 0240 */ lbu    $t7, 0x0($t7)
/* 0244 */ lwc1   $f0, 0x14($a3)
/* 0248 */ lwc1   $f4, 0x0($a3)
/* 024C */ mtc1   $t7, $f6
/* 0250 */ lui    $at, 0x4F80
/* 0254 */ bgez   $t7, .L268
/* 0258 */ cvt.s.w $f8, $f6
/* 025C */ mtc1   $at, $f10
/* 0260 */ nop
/* 0264 */ add.s  $f8, $f8, $f10
.L268:
/* 0268 */ mul.s  $f16, $f0, $f8
/* 026C */ lwc1   $f6, 0x18($a3)
/* 0270 */ add.s  $f10, $f0, $f6
/* 0274 */ sub.s  $f18, $f4, $f16
/* 0278 */ swc1   $f10, 0x14($a3)
/* 027C */ swc1   $f18, 0x0($a3)
/* 0280 */ lwc1   $f8, 0x0($a3)
/* 0284 */ c.lt.s $f8, $f2
/* 0288 */ nop
/* 028C */ bc1fl  .L2D8
/* 0290 */ lh     $v1, 0x1E($a3)
/* 0294 */ lbu    $t8, 0x26($a3)
/* 0298 */ beql   $t8, $zero, .L2D8
/* 029C */ lh     $v1, 0x1E($a3)
/* 02A0 */ lw     $t9, GOT_text($gp)
/* 02A4 */ swc1   $f2, 0x14($a3)
/* 02A8 */ sw     $a3, 0x24($sp)
/* 02AC */ addiu  $t9, $t9, %lo(CFForceField_randomiseGlow)
/* 02B0 */ jalr   $t9
/* 02B4 */ or     $a0, $a3, $zero
/* 02B8 */ lw     $a3, 0x24($sp)
/* 02BC */ lui    $at, 0x3F80
/* 02C0 */ mtc1   $at, $f16
/* 02C4 */ lwc1   $f4, 0xC($a3)
/* 02C8 */ lw     $gp, 0x18($sp)
/* 02CC */ sub.s  $f18, $f4, $f16
/* 02D0 */ swc1   $f18, 0x0($a3)
/* 02D4 */ lh     $v1, 0x1E($a3)
.L2D8:
/* 02D8 */ lh     $t0, 0x24($a3)
/* 02DC */ lh     $a0, 0x22($a3)
/* 02E0 */ negu   $t1, $v1
/* 02E4 */ addu   $t9, $t0, $v1
/* 02E8 */ sh     $t9, 0x24($a3)
/* 02EC */ lh     $v0, 0x24($a3)
/* 02F0 */ slt    $at, $a0, $v0
/* 02F4 */ beql   $at, $zero, .L30C
/* 02F8 */ lh     $v1, 0x20($a3)
/* 02FC */ sh     $a0, 0x24($a3)
/* 0300 */ lh     $v0, 0x24($a3)
/* 0304 */ sh     $t1, 0x1E($a3)
/* 0308 */ lh     $v1, 0x20($a3)
.L30C:
/* 030C */ slt    $at, $v0, $v1
/* 0310 */ beql   $at, $zero, .L32C
/* 0314 */ lwc1   $f6, 0x0($a3)
/* 0318 */ lh     $t2, 0x1E($a3)
/* 031C */ sh     $v1, 0x24($a3)
/* 0320 */ negu   $t3, $t2
/* 0324 */ sh     $t3, 0x1E($a3)
/* 0328 */ lwc1   $f6, 0x0($a3)
.L32C:
/* 032C */ lwc1   $f10, 0xC($a3)
/* 0330 */ lw     $at, GOT_ro($gp)
/* 0334 */ div.s  $f2, $f6, $f10
/* 0338 */ lwc1   $f8, %lo(ro_4)($at)
/* 033C */ lui    $at, 0x40A0
/* 0340 */ c.lt.s $f2, $f8
/* 0344 */ nop
/* 0348 */ bc1fl  .L37C
/* 034C */ lbu    $t6, 0x26($a3)
/* 0350 */ mtc1   $at, $f4
/* 0354 */ lui    $at, 0x42FE
/* 0358 */ mtc1   $at, $f18
/* 035C */ mul.s  $f16, $f2, $f4
/* 0360 */ nop
/* 0364 */ mul.s  $f0, $f16, $f18
/* 0368 */ trunc.w.s $f6, $f0
/* 036C */ mfc1   $t5, $f6
/* 0370 */ nop
/* 0374 */ sh     $t5, 0x24($a3)
/* 0378 */ lbu    $t6, 0x26($a3)
.L37C:
/* 037C */ bnel   $t6, $zero, .L3D4
/* 0380 */ lw     $ra, 0x1C($sp)
/* 0384 */ lw     $t8, GOT_D_8008C950($gp)
/* 0388 */ lh     $t7, 0x28($a3)
/* 038C */ lbu    $t8, 0x0($t8)
/* 0390 */ subu   $t0, $t7, $t8
/* 0394 */ sh     $t0, 0x28($a3)
/* 0398 */ lh     $v0, 0x28($a3)
/* 039C */ bgez   $v0, .L3D0
/* 03A0 */ sh     $v0, 0x24($a3)
/* 03A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 03A8 */ addiu  $a0, $zero, 0x34F
/* 03AC */ addiu  $a1, $zero, 0x1
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x18($sp)
/* 03BC */ lw     $a0, 0x28($sp)
/* 03C0 */ lw     $t9, GOT_objFreeObject($gp)
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x18($sp)
.L3D0:
/* 03D0 */ lw     $ra, 0x1C($sp)
.L3D4:
/* 03D4 */ addiu  $sp, $sp, 0x28
/* 03D8 */ jr     $ra
/* 03DC */ nop

# export 2
glabel CFForceField_update
/* 03E0 */ sw     $a0, 0x0($sp)
/* 03E4 */ jr     $ra
/* 03E8 */ nop

# export 3
glabel CFForceField_print
/* 03EC */ lui    $gp, 0x0
/* 03F0 */ ori    $gp, $gp, 0x0
/* 03F4 */ nop
/* 03F8 */ addiu  $sp, $sp, -0x30
/* 03FC */ sw     $ra, 0x24($sp)
/* 0400 */ sw     $gp, 0x20($sp)
/* 0404 */ sw     $a1, 0x34($sp)
/* 0408 */ sw     $a2, 0x38($sp)
/* 040C */ sw     $a3, 0x3C($sp)
/* 0410 */ lw     $v0, 0xB8($a0)
/* 0414 */ lwc1   $f2, 0x8($a0)
/* 0418 */ lbu    $t6, 0x26($v0)
/* 041C */ bnel   $t6, $zero, .L434
/* 0420 */ lh     $t8, 0x24($v0)
/* 0424 */ lh     $t7, 0x28($v0)
/* 0428 */ bltzl  $t7, .L51C
/* 042C */ lw     $ra, 0x24($sp)
/* 0430 */ lh     $t8, 0x24($v0)
.L434:
/* 0434 */ sb     $t8, 0x36($a0)
/* 0438 */ lbu    $t9, 0x26($v0)
/* 043C */ bnez   $t9, .L478
/* 0440 */ nop
/* 0444 */ lh     $t0, 0x1C($v0)
/* 0448 */ lw     $at, GOT_D_8008C958($gp)
/* 044C */ sh     $t0, 0x2($a0)
/* 0450 */ lwc1   $f4, 0x0($at)
/* 0454 */ lw     $at, GOT_ro($gp)
/* 0458 */ lwc1   $f6, %lo(ro_8)($at)
/* 045C */ lui    $at, 0x3F80
/* 0460 */ mtc1   $at, $f10
/* 0464 */ mul.s  $f8, $f4, $f6
/* 0468 */ add.s  $f16, $f10, $f8
/* 046C */ mul.s  $f2, $f2, $f16
/* 0470 */ b      .L4BC
/* 0474 */ lh     $t1, 0x1C($v0)
.L478:
/* 0478 */ lw     $t9, GOT_text($gp)
/* 047C */ lwc1   $f18, 0x0($v0)
/* 0480 */ lwc1   $f4, 0xC($v0)
/* 0484 */ addiu  $t9, $t9, %lo(CFForceField_calcWidth)
/* 0488 */ swc1   $f2, 0x28($sp)
/* 048C */ sw     $a0, 0x30($sp)
/* 0490 */ sw     $v0, 0x2C($sp)
/* 0494 */ jalr   $t9
/* 0498 */ div.s  $f12, $f18, $f4
/* 049C */ lw     $a0, 0x30($sp)
/* 04A0 */ lw     $gp, 0x20($sp)
/* 04A4 */ lw     $v0, 0x2C($sp)
/* 04A8 */ lwc1   $f6, 0x8($a0)
/* 04AC */ lwc1   $f2, 0x28($sp)
/* 04B0 */ mul.s  $f10, $f6, $f0
/* 04B4 */ swc1   $f10, 0x8($a0)
/* 04B8 */ lh     $t1, 0x1C($v0)
.L4BC:
/* 04BC */ lui    $at, 0x3F80
/* 04C0 */ sh     $t1, 0x0($a0)
/* 04C4 */ lwc1   $f16, 0x0($v0)
/* 04C8 */ lwc1   $f8, 0x10($v0)
/* 04CC */ add.s  $f18, $f8, $f16
/* 04D0 */ swc1   $f18, 0x10($a0)
/* 04D4 */ lb     $t2, 0x47($sp)
/* 04D8 */ lw     $a3, 0x3C($sp)
/* 04DC */ lw     $a2, 0x38($sp)
/* 04E0 */ beqz   $t2, .L514
/* 04E4 */ lw     $a1, 0x34($sp)
/* 04E8 */ lw     $t9, GOT_objDrawModel($gp)
/* 04EC */ lw     $t3, 0x40($sp)
/* 04F0 */ mtc1   $at, $f4
/* 04F4 */ sw     $a0, 0x30($sp)
/* 04F8 */ swc1   $f2, 0x28($sp)
/* 04FC */ sw     $t3, 0x10($sp)
/* 0500 */ jalr   $t9
/* 0504 */ swc1   $f4, 0x14($sp)
/* 0508 */ lw     $gp, 0x20($sp)
/* 050C */ lw     $a0, 0x30($sp)
/* 0510 */ lwc1   $f2, 0x28($sp)
.L514:
/* 0514 */ swc1   $f2, 0x8($a0)
/* 0518 */ lw     $ra, 0x24($sp)
.L51C:
/* 051C */ addiu  $sp, $sp, 0x30
/* 0520 */ jr     $ra
/* 0524 */ nop

# export 4
glabel CFForceField_free
/* 0528 */ sw     $a0, 0x0($sp)
/* 052C */ sw     $a1, 0x4($sp)
/* 0530 */ jr     $ra
/* 0534 */ nop

# export 5
glabel CFForceField_getModelFlags
/* 0538 */ sw     $a0, 0x0($sp)
/* 053C */ or     $v0, $zero, $zero
/* 0540 */ jr     $ra
/* 0544 */ nop

# export 6
glabel CFForceField_getStateSize
/* 0548 */ sw     $a0, 0x0($sp)
/* 054C */ sw     $a1, 0x4($sp)
/* 0550 */ addiu  $v0, $zero, 0x2C
/* 0554 */ jr     $ra
/* 0558 */ nop

# sqrt(1.001 - x*x): width of the ring at its height, for the round shape of the field.
glabel CFForceField_calcWidth
/* 055C */ lui    $gp, 0x0
/* 0560 */ ori    $gp, $gp, 0x0
/* 0564 */ nop
/* 0568 */ addiu  $sp, $sp, -0x20
/* 056C */ sw     $ra, 0x1C($sp)
/* 0570 */ sw     $gp, 0x18($sp)
/* 0574 */ mov.s  $f14, $f12
/* 0578 */ mul.s  $f6, $f14, $f14
/* 057C */ lw     $at, GOT_ro($gp)
/* 0580 */ lw     $t9, GOT_sqrtf($gp)
/* 0584 */ lwc1   $f4, %lo(ro_C)($at)
/* 0588 */ jalr   $t9
/* 058C */ sub.s  $f12, $f4, $f6
/* 0590 */ lw     $gp, 0x18($sp)
/* 0594 */ lw     $ra, 0x1C($sp)
/* 0598 */ addiu  $sp, $sp, 0x20
/* 059C */ jr     $ra
/* 05A0 */ nop

# New random time, brightness limits and start brightness.
glabel CFForceField_randomiseGlow
/* 05A4 */ lui    $gp, 0x0
/* 05A8 */ ori    $gp, $gp, 0x0
/* 05AC */ nop
/* 05B0 */ addiu  $sp, $sp, -0x20
/* 05B4 */ sw     $s0, 0x14($sp)
/* 05B8 */ or     $s0, $a0, $zero
/* 05BC */ sw     $ra, 0x1C($sp)
/* 05C0 */ sw     $gp, 0x18($sp)
/* 05C4 */ lw     $t9, GOT_mathRnd($gp)
/* 05C8 */ or     $a0, $zero, $zero
/* 05CC */ addiu  $a1, $zero, 0xF
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $gp, 0x18($sp)
/* 05DC */ addiu  $t6, $v0, 0x8
/* 05E0 */ sh     $t6, 0x1E($s0)
/* 05E4 */ lw     $t9, GOT_mathRnd($gp)
/* 05E8 */ or     $a0, $zero, $zero
/* 05EC */ addiu  $a1, $zero, 0xFE
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lw     $gp, 0x18($sp)
/* 05FC */ addiu  $t7, $v0, 0x7F
/* 0600 */ sh     $t7, 0x22($s0)
/* 0604 */ lh     $t8, 0x22($s0)
/* 0608 */ addiu  $t9, $zero, 0xFF
/* 060C */ slti   $at, $t8, 0x100
/* 0610 */ bnez   $at, .L61C
/* 0614 */ nop
/* 0618 */ sh     $t9, 0x22($s0)
.L61C:
/* 061C */ lw     $t9, GOT_mathRnd($gp)
/* 0620 */ or     $a0, $zero, $zero
/* 0624 */ addiu  $a1, $zero, 0x40
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ addiu  $t0, $zero, 0x7E
/* 0634 */ subu   $t1, $t0, $v0
/* 0638 */ lw     $gp, 0x18($sp)
/* 063C */ sh     $t1, 0x20($s0)
/* 0640 */ lh     $v1, 0x20($s0)
/* 0644 */ bgezl  $v1, .L658
/* 0648 */ sh     $v1, 0x24($s0)
/* 064C */ sh     $zero, 0x20($s0)
/* 0650 */ lh     $v1, 0x20($s0)
/* 0654 */ sh     $v1, 0x24($s0)
.L658:
/* 0658 */ lw     $ra, 0x1C($sp)
/* 065C */ lw     $s0, 0x14($sp)
/* 0660 */ addiu  $sp, $sp, 0x20
/* 0664 */ jr     $ra
/* 0668 */ nop

# Distance to the nearest ground below; 10,000-like default if there is none.
glabel CFForceField_getHeightAboveGround
/* 066C */ lui    $gp, 0x0
/* 0670 */ ori    $gp, $gp, 0x0
/* 0674 */ nop
/* 0678 */ addiu  $sp, $sp, -0x58
/* 067C */ sw     $ra, 0x34($sp)
/* 0680 */ sw     $gp, 0x30($sp)
/* 0684 */ sdc1   $f20, 0x28($sp)
/* 0688 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 068C */ lw     $a1, 0xC($a0)
/* 0690 */ lw     $a2, 0x10($a0)
/* 0694 */ lw     $a3, 0x14($a0)
/* 0698 */ addiu  $t6, $sp, 0x54
/* 069C */ sw     $t6, 0x10($sp)
/* 06A0 */ sw     $a0, 0x58($sp)
/* 06A4 */ sw     $zero, 0x18($sp)
/* 06A8 */ jalr   $t9
/* 06AC */ sw     $zero, 0x14($sp)
/* 06B0 */ mtc1   $v0, $f4
/* 06B4 */ mtc1   $zero, $f20
/* 06B8 */ lw     $gp, 0x30($sp)
/* 06BC */ cvt.s.w $f0, $f4
/* 06C0 */ lw     $a0, 0x58($sp)
/* 06C4 */ c.eq.s $f20, $f0
/* 06C8 */ mov.s  $f18, $f0
/* 06CC */ bc1tl  .L768
/* 06D0 */ lwc1   $f0, 0x50($sp)
/* 06D4 */ mtc1   $zero, $f16
/* 06D8 */ lw     $at, GOT_ro($gp)
/* 06DC */ or     $v0, $zero, $zero
/* 06E0 */ c.lt.s $f16, $f0
/* 06E4 */ lwc1   $f12, %lo(ro_10)($at)
/* 06E8 */ lw     $v1, 0x54($sp)
/* 06EC */ bc1f   .L764
/* 06F0 */ swc1   $f12, 0x50($sp)
/* 06F4 */ lwc1   $f14, 0x10($a0)
/* 06F8 */ lw     $t7, 0x0($v1)
.L6FC:
/* 06FC */ addiu  $v0, $v0, 0x1
/* 0700 */ mtc1   $v0, $f8
/* 0704 */ lwc1   $f6, 0x0($t7)
/* 0708 */ cvt.s.w $f10, $f8
/* 070C */ sub.s  $f2, $f14, $f6
/* 0710 */ c.lt.s $f16, $f2
/* 0714 */ nop
/* 0718 */ bc1fl  .L754
/* 071C */ c.lt.s $f10, $f18
/* 0720 */ c.le.s $f20, $f12
/* 0724 */ nop
/* 0728 */ bc1fl  .L73C
/* 072C */ neg.s  $f0, $f12
/* 0730 */ b      .L73C
/* 0734 */ mov.s  $f0, $f12
/* 0738 */ neg.s  $f0, $f12
.L73C:
/* 073C */ c.lt.s $f2, $f0
/* 0740 */ nop
/* 0744 */ bc1fl  .L754
/* 0748 */ c.lt.s $f10, $f18
/* 074C */ mov.s  $f12, $f2
/* 0750 */ c.lt.s $f10, $f18
.L754:
/* 0754 */ addiu  $v1, $v1, 0x4
/* 0758 */ bc1tl  .L6FC
/* 075C */ lw     $t7, 0x0($v1)
/* 0760 */ swc1   $f12, 0x50($sp)
.L764:
/* 0764 */ lwc1   $f0, 0x50($sp)
.L768:
/* 0768 */ lw     $ra, 0x34($sp)
/* 076C */ ldc1   $f20, 0x28($sp)
/* 0770 */ addiu  $sp, $sp, 0x58
/* 0774 */ jr     $ra
/* 0778 */ nop
/* 077C */ nop

dll_rodata
ro_0:
    .word 0x3BA3D70A  # 0.005f
ro_4:
    .word 0x3DA3D70A  # 0.08f
ro_8:
    .word 0x3C23D70A  # 0.01f
ro_C:
    .word 0x3F8020C5  # 1.001f
ro_10:
    .word 0x461C4000  # 10000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
