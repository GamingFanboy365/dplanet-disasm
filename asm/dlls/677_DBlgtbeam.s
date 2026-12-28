# DLL 677 (id 0x81D4): DBlgtbeam (objects: DBlgtbeam)
# text 0x1380, rodata 0x50, data 0x50, bss 0x0
.include "dll.inc"

dll_header 10, 1, 1
dll_ctor   DBlgtbeam_ctor
dll_dtor   DBlgtbeam_dtor
dll_export DBlgtbeam_setup  # 0
dll_export DBlgtbeam_control  # 1
dll_export DBlgtbeam_update  # 2
dll_export DBlgtbeam_print  # 3
dll_export DBlgtbeam_free  # 4
dll_export DBlgtbeam_getModelFlags  # 5
dll_export DBlgtbeam_getStateSize  # 6
dll_export DBlgtbeam_setState  # 7
dll_export DBlgtbeam_isOn  # 8
dll_export DBlgtbeam_hasNumber  # 9
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import objSetModelNo, 0x14
got_import D_8008C950, 0x18
got_import gDLL_amsfx, 0x1C
got_import objHitsOn, 0x20
got_import bitTableSet, 0x24
got_import sinCosF_B, 0x28
got_import objHitsOff, 0x2C
got_import mathRnd, 0x30
got_import gDLL_partfx, 0x34
got_import objDrawModel, 0x38
got_import objRemoveFromGroup, 0x3C
got_import objFindTexture, 0x40
got_import bcopy, 0x44
got_import objGetPlayer, 0x48
got_import sinCosF_A, 0x4C
dll_gp_relocs
    .word DBlgtbeam_setup
    .word DBlgtbeam_control
    .word DBlgtbeam_print
    .word DBlgtbeam_free
    .word DBlgtbeam_setState
    .word DBlgtbeam_scrollTexture
    .word DBlgtbeam_stretch
    .word DBlgtbeam_resetVertices
    .word DBlgtbeam_initAlpha
    .word DBlgtbeam_isPlayerInBeam
    .word DBlgtbeam_scrollTextureFrames
dll_data_relocs
dll_got_end

dll_text

glabel DBlgtbeam_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBlgtbeam_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBlgtbeam_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x48
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a2, 0x50($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0044 */ or     $a0, $s0, $zero
/* 0048 */ addiu  $a1, $zero, 0x2A
/* 004C */ jalr   $t9
/* 0050 */ sw     $a3, 0x4C($sp)
/* 0054 */ lw     $a3, 0x4C($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $v0, 0xB8($s0)
/* 0060 */ lbu    $t6, 0x1A($a3)
/* 0064 */ lw     $at, GOT_ro($gp)
/* 0068 */ or     $v1, $zero, $zero
/* 006C */ sll    $t7, $t6, 8
/* 0070 */ sh     $t7, 0x0($s0)
/* 0074 */ lbu    $t8, 0x19($a3)
/* 0078 */ sll    $t9, $t8, 8
/* 007C */ sh     $t9, 0x2($s0)
/* 0080 */ sb     $zero, 0x0($v0)
/* 0084 */ lb     $t1, 0xAD($s0)
/* 0088 */ lw     $t0, 0x7C($s0)
/* 008C */ lwc1   $f4, %lo(ro_C)($at)
/* 0090 */ sll    $t2, $t1, 2
/* 0094 */ addu   $t3, $t0, $t2
/* 0098 */ lw     $a0, 0x0($t3)
/* 009C */ lw     $at, GOT_ro($gp)
/* 00A0 */ lw     $a1, 0x0($a0)
/* 00A4 */ swc1   $f4, 0xC($v0)
/* 00A8 */ lwc1   $f6, %lo(ro_10)($at)
/* 00AC */ or     $a0, $zero, $zero
/* 00B0 */ swc1   $f6, 0x8($v0)
/* 00B4 */ lh     $t4, 0x62($a1)
/* 00B8 */ blezl  $t4, .L124
/* 00BC */ lbu    $t9, 0x1B($a3)
/* 00C0 */ lw     $t5, 0x4($a1)
.LC4:
/* 00C4 */ lwc1   $f10, 0xC($v0)
/* 00C8 */ addu   $t6, $t5, $a0
/* 00CC */ lh     $t7, 0x4($t6)
/* 00D0 */ mtc1   $t7, $f8
/* 00D4 */ nop
/* 00D8 */ cvt.s.w $f0, $f8
/* 00DC */ c.lt.s $f0, $f10
/* 00E0 */ nop
/* 00E4 */ bc1fl  .LF4
/* 00E8 */ lwc1   $f16, 0x8($v0)
/* 00EC */ swc1   $f0, 0xC($v0)
/* 00F0 */ lwc1   $f16, 0x8($v0)
.LF4:
/* 00F4 */ c.lt.s $f16, $f0
/* 00F8 */ nop
/* 00FC */ bc1fl  .L10C
/* 0100 */ lh     $t8, 0x62($a1)
/* 0104 */ swc1   $f0, 0x8($v0)
/* 0108 */ lh     $t8, 0x62($a1)
.L10C:
/* 010C */ addiu  $v1, $v1, 0x1
/* 0110 */ addiu  $a0, $a0, 0x10
/* 0114 */ slt    $at, $v1, $t8
/* 0118 */ bnel   $at, $zero, .LC4
/* 011C */ lw     $t5, 0x4($a1)
/* 0120 */ lbu    $t9, 0x1B($a3)
.L124:
/* 0124 */ lui    $at, 0x42C8
/* 0128 */ mtc1   $at, $f4
/* 012C */ sh     $t9, 0x2A($v0)
/* 0130 */ lwc1   $f18, 0x1C($a3)
/* 0134 */ lw     $t9, GOT_text($gp)
/* 0138 */ or     $a0, $s0, $zero
/* 013C */ mul.s  $f6, $f18, $f4
/* 0140 */ addiu  $t9, $t9, %lo(DBlgtbeam_calcBounds)
/* 0144 */ addiu  $a1, $v0, 0x1C
/* 0148 */ addiu  $a2, $sp, 0x28
/* 014C */ trunc.w.s $f8, $f6
/* 0150 */ mfc1   $t0, $f8
/* 0154 */ nop
/* 0158 */ sh     $t0, 0x2C($v0)
/* 015C */ jalr   $t9
/* 0160 */ sw     $v0, 0x38($sp)
/* 0164 */ lw     $v0, 0x38($sp)
/* 0168 */ lui    $at, 0x41B0
/* 016C */ mtc1   $at, $f10
/* 0170 */ lwc1   $f16, 0x1C($v0)
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ or     $a0, $s0, $zero
/* 017C */ div.s  $f18, $f10, $f16
/* 0180 */ or     $a1, $zero, $zero
/* 0184 */ swc1   $f18, 0x10($v0)
/* 0188 */ lw     $t9, GOT_objSetModelNo($gp)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $t2, 0x50($sp)
/* 0198 */ lw     $gp, 0x18($sp)
/* 019C */ lw     $v0, 0x38($sp)
/* 01A0 */ bnel   $t2, $zero, .L1C8
/* 01A4 */ lw     $ra, 0x1C($sp)
/* 01A8 */ lw     $t9, GOT_text($gp)
/* 01AC */ or     $a0, $s0, $zero
/* 01B0 */ lw     $a1, 0xC($v0)
/* 01B4 */ addiu  $t9, $t9, %lo(DBlgtbeam_initAlpha)
/* 01B8 */ jalr   $t9
/* 01BC */ lw     $a2, 0x8($v0)
/* 01C0 */ lw     $gp, 0x18($sp)
/* 01C4 */ lw     $ra, 0x1C($sp)
.L1C8:
/* 01C8 */ lw     $s0, 0x14($sp)
/* 01CC */ addiu  $sp, $sp, 0x48
/* 01D0 */ jr     $ra
/* 01D4 */ nop

# export 1
glabel DBlgtbeam_control
/* 01D8 */ lui    $gp, 0x0
/* 01DC */ ori    $gp, $gp, 0x0
/* 01E0 */ nop
/* 01E4 */ addiu  $sp, $sp, -0x80
/* 01E8 */ sw     $s3, 0x34($sp)
/* 01EC */ sw     $s2, 0x30($sp)
/* 01F0 */ addiu  $s2, $sp, 0x44
/* 01F4 */ or     $s3, $a0, $zero
/* 01F8 */ sw     $ra, 0x3C($sp)
/* 01FC */ sw     $gp, 0x38($sp)
/* 0200 */ sw     $s1, 0x2C($sp)
/* 0204 */ sw     $s0, 0x28($sp)
/* 0208 */ lw     $t7, GOT_data($gp)
/* 020C */ addiu  $t6, $sp, 0x64
/* 0210 */ lw     $t2, GOT_data($gp)
/* 0214 */ addiu  $t7, $t7, %lo(data_10)
/* 0218 */ lw     $at, 0x0($t7)
/* 021C */ lw     $t0, 0x4($t7)
/* 0220 */ addiu  $t2, $t2, %lo(data_1C)
/* 0224 */ sw     $at, 0x0($t6)
/* 0228 */ lw     $at, 0x8($t7)
/* 022C */ sw     $t0, 0x4($t6)
/* 0230 */ lw     $t9, GOT_data($gp)
/* 0234 */ sw     $at, 0x8($t6)
/* 0238 */ lwr    $at, 0x2($t2)
/* 023C */ addiu  $t1, $sp, 0x48
/* 0240 */ addiu  $t9, $t9, %lo(data_20)
/* 0244 */ swr    $at, 0x2($t1)
/* 0248 */ lwr    $at, 0x2($t9)
/* 024C */ swr    $at, 0x2($s2)
/* 0250 */ lw     $s0, 0xB8($s3)
/* 0254 */ lw     $s1, 0x4C($s3)
/* 0258 */ lh     $t0, 0x28($s0)
/* 025C */ slti   $at, $t0, 0x6
/* 0260 */ beqz   $at, .L28C
/* 0264 */ nop
/* 0268 */ lbu    $v0, 0x0($s0)
/* 026C */ slti   $at, $v0, 0x3
/* 0270 */ beqz   $at, .L28C
/* 0274 */ nop
/* 0278 */ lh     $t4, 0x2C($s0)
/* 027C */ addiu  $t3, $v0, 0x1
/* 0280 */ beqz   $v0, .L28C
/* 0284 */ sh     $t4, 0x28($s0)
/* 0288 */ sb     $t3, 0x0($s0)
.L28C:
/* 028C */ lw     $t2, GOT_D_8008C950($gp)
/* 0290 */ lh     $t1, 0x28($s0)
/* 0294 */ lbu    $t2, 0x0($t2)
/* 0298 */ subu   $t5, $t1, $t2
/* 029C */ sh     $t5, 0x28($s0)
/* 02A0 */ lh     $t6, 0x28($s0)
/* 02A4 */ bgez   $t6, .L2C0
/* 02A8 */ nop
/* 02AC */ lbu    $t8, 0x0($s0)
/* 02B0 */ slti   $at, $t8, 0x3
/* 02B4 */ beqz   $at, .L2C0
/* 02B8 */ nop
/* 02BC */ sh     $zero, 0x28($s0)
.L2C0:
/* 02C0 */ lw     $t9, GOT_text($gp)
/* 02C4 */ or     $a0, $s3, $zero
/* 02C8 */ or     $a1, $s0, $zero
/* 02CC */ addiu  $t9, $t9, %lo(DBlgtbeam_scrollTexture)
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lbu    $t9, 0x0($s0)
/* 02DC */ lw     $gp, 0x38($sp)
/* 02E0 */ sltiu  $at, $t9, 0x7
/* 02E4 */ beql   $at, $zero, .L7C8
/* 02E8 */ lw     $ra, 0x3C($sp)
/* 02EC */ lw     $at, GOT_ro($gp)
/* 02F0 */ sll    $t9, $t9, 2
/* 02F4 */ addu   $at, $at, $t9
/* 02F8 */ lw     $t9, %lo(jtbl_14)($at)
/* 02FC */ addu   $t9, $t9, $gp
/* 0300 */ jr     $t9
/* 0304 */ nop
.L308:
/* 0308 */ b      .L7C4
/* 030C */ sb     $zero, 0x36($s3)
.L310:
/* 0310 */ lw     $t9, GOT_text($gp)
/* 0314 */ or     $a0, $s3, $zero
/* 0318 */ addiu  $t9, $t9, %lo(DBlgtbeam_resetVertices)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lbu    $t7, 0x19($s1)
/* 0328 */ lw     $gp, 0x38($sp)
/* 032C */ or     $a0, $s3, $zero
/* 0330 */ sll    $t0, $t7, 8
/* 0334 */ sh     $t0, 0x2($s3)
/* 0338 */ lw     $t9, GOT_objSetModelNo($gp)
/* 033C */ or     $a1, $zero, $zero
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x38($sp)
/* 034C */ sw     $zero, 0x10($sp)
/* 0350 */ sw     $zero, 0x14($sp)
/* 0354 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0358 */ sw     $zero, 0x18($sp)
/* 035C */ or     $a0, $s3, $zero
/* 0360 */ lw     $t4, 0x0($t4)
/* 0364 */ addiu  $a1, $zero, 0xA24
/* 0368 */ addiu  $a2, $zero, 0x7F
/* 036C */ lw     $t3, 0x0($t4)
/* 0370 */ or     $a3, $zero, $zero
/* 0374 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lh     $v1, 0x2A($s0)
/* 0384 */ lw     $gp, 0x38($sp)
/* 0388 */ addiu  $t1, $zero, 0x1
/* 038C */ sh     $v1, 0x28($s0)
/* 0390 */ lh     $t2, 0x28($s0)
/* 0394 */ mtc1   $v1, $f8
/* 0398 */ sb     $t1, 0x0($s0)
/* 039C */ mtc1   $t2, $f4
/* 03A0 */ cvt.s.w $f10, $f8
/* 03A4 */ lw     $a2, 0x8($s0)
/* 03A8 */ lw     $a3, 0xC($s0)
/* 03AC */ lw     $t9, GOT_text($gp)
/* 03B0 */ addiu  $t5, $zero, 0x1
/* 03B4 */ cvt.s.w $f6, $f4
/* 03B8 */ sw     $t5, 0x14($sp)
/* 03BC */ sw     $s2, 0x10($sp)
/* 03C0 */ lwc1   $f18, 0x10($s0)
/* 03C4 */ addiu  $t9, $t9, %lo(DBlgtbeam_stretch)
/* 03C8 */ or     $a0, $s3, $zero
/* 03CC */ div.s  $f16, $f6, $f10
/* 03D0 */ swc1   $f18, 0x18($sp)
/* 03D4 */ mfc1   $a1, $f16
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ b      .L7C4
/* 03E4 */ lw     $gp, 0x38($sp)
.L3E8:
/* 03E8 */ addiu  $t6, $zero, 0xFF
/* 03EC */ sb     $t6, 0x36($s3)
/* 03F0 */ lh     $t7, 0x2A($s0)
/* 03F4 */ lh     $t8, 0x28($s0)
/* 03F8 */ lw     $a3, 0xC($s0)
/* 03FC */ mtc1   $t7, $f6
/* 0400 */ mtc1   $t8, $f4
/* 0404 */ lw     $a2, 0x8($s0)
/* 0408 */ cvt.s.w $f10, $f6
/* 040C */ lw     $t9, GOT_text($gp)
/* 0410 */ addiu  $t0, $zero, 0x1
/* 0414 */ sw     $t0, 0x14($sp)
/* 0418 */ sw     $s2, 0x10($sp)
/* 041C */ cvt.s.w $f8, $f4
/* 0420 */ lwc1   $f16, 0x10($s0)
/* 0424 */ addiu  $t9, $t9, %lo(DBlgtbeam_stretch)
/* 0428 */ or     $a0, $s3, $zero
/* 042C */ swc1   $f16, 0x18($sp)
/* 0430 */ div.s  $f0, $f8, $f10
/* 0434 */ mfc1   $a1, $f0
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ b      .L7C4
/* 0444 */ lw     $gp, 0x38($sp)
.L448:
/* 0448 */ lh     $t4, 0x28($s0)
/* 044C */ lh     $t3, 0x2C($s0)
/* 0450 */ lw     $a2, 0x8($s0)
/* 0454 */ mtc1   $t4, $f18
/* 0458 */ mtc1   $t3, $f6
/* 045C */ lw     $a3, 0xC($s0)
/* 0460 */ cvt.s.w $f4, $f18
/* 0464 */ addiu  $t9, $sp, 0x48
/* 0468 */ sw     $t9, 0x10($sp)
/* 046C */ lw     $t9, GOT_text($gp)
/* 0470 */ sw     $zero, 0x14($sp)
/* 0474 */ cvt.s.w $f8, $f6
/* 0478 */ lwc1   $f16, 0x10($s0)
/* 047C */ addiu  $t9, $t9, %lo(DBlgtbeam_stretch)
/* 0480 */ or     $a0, $s3, $zero
/* 0484 */ swc1   $f16, 0x18($sp)
/* 0488 */ div.s  $f10, $f4, $f8
/* 048C */ mfc1   $a1, $f10
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ b      .L7C4
/* 049C */ lw     $gp, 0x38($sp)
.L4A0:
/* 04A0 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 04A4 */ sw     $zero, 0x10($sp)
/* 04A8 */ sw     $zero, 0x14($sp)
/* 04AC */ lw     $t1, 0x0($t1)
/* 04B0 */ sw     $zero, 0x18($sp)
/* 04B4 */ or     $a0, $s3, $zero
/* 04B8 */ lw     $t2, 0x0($t1)
/* 04BC */ addiu  $a1, $zero, 0xA26
/* 04C0 */ addiu  $a2, $zero, 0x7F
/* 04C4 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 04C8 */ or     $a3, $zero, $zero
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $gp, 0x38($sp)
/* 04D8 */ addiu  $t5, $zero, 0x4
/* 04DC */ sb     $t5, 0x0($s0)
/* 04E0 */ lw     $t9, GOT_objSetModelNo($gp)
/* 04E4 */ or     $a0, $s3, $zero
/* 04E8 */ addiu  $a1, $zero, 0x1
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lw     $gp, 0x38($sp)
/* 04F8 */ or     $a0, $s3, $zero
/* 04FC */ lw     $t9, GOT_objHitsOn($gp)
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lwc1   $f18, 0x10($s3)
/* 050C */ lw     $gp, 0x38($sp)
/* 0510 */ addiu  $t6, $zero, 0xFF
/* 0514 */ sb     $t6, 0x36($s3)
/* 0518 */ lui    $at, 0x3F80
/* 051C */ swc1   $f18, 0x18($s0)
/* 0520 */ lwc1   $f6, 0x10($s3)
/* 0524 */ mtc1   $at, $f4
/* 0528 */ lbu    $t8, 0x2F($s0)
/* 052C */ sub.s  $f8, $f6, $f4
/* 0530 */ andi   $t7, $t8, 0xFF7F
/* 0534 */ sb     $t7, 0x2F($s0)
/* 0538 */ b      .L7C4
/* 053C */ swc1   $f8, 0x14($s0)
.L540:
/* 0540 */ lw     $t9, GOT_text($gp)
/* 0544 */ sh     $zero, 0x2($s3)
/* 0548 */ or     $a0, $s3, $zero
/* 054C */ addiu  $t9, $t9, %lo(DBlgtbeam_isPlayerInBeam)
/* 0550 */ jalr   $t9
/* 0554 */ addiu  $a1, $sp, 0x64
/* 0558 */ beqz   $v0, .L5C0
/* 055C */ lw     $gp, 0x38($sp)
/* 0560 */ lw     $at, GOT_ro($gp)
/* 0564 */ lwc1   $f10, 0x10($s3)
/* 0568 */ lwc1   $f6, 0x14($s0)
/* 056C */ lwc1   $f16, %lo(ro_30)($at)
/* 0570 */ lw     $at, GOT_ro($gp)
/* 0574 */ mul.s  $f18, $f10, $f16
/* 0578 */ lwc1   $f4, %lo(ro_34)($at)
/* 057C */ mul.s  $f8, $f6, $f4
/* 0580 */ add.s  $f10, $f18, $f8
/* 0584 */ swc1   $f10, 0x10($s3)
/* 0588 */ lbu    $v0, 0x2F($s0)
/* 058C */ srl    $t0, $v0, 7
/* 0590 */ bnel   $t0, $zero, .L5B8
/* 0594 */ ori    $t3, $v0, 0x80
/* 0598 */ lw     $t9, GOT_bitTableSet($gp)
/* 059C */ addiu  $a0, $zero, 0x82B
/* 05A0 */ lbu    $a1, 0x18($s1)
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ lw     $gp, 0x38($sp)
/* 05B0 */ lbu    $v0, 0x2F($s0)
/* 05B4 */ ori    $t3, $v0, 0x80
.L5B8:
/* 05B8 */ b      .L628
/* 05BC */ sb     $t3, 0x2F($s0)
.L5C0:
/* 05C0 */ lh     $t1, 0x28($s0)
/* 05C4 */ addiu  $t2, $t1, 0x400
/* 05C8 */ sh     $t2, 0x28($s0)
/* 05CC */ lw     $t9, GOT_sinCosF_B($gp)
/* 05D0 */ lh     $a0, 0x28($s0)
/* 05D4 */ jalr   $t9
/* 05D8 */ nop
/* 05DC */ lw     $gp, 0x38($sp)
/* 05E0 */ lwc1   $f4, 0x18($s0)
/* 05E4 */ lw     $at, GOT_ro($gp)
/* 05E8 */ lwc1   $f16, %lo(ro_38)($at)
/* 05EC */ lw     $at, GOT_ro($gp)
/* 05F0 */ mul.s  $f6, $f0, $f16
/* 05F4 */ lwc1   $f8, %lo(ro_3C)($at)
/* 05F8 */ lw     $at, GOT_ro($gp)
/* 05FC */ lwc1   $f16, 0x10($s3)
/* 0600 */ add.s  $f18, $f6, $f4
/* 0604 */ lwc1   $f6, %lo(ro_40)($at)
/* 0608 */ mul.s  $f10, $f18, $f8
/* 060C */ nop
/* 0610 */ mul.s  $f4, $f16, $f6
/* 0614 */ add.s  $f18, $f10, $f4
/* 0618 */ swc1   $f18, 0x10($s3)
/* 061C */ lbu    $t9, 0x2F($s0)
/* 0620 */ andi   $t5, $t9, 0xFF7F
/* 0624 */ sb     $t5, 0x2F($s0)
.L628:
/* 0628 */ lw     $t9, GOT_text($gp)
/* 062C */ or     $a0, $s3, $zero
/* 0630 */ addiu  $t9, $t9, %lo(DBlgtbeam_scrollTextureFrames)
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ b      .L7C4
/* 0640 */ lw     $gp, 0x38($sp)
.L644:
/* 0644 */ lw     $t8, GOT_D_8008C950($gp)
/* 0648 */ lbu    $t6, 0x36($s3)
/* 064C */ lbu    $t8, 0x0($t8)
/* 0650 */ sll    $t7, $t8, 2
/* 0654 */ subu   $t7, $t7, $t8
/* 0658 */ slt    $at, $t6, $t7
/* 065C */ beqz   $at, .L6C0
/* 0660 */ nop
/* 0664 */ sb     $zero, 0x36($s3)
/* 0668 */ lbu    $t0, 0x2F($s0)
/* 066C */ sb     $zero, 0x0($s0)
/* 0670 */ or     $a0, $s3, $zero
/* 0674 */ andi   $t4, $t0, 0xFF7F
/* 0678 */ sb     $t4, 0x2F($s0)
/* 067C */ lw     $t9, GOT_objHitsOff($gp)
/* 0680 */ jalr   $t9
/* 0684 */ nop
/* 0688 */ lw     $gp, 0x38($sp)
/* 068C */ or     $a0, $s3, $zero
/* 0690 */ or     $a1, $zero, $zero
/* 0694 */ lw     $t9, GOT_objSetModelNo($gp)
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lwc1   $f8, 0x8($s1)
/* 06A4 */ lw     $gp, 0x38($sp)
/* 06A8 */ swc1   $f8, 0xC($s3)
/* 06AC */ lwc1   $f16, 0xC($s1)
/* 06B0 */ swc1   $f16, 0x10($s3)
/* 06B4 */ lwc1   $f6, 0x10($s1)
/* 06B8 */ b      .L7AC
/* 06BC */ swc1   $f6, 0x14($s3)
.L6C0:
/* 06C0 */ lw     $t9, GOT_mathRnd($gp)
/* 06C4 */ addiu  $a0, $zero, -0x1A
/* 06C8 */ addiu  $a1, $zero, 0x1A
/* 06CC */ jalr   $t9
/* 06D0 */ nop
/* 06D4 */ mtc1   $v0, $f10
/* 06D8 */ lw     $gp, 0x38($sp)
/* 06DC */ addiu  $a0, $zero, -0x1A
/* 06E0 */ cvt.s.w $f4, $f10
/* 06E4 */ lw     $t9, GOT_mathRnd($gp)
/* 06E8 */ addiu  $a1, $zero, 0x1A
/* 06EC */ jalr   $t9
/* 06F0 */ swc1   $f4, 0x58($sp)
/* 06F4 */ lw     $gp, 0x38($sp)
/* 06F8 */ mtc1   $v0, $f18
/* 06FC */ or     $s0, $zero, $zero
/* 0700 */ lw     $v1, GOT_D_8008C950($gp)
/* 0704 */ cvt.s.w $f8, $f18
/* 0708 */ addiu  $s1, $sp, 0x4C
/* 070C */ lbu    $v1, 0x0($v1)
/* 0710 */ blez   $v1, .L798
/* 0714 */ swc1   $f8, 0x60($sp)
/* 0718 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 071C */ lw     $t1, 0x0($s2)
.L720:
/* 0720 */ addiu  $t3, $zero, -0x1
/* 0724 */ sw     $t3, 0x10($sp)
/* 0728 */ sw     $zero, 0x14($sp)
/* 072C */ lw     $t2, 0x0($t1)
/* 0730 */ or     $a0, $s3, $zero
/* 0734 */ addiu  $a1, $zero, 0x3C2
/* 0738 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 073C */ or     $a2, $s1, $zero
/* 0740 */ addiu  $a3, $zero, 0x1
/* 0744 */ jalr   $t9
/* 0748 */ nop
/* 074C */ lw     $t8, 0x0($s2)
/* 0750 */ addiu  $t5, $zero, -0x1
/* 0754 */ sw     $t5, 0x10($sp)
/* 0758 */ sw     $zero, 0x14($sp)
/* 075C */ lw     $t6, 0x0($t8)
/* 0760 */ lw     $gp, 0x38($sp)
/* 0764 */ or     $a0, $s3, $zero
/* 0768 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 076C */ addiu  $a1, $zero, 0x3C0
/* 0770 */ or     $a2, $s1, $zero
/* 0774 */ jalr   $t9
/* 0778 */ addiu  $a3, $zero, 0x2
/* 077C */ lw     $gp, 0x38($sp)
/* 0780 */ addiu  $s0, $s0, 0x1
/* 0784 */ lw     $v1, GOT_D_8008C950($gp)
/* 0788 */ lbu    $v1, 0x0($v1)
/* 078C */ slt    $at, $s0, $v1
/* 0790 */ bnel   $at, $zero, .L720
/* 0794 */ lw     $t1, 0x0($s2)
.L798:
/* 0798 */ lbu    $t7, 0x36($s3)
/* 079C */ sll    $t0, $v1, 2
/* 07A0 */ subu   $t0, $t0, $v1
/* 07A4 */ subu   $t4, $t7, $t0
/* 07A8 */ sb     $t4, 0x36($s3)
.L7AC:
/* 07AC */ lw     $t9, GOT_text($gp)
/* 07B0 */ or     $a0, $s3, $zero
/* 07B4 */ addiu  $t9, $t9, %lo(DBlgtbeam_scrollTextureFrames)
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $gp, 0x38($sp)
.L7C4:
/* 07C4 */ lw     $ra, 0x3C($sp)
.L7C8:
/* 07C8 */ lw     $s0, 0x28($sp)
/* 07CC */ lw     $s1, 0x2C($sp)
/* 07D0 */ lw     $s2, 0x30($sp)
/* 07D4 */ lw     $s3, 0x34($sp)
/* 07D8 */ jr     $ra
/* 07DC */ addiu  $sp, $sp, 0x80

# export 2
glabel DBlgtbeam_update
/* 07E0 */ sw     $a0, 0x0($sp)
/* 07E4 */ jr     $ra
/* 07E8 */ nop

# export 3
glabel DBlgtbeam_print
/* 07EC */ lui    $gp, 0x0
/* 07F0 */ ori    $gp, $gp, 0x0
/* 07F4 */ nop
/* 07F8 */ addiu  $sp, $sp, -0x28
/* 07FC */ sw     $ra, 0x24($sp)
/* 0800 */ sw     $gp, 0x20($sp)
/* 0804 */ lb     $t6, 0x3F($sp)
/* 0808 */ lw     $v0, 0xB8($a0)
/* 080C */ beql   $t6, $zero, .L844
/* 0810 */ lw     $ra, 0x24($sp)
/* 0814 */ lbu    $t7, 0x0($v0)
/* 0818 */ lw     $t8, 0x38($sp)
/* 081C */ lui    $at, 0x3F80
/* 0820 */ beql   $t7, $zero, .L844
/* 0824 */ lw     $ra, 0x24($sp)
/* 0828 */ lw     $t9, GOT_objDrawModel($gp)
/* 082C */ mtc1   $at, $f18
/* 0830 */ sw     $t8, 0x10($sp)
/* 0834 */ jalr   $t9
/* 0838 */ swc1   $f18, 0x14($sp)
/* 083C */ lw     $gp, 0x20($sp)
/* 0840 */ lw     $ra, 0x24($sp)
.L844:
/* 0844 */ addiu  $sp, $sp, 0x28
/* 0848 */ jr     $ra
/* 084C */ nop

# export 4
glabel DBlgtbeam_free
/* 0850 */ lui    $gp, 0x0
/* 0854 */ ori    $gp, $gp, 0x0
/* 0858 */ nop
/* 085C */ addiu  $sp, $sp, -0x20
/* 0860 */ sw     $ra, 0x1C($sp)
/* 0864 */ sw     $gp, 0x18($sp)
/* 0868 */ sw     $a1, 0x24($sp)
/* 086C */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0870 */ addiu  $a1, $zero, 0x2A
/* 0874 */ jalr   $t9
/* 0878 */ nop
/* 087C */ lw     $gp, 0x18($sp)
/* 0880 */ lw     $ra, 0x1C($sp)
/* 0884 */ addiu  $sp, $sp, 0x20
/* 0888 */ jr     $ra
/* 088C */ nop

# export 5
glabel DBlgtbeam_getModelFlags
/* 0890 */ sw     $a0, 0x0($sp)
/* 0894 */ or     $v0, $zero, $zero
/* 0898 */ jr     $ra
/* 089C */ nop

# export 6
glabel DBlgtbeam_getStateSize
/* 08A0 */ sw     $a0, 0x0($sp)
/* 08A4 */ sw     $a1, 0x4($sp)
/* 08A8 */ addiu  $v0, $zero, 0x30
/* 08AC */ jr     $ra
/* 08B0 */ nop

# export 7; sets state 0 or 4 to a new one, returns 1 if taken
# export 7
glabel DBlgtbeam_setState
/* 08B4 */ lui    $gp, 0x0
/* 08B8 */ ori    $gp, $gp, 0x0
/* 08BC */ nop
/* 08C0 */ addiu  $sp, $sp, -0x30
/* 08C4 */ sw     $ra, 0x2C($sp)
/* 08C8 */ sw     $gp, 0x28($sp)
/* 08CC */ lw     $v0, 0xB8($a0)
/* 08D0 */ addiu  $at, $zero, 0x4
/* 08D4 */ lbu    $v1, 0x0($v0)
/* 08D8 */ beql   $v1, $zero, .L8E8
/* 08DC */ addiu  $at, $zero, 0x5
/* 08E0 */ bne    $v1, $at, .L950
/* 08E4 */ addiu  $at, $zero, 0x5
.L8E8:
/* 08E8 */ bne    $a1, $at, .L908
/* 08EC */ sb     $a1, 0x0($v0)
/* 08F0 */ andi   $t6, $a1, 0xFF
/* 08F4 */ addiu  $at, $zero, 0x4
/* 08F8 */ bnel   $t6, $at, .L90C
/* 08FC */ addiu  $at, $zero, 0x6
/* 0900 */ b      .L954
/* 0904 */ or     $v0, $zero, $zero
.L908:
/* 0908 */ addiu  $at, $zero, 0x6
.L90C:
/* 090C */ bne    $a1, $at, .L948
/* 0910 */ nop
/* 0914 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0918 */ sw     $zero, 0x10($sp)
/* 091C */ sw     $zero, 0x14($sp)
/* 0920 */ lw     $t7, 0x0($t7)
/* 0924 */ sw     $zero, 0x18($sp)
/* 0928 */ addiu  $a1, $zero, 0xA27
/* 092C */ lw     $t8, 0x0($t7)
/* 0930 */ addiu  $a2, $zero, 0x7F
/* 0934 */ or     $a3, $zero, $zero
/* 0938 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 093C */ jalr   $t9
/* 0940 */ nop
/* 0944 */ lw     $gp, 0x28($sp)
.L948:
/* 0948 */ b      .L954
/* 094C */ addiu  $v0, $zero, 0x1
.L950:
/* 0950 */ or     $v0, $zero, $zero
.L954:
/* 0954 */ lw     $ra, 0x2C($sp)
/* 0958 */ addiu  $sp, $sp, 0x30
/* 095C */ jr     $ra
/* 0960 */ nop

# export 8; is it in state 3 or 4?
# export 8
glabel DBlgtbeam_isOn
/* 0964 */ lw     $v1, 0xB8($a0)
/* 0968 */ lbu    $a1, 0x0($v1)
/* 096C */ xori   $v0, $a1, 0x4
/* 0970 */ sltiu  $v0, $v0, 0x1
/* 0974 */ bnez   $v0, .L984
/* 0978 */ nop
/* 097C */ xori   $v0, $a1, 0x3
/* 0980 */ sltiu  $v0, $v0, 0x1
.L984:
/* 0984 */ jr     $ra
/* 0988 */ nop

# export 9; is this the beam with the given number?
# export 9
glabel DBlgtbeam_hasNumber
/* 098C */ lw     $v1, 0x4C($a0)
/* 0990 */ lbu    $t6, 0x18($v1)
/* 0994 */ xor    $v0, $a1, $t6
/* 0998 */ sltiu  $v0, $v0, 0x1
/* 099C */ jr     $ra
/* 09A0 */ nop

# scrolls its texture both ways
glabel DBlgtbeam_scrollTexture
/* 09A4 */ lui    $gp, 0x0
/* 09A8 */ ori    $gp, $gp, 0x0
/* 09AC */ nop
/* 09B0 */ addiu  $sp, $sp, -0x20
/* 09B4 */ sw     $ra, 0x1C($sp)
/* 09B8 */ sw     $gp, 0x18($sp)
/* 09BC */ sw     $a1, 0x24($sp)
/* 09C0 */ lw     $t9, GOT_objFindTexture($gp)
/* 09C4 */ or     $a1, $zero, $zero
/* 09C8 */ or     $a2, $zero, $zero
/* 09CC */ jalr   $t9
/* 09D0 */ nop
/* 09D4 */ beqz   $v0, .LA1C
/* 09D8 */ lw     $gp, 0x18($sp)
/* 09DC */ lh     $t6, 0xA($v0)
/* 09E0 */ addiu  $t7, $t6, 0x40
/* 09E4 */ sh     $t7, 0xA($v0)
/* 09E8 */ lh     $v1, 0xA($v0)
/* 09EC */ slti   $at, $v1, 0x801
/* 09F0 */ bnez   $at, .L9FC
/* 09F4 */ addiu  $t8, $v1, -0x800
/* 09F8 */ sh     $t8, 0xA($v0)
.L9FC:
/* 09FC */ lh     $t9, 0x8($v0)
/* 0A00 */ addiu  $t0, $t9, 0x40
/* 0A04 */ sh     $t0, 0x8($v0)
/* 0A08 */ lh     $v1, 0x8($v0)
/* 0A0C */ slti   $at, $v1, 0x801
/* 0A10 */ bnez   $at, .LA1C
/* 0A14 */ addiu  $t1, $v1, -0x800
/* 0A18 */ sh     $t1, 0x8($v0)
.LA1C:
/* 0A1C */ lw     $ra, 0x1C($sp)
/* 0A20 */ addiu  $sp, $sp, 0x20
/* 0A24 */ jr     $ra
/* 0A28 */ nop

# moves the vertices of two marked colours along the beam by its progress
glabel DBlgtbeam_stretch
/* 0A2C */ lui    $gp, 0x0
/* 0A30 */ ori    $gp, $gp, 0x0
/* 0A34 */ nop
/* 0A38 */ addiu  $sp, $sp, -0x68
/* 0A3C */ sdc1   $f20, 0x8($sp)
/* 0A40 */ mtc1   $a2, $f20
/* 0A44 */ mtc1   $a1, $f12
/* 0A48 */ mtc1   $a3, $f14
/* 0A4C */ lw     $a2, 0x7C($sp)
/* 0A50 */ sdc1   $f22, 0x10($sp)
/* 0A54 */ lw     $t7, GOT_data($gp)
/* 0A58 */ addiu  $t6, $sp, 0x34
/* 0A5C */ lw     $t3, GOT_data($gp)
/* 0A60 */ addiu  $t7, $t7, %lo(data_24)
/* 0A64 */ lw     $at, 0x0($t7)
/* 0A68 */ lw     $t1, 0x4($t7)
/* 0A6C */ addiu  $t3, $t3, %lo(data_34)
/* 0A70 */ sw     $at, 0x0($t6)
/* 0A74 */ sw     $t1, 0x4($t6)
/* 0A78 */ lw     $t1, 0xC($t7)
/* 0A7C */ lw     $at, 0x8($t7)
/* 0A80 */ addiu  $t2, $sp, 0x24
/* 0A84 */ sw     $t1, 0xC($t6)
/* 0A88 */ sw     $at, 0x8($t6)
/* 0A8C */ lw     $t9, 0x4($t3)
/* 0A90 */ lw     $at, 0x0($t3)
/* 0A94 */ lw     $t6, GOT_data($gp)
/* 0A98 */ sw     $t9, 0x4($t2)
/* 0A9C */ sw     $at, 0x0($t2)
/* 0AA0 */ lw     $at, 0x8($t3)
/* 0AA4 */ lw     $t9, 0xC($t3)
/* 0AA8 */ addiu  $t6, $t6, %lo(data_44)
/* 0AAC */ sw     $at, 0x8($t2)
/* 0AB0 */ sw     $t9, 0xC($t2)
/* 0AB4 */ lwr    $at, 0x2($t6)
/* 0AB8 */ addiu  $t8, $sp, 0x20
/* 0ABC */ swr    $at, 0x2($t8)
/* 0AC0 */ lb     $t2, 0xAD($a0)
/* 0AC4 */ lw     $t4, 0x7C($a0)
/* 0AC8 */ lwc1   $f2, 0x80($sp)
/* 0ACC */ sll    $t3, $t2, 2
/* 0AD0 */ addu   $t9, $t4, $t3
/* 0AD4 */ lw     $v0, 0x0($t9)
/* 0AD8 */ lui    $at, 0x3F80
/* 0ADC */ lw     $a3, 0x78($sp)
/* 0AE0 */ lhu    $t1, 0x34($v0)
/* 0AE4 */ lw     $v1, 0x0($v0)
/* 0AE8 */ sra    $t7, $t1, 1
/* 0AEC */ andi   $t8, $t7, 0x1
/* 0AF0 */ xori   $t6, $t8, 0x1
/* 0AF4 */ sll    $t5, $t6, 2
/* 0AF8 */ addu   $t2, $v0, $t5
/* 0AFC */ bnez   $a2, .LB20
/* 0B00 */ lw     $a1, 0x4($t2)
/* 0B04 */ lui    $at, 0x3F80
/* 0B08 */ mtc1   $at, $f18
/* 0B0C */ nop
/* 0B10 */ sub.s  $f4, $f18, $f2
/* 0B14 */ mul.s  $f6, $f4, $f12
/* 0B18 */ b      .LB2C
/* 0B1C */ add.s  $f0, $f6, $f2
.LB20:
/* 0B20 */ mtc1   $at, $f18
/* 0B24 */ nop
/* 0B28 */ mov.s  $f0, $f18
.LB2C:
/* 0B2C */ beqz   $a2, .LB50
/* 0B30 */ lui    $at, 0x3F40
/* 0B34 */ sub.s  $f8, $f18, $f12
/* 0B38 */ lui    $at, 0x3F40
/* 0B3C */ mtc1   $at, $f10
/* 0B40 */ nop
/* 0B44 */ mul.s  $f4, $f8, $f10
/* 0B48 */ b      .LB60
/* 0B4C */ add.s  $f2, $f4, $f12
.LB50:
/* 0B50 */ mtc1   $at, $f6
/* 0B54 */ nop
/* 0B58 */ mul.s  $f2, $f12, $f6
/* 0B5C */ nop
.LB60:
/* 0B60 */ lh     $t4, 0x62($v1)
/* 0B64 */ or     $v0, $zero, $zero
/* 0B68 */ lui    $at, 0x437F
/* 0B6C */ blezl  $t4, .LD94
/* 0B70 */ ldc1   $f20, 0x8($sp)
/* 0B74 */ mtc1   $at, $f22
/* 0B78 */ or     $t0, $a1, $zero
/* 0B7C */ lw     $t3, 0x4($v1)
.LB80:
/* 0B80 */ sll    $t9, $v0, 4
/* 0B84 */ lbu    $t1, 0x0($a3)
/* 0B88 */ addu   $a0, $t3, $t9
/* 0B8C */ lbu    $a1, 0xC($a0)
/* 0B90 */ bnel   $a1, $t1, .LC20
/* 0B94 */ lbu    $t5, 0x20($sp)
/* 0B98 */ lbu    $t7, 0xD($a0)
/* 0B9C */ lbu    $t8, 0x1($a3)
/* 0BA0 */ bnel   $t7, $t8, .LC20
/* 0BA4 */ lbu    $t5, 0x20($sp)
/* 0BA8 */ lbu    $t6, 0xE($a0)
/* 0BAC */ lbu    $t5, 0x2($a3)
/* 0BB0 */ bnel   $t6, $t5, .LC20
/* 0BB4 */ lbu    $t5, 0x20($sp)
/* 0BB8 */ sub.s  $f8, $f14, $f20
/* 0BBC */ mul.s  $f10, $f8, $f12
/* 0BC0 */ add.s  $f4, $f10, $f20
/* 0BC4 */ trunc.w.s $f6, $f4
/* 0BC8 */ mfc1   $t4, $f6
/* 0BCC */ nop
/* 0BD0 */ sh     $t4, 0x4($t0)
/* 0BD4 */ lh     $t3, 0x2($a0)
/* 0BD8 */ mtc1   $t3, $f8
/* 0BDC */ nop
/* 0BE0 */ cvt.s.w $f10, $f8
/* 0BE4 */ mul.s  $f4, $f10, $f0
/* 0BE8 */ trunc.w.s $f6, $f4
/* 0BEC */ mfc1   $t1, $f6
/* 0BF0 */ nop
/* 0BF4 */ sh     $t1, 0x2($t0)
/* 0BF8 */ lh     $t7, 0x0($a0)
/* 0BFC */ mtc1   $t7, $f8
/* 0C00 */ nop
/* 0C04 */ cvt.s.w $f10, $f8
/* 0C08 */ mul.s  $f4, $f10, $f0
/* 0C0C */ trunc.w.s $f6, $f4
/* 0C10 */ mfc1   $t6, $f6
/* 0C14 */ b      .LCC4
/* 0C18 */ sh     $t6, 0x0($t0)
/* 0C1C */ lbu    $t5, 0x20($sp)
.LC20:
/* 0C20 */ lbu    $t4, 0x21($sp)
/* 0C24 */ bnel   $a1, $t5, .LCB0
/* 0C28 */ lh     $t9, 0x4($a0)
/* 0C2C */ lbu    $t2, 0xD($a0)
/* 0C30 */ lbu    $t9, 0x22($sp)
/* 0C34 */ bnel   $t2, $t4, .LCB0
/* 0C38 */ lh     $t9, 0x4($a0)
/* 0C3C */ lbu    $t3, 0xE($a0)
/* 0C40 */ bnel   $t3, $t9, .LCB0
/* 0C44 */ lh     $t9, 0x4($a0)
/* 0C48 */ sub.s  $f8, $f14, $f20
/* 0C4C */ mul.s  $f10, $f8, $f2
/* 0C50 */ add.s  $f4, $f10, $f20
/* 0C54 */ trunc.w.s $f6, $f4
/* 0C58 */ mfc1   $t7, $f6
/* 0C5C */ nop
/* 0C60 */ sh     $t7, 0x4($t0)
/* 0C64 */ lh     $t8, 0x2($a0)
/* 0C68 */ mtc1   $t8, $f8
/* 0C6C */ nop
/* 0C70 */ cvt.s.w $f10, $f8
/* 0C74 */ mul.s  $f4, $f10, $f0
/* 0C78 */ trunc.w.s $f6, $f4
/* 0C7C */ mfc1   $t5, $f6
/* 0C80 */ nop
/* 0C84 */ sh     $t5, 0x2($t0)
/* 0C88 */ lh     $t2, 0x0($a0)
/* 0C8C */ mtc1   $t2, $f8
/* 0C90 */ nop
/* 0C94 */ cvt.s.w $f10, $f8
/* 0C98 */ mul.s  $f4, $f10, $f0
/* 0C9C */ trunc.w.s $f6, $f4
/* 0CA0 */ mfc1   $t3, $f6
/* 0CA4 */ b      .LCC4
/* 0CA8 */ sh     $t3, 0x0($t0)
/* 0CAC */ lh     $t9, 0x4($a0)
.LCB0:
/* 0CB0 */ sh     $t9, 0x4($t0)
/* 0CB4 */ lh     $t1, 0x2($a0)
/* 0CB8 */ sh     $t1, 0x2($t0)
/* 0CBC */ lh     $t7, 0x0($a0)
/* 0CC0 */ sh     $t7, 0x0($t0)
.LCC4:
/* 0CC4 */ beql   $a2, $zero, .LD7C
/* 0CC8 */ lh     $t2, 0x62($v1)
/* 0CCC */ lh     $t8, 0x4($a0)
/* 0CD0 */ sub.s  $f6, $f14, $f20
/* 0CD4 */ addiu  $t5, $zero, 0x1
/* 0CD8 */ mtc1   $t8, $f8
/* 0CDC */ lui    $at, 0x4F00
/* 0CE0 */ cvt.s.w $f10, $f8
/* 0CE4 */ sub.s  $f4, $f10, $f20
/* 0CE8 */ div.s  $f8, $f4, $f6
/* 0CEC */ sub.s  $f16, $f18, $f8
/* 0CF0 */ mul.s  $f10, $f22, $f16
/* 0CF4 */ cfc1   $t6, $31
/* 0CF8 */ ctc1   $t5, $31
/* 0CFC */ nop
/* 0D00 */ cvt.w.s $f4, $f10
/* 0D04 */ cfc1   $t5, $31
/* 0D08 */ nop
/* 0D0C */ andi   $t5, $t5, 0x78
/* 0D10 */ beql   $t5, $zero, .LD60
/* 0D14 */ mfc1   $t5, $f4
/* 0D18 */ mtc1   $at, $f4
/* 0D1C */ addiu  $t5, $zero, 0x1
/* 0D20 */ sub.s  $f4, $f10, $f4
/* 0D24 */ ctc1   $t5, $31
/* 0D28 */ nop
/* 0D2C */ cvt.w.s $f4, $f4
/* 0D30 */ cfc1   $t5, $31
/* 0D34 */ nop
/* 0D38 */ andi   $t5, $t5, 0x78
/* 0D3C */ bnez   $t5, .LD54
/* 0D40 */ nop
/* 0D44 */ mfc1   $t5, $f4
/* 0D48 */ lui    $at, 0x8000
/* 0D4C */ b      .LD6C
/* 0D50 */ or     $t5, $t5, $at
.LD54:
/* 0D54 */ b      .LD6C
/* 0D58 */ addiu  $t5, $zero, -0x1
/* 0D5C */ mfc1   $t5, $f4
.LD60:
/* 0D60 */ nop
/* 0D64 */ bltz   $t5, .LD54
/* 0D68 */ nop
.LD6C:
/* 0D6C */ ctc1   $t6, $31
/* 0D70 */ sb     $t5, 0xF($t0)
/* 0D74 */ nop
/* 0D78 */ lh     $t2, 0x62($v1)
.LD7C:
/* 0D7C */ addiu  $v0, $v0, 0x1
/* 0D80 */ addiu  $t0, $t0, 0x10
/* 0D84 */ slt    $at, $v0, $t2
/* 0D88 */ bnel   $at, $zero, .LB80
/* 0D8C */ lw     $t3, 0x4($v1)
/* 0D90 */ ldc1   $f20, 0x8($sp)
.LD94:
/* 0D94 */ ldc1   $f22, 0x10($sp)
/* 0D98 */ jr     $ra
/* 0D9C */ addiu  $sp, $sp, 0x68

# copies the model's original vertices to both buffers
glabel DBlgtbeam_resetVertices
/* 0DA0 */ lui    $gp, 0x0
/* 0DA4 */ ori    $gp, $gp, 0x0
/* 0DA8 */ nop
/* 0DAC */ addiu  $sp, $sp, -0x28
/* 0DB0 */ sw     $ra, 0x1C($sp)
/* 0DB4 */ sw     $gp, 0x18($sp)
/* 0DB8 */ or     $a3, $a0, $zero
/* 0DBC */ lb     $t7, 0xAD($a3)
/* 0DC0 */ lw     $t6, 0x7C($a3)
/* 0DC4 */ sll    $t8, $t7, 2
/* 0DC8 */ addu   $t9, $t6, $t8
/* 0DCC */ lw     $v1, 0x0($t9)
/* 0DD0 */ lw     $t9, GOT_bcopy($gp)
/* 0DD4 */ lw     $v0, 0x0($v1)
/* 0DD8 */ lw     $a1, 0x4($v1)
/* 0DDC */ lh     $a2, 0x62($v0)
/* 0DE0 */ lw     $a0, 0x4($v0)
/* 0DE4 */ sw     $v1, 0x24($sp)
/* 0DE8 */ sll    $t0, $a2, 4
/* 0DEC */ or     $a2, $t0, $zero
/* 0DF0 */ jalr   $t9
/* 0DF4 */ sw     $v0, 0x20($sp)
/* 0DF8 */ lw     $v0, 0x20($sp)
/* 0DFC */ lw     $gp, 0x18($sp)
/* 0E00 */ lw     $v1, 0x24($sp)
/* 0E04 */ lh     $a2, 0x62($v0)
/* 0E08 */ lw     $t9, GOT_bcopy($gp)
/* 0E0C */ lw     $a0, 0x4($v0)
/* 0E10 */ sll    $t1, $a2, 4
/* 0E14 */ or     $a2, $t1, $zero
/* 0E18 */ jalr   $t9
/* 0E1C */ lw     $a1, 0x8($v1)
/* 0E20 */ lw     $gp, 0x18($sp)
/* 0E24 */ lw     $ra, 0x1C($sp)
/* 0E28 */ addiu  $sp, $sp, 0x28
/* 0E2C */ jr     $ra
/* 0E30 */ nop

# alpha of the vertices falls off along the beam
glabel DBlgtbeam_initAlpha
/* 0E34 */ lui    $gp, 0x0
/* 0E38 */ ori    $gp, $gp, 0x0
/* 0E3C */ nop
/* 0E40 */ addiu  $sp, $sp, -0x10
/* 0E44 */ mtc1   $a1, $f14
/* 0E48 */ mtc1   $a2, $f12
/* 0E4C */ sdc1   $f20, 0x8($sp)
/* 0E50 */ lb     $t7, 0xAD($a0)
/* 0E54 */ lw     $t6, 0x7C($a0)
/* 0E58 */ lui    $at, 0x437F
/* 0E5C */ sll    $t8, $t7, 2
/* 0E60 */ addu   $t9, $t6, $t8
/* 0E64 */ lw     $a3, 0x0($t9)
/* 0E68 */ mtc1   $at, $f20
/* 0E6C */ lui    $at, 0x3F80
/* 0E70 */ lw     $v1, 0x0($a3)
/* 0E74 */ mtc1   $at, $f18
/* 0E78 */ lui    $at, 0x3FA0
/* 0E7C */ mtc1   $at, $f16
/* 0E80 */ or     $a2, $zero, $zero
/* 0E84 */ addiu  $t1, $zero, 0x8
/* 0E88 */ lh     $t0, 0x62($v1)
.LE8C:
/* 0E8C */ lw     $v0, 0x4($a3)
/* 0E90 */ blez   $t0, .LF88
/* 0E94 */ or     $a0, $zero, $zero
/* 0E98 */ sub.s  $f2, $f14, $f12
/* 0E9C */ or     $a1, $v0, $zero
.LEA0:
/* 0EA0 */ lw     $t2, 0x4($v1)
/* 0EA4 */ sll    $t3, $a0, 4
/* 0EA8 */ lui    $at, 0x4F00
/* 0EAC */ addu   $v0, $t2, $t3
/* 0EB0 */ lh     $t4, 0x4($v0)
/* 0EB4 */ mtc1   $t4, $f4
/* 0EB8 */ nop
/* 0EBC */ cvt.s.w $f6, $f4
/* 0EC0 */ sub.s  $f8, $f6, $f12
/* 0EC4 */ div.s  $f10, $f8, $f2
/* 0EC8 */ sub.s  $f0, $f16, $f10
/* 0ECC */ c.lt.s $f18, $f0
/* 0ED0 */ nop
/* 0ED4 */ bc1f   .LEE0
/* 0ED8 */ nop
/* 0EDC */ mov.s  $f0, $f18
.LEE0:
/* 0EE0 */ mul.s  $f4, $f0, $f0
/* 0EE4 */ addiu  $t7, $zero, 0x1
/* 0EE8 */ sub.s  $f0, $f18, $f4
/* 0EEC */ sub.s  $f0, $f18, $f0
/* 0EF0 */ mul.s  $f6, $f20, $f0
/* 0EF4 */ cfc1   $t5, $31
/* 0EF8 */ ctc1   $t7, $31
/* 0EFC */ nop
/* 0F00 */ cvt.w.s $f8, $f6
/* 0F04 */ cfc1   $t7, $31
/* 0F08 */ nop
/* 0F0C */ andi   $t7, $t7, 0x78
/* 0F10 */ beql   $t7, $zero, .LF60
/* 0F14 */ mfc1   $t7, $f8
/* 0F18 */ mtc1   $at, $f8
/* 0F1C */ addiu  $t7, $zero, 0x1
/* 0F20 */ sub.s  $f8, $f6, $f8
/* 0F24 */ ctc1   $t7, $31
/* 0F28 */ nop
/* 0F2C */ cvt.w.s $f8, $f8
/* 0F30 */ cfc1   $t7, $31
/* 0F34 */ nop
/* 0F38 */ andi   $t7, $t7, 0x78
/* 0F3C */ bnez   $t7, .LF54
/* 0F40 */ nop
/* 0F44 */ mfc1   $t7, $f8
/* 0F48 */ lui    $at, 0x8000
/* 0F4C */ b      .LF6C
/* 0F50 */ or     $t7, $t7, $at
.LF54:
/* 0F54 */ b      .LF6C
/* 0F58 */ addiu  $t7, $zero, -0x1
/* 0F5C */ mfc1   $t7, $f8
.LF60:
/* 0F60 */ nop
/* 0F64 */ bltz   $t7, .LF54
/* 0F68 */ nop
.LF6C:
/* 0F6C */ sb     $t7, 0xF($a1)
/* 0F70 */ lh     $t0, 0x62($v1)
/* 0F74 */ addiu  $a0, $a0, 0x1
/* 0F78 */ ctc1   $t5, $31
/* 0F7C */ slt    $at, $a0, $t0
/* 0F80 */ bnez   $at, .LEA0
/* 0F84 */ addiu  $a1, $a1, 0x10
.LF88:
/* 0F88 */ addiu  $a2, $a2, 0x4
/* 0F8C */ bne    $a2, $t1, .LE8C
/* 0F90 */ addiu  $a3, $a3, 0x4
/* 0F94 */ ldc1   $f20, 0x8($sp)
/* 0F98 */ jr     $ra
/* 0F9C */ addiu  $sp, $sp, 0x10

# same code as CFBrickTest_calcBounds: Largest and smallest coordinates of the model's vertices, scaled.
glabel DBlgtbeam_calcBounds
/* 0FA0 */ addiu  $sp, $sp, -0x8
/* 0FA4 */ sw     $s0, 0x4($sp)
/* 0FA8 */ lw     $t6, 0x7C($a0)
/* 0FAC */ or     $t0, $zero, $zero
/* 0FB0 */ or     $t1, $a1, $zero
/* 0FB4 */ lw     $v0, 0x0($t6)
/* 0FB8 */ or     $t3, $a2, $zero
/* 0FBC */ addiu  $t5, $zero, 0x3
/* 0FC0 */ lw     $v1, 0x0($v0)
/* 0FC4 */ lw     $t2, 0x4($v1)
/* 0FC8 */ addiu  $t0, $t0, 0x1
/* 0FCC */ beq    $t0, $t5, .L100C
/* 0FD0 */ lh     $t7, 0x0($t2)
.LFD4:
/* 0FD4 */ mtc1   $t7, $f18
/* 0FD8 */ addiu  $t0, $t0, 0x1
/* 0FDC */ addiu  $t1, $t1, 0x4
/* 0FE0 */ cvt.s.w $f18, $f18
/* 0FE4 */ addiu  $t2, $t2, 0x2
/* 0FE8 */ addiu  $t3, $t3, 0x4
/* 0FEC */ swc1   $f18, -0x4($t1)
/* 0FF0 */ lh     $t8, -0x2($t2)
/* 0FF4 */ mtc1   $t8, $f18
/* 0FF8 */ nop
/* 0FFC */ cvt.s.w $f18, $f18
/* 1000 */ swc1   $f18, -0x4($t3)
/* 1004 */ bne    $t0, $t5, .LFD4
/* 1008 */ lh     $t7, 0x0($t2)
.L100C:
/* 100C */ mtc1   $t7, $f18
/* 1010 */ addiu  $t1, $t1, 0x4
/* 1014 */ addiu  $t2, $t2, 0x2
/* 1018 */ cvt.s.w $f18, $f18
/* 101C */ addiu  $t3, $t3, 0x4
/* 1020 */ swc1   $f18, -0x4($t1)
/* 1024 */ lh     $t8, -0x2($t2)
/* 1028 */ mtc1   $t8, $f18
/* 102C */ nop
/* 1030 */ cvt.s.w $f18, $f18
/* 1034 */ swc1   $f18, -0x4($t3)
/* 1038 */ lh     $t9, 0x62($v1)
/* 103C */ addiu  $t4, $zero, 0x1
/* 1040 */ addiu  $s0, $zero, 0x6
/* 1044 */ slti   $at, $t9, 0x2
/* 1048 */ bnel   $at, $zero, .L10E4
/* 104C */ or     $t4, $zero, $zero
/* 1050 */ lw     $t6, 0x4($v1)
.L1054:
/* 1054 */ sll    $t7, $t4, 4
/* 1058 */ or     $t1, $a1, $zero
/* 105C */ or     $v0, $zero, $zero
/* 1060 */ or     $t3, $a2, $zero
/* 1064 */ addu   $t2, $t6, $t7
.L1068:
/* 1068 */ lh     $t8, 0x0($t2)
/* 106C */ lwc1   $f18, 0x0($t1)
/* 1070 */ addiu  $v0, $v0, 0x2
/* 1074 */ mtc1   $t8, $f16
/* 1078 */ nop
/* 107C */ cvt.s.w $f0, $f16
/* 1080 */ c.lt.s $f18, $f0
/* 1084 */ nop
/* 1088 */ bc1fl  .L10A8
/* 108C */ lwc1   $f6, 0x0($t3)
/* 1090 */ swc1   $f0, 0x0($t1)
/* 1094 */ lh     $t9, 0x0($t2)
/* 1098 */ mtc1   $t9, $f4
/* 109C */ nop
/* 10A0 */ cvt.s.w $f0, $f4
/* 10A4 */ lwc1   $f6, 0x0($t3)
.L10A8:
/* 10A8 */ addiu  $t1, $t1, 0x4
/* 10AC */ addiu  $t2, $t2, 0x2
/* 10B0 */ c.lt.s $f0, $f6
/* 10B4 */ nop
/* 10B8 */ bc1f   .L10C4
/* 10BC */ nop
/* 10C0 */ swc1   $f0, 0x0($t3)
.L10C4:
/* 10C4 */ bne    $v0, $s0, .L1068
/* 10C8 */ addiu  $t3, $t3, 0x4
/* 10CC */ lh     $v0, 0x62($v1)
/* 10D0 */ addiu  $t4, $t4, 0x1
/* 10D4 */ slt    $at, $t4, $v0
/* 10D8 */ bnel   $at, $zero, .L1054
/* 10DC */ lw     $t6, 0x4($v1)
/* 10E0 */ or     $t4, $zero, $zero
.L10E4:
/* 10E4 */ or     $v0, $a1, $zero
/* 10E8 */ or     $v1, $a2, $zero
/* 10EC */ lwc1   $f14, 0x0($v0)
/* 10F0 */ lwc1   $f16, 0x8($a0)
/* 10F4 */ addiu  $t4, $t4, 0x1
/* 10F8 */ mul.s  $f18, $f14, $f16
/* 10FC */ beql   $t4, $t5, .L113C
/* 1100 */ swc1   $f18, 0x0($v0)
/* 1104 */ swc1   $f18, 0x0($v0)
.L1108:
/* 1108 */ lwc1   $f16, 0x0($v1)
/* 110C */ lwc1   $f14, 0x8($a0)
/* 1110 */ addiu  $t4, $t4, 0x1
/* 1114 */ addiu  $v0, $v0, 0x4
/* 1118 */ mul.s  $f14, $f16, $f14
/* 111C */ addiu  $v1, $v1, 0x4
/* 1120 */ swc1   $f14, -0x4($v1)
/* 1124 */ lwc1   $f14, 0x0($v0)
/* 1128 */ lwc1   $f16, 0x8($a0)
/* 112C */ mul.s  $f18, $f14, $f16
/* 1130 */ bnel   $t4, $t5, .L1108
/* 1134 */ swc1   $f18, 0x0($v0)
/* 1138 */ swc1   $f18, 0x0($v0)
.L113C:
/* 113C */ lwc1   $f16, 0x0($v1)
/* 1140 */ lwc1   $f14, 0x8($a0)
/* 1144 */ addiu  $v0, $v0, 0x4
/* 1148 */ addiu  $v1, $v1, 0x4
/* 114C */ mul.s  $f14, $f16, $f14
/* 1150 */ swc1   $f14, -0x4($v1)
/* 1154 */ or     $v0, $zero, $zero
/* 1158 */ lw     $s0, 0x4($sp)
/* 115C */ jr     $ra
/* 1160 */ addiu  $sp, $sp, 0x8

# is the player inside the beam's width and within 15 in height?
glabel DBlgtbeam_isPlayerInBeam
/* 1164 */ lui    $gp, 0x0
/* 1168 */ ori    $gp, $gp, 0x0
/* 116C */ nop
/* 1170 */ addiu  $sp, $sp, -0x38
/* 1174 */ sw     $s0, 0x14($sp)
/* 1178 */ or     $s0, $a0, $zero
/* 117C */ sw     $ra, 0x1C($sp)
/* 1180 */ sw     $gp, 0x18($sp)
/* 1184 */ sw     $a1, 0x3C($sp)
/* 1188 */ lw     $t9, GOT_objGetPlayer($gp)
/* 118C */ jalr   $t9
/* 1190 */ nop
/* 1194 */ lwc1   $f0, 0xC($v0)
/* 1198 */ lwc1   $f2, 0xC($s0)
/* 119C */ lw     $gp, 0x18($sp)
/* 11A0 */ or     $v1, $v0, $zero
/* 11A4 */ c.le.s $f2, $f0
/* 11A8 */ nop
/* 11AC */ bc1fl  .L11C0
/* 11B0 */ sub.s  $f14, $f0, $f2
/* 11B4 */ b      .L11C4
/* 11B8 */ sub.s  $f14, $f0, $f2
/* 11BC */ sub.s  $f14, $f0, $f2
.L11C0:
/* 11C0 */ neg.s  $f14, $f14
.L11C4:
/* 11C4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 11C8 */ lh     $a0, 0x0($s0)
/* 11CC */ swc1   $f14, 0x24($sp)
/* 11D0 */ jalr   $t9
/* 11D4 */ sw     $v1, 0x34($sp)
/* 11D8 */ lw     $v1, 0x34($sp)
/* 11DC */ lwc1   $f12, 0x14($s0)
/* 11E0 */ lwc1   $f14, 0x24($sp)
/* 11E4 */ lwc1   $f2, 0x14($v1)
/* 11E8 */ lw     $gp, 0x18($sp)
/* 11EC */ mul.s  $f18, $f0, $f14
/* 11F0 */ c.le.s $f12, $f2
/* 11F4 */ nop
/* 11F8 */ bc1fl  .L120C
/* 11FC */ sub.s  $f14, $f2, $f12
/* 1200 */ b      .L1210
/* 1204 */ sub.s  $f14, $f2, $f12
/* 1208 */ sub.s  $f14, $f2, $f12
.L120C:
/* 120C */ neg.s  $f14, $f14
.L1210:
/* 1210 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1214 */ lh     $a0, 0x0($s0)
/* 1218 */ swc1   $f18, 0x30($sp)
/* 121C */ swc1   $f14, 0x24($sp)
/* 1220 */ jalr   $t9
/* 1224 */ sw     $v1, 0x34($sp)
/* 1228 */ lw     $v1, 0x34($sp)
/* 122C */ lwc1   $f12, 0x10($s0)
/* 1230 */ lw     $gp, 0x18($sp)
/* 1234 */ lwc1   $f2, 0x10($v1)
/* 1238 */ lwc1   $f14, 0x24($sp)
/* 123C */ lwc1   $f18, 0x30($sp)
/* 1240 */ c.le.s $f12, $f2
/* 1244 */ lw     $v0, 0x3C($sp)
/* 1248 */ lw     $ra, 0x1C($sp)
/* 124C */ bc1fl  .L1260
/* 1250 */ sub.s  $f16, $f2, $f12
/* 1254 */ b      .L1264
/* 1258 */ sub.s  $f16, $f2, $f12
/* 125C */ sub.s  $f16, $f2, $f12
.L1260:
/* 1260 */ neg.s  $f16, $f16
.L1264:
/* 1264 */ lwc1   $f4, 0x0($v0)
/* 1268 */ lw     $s0, 0x14($sp)
/* 126C */ c.lt.s $f18, $f4
/* 1270 */ nop
/* 1274 */ bc1fl  .L12BC
/* 1278 */ or     $v0, $zero, $zero
/* 127C */ mul.s  $f6, $f0, $f14
/* 1280 */ lwc1   $f8, 0x8($v0)
/* 1284 */ lui    $at, 0x4170
/* 1288 */ c.lt.s $f6, $f8
/* 128C */ nop
/* 1290 */ bc1fl  .L12BC
/* 1294 */ or     $v0, $zero, $zero
/* 1298 */ mtc1   $at, $f10
/* 129C */ nop
/* 12A0 */ c.lt.s $f16, $f10
/* 12A4 */ nop
/* 12A8 */ bc1fl  .L12BC
/* 12AC */ or     $v0, $zero, $zero
/* 12B0 */ b      .L12BC
/* 12B4 */ addiu  $v0, $zero, 0x1
/* 12B8 */ or     $v0, $zero, $zero
.L12BC:
/* 12BC */ jr     $ra
/* 12C0 */ addiu  $sp, $sp, 0x38

# scrolls its texture and runs through its frames
glabel DBlgtbeam_scrollTextureFrames
/* 12C4 */ lui    $gp, 0x0
/* 12C8 */ ori    $gp, $gp, 0x0
/* 12CC */ nop
/* 12D0 */ addiu  $sp, $sp, -0x20
/* 12D4 */ sw     $ra, 0x1C($sp)
/* 12D8 */ sw     $gp, 0x18($sp)
/* 12DC */ lw     $t9, GOT_objFindTexture($gp)
/* 12E0 */ or     $a1, $zero, $zero
/* 12E4 */ or     $a2, $zero, $zero
/* 12E8 */ jalr   $t9
/* 12EC */ nop
/* 12F0 */ beqz   $v0, .L1364
/* 12F4 */ lw     $gp, 0x18($sp)
/* 12F8 */ lh     $t6, 0xA($v0)
/* 12FC */ lw     $t3, GOT_D_8008C950($gp)
/* 1300 */ lw     $t2, 0x0($v0)
/* 1304 */ addiu  $t7, $t6, 0x40
/* 1308 */ bgez   $t7, .L131C
/* 130C */ andi   $t8, $t7, 0x7FF
/* 1310 */ beqz   $t8, .L131C
/* 1314 */ nop
/* 1318 */ addiu  $t8, $t8, -0x800
.L131C:
/* 131C */ sh     $t8, 0xA($v0)
/* 1320 */ lh     $t9, 0xA($v0)
/* 1324 */ addiu  $t0, $t9, 0x8
/* 1328 */ bgez   $t0, .L133C
/* 132C */ andi   $t1, $t0, 0x7FF
/* 1330 */ beqz   $t1, .L133C
/* 1334 */ nop
/* 1338 */ addiu  $t1, $t1, -0x800
.L133C:
/* 133C */ sh     $t1, 0x8($v0)
/* 1340 */ lbu    $t3, 0x0($t3)
/* 1344 */ sll    $t4, $t3, 6
/* 1348 */ addu   $t5, $t2, $t4
/* 134C */ bgez   $t5, .L1360
/* 1350 */ andi   $t6, $t5, 0x7FF
/* 1354 */ beqz   $t6, .L1360
/* 1358 */ nop
/* 135C */ addiu  $t6, $t6, -0x800
.L1360:
/* 1360 */ sw     $t6, 0x0($v0)
.L1364:
/* 1364 */ lw     $ra, 0x1C($sp)
/* 1368 */ addiu  $sp, $sp, 0x20
/* 136C */ jr     $ra
/* 1370 */ nop
/* 1374 */ nop
/* 1378 */ nop
/* 137C */ nop

dll_rodata
ro_0:
    .asciz " Flow %f \n"
    .balign 4
ro_C:
    .word 0x47C35000  # 100000f
ro_10:
    .word 0xC7C35000  # -100000f
jtbl_14:
    .gpword .L308
    .gpword .L3E8
    .gpword .L448
    .gpword .L4A0
    .gpword .L540
    .gpword .L310
    .gpword .L644
ro_30:
    .word 0x3F4CCCCD  # 0.8f
ro_34:
    .word 0x3E4CCCCD  # 0.2f
ro_38:
    .word 0x3F666666  # 0.9f
ro_3C:
    .word 0x3E4CCCCD  # 0.2f
ro_40:
    .word 0x3F4CCCCD  # 0.8f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000040
    .word 0x00000080
    .word 0xFF0F002B
    .word 0x79FF0000
data_10:
    .word 0x41B40000  # 22.5f
    .word 0x40800000  # 4f
    .word 0x41B40000  # 22.5f
data_1C:
    .word 0xDEDEDE00
data_20:
    .word 0xF9F9F900
data_24:
    .word 0xC2480000  # -50f
    .word 0xC2480000  # -50f
    .word 0x42480000  # 50f
    .word 0x42480000  # 50f
data_34:
    .word 0xC2480000  # -50f
    .word 0x42480000  # 50f
    .word 0x42480000  # 50f
    .word 0xC2480000  # -50f
data_44:
    .word 0xEBEBEB00
    .word 0x00000000
    .word 0x00000000
