# DLL 790 (id 0x8245): WCTempleBridge (objects: WCTempleBridge)
# text 0xAB0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCTempleBridge_ctor
dll_dtor   WCTempleBridge_dtor
dll_export WCTempleBridge_setup  # 0
dll_export WCTempleBridge_control  # 1
dll_export WCTempleBridge_update  # 2
dll_export WCTempleBridge_print  # 3
dll_export WCTempleBridge_free  # 4
dll_export WCTempleBridge_getModelFlags  # 5
dll_export WCTempleBridge_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objHitsOff, 0x14
got_import bitTableSet, 0x18
got_import D_8008C950, 0x1C
got_import objHitsOn, 0x20
got_import objDrawModel, 0x24
got_import objFindTexture, 0x28
got_import sinCosF_A, 0x2C
dll_gp_relocs
    .word WCTempleBridge_setup
    .word WCTempleBridge_control
    .word WCTempleBridge_print
    .word WCTempleBridge_seqCallback
    .word WCTempleBridge_scrollTextures
    .word WCTempleBridge_waveVertices
dll_data_relocs
dll_got_end

dll_text

glabel WCTempleBridge_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCTempleBridge_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCTempleBridge_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ or     $s1, $a0, $zero
/* 0034 */ or     $s2, $a1, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s0, 0x14($sp)
/* 0044 */ sw     $a2, 0x30($sp)
/* 0048 */ lb     $t6, 0x18($s2)
/* 004C */ lw     $t9, 0x50($s1)
/* 0050 */ or     $t1, $zero, $zero
/* 0054 */ sll    $t7, $t6, 8
/* 0058 */ sh     $t7, 0x0($s1)
/* 005C */ lb     $t8, 0x19($s2)
/* 0060 */ sb     $t8, 0xAD($s1)
/* 0064 */ lb     $v0, 0xAD($s1)
/* 0068 */ lb     $t5, 0x5D($t9)
/* 006C */ slt    $at, $v0, $t5
/* 0070 */ bnez   $at, .L80
/* 0074 */ nop
/* 0078 */ sb     $zero, 0xAD($s1)
/* 007C */ lb     $v0, 0xAD($s1)
.L80:
/* 0080 */ lw     $t6, GOT_text($gp)
/* 0084 */ lw     $t7, 0x7C($s1)
/* 0088 */ sll    $t8, $v0, 2
/* 008C */ addiu  $t6, $t6, %lo(WCTempleBridge_seqCallback)
/* 0090 */ sw     $t6, 0xBC($s1)
/* 0094 */ addu   $t9, $t7, $t8
/* 0098 */ lw     $v1, 0x0($t9)
/* 009C */ lw     $s0, 0xB8($s1)
/* 00A0 */ or     $t0, $zero, $zero
/* 00A4 */ lw     $t4, 0x0($v1)
/* 00A8 */ or     $a2, $zero, $zero
/* 00AC */ lh     $t3, 0x62($t4)
/* 00B0 */ blez   $t3, .LE4
/* 00B4 */ sll    $a0, $t3, 4
/* 00B8 */ lw     $v0, 0x4($t4)
.LBC:
/* 00BC */ lh     $v1, 0x4($v0)
/* 00C0 */ addiu  $t1, $t1, 0x10
/* 00C4 */ slt    $at, $v1, $t0
/* 00C8 */ beql   $at, $zero, .LD8
/* 00CC */ slt    $at, $t1, $a0
/* 00D0 */ or     $t0, $v1, $zero
/* 00D4 */ slt    $at, $t1, $a0
.LD8:
/* 00D8 */ bnez   $at, .LBC
/* 00DC */ addiu  $v0, $v0, 0x10
/* 00E0 */ or     $a2, $zero, $zero
.LE4:
/* 00E4 */ lw     $at, GOT_ro($gp)
/* 00E8 */ or     $v0, $s0, $zero
/* 00EC */ or     $t1, $zero, $zero
/* 00F0 */ lwc1   $f0, %lo(ro_0)($at)
.LF4:
/* 00F4 */ addiu  $a2, $a2, 0x1
/* 00F8 */ slti   $at, $a2, 0xF
/* 00FC */ swc1   $f0, 0x4($v0)
/* 0100 */ bnez   $at, .LF4
/* 0104 */ addiu  $v0, $v0, 0x4
/* 0108 */ lh     $t3, 0x62($t4)
/* 010C */ or     $a2, $zero, $zero
/* 0110 */ blezl  $t3, .L1CC
/* 0114 */ lbu    $v1, 0x4F($s0)
.L118:
/* 0118 */ lw     $t5, 0x4($t4)
/* 011C */ lbu    $t2, 0x4F($s0)
/* 0120 */ or     $a3, $zero, $zero
/* 0124 */ addu   $t6, $t5, $t1
/* 0128 */ lh     $a0, 0x4($t6)
/* 012C */ or     $v0, $zero, $zero
/* 0130 */ blez   $t2, .L190
/* 0134 */ or     $a1, $t2, $zero
.L138:
/* 0138 */ beq    $a0, $t0, .L178
/* 013C */ sll    $t7, $v0, 2
/* 0140 */ addu   $t8, $s0, $t7
/* 0144 */ lwc1   $f4, 0x4($t8)
/* 0148 */ trunc.w.s $f6, $f4
/* 014C */ mfc1   $v1, $f6
/* 0150 */ nop
/* 0154 */ sll    $t5, $v1, 16
/* 0158 */ sra    $t6, $t5, 16
/* 015C */ addiu  $t7, $t6, -0xA
/* 0160 */ slt    $at, $t7, $a0
/* 0164 */ beqz   $at, .L180
/* 0168 */ addiu  $t8, $t6, 0xA
/* 016C */ slt    $at, $a0, $t8
/* 0170 */ beql   $at, $zero, .L184
/* 0174 */ addiu  $v0, $v0, 0x1
.L178:
/* 0178 */ addiu  $a3, $zero, 0x1
/* 017C */ or     $v0, $a1, $zero
.L180:
/* 0180 */ addiu  $v0, $v0, 0x1
.L184:
/* 0184 */ slt    $at, $v0, $a1
/* 0188 */ bnez   $at, .L138
/* 018C */ nop
.L190:
/* 0190 */ bnez   $a3, .L1BC
/* 0194 */ addiu  $a2, $a2, 0x1
/* 0198 */ mtc1   $a0, $f8
/* 019C */ sll    $t9, $t2, 2
/* 01A0 */ addu   $t5, $s0, $t9
/* 01A4 */ cvt.s.w $f10, $f8
/* 01A8 */ swc1   $f10, 0x4($t5)
/* 01AC */ lbu    $t6, 0x4F($s0)
/* 01B0 */ addiu  $t7, $t6, 0x1
/* 01B4 */ sb     $t7, 0x4F($s0)
/* 01B8 */ lh     $t3, 0x62($t4)
.L1BC:
/* 01BC */ slt    $at, $a2, $t3
/* 01C0 */ bnez   $at, .L118
/* 01C4 */ addiu  $t1, $t1, 0x10
/* 01C8 */ lbu    $v1, 0x4F($s0)
.L1CC:
/* 01CC */ mtc1   $t0, $f6
/* 01D0 */ addiu  $v1, $v1, -0x1
/* 01D4 */ cvt.s.w $f8, $f6
/* 01D8 */ addiu  $a1, $zero, 0x1
.L1DC:
/* 01DC */ blez   $v1, .L23C
/* 01E0 */ or     $a2, $zero, $zero
/* 01E4 */ or     $v0, $s0, $zero
.L1E8:
/* 01E8 */ lwc1   $f0, 0x4($v0)
/* 01EC */ lwc1   $f2, 0x8($v0)
/* 01F0 */ addiu  $a2, $a2, 0x1
/* 01F4 */ c.lt.s $f0, $f2
/* 01F8 */ nop
/* 01FC */ bc1fl  .L234
/* 0200 */ slt    $at, $a2, $v1
/* 0204 */ trunc.w.s $f16, $f0
/* 0208 */ swc1   $f2, 0x4($v0)
/* 020C */ or     $a1, $zero, $zero
/* 0210 */ mfc1   $a0, $f16
/* 0214 */ nop
/* 0218 */ mtc1   $a0, $f18
/* 021C */ nop
/* 0220 */ cvt.s.w $f4, $f18
/* 0224 */ swc1   $f4, 0x8($v0)
/* 0228 */ lbu    $v1, 0x4F($s0)
/* 022C */ addiu  $v1, $v1, -0x1
/* 0230 */ slt    $at, $a2, $v1
.L234:
/* 0234 */ bnez   $at, .L1E8
/* 0238 */ addiu  $v0, $v0, 0x4
.L23C:
/* 023C */ beql   $a1, $zero, .L1DC
/* 0240 */ addiu  $a1, $zero, 0x1
/* 0244 */ addiu  $t9, $zero, 0xA
/* 0248 */ sb     $t9, 0x4F($s0)
/* 024C */ swc1   $f8, 0x0($s0)
/* 0250 */ lw     $t9, GOT_bitTableGet($gp)
/* 0254 */ lh     $a0, 0x1E($s2)
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ beqz   $v0, .L27C
/* 0264 */ lw     $gp, 0x20($sp)
/* 0268 */ lbu    $t6, 0x66($s0)
/* 026C */ addiu  $t5, $zero, 0x1
/* 0270 */ sb     $t5, 0x5F($s0)
/* 0274 */ ori    $t7, $t6, 0x1
/* 0278 */ sb     $t7, 0x66($s0)
.L27C:
/* 027C */ lbu    $t8, 0x5F($s0)
/* 0280 */ beqz   $t8, .L2C8
/* 0284 */ nop
/* 0288 */ lbu    $t9, 0x4F($s0)
/* 028C */ or     $a2, $zero, $zero
/* 0290 */ or     $v0, $s0, $zero
/* 0294 */ blez   $t9, .L2DC
/* 0298 */ addiu  $v1, $zero, 0xFF
/* 029C */ addiu  $t5, $zero, 0x1
.L2A0:
/* 02A0 */ sb     $v1, 0x50($v0)
/* 02A4 */ sb     $t5, 0x40($v0)
/* 02A8 */ lbu    $t6, 0x4F($s0)
/* 02AC */ addiu  $a2, $a2, 0x1
/* 02B0 */ addiu  $v0, $v0, 0x1
/* 02B4 */ slt    $at, $a2, $t6
/* 02B8 */ bnel   $at, $zero, .L2A0
/* 02BC */ addiu  $t5, $zero, 0x1
/* 02C0 */ b      .L2E0
/* 02C4 */ lhu    $t7, 0xB0($s1)
.L2C8:
/* 02C8 */ lw     $t9, GOT_objHitsOff($gp)
/* 02CC */ or     $a0, $s1, $zero
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x20($sp)
.L2DC:
/* 02DC */ lhu    $t7, 0xB0($s1)
.L2E0:
/* 02E0 */ ori    $t8, $t7, 0x6000
/* 02E4 */ sh     $t8, 0xB0($s1)
/* 02E8 */ lw     $ra, 0x24($sp)
/* 02EC */ lw     $s0, 0x14($sp)
/* 02F0 */ lw     $s1, 0x18($sp)
/* 02F4 */ lw     $s2, 0x1C($sp)
/* 02F8 */ jr     $ra
/* 02FC */ addiu  $sp, $sp, 0x28

# export 1
glabel WCTempleBridge_control
/* 0300 */ lui    $gp, 0x0
/* 0304 */ ori    $gp, $gp, 0x0
/* 0308 */ nop
/* 030C */ addiu  $sp, $sp, -0x38
/* 0310 */ sw     $s1, 0x1C($sp)
/* 0314 */ or     $s1, $a0, $zero
/* 0318 */ sw     $ra, 0x24($sp)
/* 031C */ sw     $gp, 0x20($sp)
/* 0320 */ sw     $s0, 0x18($sp)
/* 0324 */ lw     $t9, GOT_text($gp)
/* 0328 */ lw     $s0, 0xB8($s1)
/* 032C */ lw     $t6, 0x4C($s1)
/* 0330 */ addiu  $t9, $t9, %lo(WCTempleBridge_scrollTextures)
/* 0334 */ or     $a0, $s1, $zero
/* 0338 */ or     $a1, $s0, $zero
/* 033C */ jalr   $t9
/* 0340 */ sw     $t6, 0x28($sp)
/* 0344 */ lbu    $t7, 0x5F($s0)
/* 0348 */ lw     $gp, 0x20($sp)
/* 034C */ beqz   $t7, .L3F4
/* 0350 */ nop
/* 0354 */ lbu    $v0, 0x66($s0)
/* 0358 */ andi   $t8, $v0, 0x1
/* 035C */ bnez   $t8, .L380
/* 0360 */ ori    $t9, $v0, 0x1
/* 0364 */ sb     $t9, 0x66($s0)
/* 0368 */ lw     $t9, GOT_bitTableSet($gp)
/* 036C */ lw     $t0, 0x28($sp)
/* 0370 */ addiu  $a1, $zero, 0x1
/* 0374 */ jalr   $t9
/* 0378 */ lh     $a0, 0x1E($t0)
/* 037C */ lw     $gp, 0x20($sp)
.L380:
/* 0380 */ lbu    $t1, 0x4F($s0)
/* 0384 */ or     $a0, $zero, $zero
/* 0388 */ or     $v0, $s0, $zero
/* 038C */ blez   $t1, .L3DC
/* 0390 */ addiu  $a1, $zero, 0x1
/* 0394 */ lw     $a2, GOT_D_8008C950($gp)
/* 0398 */ andi   $t2, $a1, 0xFF
.L39C:
/* 039C */ beqz   $t2, .L3C4
/* 03A0 */ sb     $a1, 0x40($v0)
/* 03A4 */ lbu    $t3, 0x50($v0)
/* 03A8 */ lbu    $t4, 0x0($a2)
/* 03AC */ addu   $v1, $t3, $t4
/* 03B0 */ slti   $at, $v1, 0x100
/* 03B4 */ bnel   $at, $zero, .L3C4
/* 03B8 */ sb     $v1, 0x50($v0)
/* 03BC */ addiu  $v1, $zero, 0xFF
/* 03C0 */ sb     $v1, 0x50($v0)
.L3C4:
/* 03C4 */ lbu    $t5, 0x4F($s0)
/* 03C8 */ addiu  $a0, $a0, 0x1
/* 03CC */ addiu  $v0, $v0, 0x1
/* 03D0 */ slt    $at, $a0, $t5
/* 03D4 */ bnel   $at, $zero, .L39C
/* 03D8 */ andi   $t2, $a1, 0xFF
.L3DC:
/* 03DC */ lw     $t9, GOT_objHitsOn($gp)
/* 03E0 */ or     $a0, $s1, $zero
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ b      .L408
/* 03F0 */ lw     $gp, 0x20($sp)
.L3F4:
/* 03F4 */ lw     $t9, GOT_objHitsOff($gp)
/* 03F8 */ or     $a0, $s1, $zero
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $gp, 0x20($sp)
.L408:
/* 0408 */ lw     $t9, GOT_text($gp)
/* 040C */ or     $a0, $s1, $zero
/* 0410 */ or     $a1, $s0, $zero
/* 0414 */ addiu  $t9, $t9, %lo(WCTempleBridge_waveVertices)
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lw     $gp, 0x20($sp)
/* 0424 */ lw     $ra, 0x24($sp)
/* 0428 */ lw     $s0, 0x18($sp)
/* 042C */ lw     $s1, 0x1C($sp)
/* 0430 */ jr     $ra
/* 0434 */ addiu  $sp, $sp, 0x38

# export 2
glabel WCTempleBridge_update
/* 0438 */ sw     $a0, 0x0($sp)
/* 043C */ jr     $ra
/* 0440 */ nop

# export 3
glabel WCTempleBridge_print
/* 0444 */ lui    $gp, 0x0
/* 0448 */ ori    $gp, $gp, 0x0
/* 044C */ nop
/* 0450 */ addiu  $sp, $sp, -0x28
/* 0454 */ sw     $ra, 0x24($sp)
/* 0458 */ sw     $gp, 0x20($sp)
/* 045C */ lb     $t6, 0x3F($sp)
/* 0460 */ lw     $v0, 0xB8($a0)
/* 0464 */ beql   $t6, $zero, .L49C
/* 0468 */ lw     $ra, 0x24($sp)
/* 046C */ lbu    $t7, 0x5F($v0)
/* 0470 */ lw     $t8, 0x38($sp)
/* 0474 */ lui    $at, 0x3F80
/* 0478 */ beql   $t7, $zero, .L49C
/* 047C */ lw     $ra, 0x24($sp)
/* 0480 */ lw     $t9, GOT_objDrawModel($gp)
/* 0484 */ mtc1   $at, $f18
/* 0488 */ sw     $t8, 0x10($sp)
/* 048C */ jalr   $t9
/* 0490 */ swc1   $f18, 0x14($sp)
/* 0494 */ lw     $gp, 0x20($sp)
/* 0498 */ lw     $ra, 0x24($sp)
.L49C:
/* 049C */ addiu  $sp, $sp, 0x28
/* 04A0 */ jr     $ra
/* 04A4 */ nop

# export 4
glabel WCTempleBridge_free
/* 04A8 */ sw     $a0, 0x0($sp)
/* 04AC */ sw     $a1, 0x4($sp)
/* 04B0 */ jr     $ra
/* 04B4 */ nop

# export 5
glabel WCTempleBridge_getModelFlags
/* 04B8 */ lw     $v0, 0x4C($a0)
/* 04BC */ lw     $t6, 0x50($a0)
/* 04C0 */ lb     $v1, 0x19($v0)
/* 04C4 */ lb     $t7, 0x5D($t6)
/* 04C8 */ slt    $at, $v1, $t7
/* 04CC */ bnel   $at, $zero, .L4DC
/* 04D0 */ sll    $v0, $v1, 11
/* 04D4 */ or     $v1, $zero, $zero
/* 04D8 */ sll    $v0, $v1, 11
.L4DC:
/* 04DC */ ori    $t8, $v0, 0x400
/* 04E0 */ or     $v0, $t8, $zero
/* 04E4 */ jr     $ra
/* 04E8 */ nop

# export 6
glabel WCTempleBridge_getStateSize
/* 04EC */ sw     $a0, 0x0($sp)
/* 04F0 */ sw     $a1, 0x4($sp)
/* 04F4 */ addiu  $v0, $zero, 0x68
/* 04F8 */ jr     $ra
/* 04FC */ nop

# command 1 makes the bridge appear, piece by piece more opaque
glabel WCTempleBridge_seqCallback
/* 0500 */ lui    $gp, 0x0
/* 0504 */ ori    $gp, $gp, 0x0
/* 0508 */ nop
/* 050C */ addiu  $sp, $sp, -0x30
/* 0510 */ sw     $ra, 0x1C($sp)
/* 0514 */ sw     $gp, 0x18($sp)
/* 0518 */ sw     $a1, 0x34($sp)
/* 051C */ sw     $a2, 0x38($sp)
/* 0520 */ sw     $a3, 0x3C($sp)
/* 0524 */ lw     $t6, 0x4C($a0)
/* 0528 */ lw     $t7, 0x38($sp)
/* 052C */ lw     $t9, GOT_text($gp)
/* 0530 */ sw     $t6, 0x20($sp)
/* 0534 */ lw     $a1, 0xB8($a0)
/* 0538 */ sb     $zero, 0x62($t7)
/* 053C */ addiu  $t9, $t9, %lo(WCTempleBridge_scrollTextures)
/* 0540 */ sw     $a0, 0x30($sp)
/* 0544 */ jalr   $t9
/* 0548 */ sw     $a1, 0x2C($sp)
/* 054C */ lw     $t8, 0x38($sp)
/* 0550 */ addiu  $at, $zero, 0x1
/* 0554 */ lw     $gp, 0x18($sp)
/* 0558 */ lbu    $t9, 0x8D($t8)
/* 055C */ lw     $a3, 0x2C($sp)
/* 0560 */ addiu  $a2, $zero, 0x1
/* 0564 */ bnel   $t9, $at, .L574
/* 0568 */ lbu    $t0, 0x5F($a3)
/* 056C */ sb     $a2, 0x5F($a3)
/* 0570 */ lbu    $t0, 0x5F($a3)
.L574:
/* 0574 */ addiu  $a2, $zero, 0x1
/* 0578 */ beqz   $t0, .L614
/* 057C */ nop
/* 0580 */ lbu    $v0, 0x66($a3)
/* 0584 */ andi   $t1, $v0, 0x1
/* 0588 */ bnez   $t1, .L5B8
/* 058C */ ori    $t2, $v0, 0x1
/* 0590 */ sb     $t2, 0x66($a3)
/* 0594 */ lw     $t3, 0x20($sp)
/* 0598 */ lw     $t9, GOT_bitTableSet($gp)
/* 059C */ or     $a1, $a2, $zero
/* 05A0 */ lh     $a0, 0x1E($t3)
/* 05A4 */ jalr   $t9
/* 05A8 */ sw     $a3, 0x2C($sp)
/* 05AC */ lw     $gp, 0x18($sp)
/* 05B0 */ addiu  $a2, $zero, 0x1
/* 05B4 */ lw     $a3, 0x2C($sp)
.L5B8:
/* 05B8 */ lbu    $t4, 0x4F($a3)
/* 05BC */ or     $a0, $zero, $zero
/* 05C0 */ or     $v0, $a3, $zero
/* 05C4 */ blez   $t4, .L614
/* 05C8 */ nop
/* 05CC */ lw     $a1, GOT_D_8008C950($gp)
/* 05D0 */ andi   $t5, $a2, 0xFF
.L5D4:
/* 05D4 */ beqz   $t5, .L5FC
/* 05D8 */ sb     $a2, 0x40($v0)
/* 05DC */ lbu    $t6, 0x50($v0)
/* 05E0 */ lbu    $t7, 0x0($a1)
/* 05E4 */ addu   $v1, $t6, $t7
/* 05E8 */ slti   $at, $v1, 0x100
/* 05EC */ bnel   $at, $zero, .L5FC
/* 05F0 */ sb     $v1, 0x50($v0)
/* 05F4 */ addiu  $v1, $zero, 0xFF
/* 05F8 */ sb     $v1, 0x50($v0)
.L5FC:
/* 05FC */ lbu    $t8, 0x4F($a3)
/* 0600 */ addiu  $a0, $a0, 0x1
/* 0604 */ addiu  $v0, $v0, 0x1
/* 0608 */ slt    $at, $a0, $t8
/* 060C */ bnel   $at, $zero, .L5D4
/* 0610 */ andi   $t5, $a2, 0xFF
.L614:
/* 0614 */ lw     $t9, GOT_text($gp)
/* 0618 */ lw     $a0, 0x30($sp)
/* 061C */ or     $a1, $a3, $zero
/* 0620 */ addiu  $t9, $t9, %lo(WCTempleBridge_waveVertices)
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ lw     $gp, 0x18($sp)
/* 0630 */ or     $v0, $zero, $zero
/* 0634 */ lw     $ra, 0x1C($sp)
/* 0638 */ addiu  $sp, $sp, 0x30
/* 063C */ jr     $ra
/* 0640 */ nop

# same code as DIMMagicBridge_scrollTextures: Scrolls 20 textures and moves on the wave.
glabel WCTempleBridge_scrollTextures
/* 0644 */ lui    $gp, 0x0
/* 0648 */ ori    $gp, $gp, 0x0
/* 064C */ nop
/* 0650 */ addiu  $sp, $sp, -0x28
/* 0654 */ sw     $s1, 0x18($sp)
/* 0658 */ or     $s1, $a0, $zero
/* 065C */ sw     $ra, 0x24($sp)
/* 0660 */ sw     $gp, 0x20($sp)
/* 0664 */ sw     $s2, 0x1C($sp)
/* 0668 */ sw     $s0, 0x14($sp)
/* 066C */ sw     $a1, 0x2C($sp)
/* 0670 */ or     $s0, $zero, $zero
.L674:
/* 0674 */ lw     $t9, GOT_objFindTexture($gp)
/* 0678 */ or     $a0, $s1, $zero
/* 067C */ or     $a1, $s0, $zero
/* 0680 */ jalr   $t9
/* 0684 */ or     $a2, $zero, $zero
/* 0688 */ lh     $t6, 0xA($v0)
/* 068C */ lw     $gp, 0x20($sp)
/* 0690 */ addiu  $s0, $s0, 0x1
/* 0694 */ addiu  $t7, $t6, 0x8
/* 0698 */ sh     $t7, 0xA($v0)
/* 069C */ lh     $v1, 0xA($v0)
/* 06A0 */ slti   $at, $v1, 0x801
/* 06A4 */ bnez   $at, .L6B0
/* 06A8 */ addiu  $t8, $v1, -0x800
/* 06AC */ sh     $t8, 0xA($v0)
.L6B0:
/* 06B0 */ lh     $t9, 0x8($v0)
/* 06B4 */ addiu  $t0, $t9, 0x4
/* 06B8 */ sh     $t0, 0x8($v0)
/* 06BC */ lh     $v1, 0x8($v0)
/* 06C0 */ slti   $at, $v1, 0x801
/* 06C4 */ bnez   $at, .L6D0
/* 06C8 */ addiu  $t1, $v1, -0x800
/* 06CC */ sh     $t1, 0x8($v0)
.L6D0:
/* 06D0 */ slti   $at, $s0, 0xA
/* 06D4 */ bnez   $at, .L674
/* 06D8 */ nop
/* 06DC */ addiu  $s0, $zero, 0xA
/* 06E0 */ addiu  $s2, $zero, 0x14
.L6E4:
/* 06E4 */ lw     $t9, GOT_objFindTexture($gp)
/* 06E8 */ or     $a0, $s1, $zero
/* 06EC */ or     $a1, $s0, $zero
/* 06F0 */ jalr   $t9
/* 06F4 */ or     $a2, $zero, $zero
/* 06F8 */ lh     $t2, 0xA($v0)
/* 06FC */ lw     $gp, 0x20($sp)
/* 0700 */ addiu  $s0, $s0, 0x1
/* 0704 */ addiu  $t3, $t2, 0xA
/* 0708 */ sh     $t3, 0xA($v0)
/* 070C */ lh     $v1, 0xA($v0)
/* 0710 */ slti   $at, $v1, 0x801
/* 0714 */ bnez   $at, .L720
/* 0718 */ addiu  $t4, $v1, -0x800
/* 071C */ sh     $t4, 0xA($v0)
.L720:
/* 0720 */ bne    $s0, $s2, .L6E4
/* 0724 */ nop
/* 0728 */ lw     $v1, GOT_D_8008C950($gp)
/* 072C */ lw     $t5, 0x2C($sp)
/* 0730 */ lui    $a0, 0x1
/* 0734 */ lbu    $t7, 0x0($v1)
/* 0738 */ lhu    $t6, 0x60($t5)
/* 073C */ lw     $t9, 0x2C($sp)
/* 0740 */ sll    $t8, $t7, 8
/* 0744 */ addu   $v0, $t6, $t8
/* 0748 */ slt    $at, $v0, $a0
/* 074C */ bnez   $at, .L75C
/* 0750 */ lui    $at, 0xFFFF
/* 0754 */ ori    $at, $at, 0x1
/* 0758 */ addu   $v0, $v0, $at
.L75C:
/* 075C */ sh     $v0, 0x60($t9)
/* 0760 */ lbu    $t1, 0x0($v1)
/* 0764 */ lhu    $t0, 0x62($t9)
/* 0768 */ lw     $t3, 0x2C($sp)
/* 076C */ sll    $t2, $t1, 7
/* 0770 */ addu   $v0, $t0, $t2
/* 0774 */ slt    $at, $v0, $a0
/* 0778 */ bnez   $at, .L788
/* 077C */ lui    $at, 0xFFFF
/* 0780 */ ori    $at, $at, 0x1
/* 0784 */ addu   $v0, $v0, $at
.L788:
/* 0788 */ sh     $v0, 0x62($t3)
/* 078C */ lw     $ra, 0x24($sp)
/* 0790 */ lw     $s0, 0x14($sp)
/* 0794 */ lw     $s1, 0x18($sp)
/* 0798 */ lw     $s2, 0x1C($sp)
/* 079C */ jr     $ra
/* 07A0 */ addiu  $sp, $sp, 0x28

# moves its points in a sine wave and sets their opacity
glabel WCTempleBridge_waveVertices
/* 07A4 */ lui    $gp, 0x0
/* 07A8 */ ori    $gp, $gp, 0x0
/* 07AC */ nop
/* 07B0 */ addiu  $sp, $sp, -0x50
/* 07B4 */ sw     $s3, 0x34($sp)
/* 07B8 */ or     $s3, $a1, $zero
/* 07BC */ sw     $ra, 0x4C($sp)
/* 07C0 */ sw     $gp, 0x48($sp)
/* 07C4 */ sw     $s7, 0x44($sp)
/* 07C8 */ sw     $s6, 0x40($sp)
/* 07CC */ sw     $s5, 0x3C($sp)
/* 07D0 */ sw     $s4, 0x38($sp)
/* 07D4 */ sw     $s2, 0x30($sp)
/* 07D8 */ sw     $s1, 0x2C($sp)
/* 07DC */ sw     $s0, 0x28($sp)
/* 07E0 */ sdc1   $f22, 0x20($sp)
/* 07E4 */ sdc1   $f20, 0x18($sp)
/* 07E8 */ lb     $t7, 0xAD($a0)
/* 07EC */ lw     $t6, 0x7C($a0)
/* 07F0 */ or     $s6, $zero, $zero
/* 07F4 */ sll    $t8, $t7, 2
/* 07F8 */ addu   $t9, $t6, $t8
/* 07FC */ lw     $v0, 0x0($t9)
/* 0800 */ lhu    $t0, 0x34($v0)
/* 0804 */ lw     $s2, 0x0($v0)
/* 0808 */ sra    $t1, $t0, 1
/* 080C */ lbu    $v1, 0x70($s2)
/* 0810 */ andi   $t2, $t1, 0x1
/* 0814 */ sll    $t3, $t2, 2
/* 0818 */ addu   $t4, $v0, $t3
/* 081C */ blez   $v1, .LA78
/* 0820 */ lw     $s7, 0x4($t4)
/* 0824 */ lw     $at, GOT_ro($gp)
/* 0828 */ or     $s5, $zero, $zero
/* 082C */ lw     $v0, 0x8($s2)
/* 0830 */ lwc1   $f22, %lo(ro_4)($at)
/* 0834 */ lui    $at, 0x41A0
/* 0838 */ mtc1   $at, $f20
/* 083C */ nop
.L840:
/* 0840 */ lh     $s4, 0x6($v0)
/* 0844 */ lh     $t5, 0x16($v0)
/* 0848 */ sll    $s1, $s4, 4
/* 084C */ slt    $at, $s4, $t5
/* 0850 */ beqz   $at, .LA64
/* 0854 */ addu   $s0, $s7, $s1
/* 0858 */ lh     $t7, 0x4($s0)
.L85C:
/* 085C */ lwc1   $f8, 0x0($s3)
/* 0860 */ addiu  $t8, $zero, 0x1
/* 0864 */ mtc1   $t7, $f4
/* 0868 */ lui    $at, 0x4F00
/* 086C */ cvt.s.w $f6, $f4
/* 0870 */ div.s  $f0, $f6, $f8
/* 0874 */ mul.s  $f10, $f0, $f22
/* 0878 */ cfc1   $t6, $31
/* 087C */ ctc1   $t8, $31
/* 0880 */ nop
/* 0884 */ cvt.w.s $f16, $f10
/* 0888 */ cfc1   $t8, $31
/* 088C */ nop
/* 0890 */ andi   $t8, $t8, 0x78
/* 0894 */ beql   $t8, $zero, .L8E4
/* 0898 */ mfc1   $t8, $f16
/* 089C */ mtc1   $at, $f16
/* 08A0 */ addiu  $t8, $zero, 0x1
/* 08A4 */ sub.s  $f16, $f10, $f16
/* 08A8 */ ctc1   $t8, $31
/* 08AC */ nop
/* 08B0 */ cvt.w.s $f16, $f16
/* 08B4 */ cfc1   $t8, $31
/* 08B8 */ nop
/* 08BC */ andi   $t8, $t8, 0x78
/* 08C0 */ bnez   $t8, .L8D8
/* 08C4 */ nop
/* 08C8 */ mfc1   $t8, $f16
/* 08CC */ lui    $at, 0x8000
/* 08D0 */ b      .L8F0
/* 08D4 */ or     $t8, $t8, $at
.L8D8:
/* 08D8 */ b      .L8F0
/* 08DC */ addiu  $t8, $zero, -0x1
/* 08E0 */ mfc1   $t8, $f16
.L8E4:
/* 08E4 */ nop
/* 08E8 */ bltz   $t8, .L8D8
/* 08EC */ nop
.L8F0:
/* 08F0 */ lw     $t1, 0x4($s2)
/* 08F4 */ lhu    $t0, 0x60($s3)
/* 08F8 */ ctc1   $t6, $31
/* 08FC */ addu   $t2, $t1, $s1
/* 0900 */ lh     $t3, 0x0($t2)
/* 0904 */ andi   $t9, $t8, 0xFFFF
/* 0908 */ addu   $v0, $t9, $t0
/* 090C */ blez   $t3, .L95C
/* 0910 */ nop
/* 0914 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0918 */ sll    $a0, $v0, 16
/* 091C */ sra    $t4, $a0, 16
/* 0920 */ jalr   $t9
/* 0924 */ or     $a0, $t4, $zero
/* 0928 */ lw     $t5, 0x4($s2)
/* 092C */ mul.s  $f18, $f0, $f20
/* 0930 */ lw     $gp, 0x48($sp)
/* 0934 */ addu   $t7, $t5, $s1
/* 0938 */ lh     $t6, 0x0($t7)
/* 093C */ mtc1   $t6, $f4
/* 0940 */ nop
/* 0944 */ cvt.s.w $f6, $f4
/* 0948 */ add.s  $f8, $f18, $f6
/* 094C */ trunc.w.s $f10, $f8
/* 0950 */ mfc1   $t9, $f10
/* 0954 */ b      .L9A4
/* 0958 */ sh     $t9, 0x0($s0)
.L95C:
/* 095C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0960 */ sll    $a0, $v0, 16
/* 0964 */ sra    $t0, $a0, 16
/* 0968 */ jalr   $t9
/* 096C */ or     $a0, $t0, $zero
/* 0970 */ lw     $t1, 0x4($s2)
/* 0974 */ mul.s  $f18, $f0, $f20
/* 0978 */ lw     $gp, 0x48($sp)
/* 097C */ addu   $t2, $t1, $s1
/* 0980 */ lh     $t3, 0x0($t2)
/* 0984 */ mtc1   $t3, $f16
/* 0988 */ nop
/* 098C */ cvt.s.w $f4, $f16
/* 0990 */ sub.s  $f6, $f4, $f18
/* 0994 */ trunc.w.s $f8, $f6
/* 0998 */ mfc1   $t5, $f8
/* 099C */ nop
/* 09A0 */ sh     $t5, 0x0($s0)
.L9A4:
/* 09A4 */ lw     $t7, 0x4($s2)
/* 09A8 */ addu   $t6, $t7, $s1
/* 09AC */ lbu    $t8, 0xF($t6)
/* 09B0 */ beql   $t8, $zero, .LA40
/* 09B4 */ lw     $t4, 0x8($s2)
/* 09B8 */ lw     $t9, 0x8($s2)
/* 09BC */ addu   $t0, $t9, $s5
/* 09C0 */ lbu    $v0, 0xB($t0)
/* 09C4 */ slti   $at, $v0, 0xB
/* 09C8 */ bnel   $at, $zero, .L9D8
/* 09CC */ addiu  $v0, $v0, -0x1
/* 09D0 */ addiu  $v0, $v0, -0xA
/* 09D4 */ addiu  $v0, $v0, -0x1
.L9D8:
/* 09D8 */ sll    $t2, $v0, 2
/* 09DC */ addu   $t3, $s3, $t2
/* 09E0 */ lwc1   $f10, 0x4($t3)
/* 09E4 */ lh     $t1, 0x4($s0)
/* 09E8 */ addu   $v1, $s3, $v0
/* 09EC */ trunc.w.s $f16, $f10
/* 09F0 */ mfc1   $t5, $f16
/* 09F4 */ nop
/* 09F8 */ sll    $t7, $t5, 16
/* 09FC */ sra    $t6, $t7, 16
/* 0A00 */ addiu  $t8, $t6, -0x8
/* 0A04 */ slt    $at, $t1, $t8
/* 0A08 */ bnel   $at, $zero, .LA24
/* 0A0C */ lbu    $t2, 0x41($v1)
/* 0A10 */ addu   $t9, $s3, $v0
/* 0A14 */ lbu    $t0, 0x50($t9)
/* 0A18 */ b      .LA3C
/* 0A1C */ sb     $t0, 0xF($s0)
/* 0A20 */ lbu    $t2, 0x41($v1)
.LA24:
/* 0A24 */ beql   $t2, $zero, .LA3C
/* 0A28 */ sb     $zero, 0xF($s0)
/* 0A2C */ lbu    $t3, 0x51($v1)
/* 0A30 */ b      .LA3C
/* 0A34 */ sb     $t3, 0xF($s0)
/* 0A38 */ sb     $zero, 0xF($s0)
.LA3C:
/* 0A3C */ lw     $t4, 0x8($s2)
.LA40:
/* 0A40 */ addiu  $s4, $s4, 0x1
/* 0A44 */ addiu  $s1, $s1, 0x10
/* 0A48 */ addu   $v0, $t4, $s5
/* 0A4C */ lh     $t5, 0x16($v0)
/* 0A50 */ addiu  $s0, $s0, 0x10
/* 0A54 */ slt    $at, $s4, $t5
/* 0A58 */ bnel   $at, $zero, .L85C
/* 0A5C */ lh     $t7, 0x4($s0)
/* 0A60 */ lbu    $v1, 0x70($s2)
.LA64:
/* 0A64 */ addiu  $s6, $s6, 0x1
/* 0A68 */ slt    $at, $s6, $v1
/* 0A6C */ addiu  $s5, $s5, 0x10
/* 0A70 */ bnez   $at, .L840
/* 0A74 */ addiu  $v0, $v0, 0x10
.LA78:
/* 0A78 */ lw     $ra, 0x4C($sp)
/* 0A7C */ ldc1   $f20, 0x18($sp)
/* 0A80 */ ldc1   $f22, 0x20($sp)
/* 0A84 */ lw     $s0, 0x28($sp)
/* 0A88 */ lw     $s1, 0x2C($sp)
/* 0A8C */ lw     $s2, 0x30($sp)
/* 0A90 */ lw     $s3, 0x34($sp)
/* 0A94 */ lw     $s4, 0x38($sp)
/* 0A98 */ lw     $s5, 0x3C($sp)
/* 0A9C */ lw     $s6, 0x40($sp)
/* 0AA0 */ lw     $s7, 0x44($sp)
/* 0AA4 */ jr     $ra
/* 0AA8 */ addiu  $sp, $sp, 0x50
/* 0AAC */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
ro_4:
    .word 0x477FFF00  # 65535f
    .word 0x00000000
    .word 0x00000000
