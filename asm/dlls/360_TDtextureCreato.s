# DLL 360 (id 0x8097): TDtextureCreato (objects: TDtextureCreato)
# text 0xB40, rodata 0x120, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   TDtextureCreato_ctor
dll_dtor   TDtextureCreato_dtor
dll_export TDtextureCreato_setup  # 0
dll_export TDtextureCreato_control  # 1
dll_export TDtextureCreato_update  # 2
dll_export TDtextureCreato_print  # 3
dll_export TDtextureCreato_free  # 4
dll_export TDtextureCreato_getModelFlags  # 5
dll_export TDtextureCreato_getStateSize  # 6
dll_header_end

dll_got
got_import trackFindBlock, 0x10
got_import trackGetBlockByIndex, 0x14
got_import D_80092A70, 0x18
got_import D_80092A74, 0x1C
got_import trackGetBlock, 0x20
got_import objDrawModel, 0x24
got_import camGetDirectionFrom, 0x28
got_import guNormalize, 0x2C
dll_gp_relocs
    .word TDtextureCreato_setup
    .word TDtextureCreato_control
    .word TDtextureCreato_print
    .word TDtextureCreato_calcShift
    .word TDtextureCreato_crossProduct
    .word TDtextureCreato_findVertices
    .word TDtextureCreato_getVertices
    .word TDtextureCreato_measureShape
dll_data_relocs
dll_got_end

dll_text

glabel TDtextureCreato_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel TDtextureCreato_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel TDtextureCreato_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lh     $t6, 0x1A($a1)
/* 002C */ lui    $at, 0x4348
/* 0030 */ mtc1   $at, $f8
/* 0034 */ mtc1   $t6, $f4
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ cvt.s.w $f6, $f4
/* 0040 */ lbu    $t7, 0x80($v0)
/* 0044 */ ori    $t8, $t7, 0x1
/* 0048 */ sb     $t8, 0x80($v0)
/* 004C */ div.s  $f10, $f6, $f8
/* 0050 */ swc1   $f10, 0x28($v0)
/* 0054 */ jr     $ra
/* 0058 */ nop

# export 1
glabel TDtextureCreato_control
/* 005C */ lui    $gp, 0x0
/* 0060 */ ori    $gp, $gp, 0x0
/* 0064 */ nop
/* 0068 */ addiu  $sp, $sp, -0xB0
/* 006C */ sw     $s6, 0x54($sp)
/* 0070 */ or     $s6, $a0, $zero
/* 0074 */ sw     $ra, 0x5C($sp)
/* 0078 */ sw     $gp, 0x58($sp)
/* 007C */ sw     $s5, 0x50($sp)
/* 0080 */ sw     $s4, 0x4C($sp)
/* 0084 */ sw     $s3, 0x48($sp)
/* 0088 */ sw     $s2, 0x44($sp)
/* 008C */ sw     $s1, 0x40($sp)
/* 0090 */ sw     $s0, 0x3C($sp)
/* 0094 */ sdc1   $f22, 0x30($sp)
/* 0098 */ sdc1   $f20, 0x28($sp)
/* 009C */ lw     $t9, GOT_trackFindBlock($gp)
/* 00A0 */ lw     $s3, 0xB8($s6)
/* 00A4 */ lw     $s1, 0x4C($s6)
/* 00A8 */ addiu  $t6, $zero, -0x1
/* 00AC */ sw     $t6, 0x90($sp)
/* 00B0 */ lw     $a2, 0x14($s6)
/* 00B4 */ lwc1   $f14, 0x10($s6)
/* 00B8 */ jalr   $t9
/* 00BC */ lwc1   $f12, 0xC($s6)
/* 00C0 */ lw     $gp, 0x58($sp)
/* 00C4 */ or     $a0, $v0, $zero
/* 00C8 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x58($sp)
/* 00D8 */ beqz   $v0, .L308
/* 00DC */ or     $s0, $v0, $zero
/* 00E0 */ lh     $t7, 0x30($v0)
/* 00E4 */ andi   $t8, $t7, 0x8
/* 00E8 */ beql   $t8, $zero, .L30C
/* 00EC */ lw     $ra, 0x5C($sp)
/* 00F0 */ lbu    $v0, 0x80($s3)
/* 00F4 */ lui    $at, 0x4420
/* 00F8 */ andi   $t9, $v0, 0x1
/* 00FC */ beql   $t9, $zero, .L114
/* 0100 */ mtc1   $at, $f12
/* 0104 */ andi   $t0, $v0, 0xFFFE
/* 0108 */ b      .L308
/* 010C */ sb     $t0, 0x80($s3)
/* 0110 */ mtc1   $at, $f12
.L114:
/* 0114 */ lw     $at, GOT_D_80092A70($gp)
/* 0118 */ lwc1   $f4, 0xC($s6)
/* 011C */ addiu  $v0, $zero, 0x280
/* 0120 */ lwc1   $f0, 0x0($at)
/* 0124 */ lwc1   $f10, 0x14($s6)
/* 0128 */ lw     $t9, GOT_trackGetBlock($gp)
/* 012C */ sub.s  $f6, $f4, $f0
/* 0130 */ or     $a2, $zero, $zero
/* 0134 */ trunc.w.s $f8, $f6
/* 0138 */ mfc1   $t2, $f8
/* 013C */ nop
/* 0140 */ div    $zero, $t2, $v0
/* 0144 */ bnez   $v0, .L150
/* 0148 */ nop
/* 014C */ break  7
.L150:
/* 0150 */ addiu  $at, $zero, -0x1
/* 0154 */ bne    $v0, $at, .L168
/* 0158 */ lui    $at, 0x8000
/* 015C */ bne    $t2, $at, .L168
/* 0160 */ nop
/* 0164 */ break  6
.L168:
/* 0168 */ lw     $at, GOT_D_80092A74($gp)
/* 016C */ mflo   $a0
/* 0170 */ mtc1   $a0, $f4
/* 0174 */ lwc1   $f2, 0x0($at)
/* 0178 */ cvt.s.w $f6, $f4
/* 017C */ sub.s  $f16, $f10, $f2
/* 0180 */ mul.s  $f8, $f6, $f12
/* 0184 */ trunc.w.s $f18, $f16
/* 0188 */ add.s  $f20, $f8, $f0
/* 018C */ mfc1   $t4, $f18
/* 0190 */ nop
/* 0194 */ div    $zero, $t4, $v0
/* 0198 */ mflo   $a1
/* 019C */ mtc1   $a1, $f10
/* 01A0 */ bnez   $v0, .L1AC
/* 01A4 */ nop
/* 01A8 */ break  7
.L1AC:
/* 01AC */ addiu  $at, $zero, -0x1
/* 01B0 */ bne    $v0, $at, .L1C4
/* 01B4 */ lui    $at, 0x8000
/* 01B8 */ bne    $t4, $at, .L1C4
/* 01BC */ nop
/* 01C0 */ break  6
.L1C4:
/* 01C4 */ cvt.s.w $f16, $f10
/* 01C8 */ mul.s  $f18, $f16, $f12
/* 01CC */ jalr   $t9
/* 01D0 */ add.s  $f22, $f18, $f2
/* 01D4 */ lw     $a3, 0x7C($s3)
/* 01D8 */ lw     $gp, 0x58($sp)
/* 01DC */ beql   $a3, $zero, .L30C
/* 01E0 */ lw     $ra, 0x5C($sp)
/* 01E4 */ lw     $t9, GOT_text($gp)
/* 01E8 */ or     $a0, $s6, $zero
/* 01EC */ addiu  $a1, $sp, 0x90
/* 01F0 */ addiu  $t9, $t9, %lo(TDtextureCreato_findVertices)
/* 01F4 */ jalr   $t9
/* 01F8 */ addiu  $a2, $sp, 0x8C
/* 01FC */ lw     $gp, 0x58($sp)
/* 0200 */ lw     $a1, 0x90($sp)
/* 0204 */ or     $a0, $s6, $zero
/* 0208 */ lw     $t9, GOT_text($gp)
/* 020C */ addiu  $t9, $t9, %lo(TDtextureCreato_getVertices)
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ lw     $s1, 0x90($sp)
/* 021C */ lw     $t5, 0x8C($sp)
/* 0220 */ lw     $gp, 0x58($sp)
/* 0224 */ or     $s0, $v0, $zero
/* 0228 */ slt    $at, $s1, $t5
/* 022C */ beqz   $at, .L308
/* 0230 */ or     $s2, $s1, $zero
/* 0234 */ sll    $t6, $s1, 2
/* 0238 */ addu   $s1, $s3, $t6
/* 023C */ addiu  $s4, $s3, 0xC
/* 0240 */ addiu  $s5, $sp, 0x98
/* 0244 */ lh     $t7, 0x0($s0)
.L248:
/* 0248 */ or     $a0, $s6, $zero
/* 024C */ addiu  $a1, $sp, 0x9C
/* 0250 */ mtc1   $t7, $f4
/* 0254 */ or     $a2, $s3, $zero
/* 0258 */ or     $a3, $s4, $zero
/* 025C */ cvt.s.w $f6, $f4
/* 0260 */ add.s  $f8, $f6, $f20
/* 0264 */ swc1   $f8, 0x9C($sp)
/* 0268 */ lh     $t8, 0x2($s0)
/* 026C */ mtc1   $t8, $f10
/* 0270 */ nop
/* 0274 */ cvt.s.w $f16, $f10
/* 0278 */ swc1   $f16, 0xA0($sp)
/* 027C */ lh     $t9, 0x4($s0)
/* 0280 */ mtc1   $t9, $f18
/* 0284 */ lw     $t9, GOT_text($gp)
/* 0288 */ cvt.s.w $f4, $f18
/* 028C */ addiu  $t9, $t9, %lo(TDtextureCreato_calcShift)
/* 0290 */ add.s  $f6, $f4, $f22
/* 0294 */ swc1   $f6, 0xA4($sp)
/* 0298 */ lwc1   $f8, 0x20($s3)
/* 029C */ swc1   $f8, 0x10($sp)
/* 02A0 */ lwc1   $f10, 0x24($s3)
/* 02A4 */ swc1   $f10, 0x14($sp)
/* 02A8 */ lwc1   $f16, 0x28($s3)
/* 02AC */ swc1   $f16, 0x18($sp)
/* 02B0 */ lwc1   $f18, 0x18($s3)
/* 02B4 */ swc1   $f18, 0x1C($sp)
/* 02B8 */ lwc1   $f4, 0x1C($s3)
/* 02BC */ sw     $s5, 0x24($sp)
/* 02C0 */ jalr   $t9
/* 02C4 */ swc1   $f4, 0x20($sp)
/* 02C8 */ lh     $t0, 0x98($sp)
/* 02CC */ lh     $t1, 0x2C($s1)
/* 02D0 */ lw     $gp, 0x58($sp)
/* 02D4 */ addiu  $s2, $s2, 0x1
/* 02D8 */ addu   $t2, $t0, $t1
/* 02DC */ sh     $t2, 0x8($s0)
/* 02E0 */ lh     $t4, 0x2E($s1)
/* 02E4 */ lh     $t3, 0x9A($sp)
/* 02E8 */ addiu  $s1, $s1, 0x4
/* 02EC */ addiu  $s0, $s0, 0x10
/* 02F0 */ addu   $t5, $t3, $t4
/* 02F4 */ sh     $t5, -0x6($s0)
/* 02F8 */ lw     $t6, 0x8C($sp)
/* 02FC */ slt    $at, $s2, $t6
/* 0300 */ bnel   $at, $zero, .L248
/* 0304 */ lh     $t7, 0x0($s0)
.L308:
/* 0308 */ lw     $ra, 0x5C($sp)
.L30C:
/* 030C */ ldc1   $f20, 0x28($sp)
/* 0310 */ ldc1   $f22, 0x30($sp)
/* 0314 */ lw     $s0, 0x3C($sp)
/* 0318 */ lw     $s1, 0x40($sp)
/* 031C */ lw     $s2, 0x44($sp)
/* 0320 */ lw     $s3, 0x48($sp)
/* 0324 */ lw     $s4, 0x4C($sp)
/* 0328 */ lw     $s5, 0x50($sp)
/* 032C */ lw     $s6, 0x54($sp)
/* 0330 */ jr     $ra
/* 0334 */ addiu  $sp, $sp, 0xB0

# export 2
glabel TDtextureCreato_update
/* 0338 */ sw     $a0, 0x0($sp)
/* 033C */ jr     $ra
/* 0340 */ nop

# export 3
glabel TDtextureCreato_print
/* 0344 */ lui    $gp, 0x0
/* 0348 */ ori    $gp, $gp, 0x0
/* 034C */ nop
/* 0350 */ addiu  $sp, $sp, -0x28
/* 0354 */ sw     $ra, 0x24($sp)
/* 0358 */ sw     $gp, 0x20($sp)
/* 035C */ lb     $t6, 0x3F($sp)
/* 0360 */ lw     $t7, 0x38($sp)
/* 0364 */ lui    $at, 0x3F80
/* 0368 */ beql   $t6, $zero, .L38C
/* 036C */ lw     $ra, 0x24($sp)
/* 0370 */ lw     $t9, GOT_objDrawModel($gp)
/* 0374 */ mtc1   $at, $f18
/* 0378 */ sw     $t7, 0x10($sp)
/* 037C */ jalr   $t9
/* 0380 */ swc1   $f18, 0x14($sp)
/* 0384 */ lw     $gp, 0x20($sp)
/* 0388 */ lw     $ra, 0x24($sp)
.L38C:
/* 038C */ addiu  $sp, $sp, 0x28
/* 0390 */ jr     $ra
/* 0394 */ nop

# export 4
glabel TDtextureCreato_free
/* 0398 */ sw     $a0, 0x0($sp)
/* 039C */ sw     $a1, 0x4($sp)
/* 03A0 */ jr     $ra
/* 03A4 */ nop

# export 5
glabel TDtextureCreato_getModelFlags
/* 03A8 */ sw     $a0, 0x0($sp)
/* 03AC */ or     $v0, $zero, $zero
/* 03B0 */ jr     $ra
/* 03B4 */ nop

# export 6
glabel TDtextureCreato_getStateSize
/* 03B8 */ sw     $a0, 0x0($sp)
/* 03BC */ sw     $a1, 0x4($sp)
/* 03C0 */ addiu  $v0, $zero, 0x84
/* 03C4 */ jr     $ra
/* 03C8 */ nop

# shift of the texture at a point, so that it seems to lie behind the surface
glabel TDtextureCreato_calcShift
/* 03CC */ lui    $gp, 0x0
/* 03D0 */ ori    $gp, $gp, 0x0
/* 03D4 */ nop
/* 03D8 */ addiu  $sp, $sp, -0x58
/* 03DC */ sw     $ra, 0x2C($sp)
/* 03E0 */ sw     $gp, 0x28($sp)
/* 03E4 */ sw     $a0, 0x58($sp)
/* 03E8 */ sw     $a2, 0x60($sp)
/* 03EC */ sw     $a3, 0x64($sp)
/* 03F0 */ lw     $t9, GOT_camGetDirectionFrom($gp)
/* 03F4 */ lwc1   $f12, 0x0($a1)
/* 03F8 */ lwc1   $f14, 0x4($a1)
/* 03FC */ lw     $a2, 0x8($a1)
/* 0400 */ addiu  $t6, $sp, 0x50
/* 0404 */ addiu  $t7, $sp, 0x54
/* 0408 */ sw     $t7, 0x14($sp)
/* 040C */ sw     $t6, 0x10($sp)
/* 0410 */ jalr   $t9
/* 0414 */ addiu  $a3, $sp, 0x4C
/* 0418 */ lw     $v0, 0x60($sp)
/* 041C */ lw     $v1, 0x64($sp)
/* 0420 */ lw     $gp, 0x28($sp)
/* 0424 */ lw     $at, 0x0($v0)
/* 0428 */ addiu  $t2, $sp, 0x40
/* 042C */ lw     $t9, GOT_text($gp)
/* 0430 */ sw     $at, 0x0($sp)
/* 0434 */ lw     $a1, 0x4($v0)
/* 0438 */ addiu  $t9, $t9, %lo(TDtextureCreato_crossProduct)
/* 043C */ lw     $a0, 0x0($sp)
/* 0440 */ sw     $a1, 0x4($sp)
/* 0444 */ lw     $at, 0x8($v0)
/* 0448 */ sw     $at, 0x8($sp)
/* 044C */ lw     $at, 0x0($v1)
/* 0450 */ lw     $a2, 0x8($sp)
/* 0454 */ sw     $at, 0xC($sp)
/* 0458 */ lw     $t1, 0x4($v1)
/* 045C */ lw     $a3, 0xC($sp)
/* 0460 */ sw     $t1, 0x10($sp)
/* 0464 */ lw     $at, 0x8($v1)
/* 0468 */ sw     $t2, 0x18($sp)
/* 046C */ jalr   $t9
/* 0470 */ sw     $at, 0x14($sp)
/* 0474 */ lwc1   $f4, 0x4C($sp)
/* 0478 */ lwc1   $f6, 0x40($sp)
/* 047C */ lwc1   $f10, 0x50($sp)
/* 0480 */ lwc1   $f18, 0x44($sp)
/* 0484 */ mul.s  $f8, $f4, $f6
/* 0488 */ lw     $gp, 0x28($sp)
/* 048C */ lw     $v0, 0x60($sp)
/* 0490 */ mul.s  $f4, $f10, $f18
/* 0494 */ lwc1   $f18, 0x54($sp)
/* 0498 */ lwc1   $f10, 0x48($sp)
/* 049C */ lw     $v1, 0x64($sp)
/* 04A0 */ add.s  $f6, $f8, $f4
/* 04A4 */ mul.s  $f8, $f10, $f18
/* 04A8 */ mtc1   $zero, $f4
/* 04AC */ lwc1   $f10, 0x70($sp)
/* 04B0 */ add.s  $f0, $f8, $f6
/* 04B4 */ c.eq.s $f0, $f4
/* 04B8 */ nop
/* 04BC */ bc1fl  .L4D0
/* 04C0 */ div.s  $f0, $f10, $f0
/* 04C4 */ lw     $at, GOT_ro($gp)
/* 04C8 */ lwc1   $f0, %lo(ro_11C)($at)
/* 04CC */ div.s  $f0, $f10, $f0
.L4D0:
/* 04D0 */ lwc1   $f18, 0x4C($sp)
/* 04D4 */ lwc1   $f6, 0x50($sp)
/* 04D8 */ lwc1   $f10, 0x54($sp)
/* 04DC */ lui    $at, 0xC300
/* 04E0 */ mtc1   $at, $f14
/* 04E4 */ lui    $at, 0x4300
/* 04E8 */ mul.s  $f8, $f18, $f0
/* 04EC */ nop
/* 04F0 */ mul.s  $f4, $f6, $f0
/* 04F4 */ nop
/* 04F8 */ mul.s  $f18, $f10, $f0
/* 04FC */ swc1   $f8, 0x4C($sp)
/* 0500 */ swc1   $f4, 0x50($sp)
/* 0504 */ swc1   $f18, 0x54($sp)
/* 0508 */ lwc1   $f6, 0x0($v0)
/* 050C */ mul.s  $f10, $f8, $f6
/* 0510 */ lwc1   $f6, 0x4($v0)
/* 0514 */ mul.s  $f6, $f4, $f6
/* 0518 */ add.s  $f10, $f10, $f6
/* 051C */ lwc1   $f6, 0x8($v0)
/* 0520 */ mul.s  $f6, $f6, $f18
/* 0524 */ add.s  $f6, $f6, $f10
/* 0528 */ lwc1   $f10, 0x74($sp)
/* 052C */ div.s  $f2, $f6, $f10
/* 0530 */ lwc1   $f6, 0x6C($sp)
/* 0534 */ lwc1   $f10, 0x0($v1)
/* 0538 */ mul.s  $f2, $f2, $f6
/* 053C */ nop
/* 0540 */ mul.s  $f6, $f8, $f10
/* 0544 */ lwc1   $f8, 0x4($v1)
/* 0548 */ mul.s  $f10, $f4, $f8
/* 054C */ lwc1   $f8, 0x8($v1)
/* 0550 */ c.lt.s $f2, $f14
/* 0554 */ add.s  $f4, $f6, $f10
/* 0558 */ mul.s  $f6, $f8, $f18
/* 055C */ lwc1   $f8, 0x78($sp)
/* 0560 */ lwc1   $f18, 0x68($sp)
/* 0564 */ add.s  $f10, $f6, $f4
/* 0568 */ div.s  $f12, $f10, $f8
/* 056C */ mul.s  $f12, $f12, $f18
/* 0570 */ bc1f   .L588
/* 0574 */ nop
/* 0578 */ lui    $at, 0x4300
/* 057C */ mtc1   $at, $f16
/* 0580 */ b      .L5B0
/* 0584 */ mov.s  $f2, $f14
.L588:
/* 0588 */ mtc1   $at, $f16
/* 058C */ nop
/* 0590 */ c.lt.s $f16, $f2
/* 0594 */ nop
/* 0598 */ bc1fl  .L5AC
/* 059C */ mov.s  $f0, $f2
/* 05A0 */ b      .L5AC
/* 05A4 */ mov.s  $f0, $f16
/* 05A8 */ mov.s  $f0, $f2
.L5AC:
/* 05AC */ mov.s  $f2, $f0
.L5B0:
/* 05B0 */ c.lt.s $f12, $f14
/* 05B4 */ neg.s  $f10, $f2
/* 05B8 */ bc1f   .L5C8
/* 05BC */ trunc.w.s $f8, $f10
/* 05C0 */ b      .L5E8
/* 05C4 */ mov.s  $f12, $f14
.L5C8:
/* 05C8 */ c.lt.s $f16, $f12
/* 05CC */ nop
/* 05D0 */ bc1fl  .L5E4
/* 05D4 */ mov.s  $f0, $f12
/* 05D8 */ b      .L5E4
/* 05DC */ mov.s  $f0, $f16
/* 05E0 */ mov.s  $f0, $f12
.L5E4:
/* 05E4 */ mov.s  $f12, $f0
.L5E8:
/* 05E8 */ neg.s  $f6, $f12
/* 05EC */ lw     $v0, 0x7C($sp)
/* 05F0 */ trunc.w.s $f4, $f6
/* 05F4 */ mfc1   $t6, $f8
/* 05F8 */ mfc1   $t4, $f4
/* 05FC */ sh     $t6, 0x2($v0)
/* 0600 */ sh     $t4, 0x0($v0)
/* 0604 */ lw     $ra, 0x2C($sp)
/* 0608 */ jr     $ra
/* 060C */ addiu  $sp, $sp, 0x58

# cross product of two directions with length 1
glabel TDtextureCreato_crossProduct
/* 0610 */ lui    $gp, 0x0
/* 0614 */ ori    $gp, $gp, 0x0
/* 0618 */ nop
/* 061C */ addiu  $sp, $sp, -0x20
/* 0620 */ sw     $a0, 0x20($sp)
/* 0624 */ sw     $a1, 0x24($sp)
/* 0628 */ lwc1   $f12, 0x24($sp)
/* 062C */ lw     $a0, 0x38($sp)
/* 0630 */ sw     $ra, 0x1C($sp)
/* 0634 */ sw     $gp, 0x18($sp)
/* 0638 */ sw     $a2, 0x28($sp)
/* 063C */ sw     $a3, 0x2C($sp)
/* 0640 */ lwc1   $f14, 0x34($sp)
/* 0644 */ mul.s  $f0, $f12, $f14
/* 0648 */ lwc1   $f4, 0x28($sp)
/* 064C */ lwc1   $f6, 0x30($sp)
/* 0650 */ mul.s  $f2, $f4, $f6
/* 0654 */ sub.s  $f8, $f0, $f2
/* 0658 */ c.eq.s $f2, $f0
/* 065C */ swc1   $f8, 0x0($a0)
/* 0660 */ lwc1   $f16, 0x2C($sp)
/* 0664 */ lwc1   $f10, 0x28($sp)
/* 0668 */ lwc1   $f4, 0x20($sp)
/* 066C */ mul.s  $f18, $f10, $f16
/* 0670 */ nop
/* 0674 */ mul.s  $f6, $f4, $f14
/* 0678 */ sub.s  $f8, $f18, $f6
/* 067C */ swc1   $f8, 0x4($a0)
/* 0680 */ lwc1   $f16, 0x30($sp)
/* 0684 */ lwc1   $f10, 0x20($sp)
/* 0688 */ lwc1   $f18, 0x2C($sp)
/* 068C */ mul.s  $f4, $f10, $f16
/* 0690 */ nop
/* 0694 */ mul.s  $f6, $f12, $f18
/* 0698 */ sub.s  $f8, $f4, $f6
/* 069C */ bc1f   .L6D0
/* 06A0 */ swc1   $f8, 0x8($a0)
/* 06A4 */ mtc1   $zero, $f0
/* 06A8 */ lwc1   $f10, 0x4($a0)
/* 06AC */ c.eq.s $f0, $f10
/* 06B0 */ nop
/* 06B4 */ bc1f   .L6D0
/* 06B8 */ nop
/* 06BC */ lwc1   $f16, 0x8($a0)
/* 06C0 */ c.eq.s $f0, $f16
/* 06C4 */ nop
/* 06C8 */ bc1tl  .L6EC
/* 06CC */ lw     $ra, 0x1C($sp)
.L6D0:
/* 06D0 */ lw     $t9, GOT_guNormalize($gp)
/* 06D4 */ addiu  $a1, $a0, 0x4
/* 06D8 */ addiu  $a2, $a0, 0x8
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ lw     $gp, 0x18($sp)
/* 06E8 */ lw     $ra, 0x1C($sp)
.L6EC:
/* 06EC */ addiu  $sp, $sp, 0x20
/* 06F0 */ jr     $ra
/* 06F4 */ nop

# first and last vertex of its shape in the map block
glabel TDtextureCreato_findVertices
/* 06F8 */ lui    $gp, 0x0
/* 06FC */ ori    $gp, $gp, 0x0
/* 0700 */ nop
/* 0704 */ addiu  $sp, $sp, -0x28
/* 0708 */ sw     $s1, 0x1C($sp)
/* 070C */ sw     $s0, 0x18($sp)
/* 0710 */ or     $s0, $a1, $zero
/* 0714 */ or     $s1, $a2, $zero
/* 0718 */ sw     $ra, 0x24($sp)
/* 071C */ sw     $gp, 0x20($sp)
/* 0720 */ lw     $t9, GOT_trackFindBlock($gp)
/* 0724 */ lwc1   $f12, 0xC($a0)
/* 0728 */ lwc1   $f14, 0x10($a0)
/* 072C */ lw     $a2, 0x14($a0)
/* 0730 */ jalr   $t9
/* 0734 */ sw     $a3, 0x34($sp)
/* 0738 */ lw     $gp, 0x20($sp)
/* 073C */ or     $a0, $v0, $zero
/* 0740 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0744 */ jalr   $t9
/* 0748 */ nop
/* 074C */ lw     $gp, 0x20($sp)
/* 0750 */ lw     $a3, 0x34($sp)
/* 0754 */ beqz   $v0, .L7C4
/* 0758 */ or     $a1, $v0, $zero
/* 075C */ lh     $t6, 0x30($v0)
/* 0760 */ andi   $t7, $t6, 0x8
/* 0764 */ beql   $t7, $zero, .L7C8
/* 0768 */ lw     $ra, 0x24($sp)
/* 076C */ lh     $t8, 0x36($v0)
/* 0770 */ lw     $v1, 0xC($v0)
/* 0774 */ lui    $v0, 0x10
/* 0778 */ blez   $t8, .L7C4
/* 077C */ or     $a0, $zero, $zero
/* 0780 */ lbu    $t9, 0x14($v1)
.L784:
/* 0784 */ bnel   $a3, $t9, .L7B0
/* 0788 */ lh     $t4, 0x36($a1)
/* 078C */ lw     $t0, 0x0($v1)
/* 0790 */ and    $t1, $t0, $v0
/* 0794 */ beql   $t1, $zero, .L7B0
/* 0798 */ lh     $t4, 0x36($a1)
/* 079C */ lh     $t2, 0x4($v1)
/* 07A0 */ sw     $t2, 0x0($s0)
/* 07A4 */ lh     $t3, 0x1C($v1)
/* 07A8 */ sw     $t3, 0x0($s1)
/* 07AC */ lh     $t4, 0x36($a1)
.L7B0:
/* 07B0 */ addiu  $a0, $a0, 0x1
/* 07B4 */ addiu  $v1, $v1, 0x18
/* 07B8 */ slt    $at, $a0, $t4
/* 07BC */ bnel   $at, $zero, .L784
/* 07C0 */ lbu    $t9, 0x14($v1)
.L7C4:
/* 07C4 */ lw     $ra, 0x24($sp)
.L7C8:
/* 07C8 */ lw     $s0, 0x18($sp)
/* 07CC */ lw     $s1, 0x1C($sp)
/* 07D0 */ jr     $ra
/* 07D4 */ addiu  $sp, $sp, 0x28

# address in the copy of the vertices that is not drawn now
glabel TDtextureCreato_getVertices
/* 07D8 */ lui    $gp, 0x0
/* 07DC */ ori    $gp, $gp, 0x0
/* 07E0 */ nop
/* 07E4 */ addiu  $sp, $sp, -0x20
/* 07E8 */ sw     $ra, 0x1C($sp)
/* 07EC */ sw     $gp, 0x18($sp)
/* 07F0 */ sw     $a1, 0x24($sp)
/* 07F4 */ lw     $t9, GOT_trackFindBlock($gp)
/* 07F8 */ lwc1   $f12, 0xC($a0)
/* 07FC */ lwc1   $f14, 0x10($a0)
/* 0800 */ jalr   $t9
/* 0804 */ lw     $a2, 0x14($a0)
/* 0808 */ lw     $gp, 0x18($sp)
/* 080C */ or     $a0, $v0, $zero
/* 0810 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0814 */ jalr   $t9
/* 0818 */ nop
/* 081C */ lw     $gp, 0x18($sp)
/* 0820 */ beqz   $v0, .L838
/* 0824 */ or     $a0, $v0, $zero
/* 0828 */ lh     $t6, 0x30($v0)
/* 082C */ andi   $t7, $t6, 0x8
/* 0830 */ bnel   $t7, $zero, .L844
/* 0834 */ lh     $t8, 0x30($a0)
.L838:
/* 0838 */ b      .L864
/* 083C */ or     $v0, $zero, $zero
/* 0840 */ lh     $t8, 0x30($a0)
.L844:
/* 0844 */ lw     $t3, 0x24($sp)
/* 0848 */ andi   $t9, $t8, 0x1
/* 084C */ xori   $t0, $t9, 0x1
/* 0850 */ sll    $t1, $t0, 2
/* 0854 */ addu   $t2, $a0, $t1
/* 0858 */ lw     $v1, 0x20($t2)
/* 085C */ sll    $t4, $t3, 4
/* 0860 */ addu   $v0, $t4, $v1
.L864:
/* 0864 */ lw     $ra, 0x1C($sp)
/* 0868 */ addiu  $sp, $sp, 0x20
/* 086C */ jr     $ra
/* 0870 */ nop

# largest extent in x, y, z and texture; called by nothing
glabel TDtextureCreato_measureShape
/* 0874 */ lui    $gp, 0x0
/* 0878 */ ori    $gp, $gp, 0x0
/* 087C */ nop
/* 0880 */ addiu  $sp, $sp, -0x20
/* 0884 */ sw     $s0, 0x4($sp)
/* 0888 */ or     $s0, $a1, $zero
/* 088C */ sw     $a2, 0x28($sp)
/* 0890 */ sw     $a3, 0x2C($sp)
/* 0894 */ lh     $t6, 0x10($a0)
/* 0898 */ lh     $t9, 0x12($a0)
/* 089C */ lh     $t3, 0x14($a0)
/* 08A0 */ or     $v0, $a0, $zero
/* 08A4 */ lh     $t7, 0x0($v0)
/* 08A8 */ lh     $t1, 0x2($v0)
/* 08AC */ lh     $t4, 0x4($v0)
/* 08B0 */ subu   $t8, $t6, $t7
/* 08B4 */ mtc1   $t8, $f18
/* 08B8 */ lh     $t6, 0x18($a0)
/* 08BC */ lh     $t7, 0x8($v0)
/* 08C0 */ cvt.s.w $f0, $f18
/* 08C4 */ subu   $t2, $t9, $t1
/* 08C8 */ mtc1   $t2, $f18
/* 08CC */ subu   $t8, $t6, $t7
/* 08D0 */ sh     $t8, 0xC($sp)
/* 08D4 */ cvt.s.w $f2, $f18
/* 08D8 */ lh     $t9, 0x1A($a0)
/* 08DC */ lh     $t1, 0xA($v0)
/* 08E0 */ subu   $t5, $t3, $t4
/* 08E4 */ mtc1   $t5, $f18
/* 08E8 */ addiu  $s0, $s0, -0x2
/* 08EC */ or     $t0, $s0, $zero
/* 08F0 */ cvt.s.w $f12, $f18
/* 08F4 */ subu   $t2, $t9, $t1
/* 08F8 */ sh     $t2, 0xE($sp)
/* 08FC */ addiu  $a0, $a0, 0x20
/* 0900 */ beqz   $s0, .LADC
/* 0904 */ addiu  $s0, $s0, -0x1
/* 0908 */ mtc1   $zero, $f16
/* 090C */ nop
.L910:
/* 0910 */ lh     $t3, 0x0($a0)
/* 0914 */ lh     $t4, 0x0($v0)
/* 0918 */ lh     $v1, 0x2($v0)
/* 091C */ lh     $a1, 0x4($v0)
/* 0920 */ subu   $a3, $t3, $t4
/* 0924 */ sll    $t5, $a3, 16
/* 0928 */ sra    $t6, $t5, 16
/* 092C */ or     $a3, $t6, $zero
/* 0930 */ bltz   $t6, .L940
/* 0934 */ lh     $a2, 0x8($v0)
/* 0938 */ b      .L944
/* 093C */ or     $t0, $t6, $zero
.L940:
/* 0940 */ negu   $t0, $a3
.L944:
/* 0944 */ c.le.s $f16, $f0
/* 0948 */ mtc1   $t0, $f10
/* 094C */ bc1f   .L95C
/* 0950 */ cvt.s.w $f18, $f10
/* 0954 */ b      .L960
/* 0958 */ mov.s  $f14, $f0
.L95C:
/* 095C */ neg.s  $f14, $f0
.L960:
/* 0960 */ c.lt.s $f14, $f18
/* 0964 */ nop
/* 0968 */ bc1fl  .L980
/* 096C */ lh     $t7, 0x2($a0)
/* 0970 */ mtc1   $a3, $f4
/* 0974 */ nop
/* 0978 */ cvt.s.w $f0, $f4
/* 097C */ lh     $t7, 0x2($a0)
.L980:
/* 0980 */ subu   $a3, $t7, $v1
/* 0984 */ sll    $t8, $a3, 16
/* 0988 */ sra    $t9, $t8, 16
/* 098C */ or     $a3, $t9, $zero
/* 0990 */ bltz   $t9, .L9A0
/* 0994 */ lh     $t7, 0xC($sp)
/* 0998 */ b      .L9A4
/* 099C */ or     $t0, $t9, $zero
.L9A0:
/* 09A0 */ negu   $t0, $a3
.L9A4:
/* 09A4 */ c.le.s $f16, $f2
/* 09A8 */ mtc1   $t0, $f6
/* 09AC */ bc1f   .L9BC
/* 09B0 */ cvt.s.w $f8, $f6
/* 09B4 */ b      .L9C0
/* 09B8 */ mov.s  $f14, $f2
.L9BC:
/* 09BC */ neg.s  $f14, $f2
.L9C0:
/* 09C0 */ c.lt.s $f14, $f8
/* 09C4 */ nop
/* 09C8 */ bc1fl  .L9E0
/* 09CC */ lh     $t1, 0x4($a0)
/* 09D0 */ mtc1   $a3, $f10
/* 09D4 */ nop
/* 09D8 */ cvt.s.w $f2, $f10
/* 09DC */ lh     $t1, 0x4($a0)
.L9E0:
/* 09E0 */ subu   $a3, $t1, $a1
/* 09E4 */ sll    $t2, $a3, 16
/* 09E8 */ sra    $t3, $t2, 16
/* 09EC */ bltz   $t3, .L9FC
/* 09F0 */ or     $a3, $t3, $zero
/* 09F4 */ b      .LA00
/* 09F8 */ or     $t0, $t3, $zero
.L9FC:
/* 09FC */ negu   $t0, $a3
.LA00:
/* 0A00 */ c.le.s $f16, $f12
/* 0A04 */ mtc1   $t0, $f18
/* 0A08 */ lh     $t0, 0xC($sp)
/* 0A0C */ bc1f   .LA1C
/* 0A10 */ cvt.s.w $f4, $f18
/* 0A14 */ b      .LA20
/* 0A18 */ mov.s  $f14, $f12
.LA1C:
/* 0A1C */ neg.s  $f14, $f12
.LA20:
/* 0A20 */ c.lt.s $f14, $f4
/* 0A24 */ negu   $t0, $t0
/* 0A28 */ bc1fl  .LA40
/* 0A2C */ lh     $t4, 0x8($a0)
/* 0A30 */ mtc1   $a3, $f6
/* 0A34 */ nop
/* 0A38 */ cvt.s.w $f12, $f6
/* 0A3C */ lh     $t4, 0x8($a0)
.LA40:
/* 0A40 */ subu   $a3, $t4, $a2
/* 0A44 */ sll    $t5, $a3, 16
/* 0A48 */ sra    $t6, $t5, 16
/* 0A4C */ bltz   $t6, .LA5C
/* 0A50 */ or     $a3, $t6, $zero
/* 0A54 */ b      .LA60
/* 0A58 */ or     $v1, $t6, $zero
.LA5C:
/* 0A5C */ negu   $v1, $a3
.LA60:
/* 0A60 */ bltz   $t7, .LA70
/* 0A64 */ nop
/* 0A68 */ b      .LA70
/* 0A6C */ or     $t0, $t7, $zero
.LA70:
/* 0A70 */ slt    $at, $t0, $v1
/* 0A74 */ beql   $at, $zero, .LA84
/* 0A78 */ lh     $t8, 0xA($a0)
/* 0A7C */ sh     $a3, 0xC($sp)
/* 0A80 */ lh     $t8, 0xA($a0)
.LA84:
/* 0A84 */ lh     $t9, 0xA($v0)
/* 0A88 */ lh     $t3, 0xE($sp)
/* 0A8C */ addiu  $a0, $a0, 0x10
/* 0A90 */ subu   $a3, $t8, $t9
/* 0A94 */ sll    $t1, $a3, 16
/* 0A98 */ sra    $t2, $t1, 16
/* 0A9C */ bltz   $t2, .LAAC
/* 0AA0 */ or     $a3, $t2, $zero
/* 0AA4 */ b      .LAB0
/* 0AA8 */ or     $v1, $t2, $zero
.LAAC:
/* 0AAC */ negu   $v1, $a3
.LAB0:
/* 0AB0 */ bltz   $t3, .LAC0
/* 0AB4 */ lh     $t0, 0xE($sp)
/* 0AB8 */ b      .LAC4
/* 0ABC */ or     $t0, $t3, $zero
.LAC0:
/* 0AC0 */ negu   $t0, $t0
.LAC4:
/* 0AC4 */ slt    $at, $t0, $v1
/* 0AC8 */ beqz   $at, .LAD4
/* 0ACC */ or     $t0, $s0, $zero
/* 0AD0 */ sh     $a3, 0xE($sp)
.LAD4:
/* 0AD4 */ bnez   $s0, .L910
/* 0AD8 */ addiu  $s0, $s0, -0x1
.LADC:
/* 0ADC */ lw     $t4, 0x28($sp)
/* 0AE0 */ mtc1   $zero, $f14
/* 0AE4 */ swc1   $f2, 0x4($t4)
/* 0AE8 */ swc1   $f14, 0x0($t4)
/* 0AEC */ swc1   $f14, 0x8($t4)
/* 0AF0 */ lw     $t5, 0x2C($sp)
/* 0AF4 */ swc1   $f0, 0x0($t5)
/* 0AF8 */ swc1   $f14, 0x4($t5)
/* 0AFC */ swc1   $f12, 0x8($t5)
/* 0B00 */ lh     $t6, 0xE($sp)
/* 0B04 */ lw     $t7, 0x30($sp)
/* 0B08 */ mtc1   $t6, $f8
/* 0B0C */ nop
/* 0B10 */ cvt.s.w $f10, $f8
/* 0B14 */ swc1   $f10, 0x0($t7)
/* 0B18 */ lh     $t8, 0xC($sp)
/* 0B1C */ lw     $t9, 0x34($sp)
/* 0B20 */ mtc1   $t8, $f18
/* 0B24 */ nop
/* 0B28 */ cvt.s.w $f4, $f18
/* 0B2C */ swc1   $f4, 0x0($t9)
/* 0B30 */ lw     $s0, 0x4($sp)
/* 0B34 */ jr     $ra
/* 0B38 */ addiu  $sp, $sp, 0x20
/* 0B3C */ nop

dll_rodata
ro_0:
    .asciz " WARNING 3D Tex WALL: exceeded maximumm no of vertices \n"
    .balign 4
    .asciz "\n tex s %i t %i \n"
    .balign 4
    .asciz " Vec %i %i %i \n"
    .balign 4
    .asciz " tex t %f tex s %f "
    .balign 4
    .asciz "\nT  Vec %f %f %f \n"
    .balign 4
    .asciz "\nS  Vec %f %f %f \n"
    .balign 4
    .asciz "\n WARNING : TDtexture cannot find a horiztonal or vertical vector \n"
    .balign 4
    .asciz " ERROR: Wrong block has been obtained "
    .balign 4
    .asciz " Cannot Load Block "
    .balign 4
ro_11C:
    .word 0x3A83126F  # 0.001f
