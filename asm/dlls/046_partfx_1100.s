# DLL 46 (id 0x2E): partfx_1100 (particle effects 1100-1149)
# text 0x5D0, rodata 0x50, data 0x0, bss 0x20
.include "dll.inc"

dll_header 3, 1, 0
dll_ctor   partfx_1100_ctor
dll_dtor   partfx_1100_dtor
dll_export partfx_1100_emptyExport0  # 0
dll_export partfx_1100_start  # 1
dll_export partfx_1100_emptyUpdate  # 2
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_waterfx, 0x14
got_import gDLL_amsfx, 0x18
got_import gDLL_expgfx, 0x1C
dll_gp_relocs
    .word partfx_1100_start
dll_data_relocs
dll_got_end

dll_text

glabel partfx_1100_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel partfx_1100_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0: empty
# export 0
glabel partfx_1100_emptyExport0
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2, called every frame by partfxUpdate: empty here
# export 2
glabel partfx_1100_emptyUpdate
/* 0020 */ sw     $a0, 0x0($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1: fills the settings of effects 1100-1105 (not 1150) for expgfxAdd; else -1
# export 1
glabel partfx_1100_start
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0xA8
/* 003C */ sw     $s0, 0x24($sp)
/* 0040 */ or     $s0, $a2, $zero
/* 0044 */ sw     $ra, 0x2C($sp)
/* 0048 */ sw     $gp, 0x28($sp)
/* 004C */ sw     $a0, 0xA8($sp)
/* 0050 */ sw     $a3, 0xB4($sp)
/* 0054 */ lw     $t6, 0xA8($sp)
/* 0058 */ lw     $t7, 0xB4($sp)
/* 005C */ lui    $at, 0x20
/* 0060 */ bnez   $t6, .L70
/* 0064 */ and    $t8, $t7, $at
/* 0068 */ b      .L5B8
/* 006C */ addiu  $v0, $zero, -0x1
.L70:
/* 0070 */ beqz   $t8, .LC8
/* 0074 */ sw     $t8, 0x38($sp)
/* 0078 */ bnel   $s0, $zero, .L8C
/* 007C */ lwc1   $f4, 0xC($s0)
/* 0080 */ b      .L5B8
/* 0084 */ addiu  $v0, $zero, -0x1
/* 0088 */ lwc1   $f4, 0xC($s0)
.L8C:
/* 008C */ lb     $t2, 0xBB($sp)
/* 0090 */ swc1   $f4, 0x5C($sp)
/* 0094 */ lwc1   $f6, 0x10($s0)
/* 0098 */ swc1   $f6, 0x60($sp)
/* 009C */ lwc1   $f8, 0x14($s0)
/* 00A0 */ swc1   $f8, 0x64($sp)
/* 00A4 */ lwc1   $f10, 0x8($s0)
/* 00A8 */ swc1   $f10, 0x58($sp)
/* 00AC */ lh     $t9, 0x4($s0)
/* 00B0 */ sh     $t9, 0x54($sp)
/* 00B4 */ lh     $t0, 0x2($s0)
/* 00B8 */ sh     $t0, 0x52($sp)
/* 00BC */ lh     $t1, 0x0($s0)
/* 00C0 */ sb     $t2, 0xA6($sp)
/* 00C4 */ sh     $t1, 0x50($sp)
.LC8:
/* 00C8 */ mtc1   $zero, $f0
/* 00CC */ lw     $t3, 0xA8($sp)
/* 00D0 */ addiu  $t2, $a1, -0x44C
/* 00D4 */ addiu  $t4, $zero, -0x1
/* 00D8 */ addiu  $t5, $zero, 0xFF
/* 00DC */ ori    $t6, $zero, 0xFFFF
/* 00E0 */ ori    $t7, $zero, 0xFFFF
/* 00E4 */ ori    $t8, $zero, 0xFFFF
/* 00E8 */ ori    $t9, $zero, 0xFFFF
/* 00EC */ ori    $t0, $zero, 0xFFFF
/* 00F0 */ ori    $t1, $zero, 0xFFFF
/* 00F4 */ sltiu  $at, $t2, 0x6
/* 00F8 */ sw     $zero, 0x8C($sp)
/* 00FC */ sb     $a1, 0xA2($sp)
/* 0100 */ sw     $zero, 0x4C($sp)
/* 0104 */ sw     $t4, 0x48($sp)
/* 0108 */ sb     $t5, 0xA4($sp)
/* 010C */ sb     $zero, 0xA5($sp)
/* 0110 */ sh     $zero, 0x86($sp)
/* 0114 */ sh     $t6, 0x9C($sp)
/* 0118 */ sh     $t7, 0x9E($sp)
/* 011C */ sh     $t8, 0xA0($sp)
/* 0120 */ sw     $t9, 0x90($sp)
/* 0124 */ sw     $t0, 0x94($sp)
/* 0128 */ sw     $t1, 0x98($sp)
/* 012C */ sw     $zero, 0x88($sp)
/* 0130 */ sw     $t3, 0x44($sp)
/* 0134 */ swc1   $f0, 0x74($sp)
/* 0138 */ swc1   $f0, 0x78($sp)
/* 013C */ swc1   $f0, 0x7C($sp)
/* 0140 */ swc1   $f0, 0x68($sp)
/* 0144 */ swc1   $f0, 0x6C($sp)
/* 0148 */ swc1   $f0, 0x70($sp)
/* 014C */ beqz   $at, .L4E8
/* 0150 */ swc1   $f0, 0x80($sp)
/* 0154 */ lw     $at, GOT_ro($gp)
/* 0158 */ sll    $t2, $t2, 2
/* 015C */ addu   $at, $at, $t2
/* 0160 */ lw     $t2, %lo(jtbl_0)($at)
/* 0164 */ addu   $t2, $t2, $gp
/* 0168 */ jr     $t2
/* 016C */ nop
.L170:
/* 0170 */ lw     $t9, GOT_mathRnd($gp)
/* 0174 */ addiu  $a0, $zero, -0xA
/* 0178 */ addiu  $a1, $zero, 0xA
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x28($sp)
/* 0188 */ mtc1   $v0, $f16
/* 018C */ addiu  $a0, $zero, 0xA
/* 0190 */ lw     $at, GOT_ro($gp)
/* 0194 */ cvt.s.w $f18, $f16
/* 0198 */ lw     $t9, GOT_mathRnd($gp)
/* 019C */ lwc1   $f4, %lo(ro_18)($at)
/* 01A0 */ addiu  $a1, $zero, 0x14
/* 01A4 */ mul.s  $f6, $f18, $f4
/* 01A8 */ jalr   $t9
/* 01AC */ swc1   $f6, 0x68($sp)
/* 01B0 */ lw     $gp, 0x28($sp)
/* 01B4 */ mtc1   $v0, $f8
/* 01B8 */ addiu  $a0, $zero, -0xA
/* 01BC */ lw     $at, GOT_ro($gp)
/* 01C0 */ cvt.s.w $f10, $f8
/* 01C4 */ lw     $t9, GOT_mathRnd($gp)
/* 01C8 */ lwc1   $f16, %lo(ro_1C)($at)
/* 01CC */ addiu  $a1, $zero, 0xA
/* 01D0 */ mul.s  $f18, $f10, $f16
/* 01D4 */ jalr   $t9
/* 01D8 */ swc1   $f18, 0x6C($sp)
/* 01DC */ lw     $gp, 0x28($sp)
/* 01E0 */ mtc1   $v0, $f4
/* 01E4 */ addiu  $t3, $zero, 0x6E
/* 01E8 */ lw     $at, GOT_ro($gp)
/* 01EC */ cvt.s.w $f6, $f4
/* 01F0 */ lui    $v1, 0x8A10
/* 01F4 */ lwc1   $f8, %lo(ro_20)($at)
/* 01F8 */ lw     $at, GOT_ro($gp)
/* 01FC */ addiu  $t4, $zero, 0x20
/* 0200 */ addiu  $t5, $zero, 0x5F
/* 0204 */ mul.s  $f10, $f6, $f8
/* 0208 */ lwc1   $f16, %lo(ro_24)($at)
/* 020C */ ori    $t6, $zero, 0xFFFF
/* 0210 */ ori    $t7, $zero, 0xFFFF
/* 0214 */ ori    $t8, $zero, 0xFFFF
/* 0218 */ addiu  $t9, $zero, 0x400
/* 021C */ ori    $t0, $zero, 0xEA60
/* 0220 */ addiu  $t1, $zero, 0x1000
/* 0224 */ swc1   $f10, 0x70($sp)
/* 0228 */ sw     $t3, 0x4C($sp)
/* 022C */ ori    $v1, $v1, 0x208
/* 0230 */ sw     $t4, 0x8C($sp)
/* 0234 */ sh     $t5, 0x86($sp)
/* 0238 */ sh     $t6, 0x9C($sp)
/* 023C */ sh     $t7, 0x9E($sp)
/* 0240 */ sh     $t8, 0xA0($sp)
/* 0244 */ sw     $t9, 0x90($sp)
/* 0248 */ sw     $t0, 0x94($sp)
/* 024C */ sw     $t1, 0x98($sp)
/* 0250 */ b      .L4F0
/* 0254 */ swc1   $f16, 0x80($sp)
.L258:
/* 0258 */ lw     $t9, GOT_mathRnd($gp)
/* 025C */ addiu  $a0, $zero, -0xA
/* 0260 */ addiu  $a1, $zero, 0xA
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x28($sp)
/* 0270 */ mtc1   $v0, $f18
/* 0274 */ addiu  $a0, $zero, -0xA
/* 0278 */ lw     $at, GOT_ro($gp)
/* 027C */ cvt.s.w $f4, $f18
/* 0280 */ lw     $t9, GOT_mathRnd($gp)
/* 0284 */ lwc1   $f6, %lo(ro_28)($at)
/* 0288 */ addiu  $a1, $zero, 0xA
/* 028C */ mul.s  $f8, $f4, $f6
/* 0290 */ jalr   $t9
/* 0294 */ swc1   $f8, 0x68($sp)
/* 0298 */ lw     $gp, 0x28($sp)
/* 029C */ mtc1   $v0, $f10
/* 02A0 */ addiu  $t2, $zero, 0x258
/* 02A4 */ lw     $at, GOT_ro($gp)
/* 02A8 */ cvt.s.w $f16, $f10
/* 02AC */ addiu  $t3, $zero, 0x7F
/* 02B0 */ lwc1   $f18, %lo(ro_2C)($at)
/* 02B4 */ lw     $at, GOT_ro($gp)
/* 02B8 */ lui    $v1, 0xA10
/* 02BC */ addiu  $t4, $zero, 0x20
/* 02C0 */ mul.s  $f4, $f16, $f18
/* 02C4 */ lwc1   $f6, %lo(ro_30)($at)
/* 02C8 */ addiu  $t5, $zero, 0x62
/* 02CC */ addiu  $t6, $zero, 0x400
/* 02D0 */ ori    $t7, $zero, 0xEA60
/* 02D4 */ addiu  $t8, $zero, 0x1000
/* 02D8 */ ori    $t9, $zero, 0xC350
/* 02DC */ swc1   $f4, 0x70($sp)
/* 02E0 */ sw     $t2, 0x4C($sp)
/* 02E4 */ sb     $t3, 0xA4($sp)
/* 02E8 */ ori    $v1, $v1, 0x100
/* 02EC */ sw     $t4, 0x8C($sp)
/* 02F0 */ sh     $t5, 0x86($sp)
/* 02F4 */ sh     $t6, 0x9C($sp)
/* 02F8 */ sh     $t7, 0x9E($sp)
/* 02FC */ sh     $t8, 0xA0($sp)
/* 0300 */ sw     $zero, 0x90($sp)
/* 0304 */ sw     $t9, 0x94($sp)
/* 0308 */ sw     $zero, 0x98($sp)
/* 030C */ b      .L4F0
/* 0310 */ swc1   $f6, 0x80($sp)
.L314:
/* 0314 */ lw     $at, GOT_ro($gp)
/* 0318 */ addiu  $t0, $zero, 0xC8
/* 031C */ lui    $v1, 0x1100
/* 0320 */ lwc1   $f8, %lo(ro_34)($at)
/* 0324 */ lw     $at, GOT_ro($gp)
/* 0328 */ addiu  $t1, $zero, 0x151
/* 032C */ addiu  $t2, $zero, 0x44F
/* 0330 */ lwc1   $f10, %lo(ro_38)($at)
/* 0334 */ sw     $t0, 0x4C($sp)
/* 0338 */ ori    $v1, $v1, 0x4
/* 033C */ sh     $t1, 0x86($sp)
/* 0340 */ sw     $t2, 0x48($sp)
/* 0344 */ swc1   $f8, 0x78($sp)
/* 0348 */ b      .L4F0
/* 034C */ swc1   $f10, 0x80($sp)
.L350:
/* 0350 */ bnez   $s0, .L384
/* 0354 */ nop
/* 0358 */ lw     $v0, GOT_bss($gp)
/* 035C */ lui    $at, 0x3F80
/* 0360 */ mtc1   $at, $f16
/* 0364 */ addiu  $s0, $v0, %lo(bss_0)
/* 0368 */ swc1   $f0, 0xC($s0)
/* 036C */ swc1   $f0, 0x10($s0)
/* 0370 */ swc1   $f0, 0x14($s0)
/* 0374 */ sh     $zero, 0x0($s0)
/* 0378 */ sh     $zero, 0x2($s0)
/* 037C */ sh     $zero, 0x4($s0)
/* 0380 */ swc1   $f16, 0x8($s0)
.L384:
/* 0384 */ lw     $t3, GOT_gDLL_waterfx($gp)
/* 0388 */ lwc1   $f12, 0xC($s0)
/* 038C */ lwc1   $f14, 0x10($s0)
/* 0390 */ lw     $t3, 0x0($t3)
/* 0394 */ lw     $a2, 0x14($s0)
/* 0398 */ lui    $a3, 0x4080
/* 039C */ lw     $t4, 0x0($t3)
/* 03A0 */ lw     $t9, 0x10($t4)  # gDLL_waterfx[3]
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lw     $gp, 0x28($sp)
/* 03B0 */ addiu  $a0, $zero, 0x3FE
/* 03B4 */ addiu  $a1, $zero, 0x401
/* 03B8 */ lw     $t9, GOT_mathRnd($gp)
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ lw     $gp, 0x28($sp)
/* 03C8 */ sw     $zero, 0x10($sp)
/* 03CC */ sw     $zero, 0x14($sp)
/* 03D0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 03D4 */ sw     $zero, 0x18($sp)
/* 03D8 */ lw     $a0, 0xA8($sp)
/* 03DC */ lw     $t5, 0x0($t5)
/* 03E0 */ andi   $a1, $v0, 0xFFFF
/* 03E4 */ addiu  $a2, $zero, 0x7F
/* 03E8 */ lw     $t6, 0x0($t5)
/* 03EC */ or     $a3, $zero, $zero
/* 03F0 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x28($sp)
/* 0400 */ addiu  $t7, $zero, 0x1
/* 0404 */ lui    $v1, 0xA00
/* 0408 */ lw     $at, GOT_ro($gp)
/* 040C */ addiu  $t8, $zero, 0x56
/* 0410 */ sw     $t7, 0x4C($sp)
/* 0414 */ lwc1   $f18, %lo(ro_3C)($at)
/* 0418 */ ori    $v1, $v1, 0x1
/* 041C */ sh     $t8, 0x86($sp)
/* 0420 */ b      .L4F0
/* 0424 */ swc1   $f18, 0x80($sp)
.L428:
/* 0428 */ lui    $at, 0x42DC
/* 042C */ mtc1   $at, $f4
/* 0430 */ lw     $at, GOT_ro($gp)
/* 0434 */ addiu  $t0, $zero, 0xC8
/* 0438 */ lui    $v1, 0x1100
/* 043C */ lwc1   $f6, %lo(ro_40)($at)
/* 0440 */ addiu  $t1, $zero, 0x151
/* 0444 */ addiu  $t2, $zero, 0x451
/* 0448 */ sw     $t0, 0x4C($sp)
/* 044C */ ori    $v1, $v1, 0x4
/* 0450 */ sh     $t1, 0x86($sp)
/* 0454 */ sw     $t2, 0x48($sp)
/* 0458 */ swc1   $f4, 0x78($sp)
/* 045C */ b      .L4F0
/* 0460 */ swc1   $f6, 0x80($sp)
.L464:
/* 0464 */ lw     $t9, GOT_mathRnd($gp)
/* 0468 */ addiu  $a0, $zero, 0x3FE
/* 046C */ addiu  $a1, $zero, 0x401
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ lw     $gp, 0x28($sp)
/* 047C */ sw     $zero, 0x10($sp)
/* 0480 */ sw     $zero, 0x14($sp)
/* 0484 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0488 */ sw     $zero, 0x18($sp)
/* 048C */ lw     $a0, 0xA8($sp)
/* 0490 */ lw     $t3, 0x0($t3)
/* 0494 */ andi   $a1, $v0, 0xFFFF
/* 0498 */ addiu  $a2, $zero, 0x7F
/* 049C */ lw     $t4, 0x0($t3)
/* 04A0 */ or     $a3, $zero, $zero
/* 04A4 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ lw     $gp, 0x28($sp)
/* 04B4 */ lui    $at, 0x42C8
/* 04B8 */ mtc1   $at, $f8
/* 04BC */ lw     $at, GOT_ro($gp)
/* 04C0 */ addiu  $t5, $zero, 0x64
/* 04C4 */ lui    $v1, 0xA10
/* 04C8 */ lwc1   $f10, %lo(ro_44)($at)
/* 04CC */ addiu  $t6, $zero, 0x56
/* 04D0 */ sw     $t5, 0x4C($sp)
/* 04D4 */ mul.s  $f16, $f8, $f10
/* 04D8 */ ori    $v1, $v1, 0x201
/* 04DC */ sh     $t6, 0x86($sp)
/* 04E0 */ b      .L4F0
/* 04E4 */ swc1   $f16, 0x80($sp)
.L4E8:
/* 04E8 */ b      .L5B8
/* 04EC */ addiu  $v0, $zero, -0x1
.L4F0:
/* 04F0 */ lw     $t7, 0xB4($sp)
/* 04F4 */ or     $v1, $v1, $t7
/* 04F8 */ andi   $v0, $v1, 0x1
/* 04FC */ beqz   $v0, .L51C
/* 0500 */ sw     $v1, 0x88($sp)
/* 0504 */ andi   $t8, $v1, 0x2
/* 0508 */ beqz   $t8, .L51C
/* 050C */ sw     $v1, 0x88($sp)
/* 0510 */ xori   $t0, $v1, 0x2
/* 0514 */ andi   $v0, $t0, 0x1
/* 0518 */ sw     $t0, 0x88($sp)
.L51C:
/* 051C */ beqz   $v0, .L594
/* 0520 */ lw     $t1, 0x38($sp)
/* 0524 */ beqz   $t1, .L560
/* 0528 */ lw     $t2, 0x44($sp)
/* 052C */ lwc1   $f18, 0x74($sp)
/* 0530 */ lwc1   $f4, 0x5C($sp)
/* 0534 */ lwc1   $f8, 0x78($sp)
/* 0538 */ lwc1   $f10, 0x60($sp)
/* 053C */ add.s  $f6, $f18, $f4
/* 0540 */ lwc1   $f4, 0x64($sp)
/* 0544 */ lwc1   $f18, 0x7C($sp)
/* 0548 */ add.s  $f16, $f8, $f10
/* 054C */ swc1   $f6, 0x74($sp)
/* 0550 */ add.s  $f6, $f18, $f4
/* 0554 */ swc1   $f16, 0x78($sp)
/* 0558 */ b      .L594
/* 055C */ swc1   $f6, 0x7C($sp)
.L560:
/* 0560 */ beqz   $t2, .L594
/* 0564 */ lwc1   $f8, 0x74($sp)
/* 0568 */ lwc1   $f10, 0x18($t2)
/* 056C */ lwc1   $f18, 0x78($sp)
/* 0570 */ add.s  $f16, $f8, $f10
/* 0574 */ lwc1   $f8, 0x7C($sp)
/* 0578 */ swc1   $f16, 0x74($sp)
/* 057C */ lwc1   $f4, 0x1C($t2)
/* 0580 */ add.s  $f6, $f18, $f4
/* 0584 */ swc1   $f6, 0x78($sp)
/* 0588 */ lwc1   $f10, 0x20($t2)
/* 058C */ add.s  $f16, $f8, $f10
/* 0590 */ swc1   $f16, 0x7C($sp)
.L594:
/* 0594 */ lw     $t3, GOT_gDLL_expgfx($gp)
/* 0598 */ addiu  $a0, $sp, 0x44
/* 059C */ addiu  $a1, $zero, -0x1
/* 05A0 */ lw     $t3, 0x0($t3)
/* 05A4 */ lw     $t4, 0x0($t3)
/* 05A8 */ lw     $t9, 0x8($t4)  # gDLL_expgfx[1]
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ lw     $gp, 0x28($sp)
.L5B8:
/* 05B8 */ lw     $ra, 0x2C($sp)
/* 05BC */ lw     $s0, 0x24($sp)
/* 05C0 */ addiu  $sp, $sp, 0xA8
/* 05C4 */ jr     $ra
/* 05C8 */ nop
/* 05CC */ nop

dll_rodata
jtbl_0:
    .gpword .L170
    .gpword .L258
    .gpword .L314
    .gpword .L350
    .gpword .L428
    .gpword .L464
ro_18:
    .word 0x3CCCCCCD  # 0.025f
ro_1C:
    .word 0x3CA3D70A  # 0.02f
ro_20:
    .word 0x3CCCCCCD  # 0.025f
ro_24:
    .word 0x3C23D70A  # 0.01f
ro_28:
    .word 0x3C23D70A  # 0.01f
ro_2C:
    .word 0x3C23D70A  # 0.01f
ro_30:
    .word 0x3DA3D70A  # 0.08f
ro_34:
    .word 0x44188000  # 610f
ro_38:
    .word 0x3B16BB99  # 0.0023f
ro_3C:
    .word 0x38D1B717  # 0.0001f
ro_40:
    .word 0x3B16BB99  # 0.0023f
ro_44:
    .word 0x399D4952  # 0.0003f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x20
