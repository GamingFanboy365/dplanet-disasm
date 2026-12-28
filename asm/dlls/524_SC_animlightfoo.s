# DLL 524 (id 0x813B): SC_animlightfoo (objects: SC_animlightfoo, SC_animchieflig, SC_animbabyligh, SC_musclelightf)
# text 0x960, rodata 0x20, data 0x0, bss 0x20
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SC_animlightfoo_ctor
dll_dtor   SC_animlightfoo_dtor
dll_export SC_animlightfoo_setup  # 0
dll_export SC_animlightfoo_control  # 1
dll_export SC_animlightfoo_update  # 2
dll_export SC_animlightfoo_print  # 3
dll_export SC_animlightfoo_free  # 4
dll_export SC_animlightfoo_getModelFlags  # 5
dll_export SC_animlightfoo_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023A00, 0x10
got_import gDLL_animseq, 0x14
got_import D_8008C954, 0x18
got_import objGetList, 0x1C
got_import objDrawModel, 0x20
got_import objGetAttachPoint, 0x24
got_import gDLL_partfx, 0x28
got_import gDLL_waterfx, 0x2C
got_import mathRnd, 0x30
got_import gDLL_amsfx, 0x34
got_import gDLL_amseq2, 0x38
dll_gp_relocs
    .word SC_animlightfoo_setup
    .word SC_animlightfoo_control
    .word SC_animlightfoo_print
    .word SC_animlightfoo_free
dll_data_relocs
dll_got_end

dll_text

glabel SC_animlightfoo_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_animlightfoo_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_animlightfoo_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ sw     $s0, 0x18($sp)
/* 0030 */ or     $s0, $a1, $zero
/* 0034 */ or     $s1, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $a2, 0x38($sp)
/* 0044 */ lw     $t9, GOT_func_80023A00($gp)
/* 0048 */ or     $a0, $s1, $zero
/* 004C */ addiu  $a1, $zero, 0x64
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $a0, 0xB8($s1)
/* 005C */ lh     $t6, 0x1A($s0)
/* 0060 */ lw     $gp, 0x20($sp)
/* 0064 */ addiu  $v1, $zero, -0x1
/* 0068 */ sh     $v1, 0x7A($a0)
/* 006C */ sh     $t6, 0x76($a0)
/* 0070 */ lbu    $t7, 0x24($s0)
/* 0074 */ lui    $at, 0x3F80
/* 0078 */ mtc1   $at, $f0
/* 007C */ mtc1   $t7, $f4
/* 0080 */ lui    $at, 0x4F80
/* 0084 */ bgez   $t7, .L98
/* 0088 */ cvt.s.w $f6, $f4
/* 008C */ mtc1   $at, $f8
/* 0090 */ nop
/* 0094 */ add.s  $f6, $f6, $f8
.L98:
/* 0098 */ add.s  $f10, $f6, $f0
/* 009C */ sw     $v1, 0x28($a0)
/* 00A0 */ div.s  $f16, $f0, $f10
/* 00A4 */ swc1   $f16, 0x24($a0)
/* 00A8 */ lw     $v0, 0xDC($s1)
/* 00AC */ sw     $zero, 0xE0($s1)
/* 00B0 */ bnez   $v0, .LF8
/* 00B4 */ nop
/* 00B8 */ lh     $t8, 0x18($s0)
/* 00BC */ addiu  $at, $zero, 0x1
/* 00C0 */ beq    $t8, $at, .LF8
/* 00C4 */ nop
/* 00C8 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 00CC */ or     $a1, $s0, $zero
/* 00D0 */ lw     $t9, 0x0($t9)
/* 00D4 */ lw     $t0, 0x0($t9)
/* 00D8 */ lw     $t9, 0x1C($t0)  # gDLL_animseq[6]
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lh     $t1, 0x18($s0)
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ addiu  $t2, $t1, 0x1
/* 00F0 */ b      .L16C
/* 00F4 */ sw     $t2, 0xDC($s1)
.LF8:
/* 00F8 */ beql   $v0, $zero, .L170
/* 00FC */ lw     $v0, 0x64($s1)
/* 0100 */ lh     $t3, 0x18($s0)
/* 0104 */ addiu  $t4, $t3, 0x1
/* 0108 */ beql   $v0, $t4, .L170
/* 010C */ lw     $v0, 0x64($s1)
/* 0110 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0114 */ sw     $a0, 0x2C($sp)
/* 0118 */ lw     $t5, 0x0($t5)
/* 011C */ lw     $t6, 0x0($t5)
/* 0120 */ lw     $t9, 0x24($t6)  # gDLL_animseq[8]
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lh     $v0, 0x18($s0)
/* 0130 */ addiu  $v1, $zero, -0x1
/* 0134 */ lw     $gp, 0x20($sp)
/* 0138 */ beq    $v1, $v0, .L164
/* 013C */ lw     $a0, 0x2C($sp)
/* 0140 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0144 */ or     $a1, $s0, $zero
/* 0148 */ lw     $t7, 0x0($t7)
/* 014C */ lw     $t8, 0x0($t7)
/* 0150 */ lw     $t9, 0x1C($t8)  # gDLL_animseq[6]
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x20($sp)
/* 0160 */ lh     $v0, 0x18($s0)
.L164:
/* 0164 */ addiu  $t0, $v0, 0x1
/* 0168 */ sw     $t0, 0xDC($s1)
.L16C:
/* 016C */ lw     $v0, 0x64($s1)
.L170:
/* 0170 */ addiu  $t1, $zero, 0x64
/* 0174 */ beql   $v0, $zero, .L190
/* 0178 */ lw     $ra, 0x24($sp)
/* 017C */ sb     $t1, 0x3A($v0)
/* 0180 */ lw     $t3, 0x64($s1)
/* 0184 */ addiu  $t2, $zero, 0x96
/* 0188 */ sb     $t2, 0x3B($t3)
/* 018C */ lw     $ra, 0x24($sp)
.L190:
/* 0190 */ lw     $s0, 0x18($sp)
/* 0194 */ lw     $s1, 0x1C($sp)
/* 0198 */ jr     $ra
/* 019C */ addiu  $sp, $sp, 0x30

# export 1
glabel SC_animlightfoo_control
/* 01A0 */ lui    $gp, 0x0
/* 01A4 */ ori    $gp, $gp, 0x0
/* 01A8 */ nop
/* 01AC */ addiu  $sp, $sp, -0x50
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $s0, 0x14($sp)
/* 01BC */ or     $a2, $a0, $zero
/* 01C0 */ lw     $v0, 0x4C($a2)
/* 01C4 */ lw     $a3, 0xB8($a2)
/* 01C8 */ beql   $v0, $zero, .L3E8
/* 01CC */ lw     $ra, 0x1C($sp)
/* 01D0 */ lh     $t6, 0x18($v0)
/* 01D4 */ addiu  $at, $zero, -0x1
/* 01D8 */ beql   $t6, $at, .L3E8
/* 01DC */ lw     $ra, 0x1C($sp)
/* 01E0 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 01E4 */ sw     $a2, 0x50($sp)
/* 01E8 */ sw     $a3, 0x34($sp)
/* 01EC */ lw     $t7, 0x0($t7)
/* 01F0 */ lw     $a1, GOT_D_8008C954($gp)
/* 01F4 */ or     $a0, $a2, $zero
/* 01F8 */ lw     $t8, 0x0($t7)
/* 01FC */ lbu    $a1, 0x0($a1)
/* 0200 */ lw     $t9, 0x14($t8)  # gDLL_animseq[4]
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $gp, 0x18($sp)
/* 0210 */ lw     $a2, 0x50($sp)
/* 0214 */ lw     $a3, 0x34($sp)
/* 0218 */ beqz   $v0, .L330
/* 021C */ sw     $v0, 0x4C($sp)
/* 0220 */ lh     $t4, 0xB4($a2)
/* 0224 */ addiu  $t3, $zero, -0x2
/* 0228 */ addiu  $a0, $sp, 0x4C
/* 022C */ bne    $t3, $t4, .L330
/* 0230 */ addiu  $a1, $sp, 0x30
/* 0234 */ lw     $t9, GOT_objGetList($gp)
/* 0238 */ lb     $s0, 0x63($a3)
/* 023C */ sw     $zero, 0x38($sp)
/* 0240 */ sw     $a3, 0x34($sp)
/* 0244 */ jalr   $t9
/* 0248 */ sw     $a2, 0x50($sp)
/* 024C */ lw     $t5, 0x30($sp)
/* 0250 */ lw     $gp, 0x18($sp)
/* 0254 */ lw     $a2, 0x50($sp)
/* 0258 */ lw     $a3, 0x34($sp)
/* 025C */ lw     $t2, 0x38($sp)
/* 0260 */ addiu  $t3, $zero, -0x2
/* 0264 */ or     $t0, $zero, $zero
/* 0268 */ blez   $t5, .L2D0
/* 026C */ sw     $zero, 0x4C($sp)
/* 0270 */ or     $a1, $v0, $zero
/* 0274 */ addiu  $t1, $zero, 0x10
.L278:
/* 0278 */ lw     $v1, 0x0($a1)
/* 027C */ lw     $t8, 0x4C($sp)
/* 0280 */ lh     $a0, 0xB4($v1)
/* 0284 */ bne    $s0, $a0, .L290
/* 0288 */ nop
/* 028C */ or     $t2, $v1, $zero
.L290:
/* 0290 */ bnel   $t3, $a0, .L2BC
/* 0294 */ lw     $t4, 0x30($sp)
/* 0298 */ lh     $t6, 0x44($v1)
/* 029C */ bnel   $t1, $t6, .L2BC
/* 02A0 */ lw     $t4, 0x30($sp)
/* 02A4 */ lw     $a3, 0xB8($v1)
/* 02A8 */ lb     $t7, 0x63($a3)
/* 02AC */ bnel   $s0, $t7, .L2BC
/* 02B0 */ lw     $t4, 0x30($sp)
/* 02B4 */ addiu  $t0, $t0, 0x1
/* 02B8 */ lw     $t4, 0x30($sp)
.L2BC:
/* 02BC */ addiu  $t9, $t8, 0x1
/* 02C0 */ sw     $t9, 0x4C($sp)
/* 02C4 */ slt    $at, $t9, $t4
/* 02C8 */ bnez   $at, .L278
/* 02CC */ addiu  $a1, $a1, 0x4
.L2D0:
/* 02D0 */ slti   $at, $t0, 0x2
/* 02D4 */ beql   $at, $zero, .L32C
/* 02D8 */ addiu  $v0, $zero, -0x1
/* 02DC */ beql   $t2, $zero, .L32C
/* 02E0 */ addiu  $v0, $zero, -0x1
/* 02E4 */ lh     $t5, 0xB4($t2)
/* 02E8 */ addiu  $v0, $zero, -0x1
/* 02EC */ beql   $v0, $t5, .L32C
/* 02F0 */ addiu  $v0, $zero, -0x1
/* 02F4 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 02F8 */ sh     $v0, 0xB4($t2)
/* 02FC */ sw     $a3, 0x34($sp)
/* 0300 */ lw     $t6, 0x0($t6)
/* 0304 */ sw     $a2, 0x50($sp)
/* 0308 */ or     $a0, $s0, $zero
/* 030C */ lw     $t7, 0x0($t6)
/* 0310 */ lw     $t9, 0x4C($t7)  # gDLL_animseq[18]
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $gp, 0x18($sp)
/* 0320 */ lw     $a2, 0x50($sp)
/* 0324 */ lw     $a3, 0x34($sp)
/* 0328 */ addiu  $v0, $zero, -0x1
.L32C:
/* 032C */ sh     $v0, 0xB4($a2)
.L330:
/* 0330 */ lbu    $v0, 0x98($a3)
/* 0334 */ addiu  $t3, $zero, -0x2
/* 0338 */ or     $a0, $zero, $zero
/* 033C */ blez   $v0, .L3E4
/* 0340 */ or     $v1, $a3, $zero
/* 0344 */ addiu  $a1, $zero, -0x3
.L348:
/* 0348 */ lbu    $t8, 0x8E($v1)
/* 034C */ sltiu  $at, $t8, 0x5
/* 0350 */ beql   $at, $zero, .L3D8
/* 0354 */ addiu  $a0, $a0, 0x1
/* 0358 */ lw     $at, GOT_ro($gp)
/* 035C */ sll    $t8, $t8, 2
/* 0360 */ addu   $at, $at, $t8
/* 0364 */ lw     $t8, %lo(jtbl_0)($at)
/* 0368 */ addu   $t8, $t8, $gp
/* 036C */ jr     $t8
/* 0370 */ nop
.L374:
/* 0374 */ lw     $t4, 0xE0($a2)
/* 0378 */ ori    $t5, $t4, 0x1
/* 037C */ sw     $t5, 0xE0($a2)
/* 0380 */ b      .L3D4
/* 0384 */ lbu    $v0, 0x98($a3)
.L388:
/* 0388 */ lw     $t6, 0xE0($a2)
/* 038C */ and    $t7, $t6, $t3
/* 0390 */ sw     $t7, 0xE0($a2)
/* 0394 */ b      .L3D4
/* 0398 */ lbu    $v0, 0x98($a3)
.L39C:
/* 039C */ lw     $t9, 0xE0($a2)
/* 03A0 */ ori    $t8, $t9, 0x2
/* 03A4 */ sw     $t8, 0xE0($a2)
/* 03A8 */ b      .L3D4
/* 03AC */ lbu    $v0, 0x98($a3)
.L3B0:
/* 03B0 */ lw     $t4, 0xE0($a2)
/* 03B4 */ and    $t5, $t4, $a1
/* 03B8 */ sw     $t5, 0xE0($a2)
/* 03BC */ b      .L3D4
/* 03C0 */ lbu    $v0, 0x98($a3)
.L3C4:
/* 03C4 */ lw     $t6, 0xE0($a2)
/* 03C8 */ ori    $t7, $t6, 0x4
/* 03CC */ sw     $t7, 0xE0($a2)
/* 03D0 */ lbu    $v0, 0x98($a3)
.L3D4:
/* 03D4 */ addiu  $a0, $a0, 0x1
.L3D8:
/* 03D8 */ slt    $at, $a0, $v0
/* 03DC */ bnez   $at, .L348
/* 03E0 */ addiu  $v1, $v1, 0x1
.L3E4:
/* 03E4 */ lw     $ra, 0x1C($sp)
.L3E8:
/* 03E8 */ lw     $s0, 0x14($sp)
/* 03EC */ addiu  $sp, $sp, 0x50
/* 03F0 */ jr     $ra
/* 03F4 */ nop

# export 2
glabel SC_animlightfoo_update
/* 03F8 */ sw     $a0, 0x0($sp)
/* 03FC */ jr     $ra
/* 0400 */ nop

# export 3
glabel SC_animlightfoo_print
/* 0404 */ lui    $gp, 0x0
/* 0408 */ ori    $gp, $gp, 0x0
/* 040C */ nop
/* 0410 */ addiu  $sp, $sp, -0x58
/* 0414 */ sw     $s2, 0x44($sp)
/* 0418 */ or     $s2, $a0, $zero
/* 041C */ sw     $ra, 0x54($sp)
/* 0420 */ sw     $gp, 0x50($sp)
/* 0424 */ sw     $s4, 0x4C($sp)
/* 0428 */ sw     $s3, 0x48($sp)
/* 042C */ sw     $s1, 0x40($sp)
/* 0430 */ sw     $s0, 0x3C($sp)
/* 0434 */ sdc1   $f24, 0x30($sp)
/* 0438 */ sdc1   $f22, 0x28($sp)
/* 043C */ sdc1   $f20, 0x20($sp)
/* 0440 */ lb     $t6, 0x6F($sp)
/* 0444 */ lw     $t7, 0x68($sp)
/* 0448 */ lui    $at, 0x3F80
/* 044C */ beql   $t6, $zero, .L7FC
/* 0450 */ lw     $ra, 0x54($sp)
/* 0454 */ lw     $t9, GOT_objDrawModel($gp)
/* 0458 */ mtc1   $at, $f4
/* 045C */ or     $a0, $s2, $zero
/* 0460 */ sw     $t7, 0x10($sp)
/* 0464 */ jalr   $t9
/* 0468 */ swc1   $f4, 0x14($sp)
/* 046C */ lw     $v1, 0xE0($s2)
/* 0470 */ lw     $gp, 0x50($sp)
/* 0474 */ or     $a0, $s2, $zero
/* 0478 */ andi   $t8, $v1, 0x7
/* 047C */ beqz   $t8, .L4B4
/* 0480 */ or     $a1, $zero, $zero
/* 0484 */ lw     $t9, GOT_bss($gp)
/* 0488 */ lw     $a2, GOT_bss($gp)
/* 048C */ lw     $a3, GOT_bss($gp)
/* 0490 */ addiu  $t9, $t9, %lo(bss_14)
/* 0494 */ sw     $t9, 0x10($sp)
/* 0498 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 049C */ sw     $zero, 0x14($sp)
/* 04A0 */ addiu  $a2, $a2, %lo(bss_C)
/* 04A4 */ jalr   $t9
/* 04A8 */ addiu  $a3, $a3, %lo(bss_10)
/* 04AC */ lw     $gp, 0x50($sp)
/* 04B0 */ lw     $v1, 0xE0($s2)
.L4B4:
/* 04B4 */ andi   $t0, $v1, 0x1
/* 04B8 */ beqz   $t0, .L5C4
/* 04BC */ lui    $s3, 0x20
/* 04C0 */ lw     $s4, GOT_gDLL_partfx($gp)
/* 04C4 */ addiu  $t1, $zero, -0x1
/* 04C8 */ sw     $t1, 0x10($sp)
/* 04CC */ lw     $t2, 0x0($s4)
/* 04D0 */ sw     $zero, 0x14($sp)
/* 04D4 */ lw     $s1, GOT_bss($gp)
/* 04D8 */ lw     $t3, 0x0($t2)
/* 04DC */ ori    $s3, $s3, 0x1
/* 04E0 */ addiu  $s1, $s1, %lo(bss_0)
/* 04E4 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 04E8 */ or     $a2, $s1, $zero
/* 04EC */ or     $a3, $s3, $zero
/* 04F0 */ or     $a0, $s2, $zero
/* 04F4 */ jalr   $t9
/* 04F8 */ addiu  $a1, $zero, 0x425
/* 04FC */ lw     $t5, 0x0($s4)
/* 0500 */ addiu  $t4, $zero, -0x1
/* 0504 */ sw     $t4, 0x10($sp)
/* 0508 */ sw     $zero, 0x14($sp)
/* 050C */ lw     $t6, 0x0($t5)
/* 0510 */ lw     $gp, 0x50($sp)
/* 0514 */ or     $a0, $s2, $zero
/* 0518 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 051C */ addiu  $a1, $zero, 0x425
/* 0520 */ or     $a2, $s1, $zero
/* 0524 */ jalr   $t9
/* 0528 */ or     $a3, $s3, $zero
/* 052C */ lw     $t8, 0x0($s4)
/* 0530 */ addiu  $t7, $zero, -0x1
/* 0534 */ sw     $t7, 0x10($sp)
/* 0538 */ sw     $zero, 0x14($sp)
/* 053C */ lw     $t0, 0x0($t8)
/* 0540 */ lw     $gp, 0x50($sp)
/* 0544 */ or     $a0, $s2, $zero
/* 0548 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 054C */ addiu  $a1, $zero, 0x425
/* 0550 */ or     $a2, $s1, $zero
/* 0554 */ jalr   $t9
/* 0558 */ or     $a3, $s3, $zero
/* 055C */ lw     $t2, 0x0($s4)
/* 0560 */ addiu  $t1, $zero, -0x1
/* 0564 */ sw     $t1, 0x10($sp)
/* 0568 */ sw     $zero, 0x14($sp)
/* 056C */ lw     $t3, 0x0($t2)
/* 0570 */ lw     $gp, 0x50($sp)
/* 0574 */ or     $a0, $s2, $zero
/* 0578 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 057C */ addiu  $a1, $zero, 0x426
/* 0580 */ or     $a2, $s1, $zero
/* 0584 */ jalr   $t9
/* 0588 */ or     $a3, $s3, $zero
/* 058C */ lw     $t5, 0x0($s4)
/* 0590 */ addiu  $t4, $zero, -0x1
/* 0594 */ sw     $t4, 0x10($sp)
/* 0598 */ sw     $zero, 0x14($sp)
/* 059C */ lw     $t6, 0x0($t5)
/* 05A0 */ lw     $gp, 0x50($sp)
/* 05A4 */ or     $a0, $s2, $zero
/* 05A8 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 05AC */ addiu  $a1, $zero, 0x426
/* 05B0 */ or     $a2, $s1, $zero
/* 05B4 */ jalr   $t9
/* 05B8 */ or     $a3, $s3, $zero
/* 05BC */ lw     $gp, 0x50($sp)
/* 05C0 */ lw     $v1, 0xE0($s2)
.L5C4:
/* 05C4 */ lw     $s1, GOT_bss($gp)
/* 05C8 */ lui    $s3, 0x20
/* 05CC */ andi   $t7, $v1, 0x2
/* 05D0 */ ori    $s3, $s3, 0x1
/* 05D4 */ lw     $s4, GOT_gDLL_partfx($gp)
/* 05D8 */ beqz   $t7, .L678
/* 05DC */ addiu  $s1, $s1, %lo(bss_0)
/* 05E0 */ lw     $t0, 0x0($s4)
/* 05E4 */ addiu  $t8, $zero, -0x1
/* 05E8 */ sw     $t8, 0x10($sp)
/* 05EC */ sw     $zero, 0x14($sp)
/* 05F0 */ lw     $t1, 0x0($t0)
/* 05F4 */ or     $a0, $s2, $zero
/* 05F8 */ addiu  $a1, $zero, 0x427
/* 05FC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0600 */ or     $a2, $s1, $zero
/* 0604 */ or     $a3, $s3, $zero
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ lw     $t3, 0x0($s4)
/* 0614 */ addiu  $t2, $zero, -0x1
/* 0618 */ sw     $t2, 0x10($sp)
/* 061C */ sw     $zero, 0x14($sp)
/* 0620 */ lw     $t4, 0x0($t3)
/* 0624 */ lw     $gp, 0x50($sp)
/* 0628 */ or     $a0, $s2, $zero
/* 062C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0630 */ addiu  $a1, $zero, 0x427
/* 0634 */ or     $a2, $s1, $zero
/* 0638 */ jalr   $t9
/* 063C */ or     $a3, $s3, $zero
/* 0640 */ lw     $t6, 0x0($s4)
/* 0644 */ addiu  $t5, $zero, -0x1
/* 0648 */ sw     $t5, 0x10($sp)
/* 064C */ sw     $zero, 0x14($sp)
/* 0650 */ lw     $t7, 0x0($t6)
/* 0654 */ lw     $gp, 0x50($sp)
/* 0658 */ or     $a0, $s2, $zero
/* 065C */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0660 */ addiu  $a1, $zero, 0x427
/* 0664 */ or     $a2, $s1, $zero
/* 0668 */ jalr   $t9
/* 066C */ or     $a3, $s3, $zero
/* 0670 */ lw     $gp, 0x50($sp)
/* 0674 */ lw     $v1, 0xE0($s2)
.L678:
/* 0678 */ andi   $t8, $v1, 0x4
/* 067C */ beqz   $t8, .L7F8
/* 0680 */ or     $s0, $zero, $zero
.L684:
/* 0684 */ lw     $t1, 0x0($s4)
/* 0688 */ addiu  $t0, $zero, -0x1
/* 068C */ sw     $t0, 0x10($sp)
/* 0690 */ sw     $zero, 0x14($sp)
/* 0694 */ lw     $t2, 0x0($t1)
/* 0698 */ or     $a0, $s2, $zero
/* 069C */ addiu  $a1, $zero, 0x427
/* 06A0 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 06A4 */ or     $a2, $s1, $zero
/* 06A8 */ or     $a3, $s3, $zero
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ addiu  $s0, $s0, 0x1
/* 06B8 */ slti   $at, $s0, 0x14
/* 06BC */ bnez   $at, .L684
/* 06C0 */ lw     $gp, 0x50($sp)
/* 06C4 */ lui    $at, 0x4080
/* 06C8 */ mtc1   $at, $f22
/* 06CC */ lui    $at, 0x4120
/* 06D0 */ mtc1   $at, $f20
/* 06D4 */ mtc1   $zero, $f24
/* 06D8 */ or     $s0, $zero, $zero
/* 06DC */ addiu  $s3, $zero, 0x7
/* 06E0 */ lw     $s1, GOT_gDLL_waterfx($gp)
.L6E4:
/* 06E4 */ lw     $t9, GOT_mathRnd($gp)
/* 06E8 */ addiu  $a0, $zero, -0x32
/* 06EC */ addiu  $a1, $zero, 0x32
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ mtc1   $v0, $f8
/* 06FC */ lw     $gp, 0x50($sp)
/* 0700 */ addiu  $a0, $zero, -0x32
/* 0704 */ cvt.s.w $f10, $f8
/* 0708 */ lw     $at, GOT_bss($gp)
/* 070C */ lw     $t9, GOT_mathRnd($gp)
/* 0710 */ addiu  $a1, $zero, 0x32
/* 0714 */ lwc1   $f6, %lo(bss_C)($at)
/* 0718 */ div.s  $f16, $f10, $f20
/* 071C */ add.s  $f18, $f6, $f16
/* 0720 */ jalr   $t9
/* 0724 */ swc1   $f18, %lo(bss_C)($at)
/* 0728 */ mtc1   $v0, $f8
/* 072C */ lw     $gp, 0x50($sp)
/* 0730 */ mfc1   $a3, $f22
/* 0734 */ cvt.s.w $f10, $f8
/* 0738 */ lw     $at, GOT_bss($gp)
/* 073C */ lwc1   $f4, %lo(bss_14)($at)
/* 0740 */ div.s  $f6, $f10, $f20
/* 0744 */ add.s  $f16, $f4, $f6
/* 0748 */ swc1   $f16, %lo(bss_14)($at)
/* 074C */ lw     $t3, 0x0($s1)
/* 0750 */ lw     $at, GOT_bss($gp)
/* 0754 */ mfc1   $a2, $f16
/* 0758 */ lw     $t4, 0x0($t3)
/* 075C */ lwc1   $f14, 0x10($s2)
/* 0760 */ lwc1   $f12, %lo(bss_C)($at)
/* 0764 */ lw     $t9, 0x10($t4)  # gDLL_waterfx[3]
/* 0768 */ jalr   $t9
/* 076C */ nop
/* 0770 */ lw     $t6, 0x0($s1)
/* 0774 */ lwc1   $f14, 0x10($s2)
/* 0778 */ addiu  $t5, $zero, 0x3
/* 077C */ sw     $t5, 0x14($sp)
/* 0780 */ swc1   $f24, 0x10($sp)
/* 0784 */ lw     $gp, 0x50($sp)
/* 0788 */ lw     $t7, 0x0($t6)
/* 078C */ or     $a3, $zero, $zero
/* 0790 */ lw     $at, GOT_bss($gp)
/* 0794 */ lw     $t9, 0x14($t7)  # gDLL_waterfx[4]
/* 0798 */ lwc1   $f12, %lo(bss_C)($at)
/* 079C */ jalr   $t9
/* 07A0 */ lw     $a2, %lo(bss_14)($at)
/* 07A4 */ addiu  $s0, $s0, 0x1
/* 07A8 */ bne    $s0, $s3, .L6E4
/* 07AC */ lw     $gp, 0x50($sp)
/* 07B0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 07B4 */ sw     $zero, 0x10($sp)
/* 07B8 */ sw     $zero, 0x14($sp)
/* 07BC */ lw     $t8, 0x0($t8)
/* 07C0 */ sw     $zero, 0x18($sp)
/* 07C4 */ or     $a0, $s2, $zero
/* 07C8 */ lw     $t0, 0x0($t8)
/* 07CC */ addiu  $a1, $zero, 0x3D8
/* 07D0 */ addiu  $a2, $zero, 0x7F
/* 07D4 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 07D8 */ or     $a3, $zero, $zero
/* 07DC */ jalr   $t9
/* 07E0 */ nop
/* 07E4 */ lw     $t1, 0xE0($s2)
/* 07E8 */ addiu  $at, $zero, -0x5
/* 07EC */ lw     $gp, 0x50($sp)
/* 07F0 */ and    $t2, $t1, $at
/* 07F4 */ sw     $t2, 0xE0($s2)
.L7F8:
/* 07F8 */ lw     $ra, 0x54($sp)
.L7FC:
/* 07FC */ ldc1   $f20, 0x20($sp)
/* 0800 */ ldc1   $f22, 0x28($sp)
/* 0804 */ ldc1   $f24, 0x30($sp)
/* 0808 */ lw     $s0, 0x3C($sp)
/* 080C */ lw     $s1, 0x40($sp)
/* 0810 */ lw     $s2, 0x44($sp)
/* 0814 */ lw     $s3, 0x48($sp)
/* 0818 */ lw     $s4, 0x4C($sp)
/* 081C */ jr     $ra
/* 0820 */ addiu  $sp, $sp, 0x58

# export 4
glabel SC_animlightfoo_free
/* 0824 */ lui    $gp, 0x0
/* 0828 */ ori    $gp, $gp, 0x0
/* 082C */ nop
/* 0830 */ addiu  $sp, $sp, -0x40
/* 0834 */ sw     $ra, 0x34($sp)
/* 0838 */ sw     $gp, 0x30($sp)
/* 083C */ sw     $s3, 0x2C($sp)
/* 0840 */ sw     $s2, 0x28($sp)
/* 0844 */ sw     $s1, 0x24($sp)
/* 0848 */ sw     $s0, 0x20($sp)
/* 084C */ sw     $a0, 0x40($sp)
/* 0850 */ sw     $a1, 0x44($sp)
/* 0854 */ lw     $t6, 0x40($sp)
/* 0858 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 085C */ lw     $a0, 0xB8($t6)
/* 0860 */ lw     $t7, 0x0($t7)
/* 0864 */ sw     $a0, 0x3C($sp)
/* 0868 */ lw     $t8, 0x0($t7)
/* 086C */ lw     $t9, 0x24($t8)  # gDLL_animseq[8]
/* 0870 */ jalr   $t9
/* 0874 */ nop
/* 0878 */ lw     $gp, 0x30($sp)
/* 087C */ or     $s0, $zero, $zero
/* 0880 */ lw     $s1, 0x3C($sp)
/* 0884 */ addiu  $s2, $zero, 0x10
/* 0888 */ lw     $s3, GOT_gDLL_amsfx($gp)
.L88C:
/* 088C */ lw     $a0, 0x34($s1)
/* 0890 */ beql   $a0, $zero, .L8B4
/* 0894 */ addiu  $s0, $s0, 0x4
/* 0898 */ lw     $t0, 0x0($s3)
/* 089C */ lw     $t1, 0x0($t0)
/* 08A0 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 08A4 */ jalr   $t9
/* 08A8 */ nop
/* 08AC */ lw     $gp, 0x30($sp)
/* 08B0 */ addiu  $s0, $s0, 0x4
.L8B4:
/* 08B4 */ bne    $s0, $s2, .L88C
/* 08B8 */ addiu  $s1, $s1, 0x4
/* 08BC */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 08C0 */ sw     $zero, 0x10($sp)
/* 08C4 */ lw     $a0, 0x40($sp)
/* 08C8 */ lw     $t2, 0x0($t2)
/* 08CC */ ori    $a1, $zero, 0xFFFF
/* 08D0 */ or     $a2, $zero, $zero
/* 08D4 */ lw     $t3, 0x0($t2)
/* 08D8 */ or     $a3, $zero, $zero
/* 08DC */ lw     $t9, 0x8($t3)  # gDLL_amseq2[1]
/* 08E0 */ jalr   $t9
/* 08E4 */ nop
/* 08E8 */ lw     $t4, 0x3C($sp)
/* 08EC */ lw     $gp, 0x30($sp)
/* 08F0 */ lw     $a0, 0x30($t4)
/* 08F4 */ beql   $a0, $zero, .L918
/* 08F8 */ lw     $ra, 0x34($sp)
/* 08FC */ lw     $t5, 0x0($s3)
/* 0900 */ lw     $t6, 0x0($t5)
/* 0904 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0908 */ jalr   $t9
/* 090C */ nop
/* 0910 */ lw     $gp, 0x30($sp)
/* 0914 */ lw     $ra, 0x34($sp)
.L918:
/* 0918 */ lw     $s0, 0x20($sp)
/* 091C */ lw     $s1, 0x24($sp)
/* 0920 */ lw     $s2, 0x28($sp)
/* 0924 */ lw     $s3, 0x2C($sp)
/* 0928 */ jr     $ra
/* 092C */ addiu  $sp, $sp, 0x40

# export 5
glabel SC_animlightfoo_getModelFlags
/* 0930 */ sw     $a0, 0x0($sp)
/* 0934 */ addiu  $v0, $zero, 0xB
/* 0938 */ jr     $ra
/* 093C */ nop

# export 6
glabel SC_animlightfoo_getStateSize
/* 0940 */ sw     $a0, 0x0($sp)
/* 0944 */ sw     $a1, 0x4($sp)
/* 0948 */ addiu  $v0, $zero, 0x144
/* 094C */ jr     $ra
/* 0950 */ nop
/* 0954 */ nop
/* 0958 */ nop
/* 095C */ nop

dll_rodata
jtbl_0:
    .gpword .L374
    .gpword .L388
    .gpword .L39C
    .gpword .L3B0
    .gpword .L3C4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0xC
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0xC
