# DLL 647 (id 0x81B6): DFP_RotatePuzzl (objects: DFP_RotatePuzzl)
# text 0x1180, rodata 0x0, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFP_RotatePuzzl_ctor
dll_dtor   DFP_RotatePuzzl_dtor
dll_export DFP_RotatePuzzl_setup  # 0
dll_export DFP_RotatePuzzl_control  # 1
dll_export DFP_RotatePuzzl_update  # 2
dll_export DFP_RotatePuzzl_print  # 3
dll_export DFP_RotatePuzzl_free  # 4
dll_export DFP_RotatePuzzl_getModelFlags  # 5
dll_export DFP_RotatePuzzl_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_amsfx, 0x14
got_import bitTableSet, 0x18
got_import D_8008C958, 0x1C
got_import vec3fRotate, 0x20
got_import objFreeObject, 0x24
got_import objNewPlacement, 0x28
got_import objSetupObject, 0x2C
dll_gp_relocs
    .word DFP_RotatePuzzl_setup
    .word DFP_RotatePuzzl_control
    .word DFP_RotatePuzzl_free
    .word DFP_RotatePuzzl_createEmitter
    .word DFP_RotatePuzzl_checkBeam
dll_data_relocs
dll_got_end

dll_text

glabel DFP_RotatePuzzl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_RotatePuzzl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_RotatePuzzl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ lw     $v0, GOT_data($gp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ or     $s1, $a0, $zero
/* 0034 */ sw     $ra, 0x24($sp)
/* 0038 */ sw     $gp, 0x20($sp)
/* 003C */ sw     $s2, 0x1C($sp)
/* 0040 */ sw     $s0, 0x14($sp)
/* 0044 */ sw     $a2, 0x30($sp)
/* 0048 */ addiu  $v0, $v0, %lo(data_0)
/* 004C */ lb     $t6, 0x18($a1)
/* 0050 */ lw     $t8, GOT_text($gp)
/* 0054 */ lw     $s0, 0xB8($s1)
/* 0058 */ lwc1   $f4, 0x10($s1)
/* 005C */ sll    $t7, $t6, 8
/* 0060 */ addiu  $t8, $t8, %lo(DFP_RotatePuzzl_emptySeqCallback)
/* 0064 */ sh     $t7, 0x0($s1)
/* 0068 */ sw     $t8, 0xBC($s1)
/* 006C */ swc1   $f4, 0x0($s0)
/* 0070 */ lb     $t9, 0x19($a1)
/* 0074 */ addiu  $t0, $zero, 0x681
/* 0078 */ sh     $t0, 0x8($s0)
/* 007C */ sb     $t9, 0xF($s0)
/* 0080 */ lh     $t1, 0x20($a1)
/* 0084 */ addiu  $t2, $zero, 0x1
/* 0088 */ sh     $t2, 0xC($s0)
/* 008C */ sh     $t1, 0xA($s0)
/* 0090 */ sh     $zero, 0x0($v0)
/* 0094 */ sh     $zero, 0x2($v0)
/* 0098 */ sh     $zero, 0x4($v0)
/* 009C */ sh     $zero, 0x6($v0)
/* 00A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00A4 */ lh     $a0, 0x8($s0)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ beqz   $v0, .LC4
/* 00B4 */ lw     $gp, 0x20($sp)
/* 00B8 */ addiu  $t3, $zero, 0x1
/* 00BC */ b      .LF0
/* 00C0 */ sb     $t3, 0xE($s0)
.LC4:
/* 00C4 */ or     $s0, $zero, $zero
/* 00C8 */ addiu  $s2, $zero, 0x4
.LCC:
/* 00CC */ lw     $t9, GOT_text($gp)
/* 00D0 */ or     $a0, $s1, $zero
/* 00D4 */ andi   $a1, $s0, 0xFF
/* 00D8 */ addiu  $t9, $t9, %lo(DFP_RotatePuzzl_createEmitter)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ addiu  $s0, $s0, 0x1
/* 00E8 */ bne    $s0, $s2, .LCC
/* 00EC */ lw     $gp, 0x20($sp)
.LF0:
/* 00F0 */ lhu    $t4, 0xB0($s1)
/* 00F4 */ ori    $t5, $t4, 0x6000
/* 00F8 */ sh     $t5, 0xB0($s1)
/* 00FC */ lw     $ra, 0x24($sp)
/* 0100 */ lw     $s0, 0x14($sp)
/* 0104 */ lw     $s1, 0x18($sp)
/* 0108 */ lw     $s2, 0x1C($sp)
/* 010C */ jr     $ra
/* 0110 */ addiu  $sp, $sp, 0x28

# export 1
glabel DFP_RotatePuzzl_control
/* 0114 */ lui    $gp, 0x0
/* 0118 */ ori    $gp, $gp, 0x0
/* 011C */ nop
/* 0120 */ addiu  $sp, $sp, -0x70
/* 0124 */ sw     $s3, 0x34($sp)
/* 0128 */ or     $s3, $a0, $zero
/* 012C */ sw     $ra, 0x3C($sp)
/* 0130 */ sw     $gp, 0x38($sp)
/* 0134 */ sw     $s2, 0x30($sp)
/* 0138 */ sw     $s1, 0x2C($sp)
/* 013C */ sw     $s0, 0x28($sp)
/* 0140 */ lw     $s0, 0xB8($s3)
/* 0144 */ lbu    $t6, 0xE($s0)
/* 0148 */ bnel   $t6, $zero, .L658
/* 014C */ lw     $ra, 0x3C($sp)
/* 0150 */ lw     $t7, 0x4($s0)
/* 0154 */ bnel   $t7, $zero, .L198
/* 0158 */ lbu    $t0, 0x10($s0)
/* 015C */ lw     $s1, GOT_gDLL_amsfx($gp)
/* 0160 */ sw     $zero, 0x10($sp)
/* 0164 */ sw     $zero, 0x14($sp)
/* 0168 */ lw     $t8, 0x0($s1)
/* 016C */ sw     $zero, 0x18($sp)
/* 0170 */ or     $a0, $s3, $zero
/* 0174 */ lw     $t9, 0x0($t8)
/* 0178 */ addiu  $a1, $zero, 0x99E
/* 017C */ addiu  $a2, $zero, 0x7F
/* 0180 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0184 */ addiu  $a3, $s0, 0x4
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x38($sp)
/* 0194 */ lbu    $t0, 0x10($s0)
.L198:
/* 0198 */ addiu  $at, $zero, 0x4
/* 019C */ lw     $s1, GOT_gDLL_amsfx($gp)
/* 01A0 */ bne    $t0, $at, .L224
/* 01A4 */ nop
/* 01A8 */ lw     $a0, 0x4($s0)
/* 01AC */ beql   $a0, $zero, .L1D4
/* 01B0 */ lw     $t3, 0x0($s1)
/* 01B4 */ lw     $t1, 0x0($s1)
/* 01B8 */ lw     $t2, 0x0($t1)
/* 01BC */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x38($sp)
/* 01CC */ sw     $zero, 0x4($s0)
/* 01D0 */ lw     $t3, 0x0($s1)
.L1D4:
/* 01D4 */ sw     $zero, 0x10($sp)
/* 01D8 */ sw     $zero, 0x14($sp)
/* 01DC */ sw     $zero, 0x18($sp)
/* 01E0 */ lw     $t4, 0x0($t3)
/* 01E4 */ or     $a0, $s3, $zero
/* 01E8 */ addiu  $a1, $zero, 0x798
/* 01EC */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 01F0 */ addiu  $a2, $zero, 0x7F
/* 01F4 */ or     $a3, $zero, $zero
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x38($sp)
/* 0204 */ addiu  $t5, $zero, 0x1
/* 0208 */ sb     $t5, 0xE($s0)
/* 020C */ lw     $t9, GOT_bitTableSet($gp)
/* 0210 */ lh     $a0, 0x8($s0)
/* 0214 */ addiu  $a1, $zero, 0x1
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x38($sp)
.L224:
/* 0224 */ lw     $t9, GOT_bitTableGet($gp)
/* 0228 */ lh     $a0, 0xA($s0)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ sll    $v1, $v0, 16
/* 0238 */ sra    $t6, $v1, 16
/* 023C */ lw     $gp, 0x38($sp)
/* 0240 */ beqz   $t6, .L290
/* 0244 */ or     $v1, $t6, $zero
/* 0248 */ lbu    $t7, 0xE($s0)
/* 024C */ bnel   $t7, $zero, .L294
/* 0250 */ lh     $v0, 0xC($s0)
/* 0254 */ lh     $t8, 0xC($s0)
/* 0258 */ slti   $at, $t8, 0x33
/* 025C */ bnel   $at, $zero, .L294
/* 0260 */ lh     $v0, 0xC($s0)
/* 0264 */ lw     $at, GOT_D_8008C958($gp)
/* 0268 */ lh     $t0, 0x0($s3)
/* 026C */ lwc1   $f4, 0x0($at)
/* 0270 */ trunc.w.s $f6, $f4
/* 0274 */ mfc1   $t4, $f6
/* 0278 */ nop
/* 027C */ sll    $t9, $t4, 4
/* 0280 */ subu   $t9, $t9, $t4
/* 0284 */ sll    $t9, $t9, 1
/* 0288 */ addu   $t5, $t0, $t9
/* 028C */ sh     $t5, 0x0($s3)
.L290:
/* 0290 */ lh     $v0, 0xC($s0)
.L294:
/* 0294 */ beql   $v0, $zero, .L30C
/* 0298 */ mtc1   $zero, $f0
/* 029C */ beql   $v1, $zero, .L30C
/* 02A0 */ mtc1   $zero, $f0
/* 02A4 */ lw     $at, GOT_D_8008C958($gp)
/* 02A8 */ addiu  $t4, $zero, 0xC8
/* 02AC */ lwc1   $f8, 0x0($at)
/* 02B0 */ trunc.w.s $f10, $f8
/* 02B4 */ mfc1   $t1, $f10
/* 02B8 */ nop
/* 02BC */ subu   $t2, $v0, $t1
/* 02C0 */ sh     $t2, 0xC($s0)
/* 02C4 */ lh     $t3, 0xC($s0)
/* 02C8 */ bgtzl  $t3, .L30C
/* 02CC */ mtc1   $zero, $f0
/* 02D0 */ sh     $t4, 0xC($s0)
/* 02D4 */ lw     $t0, 0x0($s1)
/* 02D8 */ sw     $zero, 0x18($sp)
/* 02DC */ sw     $zero, 0x14($sp)
/* 02E0 */ sw     $zero, 0x10($sp)
/* 02E4 */ lw     $t9, 0x0($t0)
/* 02E8 */ or     $a0, $s3, $zero
/* 02EC */ addiu  $a1, $zero, 0x88B
/* 02F0 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 02F4 */ addiu  $a2, $zero, 0x7F
/* 02F8 */ or     $a3, $zero, $zero
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x38($sp)
/* 0308 */ mtc1   $zero, $f0
.L30C:
/* 030C */ lui    $at, 0x3F80
/* 0310 */ mtc1   $at, $f16
/* 0314 */ sh     $zero, 0x54($sp)
/* 0318 */ sh     $zero, 0x52($sp)
/* 031C */ or     $s2, $zero, $zero
/* 0320 */ swc1   $f0, 0x5C($sp)
/* 0324 */ swc1   $f0, 0x60($sp)
/* 0328 */ swc1   $f0, 0x64($sp)
/* 032C */ swc1   $f16, 0x58($sp)
.L330:
/* 0330 */ lw     $t6, GOT_bss($gp)
/* 0334 */ sll    $t5, $s2, 2
/* 0338 */ lui    $at, 0x4270
/* 033C */ addiu  $t6, $t6, %lo(bss_0)
/* 0340 */ addu   $s1, $t5, $t6
/* 0344 */ lw     $s0, 0x0($s1)
/* 0348 */ sll    $t2, $s2, 14
/* 034C */ beql   $s0, $zero, .L3E0
/* 0350 */ addiu  $s2, $s2, 0x1
/* 0354 */ swc1   $f0, 0xC($s0)
/* 0358 */ lw     $t7, 0x0($s1)
/* 035C */ mtc1   $at, $f18
/* 0360 */ lui    $at, 0x42BA
/* 0364 */ mtc1   $at, $f4
/* 0368 */ swc1   $f18, 0x10($t7)
/* 036C */ lw     $t8, 0x0($s1)
/* 0370 */ subu   $t2, $t2, $s2
/* 0374 */ addiu  $a0, $sp, 0x50
/* 0378 */ swc1   $f4, 0x14($t8)
/* 037C */ lh     $t1, 0x0($s3)
/* 0380 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0384 */ lw     $a1, 0x0($s1)
/* 0388 */ addu   $t3, $t1, $t2
/* 038C */ sh     $t3, 0x50($sp)
/* 0390 */ jalr   $t9
/* 0394 */ addiu  $a1, $a1, 0xC
/* 0398 */ lw     $s0, 0x0($s1)
/* 039C */ lwc1   $f8, 0xC($s3)
/* 03A0 */ lw     $gp, 0x38($sp)
/* 03A4 */ lwc1   $f6, 0xC($s0)
/* 03A8 */ mtc1   $zero, $f0
/* 03AC */ add.s  $f10, $f6, $f8
/* 03B0 */ swc1   $f10, 0xC($s0)
/* 03B4 */ lw     $s0, 0x0($s1)
/* 03B8 */ lwc1   $f18, 0x10($s3)
/* 03BC */ lwc1   $f16, 0x10($s0)
/* 03C0 */ add.s  $f4, $f16, $f18
/* 03C4 */ swc1   $f4, 0x10($s0)
/* 03C8 */ lw     $s0, 0x0($s1)
/* 03CC */ lwc1   $f8, 0x14($s3)
/* 03D0 */ lwc1   $f6, 0x14($s0)
/* 03D4 */ add.s  $f10, $f6, $f8
/* 03D8 */ swc1   $f10, 0x14($s0)
/* 03DC */ addiu  $s2, $s2, 0x1
.L3E0:
/* 03E0 */ sll    $t4, $s2, 16
/* 03E4 */ sra    $s2, $t4, 16
/* 03E8 */ slti   $at, $s2, 0x4
/* 03EC */ bnez   $at, .L330
/* 03F0 */ nop
/* 03F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 03F8 */ addiu  $a0, $zero, 0x677
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ bnez   $v0, .L428
/* 0408 */ lw     $gp, 0x38($sp)
/* 040C */ lw     $s0, GOT_data($gp)
/* 0410 */ addiu  $s0, $s0, %lo(data_0)
/* 0414 */ lh     $v1, 0x0($s0)
/* 0418 */ beqz   $v1, .L498
/* 041C */ slti   $at, $v1, 0xDC
/* 0420 */ beqz   $at, .L498
/* 0424 */ nop
.L428:
/* 0428 */ lw     $s0, GOT_data($gp)
/* 042C */ addiu  $s0, $s0, %lo(data_0)
/* 0430 */ lh     $v1, 0x0($s0)
/* 0434 */ slti   $at, $v1, 0x64
/* 0438 */ bnel   $at, $zero, .L464
/* 043C */ mtc1   $v1, $f16
/* 0440 */ lw     $t9, GOT_text($gp)
/* 0444 */ or     $a0, $s3, $zero
/* 0448 */ or     $a1, $zero, $zero
/* 044C */ addiu  $t9, $t9, %lo(DFP_RotatePuzzl_checkBeam)
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ lw     $gp, 0x38($sp)
/* 045C */ lh     $v1, 0x0($s0)
/* 0460 */ mtc1   $v1, $f16
.L464:
/* 0464 */ lw     $at, GOT_D_8008C958($gp)
/* 0468 */ cvt.s.w $f18, $f16
/* 046C */ lwc1   $f4, 0x0($at)
/* 0470 */ add.s  $f6, $f18, $f4
/* 0474 */ trunc.w.s $f8, $f6
/* 0478 */ mfc1   $t5, $f8
/* 047C */ nop
/* 0480 */ sh     $t5, 0x0($s0)
/* 0484 */ lh     $t6, 0x0($s0)
/* 0488 */ slti   $at, $t6, 0xDC
/* 048C */ bnez   $at, .L498
/* 0490 */ nop
/* 0494 */ sh     $zero, 0x0($s0)
.L498:
/* 0498 */ lw     $t9, GOT_bitTableGet($gp)
/* 049C */ addiu  $a0, $zero, 0x678
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ bnez   $v0, .L4C4
/* 04AC */ lw     $gp, 0x38($sp)
/* 04B0 */ lh     $v1, 0x2($s0)
/* 04B4 */ beqz   $v1, .L52C
/* 04B8 */ slti   $at, $v1, 0xDC
/* 04BC */ beqz   $at, .L52C
/* 04C0 */ nop
.L4C4:
/* 04C4 */ lh     $v1, 0x2($s0)
/* 04C8 */ slti   $at, $v1, 0x64
/* 04CC */ bnel   $at, $zero, .L4F8
/* 04D0 */ mtc1   $v1, $f10
/* 04D4 */ lw     $t9, GOT_text($gp)
/* 04D8 */ or     $a0, $s3, $zero
/* 04DC */ addiu  $a1, $zero, 0x1
/* 04E0 */ addiu  $t9, $t9, %lo(DFP_RotatePuzzl_checkBeam)
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lw     $gp, 0x38($sp)
/* 04F0 */ lh     $v1, 0x2($s0)
/* 04F4 */ mtc1   $v1, $f10
.L4F8:
/* 04F8 */ lw     $at, GOT_D_8008C958($gp)
/* 04FC */ cvt.s.w $f16, $f10
/* 0500 */ lwc1   $f18, 0x0($at)
/* 0504 */ add.s  $f4, $f16, $f18
/* 0508 */ trunc.w.s $f6, $f4
/* 050C */ mfc1   $t8, $f6
/* 0510 */ nop
/* 0514 */ sh     $t8, 0x2($s0)
/* 0518 */ lh     $t1, 0x2($s0)
/* 051C */ slti   $at, $t1, 0xDC
/* 0520 */ bnez   $at, .L52C
/* 0524 */ nop
/* 0528 */ sh     $zero, 0x2($s0)
.L52C:
/* 052C */ lw     $t9, GOT_bitTableGet($gp)
/* 0530 */ addiu  $a0, $zero, 0x679
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ bnez   $v0, .L558
/* 0540 */ lw     $gp, 0x38($sp)
/* 0544 */ lh     $v1, 0x4($s0)
/* 0548 */ beqz   $v1, .L5C0
/* 054C */ slti   $at, $v1, 0xDC
/* 0550 */ beqz   $at, .L5C0
/* 0554 */ nop
.L558:
/* 0558 */ lh     $v1, 0x4($s0)
/* 055C */ slti   $at, $v1, 0x64
/* 0560 */ bnel   $at, $zero, .L58C
/* 0564 */ mtc1   $v1, $f8
/* 0568 */ lw     $t9, GOT_text($gp)
/* 056C */ or     $a0, $s3, $zero
/* 0570 */ addiu  $a1, $zero, 0x2
/* 0574 */ addiu  $t9, $t9, %lo(DFP_RotatePuzzl_checkBeam)
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ lw     $gp, 0x38($sp)
/* 0584 */ lh     $v1, 0x4($s0)
/* 0588 */ mtc1   $v1, $f8
.L58C:
/* 058C */ lw     $at, GOT_D_8008C958($gp)
/* 0590 */ cvt.s.w $f10, $f8
/* 0594 */ lwc1   $f16, 0x0($at)
/* 0598 */ add.s  $f18, $f10, $f16
/* 059C */ trunc.w.s $f4, $f18
/* 05A0 */ mfc1   $t3, $f4
/* 05A4 */ nop
/* 05A8 */ sh     $t3, 0x4($s0)
/* 05AC */ lh     $t4, 0x4($s0)
/* 05B0 */ slti   $at, $t4, 0xDC
/* 05B4 */ bnez   $at, .L5C0
/* 05B8 */ nop
/* 05BC */ sh     $zero, 0x4($s0)
.L5C0:
/* 05C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 05C4 */ addiu  $a0, $zero, 0x67A
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ bnez   $v0, .L5EC
/* 05D4 */ lw     $gp, 0x38($sp)
/* 05D8 */ lh     $v1, 0x6($s0)
/* 05DC */ beqz   $v1, .L654
/* 05E0 */ slti   $at, $v1, 0xDC
/* 05E4 */ beql   $at, $zero, .L658
/* 05E8 */ lw     $ra, 0x3C($sp)
.L5EC:
/* 05EC */ lh     $v1, 0x6($s0)
/* 05F0 */ slti   $at, $v1, 0x64
/* 05F4 */ bnel   $at, $zero, .L620
/* 05F8 */ mtc1   $v1, $f6
/* 05FC */ lw     $t9, GOT_text($gp)
/* 0600 */ or     $a0, $s3, $zero
/* 0604 */ addiu  $a1, $zero, 0x3
/* 0608 */ addiu  $t9, $t9, %lo(DFP_RotatePuzzl_checkBeam)
/* 060C */ jalr   $t9
/* 0610 */ nop
/* 0614 */ lw     $gp, 0x38($sp)
/* 0618 */ lh     $v1, 0x6($s0)
/* 061C */ mtc1   $v1, $f6
.L620:
/* 0620 */ lw     $at, GOT_D_8008C958($gp)
/* 0624 */ cvt.s.w $f8, $f6
/* 0628 */ lwc1   $f10, 0x0($at)
/* 062C */ add.s  $f16, $f8, $f10
/* 0630 */ trunc.w.s $f18, $f16
/* 0634 */ mfc1   $t9, $f18
/* 0638 */ nop
/* 063C */ sh     $t9, 0x6($s0)
/* 0640 */ lh     $t5, 0x6($s0)
/* 0644 */ slti   $at, $t5, 0xDC
/* 0648 */ bnel   $at, $zero, .L658
/* 064C */ lw     $ra, 0x3C($sp)
/* 0650 */ sh     $zero, 0x6($s0)
.L654:
/* 0654 */ lw     $ra, 0x3C($sp)
.L658:
/* 0658 */ lw     $s0, 0x28($sp)
/* 065C */ lw     $s1, 0x2C($sp)
/* 0660 */ lw     $s2, 0x30($sp)
/* 0664 */ lw     $s3, 0x34($sp)
/* 0668 */ jr     $ra
/* 066C */ addiu  $sp, $sp, 0x70

# export 2
glabel DFP_RotatePuzzl_update
/* 0670 */ sw     $a0, 0x0($sp)
/* 0674 */ jr     $ra
/* 0678 */ nop

# export 3
glabel DFP_RotatePuzzl_print
/* 067C */ sw     $a0, 0x0($sp)
/* 0680 */ sw     $a1, 0x4($sp)
/* 0684 */ sw     $a2, 0x8($sp)
/* 0688 */ sw     $a3, 0xC($sp)
/* 068C */ jr     $ra
/* 0690 */ nop

# export 4
glabel DFP_RotatePuzzl_free
/* 0694 */ lui    $gp, 0x0
/* 0698 */ ori    $gp, $gp, 0x0
/* 069C */ nop
/* 06A0 */ addiu  $sp, $sp, -0x30
/* 06A4 */ sw     $s2, 0x1C($sp)
/* 06A8 */ or     $s2, $a1, $zero
/* 06AC */ sw     $ra, 0x24($sp)
/* 06B0 */ sw     $gp, 0x20($sp)
/* 06B4 */ sw     $s1, 0x18($sp)
/* 06B8 */ sw     $s0, 0x14($sp)
/* 06BC */ lw     $t6, 0xB8($a0)
/* 06C0 */ lw     $s1, GOT_bss($gp)
/* 06C4 */ or     $s0, $zero, $zero
/* 06C8 */ sw     $t6, 0x2C($sp)
/* 06CC */ addiu  $s1, $s1, %lo(bss_0)
/* 06D0 */ sll    $t7, $s0, 2
.L6D4:
/* 06D4 */ addu   $t8, $s1, $t7
/* 06D8 */ lw     $a0, 0x0($t8)
/* 06DC */ beql   $a0, $zero, .L700
/* 06E0 */ addiu  $s0, $s0, 0x1
/* 06E4 */ bnel   $s2, $zero, .L700
/* 06E8 */ addiu  $s0, $s0, 0x1
/* 06EC */ lw     $t9, GOT_objFreeObject($gp)
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ lw     $gp, 0x20($sp)
/* 06FC */ addiu  $s0, $s0, 0x1
.L700:
/* 0700 */ sll    $t9, $s0, 16
/* 0704 */ sra    $s0, $t9, 16
/* 0708 */ slti   $at, $s0, 0x4
/* 070C */ bnel   $at, $zero, .L6D4
/* 0710 */ sll    $t7, $s0, 2
/* 0714 */ lw     $t1, 0x2C($sp)
/* 0718 */ lw     $a0, 0x4($t1)
/* 071C */ beql   $a0, $zero, .L74C
/* 0720 */ lw     $ra, 0x24($sp)
/* 0724 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0728 */ lw     $t2, 0x0($t2)
/* 072C */ lw     $t3, 0x0($t2)
/* 0730 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ lw     $t4, 0x2C($sp)
/* 0740 */ lw     $gp, 0x20($sp)
/* 0744 */ sw     $zero, 0x4($t4)
/* 0748 */ lw     $ra, 0x24($sp)
.L74C:
/* 074C */ lw     $s0, 0x14($sp)
/* 0750 */ lw     $s1, 0x18($sp)
/* 0754 */ lw     $s2, 0x1C($sp)
/* 0758 */ jr     $ra
/* 075C */ addiu  $sp, $sp, 0x30

# export 5
glabel DFP_RotatePuzzl_getModelFlags
/* 0760 */ sw     $a0, 0x0($sp)
/* 0764 */ or     $v0, $zero, $zero
/* 0768 */ jr     $ra
/* 076C */ nop

# export 6
glabel DFP_RotatePuzzl_getStateSize
/* 0770 */ sw     $a0, 0x0($sp)
/* 0774 */ sw     $a1, 0x4($sp)
/* 0778 */ addiu  $v0, $zero, 0x14
/* 077C */ jr     $ra
/* 0780 */ nop

# same code as animseqReturnZeroExport15
glabel DFP_RotatePuzzl_emptySeqCallback
/* 0784 */ sw     $a0, 0x0($sp)
/* 0788 */ sw     $a1, 0x4($sp)
/* 078C */ sw     $a2, 0x8($sp)
/* 0790 */ sw     $a3, 0xC($sp)
/* 0794 */ or     $v0, $zero, $zero
/* 0798 */ jr     $ra
/* 079C */ nop

# creates one of the four FXEmit objects (0xD4) that turn with it
glabel DFP_RotatePuzzl_createEmitter
/* 07A0 */ lui    $gp, 0x0
/* 07A4 */ ori    $gp, $gp, 0x0
/* 07A8 */ nop
/* 07AC */ addiu  $sp, $sp, -0x28
/* 07B0 */ sw     $s0, 0x1C($sp)
/* 07B4 */ or     $s0, $a0, $zero
/* 07B8 */ sw     $ra, 0x24($sp)
/* 07BC */ sw     $gp, 0x20($sp)
/* 07C0 */ sw     $a1, 0x2C($sp)
/* 07C4 */ lw     $t9, GOT_objNewPlacement($gp)
/* 07C8 */ addiu  $a0, $zero, 0x2C
/* 07CC */ addiu  $a1, $zero, 0xD4
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ lw     $gp, 0x20($sp)
/* 07DC */ addiu  $v1, $zero, 0xFF
/* 07E0 */ addiu  $t0, $zero, 0x1
/* 07E4 */ addiu  $t6, $zero, 0x2
/* 07E8 */ sb     $v1, 0x6($v0)
/* 07EC */ sb     $v1, 0x7($v0)
/* 07F0 */ sb     $t6, 0x4($v0)
/* 07F4 */ sb     $t0, 0x5($v0)
/* 07F8 */ lwc1   $f4, 0xC($s0)
/* 07FC */ addiu  $a3, $zero, -0x1
/* 0800 */ addiu  $t2, $zero, 0x1
/* 0804 */ swc1   $f4, 0x8($v0)
/* 0808 */ lwc1   $f6, 0x10($s0)
/* 080C */ addiu  $t7, $zero, 0x11
/* 0810 */ or     $a0, $v0, $zero
/* 0814 */ swc1   $f6, 0xC($v0)
/* 0818 */ lwc1   $f8, 0x14($s0)
/* 081C */ sh     $a3, 0x1E($v0)
/* 0820 */ sh     $a3, 0x20($v0)
/* 0824 */ sb     $zero, 0x24($v0)
/* 0828 */ sb     $t0, 0x28($v0)
/* 082C */ sb     $zero, 0x23($v0)
/* 0830 */ sb     $zero, 0x22($v0)
/* 0834 */ sb     $zero, 0x25($v0)
/* 0838 */ sb     $zero, 0x26($v0)
/* 083C */ sb     $zero, 0x27($v0)
/* 0840 */ sb     $zero, 0x18($v0)
/* 0844 */ sb     $t2, 0x19($v0)
/* 0848 */ sh     $t7, 0x1A($v0)
/* 084C */ sh     $t2, 0x1C($v0)
/* 0850 */ sb     $v1, 0x29($v0)
/* 0854 */ swc1   $f8, 0x10($v0)
/* 0858 */ lw     $t9, GOT_objSetupObject($gp)
/* 085C */ lw     $t8, 0x30($s0)
/* 0860 */ lb     $a2, 0xAC($s0)
/* 0864 */ addiu  $a1, $zero, 0x5
/* 0868 */ jalr   $t9
/* 086C */ sw     $t8, 0x10($sp)
/* 0870 */ lw     $gp, 0x20($sp)
/* 0874 */ lbu    $t9, 0x2F($sp)
/* 0878 */ lw     $t4, GOT_bss($gp)
/* 087C */ sll    $t3, $t9, 2
/* 0880 */ addiu  $t4, $t4, %lo(bss_0)
/* 0884 */ addu   $t5, $t3, $t4
/* 0888 */ sw     $v0, 0x0($t5)
/* 088C */ lw     $ra, 0x24($sp)
/* 0890 */ addiu  $v0, $zero, 0x1
/* 0894 */ lw     $s0, 0x1C($sp)
/* 0898 */ jr     $ra
/* 089C */ addiu  $sp, $sp, 0x28

# for one of four sides: deletes the emitter that is turned there and counts it
glabel DFP_RotatePuzzl_checkBeam
/* 08A0 */ lui    $gp, 0x0
/* 08A4 */ ori    $gp, $gp, 0x0
/* 08A8 */ nop
/* 08AC */ addiu  $sp, $sp, -0x38
/* 08B0 */ sw     $s0, 0x28($sp)
/* 08B4 */ sw     $a1, 0x3C($sp)
/* 08B8 */ andi   $t6, $a1, 0xFF
/* 08BC */ or     $a1, $t6, $zero
/* 08C0 */ or     $s0, $a0, $zero
/* 08C4 */ sw     $ra, 0x34($sp)
/* 08C8 */ sw     $gp, 0x30($sp)
/* 08CC */ sw     $s1, 0x2C($sp)
/* 08D0 */ lw     $s1, 0xB8($s0)
/* 08D4 */ bnez   $a1, .LB04
/* 08D8 */ or     $v0, $a1, $zero
/* 08DC */ lw     $v1, GOT_bss($gp)
/* 08E0 */ addiu  $v1, $v1, %lo(bss_0)
/* 08E4 */ lw     $a0, 0x4($v1)
/* 08E8 */ beql   $a0, $zero, .L970
/* 08EC */ lw     $a0, 0xC($v1)
/* 08F0 */ lh     $v0, 0x0($s0)
/* 08F4 */ slti   $at, $v0, 0x6590
/* 08F8 */ beqz   $at, .L96C
/* 08FC */ slti   $at, $v0, 0x5DC1
/* 0900 */ bnel   $at, $zero, .L970
/* 0904 */ lw     $a0, 0xC($v1)
/* 0908 */ lw     $t9, GOT_objFreeObject($gp)
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ lw     $gp, 0x30($sp)
/* 0918 */ sw     $zero, 0x10($sp)
/* 091C */ sw     $zero, 0x14($sp)
/* 0920 */ lw     $v1, GOT_bss($gp)
/* 0924 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0928 */ sw     $zero, 0x18($sp)
/* 092C */ addiu  $v1, $v1, %lo(bss_0)
/* 0930 */ sw     $zero, 0x4($v1)
/* 0934 */ lw     $t7, 0x0($t7)
/* 0938 */ or     $a0, $s0, $zero
/* 093C */ addiu  $a1, $zero, 0x99B
/* 0940 */ lw     $t8, 0x0($t7)
/* 0944 */ addiu  $a2, $zero, 0x7F
/* 0948 */ or     $a3, $zero, $zero
/* 094C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0950 */ jalr   $t9
/* 0954 */ nop
/* 0958 */ lbu    $t0, 0x10($s1)
/* 095C */ lw     $gp, 0x30($sp)
/* 0960 */ addiu  $t1, $t0, 0x1
/* 0964 */ b      .L1164
/* 0968 */ sb     $t1, 0x10($s1)
.L96C:
/* 096C */ lw     $a0, 0xC($v1)
.L970:
/* 0970 */ beql   $a0, $zero, .L9F8
/* 0974 */ lw     $a0, 0x8($v1)
/* 0978 */ lh     $v0, 0x0($s0)
/* 097C */ slti   $at, $v0, -0x270F
/* 0980 */ bnez   $at, .L9F4
/* 0984 */ slti   $at, $v0, -0x1B58
/* 0988 */ beql   $at, $zero, .L9F8
/* 098C */ lw     $a0, 0x8($v1)
/* 0990 */ lw     $t9, GOT_objFreeObject($gp)
/* 0994 */ jalr   $t9
/* 0998 */ nop
/* 099C */ lw     $gp, 0x30($sp)
/* 09A0 */ sw     $zero, 0x10($sp)
/* 09A4 */ sw     $zero, 0x14($sp)
/* 09A8 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 09AC */ sw     $zero, 0x18($sp)
/* 09B0 */ or     $a0, $s0, $zero
/* 09B4 */ lw     $t2, 0x0($t2)
/* 09B8 */ addiu  $a1, $zero, 0x99B
/* 09BC */ addiu  $a2, $zero, 0x7F
/* 09C0 */ lw     $t3, 0x0($t2)
/* 09C4 */ or     $a3, $zero, $zero
/* 09C8 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 09CC */ jalr   $t9
/* 09D0 */ nop
/* 09D4 */ lw     $gp, 0x30($sp)
/* 09D8 */ lw     $v1, GOT_bss($gp)
/* 09DC */ addiu  $v1, $v1, %lo(bss_0)
/* 09E0 */ sw     $zero, 0xC($v1)
/* 09E4 */ lbu    $t4, 0x10($s1)
/* 09E8 */ addiu  $t5, $t4, 0x1
/* 09EC */ b      .L1164
/* 09F0 */ sb     $t5, 0x10($s1)
.L9F4:
/* 09F4 */ lw     $a0, 0x8($v1)
.L9F8:
/* 09F8 */ beql   $a0, $zero, .LA80
/* 09FC */ lw     $a0, 0x0($v1)
/* 0A00 */ lh     $v0, 0x0($s0)
/* 0A04 */ slti   $at, $v0, 0x2328
/* 0A08 */ beqz   $at, .LA7C
/* 0A0C */ slti   $at, $v0, 0x1771
/* 0A10 */ bnel   $at, $zero, .LA80
/* 0A14 */ lw     $a0, 0x0($v1)
/* 0A18 */ lw     $t9, GOT_objFreeObject($gp)
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ lw     $gp, 0x30($sp)
/* 0A28 */ sw     $zero, 0x10($sp)
/* 0A2C */ sw     $zero, 0x14($sp)
/* 0A30 */ lw     $v1, GOT_bss($gp)
/* 0A34 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0A38 */ sw     $zero, 0x18($sp)
/* 0A3C */ addiu  $v1, $v1, %lo(bss_0)
/* 0A40 */ sw     $zero, 0x8($v1)
/* 0A44 */ lw     $t6, 0x0($t6)
/* 0A48 */ or     $a0, $s0, $zero
/* 0A4C */ addiu  $a1, $zero, 0x99B
/* 0A50 */ lw     $t7, 0x0($t6)
/* 0A54 */ addiu  $a2, $zero, 0x7F
/* 0A58 */ or     $a3, $zero, $zero
/* 0A5C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0A60 */ jalr   $t9
/* 0A64 */ nop
/* 0A68 */ lbu    $t8, 0x10($s1)
/* 0A6C */ lw     $gp, 0x30($sp)
/* 0A70 */ addiu  $t0, $t8, 0x1
/* 0A74 */ b      .L1164
/* 0A78 */ sb     $t0, 0x10($s1)
.LA7C:
/* 0A7C */ lw     $a0, 0x0($v1)
.LA80:
/* 0A80 */ beql   $a0, $zero, .L1168
/* 0A84 */ addiu  $v0, $zero, 0x1
/* 0A88 */ lh     $v0, 0x0($s0)
/* 0A8C */ slti   $at, $v0, -0x658F
/* 0A90 */ bnez   $at, .L1164
/* 0A94 */ slti   $at, $v0, -0x5DC0
/* 0A98 */ beql   $at, $zero, .L1168
/* 0A9C */ addiu  $v0, $zero, 0x1
/* 0AA0 */ lw     $t9, GOT_objFreeObject($gp)
/* 0AA4 */ jalr   $t9
/* 0AA8 */ nop
/* 0AAC */ lw     $gp, 0x30($sp)
/* 0AB0 */ sw     $zero, 0x10($sp)
/* 0AB4 */ sw     $zero, 0x14($sp)
/* 0AB8 */ lw     $v1, GOT_bss($gp)
/* 0ABC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0AC0 */ sw     $zero, 0x18($sp)
/* 0AC4 */ addiu  $v1, $v1, %lo(bss_0)
/* 0AC8 */ sw     $zero, 0x0($v1)
/* 0ACC */ lw     $t1, 0x0($t1)
/* 0AD0 */ or     $a0, $s0, $zero
/* 0AD4 */ addiu  $a1, $zero, 0x99B
/* 0AD8 */ lw     $t2, 0x0($t1)
/* 0ADC */ addiu  $a2, $zero, 0x7F
/* 0AE0 */ or     $a3, $zero, $zero
/* 0AE4 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0AE8 */ jalr   $t9
/* 0AEC */ nop
/* 0AF0 */ lbu    $t3, 0x10($s1)
/* 0AF4 */ lw     $gp, 0x30($sp)
/* 0AF8 */ addiu  $t4, $t3, 0x1
/* 0AFC */ b      .L1164
/* 0B00 */ sb     $t4, 0x10($s1)
.LB04:
/* 0B04 */ addiu  $at, $zero, 0x1
/* 0B08 */ bnel   $v0, $at, .LD3C
/* 0B0C */ addiu  $at, $zero, 0x2
/* 0B10 */ lw     $v1, GOT_bss($gp)
/* 0B14 */ addiu  $v1, $v1, %lo(bss_0)
/* 0B18 */ lw     $a0, 0x8($v1)
/* 0B1C */ beql   $a0, $zero, .LBA4
/* 0B20 */ lw     $a0, 0x0($v1)
/* 0B24 */ lh     $v0, 0x0($s0)
/* 0B28 */ slti   $at, $v0, 0x6590
/* 0B2C */ beqz   $at, .LBA0
/* 0B30 */ slti   $at, $v0, 0x5DC1
/* 0B34 */ bnel   $at, $zero, .LBA4
/* 0B38 */ lw     $a0, 0x0($v1)
/* 0B3C */ lw     $t9, GOT_objFreeObject($gp)
/* 0B40 */ jalr   $t9
/* 0B44 */ nop
/* 0B48 */ lw     $gp, 0x30($sp)
/* 0B4C */ sw     $zero, 0x10($sp)
/* 0B50 */ sw     $zero, 0x14($sp)
/* 0B54 */ lw     $v1, GOT_bss($gp)
/* 0B58 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0B5C */ sw     $zero, 0x18($sp)
/* 0B60 */ addiu  $v1, $v1, %lo(bss_0)
/* 0B64 */ sw     $zero, 0x8($v1)
/* 0B68 */ lw     $t5, 0x0($t5)
/* 0B6C */ or     $a0, $s0, $zero
/* 0B70 */ addiu  $a1, $zero, 0x99B
/* 0B74 */ lw     $t6, 0x0($t5)
/* 0B78 */ addiu  $a2, $zero, 0x7F
/* 0B7C */ or     $a3, $zero, $zero
/* 0B80 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0B84 */ jalr   $t9
/* 0B88 */ nop
/* 0B8C */ lbu    $t7, 0x10($s1)
/* 0B90 */ lw     $gp, 0x30($sp)
/* 0B94 */ addiu  $t8, $t7, 0x1
/* 0B98 */ b      .L1164
/* 0B9C */ sb     $t8, 0x10($s1)
.LBA0:
/* 0BA0 */ lw     $a0, 0x0($v1)
.LBA4:
/* 0BA4 */ beql   $a0, $zero, .LC2C
/* 0BA8 */ lw     $a0, 0xC($v1)
/* 0BAC */ lh     $v0, 0x0($s0)
/* 0BB0 */ slti   $at, $v0, -0x270F
/* 0BB4 */ bnez   $at, .LC28
/* 0BB8 */ slti   $at, $v0, -0x1B58
/* 0BBC */ beql   $at, $zero, .LC2C
/* 0BC0 */ lw     $a0, 0xC($v1)
/* 0BC4 */ lw     $t9, GOT_objFreeObject($gp)
/* 0BC8 */ jalr   $t9
/* 0BCC */ nop
/* 0BD0 */ lw     $gp, 0x30($sp)
/* 0BD4 */ sw     $zero, 0x10($sp)
/* 0BD8 */ sw     $zero, 0x14($sp)
/* 0BDC */ lw     $v1, GOT_bss($gp)
/* 0BE0 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0BE4 */ sw     $zero, 0x18($sp)
/* 0BE8 */ addiu  $v1, $v1, %lo(bss_0)
/* 0BEC */ sw     $zero, 0x0($v1)
/* 0BF0 */ lw     $t0, 0x0($t0)
/* 0BF4 */ or     $a0, $s0, $zero
/* 0BF8 */ addiu  $a1, $zero, 0x99B
/* 0BFC */ lw     $t1, 0x0($t0)
/* 0C00 */ addiu  $a2, $zero, 0x7F
/* 0C04 */ or     $a3, $zero, $zero
/* 0C08 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0C0C */ jalr   $t9
/* 0C10 */ nop
/* 0C14 */ lbu    $t2, 0x10($s1)
/* 0C18 */ lw     $gp, 0x30($sp)
/* 0C1C */ addiu  $t3, $t2, 0x1
/* 0C20 */ b      .L1164
/* 0C24 */ sb     $t3, 0x10($s1)
.LC28:
/* 0C28 */ lw     $a0, 0xC($v1)
.LC2C:
/* 0C2C */ beql   $a0, $zero, .LCB4
/* 0C30 */ lw     $a0, 0x4($v1)
/* 0C34 */ lh     $v0, 0x0($s0)
/* 0C38 */ slti   $at, $v0, 0x2328
/* 0C3C */ beqz   $at, .LCB0
/* 0C40 */ slti   $at, $v0, 0x1771
/* 0C44 */ bnel   $at, $zero, .LCB4
/* 0C48 */ lw     $a0, 0x4($v1)
/* 0C4C */ lw     $t9, GOT_objFreeObject($gp)
/* 0C50 */ jalr   $t9
/* 0C54 */ nop
/* 0C58 */ lw     $gp, 0x30($sp)
/* 0C5C */ sw     $zero, 0x10($sp)
/* 0C60 */ sw     $zero, 0x14($sp)
/* 0C64 */ lw     $v1, GOT_bss($gp)
/* 0C68 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0C6C */ sw     $zero, 0x18($sp)
/* 0C70 */ addiu  $v1, $v1, %lo(bss_0)
/* 0C74 */ sw     $zero, 0xC($v1)
/* 0C78 */ lw     $t4, 0x0($t4)
/* 0C7C */ or     $a0, $s0, $zero
/* 0C80 */ addiu  $a1, $zero, 0x99B
/* 0C84 */ lw     $t5, 0x0($t4)
/* 0C88 */ addiu  $a2, $zero, 0x7F
/* 0C8C */ or     $a3, $zero, $zero
/* 0C90 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0C94 */ jalr   $t9
/* 0C98 */ nop
/* 0C9C */ lbu    $t6, 0x10($s1)
/* 0CA0 */ lw     $gp, 0x30($sp)
/* 0CA4 */ addiu  $t7, $t6, 0x1
/* 0CA8 */ b      .L1164
/* 0CAC */ sb     $t7, 0x10($s1)
.LCB0:
/* 0CB0 */ lw     $a0, 0x4($v1)
.LCB4:
/* 0CB4 */ beql   $a0, $zero, .L1168
/* 0CB8 */ addiu  $v0, $zero, 0x1
/* 0CBC */ lh     $v0, 0x0($s0)
/* 0CC0 */ slti   $at, $v0, -0x658F
/* 0CC4 */ bnez   $at, .L1164
/* 0CC8 */ slti   $at, $v0, -0x5DC0
/* 0CCC */ beql   $at, $zero, .L1168
/* 0CD0 */ addiu  $v0, $zero, 0x1
/* 0CD4 */ lw     $t9, GOT_objFreeObject($gp)
/* 0CD8 */ jalr   $t9
/* 0CDC */ nop
/* 0CE0 */ lw     $gp, 0x30($sp)
/* 0CE4 */ sw     $zero, 0x10($sp)
/* 0CE8 */ sw     $zero, 0x14($sp)
/* 0CEC */ lw     $v1, GOT_bss($gp)
/* 0CF0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0CF4 */ sw     $zero, 0x18($sp)
/* 0CF8 */ addiu  $v1, $v1, %lo(bss_0)
/* 0CFC */ sw     $zero, 0x4($v1)
/* 0D00 */ lw     $t8, 0x0($t8)
/* 0D04 */ or     $a0, $s0, $zero
/* 0D08 */ addiu  $a1, $zero, 0x99B
/* 0D0C */ lw     $t0, 0x0($t8)
/* 0D10 */ addiu  $a2, $zero, 0x7F
/* 0D14 */ or     $a3, $zero, $zero
/* 0D18 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0D1C */ jalr   $t9
/* 0D20 */ nop
/* 0D24 */ lbu    $t1, 0x10($s1)
/* 0D28 */ lw     $gp, 0x30($sp)
/* 0D2C */ addiu  $t2, $t1, 0x1
/* 0D30 */ b      .L1164
/* 0D34 */ sb     $t2, 0x10($s1)
/* 0D38 */ addiu  $at, $zero, 0x2
.LD3C:
/* 0D3C */ bnel   $v0, $at, .LF38
/* 0D40 */ addiu  $at, $zero, 0x3
/* 0D44 */ lw     $v1, GOT_bss($gp)
/* 0D48 */ addiu  $v1, $v1, %lo(bss_0)
/* 0D4C */ lw     $a0, 0xC($v1)
/* 0D50 */ beql   $a0, $zero, .LDD8
/* 0D54 */ lw     $a0, 0x4($v1)
/* 0D58 */ lh     $v0, 0x0($s0)
/* 0D5C */ slti   $at, $v0, 0x6590
/* 0D60 */ beqz   $at, .LDD4
/* 0D64 */ slti   $at, $v0, 0x5DC1
/* 0D68 */ bnel   $at, $zero, .LDD8
/* 0D6C */ lw     $a0, 0x4($v1)
/* 0D70 */ lw     $t9, GOT_objFreeObject($gp)
/* 0D74 */ jalr   $t9
/* 0D78 */ nop
/* 0D7C */ lw     $gp, 0x30($sp)
/* 0D80 */ sw     $zero, 0x10($sp)
/* 0D84 */ sw     $zero, 0x14($sp)
/* 0D88 */ lw     $v1, GOT_bss($gp)
/* 0D8C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0D90 */ sw     $zero, 0x18($sp)
/* 0D94 */ addiu  $v1, $v1, %lo(bss_0)
/* 0D98 */ sw     $zero, 0xC($v1)
/* 0D9C */ lw     $t3, 0x0($t3)
/* 0DA0 */ or     $a0, $s0, $zero
/* 0DA4 */ addiu  $a1, $zero, 0x99B
/* 0DA8 */ lw     $t4, 0x0($t3)
/* 0DAC */ addiu  $a2, $zero, 0x7F
/* 0DB0 */ or     $a3, $zero, $zero
/* 0DB4 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0DB8 */ jalr   $t9
/* 0DBC */ nop
/* 0DC0 */ lbu    $t5, 0x10($s1)
/* 0DC4 */ lw     $gp, 0x30($sp)
/* 0DC8 */ addiu  $t6, $t5, 0x1
/* 0DCC */ b      .L1164
/* 0DD0 */ sb     $t6, 0x10($s1)
.LDD4:
/* 0DD4 */ lw     $a0, 0x4($v1)
.LDD8:
/* 0DD8 */ beql   $a0, $zero, .LE60
/* 0DDC */ lw     $a0, 0x0($v1)
/* 0DE0 */ lh     $v0, 0x0($s0)
/* 0DE4 */ slti   $at, $v0, -0x270F
/* 0DE8 */ bnez   $at, .LE5C
/* 0DEC */ slti   $at, $v0, -0x1B58
/* 0DF0 */ beql   $at, $zero, .LE60
/* 0DF4 */ lw     $a0, 0x0($v1)
/* 0DF8 */ lw     $t9, GOT_objFreeObject($gp)
/* 0DFC */ jalr   $t9
/* 0E00 */ nop
/* 0E04 */ lw     $gp, 0x30($sp)
/* 0E08 */ sw     $zero, 0x10($sp)
/* 0E0C */ sw     $zero, 0x14($sp)
/* 0E10 */ lw     $v1, GOT_bss($gp)
/* 0E14 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0E18 */ sw     $zero, 0x18($sp)
/* 0E1C */ addiu  $v1, $v1, %lo(bss_0)
/* 0E20 */ sw     $zero, 0x4($v1)
/* 0E24 */ lw     $t7, 0x0($t7)
/* 0E28 */ or     $a0, $s0, $zero
/* 0E2C */ addiu  $a1, $zero, 0x99B
/* 0E30 */ lw     $t8, 0x0($t7)
/* 0E34 */ addiu  $a2, $zero, 0x7F
/* 0E38 */ or     $a3, $zero, $zero
/* 0E3C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0E40 */ jalr   $t9
/* 0E44 */ nop
/* 0E48 */ lbu    $t0, 0x10($s1)
/* 0E4C */ lw     $gp, 0x30($sp)
/* 0E50 */ addiu  $t1, $t0, 0x1
/* 0E54 */ b      .L1164
/* 0E58 */ sb     $t1, 0x10($s1)
.LE5C:
/* 0E5C */ lw     $a0, 0x0($v1)
.LE60:
/* 0E60 */ beql   $a0, $zero, .LEB0
/* 0E64 */ lw     $a0, 0x8($v1)
/* 0E68 */ lh     $v0, 0x0($s0)
/* 0E6C */ slti   $at, $v0, 0x2328
/* 0E70 */ beqz   $at, .LEAC
/* 0E74 */ slti   $at, $v0, 0x1771
/* 0E78 */ bnel   $at, $zero, .LEB0
/* 0E7C */ lw     $a0, 0x8($v1)
/* 0E80 */ lw     $t9, GOT_objFreeObject($gp)
/* 0E84 */ jalr   $t9
/* 0E88 */ nop
/* 0E8C */ lw     $gp, 0x30($sp)
/* 0E90 */ lw     $v1, GOT_bss($gp)
/* 0E94 */ addiu  $v1, $v1, %lo(bss_0)
/* 0E98 */ sw     $zero, 0x0($v1)
/* 0E9C */ lbu    $t2, 0x10($s1)
/* 0EA0 */ addiu  $t3, $t2, 0x1
/* 0EA4 */ b      .L1164
/* 0EA8 */ sb     $t3, 0x10($s1)
.LEAC:
/* 0EAC */ lw     $a0, 0x8($v1)
.LEB0:
/* 0EB0 */ beql   $a0, $zero, .L1168
/* 0EB4 */ addiu  $v0, $zero, 0x1
/* 0EB8 */ lh     $v0, 0x0($s0)
/* 0EBC */ slti   $at, $v0, -0x658F
/* 0EC0 */ bnez   $at, .L1164
/* 0EC4 */ slti   $at, $v0, -0x5DC0
/* 0EC8 */ beql   $at, $zero, .L1168
/* 0ECC */ addiu  $v0, $zero, 0x1
/* 0ED0 */ lw     $t9, GOT_objFreeObject($gp)
/* 0ED4 */ jalr   $t9
/* 0ED8 */ nop
/* 0EDC */ lw     $gp, 0x30($sp)
/* 0EE0 */ sw     $zero, 0x10($sp)
/* 0EE4 */ sw     $zero, 0x14($sp)
/* 0EE8 */ lw     $v1, GOT_bss($gp)
/* 0EEC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0EF0 */ sw     $zero, 0x18($sp)
/* 0EF4 */ addiu  $v1, $v1, %lo(bss_0)
/* 0EF8 */ sw     $zero, 0x8($v1)
/* 0EFC */ lw     $t4, 0x0($t4)
/* 0F00 */ or     $a0, $s0, $zero
/* 0F04 */ addiu  $a1, $zero, 0x99B
/* 0F08 */ lw     $t5, 0x0($t4)
/* 0F0C */ addiu  $a2, $zero, 0x7F
/* 0F10 */ or     $a3, $zero, $zero
/* 0F14 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0F18 */ jalr   $t9
/* 0F1C */ nop
/* 0F20 */ lbu    $t6, 0x10($s1)
/* 0F24 */ lw     $gp, 0x30($sp)
/* 0F28 */ addiu  $t7, $t6, 0x1
/* 0F2C */ b      .L1164
/* 0F30 */ sb     $t7, 0x10($s1)
/* 0F34 */ addiu  $at, $zero, 0x3
.LF38:
/* 0F38 */ bnel   $v0, $at, .L1168
/* 0F3C */ addiu  $v0, $zero, 0x1
/* 0F40 */ lw     $v1, GOT_bss($gp)
/* 0F44 */ addiu  $v1, $v1, %lo(bss_0)
/* 0F48 */ lw     $a0, 0x0($v1)
/* 0F4C */ beql   $a0, $zero, .LFD4
/* 0F50 */ lw     $a0, 0x8($v1)
/* 0F54 */ lh     $v0, 0x0($s0)
/* 0F58 */ slti   $at, $v0, 0x6590
/* 0F5C */ beqz   $at, .LFD0
/* 0F60 */ slti   $at, $v0, 0x5DC1
/* 0F64 */ bnel   $at, $zero, .LFD4
/* 0F68 */ lw     $a0, 0x8($v1)
/* 0F6C */ lw     $t9, GOT_objFreeObject($gp)
/* 0F70 */ jalr   $t9
/* 0F74 */ nop
/* 0F78 */ lw     $gp, 0x30($sp)
/* 0F7C */ sw     $zero, 0x10($sp)
/* 0F80 */ sw     $zero, 0x14($sp)
/* 0F84 */ lw     $v1, GOT_bss($gp)
/* 0F88 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0F8C */ sw     $zero, 0x18($sp)
/* 0F90 */ addiu  $v1, $v1, %lo(bss_0)
/* 0F94 */ sw     $zero, 0x0($v1)
/* 0F98 */ lw     $t8, 0x0($t8)
/* 0F9C */ or     $a0, $s0, $zero
/* 0FA0 */ addiu  $a1, $zero, 0x99B
/* 0FA4 */ lw     $t0, 0x0($t8)
/* 0FA8 */ addiu  $a2, $zero, 0x7F
/* 0FAC */ or     $a3, $zero, $zero
/* 0FB0 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0FB4 */ jalr   $t9
/* 0FB8 */ nop
/* 0FBC */ lbu    $t1, 0x10($s1)
/* 0FC0 */ lw     $gp, 0x30($sp)
/* 0FC4 */ addiu  $t2, $t1, 0x1
/* 0FC8 */ b      .L1164
/* 0FCC */ sb     $t2, 0x10($s1)
.LFD0:
/* 0FD0 */ lw     $a0, 0x8($v1)
.LFD4:
/* 0FD4 */ beql   $a0, $zero, .L105C
/* 0FD8 */ lw     $a0, 0x4($v1)
/* 0FDC */ lh     $v0, 0x0($s0)
/* 0FE0 */ slti   $at, $v0, -0x270F
/* 0FE4 */ bnez   $at, .L1058
/* 0FE8 */ slti   $at, $v0, -0x1B58
/* 0FEC */ beql   $at, $zero, .L105C
/* 0FF0 */ lw     $a0, 0x4($v1)
/* 0FF4 */ lw     $t9, GOT_objFreeObject($gp)
/* 0FF8 */ jalr   $t9
/* 0FFC */ nop
/* 1000 */ lw     $gp, 0x30($sp)
/* 1004 */ sw     $zero, 0x10($sp)
/* 1008 */ sw     $zero, 0x14($sp)
/* 100C */ lw     $v1, GOT_bss($gp)
/* 1010 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1014 */ sw     $zero, 0x18($sp)
/* 1018 */ addiu  $v1, $v1, %lo(bss_0)
/* 101C */ sw     $zero, 0x8($v1)
/* 1020 */ lw     $t3, 0x0($t3)
/* 1024 */ or     $a0, $s0, $zero
/* 1028 */ addiu  $a1, $zero, 0x99B
/* 102C */ lw     $t4, 0x0($t3)
/* 1030 */ addiu  $a2, $zero, 0x7F
/* 1034 */ or     $a3, $zero, $zero
/* 1038 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 103C */ jalr   $t9
/* 1040 */ nop
/* 1044 */ lbu    $t5, 0x10($s1)
/* 1048 */ lw     $gp, 0x30($sp)
/* 104C */ addiu  $t6, $t5, 0x1
/* 1050 */ b      .L1164
/* 1054 */ sb     $t6, 0x10($s1)
.L1058:
/* 1058 */ lw     $a0, 0x4($v1)
.L105C:
/* 105C */ beql   $a0, $zero, .L10E4
/* 1060 */ lw     $a0, 0xC($v1)
/* 1064 */ lh     $v0, 0x0($s0)
/* 1068 */ slti   $at, $v0, 0x2328
/* 106C */ beqz   $at, .L10E0
/* 1070 */ slti   $at, $v0, 0x1771
/* 1074 */ bnel   $at, $zero, .L10E4
/* 1078 */ lw     $a0, 0xC($v1)
/* 107C */ lw     $t9, GOT_objFreeObject($gp)
/* 1080 */ jalr   $t9
/* 1084 */ nop
/* 1088 */ lw     $gp, 0x30($sp)
/* 108C */ sw     $zero, 0x10($sp)
/* 1090 */ sw     $zero, 0x14($sp)
/* 1094 */ lw     $v1, GOT_bss($gp)
/* 1098 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 109C */ sw     $zero, 0x18($sp)
/* 10A0 */ addiu  $v1, $v1, %lo(bss_0)
/* 10A4 */ sw     $zero, 0x4($v1)
/* 10A8 */ lw     $t7, 0x0($t7)
/* 10AC */ or     $a0, $s0, $zero
/* 10B0 */ addiu  $a1, $zero, 0x99B
/* 10B4 */ lw     $t8, 0x0($t7)
/* 10B8 */ addiu  $a2, $zero, 0x7F
/* 10BC */ or     $a3, $zero, $zero
/* 10C0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 10C4 */ jalr   $t9
/* 10C8 */ nop
/* 10CC */ lbu    $t0, 0x10($s1)
/* 10D0 */ lw     $gp, 0x30($sp)
/* 10D4 */ addiu  $t1, $t0, 0x1
/* 10D8 */ b      .L1164
/* 10DC */ sb     $t1, 0x10($s1)
.L10E0:
/* 10E0 */ lw     $a0, 0xC($v1)
.L10E4:
/* 10E4 */ beql   $a0, $zero, .L1168
/* 10E8 */ addiu  $v0, $zero, 0x1
/* 10EC */ lh     $v0, 0x0($s0)
/* 10F0 */ slti   $at, $v0, -0x658F
/* 10F4 */ bnez   $at, .L1164
/* 10F8 */ slti   $at, $v0, -0x5DC0
/* 10FC */ beql   $at, $zero, .L1168
/* 1100 */ addiu  $v0, $zero, 0x1
/* 1104 */ lw     $t9, GOT_objFreeObject($gp)
/* 1108 */ jalr   $t9
/* 110C */ nop
/* 1110 */ lw     $gp, 0x30($sp)
/* 1114 */ sw     $zero, 0x10($sp)
/* 1118 */ sw     $zero, 0x14($sp)
/* 111C */ lw     $v1, GOT_bss($gp)
/* 1120 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1124 */ sw     $zero, 0x18($sp)
/* 1128 */ addiu  $v1, $v1, %lo(bss_0)
/* 112C */ sw     $zero, 0xC($v1)
/* 1130 */ lw     $t2, 0x0($t2)
/* 1134 */ or     $a0, $s0, $zero
/* 1138 */ addiu  $a1, $zero, 0x99B
/* 113C */ lw     $t3, 0x0($t2)
/* 1140 */ addiu  $a2, $zero, 0x7F
/* 1144 */ or     $a3, $zero, $zero
/* 1148 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 114C */ jalr   $t9
/* 1150 */ nop
/* 1154 */ lbu    $t4, 0x10($s1)
/* 1158 */ lw     $gp, 0x30($sp)
/* 115C */ addiu  $t5, $t4, 0x1
/* 1160 */ sb     $t5, 0x10($s1)
.L1164:
/* 1164 */ addiu  $v0, $zero, 0x1
.L1168:
/* 1168 */ lw     $ra, 0x34($sp)
/* 116C */ lw     $s0, 0x28($sp)
/* 1170 */ lw     $s1, 0x2C($sp)
/* 1174 */ jr     $ra
/* 1178 */ addiu  $sp, $sp, 0x38
/* 117C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
