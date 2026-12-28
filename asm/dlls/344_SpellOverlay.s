# DLL 344 (id 0x8087): SpellOverlay (objects: SpellOverlay)
# text 0x670, rodata 0x30, data 0x10, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   SpellOverlay_ctor
dll_dtor   SpellOverlay_dtor
dll_export SpellOverlay_setup  # 0
dll_export SpellOverlay_control  # 1
dll_export SpellOverlay_update  # 2
dll_export SpellOverlay_print  # 3
dll_export SpellOverlay_free  # 4
dll_export SpellOverlay_getModelFlags  # 5
dll_export SpellOverlay_getStateSize  # 6
dll_export SpellOverlay_startFadeOut  # 7
dll_header_end

dll_got
got_import camSetNear, 0x10
got_import camSetNearDefault, 0x14
got_import gDLL_amsfx, 0x18
got_import objGetPlayer, 0x1C
got_import objDelete, 0x20
got_import D_8008C950, 0x24
got_import func_80060B20, 0x28
got_import camGetActive, 0x2C
got_import func_800013F0, 0x30
got_import camSetActive, 0x34
got_import D_80092A70, 0x38
got_import D_80092A74, 0x3C
got_import camSetFov, 0x40
got_import camApply, 0x44
got_import objDrawModel, 0x48
got_import objFindTexture, 0x4C
dll_gp_relocs
    .word SpellOverlay_ctor
    .word SpellOverlay_dtor
    .word SpellOverlay_setup
    .word SpellOverlay_control
    .word SpellOverlay_print
    .word SpellOverlay_free
    .word SpellOverlay_startFadeOut
    .word SpellOverlay_animateTexture
dll_data_relocs
dll_got_end

dll_text

glabel SpellOverlay_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_camSetNear($gp)
/* 0020 */ lw     $at, GOT_data($gp)
/* 0024 */ jalr   $t9
/* 0028 */ lwc1   $f12, %lo(data_8)($at)
/* 002C */ lw     $gp, 0x18($sp)
/* 0030 */ lw     $ra, 0x1C($sp)
/* 0034 */ addiu  $sp, $sp, 0x20
/* 0038 */ jr     $ra
/* 003C */ nop

glabel SpellOverlay_dtor
/* 0040 */ lui    $gp, 0x0
/* 0044 */ ori    $gp, $gp, 0x0
/* 0048 */ nop
/* 004C */ addiu  $sp, $sp, -0x20
/* 0050 */ sw     $ra, 0x1C($sp)
/* 0054 */ sw     $gp, 0x18($sp)
/* 0058 */ sw     $a0, 0x20($sp)
/* 005C */ lw     $t9, GOT_camSetNearDefault($gp)
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $ra, 0x1C($sp)
/* 0070 */ addiu  $sp, $sp, 0x20
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 0
glabel SpellOverlay_setup
/* 007C */ lui    $gp, 0x0
/* 0080 */ ori    $gp, $gp, 0x0
/* 0084 */ nop
/* 0088 */ lw     $v1, GOT_data($gp)
/* 008C */ addiu  $sp, $sp, -0x38
/* 0090 */ sw     $ra, 0x2C($sp)
/* 0094 */ sw     $gp, 0x28($sp)
/* 0098 */ sw     $a1, 0x3C($sp)
/* 009C */ addiu  $v1, $v1, %lo(data_0)
/* 00A0 */ lw     $v0, 0xB8($a0)
/* 00A4 */ sw     $zero, 0xDC($a0)
/* 00A8 */ sw     $v1, 0x0($v0)
/* 00AC */ lb     $t6, 0x0($v1)
/* 00B0 */ bnez   $a2, .L15C
/* 00B4 */ sh     $t6, 0x4($v0)
/* 00B8 */ lh     $t0, 0x2($v1)
/* 00BC */ addiu  $at, $zero, -0x1
/* 00C0 */ beql   $t0, $at, .L114
/* 00C4 */ lh     $t0, 0x6($v1)
/* 00C8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 00CC */ sw     $zero, 0x10($sp)
/* 00D0 */ sw     $zero, 0x14($sp)
/* 00D4 */ lw     $t7, 0x0($t7)
/* 00D8 */ sw     $zero, 0x18($sp)
/* 00DC */ sw     $v0, 0x34($sp)
/* 00E0 */ sw     $a0, 0x38($sp)
/* 00E4 */ lw     $t8, 0x0($t7)
/* 00E8 */ andi   $a1, $t0, 0xFFFF
/* 00EC */ addiu  $a2, $zero, 0x7F
/* 00F0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 00F4 */ or     $a3, $zero, $zero
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $v0, 0x34($sp)
/* 0104 */ lw     $gp, 0x28($sp)
/* 0108 */ lw     $a0, 0x38($sp)
/* 010C */ lw     $v1, 0x0($v0)
/* 0110 */ lh     $t0, 0x6($v1)
.L114:
/* 0114 */ addiu  $at, $zero, -0x1
/* 0118 */ beql   $t0, $at, .L160
/* 011C */ lw     $t3, 0x3C($sp)
/* 0120 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0124 */ sw     $zero, 0x10($sp)
/* 0128 */ sw     $zero, 0x14($sp)
/* 012C */ lw     $t1, 0x0($t1)
/* 0130 */ sw     $zero, 0x18($sp)
/* 0134 */ sw     $a0, 0x38($sp)
/* 0138 */ lw     $t2, 0x0($t1)
/* 013C */ andi   $a1, $t0, 0xFFFF
/* 0140 */ addiu  $a2, $zero, 0x7F
/* 0144 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0148 */ addiu  $a3, $v0, 0x8
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x28($sp)
/* 0158 */ lw     $a0, 0x38($sp)
.L15C:
/* 015C */ lw     $t3, 0x3C($sp)
.L160:
/* 0160 */ lwc1   $f4, 0x8($t3)
/* 0164 */ swc1   $f4, 0xC($a0)
/* 0168 */ lw     $t4, 0x3C($sp)
/* 016C */ lwc1   $f6, 0xC($t4)
/* 0170 */ swc1   $f6, 0x10($a0)
/* 0174 */ lw     $t5, 0x3C($sp)
/* 0178 */ lwc1   $f8, 0x10($t5)
/* 017C */ sb     $zero, 0x36($a0)
/* 0180 */ swc1   $f8, 0x14($a0)
/* 0184 */ lw     $ra, 0x2C($sp)
/* 0188 */ jr     $ra
/* 018C */ addiu  $sp, $sp, 0x38

# export 1
glabel SpellOverlay_control
/* 0190 */ lui    $gp, 0x0
/* 0194 */ ori    $gp, $gp, 0x0
/* 0198 */ nop
/* 019C */ addiu  $sp, $sp, -0x20
/* 01A0 */ sw     $ra, 0x1C($sp)
/* 01A4 */ sw     $gp, 0x18($sp)
/* 01A8 */ lw     $t9, GOT_text($gp)
/* 01AC */ addiu  $a1, $zero, 0x1
/* 01B0 */ addiu  $a2, $zero, 0x3
/* 01B4 */ addiu  $t9, $t9, %lo(SpellOverlay_animateTexture)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x18($sp)
/* 01C4 */ lw     $ra, 0x1C($sp)
/* 01C8 */ addiu  $sp, $sp, 0x20
/* 01CC */ jr     $ra
/* 01D0 */ nop

# export 2
glabel SpellOverlay_update
/* 01D4 */ sw     $a0, 0x0($sp)
/* 01D8 */ jr     $ra
/* 01DC */ nop

# export 3
glabel SpellOverlay_print
/* 01E0 */ lui    $gp, 0x0
/* 01E4 */ ori    $gp, $gp, 0x0
/* 01E8 */ nop
/* 01EC */ addiu  $sp, $sp, -0x40
/* 01F0 */ sw     $s0, 0x1C($sp)
/* 01F4 */ or     $s0, $a0, $zero
/* 01F8 */ sw     $ra, 0x24($sp)
/* 01FC */ sw     $gp, 0x20($sp)
/* 0200 */ sw     $a1, 0x44($sp)
/* 0204 */ sw     $a2, 0x48($sp)
/* 0208 */ sw     $a3, 0x4C($sp)
/* 020C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0210 */ lw     $t0, 0xB8($s0)
/* 0214 */ jalr   $t9
/* 0218 */ sw     $t0, 0x30($sp)
/* 021C */ lw     $t0, 0x30($sp)
/* 0220 */ lw     $gp, 0x20($sp)
/* 0224 */ or     $a2, $v0, $zero
/* 0228 */ lh     $v1, 0x4($t0)
/* 022C */ beql   $v1, $zero, .L2F0
/* 0230 */ lhu    $t3, 0xB0($a2)
/* 0234 */ lbu    $a0, 0x36($s0)
/* 0238 */ sll    $a1, $a0, 16
/* 023C */ sra    $t6, $a1, 16
/* 0240 */ bnez   $a0, .L284
/* 0244 */ or     $a1, $t6, $zero
/* 0248 */ bgezl  $v1, .L288
/* 024C */ addiu  $at, $zero, 0xFF
/* 0250 */ sh     $zero, 0x4($t0)
/* 0254 */ lw     $t9, GOT_objDelete($gp)
/* 0258 */ sw     $t0, 0x30($sp)
/* 025C */ sw     $a2, 0x2C($sp)
/* 0260 */ sh     $t6, 0x36($sp)
/* 0264 */ jalr   $t9
/* 0268 */ or     $a0, $s0, $zero
/* 026C */ lw     $t0, 0x30($sp)
/* 0270 */ lw     $gp, 0x20($sp)
/* 0274 */ lh     $a1, 0x36($sp)
/* 0278 */ lw     $a2, 0x2C($sp)
/* 027C */ lbu    $a0, 0x36($s0)
/* 0280 */ lh     $v1, 0x4($t0)
.L284:
/* 0284 */ addiu  $at, $zero, 0xFF
.L288:
/* 0288 */ bne    $a0, $at, .L2A0
/* 028C */ nop
/* 0290 */ blez   $v1, .L2A0
/* 0294 */ nop
/* 0298 */ sh     $zero, 0x4($t0)
/* 029C */ lh     $v1, 0x4($t0)
.L2A0:
/* 02A0 */ lw     $t7, GOT_D_8008C950($gp)
/* 02A4 */ lbu    $t7, 0x0($t7)
/* 02A8 */ multu  $v1, $t7
/* 02AC */ mflo   $t8
/* 02B0 */ addu   $a1, $a1, $t8
/* 02B4 */ sll    $t9, $a1, 16
/* 02B8 */ sra    $a1, $t9, 16
/* 02BC */ bgez   $a1, .L2CC
/* 02C0 */ slti   $at, $a1, 0x100
/* 02C4 */ b      .L2E8
/* 02C8 */ or     $a1, $zero, $zero
.L2CC:
/* 02CC */ bnez   $at, .L2DC
/* 02D0 */ or     $v0, $a1, $zero
/* 02D4 */ b      .L2DC
/* 02D8 */ addiu  $v0, $zero, 0xFF
.L2DC:
/* 02DC */ sll    $a1, $v0, 16
/* 02E0 */ sra    $t2, $a1, 16
/* 02E4 */ or     $a1, $t2, $zero
.L2E8:
/* 02E8 */ sb     $a1, 0x36($s0)
/* 02EC */ lhu    $t3, 0xB0($a2)
.L2F0:
/* 02F0 */ andi   $t4, $t3, 0x1000
/* 02F4 */ bnel   $t4, $zero, .L484
/* 02F8 */ lw     $ra, 0x24($sp)
/* 02FC */ lw     $t9, GOT_func_80060B20($gp)
/* 0300 */ lw     $a0, GOT_ro($gp)
/* 0304 */ jalr   $t9
/* 0308 */ addiu  $a0, $a0, %lo(ro_10)
/* 030C */ lw     $gp, 0x20($sp)
/* 0310 */ lw     $t9, GOT_camGetActive($gp)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $gp, 0x20($sp)
/* 0320 */ lw     $t9, GOT_func_800013F0($gp)
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x20($sp)
/* 0330 */ swc1   $f0, 0x38($sp)
/* 0334 */ addiu  $a0, $zero, 0x2
/* 0338 */ lw     $t9, GOT_camSetActive($gp)
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $gp, 0x20($sp)
/* 0348 */ lw     $t9, GOT_camGetActive($gp)
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ lw     $gp, 0x20($sp)
/* 0358 */ mtc1   $zero, $f6
/* 035C */ mtc1   $zero, $f10
/* 0360 */ lw     $at, GOT_D_80092A70($gp)
/* 0364 */ lwc1   $f4, 0x0($at)
/* 0368 */ lw     $at, GOT_D_80092A74($gp)
/* 036C */ swc1   $f6, 0x10($v0)
/* 0370 */ swc1   $f4, 0xC($v0)
/* 0374 */ lwc1   $f8, 0x0($at)
/* 0378 */ sh     $zero, 0x4($v0)
/* 037C */ sh     $zero, 0x2($v0)
/* 0380 */ sh     $zero, 0x0($v0)
/* 0384 */ swc1   $f10, 0x2C($v0)
/* 0388 */ swc1   $f8, 0x14($v0)
/* 038C */ lw     $t9, GOT_camSetFov($gp)
/* 0390 */ lui    $at, 0x4220
/* 0394 */ mtc1   $at, $f12
/* 0398 */ jalr   $t9
/* 039C */ nop
/* 03A0 */ lw     $t5, 0x50($s0)
/* 03A4 */ lw     $gp, 0x20($sp)
/* 03A8 */ addiu  $t6, $zero, -0x8000
/* 03AC */ lwc1   $f16, 0x4($t5)
/* 03B0 */ lw     $v0, GOT_D_80092A70($gp)
/* 03B4 */ lui    $at, 0xBFC0
/* 03B8 */ sh     $zero, 0x4($s0)
/* 03BC */ sh     $t6, 0x0($s0)
/* 03C0 */ sh     $zero, 0x2($s0)
/* 03C4 */ swc1   $f16, 0x8($s0)
/* 03C8 */ mtc1   $at, $f0
/* 03CC */ lwc1   $f18, 0x0($v0)
/* 03D0 */ lw     $v1, GOT_D_80092A74($gp)
/* 03D4 */ swc1   $f0, 0x10($s0)
/* 03D8 */ swc1   $f18, 0xC($s0)
/* 03DC */ lwc1   $f4, 0x0($v1)
/* 03E0 */ swc1   $f4, 0x14($s0)
/* 03E4 */ lwc1   $f6, 0x0($v0)
/* 03E8 */ swc1   $f0, 0x1C($s0)
/* 03EC */ swc1   $f6, 0x18($s0)
/* 03F0 */ lwc1   $f8, 0x0($v1)
/* 03F4 */ swc1   $f8, 0x20($s0)
/* 03F8 */ lw     $t9, GOT_camApply($gp)
/* 03FC */ lw     $a1, 0x48($sp)
/* 0400 */ lw     $a0, 0x44($sp)
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x20($sp)
/* 0410 */ lui    $at, 0x3F80
/* 0414 */ mtc1   $at, $f10
/* 0418 */ lw     $t9, GOT_objDrawModel($gp)
/* 041C */ lw     $t7, 0x50($sp)
/* 0420 */ or     $a0, $s0, $zero
/* 0424 */ lw     $a1, 0x44($sp)
/* 0428 */ lw     $a2, 0x48($sp)
/* 042C */ lw     $a3, 0x4C($sp)
/* 0430 */ swc1   $f10, 0x14($sp)
/* 0434 */ jalr   $t9
/* 0438 */ sw     $t7, 0x10($sp)
/* 043C */ lw     $gp, 0x20($sp)
/* 0440 */ or     $a0, $zero, $zero
/* 0444 */ lw     $t9, GOT_camSetActive($gp)
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lw     $gp, 0x20($sp)
/* 0454 */ lwc1   $f12, 0x38($sp)
/* 0458 */ lw     $t9, GOT_camSetFov($gp)
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x20($sp)
/* 0468 */ lw     $a0, 0x44($sp)
/* 046C */ lw     $a1, 0x48($sp)
/* 0470 */ lw     $t9, GOT_camApply($gp)
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ lw     $gp, 0x20($sp)
/* 0480 */ lw     $ra, 0x24($sp)
.L484:
/* 0484 */ lw     $s0, 0x1C($sp)
/* 0488 */ addiu  $sp, $sp, 0x40
/* 048C */ jr     $ra
/* 0490 */ nop

# export 4
glabel SpellOverlay_free
/* 0494 */ lui    $gp, 0x0
/* 0498 */ ori    $gp, $gp, 0x0
/* 049C */ nop
/* 04A0 */ addiu  $sp, $sp, -0x20
/* 04A4 */ sw     $ra, 0x1C($sp)
/* 04A8 */ sw     $gp, 0x18($sp)
/* 04AC */ sw     $a1, 0x24($sp)
/* 04B0 */ lw     $v0, 0xB8($a0)
/* 04B4 */ lw     $a1, 0x8($v0)
/* 04B8 */ beql   $a1, $zero, .L4E4
/* 04BC */ lw     $ra, 0x1C($sp)
/* 04C0 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 04C4 */ or     $a0, $a1, $zero
/* 04C8 */ lw     $t6, 0x0($t6)
/* 04CC */ lw     $t7, 0x0($t6)
/* 04D0 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $gp, 0x18($sp)
/* 04E0 */ lw     $ra, 0x1C($sp)
.L4E4:
/* 04E4 */ addiu  $sp, $sp, 0x20
/* 04E8 */ jr     $ra
/* 04EC */ nop

# export 5
glabel SpellOverlay_getModelFlags
/* 04F0 */ sw     $a0, 0x0($sp)
/* 04F4 */ addiu  $v0, $zero, 0x9
/* 04F8 */ jr     $ra
/* 04FC */ nop

# export 6
glabel SpellOverlay_getStateSize
/* 0500 */ sw     $a0, 0x0($sp)
/* 0504 */ sw     $a1, 0x4($sp)
/* 0508 */ addiu  $v0, $zero, 0xC
/* 050C */ jr     $ra
/* 0510 */ nop

# speed becomes negative, plays the end sound; false if it is fading out already
# export 7
glabel SpellOverlay_startFadeOut
/* 0514 */ lui    $gp, 0x0
/* 0518 */ ori    $gp, $gp, 0x0
/* 051C */ nop
/* 0520 */ addiu  $sp, $sp, -0x30
/* 0524 */ sw     $ra, 0x2C($sp)
/* 0528 */ sw     $gp, 0x28($sp)
/* 052C */ lw     $v1, 0xB8($a0)
/* 0530 */ lh     $t6, 0x4($v1)
/* 0534 */ bgezl  $t6, .L548
/* 0538 */ lw     $v0, 0x0($v1)
/* 053C */ b      .L59C
/* 0540 */ or     $v0, $zero, $zero
/* 0544 */ lw     $v0, 0x0($v1)
.L548:
/* 0548 */ addiu  $at, $zero, -0x1
/* 054C */ lb     $t7, 0x1($v0)
/* 0550 */ negu   $t8, $t7
/* 0554 */ sh     $t8, 0x4($v1)
/* 0558 */ lh     $t0, 0x4($v0)
/* 055C */ beql   $t0, $at, .L59C
/* 0560 */ addiu  $v0, $zero, 0x1
/* 0564 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0568 */ sw     $zero, 0x10($sp)
/* 056C */ sw     $zero, 0x14($sp)
/* 0570 */ lw     $t9, 0x0($t9)
/* 0574 */ sw     $zero, 0x18($sp)
/* 0578 */ andi   $a1, $t0, 0xFFFF
/* 057C */ lw     $t1, 0x0($t9)
/* 0580 */ addiu  $a2, $zero, 0x7F
/* 0584 */ or     $a3, $zero, $zero
/* 0588 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ lw     $gp, 0x28($sp)
/* 0598 */ addiu  $v0, $zero, 0x1
.L59C:
/* 059C */ lw     $ra, 0x2C($sp)
/* 05A0 */ addiu  $sp, $sp, 0x30
/* 05A4 */ jr     $ra
/* 05A8 */ nop

# flag 1 scrolls across, 2 scrolls down, 4 runs through the frames
glabel SpellOverlay_animateTexture
/* 05AC */ lui    $gp, 0x0
/* 05B0 */ ori    $gp, $gp, 0x0
/* 05B4 */ nop
/* 05B8 */ addiu  $sp, $sp, -0x28
/* 05BC */ sw     $ra, 0x1C($sp)
/* 05C0 */ sw     $gp, 0x18($sp)
/* 05C4 */ sw     $a1, 0x2C($sp)
/* 05C8 */ sw     $a2, 0x30($sp)
/* 05CC */ lw     $t9, GOT_objFindTexture($gp)
/* 05D0 */ lw     $a1, 0x2C($sp)
/* 05D4 */ or     $a2, $zero, $zero
/* 05D8 */ jalr   $t9
/* 05DC */ addiu  $a1, $a1, -0x1
/* 05E0 */ beqz   $v0, .L658
/* 05E4 */ lw     $gp, 0x18($sp)
/* 05E8 */ lw     $t9, GOT_func_80060B20($gp)
/* 05EC */ lw     $a0, GOT_ro($gp)
/* 05F0 */ lw     $a1, 0x2C($sp)
/* 05F4 */ sw     $v0, 0x24($sp)
/* 05F8 */ jalr   $t9
/* 05FC */ addiu  $a0, $a0, %lo(ro_24)
/* 0600 */ lbu    $a0, 0x33($sp)
/* 0604 */ lw     $gp, 0x18($sp)
/* 0608 */ lw     $v1, 0x24($sp)
/* 060C */ andi   $t6, $a0, 0x1
/* 0610 */ beqz   $t6, .L624
/* 0614 */ andi   $t9, $a0, 0x2
/* 0618 */ lh     $t7, 0x8($v1)
/* 061C */ addiu  $t8, $t7, 0x20
/* 0620 */ sh     $t8, 0x8($v1)
.L624:
/* 0624 */ beqz   $t9, .L638
/* 0628 */ andi   $t2, $a0, 0x4
/* 062C */ lh     $t0, 0xA($v1)
/* 0630 */ addiu  $t1, $t0, 0x20
/* 0634 */ sh     $t1, 0xA($v1)
.L638:
/* 0638 */ beql   $t2, $zero, .L65C
/* 063C */ lw     $ra, 0x1C($sp)
/* 0640 */ lw     $t4, GOT_D_8008C950($gp)
/* 0644 */ lw     $t3, 0x0($v1)
/* 0648 */ lbu    $t4, 0x0($t4)
/* 064C */ sll    $t5, $t4, 2
/* 0650 */ addu   $v0, $t3, $t5
/* 0654 */ sw     $v0, 0x0($v1)
.L658:
/* 0658 */ lw     $ra, 0x1C($sp)
.L65C:
/* 065C */ addiu  $sp, $sp, 0x28
/* 0660 */ jr     $ra
/* 0664 */ nop
/* 0668 */ nop
/* 066C */ nop

dll_rodata
ro_0:
    .asciz " Playing Snd"
    .balign 4
ro_10:
    .asciz " DRAWING THE THING "
    .balign 4
ro_24:
    .asciz " Anim %i "
    .balign 4

dll_data
data_0:
    .word 0x0201019A
    .word 0xFFFFFFFF
data_8:
    .word 0x40800000  # 4f
    .word 0x00000000
