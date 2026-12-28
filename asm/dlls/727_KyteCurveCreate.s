# DLL 727 (id 0x8206): KyteCurveCreate (objects: KyteCurveCreate)
# text 0x9F0, rodata 0x60, data 0x530, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   KyteCurveCreate_ctor
dll_dtor   KyteCurveCreate_dtor
dll_export KyteCurveCreate_setup  # 0
dll_export KyteCurveCreate_control  # 1
dll_export KyteCurveCreate_update  # 2
dll_export KyteCurveCreate_print  # 3
dll_export KyteCurveCreate_free  # 4
dll_export KyteCurveCreate_getModelFlags  # 5
dll_export KyteCurveCreate_getStateSize  # 6
dll_header_end

dll_got
got_import objExists, 0x10
got_import objFreeObject, 0x14
got_import joyGetPressed, 0x18
got_import objDrawModel, 0x1C
got_import objNewPlacement, 0x20
got_import dllMissingImport_508, 0x24
got_import objSetupObject, 0x28
got_import dllMissingImport_509, 0x2C
got_import dllMissingImport_510, 0x30
got_import mtxfFromTransform, 0x34
got_import mtxfTransformPoint, 0x38
got_import sqrtf, 0x3C
dll_gp_relocs
    .word KyteCurveCreate_setup
    .word KyteCurveCreate_control
    .word KyteCurveCreate_print
    .word KyteCurveCreate_setPointCount
    .word KyteCurveCreate_placePoints
dll_data_relocs
    .word data_4F0
    .word data_4F8
    .word data_500
    .word data_508
    .word data_510
    .word data_518
    .word data_520
dll_got_end

dll_text

glabel KyteCurveCreate_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KyteCurveCreate_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KyteCurveCreate_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x60
/* 0028 */ sw     $s2, 0x2C($sp)
/* 002C */ sw     $s1, 0x28($sp)
/* 0030 */ or     $s1, $a1, $zero
/* 0034 */ or     $s2, $a0, $zero
/* 0038 */ sw     $ra, 0x34($sp)
/* 003C */ sw     $gp, 0x30($sp)
/* 0040 */ sw     $s0, 0x24($sp)
/* 0044 */ sw     $a2, 0x68($sp)
/* 0048 */ lb     $t6, 0x1B($s1)
/* 004C */ lw     $s0, 0xB8($s2)
/* 0050 */ lui    $at, 0x4F80
/* 0054 */ sll    $t7, $t6, 8
/* 0058 */ sh     $t7, 0x0($s2)
/* 005C */ lb     $t8, 0x1A($s1)
/* 0060 */ sll    $t9, $t8, 8
/* 0064 */ sh     $t9, 0x2($s2)
/* 0068 */ lb     $t2, 0x19($s1)
/* 006C */ sll    $t3, $t2, 8
/* 0070 */ sh     $t3, 0x4($s2)
/* 0074 */ lbu    $t4, 0x1C($s1)
/* 0078 */ mtc1   $t4, $f4
/* 007C */ bgez   $t4, .L90
/* 0080 */ cvt.s.w $f6, $f4
/* 0084 */ mtc1   $at, $f8
/* 0088 */ nop
/* 008C */ add.s  $f6, $f6, $f8
.L90:
/* 0090 */ swc1   $f6, 0x50($sp)
/* 0094 */ lbu    $t5, 0x1E($s1)
/* 0098 */ lui    $at, 0x4F80
/* 009C */ mtc1   $t5, $f10
/* 00A0 */ bgez   $t5, .LB4
/* 00A4 */ cvt.s.w $f16, $f10
/* 00A8 */ mtc1   $at, $f18
/* 00AC */ nop
/* 00B0 */ add.s  $f16, $f16, $f18
.LB4:
/* 00B4 */ swc1   $f16, 0x54($sp)
/* 00B8 */ lbu    $t6, 0x1D($s1)
/* 00BC */ lui    $at, 0x4F80
/* 00C0 */ mtc1   $t6, $f4
/* 00C4 */ bgez   $t6, .LD8
/* 00C8 */ cvt.s.w $f8, $f4
/* 00CC */ mtc1   $at, $f6
/* 00D0 */ nop
/* 00D4 */ add.s  $f8, $f8, $f6
.LD8:
/* 00D8 */ swc1   $f8, 0x58($sp)
/* 00DC */ lb     $t1, 0x18($s1)
/* 00E0 */ addiu  $at, $zero, 0x7
/* 00E4 */ lw     $t8, 0x68($sp)
/* 00E8 */ divu   $zero, $t1, $at
/* 00EC */ mfhi   $t7
/* 00F0 */ or     $t1, $t7, $zero
/* 00F4 */ beql   $t8, $zero, .L1AC
/* 00F8 */ lwc1   $f4, 0x50($sp)
/* 00FC */ lw     $t9, 0x50($s0)
/* 0100 */ lwc1   $f10, 0x50($sp)
/* 0104 */ beql   $t9, $zero, .L1AC
/* 0108 */ lwc1   $f4, 0x50($sp)
/* 010C */ mtc1   $zero, $f0
/* 0110 */ lwc1   $f18, 0x54($sp)
/* 0114 */ c.eq.s $f0, $f10
/* 0118 */ nop
/* 011C */ bc1tl  .L1AC
/* 0120 */ lwc1   $f4, 0x50($sp)
/* 0124 */ c.eq.s $f0, $f18
/* 0128 */ lwc1   $f16, 0x58($sp)
/* 012C */ bc1tl  .L1AC
/* 0130 */ lwc1   $f4, 0x50($sp)
/* 0134 */ c.eq.s $f0, $f16
/* 0138 */ addiu  $a1, $s0, 0x50
/* 013C */ or     $a2, $s0, $zero
/* 0140 */ addiu  $a3, $sp, 0x50
/* 0144 */ bc1tl  .L1AC
/* 0148 */ lwc1   $f4, 0x50($sp)
/* 014C */ lw     $t3, GOT_data($gp)
/* 0150 */ sll    $t2, $t7, 3
/* 0154 */ lw     $v0, 0xAC($s0)
/* 0158 */ addiu  $t3, $t3, %lo(data_4EC)
/* 015C */ addu   $v1, $t2, $t3
/* 0160 */ lw     $a0, 0x0($v1)
/* 0164 */ slt    $at, $v0, $a0
/* 0168 */ beqz   $at, .L178
/* 016C */ or     $t0, $a0, $zero
/* 0170 */ b      .L178
/* 0174 */ or     $t0, $v0, $zero
.L178:
/* 0178 */ lw     $t9, GOT_text($gp)
/* 017C */ lhu    $t4, 0x20($s1)
/* 0180 */ lw     $t5, 0x4($v1)
/* 0184 */ addiu  $t9, $t9, %lo(KyteCurveCreate_placePoints)
/* 0188 */ sw     $t1, 0x4C($sp)
/* 018C */ sw     $t0, 0x14($sp)
/* 0190 */ or     $a0, $s2, $zero
/* 0194 */ sw     $t4, 0x10($sp)
/* 0198 */ jalr   $t9
/* 019C */ sw     $t5, 0x18($sp)
/* 01A0 */ lw     $gp, 0x30($sp)
/* 01A4 */ lw     $t1, 0x4C($sp)
/* 01A8 */ lwc1   $f4, 0x50($sp)
.L1AC:
/* 01AC */ mtc1   $zero, $f0
/* 01B0 */ swc1   $f4, 0xA0($s0)
/* 01B4 */ lwc1   $f6, 0x54($sp)
/* 01B8 */ swc1   $f6, 0xA4($s0)
/* 01BC */ lwc1   $f8, 0x58($sp)
/* 01C0 */ swc1   $f8, 0xA8($s0)
/* 01C4 */ lw     $t6, 0x68($sp)
/* 01C8 */ beql   $t6, $zero, .L254
/* 01CC */ lw     $ra, 0x34($sp)
/* 01D0 */ lw     $t7, 0xAC($s0)
/* 01D4 */ bnel   $t7, $zero, .L254
/* 01D8 */ lw     $ra, 0x34($sp)
/* 01DC */ lwc1   $f10, 0xA0($s0)
/* 01E0 */ c.eq.s $f0, $f10
/* 01E4 */ nop
/* 01E8 */ bc1tl  .L254
/* 01EC */ lw     $ra, 0x34($sp)
/* 01F0 */ lwc1   $f18, 0xA4($s0)
/* 01F4 */ c.eq.s $f0, $f18
/* 01F8 */ nop
/* 01FC */ bc1tl  .L254
/* 0200 */ lw     $ra, 0x34($sp)
/* 0204 */ lwc1   $f16, 0xA8($s0)
/* 0208 */ or     $a0, $s2, $zero
/* 020C */ addiu  $a1, $s0, 0xAC
/* 0210 */ c.eq.s $f0, $f16
/* 0214 */ nop
/* 0218 */ bc1tl  .L254
/* 021C */ lw     $ra, 0x34($sp)
/* 0220 */ lw     $t9, GOT_data($gp)
/* 0224 */ sll    $t8, $t1, 3
/* 0228 */ addiu  $a2, $s0, 0x50
/* 022C */ addiu  $t9, $t9, %lo(data_4EC)
/* 0230 */ addu   $t2, $t8, $t9
/* 0234 */ lw     $t9, GOT_text($gp)
/* 0238 */ lw     $t3, 0x0($t2)
/* 023C */ or     $a3, $s0, $zero
/* 0240 */ addiu  $t9, $t9, %lo(KyteCurveCreate_setPointCount)
/* 0244 */ jalr   $t9
/* 0248 */ sw     $t3, 0x10($sp)
/* 024C */ lw     $gp, 0x30($sp)
/* 0250 */ lw     $ra, 0x34($sp)
.L254:
/* 0254 */ lw     $s0, 0x24($sp)
/* 0258 */ lw     $s1, 0x28($sp)
/* 025C */ lw     $s2, 0x2C($sp)
/* 0260 */ jr     $ra
/* 0264 */ addiu  $sp, $sp, 0x60

# export 1
glabel KyteCurveCreate_control
/* 0268 */ lui    $gp, 0x0
/* 026C */ ori    $gp, $gp, 0x0
/* 0270 */ nop
/* 0274 */ addiu  $sp, $sp, -0x48
/* 0278 */ sw     $ra, 0x34($sp)
/* 027C */ sw     $gp, 0x30($sp)
/* 0280 */ sw     $s2, 0x2C($sp)
/* 0284 */ sw     $s1, 0x28($sp)
/* 0288 */ sw     $s0, 0x24($sp)
/* 028C */ sw     $a0, 0x48($sp)
/* 0290 */ lw     $t6, 0x48($sp)
/* 0294 */ addiu  $at, $zero, 0x7
/* 0298 */ lw     $t7, 0x4C($t6)
/* 029C */ sw     $t7, 0x44($sp)
/* 02A0 */ lb     $t8, 0x18($t7)
/* 02A4 */ lw     $s2, 0xB8($t6)
/* 02A8 */ divu   $zero, $t8, $at
/* 02AC */ mfhi   $t9
/* 02B0 */ sw     $t9, 0x38($sp)
/* 02B4 */ lw     $v0, 0xAC($s2)
/* 02B8 */ slti   $at, $v0, 0x14
/* 02BC */ beqz   $at, .L318
/* 02C0 */ or     $v1, $v0, $zero
/* 02C4 */ sll    $s1, $v1, 2
/* 02C8 */ addu   $s0, $s2, $s1
.L2CC:
/* 02CC */ lw     $a0, 0x0($s0)
/* 02D0 */ beql   $a0, $zero, .L308
/* 02D4 */ addiu  $s1, $s1, 0x4
/* 02D8 */ lw     $t9, GOT_objExists($gp)
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ beqz   $v0, .L304
/* 02E8 */ lw     $gp, 0x30($sp)
/* 02EC */ lw     $t9, GOT_objFreeObject($gp)
/* 02F0 */ lw     $a0, 0x0($s0)
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ lw     $gp, 0x30($sp)
/* 0300 */ sw     $zero, 0x0($s0)
.L304:
/* 0304 */ addiu  $s1, $s1, 0x4
.L308:
/* 0308 */ slti   $at, $s1, 0x50
/* 030C */ bnez   $at, .L2CC
/* 0310 */ addiu  $s0, $s0, 0x4
/* 0314 */ lw     $v0, 0xAC($s2)
.L318:
/* 0318 */ lw     $t0, 0x38($sp)
/* 031C */ lw     $t2, GOT_data($gp)
/* 0320 */ sll    $t1, $t0, 3
/* 0324 */ addiu  $t2, $t2, %lo(data_4EC)
/* 0328 */ addu   $s0, $t1, $t2
/* 032C */ lw     $v1, 0x0($s0)
/* 0330 */ beq    $v0, $v1, .L3A0
/* 0334 */ nop
/* 0338 */ mtc1   $zero, $f0
/* 033C */ lwc1   $f4, 0xA0($s2)
/* 0340 */ c.eq.s $f0, $f4
/* 0344 */ nop
/* 0348 */ bc1t   .L3A0
/* 034C */ nop
/* 0350 */ lwc1   $f6, 0xA4($s2)
/* 0354 */ c.eq.s $f0, $f6
/* 0358 */ nop
/* 035C */ bc1t   .L3A0
/* 0360 */ nop
/* 0364 */ lwc1   $f8, 0xA8($s2)
/* 0368 */ lw     $a0, 0x48($sp)
/* 036C */ addiu  $a1, $s2, 0xAC
/* 0370 */ c.eq.s $f0, $f8
/* 0374 */ nop
/* 0378 */ bc1t   .L3A0
/* 037C */ nop
/* 0380 */ lw     $t9, GOT_text($gp)
/* 0384 */ addiu  $a2, $s2, 0x50
/* 0388 */ or     $a3, $s2, $zero
/* 038C */ addiu  $t9, $t9, %lo(KyteCurveCreate_setPointCount)
/* 0390 */ jalr   $t9
/* 0394 */ sw     $v1, 0x10($sp)
/* 0398 */ lw     $gp, 0x30($sp)
/* 039C */ lw     $v0, 0xAC($s2)
.L3A0:
/* 03A0 */ beqz   $v0, .L3E0
/* 03A4 */ lw     $a0, 0x48($sp)
/* 03A8 */ lw     $t3, 0x44($sp)
/* 03AC */ lw     $t9, GOT_text($gp)
/* 03B0 */ lw     $t5, 0x0($s0)
/* 03B4 */ lw     $t6, 0x4($s0)
/* 03B8 */ lhu    $t4, 0x20($t3)
/* 03BC */ addiu  $t9, $t9, %lo(KyteCurveCreate_placePoints)
/* 03C0 */ addiu  $a1, $s2, 0x50
/* 03C4 */ or     $a2, $s2, $zero
/* 03C8 */ addiu  $a3, $s2, 0xA0
/* 03CC */ sw     $t5, 0x14($sp)
/* 03D0 */ sw     $t6, 0x18($sp)
/* 03D4 */ jalr   $t9
/* 03D8 */ sw     $t4, 0x10($sp)
/* 03DC */ lw     $gp, 0x30($sp)
.L3E0:
/* 03E0 */ lw     $t9, GOT_joyGetPressed($gp)
/* 03E4 */ or     $a0, $zero, $zero
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ andi   $t7, $v0, 0x4000
/* 03F4 */ beqz   $t7, .L410
/* 03F8 */ lw     $gp, 0x30($sp)
/* 03FC */ lw     $t9, GOT_objFreeObject($gp)
/* 0400 */ lw     $a0, 0x48($sp)
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x30($sp)
.L410:
/* 0410 */ lw     $ra, 0x34($sp)
/* 0414 */ lw     $s0, 0x24($sp)
/* 0418 */ lw     $s1, 0x28($sp)
/* 041C */ lw     $s2, 0x2C($sp)
/* 0420 */ jr     $ra
/* 0424 */ addiu  $sp, $sp, 0x48

# export 2
glabel KyteCurveCreate_update
/* 0428 */ sw     $a0, 0x0($sp)
/* 042C */ jr     $ra
/* 0430 */ nop

# export 3
glabel KyteCurveCreate_print
/* 0434 */ lui    $gp, 0x0
/* 0438 */ ori    $gp, $gp, 0x0
/* 043C */ nop
/* 0440 */ addiu  $sp, $sp, -0x28
/* 0444 */ sw     $ra, 0x24($sp)
/* 0448 */ sw     $gp, 0x20($sp)
/* 044C */ lb     $t6, 0x3F($sp)
/* 0450 */ lw     $t7, 0x38($sp)
/* 0454 */ lui    $at, 0x3F80
/* 0458 */ beql   $t6, $zero, .L47C
/* 045C */ lw     $ra, 0x24($sp)
/* 0460 */ lw     $t9, GOT_objDrawModel($gp)
/* 0464 */ mtc1   $at, $f18
/* 0468 */ sw     $t7, 0x10($sp)
/* 046C */ jalr   $t9
/* 0470 */ swc1   $f18, 0x14($sp)
/* 0474 */ lw     $gp, 0x20($sp)
/* 0478 */ lw     $ra, 0x24($sp)
.L47C:
/* 047C */ addiu  $sp, $sp, 0x28
/* 0480 */ jr     $ra
/* 0484 */ nop

# export 4
glabel KyteCurveCreate_free
/* 0488 */ sw     $a0, 0x0($sp)
/* 048C */ sw     $a1, 0x4($sp)
/* 0490 */ jr     $ra
/* 0494 */ nop

# export 5
glabel KyteCurveCreate_getModelFlags
/* 0498 */ sw     $a0, 0x0($sp)
/* 049C */ or     $v0, $zero, $zero
/* 04A0 */ jr     $ra
/* 04A4 */ nop

# export 6
glabel KyteCurveCreate_getStateSize
/* 04A8 */ sw     $a0, 0x0($sp)
/* 04AC */ sw     $a1, 0x4($sp)
/* 04B0 */ addiu  $v0, $zero, 0xB4
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# creates or deletes curve point objects 0x6E up to the wanted number
glabel KyteCurveCreate_setPointCount
/* 04BC */ lui    $gp, 0x0
/* 04C0 */ ori    $gp, $gp, 0x0
/* 04C4 */ nop
/* 04C8 */ addiu  $sp, $sp, -0x50
/* 04CC */ sw     $fp, 0x48($sp)
/* 04D0 */ sw     $s5, 0x38($sp)
/* 04D4 */ or     $s5, $a0, $zero
/* 04D8 */ lw     $fp, 0x60($sp)
/* 04DC */ sw     $ra, 0x4C($sp)
/* 04E0 */ sw     $gp, 0x44($sp)
/* 04E4 */ sw     $s7, 0x40($sp)
/* 04E8 */ sw     $s6, 0x3C($sp)
/* 04EC */ sw     $s4, 0x34($sp)
/* 04F0 */ sw     $s3, 0x30($sp)
/* 04F4 */ sw     $s2, 0x2C($sp)
/* 04F8 */ sw     $s1, 0x28($sp)
/* 04FC */ sw     $s0, 0x24($sp)
/* 0500 */ sdc1   $f20, 0x18($sp)
/* 0504 */ sw     $a1, 0x54($sp)
/* 0508 */ lw     $t6, 0x54($sp)
/* 050C */ lw     $v0, 0x0($t6)
/* 0510 */ slt    $at, $v0, $fp
/* 0514 */ beqz   $at, .L61C
/* 0518 */ slt    $at, $v0, $fp
/* 051C */ beqz   $at, .L674
/* 0520 */ or     $s3, $v0, $zero
/* 0524 */ sll    $v0, $v0, 2
/* 0528 */ lui    $at, 0x4248
/* 052C */ mtc1   $at, $f20
/* 0530 */ addu   $s0, $a2, $v0
/* 0534 */ addu   $s1, $a3, $v0
/* 0538 */ addiu  $s7, $zero, 0x22
/* 053C */ addiu  $s6, $zero, 0xD
/* 0540 */ addiu  $s2, $zero, -0x1
.L544:
/* 0544 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0548 */ addiu  $a0, $zero, 0x34
/* 054C */ addiu  $a1, $zero, 0x6E
/* 0550 */ jalr   $t9
/* 0554 */ nop
/* 0558 */ mtc1   $s3, $f8
/* 055C */ lw     $gp, 0x44($sp)
/* 0560 */ sb     $s6, 0x2($v0)
/* 0564 */ cvt.s.w $f10, $f8
/* 0568 */ lwc1   $f4, 0xC($s5)
/* 056C */ or     $s4, $v0, $zero
/* 0570 */ swc1   $f4, 0x8($v0)
/* 0574 */ lwc1   $f6, 0x10($s5)
/* 0578 */ mul.s  $f16, $f10, $f20
/* 057C */ add.s  $f18, $f6, $f16
/* 0580 */ swc1   $f18, 0xC($v0)
/* 0584 */ lwc1   $f4, 0x14($s5)
/* 0588 */ sw     $s2, 0x1C($v0)
/* 058C */ sw     $s2, 0x28($v0)
/* 0590 */ sw     $s2, 0x24($v0)
/* 0594 */ sw     $s2, 0x20($v0)
/* 0598 */ sb     $s7, 0x19($v0)
/* 059C */ swc1   $f4, 0x10($v0)
/* 05A0 */ sw     $v0, 0x0($s0)
/* 05A4 */ lw     $t9, GOT_dllMissingImport_508($gp)
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lw     $gp, 0x44($sp)
/* 05B4 */ sw     $v0, 0x14($s4)
/* 05B8 */ lb     $a2, 0xAC($s5)
/* 05BC */ lw     $t9, GOT_objSetupObject($gp)
/* 05C0 */ lw     $a0, 0x0($s0)
/* 05C4 */ sw     $zero, 0x10($sp)
/* 05C8 */ addiu  $a1, $zero, 0x5
/* 05CC */ jalr   $t9
/* 05D0 */ or     $a3, $s2, $zero
/* 05D4 */ lw     $gp, 0x44($sp)
/* 05D8 */ sw     $v0, 0x0($s1)
/* 05DC */ lb     $a2, 0xAC($s5)
/* 05E0 */ lw     $t9, GOT_dllMissingImport_509($gp)
/* 05E4 */ or     $a0, $v0, $zero
/* 05E8 */ or     $a1, $s4, $zero
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ lw     $gp, 0x44($sp)
/* 05F8 */ sw     $v0, 0x0($s0)
/* 05FC */ lw     $t7, 0x0($s1)
/* 0600 */ addiu  $s3, $s3, 0x1
/* 0604 */ addiu  $s0, $s0, 0x4
/* 0608 */ addiu  $s1, $s1, 0x4
/* 060C */ bne    $s3, $fp, .L544
/* 0610 */ sw     $v0, 0x4C($t7)
/* 0614 */ b      .L678
/* 0618 */ lw     $t0, 0x54($sp)
.L61C:
/* 061C */ slt    $at, $fp, $v0
/* 0620 */ beqz   $at, .L674
/* 0624 */ slt    $at, $fp, $v0
/* 0628 */ beqz   $at, .L674
/* 062C */ or     $s3, $fp, $zero
/* 0630 */ sll    $v0, $s3, 2
/* 0634 */ addu   $s0, $a2, $v0
/* 0638 */ addu   $s1, $a3, $v0
.L63C:
/* 063C */ lw     $t9, GOT_dllMissingImport_510($gp)
/* 0640 */ lw     $a0, 0x0($s1)
/* 0644 */ lw     $a1, 0x0($s0)
/* 0648 */ jalr   $t9
/* 064C */ lb     $a2, 0xAC($s5)
/* 0650 */ lw     $t8, 0x54($sp)
/* 0654 */ addiu  $s3, $s3, 0x1
/* 0658 */ addiu  $s0, $s0, 0x4
/* 065C */ lw     $t9, 0x0($t8)
/* 0660 */ addiu  $s1, $s1, 0x4
/* 0664 */ lw     $gp, 0x44($sp)
/* 0668 */ slt    $at, $s3, $t9
/* 066C */ bnez   $at, .L63C
/* 0670 */ nop
.L674:
/* 0674 */ lw     $t0, 0x54($sp)
.L678:
/* 0678 */ sw     $fp, 0x0($t0)
/* 067C */ lw     $ra, 0x4C($sp)
/* 0680 */ ldc1   $f20, 0x18($sp)
/* 0684 */ lw     $s0, 0x24($sp)
/* 0688 */ lw     $s1, 0x28($sp)
/* 068C */ lw     $s2, 0x2C($sp)
/* 0690 */ lw     $s3, 0x30($sp)
/* 0694 */ lw     $s4, 0x34($sp)
/* 0698 */ lw     $s5, 0x38($sp)
/* 069C */ lw     $s6, 0x3C($sp)
/* 06A0 */ lw     $s7, 0x40($sp)
/* 06A4 */ lw     $fp, 0x48($sp)
/* 06A8 */ jr     $ra
/* 06AC */ addiu  $sp, $sp, 0x50

# puts the curve points around the object and links them to a path
glabel KyteCurveCreate_placePoints
/* 06B0 */ lui    $gp, 0x0
/* 06B4 */ ori    $gp, $gp, 0x0
/* 06B8 */ nop
/* 06BC */ addiu  $sp, $sp, -0x138
/* 06C0 */ sw     $fp, 0x58($sp)
/* 06C4 */ sw     $s7, 0x50($sp)
/* 06C8 */ sw     $s5, 0x48($sp)
/* 06CC */ sw     $s0, 0x34($sp)
/* 06D0 */ lw     $s0, 0x14C($sp)
/* 06D4 */ or     $s5, $a1, $zero
/* 06D8 */ or     $s7, $a3, $zero
/* 06DC */ or     $fp, $a0, $zero
/* 06E0 */ sw     $ra, 0x5C($sp)
/* 06E4 */ sw     $gp, 0x54($sp)
/* 06E8 */ sw     $s6, 0x4C($sp)
/* 06EC */ sw     $s4, 0x44($sp)
/* 06F0 */ sw     $s3, 0x40($sp)
/* 06F4 */ sw     $s2, 0x3C($sp)
/* 06F8 */ sw     $s1, 0x38($sp)
/* 06FC */ sdc1   $f22, 0x28($sp)
/* 0700 */ sdc1   $f20, 0x20($sp)
/* 0704 */ sw     $a2, 0x140($sp)
/* 0708 */ blez   $s0, .L79C
/* 070C */ or     $s6, $zero, $zero
/* 0710 */ andi   $a0, $s0, 0x3
/* 0714 */ beqz   $a0, .L74C
/* 0718 */ or     $v0, $a0, $zero
/* 071C */ sll    $v1, $zero, 2
/* 0720 */ addiu  $t6, $sp, 0x80
/* 0724 */ addu   $s1, $v1, $t6
/* 0728 */ addu   $s2, $s5, $v1
.L72C:
/* 072C */ lw     $t7, 0x0($s2)
/* 0730 */ addiu  $s6, $s6, 0x1
/* 0734 */ addiu  $s1, $s1, 0x4
/* 0738 */ lw     $t8, 0x14($t7)
/* 073C */ addiu  $s2, $s2, 0x4
/* 0740 */ bne    $v0, $s6, .L72C
/* 0744 */ sw     $t8, -0x4($s1)
/* 0748 */ beq    $s6, $s0, .L79C
.L74C:
/* 074C */ sll    $v1, $s6, 2
/* 0750 */ addiu  $t9, $sp, 0x80
/* 0754 */ addu   $s1, $v1, $t9
/* 0758 */ addu   $s2, $s5, $v1
.L75C:
/* 075C */ lw     $t0, 0x0($s2)
/* 0760 */ addiu  $s6, $s6, 0x4
/* 0764 */ addiu  $s1, $s1, 0x10
/* 0768 */ lw     $t1, 0x14($t0)
/* 076C */ addiu  $s2, $s2, 0x10
/* 0770 */ sw     $t1, -0x10($s1)
/* 0774 */ lw     $t2, -0xC($s2)
/* 0778 */ lw     $t3, 0x14($t2)
/* 077C */ sw     $t3, -0xC($s1)
/* 0780 */ lw     $t4, -0x8($s2)
/* 0784 */ lw     $t5, 0x14($t4)
/* 0788 */ sw     $t5, -0x8($s1)
/* 078C */ lw     $t6, -0x4($s2)
/* 0790 */ lw     $t7, 0x14($t6)
/* 0794 */ bne    $s6, $s0, .L75C
/* 0798 */ sw     $t7, -0x4($s1)
.L79C:
/* 079C */ lw     $t8, 0x80($sp)
/* 07A0 */ sll    $t9, $s6, 2
/* 07A4 */ addiu  $t0, $sp, 0x80
/* 07A8 */ addu   $t1, $t9, $t0
/* 07AC */ sw     $t8, 0x0($t1)
/* 07B0 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 07B4 */ or     $s6, $zero, $zero
/* 07B8 */ addiu  $a0, $sp, 0xE0
/* 07BC */ jalr   $t9
/* 07C0 */ or     $a1, $fp, $zero
/* 07C4 */ lw     $t2, 0x14C($sp)
/* 07C8 */ lw     $gp, 0x54($sp)
/* 07CC */ addiu  $s1, $sp, 0x80
/* 07D0 */ blez   $t2, .L9B0
/* 07D4 */ or     $s2, $s5, $zero
/* 07D8 */ lui    $at, 0x4300
/* 07DC */ mtc1   $at, $f22
/* 07E0 */ lui    $at, 0x43C8
/* 07E4 */ mtc1   $at, $f20
/* 07E8 */ lw     $s3, 0x150($sp)
/* 07EC */ lw     $s4, 0x140($sp)
/* 07F0 */ addiu  $s5, $zero, -0x1
.L7F4:
/* 07F4 */ lwc1   $f4, 0x0($s7)
/* 07F8 */ lwc1   $f6, 0x0($s3)
/* 07FC */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0800 */ addiu  $t3, $sp, 0x120
/* 0804 */ mul.s  $f8, $f4, $f6
/* 0808 */ addiu  $t4, $sp, 0x124
/* 080C */ addiu  $t5, $sp, 0x128
/* 0810 */ addiu  $a0, $sp, 0xE0
/* 0814 */ swc1   $f8, 0x12C($sp)
/* 0818 */ lwc1   $f16, 0x4($s3)
/* 081C */ lwc1   $f10, 0x4($s7)
/* 0820 */ lw     $a1, 0x12C($sp)
/* 0824 */ mul.s  $f18, $f10, $f16
/* 0828 */ swc1   $f18, 0x130($sp)
/* 082C */ lwc1   $f6, 0x8($s3)
/* 0830 */ lwc1   $f4, 0x8($s7)
/* 0834 */ sw     $t5, 0x18($sp)
/* 0838 */ sw     $t4, 0x14($sp)
/* 083C */ mul.s  $f8, $f4, $f6
/* 0840 */ sw     $t3, 0x10($sp)
/* 0844 */ lw     $a2, 0x130($sp)
/* 0848 */ swc1   $f8, 0x134($sp)
/* 084C */ jalr   $t9
/* 0850 */ lw     $a3, 0x134($sp)
/* 0854 */ lw     $s0, 0x0($s2)
/* 0858 */ lwc1   $f10, 0x120($sp)
/* 085C */ lw     $gp, 0x54($sp)
/* 0860 */ swc1   $f10, 0x8($s0)
/* 0864 */ lwc1   $f16, 0x124($sp)
/* 0868 */ swc1   $f16, 0xC($s0)
/* 086C */ lwc1   $f18, 0x128($sp)
/* 0870 */ swc1   $f18, 0x10($s0)
/* 0874 */ lw     $t9, GOT_objExists($gp)
/* 0878 */ lw     $a0, 0x0($s4)
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ beqz   $v0, .L8D0
/* 0888 */ lw     $gp, 0x54($sp)
/* 088C */ lwc1   $f4, 0x120($sp)
/* 0890 */ lw     $t6, 0x0($s4)
/* 0894 */ swc1   $f4, 0xC($t6)
/* 0898 */ lw     $t7, 0x0($s4)
/* 089C */ lwc1   $f6, 0x124($sp)
/* 08A0 */ swc1   $f6, 0x10($t7)
/* 08A4 */ lw     $t9, 0x0($s4)
/* 08A8 */ lwc1   $f8, 0x128($sp)
/* 08AC */ swc1   $f8, 0x14($t9)
/* 08B0 */ lh     $t8, 0x0($fp)
/* 08B4 */ lh     $t0, 0xC($s3)
/* 08B8 */ lw     $t2, 0x0($s4)
/* 08BC */ addu   $t1, $t0, $t8
/* 08C0 */ sh     $t1, 0x0($t2)
/* 08C4 */ lw     $t4, 0x0($s4)
/* 08C8 */ lh     $t3, 0x2($fp)
/* 08CC */ sh     $t3, 0x2($t4)
.L8D0:
/* 08D0 */ lh     $t5, 0xC($s3)
/* 08D4 */ lh     $t6, 0x0($fp)
/* 08D8 */ addu   $t0, $t5, $t6
/* 08DC */ sra    $t8, $t0, 8
/* 08E0 */ sb     $t8, 0x2C($s0)
/* 08E4 */ lh     $t1, 0x2($fp)
/* 08E8 */ sra    $t2, $t1, 8
/* 08EC */ sb     $t2, 0x2D($s0)
/* 08F0 */ lw     $t3, 0x148($sp)
/* 08F4 */ sh     $s5, 0x30($s0)
/* 08F8 */ sh     $s5, 0x32($s0)
/* 08FC */ sh     $t3, 0x4($s0)
/* 0900 */ lwc1   $f0, 0x0($s7)
/* 0904 */ lwc1   $f2, 0x4($s7)
/* 0908 */ lwc1   $f14, 0x8($s7)
/* 090C */ mul.s  $f10, $f0, $f0
/* 0910 */ lw     $t9, GOT_sqrtf($gp)
/* 0914 */ mul.s  $f16, $f2, $f2
/* 0918 */ add.s  $f18, $f10, $f16
/* 091C */ mul.s  $f4, $f14, $f14
/* 0920 */ jalr   $t9
/* 0924 */ add.s  $f12, $f4, $f18
/* 0928 */ c.lt.s $f0, $f20
/* 092C */ addiu  $s6, $s6, 0x1
/* 0930 */ addiu  $s2, $s2, 0x4
/* 0934 */ lw     $gp, 0x54($sp)
/* 0938 */ bc1f   .L958
/* 093C */ addiu  $t0, $zero, 0x1
/* 0940 */ div.s  $f6, $f0, $f20
/* 0944 */ mul.s  $f8, $f6, $f22
/* 0948 */ trunc.w.s $f10, $f8
/* 094C */ mfc1   $t7, $f10
/* 0950 */ b      .L960
/* 0954 */ sb     $t7, 0x2E($s0)
.L958:
/* 0958 */ addiu  $t9, $zero, 0x80
/* 095C */ sb     $t9, 0x2E($s0)
.L960:
/* 0960 */ sb     $zero, 0x1B($s0)
/* 0964 */ sb     $t0, 0x1A($s0)
/* 0968 */ lw     $t8, 0x4($s1)
/* 096C */ addiu  $t2, $sp, 0x80
/* 0970 */ sw     $t8, 0x1C($s0)
/* 0974 */ lw     $v0, 0x10($s3)
/* 0978 */ beq    $s5, $v0, .L990
/* 097C */ sll    $t1, $v0, 2
/* 0980 */ addu   $t3, $t1, $t2
/* 0984 */ lw     $t4, 0x0($t3)
/* 0988 */ b      .L994
/* 098C */ sw     $t4, 0x20($s0)
.L990:
/* 0990 */ sw     $s5, 0x20($s0)
.L994:
/* 0994 */ sw     $s5, 0x24($s0)
/* 0998 */ sw     $s5, 0x28($s0)
/* 099C */ lw     $t5, 0x14C($sp)
/* 09A0 */ addiu  $s1, $s1, 0x4
/* 09A4 */ addiu  $s3, $s3, 0x14
/* 09A8 */ bne    $s6, $t5, .L7F4
/* 09AC */ addiu  $s4, $s4, 0x4
.L9B0:
/* 09B0 */ lw     $ra, 0x5C($sp)
/* 09B4 */ ldc1   $f20, 0x20($sp)
/* 09B8 */ ldc1   $f22, 0x28($sp)
/* 09BC */ lw     $s0, 0x34($sp)
/* 09C0 */ lw     $s1, 0x38($sp)
/* 09C4 */ lw     $s2, 0x3C($sp)
/* 09C8 */ lw     $s3, 0x40($sp)
/* 09CC */ lw     $s4, 0x44($sp)
/* 09D0 */ lw     $s5, 0x48($sp)
/* 09D4 */ lw     $s6, 0x4C($sp)
/* 09D8 */ lw     $s7, 0x50($sp)
/* 09DC */ lw     $fp, 0x58($sp)
/* 09E0 */ jr     $ra
/* 09E4 */ addiu  $sp, $sp, 0x138
/* 09E8 */ nop
/* 09EC */ nop

dll_rodata
ro_0:
    .asciz " CREATING NODES"
    .balign 4
    .asciz "REMOVED %i "
    .balign 4
    .asciz " CREATING NODES"
    .balign 4
    .asciz " %i : Ident %i "
    .balign 4
    .asciz " REmove Obj %i "
    .balign 4
    .asciz "U %i "
    .balign 4
    .word 0x44000000  # 512f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
data_50:
    .word 0xBF000000  # -0.5f
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0xBF000000  # -0.5f
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3DCCCCCD  # 0.1f
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x3F000000  # 0.5f
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x3F000000  # 0.5f
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
data_DC:
    .word 0xBF800000  # -1f
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0xBF800000  # -1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
    .word 0xBF800000  # -1f
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0x3F800000  # 1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3F800000  # 1f
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0xBF800000  # -1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
data_17C:
    .word 0xBF000000  # -0.5f
    .word 0xBF800000  # -1f
    .word 0xBF800000  # -1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
    .word 0xBF800000  # -1f
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0xBF000000  # -0.5f
    .word 0xBF800000  # -1f
    .word 0x3F800000  # 1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x3F000000  # 0.5f
    .word 0xBF800000  # -1f
    .word 0xBF800000  # -1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3F800000  # 1f
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x3F000000  # 0.5f
    .word 0xBF800000  # -1f
    .word 0x3F800000  # 1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
    .word 0xBF000000  # -0.5f
    .word 0x3F800000  # 1f
    .word 0xBF800000  # -1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
    .word 0xBF800000  # -1f
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0xBF000000  # -0.5f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x3F000000  # 0.5f
    .word 0x3F800000  # 1f
    .word 0xBF800000  # -1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x3F000000  # 0.5f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
data_294:
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x3E19999A  # 0.15f
    .word 0x3F800000  # 1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3F800000  # 1f
    .word 0x3E99999A  # 0.3f
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x3EE66666  # 0.45f
    .word 0xBF800000  # -1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
    .word 0xBF800000  # -1f
    .word 0x3F19999A  # 0.6f
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x3F400000  # 0.75f
    .word 0x3F800000  # 1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3F800000  # 1f
    .asciz "?fff"
    .balign 4
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0xBF800000  # -1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
    .word 0xBF000000  # -0.5f
    .word 0x3F4CCCCD  # 0.8f
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x3F19999A  # 0.6f
    .word 0x3F000000  # 0.5f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3F000000  # 0.5f
    .word 0x3ECCCCCD  # 0.4f
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x3E4CCCCD  # 0.2f
    .word 0xBF000000  # -0.5f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
data_384:
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x3F733333  # 0.95f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .asciz "?fff"
    .balign 4
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0xBF4CCCCD  # -0.8f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
    .word 0xBF59999A  # -0.85f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x3F4CCCCD  # 0.8f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3F400000  # 0.75f
    .word 0x00000000
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0xBF333333  # -0.7f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
    .word 0xBF19999A  # -0.6f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x3F000000  # 0.5f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3ECCCCCD  # 0.4f
    .word 0x00000000
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0xBE99999A  # -0.3f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
data_474:
    .word 0xBF000000  # -0.5f
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0xBFFE0000  # -1.98438f
    .word 0xFFFFFFFF
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0xBF000000  # -0.5f
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x3FFF0000  # 1.99219f
    .word 0x00000000
    .word 0x3F000000  # 0.5f
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x3FFF0000  # 1.99219f
    .word 0xFFFFFFFF
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0x7FFF0000
    .word 0xFFFFFFFF
    .word 0x3F000000  # 0.5f
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0xBFFE0000  # -1.98438f
    .word 0x00000003
data_4EC:
    .word 0x00000004
data_4F0:
    .word data_0
    .word 0x00000007
data_4F8:
    .word data_50
    .word 0x00000008
data_500:
    .word data_DC
    .word 0x0000000E
data_508:
    .word data_17C
    .word 0x0000000C
data_510:
    .word data_294
    .word 0x00000006
data_518:
    .word data_474
    .word 0x0000000C
data_520:
    .word data_384
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
