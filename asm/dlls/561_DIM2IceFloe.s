# DLL 561 (id 0x8160): DIM2IceFloe (objects: DIM2IceFloe1, DIM2IceFloe2, DIM2IceFloe5)
# text 0x4F0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIM2IceFloe_ctor
dll_dtor   DIM2IceFloe_dtor
dll_export DIM2IceFloe_setup  # 0
dll_export DIM2IceFloe_control  # 1
dll_export DIM2IceFloe_update  # 2
dll_export DIM2IceFloe_print  # 3
dll_export DIM2IceFloe_free  # 4
dll_export DIM2IceFloe_getModelFlags  # 5
dll_export DIM2IceFloe_getStateSize  # 6
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import D_8008C950, 0x14
got_import func_800211B4, 0x18
got_import func_80004C5C, 0x1C
got_import func_80004CE8, 0x20
got_import func_80005094, 0x24
got_import func_800053B0, 0x28
got_import func_80022338, 0x2C
got_import D_8008C958, 0x30
got_import func_80016110, 0x34
got_import func_80035000, 0x38
dll_gp_relocs
    .word DIM2IceFloe_setup
    .word DIM2IceFloe_control
    .word DIM2IceFloe_print
dll_data_relocs
dll_got_end

dll_text

glabel DIM2IceFloe_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM2IceFloe_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM2IceFloe_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ sw     $a2, 0x30($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s1, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s0, 0x18($sp)
/* 0044 */ sw     $a1, 0x2C($sp)
/* 0048 */ lw     $s0, 0xB8($s1)
/* 004C */ lw     $t6, 0x14($a2)
/* 0050 */ lui    $at, 0x42C8
/* 0054 */ mtc1   $at, $f8
/* 0058 */ sw     $t6, 0xA0($s0)
/* 005C */ lh     $t7, 0x1C($a2)
/* 0060 */ addiu  $a0, $zero, -0x1E
/* 0064 */ addiu  $a1, $zero, 0x1E
/* 0068 */ mtc1   $t7, $f4
/* 006C */ nop
/* 0070 */ cvt.s.w $f6, $f4
/* 0074 */ div.s  $f10, $f6, $f8
/* 0078 */ swc1   $f10, 0xA4($s0)
/* 007C */ lw     $t9, GOT_func_800155C4($gp)
/* 0080 */ sw     $a2, 0x2C($sp)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ mtc1   $v0, $f16
/* 0090 */ lw     $gp, 0x20($sp)
/* 0094 */ addiu  $t8, $zero, -0x1
/* 0098 */ cvt.s.w $f18, $f16
/* 009C */ or     $a0, $zero, $zero
/* 00A0 */ swc1   $f18, 0xA8($s0)
/* 00A4 */ lw     $t9, 0x2C($sp)
/* 00A8 */ sw     $t8, 0x14($t9)
/* 00AC */ lw     $t0, 0x50($s1)
/* 00B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 00B4 */ lb     $a1, 0x5D($t0)
/* 00B8 */ jalr   $t9
/* 00BC */ addiu  $a1, $a1, -0x1
/* 00C0 */ lw     $gp, 0x20($sp)
/* 00C4 */ sb     $v0, 0xAD($s1)
/* 00C8 */ lw     $t1, 0x2C($sp)
/* 00CC */ or     $a0, $zero, $zero
/* 00D0 */ ori    $a1, $zero, 0xFFFF
/* 00D4 */ lb     $t2, 0x18($t1)
/* 00D8 */ sll    $t3, $t2, 8
/* 00DC */ sh     $t3, 0x0($s1)
/* 00E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lh     $v1, 0x46($s1)
/* 00F0 */ lw     $gp, 0x20($sp)
/* 00F4 */ addiu  $at, $zero, 0x109
/* 00F8 */ sh     $v0, 0x0($s1)
/* 00FC */ beq    $v1, $at, .L120
/* 0100 */ sb     $zero, 0x36($s1)
/* 0104 */ addiu  $at, $zero, 0x10D
/* 0108 */ beq    $v1, $at, .L160
/* 010C */ addiu  $at, $zero, 0x111
/* 0110 */ beq    $v1, $at, .L1A0
/* 0114 */ nop
/* 0118 */ b      .L1A0
/* 011C */ nop
.L120:
/* 0120 */ lw     $t9, GOT_func_800155C4($gp)
/* 0124 */ or     $a0, $zero, $zero
/* 0128 */ addiu  $a1, $zero, 0x28
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ mtc1   $v0, $f4
/* 0138 */ lui    $at, 0x4334
/* 013C */ mtc1   $at, $f8
/* 0140 */ cvt.s.w $f6, $f4
/* 0144 */ lui    $at, 0x4000
/* 0148 */ mtc1   $at, $f16
/* 014C */ lw     $gp, 0x20($sp)
/* 0150 */ swc1   $f16, 0xB0($s0)
/* 0154 */ add.s  $f10, $f6, $f8
/* 0158 */ b      .L1DC
/* 015C */ swc1   $f10, 0xAC($s0)
.L160:
/* 0160 */ lw     $t9, GOT_func_800155C4($gp)
/* 0164 */ or     $a0, $zero, $zero
/* 0168 */ addiu  $a1, $zero, 0x32
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ mtc1   $v0, $f18
/* 0178 */ lui    $at, 0x4348
/* 017C */ mtc1   $at, $f6
/* 0180 */ cvt.s.w $f4, $f18
/* 0184 */ lui    $at, 0x4000
/* 0188 */ mtc1   $at, $f10
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ swc1   $f10, 0xB0($s0)
/* 0194 */ add.s  $f8, $f4, $f6
/* 0198 */ b      .L1DC
/* 019C */ swc1   $f8, 0xAC($s0)
.L1A0:
/* 01A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 01A4 */ or     $a0, $zero, $zero
/* 01A8 */ addiu  $a1, $zero, 0x28
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ mtc1   $v0, $f16
/* 01B8 */ lui    $at, 0x4344
/* 01BC */ mtc1   $at, $f4
/* 01C0 */ cvt.s.w $f18, $f16
/* 01C4 */ lui    $at, 0x4000
/* 01C8 */ mtc1   $at, $f8
/* 01CC */ lw     $gp, 0x20($sp)
/* 01D0 */ swc1   $f8, 0xB0($s0)
/* 01D4 */ add.s  $f6, $f18, $f4
/* 01D8 */ swc1   $f6, 0xAC($s0)
.L1DC:
/* 01DC */ lhu    $t4, 0xB0($s1)
/* 01E0 */ ori    $t5, $t4, 0x2000
/* 01E4 */ sh     $t5, 0xB0($s1)
/* 01E8 */ lw     $ra, 0x24($sp)
/* 01EC */ lw     $s0, 0x18($sp)
/* 01F0 */ lw     $s1, 0x1C($sp)
/* 01F4 */ jr     $ra
/* 01F8 */ addiu  $sp, $sp, 0x28

# export 1
glabel DIM2IceFloe_control
/* 01FC */ lui    $gp, 0x0
/* 0200 */ ori    $gp, $gp, 0x0
/* 0204 */ nop
/* 0208 */ addiu  $sp, $sp, -0x30
/* 020C */ sw     $s1, 0x24($sp)
/* 0210 */ or     $s1, $a0, $zero
/* 0214 */ sw     $ra, 0x2C($sp)
/* 0218 */ sw     $gp, 0x28($sp)
/* 021C */ sw     $s0, 0x20($sp)
/* 0220 */ lw     $s0, 0xB8($s1)
/* 0224 */ lw     $v0, 0x9C($s0)
/* 0228 */ beqz   $v0, .L258
/* 022C */ nop
/* 0230 */ lhu    $t6, 0xB0($v0)
/* 0234 */ andi   $t7, $t6, 0x40
/* 0238 */ beqz   $t7, .L258
/* 023C */ nop
/* 0240 */ lbu    $t8, 0xB6($s0)
/* 0244 */ addiu  $at, $zero, -0x2
/* 0248 */ sw     $zero, 0x9C($s0)
/* 024C */ and    $t9, $t8, $at
/* 0250 */ b      .L448
/* 0254 */ sb     $t9, 0xB6($s0)
.L258:
/* 0258 */ lw     $t1, GOT_D_8008C950($gp)
/* 025C */ lbu    $t0, 0x36($s1)
/* 0260 */ lbu    $t1, 0x0($t1)
/* 0264 */ sll    $t2, $t1, 2
/* 0268 */ addu   $v0, $t0, $t2
/* 026C */ slti   $at, $v0, 0x100
/* 0270 */ bnel   $at, $zero, .L280
/* 0274 */ sb     $v0, 0x36($s1)
/* 0278 */ addiu  $v0, $zero, 0xFF
/* 027C */ sb     $v0, 0x36($s1)
.L280:
/* 0280 */ lbu    $t3, 0xB6($s0)
/* 0284 */ andi   $t4, $t3, 0x1
/* 0288 */ bnez   $t4, .L30C
/* 028C */ nop
/* 0290 */ lw     $t9, GOT_func_800211B4($gp)
/* 0294 */ lw     $a0, 0xA0($s0)
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $gp, 0x28($sp)
/* 02A4 */ sw     $v0, 0x9C($s0)
/* 02A8 */ sw     $zero, 0x10($sp)
/* 02AC */ lw     $t5, 0x68($v0)
/* 02B0 */ or     $a0, $v0, $zero
/* 02B4 */ addiu  $a1, $s0, 0x84
/* 02B8 */ lw     $t6, 0x0($t5)
/* 02BC */ addiu  $a2, $s0, 0x88
/* 02C0 */ addiu  $a3, $s0, 0x8C
/* 02C4 */ lw     $t9, 0x20($t6)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x28($sp)
/* 02D4 */ sw     $v0, 0x90($s0)
/* 02D8 */ sw     $zero, 0x80($s0)
/* 02DC */ lw     $t7, GOT_func_80004C5C($gp)
/* 02E0 */ lw     $t8, GOT_func_80004CE8($gp)
/* 02E4 */ or     $a0, $s0, $zero
/* 02E8 */ sw     $t7, 0x94($s0)
/* 02EC */ sw     $t8, 0x98($s0)
/* 02F0 */ lw     $t9, GOT_func_80005094($gp)
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ lbu    $t1, 0xB6($s0)
/* 0300 */ lw     $gp, 0x28($sp)
/* 0304 */ ori    $t0, $t1, 0x1
/* 0308 */ sb     $t0, 0xB6($s0)
.L30C:
/* 030C */ lw     $t9, GOT_func_800053B0($gp)
/* 0310 */ or     $a0, $s0, $zero
/* 0314 */ lw     $a1, 0xA4($s0)
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lwc1   $f4, 0x68($s0)
/* 0324 */ lw     $gp, 0x28($sp)
/* 0328 */ lui    $at, 0x40A0
/* 032C */ swc1   $f4, 0xC($s1)
/* 0330 */ lwc1   $f6, 0x6C($s0)
/* 0334 */ mtc1   $at, $f8
/* 0338 */ nop
/* 033C */ add.s  $f10, $f6, $f8
/* 0340 */ swc1   $f10, 0x10($s1)
/* 0344 */ lwc1   $f16, 0x70($s0)
/* 0348 */ beqz   $v0, .L364
/* 034C */ swc1   $f16, 0x14($s1)
/* 0350 */ lw     $t9, GOT_func_80022338($gp)
/* 0354 */ or     $a0, $s1, $zero
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x28($sp)
.L364:
/* 0364 */ lw     $at, GOT_D_8008C958($gp)
/* 0368 */ lhu    $t2, 0xB4($s0)
/* 036C */ lwc1   $f4, 0xAC($s0)
/* 0370 */ lwc1   $f18, 0x0($at)
/* 0374 */ mtc1   $t2, $f8
/* 0378 */ lui    $at, 0x4F80
/* 037C */ mul.s  $f6, $f18, $f4
/* 0380 */ bgez   $t2, .L394
/* 0384 */ cvt.s.w $f10, $f8
/* 0388 */ mtc1   $at, $f16
/* 038C */ nop
/* 0390 */ add.s  $f10, $f10, $f16
.L394:
/* 0394 */ add.s  $f18, $f10, $f6
/* 0398 */ addiu  $t4, $zero, 0x1
/* 039C */ lui    $at, 0x4F00
/* 03A0 */ cfc1   $t3, $31
/* 03A4 */ ctc1   $t4, $31
/* 03A8 */ nop
/* 03AC */ cvt.w.s $f4, $f18
/* 03B0 */ cfc1   $t4, $31
/* 03B4 */ nop
/* 03B8 */ andi   $t4, $t4, 0x78
/* 03BC */ beql   $t4, $zero, .L40C
/* 03C0 */ mfc1   $t4, $f4
/* 03C4 */ mtc1   $at, $f4
/* 03C8 */ addiu  $t4, $zero, 0x1
/* 03CC */ sub.s  $f4, $f18, $f4
/* 03D0 */ ctc1   $t4, $31
/* 03D4 */ nop
/* 03D8 */ cvt.w.s $f4, $f4
/* 03DC */ cfc1   $t4, $31
/* 03E0 */ nop
/* 03E4 */ andi   $t4, $t4, 0x78
/* 03E8 */ bnez   $t4, .L400
/* 03EC */ nop
/* 03F0 */ mfc1   $t4, $f4
/* 03F4 */ lui    $at, 0x8000
/* 03F8 */ b      .L418
/* 03FC */ or     $t4, $t4, $at
.L400:
/* 0400 */ b      .L418
/* 0404 */ addiu  $t4, $zero, -0x1
/* 0408 */ mfc1   $t4, $f4
.L40C:
/* 040C */ nop
/* 0410 */ bltz   $t4, .L400
/* 0414 */ nop
.L418:
/* 0418 */ sh     $t4, 0xB4($s0)
/* 041C */ lw     $t9, GOT_func_80016110($gp)
/* 0420 */ ctc1   $t3, $31
/* 0424 */ lh     $a0, 0xB4($s0)
/* 0428 */ jalr   $t9
/* 042C */ nop
/* 0430 */ lwc1   $f16, 0xB0($s0)
/* 0434 */ lwc1   $f8, 0x10($s1)
/* 0438 */ lw     $gp, 0x28($sp)
/* 043C */ mul.s  $f10, $f0, $f16
/* 0440 */ add.s  $f6, $f8, $f10
/* 0444 */ swc1   $f6, 0x10($s1)
.L448:
/* 0448 */ lw     $ra, 0x2C($sp)
/* 044C */ lw     $s0, 0x20($sp)
/* 0450 */ lw     $s1, 0x24($sp)
/* 0454 */ jr     $ra
/* 0458 */ addiu  $sp, $sp, 0x30

# export 2
glabel DIM2IceFloe_update
/* 045C */ sw     $a0, 0x0($sp)
/* 0460 */ jr     $ra
/* 0464 */ nop

# export 3
glabel DIM2IceFloe_print
/* 0468 */ lui    $gp, 0x0
/* 046C */ ori    $gp, $gp, 0x0
/* 0470 */ nop
/* 0474 */ addiu  $sp, $sp, -0x28
/* 0478 */ sw     $ra, 0x24($sp)
/* 047C */ sw     $gp, 0x20($sp)
/* 0480 */ lb     $t6, 0x3F($sp)
/* 0484 */ lw     $t7, 0x38($sp)
/* 0488 */ lui    $at, 0x3F80
/* 048C */ beql   $t6, $zero, .L4B0
/* 0490 */ lw     $ra, 0x24($sp)
/* 0494 */ lw     $t9, GOT_func_80035000($gp)
/* 0498 */ mtc1   $at, $f18
/* 049C */ sw     $t7, 0x10($sp)
/* 04A0 */ jalr   $t9
/* 04A4 */ swc1   $f18, 0x14($sp)
/* 04A8 */ lw     $gp, 0x20($sp)
/* 04AC */ lw     $ra, 0x24($sp)
.L4B0:
/* 04B0 */ addiu  $sp, $sp, 0x28
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# export 4
glabel DIM2IceFloe_free
/* 04BC */ sw     $a0, 0x0($sp)
/* 04C0 */ sw     $a1, 0x4($sp)
/* 04C4 */ jr     $ra
/* 04C8 */ nop

# export 5
glabel DIM2IceFloe_getModelFlags
/* 04CC */ sw     $a0, 0x0($sp)
/* 04D0 */ or     $v0, $zero, $zero
/* 04D4 */ jr     $ra
/* 04D8 */ nop

# export 6
glabel DIM2IceFloe_getStateSize
/* 04DC */ sw     $a0, 0x0($sp)
/* 04E0 */ sw     $a1, 0x4($sp)
/* 04E4 */ addiu  $v0, $zero, 0xB8
/* 04E8 */ jr     $ra
/* 04EC */ nop
