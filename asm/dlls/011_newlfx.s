# DLL 11 (id 0xB): newlfx (light effects: "newlfx.c")
# text 0x2320, rodata 0xD0, data 0x20, bss 0x200
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   newlfx_ctor
dll_dtor   newlfx_dtor
dll_export newlfxStart  # 0
dll_export newlfxReset  # 1
dll_export newlfxUpdate  # 2
dll_export newlfxGetList  # 3
dll_export newlfxGetNearestDistance  # 4
dll_export newlfxGetPulse  # 5
dll_export newlfxSetRange  # 6
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import mmFree, 0x14
got_import D_80092C3C, 0x18
got_import D_800B1860, 0x1C
got_import D_800B1845, 0x20
got_import D_800B1858, 0x24
got_import D_80090CA0, 0x28
got_import D_8008C958, 0x2C
got_import D_80091651, 0x30
got_import mathRnd, 0x34
got_import sqrtf, 0x38
got_import D_8008C950, 0x3C
got_import D_800BB198, 0x40
got_import coss, 0x44
got_import vec3fRotate, 0x48
got_import D_80092A70, 0x4C
got_import D_80092A74, 0x50
got_import func_80060B20, 0x54
got_import mmAlloc, 0x58
got_import lightMakeRamp2, 0x5C
got_import D_80090CA8, 0x60
dll_gp_relocs
    .word newlfxStart
    .word newlfxReset
    .word newlfxUpdate
    .word newlfxGetList
    .word newlfxGetNearestDistance
    .word newlfxGetPulse
    .word newlfxSetRange
    .word newlfxUpdateLights
    .word newlfxCreate
    .word newlfxAllocColour
    .word newlfxFind
    .word newlfxFree
dll_data_relocs
dll_got_end

dll_text

glabel newlfx_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel newlfx_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Starts, changes or ends a light effect by its record.
# export 0
glabel newlfxStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ sw     $s0, 0x20($sp)
/* 0030 */ or     $s0, $a0, $zero
/* 0034 */ or     $s1, $a2, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $a1, 0x3C($sp)
/* 0044 */ sw     $a3, 0x44($sp)
/* 0048 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 004C */ addiu  $v1, $zero, -0x1
/* 0050 */ sw     $v1, 0x34($sp)
/* 0054 */ lw     $t6, 0x0($t6)
/* 0058 */ lw     $t7, 0x0($t6)
/* 005C */ lw     $t9, 0x98($t7)  # gDLL_gameplay[37]
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $gp, 0x28($sp)
/* 006C */ lw     $v1, 0x34($sp)
/* 0070 */ lw     $t0, 0x3C($sp)
/* 0074 */ beqz   $s1, .L370
/* 0078 */ sw     $v0, 0x30($sp)
/* 007C */ lhu    $a0, 0x10($s1)
/* 0080 */ ori    $at, $zero, 0xFFFE
/* 0084 */ beql   $a0, $at, .LAC
/* 0088 */ addiu  $at, $zero, -0x1
/* 008C */ lw     $t9, GOT_text($gp)
/* 0090 */ addiu  $t9, $t9, %lo(newlfxFind)
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x28($sp)
/* 00A0 */ lw     $t0, 0x3C($sp)
/* 00A4 */ or     $v1, $v0, $zero
/* 00A8 */ addiu  $at, $zero, -0x1
.LAC:
/* 00AC */ bnel   $v1, $at, .L2C0
/* 00B0 */ lbu    $v0, 0x12($s1)
/* 00B4 */ lbu    $v0, 0x12($s1)
/* 00B8 */ andi   $t8, $v0, 0x2
/* 00BC */ bnez   $t8, .L370
/* 00C0 */ andi   $t1, $v0, 0x1
/* 00C4 */ beqz   $t1, .L370
/* 00C8 */ andi   $v1, $v0, 0x40
/* 00CC */ bnel   $v1, $zero, .L150
/* 00D0 */ lhu    $t2, 0x10($s1)
/* 00D4 */ lw     $t2, 0x50($s0)
/* 00D8 */ or     $a0, $s1, $zero
/* 00DC */ lbu    $t3, 0x87($t2)
/* 00E0 */ andi   $t4, $t3, 0x10
/* 00E4 */ beql   $t4, $zero, .L150
/* 00E8 */ lhu    $t2, 0x10($s1)
/* 00EC */ lw     $v0, GOT_data($gp)
/* 00F0 */ addiu  $v0, $v0, %lo(data_18)
/* 00F4 */ lbu    $t5, 0x0($v0)
/* 00F8 */ addiu  $t6, $t5, 0xB
/* 00FC */ sh     $t6, 0x10($s1)
/* 0100 */ lbu    $t7, 0x0($v0)
/* 0104 */ addiu  $t9, $t7, 0x1
/* 0108 */ andi   $t8, $t9, 0xFF
/* 010C */ slti   $at, $t8, 0x10
/* 0110 */ bnez   $at, .L11C
/* 0114 */ sb     $t9, 0x0($v0)
/* 0118 */ sb     $zero, 0x0($v0)
.L11C:
/* 011C */ lhu    $t1, 0x10($s1)
/* 0120 */ lw     $t9, GOT_text($gp)
/* 0124 */ lw     $a1, 0xC($s0)
/* 0128 */ lw     $a2, 0x10($s0)
/* 012C */ lw     $a3, 0x14($s0)
/* 0130 */ sb     $t1, 0xD6($s0)
/* 0134 */ addiu  $t9, $t9, %lo(newlfxCreate)
/* 0138 */ sw     $s0, 0x14($sp)
/* 013C */ jalr   $t9
/* 0140 */ sw     $t0, 0x10($sp)
/* 0144 */ b      .L370
/* 0148 */ lw     $gp, 0x28($sp)
/* 014C */ lhu    $t2, 0x10($s1)
.L150:
/* 0150 */ ori    $at, $zero, 0xFFFE
/* 0154 */ lw     $v0, 0x4C($sp)
/* 0158 */ bne    $t2, $at, .L204
/* 015C */ nop
/* 0160 */ lw     $v0, GOT_data($gp)
/* 0164 */ or     $a0, $s1, $zero
/* 0168 */ addiu  $v0, $v0, %lo(data_18)
/* 016C */ lbu    $t3, 0x0($v0)
/* 0170 */ addiu  $t4, $t3, 0xB
/* 0174 */ sh     $t4, 0x10($s1)
/* 0178 */ lbu    $t5, 0x0($v0)
/* 017C */ addiu  $t6, $t5, 0x1
/* 0180 */ andi   $t7, $t6, 0xFF
/* 0184 */ slti   $at, $t7, 0x10
/* 0188 */ bnez   $at, .L194
/* 018C */ sb     $t6, 0x0($v0)
/* 0190 */ sb     $zero, 0x0($v0)
.L194:
/* 0194 */ lbu    $t9, 0x12($s1)
/* 0198 */ lw     $v0, 0x4C($sp)
/* 019C */ andi   $t8, $t9, 0x40
/* 01A0 */ bnez   $t8, .L1D8
/* 01A4 */ nop
/* 01A8 */ lhu    $t1, 0x10($s1)
/* 01AC */ lw     $t9, GOT_text($gp)
/* 01B0 */ lw     $a1, 0xC($s0)
/* 01B4 */ lw     $a2, 0x10($s0)
/* 01B8 */ lw     $a3, 0x14($s0)
/* 01BC */ sb     $t1, 0xD6($s0)
/* 01C0 */ addiu  $t9, $t9, %lo(newlfxCreate)
/* 01C4 */ sw     $s0, 0x14($sp)
/* 01C8 */ jalr   $t9
/* 01CC */ sw     $t0, 0x10($sp)
/* 01D0 */ b      .L370
/* 01D4 */ lw     $gp, 0x28($sp)
.L1D8:
/* 01D8 */ lw     $t9, GOT_text($gp)
/* 01DC */ lw     $a1, 0xC($v0)
/* 01E0 */ lw     $a2, 0x10($v0)
/* 01E4 */ lw     $a3, 0x14($v0)
/* 01E8 */ addiu  $t9, $t9, %lo(newlfxCreate)
/* 01EC */ sw     $s0, 0x14($sp)
/* 01F0 */ sw     $t0, 0x10($sp)
/* 01F4 */ jalr   $t9
/* 01F8 */ or     $a0, $s1, $zero
/* 01FC */ b      .L370
/* 0200 */ lw     $gp, 0x28($sp)
.L204:
/* 0204 */ beql   $v0, $zero, .L240
/* 0208 */ lw     $t2, 0x30($s0)
/* 020C */ beqz   $v1, .L23C
/* 0210 */ or     $a0, $s1, $zero
/* 0214 */ lw     $t9, GOT_text($gp)
/* 0218 */ lw     $a1, 0xC($v0)
/* 021C */ lw     $a2, 0x10($v0)
/* 0220 */ lw     $a3, 0x14($v0)
/* 0224 */ addiu  $t9, $t9, %lo(newlfxCreate)
/* 0228 */ sw     $s0, 0x14($sp)
/* 022C */ jalr   $t9
/* 0230 */ sw     $t0, 0x10($sp)
/* 0234 */ b      .L370
/* 0238 */ lw     $gp, 0x28($sp)
.L23C:
/* 023C */ lw     $t2, 0x30($s0)
.L240:
/* 0240 */ or     $a0, $s1, $zero
/* 0244 */ beqz   $t2, .L278
/* 0248 */ nop
/* 024C */ lw     $t9, GOT_text($gp)
/* 0250 */ lw     $a1, 0xC($s0)
/* 0254 */ lw     $a2, 0x10($s0)
/* 0258 */ lw     $a3, 0x14($s0)
/* 025C */ addiu  $t9, $t9, %lo(newlfxCreate)
/* 0260 */ sw     $s0, 0x14($sp)
/* 0264 */ sw     $t0, 0x10($sp)
/* 0268 */ jalr   $t9
/* 026C */ or     $a0, $s1, $zero
/* 0270 */ b      .L29C
/* 0274 */ lw     $gp, 0x28($sp)
.L278:
/* 0278 */ lw     $t9, GOT_text($gp)
/* 027C */ lw     $a1, 0x18($s0)
/* 0280 */ lw     $a2, 0x1C($s0)
/* 0284 */ lw     $a3, 0x20($s0)
/* 0288 */ addiu  $t9, $t9, %lo(newlfxCreate)
/* 028C */ sw     $s0, 0x14($sp)
/* 0290 */ jalr   $t9
/* 0294 */ sw     $t0, 0x10($sp)
/* 0298 */ lw     $gp, 0x28($sp)
.L29C:
/* 029C */ lbu    $t3, 0x1B($s1)
/* 02A0 */ bnel   $t3, $zero, .L374
/* 02A4 */ lw     $ra, 0x2C($sp)
/* 02A8 */ lhu    $t4, 0xE($s1)
/* 02AC */ lw     $t6, 0x30($sp)
/* 02B0 */ addiu  $t5, $t4, -0x1
/* 02B4 */ b      .L370
/* 02B8 */ sh     $t5, 0xE($t6)
/* 02BC */ lbu    $v0, 0x12($s1)
.L2C0:
/* 02C0 */ andi   $t7, $v0, 0x1
/* 02C4 */ beqz   $t7, .L334
/* 02C8 */ andi   $t8, $v0, 0x2
/* 02CC */ lbu    $t9, 0x13($s1)
/* 02D0 */ andi   $t8, $t9, 0x8
/* 02D4 */ beql   $t8, $zero, .L374
/* 02D8 */ lw     $ra, 0x2C($sp)
/* 02DC */ lh     $t3, 0x4($s1)
/* 02E0 */ lw     $t2, GOT_bss($gp)
/* 02E4 */ sll    $t1, $v1, 2
/* 02E8 */ mtc1   $t3, $f4
/* 02EC */ addiu  $t2, $t2, %lo(bss_0)
/* 02F0 */ addu   $v0, $t1, $t2
/* 02F4 */ cvt.s.w $f6, $f4
/* 02F8 */ lw     $t4, 0x0($v0)
/* 02FC */ swc1   $f6, 0x54($t4)
/* 0300 */ lh     $t5, 0x6($s1)
/* 0304 */ lw     $t6, 0x0($v0)
/* 0308 */ mtc1   $t5, $f8
/* 030C */ nop
/* 0310 */ cvt.s.w $f10, $f8
/* 0314 */ swc1   $f10, 0x58($t6)
/* 0318 */ lh     $t7, 0x8($s1)
/* 031C */ lw     $t9, 0x0($v0)
/* 0320 */ mtc1   $t7, $f16
/* 0324 */ nop
/* 0328 */ cvt.s.w $f18, $f16
/* 032C */ b      .L370
/* 0330 */ swc1   $f18, 0x5C($t9)
.L334:
/* 0334 */ beql   $t8, $zero, .L374
/* 0338 */ lw     $ra, 0x2C($sp)
/* 033C */ lw     $t9, GOT_text($gp)
/* 0340 */ lhu    $a0, 0x10($s1)
/* 0344 */ addiu  $t9, $t9, %lo(newlfxFree)
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lbu    $t1, 0x1B($s1)
/* 0354 */ lw     $gp, 0x28($sp)
/* 0358 */ bnel   $t1, $zero, .L374
/* 035C */ lw     $ra, 0x2C($sp)
/* 0360 */ lhu    $t2, 0xE($s1)
/* 0364 */ lw     $t4, 0x30($sp)
/* 0368 */ addiu  $t3, $t2, -0x1
/* 036C */ sh     $t3, 0xE($t4)
.L370:
/* 0370 */ lw     $ra, 0x2C($sp)
.L374:
/* 0374 */ lw     $s0, 0x20($sp)
/* 0378 */ lw     $s1, 0x24($sp)
/* 037C */ jr     $ra
/* 0380 */ addiu  $sp, $sp, 0x38

# Frees all 30 lights.
# export 1
glabel newlfxReset
/* 0384 */ lui    $gp, 0x0
/* 0388 */ ori    $gp, $gp, 0x0
/* 038C */ nop
/* 0390 */ addiu  $sp, $sp, -0x28
/* 0394 */ sw     $ra, 0x24($sp)
/* 0398 */ sw     $gp, 0x20($sp)
/* 039C */ sw     $s1, 0x1C($sp)
/* 03A0 */ sw     $s0, 0x18($sp)
/* 03A4 */ lw     $s0, GOT_bss($gp)
/* 03A8 */ lw     $s1, GOT_bss($gp)
/* 03AC */ addiu  $s0, $s0, %lo(bss_0)
/* 03B0 */ addiu  $s1, $s1, %lo(bss_78)
/* 03B4 */ lw     $a0, 0x0($s0)
.L3B8:
/* 03B8 */ beql   $a0, $zero, .L3D8
/* 03BC */ addiu  $s0, $s0, 0x4
/* 03C0 */ lw     $t9, GOT_mmFree($gp)
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x20($sp)
/* 03D0 */ sw     $zero, 0x0($s0)
/* 03D4 */ addiu  $s0, $s0, 0x4
.L3D8:
/* 03D8 */ sltu   $at, $s0, $s1
/* 03DC */ bnel   $at, $zero, .L3B8
/* 03E0 */ lw     $a0, 0x0($s0)
/* 03E4 */ lw     $v0, GOT_data($gp)
/* 03E8 */ lw     $v1, GOT_data($gp)
/* 03EC */ addiu  $v0, $v0, %lo(data_C)
/* 03F0 */ addiu  $v1, $v1, %lo(data_10)
.L3F4:
/* 03F4 */ addiu  $v0, $v0, 0x1
/* 03F8 */ sltu   $at, $v0, $v1
/* 03FC */ bnez   $at, .L3F4
/* 0400 */ sb     $zero, -0x1($v0)
/* 0404 */ lw     $t6, GOT_bss($gp)
/* 0408 */ lw     $a3, GOT_bss($gp)
/* 040C */ addiu  $a2, $t6, %lo(bss_78)
/* 0410 */ or     $a0, $a2, $zero
/* 0414 */ or     $a1, $a2, $zero
/* 0418 */ addiu  $a3, $a3, %lo(bss_168)
.L41C:
/* 041C */ addiu  $v1, $zero, 0x2
/* 0420 */ sb     $zero, 0x8($a2)
/* 0424 */ sb     $zero, 0x9($a2)
/* 0428 */ addu   $v0, $a0, $v1
/* 042C */ sb     $zero, 0x9($v0)
/* 0430 */ sb     $zero, 0xA($v0)
/* 0434 */ sb     $zero, 0xB($v0)
/* 0438 */ sb     $zero, 0x8($v0)
/* 043C */ addiu  $a2, $a2, 0x10
/* 0440 */ addiu  $a0, $a0, 0x10
/* 0444 */ addiu  $a1, $a1, 0x10
/* 0448 */ sw     $zero, -0x10($a1)
/* 044C */ sb     $zero, -0x2($a1)
/* 0450 */ bne    $a2, $a3, .L41C
/* 0454 */ sw     $zero, -0xC($a1)
/* 0458 */ lw     $at, GOT_data($gp)
/* 045C */ mtc1   $zero, $f4
/* 0460 */ lw     $ra, 0x24($sp)
/* 0464 */ sw     $zero, %lo(data_10)($at)
/* 0468 */ lw     $at, GOT_data($gp)
/* 046C */ sw     $zero, %lo(data_0)($at)
/* 0470 */ lw     $at, GOT_D_80092C3C($gp)
/* 0474 */ swc1   $f4, 0x0($at)
/* 0478 */ lw     $s0, 0x18($sp)
/* 047C */ lw     $s1, 0x1C($sp)
/* 0480 */ jr     $ra
/* 0484 */ addiu  $sp, $sp, 0x28

# Per frame: updates the lights and copies them to the list of the core.
# export 2
glabel newlfxUpdate
/* 0488 */ lui    $gp, 0x0
/* 048C */ ori    $gp, $gp, 0x0
/* 0490 */ nop
/* 0494 */ addiu  $sp, $sp, -0x48
/* 0498 */ sw     $ra, 0x44($sp)
/* 049C */ sw     $fp, 0x40($sp)
/* 04A0 */ sw     $gp, 0x3C($sp)
/* 04A4 */ sw     $s7, 0x38($sp)
/* 04A8 */ sw     $s6, 0x34($sp)
/* 04AC */ sw     $s5, 0x30($sp)
/* 04B0 */ sw     $s4, 0x2C($sp)
/* 04B4 */ sw     $s3, 0x28($sp)
/* 04B8 */ sw     $s2, 0x24($sp)
/* 04BC */ sw     $s1, 0x20($sp)
/* 04C0 */ sw     $s0, 0x1C($sp)
/* 04C4 */ sdc1   $f20, 0x10($sp)
/* 04C8 */ lw     $t9, GOT_text($gp)
/* 04CC */ addiu  $t9, $t9, %lo(newlfxUpdateLights)
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ lw     $gp, 0x3C($sp)
/* 04DC */ lui    $at, 0x3F80
/* 04E0 */ mtc1   $at, $f20
/* 04E4 */ lw     $s7, GOT_data($gp)
/* 04E8 */ lw     $s0, GOT_bss($gp)
/* 04EC */ lw     $a3, GOT_data($gp)
/* 04F0 */ addiu  $s7, $s7, %lo(data_0)
/* 04F4 */ sw     $zero, 0x0($s7)
/* 04F8 */ addiu  $fp, $zero, 0x1
/* 04FC */ addiu  $s3, $zero, 0x1C
/* 0500 */ lw     $s4, GOT_D_800B1860($gp)
/* 0504 */ lw     $s6, GOT_D_800B1845($gp)
/* 0508 */ lw     $s5, GOT_D_80092C3C($gp)
/* 050C */ lw     $s2, GOT_D_800B1858($gp)
/* 0510 */ lw     $s1, GOT_D_80090CA0($gp)
/* 0514 */ lw     $t0, GOT_D_8008C958($gp)
/* 0518 */ addiu  $s0, $s0, %lo(bss_0)
/* 051C */ addiu  $a3, $a3, %lo(data_4)
/* 0520 */ lw     $a0, 0x0($s0)
.L524:
/* 0524 */ beql   $a0, $zero, .L788
/* 0528 */ sw     $zero, 0x0($s4)
/* 052C */ lbu    $t6, 0x6B($a0)
/* 0530 */ lw     $v0, GOT_D_80091651($gp)
/* 0534 */ andi   $t7, $t6, 0x1
/* 0538 */ bnez   $t7, .L59C
/* 053C */ lbu    $v0, 0x0($v0)
/* 0540 */ lw     $t8, 0x24($a0)
/* 0544 */ beqz   $t8, .L59C
/* 0548 */ nop
/* 054C */ lw     $t9, 0x0($s7)
/* 0550 */ bnez   $t9, .L59C
/* 0554 */ nop
/* 0558 */ lwc1   $f0, 0x0($s5)
/* 055C */ sw     $fp, 0x0($s7)
/* 0560 */ c.le.s $f0, $f20
/* 0564 */ nop
/* 0568 */ bc1fl  .L58C
/* 056C */ c.lt.s $f20, $f0
/* 0570 */ lwc1   $f4, 0x0($a3)
/* 0574 */ lwc1   $f6, 0x0($t0)
/* 0578 */ mul.s  $f8, $f4, $f6
/* 057C */ add.s  $f10, $f0, $f8
/* 0580 */ swc1   $f10, 0x0($s5)
/* 0584 */ lwc1   $f0, 0x0($s5)
/* 0588 */ c.lt.s $f20, $f0
.L58C:
/* 058C */ nop
/* 0590 */ bc1f   .L59C
/* 0594 */ nop
/* 0598 */ swc1   $f20, 0x0($s5)
.L59C:
/* 059C */ beql   $v0, $zero, .L5E0
/* 05A0 */ lbu    $v1, 0x0($s6)
/* 05A4 */ lw     $t9, GOT_mathRnd($gp)
/* 05A8 */ or     $a0, $zero, $zero
/* 05AC */ addiu  $a1, $zero, 0xFF
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ lw     $gp, 0x3C($sp)
/* 05BC */ lbu    $v1, 0x0($s6)
/* 05C0 */ andi   $a2, $v0, 0xFF
/* 05C4 */ lw     $a3, GOT_data($gp)
/* 05C8 */ lw     $a0, 0x0($s0)
/* 05CC */ lw     $t0, GOT_D_8008C958($gp)
/* 05D0 */ or     $a1, $v1, $zero
/* 05D4 */ b      .L5E8
/* 05D8 */ addiu  $a3, $a3, %lo(data_4)
/* 05DC */ lbu    $v1, 0x0($s6)
.L5E0:
/* 05E0 */ lbu    $a2, 0xC($a0)
/* 05E4 */ or     $a1, $v1, $zero
.L5E8:
/* 05E8 */ slti   $at, $a1, 0x1E
/* 05EC */ beqz   $at, .L75C
/* 05F0 */ andi   $t2, $v1, 0xFF
/* 05F4 */ multu  $t2, $s3
/* 05F8 */ lw     $t1, 0x0($s2)
/* 05FC */ sb     $v1, 0x0($s1)
/* 0600 */ lwc1   $f16, 0x10($a0)
/* 0604 */ mflo   $t3
/* 0608 */ addu   $t4, $t1, $t3
/* 060C */ swc1   $f16, 0x10($t4)
/* 0610 */ lbu    $t7, 0x0($s1)
/* 0614 */ lw     $t5, 0x0($s0)
/* 0618 */ lw     $t6, 0x0($s2)
/* 061C */ multu  $t7, $s3
/* 0620 */ lwc1   $f18, 0x14($t5)
/* 0624 */ mflo   $t8
/* 0628 */ addu   $t9, $t6, $t8
/* 062C */ swc1   $f18, 0x14($t9)
/* 0630 */ lbu    $t3, 0x0($s1)
/* 0634 */ lw     $t2, 0x0($s0)
/* 0638 */ lw     $t1, 0x0($s2)
/* 063C */ multu  $t3, $s3
/* 0640 */ lwc1   $f4, 0x18($t2)
/* 0644 */ mflo   $t4
/* 0648 */ addu   $t5, $t1, $t4
/* 064C */ swc1   $f4, 0x18($t5)
/* 0650 */ lbu    $t9, 0x0($s1)
/* 0654 */ lw     $t7, 0x0($s0)
/* 0658 */ lw     $t8, 0x0($s2)
/* 065C */ multu  $t9, $s3
/* 0660 */ lb     $t6, 0x6($t7)
/* 0664 */ mflo   $t2
/* 0668 */ addu   $t3, $t8, $t2
/* 066C */ sb     $t6, 0x6($t3)
/* 0670 */ lbu    $t7, 0x0($s1)
/* 0674 */ lw     $t1, 0x0($s0)
/* 0678 */ lw     $t5, 0x0($s2)
/* 067C */ multu  $t7, $s3
/* 0680 */ lb     $t4, 0x7($t1)
/* 0684 */ mflo   $t9
/* 0688 */ addu   $t8, $t5, $t9
/* 068C */ sb     $t4, 0x7($t8)
/* 0690 */ lbu    $t1, 0x0($s1)
/* 0694 */ lw     $t2, 0x0($s0)
/* 0698 */ lw     $t3, 0x0($s2)
/* 069C */ multu  $t1, $s3
/* 06A0 */ lbu    $t6, 0x9($t2)
/* 06A4 */ mflo   $t7
/* 06A8 */ addu   $t5, $t3, $t7
/* 06AC */ sb     $t6, 0x9($t5)
/* 06B0 */ lbu    $t2, 0x0($s1)
/* 06B4 */ lw     $t9, 0x0($s0)
/* 06B8 */ lw     $t8, 0x0($s2)
/* 06BC */ multu  $t2, $s3
/* 06C0 */ lbu    $t4, 0x8($t9)
/* 06C4 */ mflo   $t1
/* 06C8 */ addu   $t3, $t8, $t1
/* 06CC */ sb     $t4, 0x8($t3)
/* 06D0 */ lbu    $t9, 0x0($s1)
/* 06D4 */ lw     $t7, 0x0($s0)
/* 06D8 */ lw     $t5, 0x0($s2)
/* 06DC */ multu  $t9, $s3
/* 06E0 */ lbu    $t6, 0xA($t7)
/* 06E4 */ mflo   $t2
/* 06E8 */ addu   $t8, $t5, $t2
/* 06EC */ sb     $t6, 0xA($t8)
/* 06F0 */ lbu    $t7, 0x0($s1)
/* 06F4 */ lw     $t1, 0x0($s0)
/* 06F8 */ lw     $t3, 0x0($s2)
/* 06FC */ multu  $t7, $s3
/* 0700 */ lbu    $t4, 0xB($t1)
/* 0704 */ mflo   $t9
/* 0708 */ addu   $t5, $t3, $t9
/* 070C */ sb     $t4, 0xB($t5)
/* 0710 */ lbu    $t6, 0x0($s1)
/* 0714 */ lw     $t2, 0x0($s2)
/* 0718 */ multu  $t6, $s3
/* 071C */ mflo   $t8
/* 0720 */ addu   $t1, $t2, $t8
/* 0724 */ sb     $a2, 0xC($t1)
/* 0728 */ lbu    $t5, 0x0($s1)
/* 072C */ lw     $t7, 0x0($s0)
/* 0730 */ lw     $t4, 0x0($s2)
/* 0734 */ multu  $t5, $s3
/* 0738 */ lbu    $t3, 0xD($t7)
/* 073C */ addiu  $t9, $t3, 0x1
/* 0740 */ mflo   $t6
/* 0744 */ addu   $t2, $t4, $t6
/* 0748 */ sb     $t9, 0xD($t2)
/* 074C */ lbu    $t8, 0x0($s6)
/* 0750 */ lw     $a0, 0x0($s0)
/* 0754 */ addiu  $t1, $t8, 0x1
/* 0758 */ sb     $t1, 0x0($s6)
.L75C:
/* 075C */ lw     $v0, 0x20($a0)
/* 0760 */ beqz   $v0, .L77C
/* 0764 */ nop
/* 0768 */ lw     $v1, 0x30($v0)
/* 076C */ beqz   $v1, .L77C
/* 0770 */ nop
/* 0774 */ b      .L788
/* 0778 */ sw     $v1, 0x0($s4)
.L77C:
/* 077C */ b      .L788
/* 0780 */ sw     $zero, 0x0($s4)
/* 0784 */ sw     $zero, 0x0($s4)
.L788:
/* 0788 */ lw     $t7, GOT_D_800B1860($gp)
/* 078C */ addiu  $s4, $s4, 0x4
/* 0790 */ addiu  $s0, $s0, 0x4
/* 0794 */ addiu  $t7, $t7, 0x78
/* 0798 */ bnel   $s4, $t7, .L524
/* 079C */ lw     $a0, 0x0($s0)
/* 07A0 */ lw     $v0, 0x0($s7)
/* 07A4 */ bnel   $v0, $zero, .L7F8
/* 07A8 */ lw     $ra, 0x44($sp)
/* 07AC */ mtc1   $zero, $f2
/* 07B0 */ lwc1   $f0, 0x0($s5)
/* 07B4 */ c.lt.s $f2, $f0
/* 07B8 */ nop
/* 07BC */ bc1fl  .L7F8
/* 07C0 */ lw     $ra, 0x44($sp)
/* 07C4 */ lwc1   $f6, 0x0($a3)
/* 07C8 */ lwc1   $f8, 0x0($t0)
/* 07CC */ mul.s  $f10, $f6, $f8
/* 07D0 */ sub.s  $f16, $f0, $f10
/* 07D4 */ swc1   $f16, 0x0($s5)
/* 07D8 */ lwc1   $f18, 0x0($s5)
/* 07DC */ c.le.s $f18, $f2
/* 07E0 */ nop
/* 07E4 */ bc1fl  .L7F8
/* 07E8 */ lw     $ra, 0x44($sp)
/* 07EC */ swc1   $f2, 0x0($s5)
/* 07F0 */ sw     $zero, 0x0($s7)
/* 07F4 */ lw     $ra, 0x44($sp)
.L7F8:
/* 07F8 */ ldc1   $f20, 0x10($sp)
/* 07FC */ lw     $s0, 0x1C($sp)
/* 0800 */ lw     $s1, 0x20($sp)
/* 0804 */ lw     $s2, 0x24($sp)
/* 0808 */ lw     $s3, 0x28($sp)
/* 080C */ lw     $s4, 0x2C($sp)
/* 0810 */ lw     $s5, 0x30($sp)
/* 0814 */ lw     $s6, 0x34($sp)
/* 0818 */ lw     $s7, 0x38($sp)
/* 081C */ lw     $fp, 0x40($sp)
/* 0820 */ jr     $ra
/* 0824 */ addiu  $sp, $sp, 0x48

# List and number that newlfxUpdateLights collects, or 0.
# export 3
glabel newlfxGetList
/* 0828 */ lui    $gp, 0x0
/* 082C */ ori    $gp, $gp, 0x0
/* 0830 */ nop
/* 0834 */ sw     $a0, 0x0($sp)
/* 0838 */ lw     $v0, GOT_data($gp)
/* 083C */ lh     $v0, %lo(data_8)($v0)
/* 0840 */ beqz   $v0, .L860
/* 0844 */ nop
/* 0848 */ beqz   $a1, .L854
/* 084C */ nop
/* 0850 */ sb     $v0, 0x0($a1)
.L854:
/* 0854 */ lw     $v0, GOT_bss($gp)
/* 0858 */ jr     $ra
/* 085C */ addiu  $v0, $v0, %lo(bss_178)
.L860:
/* 0860 */ beqz   $a1, .L86C
/* 0864 */ or     $v0, $zero, $zero
/* 0868 */ sb     $zero, 0x0($a1)
.L86C:
/* 086C */ jr     $ra
/* 0870 */ nop

# Distance on the ground to the nearest light within a range, or -1.
# export 4
glabel newlfxGetNearestDistance
/* 0874 */ lui    $gp, 0x0
/* 0878 */ ori    $gp, $gp, 0x0
/* 087C */ nop
/* 0880 */ addiu  $sp, $sp, -0x48
/* 0884 */ sdc1   $f20, 0x18($sp)
/* 0888 */ sw     $s1, 0x34($sp)
/* 088C */ mtc1   $a1, $f20
/* 0890 */ or     $s1, $a0, $zero
/* 0894 */ sw     $ra, 0x44($sp)
/* 0898 */ sw     $gp, 0x40($sp)
/* 089C */ sw     $s3, 0x3C($sp)
/* 08A0 */ sw     $s2, 0x38($sp)
/* 08A4 */ sw     $s0, 0x30($sp)
/* 08A8 */ sdc1   $f24, 0x28($sp)
/* 08AC */ sdc1   $f22, 0x20($sp)
/* 08B0 */ lw     $at, GOT_ro($gp)
/* 08B4 */ or     $s2, $zero, $zero
/* 08B8 */ bnez   $s1, .L8D0
/* 08BC */ lwc1   $f22, %lo(ro_B8)($at)
/* 08C0 */ lui    $at, 0xBF80
/* 08C4 */ mtc1   $at, $f0
/* 08C8 */ b      .L9B4
/* 08CC */ lw     $ra, 0x44($sp)
.L8D0:
/* 08D0 */ lw     $s0, GOT_bss($gp)
/* 08D4 */ lw     $s3, GOT_bss($gp)
/* 08D8 */ mtc1   $zero, $f24
/* 08DC */ addiu  $s0, $s0, %lo(bss_0)
/* 08E0 */ addiu  $s3, $s3, %lo(bss_78)
/* 08E4 */ lw     $v0, 0x0($s0)
.L8E8:
/* 08E8 */ beql   $v0, $zero, .L990
/* 08EC */ addiu  $s0, $s0, 0x4
/* 08F0 */ lwc1   $f4, 0x0($s1)
/* 08F4 */ lwc1   $f6, 0x10($v0)
/* 08F8 */ sub.s  $f0, $f4, $f6
/* 08FC */ c.lt.s $f20, $f0
/* 0900 */ nop
/* 0904 */ bc1tl  .L990
/* 0908 */ addiu  $s0, $s0, 0x4
/* 090C */ lwc1   $f8, 0x8($s1)
/* 0910 */ lwc1   $f10, 0x18($v0)
/* 0914 */ sub.s  $f2, $f8, $f10
/* 0918 */ c.lt.s $f20, $f2
/* 091C */ nop
/* 0920 */ bc1tl  .L990
/* 0924 */ addiu  $s0, $s0, 0x4
/* 0928 */ mul.s  $f16, $f0, $f0
/* 092C */ nop
/* 0930 */ mul.s  $f18, $f2, $f2
/* 0934 */ add.s  $f12, $f16, $f18
/* 0938 */ mul.s  $f4, $f20, $f20
/* 093C */ mov.s  $f14, $f12
/* 0940 */ c.lt.s $f4, $f12
/* 0944 */ nop
/* 0948 */ bc1t   .L98C
/* 094C */ nop
/* 0950 */ c.eq.s $f12, $f24
/* 0954 */ nop
/* 0958 */ bc1tl  .L978
/* 095C */ c.lt.s $f14, $f22
/* 0960 */ lw     $t9, GOT_sqrtf($gp)
/* 0964 */ jalr   $t9
/* 0968 */ nop
/* 096C */ lw     $gp, 0x40($sp)
/* 0970 */ mov.s  $f14, $f0
/* 0974 */ c.lt.s $f14, $f22
.L978:
/* 0978 */ nop
/* 097C */ bc1fl  .L990
/* 0980 */ addiu  $s0, $s0, 0x4
/* 0984 */ mov.s  $f22, $f14
/* 0988 */ addiu  $s2, $zero, 0x1
.L98C:
/* 098C */ addiu  $s0, $s0, 0x4
.L990:
/* 0990 */ bnel   $s0, $s3, .L8E8
/* 0994 */ lw     $v0, 0x0($s0)
/* 0998 */ beqz   $s2, .L9A8
/* 099C */ lui    $at, 0xBF80
/* 09A0 */ b      .L9B0
/* 09A4 */ mov.s  $f0, $f22
.L9A8:
/* 09A8 */ mtc1   $at, $f0
/* 09AC */ nop
.L9B0:
/* 09B0 */ lw     $ra, 0x44($sp)
.L9B4:
/* 09B4 */ ldc1   $f20, 0x18($sp)
/* 09B8 */ ldc1   $f22, 0x20($sp)
/* 09BC */ ldc1   $f24, 0x28($sp)
/* 09C0 */ lw     $s0, 0x30($sp)
/* 09C4 */ lw     $s1, 0x34($sp)
/* 09C8 */ lw     $s2, 0x38($sp)
/* 09CC */ lw     $s3, 0x3C($sp)
/* 09D0 */ jr     $ra
/* 09D4 */ addiu  $sp, $sp, 0x48

# Brightness of a pulsing light by its number.
# export 5
glabel newlfxGetPulse
/* 09D8 */ lui    $gp, 0x0
/* 09DC */ ori    $gp, $gp, 0x0
/* 09E0 */ nop
/* 09E4 */ bnez   $a1, .L9F8
/* 09E8 */ lui    $at, 0xBF80
/* 09EC */ mtc1   $at, $f0
/* 09F0 */ jr     $ra
/* 09F4 */ nop
.L9F8:
/* 09F8 */ lw     $v1, GOT_bss($gp)
/* 09FC */ lw     $a2, GOT_bss($gp)
/* 0A00 */ addiu  $v1, $v1, %lo(bss_0)
/* 0A04 */ addiu  $a2, $a2, %lo(bss_78)
/* 0A08 */ lw     $v0, 0x0($v1)
.LA0C:
/* 0A0C */ beql   $v0, $zero, .LAD4
/* 0A10 */ lw     $v0, 0x4($v1)
/* 0A14 */ lw     $t6, 0x34($v0)
/* 0A18 */ bnel   $a0, $t6, .LAD4
/* 0A1C */ lw     $v0, 0x4($v1)
/* 0A20 */ lbu    $t7, 0x6A($v0)
/* 0A24 */ andi   $t8, $t7, 0x8
/* 0A28 */ beqz   $t8, .LAD0
/* 0A2C */ lui    $at, 0x3F00
/* 0A30 */ mtc1   $at, $f12
/* 0A34 */ lui    $at, 0x4334
/* 0A38 */ mtc1   $at, $f6
/* 0A3C */ lwc1   $f4, 0x40($v0)
/* 0A40 */ div.s  $f0, $f4, $f6
/* 0A44 */ c.le.s $f0, $f12
/* 0A48 */ mov.s  $f2, $f0
/* 0A4C */ bc1fl  .LA6C
/* 0A50 */ c.lt.s $f12, $f0
/* 0A54 */ div.s  $f2, $f0, $f12
/* 0A58 */ lui    $at, 0x3F80
/* 0A5C */ mtc1   $at, $f8
/* 0A60 */ b      .LA80
/* 0A64 */ sub.s  $f2, $f8, $f2
/* 0A68 */ c.lt.s $f12, $f0
.LA6C:
/* 0A6C */ nop
/* 0A70 */ bc1fl  .LA84
/* 0A74 */ lbu    $t9, 0x8($v0)
/* 0A78 */ sub.s  $f10, $f0, $f12
/* 0A7C */ div.s  $f2, $f10, $f12
.LA80:
/* 0A80 */ lbu    $t9, 0x8($v0)
.LA84:
/* 0A84 */ lui    $at, 0x4F80
/* 0A88 */ mtc1   $t9, $f16
/* 0A8C */ bgez   $t9, .LAA0
/* 0A90 */ cvt.s.w $f18, $f16
/* 0A94 */ mtc1   $at, $f4
/* 0A98 */ nop
/* 0A9C */ add.s  $f18, $f18, $f4
.LAA0:
/* 0AA0 */ lbu    $t0, 0x7B($v0)
/* 0AA4 */ lui    $at, 0x4F80
/* 0AA8 */ mtc1   $t0, $f6
/* 0AAC */ bgez   $t0, .LAC0
/* 0AB0 */ cvt.s.w $f8, $f6
/* 0AB4 */ mtc1   $at, $f10
/* 0AB8 */ nop
/* 0ABC */ add.s  $f8, $f8, $f10
.LAC0:
/* 0AC0 */ div.s  $f16, $f18, $f8
/* 0AC4 */ mov.s  $f0, $f2
/* 0AC8 */ jr     $ra
/* 0ACC */ swc1   $f16, 0x0($a1)
.LAD0:
/* 0AD0 */ lw     $v0, 0x4($v1)
.LAD4:
/* 0AD4 */ addiu  $v1, $v1, 0x8
/* 0AD8 */ beqz   $v0, .LB9C
/* 0ADC */ nop
/* 0AE0 */ lw     $t1, 0x34($v0)
/* 0AE4 */ bne    $a0, $t1, .LB9C
/* 0AE8 */ nop
/* 0AEC */ lbu    $t2, 0x6A($v0)
/* 0AF0 */ andi   $t3, $t2, 0x8
/* 0AF4 */ beqz   $t3, .LB9C
/* 0AF8 */ lui    $at, 0x3F00
/* 0AFC */ mtc1   $at, $f12
/* 0B00 */ lui    $at, 0x4334
/* 0B04 */ mtc1   $at, $f6
/* 0B08 */ lwc1   $f4, 0x40($v0)
/* 0B0C */ div.s  $f2, $f4, $f6
/* 0B10 */ c.le.s $f2, $f12
/* 0B14 */ nop
/* 0B18 */ bc1fl  .LB38
/* 0B1C */ c.lt.s $f12, $f2
/* 0B20 */ div.s  $f2, $f2, $f12
/* 0B24 */ lui    $at, 0x3F80
/* 0B28 */ mtc1   $at, $f10
/* 0B2C */ b      .LB4C
/* 0B30 */ sub.s  $f2, $f10, $f2
/* 0B34 */ c.lt.s $f12, $f2
.LB38:
/* 0B38 */ nop
/* 0B3C */ bc1fl  .LB50
/* 0B40 */ lbu    $t4, 0x8($v0)
/* 0B44 */ sub.s  $f18, $f2, $f12
/* 0B48 */ div.s  $f2, $f18, $f12
.LB4C:
/* 0B4C */ lbu    $t4, 0x8($v0)
.LB50:
/* 0B50 */ lui    $at, 0x4F80
/* 0B54 */ mtc1   $t4, $f8
/* 0B58 */ bgez   $t4, .LB6C
/* 0B5C */ cvt.s.w $f16, $f8
/* 0B60 */ mtc1   $at, $f4
/* 0B64 */ nop
/* 0B68 */ add.s  $f16, $f16, $f4
.LB6C:
/* 0B6C */ lbu    $t5, 0x7B($v0)
/* 0B70 */ lui    $at, 0x4F80
/* 0B74 */ mtc1   $t5, $f6
/* 0B78 */ bgez   $t5, .LB8C
/* 0B7C */ cvt.s.w $f10, $f6
/* 0B80 */ mtc1   $at, $f18
/* 0B84 */ nop
/* 0B88 */ add.s  $f10, $f10, $f18
.LB8C:
/* 0B8C */ div.s  $f8, $f16, $f10
/* 0B90 */ mov.s  $f0, $f2
/* 0B94 */ jr     $ra
/* 0B98 */ swc1   $f8, 0x0($a1)
.LB9C:
/* 0B9C */ bnel   $v1, $a2, .LA0C
/* 0BA0 */ lw     $v0, 0x0($v1)
/* 0BA4 */ lui    $at, 0xBF80
/* 0BA8 */ mtc1   $at, $f0
/* 0BAC */ nop
/* 0BB0 */ jr     $ra
/* 0BB4 */ nop

# Sets two brightness values of a light by its number.
# export 6
glabel newlfxSetRange
/* 0BB8 */ lui    $gp, 0x0
/* 0BBC */ ori    $gp, $gp, 0x0
/* 0BC0 */ nop
/* 0BC4 */ sll    $t8, $a2, 16
/* 0BC8 */ sra    $t9, $t8, 16
/* 0BCC */ sw     $a1, 0x4($sp)
/* 0BD0 */ sll    $t6, $a1, 16
/* 0BD4 */ sw     $a2, 0x8($sp)
/* 0BD8 */ or     $a2, $t9, $zero
/* 0BDC */ sra    $a1, $t6, 16
/* 0BE0 */ or     $a3, $a0, $zero
/* 0BE4 */ slti   $at, $a1, 0x100
/* 0BE8 */ bnel   $at, $zero, .LBF8
/* 0BEC */ slti   $at, $a2, 0x100
/* 0BF0 */ addiu  $a1, $zero, 0xFF
/* 0BF4 */ slti   $at, $a2, 0x100
.LBF8:
/* 0BF8 */ bnez   $at, .LC04
/* 0BFC */ nop
/* 0C00 */ addiu  $a2, $zero, 0xFF
.LC04:
/* 0C04 */ lw     $t0, GOT_bss($gp)
/* 0C08 */ lw     $t0, %lo(bss_0)($t0)
/* 0C0C */ beqz   $t0, .LC38
/* 0C10 */ nop
/* 0C14 */ lw     $t1, 0x34($t0)
/* 0C18 */ bne    $a3, $t1, .LC38
/* 0C1C */ nop
/* 0C20 */ lw     $t2, GOT_bss($gp)
/* 0C24 */ sb     $a1, 0xB($t0)
/* 0C28 */ addiu  $v0, $zero, 0x1
/* 0C2C */ lw     $t2, %lo(bss_0)($t2)
/* 0C30 */ jr     $ra
/* 0C34 */ sb     $a2, 0xA($t2)
.LC38:
/* 0C38 */ lw     $t3, GOT_bss($gp)
/* 0C3C */ lw     $t3, %lo(bss_4)($t3)
/* 0C40 */ beqz   $t3, .LC6C
/* 0C44 */ nop
/* 0C48 */ lw     $t4, 0x34($t3)
/* 0C4C */ bne    $a3, $t4, .LC6C
/* 0C50 */ nop
/* 0C54 */ lw     $t5, GOT_bss($gp)
/* 0C58 */ sb     $a1, 0xB($t3)
/* 0C5C */ addiu  $v0, $zero, 0x1
/* 0C60 */ lw     $t5, %lo(bss_4)($t5)
/* 0C64 */ jr     $ra
/* 0C68 */ sb     $a2, 0xA($t5)
.LC6C:
/* 0C6C */ lw     $v1, GOT_bss($gp)
/* 0C70 */ lw     $v0, GOT_bss($gp)
/* 0C74 */ addiu  $v1, $v1, %lo(bss_8)
/* 0C78 */ addiu  $v0, $v0, %lo(bss_78)
/* 0C7C */ lw     $a0, 0x0($v1)
.LC80:
/* 0C80 */ beql   $a0, $zero, .LCAC
/* 0C84 */ lw     $a0, 0x4($v1)
/* 0C88 */ lw     $t6, 0x34($a0)
/* 0C8C */ bnel   $a3, $t6, .LCAC
/* 0C90 */ lw     $a0, 0x4($v1)
/* 0C94 */ sb     $a1, 0xB($a0)
/* 0C98 */ lw     $t7, 0x0($v1)
/* 0C9C */ addiu  $v0, $zero, 0x1
/* 0CA0 */ jr     $ra
/* 0CA4 */ sb     $a2, 0xA($t7)
/* 0CA8 */ lw     $a0, 0x4($v1)
.LCAC:
/* 0CAC */ beql   $a0, $zero, .LCD8
/* 0CB0 */ lw     $a0, 0x8($v1)
/* 0CB4 */ lw     $t8, 0x34($a0)
/* 0CB8 */ bnel   $a3, $t8, .LCD8
/* 0CBC */ lw     $a0, 0x8($v1)
/* 0CC0 */ sb     $a1, 0xB($a0)
/* 0CC4 */ lw     $t9, 0x4($v1)
/* 0CC8 */ addiu  $v0, $zero, 0x1
/* 0CCC */ jr     $ra
/* 0CD0 */ sb     $a2, 0xA($t9)
/* 0CD4 */ lw     $a0, 0x8($v1)
.LCD8:
/* 0CD8 */ beql   $a0, $zero, .LD04
/* 0CDC */ lw     $a0, 0xC($v1)
/* 0CE0 */ lw     $t1, 0x34($a0)
/* 0CE4 */ bnel   $a3, $t1, .LD04
/* 0CE8 */ lw     $a0, 0xC($v1)
/* 0CEC */ sb     $a1, 0xB($a0)
/* 0CF0 */ lw     $t0, 0x8($v1)
/* 0CF4 */ addiu  $v0, $zero, 0x1
/* 0CF8 */ jr     $ra
/* 0CFC */ sb     $a2, 0xA($t0)
/* 0D00 */ lw     $a0, 0xC($v1)
.LD04:
/* 0D04 */ beql   $a0, $zero, .LD30
/* 0D08 */ addiu  $v1, $v1, 0x10
/* 0D0C */ lw     $t2, 0x34($a0)
/* 0D10 */ bnel   $a3, $t2, .LD30
/* 0D14 */ addiu  $v1, $v1, 0x10
/* 0D18 */ sb     $a1, 0xB($a0)
/* 0D1C */ lw     $t4, 0xC($v1)
/* 0D20 */ addiu  $v0, $zero, 0x1
/* 0D24 */ jr     $ra
/* 0D28 */ sb     $a2, 0xA($t4)
/* 0D2C */ addiu  $v1, $v1, 0x10
.LD30:
/* 0D30 */ bnel   $v1, $v0, .LC80
/* 0D34 */ lw     $a0, 0x0($v1)
/* 0D38 */ or     $v0, $zero, $zero
/* 0D3C */ jr     $ra
/* 0D40 */ nop

# Fades, pulses and moves all 30 lights.
glabel newlfxUpdateLights
/* 0D44 */ lui    $gp, 0x0
/* 0D48 */ ori    $gp, $gp, 0x0
/* 0D4C */ nop
/* 0D50 */ addiu  $sp, $sp, -0xA8
/* 0D54 */ sw     $s3, 0x50($sp)
/* 0D58 */ lw     $s3, GOT_data($gp)
/* 0D5C */ sdc1   $f24, 0x20($sp)
/* 0D60 */ sdc1   $f22, 0x18($sp)
/* 0D64 */ lui    $at, 0x3F80
/* 0D68 */ mtc1   $at, $f24
/* 0D6C */ mtc1   $zero, $f22
/* 0D70 */ sw     $ra, 0x5C($sp)
/* 0D74 */ sw     $gp, 0x58($sp)
/* 0D78 */ sw     $s4, 0x54($sp)
/* 0D7C */ sw     $s2, 0x4C($sp)
/* 0D80 */ sw     $s1, 0x48($sp)
/* 0D84 */ sw     $s0, 0x44($sp)
/* 0D88 */ sdc1   $f30, 0x38($sp)
/* 0D8C */ sdc1   $f28, 0x30($sp)
/* 0D90 */ sdc1   $f26, 0x28($sp)
/* 0D94 */ sdc1   $f20, 0x10($sp)
/* 0D98 */ addiu  $s3, $s3, %lo(data_8)
/* 0D9C */ lui    $at, 0x4334
/* 0DA0 */ lw     $s1, GOT_bss($gp)
/* 0DA4 */ mtc1   $at, $f30
/* 0DA8 */ lui    $at, 0x437F
/* 0DAC */ mtc1   $at, $f26
/* 0DB0 */ swc1   $f22, 0x94($sp)
/* 0DB4 */ swc1   $f22, 0x98($sp)
/* 0DB8 */ swc1   $f22, 0x9C($sp)
/* 0DBC */ swc1   $f24, 0x90($sp)
/* 0DC0 */ sh     $zero, 0x8C($sp)
/* 0DC4 */ sh     $zero, 0x0($s3)
/* 0DC8 */ lwc1   $f28, 0x78($sp)
/* 0DCC */ lw     $s4, GOT_D_8008C950($gp)
/* 0DD0 */ lw     $s2, GOT_D_800BB198($gp)
/* 0DD4 */ addiu  $s1, $s1, %lo(bss_0)
/* 0DD8 */ lw     $s0, 0x0($s1)
.LDDC:
/* 0DDC */ beqz   $s0, .L1840
/* 0DE0 */ nop
/* 0DE4 */ lw     $v0, 0x2C($s0)
/* 0DE8 */ mov.s  $f20, $f24
/* 0DEC */ beql   $v0, $zero, .LFCC
/* 0DF0 */ lbu    $t7, 0x6A($s0)
/* 0DF4 */ lw     $t6, 0x28($s0)
/* 0DF8 */ mtc1   $v0, $f4
/* 0DFC */ mtc1   $t6, $f8
/* 0E00 */ cvt.s.w $f6, $f4
/* 0E04 */ cvt.s.w $f10, $f8
/* 0E08 */ div.s  $f16, $f6, $f10
/* 0E0C */ sub.s  $f20, $f24, $f16
/* 0E10 */ c.lt.s $f20, $f22
/* 0E14 */ nop
/* 0E18 */ bc1fl  .LE30
/* 0E1C */ c.lt.s $f24, $f20
/* 0E20 */ lw     $at, GOT_ro($gp)
/* 0E24 */ b      .LE40
/* 0E28 */ lwc1   $f20, %lo(ro_BC)($at)
/* 0E2C */ c.lt.s $f24, $f20
.LE30:
/* 0E30 */ nop
/* 0E34 */ bc1fl  .LE44
/* 0E38 */ lbu    $t7, 0x7B($s0)
/* 0E3C */ mov.s  $f20, $f24
.LE40:
/* 0E40 */ lbu    $t7, 0x7B($s0)
.LE44:
/* 0E44 */ lui    $at, 0x4F80
/* 0E48 */ mtc1   $t7, $f18
/* 0E4C */ bgez   $t7, .LE60
/* 0E50 */ cvt.s.w $f4, $f18
/* 0E54 */ mtc1   $at, $f8
/* 0E58 */ nop
/* 0E5C */ add.s  $f4, $f4, $f8
.LE60:
/* 0E60 */ mul.s  $f0, $f4, $f20
/* 0E64 */ addiu  $t9, $zero, 0x1
/* 0E68 */ lui    $at, 0x4F00
/* 0E6C */ cfc1   $t8, $31
/* 0E70 */ ctc1   $t9, $31
/* 0E74 */ nop
/* 0E78 */ cvt.w.s $f6, $f0
/* 0E7C */ cfc1   $t9, $31
/* 0E80 */ nop
/* 0E84 */ andi   $t9, $t9, 0x78
/* 0E88 */ beql   $t9, $zero, .LED8
/* 0E8C */ mfc1   $t9, $f6
/* 0E90 */ mtc1   $at, $f6
/* 0E94 */ addiu  $t9, $zero, 0x1
/* 0E98 */ sub.s  $f6, $f0, $f6
/* 0E9C */ ctc1   $t9, $31
/* 0EA0 */ nop
/* 0EA4 */ cvt.w.s $f6, $f6
/* 0EA8 */ cfc1   $t9, $31
/* 0EAC */ nop
/* 0EB0 */ andi   $t9, $t9, 0x78
/* 0EB4 */ bnez   $t9, .LECC
/* 0EB8 */ nop
/* 0EBC */ mfc1   $t9, $f6
/* 0EC0 */ lui    $at, 0x8000
/* 0EC4 */ b      .LEE4
/* 0EC8 */ or     $t9, $t9, $at
.LECC:
/* 0ECC */ b      .LEE4
/* 0ED0 */ addiu  $t9, $zero, -0x1
/* 0ED4 */ mfc1   $t9, $f6
.LED8:
/* 0ED8 */ nop
/* 0EDC */ bltz   $t9, .LECC
/* 0EE0 */ nop
.LEE4:
/* 0EE4 */ sb     $t9, 0x8($s0)
/* 0EE8 */ lw     $s0, 0x0($s1)
/* 0EEC */ ctc1   $t8, $31
/* 0EF0 */ lui    $at, 0x4F80
/* 0EF4 */ lbu    $t0, 0x7C($s0)
/* 0EF8 */ mtc1   $t0, $f10
/* 0EFC */ bgez   $t0, .LF10
/* 0F00 */ cvt.s.w $f16, $f10
/* 0F04 */ mtc1   $at, $f18
/* 0F08 */ nop
/* 0F0C */ add.s  $f16, $f16, $f18
.LF10:
/* 0F10 */ mul.s  $f0, $f16, $f20
/* 0F14 */ addiu  $t2, $zero, 0x1
/* 0F18 */ lui    $at, 0x4F00
/* 0F1C */ cfc1   $t1, $31
/* 0F20 */ ctc1   $t2, $31
/* 0F24 */ nop
/* 0F28 */ cvt.w.s $f8, $f0
/* 0F2C */ cfc1   $t2, $31
/* 0F30 */ nop
/* 0F34 */ andi   $t2, $t2, 0x78
/* 0F38 */ beql   $t2, $zero, .LF88
/* 0F3C */ mfc1   $t2, $f8
/* 0F40 */ mtc1   $at, $f8
/* 0F44 */ addiu  $t2, $zero, 0x1
/* 0F48 */ sub.s  $f8, $f0, $f8
/* 0F4C */ ctc1   $t2, $31
/* 0F50 */ nop
/* 0F54 */ cvt.w.s $f8, $f8
/* 0F58 */ cfc1   $t2, $31
/* 0F5C */ nop
/* 0F60 */ andi   $t2, $t2, 0x78
/* 0F64 */ bnez   $t2, .LF7C
/* 0F68 */ nop
/* 0F6C */ mfc1   $t2, $f8
/* 0F70 */ lui    $at, 0x8000
/* 0F74 */ b      .LF94
/* 0F78 */ or     $t2, $t2, $at
.LF7C:
/* 0F7C */ b      .LF94
/* 0F80 */ addiu  $t2, $zero, -0x1
/* 0F84 */ mfc1   $t2, $f8
.LF88:
/* 0F88 */ nop
/* 0F8C */ bltz   $t2, .LF7C
/* 0F90 */ nop
.LF94:
/* 0F94 */ sb     $t2, 0x9($s0)
/* 0F98 */ lw     $s0, 0x0($s1)
/* 0F9C */ lbu    $t4, 0x0($s4)
/* 0FA0 */ ctc1   $t1, $31
/* 0FA4 */ lw     $t3, 0x2C($s0)
/* 0FA8 */ subu   $t5, $t3, $t4
/* 0FAC */ sw     $t5, 0x2C($s0)
/* 0FB0 */ lw     $s0, 0x0($s1)
/* 0FB4 */ lw     $t6, 0x2C($s0)
/* 0FB8 */ bgezl  $t6, .LFCC
/* 0FBC */ lbu    $t7, 0x6A($s0)
/* 0FC0 */ sw     $zero, 0x2C($s0)
/* 0FC4 */ lw     $s0, 0x0($s1)
/* 0FC8 */ lbu    $t7, 0x6A($s0)
.LFCC:
/* 0FCC */ andi   $t8, $t7, 0x8
/* 0FD0 */ beql   $t8, $zero, .L1398
/* 0FD4 */ lw     $s0, 0x0($s1)
/* 0FD8 */ lbu    $t9, 0x0($s4)
/* 0FDC */ lwc1   $f4, 0x44($s0)
/* 0FE0 */ lui    $at, 0x4F80
/* 0FE4 */ mtc1   $t9, $f10
/* 0FE8 */ mul.s  $f6, $f30, $f4
/* 0FEC */ bgez   $t9, .L1000
/* 0FF0 */ cvt.s.w $f18, $f10
/* 0FF4 */ mtc1   $at, $f16
/* 0FF8 */ nop
/* 0FFC */ add.s  $f18, $f18, $f16
.L1000:
/* 1000 */ mul.s  $f8, $f6, $f18
/* 1004 */ lwc1   $f4, 0x40($s0)
/* 1008 */ add.s  $f10, $f4, $f8
/* 100C */ swc1   $f10, 0x40($s0)
/* 1010 */ lw     $s0, 0x0($s1)
/* 1014 */ lwc1   $f0, 0x40($s0)
/* 1018 */ c.lt.s $f30, $f0
/* 101C */ nop
/* 1020 */ bc1f   .L1244
/* 1024 */ nop
/* 1028 */ swc1   $f22, 0x40($s0)
/* 102C */ lw     $s0, 0x0($s1)
/* 1030 */ lbu    $t0, 0x6B($s0)
/* 1034 */ andi   $t1, $t0, 0x1
/* 1038 */ bnel   $t1, $zero, .L1144
/* 103C */ lbu    $a1, 0x7D($s0)
/* 1040 */ lbu    $a1, 0x7D($s0)
/* 1044 */ bnez   $a1, .L1110
/* 1048 */ nop
/* 104C */ lw     $t9, GOT_mathRnd($gp)
/* 1050 */ lbu    $a0, 0x7C($s0)
/* 1054 */ lbu    $a1, 0x7B($s0)
/* 1058 */ jalr   $t9
/* 105C */ nop
/* 1060 */ lw     $s0, 0x0($s1)
/* 1064 */ lui    $at, 0x3F00
/* 1068 */ mtc1   $at, $f18
/* 106C */ lbu    $t2, 0x7B($s0)
/* 1070 */ addiu  $t5, $zero, 0x1
/* 1074 */ lui    $at, 0x4F00
/* 1078 */ subu   $t3, $t2, $v0
/* 107C */ mtc1   $t3, $f16
/* 1080 */ lw     $gp, 0x58($sp)
/* 1084 */ cvt.s.w $f6, $f16
/* 1088 */ mul.s  $f4, $f6, $f18
/* 108C */ cfc1   $t4, $31
/* 1090 */ ctc1   $t5, $31
/* 1094 */ nop
/* 1098 */ cvt.w.s $f8, $f4
/* 109C */ cfc1   $t5, $31
/* 10A0 */ nop
/* 10A4 */ andi   $t5, $t5, 0x78
/* 10A8 */ beql   $t5, $zero, .L10F8
/* 10AC */ mfc1   $t5, $f8
/* 10B0 */ mtc1   $at, $f8
/* 10B4 */ addiu  $t5, $zero, 0x1
/* 10B8 */ sub.s  $f8, $f4, $f8
/* 10BC */ ctc1   $t5, $31
/* 10C0 */ nop
/* 10C4 */ cvt.w.s $f8, $f8
/* 10C8 */ cfc1   $t5, $31
/* 10CC */ nop
/* 10D0 */ andi   $t5, $t5, 0x78
/* 10D4 */ bnez   $t5, .L10EC
/* 10D8 */ nop
/* 10DC */ mfc1   $t5, $f8
/* 10E0 */ lui    $at, 0x8000
/* 10E4 */ b      .L1104
/* 10E8 */ or     $t5, $t5, $at
.L10EC:
/* 10EC */ b      .L1104
/* 10F0 */ addiu  $t5, $zero, -0x1
/* 10F4 */ mfc1   $t5, $f8
.L10F8:
/* 10F8 */ nop
/* 10FC */ bltz   $t5, .L10EC
/* 1100 */ nop
.L1104:
/* 1104 */ ctc1   $t4, $31
/* 1108 */ b      .L1134
/* 110C */ sb     $t5, 0x7E($s0)
.L1110:
/* 1110 */ lw     $t9, GOT_mathRnd($gp)
/* 1114 */ lbu    $a0, 0x7C($s0)
/* 1118 */ jalr   $t9
/* 111C */ nop
/* 1120 */ lw     $s0, 0x0($s1)
/* 1124 */ lw     $gp, 0x58($sp)
/* 1128 */ lbu    $t6, 0x7C($s0)
/* 112C */ addu   $t7, $v0, $t6
/* 1130 */ sb     $t7, 0x7E($s0)
.L1134:
/* 1134 */ lw     $t8, 0x0($s1)
/* 1138 */ b      .L1244
/* 113C */ lwc1   $f0, 0x40($t8)
/* 1140 */ lbu    $a1, 0x7D($s0)
.L1144:
/* 1144 */ bnez   $a1, .L1218
/* 1148 */ nop
/* 114C */ lw     $t9, GOT_mathRnd($gp)
/* 1150 */ lbu    $a0, 0x7C($s0)
/* 1154 */ lbu    $a1, 0x7B($s0)
/* 1158 */ jalr   $t9
/* 115C */ nop
/* 1160 */ lw     $s0, 0x0($s1)
/* 1164 */ lui    $at, 0x3F00
/* 1168 */ mtc1   $at, $f6
/* 116C */ lbu    $t9, 0x7B($s0)
/* 1170 */ addiu  $t2, $zero, 0x1
/* 1174 */ lui    $at, 0x4F00
/* 1178 */ subu   $t0, $t9, $v0
/* 117C */ mtc1   $t0, $f10
/* 1180 */ lw     $gp, 0x58($sp)
/* 1184 */ cvt.s.w $f16, $f10
/* 1188 */ mul.s  $f18, $f16, $f6
/* 118C */ cfc1   $t1, $31
/* 1190 */ ctc1   $t2, $31
/* 1194 */ nop
/* 1198 */ cvt.w.s $f4, $f18
/* 119C */ cfc1   $t2, $31
/* 11A0 */ nop
/* 11A4 */ andi   $t2, $t2, 0x78
/* 11A8 */ beql   $t2, $zero, .L11F8
/* 11AC */ mfc1   $t2, $f4
/* 11B0 */ mtc1   $at, $f4
/* 11B4 */ addiu  $t2, $zero, 0x1
/* 11B8 */ sub.s  $f4, $f18, $f4
/* 11BC */ ctc1   $t2, $31
/* 11C0 */ nop
/* 11C4 */ cvt.w.s $f4, $f4
/* 11C8 */ cfc1   $t2, $31
/* 11CC */ nop
/* 11D0 */ andi   $t2, $t2, 0x78
/* 11D4 */ bnez   $t2, .L11EC
/* 11D8 */ nop
/* 11DC */ mfc1   $t2, $f4
/* 11E0 */ lui    $at, 0x8000
/* 11E4 */ b      .L1204
/* 11E8 */ or     $t2, $t2, $at
.L11EC:
/* 11EC */ b      .L1204
/* 11F0 */ addiu  $t2, $zero, -0x1
/* 11F4 */ mfc1   $t2, $f4
.L11F8:
/* 11F8 */ nop
/* 11FC */ bltz   $t2, .L11EC
/* 1200 */ nop
.L1204:
/* 1204 */ sb     $t2, 0x7E($s0)
/* 1208 */ lw     $t3, 0x0($s1)
/* 120C */ ctc1   $t1, $31
/* 1210 */ b      .L1244
/* 1214 */ lwc1   $f0, 0x40($t3)
.L1218:
/* 1218 */ lw     $t9, GOT_mathRnd($gp)
/* 121C */ lbu    $a0, 0x7C($s0)
/* 1220 */ jalr   $t9
/* 1224 */ nop
/* 1228 */ lw     $s0, 0x0($s1)
/* 122C */ lw     $gp, 0x58($sp)
/* 1230 */ lbu    $t4, 0x7C($s0)
/* 1234 */ addu   $t5, $v0, $t4
/* 1238 */ sb     $t5, 0x7E($s0)
/* 123C */ lw     $t6, 0x0($s1)
/* 1240 */ lwc1   $f0, 0x40($t6)
.L1244:
/* 1244 */ lw     $at, GOT_ro($gp)
/* 1248 */ lw     $t9, GOT_coss($gp)
/* 124C */ lwc1   $f8, %lo(ro_C0)($at)
/* 1250 */ mul.s  $f10, $f0, $f8
/* 1254 */ trunc.w.s $f16, $f10
/* 1258 */ mfc1   $a0, $f16
/* 125C */ nop
/* 1260 */ sll    $t8, $a0, 16
/* 1264 */ jalr   $t9
/* 1268 */ sra    $a0, $t8, 16
/* 126C */ lw     $gp, 0x58($sp)
/* 1270 */ mtc1   $v0, $f6
/* 1274 */ lw     $at, GOT_ro($gp)
/* 1278 */ cvt.s.w $f18, $f6
/* 127C */ lwc1   $f4, %lo(ro_C4)($at)
/* 1280 */ lui    $at, 0xBF80
/* 1284 */ div.s  $f0, $f18, $f4
/* 1288 */ c.lt.s $f0, $f22
/* 128C */ mov.s  $f28, $f0
/* 1290 */ bc1fl  .L1398
/* 1294 */ lw     $s0, 0x0($s1)
/* 1298 */ mtc1   $at, $f8
/* 129C */ lw     $s0, 0x0($s1)
/* 12A0 */ lui    $at, 0x4F80
/* 12A4 */ mul.s  $f28, $f0, $f8
/* 12A8 */ lbu    $t0, 0x7E($s0)
/* 12AC */ mtc1   $t0, $f10
/* 12B0 */ sub.s  $f18, $f24, $f28
/* 12B4 */ bgez   $t0, .L12C8
/* 12B8 */ cvt.s.w $f16, $f10
/* 12BC */ mtc1   $at, $f6
/* 12C0 */ nop
/* 12C4 */ add.s  $f16, $f16, $f6
.L12C8:
/* 12C8 */ lbu    $t1, 0x7B($s0)
/* 12CC */ mul.s  $f4, $f16, $f18
/* 12D0 */ lui    $at, 0x4F80
/* 12D4 */ mtc1   $t1, $f8
/* 12D8 */ bgez   $t1, .L12EC
/* 12DC */ cvt.s.w $f10, $f8
/* 12E0 */ mtc1   $at, $f6
/* 12E4 */ nop
/* 12E8 */ add.s  $f10, $f10, $f6
.L12EC:
/* 12EC */ sub.s  $f16, $f10, $f4
/* 12F0 */ addiu  $t3, $zero, 0x1
/* 12F4 */ lui    $at, 0x4F00
/* 12F8 */ cfc1   $t2, $31
/* 12FC */ ctc1   $t3, $31
/* 1300 */ nop
/* 1304 */ cvt.w.s $f18, $f16
/* 1308 */ cfc1   $t3, $31
/* 130C */ nop
/* 1310 */ andi   $t3, $t3, 0x78
/* 1314 */ beql   $t3, $zero, .L1364
/* 1318 */ mfc1   $t3, $f18
/* 131C */ mtc1   $at, $f18
/* 1320 */ addiu  $t3, $zero, 0x1
/* 1324 */ sub.s  $f18, $f16, $f18
/* 1328 */ ctc1   $t3, $31
/* 132C */ nop
/* 1330 */ cvt.w.s $f18, $f18
/* 1334 */ cfc1   $t3, $31
/* 1338 */ nop
/* 133C */ andi   $t3, $t3, 0x78
/* 1340 */ bnez   $t3, .L1358
/* 1344 */ nop
/* 1348 */ mfc1   $t3, $f18
/* 134C */ lui    $at, 0x8000
/* 1350 */ b      .L1370
/* 1354 */ or     $t3, $t3, $at
.L1358:
/* 1358 */ b      .L1370
/* 135C */ addiu  $t3, $zero, -0x1
/* 1360 */ mfc1   $t3, $f18
.L1364:
/* 1364 */ nop
/* 1368 */ bltz   $t3, .L1358
/* 136C */ nop
.L1370:
/* 1370 */ sb     $t3, 0x8($s0)
/* 1374 */ lw     $s0, 0x0($s1)
/* 1378 */ ctc1   $t2, $31
/* 137C */ lbu    $v0, 0x9($s0)
/* 1380 */ lbu    $t4, 0x8($s0)
/* 1384 */ slt    $at, $t4, $v0
/* 1388 */ beql   $at, $zero, .L1398
/* 138C */ lw     $s0, 0x0($s1)
/* 1390 */ sb     $v0, 0x8($s0)
/* 1394 */ lw     $s0, 0x0($s1)
.L1398:
/* 1398 */ lbu    $v0, 0x6A($s0)
/* 139C */ andi   $t5, $v0, 0x40
/* 13A0 */ beqz   $t5, .L13E4
/* 13A4 */ andi   $t6, $v0, 0x10
/* 13A8 */ lwc1   $f8, 0x10($s0)
/* 13AC */ lwc1   $f6, 0x54($s0)
/* 13B0 */ add.s  $f10, $f8, $f6
/* 13B4 */ swc1   $f10, 0x10($s0)
/* 13B8 */ lw     $s0, 0x0($s1)
/* 13BC */ lwc1   $f4, 0x14($s0)
/* 13C0 */ lwc1   $f16, 0x58($s0)
/* 13C4 */ add.s  $f18, $f4, $f16
/* 13C8 */ swc1   $f18, 0x14($s0)
/* 13CC */ lw     $s0, 0x0($s1)
/* 13D0 */ lwc1   $f8, 0x18($s0)
/* 13D4 */ lwc1   $f6, 0x5C($s0)
/* 13D8 */ add.s  $f10, $f8, $f6
/* 13DC */ b      .L1840
/* 13E0 */ swc1   $f10, 0x18($s0)
.L13E4:
/* 13E4 */ beqz   $t6, .L1840
/* 13E8 */ nop
/* 13EC */ lw     $t7, 0x3C($s0)
/* 13F0 */ beqz   $t7, .L1840
/* 13F4 */ nop
/* 13F8 */ lw     $v1, 0x1C($s0)
/* 13FC */ andi   $t8, $v0, 0x4
/* 1400 */ beqz   $v1, .L1840
/* 1404 */ nop
/* 1408 */ beql   $t8, $zero, .L14AC
/* 140C */ lwc1   $f4, 0x54($s0)
/* 1410 */ lh     $t9, 0x0($v1)
/* 1414 */ addiu  $a0, $sp, 0x88
/* 1418 */ addiu  $a1, $sp, 0x7C
/* 141C */ sh     $t9, 0x88($sp)
/* 1420 */ lw     $t0, 0x1C($s0)
/* 1424 */ lw     $t9, GOT_vec3fRotate($gp)
/* 1428 */ lh     $t1, 0x2($t0)
/* 142C */ sh     $t1, 0x8A($sp)
/* 1430 */ lw     $t2, 0x1C($s0)
/* 1434 */ lh     $t3, 0x4($t2)
/* 1438 */ sh     $t3, 0x8C($sp)
/* 143C */ lwc1   $f4, 0x54($s0)
/* 1440 */ swc1   $f4, 0x7C($sp)
/* 1444 */ lwc1   $f16, 0x58($s0)
/* 1448 */ swc1   $f16, 0x80($sp)
/* 144C */ lwc1   $f18, 0x5C($s0)
/* 1450 */ jalr   $t9
/* 1454 */ swc1   $f18, 0x84($sp)
/* 1458 */ lw     $s0, 0x0($s1)
/* 145C */ lwc1   $f8, 0x7C($sp)
/* 1460 */ lw     $gp, 0x58($sp)
/* 1464 */ lw     $t4, 0x1C($s0)
/* 1468 */ lwc1   $f6, 0x18($t4)
/* 146C */ add.s  $f10, $f8, $f6
/* 1470 */ swc1   $f10, 0x10($s0)
/* 1474 */ lw     $s0, 0x0($s1)
/* 1478 */ lwc1   $f4, 0x80($sp)
/* 147C */ lw     $t5, 0x1C($s0)
/* 1480 */ lwc1   $f16, 0x1C($t5)
/* 1484 */ add.s  $f18, $f4, $f16
/* 1488 */ swc1   $f18, 0x14($s0)
/* 148C */ lw     $s0, 0x0($s1)
/* 1490 */ lwc1   $f8, 0x84($sp)
/* 1494 */ lw     $t6, 0x1C($s0)
/* 1498 */ lwc1   $f6, 0x20($t6)
/* 149C */ add.s  $f10, $f8, $f6
/* 14A0 */ b      .L14E8
/* 14A4 */ swc1   $f10, 0x18($s0)
/* 14A8 */ lwc1   $f4, 0x54($s0)
.L14AC:
/* 14AC */ lwc1   $f16, 0x18($v1)
/* 14B0 */ add.s  $f18, $f4, $f16
/* 14B4 */ swc1   $f18, 0x10($s0)
/* 14B8 */ lw     $s0, 0x0($s1)
/* 14BC */ lw     $t7, 0x1C($s0)
/* 14C0 */ lwc1   $f8, 0x58($s0)
/* 14C4 */ lwc1   $f6, 0x1C($t7)
/* 14C8 */ add.s  $f10, $f8, $f6
/* 14CC */ swc1   $f10, 0x14($s0)
/* 14D0 */ lw     $s0, 0x0($s1)
/* 14D4 */ lw     $t8, 0x1C($s0)
/* 14D8 */ lwc1   $f4, 0x5C($s0)
/* 14DC */ lwc1   $f16, 0x20($t8)
/* 14E0 */ add.s  $f18, $f4, $f16
/* 14E4 */ swc1   $f18, 0x18($s0)
.L14E8:
/* 14E8 */ lw     $s0, 0x0($s1)
/* 14EC */ lwc1   $f8, 0x10($s0)
/* 14F0 */ swc1   $f8, 0x0($s2)
/* 14F4 */ lwc1   $f6, 0x14($s0)
/* 14F8 */ swc1   $f6, 0x4($s2)
/* 14FC */ lwc1   $f10, 0x18($s0)
/* 1500 */ swc1   $f10, 0x8($s2)
/* 1504 */ lbu    $v0, 0x6B($s0)
/* 1508 */ andi   $t9, $v0, 0x40
/* 150C */ beqz   $t9, .L1824
/* 1510 */ or     $v0, $t9, $zero
/* 1514 */ lh     $v1, 0x0($s3)
/* 1518 */ slti   $at, $v1, 0x4
/* 151C */ beqz   $at, .L1824
/* 1520 */ addiu  $t0, $v1, 0x1
/* 1524 */ lw     $at, GOT_D_80092A70($gp)
/* 1528 */ sh     $t0, 0x0($s3)
/* 152C */ lwc1   $f4, 0x10($s0)
/* 1530 */ lwc1   $f16, 0x0($at)
/* 1534 */ lh     $t1, 0x0($s3)
/* 1538 */ lw     $t3, GOT_bss($gp)
/* 153C */ sub.s  $f18, $f4, $f16
/* 1540 */ sll    $t2, $t1, 5
/* 1544 */ addiu  $t3, $t3, %lo(bss_178)
/* 1548 */ addu   $v0, $t2, $t3
/* 154C */ swc1   $f18, -0x20($v0)
/* 1550 */ lwc1   $f8, 0x14($s0)
/* 1554 */ lw     $at, GOT_D_80092A74($gp)
/* 1558 */ swc1   $f8, -0x1C($v0)
/* 155C */ lwc1   $f6, 0x18($s0)
/* 1560 */ lwc1   $f10, 0x0($at)
/* 1564 */ sub.s  $f4, $f6, $f10
/* 1568 */ swc1   $f4, -0x18($v0)
/* 156C */ lbu    $t4, 0xB($s0)
/* 1570 */ sll    $t5, $t4, 1
/* 1574 */ mtc1   $t5, $f16
/* 1578 */ nop
/* 157C */ cvt.s.w $f18, $f16
/* 1580 */ swc1   $f18, -0x8($v0)
/* 1584 */ lbu    $t6, 0xA($s0)
/* 1588 */ sll    $t7, $t6, 1
/* 158C */ mtc1   $t7, $f8
/* 1590 */ nop
/* 1594 */ cvt.s.w $f6, $f8
/* 1598 */ swc1   $f6, -0x4($v0)
/* 159C */ lwc1   $f10, 0x10($s0)
/* 15A0 */ swc1   $f10, 0x0($s2)
/* 15A4 */ lwc1   $f4, 0x14($s0)
/* 15A8 */ swc1   $f4, 0x4($s2)
/* 15AC */ lwc1   $f16, 0x18($s0)
/* 15B0 */ swc1   $f16, 0x8($s2)
/* 15B4 */ lbu    $t8, 0x6A($s0)
/* 15B8 */ andi   $t9, $t8, 0x8
/* 15BC */ beql   $t9, $zero, .L16B4
/* 15C0 */ lbu    $t6, 0x76($s0)
/* 15C4 */ lbu    $t0, 0x76($s0)
/* 15C8 */ sub.s  $f0, $f24, $f28
/* 15CC */ lui    $at, 0x4F80
/* 15D0 */ mtc1   $t0, $f18
/* 15D4 */ bgez   $t0, .L15E8
/* 15D8 */ cvt.s.w $f8, $f18
/* 15DC */ mtc1   $at, $f6
/* 15E0 */ nop
/* 15E4 */ add.s  $f8, $f8, $f6
.L15E8:
/* 15E8 */ lbu    $t1, 0x7E($s0)
/* 15EC */ lui    $at, 0x4F80
/* 15F0 */ mtc1   $t1, $f10
/* 15F4 */ bgez   $t1, .L1608
/* 15F8 */ cvt.s.w $f4, $f10
/* 15FC */ mtc1   $at, $f16
/* 1600 */ nop
/* 1604 */ add.s  $f4, $f4, $f16
.L1608:
/* 1608 */ mul.s  $f18, $f4, $f0
/* 160C */ lui    $at, 0x4F80
/* 1610 */ sub.s  $f6, $f8, $f18
/* 1614 */ swc1   $f6, -0x14($v0)
/* 1618 */ lbu    $t2, 0x77($s0)
/* 161C */ mtc1   $t2, $f10
/* 1620 */ bgez   $t2, .L1634
/* 1624 */ cvt.s.w $f16, $f10
/* 1628 */ mtc1   $at, $f4
/* 162C */ nop
/* 1630 */ add.s  $f16, $f16, $f4
.L1634:
/* 1634 */ lbu    $t3, 0x7E($s0)
/* 1638 */ lui    $at, 0x4F80
/* 163C */ mtc1   $t3, $f8
/* 1640 */ bgez   $t3, .L1654
/* 1644 */ cvt.s.w $f18, $f8
/* 1648 */ mtc1   $at, $f6
/* 164C */ nop
/* 1650 */ add.s  $f18, $f18, $f6
.L1654:
/* 1654 */ mul.s  $f10, $f18, $f0
/* 1658 */ lui    $at, 0x4F80
/* 165C */ sub.s  $f4, $f16, $f10
/* 1660 */ swc1   $f4, -0x10($v0)
/* 1664 */ lbu    $t4, 0x78($s0)
/* 1668 */ mtc1   $t4, $f8
/* 166C */ bgez   $t4, .L1680
/* 1670 */ cvt.s.w $f6, $f8
/* 1674 */ mtc1   $at, $f18
/* 1678 */ nop
/* 167C */ add.s  $f6, $f6, $f18
.L1680:
/* 1680 */ lbu    $t5, 0x7E($s0)
/* 1684 */ lui    $at, 0x4F80
/* 1688 */ mtc1   $t5, $f16
/* 168C */ bgez   $t5, .L16A0
/* 1690 */ cvt.s.w $f10, $f16
/* 1694 */ mtc1   $at, $f4
/* 1698 */ nop
/* 169C */ add.s  $f10, $f10, $f4
.L16A0:
/* 16A0 */ mul.s  $f8, $f10, $f0
/* 16A4 */ sub.s  $f18, $f6, $f8
/* 16A8 */ b      .L171C
/* 16AC */ swc1   $f18, -0xC($v0)
/* 16B0 */ lbu    $t6, 0x76($s0)
.L16B4:
/* 16B4 */ lui    $at, 0x4F80
/* 16B8 */ mtc1   $t6, $f16
/* 16BC */ bgez   $t6, .L16D0
/* 16C0 */ cvt.s.w $f4, $f16
/* 16C4 */ mtc1   $at, $f10
/* 16C8 */ nop
/* 16CC */ add.s  $f4, $f4, $f10
.L16D0:
/* 16D0 */ swc1   $f4, -0x14($v0)
/* 16D4 */ lbu    $t7, 0x77($s0)
/* 16D8 */ lui    $at, 0x4F80
/* 16DC */ mtc1   $t7, $f6
/* 16E0 */ bgez   $t7, .L16F4
/* 16E4 */ cvt.s.w $f8, $f6
/* 16E8 */ mtc1   $at, $f18
/* 16EC */ nop
/* 16F0 */ add.s  $f8, $f8, $f18
.L16F4:
/* 16F4 */ swc1   $f8, -0x10($v0)
/* 16F8 */ lbu    $t8, 0x78($s0)
/* 16FC */ lui    $at, 0x4F80
/* 1700 */ mtc1   $t8, $f16
/* 1704 */ bgez   $t8, .L1718
/* 1708 */ cvt.s.w $f10, $f16
/* 170C */ mtc1   $at, $f4
/* 1710 */ nop
/* 1714 */ add.s  $f10, $f10, $f4
.L1718:
/* 1718 */ swc1   $f10, -0xC($v0)
.L171C:
/* 171C */ c.eq.s $f20, $f24
/* 1720 */ nop
/* 1724 */ bc1tl  .L1794
/* 1728 */ lwc1   $f0, -0x14($v0)
/* 172C */ lwc1   $f6, -0x14($v0)
/* 1730 */ lwc1   $f10, -0x10($v0)
/* 1734 */ mul.s  $f18, $f6, $f20
/* 1738 */ trunc.w.s $f8, $f18
/* 173C */ mul.s  $f6, $f10, $f20
/* 1740 */ mfc1   $t0, $f8
/* 1744 */ nop
/* 1748 */ mtc1   $t0, $f16
/* 174C */ trunc.w.s $f18, $f6
/* 1750 */ cvt.s.w $f4, $f16
/* 1754 */ mfc1   $t2, $f18
/* 1758 */ nop
/* 175C */ mtc1   $t2, $f8
/* 1760 */ swc1   $f4, -0x14($v0)
/* 1764 */ lwc1   $f4, -0xC($v0)
/* 1768 */ cvt.s.w $f16, $f8
/* 176C */ mul.s  $f10, $f4, $f20
/* 1770 */ swc1   $f16, -0x10($v0)
/* 1774 */ trunc.w.s $f6, $f10
/* 1778 */ mfc1   $t4, $f6
/* 177C */ nop
/* 1780 */ mtc1   $t4, $f18
/* 1784 */ nop
/* 1788 */ cvt.s.w $f8, $f18
/* 178C */ swc1   $f8, -0xC($v0)
/* 1790 */ lwc1   $f0, -0x14($v0)
.L1794:
/* 1794 */ c.lt.s $f26, $f0
/* 1798 */ nop
/* 179C */ bc1fl  .L17B0
/* 17A0 */ c.lt.s $f0, $f22
/* 17A4 */ b      .L17C0
/* 17A8 */ swc1   $f26, -0x14($v0)
/* 17AC */ c.lt.s $f0, $f22
.L17B0:
/* 17B0 */ nop
/* 17B4 */ bc1fl  .L17C4
/* 17B8 */ lwc1   $f0, -0x10($v0)
/* 17BC */ swc1   $f22, -0x14($v0)
.L17C0:
/* 17C0 */ lwc1   $f0, -0x10($v0)
.L17C4:
/* 17C4 */ c.lt.s $f26, $f0
/* 17C8 */ nop
/* 17CC */ bc1fl  .L17E0
/* 17D0 */ c.lt.s $f0, $f22
/* 17D4 */ b      .L17F0
/* 17D8 */ swc1   $f26, -0x10($v0)
/* 17DC */ c.lt.s $f0, $f22
.L17E0:
/* 17E0 */ nop
/* 17E4 */ bc1fl  .L17F4
/* 17E8 */ lwc1   $f0, -0xC($v0)
/* 17EC */ swc1   $f22, -0x10($v0)
.L17F0:
/* 17F0 */ lwc1   $f0, -0xC($v0)
.L17F4:
/* 17F4 */ c.lt.s $f26, $f0
/* 17F8 */ nop
/* 17FC */ bc1fl  .L1810
/* 1800 */ c.lt.s $f0, $f22
/* 1804 */ b      .L1840
/* 1808 */ swc1   $f26, -0xC($v0)
/* 180C */ c.lt.s $f0, $f22
.L1810:
/* 1810 */ nop
/* 1814 */ bc1f   .L1840
/* 1818 */ nop
/* 181C */ b      .L1840
/* 1820 */ swc1   $f22, -0xC($v0)
.L1824:
/* 1824 */ beqz   $v0, .L1840
/* 1828 */ nop
/* 182C */ lw     $t9, GOT_func_80060B20($gp)
/* 1830 */ lw     $a0, GOT_ro($gp)
/* 1834 */ jalr   $t9
/* 1838 */ addiu  $a0, $a0, %lo(ro_0)
/* 183C */ lw     $gp, 0x58($sp)
.L1840:
/* 1840 */ lw     $t5, GOT_bss($gp)
/* 1844 */ addiu  $s1, $s1, 0x4
/* 1848 */ addiu  $t5, $t5, %lo(bss_78)
/* 184C */ bnel   $s1, $t5, .LDDC
/* 1850 */ lw     $s0, 0x0($s1)
/* 1854 */ swc1   $f28, 0x78($sp)
/* 1858 */ lw     $ra, 0x5C($sp)
/* 185C */ ldc1   $f20, 0x10($sp)
/* 1860 */ ldc1   $f22, 0x18($sp)
/* 1864 */ ldc1   $f24, 0x20($sp)
/* 1868 */ ldc1   $f26, 0x28($sp)
/* 186C */ ldc1   $f28, 0x30($sp)
/* 1870 */ ldc1   $f30, 0x38($sp)
/* 1874 */ lw     $s0, 0x44($sp)
/* 1878 */ lw     $s1, 0x48($sp)
/* 187C */ lw     $s2, 0x4C($sp)
/* 1880 */ lw     $s3, 0x50($sp)
/* 1884 */ lw     $s4, 0x54($sp)
/* 1888 */ jr     $ra
/* 188C */ addiu  $sp, $sp, 0xA8

# Allocates a light in a free place and fills in its record.
glabel newlfxCreate
/* 1890 */ lui    $gp, 0x0
/* 1894 */ ori    $gp, $gp, 0x0
/* 1898 */ nop
/* 189C */ addiu  $sp, $sp, -0x48
/* 18A0 */ sw     $s0, 0x24($sp)
/* 18A4 */ or     $s0, $a0, $zero
/* 18A8 */ sw     $ra, 0x2C($sp)
/* 18AC */ sw     $gp, 0x28($sp)
/* 18B0 */ sw     $a1, 0x4C($sp)
/* 18B4 */ sw     $a2, 0x50($sp)
/* 18B8 */ sw     $a3, 0x54($sp)
/* 18BC */ lw     $t7, GOT_bss($gp)
/* 18C0 */ sll    $t6, $zero, 2
/* 18C4 */ or     $v0, $zero, $zero
/* 18C8 */ addiu  $t7, $t7, %lo(bss_0)
/* 18CC */ or     $a1, $zero, $zero
/* 18D0 */ addu   $v1, $t6, $t7
/* 18D4 */ lw     $t8, 0x0($v1)
.L18D8:
/* 18D8 */ addiu  $v0, $v0, 0x1
/* 18DC */ slti   $at, $v0, 0x1D
/* 18E0 */ bnez   $t8, .L18EC
/* 18E4 */ nop
/* 18E8 */ addiu  $a1, $zero, 0x1
.L18EC:
/* 18EC */ beqz   $at, .L18FC
/* 18F0 */ addiu  $v1, $v1, 0x4
/* 18F4 */ beql   $a1, $zero, .L18D8
/* 18F8 */ lw     $t8, 0x0($v1)
.L18FC:
/* 18FC */ beqz   $a1, .L1E9C
/* 1900 */ addiu  $v0, $v0, -0x1
/* 1904 */ lw     $t0, GOT_bss($gp)
/* 1908 */ sll    $t9, $v0, 2
/* 190C */ addiu  $a0, $zero, 0x80
/* 1910 */ addiu  $t0, $t0, %lo(bss_0)
/* 1914 */ addu   $v1, $t9, $t0
/* 1918 */ lw     $t9, GOT_mmAlloc($gp)
/* 191C */ sw     $v1, 0x38($sp)
/* 1920 */ addiu  $a1, $zero, 0x12
/* 1924 */ jalr   $t9
/* 1928 */ or     $a2, $zero, $zero
/* 192C */ lw     $v1, 0x38($sp)
/* 1930 */ lw     $gp, 0x28($sp)
/* 1934 */ beqz   $v0, .L1E9C
/* 1938 */ sw     $v0, 0x0($v1)
/* 193C */ lbu    $t1, 0x1B($s0)
/* 1940 */ lw     $t5, GOT_D_800B1845($gp)
/* 1944 */ sh     $t1, 0x68($v0)
/* 1948 */ lw     $t4, 0x0($v1)
/* 194C */ lhu    $t3, 0x10($s0)
/* 1950 */ sw     $t3, 0x34($t4)
/* 1954 */ lw     $t6, 0x0($v1)
/* 1958 */ lbu    $t5, 0x0($t5)
/* 195C */ sw     $t5, 0x38($t6)
/* 1960 */ lw     $t8, 0x0($v1)
/* 1964 */ lw     $t7, 0x5C($sp)
/* 1968 */ sw     $t7, 0x20($t8)
/* 196C */ lw     $t0, 0x0($v1)
/* 1970 */ lbu    $t9, 0x12($s0)
/* 1974 */ sb     $t9, 0x6A($t0)
/* 1978 */ lw     $t2, 0x0($v1)
/* 197C */ lbu    $t1, 0x13($s0)
/* 1980 */ sb     $t1, 0x6B($t2)
/* 1984 */ lw     $t4, 0x0($v1)
/* 1988 */ lbu    $t3, 0x14($s0)
/* 198C */ sb     $t3, 0x6C($t4)
/* 1990 */ lw     $t6, 0x0($v1)
/* 1994 */ lhu    $t5, 0x0($s0)
/* 1998 */ sw     $t5, 0x28($t6)
/* 199C */ lw     $t8, 0x0($v1)
/* 19A0 */ lhu    $t7, 0x0($s0)
/* 19A4 */ sw     $t7, 0x2C($t8)
/* 19A8 */ lh     $t9, 0x4($s0)
/* 19AC */ lw     $t0, 0x0($v1)
/* 19B0 */ mtc1   $t9, $f4
/* 19B4 */ nop
/* 19B8 */ cvt.s.w $f6, $f4
/* 19BC */ swc1   $f6, 0x54($t0)
/* 19C0 */ lh     $t1, 0x6($s0)
/* 19C4 */ lw     $t2, 0x0($v1)
/* 19C8 */ mtc1   $t1, $f8
/* 19CC */ nop
/* 19D0 */ cvt.s.w $f10, $f8
/* 19D4 */ swc1   $f10, 0x58($t2)
/* 19D8 */ lh     $t3, 0x8($s0)
/* 19DC */ lw     $t4, 0x0($v1)
/* 19E0 */ lw     $a2, 0x58($sp)
/* 19E4 */ mtc1   $t3, $f16
/* 19E8 */ nop
/* 19EC */ cvt.s.w $f18, $f16
/* 19F0 */ swc1   $f18, 0x5C($t4)
/* 19F4 */ lw     $t6, 0x0($v1)
/* 19F8 */ lbu    $t5, 0x15($s0)
/* 19FC */ sb     $t5, 0x73($t6)
/* 1A00 */ lw     $t8, 0x0($v1)
/* 1A04 */ lbu    $t7, 0x16($s0)
/* 1A08 */ sb     $t7, 0x74($t8)
/* 1A0C */ lw     $t0, 0x0($v1)
/* 1A10 */ lbu    $t9, 0x17($s0)
/* 1A14 */ sb     $t9, 0x75($t0)
/* 1A18 */ lw     $t2, 0x0($v1)
/* 1A1C */ lbu    $t1, 0x18($s0)
/* 1A20 */ sb     $t1, 0x76($t2)
/* 1A24 */ lw     $t4, 0x0($v1)
/* 1A28 */ lbu    $t3, 0x19($s0)
/* 1A2C */ sb     $t3, 0x77($t4)
/* 1A30 */ lw     $t6, 0x0($v1)
/* 1A34 */ lbu    $t5, 0x1A($s0)
/* 1A38 */ sb     $t5, 0x78($t6)
/* 1A3C */ lw     $t8, 0x0($v1)
/* 1A40 */ lbu    $t7, 0x1C($s0)
/* 1A44 */ beqz   $a2, .L1A54
/* 1A48 */ sw     $t7, 0x3C($t8)
/* 1A4C */ lw     $t9, 0x0($v1)
/* 1A50 */ sw     $a2, 0x1C($t9)
.L1A54:
/* 1A54 */ lw     $t9, GOT_mathRnd($gp)
/* 1A58 */ or     $a0, $zero, $zero
/* 1A5C */ addiu  $a1, $zero, 0xB4
/* 1A60 */ jalr   $t9
/* 1A64 */ sw     $v1, 0x38($sp)
/* 1A68 */ mtc1   $v0, $f4
/* 1A6C */ lw     $v1, 0x38($sp)
/* 1A70 */ lw     $gp, 0x28($sp)
/* 1A74 */ cvt.s.w $f6, $f4
/* 1A78 */ lw     $t0, 0x0($v1)
/* 1A7C */ swc1   $f6, 0x40($t0)
/* 1A80 */ lw     $t9, GOT_mathRnd($gp)
/* 1A84 */ lbu    $a1, 0x1D($s0)
/* 1A88 */ lbu    $a0, 0x1E($s0)
/* 1A8C */ jalr   $t9
/* 1A90 */ nop
/* 1A94 */ lw     $v1, 0x38($sp)
/* 1A98 */ lw     $gp, 0x28($sp)
/* 1A9C */ lw     $a2, 0x58($sp)
/* 1AA0 */ lw     $t1, 0x0($v1)
/* 1AA4 */ addiu  $at, $zero, 0xA
/* 1AA8 */ sb     $v0, 0x7E($t1)
/* 1AAC */ lbu    $a0, 0x22($s0)
/* 1AB0 */ bne    $a0, $at, .L1ACC
/* 1AB4 */ nop
/* 1AB8 */ lw     $at, GOT_ro($gp)
/* 1ABC */ lw     $t2, 0x0($v1)
/* 1AC0 */ lwc1   $f8, %lo(ro_C8)($at)
/* 1AC4 */ b      .L1B5C
/* 1AC8 */ swc1   $f8, 0x44($t2)
.L1ACC:
/* 1ACC */ beqz   $a0, .L1B14
/* 1AD0 */ nop
/* 1AD4 */ mtc1   $a0, $f10
/* 1AD8 */ lui    $at, 0x4F80
/* 1ADC */ bgez   $a0, .L1AF0
/* 1AE0 */ cvt.s.w $f16, $f10
/* 1AE4 */ mtc1   $at, $f18
/* 1AE8 */ nop
/* 1AEC */ add.s  $f16, $f16, $f18
.L1AF0:
/* 1AF0 */ lui    $at, 0x4270
/* 1AF4 */ mtc1   $at, $f4
/* 1AF8 */ lui    $at, 0x3F80
/* 1AFC */ mtc1   $at, $f8
/* 1B00 */ mul.s  $f6, $f16, $f4
/* 1B04 */ lw     $t3, 0x0($v1)
/* 1B08 */ div.s  $f10, $f8, $f6
/* 1B0C */ b      .L1B5C
/* 1B10 */ swc1   $f10, 0x44($t3)
.L1B14:
/* 1B14 */ lw     $t9, GOT_mathRnd($gp)
/* 1B18 */ addiu  $a0, $zero, 0x1
/* 1B1C */ addiu  $a1, $zero, 0xA
/* 1B20 */ jalr   $t9
/* 1B24 */ sw     $v1, 0x38($sp)
/* 1B28 */ mtc1   $v0, $f18
/* 1B2C */ lui    $at, 0x4270
/* 1B30 */ mtc1   $at, $f4
/* 1B34 */ cvt.s.w $f16, $f18
/* 1B38 */ lui    $at, 0x3F80
/* 1B3C */ mtc1   $at, $f6
/* 1B40 */ lw     $v1, 0x38($sp)
/* 1B44 */ lw     $gp, 0x28($sp)
/* 1B48 */ lw     $a2, 0x58($sp)
/* 1B4C */ mul.s  $f8, $f16, $f4
/* 1B50 */ lw     $t4, 0x0($v1)
/* 1B54 */ div.s  $f10, $f6, $f8
/* 1B58 */ swc1   $f10, 0x44($t4)
.L1B5C:
/* 1B5C */ lbu    $t5, 0x22($s0)
/* 1B60 */ lw     $t6, 0x0($v1)
/* 1B64 */ sb     $t5, 0x7F($t6)
/* 1B68 */ lw     $t8, 0x0($v1)
/* 1B6C */ lbu    $t7, 0x1D($s0)
/* 1B70 */ sb     $t7, 0x7B($t8)
/* 1B74 */ lw     $t0, 0x0($v1)
/* 1B78 */ lbu    $t9, 0x1E($s0)
/* 1B7C */ sb     $t9, 0x7C($t0)
/* 1B80 */ lw     $t2, 0x0($v1)
/* 1B84 */ lh     $t1, 0xA($s0)
/* 1B88 */ sb     $t1, 0x6($t2)
/* 1B8C */ lw     $t4, 0x0($v1)
/* 1B90 */ lh     $t3, 0xC($s0)
/* 1B94 */ sb     $t3, 0x7($t4)
/* 1B98 */ lw     $t6, 0x0($v1)
/* 1B9C */ lbu    $t5, 0x1D($s0)
/* 1BA0 */ sb     $t5, 0x8($t6)
/* 1BA4 */ lw     $t8, 0x0($v1)
/* 1BA8 */ lbu    $t7, 0x1E($s0)
/* 1BAC */ sb     $t7, 0x9($t8)
/* 1BB0 */ lw     $t0, 0x0($v1)
/* 1BB4 */ lbu    $t9, 0x1F($s0)
/* 1BB8 */ sb     $t9, 0xA($t0)
/* 1BBC */ lw     $t2, 0x0($v1)
/* 1BC0 */ lbu    $t1, 0x20($s0)
/* 1BC4 */ sb     $t1, 0xB($t2)
/* 1BC8 */ lw     $t3, 0x0($v1)
/* 1BCC */ sb     $zero, 0xC($t3)
/* 1BD0 */ lw     $t5, 0x0($v1)
/* 1BD4 */ lbu    $t4, 0x23($s0)
/* 1BD8 */ sb     $t4, 0x7D($t5)
/* 1BDC */ lbu    $v0, 0x12($s0)
/* 1BE0 */ lwc1   $f18, 0x4C($sp)
/* 1BE4 */ andi   $t6, $v0, 0x40
/* 1BE8 */ beqz   $t6, .L1C14
/* 1BEC */ andi   $t0, $v0, 0x10
/* 1BF0 */ lw     $t7, 0x0($v1)
/* 1BF4 */ swc1   $f18, 0x10($t7)
/* 1BF8 */ lw     $t8, 0x0($v1)
/* 1BFC */ lwc1   $f16, 0x50($sp)
/* 1C00 */ swc1   $f16, 0x14($t8)
/* 1C04 */ lw     $t9, 0x0($v1)
/* 1C08 */ lwc1   $f4, 0x54($sp)
/* 1C0C */ b      .L1CE8
/* 1C10 */ swc1   $f4, 0x18($t9)
.L1C14:
/* 1C14 */ beql   $t0, $zero, .L1C8C
/* 1C18 */ lh     $t7, 0x4($s0)
/* 1C1C */ beql   $a2, $zero, .L1C8C
/* 1C20 */ lh     $t7, 0x4($s0)
/* 1C24 */ lh     $t1, 0x4($s0)
/* 1C28 */ lwc1   $f6, 0xC($a2)
/* 1C2C */ lw     $t2, 0x0($v1)
/* 1C30 */ mtc1   $t1, $f8
/* 1C34 */ nop
/* 1C38 */ cvt.s.w $f10, $f8
/* 1C3C */ add.s  $f18, $f6, $f10
/* 1C40 */ swc1   $f18, 0x10($t2)
/* 1C44 */ lh     $t3, 0x6($s0)
/* 1C48 */ lwc1   $f16, 0x10($a2)
/* 1C4C */ lw     $t4, 0x0($v1)
/* 1C50 */ mtc1   $t3, $f4
/* 1C54 */ nop
/* 1C58 */ cvt.s.w $f8, $f4
/* 1C5C */ add.s  $f6, $f16, $f8
/* 1C60 */ swc1   $f6, 0x14($t4)
/* 1C64 */ lh     $t5, 0x8($s0)
/* 1C68 */ lwc1   $f10, 0x14($a2)
/* 1C6C */ lw     $t6, 0x0($v1)
/* 1C70 */ mtc1   $t5, $f18
/* 1C74 */ nop
/* 1C78 */ cvt.s.w $f4, $f18
/* 1C7C */ add.s  $f16, $f10, $f4
/* 1C80 */ b      .L1CE8
/* 1C84 */ swc1   $f16, 0x18($t6)
/* 1C88 */ lh     $t7, 0x4($s0)
.L1C8C:
/* 1C8C */ lwc1   $f18, 0x4C($sp)
/* 1C90 */ lw     $t8, 0x0($v1)
/* 1C94 */ mtc1   $t7, $f8
/* 1C98 */ nop
/* 1C9C */ cvt.s.w $f6, $f8
/* 1CA0 */ add.s  $f10, $f6, $f18
/* 1CA4 */ swc1   $f10, 0x10($t8)
/* 1CA8 */ lh     $t9, 0x6($s0)
/* 1CAC */ lwc1   $f8, 0x50($sp)
/* 1CB0 */ lw     $t0, 0x0($v1)
/* 1CB4 */ mtc1   $t9, $f4
/* 1CB8 */ nop
/* 1CBC */ cvt.s.w $f16, $f4
/* 1CC0 */ add.s  $f6, $f16, $f8
/* 1CC4 */ swc1   $f6, 0x14($t0)
/* 1CC8 */ lh     $t1, 0x8($s0)
/* 1CCC */ lwc1   $f4, 0x54($sp)
/* 1CD0 */ lw     $t2, 0x0($v1)
/* 1CD4 */ mtc1   $t1, $f18
/* 1CD8 */ nop
/* 1CDC */ cvt.s.w $f10, $f18
/* 1CE0 */ add.s  $f16, $f10, $f4
/* 1CE4 */ swc1   $f16, 0x18($t2)
.L1CE8:
/* 1CE8 */ lhu    $t3, 0x0($s0)
/* 1CEC */ addiu  $t2, $zero, -0x1
/* 1CF0 */ blezl  $t3, .L1D9C
/* 1CF4 */ lw     $t7, 0x0($v1)
/* 1CF8 */ lw     $a1, GOT_D_80092C3C($gp)
/* 1CFC */ mtc1   $zero, $f0
/* 1D00 */ addiu  $t4, $zero, 0x1
/* 1D04 */ lwc1   $f8, 0x0($a1)
/* 1D08 */ c.le.s $f8, $f0
/* 1D0C */ nop
/* 1D10 */ bc1fl  .L1DA4
/* 1D14 */ lbu    $t8, 0x12($s0)
/* 1D18 */ lw     $at, GOT_data($gp)
/* 1D1C */ lw     $a2, GOT_data($gp)
/* 1D20 */ lw     $a0, GOT_D_800BB198($gp)
/* 1D24 */ sw     $t4, %lo(data_0)($at)
/* 1D28 */ swc1   $f0, 0x0($a1)
/* 1D2C */ lhu    $t5, 0x0($s0)
/* 1D30 */ lui    $at, 0x3F80
/* 1D34 */ mtc1   $at, $f6
/* 1D38 */ mtc1   $t5, $f18
/* 1D3C */ addiu  $a2, $a2, %lo(data_4)
/* 1D40 */ bgez   $t5, .L1D58
/* 1D44 */ cvt.s.w $f10, $f18
/* 1D48 */ lui    $at, 0x4F80
/* 1D4C */ mtc1   $at, $f4
/* 1D50 */ nop
/* 1D54 */ add.s  $f10, $f10, $f4
.L1D58:
/* 1D58 */ div.s  $f16, $f6, $f10
/* 1D5C */ lwc1   $f8, 0x0($a1)
/* 1D60 */ lw     $v0, 0x0($v1)
/* 1D64 */ swc1   $f16, 0x0($a2)
/* 1D68 */ lwc1   $f18, 0x0($a2)
/* 1D6C */ add.s  $f4, $f8, $f18
/* 1D70 */ swc1   $f4, 0x0($a1)
/* 1D74 */ lwc1   $f6, 0x10($v0)
/* 1D78 */ swc1   $f6, 0x0($a0)
/* 1D7C */ lwc1   $f10, 0x14($v0)
/* 1D80 */ swc1   $f10, 0x4($a0)
/* 1D84 */ lwc1   $f16, 0x18($v0)
/* 1D88 */ swc1   $f16, 0x8($a0)
/* 1D8C */ lhu    $t6, 0x0($s0)
/* 1D90 */ b      .L1DA0
/* 1D94 */ sw     $t6, 0x24($v0)
/* 1D98 */ lw     $t7, 0x0($v1)
.L1D9C:
/* 1D9C */ sw     $zero, 0x24($t7)
.L1DA0:
/* 1DA0 */ lbu    $t8, 0x12($s0)
.L1DA4:
/* 1DA4 */ andi   $t9, $t8, 0x20
/* 1DA8 */ beql   $t9, $zero, .L1DF8
/* 1DAC */ lw     $t4, 0x0($v1)
/* 1DB0 */ lbu    $t0, 0x19($s0)
/* 1DB4 */ lbu    $a0, 0x15($s0)
/* 1DB8 */ lbu    $a1, 0x16($s0)
/* 1DBC */ lbu    $a2, 0x17($s0)
/* 1DC0 */ lbu    $a3, 0x18($s0)
/* 1DC4 */ lw     $t9, GOT_lightMakeRamp2($gp)
/* 1DC8 */ sw     $t0, 0x10($sp)
/* 1DCC */ lbu    $t1, 0x1A($s0)
/* 1DD0 */ sw     $zero, 0x1C($sp)
/* 1DD4 */ sw     $t2, 0x18($sp)
/* 1DD8 */ jalr   $t9
/* 1DDC */ sw     $t1, 0x14($sp)
/* 1DE0 */ lw     $gp, 0x28($sp)
/* 1DE4 */ addiu  $t3, $zero, 0x1
/* 1DE8 */ lw     $at, GOT_D_80090CA8($gp)
/* 1DEC */ b      .L1E88
/* 1DF0 */ sw     $t3, 0x0($at)
/* 1DF4 */ lw     $t4, 0x0($v1)
.L1DF8:
/* 1DF8 */ addiu  $a0, $sp, 0x3C
/* 1DFC */ lbu    $t5, 0x6B($t4)
/* 1E00 */ andi   $t6, $t5, 0x1
/* 1E04 */ bnez   $t6, .L1E88
/* 1E08 */ nop
/* 1E0C */ lw     $t9, GOT_text($gp)
/* 1E10 */ addiu  $a1, $s0, 0x15
/* 1E14 */ addiu  $a2, $zero, 0x2
/* 1E18 */ addiu  $t9, $t9, %lo(newlfxAllocColour)
/* 1E1C */ jalr   $t9
/* 1E20 */ sw     $v1, 0x38($sp)
/* 1E24 */ lw     $gp, 0x28($sp)
/* 1E28 */ beqz   $v0, .L1E88
/* 1E2C */ lw     $v1, 0x38($sp)
/* 1E30 */ lbu    $t7, 0x19($s0)
/* 1E34 */ lw     $t9, 0x3C($sp)
/* 1E38 */ lbu    $a0, 0x15($s0)
/* 1E3C */ lbu    $a1, 0x16($s0)
/* 1E40 */ lbu    $a2, 0x17($s0)
/* 1E44 */ lbu    $a3, 0x18($s0)
/* 1E48 */ sw     $t7, 0x10($sp)
/* 1E4C */ lbu    $t8, 0x1A($s0)
/* 1E50 */ sw     $t9, 0x18($sp)
/* 1E54 */ lw     $t9, GOT_lightMakeRamp2($gp)
/* 1E58 */ sw     $v1, 0x38($sp)
/* 1E5C */ sw     $zero, 0x1C($sp)
/* 1E60 */ jalr   $t9
/* 1E64 */ sw     $t8, 0x14($sp)
/* 1E68 */ lw     $v1, 0x38($sp)
/* 1E6C */ lw     $t0, 0x3C($sp)
/* 1E70 */ lw     $gp, 0x28($sp)
/* 1E74 */ lw     $t1, 0x0($v1)
/* 1E78 */ sb     $t0, 0xD($t1)
/* 1E7C */ lw     $t2, 0x3C($sp)
/* 1E80 */ lw     $t3, 0x0($v1)
/* 1E84 */ sb     $t2, 0x79($t3)
.L1E88:
/* 1E88 */ lw     $v0, GOT_data($gp)
/* 1E8C */ addiu  $v0, $v0, %lo(data_10)
/* 1E90 */ lw     $t4, 0x0($v0)
/* 1E94 */ addiu  $t5, $t4, 0x1
/* 1E98 */ sw     $t5, 0x0($v0)
.L1E9C:
/* 1E9C */ lw     $ra, 0x2C($sp)
/* 1EA0 */ lw     $s0, 0x24($sp)
/* 1EA4 */ addiu  $sp, $sp, 0x48
/* 1EA8 */ jr     $ra
/* 1EAC */ nop

# Finds a place for a light colour, or one with a like colour to share.
glabel newlfxAllocColour
/* 1EB0 */ lui    $gp, 0x0
/* 1EB4 */ ori    $gp, $gp, 0x0
/* 1EB8 */ nop
/* 1EBC */ addiu  $sp, $sp, -0x10
/* 1EC0 */ addiu  $t1, $zero, 0x1
/* 1EC4 */ bne    $a2, $t1, .L1EE0
/* 1EC8 */ addiu  $at, $zero, 0x2
/* 1ECC */ addiu  $a3, $zero, 0xD
/* 1ED0 */ addiu  $v0, $zero, 0xF
/* 1ED4 */ sw     $v0, 0x4($sp)
/* 1ED8 */ b      .L1EF4
/* 1EDC */ sw     $a3, 0x8($sp)
.L1EE0:
/* 1EE0 */ bne    $a2, $at, .L1EF4
/* 1EE4 */ addiu  $a3, $zero, 0x4
/* 1EE8 */ addiu  $v0, $zero, 0xC
/* 1EEC */ sw     $v0, 0x4($sp)
/* 1EF0 */ sw     $a3, 0x8($sp)
.L1EF4:
/* 1EF4 */ lw     $v0, 0x4($sp)
/* 1EF8 */ lw     $a3, 0x8($sp)
/* 1EFC */ slt    $at, $a3, $v0
/* 1F00 */ beqz   $at, .L205C
/* 1F04 */ or     $v1, $a3, $zero
/* 1F08 */ subu   $t0, $v0, $a3
/* 1F0C */ andi   $t6, $t0, 0x1
/* 1F10 */ beqz   $t6, .L1F8C
/* 1F14 */ nop
/* 1F18 */ lw     $t8, GOT_bss($gp)
/* 1F1C */ sll    $t7, $a3, 4
/* 1F20 */ addiu  $t3, $zero, 0x1
/* 1F24 */ addiu  $t8, $t8, %lo(bss_78)
/* 1F28 */ addu   $v1, $t7, $t8
/* 1F2C */ lbu    $t9, 0xE($v1)
/* 1F30 */ bnel   $t9, $zero, .L1F84
/* 1F34 */ addiu  $v1, $a3, 0x1
/* 1F38 */ sw     $a3, 0x0($a0)
/* 1F3C */ sb     $t3, 0xE($v1)
/* 1F40 */ lbu    $t4, 0x0($a1)
/* 1F44 */ or     $v0, $t1, $zero
/* 1F48 */ sb     $t4, 0x8($v1)
/* 1F4C */ lbu    $t5, 0x1($a1)
/* 1F50 */ sb     $t5, 0x9($v1)
/* 1F54 */ lbu    $t6, 0x2($a1)
/* 1F58 */ sb     $t6, 0xA($v1)
/* 1F5C */ lbu    $t7, 0x3($a1)
/* 1F60 */ sb     $t7, 0xB($v1)
/* 1F64 */ lbu    $t8, 0x4($a1)
/* 1F68 */ sb     $t8, 0xC($v1)
/* 1F6C */ lbu    $t9, 0x5($a1)
/* 1F70 */ sw     $t1, 0x4($v1)
/* 1F74 */ sw     $a2, 0x0($v1)
/* 1F78 */ b      .L217C
/* 1F7C */ sb     $t9, 0xD($v1)
/* 1F80 */ addiu  $v1, $a3, 0x1
.L1F84:
/* 1F84 */ beql   $v1, $v0, .L205C
/* 1F88 */ or     $v1, $a3, $zero
.L1F8C:
/* 1F8C */ lw     $t4, GOT_bss($gp)
/* 1F90 */ sll    $t3, $v1, 4
/* 1F94 */ addiu  $t8, $zero, 0x1
/* 1F98 */ addiu  $t4, $t4, %lo(bss_78)
/* 1F9C */ addu   $t0, $t3, $t4
.L1FA0:
/* 1FA0 */ lbu    $t5, 0xE($t0)
/* 1FA4 */ bnel   $t5, $zero, .L1FFC
/* 1FA8 */ lbu    $t6, 0x1E($t0)
/* 1FAC */ sw     $v1, 0x0($a0)
/* 1FB0 */ addiu  $t6, $zero, 0x1
/* 1FB4 */ sb     $t6, 0xE($t0)
/* 1FB8 */ lbu    $t7, 0x0($a1)
/* 1FBC */ or     $v0, $t1, $zero
/* 1FC0 */ sb     $t7, 0x8($t0)
/* 1FC4 */ lbu    $t8, 0x1($a1)
/* 1FC8 */ sb     $t8, 0x9($t0)
/* 1FCC */ lbu    $t9, 0x2($a1)
/* 1FD0 */ sb     $t9, 0xA($t0)
/* 1FD4 */ lbu    $t3, 0x3($a1)
/* 1FD8 */ sb     $t3, 0xB($t0)
/* 1FDC */ lbu    $t4, 0x4($a1)
/* 1FE0 */ sb     $t4, 0xC($t0)
/* 1FE4 */ lbu    $t5, 0x5($a1)
/* 1FE8 */ sw     $a2, 0x0($t0)
/* 1FEC */ sw     $t1, 0x4($t0)
/* 1FF0 */ b      .L217C
/* 1FF4 */ sb     $t5, 0xD($t0)
/* 1FF8 */ lbu    $t6, 0x1E($t0)
.L1FFC:
/* 1FFC */ bnez   $t6, .L204C
/* 2000 */ addiu  $t7, $v1, 0x1
/* 2004 */ sw     $t7, 0x0($a0)
/* 2008 */ sb     $t8, 0x1E($t0)
/* 200C */ lbu    $t9, 0x0($a1)
/* 2010 */ or     $v0, $t1, $zero
/* 2014 */ sb     $t9, 0x18($t0)
/* 2018 */ lbu    $t3, 0x1($a1)
/* 201C */ sb     $t3, 0x19($t0)
/* 2020 */ lbu    $t4, 0x2($a1)
/* 2024 */ sb     $t4, 0x1A($t0)
/* 2028 */ lbu    $t5, 0x3($a1)
/* 202C */ sb     $t5, 0x1B($t0)
/* 2030 */ lbu    $t6, 0x4($a1)
/* 2034 */ sb     $t6, 0x1C($t0)
/* 2038 */ lbu    $t7, 0x5($a1)
/* 203C */ sw     $t1, 0x14($t0)
/* 2040 */ sw     $a2, 0x10($t0)
/* 2044 */ b      .L217C
/* 2048 */ sb     $t7, 0x1D($t0)
.L204C:
/* 204C */ addiu  $v1, $v1, 0x2
/* 2050 */ bne    $v1, $v0, .L1FA0
/* 2054 */ addiu  $t0, $t0, 0x20
/* 2058 */ or     $v1, $a3, $zero
.L205C:
/* 205C */ slt    $at, $a3, $v0
/* 2060 */ beql   $at, $zero, .L217C
/* 2064 */ or     $v0, $zero, $zero
/* 2068 */ lw     $t9, GOT_bss($gp)
/* 206C */ lbu    $a2, 0x0($a1)
/* 2070 */ sll    $t8, $v1, 4
/* 2074 */ addiu  $t9, $t9, %lo(bss_78)
/* 2078 */ addu   $t0, $t8, $t9
/* 207C */ addiu  $a3, $a2, -0xA
.L2080:
/* 2080 */ lbu    $t1, 0x8($t0)
/* 2084 */ addiu  $t3, $a2, 0xA
/* 2088 */ slt    $at, $a3, $t1
/* 208C */ beqz   $at, .L216C
/* 2090 */ slt    $at, $t1, $t3
/* 2094 */ beql   $at, $zero, .L2170
/* 2098 */ addiu  $v1, $v1, 0x1
/* 209C */ lbu    $t1, 0x1($a1)
/* 20A0 */ lbu    $t2, 0x9($t0)
/* 20A4 */ addiu  $t4, $t1, -0xA
/* 20A8 */ slt    $at, $t4, $t2
/* 20AC */ beqz   $at, .L216C
/* 20B0 */ addiu  $t5, $t1, 0xA
/* 20B4 */ slt    $at, $t2, $t5
/* 20B8 */ beql   $at, $zero, .L2170
/* 20BC */ addiu  $v1, $v1, 0x1
/* 20C0 */ lbu    $t1, 0x2($a1)
/* 20C4 */ lbu    $t2, 0xA($t0)
/* 20C8 */ addiu  $t6, $t1, -0xA
/* 20CC */ slt    $at, $t6, $t2
/* 20D0 */ beqz   $at, .L216C
/* 20D4 */ addiu  $t7, $t1, 0xA
/* 20D8 */ slt    $at, $t2, $t7
/* 20DC */ beql   $at, $zero, .L2170
/* 20E0 */ addiu  $v1, $v1, 0x1
/* 20E4 */ lbu    $t1, 0x3($a1)
/* 20E8 */ lbu    $t2, 0xB($t0)
/* 20EC */ addiu  $t8, $t1, -0xA
/* 20F0 */ slt    $at, $t8, $t2
/* 20F4 */ beql   $at, $zero, .L2170
/* 20F8 */ addiu  $v1, $v1, 0x1
/* 20FC */ addiu  $t9, $t1, 0xA
/* 2100 */ slt    $at, $t2, $t9
/* 2104 */ beql   $at, $zero, .L2170
/* 2108 */ addiu  $v1, $v1, 0x1
/* 210C */ lbu    $t1, 0x4($a1)
/* 2110 */ lbu    $t2, 0xC($t0)
/* 2114 */ addiu  $t3, $t1, -0xA
/* 2118 */ slt    $at, $t3, $t2
/* 211C */ beqz   $at, .L216C
/* 2120 */ addiu  $t4, $t1, 0xA
/* 2124 */ slt    $at, $t2, $t4
/* 2128 */ beql   $at, $zero, .L2170
/* 212C */ addiu  $v1, $v1, 0x1
/* 2130 */ lbu    $t1, 0x5($a1)
/* 2134 */ lbu    $t2, 0xD($t0)
/* 2138 */ addiu  $t5, $t1, -0xA
/* 213C */ slt    $at, $t5, $t2
/* 2140 */ beqz   $at, .L216C
/* 2144 */ addiu  $t6, $t1, 0xA
/* 2148 */ slt    $at, $t2, $t6
/* 214C */ beql   $at, $zero, .L2170
/* 2150 */ addiu  $v1, $v1, 0x1
/* 2154 */ lw     $t7, 0x4($t0)
/* 2158 */ addiu  $v0, $zero, 0x1
/* 215C */ addiu  $t8, $t7, 0x1
/* 2160 */ sw     $t8, 0x4($t0)
/* 2164 */ b      .L217C
/* 2168 */ sw     $v1, 0x0($a0)
.L216C:
/* 216C */ addiu  $v1, $v1, 0x1
.L2170:
/* 2170 */ bne    $v1, $v0, .L2080
/* 2174 */ addiu  $t0, $t0, 0x10
/* 2178 */ or     $v0, $zero, $zero
.L217C:
/* 217C */ jr     $ra
/* 2180 */ addiu  $sp, $sp, 0x10

# Place of a light by its number, or -1.
glabel newlfxFind
/* 2184 */ lui    $gp, 0x0
/* 2188 */ ori    $gp, $gp, 0x0
/* 218C */ nop
/* 2190 */ or     $a2, $a0, $zero
/* 2194 */ lw     $t7, GOT_bss($gp)
/* 2198 */ sll    $t6, $zero, 2
/* 219C */ or     $v1, $zero, $zero
/* 21A0 */ addiu  $t7, $t7, %lo(bss_0)
/* 21A4 */ or     $v0, $zero, $zero
/* 21A8 */ addu   $a0, $t6, $t7
/* 21AC */ lw     $a1, 0x0($a0)
.L21B0:
/* 21B0 */ addiu  $v1, $v1, 0x1
/* 21B4 */ slti   $at, $v1, 0x1E
/* 21B8 */ beqz   $a1, .L21D0
/* 21BC */ nop
/* 21C0 */ lw     $t8, 0x34($a1)
/* 21C4 */ bne    $a2, $t8, .L21D0
/* 21C8 */ nop
/* 21CC */ addiu  $v0, $zero, 0x1
.L21D0:
/* 21D0 */ beqz   $at, .L21E0
/* 21D4 */ addiu  $a0, $a0, 0x4
/* 21D8 */ beql   $v0, $zero, .L21B0
/* 21DC */ lw     $a1, 0x0($a0)
.L21E0:
/* 21E0 */ bnez   $v0, .L21F0
/* 21E4 */ addiu  $v1, $v1, -0x1
/* 21E8 */ jr     $ra
/* 21EC */ addiu  $v0, $zero, -0x1
.L21F0:
/* 21F0 */ or     $v0, $v1, $zero
/* 21F4 */ jr     $ra
/* 21F8 */ nop

# Frees a light by its number.
glabel newlfxFree
/* 21FC */ lui    $gp, 0x0
/* 2200 */ ori    $gp, $gp, 0x0
/* 2204 */ nop
/* 2208 */ addiu  $sp, $sp, -0x30
/* 220C */ sw     $ra, 0x1C($sp)
/* 2210 */ sw     $gp, 0x18($sp)
/* 2214 */ or     $a2, $a0, $zero
/* 2218 */ lw     $t7, GOT_bss($gp)
/* 221C */ sll    $t6, $zero, 2
/* 2220 */ or     $v0, $zero, $zero
/* 2224 */ addiu  $t7, $t7, %lo(bss_0)
/* 2228 */ or     $a1, $zero, $zero
/* 222C */ addu   $v1, $t6, $t7
/* 2230 */ lw     $a0, 0x0($v1)
.L2234:
/* 2234 */ addiu  $v0, $v0, 0x1
/* 2238 */ slti   $at, $v0, 0x1E
/* 223C */ beqz   $a0, .L2254
/* 2240 */ nop
/* 2244 */ lw     $t8, 0x34($a0)
/* 2248 */ bne    $a2, $t8, .L2254
/* 224C */ nop
/* 2250 */ addiu  $a1, $zero, 0x1
.L2254:
/* 2254 */ beqz   $at, .L2264
/* 2258 */ addiu  $v1, $v1, 0x4
/* 225C */ beql   $a1, $zero, .L2234
/* 2260 */ lw     $a0, 0x0($v1)
.L2264:
/* 2264 */ beqz   $a1, .L2308
/* 2268 */ addiu  $v0, $v0, -0x1
/* 226C */ lw     $t0, GOT_bss($gp)
/* 2270 */ sll    $t9, $v0, 2
/* 2274 */ addiu  $t0, $t0, %lo(bss_0)
/* 2278 */ addu   $v1, $t9, $t0
/* 227C */ lw     $a0, 0x0($v1)
/* 2280 */ lbu    $t1, 0x6A($a0)
/* 2284 */ andi   $t2, $t1, 0x20
/* 2288 */ beqz   $t2, .L229C
/* 228C */ nop
/* 2290 */ lw     $at, GOT_D_80090CA8($gp)
/* 2294 */ b      .L22D8
/* 2298 */ sw     $zero, 0x0($at)
.L229C:
/* 229C */ lw     $a1, GOT_bss($gp)
/* 22A0 */ lbu    $t3, 0x79($a0)
/* 22A4 */ addiu  $a1, $a1, %lo(bss_78)
/* 22A8 */ sll    $t4, $t3, 4
/* 22AC */ addu   $v0, $a1, $t4
/* 22B0 */ lw     $t5, 0x4($v0)
/* 22B4 */ addiu  $t6, $t5, -0x1
/* 22B8 */ sw     $t6, 0x4($v0)
/* 22BC */ lbu    $t7, 0x79($a0)
/* 22C0 */ sll    $t8, $t7, 4
/* 22C4 */ addu   $v0, $a1, $t8
/* 22C8 */ lw     $t9, 0x4($v0)
/* 22CC */ bgtz   $t9, .L22D8
/* 22D0 */ nop
/* 22D4 */ sb     $zero, 0xE($v0)
.L22D8:
/* 22D8 */ lw     $t9, GOT_mmFree($gp)
/* 22DC */ sw     $v1, 0x24($sp)
/* 22E0 */ jalr   $t9
/* 22E4 */ nop
/* 22E8 */ lw     $gp, 0x18($sp)
/* 22EC */ lw     $v1, 0x24($sp)
/* 22F0 */ lw     $v0, GOT_data($gp)
/* 22F4 */ sw     $zero, 0x0($v1)
/* 22F8 */ addiu  $v0, $v0, %lo(data_10)
/* 22FC */ lw     $t0, 0x0($v0)
/* 2300 */ addiu  $t1, $t0, -0x1
/* 2304 */ sw     $t1, 0x0($v0)
.L2308:
/* 2308 */ lw     $ra, 0x1C($sp)
/* 230C */ addiu  $sp, $sp, 0x30
/* 2310 */ jr     $ra
/* 2314 */ nop
/* 2318 */ nop
/* 231C */ nop

dll_rodata
ro_0:
    .asciz "too many tmoves\n"
    .balign 4
    .asciz "warning in newlfx dll no spare lights available\n"
    .balign 4
    .asciz "warning in newlfx dll no spare memory for light available\n"
    .balign 4
    .asciz " Warning .. ! no spare palettes in dll newlfx.c\n"
    .balign 4
ro_B8:
    .word 0x461C4000  # 10000f
ro_BC:
    .word 0x3A83126F  # 0.001f
ro_C0:
    .word 0x43360AAA  # 182.042f
ro_C4:
    .word 0x477FFF00  # 65535f
ro_C8:
    .word 0x3E2AAAAB  # 0.166667f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
data_C:
    .word 0x00000000
data_10:
    .word 0x00000000
    .word 0x00000000
data_18:
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x70
bss_78: .space 0xF0
bss_168: .space 0x10
bss_178: .space 0x88
