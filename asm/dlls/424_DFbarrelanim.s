# DLL 424 (id 0x80D7): DFbarrelanim (objects: DFbarrelanim)
# text 0x5F0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFbarrelanim_ctor
dll_dtor   DFbarrelanim_dtor
dll_export DFbarrelanim_setup  # 0
dll_export DFbarrelanim_control  # 1
dll_export DFbarrelanim_update  # 2
dll_export DFbarrelanim_print  # 3
dll_export DFbarrelanim_free  # 4
dll_export DFbarrelanim_getModelFlags  # 5
dll_export DFbarrelanim_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023A00, 0x10
got_import gDLL_animseq, 0x14
got_import D_8008C950, 0x18
got_import func_80021150, 0x1C
got_import gDLL_partfx, 0x20
got_import func_800233F4, 0x24
got_import func_800213EC, 0x28
got_import func_80035000, 0x2C
got_import gDLL_amsfx, 0x30
got_import gDLL_amseq2, 0x34
dll_gp_relocs
    .word DFbarrelanim_setup
    .word DFbarrelanim_control
    .word DFbarrelanim_print
    .word DFbarrelanim_free
dll_data_relocs
dll_got_end

dll_text

glabel DFbarrelanim_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFbarrelanim_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFbarrelanim_setup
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
/* 00AC */ bnez   $v0, .LF4
/* 00B0 */ nop
/* 00B4 */ lh     $t8, 0x18($s0)
/* 00B8 */ addiu  $at, $zero, 0x1
/* 00BC */ beq    $t8, $at, .LF4
/* 00C0 */ nop
/* 00C4 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 00C8 */ or     $a1, $s0, $zero
/* 00CC */ lw     $t9, 0x0($t9)
/* 00D0 */ lw     $t0, 0x0($t9)
/* 00D4 */ lw     $t9, 0x1C($t0)  # gDLL_animseq[6]
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lh     $t1, 0x18($s0)
/* 00E4 */ lw     $gp, 0x20($sp)
/* 00E8 */ addiu  $t2, $t1, 0x1
/* 00EC */ b      .L168
/* 00F0 */ sw     $t2, 0xDC($s1)
.LF4:
/* 00F4 */ beql   $v0, $zero, .L16C
/* 00F8 */ lw     $v0, 0x64($s1)
/* 00FC */ lh     $t3, 0x18($s0)
/* 0100 */ addiu  $t4, $t3, 0x1
/* 0104 */ beql   $v0, $t4, .L16C
/* 0108 */ lw     $v0, 0x64($s1)
/* 010C */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0110 */ sw     $a0, 0x2C($sp)
/* 0114 */ lw     $t5, 0x0($t5)
/* 0118 */ lw     $t6, 0x0($t5)
/* 011C */ lw     $t9, 0x24($t6)  # gDLL_animseq[8]
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lh     $v0, 0x18($s0)
/* 012C */ addiu  $v1, $zero, -0x1
/* 0130 */ lw     $gp, 0x20($sp)
/* 0134 */ beq    $v1, $v0, .L160
/* 0138 */ lw     $a0, 0x2C($sp)
/* 013C */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0140 */ or     $a1, $s0, $zero
/* 0144 */ lw     $t7, 0x0($t7)
/* 0148 */ lw     $t8, 0x0($t7)
/* 014C */ lw     $t9, 0x1C($t8)  # gDLL_animseq[6]
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x20($sp)
/* 015C */ lh     $v0, 0x18($s0)
.L160:
/* 0160 */ addiu  $t0, $v0, 0x1
/* 0164 */ sw     $t0, 0xDC($s1)
.L168:
/* 0168 */ lw     $v0, 0x64($s1)
.L16C:
/* 016C */ addiu  $t1, $zero, 0x64
/* 0170 */ beql   $v0, $zero, .L18C
/* 0174 */ lw     $ra, 0x24($sp)
/* 0178 */ sb     $t1, 0x3A($v0)
/* 017C */ lw     $t3, 0x64($s1)
/* 0180 */ addiu  $t2, $zero, 0x96
/* 0184 */ sb     $t2, 0x3B($t3)
/* 0188 */ lw     $ra, 0x24($sp)
.L18C:
/* 018C */ lw     $s0, 0x18($sp)
/* 0190 */ lw     $s1, 0x1C($sp)
/* 0194 */ jr     $ra
/* 0198 */ addiu  $sp, $sp, 0x30

# export 1
glabel DFbarrelanim_control
/* 019C */ lui    $gp, 0x0
/* 01A0 */ ori    $gp, $gp, 0x0
/* 01A4 */ nop
/* 01A8 */ addiu  $sp, $sp, -0x88
/* 01AC */ sw     $s0, 0x30($sp)
/* 01B0 */ or     $s0, $a0, $zero
/* 01B4 */ sw     $ra, 0x4C($sp)
/* 01B8 */ sw     $gp, 0x48($sp)
/* 01BC */ sw     $s5, 0x44($sp)
/* 01C0 */ sw     $s4, 0x40($sp)
/* 01C4 */ sw     $s3, 0x3C($sp)
/* 01C8 */ sw     $s2, 0x38($sp)
/* 01CC */ sw     $s1, 0x34($sp)
/* 01D0 */ sdc1   $f22, 0x28($sp)
/* 01D4 */ sdc1   $f20, 0x20($sp)
/* 01D8 */ lw     $v0, 0x4C($s0)
/* 01DC */ beql   $v0, $zero, .L42C
/* 01E0 */ lw     $ra, 0x4C($sp)
/* 01E4 */ lh     $t6, 0x18($v0)
/* 01E8 */ addiu  $s5, $zero, -0x1
/* 01EC */ beql   $s5, $t6, .L42C
/* 01F0 */ lw     $ra, 0x4C($sp)
/* 01F4 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 01F8 */ lw     $a1, GOT_D_8008C950($gp)
/* 01FC */ lw     $s3, 0xB8($s0)
/* 0200 */ lw     $t7, 0x0($t7)
/* 0204 */ or     $a0, $s0, $zero
/* 0208 */ lbu    $a1, 0x0($a1)
/* 020C */ lw     $t8, 0x0($t7)
/* 0210 */ lw     $t9, 0x14($t8)  # gDLL_animseq[4]
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x48($sp)
/* 0220 */ beqz   $v0, .L310
/* 0224 */ sw     $v0, 0x84($sp)
/* 0228 */ lh     $t0, 0xB4($s0)
/* 022C */ addiu  $s4, $zero, -0x2
/* 0230 */ or     $s2, $zero, $zero
/* 0234 */ bnel   $s4, $t0, .L314
/* 0238 */ lbu    $v1, 0x98($s3)
/* 023C */ lw     $t9, GOT_func_80021150($gp)
/* 0240 */ lb     $s1, 0x63($s3)
/* 0244 */ addiu  $a0, $sp, 0x84
/* 0248 */ jalr   $t9
/* 024C */ addiu  $a1, $sp, 0x68
/* 0250 */ lw     $t1, 0x68($sp)
/* 0254 */ lw     $gp, 0x48($sp)
/* 0258 */ or     $a2, $zero, $zero
/* 025C */ blez   $t1, .L2C4
/* 0260 */ sw     $zero, 0x84($sp)
/* 0264 */ or     $a1, $v0, $zero
/* 0268 */ addiu  $a3, $zero, 0x10
.L26C:
/* 026C */ lw     $v1, 0x0($a1)
/* 0270 */ lw     $t4, 0x84($sp)
/* 0274 */ lh     $a0, 0xB4($v1)
/* 0278 */ bne    $s1, $a0, .L284
/* 027C */ nop
/* 0280 */ or     $s2, $v1, $zero
.L284:
/* 0284 */ bnel   $s4, $a0, .L2B0
/* 0288 */ lw     $t6, 0x68($sp)
/* 028C */ lh     $t2, 0x44($v1)
/* 0290 */ bnel   $a3, $t2, .L2B0
/* 0294 */ lw     $t6, 0x68($sp)
/* 0298 */ lw     $s3, 0xB8($v1)
/* 029C */ lb     $t3, 0x63($s3)
/* 02A0 */ bnel   $s1, $t3, .L2B0
/* 02A4 */ lw     $t6, 0x68($sp)
/* 02A8 */ addiu  $a2, $a2, 0x1
/* 02AC */ lw     $t6, 0x68($sp)
.L2B0:
/* 02B0 */ addiu  $t5, $t4, 0x1
/* 02B4 */ sw     $t5, 0x84($sp)
/* 02B8 */ slt    $at, $t5, $t6
/* 02BC */ bnez   $at, .L26C
/* 02C0 */ addiu  $a1, $a1, 0x4
.L2C4:
/* 02C4 */ slti   $at, $a2, 0x2
/* 02C8 */ beqz   $at, .L308
/* 02CC */ nop
/* 02D0 */ beqz   $s2, .L308
/* 02D4 */ nop
/* 02D8 */ lh     $t7, 0xB4($s2)
/* 02DC */ beq    $s5, $t7, .L308
/* 02E0 */ nop
/* 02E4 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 02E8 */ sh     $s5, 0xB4($s2)
/* 02EC */ or     $a0, $s1, $zero
/* 02F0 */ lw     $t8, 0x0($t8)
/* 02F4 */ lw     $t9, 0x0($t8)
/* 02F8 */ lw     $t9, 0x4C($t9)  # gDLL_animseq[18]
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x48($sp)
.L308:
/* 0308 */ b      .L428
/* 030C */ sh     $s5, 0xB4($s0)
.L310:
/* 0310 */ lbu    $v1, 0x98($s3)
.L314:
/* 0314 */ or     $s1, $zero, $zero
/* 0318 */ or     $s2, $s3, $zero
/* 031C */ blez   $v1, .L428
/* 0320 */ lui    $at, 0x4100
/* 0324 */ mtc1   $at, $f22
/* 0328 */ lui    $at, 0x4140
/* 032C */ mtc1   $at, $f20
/* 0330 */ addiu  $s5, $zero, 0x1
/* 0334 */ lw     $s4, GOT_gDLL_partfx($gp)
.L338:
/* 0338 */ lbu    $t0, 0x8E($s2)
/* 033C */ bnel   $s5, $t0, .L41C
/* 0340 */ addiu  $s1, $s1, 0x1
/* 0344 */ lw     $t9, GOT_func_800233F4($gp)
/* 0348 */ addiu  $a0, $zero, 0x24
/* 034C */ addiu  $a1, $zero, 0x253
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lwc1   $f4, 0x10($s0)
/* 035C */ lwc1   $f8, 0xC($s0)
/* 0360 */ lw     $gp, 0x48($sp)
/* 0364 */ add.s  $f6, $f4, $f20
/* 0368 */ or     $a0, $v0, $zero
/* 036C */ addiu  $a1, $zero, 0x5
/* 0370 */ addiu  $a3, $zero, -0x1
/* 0374 */ swc1   $f6, 0x10($s0)
/* 0378 */ swc1   $f8, 0x8($v0)
/* 037C */ lwc1   $f10, 0x10($s0)
/* 0380 */ add.s  $f16, $f10, $f22
/* 0384 */ swc1   $f16, 0xC($v0)
/* 0388 */ lwc1   $f18, 0x14($s0)
/* 038C */ swc1   $f18, 0x10($v0)
/* 0390 */ lw     $t9, GOT_func_800213EC($gp)
/* 0394 */ lw     $t1, 0x30($s0)
/* 0398 */ lb     $a2, 0xAC($s0)
/* 039C */ jalr   $t9
/* 03A0 */ sw     $t1, 0x10($sp)
/* 03A4 */ lw     $t3, 0x0($s4)
/* 03A8 */ addiu  $t2, $zero, -0x1
/* 03AC */ sw     $t2, 0x10($sp)
/* 03B0 */ sw     $zero, 0x14($sp)
/* 03B4 */ lw     $t4, 0x0($t3)
/* 03B8 */ lw     $gp, 0x48($sp)
/* 03BC */ or     $a0, $s0, $zero
/* 03C0 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 03C4 */ addiu  $a1, $zero, 0x355
/* 03C8 */ or     $a2, $zero, $zero
/* 03CC */ jalr   $t9
/* 03D0 */ or     $a3, $zero, $zero
/* 03D4 */ lw     $t6, 0x0($s4)
/* 03D8 */ addiu  $t5, $zero, -0x1
/* 03DC */ sw     $t5, 0x10($sp)
/* 03E0 */ sw     $zero, 0x14($sp)
/* 03E4 */ lw     $t7, 0x0($t6)
/* 03E8 */ lw     $gp, 0x48($sp)
/* 03EC */ or     $a0, $s0, $zero
/* 03F0 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 03F4 */ addiu  $a1, $zero, 0x352
/* 03F8 */ or     $a2, $zero, $zero
/* 03FC */ jalr   $t9
/* 0400 */ or     $a3, $zero, $zero
/* 0404 */ lwc1   $f4, 0x10($s0)
/* 0408 */ lw     $gp, 0x48($sp)
/* 040C */ sub.s  $f6, $f4, $f20
/* 0410 */ swc1   $f6, 0x10($s0)
/* 0414 */ lbu    $v1, 0x98($s3)
/* 0418 */ addiu  $s1, $s1, 0x1
.L41C:
/* 041C */ slt    $at, $s1, $v1
/* 0420 */ bnez   $at, .L338
/* 0424 */ addiu  $s2, $s2, 0x1
.L428:
/* 0428 */ lw     $ra, 0x4C($sp)
.L42C:
/* 042C */ ldc1   $f20, 0x20($sp)
/* 0430 */ ldc1   $f22, 0x28($sp)
/* 0434 */ lw     $s0, 0x30($sp)
/* 0438 */ lw     $s1, 0x34($sp)
/* 043C */ lw     $s2, 0x38($sp)
/* 0440 */ lw     $s3, 0x3C($sp)
/* 0444 */ lw     $s4, 0x40($sp)
/* 0448 */ lw     $s5, 0x44($sp)
/* 044C */ jr     $ra
/* 0450 */ addiu  $sp, $sp, 0x88

# export 2
glabel DFbarrelanim_update
/* 0454 */ sw     $a0, 0x0($sp)
/* 0458 */ jr     $ra
/* 045C */ nop

# export 3
glabel DFbarrelanim_print
/* 0460 */ lui    $gp, 0x0
/* 0464 */ ori    $gp, $gp, 0x0
/* 0468 */ nop
/* 046C */ addiu  $sp, $sp, -0x28
/* 0470 */ sw     $ra, 0x24($sp)
/* 0474 */ sw     $gp, 0x20($sp)
/* 0478 */ lb     $t6, 0x3F($sp)
/* 047C */ lw     $t7, 0x38($sp)
/* 0480 */ lui    $at, 0x3F80
/* 0484 */ beql   $t6, $zero, .L4A8
/* 0488 */ lw     $ra, 0x24($sp)
/* 048C */ lw     $t9, GOT_func_80035000($gp)
/* 0490 */ mtc1   $at, $f18
/* 0494 */ sw     $t7, 0x10($sp)
/* 0498 */ jalr   $t9
/* 049C */ swc1   $f18, 0x14($sp)
/* 04A0 */ lw     $gp, 0x20($sp)
/* 04A4 */ lw     $ra, 0x24($sp)
.L4A8:
/* 04A8 */ addiu  $sp, $sp, 0x28
/* 04AC */ jr     $ra
/* 04B0 */ nop

# export 4
glabel DFbarrelanim_free
/* 04B4 */ lui    $gp, 0x0
/* 04B8 */ ori    $gp, $gp, 0x0
/* 04BC */ nop
/* 04C0 */ addiu  $sp, $sp, -0x40
/* 04C4 */ sw     $ra, 0x34($sp)
/* 04C8 */ sw     $gp, 0x30($sp)
/* 04CC */ sw     $s3, 0x2C($sp)
/* 04D0 */ sw     $s2, 0x28($sp)
/* 04D4 */ sw     $s1, 0x24($sp)
/* 04D8 */ sw     $s0, 0x20($sp)
/* 04DC */ sw     $a0, 0x40($sp)
/* 04E0 */ sw     $a1, 0x44($sp)
/* 04E4 */ lw     $t6, 0x40($sp)
/* 04E8 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 04EC */ lw     $a0, 0xB8($t6)
/* 04F0 */ lw     $t7, 0x0($t7)
/* 04F4 */ sw     $a0, 0x3C($sp)
/* 04F8 */ lw     $t8, 0x0($t7)
/* 04FC */ lw     $t9, 0x24($t8)  # gDLL_animseq[8]
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lw     $gp, 0x30($sp)
/* 050C */ or     $s0, $zero, $zero
/* 0510 */ lw     $s1, 0x3C($sp)
/* 0514 */ addiu  $s2, $zero, 0x10
/* 0518 */ lw     $s3, GOT_gDLL_amsfx($gp)
.L51C:
/* 051C */ lw     $a0, 0x34($s1)
/* 0520 */ beql   $a0, $zero, .L544
/* 0524 */ addiu  $s0, $s0, 0x4
/* 0528 */ lw     $t0, 0x0($s3)
/* 052C */ lw     $t1, 0x0($t0)
/* 0530 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ lw     $gp, 0x30($sp)
/* 0540 */ addiu  $s0, $s0, 0x4
.L544:
/* 0544 */ bne    $s0, $s2, .L51C
/* 0548 */ addiu  $s1, $s1, 0x4
/* 054C */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 0550 */ sw     $zero, 0x10($sp)
/* 0554 */ lw     $a0, 0x40($sp)
/* 0558 */ lw     $t2, 0x0($t2)
/* 055C */ ori    $a1, $zero, 0xFFFF
/* 0560 */ or     $a2, $zero, $zero
/* 0564 */ lw     $t3, 0x0($t2)
/* 0568 */ or     $a3, $zero, $zero
/* 056C */ lw     $t9, 0x8($t3)  # gDLL_amseq2[1]
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ lw     $t4, 0x3C($sp)
/* 057C */ lw     $gp, 0x30($sp)
/* 0580 */ lw     $a0, 0x30($t4)
/* 0584 */ beql   $a0, $zero, .L5A8
/* 0588 */ lw     $ra, 0x34($sp)
/* 058C */ lw     $t5, 0x0($s3)
/* 0590 */ lw     $t6, 0x0($t5)
/* 0594 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ lw     $gp, 0x30($sp)
/* 05A4 */ lw     $ra, 0x34($sp)
.L5A8:
/* 05A8 */ lw     $s0, 0x20($sp)
/* 05AC */ lw     $s1, 0x24($sp)
/* 05B0 */ lw     $s2, 0x28($sp)
/* 05B4 */ lw     $s3, 0x2C($sp)
/* 05B8 */ jr     $ra
/* 05BC */ addiu  $sp, $sp, 0x40

# export 5
glabel DFbarrelanim_getModelFlags
/* 05C0 */ sw     $a0, 0x0($sp)
/* 05C4 */ addiu  $v0, $zero, 0xB
/* 05C8 */ jr     $ra
/* 05CC */ nop

# export 6
glabel DFbarrelanim_getStateSize
/* 05D0 */ sw     $a0, 0x0($sp)
/* 05D4 */ sw     $a1, 0x4($sp)
/* 05D8 */ addiu  $v0, $zero, 0x144
/* 05DC */ jr     $ra
/* 05E0 */ nop
/* 05E4 */ nop
/* 05E8 */ nop
/* 05EC */ nop
