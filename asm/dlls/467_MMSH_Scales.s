# DLL 467 (id 0x8102): MMSH_Scales (objects: MMSH_Scales)
# text 0x530, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   MMSH_Scales_ctor
dll_dtor   MMSH_Scales_dtor
dll_export MMSH_Scales_setup  # 0
dll_export MMSH_Scales_control  # 1
dll_export MMSH_Scales_update  # 2
dll_export MMSH_Scales_print  # 3
dll_export MMSH_Scales_free  # 4
dll_export MMSH_Scales_getModelFlags  # 5
dll_export MMSH_Scales_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_animseq, 0x10
got_import func_800233F4, 0x14
got_import func_800213EC, 0x18
got_import D_8008C954, 0x1C
got_import func_80021150, 0x20
got_import func_80022338, 0x24
got_import func_80035000, 0x28
got_import gDLL_amsfx, 0x2C
got_import gDLL_amseq2, 0x30
dll_gp_relocs
    .word MMSH_Scales_setup
    .word MMSH_Scales_control
    .word MMSH_Scales_print
    .word MMSH_Scales_free
dll_data_relocs
dll_got_end

dll_text

glabel MMSH_Scales_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MMSH_Scales_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MMSH_Scales_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ lui    $at, 0x3F80
/* 002C */ sw     $s1, 0x24($sp)
/* 0030 */ sw     $s0, 0x20($sp)
/* 0034 */ mtc1   $at, $f0
/* 0038 */ or     $s0, $a1, $zero
/* 003C */ or     $s1, $a0, $zero
/* 0040 */ sw     $ra, 0x2C($sp)
/* 0044 */ sw     $gp, 0x28($sp)
/* 0048 */ sw     $a2, 0x40($sp)
/* 004C */ addiu  $v1, $zero, -0x1
/* 0050 */ lw     $a2, 0xB8($s1)
/* 0054 */ lh     $t6, 0x1A($s0)
/* 0058 */ lui    $at, 0x4F80
/* 005C */ sh     $v1, 0x7A($a2)
/* 0060 */ sh     $t6, 0x76($a2)
/* 0064 */ lbu    $t7, 0x24($s0)
/* 0068 */ mtc1   $t7, $f4
/* 006C */ bgez   $t7, .L80
/* 0070 */ cvt.s.w $f6, $f4
/* 0074 */ mtc1   $at, $f8
/* 0078 */ nop
/* 007C */ add.s  $f6, $f6, $f8
.L80:
/* 0080 */ add.s  $f10, $f6, $f0
/* 0084 */ sw     $v1, 0x28($a2)
/* 0088 */ div.s  $f16, $f0, $f10
/* 008C */ swc1   $f16, 0x24($a2)
/* 0090 */ lw     $v0, 0xDC($s1)
/* 0094 */ bnez   $v0, .LE0
/* 0098 */ nop
/* 009C */ lh     $t8, 0x18($s0)
/* 00A0 */ addiu  $at, $zero, 0x1
/* 00A4 */ beq    $t8, $at, .LE0
/* 00A8 */ nop
/* 00AC */ lw     $t9, GOT_gDLL_animseq($gp)
/* 00B0 */ or     $a0, $a2, $zero
/* 00B4 */ or     $a1, $s0, $zero
/* 00B8 */ lw     $t9, 0x0($t9)
/* 00BC */ lw     $t0, 0x0($t9)
/* 00C0 */ lw     $t9, 0x1C($t0)  # gDLL_animseq[6]
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lh     $t1, 0x18($s0)
/* 00D0 */ lw     $gp, 0x28($sp)
/* 00D4 */ addiu  $t2, $t1, 0x1
/* 00D8 */ b      .L15C
/* 00DC */ sw     $t2, 0xDC($s1)
.LE0:
/* 00E0 */ beqz   $v0, .L15C
/* 00E4 */ nop
/* 00E8 */ lh     $t3, 0x18($s0)
/* 00EC */ addiu  $t4, $t3, 0x1
/* 00F0 */ beq    $v0, $t4, .L15C
/* 00F4 */ nop
/* 00F8 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 00FC */ sw     $a2, 0x34($sp)
/* 0100 */ or     $a0, $a2, $zero
/* 0104 */ lw     $t5, 0x0($t5)
/* 0108 */ lw     $t6, 0x0($t5)
/* 010C */ lw     $t9, 0x24($t6)  # gDLL_animseq[8]
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lh     $v0, 0x18($s0)
/* 011C */ addiu  $v1, $zero, -0x1
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ beq    $v1, $v0, .L154
/* 0128 */ lw     $a2, 0x34($sp)
/* 012C */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0130 */ or     $a0, $a2, $zero
/* 0134 */ or     $a1, $s0, $zero
/* 0138 */ lw     $t7, 0x0($t7)
/* 013C */ lw     $t8, 0x0($t7)
/* 0140 */ lw     $t9, 0x1C($t8)  # gDLL_animseq[6]
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $gp, 0x28($sp)
/* 0150 */ lh     $v0, 0x18($s0)
.L154:
/* 0154 */ addiu  $t0, $v0, 0x1
/* 0158 */ sw     $t0, 0xDC($s1)
.L15C:
/* 015C */ lw     $t9, GOT_func_800233F4($gp)
/* 0160 */ addiu  $a0, $zero, 0x24
/* 0164 */ addiu  $a1, $zero, 0x1B8
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ lwc1   $f18, 0xC($s1)
/* 0174 */ lw     $gp, 0x28($sp)
/* 0178 */ addiu  $t1, $zero, 0x20
/* 017C */ swc1   $f18, 0x8($v0)
/* 0180 */ lwc1   $f4, 0x10($s1)
/* 0184 */ addiu  $t2, $zero, 0x4
/* 0188 */ addiu  $t3, $zero, 0xFF
/* 018C */ swc1   $f4, 0xC($v0)
/* 0190 */ lwc1   $f8, 0x14($s1)
/* 0194 */ sb     $t1, 0x4($v0)
/* 0198 */ sb     $t2, 0x5($v0)
/* 019C */ sb     $t3, 0x7($v0)
/* 01A0 */ swc1   $f8, 0x10($v0)
/* 01A4 */ lw     $t9, GOT_func_800213EC($gp)
/* 01A8 */ sw     $zero, 0x10($sp)
/* 01AC */ or     $a0, $v0, $zero
/* 01B0 */ addiu  $a1, $zero, 0x5
/* 01B4 */ addiu  $a2, $zero, -0x1
/* 01B8 */ jalr   $t9
/* 01BC */ addiu  $a3, $zero, -0x1
/* 01C0 */ lw     $gp, 0x28($sp)
/* 01C4 */ sw     $v0, 0xC8($s1)
/* 01C8 */ lwc1   $f0, 0x8($v0)
/* 01CC */ add.s  $f6, $f0, $f0
/* 01D0 */ swc1   $f6, 0x8($v0)
/* 01D4 */ lw     $ra, 0x2C($sp)
/* 01D8 */ lw     $s0, 0x20($sp)
/* 01DC */ lw     $s1, 0x24($sp)
/* 01E0 */ jr     $ra
/* 01E4 */ addiu  $sp, $sp, 0x38

# export 1
glabel MMSH_Scales_control
/* 01E8 */ lui    $gp, 0x0
/* 01EC */ ori    $gp, $gp, 0x0
/* 01F0 */ nop
/* 01F4 */ addiu  $sp, $sp, -0x50
/* 01F8 */ sw     $ra, 0x1C($sp)
/* 01FC */ sw     $gp, 0x18($sp)
/* 0200 */ sw     $s0, 0x14($sp)
/* 0204 */ lw     $v0, 0x4C($a0)
/* 0208 */ beql   $v0, $zero, .L364
/* 020C */ lw     $ra, 0x1C($sp)
/* 0210 */ lh     $t6, 0x18($v0)
/* 0214 */ addiu  $at, $zero, -0x1
/* 0218 */ beql   $t6, $at, .L364
/* 021C */ lw     $ra, 0x1C($sp)
/* 0220 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0224 */ sw     $a0, 0x50($sp)
/* 0228 */ lw     $a1, GOT_D_8008C954($gp)
/* 022C */ lw     $t7, 0x0($t7)
/* 0230 */ lbu    $a1, 0x0($a1)
/* 0234 */ lw     $t8, 0x0($t7)
/* 0238 */ lw     $t9, 0x14($t8)  # gDLL_animseq[4]
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x18($sp)
/* 0248 */ beqz   $v0, .L360
/* 024C */ sw     $v0, 0x4C($sp)
/* 0250 */ lw     $v0, 0x50($sp)
/* 0254 */ addiu  $t2, $zero, -0x2
/* 0258 */ addiu  $a0, $sp, 0x4C
/* 025C */ lh     $t3, 0xB4($v0)
/* 0260 */ bnel   $t2, $t3, .L364
/* 0264 */ lw     $ra, 0x1C($sp)
/* 0268 */ lw     $a2, 0xB8($v0)
/* 026C */ lw     $t9, GOT_func_80021150($gp)
/* 0270 */ addiu  $a1, $sp, 0x30
/* 0274 */ lb     $s0, 0x63($a2)
/* 0278 */ jalr   $t9
/* 027C */ sw     $zero, 0x38($sp)
/* 0280 */ lw     $t4, 0x30($sp)
/* 0284 */ lw     $gp, 0x18($sp)
/* 0288 */ lw     $t1, 0x38($sp)
/* 028C */ addiu  $t2, $zero, -0x2
/* 0290 */ or     $a3, $zero, $zero
/* 0294 */ blez   $t4, .L2FC
/* 0298 */ sw     $zero, 0x4C($sp)
/* 029C */ or     $a1, $v0, $zero
/* 02A0 */ addiu  $t0, $zero, 0x10
.L2A4:
/* 02A4 */ lw     $v1, 0x0($a1)
/* 02A8 */ lw     $t7, 0x4C($sp)
/* 02AC */ lh     $a0, 0xB4($v1)
/* 02B0 */ bne    $s0, $a0, .L2BC
/* 02B4 */ nop
/* 02B8 */ or     $t1, $v1, $zero
.L2BC:
/* 02BC */ bnel   $t2, $a0, .L2E8
/* 02C0 */ lw     $t9, 0x30($sp)
/* 02C4 */ lh     $t5, 0x44($v1)
/* 02C8 */ bnel   $t0, $t5, .L2E8
/* 02CC */ lw     $t9, 0x30($sp)
/* 02D0 */ lw     $a2, 0xB8($v1)
/* 02D4 */ lb     $t6, 0x63($a2)
/* 02D8 */ bnel   $s0, $t6, .L2E8
/* 02DC */ lw     $t9, 0x30($sp)
/* 02E0 */ addiu  $a3, $a3, 0x1
/* 02E4 */ lw     $t9, 0x30($sp)
.L2E8:
/* 02E8 */ addiu  $t8, $t7, 0x1
/* 02EC */ sw     $t8, 0x4C($sp)
/* 02F0 */ slt    $at, $t8, $t9
/* 02F4 */ bnez   $at, .L2A4
/* 02F8 */ addiu  $a1, $a1, 0x4
.L2FC:
/* 02FC */ slti   $at, $a3, 0x2
/* 0300 */ beql   $at, $zero, .L348
/* 0304 */ lw     $a0, 0x50($sp)
/* 0308 */ beql   $t1, $zero, .L348
/* 030C */ lw     $a0, 0x50($sp)
/* 0310 */ lh     $t3, 0xB4($t1)
/* 0314 */ addiu  $v0, $zero, -0x1
/* 0318 */ beql   $v0, $t3, .L348
/* 031C */ lw     $a0, 0x50($sp)
/* 0320 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0324 */ sh     $v0, 0xB4($t1)
/* 0328 */ or     $a0, $s0, $zero
/* 032C */ lw     $t4, 0x0($t4)
/* 0330 */ lw     $t5, 0x0($t4)
/* 0334 */ lw     $t9, 0x4C($t5)  # gDLL_animseq[18]
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $gp, 0x18($sp)
/* 0344 */ lw     $a0, 0x50($sp)
.L348:
/* 0348 */ addiu  $v0, $zero, -0x1
/* 034C */ sh     $v0, 0xB4($a0)
/* 0350 */ lw     $t9, GOT_func_80022338($gp)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x18($sp)
.L360:
/* 0360 */ lw     $ra, 0x1C($sp)
.L364:
/* 0364 */ lw     $s0, 0x14($sp)
/* 0368 */ addiu  $sp, $sp, 0x50
/* 036C */ jr     $ra
/* 0370 */ nop

# export 2
glabel MMSH_Scales_update
/* 0374 */ sw     $a0, 0x0($sp)
/* 0378 */ jr     $ra
/* 037C */ nop

# export 3
glabel MMSH_Scales_print
/* 0380 */ lui    $gp, 0x0
/* 0384 */ ori    $gp, $gp, 0x0
/* 0388 */ nop
/* 038C */ addiu  $sp, $sp, -0x28
/* 0390 */ sw     $ra, 0x24($sp)
/* 0394 */ sw     $gp, 0x20($sp)
/* 0398 */ lb     $t6, 0x3F($sp)
/* 039C */ lw     $t7, 0x38($sp)
/* 03A0 */ lui    $at, 0x3F80
/* 03A4 */ beql   $t6, $zero, .L3C8
/* 03A8 */ lw     $ra, 0x24($sp)
/* 03AC */ lw     $t9, GOT_func_80035000($gp)
/* 03B0 */ mtc1   $at, $f18
/* 03B4 */ sw     $t7, 0x10($sp)
/* 03B8 */ jalr   $t9
/* 03BC */ swc1   $f18, 0x14($sp)
/* 03C0 */ lw     $gp, 0x20($sp)
/* 03C4 */ lw     $ra, 0x24($sp)
.L3C8:
/* 03C8 */ addiu  $sp, $sp, 0x28
/* 03CC */ jr     $ra
/* 03D0 */ nop

# export 4
glabel MMSH_Scales_free
/* 03D4 */ lui    $gp, 0x0
/* 03D8 */ ori    $gp, $gp, 0x0
/* 03DC */ nop
/* 03E0 */ addiu  $sp, $sp, -0x40
/* 03E4 */ sw     $ra, 0x34($sp)
/* 03E8 */ sw     $gp, 0x30($sp)
/* 03EC */ sw     $s3, 0x2C($sp)
/* 03F0 */ sw     $s2, 0x28($sp)
/* 03F4 */ sw     $s1, 0x24($sp)
/* 03F8 */ sw     $s0, 0x20($sp)
/* 03FC */ sw     $a0, 0x40($sp)
/* 0400 */ sw     $a1, 0x44($sp)
/* 0404 */ lw     $t6, 0x40($sp)
/* 0408 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 040C */ lw     $a0, 0xB8($t6)
/* 0410 */ lw     $t7, 0x0($t7)
/* 0414 */ sw     $a0, 0x3C($sp)
/* 0418 */ lw     $t8, 0x0($t7)
/* 041C */ lw     $t9, 0x24($t8)  # gDLL_animseq[8]
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $gp, 0x30($sp)
/* 042C */ or     $s0, $zero, $zero
/* 0430 */ lw     $s1, 0x3C($sp)
/* 0434 */ addiu  $s2, $zero, 0x10
/* 0438 */ lw     $s3, GOT_gDLL_amsfx($gp)
.L43C:
/* 043C */ lw     $a0, 0x34($s1)
/* 0440 */ beql   $a0, $zero, .L464
/* 0444 */ addiu  $s0, $s0, 0x4
/* 0448 */ lw     $t0, 0x0($s3)
/* 044C */ lw     $t1, 0x0($t0)
/* 0450 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $gp, 0x30($sp)
/* 0460 */ addiu  $s0, $s0, 0x4
.L464:
/* 0464 */ bne    $s0, $s2, .L43C
/* 0468 */ addiu  $s1, $s1, 0x4
/* 046C */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 0470 */ sw     $zero, 0x10($sp)
/* 0474 */ lw     $a0, 0x40($sp)
/* 0478 */ lw     $t2, 0x0($t2)
/* 047C */ ori    $a1, $zero, 0xFFFF
/* 0480 */ or     $a2, $zero, $zero
/* 0484 */ lw     $t3, 0x0($t2)
/* 0488 */ or     $a3, $zero, $zero
/* 048C */ lw     $t9, 0x8($t3)  # gDLL_amseq2[1]
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ lw     $t4, 0x3C($sp)
/* 049C */ lw     $gp, 0x30($sp)
/* 04A0 */ lw     $a0, 0x30($t4)
/* 04A4 */ beql   $a0, $zero, .L4C8
/* 04A8 */ lw     $t7, 0x40($sp)
/* 04AC */ lw     $t5, 0x0($s3)
/* 04B0 */ lw     $t6, 0x0($t5)
/* 04B4 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x30($sp)
/* 04C4 */ lw     $t7, 0x40($sp)
.L4C8:
/* 04C8 */ lw     $t8, 0x44($sp)
/* 04CC */ lw     $a0, 0xC8($t7)
/* 04D0 */ beql   $a0, $zero, .L4F4
/* 04D4 */ lw     $ra, 0x34($sp)
/* 04D8 */ bnel   $t8, $zero, .L4F4
/* 04DC */ lw     $ra, 0x34($sp)
/* 04E0 */ lw     $t9, GOT_func_80022338($gp)
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lw     $gp, 0x30($sp)
/* 04F0 */ lw     $ra, 0x34($sp)
.L4F4:
/* 04F4 */ lw     $s0, 0x20($sp)
/* 04F8 */ lw     $s1, 0x24($sp)
/* 04FC */ lw     $s2, 0x28($sp)
/* 0500 */ lw     $s3, 0x2C($sp)
/* 0504 */ jr     $ra
/* 0508 */ addiu  $sp, $sp, 0x40

# export 5
glabel MMSH_Scales_getModelFlags
/* 050C */ sw     $a0, 0x0($sp)
/* 0510 */ addiu  $v0, $zero, 0xB
/* 0514 */ jr     $ra
/* 0518 */ nop

# export 6
glabel MMSH_Scales_getStateSize
/* 051C */ sw     $a0, 0x0($sp)
/* 0520 */ sw     $a1, 0x4($sp)
/* 0524 */ addiu  $v0, $zero, 0x144
/* 0528 */ jr     $ra
/* 052C */ nop
