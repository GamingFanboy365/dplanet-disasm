# DLL 390 (id 0x80B5): CFExplodeWall (objects: CFExplodeWall, CFExplodeFloor, CFExplodeTunnel, CCrockDoor, CCgrassfloor, CCexplodedoor, DFdebris2, DFdebris1 ... (11))
# text 0xEF0, rodata 0xB0, data 0x3A0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CFExplodeWall_ctor
dll_dtor   CFExplodeWall_dtor
dll_export CFExplodeWall_setup  # 0
dll_export CFExplodeWall_control  # 1
dll_export CFExplodeWall_update  # 2
dll_export CFExplodeWall_print  # 3
dll_export CFExplodeWall_free  # 4
dll_export CFExplodeWall_getModelFlags  # 5
dll_export CFExplodeWall_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import gDLL_amsfx, 0x18
got_import bitTableSet, 0x1C
got_import objFreeObject, 0x20
got_import objFreeObjectType, 0x24
got_import vec3fRotate, 0x28
got_import sqrtf, 0x2C
got_import guNormalize, 0x30
got_import mathRnd, 0x34
got_import objNewPlacement, 0x38
got_import objSetupObject, 0x3C
dll_gp_relocs
    .word CFExplodeWall_setup
    .word CFExplodeWall_control
    .word CFExplodeWall_free
    .word CFExplodeWall_initPiece
    .word CFExplodeWall_createPieces
    .word CFExplodeWall_spawnPiece
dll_data_relocs
dll_got_end

dll_text

glabel CFExplodeWall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFExplodeWall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFExplodeWall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0044 */ or     $a0, $a2, $zero
/* 0048 */ addiu  $a1, $zero, 0x23
/* 004C */ sw     $a2, 0x28($sp)
/* 0050 */ jalr   $t9
/* 0054 */ sw     $a3, 0x2C($sp)
/* 0058 */ lw     $a3, 0x2C($sp)
/* 005C */ lw     $a2, 0x28($sp)
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lbu    $v0, 0x18($a3)
/* 0068 */ addiu  $v1, $zero, 0x3
/* 006C */ addiu  $a0, $zero, 0xF
/* 0070 */ bnez   $v0, .L84
/* 0074 */ lw     $a1, 0xB8($a2)
/* 0078 */ addiu  $t6, $zero, 0x1
/* 007C */ b      .L88
/* 0080 */ sb     $t6, 0x6D4($a1)
.L84:
/* 0084 */ sb     $v0, 0x6D4($a1)
.L88:
/* 0088 */ sw     $zero, 0x6CC($a1)
/* 008C */ sw     $zero, 0x690($a1)
/* 0090 */ sw     $zero, 0x694($a1)
/* 0094 */ sw     $zero, 0x698($a1)
/* 0098 */ addiu  $v0, $a1, 0xC
.L9C:
/* 009C */ addiu  $v1, $v1, 0x4
/* 00A0 */ sw     $zero, 0x694($v0)
/* 00A4 */ sw     $zero, 0x698($v0)
/* 00A8 */ sw     $zero, 0x69C($v0)
/* 00AC */ addiu  $v0, $v0, 0x10
/* 00B0 */ bne    $v1, $a0, .L9C
/* 00B4 */ sw     $zero, 0x680($v0)
/* 00B8 */ lh     $t7, 0x1A($a3)
/* 00BC */ sh     $t7, 0x0($a2)
/* 00C0 */ lh     $t8, 0x1C($a3)
/* 00C4 */ sh     $t8, 0x2($a2)
/* 00C8 */ lh     $t9, 0x1E($a3)
/* 00CC */ sh     $t9, 0x4($a2)
/* 00D0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00D4 */ lh     $a0, 0x3E($a3)
/* 00D8 */ sw     $a1, 0x24($sp)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ beqz   $v0, .LF8
/* 00EC */ lw     $a1, 0x24($sp)
/* 00F0 */ addiu  $t0, $zero, 0x2
/* 00F4 */ sb     $t0, 0x6E4($a1)
.LF8:
/* 00F8 */ lw     $ra, 0x1C($sp)
/* 00FC */ addiu  $sp, $sp, 0x28
/* 0100 */ jr     $ra
/* 0104 */ nop

# export 1
glabel CFExplodeWall_control
/* 0108 */ lui    $gp, 0x0
/* 010C */ ori    $gp, $gp, 0x0
/* 0110 */ nop
/* 0114 */ addiu  $sp, $sp, -0x50
/* 0118 */ sw     $s6, 0x3C($sp)
/* 011C */ sw     $s5, 0x38($sp)
/* 0120 */ or     $s5, $a0, $zero
/* 0124 */ addiu  $s6, $zero, 0x2
/* 0128 */ sw     $ra, 0x4C($sp)
/* 012C */ sw     $fp, 0x48($sp)
/* 0130 */ sw     $gp, 0x44($sp)
/* 0134 */ sw     $s7, 0x40($sp)
/* 0138 */ sw     $s4, 0x34($sp)
/* 013C */ sw     $s3, 0x30($sp)
/* 0140 */ sw     $s2, 0x2C($sp)
/* 0144 */ sw     $s1, 0x28($sp)
/* 0148 */ sw     $s0, 0x24($sp)
/* 014C */ lw     $s3, 0xB8($s5)
/* 0150 */ lw     $s4, 0x4C($s5)
/* 0154 */ lbu    $v0, 0x6E4($s3)
/* 0158 */ beql   $s6, $v0, .L2E4
/* 015C */ lw     $ra, 0x4C($sp)
/* 0160 */ bnez   $v0, .L1F8
/* 0164 */ or     $s2, $zero, $zero
/* 0168 */ lw     $t9, GOT_bitTableGet($gp)
/* 016C */ lh     $a0, 0x40($s4)
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ beqz   $v0, .L2E0
/* 017C */ lw     $gp, 0x44($sp)
/* 0180 */ lw     $t9, GOT_text($gp)
/* 0184 */ or     $a0, $s5, $zero
/* 0188 */ or     $a1, $s4, $zero
/* 018C */ addiu  $t9, $t9, %lo(CFExplodeWall_createPieces)
/* 0190 */ or     $a2, $zero, $zero
/* 0194 */ jalr   $t9
/* 0198 */ or     $a3, $s3, $zero
/* 019C */ lw     $v0, 0x6D0($s3)
/* 01A0 */ addiu  $at, $zero, -0x1
/* 01A4 */ lw     $gp, 0x44($sp)
/* 01A8 */ beql   $v0, $at, .L1EC
/* 01AC */ addiu  $t8, $zero, 0x1
/* 01B0 */ lw     $s7, GOT_gDLL_amsfx($gp)
/* 01B4 */ sw     $zero, 0x10($sp)
/* 01B8 */ sw     $zero, 0x14($sp)
/* 01BC */ lw     $t6, 0x0($s7)
/* 01C0 */ sw     $zero, 0x18($sp)
/* 01C4 */ or     $a0, $s5, $zero
/* 01C8 */ lw     $t7, 0x0($t6)
/* 01CC */ andi   $a1, $v0, 0xFFFF
/* 01D0 */ addiu  $a2, $zero, 0x7F
/* 01D4 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 01D8 */ or     $a3, $zero, $zero
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x44($sp)
/* 01E8 */ addiu  $t8, $zero, 0x1
.L1EC:
/* 01EC */ sb     $t8, 0x6E4($s3)
/* 01F0 */ b      .L2E0
/* 01F4 */ sb     $zero, 0x36($s5)
.L1F8:
/* 01F8 */ or     $s1, $s3, $zero
/* 01FC */ addiu  $fp, $zero, 0xF
/* 0200 */ lw     $s7, GOT_gDLL_amsfx($gp)
.L204:
/* 0204 */ lw     $a0, 0x690($s1)
/* 0208 */ beql   $a0, $zero, .L2D8
/* 020C */ addiu  $s2, $s2, 0x1
/* 0210 */ lw     $t0, 0x68($a0)
/* 0214 */ lw     $t1, 0x0($t0)
/* 0218 */ lw     $t9, 0x20($t1)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ beqz   $v0, .L268
/* 0228 */ lw     $gp, 0x44($sp)
/* 022C */ bnel   $v0, $s6, .L2D8
/* 0230 */ addiu  $s2, $s2, 0x1
/* 0234 */ lw     $t9, GOT_bitTableSet($gp)
/* 0238 */ lh     $a0, 0x3E($s4)
/* 023C */ addiu  $a1, $zero, 0x1
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ lw     $gp, 0x44($sp)
/* 024C */ lw     $a0, 0x690($s1)
/* 0250 */ lw     $t9, GOT_objFreeObject($gp)
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $gp, 0x44($sp)
/* 0260 */ b      .L2D4
/* 0264 */ sw     $zero, 0x690($s1)
.L268:
/* 0268 */ lw     $t9, GOT_bitTableSet($gp)
/* 026C */ lh     $a0, 0x3E($s4)
/* 0270 */ addiu  $a1, $zero, 0x1
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lw     $t3, 0x6CC($s3)
/* 0280 */ addiu  $t2, $zero, 0x1
/* 0284 */ sllv   $s0, $t2, $s2
/* 0288 */ and    $t4, $t3, $s0
/* 028C */ bnez   $t4, .L2D4
/* 0290 */ lw     $gp, 0x44($sp)
/* 0294 */ lw     $t5, 0x0($s7)
/* 0298 */ sw     $zero, 0x10($sp)
/* 029C */ sw     $zero, 0x14($sp)
/* 02A0 */ sw     $zero, 0x18($sp)
/* 02A4 */ lw     $t6, 0x0($t5)
/* 02A8 */ or     $a0, $s5, $zero
/* 02AC */ addiu  $a1, $zero, 0x5B5
/* 02B0 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 02B4 */ addiu  $a2, $zero, 0x7F
/* 02B8 */ or     $a3, $zero, $zero
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ lw     $t7, 0x6CC($s3)
/* 02C8 */ lw     $gp, 0x44($sp)
/* 02CC */ or     $t8, $t7, $s0
/* 02D0 */ sw     $t8, 0x6CC($s3)
.L2D4:
/* 02D4 */ addiu  $s2, $s2, 0x1
.L2D8:
/* 02D8 */ bne    $s2, $fp, .L204
/* 02DC */ addiu  $s1, $s1, 0x4
.L2E0:
/* 02E0 */ lw     $ra, 0x4C($sp)
.L2E4:
/* 02E4 */ lw     $s0, 0x24($sp)
/* 02E8 */ lw     $s1, 0x28($sp)
/* 02EC */ lw     $s2, 0x2C($sp)
/* 02F0 */ lw     $s3, 0x30($sp)
/* 02F4 */ lw     $s4, 0x34($sp)
/* 02F8 */ lw     $s5, 0x38($sp)
/* 02FC */ lw     $s6, 0x3C($sp)
/* 0300 */ lw     $s7, 0x40($sp)
/* 0304 */ lw     $fp, 0x48($sp)
/* 0308 */ jr     $ra
/* 030C */ addiu  $sp, $sp, 0x50

# export 2
glabel CFExplodeWall_update
/* 0310 */ sw     $a0, 0x0($sp)
/* 0314 */ jr     $ra
/* 0318 */ nop

# export 3
glabel CFExplodeWall_print
/* 031C */ sw     $a0, 0x0($sp)
/* 0320 */ sw     $a1, 0x4($sp)
/* 0324 */ sw     $a2, 0x8($sp)
/* 0328 */ sw     $a3, 0xC($sp)
/* 032C */ jr     $ra
/* 0330 */ nop

# export 4
glabel CFExplodeWall_free
/* 0334 */ lui    $gp, 0x0
/* 0338 */ ori    $gp, $gp, 0x0
/* 033C */ nop
/* 0340 */ addiu  $sp, $sp, -0x30
/* 0344 */ sw     $s0, 0x18($sp)
/* 0348 */ or     $s0, $a1, $zero
/* 034C */ sw     $ra, 0x24($sp)
/* 0350 */ sw     $gp, 0x20($sp)
/* 0354 */ sw     $s1, 0x1C($sp)
/* 0358 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 035C */ lw     $t6, 0xB8($a0)
/* 0360 */ addiu  $a1, $zero, 0x23
/* 0364 */ jalr   $t9
/* 0368 */ sw     $t6, 0x28($sp)
/* 036C */ bnez   $s0, .L3B0
/* 0370 */ lw     $gp, 0x20($sp)
/* 0374 */ slti   $at, $zero, 0xF
/* 0378 */ beqz   $at, .L3B0
/* 037C */ or     $s0, $zero, $zero
/* 0380 */ lw     $s1, 0x28($sp)
.L384:
/* 0384 */ lw     $a0, 0x690($s1)
/* 0388 */ beql   $a0, $zero, .L3A4
/* 038C */ addiu  $s0, $s0, 0x4
/* 0390 */ lw     $t9, GOT_objFreeObject($gp)
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $gp, 0x20($sp)
/* 03A0 */ addiu  $s0, $s0, 0x4
.L3A4:
/* 03A4 */ slti   $at, $s0, 0x3C
/* 03A8 */ bnez   $at, .L384
/* 03AC */ addiu  $s1, $s1, 0x4
.L3B0:
/* 03B0 */ lw     $ra, 0x24($sp)
/* 03B4 */ lw     $s0, 0x18($sp)
/* 03B8 */ lw     $s1, 0x1C($sp)
/* 03BC */ jr     $ra
/* 03C0 */ addiu  $sp, $sp, 0x30

# export 5
glabel CFExplodeWall_getModelFlags
/* 03C4 */ sw     $a0, 0x0($sp)
/* 03C8 */ or     $v0, $zero, $zero
/* 03CC */ jr     $ra
/* 03D0 */ nop

# export 6
glabel CFExplodeWall_getStateSize
/* 03D4 */ sw     $a0, 0x0($sp)
/* 03D8 */ sw     $a1, 0x4($sp)
/* 03DC */ addiu  $v0, $zero, 0x6E8
/* 03E0 */ jr     $ra
/* 03E4 */ nop

# Position, speed away from the blast point, random spin and lifetime of one wall piece.
glabel CFExplodeWall_initPiece
/* 03E8 */ lui    $gp, 0x0
/* 03EC */ ori    $gp, $gp, 0x0
/* 03F0 */ nop
/* 03F4 */ addiu  $sp, $sp, -0x48
/* 03F8 */ sw     $s1, 0x1C($sp)
/* 03FC */ sw     $s0, 0x18($sp)
/* 0400 */ or     $s0, $a1, $zero
/* 0404 */ or     $s1, $a2, $zero
/* 0408 */ sw     $ra, 0x24($sp)
/* 040C */ sw     $gp, 0x20($sp)
/* 0410 */ sw     $a0, 0x48($sp)
/* 0414 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0418 */ addiu  $a0, $s1, 0x1A
/* 041C */ addiu  $a1, $s0, 0x10
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $v0, 0x48($sp)
/* 042C */ lwc1   $f0, 0x10($s0)
/* 0430 */ lwc1   $f4, 0x8($s1)
/* 0434 */ lwc1   $f6, 0x8($v0)
/* 0438 */ lw     $gp, 0x20($sp)
/* 043C */ lwc1   $f16, 0x14($s0)
/* 0440 */ mul.s  $f8, $f0, $f6
/* 0444 */ add.s  $f10, $f4, $f8
/* 0448 */ swc1   $f10, 0x4C($s0)
/* 044C */ lwc1   $f18, 0x8($v0)
/* 0450 */ lwc1   $f4, 0xC($s1)
/* 0454 */ lwc1   $f10, 0x18($s0)
/* 0458 */ mul.s  $f6, $f16, $f18
/* 045C */ add.s  $f8, $f4, $f6
/* 0460 */ swc1   $f8, 0x50($s0)
/* 0464 */ lwc1   $f16, 0x8($v0)
/* 0468 */ lwc1   $f4, 0x10($s1)
/* 046C */ mul.s  $f18, $f10, $f16
/* 0470 */ add.s  $f6, $f4, $f18
/* 0474 */ swc1   $f6, 0x54($s0)
/* 0478 */ lh     $t6, 0x1A($s1)
/* 047C */ sh     $t6, 0x68($s0)
/* 0480 */ lh     $t7, 0x1C($s1)
/* 0484 */ sh     $t7, 0x66($s0)
/* 0488 */ lh     $t8, 0x1E($s1)
/* 048C */ sh     $t8, 0x64($s0)
/* 0490 */ lh     $t9, 0x20($s1)
/* 0494 */ mtc1   $t9, $f8
/* 0498 */ lw     $t9, GOT_sqrtf($gp)
/* 049C */ cvt.s.w $f10, $f8
/* 04A0 */ sub.s  $f16, $f0, $f10
/* 04A4 */ swc1   $f16, 0x44($sp)
/* 04A8 */ lh     $t0, 0x22($s1)
/* 04AC */ lwc1   $f4, 0x14($s0)
/* 04B0 */ mtc1   $t0, $f18
/* 04B4 */ nop
/* 04B8 */ cvt.s.w $f6, $f18
/* 04BC */ sub.s  $f8, $f4, $f6
/* 04C0 */ lwc1   $f6, 0x44($sp)
/* 04C4 */ swc1   $f8, 0x40($sp)
/* 04C8 */ lh     $t1, 0x24($s1)
/* 04CC */ lwc1   $f10, 0x18($s0)
/* 04D0 */ mul.s  $f8, $f6, $f6
/* 04D4 */ mtc1   $t1, $f16
/* 04D8 */ nop
/* 04DC */ cvt.s.w $f18, $f16
/* 04E0 */ lwc1   $f16, 0x40($sp)
/* 04E4 */ sub.s  $f4, $f10, $f18
/* 04E8 */ mul.s  $f10, $f16, $f16
/* 04EC */ swc1   $f4, 0x3C($sp)
/* 04F0 */ lwc1   $f4, 0x3C($sp)
/* 04F4 */ mul.s  $f6, $f4, $f4
/* 04F8 */ add.s  $f18, $f8, $f10
/* 04FC */ jalr   $t9
/* 0500 */ add.s  $f12, $f18, $f6
/* 0504 */ mtc1   $zero, $f12
/* 0508 */ lw     $gp, 0x20($sp)
/* 050C */ lui    $at, 0x40A0
/* 0510 */ c.eq.s $f0, $f12
/* 0514 */ nop
/* 0518 */ bc1tl  .L874
/* 051C */ lw     $ra, 0x24($sp)
/* 0520 */ lh     $t2, 0x2C($s1)
/* 0524 */ mtc1   $at, $f10
/* 0528 */ lwc1   $f18, 0x44($sp)
/* 052C */ mtc1   $t2, $f16
/* 0530 */ mul.s  $f4, $f10, $f0
/* 0534 */ c.eq.s $f18, $f12
/* 0538 */ cvt.s.w $f8, $f16
/* 053C */ bc1f   .L56C
/* 0540 */ div.s  $f2, $f8, $f4
/* 0544 */ lwc1   $f6, 0x40($sp)
/* 0548 */ lwc1   $f16, 0x3C($sp)
/* 054C */ c.eq.s $f6, $f12
/* 0550 */ nop
/* 0554 */ bc1f   .L56C
/* 0558 */ nop
/* 055C */ c.eq.s $f16, $f12
/* 0560 */ nop
/* 0564 */ bc1tl  .L590
/* 0568 */ lwc1   $f10, 0x44($sp)
.L56C:
/* 056C */ lw     $t9, GOT_guNormalize($gp)
/* 0570 */ addiu  $a0, $sp, 0x44
/* 0574 */ addiu  $a1, $sp, 0x40
/* 0578 */ addiu  $a2, $sp, 0x3C
/* 057C */ jalr   $t9
/* 0580 */ swc1   $f2, 0x38($sp)
/* 0584 */ lw     $gp, 0x20($sp)
/* 0588 */ lwc1   $f2, 0x38($sp)
/* 058C */ lwc1   $f10, 0x44($sp)
.L590:
/* 0590 */ lui    $at, 0x3F00
/* 0594 */ or     $a0, $zero, $zero
/* 0598 */ mul.s  $f8, $f10, $f2
/* 059C */ mtc1   $at, $f10
/* 05A0 */ lui    $at, 0x4348
/* 05A4 */ swc1   $f8, 0x40($s0)
/* 05A8 */ lwc1   $f4, 0x40($sp)
/* 05AC */ add.s  $f8, $f2, $f10
/* 05B0 */ mul.s  $f18, $f4, $f2
/* 05B4 */ mtc1   $at, $f4
/* 05B8 */ swc1   $f18, 0x44($s0)
/* 05BC */ lwc1   $f6, 0x3C($sp)
/* 05C0 */ mul.s  $f16, $f6, $f2
/* 05C4 */ nop
/* 05C8 */ mul.s  $f18, $f8, $f4
/* 05CC */ swc1   $f16, 0x48($s0)
/* 05D0 */ lw     $t9, GOT_mathRnd($gp)
/* 05D4 */ trunc.w.s $f6, $f18
/* 05D8 */ mfc1   $a1, $f6
/* 05DC */ jalr   $t9
/* 05E0 */ sw     $a1, 0x28($sp)
/* 05E4 */ mtc1   $v0, $f16
/* 05E8 */ lui    $at, 0x4248
/* 05EC */ mtc1   $at, $f8
/* 05F0 */ cvt.s.w $f10, $f16
/* 05F4 */ lw     $gp, 0x20($sp)
/* 05F8 */ or     $a0, $zero, $zero
/* 05FC */ div.s  $f4, $f10, $f8
/* 0600 */ swc1   $f4, 0x1C($s0)
/* 0604 */ lw     $t9, GOT_mathRnd($gp)
/* 0608 */ lw     $a1, 0x28($sp)
/* 060C */ jalr   $t9
/* 0610 */ nop
/* 0614 */ mtc1   $v0, $f18
/* 0618 */ lui    $at, 0x4248
/* 061C */ mtc1   $at, $f16
/* 0620 */ cvt.s.w $f6, $f18
/* 0624 */ lw     $gp, 0x20($sp)
/* 0628 */ or     $a0, $zero, $zero
/* 062C */ div.s  $f10, $f6, $f16
/* 0630 */ swc1   $f10, 0x20($s0)
/* 0634 */ lw     $t9, GOT_mathRnd($gp)
/* 0638 */ lw     $a1, 0x28($sp)
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ mtc1   $v0, $f8
/* 0648 */ lui    $at, 0x4248
/* 064C */ mtc1   $at, $f18
/* 0650 */ cvt.s.w $f4, $f8
/* 0654 */ lw     $v1, 0x48($sp)
/* 0658 */ lw     $gp, 0x20($sp)
/* 065C */ mtc1   $zero, $f0
/* 0660 */ lui    $at, 0x447A
/* 0664 */ mtc1   $at, $f8
/* 0668 */ div.s  $f6, $f4, $f18
/* 066C */ lui    $at, 0x3F00
/* 0670 */ swc1   $f6, 0x24($s0)
/* 0674 */ lh     $t4, 0x30($s1)
/* 0678 */ lwc1   $f4, 0x24($v1)
/* 067C */ mtc1   $t4, $f16
/* 0680 */ c.lt.s $f0, $f4
/* 0684 */ cvt.s.w $f10, $f16
/* 0688 */ bc1f   .L69C
/* 068C */ div.s  $f2, $f10, $f8
/* 0690 */ lbu    $t5, 0x6C($s0)
/* 0694 */ ori    $t6, $t5, 0x1
/* 0698 */ sb     $t6, 0x6C($s0)
.L69C:
/* 069C */ lwc1   $f18, 0x2C($v1)
/* 06A0 */ mtc1   $at, $f8
/* 06A4 */ lui    $at, 0x4348
/* 06A8 */ c.lt.s $f0, $f18
/* 06AC */ mtc1   $at, $f18
/* 06B0 */ add.s  $f4, $f2, $f8
/* 06B4 */ bc1fl  .L6CC
/* 06B8 */ lwc1   $f6, 0x1C($s0)
/* 06BC */ lbu    $t7, 0x6C($s0)
/* 06C0 */ ori    $t8, $t7, 0x2
/* 06C4 */ sb     $t8, 0x6C($s0)
/* 06C8 */ lwc1   $f6, 0x1C($s0)
.L6CC:
/* 06CC */ c.lt.s $f0, $f6
/* 06D0 */ mul.s  $f6, $f4, $f18
/* 06D4 */ bc1fl  .L6EC
/* 06D8 */ lwc1   $f16, 0x20($s0)
/* 06DC */ lbu    $t9, 0x6C($s0)
/* 06E0 */ ori    $t0, $t9, 0x4
/* 06E4 */ sb     $t0, 0x6C($s0)
/* 06E8 */ lwc1   $f16, 0x20($s0)
.L6EC:
/* 06EC */ c.lt.s $f0, $f16
/* 06F0 */ trunc.w.s $f16, $f6
/* 06F4 */ bc1fl  .L70C
/* 06F8 */ lwc1   $f10, 0x24($s0)
/* 06FC */ lbu    $t1, 0x6C($s0)
/* 0700 */ ori    $t2, $t1, 0x8
/* 0704 */ sb     $t2, 0x6C($s0)
/* 0708 */ lwc1   $f10, 0x24($s0)
.L70C:
/* 070C */ or     $a0, $zero, $zero
/* 0710 */ c.lt.s $f0, $f10
/* 0714 */ nop
/* 0718 */ bc1f   .L72C
/* 071C */ nop
/* 0720 */ lbu    $t3, 0x6C($s0)
/* 0724 */ ori    $t4, $t3, 0x10
/* 0728 */ sb     $t4, 0x6C($s0)
.L72C:
/* 072C */ lw     $t9, GOT_mathRnd($gp)
/* 0730 */ mfc1   $a1, $f16
/* 0734 */ swc1   $f2, 0x38($sp)
/* 0738 */ jalr   $t9
/* 073C */ sw     $a1, 0x28($sp)
/* 0740 */ mtc1   $v0, $f10
/* 0744 */ lui    $at, 0x4348
/* 0748 */ mtc1   $at, $f4
/* 074C */ cvt.s.w $f8, $f10
/* 0750 */ lw     $gp, 0x20($sp)
/* 0754 */ or     $a0, $zero, $zero
/* 0758 */ div.s  $f18, $f8, $f4
/* 075C */ swc1   $f18, 0x28($s0)
/* 0760 */ lw     $t9, GOT_mathRnd($gp)
/* 0764 */ lw     $a1, 0x28($sp)
/* 0768 */ jalr   $t9
/* 076C */ nop
/* 0770 */ mtc1   $v0, $f6
/* 0774 */ lui    $at, 0x4348
/* 0778 */ mtc1   $at, $f10
/* 077C */ cvt.s.w $f16, $f6
/* 0780 */ lw     $gp, 0x20($sp)
/* 0784 */ or     $a0, $zero, $zero
/* 0788 */ div.s  $f8, $f16, $f10
/* 078C */ swc1   $f8, 0x2C($s0)
/* 0790 */ lw     $t9, GOT_mathRnd($gp)
/* 0794 */ lw     $a1, 0x28($sp)
/* 0798 */ jalr   $t9
/* 079C */ nop
/* 07A0 */ mtc1   $v0, $f4
/* 07A4 */ lui    $at, 0x4348
/* 07A8 */ mtc1   $at, $f6
/* 07AC */ cvt.s.w $f18, $f4
/* 07B0 */ lw     $gp, 0x20($sp)
/* 07B4 */ lwc1   $f2, 0x38($sp)
/* 07B8 */ addiu  $t2, $zero, -0x1
/* 07BC */ lw     $at, GOT_ro($gp)
/* 07C0 */ div.s  $f16, $f18, $f6
/* 07C4 */ swc1   $f16, 0x30($s0)
/* 07C8 */ lwc1   $f10, 0x44($sp)
/* 07CC */ mul.s  $f8, $f10, $f2
/* 07D0 */ swc1   $f8, 0x34($s0)
/* 07D4 */ lwc1   $f4, 0x40($sp)
/* 07D8 */ lwc1   $f6, %lo(ro_AC)($at)
/* 07DC */ mul.s  $f18, $f4, $f2
/* 07E0 */ sub.s  $f16, $f18, $f6
/* 07E4 */ swc1   $f16, 0x38($s0)
/* 07E8 */ lwc1   $f10, 0x3C($sp)
/* 07EC */ mul.s  $f8, $f10, $f2
/* 07F0 */ swc1   $f8, 0x3C($s0)
/* 07F4 */ lh     $v1, 0x2E($s1)
/* 07F8 */ beql   $v1, $zero, .L814
/* 07FC */ lhu    $t6, 0x38($s1)
/* 0800 */ mtc1   $v1, $f4
/* 0804 */ nop
/* 0808 */ cvt.s.w $f18, $f4
/* 080C */ swc1   $f18, 0x58($s0)
/* 0810 */ lhu    $t6, 0x38($s1)
.L814:
/* 0814 */ sw     $t6, 0x5C($s0)
/* 0818 */ lhu    $t7, 0x38($s1)
/* 081C */ beql   $t7, $zero, .L870
/* 0820 */ sw     $t2, 0x60($s0)
/* 0824 */ lw     $t9, GOT_mathRnd($gp)
/* 0828 */ or     $a0, $zero, $zero
/* 082C */ addiu  $a1, $zero, 0x64
/* 0830 */ jalr   $t9
/* 0834 */ nop
/* 0838 */ lhu    $t9, 0x38($s1)
/* 083C */ addiu  $t8, $v0, 0x64
/* 0840 */ addiu  $at, $zero, 0xC8
/* 0844 */ multu  $t8, $t9
/* 0848 */ lw     $gp, 0x20($sp)
/* 084C */ mflo   $t0
/* 0850 */ nop
/* 0854 */ nop
/* 0858 */ div    $zero, $t0, $at
/* 085C */ mflo   $t1
/* 0860 */ sw     $t1, 0x60($s0)
/* 0864 */ b      .L874
/* 0868 */ lw     $ra, 0x24($sp)
/* 086C */ sw     $t2, 0x60($s0)
.L870:
/* 0870 */ lw     $ra, 0x24($sp)
.L874:
/* 0874 */ lw     $s0, 0x18($sp)
/* 0878 */ lw     $s1, 0x1C($sp)
/* 087C */ jr     $ra
/* 0880 */ addiu  $sp, $sp, 0x48

# Looks up the debris object for this wall and makes one for each model piece at its centre.
glabel CFExplodeWall_createPieces
/* 0884 */ lui    $gp, 0x0
/* 0888 */ ori    $gp, $gp, 0x0
/* 088C */ nop
/* 0890 */ addiu  $sp, $sp, -0x48
/* 0894 */ sw     $fp, 0x40($sp)
/* 0898 */ sw     $s2, 0x24($sp)
/* 089C */ or     $s2, $a0, $zero
/* 08A0 */ or     $fp, $a3, $zero
/* 08A4 */ sw     $ra, 0x44($sp)
/* 08A8 */ sw     $gp, 0x3C($sp)
/* 08AC */ sw     $s7, 0x38($sp)
/* 08B0 */ sw     $s6, 0x34($sp)
/* 08B4 */ sw     $s5, 0x30($sp)
/* 08B8 */ sw     $s4, 0x2C($sp)
/* 08BC */ sw     $s3, 0x28($sp)
/* 08C0 */ sw     $s1, 0x20($sp)
/* 08C4 */ sw     $s0, 0x1C($sp)
/* 08C8 */ sdc1   $f20, 0x10($sp)
/* 08CC */ sw     $a1, 0x4C($sp)
/* 08D0 */ sw     $a2, 0x50($sp)
/* 08D4 */ lw     $t6, GOT_data($gp)
/* 08D8 */ lh     $v1, 0x46($s2)
/* 08DC */ addiu  $s6, $zero, -0x1
/* 08E0 */ lw     $t6, %lo(data_2E4)($t6)
/* 08E4 */ addiu  $s7, $zero, 0x1
/* 08E8 */ addiu  $at, $zero, -0x1
/* 08EC */ bne    $v1, $t6, .L914
/* 08F0 */ nop
/* 08F4 */ lw     $t7, GOT_data($gp)
/* 08F8 */ lw     $s6, GOT_data($gp)
/* 08FC */ lw     $s7, GOT_data($gp)
/* 0900 */ lw     $t7, %lo(data_2EC)($t7)
/* 0904 */ lw     $s6, %lo(data_2E8)($s6)
/* 0908 */ sw     $t7, 0x6D0($fp)
/* 090C */ lh     $v1, 0x46($s2)
/* 0910 */ lbu    $s7, %lo(data_2F0)($s7)
.L914:
/* 0914 */ lw     $t8, GOT_data($gp)
/* 0918 */ lw     $t8, %lo(data_2F4)($t8)
/* 091C */ bne    $v1, $t8, .L944
/* 0920 */ nop
/* 0924 */ lw     $t9, GOT_data($gp)
/* 0928 */ lw     $s6, GOT_data($gp)
/* 092C */ lw     $s7, GOT_data($gp)
/* 0930 */ lw     $t9, %lo(data_2FC)($t9)
/* 0934 */ lw     $s6, %lo(data_2F8)($s6)
/* 0938 */ sw     $t9, 0x6D0($fp)
/* 093C */ lh     $v1, 0x46($s2)
/* 0940 */ lbu    $s7, %lo(data_300)($s7)
.L944:
/* 0944 */ lw     $t1, GOT_data($gp)
/* 0948 */ lw     $t1, %lo(data_304)($t1)
/* 094C */ bne    $v1, $t1, .L970
/* 0950 */ nop
/* 0954 */ lw     $t2, GOT_data($gp)
/* 0958 */ lw     $s6, GOT_data($gp)
/* 095C */ lw     $s7, GOT_data($gp)
/* 0960 */ lw     $t2, %lo(data_30C)($t2)
/* 0964 */ lw     $s6, %lo(data_308)($s6)
/* 0968 */ sw     $t2, 0x6D0($fp)
/* 096C */ lbu    $s7, %lo(data_310)($s7)
.L970:
/* 0970 */ lw     $v0, GOT_data($gp)
/* 0974 */ lw     $a0, GOT_data($gp)
/* 0978 */ addiu  $v0, $v0, %lo(data_314)
/* 097C */ addiu  $a0, $a0, %lo(data_394)
/* 0980 */ lh     $v1, 0x46($s2)
.L984:
/* 0984 */ lw     $t3, 0x0($v0)
/* 0988 */ bnel   $v1, $t3, .L9A8
/* 098C */ lw     $t5, 0x10($v0)
/* 0990 */ lw     $t4, 0x8($v0)
/* 0994 */ lw     $s6, 0x4($v0)
/* 0998 */ sw     $t4, 0x6D0($fp)
/* 099C */ lh     $v1, 0x46($s2)
/* 09A0 */ lbu    $s7, 0xC($v0)
/* 09A4 */ lw     $t5, 0x10($v0)
.L9A8:
/* 09A8 */ bnel   $v1, $t5, .L9C8
/* 09AC */ lw     $t7, 0x20($v0)
/* 09B0 */ lw     $t6, 0x18($v0)
/* 09B4 */ lw     $s6, 0x14($v0)
/* 09B8 */ sw     $t6, 0x6D0($fp)
/* 09BC */ lh     $v1, 0x46($s2)
/* 09C0 */ lbu    $s7, 0x1C($v0)
/* 09C4 */ lw     $t7, 0x20($v0)
.L9C8:
/* 09C8 */ bnel   $v1, $t7, .L9E8
/* 09CC */ lw     $t9, 0x30($v0)
/* 09D0 */ lw     $t8, 0x28($v0)
/* 09D4 */ lw     $s6, 0x24($v0)
/* 09D8 */ sw     $t8, 0x6D0($fp)
/* 09DC */ lh     $v1, 0x46($s2)
/* 09E0 */ lbu    $s7, 0x2C($v0)
/* 09E4 */ lw     $t9, 0x30($v0)
.L9E8:
/* 09E8 */ bnel   $v1, $t9, .LA04
/* 09EC */ addiu  $v0, $v0, 0x40
/* 09F0 */ lw     $t1, 0x38($v0)
/* 09F4 */ lw     $s6, 0x34($v0)
/* 09F8 */ sw     $t1, 0x6D0($fp)
/* 09FC */ lbu    $s7, 0x3C($v0)
/* 0A00 */ addiu  $v0, $v0, 0x40
.LA04:
/* 0A04 */ bnel   $v0, $a0, .L984
/* 0A08 */ lh     $v1, 0x46($s2)
/* 0A0C */ beql   $s6, $at, .LC30
/* 0A10 */ lw     $ra, 0x44($sp)
/* 0A14 */ lbu    $t2, 0x6D4($fp)
/* 0A18 */ or     $s1, $zero, $zero
/* 0A1C */ or     $s3, $fp, $zero
/* 0A20 */ blez   $t2, .LC04
/* 0A24 */ or     $s0, $fp, $zero
/* 0A28 */ mtc1   $zero, $f20
/* 0A2C */ or     $s4, $zero, $zero
/* 0A30 */ or     $s5, $fp, $zero
.LA34:
/* 0A34 */ addiu  $t3, $zero, 0x1
/* 0A38 */ sb     $t3, 0x6D5($s3)
/* 0A3C */ sb     $s7, 0x6D($s0)
/* 0A40 */ lw     $t4, 0x50($sp)
/* 0A44 */ bnel   $t4, $zero, .LB60
/* 0A48 */ lwc1   $f4, 0x4($s0)
/* 0A4C */ swc1   $f20, 0x4($s0)
/* 0A50 */ swc1   $f20, 0x8($s0)
/* 0A54 */ swc1   $f20, 0xC($s0)
/* 0A58 */ lw     $t5, 0x7C($s2)
/* 0A5C */ or     $a0, $zero, $zero
/* 0A60 */ or     $a1, $zero, $zero
/* 0A64 */ addu   $t6, $t5, $s4
/* 0A68 */ lw     $v0, 0x0($t6)
/* 0A6C */ or     $a2, $zero, $zero
/* 0A70 */ or     $v1, $zero, $zero
/* 0A74 */ lw     $t0, 0x0($v0)
/* 0A78 */ lh     $a3, 0x62($t0)
/* 0A7C */ blez   $a3, .LAB0
/* 0A80 */ nop
/* 0A84 */ lw     $v0, 0x4($t0)
.LA88:
/* 0A88 */ lh     $t7, 0x0($v0)
/* 0A8C */ lh     $t8, 0x2($v0)
/* 0A90 */ lh     $t9, 0x4($v0)
/* 0A94 */ addiu  $v1, $v1, 0x1
/* 0A98 */ slt    $at, $v1, $a3
/* 0A9C */ addiu  $v0, $v0, 0x10
/* 0AA0 */ addu   $a0, $a0, $t7
/* 0AA4 */ addu   $a1, $a1, $t8
/* 0AA8 */ bnez   $at, .LA88
/* 0AAC */ addu   $a2, $a2, $t9
.LAB0:
/* 0AB0 */ div    $zero, $a0, $a3
/* 0AB4 */ bnez   $a3, .LAC0
/* 0AB8 */ nop
/* 0ABC */ break  7
.LAC0:
/* 0AC0 */ addiu  $at, $zero, -0x1
/* 0AC4 */ bne    $a3, $at, .LAD8
/* 0AC8 */ lui    $at, 0x8000
/* 0ACC */ bne    $a0, $at, .LAD8
/* 0AD0 */ nop
/* 0AD4 */ break  6
.LAD8:
/* 0AD8 */ mflo   $a0
/* 0ADC */ mtc1   $a0, $f4
/* 0AE0 */ nop
/* 0AE4 */ div    $zero, $a1, $a3
/* 0AE8 */ bnez   $a3, .LAF4
/* 0AEC */ nop
/* 0AF0 */ break  7
.LAF4:
/* 0AF4 */ addiu  $at, $zero, -0x1
/* 0AF8 */ bne    $a3, $at, .LB0C
/* 0AFC */ lui    $at, 0x8000
/* 0B00 */ bne    $a1, $at, .LB0C
/* 0B04 */ nop
/* 0B08 */ break  6
.LB0C:
/* 0B0C */ mflo   $a1
/* 0B10 */ mtc1   $a1, $f8
/* 0B14 */ cvt.s.w $f6, $f4
/* 0B18 */ div    $zero, $a2, $a3
/* 0B1C */ bnez   $a3, .LB28
/* 0B20 */ nop
/* 0B24 */ break  7
.LB28:
/* 0B28 */ addiu  $at, $zero, -0x1
/* 0B2C */ bne    $a3, $at, .LB40
/* 0B30 */ lui    $at, 0x8000
/* 0B34 */ bne    $a2, $at, .LB40
/* 0B38 */ nop
/* 0B3C */ break  6
.LB40:
/* 0B40 */ mflo   $a2
/* 0B44 */ mtc1   $a2, $f16
/* 0B48 */ cvt.s.w $f10, $f8
/* 0B4C */ swc1   $f6, 0x4($s0)
/* 0B50 */ cvt.s.w $f18, $f16
/* 0B54 */ swc1   $f10, 0x8($s0)
/* 0B58 */ swc1   $f18, 0xC($s0)
/* 0B5C */ lwc1   $f4, 0x4($s0)
.LB60:
/* 0B60 */ lwc1   $f6, 0x8($s0)
/* 0B64 */ lwc1   $f8, 0xC($s0)
/* 0B68 */ lw     $t9, GOT_text($gp)
/* 0B6C */ swc1   $f4, 0x10($s0)
/* 0B70 */ swc1   $f6, 0x14($s0)
/* 0B74 */ swc1   $f8, 0x18($s0)
/* 0B78 */ addiu  $t9, $t9, %lo(CFExplodeWall_initPiece)
/* 0B7C */ lw     $a2, 0x4C($sp)
/* 0B80 */ or     $a0, $s2, $zero
/* 0B84 */ jalr   $t9
/* 0B88 */ or     $a1, $s0, $zero
/* 0B8C */ lw     $gp, 0x3C($sp)
/* 0B90 */ addiu  $t1, $zero, 0xFF
/* 0B94 */ sb     $t1, 0x6B($s0)
/* 0B98 */ lw     $t9, GOT_bitTableGet($gp)
/* 0B9C */ lw     $t2, 0x4C($sp)
/* 0BA0 */ jalr   $t9
/* 0BA4 */ lh     $a0, 0x3E($t2)
/* 0BA8 */ beqz   $v0, .LBBC
/* 0BAC */ lw     $gp, 0x3C($sp)
/* 0BB0 */ addiu  $t3, $zero, 0x2
/* 0BB4 */ b      .LBC0
/* 0BB8 */ sb     $t3, 0x6A($s0)
.LBBC:
/* 0BBC */ sb     $zero, 0x6A($s0)
.LBC0:
/* 0BC0 */ lw     $t9, GOT_text($gp)
/* 0BC4 */ or     $a0, $s2, $zero
/* 0BC8 */ or     $a1, $s6, $zero
/* 0BCC */ addiu  $t9, $t9, %lo(CFExplodeWall_spawnPiece)
/* 0BD0 */ or     $a2, $s0, $zero
/* 0BD4 */ jalr   $t9
/* 0BD8 */ or     $a3, $s1, $zero
/* 0BDC */ lw     $gp, 0x3C($sp)
/* 0BE0 */ sw     $v0, 0x690($s5)
/* 0BE4 */ lbu    $t4, 0x6D4($fp)
/* 0BE8 */ addiu  $s1, $s1, 0x1
/* 0BEC */ addiu  $s3, $s3, 0x1
/* 0BF0 */ slt    $at, $s1, $t4
/* 0BF4 */ addiu  $s0, $s0, 0x70
/* 0BF8 */ addiu  $s4, $s4, 0x4
/* 0BFC */ bnez   $at, .LA34
/* 0C00 */ addiu  $s5, $s5, 0x4
.LC04:
/* 0C04 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C08 */ lw     $t5, 0x4C($sp)
/* 0C0C */ jalr   $t9
/* 0C10 */ lh     $a0, 0x3E($t5)
/* 0C14 */ beqz   $v0, .LC28
/* 0C18 */ lw     $gp, 0x3C($sp)
/* 0C1C */ addiu  $t6, $zero, 0x1
/* 0C20 */ b      .LC2C
/* 0C24 */ sb     $t6, 0x6E4($fp)
.LC28:
/* 0C28 */ sb     $zero, 0x6E4($fp)
.LC2C:
/* 0C2C */ lw     $ra, 0x44($sp)
.LC30:
/* 0C30 */ ldc1   $f20, 0x10($sp)
/* 0C34 */ lw     $s0, 0x1C($sp)
/* 0C38 */ lw     $s1, 0x20($sp)
/* 0C3C */ lw     $s2, 0x24($sp)
/* 0C40 */ lw     $s3, 0x28($sp)
/* 0C44 */ lw     $s4, 0x2C($sp)
/* 0C48 */ lw     $s5, 0x30($sp)
/* 0C4C */ lw     $s6, 0x34($sp)
/* 0C50 */ lw     $s7, 0x38($sp)
/* 0C54 */ lw     $fp, 0x40($sp)
/* 0C58 */ jr     $ra
/* 0C5C */ addiu  $sp, $sp, 0x48

# Puts a piece's speed and spin into a placement and creates the debris object (CFWallPieaces).
glabel CFExplodeWall_spawnPiece
/* 0C60 */ lui    $gp, 0x0
/* 0C64 */ ori    $gp, $gp, 0x0
/* 0C68 */ nop
/* 0C6C */ addiu  $sp, $sp, -0x28
/* 0C70 */ sw     $s0, 0x1C($sp)
/* 0C74 */ or     $s0, $a2, $zero
/* 0C78 */ sw     $ra, 0x24($sp)
/* 0C7C */ sw     $gp, 0x20($sp)
/* 0C80 */ sw     $a0, 0x28($sp)
/* 0C84 */ sw     $a1, 0x2C($sp)
/* 0C88 */ sw     $a3, 0x34($sp)
/* 0C8C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0C90 */ addiu  $a0, $zero, 0x44
/* 0C94 */ lw     $a1, 0x2C($sp)
/* 0C98 */ jalr   $t9
/* 0C9C */ nop
/* 0CA0 */ lw     $v1, 0x28($sp)
/* 0CA4 */ lw     $t6, 0x2C($sp)
/* 0CA8 */ lw     $gp, 0x20($sp)
/* 0CAC */ addiu  $a1, $zero, 0xFF
/* 0CB0 */ addiu  $t7, $zero, 0x2
/* 0CB4 */ addiu  $t8, $zero, 0x1
/* 0CB8 */ sb     $t7, 0x4($v0)
/* 0CBC */ sb     $a1, 0x6($v0)
/* 0CC0 */ sb     $t8, 0x5($v0)
/* 0CC4 */ sb     $a1, 0x7($v0)
/* 0CC8 */ sh     $t6, 0x0($v0)
/* 0CCC */ lwc1   $f4, 0xC($v1)
/* 0CD0 */ lui    $at, 0x42C8
/* 0CD4 */ mtc1   $at, $f0
/* 0CD8 */ swc1   $f4, 0x8($v0)
/* 0CDC */ lwc1   $f6, 0x10($v1)
/* 0CE0 */ lui    $at, 0x4120
/* 0CE4 */ mtc1   $at, $f2
/* 0CE8 */ swc1   $f6, 0xC($v0)
/* 0CEC */ lwc1   $f8, 0x14($v1)
/* 0CF0 */ or     $a0, $v0, $zero
/* 0CF4 */ lui    $at, 0x4F80
/* 0CF8 */ swc1   $f8, 0x10($v0)
/* 0CFC */ lwc1   $f10, 0x40($s0)
/* 0D00 */ mul.s  $f16, $f10, $f0
/* 0D04 */ trunc.w.s $f18, $f16
/* 0D08 */ mfc1   $t0, $f18
/* 0D0C */ nop
/* 0D10 */ sh     $t0, 0x20($v0)
/* 0D14 */ lwc1   $f4, 0x44($s0)
/* 0D18 */ mul.s  $f6, $f4, $f0
/* 0D1C */ trunc.w.s $f8, $f6
/* 0D20 */ mfc1   $t2, $f8
/* 0D24 */ nop
/* 0D28 */ sh     $t2, 0x22($v0)
/* 0D2C */ lwc1   $f10, 0x48($s0)
/* 0D30 */ mul.s  $f16, $f10, $f0
/* 0D34 */ trunc.w.s $f18, $f16
/* 0D38 */ mfc1   $t4, $f18
/* 0D3C */ nop
/* 0D40 */ sh     $t4, 0x24($v0)
/* 0D44 */ lh     $t5, 0x68($s0)
/* 0D48 */ sh     $t5, 0x1A($v0)
/* 0D4C */ lh     $t6, 0x66($s0)
/* 0D50 */ sh     $t6, 0x1C($v0)
/* 0D54 */ lh     $t7, 0x64($s0)
/* 0D58 */ sh     $t7, 0x1E($v0)
/* 0D5C */ lbu    $t8, 0x6D($s0)
/* 0D60 */ lwc1   $f4, 0x1C($s0)
/* 0D64 */ mtc1   $t8, $f6
/* 0D68 */ bgez   $t8, .LD7C
/* 0D6C */ cvt.s.w $f8, $f6
/* 0D70 */ mtc1   $at, $f10
/* 0D74 */ nop
/* 0D78 */ add.s  $f8, $f8, $f10
.LD7C:
/* 0D7C */ mul.s  $f16, $f4, $f8
/* 0D80 */ lui    $at, 0x4F80
/* 0D84 */ trunc.w.s $f18, $f16
/* 0D88 */ mfc1   $t0, $f18
/* 0D8C */ nop
/* 0D90 */ sh     $t0, 0x2C($v0)
/* 0D94 */ lbu    $t1, 0x6D($s0)
/* 0D98 */ lwc1   $f6, 0x20($s0)
/* 0D9C */ mtc1   $t1, $f10
/* 0DA0 */ bgez   $t1, .LDB4
/* 0DA4 */ cvt.s.w $f4, $f10
/* 0DA8 */ mtc1   $at, $f8
/* 0DAC */ nop
/* 0DB0 */ add.s  $f4, $f4, $f8
.LDB4:
/* 0DB4 */ mul.s  $f16, $f6, $f4
/* 0DB8 */ lui    $at, 0x4F80
/* 0DBC */ trunc.w.s $f18, $f16
/* 0DC0 */ mfc1   $t3, $f18
/* 0DC4 */ nop
/* 0DC8 */ sh     $t3, 0x2E($v0)
/* 0DCC */ lbu    $t4, 0x6D($s0)
/* 0DD0 */ lwc1   $f10, 0x24($s0)
/* 0DD4 */ mtc1   $t4, $f8
/* 0DD8 */ bgez   $t4, .LDEC
/* 0DDC */ cvt.s.w $f6, $f8
/* 0DE0 */ mtc1   $at, $f4
/* 0DE4 */ nop
/* 0DE8 */ add.s  $f6, $f6, $f4
.LDEC:
/* 0DEC */ mul.s  $f16, $f10, $f6
/* 0DF0 */ lui    $at, 0x447A
/* 0DF4 */ mtc1   $at, $f0
/* 0DF8 */ addiu  $a1, $zero, 0x5
/* 0DFC */ addiu  $a2, $zero, -0x1
/* 0E00 */ addiu  $a3, $zero, -0x1
/* 0E04 */ trunc.w.s $f18, $f16
/* 0E08 */ mfc1   $t6, $f18
/* 0E0C */ nop
/* 0E10 */ sh     $t6, 0x30($v0)
/* 0E14 */ lwc1   $f8, 0x28($s0)
/* 0E18 */ mul.s  $f4, $f8, $f2
/* 0E1C */ trunc.w.s $f10, $f4
/* 0E20 */ mfc1   $t8, $f10
/* 0E24 */ nop
/* 0E28 */ sh     $t8, 0x32($v0)
/* 0E2C */ lwc1   $f6, 0x30($s0)
/* 0E30 */ mul.s  $f16, $f6, $f2
/* 0E34 */ trunc.w.s $f18, $f16
/* 0E38 */ mfc1   $t0, $f18
/* 0E3C */ nop
/* 0E40 */ sh     $t0, 0x36($v0)
/* 0E44 */ lwc1   $f8, 0x2C($s0)
/* 0E48 */ mul.s  $f4, $f8, $f2
/* 0E4C */ trunc.w.s $f10, $f4
/* 0E50 */ mfc1   $t2, $f10
/* 0E54 */ nop
/* 0E58 */ sh     $t2, 0x34($v0)
/* 0E5C */ lwc1   $f6, 0x34($s0)
/* 0E60 */ mul.s  $f16, $f6, $f0
/* 0E64 */ trunc.w.s $f18, $f16
/* 0E68 */ mfc1   $t4, $f18
/* 0E6C */ nop
/* 0E70 */ sh     $t4, 0x26($a0)
/* 0E74 */ lwc1   $f8, 0x38($s0)
/* 0E78 */ mul.s  $f4, $f8, $f0
/* 0E7C */ trunc.w.s $f10, $f4
/* 0E80 */ mfc1   $t6, $f10
/* 0E84 */ nop
/* 0E88 */ sh     $t6, 0x28($a0)
/* 0E8C */ lwc1   $f6, 0x3C($s0)
/* 0E90 */ mul.s  $f16, $f6, $f0
/* 0E94 */ trunc.w.s $f18, $f16
/* 0E98 */ mfc1   $t8, $f18
/* 0E9C */ nop
/* 0EA0 */ sh     $t8, 0x2A($a0)
/* 0EA4 */ lw     $t9, 0x34($sp)
/* 0EA8 */ sb     $t9, 0x18($a0)
/* 0EAC */ lw     $t0, 0x5C($s0)
/* 0EB0 */ sh     $t0, 0x38($a0)
/* 0EB4 */ lwc1   $f8, 0x58($s0)
/* 0EB8 */ trunc.w.s $f4, $f8
/* 0EBC */ mfc1   $t2, $f4
/* 0EC0 */ nop
/* 0EC4 */ sh     $t2, 0x3A($a0)
/* 0EC8 */ lw     $t9, GOT_objSetupObject($gp)
/* 0ECC */ sw     $zero, 0x10($sp)
/* 0ED0 */ jalr   $t9
/* 0ED4 */ nop
/* 0ED8 */ lw     $gp, 0x20($sp)
/* 0EDC */ lw     $ra, 0x24($sp)
/* 0EE0 */ lw     $s0, 0x1C($sp)
/* 0EE4 */ addiu  $sp, $sp, 0x28
/* 0EE8 */ jr     $ra
/* 0EEC */ nop

dll_rodata
ro_0:
    .asciz " Simple Exploder "
    .balign 4
    .asciz " Sorry You have no displacement for the force "
    .balign 4
    .asciz " Warning : DefNumber Lists in Exploder DLL is not set up correctly for this object"
    .balign 4
    .asciz " Creating Object "
    .balign 4
ro_AC:
    .word 0x3D8F5C29  # 0.07f

dll_data
data_0:
    .word 0xC665046C
    .word 0x44E9DD2F  # 1870.91f
    .word 0x46AE85FA
    .word 0xC664F5A6
    .word 0x44E99E14  # 1868.94f
    .word 0x46AE9C62
    .word 0xC6652002
    .word 0x44EA1AA8  # 1872.83f
    .word 0x46AE79DF
    .word 0xC6652B49
    .word 0x44EA1C83  # 1872.89f
    .word 0x46AE6563
    .word 0xC664EB2B
    .word 0x44EA2F54  # 1873.48f
    .word 0x46AE7867
    .word 0xC6652056
    .word 0x44E9A8AC  # 1869.27f
    .word 0x46AE6BFD
    .word 0xC664DE27
    .word 0x44E9D744  # 1870.73f
    .word 0x46AE78B5
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xC6649597
    .word 0x44ED63BE  # 1899.12f
    .word 0x46AE772A
    .word 0xC66491B3
    .word 0x44ED1083  # 1896.52f
    .word 0x46AEC574
    .word 0xC6642D90
    .word 0x44ECD810  # 1894.75f
    .word 0x46AE9E63
    .word 0xC66434CC
    .word 0x44ED6C42  # 1899.38f
    .word 0x46AECBE1
    .word 0xC6644893
    .word 0x44ECD0CD  # 1894.53f
    .word 0x46AE6550
    .word 0xC664EA86
    .word 0x44ED109C  # 1896.52f
    .word 0x46AE5F74
    .word 0xC6650039
    .word 0x44ED185A  # 1896.76f
    .word 0x46AE9C92
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x4547A0D1  # 3194.05f
    .word 0x44F2A702  # 1941.22f
    .word 0x471F9F9C
    .word 0x4547B0D1  # 3195.05f
    .word 0x44F1E702  # 1935.22f
    .word 0x471FCF9C
    .word 0x454960D1  # 3222.05f
    .word 0x44F26702  # 1939.22f
    .word 0x471FB69C
    .word 0x454990D1  # 3225.05f
    .word 0x44F30702  # 1944.22f
    .word 0x471FD59C
    .word 0x4548E0D1  # 3214.05f
    .word 0x44EF0702  # 1912.22f
    .word 0x471F979C
    .word 0x454600D1  # 3168.05f
    .word 0x44F1E702  # 1935.22f
    .word 0x471F919C
    .word 0x4545C0D1  # 3164.05f
    .word 0x44F2A702  # 1941.22f
    .word 0x471FB59C
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x4547DA7F  # 3197.66f
    .word 0x44F1F235  # 1935.57f
    .word 0x471F9845
    .word 0x4547EA7F  # 3198.66f
    .word 0x44F13235  # 1929.57f
    .word 0x471FC845
    .word 0x45499A7F  # 3225.66f
    .word 0x44F1B235  # 1933.57f
    .word 0x471FAF45
    .word 0x4549CA7F  # 3228.66f
    .word 0x44F25235  # 1938.57f
    .word 0x471FCE45
    .word 0x45491A7F  # 3217.66f
    .word 0x44EE5235  # 1906.57f
    .word 0x471F9045
    .word 0x45463A7F  # 3171.66f
    .word 0x44F13235  # 1929.57f
    .word 0x471F8A45
    .word 0x4545FA7F  # 3167.66f
    .word 0x44F1F235  # 1935.57f
    .word 0x471FAE45
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x4846DBC0
    .word 0x4846DC40
    .word 0x4846DD80
    .word 0x4846DE40
    .word 0x02000000
data_2E4:
    .word 0x0000007C
data_2E8:
    .word 0x0000036C
data_2EC:
    .word 0x00000858
data_2F0:
    .word 0x01000000
data_2F4:
    .word 0x000000AB
data_2F8:
    .word 0x0000037E
data_2FC:
    .word 0x00000001
data_300:
    .word 0x32000000
data_304:
    .word 0x00000093
data_308:
    .word 0x00000580
data_30C:
    .word 0x00000001
data_310:
    .word 0x64000000
data_314:
    .word 0x000000B0
    .word 0x00000387
    .word 0x00000001
    .word 0x64000000
    .word 0x000002A5
    .word 0x000003A5
    .word 0x00000001
    .word 0x14000000
    .word 0x000004E9
    .word 0x000004EA
    .word 0x00000858
    .word 0x01000000
    .word 0x00000436
    .word 0x00000437
    .word 0x00000858
    .word 0x01000000
    .word 0x000004CD
    .word 0x000004CE
    .word 0x00000001
    .word 0x01000000
    .word 0x000004D0
    .word 0x000004D1
    .word 0x00000001
    .word 0x01000000
    .word 0x00000577
    .word 0x00000579
    .word 0x00000858
    .word 0x32000000
    .word 0x000005AA
    .word 0x000005AB
    .word 0x00000001
    .word 0x01000000
data_394:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
