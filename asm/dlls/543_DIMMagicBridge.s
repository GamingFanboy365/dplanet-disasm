# DLL 543 (id 0x814E): DIMMagicBridge (objects: DIMMagicBridge)
# text 0xAB0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIMMagicBridge_ctor
dll_dtor   DIMMagicBridge_dtor
dll_export DIMMagicBridge_setup  # 0
dll_export DIMMagicBridge_control  # 1
dll_export DIMMagicBridge_update  # 2
dll_export DIMMagicBridge_print  # 3
dll_export DIMMagicBridge_free  # 4
dll_export DIMMagicBridge_getModelFlags  # 5
dll_export DIMMagicBridge_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import hitLinesEnable, 0x14
got_import objGetPlayer, 0x18
got_import bitTableSet, 0x1C
got_import objDrawModel, 0x20
got_import D_8008C950, 0x24
got_import objFindTexture, 0x28
got_import sinCosF_A, 0x2C
dll_gp_relocs
    .word DIMMagicBridge_setup
    .word DIMMagicBridge_control
    .word DIMMagicBridge_print
    .word DIMMagicBridge_seqCallback
    .word DIMMagicBridge_scrollTextures
    .word DIMMagicBridge_updateVertices
dll_data_relocs
dll_got_end

dll_text

glabel DIMMagicBridge_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMMagicBridge_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMMagicBridge_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x24($sp)
/* 002C */ sw     $gp, 0x20($sp)
/* 0030 */ sw     $s1, 0x1C($sp)
/* 0034 */ sw     $s0, 0x18($sp)
/* 0038 */ sw     $a0, 0x30($sp)
/* 003C */ sw     $a2, 0x38($sp)
/* 0040 */ lb     $t6, 0x18($a1)
/* 0044 */ lw     $t8, 0x30($sp)
/* 0048 */ lw     $t9, GOT_text($gp)
/* 004C */ sll    $t7, $t6, 8
/* 0050 */ lb     $t6, 0xAD($t8)
/* 0054 */ lw     $t5, 0x7C($t8)
/* 0058 */ sh     $t7, 0x0($t8)
/* 005C */ addiu  $t9, $t9, %lo(DIMMagicBridge_seqCallback)
/* 0060 */ sw     $t9, 0xBC($t8)
/* 0064 */ sll    $t7, $t6, 2
/* 0068 */ addu   $t9, $t5, $t7
/* 006C */ lw     $v0, 0x0($t9)
/* 0070 */ or     $t0, $zero, $zero
/* 0074 */ or     $a3, $zero, $zero
/* 0078 */ lw     $t4, 0x0($v0)
/* 007C */ or     $t1, $zero, $zero
/* 0080 */ lw     $s0, 0xB8($t8)
/* 0084 */ lh     $t3, 0x62($t4)
/* 0088 */ blez   $t3, .LBC
/* 008C */ sll    $a0, $t3, 4
/* 0090 */ lw     $v0, 0x4($t4)
.L94:
/* 0094 */ lh     $v1, 0x4($v0)
/* 0098 */ addiu  $t1, $t1, 0x10
/* 009C */ slt    $at, $v1, $t0
/* 00A0 */ beql   $at, $zero, .LB0
/* 00A4 */ slt    $at, $t1, $a0
/* 00A8 */ or     $t0, $v1, $zero
/* 00AC */ slt    $at, $t1, $a0
.LB0:
/* 00B0 */ bnez   $at, .L94
/* 00B4 */ addiu  $v0, $v0, 0x10
/* 00B8 */ or     $a3, $zero, $zero
.LBC:
/* 00BC */ lw     $at, GOT_ro($gp)
/* 00C0 */ or     $v0, $s0, $zero
/* 00C4 */ or     $t1, $zero, $zero
/* 00C8 */ lwc1   $f0, %lo(ro_0)($at)
.LCC:
/* 00CC */ addiu  $a3, $a3, 0x1
/* 00D0 */ slti   $at, $a3, 0xF
/* 00D4 */ swc1   $f0, 0x4($v0)
/* 00D8 */ bnez   $at, .LCC
/* 00DC */ addiu  $v0, $v0, 0x4
/* 00E0 */ lh     $t3, 0x62($t4)
/* 00E4 */ or     $a3, $zero, $zero
/* 00E8 */ blezl  $t3, .L1A4
/* 00EC */ lbu    $v1, 0x4F($s0)
.LF0:
/* 00F0 */ lw     $t8, 0x4($t4)
/* 00F4 */ lbu    $t2, 0x4F($s0)
/* 00F8 */ or     $a2, $zero, $zero
/* 00FC */ addu   $t6, $t8, $t1
/* 0100 */ lh     $a0, 0x4($t6)
/* 0104 */ or     $v0, $zero, $zero
/* 0108 */ blez   $t2, .L168
/* 010C */ or     $a1, $t2, $zero
.L110:
/* 0110 */ beq    $a0, $t0, .L150
/* 0114 */ sll    $t5, $v0, 2
/* 0118 */ addu   $t7, $s0, $t5
/* 011C */ lwc1   $f4, 0x4($t7)
/* 0120 */ trunc.w.s $f6, $f4
/* 0124 */ mfc1   $v1, $f6
/* 0128 */ nop
/* 012C */ sll    $t8, $v1, 16
/* 0130 */ sra    $t6, $t8, 16
/* 0134 */ addiu  $t5, $t6, -0xA
/* 0138 */ slt    $at, $t5, $a0
/* 013C */ beqz   $at, .L158
/* 0140 */ addiu  $t7, $t6, 0xA
/* 0144 */ slt    $at, $a0, $t7
/* 0148 */ beql   $at, $zero, .L15C
/* 014C */ addiu  $v0, $v0, 0x1
.L150:
/* 0150 */ addiu  $a2, $zero, 0x1
/* 0154 */ or     $v0, $a1, $zero
.L158:
/* 0158 */ addiu  $v0, $v0, 0x1
.L15C:
/* 015C */ slt    $at, $v0, $a1
/* 0160 */ bnez   $at, .L110
/* 0164 */ nop
.L168:
/* 0168 */ bnez   $a2, .L194
/* 016C */ addiu  $a3, $a3, 0x1
/* 0170 */ mtc1   $a0, $f8
/* 0174 */ sll    $t9, $t2, 2
/* 0178 */ addu   $t8, $s0, $t9
/* 017C */ cvt.s.w $f10, $f8
/* 0180 */ swc1   $f10, 0x4($t8)
/* 0184 */ lbu    $t6, 0x4F($s0)
/* 0188 */ addiu  $t5, $t6, 0x1
/* 018C */ sb     $t5, 0x4F($s0)
/* 0190 */ lh     $t3, 0x62($t4)
.L194:
/* 0194 */ slt    $at, $a3, $t3
/* 0198 */ bnez   $at, .LF0
/* 019C */ addiu  $t1, $t1, 0x10
/* 01A0 */ lbu    $v1, 0x4F($s0)
.L1A4:
/* 01A4 */ mtc1   $t0, $f6
/* 01A8 */ addiu  $v1, $v1, -0x1
/* 01AC */ cvt.s.w $f8, $f6
/* 01B0 */ addiu  $a1, $zero, 0x1
.L1B4:
/* 01B4 */ blez   $v1, .L214
/* 01B8 */ or     $a3, $zero, $zero
/* 01BC */ or     $v0, $s0, $zero
.L1C0:
/* 01C0 */ lwc1   $f0, 0x4($v0)
/* 01C4 */ lwc1   $f2, 0x8($v0)
/* 01C8 */ addiu  $a3, $a3, 0x1
/* 01CC */ c.lt.s $f0, $f2
/* 01D0 */ nop
/* 01D4 */ bc1fl  .L20C
/* 01D8 */ slt    $at, $a3, $v1
/* 01DC */ trunc.w.s $f16, $f0
/* 01E0 */ swc1   $f2, 0x4($v0)
/* 01E4 */ or     $a1, $zero, $zero
/* 01E8 */ mfc1   $a0, $f16
/* 01EC */ nop
/* 01F0 */ mtc1   $a0, $f18
/* 01F4 */ nop
/* 01F8 */ cvt.s.w $f4, $f18
/* 01FC */ swc1   $f4, 0x8($v0)
/* 0200 */ lbu    $v1, 0x4F($s0)
/* 0204 */ addiu  $v1, $v1, -0x1
/* 0208 */ slt    $at, $a3, $v1
.L20C:
/* 020C */ bnez   $at, .L1C0
/* 0210 */ addiu  $v0, $v0, 0x4
.L214:
/* 0214 */ beql   $a1, $zero, .L1B4
/* 0218 */ addiu  $a1, $zero, 0x1
/* 021C */ addiu  $t9, $zero, 0xA
/* 0220 */ sb     $t9, 0x4F($s0)
/* 0224 */ swc1   $f8, 0x0($s0)
/* 0228 */ lw     $t9, GOT_bitTableGet($gp)
/* 022C */ addiu  $a0, $zero, 0x1E9
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ beqz   $v0, .L248
/* 023C */ lw     $gp, 0x20($sp)
/* 0240 */ addiu  $t8, $zero, 0x1
/* 0244 */ sb     $t8, 0x5F($s0)
.L248:
/* 0248 */ lbu    $t6, 0x5F($s0)
/* 024C */ beql   $t6, $zero, .L2AC
/* 0250 */ lw     $t6, 0x30($sp)
/* 0254 */ lbu    $t5, 0x4F($s0)
/* 0258 */ or     $a3, $zero, $zero
/* 025C */ or     $s1, $s0, $zero
/* 0260 */ blez   $t5, .L2A8
.L264:
/* 0264 */ addiu  $t7, $zero, 0xFF
/* 0268 */ addiu  $t9, $zero, 0x1
/* 026C */ sb     $t7, 0x50($s1)
/* 0270 */ sb     $t9, 0x40($s1)
/* 0274 */ lw     $t9, GOT_hitLinesEnable($gp)
/* 0278 */ sw     $a3, 0x2C($sp)
/* 027C */ addiu  $a0, $zero, 0x11
/* 0280 */ or     $a1, $zero, $zero
/* 0284 */ jalr   $t9
/* 0288 */ or     $a2, $zero, $zero
/* 028C */ lw     $a3, 0x2C($sp)
/* 0290 */ lbu    $t8, 0x4F($s0)
/* 0294 */ addiu  $s1, $s1, 0x1
/* 0298 */ addiu  $a3, $a3, 0x1
/* 029C */ slt    $at, $a3, $t8
/* 02A0 */ bnez   $at, .L264
/* 02A4 */ lw     $gp, 0x20($sp)
.L2A8:
/* 02A8 */ lw     $t6, 0x30($sp)
.L2AC:
/* 02AC */ lhu    $t5, 0xB0($t6)
/* 02B0 */ ori    $t7, $t5, 0x6000
/* 02B4 */ sh     $t7, 0xB0($t6)
/* 02B8 */ lw     $ra, 0x24($sp)
/* 02BC */ lw     $s0, 0x18($sp)
/* 02C0 */ lw     $s1, 0x1C($sp)
/* 02C4 */ jr     $ra
/* 02C8 */ addiu  $sp, $sp, 0x30

# export 1
glabel DIMMagicBridge_control
/* 02CC */ lui    $gp, 0x0
/* 02D0 */ ori    $gp, $gp, 0x0
/* 02D4 */ nop
/* 02D8 */ addiu  $sp, $sp, -0x30
/* 02DC */ sw     $ra, 0x1C($sp)
/* 02E0 */ sw     $gp, 0x18($sp)
/* 02E4 */ sw     $s0, 0x14($sp)
/* 02E8 */ sw     $a0, 0x30($sp)
/* 02EC */ lw     $t9, GOT_objGetPlayer($gp)
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x18($sp)
/* 02FC */ lw     $a0, 0x30($sp)
/* 0300 */ or     $s0, $v0, $zero
/* 0304 */ lw     $t9, GOT_text($gp)
/* 0308 */ lw     $a1, 0xB8($a0)
/* 030C */ addiu  $t9, $t9, %lo(DIMMagicBridge_scrollTextures)
/* 0310 */ jalr   $t9
/* 0314 */ sw     $a1, 0x2C($sp)
/* 0318 */ lw     $gp, 0x18($sp)
/* 031C */ lw     $a0, 0x30($sp)
/* 0320 */ lw     $a1, 0x2C($sp)
/* 0324 */ lw     $t9, GOT_text($gp)
/* 0328 */ addiu  $t9, $t9, %lo(DIMMagicBridge_updateVertices)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $t6, 0x2C($sp)
/* 0338 */ lw     $gp, 0x18($sp)
/* 033C */ lbu    $t7, 0x5F($t6)
/* 0340 */ bnez   $t7, .L41C
/* 0344 */ nop
/* 0348 */ lw     $t8, 0x68($s0)
/* 034C */ or     $a0, $s0, $zero
/* 0350 */ addiu  $a1, $sp, 0x20
/* 0354 */ lw     $t9, 0x0($t8)
/* 0358 */ lw     $t9, 0x94($t9)
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $gp, 0x18($sp)
/* 0368 */ sw     $v0, 0x24($sp)
/* 036C */ addiu  $a0, $zero, 0x1EF
/* 0370 */ lw     $t9, GOT_bitTableGet($gp)
/* 0374 */ jalr   $t9
/* 0378 */ nop
/* 037C */ beqz   $v0, .L3D4
/* 0380 */ lw     $gp, 0x18($sp)
/* 0384 */ lw     $t0, 0x24($sp)
/* 0388 */ addiu  $at, $zero, 0x1
/* 038C */ beql   $t0, $at, .L3D8
/* 0390 */ lw     $t5, 0x24($sp)
/* 0394 */ lw     $t1, 0x68($s0)
/* 0398 */ or     $a0, $s0, $zero
/* 039C */ lw     $t2, 0x0($t1)
/* 03A0 */ lw     $t9, 0xAC($t2)
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ beqz   $v0, .L3D4
/* 03B0 */ lw     $gp, 0x18($sp)
/* 03B4 */ lw     $t3, 0x68($s0)
/* 03B8 */ or     $a0, $s0, $zero
/* 03BC */ addiu  $a1, $zero, 0x1
/* 03C0 */ lw     $t4, 0x0($t3)
/* 03C4 */ lw     $t9, 0x98($t4)
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $gp, 0x18($sp)
.L3D4:
/* 03D4 */ lw     $t5, 0x24($sp)
.L3D8:
/* 03D8 */ addiu  $at, $zero, 0x1
/* 03DC */ bnel   $t5, $at, .L438
/* 03E0 */ lw     $ra, 0x1C($sp)
/* 03E4 */ lw     $at, GOT_ro($gp)
/* 03E8 */ lwc1   $f4, 0x20($sp)
/* 03EC */ lwc1   $f6, %lo(ro_4)($at)
/* 03F0 */ c.lt.s $f4, $f6
/* 03F4 */ nop
/* 03F8 */ bc1fl  .L438
/* 03FC */ lw     $ra, 0x1C($sp)
/* 0400 */ lw     $t9, GOT_bitTableSet($gp)
/* 0404 */ addiu  $a0, $zero, 0x1E8
/* 0408 */ addiu  $a1, $zero, 0x1
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ b      .L434
/* 0418 */ lw     $gp, 0x18($sp)
.L41C:
/* 041C */ lw     $t9, GOT_hitLinesEnable($gp)
/* 0420 */ addiu  $a0, $zero, 0x11
/* 0424 */ or     $a1, $zero, $zero
/* 0428 */ jalr   $t9
/* 042C */ or     $a2, $zero, $zero
/* 0430 */ lw     $gp, 0x18($sp)
.L434:
/* 0434 */ lw     $ra, 0x1C($sp)
.L438:
/* 0438 */ lw     $s0, 0x14($sp)
/* 043C */ addiu  $sp, $sp, 0x30
/* 0440 */ jr     $ra
/* 0444 */ nop

# export 2
glabel DIMMagicBridge_update
/* 0448 */ sw     $a0, 0x0($sp)
/* 044C */ jr     $ra
/* 0450 */ nop

# export 3
glabel DIMMagicBridge_print
/* 0454 */ lui    $gp, 0x0
/* 0458 */ ori    $gp, $gp, 0x0
/* 045C */ nop
/* 0460 */ addiu  $sp, $sp, -0x28
/* 0464 */ sw     $ra, 0x24($sp)
/* 0468 */ sw     $gp, 0x20($sp)
/* 046C */ lb     $t6, 0x3F($sp)
/* 0470 */ lw     $t7, 0x38($sp)
/* 0474 */ lui    $at, 0x3F80
/* 0478 */ beql   $t6, $zero, .L49C
/* 047C */ lw     $ra, 0x24($sp)
/* 0480 */ lw     $t9, GOT_objDrawModel($gp)
/* 0484 */ mtc1   $at, $f18
/* 0488 */ sw     $t7, 0x10($sp)
/* 048C */ jalr   $t9
/* 0490 */ swc1   $f18, 0x14($sp)
/* 0494 */ lw     $gp, 0x20($sp)
/* 0498 */ lw     $ra, 0x24($sp)
.L49C:
/* 049C */ addiu  $sp, $sp, 0x28
/* 04A0 */ jr     $ra
/* 04A4 */ nop

# export 4
glabel DIMMagicBridge_free
/* 04A8 */ sw     $a0, 0x0($sp)
/* 04AC */ sw     $a1, 0x4($sp)
/* 04B0 */ jr     $ra
/* 04B4 */ nop

# export 5
glabel DIMMagicBridge_getModelFlags
/* 04B8 */ sw     $a0, 0x0($sp)
/* 04BC */ or     $v0, $zero, $zero
/* 04C0 */ jr     $ra
/* 04C4 */ nop

# export 6
glabel DIMMagicBridge_getStateSize
/* 04C8 */ sw     $a0, 0x0($sp)
/* 04CC */ sw     $a1, 0x4($sp)
/* 04D0 */ addiu  $v0, $zero, 0x68
/* 04D4 */ jr     $ra
/* 04D8 */ nop

# Makes the parts of the bridge appear one after the other.
glabel DIMMagicBridge_seqCallback
/* 04DC */ lui    $gp, 0x0
/* 04E0 */ ori    $gp, $gp, 0x0
/* 04E4 */ nop
/* 04E8 */ addiu  $sp, $sp, -0x28
/* 04EC */ sw     $ra, 0x1C($sp)
/* 04F0 */ sw     $gp, 0x18($sp)
/* 04F4 */ sw     $a1, 0x2C($sp)
/* 04F8 */ sw     $a3, 0x34($sp)
/* 04FC */ lw     $t9, GOT_text($gp)
/* 0500 */ lw     $a1, 0xB8($a0)
/* 0504 */ sb     $zero, 0x62($a2)
/* 0508 */ addiu  $t9, $t9, %lo(DIMMagicBridge_scrollTextures)
/* 050C */ sw     $a2, 0x30($sp)
/* 0510 */ sw     $a0, 0x28($sp)
/* 0514 */ jalr   $t9
/* 0518 */ sw     $a1, 0x24($sp)
/* 051C */ lw     $a2, 0x30($sp)
/* 0520 */ addiu  $at, $zero, 0x1
/* 0524 */ lw     $gp, 0x18($sp)
/* 0528 */ lbu    $t6, 0x8D($a2)
/* 052C */ lw     $a3, 0x24($sp)
/* 0530 */ addiu  $t7, $zero, 0x1
/* 0534 */ bnel   $t6, $at, .L548
/* 0538 */ lbu    $t8, 0x5F($a3)
/* 053C */ sb     $zero, 0x8D($a2)
/* 0540 */ sb     $t7, 0x5F($a3)
/* 0544 */ lbu    $t8, 0x5F($a3)
.L548:
/* 0548 */ beqz   $t8, .L618
/* 054C */ nop
/* 0550 */ lw     $a2, GOT_D_8008C950($gp)
/* 0554 */ lh     $t9, 0x64($a3)
/* 0558 */ addiu  $t6, $zero, 0x1
/* 055C */ lbu    $t0, 0x0($a2)
/* 0560 */ subu   $t1, $t9, $t0
/* 0564 */ sh     $t1, 0x64($a3)
/* 0568 */ lh     $t2, 0x64($a3)
/* 056C */ bgtzl  $t2, .L5C4
/* 0570 */ lbu    $a1, 0x4F($a3)
/* 0574 */ lbu    $t4, 0x41($a3)
/* 0578 */ addiu  $t3, $zero, 0x10
/* 057C */ sh     $t3, 0x64($a3)
/* 0580 */ beqz   $t4, .L5B8
/* 0584 */ addiu  $a0, $zero, 0x1
/* 0588 */ lbu    $a1, 0x4F($a3)
/* 058C */ addu   $v0, $a3, $a0
/* 0590 */ slti   $at, $a1, 0x2
/* 0594 */ bnel   $at, $zero, .L5BC
/* 0598 */ addu   $t7, $a3, $a0
/* 059C */ lbu    $t5, 0x41($v0)
.L5A0:
/* 05A0 */ addiu  $a0, $a0, 0x1
/* 05A4 */ slt    $at, $a0, $a1
/* 05A8 */ beqz   $t5, .L5B8
/* 05AC */ addiu  $v0, $v0, 0x1
/* 05B0 */ bnel   $at, $zero, .L5A0
/* 05B4 */ lbu    $t5, 0x41($v0)
.L5B8:
/* 05B8 */ addu   $t7, $a3, $a0
.L5BC:
/* 05BC */ sb     $t6, 0x40($t7)
/* 05C0 */ lbu    $a1, 0x4F($a3)
.L5C4:
/* 05C4 */ addiu  $a0, $zero, 0x1
/* 05C8 */ addiu  $v0, $a3, 0x1
/* 05CC */ slti   $at, $a1, 0x2
/* 05D0 */ bnez   $at, .L618
/* 05D4 */ nop
.L5D8:
/* 05D8 */ lbu    $t8, 0x40($v0)
/* 05DC */ addiu  $a0, $a0, 0x1
/* 05E0 */ beql   $t8, $zero, .L610
/* 05E4 */ slt    $at, $a0, $a1
/* 05E8 */ lbu    $t9, 0x50($v0)
/* 05EC */ lbu    $t0, 0x0($a2)
/* 05F0 */ addu   $v1, $t9, $t0
/* 05F4 */ slti   $at, $v1, 0x100
/* 05F8 */ bnel   $at, $zero, .L608
/* 05FC */ sb     $v1, 0x50($v0)
/* 0600 */ addiu  $v1, $zero, 0xFF
/* 0604 */ sb     $v1, 0x50($v0)
.L608:
/* 0608 */ lbu    $a1, 0x4F($a3)
/* 060C */ slt    $at, $a0, $a1
.L610:
/* 0610 */ bnez   $at, .L5D8
/* 0614 */ addiu  $v0, $v0, 0x1
.L618:
/* 0618 */ lw     $t9, GOT_text($gp)
/* 061C */ lw     $a0, 0x28($sp)
/* 0620 */ or     $a1, $a3, $zero
/* 0624 */ addiu  $t9, $t9, %lo(DIMMagicBridge_updateVertices)
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ lw     $gp, 0x18($sp)
/* 0634 */ or     $v0, $zero, $zero
/* 0638 */ lw     $ra, 0x1C($sp)
/* 063C */ addiu  $sp, $sp, 0x28
/* 0640 */ jr     $ra
/* 0644 */ nop

# Scrolls 20 textures and moves on the wave.
glabel DIMMagicBridge_scrollTextures
/* 0648 */ lui    $gp, 0x0
/* 064C */ ori    $gp, $gp, 0x0
/* 0650 */ nop
/* 0654 */ addiu  $sp, $sp, -0x28
/* 0658 */ sw     $s1, 0x18($sp)
/* 065C */ or     $s1, $a0, $zero
/* 0660 */ sw     $ra, 0x24($sp)
/* 0664 */ sw     $gp, 0x20($sp)
/* 0668 */ sw     $s2, 0x1C($sp)
/* 066C */ sw     $s0, 0x14($sp)
/* 0670 */ sw     $a1, 0x2C($sp)
/* 0674 */ or     $s0, $zero, $zero
.L678:
/* 0678 */ lw     $t9, GOT_objFindTexture($gp)
/* 067C */ or     $a0, $s1, $zero
/* 0680 */ or     $a1, $s0, $zero
/* 0684 */ jalr   $t9
/* 0688 */ or     $a2, $zero, $zero
/* 068C */ lh     $t6, 0xA($v0)
/* 0690 */ lw     $gp, 0x20($sp)
/* 0694 */ addiu  $s0, $s0, 0x1
/* 0698 */ addiu  $t7, $t6, 0x8
/* 069C */ sh     $t7, 0xA($v0)
/* 06A0 */ lh     $v1, 0xA($v0)
/* 06A4 */ slti   $at, $v1, 0x801
/* 06A8 */ bnez   $at, .L6B4
/* 06AC */ addiu  $t8, $v1, -0x800
/* 06B0 */ sh     $t8, 0xA($v0)
.L6B4:
/* 06B4 */ lh     $t9, 0x8($v0)
/* 06B8 */ addiu  $t0, $t9, 0x4
/* 06BC */ sh     $t0, 0x8($v0)
/* 06C0 */ lh     $v1, 0x8($v0)
/* 06C4 */ slti   $at, $v1, 0x801
/* 06C8 */ bnez   $at, .L6D4
/* 06CC */ addiu  $t1, $v1, -0x800
/* 06D0 */ sh     $t1, 0x8($v0)
.L6D4:
/* 06D4 */ slti   $at, $s0, 0xA
/* 06D8 */ bnez   $at, .L678
/* 06DC */ nop
/* 06E0 */ addiu  $s0, $zero, 0xA
/* 06E4 */ addiu  $s2, $zero, 0x14
.L6E8:
/* 06E8 */ lw     $t9, GOT_objFindTexture($gp)
/* 06EC */ or     $a0, $s1, $zero
/* 06F0 */ or     $a1, $s0, $zero
/* 06F4 */ jalr   $t9
/* 06F8 */ or     $a2, $zero, $zero
/* 06FC */ lh     $t2, 0xA($v0)
/* 0700 */ lw     $gp, 0x20($sp)
/* 0704 */ addiu  $s0, $s0, 0x1
/* 0708 */ addiu  $t3, $t2, 0xA
/* 070C */ sh     $t3, 0xA($v0)
/* 0710 */ lh     $v1, 0xA($v0)
/* 0714 */ slti   $at, $v1, 0x801
/* 0718 */ bnez   $at, .L724
/* 071C */ addiu  $t4, $v1, -0x800
/* 0720 */ sh     $t4, 0xA($v0)
.L724:
/* 0724 */ bne    $s0, $s2, .L6E8
/* 0728 */ nop
/* 072C */ lw     $v1, GOT_D_8008C950($gp)
/* 0730 */ lw     $t5, 0x2C($sp)
/* 0734 */ lui    $a0, 0x1
/* 0738 */ lbu    $t7, 0x0($v1)
/* 073C */ lhu    $t6, 0x60($t5)
/* 0740 */ lw     $t9, 0x2C($sp)
/* 0744 */ sll    $t8, $t7, 8
/* 0748 */ addu   $v0, $t6, $t8
/* 074C */ slt    $at, $v0, $a0
/* 0750 */ bnez   $at, .L760
/* 0754 */ lui    $at, 0xFFFF
/* 0758 */ ori    $at, $at, 0x1
/* 075C */ addu   $v0, $v0, $at
.L760:
/* 0760 */ sh     $v0, 0x60($t9)
/* 0764 */ lbu    $t1, 0x0($v1)
/* 0768 */ lhu    $t0, 0x62($t9)
/* 076C */ lw     $t3, 0x2C($sp)
/* 0770 */ sll    $t2, $t1, 7
/* 0774 */ addu   $v0, $t0, $t2
/* 0778 */ slt    $at, $v0, $a0
/* 077C */ bnez   $at, .L78C
/* 0780 */ lui    $at, 0xFFFF
/* 0784 */ ori    $at, $at, 0x1
/* 0788 */ addu   $v0, $v0, $at
.L78C:
/* 078C */ sh     $v0, 0x62($t3)
/* 0790 */ lw     $ra, 0x24($sp)
/* 0794 */ lw     $s0, 0x14($sp)
/* 0798 */ lw     $s1, 0x18($sp)
/* 079C */ lw     $s2, 0x1C($sp)
/* 07A0 */ jr     $ra
/* 07A4 */ addiu  $sp, $sp, 0x28

# Waves the vertices sideways and sets their visibility by part.
glabel DIMMagicBridge_updateVertices
/* 07A8 */ lui    $gp, 0x0
/* 07AC */ ori    $gp, $gp, 0x0
/* 07B0 */ nop
/* 07B4 */ addiu  $sp, $sp, -0x50
/* 07B8 */ sw     $s3, 0x34($sp)
/* 07BC */ or     $s3, $a1, $zero
/* 07C0 */ sw     $ra, 0x4C($sp)
/* 07C4 */ sw     $gp, 0x48($sp)
/* 07C8 */ sw     $s7, 0x44($sp)
/* 07CC */ sw     $s6, 0x40($sp)
/* 07D0 */ sw     $s5, 0x3C($sp)
/* 07D4 */ sw     $s4, 0x38($sp)
/* 07D8 */ sw     $s2, 0x30($sp)
/* 07DC */ sw     $s1, 0x2C($sp)
/* 07E0 */ sw     $s0, 0x28($sp)
/* 07E4 */ sdc1   $f22, 0x20($sp)
/* 07E8 */ sdc1   $f20, 0x18($sp)
/* 07EC */ lb     $t7, 0xAD($a0)
/* 07F0 */ lw     $t6, 0x7C($a0)
/* 07F4 */ or     $s6, $zero, $zero
/* 07F8 */ sll    $t8, $t7, 2
/* 07FC */ addu   $t9, $t6, $t8
/* 0800 */ lw     $v0, 0x0($t9)
/* 0804 */ lhu    $t0, 0x34($v0)
/* 0808 */ lw     $s2, 0x0($v0)
/* 080C */ sra    $t1, $t0, 1
/* 0810 */ lbu    $v1, 0x70($s2)
/* 0814 */ andi   $t2, $t1, 0x1
/* 0818 */ sll    $t3, $t2, 2
/* 081C */ addu   $t4, $v0, $t3
/* 0820 */ blez   $v1, .LA7C
/* 0824 */ lw     $s7, 0x4($t4)
/* 0828 */ lw     $at, GOT_ro($gp)
/* 082C */ or     $s5, $zero, $zero
/* 0830 */ lw     $v0, 0x8($s2)
/* 0834 */ lwc1   $f22, %lo(ro_8)($at)
/* 0838 */ lui    $at, 0x4170
/* 083C */ mtc1   $at, $f20
/* 0840 */ nop
.L844:
/* 0844 */ lh     $s4, 0x6($v0)
/* 0848 */ lh     $t5, 0x16($v0)
/* 084C */ sll    $s1, $s4, 4
/* 0850 */ slt    $at, $s4, $t5
/* 0854 */ beqz   $at, .LA68
/* 0858 */ addu   $s0, $s7, $s1
/* 085C */ lh     $t7, 0x4($s0)
.L860:
/* 0860 */ lwc1   $f8, 0x0($s3)
/* 0864 */ addiu  $t8, $zero, 0x1
/* 0868 */ mtc1   $t7, $f4
/* 086C */ lui    $at, 0x4F00
/* 0870 */ cvt.s.w $f6, $f4
/* 0874 */ div.s  $f0, $f6, $f8
/* 0878 */ mul.s  $f10, $f0, $f22
/* 087C */ cfc1   $t6, $31
/* 0880 */ ctc1   $t8, $31
/* 0884 */ nop
/* 0888 */ cvt.w.s $f16, $f10
/* 088C */ cfc1   $t8, $31
/* 0890 */ nop
/* 0894 */ andi   $t8, $t8, 0x78
/* 0898 */ beql   $t8, $zero, .L8E8
/* 089C */ mfc1   $t8, $f16
/* 08A0 */ mtc1   $at, $f16
/* 08A4 */ addiu  $t8, $zero, 0x1
/* 08A8 */ sub.s  $f16, $f10, $f16
/* 08AC */ ctc1   $t8, $31
/* 08B0 */ nop
/* 08B4 */ cvt.w.s $f16, $f16
/* 08B8 */ cfc1   $t8, $31
/* 08BC */ nop
/* 08C0 */ andi   $t8, $t8, 0x78
/* 08C4 */ bnez   $t8, .L8DC
/* 08C8 */ nop
/* 08CC */ mfc1   $t8, $f16
/* 08D0 */ lui    $at, 0x8000
/* 08D4 */ b      .L8F4
/* 08D8 */ or     $t8, $t8, $at
.L8DC:
/* 08DC */ b      .L8F4
/* 08E0 */ addiu  $t8, $zero, -0x1
/* 08E4 */ mfc1   $t8, $f16
.L8E8:
/* 08E8 */ nop
/* 08EC */ bltz   $t8, .L8DC
/* 08F0 */ nop
.L8F4:
/* 08F4 */ lw     $t1, 0x4($s2)
/* 08F8 */ lhu    $t0, 0x60($s3)
/* 08FC */ ctc1   $t6, $31
/* 0900 */ addu   $t2, $t1, $s1
/* 0904 */ lh     $t3, 0x0($t2)
/* 0908 */ andi   $t9, $t8, 0xFFFF
/* 090C */ addu   $v0, $t9, $t0
/* 0910 */ blez   $t3, .L960
/* 0914 */ nop
/* 0918 */ lw     $t9, GOT_sinCosF_A($gp)
/* 091C */ sll    $a0, $v0, 16
/* 0920 */ sra    $t4, $a0, 16
/* 0924 */ jalr   $t9
/* 0928 */ or     $a0, $t4, $zero
/* 092C */ lw     $t5, 0x4($s2)
/* 0930 */ mul.s  $f18, $f0, $f20
/* 0934 */ lw     $gp, 0x48($sp)
/* 0938 */ addu   $t7, $t5, $s1
/* 093C */ lh     $t6, 0x0($t7)
/* 0940 */ mtc1   $t6, $f4
/* 0944 */ nop
/* 0948 */ cvt.s.w $f6, $f4
/* 094C */ add.s  $f8, $f18, $f6
/* 0950 */ trunc.w.s $f10, $f8
/* 0954 */ mfc1   $t9, $f10
/* 0958 */ b      .L9A8
/* 095C */ sh     $t9, 0x0($s0)
.L960:
/* 0960 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0964 */ sll    $a0, $v0, 16
/* 0968 */ sra    $t0, $a0, 16
/* 096C */ jalr   $t9
/* 0970 */ or     $a0, $t0, $zero
/* 0974 */ lw     $t1, 0x4($s2)
/* 0978 */ mul.s  $f18, $f0, $f20
/* 097C */ lw     $gp, 0x48($sp)
/* 0980 */ addu   $t2, $t1, $s1
/* 0984 */ lh     $t3, 0x0($t2)
/* 0988 */ mtc1   $t3, $f16
/* 098C */ nop
/* 0990 */ cvt.s.w $f4, $f16
/* 0994 */ sub.s  $f6, $f4, $f18
/* 0998 */ trunc.w.s $f8, $f6
/* 099C */ mfc1   $t5, $f8
/* 09A0 */ nop
/* 09A4 */ sh     $t5, 0x0($s0)
.L9A8:
/* 09A8 */ lw     $t7, 0x4($s2)
/* 09AC */ addu   $t6, $t7, $s1
/* 09B0 */ lbu    $t8, 0xF($t6)
/* 09B4 */ beql   $t8, $zero, .LA44
/* 09B8 */ lw     $t4, 0x8($s2)
/* 09BC */ lw     $t9, 0x8($s2)
/* 09C0 */ addu   $t0, $t9, $s5
/* 09C4 */ lbu    $v0, 0xB($t0)
/* 09C8 */ slti   $at, $v0, 0xB
/* 09CC */ bnel   $at, $zero, .L9DC
/* 09D0 */ addiu  $v0, $v0, -0x1
/* 09D4 */ addiu  $v0, $v0, -0xA
/* 09D8 */ addiu  $v0, $v0, -0x1
.L9DC:
/* 09DC */ sll    $t2, $v0, 2
/* 09E0 */ addu   $t3, $s3, $t2
/* 09E4 */ lwc1   $f10, 0x4($t3)
/* 09E8 */ lh     $t1, 0x4($s0)
/* 09EC */ addu   $v1, $s3, $v0
/* 09F0 */ trunc.w.s $f16, $f10
/* 09F4 */ mfc1   $t5, $f16
/* 09F8 */ nop
/* 09FC */ sll    $t7, $t5, 16
/* 0A00 */ sra    $t6, $t7, 16
/* 0A04 */ addiu  $t8, $t6, -0x8
/* 0A08 */ slt    $at, $t1, $t8
/* 0A0C */ bnel   $at, $zero, .LA28
/* 0A10 */ lbu    $t2, 0x41($v1)
/* 0A14 */ addu   $t9, $s3, $v0
/* 0A18 */ lbu    $t0, 0x50($t9)
/* 0A1C */ b      .LA40
/* 0A20 */ sb     $t0, 0xF($s0)
/* 0A24 */ lbu    $t2, 0x41($v1)
.LA28:
/* 0A28 */ beql   $t2, $zero, .LA40
/* 0A2C */ sb     $zero, 0xF($s0)
/* 0A30 */ lbu    $t3, 0x51($v1)
/* 0A34 */ b      .LA40
/* 0A38 */ sb     $t3, 0xF($s0)
/* 0A3C */ sb     $zero, 0xF($s0)
.LA40:
/* 0A40 */ lw     $t4, 0x8($s2)
.LA44:
/* 0A44 */ addiu  $s4, $s4, 0x1
/* 0A48 */ addiu  $s1, $s1, 0x10
/* 0A4C */ addu   $v0, $t4, $s5
/* 0A50 */ lh     $t5, 0x16($v0)
/* 0A54 */ addiu  $s0, $s0, 0x10
/* 0A58 */ slt    $at, $s4, $t5
/* 0A5C */ bnel   $at, $zero, .L860
/* 0A60 */ lh     $t7, 0x4($s0)
/* 0A64 */ lbu    $v1, 0x70($s2)
.LA68:
/* 0A68 */ addiu  $s6, $s6, 0x1
/* 0A6C */ slt    $at, $s6, $v1
/* 0A70 */ addiu  $s5, $s5, 0x10
/* 0A74 */ bnez   $at, .L844
/* 0A78 */ addiu  $v0, $v0, 0x10
.LA7C:
/* 0A7C */ lw     $ra, 0x4C($sp)
/* 0A80 */ ldc1   $f20, 0x18($sp)
/* 0A84 */ ldc1   $f22, 0x20($sp)
/* 0A88 */ lw     $s0, 0x28($sp)
/* 0A8C */ lw     $s1, 0x2C($sp)
/* 0A90 */ lw     $s2, 0x30($sp)
/* 0A94 */ lw     $s3, 0x34($sp)
/* 0A98 */ lw     $s4, 0x38($sp)
/* 0A9C */ lw     $s5, 0x3C($sp)
/* 0AA0 */ lw     $s6, 0x40($sp)
/* 0AA4 */ lw     $s7, 0x44($sp)
/* 0AA8 */ jr     $ra
/* 0AAC */ addiu  $sp, $sp, 0x50

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x477FFF00  # 65535f
    .word 0x00000000
