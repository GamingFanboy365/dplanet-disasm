# DLL 44 (id 0x2C): partfx_300 (particle effects 300-399)
# text 0xE40, rodata 0xE0, data 0x0, bss 0x20
.include "dll.inc"

dll_header 3, 1, 0
dll_ctor   partfx_300_ctor
dll_dtor   partfx_300_dtor
dll_export partfx_300_emptyExport0  # 0
dll_export partfx_300_start  # 1
dll_export partfx_300_emptyUpdate  # 2
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import vec3fRotate, 0x14
got_import gDLL_expgfx, 0x18
dll_gp_relocs
    .word partfx_300_start
dll_data_relocs
dll_got_end

dll_text

glabel partfx_300_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel partfx_300_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0: empty
# export 0
glabel partfx_300_emptyExport0
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2, called every frame by partfxUpdate: empty here
# export 2
glabel partfx_300_emptyUpdate
/* 0020 */ sw     $a0, 0x0($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1: fills the settings of effects 300-312 (not 810) for expgfxAdd; else -1
# export 1
glabel partfx_300_start
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x90
/* 003C */ sw     $s0, 0x14($sp)
/* 0040 */ or     $s0, $a2, $zero
/* 0044 */ sw     $ra, 0x1C($sp)
/* 0048 */ sw     $gp, 0x18($sp)
/* 004C */ sw     $a3, 0x9C($sp)
/* 0050 */ bnez   $a0, .L60
/* 0054 */ lw     $t6, 0x9C($sp)
/* 0058 */ b      .LE28
/* 005C */ addiu  $v0, $zero, -0x1
.L60:
/* 0060 */ lui    $at, 0x20
/* 0064 */ and    $t7, $t6, $at
/* 0068 */ beqz   $t7, .LC0
/* 006C */ sw     $t7, 0x24($sp)
/* 0070 */ bnel   $s0, $zero, .L84
/* 0074 */ lwc1   $f4, 0xC($s0)
/* 0078 */ b      .LE28
/* 007C */ addiu  $v0, $zero, -0x1
/* 0080 */ lwc1   $f4, 0xC($s0)
.L84:
/* 0084 */ lb     $t1, 0xA3($sp)
/* 0088 */ swc1   $f4, 0x44($sp)
/* 008C */ lwc1   $f6, 0x10($s0)
/* 0090 */ swc1   $f6, 0x48($sp)
/* 0094 */ lwc1   $f8, 0x14($s0)
/* 0098 */ swc1   $f8, 0x4C($sp)
/* 009C */ lwc1   $f10, 0x8($s0)
/* 00A0 */ swc1   $f10, 0x40($sp)
/* 00A4 */ lh     $t8, 0x4($s0)
/* 00A8 */ sh     $t8, 0x3C($sp)
/* 00AC */ lh     $t9, 0x2($s0)
/* 00B0 */ sh     $t9, 0x3A($sp)
/* 00B4 */ lh     $t0, 0x0($s0)
/* 00B8 */ sb     $t1, 0x8E($sp)
/* 00BC */ sh     $t0, 0x38($sp)
.LC0:
/* 00C0 */ mtc1   $zero, $f0
/* 00C4 */ addiu  $t0, $a1, -0x12C
/* 00C8 */ addiu  $t2, $zero, -0x1
/* 00CC */ addiu  $t3, $zero, 0xFF
/* 00D0 */ ori    $t4, $zero, 0xFFFF
/* 00D4 */ ori    $t5, $zero, 0xFFFF
/* 00D8 */ ori    $t6, $zero, 0xFFFF
/* 00DC */ ori    $t7, $zero, 0xFFFF
/* 00E0 */ ori    $t8, $zero, 0xFFFF
/* 00E4 */ ori    $t9, $zero, 0xFFFF
/* 00E8 */ sltiu  $at, $t0, 0xD
/* 00EC */ or     $v1, $zero, $zero
/* 00F0 */ sw     $zero, 0x74($sp)
/* 00F4 */ sb     $a1, 0x8A($sp)
/* 00F8 */ sw     $a0, 0x2C($sp)
/* 00FC */ sw     $zero, 0x34($sp)
/* 0100 */ sw     $t2, 0x30($sp)
/* 0104 */ sb     $t3, 0x8C($sp)
/* 0108 */ sb     $zero, 0x8D($sp)
/* 010C */ sh     $zero, 0x6E($sp)
/* 0110 */ sh     $t4, 0x84($sp)
/* 0114 */ sh     $t5, 0x86($sp)
/* 0118 */ sh     $t6, 0x88($sp)
/* 011C */ sw     $t7, 0x78($sp)
/* 0120 */ sw     $t8, 0x7C($sp)
/* 0124 */ sw     $t9, 0x80($sp)
/* 0128 */ sh     $zero, 0x6C($sp)
/* 012C */ sw     $zero, 0x70($sp)
/* 0130 */ swc1   $f0, 0x5C($sp)
/* 0134 */ swc1   $f0, 0x60($sp)
/* 0138 */ swc1   $f0, 0x64($sp)
/* 013C */ swc1   $f0, 0x50($sp)
/* 0140 */ swc1   $f0, 0x54($sp)
/* 0144 */ swc1   $f0, 0x58($sp)
/* 0148 */ beqz   $at, .LD58
/* 014C */ swc1   $f0, 0x68($sp)
/* 0150 */ lw     $at, GOT_ro($gp)
/* 0154 */ sll    $t0, $t0, 2
/* 0158 */ addu   $at, $at, $t0
/* 015C */ lw     $t0, %lo(jtbl_0)($at)
/* 0160 */ addu   $t0, $t0, $gp
/* 0164 */ jr     $t0
/* 0168 */ nop
.L16C:
/* 016C */ lw     $at, GOT_ro($gp)
/* 0170 */ addiu  $t1, $zero, 0xA
/* 0174 */ addiu  $t2, $zero, 0xFF
/* 0178 */ lwc1   $f16, %lo(ro_34)($at)
/* 017C */ lui    $v1, 0x4
/* 0180 */ addiu  $t3, $zero, 0xDB
/* 0184 */ sw     $t1, 0x34($sp)
/* 0188 */ sb     $t2, 0x8C($sp)
/* 018C */ ori    $v1, $v1, 0x200
/* 0190 */ sh     $t3, 0x6E($sp)
/* 0194 */ b      .LD60
/* 0198 */ swc1   $f16, 0x68($sp)
.L19C:
/* 019C */ bnez   $s0, .L1D0
/* 01A0 */ nop
/* 01A4 */ lw     $v0, GOT_bss($gp)
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f18
/* 01B0 */ addiu  $s0, $v0, %lo(bss_0)
/* 01B4 */ swc1   $f0, 0xC($s0)
/* 01B8 */ swc1   $f0, 0x10($s0)
/* 01BC */ swc1   $f0, 0x14($s0)
/* 01C0 */ sh     $zero, 0x0($s0)
/* 01C4 */ sh     $zero, 0x2($s0)
/* 01C8 */ sh     $zero, 0x4($s0)
/* 01CC */ swc1   $f18, 0x8($s0)
.L1D0:
/* 01D0 */ lw     $at, GOT_ro($gp)
/* 01D4 */ lw     $t9, GOT_mathRnd($gp)
/* 01D8 */ or     $a0, $zero, $zero
/* 01DC */ lwc1   $f4, %lo(ro_38)($at)
/* 01E0 */ addiu  $a1, $zero, 0x1E
/* 01E4 */ jalr   $t9
/* 01E8 */ swc1   $f4, 0x68($sp)
/* 01EC */ addiu  $t4, $v0, 0x46
/* 01F0 */ sw     $t4, 0x34($sp)
/* 01F4 */ mtc1   $zero, $f0
/* 01F8 */ lwc1   $f6, 0x8($s0)
/* 01FC */ lui    $t7, 0x8
/* 0200 */ lw     $gp, 0x18($sp)
/* 0204 */ c.lt.s $f0, $f6
/* 0208 */ addiu  $t6, $zero, 0x41
/* 020C */ addiu  $t5, $zero, 0x50
/* 0210 */ ori    $t7, $t7, 0x110
/* 0214 */ bc1f   .L224
/* 0218 */ addiu  $t9, $zero, 0xDB
/* 021C */ b      .L228
/* 0220 */ sb     $t5, 0x8C($sp)
.L224:
/* 0224 */ sb     $t6, 0x8C($sp)
.L228:
/* 0228 */ sw     $t7, 0x70($sp)
/* 022C */ lwc1   $f8, 0x8($s0)
/* 0230 */ addiu  $t8, $zero, 0x7B
/* 0234 */ c.lt.s $f0, $f8
/* 0238 */ nop
/* 023C */ bc1fl  .L250
/* 0240 */ sh     $t9, 0x6E($sp)
/* 0244 */ b      .L250
/* 0248 */ sh     $t8, 0x6E($sp)
/* 024C */ sh     $t9, 0x6E($sp)
.L250:
/* 0250 */ b      .LD60
/* 0254 */ lw     $v1, 0x70($sp)
.L258:
/* 0258 */ bnez   $s0, .L28C
/* 025C */ nop
/* 0260 */ lw     $v0, GOT_bss($gp)
/* 0264 */ lui    $at, 0x3F80
/* 0268 */ mtc1   $at, $f10
/* 026C */ addiu  $s0, $v0, %lo(bss_0)
/* 0270 */ swc1   $f0, 0xC($s0)
/* 0274 */ swc1   $f0, 0x10($s0)
/* 0278 */ swc1   $f0, 0x14($s0)
/* 027C */ sh     $zero, 0x0($s0)
/* 0280 */ sh     $zero, 0x2($s0)
/* 0284 */ sh     $zero, 0x4($s0)
/* 0288 */ swc1   $f10, 0x8($s0)
.L28C:
/* 028C */ lw     $t9, GOT_mathRnd($gp)
/* 0290 */ addiu  $a0, $zero, -0xA
/* 0294 */ addiu  $a1, $zero, 0xA
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $gp, 0x18($sp)
/* 02A4 */ mtc1   $v0, $f16
/* 02A8 */ mtc1   $zero, $f0
/* 02AC */ lw     $at, GOT_ro($gp)
/* 02B0 */ cvt.s.w $f18, $f16
/* 02B4 */ lw     $t9, GOT_mathRnd($gp)
/* 02B8 */ lwc1   $f4, %lo(ro_3C)($at)
/* 02BC */ lui    $at, 0x4170
/* 02C0 */ mtc1   $at, $f8
/* 02C4 */ addiu  $a0, $zero, 0x1
/* 02C8 */ mul.s  $f6, $f18, $f4
/* 02CC */ addiu  $a1, $zero, 0x3
/* 02D0 */ swc1   $f0, 0x60($sp)
/* 02D4 */ swc1   $f8, 0x64($sp)
/* 02D8 */ jalr   $t9
/* 02DC */ swc1   $f6, 0x5C($sp)
/* 02E0 */ lw     $gp, 0x18($sp)
/* 02E4 */ mtc1   $v0, $f10
/* 02E8 */ addiu  $a0, $zero, 0x1
/* 02EC */ lw     $at, GOT_ro($gp)
/* 02F0 */ cvt.s.w $f16, $f10
/* 02F4 */ lw     $t9, GOT_mathRnd($gp)
/* 02F8 */ lwc1   $f0, %lo(ro_40)($at)
/* 02FC */ lw     $at, GOT_ro($gp)
/* 0300 */ addiu  $a1, $zero, 0x3
/* 0304 */ lwc1   $f18, %lo(ro_44)($at)
/* 0308 */ mul.s  $f4, $f16, $f18
/* 030C */ swc1   $f4, 0x54($sp)
/* 0310 */ lwc1   $f6, 0xC($s0)
/* 0314 */ mul.s  $f8, $f6, $f0
/* 0318 */ swc1   $f8, 0x50($sp)
/* 031C */ lwc1   $f10, 0x14($s0)
/* 0320 */ neg.s  $f16, $f10
/* 0324 */ mul.s  $f18, $f16, $f0
/* 0328 */ jalr   $t9
/* 032C */ swc1   $f18, 0x58($sp)
/* 0330 */ lw     $gp, 0x18($sp)
/* 0334 */ mtc1   $v0, $f4
/* 0338 */ addiu  $t0, $zero, 0x19
/* 033C */ lw     $at, GOT_ro($gp)
/* 0340 */ cvt.s.w $f6, $f4
/* 0344 */ addiu  $t1, $zero, 0x55
/* 0348 */ lwc1   $f8, %lo(ro_48)($at)
/* 034C */ lui    $v1, 0x8
/* 0350 */ addiu  $t2, $zero, 0x5F
/* 0354 */ sw     $t0, 0x34($sp)
/* 0358 */ mul.s  $f10, $f6, $f8
/* 035C */ sb     $t1, 0x8C($sp)
/* 0360 */ ori    $v1, $v1, 0x118
/* 0364 */ sh     $t2, 0x6E($sp)
/* 0368 */ b      .LD60
/* 036C */ swc1   $f10, 0x68($sp)
.L370:
/* 0370 */ bnez   $s0, .L3A4
/* 0374 */ nop
/* 0378 */ lw     $v0, GOT_bss($gp)
/* 037C */ lui    $at, 0x3F80
/* 0380 */ mtc1   $at, $f16
/* 0384 */ addiu  $s0, $v0, %lo(bss_0)
/* 0388 */ swc1   $f0, 0xC($s0)
/* 038C */ swc1   $f0, 0x10($s0)
/* 0390 */ swc1   $f0, 0x14($s0)
/* 0394 */ sh     $zero, 0x0($s0)
/* 0398 */ sh     $zero, 0x2($s0)
/* 039C */ sh     $zero, 0x4($s0)
/* 03A0 */ swc1   $f16, 0x8($s0)
.L3A4:
/* 03A4 */ lw     $t9, GOT_mathRnd($gp)
/* 03A8 */ addiu  $a0, $zero, -0xA
/* 03AC */ addiu  $a1, $zero, 0xA
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x18($sp)
/* 03BC */ mtc1   $v0, $f18
/* 03C0 */ mtc1   $zero, $f0
/* 03C4 */ lw     $at, GOT_ro($gp)
/* 03C8 */ cvt.s.w $f4, $f18
/* 03CC */ lw     $t9, GOT_mathRnd($gp)
/* 03D0 */ lwc1   $f6, %lo(ro_4C)($at)
/* 03D4 */ lui    $at, 0x4170
/* 03D8 */ mtc1   $at, $f10
/* 03DC */ addiu  $a0, $zero, 0x1
/* 03E0 */ mul.s  $f8, $f4, $f6
/* 03E4 */ addiu  $a1, $zero, 0x3
/* 03E8 */ swc1   $f0, 0x60($sp)
/* 03EC */ swc1   $f10, 0x64($sp)
/* 03F0 */ jalr   $t9
/* 03F4 */ swc1   $f8, 0x5C($sp)
/* 03F8 */ lw     $gp, 0x18($sp)
/* 03FC */ mtc1   $v0, $f16
/* 0400 */ addiu  $a0, $zero, 0x1
/* 0404 */ lw     $at, GOT_ro($gp)
/* 0408 */ cvt.s.w $f18, $f16
/* 040C */ lw     $t9, GOT_mathRnd($gp)
/* 0410 */ lwc1   $f0, %lo(ro_50)($at)
/* 0414 */ lw     $at, GOT_ro($gp)
/* 0418 */ addiu  $a1, $zero, 0x3
/* 041C */ lwc1   $f4, %lo(ro_54)($at)
/* 0420 */ mul.s  $f6, $f18, $f4
/* 0424 */ swc1   $f6, 0x54($sp)
/* 0428 */ lwc1   $f8, 0xC($s0)
/* 042C */ mul.s  $f10, $f8, $f0
/* 0430 */ swc1   $f10, 0x50($sp)
/* 0434 */ lwc1   $f16, 0x14($s0)
/* 0438 */ neg.s  $f18, $f16
/* 043C */ mul.s  $f4, $f18, $f0
/* 0440 */ jalr   $t9
/* 0444 */ swc1   $f4, 0x58($sp)
/* 0448 */ lw     $gp, 0x18($sp)
/* 044C */ mtc1   $v0, $f6
/* 0450 */ addiu  $t3, $zero, 0x19
/* 0454 */ lw     $at, GOT_ro($gp)
/* 0458 */ cvt.s.w $f8, $f6
/* 045C */ addiu  $t4, $zero, 0x55
/* 0460 */ lwc1   $f10, %lo(ro_58)($at)
/* 0464 */ lui    $v1, 0x8
/* 0468 */ addiu  $t5, $zero, 0x5F
/* 046C */ sw     $t3, 0x34($sp)
/* 0470 */ mul.s  $f16, $f8, $f10
/* 0474 */ sb     $t4, 0x8C($sp)
/* 0478 */ ori    $v1, $v1, 0x118
/* 047C */ sh     $t5, 0x6E($sp)
/* 0480 */ b      .LD60
/* 0484 */ swc1   $f16, 0x68($sp)
.L488:
/* 0488 */ bnez   $s0, .L4BC
/* 048C */ nop
/* 0490 */ lw     $v0, GOT_bss($gp)
/* 0494 */ lui    $at, 0x3F80
/* 0498 */ mtc1   $at, $f18
/* 049C */ addiu  $s0, $v0, %lo(bss_0)
/* 04A0 */ swc1   $f0, 0xC($s0)
/* 04A4 */ swc1   $f0, 0x10($s0)
/* 04A8 */ swc1   $f0, 0x14($s0)
/* 04AC */ sh     $zero, 0x0($s0)
/* 04B0 */ sh     $zero, 0x2($s0)
/* 04B4 */ sh     $zero, 0x4($s0)
/* 04B8 */ swc1   $f18, 0x8($s0)
.L4BC:
/* 04BC */ lw     $t9, GOT_mathRnd($gp)
/* 04C0 */ addiu  $a0, $zero, -0xA
/* 04C4 */ addiu  $a1, $zero, 0xA
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lw     $gp, 0x18($sp)
/* 04D4 */ mtc1   $v0, $f4
/* 04D8 */ mtc1   $zero, $f0
/* 04DC */ lw     $at, GOT_ro($gp)
/* 04E0 */ cvt.s.w $f6, $f4
/* 04E4 */ lw     $t9, GOT_mathRnd($gp)
/* 04E8 */ lwc1   $f8, %lo(ro_5C)($at)
/* 04EC */ lui    $at, 0x4170
/* 04F0 */ mtc1   $at, $f16
/* 04F4 */ addiu  $a0, $zero, 0x1
/* 04F8 */ mul.s  $f10, $f6, $f8
/* 04FC */ addiu  $a1, $zero, 0x3
/* 0500 */ swc1   $f0, 0x60($sp)
/* 0504 */ swc1   $f16, 0x64($sp)
/* 0508 */ jalr   $t9
/* 050C */ swc1   $f10, 0x5C($sp)
/* 0510 */ lw     $gp, 0x18($sp)
/* 0514 */ mtc1   $v0, $f18
/* 0518 */ addiu  $a0, $zero, 0x1
/* 051C */ lw     $at, GOT_ro($gp)
/* 0520 */ cvt.s.w $f4, $f18
/* 0524 */ lw     $t9, GOT_mathRnd($gp)
/* 0528 */ lwc1   $f0, %lo(ro_60)($at)
/* 052C */ lw     $at, GOT_ro($gp)
/* 0530 */ addiu  $a1, $zero, 0x3
/* 0534 */ lwc1   $f6, %lo(ro_64)($at)
/* 0538 */ mul.s  $f8, $f4, $f6
/* 053C */ swc1   $f8, 0x54($sp)
/* 0540 */ lwc1   $f10, 0xC($s0)
/* 0544 */ mul.s  $f16, $f10, $f0
/* 0548 */ swc1   $f16, 0x50($sp)
/* 054C */ lwc1   $f18, 0x14($s0)
/* 0550 */ neg.s  $f4, $f18
/* 0554 */ mul.s  $f6, $f4, $f0
/* 0558 */ jalr   $t9
/* 055C */ swc1   $f6, 0x58($sp)
/* 0560 */ lw     $gp, 0x18($sp)
/* 0564 */ mtc1   $v0, $f8
/* 0568 */ addiu  $t6, $zero, 0x19
/* 056C */ lw     $at, GOT_ro($gp)
/* 0570 */ cvt.s.w $f10, $f8
/* 0574 */ addiu  $t7, $zero, 0x55
/* 0578 */ lwc1   $f16, %lo(ro_68)($at)
/* 057C */ lui    $v1, 0x8
/* 0580 */ addiu  $t8, $zero, 0x5F
/* 0584 */ sw     $t6, 0x34($sp)
/* 0588 */ mul.s  $f18, $f10, $f16
/* 058C */ sb     $t7, 0x8C($sp)
/* 0590 */ ori    $v1, $v1, 0x118
/* 0594 */ sh     $t8, 0x6E($sp)
/* 0598 */ b      .LD60
/* 059C */ swc1   $f18, 0x68($sp)
.L5A0:
/* 05A0 */ lw     $t9, GOT_mathRnd($gp)
/* 05A4 */ addiu  $a0, $zero, -0xC
/* 05A8 */ addiu  $a1, $zero, 0xC
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ lw     $gp, 0x18($sp)
/* 05B8 */ mtc1   $v0, $f4
/* 05BC */ addiu  $a0, $zero, -0xC
/* 05C0 */ lw     $at, GOT_ro($gp)
/* 05C4 */ cvt.s.w $f6, $f4
/* 05C8 */ lw     $t9, GOT_mathRnd($gp)
/* 05CC */ lwc1   $f8, %lo(ro_6C)($at)
/* 05D0 */ addiu  $a1, $zero, 0xC
/* 05D4 */ mul.s  $f10, $f6, $f8
/* 05D8 */ jalr   $t9
/* 05DC */ swc1   $f10, 0x5C($sp)
/* 05E0 */ lw     $gp, 0x18($sp)
/* 05E4 */ mtc1   $v0, $f16
/* 05E8 */ addiu  $a0, $zero, 0x5
/* 05EC */ lw     $at, GOT_ro($gp)
/* 05F0 */ cvt.s.w $f18, $f16
/* 05F4 */ lw     $t9, GOT_mathRnd($gp)
/* 05F8 */ lwc1   $f4, %lo(ro_70)($at)
/* 05FC */ lui    $at, 0x40C0
/* 0600 */ mtc1   $at, $f8
/* 0604 */ lui    $at, 0x4170
/* 0608 */ mul.s  $f6, $f18, $f4
/* 060C */ mtc1   $at, $f16
/* 0610 */ addiu  $a1, $zero, 0xA
/* 0614 */ swc1   $f16, 0x64($sp)
/* 0618 */ add.s  $f10, $f6, $f8
/* 061C */ jalr   $t9
/* 0620 */ swc1   $f10, 0x60($sp)
/* 0624 */ lw     $gp, 0x18($sp)
/* 0628 */ mtc1   $v0, $f18
/* 062C */ addiu  $t9, $zero, 0x64
/* 0630 */ lw     $at, GOT_ro($gp)
/* 0634 */ cvt.s.w $f4, $f18
/* 0638 */ addiu  $t0, $zero, 0xFF
/* 063C */ lwc1   $f6, %lo(ro_74)($at)
/* 0640 */ lw     $at, GOT_ro($gp)
/* 0644 */ addiu  $t1, $zero, 0x33
/* 0648 */ sw     $t9, 0x34($sp)
/* 064C */ mul.s  $f8, $f4, $f6
/* 0650 */ lwc1   $f10, %lo(ro_78)($at)
/* 0654 */ sb     $t0, 0x8C($sp)
/* 0658 */ addiu  $v1, $zero, 0x100
/* 065C */ sh     $t1, 0x6E($sp)
/* 0660 */ swc1   $f10, 0x68($sp)
/* 0664 */ b      .LD60
/* 0668 */ swc1   $f8, 0x58($sp)
.L66C:
/* 066C */ lw     $t9, GOT_mathRnd($gp)
/* 0670 */ addiu  $a0, $zero, -0xA
/* 0674 */ addiu  $a1, $zero, 0xA
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ lw     $gp, 0x18($sp)
/* 0684 */ mtc1   $v0, $f16
/* 0688 */ addiu  $a0, $zero, -0xA
/* 068C */ lw     $at, GOT_ro($gp)
/* 0690 */ cvt.s.w $f18, $f16
/* 0694 */ lw     $t9, GOT_mathRnd($gp)
/* 0698 */ lwc1   $f4, %lo(ro_7C)($at)
/* 069C */ addiu  $a1, $zero, 0xA
/* 06A0 */ mul.s  $f6, $f18, $f4
/* 06A4 */ jalr   $t9
/* 06A8 */ swc1   $f6, 0x5C($sp)
/* 06AC */ lw     $gp, 0x18($sp)
/* 06B0 */ mtc1   $v0, $f8
/* 06B4 */ addiu  $a0, $zero, -0xA
/* 06B8 */ lw     $at, GOT_ro($gp)
/* 06BC */ cvt.s.w $f10, $f8
/* 06C0 */ lw     $t9, GOT_mathRnd($gp)
/* 06C4 */ lwc1   $f16, %lo(ro_80)($at)
/* 06C8 */ addiu  $a1, $zero, 0xA
/* 06CC */ mul.s  $f18, $f10, $f16
/* 06D0 */ jalr   $t9
/* 06D4 */ swc1   $f18, 0x60($sp)
/* 06D8 */ lw     $gp, 0x18($sp)
/* 06DC */ mtc1   $v0, $f4
/* 06E0 */ addiu  $a0, $zero, 0x78
/* 06E4 */ lw     $at, GOT_ro($gp)
/* 06E8 */ cvt.s.w $f6, $f4
/* 06EC */ lw     $t9, GOT_mathRnd($gp)
/* 06F0 */ lwc1   $f8, %lo(ro_84)($at)
/* 06F4 */ lw     $at, GOT_ro($gp)
/* 06F8 */ addiu  $a1, $zero, 0x96
/* 06FC */ mul.s  $f10, $f6, $f8
/* 0700 */ lwc1   $f16, %lo(ro_88)($at)
/* 0704 */ swc1   $f16, 0x68($sp)
/* 0708 */ jalr   $t9
/* 070C */ swc1   $f10, 0x64($sp)
/* 0710 */ addiu  $t2, $zero, 0x1E
/* 0714 */ addiu  $t3, $zero, 0xFF
/* 0718 */ addiu  $t4, $zero, 0x5F
/* 071C */ lw     $gp, 0x18($sp)
/* 0720 */ sw     $v0, 0x34($sp)
/* 0724 */ sb     $t2, 0x8D($sp)
/* 0728 */ sb     $t3, 0x8C($sp)
/* 072C */ addiu  $v1, $zero, 0x11
/* 0730 */ b      .LD60
/* 0734 */ sh     $t4, 0x6E($sp)
.L738:
/* 0738 */ bnez   $s0, .L770
/* 073C */ sw     $v1, 0x70($sp)
/* 0740 */ lw     $v0, GOT_bss($gp)
/* 0744 */ lui    $at, 0x3F80
/* 0748 */ mtc1   $at, $f18
/* 074C */ addiu  $s0, $v0, %lo(bss_0)
/* 0750 */ swc1   $f0, 0xC($s0)
/* 0754 */ swc1   $f0, 0x10($s0)
/* 0758 */ swc1   $f0, 0x14($s0)
/* 075C */ sh     $zero, 0x0($s0)
/* 0760 */ sh     $zero, 0x2($s0)
/* 0764 */ sh     $zero, 0x4($s0)
/* 0768 */ swc1   $f18, 0x8($s0)
/* 076C */ sw     $v1, 0x70($sp)
.L770:
/* 0770 */ lwc1   $f4, 0xC($s0)
/* 0774 */ lw     $at, GOT_ro($gp)
/* 0778 */ lw     $t7, 0x70($sp)
/* 077C */ swc1   $f4, 0x5C($sp)
/* 0780 */ lwc1   $f6, 0x10($s0)
/* 0784 */ lwc1   $f10, %lo(ro_8C)($at)
/* 0788 */ lui    $at, 0x8
/* 078C */ swc1   $f6, 0x60($sp)
/* 0790 */ lwc1   $f8, 0x14($s0)
/* 0794 */ ori    $at, $at, 0x210
/* 0798 */ addiu  $t5, $zero, 0x5
/* 079C */ addiu  $t6, $zero, 0x80
/* 07A0 */ addiu  $t9, $zero, 0x26D
/* 07A4 */ or     $v1, $t7, $at
/* 07A8 */ sw     $t5, 0x34($sp)
/* 07AC */ sb     $t6, 0x8C($sp)
/* 07B0 */ sw     $v1, 0x70($sp)
/* 07B4 */ sh     $t9, 0x6E($sp)
/* 07B8 */ swc1   $f10, 0x68($sp)
/* 07BC */ b      .LD60
/* 07C0 */ swc1   $f8, 0x64($sp)
.L7C4:
/* 07C4 */ bnez   $s0, .L7F8
/* 07C8 */ nop
/* 07CC */ lw     $v0, GOT_bss($gp)
/* 07D0 */ lui    $at, 0x3F80
/* 07D4 */ mtc1   $at, $f16
/* 07D8 */ addiu  $s0, $v0, %lo(bss_0)
/* 07DC */ swc1   $f0, 0xC($s0)
/* 07E0 */ swc1   $f0, 0x10($s0)
/* 07E4 */ swc1   $f0, 0x14($s0)
/* 07E8 */ sh     $zero, 0x0($s0)
/* 07EC */ sh     $zero, 0x2($s0)
/* 07F0 */ sh     $zero, 0x4($s0)
/* 07F4 */ swc1   $f16, 0x8($s0)
.L7F8:
/* 07F8 */ lw     $t9, GOT_mathRnd($gp)
/* 07FC */ addiu  $a0, $zero, -0xC8
/* 0800 */ addiu  $a1, $zero, 0xC8
/* 0804 */ jalr   $t9
/* 0808 */ nop
/* 080C */ lw     $gp, 0x18($sp)
/* 0810 */ mtc1   $v0, $f18
/* 0814 */ lwc1   $f10, 0xC($s0)
/* 0818 */ lw     $at, GOT_ro($gp)
/* 081C */ cvt.s.w $f4, $f18
/* 0820 */ lw     $t9, GOT_mathRnd($gp)
/* 0824 */ lwc1   $f6, %lo(ro_90)($at)
/* 0828 */ addiu  $a0, $zero, -0xC8
/* 082C */ addiu  $a1, $zero, 0xC8
/* 0830 */ mul.s  $f8, $f4, $f6
/* 0834 */ add.s  $f16, $f8, $f10
/* 0838 */ swc1   $f16, 0x5C($sp)
/* 083C */ lwc1   $f18, 0x10($s0)
/* 0840 */ jalr   $t9
/* 0844 */ swc1   $f18, 0x60($sp)
/* 0848 */ lw     $gp, 0x18($sp)
/* 084C */ mtc1   $v0, $f4
/* 0850 */ lwc1   $f16, 0x14($s0)
/* 0854 */ lw     $at, GOT_ro($gp)
/* 0858 */ cvt.s.w $f6, $f4
/* 085C */ lw     $t9, GOT_mathRnd($gp)
/* 0860 */ lwc1   $f8, %lo(ro_94)($at)
/* 0864 */ addiu  $a0, $zero, 0x5
/* 0868 */ addiu  $a1, $zero, 0xC
/* 086C */ mul.s  $f10, $f6, $f8
/* 0870 */ add.s  $f18, $f10, $f16
/* 0874 */ jalr   $t9
/* 0878 */ swc1   $f18, 0x64($sp)
/* 087C */ lw     $gp, 0x18($sp)
/* 0880 */ mtc1   $v0, $f4
/* 0884 */ addiu  $t0, $zero, 0xC
/* 0888 */ lw     $at, GOT_ro($gp)
/* 088C */ cvt.s.w $f6, $f4
/* 0890 */ lw     $t9, GOT_mathRnd($gp)
/* 0894 */ lwc1   $f8, %lo(ro_98)($at)
/* 0898 */ sw     $t0, 0x34($sp)
/* 089C */ addiu  $a0, $zero, 0x96
/* 08A0 */ addiu  $a1, $zero, 0xFA
/* 08A4 */ mul.s  $f10, $f6, $f8
/* 08A8 */ jalr   $t9
/* 08AC */ swc1   $f10, 0x68($sp)
/* 08B0 */ lw     $v1, 0x70($sp)
/* 08B4 */ lui    $at, 0x8
/* 08B8 */ ori    $at, $at, 0x210
/* 08BC */ addiu  $t2, $zero, 0xE0
/* 08C0 */ or     $t1, $v1, $at
/* 08C4 */ lw     $gp, 0x18($sp)
/* 08C8 */ sb     $v0, 0x8C($sp)
/* 08CC */ or     $v1, $t1, $zero
/* 08D0 */ b      .LD60
/* 08D4 */ sh     $t2, 0x6E($sp)
.L8D8:
/* 08D8 */ bnez   $s0, .L90C
/* 08DC */ nop
/* 08E0 */ lw     $v0, GOT_bss($gp)
/* 08E4 */ lui    $at, 0x3F80
/* 08E8 */ mtc1   $at, $f16
/* 08EC */ addiu  $s0, $v0, %lo(bss_0)
/* 08F0 */ swc1   $f0, 0xC($s0)
/* 08F4 */ swc1   $f0, 0x10($s0)
/* 08F8 */ swc1   $f0, 0x14($s0)
/* 08FC */ sh     $zero, 0x0($s0)
/* 0900 */ sh     $zero, 0x2($s0)
/* 0904 */ sh     $zero, 0x4($s0)
/* 0908 */ swc1   $f16, 0x8($s0)
.L90C:
/* 090C */ lw     $t9, GOT_mathRnd($gp)
/* 0910 */ addiu  $a0, $zero, -0xA
/* 0914 */ addiu  $a1, $zero, 0xA
/* 0918 */ jalr   $t9
/* 091C */ nop
/* 0920 */ lw     $gp, 0x18($sp)
/* 0924 */ mtc1   $v0, $f18
/* 0928 */ addiu  $a0, $zero, -0x1E
/* 092C */ lw     $at, GOT_ro($gp)
/* 0930 */ cvt.s.w $f4, $f18
/* 0934 */ lw     $t9, GOT_mathRnd($gp)
/* 0938 */ lwc1   $f6, %lo(ro_9C)($at)
/* 093C */ or     $a1, $zero, $zero
/* 0940 */ mul.s  $f8, $f4, $f6
/* 0944 */ jalr   $t9
/* 0948 */ swc1   $f8, 0x5C($sp)
/* 094C */ lw     $gp, 0x18($sp)
/* 0950 */ mtc1   $v0, $f10
/* 0954 */ addiu  $a0, $zero, -0xA
/* 0958 */ lw     $at, GOT_ro($gp)
/* 095C */ cvt.s.w $f16, $f10
/* 0960 */ lw     $t9, GOT_mathRnd($gp)
/* 0964 */ lwc1   $f18, %lo(ro_A0)($at)
/* 0968 */ addiu  $a1, $zero, 0xA
/* 096C */ mul.s  $f4, $f16, $f18
/* 0970 */ jalr   $t9
/* 0974 */ swc1   $f4, 0x60($sp)
/* 0978 */ lw     $gp, 0x18($sp)
/* 097C */ mtc1   $v0, $f6
/* 0980 */ addiu  $a0, $zero, -0xF
/* 0984 */ lw     $at, GOT_ro($gp)
/* 0988 */ cvt.s.w $f8, $f6
/* 098C */ lw     $t9, GOT_mathRnd($gp)
/* 0990 */ lwc1   $f10, %lo(ro_A4)($at)
/* 0994 */ addiu  $a1, $zero, 0xF
/* 0998 */ mul.s  $f16, $f8, $f10
/* 099C */ jalr   $t9
/* 09A0 */ swc1   $f16, 0x64($sp)
/* 09A4 */ lw     $gp, 0x18($sp)
/* 09A8 */ mtc1   $v0, $f18
/* 09AC */ addiu  $a0, $zero, 0xF
/* 09B0 */ lw     $at, GOT_ro($gp)
/* 09B4 */ cvt.s.w $f4, $f18
/* 09B8 */ lw     $t9, GOT_mathRnd($gp)
/* 09BC */ lwc1   $f6, %lo(ro_A8)($at)
/* 09C0 */ addiu  $a1, $zero, 0x23
/* 09C4 */ mul.s  $f8, $f4, $f6
/* 09C8 */ jalr   $t9
/* 09CC */ swc1   $f8, 0x50($sp)
/* 09D0 */ lw     $gp, 0x18($sp)
/* 09D4 */ mtc1   $v0, $f10
/* 09D8 */ addiu  $a0, $zero, -0xF
/* 09DC */ lw     $at, GOT_ro($gp)
/* 09E0 */ cvt.s.w $f16, $f10
/* 09E4 */ lw     $t9, GOT_mathRnd($gp)
/* 09E8 */ lwc1   $f18, %lo(ro_AC)($at)
/* 09EC */ addiu  $a1, $zero, 0xF
/* 09F0 */ mul.s  $f4, $f16, $f18
/* 09F4 */ jalr   $t9
/* 09F8 */ swc1   $f4, 0x54($sp)
/* 09FC */ lw     $gp, 0x18($sp)
/* 0A00 */ mtc1   $v0, $f6
/* 0A04 */ addiu  $a0, $zero, 0x64
/* 0A08 */ lw     $at, GOT_ro($gp)
/* 0A0C */ cvt.s.w $f8, $f6
/* 0A10 */ lw     $t9, GOT_mathRnd($gp)
/* 0A14 */ lwc1   $f10, %lo(ro_B0)($at)
/* 0A18 */ addiu  $a1, $zero, 0x96
/* 0A1C */ mul.s  $f16, $f8, $f10
/* 0A20 */ jalr   $t9
/* 0A24 */ swc1   $f16, 0x58($sp)
/* 0A28 */ lw     $gp, 0x18($sp)
/* 0A2C */ mtc1   $v0, $f18
/* 0A30 */ addiu  $a0, $zero, 0x32
/* 0A34 */ lw     $at, GOT_ro($gp)
/* 0A38 */ cvt.s.w $f4, $f18
/* 0A3C */ lw     $t9, GOT_mathRnd($gp)
/* 0A40 */ lwc1   $f6, %lo(ro_B4)($at)
/* 0A44 */ addiu  $a1, $zero, 0x50
/* 0A48 */ mul.s  $f8, $f4, $f6
/* 0A4C */ jalr   $t9
/* 0A50 */ swc1   $f8, 0x68($sp)
/* 0A54 */ lw     $gp, 0x18($sp)
/* 0A58 */ sw     $v0, 0x34($sp)
/* 0A5C */ addiu  $a0, $zero, 0xA
/* 0A60 */ lw     $t9, GOT_mathRnd($gp)
/* 0A64 */ addiu  $a1, $zero, 0x1E
/* 0A68 */ jalr   $t9
/* 0A6C */ nop
/* 0A70 */ addiu  $t3, $zero, 0x218
/* 0A74 */ sb     $v0, 0x8D($sp)
/* 0A78 */ sw     $t3, 0x70($sp)
/* 0A7C */ lh     $t4, 0x4($s0)
/* 0A80 */ lw     $gp, 0x18($sp)
/* 0A84 */ addiu  $v1, $zero, 0x218
/* 0A88 */ b      .LD60
/* 0A8C */ sh     $t4, 0x6E($sp)
.LA90:
/* 0A90 */ bnez   $s0, .LAC4
/* 0A94 */ nop
/* 0A98 */ lw     $v0, GOT_bss($gp)
/* 0A9C */ lui    $at, 0x3F80
/* 0AA0 */ mtc1   $at, $f10
/* 0AA4 */ addiu  $s0, $v0, %lo(bss_0)
/* 0AA8 */ swc1   $f0, 0xC($s0)
/* 0AAC */ swc1   $f0, 0x10($s0)
/* 0AB0 */ swc1   $f0, 0x14($s0)
/* 0AB4 */ sh     $zero, 0x0($s0)
/* 0AB8 */ sh     $zero, 0x2($s0)
/* 0ABC */ sh     $zero, 0x4($s0)
/* 0AC0 */ swc1   $f10, 0x8($s0)
.LAC4:
/* 0AC4 */ lw     $t9, GOT_mathRnd($gp)
/* 0AC8 */ lh     $a1, 0x2($s0)
/* 0ACC */ jalr   $t9
/* 0AD0 */ negu   $a0, $a1
/* 0AD4 */ mtc1   $v0, $f16
/* 0AD8 */ lui    $at, 0x4120
/* 0ADC */ mtc1   $at, $f4
/* 0AE0 */ cvt.s.w $f18, $f16
/* 0AE4 */ lw     $gp, 0x18($sp)
/* 0AE8 */ lw     $t9, GOT_mathRnd($gp)
/* 0AEC */ div.s  $f6, $f18, $f4
/* 0AF0 */ swc1   $f6, 0x5C($sp)
/* 0AF4 */ lh     $a1, 0x2($s0)
/* 0AF8 */ jalr   $t9
/* 0AFC */ negu   $a0, $a1
/* 0B00 */ mtc1   $v0, $f8
/* 0B04 */ lui    $at, 0x4120
/* 0B08 */ mtc1   $at, $f16
/* 0B0C */ cvt.s.w $f10, $f8
/* 0B10 */ lw     $gp, 0x18($sp)
/* 0B14 */ lw     $t9, GOT_mathRnd($gp)
/* 0B18 */ div.s  $f18, $f10, $f16
/* 0B1C */ swc1   $f18, 0x60($sp)
/* 0B20 */ lh     $a1, 0x2($s0)
/* 0B24 */ jalr   $t9
/* 0B28 */ negu   $a0, $a1
/* 0B2C */ mtc1   $v0, $f4
/* 0B30 */ lui    $at, 0x4120
/* 0B34 */ mtc1   $at, $f8
/* 0B38 */ cvt.s.w $f6, $f4
/* 0B3C */ lw     $gp, 0x18($sp)
/* 0B40 */ addiu  $a0, $zero, 0x14
/* 0B44 */ addiu  $a1, $zero, 0x1E
/* 0B48 */ lw     $at, GOT_ro($gp)
/* 0B4C */ lw     $t9, GOT_mathRnd($gp)
/* 0B50 */ div.s  $f10, $f6, $f8
/* 0B54 */ lwc1   $f16, %lo(ro_B8)($at)
/* 0B58 */ swc1   $f16, 0x68($sp)
/* 0B5C */ jalr   $t9
/* 0B60 */ swc1   $f10, 0x64($sp)
/* 0B64 */ lui    $t5, 0x10
/* 0B68 */ ori    $v1, $t5, 0x200
/* 0B6C */ sw     $v0, 0x34($sp)
/* 0B70 */ sw     $v1, 0x70($sp)
/* 0B74 */ lh     $t6, 0x4($s0)
/* 0B78 */ lw     $gp, 0x18($sp)
/* 0B7C */ b      .LD60
/* 0B80 */ sh     $t6, 0x6E($sp)
.LB84:
/* 0B84 */ bnez   $s0, .LBB8
/* 0B88 */ nop
/* 0B8C */ lw     $v0, GOT_bss($gp)
/* 0B90 */ lui    $at, 0x3F80
/* 0B94 */ mtc1   $at, $f18
/* 0B98 */ addiu  $s0, $v0, %lo(bss_0)
/* 0B9C */ swc1   $f0, 0xC($s0)
/* 0BA0 */ swc1   $f0, 0x10($s0)
/* 0BA4 */ swc1   $f0, 0x14($s0)
/* 0BA8 */ sh     $zero, 0x0($s0)
/* 0BAC */ sh     $zero, 0x2($s0)
/* 0BB0 */ sh     $zero, 0x4($s0)
/* 0BB4 */ swc1   $f18, 0x8($s0)
.LBB8:
/* 0BB8 */ bnez   $s0, .LBC8
/* 0BBC */ nop
/* 0BC0 */ b      .LE28
/* 0BC4 */ addiu  $v0, $zero, -0x1
.LBC8:
/* 0BC8 */ lw     $t9, GOT_mathRnd($gp)
/* 0BCC */ or     $a0, $zero, $zero
/* 0BD0 */ addiu  $a1, $zero, 0x64
/* 0BD4 */ jalr   $t9
/* 0BD8 */ nop
/* 0BDC */ lw     $gp, 0x18($sp)
/* 0BE0 */ mtc1   $v0, $f4
/* 0BE4 */ or     $a0, $zero, $zero
/* 0BE8 */ lw     $at, GOT_ro($gp)
/* 0BEC */ cvt.s.w $f6, $f4
/* 0BF0 */ lw     $t9, GOT_mathRnd($gp)
/* 0BF4 */ lwc1   $f8, %lo(ro_BC)($at)
/* 0BF8 */ lui    $at, 0x3E80
/* 0BFC */ mtc1   $at, $f16
/* 0C00 */ addiu  $a1, $zero, 0x64
/* 0C04 */ mul.s  $f10, $f6, $f8
/* 0C08 */ add.s  $f18, $f10, $f16
/* 0C0C */ jalr   $t9
/* 0C10 */ swc1   $f18, 0x50($sp)
/* 0C14 */ lw     $gp, 0x18($sp)
/* 0C18 */ mtc1   $v0, $f4
/* 0C1C */ or     $a0, $zero, $zero
/* 0C20 */ lw     $at, GOT_ro($gp)
/* 0C24 */ cvt.s.w $f6, $f4
/* 0C28 */ lw     $t9, GOT_mathRnd($gp)
/* 0C2C */ lwc1   $f8, %lo(ro_C0)($at)
/* 0C30 */ lw     $at, GOT_ro($gp)
/* 0C34 */ addiu  $a1, $zero, 0x64
/* 0C38 */ mul.s  $f10, $f6, $f8
/* 0C3C */ lwc1   $f16, %lo(ro_C4)($at)
/* 0C40 */ add.s  $f18, $f10, $f16
/* 0C44 */ jalr   $t9
/* 0C48 */ swc1   $f18, 0x54($sp)
/* 0C4C */ lw     $gp, 0x18($sp)
/* 0C50 */ mtc1   $v0, $f4
/* 0C54 */ or     $a0, $s0, $zero
/* 0C58 */ lw     $at, GOT_ro($gp)
/* 0C5C */ cvt.s.w $f6, $f4
/* 0C60 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0C64 */ lwc1   $f8, %lo(ro_C8)($at)
/* 0C68 */ lw     $at, GOT_ro($gp)
/* 0C6C */ addiu  $a1, $sp, 0x50
/* 0C70 */ mul.s  $f10, $f6, $f8
/* 0C74 */ lwc1   $f16, %lo(ro_CC)($at)
/* 0C78 */ add.s  $f18, $f10, $f16
/* 0C7C */ jalr   $t9
/* 0C80 */ swc1   $f18, 0x58($sp)
/* 0C84 */ lw     $gp, 0x18($sp)
/* 0C88 */ addiu  $a0, $zero, 0x14
/* 0C8C */ addiu  $a1, $zero, 0x1E
/* 0C90 */ lw     $t9, GOT_mathRnd($gp)
/* 0C94 */ jalr   $t9
/* 0C98 */ nop
/* 0C9C */ lw     $gp, 0x18($sp)
/* 0CA0 */ mtc1   $v0, $f4
/* 0CA4 */ addiu  $t7, $zero, 0xFF
/* 0CA8 */ lw     $at, GOT_ro($gp)
/* 0CAC */ cvt.s.w $f6, $f4
/* 0CB0 */ addiu  $t9, $zero, 0xF0
/* 0CB4 */ lwc1   $f8, %lo(ro_D0)($at)
/* 0CB8 */ addiu  $t8, $zero, 0x10
/* 0CBC */ addiu  $t0, $zero, 0x138
/* 0CC0 */ lui    $v1, 0x48
/* 0CC4 */ mul.s  $f10, $f6, $f8
/* 0CC8 */ lui    $t1, 0x10
/* 0CCC */ addiu  $t2, $zero, 0x167
/* 0CD0 */ sb     $t7, 0x8C($sp)
/* 0CD4 */ sw     $t9, 0x34($sp)
/* 0CD8 */ sb     $t8, 0x8D($sp)
/* 0CDC */ sw     $t0, 0x30($sp)
/* 0CE0 */ swc1   $f10, 0x68($sp)
/* 0CE4 */ ori    $v1, $v1, 0x200
/* 0CE8 */ sw     $t1, 0x74($sp)
/* 0CEC */ b      .LD60
/* 0CF0 */ sh     $t2, 0x6E($sp)
.LCF4:
/* 0CF4 */ lw     $t9, GOT_mathRnd($gp)
/* 0CF8 */ addiu  $a0, $zero, 0x14
/* 0CFC */ addiu  $a1, $zero, 0x1E
/* 0D00 */ jalr   $t9
/* 0D04 */ nop
/* 0D08 */ lw     $gp, 0x18($sp)
/* 0D0C */ mtc1   $v0, $f16
/* 0D10 */ addiu  $t3, $zero, 0x37
/* 0D14 */ lw     $at, GOT_ro($gp)
/* 0D18 */ cvt.s.w $f18, $f16
/* 0D1C */ addiu  $t4, $zero, 0x4
/* 0D20 */ lwc1   $f4, %lo(ro_D4)($at)
/* 0D24 */ addiu  $t5, $zero, 0x10
/* 0D28 */ lui    $v1, 0x8
/* 0D2C */ addiu  $t6, $zero, 0x2
/* 0D30 */ mul.s  $f6, $f18, $f4
/* 0D34 */ addiu  $t7, $zero, 0x167
/* 0D38 */ sb     $t3, 0x8C($sp)
/* 0D3C */ sw     $t4, 0x34($sp)
/* 0D40 */ sb     $t5, 0x8D($sp)
/* 0D44 */ ori    $v1, $v1, 0x201
/* 0D48 */ sw     $t6, 0x74($sp)
/* 0D4C */ swc1   $f6, 0x68($sp)
/* 0D50 */ b      .LD60
/* 0D54 */ sh     $t7, 0x6E($sp)
.LD58:
/* 0D58 */ b      .LE28
/* 0D5C */ addiu  $v0, $zero, -0x1
.LD60:
/* 0D60 */ lw     $t9, 0x9C($sp)
/* 0D64 */ or     $v1, $v1, $t9
/* 0D68 */ andi   $v0, $v1, 0x1
/* 0D6C */ beqz   $v0, .LD8C
/* 0D70 */ sw     $v1, 0x70($sp)
/* 0D74 */ andi   $t8, $v1, 0x2
/* 0D78 */ beqz   $t8, .LD8C
/* 0D7C */ sw     $v1, 0x70($sp)
/* 0D80 */ xori   $t0, $v1, 0x2
/* 0D84 */ andi   $v0, $t0, 0x1
/* 0D88 */ sw     $t0, 0x70($sp)
.LD8C:
/* 0D8C */ beqz   $v0, .LE04
/* 0D90 */ lw     $t1, 0x24($sp)
/* 0D94 */ beqz   $t1, .LDD0
/* 0D98 */ lw     $t2, 0x2C($sp)
/* 0D9C */ lwc1   $f8, 0x5C($sp)
/* 0DA0 */ lwc1   $f10, 0x44($sp)
/* 0DA4 */ lwc1   $f18, 0x60($sp)
/* 0DA8 */ lwc1   $f4, 0x48($sp)
/* 0DAC */ add.s  $f16, $f8, $f10
/* 0DB0 */ lwc1   $f10, 0x4C($sp)
/* 0DB4 */ lwc1   $f8, 0x64($sp)
/* 0DB8 */ add.s  $f6, $f18, $f4
/* 0DBC */ swc1   $f16, 0x5C($sp)
/* 0DC0 */ add.s  $f16, $f8, $f10
/* 0DC4 */ swc1   $f6, 0x60($sp)
/* 0DC8 */ b      .LE04
/* 0DCC */ swc1   $f16, 0x64($sp)
.LDD0:
/* 0DD0 */ beqz   $t2, .LE04
/* 0DD4 */ lwc1   $f18, 0x5C($sp)
/* 0DD8 */ lwc1   $f4, 0x18($t2)
/* 0DDC */ lwc1   $f8, 0x60($sp)
/* 0DE0 */ add.s  $f6, $f18, $f4
/* 0DE4 */ lwc1   $f18, 0x64($sp)
/* 0DE8 */ swc1   $f6, 0x5C($sp)
/* 0DEC */ lwc1   $f10, 0x1C($t2)
/* 0DF0 */ add.s  $f16, $f8, $f10
/* 0DF4 */ swc1   $f16, 0x60($sp)
/* 0DF8 */ lwc1   $f4, 0x20($t2)
/* 0DFC */ add.s  $f6, $f18, $f4
/* 0E00 */ swc1   $f6, 0x64($sp)
.LE04:
/* 0E04 */ lw     $t3, GOT_gDLL_expgfx($gp)
/* 0E08 */ addiu  $a0, $sp, 0x2C
/* 0E0C */ addiu  $a1, $zero, -0x1
/* 0E10 */ lw     $t3, 0x0($t3)
/* 0E14 */ lw     $t4, 0x0($t3)
/* 0E18 */ lw     $t9, 0x8($t4)  # gDLL_expgfx[1]
/* 0E1C */ jalr   $t9
/* 0E20 */ nop
/* 0E24 */ lw     $gp, 0x18($sp)
.LE28:
/* 0E28 */ lw     $ra, 0x1C($sp)
/* 0E2C */ lw     $s0, 0x14($sp)
/* 0E30 */ addiu  $sp, $sp, 0x90
/* 0E34 */ jr     $ra
/* 0E38 */ nop
/* 0E3C */ nop

dll_rodata
jtbl_0:
    .gpword .L16C
    .gpword .L19C
    .gpword .L258
    .gpword .L370
    .gpword .L488
    .gpword .L5A0
    .gpword .L66C
    .gpword .L738
    .gpword .L7C4
    .gpword .L8D8
    .gpword .LA90
    .gpword .LB84
    .gpword .LCF4
ro_34:
    .word 0x3AD1B717  # 0.0016f
ro_38:
    .word 0x3CCCCCCD  # 0.025f
ro_3C:
    .word 0x3F19999A  # 0.6f
ro_40:
    .word 0x3F19999A  # 0.6f
ro_44:
    .word 0x3DCCCCCD  # 0.1f
ro_48:
    .word 0x3AD1B717  # 0.0016f
ro_4C:
    .word 0x3F19999A  # 0.6f
ro_50:
    .word 0x3ECCCCCD  # 0.4f
ro_54:
    .word 0x3DCCCCCD  # 0.1f
ro_58:
    .word 0x3AEBEDFA  # 0.0018f
ro_5C:
    .word 0x3F19999A  # 0.6f
ro_60:
    .word 0x3E4CCCCD  # 0.2f
ro_64:
    .word 0x3DCCCCCD  # 0.1f
ro_68:
    .word 0x3B102DE0  # 0.0022f
ro_6C:
    .word 0x3DCCCCCD  # 0.1f
ro_70:
    .word 0x3DCCCCCD  # 0.1f
ro_74:
    .word 0x3B9374BC  # 0.0045f
ro_78:
    .word 0x3AD844D0  # 0.00165f
ro_7C:
    .word 0x3E3851EC  # 0.18f
ro_80:
    .word 0x3E3851EC  # 0.18f
ro_84:
    .word 0x3E3851EC  # 0.18f
ro_88:
    .word 0x3CA3D70A  # 0.02f
ro_8C:
    .word 0x3CA3D70A  # 0.02f
ro_90:
    .word 0x3A83126F  # 0.001f
ro_94:
    .word 0x3A83126F  # 0.001f
ro_98:
    .word 0x38D1B717  # 0.0001f
ro_9C:
    .word 0x3E3851EC  # 0.18f
ro_A0:
    .word 0x3E3851EC  # 0.18f
ro_A4:
    .word 0x3E3851EC  # 0.18f
ro_A8:
    .word 0x3CA3D70A  # 0.02f
ro_AC:
    .word 0x3AC49BA6  # 0.0015f
ro_B0:
    .word 0x3CA3D70A  # 0.02f
ro_B4:
    .word 0x38FBA882  # 0.00012f
ro_B8:
    .word 0x3BA3D70A  # 0.005f
ro_BC:
    .word 0x3B449BA6  # 0.003f
ro_C0:
    .word 0x3B03126F  # 0.002f
ro_C4:
    .word 0x3CA3D70A  # 0.02f
ro_C8:
    .word 0x3B03126F  # 0.002f
ro_CC:
    .word 0x3CA3D70A  # 0.02f
ro_D0:
    .word 0x3827C5AC  # 4e-05f
ro_D4:
    .word 0x38D1B717  # 0.0001f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x20
