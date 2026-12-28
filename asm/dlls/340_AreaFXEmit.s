# DLL 340 (id 0x8083): AreaFXEmit (objects: AreaFXEmit, TAreaFXEmit)
# text 0xF20, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   AreaFXEmit_ctor
dll_dtor   AreaFXEmit_dtor
dll_export AreaFXEmit_setup  # 0
dll_export AreaFXEmit_control  # 1
dll_export AreaFXEmit_update  # 2
dll_export AreaFXEmit_print  # 3
dll_export AreaFXEmit_free  # 4
dll_export AreaFXEmit_getModelFlags  # 5
dll_export AreaFXEmit_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetPlayer, 0x14
got_import sqrtf, 0x18
got_import D_8008C950, 0x1C
got_import gDLL_expgfx, 0x20
got_import gDLL_partfx, 0x24
got_import mathRnd, 0x28
got_import vec3fRotate, 0x2C
got_import dllLoad, 0x30
got_import dllFree, 0x34
dll_gp_relocs
    .word AreaFXEmit_setup
    .word AreaFXEmit_control
    .word AreaFXEmit_free
    .word AreaFXEmit_seqCallback
    .word AreaFXEmit_emit
    .word AreaFXEmit_emitCount
dll_data_relocs
dll_got_end

dll_text

glabel AreaFXEmit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel AreaFXEmit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel AreaFXEmit_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ lw     $t6, GOT_text($gp)
/* 0038 */ lw     $v1, 0xB8($a0)
/* 003C */ lw     $at, GOT_ro($gp)
/* 0040 */ addiu  $t6, $t6, %lo(AreaFXEmit_seqCallback)
/* 0044 */ sw     $t6, 0xBC($a0)
/* 0048 */ lb     $t7, 0x18($a1)
/* 004C */ sll    $t8, $t7, 2
/* 0050 */ mtc1   $t8, $f4
/* 0054 */ nop
/* 0058 */ cvt.s.w $f6, $f4
/* 005C */ swc1   $f6, 0x0($v1)
/* 0060 */ lb     $t9, 0x1F($a1)
/* 0064 */ sb     $t9, 0x8($v1)
/* 0068 */ lhu    $t0, 0x20($a1)
/* 006C */ sh     $t0, 0xA($v1)
/* 0070 */ lh     $t1, 0x22($a1)
/* 0074 */ sh     $t1, 0xC($v1)
/* 0078 */ lh     $t2, 0x24($a1)
/* 007C */ sh     $t2, 0xE($v1)
/* 0080 */ lh     $t3, 0x26($a1)
/* 0084 */ sh     $zero, 0x12($v1)
/* 0088 */ sh     $t3, 0x10($v1)
/* 008C */ lbu    $t4, 0x1C($a1)
/* 0090 */ sll    $t5, $t4, 2
/* 0094 */ sh     $t5, 0x14($v1)
/* 0098 */ lbu    $t6, 0x1D($a1)
/* 009C */ sll    $t7, $t6, 2
/* 00A0 */ sh     $t7, 0x16($v1)
/* 00A4 */ lbu    $t8, 0x1E($a1)
/* 00A8 */ sll    $t9, $t8, 2
/* 00AC */ sh     $t9, 0x18($v1)
/* 00B0 */ lb     $v0, 0x19($a1)
/* 00B4 */ sll    $t2, $v0, 8
/* 00B8 */ sh     $t2, 0x1E($v1)
/* 00BC */ sh     $t2, 0x4($a0)
/* 00C0 */ lb     $v0, 0x1A($a1)
/* 00C4 */ sll    $t5, $v0, 8
/* 00C8 */ sh     $t5, 0x1C($v1)
/* 00CC */ sh     $t5, 0x2($a0)
/* 00D0 */ lb     $v0, 0x1B($a1)
/* 00D4 */ sll    $t8, $v0, 8
/* 00D8 */ sh     $t8, 0x1A($v1)
/* 00DC */ sh     $t8, 0x0($a0)
/* 00E0 */ lwc1   $f8, %lo(ro_0)($at)
/* 00E4 */ swc1   $f8, 0x8($a0)
/* 00E8 */ lh     $a2, 0xC($v1)
/* 00EC */ bgtzl  $a2, .L100
/* 00F0 */ sw     $zero, 0xDC($a0)
/* 00F4 */ b      .L100
/* 00F8 */ sw     $a2, 0xDC($a0)
/* 00FC */ sw     $zero, 0xDC($a0)
.L100:
/* 0100 */ lh     $a0, 0x10($v1)
/* 0104 */ addiu  $at, $zero, -0x1
/* 0108 */ beql   $a0, $at, .L138
/* 010C */ lw     $ra, 0x1C($sp)
/* 0110 */ lw     $t9, GOT_bitTableGet($gp)
/* 0114 */ sw     $v1, 0x24($sp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x18($sp)
/* 0124 */ beqz   $v0, .L134
/* 0128 */ lw     $v1, 0x24($sp)
/* 012C */ addiu  $t9, $zero, 0x1
/* 0130 */ sh     $t9, 0x12($v1)
.L134:
/* 0134 */ lw     $ra, 0x1C($sp)
.L138:
/* 0138 */ addiu  $sp, $sp, 0x28
/* 013C */ jr     $ra
/* 0140 */ nop

# export 1
glabel AreaFXEmit_control
/* 0144 */ lui    $gp, 0x0
/* 0148 */ ori    $gp, $gp, 0x0
/* 014C */ nop
/* 0150 */ addiu  $sp, $sp, -0x38
/* 0154 */ sw     $s0, 0x14($sp)
/* 0158 */ or     $s0, $a0, $zero
/* 015C */ sw     $ra, 0x1C($sp)
/* 0160 */ sw     $gp, 0x18($sp)
/* 0164 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0168 */ lw     $v1, 0xB8($s0)
/* 016C */ jalr   $t9
/* 0170 */ sw     $v1, 0x34($sp)
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ lw     $v1, 0x34($sp)
/* 017C */ beqz   $v0, .L370
/* 0180 */ or     $a1, $v0, $zero
/* 0184 */ lh     $a0, 0xE($v1)
/* 0188 */ addiu  $at, $zero, -0x1
/* 018C */ beql   $a0, $at, .L1BC
/* 0190 */ lh     $t6, 0x12($v1)
/* 0194 */ lw     $t9, GOT_bitTableGet($gp)
/* 0198 */ sw     $v1, 0x34($sp)
/* 019C */ sw     $v0, 0x20($sp)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x18($sp)
/* 01AC */ lw     $v1, 0x34($sp)
/* 01B0 */ beqz   $v0, .L370
/* 01B4 */ lw     $a1, 0x20($sp)
/* 01B8 */ lh     $t6, 0x12($v1)
.L1BC:
/* 01BC */ bnel   $t6, $zero, .L374
/* 01C0 */ lw     $ra, 0x1C($sp)
/* 01C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01C8 */ lh     $a0, 0x10($v1)
/* 01CC */ sw     $a1, 0x20($sp)
/* 01D0 */ jalr   $t9
/* 01D4 */ sw     $v1, 0x34($sp)
/* 01D8 */ lw     $gp, 0x18($sp)
/* 01DC */ lw     $v1, 0x34($sp)
/* 01E0 */ beqz   $v0, .L1F0
/* 01E4 */ lw     $a1, 0x20($sp)
/* 01E8 */ addiu  $t7, $zero, 0x1
/* 01EC */ sh     $t7, 0x12($v1)
.L1F0:
/* 01F0 */ lh     $v0, 0xC($v1)
/* 01F4 */ bgezl  $v0, .L214
/* 01F8 */ lwc1   $f4, 0x18($s0)
/* 01FC */ bgez   $v0, .L34C
/* 0200 */ nop
/* 0204 */ lw     $t8, 0xDC($s0)
/* 0208 */ bgtz   $t8, .L34C
/* 020C */ nop
/* 0210 */ lwc1   $f4, 0x18($s0)
.L214:
/* 0214 */ lwc1   $f6, 0x18($a1)
/* 0218 */ addiu  $t0, $zero, 0x1
/* 021C */ sub.s  $f8, $f4, $f6
/* 0220 */ swc1   $f8, 0x28($sp)
/* 0224 */ lwc1   $f16, 0x1C($a1)
/* 0228 */ lwc1   $f10, 0x1C($s0)
/* 022C */ sub.s  $f18, $f10, $f16
/* 0230 */ swc1   $f18, 0x2C($sp)
/* 0234 */ lwc1   $f6, 0x20($a1)
/* 0238 */ lwc1   $f4, 0x20($s0)
/* 023C */ sub.s  $f8, $f4, $f6
/* 0240 */ swc1   $f8, 0x30($sp)
/* 0244 */ lh     $t9, 0xC($v1)
/* 0248 */ bnel   $t9, $zero, .L258
/* 024C */ lwc1   $f0, 0x28($sp)
/* 0250 */ sh     $t0, 0x12($v1)
/* 0254 */ lwc1   $f0, 0x28($sp)
.L258:
/* 0258 */ lwc1   $f2, 0x2C($sp)
/* 025C */ lwc1   $f14, 0x30($sp)
/* 0260 */ mul.s  $f10, $f0, $f0
/* 0264 */ lw     $t9, GOT_sqrtf($gp)
/* 0268 */ sw     $v1, 0x34($sp)
/* 026C */ mul.s  $f16, $f2, $f2
/* 0270 */ add.s  $f18, $f10, $f16
/* 0274 */ mul.s  $f4, $f14, $f14
/* 0278 */ jalr   $t9
/* 027C */ add.s  $f12, $f4, $f18
/* 0280 */ lw     $v1, 0x34($sp)
/* 0284 */ swc1   $f0, 0x24($sp)
/* 0288 */ lw     $gp, 0x18($sp)
/* 028C */ lwc1   $f2, 0x0($v1)
/* 0290 */ c.le.s $f0, $f2
/* 0294 */ nop
/* 0298 */ bc1tl  .L2BC
/* 029C */ lbu    $t1, 0x8($v1)
/* 02A0 */ mtc1   $zero, $f6
/* 02A4 */ nop
/* 02A8 */ c.eq.s $f6, $f2
/* 02AC */ nop
/* 02B0 */ bc1fl  .L338
/* 02B4 */ lh     $t2, 0xC($v1)
/* 02B8 */ lbu    $t1, 0x8($v1)
.L2BC:
/* 02BC */ slti   $at, $t1, 0x4
/* 02C0 */ bnez   $at, .L314
/* 02C4 */ nop
/* 02C8 */ lwc1   $f8, 0x4($v1)
/* 02CC */ c.lt.s $f2, $f8
/* 02D0 */ nop
/* 02D4 */ bc1f   .L314
/* 02D8 */ nop
/* 02DC */ mtc1   $zero, $f10
/* 02E0 */ nop
/* 02E4 */ c.eq.s $f10, $f2
/* 02E8 */ nop
/* 02EC */ bc1t   .L314
/* 02F0 */ nop
/* 02F4 */ lw     $t9, GOT_text($gp)
/* 02F8 */ or     $a0, $s0, $zero
/* 02FC */ addiu  $a1, $zero, 0x23
/* 0300 */ addiu  $t9, $t9, %lo(AreaFXEmit_emitCount)
/* 0304 */ jalr   $t9
/* 0308 */ sw     $v1, 0x34($sp)
/* 030C */ lw     $gp, 0x18($sp)
/* 0310 */ lw     $v1, 0x34($sp)
.L314:
/* 0314 */ lw     $t9, GOT_text($gp)
/* 0318 */ or     $a0, $s0, $zero
/* 031C */ sw     $v1, 0x34($sp)
/* 0320 */ addiu  $t9, $t9, %lo(AreaFXEmit_emit)
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x18($sp)
/* 0330 */ lw     $v1, 0x34($sp)
/* 0334 */ lh     $t2, 0xC($v1)
.L338:
/* 0338 */ negu   $t3, $t2
/* 033C */ sw     $t3, 0xDC($s0)
/* 0340 */ lwc1   $f16, 0x24($sp)
/* 0344 */ b      .L370
/* 0348 */ swc1   $f16, 0x4($v1)
.L34C:
/* 034C */ bgezl  $v0, .L374
/* 0350 */ lw     $ra, 0x1C($sp)
/* 0354 */ lw     $v0, 0xDC($s0)
/* 0358 */ blezl  $v0, .L374
/* 035C */ lw     $ra, 0x1C($sp)
/* 0360 */ lw     $t4, GOT_D_8008C950($gp)
/* 0364 */ lbu    $t4, 0x0($t4)
/* 0368 */ subu   $t5, $v0, $t4
/* 036C */ sw     $t5, 0xDC($s0)
.L370:
/* 0370 */ lw     $ra, 0x1C($sp)
.L374:
/* 0374 */ lw     $s0, 0x14($sp)
/* 0378 */ addiu  $sp, $sp, 0x38
/* 037C */ jr     $ra
/* 0380 */ nop

# export 2
glabel AreaFXEmit_update
/* 0384 */ sw     $a0, 0x0($sp)
/* 0388 */ jr     $ra
/* 038C */ nop

# export 3
glabel AreaFXEmit_print
/* 0390 */ sw     $a0, 0x0($sp)
/* 0394 */ sw     $a1, 0x4($sp)
/* 0398 */ sw     $a2, 0x8($sp)
/* 039C */ sw     $a3, 0xC($sp)
/* 03A0 */ jr     $ra
/* 03A4 */ nop

# export 4
glabel AreaFXEmit_free
/* 03A8 */ lui    $gp, 0x0
/* 03AC */ ori    $gp, $gp, 0x0
/* 03B0 */ nop
/* 03B4 */ addiu  $sp, $sp, -0x20
/* 03B8 */ sw     $ra, 0x1C($sp)
/* 03BC */ sw     $gp, 0x18($sp)
/* 03C0 */ sw     $a1, 0x24($sp)
/* 03C4 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 03C8 */ lw     $t6, 0x0($t6)
/* 03CC */ lw     $t7, 0x0($t6)
/* 03D0 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $gp, 0x18($sp)
/* 03E0 */ lw     $ra, 0x1C($sp)
/* 03E4 */ addiu  $sp, $sp, 0x20
/* 03E8 */ jr     $ra
/* 03EC */ nop

# export 5
glabel AreaFXEmit_getModelFlags
/* 03F0 */ sw     $a0, 0x0($sp)
/* 03F4 */ or     $v0, $zero, $zero
/* 03F8 */ jr     $ra
/* 03FC */ nop

# export 6
glabel AreaFXEmit_getStateSize
/* 0400 */ sw     $a0, 0x0($sp)
/* 0404 */ sw     $a1, 0x4($sp)
/* 0408 */ addiu  $v0, $zero, 0x20
/* 040C */ jr     $ra
/* 0410 */ nop

# event 1 lets it emit once
glabel AreaFXEmit_seqCallback
/* 0414 */ lui    $gp, 0x0
/* 0418 */ ori    $gp, $gp, 0x0
/* 041C */ nop
/* 0420 */ addiu  $sp, $sp, -0x30
/* 0424 */ sw     $s2, 0x20($sp)
/* 0428 */ sw     $s1, 0x1C($sp)
/* 042C */ or     $s1, $a2, $zero
/* 0430 */ or     $s2, $a0, $zero
/* 0434 */ sw     $ra, 0x2C($sp)
/* 0438 */ sw     $gp, 0x28($sp)
/* 043C */ sw     $s3, 0x24($sp)
/* 0440 */ sw     $s0, 0x18($sp)
/* 0444 */ sw     $a1, 0x34($sp)
/* 0448 */ sw     $a3, 0x3C($sp)
/* 044C */ lbu    $v0, 0x98($s1)
/* 0450 */ or     $s0, $zero, $zero
/* 0454 */ addiu  $s3, $zero, 0x1
/* 0458 */ blez   $v0, .L49C
.L45C:
/* 045C */ addu   $t6, $s1, $s0
/* 0460 */ lbu    $t7, 0x8E($t6)
/* 0464 */ bnel   $s3, $t7, .L48C
/* 0468 */ addiu  $s0, $s0, 0x1
/* 046C */ lw     $t9, GOT_text($gp)
/* 0470 */ or     $a0, $s2, $zero
/* 0474 */ addiu  $t9, $t9, %lo(AreaFXEmit_emit)
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lw     $gp, 0x28($sp)
/* 0484 */ lbu    $v0, 0x98($s1)
/* 0488 */ addiu  $s0, $s0, 0x1
.L48C:
/* 048C */ andi   $t8, $s0, 0xFF
/* 0490 */ slt    $at, $t8, $v0
/* 0494 */ bnez   $at, .L45C
/* 0498 */ or     $s0, $t8, $zero
.L49C:
/* 049C */ or     $v0, $zero, $zero
/* 04A0 */ lw     $ra, 0x2C($sp)
/* 04A4 */ lw     $s0, 0x18($sp)
/* 04A8 */ lw     $s1, 0x1C($sp)
/* 04AC */ lw     $s2, 0x20($sp)
/* 04B0 */ lw     $s3, 0x24($sp)
/* 04B4 */ jr     $ra
/* 04B8 */ addiu  $sp, $sp, 0x30

# starts its particle, modgfx or projgfx effect at random points of the turned box
glabel AreaFXEmit_emit
/* 04BC */ lui    $gp, 0x0
/* 04C0 */ ori    $gp, $gp, 0x0
/* 04C4 */ nop
/* 04C8 */ addiu  $sp, $sp, -0x78
/* 04CC */ sw     $s2, 0x2C($sp)
/* 04D0 */ or     $s2, $a0, $zero
/* 04D4 */ sw     $ra, 0x44($sp)
/* 04D8 */ sw     $gp, 0x40($sp)
/* 04DC */ sw     $s6, 0x3C($sp)
/* 04E0 */ sw     $s5, 0x38($sp)
/* 04E4 */ sw     $s4, 0x34($sp)
/* 04E8 */ sw     $s3, 0x30($sp)
/* 04EC */ sw     $s1, 0x28($sp)
/* 04F0 */ sw     $s0, 0x24($sp)
/* 04F4 */ lui    $at, 0x3F80
/* 04F8 */ mtc1   $at, $f4
/* 04FC */ lw     $s1, 0xB8($s2)
/* 0500 */ addiu  $at, $zero, 0x1
/* 0504 */ swc1   $f4, 0x58($sp)
/* 0508 */ lbu    $v0, 0x8($s1)
/* 050C */ bnez   $v0, .L718
/* 0510 */ nop
/* 0514 */ lh     $v1, 0xC($s1)
/* 0518 */ blez   $v1, .L634
/* 051C */ nop
/* 0520 */ blez   $v1, .LD18
/* 0524 */ or     $s0, $zero, $zero
/* 0528 */ addiu  $s5, $s1, 0x1A
/* 052C */ addiu  $s6, $sp, 0x5C
/* 0530 */ lw     $s4, GOT_gDLL_partfx($gp)
/* 0534 */ addiu  $s3, $sp, 0x50
.L538:
/* 0538 */ lw     $t9, GOT_mathRnd($gp)
/* 053C */ lhu    $a1, 0x14($s1)
/* 0540 */ jalr   $t9
/* 0544 */ negu   $a0, $a1
/* 0548 */ mtc1   $v0, $f6
/* 054C */ lw     $gp, 0x40($sp)
/* 0550 */ cvt.s.w $f8, $f6
/* 0554 */ lw     $t9, GOT_mathRnd($gp)
/* 0558 */ swc1   $f8, 0x5C($sp)
/* 055C */ lhu    $a1, 0x18($s1)
/* 0560 */ jalr   $t9
/* 0564 */ negu   $a0, $a1
/* 0568 */ mtc1   $v0, $f10
/* 056C */ lw     $gp, 0x40($sp)
/* 0570 */ cvt.s.w $f16, $f10
/* 0574 */ lw     $t9, GOT_mathRnd($gp)
/* 0578 */ swc1   $f16, 0x60($sp)
/* 057C */ lhu    $a1, 0x16($s1)
/* 0580 */ jalr   $t9
/* 0584 */ negu   $a0, $a1
/* 0588 */ mtc1   $v0, $f18
/* 058C */ lw     $gp, 0x40($sp)
/* 0590 */ or     $a0, $s5, $zero
/* 0594 */ cvt.s.w $f4, $f18
/* 0598 */ lw     $t9, GOT_vec3fRotate($gp)
/* 059C */ or     $a1, $s6, $zero
/* 05A0 */ jalr   $t9
/* 05A4 */ swc1   $f4, 0x64($sp)
/* 05A8 */ lwc1   $f6, 0x5C($sp)
/* 05AC */ lwc1   $f8, 0xC($s2)
/* 05B0 */ lwc1   $f16, 0x60($sp)
/* 05B4 */ lw     $t7, 0x0($s4)
/* 05B8 */ add.s  $f10, $f6, $f8
/* 05BC */ lwc1   $f6, 0x64($sp)
/* 05C0 */ addiu  $t6, $zero, -0x1
/* 05C4 */ lui    $a3, 0x20
/* 05C8 */ swc1   $f10, 0x5C($sp)
/* 05CC */ lwc1   $f18, 0x10($s2)
/* 05D0 */ lw     $gp, 0x40($sp)
/* 05D4 */ ori    $a3, $a3, 0x1
/* 05D8 */ add.s  $f4, $f16, $f18
/* 05DC */ or     $a0, $s2, $zero
/* 05E0 */ or     $a2, $s3, $zero
/* 05E4 */ swc1   $f4, 0x60($sp)
/* 05E8 */ lwc1   $f8, 0x14($s2)
/* 05EC */ add.s  $f10, $f6, $f8
/* 05F0 */ swc1   $f10, 0x64($sp)
/* 05F4 */ lhu    $a1, 0xA($s1)
/* 05F8 */ sw     $zero, 0x14($sp)
/* 05FC */ sw     $t6, 0x10($sp)
/* 0600 */ lw     $t8, 0x0($t7)
/* 0604 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ lh     $t2, 0xC($s1)
/* 0614 */ addiu  $s0, $s0, 0x1
/* 0618 */ sll    $t0, $s0, 16
/* 061C */ sra    $s0, $t0, 16
/* 0620 */ slt    $at, $s0, $t2
/* 0624 */ bnez   $at, .L538
/* 0628 */ lw     $gp, 0x40($sp)
/* 062C */ b      .LD1C
/* 0630 */ lw     $ra, 0x44($sp)
.L634:
/* 0634 */ lw     $t9, GOT_mathRnd($gp)
/* 0638 */ lhu    $a1, 0x14($s1)
/* 063C */ jalr   $t9
/* 0640 */ negu   $a0, $a1
/* 0644 */ mtc1   $v0, $f16
/* 0648 */ lw     $gp, 0x40($sp)
/* 064C */ cvt.s.w $f18, $f16
/* 0650 */ lw     $t9, GOT_mathRnd($gp)
/* 0654 */ swc1   $f18, 0x5C($sp)
/* 0658 */ lhu    $a1, 0x18($s1)
/* 065C */ jalr   $t9
/* 0660 */ negu   $a0, $a1
/* 0664 */ mtc1   $v0, $f4
/* 0668 */ lw     $gp, 0x40($sp)
/* 066C */ cvt.s.w $f6, $f4
/* 0670 */ lw     $t9, GOT_mathRnd($gp)
/* 0674 */ swc1   $f6, 0x60($sp)
/* 0678 */ lhu    $a1, 0x16($s1)
/* 067C */ jalr   $t9
/* 0680 */ negu   $a0, $a1
/* 0684 */ mtc1   $v0, $f8
/* 0688 */ lw     $gp, 0x40($sp)
/* 068C */ addiu  $a1, $sp, 0x5C
/* 0690 */ cvt.s.w $f10, $f8
/* 0694 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0698 */ addiu  $a0, $s1, 0x1A
/* 069C */ jalr   $t9
/* 06A0 */ swc1   $f10, 0x64($sp)
/* 06A4 */ lwc1   $f16, 0x5C($sp)
/* 06A8 */ lwc1   $f18, 0xC($s2)
/* 06AC */ lwc1   $f6, 0x60($sp)
/* 06B0 */ lw     $gp, 0x40($sp)
/* 06B4 */ add.s  $f4, $f16, $f18
/* 06B8 */ lwc1   $f16, 0x64($sp)
/* 06BC */ lw     $s4, GOT_gDLL_partfx($gp)
/* 06C0 */ addiu  $t3, $zero, -0x1
/* 06C4 */ swc1   $f4, 0x5C($sp)
/* 06C8 */ lwc1   $f8, 0x10($s2)
/* 06CC */ lw     $t4, 0x0($s4)
/* 06D0 */ lui    $a3, 0x20
/* 06D4 */ add.s  $f10, $f6, $f8
/* 06D8 */ addiu  $a2, $sp, 0x50
/* 06DC */ ori    $a3, $a3, 0x1
/* 06E0 */ or     $a0, $s2, $zero
/* 06E4 */ swc1   $f10, 0x60($sp)
/* 06E8 */ lwc1   $f18, 0x14($s2)
/* 06EC */ add.s  $f4, $f16, $f18
/* 06F0 */ swc1   $f4, 0x64($sp)
/* 06F4 */ lhu    $a1, 0xA($s1)
/* 06F8 */ sw     $zero, 0x14($sp)
/* 06FC */ sw     $t3, 0x10($sp)
/* 0700 */ lw     $t5, 0x0($t4)
/* 0704 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ b      .LD18
/* 0714 */ lw     $gp, 0x40($sp)
.L718:
/* 0718 */ bnel   $v0, $at, .L7F0
/* 071C */ addiu  $at, $zero, 0x2
/* 0720 */ lhu    $a0, 0xA($s1)
/* 0724 */ lw     $t9, GOT_dllLoad($gp)
/* 0728 */ addiu  $a1, $zero, 0x1
/* 072C */ addiu  $a0, $a0, 0x1000
/* 0730 */ andi   $t6, $a0, 0xFFFF
/* 0734 */ jalr   $t9
/* 0738 */ or     $a0, $t6, $zero
/* 073C */ lh     $v1, 0xC($s1)
/* 0740 */ lw     $gp, 0x40($sp)
/* 0744 */ or     $s3, $v0, $zero
/* 0748 */ blez   $v1, .L7A8
/* 074C */ addiu  $t3, $zero, -0x1
/* 0750 */ blez   $v1, .L7D4
/* 0754 */ or     $s0, $zero, $zero
.L758:
/* 0758 */ addiu  $t7, $zero, -0x1
/* 075C */ sw     $t7, 0x10($sp)
/* 0760 */ sw     $zero, 0x14($sp)
/* 0764 */ lw     $t8, 0x0($s3)
/* 0768 */ or     $a0, $s2, $zero
/* 076C */ or     $a1, $zero, $zero
/* 0770 */ lw     $t9, 0x4($t8)
/* 0774 */ or     $a2, $zero, $zero
/* 0778 */ addiu  $a3, $zero, 0x1
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ lh     $t2, 0xC($s1)
/* 0788 */ addiu  $s0, $s0, 0x1
/* 078C */ sll    $t0, $s0, 16
/* 0790 */ sra    $s0, $t0, 16
/* 0794 */ slt    $at, $s0, $t2
/* 0798 */ bnez   $at, .L758
/* 079C */ lw     $gp, 0x40($sp)
/* 07A0 */ b      .L7D4
/* 07A4 */ nop
.L7A8:
/* 07A8 */ sw     $t3, 0x10($sp)
/* 07AC */ sw     $zero, 0x14($sp)
/* 07B0 */ lw     $t4, 0x0($s3)
/* 07B4 */ or     $a0, $s2, $zero
/* 07B8 */ or     $a1, $zero, $zero
/* 07BC */ lw     $t9, 0x4($t4)
/* 07C0 */ or     $a2, $zero, $zero
/* 07C4 */ addiu  $a3, $zero, 0x1
/* 07C8 */ jalr   $t9
/* 07CC */ nop
/* 07D0 */ lw     $gp, 0x40($sp)
.L7D4:
/* 07D4 */ lw     $t9, GOT_dllFree($gp)
/* 07D8 */ or     $a0, $s3, $zero
/* 07DC */ jalr   $t9
/* 07E0 */ nop
/* 07E4 */ b      .LD18
/* 07E8 */ lw     $gp, 0x40($sp)
/* 07EC */ addiu  $at, $zero, 0x2
.L7F0:
/* 07F0 */ bnel   $v0, $at, .L8D8
/* 07F4 */ addiu  $at, $zero, 0x3
/* 07F8 */ lhu    $a0, 0xA($s1)
/* 07FC */ lw     $t9, GOT_dllLoad($gp)
/* 0800 */ addiu  $a1, $zero, 0x1
/* 0804 */ addiu  $a0, $a0, 0x2000
/* 0808 */ andi   $t5, $a0, 0xFFFF
/* 080C */ jalr   $t9
/* 0810 */ or     $a0, $t5, $zero
/* 0814 */ lh     $v1, 0xC($s1)
/* 0818 */ lw     $gp, 0x40($sp)
/* 081C */ or     $s3, $v0, $zero
/* 0820 */ blez   $v1, .L888
/* 0824 */ addiu  $t3, $zero, -0x1
/* 0828 */ blez   $v1, .L8BC
/* 082C */ or     $s0, $zero, $zero
.L830:
/* 0830 */ addiu  $t6, $zero, -0x1
/* 0834 */ sw     $t6, 0x10($sp)
/* 0838 */ lhu    $t7, 0xA($s1)
/* 083C */ sw     $zero, 0x18($sp)
/* 0840 */ or     $a0, $s2, $zero
/* 0844 */ sw     $t7, 0x14($sp)
/* 0848 */ lw     $t8, 0x0($s3)
/* 084C */ or     $a1, $zero, $zero
/* 0850 */ or     $a2, $zero, $zero
/* 0854 */ lw     $t9, 0x4($t8)
/* 0858 */ addiu  $a3, $zero, 0x1
/* 085C */ jalr   $t9
/* 0860 */ nop
/* 0864 */ lh     $t2, 0xC($s1)
/* 0868 */ addiu  $s0, $s0, 0x1
/* 086C */ sll    $t0, $s0, 16
/* 0870 */ sra    $s0, $t0, 16
/* 0874 */ slt    $at, $s0, $t2
/* 0878 */ bnez   $at, .L830
/* 087C */ lw     $gp, 0x40($sp)
/* 0880 */ b      .L8BC
/* 0884 */ nop
.L888:
/* 0888 */ sw     $t3, 0x10($sp)
/* 088C */ lhu    $t4, 0xA($s1)
/* 0890 */ sw     $zero, 0x18($sp)
/* 0894 */ or     $a0, $s2, $zero
/* 0898 */ sw     $t4, 0x14($sp)
/* 089C */ lw     $t5, 0x0($s3)
/* 08A0 */ or     $a1, $zero, $zero
/* 08A4 */ or     $a2, $zero, $zero
/* 08A8 */ lw     $t9, 0x4($t5)
/* 08AC */ addiu  $a3, $zero, 0x1
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lw     $gp, 0x40($sp)
.L8BC:
/* 08BC */ lw     $t9, GOT_dllFree($gp)
/* 08C0 */ or     $a0, $s3, $zero
/* 08C4 */ jalr   $t9
/* 08C8 */ nop
/* 08CC */ b      .LD18
/* 08D0 */ lw     $gp, 0x40($sp)
/* 08D4 */ addiu  $at, $zero, 0x3
.L8D8:
/* 08D8 */ bnel   $v0, $at, .LA80
/* 08DC */ slti   $at, $v0, 0x6
/* 08E0 */ lh     $v1, 0xC($s1)
/* 08E4 */ blez   $v1, .L9CC
/* 08E8 */ nop
/* 08EC */ blez   $v1, .LD18
/* 08F0 */ or     $s0, $zero, $zero
/* 08F4 */ addiu  $s5, $s1, 0x1A
/* 08F8 */ addiu  $s6, $sp, 0x5C
/* 08FC */ lw     $s4, GOT_gDLL_partfx($gp)
/* 0900 */ addiu  $s3, $sp, 0x50
.L904:
/* 0904 */ lw     $t9, GOT_mathRnd($gp)
/* 0908 */ lhu    $a1, 0x14($s1)
/* 090C */ jalr   $t9
/* 0910 */ negu   $a0, $a1
/* 0914 */ mtc1   $v0, $f6
/* 0918 */ lw     $gp, 0x40($sp)
/* 091C */ cvt.s.w $f8, $f6
/* 0920 */ lw     $t9, GOT_mathRnd($gp)
/* 0924 */ swc1   $f8, 0x5C($sp)
/* 0928 */ lhu    $a1, 0x18($s1)
/* 092C */ jalr   $t9
/* 0930 */ negu   $a0, $a1
/* 0934 */ mtc1   $v0, $f10
/* 0938 */ lw     $gp, 0x40($sp)
/* 093C */ cvt.s.w $f16, $f10
/* 0940 */ lw     $t9, GOT_mathRnd($gp)
/* 0944 */ swc1   $f16, 0x60($sp)
/* 0948 */ lhu    $a1, 0x16($s1)
/* 094C */ jalr   $t9
/* 0950 */ negu   $a0, $a1
/* 0954 */ mtc1   $v0, $f18
/* 0958 */ lw     $gp, 0x40($sp)
/* 095C */ or     $a0, $s5, $zero
/* 0960 */ cvt.s.w $f4, $f18
/* 0964 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0968 */ or     $a1, $s6, $zero
/* 096C */ jalr   $t9
/* 0970 */ swc1   $f4, 0x64($sp)
/* 0974 */ lw     $t7, 0x0($s4)
/* 0978 */ lhu    $a1, 0xA($s1)
/* 097C */ addiu  $t6, $zero, -0x1
/* 0980 */ sw     $t6, 0x10($sp)
/* 0984 */ sw     $zero, 0x14($sp)
/* 0988 */ lw     $t8, 0x0($t7)
/* 098C */ lw     $gp, 0x40($sp)
/* 0990 */ or     $a0, $s2, $zero
/* 0994 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0998 */ or     $a2, $s3, $zero
/* 099C */ addiu  $a3, $zero, 0x2
/* 09A0 */ jalr   $t9
/* 09A4 */ nop
/* 09A8 */ lh     $t2, 0xC($s1)
/* 09AC */ addiu  $s0, $s0, 0x1
/* 09B0 */ sll    $t0, $s0, 16
/* 09B4 */ sra    $s0, $t0, 16
/* 09B8 */ slt    $at, $s0, $t2
/* 09BC */ bnez   $at, .L904
/* 09C0 */ lw     $gp, 0x40($sp)
/* 09C4 */ b      .LD1C
/* 09C8 */ lw     $ra, 0x44($sp)
.L9CC:
/* 09CC */ lw     $t9, GOT_mathRnd($gp)
/* 09D0 */ lhu    $a1, 0x14($s1)
/* 09D4 */ jalr   $t9
/* 09D8 */ negu   $a0, $a1
/* 09DC */ mtc1   $v0, $f6
/* 09E0 */ lw     $gp, 0x40($sp)
/* 09E4 */ cvt.s.w $f8, $f6
/* 09E8 */ lw     $t9, GOT_mathRnd($gp)
/* 09EC */ swc1   $f8, 0x5C($sp)
/* 09F0 */ lhu    $a1, 0x18($s1)
/* 09F4 */ jalr   $t9
/* 09F8 */ negu   $a0, $a1
/* 09FC */ mtc1   $v0, $f10
/* 0A00 */ lw     $gp, 0x40($sp)
/* 0A04 */ cvt.s.w $f16, $f10
/* 0A08 */ lw     $t9, GOT_mathRnd($gp)
/* 0A0C */ swc1   $f16, 0x60($sp)
/* 0A10 */ lhu    $a1, 0x16($s1)
/* 0A14 */ jalr   $t9
/* 0A18 */ negu   $a0, $a1
/* 0A1C */ mtc1   $v0, $f18
/* 0A20 */ lw     $gp, 0x40($sp)
/* 0A24 */ addiu  $a1, $sp, 0x5C
/* 0A28 */ cvt.s.w $f4, $f18
/* 0A2C */ lw     $t9, GOT_vec3fRotate($gp)
/* 0A30 */ addiu  $a0, $s1, 0x1A
/* 0A34 */ jalr   $t9
/* 0A38 */ swc1   $f4, 0x64($sp)
/* 0A3C */ lw     $gp, 0x40($sp)
/* 0A40 */ lhu    $a1, 0xA($s1)
/* 0A44 */ addiu  $t3, $zero, -0x1
/* 0A48 */ lw     $s4, GOT_gDLL_partfx($gp)
/* 0A4C */ sw     $t3, 0x10($sp)
/* 0A50 */ sw     $zero, 0x14($sp)
/* 0A54 */ lw     $t4, 0x0($s4)
/* 0A58 */ addiu  $a2, $sp, 0x50
/* 0A5C */ or     $a0, $s2, $zero
/* 0A60 */ lw     $t5, 0x0($t4)
/* 0A64 */ addiu  $a3, $zero, 0x2
/* 0A68 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0A6C */ jalr   $t9
/* 0A70 */ nop
/* 0A74 */ b      .LD18
/* 0A78 */ lw     $gp, 0x40($sp)
/* 0A7C */ slti   $at, $v0, 0x6
.LA80:
/* 0A80 */ bnel   $at, $zero, .LD1C
/* 0A84 */ lw     $ra, 0x44($sp)
/* 0A88 */ lh     $v1, 0xC($s1)
/* 0A8C */ blez   $v1, .LBF0
/* 0A90 */ nop
/* 0A94 */ blez   $v1, .LD18
/* 0A98 */ or     $s0, $zero, $zero
/* 0A9C */ addiu  $s5, $s1, 0x1A
/* 0AA0 */ addiu  $s6, $sp, 0x5C
/* 0AA4 */ lw     $s4, GOT_gDLL_partfx($gp)
/* 0AA8 */ addiu  $s3, $sp, 0x50
.LAAC:
/* 0AAC */ lw     $t9, GOT_mathRnd($gp)
/* 0AB0 */ lhu    $a1, 0x14($s1)
/* 0AB4 */ jalr   $t9
/* 0AB8 */ negu   $a0, $a1
/* 0ABC */ mtc1   $v0, $f6
/* 0AC0 */ lw     $gp, 0x40($sp)
/* 0AC4 */ cvt.s.w $f8, $f6
/* 0AC8 */ lw     $t9, GOT_mathRnd($gp)
/* 0ACC */ swc1   $f8, 0x5C($sp)
/* 0AD0 */ lhu    $a1, 0x18($s1)
/* 0AD4 */ jalr   $t9
/* 0AD8 */ negu   $a0, $a1
/* 0ADC */ mtc1   $v0, $f10
/* 0AE0 */ lw     $gp, 0x40($sp)
/* 0AE4 */ cvt.s.w $f16, $f10
/* 0AE8 */ lw     $t9, GOT_mathRnd($gp)
/* 0AEC */ swc1   $f16, 0x60($sp)
/* 0AF0 */ lhu    $a1, 0x16($s1)
/* 0AF4 */ jalr   $t9
/* 0AF8 */ negu   $a0, $a1
/* 0AFC */ mtc1   $v0, $f18
/* 0B00 */ lw     $gp, 0x40($sp)
/* 0B04 */ or     $a0, $s5, $zero
/* 0B08 */ cvt.s.w $f4, $f18
/* 0B0C */ lw     $t9, GOT_vec3fRotate($gp)
/* 0B10 */ or     $a1, $s6, $zero
/* 0B14 */ jalr   $t9
/* 0B18 */ swc1   $f4, 0x64($sp)
/* 0B1C */ lbu    $t6, 0x8($s1)
/* 0B20 */ addiu  $at, $zero, 0x6
/* 0B24 */ lw     $gp, 0x40($sp)
/* 0B28 */ bne    $t6, $at, .LB9C
/* 0B2C */ addiu  $t1, $zero, -0x1
/* 0B30 */ lwc1   $f6, 0x5C($sp)
/* 0B34 */ lwc1   $f8, 0xC($s2)
/* 0B38 */ lwc1   $f16, 0x60($sp)
/* 0B3C */ lw     $t8, 0x0($s4)
/* 0B40 */ add.s  $f10, $f6, $f8
/* 0B44 */ lwc1   $f6, 0x64($sp)
/* 0B48 */ addiu  $t7, $zero, -0x1
/* 0B4C */ lui    $a3, 0x20
/* 0B50 */ swc1   $f10, 0x5C($sp)
/* 0B54 */ lwc1   $f18, 0x10($s2)
/* 0B58 */ ori    $a3, $a3, 0x1
/* 0B5C */ or     $a0, $s2, $zero
/* 0B60 */ add.s  $f4, $f16, $f18
/* 0B64 */ or     $a2, $s3, $zero
/* 0B68 */ swc1   $f4, 0x60($sp)
/* 0B6C */ lwc1   $f8, 0x14($s2)
/* 0B70 */ add.s  $f10, $f6, $f8
/* 0B74 */ swc1   $f10, 0x64($sp)
/* 0B78 */ lhu    $a1, 0xA($s1)
/* 0B7C */ sw     $zero, 0x14($sp)
/* 0B80 */ sw     $t7, 0x10($sp)
/* 0B84 */ lw     $t0, 0x0($t8)
/* 0B88 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ b      .LBCC
/* 0B98 */ lw     $gp, 0x40($sp)
.LB9C:
/* 0B9C */ lw     $t2, 0x0($s4)
/* 0BA0 */ lhu    $a1, 0xA($s1)
/* 0BA4 */ sw     $zero, 0x14($sp)
/* 0BA8 */ sw     $t1, 0x10($sp)
/* 0BAC */ lw     $t3, 0x0($t2)
/* 0BB0 */ or     $a0, $s2, $zero
/* 0BB4 */ or     $a2, $s3, $zero
/* 0BB8 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0BBC */ addiu  $a3, $zero, 0x2
/* 0BC0 */ jalr   $t9
/* 0BC4 */ nop
/* 0BC8 */ lw     $gp, 0x40($sp)
.LBCC:
/* 0BCC */ lh     $t6, 0xC($s1)
/* 0BD0 */ addiu  $s0, $s0, 0x1
/* 0BD4 */ sll    $t4, $s0, 16
/* 0BD8 */ sra    $s0, $t4, 16
/* 0BDC */ slt    $at, $s0, $t6
/* 0BE0 */ bnez   $at, .LAAC
/* 0BE4 */ nop
/* 0BE8 */ b      .LD1C
/* 0BEC */ lw     $ra, 0x44($sp)
.LBF0:
/* 0BF0 */ lw     $t9, GOT_mathRnd($gp)
/* 0BF4 */ lhu    $a1, 0x14($s1)
/* 0BF8 */ jalr   $t9
/* 0BFC */ negu   $a0, $a1
/* 0C00 */ mtc1   $v0, $f16
/* 0C04 */ lw     $gp, 0x40($sp)
/* 0C08 */ cvt.s.w $f18, $f16
/* 0C0C */ lw     $t9, GOT_mathRnd($gp)
/* 0C10 */ swc1   $f18, 0x5C($sp)
/* 0C14 */ lhu    $a1, 0x18($s1)
/* 0C18 */ jalr   $t9
/* 0C1C */ negu   $a0, $a1
/* 0C20 */ mtc1   $v0, $f4
/* 0C24 */ lw     $gp, 0x40($sp)
/* 0C28 */ cvt.s.w $f6, $f4
/* 0C2C */ lw     $t9, GOT_mathRnd($gp)
/* 0C30 */ swc1   $f6, 0x60($sp)
/* 0C34 */ lhu    $a1, 0x16($s1)
/* 0C38 */ jalr   $t9
/* 0C3C */ negu   $a0, $a1
/* 0C40 */ mtc1   $v0, $f8
/* 0C44 */ lw     $gp, 0x40($sp)
/* 0C48 */ addiu  $a1, $sp, 0x5C
/* 0C4C */ cvt.s.w $f10, $f8
/* 0C50 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0C54 */ addiu  $a0, $s1, 0x1A
/* 0C58 */ jalr   $t9
/* 0C5C */ swc1   $f10, 0x64($sp)
/* 0C60 */ lbu    $t7, 0x8($s1)
/* 0C64 */ addiu  $at, $zero, 0x6
/* 0C68 */ lw     $gp, 0x40($sp)
/* 0C6C */ bne    $t7, $at, .LCE0
/* 0C70 */ lwc1   $f16, 0x5C($sp)
/* 0C74 */ lwc1   $f18, 0xC($s2)
/* 0C78 */ lwc1   $f6, 0x60($sp)
/* 0C7C */ lw     $s4, GOT_gDLL_partfx($gp)
/* 0C80 */ add.s  $f4, $f16, $f18
/* 0C84 */ lwc1   $f16, 0x64($sp)
/* 0C88 */ lw     $t0, 0x0($s4)
/* 0C8C */ addiu  $t8, $zero, -0x1
/* 0C90 */ swc1   $f4, 0x5C($sp)
/* 0C94 */ lwc1   $f8, 0x10($s2)
/* 0C98 */ lui    $a3, 0x20
/* 0C9C */ addiu  $a2, $sp, 0x50
/* 0CA0 */ add.s  $f10, $f6, $f8
/* 0CA4 */ ori    $a3, $a3, 0x1
/* 0CA8 */ or     $a0, $s2, $zero
/* 0CAC */ swc1   $f10, 0x60($sp)
/* 0CB0 */ lwc1   $f18, 0x14($s2)
/* 0CB4 */ add.s  $f4, $f16, $f18
/* 0CB8 */ swc1   $f4, 0x64($sp)
/* 0CBC */ lhu    $a1, 0xA($s1)
/* 0CC0 */ sw     $zero, 0x14($sp)
/* 0CC4 */ sw     $t8, 0x10($sp)
/* 0CC8 */ lw     $t1, 0x0($t0)
/* 0CCC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0CD0 */ jalr   $t9
/* 0CD4 */ nop
/* 0CD8 */ b      .LD18
/* 0CDC */ lw     $gp, 0x40($sp)
.LCE0:
/* 0CE0 */ lw     $s4, GOT_gDLL_partfx($gp)
/* 0CE4 */ lhu    $a1, 0xA($s1)
/* 0CE8 */ addiu  $t2, $zero, -0x1
/* 0CEC */ lw     $t3, 0x0($s4)
/* 0CF0 */ sw     $t2, 0x10($sp)
/* 0CF4 */ sw     $zero, 0x14($sp)
/* 0CF8 */ lw     $t4, 0x0($t3)
/* 0CFC */ addiu  $a2, $sp, 0x50
/* 0D00 */ or     $a0, $s2, $zero
/* 0D04 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0D08 */ addiu  $a3, $zero, 0x2
/* 0D0C */ jalr   $t9
/* 0D10 */ nop
/* 0D14 */ lw     $gp, 0x40($sp)
.LD18:
/* 0D18 */ lw     $ra, 0x44($sp)
.LD1C:
/* 0D1C */ lw     $s0, 0x24($sp)
/* 0D20 */ lw     $s1, 0x28($sp)
/* 0D24 */ lw     $s2, 0x2C($sp)
/* 0D28 */ lw     $s3, 0x30($sp)
/* 0D2C */ lw     $s4, 0x34($sp)
/* 0D30 */ lw     $s5, 0x38($sp)
/* 0D34 */ lw     $s6, 0x3C($sp)
/* 0D38 */ jr     $ra
/* 0D3C */ addiu  $sp, $sp, 0x78

# starts a given number of particles at random points of the box
glabel AreaFXEmit_emitCount
/* 0D40 */ lui    $gp, 0x0
/* 0D44 */ ori    $gp, $gp, 0x0
/* 0D48 */ nop
/* 0D4C */ addiu  $sp, $sp, -0x70
/* 0D50 */ sw     $s1, 0x20($sp)
/* 0D54 */ or     $s1, $a0, $zero
/* 0D58 */ sw     $ra, 0x44($sp)
/* 0D5C */ sw     $fp, 0x40($sp)
/* 0D60 */ sw     $gp, 0x3C($sp)
/* 0D64 */ sw     $s7, 0x38($sp)
/* 0D68 */ sw     $s6, 0x34($sp)
/* 0D6C */ sw     $s5, 0x30($sp)
/* 0D70 */ sw     $s4, 0x2C($sp)
/* 0D74 */ sw     $s3, 0x28($sp)
/* 0D78 */ sw     $s2, 0x24($sp)
/* 0D7C */ sw     $s0, 0x1C($sp)
/* 0D80 */ or     $a2, $a1, $zero
/* 0D84 */ blez   $a2, .LEF0
/* 0D88 */ lw     $s0, 0xB8($s1)
/* 0D8C */ blez   $a2, .LEF0
/* 0D90 */ or     $s2, $zero, $zero
/* 0D94 */ addiu  $s5, $s0, 0x1A
/* 0D98 */ sw     $a2, 0x74($sp)
/* 0D9C */ addiu  $fp, $zero, 0x6
/* 0DA0 */ addiu  $s7, $zero, 0x4
/* 0DA4 */ addiu  $s6, $sp, 0x5C
/* 0DA8 */ lw     $s4, GOT_gDLL_partfx($gp)
/* 0DAC */ addiu  $s3, $sp, 0x50
.LDB0:
/* 0DB0 */ lw     $t9, GOT_mathRnd($gp)
/* 0DB4 */ lhu    $a1, 0x14($s0)
/* 0DB8 */ jalr   $t9
/* 0DBC */ negu   $a0, $a1
/* 0DC0 */ mtc1   $v0, $f4
/* 0DC4 */ lw     $gp, 0x3C($sp)
/* 0DC8 */ cvt.s.w $f6, $f4
/* 0DCC */ lw     $t9, GOT_mathRnd($gp)
/* 0DD0 */ swc1   $f6, 0x5C($sp)
/* 0DD4 */ lhu    $a1, 0x18($s0)
/* 0DD8 */ jalr   $t9
/* 0DDC */ negu   $a0, $a1
/* 0DE0 */ mtc1   $v0, $f8
/* 0DE4 */ lw     $gp, 0x3C($sp)
/* 0DE8 */ cvt.s.w $f10, $f8
/* 0DEC */ lw     $t9, GOT_mathRnd($gp)
/* 0DF0 */ swc1   $f10, 0x60($sp)
/* 0DF4 */ lhu    $a1, 0x16($s0)
/* 0DF8 */ jalr   $t9
/* 0DFC */ negu   $a0, $a1
/* 0E00 */ mtc1   $v0, $f16
/* 0E04 */ lw     $gp, 0x3C($sp)
/* 0E08 */ or     $a0, $s5, $zero
/* 0E0C */ cvt.s.w $f18, $f16
/* 0E10 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0E14 */ or     $a1, $s6, $zero
/* 0E18 */ jalr   $t9
/* 0E1C */ swc1   $f18, 0x64($sp)
/* 0E20 */ lbu    $v0, 0x8($s0)
/* 0E24 */ lw     $gp, 0x3C($sp)
/* 0E28 */ lwc1   $f4, 0x5C($sp)
/* 0E2C */ beql   $s7, $v0, .LE40
/* 0E30 */ lwc1   $f6, 0xC($s1)
/* 0E34 */ bne    $fp, $v0, .LEA4
/* 0E38 */ addiu  $t0, $zero, -0x1
/* 0E3C */ lwc1   $f6, 0xC($s1)
.LE40:
/* 0E40 */ lwc1   $f10, 0x60($sp)
/* 0E44 */ lw     $t7, 0x0($s4)
/* 0E48 */ add.s  $f8, $f4, $f6
/* 0E4C */ lwc1   $f4, 0x64($sp)
/* 0E50 */ addiu  $t6, $zero, -0x1
/* 0E54 */ lui    $a3, 0x20
/* 0E58 */ swc1   $f8, 0x5C($sp)
/* 0E5C */ lwc1   $f16, 0x10($s1)
/* 0E60 */ ori    $a3, $a3, 0x1
/* 0E64 */ or     $a0, $s1, $zero
/* 0E68 */ add.s  $f18, $f10, $f16
/* 0E6C */ or     $a2, $s3, $zero
/* 0E70 */ swc1   $f18, 0x60($sp)
/* 0E74 */ lwc1   $f6, 0x14($s1)
/* 0E78 */ add.s  $f8, $f4, $f6
/* 0E7C */ swc1   $f8, 0x64($sp)
/* 0E80 */ lhu    $a1, 0xA($s0)
/* 0E84 */ sw     $zero, 0x14($sp)
/* 0E88 */ sw     $t6, 0x10($sp)
/* 0E8C */ lw     $t8, 0x0($t7)
/* 0E90 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0E94 */ jalr   $t9
/* 0E98 */ nop
/* 0E9C */ b      .LED4
/* 0EA0 */ lw     $gp, 0x3C($sp)
.LEA4:
/* 0EA4 */ lw     $t1, 0x0($s4)
/* 0EA8 */ lhu    $a1, 0xA($s0)
/* 0EAC */ sw     $zero, 0x14($sp)
/* 0EB0 */ sw     $t0, 0x10($sp)
/* 0EB4 */ lw     $t2, 0x0($t1)
/* 0EB8 */ or     $a0, $s1, $zero
/* 0EBC */ or     $a2, $s3, $zero
/* 0EC0 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0EC4 */ addiu  $a3, $zero, 0x2
/* 0EC8 */ jalr   $t9
/* 0ECC */ nop
/* 0ED0 */ lw     $gp, 0x3C($sp)
.LED4:
/* 0ED4 */ lw     $t5, 0x74($sp)
/* 0ED8 */ addiu  $s2, $s2, 0x1
/* 0EDC */ sll    $t3, $s2, 16
/* 0EE0 */ sra    $s2, $t3, 16
/* 0EE4 */ slt    $at, $s2, $t5
/* 0EE8 */ bnez   $at, .LDB0
/* 0EEC */ nop
.LEF0:
/* 0EF0 */ lw     $ra, 0x44($sp)
/* 0EF4 */ lw     $s0, 0x1C($sp)
/* 0EF8 */ lw     $s1, 0x20($sp)
/* 0EFC */ lw     $s2, 0x24($sp)
/* 0F00 */ lw     $s3, 0x28($sp)
/* 0F04 */ lw     $s4, 0x2C($sp)
/* 0F08 */ lw     $s5, 0x30($sp)
/* 0F0C */ lw     $s6, 0x34($sp)
/* 0F10 */ lw     $s7, 0x38($sp)
/* 0F14 */ lw     $fp, 0x40($sp)
/* 0F18 */ jr     $ra
/* 0F1C */ addiu  $sp, $sp, 0x70

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
