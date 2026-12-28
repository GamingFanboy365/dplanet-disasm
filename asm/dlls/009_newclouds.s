# DLL 9 (id 0x9): newclouds (cloud and snow effects: "newclouds dll")
# text 0x49A0, rodata 0x210, data 0x110, bss 0xE0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   newclouds_ctor
dll_dtor   newclouds_dtor
dll_export newcloudsStart  # 0
dll_export newcloudsReset  # 1
dll_export newcloudsStop  # 2
dll_export newcloudsUpdate  # 3
dll_export newcloudsDraw  # 4
dll_export newcloudsIsType4Active  # 5
dll_export newcloudsFlash  # 6
dll_export newcloudsSetFollowCamera  # 7
dll_header_end

dll_got
got_import func_8003CD7C, 0x10
got_import texFree, 0x14
got_import dllFree, 0x18
got_import gDLL_gameplay, 0x1C
got_import vec3fRotate, 0x20
got_func   newcloudsStop, 0x24
got_import dllLoad, 0x28
got_import camGetView, 0x2C
got_import func_80000824, 0x30
got_import D_8008C950, 0x34
got_import objGetWorldPosition, 0x38
got_import mathRnd, 0x3C
got_import sqrtf, 0x40
got_import viGetSize, 0x44
got_import dlSetFogColour, 0x48
got_import func_8004B948, 0x4C
got_import func_80041E08, 0x50
got_import texSetup, 0x54
got_import dlSetCombine, 0x58
got_import dlSetOtherMode, 0x5C
got_import dlSetPrimColour, 0x60
got_import D_80092A90, 0x64
got_import func_8003DB5C, 0x68
got_import gDLL_newfog, 0x6C
got_import mmAlloc, 0x70
got_import guNormalize, 0x74
got_import func_80015584, 0x78
got_func   newcloudsFlash, 0x7C
got_import envLightFxStart, 0x80
got_import sinCosF_B, 0x84
got_import sinCosF_A, 0x88
got_import mtxfFromScale, 0x8C
got_import bzero, 0x90
got_import D_80092A70, 0x94
got_import D_80092A74, 0x98
got_import mtxfMulAffine, 0x9C
got_import mtxfToMtxAffine, 0xA0
got_import dlSetGeometryMode, 0xA4
got_import gDLL_newday, 0xA8
got_import dlTriangles, 0xAC
got_import lightSetPrimColour, 0xB0
got_import mmFree, 0xB4
dll_gp_relocs
    .word newclouds_ctor
    .word newclouds_dtor
    .word newcloudsStart
    .word newcloudsReset
    .word newcloudsStop
    .word newcloudsUpdate
    .word newcloudsDraw
    .word newcloudsIsType4Active
    .word newcloudsFlash
    .word newcloudsCreate
    .word newcloudsWindAt
    .word newcloudsUpdateOne
    .word newcloudsDrawOne
    .word newcloudsSetFollowCamera
    .word newcloudsFree
    .word newcloudsMakePlaces
    .word newcloudsMakeBox
dll_data_relocs
dll_got_end

dll_text

glabel newclouds_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_func_8003CD7C($gp)
/* 0020 */ addiu  $a0, $zero, 0x16A
/* 0024 */ jalr   $t9
/* 0028 */ nop
/* 002C */ lw     $gp, 0x18($sp)
/* 0030 */ addiu  $a0, $zero, 0xE7
/* 0034 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 0038 */ lw     $at, GOT_bss($gp)
/* 003C */ jalr   $t9
/* 0040 */ sw     $v0, %lo(bss_C8)($at)
/* 0044 */ lw     $gp, 0x18($sp)
/* 0048 */ addiu  $a0, $zero, 0xDC
/* 004C */ lw     $t9, GOT_func_8003CD7C($gp)
/* 0050 */ lw     $at, GOT_bss($gp)
/* 0054 */ jalr   $t9
/* 0058 */ sw     $v0, %lo(bss_D0)($at)
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ addiu  $a0, $zero, 0x151
/* 0064 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 0068 */ lw     $at, GOT_bss($gp)
/* 006C */ jalr   $t9
/* 0070 */ sw     $v0, %lo(bss_D4)($at)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lw     $ra, 0x1C($sp)
/* 007C */ lw     $at, GOT_bss($gp)
/* 0080 */ sw     $v0, %lo(bss_CC)($at)
/* 0084 */ jr     $ra
/* 0088 */ addiu  $sp, $sp, 0x20

glabel newclouds_dtor
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x20
/* 009C */ sw     $ra, 0x1C($sp)
/* 00A0 */ sw     $gp, 0x18($sp)
/* 00A4 */ sw     $a0, 0x20($sp)
/* 00A8 */ lw     $a0, GOT_bss($gp)
/* 00AC */ lw     $a0, %lo(bss_C8)($a0)
/* 00B0 */ beqz   $a0, .LD0
/* 00B4 */ nop
/* 00B8 */ lw     $t9, GOT_texFree($gp)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ lw     $at, GOT_bss($gp)
/* 00CC */ sw     $zero, %lo(bss_C8)($at)
.LD0:
/* 00D0 */ lw     $a0, GOT_bss($gp)
/* 00D4 */ lw     $a0, %lo(bss_D0)($a0)
/* 00D8 */ beqz   $a0, .LF8
/* 00DC */ nop
/* 00E0 */ lw     $t9, GOT_texFree($gp)
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x18($sp)
/* 00F0 */ lw     $at, GOT_bss($gp)
/* 00F4 */ sw     $zero, %lo(bss_D0)($at)
.LF8:
/* 00F8 */ lw     $a0, GOT_bss($gp)
/* 00FC */ lw     $a0, %lo(bss_D4)($a0)
/* 0100 */ beqz   $a0, .L120
/* 0104 */ nop
/* 0108 */ lw     $t9, GOT_texFree($gp)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x18($sp)
/* 0118 */ lw     $at, GOT_bss($gp)
/* 011C */ sw     $zero, %lo(bss_D4)($at)
.L120:
/* 0120 */ lw     $a0, GOT_bss($gp)
/* 0124 */ lw     $a0, %lo(bss_CC)($a0)
/* 0128 */ beqz   $a0, .L148
/* 012C */ nop
/* 0130 */ lw     $t9, GOT_texFree($gp)
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ lw     $at, GOT_bss($gp)
/* 0144 */ sw     $zero, %lo(bss_CC)($at)
.L148:
/* 0148 */ lw     $a0, GOT_data($gp)
/* 014C */ lw     $a0, %lo(data_0)($a0)
/* 0150 */ beql   $a0, $zero, .L16C
/* 0154 */ lw     $ra, 0x1C($sp)
/* 0158 */ lw     $t9, GOT_dllFree($gp)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x18($sp)
/* 0168 */ lw     $ra, 0x1C($sp)
.L16C:
/* 016C */ addiu  $sp, $sp, 0x20
/* 0170 */ jr     $ra
/* 0174 */ nop

# Starts, changes or ends a cloud or snow record of ENVFXACT in one of 8 places.
# export 0
glabel newcloudsStart
/* 0178 */ lui    $gp, 0x0
/* 017C */ ori    $gp, $gp, 0x0
/* 0180 */ nop
/* 0184 */ addiu  $sp, $sp, -0x80
/* 0188 */ sw     $s0, 0x1C($sp)
/* 018C */ sw     $a3, 0x8C($sp)
/* 0190 */ or     $a3, $a0, $zero
/* 0194 */ or     $s0, $a2, $zero
/* 0198 */ sw     $ra, 0x24($sp)
/* 019C */ sw     $gp, 0x20($sp)
/* 01A0 */ sw     $a0, 0x80($sp)
/* 01A4 */ sw     $a1, 0x84($sp)
/* 01A8 */ lw     $t7, GOT_data($gp)
/* 01AC */ addiu  $t6, $sp, 0x74
/* 01B0 */ lw     $t4, GOT_data($gp)
/* 01B4 */ addiu  $t7, $t7, %lo(data_B4)
/* 01B8 */ lw     $at, 0x0($t7)
/* 01BC */ lw     $t2, 0x4($t7)
/* 01C0 */ addiu  $t4, $t4, %lo(data_C0)
/* 01C4 */ sw     $at, 0x0($t6)
/* 01C8 */ lw     $at, 0x8($t7)
/* 01CC */ sw     $t2, 0x4($t6)
/* 01D0 */ addiu  $t3, $sp, 0x68
/* 01D4 */ sw     $at, 0x8($t6)
/* 01D8 */ lw     $at, 0x0($t4)
/* 01DC */ lw     $t8, 0x4($t4)
/* 01E0 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 01E4 */ sw     $at, 0x0($t3)
/* 01E8 */ lw     $at, 0x8($t4)
/* 01EC */ sw     $t8, 0x4($t3)
/* 01F0 */ sw     $at, 0x8($t3)
/* 01F4 */ lw     $t6, 0x0($t6)
/* 01F8 */ sw     $a3, 0x80($sp)
/* 01FC */ lw     $t7, 0x0($t6)
/* 0200 */ lw     $t9, 0x9C($t7)  # gDLL_gameplay[38]
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $gp, 0x20($sp)
/* 0210 */ lw     $a3, 0x80($sp)
/* 0214 */ beqz   $s0, .LB04
/* 0218 */ or     $t0, $v0, $zero
/* 021C */ beql   $a3, $zero, .L240
/* 0220 */ lw     $t2, 0x84($sp)
/* 0224 */ lwc1   $f4, 0x18($a3)
/* 0228 */ swc1   $f4, 0x74($sp)
/* 022C */ lwc1   $f6, 0x1C($a3)
/* 0230 */ swc1   $f6, 0x78($sp)
/* 0234 */ lwc1   $f8, 0x20($a3)
/* 0238 */ swc1   $f8, 0x7C($sp)
/* 023C */ lw     $t2, 0x84($sp)
.L240:
/* 0240 */ beql   $t2, $zero, .L264
/* 0244 */ lhu    $v1, 0x26($s0)
/* 0248 */ lwc1   $f10, 0x18($t2)
/* 024C */ swc1   $f10, 0x68($sp)
/* 0250 */ lwc1   $f16, 0x1C($t2)
/* 0254 */ swc1   $f16, 0x6C($sp)
/* 0258 */ lwc1   $f18, 0x20($t2)
/* 025C */ swc1   $f18, 0x70($sp)
/* 0260 */ lhu    $v1, 0x26($s0)
.L264:
/* 0264 */ slti   $at, $v1, 0x9
/* 0268 */ beqz   $at, .LB04
/* 026C */ or     $a2, $v1, $zero
/* 0270 */ lw     $t1, GOT_bss($gp)
/* 0274 */ sll    $t5, $v1, 2
/* 0278 */ addiu  $t1, $t1, %lo(bss_A8)
/* 027C */ addu   $t3, $t1, $t5
/* 0280 */ lw     $a0, 0x0($t3)
/* 0284 */ bnez   $a0, .L760
/* 0288 */ nop
/* 028C */ lbu    $a1, 0x58($s0)
/* 0290 */ andi   $t4, $a1, 0x4
/* 0294 */ beqz   $t4, .L2A4
/* 0298 */ andi   $t8, $a1, 0x8
/* 029C */ b      .L3C0
/* 02A0 */ andi   $v0, $a1, 0x2
.L2A4:
/* 02A4 */ beqz   $t8, .L2B4
/* 02A8 */ andi   $t6, $a1, 0x20
/* 02AC */ b      .L3C0
/* 02B0 */ andi   $v0, $a1, 0x2
.L2B4:
/* 02B4 */ beqz   $t6, .L2C4
/* 02B8 */ andi   $v0, $a1, 0x2
/* 02BC */ b      .L3C0
/* 02C0 */ andi   $v0, $a1, 0x2
.L2C4:
/* 02C4 */ beqz   $v0, .L324
/* 02C8 */ andi   $t7, $a1, 0x10
/* 02CC */ beqz   $t7, .L324
/* 02D0 */ nop
/* 02D4 */ lbu    $t9, 0x5D($s0)
/* 02D8 */ or     $a0, $s0, $zero
/* 02DC */ lw     $a2, 0x74($sp)
/* 02E0 */ beqz   $t9, .L324
/* 02E4 */ lw     $a3, 0x78($sp)
/* 02E8 */ lw     $t9, GOT_text($gp)
/* 02EC */ lwc1   $f4, 0x7C($sp)
/* 02F0 */ lw     $a1, 0x84($sp)
/* 02F4 */ addiu  $t9, $t9, %lo(newcloudsCreate)
/* 02F8 */ sw     $t0, 0x40($sp)
/* 02FC */ jalr   $t9
/* 0300 */ swc1   $f4, 0x10($sp)
/* 0304 */ lw     $gp, 0x20($sp)
/* 0308 */ lbu    $v0, 0x58($s0)
/* 030C */ lw     $t0, 0x40($sp)
/* 0310 */ lw     $t1, GOT_bss($gp)
/* 0314 */ andi   $t2, $v0, 0x2
/* 0318 */ or     $v0, $t2, $zero
/* 031C */ b      .L3C0
/* 0320 */ addiu  $t1, $t1, %lo(bss_A8)
.L324:
/* 0324 */ beqz   $v0, .L378
/* 0328 */ andi   $t5, $a1, 0x10
/* 032C */ beqz   $t5, .L378
/* 0330 */ or     $a0, $s0, $zero
/* 0334 */ lw     $t9, GOT_text($gp)
/* 0338 */ lwc1   $f6, 0x70($sp)
/* 033C */ lw     $a1, 0x84($sp)
/* 0340 */ addiu  $t9, $t9, %lo(newcloudsCreate)
/* 0344 */ lw     $a2, 0x68($sp)
/* 0348 */ lw     $a3, 0x6C($sp)
/* 034C */ sw     $t0, 0x40($sp)
/* 0350 */ jalr   $t9
/* 0354 */ swc1   $f6, 0x10($sp)
/* 0358 */ lw     $gp, 0x20($sp)
/* 035C */ lbu    $v0, 0x58($s0)
/* 0360 */ lw     $t0, 0x40($sp)
/* 0364 */ lw     $t1, GOT_bss($gp)
/* 0368 */ andi   $t3, $v0, 0x2
/* 036C */ or     $v0, $t3, $zero
/* 0370 */ b      .L3C0
/* 0374 */ addiu  $t1, $t1, %lo(bss_A8)
.L378:
/* 0378 */ beqz   $v0, .L3C0
/* 037C */ or     $a0, $s0, $zero
/* 0380 */ lw     $t9, GOT_text($gp)
/* 0384 */ lwc1   $f8, 0x7C($sp)
/* 0388 */ lw     $a1, 0x84($sp)
/* 038C */ addiu  $t9, $t9, %lo(newcloudsCreate)
/* 0390 */ lw     $a2, 0x74($sp)
/* 0394 */ lw     $a3, 0x78($sp)
/* 0398 */ sw     $t0, 0x40($sp)
/* 039C */ jalr   $t9
/* 03A0 */ swc1   $f8, 0x10($sp)
/* 03A4 */ lw     $gp, 0x20($sp)
/* 03A8 */ lbu    $v0, 0x58($s0)
/* 03AC */ lw     $t0, 0x40($sp)
/* 03B0 */ lw     $t1, GOT_bss($gp)
/* 03B4 */ andi   $t4, $v0, 0x2
/* 03B8 */ or     $v0, $t4, $zero
/* 03BC */ addiu  $t1, $t1, %lo(bss_A8)
.L3C0:
/* 03C0 */ beql   $v0, $zero, .LB08
/* 03C4 */ lw     $ra, 0x24($sp)
/* 03C8 */ lbu    $v0, 0x5C($s0)
/* 03CC */ addiu  $at, $zero, 0x4
/* 03D0 */ beql   $v0, $zero, .L3E4
/* 03D4 */ lhu    $v0, 0x26($s0)
/* 03D8 */ bnel   $v0, $at, .LB08
/* 03DC */ lw     $ra, 0x24($sp)
/* 03E0 */ lhu    $v0, 0x26($s0)
.L3E4:
/* 03E4 */ addiu  $a1, $zero, 0x1
/* 03E8 */ beql   $v0, $zero, .L40C
/* 03EC */ lh     $t8, 0x24($s0)
/* 03F0 */ beq    $v0, $a1, .L528
/* 03F4 */ addiu  $at, $zero, 0x2
/* 03F8 */ beql   $v0, $at, .L648
/* 03FC */ lh     $t6, 0x24($s0)
/* 0400 */ b      .LB08
/* 0404 */ lw     $ra, 0x24($sp)
/* 0408 */ lh     $t8, 0x24($s0)
.L40C:
/* 040C */ addiu  $at, $zero, -0x1
/* 0410 */ addiu  $t6, $t8, -0x1
/* 0414 */ sh     $t6, 0xA($t0)
/* 0418 */ lwc1   $f10, 0x74($sp)
/* 041C */ trunc.w.s $f16, $f10
/* 0420 */ mfc1   $t9, $f16
/* 0424 */ nop
/* 0428 */ sw     $t9, 0x10($t0)
/* 042C */ lwc1   $f18, 0x78($sp)
/* 0430 */ trunc.w.s $f4, $f18
/* 0434 */ mfc1   $t5, $f4
/* 0438 */ nop
/* 043C */ sw     $t5, 0x14($t0)
/* 0440 */ lwc1   $f6, 0x7C($sp)
/* 0444 */ trunc.w.s $f8, $f6
/* 0448 */ mfc1   $t4, $f8
/* 044C */ nop
/* 0450 */ sw     $t4, 0x18($t0)
/* 0454 */ lhu    $v1, 0x26($s0)
/* 0458 */ addu   $t8, $t0, $v1
/* 045C */ lb     $v0, 0x3D($t8)
/* 0460 */ sll    $t7, $v1, 2
/* 0464 */ beql   $v0, $at, .LB08
/* 0468 */ lw     $ra, 0x24($sp)
/* 046C */ addu   $t9, $t1, $t7
/* 0470 */ lw     $t2, 0x0($t9)
/* 0474 */ addiu  $a1, $zero, 0x1
/* 0478 */ subu   $t6, $a1, $v0
/* 047C */ sb     $t6, 0x70F9($t2)
/* 0480 */ lhu    $v1, 0x26($s0)
/* 0484 */ addiu  $v0, $zero, 0xC
/* 0488 */ addu   $t5, $t0, $v1
/* 048C */ lb     $t3, 0x3D($t5)
/* 0490 */ bnel   $t3, $zero, .LB08
/* 0494 */ lw     $ra, 0x24($sp)
/* 0498 */ multu  $v1, $v0
/* 049C */ sll    $t9, $v1, 2
/* 04A0 */ addu   $t6, $t1, $t9
/* 04A4 */ lw     $t2, 0x0($t6)
/* 04A8 */ mflo   $t4
/* 04AC */ addu   $t8, $t0, $t4
/* 04B0 */ lw     $t7, 0x10($t8)
/* 04B4 */ mtc1   $t7, $f10
/* 04B8 */ nop
/* 04BC */ cvt.s.w $f16, $f10
/* 04C0 */ swc1   $f16, 0x70B8($t2)
/* 04C4 */ lhu    $v1, 0x26($s0)
/* 04C8 */ multu  $v1, $v0
/* 04CC */ sll    $t8, $v1, 2
/* 04D0 */ addu   $t7, $t1, $t8
/* 04D4 */ lw     $t9, 0x0($t7)
/* 04D8 */ mflo   $t5
/* 04DC */ addu   $t3, $t0, $t5
/* 04E0 */ lw     $t4, 0x14($t3)
/* 04E4 */ mtc1   $t4, $f18
/* 04E8 */ nop
/* 04EC */ cvt.s.w $f4, $f18
/* 04F0 */ swc1   $f4, 0x70BC($t9)
/* 04F4 */ lhu    $v1, 0x26($s0)
/* 04F8 */ multu  $v1, $v0
/* 04FC */ sll    $t3, $v1, 2
/* 0500 */ addu   $t4, $t1, $t3
/* 0504 */ lw     $t8, 0x0($t4)
/* 0508 */ mflo   $t6
/* 050C */ addu   $t2, $t0, $t6
/* 0510 */ lw     $t5, 0x18($t2)
/* 0514 */ mtc1   $t5, $f6
/* 0518 */ nop
/* 051C */ cvt.s.w $f8, $f6
/* 0520 */ b      .LB04
/* 0524 */ swc1   $f8, 0x70C0($t8)
.L528:
/* 0528 */ lh     $t7, 0x24($s0)
/* 052C */ addiu  $at, $zero, -0x1
/* 0530 */ addiu  $t9, $t7, -0x1
/* 0534 */ sh     $t9, 0xC($t0)
/* 0538 */ lwc1   $f10, 0x74($sp)
/* 053C */ trunc.w.s $f16, $f10
/* 0540 */ mfc1   $t2, $f16
/* 0544 */ nop
/* 0548 */ sw     $t2, 0x1C($t0)
/* 054C */ lwc1   $f18, 0x78($sp)
/* 0550 */ trunc.w.s $f4, $f18
/* 0554 */ mfc1   $t3, $f4
/* 0558 */ nop
/* 055C */ sw     $t3, 0x20($t0)
/* 0560 */ lwc1   $f6, 0x7C($sp)
/* 0564 */ trunc.w.s $f8, $f6
/* 0568 */ mfc1   $t8, $f8
/* 056C */ nop
/* 0570 */ sw     $t8, 0x24($t0)
/* 0574 */ lhu    $v1, 0x26($s0)
/* 0578 */ addu   $t7, $t0, $v1
/* 057C */ lb     $v0, 0x3D($t7)
/* 0580 */ sll    $t6, $v1, 2
/* 0584 */ addu   $t2, $t1, $t6
/* 0588 */ beql   $v0, $at, .LB08
/* 058C */ lw     $ra, 0x24($sp)
/* 0590 */ lw     $t5, 0x0($t2)
/* 0594 */ subu   $t9, $a1, $v0
/* 0598 */ addiu  $v0, $zero, 0xC
/* 059C */ sb     $t9, 0x70F9($t5)
/* 05A0 */ lhu    $v1, 0x26($s0)
/* 05A4 */ addu   $t3, $t0, $v1
/* 05A8 */ lb     $t4, 0x3D($t3)
/* 05AC */ bnel   $t4, $zero, .LB08
/* 05B0 */ lw     $ra, 0x24($sp)
/* 05B4 */ multu  $v1, $v0
/* 05B8 */ sll    $t2, $v1, 2
/* 05BC */ addu   $t9, $t1, $t2
/* 05C0 */ lw     $t5, 0x0($t9)
/* 05C4 */ mflo   $t8
/* 05C8 */ addu   $t7, $t0, $t8
/* 05CC */ lw     $t6, 0x10($t7)
/* 05D0 */ mtc1   $t6, $f10
/* 05D4 */ nop
/* 05D8 */ cvt.s.w $f16, $f10
/* 05DC */ swc1   $f16, 0x70B8($t5)
/* 05E0 */ lhu    $v1, 0x26($s0)
/* 05E4 */ multu  $v1, $v0
/* 05E8 */ sll    $t7, $v1, 2
/* 05EC */ addu   $t6, $t1, $t7
/* 05F0 */ lw     $t2, 0x0($t6)
/* 05F4 */ mflo   $t3
/* 05F8 */ addu   $t4, $t0, $t3
/* 05FC */ lw     $t8, 0x14($t4)
/* 0600 */ mtc1   $t8, $f18
/* 0604 */ nop
/* 0608 */ cvt.s.w $f4, $f18
/* 060C */ swc1   $f4, 0x70BC($t2)
/* 0610 */ lhu    $v1, 0x26($s0)
/* 0614 */ multu  $v1, $v0
/* 0618 */ sll    $t4, $v1, 2
/* 061C */ addu   $t8, $t1, $t4
/* 0620 */ lw     $t7, 0x0($t8)
/* 0624 */ mflo   $t9
/* 0628 */ addu   $t5, $t0, $t9
/* 062C */ lw     $t3, 0x18($t5)
/* 0630 */ mtc1   $t3, $f6
/* 0634 */ nop
/* 0638 */ cvt.s.w $f8, $f6
/* 063C */ b      .LB04
/* 0640 */ swc1   $f8, 0x70C0($t7)
/* 0644 */ lh     $t6, 0x24($s0)
.L648:
/* 0648 */ addiu  $at, $zero, -0x1
/* 064C */ addiu  $t2, $t6, -0x1
/* 0650 */ sh     $t2, 0xE($t0)
/* 0654 */ lwc1   $f10, 0x74($sp)
/* 0658 */ trunc.w.s $f16, $f10
/* 065C */ mfc1   $t5, $f16
/* 0660 */ nop
/* 0664 */ sw     $t5, 0x28($t0)
/* 0668 */ lwc1   $f18, 0x78($sp)
/* 066C */ trunc.w.s $f4, $f18
/* 0670 */ mfc1   $t4, $f4
/* 0674 */ nop
/* 0678 */ sw     $t4, 0x2C($t0)
/* 067C */ lwc1   $f6, 0x7C($sp)
/* 0680 */ trunc.w.s $f8, $f6
/* 0684 */ mfc1   $t7, $f8
/* 0688 */ nop
/* 068C */ sw     $t7, 0x30($t0)
/* 0690 */ lhu    $v1, 0x26($s0)
/* 0694 */ addu   $t6, $t0, $v1
/* 0698 */ lb     $v0, 0x3D($t6)
/* 069C */ beql   $v0, $at, .LB08
/* 06A0 */ lw     $ra, 0x24($sp)
/* 06A4 */ sll    $t9, $v1, 2
/* 06A8 */ addu   $t5, $t1, $t9
/* 06AC */ lw     $t3, 0x0($t5)
/* 06B0 */ subu   $t2, $a1, $v0
/* 06B4 */ addiu  $v0, $zero, 0xC
/* 06B8 */ sb     $t2, 0x70F9($t3)
/* 06BC */ lhu    $v1, 0x26($s0)
/* 06C0 */ addu   $t4, $t0, $v1
/* 06C4 */ lb     $t8, 0x3D($t4)
/* 06C8 */ bnel   $t8, $zero, .LB08
/* 06CC */ lw     $ra, 0x24($sp)
/* 06D0 */ multu  $v1, $v0
/* 06D4 */ sll    $t5, $v1, 2
/* 06D8 */ addu   $t2, $t1, $t5
/* 06DC */ lw     $t3, 0x0($t2)
/* 06E0 */ mflo   $t7
/* 06E4 */ addu   $t6, $t0, $t7
/* 06E8 */ lw     $t9, 0x10($t6)
/* 06EC */ mtc1   $t9, $f10
/* 06F0 */ nop
/* 06F4 */ cvt.s.w $f16, $f10
/* 06F8 */ swc1   $f16, 0x70B8($t3)
/* 06FC */ lhu    $v1, 0x26($s0)
/* 0700 */ multu  $v1, $v0
/* 0704 */ sll    $t6, $v1, 2
/* 0708 */ addu   $t9, $t1, $t6
/* 070C */ lw     $t5, 0x0($t9)
/* 0710 */ mflo   $t4
/* 0714 */ addu   $t8, $t0, $t4
/* 0718 */ lw     $t7, 0x14($t8)
/* 071C */ mtc1   $t7, $f18
/* 0720 */ nop
/* 0724 */ cvt.s.w $f4, $f18
/* 0728 */ swc1   $f4, 0x70BC($t5)
/* 072C */ lhu    $v1, 0x26($s0)
/* 0730 */ multu  $v1, $v0
/* 0734 */ sll    $t8, $v1, 2
/* 0738 */ addu   $t7, $t1, $t8
/* 073C */ lw     $t6, 0x0($t7)
/* 0740 */ mflo   $t2
/* 0744 */ addu   $t3, $t0, $t2
/* 0748 */ lw     $t4, 0x18($t3)
/* 074C */ mtc1   $t4, $f6
/* 0750 */ nop
/* 0754 */ cvt.s.w $f8, $f6
/* 0758 */ b      .LB04
/* 075C */ swc1   $f8, 0x70C0($t6)
.L760:
/* 0760 */ beql   $a0, $zero, .LB08
/* 0764 */ lw     $ra, 0x24($sp)
/* 0768 */ lbu    $a1, 0x58($s0)
/* 076C */ andi   $t9, $a1, 0x2
/* 0770 */ beqz   $t9, .L784
/* 0774 */ andi   $t2, $a1, 0x8
/* 0778 */ lbu    $t5, 0x5B($s0)
/* 077C */ b      .LB04
/* 0780 */ sb     $t5, 0x70FE($a0)
.L784:
/* 0784 */ beqz   $t2, .L92C
/* 0788 */ andi   $t8, $a1, 0x20
/* 078C */ lbu    $t3, 0x70FA($a0)
/* 0790 */ beqz   $t3, .L92C
/* 0794 */ nop
/* 0798 */ lbu    $t4, 0x70F9($a0)
/* 079C */ addu   $t8, $v0, $v1
/* 07A0 */ addiu  $a1, $zero, 0x1
/* 07A4 */ sb     $t4, 0x3D($t8)
/* 07A8 */ lhu    $t7, 0x26($s0)
/* 07AC */ lui    $at, 0x4302
/* 07B0 */ sll    $t6, $t7, 2
/* 07B4 */ addu   $t9, $t1, $t6
/* 07B8 */ lw     $a0, 0x0($t9)
/* 07BC */ lbu    $t5, 0x70F9($a0)
/* 07C0 */ subu   $t2, $a1, $t5
/* 07C4 */ sb     $t2, 0x70F9($a0)
/* 07C8 */ lhu    $v1, 0x26($s0)
/* 07CC */ addiu  $a0, $sp, 0x44
/* 07D0 */ sll    $t3, $v1, 2
/* 07D4 */ addu   $t4, $t1, $t3
/* 07D8 */ lw     $t8, 0x0($t4)
/* 07DC */ lbu    $t7, 0x70F9($t8)
/* 07E0 */ bnel   $a1, $t7, .L8BC
/* 07E4 */ addu   $t4, $t0, $v1
/* 07E8 */ mtc1   $zero, $f0
/* 07EC */ mtc1   $at, $f16
/* 07F0 */ lui    $at, 0x3F80
/* 07F4 */ swc1   $f0, 0x5C($sp)
/* 07F8 */ swc1   $f0, 0x60($sp)
/* 07FC */ lwc1   $f10, 0x8($a3)
/* 0800 */ mtc1   $at, $f4
/* 0804 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0808 */ mul.s  $f18, $f10, $f16
/* 080C */ sh     $zero, 0x48($sp)
/* 0810 */ sh     $zero, 0x46($sp)
/* 0814 */ swc1   $f0, 0x50($sp)
/* 0818 */ swc1   $f0, 0x54($sp)
/* 081C */ swc1   $f0, 0x58($sp)
/* 0820 */ swc1   $f4, 0x4C($sp)
/* 0824 */ swc1   $f18, 0x64($sp)
/* 0828 */ lh     $t6, 0x0($a3)
/* 082C */ sw     $t0, 0x40($sp)
/* 0830 */ sw     $a3, 0x80($sp)
/* 0834 */ addiu  $a1, $sp, 0x5C
/* 0838 */ jalr   $t9
/* 083C */ sh     $t6, 0x44($sp)
/* 0840 */ lw     $gp, 0x20($sp)
/* 0844 */ lw     $a3, 0x80($sp)
/* 0848 */ lhu    $t9, 0x26($s0)
/* 084C */ lw     $t1, GOT_bss($gp)
/* 0850 */ lwc1   $f6, 0x5C($sp)
/* 0854 */ lwc1   $f8, 0xC($a3)
/* 0858 */ sll    $t5, $t9, 2
/* 085C */ addiu  $t1, $t1, %lo(bss_A8)
/* 0860 */ add.s  $f10, $f6, $f8
/* 0864 */ addu   $t2, $t1, $t5
/* 0868 */ lw     $t3, 0x0($t2)
/* 086C */ lw     $t0, 0x40($sp)
/* 0870 */ swc1   $f10, 0x70B8($t3)
/* 0874 */ lhu    $t4, 0x26($s0)
/* 0878 */ lwc1   $f16, 0x60($sp)
/* 087C */ lwc1   $f18, 0x10($a3)
/* 0880 */ sll    $t8, $t4, 2
/* 0884 */ addu   $t7, $t1, $t8
/* 0888 */ add.s  $f4, $f16, $f18
/* 088C */ lw     $t6, 0x0($t7)
/* 0890 */ swc1   $f4, 0x70BC($t6)
/* 0894 */ lhu    $t9, 0x26($s0)
/* 0898 */ lwc1   $f6, 0x64($sp)
/* 089C */ lwc1   $f8, 0x14($a3)
/* 08A0 */ sll    $t5, $t9, 2
/* 08A4 */ addu   $t2, $t1, $t5
/* 08A8 */ add.s  $f10, $f6, $f8
/* 08AC */ lw     $t3, 0x0($t2)
/* 08B0 */ swc1   $f10, 0x70C0($t3)
/* 08B4 */ lhu    $v1, 0x26($s0)
/* 08B8 */ addu   $t4, $t0, $v1
.L8BC:
/* 08BC */ lb     $t8, 0x3D($t4)
/* 08C0 */ addiu  $v0, $zero, 0xC
/* 08C4 */ bnel   $t8, $zero, .LB08
/* 08C8 */ lw     $ra, 0x24($sp)
/* 08CC */ multu  $v1, $v0
/* 08D0 */ lwc1   $f16, 0x74($sp)
/* 08D4 */ trunc.w.s $f18, $f16
/* 08D8 */ mfc1   $t6, $f18
/* 08DC */ mflo   $t9
/* 08E0 */ addu   $t5, $t0, $t9
/* 08E4 */ sw     $t6, 0x10($t5)
/* 08E8 */ lhu    $t4, 0x26($s0)
/* 08EC */ lwc1   $f4, 0x78($sp)
/* 08F0 */ multu  $t4, $v0
/* 08F4 */ trunc.w.s $f6, $f4
/* 08F8 */ mfc1   $t3, $f6
/* 08FC */ mflo   $t8
/* 0900 */ addu   $t7, $t0, $t8
/* 0904 */ sw     $t3, 0x14($t7)
/* 0908 */ lhu    $t5, 0x26($s0)
/* 090C */ lwc1   $f8, 0x7C($sp)
/* 0910 */ multu  $t5, $v0
/* 0914 */ trunc.w.s $f10, $f8
/* 0918 */ mfc1   $t6, $f10
/* 091C */ mflo   $t2
/* 0920 */ addu   $t4, $t0, $t2
/* 0924 */ b      .LB04
/* 0928 */ sw     $t6, 0x18($t4)
.L92C:
/* 092C */ beqz   $t8, .L9D4
/* 0930 */ andi   $t7, $a1, 0x4
/* 0934 */ lw     $t9, GOT_newcloudsStop($gp)
/* 0938 */ or     $a0, $a2, $zero
/* 093C */ or     $a1, $zero, $zero
/* 0940 */ jalr   $t9
/* 0944 */ sw     $t0, 0x40($sp)
/* 0948 */ lbu    $v0, 0x5C($s0)
/* 094C */ lw     $gp, 0x20($sp)
/* 0950 */ lw     $t0, 0x40($sp)
/* 0954 */ beqz   $v0, .L964
/* 0958 */ addiu  $at, $zero, 0x4
/* 095C */ bnel   $v0, $at, .LB08
/* 0960 */ lw     $ra, 0x24($sp)
.L964:
/* 0964 */ lhu    $v0, 0x26($s0)
/* 0968 */ addiu  $a1, $zero, 0x1
/* 096C */ beql   $v0, $zero, .L990
/* 0970 */ lh     $t3, 0x24($s0)
/* 0974 */ beq    $v0, $a1, .L9A4
/* 0978 */ addiu  $at, $zero, 0x2
/* 097C */ beql   $v0, $at, .L9C0
/* 0980 */ lh     $t4, 0x24($s0)
/* 0984 */ b      .LB08
/* 0988 */ lw     $ra, 0x24($sp)
/* 098C */ lh     $t3, 0x24($s0)
.L990:
/* 0990 */ addiu  $t9, $zero, -0x1
/* 0994 */ sb     $t9, 0x3D($t0)
/* 0998 */ addiu  $t7, $t3, -0x1
/* 099C */ b      .LB04
/* 09A0 */ sh     $t7, 0xA($t0)
.L9A4:
/* 09A4 */ lh     $t5, 0x24($s0)
/* 09A8 */ addiu  $t6, $zero, -0x1
/* 09AC */ sb     $t6, 0x3E($t0)
/* 09B0 */ addiu  $t2, $t5, -0x1
/* 09B4 */ b      .LB04
/* 09B8 */ sh     $t2, 0xC($t0)
/* 09BC */ lh     $t4, 0x24($s0)
.L9C0:
/* 09C0 */ addiu  $t3, $zero, -0x1
/* 09C4 */ sb     $t3, 0x3F($t0)
/* 09C8 */ addiu  $t8, $t4, -0x1
/* 09CC */ b      .LB04
/* 09D0 */ sh     $t8, 0xE($t0)
.L9D4:
/* 09D4 */ beql   $t7, $zero, .LB08
/* 09D8 */ lw     $ra, 0x24($sp)
/* 09DC */ lbu    $t9, 0x70FB($a0)
/* 09E0 */ beql   $t9, $zero, .LA00
/* 09E4 */ lw     $t4, 0x7098($a0)
/* 09E8 */ sb     $zero, 0x70FB($a0)
/* 09EC */ lhu    $t5, 0x26($s0)
/* 09F0 */ sll    $t2, $t5, 2
/* 09F4 */ addu   $t6, $t1, $t2
/* 09F8 */ lw     $a0, 0x0($t6)
/* 09FC */ lw     $t4, 0x7098($a0)
.LA00:
/* 0A00 */ addiu  $a1, $zero, 0x1
/* 0A04 */ subu   $t8, $a1, $t4
/* 0A08 */ sw     $t8, 0x7098($a0)
/* 0A0C */ lhu    $v0, 0x2A($s0)
/* 0A10 */ beql   $v0, $zero, .LA60
/* 0A14 */ lhu    $t2, 0x26($s0)
/* 0A18 */ lhu    $t3, 0x26($s0)
/* 0A1C */ mtc1   $v0, $f4
/* 0A20 */ lui    $at, 0x4F80
/* 0A24 */ sll    $t7, $t3, 2
/* 0A28 */ addu   $t9, $t1, $t7
/* 0A2C */ lw     $a0, 0x0($t9)
/* 0A30 */ cvt.s.w $f6, $f4
/* 0A34 */ lw     $t5, 0x709C($a0)
/* 0A38 */ mtc1   $t5, $f16
/* 0A3C */ bgez   $v0, .LA50
/* 0A40 */ cvt.s.w $f18, $f16
/* 0A44 */ mtc1   $at, $f8
/* 0A48 */ nop
/* 0A4C */ add.s  $f6, $f6, $f8
.LA50:
/* 0A50 */ div.s  $f10, $f18, $f6
/* 0A54 */ b      .LA84
/* 0A58 */ swc1   $f10, 0x70D8($a0)
/* 0A5C */ lhu    $t2, 0x26($s0)
.LA60:
/* 0A60 */ sll    $t6, $t2, 2
/* 0A64 */ addu   $t4, $t1, $t6
/* 0A68 */ lw     $a0, 0x0($t4)
/* 0A6C */ lw     $t8, 0x709C($a0)
/* 0A70 */ addiu  $t3, $t8, -0x1
/* 0A74 */ mtc1   $t3, $f16
/* 0A78 */ nop
/* 0A7C */ cvt.s.w $f4, $f16
/* 0A80 */ swc1   $f4, 0x70D8($a0)
.LA84:
/* 0A84 */ lhu    $v0, 0x2C($s0)
/* 0A88 */ beql   $v0, $zero, .LADC
/* 0A8C */ lhu    $t6, 0x26($s0)
/* 0A90 */ lhu    $t7, 0x26($s0)
/* 0A94 */ mtc1   $v0, $f6
/* 0A98 */ lui    $at, 0x4F80
/* 0A9C */ sll    $t9, $t7, 2
/* 0AA0 */ addu   $t5, $t1, $t9
/* 0AA4 */ lw     $a0, 0x0($t5)
/* 0AA8 */ cvt.s.w $f10, $f6
/* 0AAC */ lw     $t2, 0x709C($a0)
/* 0AB0 */ mtc1   $t2, $f8
/* 0AB4 */ bgez   $v0, .LAC8
/* 0AB8 */ cvt.s.w $f18, $f8
/* 0ABC */ mtc1   $at, $f16
/* 0AC0 */ nop
/* 0AC4 */ add.s  $f10, $f10, $f16
.LAC8:
/* 0AC8 */ div.s  $f4, $f18, $f10
/* 0ACC */ neg.s  $f8, $f4
/* 0AD0 */ b      .LB04
/* 0AD4 */ swc1   $f8, 0x70DC($a0)
/* 0AD8 */ lhu    $t6, 0x26($s0)
.LADC:
/* 0ADC */ addiu  $t7, $zero, 0x1
/* 0AE0 */ sll    $t4, $t6, 2
/* 0AE4 */ addu   $t8, $t1, $t4
/* 0AE8 */ lw     $a0, 0x0($t8)
/* 0AEC */ lw     $t3, 0x709C($a0)
/* 0AF0 */ subu   $t9, $t7, $t3
/* 0AF4 */ mtc1   $t9, $f6
/* 0AF8 */ nop
/* 0AFC */ cvt.s.w $f16, $f6
/* 0B00 */ swc1   $f16, 0x70DC($a0)
.LB04:
/* 0B04 */ lw     $ra, 0x24($sp)
.LB08:
/* 0B08 */ lw     $s0, 0x1C($sp)
/* 0B0C */ addiu  $sp, $sp, 0x80
/* 0B10 */ jr     $ra
/* 0B14 */ nop

# Frees all clouds.
# export 1
glabel newcloudsReset
/* 0B18 */ lui    $gp, 0x0
/* 0B1C */ ori    $gp, $gp, 0x0
/* 0B20 */ nop
/* 0B24 */ addiu  $sp, $sp, -0x28
/* 0B28 */ sw     $ra, 0x24($sp)
/* 0B2C */ sw     $gp, 0x20($sp)
/* 0B30 */ sw     $s2, 0x1C($sp)
/* 0B34 */ sw     $s1, 0x18($sp)
/* 0B38 */ sw     $s0, 0x14($sp)
/* 0B3C */ lw     $s1, GOT_bss($gp)
/* 0B40 */ or     $s0, $zero, $zero
/* 0B44 */ addiu  $s2, $zero, 0x8
/* 0B48 */ addiu  $s1, $s1, %lo(bss_A8)
.LB4C:
/* 0B4C */ lw     $t6, 0x0($s1)
/* 0B50 */ beql   $t6, $zero, .LB74
/* 0B54 */ addiu  $s0, $s0, 0x1
/* 0B58 */ lw     $t9, GOT_text($gp)
/* 0B5C */ or     $a0, $s0, $zero
/* 0B60 */ addiu  $t9, $t9, %lo(newcloudsFree)
/* 0B64 */ jalr   $t9
/* 0B68 */ nop
/* 0B6C */ lw     $gp, 0x20($sp)
/* 0B70 */ addiu  $s0, $s0, 0x1
.LB74:
/* 0B74 */ addiu  $s1, $s1, 0x4
/* 0B78 */ bne    $s0, $s2, .LB4C
/* 0B7C */ sw     $zero, -0x4($s1)
/* 0B80 */ lw     $t9, GOT_dllLoad($gp)
/* 0B84 */ addiu  $a0, $zero, 0x2006
/* 0B88 */ addiu  $a1, $zero, 0x1
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ lw     $gp, 0x20($sp)
/* 0B98 */ lw     $s0, 0x14($sp)
/* 0B9C */ lw     $ra, 0x24($sp)
/* 0BA0 */ lw     $at, GOT_data($gp)
/* 0BA4 */ sw     $v0, %lo(data_0)($at)
/* 0BA8 */ lw     $s1, 0x18($sp)
/* 0BAC */ lw     $s2, 0x1C($sp)
/* 0BB0 */ jr     $ra
/* 0BB4 */ addiu  $sp, $sp, 0x28

# Frees one cloud or all.
# export 2
glabel newcloudsStop
/* 0BB8 */ lui    $gp, 0x0
/* 0BBC */ ori    $gp, $gp, 0x0
/* 0BC0 */ nop
/* 0BC4 */ addiu  $sp, $sp, -0x28
/* 0BC8 */ sw     $ra, 0x24($sp)
/* 0BCC */ sw     $gp, 0x20($sp)
/* 0BD0 */ sw     $s1, 0x1C($sp)
/* 0BD4 */ sw     $s0, 0x18($sp)
/* 0BD8 */ or     $a2, $a0, $zero
/* 0BDC */ bnez   $a1, .LC34
/* 0BE0 */ addiu  $at, $zero, -0x1
/* 0BE4 */ bne    $a2, $at, .LC18
/* 0BE8 */ or     $s0, $zero, $zero
/* 0BEC */ addiu  $s1, $zero, 0x8
.LBF0:
/* 0BF0 */ lw     $t9, GOT_text($gp)
/* 0BF4 */ or     $a0, $s0, $zero
/* 0BF8 */ addiu  $t9, $t9, %lo(newcloudsFree)
/* 0BFC */ jalr   $t9
/* 0C00 */ nop
/* 0C04 */ addiu  $s0, $s0, 0x1
/* 0C08 */ bne    $s0, $s1, .LBF0
/* 0C0C */ lw     $gp, 0x20($sp)
/* 0C10 */ b      .LCC4
/* 0C14 */ lw     $ra, 0x24($sp)
.LC18:
/* 0C18 */ lw     $t9, GOT_text($gp)
/* 0C1C */ or     $a0, $a2, $zero
/* 0C20 */ addiu  $t9, $t9, %lo(newcloudsFree)
/* 0C24 */ jalr   $t9
/* 0C28 */ nop
/* 0C2C */ b      .LCC0
/* 0C30 */ lw     $gp, 0x20($sp)
.LC34:
/* 0C34 */ lw     $v1, GOT_bss($gp)
/* 0C38 */ lw     $a0, GOT_bss($gp)
/* 0C3C */ addiu  $v1, $v1, %lo(bss_A8)
/* 0C40 */ addiu  $a0, $a0, %lo(bss_C8)
/* 0C44 */ lw     $v0, 0x0($v1)
.LC48:
/* 0C48 */ beql   $v0, $zero, .LC60
/* 0C4C */ addiu  $v1, $v1, 0x4
/* 0C50 */ lw     $t6, 0x7090($v0)
/* 0C54 */ beq    $a2, $t6, .LC6C
/* 0C58 */ nop
/* 0C5C */ addiu  $v1, $v1, 0x4
.LC60:
/* 0C60 */ bnel   $v1, $a0, .LC48
/* 0C64 */ lw     $v0, 0x0($v1)
/* 0C68 */ lw     $v0, 0x0($v1)
.LC6C:
/* 0C6C */ beql   $v0, $zero, .LCC4
/* 0C70 */ lw     $ra, 0x24($sp)
/* 0C74 */ lw     $t7, GOT_bss($gp)
/* 0C78 */ addiu  $t7, $t7, %lo(bss_C8)
/* 0C7C */ beql   $v1, $t7, .LCC4
/* 0C80 */ lw     $ra, 0x24($sp)
/* 0C84 */ lw     $t8, 0x7090($v0)
/* 0C88 */ bnel   $a2, $t8, .LCC4
/* 0C8C */ lw     $ra, 0x24($sp)
/* 0C90 */ addiu  $t9, $zero, 0x1
/* 0C94 */ sw     $t9, 0x7098($v0)
/* 0C98 */ lw     $v0, 0x0($v1)
/* 0C9C */ mtc1   $a1, $f4
/* 0CA0 */ lw     $t0, 0x709C($v0)
/* 0CA4 */ cvt.s.w $f6, $f4
/* 0CA8 */ mtc1   $t0, $f8
/* 0CAC */ nop
/* 0CB0 */ cvt.s.w $f10, $f8
/* 0CB4 */ div.s  $f16, $f6, $f10
/* 0CB8 */ neg.s  $f18, $f16
/* 0CBC */ swc1   $f18, 0x70DC($v0)
.LCC0:
/* 0CC0 */ lw     $ra, 0x24($sp)
.LCC4:
/* 0CC4 */ lw     $s0, 0x18($sp)
/* 0CC8 */ lw     $s1, 0x1C($sp)
/* 0CCC */ jr     $ra
/* 0CD0 */ addiu  $sp, $sp, 0x28

# Per frame: fades, moves and updates all clouds.
# export 3
glabel newcloudsUpdate
/* 0CD4 */ lui    $gp, 0x0
/* 0CD8 */ ori    $gp, $gp, 0x0
/* 0CDC */ nop
/* 0CE0 */ addiu  $sp, $sp, -0xC0
/* 0CE4 */ sw     $ra, 0x4C($sp)
/* 0CE8 */ sw     $gp, 0x48($sp)
/* 0CEC */ sw     $s6, 0x44($sp)
/* 0CF0 */ sw     $s5, 0x40($sp)
/* 0CF4 */ sw     $s4, 0x3C($sp)
/* 0CF8 */ sw     $s3, 0x38($sp)
/* 0CFC */ sw     $s2, 0x34($sp)
/* 0D00 */ sw     $s1, 0x30($sp)
/* 0D04 */ sw     $s0, 0x2C($sp)
/* 0D08 */ sdc1   $f24, 0x20($sp)
/* 0D0C */ sdc1   $f22, 0x18($sp)
/* 0D10 */ sdc1   $f20, 0x10($sp)
/* 0D14 */ sw     $a0, 0xC0($sp)
/* 0D18 */ lw     $t9, GOT_camGetView($gp)
/* 0D1C */ or     $s3, $zero, $zero
/* 0D20 */ jalr   $t9
/* 0D24 */ nop
/* 0D28 */ lw     $gp, 0x48($sp)
/* 0D2C */ or     $s2, $v0, $zero
/* 0D30 */ addiu  $a0, $zero, -0x1
/* 0D34 */ lw     $t9, GOT_func_80000824($gp)
/* 0D38 */ jalr   $t9
/* 0D3C */ nop
/* 0D40 */ addiu  $at, $zero, 0x1
/* 0D44 */ beq    $v0, $at, .L1354
/* 0D48 */ lw     $gp, 0x48($sp)
/* 0D4C */ lw     $t6, GOT_D_8008C950($gp)
/* 0D50 */ lw     $at, GOT_data($gp)
/* 0D54 */ lw     $t8, GOT_bss($gp)
/* 0D58 */ lbu    $t6, 0x0($t6)
/* 0D5C */ sll    $t7, $s3, 2
/* 0D60 */ addiu  $t8, $t8, %lo(bss_A8)
/* 0D64 */ sw     $t6, %lo(data_AC)($at)
/* 0D68 */ lw     $at, GOT_data($gp)
/* 0D6C */ mtc1   $zero, $f20
/* 0D70 */ addu   $s1, $t7, $t8
/* 0D74 */ sb     $zero, %lo(data_B0)($at)
/* 0D78 */ lui    $at, 0xBF80
/* 0D7C */ mtc1   $at, $f24
/* 0D80 */ lui    $at, 0x41C0
/* 0D84 */ mtc1   $at, $f22
/* 0D88 */ addiu  $s6, $sp, 0xB0
/* 0D8C */ addiu  $s5, $sp, 0xA4
/* 0D90 */ addiu  $s4, $zero, 0x1
/* 0D94 */ lw     $s0, 0x0($s1)
.LD98:
/* 0D98 */ beqz   $s0, .LDD0
/* 0D9C */ nop
/* 0DA0 */ lw     $t9, 0x28($s0)
/* 0DA4 */ lhu    $t0, 0xB0($t9)
/* 0DA8 */ andi   $t1, $t0, 0x40
/* 0DAC */ beqz   $t1, .LDD0
/* 0DB0 */ nop
/* 0DB4 */ lw     $t9, GOT_text($gp)
/* 0DB8 */ lw     $a0, 0x7090($s0)
/* 0DBC */ addiu  $t9, $t9, %lo(newcloudsFree)
/* 0DC0 */ jalr   $t9
/* 0DC4 */ nop
/* 0DC8 */ b      .L1348
/* 0DCC */ lw     $gp, 0x48($sp)
.LDD0:
/* 0DD0 */ beqz   $s0, .LE08
/* 0DD4 */ nop
/* 0DD8 */ lw     $t2, 0x70AC($s0)
/* 0DDC */ addiu  $a0, $s0, 0x30
/* 0DE0 */ beqz   $t2, .LE08
/* 0DE4 */ nop
/* 0DE8 */ lw     $t9, GOT_text($gp)
/* 0DEC */ lw     $a1, 0x70C4($s0)
/* 0DF0 */ lw     $a2, 0x70C8($s0)
/* 0DF4 */ addiu  $t9, $t9, %lo(newcloudsMakePlaces)
/* 0DF8 */ jalr   $t9
/* 0DFC */ or     $a3, $s3, $zero
/* 0E00 */ b      .L1340
/* 0E04 */ lw     $gp, 0x48($sp)
.LE08:
/* 0E08 */ beql   $s0, $zero, .L1344
/* 0E0C */ addiu  $s3, $s3, 0x1
/* 0E10 */ lbu    $t3, 0x70FB($s0)
/* 0E14 */ bnel   $t3, $zero, .L1344
/* 0E18 */ addiu  $s3, $s3, 0x1
/* 0E1C */ lw     $t4, 0x7094($s0)
/* 0E20 */ addiu  $at, $zero, 0x4
/* 0E24 */ bnel   $t4, $at, .LE38
/* 0E28 */ lw     $t5, 0x7098($s0)
/* 0E2C */ lw     $at, GOT_data($gp)
/* 0E30 */ sb     $s4, %lo(data_B0)($at)
/* 0E34 */ lw     $t5, 0x7098($s0)
.LE38:
/* 0E38 */ beql   $t5, $zero, .LE8C
/* 0E3C */ lwc1   $f0, 0x70E0($s0)
/* 0E40 */ lwc1   $f4, 0x70E0($s0)
/* 0E44 */ lwc1   $f6, 0x70DC($s0)
/* 0E48 */ add.s  $f8, $f4, $f6
/* 0E4C */ swc1   $f8, 0x70E0($s0)
/* 0E50 */ lw     $s0, 0x0($s1)
/* 0E54 */ lwc1   $f0, 0x70E0($s0)
/* 0E58 */ c.le.s $f0, $f20
/* 0E5C */ nop
/* 0E60 */ bc1fl  .LE78
/* 0E64 */ trunc.w.s $f10, $f0
/* 0E68 */ sb     $s4, 0x70FB($s0)
/* 0E6C */ lw     $s0, 0x0($s1)
/* 0E70 */ lwc1   $f0, 0x70E0($s0)
/* 0E74 */ trunc.w.s $f10, $f0
.LE78:
/* 0E78 */ lw     $v0, 0x709C($s0)
/* 0E7C */ mfc1   $v1, $f10
/* 0E80 */ b      .LED0
/* 0E84 */ slt    $at, $v0, $v1
/* 0E88 */ lwc1   $f0, 0x70E0($s0)
.LE8C:
/* 0E8C */ lw     $v0, 0x709C($s0)
/* 0E90 */ trunc.w.s $f16, $f0
/* 0E94 */ mfc1   $v1, $f16
/* 0E98 */ nop
/* 0E9C */ slt    $at, $v1, $v0
/* 0EA0 */ beql   $at, $zero, .LED0
/* 0EA4 */ slt    $at, $v0, $v1
/* 0EA8 */ lwc1   $f18, 0x70D8($s0)
/* 0EAC */ add.s  $f4, $f0, $f18
/* 0EB0 */ swc1   $f4, 0x70E0($s0)
/* 0EB4 */ lw     $s0, 0x0($s1)
/* 0EB8 */ lwc1   $f0, 0x70E0($s0)
/* 0EBC */ lw     $v0, 0x709C($s0)
/* 0EC0 */ trunc.w.s $f6, $f0
/* 0EC4 */ mfc1   $v1, $f6
/* 0EC8 */ nop
/* 0ECC */ slt    $at, $v0, $v1
.LED0:
/* 0ED0 */ beql   $at, $zero, .LEF4
/* 0ED4 */ c.lt.s $f0, $f20
/* 0ED8 */ mtc1   $v0, $f8
/* 0EDC */ nop
/* 0EE0 */ cvt.s.w $f10, $f8
/* 0EE4 */ swc1   $f10, 0x70E0($s0)
/* 0EE8 */ lw     $s0, 0x0($s1)
/* 0EEC */ lwc1   $f0, 0x70E0($s0)
/* 0EF0 */ c.lt.s $f0, $f20
.LEF4:
/* 0EF4 */ nop
/* 0EF8 */ bc1fl  .LF0C
/* 0EFC */ lw     $a0, 0x28($s0)
/* 0F00 */ swc1   $f20, 0x70E0($s0)
/* 0F04 */ lw     $s0, 0x0($s1)
/* 0F08 */ lw     $a0, 0x28($s0)
.LF0C:
/* 0F0C */ beql   $a0, $zero, .LF34
/* 0F10 */ lbu    $t9, 0x70FE($s0)
/* 0F14 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 0F18 */ addiu  $a1, $sp, 0x98
/* 0F1C */ addiu  $a2, $sp, 0x9C
/* 0F20 */ jalr   $t9
/* 0F24 */ addiu  $a3, $sp, 0xA0
/* 0F28 */ lw     $gp, 0x48($sp)
/* 0F2C */ lw     $s0, 0x0($s1)
/* 0F30 */ lbu    $t9, 0x70FE($s0)
.LF34:
/* 0F34 */ beql   $t9, $zero, .LFDC
/* 0F38 */ lwc1   $f4, 0x70EC($s0)
/* 0F3C */ beqz   $s2, .LFD8
/* 0F40 */ lui    $at, 0x42C8
/* 0F44 */ mtc1   $at, $f16
/* 0F48 */ lui    $at, 0x3F80
/* 0F4C */ mtc1   $at, $f18
/* 0F50 */ swc1   $f20, 0x84($sp)
/* 0F54 */ swc1   $f20, 0x88($sp)
/* 0F58 */ swc1   $f20, 0x74($sp)
/* 0F5C */ swc1   $f20, 0x78($sp)
/* 0F60 */ swc1   $f20, 0x7C($sp)
/* 0F64 */ sh     $zero, 0x6C($sp)
/* 0F68 */ sh     $zero, 0x6A($sp)
/* 0F6C */ swc1   $f16, 0x8C($sp)
/* 0F70 */ swc1   $f18, 0x70($sp)
/* 0F74 */ lh     $t0, 0x0($s2)
/* 0F78 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0F7C */ ori    $t1, $zero, 0xFFFF
/* 0F80 */ subu   $t2, $t1, $t0
/* 0F84 */ sh     $t2, 0x68($sp)
/* 0F88 */ addiu  $a0, $sp, 0x68
/* 0F8C */ jalr   $t9
/* 0F90 */ addiu  $a1, $sp, 0x84
/* 0F94 */ lwc1   $f4, 0x84($sp)
/* 0F98 */ lwc1   $f6, 0x44($s2)
/* 0F9C */ lui    $at, 0x4270
/* 0FA0 */ mtc1   $at, $f16
/* 0FA4 */ add.s  $f8, $f4, $f6
/* 0FA8 */ lwc1   $f4, 0x88($sp)
/* 0FAC */ lw     $gp, 0x48($sp)
/* 0FB0 */ lw     $s0, 0x0($s1)
/* 0FB4 */ swc1   $f8, 0x98($sp)
/* 0FB8 */ lwc1   $f10, 0x48($s2)
/* 0FBC */ lwc1   $f8, 0x8C($sp)
/* 0FC0 */ sub.s  $f18, $f10, $f16
/* 0FC4 */ add.s  $f6, $f4, $f18
/* 0FC8 */ swc1   $f6, 0x9C($sp)
/* 0FCC */ lwc1   $f10, 0x4C($s2)
/* 0FD0 */ add.s  $f16, $f8, $f10
/* 0FD4 */ swc1   $f16, 0xA0($sp)
.LFD8:
/* 0FD8 */ lwc1   $f4, 0x70EC($s0)
.LFDC:
/* 0FDC */ lwc1   $f18, 0x70F0($s0)
/* 0FE0 */ add.s  $f6, $f4, $f18
/* 0FE4 */ swc1   $f6, 0x70EC($s0)
/* 0FE8 */ lw     $s0, 0x0($s1)
/* 0FEC */ lwc1   $f8, 0x70E4($s0)
/* 0FF0 */ c.eq.s $f20, $f8
/* 0FF4 */ nop
/* 0FF8 */ bc1tl  .L1088
/* 0FFC */ lbu    $t6, 0x70F9($s0)
/* 1000 */ lwc1   $f0, 0x70EC($s0)
/* 1004 */ lwc1   $f10, 0x70E8($s0)
/* 1008 */ c.lt.s $f10, $f0
/* 100C */ nop
/* 1010 */ bc1fl  .L1030
/* 1014 */ c.lt.s $f0, $f20
/* 1018 */ lwc1   $f16, 0x70F0($s0)
/* 101C */ mul.s  $f4, $f16, $f24
/* 1020 */ swc1   $f4, 0x70F0($s0)
/* 1024 */ b      .L1084
/* 1028 */ lw     $s0, 0x0($s1)
/* 102C */ c.lt.s $f0, $f20
.L1030:
/* 1030 */ nop
/* 1034 */ bc1fl  .L1088
/* 1038 */ lbu    $t6, 0x70F9($s0)
/* 103C */ lwc1   $f18, 0x70F0($s0)
/* 1040 */ addiu  $a0, $zero, 0x1
/* 1044 */ mul.s  $f6, $f18, $f24
/* 1048 */ swc1   $f6, 0x70F0($s0)
/* 104C */ lw     $t3, 0x0($s1)
/* 1050 */ lw     $t9, GOT_mathRnd($gp)
/* 1054 */ lwc1   $f0, 0x70E4($t3)
/* 1058 */ add.s  $f8, $f0, $f0
/* 105C */ trunc.w.s $f10, $f8
/* 1060 */ mfc1   $a1, $f10
/* 1064 */ jalr   $t9
/* 1068 */ nop
/* 106C */ mtc1   $v0, $f16
/* 1070 */ lw     $t5, 0x0($s1)
/* 1074 */ lw     $gp, 0x48($sp)
/* 1078 */ cvt.s.w $f4, $f16
/* 107C */ swc1   $f4, 0x70E8($t5)
/* 1080 */ lw     $s0, 0x0($s1)
.L1084:
/* 1084 */ lbu    $t6, 0x70F9($s0)
.L1088:
/* 1088 */ lwc1   $f18, 0x98($sp)
/* 108C */ or     $a0, $s5, $zero
/* 1090 */ bnez   $t6, .L12C0
/* 1094 */ or     $a1, $s6, $zero
/* 1098 */ lwc1   $f6, 0x9C($sp)
/* 109C */ lwc1   $f8, 0xA0($sp)
/* 10A0 */ lw     $t9, GOT_text($gp)
/* 10A4 */ swc1   $f18, 0xB0($sp)
/* 10A8 */ swc1   $f6, 0xB4($sp)
/* 10AC */ swc1   $f8, 0xB8($sp)
/* 10B0 */ addiu  $t9, $t9, %lo(newcloudsWindAt)
/* 10B4 */ jalr   $t9
/* 10B8 */ lw     $a2, 0x70E4($s0)
/* 10BC */ lw     $s0, 0x0($s1)
/* 10C0 */ lw     $gp, 0x48($sp)
/* 10C4 */ lw     $t7, 0x7094($s0)
/* 10C8 */ bnel   $t7, $zero, .L1210
/* 10CC */ lw     $a0, 0x28($s0)
/* 10D0 */ lw     $a0, 0x28($s0)
/* 10D4 */ lwc1   $f18, 0xA4($sp)
/* 10D8 */ lwc1   $f0, 0x2C($a0)
/* 10DC */ lwc1   $f2, 0x24($a0)
/* 10E0 */ mul.s  $f10, $f0, $f0
/* 10E4 */ nop
/* 10E8 */ mul.s  $f16, $f2, $f2
/* 10EC */ add.s  $f12, $f10, $f16
/* 10F0 */ c.eq.s $f12, $f20
/* 10F4 */ nop
/* 10F8 */ bc1t   .L11D0
/* 10FC */ nop
/* 1100 */ lw     $t9, GOT_sqrtf($gp)
/* 1104 */ jalr   $t9
/* 1108 */ nop
/* 110C */ lui    $at, 0x4000
/* 1110 */ mtc1   $at, $f4
/* 1114 */ lw     $gp, 0x48($sp)
/* 1118 */ c.lt.s $f0, $f4
/* 111C */ nop
/* 1120 */ bc1fl  .L1180
/* 1124 */ lw     $s0, 0x0($s1)
/* 1128 */ lw     $s0, 0x0($s1)
/* 112C */ lwc1   $f8, 0xA4($sp)
/* 1130 */ lw     $t8, 0x28($s0)
/* 1134 */ lwc1   $f16, 0x70EC($s0)
/* 1138 */ lwc1   $f18, 0x24($t8)
/* 113C */ mul.s  $f6, $f18, $f22
/* 1140 */ add.s  $f10, $f6, $f8
/* 1144 */ add.s  $f4, $f16, $f10
/* 1148 */ neg.s  $f18, $f4
/* 114C */ swc1   $f18, 0x70CC($s0)
/* 1150 */ lw     $s0, 0x0($s1)
/* 1154 */ lwc1   $f16, 0xAC($sp)
/* 1158 */ lw     $t9, 0x28($s0)
/* 115C */ lwc1   $f4, 0x70EC($s0)
/* 1160 */ lwc1   $f6, 0x2C($t9)
/* 1164 */ mul.s  $f8, $f6, $f22
/* 1168 */ add.s  $f10, $f8, $f16
/* 116C */ add.s  $f18, $f4, $f10
/* 1170 */ neg.s  $f6, $f18
/* 1174 */ b      .L11F8
/* 1178 */ swc1   $f6, 0x70D0($s0)
/* 117C */ lw     $s0, 0x0($s1)
.L1180:
/* 1180 */ lwc1   $f4, 0xA4($sp)
/* 1184 */ lw     $t1, 0x28($s0)
/* 1188 */ lwc1   $f18, 0x70EC($s0)
/* 118C */ lwc1   $f8, 0x24($t1)
/* 1190 */ mul.s  $f16, $f8, $f22
/* 1194 */ add.s  $f10, $f16, $f4
/* 1198 */ add.s  $f6, $f18, $f10
/* 119C */ neg.s  $f8, $f6
/* 11A0 */ swc1   $f8, 0x70CC($s0)
/* 11A4 */ lw     $s0, 0x0($s1)
/* 11A8 */ lwc1   $f18, 0xAC($sp)
/* 11AC */ lw     $t0, 0x28($s0)
/* 11B0 */ lwc1   $f6, 0x70EC($s0)
/* 11B4 */ lwc1   $f16, 0x2C($t0)
/* 11B8 */ mul.s  $f4, $f16, $f22
/* 11BC */ add.s  $f10, $f4, $f18
/* 11C0 */ add.s  $f8, $f6, $f10
/* 11C4 */ neg.s  $f16, $f8
/* 11C8 */ b      .L11F8
/* 11CC */ swc1   $f16, 0x70D0($s0)
.L11D0:
/* 11D0 */ lwc1   $f4, 0x70EC($s0)
/* 11D4 */ add.s  $f6, $f4, $f18
/* 11D8 */ neg.s  $f10, $f6
/* 11DC */ swc1   $f10, 0x70CC($s0)
/* 11E0 */ lw     $s0, 0x0($s1)
/* 11E4 */ lwc1   $f16, 0xAC($sp)
/* 11E8 */ lwc1   $f8, 0x70EC($s0)
/* 11EC */ add.s  $f4, $f8, $f16
/* 11F0 */ neg.s  $f18, $f4
/* 11F4 */ swc1   $f18, 0x70D0($s0)
.L11F8:
/* 11F8 */ lw     $s0, 0x0($s1)
/* 11FC */ lw     $t2, 0x28($s0)
/* 1200 */ lwc1   $f6, 0x28($t2)
/* 1204 */ b      .L1298
/* 1208 */ swc1   $f6, 0x70D4($s0)
/* 120C */ lw     $a0, 0x28($s0)
.L1210:
/* 1210 */ lwc1   $f18, 0xA4($sp)
/* 1214 */ beql   $a0, $zero, .L126C
/* 1218 */ lwc1   $f16, 0x70EC($s0)
/* 121C */ lwc1   $f10, 0x24($a0)
/* 1220 */ lwc1   $f16, 0xA4($sp)
/* 1224 */ lwc1   $f18, 0x70EC($s0)
/* 1228 */ mul.s  $f8, $f10, $f22
/* 122C */ add.s  $f4, $f8, $f16
/* 1230 */ add.s  $f6, $f18, $f4
/* 1234 */ neg.s  $f10, $f6
/* 1238 */ swc1   $f10, 0x70CC($s0)
/* 123C */ lw     $s0, 0x0($s1)
/* 1240 */ lwc1   $f18, 0xAC($sp)
/* 1244 */ lw     $t3, 0x28($s0)
/* 1248 */ lwc1   $f6, 0x70EC($s0)
/* 124C */ lwc1   $f8, 0x2C($t3)
/* 1250 */ mul.s  $f16, $f8, $f22
/* 1254 */ add.s  $f4, $f16, $f18
/* 1258 */ add.s  $f10, $f6, $f4
/* 125C */ neg.s  $f8, $f10
/* 1260 */ b      .L1290
/* 1264 */ swc1   $f8, 0x70D0($s0)
/* 1268 */ lwc1   $f16, 0x70EC($s0)
.L126C:
/* 126C */ add.s  $f6, $f16, $f18
/* 1270 */ neg.s  $f4, $f6
/* 1274 */ swc1   $f4, 0x70CC($s0)
/* 1278 */ lw     $s0, 0x0($s1)
/* 127C */ lwc1   $f8, 0xAC($sp)
/* 1280 */ lwc1   $f10, 0x70EC($s0)
/* 1284 */ add.s  $f16, $f10, $f8
/* 1288 */ neg.s  $f18, $f16
/* 128C */ swc1   $f18, 0x70D0($s0)
.L1290:
/* 1290 */ lw     $t4, 0x0($s1)
/* 1294 */ swc1   $f20, 0x70D4($t4)
.L1298:
/* 1298 */ lwc1   $f6, 0x98($sp)
/* 129C */ lw     $t5, 0x0($s1)
/* 12A0 */ swc1   $f6, 0x70B8($t5)
/* 12A4 */ lw     $t6, 0x0($s1)
/* 12A8 */ lwc1   $f4, 0x9C($sp)
/* 12AC */ swc1   $f4, 0x70BC($t6)
/* 12B0 */ lw     $t7, 0x0($s1)
/* 12B4 */ lwc1   $f10, 0xA0($sp)
/* 12B8 */ b      .L1324
/* 12BC */ swc1   $f10, 0x70C0($t7)
.L12C0:
/* 12C0 */ lwc1   $f8, 0x70B8($s0)
/* 12C4 */ lw     $t9, GOT_text($gp)
/* 12C8 */ or     $a0, $s5, $zero
/* 12CC */ swc1   $f8, 0xB0($sp)
/* 12D0 */ lwc1   $f16, 0x70BC($s0)
/* 12D4 */ addiu  $t9, $t9, %lo(newcloudsWindAt)
/* 12D8 */ or     $a1, $s6, $zero
/* 12DC */ swc1   $f16, 0xB4($sp)
/* 12E0 */ lwc1   $f18, 0x70C0($s0)
/* 12E4 */ swc1   $f18, 0xB8($sp)
/* 12E8 */ jalr   $t9
/* 12EC */ lw     $a2, 0x70E4($s0)
/* 12F0 */ lw     $s0, 0x0($s1)
/* 12F4 */ lwc1   $f4, 0xA4($sp)
/* 12F8 */ lw     $gp, 0x48($sp)
/* 12FC */ lwc1   $f6, 0x70EC($s0)
/* 1300 */ sub.s  $f10, $f6, $f4
/* 1304 */ swc1   $f10, 0x70CC($s0)
/* 1308 */ lw     $s0, 0x0($s1)
/* 130C */ lwc1   $f16, 0xAC($sp)
/* 1310 */ lwc1   $f8, 0x70EC($s0)
/* 1314 */ sub.s  $f18, $f8, $f16
/* 1318 */ swc1   $f18, 0x70D0($s0)
/* 131C */ lw     $t8, 0x0($s1)
/* 1320 */ swc1   $f20, 0x70D4($t8)
.L1324:
/* 1324 */ lw     $t9, 0x0($s1)
/* 1328 */ lw     $a0, 0x7090($t9)
/* 132C */ lw     $t9, GOT_text($gp)
/* 1330 */ addiu  $t9, $t9, %lo(newcloudsUpdateOne)
/* 1334 */ jalr   $t9
/* 1338 */ nop
/* 133C */ lw     $gp, 0x48($sp)
.L1340:
/* 1340 */ addiu  $s3, $s3, 0x1
.L1344:
/* 1344 */ addiu  $s1, $s1, 0x4
.L1348:
/* 1348 */ slti   $at, $s3, 0x8
/* 134C */ bnel   $at, $zero, .LD98
/* 1350 */ lw     $s0, 0x0($s1)
.L1354:
/* 1354 */ lw     $ra, 0x4C($sp)
/* 1358 */ ldc1   $f20, 0x10($sp)
/* 135C */ ldc1   $f22, 0x18($sp)
/* 1360 */ ldc1   $f24, 0x20($sp)
/* 1364 */ lw     $s0, 0x2C($sp)
/* 1368 */ lw     $s1, 0x30($sp)
/* 136C */ lw     $s2, 0x34($sp)
/* 1370 */ lw     $s3, 0x38($sp)
/* 1374 */ lw     $s4, 0x3C($sp)
/* 1378 */ lw     $s5, 0x40($sp)
/* 137C */ lw     $s6, 0x44($sp)
/* 1380 */ jr     $ra
/* 1384 */ addiu  $sp, $sp, 0xC0

# Draws all clouds that are not hidden.
# export 4
glabel newcloudsDraw
/* 1388 */ lui    $gp, 0x0
/* 138C */ ori    $gp, $gp, 0x0
/* 1390 */ nop
/* 1394 */ addiu  $sp, $sp, -0x28
/* 1398 */ sw     $s2, 0x1C($sp)
/* 139C */ or     $s2, $a0, $zero
/* 13A0 */ sw     $ra, 0x24($sp)
/* 13A4 */ sw     $gp, 0x20($sp)
/* 13A8 */ sw     $s1, 0x18($sp)
/* 13AC */ sw     $s0, 0x14($sp)
/* 13B0 */ lw     $s0, GOT_bss($gp)
/* 13B4 */ lw     $s1, GOT_bss($gp)
/* 13B8 */ addiu  $s0, $s0, %lo(bss_A8)
/* 13BC */ addiu  $s1, $s1, %lo(bss_C8)
/* 13C0 */ lw     $v0, 0x0($s0)
.L13C4:
/* 13C4 */ beql   $v0, $zero, .L13F8
/* 13C8 */ addiu  $s0, $s0, 0x4
/* 13CC */ lbu    $t6, 0x70FB($v0)
/* 13D0 */ bnel   $t6, $zero, .L13F8
/* 13D4 */ addiu  $s0, $s0, 0x4
/* 13D8 */ lw     $t9, GOT_text($gp)
/* 13DC */ or     $a0, $s2, $zero
/* 13E0 */ lw     $a1, 0x7090($v0)
/* 13E4 */ addiu  $t9, $t9, %lo(newcloudsDrawOne)
/* 13E8 */ jalr   $t9
/* 13EC */ nop
/* 13F0 */ lw     $gp, 0x20($sp)
/* 13F4 */ addiu  $s0, $s0, 0x4
.L13F8:
/* 13F8 */ bnel   $s0, $s1, .L13C4
/* 13FC */ lw     $v0, 0x0($s0)
/* 1400 */ lw     $ra, 0x24($sp)
/* 1404 */ lw     $s0, 0x14($sp)
/* 1408 */ lw     $s1, 0x18($sp)
/* 140C */ lw     $s2, 0x1C($sp)
/* 1410 */ jr     $ra
/* 1414 */ addiu  $sp, $sp, 0x28

# returns 1 if newcloudsUpdate found a cloud of kind 4 (the one with lightning)
# export 5
glabel newcloudsIsType4Active
/* 1418 */ lui    $gp, 0x0
/* 141C */ ori    $gp, $gp, 0x0
/* 1420 */ nop
/* 1424 */ lw     $v0, GOT_data($gp)
/* 1428 */ lbu    $v0, %lo(data_B0)($v0)
/* 142C */ jr     $ra
/* 1430 */ nop

# Lightning: 1 starts a flash, else draws it over the whole screen.
# export 6
glabel newcloudsFlash
/* 1434 */ lui    $gp, 0x0
/* 1438 */ ori    $gp, $gp, 0x0
/* 143C */ nop
/* 1440 */ addiu  $sp, $sp, -0x60
/* 1444 */ sw     $s0, 0x24($sp)
/* 1448 */ or     $s0, $a0, $zero
/* 144C */ sw     $ra, 0x2C($sp)
/* 1450 */ sw     $gp, 0x28($sp)
/* 1454 */ sw     $a1, 0x64($sp)
/* 1458 */ sw     $a2, 0x68($sp)
/* 145C */ lw     $t6, GOT_bss($gp)
/* 1460 */ lw     $t9, GOT_camGetView($gp)
/* 1464 */ lw     $t6, %lo(bss_C8)($t6)
/* 1468 */ jalr   $t9
/* 146C */ sw     $t6, 0x5C($sp)
/* 1470 */ lw     $gp, 0x28($sp)
/* 1474 */ sw     $v0, 0x58($sp)
/* 1478 */ addiu  $a0, $zero, 0x5
/* 147C */ lw     $t9, GOT_mathRnd($gp)
/* 1480 */ addiu  $a1, $zero, 0x5
/* 1484 */ jalr   $t9
/* 1488 */ nop
/* 148C */ lw     $gp, 0x28($sp)
/* 1490 */ sw     $v0, 0x3C($sp)
/* 1494 */ lw     $t9, GOT_viGetSize($gp)
/* 1498 */ jalr   $t9
/* 149C */ nop
/* 14A0 */ lw     $v1, 0x68($sp)
/* 14A4 */ sra    $t7, $v0, 16
/* 14A8 */ andi   $t8, $t7, 0xFFFF
/* 14AC */ andi   $t9, $v0, 0xFFFF
/* 14B0 */ addiu  $at, $zero, 0x2
/* 14B4 */ lw     $gp, 0x28($sp)
/* 14B8 */ sw     $t8, 0x34($sp)
/* 14BC */ bne    $v1, $at, .L1530
/* 14C0 */ sw     $t9, 0x38($sp)
/* 14C4 */ lw     $t4, GOT_bss($gp)
/* 14C8 */ lbu    $t4, %lo(bss_D8)($t4)
/* 14CC */ bnel   $t4, $zero, .L1B88
/* 14D0 */ lw     $ra, 0x2C($sp)
/* 14D4 */ lw     $t5, GOT_data($gp)
/* 14D8 */ lbu    $a1, 0x3F($sp)
/* 14DC */ or     $a0, $s0, $zero
/* 14E0 */ lh     $t5, %lo(data_CC)($t5)
/* 14E4 */ or     $a2, $a1, $zero
/* 14E8 */ beql   $t5, $zero, .L1B88
/* 14EC */ lw     $ra, 0x2C($sp)
/* 14F0 */ lw     $t9, GOT_dlSetFogColour($gp)
/* 14F4 */ addiu  $t6, $zero, 0x37
/* 14F8 */ sw     $t6, 0x10($sp)
/* 14FC */ jalr   $t9
/* 1500 */ andi   $a3, $a1, 0xFF
/* 1504 */ lw     $gp, 0x28($sp)
/* 1508 */ lw     $v0, 0x0($s0)
/* 150C */ lui    $t9, 0xB1C
/* 1510 */ ori    $t9, $t9, 0xF6C8
/* 1514 */ addiu  $t7, $v0, 0x8
/* 1518 */ sw     $t7, 0x0($s0)
/* 151C */ lui    $t8, 0xDB08
/* 1520 */ sw     $t8, 0x0($v0)
/* 1524 */ sw     $t9, 0x4($v0)
/* 1528 */ b      .L1B88
/* 152C */ lw     $ra, 0x2C($sp)
.L1530:
/* 1530 */ addiu  $at, $zero, 0x1
/* 1534 */ bne    $v1, $at, .L154C
/* 1538 */ nop
/* 153C */ lw     $at, GOT_bss($gp)
/* 1540 */ addiu  $t4, $zero, 0x1
/* 1544 */ b      .L1B84
/* 1548 */ sb     $t4, %lo(bss_D8)($at)
.L154C:
/* 154C */ lw     $t5, GOT_bss($gp)
/* 1550 */ lbu    $t5, %lo(bss_D8)($t5)
/* 1554 */ beqz   $t5, .L160C
/* 1558 */ nop
/* 155C */ lw     $t9, GOT_func_8004B948($gp)
/* 1560 */ addiu  $a0, $zero, 0x1
/* 1564 */ jalr   $t9
/* 1568 */ nop
/* 156C */ lw     $gp, 0x28($sp)
/* 1570 */ addiu  $t6, $zero, 0x1E
/* 1574 */ or     $a0, $zero, $zero
/* 1578 */ lw     $t9, GOT_mathRnd($gp)
/* 157C */ lw     $at, GOT_data($gp)
/* 1580 */ addiu  $a1, $zero, 0x9B
/* 1584 */ jalr   $t9
/* 1588 */ sh     $t6, %lo(data_CC)($at)
/* 158C */ lw     $gp, 0x28($sp)
/* 1590 */ addiu  $t7, $v0, 0x64
/* 1594 */ or     $a0, $zero, $zero
/* 1598 */ lw     $t9, GOT_mathRnd($gp)
/* 159C */ lw     $at, GOT_data($gp)
/* 15A0 */ addiu  $a1, $zero, 0x9B
/* 15A4 */ jalr   $t9
/* 15A8 */ sw     $t7, %lo(data_D8)($at)
/* 15AC */ lw     $gp, 0x28($sp)
/* 15B0 */ addiu  $t8, $v0, 0x64
/* 15B4 */ or     $a0, $zero, $zero
/* 15B8 */ lw     $t9, GOT_mathRnd($gp)
/* 15BC */ lw     $at, GOT_data($gp)
/* 15C0 */ addiu  $a1, $zero, 0x9B
/* 15C4 */ jalr   $t9
/* 15C8 */ sw     $t8, %lo(data_DC)($at)
/* 15CC */ lw     $gp, 0x28($sp)
/* 15D0 */ addiu  $t9, $v0, 0x64
/* 15D4 */ addiu  $t4, $zero, 0x1
/* 15D8 */ lw     $at, GOT_data($gp)
/* 15DC */ lw     $t0, GOT_data($gp)
/* 15E0 */ lw     $t1, GOT_data($gp)
/* 15E4 */ sw     $t9, %lo(data_E0)($at)
/* 15E8 */ lw     $at, GOT_bss($gp)
/* 15EC */ lw     $v1, GOT_data($gp)
/* 15F0 */ addiu  $t0, $t0, %lo(data_D4)
/* 15F4 */ addiu  $t1, $t1, %lo(data_D0)
/* 15F8 */ sh     $t4, 0x0($t1)
/* 15FC */ sh     $zero, 0x0($t0)
/* 1600 */ sb     $zero, %lo(bss_D8)($at)
/* 1604 */ b      .L1634
/* 1608 */ lh     $v1, %lo(data_CC)($v1)
.L160C:
/* 160C */ lw     $v1, GOT_data($gp)
/* 1610 */ lh     $v1, %lo(data_CC)($v1)
/* 1614 */ bnez   $v1, .L1634
/* 1618 */ nop
/* 161C */ lw     $t9, GOT_func_8004B948($gp)
/* 1620 */ or     $a0, $zero, $zero
/* 1624 */ jalr   $t9
/* 1628 */ nop
/* 162C */ b      .L1B84
/* 1630 */ lw     $gp, 0x28($sp)
.L1634:
/* 1634 */ lw     $v0, GOT_data($gp)
/* 1638 */ lw     $t5, 0x64($sp)
/* 163C */ lw     $t1, GOT_data($gp)
/* 1640 */ addiu  $v0, $v0, %lo(data_CC)
/* 1644 */ subu   $t6, $v1, $t5
/* 1648 */ sh     $t6, 0x0($v0)
/* 164C */ lh     $t7, 0x0($v0)
/* 1650 */ or     $a0, $s0, $zero
/* 1654 */ addiu  $t4, $zero, 0x37
/* 1658 */ bgez   $t7, .L1664
/* 165C */ addiu  $t1, $t1, %lo(data_D0)
/* 1660 */ sh     $zero, 0x0($v0)
.L1664:
/* 1664 */ lh     $t8, 0x0($t1)
/* 1668 */ beql   $t8, $zero, .L1688
/* 166C */ lbu    $a1, 0x3F($sp)
/* 1670 */ lh     $t9, 0x0($v0)
/* 1674 */ slti   $at, $t9, 0x10
/* 1678 */ beql   $at, $zero, .L1688
/* 167C */ lbu    $a1, 0x3F($sp)
/* 1680 */ sh     $zero, 0x0($t1)
/* 1684 */ lbu    $a1, 0x3F($sp)
.L1688:
/* 1688 */ lw     $t9, GOT_dlSetFogColour($gp)
/* 168C */ sw     $t4, 0x10($sp)
/* 1690 */ or     $a2, $a1, $zero
/* 1694 */ jalr   $t9
/* 1698 */ andi   $a3, $a1, 0xFF
/* 169C */ lw     $gp, 0x28($sp)
/* 16A0 */ lw     $v0, 0x0($s0)
/* 16A4 */ lui    $t7, 0xB1C
/* 16A8 */ ori    $t7, $t7, 0xF6C8
/* 16AC */ addiu  $t5, $v0, 0x8
/* 16B0 */ sw     $t5, 0x0($s0)
/* 16B4 */ lui    $t6, 0xDB08
/* 16B8 */ sw     $t6, 0x0($v0)
/* 16BC */ sw     $t7, 0x4($v0)
/* 16C0 */ lw     $t9, GOT_func_80041E08($gp)
/* 16C4 */ jalr   $t9
/* 16C8 */ nop
/* 16CC */ lw     $gp, 0x28($sp)
/* 16D0 */ or     $a0, $s0, $zero
/* 16D4 */ or     $a1, $zero, $zero
/* 16D8 */ lw     $t0, GOT_data($gp)
/* 16DC */ or     $a2, $zero, $zero
/* 16E0 */ beqz   $v0, .L16F0
/* 16E4 */ addiu  $t0, $t0, %lo(data_D4)
/* 16E8 */ addiu  $t8, $zero, 0xC0
/* 16EC */ sw     $t8, 0x34($sp)
.L16F0:
/* 16F0 */ lw     $t9, GOT_data($gp)
/* 16F4 */ or     $a3, $zero, $zero
/* 16F8 */ lh     $t9, %lo(data_D0)($t9)
/* 16FC */ beql   $t9, $zero, .L1728
/* 1700 */ lw     $t9, 0x64($sp)
/* 1704 */ lw     $t5, 0x64($sp)
/* 1708 */ lh     $t4, 0x0($t0)
/* 170C */ sll    $t6, $t5, 2
/* 1710 */ subu   $t6, $t6, $t5
/* 1714 */ sll    $t6, $t6, 2
/* 1718 */ addu   $t7, $t4, $t6
/* 171C */ b      .L1740
/* 1720 */ sh     $t7, 0x0($t0)
/* 1724 */ lw     $t9, 0x64($sp)
.L1728:
/* 1728 */ lh     $t8, 0x0($t0)
/* 172C */ sll    $t5, $t9, 2
/* 1730 */ subu   $t5, $t5, $t9
/* 1734 */ sll    $t5, $t5, 2
/* 1738 */ subu   $t4, $t8, $t5
/* 173C */ sh     $t4, 0x0($t0)
.L1740:
/* 1740 */ lh     $v0, 0x0($t0)
/* 1744 */ slti   $at, $v0, 0x100
/* 1748 */ bnez   $at, .L1758
/* 174C */ addiu  $t6, $zero, 0xFF
/* 1750 */ sh     $t6, 0x0($t0)
/* 1754 */ lh     $v0, 0x0($t0)
.L1758:
/* 1758 */ bgez   $v0, .L1764
/* 175C */ nop
/* 1760 */ sh     $zero, 0x0($t0)
.L1764:
/* 1764 */ lw     $t9, GOT_texSetup($gp)
/* 1768 */ sw     $zero, 0x10($sp)
/* 176C */ sw     $zero, 0x14($sp)
/* 1770 */ jalr   $t9
/* 1774 */ sw     $zero, 0x18($sp)
/* 1778 */ lw     $gp, 0x28($sp)
/* 177C */ lw     $v0, 0x0($s0)
/* 1780 */ lui    $t7, 0xFC11
/* 1784 */ lui    $t9, 0xFF2F
/* 1788 */ ori    $t9, $t9, 0xFFFF
/* 178C */ ori    $t7, $t7, 0x9623
/* 1790 */ sw     $t7, 0x0($v0)
/* 1794 */ sw     $t9, 0x4($v0)
/* 1798 */ lw     $t9, GOT_dlSetCombine($gp)
/* 179C */ or     $a0, $s0, $zero
/* 17A0 */ jalr   $t9
/* 17A4 */ nop
/* 17A8 */ lw     $gp, 0x28($sp)
/* 17AC */ lw     $v0, 0x0($s0)
/* 17B0 */ lui    $t8, 0xEF00
/* 17B4 */ lui    $t5, 0x40
/* 17B8 */ ori    $t5, $t5, 0x4240
/* 17BC */ ori    $t8, $t8, 0x2C00
/* 17C0 */ sw     $t8, 0x0($v0)
/* 17C4 */ sw     $t5, 0x4($v0)
/* 17C8 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 17CC */ or     $a0, $s0, $zero
/* 17D0 */ jalr   $t9
/* 17D4 */ nop
/* 17D8 */ lw     $gp, 0x28($sp)
/* 17DC */ or     $a0, $zero, $zero
/* 17E0 */ addiu  $a1, $zero, 0xFF
/* 17E4 */ lw     $t9, GOT_mathRnd($gp)
/* 17E8 */ jalr   $t9
/* 17EC */ nop
/* 17F0 */ lw     $gp, 0x28($sp)
/* 17F4 */ or     $a0, $s0, $zero
/* 17F8 */ lw     $t0, GOT_data($gp)
/* 17FC */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1800 */ lw     $a1, GOT_data($gp)
/* 1804 */ addiu  $t0, $t0, %lo(data_D4)
/* 1808 */ lh     $t4, 0x0($t0)
/* 180C */ lw     $a2, GOT_data($gp)
/* 1810 */ lw     $a3, GOT_data($gp)
/* 1814 */ multu  $v0, $t4
/* 1818 */ lbu    $a1, %lo(data_D8+3)($a1)
/* 181C */ lbu    $a2, %lo(data_DC+3)($a2)
/* 1820 */ lbu    $a3, %lo(data_E0+3)($a3)
/* 1824 */ mflo   $t6
/* 1828 */ sra    $t7, $t6, 8
/* 182C */ jalr   $t9
/* 1830 */ sw     $t7, 0x10($sp)
/* 1834 */ lw     $gp, 0x28($sp)
/* 1838 */ lw     $v0, 0x0($s0)
/* 183C */ lui    $t8, 0xFD70
/* 1840 */ lui    $t7, 0xF570
/* 1844 */ addiu  $t9, $v0, 0x8
/* 1848 */ sw     $t9, 0x0($s0)
/* 184C */ sw     $t8, 0x0($v0)
/* 1850 */ lw     $t5, 0x5C($sp)
/* 1854 */ addiu  $t4, $t5, 0x20
/* 1858 */ sw     $t4, 0x4($v0)
/* 185C */ lw     $v0, 0x0($s0)
/* 1860 */ lui    $t9, 0x708
/* 1864 */ ori    $t9, $t9, 0x200
/* 1868 */ addiu  $t6, $v0, 0x8
/* 186C */ sw     $t6, 0x0($s0)
/* 1870 */ sw     $t9, 0x4($v0)
/* 1874 */ sw     $t7, 0x0($v0)
/* 1878 */ lw     $v0, 0x0($s0)
/* 187C */ lui    $t5, 0xE600
/* 1880 */ lui    $t6, 0xF300
/* 1884 */ addiu  $t8, $v0, 0x8
/* 1888 */ sw     $t8, 0x0($s0)
/* 188C */ sw     $zero, 0x4($v0)
/* 1890 */ sw     $t5, 0x0($v0)
/* 1894 */ lw     $v0, 0x0($s0)
/* 1898 */ lui    $t7, 0x77F
/* 189C */ ori    $t7, $t7, 0xF100
/* 18A0 */ addiu  $t4, $v0, 0x8
/* 18A4 */ sw     $t4, 0x0($s0)
/* 18A8 */ sw     $t6, 0x0($v0)
/* 18AC */ lw     $t3, 0x58($sp)
/* 18B0 */ lw     $t2, 0x34($sp)
/* 18B4 */ sw     $t7, 0x4($v0)
/* 18B8 */ lw     $v0, 0x0($s0)
/* 18BC */ lui    $t8, 0xE700
/* 18C0 */ lui    $t4, 0xF568
/* 18C4 */ addiu  $t9, $v0, 0x8
/* 18C8 */ sw     $t9, 0x0($s0)
/* 18CC */ sw     $zero, 0x4($v0)
/* 18D0 */ sw     $t8, 0x0($v0)
/* 18D4 */ lw     $v0, 0x0($s0)
/* 18D8 */ lui    $t6, 0x8
/* 18DC */ ori    $t6, $t6, 0x200
/* 18E0 */ addiu  $t5, $v0, 0x8
/* 18E4 */ sw     $t5, 0x0($s0)
/* 18E8 */ ori    $t4, $t4, 0x1000
/* 18EC */ sw     $t4, 0x0($v0)
/* 18F0 */ sw     $t6, 0x4($v0)
/* 18F4 */ lw     $v0, 0x0($s0)
/* 18F8 */ lui    $t8, 0xF
/* 18FC */ ori    $t8, $t8, 0xC0FC
/* 1900 */ addiu  $t7, $v0, 0x8
/* 1904 */ sw     $t7, 0x0($s0)
/* 1908 */ lui    $t9, 0xF200
/* 190C */ sw     $t9, 0x0($v0)
/* 1910 */ sw     $t8, 0x4($v0)
/* 1914 */ lh     $t5, 0x52($t3)
/* 1918 */ lui    $at, 0x4370
/* 191C */ mtc1   $at, $f8
/* 1920 */ mtc1   $t5, $f4
/* 1924 */ lui    $at, 0x4700
/* 1928 */ mtc1   $at, $f16
/* 192C */ cvt.s.w $f6, $f4
/* 1930 */ lui    $at, 0x4040
/* 1934 */ mul.s  $f10, $f6, $f8
/* 1938 */ div.s  $f18, $f10, $f16
/* 193C */ mtc1   $at, $f10
/* 1940 */ trunc.w.s $f4, $f18
/* 1944 */ mfc1   $v1, $f4
/* 1948 */ nop
/* 194C */ negu   $v1, $v1
/* 1950 */ mtc1   $v1, $f6
/* 1954 */ nop
/* 1958 */ cvt.s.w $f8, $f6
/* 195C */ mul.s  $f16, $f8, $f10
/* 1960 */ trunc.w.s $f18, $f16
/* 1964 */ mfc1   $v1, $f18
/* 1968 */ bgez   $t2, .L1978
/* 196C */ sra    $a3, $t2, 1
/* 1970 */ addiu  $at, $t2, 0x1
/* 1974 */ sra    $a3, $at, 1
.L1978:
/* 1978 */ addiu  $t1, $a3, -0x1
/* 197C */ slt    $at, $t1, $v1
/* 1980 */ beqz   $at, .L198C
/* 1984 */ negu   $v0, $a3
/* 1988 */ or     $v1, $t1, $zero
.L198C:
/* 198C */ slt    $at, $v1, $v0
/* 1990 */ beql   $at, $zero, .L19A0
/* 1994 */ addu   $t0, $a3, $v1
/* 1998 */ or     $v1, $v0, $zero
/* 199C */ addu   $t0, $a3, $v1
.L19A0:
/* 19A0 */ bgtz   $t0, .L19B0
/* 19A4 */ or     $a2, $t0, $zero
/* 19A8 */ b      .L19C0
/* 19AC */ addiu  $a2, $zero, 0x1
.L19B0:
/* 19B0 */ slt    $at, $t2, $t0
/* 19B4 */ beql   $at, $zero, .L19C4
/* 19B8 */ lh     $t7, 0x4($t3)
/* 19BC */ or     $a2, $t2, $zero
.L19C0:
/* 19C0 */ lh     $t7, 0x4($t3)
.L19C4:
/* 19C4 */ beql   $t7, $zero, .L1A54
/* 19C8 */ lw     $v1, 0x0($s0)
/* 19CC */ lw     $v0, 0x0($s0)
/* 19D0 */ lui    $at, 0xE400
/* 19D4 */ addiu  $t9, $v0, 0x8
/* 19D8 */ sw     $t9, 0x0($s0)
/* 19DC */ lw     $t8, 0x38($sp)
/* 19E0 */ sll    $t9, $t2, 2
/* 19E4 */ sw     $zero, 0x4($v0)
/* 19E8 */ sll    $t5, $t8, 2
/* 19EC */ andi   $t4, $t5, 0xFFF
/* 19F0 */ sll    $t6, $t4, 12
/* 19F4 */ or     $t7, $t6, $at
/* 19F8 */ andi   $t8, $t9, 0xFFF
/* 19FC */ or     $t5, $t7, $t8
/* 1A00 */ sw     $t5, 0x0($v0)
/* 1A04 */ lw     $v0, 0x0($s0)
/* 1A08 */ lui    $t6, 0xE100
/* 1A0C */ lui    $t7, 0xF100
/* 1A10 */ addiu  $t4, $v0, 0x8
/* 1A14 */ sw     $t4, 0x0($s0)
/* 1A18 */ sw     $zero, 0x4($v0)
/* 1A1C */ sw     $t6, 0x0($v0)
/* 1A20 */ lw     $v0, 0x0($s0)
/* 1A24 */ lui    $t8, 0x80
/* 1A28 */ ori    $t8, $t8, 0x80
/* 1A2C */ addiu  $t9, $v0, 0x8
/* 1A30 */ sw     $t9, 0x0($s0)
/* 1A34 */ sw     $t8, 0x4($v0)
/* 1A38 */ sw     $t7, 0x0($v0)
/* 1A3C */ lw     $t4, GOT_D_80092A90($gp)
/* 1A40 */ addiu  $t5, $zero, 0x1
/* 1A44 */ lw     $t4, 0x0($t4)
/* 1A48 */ b      .L1B54
/* 1A4C */ sb     $t5, 0x28($t4)
/* 1A50 */ lw     $v1, 0x0($s0)
.L1A54:
/* 1A54 */ lui    $at, 0xE400
/* 1A58 */ mtc1   $a2, $f6
/* 1A5C */ addiu  $t6, $v1, 0x8
/* 1A60 */ sw     $t6, 0x0($s0)
/* 1A64 */ lw     $t9, 0x38($sp)
/* 1A68 */ sll    $t6, $t0, 2
/* 1A6C */ sw     $zero, 0x4($v1)
/* 1A70 */ sll    $t7, $t9, 2
/* 1A74 */ andi   $t8, $t7, 0xFFF
/* 1A78 */ sll    $t5, $t8, 12
/* 1A7C */ or     $t4, $t5, $at
/* 1A80 */ andi   $t9, $t6, 0xFFF
/* 1A84 */ or     $t7, $t4, $t9
/* 1A88 */ sw     $t7, 0x0($v1)
/* 1A8C */ lw     $a0, 0x0($s0)
/* 1A90 */ lui    $t5, 0xE100
/* 1A94 */ lui    $at, 0x4280
/* 1A98 */ addiu  $t8, $a0, 0x8
/* 1A9C */ sw     $t8, 0x0($s0)
/* 1AA0 */ sw     $zero, 0x4($a0)
/* 1AA4 */ sw     $t5, 0x0($a0)
/* 1AA8 */ lw     $v0, 0x0($s0)
/* 1AAC */ cvt.s.w $f8, $f6
/* 1AB0 */ mtc1   $at, $f4
/* 1AB4 */ addiu  $t6, $v0, 0x8
/* 1AB8 */ sw     $t6, 0x0($s0)
/* 1ABC */ addiu  $t6, $zero, 0x40
/* 1AC0 */ div    $zero, $t6, $a2
/* 1AC4 */ div.s  $f0, $f4, $f8
/* 1AC8 */ lui    $at, 0x4480
/* 1ACC */ mtc1   $at, $f4
/* 1AD0 */ lui    $t4, 0xF100
/* 1AD4 */ sw     $t4, 0x0($v0)
/* 1AD8 */ mflo   $t4
/* 1ADC */ sll    $t9, $t4, 10
/* 1AE0 */ or     $a1, $v0, $zero
/* 1AE4 */ trunc.w.s $f10, $f0
/* 1AE8 */ mfc1   $t7, $f10
/* 1AEC */ nop
/* 1AF0 */ mtc1   $t7, $f16
/* 1AF4 */ nop
/* 1AF8 */ cvt.s.w $f18, $f16
/* 1AFC */ sub.s  $f6, $f0, $f18
/* 1B00 */ mul.s  $f8, $f6, $f4
/* 1B04 */ trunc.w.s $f10, $f8
/* 1B08 */ mfc1   $t5, $f10
/* 1B0C */ bnez   $a2, .L1B18
/* 1B10 */ nop
/* 1B14 */ break  7
.L1B18:
/* 1B18 */ addiu  $at, $zero, -0x1
/* 1B1C */ bne    $a2, $at, .L1B30
/* 1B20 */ lui    $at, 0x8000
/* 1B24 */ bne    $t6, $at, .L1B30
/* 1B28 */ nop
/* 1B2C */ break  6
.L1B30:
/* 1B30 */ addu   $t7, $t9, $t5
/* 1B34 */ andi   $t8, $t7, 0xFFFF
/* 1B38 */ lui    $at, 0x400
/* 1B3C */ or     $t6, $t8, $at
/* 1B40 */ sw     $t6, 0x4($a1)
/* 1B44 */ lw     $t9, GOT_D_80092A90($gp)
/* 1B48 */ addiu  $t4, $zero, 0x1
/* 1B4C */ lw     $t9, 0x0($t9)
/* 1B50 */ sb     $t4, 0x28($t9)
.L1B54:
/* 1B54 */ lw     $t9, GOT_func_8003DB5C($gp)
/* 1B58 */ jalr   $t9
/* 1B5C */ nop
/* 1B60 */ lw     $gp, 0x28($sp)
/* 1B64 */ or     $a0, $s0, $zero
/* 1B68 */ lw     $t5, GOT_gDLL_newfog($gp)
/* 1B6C */ lw     $t5, 0x0($t5)
/* 1B70 */ lw     $t7, 0x0($t5)
/* 1B74 */ lw     $t9, 0x10($t7)  # gDLL_newfog[3]
/* 1B78 */ jalr   $t9
/* 1B7C */ nop
/* 1B80 */ lw     $gp, 0x28($sp)
.L1B84:
/* 1B84 */ lw     $ra, 0x2C($sp)
.L1B88:
/* 1B88 */ lw     $s0, 0x24($sp)
/* 1B8C */ addiu  $sp, $sp, 0x60
/* 1B90 */ jr     $ra
/* 1B94 */ nop

# Allocates a cloud and fills in its record.
glabel newcloudsCreate
/* 1B98 */ lui    $gp, 0x0
/* 1B9C */ ori    $gp, $gp, 0x0
/* 1BA0 */ nop
/* 1BA4 */ addiu  $sp, $sp, -0x48
/* 1BA8 */ sdc1   $f20, 0x10($sp)
/* 1BAC */ sw     $s4, 0x2C($sp)
/* 1BB0 */ mtc1   $a2, $f20
/* 1BB4 */ or     $s4, $a1, $zero
/* 1BB8 */ sw     $ra, 0x44($sp)
/* 1BBC */ sw     $fp, 0x40($sp)
/* 1BC0 */ sw     $gp, 0x3C($sp)
/* 1BC4 */ sw     $s7, 0x38($sp)
/* 1BC8 */ sw     $s6, 0x34($sp)
/* 1BCC */ sw     $s5, 0x30($sp)
/* 1BD0 */ sw     $s3, 0x28($sp)
/* 1BD4 */ sw     $s2, 0x24($sp)
/* 1BD8 */ sw     $s1, 0x20($sp)
/* 1BDC */ sw     $s0, 0x1C($sp)
/* 1BE0 */ sw     $a0, 0x48($sp)
/* 1BE4 */ sw     $a3, 0x54($sp)
/* 1BE8 */ lw     $t6, 0x48($sp)
/* 1BEC */ lw     $t8, GOT_bss($gp)
/* 1BF0 */ addiu  $s2, $zero, 0x5
/* 1BF4 */ lhu    $s0, 0x26($t6)
/* 1BF8 */ addiu  $t8, $t8, %lo(bss_A8)
/* 1BFC */ addiu  $s3, $zero, 0x1
/* 1C00 */ sll    $t7, $s0, 2
/* 1C04 */ addu   $s1, $t7, $t8
/* 1C08 */ lw     $t9, 0x0($s1)
/* 1C0C */ beql   $t9, $zero, .L1C30
/* 1C10 */ sw     $zero, 0x0($s1)
/* 1C14 */ lw     $t9, GOT_text($gp)
/* 1C18 */ or     $a0, $s0, $zero
/* 1C1C */ addiu  $t9, $t9, %lo(newcloudsFree)
/* 1C20 */ jalr   $t9
/* 1C24 */ nop
/* 1C28 */ lw     $gp, 0x3C($sp)
/* 1C2C */ sw     $zero, 0x0($s1)
.L1C30:
/* 1C30 */ lw     $t9, GOT_mmAlloc($gp)
/* 1C34 */ addiu  $a0, $zero, 0x7104
/* 1C38 */ addiu  $a1, $zero, 0x17
/* 1C3C */ jalr   $t9
/* 1C40 */ or     $a2, $zero, $zero
/* 1C44 */ lw     $gp, 0x3C($sp)
/* 1C48 */ beqz   $v0, .L2B10
/* 1C4C */ sw     $v0, 0x0($s1)
/* 1C50 */ lw     $t1, 0x48($sp)
/* 1C54 */ sw     $s0, 0x7090($v0)
/* 1C58 */ lw     $t8, 0x0($s1)
/* 1C5C */ lbu    $t7, 0x5C($t1)
/* 1C60 */ sw     $t7, 0x7094($t8)
/* 1C64 */ lw     $t9, 0x0($s1)
/* 1C68 */ sw     $s4, 0x28($t9)
/* 1C6C */ lw     $t7, 0x0($s1)
/* 1C70 */ lbu    $t6, 0x58($t1)
/* 1C74 */ sb     $t6, 0x70F6($t7)
/* 1C78 */ lw     $t9, 0x0($s1)
/* 1C7C */ lbu    $t8, 0x59($t1)
/* 1C80 */ sb     $t8, 0x70F7($t9)
/* 1C84 */ lw     $t6, 0x0($s1)
/* 1C88 */ swc1   $f20, 0x70B8($t6)
/* 1C8C */ lw     $t7, 0x0($s1)
/* 1C90 */ lwc1   $f4, 0x54($sp)
/* 1C94 */ mtc1   $zero, $f20
/* 1C98 */ swc1   $f4, 0x70BC($t7)
/* 1C9C */ lw     $t8, 0x0($s1)
/* 1CA0 */ lwc1   $f6, 0x58($sp)
/* 1CA4 */ swc1   $f6, 0x70C0($t8)
/* 1CA8 */ lw     $t9, 0x0($s1)
/* 1CAC */ sb     $zero, 0x70F8($t9)
/* 1CB0 */ lw     $t6, 0x0($s1)
/* 1CB4 */ sb     $zero, 0x70FB($t6)
/* 1CB8 */ lbu    $t7, 0x58($t1)
/* 1CBC */ andi   $t8, $t7, 0x1
/* 1CC0 */ beql   $t8, $zero, .L1CDC
/* 1CC4 */ lw     $t6, 0x0($s1)
/* 1CC8 */ lw     $t9, 0x0($s1)
/* 1CCC */ addiu  $s4, $zero, 0x1
/* 1CD0 */ b      .L1CE4
/* 1CD4 */ sb     $s4, 0x70FD($t9)
/* 1CD8 */ lw     $t6, 0x0($s1)
.L1CDC:
/* 1CDC */ addiu  $s4, $zero, 0x1
/* 1CE0 */ sb     $zero, 0x70FD($t6)
.L1CE4:
/* 1CE4 */ lbu    $t7, 0x58($t1)
/* 1CE8 */ andi   $t8, $t7, 0x10
/* 1CEC */ beql   $t8, $zero, .L1D04
/* 1CF0 */ lw     $t6, 0x0($s1)
/* 1CF4 */ lw     $t9, 0x0($s1)
/* 1CF8 */ b      .L1D08
/* 1CFC */ sb     $s4, 0x70FA($t9)
/* 1D00 */ lw     $t6, 0x0($s1)
.L1D04:
/* 1D04 */ sb     $zero, 0x70FA($t6)
.L1D08:
/* 1D08 */ lw     $t7, 0x0($s1)
/* 1D0C */ addiu  $s5, $zero, 0x1
/* 1D10 */ sb     $zero, 0x70FE($t7)
/* 1D14 */ lbu    $t8, 0x5B($t1)
/* 1D18 */ bnel   $s5, $t8, .L1D44
/* 1D1C */ lbu    $t9, 0x5D($t1)
/* 1D20 */ lw     $t0, 0x0($s1)
/* 1D24 */ addiu  $fp, $zero, 0x4
/* 1D28 */ lw     $v1, 0x7094($t0)
/* 1D2C */ beql   $fp, $v1, .L1D40
/* 1D30 */ sb     $s4, 0x70FE($t0)
/* 1D34 */ bnel   $v1, $zero, .L1D44
/* 1D38 */ lbu    $t9, 0x5D($t1)
/* 1D3C */ sb     $s4, 0x70FE($t0)
.L1D40:
/* 1D40 */ lbu    $t9, 0x5D($t1)
.L1D44:
/* 1D44 */ lw     $t6, 0x0($s1)
/* 1D48 */ lui    $at, 0x4100
/* 1D4C */ mtc1   $at, $f10
/* 1D50 */ sb     $t9, 0x70F9($t6)
/* 1D54 */ lwc1   $f8, 0x0($t1)
/* 1D58 */ lw     $t7, 0x0($s1)
/* 1D5C */ addiu  $fp, $zero, 0x4
/* 1D60 */ mul.s  $f16, $f8, $f10
/* 1D64 */ swc1   $f16, 0x70C8($t7)
/* 1D68 */ lw     $t9, 0x0($s1)
/* 1D6C */ lhu    $t8, 0x28($t1)
/* 1D70 */ sw     $t8, 0x709C($t9)
/* 1D74 */ lhu    $v0, 0x2A($t1)
/* 1D78 */ beql   $v0, $zero, .L1DBC
/* 1D7C */ lw     $t0, 0x0($s1)
/* 1D80 */ lw     $t0, 0x0($s1)
/* 1D84 */ mtc1   $v0, $f6
/* 1D88 */ lui    $at, 0x4F80
/* 1D8C */ lw     $t6, 0x709C($t0)
/* 1D90 */ cvt.s.w $f8, $f6
/* 1D94 */ mtc1   $t6, $f18
/* 1D98 */ bgez   $v0, .L1DAC
/* 1D9C */ cvt.s.w $f4, $f18
/* 1DA0 */ mtc1   $at, $f10
/* 1DA4 */ nop
/* 1DA8 */ add.s  $f8, $f8, $f10
.L1DAC:
/* 1DAC */ div.s  $f16, $f4, $f8
/* 1DB0 */ b      .L1DD0
/* 1DB4 */ swc1   $f16, 0x70D8($t0)
/* 1DB8 */ lw     $t0, 0x0($s1)
.L1DBC:
/* 1DBC */ lw     $t7, 0x709C($t0)
/* 1DC0 */ mtc1   $t7, $f18
/* 1DC4 */ nop
/* 1DC8 */ cvt.s.w $f6, $f18
/* 1DCC */ swc1   $f6, 0x70D8($t0)
.L1DD0:
/* 1DD0 */ lhu    $v0, 0x2C($t1)
/* 1DD4 */ beql   $v0, $zero, .L1E18
/* 1DD8 */ lw     $t0, 0x0($s1)
/* 1DDC */ lw     $t0, 0x0($s1)
/* 1DE0 */ mtc1   $v0, $f8
/* 1DE4 */ lui    $at, 0x4F80
/* 1DE8 */ lw     $t8, 0x709C($t0)
/* 1DEC */ cvt.s.w $f16, $f8
/* 1DF0 */ mtc1   $t8, $f10
/* 1DF4 */ bgez   $v0, .L1E08
/* 1DF8 */ cvt.s.w $f4, $f10
/* 1DFC */ mtc1   $at, $f18
/* 1E00 */ nop
/* 1E04 */ add.s  $f16, $f16, $f18
.L1E08:
/* 1E08 */ div.s  $f6, $f4, $f16
/* 1E0C */ b      .L1E2C
/* 1E10 */ swc1   $f6, 0x70DC($t0)
/* 1E14 */ lw     $t0, 0x0($s1)
.L1E18:
/* 1E18 */ lw     $t9, 0x709C($t0)
/* 1E1C */ mtc1   $t9, $f10
/* 1E20 */ nop
/* 1E24 */ cvt.s.w $f8, $f10
/* 1E28 */ swc1   $f8, 0x70DC($t0)
.L1E2C:
/* 1E2C */ lw     $t6, 0x0($s1)
/* 1E30 */ lui    $at, 0x3F80
/* 1E34 */ mtc1   $at, $f16
/* 1E38 */ swc1   $f20, 0x70E0($t6)
/* 1E3C */ lw     $t7, 0x0($s1)
/* 1E40 */ sw     $zero, 0x7098($t7)
/* 1E44 */ lwc1   $f18, 0x8($t1)
/* 1E48 */ lw     $t8, 0x0($s1)
/* 1E4C */ swc1   $f18, 0x70E4($t8)
/* 1E50 */ lw     $t9, 0x0($s1)
/* 1E54 */ lwc1   $f4, 0x4($t1)
/* 1E58 */ swc1   $f4, 0x70C4($t9)
/* 1E5C */ lw     $t6, 0x0($s1)
/* 1E60 */ swc1   $f20, 0x70EC($t6)
/* 1E64 */ lwc1   $f0, 0x8($t1)
/* 1E68 */ c.lt.s $f0, $f16
/* 1E6C */ nop
/* 1E70 */ bc1fl  .L1E84
/* 1E74 */ c.eq.s $f20, $f0
/* 1E78 */ swc1   $f20, 0x8($t1)
/* 1E7C */ lwc1   $f0, 0x8($t1)
/* 1E80 */ c.eq.s $f20, $f0
.L1E84:
/* 1E84 */ nop
/* 1E88 */ bc1tl  .L1EE4
/* 1E8C */ lw     $t6, 0x0($s1)
/* 1E90 */ lw     $at, GOT_ro($gp)
/* 1E94 */ lw     $t7, 0x0($s1)
/* 1E98 */ or     $a0, $s5, $zero
/* 1E9C */ lwc1   $f6, %lo(ro_200)($at)
/* 1EA0 */ swc1   $f6, 0x70F0($t7)
/* 1EA4 */ lwc1   $f10, 0x8($t1)
/* 1EA8 */ lw     $t9, GOT_mathRnd($gp)
/* 1EAC */ trunc.w.s $f8, $f10
/* 1EB0 */ mfc1   $a1, $f8
/* 1EB4 */ jalr   $t9
/* 1EB8 */ nop
/* 1EBC */ mtc1   $v0, $f18
/* 1EC0 */ lui    $at, 0x4000
/* 1EC4 */ mtc1   $at, $f16
/* 1EC8 */ cvt.s.w $f4, $f18
/* 1ECC */ lw     $t9, 0x0($s1)
/* 1ED0 */ lw     $gp, 0x3C($sp)
/* 1ED4 */ div.s  $f6, $f4, $f16
/* 1ED8 */ b      .L1EF0
/* 1EDC */ swc1   $f6, 0x70E8($t9)
/* 1EE0 */ lw     $t6, 0x0($s1)
.L1EE4:
/* 1EE4 */ swc1   $f20, 0x70F0($t6)
/* 1EE8 */ lw     $t7, 0x0($s1)
/* 1EEC */ swc1   $f20, 0x70E8($t7)
.L1EF0:
/* 1EF0 */ lw     $t8, 0x0($s1)
/* 1EF4 */ addiu  $t7, $zero, 0x320
/* 1EF8 */ or     $a3, $s0, $zero
/* 1EFC */ sw     $s5, 0x70AC($t8)
/* 1F00 */ lw     $t9, 0x0($s1)
/* 1F04 */ sw     $zero, 0x70B4($t9)
/* 1F08 */ lw     $t0, 0x0($s1)
/* 1F0C */ lbu    $v0, 0x70F7($t0)
/* 1F10 */ andi   $t6, $v0, 0x8
/* 1F14 */ beqz   $t6, .L1F28
/* 1F18 */ andi   $t8, $v0, 0x10
/* 1F1C */ sh     $t7, 0x70F4($t0)
/* 1F20 */ b      .L1F50
/* 1F24 */ lw     $t0, 0x0($s1)
.L1F28:
/* 1F28 */ beqz   $t8, .L1F40
/* 1F2C */ andi   $t6, $v0, 0x20
/* 1F30 */ addiu  $t9, $zero, 0xC8
/* 1F34 */ sh     $t9, 0x70F4($t0)
/* 1F38 */ b      .L1F50
/* 1F3C */ lw     $t0, 0x0($s1)
.L1F40:
/* 1F40 */ beqz   $t6, .L1F50
/* 1F44 */ addiu  $t7, $zero, 0x64
/* 1F48 */ sh     $t7, 0x70F4($t0)
/* 1F4C */ lw     $t0, 0x0($s1)
.L1F50:
/* 1F50 */ lw     $t9, GOT_text($gp)
/* 1F54 */ addiu  $a0, $t0, 0x30
/* 1F58 */ lw     $a1, 0x70C4($t0)
/* 1F5C */ addiu  $t9, $t9, %lo(newcloudsMakePlaces)
/* 1F60 */ jalr   $t9
/* 1F64 */ lw     $a2, 0x70C8($t0)
/* 1F68 */ lw     $gp, 0x3C($sp)
/* 1F6C */ lw     $t0, 0x0($s1)
/* 1F70 */ lw     $t9, GOT_text($gp)
/* 1F74 */ addiu  $a0, $t0, 0x7030
/* 1F78 */ lw     $a1, 0x70C4($t0)
/* 1F7C */ addiu  $t9, $t9, %lo(newcloudsMakeBox)
/* 1F80 */ jalr   $t9
/* 1F84 */ lw     $a2, 0x70C8($t0)
/* 1F88 */ lw     $t8, 0x0($s1)
/* 1F8C */ lw     $gp, 0x3C($sp)
/* 1F90 */ addiu  $s7, $zero, 0x3
/* 1F94 */ sw     $zero, 0x70A0($t8)
/* 1F98 */ lw     $t9, 0x0($s1)
/* 1F9C */ addiu  $a3, $zero, 0x280
/* 1FA0 */ addiu  $a1, $zero, 0x17
/* 1FA4 */ sw     $zero, 0x70A4($t9)
/* 1FA8 */ lw     $t6, 0x0($s1)
/* 1FAC */ or     $a2, $zero, $zero
/* 1FB0 */ sw     $zero, 0x70A8($t6)
/* 1FB4 */ lw     $t7, 0x0($s1)
/* 1FB8 */ sw     $zero, 0x2C($t7)
/* 1FBC */ lw     $t8, 0x0($s1)
/* 1FC0 */ sw     $zero, 0x10($t8)
/* 1FC4 */ lw     $t9, 0x0($s1)
/* 1FC8 */ sw     $zero, 0x14($t9)
/* 1FCC */ lw     $t6, 0x0($s1)
/* 1FD0 */ sw     $zero, 0x0($t6)
/* 1FD4 */ lw     $t7, 0x0($s1)
/* 1FD8 */ sw     $zero, 0x4($t7)
/* 1FDC */ lw     $t8, 0x0($s1)
/* 1FE0 */ sw     $zero, 0x18($t8)
/* 1FE4 */ lw     $t9, 0x0($s1)
/* 1FE8 */ sw     $zero, 0x1C($t9)
/* 1FEC */ lw     $t6, 0x0($s1)
/* 1FF0 */ sw     $zero, 0x8($t6)
/* 1FF4 */ lw     $t7, 0x0($s1)
/* 1FF8 */ sw     $zero, 0xC($t7)
/* 1FFC */ lw     $t8, 0x0($s1)
/* 2000 */ sw     $zero, 0x20($t8)
/* 2004 */ lw     $t9, 0x0($s1)
/* 2008 */ sw     $zero, 0x24($t9)
/* 200C */ lw     $t6, 0x0($s1)
/* 2010 */ lw     $t9, GOT_mmAlloc($gp)
/* 2014 */ lw     $t7, 0x709C($t6)
/* 2018 */ multu  $t7, $s7
/* 201C */ mflo   $v0
/* 2020 */ sll    $t8, $v0, 4
/* 2024 */ addu   $a3, $a3, $t8
/* 2028 */ addu   $a3, $a3, $t8
/* 202C */ jalr   $t9
/* 2030 */ addiu  $a0, $a3, 0x60
/* 2034 */ lw     $t9, 0x0($s1)
/* 2038 */ lw     $gp, 0x3C($sp)
/* 203C */ sw     $v0, 0x7100($t9)
/* 2040 */ lw     $t0, 0x0($s1)
/* 2044 */ lw     $t6, 0x7100($t0)
/* 2048 */ bnez   $t6, .L2054
/* 204C */ nop
/* 2050 */ or     $s3, $zero, $zero
.L2054:
/* 2054 */ beql   $s3, $zero, .L2B14
/* 2058 */ lw     $ra, 0x44($sp)
/* 205C */ sw     $v0, 0x0($t0)
/* 2060 */ lw     $t7, 0x0($s1)
/* 2064 */ addiu  $v1, $v0, 0xA0
/* 2068 */ addiu  $a1, $zero, 0x17
/* 206C */ sw     $v1, 0x4($t7)
/* 2070 */ lw     $t8, 0x0($s1)
/* 2074 */ addiu  $v1, $v1, 0xA0
/* 2078 */ or     $a2, $zero, $zero
/* 207C */ sw     $v1, 0x8($t8)
/* 2080 */ lw     $t9, 0x0($s1)
/* 2084 */ addiu  $v1, $v1, 0x20
/* 2088 */ sw     $v1, 0xC($t9)
/* 208C */ lw     $t6, 0x0($s1)
/* 2090 */ addiu  $v1, $v1, 0x20
/* 2094 */ sw     $v1, 0x20($t6)
/* 2098 */ lw     $t7, 0x0($s1)
/* 209C */ addiu  $v1, $v1, 0x80
/* 20A0 */ sw     $v1, 0x24($t7)
/* 20A4 */ lw     $t8, 0x0($s1)
/* 20A8 */ addiu  $v1, $v1, 0x80
/* 20AC */ sw     $v1, 0x10($t8)
/* 20B0 */ lw     $t0, 0x0($s1)
/* 20B4 */ lw     $t9, 0x709C($t0)
/* 20B8 */ multu  $t9, $s7
/* 20BC */ mflo   $t6
/* 20C0 */ sll    $t7, $t6, 4
/* 20C4 */ addu   $v1, $v1, $t7
/* 20C8 */ sw     $v1, 0x14($t0)
/* 20CC */ lw     $t0, 0x0($s1)
/* 20D0 */ lw     $t8, 0x709C($t0)
/* 20D4 */ multu  $t8, $s7
/* 20D8 */ mflo   $t9
/* 20DC */ sll    $t6, $t9, 4
/* 20E0 */ addu   $v1, $v1, $t6
/* 20E4 */ sw     $v1, 0x18($t0)
/* 20E8 */ lw     $t7, 0x0($s1)
/* 20EC */ addiu  $v1, $v1, 0x30
/* 20F0 */ sw     $v1, 0x1C($t7)
/* 20F4 */ lw     $t8, 0x0($s1)
/* 20F8 */ lw     $a0, 0x709C($t8)
/* 20FC */ sll    $t9, $a0, 5
/* 2100 */ or     $a0, $t9, $zero
/* 2104 */ lw     $t9, GOT_mmAlloc($gp)
/* 2108 */ jalr   $t9
/* 210C */ nop
/* 2110 */ lw     $t6, 0x0($s1)
/* 2114 */ lw     $gp, 0x3C($sp)
/* 2118 */ sw     $v0, 0x2C($t6)
/* 211C */ lw     $t0, 0x0($s1)
/* 2120 */ lw     $t7, 0x2C($t0)
/* 2124 */ bnez   $t7, .L2130
/* 2128 */ nop
/* 212C */ or     $s3, $zero, $zero
.L2130:
/* 2130 */ beql   $s3, $zero, .L2B14
/* 2134 */ lw     $ra, 0x44($sp)
/* 2138 */ lw     $t8, 0x709C($t0)
/* 213C */ or     $s0, $zero, $zero
/* 2140 */ blezl  $t8, .L2418
/* 2144 */ addiu  $s4, $zero, 0x2
/* 2148 */ lw     $s6, GOT_data($gp)
/* 214C */ or     $s3, $zero, $zero
/* 2150 */ addiu  $s4, $zero, 0x2
/* 2154 */ addiu  $s6, $s6, %lo(data_5C)
/* 2158 */ lwc1   $f10, 0x7030($t0)
.L215C:
/* 215C */ lwc1   $f18, 0x7054($t0)
/* 2160 */ lw     $t9, GOT_mathRnd($gp)
/* 2164 */ trunc.w.s $f8, $f10
/* 2168 */ trunc.w.s $f4, $f18
/* 216C */ mfc1   $a0, $f8
/* 2170 */ mfc1   $a1, $f4
/* 2174 */ jalr   $t9
/* 2178 */ nop
/* 217C */ mtc1   $v0, $f16
/* 2180 */ lw     $t7, 0x0($s1)
/* 2184 */ lw     $gp, 0x3C($sp)
/* 2188 */ cvt.s.w $f6, $f16
/* 218C */ lw     $t8, 0x2C($t7)
/* 2190 */ addu   $t9, $t8, $s3
/* 2194 */ swc1   $f6, 0x0($t9)
/* 2198 */ lw     $t0, 0x0($s1)
/* 219C */ lw     $t6, 0x2C($t0)
/* 21A0 */ lwc1   $f10, 0x7040($t0)
/* 21A4 */ addu   $t7, $t6, $s3
/* 21A8 */ swc1   $f10, 0x4($t7)
/* 21AC */ lw     $t0, 0x0($s1)
/* 21B0 */ lw     $t9, GOT_mathRnd($gp)
/* 21B4 */ lwc1   $f8, 0x7038($t0)
/* 21B8 */ lwc1   $f4, 0x7068($t0)
/* 21BC */ trunc.w.s $f18, $f8
/* 21C0 */ trunc.w.s $f16, $f4
/* 21C4 */ mfc1   $a0, $f18
/* 21C8 */ mfc1   $a1, $f16
/* 21CC */ jalr   $t9
/* 21D0 */ nop
/* 21D4 */ mtc1   $v0, $f6
/* 21D8 */ lw     $t6, 0x0($s1)
/* 21DC */ lw     $gp, 0x3C($sp)
/* 21E0 */ cvt.s.w $f10, $f6
/* 21E4 */ lw     $t7, 0x2C($t6)
/* 21E8 */ or     $a0, $zero, $zero
/* 21EC */ addiu  $a1, $zero, 0x3D0
/* 21F0 */ addu   $t8, $t7, $s3
/* 21F4 */ swc1   $f10, 0x8($t8)
/* 21F8 */ lw     $t9, GOT_mathRnd($gp)
/* 21FC */ jalr   $t9
/* 2200 */ nop
/* 2204 */ lw     $t9, 0x0($s1)
/* 2208 */ lw     $gp, 0x3C($sp)
/* 220C */ or     $a0, $zero, $zero
/* 2210 */ lw     $t6, 0x2C($t9)
/* 2214 */ addiu  $a1, $zero, 0x3E8
/* 2218 */ addu   $t7, $t6, $s3
/* 221C */ sw     $v0, 0x14($t7)
/* 2220 */ lw     $t9, GOT_mathRnd($gp)
/* 2224 */ jalr   $t9
/* 2228 */ nop
/* 222C */ lw     $t8, 0x0($s1)
/* 2230 */ lw     $gp, 0x3C($sp)
/* 2234 */ lw     $t9, 0x2C($t8)
/* 2238 */ addu   $t6, $t9, $s3
/* 223C */ sw     $v0, 0x18($t6)
/* 2240 */ lw     $t7, 0x0($s1)
/* 2244 */ lw     $t8, 0x48($sp)
/* 2248 */ lw     $v1, 0x7094($t7)
/* 224C */ bne    $s5, $v1, .L22B0
/* 2250 */ nop
/* 2254 */ lbu    $t9, 0x5A($t8)
/* 2258 */ sll    $t6, $t9, 3
/* 225C */ lw     $t9, GOT_mathRnd($gp)
/* 2260 */ addu   $v0, $s6, $t6
/* 2264 */ lw     $a0, 0x0($v0)
/* 2268 */ jalr   $t9
/* 226C */ lw     $a1, 0x4($v0)
/* 2270 */ lw     $t7, 0x48($sp)
/* 2274 */ lw     $gp, 0x3C($sp)
/* 2278 */ lbu    $t8, 0x5A($t7)
/* 227C */ sll    $t9, $t8, 3
/* 2280 */ addu   $t6, $s6, $t9
/* 2284 */ lw     $t7, 0x4($t6)
/* 2288 */ lw     $t6, 0x0($s1)
/* 228C */ bgez   $t7, .L229C
/* 2290 */ sra    $t8, $t7, 1
/* 2294 */ addiu  $at, $t7, 0x1
/* 2298 */ sra    $t8, $at, 1
.L229C:
/* 229C */ lw     $t7, 0x2C($t6)
/* 22A0 */ subu   $t9, $t8, $v0
/* 22A4 */ addu   $t8, $t7, $s3
/* 22A8 */ b      .L236C
/* 22AC */ sb     $t9, 0x1C($t8)
.L22B0:
/* 22B0 */ bne    $s4, $v1, .L22F4
/* 22B4 */ lw     $t6, 0x48($sp)
/* 22B8 */ lbu    $t7, 0x5A($t6)
/* 22BC */ sll    $t9, $t7, 3
/* 22C0 */ addu   $v0, $s6, $t9
/* 22C4 */ lw     $t9, GOT_mathRnd($gp)
/* 22C8 */ lw     $a0, 0x0($v0)
/* 22CC */ lw     $a1, 0x4($v0)
/* 22D0 */ jalr   $t9
/* 22D4 */ nop
/* 22D8 */ lw     $t6, 0x0($s1)
/* 22DC */ lw     $gp, 0x3C($sp)
/* 22E0 */ negu   $t8, $v0
/* 22E4 */ lw     $t7, 0x2C($t6)
/* 22E8 */ addu   $t9, $t7, $s3
/* 22EC */ b      .L236C
/* 22F0 */ sb     $t8, 0x1C($t9)
.L22F4:
/* 22F4 */ bnez   $v1, .L2330
/* 22F8 */ lw     $t6, 0x48($sp)
/* 22FC */ lbu    $t7, 0x5A($t6)
/* 2300 */ lw     $t9, GOT_mathRnd($gp)
/* 2304 */ sll    $t8, $t7, 3
/* 2308 */ addu   $v0, $s6, $t8
/* 230C */ lw     $a0, 0x0($v0)
/* 2310 */ jalr   $t9
/* 2314 */ lw     $a1, 0x4($v0)
/* 2318 */ lw     $t9, 0x0($s1)
/* 231C */ lw     $gp, 0x3C($sp)
/* 2320 */ lw     $t6, 0x2C($t9)
/* 2324 */ addu   $t7, $t6, $s3
/* 2328 */ b      .L236C
/* 232C */ sb     $v0, 0x1C($t7)
.L2330:
/* 2330 */ bne    $fp, $v1, .L236C
/* 2334 */ lw     $t8, 0x48($sp)
/* 2338 */ lbu    $t9, 0x5A($t8)
/* 233C */ sll    $t6, $t9, 3
/* 2340 */ lw     $t9, GOT_mathRnd($gp)
/* 2344 */ addu   $v0, $s6, $t6
/* 2348 */ lw     $a0, 0x0($v0)
/* 234C */ jalr   $t9
/* 2350 */ lw     $a1, 0x4($v0)
/* 2354 */ lw     $t8, 0x0($s1)
/* 2358 */ lw     $gp, 0x3C($sp)
/* 235C */ sll    $t7, $v0, 1
/* 2360 */ lw     $t9, 0x2C($t8)
/* 2364 */ addu   $t6, $t9, $s3
/* 2368 */ sb     $t7, 0x1C($t6)
.L236C:
/* 236C */ lw     $t8, 0x48($sp)
/* 2370 */ lw     $t6, GOT_data($gp)
/* 2374 */ lbu    $t9, 0x5B($t8)
/* 2378 */ addiu  $t6, $t6, %lo(data_34)
/* 237C */ sll    $t7, $t9, 3
/* 2380 */ lw     $t9, GOT_mathRnd($gp)
/* 2384 */ addu   $v0, $t7, $t6
/* 2388 */ lw     $a0, 0x0($v0)
/* 238C */ jalr   $t9
/* 2390 */ lw     $a1, 0x4($v0)
/* 2394 */ lw     $gp, 0x3C($sp)
/* 2398 */ lw     $t8, 0x48($sp)
/* 239C */ addiu  $s0, $s0, 0x1
/* 23A0 */ lw     $t6, GOT_data($gp)
/* 23A4 */ lbu    $t9, 0x5B($t8)
/* 23A8 */ addiu  $t6, $t6, %lo(data_34)
/* 23AC */ sll    $t7, $t9, 3
/* 23B0 */ addu   $t8, $t7, $t6
/* 23B4 */ lw     $t9, 0x4($t8)
/* 23B8 */ lw     $t8, 0x0($s1)
/* 23BC */ bgez   $t9, .L23CC
/* 23C0 */ sra    $t7, $t9, 1
/* 23C4 */ addiu  $at, $t9, 0x1
/* 23C8 */ sra    $t7, $at, 1
.L23CC:
/* 23CC */ lw     $t9, 0x2C($t8)
/* 23D0 */ subu   $t6, $t7, $v0
/* 23D4 */ addu   $t7, $t9, $s3
/* 23D8 */ sb     $t6, 0x1D($t7)
/* 23DC */ lw     $t8, 0x0($s1)
/* 23E0 */ lw     $t9, 0x2C($t8)
/* 23E4 */ addu   $t6, $t9, $s3
/* 23E8 */ swc1   $f20, 0xC($t6)
/* 23EC */ lw     $t7, 0x0($s1)
/* 23F0 */ lw     $t8, 0x2C($t7)
/* 23F4 */ addu   $t9, $t8, $s3
/* 23F8 */ swc1   $f20, 0x10($t9)
/* 23FC */ lw     $t0, 0x0($s1)
/* 2400 */ addiu  $s3, $s3, 0x20
/* 2404 */ lw     $t6, 0x709C($t0)
/* 2408 */ slt    $at, $s0, $t6
/* 240C */ bnel   $at, $zero, .L215C
/* 2410 */ lwc1   $f10, 0x7030($t0)
/* 2414 */ addiu  $s4, $zero, 0x2
.L2418:
/* 2418 */ or     $s6, $zero, $zero
/* 241C */ addiu  $ra, $zero, 0xF
/* 2420 */ addiu  $t5, $zero, 0xD7
/* 2424 */ addiu  $t4, $zero, 0x96
/* 2428 */ addiu  $t3, $zero, 0x55
/* 242C */ addiu  $t2, $zero, 0xA
/* 2430 */ addiu  $t1, $zero, 0xAA
/* 2434 */ addiu  $a1, $zero, 0xFF
.L2438:
/* 2438 */ lw     $t0, 0x0($s1)
/* 243C */ or     $a3, $zero, $zero
/* 2440 */ or     $v0, $zero, $zero
/* 2444 */ lw     $t7, 0x70A0($t0)
/* 2448 */ lw     $t6, 0x70A4($t0)
/* 244C */ or     $s0, $zero, $zero
/* 2450 */ sll    $t8, $t7, 2
/* 2454 */ addu   $t9, $t0, $t8
/* 2458 */ lw     $a0, 0x10($t9)
/* 245C */ lw     $t9, 0x709C($t0)
/* 2460 */ sll    $t7, $t6, 2
/* 2464 */ addu   $t8, $t0, $t7
/* 2468 */ multu  $t9, $s7
/* 246C */ lw     $s3, 0x0($t8)
/* 2470 */ addiu  $a3, $s5, 0x1
/* 2474 */ or     $a2, $s3, $zero
/* 2478 */ mflo   $t6
/* 247C */ blezl  $t6, .L25F8
/* 2480 */ addiu  $v0, $s5, 0x1
/* 2484 */ lw     $v1, 0x7094($t0)
.L2488:
/* 2488 */ beql   $v1, $zero, .L249C
/* 248C */ sll    $t7, $s0, 4
/* 2490 */ bne    $fp, $v1, .L24B8
/* 2494 */ nop
/* 2498 */ sll    $t7, $s0, 4
.L249C:
/* 249C */ addu   $v0, $a0, $t7
/* 24A0 */ sb     $a1, 0xC($v0)
/* 24A4 */ sb     $a1, 0xD($v0)
/* 24A8 */ sb     $a1, 0xE($v0)
/* 24AC */ sb     $a1, 0xF($v0)
/* 24B0 */ b      .L2504
/* 24B4 */ addiu  $s2, $zero, 0x5
.L24B8:
/* 24B8 */ bne    $s4, $v1, .L24E0
/* 24BC */ nop
/* 24C0 */ sll    $t8, $s0, 4
/* 24C4 */ addu   $v0, $a0, $t8
/* 24C8 */ sb     $a1, 0xC($v0)
/* 24CC */ sb     $t1, 0xD($v0)
/* 24D0 */ sb     $zero, 0xE($v0)
/* 24D4 */ sb     $t3, 0xF($v0)
/* 24D8 */ b      .L2504
/* 24DC */ addiu  $s2, $zero, 0x5
.L24E0:
/* 24E0 */ bne    $s5, $v1, .L2504
/* 24E4 */ nop
/* 24E8 */ sll    $t9, $s0, 4
/* 24EC */ addu   $v0, $a0, $t9
/* 24F0 */ sb     $t4, 0xC($v0)
/* 24F4 */ sb     $t1, 0xD($v0)
/* 24F8 */ sb     $t5, 0xE($v0)
/* 24FC */ sb     $ra, 0xF($v0)
/* 2500 */ addiu  $s2, $zero, 0x6
.L2504:
/* 2504 */ div    $zero, $s0, $s7
/* 2508 */ mfhi   $v0
/* 250C */ bnez   $s7, .L2518
/* 2510 */ nop
/* 2514 */ break  7
.L2518:
/* 2518 */ addiu  $at, $zero, -0x1
/* 251C */ bne    $s7, $at, .L2530
/* 2520 */ lui    $at, 0x8000
/* 2524 */ bne    $s0, $at, .L2530
/* 2528 */ nop
/* 252C */ break  6
.L2530:
/* 2530 */ beql   $v0, $zero, .L2564
/* 2534 */ sll    $t7, $s0, 4
/* 2538 */ beq    $v0, $s5, .L2588
/* 253C */ addiu  $t6, $zero, 0x20
/* 2540 */ beq    $v0, $s4, .L25B4
/* 2544 */ addiu  $t6, $zero, 0x10
/* 2548 */ lw     $t0, 0x0($s1)
/* 254C */ lw     $v1, 0x709C($t0)
/* 2550 */ sll    $t6, $v1, 2
/* 2554 */ subu   $t6, $t6, $v1
/* 2558 */ b      .L25E4
/* 255C */ or     $v1, $t6, $zero
/* 2560 */ sll    $t7, $s0, 4
.L2564:
/* 2564 */ addu   $v0, $a0, $t7
/* 2568 */ sh     $zero, 0x8($v0)
/* 256C */ sh     $zero, 0xA($v0)
/* 2570 */ lw     $t0, 0x0($s1)
/* 2574 */ lw     $v1, 0x709C($t0)
/* 2578 */ sll    $t8, $v1, 2
/* 257C */ subu   $t8, $t8, $v1
/* 2580 */ b      .L25E4
/* 2584 */ or     $v1, $t8, $zero
.L2588:
/* 2588 */ sll    $t9, $s0, 4
/* 258C */ addu   $v0, $a0, $t9
/* 2590 */ sllv   $t7, $t6, $s2
/* 2594 */ sh     $t7, 0x8($v0)
/* 2598 */ sh     $zero, 0xA($v0)
/* 259C */ lw     $t0, 0x0($s1)
/* 25A0 */ lw     $v1, 0x709C($t0)
/* 25A4 */ sll    $t8, $v1, 2
/* 25A8 */ subu   $t8, $t8, $v1
/* 25AC */ b      .L25E4
/* 25B0 */ or     $v1, $t8, $zero
.L25B4:
/* 25B4 */ sll    $t9, $s0, 4
/* 25B8 */ addu   $v0, $a0, $t9
/* 25BC */ addiu  $t8, $zero, 0x1C
/* 25C0 */ sllv   $t7, $t6, $s2
/* 25C4 */ sllv   $t9, $t8, $s2
/* 25C8 */ sh     $t7, 0x8($v0)
/* 25CC */ sh     $t9, 0xA($v0)
/* 25D0 */ lw     $t0, 0x0($s1)
/* 25D4 */ lw     $v1, 0x709C($t0)
/* 25D8 */ sll    $t6, $v1, 2
/* 25DC */ subu   $t6, $t6, $v1
/* 25E0 */ or     $v1, $t6, $zero
.L25E4:
/* 25E4 */ addiu  $s0, $s0, 0x1
/* 25E8 */ slt    $at, $s0, $v1
/* 25EC */ bnel   $at, $zero, .L2488
/* 25F0 */ lw     $v1, 0x7094($t0)
/* 25F4 */ addiu  $v0, $s5, 0x1
.L25F8:
/* 25F8 */ sb     $v0, 0x3($s3)
/* 25FC */ sll    $t7, $s5, 4
/* 2600 */ addu   $v1, $s3, $t7
/* 2604 */ addiu  $v0, $v0, 0x1
/* 2608 */ sb     $zero, 0x1($s3)
/* 260C */ sb     $s5, 0x2($s3)
/* 2610 */ sb     $v0, 0x1($v1)
/* 2614 */ addiu  $v0, $v0, 0x1
/* 2618 */ sb     $v0, 0x2($v1)
/* 261C */ addiu  $v0, $v0, 0x1
/* 2620 */ sb     $v0, 0x3($v1)
/* 2624 */ sll    $t8, $a3, 4
/* 2628 */ addu   $v1, $s3, $t8
/* 262C */ addiu  $v0, $v0, 0x1
/* 2630 */ or     $a0, $s4, $zero
.L2634:
/* 2634 */ sb     $v0, 0x1($v1)
/* 2638 */ addiu  $v0, $v0, 0x1
/* 263C */ sb     $v0, 0x2($v1)
/* 2640 */ addiu  $v0, $v0, 0x1
/* 2644 */ sb     $v0, 0x3($v1)
/* 2648 */ addiu  $v0, $v0, 0x1
/* 264C */ sb     $v0, 0x11($v1)
/* 2650 */ addiu  $v0, $v0, 0x1
/* 2654 */ sb     $v0, 0x12($v1)
/* 2658 */ addiu  $v0, $v0, 0x1
/* 265C */ sb     $v0, 0x13($v1)
/* 2660 */ addiu  $v0, $v0, 0x1
/* 2664 */ sb     $v0, 0x21($v1)
/* 2668 */ addiu  $v0, $v0, 0x1
/* 266C */ sb     $v0, 0x22($v1)
/* 2670 */ addiu  $v0, $v0, 0x1
/* 2674 */ sb     $v0, 0x23($v1)
/* 2678 */ addiu  $v0, $v0, 0x1
/* 267C */ sb     $v0, 0x31($v1)
/* 2680 */ addiu  $v0, $v0, 0x1
/* 2684 */ sb     $v0, 0x32($v1)
/* 2688 */ addiu  $v0, $v0, 0x1
/* 268C */ sb     $v0, 0x33($v1)
/* 2690 */ addiu  $a0, $a0, 0x4
/* 2694 */ addiu  $v0, $v0, 0x1
/* 2698 */ bne    $a0, $t2, .L2634
/* 269C */ addiu  $v1, $v1, 0x40
/* 26A0 */ lw     $t0, 0x0($s1)
/* 26A4 */ addiu  $s6, $s6, 0x1
/* 26A8 */ lw     $t9, 0x70A0($t0)
/* 26AC */ subu   $t6, $s5, $t9
/* 26B0 */ sw     $t6, 0x70A0($t0)
/* 26B4 */ lw     $t0, 0x0($s1)
/* 26B8 */ lw     $t7, 0x70A4($t0)
/* 26BC */ subu   $t8, $s5, $t7
/* 26C0 */ bne    $s6, $s4, .L2438
/* 26C4 */ sw     $t8, 0x70A4($t0)
/* 26C8 */ lw     $t0, 0x0($s1)
/* 26CC */ addiu  $a3, $zero, 0x2
/* 26D0 */ addiu  $t2, $zero, 0x1
/* 26D4 */ lw     $v0, 0x18($t0)
/* 26D8 */ lw     $v1, 0x8($t0)
/* 26DC */ addiu  $a0, $zero, 0x3E8
/* 26E0 */ addiu  $a2, $zero, 0x1F4
/* 26E4 */ sb     $zero, 0x1($v1)
/* 26E8 */ sb     $a3, 0x2($v1)
/* 26EC */ sb     $t2, 0x3($v1)
/* 26F0 */ sb     $zero, 0x0($v1)
/* 26F4 */ sb     $a3, 0x13($v1)
/* 26F8 */ sb     $t2, 0x12($v1)
/* 26FC */ sb     $zero, 0x11($v1)
/* 2700 */ sb     $zero, 0x10($v1)
/* 2704 */ addiu  $t1, $zero, 0xFA0
/* 2708 */ sh     $a0, 0x0($v0)
/* 270C */ sh     $a2, 0x2($v0)
/* 2710 */ sh     $a0, 0x4($v0)
/* 2714 */ sb     $a1, 0xC($v0)
/* 2718 */ sb     $zero, 0xD($v0)
/* 271C */ sb     $a1, 0xE($v0)
/* 2720 */ sb     $a1, 0xF($v0)
/* 2724 */ sh     $t1, 0x10($v0)
/* 2728 */ sh     $a2, 0x12($v0)
/* 272C */ sh     $a0, 0x14($v0)
/* 2730 */ sb     $a1, 0x1C($v0)
/* 2734 */ sb     $a1, 0x1D($v0)
/* 2738 */ sb     $zero, 0x1E($v0)
/* 273C */ sb     $a1, 0x1F($v0)
/* 2740 */ sh     $a0, 0x20($v0)
/* 2744 */ sh     $a2, 0x22($v0)
/* 2748 */ sh     $t1, 0x24($v0)
/* 274C */ sb     $zero, 0x2C($v0)
/* 2750 */ sb     $a1, 0x2D($v0)
/* 2754 */ sb     $a1, 0x2E($v0)
/* 2758 */ sb     $a1, 0x2F($v0)
/* 275C */ lw     $t0, 0x0($s1)
/* 2760 */ addiu  $v0, $v0, 0x20
/* 2764 */ addiu  $v1, $v1, 0x10
/* 2768 */ lw     $v0, 0x1C($t0)
/* 276C */ lw     $v1, 0xC($t0)
/* 2770 */ lw     $t9, GOT_data($gp)
/* 2774 */ addiu  $t6, $zero, 0x31E
/* 2778 */ sb     $zero, 0x1($v1)
/* 277C */ sb     $a3, 0x2($v1)
/* 2780 */ sb     $t2, 0x3($v1)
/* 2784 */ sb     $zero, 0x0($v1)
/* 2788 */ sb     $a3, 0x13($v1)
/* 278C */ sb     $t2, 0x12($v1)
/* 2790 */ sb     $zero, 0x11($v1)
/* 2794 */ sb     $zero, 0x10($v1)
/* 2798 */ sh     $a0, 0x0($v0)
/* 279C */ sh     $a2, 0x2($v0)
/* 27A0 */ sh     $a0, 0x4($v0)
/* 27A4 */ sb     $a1, 0xC($v0)
/* 27A8 */ sb     $zero, 0xD($v0)
/* 27AC */ sb     $a1, 0xE($v0)
/* 27B0 */ sb     $a1, 0xF($v0)
/* 27B4 */ sh     $t1, 0x10($v0)
/* 27B8 */ sh     $a2, 0x12($v0)
/* 27BC */ sh     $a0, 0x14($v0)
/* 27C0 */ sb     $a1, 0x1C($v0)
/* 27C4 */ sb     $a1, 0x1D($v0)
/* 27C8 */ sb     $zero, 0x1E($v0)
/* 27CC */ sb     $a1, 0x1F($v0)
/* 27D0 */ sh     $a0, 0x20($v0)
/* 27D4 */ sh     $a2, 0x22($v0)
/* 27D8 */ sh     $t1, 0x24($v0)
/* 27DC */ sb     $zero, 0x2C($v0)
/* 27E0 */ sb     $a1, 0x2D($v0)
/* 27E4 */ sb     $a1, 0x2E($v0)
/* 27E8 */ sb     $a1, 0x2F($v0)
/* 27EC */ lw     $t9, %lo(data_E4)($t9)
/* 27F0 */ addiu  $t7, $zero, 0xA9C
/* 27F4 */ addiu  $v0, $v0, 0x20
/* 27F8 */ beqz   $t9, .L2B10
/* 27FC */ addiu  $v1, $v1, 0x10
/* 2800 */ lw     $s0, GOT_bss($gp)
/* 2804 */ lui    $at, 0xC2C8
/* 2808 */ mtc1   $at, $f8
/* 280C */ addiu  $s0, $s0, %lo(bss_0)
/* 2810 */ sw     $t6, 0x0($s0)
/* 2814 */ sw     $t7, 0x4($s0)
/* 2818 */ swc1   $f20, 0xC($s0)
/* 281C */ swc1   $f20, 0x10($s0)
/* 2820 */ swc1   $f8, 0x8($s0)
/* 2824 */ lw     $t9, GOT_guNormalize($gp)
/* 2828 */ lw     $a0, GOT_bss($gp)
/* 282C */ lw     $a1, GOT_bss($gp)
/* 2830 */ lw     $a2, GOT_bss($gp)
/* 2834 */ addiu  $a0, $a0, %lo(bss_8)
/* 2838 */ addiu  $a1, $a1, %lo(bss_C)
/* 283C */ jalr   $t9
/* 2840 */ addiu  $a2, $a2, %lo(bss_10)
/* 2844 */ lui    $at, 0x3F80
/* 2848 */ mtc1   $at, $f18
/* 284C */ lw     $gp, 0x3C($sp)
/* 2850 */ lui    $at, 0xC2C8
/* 2854 */ mtc1   $at, $f4
/* 2858 */ addiu  $t8, $zero, 0x3C5
/* 285C */ addiu  $t9, $zero, 0xB72
/* 2860 */ sh     $zero, 0x18($s0)
/* 2864 */ sw     $t8, 0x1C($s0)
/* 2868 */ sw     $t9, 0x20($s0)
/* 286C */ swc1   $f20, 0x24($s0)
/* 2870 */ swc1   $f20, 0x28($s0)
/* 2874 */ swc1   $f18, 0x14($s0)
/* 2878 */ swc1   $f4, 0x2C($s0)
/* 287C */ lw     $t9, GOT_guNormalize($gp)
/* 2880 */ lw     $a0, GOT_bss($gp)
/* 2884 */ lw     $a1, GOT_bss($gp)
/* 2888 */ lw     $a2, GOT_bss($gp)
/* 288C */ addiu  $a0, $a0, %lo(bss_24)
/* 2890 */ addiu  $a1, $a1, %lo(bss_28)
/* 2894 */ jalr   $t9
/* 2898 */ addiu  $a2, $a2, %lo(bss_2C)
/* 289C */ lui    $at, 0x3F80
/* 28A0 */ mtc1   $at, $f16
/* 28A4 */ lw     $gp, 0x3C($sp)
/* 28A8 */ lui    $at, 0x42C8
/* 28AC */ mtc1   $at, $f6
/* 28B0 */ addiu  $s1, $zero, 0x335
/* 28B4 */ addiu  $s2, $zero, 0xE13
/* 28B8 */ sh     $zero, 0x34($s0)
/* 28BC */ sw     $s1, 0x38($s0)
/* 28C0 */ sw     $s2, 0x3C($s0)
/* 28C4 */ swc1   $f20, 0x44($s0)
/* 28C8 */ swc1   $f20, 0x48($s0)
/* 28CC */ swc1   $f16, 0x30($s0)
/* 28D0 */ swc1   $f6, 0x40($s0)
/* 28D4 */ lw     $t9, GOT_guNormalize($gp)
/* 28D8 */ lw     $a0, GOT_bss($gp)
/* 28DC */ lw     $a1, GOT_bss($gp)
/* 28E0 */ lw     $a2, GOT_bss($gp)
/* 28E4 */ addiu  $a0, $a0, %lo(bss_40)
/* 28E8 */ addiu  $a1, $a1, %lo(bss_44)
/* 28EC */ jalr   $t9
/* 28F0 */ addiu  $a2, $a2, %lo(bss_48)
/* 28F4 */ lui    $at, 0x3F80
/* 28F8 */ mtc1   $at, $f10
/* 28FC */ lw     $gp, 0x3C($sp)
/* 2900 */ lui    $at, 0x42C8
/* 2904 */ mtc1   $at, $f8
/* 2908 */ addiu  $s3, $zero, 0x254
/* 290C */ addiu  $s4, $zero, 0xC70
/* 2910 */ sh     $zero, 0x50($s0)
/* 2914 */ sw     $s3, 0x54($s0)
/* 2918 */ sw     $s4, 0x58($s0)
/* 291C */ swc1   $f20, 0x5C($s0)
/* 2920 */ swc1   $f20, 0x60($s0)
/* 2924 */ swc1   $f10, 0x4C($s0)
/* 2928 */ swc1   $f8, 0x64($s0)
/* 292C */ lw     $t9, GOT_guNormalize($gp)
/* 2930 */ lw     $a0, GOT_bss($gp)
/* 2934 */ lw     $a1, GOT_bss($gp)
/* 2938 */ lw     $a2, GOT_bss($gp)
/* 293C */ addiu  $a0, $a0, %lo(bss_5C)
/* 2940 */ addiu  $a1, $a1, %lo(bss_60)
/* 2944 */ jalr   $t9
/* 2948 */ addiu  $a2, $a2, %lo(bss_64)
/* 294C */ lui    $at, 0x3F80
/* 2950 */ mtc1   $at, $f18
/* 2954 */ lw     $gp, 0x3C($sp)
/* 2958 */ lui    $at, 0x42C8
/* 295C */ mtc1   $at, $f4
/* 2960 */ lw     $at, GOT_ro($gp)
/* 2964 */ addiu  $s5, $zero, 0x107
/* 2968 */ addiu  $s6, $zero, 0xB4A
/* 296C */ sh     $zero, 0x6C($s0)
/* 2970 */ sw     $s5, 0x70($s0)
/* 2974 */ sw     $s6, 0x74($s0)
/* 2978 */ swc1   $f20, 0x7C($s0)
/* 297C */ swc1   $f18, 0x68($s0)
/* 2980 */ swc1   $f4, 0x78($s0)
/* 2984 */ lwc1   $f16, %lo(ro_204)($at)
/* 2988 */ lw     $a0, GOT_bss($gp)
/* 298C */ lw     $a1, GOT_bss($gp)
/* 2990 */ swc1   $f16, 0x80($s0)
/* 2994 */ lw     $t9, GOT_guNormalize($gp)
/* 2998 */ lw     $a2, GOT_bss($gp)
/* 299C */ addiu  $a0, $a0, %lo(bss_78)
/* 29A0 */ addiu  $a1, $a1, %lo(bss_7C)
/* 29A4 */ jalr   $t9
/* 29A8 */ addiu  $a2, $a2, %lo(bss_80)
/* 29AC */ lui    $at, 0x3F80
/* 29B0 */ mtc1   $at, $f6
/* 29B4 */ lw     $gp, 0x3C($sp)
/* 29B8 */ lui    $at, 0xC2C8
/* 29BC */ mtc1   $at, $f10
/* 29C0 */ addiu  $t6, $zero, 0x68
/* 29C4 */ addiu  $t7, $zero, 0xDF6
/* 29C8 */ lw     $s7, GOT_bss($gp)
/* 29CC */ lw     $fp, GOT_bss($gp)
/* 29D0 */ sh     $zero, 0x88($s0)
/* 29D4 */ sw     $t6, 0x8C($s0)
/* 29D8 */ sw     $t7, 0x90($s0)
/* 29DC */ swc1   $f20, 0x94($s0)
/* 29E0 */ swc1   $f20, 0x98($s0)
/* 29E4 */ swc1   $f6, 0x84($s0)
/* 29E8 */ swc1   $f10, 0x9C($s0)
/* 29EC */ lw     $t9, GOT_guNormalize($gp)
/* 29F0 */ lw     $a2, GOT_bss($gp)
/* 29F4 */ addiu  $s7, $s7, %lo(bss_94)
/* 29F8 */ addiu  $fp, $fp, %lo(bss_98)
/* 29FC */ or     $a1, $fp, $zero
/* 2A00 */ or     $a0, $s7, $zero
/* 2A04 */ jalr   $t9
/* 2A08 */ addiu  $a2, $a2, %lo(bss_9C)
/* 2A0C */ lui    $at, 0x3F80
/* 2A10 */ mtc1   $at, $f8
/* 2A14 */ lui    $at, 0xBF80
/* 2A18 */ mtc1   $at, $f18
/* 2A1C */ addiu  $t8, $zero, 0x31E
/* 2A20 */ lw     $gp, 0x3C($sp)
/* 2A24 */ sw     $t8, 0x0($s0)
/* 2A28 */ addiu  $t9, $zero, 0xA9C
/* 2A2C */ addiu  $t6, $zero, 0x3C5
/* 2A30 */ addiu  $t7, $zero, 0xB72
/* 2A34 */ addiu  $t8, $zero, 0x7D0
/* 2A38 */ sh     $zero, 0xA4($s0)
/* 2A3C */ sw     $t9, 0x4($s0)
/* 2A40 */ swc1   $f20, 0x8($s0)
/* 2A44 */ swc1   $f20, 0xC($s0)
/* 2A48 */ swc1   $f20, 0x10($s0)
/* 2A4C */ swc1   $f20, 0x14($s0)
/* 2A50 */ sh     $zero, 0x18($s0)
/* 2A54 */ sw     $t6, 0x1C($s0)
/* 2A58 */ sw     $t7, 0x20($s0)
/* 2A5C */ swc1   $f20, 0x24($s0)
/* 2A60 */ swc1   $f20, 0x28($s0)
/* 2A64 */ swc1   $f20, 0x2C($s0)
/* 2A68 */ swc1   $f20, 0x30($s0)
/* 2A6C */ sh     $zero, 0x34($s0)
/* 2A70 */ sw     $s1, 0x38($s0)
/* 2A74 */ sw     $s2, 0x3C($s0)
/* 2A78 */ swc1   $f20, 0x40($s0)
/* 2A7C */ swc1   $f20, 0x44($s0)
/* 2A80 */ swc1   $f20, 0x48($s0)
/* 2A84 */ swc1   $f20, 0x4C($s0)
/* 2A88 */ sh     $zero, 0x50($s0)
/* 2A8C */ sw     $s3, 0x54($s0)
/* 2A90 */ sw     $s4, 0x58($s0)
/* 2A94 */ swc1   $f20, 0x5C($s0)
/* 2A98 */ swc1   $f20, 0x60($s0)
/* 2A9C */ swc1   $f20, 0x64($s0)
/* 2AA0 */ swc1   $f20, 0x68($s0)
/* 2AA4 */ sh     $zero, 0x6C($s0)
/* 2AA8 */ sw     $s5, 0x70($s0)
/* 2AAC */ sw     $s6, 0x74($s0)
/* 2AB0 */ swc1   $f20, 0x78($s0)
/* 2AB4 */ swc1   $f20, 0x7C($s0)
/* 2AB8 */ swc1   $f20, 0x80($s0)
/* 2ABC */ swc1   $f20, 0x84($s0)
/* 2AC0 */ sh     $zero, 0x88($s0)
/* 2AC4 */ sw     $zero, 0x8C($s0)
/* 2AC8 */ sw     $t8, 0x90($s0)
/* 2ACC */ swc1   $f20, 0x94($s0)
/* 2AD0 */ swc1   $f20, 0x98($s0)
/* 2AD4 */ swc1   $f8, 0xA0($s0)
/* 2AD8 */ swc1   $f18, 0x9C($s0)
/* 2ADC */ lw     $t9, GOT_guNormalize($gp)
/* 2AE0 */ lw     $a2, GOT_bss($gp)
/* 2AE4 */ or     $a0, $s7, $zero
/* 2AE8 */ or     $a1, $fp, $zero
/* 2AEC */ jalr   $t9
/* 2AF0 */ addiu  $a2, $a2, %lo(bss_9C)
/* 2AF4 */ lw     $gp, 0x3C($sp)
/* 2AF8 */ lui    $at, 0x42C8
/* 2AFC */ mtc1   $at, $f4
/* 2B00 */ lw     $at, GOT_data($gp)
/* 2B04 */ sh     $zero, 0xA4($s0)
/* 2B08 */ swc1   $f4, 0xA0($s0)
/* 2B0C */ sw     $zero, %lo(data_E4)($at)
.L2B10:
/* 2B10 */ lw     $ra, 0x44($sp)
.L2B14:
/* 2B14 */ ldc1   $f20, 0x10($sp)
/* 2B18 */ lw     $s0, 0x1C($sp)
/* 2B1C */ lw     $s1, 0x20($sp)
/* 2B20 */ lw     $s2, 0x24($sp)
/* 2B24 */ lw     $s3, 0x28($sp)
/* 2B28 */ lw     $s4, 0x2C($sp)
/* 2B2C */ lw     $s5, 0x30($sp)
/* 2B30 */ lw     $s6, 0x34($sp)
/* 2B34 */ lw     $s7, 0x38($sp)
/* 2B38 */ lw     $fp, 0x40($sp)
/* 2B3C */ jr     $ra
/* 2B40 */ addiu  $sp, $sp, 0x48

# Direction at a place from 6 wind sources, weighted by distance.
glabel newcloudsWindAt
/* 2B44 */ lui    $gp, 0x0
/* 2B48 */ ori    $gp, $gp, 0x0
/* 2B4C */ nop
/* 2B50 */ addiu  $sp, $sp, -0x98
/* 2B54 */ sdc1   $f26, 0x28($sp)
/* 2B58 */ sw     $s4, 0x44($sp)
/* 2B5C */ sw     $s2, 0x3C($sp)
/* 2B60 */ mtc1   $zero, $f26
/* 2B64 */ or     $s2, $a1, $zero
/* 2B68 */ or     $s4, $a0, $zero
/* 2B6C */ sw     $ra, 0x4C($sp)
/* 2B70 */ sw     $gp, 0x48($sp)
/* 2B74 */ sw     $s3, 0x40($sp)
/* 2B78 */ sw     $s1, 0x38($sp)
/* 2B7C */ sw     $s0, 0x34($sp)
/* 2B80 */ sdc1   $f24, 0x20($sp)
/* 2B84 */ sdc1   $f22, 0x18($sp)
/* 2B88 */ sdc1   $f20, 0x10($sp)
/* 2B8C */ sw     $a2, 0xA0($sp)
/* 2B90 */ lw     $t9, GOT_func_80000824($gp)
/* 2B94 */ mov.s  $f22, $f26
/* 2B98 */ addiu  $a0, $zero, -0x1
/* 2B9C */ jalr   $t9
/* 2BA0 */ nop
/* 2BA4 */ addiu  $at, $zero, 0x1
/* 2BA8 */ beq    $v0, $at, .L2DC8
/* 2BAC */ lw     $gp, 0x48($sp)
/* 2BB0 */ lw     $s0, GOT_bss($gp)
/* 2BB4 */ lw     $s3, GOT_bss($gp)
/* 2BB8 */ lui    $at, 0x4248
/* 2BBC */ mtc1   $at, $f20
/* 2BC0 */ mtc1   $zero, $f24
/* 2BC4 */ addiu  $s1, $sp, 0x80
/* 2BC8 */ addiu  $s0, $s0, %lo(bss_0)
/* 2BCC */ addiu  $s3, $s3, %lo(bss_A8)
.L2BD0:
/* 2BD0 */ lw     $t6, 0x4($s0)
/* 2BD4 */ lw     $t7, 0x0($s0)
/* 2BD8 */ lwc1   $f8, 0x8($s2)
/* 2BDC */ mtc1   $t6, $f4
/* 2BE0 */ mtc1   $t7, $f10
/* 2BE4 */ cvt.s.w $f6, $f4
/* 2BE8 */ cvt.s.w $f4, $f10
/* 2BEC */ sub.s  $f0, $f6, $f8
/* 2BF0 */ lwc1   $f6, 0x0($s2)
/* 2BF4 */ sub.s  $f2, $f4, $f6
/* 2BF8 */ mul.s  $f8, $f0, $f0
/* 2BFC */ nop
/* 2C00 */ mul.s  $f10, $f2, $f2
/* 2C04 */ add.s  $f12, $f8, $f10
/* 2C08 */ c.eq.s $f12, $f24
/* 2C0C */ nop
/* 2C10 */ bc1t   .L2C30
/* 2C14 */ nop
/* 2C18 */ lw     $t9, GOT_sqrtf($gp)
/* 2C1C */ jalr   $t9
/* 2C20 */ nop
/* 2C24 */ lw     $gp, 0x48($sp)
/* 2C28 */ b      .L2C34
/* 2C2C */ swc1   $f0, 0x0($s1)
.L2C30:
/* 2C30 */ swc1   $f26, 0x0($s1)
.L2C34:
/* 2C34 */ lwc1   $f12, 0x0($s1)
/* 2C38 */ addiu  $s0, $s0, 0x1C
/* 2C3C */ sltu   $at, $s0, $s3
/* 2C40 */ c.lt.s $f12, $f20
/* 2C44 */ nop
/* 2C48 */ bc1fl  .L2C5C
/* 2C4C */ addiu  $s1, $s1, 0x4
/* 2C50 */ swc1   $f20, 0x0($s1)
/* 2C54 */ lwc1   $f12, 0x0($s1)
/* 2C58 */ addiu  $s1, $s1, 0x4
.L2C5C:
/* 2C5C */ bnez   $at, .L2BD0
/* 2C60 */ add.s  $f22, $f22, $f12
/* 2C64 */ lui    $at, 0x3F80
/* 2C68 */ mtc1   $at, $f20
/* 2C6C */ addiu  $s1, $sp, 0x80
/* 2C70 */ addiu  $s0, $sp, 0x98
.L2C74:
/* 2C74 */ lw     $t9, GOT_sqrtf($gp)
/* 2C78 */ lwc1   $f12, 0x0($s1)
/* 2C7C */ jalr   $t9
/* 2C80 */ nop
/* 2C84 */ div.s  $f4, $f20, $f0
/* 2C88 */ addiu  $s1, $s1, 0x4
/* 2C8C */ sltu   $at, $s1, $s0
/* 2C90 */ lw     $gp, 0x48($sp)
/* 2C94 */ bnez   $at, .L2C74
/* 2C98 */ swc1   $f4, -0x4($s1)
/* 2C9C */ lw     $at, GOT_bss($gp)
/* 2CA0 */ lwc1   $f12, 0x80($sp)
/* 2CA4 */ lwc1   $f14, 0x84($sp)
/* 2CA8 */ lwc1   $f6, %lo(bss_8)($at)
/* 2CAC */ lwc1   $f10, %lo(bss_10)($at)
/* 2CB0 */ addiu  $v0, $zero, 0x2
/* 2CB4 */ mul.s  $f8, $f6, $f12
/* 2CB8 */ lwc1   $f6, %lo(bss_14)($at)
/* 2CBC */ lwc1   $f6, %lo(bss_2C)($at)
/* 2CC0 */ mul.s  $f4, $f10, $f12
/* 2CC4 */ lwc1   $f10, %lo(bss_24)($at)
/* 2CC8 */ sll    $t8, $v0, 3
/* 2CCC */ subu   $t8, $t8, $v0
/* 2CD0 */ sll    $t8, $t8, 2
/* 2CD4 */ add.s  $f0, $f26, $f8
/* 2CD8 */ sll    $t0, $v0, 2
/* 2CDC */ addiu  $t1, $sp, 0x80
/* 2CE0 */ add.s  $f2, $f26, $f4
/* 2CE4 */ mul.s  $f4, $f10, $f14
/* 2CE8 */ addiu  $t9, $at, %lo(bss_0)
/* 2CEC */ addu   $s0, $t8, $t9
/* 2CF0 */ mul.s  $f8, $f6, $f14
/* 2CF4 */ addu   $s1, $t0, $t1
/* 2CF8 */ lwc1   $f12, 0x0($s1)
/* 2CFC */ lwc1   $f6, 0x8($s0)
/* 2D00 */ lwc1   $f10, %lo(bss_30)($at)
/* 2D04 */ lwc1   $f10, 0x10($s0)
/* 2D08 */ add.s  $f0, $f0, $f4
/* 2D0C */ lwc1   $f14, 0x4($s1)
/* 2D10 */ lwc1   $f16, 0x8($s1)
/* 2D14 */ add.s  $f2, $f2, $f8
/* 2D18 */ mul.s  $f8, $f6, $f12
/* 2D1C */ lwc1   $f6, 0x2C($s0)
/* 2D20 */ lwc1   $f20, 0xC($s1)
/* 2D24 */ mul.s  $f4, $f10, $f12
/* 2D28 */ lwc1   $f10, 0x24($s0)
/* 2D2C */ or     $a0, $s4, $zero
/* 2D30 */ addiu  $a1, $s4, 0x4
/* 2D34 */ addiu  $a2, $s4, 0x8
/* 2D38 */ add.s  $f0, $f0, $f8
/* 2D3C */ add.s  $f2, $f2, $f4
/* 2D40 */ mul.s  $f4, $f10, $f14
/* 2D44 */ lwc1   $f10, 0x48($s0)
/* 2D48 */ mul.s  $f8, $f6, $f14
/* 2D4C */ lwc1   $f6, 0x40($s0)
/* 2D50 */ add.s  $f0, $f0, $f4
/* 2D54 */ add.s  $f2, $f2, $f8
/* 2D58 */ mul.s  $f8, $f6, $f16
/* 2D5C */ lwc1   $f6, 0x64($s0)
/* 2D60 */ mul.s  $f4, $f10, $f16
/* 2D64 */ lwc1   $f10, 0x5C($s0)
/* 2D68 */ swc1   $f26, 0x4($s4)
/* 2D6C */ add.s  $f0, $f0, $f8
/* 2D70 */ add.s  $f2, $f2, $f4
/* 2D74 */ mul.s  $f4, $f10, $f20
/* 2D78 */ nop
/* 2D7C */ mul.s  $f8, $f6, $f20
/* 2D80 */ add.s  $f0, $f0, $f4
/* 2D84 */ add.s  $f2, $f2, $f8
/* 2D88 */ neg.s  $f10, $f0
/* 2D8C */ neg.s  $f4, $f2
/* 2D90 */ swc1   $f10, 0x0($s4)
/* 2D94 */ swc1   $f4, 0x8($s4)
/* 2D98 */ lw     $t9, GOT_guNormalize($gp)
/* 2D9C */ jalr   $t9
/* 2DA0 */ nop
/* 2DA4 */ lwc1   $f0, 0xA0($sp)
/* 2DA8 */ lwc1   $f6, 0x0($s4)
/* 2DAC */ lwc1   $f10, 0x8($s4)
/* 2DB0 */ lw     $gp, 0x48($sp)
/* 2DB4 */ mul.s  $f8, $f6, $f0
/* 2DB8 */ swc1   $f26, 0x4($s4)
/* 2DBC */ mul.s  $f4, $f10, $f0
/* 2DC0 */ swc1   $f8, 0x0($s4)
/* 2DC4 */ swc1   $f4, 0x8($s4)
.L2DC8:
/* 2DC8 */ lw     $ra, 0x4C($sp)
/* 2DCC */ ldc1   $f20, 0x10($sp)
/* 2DD0 */ ldc1   $f22, 0x18($sp)
/* 2DD4 */ ldc1   $f24, 0x20($sp)
/* 2DD8 */ ldc1   $f26, 0x28($sp)
/* 2DDC */ lw     $s0, 0x34($sp)
/* 2DE0 */ lw     $s1, 0x38($sp)
/* 2DE4 */ lw     $s2, 0x3C($sp)
/* 2DE8 */ lw     $s3, 0x40($sp)
/* 2DEC */ lw     $s4, 0x44($sp)
/* 2DF0 */ jr     $ra
/* 2DF4 */ addiu  $sp, $sp, 0x98

# Moves the flakes of one cloud and starts lightning.
glabel newcloudsUpdateOne
/* 2DF8 */ lui    $gp, 0x0
/* 2DFC */ ori    $gp, $gp, 0x0
/* 2E00 */ nop
/* 2E04 */ addiu  $sp, $sp, -0xB0
/* 2E08 */ sw     $s1, 0x34($sp)
/* 2E0C */ or     $s1, $a0, $zero
/* 2E10 */ sw     $ra, 0x44($sp)
/* 2E14 */ sw     $gp, 0x40($sp)
/* 2E18 */ sw     $s3, 0x3C($sp)
/* 2E1C */ sw     $s2, 0x38($sp)
/* 2E20 */ sw     $s0, 0x30($sp)
/* 2E24 */ sdc1   $f20, 0x28($sp)
/* 2E28 */ lui    $at, 0x3F40
/* 2E2C */ mtc1   $at, $f4
/* 2E30 */ lw     $t7, GOT_data($gp)
/* 2E34 */ addiu  $t6, $sp, 0x88
/* 2E38 */ swc1   $f4, 0x94($sp)
/* 2E3C */ addiu  $t7, $t7, %lo(data_E8)
/* 2E40 */ lw     $at, 0x0($t7)
/* 2E44 */ lw     $t0, 0x4($t7)
/* 2E48 */ addiu  $t1, $zero, 0x1
/* 2E4C */ sw     $at, 0x0($t6)
/* 2E50 */ lw     $at, 0x8($t7)
/* 2E54 */ sw     $t0, 0x4($t6)
/* 2E58 */ addiu  $a0, $zero, -0x1
/* 2E5C */ sw     $at, 0x8($t6)
/* 2E60 */ lw     $t9, GOT_func_80000824($gp)
/* 2E64 */ sb     $t1, 0x87($sp)
/* 2E68 */ jalr   $t9
/* 2E6C */ nop
/* 2E70 */ addiu  $at, $zero, 0x1
/* 2E74 */ beq    $v0, $at, .L3824
/* 2E78 */ lw     $gp, 0x40($sp)
/* 2E7C */ lw     $t9, GOT_mathRnd($gp)
/* 2E80 */ addiu  $a0, $zero, 0x1
/* 2E84 */ ori    $a1, $zero, 0xFFFF
/* 2E88 */ jalr   $t9
/* 2E8C */ nop
/* 2E90 */ lw     $gp, 0x40($sp)
/* 2E94 */ or     $a0, $v0, $zero
/* 2E98 */ lw     $t9, GOT_func_80015584($gp)
/* 2E9C */ jalr   $t9
/* 2EA0 */ nop
/* 2EA4 */ lw     $gp, 0x40($sp)
/* 2EA8 */ lw     $s2, GOT_bss($gp)
/* 2EAC */ lw     $v0, GOT_bss($gp)
/* 2EB0 */ addiu  $s2, $s2, %lo(bss_A8)
/* 2EB4 */ addiu  $v0, $v0, %lo(bss_C8)
/* 2EB8 */ lw     $v1, 0x0($s2)
.L2EBC:
/* 2EBC */ beql   $v1, $zero, .L2ED4
/* 2EC0 */ addiu  $s2, $s2, 0x4
/* 2EC4 */ lw     $t2, 0x7090($v1)
/* 2EC8 */ beq    $s1, $t2, .L2EE0
/* 2ECC */ nop
/* 2ED0 */ addiu  $s2, $s2, 0x4
.L2ED4:
/* 2ED4 */ bnel   $s2, $v0, .L2EBC
/* 2ED8 */ lw     $v1, 0x0($s2)
/* 2EDC */ lw     $v1, 0x0($s2)
.L2EE0:
/* 2EE0 */ beql   $v1, $zero, .L3828
/* 2EE4 */ lw     $ra, 0x44($sp)
/* 2EE8 */ lw     $t3, GOT_bss($gp)
/* 2EEC */ addiu  $t3, $t3, %lo(bss_C8)
/* 2EF0 */ beql   $s2, $t3, .L3828
/* 2EF4 */ lw     $ra, 0x44($sp)
/* 2EF8 */ lw     $t4, 0x7090($v1)
/* 2EFC */ bnel   $s1, $t4, .L3828
/* 2F00 */ lw     $ra, 0x44($sp)
/* 2F04 */ lw     $t9, GOT_camGetView($gp)
/* 2F08 */ lw     $s0, 0x2C($v1)
/* 2F0C */ addiu  $t5, $v1, 0x30
/* 2F10 */ jalr   $t9
/* 2F14 */ sw     $t5, 0x74($sp)
/* 2F18 */ lw     $v1, 0x0($s2)
/* 2F1C */ sw     $v0, 0x9C($sp)
/* 2F20 */ lwc1   $f6, 0x44($v0)
/* 2F24 */ lwc1   $f8, 0x70B8($v1)
/* 2F28 */ lwc1   $f18, 0x48($v0)
/* 2F2C */ lwc1   $f4, 0x70BC($v1)
/* 2F30 */ sub.s  $f10, $f6, $f8
/* 2F34 */ lw     $gp, 0x40($sp)
/* 2F38 */ sub.s  $f6, $f18, $f4
/* 2F3C */ lw     $t9, GOT_sqrtf($gp)
/* 2F40 */ trunc.w.s $f16, $f10
/* 2F44 */ lwc1   $f10, 0x4C($v0)
/* 2F48 */ trunc.w.s $f8, $f6
/* 2F4C */ mfc1   $a0, $f16
/* 2F50 */ lwc1   $f16, 0x70C0($v1)
/* 2F54 */ multu  $a0, $a0
/* 2F58 */ mfc1   $a1, $f8
/* 2F5C */ sub.s  $f18, $f10, $f16
/* 2F60 */ trunc.w.s $f4, $f18
/* 2F64 */ mflo   $t7
/* 2F68 */ mfc1   $a2, $f4
/* 2F6C */ nop
/* 2F70 */ multu  $a1, $a1
/* 2F74 */ mflo   $t0
/* 2F78 */ addu   $t1, $t7, $t0
/* 2F7C */ nop
/* 2F80 */ multu  $a2, $a2
/* 2F84 */ mflo   $t2
/* 2F88 */ addu   $t3, $t1, $t2
/* 2F8C */ mtc1   $t3, $f6
/* 2F90 */ jalr   $t9
/* 2F94 */ cvt.s.w $f12, $f6
/* 2F98 */ lw     $gp, 0x40($sp)
/* 2F9C */ swc1   $f0, 0x98($sp)
/* 2FA0 */ addiu  $a0, $zero, 0x1
/* 2FA4 */ lw     $t9, GOT_mathRnd($gp)
/* 2FA8 */ addiu  $a1, $zero, 0x14
/* 2FAC */ jalr   $t9
/* 2FB0 */ nop
/* 2FB4 */ lw     $gp, 0x40($sp)
/* 2FB8 */ lw     $v1, 0x0($s2)
/* 2FBC */ sll    $t9, $s1, 2
/* 2FC0 */ lw     $t8, GOT_bss($gp)
/* 2FC4 */ lh     $t4, 0x70F4($v1)
/* 2FC8 */ addiu  $at, $zero, 0x4
/* 2FCC */ addiu  $t8, $t8, %lo(bss_A8)
/* 2FD0 */ subu   $t5, $t4, $v0
/* 2FD4 */ addu   $s3, $t9, $t8
/* 2FD8 */ sh     $t5, 0x70F4($v1)
/* 2FDC */ lw     $v0, 0x0($s3)
/* 2FE0 */ lw     $t6, 0x7094($v0)
/* 2FE4 */ bnel   $t6, $at, .L3308
/* 2FE8 */ lw     $v1, 0x0($s2)
/* 2FEC */ lbu    $t7, 0x70F7($v0)
/* 2FF0 */ andi   $t0, $t7, 0x38
/* 2FF4 */ beql   $t0, $zero, .L3308
/* 2FF8 */ lw     $v1, 0x0($s2)
/* 2FFC */ lh     $t1, 0x70F4($v0)
/* 3000 */ bgtzl  $t1, .L3308
/* 3004 */ lw     $v1, 0x0($s2)
/* 3008 */ lbu    $t2, 0x70F9($v0)
/* 300C */ bnel   $t2, $zero, .L3308
/* 3010 */ lw     $v1, 0x0($s2)
/* 3014 */ lbu    $t3, 0x70FE($v0)
/* 3018 */ lw     $t4, 0x9C($sp)
/* 301C */ beqz   $t3, .L30A4
/* 3020 */ nop
/* 3024 */ beqz   $t4, .L30A4
/* 3028 */ lui    $at, 0x43C8
/* 302C */ mtc1   $zero, $f20
/* 3030 */ mtc1   $at, $f8
/* 3034 */ lw     $t9, GOT_mathRnd($gp)
/* 3038 */ lui    $at, 0x3F80
/* 303C */ mtc1   $at, $f10
/* 3040 */ sh     $zero, 0x60($sp)
/* 3044 */ sh     $zero, 0x5E($sp)
/* 3048 */ addiu  $a0, $zero, -0x1388
/* 304C */ addiu  $a1, $zero, 0x1388
/* 3050 */ swc1   $f20, 0x88($sp)
/* 3054 */ swc1   $f20, 0x8C($sp)
/* 3058 */ swc1   $f20, 0x68($sp)
/* 305C */ swc1   $f20, 0x6C($sp)
/* 3060 */ swc1   $f20, 0x70($sp)
/* 3064 */ swc1   $f8, 0x90($sp)
/* 3068 */ jalr   $t9
/* 306C */ swc1   $f10, 0x64($sp)
/* 3070 */ lw     $t9, 0x9C($sp)
/* 3074 */ lw     $gp, 0x40($sp)
/* 3078 */ negu   $t5, $v0
/* 307C */ lh     $t8, 0x0($t9)
/* 3080 */ lw     $t9, GOT_vec3fRotate($gp)
/* 3084 */ ori    $at, $zero, 0xFFFF
/* 3088 */ subu   $t6, $t5, $t8
/* 308C */ addu   $t7, $t6, $at
/* 3090 */ sh     $t7, 0x5C($sp)
/* 3094 */ addiu  $a0, $sp, 0x5C
/* 3098 */ jalr   $t9
/* 309C */ addiu  $a1, $sp, 0x88
/* 30A0 */ lw     $gp, 0x40($sp)
.L30A4:
/* 30A4 */ lw     $t9, GOT_mathRnd($gp)
/* 30A8 */ lui    $at, 0x3F80
/* 30AC */ lwc1   $f16, 0x88($sp)
/* 30B0 */ lwc1   $f18, 0x8C($sp)
/* 30B4 */ lwc1   $f4, 0x90($sp)
/* 30B8 */ mtc1   $at, $f6
/* 30BC */ sh     $zero, 0x5C($sp)
/* 30C0 */ sh     $zero, 0x60($sp)
/* 30C4 */ sh     $zero, 0x5E($sp)
/* 30C8 */ or     $a0, $zero, $zero
/* 30CC */ addiu  $a1, $zero, 0x1
/* 30D0 */ swc1   $f16, 0x68($sp)
/* 30D4 */ swc1   $f18, 0x6C($sp)
/* 30D8 */ swc1   $f4, 0x70($sp)
/* 30DC */ jalr   $t9
/* 30E0 */ swc1   $f6, 0x64($sp)
/* 30E4 */ bnez   $v0, .L3278
/* 30E8 */ lw     $gp, 0x40($sp)
/* 30EC */ lw     $t0, 0x0($s3)
/* 30F0 */ lw     $t1, 0x28($t0)
/* 30F4 */ beqz   $t1, .L3234
/* 30F8 */ nop
/* 30FC */ lw     $t9, GOT_mathRnd($gp)
/* 3100 */ or     $a0, $zero, $zero
/* 3104 */ addiu  $a1, $zero, 0xA
/* 3108 */ jalr   $t9
/* 310C */ nop
/* 3110 */ bnez   $v0, .L3234
/* 3114 */ lw     $gp, 0x40($sp)
/* 3118 */ lw     $v0, 0x0($s3)
/* 311C */ addiu  $t3, $zero, -0x1
/* 3120 */ addiu  $t4, $zero, 0x6
/* 3124 */ lbu    $t2, 0x70FE($v0)
/* 3128 */ addiu  $t6, $zero, -0x1
/* 312C */ addiu  $t7, $zero, 0x4
/* 3130 */ beqz   $t2, .L31F8
/* 3134 */ nop
/* 3138 */ lw     $s1, GOT_data($gp)
/* 313C */ lw     $a0, 0x28($v0)
/* 3140 */ sw     $zero, 0x18($sp)
/* 3144 */ addiu  $s1, $s1, %lo(data_0)
/* 3148 */ lw     $t9, 0x0($s1)
/* 314C */ sw     $t4, 0x14($sp)
/* 3150 */ sw     $t3, 0x10($sp)
/* 3154 */ lw     $t5, 0x0($t9)
/* 3158 */ addiu  $a1, $zero, 0x1
/* 315C */ addiu  $a2, $sp, 0x5C
/* 3160 */ lw     $t9, 0x4($t5)
/* 3164 */ addiu  $a3, $zero, 0x1
/* 3168 */ jalr   $t9
/* 316C */ nop
/* 3170 */ lw     $t8, 0x0($s3)
/* 3174 */ lw     $t0, 0x0($s1)
/* 3178 */ addiu  $t6, $zero, -0x1
/* 317C */ lw     $a0, 0x28($t8)
/* 3180 */ addiu  $t7, $zero, 0x6
/* 3184 */ sw     $t7, 0x14($sp)
/* 3188 */ sw     $zero, 0x18($sp)
/* 318C */ sw     $t6, 0x10($sp)
/* 3190 */ lw     $t1, 0x0($t0)
/* 3194 */ lw     $gp, 0x40($sp)
/* 3198 */ addiu  $a1, $zero, 0x2
/* 319C */ lw     $t9, 0x4($t1)
/* 31A0 */ addiu  $a2, $sp, 0x5C
/* 31A4 */ addiu  $a3, $zero, 0x1
/* 31A8 */ jalr   $t9
/* 31AC */ nop
/* 31B0 */ lw     $t2, 0x0($s3)
/* 31B4 */ lw     $t5, 0x0($s1)
/* 31B8 */ addiu  $t3, $zero, -0x1
/* 31BC */ lw     $a0, 0x28($t2)
/* 31C0 */ addiu  $t4, $zero, 0x6
/* 31C4 */ sw     $t4, 0x14($sp)
/* 31C8 */ sw     $zero, 0x18($sp)
/* 31CC */ sw     $t3, 0x10($sp)
/* 31D0 */ lw     $t8, 0x0($t5)
/* 31D4 */ lw     $gp, 0x40($sp)
/* 31D8 */ addiu  $a1, $zero, 0x2
/* 31DC */ lw     $t9, 0x4($t8)
/* 31E0 */ addiu  $a2, $sp, 0x5C
/* 31E4 */ addiu  $a3, $zero, 0x1
/* 31E8 */ jalr   $t9
/* 31EC */ nop
/* 31F0 */ b      .L3234
/* 31F4 */ lw     $gp, 0x40($sp)
.L31F8:
/* 31F8 */ lw     $s1, GOT_data($gp)
/* 31FC */ lw     $a0, 0x28($v0)
/* 3200 */ sw     $zero, 0x18($sp)
/* 3204 */ addiu  $s1, $s1, %lo(data_0)
/* 3208 */ lw     $t0, 0x0($s1)
/* 320C */ sw     $t7, 0x14($sp)
/* 3210 */ sw     $t6, 0x10($sp)
/* 3214 */ lw     $t1, 0x0($t0)
/* 3218 */ addiu  $a1, $zero, 0x1
/* 321C */ addiu  $a2, $sp, 0x5C
/* 3220 */ lw     $t9, 0x4($t1)
/* 3224 */ addiu  $a3, $zero, 0x1
/* 3228 */ jalr   $t9
/* 322C */ nop
/* 3230 */ lw     $gp, 0x40($sp)
.L3234:
/* 3234 */ lw     $t9, GOT_newcloudsFlash($gp)
/* 3238 */ or     $a0, $zero, $zero
/* 323C */ or     $a1, $zero, $zero
/* 3240 */ jalr   $t9
/* 3244 */ addiu  $a2, $zero, 0x1
/* 3248 */ lw     $gp, 0x40($sp)
/* 324C */ lw     $t2, 0x0($s3)
/* 3250 */ addiu  $t3, $sp, 0x5C
/* 3254 */ lw     $t9, GOT_envLightFxStart($gp)
/* 3258 */ lw     $a1, 0x28($t2)
/* 325C */ sw     $t3, 0x14($sp)
/* 3260 */ sw     $zero, 0x10($sp)
/* 3264 */ or     $a0, $zero, $zero
/* 3268 */ addiu  $a2, $zero, 0x57
/* 326C */ jalr   $t9
/* 3270 */ or     $a3, $zero, $zero
/* 3274 */ lw     $gp, 0x40($sp)
.L3278:
/* 3278 */ lw     $t4, 0x0($s3)
/* 327C */ lbu    $v0, 0x70F7($t4)
/* 3280 */ andi   $t5, $v0, 0x8
/* 3284 */ beqz   $t5, .L32B0
/* 3288 */ andi   $t6, $v0, 0x10
/* 328C */ lw     $t9, GOT_mathRnd($gp)
/* 3290 */ addiu  $a0, $zero, 0x2BC
/* 3294 */ addiu  $a1, $zero, 0x3E8
/* 3298 */ jalr   $t9
/* 329C */ nop
/* 32A0 */ lw     $t8, 0x0($s3)
/* 32A4 */ lw     $gp, 0x40($sp)
/* 32A8 */ b      .L3304
/* 32AC */ sh     $v0, 0x70F4($t8)
.L32B0:
/* 32B0 */ beqz   $t6, .L32DC
/* 32B4 */ andi   $t0, $v0, 0x20
/* 32B8 */ lw     $t9, GOT_mathRnd($gp)
/* 32BC */ addiu  $a0, $zero, 0xC8
/* 32C0 */ addiu  $a1, $zero, 0x15E
/* 32C4 */ jalr   $t9
/* 32C8 */ nop
/* 32CC */ lw     $t7, 0x0($s3)
/* 32D0 */ lw     $gp, 0x40($sp)
/* 32D4 */ b      .L3304
/* 32D8 */ sh     $v0, 0x70F4($t7)
.L32DC:
/* 32DC */ beql   $t0, $zero, .L3308
/* 32E0 */ lw     $v1, 0x0($s2)
/* 32E4 */ lw     $t9, GOT_mathRnd($gp)
/* 32E8 */ addiu  $a0, $zero, 0x32
/* 32EC */ addiu  $a1, $zero, 0x96
/* 32F0 */ jalr   $t9
/* 32F4 */ nop
/* 32F8 */ lw     $t1, 0x0($s3)
/* 32FC */ lw     $gp, 0x40($sp)
/* 3300 */ sh     $v0, 0x70F4($t1)
.L3304:
/* 3304 */ lw     $v1, 0x0($s2)
.L3308:
/* 3308 */ mtc1   $zero, $f20
/* 330C */ addiu  $at, $zero, 0x4
/* 3310 */ lw     $v0, 0x7094($v1)
/* 3314 */ lwc1   $f10, 0x98($sp)
/* 3318 */ beq    $v0, $at, .L3334
/* 331C */ lui    $at, 0x43C8
/* 3320 */ mtc1   $at, $f8
/* 3324 */ nop
/* 3328 */ c.lt.s $f8, $f10
/* 332C */ nop
/* 3330 */ bc1f   .L3488
.L3334:
/* 3334 */ addiu  $at, $zero, 0x4
/* 3338 */ beq    $v0, $at, .L334C
/* 333C */ lui    $at, 0x4000
/* 3340 */ mtc1   $at, $f16
/* 3344 */ nop
/* 3348 */ swc1   $f16, 0x94($sp)
.L334C:
/* 334C */ lw     $t9, 0x9C($sp)
/* 3350 */ ori    $t3, $zero, 0xFFFF
/* 3354 */ lh     $t2, 0x0($t9)
/* 3358 */ lw     $t9, GOT_sinCosF_B($gp)
/* 335C */ subu   $a0, $t3, $t2
/* 3360 */ sll    $t4, $a0, 16
/* 3364 */ jalr   $t9
/* 3368 */ sra    $a0, $t4, 16
/* 336C */ lui    $at, 0x4100
/* 3370 */ mtc1   $at, $f4
/* 3374 */ lwc1   $f18, 0x94($sp)
/* 3378 */ lw     $t7, 0x74($sp)
/* 337C */ lw     $gp, 0x40($sp)
/* 3380 */ mul.s  $f12, $f18, $f4
/* 3384 */ ori    $t9, $zero, 0xFFFF
/* 3388 */ neg.s  $f2, $f12
/* 338C */ mul.s  $f6, $f0, $f2
/* 3390 */ trunc.w.s $f8, $f6
/* 3394 */ mfc1   $t6, $f8
/* 3398 */ nop
/* 339C */ sh     $t6, 0xC($t7)
/* 33A0 */ lw     $t0, 0x9C($sp)
/* 33A4 */ lh     $t1, 0x0($t0)
/* 33A8 */ swc1   $f12, 0x4C($sp)
/* 33AC */ swc1   $f2, 0x50($sp)
/* 33B0 */ subu   $a0, $t9, $t1
/* 33B4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 33B8 */ sll    $t3, $a0, 16
/* 33BC */ sra    $a0, $t3, 16
/* 33C0 */ jalr   $t9
/* 33C4 */ nop
/* 33C8 */ lwc1   $f2, 0x50($sp)
/* 33CC */ neg.s  $f10, $f0
/* 33D0 */ lw     $t8, 0x74($sp)
/* 33D4 */ mul.s  $f16, $f10, $f2
/* 33D8 */ lw     $gp, 0x40($sp)
/* 33DC */ ori    $t0, $zero, 0xFFFF
/* 33E0 */ trunc.w.s $f18, $f16
/* 33E4 */ mfc1   $t5, $f18
/* 33E8 */ nop
/* 33EC */ sh     $t5, 0xE($t8)
/* 33F0 */ lw     $t6, 0x9C($sp)
/* 33F4 */ lh     $t7, 0x0($t6)
/* 33F8 */ subu   $a0, $t0, $t7
/* 33FC */ sll    $t9, $a0, 16
/* 3400 */ sra    $a0, $t9, 16
/* 3404 */ lw     $t9, GOT_sinCosF_B($gp)
/* 3408 */ jalr   $t9
/* 340C */ nop
/* 3410 */ lwc1   $f4, 0x4C($sp)
/* 3414 */ lw     $t4, 0x74($sp)
/* 3418 */ lw     $gp, 0x40($sp)
/* 341C */ mul.s  $f6, $f0, $f4
/* 3420 */ ori    $t6, $zero, 0xFFFF
/* 3424 */ trunc.w.s $f8, $f6
/* 3428 */ mfc1   $t2, $f8
/* 342C */ nop
/* 3430 */ sh     $t2, 0x10($t4)
/* 3434 */ lw     $t5, 0x9C($sp)
/* 3438 */ lw     $t9, GOT_sinCosF_A($gp)
/* 343C */ lh     $t8, 0x0($t5)
/* 3440 */ subu   $a0, $t6, $t8
/* 3444 */ sll    $t0, $a0, 16
/* 3448 */ jalr   $t9
/* 344C */ sra    $a0, $t0, 16
/* 3450 */ lwc1   $f16, 0x4C($sp)
/* 3454 */ neg.s  $f10, $f0
/* 3458 */ lw     $t3, 0x74($sp)
/* 345C */ mul.s  $f18, $f10, $f16
/* 3460 */ lw     $gp, 0x40($sp)
/* 3464 */ trunc.w.s $f4, $f18
/* 3468 */ mfc1   $t1, $f4
/* 346C */ nop
/* 3470 */ sh     $t1, 0x12($t3)
/* 3474 */ lw     $t2, 0x0($s2)
/* 3478 */ sb     $zero, 0x87($sp)
/* 347C */ sb     $zero, 0x70FC($t2)
/* 3480 */ b      .L35C4
/* 3484 */ lw     $v1, 0x0($s2)
.L3488:
/* 3488 */ beqz   $v0, .L349C
/* 348C */ lw     $t5, 0x9C($sp)
/* 3490 */ lbu    $t4, 0x70FC($v1)
/* 3494 */ beql   $t4, $zero, .L35C8
/* 3498 */ lw     $t0, 0x709C($v1)
.L349C:
/* 349C */ lh     $t6, 0x0($t5)
/* 34A0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 34A4 */ ori    $t8, $zero, 0xFFFF
/* 34A8 */ subu   $a0, $t8, $t6
/* 34AC */ sll    $t0, $a0, 16
/* 34B0 */ jalr   $t9
/* 34B4 */ sra    $a0, $t0, 16
/* 34B8 */ lui    $at, 0xC180
/* 34BC */ mtc1   $at, $f6
/* 34C0 */ lw     $t3, 0x74($sp)
/* 34C4 */ lw     $gp, 0x40($sp)
/* 34C8 */ mul.s  $f8, $f0, $f6
/* 34CC */ ori    $t5, $zero, 0xFFFF
/* 34D0 */ trunc.w.s $f10, $f8
/* 34D4 */ mfc1   $t1, $f10
/* 34D8 */ nop
/* 34DC */ sh     $t1, 0xC($t3)
/* 34E0 */ lw     $t2, 0x9C($sp)
/* 34E4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 34E8 */ lh     $t4, 0x0($t2)
/* 34EC */ subu   $a0, $t5, $t4
/* 34F0 */ sll    $t8, $a0, 16
/* 34F4 */ jalr   $t9
/* 34F8 */ sra    $a0, $t8, 16
/* 34FC */ lui    $at, 0xC180
/* 3500 */ mtc1   $at, $f18
/* 3504 */ neg.s  $f16, $f0
/* 3508 */ lw     $t9, 0x74($sp)
/* 350C */ mul.s  $f4, $f16, $f18
/* 3510 */ lw     $gp, 0x40($sp)
/* 3514 */ ori    $t2, $zero, 0xFFFF
/* 3518 */ trunc.w.s $f6, $f4
/* 351C */ mfc1   $t7, $f6
/* 3520 */ nop
/* 3524 */ sh     $t7, 0xE($t9)
/* 3528 */ lw     $t1, 0x9C($sp)
/* 352C */ lw     $t9, GOT_sinCosF_B($gp)
/* 3530 */ lh     $t3, 0x0($t1)
/* 3534 */ subu   $a0, $t2, $t3
/* 3538 */ sll    $t5, $a0, 16
/* 353C */ jalr   $t9
/* 3540 */ sra    $a0, $t5, 16
/* 3544 */ lui    $at, 0x4180
/* 3548 */ mtc1   $at, $f8
/* 354C */ lw     $t0, 0x74($sp)
/* 3550 */ lw     $gp, 0x40($sp)
/* 3554 */ mul.s  $f10, $f0, $f8
/* 3558 */ ori    $t1, $zero, 0xFFFF
/* 355C */ trunc.w.s $f16, $f10
/* 3560 */ mfc1   $t6, $f16
/* 3564 */ nop
/* 3568 */ sh     $t6, 0x10($t0)
/* 356C */ lw     $t7, 0x9C($sp)
/* 3570 */ lh     $t9, 0x0($t7)
/* 3574 */ subu   $a0, $t1, $t9
/* 3578 */ lw     $t9, GOT_sinCosF_A($gp)
/* 357C */ sll    $t2, $a0, 16
/* 3580 */ sra    $a0, $t2, 16
/* 3584 */ jalr   $t9
/* 3588 */ nop
/* 358C */ lui    $at, 0x4180
/* 3590 */ mtc1   $at, $f4
/* 3594 */ neg.s  $f18, $f0
/* 3598 */ lw     $t8, 0x74($sp)
/* 359C */ mul.s  $f6, $f18, $f4
/* 35A0 */ lw     $gp, 0x40($sp)
/* 35A4 */ trunc.w.s $f8, $f6
/* 35A8 */ mfc1   $t4, $f8
/* 35AC */ nop
/* 35B0 */ sh     $t4, 0x12($t8)
/* 35B4 */ lw     $t6, 0x0($s2)
/* 35B8 */ sb     $zero, 0x87($sp)
/* 35BC */ sb     $zero, 0x70FC($t6)
/* 35C0 */ lw     $v1, 0x0($s2)
.L35C4:
/* 35C4 */ lw     $t0, 0x709C($v1)
.L35C8:
/* 35C8 */ or     $s3, $zero, $zero
/* 35CC */ addiu  $s1, $zero, 0x3FF
/* 35D0 */ blezl  $t0, .L3828
/* 35D4 */ lw     $ra, 0x44($sp)
/* 35D8 */ lw     $v0, 0x7094($v1)
.L35DC:
/* 35DC */ addiu  $at, $zero, 0x4
/* 35E0 */ bnez   $v0, .L362C
/* 35E4 */ nop
/* 35E8 */ lb     $v0, 0x1C($s0)
/* 35EC */ lw     $t7, 0x14($s0)
/* 35F0 */ subu   $t9, $s1, $v0
/* 35F4 */ addu   $t1, $t7, $v0
/* 35F8 */ slt    $at, $t9, $t1
/* 35FC */ beqz   $at, .L3780
/* 3600 */ sw     $t1, 0x14($s0)
/* 3604 */ lw     $t9, GOT_mathRnd($gp)
/* 3608 */ or     $a0, $zero, $zero
/* 360C */ addiu  $a1, $zero, 0x14
/* 3610 */ jalr   $t9
/* 3614 */ nop
/* 3618 */ lw     $gp, 0x40($sp)
/* 361C */ sw     $v0, 0x14($s0)
/* 3620 */ swc1   $f20, 0xC($s0)
/* 3624 */ b      .L3780
/* 3628 */ swc1   $f20, 0x10($s0)
.L362C:
/* 362C */ bnel   $v0, $at, .L3680
/* 3630 */ addiu  $at, $zero, 0x2
/* 3634 */ lb     $v0, 0x1C($s0)
/* 3638 */ lw     $t3, 0x14($s0)
/* 363C */ addu   $v1, $v0, $v0
/* 3640 */ subu   $t4, $s1, $v1
/* 3644 */ addu   $t5, $t3, $v1
/* 3648 */ slt    $at, $t4, $t5
/* 364C */ beqz   $at, .L3780
/* 3650 */ sw     $t5, 0x14($s0)
/* 3654 */ lw     $t9, GOT_mathRnd($gp)
/* 3658 */ or     $a0, $zero, $zero
/* 365C */ addiu  $a1, $zero, 0x14
/* 3660 */ jalr   $t9
/* 3664 */ nop
/* 3668 */ lw     $gp, 0x40($sp)
/* 366C */ sw     $v0, 0x14($s0)
/* 3670 */ swc1   $f20, 0xC($s0)
/* 3674 */ b      .L3780
/* 3678 */ swc1   $f20, 0x10($s0)
/* 367C */ addiu  $at, $zero, 0x2
.L3680:
/* 3680 */ bnel   $v0, $at, .L3700
/* 3684 */ addiu  $at, $zero, 0x1
/* 3688 */ lb     $v0, 0x1C($s0)
/* 368C */ lw     $t6, 0x14($s0)
/* 3690 */ subu   $t7, $s1, $v0
/* 3694 */ addu   $v1, $t6, $v0
/* 3698 */ slt    $at, $t7, $v1
/* 369C */ beqz   $at, .L36CC
/* 36A0 */ sw     $v1, 0x14($s0)
/* 36A4 */ lw     $t9, GOT_mathRnd($gp)
/* 36A8 */ or     $a0, $zero, $zero
/* 36AC */ addiu  $a1, $zero, 0x14
/* 36B0 */ jalr   $t9
/* 36B4 */ nop
/* 36B8 */ lw     $gp, 0x40($sp)
/* 36BC */ sw     $v0, 0x14($s0)
/* 36C0 */ swc1   $f20, 0xC($s0)
/* 36C4 */ b      .L3780
/* 36C8 */ swc1   $f20, 0x10($s0)
.L36CC:
/* 36CC */ bgezl  $v1, .L3784
/* 36D0 */ lw     $t3, 0x0($s2)
/* 36D4 */ lw     $t9, GOT_mathRnd($gp)
/* 36D8 */ addiu  $a0, $zero, 0x3EB
/* 36DC */ addiu  $a1, $zero, 0x3FD
/* 36E0 */ jalr   $t9
/* 36E4 */ nop
/* 36E8 */ lw     $gp, 0x40($sp)
/* 36EC */ sw     $v0, 0x14($s0)
/* 36F0 */ swc1   $f20, 0xC($s0)
/* 36F4 */ b      .L3780
/* 36F8 */ swc1   $f20, 0x10($s0)
/* 36FC */ addiu  $at, $zero, 0x1
.L3700:
/* 3700 */ bnel   $v0, $at, .L3784
/* 3704 */ lw     $t3, 0x0($s2)
/* 3708 */ lb     $v0, 0x1C($s0)
/* 370C */ lw     $t1, 0x14($s0)
/* 3710 */ subu   $t2, $s1, $v0
/* 3714 */ addu   $t9, $t1, $v0
/* 3718 */ slt    $at, $t2, $t9
/* 371C */ sw     $t9, 0x14($s0)
/* 3720 */ beqz   $at, .L3750
/* 3724 */ or     $v1, $t9, $zero
/* 3728 */ lw     $t9, GOT_mathRnd($gp)
/* 372C */ or     $a0, $zero, $zero
/* 3730 */ addiu  $a1, $zero, 0x14
/* 3734 */ jalr   $t9
/* 3738 */ nop
/* 373C */ lw     $gp, 0x40($sp)
/* 3740 */ sw     $v0, 0x14($s0)
/* 3744 */ swc1   $f20, 0xC($s0)
/* 3748 */ b      .L3780
/* 374C */ swc1   $f20, 0x10($s0)
.L3750:
/* 3750 */ slt    $at, $v0, $v1
/* 3754 */ bnel   $at, $zero, .L3784
/* 3758 */ lw     $t3, 0x0($s2)
/* 375C */ lw     $t9, GOT_mathRnd($gp)
/* 3760 */ addiu  $a0, $zero, 0x3EB
/* 3764 */ addiu  $a1, $zero, 0x3FD
/* 3768 */ jalr   $t9
/* 376C */ nop
/* 3770 */ lw     $gp, 0x40($sp)
/* 3774 */ sw     $v0, 0x14($s0)
/* 3778 */ swc1   $f20, 0xC($s0)
/* 377C */ swc1   $f20, 0x10($s0)
.L3780:
/* 3780 */ lw     $t3, 0x0($s2)
.L3784:
/* 3784 */ lwc1   $f10, 0xC($s0)
/* 3788 */ lwc1   $f4, 0x10($s0)
/* 378C */ lwc1   $f16, 0x70CC($t3)
/* 3790 */ add.s  $f18, $f10, $f16
/* 3794 */ swc1   $f18, 0xC($s0)
/* 3798 */ lw     $t5, 0x0($s2)
/* 379C */ lwc1   $f6, 0x70D0($t5)
/* 37A0 */ add.s  $f8, $f4, $f6
/* 37A4 */ swc1   $f8, 0x10($s0)
/* 37A8 */ lw     $t4, 0x0($s2)
/* 37AC */ lbu    $t6, 0x87($sp)
/* 37B0 */ lw     $t8, 0x7094($t4)
/* 37B4 */ bnel   $t8, $zero, .L380C
/* 37B8 */ lw     $v1, 0x0($s2)
/* 37BC */ beql   $t6, $zero, .L380C
/* 37C0 */ lw     $v1, 0x0($s2)
/* 37C4 */ lb     $v0, 0x1D($s0)
/* 37C8 */ lw     $t0, 0x18($s0)
/* 37CC */ subu   $t1, $s1, $v0
/* 37D0 */ addu   $t7, $t0, $v0
/* 37D4 */ blez   $v0, .L37F0
/* 37D8 */ sw     $t7, 0x18($s0)
/* 37DC */ slt    $at, $t1, $t7
/* 37E0 */ beqz   $at, .L3808
/* 37E4 */ or     $t9, $t7, $zero
/* 37E8 */ b      .L3808
/* 37EC */ sw     $zero, 0x18($s0)
.L37F0:
/* 37F0 */ lw     $t2, 0x18($s0)
/* 37F4 */ negu   $t3, $v0
/* 37F8 */ slt    $at, $t2, $t3
/* 37FC */ beql   $at, $zero, .L380C
/* 3800 */ lw     $v1, 0x0($s2)
/* 3804 */ sw     $s1, 0x18($s0)
.L3808:
/* 3808 */ lw     $v1, 0x0($s2)
.L380C:
/* 380C */ addiu  $s3, $s3, 0x1
/* 3810 */ addiu  $s0, $s0, 0x20
/* 3814 */ lw     $t5, 0x709C($v1)
/* 3818 */ slt    $at, $s3, $t5
/* 381C */ bnel   $at, $zero, .L35DC
/* 3820 */ lw     $v0, 0x7094($v1)
.L3824:
/* 3824 */ lw     $ra, 0x44($sp)
.L3828:
/* 3828 */ ldc1   $f20, 0x28($sp)
/* 382C */ lw     $s0, 0x30($sp)
/* 3830 */ lw     $s1, 0x34($sp)
/* 3834 */ lw     $s2, 0x38($sp)
/* 3838 */ lw     $s3, 0x3C($sp)
/* 383C */ jr     $ra
/* 3840 */ addiu  $sp, $sp, 0xB0

# Draws the flakes of one cloud.
glabel newcloudsDrawOne
/* 3844 */ lui    $gp, 0x0
/* 3848 */ ori    $gp, $gp, 0x0
/* 384C */ nop
/* 3850 */ addiu  $sp, $sp, -0x198
/* 3854 */ sw     $s1, 0x2C($sp)
/* 3858 */ sw     $s0, 0x28($sp)
/* 385C */ mtc1   $zero, $f14
/* 3860 */ or     $s0, $a1, $zero
/* 3864 */ or     $s1, $a0, $zero
/* 3868 */ sw     $ra, 0x34($sp)
/* 386C */ sw     $gp, 0x30($sp)
/* 3870 */ lw     $t7, GOT_data($gp)
/* 3874 */ sw     $zero, 0x16C($sp)
/* 3878 */ addiu  $t6, $sp, 0x98
/* 387C */ addiu  $t7, $t7, %lo(data_F4)
/* 3880 */ lw     $at, 0x0($t7)
/* 3884 */ lw     $t9, 0x4($t7)
/* 3888 */ addiu  $a0, $zero, -0x1
/* 388C */ sw     $at, 0x0($t6)
/* 3890 */ lw     $at, 0x8($t7)
/* 3894 */ sw     $t9, 0x4($t6)
/* 3898 */ sw     $at, 0x8($t6)
/* 389C */ lw     $t9, GOT_func_80000824($gp)
/* 38A0 */ lui    $at, 0x3F80
/* 38A4 */ mtc1   $at, $f0
/* 38A8 */ swc1   $f14, 0x84($sp)
/* 38AC */ jalr   $t9
/* 38B0 */ swc1   $f0, 0x80($sp)
/* 38B4 */ addiu  $t1, $zero, 0x1
/* 38B8 */ mtc1   $zero, $f14
/* 38BC */ lw     $gp, 0x30($sp)
/* 38C0 */ beq    $v0, $t1, .L4498
/* 38C4 */ lwc1   $f0, 0x80($sp)
/* 38C8 */ lw     $t0, GOT_bss($gp)
/* 38CC */ lw     $v1, GOT_bss($gp)
/* 38D0 */ addiu  $t0, $t0, %lo(bss_A8)
/* 38D4 */ addiu  $v1, $v1, %lo(bss_C8)
/* 38D8 */ lw     $v0, 0x0($t0)
.L38DC:
/* 38DC */ beql   $v0, $zero, .L38F4
/* 38E0 */ addiu  $t0, $t0, 0x4
/* 38E4 */ lw     $t8, 0x7090($v0)
/* 38E8 */ beq    $s0, $t8, .L3900
/* 38EC */ nop
/* 38F0 */ addiu  $t0, $t0, 0x4
.L38F4:
/* 38F4 */ bnel   $t0, $v1, .L38DC
/* 38F8 */ lw     $v0, 0x0($t0)
/* 38FC */ lw     $v0, 0x0($t0)
.L3900:
/* 3900 */ beql   $v0, $zero, .L449C
/* 3904 */ lw     $ra, 0x34($sp)
/* 3908 */ lw     $t6, GOT_bss($gp)
/* 390C */ addiu  $t6, $t6, %lo(bss_C8)
/* 3910 */ beql   $t0, $t6, .L449C
/* 3914 */ lw     $ra, 0x34($sp)
/* 3918 */ lw     $t7, 0x7090($v0)
/* 391C */ bnel   $s0, $t7, .L449C
/* 3920 */ lw     $ra, 0x34($sp)
/* 3924 */ lw     $a0, 0x7094($v0)
/* 3928 */ or     $s0, $v0, $zero
/* 392C */ beqz   $a0, .L3944
/* 3930 */ nop
/* 3934 */ beq    $t1, $a0, .L3944
/* 3938 */ addiu  $at, $zero, 0x4
/* 393C */ bne    $a0, $at, .L395C
/* 3940 */ addiu  $t5, $zero, 0x2
.L3944:
/* 3944 */ lw     $t9, GOT_data($gp)
/* 3948 */ lw     $at, GOT_data($gp)
/* 394C */ lw     $t9, %lo(data_100)($t9)
/* 3950 */ addiu  $t8, $t9, 0x32
/* 3954 */ b      .L3978
/* 3958 */ sw     $t8, %lo(data_100)($at)
.L395C:
/* 395C */ bne    $t5, $a0, .L3978
/* 3960 */ nop
/* 3964 */ lw     $t6, GOT_data($gp)
/* 3968 */ lw     $at, GOT_data($gp)
/* 396C */ lw     $t6, %lo(data_100)($t6)
/* 3970 */ addiu  $t7, $t6, 0x96
/* 3974 */ sw     $t7, %lo(data_100)($at)
.L3978:
/* 3978 */ bne    $t1, $a0, .L3988
/* 397C */ lui    $at, 0x4120
/* 3980 */ mtc1   $at, $f0
/* 3984 */ nop
.L3988:
/* 3988 */ lw     $t9, GOT_data($gp)
/* 398C */ lui    $at, 0x1
/* 3990 */ lw     $t9, %lo(data_100)($t9)
/* 3994 */ slt    $at, $t9, $at
/* 3998 */ bnel   $at, $zero, .L39AC
/* 399C */ lw     $t8, 0x70A8($s0)
/* 39A0 */ lw     $at, GOT_data($gp)
/* 39A4 */ sw     $zero, %lo(data_100)($at)
/* 39A8 */ lw     $t8, 0x70A8($s0)
.L39AC:
/* 39AC */ addiu  $v0, $sp, 0xA4
/* 39B0 */ addiu  $v1, $sp, 0xE4
/* 39B4 */ xori   $t6, $t8, 0x1
/* 39B8 */ sll    $t9, $t6, 2
/* 39BC */ sw     $t6, 0x70A8($s0)
/* 39C0 */ addu   $t8, $s0, $t9
/* 39C4 */ lw     $t6, 0x20($t8)
/* 39C8 */ sw     $t6, 0x170($sp)
.L39CC:
/* 39CC */ addiu  $v0, $v0, 0x4
/* 39D0 */ sltu   $at, $v0, $v1
/* 39D4 */ bnez   $at, .L39CC
/* 39D8 */ swc1   $f14, -0x4($v0)
/* 39DC */ lui    $at, 0x3E00
/* 39E0 */ mtc1   $at, $f4
/* 39E4 */ lw     $t9, GOT_mtxfFromScale($gp)
/* 39E8 */ addiu  $a0, $sp, 0x124
/* 39EC */ mul.s  $f0, $f0, $f4
/* 39F0 */ sw     $t0, 0x44($sp)
/* 39F4 */ mfc1   $a1, $f0
/* 39F8 */ mfc1   $a2, $f0
/* 39FC */ mfc1   $a3, $f0
/* 3A00 */ jalr   $t9
/* 3A04 */ nop
/* 3A08 */ lw     $gp, 0x30($sp)
/* 3A0C */ addiu  $a0, $sp, 0xA4
/* 3A10 */ addiu  $a1, $zero, 0x40
/* 3A14 */ lw     $t9, GOT_bzero($gp)
/* 3A18 */ jalr   $t9
/* 3A1C */ nop
/* 3A20 */ lui    $at, 0x3F80
/* 3A24 */ mtc1   $at, $f0
/* 3A28 */ lw     $gp, 0x30($sp)
/* 3A2C */ lw     $t0, 0x44($sp)
/* 3A30 */ swc1   $f0, 0xA4($sp)
/* 3A34 */ swc1   $f0, 0xB8($sp)
/* 3A38 */ swc1   $f0, 0xCC($sp)
/* 3A3C */ swc1   $f0, 0xE0($sp)
/* 3A40 */ lbu    $t7, 0x70FD($s0)
/* 3A44 */ beql   $t7, $zero, .L3AC0
/* 3A48 */ lw     $t9, 0x7094($s0)
/* 3A4C */ lw     $t9, GOT_sinCosF_B($gp)
/* 3A50 */ lw     $a0, GOT_data($gp)
/* 3A54 */ sw     $t0, 0x44($sp)
/* 3A58 */ jalr   $t9
/* 3A5C */ lh     $a0, %lo(data_100+2)($a0)
/* 3A60 */ lw     $gp, 0x30($sp)
/* 3A64 */ swc1   $f0, 0xA4($sp)
/* 3A68 */ lw     $t9, GOT_sinCosF_A($gp)
/* 3A6C */ lw     $a0, GOT_data($gp)
/* 3A70 */ jalr   $t9
/* 3A74 */ lh     $a0, %lo(data_100+2)($a0)
/* 3A78 */ lw     $gp, 0x30($sp)
/* 3A7C */ swc1   $f0, 0xAC($sp)
/* 3A80 */ lw     $t9, GOT_sinCosF_A($gp)
/* 3A84 */ lw     $a0, GOT_data($gp)
/* 3A88 */ jalr   $t9
/* 3A8C */ lh     $a0, %lo(data_100+2)($a0)
/* 3A90 */ lw     $gp, 0x30($sp)
/* 3A94 */ neg.s  $f6, $f0
/* 3A98 */ lw     $t9, GOT_sinCosF_B($gp)
/* 3A9C */ lw     $a0, GOT_data($gp)
/* 3AA0 */ swc1   $f6, 0xC4($sp)
/* 3AA4 */ jalr   $t9
/* 3AA8 */ lh     $a0, %lo(data_100+2)($a0)
/* 3AAC */ lw     $gp, 0x30($sp)
/* 3AB0 */ lw     $t0, 0x44($sp)
/* 3AB4 */ b      .L3B48
/* 3AB8 */ swc1   $f0, 0xCC($sp)
/* 3ABC */ lw     $t9, 0x7094($s0)
.L3AC0:
/* 3AC0 */ addiu  $at, $zero, 0x4
/* 3AC4 */ bne    $t9, $at, .L3B48
/* 3AC8 */ nop
/* 3ACC */ lbu    $t8, 0x70F6($s0)
/* 3AD0 */ andi   $t6, $t8, 0x80
/* 3AD4 */ beqz   $t6, .L3B48
/* 3AD8 */ nop
/* 3ADC */ lw     $t9, GOT_sinCosF_B($gp)
/* 3AE0 */ addiu  $a0, $zero, -0x1770
/* 3AE4 */ sw     $t0, 0x44($sp)
/* 3AE8 */ jalr   $t9
/* 3AEC */ nop
/* 3AF0 */ lw     $gp, 0x30($sp)
/* 3AF4 */ swc1   $f0, 0xA4($sp)
/* 3AF8 */ addiu  $a0, $zero, -0x1770
/* 3AFC */ lw     $t9, GOT_sinCosF_A($gp)
/* 3B00 */ jalr   $t9
/* 3B04 */ nop
/* 3B08 */ lw     $gp, 0x30($sp)
/* 3B0C */ neg.s  $f8, $f0
/* 3B10 */ addiu  $a0, $zero, -0x1770
/* 3B14 */ lw     $t9, GOT_sinCosF_A($gp)
/* 3B18 */ swc1   $f8, 0xA8($sp)
/* 3B1C */ jalr   $t9
/* 3B20 */ nop
/* 3B24 */ lw     $gp, 0x30($sp)
/* 3B28 */ swc1   $f0, 0xB4($sp)
/* 3B2C */ addiu  $a0, $zero, -0x1770
/* 3B30 */ lw     $t9, GOT_sinCosF_B($gp)
/* 3B34 */ jalr   $t9
/* 3B38 */ nop
/* 3B3C */ lw     $gp, 0x30($sp)
/* 3B40 */ lw     $t0, 0x44($sp)
/* 3B44 */ swc1   $f0, 0xB8($sp)
.L3B48:
/* 3B48 */ lw     $at, GOT_D_80092A70($gp)
/* 3B4C */ lwc1   $f10, 0x70B8($s0)
/* 3B50 */ lw     $t9, GOT_mtxfMulAffine($gp)
/* 3B54 */ lwc1   $f16, 0x0($at)
/* 3B58 */ lw     $at, GOT_D_80092A74($gp)
/* 3B5C */ addiu  $a0, $sp, 0x124
/* 3B60 */ sub.s  $f18, $f10, $f16
/* 3B64 */ lwc1   $f8, 0x0($at)
/* 3B68 */ addiu  $a1, $sp, 0xA4
/* 3B6C */ addiu  $a2, $sp, 0xE4
/* 3B70 */ swc1   $f18, 0xD4($sp)
/* 3B74 */ lwc1   $f4, 0x70BC($s0)
/* 3B78 */ swc1   $f4, 0xD8($sp)
/* 3B7C */ lwc1   $f6, 0x70C0($s0)
/* 3B80 */ sw     $t0, 0x44($sp)
/* 3B84 */ sub.s  $f10, $f6, $f8
/* 3B88 */ jalr   $t9
/* 3B8C */ swc1   $f10, 0xDC($sp)
/* 3B90 */ lw     $gp, 0x30($sp)
/* 3B94 */ addiu  $a0, $sp, 0xE4
/* 3B98 */ lw     $a1, 0x170($sp)
/* 3B9C */ lw     $t9, GOT_mtxfToMtxAffine($gp)
/* 3BA0 */ jalr   $t9
/* 3BA4 */ nop
/* 3BA8 */ lw     $gp, 0x30($sp)
/* 3BAC */ lw     $t0, 0x44($sp)
/* 3BB0 */ addiu  $t5, $zero, 0x2
/* 3BB4 */ lw     $v1, 0x0($s1)
/* 3BB8 */ lui    $t9, 0xDA38
/* 3BBC */ ori    $t9, $t9, 0x3
/* 3BC0 */ addiu  $t7, $v1, 0x8
/* 3BC4 */ sw     $t7, 0x0($s1)
/* 3BC8 */ sw     $t9, 0x0($v1)
/* 3BCC */ lw     $t8, 0x170($sp)
/* 3BD0 */ lui    $at, 0x8000
/* 3BD4 */ or     $a2, $zero, $zero
/* 3BD8 */ addu   $t6, $t8, $at
/* 3BDC */ sw     $t6, 0x4($v1)
/* 3BE0 */ lw     $a0, 0x7094($s0)
/* 3BE4 */ or     $a3, $t5, $zero
/* 3BE8 */ beqz   $a0, .L3BF8
/* 3BEC */ addiu  $at, $zero, 0x1
/* 3BF0 */ bne    $a0, $at, .L3C08
/* 3BF4 */ nop
.L3BF8:
/* 3BF8 */ lw     $t7, GOT_bss($gp)
/* 3BFC */ lw     $t7, %lo(bss_D0)($t7)
/* 3C00 */ b      .L3C34
/* 3C04 */ sw     $t7, 0x16C($sp)
.L3C08:
/* 3C08 */ bne    $t5, $a0, .L3C20
/* 3C0C */ addiu  $at, $zero, 0x4
/* 3C10 */ lw     $t9, GOT_bss($gp)
/* 3C14 */ lw     $t9, %lo(bss_D4)($t9)
/* 3C18 */ b      .L3C34
/* 3C1C */ sw     $t9, 0x16C($sp)
.L3C20:
/* 3C20 */ bne    $a0, $at, .L3C34
/* 3C24 */ nop
/* 3C28 */ lw     $t8, GOT_bss($gp)
/* 3C2C */ lw     $t8, %lo(bss_CC)($t8)
/* 3C30 */ sw     $t8, 0x16C($sp)
.L3C34:
/* 3C34 */ lw     $t9, GOT_texSetup($gp)
/* 3C38 */ or     $a0, $s1, $zero
/* 3C3C */ lw     $a1, 0x16C($sp)
/* 3C40 */ sw     $zero, 0x10($sp)
/* 3C44 */ sw     $zero, 0x14($sp)
/* 3C48 */ sw     $zero, 0x18($sp)
/* 3C4C */ jalr   $t9
/* 3C50 */ sw     $t0, 0x44($sp)
/* 3C54 */ lw     $gp, 0x30($sp)
/* 3C58 */ lw     $v0, 0x0($s1)
/* 3C5C */ lui    $t7, 0x1
/* 3C60 */ ori    $t7, $t7, 0x1
/* 3C64 */ lui    $t6, 0xD900
/* 3C68 */ sw     $t6, 0x0($v0)
/* 3C6C */ sw     $t7, 0x4($v0)
/* 3C70 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 3C74 */ or     $a0, $s1, $zero
/* 3C78 */ jalr   $t9
/* 3C7C */ nop
/* 3C80 */ lw     $a0, 0x7094($s0)
/* 3C84 */ addiu  $at, $zero, 0x4
/* 3C88 */ lw     $gp, 0x30($sp)
/* 3C8C */ lw     $t0, 0x44($sp)
/* 3C90 */ bne    $a0, $at, .L3CFC
/* 3C94 */ addiu  $t5, $zero, 0x2
/* 3C98 */ lw     $v0, 0x0($s1)
/* 3C9C */ lui    $t9, 0xFC11
/* 3CA0 */ lui    $t8, 0xFF2F
/* 3CA4 */ ori    $t8, $t8, 0xFFFF
/* 3CA8 */ ori    $t9, $t9, 0x9623
/* 3CAC */ sw     $t9, 0x0($v0)
/* 3CB0 */ sw     $t8, 0x4($v0)
/* 3CB4 */ lw     $t9, GOT_dlSetCombine($gp)
/* 3CB8 */ or     $a0, $s1, $zero
/* 3CBC */ sw     $t0, 0x44($sp)
/* 3CC0 */ jalr   $t9
/* 3CC4 */ nop
/* 3CC8 */ lw     $gp, 0x30($sp)
/* 3CCC */ addiu  $t6, $zero, 0xFF
/* 3CD0 */ sw     $t6, 0x10($sp)
/* 3CD4 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 3CD8 */ or     $a0, $s1, $zero
/* 3CDC */ addiu  $a1, $zero, 0x7D
/* 3CE0 */ addiu  $a2, $zero, 0x7D
/* 3CE4 */ jalr   $t9
/* 3CE8 */ addiu  $a3, $zero, 0x9B
/* 3CEC */ lw     $gp, 0x30($sp)
/* 3CF0 */ lw     $t0, 0x44($sp)
/* 3CF4 */ b      .L3D60
/* 3CF8 */ lw     $a0, 0x7094($s0)
.L3CFC:
/* 3CFC */ beq    $t5, $a0, .L3D60
/* 3D00 */ lui    $t7, 0xFC11
/* 3D04 */ lw     $v0, 0x0($s1)
/* 3D08 */ lui    $t9, 0xFF2F
/* 3D0C */ ori    $t9, $t9, 0xFFFF
/* 3D10 */ ori    $t7, $t7, 0x9623
/* 3D14 */ sw     $t7, 0x0($v0)
/* 3D18 */ sw     $t9, 0x4($v0)
/* 3D1C */ lw     $t9, GOT_dlSetCombine($gp)
/* 3D20 */ or     $a0, $s1, $zero
/* 3D24 */ sw     $t0, 0x44($sp)
/* 3D28 */ jalr   $t9
/* 3D2C */ nop
/* 3D30 */ lw     $gp, 0x30($sp)
/* 3D34 */ addiu  $t8, $zero, 0xFF
/* 3D38 */ sw     $t8, 0x10($sp)
/* 3D3C */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 3D40 */ or     $a0, $s1, $zero
/* 3D44 */ addiu  $a1, $zero, 0x7D
/* 3D48 */ addiu  $a2, $zero, 0x7D
/* 3D4C */ jalr   $t9
/* 3D50 */ addiu  $a3, $zero, 0x9B
/* 3D54 */ lw     $gp, 0x30($sp)
/* 3D58 */ lw     $t0, 0x44($sp)
/* 3D5C */ lw     $a0, 0x7094($s0)
.L3D60:
/* 3D60 */ bnel   $a0, $zero, .L3EA4
/* 3D64 */ lbu    $t7, 0x70F9($s0)
/* 3D68 */ lw     $t6, GOT_gDLL_newday($gp)
/* 3D6C */ sw     $t0, 0x44($sp)
/* 3D70 */ addiu  $a0, $sp, 0x84
/* 3D74 */ lw     $t6, 0x0($t6)
/* 3D78 */ lw     $t7, 0x0($t6)
/* 3D7C */ lw     $t9, 0x24($t7)  # gDLL_newday[8]
/* 3D80 */ jalr   $t9
/* 3D84 */ nop
/* 3D88 */ mtc1   $zero, $f14
/* 3D8C */ lw     $gp, 0x30($sp)
/* 3D90 */ beqz   $v0, .L3DD0
/* 3D94 */ lw     $t0, 0x44($sp)
/* 3D98 */ lui    $at, 0x457A
/* 3D9C */ lwc1   $f2, 0x84($sp)
/* 3DA0 */ mtc1   $at, $f16
/* 3DA4 */ nop
/* 3DA8 */ c.lt.s $f16, $f2
/* 3DAC */ nop
/* 3DB0 */ bc1tl  .L3DEC
/* 3DB4 */ lui    $at, 0x42C0
/* 3DB8 */ c.eq.s $f2, $f14
/* 3DBC */ nop
/* 3DC0 */ bc1fl  .L3DEC
/* 3DC4 */ lui    $at, 0x42C0
/* 3DC8 */ b      .L3DEC
/* 3DCC */ lui    $at, 0x42C0
.L3DD0:
/* 3DD0 */ lui    $at, 0x457A
/* 3DD4 */ lwc1   $f2, 0x84($sp)
/* 3DD8 */ mtc1   $at, $f18
/* 3DDC */ nop
/* 3DE0 */ c.lt.s $f18, $f2
/* 3DE4 */ nop
/* 3DE8 */ lui    $at, 0x42C0
.L3DEC:
/* 3DEC */ mtc1   $at, $f0
/* 3DF0 */ addiu  $t6, $zero, 0x1
/* 3DF4 */ lui    $at, 0x4F00
/* 3DF8 */ mov.s  $f2, $f0
/* 3DFC */ cfc1   $t8, $31
/* 3E00 */ ctc1   $t6, $31
/* 3E04 */ or     $a0, $s1, $zero
/* 3E08 */ addiu  $a1, $zero, 0xFF
/* 3E0C */ cvt.w.s $f4, $f0
/* 3E10 */ addiu  $a2, $zero, 0xFF
/* 3E14 */ addiu  $a3, $zero, 0xFF
/* 3E18 */ cfc1   $t6, $31
/* 3E1C */ nop
/* 3E20 */ andi   $t6, $t6, 0x78
/* 3E24 */ beql   $t6, $zero, .L3E74
/* 3E28 */ mfc1   $t6, $f4
/* 3E2C */ mtc1   $at, $f4
/* 3E30 */ addiu  $t6, $zero, 0x1
/* 3E34 */ sub.s  $f4, $f0, $f4
/* 3E38 */ ctc1   $t6, $31
/* 3E3C */ nop
/* 3E40 */ cvt.w.s $f4, $f4
/* 3E44 */ cfc1   $t6, $31
/* 3E48 */ nop
/* 3E4C */ andi   $t6, $t6, 0x78
/* 3E50 */ bnez   $t6, .L3E68
/* 3E54 */ nop
/* 3E58 */ mfc1   $t6, $f4
/* 3E5C */ lui    $at, 0x8000
/* 3E60 */ b      .L3E80
/* 3E64 */ or     $t6, $t6, $at
.L3E68:
/* 3E68 */ b      .L3E80
/* 3E6C */ addiu  $t6, $zero, -0x1
/* 3E70 */ mfc1   $t6, $f4
.L3E74:
/* 3E74 */ nop
/* 3E78 */ bltz   $t6, .L3E68
/* 3E7C */ nop
.L3E80:
/* 3E80 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 3E84 */ ctc1   $t8, $31
/* 3E88 */ sw     $t6, 0x10($sp)
/* 3E8C */ sw     $t0, 0x44($sp)
/* 3E90 */ jalr   $t9
/* 3E94 */ swc1   $f2, 0x84($sp)
/* 3E98 */ lw     $gp, 0x30($sp)
/* 3E9C */ lw     $t0, 0x44($sp)
/* 3EA0 */ lbu    $t7, 0x70F9($s0)
.L3EA4:
/* 3EA4 */ lui    $t6, 0xEF08
/* 3EA8 */ lui    $t9, 0xEF08
/* 3EAC */ beqz   $t7, .L3EEC
/* 3EB0 */ ori    $t6, $t6, 0x2C80
/* 3EB4 */ lw     $v0, 0x0($s1)
/* 3EB8 */ lui    $t8, 0x50
/* 3EBC */ ori    $t8, $t8, 0x4B50
/* 3EC0 */ ori    $t9, $t9, 0x2C80
/* 3EC4 */ sw     $t9, 0x0($v0)
/* 3EC8 */ sw     $t8, 0x4($v0)
/* 3ECC */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 3ED0 */ or     $a0, $s1, $zero
/* 3ED4 */ sw     $t0, 0x44($sp)
/* 3ED8 */ jalr   $t9
/* 3EDC */ nop
/* 3EE0 */ lw     $gp, 0x30($sp)
/* 3EE4 */ b      .L3F1C
/* 3EE8 */ lw     $t0, 0x44($sp)
.L3EEC:
/* 3EEC */ lw     $v0, 0x0($s1)
/* 3EF0 */ lui    $t7, 0x50
/* 3EF4 */ ori    $t7, $t7, 0x4340
/* 3EF8 */ sw     $t7, 0x4($v0)
/* 3EFC */ sw     $t6, 0x0($v0)
/* 3F00 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 3F04 */ or     $a0, $s1, $zero
/* 3F08 */ sw     $t0, 0x44($sp)
/* 3F0C */ jalr   $t9
/* 3F10 */ nop
/* 3F14 */ lw     $gp, 0x30($sp)
/* 3F18 */ lw     $t0, 0x44($sp)
.L3F1C:
/* 3F1C */ lw     $t9, 0x70A0($s0)
/* 3F20 */ lw     $t7, 0x70A4($s0)
/* 3F24 */ addiu  $t8, $zero, 0x1
/* 3F28 */ subu   $t6, $t8, $t9
/* 3F2C */ subu   $t9, $t8, $t7
/* 3F30 */ sll    $t8, $t9, 2
/* 3F34 */ sw     $t6, 0x70A0($s0)
/* 3F38 */ sw     $t9, 0x70A4($s0)
/* 3F3C */ addu   $t7, $s0, $t8
/* 3F40 */ lw     $t9, 0x0($t7)
/* 3F44 */ lui    $at, 0x4248
/* 3F48 */ mtc1   $at, $f8
/* 3F4C */ sw     $t9, 0x174($sp)
/* 3F50 */ lw     $t6, 0x70A0($s0)
/* 3F54 */ lui    $at, 0x42C8
/* 3F58 */ mtc1   $at, $f16
/* 3F5C */ sll    $t8, $t6, 2
/* 3F60 */ addu   $t7, $s0, $t8
/* 3F64 */ lw     $v1, 0x10($t7)
/* 3F68 */ lw     $t9, GOT_camGetView($gp)
/* 3F6C */ sw     $v1, 0x178($sp)
/* 3F70 */ lwc1   $f6, 0x70C8($s0)
/* 3F74 */ lw     $a2, 0x2C($s0)
/* 3F78 */ sw     $t0, 0x44($sp)
/* 3F7C */ mul.s  $f10, $f6, $f8
/* 3F80 */ sw     $v1, 0x17C($sp)
/* 3F84 */ sw     $a2, 0x88($sp)
/* 3F88 */ add.s  $f12, $f10, $f16
/* 3F8C */ jalr   $t9
/* 3F90 */ swc1   $f12, 0x8C($sp)
/* 3F94 */ mtc1   $zero, $f14
/* 3F98 */ lui    $at, 0x3F80
/* 3F9C */ mtc1   $at, $f18
/* 3FA0 */ sh     $zero, 0x68($sp)
/* 3FA4 */ swc1   $f14, 0x70($sp)
/* 3FA8 */ swc1   $f14, 0x74($sp)
/* 3FAC */ swc1   $f14, 0x78($sp)
/* 3FB0 */ swc1   $f18, 0x6C($sp)
/* 3FB4 */ lh     $t9, 0x2($v0)
/* 3FB8 */ lw     $gp, 0x30($sp)
/* 3FBC */ sh     $zero, 0x64($sp)
/* 3FC0 */ sh     $t9, 0x66($sp)
/* 3FC4 */ lw     $t9, GOT_vec3fRotate($gp)
/* 3FC8 */ addiu  $a0, $sp, 0x64
/* 3FCC */ addiu  $a1, $sp, 0x98
/* 3FD0 */ jalr   $t9
/* 3FD4 */ nop
/* 3FD8 */ lw     $t0, 0x44($sp)
/* 3FDC */ mtc1   $zero, $f14
/* 3FE0 */ lw     $gp, 0x30($sp)
/* 3FE4 */ lw     $t6, 0x0($t0)
/* 3FE8 */ lw     $v1, 0x17C($sp)
/* 3FEC */ lw     $a2, 0x88($sp)
/* 3FF0 */ lbu    $t8, 0x70FC($t6)
/* 3FF4 */ addiu  $t5, $zero, 0x2
/* 3FF8 */ lwc1   $f12, 0x8C($sp)
/* 3FFC */ beql   $t8, $zero, .L4200
/* 4000 */ lw     $t7, 0x709C($s0)
/* 4004 */ lw     $t7, 0x709C($s0)
/* 4008 */ or     $t3, $zero, $zero
/* 400C */ addiu  $t4, $zero, 0x1C
/* 4010 */ blezl  $t7, .L43D4
/* 4014 */ lwc1   $f16, 0x70E0($s0)
/* 4018 */ lw     $a1, 0x14($a2)
.L401C:
/* 401C */ lwc1   $f4, 0x0($a2)
/* 4020 */ lwc1   $f6, 0xC($a2)
/* 4024 */ multu  $a1, $t4
/* 4028 */ lwc1   $f16, 0x4($a2)
/* 402C */ add.s  $f8, $f4, $f6
/* 4030 */ trunc.w.s $f10, $f8
/* 4034 */ lwc1   $f8, 0x8($a2)
/* 4038 */ mflo   $t7
/* 403C */ addu   $t9, $s0, $t7
/* 4040 */ lwc1   $f18, 0x30($t9)
/* 4044 */ mfc1   $t0, $f10
/* 4048 */ lwc1   $f10, 0x10($a2)
/* 404C */ sub.s  $f4, $f16, $f18
/* 4050 */ sll    $t6, $t0, 16
/* 4054 */ sra    $t0, $t6, 16
/* 4058 */ add.s  $f16, $f8, $f10
/* 405C */ trunc.w.s $f6, $f4
/* 4060 */ mtc1   $t0, $f4
/* 4064 */ trunc.w.s $f18, $f16
/* 4068 */ mfc1   $t2, $f6
/* 406C */ cvt.s.w $f0, $f4
/* 4070 */ mfc1   $t1, $f18
/* 4074 */ sll    $t8, $t2, 16
/* 4078 */ sra    $t2, $t8, 16
/* 407C */ sll    $t6, $t1, 16
/* 4080 */ sra    $t1, $t6, 16
/* 4084 */ c.lt.s $f12, $f0
/* 4088 */ nop
/* 408C */ bc1tl  .L40D8
/* 4090 */ swc1   $f14, 0xC($a2)
/* 4094 */ neg.s  $f2, $f12
/* 4098 */ c.lt.s $f0, $f2
/* 409C */ nop
/* 40A0 */ bc1tl  .L40D8
/* 40A4 */ swc1   $f14, 0xC($a2)
/* 40A8 */ mtc1   $t1, $f6
/* 40AC */ nop
/* 40B0 */ cvt.s.w $f0, $f6
/* 40B4 */ c.lt.s $f12, $f0
/* 40B8 */ nop
/* 40BC */ bc1tl  .L40D8
/* 40C0 */ swc1   $f14, 0xC($a2)
/* 40C4 */ c.lt.s $f0, $f2
/* 40C8 */ nop
/* 40CC */ bc1fl  .L40E4
/* 40D0 */ lw     $t7, 0x7094($s0)
/* 40D4 */ swc1   $f14, 0xC($a2)
.L40D8:
/* 40D8 */ swc1   $f14, 0x10($a2)
/* 40DC */ lw     $a1, 0x14($a2)
/* 40E0 */ lw     $t7, 0x7094($s0)
.L40E4:
/* 40E4 */ lw     $a3, 0x18($a2)
/* 40E8 */ or     $a0, $a1, $zero
/* 40EC */ bne    $t5, $t7, .L4108
/* 40F0 */ addiu  $a2, $a2, 0x20
/* 40F4 */ multu  $a1, $t4
/* 40F8 */ mflo   $t9
/* 40FC */ addu   $t6, $s0, $t9
/* 4100 */ lbu    $t8, 0x48($t6)
/* 4104 */ sb     $t8, 0xD($v1)
.L4108:
/* 4108 */ multu  $a3, $t4
/* 410C */ addiu  $v1, $v1, 0x10
/* 4110 */ mflo   $t7
/* 4114 */ addu   $a1, $s0, $t7
/* 4118 */ lh     $t9, 0x3C($a1)
/* 411C */ multu  $a0, $t4
/* 4120 */ addu   $t6, $t9, $t0
/* 4124 */ sh     $t6, -0x10($v1)
/* 4128 */ mflo   $t8
/* 412C */ addu   $v0, $s0, $t8
/* 4130 */ lh     $t7, 0x44($v0)
/* 4134 */ addu   $t9, $t7, $t2
/* 4138 */ sh     $t9, -0xE($v1)
/* 413C */ lh     $t6, 0x3E($a1)
/* 4140 */ addu   $t8, $t6, $t1
/* 4144 */ sh     $t8, -0xC($v1)
/* 4148 */ lw     $t7, 0x7094($s0)
/* 414C */ bnel   $t5, $t7, .L4160
/* 4150 */ lh     $t6, 0x40($a1)
/* 4154 */ lbu    $t9, 0x48($v0)
/* 4158 */ sb     $t9, 0xD($v1)
/* 415C */ lh     $t6, 0x40($a1)
.L4160:
/* 4160 */ addiu  $v1, $v1, 0x10
/* 4164 */ addu   $t8, $t6, $t0
/* 4168 */ sh     $t8, -0x10($v1)
/* 416C */ lh     $t7, 0x44($v0)
/* 4170 */ addu   $t9, $t7, $t2
/* 4174 */ sh     $t9, -0xE($v1)
/* 4178 */ lh     $t6, 0x42($a1)
/* 417C */ addu   $t8, $t6, $t1
/* 4180 */ sh     $t8, -0xC($v1)
/* 4184 */ lw     $t7, 0x7094($s0)
/* 4188 */ bnel   $t5, $t7, .L419C
/* 418C */ sh     $t0, 0x0($v1)
/* 4190 */ lbu    $t9, 0x48($v0)
/* 4194 */ sb     $t9, 0xD($v1)
/* 4198 */ sh     $t0, 0x0($v1)
.L419C:
/* 419C */ lw     $t6, 0x7094($s0)
/* 41A0 */ addiu  $at, $zero, 0x4
/* 41A4 */ bnel   $t6, $at, .L41CC
/* 41A8 */ lh     $t7, 0x46($v0)
/* 41AC */ lh     $t8, 0x44($v0)
/* 41B0 */ lh     $t7, 0x46($v0)
/* 41B4 */ subu   $t9, $t8, $t7
/* 41B8 */ sll    $t6, $t9, 3
/* 41BC */ addu   $t8, $t6, $t2
/* 41C0 */ b      .L41D8
/* 41C4 */ sh     $t8, 0x2($v1)
/* 41C8 */ lh     $t7, 0x46($v0)
.L41CC:
/* 41CC */ sll    $t9, $t7, 1
/* 41D0 */ addu   $t6, $t9, $t2
/* 41D4 */ sh     $t6, 0x2($v1)
.L41D8:
/* 41D8 */ sh     $t1, 0x4($v1)
/* 41DC */ lw     $t8, 0x709C($s0)
/* 41E0 */ addiu  $t3, $t3, 0x1
/* 41E4 */ addiu  $v1, $v1, 0x10
/* 41E8 */ slt    $at, $t3, $t8
/* 41EC */ bnel   $at, $zero, .L401C
/* 41F0 */ lw     $a1, 0x14($a2)
/* 41F4 */ b      .L43D0
/* 41F8 */ or     $t3, $zero, $zero
/* 41FC */ lw     $t7, 0x709C($s0)
.L4200:
/* 4200 */ or     $t3, $zero, $zero
/* 4204 */ addiu  $t4, $zero, 0x1C
/* 4208 */ blezl  $t7, .L43D4
/* 420C */ lwc1   $f16, 0x70E0($s0)
/* 4210 */ lw     $a1, 0x14($a2)
.L4214:
/* 4214 */ lwc1   $f8, 0x0($a2)
/* 4218 */ lwc1   $f10, 0xC($a2)
/* 421C */ multu  $a1, $t4
/* 4220 */ lwc1   $f4, 0x4($a2)
/* 4224 */ add.s  $f16, $f8, $f10
/* 4228 */ trunc.w.s $f18, $f16
/* 422C */ lwc1   $f16, 0x8($a2)
/* 4230 */ mflo   $t7
/* 4234 */ addu   $t9, $s0, $t7
/* 4238 */ lwc1   $f6, 0x30($t9)
/* 423C */ mfc1   $t0, $f18
/* 4240 */ lwc1   $f18, 0x10($a2)
/* 4244 */ sub.s  $f8, $f4, $f6
/* 4248 */ sll    $t6, $t0, 16
/* 424C */ sra    $t0, $t6, 16
/* 4250 */ add.s  $f4, $f16, $f18
/* 4254 */ trunc.w.s $f10, $f8
/* 4258 */ mtc1   $t0, $f8
/* 425C */ trunc.w.s $f6, $f4
/* 4260 */ mfc1   $t2, $f10
/* 4264 */ cvt.s.w $f0, $f8
/* 4268 */ mfc1   $t1, $f6
/* 426C */ sll    $t8, $t2, 16
/* 4270 */ sra    $t2, $t8, 16
/* 4274 */ sll    $t6, $t1, 16
/* 4278 */ sra    $t1, $t6, 16
/* 427C */ c.lt.s $f12, $f0
/* 4280 */ nop
/* 4284 */ bc1tl  .L42D0
/* 4288 */ swc1   $f14, 0xC($a2)
/* 428C */ neg.s  $f2, $f12
/* 4290 */ c.lt.s $f0, $f2
/* 4294 */ nop
/* 4298 */ bc1tl  .L42D0
/* 429C */ swc1   $f14, 0xC($a2)
/* 42A0 */ mtc1   $t1, $f10
/* 42A4 */ nop
/* 42A8 */ cvt.s.w $f0, $f10
/* 42AC */ c.lt.s $f12, $f0
/* 42B0 */ nop
/* 42B4 */ bc1tl  .L42D0
/* 42B8 */ swc1   $f14, 0xC($a2)
/* 42BC */ c.lt.s $f0, $f2
/* 42C0 */ nop
/* 42C4 */ bc1f   .L42D8
/* 42C8 */ nop
/* 42CC */ swc1   $f14, 0xC($a2)
.L42D0:
/* 42D0 */ swc1   $f14, 0x10($a2)
/* 42D4 */ lw     $a1, 0x14($a2)
.L42D8:
/* 42D8 */ multu  $a1, $t4
/* 42DC */ addiu  $a2, $a2, 0x20
/* 42E0 */ mflo   $t7
/* 42E4 */ addu   $v0, $s0, $t7
/* 42E8 */ lh     $t9, 0x44($v0)
/* 42EC */ lw     $t7, 0x7094($s0)
/* 42F0 */ addu   $a3, $t9, $t2
/* 42F4 */ sll    $t6, $a3, 16
/* 42F8 */ bne    $t5, $t7, .L4308
/* 42FC */ sra    $a3, $t6, 16
/* 4300 */ lbu    $t9, 0x48($v0)
/* 4304 */ sb     $t9, 0xD($v1)
.L4308:
/* 4308 */ lh     $t6, 0x3C($s0)
/* 430C */ sh     $a3, 0x2($v1)
/* 4310 */ addiu  $v1, $v1, 0x10
/* 4314 */ addu   $t8, $t6, $t0
/* 4318 */ sh     $t8, -0x10($v1)
/* 431C */ lh     $t7, 0x3E($s0)
/* 4320 */ addu   $t9, $t7, $t1
/* 4324 */ sh     $t9, -0xC($v1)
/* 4328 */ lw     $t6, 0x7094($s0)
/* 432C */ bnel   $t5, $t6, .L4340
/* 4330 */ lh     $t7, 0x40($s0)
/* 4334 */ lbu    $t8, 0x48($v0)
/* 4338 */ sb     $t8, 0xD($v1)
/* 433C */ lh     $t7, 0x40($s0)
.L4340:
/* 4340 */ sh     $a3, 0x2($v1)
/* 4344 */ addiu  $v1, $v1, 0x10
/* 4348 */ addu   $t9, $t7, $t0
/* 434C */ sh     $t9, -0x10($v1)
/* 4350 */ lh     $t6, 0x42($s0)
/* 4354 */ addu   $t8, $t6, $t1
/* 4358 */ sh     $t8, -0xC($v1)
/* 435C */ lw     $t7, 0x7094($s0)
/* 4360 */ bnel   $t5, $t7, .L4374
/* 4364 */ sh     $t0, 0x0($v1)
/* 4368 */ lbu    $t9, 0x48($v0)
/* 436C */ sb     $t9, 0xD($v1)
/* 4370 */ sh     $t0, 0x0($v1)
.L4374:
/* 4374 */ lw     $t6, 0x7094($s0)
/* 4378 */ addiu  $at, $zero, 0x4
/* 437C */ bnel   $t6, $at, .L43A4
/* 4380 */ lh     $t7, 0x46($v0)
/* 4384 */ lh     $t8, 0x44($v0)
/* 4388 */ lh     $t7, 0x46($v0)
/* 438C */ subu   $t9, $t8, $t7
/* 4390 */ sll    $t6, $t9, 4
/* 4394 */ addu   $t8, $t6, $t2
/* 4398 */ b      .L43B0
/* 439C */ sh     $t8, 0x2($v1)
/* 43A0 */ lh     $t7, 0x46($v0)
.L43A4:
/* 43A4 */ sll    $t9, $t7, 1
/* 43A8 */ addu   $t6, $t9, $t2
/* 43AC */ sh     $t6, 0x2($v1)
.L43B0:
/* 43B0 */ sh     $t1, 0x4($v1)
/* 43B4 */ lw     $t8, 0x709C($s0)
/* 43B8 */ addiu  $t3, $t3, 0x1
/* 43BC */ addiu  $v1, $v1, 0x10
/* 43C0 */ slt    $at, $t3, $t8
/* 43C4 */ bnel   $at, $zero, .L4214
/* 43C8 */ lw     $a1, 0x14($a2)
/* 43CC */ or     $t3, $zero, $zero
.L43D0:
/* 43D0 */ lwc1   $f16, 0x70E0($s0)
.L43D4:
/* 43D4 */ addiu  $at, $zero, 0xA
/* 43D8 */ or     $a3, $zero, $zero
/* 43DC */ trunc.w.s $f18, $f16
/* 43E0 */ lw     $a1, 0x174($sp)
/* 43E4 */ mfc1   $t9, $f18
/* 43E8 */ nop
/* 43EC */ div    $zero, $t9, $at
/* 43F0 */ mflo   $t6
/* 43F4 */ blez   $t6, .L4484
/* 43F8 */ nop
/* 43FC */ sw     $a1, 0x44($sp)
/* 4400 */ lw     $a1, 0x44($sp)
.L4404:
/* 4404 */ lw     $v1, 0x0($s1)
/* 4408 */ lui    $t7, 0x101
/* 440C */ ori    $t7, $t7, 0xE03C
/* 4410 */ addiu  $t8, $v1, 0x8
/* 4414 */ sw     $t8, 0x0($s1)
/* 4418 */ sw     $t7, 0x0($v1)
/* 441C */ lw     $t6, 0x178($sp)
/* 4420 */ sll    $t9, $a3, 4
/* 4424 */ lui    $at, 0x8000
/* 4428 */ addu   $t8, $t9, $t6
/* 442C */ addu   $t7, $t8, $at
/* 4430 */ sw     $t7, 0x4($v1)
/* 4434 */ lw     $t9, GOT_dlTriangles($gp)
/* 4438 */ or     $a0, $s1, $zero
/* 443C */ addiu  $a2, $zero, 0xA
/* 4440 */ sw     $a3, 0x184($sp)
/* 4444 */ jalr   $t9
/* 4448 */ sw     $t3, 0x190($sp)
/* 444C */ lwc1   $f4, 0x70E0($s0)
/* 4450 */ addiu  $at, $zero, 0xA
/* 4454 */ lw     $t3, 0x190($sp)
/* 4458 */ trunc.w.s $f6, $f4
/* 445C */ lw     $a3, 0x184($sp)
/* 4460 */ addiu  $t3, $t3, 0x1
/* 4464 */ lw     $gp, 0x30($sp)
/* 4468 */ mfc1   $t6, $f6
/* 446C */ addiu  $a3, $a3, 0x1E
/* 4470 */ div    $zero, $t6, $at
/* 4474 */ mflo   $t8
/* 4478 */ slt    $at, $t3, $t8
/* 447C */ bnel   $at, $zero, .L4404
/* 4480 */ lw     $a1, 0x44($sp)
.L4484:
/* 4484 */ lw     $t9, GOT_lightSetPrimColour($gp)
/* 4488 */ or     $a0, $s1, $zero
/* 448C */ jalr   $t9
/* 4490 */ nop
/* 4494 */ lw     $gp, 0x30($sp)
.L4498:
/* 4498 */ lw     $ra, 0x34($sp)
.L449C:
/* 449C */ lw     $s0, 0x28($sp)
/* 44A0 */ lw     $s1, 0x2C($sp)
/* 44A4 */ jr     $ra
/* 44A8 */ addiu  $sp, $sp, 0x198

# sets the flag that keeps the first cloud 100 in front of the camera; DIMSnowHorn1 uses it
# export 7
glabel newcloudsSetFollowCamera
/* 44AC */ lui    $gp, 0x0
/* 44B0 */ ori    $gp, $gp, 0x0
/* 44B4 */ nop
/* 44B8 */ lw     $v0, GOT_bss($gp)
/* 44BC */ lw     $v0, %lo(bss_A8)($v0)
/* 44C0 */ beqz   $v0, .L44CC
/* 44C4 */ nop
/* 44C8 */ sb     $a0, 0x70FE($v0)
.L44CC:
/* 44CC */ jr     $ra
/* 44D0 */ nop

# Frees one cloud.
glabel newcloudsFree
/* 44D4 */ lui    $gp, 0x0
/* 44D8 */ ori    $gp, $gp, 0x0
/* 44DC */ nop
/* 44E0 */ addiu  $sp, $sp, -0x30
/* 44E4 */ sw     $ra, 0x1C($sp)
/* 44E8 */ sw     $gp, 0x18($sp)
/* 44EC */ sw     $s0, 0x14($sp)
/* 44F0 */ or     $a1, $a0, $zero
/* 44F4 */ lw     $v1, GOT_bss($gp)
/* 44F8 */ lw     $v0, GOT_bss($gp)
/* 44FC */ addiu  $v1, $v1, %lo(bss_A8)
/* 4500 */ addiu  $v0, $v0, %lo(bss_C8)
/* 4504 */ lw     $a0, 0x0($v1)
.L4508:
/* 4508 */ beql   $a0, $zero, .L4520
/* 450C */ addiu  $v1, $v1, 0x4
/* 4510 */ lw     $t6, 0x7090($a0)
/* 4514 */ beq    $a1, $t6, .L452C
/* 4518 */ nop
/* 451C */ addiu  $v1, $v1, 0x4
.L4520:
/* 4520 */ bnel   $v1, $v0, .L4508
/* 4524 */ lw     $a0, 0x0($v1)
/* 4528 */ lw     $a0, 0x0($v1)
.L452C:
/* 452C */ beql   $a0, $zero, .L463C
/* 4530 */ lw     $ra, 0x1C($sp)
/* 4534 */ lw     $t7, GOT_bss($gp)
/* 4538 */ addiu  $t7, $t7, %lo(bss_C8)
/* 453C */ beql   $v1, $t7, .L463C
/* 4540 */ lw     $ra, 0x1C($sp)
/* 4544 */ lw     $t8, 0x7090($a0)
/* 4548 */ bnel   $a1, $t8, .L463C
/* 454C */ lw     $ra, 0x1C($sp)
/* 4550 */ lw     $a2, 0x7100($a0)
/* 4554 */ beql   $a2, $zero, .L45E4
/* 4558 */ lw     $a1, 0x2C($a0)
/* 455C */ lw     $t9, GOT_mmFree($gp)
/* 4560 */ or     $a0, $a2, $zero
/* 4564 */ sw     $v1, 0x24($sp)
/* 4568 */ jalr   $t9
/* 456C */ sw     $a1, 0x30($sp)
/* 4570 */ lw     $gp, 0x18($sp)
/* 4574 */ lw     $a1, 0x30($sp)
/* 4578 */ lw     $v1, 0x24($sp)
/* 457C */ lw     $t0, GOT_bss($gp)
/* 4580 */ sll    $t9, $a1, 2
/* 4584 */ addiu  $t0, $t0, %lo(bss_A8)
/* 4588 */ addu   $v0, $t9, $t0
/* 458C */ lw     $t1, 0x0($v0)
/* 4590 */ sw     $zero, 0x10($t1)
/* 4594 */ lw     $t2, 0x0($v0)
/* 4598 */ sw     $zero, 0x14($t2)
/* 459C */ lw     $t3, 0x0($v0)
/* 45A0 */ sw     $zero, 0x0($t3)
/* 45A4 */ lw     $t4, 0x0($v0)
/* 45A8 */ sw     $zero, 0x4($t4)
/* 45AC */ lw     $t5, 0x0($v0)
/* 45B0 */ sw     $zero, 0x18($t5)
/* 45B4 */ lw     $t6, 0x0($v0)
/* 45B8 */ sw     $zero, 0x1C($t6)
/* 45BC */ lw     $t7, 0x0($v0)
/* 45C0 */ sw     $zero, 0x8($t7)
/* 45C4 */ lw     $t8, 0x0($v0)
/* 45C8 */ sw     $zero, 0xC($t8)
/* 45CC */ lw     $t9, 0x0($v0)
/* 45D0 */ sw     $zero, 0x20($t9)
/* 45D4 */ lw     $t0, 0x0($v0)
/* 45D8 */ sw     $zero, 0x24($t0)
/* 45DC */ lw     $a0, 0x0($v1)
/* 45E0 */ lw     $a1, 0x2C($a0)
.L45E4:
/* 45E4 */ beqz   $a1, .L4614
/* 45E8 */ nop
/* 45EC */ lw     $t9, GOT_mmFree($gp)
/* 45F0 */ or     $a0, $a1, $zero
/* 45F4 */ sw     $v1, 0x24($sp)
/* 45F8 */ jalr   $t9
/* 45FC */ nop
/* 4600 */ lw     $v1, 0x24($sp)
/* 4604 */ lw     $gp, 0x18($sp)
/* 4608 */ lw     $t1, 0x0($v1)
/* 460C */ sw     $zero, 0x2C($t1)
/* 4610 */ lw     $a0, 0x0($v1)
.L4614:
/* 4614 */ beql   $a0, $zero, .L463C
/* 4618 */ lw     $ra, 0x1C($sp)
/* 461C */ lw     $t9, GOT_mmFree($gp)
/* 4620 */ sw     $v1, 0x24($sp)
/* 4624 */ jalr   $t9
/* 4628 */ nop
/* 462C */ lw     $v1, 0x24($sp)
/* 4630 */ lw     $gp, 0x18($sp)
/* 4634 */ sw     $zero, 0x0($v1)
/* 4638 */ lw     $ra, 0x1C($sp)
.L463C:
/* 463C */ lw     $s0, 0x14($sp)
/* 4640 */ addiu  $sp, $sp, 0x30
/* 4644 */ jr     $ra
/* 4648 */ nop

# Fills the table of 1024 places of the flakes, in a spiral.
glabel newcloudsMakePlaces
/* 464C */ lui    $gp, 0x0
/* 4650 */ ori    $gp, $gp, 0x0
/* 4654 */ nop
/* 4658 */ addiu  $sp, $sp, -0x70
/* 465C */ sw     $s7, 0x64($sp)
/* 4660 */ or     $s7, $a0, $zero
/* 4664 */ sw     $ra, 0x6C($sp)
/* 4668 */ sw     $gp, 0x68($sp)
/* 466C */ sw     $s6, 0x60($sp)
/* 4670 */ sw     $s5, 0x5C($sp)
/* 4674 */ sw     $s4, 0x58($sp)
/* 4678 */ sw     $s3, 0x54($sp)
/* 467C */ sw     $s2, 0x50($sp)
/* 4680 */ sw     $s1, 0x4C($sp)
/* 4684 */ sw     $s0, 0x48($sp)
/* 4688 */ sdc1   $f30, 0x40($sp)
/* 468C */ sdc1   $f28, 0x38($sp)
/* 4690 */ sdc1   $f26, 0x30($sp)
/* 4694 */ sdc1   $f24, 0x28($sp)
/* 4698 */ sdc1   $f22, 0x20($sp)
/* 469C */ sdc1   $f20, 0x18($sp)
/* 46A0 */ sw     $a1, 0x74($sp)
/* 46A4 */ sw     $a2, 0x78($sp)
/* 46A8 */ lw     $s2, GOT_bss($gp)
/* 46AC */ lw     $v0, GOT_bss($gp)
/* 46B0 */ addiu  $s2, $s2, %lo(bss_A8)
/* 46B4 */ addiu  $v0, $v0, %lo(bss_C8)
/* 46B8 */ lw     $v1, 0x0($s2)
.L46BC:
/* 46BC */ beql   $v1, $zero, .L46D4
/* 46C0 */ addiu  $s2, $s2, 0x4
/* 46C4 */ lw     $t6, 0x7090($v1)
/* 46C8 */ beq    $a3, $t6, .L46E0
/* 46CC */ nop
/* 46D0 */ addiu  $s2, $s2, 0x4
.L46D4:
/* 46D4 */ bnel   $s2, $v0, .L46BC
/* 46D8 */ lw     $v1, 0x0($s2)
/* 46DC */ lw     $v1, 0x0($s2)
.L46E0:
/* 46E0 */ beql   $v1, $zero, .L48B8
/* 46E4 */ lw     $ra, 0x6C($sp)
/* 46E8 */ lw     $at, GOT_data($gp)
/* 46EC */ lwc1   $f2, %lo(data_108)($at)
/* 46F0 */ lui    $at, 0x4100
/* 46F4 */ mtc1   $at, $f4
/* 46F8 */ nop
/* 46FC */ c.eq.s $f2, $f4
/* 4700 */ nop
/* 4704 */ bc1tl  .L48B8
/* 4708 */ lw     $ra, 0x6C($sp)
/* 470C */ lw     $t7, 0x7090($v1)
/* 4710 */ bnel   $a3, $t7, .L48B8
/* 4714 */ lw     $ra, 0x6C($sp)
/* 4718 */ lw     $s1, 0x70B4($v1)
/* 471C */ addiu  $s6, $zero, 0xFF
/* 4720 */ addiu  $s5, $zero, 0x8
/* 4724 */ addiu  $v0, $s1, 0xFA0
/* 4728 */ slt    $at, $s1, $v0
/* 472C */ beqz   $at, .L48B0
/* 4730 */ addiu  $s4, $zero, -0x10
/* 4734 */ lui    $at, 0x4180
/* 4738 */ mtc1   $at, $f30
/* 473C */ lui    $at, 0xC180
/* 4740 */ mtc1   $at, $f28
/* 4744 */ mtc1   $zero, $f22
/* 4748 */ addiu  $s3, $zero, 0x400
.L474C:
/* 474C */ lw     $a0, GOT_data($gp)
/* 4750 */ bne    $s1, $s3, .L4768
/* 4754 */ lh     $a0, %lo(data_104)($a0)
/* 4758 */ sw     $zero, 0x70AC($v1)
/* 475C */ lw     $t8, 0x0($s2)
/* 4760 */ b      .L48B4
/* 4764 */ sw     $zero, 0x70B4($t8)
.L4768:
/* 4768 */ lwc1   $f20, 0x74($sp)
/* 476C */ lwc1   $f18, 0x78($sp)
/* 4770 */ lui    $at, 0x4480
/* 4774 */ mtc1   $at, $f16
/* 4778 */ mul.s  $f18, $f20, $f18
/* 477C */ lw     $at, GOT_ro($gp)
/* 4780 */ sll    $t9, $s1, 3
/* 4784 */ subu   $t9, $t9, $s1
/* 4788 */ lwc1   $f20, %lo(ro_208)($at)
/* 478C */ lw     $at, GOT_ro($gp)
/* 4790 */ sll    $t9, $t9, 2
/* 4794 */ div.s  $f24, $f18, $f16
/* 4798 */ lwc1   $f16, %lo(ro_20C)($at)
/* 479C */ addu   $s0, $s7, $t9
/* 47A0 */ bnez   $s1, .L47BC
/* 47A4 */ add.s  $f26, $f20, $f16
/* 47A8 */ lw     $at, GOT_data($gp)
/* 47AC */ or     $a0, $zero, $zero
/* 47B0 */ swc1   $f22, %lo(data_10C)($at)
/* 47B4 */ lw     $at, GOT_data($gp)
/* 47B8 */ swc1   $f22, %lo(data_108)($at)
.L47BC:
/* 47BC */ lw     $t9, GOT_sinCosF_A($gp)
/* 47C0 */ lw     $at, GOT_data($gp)
/* 47C4 */ jalr   $t9
/* 47C8 */ sh     $a0, %lo(data_104)($at)
/* 47CC */ lw     $gp, 0x68($sp)
/* 47D0 */ mov.s  $f20, $f0
/* 47D4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 47D8 */ lw     $a0, GOT_data($gp)
/* 47DC */ jalr   $t9
/* 47E0 */ lh     $a0, %lo(data_104)($a0)
/* 47E4 */ mul.s  $f6, $f28, $f0
/* 47E8 */ neg.s  $f2, $f20
/* 47EC */ lw     $gp, 0x68($sp)
/* 47F0 */ mul.s  $f10, $f2, $f28
/* 47F4 */ sh     $s4, 0x14($s0)
/* 47F8 */ lw     $a0, GOT_data($gp)
/* 47FC */ mul.s  $f18, $f30, $f0
/* 4800 */ sh     $s5, 0x16($s0)
/* 4804 */ sb     $s6, 0x18($s0)
/* 4808 */ lw     $at, GOT_data($gp)
/* 480C */ addiu  $s1, $s1, 0x1
/* 4810 */ trunc.w.s $f8, $f6
/* 4814 */ mul.s  $f6, $f2, $f30
/* 4818 */ mfc1   $t1, $f8
/* 481C */ trunc.w.s $f16, $f10
/* 4820 */ sh     $t1, 0xC($s0)
/* 4824 */ trunc.w.s $f4, $f18
/* 4828 */ mfc1   $t3, $f16
/* 482C */ trunc.w.s $f8, $f6
/* 4830 */ mfc1   $t5, $f4
/* 4834 */ sh     $t3, 0xE($s0)
/* 4838 */ mfc1   $t7, $f8
/* 483C */ sh     $t5, 0x10($s0)
/* 4840 */ sh     $t7, 0x12($s0)
/* 4844 */ lh     $a0, %lo(data_104)($a0)
/* 4848 */ lwc1   $f2, %lo(data_108)($at)
/* 484C */ swc1   $f22, 0x8($s0)
/* 4850 */ mtc1   $a0, $f10
/* 4854 */ mul.s  $f0, $f2, $f24
/* 4858 */ lui    $at, 0x3F80
/* 485C */ mtc1   $at, $f6
/* 4860 */ lw     $at, GOT_data($gp)
/* 4864 */ add.s  $f2, $f2, $f6
/* 4868 */ swc1   $f0, 0x0($s0)
/* 486C */ cvt.s.w $f16, $f10
/* 4870 */ swc1   $f0, 0x4($s0)
/* 4874 */ lw     $v1, 0x0($s2)
/* 4878 */ lw     $v0, 0x70B4($v1)
/* 487C */ add.s  $f18, $f16, $f26
/* 4880 */ addiu  $v0, $v0, 0xFA0
/* 4884 */ trunc.w.s $f4, $f18
/* 4888 */ mfc1   $a0, $f4
/* 488C */ nop
/* 4890 */ sll    $t9, $a0, 16
/* 4894 */ sra    $t0, $t9, 16
/* 4898 */ sh     $t0, %lo(data_104)($at)
/* 489C */ lw     $at, GOT_data($gp)
/* 48A0 */ swc1   $f2, %lo(data_108)($at)
/* 48A4 */ slt    $at, $s1, $v0
/* 48A8 */ bnez   $at, .L474C
/* 48AC */ nop
.L48B0:
/* 48B0 */ sw     $v0, 0x70B4($v1)
.L48B4:
/* 48B4 */ lw     $ra, 0x6C($sp)
.L48B8:
/* 48B8 */ ldc1   $f20, 0x18($sp)
/* 48BC */ ldc1   $f22, 0x20($sp)
/* 48C0 */ ldc1   $f24, 0x28($sp)
/* 48C4 */ ldc1   $f26, 0x30($sp)
/* 48C8 */ ldc1   $f28, 0x38($sp)
/* 48CC */ ldc1   $f30, 0x40($sp)
/* 48D0 */ lw     $s0, 0x48($sp)
/* 48D4 */ lw     $s1, 0x4C($sp)
/* 48D8 */ lw     $s2, 0x50($sp)
/* 48DC */ lw     $s3, 0x54($sp)
/* 48E0 */ lw     $s4, 0x58($sp)
/* 48E4 */ lw     $s5, 0x5C($sp)
/* 48E8 */ lw     $s6, 0x60($sp)
/* 48EC */ lw     $s7, 0x64($sp)
/* 48F0 */ jr     $ra
/* 48F4 */ addiu  $sp, $sp, 0x70

# Corner points of the shape around a cloud.
glabel newcloudsMakeBox
/* 48F8 */ lui    $gp, 0x0
/* 48FC */ ori    $gp, $gp, 0x0
/* 4900 */ nop
/* 4904 */ mtc1   $a1, $f14
/* 4908 */ mtc1   $a2, $f12
/* 490C */ mtc1   $zero, $f18
/* 4910 */ lui    $at, 0xC248
/* 4914 */ mtc1   $at, $f4
/* 4918 */ lui    $at, 0x4248
/* 491C */ mtc1   $at, $f6
/* 4920 */ mul.s  $f0, $f4, $f12
/* 4924 */ swc1   $f18, 0x4($a0)
/* 4928 */ swc1   $f18, 0x28($a0)
/* 492C */ mul.s  $f2, $f14, $f12
/* 4930 */ swc1   $f18, 0x34($a0)
/* 4934 */ addiu  $a0, $a0, 0x54
/* 4938 */ mul.s  $f16, $f6, $f12
/* 493C */ swc1   $f0, -0x54($a0)
/* 4940 */ swc1   $f0, -0x4C($a0)
/* 4944 */ swc1   $f0, -0x48($a0)
/* 4948 */ swc1   $f2, -0x44($a0)
/* 494C */ swc1   $f0, -0x40($a0)
/* 4950 */ swc1   $f2, -0x38($a0)
/* 4954 */ swc1   $f16, -0x3C($a0)
/* 4958 */ swc1   $f0, -0x34($a0)
/* 495C */ swc1   $f16, -0x30($a0)
/* 4960 */ swc1   $f0, -0x28($a0)
/* 4964 */ swc1   $f0, -0x24($a0)
/* 4968 */ swc1   $f16, -0x1C($a0)
/* 496C */ swc1   $f0, -0x18($a0)
/* 4970 */ swc1   $f2, -0x14($a0)
/* 4974 */ swc1   $f16, -0x10($a0)
/* 4978 */ swc1   $f16, -0xC($a0)
/* 497C */ swc1   $f2, -0x8($a0)
/* 4980 */ swc1   $f16, -0x4($a0)
/* 4984 */ swc1   $f16, 0x0($a0)
/* 4988 */ swc1   $f18, 0x4($a0)
/* 498C */ swc1   $f16, 0x8($a0)
/* 4990 */ jr     $ra
/* 4994 */ nop
/* 4998 */ nop
/* 499C */ nop

dll_rodata
ro_0:
    .asciz "!!! Error non-existant cloud id - %i - in snowKillSnowCloud\n"
    .balign 4
    .asciz "warning in newcloud dll no spare memory for light available\n"
    .balign 4
    .asciz "warning in newclouds dll no spare memory for clouds available\n"
    .balign 4
    .asciz "warning in newclouds dll no spare memory for clouds available\n"
    .balign 4
    .asciz "!!! Error non-existant cloud id - %i - in snowReposSnowCloud\n"
    .balign 4
    .asciz "!!! Error non-existant cloud id - %i - in snowPrintSnowCloud\n"
    .balign 4
    .asciz "!!! Error non-existant cloud id - %i - in snowFreeSnowCloud\n"
    .balign 4
    .asciz "!!! Error non-existant cloud id - %i - in snowFreeSnowCloud\n"
    .balign 4
ro_200:
    .word 0x3DCCCCCD  # 0.1f
ro_204:
    .word 0x3A83126F  # 0.001f
ro_208:
    .word 0x427FFF00  # 63.999f
ro_20C:
    .word 0x427FFF00  # 63.999f

dll_data
data_0:
    .word 0x00000000
    .word 0xFFCE0000
    .word 0xFFCEFFCE
    .word 0x0064FFCE
    .word 0x00320064
    .word 0xFFCE0032
    .word 0x0000FFCE
    .word 0xFFCE0000
    .word 0x0032FFCE
    .word 0x00640032
    .word 0x00320064
    .word 0x00320032
    .word 0x00000032
data_34:
    .word 0x00000000
    .word 0x00000006
    .word 0x00000002
    .word 0x00000008
    .word 0x00000002
    .word 0x00000010
    .word 0x00000008
    .word 0x00000020
    .word 0x00000028
    .word 0x00000030
data_5C:
    .word 0x00000001
    .word 0x00000002
    .word 0x00000002
    .word 0x00000004
    .word 0x00000003
    .word 0x00000006
    .word 0x00000006
    .word 0x0000000C
    .word 0x0000000C
    .word 0x00000018
    .word 0x00000018
    .word 0x00000020
    .word 0x00000020
    .word 0x00000028
    .word 0x00000028
    .word 0x00000030
    .word 0x00000030
    .word 0x00000038
    .word 0x00000001
    .word 0x00000000
data_AC:
    .word 0x00000001
data_B0:
    .word 0x00000000
data_B4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_C0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_CC:
    .word 0x00000000
data_D0:
    .word 0x00000000
data_D4:
    .word 0x00000000
data_D8:
    .word 0x000000FF
data_DC:
    .word 0x000000FF
data_E0:
    .word 0x000000FF
data_E4:
    .word 0x00000001
data_E8:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_F4:
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
data_100:
    .word 0x00000000
data_104:
    .word 0x00000000
data_108:
    .word 0x00000000  # 0f
data_10C:
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x10
bss_24: .space 0x4
bss_28: .space 0x4
bss_2C: .space 0x4
bss_30: .space 0x10
bss_40: .space 0x4
bss_44: .space 0x4
bss_48: .space 0x14
bss_5C: .space 0x4
bss_60: .space 0x4
bss_64: .space 0x14
bss_78: .space 0x4
bss_7C: .space 0x4
bss_80: .space 0x14
bss_94: .space 0x4
bss_98: .space 0x4
bss_9C: .space 0xC
bss_A8: .space 0x20
bss_C8: .space 0x4
bss_CC: .space 0x4
bss_D0: .space 0x4
bss_D4: .space 0x4
bss_D8: .space 0x8
