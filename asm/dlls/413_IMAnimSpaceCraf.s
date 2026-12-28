# DLL 413 (id 0x80CC): IMAnimSpaceCraf (objects: IMAnimSpaceCraf)
# text 0x5F0, rodata 0x20, data 0x0, bss 0x20
.include "dll.inc"

dll_header 10, 1, 0
dll_ctor   IMAnimSpaceCraf_ctor
dll_dtor   IMAnimSpaceCraf_dtor
dll_export IMAnimSpaceCraf_setup  # 0
dll_export IMAnimSpaceCraf_control  # 1
dll_export IMAnimSpaceCraf_update  # 2
dll_export IMAnimSpaceCraf_print  # 3
dll_export IMAnimSpaceCraf_free  # 4
dll_export IMAnimSpaceCraf_getModelFlags  # 5
dll_export IMAnimSpaceCraf_getStateSize  # 6
dll_export IMAnimSpaceCraf_isThrusterOn  # 7
dll_export IMAnimSpaceCraf_getFlag4  # 8
dll_export IMAnimSpaceCraf_setThrusterBrightness  # 9
dll_header_end

dll_got
got_import objFindTexture, 0x10
got_import objDrawModel, 0x14
got_import gDLL_expgfx, 0x18
got_import D_8008C950, 0x1C
got_import gDLL_partfx, 0x20
got_import gDLL_amsfx, 0x24
dll_gp_relocs
    .word IMAnimSpaceCraf_setup
    .word IMAnimSpaceCraf_print
    .word IMAnimSpaceCraf_free
    .word IMAnimSpaceCraf_seqCallback
    .word IMAnimSpaceCraf_setThrusterBrightness
dll_data_relocs
dll_got_end

dll_text

glabel IMAnimSpaceCraf_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel IMAnimSpaceCraf_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel IMAnimSpaceCraf_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ lw     $v0, GOT_bss($gp)
/* 002C */ sw     $s2, 0x20($sp)
/* 0030 */ mtc1   $zero, $f0
/* 0034 */ or     $s2, $a0, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $s3, 0x24($sp)
/* 0044 */ sw     $s1, 0x1C($sp)
/* 0048 */ sw     $s0, 0x18($sp)
/* 004C */ sw     $a1, 0x34($sp)
/* 0050 */ sw     $a2, 0x38($sp)
/* 0054 */ addiu  $v0, $v0, %lo(bss_0)
/* 0058 */ lw     $t6, GOT_text($gp)
/* 005C */ addiu  $s0, $zero, 0x2
/* 0060 */ addiu  $s3, $zero, 0x7
/* 0064 */ addiu  $t6, $t6, %lo(IMAnimSpaceCraf_seqCallback)
/* 0068 */ sw     $t6, 0xBC($s2)
/* 006C */ swc1   $f0, 0xC($v0)
/* 0070 */ swc1   $f0, 0x10($v0)
/* 0074 */ swc1   $f0, 0x14($v0)
/* 0078 */ addiu  $s1, $zero, 0x1
.L7C:
/* 007C */ lw     $t9, GOT_objFindTexture($gp)
/* 0080 */ or     $a0, $s2, $zero
/* 0084 */ or     $a1, $s0, $zero
/* 0088 */ jalr   $t9
/* 008C */ or     $a2, $zero, $zero
/* 0090 */ lw     $gp, 0x28($sp)
/* 0094 */ addiu  $s0, $s0, 0x1
/* 0098 */ sb     $s1, 0xC($v0)
/* 009C */ sb     $s1, 0xD($v0)
/* 00A0 */ bne    $s0, $s3, .L7C
/* 00A4 */ sb     $s1, 0xE($v0)
/* 00A8 */ lw     $ra, 0x2C($sp)
/* 00AC */ lw     $s0, 0x18($sp)
/* 00B0 */ lw     $s1, 0x1C($sp)
/* 00B4 */ lw     $s2, 0x20($sp)
/* 00B8 */ lw     $s3, 0x24($sp)
/* 00BC */ jr     $ra
/* 00C0 */ addiu  $sp, $sp, 0x30

# export 1
glabel IMAnimSpaceCraf_control
/* 00C4 */ lw     $t6, 0xDC($a0)
/* 00C8 */ addiu  $t7, $zero, 0x1
/* 00CC */ bnez   $t6, .LD8
/* 00D0 */ nop
/* 00D4 */ sw     $t7, 0xDC($a0)
.LD8:
/* 00D8 */ jr     $ra
/* 00DC */ nop

# export 2
glabel IMAnimSpaceCraf_update
/* 00E0 */ sw     $a0, 0x0($sp)
/* 00E4 */ jr     $ra
/* 00E8 */ nop

# export 3
glabel IMAnimSpaceCraf_print
/* 00EC */ lui    $gp, 0x0
/* 00F0 */ ori    $gp, $gp, 0x0
/* 00F4 */ nop
/* 00F8 */ addiu  $sp, $sp, -0x28
/* 00FC */ sw     $ra, 0x24($sp)
/* 0100 */ sw     $gp, 0x20($sp)
/* 0104 */ lb     $t6, 0x3F($sp)
/* 0108 */ lw     $t7, 0x38($sp)
/* 010C */ lui    $at, 0x3F80
/* 0110 */ beql   $t6, $zero, .L134
/* 0114 */ lw     $ra, 0x24($sp)
/* 0118 */ lw     $t9, GOT_objDrawModel($gp)
/* 011C */ mtc1   $at, $f18
/* 0120 */ sw     $t7, 0x10($sp)
/* 0124 */ jalr   $t9
/* 0128 */ swc1   $f18, 0x14($sp)
/* 012C */ lw     $gp, 0x20($sp)
/* 0130 */ lw     $ra, 0x24($sp)
.L134:
/* 0134 */ addiu  $sp, $sp, 0x28
/* 0138 */ jr     $ra
/* 013C */ nop

# export 4
glabel IMAnimSpaceCraf_free
/* 0140 */ lui    $gp, 0x0
/* 0144 */ ori    $gp, $gp, 0x0
/* 0148 */ nop
/* 014C */ addiu  $sp, $sp, -0x20
/* 0150 */ sw     $ra, 0x1C($sp)
/* 0154 */ sw     $gp, 0x18($sp)
/* 0158 */ sw     $a1, 0x24($sp)
/* 015C */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0160 */ lw     $t6, 0x0($t6)
/* 0164 */ lw     $t7, 0x0($t6)
/* 0168 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ lw     $ra, 0x1C($sp)
/* 017C */ addiu  $sp, $sp, 0x20
/* 0180 */ jr     $ra
/* 0184 */ nop

# export 5
glabel IMAnimSpaceCraf_getModelFlags
/* 0188 */ sw     $a0, 0x0($sp)
/* 018C */ or     $v0, $zero, $zero
/* 0190 */ jr     $ra
/* 0194 */ nop

# export 6
glabel IMAnimSpaceCraf_getStateSize
/* 0198 */ sw     $a0, 0x0($sp)
/* 019C */ sw     $a1, 0x4($sp)
/* 01A0 */ addiu  $v0, $zero, 0x4
/* 01A4 */ jr     $ra
/* 01A8 */ nop

# Events 1 to 7 toggle the thrusters and the two flags; blinking light.
glabel IMAnimSpaceCraf_seqCallback
/* 01AC */ lui    $gp, 0x0
/* 01B0 */ ori    $gp, $gp, 0x0
/* 01B4 */ nop
/* 01B8 */ addiu  $sp, $sp, -0x40
/* 01BC */ sw     $s4, 0x34($sp)
/* 01C0 */ sw     $s0, 0x24($sp)
/* 01C4 */ or     $s0, $a2, $zero
/* 01C8 */ or     $s4, $a0, $zero
/* 01CC */ sw     $ra, 0x3C($sp)
/* 01D0 */ sw     $gp, 0x38($sp)
/* 01D4 */ sw     $s3, 0x30($sp)
/* 01D8 */ sw     $s2, 0x2C($sp)
/* 01DC */ sw     $s1, 0x28($sp)
/* 01E0 */ sw     $a1, 0x44($sp)
/* 01E4 */ sw     $a3, 0x4C($sp)
/* 01E8 */ lw     $t9, GOT_objFindTexture($gp)
/* 01EC */ lw     $s1, 0xB8($s4)
/* 01F0 */ or     $a0, $s4, $zero
/* 01F4 */ addiu  $a1, $zero, 0x1
/* 01F8 */ jalr   $t9
/* 01FC */ or     $a2, $zero, $zero
/* 0200 */ lbu    $t6, 0x3($s1)
/* 0204 */ lw     $gp, 0x38($sp)
/* 0208 */ lui    $at, 0x430F
/* 020C */ sra    $t7, $t6, 1
/* 0210 */ andi   $t8, $t7, 0x1
/* 0214 */ xori   $t9, $t8, 0x1
/* 0218 */ sll    $t1, $t9, 8
/* 021C */ sw     $t1, 0x0($v0)
/* 0220 */ lbu    $v1, 0x3($s1)
/* 0224 */ andi   $t2, $v1, 0x2
/* 0228 */ bnez   $t2, .L268
/* 022C */ andi   $t1, $v1, 0xFFFD
/* 0230 */ lw     $t4, GOT_D_8008C950($gp)
/* 0234 */ lh     $t3, 0x0($s1)
/* 0238 */ lbu    $t4, 0x0($t4)
/* 023C */ subu   $t5, $t3, $t4
/* 0240 */ sh     $t5, 0x0($s1)
/* 0244 */ lh     $t6, 0x0($s1)
/* 0248 */ bgezl  $t6, .L270
/* 024C */ lbu    $t2, 0x3($s1)
/* 0250 */ lbu    $t7, 0x3($s1)
/* 0254 */ addiu  $t9, $zero, 0x78
/* 0258 */ sh     $t9, 0x0($s1)
/* 025C */ ori    $t8, $t7, 0x2
/* 0260 */ b      .L26C
/* 0264 */ sb     $t8, 0x3($s1)
.L268:
/* 0268 */ sb     $t1, 0x3($s1)
.L26C:
/* 026C */ lbu    $t2, 0x3($s1)
.L270:
/* 0270 */ addiu  $t4, $zero, -0x1
/* 0274 */ andi   $t3, $t2, 0x2
/* 0278 */ beqz   $t3, .L330
/* 027C */ nop
/* 0280 */ mtc1   $at, $f4
/* 0284 */ lw     $s2, GOT_bss($gp)
/* 0288 */ lui    $at, 0x4180
/* 028C */ lw     $s3, GOT_gDLL_partfx($gp)
/* 0290 */ mtc1   $at, $f6
/* 0294 */ lui    $at, 0xC29E
/* 0298 */ mtc1   $at, $f8
/* 029C */ addiu  $s2, $s2, %lo(bss_0)
/* 02A0 */ lw     $t5, 0x0($s3)
/* 02A4 */ sw     $t4, 0x10($sp)
/* 02A8 */ sw     $zero, 0x14($sp)
/* 02AC */ swc1   $f4, 0xC($s2)
/* 02B0 */ swc1   $f6, 0x10($s2)
/* 02B4 */ swc1   $f8, 0x14($s2)
/* 02B8 */ lw     $t6, 0x0($t5)
/* 02BC */ or     $a2, $s2, $zero
/* 02C0 */ or     $a0, $s4, $zero
/* 02C4 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 02C8 */ addiu  $a1, $zero, 0x133
/* 02CC */ addiu  $a3, $zero, 0x4
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lui    $at, 0xC30F
/* 02DC */ mtc1   $at, $f10
/* 02E0 */ lui    $at, 0x4180
/* 02E4 */ mtc1   $at, $f16
/* 02E8 */ lui    $at, 0xC29E
/* 02EC */ mtc1   $at, $f18
/* 02F0 */ lw     $t8, 0x0($s3)
/* 02F4 */ addiu  $t7, $zero, -0x1
/* 02F8 */ sw     $t7, 0x10($sp)
/* 02FC */ sw     $zero, 0x14($sp)
/* 0300 */ swc1   $f10, 0xC($s2)
/* 0304 */ swc1   $f16, 0x10($s2)
/* 0308 */ swc1   $f18, 0x14($s2)
/* 030C */ lw     $t1, 0x0($t8)
/* 0310 */ lw     $gp, 0x38($sp)
/* 0314 */ or     $a0, $s4, $zero
/* 0318 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 031C */ addiu  $a1, $zero, 0x133
/* 0320 */ or     $a2, $s2, $zero
/* 0324 */ jalr   $t9
/* 0328 */ addiu  $a3, $zero, 0x4
/* 032C */ lw     $gp, 0x38($sp)
.L330:
/* 0330 */ lw     $t9, GOT_objFindTexture($gp)
/* 0334 */ or     $a0, $s4, $zero
/* 0338 */ or     $a1, $zero, $zero
/* 033C */ jalr   $t9
/* 0340 */ or     $a2, $zero, $zero
/* 0344 */ lw     $gp, 0x38($sp)
/* 0348 */ addiu  $t2, $zero, 0x100
/* 034C */ sw     $t2, 0x0($v0)
/* 0350 */ lbu    $v1, 0x98($s0)
/* 0354 */ or     $a0, $zero, $zero
/* 0358 */ or     $s2, $s0, $zero
/* 035C */ blezl  $v1, .L450
/* 0360 */ or     $v0, $zero, $zero
/* 0364 */ lw     $s3, GOT_gDLL_amsfx($gp)
/* 0368 */ lbu    $t0, 0x8E($s2)
.L36C:
/* 036C */ addiu  $t3, $t0, -0x1
/* 0370 */ sltiu  $at, $t3, 0x7
/* 0374 */ beql   $at, $zero, .L43C
/* 0378 */ addu   $a0, $v1, $s0
/* 037C */ lw     $at, GOT_ro($gp)
/* 0380 */ sll    $t3, $t3, 2
/* 0384 */ addu   $at, $at, $t3
/* 0388 */ lw     $t3, %lo(jtbl_0)($at)
/* 038C */ addu   $t3, $t3, $gp
/* 0390 */ jr     $t3
/* 0394 */ nop
.L398:
/* 0398 */ lbu    $t6, 0x2($s1)
/* 039C */ addiu  $t4, $t0, 0x1F
/* 03A0 */ addiu  $t5, $zero, 0x1
/* 03A4 */ sllv   $v0, $t5, $t4
/* 03A8 */ xor    $t7, $t6, $v0
/* 03AC */ sb     $t7, 0x2($s1)
/* 03B0 */ lw     $t8, 0x0($s3)
/* 03B4 */ sw     $zero, 0x18($sp)
/* 03B8 */ sw     $zero, 0x14($sp)
/* 03BC */ sw     $zero, 0x10($sp)
/* 03C0 */ lw     $t1, 0x0($t8)
/* 03C4 */ or     $a0, $s4, $zero
/* 03C8 */ addiu  $a1, $zero, 0x509
/* 03CC */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 03D0 */ addiu  $a2, $zero, 0x7F
/* 03D4 */ or     $a3, $zero, $zero
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lbu    $v1, 0x98($s0)
/* 03E4 */ lw     $gp, 0x38($sp)
/* 03E8 */ b      .L43C
/* 03EC */ addu   $a0, $v1, $s0
.L3F0:
/* 03F0 */ lbu    $t2, 0x2($s1)
/* 03F4 */ xori   $t3, $t2, 0x70
/* 03F8 */ sb     $t3, 0x2($s1)
/* 03FC */ lbu    $v1, 0x98($s0)
/* 0400 */ b      .L43C
/* 0404 */ addu   $a0, $v1, $s0
.L408:
/* 0408 */ lbu    $t5, 0x3($s1)
/* 040C */ xori   $t4, $t5, 0x8
/* 0410 */ sb     $t4, 0x3($s1)
/* 0414 */ lbu    $v1, 0x98($s0)
/* 0418 */ b      .L43C
/* 041C */ addu   $a0, $v1, $s0
.L420:
/* 0420 */ lbu    $t6, 0x3($s1)
/* 0424 */ xori   $t7, $t6, 0x4
/* 0428 */ sb     $t7, 0x3($s1)
/* 042C */ lbu    $v1, 0x98($s0)
/* 0430 */ b      .L43C
/* 0434 */ addu   $a0, $v1, $s0
/* 0438 */ addu   $a0, $v1, $s0
.L43C:
/* 043C */ addiu  $s2, $s2, 0x1
/* 0440 */ sltu   $at, $s2, $a0
/* 0444 */ bnel   $at, $zero, .L36C
/* 0448 */ lbu    $t0, 0x8E($s2)
/* 044C */ or     $v0, $zero, $zero
.L450:
/* 0450 */ lw     $ra, 0x3C($sp)
/* 0454 */ lw     $s0, 0x24($sp)
/* 0458 */ lw     $s1, 0x28($sp)
/* 045C */ lw     $s2, 0x2C($sp)
/* 0460 */ lw     $s3, 0x30($sp)
/* 0464 */ lw     $s4, 0x34($sp)
/* 0468 */ jr     $ra
/* 046C */ addiu  $sp, $sp, 0x40

# Tests bit n of the thruster bits.
# export 7
glabel IMAnimSpaceCraf_isThrusterOn
/* 0470 */ lw     $v0, 0xB8($a0)
/* 0474 */ addiu  $t7, $zero, 0x1
/* 0478 */ sllv   $t8, $t7, $a1
/* 047C */ lbu    $t6, 0x2($v0)
/* 0480 */ or     $v1, $zero, $zero
/* 0484 */ and    $t9, $t6, $t8
/* 0488 */ beqz   $t9, .L498
/* 048C */ nop
/* 0490 */ b      .L498
/* 0494 */ addiu  $v1, $zero, 0x1
.L498:
/* 0498 */ or     $v0, $v1, $zero
/* 049C */ jr     $ra
/* 04A0 */ nop

# Flag 4 of the state; toggled by a sequence event.
# export 8
glabel IMAnimSpaceCraf_getFlag4
/* 04A4 */ lw     $v1, 0xB8($a0)
/* 04A8 */ lbu    $v0, 0x3($v1)
/* 04AC */ andi   $t6, $v0, 0x4
/* 04B0 */ or     $v0, $t6, $zero
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# Sets the grey colour of texture n + 2 from a number 0 to 1 (at least 1).
# export 9
glabel IMAnimSpaceCraf_setThrusterBrightness
/* 04BC */ lui    $gp, 0x0
/* 04C0 */ ori    $gp, $gp, 0x0
/* 04C4 */ nop
/* 04C8 */ addiu  $sp, $sp, -0x20
/* 04CC */ lui    $at, 0x3F80
/* 04D0 */ mtc1   $at, $f0
/* 04D4 */ mtc1   $a2, $f12
/* 04D8 */ sw     $ra, 0x1C($sp)
/* 04DC */ sw     $gp, 0x18($sp)
/* 04E0 */ or     $a3, $a1, $zero
/* 04E4 */ lui    $at, 0x437F
/* 04E8 */ mtc1   $at, $f4
/* 04EC */ nop
/* 04F0 */ mul.s  $f12, $f12, $f4
/* 04F4 */ c.lt.s $f12, $f0
/* 04F8 */ nop
/* 04FC */ bc1f   .L508
/* 0500 */ nop
/* 0504 */ mov.s  $f12, $f0
.L508:
/* 0508 */ lw     $t9, GOT_objFindTexture($gp)
/* 050C */ addiu  $a1, $a3, 0x2
/* 0510 */ or     $a2, $zero, $zero
/* 0514 */ jalr   $t9
/* 0518 */ swc1   $f12, 0x28($sp)
/* 051C */ cfc1   $t6, $31
/* 0520 */ addiu  $v1, $zero, 0x1
/* 0524 */ ctc1   $v1, $31
/* 0528 */ lwc1   $f12, 0x28($sp)
/* 052C */ lw     $gp, 0x18($sp)
/* 0530 */ lui    $at, 0x4F00
/* 0534 */ cvt.w.s $f6, $f12
/* 0538 */ addiu  $a0, $zero, 0x1
/* 053C */ cfc1   $v1, $31
/* 0540 */ nop
/* 0544 */ andi   $v1, $v1, 0x78
/* 0548 */ beql   $v1, $zero, .L598
/* 054C */ mfc1   $v1, $f6
/* 0550 */ mtc1   $at, $f6
/* 0554 */ addiu  $v1, $zero, 0x1
/* 0558 */ sub.s  $f6, $f12, $f6
/* 055C */ ctc1   $v1, $31
/* 0560 */ nop
/* 0564 */ cvt.w.s $f6, $f6
/* 0568 */ cfc1   $v1, $31
/* 056C */ nop
/* 0570 */ andi   $v1, $v1, 0x78
/* 0574 */ bnez   $v1, .L58C
/* 0578 */ nop
/* 057C */ mfc1   $v1, $f6
/* 0580 */ lui    $at, 0x8000
/* 0584 */ b      .L5A4
/* 0588 */ or     $v1, $v1, $at
.L58C:
/* 058C */ b      .L5A4
/* 0590 */ addiu  $v1, $zero, -0x1
/* 0594 */ mfc1   $v1, $f6
.L598:
/* 0598 */ nop
/* 059C */ bltz   $v1, .L58C
/* 05A0 */ nop
.L5A4:
/* 05A4 */ ctc1   $t6, $31
/* 05A8 */ andi   $t7, $v1, 0xFF
/* 05AC */ bgtz   $t7, .L5B8
/* 05B0 */ sb     $v1, 0xC($v0)
/* 05B4 */ sb     $a0, 0xC($v0)
.L5B8:
/* 05B8 */ andi   $t8, $v1, 0xFF
/* 05BC */ addiu  $a0, $zero, 0x1
/* 05C0 */ bgtz   $t8, .L5CC
/* 05C4 */ sb     $v1, 0xD($v0)
/* 05C8 */ sb     $a0, 0xD($v0)
.L5CC:
/* 05CC */ andi   $t9, $v1, 0xFF
/* 05D0 */ bgtz   $t9, .L5DC
/* 05D4 */ sb     $v1, 0xE($v0)
/* 05D8 */ sb     $a0, 0xE($v0)
.L5DC:
/* 05DC */ lw     $ra, 0x1C($sp)
/* 05E0 */ addiu  $sp, $sp, 0x20
/* 05E4 */ jr     $ra
/* 05E8 */ nop
/* 05EC */ nop

dll_rodata
jtbl_0:
    .gpword .L398
    .gpword .L398
    .gpword .L398
    .gpword .L398
    .gpword .L3F0
    .gpword .L408
    .gpword .L420
    .word 0x00000000

dll_bss
bss_0: .space 0x20
