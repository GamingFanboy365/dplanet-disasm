# DLL 24 (id 0x18): waterfx ("waterfx dll")
# text 0x1E90, rodata 0x50, data 0x0, bss 0x60
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   waterfx_ctor
dll_dtor   waterfx_dtor
dll_export waterfxUpdate  # 0
dll_export waterfxStep  # 1
dll_export waterfxDraw  # 2
dll_export waterfxAddSplash  # 3
dll_export waterfxAddRing  # 4
dll_export waterfxAddWake  # 5
dll_export waterfxInit  # 6
dll_export waterfxSetRingSize  # 7
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import func_8003CD7C, 0x14
got_func   waterfxInit, 0x18
got_import mmFree, 0x1C
got_import texFree, 0x20
got_func   waterfxAddSplash, 0x24
got_func   waterfxAddRing, 0x28
got_func   waterfxAddWake, 0x2C
got_import D_8008C950, 0x30
got_import D_8008C958, 0x34
got_import dlSetGeometryMode, 0x38
got_import dlSetCombine, 0x3C
got_import dlSetOtherMode, 0x40
got_import dlSetPrimColour, 0x44
got_import camPushTransform, 0x48
got_import dlTriangles, 0x4C
got_import func_8003DB5C, 0x50
got_import mathRnd, 0x54
got_import sinCosF_A, 0x58
got_import sinCosF_B, 0x5C
dll_gp_relocs
    .word waterfx_ctor
    .word waterfx_dtor
    .word waterfxInit
    .word waterfxStep
    .word waterfxUpdate
    .word waterfxDraw
    .word waterfxAddDrops
    .word waterfxAddSplash
    .word waterfxAddWake
    .word waterfxSetRingSize
    .word waterfxAddRing
dll_data_relocs
dll_got_end

dll_text

glabel waterfx_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_mmAlloc($gp)
/* 0020 */ addiu  $a0, $zero, 0x3E80
/* 0024 */ addiu  $a1, $zero, 0x13
/* 0028 */ jalr   $t9
/* 002C */ or     $a2, $zero, $zero
/* 0030 */ beqz   $v0, .L150
/* 0034 */ lw     $gp, 0x18($sp)
/* 0038 */ lw     $at, GOT_bss($gp)
/* 003C */ addiu  $t6, $v0, 0x3C0
/* 0040 */ addiu  $t7, $v0, 0xB40
/* 0044 */ sw     $v0, %lo(bss_4)($at)
/* 0048 */ lw     $at, GOT_bss($gp)
/* 004C */ addiu  $t8, $v0, 0xF00
/* 0050 */ addiu  $t9, $v0, 0x12C0
/* 0054 */ sw     $t6, %lo(bss_C)($at)
/* 0058 */ lw     $at, GOT_bss($gp)
/* 005C */ addiu  $t0, $v0, 0x1A40
/* 0060 */ addiu  $t1, $v0, 0x2300
/* 0064 */ sw     $t7, %lo(bss_14)($at)
/* 0068 */ lw     $at, GOT_bss($gp)
/* 006C */ addiu  $t2, $v0, 0x2A80
/* 0070 */ addiu  $v1, $v0, 0x3200
/* 0074 */ sw     $t8, %lo(bss_1C)($at)
/* 0078 */ lw     $at, GOT_bss($gp)
/* 007C */ addiu  $a0, $zero, 0x56
/* 0080 */ sw     $t9, %lo(bss_0)($at)
/* 0084 */ lw     $at, GOT_bss($gp)
/* 0088 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 008C */ sw     $t0, %lo(bss_8)($at)
/* 0090 */ lw     $at, GOT_bss($gp)
/* 0094 */ sw     $t1, %lo(bss_10)($at)
/* 0098 */ lw     $at, GOT_bss($gp)
/* 009C */ sw     $t2, %lo(bss_18)($at)
/* 00A0 */ lw     $at, GOT_bss($gp)
/* 00A4 */ sw     $v1, %lo(bss_24)($at)
/* 00A8 */ lw     $at, GOT_bss($gp)
/* 00AC */ addiu  $v1, $v1, 0x348
/* 00B0 */ sw     $v1, %lo(bss_2C)($at)
/* 00B4 */ lw     $at, GOT_bss($gp)
/* 00B8 */ addiu  $v1, $v1, 0x398
/* 00BC */ sw     $v1, %lo(bss_3C)($at)
/* 00C0 */ lw     $at, GOT_bss($gp)
/* 00C4 */ addiu  $v1, $v1, 0x258
/* 00C8 */ sw     $v1, %lo(bss_34)($at)
/* 00CC */ lw     $at, GOT_bss($gp)
/* 00D0 */ sw     $zero, %lo(bss_20)($at)
/* 00D4 */ lw     $at, GOT_bss($gp)
/* 00D8 */ sw     $zero, %lo(bss_28)($at)
/* 00DC */ lw     $at, GOT_bss($gp)
/* 00E0 */ sw     $zero, %lo(bss_38)($at)
/* 00E4 */ lw     $at, GOT_bss($gp)
/* 00E8 */ jalr   $t9
/* 00EC */ sw     $zero, %lo(bss_30)($at)
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ addiu  $a0, $zero, 0x59
/* 00F8 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 00FC */ lw     $at, GOT_bss($gp)
/* 0100 */ jalr   $t9
/* 0104 */ sw     $v0, %lo(bss_40)($at)
/* 0108 */ lw     $gp, 0x18($sp)
/* 010C */ addiu  $a0, $zero, 0x22
/* 0110 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 0114 */ lw     $at, GOT_bss($gp)
/* 0118 */ jalr   $t9
/* 011C */ sw     $v0, %lo(bss_44)($at)
/* 0120 */ lw     $gp, 0x18($sp)
/* 0124 */ addiu  $a0, $zero, 0x57
/* 0128 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 012C */ lw     $at, GOT_bss($gp)
/* 0130 */ jalr   $t9
/* 0134 */ sw     $v0, %lo(bss_48)($at)
/* 0138 */ lw     $gp, 0x18($sp)
/* 013C */ lw     $t9, GOT_waterfxInit($gp)
/* 0140 */ lw     $at, GOT_bss($gp)
/* 0144 */ jalr   $t9
/* 0148 */ sw     $v0, %lo(bss_4C)($at)
/* 014C */ lw     $gp, 0x18($sp)
.L150:
/* 0150 */ lw     $ra, 0x1C($sp)
/* 0154 */ addiu  $sp, $sp, 0x20
/* 0158 */ jr     $ra
/* 015C */ nop

glabel waterfx_dtor
/* 0160 */ lui    $gp, 0x0
/* 0164 */ ori    $gp, $gp, 0x0
/* 0168 */ nop
/* 016C */ addiu  $sp, $sp, -0x20
/* 0170 */ sw     $ra, 0x1C($sp)
/* 0174 */ sw     $gp, 0x18($sp)
/* 0178 */ sw     $a0, 0x20($sp)
/* 017C */ lw     $a0, GOT_bss($gp)
/* 0180 */ lw     $a0, %lo(bss_4)($a0)
/* 0184 */ beqz   $a0, .L19C
/* 0188 */ nop
/* 018C */ lw     $t9, GOT_mmFree($gp)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x18($sp)
.L19C:
/* 019C */ lw     $a0, GOT_bss($gp)
/* 01A0 */ lw     $a0, %lo(bss_40)($a0)
/* 01A4 */ beqz   $a0, .L1C4
/* 01A8 */ nop
/* 01AC */ lw     $t9, GOT_texFree($gp)
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x18($sp)
/* 01BC */ lw     $at, GOT_bss($gp)
/* 01C0 */ sw     $zero, %lo(bss_40)($at)
.L1C4:
/* 01C4 */ lw     $a0, GOT_bss($gp)
/* 01C8 */ lw     $a0, %lo(bss_44)($a0)
/* 01CC */ beqz   $a0, .L1EC
/* 01D0 */ nop
/* 01D4 */ lw     $t9, GOT_texFree($gp)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x18($sp)
/* 01E4 */ lw     $at, GOT_bss($gp)
/* 01E8 */ sw     $zero, %lo(bss_44)($at)
.L1EC:
/* 01EC */ lw     $a0, GOT_bss($gp)
/* 01F0 */ lw     $a0, %lo(bss_48)($a0)
/* 01F4 */ beqz   $a0, .L214
/* 01F8 */ nop
/* 01FC */ lw     $t9, GOT_texFree($gp)
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lw     $gp, 0x18($sp)
/* 020C */ lw     $at, GOT_bss($gp)
/* 0210 */ sw     $zero, %lo(bss_48)($at)
.L214:
/* 0214 */ lw     $a0, GOT_bss($gp)
/* 0218 */ lw     $a0, %lo(bss_4C)($a0)
/* 021C */ beql   $a0, $zero, .L240
/* 0220 */ lw     $ra, 0x1C($sp)
/* 0224 */ lw     $t9, GOT_texFree($gp)
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x18($sp)
/* 0234 */ lw     $at, GOT_bss($gp)
/* 0238 */ sw     $zero, %lo(bss_4C)($at)
/* 023C */ lw     $ra, 0x1C($sp)
.L240:
/* 0240 */ addiu  $sp, $sp, 0x20
/* 0244 */ jr     $ra
/* 0248 */ nop

# Fills the points and triangles of all water effects.
# export 6
glabel waterfxInit
/* 024C */ lui    $gp, 0x0
/* 0250 */ ori    $gp, $gp, 0x0
/* 0254 */ nop
/* 0258 */ addiu  $sp, $sp, -0x8
/* 025C */ sw     $s0, 0x4($sp)
/* 0260 */ lw     $v0, GOT_bss($gp)
/* 0264 */ lw     $at, GOT_ro($gp)
/* 0268 */ lw     $t0, GOT_bss($gp)
/* 026C */ mtc1   $zero, $f0
/* 0270 */ or     $a3, $zero, $zero
/* 0274 */ addiu  $a1, $zero, 0x2
/* 0278 */ addiu  $a0, $zero, 0x1
/* 027C */ addiu  $v1, $zero, 0x3
/* 0280 */ lw     $v0, %lo(bss_4)($v0)
/* 0284 */ lwc1   $f2, %lo(ro_2C)($at)
/* 0288 */ addiu  $t0, $t0, %lo(bss_24)
.L28C:
/* 028C */ sb     $v1, 0x1($v0)
/* 0290 */ sb     $a0, 0x2($v0)
/* 0294 */ sb     $zero, 0x3($v0)
/* 0298 */ sb     $v1, 0x11($v0)
/* 029C */ sb     $a1, 0x12($v0)
/* 02A0 */ sb     $a0, 0x13($v0)
/* 02A4 */ lw     $t6, 0x0($t0)
/* 02A8 */ addiu  $v0, $v0, 0x20
/* 02AC */ addu   $a2, $a3, $t6
/* 02B0 */ addiu  $a3, $a3, 0x1C
/* 02B4 */ slti   $at, $a3, 0x348
/* 02B8 */ swc1   $f0, 0x0($a2)
/* 02BC */ swc1   $f0, 0x4($a2)
/* 02C0 */ swc1   $f0, 0x8($a2)
/* 02C4 */ swc1   $f0, 0xC($a2)
/* 02C8 */ swc1   $f2, 0x10($a2)
/* 02CC */ bnez   $at, .L28C
/* 02D0 */ sh     $zero, 0x16($a2)
/* 02D4 */ lw     $s0, GOT_bss($gp)
/* 02D8 */ lw     $t5, GOT_bss($gp)
/* 02DC */ or     $t0, $zero, $zero
/* 02E0 */ addiu  $t3, $zero, 0xC
/* 02E4 */ or     $t4, $zero, $zero
/* 02E8 */ addiu  $s0, $s0, %lo(bss_2C)
/* 02EC */ addiu  $t5, $t5, %lo(bss_C)
.L2F0:
/* 02F0 */ lw     $t1, 0x0($t5)
/* 02F4 */ sll    $t7, $t0, 4
/* 02F8 */ sll    $t8, $t3, 4
/* 02FC */ addu   $v0, $t7, $t1
/* 0300 */ addu   $t2, $t8, $t1
/* 0304 */ sltu   $at, $v0, $t2
/* 0308 */ beqz   $at, .L344
/* 030C */ or     $a2, $zero, $zero
.L310:
/* 0310 */ addiu  $a3, $a2, 0x1
/* 0314 */ addiu  $t1, $a2, 0x2
/* 0318 */ addiu  $v0, $v0, 0x20
/* 031C */ sb     $a2, -0x1F($v0)
/* 0320 */ addiu  $t9, $a2, 0x3
/* 0324 */ sltu   $at, $v0, $t2
/* 0328 */ sb     $t1, -0x1D($v0)
/* 032C */ sb     $a3, -0x1E($v0)
/* 0330 */ sb     $t9, -0xE($v0)
/* 0334 */ sb     $t1, -0xD($v0)
/* 0338 */ sb     $a3, -0xF($v0)
/* 033C */ bnez   $at, .L310
/* 0340 */ or     $a2, $t1, $zero
.L344:
/* 0344 */ lw     $t6, 0x0($s0)
/* 0348 */ addiu  $t0, $t0, 0xC
/* 034C */ addiu  $t3, $t3, 0xC
/* 0350 */ addu   $v0, $t4, $t6
/* 0354 */ addiu  $t4, $t4, 0x5C
/* 0358 */ slti   $at, $t4, 0x398
/* 035C */ swc1   $f0, 0x0($v0)
/* 0360 */ swc1   $f0, 0x4($v0)
/* 0364 */ swc1   $f0, 0x8($v0)
/* 0368 */ sh     $zero, 0x54($v0)
/* 036C */ bnez   $at, .L2F0
/* 0370 */ sb     $zero, 0x58($v0)
/* 0374 */ lw     $v0, GOT_bss($gp)
/* 0378 */ lw     $t0, GOT_bss($gp)
/* 037C */ or     $a3, $zero, $zero
/* 0380 */ lw     $v0, %lo(bss_1C)($v0)
/* 0384 */ addiu  $t0, $t0, %lo(bss_34)
.L388:
/* 0388 */ sb     $v1, 0x1($v0)
/* 038C */ sb     $a0, 0x2($v0)
/* 0390 */ sb     $zero, 0x3($v0)
/* 0394 */ sb     $v1, 0x11($v0)
/* 0398 */ sb     $a1, 0x12($v0)
/* 039C */ sb     $a0, 0x13($v0)
/* 03A0 */ lw     $t7, 0x0($t0)
/* 03A4 */ addiu  $v0, $v0, 0x20
/* 03A8 */ addu   $a2, $a3, $t7
/* 03AC */ addiu  $a3, $a3, 0x1C
/* 03B0 */ slti   $at, $a3, 0x348
/* 03B4 */ swc1   $f0, 0x0($a2)
/* 03B8 */ swc1   $f0, 0x4($a2)
/* 03BC */ swc1   $f0, 0x8($a2)
/* 03C0 */ swc1   $f0, 0xC($a2)
/* 03C4 */ swc1   $f2, 0x10($a2)
/* 03C8 */ sh     $zero, 0x14($a2)
/* 03CC */ bnez   $at, .L388
/* 03D0 */ sh     $zero, 0x16($a2)
/* 03D4 */ lw     $v0, GOT_bss($gp)
/* 03D8 */ lw     $t1, GOT_bss($gp)
/* 03DC */ addiu  $t2, $zero, -0x1
/* 03E0 */ lw     $v0, %lo(bss_14)($v0)
/* 03E4 */ addiu  $t1, $t1, %lo(bss_3C)
/* 03E8 */ addiu  $t0, $zero, 0x28
/* 03EC */ sb     $zero, 0x1($v0)
/* 03F0 */ sb     $a0, 0x2($v0)
/* 03F4 */ sb     $v1, 0x3($v0)
/* 03F8 */ sb     $zero, 0x11($v0)
/* 03FC */ sb     $v1, 0x12($v0)
/* 0400 */ sb     $a1, 0x13($v0)
/* 0404 */ lw     $a3, 0x0($t1)
/* 0408 */ addiu  $a2, $zero, 0x258
/* 040C */ addiu  $v0, $v0, 0x40
/* 0410 */ sb     $t2, 0x12($a3)
/* 0414 */ swc1   $f0, 0x0($a3)
/* 0418 */ swc1   $f0, 0x4($a3)
/* 041C */ sh     $zero, 0x10($a3)
/* 0420 */ swc1   $f0, 0x8($a3)
/* 0424 */ swc1   $f0, 0xC($a3)
/* 0428 */ sb     $a1, -0xD($v0)
/* 042C */ sb     $v1, -0xE($v0)
/* 0430 */ sb     $zero, -0xF($v0)
/* 0434 */ sb     $v1, -0x1D($v0)
/* 0438 */ sb     $a0, -0x1E($v0)
/* 043C */ sb     $zero, -0x1F($v0)
/* 0440 */ lw     $a3, 0x0($t1)
/* 0444 */ addiu  $a3, $a3, 0x14
/* 0448 */ swc1   $f0, 0xC($a3)
/* 044C */ swc1   $f0, 0x8($a3)
/* 0450 */ sh     $zero, 0x10($a3)
/* 0454 */ swc1   $f0, 0x4($a3)
/* 0458 */ swc1   $f0, 0x0($a3)
/* 045C */ sb     $t2, 0x12($a3)
.L460:
/* 0460 */ sb     $zero, 0x1($v0)
/* 0464 */ sb     $a0, 0x2($v0)
/* 0468 */ sb     $v1, 0x3($v0)
/* 046C */ sb     $zero, 0x11($v0)
/* 0470 */ sb     $v1, 0x12($v0)
/* 0474 */ sb     $a1, 0x13($v0)
/* 0478 */ lw     $t8, 0x0($t1)
/* 047C */ addiu  $v0, $v0, 0x80
/* 0480 */ addu   $a3, $t0, $t8
/* 0484 */ sb     $t2, 0x12($a3)
/* 0488 */ swc1   $f0, 0x0($a3)
/* 048C */ swc1   $f0, 0x4($a3)
/* 0490 */ sh     $zero, 0x10($a3)
/* 0494 */ swc1   $f0, 0x8($a3)
/* 0498 */ swc1   $f0, 0xC($a3)
/* 049C */ sb     $a1, -0x4D($v0)
/* 04A0 */ sb     $v1, -0x4E($v0)
/* 04A4 */ sb     $zero, -0x4F($v0)
/* 04A8 */ sb     $v1, -0x5D($v0)
/* 04AC */ sb     $a0, -0x5E($v0)
/* 04B0 */ sb     $zero, -0x5F($v0)
/* 04B4 */ lw     $t9, 0x0($t1)
/* 04B8 */ addu   $a3, $t0, $t9
/* 04BC */ swc1   $f0, 0x20($a3)
/* 04C0 */ swc1   $f0, 0x1C($a3)
/* 04C4 */ sh     $zero, 0x24($a3)
/* 04C8 */ swc1   $f0, 0x18($a3)
/* 04CC */ swc1   $f0, 0x14($a3)
/* 04D0 */ sb     $t2, 0x26($a3)
/* 04D4 */ sb     $a1, -0x2D($v0)
/* 04D8 */ sb     $v1, -0x2E($v0)
/* 04DC */ sb     $zero, -0x2F($v0)
/* 04E0 */ sb     $v1, -0x3D($v0)
/* 04E4 */ sb     $a0, -0x3E($v0)
/* 04E8 */ sb     $zero, -0x3F($v0)
/* 04EC */ lw     $t6, 0x0($t1)
/* 04F0 */ addiu  $a3, $a3, 0x14
/* 04F4 */ addu   $a3, $t0, $t6
/* 04F8 */ swc1   $f0, 0x34($a3)
/* 04FC */ swc1   $f0, 0x30($a3)
/* 0500 */ sh     $zero, 0x38($a3)
/* 0504 */ swc1   $f0, 0x2C($a3)
/* 0508 */ swc1   $f0, 0x28($a3)
/* 050C */ sb     $t2, 0x3A($a3)
/* 0510 */ sb     $a1, -0xD($v0)
/* 0514 */ sb     $v1, -0xE($v0)
/* 0518 */ sb     $zero, -0xF($v0)
/* 051C */ sb     $v1, -0x1D($v0)
/* 0520 */ sb     $a0, -0x1E($v0)
/* 0524 */ sb     $zero, -0x1F($v0)
/* 0528 */ lw     $t7, 0x0($t1)
/* 052C */ addiu  $a3, $a3, 0x28
/* 0530 */ addu   $a3, $t0, $t7
/* 0534 */ addiu  $t0, $t0, 0x50
/* 0538 */ addiu  $a3, $a3, 0x3C
/* 053C */ swc1   $f0, 0xC($a3)
/* 0540 */ swc1   $f0, 0x8($a3)
/* 0544 */ sh     $zero, 0x10($a3)
/* 0548 */ swc1   $f0, 0x4($a3)
/* 054C */ swc1   $f0, 0x0($a3)
/* 0550 */ bne    $t0, $a2, .L460
/* 0554 */ sb     $t2, 0x12($a3)
/* 0558 */ lw     $s0, 0x4($sp)
/* 055C */ jr     $ra
/* 0560 */ addiu  $sp, $sp, 0x8

# Splash and ring at each foot that touches the water, and a wake when moving.
# export 1
glabel waterfxStep
/* 0564 */ lui    $gp, 0x0
/* 0568 */ ori    $gp, $gp, 0x0
/* 056C */ nop
/* 0570 */ addiu  $sp, $sp, -0x68
/* 0574 */ sw     $s4, 0x58($sp)
/* 0578 */ sw     $s3, 0x54($sp)
/* 057C */ sw     $s2, 0x50($sp)
/* 0580 */ sw     $a1, 0x6C($sp)
/* 0584 */ andi   $t6, $a1, 0xFFFF
/* 0588 */ or     $a1, $t6, $zero
/* 058C */ or     $s2, $a0, $zero
/* 0590 */ or     $s3, $a3, $zero
/* 0594 */ or     $s4, $a2, $zero
/* 0598 */ sw     $ra, 0x64($sp)
/* 059C */ sw     $gp, 0x60($sp)
/* 05A0 */ sw     $s5, 0x5C($sp)
/* 05A4 */ sw     $s1, 0x4C($sp)
/* 05A8 */ sw     $s0, 0x48($sp)
/* 05AC */ sdc1   $f28, 0x40($sp)
/* 05B0 */ sdc1   $f26, 0x38($sp)
/* 05B4 */ sdc1   $f24, 0x30($sp)
/* 05B8 */ sdc1   $f22, 0x28($sp)
/* 05BC */ sdc1   $f20, 0x20($sp)
/* 05C0 */ beqz   $a1, .L668
/* 05C4 */ or     $s0, $zero, $zero
/* 05C8 */ lui    $at, 0x4120
/* 05CC */ mtc1   $at, $f28
/* 05D0 */ mtc1   $zero, $f26
/* 05D4 */ addiu  $s5, $zero, 0xC
.L5D8:
/* 05D8 */ andi   $t7, $a1, 0x1
/* 05DC */ beqz   $t7, .L654
/* 05E0 */ or     $s1, $a1, $zero
/* 05E4 */ multu  $s0, $s5
/* 05E8 */ lwc1   $f20, 0x1B0($s3)
/* 05EC */ c.lt.s $f20, $f28
/* 05F0 */ mflo   $t8
/* 05F4 */ addu   $v0, $s4, $t8
/* 05F8 */ lwc1   $f22, 0x0($v0)
/* 05FC */ bc1f   .L628
/* 0600 */ lwc1   $f24, 0x8($v0)
/* 0604 */ lw     $t9, GOT_waterfxAddSplash($gp)
/* 0608 */ lwc1   $f4, 0x10($s2)
/* 060C */ mfc1   $a2, $f24
/* 0610 */ mfc1   $a3, $f26
/* 0614 */ mov.s  $f12, $f22
/* 0618 */ jalr   $t9
/* 061C */ add.s  $f14, $f4, $f20
/* 0620 */ lw     $gp, 0x60($sp)
/* 0624 */ lwc1   $f20, 0x1B0($s3)
.L628:
/* 0628 */ lwc1   $f6, 0x10($s2)
/* 062C */ lh     $a3, 0x0($s2)
/* 0630 */ addiu  $t9, $zero, 0x3
/* 0634 */ sw     $t9, 0x14($sp)
/* 0638 */ lw     $t9, GOT_waterfxAddRing($gp)
/* 063C */ mfc1   $a2, $f24
/* 0640 */ swc1   $f26, 0x10($sp)
/* 0644 */ mov.s  $f12, $f22
/* 0648 */ jalr   $t9
/* 064C */ add.s  $f14, $f6, $f20
/* 0650 */ lw     $gp, 0x60($sp)
.L654:
/* 0654 */ srl    $a1, $s1, 1
/* 0658 */ andi   $t0, $a1, 0xFFFF
/* 065C */ or     $a1, $t0, $zero
/* 0660 */ bnez   $t0, .L5D8
/* 0664 */ addiu  $s0, $s0, 0x1
.L668:
/* 0668 */ lw     $at, GOT_ro($gp)
/* 066C */ lwc1   $f10, 0x78($sp)
/* 0670 */ mtc1   $zero, $f26
/* 0674 */ lwc1   $f8, %lo(ro_30)($at)
/* 0678 */ c.lt.s $f8, $f10
/* 067C */ nop
/* 0680 */ bc1fl  .L6B4
/* 0684 */ lw     $ra, 0x64($sp)
/* 0688 */ lw     $t9, GOT_waterfxAddWake($gp)
/* 068C */ lwc1   $f16, 0x10($s2)
/* 0690 */ lwc1   $f18, 0x1B0($s3)
/* 0694 */ lwc1   $f12, 0xC($s2)
/* 0698 */ lw     $a2, 0x14($s2)
/* 069C */ lh     $a3, 0x0($s2)
/* 06A0 */ swc1   $f26, 0x10($sp)
/* 06A4 */ jalr   $t9
/* 06A8 */ add.s  $f14, $f16, $f18
/* 06AC */ lw     $gp, 0x60($sp)
/* 06B0 */ lw     $ra, 0x64($sp)
.L6B4:
/* 06B4 */ ldc1   $f20, 0x20($sp)
/* 06B8 */ ldc1   $f22, 0x28($sp)
/* 06BC */ ldc1   $f24, 0x30($sp)
/* 06C0 */ ldc1   $f26, 0x38($sp)
/* 06C4 */ ldc1   $f28, 0x40($sp)
/* 06C8 */ lw     $s0, 0x48($sp)
/* 06CC */ lw     $s1, 0x4C($sp)
/* 06D0 */ lw     $s2, 0x50($sp)
/* 06D4 */ lw     $s3, 0x54($sp)
/* 06D8 */ lw     $s4, 0x58($sp)
/* 06DC */ lw     $s5, 0x5C($sp)
/* 06E0 */ jr     $ra
/* 06E4 */ addiu  $sp, $sp, 0x68

# Per frame: grows, fades and moves rings, splashes, drops and wakes.
# export 0
glabel waterfxUpdate
/* 06E8 */ lui    $gp, 0x0
/* 06EC */ ori    $gp, $gp, 0x0
/* 06F0 */ nop
/* 06F4 */ addiu  $sp, $sp, -0x88
/* 06F8 */ sw     $ra, 0x44($sp)
/* 06FC */ sw     $gp, 0x40($sp)
/* 0700 */ sw     $s3, 0x3C($sp)
/* 0704 */ sw     $s2, 0x38($sp)
/* 0708 */ sw     $s1, 0x34($sp)
/* 070C */ sw     $s0, 0x30($sp)
/* 0710 */ sdc1   $f22, 0x28($sp)
/* 0714 */ sdc1   $f20, 0x20($sp)
/* 0718 */ lw     $at, GOT_ro($gp)
/* 071C */ lw     $a2, GOT_bss($gp)
/* 0720 */ lw     $a1, GOT_bss($gp)
/* 0724 */ or     $v1, $zero, $zero
/* 0728 */ lw     $ra, GOT_D_8008C950($gp)
/* 072C */ lw     $t1, GOT_D_8008C958($gp)
/* 0730 */ lwc1   $f0, %lo(ro_34)($at)
/* 0734 */ addiu  $a2, $a2, %lo(bss_24)
/* 0738 */ addiu  $a1, $a1, %lo(bss_20)
/* 073C */ lw     $t6, 0x0($a2)
.L740:
/* 0740 */ addu   $v0, $v1, $t6
/* 0744 */ lh     $a0, 0x16($v0)
/* 0748 */ addiu  $v1, $v1, 0x1C
/* 074C */ slti   $at, $v1, 0x348
/* 0750 */ beqz   $a0, .L7A0
/* 0754 */ nop
/* 0758 */ lwc1   $f6, 0x0($t1)
/* 075C */ lwc1   $f4, 0x10($v0)
/* 0760 */ lh     $t8, 0x18($v0)
/* 0764 */ mul.s  $f8, $f0, $f6
/* 0768 */ add.s  $f10, $f4, $f8
/* 076C */ swc1   $f10, 0x10($v0)
/* 0770 */ lbu    $t7, 0x0($ra)
/* 0774 */ multu  $t7, $t8
/* 0778 */ mflo   $t9
/* 077C */ subu   $t6, $a0, $t9
/* 0780 */ sh     $t6, 0x16($v0)
/* 0784 */ lh     $t7, 0x16($v0)
/* 0788 */ bgez   $t7, .L7A0
/* 078C */ nop
/* 0790 */ sh     $zero, 0x16($v0)
/* 0794 */ lw     $t8, 0x0($a1)
/* 0798 */ addiu  $t9, $t8, -0x1
/* 079C */ sw     $t9, 0x0($a1)
.L7A0:
/* 07A0 */ bnel   $at, $zero, .L740
/* 07A4 */ lw     $t6, 0x0($a2)
/* 07A8 */ lui    $at, 0x42C8
/* 07AC */ mtc1   $at, $f20
/* 07B0 */ lui    $at, 0x43C8
/* 07B4 */ lw     $s3, GOT_bss($gp)
/* 07B8 */ lw     $s2, GOT_bss($gp)
/* 07BC */ lw     $t5, GOT_bss($gp)
/* 07C0 */ mtc1   $at, $f12
/* 07C4 */ lui    $at, 0x3F80
/* 07C8 */ mtc1   $at, $f2
/* 07CC */ mtc1   $zero, $f22
/* 07D0 */ or     $t3, $zero, $zero
/* 07D4 */ or     $t4, $zero, $zero
/* 07D8 */ addiu  $t2, $zero, 0xE
/* 07DC */ addiu  $a3, $zero, 0xC
/* 07E0 */ addiu  $s3, $s3, %lo(bss_8)
/* 07E4 */ addiu  $s2, $s2, %lo(bss_2C)
/* 07E8 */ addiu  $t5, $t5, %lo(bss_28)
.L7EC:
/* 07EC */ lw     $t6, 0x0($s2)
/* 07F0 */ lui    $at, 0x437F
/* 07F4 */ addu   $t0, $t4, $t6
/* 07F8 */ lh     $t7, 0x54($t0)
/* 07FC */ beql   $t7, $zero, .L988
/* 0800 */ addiu  $t3, $t3, 0x1
/* 0804 */ multu  $t3, $t2
/* 0808 */ lw     $t6, 0x0($s3)
/* 080C */ mtc1   $at, $f4
/* 0810 */ mflo   $t8
/* 0814 */ sll    $t9, $t8, 4
/* 0818 */ addu   $a1, $t9, $t6
/* 081C */ lh     $t7, 0x12($a1)
/* 0820 */ mtc1   $t7, $f16
/* 0824 */ nop
/* 0828 */ cvt.s.w $f18, $f16
/* 082C */ div.s  $f0, $f18, $f12
/* 0830 */ c.lt.s $f0, $f22
/* 0834 */ nop
/* 0838 */ bc1fl  .L84C
/* 083C */ c.lt.s $f2, $f0
/* 0840 */ b      .L85C
/* 0844 */ mov.s  $f0, $f22
/* 0848 */ c.lt.s $f2, $f0
.L84C:
/* 084C */ nop
/* 0850 */ bc1f   .L85C
/* 0854 */ nop
/* 0858 */ mov.s  $f0, $f2
.L85C:
/* 085C */ mul.s  $f8, $f0, $f4
/* 0860 */ mtc1   $at, $f6
/* 0864 */ or     $a0, $zero, $zero
/* 0868 */ or     $v0, $a1, $zero
/* 086C */ sub.s  $f10, $f6, $f8
/* 0870 */ trunc.w.s $f16, $f10
/* 0874 */ mfc1   $a2, $f16
/* 0878 */ nop
/* 087C */ sll    $t9, $a2, 16
/* 0880 */ sra    $t6, $t9, 16
/* 0884 */ or     $a2, $t6, $zero
.L888:
/* 0888 */ andi   $t7, $a0, 0x1
/* 088C */ beql   $t7, $zero, .L958
/* 0890 */ addiu  $a0, $a0, 0x1
/* 0894 */ div    $zero, $a0, $a3
/* 0898 */ mfhi   $t8
/* 089C */ sra    $t9, $t8, 1
/* 08A0 */ sll    $t6, $t9, 2
/* 08A4 */ addu   $v1, $t0, $t6
/* 08A8 */ lwc1   $f18, 0xC($v1)
/* 08AC */ lwc1   $f4, 0x0($t1)
/* 08B0 */ lh     $t7, 0x0($v0)
/* 08B4 */ lh     $t9, 0x2($v0)
/* 08B8 */ mul.s  $f6, $f18, $f4
/* 08BC */ bnez   $a3, .L8C8
/* 08C0 */ nop
/* 08C4 */ break  7
.L8C8:
/* 08C8 */ addiu  $at, $zero, -0x1
/* 08CC */ bne    $a3, $at, .L8E0
/* 08D0 */ lui    $at, 0x8000
/* 08D4 */ bne    $a0, $at, .L8E0
/* 08D8 */ nop
/* 08DC */ break  6
.L8E0:
/* 08E0 */ mul.s  $f8, $f6, $f20
/* 08E4 */ trunc.w.s $f10, $f8
/* 08E8 */ mfc1   $t6, $f10
/* 08EC */ nop
/* 08F0 */ addu   $t8, $t7, $t6
/* 08F4 */ sh     $t8, 0x0($v0)
/* 08F8 */ lwc1   $f18, 0x0($t1)
/* 08FC */ lwc1   $f16, 0x24($v1)
/* 0900 */ lh     $t6, 0x4($v0)
/* 0904 */ mul.s  $f4, $f16, $f18
/* 0908 */ nop
/* 090C */ mul.s  $f6, $f4, $f20
/* 0910 */ trunc.w.s $f8, $f6
/* 0914 */ mfc1   $t8, $f8
/* 0918 */ nop
/* 091C */ addu   $t7, $t9, $t8
/* 0920 */ sh     $t7, 0x2($v0)
/* 0924 */ lwc1   $f16, 0x0($t1)
/* 0928 */ lwc1   $f10, 0x3C($v1)
/* 092C */ mul.s  $f18, $f10, $f16
/* 0930 */ nop
/* 0934 */ mul.s  $f4, $f18, $f20
/* 0938 */ trunc.w.s $f6, $f4
/* 093C */ mfc1   $t9, $f6
/* 0940 */ nop
/* 0944 */ sll    $t8, $t9, 16
/* 0948 */ sra    $t7, $t8, 16
/* 094C */ addu   $t9, $t6, $t7
/* 0950 */ sh     $t9, 0x4($v0)
/* 0954 */ addiu  $a0, $a0, 0x1
.L958:
/* 0958 */ sb     $a2, 0xF($v0)
/* 095C */ bne    $a0, $t2, .L888
/* 0960 */ addiu  $v0, $v0, 0x10
/* 0964 */ lh     $t8, 0x12($a1)
/* 0968 */ slti   $at, $t8, 0x191
/* 096C */ bnel   $at, $zero, .L988
/* 0970 */ addiu  $t3, $t3, 0x1
/* 0974 */ sh     $zero, 0x54($t0)
/* 0978 */ lw     $t6, 0x0($t5)
/* 097C */ addiu  $t7, $t6, -0x1
/* 0980 */ sw     $t7, 0x0($t5)
/* 0984 */ addiu  $t3, $t3, 0x1
.L988:
/* 0988 */ slti   $at, $t3, 0xA
/* 098C */ bnez   $at, .L7EC
/* 0990 */ addiu  $t4, $t4, 0x5C
/* 0994 */ lw     $at, GOT_ro($gp)
/* 0998 */ lw     $a2, GOT_bss($gp)
/* 099C */ lw     $a1, GOT_bss($gp)
/* 09A0 */ or     $v1, $zero, $zero
/* 09A4 */ addiu  $t0, $zero, 0x1
/* 09A8 */ addiu  $a3, $zero, 0x5
/* 09AC */ lwc1   $f0, %lo(ro_38)($at)
/* 09B0 */ addiu  $a2, $a2, %lo(bss_34)
/* 09B4 */ addiu  $a1, $a1, %lo(bss_30)
/* 09B8 */ lw     $t9, 0x0($a2)
.L9BC:
/* 09BC */ addu   $v0, $v1, $t9
/* 09C0 */ lh     $a0, 0x14($v0)
/* 09C4 */ addiu  $v1, $v1, 0x1C
/* 09C8 */ slti   $at, $v1, 0x348
/* 09CC */ beqz   $a0, .LA28
/* 09D0 */ nop
/* 09D4 */ lwc1   $f10, 0x0($t1)
/* 09D8 */ lwc1   $f8, 0x10($v0)
/* 09DC */ mul.s  $f16, $f0, $f10
/* 09E0 */ add.s  $f18, $f8, $f16
/* 09E4 */ swc1   $f18, 0x10($v0)
/* 09E8 */ lbu    $t8, 0x0($ra)
/* 09EC */ multu  $t8, $a3
/* 09F0 */ mflo   $t6
/* 09F4 */ subu   $t7, $a0, $t6
/* 09F8 */ sh     $t7, 0x14($v0)
/* 09FC */ lh     $t9, 0x14($v0)
/* 0A00 */ bgezl  $t9, .LA1C
/* 0A04 */ lbu    $t7, 0x18($v0)
/* 0A08 */ sh     $zero, 0x14($v0)
/* 0A0C */ lw     $t8, 0x0($a1)
/* 0A10 */ addiu  $t6, $t8, -0x1
/* 0A14 */ sw     $t6, 0x0($a1)
/* 0A18 */ lbu    $t7, 0x18($v0)
.LA1C:
/* 0A1C */ bnez   $t7, .LA28
/* 0A20 */ nop
/* 0A24 */ sb     $t0, 0x18($v0)
.LA28:
/* 0A28 */ bnel   $at, $zero, .L9BC
/* 0A2C */ lw     $t9, 0x0($a2)
/* 0A30 */ lw     $s1, GOT_bss($gp)
/* 0A34 */ or     $t3, $zero, $zero
/* 0A38 */ or     $t4, $zero, $zero
/* 0A3C */ addiu  $s0, $zero, -0x1
/* 0A40 */ addiu  $s1, $s1, %lo(bss_38)
.LA44:
/* 0A44 */ lw     $t9, GOT_bss($gp)
/* 0A48 */ lw     $t9, %lo(bss_3C)($t9)
/* 0A4C */ addu   $v0, $t4, $t9
/* 0A50 */ lb     $a3, 0x12($v0)
/* 0A54 */ beql   $s0, $a3, .LC4C
/* 0A58 */ addiu  $t3, $t3, 0x1
/* 0A5C */ lwc1   $f4, 0x0($t1)
/* 0A60 */ lwc1   $f6, 0x8($v0)
/* 0A64 */ lwc1   $f10, 0x0($v0)
/* 0A68 */ mul.s  $f0, $f20, $f4
/* 0A6C */ lwc1   $f18, 0xC($v0)
/* 0A70 */ sll    $t8, $a3, 2
/* 0A74 */ subu   $t8, $t8, $a3
/* 0A78 */ lw     $t6, 0x0($s2)
/* 0A7C */ sll    $t8, $t8, 3
/* 0A80 */ subu   $t8, $t8, $a3
/* 0A84 */ mul.s  $f2, $f6, $f0
/* 0A88 */ sll    $t8, $t8, 2
/* 0A8C */ addu   $t0, $t8, $t6
/* 0A90 */ lw     $t8, GOT_bss($gp)
/* 0A94 */ sll    $t9, $t3, 6
/* 0A98 */ lw     $at, GOT_ro($gp)
/* 0A9C */ lw     $t8, %lo(bss_10)($t8)
/* 0AA0 */ mul.s  $f8, $f10, $f2
/* 0AA4 */ lwc1   $f10, 0x4($v0)
/* 0AA8 */ addu   $a1, $t9, $t8
/* 0AAC */ mul.s  $f4, $f18, $f0
/* 0AB0 */ lh     $t7, 0x0($a1)
/* 0AB4 */ lh     $t8, 0x2($a1)
/* 0AB8 */ addiu  $a1, $a1, 0x30
/* 0ABC */ trunc.w.s $f16, $f8
/* 0AC0 */ mul.s  $f8, $f10, $f2
/* 0AC4 */ mfc1   $v1, $f16
/* 0AC8 */ trunc.w.s $f6, $f4
/* 0ACC */ addu   $t9, $t7, $v1
/* 0AD0 */ lh     $t7, -0x2C($a1)
/* 0AD4 */ trunc.w.s $f16, $f8
/* 0AD8 */ mfc1   $a0, $f6
/* 0ADC */ sh     $t9, -0x30($a1)
/* 0AE0 */ addu   $t6, $t8, $a0
/* 0AE4 */ mfc1   $a2, $f16
/* 0AE8 */ lh     $t8, -0x20($a1)
/* 0AEC */ sh     $t6, -0x2E($a1)
/* 0AF0 */ addu   $t9, $t7, $a2
/* 0AF4 */ addu   $t6, $t8, $v1
/* 0AF8 */ lh     $t7, -0x1E($a1)
/* 0AFC */ lh     $t8, -0x1C($a1)
/* 0B00 */ sh     $t9, -0x2C($a1)
/* 0B04 */ sh     $t6, -0x20($a1)
/* 0B08 */ addu   $t9, $t7, $a0
/* 0B0C */ addu   $t6, $t8, $a2
/* 0B10 */ lh     $t7, -0x10($a1)
/* 0B14 */ lh     $t8, -0xE($a1)
/* 0B18 */ sh     $t9, -0x1E($a1)
/* 0B1C */ sh     $t6, -0x1C($a1)
/* 0B20 */ addu   $t9, $t7, $v1
/* 0B24 */ addu   $t6, $t8, $a0
/* 0B28 */ lh     $t7, -0xC($a1)
/* 0B2C */ lh     $t8, 0x0($a1)
/* 0B30 */ sh     $t9, -0x10($a1)
/* 0B34 */ sh     $t6, -0xE($a1)
/* 0B38 */ addu   $t9, $t7, $a2
/* 0B3C */ addu   $t6, $t8, $v1
/* 0B40 */ lh     $t7, 0x2($a1)
/* 0B44 */ lh     $t8, 0x4($a1)
/* 0B48 */ sh     $t9, -0xC($a1)
/* 0B4C */ sh     $t6, 0x0($a1)
/* 0B50 */ addu   $t9, $t7, $a0
/* 0B54 */ addu   $t6, $t8, $a2
/* 0B58 */ sh     $t9, 0x2($a1)
/* 0B5C */ sh     $t6, 0x4($a1)
/* 0B60 */ lwc1   $f4, 0x0($t1)
/* 0B64 */ lwc1   $f18, %lo(ro_3C)($at)
/* 0B68 */ lwc1   $f10, 0xC($v0)
/* 0B6C */ mul.s  $f6, $f18, $f4
/* 0B70 */ add.s  $f8, $f10, $f6
/* 0B74 */ swc1   $f8, 0xC($v0)
/* 0B78 */ lh     $t7, 0x54($t0)
/* 0B7C */ bnel   $t7, $zero, .LC24
/* 0B80 */ lb     $t9, 0x12($v0)
/* 0B84 */ lh     $t9, 0x2($a1)
/* 0B88 */ bgezl  $t9, .LC4C
/* 0B8C */ addiu  $t3, $t3, 0x1
/* 0B90 */ sb     $s0, 0x12($v0)
/* 0B94 */ lw     $t8, 0x0($s1)
/* 0B98 */ or     $a3, $zero, $zero
/* 0B9C */ addiu  $t6, $t8, -0x1
/* 0BA0 */ sw     $t6, 0x0($s1)
/* 0BA4 */ lbu    $t7, 0x58($t0)
/* 0BA8 */ lwc1   $f10, 0x0($t0)
/* 0BAC */ lwc1   $f14, 0x4($t0)
/* 0BB0 */ addiu  $t9, $t7, -0x1
/* 0BB4 */ sb     $t9, 0x58($t0)
/* 0BB8 */ lh     $t8, 0x0($a1)
/* 0BBC */ lh     $t6, 0x4($a1)
/* 0BC0 */ lw     $t9, GOT_waterfxAddRing($gp)
/* 0BC4 */ mtc1   $t8, $f16
/* 0BC8 */ mtc1   $t6, $f6
/* 0BCC */ addiu  $t7, $zero, 0x4
/* 0BD0 */ cvt.s.w $f18, $f16
/* 0BD4 */ cvt.s.w $f8, $f6
/* 0BD8 */ div.s  $f4, $f18, $f20
/* 0BDC */ lwc1   $f18, 0x8($t0)
/* 0BE0 */ sw     $t4, 0x4C($sp)
/* 0BE4 */ sw     $t3, 0x84($sp)
/* 0BE8 */ sw     $t7, 0x14($sp)
/* 0BEC */ swc1   $f22, 0x10($sp)
/* 0BF0 */ div.s  $f16, $f8, $f20
/* 0BF4 */ add.s  $f12, $f4, $f10
/* 0BF8 */ add.s  $f4, $f16, $f18
/* 0BFC */ mfc1   $a2, $f4
/* 0C00 */ jalr   $t9
/* 0C04 */ nop
/* 0C08 */ lw     $gp, 0x40($sp)
/* 0C0C */ addiu  $t2, $zero, 0xE
/* 0C10 */ lw     $t3, 0x84($sp)
/* 0C14 */ lw     $t4, 0x4C($sp)
/* 0C18 */ b      .LC48
/* 0C1C */ lw     $t1, GOT_D_8008C958($gp)
/* 0C20 */ lb     $t9, 0x12($v0)
.LC24:
/* 0C24 */ lw     $t7, 0x0($s3)
/* 0C28 */ multu  $t9, $t2
/* 0C2C */ mflo   $t8
/* 0C30 */ sll    $t6, $t8, 4
/* 0C34 */ addu   $v1, $t6, $t7
/* 0C38 */ lbu    $t9, 0x1F($v1)
/* 0C3C */ addiu  $t8, $zero, 0xFF
/* 0C40 */ subu   $t6, $t8, $t9
/* 0C44 */ sh     $t6, 0x10($v0)
.LC48:
/* 0C48 */ addiu  $t3, $t3, 0x1
.LC4C:
/* 0C4C */ addiu  $at, $zero, 0x1E
/* 0C50 */ bne    $t3, $at, .LA44
/* 0C54 */ addiu  $t4, $t4, 0x14
/* 0C58 */ lw     $ra, 0x44($sp)
/* 0C5C */ ldc1   $f20, 0x20($sp)
/* 0C60 */ ldc1   $f22, 0x28($sp)
/* 0C64 */ lw     $s0, 0x30($sp)
/* 0C68 */ lw     $s1, 0x34($sp)
/* 0C6C */ lw     $s2, 0x38($sp)
/* 0C70 */ lw     $s3, 0x3C($sp)
/* 0C74 */ jr     $ra
/* 0C78 */ addiu  $sp, $sp, 0x88

# Draws rings, splashes, drops and wakes.
# export 2
glabel waterfxDraw
/* 0C7C */ lui    $gp, 0x0
/* 0C80 */ ori    $gp, $gp, 0x0
/* 0C84 */ nop
/* 0C88 */ addiu  $sp, $sp, -0xC8
/* 0C8C */ sw     $s0, 0x34($sp)
/* 0C90 */ lw     $s0, GOT_bss($gp)
/* 0C94 */ sw     $s3, 0x40($sp)
/* 0C98 */ or     $s3, $a0, $zero
/* 0C9C */ sw     $ra, 0x5C($sp)
/* 0CA0 */ sw     $fp, 0x58($sp)
/* 0CA4 */ sw     $gp, 0x54($sp)
/* 0CA8 */ sw     $s7, 0x50($sp)
/* 0CAC */ sw     $s6, 0x4C($sp)
/* 0CB0 */ sw     $s5, 0x48($sp)
/* 0CB4 */ sw     $s4, 0x44($sp)
/* 0CB8 */ sw     $s2, 0x3C($sp)
/* 0CBC */ sw     $s1, 0x38($sp)
/* 0CC0 */ sdc1   $f24, 0x28($sp)
/* 0CC4 */ sdc1   $f22, 0x20($sp)
/* 0CC8 */ sdc1   $f20, 0x18($sp)
/* 0CCC */ sw     $a1, 0xCC($sp)
/* 0CD0 */ addiu  $s0, $s0, %lo(bss_20)
/* 0CD4 */ lw     $t6, 0x0($s0)
/* 0CD8 */ lui    $t1, 0xD900
/* 0CDC */ bnel   $t6, $zero, .LD18
/* 0CE0 */ lw     $v0, 0x0($s3)
/* 0CE4 */ lw     $t7, GOT_bss($gp)
/* 0CE8 */ lw     $t7, %lo(bss_30)($t7)
/* 0CEC */ bnel   $t7, $zero, .LD18
/* 0CF0 */ lw     $v0, 0x0($s3)
/* 0CF4 */ lw     $t8, GOT_bss($gp)
/* 0CF8 */ lw     $t8, %lo(bss_28)($t8)
/* 0CFC */ bnel   $t8, $zero, .LD18
/* 0D00 */ lw     $v0, 0x0($s3)
/* 0D04 */ lw     $t9, GOT_bss($gp)
/* 0D08 */ lw     $t9, %lo(bss_38)($t9)
/* 0D0C */ beql   $t9, $zero, .L1324
/* 0D10 */ lw     $ra, 0x5C($sp)
/* 0D14 */ lw     $v0, 0x0($s3)
.LD18:
/* 0D18 */ lui    $t2, 0x20
/* 0D1C */ ori    $t2, $t2, 0x5
/* 0D20 */ sw     $t2, 0x4($v0)
/* 0D24 */ sw     $t1, 0x0($v0)
/* 0D28 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 0D2C */ or     $a0, $s3, $zero
/* 0D30 */ jalr   $t9
/* 0D34 */ nop
/* 0D38 */ lw     $gp, 0x54($sp)
/* 0D3C */ lw     $v0, 0x0($s3)
/* 0D40 */ lui    $t3, 0xFCFF
/* 0D44 */ lui    $t4, 0xFF10
/* 0D48 */ ori    $t4, $t4, 0xFE3F
/* 0D4C */ ori    $t3, $t3, 0x97FF
/* 0D50 */ sw     $t3, 0x0($v0)
/* 0D54 */ sw     $t4, 0x4($v0)
/* 0D58 */ lw     $t9, GOT_dlSetCombine($gp)
/* 0D5C */ or     $a0, $s3, $zero
/* 0D60 */ jalr   $t9
/* 0D64 */ nop
/* 0D68 */ lw     $gp, 0x54($sp)
/* 0D6C */ lw     $v0, 0x0($s3)
/* 0D70 */ lui    $t5, 0xEF18
/* 0D74 */ lui    $t6, 0x10
/* 0D78 */ ori    $t6, $t6, 0x4B50
/* 0D7C */ ori    $t5, $t5, 0x2C00
/* 0D80 */ sw     $t5, 0x0($v0)
/* 0D84 */ sw     $t6, 0x4($v0)
/* 0D88 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 0D8C */ or     $a0, $s3, $zero
/* 0D90 */ jalr   $t9
/* 0D94 */ nop
/* 0D98 */ lw     $t7, 0x0($s0)
/* 0D9C */ lw     $gp, 0x54($sp)
/* 0DA0 */ or     $s1, $zero, $zero
/* 0DA4 */ beqz   $t7, .LDD8
/* 0DA8 */ or     $s2, $zero, $zero
/* 0DAC */ lui    $s7, 0x8000
/* 0DB0 */ lw     $v0, 0x0($s3)
/* 0DB4 */ lw     $t1, GOT_bss($gp)
/* 0DB8 */ lui    $t9, 0xDE00
/* 0DBC */ addiu  $t8, $v0, 0x8
/* 0DC0 */ sw     $t8, 0x0($s3)
/* 0DC4 */ sw     $t9, 0x0($v0)
/* 0DC8 */ lw     $t1, %lo(bss_40)($t1)
/* 0DCC */ lw     $t2, 0x8($t1)
/* 0DD0 */ addu   $t3, $t2, $s7
/* 0DD4 */ sw     $t3, 0x4($v0)
.LDD8:
/* 0DD8 */ lw     $s6, GOT_bss($gp)
/* 0DDC */ lw     $s5, GOT_bss($gp)
/* 0DE0 */ lw     $s4, GOT_bss($gp)
/* 0DE4 */ lui    $at, 0x3F80
/* 0DE8 */ mtc1   $at, $f22
/* 0DEC */ mtc1   $zero, $f24
/* 0DF0 */ lui    $s7, 0x8000
/* 0DF4 */ addiu  $fp, $sp, 0xAC
/* 0DF8 */ addiu  $s6, $s6, %lo(bss_4)
/* 0DFC */ addiu  $s5, $s5, %lo(bss_0)
/* 0E00 */ addiu  $s4, $s4, %lo(bss_24)
.LE04:
/* 0E04 */ lw     $v0, 0x0($s4)
/* 0E08 */ or     $a0, $s3, $zero
/* 0E0C */ addiu  $a1, $zero, 0xFF
/* 0E10 */ addu   $t4, $v0, $s2
/* 0E14 */ lh     $t5, 0x16($t4)
/* 0E18 */ addiu  $a2, $zero, 0xFF
/* 0E1C */ addu   $s0, $s2, $v0
/* 0E20 */ beql   $t5, $zero, .LEE4
/* 0E24 */ addiu  $s1, $s1, 0x1
/* 0E28 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0E2C */ lh     $t6, 0x16($s0)
/* 0E30 */ addiu  $a3, $zero, 0xFF
/* 0E34 */ jalr   $t9
/* 0E38 */ sw     $t6, 0x10($sp)
/* 0E3C */ lwc1   $f4, 0x0($s0)
/* 0E40 */ lw     $gp, 0x54($sp)
/* 0E44 */ mfc1   $a3, $f22
/* 0E48 */ swc1   $f4, 0xB8($sp)
/* 0E4C */ lwc1   $f6, 0x4($s0)
/* 0E50 */ lw     $t9, GOT_camPushTransform($gp)
/* 0E54 */ or     $a0, $s3, $zero
/* 0E58 */ swc1   $f6, 0xBC($sp)
/* 0E5C */ lwc1   $f8, 0x8($s0)
/* 0E60 */ lw     $a1, 0xCC($sp)
/* 0E64 */ or     $a2, $fp, $zero
/* 0E68 */ swc1   $f8, 0xC0($sp)
/* 0E6C */ lwc1   $f10, 0x10($s0)
/* 0E70 */ swc1   $f10, 0xB4($sp)
/* 0E74 */ lh     $t7, 0x14($s0)
/* 0E78 */ sh     $zero, 0xB0($sp)
/* 0E7C */ sh     $zero, 0xAE($sp)
/* 0E80 */ sw     $zero, 0x14($sp)
/* 0E84 */ swc1   $f24, 0x10($sp)
/* 0E88 */ jalr   $t9
/* 0E8C */ sh     $t7, 0xAC($sp)
/* 0E90 */ lw     $gp, 0x54($sp)
/* 0E94 */ lw     $v0, 0x0($s3)
/* 0E98 */ lui    $t9, 0x100
/* 0E9C */ ori    $t9, $t9, 0x4008
/* 0EA0 */ addiu  $t8, $v0, 0x8
/* 0EA4 */ sw     $t8, 0x0($s3)
/* 0EA8 */ sw     $t9, 0x0($v0)
/* 0EAC */ lw     $t3, 0x0($s5)
/* 0EB0 */ sll    $t2, $s1, 6
/* 0EB4 */ or     $a0, $s3, $zero
/* 0EB8 */ addu   $t4, $t2, $t3
/* 0EBC */ addu   $t5, $t4, $s7
/* 0EC0 */ sw     $t5, 0x4($v0)
/* 0EC4 */ lw     $t9, GOT_dlTriangles($gp)
/* 0EC8 */ lw     $t8, 0x0($s6)
/* 0ECC */ sll    $t7, $s1, 5
/* 0ED0 */ addiu  $a2, $zero, 0x2
/* 0ED4 */ jalr   $t9
/* 0ED8 */ addu   $a1, $t7, $t8
/* 0EDC */ lw     $gp, 0x54($sp)
/* 0EE0 */ addiu  $s1, $s1, 0x1
.LEE4:
/* 0EE4 */ slti   $at, $s1, 0x1E
/* 0EE8 */ bnez   $at, .LE04
/* 0EEC */ addiu  $s2, $s2, 0x1C
/* 0EF0 */ lw     $t9, GOT_bss($gp)
/* 0EF4 */ or     $s1, $zero, $zero
/* 0EF8 */ lw     $t9, %lo(bss_28)($t9)
/* 0EFC */ beqz   $t9, .LF2C
/* 0F00 */ nop
/* 0F04 */ lw     $v0, 0x0($s3)
/* 0F08 */ lw     $t3, GOT_bss($gp)
/* 0F0C */ lui    $t2, 0xDE00
/* 0F10 */ addiu  $t1, $v0, 0x8
/* 0F14 */ sw     $t1, 0x0($s3)
/* 0F18 */ sw     $t2, 0x0($v0)
/* 0F1C */ lw     $t3, %lo(bss_44)($t3)
/* 0F20 */ lw     $t4, 0x8($t3)
/* 0F24 */ addu   $t5, $t4, $s7
/* 0F28 */ sw     $t5, 0x4($v0)
.LF2C:
/* 0F2C */ lw     $at, GOT_ro($gp)
/* 0F30 */ lw     $s6, GOT_bss($gp)
/* 0F34 */ or     $s2, $zero, $zero
/* 0F38 */ lwc1   $f20, %lo(ro_40)($at)
/* 0F3C */ addiu  $s6, $s6, %lo(bss_2C)
.LF40:
/* 0F40 */ lw     $v1, 0x0($s6)
/* 0F44 */ or     $a0, $s3, $zero
/* 0F48 */ addiu  $a1, $zero, 0xFF
/* 0F4C */ addu   $t6, $v1, $s2
/* 0F50 */ lh     $t7, 0x54($t6)
/* 0F54 */ addiu  $a2, $zero, 0xFF
/* 0F58 */ addiu  $a3, $zero, 0xFF
/* 0F5C */ beqz   $t7, .L1030
/* 0F60 */ addu   $s0, $s2, $v1
/* 0F64 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0F68 */ lh     $t8, 0x54($s0)
/* 0F6C */ sll    $s4, $s1, 3
/* 0F70 */ sll    $s5, $s1, 2
/* 0F74 */ subu   $s5, $s5, $s1
/* 0F78 */ subu   $s4, $s4, $s1
/* 0F7C */ sll    $s4, $s4, 1
/* 0F80 */ sll    $s5, $s5, 2
/* 0F84 */ jalr   $t9
/* 0F88 */ sw     $t8, 0x10($sp)
/* 0F8C */ lwc1   $f16, 0x0($s0)
/* 0F90 */ lw     $gp, 0x54($sp)
/* 0F94 */ mfc1   $a3, $f22
/* 0F98 */ swc1   $f16, 0xB8($sp)
/* 0F9C */ lwc1   $f18, 0x4($s0)
/* 0FA0 */ lw     $t9, GOT_camPushTransform($gp)
/* 0FA4 */ or     $a0, $s3, $zero
/* 0FA8 */ swc1   $f18, 0xBC($sp)
/* 0FAC */ lwc1   $f4, 0x8($s0)
/* 0FB0 */ swc1   $f20, 0xB4($sp)
/* 0FB4 */ sh     $zero, 0xAC($sp)
/* 0FB8 */ sh     $zero, 0xB0($sp)
/* 0FBC */ sh     $zero, 0xAE($sp)
/* 0FC0 */ sw     $zero, 0x14($sp)
/* 0FC4 */ swc1   $f24, 0x10($sp)
/* 0FC8 */ lw     $a1, 0xCC($sp)
/* 0FCC */ or     $a2, $fp, $zero
/* 0FD0 */ jalr   $t9
/* 0FD4 */ swc1   $f4, 0xC0($sp)
/* 0FD8 */ lw     $gp, 0x54($sp)
/* 0FDC */ lw     $v0, 0x0($s3)
/* 0FE0 */ lw     $t3, GOT_bss($gp)
/* 0FE4 */ lui    $t1, 0x100
/* 0FE8 */ addiu  $t9, $v0, 0x8
/* 0FEC */ sw     $t9, 0x0($s3)
/* 0FF0 */ ori    $t1, $t1, 0xE01C
/* 0FF4 */ sw     $t1, 0x0($v0)
/* 0FF8 */ lw     $t3, %lo(bss_8)($t3)
/* 0FFC */ sll    $t2, $s4, 4
/* 1000 */ or     $a0, $s3, $zero
/* 1004 */ addu   $t4, $t2, $t3
/* 1008 */ addu   $t5, $t4, $s7
/* 100C */ sw     $t5, 0x4($v0)
/* 1010 */ lw     $t7, GOT_bss($gp)
/* 1014 */ lw     $t9, GOT_dlTriangles($gp)
/* 1018 */ sll    $t6, $s5, 4
/* 101C */ lw     $t7, %lo(bss_C)($t7)
/* 1020 */ addiu  $a2, $zero, 0xC
/* 1024 */ jalr   $t9
/* 1028 */ addu   $a1, $t6, $t7
/* 102C */ lw     $gp, 0x54($sp)
.L1030:
/* 1030 */ addiu  $s1, $s1, 0x1
/* 1034 */ slti   $at, $s1, 0xA
/* 1038 */ bnez   $at, .LF40
/* 103C */ addiu  $s2, $s2, 0x5C
/* 1040 */ lw     $t8, GOT_bss($gp)
/* 1044 */ or     $a0, $s3, $zero
/* 1048 */ addiu  $a1, $zero, 0xFF
/* 104C */ lw     $t8, %lo(bss_38)($t8)
/* 1050 */ addiu  $a2, $zero, 0xFF
/* 1054 */ beqz   $t8, .L109C
/* 1058 */ nop
/* 105C */ lw     $v0, 0x0($s3)
/* 1060 */ lw     $t2, GOT_bss($gp)
/* 1064 */ lui    $t1, 0xDE00
/* 1068 */ addiu  $t9, $v0, 0x8
/* 106C */ sw     $t9, 0x0($s3)
/* 1070 */ sw     $t1, 0x0($v0)
/* 1074 */ lw     $t2, %lo(bss_48)($t2)
/* 1078 */ lw     $t3, 0x8($t2)
/* 107C */ addu   $t4, $t3, $s7
/* 1080 */ sw     $t4, 0x4($v0)
/* 1084 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1088 */ addiu  $t5, $zero, 0xB4
/* 108C */ sw     $t5, 0x10($sp)
/* 1090 */ jalr   $t9
/* 1094 */ addiu  $a3, $zero, 0xFF
/* 1098 */ lw     $gp, 0x54($sp)
.L109C:
/* 109C */ lw     $s5, GOT_bss($gp)
/* 10A0 */ or     $s1, $zero, $zero
/* 10A4 */ or     $s0, $zero, $zero
/* 10A8 */ addiu  $s4, $zero, -0x1
/* 10AC */ addiu  $s2, $zero, 0x5C
/* 10B0 */ addiu  $s5, $s5, %lo(bss_3C)
.L10B4:
/* 10B4 */ lw     $t0, 0x0($s5)
/* 10B8 */ addu   $v0, $t0, $s0
/* 10BC */ lb     $t6, 0x12($v0)
/* 10C0 */ beql   $s4, $t6, .L11B0
/* 10C4 */ addiu  $s1, $s1, 0x1
/* 10C8 */ lh     $t7, 0x10($v0)
/* 10CC */ addu   $v0, $s0, $t0
/* 10D0 */ beql   $t7, $zero, .L11B0
/* 10D4 */ addiu  $s1, $s1, 0x1
/* 10D8 */ lb     $t8, 0x12($v0)
/* 10DC */ lw     $v1, 0x0($s6)
/* 10E0 */ mfc1   $a3, $f22
/* 10E4 */ multu  $t8, $s2
/* 10E8 */ or     $a0, $s3, $zero
/* 10EC */ lw     $a1, 0xCC($sp)
/* 10F0 */ or     $a2, $fp, $zero
/* 10F4 */ mflo   $t9
/* 10F8 */ addu   $t1, $v1, $t9
/* 10FC */ lwc1   $f6, 0x0($t1)
/* 1100 */ lw     $t9, GOT_camPushTransform($gp)
/* 1104 */ swc1   $f6, 0xB8($sp)
/* 1108 */ lb     $t2, 0x12($v0)
/* 110C */ multu  $t2, $s2
/* 1110 */ mflo   $t3
/* 1114 */ addu   $t4, $v1, $t3
/* 1118 */ lwc1   $f8, 0x4($t4)
/* 111C */ swc1   $f8, 0xBC($sp)
/* 1120 */ lb     $t5, 0x12($v0)
/* 1124 */ multu  $t5, $s2
/* 1128 */ mflo   $t6
/* 112C */ addu   $t7, $v1, $t6
/* 1130 */ lwc1   $f10, 0x8($t7)
/* 1134 */ swc1   $f20, 0xB4($sp)
/* 1138 */ sh     $zero, 0xAC($sp)
/* 113C */ sh     $zero, 0xB0($sp)
/* 1140 */ sh     $zero, 0xAE($sp)
/* 1144 */ sw     $zero, 0x14($sp)
/* 1148 */ swc1   $f24, 0x10($sp)
/* 114C */ jalr   $t9
/* 1150 */ swc1   $f10, 0xC0($sp)
/* 1154 */ lw     $gp, 0x54($sp)
/* 1158 */ lw     $v0, 0x0($s3)
/* 115C */ lw     $t3, GOT_bss($gp)
/* 1160 */ lui    $t9, 0x100
/* 1164 */ addiu  $t8, $v0, 0x8
/* 1168 */ sw     $t8, 0x0($s3)
/* 116C */ ori    $t9, $t9, 0x4008
/* 1170 */ sw     $t9, 0x0($v0)
/* 1174 */ lw     $t3, %lo(bss_10)($t3)
/* 1178 */ sll    $t2, $s1, 6
/* 117C */ or     $a0, $s3, $zero
/* 1180 */ addu   $t4, $t2, $t3
/* 1184 */ addu   $t5, $t4, $s7
/* 1188 */ sw     $t5, 0x4($v0)
/* 118C */ lw     $t8, GOT_bss($gp)
/* 1190 */ lw     $t9, GOT_dlTriangles($gp)
/* 1194 */ sll    $t7, $s1, 5
/* 1198 */ lw     $t8, %lo(bss_14)($t8)
/* 119C */ addiu  $a2, $zero, 0x2
/* 11A0 */ jalr   $t9
/* 11A4 */ addu   $a1, $t7, $t8
/* 11A8 */ lw     $gp, 0x54($sp)
/* 11AC */ addiu  $s1, $s1, 0x1
.L11B0:
/* 11B0 */ slti   $at, $s1, 0x1E
/* 11B4 */ bnez   $at, .L10B4
/* 11B8 */ addiu  $s0, $s0, 0x14
/* 11BC */ lw     $t9, GOT_bss($gp)
/* 11C0 */ or     $s1, $zero, $zero
/* 11C4 */ or     $s2, $zero, $zero
/* 11C8 */ lw     $t9, %lo(bss_30)($t9)
/* 11CC */ beqz   $t9, .L11FC
/* 11D0 */ nop
/* 11D4 */ lw     $v0, 0x0($s3)
/* 11D8 */ lw     $t3, GOT_bss($gp)
/* 11DC */ lui    $t2, 0xDE00
/* 11E0 */ addiu  $t1, $v0, 0x8
/* 11E4 */ sw     $t1, 0x0($s3)
/* 11E8 */ sw     $t2, 0x0($v0)
/* 11EC */ lw     $t3, %lo(bss_4C)($t3)
/* 11F0 */ lw     $t4, 0x8($t3)
/* 11F4 */ addu   $t5, $t4, $s7
/* 11F8 */ sw     $t5, 0x4($v0)
.L11FC:
/* 11FC */ lw     $s6, GOT_bss($gp)
/* 1200 */ lw     $s5, GOT_bss($gp)
/* 1204 */ lw     $s4, GOT_bss($gp)
/* 1208 */ addiu  $s6, $s6, %lo(bss_1C)
/* 120C */ addiu  $s5, $s5, %lo(bss_18)
/* 1210 */ addiu  $s4, $s4, %lo(bss_34)
.L1214:
/* 1214 */ lw     $v0, 0x0($s4)
/* 1218 */ addu   $v1, $v0, $s2
/* 121C */ lh     $t6, 0x14($v1)
/* 1220 */ beql   $t6, $zero, .L1304
/* 1224 */ addiu  $s1, $s1, 0x1
/* 1228 */ lbu    $t7, 0x18($v1)
/* 122C */ addu   $s0, $s2, $v0
/* 1230 */ or     $a0, $s3, $zero
/* 1234 */ bnez   $t7, .L1300
/* 1238 */ addiu  $a1, $zero, 0xFF
/* 123C */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1240 */ lh     $t8, 0x14($s0)
/* 1244 */ addiu  $a2, $zero, 0xFF
/* 1248 */ addiu  $a3, $zero, 0xFF
/* 124C */ jalr   $t9
/* 1250 */ sw     $t8, 0x10($sp)
/* 1254 */ lwc1   $f16, 0x0($s0)
/* 1258 */ lw     $gp, 0x54($sp)
/* 125C */ mfc1   $a3, $f22
/* 1260 */ swc1   $f16, 0xB8($sp)
/* 1264 */ lwc1   $f18, 0x4($s0)
/* 1268 */ or     $a0, $s3, $zero
/* 126C */ lw     $a1, 0xCC($sp)
/* 1270 */ swc1   $f18, 0xBC($sp)
/* 1274 */ lwc1   $f4, 0x8($s0)
/* 1278 */ or     $a2, $fp, $zero
/* 127C */ swc1   $f4, 0xC0($sp)
/* 1280 */ lwc1   $f6, 0x10($s0)
/* 1284 */ swc1   $f6, 0xB4($sp)
/* 1288 */ lh     $t9, 0x16($s0)
/* 128C */ sh     $zero, 0xB0($sp)
/* 1290 */ sh     $zero, 0xAE($sp)
/* 1294 */ sh     $t9, 0xAC($sp)
/* 1298 */ lw     $t9, GOT_camPushTransform($gp)
/* 129C */ sw     $zero, 0x14($sp)
/* 12A0 */ swc1   $f24, 0x10($sp)
/* 12A4 */ jalr   $t9
/* 12A8 */ nop
/* 12AC */ lw     $gp, 0x54($sp)
/* 12B0 */ lw     $v0, 0x0($s3)
/* 12B4 */ lui    $t2, 0x100
/* 12B8 */ ori    $t2, $t2, 0x4008
/* 12BC */ addiu  $t1, $v0, 0x8
/* 12C0 */ sw     $t1, 0x0($s3)
/* 12C4 */ sw     $t2, 0x0($v0)
/* 12C8 */ lw     $t5, 0x0($s5)
/* 12CC */ sll    $t4, $s1, 6
/* 12D0 */ addu   $t6, $t4, $t5
/* 12D4 */ addu   $t7, $t6, $s7
/* 12D8 */ sw     $t7, 0x4($v0)
/* 12DC */ lw     $t1, 0x0($s6)
/* 12E0 */ sll    $t9, $s1, 5
/* 12E4 */ or     $a0, $s3, $zero
/* 12E8 */ addu   $a1, $t9, $t1
/* 12EC */ lw     $t9, GOT_dlTriangles($gp)
/* 12F0 */ addiu  $a2, $zero, 0x2
/* 12F4 */ jalr   $t9
/* 12F8 */ nop
/* 12FC */ lw     $gp, 0x54($sp)
.L1300:
/* 1300 */ addiu  $s1, $s1, 0x1
.L1304:
/* 1304 */ addiu  $at, $zero, 0x1E
/* 1308 */ bne    $s1, $at, .L1214
/* 130C */ addiu  $s2, $s2, 0x1C
/* 1310 */ lw     $t9, GOT_func_8003DB5C($gp)
/* 1314 */ jalr   $t9
/* 1318 */ nop
/* 131C */ lw     $gp, 0x54($sp)
/* 1320 */ lw     $ra, 0x5C($sp)
.L1324:
/* 1324 */ ldc1   $f20, 0x18($sp)
/* 1328 */ ldc1   $f22, 0x20($sp)
/* 132C */ ldc1   $f24, 0x28($sp)
/* 1330 */ lw     $s0, 0x34($sp)
/* 1334 */ lw     $s1, 0x38($sp)
/* 1338 */ lw     $s2, 0x3C($sp)
/* 133C */ lw     $s3, 0x40($sp)
/* 1340 */ lw     $s4, 0x44($sp)
/* 1344 */ lw     $s5, 0x48($sp)
/* 1348 */ lw     $s6, 0x4C($sp)
/* 134C */ lw     $s7, 0x50($sp)
/* 1350 */ lw     $fp, 0x58($sp)
/* 1354 */ jr     $ra
/* 1358 */ addiu  $sp, $sp, 0xC8

# Adds some drops to a splash.
glabel waterfxAddDrops
/* 135C */ lui    $gp, 0x0
/* 1360 */ ori    $gp, $gp, 0x0
/* 1364 */ nop
/* 1368 */ addiu  $sp, $sp, -0xA0
/* 136C */ sw     $ra, 0x6C($sp)
/* 1370 */ sw     $fp, 0x68($sp)
/* 1374 */ sw     $gp, 0x64($sp)
/* 1378 */ sw     $s7, 0x60($sp)
/* 137C */ sw     $s6, 0x5C($sp)
/* 1380 */ sw     $s5, 0x58($sp)
/* 1384 */ sw     $s4, 0x54($sp)
/* 1388 */ sw     $s3, 0x50($sp)
/* 138C */ sw     $s2, 0x4C($sp)
/* 1390 */ sw     $s1, 0x48($sp)
/* 1394 */ sw     $s0, 0x44($sp)
/* 1398 */ sdc1   $f30, 0x38($sp)
/* 139C */ sdc1   $f28, 0x30($sp)
/* 13A0 */ sdc1   $f26, 0x28($sp)
/* 13A4 */ sdc1   $f24, 0x20($sp)
/* 13A8 */ sdc1   $f22, 0x18($sp)
/* 13AC */ sdc1   $f20, 0x10($sp)
/* 13B0 */ sw     $a0, 0xA0($sp)
/* 13B4 */ sw     $a1, 0xA4($sp)
/* 13B8 */ lw     $t9, GOT_mathRnd($gp)
/* 13BC */ addiu  $a0, $zero, 0x2
/* 13C0 */ addiu  $a1, $zero, 0x4
/* 13C4 */ jalr   $t9
/* 13C8 */ nop
/* 13CC */ lw     $gp, 0x64($sp)
/* 13D0 */ sw     $v0, 0x94($sp)
/* 13D4 */ lw     $v1, GOT_bss($gp)
/* 13D8 */ lw     $v1, %lo(bss_38)($v1)
/* 13DC */ addu   $t6, $v0, $v1
/* 13E0 */ slti   $at, $t6, 0x1F
/* 13E4 */ bnel   $at, $zero, .L13FC
/* 13E8 */ lw     $t9, 0x94($sp)
/* 13EC */ addiu  $t7, $zero, 0x1E
/* 13F0 */ subu   $t8, $t7, $v1
/* 13F4 */ sw     $t8, 0x94($sp)
/* 13F8 */ lw     $t9, 0x94($sp)
.L13FC:
/* 13FC */ or     $s5, $zero, $zero
/* 1400 */ beql   $t9, $zero, .L1704
/* 1404 */ lw     $v0, 0x94($sp)
/* 1408 */ blez   $t9, .L1700
/* 140C */ or     $fp, $zero, $zero
/* 1410 */ lui    $at, 0xC000
/* 1414 */ mtc1   $at, $f30
/* 1418 */ lui    $at, 0x42C8
/* 141C */ mtc1   $at, $f28
/* 1420 */ lw     $at, GOT_ro($gp)
/* 1424 */ addiu  $s7, $zero, 0x3E0
/* 1428 */ addiu  $s6, $zero, 0xFF
/* 142C */ lwc1   $f26, %lo(ro_44)($at)
/* 1430 */ lui    $at, 0x4080
/* 1434 */ mtc1   $at, $f24
/* 1438 */ mtc1   $at, $f0
/* 143C */ addiu  $s3, $zero, 0x14
/* 1440 */ addiu  $s2, $zero, -0x1
/* 1444 */ addiu  $a3, $zero, 0x12C
/* 1448 */ addiu  $a2, $zero, -0x12C
.L144C:
/* 144C */ lw     $v0, GOT_bss($gp)
/* 1450 */ or     $s0, $zero, $zero
/* 1454 */ lw     $v0, %lo(bss_3C)($v0)
/* 1458 */ lb     $v1, 0x12($v0)
/* 145C */ beql   $s2, $v1, .L1490
/* 1460 */ slti   $at, $s0, 0x1E
/* 1464 */ addiu  $s0, $s0, 0x1
.L1468:
/* 1468 */ slti   $at, $s0, 0x1E
/* 146C */ beql   $at, $zero, .L1490
/* 1470 */ slti   $at, $s0, 0x1E
/* 1474 */ multu  $s0, $s3
/* 1478 */ mflo   $t0
/* 147C */ addu   $t1, $v0, $t0
/* 1480 */ lb     $t2, 0x12($t1)
/* 1484 */ bnel   $s2, $t2, .L1468
/* 1488 */ addiu  $s0, $s0, 0x1
/* 148C */ slti   $at, $s0, 0x1E
.L1490:
/* 1490 */ beql   $at, $zero, .L16F4
/* 1494 */ lw     $t7, 0x94($sp)
/* 1498 */ multu  $s0, $s3
/* 149C */ lw     $t4, 0x94($sp)
/* 14A0 */ ori    $t5, $zero, 0xFFFF
/* 14A4 */ lw     $t9, GOT_mathRnd($gp)
/* 14A8 */ addiu  $a0, $zero, -0x7D0
/* 14AC */ addiu  $a1, $zero, 0x7D0
/* 14B0 */ mflo   $t3
/* 14B4 */ addu   $s1, $t3, $v0
/* 14B8 */ nop
/* 14BC */ div    $zero, $t5, $t4
/* 14C0 */ mflo   $t6
/* 14C4 */ sll    $t7, $t6, 16
/* 14C8 */ sra    $t8, $t7, 16
/* 14CC */ bnez   $t4, .L14D8
/* 14D0 */ nop
/* 14D4 */ break  7
.L14D8:
/* 14D8 */ addiu  $at, $zero, -0x1
/* 14DC */ bne    $t4, $at, .L14F0
/* 14E0 */ lui    $at, 0x8000
/* 14E4 */ bne    $t5, $at, .L14F0
/* 14E8 */ nop
/* 14EC */ break  6
.L14F0:
/* 14F0 */ sw     $t8, 0x70($sp)
/* 14F4 */ jalr   $t9
/* 14F8 */ nop
/* 14FC */ lw     $gp, 0x64($sp)
/* 1500 */ sll    $s4, $v0, 16
/* 1504 */ sra    $t9, $s4, 16
/* 1508 */ or     $s4, $t9, $zero
/* 150C */ lw     $t9, GOT_sinCosF_A($gp)
/* 1510 */ addu   $a0, $s5, $v0
/* 1514 */ sll    $t2, $a0, 16
/* 1518 */ jalr   $t9
/* 151C */ sra    $a0, $t2, 16
/* 1520 */ lw     $gp, 0x64($sp)
/* 1524 */ addu   $a0, $s5, $s4
/* 1528 */ sll    $t5, $a0, 16
/* 152C */ lw     $t9, GOT_sinCosF_B($gp)
/* 1530 */ mov.s  $f20, $f0
/* 1534 */ sra    $a0, $t5, 16
/* 1538 */ jalr   $t9
/* 153C */ nop
/* 1540 */ mul.s  $f2, $f24, $f0
/* 1544 */ mtc1   $zero, $f8
/* 1548 */ lw     $gp, 0x64($sp)
/* 154C */ mul.s  $f12, $f24, $f20
/* 1550 */ mov.s  $f22, $f0
/* 1554 */ lui    $at, 0x3F80
/* 1558 */ mul.s  $f4, $f2, $f2
/* 155C */ swc1   $f2, 0x0($s1)
/* 1560 */ mul.s  $f6, $f12, $f12
/* 1564 */ swc1   $f12, 0x4($s1)
/* 1568 */ add.s  $f16, $f4, $f6
/* 156C */ c.lt.s $f8, $f16
/* 1570 */ nop
/* 1574 */ bc1f   .L15A0
/* 1578 */ nop
/* 157C */ mtc1   $at, $f10
/* 1580 */ lwc1   $f18, 0x0($s1)
/* 1584 */ lwc1   $f6, 0x4($s1)
/* 1588 */ div.s  $f14, $f10, $f16
/* 158C */ mul.s  $f4, $f18, $f14
/* 1590 */ nop
/* 1594 */ mul.s  $f8, $f6, $f14
/* 1598 */ swc1   $f4, 0x0($s1)
/* 159C */ swc1   $f8, 0x4($s1)
.L15A0:
/* 15A0 */ lw     $t9, GOT_mathRnd($gp)
/* 15A4 */ addiu  $a0, $zero, 0x258
/* 15A8 */ addiu  $a1, $zero, 0x320
/* 15AC */ jalr   $t9
/* 15B0 */ nop
/* 15B4 */ mtc1   $v0, $f10
/* 15B8 */ lw     $gp, 0x64($sp)
/* 15BC */ addiu  $a0, $zero, 0x1F4
/* 15C0 */ cvt.s.w $f18, $f10
/* 15C4 */ addiu  $a1, $zero, 0x258
/* 15C8 */ mul.s  $f4, $f18, $f26
/* 15CC */ swc1   $f4, 0x8($s1)
/* 15D0 */ lw     $t9, GOT_mathRnd($gp)
/* 15D4 */ jalr   $t9
/* 15D8 */ nop
/* 15DC */ mtc1   $v0, $f6
/* 15E0 */ lw     $gp, 0x64($sp)
/* 15E4 */ sh     $zero, 0x10($s1)
/* 15E8 */ cvt.s.w $f8, $f6
/* 15EC */ lw     $t9, GOT_bss($gp)
/* 15F0 */ sll    $t8, $s0, 6
/* 15F4 */ lui    $at, 0x4080
/* 15F8 */ mtc1   $at, $f0
/* 15FC */ addiu  $a2, $zero, -0x12C
/* 1600 */ mul.s  $f10, $f8, $f26
/* 1604 */ addiu  $a3, $zero, 0x12C
/* 1608 */ lw     $v0, GOT_bss($gp)
/* 160C */ mul.s  $f20, $f20, $f28
/* 1610 */ addiu  $v0, $v0, %lo(bss_38)
/* 1614 */ mul.s  $f22, $f22, $f28
/* 1618 */ swc1   $f10, 0xC($s1)
/* 161C */ lw     $t6, 0xA4($sp)
/* 1620 */ sb     $t6, 0x12($s1)
/* 1624 */ lw     $t9, %lo(bss_10)($t9)
/* 1628 */ mul.s  $f18, $f30, $f22
/* 162C */ addu   $v1, $t8, $t9
/* 1630 */ mul.s  $f6, $f30, $f20
/* 1634 */ sh     $a2, 0x2($v1)
/* 1638 */ sb     $s6, 0xF($v1)
/* 163C */ mul.s  $f10, $f0, $f22
/* 1640 */ sh     $s7, 0x8($v1)
/* 1644 */ sh     $s7, 0xA($v1)
/* 1648 */ sh     $a3, 0x12($v1)
/* 164C */ sb     $s6, 0x1F($v1)
/* 1650 */ sh     $s7, 0x18($v1)
/* 1654 */ trunc.w.s $f4, $f18
/* 1658 */ sh     $zero, 0x1A($v1)
/* 165C */ sh     $a2, 0x22($v1)
/* 1660 */ trunc.w.s $f8, $f6
/* 1664 */ mfc1   $t1, $f4
/* 1668 */ mul.s  $f4, $f0, $f20
/* 166C */ trunc.w.s $f18, $f10
/* 1670 */ mfc1   $t3, $f8
/* 1674 */ sh     $t1, 0x0($v1)
/* 1678 */ lh     $t5, 0x0($v1)
/* 167C */ mfc1   $t7, $f18
/* 1680 */ sh     $t3, 0x4($v1)
/* 1684 */ trunc.w.s $f6, $f4
/* 1688 */ sh     $t7, 0x20($v1)
/* 168C */ lh     $t4, 0x4($v1)
/* 1690 */ lh     $t0, 0x20($v1)
/* 1694 */ mfc1   $t9, $f6
/* 1698 */ sb     $s6, 0x2F($v1)
/* 169C */ sh     $zero, 0x28($v1)
/* 16A0 */ sh     $t9, 0x24($v1)
/* 16A4 */ lh     $t1, 0x24($v1)
/* 16A8 */ sh     $s7, 0x2A($v1)
/* 16AC */ sh     $a3, 0x32($v1)
/* 16B0 */ sh     $zero, 0x38($v1)
/* 16B4 */ sh     $zero, 0x3A($v1)
/* 16B8 */ sb     $s6, 0x3F($v1)
/* 16BC */ sh     $t5, 0x10($v1)
/* 16C0 */ sh     $t4, 0x14($v1)
/* 16C4 */ sh     $t0, 0x30($v1)
/* 16C8 */ sh     $t1, 0x34($v1)
/* 16CC */ lw     $t5, 0x70($sp)
/* 16D0 */ lw     $t2, 0x0($v0)
/* 16D4 */ addiu  $v1, $v1, 0x30
/* 16D8 */ addu   $s5, $s5, $t5
/* 16DC */ sll    $t4, $s5, 16
/* 16E0 */ sra    $t6, $t4, 16
/* 16E4 */ addiu  $t3, $t2, 0x1
/* 16E8 */ sw     $t3, 0x0($v0)
/* 16EC */ or     $s5, $t6, $zero
/* 16F0 */ lw     $t7, 0x94($sp)
.L16F4:
/* 16F4 */ addiu  $fp, $fp, 0x1
/* 16F8 */ bne    $fp, $t7, .L144C
/* 16FC */ nop
.L1700:
/* 1700 */ lw     $v0, 0x94($sp)
.L1704:
/* 1704 */ lw     $ra, 0x6C($sp)
/* 1708 */ ldc1   $f20, 0x10($sp)
/* 170C */ ldc1   $f22, 0x18($sp)
/* 1710 */ ldc1   $f24, 0x20($sp)
/* 1714 */ ldc1   $f26, 0x28($sp)
/* 1718 */ ldc1   $f28, 0x30($sp)
/* 171C */ ldc1   $f30, 0x38($sp)
/* 1720 */ lw     $s0, 0x44($sp)
/* 1724 */ lw     $s1, 0x48($sp)
/* 1728 */ lw     $s2, 0x4C($sp)
/* 172C */ lw     $s3, 0x50($sp)
/* 1730 */ lw     $s4, 0x54($sp)
/* 1734 */ lw     $s5, 0x58($sp)
/* 1738 */ lw     $s6, 0x5C($sp)
/* 173C */ lw     $s7, 0x60($sp)
/* 1740 */ lw     $fp, 0x68($sp)
/* 1744 */ jr     $ra
/* 1748 */ addiu  $sp, $sp, 0xA0

# Adds a splash with drops, one of 10.
# export 3
glabel waterfxAddSplash
/* 174C */ lui    $gp, 0x0
/* 1750 */ ori    $gp, $gp, 0x0
/* 1754 */ nop
/* 1758 */ addiu  $sp, $sp, -0xA8
/* 175C */ sdc1   $f30, 0x38($sp)
/* 1760 */ sdc1   $f20, 0x10($sp)
/* 1764 */ mtc1   $a3, $f20
/* 1768 */ mtc1   $zero, $f30
/* 176C */ sw     $ra, 0x6C($sp)
/* 1770 */ sw     $fp, 0x68($sp)
/* 1774 */ sw     $gp, 0x64($sp)
/* 1778 */ sw     $s7, 0x60($sp)
/* 177C */ sw     $s6, 0x5C($sp)
/* 1780 */ sw     $s5, 0x58($sp)
/* 1784 */ sw     $s4, 0x54($sp)
/* 1788 */ sw     $s3, 0x50($sp)
/* 178C */ sw     $s2, 0x4C($sp)
/* 1790 */ sw     $s1, 0x48($sp)
/* 1794 */ sw     $s0, 0x44($sp)
/* 1798 */ sdc1   $f28, 0x30($sp)
/* 179C */ sdc1   $f26, 0x28($sp)
/* 17A0 */ sdc1   $f24, 0x20($sp)
/* 17A4 */ sdc1   $f22, 0x18($sp)
/* 17A8 */ swc1   $f12, 0xA8($sp)
/* 17AC */ swc1   $f14, 0xAC($sp)
/* 17B0 */ sw     $a2, 0xB0($sp)
/* 17B4 */ c.eq.s $f20, $f30
/* 17B8 */ lui    $at, 0x4080
/* 17BC */ addiu  $v0, $zero, 0x5C
/* 17C0 */ addiu  $s6, $zero, 0xFF
/* 17C4 */ bc1f   .L17D4
/* 17C8 */ addiu  $t4, $zero, 0x3A0
/* 17CC */ mtc1   $at, $f20
/* 17D0 */ nop
.L17D4:
/* 17D4 */ lw     $v1, GOT_bss($gp)
/* 17D8 */ lui    $at, 0x4080
/* 17DC */ mtc1   $at, $f24
/* 17E0 */ lw     $v1, %lo(bss_2C)($v1)
/* 17E4 */ or     $s5, $zero, $zero
/* 17E8 */ addiu  $s4, $zero, 0x2AAA
/* 17EC */ lbu    $t6, 0x58($v1)
/* 17F0 */ or     $s2, $zero, $zero
/* 17F4 */ addiu  $s3, $zero, 0x4
/* 17F8 */ beqz   $t6, .L1828
/* 17FC */ addiu  $s7, $zero, 0x18
/* 1800 */ addiu  $s5, $s5, 0x1
.L1804:
/* 1804 */ slti   $at, $s5, 0xA
/* 1808 */ beql   $at, $zero, .L182C
/* 180C */ slti   $at, $s5, 0xA
/* 1810 */ multu  $s5, $v0
/* 1814 */ mflo   $t7
/* 1818 */ addu   $t8, $v1, $t7
/* 181C */ lbu    $t9, 0x58($t8)
/* 1820 */ bnel   $t9, $zero, .L1804
/* 1824 */ addiu  $s5, $s5, 0x1
.L1828:
/* 1828 */ slti   $at, $s5, 0xA
.L182C:
/* 182C */ beqz   $at, .L1AE0
/* 1830 */ addiu  $v0, $zero, 0x5C
/* 1834 */ lw     $t2, GOT_bss($gp)
/* 1838 */ sll    $t0, $s5, 3
/* 183C */ subu   $t0, $t0, $s5
/* 1840 */ lw     $t2, %lo(bss_8)($t2)
/* 1844 */ lui    $at, 0x42C8
/* 1848 */ mtc1   $at, $f4
/* 184C */ sll    $t1, $t0, 5
/* 1850 */ addu   $s0, $t1, $t2
/* 1854 */ mul.s  $f22, $f20, $f4
/* 1858 */ sh     $zero, 0x2($s0)
/* 185C */ multu  $s5, $v0
/* 1860 */ mul.s  $f26, $f24, $f24
/* 1864 */ sh     $zero, 0x4($s0)
/* 1868 */ sb     $s6, 0xC($s0)
/* 186C */ sb     $zero, 0xD($s0)
/* 1870 */ sb     $zero, 0xE($s0)
/* 1874 */ sb     $s6, 0xF($s0)
/* 1878 */ trunc.w.s $f6, $f22
/* 187C */ sh     $zero, 0x8($s0)
/* 1880 */ sh     $zero, 0xA($s0)
/* 1884 */ add.s  $f0, $f26, $f26
/* 1888 */ mfc1   $a1, $f6
/* 188C */ mflo   $a2
/* 1890 */ addu   $fp, $a2, $v1
/* 1894 */ c.lt.s $f30, $f0
/* 1898 */ sh     $zero, 0x12($s0)
/* 189C */ sh     $zero, 0x14($s0)
/* 18A0 */ sb     $s6, 0x1C($s0)
/* 18A4 */ sb     $zero, 0x1D($s0)
/* 18A8 */ sb     $zero, 0x1E($s0)
/* 18AC */ sb     $s6, 0x1F($s0)
/* 18B0 */ sh     $zero, 0x18($s0)
/* 18B4 */ sh     $t4, 0x1A($s0)
/* 18B8 */ sh     $a1, 0x0($s0)
/* 18BC */ sh     $a1, 0x10($s0)
/* 18C0 */ addiu  $s0, $s0, 0x20
/* 18C4 */ swc1   $f24, 0xC($fp)
/* 18C8 */ swc1   $f24, 0x24($fp)
/* 18CC */ bc1f   .L18FC
/* 18D0 */ swc1   $f30, 0x3C($fp)
/* 18D4 */ lui    $at, 0x3F80
/* 18D8 */ mtc1   $at, $f28
/* 18DC */ lwc1   $f8, 0xC($fp)
/* 18E0 */ lwc1   $f18, 0x24($fp)
/* 18E4 */ div.s  $f14, $f28, $f0
/* 18E8 */ mul.s  $f10, $f8, $f14
/* 18EC */ nop
/* 18F0 */ mul.s  $f4, $f18, $f14
/* 18F4 */ swc1   $f10, 0xC($fp)
/* 18F8 */ swc1   $f4, 0x24($fp)
.L18FC:
/* 18FC */ lui    $at, 0x3F80
/* 1900 */ mtc1   $at, $f28
/* 1904 */ addiu  $s1, $fp, 0x4
/* 1908 */ sw     $a1, 0x74($sp)
/* 190C */ sw     $a2, 0x7C($sp)
.L1910:
/* 1910 */ lw     $t9, GOT_sinCosF_B($gp)
/* 1914 */ sll    $a0, $s4, 16
/* 1918 */ sra    $t5, $a0, 16
/* 191C */ jalr   $t9
/* 1920 */ or     $a0, $t5, $zero
/* 1924 */ lw     $gp, 0x64($sp)
/* 1928 */ sll    $a0, $s4, 16
/* 192C */ sra    $t6, $a0, 16
/* 1930 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1934 */ mov.s  $f20, $f0
/* 1938 */ or     $a0, $t6, $zero
/* 193C */ jalr   $t9
/* 1940 */ nop
/* 1944 */ mul.s  $f2, $f24, $f20
/* 1948 */ addiu  $s2, $s2, 0xC00
/* 194C */ lw     $gp, 0x64($sp)
/* 1950 */ mul.s  $f12, $f24, $f0
/* 1954 */ sll    $t7, $s2, 16
/* 1958 */ addiu  $s4, $s4, 0x2AAA
/* 195C */ sra    $t8, $t7, 16
/* 1960 */ sll    $t5, $s4, 16
/* 1964 */ swc1   $f2, 0xC($s1)
/* 1968 */ swc1   $f24, 0x24($s1)
/* 196C */ mul.s  $f6, $f12, $f12
/* 1970 */ swc1   $f12, 0x3C($s1)
/* 1974 */ or     $s2, $t8, $zero
/* 1978 */ mul.s  $f8, $f2, $f2
/* 197C */ addiu  $v1, $zero, 0x3A0
/* 1980 */ sra    $s4, $t5, 16
/* 1984 */ add.s  $f10, $f8, $f26
/* 1988 */ add.s  $f16, $f6, $f10
/* 198C */ c.lt.s $f30, $f16
/* 1990 */ nop
/* 1994 */ bc1f   .L19CC
/* 1998 */ nop
/* 199C */ div.s  $f14, $f28, $f16
/* 19A0 */ lwc1   $f18, 0xC($s1)
/* 19A4 */ lwc1   $f8, 0x24($s1)
/* 19A8 */ lwc1   $f10, 0x3C($s1)
/* 19AC */ mul.s  $f4, $f18, $f14
/* 19B0 */ nop
/* 19B4 */ mul.s  $f6, $f8, $f14
/* 19B8 */ nop
/* 19BC */ mul.s  $f18, $f10, $f14
/* 19C0 */ swc1   $f4, 0xC($s1)
/* 19C4 */ swc1   $f6, 0x24($s1)
/* 19C8 */ swc1   $f18, 0x3C($s1)
.L19CC:
/* 19CC */ mul.s  $f4, $f22, $f20
/* 19D0 */ addiu  $s3, $s3, 0x4
/* 19D4 */ sh     $zero, 0x2($s0)
/* 19D8 */ mul.s  $f6, $f22, $f0
/* 19DC */ sb     $s6, 0xF($s0)
/* 19E0 */ sh     $t8, 0x8($s0)
/* 19E4 */ sh     $zero, 0xA($s0)
/* 19E8 */ sh     $zero, 0x12($s0)
/* 19EC */ sb     $s6, 0x1F($s0)
/* 19F0 */ trunc.w.s $f8, $f4
/* 19F4 */ sh     $t8, 0x18($s0)
/* 19F8 */ sh     $v1, 0x1A($s0)
/* 19FC */ trunc.w.s $f10, $f6
/* 1A00 */ mfc1   $t0, $f8
/* 1A04 */ addiu  $s0, $s0, 0x20
/* 1A08 */ addiu  $s1, $s1, 0x4
/* 1A0C */ mfc1   $t2, $f10
/* 1A10 */ sh     $t0, -0x20($s0)
/* 1A14 */ lh     $t3, -0x20($s0)
/* 1A18 */ sh     $t2, -0x1C($s0)
/* 1A1C */ lh     $t4, -0x1C($s0)
/* 1A20 */ sh     $t3, -0x10($s0)
/* 1A24 */ bne    $s3, $s7, .L1910
/* 1A28 */ sh     $t4, -0xC($s0)
/* 1A2C */ lw     $t9, 0x74($sp)
/* 1A30 */ addiu  $t7, $t8, 0xC00
/* 1A34 */ sh     $zero, 0x4($s0)
/* 1A38 */ sh     $zero, 0x2($s0)
/* 1A3C */ sb     $s6, 0xF($s0)
/* 1A40 */ sb     $zero, 0xE($s0)
/* 1A44 */ sb     $zero, 0xD($s0)
/* 1A48 */ sb     $s6, 0xC($s0)
/* 1A4C */ sh     $t7, 0x8($s0)
/* 1A50 */ sh     $zero, 0xA($s0)
/* 1A54 */ sh     $t9, 0x0($s0)
/* 1A58 */ lw     $t0, 0x74($sp)
/* 1A5C */ sh     $zero, 0x14($s0)
/* 1A60 */ sh     $zero, 0x12($s0)
/* 1A64 */ sb     $s6, 0x1F($s0)
/* 1A68 */ sb     $zero, 0x1E($s0)
/* 1A6C */ sb     $zero, 0x1D($s0)
/* 1A70 */ sb     $s6, 0x1C($s0)
/* 1A74 */ sh     $t7, 0x18($s0)
/* 1A78 */ sh     $v1, 0x1A($s0)
/* 1A7C */ addiu  $t1, $zero, 0xFF
/* 1A80 */ sh     $t0, 0x10($s0)
/* 1A84 */ sh     $t1, 0x54($fp)
/* 1A88 */ lwc1   $f18, 0xA8($sp)
/* 1A8C */ lw     $v0, GOT_bss($gp)
/* 1A90 */ lw     $t5, GOT_bss($gp)
/* 1A94 */ swc1   $f18, 0x0($fp)
/* 1A98 */ lwc1   $f4, 0xAC($sp)
/* 1A9C */ addiu  $v0, $v0, %lo(bss_28)
/* 1AA0 */ lw     $t9, GOT_text($gp)
/* 1AA4 */ swc1   $f4, 0x4($fp)
/* 1AA8 */ lwc1   $f8, 0xB0($sp)
/* 1AAC */ addiu  $t9, $t9, %lo(waterfxAddDrops)
/* 1AB0 */ addiu  $s0, $s0, 0x10
/* 1AB4 */ swc1   $f8, 0x8($fp)
/* 1AB8 */ lw     $t2, 0x0($v0)
/* 1ABC */ lw     $t4, 0x7C($sp)
/* 1AC0 */ or     $a1, $s5, $zero
/* 1AC4 */ addiu  $t3, $t2, 0x1
/* 1AC8 */ sw     $t3, 0x0($v0)
/* 1ACC */ lw     $t5, %lo(bss_2C)($t5)
/* 1AD0 */ jalr   $t9
/* 1AD4 */ addu   $a0, $t4, $t5
/* 1AD8 */ lw     $gp, 0x64($sp)
/* 1ADC */ sb     $v0, 0x58($fp)
.L1AE0:
/* 1AE0 */ lw     $ra, 0x6C($sp)
/* 1AE4 */ ldc1   $f20, 0x10($sp)
/* 1AE8 */ ldc1   $f22, 0x18($sp)
/* 1AEC */ ldc1   $f24, 0x20($sp)
/* 1AF0 */ ldc1   $f26, 0x28($sp)
/* 1AF4 */ ldc1   $f28, 0x30($sp)
/* 1AF8 */ ldc1   $f30, 0x38($sp)
/* 1AFC */ lw     $s0, 0x44($sp)
/* 1B00 */ lw     $s1, 0x48($sp)
/* 1B04 */ lw     $s2, 0x4C($sp)
/* 1B08 */ lw     $s3, 0x50($sp)
/* 1B0C */ lw     $s4, 0x54($sp)
/* 1B10 */ lw     $s5, 0x58($sp)
/* 1B14 */ lw     $s6, 0x5C($sp)
/* 1B18 */ lw     $s7, 0x60($sp)
/* 1B1C */ lw     $fp, 0x68($sp)
/* 1B20 */ jr     $ra
/* 1B24 */ addiu  $sp, $sp, 0xA8

# Adds a wake, one of 30.
# export 5
glabel waterfxAddWake
/* 1B28 */ lui    $gp, 0x0
/* 1B2C */ ori    $gp, $gp, 0x0
/* 1B30 */ nop
/* 1B34 */ sw     $a3, 0xC($sp)
/* 1B38 */ sll    $t6, $a3, 16
/* 1B3C */ sra    $a3, $t6, 16
/* 1B40 */ sw     $a2, 0x8($sp)
/* 1B44 */ lw     $a1, GOT_bss($gp)
/* 1B48 */ or     $v0, $zero, $zero
/* 1B4C */ addiu  $a0, $zero, 0x1C
/* 1B50 */ addiu  $a1, $a1, %lo(bss_34)
/* 1B54 */ lw     $v1, 0x0($a1)
/* 1B58 */ addiu  $a2, $zero, -0xC8
/* 1B5C */ addiu  $t0, $zero, 0x190
/* 1B60 */ lh     $t8, 0x14($v1)
/* 1B64 */ addiu  $t1, $zero, 0xFF
/* 1B68 */ addiu  $t2, $zero, 0x3E0
/* 1B6C */ beqz   $t8, .L1B9C
/* 1B70 */ addiu  $t3, $zero, 0xC8
/* 1B74 */ addiu  $v0, $v0, 0x1
.L1B78:
/* 1B78 */ slti   $at, $v0, 0x1E
/* 1B7C */ beql   $at, $zero, .L1BA0
/* 1B80 */ slti   $at, $v0, 0x1E
/* 1B84 */ multu  $v0, $a0
/* 1B88 */ mflo   $t9
/* 1B8C */ addu   $t5, $v1, $t9
/* 1B90 */ lh     $t6, 0x14($t5)
/* 1B94 */ bnel   $t6, $zero, .L1B78
/* 1B98 */ addiu  $v0, $v0, 0x1
.L1B9C:
/* 1B9C */ slti   $at, $v0, 0x1E
.L1BA0:
/* 1BA0 */ beqz   $at, .L1C80
/* 1BA4 */ nop
/* 1BA8 */ lw     $t9, GOT_bss($gp)
/* 1BAC */ or     $t7, $v0, $zero
/* 1BB0 */ sll    $t8, $t7, 6
/* 1BB4 */ lw     $t9, %lo(bss_18)($t9)
/* 1BB8 */ addiu  $t4, $zero, 0x7E0
/* 1BBC */ sll    $v1, $v0, 3
/* 1BC0 */ addu   $a0, $t8, $t9
/* 1BC4 */ sh     $a2, 0x0($a0)
/* 1BC8 */ sh     $zero, 0x2($a0)
/* 1BCC */ sh     $t0, 0x4($a0)
/* 1BD0 */ sb     $t1, 0xF($a0)
/* 1BD4 */ sh     $zero, 0x8($a0)
/* 1BD8 */ sh     $zero, 0xA($a0)
/* 1BDC */ sh     $a2, 0x10($a0)
/* 1BE0 */ sh     $zero, 0x12($a0)
/* 1BE4 */ sh     $a2, 0x14($a0)
/* 1BE8 */ sb     $t1, 0x1F($a0)
/* 1BEC */ sh     $zero, 0x18($a0)
/* 1BF0 */ sh     $t2, 0x1A($a0)
/* 1BF4 */ sh     $t3, 0x20($a0)
/* 1BF8 */ sh     $zero, 0x22($a0)
/* 1BFC */ sh     $a2, 0x24($a0)
/* 1C00 */ sb     $t1, 0x2F($a0)
/* 1C04 */ sh     $t4, 0x28($a0)
/* 1C08 */ sh     $t2, 0x2A($a0)
/* 1C0C */ sh     $t3, 0x30($a0)
/* 1C10 */ sh     $zero, 0x32($a0)
/* 1C14 */ sh     $t0, 0x34($a0)
/* 1C18 */ sb     $t1, 0x3F($a0)
/* 1C1C */ sh     $t4, 0x38($a0)
/* 1C20 */ sh     $zero, 0x3A($a0)
/* 1C24 */ lw     $t5, 0x0($a1)
/* 1C28 */ subu   $v1, $v1, $v0
/* 1C2C */ sll    $v1, $v1, 2
/* 1C30 */ addu   $v0, $v1, $t5
/* 1C34 */ swc1   $f12, 0x0($v0)
/* 1C38 */ swc1   $f14, 0x4($v0)
/* 1C3C */ lwc1   $f4, 0x8($sp)
/* 1C40 */ lw     $at, GOT_ro($gp)
/* 1C44 */ lw     $v1, GOT_bss($gp)
/* 1C48 */ swc1   $f4, 0x8($v0)
/* 1C4C */ lwc1   $f6, 0x10($sp)
/* 1C50 */ addiu  $t6, $zero, 0x80
/* 1C54 */ addiu  $v1, $v1, %lo(bss_30)
/* 1C58 */ swc1   $f6, 0xC($v0)
/* 1C5C */ lwc1   $f8, %lo(ro_48)($at)
/* 1C60 */ sh     $t6, 0x14($v0)
/* 1C64 */ sh     $a3, 0x16($v0)
/* 1C68 */ sb     $zero, 0x18($v0)
/* 1C6C */ swc1   $f8, 0x10($v0)
/* 1C70 */ lw     $t7, 0x0($v1)
/* 1C74 */ addiu  $a0, $a0, 0x30
/* 1C78 */ addiu  $t8, $t7, 0x1
/* 1C7C */ sw     $t8, 0x0($v1)
.L1C80:
/* 1C80 */ jr     $ra
/* 1C84 */ nop

# start size of new rings: 0.01 or the given number
# export 7
glabel waterfxSetRingSize
/* 1C88 */ lui    $gp, 0x0
/* 1C8C */ ori    $gp, $gp, 0x0
/* 1C90 */ nop
/* 1C94 */ mtc1   $a1, $f12
/* 1C98 */ nop
/* 1C9C */ beqz   $a0, .L1CB8
/* 1CA0 */ nop
/* 1CA4 */ lw     $at, GOT_ro($gp)
/* 1CA8 */ lwc1   $f4, %lo(ro_4C)($at)
/* 1CAC */ lw     $at, GOT_bss($gp)
/* 1CB0 */ jr     $ra
/* 1CB4 */ swc1   $f4, %lo(bss_50)($at)
.L1CB8:
/* 1CB8 */ lw     $at, GOT_bss($gp)
/* 1CBC */ swc1   $f12, %lo(bss_50)($at)
/* 1CC0 */ jr     $ra
/* 1CC4 */ nop

# Adds a ring on the water, one of 30.
# export 4
glabel waterfxAddRing
/* 1CC8 */ lui    $gp, 0x0
/* 1CCC */ ori    $gp, $gp, 0x0
/* 1CD0 */ nop
/* 1CD4 */ sw     $a3, 0xC($sp)
/* 1CD8 */ sll    $t6, $a3, 16
/* 1CDC */ sra    $a3, $t6, 16
/* 1CE0 */ sw     $a2, 0x8($sp)
/* 1CE4 */ lw     $a2, GOT_bss($gp)
/* 1CE8 */ or     $v0, $zero, $zero
/* 1CEC */ addiu  $a0, $zero, 0x1C
/* 1CF0 */ addiu  $a2, $a2, %lo(bss_24)
/* 1CF4 */ lw     $v1, 0x0($a2)
/* 1CF8 */ addiu  $t1, $zero, -0xC8
/* 1CFC */ addiu  $t2, $zero, 0xC8
/* 1D00 */ lh     $t8, 0x16($v1)
/* 1D04 */ addiu  $t3, $zero, 0xFF
/* 1D08 */ addiu  $t4, $zero, 0x7E0
/* 1D0C */ beql   $t8, $zero, .L1D40
/* 1D10 */ slti   $at, $v0, 0x1E
/* 1D14 */ addiu  $v0, $v0, 0x1
.L1D18:
/* 1D18 */ slti   $at, $v0, 0x1E
/* 1D1C */ beql   $at, $zero, .L1D40
/* 1D20 */ slti   $at, $v0, 0x1E
/* 1D24 */ multu  $v0, $a0
/* 1D28 */ mflo   $t9
/* 1D2C */ addu   $t5, $v1, $t9
/* 1D30 */ lh     $t6, 0x16($t5)
/* 1D34 */ bnel   $t6, $zero, .L1D18
/* 1D38 */ addiu  $v0, $v0, 0x1
/* 1D3C */ slti   $at, $v0, 0x1E
.L1D40:
/* 1D40 */ beqz   $at, .L1E88
/* 1D44 */ nop
/* 1D48 */ lw     $t0, GOT_bss($gp)
/* 1D4C */ sll    $a0, $v0, 2
/* 1D50 */ sll    $t7, $a0, 4
/* 1D54 */ addiu  $t0, $t0, %lo(bss_0)
/* 1D58 */ lw     $t8, 0x0($t0)
/* 1D5C */ addiu  $t9, $a0, 0x1
/* 1D60 */ sll    $t5, $t9, 4
/* 1D64 */ addu   $a1, $t7, $t8
/* 1D68 */ sh     $t1, 0x0($a1)
/* 1D6C */ sh     $zero, 0x2($a1)
/* 1D70 */ sh     $t2, 0x4($a1)
/* 1D74 */ sb     $t3, 0xF($a1)
/* 1D78 */ sh     $zero, 0x8($a1)
/* 1D7C */ sh     $zero, 0xA($a1)
/* 1D80 */ lw     $t6, 0x0($t0)
/* 1D84 */ addiu  $t7, $a0, 0x2
/* 1D88 */ sll    $t8, $t7, 4
/* 1D8C */ addu   $a1, $t5, $t6
/* 1D90 */ sh     $t1, 0x0($a1)
/* 1D94 */ sh     $zero, 0x2($a1)
/* 1D98 */ sh     $t1, 0x4($a1)
/* 1D9C */ sb     $t3, 0xF($a1)
/* 1DA0 */ sh     $zero, 0x8($a1)
/* 1DA4 */ sh     $t4, 0xA($a1)
/* 1DA8 */ lw     $t9, 0x0($t0)
/* 1DAC */ addiu  $t5, $a0, 0x3
/* 1DB0 */ sll    $t6, $t5, 4
/* 1DB4 */ addu   $a1, $t8, $t9
/* 1DB8 */ sh     $t2, 0x0($a1)
/* 1DBC */ sh     $zero, 0x2($a1)
/* 1DC0 */ sh     $t1, 0x4($a1)
/* 1DC4 */ sb     $t3, 0xF($a1)
/* 1DC8 */ sh     $t4, 0x8($a1)
/* 1DCC */ sh     $t4, 0xA($a1)
/* 1DD0 */ lw     $t7, 0x0($t0)
/* 1DD4 */ sll    $v1, $v0, 3
/* 1DD8 */ subu   $v1, $v1, $v0
/* 1DDC */ addu   $a1, $t6, $t7
/* 1DE0 */ sh     $t2, 0x0($a1)
/* 1DE4 */ sh     $zero, 0x2($a1)
/* 1DE8 */ sh     $t2, 0x4($a1)
/* 1DEC */ sb     $t3, 0xF($a1)
/* 1DF0 */ sh     $t4, 0x8($a1)
/* 1DF4 */ sh     $zero, 0xA($a1)
/* 1DF8 */ lw     $t8, 0x0($a2)
/* 1DFC */ lwc1   $f4, 0x10($sp)
/* 1E00 */ sll    $v1, $v1, 2
/* 1E04 */ addu   $t9, $t8, $v1
/* 1E08 */ swc1   $f4, 0xC($t9)
/* 1E0C */ lw     $t6, 0x0($a2)
/* 1E10 */ addiu  $t5, $zero, 0xFF
/* 1E14 */ lw     $at, GOT_bss($gp)
/* 1E18 */ addu   $t7, $t6, $v1
/* 1E1C */ sh     $t5, 0x16($t7)
/* 1E20 */ lw     $t8, 0x0($a2)
/* 1E24 */ lw     $v0, GOT_bss($gp)
/* 1E28 */ addu   $t9, $t8, $v1
/* 1E2C */ swc1   $f12, 0x0($t9)
/* 1E30 */ lw     $t6, 0x0($a2)
/* 1E34 */ addiu  $v0, $v0, %lo(bss_20)
/* 1E38 */ addu   $t5, $t6, $v1
/* 1E3C */ swc1   $f14, 0x4($t5)
/* 1E40 */ lw     $t7, 0x0($a2)
/* 1E44 */ lwc1   $f6, 0x8($sp)
/* 1E48 */ addu   $t8, $t7, $v1
/* 1E4C */ swc1   $f6, 0x8($t8)
/* 1E50 */ lw     $t9, 0x0($a2)
/* 1E54 */ addu   $t6, $t9, $v1
/* 1E58 */ sh     $a3, 0x14($t6)
/* 1E5C */ lw     $t5, 0x0($a2)
/* 1E60 */ lwc1   $f8, %lo(bss_50)($at)
/* 1E64 */ addu   $t7, $t5, $v1
/* 1E68 */ swc1   $f8, 0x10($t7)
/* 1E6C */ lw     $t9, 0x0($a2)
/* 1E70 */ lw     $t8, 0x14($sp)
/* 1E74 */ addu   $t6, $t9, $v1
/* 1E78 */ sh     $t8, 0x18($t6)
/* 1E7C */ lw     $t5, 0x0($v0)
/* 1E80 */ addiu  $t7, $t5, 0x1
/* 1E84 */ sw     $t7, 0x0($v0)
.L1E88:
/* 1E88 */ jr     $ra
/* 1E8C */ nop

dll_rodata
ro_0:
    .asciz "Could not allocate memory for waterfx dll\n"
    .balign 4
ro_2C:
    .word 0x3C23D70A  # 0.01f
ro_30:
    .word 0x3C23D70A  # 0.01f
ro_34:
    .word 0x3A378034  # 0.0007f
ro_38:
    .word 0x3B83126F  # 0.004f
ro_3C:
    .word 0xBCCCCCCD  # -0.025f
ro_40:
    .word 0x3C23D70A  # 0.01f
ro_44:
    .word 0x3A83126F  # 0.001f
ro_48:
    .word 0x3C23D70A  # 0.01f
ro_4C:
    .word 0x3C23D70A  # 0.01f

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x4
bss_1C: .space 0x4
bss_20: .space 0x4
bss_24: .space 0x4
bss_28: .space 0x4
bss_2C: .space 0x4
bss_30: .space 0x4
bss_34: .space 0x4
bss_38: .space 0x4
bss_3C: .space 0x4
bss_40: .space 0x4
bss_44: .space 0x4
bss_48: .space 0x4
bss_4C: .space 0x4
bss_50: .space 0x10
