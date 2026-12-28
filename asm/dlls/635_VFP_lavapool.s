# DLL 635 (id 0x81AA): VFP_lavapool (objects: VFP_lavapool)
# text 0x5A0, rodata 0x20, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   VFP_lavapool_ctor
dll_dtor   VFP_lavapool_dtor
dll_export VFP_lavapool_setup  # 0
dll_export VFP_lavapool_control  # 1
dll_export VFP_lavapool_update  # 2
dll_export VFP_lavapool_print  # 3
dll_export VFP_lavapool_free  # 4
dll_export VFP_lavapool_getModelFlags  # 5
dll_export VFP_lavapool_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import objSetNextTint, 0x14
got_import objDrawModel, 0x18
got_import D_8008C950, 0x1C
got_import gDLL_amsfx, 0x20
got_import sinCosF_A, 0x24
got_import gDLL_partfx, 0x28
got_import objFindTexture, 0x2C
dll_gp_relocs
    .word VFP_lavapool_setup
    .word VFP_lavapool_control
    .word VFP_lavapool_print
    .word VFP_lavapool_updateBubble
dll_data_relocs
dll_got_end

dll_text

glabel VFP_lavapool_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_lavapool_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_lavapool_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lw     $t6, GOT_text($gp)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ addiu  $t7, $zero, 0x18
/* 004C */ addiu  $t6, $t6, %lo(VFP_lavapool_seqCallbackReturnOne)
/* 0050 */ sw     $t6, 0xBC($a2)
/* 0054 */ addiu  $t8, $zero, 0x10
/* 0058 */ sh     $t7, 0x4($v1)
/* 005C */ sh     $t8, 0x6($v1)
/* 0060 */ lh     $t9, 0x1A($a3)
/* 0064 */ addiu  $t0, $zero, 0x1F4
/* 0068 */ addiu  $a0, $zero, 0x64
/* 006C */ bnez   $t9, .L78
/* 0070 */ addiu  $a1, $zero, 0x3E8
/* 0074 */ sh     $t0, 0x1A($a3)
.L78:
/* 0078 */ lw     $t9, GOT_mathRnd($gp)
/* 007C */ sw     $v1, 0x24($sp)
/* 0080 */ sw     $a2, 0x28($sp)
/* 0084 */ jalr   $t9
/* 0088 */ sw     $a3, 0x2C($sp)
/* 008C */ lw     $a3, 0x2C($sp)
/* 0090 */ mtc1   $v0, $f8
/* 0094 */ lui    $at, 0x3F80
/* 0098 */ lh     $t1, 0x1A($a3)
/* 009C */ cvt.s.w $f10, $f8
/* 00A0 */ mtc1   $at, $f18
/* 00A4 */ mtc1   $t1, $f4
/* 00A8 */ lw     $a2, 0x28($sp)
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ cvt.s.w $f6, $f4
/* 00B4 */ lw     $v1, 0x24($sp)
/* 00B8 */ addiu  $a0, $zero, 0x32
/* 00BC */ addiu  $a1, $zero, 0x64
/* 00C0 */ div.s  $f16, $f6, $f10
/* 00C4 */ div.s  $f4, $f18, $f16
/* 00C8 */ swc1   $f4, 0x8($a2)
/* 00CC */ lwc1   $f8, 0x8($a2)
/* 00D0 */ swc1   $f8, 0x8($v1)
/* 00D4 */ lw     $t9, GOT_mathRnd($gp)
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ mtc1   $v0, $f6
/* 00E4 */ lw     $v1, 0x24($sp)
/* 00E8 */ lw     $gp, 0x18($sp)
/* 00EC */ cvt.s.w $f10, $f6
/* 00F0 */ swc1   $f10, 0x10($v1)
/* 00F4 */ lw     $ra, 0x1C($sp)
/* 00F8 */ jr     $ra
/* 00FC */ addiu  $sp, $sp, 0x28

# export 1
glabel VFP_lavapool_control
/* 0100 */ lui    $gp, 0x0
/* 0104 */ ori    $gp, $gp, 0x0
/* 0108 */ nop
/* 010C */ addiu  $sp, $sp, -0x20
/* 0110 */ sw     $ra, 0x1C($sp)
/* 0114 */ sw     $gp, 0x18($sp)
/* 0118 */ lw     $t9, GOT_text($gp)
/* 011C */ addiu  $t9, $t9, %lo(VFP_lavapool_updateBubble)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ lw     $ra, 0x1C($sp)
/* 0130 */ addiu  $sp, $sp, 0x20
/* 0134 */ jr     $ra
/* 0138 */ nop

# export 2
glabel VFP_lavapool_update
/* 013C */ sw     $a0, 0x0($sp)
/* 0140 */ jr     $ra
/* 0144 */ nop

# export 3
glabel VFP_lavapool_print
/* 0148 */ lui    $gp, 0x0
/* 014C */ ori    $gp, $gp, 0x0
/* 0150 */ nop
/* 0154 */ addiu  $sp, $sp, -0x28
/* 0158 */ sw     $ra, 0x24($sp)
/* 015C */ sw     $gp, 0x20($sp)
/* 0160 */ sw     $a0, 0x28($sp)
/* 0164 */ sw     $a1, 0x2C($sp)
/* 0168 */ sw     $a2, 0x30($sp)
/* 016C */ sw     $a3, 0x34($sp)
/* 0170 */ lb     $t6, 0x3F($sp)
/* 0174 */ beql   $t6, $zero, .L1C8
/* 0178 */ lw     $ra, 0x24($sp)
/* 017C */ lw     $t9, GOT_objSetNextTint($gp)
/* 0180 */ addiu  $a0, $zero, 0xFF
/* 0184 */ addiu  $a1, $zero, 0xE6
/* 0188 */ jalr   $t9
/* 018C */ addiu  $a2, $zero, 0xD7
/* 0190 */ lw     $gp, 0x20($sp)
/* 0194 */ lui    $at, 0x3F80
/* 0198 */ mtc1   $at, $f4
/* 019C */ lw     $t9, GOT_objDrawModel($gp)
/* 01A0 */ lw     $t7, 0x38($sp)
/* 01A4 */ lw     $a0, 0x28($sp)
/* 01A8 */ lw     $a1, 0x2C($sp)
/* 01AC */ lw     $a2, 0x30($sp)
/* 01B0 */ lw     $a3, 0x34($sp)
/* 01B4 */ swc1   $f4, 0x14($sp)
/* 01B8 */ jalr   $t9
/* 01BC */ sw     $t7, 0x10($sp)
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ lw     $ra, 0x24($sp)
.L1C8:
/* 01C8 */ addiu  $sp, $sp, 0x28
/* 01CC */ jr     $ra
/* 01D0 */ nop

# export 4
glabel VFP_lavapool_free
/* 01D4 */ sw     $a0, 0x0($sp)
/* 01D8 */ sw     $a1, 0x4($sp)
/* 01DC */ jr     $ra
/* 01E0 */ nop

# export 5
glabel VFP_lavapool_getModelFlags
/* 01E4 */ sw     $a0, 0x0($sp)
/* 01E8 */ or     $v0, $zero, $zero
/* 01EC */ jr     $ra
/* 01F0 */ nop

# export 6
glabel VFP_lavapool_getStateSize
/* 01F4 */ sw     $a0, 0x0($sp)
/* 01F8 */ sw     $a1, 0x4($sp)
/* 01FC */ addiu  $v0, $zero, 0x18
/* 0200 */ jr     $ra
/* 0204 */ nop

# same code as raceReturnOneExport6
glabel VFP_lavapool_seqCallbackReturnOne
/* 0208 */ sw     $a0, 0x0($sp)
/* 020C */ sw     $a1, 0x4($sp)
/* 0210 */ sw     $a2, 0x8($sp)
/* 0214 */ sw     $a3, 0xC($sp)
/* 0218 */ addiu  $v0, $zero, 0x1
/* 021C */ jr     $ra
/* 0220 */ nop

# swells and shrinks with a sine, new random size and speed each time, scrolls the textures
glabel VFP_lavapool_updateBubble
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ addiu  $sp, $sp, -0x68
/* 0234 */ sw     $s1, 0x2C($sp)
/* 0238 */ or     $s1, $a0, $zero
/* 023C */ sw     $ra, 0x34($sp)
/* 0240 */ sw     $gp, 0x30($sp)
/* 0244 */ sw     $s0, 0x28($sp)
/* 0248 */ lw     $t6, 0x4C($s1)
/* 024C */ lw     $s0, 0xB8($s1)
/* 0250 */ lui    $at, 0x42C8
/* 0254 */ sw     $t6, 0x5C($sp)
/* 0258 */ mtc1   $at, $f4
/* 025C */ lwc1   $f6, 0x10($s0)
/* 0260 */ lw     $t7, GOT_D_8008C950($gp)
/* 0264 */ mtc1   $at, $f10
/* 0268 */ mul.s  $f8, $f4, $f6
/* 026C */ lbu    $t7, 0x0($t7)
/* 0270 */ lui    $at, 0x4F80
/* 0274 */ mtc1   $t7, $f18
/* 0278 */ div.s  $f16, $f8, $f10
/* 027C */ bgez   $t7, .L290
/* 0280 */ cvt.s.w $f4, $f18
/* 0284 */ mtc1   $at, $f6
/* 0288 */ nop
/* 028C */ add.s  $f4, $f4, $f6
.L290:
/* 0290 */ mul.s  $f8, $f4, $f16
/* 0294 */ lwc1   $f10, 0xC($s0)
/* 0298 */ lw     $at, GOT_ro($gp)
/* 029C */ add.s  $f18, $f10, $f8
/* 02A0 */ swc1   $f18, 0xC($s0)
/* 02A4 */ lwc1   $f2, 0xC($s0)
/* 02A8 */ lwc1   $f6, %lo(ro_0)($at)
/* 02AC */ c.lt.s $f6, $f2
/* 02B0 */ nop
/* 02B4 */ bc1fl  .L374
/* 02B8 */ trunc.w.s $f8, $f2
/* 02BC */ lw     $t9, GOT_mathRnd($gp)
/* 02C0 */ addiu  $a0, $zero, 0x32
/* 02C4 */ addiu  $a1, $zero, 0x64
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ mtc1   $v0, $f4
/* 02D4 */ lw     $gp, 0x30($sp)
/* 02D8 */ addiu  $a0, $zero, 0x64
/* 02DC */ cvt.s.w $f16, $f4
/* 02E0 */ addiu  $a1, $zero, 0x3E8
/* 02E4 */ swc1   $f16, 0x10($s0)
/* 02E8 */ lw     $t9, GOT_mathRnd($gp)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $t8, 0x5C($sp)
/* 02F8 */ mtc1   $v0, $f18
/* 02FC */ lui    $at, 0x3F80
/* 0300 */ lh     $t9, 0x1A($t8)
/* 0304 */ cvt.s.w $f6, $f18
/* 0308 */ mtc1   $at, $f16
/* 030C */ mtc1   $t9, $f10
/* 0310 */ lw     $gp, 0x30($sp)
/* 0314 */ mtc1   $zero, $f18
/* 0318 */ cvt.s.w $f8, $f10
/* 031C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0320 */ swc1   $f18, 0xC($s0)
/* 0324 */ or     $a0, $s1, $zero
/* 0328 */ addiu  $a1, $zero, 0xB53
/* 032C */ addiu  $a2, $zero, 0x7F
/* 0330 */ div.s  $f4, $f8, $f6
/* 0334 */ or     $a3, $zero, $zero
/* 0338 */ div.s  $f10, $f16, $f4
/* 033C */ swc1   $f10, 0x8($s0)
/* 0340 */ lw     $t0, 0x0($t0)
/* 0344 */ sw     $zero, 0x18($sp)
/* 0348 */ sw     $zero, 0x14($sp)
/* 034C */ sw     $zero, 0x10($sp)
/* 0350 */ lw     $t1, 0x0($t0)
/* 0354 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x30($sp)
/* 0364 */ addiu  $t2, $zero, 0xFF
/* 0368 */ sb     $t2, 0x36($s1)
/* 036C */ lwc1   $f2, 0xC($s0)
/* 0370 */ trunc.w.s $f8, $f2
.L374:
/* 0374 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0378 */ mfc1   $a0, $f8
/* 037C */ nop
/* 0380 */ sll    $t4, $a0, 16
/* 0384 */ jalr   $t9
/* 0388 */ sra    $a0, $t4, 16
/* 038C */ lw     $gp, 0x30($sp)
/* 0390 */ lw     $v0, GOT_data($gp)
/* 0394 */ lw     $at, GOT_ro($gp)
/* 0398 */ addiu  $v0, $v0, %lo(data_14)
/* 039C */ swc1   $f0, 0x0($v0)
/* 03A0 */ lwc1   $f12, 0x8($s0)
/* 03A4 */ lwc1   $f6, %lo(ro_4)($at)
/* 03A8 */ lwc1   $f4, 0x0($v0)
/* 03AC */ lw     $at, GOT_ro($gp)
/* 03B0 */ mul.s  $f16, $f12, $f6
/* 03B4 */ lwc1   $f18, %lo(ro_8)($at)
/* 03B8 */ lw     $at, GOT_ro($gp)
/* 03BC */ mul.s  $f10, $f16, $f4
/* 03C0 */ nop
/* 03C4 */ mul.s  $f8, $f12, $f18
/* 03C8 */ add.s  $f6, $f8, $f10
/* 03CC */ swc1   $f6, 0x8($s1)
/* 03D0 */ lwc1   $f2, 0xC($s0)
/* 03D4 */ lwc1   $f16, %lo(ro_C)($at)
/* 03D8 */ c.lt.s $f16, $f2
/* 03DC */ nop
/* 03E0 */ bc1f   .L458
/* 03E4 */ nop
/* 03E8 */ lw     $at, GOT_ro($gp)
/* 03EC */ or     $a0, $zero, $zero
/* 03F0 */ lwc1   $f4, %lo(ro_10)($at)
/* 03F4 */ c.lt.s $f2, $f4
/* 03F8 */ nop
/* 03FC */ bc1f   .L458
/* 0400 */ nop
/* 0404 */ lw     $t9, GOT_mathRnd($gp)
/* 0408 */ lwc1   $f18, 0x8($s0)
/* 040C */ addiu  $a1, $zero, 0xA
/* 0410 */ jalr   $t9
/* 0414 */ swc1   $f18, 0x4C($sp)
/* 0418 */ beqz   $v0, .L458
/* 041C */ lw     $gp, 0x30($sp)
/* 0420 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0424 */ addiu  $t6, $zero, -0x1
/* 0428 */ sw     $t6, 0x10($sp)
/* 042C */ lw     $t7, 0x0($t7)
/* 0430 */ sw     $zero, 0x14($sp)
/* 0434 */ or     $a0, $s1, $zero
/* 0438 */ lw     $t8, 0x0($t7)
/* 043C */ addiu  $a1, $zero, 0x3A2
/* 0440 */ addiu  $a2, $sp, 0x44
/* 0444 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0448 */ addiu  $a3, $zero, 0x2
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x30($sp)
.L458:
/* 0458 */ lw     $at, GOT_ro($gp)
/* 045C */ lwc1   $f10, 0xC($s0)
/* 0460 */ lw     $v0, GOT_data($gp)
/* 0464 */ lwc1   $f8, %lo(ro_14)($at)
/* 0468 */ lui    $at, 0x437F
/* 046C */ addiu  $v0, $v0, %lo(data_14)
/* 0470 */ c.lt.s $f8, $f10
/* 0474 */ nop
/* 0478 */ bc1f   .L49C
/* 047C */ nop
/* 0480 */ mtc1   $at, $f6
/* 0484 */ lwc1   $f16, 0x0($v0)
/* 0488 */ mul.s  $f4, $f6, $f16
/* 048C */ trunc.w.s $f18, $f4
/* 0490 */ mfc1   $t3, $f18
/* 0494 */ nop
/* 0498 */ sb     $t3, 0x36($s1)
.L49C:
/* 049C */ lw     $t9, GOT_objFindTexture($gp)
/* 04A0 */ or     $a0, $s1, $zero
/* 04A4 */ or     $a1, $zero, $zero
/* 04A8 */ jalr   $t9
/* 04AC */ or     $a2, $zero, $zero
/* 04B0 */ beqz   $v0, .L510
/* 04B4 */ lw     $gp, 0x30($sp)
/* 04B8 */ lw     $at, GOT_data($gp)
/* 04BC */ lh     $t4, 0x4($s0)
/* 04C0 */ lh     $t9, 0xA($v0)
/* 04C4 */ lwc1   $f8, %lo(data_14)($at)
/* 04C8 */ mtc1   $t4, $f16
/* 04CC */ lui    $at, 0x3E80
/* 04D0 */ mtc1   $at, $f10
/* 04D4 */ cvt.s.w $f4, $f16
/* 04D8 */ add.s  $f6, $f8, $f10
/* 04DC */ mul.s  $f18, $f4, $f6
/* 04E0 */ trunc.w.s $f8, $f18
/* 04E4 */ mfc1   $t6, $f8
/* 04E8 */ nop
/* 04EC */ sll    $t7, $t6, 16
/* 04F0 */ sra    $t8, $t7, 16
/* 04F4 */ addu   $t0, $t9, $t8
/* 04F8 */ bgez   $t0, .L50C
/* 04FC */ andi   $t1, $t0, 0x7FF
/* 0500 */ beqz   $t1, .L50C
/* 0504 */ nop
/* 0508 */ addiu  $t1, $t1, -0x800
.L50C:
/* 050C */ sh     $t1, 0xA($v0)
.L510:
/* 0510 */ lw     $t9, GOT_objFindTexture($gp)
/* 0514 */ or     $a0, $s1, $zero
/* 0518 */ addiu  $a1, $zero, 0x1
/* 051C */ jalr   $t9
/* 0520 */ or     $a2, $zero, $zero
/* 0524 */ beqz   $v0, .L584
/* 0528 */ lw     $gp, 0x30($sp)
/* 052C */ lw     $at, GOT_data($gp)
/* 0530 */ lh     $t2, 0x6($s0)
/* 0534 */ lh     $t7, 0xA($v0)
/* 0538 */ lwc1   $f10, %lo(data_14)($at)
/* 053C */ mtc1   $t2, $f6
/* 0540 */ lui    $at, 0x3E80
/* 0544 */ mtc1   $at, $f16
/* 0548 */ cvt.s.w $f18, $f6
/* 054C */ add.s  $f4, $f10, $f16
/* 0550 */ mul.s  $f8, $f18, $f4
/* 0554 */ trunc.w.s $f10, $f8
/* 0558 */ mfc1   $t4, $f10
/* 055C */ nop
/* 0560 */ sll    $t5, $t4, 16
/* 0564 */ sra    $t6, $t5, 16
/* 0568 */ addu   $t9, $t7, $t6
/* 056C */ bgez   $t9, .L580
/* 0570 */ andi   $t8, $t9, 0x7FF
/* 0574 */ beqz   $t8, .L580
/* 0578 */ nop
/* 057C */ addiu  $t8, $t8, -0x800
.L580:
/* 0580 */ sh     $t8, 0xA($v0)
.L584:
/* 0584 */ lw     $ra, 0x34($sp)
/* 0588 */ lw     $s0, 0x28($sp)
/* 058C */ lw     $s1, 0x2C($sp)
/* 0590 */ jr     $ra
/* 0594 */ addiu  $sp, $sp, 0x68
/* 0598 */ nop
/* 059C */ nop

dll_rodata
ro_0:
    .word 0x46FFFE00  # 32767f
ro_4:
    .word 0x3F4CCCCD  # 0.8f
ro_8:
    .word 0x3E4CCCCD  # 0.2f
ro_C:
    .word 0x4594F800  # 4767f
ro_10:
    .word 0x46A23E00  # 20767f
ro_14:
    .word 0x4682FE00  # 16767f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x3E99999A  # 0.3f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_14:
    .word 0x00000000  # 0f
    .word 0x00000000
    .word 0x00000000
