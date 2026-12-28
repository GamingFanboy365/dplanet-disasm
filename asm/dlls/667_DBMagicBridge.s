# DLL 667 (id 0x81CA): DBMagicBridge (objects: DBMagicBridge)
# text 0xA90, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBMagicBridge_ctor
dll_dtor   DBMagicBridge_dtor
dll_export DBMagicBridge_setup  # 0
dll_export DBMagicBridge_control  # 1
dll_export DBMagicBridge_update  # 2
dll_export DBMagicBridge_print  # 3
dll_export DBMagicBridge_free  # 4
dll_export DBMagicBridge_getModelFlags  # 5
dll_export DBMagicBridge_getStateSize  # 6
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
    .word DBMagicBridge_setup
    .word DBMagicBridge_control
    .word DBMagicBridge_print
    .word DBMagicBridge_seqCallback
    .word DBMagicBridge_scrollTextures
    .word DBMagicBridge_updateVertices
dll_data_relocs
dll_got_end

dll_text

glabel DBMagicBridge_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBMagicBridge_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBMagicBridge_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ or     $s1, $a1, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s0, 0x18($sp)
/* 003C */ sw     $a2, 0x38($sp)
/* 0040 */ lb     $t6, 0x18($s1)
/* 0044 */ lw     $t8, GOT_text($gp)
/* 0048 */ lb     $t5, 0xAD($a0)
/* 004C */ lw     $t9, 0x7C($a0)
/* 0050 */ sll    $t7, $t6, 8
/* 0054 */ sh     $t7, 0x0($a0)
/* 0058 */ addiu  $t8, $t8, %lo(DBMagicBridge_seqCallback)
/* 005C */ sll    $t6, $t5, 2
/* 0060 */ sw     $t8, 0xBC($a0)
/* 0064 */ addu   $t7, $t9, $t6
/* 0068 */ lw     $v0, 0x0($t7)
/* 006C */ lw     $s0, 0xB8($a0)
/* 0070 */ or     $t0, $zero, $zero
/* 0074 */ lw     $t4, 0x0($v0)
/* 0078 */ or     $a3, $zero, $zero
/* 007C */ or     $t1, $zero, $zero
/* 0080 */ lh     $t3, 0x62($t4)
/* 0084 */ blez   $t3, .LB8
/* 0088 */ sll    $a0, $t3, 4
/* 008C */ lw     $v0, 0x4($t4)
.L90:
/* 0090 */ lh     $v1, 0x4($v0)
/* 0094 */ addiu  $t1, $t1, 0x10
/* 0098 */ slt    $at, $v1, $t0
/* 009C */ beql   $at, $zero, .LAC
/* 00A0 */ slt    $at, $t1, $a0
/* 00A4 */ or     $t0, $v1, $zero
/* 00A8 */ slt    $at, $t1, $a0
.LAC:
/* 00AC */ bnez   $at, .L90
/* 00B0 */ addiu  $v0, $v0, 0x10
/* 00B4 */ or     $a3, $zero, $zero
.LB8:
/* 00B8 */ lw     $at, GOT_ro($gp)
/* 00BC */ or     $v0, $s0, $zero
/* 00C0 */ or     $t1, $zero, $zero
/* 00C4 */ lwc1   $f0, %lo(ro_0)($at)
.LC8:
/* 00C8 */ addiu  $a3, $a3, 0x1
/* 00CC */ slti   $at, $a3, 0xF
/* 00D0 */ swc1   $f0, 0x4($v0)
/* 00D4 */ bnez   $at, .LC8
/* 00D8 */ addiu  $v0, $v0, 0x4
/* 00DC */ lh     $t3, 0x62($t4)
/* 00E0 */ or     $a3, $zero, $zero
/* 00E4 */ blezl  $t3, .L1A0
/* 00E8 */ lbu    $v1, 0x4F($s0)
.LEC:
/* 00EC */ lw     $t8, 0x4($t4)
/* 00F0 */ lbu    $t2, 0x4F($s0)
/* 00F4 */ or     $a2, $zero, $zero
/* 00F8 */ addu   $t5, $t8, $t1
/* 00FC */ lh     $a0, 0x4($t5)
/* 0100 */ or     $v0, $zero, $zero
/* 0104 */ blez   $t2, .L164
/* 0108 */ or     $a1, $t2, $zero
.L10C:
/* 010C */ beq    $a0, $t0, .L14C
/* 0110 */ sll    $t9, $v0, 2
/* 0114 */ addu   $t6, $s0, $t9
/* 0118 */ lwc1   $f4, 0x4($t6)
/* 011C */ trunc.w.s $f6, $f4
/* 0120 */ mfc1   $v1, $f6
/* 0124 */ nop
/* 0128 */ sll    $t8, $v1, 16
/* 012C */ sra    $t5, $t8, 16
/* 0130 */ addiu  $t9, $t5, -0xA
/* 0134 */ slt    $at, $t9, $a0
/* 0138 */ beqz   $at, .L154
/* 013C */ addiu  $t6, $t5, 0xA
/* 0140 */ slt    $at, $a0, $t6
/* 0144 */ beql   $at, $zero, .L158
/* 0148 */ addiu  $v0, $v0, 0x1
.L14C:
/* 014C */ addiu  $a2, $zero, 0x1
/* 0150 */ or     $v0, $a1, $zero
.L154:
/* 0154 */ addiu  $v0, $v0, 0x1
.L158:
/* 0158 */ slt    $at, $v0, $a1
/* 015C */ bnez   $at, .L10C
/* 0160 */ nop
.L164:
/* 0164 */ bnez   $a2, .L190
/* 0168 */ addiu  $a3, $a3, 0x1
/* 016C */ mtc1   $a0, $f8
/* 0170 */ sll    $t7, $t2, 2
/* 0174 */ addu   $t8, $s0, $t7
/* 0178 */ cvt.s.w $f10, $f8
/* 017C */ swc1   $f10, 0x4($t8)
/* 0180 */ lbu    $t5, 0x4F($s0)
/* 0184 */ addiu  $t9, $t5, 0x1
/* 0188 */ sb     $t9, 0x4F($s0)
/* 018C */ lh     $t3, 0x62($t4)
.L190:
/* 0190 */ slt    $at, $a3, $t3
/* 0194 */ bnez   $at, .LEC
/* 0198 */ addiu  $t1, $t1, 0x10
/* 019C */ lbu    $v1, 0x4F($s0)
.L1A0:
/* 01A0 */ mtc1   $t0, $f6
/* 01A4 */ addiu  $v1, $v1, -0x1
/* 01A8 */ cvt.s.w $f8, $f6
/* 01AC */ addiu  $a1, $zero, 0x1
.L1B0:
/* 01B0 */ blez   $v1, .L210
/* 01B4 */ or     $a3, $zero, $zero
/* 01B8 */ or     $v0, $s0, $zero
.L1BC:
/* 01BC */ lwc1   $f0, 0x4($v0)
/* 01C0 */ lwc1   $f2, 0x8($v0)
/* 01C4 */ addiu  $a3, $a3, 0x1
/* 01C8 */ c.lt.s $f0, $f2
/* 01CC */ nop
/* 01D0 */ bc1fl  .L208
/* 01D4 */ slt    $at, $a3, $v1
/* 01D8 */ trunc.w.s $f16, $f0
/* 01DC */ swc1   $f2, 0x4($v0)
/* 01E0 */ or     $a1, $zero, $zero
/* 01E4 */ mfc1   $a0, $f16
/* 01E8 */ nop
/* 01EC */ mtc1   $a0, $f18
/* 01F0 */ nop
/* 01F4 */ cvt.s.w $f4, $f18
/* 01F8 */ swc1   $f4, 0x8($v0)
/* 01FC */ lbu    $v1, 0x4F($s0)
/* 0200 */ addiu  $v1, $v1, -0x1
/* 0204 */ slt    $at, $a3, $v1
.L208:
/* 0208 */ bnez   $at, .L1BC
/* 020C */ addiu  $v0, $v0, 0x4
.L210:
/* 0210 */ beql   $a1, $zero, .L1B0
/* 0214 */ addiu  $a1, $zero, 0x1
/* 0218 */ addiu  $t7, $zero, 0xA
/* 021C */ sb     $t7, 0x4F($s0)
/* 0220 */ swc1   $f8, 0x0($s0)
/* 0224 */ lw     $t9, GOT_bitTableGet($gp)
/* 0228 */ lh     $a0, 0x1E($s1)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ beqz   $v0, .L244
/* 0238 */ lw     $gp, 0x20($sp)
/* 023C */ addiu  $t8, $zero, 0x1
/* 0240 */ sb     $t8, 0x5F($s0)
.L244:
/* 0244 */ lbu    $t5, 0x5F($s0)
/* 0248 */ beql   $t5, $zero, .L2A8
/* 024C */ lw     $ra, 0x24($sp)
/* 0250 */ lbu    $t9, 0x4F($s0)
/* 0254 */ or     $a3, $zero, $zero
/* 0258 */ or     $s1, $s0, $zero
/* 025C */ blez   $t9, .L2A4
.L260:
/* 0260 */ addiu  $t6, $zero, 0xFF
/* 0264 */ addiu  $t7, $zero, 0x1
/* 0268 */ sb     $t6, 0x50($s1)
/* 026C */ sb     $t7, 0x40($s1)
/* 0270 */ lw     $t9, GOT_hitLinesEnable($gp)
/* 0274 */ sw     $a3, 0x2C($sp)
/* 0278 */ addiu  $a0, $zero, 0x11
/* 027C */ or     $a1, $zero, $zero
/* 0280 */ jalr   $t9
/* 0284 */ or     $a2, $zero, $zero
/* 0288 */ lw     $a3, 0x2C($sp)
/* 028C */ lbu    $t8, 0x4F($s0)
/* 0290 */ addiu  $s1, $s1, 0x1
/* 0294 */ addiu  $a3, $a3, 0x1
/* 0298 */ slt    $at, $a3, $t8
/* 029C */ bnez   $at, .L260
/* 02A0 */ lw     $gp, 0x20($sp)
.L2A4:
/* 02A4 */ lw     $ra, 0x24($sp)
.L2A8:
/* 02A8 */ lw     $s0, 0x18($sp)
/* 02AC */ lw     $s1, 0x1C($sp)
/* 02B0 */ jr     $ra
/* 02B4 */ addiu  $sp, $sp, 0x30

# export 1
glabel DBMagicBridge_control
/* 02B8 */ lui    $gp, 0x0
/* 02BC */ ori    $gp, $gp, 0x0
/* 02C0 */ nop
/* 02C4 */ addiu  $sp, $sp, -0x38
/* 02C8 */ sw     $ra, 0x1C($sp)
/* 02CC */ sw     $gp, 0x18($sp)
/* 02D0 */ sw     $s0, 0x14($sp)
/* 02D4 */ sw     $a0, 0x38($sp)
/* 02D8 */ lw     $t6, 0x38($sp)
/* 02DC */ lw     $t9, GOT_objGetPlayer($gp)
/* 02E0 */ lw     $t7, 0x4C($t6)
/* 02E4 */ jalr   $t9
/* 02E8 */ sw     $t7, 0x34($sp)
/* 02EC */ lw     $gp, 0x18($sp)
/* 02F0 */ lw     $a0, 0x38($sp)
/* 02F4 */ or     $s0, $v0, $zero
/* 02F8 */ lw     $t9, GOT_text($gp)
/* 02FC */ lw     $a1, 0xB8($a0)
/* 0300 */ addiu  $t9, $t9, %lo(DBMagicBridge_scrollTextures)
/* 0304 */ jalr   $t9
/* 0308 */ sw     $a1, 0x30($sp)
/* 030C */ lw     $gp, 0x18($sp)
/* 0310 */ lw     $a0, 0x38($sp)
/* 0314 */ lw     $a1, 0x30($sp)
/* 0318 */ lw     $t9, GOT_text($gp)
/* 031C */ addiu  $t9, $t9, %lo(DBMagicBridge_updateVertices)
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ lw     $t8, 0x30($sp)
/* 032C */ lw     $gp, 0x18($sp)
/* 0330 */ lbu    $t9, 0x5F($t8)
/* 0334 */ bnez   $t9, .L3F4
/* 0338 */ nop
/* 033C */ lw     $t0, 0x68($s0)
/* 0340 */ or     $a0, $s0, $zero
/* 0344 */ addiu  $a1, $sp, 0x24
/* 0348 */ lw     $t1, 0x0($t0)
/* 034C */ lw     $t9, 0x94($t1)
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x18($sp)
/* 035C */ lw     $t2, 0x34($sp)
/* 0360 */ sw     $v0, 0x28($sp)
/* 0364 */ lw     $t9, GOT_bitTableGet($gp)
/* 0368 */ lh     $a0, 0x1A($t2)
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ beqz   $v0, .L3AC
/* 0378 */ lw     $gp, 0x18($sp)
/* 037C */ lw     $t3, 0x28($sp)
/* 0380 */ addiu  $at, $zero, 0x1
/* 0384 */ beql   $t3, $at, .L3B0
/* 0388 */ lw     $t6, 0x28($sp)
/* 038C */ lw     $t4, 0x68($s0)
/* 0390 */ or     $a0, $s0, $zero
/* 0394 */ addiu  $a1, $zero, 0x1
/* 0398 */ lw     $t5, 0x0($t4)
/* 039C */ lw     $t9, 0x98($t5)
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $gp, 0x18($sp)
.L3AC:
/* 03AC */ lw     $t6, 0x28($sp)
.L3B0:
/* 03B0 */ addiu  $at, $zero, 0x1
/* 03B4 */ bnel   $t6, $at, .L410
/* 03B8 */ lw     $ra, 0x1C($sp)
/* 03BC */ lw     $at, GOT_ro($gp)
/* 03C0 */ lwc1   $f4, 0x24($sp)
/* 03C4 */ lwc1   $f6, %lo(ro_4)($at)
/* 03C8 */ c.lt.s $f4, $f6
/* 03CC */ nop
/* 03D0 */ bc1fl  .L410
/* 03D4 */ lw     $ra, 0x1C($sp)
/* 03D8 */ lw     $t9, GOT_bitTableSet($gp)
/* 03DC */ lw     $t7, 0x34($sp)
/* 03E0 */ addiu  $a1, $zero, 0x1
/* 03E4 */ jalr   $t9
/* 03E8 */ lh     $a0, 0x20($t7)
/* 03EC */ b      .L40C
/* 03F0 */ lw     $gp, 0x18($sp)
.L3F4:
/* 03F4 */ lw     $t9, GOT_hitLinesEnable($gp)
/* 03F8 */ addiu  $a0, $zero, 0x11
/* 03FC */ or     $a1, $zero, $zero
/* 0400 */ jalr   $t9
/* 0404 */ or     $a2, $zero, $zero
/* 0408 */ lw     $gp, 0x18($sp)
.L40C:
/* 040C */ lw     $ra, 0x1C($sp)
.L410:
/* 0410 */ lw     $s0, 0x14($sp)
/* 0414 */ addiu  $sp, $sp, 0x38
/* 0418 */ jr     $ra
/* 041C */ nop

# export 2
glabel DBMagicBridge_update
/* 0420 */ sw     $a0, 0x0($sp)
/* 0424 */ jr     $ra
/* 0428 */ nop

# export 3
glabel DBMagicBridge_print
/* 042C */ lui    $gp, 0x0
/* 0430 */ ori    $gp, $gp, 0x0
/* 0434 */ nop
/* 0438 */ addiu  $sp, $sp, -0x28
/* 043C */ sw     $ra, 0x24($sp)
/* 0440 */ sw     $gp, 0x20($sp)
/* 0444 */ lb     $t6, 0x3F($sp)
/* 0448 */ lw     $t7, 0x38($sp)
/* 044C */ lui    $at, 0x3F80
/* 0450 */ beql   $t6, $zero, .L474
/* 0454 */ lw     $ra, 0x24($sp)
/* 0458 */ lw     $t9, GOT_objDrawModel($gp)
/* 045C */ mtc1   $at, $f18
/* 0460 */ sw     $t7, 0x10($sp)
/* 0464 */ jalr   $t9
/* 0468 */ swc1   $f18, 0x14($sp)
/* 046C */ lw     $gp, 0x20($sp)
/* 0470 */ lw     $ra, 0x24($sp)
.L474:
/* 0474 */ addiu  $sp, $sp, 0x28
/* 0478 */ jr     $ra
/* 047C */ nop

# export 4
glabel DBMagicBridge_free
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ sw     $a1, 0x4($sp)
/* 0488 */ jr     $ra
/* 048C */ nop

# export 5
glabel DBMagicBridge_getModelFlags
/* 0490 */ sw     $a0, 0x0($sp)
/* 0494 */ or     $v0, $zero, $zero
/* 0498 */ jr     $ra
/* 049C */ nop

# export 6
glabel DBMagicBridge_getStateSize
/* 04A0 */ sw     $a0, 0x0($sp)
/* 04A4 */ sw     $a1, 0x4($sp)
/* 04A8 */ addiu  $v0, $zero, 0x68
/* 04AC */ jr     $ra
/* 04B0 */ nop

# same code as DIMMagicBridge_seqCallback: Makes the parts of the bridge appear one after the other.
glabel DBMagicBridge_seqCallback
/* 04B4 */ lui    $gp, 0x0
/* 04B8 */ ori    $gp, $gp, 0x0
/* 04BC */ nop
/* 04C0 */ addiu  $sp, $sp, -0x28
/* 04C4 */ sw     $ra, 0x1C($sp)
/* 04C8 */ sw     $gp, 0x18($sp)
/* 04CC */ sw     $a1, 0x2C($sp)
/* 04D0 */ sw     $a3, 0x34($sp)
/* 04D4 */ lw     $t9, GOT_text($gp)
/* 04D8 */ lw     $a1, 0xB8($a0)
/* 04DC */ sb     $zero, 0x62($a2)
/* 04E0 */ addiu  $t9, $t9, %lo(DBMagicBridge_scrollTextures)
/* 04E4 */ sw     $a2, 0x30($sp)
/* 04E8 */ sw     $a0, 0x28($sp)
/* 04EC */ jalr   $t9
/* 04F0 */ sw     $a1, 0x24($sp)
/* 04F4 */ lw     $a2, 0x30($sp)
/* 04F8 */ addiu  $at, $zero, 0x1
/* 04FC */ lw     $gp, 0x18($sp)
/* 0500 */ lbu    $t6, 0x8D($a2)
/* 0504 */ lw     $a3, 0x24($sp)
/* 0508 */ addiu  $t7, $zero, 0x1
/* 050C */ bnel   $t6, $at, .L520
/* 0510 */ lbu    $t8, 0x5F($a3)
/* 0514 */ sb     $zero, 0x8D($a2)
/* 0518 */ sb     $t7, 0x5F($a3)
/* 051C */ lbu    $t8, 0x5F($a3)
.L520:
/* 0520 */ beqz   $t8, .L5F0
/* 0524 */ nop
/* 0528 */ lw     $a2, GOT_D_8008C950($gp)
/* 052C */ lh     $t9, 0x64($a3)
/* 0530 */ addiu  $t6, $zero, 0x1
/* 0534 */ lbu    $t0, 0x0($a2)
/* 0538 */ subu   $t1, $t9, $t0
/* 053C */ sh     $t1, 0x64($a3)
/* 0540 */ lh     $t2, 0x64($a3)
/* 0544 */ bgtzl  $t2, .L59C
/* 0548 */ lbu    $a1, 0x4F($a3)
/* 054C */ lbu    $t4, 0x41($a3)
/* 0550 */ addiu  $t3, $zero, 0x10
/* 0554 */ sh     $t3, 0x64($a3)
/* 0558 */ beqz   $t4, .L590
/* 055C */ addiu  $a0, $zero, 0x1
/* 0560 */ lbu    $a1, 0x4F($a3)
/* 0564 */ addu   $v0, $a3, $a0
/* 0568 */ slti   $at, $a1, 0x2
/* 056C */ bnel   $at, $zero, .L594
/* 0570 */ addu   $t7, $a3, $a0
/* 0574 */ lbu    $t5, 0x41($v0)
.L578:
/* 0578 */ addiu  $a0, $a0, 0x1
/* 057C */ slt    $at, $a0, $a1
/* 0580 */ beqz   $t5, .L590
/* 0584 */ addiu  $v0, $v0, 0x1
/* 0588 */ bnel   $at, $zero, .L578
/* 058C */ lbu    $t5, 0x41($v0)
.L590:
/* 0590 */ addu   $t7, $a3, $a0
.L594:
/* 0594 */ sb     $t6, 0x40($t7)
/* 0598 */ lbu    $a1, 0x4F($a3)
.L59C:
/* 059C */ addiu  $a0, $zero, 0x1
/* 05A0 */ addiu  $v0, $a3, 0x1
/* 05A4 */ slti   $at, $a1, 0x2
/* 05A8 */ bnez   $at, .L5F0
/* 05AC */ nop
.L5B0:
/* 05B0 */ lbu    $t8, 0x40($v0)
/* 05B4 */ addiu  $a0, $a0, 0x1
/* 05B8 */ beql   $t8, $zero, .L5E8
/* 05BC */ slt    $at, $a0, $a1
/* 05C0 */ lbu    $t9, 0x50($v0)
/* 05C4 */ lbu    $t0, 0x0($a2)
/* 05C8 */ addu   $v1, $t9, $t0
/* 05CC */ slti   $at, $v1, 0x100
/* 05D0 */ bnel   $at, $zero, .L5E0
/* 05D4 */ sb     $v1, 0x50($v0)
/* 05D8 */ addiu  $v1, $zero, 0xFF
/* 05DC */ sb     $v1, 0x50($v0)
.L5E0:
/* 05E0 */ lbu    $a1, 0x4F($a3)
/* 05E4 */ slt    $at, $a0, $a1
.L5E8:
/* 05E8 */ bnez   $at, .L5B0
/* 05EC */ addiu  $v0, $v0, 0x1
.L5F0:
/* 05F0 */ lw     $t9, GOT_text($gp)
/* 05F4 */ lw     $a0, 0x28($sp)
/* 05F8 */ or     $a1, $a3, $zero
/* 05FC */ addiu  $t9, $t9, %lo(DBMagicBridge_updateVertices)
/* 0600 */ jalr   $t9
/* 0604 */ nop
/* 0608 */ lw     $gp, 0x18($sp)
/* 060C */ or     $v0, $zero, $zero
/* 0610 */ lw     $ra, 0x1C($sp)
/* 0614 */ addiu  $sp, $sp, 0x28
/* 0618 */ jr     $ra
/* 061C */ nop

# same code as DIMMagicBridge_scrollTextures: Scrolls 20 textures and moves on the wave.
glabel DBMagicBridge_scrollTextures
/* 0620 */ lui    $gp, 0x0
/* 0624 */ ori    $gp, $gp, 0x0
/* 0628 */ nop
/* 062C */ addiu  $sp, $sp, -0x28
/* 0630 */ sw     $s1, 0x18($sp)
/* 0634 */ or     $s1, $a0, $zero
/* 0638 */ sw     $ra, 0x24($sp)
/* 063C */ sw     $gp, 0x20($sp)
/* 0640 */ sw     $s2, 0x1C($sp)
/* 0644 */ sw     $s0, 0x14($sp)
/* 0648 */ sw     $a1, 0x2C($sp)
/* 064C */ or     $s0, $zero, $zero
.L650:
/* 0650 */ lw     $t9, GOT_objFindTexture($gp)
/* 0654 */ or     $a0, $s1, $zero
/* 0658 */ or     $a1, $s0, $zero
/* 065C */ jalr   $t9
/* 0660 */ or     $a2, $zero, $zero
/* 0664 */ lh     $t6, 0xA($v0)
/* 0668 */ lw     $gp, 0x20($sp)
/* 066C */ addiu  $s0, $s0, 0x1
/* 0670 */ addiu  $t7, $t6, 0x8
/* 0674 */ sh     $t7, 0xA($v0)
/* 0678 */ lh     $v1, 0xA($v0)
/* 067C */ slti   $at, $v1, 0x801
/* 0680 */ bnez   $at, .L68C
/* 0684 */ addiu  $t8, $v1, -0x800
/* 0688 */ sh     $t8, 0xA($v0)
.L68C:
/* 068C */ lh     $t9, 0x8($v0)
/* 0690 */ addiu  $t0, $t9, 0x4
/* 0694 */ sh     $t0, 0x8($v0)
/* 0698 */ lh     $v1, 0x8($v0)
/* 069C */ slti   $at, $v1, 0x801
/* 06A0 */ bnez   $at, .L6AC
/* 06A4 */ addiu  $t1, $v1, -0x800
/* 06A8 */ sh     $t1, 0x8($v0)
.L6AC:
/* 06AC */ slti   $at, $s0, 0xA
/* 06B0 */ bnez   $at, .L650
/* 06B4 */ nop
/* 06B8 */ addiu  $s0, $zero, 0xA
/* 06BC */ addiu  $s2, $zero, 0x14
.L6C0:
/* 06C0 */ lw     $t9, GOT_objFindTexture($gp)
/* 06C4 */ or     $a0, $s1, $zero
/* 06C8 */ or     $a1, $s0, $zero
/* 06CC */ jalr   $t9
/* 06D0 */ or     $a2, $zero, $zero
/* 06D4 */ lh     $t2, 0xA($v0)
/* 06D8 */ lw     $gp, 0x20($sp)
/* 06DC */ addiu  $s0, $s0, 0x1
/* 06E0 */ addiu  $t3, $t2, 0xA
/* 06E4 */ sh     $t3, 0xA($v0)
/* 06E8 */ lh     $v1, 0xA($v0)
/* 06EC */ slti   $at, $v1, 0x801
/* 06F0 */ bnez   $at, .L6FC
/* 06F4 */ addiu  $t4, $v1, -0x800
/* 06F8 */ sh     $t4, 0xA($v0)
.L6FC:
/* 06FC */ bne    $s0, $s2, .L6C0
/* 0700 */ nop
/* 0704 */ lw     $v1, GOT_D_8008C950($gp)
/* 0708 */ lw     $t5, 0x2C($sp)
/* 070C */ lui    $a0, 0x1
/* 0710 */ lbu    $t7, 0x0($v1)
/* 0714 */ lhu    $t6, 0x60($t5)
/* 0718 */ lw     $t9, 0x2C($sp)
/* 071C */ sll    $t8, $t7, 8
/* 0720 */ addu   $v0, $t6, $t8
/* 0724 */ slt    $at, $v0, $a0
/* 0728 */ bnez   $at, .L738
/* 072C */ lui    $at, 0xFFFF
/* 0730 */ ori    $at, $at, 0x1
/* 0734 */ addu   $v0, $v0, $at
.L738:
/* 0738 */ sh     $v0, 0x60($t9)
/* 073C */ lbu    $t1, 0x0($v1)
/* 0740 */ lhu    $t0, 0x62($t9)
/* 0744 */ lw     $t3, 0x2C($sp)
/* 0748 */ sll    $t2, $t1, 7
/* 074C */ addu   $v0, $t0, $t2
/* 0750 */ slt    $at, $v0, $a0
/* 0754 */ bnez   $at, .L764
/* 0758 */ lui    $at, 0xFFFF
/* 075C */ ori    $at, $at, 0x1
/* 0760 */ addu   $v0, $v0, $at
.L764:
/* 0764 */ sh     $v0, 0x62($t3)
/* 0768 */ lw     $ra, 0x24($sp)
/* 076C */ lw     $s0, 0x14($sp)
/* 0770 */ lw     $s1, 0x18($sp)
/* 0774 */ lw     $s2, 0x1C($sp)
/* 0778 */ jr     $ra
/* 077C */ addiu  $sp, $sp, 0x28

# waves the bridge's vertices sideways and sets the alpha of each part
glabel DBMagicBridge_updateVertices
/* 0780 */ lui    $gp, 0x0
/* 0784 */ ori    $gp, $gp, 0x0
/* 0788 */ nop
/* 078C */ addiu  $sp, $sp, -0x50
/* 0790 */ sw     $s3, 0x34($sp)
/* 0794 */ or     $s3, $a1, $zero
/* 0798 */ sw     $ra, 0x4C($sp)
/* 079C */ sw     $gp, 0x48($sp)
/* 07A0 */ sw     $s7, 0x44($sp)
/* 07A4 */ sw     $s6, 0x40($sp)
/* 07A8 */ sw     $s5, 0x3C($sp)
/* 07AC */ sw     $s4, 0x38($sp)
/* 07B0 */ sw     $s2, 0x30($sp)
/* 07B4 */ sw     $s1, 0x2C($sp)
/* 07B8 */ sw     $s0, 0x28($sp)
/* 07BC */ sdc1   $f22, 0x20($sp)
/* 07C0 */ sdc1   $f20, 0x18($sp)
/* 07C4 */ lb     $t7, 0xAD($a0)
/* 07C8 */ lw     $t6, 0x7C($a0)
/* 07CC */ or     $s6, $zero, $zero
/* 07D0 */ sll    $t8, $t7, 2
/* 07D4 */ addu   $t9, $t6, $t8
/* 07D8 */ lw     $v0, 0x0($t9)
/* 07DC */ lhu    $t0, 0x34($v0)
/* 07E0 */ lw     $s2, 0x0($v0)
/* 07E4 */ sra    $t1, $t0, 1
/* 07E8 */ lbu    $v1, 0x70($s2)
/* 07EC */ andi   $t2, $t1, 0x1
/* 07F0 */ sll    $t3, $t2, 2
/* 07F4 */ addu   $t4, $v0, $t3
/* 07F8 */ blez   $v1, .LA54
/* 07FC */ lw     $s7, 0x4($t4)
/* 0800 */ lw     $at, GOT_ro($gp)
/* 0804 */ or     $s5, $zero, $zero
/* 0808 */ lw     $v0, 0x8($s2)
/* 080C */ lwc1   $f22, %lo(ro_8)($at)
/* 0810 */ lui    $at, 0x4170
/* 0814 */ mtc1   $at, $f20
/* 0818 */ nop
.L81C:
/* 081C */ lh     $s4, 0x6($v0)
/* 0820 */ lh     $t5, 0x16($v0)
/* 0824 */ sll    $s1, $s4, 4
/* 0828 */ slt    $at, $s4, $t5
/* 082C */ beqz   $at, .LA40
/* 0830 */ addu   $s0, $s7, $s1
/* 0834 */ lh     $t7, 0x4($s0)
.L838:
/* 0838 */ lwc1   $f8, 0x0($s3)
/* 083C */ addiu  $t8, $zero, 0x1
/* 0840 */ mtc1   $t7, $f4
/* 0844 */ lui    $at, 0x4F00
/* 0848 */ cvt.s.w $f6, $f4
/* 084C */ div.s  $f0, $f6, $f8
/* 0850 */ mul.s  $f10, $f0, $f22
/* 0854 */ cfc1   $t6, $31
/* 0858 */ ctc1   $t8, $31
/* 085C */ nop
/* 0860 */ cvt.w.s $f16, $f10
/* 0864 */ cfc1   $t8, $31
/* 0868 */ nop
/* 086C */ andi   $t8, $t8, 0x78
/* 0870 */ beql   $t8, $zero, .L8C0
/* 0874 */ mfc1   $t8, $f16
/* 0878 */ mtc1   $at, $f16
/* 087C */ addiu  $t8, $zero, 0x1
/* 0880 */ sub.s  $f16, $f10, $f16
/* 0884 */ ctc1   $t8, $31
/* 0888 */ nop
/* 088C */ cvt.w.s $f16, $f16
/* 0890 */ cfc1   $t8, $31
/* 0894 */ nop
/* 0898 */ andi   $t8, $t8, 0x78
/* 089C */ bnez   $t8, .L8B4
/* 08A0 */ nop
/* 08A4 */ mfc1   $t8, $f16
/* 08A8 */ lui    $at, 0x8000
/* 08AC */ b      .L8CC
/* 08B0 */ or     $t8, $t8, $at
.L8B4:
/* 08B4 */ b      .L8CC
/* 08B8 */ addiu  $t8, $zero, -0x1
/* 08BC */ mfc1   $t8, $f16
.L8C0:
/* 08C0 */ nop
/* 08C4 */ bltz   $t8, .L8B4
/* 08C8 */ nop
.L8CC:
/* 08CC */ lw     $t1, 0x4($s2)
/* 08D0 */ lhu    $t0, 0x60($s3)
/* 08D4 */ ctc1   $t6, $31
/* 08D8 */ addu   $t2, $t1, $s1
/* 08DC */ lh     $t3, 0x0($t2)
/* 08E0 */ andi   $t9, $t8, 0xFFFF
/* 08E4 */ addu   $v0, $t9, $t0
/* 08E8 */ blez   $t3, .L938
/* 08EC */ nop
/* 08F0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 08F4 */ sll    $a0, $v0, 16
/* 08F8 */ sra    $t4, $a0, 16
/* 08FC */ jalr   $t9
/* 0900 */ or     $a0, $t4, $zero
/* 0904 */ lw     $t5, 0x4($s2)
/* 0908 */ mul.s  $f18, $f0, $f20
/* 090C */ lw     $gp, 0x48($sp)
/* 0910 */ addu   $t7, $t5, $s1
/* 0914 */ lh     $t6, 0x0($t7)
/* 0918 */ mtc1   $t6, $f4
/* 091C */ nop
/* 0920 */ cvt.s.w $f6, $f4
/* 0924 */ add.s  $f8, $f18, $f6
/* 0928 */ trunc.w.s $f10, $f8
/* 092C */ mfc1   $t9, $f10
/* 0930 */ b      .L980
/* 0934 */ sh     $t9, 0x0($s0)
.L938:
/* 0938 */ lw     $t9, GOT_sinCosF_A($gp)
/* 093C */ sll    $a0, $v0, 16
/* 0940 */ sra    $t0, $a0, 16
/* 0944 */ jalr   $t9
/* 0948 */ or     $a0, $t0, $zero
/* 094C */ lw     $t1, 0x4($s2)
/* 0950 */ mul.s  $f18, $f0, $f20
/* 0954 */ lw     $gp, 0x48($sp)
/* 0958 */ addu   $t2, $t1, $s1
/* 095C */ lh     $t3, 0x0($t2)
/* 0960 */ mtc1   $t3, $f16
/* 0964 */ nop
/* 0968 */ cvt.s.w $f4, $f16
/* 096C */ sub.s  $f6, $f4, $f18
/* 0970 */ trunc.w.s $f8, $f6
/* 0974 */ mfc1   $t5, $f8
/* 0978 */ nop
/* 097C */ sh     $t5, 0x0($s0)
.L980:
/* 0980 */ lw     $t7, 0x4($s2)
/* 0984 */ addu   $t6, $t7, $s1
/* 0988 */ lbu    $t8, 0xF($t6)
/* 098C */ beql   $t8, $zero, .LA1C
/* 0990 */ lw     $t4, 0x8($s2)
/* 0994 */ lw     $t9, 0x8($s2)
/* 0998 */ addu   $t0, $t9, $s5
/* 099C */ lbu    $v0, 0xB($t0)
/* 09A0 */ slti   $at, $v0, 0xB
/* 09A4 */ bnel   $at, $zero, .L9B4
/* 09A8 */ addiu  $v0, $v0, -0x1
/* 09AC */ addiu  $v0, $v0, -0xA
/* 09B0 */ addiu  $v0, $v0, -0x1
.L9B4:
/* 09B4 */ sll    $t2, $v0, 2
/* 09B8 */ addu   $t3, $s3, $t2
/* 09BC */ lwc1   $f10, 0x4($t3)
/* 09C0 */ lh     $t1, 0x4($s0)
/* 09C4 */ addu   $v1, $s3, $v0
/* 09C8 */ trunc.w.s $f16, $f10
/* 09CC */ mfc1   $t5, $f16
/* 09D0 */ nop
/* 09D4 */ sll    $t7, $t5, 16
/* 09D8 */ sra    $t6, $t7, 16
/* 09DC */ addiu  $t8, $t6, -0x8
/* 09E0 */ slt    $at, $t1, $t8
/* 09E4 */ bnel   $at, $zero, .LA00
/* 09E8 */ lbu    $t2, 0x41($v1)
/* 09EC */ addu   $t9, $s3, $v0
/* 09F0 */ lbu    $t0, 0x50($t9)
/* 09F4 */ b      .LA18
/* 09F8 */ sb     $t0, 0xF($s0)
/* 09FC */ lbu    $t2, 0x41($v1)
.LA00:
/* 0A00 */ beql   $t2, $zero, .LA18
/* 0A04 */ sb     $zero, 0xF($s0)
/* 0A08 */ lbu    $t3, 0x51($v1)
/* 0A0C */ b      .LA18
/* 0A10 */ sb     $t3, 0xF($s0)
/* 0A14 */ sb     $zero, 0xF($s0)
.LA18:
/* 0A18 */ lw     $t4, 0x8($s2)
.LA1C:
/* 0A1C */ addiu  $s4, $s4, 0x1
/* 0A20 */ addiu  $s1, $s1, 0x10
/* 0A24 */ addu   $v0, $t4, $s5
/* 0A28 */ lh     $t5, 0x16($v0)
/* 0A2C */ addiu  $s0, $s0, 0x10
/* 0A30 */ slt    $at, $s4, $t5
/* 0A34 */ bnel   $at, $zero, .L838
/* 0A38 */ lh     $t7, 0x4($s0)
/* 0A3C */ lbu    $v1, 0x70($s2)
.LA40:
/* 0A40 */ addiu  $s6, $s6, 0x1
/* 0A44 */ slt    $at, $s6, $v1
/* 0A48 */ addiu  $s5, $s5, 0x10
/* 0A4C */ bnez   $at, .L81C
/* 0A50 */ addiu  $v0, $v0, 0x10
.LA54:
/* 0A54 */ lw     $ra, 0x4C($sp)
/* 0A58 */ ldc1   $f20, 0x18($sp)
/* 0A5C */ ldc1   $f22, 0x20($sp)
/* 0A60 */ lw     $s0, 0x28($sp)
/* 0A64 */ lw     $s1, 0x2C($sp)
/* 0A68 */ lw     $s2, 0x30($sp)
/* 0A6C */ lw     $s3, 0x34($sp)
/* 0A70 */ lw     $s4, 0x38($sp)
/* 0A74 */ lw     $s5, 0x3C($sp)
/* 0A78 */ lw     $s6, 0x40($sp)
/* 0A7C */ lw     $s7, 0x44($sp)
/* 0A80 */ jr     $ra
/* 0A84 */ addiu  $sp, $sp, 0x50
/* 0A88 */ nop
/* 0A8C */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x477FFF00  # 65535f
    .word 0x00000000

dll_data
data_0:
    .word 0xFF0F002B
    .word 0x79FF0000
    .word 0x00000000
    .word 0x00000000
