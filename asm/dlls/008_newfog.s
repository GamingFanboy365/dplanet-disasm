# DLL 8 (id 0x8): newfog (fog layers; see newday)
# text 0x2390, rodata 0x30, data 0x40, bss 0x70
.include "dll.inc"

dll_header 13, 1, 1
dll_ctor   newfog_ctor
dll_dtor   newfog_dtor
dll_export newfogStart  # 0
dll_export newfogReset  # 1
dll_export newfogUpdate  # 2
dll_export newfogSetForSnow  # 3
dll_export newfogReturnZeroExport4  # 4
dll_export newfogSetSkyColour  # 5
dll_export newfogTintLight  # 6
dll_export newfogGetColour  # 7
dll_export newfogGetRange  # 8
dll_export newfogEmptyExport9  # 9
dll_export newfogSetMain  # 10
dll_export newfogSetSecond  # 11
dll_export newfogGetSkyOpacity  # 12
dll_header_end

dll_got
got_import D_80092A7C, 0x10
got_import mmFree, 0x14
got_import gDLL_gameplay, 0x18
got_import envFxActionStart, 0x1C
got_import mmAlloc, 0x20
got_import bzero, 0x24
got_import lightGetAmbient, 0x28
got_import camGetView, 0x2C
got_import vec3fRotate, 0x30
got_import D_8008C958, 0x34
got_import gDLL_newday, 0x38
got_import curveEvalCatmullRom, 0x3C
got_import arctan2f, 0x40
got_import mathRnd, 0x44
got_import dlSetFogColour, 0x48
got_import dlSetPrimColour, 0x4C
got_func   newfogGetColour, 0x50
dll_gp_relocs
    .word newfog_ctor
    .word newfogStart
    .word newfogReset
    .word newfogUpdate
    .word newfogSetForSnow
    .word newfogSetSkyColour
    .word newfogSetMain
    .word newfogSetSecond
    .word newfogTintLight
    .word newfogGetSkyOpacity
    .word newfogBlend
    .word newfogLoadRecord
    .word newfogGetColour
    .word newfogGetRange
dll_data_relocs
dll_got_end

dll_text

glabel newfog_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $a1, GOT_bss($gp)
/* 0010 */ addiu  $sp, $sp, -0x20
/* 0014 */ sw     $ra, 0x1C($sp)
/* 0018 */ sw     $gp, 0x18($sp)
/* 001C */ sw     $a0, 0x20($sp)
/* 0020 */ lw     $v0, GOT_D_80092A7C($gp)
/* 0024 */ addiu  $v1, $zero, -0x1
/* 0028 */ addiu  $a1, $a1, %lo(bss_0)
/* 002C */ lw     $a0, 0x0($a1)
/* 0030 */ sw     $v1, 0x0($v0)
/* 0034 */ sw     $v1, 0x4($v0)
/* 0038 */ beql   $a0, $zero, .L5C
/* 003C */ lw     $a0, 0x4($a1)
/* 0040 */ lw     $t9, GOT_mmFree($gp)
/* 0044 */ jalr   $t9
/* 0048 */ nop
/* 004C */ lw     $gp, 0x18($sp)
/* 0050 */ lw     $a1, GOT_bss($gp)
/* 0054 */ addiu  $a1, $a1, %lo(bss_0)
/* 0058 */ lw     $a0, 0x4($a1)
.L5C:
/* 005C */ beql   $a0, $zero, .L80
/* 0060 */ sw     $zero, 0x0($a1)
/* 0064 */ lw     $t9, GOT_mmFree($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $a1, GOT_bss($gp)
/* 0078 */ addiu  $a1, $a1, %lo(bss_0)
/* 007C */ sw     $zero, 0x0($a1)
.L80:
/* 0080 */ sw     $zero, 0x4($a1)
/* 0084 */ lw     $ra, 0x1C($sp)
/* 0088 */ addiu  $sp, $sp, 0x20
/* 008C */ jr     $ra
/* 0090 */ nop

glabel newfog_dtor
/* 0094 */ sw     $a0, 0x0($sp)
/* 0098 */ jr     $ra
/* 009C */ nop

# Starts a fog record of ENVFXACT in one of two places.
# export 0
glabel newfogStart
/* 00A0 */ lui    $gp, 0x0
/* 00A4 */ ori    $gp, $gp, 0x0
/* 00A8 */ nop
/* 00AC */ addiu  $sp, $sp, -0x30
/* 00B0 */ sw     $s0, 0x14($sp)
/* 00B4 */ or     $s0, $a2, $zero
/* 00B8 */ sw     $ra, 0x1C($sp)
/* 00BC */ sw     $gp, 0x18($sp)
/* 00C0 */ sw     $a0, 0x30($sp)
/* 00C4 */ sw     $a1, 0x34($sp)
/* 00C8 */ sw     $a3, 0x3C($sp)
/* 00CC */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 00D0 */ sb     $zero, 0x2F($sp)
/* 00D4 */ lw     $t6, 0x0($t6)
/* 00D8 */ lw     $t7, 0x0($t6)
/* 00DC */ lw     $t9, 0x9C($t7)  # gDLL_gameplay[38]
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x18($sp)
/* 00EC */ beqz   $s0, .L450
/* 00F0 */ lbu    $a1, 0x2F($sp)
/* 00F4 */ lh     $t8, 0x24($s0)
/* 00F8 */ lw     $v1, GOT_D_80092A7C($gp)
/* 00FC */ addiu  $t2, $t8, -0x1
/* 0100 */ sw     $t2, 0x0($v1)
/* 0104 */ lh     $t3, 0x24($s0)
/* 0108 */ addiu  $t4, $t3, -0x1
/* 010C */ sw     $t4, 0x4($v1)
/* 0110 */ lh     $t5, 0x24($s0)
/* 0114 */ addiu  $t6, $t5, -0x1
/* 0118 */ sh     $t6, 0x8($v0)
/* 011C */ lbu    $a0, 0x58($s0)
/* 0120 */ or     $v0, $zero, $zero
/* 0124 */ andi   $t7, $a0, 0x80
/* 0128 */ beqz   $t7, .L138
/* 012C */ andi   $t3, $a0, 0x40
/* 0130 */ b      .L138
/* 0134 */ addiu  $v0, $zero, 0x1
.L138:
/* 0138 */ lw     $t8, GOT_bss($gp)
/* 013C */ sll    $t9, $v0, 2
/* 0140 */ addiu  $t8, $t8, %lo(bss_0)
/* 0144 */ addu   $a3, $t9, $t8
/* 0148 */ lw     $v1, 0x0($a3)
/* 014C */ lb     $t2, 0x317($v1)
/* 0150 */ bnel   $t2, $zero, .L1D0
/* 0154 */ andi   $t2, $a0, 0x20
/* 0158 */ beqz   $t3, .L164
/* 015C */ nop
/* 0160 */ addiu  $a1, $zero, 0x40
.L164:
/* 0164 */ lw     $t9, GOT_text($gp)
/* 0168 */ or     $a0, $s0, $zero
/* 016C */ sw     $a3, 0x20($sp)
/* 0170 */ addiu  $t9, $t9, %lo(newfogLoadRecord)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lbu    $a0, 0x58($s0)
/* 0180 */ lw     $gp, 0x18($sp)
/* 0184 */ lw     $a3, 0x20($sp)
/* 0188 */ andi   $t4, $a0, 0x40
/* 018C */ beql   $t4, $zero, .L1A8
/* 0190 */ lw     $t7, 0x0($a3)
/* 0194 */ lw     $t5, 0x0($a3)
/* 0198 */ addiu  $t1, $zero, 0x1
/* 019C */ sb     $t1, 0x316($t5)
/* 01A0 */ lbu    $a0, 0x58($s0)
/* 01A4 */ lw     $t7, 0x0($a3)
.L1A8:
/* 01A8 */ ori    $t6, $a0, 0x100
/* 01AC */ addiu  $t1, $zero, 0x1
/* 01B0 */ sh     $t6, 0x4($t7)
/* 01B4 */ lw     $t9, 0x0($a3)
/* 01B8 */ mtc1   $zero, $f4
/* 01BC */ sb     $t1, 0x315($t9)
/* 01C0 */ lw     $t8, 0x0($a3)
/* 01C4 */ b      .L450
/* 01C8 */ swc1   $f4, 0x304($t8)
/* 01CC */ andi   $t2, $a0, 0x20
.L1D0:
/* 01D0 */ beqz   $t2, .L1F8
/* 01D4 */ addiu  $t1, $zero, 0x1
/* 01D8 */ lw     $t9, GOT_envFxActionStart($gp)
/* 01DC */ or     $a0, $zero, $zero
/* 01E0 */ or     $a1, $zero, $zero
/* 01E4 */ addiu  $a2, $zero, 0x9
/* 01E8 */ jalr   $t9
/* 01EC */ or     $a3, $zero, $zero
/* 01F0 */ b      .L450
/* 01F4 */ lw     $gp, 0x18($sp)
.L1F8:
/* 01F8 */ ori    $t3, $a0, 0x100
/* 01FC */ sh     $t3, 0x4($v1)
/* 0200 */ lw     $t4, 0x0($a3)
/* 0204 */ mtc1   $zero, $f6
/* 0208 */ lw     $t0, GOT_data($gp)
/* 020C */ sb     $t1, 0x315($t4)
/* 0210 */ lw     $t5, 0x0($a3)
/* 0214 */ or     $a1, $zero, $zero
/* 0218 */ or     $a2, $zero, $zero
/* 021C */ addiu  $t0, $t0, %lo(data_4)
/* 0220 */ swc1   $f6, 0x304($t5)
.L224:
/* 0224 */ addu   $v0, $t0, $a1
/* 0228 */ lbu    $t6, 0x0($v0)
/* 022C */ sll    $a0, $a1, 2
/* 0230 */ addiu  $a1, $a1, 0x1
/* 0234 */ addu   $t7, $s0, $t6
/* 0238 */ lbu    $t9, 0xC($t7)
/* 023C */ lui    $at, 0x4F80
/* 0240 */ mtc1   $t9, $f8
/* 0244 */ bgez   $t9, .L258
/* 0248 */ cvt.s.w $f10, $f8
/* 024C */ mtc1   $at, $f16
/* 0250 */ nop
/* 0254 */ add.s  $f10, $f10, $f16
.L258:
/* 0258 */ lw     $t8, 0x0($a3)
/* 025C */ sll    $v1, $a2, 2
/* 0260 */ andi   $a2, $a1, 0xFF
/* 0264 */ addu   $t2, $t8, $a0
/* 0268 */ swc1   $f10, 0xF4($t2)
/* 026C */ lbu    $t3, 0x0($v0)
/* 0270 */ lui    $at, 0x4F80
/* 0274 */ addu   $t4, $s0, $t3
/* 0278 */ lbu    $t5, 0x14($t4)
/* 027C */ mtc1   $t5, $f18
/* 0280 */ bgez   $t5, .L294
/* 0284 */ cvt.s.w $f4, $f18
/* 0288 */ mtc1   $at, $f6
/* 028C */ nop
/* 0290 */ add.s  $f4, $f4, $f6
.L294:
/* 0294 */ lw     $t6, 0x0($a3)
/* 0298 */ lui    $at, 0x4F80
/* 029C */ addu   $t7, $t6, $v1
/* 02A0 */ swc1   $f4, 0x120($t7)
/* 02A4 */ lbu    $t9, 0x0($v0)
/* 02A8 */ addu   $t8, $s0, $t9
/* 02AC */ lbu    $t2, 0x1C($t8)
/* 02B0 */ mtc1   $t2, $f8
/* 02B4 */ bgez   $t2, .L2C8
/* 02B8 */ cvt.s.w $f16, $f8
/* 02BC */ mtc1   $at, $f10
/* 02C0 */ nop
/* 02C4 */ add.s  $f16, $f16, $f10
.L2C8:
/* 02C8 */ lw     $t3, 0x0($a3)
/* 02CC */ lui    $at, 0x4F80
/* 02D0 */ addu   $t4, $t3, $v1
/* 02D4 */ swc1   $f16, 0x14C($t4)
/* 02D8 */ lbu    $t5, 0x0($v0)
/* 02DC */ sll    $t6, $t5, 1
/* 02E0 */ addu   $t7, $s0, $t6
/* 02E4 */ lhu    $t9, 0x3E($t7)
/* 02E8 */ mtc1   $t9, $f18
/* 02EC */ bgez   $t9, .L300
/* 02F0 */ cvt.s.w $f6, $f18
/* 02F4 */ mtc1   $at, $f4
/* 02F8 */ nop
/* 02FC */ add.s  $f6, $f6, $f4
.L300:
/* 0300 */ lw     $t8, 0x0($a3)
/* 0304 */ lui    $at, 0x4F80
/* 0308 */ addu   $t2, $t8, $a0
/* 030C */ swc1   $f6, 0x254($t2)
/* 0310 */ lbu    $t3, 0x0($v0)
/* 0314 */ sll    $t4, $t3, 1
/* 0318 */ addu   $t5, $s0, $t4
/* 031C */ lhu    $t6, 0x2E($t5)
/* 0320 */ mtc1   $t6, $f8
/* 0324 */ bgez   $t6, .L338
/* 0328 */ cvt.s.w $f10, $f8
/* 032C */ mtc1   $at, $f16
/* 0330 */ nop
/* 0334 */ add.s  $f10, $f10, $f16
.L338:
/* 0338 */ lw     $t7, 0x0($a3)
/* 033C */ slti   $at, $a2, 0xB
/* 0340 */ or     $a1, $a2, $zero
/* 0344 */ addu   $t9, $t7, $v1
/* 0348 */ bnez   $at, .L224
/* 034C */ swc1   $f10, 0x280($t9)
/* 0350 */ lhu    $t2, 0x2A($s0)
/* 0354 */ lw     $t3, 0x0($a3)
/* 0358 */ addiu  $t6, $zero, -0x1
/* 035C */ sw     $t2, 0x3C($t3)
/* 0360 */ lw     $t5, 0x0($a3)
/* 0364 */ lhu    $t4, 0x2C($s0)
/* 0368 */ sw     $t4, 0x40($t5)
/* 036C */ lw     $t7, 0x0($a3)
/* 0370 */ sb     $t6, 0x314($t7)
/* 0374 */ lbu    $a0, 0x59($s0)
/* 0378 */ andi   $t9, $a0, 0x20
/* 037C */ beqz   $t9, .L3A8
/* 0380 */ or     $a0, $t9, $zero
/* 0384 */ lw     $v1, 0x0($a3)
/* 0388 */ lhu    $v0, 0x6($v1)
/* 038C */ andi   $t8, $v0, 0x20
/* 0390 */ bnez   $t8, .L3A8
/* 0394 */ ori    $t2, $v0, 0x20
/* 0398 */ sh     $t2, 0x6($v1)
/* 039C */ lbu    $a0, 0x59($s0)
/* 03A0 */ andi   $t3, $a0, 0x20
/* 03A4 */ or     $a0, $t3, $zero
.L3A8:
/* 03A8 */ lw     $v1, 0x0($a3)
/* 03AC */ bnez   $a0, .L3CC
/* 03B0 */ lhu    $v0, 0x6($v1)
/* 03B4 */ andi   $t4, $v0, 0x20
/* 03B8 */ beqz   $t4, .L3CC
/* 03BC */ xori   $t5, $v0, 0x20
/* 03C0 */ sh     $t5, 0x6($v1)
/* 03C4 */ lw     $v1, 0x0($a3)
/* 03C8 */ lhu    $v0, 0x6($v1)
.L3CC:
/* 03CC */ lbu    $t6, 0x58($s0)
/* 03D0 */ andi   $t2, $v0, 0x40
/* 03D4 */ andi   $t7, $t6, 0x40
/* 03D8 */ beqz   $t7, .L3F4
/* 03DC */ nop
/* 03E0 */ ori    $t9, $v0, 0x40
/* 03E4 */ sh     $t9, 0x6($v1)
/* 03E8 */ lw     $t8, 0x0($a3)
/* 03EC */ b      .L400
/* 03F0 */ sb     $t1, 0x316($t8)
.L3F4:
/* 03F4 */ beqz   $t2, .L400
/* 03F8 */ xori   $t3, $v0, 0x40
/* 03FC */ sh     $t3, 0x6($v1)
.L400:
/* 0400 */ lbu    $a0, 0x59($s0)
/* 0404 */ andi   $t4, $a0, 0x40
/* 0408 */ beqz   $t4, .L42C
/* 040C */ or     $a0, $t4, $zero
/* 0410 */ lw     $v1, 0x0($a3)
/* 0414 */ lhu    $v0, 0x6($v1)
/* 0418 */ andi   $t5, $v0, 0x40
/* 041C */ bnez   $t5, .L42C
/* 0420 */ ori    $t6, $v0, 0x40
/* 0424 */ b      .L450
/* 0428 */ sh     $t6, 0x6($v1)
.L42C:
/* 042C */ bnel   $a0, $zero, .L454
/* 0430 */ lw     $ra, 0x1C($sp)
/* 0434 */ lw     $v1, 0x0($a3)
/* 0438 */ lhu    $v0, 0x6($v1)
/* 043C */ andi   $t7, $v0, 0x40
/* 0440 */ beql   $t7, $zero, .L454
/* 0444 */ lw     $ra, 0x1C($sp)
/* 0448 */ xori   $t9, $v0, 0x40
/* 044C */ sh     $t9, 0x6($v1)
.L450:
/* 0450 */ lw     $ra, 0x1C($sp)
.L454:
/* 0454 */ lw     $s0, 0x14($sp)
/* 0458 */ addiu  $sp, $sp, 0x30
/* 045C */ jr     $ra
/* 0460 */ nop

# Clears both fog records.
# export 1
glabel newfogReset
/* 0464 */ lui    $gp, 0x0
/* 0468 */ ori    $gp, $gp, 0x0
/* 046C */ nop
/* 0470 */ addiu  $sp, $sp, -0x30
/* 0474 */ sw     $ra, 0x2C($sp)
/* 0478 */ sw     $gp, 0x28($sp)
/* 047C */ sw     $s4, 0x24($sp)
/* 0480 */ sw     $s3, 0x20($sp)
/* 0484 */ sw     $s2, 0x1C($sp)
/* 0488 */ sw     $s1, 0x18($sp)
/* 048C */ sw     $s0, 0x14($sp)
/* 0490 */ lw     $v1, GOT_D_80092A7C($gp)
/* 0494 */ addiu  $a0, $zero, -0x1
/* 0498 */ lw     $s0, GOT_bss($gp)
/* 049C */ lw     $s4, GOT_bss($gp)
/* 04A0 */ sw     $a0, 0x0($v1)
/* 04A4 */ sw     $a0, 0x4($v1)
/* 04A8 */ addiu  $s3, $zero, 0x4B5
/* 04AC */ addiu  $s2, $zero, 0x47E
/* 04B0 */ addiu  $s1, $zero, 0xFF
/* 04B4 */ addiu  $s0, $s0, %lo(bss_0)
/* 04B8 */ addiu  $s4, $s4, %lo(bss_8)
/* 04BC */ lw     $a0, 0x0($s0)
.L4C0:
/* 04C0 */ bnez   $a0, .L4E8
/* 04C4 */ nop
/* 04C8 */ lw     $t9, GOT_mmAlloc($gp)
/* 04CC */ addiu  $a0, $zero, 0x318
/* 04D0 */ addiu  $a1, $zero, 0x17
/* 04D4 */ jalr   $t9
/* 04D8 */ or     $a2, $zero, $zero
/* 04DC */ lw     $gp, 0x28($sp)
/* 04E0 */ sw     $v0, 0x0($s0)
/* 04E4 */ or     $a0, $v0, $zero
.L4E8:
/* 04E8 */ lw     $t9, GOT_bzero($gp)
/* 04EC */ addiu  $a1, $zero, 0x318
/* 04F0 */ jalr   $t9
/* 04F4 */ nop
/* 04F8 */ lw     $t6, 0x0($s0)
/* 04FC */ lw     $gp, 0x28($sp)
/* 0500 */ or     $a0, $zero, $zero
/* 0504 */ sw     $s1, 0x24($t6)
/* 0508 */ lw     $t7, 0x0($s0)
/* 050C */ lw     $t6, GOT_data($gp)
/* 0510 */ sw     $s1, 0x28($t7)
/* 0514 */ lw     $t8, 0x0($s0)
/* 0518 */ sw     $s1, 0x2C($t8)
/* 051C */ lw     $t9, 0x0($s0)
/* 0520 */ sw     $s2, 0x14($t9)
/* 0524 */ lw     $t0, 0x0($s0)
/* 0528 */ sw     $s3, 0x18($t0)
/* 052C */ lw     $t1, 0x0($s0)
/* 0530 */ sw     $s1, 0x30($t1)
/* 0534 */ lw     $t2, 0x0($s0)
/* 0538 */ sw     $s1, 0x34($t2)
/* 053C */ lw     $t3, 0x0($s0)
/* 0540 */ sw     $s1, 0x38($t3)
/* 0544 */ lw     $t4, 0x0($s0)
/* 0548 */ sw     $s2, 0x1C($t4)
/* 054C */ lw     $t5, 0x0($s0)
/* 0550 */ sw     $s3, 0x20($t5)
/* 0554 */ lw     $t6, %lo(data_10)($t6)
/* 0558 */ beql   $t6, $zero, .L584
/* 055C */ addiu  $s0, $s0, 0x4
/* 0560 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0564 */ or     $a1, $zero, $zero
/* 0568 */ addiu  $a2, $zero, 0x9
/* 056C */ jalr   $t9
/* 0570 */ or     $a3, $zero, $zero
/* 0574 */ lw     $gp, 0x28($sp)
/* 0578 */ lw     $at, GOT_data($gp)
/* 057C */ sw     $zero, %lo(data_10)($at)
/* 0580 */ addiu  $s0, $s0, 0x4
.L584:
/* 0584 */ bnel   $s0, $s4, .L4C0
/* 0588 */ lw     $a0, 0x0($s0)
/* 058C */ lw     $ra, 0x2C($sp)
/* 0590 */ lw     $s0, 0x14($sp)
/* 0594 */ lw     $s1, 0x18($sp)
/* 0598 */ lw     $s2, 0x1C($sp)
/* 059C */ lw     $s3, 0x20($sp)
/* 05A0 */ lw     $s4, 0x24($sp)
/* 05A4 */ jr     $ra
/* 05A8 */ addiu  $sp, $sp, 0x30

# Per frame: blends the fog colour and range, by time of day and view.
# export 2
glabel newfogUpdate
/* 05AC */ lui    $gp, 0x0
/* 05B0 */ ori    $gp, $gp, 0x0
/* 05B4 */ nop
/* 05B8 */ addiu  $sp, $sp, -0x120
/* 05BC */ sdc1   $f30, 0x38($sp)
/* 05C0 */ sw     $fp, 0x68($sp)
/* 05C4 */ mtc1   $zero, $f30
/* 05C8 */ addiu  $fp, $sp, 0x9C
/* 05CC */ sw     $ra, 0x6C($sp)
/* 05D0 */ sw     $gp, 0x64($sp)
/* 05D4 */ sw     $s7, 0x60($sp)
/* 05D8 */ sw     $s6, 0x5C($sp)
/* 05DC */ sw     $s5, 0x58($sp)
/* 05E0 */ sw     $s4, 0x54($sp)
/* 05E4 */ sw     $s3, 0x50($sp)
/* 05E8 */ sw     $s2, 0x4C($sp)
/* 05EC */ sw     $s1, 0x48($sp)
/* 05F0 */ sw     $s0, 0x44($sp)
/* 05F4 */ sdc1   $f28, 0x30($sp)
/* 05F8 */ sdc1   $f26, 0x28($sp)
/* 05FC */ sdc1   $f24, 0x20($sp)
/* 0600 */ sdc1   $f22, 0x18($sp)
/* 0604 */ sdc1   $f20, 0x10($sp)
/* 0608 */ lw     $t7, GOT_data($gp)
/* 060C */ addiu  $t6, $sp, 0xCC
/* 0610 */ lw     $t4, GOT_data($gp)
/* 0614 */ addiu  $t7, $t7, %lo(data_14)
/* 0618 */ lw     $at, 0x0($t7)
/* 061C */ lw     $t2, 0x4($t7)
/* 0620 */ addiu  $t4, $t4, %lo(data_20)
/* 0624 */ sw     $at, 0x0($t6)
/* 0628 */ lw     $at, 0x8($t7)
/* 062C */ sw     $t2, 0x4($t6)
/* 0630 */ addiu  $t3, $sp, 0xBC
/* 0634 */ sw     $at, 0x8($t6)
/* 0638 */ lw     $at, 0x0($t4)
/* 063C */ lw     $t8, 0x4($t4)
/* 0640 */ lw     $t6, GOT_data($gp)
/* 0644 */ sw     $at, 0x0($t3)
/* 0648 */ lw     $at, 0x8($t4)
/* 064C */ sw     $t8, 0x4($t3)
/* 0650 */ addiu  $t6, $t6, %lo(data_2C)
/* 0654 */ sw     $at, 0x8($t3)
/* 0658 */ lw     $t9, GOT_lightGetAmbient($gp)
/* 065C */ swc1   $f30, 0xA0($sp)
/* 0660 */ lwr    $at, 0x2($t6)
/* 0664 */ mov.s  $f24, $f30
/* 0668 */ mov.s  $f26, $f30
/* 066C */ mov.s  $f28, $f30
/* 0670 */ mov.s  $f22, $f30
/* 0674 */ mov.s  $f20, $f30
/* 0678 */ addiu  $a0, $sp, 0x9B
/* 067C */ addiu  $a1, $sp, 0x9A
/* 0680 */ addiu  $a2, $sp, 0x99
/* 0684 */ jalr   $t9
/* 0688 */ swr    $at, 0x2($fp)
/* 068C */ lw     $gp, 0x64($sp)
/* 0690 */ lw     $t5, GOT_data($gp)
/* 0694 */ lbu    $t5, %lo(data_30)($t5)
/* 0698 */ beqz   $t5, .L730
/* 069C */ nop
/* 06A0 */ lw     $at, GOT_ro($gp)
/* 06A4 */ lw     $v0, GOT_bss($gp)
/* 06A8 */ lwc1   $f0, %lo(ro_0)($at)
/* 06AC */ lw     $at, GOT_ro($gp)
/* 06B0 */ addiu  $v0, $v0, %lo(bss_10)
/* 06B4 */ lwc1   $f2, %lo(ro_4)($at)
/* 06B8 */ lui    $at, 0x3F80
/* 06BC */ mtc1   $at, $f12
/* 06C0 */ lui    $at, 0xBF80
/* 06C4 */ mtc1   $at, $f14
/* 06C8 */ lw     $at, GOT_data($gp)
/* 06CC */ swc1   $f30, 0x4($v0)
/* 06D0 */ swc1   $f30, 0x0($v0)
/* 06D4 */ swc1   $f30, 0x10($v0)
/* 06D8 */ swc1   $f30, 0x20($v0)
/* 06DC */ swc1   $f30, 0x1C($v0)
/* 06E0 */ swc1   $f30, 0x28($v0)
/* 06E4 */ swc1   $f30, 0x34($v0)
/* 06E8 */ swc1   $f30, 0x30($v0)
/* 06EC */ swc1   $f30, 0x40($v0)
/* 06F0 */ swc1   $f30, 0x50($v0)
/* 06F4 */ swc1   $f30, 0x4C($v0)
/* 06F8 */ swc1   $f30, 0x58($v0)
/* 06FC */ swc1   $f0, 0xC($v0)
/* 0700 */ swc1   $f0, 0x2C($v0)
/* 0704 */ swc1   $f0, 0x24($v0)
/* 0708 */ swc1   $f0, 0x44($v0)
/* 070C */ swc1   $f2, 0x14($v0)
/* 0710 */ swc1   $f2, 0x3C($v0)
/* 0714 */ swc1   $f2, 0x54($v0)
/* 0718 */ swc1   $f2, 0x5C($v0)
/* 071C */ swc1   $f12, 0x8($v0)
/* 0720 */ swc1   $f12, 0x48($v0)
/* 0724 */ swc1   $f14, 0x18($v0)
/* 0728 */ swc1   $f14, 0x38($v0)
/* 072C */ sb     $zero, %lo(data_30)($at)
.L730:
/* 0730 */ lw     $t9, GOT_camGetView($gp)
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ lui    $at, 0xBF80
/* 0740 */ mtc1   $at, $f6
/* 0744 */ lui    $at, 0x3F80
/* 0748 */ mtc1   $zero, $f4
/* 074C */ mtc1   $at, $f8
/* 0750 */ lw     $gp, 0x64($sp)
/* 0754 */ swc1   $f30, 0xFC($sp)
/* 0758 */ swc1   $f30, 0xEC($sp)
/* 075C */ swc1   $f30, 0xF0($sp)
/* 0760 */ swc1   $f30, 0xF4($sp)
/* 0764 */ swc1   $f6, 0x100($sp)
/* 0768 */ swc1   $f4, 0xF8($sp)
/* 076C */ swc1   $f8, 0xE8($sp)
/* 0770 */ lh     $t3, 0x0($v0)
/* 0774 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0778 */ sh     $zero, 0xE4($sp)
/* 077C */ negu   $t4, $t3
/* 0780 */ sh     $t4, 0xE0($sp)
/* 0784 */ sh     $zero, 0xE2($sp)
/* 0788 */ addiu  $a0, $sp, 0xE0
/* 078C */ jalr   $t9
/* 0790 */ addiu  $a1, $sp, 0xF8
/* 0794 */ lw     $gp, 0x64($sp)
/* 0798 */ sw     $zero, 0x118($sp)
/* 079C */ ori    $s7, $zero, 0xFFFF
/* 07A0 */ lw     $s3, GOT_bss($gp)
/* 07A4 */ ori    $s6, $zero, 0x8000
/* 07A8 */ addiu  $s5, $zero, 0x2
/* 07AC */ addiu  $s4, $zero, -0x1
/* 07B0 */ addiu  $s3, $s3, %lo(bss_0)
.L7B4:
/* 07B4 */ lw     $a2, 0x0($s3)
/* 07B8 */ beql   $a2, $zero, .L11DC
/* 07BC */ lw     $t5, 0x118($sp)
/* 07C0 */ lb     $t8, 0x317($a2)
/* 07C4 */ beql   $t8, $zero, .L11DC
/* 07C8 */ lw     $t5, 0x118($sp)
/* 07CC */ lw     $at, GOT_data($gp)
/* 07D0 */ sb     $zero, %lo(data_0)($at)
/* 07D4 */ lw     $t2, 0x48($a2)
/* 07D8 */ beql   $t2, $zero, .L838
/* 07DC */ lw     $t9, 0x44($a2)
/* 07E0 */ lhu    $t7, 0x4($a2)
/* 07E4 */ lui    $at, 0x437F
/* 07E8 */ andi   $t6, $t7, 0x1
/* 07EC */ bnel   $t6, $zero, .L8AC
/* 07F0 */ lhu    $a3, 0x4($a2)
/* 07F4 */ mtc1   $at, $f0
/* 07F8 */ lwc1   $f10, 0x30C($a2)
/* 07FC */ lui    $at, 0x437F
/* 0800 */ mul.s  $f16, $f10, $f0
/* 0804 */ swc1   $f16, 0x310($a2)
/* 0808 */ lw     $a2, 0x0($s3)
/* 080C */ lwc1   $f18, 0x310($a2)
/* 0810 */ c.lt.s $f0, $f18
/* 0814 */ nop
/* 0818 */ bc1fl  .L8AC
/* 081C */ lhu    $a3, 0x4($a2)
/* 0820 */ mtc1   $at, $f4
/* 0824 */ nop
/* 0828 */ swc1   $f4, 0x310($a2)
/* 082C */ b      .L8A8
/* 0830 */ lw     $a2, 0x0($s3)
/* 0834 */ lw     $t9, 0x44($a2)
.L838:
/* 0838 */ lui    $at, 0x437F
/* 083C */ beql   $t9, $zero, .L8AC
/* 0840 */ lhu    $a3, 0x4($a2)
/* 0844 */ lwc1   $f6, 0x310($a2)
/* 0848 */ mtc1   $at, $f8
/* 084C */ nop
/* 0850 */ div.s  $f10, $f6, $f8
/* 0854 */ swc1   $f10, 0x30C($a2)
/* 0858 */ lw     $a2, 0x0($s3)
/* 085C */ lhu    $t5, 0x4($a2)
/* 0860 */ andi   $t3, $t5, 0x1
/* 0864 */ bnel   $t3, $zero, .L8AC
/* 0868 */ lhu    $a3, 0x4($a2)
/* 086C */ lw     $at, GOT_D_8008C958($gp)
/* 0870 */ lwc1   $f16, 0x58($a2)
/* 0874 */ lwc1   $f6, 0x310($a2)
/* 0878 */ lwc1   $f18, 0x0($at)
/* 087C */ mul.s  $f4, $f16, $f18
/* 0880 */ sub.s  $f8, $f6, $f4
/* 0884 */ swc1   $f8, 0x310($a2)
/* 0888 */ lw     $a2, 0x0($s3)
/* 088C */ lwc1   $f10, 0x310($a2)
/* 0890 */ c.lt.s $f10, $f30
/* 0894 */ nop
/* 0898 */ bc1fl  .L8AC
/* 089C */ lhu    $a3, 0x4($a2)
/* 08A0 */ swc1   $f30, 0x310($a2)
/* 08A4 */ lw     $a2, 0x0($s3)
.L8A8:
/* 08A8 */ lhu    $a3, 0x4($a2)
.L8AC:
/* 08AC */ andi   $t4, $a3, 0x100
/* 08B0 */ beql   $t4, $zero, .L8DC
/* 08B4 */ andi   $t8, $a3, 0x10
/* 08B8 */ lw     $t9, GOT_text($gp)
/* 08BC */ lw     $a0, 0x118($sp)
/* 08C0 */ addiu  $t9, $t9, %lo(newfogBlend)
/* 08C4 */ jalr   $t9
/* 08C8 */ nop
/* 08CC */ lw     $a2, 0x0($s3)
/* 08D0 */ lw     $gp, 0x64($sp)
/* 08D4 */ lhu    $a3, 0x4($a2)
/* 08D8 */ andi   $t8, $a3, 0x10
.L8DC:
/* 08DC */ beql   $t8, $zero, .L900
/* 08E0 */ lhu    $t2, 0x6($a2)
/* 08E4 */ lwc1   $f24, 0x70($a2)
/* 08E8 */ lwc1   $f26, 0x9C($a2)
/* 08EC */ lwc1   $f28, 0xC8($a2)
/* 08F0 */ lwc1   $f22, 0x1FC($a2)
/* 08F4 */ b      .LD04
/* 08F8 */ lwc1   $f20, 0x228($a2)
/* 08FC */ lhu    $t2, 0x6($a2)
.L900:
/* 0900 */ andi   $t7, $t2, 0x20
/* 0904 */ beqz   $t7, .LB7C
/* 0908 */ nop
/* 090C */ lw     $t6, GOT_gDLL_newday($gp)
/* 0910 */ addiu  $a0, $sp, 0xA0
/* 0914 */ lw     $t6, 0x0($t6)
/* 0918 */ lw     $t9, 0x0($t6)
/* 091C */ lw     $t9, 0x14($t9)  # gDLL_newday[4]
/* 0920 */ jalr   $t9
/* 0924 */ nop
/* 0928 */ lw     $gp, 0x64($sp)
/* 092C */ lwc1   $f16, 0xA0($sp)
/* 0930 */ or     $v0, $zero, $zero
/* 0934 */ lw     $at, GOT_ro($gp)
/* 0938 */ or     $a2, $zero, $zero
/* 093C */ lwc1   $f18, %lo(ro_8)($at)
/* 0940 */ lui    $at, 0x3F80
/* 0944 */ mtc1   $at, $f12
/* 0948 */ div.s  $f0, $f16, $f18
/* 094C */ lui    $at, 0x3E00
/* 0950 */ mtc1   $at, $f2
/* 0954 */ lui    $at, 0x3E80
/* 0958 */ c.lt.s $f0, $f30
/* 095C */ nop
/* 0960 */ bc1fl  .L970
/* 0964 */ c.lt.s $f12, $f0
/* 0968 */ mov.s  $f0, $f30
/* 096C */ c.lt.s $f12, $f0
.L970:
/* 0970 */ nop
/* 0974 */ bc1fl  .L984
/* 0978 */ c.le.s $f0, $f2
/* 097C */ mov.s  $f0, $f12
/* 0980 */ c.le.s $f0, $f2
.L984:
/* 0984 */ nop
/* 0988 */ bc1fl  .L99C
/* 098C */ mtc1   $at, $f6
/* 0990 */ b      .LAC0
/* 0994 */ div.s  $f20, $f0, $f2
/* 0998 */ mtc1   $at, $f6
.L99C:
/* 099C */ lui    $at, 0x3EC0
/* 09A0 */ c.le.s $f0, $f6
/* 09A4 */ nop
/* 09A8 */ bc1fl  .L9C4
/* 09AC */ mtc1   $at, $f8
/* 09B0 */ sub.s  $f4, $f0, $f2
/* 09B4 */ addiu  $v0, $zero, 0x1
/* 09B8 */ b      .LAC0
/* 09BC */ div.s  $f20, $f4, $f2
/* 09C0 */ mtc1   $at, $f8
.L9C4:
/* 09C4 */ lui    $at, 0x3F00
/* 09C8 */ c.le.s $f0, $f8
/* 09CC */ nop
/* 09D0 */ bc1fl  .L9F4
/* 09D4 */ mtc1   $at, $f18
/* 09D8 */ lui    $at, 0x3E80
/* 09DC */ mtc1   $at, $f10
/* 09E0 */ or     $v0, $s5, $zero
/* 09E4 */ sub.s  $f16, $f0, $f10
/* 09E8 */ b      .LAC0
/* 09EC */ div.s  $f20, $f16, $f2
/* 09F0 */ mtc1   $at, $f18
.L9F4:
/* 09F4 */ lui    $at, 0x3F20
/* 09F8 */ c.le.s $f0, $f18
/* 09FC */ nop
/* 0A00 */ bc1fl  .LA24
/* 0A04 */ mtc1   $at, $f8
/* 0A08 */ lui    $at, 0x3EC0
/* 0A0C */ mtc1   $at, $f6
/* 0A10 */ addiu  $v0, $zero, 0x3
/* 0A14 */ sub.s  $f4, $f0, $f6
/* 0A18 */ b      .LAC0
/* 0A1C */ div.s  $f20, $f4, $f2
/* 0A20 */ mtc1   $at, $f8
.LA24:
/* 0A24 */ lui    $at, 0x3F40
/* 0A28 */ c.le.s $f0, $f8
/* 0A2C */ nop
/* 0A30 */ bc1fl  .LA54
/* 0A34 */ mtc1   $at, $f18
/* 0A38 */ lui    $at, 0x3F00
/* 0A3C */ mtc1   $at, $f10
/* 0A40 */ addiu  $v0, $zero, 0x4
/* 0A44 */ sub.s  $f16, $f0, $f10
/* 0A48 */ b      .LAC0
/* 0A4C */ div.s  $f20, $f16, $f2
/* 0A50 */ mtc1   $at, $f18
.LA54:
/* 0A54 */ lui    $at, 0x3F60
/* 0A58 */ c.le.s $f0, $f18
/* 0A5C */ nop
/* 0A60 */ bc1fl  .LA84
/* 0A64 */ mtc1   $at, $f8
/* 0A68 */ lui    $at, 0x3F20
/* 0A6C */ mtc1   $at, $f6
/* 0A70 */ addiu  $v0, $zero, 0x5
/* 0A74 */ sub.s  $f4, $f0, $f6
/* 0A78 */ b      .LAC0
/* 0A7C */ div.s  $f20, $f4, $f2
/* 0A80 */ mtc1   $at, $f8
.LA84:
/* 0A84 */ lui    $at, 0x3F60
/* 0A88 */ c.le.s $f0, $f8
/* 0A8C */ nop
/* 0A90 */ bc1fl  .LAB4
/* 0A94 */ mtc1   $at, $f18
/* 0A98 */ lui    $at, 0x3F40
/* 0A9C */ mtc1   $at, $f10
/* 0AA0 */ addiu  $v0, $zero, 0x6
/* 0AA4 */ sub.s  $f16, $f0, $f10
/* 0AA8 */ b      .LAC0
/* 0AAC */ div.s  $f20, $f16, $f2
/* 0AB0 */ mtc1   $at, $f18
.LAB4:
/* 0AB4 */ addiu  $v0, $zero, 0x7
/* 0AB8 */ sub.s  $f6, $f0, $f18
/* 0ABC */ div.s  $f20, $f6, $f2
.LAC0:
/* 0AC0 */ lw     $t5, 0x0($s3)
/* 0AC4 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0AC8 */ sll    $s0, $v0, 2
/* 0ACC */ mfc1   $a1, $f20
/* 0AD0 */ addu   $a0, $t5, $s0
/* 0AD4 */ jalr   $t9
/* 0AD8 */ addiu  $a0, $a0, 0x70
/* 0ADC */ lw     $gp, 0x64($sp)
/* 0AE0 */ lw     $t3, 0x0($s3)
/* 0AE4 */ mfc1   $a1, $f20
/* 0AE8 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0AEC */ addu   $a0, $t3, $s0
/* 0AF0 */ mov.s  $f24, $f0
/* 0AF4 */ addiu  $a0, $a0, 0x9C
/* 0AF8 */ jalr   $t9
/* 0AFC */ or     $a2, $zero, $zero
/* 0B00 */ lw     $gp, 0x64($sp)
/* 0B04 */ lw     $t4, 0x0($s3)
/* 0B08 */ mfc1   $a1, $f20
/* 0B0C */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0B10 */ addu   $a0, $t4, $s0
/* 0B14 */ mov.s  $f26, $f0
/* 0B18 */ addiu  $a0, $a0, 0xC8
/* 0B1C */ jalr   $t9
/* 0B20 */ or     $a2, $zero, $zero
/* 0B24 */ lw     $gp, 0x64($sp)
/* 0B28 */ lw     $t8, 0x0($s3)
/* 0B2C */ mfc1   $a1, $f20
/* 0B30 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0B34 */ addu   $a0, $t8, $s0
/* 0B38 */ mov.s  $f28, $f0
/* 0B3C */ addiu  $a0, $a0, 0x1FC
/* 0B40 */ jalr   $t9
/* 0B44 */ or     $a2, $zero, $zero
/* 0B48 */ lw     $gp, 0x64($sp)
/* 0B4C */ lw     $t2, 0x0($s3)
/* 0B50 */ mfc1   $a1, $f20
/* 0B54 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0B58 */ addu   $a0, $t2, $s0
/* 0B5C */ mov.s  $f22, $f0
/* 0B60 */ addiu  $a0, $a0, 0x228
/* 0B64 */ jalr   $t9
/* 0B68 */ or     $a2, $zero, $zero
/* 0B6C */ lw     $gp, 0x64($sp)
/* 0B70 */ mov.s  $f20, $f0
/* 0B74 */ b      .LD04
/* 0B78 */ lw     $a2, 0x0($s3)
.LB7C:
/* 0B7C */ lw     $s2, GOT_bss($gp)
/* 0B80 */ or     $s0, $zero, $zero
/* 0B84 */ addiu  $s2, $s2, %lo(bss_10)
.LB88:
/* 0B88 */ lw     $t9, GOT_arctan2f($gp)
/* 0B8C */ lwc1   $f12, 0x0($s2)
/* 0B90 */ lwc1   $f14, 0x8($s2)
/* 0B94 */ jalr   $t9
/* 0B98 */ nop
/* 0B9C */ lw     $gp, 0x64($sp)
/* 0BA0 */ or     $s1, $v0, $zero
/* 0BA4 */ lwc1   $f12, 0xF8($sp)
/* 0BA8 */ lw     $t9, GOT_arctan2f($gp)
/* 0BAC */ lwc1   $f14, 0x100($sp)
/* 0BB0 */ jalr   $t9
/* 0BB4 */ nop
/* 0BB8 */ subu   $a0, $s1, $v0
/* 0BBC */ lw     $gp, 0x64($sp)
/* 0BC0 */ bgez   $a0, .LBD8
/* 0BC4 */ or     $v1, $a0, $zero
/* 0BC8 */ multu  $a0, $s4
/* 0BCC */ mflo   $v1
/* 0BD0 */ nop
/* 0BD4 */ nop
.LBD8:
/* 0BD8 */ slt    $at, $v1, $s6
/* 0BDC */ bnel   $at, $zero, .LBEC
/* 0BE0 */ mtc1   $v1, $f4
/* 0BE4 */ subu   $v1, $s7, $v1
/* 0BE8 */ mtc1   $v1, $f4
.LBEC:
/* 0BEC */ lw     $at, GOT_ro($gp)
/* 0BF0 */ lwc1   $f2, 0xBC($sp)
/* 0BF4 */ cvt.s.w $f8, $f4
/* 0BF8 */ lwc1   $f12, %lo(ro_C)($at)
/* 0BFC */ lui    $at, 0x3F40
/* 0C00 */ mtc1   $at, $f18
/* 0C04 */ lui    $at, 0x3E80
/* 0C08 */ mtc1   $at, $f4
/* 0C0C */ sub.s  $f10, $f12, $f8
/* 0C10 */ lwc1   $f8, 0xC0($sp)
/* 0C14 */ div.s  $f16, $f10, $f12
/* 0C18 */ lwc1   $f10, 0xC0($sp)
/* 0C1C */ sub.s  $f6, $f16, $f18
/* 0C20 */ div.s  $f0, $f6, $f4
/* 0C24 */ c.lt.s $f2, $f0
/* 0C28 */ nop
/* 0C2C */ bc1fl  .LC60
/* 0C30 */ c.lt.s $f10, $f0
/* 0C34 */ c.lt.s $f8, $f2
/* 0C38 */ nop
/* 0C3C */ bc1fl  .LC54
/* 0C40 */ sb     $s0, 0x9C($sp)
/* 0C44 */ lbu    $t7, 0x9C($sp)
/* 0C48 */ swc1   $f2, 0xC0($sp)
/* 0C4C */ sb     $t7, 0x9D($sp)
/* 0C50 */ sb     $s0, 0x9C($sp)
.LC54:
/* 0C54 */ b      .LC74
/* 0C58 */ swc1   $f0, 0xBC($sp)
/* 0C5C */ c.lt.s $f10, $f0
.LC60:
/* 0C60 */ nop
/* 0C64 */ bc1fl  .LC78
/* 0C68 */ addiu  $s0, $s0, 0x1
/* 0C6C */ swc1   $f0, 0xC0($sp)
/* 0C70 */ sb     $s0, 0x9D($sp)
.LC74:
/* 0C74 */ addiu  $s0, $s0, 0x1
.LC78:
/* 0C78 */ slti   $at, $s0, 0x8
/* 0C7C */ bnez   $at, .LB88
/* 0C80 */ addiu  $s2, $s2, 0xC
/* 0C84 */ or     $s0, $zero, $zero
/* 0C88 */ lw     $a2, 0x0($s3)
/* 0C8C */ addiu  $a0, $sp, 0xBC
.LC90:
/* 0C90 */ lwc1   $f0, 0x0($a0)
/* 0C94 */ addu   $t6, $fp, $s0
/* 0C98 */ c.lt.s $f30, $f0
/* 0C9C */ nop
/* 0CA0 */ bc1fl  .LCFC
/* 0CA4 */ addiu  $s0, $s0, 0x1
/* 0CA8 */ lbu    $v1, 0x0($t6)
/* 0CAC */ sll    $t9, $v1, 2
/* 0CB0 */ addu   $v0, $a2, $t9
/* 0CB4 */ lwc1   $f16, 0x70($v0)
/* 0CB8 */ lwc1   $f6, 0x9C($v0)
/* 0CBC */ lwc1   $f8, 0xC8($v0)
/* 0CC0 */ mul.s  $f18, $f16, $f0
/* 0CC4 */ sll    $t5, $v1, 2
/* 0CC8 */ addu   $t3, $a2, $t5
/* 0CCC */ mul.s  $f4, $f6, $f0
/* 0CD0 */ lwc1   $f16, 0x1FC($t3)
/* 0CD4 */ lwc1   $f6, 0x228($v0)
/* 0CD8 */ mul.s  $f10, $f8, $f0
/* 0CDC */ add.s  $f24, $f24, $f18
/* 0CE0 */ mul.s  $f18, $f16, $f0
/* 0CE4 */ add.s  $f26, $f26, $f4
/* 0CE8 */ mul.s  $f4, $f6, $f0
/* 0CEC */ add.s  $f28, $f28, $f10
/* 0CF0 */ add.s  $f22, $f22, $f18
/* 0CF4 */ add.s  $f20, $f20, $f4
/* 0CF8 */ addiu  $s0, $s0, 0x1
.LCFC:
/* 0CFC */ bne    $s0, $s5, .LC90
/* 0D00 */ addiu  $a0, $a0, 0x4
.LD04:
/* 0D04 */ lui    $at, 0x437F
/* 0D08 */ mtc1   $at, $f8
/* 0D0C */ lui    $at, 0x437F
/* 0D10 */ c.lt.s $f8, $f24
/* 0D14 */ nop
/* 0D18 */ bc1fl  .LD30
/* 0D1C */ c.lt.s $f24, $f30
/* 0D20 */ mtc1   $at, $f24
/* 0D24 */ b      .LD44
/* 0D28 */ lui    $at, 0x437F
/* 0D2C */ c.lt.s $f24, $f30
.LD30:
/* 0D30 */ nop
/* 0D34 */ bc1fl  .LD44
/* 0D38 */ lui    $at, 0x437F
/* 0D3C */ mov.s  $f24, $f30
/* 0D40 */ lui    $at, 0x437F
.LD44:
/* 0D44 */ mtc1   $at, $f10
/* 0D48 */ lui    $at, 0x437F
/* 0D4C */ c.lt.s $f10, $f26
/* 0D50 */ nop
/* 0D54 */ bc1fl  .LD6C
/* 0D58 */ c.lt.s $f26, $f30
/* 0D5C */ mtc1   $at, $f26
/* 0D60 */ b      .LD80
/* 0D64 */ lui    $at, 0x437F
/* 0D68 */ c.lt.s $f26, $f30
.LD6C:
/* 0D6C */ nop
/* 0D70 */ bc1fl  .LD80
/* 0D74 */ lui    $at, 0x437F
/* 0D78 */ mov.s  $f26, $f30
/* 0D7C */ lui    $at, 0x437F
.LD80:
/* 0D80 */ mtc1   $at, $f16
/* 0D84 */ lui    $at, 0x437F
/* 0D88 */ c.lt.s $f16, $f28
/* 0D8C */ nop
/* 0D90 */ bc1fl  .LDA8
/* 0D94 */ c.lt.s $f28, $f30
/* 0D98 */ mtc1   $at, $f28
/* 0D9C */ b      .LDBC
/* 0DA0 */ lhu    $t4, 0x6($a2)
/* 0DA4 */ c.lt.s $f28, $f30
.LDA8:
/* 0DA8 */ nop
/* 0DAC */ bc1fl  .LDBC
/* 0DB0 */ lhu    $t4, 0x6($a2)
/* 0DB4 */ mov.s  $f28, $f30
/* 0DB8 */ lhu    $t4, 0x6($a2)
.LDBC:
/* 0DBC */ andi   $t8, $t4, 0x40
/* 0DC0 */ beql   $t8, $zero, .LF94
/* 0DC4 */ lui    $at, 0x44FA
/* 0DC8 */ lb     $v0, 0x314($a2)
/* 0DCC */ addiu  $v1, $zero, 0x1
/* 0DD0 */ bne    $s4, $v0, .LE6C
/* 0DD4 */ nop
/* 0DD8 */ sub.s  $f0, $f20, $f22
/* 0DDC */ lui    $at, 0x4000
/* 0DE0 */ mtc1   $at, $f2
/* 0DE4 */ addiu  $t2, $zero, 0x1
/* 0DE8 */ neg.s  $f18, $f0
/* 0DEC */ div.s  $f8, $f0, $f2
/* 0DF0 */ sb     $t2, 0x314($a2)
/* 0DF4 */ lw     $t7, 0x0($s3)
/* 0DF8 */ swc1   $f30, 0x6C($t7)
/* 0DFC */ lw     $t9, GOT_mathRnd($gp)
/* 0E00 */ div.s  $f6, $f18, $f2
/* 0E04 */ trunc.w.s $f10, $f8
/* 0E08 */ mfc1   $a1, $f10
/* 0E0C */ trunc.w.s $f4, $f6
/* 0E10 */ mfc1   $a0, $f4
/* 0E14 */ jalr   $t9
/* 0E18 */ nop
/* 0E1C */ mtc1   $v0, $f16
/* 0E20 */ lw     $t5, 0x0($s3)
/* 0E24 */ lw     $gp, 0x64($sp)
/* 0E28 */ cvt.s.w $f18, $f16
/* 0E2C */ addiu  $a0, $zero, 0x1
/* 0E30 */ addiu  $a1, $zero, 0xA
/* 0E34 */ swc1   $f18, 0x68($t5)
/* 0E38 */ lw     $t9, GOT_mathRnd($gp)
/* 0E3C */ jalr   $t9
/* 0E40 */ nop
/* 0E44 */ lw     $gp, 0x64($sp)
/* 0E48 */ mtc1   $v0, $f6
/* 0E4C */ lw     $t3, 0x0($s3)
/* 0E50 */ lw     $at, GOT_ro($gp)
/* 0E54 */ cvt.s.w $f4, $f6
/* 0E58 */ lwc1   $f8, %lo(ro_10)($at)
/* 0E5C */ mul.s  $f10, $f4, $f8
/* 0E60 */ swc1   $f10, 0x64($t3)
/* 0E64 */ b      .LF90
/* 0E68 */ lw     $a2, 0x0($s3)
.LE6C:
/* 0E6C */ bnel   $v1, $v0, .LEBC
/* 0E70 */ lwc1   $f0, 0x6C($a2)
/* 0E74 */ lwc1   $f0, 0x6C($a2)
/* 0E78 */ lwc1   $f16, 0x64($a2)
/* 0E7C */ add.s  $f22, $f22, $f0
/* 0E80 */ add.s  $f18, $f0, $f16
/* 0E84 */ swc1   $f18, 0x6C($a2)
/* 0E88 */ lw     $a2, 0x0($s3)
/* 0E8C */ lwc1   $f6, 0x68($a2)
/* 0E90 */ lwc1   $f4, 0x6C($a2)
/* 0E94 */ c.lt.s $f6, $f4
/* 0E98 */ nop
/* 0E9C */ bc1fl  .LF94
/* 0EA0 */ lui    $at, 0x44FA
/* 0EA4 */ lb     $t4, 0x314($a2)
/* 0EA8 */ subu   $t8, $v1, $t4
/* 0EAC */ sb     $t8, 0x314($a2)
/* 0EB0 */ b      .LF90
/* 0EB4 */ lw     $a2, 0x0($s3)
/* 0EB8 */ lwc1   $f0, 0x6C($a2)
.LEBC:
/* 0EBC */ lwc1   $f8, 0x64($a2)
/* 0EC0 */ add.s  $f22, $f22, $f0
/* 0EC4 */ sub.s  $f10, $f0, $f8
/* 0EC8 */ swc1   $f10, 0x6C($a2)
/* 0ECC */ lw     $a2, 0x0($s3)
/* 0ED0 */ lwc1   $f16, 0x6C($a2)
/* 0ED4 */ c.lt.s $f16, $f30
/* 0ED8 */ nop
/* 0EDC */ bc1fl  .LF94
/* 0EE0 */ lui    $at, 0x44FA
/* 0EE4 */ sub.s  $f18, $f20, $f22
/* 0EE8 */ lb     $t2, 0x314($a2)
/* 0EEC */ trunc.w.s $f6, $f18
/* 0EF0 */ subu   $t7, $v1, $t2
/* 0EF4 */ sb     $t7, 0x314($a2)
/* 0EF8 */ lw     $t6, 0x0($s3)
/* 0EFC */ mfc1   $v0, $f6
/* 0F00 */ swc1   $f30, 0x6C($t6)
/* 0F04 */ sll    $t5, $v0, 16
/* 0F08 */ sra    $t3, $t5, 16
/* 0F0C */ negu   $a0, $t3
/* 0F10 */ lw     $t9, GOT_mathRnd($gp)
/* 0F14 */ or     $v0, $t3, $zero
/* 0F18 */ bgez   $a0, .LF28
/* 0F1C */ sra    $t4, $a0, 1
/* 0F20 */ addiu  $at, $a0, 0x1
/* 0F24 */ sra    $t4, $at, 1
.LF28:
/* 0F28 */ or     $a0, $t4, $zero
/* 0F2C */ bgez   $v0, .LF3C
/* 0F30 */ sra    $a1, $v0, 1
/* 0F34 */ addiu  $at, $v0, 0x1
/* 0F38 */ sra    $a1, $at, 1
.LF3C:
/* 0F3C */ jalr   $t9
/* 0F40 */ nop
/* 0F44 */ mtc1   $v0, $f4
/* 0F48 */ lw     $t8, 0x0($s3)
/* 0F4C */ lw     $gp, 0x64($sp)
/* 0F50 */ cvt.s.w $f8, $f4
/* 0F54 */ addiu  $a0, $zero, 0x1
/* 0F58 */ addiu  $a1, $zero, 0xA
/* 0F5C */ swc1   $f8, 0x68($t8)
/* 0F60 */ lw     $t9, GOT_mathRnd($gp)
/* 0F64 */ jalr   $t9
/* 0F68 */ nop
/* 0F6C */ lw     $gp, 0x64($sp)
/* 0F70 */ mtc1   $v0, $f10
/* 0F74 */ lw     $t2, 0x0($s3)
/* 0F78 */ lw     $at, GOT_ro($gp)
/* 0F7C */ cvt.s.w $f16, $f10
/* 0F80 */ lwc1   $f18, %lo(ro_14)($at)
/* 0F84 */ mul.s  $f6, $f16, $f18
/* 0F88 */ swc1   $f6, 0x64($t2)
/* 0F8C */ lw     $a2, 0x0($s3)
.LF90:
/* 0F90 */ lui    $at, 0x44FA
.LF94:
/* 0F94 */ mtc1   $at, $f4
/* 0F98 */ lhu    $a3, 0x4($a2)
/* 0F9C */ lui    $at, 0x42C8
/* 0FA0 */ c.lt.s $f4, $f20
/* 0FA4 */ lbu    $t5, 0x9B($sp)
/* 0FA8 */ lbu    $t3, 0x9A($sp)
/* 0FAC */ lbu    $t8, 0x99($sp)
/* 0FB0 */ bc1f   .LFC8
/* 0FB4 */ andi   $t1, $a3, 0x1
/* 0FB8 */ lui    $at, 0x44FA
/* 0FBC */ mtc1   $at, $f20
/* 0FC0 */ b      .LFEC
/* 0FC4 */ trunc.w.s $f10, $f20
.LFC8:
/* 0FC8 */ mtc1   $at, $f8
/* 0FCC */ lui    $at, 0x42C8
/* 0FD0 */ c.lt.s $f20, $f8
/* 0FD4 */ nop
/* 0FD8 */ bc1fl  .LFEC
/* 0FDC */ trunc.w.s $f10, $f20
/* 0FE0 */ mtc1   $at, $f20
/* 0FE4 */ nop
/* 0FE8 */ trunc.w.s $f10, $f20
.LFEC:
/* 0FEC */ addu   $t4, $t5, $t3
/* 0FF0 */ lui    $at, 0x42C8
/* 0FF4 */ c.lt.s $f20, $f22
/* 0FF8 */ mfc1   $t0, $f10
/* 0FFC */ addu   $t2, $t4, $t8
/* 1000 */ bc1fl  .L101C
/* 1004 */ mtc1   $at, $f18
/* 1008 */ lui    $at, 0x3F80
/* 100C */ mtc1   $at, $f16
/* 1010 */ b      .L1038
/* 1014 */ sub.s  $f22, $f20, $f16
/* 1018 */ mtc1   $at, $f18
.L101C:
/* 101C */ lui    $at, 0x42C8
/* 1020 */ c.lt.s $f22, $f18
/* 1024 */ nop
/* 1028 */ bc1fl  .L103C
/* 102C */ trunc.w.s $f6, $f22
/* 1030 */ mtc1   $at, $f22
/* 1034 */ nop
.L1038:
/* 1038 */ trunc.w.s $f6, $f22
.L103C:
/* 103C */ andi   $t9, $a3, 0x8
/* 1040 */ mfc1   $a1, $f6
/* 1044 */ bnel   $t9, $zero, .L107C
/* 1048 */ trunc.w.s $f16, $f24
/* 104C */ mtc1   $t2, $f4
/* 1050 */ lw     $at, GOT_ro($gp)
/* 1054 */ cvt.s.w $f8, $f4
/* 1058 */ lwc1   $f10, %lo(ro_18)($at)
/* 105C */ div.s  $f0, $f8, $f10
/* 1060 */ mul.s  $f24, $f24, $f0
/* 1064 */ nop
/* 1068 */ mul.s  $f26, $f26, $f0
/* 106C */ nop
/* 1070 */ mul.s  $f28, $f28, $f0
/* 1074 */ nop
/* 1078 */ trunc.w.s $f16, $f24
.L107C:
/* 107C */ trunc.w.s $f18, $f26
/* 1080 */ mfc1   $v0, $f16
/* 1084 */ trunc.w.s $f6, $f28
/* 1088 */ mfc1   $v1, $f18
/* 108C */ mfc1   $a0, $f6
/* 1090 */ beql   $t1, $zero, .L1110
/* 1094 */ andi   $t9, $a3, 0x4
/* 1098 */ sw     $v0, 0x24($a2)
/* 109C */ lw     $t5, 0x0($s3)
/* 10A0 */ addiu  $t6, $zero, 0xFF
/* 10A4 */ sw     $v1, 0x28($t5)
/* 10A8 */ lw     $t3, 0x0($s3)
/* 10AC */ sw     $a0, 0x2C($t3)
/* 10B0 */ lw     $t4, 0x0($s3)
/* 10B4 */ sw     $a1, 0x14($t4)
/* 10B8 */ lw     $t8, 0x0($s3)
/* 10BC */ sw     $t0, 0x18($t8)
/* 10C0 */ lw     $a2, 0x0($s3)
/* 10C4 */ lhu    $t2, 0x4($a2)
/* 10C8 */ andi   $t7, $t2, 0x80
/* 10CC */ bnel   $t7, $zero, .L11DC
/* 10D0 */ lw     $t5, 0x118($sp)
/* 10D4 */ sw     $t6, 0x30($a2)
/* 10D8 */ lw     $t5, 0x0($s3)
/* 10DC */ addiu  $t9, $zero, 0xFF
/* 10E0 */ addiu  $t3, $zero, 0xFF
/* 10E4 */ sw     $t9, 0x34($t5)
/* 10E8 */ lw     $t4, 0x0($s3)
/* 10EC */ addiu  $t8, $zero, 0x79E
/* 10F0 */ addiu  $t7, $zero, 0x7D5
/* 10F4 */ sw     $t3, 0x38($t4)
/* 10F8 */ lw     $t2, 0x0($s3)
/* 10FC */ sw     $t8, 0x1C($t2)
/* 1100 */ lw     $t6, 0x0($s3)
/* 1104 */ b      .L11D8
/* 1108 */ sw     $t7, 0x20($t6)
/* 110C */ andi   $t9, $a3, 0x4
.L1110:
/* 1110 */ beql   $t9, $zero, .L1190
/* 1114 */ sw     $v0, 0x24($a2)
/* 1118 */ sw     $v0, 0x30($a2)
/* 111C */ lw     $t5, 0x0($s3)
/* 1120 */ addiu  $t6, $zero, 0xFF
/* 1124 */ sw     $v1, 0x34($t5)
/* 1128 */ lw     $t3, 0x0($s3)
/* 112C */ sw     $a0, 0x38($t3)
/* 1130 */ lw     $t4, 0x0($s3)
/* 1134 */ sw     $a1, 0x1C($t4)
/* 1138 */ lw     $t8, 0x0($s3)
/* 113C */ sw     $t0, 0x20($t8)
/* 1140 */ lw     $a2, 0x0($s3)
/* 1144 */ lhu    $t2, 0x4($a2)
/* 1148 */ andi   $t7, $t2, 0x80
/* 114C */ bnel   $t7, $zero, .L11DC
/* 1150 */ lw     $t5, 0x118($sp)
/* 1154 */ sw     $t6, 0x24($a2)
/* 1158 */ lw     $t5, 0x0($s3)
/* 115C */ addiu  $t9, $zero, 0xFF
/* 1160 */ addiu  $t3, $zero, 0xFF
/* 1164 */ sw     $t9, 0x28($t5)
/* 1168 */ lw     $t4, 0x0($s3)
/* 116C */ addiu  $t8, $zero, 0x79E
/* 1170 */ addiu  $t7, $zero, 0x7D5
/* 1174 */ sw     $t3, 0x2C($t4)
/* 1178 */ lw     $t2, 0x0($s3)
/* 117C */ sw     $t8, 0x14($t2)
/* 1180 */ lw     $t6, 0x0($s3)
/* 1184 */ b      .L11D8
/* 1188 */ sw     $t7, 0x18($t6)
/* 118C */ sw     $v0, 0x24($a2)
.L1190:
/* 1190 */ lw     $t9, 0x0($s3)
/* 1194 */ sw     $v1, 0x28($t9)
/* 1198 */ lw     $t5, 0x0($s3)
/* 119C */ sw     $a0, 0x2C($t5)
/* 11A0 */ lw     $t3, 0x0($s3)
/* 11A4 */ sw     $a1, 0x14($t3)
/* 11A8 */ lw     $t4, 0x0($s3)
/* 11AC */ sw     $t0, 0x18($t4)
/* 11B0 */ lw     $t8, 0x0($s3)
/* 11B4 */ sw     $v0, 0x30($t8)
/* 11B8 */ lw     $t2, 0x0($s3)
/* 11BC */ sw     $v1, 0x34($t2)
/* 11C0 */ lw     $t7, 0x0($s3)
/* 11C4 */ sw     $a0, 0x38($t7)
/* 11C8 */ lw     $t6, 0x0($s3)
/* 11CC */ sw     $a1, 0x1C($t6)
/* 11D0 */ lw     $t9, 0x0($s3)
/* 11D4 */ sw     $t0, 0x20($t9)
.L11D8:
/* 11D8 */ lw     $t5, 0x118($sp)
.L11DC:
/* 11DC */ addiu  $s3, $s3, 0x4
/* 11E0 */ addiu  $t3, $t5, 0x1
/* 11E4 */ bne    $t3, $s5, .L7B4
/* 11E8 */ sw     $t3, 0x118($sp)
/* 11EC */ lw     $ra, 0x6C($sp)
/* 11F0 */ ldc1   $f20, 0x10($sp)
/* 11F4 */ ldc1   $f22, 0x18($sp)
/* 11F8 */ ldc1   $f24, 0x20($sp)
/* 11FC */ ldc1   $f26, 0x28($sp)
/* 1200 */ ldc1   $f28, 0x30($sp)
/* 1204 */ ldc1   $f30, 0x38($sp)
/* 1208 */ lw     $s0, 0x44($sp)
/* 120C */ lw     $s1, 0x48($sp)
/* 1210 */ lw     $s2, 0x4C($sp)
/* 1214 */ lw     $s3, 0x50($sp)
/* 1218 */ lw     $s4, 0x54($sp)
/* 121C */ lw     $s5, 0x58($sp)
/* 1220 */ lw     $s6, 0x5C($sp)
/* 1224 */ lw     $s7, 0x60($sp)
/* 1228 */ lw     $fp, 0x68($sp)
/* 122C */ jr     $ra
/* 1230 */ addiu  $sp, $sp, 0x120

# Fog for clouds and rain: near limit a little nearer, opacity 0x37.
# export 3
glabel newfogSetForSnow
/* 1234 */ lui    $gp, 0x0
/* 1238 */ ori    $gp, $gp, 0x0
/* 123C */ nop
/* 1240 */ lw     $t0, GOT_bss($gp)
/* 1244 */ addiu  $sp, $sp, -0x28
/* 1248 */ sw     $ra, 0x24($sp)
/* 124C */ sw     $gp, 0x20($sp)
/* 1250 */ sw     $a0, 0x28($sp)
/* 1254 */ addiu  $t0, $t0, %lo(bss_0)
/* 1258 */ lw     $v0, 0x0($t0)
/* 125C */ addiu  $t6, $zero, 0x2
/* 1260 */ addiu  $t7, $zero, 0x37
/* 1264 */ beql   $v0, $zero, .L1390
/* 1268 */ lw     $ra, 0x24($sp)
/* 126C */ lw     $at, GOT_bss($gp)
/* 1270 */ lw     $t9, GOT_dlSetFogColour($gp)
/* 1274 */ lw     $a0, 0x28($sp)
/* 1278 */ sb     $t6, %lo(bss_8)($at)
/* 127C */ lbu    $a3, 0x2F($v0)
/* 1280 */ lbu    $a2, 0x2B($v0)
/* 1284 */ lbu    $a1, 0x27($v0)
/* 1288 */ jalr   $t9
/* 128C */ sw     $t7, 0x10($sp)
/* 1290 */ lw     $gp, 0x20($sp)
/* 1294 */ lw     $a3, 0x28($sp)
/* 1298 */ lui    $t2, 0xDB08
/* 129C */ lw     $t0, GOT_bss($gp)
/* 12A0 */ addiu  $t0, $t0, %lo(bss_0)
/* 12A4 */ lw     $v0, 0x0($t0)
/* 12A8 */ lw     $v1, 0x14($v0)
/* 12AC */ lw     $a0, 0x18($v0)
/* 12B0 */ bnel   $v1, $a0, .L12D0
/* 12B4 */ slt    $at, $a0, $v1
/* 12B8 */ addiu  $t8, $v1, -0x14
/* 12BC */ sw     $t8, 0x14($v0)
/* 12C0 */ lw     $v0, 0x0($t0)
/* 12C4 */ lw     $v1, 0x14($v0)
/* 12C8 */ lw     $a0, 0x18($v0)
/* 12CC */ slt    $at, $a0, $v1
.L12D0:
/* 12D0 */ beql   $at, $zero, .L12E4
/* 12D4 */ lw     $a1, 0x0($a3)
/* 12D8 */ addiu  $t9, $a0, -0x14
/* 12DC */ sw     $t9, 0x14($v0)
/* 12E0 */ lw     $a1, 0x0($a3)
.L12E4:
/* 12E4 */ lui    $at, 0x1
/* 12E8 */ ori    $at, $at, 0xF400
/* 12EC */ addiu  $t1, $a1, 0x8
/* 12F0 */ sw     $t1, 0x0($a3)
/* 12F4 */ sw     $t2, 0x0($a1)
/* 12F8 */ lw     $v0, 0x0($t0)
/* 12FC */ lui    $t9, 0x1
/* 1300 */ ori    $t9, $t9, 0xF400
/* 1304 */ lw     $v1, 0x14($v0)
/* 1308 */ lw     $t3, 0x18($v0)
/* 130C */ or     $a0, $a1, $zero
/* 1310 */ negu   $t4, $v1
/* 1314 */ subu   $a2, $t3, $v1
/* 1318 */ sll    $t5, $t4, 8
/* 131C */ addu   $t6, $t5, $at
/* 1320 */ div    $zero, $t6, $a2
/* 1324 */ mflo   $t7
/* 1328 */ andi   $t8, $t7, 0xFFFF
/* 132C */ bnez   $a2, .L1338
/* 1330 */ nop
/* 1334 */ break  7
.L1338:
/* 1338 */ addiu  $at, $zero, -0x1
/* 133C */ bne    $a2, $at, .L1350
/* 1340 */ lui    $at, 0x8000
/* 1344 */ bne    $t6, $at, .L1350
/* 1348 */ nop
/* 134C */ break  6
.L1350:
/* 1350 */ div    $zero, $t9, $a2
/* 1354 */ mflo   $t1
/* 1358 */ andi   $t2, $t1, 0xFFFF
/* 135C */ sll    $t3, $t2, 16
/* 1360 */ or     $t4, $t8, $t3
/* 1364 */ sw     $t4, 0x4($a0)
/* 1368 */ bnez   $a2, .L1374
/* 136C */ nop
/* 1370 */ break  7
.L1374:
/* 1374 */ addiu  $at, $zero, -0x1
/* 1378 */ bne    $a2, $at, .L138C
/* 137C */ lui    $at, 0x8000
/* 1380 */ bne    $t9, $at, .L138C
/* 1384 */ nop
/* 1388 */ break  6
.L138C:
/* 138C */ lw     $ra, 0x24($sp)
.L1390:
/* 1390 */ addiu  $sp, $sp, 0x28
/* 1394 */ jr     $ra
/* 1398 */ nop

# returns 0
# export 4
glabel newfogReturnZeroExport4
/* 139C */ sw     $a0, 0x0($sp)
/* 13A0 */ or     $v0, $zero, $zero
/* 13A4 */ jr     $ra
/* 13A8 */ nop

# Colour that is mixed into the sky, stronger with near fog.
# export 5
glabel newfogSetSkyColour
/* 13AC */ lui    $gp, 0x0
/* 13B0 */ ori    $gp, $gp, 0x0
/* 13B4 */ nop
/* 13B8 */ addiu  $sp, $sp, -0x28
/* 13BC */ sw     $ra, 0x24($sp)
/* 13C0 */ sw     $gp, 0x20($sp)
/* 13C4 */ lw     $v0, GOT_bss($gp)
/* 13C8 */ lw     $v0, %lo(bss_0)($v0)
/* 13CC */ beql   $v0, $zero, .L14A4
/* 13D0 */ lw     $ra, 0x24($sp)
/* 13D4 */ lw     $t6, GOT_data($gp)
/* 13D8 */ addiu  $a1, $zero, 0xFF
/* 13DC */ lb     $t6, %lo(data_0)($t6)
/* 13E0 */ bnez   $t6, .L1488
/* 13E4 */ nop
/* 13E8 */ lhu    $t7, 0x4($v0)
/* 13EC */ andi   $t8, $t7, 0x1
/* 13F0 */ bnez   $t8, .L1488
/* 13F4 */ nop
/* 13F8 */ lw     $v1, 0x14($v0)
/* 13FC */ slti   $at, $v1, 0x352
/* 1400 */ beql   $at, $zero, .L1414
/* 1404 */ slti   $at, $v1, 0x3F3
/* 1408 */ b      .L1468
/* 140C */ addiu  $t0, $zero, 0xFF
/* 1410 */ slti   $at, $v1, 0x3F3
.L1414:
/* 1414 */ bnel   $at, $zero, .L1428
/* 1418 */ mtc1   $v1, $f4
/* 141C */ b      .L1468
/* 1420 */ or     $t0, $zero, $zero
/* 1424 */ mtc1   $v1, $f4
.L1428:
/* 1428 */ lui    $at, 0x437F
/* 142C */ mtc1   $at, $f2
/* 1430 */ cvt.s.w $f0, $f4
/* 1434 */ lw     $at, GOT_ro($gp)
/* 1438 */ lwc1   $f6, %lo(ro_1C)($at)
/* 143C */ lui    $at, 0x4348
/* 1440 */ mtc1   $at, $f10
/* 1444 */ sub.s  $f8, $f0, $f6
/* 1448 */ div.s  $f16, $f8, $f10
/* 144C */ mul.s  $f18, $f16, $f2
/* 1450 */ sub.s  $f4, $f2, $f18
/* 1454 */ trunc.w.s $f6, $f4
/* 1458 */ mfc1   $t0, $f6
/* 145C */ nop
/* 1460 */ sll    $t1, $t0, 16
/* 1464 */ sra    $t0, $t1, 16
.L1468:
/* 1468 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 146C */ lbu    $a1, 0x27($v0)
/* 1470 */ lbu    $a2, 0x2B($v0)
/* 1474 */ lbu    $a3, 0x2F($v0)
/* 1478 */ jalr   $t9
/* 147C */ sw     $t0, 0x10($sp)
/* 1480 */ b      .L14A0
/* 1484 */ lw     $gp, 0x20($sp)
.L1488:
/* 1488 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 148C */ addiu  $a2, $zero, 0xFF
/* 1490 */ addiu  $a3, $zero, 0xFF
/* 1494 */ jalr   $t9
/* 1498 */ sw     $zero, 0x10($sp)
/* 149C */ lw     $gp, 0x20($sp)
.L14A0:
/* 14A0 */ lw     $ra, 0x24($sp)
.L14A4:
/* 14A4 */ addiu  $sp, $sp, 0x28
/* 14A8 */ jr     $ra
/* 14AC */ nop

# Writes colour and range of the main fog to the display list.
# export 10
glabel newfogSetMain
/* 14B0 */ lui    $gp, 0x0
/* 14B4 */ ori    $gp, $gp, 0x0
/* 14B8 */ nop
/* 14BC */ lw     $t0, GOT_bss($gp)
/* 14C0 */ addiu  $sp, $sp, -0x28
/* 14C4 */ sw     $ra, 0x24($sp)
/* 14C8 */ sw     $gp, 0x20($sp)
/* 14CC */ sw     $a0, 0x28($sp)
/* 14D0 */ addiu  $t0, $t0, %lo(bss_0)
/* 14D4 */ lw     $v0, 0x0($t0)
/* 14D8 */ beql   $v0, $zero, .L15FC
/* 14DC */ lw     $ra, 0x24($sp)
/* 14E0 */ lw     $t1, GOT_bss($gp)
/* 14E4 */ addiu  $v1, $zero, 0x2
/* 14E8 */ addiu  $t7, $zero, 0xFF
/* 14EC */ addiu  $t1, $t1, %lo(bss_8)
/* 14F0 */ lb     $t6, 0x0($t1)
/* 14F4 */ beql   $v1, $t6, .L15FC
/* 14F8 */ lw     $ra, 0x24($sp)
/* 14FC */ sb     $v1, 0x0($t1)
/* 1500 */ lw     $t9, GOT_dlSetFogColour($gp)
/* 1504 */ lbu    $a3, 0x2F($v0)
/* 1508 */ lbu    $a2, 0x2B($v0)
/* 150C */ lbu    $a1, 0x27($v0)
/* 1510 */ sw     $t7, 0x10($sp)
/* 1514 */ jalr   $t9
/* 1518 */ lw     $a0, 0x28($sp)
/* 151C */ lw     $gp, 0x20($sp)
/* 1520 */ lw     $a3, 0x28($sp)
/* 1524 */ lui    $t3, 0xDB08
/* 1528 */ lw     $t0, GOT_bss($gp)
/* 152C */ addiu  $t0, $t0, %lo(bss_0)
/* 1530 */ lw     $v0, 0x0($t0)
/* 1534 */ lw     $v1, 0x14($v0)
/* 1538 */ lw     $t8, 0x18($v0)
/* 153C */ bnel   $v1, $t8, .L1550
/* 1540 */ lw     $a1, 0x0($a3)
/* 1544 */ addiu  $t9, $v1, -0x1
/* 1548 */ sw     $t9, 0x14($v0)
/* 154C */ lw     $a1, 0x0($a3)
.L1550:
/* 1550 */ lui    $at, 0x1
/* 1554 */ ori    $at, $at, 0xF400
/* 1558 */ addiu  $t2, $a1, 0x8
/* 155C */ sw     $t2, 0x0($a3)
/* 1560 */ sw     $t3, 0x0($a1)
/* 1564 */ lw     $v0, 0x0($t0)
/* 1568 */ lui    $t2, 0x1
/* 156C */ ori    $t2, $t2, 0xF400
/* 1570 */ lw     $v1, 0x14($v0)
/* 1574 */ lw     $t4, 0x18($v0)
/* 1578 */ or     $a0, $a1, $zero
/* 157C */ negu   $t5, $v1
/* 1580 */ subu   $a2, $t4, $v1
/* 1584 */ sll    $t6, $t5, 8
/* 1588 */ addu   $t7, $t6, $at
/* 158C */ div    $zero, $t7, $a2
/* 1590 */ mflo   $t8
/* 1594 */ andi   $t9, $t8, 0xFFFF
/* 1598 */ bnez   $a2, .L15A4
/* 159C */ nop
/* 15A0 */ break  7
.L15A4:
/* 15A4 */ addiu  $at, $zero, -0x1
/* 15A8 */ bne    $a2, $at, .L15BC
/* 15AC */ lui    $at, 0x8000
/* 15B0 */ bne    $t7, $at, .L15BC
/* 15B4 */ nop
/* 15B8 */ break  6
.L15BC:
/* 15BC */ div    $zero, $t2, $a2
/* 15C0 */ mflo   $t3
/* 15C4 */ andi   $t4, $t3, 0xFFFF
/* 15C8 */ sll    $t5, $t4, 16
/* 15CC */ or     $t6, $t9, $t5
/* 15D0 */ sw     $t6, 0x4($a0)
/* 15D4 */ bnez   $a2, .L15E0
/* 15D8 */ nop
/* 15DC */ break  7
.L15E0:
/* 15E0 */ addiu  $at, $zero, -0x1
/* 15E4 */ bne    $a2, $at, .L15F8
/* 15E8 */ lui    $at, 0x8000
/* 15EC */ bne    $t2, $at, .L15F8
/* 15F0 */ nop
/* 15F4 */ break  6
.L15F8:
/* 15F8 */ lw     $ra, 0x24($sp)
.L15FC:
/* 15FC */ addiu  $sp, $sp, 0x28
/* 1600 */ jr     $ra
/* 1604 */ nop

# Writes colour and range of the second fog to the display list.
# export 11
glabel newfogSetSecond
/* 1608 */ lui    $gp, 0x0
/* 160C */ ori    $gp, $gp, 0x0
/* 1610 */ nop
/* 1614 */ lw     $t0, GOT_bss($gp)
/* 1618 */ addiu  $sp, $sp, -0x28
/* 161C */ sw     $ra, 0x24($sp)
/* 1620 */ sw     $gp, 0x20($sp)
/* 1624 */ sw     $a0, 0x28($sp)
/* 1628 */ addiu  $t0, $t0, %lo(bss_0)
/* 162C */ lw     $t6, 0x0($t0)
/* 1630 */ beql   $t6, $zero, .L1758
/* 1634 */ lw     $ra, 0x24($sp)
/* 1638 */ lw     $t1, GOT_bss($gp)
/* 163C */ addiu  $v1, $zero, 0x1
/* 1640 */ addiu  $t8, $zero, 0xFF
/* 1644 */ addiu  $t1, $t1, %lo(bss_8)
/* 1648 */ lb     $t7, 0x0($t1)
/* 164C */ beql   $v1, $t7, .L1758
/* 1650 */ lw     $ra, 0x24($sp)
/* 1654 */ lw     $v0, 0x4($t0)
/* 1658 */ sb     $v1, 0x0($t1)
/* 165C */ lw     $t9, GOT_dlSetFogColour($gp)
/* 1660 */ lbu    $a3, 0x2F($v0)
/* 1664 */ lbu    $a2, 0x2B($v0)
/* 1668 */ lbu    $a1, 0x27($v0)
/* 166C */ sw     $t8, 0x10($sp)
/* 1670 */ jalr   $t9
/* 1674 */ lw     $a0, 0x28($sp)
/* 1678 */ lw     $gp, 0x20($sp)
/* 167C */ lw     $a3, 0x28($sp)
/* 1680 */ lui    $t4, 0xDB08
/* 1684 */ lw     $t0, GOT_bss($gp)
/* 1688 */ addiu  $t0, $t0, %lo(bss_0)
/* 168C */ lw     $v0, 0x4($t0)
/* 1690 */ lw     $v1, 0x14($v0)
/* 1694 */ lw     $t9, 0x18($v0)
/* 1698 */ bnel   $v1, $t9, .L16AC
/* 169C */ lw     $a1, 0x0($a3)
/* 16A0 */ addiu  $t2, $v1, -0x1
/* 16A4 */ sw     $t2, 0x14($v0)
/* 16A8 */ lw     $a1, 0x0($a3)
.L16AC:
/* 16AC */ lui    $at, 0x1
/* 16B0 */ ori    $at, $at, 0xF400
/* 16B4 */ addiu  $t3, $a1, 0x8
/* 16B8 */ sw     $t3, 0x0($a3)
/* 16BC */ sw     $t4, 0x0($a1)
/* 16C0 */ lw     $v0, 0x4($t0)
/* 16C4 */ lui    $t3, 0x1
/* 16C8 */ ori    $t3, $t3, 0xF400
/* 16CC */ lw     $v1, 0x14($v0)
/* 16D0 */ lw     $t5, 0x18($v0)
/* 16D4 */ or     $a0, $a1, $zero
/* 16D8 */ negu   $t6, $v1
/* 16DC */ subu   $a2, $t5, $v1
/* 16E0 */ sll    $t7, $t6, 8
/* 16E4 */ addu   $t8, $t7, $at
/* 16E8 */ div    $zero, $t8, $a2
/* 16EC */ mflo   $t9
/* 16F0 */ andi   $t2, $t9, 0xFFFF
/* 16F4 */ bnez   $a2, .L1700
/* 16F8 */ nop
/* 16FC */ break  7
.L1700:
/* 1700 */ addiu  $at, $zero, -0x1
/* 1704 */ bne    $a2, $at, .L1718
/* 1708 */ lui    $at, 0x8000
/* 170C */ bne    $t8, $at, .L1718
/* 1710 */ nop
/* 1714 */ break  6
.L1718:
/* 1718 */ div    $zero, $t3, $a2
/* 171C */ mflo   $t4
/* 1720 */ andi   $t5, $t4, 0xFFFF
/* 1724 */ sll    $t6, $t5, 16
/* 1728 */ or     $t7, $t2, $t6
/* 172C */ sw     $t7, 0x4($a0)
/* 1730 */ bnez   $a2, .L173C
/* 1734 */ nop
/* 1738 */ break  7
.L173C:
/* 173C */ addiu  $at, $zero, -0x1
/* 1740 */ bne    $a2, $at, .L1754
/* 1744 */ lui    $at, 0x8000
/* 1748 */ bne    $t3, $at, .L1754
/* 174C */ nop
/* 1750 */ break  6
.L1754:
/* 1754 */ lw     $ra, 0x24($sp)
.L1758:
/* 1758 */ addiu  $sp, $sp, 0x28
/* 175C */ jr     $ra
/* 1760 */ nop

# Mixes a quarter of the fog colour into a light colour.
# export 6
glabel newfogTintLight
/* 1764 */ lui    $gp, 0x0
/* 1768 */ ori    $gp, $gp, 0x0
/* 176C */ nop
/* 1770 */ addiu  $sp, $sp, -0x48
/* 1774 */ sw     $ra, 0x1C($sp)
/* 1778 */ sw     $gp, 0x18($sp)
/* 177C */ sw     $a0, 0x48($sp)
/* 1780 */ sw     $a1, 0x4C($sp)
/* 1784 */ sw     $a2, 0x50($sp)
/* 1788 */ lw     $v0, GOT_bss($gp)
/* 178C */ mtc1   $zero, $f4
/* 1790 */ lw     $v0, %lo(bss_0)($v0)
/* 1794 */ swc1   $f4, 0x2C($sp)
/* 1798 */ beql   $v0, $zero, .L18B4
/* 179C */ lw     $ra, 0x1C($sp)
/* 17A0 */ beqz   $v0, .L17B4
/* 17A4 */ lw     $t7, 0x48($sp)
/* 17A8 */ lb     $t6, 0x316($v0)
/* 17AC */ beql   $t6, $zero, .L18B4
/* 17B0 */ lw     $ra, 0x1C($sp)
.L17B4:
/* 17B4 */ lw     $t9, 0x50($sp)
/* 17B8 */ lw     $t8, 0x4C($sp)
/* 17BC */ lw     $v0, 0x0($t7)
/* 17C0 */ lw     $t0, 0x0($t9)
/* 17C4 */ lw     $t9, GOT_newfogGetColour($gp)
/* 17C8 */ lw     $v1, 0x0($t8)
/* 17CC */ addiu  $a0, $sp, 0x44
/* 17D0 */ addiu  $a1, $sp, 0x40
/* 17D4 */ addiu  $a2, $sp, 0x3C
/* 17D8 */ addiu  $a3, $sp, 0x2C
/* 17DC */ sw     $v0, 0x38($sp)
/* 17E0 */ sw     $t0, 0x30($sp)
/* 17E4 */ jalr   $t9
/* 17E8 */ sw     $v1, 0x34($sp)
/* 17EC */ lw     $v0, 0x38($sp)
/* 17F0 */ lw     $t1, 0x44($sp)
/* 17F4 */ lui    $at, 0x3E80
/* 17F8 */ mtc1   $at, $f0
/* 17FC */ lwc1   $f10, 0x2C($sp)
/* 1800 */ subu   $t2, $t1, $v0
/* 1804 */ mtc1   $t2, $f6
/* 1808 */ mul.s  $f16, $f0, $f10
/* 180C */ mtc1   $v0, $f4
/* 1810 */ lw     $t5, 0x48($sp)
/* 1814 */ lw     $v1, 0x34($sp)
/* 1818 */ lw     $t0, 0x30($sp)
/* 181C */ lw     $gp, 0x18($sp)
/* 1820 */ cvt.s.w $f8, $f6
/* 1824 */ cvt.s.w $f6, $f4
/* 1828 */ mul.s  $f18, $f8, $f16
/* 182C */ add.s  $f8, $f6, $f18
/* 1830 */ mul.s  $f18, $f0, $f10
/* 1834 */ trunc.w.s $f16, $f8
/* 1838 */ mfc1   $t4, $f16
/* 183C */ mtc1   $v1, $f16
/* 1840 */ sw     $t4, 0x0($t5)
/* 1844 */ lw     $t6, 0x40($sp)
/* 1848 */ lw     $t1, 0x4C($sp)
/* 184C */ subu   $t7, $t6, $v1
/* 1850 */ mtc1   $t7, $f4
/* 1854 */ nop
/* 1858 */ cvt.s.w $f6, $f4
/* 185C */ cvt.s.w $f4, $f16
/* 1860 */ mul.s  $f8, $f6, $f18
/* 1864 */ add.s  $f6, $f4, $f8
/* 1868 */ mul.s  $f8, $f0, $f10
/* 186C */ trunc.w.s $f18, $f6
/* 1870 */ mfc1   $t9, $f18
/* 1874 */ mtc1   $t0, $f18
/* 1878 */ sw     $t9, 0x0($t1)
/* 187C */ lw     $t2, 0x3C($sp)
/* 1880 */ lw     $t6, 0x50($sp)
/* 1884 */ subu   $t3, $t2, $t0
/* 1888 */ mtc1   $t3, $f16
/* 188C */ nop
/* 1890 */ cvt.s.w $f4, $f16
/* 1894 */ cvt.s.w $f16, $f18
/* 1898 */ mul.s  $f6, $f4, $f8
/* 189C */ add.s  $f10, $f16, $f6
/* 18A0 */ trunc.w.s $f4, $f10
/* 18A4 */ mfc1   $t5, $f4
/* 18A8 */ nop
/* 18AC */ sw     $t5, 0x0($t6)
/* 18B0 */ lw     $ra, 0x1C($sp)
.L18B4:
/* 18B4 */ addiu  $sp, $sp, 0x48
/* 18B8 */ jr     $ra
/* 18BC */ nop

# does nothing
# export 9
glabel newfogEmptyExport9
/* 18C0 */ jr     $ra
/* 18C4 */ nop

# 0 to 255 from the near limit of the fog.
# export 12
glabel newfogGetSkyOpacity
/* 18C8 */ lui    $gp, 0x0
/* 18CC */ ori    $gp, $gp, 0x0
/* 18D0 */ nop
/* 18D4 */ lw     $v0, GOT_bss($gp)
/* 18D8 */ lw     $v0, %lo(bss_0)($v0)
/* 18DC */ bnel   $v0, $zero, .L18F0
/* 18E0 */ lw     $v1, 0x14($v0)
/* 18E4 */ jr     $ra
/* 18E8 */ addiu  $v0, $zero, 0xFF
/* 18EC */ lw     $v1, 0x14($v0)
.L18F0:
/* 18F0 */ slti   $at, $v1, 0x3B6
/* 18F4 */ beql   $at, $zero, .L1908
/* 18F8 */ slti   $at, $v1, 0x4BB
/* 18FC */ b      .L1958
/* 1900 */ or     $a0, $zero, $zero
/* 1904 */ slti   $at, $v1, 0x4BB
.L1908:
/* 1908 */ bnel   $at, $zero, .L191C
/* 190C */ mtc1   $v1, $f4
/* 1910 */ b      .L1958
/* 1914 */ addiu  $a0, $zero, 0xFF
/* 1918 */ mtc1   $v1, $f4
.L191C:
/* 191C */ lw     $at, GOT_ro($gp)
/* 1920 */ cvt.s.w $f0, $f4
/* 1924 */ lwc1   $f6, %lo(ro_20)($at)
/* 1928 */ lui    $at, 0x4348
/* 192C */ mtc1   $at, $f10
/* 1930 */ lui    $at, 0x437F
/* 1934 */ mtc1   $at, $f18
/* 1938 */ sub.s  $f8, $f0, $f6
/* 193C */ div.s  $f16, $f8, $f10
/* 1940 */ mul.s  $f4, $f16, $f18
/* 1944 */ trunc.w.s $f6, $f4
/* 1948 */ mfc1   $a0, $f6
/* 194C */ nop
/* 1950 */ sll    $t7, $a0, 16
/* 1954 */ sra    $a0, $t7, 16
.L1958:
/* 1958 */ or     $v0, $a0, $zero
/* 195C */ jr     $ra
/* 1960 */ nop

# Steps all values of a fog record from the old to the new ones.
glabel newfogBlend
/* 1964 */ lui    $gp, 0x0
/* 1968 */ ori    $gp, $gp, 0x0
/* 196C */ nop
/* 1970 */ lui    $at, 0x3F80
/* 1974 */ mtc1   $at, $f2
/* 1978 */ nop
/* 197C */ lw     $t7, GOT_bss($gp)
/* 1980 */ sll    $t6, $a0, 2
/* 1984 */ or     $a0, $zero, $zero
/* 1988 */ addiu  $t7, $t7, %lo(bss_0)
/* 198C */ addu   $v1, $t6, $t7
/* 1990 */ lw     $a1, 0x0($v1)
/* 1994 */ lwc1   $f4, 0x304($a1)
/* 1998 */ c.le.s $f2, $f4
/* 199C */ nop
/* 19A0 */ bc1fl  .L1AD4
/* 19A4 */ lb     $t1, 0x315($a1)
/* 19A8 */ lhu    $t8, 0x4($a1)
/* 19AC */ mtc1   $zero, $f12
/* 19B0 */ andi   $t9, $t8, 0xFEFF
/* 19B4 */ sh     $t9, 0x4($a1)
/* 19B8 */ lw     $t0, 0x0($v1)
/* 19BC */ swc1   $f12, 0x308($t0)
/* 19C0 */ lw     $t1, 0x0($v1)
/* 19C4 */ swc1   $f12, 0x304($t1)
/* 19C8 */ lw     $t2, 0x0($v1)
/* 19CC */ swc1   $f2, 0x30C($t2)
/* 19D0 */ lw     $a1, 0x0($v1)
/* 19D4 */ lb     $t3, 0x316($a1)
/* 19D8 */ beqz   $t3, .L19F4
/* 19DC */ nop
/* 19E0 */ lhu    $t4, 0x6($a1)
/* 19E4 */ andi   $t5, $t4, 0x40
/* 19E8 */ bnez   $t5, .L19F4
/* 19EC */ nop
/* 19F0 */ sb     $zero, 0x316($a1)
.L19F4:
/* 19F4 */ lw     $t6, 0x0($v1)
/* 19F8 */ addu   $v0, $t6, $a0
/* 19FC */ lwc1   $f6, 0xF4($v0)
/* 1A00 */ addiu  $a0, $a0, 0x4
/* 1A04 */ slti   $at, $a0, 0x84
/* 1A08 */ bnez   $at, .L19F4
/* 1A0C */ swc1   $f6, 0x70($v0)
/* 1A10 */ lw     $a1, 0x0($v1)
/* 1A14 */ addiu  $a0, $zero, 0x8
/* 1A18 */ lwc1   $f8, 0x254($a1)
/* 1A1C */ swc1   $f8, 0x1FC($a1)
/* 1A20 */ lw     $a1, 0x0($v1)
/* 1A24 */ lwc1   $f10, 0x258($a1)
/* 1A28 */ swc1   $f10, 0x200($a1)
/* 1A2C */ addiu  $a1, $zero, 0x58
/* 1A30 */ addiu  $a1, $a1, -0x10
/* 1A34 */ beq    $a0, $a1, .L1A84
/* 1A38 */ lw     $t7, 0x0($v1)
.L1A3C:
/* 1A3C */ addu   $v0, $t7, $a0
/* 1A40 */ lwc1   $f18, 0x254($v0)
/* 1A44 */ swc1   $f18, 0x1FC($v0)
/* 1A48 */ lw     $t8, 0x0($v1)
/* 1A4C */ addu   $v0, $t8, $a0
/* 1A50 */ lwc1   $f18, 0x258($v0)
/* 1A54 */ swc1   $f18, 0x200($v0)
/* 1A58 */ lw     $t9, 0x0($v1)
/* 1A5C */ addu   $v0, $t9, $a0
/* 1A60 */ lwc1   $f18, 0x25C($v0)
/* 1A64 */ swc1   $f18, 0x204($v0)
/* 1A68 */ lw     $t0, 0x0($v1)
/* 1A6C */ addu   $v0, $t0, $a0
/* 1A70 */ lwc1   $f18, 0x260($v0)
/* 1A74 */ addiu  $a0, $a0, 0x10
/* 1A78 */ swc1   $f18, 0x208($v0)
/* 1A7C */ bne    $a0, $a1, .L1A3C
/* 1A80 */ lw     $t7, 0x0($v1)
.L1A84:
/* 1A84 */ addu   $v0, $t7, $a0
/* 1A88 */ lwc1   $f18, 0x254($v0)
/* 1A8C */ addiu  $a1, $a1, 0x10
/* 1A90 */ swc1   $f18, 0x1FC($v0)
/* 1A94 */ lw     $t8, 0x0($v1)
/* 1A98 */ addu   $v0, $t8, $a0
/* 1A9C */ lwc1   $f18, 0x258($v0)
/* 1AA0 */ swc1   $f18, 0x200($v0)
/* 1AA4 */ lw     $t9, 0x0($v1)
/* 1AA8 */ addu   $v0, $t9, $a0
/* 1AAC */ lwc1   $f18, 0x25C($v0)
/* 1AB0 */ swc1   $f18, 0x204($v0)
/* 1AB4 */ lw     $t0, 0x0($v1)
/* 1AB8 */ addu   $v0, $t0, $a0
/* 1ABC */ lwc1   $f18, 0x260($v0)
/* 1AC0 */ addiu  $a0, $a0, 0x10
/* 1AC4 */ swc1   $f18, 0x208($v0)
/* 1AC8 */ jr     $ra
/* 1ACC */ nop
/* 1AD0 */ lb     $t1, 0x315($a1)
.L1AD4:
/* 1AD4 */ beql   $t1, $zero, .L1C88
/* 1AD8 */ mtc1   $zero, $f12
/* 1ADC */ lw     $t2, 0x3C($a1)
/* 1AE0 */ lui    $at, 0x4120
/* 1AE4 */ mtc1   $at, $f16
/* 1AE8 */ mtc1   $t2, $f8
/* 1AEC */ lui    $at, 0x4270
/* 1AF0 */ mtc1   $at, $f4
/* 1AF4 */ cvt.s.w $f10, $f8
/* 1AF8 */ mtc1   $zero, $f12
/* 1AFC */ div.s  $f18, $f10, $f16
/* 1B00 */ mul.s  $f0, $f18, $f4
/* 1B04 */ c.eq.s $f0, $f12
/* 1B08 */ nop
/* 1B0C */ bc1fl  .L1B1C
/* 1B10 */ div.s  $f6, $f2, $f0
/* 1B14 */ mov.s  $f0, $f2
/* 1B18 */ div.s  $f6, $f2, $f0
.L1B1C:
/* 1B1C */ or     $a0, $zero, $zero
/* 1B20 */ swc1   $f6, 0x308($a1)
.L1B24:
/* 1B24 */ lw     $t3, 0x0($v1)
/* 1B28 */ addu   $v0, $t3, $a0
/* 1B2C */ lwc1   $f8, 0xF4($v0)
/* 1B30 */ lwc1   $f10, 0x70($v0)
/* 1B34 */ addiu  $a0, $a0, 0x4
/* 1B38 */ slti   $at, $a0, 0x84
/* 1B3C */ sub.s  $f16, $f8, $f10
/* 1B40 */ div.s  $f18, $f16, $f0
/* 1B44 */ bnez   $at, .L1B24
/* 1B48 */ swc1   $f18, 0x178($v0)
/* 1B4C */ lw     $a1, 0x0($v1)
/* 1B50 */ addiu  $a0, $zero, 0x8
/* 1B54 */ lwc1   $f4, 0x254($a1)
/* 1B58 */ lwc1   $f6, 0x1FC($a1)
/* 1B5C */ sub.s  $f8, $f4, $f6
/* 1B60 */ div.s  $f10, $f8, $f0
/* 1B64 */ swc1   $f10, 0x2AC($a1)
/* 1B68 */ lw     $a1, 0x0($v1)
/* 1B6C */ lwc1   $f16, 0x258($a1)
/* 1B70 */ lwc1   $f18, 0x200($a1)
/* 1B74 */ sub.s  $f4, $f16, $f18
/* 1B78 */ div.s  $f6, $f4, $f0
/* 1B7C */ swc1   $f6, 0x2B0($a1)
/* 1B80 */ addiu  $a1, $zero, 0x58
/* 1B84 */ addiu  $a1, $a1, -0x10
/* 1B88 */ beq    $a0, $a1, .L1C08
/* 1B8C */ lw     $t4, 0x0($v1)
.L1B90:
/* 1B90 */ addu   $v0, $t4, $a0
/* 1B94 */ lwc1   $f18, 0x254($v0)
/* 1B98 */ lwc1   $f16, 0x1FC($v0)
/* 1B9C */ sub.s  $f16, $f18, $f16
/* 1BA0 */ div.s  $f16, $f16, $f0
/* 1BA4 */ swc1   $f16, 0x2AC($v0)
/* 1BA8 */ lw     $t5, 0x0($v1)
/* 1BAC */ addu   $v0, $t5, $a0
/* 1BB0 */ lwc1   $f16, 0x258($v0)
/* 1BB4 */ lwc1   $f18, 0x200($v0)
/* 1BB8 */ sub.s  $f18, $f16, $f18
/* 1BBC */ div.s  $f18, $f18, $f0
/* 1BC0 */ swc1   $f18, 0x2B0($v0)
/* 1BC4 */ lw     $t6, 0x0($v1)
/* 1BC8 */ addu   $v0, $t6, $a0
/* 1BCC */ lwc1   $f18, 0x25C($v0)
/* 1BD0 */ lwc1   $f16, 0x204($v0)
/* 1BD4 */ sub.s  $f16, $f18, $f16
/* 1BD8 */ div.s  $f16, $f16, $f0
/* 1BDC */ swc1   $f16, 0x2B4($v0)
/* 1BE0 */ lw     $t7, 0x0($v1)
/* 1BE4 */ addu   $v0, $t7, $a0
/* 1BE8 */ lwc1   $f16, 0x260($v0)
/* 1BEC */ lwc1   $f18, 0x208($v0)
/* 1BF0 */ addiu  $a0, $a0, 0x10
/* 1BF4 */ sub.s  $f18, $f16, $f18
/* 1BF8 */ div.s  $f18, $f18, $f0
/* 1BFC */ swc1   $f18, 0x2B8($v0)
/* 1C00 */ bne    $a0, $a1, .L1B90
/* 1C04 */ lw     $t4, 0x0($v1)
.L1C08:
/* 1C08 */ addu   $v0, $t4, $a0
/* 1C0C */ lwc1   $f18, 0x254($v0)
/* 1C10 */ lwc1   $f16, 0x1FC($v0)
/* 1C14 */ addiu  $a1, $a1, 0x10
/* 1C18 */ sub.s  $f16, $f18, $f16
/* 1C1C */ div.s  $f16, $f16, $f0
/* 1C20 */ swc1   $f16, 0x2AC($v0)
/* 1C24 */ lw     $t5, 0x0($v1)
/* 1C28 */ addu   $v0, $t5, $a0
/* 1C2C */ lwc1   $f16, 0x258($v0)
/* 1C30 */ lwc1   $f18, 0x200($v0)
/* 1C34 */ sub.s  $f18, $f16, $f18
/* 1C38 */ div.s  $f18, $f18, $f0
/* 1C3C */ swc1   $f18, 0x2B0($v0)
/* 1C40 */ lw     $t6, 0x0($v1)
/* 1C44 */ addu   $v0, $t6, $a0
/* 1C48 */ lwc1   $f18, 0x25C($v0)
/* 1C4C */ lwc1   $f16, 0x204($v0)
/* 1C50 */ sub.s  $f16, $f18, $f16
/* 1C54 */ div.s  $f16, $f16, $f0
/* 1C58 */ swc1   $f16, 0x2B4($v0)
/* 1C5C */ lw     $t7, 0x0($v1)
/* 1C60 */ addu   $v0, $t7, $a0
/* 1C64 */ lwc1   $f16, 0x260($v0)
/* 1C68 */ lwc1   $f18, 0x208($v0)
/* 1C6C */ addiu  $a0, $a0, 0x10
/* 1C70 */ sub.s  $f18, $f16, $f18
/* 1C74 */ div.s  $f18, $f18, $f0
/* 1C78 */ swc1   $f18, 0x2B8($v0)
/* 1C7C */ lw     $t8, 0x0($v1)
/* 1C80 */ sb     $zero, 0x315($t8)
/* 1C84 */ mtc1   $zero, $f12
.L1C88:
/* 1C88 */ or     $a0, $zero, $zero
/* 1C8C */ lw     $a2, GOT_D_8008C958($gp)
.L1C90:
/* 1C90 */ lw     $t9, 0x0($v1)
/* 1C94 */ lwc1   $f6, 0x0($a2)
/* 1C98 */ addu   $v0, $t9, $a0
/* 1C9C */ lwc1   $f4, 0x178($v0)
/* 1CA0 */ lwc1   $f10, 0x70($v0)
/* 1CA4 */ addiu  $a0, $a0, 0x4
/* 1CA8 */ mul.s  $f8, $f4, $f6
/* 1CAC */ slti   $at, $a0, 0x84
/* 1CB0 */ add.s  $f16, $f10, $f8
/* 1CB4 */ bnez   $at, .L1C90
/* 1CB8 */ swc1   $f16, 0x70($v0)
/* 1CBC */ lw     $a1, 0x0($v1)
/* 1CC0 */ lwc1   $f4, 0x0($a2)
/* 1CC4 */ addiu  $a0, $zero, 0x8
/* 1CC8 */ lwc1   $f18, 0x2AC($a1)
/* 1CCC */ lwc1   $f10, 0x1FC($a1)
/* 1CD0 */ mul.s  $f6, $f18, $f4
/* 1CD4 */ add.s  $f8, $f10, $f6
/* 1CD8 */ swc1   $f8, 0x1FC($a1)
/* 1CDC */ lw     $a1, 0x0($v1)
/* 1CE0 */ lwc1   $f18, 0x0($a2)
/* 1CE4 */ lwc1   $f16, 0x2B0($a1)
/* 1CE8 */ lwc1   $f10, 0x200($a1)
/* 1CEC */ mul.s  $f4, $f16, $f18
/* 1CF0 */ add.s  $f6, $f10, $f4
/* 1CF4 */ swc1   $f6, 0x200($a1)
/* 1CF8 */ addiu  $a1, $zero, 0x58
/* 1CFC */ lw     $t0, 0x0($v1)
/* 1D00 */ lwc1   $f14, 0x0($a2)
/* 1D04 */ addiu  $a1, $a1, -0x10
/* 1D08 */ addu   $v0, $t0, $a0
/* 1D0C */ lwc1   $f8, 0x2AC($v0)
/* 1D10 */ lwc1   $f18, 0x1FC($v0)
/* 1D14 */ mul.s  $f16, $f8, $f14
/* 1D18 */ beql   $a0, $a1, .L1DB0
/* 1D1C */ add.s  $f14, $f18, $f16
/* 1D20 */ add.s  $f14, $f18, $f16
.L1D24:
/* 1D24 */ swc1   $f14, 0x1FC($v0)
/* 1D28 */ lw     $t1, 0x0($v1)
/* 1D2C */ lwc1   $f14, 0x0($a2)
/* 1D30 */ addu   $v0, $t1, $a0
/* 1D34 */ lwc1   $f10, 0x2B0($v0)
/* 1D38 */ lwc1   $f8, 0x200($v0)
/* 1D3C */ mul.s  $f14, $f10, $f14
/* 1D40 */ add.s  $f14, $f8, $f14
/* 1D44 */ swc1   $f14, 0x200($v0)
/* 1D48 */ lw     $t2, 0x0($v1)
/* 1D4C */ lwc1   $f14, 0x0($a2)
/* 1D50 */ addu   $v0, $t2, $a0
/* 1D54 */ lwc1   $f8, 0x2B4($v0)
/* 1D58 */ lwc1   $f10, 0x204($v0)
/* 1D5C */ mul.s  $f14, $f8, $f14
/* 1D60 */ add.s  $f14, $f10, $f14
/* 1D64 */ swc1   $f14, 0x204($v0)
/* 1D68 */ lw     $t3, 0x0($v1)
/* 1D6C */ lwc1   $f14, 0x0($a2)
/* 1D70 */ addu   $v0, $t3, $a0
/* 1D74 */ lwc1   $f10, 0x2B8($v0)
/* 1D78 */ lwc1   $f8, 0x208($v0)
/* 1D7C */ addiu  $a0, $a0, 0x10
/* 1D80 */ mul.s  $f14, $f10, $f14
/* 1D84 */ add.s  $f14, $f8, $f14
/* 1D88 */ swc1   $f14, 0x208($v0)
/* 1D8C */ lw     $t0, 0x0($v1)
/* 1D90 */ lwc1   $f14, 0x0($a2)
/* 1D94 */ addu   $v0, $t0, $a0
/* 1D98 */ lwc1   $f8, 0x2AC($v0)
/* 1D9C */ lwc1   $f18, 0x1FC($v0)
/* 1DA0 */ mul.s  $f16, $f8, $f14
/* 1DA4 */ bnel   $a0, $a1, .L1D24
/* 1DA8 */ add.s  $f14, $f18, $f16
/* 1DAC */ add.s  $f14, $f18, $f16
.L1DB0:
/* 1DB0 */ addiu  $a1, $a1, 0x10
/* 1DB4 */ swc1   $f14, 0x1FC($v0)
/* 1DB8 */ lw     $t1, 0x0($v1)
/* 1DBC */ lwc1   $f14, 0x0($a2)
/* 1DC0 */ addu   $v0, $t1, $a0
/* 1DC4 */ lwc1   $f10, 0x2B0($v0)
/* 1DC8 */ lwc1   $f8, 0x200($v0)
/* 1DCC */ mul.s  $f14, $f10, $f14
/* 1DD0 */ add.s  $f14, $f8, $f14
/* 1DD4 */ swc1   $f14, 0x200($v0)
/* 1DD8 */ lw     $t2, 0x0($v1)
/* 1DDC */ lwc1   $f14, 0x0($a2)
/* 1DE0 */ addu   $v0, $t2, $a0
/* 1DE4 */ lwc1   $f8, 0x2B4($v0)
/* 1DE8 */ lwc1   $f10, 0x204($v0)
/* 1DEC */ mul.s  $f14, $f8, $f14
/* 1DF0 */ add.s  $f14, $f10, $f14
/* 1DF4 */ swc1   $f14, 0x204($v0)
/* 1DF8 */ lw     $t3, 0x0($v1)
/* 1DFC */ lwc1   $f14, 0x0($a2)
/* 1E00 */ addu   $v0, $t3, $a0
/* 1E04 */ lwc1   $f10, 0x2B8($v0)
/* 1E08 */ lwc1   $f8, 0x208($v0)
/* 1E0C */ addiu  $a0, $a0, 0x10
/* 1E10 */ mul.s  $f14, $f10, $f14
/* 1E14 */ add.s  $f14, $f8, $f14
/* 1E18 */ swc1   $f14, 0x208($v0)
/* 1E1C */ lw     $a1, 0x0($v1)
/* 1E20 */ lwc1   $f18, 0x0($a2)
/* 1E24 */ lwc1   $f16, 0x308($a1)
/* 1E28 */ lwc1   $f10, 0x304($a1)
/* 1E2C */ mul.s  $f4, $f16, $f18
/* 1E30 */ add.s  $f6, $f10, $f4
/* 1E34 */ swc1   $f6, 0x304($a1)
/* 1E38 */ lw     $a1, 0x0($v1)
/* 1E3C */ lhu    $v0, 0x4($a1)
/* 1E40 */ andi   $a0, $v0, 0x1
/* 1E44 */ beqz   $a0, .L1EA8
/* 1E48 */ andi   $t5, $v0, 0x4
/* 1E4C */ lwc1   $f0, 0x310($a1)
/* 1E50 */ lui    $at, 0x437F
/* 1E54 */ c.lt.s $f12, $f0
/* 1E58 */ nop
/* 1E5C */ bc1f   .L1EA8
/* 1E60 */ nop
/* 1E64 */ mtc1   $at, $f2
/* 1E68 */ lwc1   $f8, 0x304($a1)
/* 1E6C */ mul.s  $f16, $f2, $f8
/* 1E70 */ sub.s  $f18, $f0, $f16
/* 1E74 */ swc1   $f18, 0x310($a1)
/* 1E78 */ lw     $a1, 0x0($v1)
/* 1E7C */ lwc1   $f10, 0x310($a1)
/* 1E80 */ c.lt.s $f10, $f12
/* 1E84 */ nop
/* 1E88 */ bc1fl  .L1F4C
/* 1E8C */ lwc1   $f8, 0x304($a1)
/* 1E90 */ lw     $at, GOT_data($gp)
/* 1E94 */ swc1   $f12, 0x310($a1)
/* 1E98 */ addiu  $t4, $zero, 0x1
/* 1E9C */ sb     $t4, %lo(data_0)($at)
/* 1EA0 */ b      .L1F48
/* 1EA4 */ lw     $a1, 0x0($v1)
.L1EA8:
/* 1EA8 */ beqz   $t5, .L1EF8
/* 1EAC */ lui    $at, 0x437F
/* 1EB0 */ mtc1   $at, $f2
/* 1EB4 */ lwc1   $f4, 0x310($a1)
/* 1EB8 */ c.lt.s $f4, $f2
/* 1EBC */ nop
/* 1EC0 */ bc1fl  .L1EFC
/* 1EC4 */ lui    $at, 0x437F
/* 1EC8 */ lwc1   $f6, 0x304($a1)
/* 1ECC */ mul.s  $f8, $f6, $f2
/* 1ED0 */ swc1   $f8, 0x310($a1)
/* 1ED4 */ lw     $a1, 0x0($v1)
/* 1ED8 */ lwc1   $f16, 0x310($a1)
/* 1EDC */ c.lt.s $f2, $f16
/* 1EE0 */ nop
/* 1EE4 */ bc1fl  .L1F4C
/* 1EE8 */ lwc1   $f8, 0x304($a1)
/* 1EEC */ swc1   $f2, 0x310($a1)
/* 1EF0 */ b      .L1F48
/* 1EF4 */ lw     $a1, 0x0($v1)
.L1EF8:
/* 1EF8 */ lui    $at, 0x437F
.L1EFC:
/* 1EFC */ mtc1   $at, $f2
/* 1F00 */ bnel   $a0, $zero, .L1F4C
/* 1F04 */ lwc1   $f8, 0x304($a1)
/* 1F08 */ lwc1   $f18, 0x310($a1)
/* 1F0C */ c.lt.s $f18, $f2
/* 1F10 */ nop
/* 1F14 */ bc1fl  .L1F4C
/* 1F18 */ lwc1   $f8, 0x304($a1)
/* 1F1C */ lwc1   $f10, 0x304($a1)
/* 1F20 */ mul.s  $f4, $f10, $f2
/* 1F24 */ swc1   $f4, 0x310($a1)
/* 1F28 */ lw     $a1, 0x0($v1)
/* 1F2C */ lwc1   $f6, 0x310($a1)
/* 1F30 */ c.lt.s $f2, $f6
/* 1F34 */ nop
/* 1F38 */ bc1fl  .L1F4C
/* 1F3C */ lwc1   $f8, 0x304($a1)
/* 1F40 */ swc1   $f2, 0x310($a1)
/* 1F44 */ lw     $a1, 0x0($v1)
.L1F48:
/* 1F48 */ lwc1   $f8, 0x304($a1)
.L1F4C:
/* 1F4C */ swc1   $f8, 0x30C($a1)
/* 1F50 */ jr     $ra
/* 1F54 */ nop

# Fills the target values of a fog record.
glabel newfogLoadRecord
/* 1F58 */ lui    $gp, 0x0
/* 1F5C */ ori    $gp, $gp, 0x0
/* 1F60 */ nop
/* 1F64 */ sw     $a1, 0x4($sp)
/* 1F68 */ lbu    $t6, 0x58($a0)
/* 1F6C */ andi   $t7, $t6, 0x80
/* 1F70 */ beql   $t7, $zero, .L1F84
/* 1F74 */ or     $v0, $zero, $zero
/* 1F78 */ b      .L1F84
/* 1F7C */ addiu  $v0, $zero, 0x1
/* 1F80 */ or     $v0, $zero, $zero
.L1F84:
/* 1F84 */ lw     $t9, GOT_bss($gp)
/* 1F88 */ sll    $t8, $v0, 2
/* 1F8C */ addiu  $a3, $zero, 0x1
/* 1F90 */ addiu  $t9, $t9, %lo(bss_0)
/* 1F94 */ addu   $v1, $t8, $t9
/* 1F98 */ lw     $t0, 0x0($v1)
/* 1F9C */ mtc1   $zero, $f0
/* 1FA0 */ or     $a2, $zero, $zero
/* 1FA4 */ sw     $zero, 0x0($t0)
/* 1FA8 */ lw     $t1, 0x0($v1)
/* 1FAC */ sb     $a3, 0x317($t1)
.L1FB0:
/* 1FB0 */ lw     $t2, 0x0($v1)
/* 1FB4 */ addu   $t3, $t2, $a2
/* 1FB8 */ addiu  $a2, $a2, 0x4
/* 1FBC */ slti   $at, $a2, 0x84
/* 1FC0 */ bnez   $at, .L1FB0
/* 1FC4 */ swc1   $f0, 0x178($t3)
/* 1FC8 */ or     $a2, $zero, $zero
.L1FCC:
/* 1FCC */ lw     $t4, 0x0($v1)
/* 1FD0 */ addu   $t5, $t4, $a2
/* 1FD4 */ addiu  $a2, $a2, 0x4
/* 1FD8 */ slti   $at, $a2, 0x84
/* 1FDC */ bnez   $at, .L1FCC
/* 1FE0 */ swc1   $f0, 0x70($t5)
/* 1FE4 */ or     $a2, $zero, $zero
.L1FE8:
/* 1FE8 */ lw     $t6, 0x0($v1)
/* 1FEC */ addu   $t7, $t6, $a2
/* 1FF0 */ addiu  $a2, $a2, 0x4
/* 1FF4 */ slti   $at, $a2, 0x58
/* 1FF8 */ bnez   $at, .L1FE8
/* 1FFC */ swc1   $f0, 0x2AC($t7)
/* 2000 */ lui    $at, 0x44C8
/* 2004 */ mtc1   $at, $f12
/* 2008 */ lui    $at, 0x44AF
/* 200C */ mtc1   $at, $f2
/* 2010 */ or     $a2, $zero, $zero
.L2014:
/* 2014 */ lw     $t8, 0x0($v1)
/* 2018 */ addu   $t9, $t8, $a2
/* 201C */ swc1   $f2, 0x1FC($t9)
/* 2020 */ lw     $t0, 0x0($v1)
/* 2024 */ addu   $t1, $t0, $a2
/* 2028 */ addiu  $a2, $a2, 0x4
/* 202C */ slti   $at, $a2, 0x2C
/* 2030 */ bnez   $at, .L2014
/* 2034 */ swc1   $f12, 0x228($t1)
/* 2038 */ lw     $v0, GOT_data($gp)
/* 203C */ lw     $a1, GOT_data($gp)
/* 2040 */ or     $a2, $zero, $zero
/* 2044 */ addiu  $v0, $v0, %lo(data_4)
/* 2048 */ addiu  $a1, $a1, %lo(data_C+3)
.L204C:
/* 204C */ lbu    $t2, 0x0($v0)
/* 2050 */ lui    $at, 0x4F80
/* 2054 */ addu   $t3, $a0, $t2
/* 2058 */ lbu    $t4, 0xC($t3)
/* 205C */ mtc1   $t4, $f4
/* 2060 */ bgez   $t4, .L2074
/* 2064 */ cvt.s.w $f6, $f4
/* 2068 */ mtc1   $at, $f8
/* 206C */ nop
/* 2070 */ add.s  $f6, $f6, $f8
.L2074:
/* 2074 */ lw     $t5, 0x0($v1)
/* 2078 */ lui    $at, 0x4F80
/* 207C */ addu   $t6, $t5, $a2
/* 2080 */ swc1   $f6, 0xF4($t6)
/* 2084 */ lbu    $t7, 0x0($v0)
/* 2088 */ addu   $t8, $a0, $t7
/* 208C */ lbu    $t9, 0x14($t8)
/* 2090 */ mtc1   $t9, $f10
/* 2094 */ bgez   $t9, .L20A8
/* 2098 */ cvt.s.w $f16, $f10
/* 209C */ mtc1   $at, $f18
/* 20A0 */ nop
/* 20A4 */ add.s  $f16, $f16, $f18
.L20A8:
/* 20A8 */ lw     $t0, 0x0($v1)
/* 20AC */ lui    $at, 0x4F80
/* 20B0 */ addu   $t1, $t0, $a2
/* 20B4 */ swc1   $f16, 0x120($t1)
/* 20B8 */ lbu    $t2, 0x0($v0)
/* 20BC */ addu   $t3, $a0, $t2
/* 20C0 */ lbu    $t4, 0x1C($t3)
/* 20C4 */ mtc1   $t4, $f4
/* 20C8 */ bgez   $t4, .L20DC
/* 20CC */ cvt.s.w $f8, $f4
/* 20D0 */ mtc1   $at, $f6
/* 20D4 */ nop
/* 20D8 */ add.s  $f8, $f8, $f6
.L20DC:
/* 20DC */ lw     $t5, 0x0($v1)
/* 20E0 */ lui    $at, 0x4F80
/* 20E4 */ addu   $t6, $t5, $a2
/* 20E8 */ swc1   $f8, 0x14C($t6)
/* 20EC */ lbu    $t7, 0x0($v0)
/* 20F0 */ sll    $t8, $t7, 1
/* 20F4 */ addu   $t9, $a0, $t8
/* 20F8 */ lhu    $t0, 0x3E($t9)
/* 20FC */ mtc1   $t0, $f10
/* 2100 */ bgez   $t0, .L2114
/* 2104 */ cvt.s.w $f18, $f10
/* 2108 */ mtc1   $at, $f16
/* 210C */ nop
/* 2110 */ add.s  $f18, $f18, $f16
.L2114:
/* 2114 */ lw     $t1, 0x0($v1)
/* 2118 */ lui    $at, 0x4F80
/* 211C */ addu   $t2, $t1, $a2
/* 2120 */ swc1   $f18, 0x254($t2)
/* 2124 */ lbu    $t3, 0x0($v0)
/* 2128 */ sll    $t4, $t3, 1
/* 212C */ addu   $t5, $a0, $t4
/* 2130 */ lhu    $t6, 0x2E($t5)
/* 2134 */ mtc1   $t6, $f4
/* 2138 */ bgez   $t6, .L214C
/* 213C */ cvt.s.w $f6, $f4
/* 2140 */ mtc1   $at, $f8
/* 2144 */ nop
/* 2148 */ add.s  $f6, $f6, $f8
.L214C:
/* 214C */ lw     $t7, 0x0($v1)
/* 2150 */ addiu  $v0, $v0, 0x1
/* 2154 */ addu   $t8, $t7, $a2
/* 2158 */ addiu  $a2, $a2, 0x4
/* 215C */ bne    $v0, $a1, .L204C
/* 2160 */ swc1   $f6, 0x280($t8)
/* 2164 */ lbu    $t9, 0x58($a0)
/* 2168 */ lw     $t0, 0x0($v1)
/* 216C */ addiu  $t5, $zero, -0x1
/* 2170 */ addiu  $t8, $zero, 0x1
/* 2174 */ sh     $t9, 0x4($t0)
/* 2178 */ lw     $t2, 0x0($v1)
/* 217C */ lbu    $t1, 0x59($a0)
/* 2180 */ sh     $t1, 0x6($t2)
/* 2184 */ lw     $t3, 0x0($v1)
/* 2188 */ swc1   $f0, 0x64($t3)
/* 218C */ lw     $t4, 0x0($v1)
/* 2190 */ swc1   $f0, 0x68($t4)
/* 2194 */ lw     $t6, 0x0($v1)
/* 2198 */ sb     $t5, 0x314($t6)
/* 219C */ lw     $t7, 0x0($v1)
/* 21A0 */ swc1   $f0, 0x6C($t7)
/* 21A4 */ lhu    $v0, 0x2A($a0)
/* 21A8 */ addiu  $t7, $zero, 0x1
/* 21AC */ bnez   $v0, .L21BC
/* 21B0 */ nop
/* 21B4 */ sh     $t8, 0x2A($a0)
/* 21B8 */ andi   $v0, $t8, 0xFFFF
.L21BC:
/* 21BC */ beql   $v0, $zero, .L221C
/* 21C0 */ lw     $t5, 0x0($v1)
/* 21C4 */ lw     $t9, 0x0($v1)
/* 21C8 */ lui    $at, 0x3F80
/* 21CC */ mtc1   $at, $f2
/* 21D0 */ sw     $v0, 0x3C($t9)
/* 21D4 */ lw     $t0, 0x0($v1)
/* 21D8 */ lui    $at, 0x4F80
/* 21DC */ sw     $a3, 0x48($t0)
/* 21E0 */ lw     $t2, 0x0($v1)
/* 21E4 */ lhu    $t1, 0x2E($a0)
/* 21E8 */ sw     $t1, 0x8($t2)
/* 21EC */ lhu    $t3, 0x2A($a0)
/* 21F0 */ mtc1   $t3, $f10
/* 21F4 */ bgez   $t3, .L2208
/* 21F8 */ cvt.s.w $f16, $f10
/* 21FC */ mtc1   $at, $f18
/* 2200 */ nop
/* 2204 */ add.s  $f16, $f16, $f18
.L2208:
/* 2208 */ div.s  $f4, $f2, $f16
/* 220C */ lw     $t4, 0x0($v1)
/* 2210 */ b      .L2230
/* 2214 */ swc1   $f4, 0x5C($t4)
/* 2218 */ lw     $t5, 0x0($v1)
.L221C:
/* 221C */ lui    $at, 0x3F80
/* 2220 */ mtc1   $at, $f2
/* 2224 */ sw     $zero, 0x3C($t5)
/* 2228 */ lw     $t6, 0x0($v1)
/* 222C */ swc1   $f2, 0x5C($t6)
.L2230:
/* 2230 */ lhu    $v0, 0x2C($a0)
/* 2234 */ bnez   $v0, .L2244
/* 2238 */ nop
/* 223C */ sh     $t7, 0x2C($a0)
/* 2240 */ andi   $v0, $t7, 0xFFFF
.L2244:
/* 2244 */ beql   $v0, $zero, .L22E0
/* 2248 */ lw     $t5, 0x0($v1)
/* 224C */ lw     $t8, 0x0($v1)
/* 2250 */ lui    $at, 0x4F80
/* 2254 */ sw     $v0, 0x40($t8)
/* 2258 */ lhu    $t9, 0x2C($a0)
/* 225C */ mtc1   $t9, $f8
/* 2260 */ bgez   $t9, .L2274
/* 2264 */ cvt.s.w $f6, $f8
/* 2268 */ mtc1   $at, $f10
/* 226C */ nop
/* 2270 */ add.s  $f6, $f6, $f10
.L2274:
/* 2274 */ lui    $at, 0x4120
/* 2278 */ mtc1   $at, $f18
/* 227C */ lui    $at, 0x4270
/* 2280 */ mtc1   $at, $f4
/* 2284 */ div.s  $f16, $f6, $f18
/* 2288 */ lui    $at, 0x437F
/* 228C */ mtc1   $at, $f8
/* 2290 */ lw     $t0, 0x0($v1)
/* 2294 */ addiu  $t1, $zero, 0x5DC
/* 2298 */ lui    $at, 0x4F80
/* 229C */ mul.s  $f0, $f16, $f4
/* 22A0 */ div.s  $f10, $f8, $f0
/* 22A4 */ swc1   $f10, 0x58($t0)
/* 22A8 */ lw     $t2, 0x0($v1)
/* 22AC */ sw     $t1, 0xC($t2)
/* 22B0 */ lhu    $t3, 0x2C($a0)
/* 22B4 */ mtc1   $t3, $f6
/* 22B8 */ bgez   $t3, .L22CC
/* 22BC */ cvt.s.w $f18, $f6
/* 22C0 */ mtc1   $at, $f16
/* 22C4 */ nop
/* 22C8 */ add.s  $f18, $f18, $f16
.L22CC:
/* 22CC */ div.s  $f4, $f2, $f18
/* 22D0 */ lw     $t4, 0x0($v1)
/* 22D4 */ b      .L22EC
/* 22D8 */ swc1   $f4, 0x60($t4)
/* 22DC */ lw     $t5, 0x0($v1)
.L22E0:
/* 22E0 */ sw     $zero, 0x40($t5)
/* 22E4 */ lw     $t6, 0x0($v1)
/* 22E8 */ swc1   $f2, 0x60($t6)
.L22EC:
/* 22EC */ lw     $t7, 0x0($v1)
/* 22F0 */ sw     $zero, 0x44($t7)
/* 22F4 */ jr     $ra
/* 22F8 */ nop

# Colour of the main fog and how far it is blended in.
# export 7
glabel newfogGetColour
/* 22FC */ lui    $gp, 0x0
/* 2300 */ ori    $gp, $gp, 0x0
/* 2304 */ nop
/* 2308 */ lw     $v1, GOT_bss($gp)
/* 230C */ addiu  $v1, $v1, %lo(bss_0)
/* 2310 */ lw     $v0, 0x0($v1)
/* 2314 */ beqz   $v0, .L2348
/* 2318 */ nop
/* 231C */ lw     $t6, 0x24($v0)
/* 2320 */ sw     $t6, 0x0($a0)
/* 2324 */ lw     $t7, 0x0($v1)
/* 2328 */ lw     $t8, 0x28($t7)
/* 232C */ sw     $t8, 0x0($a1)
/* 2330 */ lw     $t9, 0x0($v1)
/* 2334 */ lw     $t0, 0x2C($t9)
/* 2338 */ sw     $t0, 0x0($a2)
/* 233C */ lw     $t1, 0x0($v1)
/* 2340 */ lwc1   $f4, 0x30C($t1)
/* 2344 */ swc1   $f4, 0x0($a3)
.L2348:
/* 2348 */ jr     $ra
/* 234C */ nop

# Near and far limit of the main fog.
# export 8
glabel newfogGetRange
/* 2350 */ lui    $gp, 0x0
/* 2354 */ ori    $gp, $gp, 0x0
/* 2358 */ nop
/* 235C */ lw     $v1, GOT_bss($gp)
/* 2360 */ addiu  $v1, $v1, %lo(bss_0)
/* 2364 */ lw     $v0, 0x0($v1)
/* 2368 */ beqz   $v0, .L2384
/* 236C */ nop
/* 2370 */ lw     $t6, 0x14($v0)
/* 2374 */ sw     $t6, 0x0($a0)
/* 2378 */ lw     $t7, 0x0($v1)
/* 237C */ lw     $t8, 0x18($t7)
/* 2380 */ sw     $t8, 0x0($a1)
.L2384:
/* 2384 */ jr     $ra
/* 2388 */ nop
/* 238C */ nop

dll_rodata
ro_0:
    .word 0xBF34FDF4  # -0.707f
ro_4:
    .word 0x3F34FDF4  # 0.707f
ro_8:
    .word 0x47A8C000  # 86400f
ro_C:
    .word 0x46FFFE00  # 32767f
ro_10:
    .word 0x3D4CCCCD  # 0.05f
ro_14:
    .word 0x3D4CCCCD  # 0.05f
ro_18:
    .word 0x443F4000  # 765f
ro_1C:
    .word 0x44548000  # 850f
ro_20:
    .word 0x446D8000  # 950f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x01000000
data_4:
    .word 0x00000102
    .word 0x03040506
data_C:
    .word 0x07000000
data_10:
    .word 0x00000001
data_14:
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
data_20:
    .word 0xC47A0000  # -1000f
    .word 0xC47A0000  # -1000f
    .word 0xC47A0000  # -1000f
data_2C:
    .word 0x00000000
data_30:
    .word 0x01000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x8
bss_10: .space 0x60
