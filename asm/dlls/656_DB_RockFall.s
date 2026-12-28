# DLL 656 (id 0x81BF): DB_RockFall (objects: DB_RockFall)
# text 0x980, rodata 0x30, data 0x25F0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DB_RockFall_ctor
dll_dtor   DB_RockFall_dtor
dll_export DB_RockFall_setup  # 0
dll_export DB_RockFall_control  # 1
dll_export DB_RockFall_update  # 2
dll_export DB_RockFall_print  # 3
dll_export DB_RockFall_free  # 4
dll_export DB_RockFall_getModelFlags  # 5
dll_export DB_RockFall_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import objFindByPlacementId, 0x14
got_import dllLoad, 0x18
got_import D_8008C950, 0x1C
got_import bitTableGet, 0x20
got_import bitTableSet, 0x24
got_import gDLL_waterfx, 0x28
got_import gDLL_partfx, 0x2C
got_import gDLL_amsfx, 0x30
got_import sqrtf, 0x34
got_import D_8008C960, 0x38
got_import shadowMakeProjected, 0x3C
got_import objDrawModel, 0x40
got_import dllFree, 0x44
got_import gDLL_expgfx, 0x48
dll_gp_relocs
    .word DB_RockFall_setup
    .word DB_RockFall_control
    .word DB_RockFall_print
    .word DB_RockFall_free
dll_data_relocs
    .word data_255C
    .word data_2564
    .word data_256C
    .word data_2574
    .word data_257C
    .word data_2584
    .word data_258C
    .word data_2594
    .word data_259C
    .word data_25A4
    .word data_25AC
    .word data_25B4
    .word data_25B8
    .word data_25BC
    .word data_25C0
    .word data_25C4
    .word data_25C8
    .word data_25CC
dll_got_end

dll_text

glabel DB_RockFall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DB_RockFall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DB_RockFall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x28($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ or     $a3, $a1, $zero
/* 003C */ lw     $t9, GOT_mathRnd($gp)
/* 0040 */ or     $a0, $zero, $zero
/* 0044 */ addiu  $a1, $zero, 0x1
/* 0048 */ jalr   $t9
/* 004C */ sw     $a3, 0x2C($sp)
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $a3, 0x2C($sp)
/* 0058 */ sll    $t1, $v0, 16
/* 005C */ lw     $t9, GOT_data($gp)
/* 0060 */ lh     $t7, 0x1E($a3)
/* 0064 */ lw     $t6, 0x28($sp)
/* 0068 */ addiu  $t9, $t9, %lo(data_25B8)
/* 006C */ sll    $t8, $t7, 2
/* 0070 */ addu   $t0, $t8, $t9
/* 0074 */ lw     $a2, 0x0($t0)
/* 0078 */ sra    $t2, $t1, 16
/* 007C */ sll    $t3, $t2, 3
/* 0080 */ addu   $a1, $a2, $t3
/* 0084 */ lw     $t4, 0x4($a1)
/* 0088 */ lw     $v1, 0xB8($t6)
/* 008C */ addiu  $t6, $zero, -0x1
/* 0090 */ addiu  $t8, $zero, -0x1
/* 0094 */ sw     $t4, 0xC($v1)
/* 0098 */ lh     $t5, 0x0($a1)
/* 009C */ sw     $zero, 0x18($v1)
/* 00A0 */ sb     $t6, 0x1C($v1)
/* 00A4 */ sh     $t5, 0x10($v1)
/* 00A8 */ lw     $t7, 0x14($a3)
/* 00AC */ sw     $t7, 0x14($v1)
/* 00B0 */ sw     $t8, 0x14($a3)
/* 00B4 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 00B8 */ lw     $a0, 0x14($v1)
/* 00BC */ sw     $v1, 0x24($sp)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ beqz   $v0, .LEC
/* 00D0 */ lw     $v1, 0x24($sp)
/* 00D4 */ lwc1   $f4, 0xC($v0)
/* 00D8 */ swc1   $f4, 0x0($v1)
/* 00DC */ lwc1   $f6, 0x10($v0)
/* 00E0 */ swc1   $f6, 0x4($v1)
/* 00E4 */ lwc1   $f8, 0x14($v0)
/* 00E8 */ swc1   $f8, 0x8($v1)
.LEC:
/* 00EC */ lw     $t9, 0x28($sp)
/* 00F0 */ lw     $v0, 0x64($t9)
/* 00F4 */ beqz   $v0, .L108
/* 00F8 */ nop
/* 00FC */ lw     $t0, 0x30($v0)
/* 0100 */ ori    $t1, $t0, 0x810
/* 0104 */ sw     $t1, 0x30($v0)
.L108:
/* 0108 */ lw     $t9, GOT_dllLoad($gp)
/* 010C */ addiu  $a0, $zero, 0x1020
/* 0110 */ addiu  $a1, $zero, 0x1
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lw     $gp, 0x18($sp)
/* 0120 */ lw     $t2, 0x28($sp)
/* 0124 */ lw     $at, GOT_data($gp)
/* 0128 */ sw     $v0, %lo(data_0)($at)
/* 012C */ sb     $zero, 0x36($t2)
/* 0130 */ lw     $ra, 0x1C($sp)
/* 0134 */ jr     $ra
/* 0138 */ addiu  $sp, $sp, 0x28

# export 1
glabel DB_RockFall_control
/* 013C */ lui    $gp, 0x0
/* 0140 */ ori    $gp, $gp, 0x0
/* 0144 */ nop
/* 0148 */ addiu  $sp, $sp, -0xB8
/* 014C */ sw     $s0, 0x24($sp)
/* 0150 */ or     $s0, $a0, $zero
/* 0154 */ sw     $ra, 0x2C($sp)
/* 0158 */ sw     $gp, 0x28($sp)
/* 015C */ lw     $t6, GOT_D_8008C950($gp)
/* 0160 */ lw     $t3, 0xB8($s0)
/* 0164 */ lw     $v1, 0x4C($s0)
/* 0168 */ lbu    $t6, 0x0($t6)
/* 016C */ sw     $t6, 0x9C($sp)
/* 0170 */ bgez   $t6, .L180
/* 0174 */ sra    $t7, $t6, 1
/* 0178 */ addiu  $at, $t6, 0x1
/* 017C */ sra    $t7, $at, 1
.L180:
/* 0180 */ sw     $t7, 0x9C($sp)
/* 0184 */ lb     $t8, 0x1C($t3)
/* 0188 */ blezl  $t8, .L218
/* 018C */ lw     $v0, 0x18($t3)
/* 0190 */ lh     $t9, 0x1E($v1)
/* 0194 */ lw     $t5, GOT_data($gp)
/* 0198 */ sll    $t4, $t9, 2
/* 019C */ lw     $t9, GOT_bitTableGet($gp)
/* 01A0 */ addiu  $t5, $t5, %lo(data_4)
/* 01A4 */ addu   $t6, $t4, $t5
/* 01A8 */ lw     $a0, 0x0($t6)
/* 01AC */ sw     $t3, 0xA4($sp)
/* 01B0 */ jalr   $t9
/* 01B4 */ sw     $v1, 0x98($sp)
/* 01B8 */ lw     $gp, 0x28($sp)
/* 01BC */ lw     $v1, 0x98($sp)
/* 01C0 */ beqz   $v0, .L1FC
/* 01C4 */ lw     $t3, 0xA4($sp)
/* 01C8 */ lh     $t7, 0x1E($v1)
/* 01CC */ lw     $t9, GOT_data($gp)
/* 01D0 */ or     $a1, $zero, $zero
/* 01D4 */ sll    $t8, $t7, 2
/* 01D8 */ addiu  $t9, $t9, %lo(data_4)
/* 01DC */ addu   $t4, $t8, $t9
/* 01E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01E4 */ lw     $a0, 0x0($t4)
/* 01E8 */ sw     $t3, 0xA4($sp)
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $gp, 0x28($sp)
/* 01F8 */ lw     $t3, 0xA4($sp)
.L1FC:
/* 01FC */ lb     $t5, 0x1C($t3)
/* 0200 */ lw     $t6, 0x9C($sp)
/* 0204 */ sw     $zero, 0x18($t3)
/* 0208 */ subu   $t7, $t5, $t6
/* 020C */ b      .L848
/* 0210 */ sb     $t7, 0x1C($t3)
/* 0214 */ lw     $v0, 0x18($t3)
.L218:
/* 0218 */ slti   $at, $v0, 0x3C
/* 021C */ beqz   $at, .L260
/* 0220 */ slti   $at, $v0, 0x1F
/* 0224 */ bnel   $at, $zero, .L264
/* 0228 */ addiu  $t6, $zero, 0xFF
/* 022C */ lh     $t8, 0x1E($v1)
/* 0230 */ lw     $t4, GOT_data($gp)
/* 0234 */ addiu  $a1, $zero, 0x1
/* 0238 */ sll    $t9, $t8, 2
/* 023C */ addiu  $t4, $t4, %lo(data_4)
/* 0240 */ addu   $t5, $t9, $t4
/* 0244 */ lw     $t9, GOT_bitTableSet($gp)
/* 0248 */ lw     $a0, 0x0($t5)
/* 024C */ sw     $t3, 0xA4($sp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ lw     $t3, 0xA4($sp)
.L260:
/* 0260 */ addiu  $t6, $zero, 0xFF
.L264:
/* 0264 */ sb     $t6, 0x36($s0)
/* 0268 */ lw     $v0, 0x18($t3)
/* 026C */ slti   $at, $v0, 0x19
/* 0270 */ beqz   $at, .L288
/* 0274 */ sll    $t7, $v0, 2
/* 0278 */ addu   $t7, $t7, $v0
/* 027C */ sll    $t7, $t7, 1
/* 0280 */ b      .L2A8
/* 0284 */ sb     $t7, 0x36($s0)
.L288:
/* 0288 */ lh     $t8, 0x10($t3)
/* 028C */ subu   $v1, $t8, $v0
/* 0290 */ slti   $at, $v1, 0x19
/* 0294 */ beqz   $at, .L2A8
/* 0298 */ sll    $t9, $v1, 2
/* 029C */ addu   $t9, $t9, $v1
/* 02A0 */ sll    $t9, $t9, 1
/* 02A4 */ sb     $t9, 0x36($s0)
.L2A8:
/* 02A8 */ lw     $t4, 0x18($t3)
/* 02AC */ sh     $t4, 0x8E($sp)
/* 02B0 */ lw     $t5, 0x18($t3)
/* 02B4 */ lh     $v0, 0x10($t3)
/* 02B8 */ subu   $v1, $v0, $t5
/* 02BC */ slti   $at, $v1, 0x14
/* 02C0 */ beqz   $at, .L398
/* 02C4 */ slti   $at, $v1, 0x12
/* 02C8 */ bnel   $at, $zero, .L39C
/* 02CC */ lh     $t4, 0x8E($sp)
/* 02D0 */ lw     $t7, GOT_data($gp)
/* 02D4 */ addiu  $t6, $zero, -0x1
/* 02D8 */ sw     $t6, 0x10($sp)
/* 02DC */ lw     $t7, %lo(data_0)($t7)
/* 02E0 */ sw     $zero, 0x14($sp)
/* 02E4 */ sw     $t3, 0xA4($sp)
/* 02E8 */ lw     $t8, 0x0($t7)
/* 02EC */ or     $a0, $s0, $zero
/* 02F0 */ addiu  $a1, $zero, 0x20
/* 02F4 */ lw     $t9, 0x4($t8)
/* 02F8 */ or     $a2, $zero, $zero
/* 02FC */ addiu  $a3, $zero, 0x1
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x28($sp)
/* 030C */ lwc1   $f12, 0xC($s0)
/* 0310 */ lwc1   $f14, 0x10($s0)
/* 0314 */ lw     $t4, GOT_gDLL_waterfx($gp)
/* 0318 */ lw     $a2, 0x14($s0)
/* 031C */ lui    $a3, 0x41C8
/* 0320 */ lw     $t4, 0x0($t4)
/* 0324 */ lw     $t5, 0x0($t4)
/* 0328 */ lw     $t9, 0x10($t5)  # gDLL_waterfx[3]
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x28($sp)
/* 0338 */ addiu  $a0, $zero, 0x1
/* 033C */ addiu  $a1, $zero, 0xA
/* 0340 */ lw     $t9, GOT_mathRnd($gp)
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ mtc1   $v0, $f4
/* 0350 */ lw     $gp, 0x28($sp)
/* 0354 */ lwc1   $f12, 0xC($s0)
/* 0358 */ cvt.s.w $f6, $f4
/* 035C */ lw     $t7, GOT_gDLL_waterfx($gp)
/* 0360 */ lwc1   $f14, 0x10($s0)
/* 0364 */ lw     $a2, 0x14($s0)
/* 0368 */ lw     $t7, 0x0($t7)
/* 036C */ lh     $a3, 0x0($s0)
/* 0370 */ addiu  $t6, $zero, 0x1
/* 0374 */ sw     $t6, 0x14($sp)
/* 0378 */ swc1   $f6, 0x10($sp)
/* 037C */ lw     $t8, 0x0($t7)
/* 0380 */ lw     $t9, 0x14($t8)  # gDLL_waterfx[4]
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $t3, 0xA4($sp)
/* 0390 */ lw     $gp, 0x28($sp)
/* 0394 */ lh     $v0, 0x10($t3)
.L398:
/* 0398 */ lh     $t4, 0x8E($sp)
.L39C:
/* 039C */ addiu  $t5, $v0, -0x1
/* 03A0 */ lh     $v0, 0x8E($sp)
/* 03A4 */ slt    $at, $t4, $t5
/* 03A8 */ bnez   $at, .L3DC
/* 03AC */ addiu  $v0, $v0, -0x1
/* 03B0 */ lw     $t9, GOT_mathRnd($gp)
/* 03B4 */ addiu  $a0, $zero, 0xA
/* 03B8 */ addiu  $a1, $zero, 0x64
/* 03BC */ jalr   $t9
/* 03C0 */ sw     $t3, 0xA4($sp)
/* 03C4 */ lw     $t3, 0xA4($sp)
/* 03C8 */ lw     $gp, 0x28($sp)
/* 03CC */ addiu  $t6, $zero, 0x1
/* 03D0 */ sb     $v0, 0x1C($t3)
/* 03D4 */ b      .L848
/* 03D8 */ sb     $t6, 0x1E($t3)
.L3DC:
/* 03DC */ sll    $t7, $v0, 16
/* 03E0 */ sra    $t8, $t7, 16
/* 03E4 */ bgez   $t8, .L3F0
/* 03E8 */ sh     $t8, 0x8C($sp)
/* 03EC */ sh     $zero, 0x8C($sp)
.L3F0:
/* 03F0 */ lh     $t9, 0x8E($sp)
/* 03F4 */ or     $a1, $zero, $zero
/* 03F8 */ addiu  $t2, $sp, 0x54
/* 03FC */ addiu  $t4, $t9, 0x1
/* 0400 */ sh     $t4, 0x90($sp)
/* 0404 */ lh     $v0, 0x10($t3)
/* 0408 */ sll    $t5, $t4, 16
/* 040C */ sra    $t6, $t5, 16
/* 0410 */ slt    $at, $t6, $v0
/* 0414 */ bnez   $at, .L424
/* 0418 */ addiu  $t1, $sp, 0x64
/* 041C */ addiu  $t7, $v0, -0x1
/* 0420 */ sh     $t7, 0x90($sp)
.L424:
/* 0424 */ lh     $t8, 0x8E($sp)
/* 0428 */ addiu  $t0, $sp, 0x74
/* 042C */ addiu  $a3, $zero, 0x3
/* 0430 */ addiu  $t9, $t8, 0x2
/* 0434 */ sh     $t9, 0x92($sp)
/* 0438 */ lh     $v0, 0x10($t3)
/* 043C */ sll    $t4, $t9, 16
/* 0440 */ sra    $t5, $t4, 16
/* 0444 */ slt    $at, $t5, $v0
/* 0448 */ bnez   $at, .L454
/* 044C */ addiu  $t6, $v0, -0x1
/* 0450 */ sh     $t6, 0x92($sp)
.L454:
/* 0454 */ lui    $at, 0x3D80
/* 0458 */ mtc1   $at, $f0
/* 045C */ addiu  $a2, $sp, 0x8C
.L460:
/* 0460 */ sll    $t7, $a1, 1
/* 0464 */ addu   $v0, $a2, $t7
/* 0468 */ lh     $t8, 0x0($v0)
/* 046C */ sll    $v1, $a1, 2
/* 0470 */ addiu  $a1, $a1, 0x1
/* 0474 */ multu  $t8, $a3
/* 0478 */ addu   $t8, $t0, $v1
/* 047C */ mflo   $t9
/* 0480 */ sh     $t9, 0x0($v0)
/* 0484 */ lh     $a0, 0x0($v0)
/* 0488 */ lw     $t5, 0xC($t3)
/* 048C */ sll    $t4, $a0, 1
/* 0490 */ addu   $t6, $t5, $t4
/* 0494 */ lh     $t7, 0x0($t6)
/* 0498 */ or     $a0, $t4, $zero
/* 049C */ addu   $t6, $t1, $v1
/* 04A0 */ mtc1   $t7, $f8
/* 04A4 */ nop
/* 04A8 */ cvt.s.w $f10, $f8
/* 04AC */ mul.s  $f16, $f10, $f0
/* 04B0 */ swc1   $f16, 0x0($t8)
/* 04B4 */ lw     $t9, 0xC($t3)
/* 04B8 */ addu   $t4, $t9, $t4
/* 04BC */ lh     $t5, 0x2($t4)
/* 04C0 */ addu   $t4, $t2, $v1
/* 04C4 */ mtc1   $t5, $f18
/* 04C8 */ sll    $t5, $a1, 16
/* 04CC */ sra    $a1, $t5, 16
/* 04D0 */ cvt.s.w $f4, $f18
/* 04D4 */ slti   $at, $a1, 0x4
/* 04D8 */ mul.s  $f6, $f4, $f0
/* 04DC */ swc1   $f6, 0x0($t6)
/* 04E0 */ lw     $t7, 0xC($t3)
/* 04E4 */ addu   $t8, $t7, $a0
/* 04E8 */ lh     $t9, 0x4($t8)
/* 04EC */ mtc1   $t9, $f8
/* 04F0 */ nop
/* 04F4 */ cvt.s.w $f10, $f8
/* 04F8 */ mul.s  $f16, $f10, $f0
/* 04FC */ bnez   $at, .L460
/* 0500 */ swc1   $f16, 0x0($t4)
/* 0504 */ lwc1   $f8, 0x68($sp)
/* 0508 */ lwc1   $f10, 0x64($sp)
/* 050C */ lwc1   $f18, 0x6C($sp)
/* 0510 */ lwc1   $f4, 0x70($sp)
/* 0514 */ sub.s  $f16, $f8, $f10
/* 0518 */ lwc1   $f10, 0x5C($sp)
/* 051C */ lwc1   $f8, 0x74($sp)
/* 0520 */ sub.s  $f6, $f18, $f4
/* 0524 */ swc1   $f16, 0x48($sp)
/* 0528 */ lwc1   $f16, 0x60($sp)
/* 052C */ lwc1   $f4, 0x80($sp)
/* 0530 */ lwc1   $f18, 0x7C($sp)
/* 0534 */ swc1   $f6, 0x44($sp)
/* 0538 */ sub.s  $f2, $f10, $f16
/* 053C */ lwc1   $f6, 0x78($sp)
/* 0540 */ sub.s  $f0, $f18, $f4
/* 0544 */ lwc1   $f4, 0x54($sp)
/* 0548 */ lwc1   $f18, 0x58($sp)
/* 054C */ sub.s  $f14, $f6, $f8
/* 0550 */ mul.s  $f6, $f2, $f2
/* 0554 */ swc1   $f2, 0x3C($sp)
/* 0558 */ sub.s  $f12, $f18, $f4
/* 055C */ mul.s  $f8, $f0, $f0
/* 0560 */ mtc1   $zero, $f18
/* 0564 */ mul.s  $f10, $f12, $f12
/* 0568 */ swc1   $f12, 0x40($sp)
/* 056C */ mul.s  $f16, $f14, $f14
/* 0570 */ add.s  $f0, $f6, $f8
/* 0574 */ c.eq.s $f18, $f0
/* 0578 */ swc1   $f0, 0x4C($sp)
/* 057C */ add.s  $f14, $f10, $f16
/* 0580 */ bc1t   .L65C
/* 0584 */ swc1   $f14, 0x50($sp)
/* 0588 */ div.s  $f6, $f14, $f0
/* 058C */ lw     $at, GOT_ro($gp)
/* 0590 */ swc1   $f0, 0x4C($sp)
/* 0594 */ swc1   $f14, 0x50($sp)
/* 0598 */ lwc1   $f4, %lo(ro_2C)($at)
/* 059C */ c.lt.s $f4, $f6
/* 05A0 */ nop
/* 05A4 */ bc1fl  .L660
/* 05A8 */ mtc1   $zero, $f0
/* 05AC */ lh     $t7, 0x10($t3)
/* 05B0 */ lw     $t8, 0x18($t3)
/* 05B4 */ subu   $t9, $t7, $t8
/* 05B8 */ slti   $at, $t9, 0x15
/* 05BC */ bnel   $at, $zero, .L660
/* 05C0 */ mtc1   $zero, $f0
/* 05C4 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 05C8 */ addiu  $t4, $zero, -0x1
/* 05CC */ sw     $t4, 0x10($sp)
/* 05D0 */ lw     $t5, 0x0($t5)
/* 05D4 */ sw     $zero, 0x14($sp)
/* 05D8 */ sw     $t3, 0xA4($sp)
/* 05DC */ lw     $t6, 0x0($t5)
/* 05E0 */ or     $a0, $s0, $zero
/* 05E4 */ addiu  $a1, $zero, 0x35F
/* 05E8 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 05EC */ or     $a2, $zero, $zero
/* 05F0 */ or     $a3, $zero, $zero
/* 05F4 */ jalr   $t9
/* 05F8 */ nop
/* 05FC */ lw     $gp, 0x28($sp)
/* 0600 */ or     $a0, $zero, $zero
/* 0604 */ addiu  $a1, $zero, 0x2
/* 0608 */ lw     $t9, GOT_mathRnd($gp)
/* 060C */ jalr   $t9
/* 0610 */ nop
/* 0614 */ lw     $gp, 0x28($sp)
/* 0618 */ sw     $zero, 0x10($sp)
/* 061C */ sw     $zero, 0x14($sp)
/* 0620 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0624 */ sw     $zero, 0x18($sp)
/* 0628 */ addiu  $a1, $v0, 0xACB
/* 062C */ lw     $t8, 0x0($t8)
/* 0630 */ andi   $t7, $a1, 0xFFFF
/* 0634 */ or     $a1, $t7, $zero
/* 0638 */ lw     $t4, 0x0($t8)
/* 063C */ or     $a0, $s0, $zero
/* 0640 */ addiu  $a2, $zero, 0x7F
/* 0644 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0648 */ or     $a3, $zero, $zero
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lw     $gp, 0x28($sp)
/* 0658 */ lw     $t3, 0xA4($sp)
.L65C:
/* 065C */ mtc1   $zero, $f0
.L660:
/* 0660 */ lwc1   $f8, 0x44($sp)
/* 0664 */ lwc1   $f10, 0x48($sp)
/* 0668 */ c.le.s $f8, $f0
/* 066C */ nop
/* 0670 */ bc1fl  .L6D4
/* 0674 */ mtc1   $zero, $f8
/* 0678 */ c.le.s $f10, $f0
/* 067C */ nop
/* 0680 */ bc1fl  .L6D4
/* 0684 */ mtc1   $zero, $f8
/* 0688 */ lb     $t5, 0x1D($t3)
/* 068C */ bgtzl  $t5, .L6D4
/* 0690 */ mtc1   $zero, $f8
/* 0694 */ lwc1   $f2, 0x24($s0)
/* 0698 */ lwc1   $f14, 0x28($s0)
/* 069C */ lwc1   $f0, 0x2C($s0)
/* 06A0 */ mul.s  $f16, $f2, $f2
/* 06A4 */ lw     $t9, GOT_sqrtf($gp)
/* 06A8 */ sw     $t3, 0xA4($sp)
/* 06AC */ mul.s  $f18, $f14, $f14
/* 06B0 */ add.s  $f4, $f16, $f18
/* 06B4 */ mul.s  $f6, $f0, $f0
/* 06B8 */ jalr   $t9
/* 06BC */ add.s  $f12, $f6, $f4
/* 06C0 */ lw     $t3, 0xA4($sp)
/* 06C4 */ lw     $gp, 0x28($sp)
/* 06C8 */ addiu  $t6, $zero, 0x1E
/* 06CC */ sb     $t6, 0x1D($t3)
/* 06D0 */ mtc1   $zero, $f8
.L6D4:
/* 06D4 */ lui    $at, 0x3F80
/* 06D8 */ mtc1   $at, $f16
/* 06DC */ cvt.s.w $f10, $f8
/* 06E0 */ lwc1   $f18, 0x7C($sp)
/* 06E4 */ lwc1   $f6, 0x78($sp)
/* 06E8 */ lw     $v0, GOT_D_8008C960($gp)
/* 06EC */ lui    $at, 0x4120
/* 06F0 */ sub.s  $f4, $f18, $f6
/* 06F4 */ mul.s  $f2, $f10, $f16
/* 06F8 */ mtc1   $at, $f12
/* 06FC */ addiu  $v1, $zero, 0x10
/* 0700 */ mul.s  $f8, $f4, $f2
/* 0704 */ add.s  $f10, $f8, $f6
/* 0708 */ swc1   $f10, 0xC($s0)
/* 070C */ lwc1   $f18, 0x68($sp)
/* 0710 */ lwc1   $f16, 0x6C($sp)
/* 0714 */ sub.s  $f4, $f16, $f18
/* 0718 */ mul.s  $f8, $f4, $f2
/* 071C */ add.s  $f6, $f8, $f18
/* 0720 */ swc1   $f6, 0x10($s0)
/* 0724 */ lwc1   $f16, 0x58($sp)
/* 0728 */ lwc1   $f10, 0x5C($sp)
/* 072C */ lwc1   $f6, 0xC($s0)
/* 0730 */ sub.s  $f4, $f10, $f16
/* 0734 */ mul.s  $f8, $f4, $f2
/* 0738 */ add.s  $f18, $f8, $f16
/* 073C */ lwc1   $f8, 0x10($s0)
/* 0740 */ swc1   $f18, 0x14($s0)
/* 0744 */ lwc1   $f10, 0x0($t3)
/* 0748 */ add.s  $f4, $f6, $f10
/* 074C */ lwc1   $f6, 0x14($s0)
/* 0750 */ swc1   $f4, 0xC($s0)
/* 0754 */ lwc1   $f16, 0x4($t3)
/* 0758 */ add.s  $f18, $f8, $f16
/* 075C */ lwc1   $f16, 0x80($s0)
/* 0760 */ lwc1   $f8, 0xC($s0)
/* 0764 */ swc1   $f18, 0x10($s0)
/* 0768 */ lwc1   $f10, 0x8($t3)
/* 076C */ sub.s  $f0, $f8, $f16
/* 0770 */ add.s  $f4, $f6, $f10
/* 0774 */ swc1   $f4, 0x14($s0)
/* 0778 */ lwc1   $f18, 0x0($v0)
/* 077C */ mul.s  $f6, $f0, $f18
/* 0780 */ swc1   $f6, 0x24($s0)
/* 0784 */ lwc1   $f10, 0x0($v0)
/* 0788 */ mul.s  $f4, $f0, $f10
/* 078C */ swc1   $f4, 0x28($s0)
/* 0790 */ lwc1   $f8, 0x0($v0)
/* 0794 */ mul.s  $f16, $f0, $f8
/* 0798 */ swc1   $f16, 0x2C($s0)
/* 079C */ lw     $t7, 0x18($t3)
/* 07A0 */ lw     $t8, 0x9C($sp)
/* 07A4 */ lb     $v0, 0x1D($t3)
/* 07A8 */ addu   $t4, $t7, $t8
/* 07AC */ blez   $v0, .L7C0
/* 07B0 */ sw     $t4, 0x18($t3)
/* 07B4 */ lw     $t9, 0x9C($sp)
/* 07B8 */ subu   $t5, $v0, $t9
/* 07BC */ sb     $t5, 0x1D($t3)
.L7C0:
/* 07C0 */ lwc1   $f18, 0x24($s0)
/* 07C4 */ lwc1   $f6, 0x2C($s0)
/* 07C8 */ lh     $t6, 0x2($s0)
/* 07CC */ mul.s  $f0, $f18, $f12
/* 07D0 */ neg.s  $f10, $f6
/* 07D4 */ lui    $at, 0x447A
/* 07D8 */ mul.s  $f2, $f10, $f12
/* 07DC */ mtc1   $at, $f14
/* 07E0 */ mtc1   $t6, $f4
/* 07E4 */ lh     $t4, 0x4($s0)
/* 07E8 */ lw     $v0, 0x54($s0)
/* 07EC */ cvt.s.w $f8, $f4
/* 07F0 */ mul.s  $f16, $f2, $f14
/* 07F4 */ mtc1   $t4, $f10
/* 07F8 */ addiu  $t4, $zero, 0x1
/* 07FC */ cvt.s.w $f4, $f10
/* 0800 */ sub.s  $f18, $f8, $f16
/* 0804 */ mul.s  $f8, $f0, $f14
/* 0808 */ trunc.w.s $f6, $f18
/* 080C */ sub.s  $f16, $f4, $f8
/* 0810 */ mfc1   $t8, $f6
/* 0814 */ trunc.w.s $f18, $f16
/* 0818 */ sh     $t8, 0x2($s0)
/* 081C */ addiu  $t8, $zero, 0x14
/* 0820 */ mfc1   $t5, $f18
/* 0824 */ beqz   $v0, .L848
/* 0828 */ sh     $t5, 0x4($s0)
/* 082C */ lh     $t6, 0x58($v0)
/* 0830 */ sb     $t8, 0x5F($v0)
/* 0834 */ sb     $t4, 0x60($v0)
/* 0838 */ ori    $t7, $t6, 0x1
/* 083C */ sh     $t7, 0x58($v0)
/* 0840 */ sw     $v1, 0x40($v0)
/* 0844 */ sw     $v1, 0x44($v0)
.L848:
/* 0848 */ lw     $ra, 0x2C($sp)
/* 084C */ lw     $s0, 0x24($sp)
/* 0850 */ addiu  $sp, $sp, 0xB8
/* 0854 */ jr     $ra
/* 0858 */ nop

# export 2
glabel DB_RockFall_update
/* 085C */ sw     $a0, 0x0($sp)
/* 0860 */ jr     $ra
/* 0864 */ nop

# export 3
glabel DB_RockFall_print
/* 0868 */ lui    $gp, 0x0
/* 086C */ ori    $gp, $gp, 0x0
/* 0870 */ nop
/* 0874 */ addiu  $sp, $sp, -0x28
/* 0878 */ sw     $ra, 0x24($sp)
/* 087C */ sw     $gp, 0x20($sp)
/* 0880 */ sw     $a0, 0x28($sp)
/* 0884 */ sw     $a1, 0x2C($sp)
/* 0888 */ sw     $a2, 0x30($sp)
/* 088C */ sw     $a3, 0x34($sp)
/* 0890 */ lb     $t6, 0x3F($sp)
/* 0894 */ lw     $a0, 0x28($sp)
/* 0898 */ beql   $t6, $zero, .L8EC
/* 089C */ lw     $ra, 0x24($sp)
/* 08A0 */ lw     $t9, GOT_shadowMakeProjected($gp)
/* 08A4 */ or     $a1, $zero, $zero
/* 08A8 */ or     $a2, $zero, $zero
/* 08AC */ jalr   $t9
/* 08B0 */ addiu  $a3, $zero, 0x3
/* 08B4 */ lw     $gp, 0x20($sp)
/* 08B8 */ lui    $at, 0x3F80
/* 08BC */ mtc1   $at, $f4
/* 08C0 */ lw     $t9, GOT_objDrawModel($gp)
/* 08C4 */ lw     $t7, 0x38($sp)
/* 08C8 */ lw     $a0, 0x28($sp)
/* 08CC */ lw     $a1, 0x2C($sp)
/* 08D0 */ lw     $a2, 0x30($sp)
/* 08D4 */ lw     $a3, 0x34($sp)
/* 08D8 */ swc1   $f4, 0x14($sp)
/* 08DC */ jalr   $t9
/* 08E0 */ sw     $t7, 0x10($sp)
/* 08E4 */ lw     $gp, 0x20($sp)
/* 08E8 */ lw     $ra, 0x24($sp)
.L8EC:
/* 08EC */ addiu  $sp, $sp, 0x28
/* 08F0 */ jr     $ra
/* 08F4 */ nop

# export 4
glabel DB_RockFall_free
/* 08F8 */ lui    $gp, 0x0
/* 08FC */ ori    $gp, $gp, 0x0
/* 0900 */ nop
/* 0904 */ addiu  $sp, $sp, -0x20
/* 0908 */ sw     $ra, 0x1C($sp)
/* 090C */ sw     $gp, 0x18($sp)
/* 0910 */ sw     $a0, 0x20($sp)
/* 0914 */ sw     $a1, 0x24($sp)
/* 0918 */ lw     $t9, GOT_dllFree($gp)
/* 091C */ lw     $a0, GOT_data($gp)
/* 0920 */ jalr   $t9
/* 0924 */ lw     $a0, %lo(data_0)($a0)
/* 0928 */ lw     $gp, 0x18($sp)
/* 092C */ lw     $a0, 0x20($sp)
/* 0930 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0934 */ lw     $t6, 0x0($t6)
/* 0938 */ lw     $t7, 0x0($t6)
/* 093C */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $gp, 0x18($sp)
/* 094C */ lw     $ra, 0x1C($sp)
/* 0950 */ addiu  $sp, $sp, 0x20
/* 0954 */ jr     $ra
/* 0958 */ nop

# export 5
glabel DB_RockFall_getModelFlags
/* 095C */ sw     $a0, 0x0($sp)
/* 0960 */ addiu  $v0, $zero, 0x2
/* 0964 */ jr     $ra
/* 0968 */ nop

# export 6
glabel DB_RockFall_getStateSize
/* 096C */ sw     $a0, 0x0($sp)
/* 0970 */ sw     $a1, 0x4($sp)
/* 0974 */ addiu  $v0, $zero, 0x20
/* 0978 */ jr     $ra
/* 097C */ nop

dll_rodata
ro_0:
    .asciz " Rock Fall Error Has No Generator Object "
    .balign 4
ro_2C:
    .word 0x3F99999A  # 1.2f

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x000003B1
    .word 0x000003B2
    .word 0x000003B3
    .word 0x000003B4
    .word 0x000003B5
    .word 0x000003B6
data_1C:
    .word 0x00000000
    .word 0x0000FFF9
    .word 0xFFFF0008
    .word 0xFFF1FFFC
    .word 0x0010FFE9
    .word 0xFFF80018
    .word 0xFFE2FFF2
    .word 0x0020FFDA
    .word 0xFFEB0028
    .word 0xFFD2FFE2
    .word 0x0030FFCA
    .word 0xFFD80038
    .word 0xFFC3FFCD
    .word 0x0040FFBB
    .word 0xFFC00049
    .word 0xFFB3FFB1
    .word 0x0051FFAC
    .word 0xFFA10059
    .word 0xFFA4FF90
    .word 0x0061FF9C
    .word 0xFF7D0069
    .word 0xFF94FF69
    .word 0x0071FF8D
    .word 0xFF540079
    .word 0xFF85FF3D
    .word 0x0081FF7D
    .word 0xFF240089
    .word 0xFF76FF0A
    .word 0x0092FF6E
    .word 0xFEEF009A
    .word 0xFF66FED2
    .word 0x00A2FF5E
    .word 0xFEB400AA
    .word 0xFF57FE94
    .word 0x00B2FF4F
    .word 0xFE7300BA
    .word 0xFF47FE50
    .word 0x00C2FF40
    .word 0xFE2C00CA
    .word 0xFF38FE07
    .word 0x00D2FF30
    .word 0xFDE000DB
    .word 0xFF28FDB8
    .word 0x00E3FF21
    .word 0xFD8E00EB
    .word 0xFF19FD63
    .word 0x00F3FF11
    .word 0xFD3600FB
    .word 0xFF09FD08
    .word 0x0103FF02
    .word 0xFCD9010B
    .word 0xFEFAFCA8
    .word 0x0113FEF2
    .word 0xFC75011B
    .word 0xFEEBFC41
    .word 0x0124FEE3
    .word 0xFC0C012C
    .word 0xFEDBFBD5
    .word 0x0134FED3
    .word 0xFB9D013C
    .word 0xFECCFB64
    .word 0x0144FEC4
    .word 0xFB29014C
    .word 0xFEBCFAEC
    .word 0x0154FEB5
    .word 0xFAAE015C
    .word 0xFEADFA6F
    .word 0x0164FEA5
    .word 0xFA2E016D
    .word 0xFE9DF9EC
    .word 0x0175FE96
    .word 0xF9A8017D
    .word 0xFE8EF963
    .word 0x0185FE86
    .word 0xF91C018D
    .word 0xFE7FF8D4
    .word 0x0195FE77
    .word 0xF88B019D
    .word 0xFE6FF840
    .word 0x01A5FE67
    .word 0xF7F401AD
    .word 0xFE60F7A6
    .word 0x01B6FE58
    .word 0xF75701BE
    .word 0xFE50F706
    .word 0x01C6FE49
    .word 0xF6B401CE
    .word 0xFE41F661
    .word 0x01D6FE39
    .word 0xF60C01DE
    .word 0xFE31F5B5
    .word 0x01E6FE2A
    .word 0xF55D01EE
    .word 0xFE22F504
    .word 0x01F6FE1A
    .word 0xF4A901FF
    .word 0xFE12F44D
    .word 0x0207FE0B
    .word 0xF3F0020F
    .word 0xFE03F391
    .word 0x0217FDFB
    .word 0xF330021F
    .word 0xFDF4F2CE
    .word 0x0227FDEC
    .word 0xF26B022F
    .word 0xFDE4F206
    .word 0x0237FDDC
    .word 0xF1A0023F
    .word 0xFDD5F138
    .word 0x0247FDCD
    .word 0xF0CF0250
    .word 0xFDC5F064
    .word 0x0258FDBE
    .word 0xEFF80260
    .word 0xFDB6EF8B
    .word 0x0268FDAE
    .word 0xEF1C0270
    .word 0xFDA6EEAC
    .word 0x0278FD9F
    .word 0xEE3A0280
    .word 0xFD92EDCA
    .word 0x0294FD84
    .word 0xED5902AC
    .word 0xFD4FED15
    .word 0x02C2FD12
    .word 0xECD902DA
    .word 0xFCD5EC9B
    .word 0x02F3FC97
    .word 0xEC5D030B
    .word 0xFC58EC1D
    .word 0x0324FC1A
    .word 0xEBDC033D
    .word 0xFBD9EB9D
    .word 0x0356FB99
    .word 0xEB5C036F
    .word 0xFB58EB1A
    .word 0x0389FB16
    .word 0xEAD803A3
    .word 0xFAD3EA94
    .word 0x03BDFA91
    .word 0xEA4F03D7
    .word 0xFA4DEA0B
    .word 0x03F1FA07
    .word 0xE9C7040C
    .word 0xF9EDE944
    .word 0x0422F9CA
    .word 0xE8C5043E
    .word 0xF9A8E843
    .word 0x045AF985
    .word 0xE7C00476
    .word 0xF960E73C
    .word 0x0494F93D
    .word 0xE6B704B0
    .word 0xF919E630
    .word 0x04CDF8F4
    .word 0xE5A804EA
    .word 0xF8C1E547
    .word 0x051DF898
    .word 0xE51A055C
    .word 0xF86EE4EC
    .word 0x059AF843
    .word 0xE4BE05DA
    .word 0xF819E490
    .word 0x061AF7FC
    .word 0xE40E064F
    .word 0xF7DDE38D
    .word 0x068BF7BC
    .word 0xE30D06C7
    .word 0xF79CE28B
    .word 0x0705F77B
    .word 0xE2080744
    .word 0xF75AE184
    .word 0x0782F739
    .word 0xE0FF07C1
    .word 0xF731E058
    .word 0x07CAF729
    .word 0xDFAF07D2
    .word 0xF722DF05
    .word 0x07DAF71A
    .word 0xDE5A07E2
    .word 0xF712DDAD
    .word 0x07EAF70B
    .word 0xDCFF07F2
    .word 0xF703DC4F
    .word 0x07FAF6FB
    .word 0xDB9E0802
    .word 0xF6F3DAEC
    .word 0x080AF6EC
    .word 0xDA380813
    .word 0xF6E4D982
    .word 0x081BF6DC
    .word 0xD8CB0823
    .word 0xF6D4D813
    .word 0x082BF6CD
    .word 0xD7590833
    .word 0xF6C5D69E
    .word 0x083BF6BD
    .word 0xD5E10843
    .word 0xF6B6D523
    .word 0x084BF6AE
    .word 0xD4640853
    .word 0xF6A6D3A3
    .word 0x085CF69E
    .word 0xD2E00864
    .word 0xF697D21D
    .word 0x086CF68F
    .word 0xD1570874
    .word 0xF687D091
    .word 0x087C0000
data_360:
    .word 0x00000000
    .word 0x0000FFF5
    .word 0x00010013
    .word 0xFFE90002
    .word 0x0026FFDE
    .word 0x00000039
    .word 0xFFD2FFFF
    .word 0x004CFFC7
    .word 0xFFFB0060
    .word 0xFFBBFFF5
    .word 0x0073FFB0
    .word 0xFFEF0086
    .word 0xFFA4FFE6
    .word 0x0099FF99
    .word 0xFFDC00AC
    .word 0xFF8DFFD1
    .word 0x00C0FF82
    .word 0xFFC500D3
    .word 0xFF76FFB7
    .word 0x00E6FF6B
    .word 0xFFA700F9
    .word 0xFF5FFF96
    .word 0x010CFF54
    .word 0xFF840120
    .word 0xFF48FF70
    .word 0x0133FF3D
    .word 0xFF5B0146
    .word 0xFF31FF44
    .word 0x0159FF26
    .word 0xFF2C016D
    .word 0xFF1AFF12
    .word 0x0180FF0F
    .word 0xFEF70193
    .word 0xFF03FEDB
    .word 0x01A6FEF8
    .word 0xFEBD01B9
    .word 0xFEECFE9D
    .word 0x01CDFEE1
    .word 0xFE7C01E0
    .word 0xFED5FE5A
    .word 0x01F3FECA
    .word 0xFE370206
    .word 0xFEBEFE11
    .word 0x0219FEB3
    .word 0xFDEB022D
    .word 0xFEA7FDC3
    .word 0x0240FE9C
    .word 0xFD990253
    .word 0xFE90FD6F
    .word 0x0266FE84
    .word 0xFD420279
    .word 0xFE79FD14
    .word 0x028DFE6D
    .word 0xFCE502A0
    .word 0xFE62FCB5
    .word 0x02B3FE56
    .word 0xFC8302C6
    .word 0xFE4BFC4F
    .word 0x02DAFE3F
    .word 0xFC1A02ED
    .word 0xFE34FBE4
    .word 0x0300FE28
    .word 0xFBAC0313
    .word 0xFE25FB73
    .word 0x031AFE23
    .word 0xFB38031C
    .word 0xFE23FAFC
    .word 0x031CFE23
    .word 0xFABE031D
    .word 0xFE23FA7F
    .word 0x031DFE23
    .word 0xFA3F031D
    .word 0xFE23F9FD
    .word 0x031DFE23
    .word 0xF9B9031D
    .word 0xFE23F974
    .word 0x031DFE23
    .word 0xF92E031D
    .word 0xFE23F8E7
    .word 0x031DFE23
    .word 0xF89D031D
    .word 0xFE23F853
    .word 0x031DFE23
    .word 0xF807031D
    .word 0xFE23F7B9
    .word 0x031DFE23
    .word 0xF76B031D
    .word 0xFE23F71A
    .word 0x031DFE23
    .word 0xF6C8031D
    .word 0xFE23F675
    .word 0x031DFE23
    .word 0xF621031D
    .word 0xFE23F5CB
    .word 0x031DFE23
    .word 0xF573031D
    .word 0xFE23F51A
    .word 0x031DFE23
    .word 0xF4C0031D
    .word 0xFE23F464
    .word 0x031DFE23
    .word 0xF407031D
    .word 0xFE23F3A8
    .word 0x031DFE23
    .word 0xF348031D
    .word 0xFE23F2E6
    .word 0x031DFE23
    .word 0xF283031D
    .word 0xFE23F21F
    .word 0x031DFE23
    .word 0xF1B9031D
    .word 0xFE23F151
    .word 0x031DFE23
    .word 0xF0E8031D
    .word 0xFE23F07E
    .word 0x031DFE23
    .word 0xF013031D
    .word 0xFE23EFA5
    .word 0x031DFE23
    .word 0xEF37031D
    .word 0xFE23EEC7
    .word 0x031DFE23
    .word 0xEE55031D
    .word 0xFE23EDE3
    .word 0x031DFDFE
    .word 0xED970328
    .word 0xFDBFED59
    .word 0x033BFD7A
    .word 0xED170350
    .word 0xFD36ECD1
    .word 0x0365FCEF
    .word 0xEC8C037A
    .word 0xFCA7EC46
    .word 0x0390FC5E
    .word 0xEBFF03A6
    .word 0xFC15EBB7
    .word 0x03BCFBCB
    .word 0xEB6E03D3
    .word 0xFB80EB24
    .word 0x03EAFB35
    .word 0xEADA0400
    .word 0xFAE8EA8E
    .word 0x0418FA9C
    .word 0xEA41042F
    .word 0xFA4DE9F5
    .word 0x0447FA31
    .word 0xE9780461
    .word 0xFA33E90D
    .word 0x04A0FA34
    .word 0xE89E04E5
    .word 0xFA35E82A
    .word 0x0527FA33
    .word 0xE7B6056A
    .word 0xFA32E741
    .word 0x05AEFA34
    .word 0xE6CB05F4
    .word 0xFA35E653
    .word 0x0639FA34
    .word 0xE5DC0680
    .word 0xFA34E561
    .word 0x06C7FA34
    .word 0xE4E7070F
    .word 0xFA34E469
    .word 0x0755FA34
    .word 0xE3D0076C
    .word 0xFA34E334
    .word 0x0774FA34
    .word 0xE2980777
    .word 0xFA34E1FD
    .word 0x0788FA34
    .word 0xE16207A7
    .word 0xFA33E0E5
    .word 0x07BFFA31
    .word 0xE0E307C7
    .word 0xFA2DE0E3
    .word 0x07CAFA29
    .word 0xE0E307CB
    .word 0xFA26E0E2
    .word 0x07CBFA22
    .word 0xE0E307CC
    .word 0xFA1EE0E3
    .word 0x07CCFA1A
    .word 0xE0E307CC
    .word 0xFA16E0E3
    .word 0x07CCFA12
    .word 0xE0E307CC
    .word 0xFA0EE0E3
    .word 0x07CCFA09
    .word 0xE0E307CC
    .word 0xFA05E0E3
    .word 0x07CCFA01
    .word 0xE0E307CC
    .word 0xF9FDE0E3
    .word 0x07CCF9F9
    .word 0xE0E307CC
    .word 0xF9F4E0E2
    .word 0x07CCF9F0
    .word 0xE0E207CC
    .word 0xF9ECE0E2
    .word 0x07CCF9E7
    .word 0xE0E207CC
    .word 0xF9E3E0E2
    .word 0x07CCF9DE
    .word 0xE0E207CC
    .word 0xF9DAE0E2
    .word 0x07CCF9D5
    .word 0xE0E207CC
data_69C:
    .word 0x00000000
    .word 0x00000001
    .word 0x000E000B
    .word 0x0003001B
    .word 0x00160004
    .word 0x00270021
    .word 0x00060031
    .word 0x002C0008
    .word 0x003A0037
    .word 0x00090041
    .word 0x0042000B
    .word 0x0047004D
    .word 0x000D004C
    .word 0x0058000E
    .word 0x004F0063
    .word 0x00100050
    .word 0x006E0012
    .word 0x00500079
    .word 0x0013004F
    .word 0x00840015
    .word 0x004C0090
    .word 0x00160048
    .word 0x009B0018
    .word 0x004300A6
    .word 0x001A003C
    .word 0x00B1001B
    .word 0x003300BC
    .word 0x001D0029
    .word 0x00C7001F
    .word 0x001E00D2
    .word 0x00200011
    .word 0x00DD0022
    .word 0x000300E8
    .word 0x0024FFF4
    .word 0x00F30025
    .word 0xFFE300FE
    .word 0x0027FFD0
    .word 0x01090029
    .word 0xFFBC0114
    .word 0x002AFFA7
    .word 0x0120002C
    .word 0xFF90012B
    .word 0x002DFF78
    .word 0x0136002F
    .word 0xFF5E0141
    .word 0x0031FF43
    .word 0x014C0032
    .word 0xFF260157
    .word 0x0034FF08
    .word 0x01620036
    .word 0xFEE9016D
    .word 0x0037FEC8
    .word 0x01780039
    .word 0xFEA50183
    .word 0x003BFE81
    .word 0x018E003C
    .word 0xFE5C0199
    .word 0x003EFE35
    .word 0x01A4003F
    .word 0xFE0D01B0
    .word 0x0041FDE4
    .word 0x01BB0043
    .word 0xFDB901C6
    .word 0x0043FD8C
    .word 0x01C90044
    .word 0xFD5E01CB
    .word 0x0044FD2F
    .word 0x01CB0044
    .word 0xFCFE01CB
    .word 0x0044FCCC
    .word 0x01CB0044
    .word 0xFC9801CB
    .word 0x0044FC63
    .word 0x01CB0044
    .word 0xFC2C01CB
    .word 0x0047FBF9
    .word 0x01D9004C
    .word 0xFBC401EB
    .word 0x0050FB8C
    .word 0x01FA0055
    .word 0xFB53020B
    .word 0x005AFB1A
    .word 0x021E005F
    .word 0xFADE022F
    .word 0x0064FAA1
    .word 0x02400069
    .word 0xFA640254
    .word 0x006EFA24
    .word 0x02650074
    .word 0xF9E3027A
    .word 0x0079F9A1
    .word 0x028D007F
    .word 0xF95E02A2
    .word 0x0084F919
    .word 0x02B7008A
    .word 0xF8D302CC
    .word 0x0090F88B
    .word 0x02E00096
    .word 0xF84202F7
    .word 0x009CF7F8
    .word 0x030D00A2
    .word 0xF7AC0324
    .word 0x00A9F75F
    .word 0x033B00AF
    .word 0xF7110352
    .word 0x00B5F6CA
    .word 0x037400BB
    .word 0xF6820399
    .word 0x00C1F639
    .word 0x03BF00C7
    .word 0xF5ED03E4
    .word 0x00CDF5A1
    .word 0x040C00D4
    .word 0xF5540434
    .word 0x00DAF505
    .word 0x045D00E1
    .word 0xF4B60488
    .word 0x00E7F464
    .word 0x04B300EE
    .word 0xF41104DC
    .word 0x00F4F3BE
    .word 0x050700FB
    .word 0xF3690535
    .word 0x0102F313
    .word 0x05620105
    .word 0xF2AC0571
    .word 0x0106F243
    .word 0x05760106
    .word 0xF1D80577
    .word 0x0106F16C
    .word 0x05780106
    .word 0xF0FF0578
    .word 0x0106F090
    .word 0x05780106
    .word 0xF0200578
    .word 0x0106EFAF
    .word 0x05780106
    .word 0xEF3C0578
    .word 0x0106EEC7
    .word 0x05780106
    .word 0xEE510578
    .word 0x0102EDE3
    .word 0x058F00FA
    .word 0xED7905BA
    .word 0x00EFED15
    .word 0x05F000E3
    .word 0xECAF0627
    .word 0x00D7EC47
    .word 0x065F00CB
    .word 0xEBDD0697
    .word 0x00BFEB74
    .word 0x06D100B2
    .word 0xEB08070C
    .word 0x00A6EA9E
    .word 0x074A00A0
    .word 0xEA430792
    .word 0x009DE9E5
    .word 0x07DD009B
    .word 0xE9870828
    .word 0x0099E926
    .word 0x08730098
    .word 0xE8C608C2
    .word 0x0096E864
    .word 0x09100093
    .word 0xE81D095F
    .word 0x008BE81D
    .word 0x09730082
    .word 0xE81A097C
    .word 0x0078E81C
    .word 0x097F006E
    .word 0xE81B0982
    .word 0x0064E81B
    .word 0x0984005B
    .word 0xE81A0985
    .word 0x0051E81A
    .word 0x09870047
    .word 0xE8190989
    .word 0x003CE817
    .word 0x098A0032
    .word 0xE817098C
    .word 0x0027E816
    .word 0x098E001C
    .word 0xE8170990
    .word 0x0012E817
    .word 0x09910008
    .word 0xE8160993
    .word 0xFFFFE816
    .word 0x0995FFF4
    .word 0xE8150996
    .word 0xFFE9E813
    .word 0x0998FFDE
    .word 0xE814099A
    .word 0xFFD2E813
    .word 0x099CFFC6
    .word 0xE813099E
    .word 0xFFBAE812
    .word 0x09A0FFAE
    .word 0xE81209A2
    .word 0xFFA2E811
    .word 0x09A40000
data_9BC:
    .word 0x00000000
    .word 0x00000004
    .word 0x00090021
    .word 0x00090012
    .word 0x0042000E
    .word 0x00180063
    .word 0x0013001E
    .word 0x00840018
    .word 0x002200A6
    .word 0x001D0024
    .word 0x00C70022
    .word 0x002600E8
    .word 0x00270025
    .word 0x0109002C
    .word 0x0024012B
    .word 0x00310020
    .word 0x014C0036
    .word 0x001C016D
    .word 0x003B0016
    .word 0x018E0040
    .word 0x000E01B0
    .word 0x00450005
    .word 0x01D1004A
    .word 0xFFFC01F2
    .word 0x004FFFF0
    .word 0x02130053
    .word 0xFFE30234
    .word 0x0058FFD4
    .word 0x0256005D
    .word 0xFFC40277
    .word 0x0062FFB2
    .word 0x02980067
    .word 0xFF9F02B9
    .word 0x006CFF8B
    .word 0x02DB0071
    .word 0xFF7502FC
    .word 0x0076FF5D
    .word 0x031D007B
    .word 0xFF44033E
    .word 0x0080FF2A
    .word 0x03600085
    .word 0xFF0F0381
    .word 0x008AFEF1
    .word 0x03A2008F
    .word 0xFED303C3
    .word 0x0094FEB3
    .word 0x03E50099
    .word 0xFE910406
    .word 0x009EFE6F
    .word 0x042700A2
    .word 0xFE4A0448
    .word 0x00A7FE24
    .word 0x046900AC
    .word 0xFDFD048B
    .word 0x00B1FDD5
    .word 0x04AC00B6
    .word 0xFDAB04CD
    .word 0x00BBFD7F
    .word 0x04EE00C0
    .word 0xFD520510
    .word 0x00C5FD24
    .word 0x053100CA
    .word 0xFCF40552
    .word 0x00CCFCC3
    .word 0x055D00CC
    .word 0xFC900561
    .word 0x00CCFC5C
    .word 0x056200CC
    .word 0xFC260563
    .word 0x00CCFBEF
    .word 0x056300CC
    .word 0xFBB70563
    .word 0x00CCFB7D
    .word 0x056300CC
    .word 0xFB410563
    .word 0x00CCFB04
    .word 0x056300CC
    .word 0xFAC60563
    .word 0x00CCFA87
    .word 0x056300CC
    .word 0xFA450563
    .word 0x00CCFA03
    .word 0x056300CC
    .word 0xF9BF0563
    .word 0x00CCF979
    .word 0x056300CC
    .word 0xF9330563
    .word 0x00CCF8EA
    .word 0x056300CC
    .word 0xF8A00563
    .word 0x00CCF855
    .word 0x056300CC
    .word 0xF8090563
    .word 0x00CCF7BB
    .word 0x056300CC
    .word 0xF76B0563
    .word 0x00CCF71A
    .word 0x056300CC
    .word 0xF6C80563
    .word 0x00CCF674
    .word 0x056300CC
    .word 0xF61F0563
    .word 0x00CCF5C8
    .word 0x056300CC
    .word 0xF5700563
    .word 0x00CCF516
    .word 0x056300CC
    .word 0xF4BB0563
    .word 0x00CCF45F
    .word 0x056300CC
    .word 0xF4010563
    .word 0x00CCF3A1
    .word 0x056300CC
    .word 0xF3400563
    .word 0x00CCF2DE
    .word 0x056300CC
    .word 0xF27B0563
    .word 0x00CCF215
    .word 0x056300CC
    .word 0xF1AF0563
    .word 0x00CCF147
    .word 0x056300CC
    .word 0xF0DD0563
    .word 0x00CCF073
    .word 0x056300CC
    .word 0xF0060563
    .word 0x00CCEF98
    .word 0x056300CC
    .word 0xEF290563
    .word 0x00CCEEB9
    .word 0x056300CC
    .word 0xEE470563
    .word 0x00C6EDE1
    .word 0x058400BF
    .word 0xED7905AE
    .word 0x00B4ED18
    .word 0x05E200A9
    .word 0xECB40617
    .word 0x009DEC50
    .word 0x064E0091
    .word 0xEBEA0685
    .word 0x0085EB83
    .word 0x06BD0079
    .word 0xEB1B06F5
    .word 0x006DEAB7
    .word 0x07350068
    .word 0xEA5E077C
    .word 0x0065EA03
    .word 0x07C40063
    .word 0xE9A5080C
    .word 0x0061E949
    .word 0x0858005F
    .word 0xE8EB08A3
    .word 0x005EE88C
    .word 0x08EF005C
    .word 0xE82B093A
    .word 0x0056E819
    .word 0x0954004D
    .word 0xE81A095E
    .word 0x0044E819
    .word 0x0961003B
    .word 0xE8190963
    .word 0x0032E818
    .word 0x09650029
    .word 0xE8180966
    .word 0x0020E818
    .word 0x09680017
    .word 0xE816096A
    .word 0x000EE815
    .word 0x096B0004
    .word 0xE816096D
    .word 0xFFFBE816
    .word 0x096EFFF2
    .word 0xE8140970
    .word 0xFFE8E815
    .word 0x0971FFDD
    .word 0xE8140973
    .word 0xFFD2E812
    .word 0x0975FFC7
    .word 0xE8130977
    .word 0xFFBCE813
    .word 0x0979FFB0
    .word 0xE812097B
    .word 0xFFA5E812
    .word 0x097DFF99
    .word 0xE811097F
    .word 0xFF8EE810
    .word 0x0980FF82
    .word 0xE8100982
    .word 0xFF76E80F
    .word 0x09840000
data_CB8:
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFF0000
    .word 0x0000FFFC
    .word 0x00000000
    .word 0xFFF80000
    .word 0x0000FFF2
    .word 0x00000000
    .word 0xFFEB0000
    .word 0x0000FFE2
    .word 0x00000000
    .word 0xFFD80000
    .word 0x0000FFCD
    .word 0x00000000
    .word 0xFFC00000
    .word 0x0000FFB1
    .word 0x00000000
    .word 0xFFA10000
    .word 0x0000FF90
    .word 0x00000000
    .word 0xFF7D0000
    .word 0x0000FF69
    .word 0x00000000
    .word 0xFF540000
    .word 0x0000FF3D
    .word 0x00000000
    .word 0xFF240000
    .word 0x0000FF0A
    .word 0x00000000
    .word 0xFEEF0000
    .word 0x0000FED2
    .word 0x00000000
    .word 0xFEB40000
    .word 0x0000FE94
    .word 0x00000000
    .word 0xFE730000
    .word 0x0000FE50
    .word 0x00000000
    .word 0xFE2C0000
    .word 0x0000FE07
    .word 0x00000000
    .word 0xFDE00000
    .word 0x0000FDB8
    .word 0x00000000
    .word 0xFD8E0000
    .word 0x0000FD63
    .word 0x00000000
    .word 0xFD360000
    .word 0x0000FD08
    .word 0x00000000
    .word 0xFCD90000
    .word 0x0000FCA8
    .word 0x00000000
    .word 0xFC750000
    .word 0x0000FC41
    .word 0x00000000
    .word 0xFC0C0000
    .word 0x0000FBD5
    .word 0x00000000
    .word 0xFB9D0000
    .word 0x0000FB64
    .word 0x00000000
    .word 0xFB290000
    .word 0x0000FAEC
    .word 0x00000000
    .word 0xFAAE0000
    .word 0x0000FA6F
    .word 0x00000000
    .word 0xFA2E0000
    .word 0x0000F9EC
    .word 0x00000000
    .word 0xF9A80000
    .word 0x0000F963
    .word 0x00000000
    .word 0xF91C0000
    .word 0x0000F8D4
    .word 0x00000000
    .word 0xF88B0000
    .word 0x0000F840
    .word 0x00000000
    .word 0xF7F40000
    .word 0x0000F7A6
    .word 0x00000000
    .word 0xF7570000
    .word 0x0000F706
    .word 0x00000000
    .word 0xF6B40000
    .word 0x0000F661
    .word 0x00000000
    .word 0xF60C0000
    .word 0x0000F5B5
    .word 0x00000000
    .word 0xF55D0000
    .word 0x0000F504
    .word 0x00000000
    .word 0xF4A90000
    .word 0x0000F44D
    .word 0x00000000
    .word 0xF3F00000
    .word 0x0000F391
    .word 0x00000000
    .word 0xF3300000
    .word 0x0000F2CE
    .word 0x00000000
    .word 0xF26B0000
    .word 0x0000F206
    .word 0x00000000
    .word 0xF1A00000
    .word 0x0000F138
    .word 0x00000000
    .word 0xF0CF0000
    .word 0x0000F064
    .word 0x00000000
    .word 0xEFF80000
    .word 0x0000EF8B
    .word 0x00000000
    .word 0xEF1C0000
    .word 0x0000EEAC
    .word 0x00000000
    .word 0xEE3A0000
    .word 0x0000EDC7
    .word 0x00000000
    .word 0xED520000
    .word 0x0000ECDC
    .word 0x00000000
    .word 0xEC650000
    .word 0x0000EBEC
    .word 0x00000000
    .word 0xEB710000
    .word 0x0000EAF5
    .word 0x0000FFFD
    .word 0xEA83FFF0
    .word 0xFFF1EA28
    .word 0xFFB6FFE4
    .word 0xE9C5FF76
    .word 0xFFD7E960
    .word 0xFF36FFCA
    .word 0xE8FAFEF6
    .word 0xFFBCE894
    .word 0xFEB3FFAF
    .word 0xE82BFE70
    .word 0xFFA1E7C1
    .word 0xFE2EFF93
    .word 0xE758FDE8
    .word 0xFF85E6EC
    .word 0xFDA4FF76
    .word 0xE680FD5E
    .word 0xFF68E612
    .word 0xFD18FF63
    .word 0xE584FD00
    .word 0xFF62E4F4
    .word 0xFCF8FF61
    .word 0xE462FCF6
    .word 0xFF61E3CF
    .word 0xFCF5FF61
    .word 0xE33BFCF5
    .word 0xFF61E2A5
    .word 0xFCF5FF61
    .word 0xE20EFCF5
    .word 0xFF61E175
    .word 0xFCF5FF61
    .word 0xE0DBFCF5
    .word 0xFF61E040
    .word 0xFCF5FF61
    .word 0xDFA3FCF5
    .word 0xFF61DF04
    .word 0xFCF5FF61
    .word 0xDE64FCF5
    .word 0xFF61DDC3
    .word 0xFCF5FF61
    .word 0xDD20FCF5
    .word 0xFF5EDCD7
    .word 0xFCF5FF58
    .word 0xDCD8FCF6
    .word 0xFF51DCD6
    .word 0xFCF7FF49
    .word 0xDCD6FCF8
    .word 0xFF41DCD6
    .word 0xFCF9FF39
    .word 0xDCD7FCFA
    .word 0xFF31DCD5
    .word 0xFCFBFF29
    .word 0xDCD5FCFD
    .word 0xFF21DCD6
    .word 0xFCFEFF19
    .word 0xDCD6FCFF
    .word 0xFF10DCD4
    .word 0xFD00FF08
    .word 0xDCD5FD01
    .word 0xFEFFDCD5
    .word 0xFD02FEF7
    .word 0xDCD3FD04
    .word 0xFEEEDCD3
    .word 0xFD05FEE5
    .word 0xDCD4FD06
    .word 0xFEDDDCD2
    .word 0xFD07FED4
    .word 0xDCD4FD09
    .word 0xFECBDCD3
    .word 0xFD0AFEC2
    .word 0xDCD2FD0B
    .word 0xFEB9DCD1
    .word 0xFD0DFEB0
    .word 0xDCD3FD0E
    .word 0xFEA6DCD2
    .word 0xFD0F0000
data_FF0:
    .word 0x00000000
    .word 0x00000000
    .word 0x0003FFF8
    .word 0x00000005
    .word 0xFFF00000
    .word 0x0005FFE8
    .word 0x00000004
    .word 0xFFE00000
    .word 0x0002FFD8
    .word 0x0000FFFF
    .word 0xFFD00000
    .word 0xFFFAFFC8
    .word 0x0000FFF3
    .word 0xFFC00000
    .word 0xFFEBFFB8
    .word 0x0000FFE1
    .word 0xFFB00000
    .word 0xFFD6FFA8
    .word 0x0000FFCA
    .word 0xFFA00000
    .word 0xFFBCFF98
    .word 0x0000FFAC
    .word 0xFF900000
    .word 0xFF9CFF88
    .word 0x0000FF89
    .word 0xFF800000
    .word 0xFF76FF78
    .word 0x0000FF61
    .word 0xFF700000
    .word 0xFF4AFF68
    .word 0x0000FF32
    .word 0xFF600000
    .word 0xFF19FF58
    .word 0x0000FEFE
    .word 0xFF500000
    .word 0xFEE1FF48
    .word 0x0000FEC4
    .word 0xFF400000
    .word 0xFEA4FF38
    .word 0x0000FE84
    .word 0xFF300000
    .word 0xFE62FF28
    .word 0x0000FE3E
    .word 0xFF200000
    .word 0xFE19FF18
    .word 0x0000FDF3
    .word 0xFF100000
    .word 0xFDCBFF08
    .word 0x0000FDA2
    .word 0xFF000000
    .word 0xFD77FEF8
    .word 0x0000FD4B
    .word 0xFEF00000
    .word 0xFD1DFEE8
    .word 0x0000FCEE
    .word 0xFEE00000
    .word 0xFCBEFED8
    .word 0x0000FC8C
    .word 0xFED00000
    .word 0xFC58FEC8
    .word 0x0000FC24
    .word 0xFEC00000
    .word 0xFBEDFEB8
    .word 0x0000FBB6
    .word 0xFEB40000
    .word 0xFB7DFEB2
    .word 0x0000FB42
    .word 0xFEB10000
    .word 0xFB06FEB1
    .word 0x0000FAC9
    .word 0xFEB10000
    .word 0xFA8AFEB1
    .word 0x0000FA49
    .word 0xFEB10000
    .word 0xFA08FEB1
    .word 0x0000F9C4
    .word 0xFEB10000
    .word 0xF980FEB1
    .word 0x0000F93A
    .word 0xFEB10000
    .word 0xF8F2FEB1
    .word 0x0000F8A9
    .word 0xFEB10000
    .word 0xF85FFEB1
    .word 0x0000F813
    .word 0xFEB10000
    .word 0xF7C6FEB1
    .word 0x0000F777
    .word 0xFEB10000
    .word 0xF727FEB1
    .word 0x0000F6D5
    .word 0xFEB10000
    .word 0xF682FEB1
    .word 0x0000F62E
    .word 0xFEB10000
    .word 0xF5D8FEB1
    .word 0x0000F580
    .word 0xFEB10000
    .word 0xF528FEB1
    .word 0x0000F4CD
    .word 0xFEB10000
    .word 0xF472FEB1
    .word 0x0000F415
    .word 0xFEB10000
    .word 0xF3B6FEB1
    .word 0x0000F356
    .word 0xFEB10000
    .word 0xF2F5FEB1
    .word 0x0000F292
    .word 0xFEB10000
    .word 0xF22DFEB1
    .word 0x0000F1C8
    .word 0xFEB10000
    .word 0xF160FEB1
    .word 0x0000F0F8
    .word 0xFEB10000
    .word 0xF08EFEB1
    .word 0x0000F022
    .word 0xFEB10000
    .word 0xEFB5FEB1
    .word 0x0000EF47
    .word 0xFEB10000
    .word 0xEED7FEB1
    .word 0x0000EE66
    .word 0xFEB10000
    .word 0xEDF3FEB1
    .word 0x0000ED7F
    .word 0xFEB10000
    .word 0xED09FEB1
    .word 0x0000EC92
    .word 0xFEB10000
    .word 0xEC1AFEB1
    .word 0x0000EBA0
    .word 0xFEB10000
    .word 0xEB24FEB1
    .word 0x0000EAA8
    .word 0xFEB10000
    .word 0xEA29FEB1
    .word 0x0000E9AA
    .word 0xFEB10000
    .word 0xE929FEB1
    .word 0x0000E8A6
    .word 0xFEB1FFF4
    .word 0xE849FE76
    .word 0xFFE6E7DE
    .word 0xFE31FFD8
    .word 0xE770FDEA
    .word 0xFFC9E700
    .word 0xFDA2FFBA
    .word 0xE68EFD5A
    .word 0xFFABE61C
    .word 0xFD10FFA4
    .word 0xE58FFCEC
    .word 0xFFA1E501
    .word 0xFCE0FFA0
    .word 0xE472FCD9
    .word 0xFFA0E3E1
    .word 0xFCD6FF9F
    .word 0xE34EFCD5
    .word 0xFF9FE2BA
    .word 0xFCD4FF9F
    .word 0xE225FCD4
    .word 0xFF9FE18E
    .word 0xFCD3FF9F
    .word 0xE0F6FCD3
    .word 0xFF9FE05D
    .word 0xFCD3FF9F
    .word 0xDFC2FCD3
    .word 0xFF9FDF25
    .word 0xFCD3FF9F
    .word 0xDE87FCD3
    .word 0xFF9FDDE8
    .word 0xFCD3FF9F
    .word 0xDD47FCD3
    .word 0xFF9DDCD9
    .word 0xFCD4FF98
    .word 0xDCDAFCD4
    .word 0xFF90DCDA
    .word 0xFCD5FF89
    .word 0xDCDAFCD6
    .word 0xFF82DCD8
    .word 0xFCD7FF7B
    .word 0xDCD8FCD8
    .word 0xFF74DCD9
    .word 0xFCD9FF6D
    .word 0xDCD9FCDA
    .word 0xFF65DCD7
    .word 0xFCDCFF5D
    .word 0xDCD8FCDD
    .word 0xFF55DCD8
    .word 0xFCDEFF4D
    .word 0xDCD6FCDF
    .word 0xFF44DCD6
    .word 0xFCE0FF3C
    .word 0xDCD6FCE1
    .word 0xFF33DCD7
    .word 0xFCE3FF2B
    .word 0xDCD5FCE4
    .word 0xFF22DCD6
    .word 0xFCE5FF19
    .word 0xDCD6FCE6
    .word 0xFF10DCD6
    .word 0xFCE8FF07
    .word 0xDCD4FCE9
    .word 0xFEFEDCD5
    .word 0xFCEAFEF5
    .word 0xDCD5FCEB
    .word 0xFEECDCD3
    .word 0xFCEDFEE3
    .word 0xDCD4FCEE
data_1338:
    .word 0x00000000
    .word 0x00000000
    .word 0x000E0000
    .word 0x0000001B
    .word 0x00000000
    .word 0x00270000
    .word 0x00000031
    .word 0x00000000
    .word 0x003A0000
    .word 0x00000041
    .word 0x00000000
    .word 0x00470000
    .word 0x0000004C
    .word 0x00000000
    .word 0x004F0000
    .word 0x00000050
    .word 0x00000000
    .word 0x00500000
    .word 0x0000004F
    .word 0x00000000
    .word 0x004C0000
    .word 0x00000048
    .word 0x00000000
    .word 0x00430000
    .word 0x0000003C
    .word 0x00000000
    .word 0x00330000
    .word 0x00000029
    .word 0x00000000
    .word 0x001E0000
    .word 0x00000011
    .word 0x00000000
    .word 0x00030000
    .word 0x0000FFF4
    .word 0x00000000
    .word 0xFFE30000
    .word 0x0000FFD0
    .word 0x00000000
    .word 0xFFBC0000
    .word 0x0000FFA7
    .word 0x00000000
    .word 0xFF900000
    .word 0x0000FF78
    .word 0x00000000
    .word 0xFF5E0000
    .word 0x0000FF43
    .word 0x00000000
    .word 0xFF260000
    .word 0x0000FF08
    .word 0x00000000
    .word 0xFEE90000
    .word 0x0000FEC8
    .word 0x00000000
    .word 0xFEA50000
    .word 0x0000FE81
    .word 0x00000000
    .word 0xFE5C0000
    .word 0x0000FE35
    .word 0x00000000
    .word 0xFE0D0000
    .word 0x0000FDE4
    .word 0x00000000
    .word 0xFDB90000
    .word 0x0000FD8C
    .word 0x00000000
    .word 0xFD5E0000
    .word 0x0000FD2F
    .word 0x00000000
    .word 0xFCFE0000
    .word 0x0000FCCC
    .word 0x00000000
    .word 0xFC980000
    .word 0x0000FC63
    .word 0x00000000
    .word 0xFC2C0000
    .word 0x0000FBF4
    .word 0x00000000
    .word 0xFBBB0000
    .word 0x0000FB80
    .word 0x00000000
    .word 0xFB440000
    .word 0x0000FB06
    .word 0x00000000
    .word 0xFAC70000
    .word 0x0000FA86
    .word 0x00000000
    .word 0xFA440000
    .word 0x0000FA01
    .word 0x00000000
    .word 0xF9BC0000
    .word 0x0000F975
    .word 0x00000002
    .word 0xF92EFFFE
    .word 0x0006F8E5
    .word 0xFFFA0008
    .word 0xF89AFFF9
    .word 0x000CF84E
    .word 0xFFF6000F
    .word 0xF801FFF3
    .word 0x0013F7B2
    .word 0xFFEF0016
    .word 0xF761FFEC
    .word 0x001AF710
    .word 0xFFE9001D
    .word 0xF6BDFFE6
    .word 0x0022F668
    .word 0xFFE20024
    .word 0xF612FFE0
    .word 0x002AF5BB
    .word 0xFFDB002C
    .word 0xF561FFD9
    .word 0x0031F507
    .word 0xFFD40033
    .word 0xF4ABFFD2
    .word 0x0038F44E
    .word 0xFFCE003C
    .word 0xF3EFFFCA
    .word 0x0041F38F
    .word 0xFFC60045
    .word 0xF32EFFC2
    .word 0x0049F2CB
    .word 0xFFBF004F
    .word 0xF267FFBA
    .word 0x0052F201
    .word 0xFFB70057
    .word 0xF199FFB3
    .word 0x005BF131
    .word 0xFFAF0061
    .word 0xF0C7FFA9
    .word 0x0064F05B
    .word 0xFFA60069
    .word 0xEFEEFFA2
    .word 0x006EEF7F
    .word 0xFF9E0073
    .word 0xEF0FFF99
    .word 0x0078EE9E
    .word 0xFF950081
    .word 0xEE2DFF8C
    .word 0x0094EDBE
    .word 0xFF7C00A7
    .word 0xED4CFF6A
    .word 0x00BBECD8
    .word 0xFF5800CF
    .word 0xEC63FF46
    .word 0x00E2EBED
    .word 0xFF3500F5
    .word 0xEB75FF24
    .word 0x0102EAFA
    .word 0xFF180111
    .word 0xEA7EFF09
    .word 0x0121EA00
    .word 0xFEFA0131
    .word 0xE981FEEB
    .word 0x0140E901
    .word 0xFEDD0150
    .word 0xE87FFECE
    .word 0x0158E7FA
    .word 0xFEC60161
    .word 0xE773FEBE
    .word 0x016CE6EC
    .word 0xFEB30176
    .word 0xE663FEAA
    .word 0x0181E5D8
    .word 0xFEA0018B
    .word 0xE54CFE96
    .word 0x0194E4BF
    .word 0xFE8E019E
    .word 0xE430FE84
    .word 0x01A8E39F
    .word 0xFE7A01B4
    .word 0xE30EFE70
    .word 0x01B8E27A
    .word 0xFE6C01B9
    .word 0xE1E4FE6B
    .word 0x01BAE14D
    .word 0xFE6A01BA
    .word 0xE0B4FE6A
    .word 0x01BAE01B
    .word 0xFE6A01B4
    .word 0xDFFCFE6B
    .word 0x01ADDFFC
    .word 0xFE6A01AA
    .word 0xDFFCFE65
    .word 0x01A6DFFA
    .word 0xFE6001A3
    .word 0xDFFCFE5F
    .word 0x01A0DFFA
    .word 0xFE5F01A0
    .word 0xDFFBFE5D
    .word 0x019EDFFC
    .word 0xFE5C019E
    .word 0xDFFAFE5A
    .word 0x019CDFFB
    .word 0xFE5A019D
    .word 0xDFFAFE57
    .word 0x019BDFFA
    .word 0xFE560199
    .word 0xDFFBFE56
    .word 0x0198DFFB
    .word 0xFE540196
    .word 0xDFFBFE54
    .word 0x0197DFFB
    .word 0xFE500195
    .word 0xDFFAFE4F
    .word 0x0192DFFB
    .word 0xFE4F0191
    .word 0xDFFBFE4D
    .word 0x018FDFFB
    .word 0xFE4C018E
    .word 0xDFF9FE4A
    .word 0x018EDFFB
    .word 0xFE470000
data_1688:
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFF0000
    .word 0x0000FFFC
    .word 0x00000000
    .word 0xFFF80000
    .word 0x0000FFF2
    .word 0x00000000
    .word 0xFFEB0000
    .word 0x0000FFE2
    .word 0x00000000
    .word 0xFFD80000
    .word 0x0000FFCD
    .word 0x00000000
    .word 0xFFC00000
    .word 0x0000FFB1
    .word 0x00000000
    .word 0xFFA10000
    .word 0x0000FF90
    .word 0x00000000
    .word 0xFF7D0000
    .word 0x0000FF69
    .word 0x00000000
    .word 0xFF540000
    .word 0x0000FF3D
    .word 0x00000000
    .word 0xFF240000
    .word 0x0000FF0A
    .word 0x00000000
    .word 0xFEEF0000
    .word 0x0000FED2
    .word 0x00000000
    .word 0xFEB40000
    .word 0x0000FE94
    .word 0x00000000
    .word 0xFE730000
    .word 0x0000FE50
    .word 0x00000000
    .word 0xFE2C0000
    .word 0x0000FE07
    .word 0x00000000
    .word 0xFDE00000
    .word 0x0000FDB8
    .word 0x00000000
    .word 0xFD8E0000
    .word 0x0000FD63
    .word 0x00000000
    .word 0xFD360000
    .word 0x0000FD08
    .word 0x00000000
    .word 0xFCD90000
    .word 0x0000FCA8
    .word 0x00000000
    .word 0xFC750000
    .word 0x0000FC41
    .word 0x00000000
    .word 0xFC0C0000
    .word 0x0000FBD5
    .word 0x00000000
    .word 0xFB9D0000
    .word 0x0000FB64
    .word 0x00000000
    .word 0xFB290000
    .word 0x0000FAEC
    .word 0x00000000
    .word 0xFAAE0000
    .word 0x0000FA6F
    .word 0x00000000
    .word 0xFA2E0000
    .word 0x0000F9EC
    .word 0x00000000
    .word 0xF9A80000
    .word 0x0000F963
    .word 0x00000003
    .word 0xF91DFFFE
    .word 0x0007F8D5
    .word 0xFFFA0009
    .word 0xF88CFFF8
    .word 0x000DF841
    .word 0xFFF4000F
    .word 0xF7F5FFF3
    .word 0x0014F7A7
    .word 0xFFEE0017
    .word 0xF758FFEC
    .word 0x001BF708
    .word 0xFFE8001D
    .word 0xF6B5FFE6
    .word 0x0021F662
    .word 0xFFE20026
    .word 0xF60EFFDE
    .word 0x0028F5B7
    .word 0xFFDC002E
    .word 0xF560FFD7
    .word 0x0030F506
    .word 0xFFD50034
    .word 0xF4ACFFD1
    .word 0x0039F450
    .word 0xFFCD003B
    .word 0xF3F2FFCB
    .word 0x0040F394
    .word 0xFFC60045
    .word 0xF333FFC3
    .word 0x0049F2D2
    .word 0xFFBF004D
    .word 0xF26EFFBB
    .word 0x0053F20A
    .word 0xFFB60056
    .word 0xF1A4FFB4
    .word 0x005BF13C
    .word 0xFFAF005F
    .word 0xF0D3FFAB
    .word 0x0065F069
    .word 0xFFA60068
    .word 0xEFFDFFA3
    .word 0x006EEF90
    .word 0xFF9D0072
    .word 0xEF21FF9A
    .word 0x0077EEB1
    .word 0xFF96007E
    .word 0xEE41FF8F
    .word 0x0090EDD2
    .word 0xFF7F00A3
    .word 0xED61FF6E
    .word 0x00B6ECEF
    .word 0xFF5C00C9
    .word 0xEC7BFF4B
    .word 0x00DDEC06
    .word 0xFF3900F2
    .word 0xEB90FF26
    .word 0x00FDEB15
    .word 0xFF1C010D
    .word 0xEA9BFF0C
    .word 0x011DEA1E
    .word 0xFEFE012B
    .word 0xE9A0FEF0
    .word 0x013DE922
    .word 0xFEE0014D
    .word 0xE8A1FED1
    .word 0x0155E81D
    .word 0xFEC9015E
    .word 0xE798FEC0
    .word 0x0169E712
    .word 0xFEB60173
    .word 0xE68AFEAC
    .word 0x017DE601
    .word 0xFEA30187
    .word 0xE576FE9A
    .word 0x0191E4EA
    .word 0xFE91019B
    .word 0xE45CFE87
    .word 0x01A5E3CD
    .word 0xFE7D01AF
    .word 0xE33CFE74
    .word 0x01BAE2AB
    .word 0xFE6A01BD
    .word 0xE216FE67
    .word 0x01BFE180
    .word 0xFE6501BF
    .word 0xE0E9FE65
    .word 0x01BFE051
    .word 0xFE6501BC
    .word 0xDFFDFE65
    .word 0x01B4DFFB
    .word 0xFE6601A8
    .word 0xDFFAFE68
    .word 0x01A4DFFB
    .word 0xFE6101A0
    .word 0xDFFBFE5A
    .word 0x019CDFFB
    .word 0xFE570199
    .word 0xDFFBFE55
    .word 0x0197DFFA
    .word 0xFE530195
    .word 0xDFFBFE52
    .word 0x0195DFFB
    .word 0xFE4F0194
    .word 0xDFFBFE4D
    .word 0x0191DFFB
    .word 0xFE4C018F
    .word 0xDFF9FE4B
    .word 0x018EDFFB
    .word 0xFE49018D
    .word 0xDFFBFE49
    .word 0x018CDFFB
    .word 0xFE48018C
    .word 0xDFFBFE47
    .word 0x018CDFFB
    .word 0xFE47018B
    .word 0xDFFBFE47
    .word 0x018BDFFB
    .word 0xFE45018A
    .word 0xDFFBFE45
    .word 0x0188DFFB
    .word 0xFE450188
    .word 0xDFFBFE43
data_1994:
    .word 0x00000000
    .word 0x00000009
    .word 0x00110008
    .word 0x00120022
    .word 0x0011001C
    .word 0x00300019
    .word 0x0025003E
    .word 0x0022002F
    .word 0x004A002A
    .word 0x00380054
    .word 0x00330042
    .word 0x005E003C
    .word 0x004B0065
    .word 0x00440055
    .word 0x006C004D
    .word 0x005E0070
    .word 0x00550068
    .word 0x0074005E
    .word 0x00710076
    .word 0x0067007B
    .word 0x0076006F
    .word 0x00840075
    .word 0x0078008E
    .word 0x00730080
    .word 0x0097006F
    .word 0x008900A1
    .word 0x006A0092
    .word 0x00AA0063
    .word 0x009A00B4
    .word 0x005B00A3
    .word 0x00BD0051
    .word 0x00AB00C7
    .word 0x004600B4
    .word 0x00D0003A
    .word 0x00BD00DA
    .word 0x002C00C5
    .word 0x00E3001C
    .word 0x00CE00ED
    .word 0x000C00D6
    .word 0x00F6FFFA
    .word 0x00DF0100
    .word 0xFFE700E8
    .word 0x0109FFD1
    .word 0x00F00113
    .word 0xFFBB00F9
    .word 0x011CFFA3
    .word 0x01010126
    .word 0xFF89010A
    .word 0x012FFF6F
    .word 0x01130138
    .word 0xFF52011B
    .word 0x0142FF34
    .word 0x0124014B
    .word 0xFF15012C
    .word 0x0155FEF5
    .word 0x0135015E
    .word 0xFED3013D
    .word 0x0168FEAF
    .word 0x01460171
    .word 0xFE8A014F
    .word 0x017BFE64
    .word 0x01570184
    .word 0xFE3C0160
    .word 0x0188FE13
    .word 0x01630189
    .word 0xFDE80164
    .word 0x0189FDBC
    .word 0x01640189
    .word 0xFD8E0164
    .word 0x0189FD5F
    .word 0x01640189
    .word 0xFD2F0164
    .word 0x0189FCFD
    .word 0x01640189
    .word 0xFCC90164
    .word 0x0189FC94
    .word 0x01640189
    .word 0xFC5E0164
    .word 0x0189FC27
    .word 0x01640189
    .word 0xFBED0164
    .word 0x0189FBB3
    .word 0x01640189
    .word 0xFB770164
    .word 0x0189FB39
    .word 0x01640189
    .word 0xFAFB0164
    .word 0x0189FABA
    .word 0x01640189
    .word 0xFA780164
    .word 0x0189FA35
    .word 0x01640189
    .word 0xF9F10164
    .word 0x0189F9AB
    .word 0x01640189
    .word 0xF9630164
    .word 0x0189F91A
    .word 0x01640189
    .word 0xF8D00164
    .word 0x0189F884
    .word 0x01640189
    .word 0xF8370164
    .word 0x0189F7E8
    .word 0x01640189
    .word 0xF7980164
    .word 0x0189F746
    .word 0x01640189
    .word 0xF6F30164
    .word 0x0189F69F
    .word 0x01640189
    .word 0xF6490164
    .word 0x0189F5F1
    .word 0x01640189
    .word 0xF5980164
    .word 0x0189F53E
    .word 0x01640189
    .word 0xF4E30164
    .word 0x0189F485
    .word 0x01640189
    .word 0xF4270164
    .word 0x0189F3C7
    .word 0x01640189
    .word 0xF3650164
    .word 0x0189F303
    .word 0x01640189
    .word 0xF29E0164
    .word 0x0189F238
    .word 0x01640189
    .word 0xF1D10164
    .word 0x0189F169
    .word 0x01640189
    .word 0xF0FF0164
    .word 0x0189F093
    .word 0x01640189
    .word 0xF0260164
    .word 0x0189EFB8
    .word 0x01640189
    .word 0xEF480164
    .word 0x0189EED7
    .word 0x0164018B
    .word 0xEE640165
    .word 0x0196EDF1
    .word 0x016701A0
    .word 0xED7C0169
    .word 0x01A9ED05
    .word 0x016B01AF
    .word 0xEC8D016C
    .word 0x01B8EC13
    .word 0x016E01BE
    .word 0xEB98016F
    .word 0x01C7EB1C
    .word 0x017101CE
    .word 0xEA9E0173
    .word 0x01D6EA1F
    .word 0x017401DE
    .word 0xE99E0176
    .word 0x01E6E91B
    .word 0x017801E8
    .word 0xE8970178
    .word 0x01E9E812
    .word 0x017801EA
    .word 0xE78B0178
    .word 0x01EAE703
    .word 0x017901EA
    .word 0xE6790179
    .word 0x01E5E651
    .word 0x017901DD
    .word 0xE651017A
    .word 0x01D4E651
    .word 0x017B01D2
    .word 0xE650017E
    .word 0x01D1E650
    .word 0x018101D1
    .word 0xE6500184
    .word 0x01D2E650
    .word 0x018701CF
    .word 0xE650018A
    .word 0x01D1E650
    .word 0x018C01D0
    .word 0xE650018C
    .word 0x01CEE650
    .word 0x018D01D0
    .word 0xE650018E
    .word 0x01CFE650
    .word 0x018F01CD
    .word 0xE650018F
    .word 0x01CEE650
    .word 0x019001CD
    .word 0xE6500191
    .word 0x01CFE650
    .word 0x019201CF
    .word 0xE6500193
    .word 0x01CCE650
    .word 0x019401CD
    .word 0xE64E0195
    .word 0x01CFE650
    .word 0x019701CF
    .word 0xE6500197
data_1CAC:
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFF0000
    .word 0x0000FFFC
    .word 0x00000000
    .word 0xFFF80000
    .word 0x0000FFF2
    .word 0x00000000
    .word 0xFFEB0000
    .word 0x0000FFE2
    .word 0x00000000
    .word 0xFFD80000
    .word 0x0000FFCD
    .word 0x00000000
    .word 0xFFC00000
    .word 0x0000FFB1
    .word 0x00000000
    .word 0xFFA10000
    .word 0x0000FF90
    .word 0x00000000
    .word 0xFF7D0000
    .word 0x0000FF69
    .word 0x00000000
    .word 0xFF540000
    .word 0x0000FF3D
    .word 0x00000000
    .word 0xFF240000
    .word 0x0000FF0A
    .word 0x00000000
    .word 0xFEEF0000
    .word 0x0000FED2
    .word 0x00000000
    .word 0xFEB40000
    .word 0x0000FE94
    .word 0x00000000
    .word 0xFE730000
    .word 0x0000FE50
    .word 0x00000000
    .word 0xFE2C0000
    .word 0x0000FE07
    .word 0x00000000
    .word 0xFDE00000
    .word 0x0000FDB8
    .word 0x00000000
    .word 0xFD8E0000
    .word 0x0000FD63
    .word 0x00000000
    .word 0xFD360000
    .word 0x0000FD08
    .word 0x00000000
    .word 0xFCD90000
    .word 0x0000FCA8
    .word 0x00000000
    .word 0xFC750000
    .word 0x0000FC41
    .word 0x00000000
    .word 0xFC0C0000
    .word 0x0000FBD5
    .word 0x00000000
    .word 0xFB9D0000
    .word 0x0000FB64
    .word 0x00000008
    .word 0xFB290000
    .word 0x000BFAED
    .word 0x00000013
    .word 0xFAB00000
    .word 0x0016FA70
    .word 0x0000001D
    .word 0xFA300000
    .word 0x0024F9EE
    .word 0x0000002A
    .word 0xF9AB0000
    .word 0x0030F966
    .word 0xFFFF0036
    .word 0xF920FFFF
    .word 0x003CF8D8
    .word 0xFFFF0043
    .word 0xF88FFFFF
    .word 0x0049F845
    .word 0xFFFF004C
    .word 0xF7F8FFFF
    .word 0x0051F7AB
    .word 0xFFFF0053
    .word 0xF75CFFFF
    .word 0x0057F70B
    .word 0xFFFF005C
    .word 0xF6B90000
    .word 0x005EF666
    .word 0x00000064
    .word 0xF6110000
    .word 0x0066F5BB
    .word 0x0000006C
    .word 0xF5630000
    .word 0x006EF50A
    .word 0x00000074
    .word 0xF4AF0000
    .word 0x0077F453
    .word 0x0000007D
    .word 0xF3F60000
    .word 0x0095F39C
    .word 0x000100AB
    .word 0xF3400002
    .word 0x00C3F2E2
    .word 0x000200DC
    .word 0xF2830003
    .word 0x00F5F222
    .word 0x0004010E
    .word 0xF1C10004
    .word 0x0127F15D
    .word 0x00050141
    .word 0xF0F90006
    .word 0x015CF093
    .word 0x00060176
    .word 0xF02B0007
    .word 0x0193EFC3
    .word 0x000801AE
    .word 0xEF590009
    .word 0x01C9EEED
    .word 0x000901E5
    .word 0xEE80000A
    .word 0x01EEEE0D
    .word 0x000A01F1
    .word 0xED98000B
    .word 0x01F2ED22
    .word 0x000B01F7
    .word 0xECAB000B
    .word 0x0202EC33
    .word 0x000E0206
    .word 0xEBB8000F
    .word 0x0210EB3D
    .word 0x00110218
    .word 0xEAC00012
    .word 0x0220EA42
    .word 0x00140227
    .word 0xE9C20016
    .word 0x022FE941
    .word 0x00170232
    .word 0xE8BE0018
    .word 0x0233E839
    .word 0x00180233
    .word 0xE7B30018
    .word 0x0233E72C
    .word 0x00180233
    .word 0xE6A30018
    .word 0x0230E657
    .word 0x00190229
    .word 0xE6560019
    .word 0x0220E656
    .word 0x001B0217
    .word 0xE656001C
    .word 0x0218E655
    .word 0x001F0215
    .word 0xE6550022
    .word 0x0215E655
    .word 0x00230214
    .word 0xE6550024
    .word 0x0215E655
    .word 0x00250214
    .word 0xE6540025
    .word 0x0215E655
    .word 0x00260213
    .word 0xE6550027
    .word 0x0216E655
    .word 0x00280215
    .word 0xE6550029
    .word 0x0213E655
    .word 0x00290214
    .word 0xE655002A
    .word 0x0212E655
    .word 0x002B0213
    .word 0xE655002C
    .word 0x0212E654
    .word 0x002D0215
    .word 0xE655002F
    .word 0x0213E655
    .word 0x002F0213
    .word 0xE6550030
data_1F70:
    .word 0x00000000
    .word 0x00000000
    .word 0x002B0001
    .word 0xFFFF0055
    .word 0x0002FFFF
    .word 0x007D0004
    .word 0xFFFE00A4
    .word 0x0005FFFE
    .word 0x00CA0007
    .word 0xFFFD00EE
    .word 0x0008FFFC
    .word 0x0111000A
    .word 0xFFFC0132
    .word 0x000BFFFB
    .word 0x0152000D
    .word 0xFFFB0170
    .word 0x000EFFFA
    .word 0x018D0010
    .word 0xFFFA01A9
    .word 0x0011FFF9
    .word 0x01C30013
    .word 0xFFF801DC
    .word 0x0014FFF8
    .word 0x01F30016
    .word 0xFFF70208
    .word 0x0017FFF7
    .word 0x021D0019
    .word 0xFFF60230
    .word 0x001AFFF6
    .word 0x0241001C
    .word 0xFFF50251
    .word 0x001DFFF4
    .word 0x0260001F
    .word 0xFFF4026D
    .word 0x0020FFF3
    .word 0x02780022
    .word 0xFFF30283
    .word 0x0023FFF2
    .word 0x028C0025
    .word 0xFFF10293
    .word 0x0026FFF1
    .word 0x02990028
    .word 0xFFF0029D
    .word 0x0029FFF0
    .word 0x02A0002B
    .word 0xFFEF02A2
    .word 0x002CFFEF
    .word 0x02A2002E
    .word 0xFFEE02A1
    .word 0x002FFFED
    .word 0x029E0031
    .word 0xFFED029A
    .word 0x0032FFEC
    .word 0x02940034
    .word 0xFFEC028D
    .word 0x0035FFEB
    .word 0x02850037
    .word 0xFFEB027B
    .word 0x0038FFEA
    .word 0x0270003A
    .word 0xFFE90263
    .word 0x003BFFE9
    .word 0x0254003D
    .word 0xFFE90245
    .word 0x003DFFE9
    .word 0x0234003D
    .word 0xFFE90221
    .word 0x003DFFE9
    .word 0x020D003D
    .word 0xFFE901F8
    .word 0x003DFFE9
    .word 0x01E1003D
    .word 0xFFE901C8
    .word 0x003DFFE9
    .word 0x01AF003D
    .word 0xFFE90194
    .word 0x003DFFE9
    .word 0x0177003D
    .word 0xFFE90159
    .word 0x003DFFE9
    .word 0x0139003D
    .word 0xFFE90118
    .word 0x003DFFE9
    .word 0x00F6003D
    .word 0xFFE900D2
    .word 0x003DFFE9
    .word 0x00AD003D
    .word 0xFFE90086
    .word 0x003DFFE9
    .word 0x005E003D
    .word 0xFFE90034
    .word 0x003DFFE9
    .word 0x0009003D
    .word 0xFFE9FFDE
    .word 0x003DFFE9
    .word 0xFFB0003D
    .word 0xFFE9FF80
    .word 0x003DFFE9
    .word 0xFF50003D
    .word 0xFFE9FF1D
    .word 0x003DFFE9
    .word 0xFEEA003D
    .word 0xFFFAFEC6
    .word 0x004F0007
    .word 0xFE9F0067
    .word 0x0012FE77
    .word 0x00810017
    .word 0xFE4F009F
    .word 0x001CFE29
    .word 0x00C00020
    .word 0xFE0100DF
    .word 0x0025FDD9
    .word 0x0101002D
    .word 0xFDAE0122
    .word 0x0023FD75
    .word 0x01360011
    .word 0xFD3C0149
    .word 0x0000FD00
    .word 0x015BFFED
    .word 0xFCC3016E
    .word 0xFFD8FC86
    .word 0x0182FFD1
    .word 0xFC3E0189
    .word 0xFFCEFBF5
    .word 0x018BFFCE
    .word 0xFBAA018C
    .word 0xFFCDFB5E
    .word 0x018CFFCD
    .word 0xFB11018D
    .word 0xFFCDFAC2
    .word 0x018DFFCD
    .word 0xFA71018D
    .word 0xFFCDFA1F
    .word 0x018DFFCD
    .word 0xF9CC018D
    .word 0xFFCDF977
    .word 0x018DFFCD
    .word 0xF921018D
    .word 0xFFCDF8C9
    .word 0x018DFFCD
    .word 0xF870018D
    .word 0xFFCDF815
    .word 0x018DFFCD
    .word 0xF7B9018D
    .word 0xFFCDF75C
    .word 0x018DFFCD
    .word 0xF6FD018D
    .word 0xFFCDF69D
    .word 0x018DFFCD
    .word 0xF63B018D
    .word 0xFFCDF5D8
    .word 0x018DFFC7
    .word 0xF5780199
    .word 0xFFB9F51D
    .word 0x01B7FFA9
    .word 0xF4BF01D9
    .word 0xFF95F467
    .word 0x0201FF7B
    .word 0xF4240236
    .word 0xFF5FF3DC
    .word 0x026CFF43
    .word 0xF39402A4
    .word 0xFF26F34A
    .word 0x02DDFF09
    .word 0xF3000317
    .word 0xFEEBF2B5
    .word 0x0351FECD
    .word 0xF269038D
    .word 0xFEAFF21C
    .word 0x03C9FE90
    .word 0xF1CF0407
    .word 0xFE71F17F
    .word 0x0443FE51
    .word 0xF1300483
    .word 0xFE32F0DE
    .word 0x04C1FE11
    .word 0xF08D0501
    .word 0xFDF1F039
    .word 0x0541FDCF
    .word 0xEFE70583
    .word 0xFDAEEF92
    .word 0x05C5FD9E
    .word 0xEF7905DC
    .word 0xFD91EF78
    .word 0x05E6FD86
    .word 0xEF7805EB
    .word 0xFD7BEF77
    .word 0x05EFFD70
    .word 0xEF7605F2
    .word 0xFD65EF76
    .word 0x05F5FD5A
    .word 0xEF7405F9
    .word 0xFD4EEF74
    .word 0x05FCFD43
    .word 0xEF7205FF
    .word 0xFD38EF73
    .word 0x0602FD2C
    .word 0xEF710605
    .word 0xFD20EF72
    .word 0x0608FD15
    .word 0xEF6F060B
    .word 0xFD09EF70
    .word 0x060FFCFD
    .word 0xEF6E0612
    .word 0xFCF1EF6F
    .word 0x0615FCE4
    .word 0xEF6E0619
    .word 0xFCD8EF6E
    .word 0x061CFCCB
    .word 0xEF6D0620
    .word 0xFCBFEF6A
    .word 0x0623FCB2
    .word 0xEF6B0627
    .word 0xFCA5EF69
    .word 0x062AFC98
    .word 0xEF6A062E
data_22D0:
    .word 0x00000000
    .word 0x0000FFFF
    .word 0x00010004
    .word 0xFFFD0002
    .word 0x0008FFFB
    .word 0x0000000D
    .word 0xFFFAFFFF
    .word 0x0011FFF8
    .word 0xFFFB0016
    .word 0xFFF6FFF5
    .word 0x001AFFF4
    .word 0xFFEF001F
    .word 0xFFF3FFE6
    .word 0x0023FFF1
    .word 0xFFDC0028
    .word 0xFFEFFFD1
    .word 0x002CFFED
    .word 0xFFC50031
    .word 0xFFECFFB7
    .word 0x0035FFEA
    .word 0xFFA7003A
    .word 0xFFE8FF96
    .word 0x003EFFE6
    .word 0xFF840043
    .word 0xFFE5FF70
    .word 0x0047FFE3
    .word 0xFF5B004C
    .word 0xFFE1FF44
    .word 0x0050FFE0
    .word 0xFF2C0055
    .word 0xFFDEFF12
    .word 0x0059FFDC
    .word 0xFEF7005E
    .word 0xFFDAFEDB
    .word 0x0062FFD9
    .word 0xFEBD0066
    .word 0xFFD7FE9D
    .word 0x006BFFD5
    .word 0xFE7C006F
    .word 0xFFD3FE5A
    .word 0x0074FFD2
    .word 0xFE370078
    .word 0xFFD0FE11
    .word 0x007DFFCE
    .word 0xFDEB0081
    .word 0xFFCCFDC3
    .word 0x0086FFCB
    .word 0xFD99008A
    .word 0xFFC9FD6F
    .word 0x008FFFC7
    .word 0xFD420093
    .word 0xFFC6FD14
    .word 0x0098FFC4
    .word 0xFCE5009C
    .word 0xFFC2FCB5
    .word 0x00A1FFC0
    .word 0xFC8300A5
    .word 0xFFBFFC4F
    .word 0x00AAFFBD
    .word 0xFC1A00AE
    .word 0xFFBBFBE4
    .word 0x00B3FFB9
    .word 0xFBAC00B7
    .word 0xFFB9FB73
    .word 0x00B9FFB8
    .word 0xFB3800BA
    .word 0xFFB8FAFC
    .word 0x00BAFFB8
    .word 0xFABE00BA
    .word 0xFFB8FA7F
    .word 0x00BAFFB8
    .word 0xFA3F00BA
    .word 0xFFB8F9FD
    .word 0x00BAFFB8
    .word 0xF9B900BA
    .word 0xFFB8F974
    .word 0x00BAFFB8
    .word 0xF92E00BA
    .word 0xFFB8F8E7
    .word 0x00BAFFB8
    .word 0xF89D00BA
    .word 0xFFB8F853
    .word 0x00BAFFB8
    .word 0xF80700BA
    .word 0xFFB8F7B9
    .word 0x00BAFFB4
    .word 0xF76E00C3
    .word 0xFFA9F726
    .word 0x00DBFF9D
    .word 0xF6DB00F2
    .word 0xFF90F690
    .word 0x010DFF84
    .word 0xF6420126
    .word 0xFF77F5F4
    .word 0x0141FF6A
    .word 0xF5A3015C
    .word 0xFF5EF551
    .word 0x0176FF50
    .word 0xF4FF0192
    .word 0xFF43F4AB
    .word 0x01AEFF30
    .word 0xF45E01D7
    .word 0xFF19F41F
    .word 0x0206FF00
    .word 0xF3E00237
    .word 0xFEE6F3A1
    .word 0x026BFECC
    .word 0xF35F029E
    .word 0xFEB2F31C
    .word 0x02D2FE97
    .word 0xF2D90306
    .word 0xFE7EF296
    .word 0x0338FE64
    .word 0xF254036C
    .word 0xFE49F210
    .word 0x03A1FE2E
    .word 0xF1CC03D6
    .word 0xFE13F187
    .word 0x040CFDF7
    .word 0xF1410444
    .word 0xFDDBF0FC
    .word 0x047AFDC0
    .word 0xF0B404B0
    .word 0xFDA3F06E
    .word 0x04E9FD87
    .word 0xF0260521
    .word 0xFD6AEFDD
    .word 0x055AFD4D
    .word 0xEF930593
    .word 0xFD41EF78
    .word 0x05A3FD38
    .word 0xEF7405A8
    .word 0xFD2FEF74
    .word 0x05ABFD26
    .word 0xEF7305AE
    .word 0xFD1DEF73
    .word 0x05B1FD14
    .word 0xEF7205B3
    .word 0xFD0AEF72
    .word 0x05B6FD01
    .word 0xEF7005B8
    .word 0xFCF7EF71
    .word 0x05BBFCEC
    .word 0xEF7005BE
    .word 0xFCE1EF6F
    .word 0x05C1FCD6
    .word 0xEF6D05C4
    .word 0xFCCBEF6E
    .word 0x05C7FCC0
    .word 0xEF6C05CA
    .word 0xFCB5EF6D
    .word 0x05CDFCA9
    .word 0xEF6C05D0
    .word 0xFC9EEF6B
    .word 0x05D3FC92
    .word 0xEF6B05D7
    .word 0xFC86EF69
    .word 0x05DAFC7B
    .word 0xEF6805DD
    .word 0xFC6EEF69
    .word 0x05E0FC62
    .word 0xEF6805E4
data_2558:
    .word 0x00840000
data_255C:
    .word data_1C
    .word 0x008A0000
data_2564:
    .word data_360
data_2568:
    .word 0x00850000
data_256C:
    .word data_69C
    .word 0x007F0000
data_2574:
    .word data_9BC
data_2578:
    .word 0x00890000
data_257C:
    .word data_CB8
    .word 0x008C0000
data_2584:
    .word data_FF0
data_2588:
    .word 0x008D0000
data_258C:
    .word data_1338
    .word 0x00820000
data_2594:
    .word data_1688
data_2598:
    .word 0x00840000
data_259C:
    .word data_1994
    .word 0x00760000
data_25A4:
    .word data_1CAC
data_25A8:
    .word 0x00900000
data_25AC:
    .word data_1F70
    .word 0x006C0000
data_25B4:
    .word data_22D0
data_25B8:
    .word data_2558
data_25BC:
    .word data_2568
data_25C0:
    .word data_2578
data_25C4:
    .word data_2588
data_25C8:
    .word data_2598
data_25CC:
    .word data_25A8
    .word 0x00000000
    .word 0x00000000
    .word 0x00050000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41200000  # 10f
    .word 0x00000000
