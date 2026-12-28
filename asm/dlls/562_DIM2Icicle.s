# DLL 562 (id 0x8161): DIM2Icicle (objects: DIM2Icicle)
# text 0x5D0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIM2Icicle_ctor
dll_dtor   DIM2Icicle_dtor
dll_export DIM2Icicle_setup  # 0
dll_export DIM2Icicle_control  # 1
dll_export DIM2Icicle_update  # 2
dll_export DIM2Icicle_print  # 3
dll_export DIM2Icicle_free  # 4
dll_export DIM2Icicle_getModelFlags  # 5
dll_export DIM2Icicle_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80025F40, 0x14
got_import func_800155C4, 0x18
got_import D_8008C9A4, 0x1C
got_import func_80057F1C, 0x20
got_import D_8008C950, 0x24
got_import D_8008C958, 0x28
got_import func_80014670, 0x2C
got_import D_8008C9DC, 0x30
got_import func_80035000, 0x34
dll_gp_relocs
    .word DIM2Icicle_setup
    .word DIM2Icicle_control
    .word DIM2Icicle_print
dll_data_relocs
dll_got_end

dll_text

glabel DIM2Icicle_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM2Icicle_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM2Icicle_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ lw     $t6, 0x2C($sp)
/* 0044 */ lw     $t9, GOT_func_800147EC($gp)
/* 0048 */ lw     $v1, 0xB8($a2)
/* 004C */ lh     $a0, 0x1E($t6)
/* 0050 */ sw     $a2, 0x28($sp)
/* 0054 */ jalr   $t9
/* 0058 */ sw     $v1, 0x24($sp)
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ lw     $v1, 0x24($sp)
/* 0064 */ beqz   $v0, .L7C
/* 0068 */ lw     $a2, 0x28($sp)
/* 006C */ addiu  $t7, $zero, 0x2
/* 0070 */ sb     $t7, 0xA($v1)
/* 0074 */ b      .L88
/* 0078 */ sb     $zero, 0x36($a2)
.L7C:
/* 007C */ sb     $zero, 0xA($v1)
/* 0080 */ addiu  $t8, $zero, 0xFF
/* 0084 */ sb     $t8, 0x36($a2)
.L88:
/* 0088 */ lw     $t9, 0x2C($sp)
/* 008C */ lhu    $t2, 0xB0($a2)
/* 0090 */ mtc1   $zero, $f4
/* 0094 */ lb     $t0, 0x18($t9)
/* 0098 */ ori    $t3, $t2, 0x2000
/* 009C */ sh     $t3, 0xB0($a2)
/* 00A0 */ sll    $t1, $t0, 8
/* 00A4 */ sh     $t1, 0x0($a2)
/* 00A8 */ swc1   $f4, 0x28($a2)
/* 00AC */ lw     $ra, 0x1C($sp)
/* 00B0 */ addiu  $sp, $sp, 0x28
/* 00B4 */ jr     $ra
/* 00B8 */ nop

# export 1
glabel DIM2Icicle_control
/* 00BC */ lui    $gp, 0x0
/* 00C0 */ ori    $gp, $gp, 0x0
/* 00C4 */ nop
/* 00C8 */ addiu  $sp, $sp, -0x58
/* 00CC */ sw     $s0, 0x24($sp)
/* 00D0 */ or     $s0, $a0, $zero
/* 00D4 */ sw     $ra, 0x2C($sp)
/* 00D8 */ sw     $gp, 0x28($sp)
/* 00DC */ lw     $t6, 0x4C($s0)
/* 00E0 */ addiu  $at, $zero, 0x1
/* 00E4 */ or     $a0, $s0, $zero
/* 00E8 */ sw     $t6, 0x48($sp)
/* 00EC */ lw     $t0, 0xB8($s0)
/* 00F0 */ or     $a1, $zero, $zero
/* 00F4 */ lbu    $v0, 0xA($t0)
/* 00F8 */ beqz   $v0, .L118
/* 00FC */ nop
/* 0100 */ beq    $v0, $at, .L20C
/* 0104 */ addiu  $at, $zero, 0x3
/* 0108 */ beql   $v0, $at, .L1B4
/* 010C */ lh     $t3, 0x8($t0)
/* 0110 */ b      .L474
/* 0114 */ lh     $v0, 0xC($t0)
.L118:
/* 0118 */ lw     $t9, GOT_func_80025F40($gp)
/* 011C */ or     $a2, $zero, $zero
/* 0120 */ or     $a3, $zero, $zero
/* 0124 */ jalr   $t9
/* 0128 */ sw     $t0, 0x4C($sp)
/* 012C */ addiu  $at, $zero, 0xF
/* 0130 */ lw     $gp, 0x28($sp)
/* 0134 */ bne    $v0, $at, .L524
/* 0138 */ lw     $t0, 0x4C($sp)
/* 013C */ lw     $t9, GOT_func_800155C4($gp)
/* 0140 */ addiu  $a0, $zero, 0x320
/* 0144 */ addiu  $a1, $zero, 0x4B0
/* 0148 */ jalr   $t9
/* 014C */ sw     $t0, 0x4C($sp)
/* 0150 */ lw     $t0, 0x4C($sp)
/* 0154 */ lw     $gp, 0x28($sp)
/* 0158 */ addiu  $t7, $zero, 0x3
/* 015C */ sh     $v0, 0x8($t0)
/* 0160 */ sb     $t7, 0xA($t0)
/* 0164 */ lw     $v1, 0x54($s0)
/* 0168 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 016C */ or     $a0, $s0, $zero
/* 0170 */ lh     $t8, 0x58($v1)
/* 0174 */ addiu  $a1, $zero, 0x3D6
/* 0178 */ addiu  $a2, $zero, 0x7F
/* 017C */ andi   $t9, $t8, 0xFFFE
/* 0180 */ sh     $t9, 0x58($v1)
/* 0184 */ lw     $t1, 0x0($t1)
/* 0188 */ sw     $zero, 0x18($sp)
/* 018C */ sw     $zero, 0x14($sp)
/* 0190 */ sw     $zero, 0x10($sp)
/* 0194 */ lw     $t2, 0x0($t1)
/* 0198 */ or     $a3, $zero, $zero
/* 019C */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ b      .L524
/* 01AC */ lw     $gp, 0x28($sp)
/* 01B0 */ lh     $t3, 0x8($t0)
.L1B4:
/* 01B4 */ lw     $at, GOT_ro($gp)
/* 01B8 */ addiu  $t8, $zero, 0x1
/* 01BC */ sh     $t3, 0x2($s0)
/* 01C0 */ lh     $t4, 0x8($t0)
/* 01C4 */ lwc1   $f8, %lo(ro_0)($at)
/* 01C8 */ addiu  $t1, $zero, 0x3C
/* 01CC */ mtc1   $t4, $f4
/* 01D0 */ nop
/* 01D4 */ cvt.s.w $f6, $f4
/* 01D8 */ mul.s  $f10, $f6, $f8
/* 01DC */ trunc.w.s $f16, $f10
/* 01E0 */ mfc1   $t6, $f16
/* 01E4 */ nop
/* 01E8 */ sh     $t6, 0x8($t0)
/* 01EC */ lh     $t7, 0x2($s0)
/* 01F0 */ slti   $at, $t7, 0xA
/* 01F4 */ beql   $at, $zero, .L528
/* 01F8 */ lw     $ra, 0x2C($sp)
/* 01FC */ sh     $zero, 0x2($s0)
/* 0200 */ sb     $t8, 0xA($t0)
/* 0204 */ b      .L524
/* 0208 */ sh     $t1, 0xC($t0)
.L20C:
/* 020C */ lbu    $t2, 0xB($t0)
/* 0210 */ or     $a0, $s0, $zero
/* 0214 */ bnel   $t2, $zero, .L2C0
/* 0218 */ lh     $v0, 0xC($t0)
/* 021C */ lw     $a1, 0xC($s0)
/* 0220 */ lw     $a2, 0x10($s0)
/* 0224 */ lw     $a3, 0x14($s0)
/* 0228 */ addiu  $t9, $sp, 0x3C
/* 022C */ sw     $t9, 0x10($sp)
/* 0230 */ lw     $t9, GOT_func_80057F1C($gp)
/* 0234 */ sw     $t0, 0x4C($sp)
/* 0238 */ sw     $zero, 0x18($sp)
/* 023C */ jalr   $t9
/* 0240 */ sw     $zero, 0x14($sp)
/* 0244 */ lw     $gp, 0x28($sp)
/* 0248 */ lw     $t0, 0x4C($sp)
/* 024C */ or     $a1, $v0, $zero
/* 0250 */ lw     $at, GOT_ro($gp)
/* 0254 */ or     $v1, $zero, $zero
/* 0258 */ addiu  $a2, $zero, 0xE
/* 025C */ lwc1   $f0, %lo(ro_4)($at)
/* 0260 */ addiu  $t7, $zero, 0x1
/* 0264 */ blez   $v0, .L2A4
/* 0268 */ swc1   $f0, 0x0($t0)
/* 026C */ lw     $t3, 0x3C($sp)
.L270:
/* 0270 */ sll    $t4, $v1, 2
/* 0274 */ addu   $t5, $t3, $t4
/* 0278 */ lw     $a0, 0x0($t5)
/* 027C */ lb     $t6, 0x14($a0)
/* 0280 */ bnel   $a2, $t6, .L298
/* 0284 */ addiu  $v1, $v1, 0x1
/* 0288 */ lwc1   $f18, 0x0($a0)
/* 028C */ or     $v1, $v0, $zero
/* 0290 */ swc1   $f18, 0x0($t0)
/* 0294 */ addiu  $v1, $v1, 0x1
.L298:
/* 0298 */ slt    $at, $v1, $a1
/* 029C */ bnel   $at, $zero, .L270
/* 02A0 */ lw     $t3, 0x3C($sp)
.L2A4:
/* 02A4 */ lwc1   $f4, 0x0($t0)
/* 02A8 */ c.eq.s $f0, $f4
/* 02AC */ nop
/* 02B0 */ bc1tl  .L2C0
/* 02B4 */ lh     $v0, 0xC($t0)
/* 02B8 */ sb     $t7, 0xB($t0)
/* 02BC */ lh     $v0, 0xC($t0)
.L2C0:
/* 02C0 */ blezl  $v0, .L328
/* 02C4 */ lui    $at, 0xC120
/* 02C8 */ lw     $t8, GOT_D_8008C950($gp)
/* 02CC */ lbu    $t8, 0x0($t8)
/* 02D0 */ subu   $t1, $v0, $t8
/* 02D4 */ sh     $t1, 0xC($t0)
/* 02D8 */ lh     $t2, 0xC($t0)
/* 02DC */ bgtzl  $t2, .L328
/* 02E0 */ lui    $at, 0xC120
/* 02E4 */ lw     $t9, GOT_D_8008C9A4($gp)
/* 02E8 */ sw     $zero, 0x10($sp)
/* 02EC */ sw     $zero, 0x14($sp)
/* 02F0 */ lw     $t9, 0x0($t9)
/* 02F4 */ sw     $zero, 0x18($sp)
/* 02F8 */ sw     $t0, 0x4C($sp)
/* 02FC */ lw     $t3, 0x0($t9)
/* 0300 */ or     $a0, $s0, $zero
/* 0304 */ addiu  $a1, $zero, 0x3D7
/* 0308 */ lw     $t9, 0xC($t3)  # D_8008C9A4[2]
/* 030C */ addiu  $a2, $zero, 0x7F
/* 0310 */ or     $a3, $zero, $zero
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $gp, 0x28($sp)
/* 0320 */ lw     $t0, 0x4C($sp)
/* 0324 */ lui    $at, 0xC120
.L328:
/* 0328 */ mtc1   $at, $f2
/* 032C */ lw     $v1, GOT_D_8008C958($gp)
/* 0330 */ lw     $at, GOT_ro($gp)
/* 0334 */ lwc1   $f16, 0x28($s0)
/* 0338 */ lwc1   $f8, 0x0($v1)
/* 033C */ lwc1   $f6, %lo(ro_8)($at)
/* 0340 */ mul.s  $f10, $f6, $f8
/* 0344 */ sub.s  $f18, $f16, $f10
/* 0348 */ swc1   $f18, 0x28($s0)
/* 034C */ lwc1   $f0, 0x28($s0)
/* 0350 */ c.lt.s $f0, $f2
/* 0354 */ nop
/* 0358 */ bc1fl  .L36C
/* 035C */ lwc1   $f6, 0x0($v1)
/* 0360 */ swc1   $f2, 0x28($s0)
/* 0364 */ lwc1   $f0, 0x28($s0)
/* 0368 */ lwc1   $f6, 0x0($v1)
.L36C:
/* 036C */ lwc1   $f4, 0x10($s0)
/* 0370 */ mul.s  $f8, $f0, $f6
/* 0374 */ add.s  $f16, $f4, $f8
/* 0378 */ swc1   $f16, 0x10($s0)
/* 037C */ lwc1   $f18, 0x0($t0)
/* 0380 */ lwc1   $f10, 0x10($s0)
/* 0384 */ lw     $t4, 0x48($sp)
/* 0388 */ c.lt.s $f10, $f18
/* 038C */ nop
/* 0390 */ bc1fl  .L528
/* 0394 */ lw     $ra, 0x2C($sp)
/* 0398 */ lw     $t9, GOT_func_80014670($gp)
/* 039C */ lh     $a0, 0x1E($t4)
/* 03A0 */ sw     $t0, 0x4C($sp)
/* 03A4 */ jalr   $t9
/* 03A8 */ addiu  $a1, $zero, 0x1
/* 03AC */ lw     $gp, 0x28($sp)
/* 03B0 */ lw     $t0, 0x4C($sp)
/* 03B4 */ addiu  $t5, $zero, 0x2
/* 03B8 */ lw     $t6, GOT_D_8008C9DC($gp)
/* 03BC */ sb     $t5, 0xA($t0)
/* 03C0 */ lw     $a2, 0x14($s0)
/* 03C4 */ lw     $t6, 0x0($t6)
/* 03C8 */ lwc1   $f12, 0xC($s0)
/* 03CC */ lui    $a3, 0x4120
/* 03D0 */ lw     $t7, 0x0($t6)
/* 03D4 */ lwc1   $f14, 0x0($t0)
/* 03D8 */ lw     $t9, 0x10($t7)  # D_8008C9DC[3]
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ lw     $gp, 0x28($sp)
/* 03E8 */ lw     $t0, 0x4C($sp)
/* 03EC */ mtc1   $zero, $f6
/* 03F0 */ lw     $t1, GOT_D_8008C9DC($gp)
/* 03F4 */ lwc1   $f12, 0xC($s0)
/* 03F8 */ lw     $a2, 0x14($s0)
/* 03FC */ lw     $t1, 0x0($t1)
/* 0400 */ lwc1   $f14, 0x0($t0)
/* 0404 */ addiu  $t8, $zero, 0x2
/* 0408 */ sw     $t8, 0x14($sp)
/* 040C */ swc1   $f6, 0x10($sp)
/* 0410 */ lw     $t2, 0x0($t1)
/* 0414 */ or     $a3, $zero, $zero
/* 0418 */ lw     $t9, 0x14($t2)  # D_8008C9DC[4]
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ sw     $zero, 0x10($sp)
/* 042C */ sw     $zero, 0x14($sp)
/* 0430 */ lw     $t3, GOT_D_8008C9A4($gp)
/* 0434 */ sw     $zero, 0x18($sp)
/* 0438 */ or     $a0, $s0, $zero
/* 043C */ lw     $t3, 0x0($t3)
/* 0440 */ addiu  $a1, $zero, 0x3D8
/* 0444 */ addiu  $a2, $zero, 0x7F
/* 0448 */ lw     $t4, 0x0($t3)
/* 044C */ or     $a3, $zero, $zero
/* 0450 */ lw     $t9, 0xC($t4)  # D_8008C9A4[2]
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $t0, 0x4C($sp)
/* 0460 */ lw     $gp, 0x28($sp)
/* 0464 */ addiu  $t5, $zero, 0x96
/* 0468 */ b      .L524
/* 046C */ sh     $t5, 0xC($t0)
/* 0470 */ lh     $v0, 0xC($t0)
.L474:
/* 0474 */ blez   $v0, .L4D0
/* 0478 */ nop
/* 047C */ lw     $t6, GOT_D_8008C950($gp)
/* 0480 */ lbu    $t6, 0x0($t6)
/* 0484 */ subu   $t7, $v0, $t6
/* 0488 */ sh     $t7, 0xC($t0)
/* 048C */ lh     $t8, 0xC($t0)
/* 0490 */ bgtz   $t8, .L4D0
/* 0494 */ nop
/* 0498 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 049C */ sw     $zero, 0x10($sp)
/* 04A0 */ sw     $zero, 0x14($sp)
/* 04A4 */ lw     $t1, 0x0($t1)
/* 04A8 */ sw     $zero, 0x18($sp)
/* 04AC */ or     $a0, $s0, $zero
/* 04B0 */ lw     $t2, 0x0($t1)
/* 04B4 */ addiu  $a1, $zero, 0x3E3
/* 04B8 */ addiu  $a2, $zero, 0x7F
/* 04BC */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 04C0 */ or     $a3, $zero, $zero
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ lw     $gp, 0x28($sp)
.L4D0:
/* 04D0 */ lw     $t4, GOT_D_8008C950($gp)
/* 04D4 */ lbu    $t3, 0x36($s0)
/* 04D8 */ lw     $t6, 0x48($sp)
/* 04DC */ lbu    $t4, 0x0($t4)
/* 04E0 */ sll    $t5, $t4, 3
/* 04E4 */ subu   $v0, $t3, $t5
/* 04E8 */ bgez   $v0, .L504
/* 04EC */ nop
/* 04F0 */ lwc1   $f4, 0xC($t6)
/* 04F4 */ mtc1   $zero, $f8
/* 04F8 */ or     $v0, $zero, $zero
/* 04FC */ swc1   $f4, 0x10($s0)
/* 0500 */ swc1   $f8, 0x28($s0)
.L504:
/* 0504 */ lw     $v1, GOT_D_8008C958($gp)
/* 0508 */ sb     $v0, 0x36($s0)
/* 050C */ lwc1   $f16, 0x28($s0)
/* 0510 */ lwc1   $f10, 0x0($v1)
/* 0514 */ lwc1   $f6, 0x10($s0)
/* 0518 */ mul.s  $f18, $f16, $f10
/* 051C */ add.s  $f4, $f6, $f18
/* 0520 */ swc1   $f4, 0x10($s0)
.L524:
/* 0524 */ lw     $ra, 0x2C($sp)
.L528:
/* 0528 */ lw     $s0, 0x24($sp)
/* 052C */ addiu  $sp, $sp, 0x58
/* 0530 */ jr     $ra
/* 0534 */ nop

# export 2
glabel DIM2Icicle_update
/* 0538 */ sw     $a0, 0x0($sp)
/* 053C */ jr     $ra
/* 0540 */ nop

# export 3
glabel DIM2Icicle_print
/* 0544 */ lui    $gp, 0x0
/* 0548 */ ori    $gp, $gp, 0x0
/* 054C */ nop
/* 0550 */ addiu  $sp, $sp, -0x28
/* 0554 */ sw     $ra, 0x24($sp)
/* 0558 */ sw     $gp, 0x20($sp)
/* 055C */ lb     $t6, 0x3F($sp)
/* 0560 */ lw     $t7, 0x38($sp)
/* 0564 */ lui    $at, 0x3F80
/* 0568 */ beql   $t6, $zero, .L58C
/* 056C */ lw     $ra, 0x24($sp)
/* 0570 */ lw     $t9, GOT_func_80035000($gp)
/* 0574 */ mtc1   $at, $f18
/* 0578 */ sw     $t7, 0x10($sp)
/* 057C */ jalr   $t9
/* 0580 */ swc1   $f18, 0x14($sp)
/* 0584 */ lw     $gp, 0x20($sp)
/* 0588 */ lw     $ra, 0x24($sp)
.L58C:
/* 058C */ addiu  $sp, $sp, 0x28
/* 0590 */ jr     $ra
/* 0594 */ nop

# export 4
glabel DIM2Icicle_free
/* 0598 */ sw     $a0, 0x0($sp)
/* 059C */ sw     $a1, 0x4($sp)
/* 05A0 */ jr     $ra
/* 05A4 */ nop

# export 5
glabel DIM2Icicle_getModelFlags
/* 05A8 */ sw     $a0, 0x0($sp)
/* 05AC */ or     $v0, $zero, $zero
/* 05B0 */ jr     $ra
/* 05B4 */ nop

# export 6
glabel DIM2Icicle_getStateSize
/* 05B8 */ sw     $a0, 0x0($sp)
/* 05BC */ sw     $a1, 0x4($sp)
/* 05C0 */ addiu  $v0, $zero, 0x10
/* 05C4 */ jr     $ra
/* 05C8 */ nop
/* 05CC */ nop

dll_rodata
ro_0:
    .word 0x3EAA7EFA  # 0.333f
ro_4:
    .word 0xC7C35000  # -100000f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
