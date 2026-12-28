# DLL 12 (id 0xC): minic ("minic error %d null")
# text 0x3D60, rodata 0x50, data 0x230, bss 0x0
.include "dll.inc"

dll_header 10, 1, 1
dll_ctor   minic_ctor
dll_dtor   minic_dtor
dll_export minicStart  # 0
dll_export minicReset  # 1
dll_export minicUpdate  # 2
dll_export minicDraw  # 3
dll_export minicFree  # 4
dll_export minicSetSun  # 5
dll_export minicSetActive  # 6
dll_export minicSetLayerAngle  # 7
dll_export minicSetRingAngle  # 8
dll_export minicSetWind  # 9
dll_header_end

dll_got
got_import D_80092A84, 0x10
got_import gDLL_gameplay, 0x14
got_import texFreeTexture, 0x18
got_import texLoad, 0x1C
got_import mmAlloc, 0x20
got_import mathRnd, 0x24
got_import mathSinF, 0x28
got_import mathCosF, 0x2C
got_import D_8008C958, 0x30
got_import gDLL_newday, 0x34
got_import lightGetAmbient, 0x38
got_import gDLL_newfog, 0x3C
got_import camGetView, 0x40
got_import texSetup, 0x44
got_import dlSetPrimColour, 0x48
got_import dlSetOtherMode, 0x4C
got_import camPushTransform, 0x50
got_import dlTriangles, 0x54
got_import dlSetEnvColour, 0x58
got_import D_8008C950, 0x5C
got_import mmFree, 0x60
got_import sqrtf, 0x64
dll_gp_relocs
    .word minic_ctor
    .word minicStart
    .word minicReset
    .word minicUpdate
    .word minicDraw
    .word minicFree
    .word minicSetActive
    .word minicSetSun
    .word minicSetLayerAngle
    .word minicSetRingAngle
    .word minicSetWind
    .word minicLoadSet1
    .word minicLoadSet2
    .word minicFreeTextures
    .word minicAngle
dll_data_relocs
dll_got_end

dll_text

glabel minic_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $v0, GOT_D_80092A84($gp)
/* 0014 */ addiu  $v1, $zero, -0x1
/* 0018 */ sw     $v1, 0x0($v0)
/* 001C */ sw     $v1, 0x4($v0)
/* 0020 */ jr     $ra
/* 0024 */ nop

glabel minic_dtor
/* 0028 */ sw     $a0, 0x0($sp)
/* 002C */ jr     $ra
/* 0030 */ nop

# Starts, changes or ends a rain or snow record of ENVFXACT.
# export 0
glabel minicStart
/* 0034 */ lui    $gp, 0x0
/* 0038 */ ori    $gp, $gp, 0x0
/* 003C */ nop
/* 0040 */ addiu  $sp, $sp, -0x90
/* 0044 */ sw     $s0, 0x20($sp)
/* 0048 */ or     $s0, $a2, $zero
/* 004C */ sw     $ra, 0x3C($sp)
/* 0050 */ sw     $gp, 0x38($sp)
/* 0054 */ sw     $s5, 0x34($sp)
/* 0058 */ sw     $s4, 0x30($sp)
/* 005C */ sw     $s3, 0x2C($sp)
/* 0060 */ sw     $s2, 0x28($sp)
/* 0064 */ sw     $s1, 0x24($sp)
/* 0068 */ sdc1   $f20, 0x18($sp)
/* 006C */ sw     $a0, 0x90($sp)
/* 0070 */ sw     $a1, 0x94($sp)
/* 0074 */ sw     $a3, 0x9C($sp)
/* 0078 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 007C */ lw     $t6, 0x0($t6)
/* 0080 */ lw     $t7, 0x0($t6)
/* 0084 */ lw     $t9, 0x9C($t7)  # gDLL_gameplay[38]
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x38($sp)
/* 0094 */ addiu  $t8, $sp, 0x54
/* 0098 */ addiu  $s3, $sp, 0x4C
/* 009C */ lw     $t2, GOT_data($gp)
/* 00A0 */ lw     $t6, GOT_data($gp)
/* 00A4 */ addiu  $t2, $t2, %lo(data_1E0)
/* 00A8 */ lw     $at, 0x0($t2)
/* 00AC */ lw     $t5, 0x4($t2)
/* 00B0 */ addiu  $t6, $t6, %lo(data_1F4)
/* 00B4 */ sw     $at, 0x0($t8)
/* 00B8 */ lw     $at, 0x8($t2)
/* 00BC */ sw     $t5, 0x4($t8)
/* 00C0 */ lw     $t5, 0xC($t2)
/* 00C4 */ sw     $at, 0x8($t8)
/* 00C8 */ lhu    $at, 0x10($t2)
/* 00CC */ sw     $t5, 0xC($t8)
/* 00D0 */ sh     $at, 0x10($t8)
/* 00D4 */ lw     $at, 0x0($t6)
/* 00D8 */ sw     $at, 0x0($s3)
/* 00DC */ lw     $t4, 0x4($t6)
/* 00E0 */ beqz   $s0, .LD7C
/* 00E4 */ sw     $t4, 0x4($s3)
/* 00E8 */ lw     $s2, GOT_data($gp)
/* 00EC */ addiu  $s2, $s2, %lo(data_0)
/* 00F0 */ lw     $v1, 0x0($s2)
/* 00F4 */ beql   $v1, $zero, .LD80
/* 00F8 */ lw     $ra, 0x3C($sp)
/* 00FC */ lbu    $a0, 0x58($s0)
/* 0100 */ andi   $t3, $a0, 0x2
/* 0104 */ beqz   $t3, .LC30
/* 0108 */ andi   $t2, $a0, 0x20
/* 010C */ lh     $t8, 0x24($s0)
/* 0110 */ addiu  $s5, $zero, 0x1
/* 0114 */ lui    $at, 0x4270
/* 0118 */ addiu  $t2, $t8, -0x1
/* 011C */ sh     $t2, 0x6($v0)
/* 0120 */ lbu    $v1, 0x59($s0)
/* 0124 */ andi   $t5, $v1, 0x1
/* 0128 */ beqz   $t5, .L460
/* 012C */ andi   $t6, $v1, 0x2
/* 0130 */ lw     $v0, GOT_D_80092A84($gp)
/* 0134 */ mtc1   $at, $f2
/* 0138 */ lui    $at, 0x4120
/* 013C */ lhu    $t7, 0xA2($sp)
/* 0140 */ lw     $t9, 0x4($v0)
/* 0144 */ mtc1   $at, $f16
/* 0148 */ lw     $at, GOT_data($gp)
/* 014C */ sw     $t7, 0x4($v0)
/* 0150 */ sw     $t9, 0x0($v0)
/* 0154 */ sw     $s5, %lo(data_1BC)($at)
/* 0158 */ lw     $t4, 0x0($s2)
/* 015C */ lhu    $t6, 0x2A($s0)
/* 0160 */ addiu  $a0, $zero, 0x1
/* 0164 */ mtc1   $zero, $f20
/* 0168 */ sw     $t6, 0xA8($t4)
/* 016C */ lw     $t8, 0x0($s2)
/* 0170 */ lhu    $t3, 0x2C($s0)
/* 0174 */ lui    $at, 0x4F00
/* 0178 */ sw     $t3, 0xAC($t8)
/* 017C */ lw     $t2, 0x0($s2)
/* 0180 */ sb     $a0, 0x144($t2)
/* 0184 */ lw     $t5, 0x0($s2)
/* 0188 */ cfc1   $t2, $31
/* 018C */ sb     $zero, 0x145($t5)
/* 0190 */ lw     $t9, 0x0($s2)
/* 0194 */ addiu  $t5, $zero, 0x1
/* 0198 */ ctc1   $t5, $31
/* 019C */ sw     $zero, 0xB8($t9)
/* 01A0 */ lw     $t7, 0x0($s2)
/* 01A4 */ sw     $zero, 0xBC($t7)
/* 01A8 */ lw     $t6, 0x0($s2)
/* 01AC */ swc1   $f20, 0xEC($t6)
/* 01B0 */ lw     $t4, 0x0($s2)
/* 01B4 */ swc1   $f20, 0xF0($t4)
/* 01B8 */ lw     $t8, 0x0($s2)
/* 01BC */ lhu    $t3, 0x26($s0)
/* 01C0 */ sh     $t3, 0xFC($t8)
/* 01C4 */ lwc1   $f4, 0x4($s0)
/* 01C8 */ cvt.w.s $f6, $f4
/* 01CC */ cfc1   $t5, $31
/* 01D0 */ nop
/* 01D4 */ andi   $t5, $t5, 0x78
/* 01D8 */ beql   $t5, $zero, .L228
/* 01DC */ mfc1   $t5, $f6
/* 01E0 */ mtc1   $at, $f6
/* 01E4 */ addiu  $t5, $zero, 0x1
/* 01E8 */ sub.s  $f6, $f4, $f6
/* 01EC */ ctc1   $t5, $31
/* 01F0 */ nop
/* 01F4 */ cvt.w.s $f6, $f6
/* 01F8 */ cfc1   $t5, $31
/* 01FC */ nop
/* 0200 */ andi   $t5, $t5, 0x78
/* 0204 */ bnez   $t5, .L21C
/* 0208 */ nop
/* 020C */ mfc1   $t5, $f6
/* 0210 */ lui    $at, 0x8000
/* 0214 */ b      .L234
/* 0218 */ or     $t5, $t5, $at
.L21C:
/* 021C */ b      .L234
/* 0220 */ addiu  $t5, $zero, -0x1
/* 0224 */ mfc1   $t5, $f6
.L228:
/* 0228 */ nop
/* 022C */ bltz   $t5, .L21C
/* 0230 */ nop
.L234:
/* 0234 */ lw     $t9, 0x0($s2)
/* 0238 */ ctc1   $t2, $31
/* 023C */ lui    $at, 0x4080
/* 0240 */ sb     $t5, 0x146($t9)
/* 0244 */ lw     $v1, 0x0($s2)
/* 0248 */ lw     $t7, 0xA8($v1)
/* 024C */ mtc1   $t7, $f8
/* 0250 */ nop
/* 0254 */ cvt.s.w $f10, $f8
/* 0258 */ div.s  $f18, $f10, $f16
/* 025C */ mul.s  $f0, $f18, $f2
/* 0260 */ c.le.s $f0, $f2
/* 0264 */ nop
/* 0268 */ bc1fl  .L278
/* 026C */ lbu    $t6, 0x146($v1)
/* 0270 */ mov.s  $f0, $f2
/* 0274 */ lbu    $t6, 0x146($v1)
.L278:
/* 0278 */ mtc1   $at, $f12
/* 027C */ lui    $at, 0x3F80
/* 0280 */ mtc1   $t6, $f4
/* 0284 */ mtc1   $at, $f14
/* 0288 */ bgez   $t6, .L2A0
/* 028C */ cvt.s.w $f6, $f4
/* 0290 */ lui    $at, 0x4F80
/* 0294 */ mtc1   $at, $f8
/* 0298 */ nop
/* 029C */ add.s  $f6, $f6, $f8
.L2A0:
/* 02A0 */ lwc1   $f10, 0xC4($v1)
/* 02A4 */ lui    $at, 0x437F
/* 02A8 */ sub.s  $f18, $f6, $f10
/* 02AC */ mtc1   $at, $f6
/* 02B0 */ lui    $at, 0x4040
/* 02B4 */ div.s  $f4, $f18, $f0
/* 02B8 */ mul.s  $f8, $f4, $f12
/* 02BC */ swc1   $f8, 0xD4($v1)
/* 02C0 */ lw     $v1, 0x0($s2)
/* 02C4 */ lwc1   $f10, 0xCC($v1)
/* 02C8 */ sub.s  $f18, $f6, $f10
/* 02CC */ div.s  $f6, $f14, $f0
/* 02D0 */ div.s  $f4, $f18, $f0
/* 02D4 */ mtc1   $at, $f18
/* 02D8 */ mul.s  $f8, $f4, $f12
/* 02DC */ swc1   $f8, 0xDC($v1)
/* 02E0 */ lw     $t4, 0x0($s2)
/* 02E4 */ swc1   $f6, 0xD0($t4)
/* 02E8 */ lwc1   $f10, 0x8($s0)
/* 02EC */ lw     $t3, 0x0($s2)
/* 02F0 */ div.s  $f4, $f10, $f18
/* 02F4 */ swc1   $f4, 0xE0($t3)
/* 02F8 */ lw     $t8, 0x0($s2)
/* 02FC */ swc1   $f20, 0xE4($t8)
/* 0300 */ lbu    $t2, 0x59($s0)
/* 0304 */ andi   $t5, $t2, 0x4
/* 0308 */ beqz   $t5, .L328
/* 030C */ nop
/* 0310 */ lw     $at, GOT_data($gp)
/* 0314 */ addiu  $t9, $zero, 0x28
/* 0318 */ sw     $t9, %lo(data_1CC)($at)
/* 031C */ lw     $t7, 0x0($s2)
/* 0320 */ b      .L33C
/* 0324 */ sb     $zero, 0x140($t7)
.L328:
/* 0328 */ lw     $at, GOT_data($gp)
/* 032C */ addiu  $t6, $zero, -0x28
/* 0330 */ sw     $t6, %lo(data_1CC)($at)
/* 0334 */ lw     $t4, 0x0($s2)
/* 0338 */ sb     $a0, 0x140($t4)
.L33C:
/* 033C */ lbu    $v0, 0x5D($s0)
/* 0340 */ slti   $at, $v0, 0x9
/* 0344 */ beql   $at, $zero, .L3C4
/* 0348 */ lw     $v1, 0x0($s2)
/* 034C */ lw     $v1, 0x0($s2)
/* 0350 */ lh     $t3, 0xFA($v1)
/* 0354 */ beql   $v0, $t3, .L3C4
/* 0358 */ lw     $v1, 0x0($s2)
/* 035C */ lw     $a0, 0x90($v1)
/* 0360 */ beql   $a0, $zero, .L380
/* 0364 */ sw     $zero, 0x90($v1)
/* 0368 */ lw     $t9, GOT_texFreeTexture($gp)
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $gp, 0x38($sp)
/* 0378 */ lw     $v1, 0x0($s2)
/* 037C */ sw     $zero, 0x90($v1)
.L380:
/* 0380 */ lw     $t2, 0x0($s2)
/* 0384 */ lbu    $t8, 0x5D($s0)
/* 0388 */ lw     $t6, GOT_data($gp)
/* 038C */ sh     $t8, 0xFA($t2)
/* 0390 */ lw     $t5, 0x0($s2)
/* 0394 */ addiu  $t6, $t6, %lo(data_4)
/* 0398 */ lh     $t9, 0xFA($t5)
/* 039C */ sll    $t7, $t9, 1
/* 03A0 */ lw     $t9, GOT_texLoad($gp)
/* 03A4 */ addu   $t4, $t7, $t6
/* 03A8 */ lh     $a0, 0x0($t4)
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ lw     $t3, 0x0($s2)
/* 03B8 */ lw     $gp, 0x38($sp)
/* 03BC */ sw     $v0, 0x90($t3)
/* 03C0 */ lw     $v1, 0x0($s2)
.L3C4:
/* 03C4 */ lbu    $s1, 0x5A($s0)
/* 03C8 */ lb     $t8, 0x147($v1)
/* 03CC */ beql   $s1, $t8, .L408
/* 03D0 */ lbu    $s1, 0x5B($s0)
/* 03D4 */ beql   $s1, $zero, .L400
/* 03D8 */ sb     $s1, 0x147($v1)
/* 03DC */ lw     $t9, GOT_text($gp)
/* 03E0 */ or     $a0, $s1, $zero
/* 03E4 */ addiu  $t9, $t9, %lo(minicLoadSet1)
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x38($sp)
/* 03F4 */ lw     $v1, 0x0($s2)
/* 03F8 */ lbu    $s1, 0x5A($s0)
/* 03FC */ sb     $s1, 0x147($v1)
.L400:
/* 0400 */ lw     $v1, 0x0($s2)
/* 0404 */ lbu    $s1, 0x5B($s0)
.L408:
/* 0408 */ lb     $t2, 0x148($v1)
/* 040C */ beql   $s1, $t2, .L458
/* 0410 */ lhu    $t7, 0x28($s0)
/* 0414 */ beql   $s1, $zero, .L440
/* 0418 */ sb     $s1, 0x148($v1)
/* 041C */ lw     $t9, GOT_text($gp)
/* 0420 */ or     $a0, $s1, $zero
/* 0424 */ addiu  $t9, $t9, %lo(minicLoadSet2)
/* 0428 */ jalr   $t9
/* 042C */ nop
/* 0430 */ lw     $gp, 0x38($sp)
/* 0434 */ lw     $v1, 0x0($s2)
/* 0438 */ lbu    $s1, 0x5B($s0)
/* 043C */ sb     $s1, 0x148($v1)
.L440:
/* 0440 */ lw     $t5, 0x0($s2)
/* 0444 */ sh     $zero, 0xF6($t5)
/* 0448 */ lw     $t9, 0x0($s2)
/* 044C */ sh     $zero, 0xF8($t9)
/* 0450 */ lw     $v1, 0x0($s2)
/* 0454 */ lhu    $t7, 0x28($s0)
.L458:
/* 0458 */ b      .LD7C
/* 045C */ sh     $t7, 0xF4($v1)
.L460:
/* 0460 */ beqz   $t6, .LD7C
/* 0464 */ lui    $at, 0x4270
/* 0468 */ mtc1   $at, $f2
/* 046C */ lui    $at, 0x4120
/* 0470 */ mtc1   $at, $f16
/* 0474 */ lw     $at, GOT_data($gp)
/* 0478 */ addiu  $s5, $zero, 0x1
/* 047C */ addiu  $a0, $zero, 0x1
/* 0480 */ sw     $s5, %lo(data_1B8)($at)
/* 0484 */ lw     $t3, 0x0($s2)
/* 0488 */ lhu    $t4, 0x2A($s0)
/* 048C */ sw     $t4, 0xA0($t3)
/* 0490 */ lw     $t2, 0x0($s2)
/* 0494 */ lhu    $t8, 0x2C($s0)
/* 0498 */ cfc1   $t4, $31
/* 049C */ addiu  $t3, $zero, 0x1
/* 04A0 */ sw     $t8, 0xA4($t2)
/* 04A4 */ lw     $t5, 0x0($s2)
/* 04A8 */ ctc1   $t3, $31
/* 04AC */ sb     $a0, 0x141($t5)
/* 04B0 */ lw     $t9, 0x0($s2)
/* 04B4 */ sb     $zero, 0x142($t9)
/* 04B8 */ lw     $t6, 0x0($s2)
/* 04BC */ lhu    $t7, 0x26($s0)
/* 04C0 */ sh     $t7, 0xFE($t6)
/* 04C4 */ lwc1   $f8, 0x4($s0)
/* 04C8 */ cvt.w.s $f6, $f8
/* 04CC */ cfc1   $t3, $31
/* 04D0 */ nop
/* 04D4 */ andi   $t3, $t3, 0x78
/* 04D8 */ beqz   $t3, .L524
/* 04DC */ lui    $at, 0x4F00
/* 04E0 */ mtc1   $at, $f6
/* 04E4 */ addiu  $t3, $zero, 0x1
/* 04E8 */ sub.s  $f6, $f8, $f6
/* 04EC */ ctc1   $t3, $31
/* 04F0 */ nop
/* 04F4 */ cvt.w.s $f6, $f6
/* 04F8 */ cfc1   $t3, $31
/* 04FC */ nop
/* 0500 */ andi   $t3, $t3, 0x78
/* 0504 */ bnez   $t3, .L51C
/* 0508 */ nop
/* 050C */ mfc1   $t3, $f6
/* 0510 */ lui    $at, 0x8000
/* 0514 */ b      .L534
/* 0518 */ or     $t3, $t3, $at
.L51C:
/* 051C */ b      .L534
/* 0520 */ addiu  $t3, $zero, -0x1
.L524:
/* 0524 */ mfc1   $t3, $f6
/* 0528 */ nop
/* 052C */ bltz   $t3, .L51C
/* 0530 */ nop
.L534:
/* 0534 */ lw     $t8, 0x0($s2)
/* 0538 */ ctc1   $t4, $31
/* 053C */ sb     $t3, 0x143($t8)
/* 0540 */ lw     $v1, 0x0($s2)
/* 0544 */ lw     $t2, 0xA0($v1)
/* 0548 */ mtc1   $t2, $f10
/* 054C */ nop
/* 0550 */ cvt.s.w $f18, $f10
/* 0554 */ div.s  $f4, $f18, $f16
/* 0558 */ mul.s  $f0, $f4, $f2
/* 055C */ c.le.s $f0, $f2
/* 0560 */ nop
/* 0564 */ bc1fl  .L574
/* 0568 */ lbu    $t5, 0x143($v1)
/* 056C */ mov.s  $f0, $f2
/* 0570 */ lbu    $t5, 0x143($v1)
.L574:
/* 0574 */ lui    $at, 0x3F80
/* 0578 */ mtc1   $at, $f14
/* 057C */ mtc1   $t5, $f8
/* 0580 */ bgez   $t5, .L598
/* 0584 */ cvt.s.w $f6, $f8
/* 0588 */ lui    $at, 0x4F80
/* 058C */ mtc1   $at, $f10
/* 0590 */ nop
/* 0594 */ add.s  $f6, $f6, $f10
.L598:
/* 0598 */ lwc1   $f18, 0xC8($v1)
/* 059C */ sub.s  $f4, $f6, $f18
/* 05A0 */ div.s  $f8, $f4, $f0
/* 05A4 */ swc1   $f8, 0xD8($v1)
/* 05A8 */ lw     $t9, 0x0($s2)
/* 05AC */ lwc1   $f10, 0x8($s0)
/* 05B0 */ swc1   $f10, 0xE8($t9)
/* 05B4 */ lw     $v1, 0x0($s2)
/* 05B8 */ lwc1   $f2, 0xE8($v1)
/* 05BC */ c.lt.s $f2, $f14
/* 05C0 */ nop
/* 05C4 */ bc1fl  .L5DC
/* 05C8 */ div.s  $f6, $f16, $f2
/* 05CC */ swc1   $f14, 0xE8($v1)
/* 05D0 */ lw     $v1, 0x0($s2)
/* 05D4 */ lwc1   $f2, 0xE8($v1)
/* 05D8 */ div.s  $f6, $f16, $f2
.L5DC:
/* 05DC */ lw     $at, GOT_data($gp)
/* 05E0 */ swc1   $f6, %lo(data_1C0)($at)
/* 05E4 */ lw     $at, GOT_ro($gp)
/* 05E8 */ lwc1   $f18, 0xE8($v1)
/* 05EC */ lwc1   $f4, %lo(ro_18)($at)
/* 05F0 */ lw     $at, GOT_data($gp)
/* 05F4 */ mul.s  $f8, $f18, $f4
/* 05F8 */ swc1   $f8, %lo(data_1C4)($at)
/* 05FC */ lw     $at, GOT_ro($gp)
/* 0600 */ lwc1   $f6, 0xE8($v1)
/* 0604 */ lwc1   $f10, %lo(ro_1C)($at)
/* 0608 */ lui    $at, 0x437F
/* 060C */ mtc1   $at, $f4
/* 0610 */ div.s  $f18, $f10, $f6
/* 0614 */ lw     $at, GOT_data($gp)
/* 0618 */ div.s  $f8, $f4, $f18
/* 061C */ swc1   $f8, %lo(data_1C8)($at)
/* 0620 */ lb     $t7, 0x147($v1)
/* 0624 */ lbu    $s1, 0x5A($s0)
/* 0628 */ beql   $s1, $t7, .L664
/* 062C */ lbu    $s1, 0x5B($s0)
/* 0630 */ beql   $s1, $zero, .L65C
/* 0634 */ sb     $s1, 0x147($v1)
/* 0638 */ lw     $t9, GOT_text($gp)
/* 063C */ or     $a0, $s1, $zero
/* 0640 */ addiu  $t9, $t9, %lo(minicLoadSet1)
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ lw     $gp, 0x38($sp)
/* 0650 */ lw     $v1, 0x0($s2)
/* 0654 */ lbu    $s1, 0x5A($s0)
/* 0658 */ sb     $s1, 0x147($v1)
.L65C:
/* 065C */ lw     $v1, 0x0($s2)
/* 0660 */ lbu    $s1, 0x5B($s0)
.L664:
/* 0664 */ lb     $t6, 0x148($v1)
/* 0668 */ beq    $s1, $t6, .L6B0
/* 066C */ nop
/* 0670 */ beql   $s1, $zero, .L69C
/* 0674 */ sb     $s1, 0x148($v1)
/* 0678 */ lw     $t9, GOT_text($gp)
/* 067C */ or     $a0, $s1, $zero
/* 0680 */ addiu  $t9, $t9, %lo(minicLoadSet2)
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ lw     $gp, 0x38($sp)
/* 0690 */ lw     $v1, 0x0($s2)
/* 0694 */ lbu    $s1, 0x5B($s0)
/* 0698 */ sb     $s1, 0x148($v1)
.L69C:
/* 069C */ lw     $t4, 0x0($s2)
/* 06A0 */ sh     $zero, 0xF6($t4)
/* 06A4 */ lw     $t3, 0x0($s2)
/* 06A8 */ sh     $zero, 0xF8($t3)
/* 06AC */ lw     $v1, 0x0($s2)
.L6B0:
/* 06B0 */ lw     $v0, GOT_data($gp)
/* 06B4 */ lw     $a0, GOT_data($gp)
/* 06B8 */ addiu  $v0, $v0, %lo(data_118)
/* 06BC */ addiu  $a0, $a0, %lo(data_120)
.L6C0:
/* 06C0 */ addiu  $v0, $v0, 0x1
/* 06C4 */ sltu   $at, $v0, $a0
/* 06C8 */ bnez   $at, .L6C0
/* 06CC */ sb     $zero, -0x1($v0)
/* 06D0 */ lhu    $t8, 0x28($s0)
/* 06D4 */ lui    $s4, 0xFF
/* 06D8 */ ori    $s4, $s4, 0xFF
/* 06DC */ sh     $t8, 0xF4($v1)
/* 06E0 */ lw     $t2, 0x0($s2)
/* 06E4 */ or     $a1, $s4, $zero
/* 06E8 */ or     $a2, $zero, $zero
/* 06EC */ sw     $zero, 0x88($t2)
/* 06F0 */ lw     $t5, 0x0($s2)
/* 06F4 */ lh     $a0, 0xF4($t5)
/* 06F8 */ sll    $t9, $a0, 2
/* 06FC */ addu   $t9, $t9, $a0
/* 0700 */ sll    $a0, $t9, 3
/* 0704 */ lw     $t9, GOT_mmAlloc($gp)
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lw     $t7, 0x0($s2)
/* 0714 */ lw     $gp, 0x38($sp)
/* 0718 */ or     $s1, $zero, $zero
/* 071C */ sw     $v0, 0x88($t7)
/* 0720 */ lw     $t9, GOT_texLoad($gp)
/* 0724 */ addiu  $a0, $zero, 0x55
/* 0728 */ jalr   $t9
/* 072C */ nop
/* 0730 */ lw     $t6, 0x0($s2)
/* 0734 */ lw     $gp, 0x38($sp)
/* 0738 */ or     $a1, $s4, $zero
/* 073C */ sw     $v0, 0x8C($t6)
/* 0740 */ lw     $t4, 0x0($s2)
/* 0744 */ lw     $t9, GOT_mmAlloc($gp)
/* 0748 */ or     $a2, $zero, $zero
/* 074C */ lh     $t3, 0xF4($t4)
/* 0750 */ jalr   $t9
/* 0754 */ sll    $a0, $t3, 6
/* 0758 */ lw     $t2, 0x0($s2)
/* 075C */ lw     $gp, 0x38($sp)
/* 0760 */ or     $a1, $s4, $zero
/* 0764 */ sw     $v0, 0x80($t2)
/* 0768 */ lw     $t5, 0x0($s2)
/* 076C */ or     $a2, $zero, $zero
/* 0770 */ lh     $t9, 0xF4($t5)
/* 0774 */ sll    $a0, $t9, 6
/* 0778 */ lw     $t9, GOT_mmAlloc($gp)
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ lw     $t6, 0x0($s2)
/* 0788 */ lw     $gp, 0x38($sp)
/* 078C */ or     $a1, $s4, $zero
/* 0790 */ sw     $v0, 0x84($t6)
/* 0794 */ lw     $t4, 0x0($s2)
/* 0798 */ lw     $t9, GOT_mmAlloc($gp)
/* 079C */ or     $a2, $zero, $zero
/* 07A0 */ lh     $t3, 0xF4($t4)
/* 07A4 */ jalr   $t9
/* 07A8 */ sll    $a0, $t3, 5
/* 07AC */ lw     $t2, 0x0($s2)
/* 07B0 */ lw     $gp, 0x38($sp)
/* 07B4 */ or     $a1, $s4, $zero
/* 07B8 */ sw     $v0, 0x8($t2)
/* 07BC */ lw     $t5, 0x0($s2)
/* 07C0 */ or     $a2, $zero, $zero
/* 07C4 */ lh     $t9, 0xF4($t5)
/* 07C8 */ sll    $a0, $t9, 5
/* 07CC */ lw     $t9, GOT_mmAlloc($gp)
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ lw     $t6, 0x0($s2)
/* 07DC */ lw     $gp, 0x38($sp)
/* 07E0 */ or     $s4, $zero, $zero
/* 07E4 */ sw     $v0, 0xC($t6)
/* 07E8 */ lw     $v1, 0x0($s2)
/* 07EC */ lh     $t4, 0xF4($v1)
/* 07F0 */ blez   $t4, .L95C
/* 07F4 */ nop
/* 07F8 */ mtc1   $zero, $f20
/* 07FC */ or     $s0, $zero, $zero
/* 0800 */ lw     $t3, 0x88($v1)
.L804:
/* 0804 */ or     $a0, $zero, $zero
/* 0808 */ addiu  $a1, $zero, 0x7
/* 080C */ addu   $t8, $t3, $s0
/* 0810 */ sw     $s4, 0x0($t8)
/* 0814 */ lw     $t9, GOT_mathRnd($gp)
/* 0818 */ jalr   $t9
/* 081C */ nop
/* 0820 */ lw     $t2, 0x0($s2)
/* 0824 */ lw     $gp, 0x38($sp)
/* 0828 */ lui    $at, 0x4448
/* 082C */ lw     $t5, 0x88($t2)
/* 0830 */ addiu  $t2, $zero, 0x4B0
/* 0834 */ mtc1   $at, $f10
/* 0838 */ addu   $t9, $t5, $s0
/* 083C */ sh     $v0, 0x22($t9)
/* 0840 */ lw     $t7, 0x0($s2)
/* 0844 */ lw     $at, GOT_ro($gp)
/* 0848 */ or     $a0, $zero, $zero
/* 084C */ lw     $t6, 0x88($t7)
/* 0850 */ addu   $v1, $t6, $s0
/* 0854 */ lh     $t4, 0x22($v1)
/* 0858 */ addiu  $t6, $zero, -0x2EE0
/* 085C */ sll    $t3, $t4, 2
/* 0860 */ addu   $t3, $t3, $t4
/* 0864 */ sll    $t3, $t3, 4
/* 0868 */ subu   $t3, $t3, $t4
/* 086C */ sll    $t3, $t3, 2
/* 0870 */ subu   $t3, $t3, $t4
/* 0874 */ sll    $t3, $t3, 3
/* 0878 */ addiu  $t8, $t3, -0x1D88
/* 087C */ sw     $t8, 0x4($v1)
/* 0880 */ lw     $t5, 0x0($s2)
/* 0884 */ lw     $t9, 0x88($t5)
/* 0888 */ addu   $t7, $t9, $s0
/* 088C */ sw     $t2, 0x8($t7)
/* 0890 */ lw     $t4, 0x0($s2)
/* 0894 */ lw     $t3, 0x88($t4)
/* 0898 */ addu   $t8, $t3, $s0
/* 089C */ sw     $t6, 0xC($t8)
/* 08A0 */ lw     $t5, 0x0($s2)
/* 08A4 */ lw     $t9, 0x88($t5)
/* 08A8 */ addu   $t2, $t9, $s0
/* 08AC */ sb     $zero, 0x10($t2)
/* 08B0 */ lw     $t7, 0x0($s2)
/* 08B4 */ lw     $t4, 0x88($t7)
/* 08B8 */ addu   $t3, $t4, $s0
/* 08BC */ swc1   $f10, 0x14($t3)
/* 08C0 */ lw     $t6, 0x0($s2)
/* 08C4 */ lw     $t8, 0x88($t6)
/* 08C8 */ addu   $t5, $t8, $s0
/* 08CC */ swc1   $f20, 0x18($t5)
/* 08D0 */ lw     $t9, 0x0($s2)
/* 08D4 */ lw     $t2, 0x88($t9)
/* 08D8 */ addu   $t7, $t2, $s0
/* 08DC */ swc1   $f20, 0x1C($t7)
/* 08E0 */ lw     $t4, 0x0($s2)
/* 08E4 */ lw     $t3, 0x88($t4)
/* 08E8 */ addu   $t6, $t3, $s0
/* 08EC */ sh     $s5, 0x20($t6)
/* 08F0 */ lwc1   $f6, %lo(ro_20)($at)
/* 08F4 */ lw     $at, GOT_data($gp)
/* 08F8 */ lw     $t9, GOT_mathRnd($gp)
/* 08FC */ lwc1   $f4, %lo(data_1C0)($at)
/* 0900 */ mul.s  $f18, $f6, $f4
/* 0904 */ trunc.w.s $f8, $f18
/* 0908 */ mfc1   $a1, $f8
/* 090C */ nop
/* 0910 */ sll    $t5, $a1, 16
/* 0914 */ jalr   $t9
/* 0918 */ sra    $a1, $t5, 16
/* 091C */ lw     $t2, 0x0($s2)
/* 0920 */ lw     $gp, 0x38($sp)
/* 0924 */ addiu  $s4, $s4, 0x1
/* 0928 */ lw     $t7, 0x88($t2)
/* 092C */ addu   $t4, $t7, $s0
/* 0930 */ sh     $v0, 0x24($t4)
/* 0934 */ lw     $t3, 0x0($s2)
/* 0938 */ lw     $t6, 0x88($t3)
/* 093C */ addu   $t8, $t6, $s0
/* 0940 */ sh     $zero, 0x26($t8)
/* 0944 */ lw     $v1, 0x0($s2)
/* 0948 */ addiu  $s0, $s0, 0x28
/* 094C */ lh     $t5, 0xF4($v1)
/* 0950 */ slt    $at, $s4, $t5
/* 0954 */ bnel   $at, $zero, .L804
/* 0958 */ lw     $t3, 0x88($v1)
.L95C:
/* 095C */ lw     $a3, GOT_data($gp)
/* 0960 */ or     $t0, $zero, $zero
/* 0964 */ addiu  $t1, $zero, 0x2
/* 0968 */ addiu  $a1, $zero, 0xFF
/* 096C */ addiu  $a3, $a3, %lo(data_108)
.L970:
/* 0970 */ lw     $v1, 0x0($s2)
/* 0974 */ or     $s4, $zero, $zero
/* 0978 */ or     $s0, $zero, $zero
/* 097C */ lw     $t9, 0xB4($v1)
/* 0980 */ lw     $a0, 0xB0($v1)
/* 0984 */ lh     $t6, 0xF4($v1)
/* 0988 */ sll    $t2, $t9, 2
/* 098C */ sll    $t4, $a0, 2
/* 0990 */ addu   $t7, $v1, $t2
/* 0994 */ addu   $t3, $v1, $t4
/* 0998 */ lw     $a2, 0x8($t7)
/* 099C */ blez   $t6, .LC08
/* 09A0 */ lw     $v0, 0x80($t3)
/* 09A4 */ addiu  $t8, $sp, 0x54
.L9A8:
/* 09A8 */ addu   $v1, $s1, $t8
/* 09AC */ or     $a0, $zero, $zero
.L9B0:
/* 09B0 */ lbu    $t5, 0x0($v1)
/* 09B4 */ addiu  $a0, $a0, 0x1
/* 09B8 */ slti   $at, $a0, 0x2
/* 09BC */ sb     $t5, 0x1($a2)
/* 09C0 */ lbu    $t9, 0x3($v1)
/* 09C4 */ addiu  $a2, $a2, 0x10
/* 09C8 */ addiu  $v1, $v1, 0x9
/* 09CC */ sb     $t9, -0xE($a2)
/* 09D0 */ lbu    $t2, -0x3($v1)
/* 09D4 */ bnez   $at, .L9B0
/* 09D8 */ sb     $t2, -0xD($a2)
/* 09DC */ lw     $t7, 0x0($s2)
/* 09E0 */ lw     $t8, GOT_data($gp)
/* 09E4 */ addu   $a0, $s3, $t1
/* 09E8 */ lw     $t4, 0x88($t7)
/* 09EC */ lhu    $t8, %lo(data_108)($t8)
/* 09F0 */ addiu  $s1, $t1, 0x2
/* 09F4 */ addu   $t3, $t4, $s0
/* 09F8 */ lw     $t6, 0x4($t3)
/* 09FC */ addiu  $s4, $s4, 0x1
/* 0A00 */ addiu  $v0, $v0, 0x40
/* 0A04 */ addu   $t5, $t6, $t8
/* 0A08 */ sh     $t5, -0x40($v0)
/* 0A0C */ lw     $t9, 0x0($s2)
/* 0A10 */ lw     $t2, 0x88($t9)
/* 0A14 */ lw     $t9, GOT_data($gp)
/* 0A18 */ addu   $t7, $t2, $s0
/* 0A1C */ lw     $t4, 0x8($t7)
/* 0A20 */ sh     $t4, -0x3E($v0)
/* 0A24 */ lw     $t3, 0x0($s2)
/* 0A28 */ lhu    $t9, %lo(data_108+2)($t9)
/* 0A2C */ lw     $t6, 0x88($t3)
/* 0A30 */ addu   $t8, $t6, $s0
/* 0A34 */ lw     $t5, 0xC($t8)
/* 0A38 */ sb     $a1, -0x34($v0)
/* 0A3C */ sb     $a1, -0x33($v0)
/* 0A40 */ addu   $t2, $t5, $t9
/* 0A44 */ sh     $t2, -0x3C($v0)
/* 0A48 */ sb     $a1, -0x32($v0)
/* 0A4C */ sb     $a1, -0x31($v0)
/* 0A50 */ lbu    $t7, 0x4C($sp)
/* 0A54 */ sll    $t8, $t1, 1
/* 0A58 */ addu   $v1, $a3, $t8
/* 0A5C */ sll    $t4, $t7, 5
/* 0A60 */ sh     $t4, -0x38($v0)
/* 0A64 */ lbu    $t3, 0x4D($sp)
/* 0A68 */ sll    $t6, $t3, 5
/* 0A6C */ sh     $t6, -0x36($v0)
/* 0A70 */ lw     $t5, 0x0($s2)
/* 0A74 */ lhu    $t4, 0x0($v1)
/* 0A78 */ lw     $t9, 0x88($t5)
/* 0A7C */ addu   $t2, $t9, $s0
/* 0A80 */ lw     $t7, 0x4($t2)
/* 0A84 */ addu   $t3, $t7, $t4
/* 0A88 */ sh     $t3, -0x30($v0)
/* 0A8C */ lw     $t6, 0x0($s2)
/* 0A90 */ lw     $t8, 0x88($t6)
/* 0A94 */ addu   $t5, $t8, $s0
/* 0A98 */ lw     $t9, 0x8($t5)
/* 0A9C */ sh     $t9, -0x2E($v0)
/* 0AA0 */ lw     $t2, 0x0($s2)
/* 0AA4 */ lhu    $t6, 0x2($v1)
/* 0AA8 */ lw     $t7, 0x88($t2)
/* 0AAC */ addu   $t4, $t7, $s0
/* 0AB0 */ lw     $t3, 0xC($t4)
/* 0AB4 */ sb     $a1, -0x21($v0)
/* 0AB8 */ sb     $a1, -0x22($v0)
/* 0ABC */ addu   $t8, $t3, $t6
/* 0AC0 */ sh     $t8, -0x2C($v0)
/* 0AC4 */ sb     $a1, -0x23($v0)
/* 0AC8 */ sb     $a1, -0x24($v0)
/* 0ACC */ lbu    $t5, 0x0($a0)
/* 0AD0 */ sll    $t4, $s1, 1
/* 0AD4 */ addu   $v1, $a3, $t4
/* 0AD8 */ sll    $t9, $t5, 5
/* 0ADC */ sh     $t9, -0x28($v0)
/* 0AE0 */ lbu    $t2, 0x1($a0)
/* 0AE4 */ addu   $a0, $s3, $s1
/* 0AE8 */ addiu  $s1, $s1, 0x2
/* 0AEC */ sll    $t7, $t2, 5
/* 0AF0 */ sh     $t7, -0x26($v0)
/* 0AF4 */ lw     $t3, 0x0($s2)
/* 0AF8 */ lhu    $t9, 0x0($v1)
/* 0AFC */ lw     $t6, 0x88($t3)
/* 0B00 */ addu   $t8, $t6, $s0
/* 0B04 */ lw     $t5, 0x4($t8)
/* 0B08 */ addu   $t2, $t5, $t9
/* 0B0C */ sh     $t2, -0x20($v0)
/* 0B10 */ lw     $t7, 0x0($s2)
/* 0B14 */ lw     $t4, 0x88($t7)
/* 0B18 */ addu   $t3, $t4, $s0
/* 0B1C */ lw     $t6, 0x8($t3)
/* 0B20 */ sh     $t6, -0x1E($v0)
/* 0B24 */ lw     $t8, 0x0($s2)
/* 0B28 */ lhu    $t7, 0x2($v1)
/* 0B2C */ lw     $t5, 0x88($t8)
/* 0B30 */ addu   $t9, $t5, $s0
/* 0B34 */ lw     $t2, 0xC($t9)
/* 0B38 */ sb     $a1, -0x11($v0)
/* 0B3C */ sb     $a1, -0x12($v0)
/* 0B40 */ addu   $t4, $t2, $t7
/* 0B44 */ sh     $t4, -0x1C($v0)
/* 0B48 */ sb     $a1, -0x13($v0)
/* 0B4C */ sb     $a1, -0x14($v0)
/* 0B50 */ lbu    $t3, 0x0($a0)
/* 0B54 */ sll    $t9, $s1, 1
/* 0B58 */ addu   $v1, $a3, $t9
/* 0B5C */ sll    $t6, $t3, 5
/* 0B60 */ sh     $t6, -0x18($v0)
/* 0B64 */ lbu    $t8, 0x1($a0)
/* 0B68 */ addu   $a0, $s3, $s1
/* 0B6C */ or     $s1, $zero, $zero
/* 0B70 */ sll    $t5, $t8, 5
/* 0B74 */ sh     $t5, -0x16($v0)
/* 0B78 */ lw     $t2, 0x0($s2)
/* 0B7C */ lhu    $t6, 0x0($v1)
/* 0B80 */ lw     $t7, 0x88($t2)
/* 0B84 */ addu   $t4, $t7, $s0
/* 0B88 */ lw     $t3, 0x4($t4)
/* 0B8C */ addu   $t8, $t3, $t6
/* 0B90 */ sh     $t8, -0x10($v0)
/* 0B94 */ lw     $t5, 0x0($s2)
/* 0B98 */ lw     $t9, 0x88($t5)
/* 0B9C */ addu   $t2, $t9, $s0
/* 0BA0 */ lw     $t7, 0x8($t2)
/* 0BA4 */ sh     $t7, -0xE($v0)
/* 0BA8 */ lw     $t4, 0x0($s2)
/* 0BAC */ lhu    $t5, 0x2($v1)
/* 0BB0 */ lw     $t3, 0x88($t4)
/* 0BB4 */ addu   $t6, $t3, $s0
/* 0BB8 */ lw     $t8, 0xC($t6)
/* 0BBC */ sb     $a1, -0x1($v0)
/* 0BC0 */ sb     $a1, -0x2($v0)
/* 0BC4 */ addu   $t9, $t8, $t5
/* 0BC8 */ sh     $t9, -0xC($v0)
/* 0BCC */ sb     $a1, -0x3($v0)
/* 0BD0 */ sb     $a1, -0x4($v0)
/* 0BD4 */ lbu    $t2, 0x0($a0)
/* 0BD8 */ addiu  $s0, $s0, 0x28
/* 0BDC */ sll    $t7, $t2, 5
/* 0BE0 */ sh     $t7, -0x8($v0)
/* 0BE4 */ lbu    $t4, 0x1($a0)
/* 0BE8 */ sll    $t3, $t4, 5
/* 0BEC */ sh     $t3, -0x6($v0)
/* 0BF0 */ lw     $v1, 0x0($s2)
/* 0BF4 */ lh     $t6, 0xF4($v1)
/* 0BF8 */ slt    $at, $s4, $t6
/* 0BFC */ bnel   $at, $zero, .L9A8
/* 0C00 */ addiu  $t8, $sp, 0x54
/* 0C04 */ lw     $a0, 0xB0($v1)
.LC08:
/* 0C08 */ subu   $t8, $s5, $a0
/* 0C0C */ sw     $t8, 0xB0($v1)
/* 0C10 */ lw     $v1, 0x0($s2)
/* 0C14 */ addiu  $t0, $t0, 0x1
/* 0C18 */ lw     $t5, 0xB4($v1)
/* 0C1C */ subu   $t9, $s5, $t5
/* 0C20 */ bne    $t0, $t1, .L970
/* 0C24 */ sw     $t9, 0xB4($v1)
/* 0C28 */ b      .LD80
/* 0C2C */ lw     $ra, 0x3C($sp)
.LC30:
/* 0C30 */ beql   $t2, $zero, .LD80
/* 0C34 */ lw     $ra, 0x3C($sp)
/* 0C38 */ beql   $v1, $zero, .LD80
/* 0C3C */ lw     $ra, 0x3C($sp)
/* 0C40 */ lw     $t7, GOT_data($gp)
/* 0C44 */ lw     $t7, %lo(data_1BC)($t7)
/* 0C48 */ beqz   $t7, .LD10
/* 0C4C */ nop
/* 0C50 */ lbu    $t4, 0x59($s0)
/* 0C54 */ andi   $t3, $t4, 0x1
/* 0C58 */ beqz   $t3, .LD10
/* 0C5C */ nop
/* 0C60 */ sb     $zero, 0x144($v1)
/* 0C64 */ lw     $t6, 0x0($s2)
/* 0C68 */ addiu  $a0, $zero, 0x1
/* 0C6C */ mtc1   $zero, $f20
/* 0C70 */ sb     $a0, 0x145($t6)
/* 0C74 */ lw     $t8, 0x0($s2)
/* 0C78 */ lui    $at, 0x4270
/* 0C7C */ mtc1   $at, $f2
/* 0C80 */ swc1   $f20, 0xC0($t8)
/* 0C84 */ lw     $v1, 0x0($s2)
/* 0C88 */ lui    $at, 0x4080
/* 0C8C */ mtc1   $at, $f12
/* 0C90 */ lw     $t5, 0xAC($v1)
/* 0C94 */ lui    $at, 0x4120
/* 0C98 */ mtc1   $at, $f16
/* 0C9C */ mtc1   $t5, $f10
/* 0CA0 */ lwc1   $f18, 0xC4($v1)
/* 0CA4 */ lw     $v0, GOT_D_80092A84($gp)
/* 0CA8 */ cvt.s.w $f6, $f10
/* 0CAC */ addiu  $t2, $zero, -0x1
/* 0CB0 */ lui    $at, 0x4040
/* 0CB4 */ div.s  $f4, $f6, $f16
/* 0CB8 */ mul.s  $f0, $f4, $f2
/* 0CBC */ div.s  $f8, $f18, $f0
/* 0CC0 */ neg.s  $f10, $f8
/* 0CC4 */ mul.s  $f6, $f10, $f12
/* 0CC8 */ swc1   $f6, 0xD4($v1)
/* 0CCC */ lw     $v1, 0x0($s2)
/* 0CD0 */ lwc1   $f4, 0xCC($v1)
/* 0CD4 */ div.s  $f18, $f4, $f0
/* 0CD8 */ mtc1   $at, $f4
/* 0CDC */ neg.s  $f8, $f18
/* 0CE0 */ mul.s  $f10, $f8, $f12
/* 0CE4 */ swc1   $f10, 0xDC($v1)
/* 0CE8 */ lw     $t9, 0x4($v0)
/* 0CEC */ sw     $t2, 0x4($v0)
/* 0CF0 */ lw     $t7, 0x0($s2)
/* 0CF4 */ sw     $t9, 0x0($v0)
/* 0CF8 */ lwc1   $f6, 0x8($s0)
/* 0CFC */ div.s  $f18, $f6, $f4
/* 0D00 */ swc1   $f18, 0xE0($t7)
/* 0D04 */ lw     $t4, 0x0($s2)
/* 0D08 */ b      .LD7C
/* 0D0C */ swc1   $f20, 0xE4($t4)
.LD10:
/* 0D10 */ lw     $t3, GOT_data($gp)
/* 0D14 */ lw     $t3, %lo(data_1B8)($t3)
/* 0D18 */ beql   $t3, $zero, .LD80
/* 0D1C */ lw     $ra, 0x3C($sp)
/* 0D20 */ lbu    $t6, 0x59($s0)
/* 0D24 */ andi   $t8, $t6, 0x2
/* 0D28 */ beql   $t8, $zero, .LD80
/* 0D2C */ lw     $ra, 0x3C($sp)
/* 0D30 */ sb     $zero, 0x141($v1)
/* 0D34 */ lw     $t5, 0x0($s2)
/* 0D38 */ addiu  $a0, $zero, 0x1
/* 0D3C */ lui    $at, 0x4270
/* 0D40 */ sb     $a0, 0x142($t5)
/* 0D44 */ lw     $v1, 0x0($s2)
/* 0D48 */ mtc1   $at, $f2
/* 0D4C */ lui    $at, 0x4120
/* 0D50 */ lw     $t9, 0xA4($v1)
/* 0D54 */ mtc1   $at, $f16
/* 0D58 */ lwc1   $f4, 0xC8($v1)
/* 0D5C */ mtc1   $t9, $f8
/* 0D60 */ nop
/* 0D64 */ cvt.s.w $f10, $f8
/* 0D68 */ div.s  $f6, $f10, $f16
/* 0D6C */ mul.s  $f0, $f6, $f2
/* 0D70 */ div.s  $f18, $f4, $f0
/* 0D74 */ neg.s  $f8, $f18
/* 0D78 */ swc1   $f8, 0xD8($v1)
.LD7C:
/* 0D7C */ lw     $ra, 0x3C($sp)
.LD80:
/* 0D80 */ ldc1   $f20, 0x18($sp)
/* 0D84 */ lw     $s0, 0x20($sp)
/* 0D88 */ lw     $s1, 0x24($sp)
/* 0D8C */ lw     $s2, 0x28($sp)
/* 0D90 */ lw     $s3, 0x2C($sp)
/* 0D94 */ lw     $s4, 0x30($sp)
/* 0D98 */ lw     $s5, 0x34($sp)
/* 0D9C */ jr     $ra
/* 0DA0 */ addiu  $sp, $sp, 0x90

# Allocates and clears the data of the two layers.
# export 1
glabel minicReset
/* 0DA4 */ lui    $gp, 0x0
/* 0DA8 */ ori    $gp, $gp, 0x0
/* 0DAC */ nop
/* 0DB0 */ addiu  $sp, $sp, -0x108
/* 0DB4 */ sw     $fp, 0x68($sp)
/* 0DB8 */ sw     $s0, 0x44($sp)
/* 0DBC */ addiu  $s0, $zero, -0x1
/* 0DC0 */ addiu  $fp, $sp, 0xC0
/* 0DC4 */ sw     $ra, 0x6C($sp)
/* 0DC8 */ sw     $gp, 0x64($sp)
/* 0DCC */ sw     $s7, 0x60($sp)
/* 0DD0 */ sw     $s6, 0x5C($sp)
/* 0DD4 */ sw     $s5, 0x58($sp)
/* 0DD8 */ sw     $s4, 0x54($sp)
/* 0DDC */ sw     $s3, 0x50($sp)
/* 0DE0 */ sw     $s2, 0x4C($sp)
/* 0DE4 */ sw     $s1, 0x48($sp)
/* 0DE8 */ sdc1   $f30, 0x38($sp)
/* 0DEC */ sdc1   $f28, 0x30($sp)
/* 0DF0 */ sdc1   $f26, 0x28($sp)
/* 0DF4 */ sdc1   $f24, 0x20($sp)
/* 0DF8 */ sdc1   $f22, 0x18($sp)
/* 0DFC */ sdc1   $f20, 0x10($sp)
/* 0E00 */ lw     $a0, GOT_D_80092A84($gp)
/* 0E04 */ lw     $t6, GOT_data($gp)
/* 0E08 */ lw     $t7, GOT_data($gp)
/* 0E0C */ addiu  $t8, $sp, 0xB0
/* 0E10 */ addiu  $t6, $t6, %lo(data_1FC)
/* 0E14 */ lw     $at, 0x0($t6)
/* 0E18 */ addiu  $t7, $t7, %lo(data_20C)
/* 0E1C */ lw     $v0, GOT_data($gp)
/* 0E20 */ sw     $at, 0x0($fp)
/* 0E24 */ lw     $t9, 0x4($t6)
/* 0E28 */ lw     $v1, GOT_data($gp)
/* 0E2C */ addiu  $v0, $v0, %lo(data_118)
/* 0E30 */ sw     $t9, 0x4($fp)
/* 0E34 */ lw     $at, 0x8($t6)
/* 0E38 */ addiu  $v1, $v1, %lo(data_120)
/* 0E3C */ sw     $at, 0x8($fp)
/* 0E40 */ lw     $t9, 0xC($t6)
/* 0E44 */ sw     $t9, 0xC($fp)
/* 0E48 */ lw     $at, 0x0($t7)
/* 0E4C */ lw     $t9, 0x4($t7)
/* 0E50 */ sw     $at, 0x0($t8)
/* 0E54 */ lw     $at, 0x8($t7)
/* 0E58 */ sw     $t9, 0x4($t8)
/* 0E5C */ lw     $t9, 0xC($t7)
/* 0E60 */ sw     $at, 0x8($t8)
/* 0E64 */ lw     $at, GOT_data($gp)
/* 0E68 */ sw     $t9, 0xC($t8)
/* 0E6C */ sw     $zero, %lo(data_1BC)($at)
/* 0E70 */ lw     $at, GOT_data($gp)
/* 0E74 */ sw     $zero, %lo(data_1B8)($at)
/* 0E78 */ sw     $s0, 0x0($a0)
/* 0E7C */ sw     $s0, 0x4($a0)
.LE80:
/* 0E80 */ addiu  $v0, $v0, 0x1
/* 0E84 */ sltu   $at, $v0, $v1
/* 0E88 */ bnez   $at, .LE80
/* 0E8C */ sb     $zero, -0x1($v0)
/* 0E90 */ lw     $s1, GOT_data($gp)
/* 0E94 */ lui    $s3, 0xFF
/* 0E98 */ ori    $s3, $s3, 0xFF
/* 0E9C */ addiu  $s1, $s1, %lo(data_0)
/* 0EA0 */ sw     $zero, 0x0($s1)
/* 0EA4 */ lw     $t9, GOT_mmAlloc($gp)
/* 0EA8 */ or     $a1, $s3, $zero
/* 0EAC */ addiu  $a0, $zero, 0x150
/* 0EB0 */ jalr   $t9
/* 0EB4 */ or     $a2, $zero, $zero
/* 0EB8 */ lw     $gp, 0x64($sp)
/* 0EBC */ sw     $v0, 0x0($s1)
/* 0EC0 */ or     $v1, $zero, $zero
.LEC4:
/* 0EC4 */ lw     $t6, 0x0($s1)
/* 0EC8 */ addu   $t8, $t6, $v1
/* 0ECC */ addiu  $v1, $v1, 0x4
/* 0ED0 */ slti   $at, $v1, 0x80
/* 0ED4 */ bnez   $at, .LEC4
/* 0ED8 */ sw     $zero, 0x10($t8)
/* 0EDC */ or     $v1, $zero, $zero
.LEE0:
/* 0EE0 */ lw     $t7, 0x0($s1)
/* 0EE4 */ addu   $t9, $t7, $v1
/* 0EE8 */ addiu  $v1, $v1, 0x4
/* 0EEC */ slti   $at, $v1, 0x40
/* 0EF0 */ bnez   $at, .LEE0
/* 0EF4 */ sw     $zero, 0x50($t9)
/* 0EF8 */ lw     $t6, 0x0($s1)
/* 0EFC */ addiu  $s2, $zero, 0x1
/* 0F00 */ addiu  $a0, $zero, 0x3520
/* 0F04 */ sw     $zero, 0x70($t6)
/* 0F08 */ lw     $t8, 0x0($s1)
/* 0F0C */ or     $a1, $s3, $zero
/* 0F10 */ or     $a2, $zero, $zero
/* 0F14 */ sw     $zero, 0x74($t8)
/* 0F18 */ lw     $t7, 0x0($s1)
/* 0F1C */ sw     $zero, 0x78($t7)
/* 0F20 */ lw     $t9, 0x0($s1)
/* 0F24 */ sw     $zero, 0x7C($t9)
/* 0F28 */ lw     $t6, 0x0($s1)
/* 0F2C */ sw     $zero, 0x0($t6)
/* 0F30 */ lw     $t8, 0x0($s1)
/* 0F34 */ sw     $zero, 0x4($t8)
/* 0F38 */ lw     $t7, 0x0($s1)
/* 0F3C */ sw     $zero, 0x80($t7)
/* 0F40 */ lw     $t9, 0x0($s1)
/* 0F44 */ sw     $zero, 0x84($t9)
/* 0F48 */ lw     $t6, 0x0($s1)
/* 0F4C */ sw     $zero, 0x8($t6)
/* 0F50 */ lw     $t8, 0x0($s1)
/* 0F54 */ sw     $zero, 0xC($t8)
/* 0F58 */ lw     $t7, 0x0($s1)
/* 0F5C */ sw     $s2, 0x98($t7)
/* 0F60 */ lw     $t9, 0x0($s1)
/* 0F64 */ sw     $zero, 0x94($t9)
/* 0F68 */ lw     $t6, 0x0($s1)
/* 0F6C */ sw     $s2, 0x9C($t6)
/* 0F70 */ lw     $t8, 0x0($s1)
/* 0F74 */ sw     $zero, 0xB4($t8)
/* 0F78 */ lw     $t7, 0x0($s1)
/* 0F7C */ sw     $zero, 0xB0($t7)
/* 0F80 */ lw     $t9, GOT_mmAlloc($gp)
/* 0F84 */ jalr   $t9
/* 0F88 */ nop
/* 0F8C */ lw     $t9, 0x0($s1)
/* 0F90 */ lw     $gp, 0x64($sp)
/* 0F94 */ addiu  $t8, $v0, 0x880
/* 0F98 */ sw     $v0, 0x14C($t9)
/* 0F9C */ lw     $t6, 0x0($s1)
/* 0FA0 */ addiu  $t9, $v0, 0x1100
/* 0FA4 */ mtc1   $zero, $f20
/* 0FA8 */ sw     $v0, 0x0($t6)
/* 0FAC */ lw     $t7, 0x0($s1)
/* 0FB0 */ or     $t0, $zero, $zero
/* 0FB4 */ or     $v1, $zero, $zero
/* 0FB8 */ sw     $t8, 0x4($t7)
/* 0FBC */ lw     $t6, 0x0($s1)
/* 0FC0 */ addiu  $t8, $v0, 0x1280
/* 0FC4 */ or     $t1, $zero, $zero
/* 0FC8 */ sw     $t9, 0x70($t6)
/* 0FCC */ lw     $t7, 0x0($s1)
/* 0FD0 */ addiu  $t9, $v0, 0x1400
/* 0FD4 */ addiu  $a2, $zero, 0x3
/* 0FD8 */ sw     $t8, 0x74($t7)
/* 0FDC */ lw     $t6, 0x0($s1)
/* 0FE0 */ addiu  $t8, $v0, 0x2490
/* 0FE4 */ or     $v0, $zero, $zero
/* 0FE8 */ sw     $t9, 0x78($t6)
/* 0FEC */ lw     $t7, 0x0($s1)
/* 0FF0 */ addiu  $a1, $zero, 0x1
/* 0FF4 */ addiu  $a0, $zero, 0x2
/* 0FF8 */ sw     $t8, 0x7C($t7)
/* 0FFC */ lw     $t9, 0x0($s1)
/* 1000 */ sw     $zero, 0x88($t9)
/* 1004 */ lw     $t6, 0x0($s1)
/* 1008 */ swc1   $f20, 0xC4($t6)
/* 100C */ lw     $t8, 0x0($s1)
/* 1010 */ swc1   $f20, 0xC8($t8)
/* 1014 */ lw     $t7, 0x0($s1)
/* 1018 */ swc1   $f20, 0xCC($t7)
/* 101C */ lw     $t9, 0x0($s1)
/* 1020 */ swc1   $f20, 0xC0($t9)
/* 1024 */ lw     $t6, 0x0($s1)
/* 1028 */ sw     $zero, 0x8C($t6)
/* 102C */ lw     $t8, 0x0($s1)
/* 1030 */ sw     $zero, 0x90($t8)
/* 1034 */ lw     $t7, 0x0($s1)
/* 1038 */ sh     $s0, 0xFA($t7)
/* 103C */ lw     $t9, 0x0($s1)
.L1040:
/* 1040 */ addu   $t6, $t9, $v1
/* 1044 */ sb     $t0, 0x100($t6)
/* 1048 */ addiu  $t0, $t0, 0x1
/* 104C */ slti   $at, $t0, 0x10
/* 1050 */ bnez   $at, .L105C
/* 1054 */ addiu  $v1, $v1, 0x1
/* 1058 */ or     $t0, $zero, $zero
.L105C:
/* 105C */ slti   $at, $v1, 0x20
/* 1060 */ bnel   $at, $zero, .L1040
/* 1064 */ lw     $t9, 0x0($s1)
/* 1068 */ lw     $t8, 0x0($s1)
.L106C:
/* 106C */ addu   $t7, $t8, $v0
/* 1070 */ sb     $t0, 0x120($t7)
/* 1074 */ addiu  $t0, $t0, 0x1
/* 1078 */ slti   $at, $t0, 0x8
/* 107C */ bnez   $at, .L1088
/* 1080 */ addiu  $v0, $v0, 0x1
/* 1084 */ or     $t0, $zero, $zero
.L1088:
/* 1088 */ slti   $at, $v0, 0x20
/* 108C */ bnel   $at, $zero, .L106C
/* 1090 */ lw     $t8, 0x0($s1)
/* 1094 */ addiu  $s0, $zero, 0x20
.L1098:
/* 1098 */ lw     $a3, 0x0($s1)
/* 109C */ lw     $v1, GOT_data($gp)
/* 10A0 */ or     $t0, $zero, $zero
/* 10A4 */ lw     $t9, 0x98($a3)
/* 10A8 */ addiu  $v1, $v1, %lo(data_30)
/* 10AC */ sll    $t6, $t9, 2
/* 10B0 */ addu   $t8, $a3, $t6
/* 10B4 */ lw     $v0, 0x0($t8)
.L10B8:
/* 10B8 */ lhu    $t7, 0x0($v1)
/* 10BC */ addiu  $t0, $t0, 0x1
/* 10C0 */ slti   $at, $t0, 0x8
/* 10C4 */ sb     $t7, 0x1($v0)
/* 10C8 */ lhu    $t9, 0x2($v1)
/* 10CC */ addiu  $v0, $v0, 0x10
/* 10D0 */ addiu  $v1, $v1, 0x12
/* 10D4 */ sb     $t9, -0xE($v0)
/* 10D8 */ lhu    $t6, -0xE($v1)
/* 10DC */ bnez   $at, .L10B8
/* 10E0 */ sb     $t6, -0xD($v0)
/* 10E4 */ or     $t0, $zero, $zero
.L10E8:
/* 10E8 */ addiu  $t0, $t0, 0x1
/* 10EC */ slti   $at, $t0, 0x20
/* 10F0 */ sb     $zero, 0x1($v0)
/* 10F4 */ sb     $a1, 0x2($v0)
/* 10F8 */ sb     $a0, 0x3($v0)
/* 10FC */ sb     $zero, 0x11($v0)
/* 1100 */ sb     $a0, 0x12($v0)
/* 1104 */ sb     $a2, 0x13($v0)
/* 1108 */ bnez   $at, .L10E8
/* 110C */ addiu  $v0, $v0, 0x20
/* 1110 */ or     $t0, $zero, $zero
.L1114:
/* 1114 */ addiu  $t0, $t0, 0x4
/* 1118 */ sb     $zero, 0x21($v0)
/* 111C */ sb     $a1, 0x22($v0)
/* 1120 */ sb     $a0, 0x23($v0)
/* 1124 */ sb     $zero, 0x31($v0)
/* 1128 */ sb     $a0, 0x32($v0)
/* 112C */ sb     $a2, 0x33($v0)
/* 1130 */ sb     $zero, 0x41($v0)
/* 1134 */ sb     $a1, 0x42($v0)
/* 1138 */ sb     $a0, 0x43($v0)
/* 113C */ sb     $zero, 0x51($v0)
/* 1140 */ sb     $a0, 0x52($v0)
/* 1144 */ sb     $a2, 0x53($v0)
/* 1148 */ sb     $zero, 0x61($v0)
/* 114C */ sb     $a1, 0x62($v0)
/* 1150 */ sb     $a0, 0x63($v0)
/* 1154 */ sb     $zero, 0x71($v0)
/* 1158 */ sb     $a0, 0x72($v0)
/* 115C */ sb     $a2, 0x73($v0)
/* 1160 */ addiu  $v0, $v0, 0x80
/* 1164 */ sb     $zero, -0x7F($v0)
/* 1168 */ sb     $a1, -0x7E($v0)
/* 116C */ sb     $a0, -0x7D($v0)
/* 1170 */ sb     $zero, -0x6F($v0)
/* 1174 */ sb     $a0, -0x6E($v0)
/* 1178 */ bne    $t0, $s0, .L1114
/* 117C */ sb     $a2, -0x6D($v0)
/* 1180 */ lw     $a3, 0x0($s1)
/* 1184 */ addiu  $t1, $t1, 0x1
/* 1188 */ slti   $at, $t1, 0x2
/* 118C */ lw     $t8, 0x98($a3)
/* 1190 */ subu   $t7, $s2, $t8
/* 1194 */ bnez   $at, .L1098
/* 1198 */ sw     $t7, 0x98($a3)
/* 119C */ lw     $t9, GOT_mathSinF($gp)
/* 11A0 */ addiu  $a0, $zero, -0x7FF
/* 11A4 */ jalr   $t9
/* 11A8 */ nop
/* 11AC */ lw     $gp, 0x64($sp)
/* 11B0 */ swc1   $f0, 0xD8($sp)
/* 11B4 */ addiu  $a0, $zero, -0x7FF
/* 11B8 */ lw     $t9, GOT_mathCosF($gp)
/* 11BC */ jalr   $t9
/* 11C0 */ nop
/* 11C4 */ lw     $gp, 0x64($sp)
/* 11C8 */ sw     $zero, 0x104($sp)
/* 11CC */ addiu  $s0, $zero, 0x4
/* 11D0 */ lw     $s6, GOT_data($gp)
/* 11D4 */ lw     $s5, GOT_data($gp)
/* 11D8 */ lw     $t3, GOT_data($gp)
/* 11DC */ lw     $t2, GOT_data($gp)
/* 11E0 */ addiu  $ra, $zero, 0x9B
/* 11E4 */ addiu  $t5, $zero, 0x7D
/* 11E8 */ addiu  $t4, $zero, 0x87
/* 11EC */ addiu  $t1, $zero, 0xFF
/* 11F0 */ addiu  $s6, $s6, %lo(data_170)
/* 11F4 */ addiu  $s5, $s5, %lo(data_158)
/* 11F8 */ addiu  $t3, $t3, %lo(data_1A0)
/* 11FC */ addiu  $t2, $t2, %lo(data_188)
.L1200:
/* 1200 */ lw     $a3, GOT_data($gp)
/* 1204 */ lw     $t7, GOT_data($gp)
/* 1208 */ lw     $v0, GOT_data($gp)
/* 120C */ lw     $a3, %lo(data_0)($a3)
/* 1210 */ lh     $t7, %lo(data_120)($t7)
/* 1214 */ lw     $v1, GOT_data($gp)
/* 1218 */ lw     $t9, 0x94($a3)
/* 121C */ lui    $at, 0x3F80
/* 1220 */ mtc1   $zero, $f12
/* 1224 */ sll    $t6, $t9, 2
/* 1228 */ sll    $t9, $t7, 2
/* 122C */ addu   $t8, $a3, $t6
/* 1230 */ subu   $t9, $t9, $t7
/* 1234 */ lw     $a2, 0x78($t8)
/* 1238 */ sll    $t9, $t9, 2
/* 123C */ subu   $t9, $t9, $t7
/* 1240 */ sll    $t9, $t9, 4
/* 1244 */ lw     $t8, GOT_data($gp)
/* 1248 */ subu   $t9, $t9, $t7
/* 124C */ sll    $t9, $t9, 1
/* 1250 */ addiu  $t6, $zero, 0x14
/* 1254 */ sh     $t6, 0x2($a2)
/* 1258 */ sh     $t9, 0x0($a2)
/* 125C */ lh     $t8, %lo(data_120+2)($t8)
/* 1260 */ lw     $t9, GOT_data($gp)
/* 1264 */ sb     $t1, 0xE($a2)
/* 1268 */ sll    $t7, $t8, 2
/* 126C */ subu   $t7, $t7, $t8
/* 1270 */ sll    $t7, $t7, 2
/* 1274 */ subu   $t7, $t7, $t8
/* 1278 */ sll    $t7, $t7, 4
/* 127C */ subu   $t7, $t7, $t8
/* 1280 */ sll    $t7, $t7, 1
/* 1284 */ sh     $t7, 0x4($a2)
/* 1288 */ sb     $t1, 0xD($a2)
/* 128C */ sb     $t1, 0xC($a2)
/* 1290 */ lh     $t9, %lo(data_124)($t9)
/* 1294 */ lw     $t6, GOT_data($gp)
/* 1298 */ lw     $t7, GOT_data($gp)
/* 129C */ sb     $t9, 0xF($a2)
/* 12A0 */ lh     $t6, %lo(data_C0)($t6)
/* 12A4 */ mtc1   $at, $f14
/* 12A8 */ addiu  $v0, $v0, %lo(data_124+2)
/* 12AC */ sll    $t8, $t6, 5
/* 12B0 */ sh     $t8, 0x8($a2)
/* 12B4 */ lh     $t7, %lo(data_C0+2)($t7)
/* 12B8 */ addiu  $v1, $v1, %lo(data_C4)
/* 12BC */ addiu  $a2, $a2, 0x10
/* 12C0 */ sll    $t9, $t7, 5
/* 12C4 */ sh     $t9, -0x6($a2)
.L12C8:
/* 12C8 */ lh     $t6, 0x0($v0)
/* 12CC */ lw     $t7, GOT_data($gp)
/* 12D0 */ addiu  $t9, $zero, 0x3FC
/* 12D4 */ sll    $t8, $t6, 2
/* 12D8 */ subu   $t8, $t8, $t6
/* 12DC */ sll    $t8, $t8, 2
/* 12E0 */ subu   $t8, $t8, $t6
/* 12E4 */ sll    $t8, $t8, 4
/* 12E8 */ subu   $t8, $t8, $t6
/* 12EC */ sll    $t8, $t8, 1
/* 12F0 */ addiu  $t7, $t7, %lo(data_D0)
/* 12F4 */ bne    $v1, $t7, .L1304
/* 12F8 */ sh     $t8, 0x0($a2)
/* 12FC */ b      .L130C
/* 1300 */ sh     $t9, 0x2($a2)
.L1304:
/* 1304 */ addiu  $t6, $zero, 0x14
/* 1308 */ sh     $t6, 0x2($a2)
.L130C:
/* 130C */ lh     $t8, 0x2($v0)
/* 1310 */ addiu  $a0, $zero, 0x15E
/* 1314 */ sb     $t1, 0xC($a2)
/* 1318 */ multu  $t8, $a0
/* 131C */ sb     $t1, 0xD($a2)
/* 1320 */ sb     $t1, 0xE($a2)
/* 1324 */ addiu  $a2, $a2, 0x10
/* 1328 */ addiu  $v0, $v0, 0x6
/* 132C */ mflo   $t7
/* 1330 */ sh     $t7, -0xC($a2)
/* 1334 */ lh     $t9, -0x2($v0)
/* 1338 */ sb     $t9, -0x1($a2)
/* 133C */ lh     $t6, 0x0($v1)
/* 1340 */ sll    $t8, $t6, 5
/* 1344 */ sh     $t8, -0x8($a2)
/* 1348 */ lh     $t7, 0x2($v1)
/* 134C */ sll    $t9, $t7, 5
/* 1350 */ sh     $t9, -0x6($a2)
/* 1354 */ lh     $t6, 0x0($v0)
/* 1358 */ lw     $t7, GOT_data($gp)
/* 135C */ addiu  $t9, $zero, 0x3FC
/* 1360 */ multu  $t6, $a0
/* 1364 */ addiu  $t7, $t7, %lo(data_CC)
/* 1368 */ addiu  $t6, $zero, 0x14
/* 136C */ mflo   $t8
/* 1370 */ sh     $t8, 0x0($a2)
/* 1374 */ bnel   $v1, $t7, .L1388
/* 1378 */ sh     $t6, 0x2($a2)
/* 137C */ b      .L1388
/* 1380 */ sh     $t9, 0x2($a2)
/* 1384 */ sh     $t6, 0x2($a2)
.L1388:
/* 1388 */ lh     $t8, 0x2($v0)
/* 138C */ sb     $t1, 0xE($a2)
/* 1390 */ sb     $t1, 0xD($a2)
/* 1394 */ sll    $t7, $t8, 2
/* 1398 */ subu   $t7, $t7, $t8
/* 139C */ sll    $t7, $t7, 2
/* 13A0 */ subu   $t7, $t7, $t8
/* 13A4 */ sll    $t7, $t7, 4
/* 13A8 */ subu   $t7, $t7, $t8
/* 13AC */ sll    $t7, $t7, 1
/* 13B0 */ sh     $t7, 0x4($a2)
/* 13B4 */ sb     $t1, 0xC($a2)
/* 13B8 */ lh     $t9, 0x4($v0)
/* 13BC */ addiu  $v1, $v1, 0x8
/* 13C0 */ addiu  $a2, $a2, 0x10
/* 13C4 */ sb     $t9, -0x1($a2)
/* 13C8 */ lh     $t6, -0x4($v1)
/* 13CC */ addiu  $v0, $v0, 0x6
/* 13D0 */ sll    $t8, $t6, 5
/* 13D4 */ sh     $t8, -0x8($a2)
/* 13D8 */ lh     $t7, -0x2($v1)
/* 13DC */ lw     $t6, GOT_data($gp)
/* 13E0 */ sll    $t9, $t7, 5
/* 13E4 */ addiu  $t6, $t6, %lo(data_E4)
/* 13E8 */ bne    $v1, $t6, .L12C8
/* 13EC */ sh     $t9, -0x6($a2)
/* 13F0 */ lwc1   $f30, 0x0($s5)
/* 13F4 */ lwc1   $f28, 0x4($s5)
/* 13F8 */ lwc1   $f26, 0x8($s5)
/* 13FC */ trunc.w.s $f30, $f30
/* 1400 */ lwc1   $f24, 0xC($s5)
/* 1404 */ lwc1   $f22, 0x10($s5)
/* 1408 */ trunc.w.s $f28, $f28
/* 140C */ mfc1   $t7, $f30
/* 1410 */ lwc1   $f30, 0x14($s5)
/* 1414 */ trunc.w.s $f26, $f26
/* 1418 */ mfc1   $t6, $f28
/* 141C */ lwc1   $f28, 0x0($s6)
/* 1420 */ trunc.w.s $f24, $f24
/* 1424 */ lwc1   $f20, 0x4($s6)
/* 1428 */ lwc1   $f18, 0x8($s6)
/* 142C */ trunc.w.s $f22, $f22
/* 1430 */ sh     $t7, 0x6($t2)
/* 1434 */ mfc1   $t7, $f26
/* 1438 */ trunc.w.s $f30, $f30
/* 143C */ lwc1   $f26, 0xC($s6)
/* 1440 */ sh     $t6, 0x8($t2)
/* 1444 */ mfc1   $t6, $f24
/* 1448 */ trunc.w.s $f28, $f28
/* 144C */ sh     $t7, 0xA($t2)
/* 1450 */ mfc1   $t7, $f22
/* 1454 */ trunc.w.s $f20, $f20
/* 1458 */ lwc1   $f22, 0x10($s6)
/* 145C */ sh     $t6, 0xC($t2)
/* 1460 */ mfc1   $t6, $f30
/* 1464 */ trunc.w.s $f18, $f18
/* 1468 */ lwc1   $f30, 0x14($s6)
/* 146C */ sh     $t7, 0xE($t2)
/* 1470 */ trunc.w.s $f26, $f26
/* 1474 */ mfc1   $t7, $f28
/* 1478 */ sh     $t6, 0x10($t2)
/* 147C */ mfc1   $t6, $f20
/* 1480 */ trunc.w.s $f22, $f22
/* 1484 */ sh     $t7, 0x6($t3)
/* 1488 */ mfc1   $t7, $f18
/* 148C */ trunc.w.s $f30, $f30
/* 1490 */ sh     $t6, 0x8($t3)
/* 1494 */ mfc1   $t6, $f26
/* 1498 */ sh     $t7, 0xA($t3)
/* 149C */ mfc1   $t7, $f22
/* 14A0 */ sh     $t6, 0xC($t3)
/* 14A4 */ mfc1   $t6, $f30
/* 14A8 */ addiu  $v0, $a2, 0x800
/* 14AC */ sh     $t7, 0xE($t3)
/* 14B0 */ sh     $t6, 0x10($t3)
/* 14B4 */ or     $s1, $zero, $zero
/* 14B8 */ lwc1   $f4, 0x4($s5)
.L14BC:
/* 14BC */ lwc1   $f8, 0x10($s5)
/* 14C0 */ lh     $t8, 0x6($t2)
/* 14C4 */ trunc.w.s $f6, $f4
/* 14C8 */ lh     $t7, 0x8($t2)
/* 14CC */ lh     $t9, 0xA($t2)
/* 14D0 */ trunc.w.s $f10, $f8
/* 14D4 */ lh     $t6, 0xC($t2)
/* 14D8 */ lwc1   $f8, 0x10($s6)
/* 14DC */ lwc1   $f4, 0x4($s6)
/* 14E0 */ sh     $t8, 0x0($t2)
/* 14E4 */ sh     $t7, 0x2($t2)
/* 14E8 */ sh     $t9, 0x4($t2)
/* 14EC */ sh     $t6, 0x12($t2)
/* 14F0 */ lh     $t7, 0x10($t2)
/* 14F4 */ lh     $t8, 0xE($t2)
/* 14F8 */ lh     $t6, 0x8($t3)
/* 14FC */ lh     $t9, 0x6($t3)
/* 1500 */ mfc1   $s2, $f10
/* 1504 */ mfc1   $a3, $f6
/* 1508 */ trunc.w.s $f10, $f8
/* 150C */ sh     $t7, 0x16($t2)
/* 1510 */ sh     $t8, 0x14($t2)
/* 1514 */ trunc.w.s $f6, $f4
/* 1518 */ sh     $t6, 0x2($t3)
/* 151C */ sh     $t9, 0x0($t3)
/* 1520 */ lh     $t8, 0xA($t3)
/* 1524 */ lh     $t9, 0xE($t3)
/* 1528 */ lh     $t6, 0x10($t3)
/* 152C */ lh     $t7, 0xC($t3)
/* 1530 */ mfc1   $s3, $f6
/* 1534 */ mfc1   $s4, $f10
/* 1538 */ addiu  $at, $zero, 0x1F
/* 153C */ or     $s7, $zero, $zero
/* 1540 */ lwc1   $f16, 0x0($s5)
/* 1544 */ lwc1   $f18, 0x8($s5)
/* 1548 */ lwc1   $f20, 0xC($s5)
/* 154C */ lwc1   $f22, 0x14($s5)
/* 1550 */ lwc1   $f24, 0x0($s6)
/* 1554 */ lwc1   $f26, 0x8($s6)
/* 1558 */ lwc1   $f28, 0xC($s6)
/* 155C */ lwc1   $f30, 0x14($s6)
/* 1560 */ sh     $t8, 0x4($t3)
/* 1564 */ sh     $t9, 0x14($t3)
/* 1568 */ sh     $t6, 0x16($t3)
/* 156C */ bne    $s1, $at, .L1588
/* 1570 */ sh     $t7, 0x12($t3)
/* 1574 */ lui    $at, 0x3F80
/* 1578 */ mtc1   $zero, $f12
/* 157C */ mtc1   $at, $f14
/* 1580 */ b      .L15AC
/* 1584 */ nop
.L1588:
/* 1588 */ mul.s  $f4, $f12, $f0
/* 158C */ lwc1   $f6, 0xD8($sp)
/* 1590 */ mul.s  $f8, $f14, $f6
/* 1594 */ add.s  $f2, $f4, $f8
/* 1598 */ mul.s  $f10, $f14, $f0
/* 159C */ nop
/* 15A0 */ mul.s  $f4, $f12, $f6
/* 15A4 */ mov.s  $f12, $f2
/* 15A8 */ sub.s  $f14, $f10, $f4
.L15AC:
/* 15AC */ mul.s  $f8, $f16, $f14
/* 15B0 */ lui    $at, 0x457A
/* 15B4 */ mtc1   $at, $f2
/* 15B8 */ mul.s  $f6, $f18, $f12
/* 15BC */ lui    $at, 0xC352
/* 15C0 */ sh     $a3, 0x8($t2)
/* 15C4 */ sh     $s2, 0xE($t2)
/* 15C8 */ sh     $s3, 0x8($t3)
/* 15CC */ sh     $s4, 0xE($t3)
/* 15D0 */ swc1   $f2, 0x0($s5)
/* 15D4 */ sub.s  $f10, $f8, $f6
/* 15D8 */ mul.s  $f8, $f18, $f14
/* 15DC */ swc1   $f2, 0xC($s5)
/* 15E0 */ swc1   $f2, 0x0($s6)
/* 15E4 */ mul.s  $f6, $f16, $f12
/* 15E8 */ swc1   $f2, 0xC($s6)
/* 15EC */ sll    $v1, $s7, 1
/* 15F0 */ addiu  $s1, $s1, 0x1
/* 15F4 */ addu   $a0, $t2, $v1
/* 15F8 */ addu   $a1, $t3, $v1
/* 15FC */ trunc.w.s $f4, $f10
/* 1600 */ or     $t0, $zero, $zero
/* 1604 */ add.s  $f10, $f8, $f6
/* 1608 */ mul.s  $f8, $f20, $f14
/* 160C */ mfc1   $t7, $f4
/* 1610 */ mul.s  $f6, $f22, $f12
/* 1614 */ sh     $t7, 0x6($t2)
/* 1618 */ trunc.w.s $f4, $f10
/* 161C */ sub.s  $f10, $f8, $f6
/* 1620 */ mul.s  $f8, $f22, $f14
/* 1624 */ mfc1   $t6, $f4
/* 1628 */ mul.s  $f6, $f20, $f12
/* 162C */ sh     $t6, 0xA($t2)
/* 1630 */ trunc.w.s $f4, $f10
/* 1634 */ add.s  $f10, $f8, $f6
/* 1638 */ mul.s  $f8, $f24, $f14
/* 163C */ mfc1   $t7, $f4
/* 1640 */ mul.s  $f6, $f26, $f12
/* 1644 */ sh     $t7, 0xC($t2)
/* 1648 */ trunc.w.s $f4, $f10
/* 164C */ sub.s  $f10, $f8, $f6
/* 1650 */ mul.s  $f8, $f26, $f14
/* 1654 */ mfc1   $t6, $f4
/* 1658 */ mul.s  $f6, $f24, $f12
/* 165C */ sh     $t6, 0x10($t2)
/* 1660 */ trunc.w.s $f4, $f10
/* 1664 */ add.s  $f10, $f8, $f6
/* 1668 */ mul.s  $f8, $f28, $f14
/* 166C */ mfc1   $t7, $f4
/* 1670 */ mul.s  $f6, $f30, $f12
/* 1674 */ sh     $t7, 0x6($t3)
/* 1678 */ trunc.w.s $f4, $f10
/* 167C */ sub.s  $f10, $f8, $f6
/* 1680 */ mul.s  $f8, $f30, $f14
/* 1684 */ mfc1   $t6, $f4
/* 1688 */ mul.s  $f6, $f28, $f12
/* 168C */ sh     $t6, 0xA($t3)
/* 1690 */ trunc.w.s $f4, $f10
/* 1694 */ add.s  $f10, $f8, $f6
/* 1698 */ mfc1   $t7, $f4
/* 169C */ mtc1   $at, $f8
/* 16A0 */ mtc1   $zero, $f6
/* 16A4 */ trunc.w.s $f4, $f10
/* 16A8 */ lui    $at, 0x4416
/* 16AC */ mtc1   $at, $f10
/* 16B0 */ lui    $at, 0x4396
/* 16B4 */ mfc1   $t6, $f4
/* 16B8 */ swc1   $f8, 0x4($s5)
/* 16BC */ mtc1   $zero, $f4
/* 16C0 */ mtc1   $at, $f8
/* 16C4 */ swc1   $f6, 0x8($s5)
/* 16C8 */ mtc1   $zero, $f6
/* 16CC */ lw     $at, GOT_ro($gp)
/* 16D0 */ swc1   $f4, 0x14($s5)
/* 16D4 */ sh     $t7, 0xC($t3)
/* 16D8 */ swc1   $f10, 0x10($s5)
/* 16DC */ sh     $t6, 0x10($t3)
/* 16E0 */ swc1   $f8, 0x4($s6)
/* 16E4 */ swc1   $f6, 0x8($s6)
/* 16E8 */ mtc1   $zero, $f4
/* 16EC */ lwc1   $f10, %lo(ro_24)($at)
/* 16F0 */ addiu  $at, $zero, 0x20
/* 16F4 */ swc1   $f4, 0x14($s6)
/* 16F8 */ swc1   $f10, 0x10($s6)
.L16FC:
/* 16FC */ lh     $t8, 0x0($a0)
/* 1700 */ sll    $a3, $t0, 2
/* 1704 */ addu   $v1, $fp, $a3
/* 1708 */ sh     $t8, 0x0($a2)
/* 170C */ lh     $t7, 0x2($a0)
/* 1710 */ addiu  $t0, $t0, 0x1
/* 1714 */ addiu  $a2, $a2, 0x10
/* 1718 */ sh     $t7, -0xE($a2)
/* 171C */ lh     $t9, 0x4($a0)
/* 1720 */ sb     $t4, -0x4($a2)
/* 1724 */ sb     $t5, -0x3($a2)
/* 1728 */ sb     $t1, -0x2($a2)
/* 172C */ sb     $t1, -0x1($a2)
/* 1730 */ sh     $t9, -0xC($a2)
/* 1734 */ lh     $t8, 0x0($v1)
/* 1738 */ addiu  $v0, $v0, 0x10
/* 173C */ addiu  $a0, $a0, 0x6
/* 1740 */ sh     $t8, -0x8($a2)
/* 1744 */ lh     $t7, 0x2($v1)
/* 1748 */ addiu  $a1, $a1, 0x6
/* 174C */ sh     $t7, -0x6($a2)
/* 1750 */ lh     $t9, -0x6($a1)
/* 1754 */ addiu  $t7, $sp, 0xB0
/* 1758 */ addu   $v1, $a3, $t7
/* 175C */ sh     $t9, -0x10($v0)
/* 1760 */ lh     $t6, -0x4($a1)
/* 1764 */ sh     $t6, -0xE($v0)
/* 1768 */ lh     $t8, -0x2($a1)
/* 176C */ sb     $t1, -0x4($v0)
/* 1770 */ sb     $t1, -0x3($v0)
/* 1774 */ sb     $t1, -0x2($v0)
/* 1778 */ sb     $ra, -0x1($v0)
/* 177C */ sh     $t8, -0xC($v0)
/* 1780 */ lh     $t9, 0x0($v1)
/* 1784 */ sh     $t9, -0x8($v0)
/* 1788 */ lh     $t6, 0x2($v1)
/* 178C */ bne    $t0, $s0, .L16FC
/* 1790 */ sh     $t6, -0x6($v0)
/* 1794 */ bnel   $s1, $at, .L14BC
/* 1798 */ lwc1   $f4, 0x4($s5)
/* 179C */ lw     $v1, GOT_data($gp)
/* 17A0 */ lw     $v0, 0x104($sp)
/* 17A4 */ addiu  $t7, $zero, 0x1
/* 17A8 */ addiu  $v1, $v1, %lo(data_0)
/* 17AC */ lw     $a3, 0x0($v1)
/* 17B0 */ addiu  $at, $zero, 0x2
/* 17B4 */ addiu  $v0, $v0, 0x1
/* 17B8 */ lw     $t8, 0x94($a3)
/* 17BC */ subu   $t9, $t7, $t8
/* 17C0 */ sw     $t9, 0x94($a3)
/* 17C4 */ bne    $v0, $at, .L1200
/* 17C8 */ sw     $v0, 0x104($sp)
/* 17CC */ lw     $t6, 0x0($v1)
/* 17D0 */ sb     $zero, 0x147($t6)
/* 17D4 */ lw     $t7, 0x0($v1)
/* 17D8 */ sb     $zero, 0x148($t7)
/* 17DC */ lw     $ra, 0x6C($sp)
/* 17E0 */ ldc1   $f20, 0x10($sp)
/* 17E4 */ ldc1   $f22, 0x18($sp)
/* 17E8 */ ldc1   $f24, 0x20($sp)
/* 17EC */ ldc1   $f26, 0x28($sp)
/* 17F0 */ ldc1   $f28, 0x30($sp)
/* 17F4 */ ldc1   $f30, 0x38($sp)
/* 17F8 */ lw     $s0, 0x44($sp)
/* 17FC */ lw     $s1, 0x48($sp)
/* 1800 */ lw     $s2, 0x4C($sp)
/* 1804 */ lw     $s3, 0x50($sp)
/* 1808 */ lw     $s4, 0x54($sp)
/* 180C */ lw     $s5, 0x58($sp)
/* 1810 */ lw     $s6, 0x5C($sp)
/* 1814 */ lw     $s7, 0x60($sp)
/* 1818 */ lw     $fp, 0x68($sp)
/* 181C */ jr     $ra
/* 1820 */ addiu  $sp, $sp, 0x108

# Per frame: fades both layers in and out.
# export 2
glabel minicUpdate
/* 1824 */ lui    $gp, 0x0
/* 1828 */ ori    $gp, $gp, 0x0
/* 182C */ nop
/* 1830 */ lw     $t0, GOT_data($gp)
/* 1834 */ addiu  $sp, $sp, -0x30
/* 1838 */ sw     $ra, 0x1C($sp)
/* 183C */ sw     $gp, 0x18($sp)
/* 1840 */ addiu  $t0, $t0, %lo(data_0)
/* 1844 */ lw     $a0, 0x0($t0)
/* 1848 */ beql   $a0, $zero, .L1F64
/* 184C */ lw     $ra, 0x1C($sp)
/* 1850 */ lw     $v1, GOT_data($gp)
/* 1854 */ addiu  $v1, $v1, %lo(data_1B8)
/* 1858 */ lw     $v0, 0x0($v1)
/* 185C */ bnez   $v0, .L1874
/* 1860 */ nop
/* 1864 */ lw     $t6, GOT_data($gp)
/* 1868 */ lw     $t6, %lo(data_1BC)($t6)
/* 186C */ beql   $t6, $zero, .L1F64
/* 1870 */ lw     $ra, 0x1C($sp)
.L1874:
/* 1874 */ beqz   $v0, .L1998
/* 1878 */ nop
/* 187C */ lbu    $t7, 0x141($a0)
/* 1880 */ beql   $t7, $zero, .L18F4
/* 1884 */ lbu    $t6, 0x142($a0)
/* 1888 */ lwc1   $f0, 0xC8($a0)
/* 188C */ lbu    $t5, 0x143($a0)
/* 1890 */ trunc.w.s $f4, $f0
/* 1894 */ mfc1   $t9, $f4
/* 1898 */ nop
/* 189C */ slt    $at, $t9, $t5
/* 18A0 */ bnel   $at, $zero, .L18B4
/* 18A4 */ lui    $at, 0x437F
/* 18A8 */ b      .L1998
/* 18AC */ sb     $zero, 0x141($a0)
/* 18B0 */ lui    $at, 0x437F
.L18B4:
/* 18B4 */ mtc1   $at, $f14
/* 18B8 */ lw     $at, GOT_D_8008C958($gp)
/* 18BC */ lwc1   $f6, 0xD8($a0)
/* 18C0 */ lwc1   $f8, 0x0($at)
/* 18C4 */ mul.s  $f10, $f6, $f8
/* 18C8 */ add.s  $f16, $f0, $f10
/* 18CC */ swc1   $f16, 0xC8($a0)
/* 18D0 */ lw     $a0, 0x0($t0)
/* 18D4 */ lwc1   $f18, 0xC8($a0)
/* 18D8 */ c.lt.s $f14, $f18
/* 18DC */ nop
/* 18E0 */ bc1f   .L1998
/* 18E4 */ nop
/* 18E8 */ b      .L1998
/* 18EC */ swc1   $f14, 0xC8($a0)
/* 18F0 */ lbu    $t6, 0x142($a0)
.L18F4:
/* 18F4 */ beqz   $t6, .L1998
/* 18F8 */ nop
/* 18FC */ mtc1   $zero, $f2
/* 1900 */ lwc1   $f0, 0xC8($a0)
/* 1904 */ c.le.s $f0, $f2
/* 1908 */ nop
/* 190C */ bc1f   .L1964
/* 1910 */ nop
/* 1914 */ lw     $t9, GOT_text($gp)
/* 1918 */ sb     $zero, 0x142($a0)
/* 191C */ sw     $zero, 0x0($v1)
/* 1920 */ addiu  $t9, $t9, %lo(minicFreeTextures)
/* 1924 */ jalr   $t9
/* 1928 */ nop
/* 192C */ lw     $gp, 0x18($sp)
/* 1930 */ lw     $t0, GOT_data($gp)
/* 1934 */ lw     $v1, GOT_data($gp)
/* 1938 */ addiu  $t0, $t0, %lo(data_0)
/* 193C */ lw     $t7, 0x0($t0)
/* 1940 */ addiu  $v1, $v1, %lo(data_1B8)
/* 1944 */ sb     $zero, 0x147($t7)
/* 1948 */ lw     $t8, 0x0($t0)
/* 194C */ sb     $zero, 0x148($t8)
/* 1950 */ lw     $t9, 0x0($t0)
/* 1954 */ sh     $zero, 0xF6($t9)
/* 1958 */ lw     $t5, 0x0($t0)
/* 195C */ b      .L1998
/* 1960 */ sh     $zero, 0xF8($t5)
.L1964:
/* 1964 */ lw     $at, GOT_D_8008C958($gp)
/* 1968 */ lwc1   $f4, 0xD8($a0)
/* 196C */ lwc1   $f6, 0x0($at)
/* 1970 */ mul.s  $f8, $f4, $f6
/* 1974 */ add.s  $f10, $f0, $f8
/* 1978 */ swc1   $f10, 0xC8($a0)
/* 197C */ lw     $a0, 0x0($t0)
/* 1980 */ lwc1   $f16, 0xC8($a0)
/* 1984 */ c.lt.s $f16, $f2
/* 1988 */ nop
/* 198C */ bc1f   .L1998
/* 1990 */ nop
/* 1994 */ swc1   $f2, 0xC8($a0)
.L1998:
/* 1998 */ lw     $t6, GOT_data($gp)
/* 199C */ lui    $at, 0x437F
/* 19A0 */ mtc1   $at, $f14
/* 19A4 */ lw     $t6, %lo(data_1BC)($t6)
/* 19A8 */ mtc1   $zero, $f2
/* 19AC */ beql   $t6, $zero, .L1B88
/* 19B0 */ lw     $t9, 0x0($v1)
/* 19B4 */ lw     $a0, 0x0($t0)
/* 19B8 */ lui    $at, 0x3F80
/* 19BC */ lbu    $t7, 0x144($a0)
/* 19C0 */ beql   $t7, $zero, .L1AA8
/* 19C4 */ lbu    $t7, 0x145($a0)
/* 19C8 */ lwc1   $f18, 0xC0($a0)
/* 19CC */ mtc1   $at, $f4
/* 19D0 */ nop
/* 19D4 */ c.le.s $f4, $f18
/* 19D8 */ nop
/* 19DC */ bc1fl  .L19F0
/* 19E0 */ lwc1   $f6, 0xC4($a0)
/* 19E4 */ b      .L1B84
/* 19E8 */ sb     $zero, 0x144($a0)
/* 19EC */ lwc1   $f6, 0xC4($a0)
.L19F0:
/* 19F0 */ lwc1   $f8, 0xD4($a0)
/* 19F4 */ add.s  $f10, $f6, $f8
/* 19F8 */ swc1   $f10, 0xC4($a0)
/* 19FC */ lw     $a0, 0x0($t0)
/* 1A00 */ lwc1   $f16, 0xC4($a0)
/* 1A04 */ lbu    $v0, 0x146($a0)
/* 1A08 */ trunc.w.s $f18, $f16
/* 1A0C */ mfc1   $t9, $f18
/* 1A10 */ nop
/* 1A14 */ slt    $at, $t9, $v0
/* 1A18 */ bnel   $at, $zero, .L1A48
/* 1A1C */ lwc1   $f10, 0xCC($a0)
/* 1A20 */ mtc1   $v0, $f4
/* 1A24 */ lui    $at, 0x4F80
/* 1A28 */ bgez   $v0, .L1A3C
/* 1A2C */ cvt.s.w $f6, $f4
/* 1A30 */ mtc1   $at, $f8
/* 1A34 */ nop
/* 1A38 */ add.s  $f6, $f6, $f8
.L1A3C:
/* 1A3C */ swc1   $f6, 0xC4($a0)
/* 1A40 */ lw     $a0, 0x0($t0)
/* 1A44 */ lwc1   $f10, 0xCC($a0)
.L1A48:
/* 1A48 */ lwc1   $f16, 0xDC($a0)
/* 1A4C */ add.s  $f18, $f10, $f16
/* 1A50 */ swc1   $f18, 0xCC($a0)
/* 1A54 */ lw     $a0, 0x0($t0)
/* 1A58 */ lwc1   $f4, 0xCC($a0)
/* 1A5C */ trunc.w.s $f8, $f4
/* 1A60 */ mfc1   $t6, $f8
/* 1A64 */ nop
/* 1A68 */ slti   $at, $t6, 0xFF
/* 1A6C */ bnez   $at, .L1A84
/* 1A70 */ lui    $at, 0x437F
/* 1A74 */ mtc1   $at, $f6
/* 1A78 */ nop
/* 1A7C */ swc1   $f6, 0xCC($a0)
/* 1A80 */ lw     $a0, 0x0($t0)
.L1A84:
/* 1A84 */ lw     $at, GOT_D_8008C958($gp)
/* 1A88 */ lwc1   $f10, 0xD0($a0)
/* 1A8C */ lwc1   $f4, 0xC0($a0)
/* 1A90 */ lwc1   $f16, 0x0($at)
/* 1A94 */ mul.s  $f18, $f10, $f16
/* 1A98 */ add.s  $f8, $f4, $f18
/* 1A9C */ b      .L1B84
/* 1AA0 */ swc1   $f8, 0xC0($a0)
/* 1AA4 */ lbu    $t7, 0x145($a0)
.L1AA8:
/* 1AA8 */ beql   $t7, $zero, .L1B88
/* 1AAC */ lw     $t9, 0x0($v1)
/* 1AB0 */ lwc1   $f0, 0xC4($a0)
/* 1AB4 */ c.le.s $f0, $f2
/* 1AB8 */ nop
/* 1ABC */ bc1f   .L1ADC
/* 1AC0 */ nop
/* 1AC4 */ lw     $at, GOT_data($gp)
/* 1AC8 */ sb     $zero, 0x145($a0)
/* 1ACC */ sw     $zero, %lo(data_1BC)($at)
/* 1AD0 */ lw     $t8, 0x0($t0)
/* 1AD4 */ b      .L1AF4
/* 1AD8 */ swc1   $f2, 0xC0($t8)
.L1ADC:
/* 1ADC */ lw     $at, GOT_D_8008C958($gp)
/* 1AE0 */ lwc1   $f6, 0xD4($a0)
/* 1AE4 */ lwc1   $f10, 0x0($at)
/* 1AE8 */ mul.s  $f16, $f6, $f10
/* 1AEC */ add.s  $f4, $f0, $f16
/* 1AF0 */ swc1   $f4, 0xC4($a0)
.L1AF4:
/* 1AF4 */ lw     $a0, 0x0($t0)
/* 1AF8 */ lwc1   $f0, 0xC4($a0)
/* 1AFC */ c.lt.s $f0, $f2
/* 1B00 */ nop
/* 1B04 */ bc1fl  .L1B1C
/* 1B08 */ c.lt.s $f14, $f0
/* 1B0C */ swc1   $f2, 0xC4($a0)
/* 1B10 */ lw     $a0, 0x0($t0)
/* 1B14 */ lwc1   $f0, 0xC4($a0)
/* 1B18 */ c.lt.s $f14, $f0
.L1B1C:
/* 1B1C */ nop
/* 1B20 */ bc1f   .L1B30
/* 1B24 */ nop
/* 1B28 */ swc1   $f14, 0xC4($a0)
/* 1B2C */ lw     $a0, 0x0($t0)
.L1B30:
/* 1B30 */ lw     $at, GOT_D_8008C958($gp)
/* 1B34 */ lwc1   $f18, 0xDC($a0)
/* 1B38 */ lwc1   $f10, 0xCC($a0)
/* 1B3C */ lwc1   $f8, 0x0($at)
/* 1B40 */ mul.s  $f6, $f18, $f8
/* 1B44 */ add.s  $f16, $f10, $f6
/* 1B48 */ swc1   $f16, 0xCC($a0)
/* 1B4C */ lw     $a0, 0x0($t0)
/* 1B50 */ lwc1   $f0, 0xCC($a0)
/* 1B54 */ c.lt.s $f0, $f2
/* 1B58 */ nop
/* 1B5C */ bc1fl  .L1B74
/* 1B60 */ c.lt.s $f14, $f0
/* 1B64 */ swc1   $f2, 0xCC($a0)
/* 1B68 */ lw     $a0, 0x0($t0)
/* 1B6C */ lwc1   $f0, 0xCC($a0)
/* 1B70 */ c.lt.s $f14, $f0
.L1B74:
/* 1B74 */ nop
/* 1B78 */ bc1fl  .L1B88
/* 1B7C */ lw     $t9, 0x0($v1)
/* 1B80 */ swc1   $f14, 0xCC($a0)
.L1B84:
/* 1B84 */ lw     $t9, 0x0($v1)
.L1B88:
/* 1B88 */ beqz   $t9, .L1E94
/* 1B8C */ nop
/* 1B90 */ lw     $a0, 0x0($t0)
/* 1B94 */ or     $a3, $zero, $zero
/* 1B98 */ lh     $v0, 0xF4($a0)
/* 1B9C */ blez   $v0, .L1CC8
/* 1BA0 */ nop
/* 1BA4 */ lw     $t2, GOT_data($gp)
/* 1BA8 */ or     $a2, $zero, $zero
/* 1BAC */ addiu  $t2, $t2, %lo(data_118)
/* 1BB0 */ lw     $t5, 0x88($a0)
.L1BB4:
/* 1BB4 */ addu   $v0, $t5, $a2
/* 1BB8 */ lh     $t6, 0x20($v0)
/* 1BBC */ beql   $t6, $zero, .L1CB0
/* 1BC0 */ lh     $v0, 0xF4($a0)
/* 1BC4 */ lh     $t7, 0x24($v0)
/* 1BC8 */ addiu  $t8, $t7, -0x1
/* 1BCC */ sh     $t8, 0x24($v0)
/* 1BD0 */ lw     $a0, 0x0($t0)
/* 1BD4 */ lw     $t9, 0x88($a0)
/* 1BD8 */ addu   $v0, $t9, $a2
/* 1BDC */ lh     $t5, 0x24($v0)
/* 1BE0 */ bgtzl  $t5, .L1CB0
/* 1BE4 */ lh     $v0, 0xF4($a0)
/* 1BE8 */ lh     $t6, 0x22($v0)
/* 1BEC */ addiu  $t8, $zero, 0x1
/* 1BF0 */ addu   $v1, $t2, $t6
/* 1BF4 */ lbu    $t7, 0x0($v1)
/* 1BF8 */ bnez   $t7, .L1C2C
/* 1BFC */ nop
/* 1C00 */ sb     $t8, 0x0($v1)
/* 1C04 */ lw     $t9, 0x88($a0)
/* 1C08 */ addiu  $t6, $zero, 0x1
/* 1C0C */ addu   $t5, $t9, $a2
/* 1C10 */ sh     $zero, 0x20($t5)
/* 1C14 */ lw     $t7, 0x0($t0)
/* 1C18 */ lw     $t8, 0x88($t7)
/* 1C1C */ addu   $t9, $t8, $a2
/* 1C20 */ sh     $t6, 0x26($t9)
/* 1C24 */ b      .L1CAC
/* 1C28 */ lw     $a0, 0x0($t0)
.L1C2C:
/* 1C2C */ lw     $at, GOT_data($gp)
/* 1C30 */ lw     $t9, GOT_mathRnd($gp)
/* 1C34 */ or     $a0, $zero, $zero
/* 1C38 */ lwc1   $f4, %lo(data_1C0)($at)
/* 1C3C */ sw     $a2, 0x20($sp)
/* 1C40 */ sw     $a3, 0x2C($sp)
/* 1C44 */ trunc.w.s $f18, $f4
/* 1C48 */ mfc1   $a1, $f18
/* 1C4C */ nop
/* 1C50 */ sll    $t7, $a1, 2
/* 1C54 */ subu   $t7, $t7, $a1
/* 1C58 */ sll    $t7, $t7, 6
/* 1C5C */ subu   $t7, $t7, $a1
/* 1C60 */ sll    $t7, $t7, 2
/* 1C64 */ addu   $t7, $t7, $a1
/* 1C68 */ jalr   $t9
/* 1C6C */ sll    $a1, $t7, 1
/* 1C70 */ lw     $gp, 0x18($sp)
/* 1C74 */ lw     $a2, 0x20($sp)
/* 1C78 */ lw     $a3, 0x2C($sp)
/* 1C7C */ lw     $t0, GOT_data($gp)
/* 1C80 */ lw     $t2, GOT_data($gp)
/* 1C84 */ lui    $at, 0x437F
/* 1C88 */ addiu  $t0, $t0, %lo(data_0)
/* 1C8C */ lw     $t8, 0x0($t0)
/* 1C90 */ mtc1   $at, $f14
/* 1C94 */ mtc1   $zero, $f2
/* 1C98 */ lw     $t6, 0x88($t8)
/* 1C9C */ addiu  $t2, $t2, %lo(data_118)
/* 1CA0 */ addu   $t9, $t6, $a2
/* 1CA4 */ sh     $v0, 0x24($t9)
/* 1CA8 */ lw     $a0, 0x0($t0)
.L1CAC:
/* 1CAC */ lh     $v0, 0xF4($a0)
.L1CB0:
/* 1CB0 */ addiu  $a3, $a3, 0x1
/* 1CB4 */ addiu  $a2, $a2, 0x28
/* 1CB8 */ slt    $at, $a3, $v0
/* 1CBC */ bnel   $at, $zero, .L1BB4
/* 1CC0 */ lw     $t5, 0x88($a0)
/* 1CC4 */ or     $a3, $zero, $zero
.L1CC8:
/* 1CC8 */ lw     $t2, GOT_data($gp)
/* 1CCC */ or     $a2, $zero, $zero
/* 1CD0 */ blez   $v0, .L1E94
/* 1CD4 */ addiu  $t2, $t2, %lo(data_118)
/* 1CD8 */ lw     $t1, GOT_data($gp)
/* 1CDC */ lw     $a1, GOT_data($gp)
/* 1CE0 */ lui    $at, 0x4448
/* 1CE4 */ mtc1   $at, $f12
/* 1CE8 */ addiu  $t4, $zero, -0x2EE0
/* 1CEC */ addiu  $t3, $zero, 0x2EE0
/* 1CF0 */ addiu  $t1, $t1, %lo(data_1C8)
/* 1CF4 */ addiu  $a1, $a1, %lo(data_1C4)
/* 1CF8 */ lw     $t5, 0x88($a0)
.L1CFC:
/* 1CFC */ addu   $v0, $t5, $a2
/* 1D00 */ lh     $t7, 0x20($v0)
/* 1D04 */ bnel   $t7, $zero, .L1E80
/* 1D08 */ lh     $t8, 0xF4($a0)
/* 1D0C */ lwc1   $f8, 0xE8($a0)
/* 1D10 */ lw     $t8, 0xC($v0)
/* 1D14 */ trunc.w.s $f10, $f8
/* 1D18 */ mfc1   $t9, $f10
/* 1D1C */ nop
/* 1D20 */ addu   $t5, $t8, $t9
/* 1D24 */ sw     $t5, 0xC($v0)
/* 1D28 */ lw     $a0, 0x0($t0)
/* 1D2C */ lwc1   $f6, 0xE8($a0)
/* 1D30 */ lw     $t7, 0x88($a0)
/* 1D34 */ trunc.w.s $f16, $f6
/* 1D38 */ addu   $v0, $t7, $a2
/* 1D3C */ lw     $v1, 0xC($v0)
/* 1D40 */ mfc1   $t8, $f16
/* 1D44 */ nop
/* 1D48 */ subu   $t9, $t3, $t8
/* 1D4C */ slt    $at, $t9, $v1
/* 1D50 */ beql   $at, $zero, .L1DA0
/* 1D54 */ lh     $t5, 0x26($v0)
/* 1D58 */ sw     $t4, 0xC($v0)
/* 1D5C */ lw     $t5, 0x0($t0)
/* 1D60 */ lw     $t7, 0x88($t5)
/* 1D64 */ addu   $t6, $t7, $a2
/* 1D68 */ swc1   $f12, 0x14($t6)
/* 1D6C */ lw     $t8, 0x0($t0)
/* 1D70 */ lw     $t9, 0x88($t8)
/* 1D74 */ addu   $t5, $t9, $a2
/* 1D78 */ swc1   $f2, 0x18($t5)
/* 1D7C */ lw     $t7, 0x0($t0)
/* 1D80 */ lw     $t6, 0x88($t7)
/* 1D84 */ addu   $t8, $t6, $a2
/* 1D88 */ swc1   $f2, 0x1C($t8)
/* 1D8C */ lw     $a0, 0x0($t0)
/* 1D90 */ lw     $t9, 0x88($a0)
/* 1D94 */ addu   $v0, $t9, $a2
/* 1D98 */ lw     $v1, 0xC($v0)
/* 1D9C */ lh     $t5, 0x26($v0)
.L1DA0:
/* 1DA0 */ slti   $at, $v1, -0x20D0
/* 1DA4 */ beqz   $t5, .L1DDC
/* 1DA8 */ nop
/* 1DAC */ bnez   $at, .L1DDC
/* 1DB0 */ nop
/* 1DB4 */ lh     $t7, 0x22($v0)
/* 1DB8 */ addu   $t6, $t2, $t7
/* 1DBC */ sb     $zero, 0x0($t6)
/* 1DC0 */ lw     $t8, 0x88($a0)
/* 1DC4 */ addu   $t9, $t8, $a2
/* 1DC8 */ sh     $zero, 0x26($t9)
/* 1DCC */ lw     $t5, 0x0($t0)
/* 1DD0 */ lw     $t7, 0x88($t5)
/* 1DD4 */ addu   $v0, $t7, $a2
/* 1DD8 */ lw     $v1, 0xC($v0)
.L1DDC:
/* 1DDC */ bgezl  $v1, .L1DFC
/* 1DE0 */ lwc1   $f10, 0x18($v0)
/* 1DE4 */ lwc1   $f4, 0x14($v0)
/* 1DE8 */ lwc1   $f18, 0x0($a1)
/* 1DEC */ sub.s  $f8, $f4, $f18
/* 1DF0 */ b      .L1E08
/* 1DF4 */ swc1   $f8, 0x14($v0)
/* 1DF8 */ lwc1   $f10, 0x18($v0)
.L1DFC:
/* 1DFC */ lwc1   $f6, 0x0($a1)
/* 1E00 */ add.s  $f16, $f10, $f6
/* 1E04 */ swc1   $f16, 0x18($v0)
.L1E08:
/* 1E08 */ lw     $a0, 0x0($t0)
/* 1E0C */ lw     $t6, 0x88($a0)
/* 1E10 */ addu   $v0, $t6, $a2
/* 1E14 */ lw     $v1, 0xC($v0)
/* 1E18 */ slti   $at, $v1, -0xBB8
/* 1E1C */ beql   $at, $zero, .L1E50
/* 1E20 */ slti   $at, $v1, 0xBB9
/* 1E24 */ lwc1   $f0, 0x1C($v0)
/* 1E28 */ c.le.s $f0, $f14
/* 1E2C */ nop
/* 1E30 */ bc1fl  .L1E50
/* 1E34 */ slti   $at, $v1, 0xBB9
/* 1E38 */ lwc1   $f4, 0x0($t1)
/* 1E3C */ add.s  $f18, $f0, $f4
/* 1E40 */ swc1   $f18, 0x1C($v0)
/* 1E44 */ b      .L1E7C
/* 1E48 */ lw     $a0, 0x0($t0)
/* 1E4C */ slti   $at, $v1, 0xBB9
.L1E50:
/* 1E50 */ bnel   $at, $zero, .L1E80
/* 1E54 */ lh     $t8, 0xF4($a0)
/* 1E58 */ lwc1   $f0, 0x1C($v0)
/* 1E5C */ c.le.s $f2, $f0
/* 1E60 */ nop
/* 1E64 */ bc1fl  .L1E80
/* 1E68 */ lh     $t8, 0xF4($a0)
/* 1E6C */ lwc1   $f8, 0x0($t1)
/* 1E70 */ sub.s  $f10, $f0, $f8
/* 1E74 */ swc1   $f10, 0x1C($v0)
/* 1E78 */ lw     $a0, 0x0($t0)
.L1E7C:
/* 1E7C */ lh     $t8, 0xF4($a0)
.L1E80:
/* 1E80 */ addiu  $a3, $a3, 0x1
/* 1E84 */ addiu  $a2, $a2, 0x28
/* 1E88 */ slt    $at, $a3, $t8
/* 1E8C */ bnel   $at, $zero, .L1CFC
/* 1E90 */ lw     $t5, 0x88($a0)
.L1E94:
/* 1E94 */ lw     $t9, GOT_data($gp)
/* 1E98 */ lw     $t9, %lo(data_1BC)($t9)
/* 1E9C */ beql   $t9, $zero, .L1F64
/* 1EA0 */ lw     $ra, 0x1C($sp)
/* 1EA4 */ lw     $v1, GOT_D_8008C958($gp)
/* 1EA8 */ lw     $a0, 0x0($t0)
/* 1EAC */ lwc1   $f16, 0x0($v1)
/* 1EB0 */ lwc1   $f6, 0xE0($a0)
/* 1EB4 */ lw     $t6, 0xBC($a0)
/* 1EB8 */ mul.s  $f4, $f6, $f16
/* 1EBC */ trunc.w.s $f18, $f4
/* 1EC0 */ mfc1   $t7, $f18
/* 1EC4 */ nop
/* 1EC8 */ addu   $t8, $t6, $t7
/* 1ECC */ sw     $t8, 0xBC($a0)
/* 1ED0 */ lw     $a0, 0x0($t0)
/* 1ED4 */ lwc1   $f10, 0x0($v1)
/* 1ED8 */ lwc1   $f8, 0xE4($a0)
/* 1EDC */ lw     $t6, 0xB8($a0)
/* 1EE0 */ mul.s  $f6, $f8, $f10
/* 1EE4 */ trunc.w.s $f16, $f6
/* 1EE8 */ mfc1   $t5, $f16
/* 1EEC */ nop
/* 1EF0 */ addu   $t7, $t6, $t5
/* 1EF4 */ sw     $t7, 0xB8($a0)
/* 1EF8 */ lw     $a0, 0x0($t0)
/* 1EFC */ lw     $v0, 0xBC($a0)
/* 1F00 */ slti   $at, $v0, 0x3FFE
/* 1F04 */ bnez   $at, .L1F1C
/* 1F08 */ addiu  $t8, $v0, -0x3FFE
/* 1F0C */ sw     $t8, 0xBC($a0)
/* 1F10 */ lw     $a0, GOT_data($gp)
/* 1F14 */ b      .L1F38
/* 1F18 */ lw     $a0, %lo(data_0)($a0)
.L1F1C:
/* 1F1C */ slti   $at, $v0, -0x3FFC
/* 1F20 */ beql   $at, $zero, .L1F3C
/* 1F24 */ lw     $v0, 0xB8($a0)
/* 1F28 */ addiu  $t9, $v0, 0x3FFE
/* 1F2C */ sw     $t9, 0xBC($a0)
/* 1F30 */ lw     $a0, GOT_data($gp)
/* 1F34 */ lw     $a0, %lo(data_0)($a0)
.L1F38:
/* 1F38 */ lw     $v0, 0xB8($a0)
.L1F3C:
/* 1F3C */ slti   $at, $v0, 0x3FFE
/* 1F40 */ bnez   $at, .L1F50
/* 1F44 */ addiu  $t6, $v0, -0x3FFE
/* 1F48 */ b      .L1F60
/* 1F4C */ sw     $t6, 0xB8($a0)
.L1F50:
/* 1F50 */ slti   $at, $v0, -0x3FFC
/* 1F54 */ beqz   $at, .L1F60
/* 1F58 */ addiu  $t5, $v0, 0x3FFE
/* 1F5C */ sw     $t5, 0xB8($a0)
.L1F60:
/* 1F60 */ lw     $ra, 0x1C($sp)
.L1F64:
/* 1F64 */ addiu  $sp, $sp, 0x30
/* 1F68 */ jr     $ra
/* 1F6C */ nop

# Draws both layers with the light of sky and fog.
# export 3
glabel minicDraw
/* 1F70 */ lui    $gp, 0x0
/* 1F74 */ ori    $gp, $gp, 0x0
/* 1F78 */ nop
/* 1F7C */ addiu  $sp, $sp, -0x108
/* 1F80 */ sw     $s3, 0x30($sp)
/* 1F84 */ lw     $s3, GOT_data($gp)
/* 1F88 */ sw     $s7, 0x40($sp)
/* 1F8C */ or     $s7, $a0, $zero
/* 1F90 */ sw     $ra, 0x4C($sp)
/* 1F94 */ sw     $fp, 0x48($sp)
/* 1F98 */ sw     $gp, 0x44($sp)
/* 1F9C */ sw     $s6, 0x3C($sp)
/* 1FA0 */ sw     $s5, 0x38($sp)
/* 1FA4 */ sw     $s4, 0x34($sp)
/* 1FA8 */ sw     $s2, 0x2C($sp)
/* 1FAC */ sw     $s1, 0x28($sp)
/* 1FB0 */ sw     $s0, 0x24($sp)
/* 1FB4 */ sw     $a1, 0x10C($sp)
/* 1FB8 */ addiu  $s3, $s3, %lo(data_0)
/* 1FBC */ lw     $t7, GOT_data($gp)
/* 1FC0 */ sw     $zero, 0xBC($sp)
/* 1FC4 */ addiu  $t6, $sp, 0x94
/* 1FC8 */ addiu  $t7, $t7, %lo(data_21C)
/* 1FCC */ lw     $at, 0x0($t7)
/* 1FD0 */ lw     $t2, 0x4($t7)
/* 1FD4 */ mtc1   $zero, $f4
/* 1FD8 */ sw     $at, 0x0($t6)
/* 1FDC */ lw     $at, 0x8($t7)
/* 1FE0 */ sw     $t2, 0x4($t6)
/* 1FE4 */ addiu  $t3, $zero, 0xFF
/* 1FE8 */ sw     $at, 0x8($t6)
/* 1FEC */ lw     $t9, 0x0($s3)
/* 1FF0 */ addiu  $t4, $zero, 0xFF
/* 1FF4 */ addiu  $t5, $zero, 0xFF
/* 1FF8 */ sb     $t5, 0x8B($sp)
/* 1FFC */ sb     $t4, 0x8C($sp)
/* 2000 */ sb     $t3, 0x8D($sp)
/* 2004 */ beqz   $t9, .L3398
/* 2008 */ swc1   $f4, 0x90($sp)
/* 200C */ lw     $t8, GOT_data($gp)
/* 2010 */ lw     $t8, %lo(data_1B8)($t8)
/* 2014 */ bnez   $t8, .L2030
/* 2018 */ nop
/* 201C */ lw     $s5, GOT_data($gp)
/* 2020 */ addiu  $s5, $s5, %lo(data_1BC)
/* 2024 */ lw     $t6, 0x0($s5)
/* 2028 */ beql   $t6, $zero, .L339C
/* 202C */ lw     $ra, 0x4C($sp)
.L2030:
/* 2030 */ lw     $s0, GOT_gDLL_newday($gp)
/* 2034 */ lw     $s5, GOT_data($gp)
/* 2038 */ addiu  $a0, $sp, 0x8D
/* 203C */ lw     $t7, 0x0($s0)
/* 2040 */ addiu  $a1, $sp, 0x8C
/* 2044 */ addiu  $a2, $sp, 0x8B
/* 2048 */ lw     $t2, 0x0($t7)
/* 204C */ addiu  $s5, $s5, %lo(data_1BC)
/* 2050 */ lw     $t9, 0x3C($t2)  # gDLL_newday[14]
/* 2054 */ jalr   $t9
/* 2058 */ nop
/* 205C */ lw     $t5, 0x0($s0)
/* 2060 */ addiu  $t3, $sp, 0x83
/* 2064 */ addiu  $t4, $sp, 0x82
/* 2068 */ sw     $t4, 0x14($sp)
/* 206C */ sw     $t3, 0x10($sp)
/* 2070 */ lw     $t8, 0x0($t5)
/* 2074 */ lw     $gp, 0x44($sp)
/* 2078 */ addiu  $a0, $sp, 0x87
/* 207C */ lw     $t9, 0x40($t8)  # gDLL_newday[15]
/* 2080 */ addiu  $a1, $sp, 0x86
/* 2084 */ addiu  $a2, $sp, 0x85
/* 2088 */ jalr   $t9
/* 208C */ addiu  $a3, $sp, 0x84
/* 2090 */ lw     $gp, 0x44($sp)
/* 2094 */ addiu  $a0, $sp, 0x8A
/* 2098 */ addiu  $a1, $sp, 0x89
/* 209C */ lw     $t9, GOT_lightGetAmbient($gp)
/* 20A0 */ addiu  $a2, $sp, 0x88
/* 20A4 */ jalr   $t9
/* 20A8 */ nop
/* 20AC */ lw     $gp, 0x44($sp)
/* 20B0 */ or     $a0, $s7, $zero
/* 20B4 */ lw     $s6, GOT_gDLL_newfog($gp)
/* 20B8 */ lw     $t6, 0x0($s6)
/* 20BC */ lw     $t7, 0x0($t6)
/* 20C0 */ lw     $t9, 0x10($t7)  # gDLL_newfog[3]
/* 20C4 */ jalr   $t9
/* 20C8 */ nop
/* 20CC */ lw     $gp, 0x44($sp)
/* 20D0 */ lw     $t9, GOT_camGetView($gp)
/* 20D4 */ jalr   $t9
/* 20D8 */ nop
/* 20DC */ lw     $t2, 0x0($s5)
/* 20E0 */ lw     $gp, 0x44($sp)
/* 20E4 */ sw     $v0, 0xE0($sp)
/* 20E8 */ beqz   $t2, .L22B8
/* 20EC */ nop
/* 20F0 */ lw     $t0, 0x0($s3)
/* 20F4 */ addiu  $a1, $zero, 0x1
/* 20F8 */ addiu  $fp, $zero, 0x4
/* 20FC */ lbu    $t3, 0x144($t0)
/* 2100 */ addiu  $s4, $zero, 0x2
/* 2104 */ addiu  $t1, $zero, 0x1
/* 2108 */ beql   $t3, $zero, .L2198
/* 210C */ lw     $t6, 0x94($t0)
/* 2110 */ lw     $t4, 0x94($t0)
/* 2114 */ lw     $v1, GOT_data($gp)
/* 2118 */ addiu  $a2, $zero, 0x9
/* 211C */ sll    $t5, $t4, 2
/* 2120 */ addu   $t8, $t0, $t5
/* 2124 */ lw     $s0, 0x78($t8)
/* 2128 */ addiu  $a0, $zero, 0x3
/* 212C */ addiu  $v1, $v1, %lo(data_1CC)
/* 2130 */ addiu  $s0, $s0, 0x10
.L2134:
/* 2134 */ bne    $a1, $fp, .L2148
/* 2138 */ nop
/* 213C */ lw     $t6, 0x0($v1)
/* 2140 */ addiu  $t7, $t6, 0x14
/* 2144 */ sh     $t7, 0x2($s0)
.L2148:
/* 2148 */ bne    $a1, $a0, .L215C
/* 214C */ addiu  $s0, $s0, 0x10
/* 2150 */ lw     $t9, 0x0($v1)
/* 2154 */ addiu  $t2, $t9, 0x14
/* 2158 */ sh     $t2, 0x2($s0)
.L215C:
/* 215C */ bne    $a1, $s4, .L2170
/* 2160 */ addiu  $s0, $s0, 0x10
/* 2164 */ lw     $t3, 0x0($v1)
/* 2168 */ addiu  $t4, $t3, 0x14
/* 216C */ sh     $t4, 0x2($s0)
.L2170:
/* 2170 */ bne    $a1, $t1, .L2184
/* 2174 */ addiu  $s0, $s0, 0x10
/* 2178 */ lw     $t5, 0x0($v1)
/* 217C */ addiu  $t8, $t5, 0x14
/* 2180 */ sh     $t8, 0x2($s0)
.L2184:
/* 2184 */ addiu  $a1, $a1, 0x4
/* 2188 */ bne    $a1, $a2, .L2134
/* 218C */ addiu  $s0, $s0, 0x10
/* 2190 */ lw     $t0, 0x0($s3)
/* 2194 */ lw     $t6, 0x94($t0)
.L2198:
/* 2198 */ lw     $t3, GOT_data($gp)
/* 219C */ lw     $t2, 0xBC($t0)
/* 21A0 */ sll    $t7, $t6, 2
/* 21A4 */ lh     $t3, %lo(data_C0)($t3)
/* 21A8 */ addu   $t9, $t0, $t7
/* 21AC */ lw     $s0, 0x78($t9)
/* 21B0 */ sll    $t4, $t3, 5
/* 21B4 */ addu   $t5, $t2, $t4
/* 21B8 */ lw     $t7, GOT_data($gp)
/* 21BC */ sh     $t5, 0x8($s0)
/* 21C0 */ lw     $t8, 0x0($s3)
/* 21C4 */ lh     $t7, %lo(data_C0+2)($t7)
/* 21C8 */ lw     $v1, GOT_data($gp)
/* 21CC */ lw     $t6, 0xB8($t8)
/* 21D0 */ lw     $a0, GOT_data($gp)
/* 21D4 */ sll    $t9, $t7, 5
/* 21D8 */ addu   $t3, $t6, $t9
/* 21DC */ sh     $t3, 0xA($s0)
/* 21E0 */ addiu  $s0, $s0, 0x10
/* 21E4 */ addiu  $v1, $v1, %lo(data_C4)
/* 21E8 */ addiu  $a0, $a0, %lo(data_E4)
.L21EC:
/* 21EC */ lw     $t2, 0x0($s3)
/* 21F0 */ lh     $t5, 0x0($v1)
/* 21F4 */ addiu  $v1, $v1, 0x10
/* 21F8 */ lw     $t4, 0xBC($t2)
/* 21FC */ sll    $t8, $t5, 5
/* 2200 */ addiu  $s0, $s0, 0x40
/* 2204 */ addu   $t7, $t4, $t8
/* 2208 */ sh     $t7, -0x38($s0)
/* 220C */ lw     $t6, 0x0($s3)
/* 2210 */ lh     $t3, -0xE($v1)
/* 2214 */ lw     $t9, 0xB8($t6)
/* 2218 */ sll    $t2, $t3, 5
/* 221C */ addu   $t5, $t9, $t2
/* 2220 */ sh     $t5, -0x36($s0)
/* 2224 */ lw     $t4, 0x0($s3)
/* 2228 */ lh     $t7, -0xC($v1)
/* 222C */ lw     $t8, 0xBC($t4)
/* 2230 */ sll    $t6, $t7, 5
/* 2234 */ addu   $t3, $t8, $t6
/* 2238 */ sh     $t3, -0x28($s0)
/* 223C */ lw     $t9, 0x0($s3)
/* 2240 */ lh     $t5, -0xA($v1)
/* 2244 */ lw     $t2, 0xB8($t9)
/* 2248 */ sll    $t4, $t5, 5
/* 224C */ addu   $t7, $t2, $t4
/* 2250 */ sh     $t7, -0x26($s0)
/* 2254 */ lw     $t8, 0x0($s3)
/* 2258 */ lh     $t3, -0x8($v1)
/* 225C */ lw     $t6, 0xBC($t8)
/* 2260 */ sll    $t9, $t3, 5
/* 2264 */ addu   $t5, $t6, $t9
/* 2268 */ sh     $t5, -0x18($s0)
/* 226C */ lw     $t2, 0x0($s3)
/* 2270 */ lh     $t7, -0x6($v1)
/* 2274 */ lw     $t4, 0xB8($t2)
/* 2278 */ sll    $t8, $t7, 5
/* 227C */ addu   $t3, $t4, $t8
/* 2280 */ sh     $t3, -0x16($s0)
/* 2284 */ lw     $t6, 0x0($s3)
/* 2288 */ lh     $t5, -0x4($v1)
/* 228C */ lw     $t9, 0xBC($t6)
/* 2290 */ sll    $t2, $t5, 5
/* 2294 */ addu   $t7, $t9, $t2
/* 2298 */ sh     $t7, -0x8($s0)
/* 229C */ lw     $t4, 0x0($s3)
/* 22A0 */ lh     $t3, -0x2($v1)
/* 22A4 */ lw     $t8, 0xB8($t4)
/* 22A8 */ sll    $t6, $t3, 5
/* 22AC */ addu   $t5, $t8, $t6
/* 22B0 */ bne    $v1, $a0, .L21EC
/* 22B4 */ sh     $t5, -0x6($s0)
.L22B8:
/* 22B8 */ lw     $t9, GOT_data($gp)
/* 22BC */ addiu  $t1, $zero, 0x1
/* 22C0 */ addiu  $s4, $zero, 0x2
/* 22C4 */ lw     $t9, %lo(data_1B8)($t9)
/* 22C8 */ addiu  $fp, $zero, 0x4
/* 22CC */ beql   $t9, $zero, .L23F8
/* 22D0 */ lw     $t0, 0x0($s3)
/* 22D4 */ lw     $t0, 0x0($s3)
/* 22D8 */ or     $v1, $zero, $zero
/* 22DC */ or     $s1, $zero, $zero
/* 22E0 */ lw     $t2, 0xB0($t0)
/* 22E4 */ lh     $t3, 0xF4($t0)
/* 22E8 */ or     $a3, $zero, $zero
/* 22EC */ sll    $t7, $t2, 2
/* 22F0 */ addu   $t4, $t0, $t7
/* 22F4 */ blez   $t3, .L23F4
/* 22F8 */ lw     $s2, 0x80($t4)
.L22FC:
/* 22FC */ lw     $t6, GOT_data($gp)
/* 2300 */ sll    $t8, $v1, 1
/* 2304 */ or     $a1, $zero, $zero
/* 2308 */ addiu  $t6, $t6, %lo(data_108)
/* 230C */ addu   $a0, $t8, $t6
.L2310:
/* 2310 */ lw     $t5, 0x0($s3)
/* 2314 */ lhu    $t4, 0x0($a0)
/* 2318 */ lw     $t9, 0x88($t5)
/* 231C */ addu   $t2, $t9, $a3
/* 2320 */ lw     $t7, 0x4($t2)
/* 2324 */ addu   $t3, $t7, $t4
/* 2328 */ beqz   $a1, .L2338
/* 232C */ sh     $t3, 0x0($s2)
/* 2330 */ bnel   $a1, $t1, .L2368
/* 2334 */ lw     $t4, 0x0($s3)
.L2338:
/* 2338 */ lw     $t8, 0x0($s3)
/* 233C */ lw     $t6, 0x88($t8)
/* 2340 */ addu   $v1, $t6, $a3
/* 2344 */ lwc1   $f6, 0x14($v1)
/* 2348 */ lw     $t5, 0x8($v1)
/* 234C */ trunc.w.s $f8, $f6
/* 2350 */ mfc1   $t2, $f8
/* 2354 */ nop
/* 2358 */ subu   $t7, $t5, $t2
/* 235C */ b      .L238C
/* 2360 */ sh     $t7, 0x2($s2)
/* 2364 */ lw     $t4, 0x0($s3)
.L2368:
/* 2368 */ lw     $t3, 0x88($t4)
/* 236C */ addu   $v1, $t3, $a3
/* 2370 */ lwc1   $f10, 0x18($v1)
/* 2374 */ lw     $t8, 0x8($v1)
/* 2378 */ trunc.w.s $f4, $f10
/* 237C */ mfc1   $t9, $f4
/* 2380 */ nop
/* 2384 */ subu   $t5, $t8, $t9
/* 2388 */ sh     $t5, 0x2($s2)
.L238C:
/* 238C */ lw     $t2, 0x0($s3)
/* 2390 */ lhu    $t6, 0x2($a0)
/* 2394 */ addiu  $a1, $a1, 0x1
/* 2398 */ lw     $t7, 0x88($t2)
/* 239C */ addiu  $s2, $s2, 0x10
/* 23A0 */ addiu  $a0, $a0, 0x4
/* 23A4 */ addu   $t4, $t7, $a3
/* 23A8 */ lw     $t3, 0xC($t4)
/* 23AC */ addu   $t8, $t3, $t6
/* 23B0 */ sh     $t8, -0xC($s2)
/* 23B4 */ lw     $t9, 0x0($s3)
/* 23B8 */ lw     $t5, 0x88($t9)
/* 23BC */ addu   $t2, $t5, $a3
/* 23C0 */ lwc1   $f6, 0x1C($t2)
/* 23C4 */ trunc.w.s $f8, $f6
/* 23C8 */ mfc1   $t6, $f8
/* 23CC */ bne    $a1, $fp, .L2310
/* 23D0 */ sb     $t6, -0x1($s2)
/* 23D4 */ lw     $t8, 0x0($s3)
/* 23D8 */ addiu  $s1, $s1, 0x1
/* 23DC */ addiu  $a3, $a3, 0x28
/* 23E0 */ lh     $t9, 0xF4($t8)
/* 23E4 */ or     $v1, $zero, $zero
/* 23E8 */ slt    $at, $s1, $t9
/* 23EC */ bnez   $at, .L22FC
/* 23F0 */ nop
.L23F4:
/* 23F4 */ lw     $t0, 0x0($s3)
.L23F8:
/* 23F8 */ lw     $t5, 0x98($t0)
/* 23FC */ sll    $t2, $t5, 2
/* 2400 */ addu   $t7, $t0, $t2
/* 2404 */ lw     $t4, 0x0($t7)
/* 2408 */ sw     $t4, 0xEC($sp)
/* 240C */ lw     $t3, 0xB4($t0)
/* 2410 */ lw     $t4, 0x0($s5)
/* 2414 */ sll    $t6, $t3, 2
/* 2418 */ addu   $t8, $t0, $t6
/* 241C */ lw     $t9, 0x8($t8)
/* 2420 */ sw     $t9, 0xE4($sp)
/* 2424 */ lw     $t5, 0xB0($t0)
/* 2428 */ sll    $t2, $t5, 2
/* 242C */ addu   $t7, $t0, $t2
/* 2430 */ bnez   $t4, .L2448
/* 2434 */ lw     $s2, 0x80($t7)
/* 2438 */ lw     $t3, GOT_data($gp)
/* 243C */ lw     $t3, %lo(data_1B8)($t3)
/* 2440 */ beqz   $t3, .L31DC
/* 2444 */ nop
.L2448:
/* 2448 */ lwc1   $f10, 0x44($v0)
/* 244C */ swc1   $f10, 0xD0($sp)
/* 2450 */ lh     $t6, 0xF4($t0)
/* 2454 */ bne    $s4, $t6, .L2470
/* 2458 */ lui    $at, 0x4248
/* 245C */ mtc1   $at, $f6
/* 2460 */ lwc1   $f4, 0x48($v0)
/* 2464 */ sub.s  $f8, $f4, $f6
/* 2468 */ b      .L2478
/* 246C */ swc1   $f8, 0xD4($sp)
.L2470:
/* 2470 */ lwc1   $f10, 0x48($v0)
/* 2474 */ swc1   $f10, 0xD4($sp)
.L2478:
/* 2478 */ lw     $t8, 0xE0($sp)
/* 247C */ lui    $at, 0x3F80
/* 2480 */ mtc1   $at, $f6
/* 2484 */ lwc1   $f4, 0x4C($t8)
/* 2488 */ sh     $zero, 0xC8($sp)
/* 248C */ sh     $zero, 0xC6($sp)
/* 2490 */ swc1   $f4, 0xD8($sp)
/* 2494 */ swc1   $f6, 0xCC($sp)
/* 2498 */ lh     $t9, 0xFC($t0)
/* 249C */ lw     $t5, 0x0($s6)
/* 24A0 */ sh     $t9, 0xC4($sp)
/* 24A4 */ lw     $t2, 0x0($t5)
/* 24A8 */ lw     $t9, 0x34($t2)  # gDLL_newfog[12]
/* 24AC */ jalr   $t9
/* 24B0 */ nop
/* 24B4 */ sll    $v1, $v0, 16
/* 24B8 */ sra    $t7, $v1, 16
/* 24BC */ slti   $at, $v0, 0x100
/* 24C0 */ or     $v1, $t7, $zero
/* 24C4 */ lw     $gp, 0x44($sp)
/* 24C8 */ bnez   $at, .L24D4
/* 24CC */ addiu  $t1, $zero, 0x1
/* 24D0 */ addiu  $v1, $zero, 0xFF
.L24D4:
/* 24D4 */ bgez   $v1, .L24E0
/* 24D8 */ addiu  $at, $zero, 0xFF
/* 24DC */ or     $v1, $zero, $zero
.L24E0:
/* 24E0 */ bne    $v1, $at, .L2550
/* 24E4 */ or     $a0, $s7, $zero
/* 24E8 */ lw     $t4, 0x0($s3)
/* 24EC */ lw     $t9, GOT_texSetup($gp)
/* 24F0 */ lui    $a3, 0x8000
/* 24F4 */ lw     $a1, 0x90($t4)
/* 24F8 */ sh     $v1, 0x8E($sp)
/* 24FC */ sw     $t1, 0x18($sp)
/* 2500 */ sw     $zero, 0x14($sp)
/* 2504 */ sw     $zero, 0x10($sp)
/* 2508 */ ori    $a3, $a3, 0x10
/* 250C */ or     $a0, $s7, $zero
/* 2510 */ jalr   $t9
/* 2514 */ or     $a2, $zero, $zero
/* 2518 */ lw     $t3, 0x0($s3)
/* 251C */ lw     $gp, 0x44($sp)
/* 2520 */ or     $a0, $s7, $zero
/* 2524 */ lwc1   $f8, 0xC4($t3)
/* 2528 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 252C */ lbu    $a1, 0x8A($sp)
/* 2530 */ trunc.w.s $f10, $f8
/* 2534 */ lbu    $a2, 0x89($sp)
/* 2538 */ lbu    $a3, 0x88($sp)
/* 253C */ mfc1   $t8, $f10
/* 2540 */ jalr   $t9
/* 2544 */ sw     $t8, 0x10($sp)
/* 2548 */ b      .L25B0
/* 254C */ lw     $gp, 0x44($sp)
.L2550:
/* 2550 */ lw     $t5, 0x0($s3)
/* 2554 */ lw     $t9, GOT_texSetup($gp)
/* 2558 */ lui    $a3, 0x8000
/* 255C */ lw     $a1, 0x90($t5)
/* 2560 */ sh     $v1, 0x8E($sp)
/* 2564 */ sw     $t1, 0x18($sp)
/* 2568 */ sw     $zero, 0x14($sp)
/* 256C */ sw     $zero, 0x10($sp)
/* 2570 */ ori    $a3, $a3, 0x10
/* 2574 */ jalr   $t9
/* 2578 */ or     $a2, $zero, $zero
/* 257C */ lw     $t2, 0x0($s3)
/* 2580 */ lw     $gp, 0x44($sp)
/* 2584 */ or     $a0, $s7, $zero
/* 2588 */ lwc1   $f4, 0xC4($t2)
/* 258C */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 2590 */ lbu    $a1, 0x8D($sp)
/* 2594 */ trunc.w.s $f6, $f4
/* 2598 */ lbu    $a2, 0x8C($sp)
/* 259C */ lbu    $a3, 0x8B($sp)
/* 25A0 */ mfc1   $t7, $f6
/* 25A4 */ jalr   $t9
/* 25A8 */ sw     $t7, 0x10($sp)
/* 25AC */ lw     $gp, 0x44($sp)
.L25B0:
/* 25B0 */ lw     $t4, 0x0($s3)
/* 25B4 */ addiu  $s6, $zero, 0x5
/* 25B8 */ lui    $t6, 0xEF18
/* 25BC */ lb     $t3, 0x147($t4)
/* 25C0 */ lui    $t5, 0xEF18
/* 25C4 */ ori    $t6, $t6, 0x2C00
/* 25C8 */ beq    $s6, $t3, .L2600
/* 25CC */ ori    $t5, $t5, 0x2C00
/* 25D0 */ lw     $v0, 0x0($s7)
/* 25D4 */ lui    $t8, 0x10
/* 25D8 */ ori    $t8, $t8, 0x4340
/* 25DC */ sw     $t8, 0x4($v0)
/* 25E0 */ sw     $t6, 0x0($v0)
/* 25E4 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 25E8 */ or     $a0, $s7, $zero
/* 25EC */ jalr   $t9
/* 25F0 */ nop
/* 25F4 */ lw     $gp, 0x44($sp)
/* 25F8 */ b      .L262C
/* 25FC */ addiu  $t1, $zero, 0x1
.L2600:
/* 2600 */ lw     $v0, 0x0($s7)
/* 2604 */ lui    $t2, 0x10
/* 2608 */ ori    $t2, $t2, 0x4340
/* 260C */ sw     $t2, 0x4($v0)
/* 2610 */ sw     $t5, 0x0($v0)
/* 2614 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 2618 */ or     $a0, $s7, $zero
/* 261C */ jalr   $t9
/* 2620 */ nop
/* 2624 */ lw     $gp, 0x44($sp)
/* 2628 */ addiu  $t1, $zero, 0x1
.L262C:
/* 262C */ lw     $t0, 0x0($s3)
/* 2630 */ mtc1   $zero, $f8
/* 2634 */ or     $a0, $s7, $zero
/* 2638 */ lwc1   $f0, 0xC4($t0)
/* 263C */ lw     $t9, 0x94($t0)
/* 2640 */ lw     $a1, 0x10C($sp)
/* 2644 */ c.lt.s $f8, $f0
/* 2648 */ sll    $t7, $t9, 2
/* 264C */ addu   $t4, $t0, $t7
/* 2650 */ lw     $s0, 0x78($t4)
/* 2654 */ bc1f   .L26C0
/* 2658 */ addiu  $a2, $sp, 0xC4
/* 265C */ lw     $t9, GOT_camPushTransform($gp)
/* 2660 */ mtc1   $zero, $f10
/* 2664 */ lui    $a3, 0x3F80
/* 2668 */ sw     $zero, 0x14($sp)
/* 266C */ jalr   $t9
/* 2670 */ swc1   $f10, 0x10($sp)
/* 2674 */ lui    $s5, 0x100
/* 2678 */ ori    $s5, $s5, 0x9012
/* 267C */ lw     $gp, 0x44($sp)
/* 2680 */ lw     $v0, 0x0($s7)
/* 2684 */ lui    $at, 0x8000
/* 2688 */ addu   $t6, $s0, $at
/* 268C */ addiu  $t3, $v0, 0x8
/* 2690 */ sw     $t3, 0x0($s7)
/* 2694 */ sw     $t6, 0x4($v0)
/* 2698 */ sw     $s5, 0x0($v0)
/* 269C */ lw     $t9, GOT_dlTriangles($gp)
/* 26A0 */ or     $a0, $s7, $zero
/* 26A4 */ lw     $a1, 0xEC($sp)
/* 26A8 */ jalr   $t9
/* 26AC */ addiu  $a2, $zero, 0x8
/* 26B0 */ lw     $t0, 0x0($s3)
/* 26B4 */ lw     $gp, 0x44($sp)
/* 26B8 */ addiu  $t1, $zero, 0x1
/* 26BC */ lwc1   $f0, 0xC4($t0)
.L26C0:
/* 26C0 */ mtc1   $zero, $f4
/* 26C4 */ lui    $s5, 0x100
/* 26C8 */ ori    $s5, $s5, 0x9012
/* 26CC */ c.lt.s $f4, $f0
/* 26D0 */ nop
/* 26D4 */ bc1fl  .L2794
/* 26D8 */ mtc1   $zero, $f10
/* 26DC */ lh     $t8, 0xF4($t0)
/* 26E0 */ lw     $v0, 0xE0($sp)
/* 26E4 */ lui    $at, 0x3F80
/* 26E8 */ bne    $t1, $t8, .L2790
/* 26EC */ or     $a0, $s7, $zero
/* 26F0 */ lwc1   $f6, 0x44($v0)
/* 26F4 */ mtc1   $at, $f0
/* 26F8 */ lui    $at, 0x4220
/* 26FC */ swc1   $f6, 0xD0($sp)
/* 2700 */ lwc1   $f8, 0x48($v0)
/* 2704 */ mtc1   $at, $f10
/* 2708 */ lw     $t9, GOT_camPushTransform($gp)
/* 270C */ lui    $at, 0x8000
/* 2710 */ add.s  $f4, $f8, $f10
/* 2714 */ mtc1   $zero, $f8
/* 2718 */ mfc1   $a3, $f0
/* 271C */ addu   $s1, $s0, $at
/* 2720 */ swc1   $f4, 0xD4($sp)
/* 2724 */ lwc1   $f6, 0x4C($v0)
/* 2728 */ sh     $zero, 0xC8($sp)
/* 272C */ sh     $zero, 0xC6($sp)
/* 2730 */ swc1   $f0, 0xCC($sp)
/* 2734 */ swc1   $f6, 0xD8($sp)
/* 2738 */ lh     $t5, 0xFC($t0)
/* 273C */ sw     $zero, 0x14($sp)
/* 2740 */ lw     $a1, 0x10C($sp)
/* 2744 */ addiu  $a2, $sp, 0xC4
/* 2748 */ swc1   $f8, 0x10($sp)
/* 274C */ jalr   $t9
/* 2750 */ sh     $t5, 0xC4($sp)
/* 2754 */ lw     $gp, 0x44($sp)
/* 2758 */ lw     $v0, 0x0($s7)
/* 275C */ addiu  $t2, $v0, 0x8
/* 2760 */ sw     $t2, 0x0($s7)
/* 2764 */ sw     $s1, 0x4($v0)
/* 2768 */ sw     $s5, 0x0($v0)
/* 276C */ lw     $t9, GOT_dlTriangles($gp)
/* 2770 */ or     $a0, $s7, $zero
/* 2774 */ lw     $a1, 0xEC($sp)
/* 2778 */ jalr   $t9
/* 277C */ addiu  $a2, $zero, 0x8
/* 2780 */ lw     $gp, 0x44($sp)
/* 2784 */ addiu  $t1, $zero, 0x1
/* 2788 */ b      .L2858
/* 278C */ lw     $t0, 0x0($s3)
.L2790:
/* 2790 */ mtc1   $zero, $f10
.L2794:
/* 2794 */ nop
/* 2798 */ c.lt.s $f10, $f0
/* 279C */ nop
/* 27A0 */ bc1f   .L2858
/* 27A4 */ nop
/* 27A8 */ lh     $t9, 0xF4($t0)
/* 27AC */ lw     $t7, 0xE0($sp)
/* 27B0 */ lui    $at, 0x40A0
/* 27B4 */ bne    $s4, $t9, .L2858
/* 27B8 */ or     $a0, $s7, $zero
/* 27BC */ lwc1   $f4, 0x44($t7)
/* 27C0 */ mtc1   $at, $f8
/* 27C4 */ lui    $at, 0x3F80
/* 27C8 */ swc1   $f4, 0xD0($sp)
/* 27CC */ lwc1   $f6, 0x48($t7)
/* 27D0 */ lw     $t9, GOT_camPushTransform($gp)
/* 27D4 */ lw     $a1, 0x10C($sp)
/* 27D8 */ add.s  $f10, $f6, $f8
/* 27DC */ mtc1   $at, $f6
/* 27E0 */ mtc1   $zero, $f8
/* 27E4 */ lui    $at, 0x8000
/* 27E8 */ swc1   $f10, 0xD4($sp)
/* 27EC */ lwc1   $f4, 0x4C($t7)
/* 27F0 */ sh     $zero, 0xC8($sp)
/* 27F4 */ sh     $zero, 0xC6($sp)
/* 27F8 */ swc1   $f6, 0xCC($sp)
/* 27FC */ swc1   $f4, 0xD8($sp)
/* 2800 */ lh     $t4, 0xFC($t0)
/* 2804 */ sw     $zero, 0x14($sp)
/* 2808 */ addu   $s1, $s0, $at
/* 280C */ addiu  $a2, $sp, 0xC4
/* 2810 */ lui    $a3, 0x3F80
/* 2814 */ swc1   $f8, 0x10($sp)
/* 2818 */ jalr   $t9
/* 281C */ sh     $t4, 0xC4($sp)
/* 2820 */ lw     $gp, 0x44($sp)
/* 2824 */ lw     $v0, 0x0($s7)
/* 2828 */ addiu  $t3, $v0, 0x8
/* 282C */ sw     $t3, 0x0($s7)
/* 2830 */ sw     $s1, 0x4($v0)
/* 2834 */ sw     $s5, 0x0($v0)
/* 2838 */ lw     $t9, GOT_dlTriangles($gp)
/* 283C */ or     $a0, $s7, $zero
/* 2840 */ lw     $a1, 0xEC($sp)
/* 2844 */ jalr   $t9
/* 2848 */ addiu  $a2, $zero, 0x8
/* 284C */ lw     $gp, 0x44($sp)
/* 2850 */ addiu  $t1, $zero, 0x1
/* 2854 */ lw     $t0, 0x0($s3)
.L2858:
/* 2858 */ lw     $v0, GOT_data($gp)
/* 285C */ lbu    $v0, %lo(data_2C)($v0)
/* 2860 */ beql   $v0, $zero, .L2ABC
/* 2864 */ lwc1   $f2, 0xB4($sp)
/* 2868 */ lb     $t6, 0x147($t0)
/* 286C */ lw     $t5, 0xE0($sp)
/* 2870 */ ori    $t2, $zero, 0xFFFF
/* 2874 */ bnez   $t6, .L2888
/* 2878 */ or     $a0, $s7, $zero
/* 287C */ lb     $t8, 0x148($t0)
/* 2880 */ beql   $t8, $zero, .L2ABC
/* 2884 */ lwc1   $f2, 0xB4($sp)
.L2888:
/* 2888 */ lh     $v0, 0x0($t5)
/* 288C */ ori    $at, $zero, 0xFFFF
/* 2890 */ addiu  $t9, $zero, 0xFF
/* 2894 */ bgez   $v0, .L28A4
/* 2898 */ or     $v1, $v0, $zero
/* 289C */ b      .L28A8
/* 28A0 */ addu   $v1, $v0, $at
.L28A4:
/* 28A4 */ sw     $v0, 0xBC($sp)
.L28A8:
/* 28A8 */ sw     $t9, 0x10($sp)
/* 28AC */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 28B0 */ addiu  $v1, $v1, 0x3FD2
/* 28B4 */ subu   $v1, $t2, $v1
/* 28B8 */ lbu    $a3, 0x88($sp)
/* 28BC */ lbu    $a1, 0x8A($sp)
/* 28C0 */ lbu    $a2, 0x89($sp)
/* 28C4 */ jalr   $t9
/* 28C8 */ sw     $v1, 0xBC($sp)
/* 28CC */ lw     $gp, 0x44($sp)
/* 28D0 */ addiu  $t7, $zero, 0xFF
/* 28D4 */ sw     $t7, 0x10($sp)
/* 28D8 */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 28DC */ or     $a0, $s7, $zero
/* 28E0 */ addiu  $a1, $zero, 0xFF
/* 28E4 */ addiu  $a2, $zero, 0xFF
/* 28E8 */ jalr   $t9
/* 28EC */ addiu  $a3, $zero, 0xFF
/* 28F0 */ lw     $gp, 0x44($sp)
/* 28F4 */ lw     $t0, 0x0($s3)
/* 28F8 */ mtc1   $zero, $f0
/* 28FC */ lw     $at, GOT_data($gp)
/* 2900 */ lw     $t4, 0x94($t0)
/* 2904 */ lw     $t9, GOT_text($gp)
/* 2908 */ lwc1   $f10, %lo(data_1D0)($at)
/* 290C */ lw     $at, GOT_data($gp)
/* 2910 */ sll    $t3, $t4, 2
/* 2914 */ addu   $t6, $t0, $t3
/* 2918 */ lwc1   $f4, %lo(data_1D4)($at)
/* 291C */ lw     $at, GOT_data($gp)
/* 2920 */ lw     $s0, 0x78($t6)
/* 2924 */ addiu  $t9, $t9, %lo(minicAngle)
/* 2928 */ lwc1   $f6, %lo(data_1D8)($at)
/* 292C */ lui    $at, 0x3F80
/* 2930 */ mtc1   $at, $f8
/* 2934 */ addiu  $a0, $sp, 0x94
/* 2938 */ addiu  $a1, $sp, 0xA0
/* 293C */ addiu  $a2, $sp, 0x90
/* 2940 */ swc1   $f0, 0x9C($sp)
/* 2944 */ swc1   $f0, 0x94($sp)
/* 2948 */ swc1   $f10, 0xA0($sp)
/* 294C */ swc1   $f4, 0xA4($sp)
/* 2950 */ addiu  $s0, $s0, 0x90
/* 2954 */ swc1   $f6, 0xA8($sp)
/* 2958 */ jalr   $t9
/* 295C */ swc1   $f8, 0x98($sp)
/* 2960 */ lbu    $s4, 0x8A($sp)
/* 2964 */ lw     $gp, 0x44($sp)
/* 2968 */ lbu    $a3, 0x88($sp)
/* 296C */ mtc1   $s4, $f10
/* 2970 */ addiu  $t1, $zero, 0x1
/* 2974 */ lbu    $s5, 0x89($sp)
/* 2978 */ bgez   $s4, .L2990
/* 297C */ cvt.s.w $f0, $f10
/* 2980 */ lui    $at, 0x4F80
/* 2984 */ mtc1   $at, $f4
/* 2988 */ nop
/* 298C */ add.s  $f0, $f0, $f4
.L2990:
/* 2990 */ mtc1   $s5, $f6
/* 2994 */ mov.s  $f2, $f0
/* 2998 */ bgez   $s5, .L29B0
/* 299C */ cvt.s.w $f16, $f6
/* 29A0 */ lui    $at, 0x4F80
/* 29A4 */ mtc1   $at, $f8
/* 29A8 */ nop
/* 29AC */ add.s  $f16, $f16, $f8
.L29B0:
/* 29B0 */ mtc1   $a3, $f10
/* 29B4 */ mov.s  $f12, $f16
/* 29B8 */ bgez   $a3, .L29D0
/* 29BC */ cvt.s.w $f18, $f10
/* 29C0 */ lui    $at, 0x4F80
/* 29C4 */ mtc1   $at, $f4
/* 29C8 */ nop
/* 29CC */ add.s  $f18, $f18, $f4
.L29D0:
/* 29D0 */ lw     $at, GOT_ro($gp)
/* 29D4 */ lwc1   $f6, 0x90($sp)
/* 29D8 */ mov.s  $f14, $f18
/* 29DC */ lwc1   $f8, %lo(ro_28)($at)
/* 29E0 */ c.lt.s $f6, $f8
/* 29E4 */ nop
/* 29E8 */ bc1f   .L2A80
/* 29EC */ nop
/* 29F0 */ lw     $at, GOT_ro($gp)
/* 29F4 */ mtc1   $zero, $f8
/* 29F8 */ lwc1   $f10, %lo(ro_2C)($at)
/* 29FC */ lui    $at, 0xBF80
/* 2A00 */ sub.s  $f4, $f6, $f10
/* 2A04 */ c.lt.s $f4, $f8
/* 2A08 */ swc1   $f4, 0x90($sp)
/* 2A0C */ bc1f   .L2A24
/* 2A10 */ nop
/* 2A14 */ mtc1   $at, $f6
/* 2A18 */ nop
/* 2A1C */ mul.s  $f10, $f4, $f6
/* 2A20 */ swc1   $f10, 0x90($sp)
.L2A24:
/* 2A24 */ lw     $at, GOT_ro($gp)
/* 2A28 */ lwc1   $f8, 0x90($sp)
/* 2A2C */ lwc1   $f4, %lo(ro_30)($at)
/* 2A30 */ lui    $at, 0x437F
/* 2A34 */ mtc1   $at, $f10
/* 2A38 */ div.s  $f6, $f8, $f4
/* 2A3C */ sub.s  $f8, $f0, $f10
/* 2A40 */ mtc1   $at, $f10
/* 2A44 */ lui    $at, 0x4316
/* 2A48 */ mul.s  $f4, $f8, $f6
/* 2A4C */ mtc1   $at, $f8
/* 2A50 */ swc1   $f6, 0x90($sp)
/* 2A54 */ add.s  $f2, $f4, $f10
/* 2A58 */ sub.s  $f4, $f16, $f8
/* 2A5C */ mtc1   $at, $f8
/* 2A60 */ lui    $at, 0x4220
/* 2A64 */ mul.s  $f10, $f4, $f6
/* 2A68 */ mtc1   $at, $f4
/* 2A6C */ add.s  $f12, $f10, $f8
/* 2A70 */ sub.s  $f10, $f18, $f4
/* 2A74 */ mtc1   $at, $f4
/* 2A78 */ mul.s  $f8, $f10, $f6
/* 2A7C */ add.s  $f14, $f8, $f4
.L2A80:
/* 2A80 */ lw     $at, GOT_data($gp)
/* 2A84 */ mtc1   $zero, $f6
/* 2A88 */ lw     $v0, GOT_data($gp)
/* 2A8C */ lwc1   $f10, %lo(data_1D0)($at)
/* 2A90 */ lw     $at, GOT_data($gp)
/* 2A94 */ lw     $t0, 0x0($s3)
/* 2A98 */ swc1   $f2, 0xB4($sp)
/* 2A9C */ lwc1   $f8, %lo(data_1D8)($at)
/* 2AA0 */ swc1   $f12, 0xB0($sp)
/* 2AA4 */ swc1   $f14, 0xAC($sp)
/* 2AA8 */ lbu    $v0, %lo(data_2C)($v0)
/* 2AAC */ swc1   $f6, 0x98($sp)
/* 2AB0 */ swc1   $f10, 0x94($sp)
/* 2AB4 */ swc1   $f8, 0x9C($sp)
/* 2AB8 */ lwc1   $f2, 0xB4($sp)
.L2ABC:
/* 2ABC */ lwc1   $f12, 0xB0($sp)
/* 2AC0 */ beqz   $v0, .L2E6C
/* 2AC4 */ lwc1   $f14, 0xAC($sp)
/* 2AC8 */ lb     $t8, 0x147($t0)
/* 2ACC */ lui    $at, 0x3F80
/* 2AD0 */ or     $a0, $s7, $zero
/* 2AD4 */ beqz   $t8, .L2E6C
/* 2AD8 */ nop
/* 2ADC */ lw     $v0, 0xE0($sp)
/* 2AE0 */ mtc1   $at, $f0
/* 2AE4 */ lw     $t9, GOT_camPushTransform($gp)
/* 2AE8 */ lwc1   $f4, 0xC($v0)
/* 2AEC */ mtc1   $zero, $f8
/* 2AF0 */ mfc1   $a3, $f0
/* 2AF4 */ swc1   $f4, 0xD0($sp)
/* 2AF8 */ lwc1   $f10, 0x10($v0)
/* 2AFC */ lw     $a1, 0x10C($sp)
/* 2B00 */ addiu  $a2, $sp, 0xC4
/* 2B04 */ swc1   $f10, 0xD4($sp)
/* 2B08 */ lwc1   $f6, 0x14($v0)
/* 2B0C */ sh     $zero, 0xC8($sp)
/* 2B10 */ sh     $zero, 0xC6($sp)
/* 2B14 */ swc1   $f0, 0xCC($sp)
/* 2B18 */ swc1   $f6, 0xD8($sp)
/* 2B1C */ lh     $t5, 0xF6($t0)
/* 2B20 */ swc1   $f14, 0xAC($sp)
/* 2B24 */ swc1   $f12, 0xB0($sp)
/* 2B28 */ swc1   $f2, 0xB4($sp)
/* 2B2C */ sw     $zero, 0x14($sp)
/* 2B30 */ swc1   $f8, 0x10($sp)
/* 2B34 */ jalr   $t9
/* 2B38 */ sh     $t5, 0xC4($sp)
/* 2B3C */ lw     $gp, 0x44($sp)
/* 2B40 */ lwc1   $f2, 0xB4($sp)
/* 2B44 */ lwc1   $f12, 0xB0($sp)
/* 2B48 */ lw     $at, GOT_ro($gp)
/* 2B4C */ lwc1   $f14, 0xAC($sp)
/* 2B50 */ or     $a1, $zero, $zero
/* 2B54 */ addiu  $a2, $zero, 0xFF
/* 2B58 */ lwc1   $f0, %lo(ro_34)($at)
/* 2B5C */ or     $s1, $zero, $zero
.L2B60:
/* 2B60 */ lbu    $t2, 0x84($sp)
/* 2B64 */ addiu  $s1, $s1, 0x1
/* 2B68 */ slti   $at, $s1, 0x2
/* 2B6C */ sb     $t2, 0xC($s0)
/* 2B70 */ lbu    $t9, 0x83($sp)
/* 2B74 */ sb     $t9, 0xD($s0)
/* 2B78 */ lbu    $t7, 0x82($sp)
/* 2B7C */ sb     $t7, 0xE($s0)
/* 2B80 */ lw     $t4, 0x0($s3)
/* 2B84 */ lb     $t3, 0x147($t4)
/* 2B88 */ bnel   $s6, $t3, .L2B9C
/* 2B8C */ sb     $zero, 0xF($s0)
/* 2B90 */ b      .L2B9C
/* 2B94 */ sb     $a2, 0xF($s0)
/* 2B98 */ sb     $zero, 0xF($s0)
.L2B9C:
/* 2B9C */ bnez   $at, .L2B60
/* 2BA0 */ addiu  $s0, $s0, 0x10
/* 2BA4 */ or     $s1, $zero, $zero
.L2BA8:
/* 2BA8 */ lwc1   $f4, 0x90($sp)
/* 2BAC */ lbu    $s4, 0x8A($sp)
/* 2BB0 */ addiu  $s1, $s1, 0x1
/* 2BB4 */ c.lt.s $f0, $f4
/* 2BB8 */ slti   $at, $s1, 0x2
/* 2BBC */ lbu    $a3, 0x88($sp)
/* 2BC0 */ lbu    $s5, 0x89($sp)
/* 2BC4 */ bc1f   .L2C00
/* 2BC8 */ sll    $v0, $s4, 16
/* 2BCC */ trunc.w.s $f10, $f2
/* 2BD0 */ trunc.w.s $f6, $f12
/* 2BD4 */ mfc1   $v0, $f10
/* 2BD8 */ trunc.w.s $f8, $f14
/* 2BDC */ mfc1   $v1, $f6
/* 2BE0 */ sll    $t8, $v0, 16
/* 2BE4 */ sra    $v0, $t8, 16
/* 2BE8 */ mfc1   $a0, $f8
/* 2BEC */ sll    $t9, $v1, 16
/* 2BF0 */ sra    $v1, $t9, 16
/* 2BF4 */ sll    $t3, $a0, 16
/* 2BF8 */ b      .L2C20
/* 2BFC */ sra    $a0, $t3, 16
.L2C00:
/* 2C00 */ sll    $v1, $s5, 16
/* 2C04 */ sll    $a0, $a3, 16
/* 2C08 */ sra    $t8, $v0, 16
/* 2C0C */ sra    $t5, $v1, 16
/* 2C10 */ sra    $t2, $a0, 16
/* 2C14 */ or     $v0, $t8, $zero
/* 2C18 */ or     $v1, $t5, $zero
/* 2C1C */ or     $a0, $t2, $zero
.L2C20:
/* 2C20 */ sb     $v0, 0xC($s0)
/* 2C24 */ sb     $v1, 0xD($s0)
/* 2C28 */ sb     $a0, 0xE($s0)
/* 2C2C */ bnez   $at, .L2BA8
/* 2C30 */ addiu  $s0, $s0, 0x10
/* 2C34 */ addiu  $a1, $a1, 0x1
/* 2C38 */ slti   $at, $a1, 0x20
/* 2C3C */ bnel   $at, $zero, .L2B60
/* 2C40 */ or     $s1, $zero, $zero
/* 2C44 */ lw     $t0, 0x0($s3)
/* 2C48 */ lw     $at, GOT_data($gp)
/* 2C4C */ mtc1   $zero, $f16
/* 2C50 */ lw     $t9, 0x94($t0)
/* 2C54 */ lwc1   $f4, %lo(data_1D0)($at)
/* 2C58 */ lw     $at, GOT_data($gp)
/* 2C5C */ sll    $t7, $t9, 2
/* 2C60 */ addu   $t4, $t0, $t7
/* 2C64 */ lw     $s0, 0x78($t4)
/* 2C68 */ lw     $t9, GOT_text($gp)
/* 2C6C */ lwc1   $f10, %lo(data_1D8)($at)
/* 2C70 */ lui    $at, 0x447A
/* 2C74 */ mtc1   $at, $f6
/* 2C78 */ addiu  $t9, $t9, %lo(minicAngle)
/* 2C7C */ or     $s5, $zero, $zero
/* 2C80 */ or     $s6, $zero, $zero
/* 2C84 */ swc1   $f14, 0xAC($sp)
/* 2C88 */ swc1   $f12, 0xB0($sp)
/* 2C8C */ swc1   $f2, 0xB4($sp)
/* 2C90 */ addiu  $a0, $sp, 0x94
/* 2C94 */ addiu  $a1, $sp, 0xA0
/* 2C98 */ addiu  $a2, $sp, 0x90
/* 2C9C */ swc1   $f16, 0xA4($sp)
/* 2CA0 */ swc1   $f16, 0x98($sp)
/* 2CA4 */ swc1   $f16, 0x94($sp)
/* 2CA8 */ swc1   $f4, 0xA0($sp)
/* 2CAC */ addiu  $s0, $s0, 0x90
/* 2CB0 */ swc1   $f10, 0xA8($sp)
/* 2CB4 */ jalr   $t9
/* 2CB8 */ swc1   $f6, 0x9C($sp)
/* 2CBC */ lw     $t3, 0x0($s3)
/* 2CC0 */ lh     $v1, 0x8E($sp)
/* 2CC4 */ lw     $gp, 0x44($sp)
/* 2CC8 */ lwc1   $f8, 0xCC($t3)
/* 2CCC */ or     $a0, $s7, $zero
/* 2CD0 */ addiu  $a1, $zero, 0xFF
/* 2CD4 */ trunc.w.s $f4, $f8
/* 2CD8 */ addiu  $a2, $zero, 0xFF
/* 2CDC */ addiu  $a3, $zero, 0xFF
/* 2CE0 */ mfc1   $t8, $f4
/* 2CE4 */ nop
/* 2CE8 */ multu  $t8, $v1
/* 2CEC */ mflo   $v1
/* 2CF0 */ sra    $t5, $v1, 8
/* 2CF4 */ sll    $t2, $t5, 16
/* 2CF8 */ sra    $t9, $t2, 16
/* 2CFC */ sw     $t9, 0x10($sp)
/* 2D00 */ sh     $t9, 0x8E($sp)
/* 2D04 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 2D08 */ jalr   $t9
/* 2D0C */ nop
/* 2D10 */ lw     $gp, 0x44($sp)
/* 2D14 */ addiu  $t1, $zero, 0x1
/* 2D18 */ lwc1   $f2, 0xB4($sp)
/* 2D1C */ lwc1   $f12, 0xB0($sp)
/* 2D20 */ lwc1   $f14, 0xAC($sp)
/* 2D24 */ or     $s1, $zero, $zero
/* 2D28 */ lw     $t0, 0x0($s3)
/* 2D2C */ or     $s4, $zero, $zero
.L2D30:
/* 2D30 */ lw     $t7, 0xBC($sp)
/* 2D34 */ lh     $t4, 0xF6($t0)
/* 2D38 */ ori    $at, $zero, 0x8000
/* 2D3C */ ori    $t6, $zero, 0xFFFF
/* 2D40 */ subu   $t3, $t7, $t4
/* 2D44 */ subu   $v0, $t3, $s4
/* 2D48 */ addiu  $v0, $v0, -0x400
/* 2D4C */ slt    $at, $v0, $at
/* 2D50 */ bnel   $at, $zero, .L2D64
/* 2D54 */ slti   $at, $v0, -0x7FFF
/* 2D58 */ b      .L2D74
/* 2D5C */ subu   $v0, $t6, $v0
/* 2D60 */ slti   $at, $v0, -0x7FFF
.L2D64:
/* 2D64 */ beqz   $at, .L2D74
/* 2D68 */ lui    $t8, 0xFFFF
/* 2D6C */ ori    $t8, $t8, 0x1
/* 2D70 */ subu   $v0, $t8, $v0
.L2D74:
/* 2D74 */ slti   $at, $v0, -0x2EDF
/* 2D78 */ bnez   $at, .L2E4C
/* 2D7C */ slti   $at, $v0, 0x2EE0
/* 2D80 */ beqz   $at, .L2E4C
/* 2D84 */ addu   $t5, $t0, $s1
/* 2D88 */ lbu    $t2, 0x100($t5)
/* 2D8C */ or     $a0, $s7, $zero
/* 2D90 */ or     $a2, $zero, $zero
/* 2D94 */ sll    $t9, $t2, 2
/* 2D98 */ addu   $t7, $t0, $t9
/* 2D9C */ lw     $a1, 0x10($t7)
/* 2DA0 */ addiu  $a3, $zero, 0x10
/* 2DA4 */ beql   $a1, $zero, .L2DE0
/* 2DA8 */ lw     $v0, 0x0($s7)
/* 2DAC */ lw     $t9, GOT_texSetup($gp)
/* 2DB0 */ sw     $zero, 0x10($sp)
/* 2DB4 */ sw     $zero, 0x14($sp)
/* 2DB8 */ sw     $zero, 0x18($sp)
/* 2DBC */ swc1   $f2, 0xB4($sp)
/* 2DC0 */ swc1   $f12, 0xB0($sp)
/* 2DC4 */ jalr   $t9
/* 2DC8 */ swc1   $f14, 0xAC($sp)
/* 2DCC */ lw     $gp, 0x44($sp)
/* 2DD0 */ lwc1   $f2, 0xB4($sp)
/* 2DD4 */ lwc1   $f12, 0xB0($sp)
/* 2DD8 */ lwc1   $f14, 0xAC($sp)
/* 2DDC */ lw     $v0, 0x0($s7)
.L2DE0:
/* 2DE0 */ sll    $t6, $s5, 4
/* 2DE4 */ addu   $t8, $t6, $s0
/* 2DE8 */ addiu  $t4, $v0, 0x8
/* 2DEC */ sw     $t4, 0x0($s7)
/* 2DF0 */ lui    $t3, 0x100
/* 2DF4 */ lui    $at, 0x8000
/* 2DF8 */ addu   $t5, $t8, $at
/* 2DFC */ ori    $t3, $t3, 0x4008
/* 2E00 */ sw     $t3, 0x0($v0)
/* 2E04 */ sw     $t5, 0x4($v0)
/* 2E08 */ lw     $t2, 0xEC($sp)
/* 2E0C */ sll    $t9, $s6, 4
/* 2E10 */ or     $a0, $s7, $zero
/* 2E14 */ addu   $a1, $t2, $t9
/* 2E18 */ lw     $t9, GOT_dlTriangles($gp)
/* 2E1C */ addiu  $a1, $a1, 0x80
/* 2E20 */ addiu  $a2, $zero, 0x2
/* 2E24 */ swc1   $f2, 0xB4($sp)
/* 2E28 */ swc1   $f12, 0xB0($sp)
/* 2E2C */ jalr   $t9
/* 2E30 */ swc1   $f14, 0xAC($sp)
/* 2E34 */ lw     $gp, 0x44($sp)
/* 2E38 */ addiu  $t1, $zero, 0x1
/* 2E3C */ lwc1   $f2, 0xB4($sp)
/* 2E40 */ lwc1   $f12, 0xB0($sp)
/* 2E44 */ lwc1   $f14, 0xAC($sp)
/* 2E48 */ lw     $t0, 0x0($s3)
.L2E4C:
/* 2E4C */ addiu  $s1, $s1, 0x1
/* 2E50 */ addiu  $at, $zero, 0x20
/* 2E54 */ addiu  $s4, $s4, 0x800
/* 2E58 */ addiu  $s6, $s6, 0x2
/* 2E5C */ bne    $s1, $at, .L2D30
/* 2E60 */ addiu  $s5, $s5, 0x4
/* 2E64 */ lw     $v0, GOT_data($gp)
/* 2E68 */ lbu    $v0, %lo(data_2C)($v0)
.L2E6C:
/* 2E6C */ beqz   $v0, .L31DC
/* 2E70 */ nop
/* 2E74 */ lb     $t7, 0x148($t0)
/* 2E78 */ or     $a0, $s7, $zero
/* 2E7C */ addiu  $a2, $sp, 0xC4
/* 2E80 */ beqz   $t7, .L31DC
/* 2E84 */ lui    $a3, 0x3F80
/* 2E88 */ lw     $t3, GOT_D_8008C950($gp)
/* 2E8C */ lh     $t4, 0xF8($t0)
/* 2E90 */ lw     $v0, 0xE0($sp)
/* 2E94 */ lbu    $t3, 0x0($t3)
/* 2E98 */ lui    $at, 0x43AF
/* 2E9C */ addu   $t6, $t4, $t3
/* 2EA0 */ sh     $t6, 0xF8($t0)
/* 2EA4 */ lbu    $t8, 0x8F($sp)
/* 2EA8 */ lwc1   $f10, 0xC($v0)
/* 2EAC */ lw     $t0, 0x0($s3)
/* 2EB0 */ sw     $t8, 0x54($sp)
/* 2EB4 */ swc1   $f10, 0xD0($sp)
/* 2EB8 */ lb     $t5, 0x148($t0)
/* 2EBC */ bnel   $fp, $t5, .L2EE0
/* 2EC0 */ lwc1   $f10, 0x10($v0)
/* 2EC4 */ lwc1   $f6, 0x10($v0)
/* 2EC8 */ mtc1   $at, $f8
/* 2ECC */ nop
/* 2ED0 */ sub.s  $f4, $f6, $f8
/* 2ED4 */ b      .L2EE4
/* 2ED8 */ swc1   $f4, 0xD4($sp)
/* 2EDC */ lwc1   $f10, 0x10($v0)
.L2EE0:
/* 2EE0 */ swc1   $f10, 0xD4($sp)
.L2EE4:
/* 2EE4 */ lwc1   $f6, 0x14($v0)
/* 2EE8 */ lui    $at, 0x3F80
/* 2EEC */ mtc1   $at, $f8
/* 2EF0 */ sh     $zero, 0xC8($sp)
/* 2EF4 */ sh     $zero, 0xC6($sp)
/* 2EF8 */ swc1   $f6, 0xD8($sp)
/* 2EFC */ swc1   $f8, 0xCC($sp)
/* 2F00 */ lh     $t9, 0xF6($t0)
/* 2F04 */ lh     $t2, 0xF8($t0)
/* 2F08 */ mtc1   $zero, $f4
/* 2F0C */ swc1   $f14, 0xAC($sp)
/* 2F10 */ addu   $t7, $t2, $t9
/* 2F14 */ lw     $t9, GOT_camPushTransform($gp)
/* 2F18 */ sh     $t7, 0xC4($sp)
/* 2F1C */ swc1   $f12, 0xB0($sp)
/* 2F20 */ swc1   $f2, 0xB4($sp)
/* 2F24 */ sw     $zero, 0x14($sp)
/* 2F28 */ lw     $a1, 0x10C($sp)
/* 2F2C */ jalr   $t9
/* 2F30 */ swc1   $f4, 0x10($sp)
/* 2F34 */ lw     $gp, 0x44($sp)
/* 2F38 */ mtc1   $zero, $f6
/* 2F3C */ lw     $t0, 0x0($s3)
/* 2F40 */ lw     $at, GOT_ro($gp)
/* 2F44 */ swc1   $f6, 0x98($sp)
/* 2F48 */ lwc1   $f2, 0xB4($sp)
/* 2F4C */ lwc1   $f0, %lo(ro_4C)($at)
/* 2F50 */ lw     $at, GOT_data($gp)
/* 2F54 */ lwc1   $f12, 0xB0($sp)
/* 2F58 */ lwc1   $f14, 0xAC($sp)
/* 2F5C */ lwc1   $f10, %lo(data_1D0)($at)
/* 2F60 */ lw     $at, GOT_data($gp)
/* 2F64 */ or     $a1, $zero, $zero
/* 2F68 */ swc1   $f10, 0x94($sp)
/* 2F6C */ lwc1   $f8, %lo(data_1D8)($at)
/* 2F70 */ addiu  $a2, $zero, 0xB4
/* 2F74 */ swc1   $f8, 0x9C($sp)
/* 2F78 */ lw     $t4, 0x94($t0)
/* 2F7C */ sll    $t3, $t4, 2
/* 2F80 */ addu   $t6, $t0, $t3
/* 2F84 */ lw     $s0, 0x78($t6)
/* 2F88 */ addiu  $s0, $s0, 0x890
/* 2F8C */ or     $s1, $zero, $zero
.L2F90:
/* 2F90 */ lwc1   $f4, 0x90($sp)
/* 2F94 */ lbu    $s4, 0x8A($sp)
/* 2F98 */ addiu  $s1, $s1, 0x1
/* 2F9C */ c.lt.s $f0, $f4
/* 2FA0 */ slti   $at, $s1, 0x2
/* 2FA4 */ lbu    $a3, 0x88($sp)
/* 2FA8 */ lbu    $s5, 0x89($sp)
/* 2FAC */ bc1f   .L2FE8
/* 2FB0 */ sll    $v0, $s4, 16
/* 2FB4 */ trunc.w.s $f10, $f2
/* 2FB8 */ trunc.w.s $f6, $f12
/* 2FBC */ mfc1   $v0, $f10
/* 2FC0 */ trunc.w.s $f8, $f14
/* 2FC4 */ mfc1   $v1, $f6
/* 2FC8 */ sll    $t5, $v0, 16
/* 2FCC */ sra    $v0, $t5, 16
/* 2FD0 */ mfc1   $a0, $f8
/* 2FD4 */ sll    $t7, $v1, 16
/* 2FD8 */ sra    $v1, $t7, 16
/* 2FDC */ sll    $t6, $a0, 16
/* 2FE0 */ b      .L3008
/* 2FE4 */ sra    $a0, $t6, 16
.L2FE8:
/* 2FE8 */ sll    $v1, $s5, 16
/* 2FEC */ sll    $a0, $a3, 16
/* 2FF0 */ sra    $t5, $v0, 16
/* 2FF4 */ sra    $t2, $v1, 16
/* 2FF8 */ sra    $t9, $a0, 16
/* 2FFC */ or     $v0, $t5, $zero
/* 3000 */ or     $v1, $t2, $zero
/* 3004 */ or     $a0, $t9, $zero
.L3008:
/* 3008 */ sb     $v0, 0xC($s0)
/* 300C */ sb     $v1, 0xD($s0)
/* 3010 */ sb     $a0, 0xE($s0)
/* 3014 */ bnez   $at, .L2F90
/* 3018 */ addiu  $s0, $s0, 0x10
/* 301C */ or     $s1, $zero, $zero
.L3020:
/* 3020 */ lbu    $t7, 0x8A($sp)
/* 3024 */ addiu  $s1, $s1, 0x1
/* 3028 */ slti   $at, $s1, 0x2
/* 302C */ sb     $t7, 0xC($s0)
/* 3030 */ lbu    $t4, 0x89($sp)
/* 3034 */ addiu  $s0, $s0, 0x10
/* 3038 */ sb     $t4, -0x3($s0)
/* 303C */ lbu    $t3, 0x88($sp)
/* 3040 */ bnez   $at, .L3020
/* 3044 */ sb     $t3, -0x2($s0)
/* 3048 */ addiu  $a1, $a1, 0x1
/* 304C */ slti   $at, $a1, 0x20
/* 3050 */ bnel   $at, $zero, .L2F90
/* 3054 */ or     $s1, $zero, $zero
/* 3058 */ lw     $t0, 0x0($s3)
/* 305C */ or     $s5, $zero, $zero
/* 3060 */ or     $s6, $zero, $zero
/* 3064 */ lw     $t6, 0x94($t0)
/* 3068 */ lb     $t2, 0x148($t0)
/* 306C */ addiu  $t9, $zero, 0xFF
/* 3070 */ sll    $t8, $t6, 2
/* 3074 */ addu   $t5, $t0, $t8
/* 3078 */ lw     $s0, 0x78($t5)
/* 307C */ bne    $fp, $t2, .L30A0
/* 3080 */ addiu  $s0, $s0, 0x890
/* 3084 */ sw     $t9, 0x10($sp)
/* 3088 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 308C */ or     $a0, $s7, $zero
/* 3090 */ addiu  $a1, $zero, 0xFF
/* 3094 */ jalr   $t9
/* 3098 */ addiu  $a3, $zero, 0x7F
/* 309C */ lw     $gp, 0x44($sp)
.L30A0:
/* 30A0 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 30A4 */ lw     $t7, 0x54($sp)
/* 30A8 */ or     $a0, $s7, $zero
/* 30AC */ addiu  $a1, $zero, 0xFF
/* 30B0 */ addiu  $a2, $zero, 0xFF
/* 30B4 */ addiu  $a3, $zero, 0xFF
/* 30B8 */ jalr   $t9
/* 30BC */ sw     $t7, 0x10($sp)
/* 30C0 */ lw     $gp, 0x44($sp)
/* 30C4 */ addiu  $t1, $zero, 0x1
/* 30C8 */ or     $s1, $zero, $zero
/* 30CC */ lw     $t0, 0x0($s3)
/* 30D0 */ or     $s4, $zero, $zero
.L30D4:
/* 30D4 */ lw     $t4, 0xBC($sp)
/* 30D8 */ lh     $t3, 0xF8($t0)
/* 30DC */ lh     $t5, 0xF6($t0)
/* 30E0 */ ori    $at, $zero, 0x8000
/* 30E4 */ subu   $t6, $t4, $t3
/* 30E8 */ subu   $t8, $t6, $s4
/* 30EC */ subu   $v0, $t8, $t5
/* 30F0 */ addiu  $v0, $v0, -0x400
/* 30F4 */ slt    $at, $v0, $at
/* 30F8 */ bnez   $at, .L3108
/* 30FC */ ori    $t2, $zero, 0xFFFF
/* 3100 */ b      .L311C
/* 3104 */ subu   $v0, $t2, $v0
.L3108:
/* 3108 */ slti   $at, $v0, -0x7FFF
/* 310C */ beqz   $at, .L311C
/* 3110 */ lui    $t9, 0xFFFF
/* 3114 */ ori    $t9, $t9, 0x1
/* 3118 */ subu   $v0, $t9, $v0
.L311C:
/* 311C */ slti   $at, $v0, -0x2EDF
/* 3120 */ bnez   $at, .L31C4
/* 3124 */ slti   $at, $v0, 0x2EE0
/* 3128 */ beqz   $at, .L31C4
/* 312C */ addu   $t7, $t0, $s1
/* 3130 */ lbu    $t4, 0x120($t7)
/* 3134 */ or     $a0, $s7, $zero
/* 3138 */ or     $a2, $zero, $zero
/* 313C */ sll    $t3, $t4, 2
/* 3140 */ addu   $t6, $t0, $t3
/* 3144 */ lw     $a1, 0x50($t6)
/* 3148 */ addiu  $a3, $zero, 0x4
/* 314C */ beql   $a1, $zero, .L3170
/* 3150 */ lw     $v0, 0x0($s7)
/* 3154 */ lw     $t9, GOT_texSetup($gp)
/* 3158 */ sw     $zero, 0x10($sp)
/* 315C */ sw     $zero, 0x14($sp)
/* 3160 */ jalr   $t9
/* 3164 */ sw     $zero, 0x18($sp)
/* 3168 */ lw     $gp, 0x44($sp)
/* 316C */ lw     $v0, 0x0($s7)
.L3170:
/* 3170 */ sll    $t2, $s5, 4
/* 3174 */ addu   $t9, $t2, $s0
/* 3178 */ addiu  $t8, $v0, 0x8
/* 317C */ sw     $t8, 0x0($s7)
/* 3180 */ lui    $t5, 0x100
/* 3184 */ lui    $at, 0x8000
/* 3188 */ addu   $t7, $t9, $at
/* 318C */ ori    $t5, $t5, 0x4008
/* 3190 */ sw     $t5, 0x0($v0)
/* 3194 */ sw     $t7, 0x4($v0)
/* 3198 */ lw     $t4, 0xEC($sp)
/* 319C */ lw     $t9, GOT_dlTriangles($gp)
/* 31A0 */ sll    $t3, $s6, 4
/* 31A4 */ addu   $a1, $t4, $t3
/* 31A8 */ addiu  $a1, $a1, 0x80
/* 31AC */ or     $a0, $s7, $zero
/* 31B0 */ jalr   $t9
/* 31B4 */ addiu  $a2, $zero, 0x2
/* 31B8 */ lw     $gp, 0x44($sp)
/* 31BC */ addiu  $t1, $zero, 0x1
/* 31C0 */ lw     $t0, 0x0($s3)
.L31C4:
/* 31C4 */ addiu  $s1, $s1, 0x1
/* 31C8 */ addiu  $at, $zero, 0x20
/* 31CC */ addiu  $s4, $s4, 0x800
/* 31D0 */ addiu  $s6, $s6, 0x2
/* 31D4 */ bne    $s1, $at, .L30D4
/* 31D8 */ addiu  $s5, $s5, 0x4
.L31DC:
/* 31DC */ lw     $t6, GOT_data($gp)
/* 31E0 */ lw     $t8, 0xE0($sp)
/* 31E4 */ lui    $at, 0x3F80
/* 31E8 */ lw     $t6, %lo(data_1B8)($t6)
/* 31EC */ or     $a0, $s7, $zero
/* 31F0 */ addiu  $a2, $sp, 0xC4
/* 31F4 */ beqz   $t6, .L334C
/* 31F8 */ lui    $a3, 0x3F80
/* 31FC */ lwc1   $f4, 0xC($t8)
/* 3200 */ mtc1   $at, $f8
/* 3204 */ lw     $t9, GOT_camPushTransform($gp)
/* 3208 */ swc1   $f4, 0xD0($sp)
/* 320C */ lwc1   $f10, 0x10($t8)
/* 3210 */ mtc1   $zero, $f4
/* 3214 */ lw     $a1, 0x10C($sp)
/* 3218 */ swc1   $f10, 0xD4($sp)
/* 321C */ lwc1   $f6, 0x14($t8)
/* 3220 */ sh     $zero, 0xC8($sp)
/* 3224 */ sh     $zero, 0xC6($sp)
/* 3228 */ swc1   $f8, 0xCC($sp)
/* 322C */ swc1   $f6, 0xD8($sp)
/* 3230 */ lh     $t5, 0xFE($t0)
/* 3234 */ sw     $zero, 0x14($sp)
/* 3238 */ or     $s1, $zero, $zero
/* 323C */ swc1   $f4, 0x10($sp)
/* 3240 */ jalr   $t9
/* 3244 */ sh     $t5, 0xC4($sp)
/* 3248 */ lw     $gp, 0x44($sp)
/* 324C */ lw     $t2, 0x0($s3)
/* 3250 */ addiu  $t1, $zero, 0x1
/* 3254 */ lw     $t9, GOT_texSetup($gp)
/* 3258 */ lw     $a1, 0x8C($t2)
/* 325C */ lui    $a3, 0x8000
/* 3260 */ ori    $a3, $a3, 0x10
/* 3264 */ sw     $t1, 0x18($sp)
/* 3268 */ sw     $zero, 0x14($sp)
/* 326C */ sw     $zero, 0x10($sp)
/* 3270 */ or     $a0, $s7, $zero
/* 3274 */ jalr   $t9
/* 3278 */ or     $a2, $zero, $zero
/* 327C */ lw     $t9, 0x0($s3)
/* 3280 */ lw     $gp, 0x44($sp)
/* 3284 */ or     $a0, $s7, $zero
/* 3288 */ lwc1   $f10, 0xC8($t9)
/* 328C */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 3290 */ lbu    $a1, 0x8A($sp)
/* 3294 */ trunc.w.s $f6, $f10
/* 3298 */ lbu    $a2, 0x89($sp)
/* 329C */ lbu    $a3, 0x88($sp)
/* 32A0 */ mfc1   $t4, $f6
/* 32A4 */ jalr   $t9
/* 32A8 */ sw     $t4, 0x10($sp)
/* 32AC */ lw     $t0, 0x0($s3)
/* 32B0 */ lw     $gp, 0x44($sp)
/* 32B4 */ addiu  $t1, $zero, 0x1
/* 32B8 */ lh     $v0, 0xF4($t0)
/* 32BC */ or     $a3, $zero, $zero
/* 32C0 */ blezl  $v0, .L3350
/* 32C4 */ lw     $t3, 0xB4($t0)
.L32C8:
/* 32C8 */ lw     $t3, 0x88($t0)
/* 32CC */ lui    $t2, 0x100
/* 32D0 */ ori    $t2, $t2, 0x4008
/* 32D4 */ addu   $t6, $t3, $a3
/* 32D8 */ lh     $t8, 0x20($t6)
/* 32DC */ or     $a0, $s7, $zero
/* 32E0 */ bnel   $t8, $zero, .L3330
/* 32E4 */ lw     $t7, 0xE4($sp)
/* 32E8 */ lw     $v0, 0x0($s7)
/* 32EC */ lui    $at, 0x8000
/* 32F0 */ addu   $t9, $s2, $at
/* 32F4 */ addiu  $t5, $v0, 0x8
/* 32F8 */ sw     $t5, 0x0($s7)
/* 32FC */ sw     $t9, 0x4($v0)
/* 3300 */ sw     $t2, 0x0($v0)
/* 3304 */ lw     $t9, GOT_dlTriangles($gp)
/* 3308 */ lw     $a1, 0xE4($sp)
/* 330C */ addiu  $a2, $zero, 0x2
/* 3310 */ jalr   $t9
/* 3314 */ sw     $a3, 0x50($sp)
/* 3318 */ lw     $t0, 0x0($s3)
/* 331C */ lw     $gp, 0x44($sp)
/* 3320 */ lw     $a3, 0x50($sp)
/* 3324 */ addiu  $t1, $zero, 0x1
/* 3328 */ lh     $v0, 0xF4($t0)
/* 332C */ lw     $t7, 0xE4($sp)
.L3330:
/* 3330 */ addiu  $s1, $s1, 0x1
/* 3334 */ slt    $at, $s1, $v0
/* 3338 */ addiu  $t4, $t7, 0x20
/* 333C */ addiu  $a3, $a3, 0x28
/* 3340 */ addiu  $s2, $s2, 0x40
/* 3344 */ bnez   $at, .L32C8
/* 3348 */ sw     $t4, 0xE4($sp)
.L334C:
/* 334C */ lw     $t3, 0xB4($t0)
.L3350:
/* 3350 */ subu   $t6, $t1, $t3
/* 3354 */ sw     $t6, 0xB4($t0)
/* 3358 */ lw     $t0, 0x0($s3)
/* 335C */ lw     $t8, 0xB0($t0)
/* 3360 */ subu   $t5, $t1, $t8
/* 3364 */ sw     $t5, 0xB0($t0)
/* 3368 */ lw     $t0, 0x0($s3)
/* 336C */ lw     $t2, 0x98($t0)
/* 3370 */ subu   $t9, $t1, $t2
/* 3374 */ sw     $t9, 0x98($t0)
/* 3378 */ lw     $t0, 0x0($s3)
/* 337C */ lw     $t7, 0x94($t0)
/* 3380 */ subu   $t4, $t1, $t7
/* 3384 */ sw     $t4, 0x94($t0)
/* 3388 */ lw     $t0, 0x0($s3)
/* 338C */ lw     $t3, 0x9C($t0)
/* 3390 */ subu   $t6, $t1, $t3
/* 3394 */ sw     $t6, 0x9C($t0)
.L3398:
/* 3398 */ lw     $ra, 0x4C($sp)
.L339C:
/* 339C */ lw     $s0, 0x24($sp)
/* 33A0 */ lw     $s1, 0x28($sp)
/* 33A4 */ lw     $s2, 0x2C($sp)
/* 33A8 */ lw     $s3, 0x30($sp)
/* 33AC */ lw     $s4, 0x34($sp)
/* 33B0 */ lw     $s5, 0x38($sp)
/* 33B4 */ lw     $s6, 0x3C($sp)
/* 33B8 */ lw     $s7, 0x40($sp)
/* 33BC */ lw     $fp, 0x48($sp)
/* 33C0 */ jr     $ra
/* 33C4 */ addiu  $sp, $sp, 0x108

# Frees textures and data.
# export 4
glabel minicFree
/* 33C8 */ lui    $gp, 0x0
/* 33CC */ ori    $gp, $gp, 0x0
/* 33D0 */ nop
/* 33D4 */ addiu  $sp, $sp, -0x28
/* 33D8 */ sw     $s1, 0x1C($sp)
/* 33DC */ lw     $s1, GOT_data($gp)
/* 33E0 */ sw     $ra, 0x24($sp)
/* 33E4 */ sw     $gp, 0x20($sp)
/* 33E8 */ sw     $s0, 0x18($sp)
/* 33EC */ addiu  $s1, $s1, %lo(data_0)
/* 33F0 */ lw     $a1, 0x0($s1)
/* 33F4 */ beql   $a1, $zero, .L3648
/* 33F8 */ lw     $ra, 0x24($sp)
/* 33FC */ lw     $a0, 0x8C($a1)
/* 3400 */ beql   $a0, $zero, .L3428
/* 3404 */ or     $s0, $zero, $zero
/* 3408 */ lw     $t9, GOT_texFreeTexture($gp)
/* 340C */ jalr   $t9
/* 3410 */ nop
/* 3414 */ lw     $t6, 0x0($s1)
/* 3418 */ lw     $gp, 0x20($sp)
/* 341C */ sw     $zero, 0x8C($t6)
/* 3420 */ lw     $a1, 0x0($s1)
/* 3424 */ or     $s0, $zero, $zero
.L3428:
/* 3428 */ addu   $t7, $a1, $s0
.L342C:
/* 342C */ lw     $a0, 0x10($t7)
/* 3430 */ beql   $a0, $zero, .L345C
/* 3434 */ addiu  $s0, $s0, 0x4
/* 3438 */ lw     $t9, GOT_texFreeTexture($gp)
/* 343C */ jalr   $t9
/* 3440 */ nop
/* 3444 */ lw     $t8, 0x0($s1)
/* 3448 */ lw     $gp, 0x20($sp)
/* 344C */ addu   $t9, $t8, $s0
/* 3450 */ sw     $zero, 0x10($t9)
/* 3454 */ lw     $a1, 0x0($s1)
/* 3458 */ addiu  $s0, $s0, 0x4
.L345C:
/* 345C */ slti   $at, $s0, 0x40
/* 3460 */ bnel   $at, $zero, .L342C
/* 3464 */ addu   $t7, $a1, $s0
/* 3468 */ or     $s0, $zero, $zero
/* 346C */ addu   $t0, $a1, $s0
.L3470:
/* 3470 */ lw     $a0, 0x50($t0)
/* 3474 */ beql   $a0, $zero, .L34A0
/* 3478 */ addiu  $s0, $s0, 0x4
/* 347C */ lw     $t9, GOT_texFreeTexture($gp)
/* 3480 */ jalr   $t9
/* 3484 */ nop
/* 3488 */ lw     $t1, 0x0($s1)
/* 348C */ lw     $gp, 0x20($sp)
/* 3490 */ addu   $t2, $t1, $s0
/* 3494 */ sw     $zero, 0x50($t2)
/* 3498 */ lw     $a1, 0x0($s1)
/* 349C */ addiu  $s0, $s0, 0x4
.L34A0:
/* 34A0 */ addiu  $at, $zero, 0x20
/* 34A4 */ bnel   $s0, $at, .L3470
/* 34A8 */ addu   $t0, $a1, $s0
/* 34AC */ lw     $a0, 0x8($a1)
/* 34B0 */ beql   $a0, $zero, .L34D8
/* 34B4 */ lw     $a0, 0xC($a1)
/* 34B8 */ lw     $t9, GOT_mmFree($gp)
/* 34BC */ jalr   $t9
/* 34C0 */ nop
/* 34C4 */ lw     $t3, 0x0($s1)
/* 34C8 */ lw     $gp, 0x20($sp)
/* 34CC */ sw     $zero, 0x8($t3)
/* 34D0 */ lw     $a1, 0x0($s1)
/* 34D4 */ lw     $a0, 0xC($a1)
.L34D8:
/* 34D8 */ beql   $a0, $zero, .L3500
/* 34DC */ lw     $a0, 0x80($a1)
/* 34E0 */ lw     $t9, GOT_mmFree($gp)
/* 34E4 */ jalr   $t9
/* 34E8 */ nop
/* 34EC */ lw     $t4, 0x0($s1)
/* 34F0 */ lw     $gp, 0x20($sp)
/* 34F4 */ sw     $zero, 0xC($t4)
/* 34F8 */ lw     $a1, 0x0($s1)
/* 34FC */ lw     $a0, 0x80($a1)
.L3500:
/* 3500 */ beql   $a0, $zero, .L3528
/* 3504 */ lw     $a0, 0x84($a1)
/* 3508 */ lw     $t9, GOT_mmFree($gp)
/* 350C */ jalr   $t9
/* 3510 */ nop
/* 3514 */ lw     $t5, 0x0($s1)
/* 3518 */ lw     $gp, 0x20($sp)
/* 351C */ sw     $zero, 0x80($t5)
/* 3520 */ lw     $a1, 0x0($s1)
/* 3524 */ lw     $a0, 0x84($a1)
.L3528:
/* 3528 */ beql   $a0, $zero, .L3550
/* 352C */ lw     $a0, 0x88($a1)
/* 3530 */ lw     $t9, GOT_mmFree($gp)
/* 3534 */ jalr   $t9
/* 3538 */ nop
/* 353C */ lw     $t6, 0x0($s1)
/* 3540 */ lw     $gp, 0x20($sp)
/* 3544 */ sw     $zero, 0x84($t6)
/* 3548 */ lw     $a1, 0x0($s1)
/* 354C */ lw     $a0, 0x88($a1)
.L3550:
/* 3550 */ beql   $a0, $zero, .L3578
/* 3554 */ lw     $a0, 0x8C($a1)
/* 3558 */ lw     $t9, GOT_mmFree($gp)
/* 355C */ jalr   $t9
/* 3560 */ nop
/* 3564 */ lw     $t7, 0x0($s1)
/* 3568 */ lw     $gp, 0x20($sp)
/* 356C */ sw     $zero, 0x88($t7)
/* 3570 */ lw     $a1, 0x0($s1)
/* 3574 */ lw     $a0, 0x8C($a1)
.L3578:
/* 3578 */ beql   $a0, $zero, .L35A0
/* 357C */ lw     $a0, 0x90($a1)
/* 3580 */ lw     $t9, GOT_texFreeTexture($gp)
/* 3584 */ jalr   $t9
/* 3588 */ nop
/* 358C */ lw     $t8, 0x0($s1)
/* 3590 */ lw     $gp, 0x20($sp)
/* 3594 */ sw     $zero, 0x8C($t8)
/* 3598 */ lw     $a1, 0x0($s1)
/* 359C */ lw     $a0, 0x90($a1)
.L35A0:
/* 35A0 */ beql   $a0, $zero, .L35C8
/* 35A4 */ lw     $a0, 0x14C($a1)
/* 35A8 */ lw     $t9, GOT_texFreeTexture($gp)
/* 35AC */ jalr   $t9
/* 35B0 */ nop
/* 35B4 */ lw     $t9, 0x0($s1)
/* 35B8 */ lw     $gp, 0x20($sp)
/* 35BC */ sw     $zero, 0x90($t9)
/* 35C0 */ lw     $a1, 0x0($s1)
/* 35C4 */ lw     $a0, 0x14C($a1)
.L35C8:
/* 35C8 */ beqz   $a0, .L3614
/* 35CC */ nop
/* 35D0 */ lw     $t9, GOT_mmFree($gp)
/* 35D4 */ jalr   $t9
/* 35D8 */ nop
/* 35DC */ lw     $t0, 0x0($s1)
/* 35E0 */ lw     $gp, 0x20($sp)
/* 35E4 */ sw     $zero, 0x70($t0)
/* 35E8 */ lw     $t1, 0x0($s1)
/* 35EC */ sw     $zero, 0x74($t1)
/* 35F0 */ lw     $t2, 0x0($s1)
/* 35F4 */ sw     $zero, 0x78($t2)
/* 35F8 */ lw     $t3, 0x0($s1)
/* 35FC */ sw     $zero, 0x7C($t3)
/* 3600 */ lw     $t4, 0x0($s1)
/* 3604 */ sw     $zero, 0x0($t4)
/* 3608 */ lw     $t5, 0x0($s1)
/* 360C */ sw     $zero, 0x4($t5)
/* 3610 */ lw     $a1, 0x0($s1)
.L3614:
/* 3614 */ beqz   $a1, .L3634
/* 3618 */ nop
/* 361C */ lw     $t9, GOT_mmFree($gp)
/* 3620 */ or     $a0, $a1, $zero
/* 3624 */ jalr   $t9
/* 3628 */ nop
/* 362C */ lw     $gp, 0x20($sp)
/* 3630 */ sw     $zero, 0x0($s1)
.L3634:
/* 3634 */ lw     $at, GOT_data($gp)
/* 3638 */ sw     $zero, %lo(data_1BC)($at)
/* 363C */ lw     $at, GOT_data($gp)
/* 3640 */ sw     $zero, %lo(data_1B8)($at)
/* 3644 */ lw     $ra, 0x24($sp)
.L3648:
/* 3648 */ lw     $s0, 0x18($sp)
/* 364C */ lw     $s1, 0x1C($sp)
/* 3650 */ jr     $ra
/* 3654 */ addiu  $sp, $sp, 0x28

# Switches a flag here and in the saved environment.
# export 6
glabel minicSetActive
/* 3658 */ lui    $gp, 0x0
/* 365C */ ori    $gp, $gp, 0x0
/* 3660 */ nop
/* 3664 */ addiu  $sp, $sp, -0x20
/* 3668 */ sw     $ra, 0x1C($sp)
/* 366C */ sw     $gp, 0x18($sp)
/* 3670 */ sw     $a0, 0x20($sp)
/* 3674 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 3678 */ lw     $t6, 0x0($t6)
/* 367C */ lw     $t7, 0x0($t6)
/* 3680 */ lw     $t9, 0x9C($t7)  # gDLL_gameplay[38]
/* 3684 */ jalr   $t9
/* 3688 */ nop
/* 368C */ lw     $gp, 0x18($sp)
/* 3690 */ lbu    $t8, 0x23($sp)
/* 3694 */ lw     $v1, GOT_data($gp)
/* 3698 */ andi   $t0, $t8, 0xFF
/* 369C */ addiu  $v1, $v1, %lo(data_2C)
/* 36A0 */ bnez   $t0, .L36B8
/* 36A4 */ sb     $t8, 0x0($v1)
/* 36A8 */ lbu    $t1, 0x3C($v0)
/* 36AC */ andi   $t2, $t1, 0xFFFE
/* 36B0 */ b      .L36C4
/* 36B4 */ sb     $t2, 0x3C($v0)
.L36B8:
/* 36B8 */ lbu    $t3, 0x3C($v0)
/* 36BC */ ori    $t4, $t3, 0x1
/* 36C0 */ sb     $t4, 0x3C($v0)
.L36C4:
/* 36C4 */ lw     $ra, 0x1C($sp)
/* 36C8 */ addiu  $sp, $sp, 0x20
/* 36CC */ jr     $ra
/* 36D0 */ nop

# Direction and strength of the sun, from newdayUpdateLight.
# export 5
glabel minicSetSun
/* 36D4 */ lui    $gp, 0x0
/* 36D8 */ ori    $gp, $gp, 0x0
/* 36DC */ nop
/* 36E0 */ sw     $a2, 0x8($sp)
/* 36E4 */ lw     $at, GOT_data($gp)
/* 36E8 */ lwc1   $f4, 0x8($sp)
/* 36EC */ swc1   $f12, %lo(data_1D0)($at)
/* 36F0 */ lw     $at, GOT_data($gp)
/* 36F4 */ swc1   $f14, %lo(data_1D4)($at)
/* 36F8 */ lw     $at, GOT_data($gp)
/* 36FC */ swc1   $f4, %lo(data_1D8)($at)
/* 3700 */ lw     $at, GOT_data($gp)
/* 3704 */ sw     $a3, %lo(data_1DC)($at)
/* 3708 */ jr     $ra
/* 370C */ nop

# yaw angle for the models of both layers in minicDraw; ship and cloud runner turn the sky with it
# export 7
glabel minicSetLayerAngle
/* 3710 */ lui    $gp, 0x0
/* 3714 */ ori    $gp, $gp, 0x0
/* 3718 */ nop
/* 371C */ sw     $a0, 0x0($sp)
/* 3720 */ andi   $t6, $a0, 0xFFFF
/* 3724 */ or     $a0, $t6, $zero
/* 3728 */ lw     $v0, GOT_data($gp)
/* 372C */ lw     $v0, %lo(data_0)($v0)
/* 3730 */ beqz   $v0, .L373C
/* 3734 */ nop
/* 3738 */ sh     $a0, 0xFC($v0)
.L373C:
/* 373C */ jr     $ra
/* 3740 */ nop

# yaw angle added for the ring around the camera in minicDraw
# export 8
glabel minicSetRingAngle
/* 3744 */ lui    $gp, 0x0
/* 3748 */ ori    $gp, $gp, 0x0
/* 374C */ nop
/* 3750 */ sw     $a0, 0x0($sp)
/* 3754 */ andi   $t6, $a0, 0xFFFF
/* 3758 */ or     $a0, $t6, $zero
/* 375C */ lw     $v0, GOT_data($gp)
/* 3760 */ lw     $v0, %lo(data_0)($v0)
/* 3764 */ beqz   $v0, .L3770
/* 3768 */ nop
/* 376C */ sh     $a0, 0xF6($v0)
.L3770:
/* 3770 */ jr     $ra
/* 3774 */ nop

# Two speeds from -50 to 50.
# export 9
glabel minicSetWind
/* 3778 */ lui    $gp, 0x0
/* 377C */ ori    $gp, $gp, 0x0
/* 3780 */ nop
/* 3784 */ lui    $at, 0xC248
/* 3788 */ mtc1   $at, $f0
/* 378C */ lui    $at, 0x4248
/* 3790 */ c.lt.s $f12, $f0
/* 3794 */ nop
/* 3798 */ bc1fl  .L37B4
/* 379C */ mtc1   $at, $f2
/* 37A0 */ lui    $at, 0x4248
/* 37A4 */ mtc1   $at, $f2
/* 37A8 */ b      .L37CC
/* 37AC */ mov.s  $f12, $f0
/* 37B0 */ mtc1   $at, $f2
.L37B4:
/* 37B4 */ nop
/* 37B8 */ c.lt.s $f2, $f12
/* 37BC */ nop
/* 37C0 */ bc1f   .L37CC
/* 37C4 */ nop
/* 37C8 */ mov.s  $f12, $f2
.L37CC:
/* 37CC */ lw     $v0, GOT_data($gp)
/* 37D0 */ lui    $at, 0x4040
/* 37D4 */ lw     $v0, %lo(data_0)($v0)
/* 37D8 */ beql   $v0, $zero, .L37FC
/* 37DC */ c.lt.s $f14, $f0
/* 37E0 */ mtc1   $at, $f4
/* 37E4 */ nop
/* 37E8 */ div.s  $f6, $f12, $f4
/* 37EC */ swc1   $f6, 0xE0($v0)
/* 37F0 */ lw     $v0, GOT_data($gp)
/* 37F4 */ lw     $v0, %lo(data_0)($v0)
/* 37F8 */ c.lt.s $f14, $f0
.L37FC:
/* 37FC */ lui    $at, 0x4040
/* 3800 */ bc1fl  .L3814
/* 3804 */ c.lt.s $f2, $f14
/* 3808 */ b      .L3824
/* 380C */ mov.s  $f14, $f0
/* 3810 */ c.lt.s $f2, $f14
.L3814:
/* 3814 */ nop
/* 3818 */ bc1f   .L3824
/* 381C */ nop
/* 3820 */ mov.s  $f14, $f2
.L3824:
/* 3824 */ beqz   $v0, .L383C
/* 3828 */ nop
/* 382C */ mtc1   $at, $f8
/* 3830 */ nop
/* 3834 */ div.s  $f10, $f14, $f8
/* 3838 */ swc1   $f10, 0xE4($v0)
.L383C:
/* 383C */ jr     $ra
/* 3840 */ nop

# Loads one of 5 sets of 16 textures.
glabel minicLoadSet1
/* 3844 */ lui    $gp, 0x0
/* 3848 */ ori    $gp, $gp, 0x0
/* 384C */ nop
/* 3850 */ addiu  $sp, $sp, -0x30
/* 3854 */ sw     $ra, 0x2C($sp)
/* 3858 */ sw     $gp, 0x28($sp)
/* 385C */ sw     $s4, 0x24($sp)
/* 3860 */ sw     $s3, 0x20($sp)
/* 3864 */ sw     $s2, 0x1C($sp)
/* 3868 */ sw     $s1, 0x18($sp)
/* 386C */ sw     $s0, 0x14($sp)
/* 3870 */ blez   $a0, .L3910
/* 3874 */ addiu  $a0, $a0, -0x1
/* 3878 */ slti   $at, $a0, 0x5
/* 387C */ bnez   $at, .L3888
/* 3880 */ or     $s1, $zero, $zero
/* 3884 */ or     $a0, $zero, $zero
.L3888:
/* 3888 */ lw     $s2, GOT_data($gp)
/* 388C */ or     $s0, $zero, $zero
/* 3890 */ addiu  $s2, $s2, %lo(data_0)
/* 3894 */ lw     $t6, 0x0($s2)
/* 3898 */ beql   $t6, $zero, .L3914
/* 389C */ lw     $ra, 0x2C($sp)
/* 38A0 */ lw     $t8, GOT_data($gp)
/* 38A4 */ sll    $t7, $a0, 1
/* 38A8 */ addiu  $s3, $zero, 0x10
/* 38AC */ addiu  $t8, $t8, %lo(data_18)
/* 38B0 */ addu   $s4, $t7, $t8
.L38B4:
/* 38B4 */ lw     $t9, 0x0($s2)
/* 38B8 */ addu   $v0, $t9, $s0
/* 38BC */ lw     $a0, 0x10($v0)
/* 38C0 */ beql   $a0, $zero, .L38E4
/* 38C4 */ sw     $zero, 0x10($v0)
/* 38C8 */ lw     $t9, GOT_texFreeTexture($gp)
/* 38CC */ jalr   $t9
/* 38D0 */ nop
/* 38D4 */ lw     $t0, 0x0($s2)
/* 38D8 */ lw     $gp, 0x28($sp)
/* 38DC */ addu   $v0, $t0, $s0
/* 38E0 */ sw     $zero, 0x10($v0)
.L38E4:
/* 38E4 */ lw     $t9, GOT_texLoad($gp)
/* 38E8 */ lh     $t1, 0x0($s4)
/* 38EC */ jalr   $t9
/* 38F0 */ addu   $a0, $t1, $s1
/* 38F4 */ lw     $t2, 0x0($s2)
/* 38F8 */ addiu  $s1, $s1, 0x1
/* 38FC */ lw     $gp, 0x28($sp)
/* 3900 */ addu   $t3, $t2, $s0
/* 3904 */ addiu  $s0, $s0, 0x4
/* 3908 */ bne    $s1, $s3, .L38B4
/* 390C */ sw     $v0, 0x10($t3)
.L3910:
/* 3910 */ lw     $ra, 0x2C($sp)
.L3914:
/* 3914 */ lw     $s0, 0x14($sp)
/* 3918 */ lw     $s1, 0x18($sp)
/* 391C */ lw     $s2, 0x1C($sp)
/* 3920 */ lw     $s3, 0x20($sp)
/* 3924 */ lw     $s4, 0x24($sp)
/* 3928 */ jr     $ra
/* 392C */ addiu  $sp, $sp, 0x30

# Loads one of 4 sets of 8 textures.
glabel minicLoadSet2
/* 3930 */ lui    $gp, 0x0
/* 3934 */ ori    $gp, $gp, 0x0
/* 3938 */ nop
/* 393C */ addiu  $sp, $sp, -0x30
/* 3940 */ sw     $ra, 0x2C($sp)
/* 3944 */ sw     $gp, 0x28($sp)
/* 3948 */ sw     $s4, 0x24($sp)
/* 394C */ sw     $s3, 0x20($sp)
/* 3950 */ sw     $s2, 0x1C($sp)
/* 3954 */ sw     $s1, 0x18($sp)
/* 3958 */ sw     $s0, 0x14($sp)
/* 395C */ blez   $a0, .L39FC
/* 3960 */ addiu  $a0, $a0, -0x1
/* 3964 */ slti   $at, $a0, 0x4
/* 3968 */ bnez   $at, .L3974
/* 396C */ or     $s1, $zero, $zero
/* 3970 */ or     $a0, $zero, $zero
.L3974:
/* 3974 */ lw     $s2, GOT_data($gp)
/* 3978 */ or     $s0, $zero, $zero
/* 397C */ addiu  $s2, $s2, %lo(data_0)
/* 3980 */ lw     $t6, 0x0($s2)
/* 3984 */ beql   $t6, $zero, .L3A00
/* 3988 */ lw     $ra, 0x2C($sp)
/* 398C */ lw     $t8, GOT_data($gp)
/* 3990 */ sll    $t7, $a0, 1
/* 3994 */ addiu  $s3, $zero, 0x8
/* 3998 */ addiu  $t8, $t8, %lo(data_24)
/* 399C */ addu   $s4, $t7, $t8
.L39A0:
/* 39A0 */ lw     $t9, 0x0($s2)
/* 39A4 */ addu   $v0, $t9, $s0
/* 39A8 */ lw     $a0, 0x50($v0)
/* 39AC */ beql   $a0, $zero, .L39D0
/* 39B0 */ sw     $zero, 0x50($v0)
/* 39B4 */ lw     $t9, GOT_texFreeTexture($gp)
/* 39B8 */ jalr   $t9
/* 39BC */ nop
/* 39C0 */ lw     $t0, 0x0($s2)
/* 39C4 */ lw     $gp, 0x28($sp)
/* 39C8 */ addu   $v0, $t0, $s0
/* 39CC */ sw     $zero, 0x50($v0)
.L39D0:
/* 39D0 */ lw     $t9, GOT_texLoad($gp)
/* 39D4 */ lh     $t1, 0x0($s4)
/* 39D8 */ jalr   $t9
/* 39DC */ addu   $a0, $t1, $s1
/* 39E0 */ lw     $t2, 0x0($s2)
/* 39E4 */ addiu  $s1, $s1, 0x1
/* 39E8 */ lw     $gp, 0x28($sp)
/* 39EC */ addu   $t3, $t2, $s0
/* 39F0 */ addiu  $s0, $s0, 0x4
/* 39F4 */ bne    $s1, $s3, .L39A0
/* 39F8 */ sw     $v0, 0x50($t3)
.L39FC:
/* 39FC */ lw     $ra, 0x2C($sp)
.L3A00:
/* 3A00 */ lw     $s0, 0x14($sp)
/* 3A04 */ lw     $s1, 0x18($sp)
/* 3A08 */ lw     $s2, 0x1C($sp)
/* 3A0C */ lw     $s3, 0x20($sp)
/* 3A10 */ lw     $s4, 0x24($sp)
/* 3A14 */ jr     $ra
/* 3A18 */ addiu  $sp, $sp, 0x30

# Frees the textures at the end of the effect.
glabel minicFreeTextures
/* 3A1C */ lui    $gp, 0x0
/* 3A20 */ ori    $gp, $gp, 0x0
/* 3A24 */ nop
/* 3A28 */ addiu  $sp, $sp, -0x28
/* 3A2C */ sw     $s2, 0x1C($sp)
/* 3A30 */ lw     $s2, GOT_data($gp)
/* 3A34 */ sw     $ra, 0x24($sp)
/* 3A38 */ sw     $gp, 0x20($sp)
/* 3A3C */ sw     $s1, 0x18($sp)
/* 3A40 */ sw     $s0, 0x14($sp)
/* 3A44 */ addiu  $s2, $s2, %lo(data_0)
/* 3A48 */ lw     $v0, 0x0($s2)
/* 3A4C */ beql   $v0, $zero, .L3C24
/* 3A50 */ lw     $ra, 0x24($sp)
/* 3A54 */ lw     $a0, 0x8C($v0)
/* 3A58 */ beql   $a0, $zero, .L3A80
/* 3A5C */ or     $s0, $zero, $zero
/* 3A60 */ lw     $t9, GOT_texFreeTexture($gp)
/* 3A64 */ jalr   $t9
/* 3A68 */ nop
/* 3A6C */ lw     $t6, 0x0($s2)
/* 3A70 */ lw     $gp, 0x20($sp)
/* 3A74 */ sw     $zero, 0x8C($t6)
/* 3A78 */ lw     $v0, 0x0($s2)
/* 3A7C */ or     $s0, $zero, $zero
.L3A80:
/* 3A80 */ addu   $t7, $v0, $s0
.L3A84:
/* 3A84 */ lw     $a0, 0x10($t7)
/* 3A88 */ beql   $a0, $zero, .L3AB4
/* 3A8C */ addiu  $s0, $s0, 0x4
/* 3A90 */ lw     $t9, GOT_texFreeTexture($gp)
/* 3A94 */ jalr   $t9
/* 3A98 */ nop
/* 3A9C */ lw     $t8, 0x0($s2)
/* 3AA0 */ lw     $gp, 0x20($sp)
/* 3AA4 */ addu   $t9, $t8, $s0
/* 3AA8 */ sw     $zero, 0x10($t9)
/* 3AAC */ lw     $v0, 0x0($s2)
/* 3AB0 */ addiu  $s0, $s0, 0x4
.L3AB4:
/* 3AB4 */ slti   $at, $s0, 0x40
/* 3AB8 */ bnel   $at, $zero, .L3A84
/* 3ABC */ addu   $t7, $v0, $s0
/* 3AC0 */ or     $s0, $zero, $zero
/* 3AC4 */ addiu  $s1, $zero, 0x20
/* 3AC8 */ addu   $t0, $v0, $s0
.L3ACC:
/* 3ACC */ lw     $a0, 0x50($t0)
/* 3AD0 */ beql   $a0, $zero, .L3AFC
/* 3AD4 */ addiu  $s0, $s0, 0x4
/* 3AD8 */ lw     $t9, GOT_texFreeTexture($gp)
/* 3ADC */ jalr   $t9
/* 3AE0 */ nop
/* 3AE4 */ lw     $t1, 0x0($s2)
/* 3AE8 */ lw     $gp, 0x20($sp)
/* 3AEC */ addu   $t2, $t1, $s0
/* 3AF0 */ sw     $zero, 0x50($t2)
/* 3AF4 */ lw     $v0, 0x0($s2)
/* 3AF8 */ addiu  $s0, $s0, 0x4
.L3AFC:
/* 3AFC */ bnel   $s0, $s1, .L3ACC
/* 3B00 */ addu   $t0, $v0, $s0
/* 3B04 */ lw     $a0, 0x14C($v0)
/* 3B08 */ beql   $a0, $zero, .L3B58
/* 3B0C */ lw     $a0, 0x8($v0)
/* 3B10 */ lw     $t9, GOT_mmFree($gp)
/* 3B14 */ jalr   $t9
/* 3B18 */ nop
/* 3B1C */ lw     $t3, 0x0($s2)
/* 3B20 */ lw     $gp, 0x20($sp)
/* 3B24 */ sw     $zero, 0x70($t3)
/* 3B28 */ lw     $t4, 0x0($s2)
/* 3B2C */ sw     $zero, 0x74($t4)
/* 3B30 */ lw     $t5, 0x0($s2)
/* 3B34 */ sw     $zero, 0x78($t5)
/* 3B38 */ lw     $t6, 0x0($s2)
/* 3B3C */ sw     $zero, 0x7C($t6)
/* 3B40 */ lw     $t7, 0x0($s2)
/* 3B44 */ sw     $zero, 0x0($t7)
/* 3B48 */ lw     $t8, 0x0($s2)
/* 3B4C */ sw     $zero, 0x4($t8)
/* 3B50 */ lw     $v0, 0x0($s2)
/* 3B54 */ lw     $a0, 0x8($v0)
.L3B58:
/* 3B58 */ beql   $a0, $zero, .L3B80
/* 3B5C */ lw     $a0, 0xC($v0)
/* 3B60 */ lw     $t9, GOT_mmFree($gp)
/* 3B64 */ jalr   $t9
/* 3B68 */ nop
/* 3B6C */ lw     $t9, 0x0($s2)
/* 3B70 */ lw     $gp, 0x20($sp)
/* 3B74 */ sw     $zero, 0x8($t9)
/* 3B78 */ lw     $v0, 0x0($s2)
/* 3B7C */ lw     $a0, 0xC($v0)
.L3B80:
/* 3B80 */ beql   $a0, $zero, .L3BA8
/* 3B84 */ lw     $a0, 0x80($v0)
/* 3B88 */ lw     $t9, GOT_mmFree($gp)
/* 3B8C */ jalr   $t9
/* 3B90 */ nop
/* 3B94 */ lw     $t0, 0x0($s2)
/* 3B98 */ lw     $gp, 0x20($sp)
/* 3B9C */ sw     $zero, 0xC($t0)
/* 3BA0 */ lw     $v0, 0x0($s2)
/* 3BA4 */ lw     $a0, 0x80($v0)
.L3BA8:
/* 3BA8 */ beql   $a0, $zero, .L3BD0
/* 3BAC */ lw     $a0, 0x84($v0)
/* 3BB0 */ lw     $t9, GOT_mmFree($gp)
/* 3BB4 */ jalr   $t9
/* 3BB8 */ nop
/* 3BBC */ lw     $t1, 0x0($s2)
/* 3BC0 */ lw     $gp, 0x20($sp)
/* 3BC4 */ sw     $zero, 0x80($t1)
/* 3BC8 */ lw     $v0, 0x0($s2)
/* 3BCC */ lw     $a0, 0x84($v0)
.L3BD0:
/* 3BD0 */ beql   $a0, $zero, .L3BF8
/* 3BD4 */ lw     $a0, 0x88($v0)
/* 3BD8 */ lw     $t9, GOT_mmFree($gp)
/* 3BDC */ jalr   $t9
/* 3BE0 */ nop
/* 3BE4 */ lw     $t2, 0x0($s2)
/* 3BE8 */ lw     $gp, 0x20($sp)
/* 3BEC */ sw     $zero, 0x84($t2)
/* 3BF0 */ lw     $v0, 0x0($s2)
/* 3BF4 */ lw     $a0, 0x88($v0)
.L3BF8:
/* 3BF8 */ beqz   $a0, .L3C18
/* 3BFC */ nop
/* 3C00 */ lw     $t9, GOT_mmFree($gp)
/* 3C04 */ jalr   $t9
/* 3C08 */ nop
/* 3C0C */ lw     $t3, 0x0($s2)
/* 3C10 */ lw     $gp, 0x20($sp)
/* 3C14 */ sw     $zero, 0x88($t3)
.L3C18:
/* 3C18 */ lw     $at, GOT_data($gp)
/* 3C1C */ sw     $zero, %lo(data_1B8)($at)
/* 3C20 */ lw     $ra, 0x24($sp)
.L3C24:
/* 3C24 */ lw     $s0, 0x14($sp)
/* 3C28 */ lw     $s1, 0x18($sp)
/* 3C2C */ lw     $s2, 0x1C($sp)
/* 3C30 */ jr     $ra
/* 3C34 */ addiu  $sp, $sp, 0x28

# Cosine of the angle between two vectors, and its sign.
glabel minicAngle
/* 3C38 */ lui    $gp, 0x0
/* 3C3C */ ori    $gp, $gp, 0x0
/* 3C40 */ nop
/* 3C44 */ addiu  $sp, $sp, -0x48
/* 3C48 */ sw     $ra, 0x1C($sp)
/* 3C4C */ sw     $gp, 0x18($sp)
/* 3C50 */ lwc1   $f4, 0x4($a0)
/* 3C54 */ lwc1   $f0, 0x8($a1)
/* 3C58 */ lwc1   $f14, 0x8($a0)
/* 3C5C */ lwc1   $f16, 0x0($a0)
/* 3C60 */ lwc1   $f18, 0x0($a1)
/* 3C64 */ swc1   $f4, 0x24($sp)
/* 3C68 */ lwc1   $f6, 0x4($a1)
/* 3C6C */ lwc1   $f8, 0x24($sp)
/* 3C70 */ addiu  $v1, $zero, -0x1
/* 3C74 */ swc1   $f6, 0x20($sp)
/* 3C78 */ lwc1   $f10, 0x20($sp)
/* 3C7C */ mul.s  $f4, $f8, $f10
/* 3C80 */ nop
/* 3C84 */ mul.s  $f6, $f16, $f18
/* 3C88 */ add.s  $f8, $f6, $f4
/* 3C8C */ mul.s  $f10, $f0, $f14
/* 3C90 */ mtc1   $zero, $f4
/* 3C94 */ add.s  $f6, $f10, $f8
/* 3C98 */ lwc1   $f10, 0x24($sp)
/* 3C9C */ c.le.s $f4, $f6
/* 3CA0 */ mul.s  $f8, $f10, $f10
/* 3CA4 */ swc1   $f6, 0x44($sp)
/* 3CA8 */ mul.s  $f6, $f16, $f16
/* 3CAC */ bc1f   .L3CB8
/* 3CB0 */ nop
/* 3CB4 */ addiu  $v1, $zero, 0x1
.L3CB8:
/* 3CB8 */ mul.s  $f10, $f14, $f14
/* 3CBC */ add.s  $f4, $f6, $f8
/* 3CC0 */ lwc1   $f6, 0x20($sp)
/* 3CC4 */ mul.s  $f8, $f6, $f6
/* 3CC8 */ add.s  $f12, $f10, $f4
/* 3CCC */ mul.s  $f10, $f18, $f18
/* 3CD0 */ add.s  $f4, $f10, $f8
/* 3CD4 */ mul.s  $f6, $f0, $f0
/* 3CD8 */ mtc1   $zero, $f10
/* 3CDC */ add.s  $f2, $f6, $f4
/* 3CE0 */ mul.s  $f12, $f12, $f2
/* 3CE4 */ c.eq.s $f12, $f10
/* 3CE8 */ nop
/* 3CEC */ bc1tl  .L3D1C
/* 3CF0 */ mtc1   $zero, $f8
/* 3CF4 */ lw     $t9, GOT_sqrtf($gp)
/* 3CF8 */ sw     $v1, 0x38($sp)
/* 3CFC */ sw     $a2, 0x50($sp)
/* 3D00 */ jalr   $t9
/* 3D04 */ nop
/* 3D08 */ lw     $gp, 0x18($sp)
/* 3D0C */ lw     $v1, 0x38($sp)
/* 3D10 */ lw     $a2, 0x50($sp)
/* 3D14 */ mov.s  $f2, $f0
/* 3D18 */ mtc1   $zero, $f8
.L3D1C:
/* 3D1C */ lwc1   $f6, 0x44($sp)
/* 3D20 */ or     $v0, $v1, $zero
/* 3D24 */ c.eq.s $f2, $f8
/* 3D28 */ nop
/* 3D2C */ bc1tl  .L3D44
/* 3D30 */ mtc1   $zero, $f10
/* 3D34 */ div.s  $f4, $f6, $f2
/* 3D38 */ b      .L3D4C
/* 3D3C */ swc1   $f4, 0x0($a2)
/* 3D40 */ mtc1   $zero, $f10
.L3D44:
/* 3D44 */ nop
/* 3D48 */ swc1   $f10, 0x0($a2)
.L3D4C:
/* 3D4C */ lw     $ra, 0x1C($sp)
/* 3D50 */ addiu  $sp, $sp, 0x48
/* 3D54 */ jr     $ra
/* 3D58 */ nop
/* 3D5C */ nop

dll_rodata
ro_0:
    .asciz "minic error %d null\n"
    .balign 4
ro_18:
    .word 0x3D4CCCCD  # 0.05f
ro_1C:
    .word 0x460CA000  # 9000f
ro_20:
    .word 0x452AA000  # 2730f
ro_24:
    .word 0x44548000  # 850f
ro_28:
    .word 0x3EA3D70A  # 0.32f
ro_2C:
    .word 0x3E23D70A  # 0.16f
ro_30:
    .word 0x3E23D70A  # 0.16f
ro_34:
    .word 0x3F59999A  # 0.85f
    .word 0x3F59999A  # 0.85f
    .word 0x3F59999A  # 0.85f
    .word 0x3F59999A  # 0.85f
    .word 0x3F59999A  # 0.85f
    .word 0x3F59999A  # 0.85f
ro_4C:
    .word 0x3F59999A  # 0.85f

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x011C011D
    .word 0x011E011F
    .word 0x01200121
    .word 0x01220123
    .word 0x01240000
data_18:
    .word 0x01AE010C
    .word 0x01280247
    .word 0x03880000
data_24:
    .word 0x00FB0103
    .word 0x0139039A
data_2C:
    .word 0x01000000
data_30:
    .word 0x00040000
    .word 0x000300FF
    .word 0x00FF0000
    .word 0x01FF0000
    .word 0x00FF0004
    .word 0x00010000
    .word 0x00FF00FF
    .word 0x00FF01FF
    .word 0x000001FF
    .word 0x00040002
    .word 0x000100FF
    .word 0x00FF01FF
    .word 0x01FF00FF
    .word 0x01FF0004
    .word 0x00050002
    .word 0x00FF00FF
    .word 0x01FF00FF
    .word 0x01FF01FF
    .word 0x00040003
    .word 0x000600FF
    .word 0x00FF0000
    .word 0x00FF0000
    .word 0x00000004
    .word 0x00060007
    .word 0x00FF00FF
    .word 0x00000000
    .word 0x00FF0000
    .word 0x00040007
    .word 0x000800FF
    .word 0x00FF00FF
    .word 0x000001FF
    .word 0x00000004
    .word 0x00080005
    .word 0x00FF00FF
    .word 0x01FF0000
    .word 0x01FF00FF
data_C0:
    .word 0x000001FF
data_C4:
    .word 0x00FF01FF
    .word 0x01FF01FF
data_CC:
    .word 0x000000FF
data_D0:
    .word 0x00FF00FF
    .word 0x01FF00FF
    .word 0x00000000
    .word 0x00FF0000
    .word 0x01FF0000
data_E4:
    .word 0x00000001
    .word 0x00020000
    .word 0x00000020
    .word 0x00000020
    .word 0x00200000
    .word 0x00020003
    .word 0x00000000
    .word 0x00200020
    .word 0x00000020
data_108:
    .word 0x00000000
    .word 0x0C800000
    .word 0x0C800C80
    .word 0x00000C80
data_118:
    .word 0x00000000
    .word 0x00000000
data_120:
    .word 0xFFFFFFFF
data_124:
    .word 0x00140000
    .word 0xFFFF0014
    .word 0x0001FFFF
    .word 0x0014FFFF
    .word 0x00000014
    .word 0x00000000
    .word 0x00FF0001
    .word 0x00000014
    .word 0xFFFF0001
    .word 0x00140000
    .word 0x00010014
    .word 0x00010001
    .word 0x00140000
data_158:
    .word 0x457A0000  # 4000f
    .word 0xC3520000  # -210f
    .word 0x00000000
    .word 0x457A0000  # 4000f
    .word 0x44160000  # 600f
    .word 0x00000000
data_170:
    .word 0x457A0000  # 4000f
    .word 0x43960000  # 300f
    .word 0x00000000
    .word 0x457A0000  # 4000f
    .word 0x44548000  # 850f
    .word 0x00000000
data_188:
    .word 0x0FA0FF2E
    .word 0x00000FA0
    .word 0xFF2E0000
    .word 0x0FA00258
    .word 0x00000FA0
    .word 0x02580000
data_1A0:
    .word 0x0FA0012C
    .word 0x00000FA0
    .word 0x012C0000
    .word 0x0FA00352
    .word 0x00000FA0
    .word 0x03520000
data_1B8:
    .word 0x00000000
data_1BC:
    .word 0x00000000
data_1C0:
    .word 0x00000000  # 0f
data_1C4:
    .word 0x00000000
data_1C8:
    .word 0x00000000
data_1CC:
    .word 0xFFFFFFB0
data_1D0:
    .word 0x00000000  # 0f
data_1D4:
    .word 0x00000000  # 0f
data_1D8:
    .word 0x00000000  # 0f
data_1DC:
    .word 0x00000000
data_1E0:
    .word 0x00000002
    .word 0x80200300
    .word 0x20000000
    .word 0x01800002
    .word 0x80200000
data_1F4:
    .word 0x00008000
    .word 0x80200020
data_1FC:
    .word 0x00000000
    .word 0x03E00000
    .word 0x03E007E0
    .word 0x000007E0
data_20C:
    .word 0x00000000
    .word 0x03E00000
    .word 0x03E003E0
    .word 0x000003E0
data_21C:
    .word 0x00000000
    .word 0x00000000
    .word 0x447A0000  # 1000f
    .word 0x00000000
    .word 0x00000000
