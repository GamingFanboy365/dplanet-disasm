# DLL 306 (id 0x8061): MMP_Bridge (objects: MMP_Bridge)
# text 0xC70, rodata 0x10, data 0x80, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   MMP_Bridge_ctor
dll_dtor   MMP_Bridge_dtor
dll_export MMP_Bridge_setup  # 0
dll_export MMP_Bridge_control  # 1
dll_export MMP_Bridge_update  # 2
dll_export MMP_Bridge_print  # 3
dll_export MMP_Bridge_free  # 4
dll_export MMP_Bridge_getModelFlags  # 5
dll_export MMP_Bridge_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objHitsOn, 0x14
got_import func_800267A4, 0x18
got_import bitTableSet, 0x1C
got_import D_8008C958, 0x20
got_import D_8008C950, 0x24
got_import objDrawModel, 0x28
got_func   MMP_Bridge_control, 0x2C
got_import objFindTexture, 0x30
got_import sinCosF_A, 0x34
dll_gp_relocs
    .word MMP_Bridge_setup
    .word MMP_Bridge_control
    .word MMP_Bridge_print
    .word MMP_Bridge_seqCallback
    .word MMP_Bridge_scrollTextures
    .word MMP_Bridge_waveVertices
dll_data_relocs
dll_got_end

dll_text

glabel MMP_Bridge_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MMP_Bridge_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MMP_Bridge_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s0, 0x18($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ sw     $a2, 0x30($sp)
/* 0044 */ lw     $t6, 0x2C($sp)
/* 0048 */ or     $t1, $zero, $zero
/* 004C */ lb     $t7, 0x18($t6)
/* 0050 */ lw     $t6, 0x50($s1)
/* 0054 */ sll    $t8, $t7, 8
/* 0058 */ sh     $t8, 0x0($s1)
/* 005C */ lw     $t9, 0x2C($sp)
/* 0060 */ lb     $t5, 0x19($t9)
/* 0064 */ sb     $t5, 0xAD($s1)
/* 0068 */ lb     $v0, 0xAD($s1)
/* 006C */ lb     $t7, 0x5D($t6)
/* 0070 */ slt    $at, $v0, $t7
/* 0074 */ bnez   $at, .L84
/* 0078 */ nop
/* 007C */ sb     $zero, 0xAD($s1)
/* 0080 */ lb     $v0, 0xAD($s1)
.L84:
/* 0084 */ lw     $t8, GOT_text($gp)
/* 0088 */ lw     $t9, 0x7C($s1)
/* 008C */ sll    $t5, $v0, 2
/* 0090 */ addiu  $t8, $t8, %lo(MMP_Bridge_seqCallback)
/* 0094 */ sw     $t8, 0xBC($s1)
/* 0098 */ addu   $t6, $t9, $t5
/* 009C */ lw     $v1, 0x0($t6)
/* 00A0 */ lw     $s0, 0xB8($s1)
/* 00A4 */ or     $t0, $zero, $zero
/* 00A8 */ lw     $t4, 0x0($v1)
/* 00AC */ or     $a2, $zero, $zero
/* 00B0 */ lh     $t3, 0x62($t4)
/* 00B4 */ blez   $t3, .LE8
/* 00B8 */ sll    $a0, $t3, 4
/* 00BC */ lw     $v0, 0x4($t4)
.LC0:
/* 00C0 */ lh     $v1, 0x4($v0)
/* 00C4 */ addiu  $t1, $t1, 0x10
/* 00C8 */ slt    $at, $v1, $t0
/* 00CC */ beql   $at, $zero, .LDC
/* 00D0 */ slt    $at, $t1, $a0
/* 00D4 */ or     $t0, $v1, $zero
/* 00D8 */ slt    $at, $t1, $a0
.LDC:
/* 00DC */ bnez   $at, .LC0
/* 00E0 */ addiu  $v0, $v0, 0x10
/* 00E4 */ or     $a2, $zero, $zero
.LE8:
/* 00E8 */ lw     $at, GOT_ro($gp)
/* 00EC */ or     $v0, $s0, $zero
/* 00F0 */ or     $t1, $zero, $zero
/* 00F4 */ lwc1   $f0, %lo(ro_0)($at)
.LF8:
/* 00F8 */ addiu  $a2, $a2, 0x1
/* 00FC */ slti   $at, $a2, 0xF
/* 0100 */ addiu  $v0, $v0, 0x4
/* 0104 */ bnez   $at, .LF8
/* 0108 */ swc1   $f0, 0x0($v0)
/* 010C */ lh     $t3, 0x62($t4)
/* 0110 */ or     $a2, $zero, $zero
/* 0114 */ blezl  $t3, .L1D0
/* 0118 */ lbu    $v1, 0x4F($s0)
.L11C:
/* 011C */ lw     $t7, 0x4($t4)
/* 0120 */ lbu    $t2, 0x4F($s0)
/* 0124 */ or     $a3, $zero, $zero
/* 0128 */ addu   $t8, $t7, $t1
/* 012C */ lh     $a0, 0x4($t8)
/* 0130 */ or     $v0, $zero, $zero
/* 0134 */ blez   $t2, .L194
/* 0138 */ or     $a1, $t2, $zero
.L13C:
/* 013C */ beq    $a0, $t0, .L17C
/* 0140 */ sll    $t9, $v0, 2
/* 0144 */ addu   $t5, $s0, $t9
/* 0148 */ lwc1   $f4, 0x4($t5)
/* 014C */ trunc.w.s $f6, $f4
/* 0150 */ mfc1   $v1, $f6
/* 0154 */ nop
/* 0158 */ sll    $t7, $v1, 16
/* 015C */ sra    $t8, $t7, 16
/* 0160 */ addiu  $t9, $t8, -0xA
/* 0164 */ slt    $at, $t9, $a0
/* 0168 */ beqz   $at, .L184
/* 016C */ addiu  $t5, $t8, 0xA
/* 0170 */ slt    $at, $a0, $t5
/* 0174 */ beql   $at, $zero, .L188
/* 0178 */ addiu  $v0, $v0, 0x1
.L17C:
/* 017C */ addiu  $a3, $zero, 0x1
/* 0180 */ or     $v0, $a1, $zero
.L184:
/* 0184 */ addiu  $v0, $v0, 0x1
.L188:
/* 0188 */ slt    $at, $v0, $a1
/* 018C */ bnez   $at, .L13C
/* 0190 */ nop
.L194:
/* 0194 */ bnez   $a3, .L1C0
/* 0198 */ addiu  $a2, $a2, 0x1
/* 019C */ mtc1   $a0, $f8
/* 01A0 */ sll    $t6, $t2, 2
/* 01A4 */ addu   $t7, $s0, $t6
/* 01A8 */ cvt.s.w $f10, $f8
/* 01AC */ swc1   $f10, 0x4($t7)
/* 01B0 */ lbu    $t8, 0x4F($s0)
/* 01B4 */ addiu  $t9, $t8, 0x1
/* 01B8 */ sb     $t9, 0x4F($s0)
/* 01BC */ lh     $t3, 0x62($t4)
.L1C0:
/* 01C0 */ slt    $at, $a2, $t3
/* 01C4 */ bnez   $at, .L11C
/* 01C8 */ addiu  $t1, $t1, 0x10
/* 01CC */ lbu    $v1, 0x4F($s0)
.L1D0:
/* 01D0 */ mtc1   $t0, $f6
/* 01D4 */ addiu  $v1, $v1, -0x1
/* 01D8 */ cvt.s.w $f8, $f6
/* 01DC */ addiu  $a1, $zero, 0x1
.L1E0:
/* 01E0 */ blez   $v1, .L240
/* 01E4 */ or     $a2, $zero, $zero
/* 01E8 */ or     $v0, $s0, $zero
.L1EC:
/* 01EC */ lwc1   $f0, 0x4($v0)
/* 01F0 */ lwc1   $f2, 0x8($v0)
/* 01F4 */ addiu  $a2, $a2, 0x1
/* 01F8 */ c.lt.s $f0, $f2
/* 01FC */ nop
/* 0200 */ bc1fl  .L238
/* 0204 */ slt    $at, $a2, $v1
/* 0208 */ trunc.w.s $f16, $f0
/* 020C */ swc1   $f2, 0x4($v0)
/* 0210 */ or     $a1, $zero, $zero
/* 0214 */ mfc1   $a0, $f16
/* 0218 */ nop
/* 021C */ mtc1   $a0, $f18
/* 0220 */ nop
/* 0224 */ cvt.s.w $f4, $f18
/* 0228 */ swc1   $f4, 0x8($v0)
/* 022C */ lbu    $v1, 0x4F($s0)
/* 0230 */ addiu  $v1, $v1, -0x1
/* 0234 */ slt    $at, $a2, $v1
.L238:
/* 0238 */ bnez   $at, .L1EC
/* 023C */ addiu  $v0, $v0, 0x4
.L240:
/* 0240 */ beql   $a1, $zero, .L1E0
/* 0244 */ addiu  $a1, $zero, 0x1
/* 0248 */ addiu  $t6, $zero, 0xA
/* 024C */ sb     $t6, 0x4F($s0)
/* 0250 */ swc1   $f8, 0x0($s0)
/* 0254 */ lw     $t9, GOT_bitTableGet($gp)
/* 0258 */ lw     $t7, 0x2C($sp)
/* 025C */ jalr   $t9
/* 0260 */ lh     $a0, 0x1E($t7)
/* 0264 */ beqz   $v0, .L278
/* 0268 */ lw     $gp, 0x20($sp)
/* 026C */ lbu    $t8, 0x70($s0)
/* 0270 */ ori    $t9, $t8, 0x3
/* 0274 */ sb     $t9, 0x70($s0)
.L278:
/* 0278 */ lbu    $t5, 0x70($s0)
/* 027C */ andi   $t6, $t5, 0x1
/* 0280 */ beqz   $t6, .L2D8
/* 0284 */ nop
/* 0288 */ lbu    $t7, 0x4F($s0)
/* 028C */ or     $a2, $zero, $zero
/* 0290 */ or     $v0, $s0, $zero
/* 0294 */ blez   $t7, .L2C0
/* 0298 */ addiu  $a0, $zero, 0x1
/* 029C */ addiu  $v1, $zero, 0xFF
/* 02A0 */ sb     $v1, 0x50($v0)
.L2A4:
/* 02A4 */ sb     $a0, 0x40($v0)
/* 02A8 */ lbu    $t8, 0x4F($s0)
/* 02AC */ addiu  $a2, $a2, 0x1
/* 02B0 */ addiu  $v0, $v0, 0x1
/* 02B4 */ slt    $at, $a2, $t8
/* 02B8 */ bnel   $at, $zero, .L2A4
/* 02BC */ sb     $v1, 0x50($v0)
.L2C0:
/* 02C0 */ lw     $t9, GOT_objHitsOn($gp)
/* 02C4 */ or     $a0, $s1, $zero
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ b      .L2EC
/* 02D4 */ lw     $gp, 0x20($sp)
.L2D8:
/* 02D8 */ lw     $t9, GOT_func_800267A4($gp)
/* 02DC */ or     $a0, $s1, $zero
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lw     $gp, 0x20($sp)
.L2EC:
/* 02EC */ lhu    $t9, 0xB0($s1)
/* 02F0 */ mtc1   $zero, $f10
/* 02F4 */ addiu  $at, $zero, 0x1
/* 02F8 */ ori    $t5, $t9, 0x6000
/* 02FC */ sh     $t5, 0xB0($s1)
/* 0300 */ swc1   $f10, 0x6C($s0)
/* 0304 */ lw     $t6, 0x2C($sp)
/* 0308 */ lh     $t7, 0x1C($t6)
/* 030C */ bne    $t7, $at, .L330
/* 0310 */ nop
/* 0314 */ lw     $t8, GOT_data($gp)
/* 0318 */ lw     $t9, GOT_data($gp)
/* 031C */ addiu  $t8, $t8, %lo(data_0)
/* 0320 */ addiu  $t9, $t9, %lo(data_20)
/* 0324 */ sw     $t8, 0x60($s0)
/* 0328 */ b      .L348
/* 032C */ sw     $t9, 0x64($s0)
.L330:
/* 0330 */ lw     $t5, GOT_data($gp)
/* 0334 */ lw     $t6, GOT_data($gp)
/* 0338 */ addiu  $t5, $t5, %lo(data_40)
/* 033C */ addiu  $t6, $t6, %lo(data_60)
/* 0340 */ sw     $t5, 0x60($s0)
/* 0344 */ sw     $t6, 0x64($s0)
.L348:
/* 0348 */ lw     $ra, 0x24($sp)
/* 034C */ lw     $s0, 0x18($sp)
/* 0350 */ lw     $s1, 0x1C($sp)
/* 0354 */ jr     $ra
/* 0358 */ addiu  $sp, $sp, 0x28

# export 1
glabel MMP_Bridge_control
/* 035C */ lui    $gp, 0x0
/* 0360 */ ori    $gp, $gp, 0x0
/* 0364 */ nop
/* 0368 */ addiu  $sp, $sp, -0x28
/* 036C */ sw     $ra, 0x1C($sp)
/* 0370 */ sw     $gp, 0x18($sp)
/* 0374 */ lw     $t9, GOT_text($gp)
/* 0378 */ lw     $a1, 0xB8($a0)
/* 037C */ lw     $t4, 0x4C($a0)
/* 0380 */ addiu  $t9, $t9, %lo(MMP_Bridge_scrollTextures)
/* 0384 */ sw     $a0, 0x28($sp)
/* 0388 */ sw     $a1, 0x24($sp)
/* 038C */ jalr   $t9
/* 0390 */ sw     $t4, 0x20($sp)
/* 0394 */ lw     $a2, 0x24($sp)
/* 0398 */ lw     $gp, 0x18($sp)
/* 039C */ lw     $t4, 0x20($sp)
/* 03A0 */ lbu    $v0, 0x70($a2)
/* 03A4 */ andi   $t6, $v0, 0x1
/* 03A8 */ beqz   $t6, .L5E4
/* 03AC */ andi   $t7, $v0, 0x2
/* 03B0 */ bnez   $t7, .L3F4
/* 03B4 */ ori    $t8, $v0, 0x2
/* 03B8 */ sb     $t8, 0x70($a2)
/* 03BC */ lw     $t9, GOT_bitTableSet($gp)
/* 03C0 */ lh     $a0, 0x1E($t4)
/* 03C4 */ sw     $t4, 0x20($sp)
/* 03C8 */ sw     $a2, 0x24($sp)
/* 03CC */ jalr   $t9
/* 03D0 */ addiu  $a1, $zero, 0x1
/* 03D4 */ lw     $gp, 0x18($sp)
/* 03D8 */ lw     $a0, 0x28($sp)
/* 03DC */ lw     $t9, GOT_objHitsOn($gp)
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x18($sp)
/* 03EC */ lw     $a2, 0x24($sp)
/* 03F0 */ lw     $t4, 0x20($sp)
.L3F4:
/* 03F4 */ mtc1   $zero, $f2
/* 03F8 */ lwc1   $f0, 0x6C($a2)
/* 03FC */ c.lt.s $f2, $f0
/* 0400 */ nop
/* 0404 */ bc1fl  .L488
/* 0408 */ lh     $t7, 0x1A($t4)
/* 040C */ lw     $at, GOT_D_8008C958($gp)
/* 0410 */ lwc1   $f4, 0x0($at)
/* 0414 */ sub.s  $f6, $f0, $f4
/* 0418 */ swc1   $f6, 0x6C($a2)
/* 041C */ lwc1   $f8, 0x6C($a2)
/* 0420 */ c.le.s $f8, $f2
/* 0424 */ nop
/* 0428 */ bc1fl  .L488
/* 042C */ lh     $t7, 0x1A($t4)
/* 0430 */ swc1   $f2, 0x6C($a2)
/* 0434 */ lh     $t9, 0x20($t4)
/* 0438 */ bnel   $t9, $zero, .L488
/* 043C */ lh     $t7, 0x1A($t4)
/* 0440 */ lbu    $t5, 0x70($a2)
/* 0444 */ or     $a1, $zero, $zero
/* 0448 */ andi   $t6, $t5, 0xFFFC
/* 044C */ sb     $t6, 0x70($a2)
/* 0450 */ lw     $t9, GOT_bitTableSet($gp)
/* 0454 */ lh     $a0, 0x1E($t4)
/* 0458 */ sw     $t4, 0x20($sp)
/* 045C */ jalr   $t9
/* 0460 */ sw     $a2, 0x24($sp)
/* 0464 */ lw     $gp, 0x18($sp)
/* 0468 */ lw     $a0, 0x28($sp)
/* 046C */ lw     $t9, GOT_func_800267A4($gp)
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ lw     $gp, 0x18($sp)
/* 047C */ lw     $a2, 0x24($sp)
/* 0480 */ lw     $t4, 0x20($sp)
/* 0484 */ lh     $t7, 0x1A($t4)
.L488:
/* 0488 */ lui    $at, 0x4270
/* 048C */ mtc1   $at, $f18
/* 0490 */ mtc1   $t7, $f10
/* 0494 */ lbu    $a0, 0x4F($a2)
/* 0498 */ lui    $at, 0x4400
/* 049C */ cvt.s.w $f16, $f10
/* 04A0 */ mtc1   $at, $f6
/* 04A4 */ lui    $at, 0x4380
/* 04A8 */ or     $a1, $zero, $zero
/* 04AC */ or     $v1, $a2, $zero
/* 04B0 */ addiu  $t3, $zero, 0x1
/* 04B4 */ mul.s  $f4, $f16, $f18
/* 04B8 */ addiu  $t2, $zero, 0x2
/* 04BC */ addiu  $t1, $zero, 0x2
/* 04C0 */ addiu  $t0, $zero, 0x1
/* 04C4 */ blez   $a0, .L5E4
/* 04C8 */ add.s  $f0, $f4, $f6
/* 04CC */ mtc1   $at, $f2
/* 04D0 */ lw     $a3, GOT_D_8008C950($gp)
.L4D4:
/* 04D4 */ lbu    $v0, 0x40($v1)
/* 04D8 */ bne    $t0, $v0, .L550
/* 04DC */ nop
/* 04E0 */ lbu    $t8, 0x50($v1)
/* 04E4 */ lbu    $t9, 0x0($a3)
/* 04E8 */ sll    $a0, $a1, 1
/* 04EC */ addu   $v0, $t8, $t9
/* 04F0 */ slti   $at, $v0, 0x100
/* 04F4 */ bnel   $at, $zero, .L504
/* 04F8 */ sb     $v0, 0x50($v1)
/* 04FC */ addiu  $v0, $zero, 0xFF
/* 0500 */ sb     $v0, 0x50($v1)
.L504:
/* 0504 */ lw     $t5, 0x64($a2)
/* 0508 */ lui    $at, 0x4F80
/* 050C */ addu   $t6, $t5, $a0
/* 0510 */ lhu    $t7, 0x0($t6)
/* 0514 */ mtc1   $t7, $f8
/* 0518 */ bgez   $t7, .L52C
/* 051C */ cvt.s.w $f10, $f8
/* 0520 */ mtc1   $at, $f16
/* 0524 */ nop
/* 0528 */ add.s  $f10, $f10, $f16
.L52C:
/* 052C */ add.s  $f18, $f10, $f2
/* 0530 */ lwc1   $f4, 0x6C($a2)
/* 0534 */ c.le.s $f4, $f18
/* 0538 */ nop
/* 053C */ bc1f   .L548
/* 0540 */ nop
/* 0544 */ sb     $t1, 0x40($v1)
.L548:
/* 0548 */ b      .L5D4
/* 054C */ lbu    $a0, 0x4F($a2)
.L550:
/* 0550 */ bnel   $t2, $v0, .L58C
/* 0554 */ lw     $t6, 0x60($a2)
/* 0558 */ lh     $t8, 0x20($t4)
/* 055C */ bnel   $t8, $zero, .L5D8
/* 0560 */ addiu  $a1, $a1, 0x1
/* 0564 */ lbu    $t9, 0x50($v1)
/* 0568 */ lbu    $t5, 0x0($a3)
/* 056C */ subu   $v0, $t9, $t5
/* 0570 */ bgezl  $v0, .L580
/* 0574 */ sb     $v0, 0x50($v1)
/* 0578 */ or     $v0, $zero, $zero
/* 057C */ sb     $v0, 0x50($v1)
.L580:
/* 0580 */ b      .L5D4
/* 0584 */ lbu    $a0, 0x4F($a2)
/* 0588 */ lw     $t6, 0x60($a2)
.L58C:
/* 058C */ sll    $t7, $a1, 1
/* 0590 */ lui    $at, 0x4F80
/* 0594 */ addu   $t8, $t6, $t7
/* 0598 */ lhu    $t9, 0x0($t8)
/* 059C */ mtc1   $t9, $f6
/* 05A0 */ bgez   $t9, .L5B4
/* 05A4 */ cvt.s.w $f8, $f6
/* 05A8 */ mtc1   $at, $f16
/* 05AC */ nop
/* 05B0 */ add.s  $f8, $f8, $f16
.L5B4:
/* 05B4 */ sub.s  $f10, $f0, $f8
/* 05B8 */ lwc1   $f18, 0x6C($a2)
/* 05BC */ c.le.s $f18, $f10
/* 05C0 */ nop
/* 05C4 */ bc1fl  .L5D8
/* 05C8 */ addiu  $a1, $a1, 0x1
/* 05CC */ sb     $t3, 0x40($v1)
/* 05D0 */ lbu    $a0, 0x4F($a2)
.L5D4:
/* 05D4 */ addiu  $a1, $a1, 0x1
.L5D8:
/* 05D8 */ slt    $at, $a1, $a0
/* 05DC */ bnez   $at, .L4D4
/* 05E0 */ addiu  $v1, $v1, 0x1
.L5E4:
/* 05E4 */ lw     $t9, GOT_text($gp)
/* 05E8 */ lw     $a0, 0x28($sp)
/* 05EC */ or     $a1, $a2, $zero
/* 05F0 */ addiu  $t9, $t9, %lo(MMP_Bridge_waveVertices)
/* 05F4 */ jalr   $t9
/* 05F8 */ nop
/* 05FC */ lw     $gp, 0x18($sp)
/* 0600 */ lw     $ra, 0x1C($sp)
/* 0604 */ addiu  $sp, $sp, 0x28
/* 0608 */ jr     $ra
/* 060C */ nop

# export 2
glabel MMP_Bridge_update
/* 0610 */ sw     $a0, 0x0($sp)
/* 0614 */ jr     $ra
/* 0618 */ nop

# export 3
glabel MMP_Bridge_print
/* 061C */ lui    $gp, 0x0
/* 0620 */ ori    $gp, $gp, 0x0
/* 0624 */ nop
/* 0628 */ addiu  $sp, $sp, -0x28
/* 062C */ sw     $ra, 0x24($sp)
/* 0630 */ sw     $gp, 0x20($sp)
/* 0634 */ lb     $t6, 0x3F($sp)
/* 0638 */ lw     $v0, 0xB8($a0)
/* 063C */ beql   $t6, $zero, .L67C
/* 0640 */ lw     $ra, 0x24($sp)
/* 0644 */ lbu    $t7, 0x70($v0)
/* 0648 */ andi   $t8, $t7, 0x1
/* 064C */ beql   $t8, $zero, .L67C
/* 0650 */ lw     $ra, 0x24($sp)
/* 0654 */ lw     $t9, 0x38($sp)
/* 0658 */ lui    $at, 0x3F80
/* 065C */ mtc1   $at, $f4
/* 0660 */ sw     $t9, 0x10($sp)
/* 0664 */ lw     $t9, GOT_objDrawModel($gp)
/* 0668 */ swc1   $f4, 0x14($sp)
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $gp, 0x20($sp)
/* 0678 */ lw     $ra, 0x24($sp)
.L67C:
/* 067C */ addiu  $sp, $sp, 0x28
/* 0680 */ jr     $ra
/* 0684 */ nop

# export 4
glabel MMP_Bridge_free
/* 0688 */ sw     $a0, 0x0($sp)
/* 068C */ sw     $a1, 0x4($sp)
/* 0690 */ jr     $ra
/* 0694 */ nop

# export 5
glabel MMP_Bridge_getModelFlags
/* 0698 */ lw     $v0, 0x4C($a0)
/* 069C */ lw     $t6, 0x50($a0)
/* 06A0 */ lb     $v1, 0x19($v0)
/* 06A4 */ lb     $t7, 0x5D($t6)
/* 06A8 */ slt    $at, $v1, $t7
/* 06AC */ bnel   $at, $zero, .L6BC
/* 06B0 */ sll    $v0, $v1, 11
/* 06B4 */ or     $v1, $zero, $zero
/* 06B8 */ sll    $v0, $v1, 11
.L6BC:
/* 06BC */ ori    $t8, $v0, 0x400
/* 06C0 */ or     $v0, $t8, $zero
/* 06C4 */ jr     $ra
/* 06C8 */ nop

# export 6
glabel MMP_Bridge_getStateSize
/* 06CC */ sw     $a0, 0x0($sp)
/* 06D0 */ sw     $a1, 0x4($sp)
/* 06D4 */ addiu  $v0, $zero, 0x74
/* 06D8 */ jr     $ra
/* 06DC */ nop

# event 1 starts the bridge anew with its waiting time, then runs control
glabel MMP_Bridge_seqCallback
/* 06E0 */ lui    $gp, 0x0
/* 06E4 */ ori    $gp, $gp, 0x0
/* 06E8 */ nop
/* 06EC */ addiu  $sp, $sp, -0x20
/* 06F0 */ sw     $s0, 0x14($sp)
/* 06F4 */ or     $s0, $a2, $zero
/* 06F8 */ sw     $ra, 0x1C($sp)
/* 06FC */ sw     $gp, 0x18($sp)
/* 0700 */ sw     $a0, 0x20($sp)
/* 0704 */ sw     $a1, 0x24($sp)
/* 0708 */ sw     $a3, 0x2C($sp)
/* 070C */ lw     $t6, 0x20($sp)
/* 0710 */ lbu    $v0, 0x98($s0)
/* 0714 */ or     $a3, $zero, $zero
/* 0718 */ lw     $t0, 0x4C($t6)
/* 071C */ lw     $a1, 0xB8($t6)
/* 0720 */ blez   $v0, .L7D0
/* 0724 */ sb     $zero, 0x62($s0)
/* 0728 */ lui    $at, 0x4400
/* 072C */ mtc1   $at, $f12
/* 0730 */ lui    $at, 0x4270
/* 0734 */ mtc1   $at, $f2
/* 0738 */ mtc1   $zero, $f0
/* 073C */ or     $a0, $s0, $zero
/* 0740 */ addiu  $a2, $zero, 0x1
.L744:
/* 0744 */ lbu    $t7, 0x8E($a0)
/* 0748 */ addiu  $a3, $a3, 0x1
/* 074C */ bnel   $a2, $t7, .L7C8
/* 0750 */ slt    $at, $a3, $v0
/* 0754 */ lwc1   $f4, 0x6C($a1)
/* 0758 */ c.le.s $f4, $f0
/* 075C */ nop
/* 0760 */ bc1fl  .L7C8
/* 0764 */ slt    $at, $a3, $v0
/* 0768 */ lbu    $t8, 0x4F($a1)
/* 076C */ or     $v1, $zero, $zero
/* 0770 */ or     $v0, $a1, $zero
/* 0774 */ blezl  $t8, .L7A0
/* 0778 */ lh     $t1, 0x1A($t0)
/* 077C */ sb     $zero, 0x40($v0)
.L780:
/* 0780 */ sb     $zero, 0x50($v0)
/* 0784 */ lbu    $t9, 0x4F($a1)
/* 0788 */ addiu  $v1, $v1, 0x1
/* 078C */ addiu  $v0, $v0, 0x1
/* 0790 */ slt    $at, $v1, $t9
/* 0794 */ bnel   $at, $zero, .L780
/* 0798 */ sb     $zero, 0x40($v0)
/* 079C */ lh     $t1, 0x1A($t0)
.L7A0:
/* 07A0 */ lbu    $t2, 0x70($a1)
/* 07A4 */ mtc1   $t1, $f6
/* 07A8 */ ori    $t3, $t2, 0x1
/* 07AC */ sb     $t3, 0x70($a1)
/* 07B0 */ cvt.s.w $f8, $f6
/* 07B4 */ mul.s  $f10, $f8, $f2
/* 07B8 */ add.s  $f16, $f10, $f12
/* 07BC */ swc1   $f16, 0x6C($a1)
/* 07C0 */ lbu    $v0, 0x98($s0)
/* 07C4 */ slt    $at, $a3, $v0
.L7C8:
/* 07C8 */ bnez   $at, .L744
/* 07CC */ addiu  $a0, $a0, 0x1
.L7D0:
/* 07D0 */ lw     $t9, GOT_MMP_Bridge_control($gp)
/* 07D4 */ lw     $a0, 0x20($sp)
/* 07D8 */ jalr   $t9
/* 07DC */ nop
/* 07E0 */ lw     $gp, 0x18($sp)
/* 07E4 */ or     $v0, $zero, $zero
/* 07E8 */ lw     $ra, 0x1C($sp)
/* 07EC */ lw     $s0, 0x14($sp)
/* 07F0 */ addiu  $sp, $sp, 0x20
/* 07F4 */ jr     $ra
/* 07F8 */ nop

# moves the textures of 20 parts and the two wave phases
glabel MMP_Bridge_scrollTextures
/* 07FC */ lui    $gp, 0x0
/* 0800 */ ori    $gp, $gp, 0x0
/* 0804 */ nop
/* 0808 */ addiu  $sp, $sp, -0x28
/* 080C */ sw     $s1, 0x18($sp)
/* 0810 */ or     $s1, $a0, $zero
/* 0814 */ sw     $ra, 0x24($sp)
/* 0818 */ sw     $gp, 0x20($sp)
/* 081C */ sw     $s2, 0x1C($sp)
/* 0820 */ sw     $s0, 0x14($sp)
/* 0824 */ sw     $a1, 0x2C($sp)
/* 0828 */ or     $s0, $zero, $zero
.L82C:
/* 082C */ lw     $t9, GOT_objFindTexture($gp)
/* 0830 */ or     $a0, $s1, $zero
/* 0834 */ or     $a1, $s0, $zero
/* 0838 */ jalr   $t9
/* 083C */ or     $a2, $zero, $zero
/* 0840 */ lh     $t6, 0xA($v0)
/* 0844 */ lw     $gp, 0x20($sp)
/* 0848 */ addiu  $s0, $s0, 0x1
/* 084C */ addiu  $t7, $t6, 0x8
/* 0850 */ sh     $t7, 0xA($v0)
/* 0854 */ lh     $v1, 0xA($v0)
/* 0858 */ slti   $at, $v1, 0x801
/* 085C */ bnez   $at, .L868
/* 0860 */ addiu  $t8, $v1, -0x800
/* 0864 */ sh     $t8, 0xA($v0)
.L868:
/* 0868 */ lh     $t9, 0x8($v0)
/* 086C */ addiu  $t0, $t9, 0x4
/* 0870 */ sh     $t0, 0x8($v0)
/* 0874 */ lh     $v1, 0x8($v0)
/* 0878 */ slti   $at, $v1, 0x801
/* 087C */ bnez   $at, .L888
/* 0880 */ addiu  $t1, $v1, -0x800
/* 0884 */ sh     $t1, 0x8($v0)
.L888:
/* 0888 */ slti   $at, $s0, 0xA
/* 088C */ bnez   $at, .L82C
/* 0890 */ nop
/* 0894 */ addiu  $s0, $zero, 0xA
/* 0898 */ addiu  $s2, $zero, 0x14
.L89C:
/* 089C */ lw     $t9, GOT_objFindTexture($gp)
/* 08A0 */ or     $a0, $s1, $zero
/* 08A4 */ or     $a1, $s0, $zero
/* 08A8 */ jalr   $t9
/* 08AC */ or     $a2, $zero, $zero
/* 08B0 */ lh     $t2, 0xA($v0)
/* 08B4 */ lw     $gp, 0x20($sp)
/* 08B8 */ addiu  $s0, $s0, 0x1
/* 08BC */ addiu  $t3, $t2, 0xA
/* 08C0 */ sh     $t3, 0xA($v0)
/* 08C4 */ lh     $v1, 0xA($v0)
/* 08C8 */ slti   $at, $v1, 0x801
/* 08CC */ bnez   $at, .L8D8
/* 08D0 */ addiu  $t4, $v1, -0x800
/* 08D4 */ sh     $t4, 0xA($v0)
.L8D8:
/* 08D8 */ bne    $s0, $s2, .L89C
/* 08DC */ nop
/* 08E0 */ lw     $v1, GOT_D_8008C950($gp)
/* 08E4 */ lw     $t5, 0x2C($sp)
/* 08E8 */ lui    $a0, 0x1
/* 08EC */ lbu    $t7, 0x0($v1)
/* 08F0 */ lhu    $t6, 0x68($t5)
/* 08F4 */ lw     $t9, 0x2C($sp)
/* 08F8 */ sll    $t8, $t7, 8
/* 08FC */ addu   $v0, $t6, $t8
/* 0900 */ slt    $at, $v0, $a0
/* 0904 */ bnez   $at, .L914
/* 0908 */ lui    $at, 0xFFFF
/* 090C */ ori    $at, $at, 0x1
/* 0910 */ addu   $v0, $v0, $at
.L914:
/* 0914 */ sh     $v0, 0x68($t9)
/* 0918 */ lbu    $t1, 0x0($v1)
/* 091C */ lhu    $t0, 0x6A($t9)
/* 0920 */ lw     $t3, 0x2C($sp)
/* 0924 */ sll    $t2, $t1, 7
/* 0928 */ addu   $v0, $t0, $t2
/* 092C */ slt    $at, $v0, $a0
/* 0930 */ bnez   $at, .L940
/* 0934 */ lui    $at, 0xFFFF
/* 0938 */ ori    $at, $at, 0x1
/* 093C */ addu   $v0, $v0, $at
.L940:
/* 0940 */ sh     $v0, 0x6A($t3)
/* 0944 */ lw     $ra, 0x24($sp)
/* 0948 */ lw     $s0, 0x14($sp)
/* 094C */ lw     $s1, 0x18($sp)
/* 0950 */ lw     $s2, 0x1C($sp)
/* 0954 */ jr     $ra
/* 0958 */ addiu  $sp, $sp, 0x28

# bends the edges by a sine wave and fades the segments in one after the other
glabel MMP_Bridge_waveVertices
/* 095C */ lui    $gp, 0x0
/* 0960 */ ori    $gp, $gp, 0x0
/* 0964 */ nop
/* 0968 */ addiu  $sp, $sp, -0x50
/* 096C */ sw     $s3, 0x34($sp)
/* 0970 */ or     $s3, $a1, $zero
/* 0974 */ sw     $ra, 0x4C($sp)
/* 0978 */ sw     $gp, 0x48($sp)
/* 097C */ sw     $s7, 0x44($sp)
/* 0980 */ sw     $s6, 0x40($sp)
/* 0984 */ sw     $s5, 0x3C($sp)
/* 0988 */ sw     $s4, 0x38($sp)
/* 098C */ sw     $s2, 0x30($sp)
/* 0990 */ sw     $s1, 0x2C($sp)
/* 0994 */ sw     $s0, 0x28($sp)
/* 0998 */ sdc1   $f22, 0x20($sp)
/* 099C */ sdc1   $f20, 0x18($sp)
/* 09A0 */ lb     $t7, 0xAD($a0)
/* 09A4 */ lw     $t6, 0x7C($a0)
/* 09A8 */ or     $s6, $zero, $zero
/* 09AC */ sll    $t8, $t7, 2
/* 09B0 */ addu   $t9, $t6, $t8
/* 09B4 */ lw     $v0, 0x0($t9)
/* 09B8 */ lhu    $t0, 0x34($v0)
/* 09BC */ lw     $s2, 0x0($v0)
/* 09C0 */ sra    $t1, $t0, 1
/* 09C4 */ lbu    $v1, 0x70($s2)
/* 09C8 */ andi   $t2, $t1, 0x1
/* 09CC */ sll    $t3, $t2, 2
/* 09D0 */ addu   $t4, $v0, $t3
/* 09D4 */ blez   $v1, .LC30
/* 09D8 */ lw     $s7, 0x4($t4)
/* 09DC */ lw     $at, GOT_ro($gp)
/* 09E0 */ or     $s5, $zero, $zero
/* 09E4 */ lw     $v0, 0x8($s2)
/* 09E8 */ lwc1   $f22, %lo(ro_4)($at)
/* 09EC */ lui    $at, 0x41A0
/* 09F0 */ mtc1   $at, $f20
/* 09F4 */ nop
.L9F8:
/* 09F8 */ lh     $s4, 0x6($v0)
/* 09FC */ lh     $t5, 0x16($v0)
/* 0A00 */ sll    $s1, $s4, 4
/* 0A04 */ slt    $at, $s4, $t5
/* 0A08 */ beqz   $at, .LC1C
/* 0A0C */ addu   $s0, $s7, $s1
/* 0A10 */ lh     $t7, 0x4($s0)
.LA14:
/* 0A14 */ lwc1   $f8, 0x0($s3)
/* 0A18 */ addiu  $t8, $zero, 0x1
/* 0A1C */ mtc1   $t7, $f4
/* 0A20 */ lui    $at, 0x4F00
/* 0A24 */ cvt.s.w $f6, $f4
/* 0A28 */ div.s  $f0, $f6, $f8
/* 0A2C */ mul.s  $f10, $f0, $f22
/* 0A30 */ cfc1   $t6, $31
/* 0A34 */ ctc1   $t8, $31
/* 0A38 */ nop
/* 0A3C */ cvt.w.s $f16, $f10
/* 0A40 */ cfc1   $t8, $31
/* 0A44 */ nop
/* 0A48 */ andi   $t8, $t8, 0x78
/* 0A4C */ beql   $t8, $zero, .LA9C
/* 0A50 */ mfc1   $t8, $f16
/* 0A54 */ mtc1   $at, $f16
/* 0A58 */ addiu  $t8, $zero, 0x1
/* 0A5C */ sub.s  $f16, $f10, $f16
/* 0A60 */ ctc1   $t8, $31
/* 0A64 */ nop
/* 0A68 */ cvt.w.s $f16, $f16
/* 0A6C */ cfc1   $t8, $31
/* 0A70 */ nop
/* 0A74 */ andi   $t8, $t8, 0x78
/* 0A78 */ bnez   $t8, .LA90
/* 0A7C */ nop
/* 0A80 */ mfc1   $t8, $f16
/* 0A84 */ lui    $at, 0x8000
/* 0A88 */ b      .LAA8
/* 0A8C */ or     $t8, $t8, $at
.LA90:
/* 0A90 */ b      .LAA8
/* 0A94 */ addiu  $t8, $zero, -0x1
/* 0A98 */ mfc1   $t8, $f16
.LA9C:
/* 0A9C */ nop
/* 0AA0 */ bltz   $t8, .LA90
/* 0AA4 */ nop
.LAA8:
/* 0AA8 */ lw     $t1, 0x4($s2)
/* 0AAC */ lhu    $t0, 0x68($s3)
/* 0AB0 */ ctc1   $t6, $31
/* 0AB4 */ addu   $t2, $t1, $s1
/* 0AB8 */ lh     $t3, 0x0($t2)
/* 0ABC */ andi   $t9, $t8, 0xFFFF
/* 0AC0 */ addu   $v0, $t9, $t0
/* 0AC4 */ blez   $t3, .LB14
/* 0AC8 */ nop
/* 0ACC */ lw     $t9, GOT_sinCosF_A($gp)
/* 0AD0 */ sll    $a0, $v0, 16
/* 0AD4 */ sra    $t4, $a0, 16
/* 0AD8 */ jalr   $t9
/* 0ADC */ or     $a0, $t4, $zero
/* 0AE0 */ lw     $t5, 0x4($s2)
/* 0AE4 */ mul.s  $f18, $f0, $f20
/* 0AE8 */ lw     $gp, 0x48($sp)
/* 0AEC */ addu   $t7, $t5, $s1
/* 0AF0 */ lh     $t6, 0x0($t7)
/* 0AF4 */ mtc1   $t6, $f4
/* 0AF8 */ nop
/* 0AFC */ cvt.s.w $f6, $f4
/* 0B00 */ add.s  $f8, $f18, $f6
/* 0B04 */ trunc.w.s $f10, $f8
/* 0B08 */ mfc1   $t9, $f10
/* 0B0C */ b      .LB5C
/* 0B10 */ sh     $t9, 0x0($s0)
.LB14:
/* 0B14 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0B18 */ sll    $a0, $v0, 16
/* 0B1C */ sra    $t0, $a0, 16
/* 0B20 */ jalr   $t9
/* 0B24 */ or     $a0, $t0, $zero
/* 0B28 */ lw     $t1, 0x4($s2)
/* 0B2C */ mul.s  $f18, $f0, $f20
/* 0B30 */ lw     $gp, 0x48($sp)
/* 0B34 */ addu   $t2, $t1, $s1
/* 0B38 */ lh     $t3, 0x0($t2)
/* 0B3C */ mtc1   $t3, $f16
/* 0B40 */ nop
/* 0B44 */ cvt.s.w $f4, $f16
/* 0B48 */ sub.s  $f6, $f4, $f18
/* 0B4C */ trunc.w.s $f8, $f6
/* 0B50 */ mfc1   $t5, $f8
/* 0B54 */ nop
/* 0B58 */ sh     $t5, 0x0($s0)
.LB5C:
/* 0B5C */ lw     $t7, 0x4($s2)
/* 0B60 */ addu   $t6, $t7, $s1
/* 0B64 */ lbu    $t8, 0xF($t6)
/* 0B68 */ beql   $t8, $zero, .LBF8
/* 0B6C */ lw     $t4, 0x8($s2)
/* 0B70 */ lw     $t9, 0x8($s2)
/* 0B74 */ addu   $t0, $t9, $s5
/* 0B78 */ lbu    $v0, 0xB($t0)
/* 0B7C */ slti   $at, $v0, 0xB
/* 0B80 */ bnel   $at, $zero, .LB90
/* 0B84 */ addiu  $v0, $v0, -0x1
/* 0B88 */ addiu  $v0, $v0, -0xA
/* 0B8C */ addiu  $v0, $v0, -0x1
.LB90:
/* 0B90 */ sll    $t2, $v0, 2
/* 0B94 */ addu   $t3, $s3, $t2
/* 0B98 */ lwc1   $f10, 0x4($t3)
/* 0B9C */ lh     $t1, 0x4($s0)
/* 0BA0 */ addu   $v1, $s3, $v0
/* 0BA4 */ trunc.w.s $f16, $f10
/* 0BA8 */ mfc1   $t5, $f16
/* 0BAC */ nop
/* 0BB0 */ sll    $t7, $t5, 16
/* 0BB4 */ sra    $t6, $t7, 16
/* 0BB8 */ addiu  $t8, $t6, -0x8
/* 0BBC */ slt    $at, $t1, $t8
/* 0BC0 */ bnel   $at, $zero, .LBDC
/* 0BC4 */ lbu    $t2, 0x41($v1)
/* 0BC8 */ addu   $t9, $s3, $v0
/* 0BCC */ lbu    $t0, 0x50($t9)
/* 0BD0 */ b      .LBF4
/* 0BD4 */ sb     $t0, 0xF($s0)
/* 0BD8 */ lbu    $t2, 0x41($v1)
.LBDC:
/* 0BDC */ beql   $t2, $zero, .LBF4
/* 0BE0 */ sb     $zero, 0xF($s0)
/* 0BE4 */ lbu    $t3, 0x51($v1)
/* 0BE8 */ b      .LBF4
/* 0BEC */ sb     $t3, 0xF($s0)
/* 0BF0 */ sb     $zero, 0xF($s0)
.LBF4:
/* 0BF4 */ lw     $t4, 0x8($s2)
.LBF8:
/* 0BF8 */ addiu  $s4, $s4, 0x1
/* 0BFC */ addiu  $s1, $s1, 0x10
/* 0C00 */ addu   $v0, $t4, $s5
/* 0C04 */ lh     $t5, 0x16($v0)
/* 0C08 */ addiu  $s0, $s0, 0x10
/* 0C0C */ slt    $at, $s4, $t5
/* 0C10 */ bnel   $at, $zero, .LA14
/* 0C14 */ lh     $t7, 0x4($s0)
/* 0C18 */ lbu    $v1, 0x70($s2)
.LC1C:
/* 0C1C */ addiu  $s6, $s6, 0x1
/* 0C20 */ slt    $at, $s6, $v1
/* 0C24 */ addiu  $s5, $s5, 0x10
/* 0C28 */ bnez   $at, .L9F8
/* 0C2C */ addiu  $v0, $v0, 0x10
.LC30:
/* 0C30 */ lw     $ra, 0x4C($sp)
/* 0C34 */ ldc1   $f20, 0x18($sp)
/* 0C38 */ ldc1   $f22, 0x20($sp)
/* 0C3C */ lw     $s0, 0x28($sp)
/* 0C40 */ lw     $s1, 0x2C($sp)
/* 0C44 */ lw     $s2, 0x30($sp)
/* 0C48 */ lw     $s3, 0x34($sp)
/* 0C4C */ lw     $s4, 0x38($sp)
/* 0C50 */ lw     $s5, 0x3C($sp)
/* 0C54 */ lw     $s6, 0x40($sp)
/* 0C58 */ lw     $s7, 0x44($sp)
/* 0C5C */ jr     $ra
/* 0C60 */ addiu  $sp, $sp, 0x50
/* 0C64 */ nop
/* 0C68 */ nop
/* 0C6C */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
ro_4:
    .word 0x477FFF00  # 65535f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000014
    .word 0x0028003C
    .word 0x00500064
    .word 0x0078008C
    .word 0x00A000B4
    .word 0x00C800DC
    .word 0x00F00104
    .word 0x01180000
data_20:
    .word 0x00000014
    .word 0x0028003C
    .word 0x00500064
    .word 0x0078008C
    .word 0x00A000B4
    .word 0x00C800DC
    .word 0x00F00104
    .word 0x01180000
data_40:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_60:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
