# DLL 411 (id 0x80CA): GPSharpClaw (objects: GPSharpClaw, IMSnowClaw, IMSnowClaw2)
# text 0xBD0, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   GPSharpClaw_ctor
dll_dtor   GPSharpClaw_dtor
dll_export GPSharpClaw_setup  # 0
dll_export GPSharpClaw_control  # 1
dll_export GPSharpClaw_update  # 2
dll_export GPSharpClaw_print  # 3
dll_export GPSharpClaw_free  # 4
dll_export GPSharpClaw_getModelFlags  # 5
dll_export GPSharpClaw_getStateSize  # 6
dll_header_end

dll_got
got_import objGetGroup, 0x10
got_import bitTableGet, 0x14
got_import objGetPlayer, 0x18
got_import vec3fDistance, 0x1C
got_import objCalcOpacity, 0x20
got_import objDrawModel, 0x24
got_import objGetAttachPoint, 0x28
got_import objFreeObject, 0x2C
got_import objSetAnim, 0x30
got_import objSetBlendAnim, 0x34
got_import D_8008C950, 0x38
got_import objAdvanceAnim, 0x3C
got_import objNewPlacement, 0x40
got_import objSetupObject, 0x44
dll_gp_relocs
    .word GPSharpClaw_setup
    .word GPSharpClaw_control
    .word GPSharpClaw_update
    .word GPSharpClaw_print
    .word GPSharpClaw_free
    .word GPSharpClaw_seqCallback
    .word GPSharpClaw_sitOnBike
    .word GPSharpClaw_animateRide
    .word GPSharpClaw_updateHeldObject
dll_data_relocs
dll_got_end

dll_text

glabel GPSharpClaw_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel GPSharpClaw_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel GPSharpClaw_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t6, GOT_text($gp)
/* 002C */ lw     $v0, 0x64($a0)
/* 0030 */ addiu  $t6, $t6, %lo(GPSharpClaw_seqCallback)
/* 0034 */ beqz   $v0, .L60
/* 0038 */ sw     $t6, 0xBC($a0)
/* 003C */ lw     $t7, 0x30($v0)
/* 0040 */ addiu  $t9, $zero, 0x64
/* 0044 */ addiu  $t1, $zero, 0x96
/* 0048 */ ori    $t8, $t7, 0x4000
/* 004C */ sw     $t8, 0x30($v0)
/* 0050 */ lw     $t0, 0x64($a0)
/* 0054 */ sb     $t9, 0x3A($t0)
/* 0058 */ lw     $t2, 0x64($a0)
/* 005C */ sb     $t1, 0x3B($t2)
.L60:
/* 0060 */ lw     $v0, 0xB8($a0)
/* 0064 */ addiu  $t4, $zero, 0xFF
/* 0068 */ sw     $zero, 0x0($v0)
/* 006C */ lb     $t3, 0x27($a1)
/* 0070 */ sb     $t4, 0x20($v0)
/* 0074 */ sb     $t3, 0x21($v0)
/* 0078 */ jr     $ra
/* 007C */ nop

# export 1
glabel GPSharpClaw_control
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ addiu  $sp, $sp, -0x48
/* 0090 */ sw     $ra, 0x1C($sp)
/* 0094 */ sw     $gp, 0x18($sp)
/* 0098 */ sw     $s0, 0x14($sp)
/* 009C */ lw     $t9, GOT_text($gp)
/* 00A0 */ lw     $s0, 0xB8($a0)
/* 00A4 */ sw     $a0, 0x48($sp)
/* 00A8 */ addiu  $t9, $t9, %lo(GPSharpClaw_updateHeldObject)
/* 00AC */ jalr   $t9
/* 00B0 */ or     $a1, $s0, $zero
/* 00B4 */ lw     $t6, 0x0($s0)
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ bnel   $t6, $zero, .L144
/* 00C0 */ lw     $t3, 0x48($sp)
/* 00C4 */ lw     $t9, GOT_objGetGroup($gp)
/* 00C8 */ addiu  $a0, $zero, 0xB
/* 00CC */ addiu  $a1, $sp, 0x38
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $t7, 0x48($sp)
/* 00DC */ addiu  $at, $zero, 0x16D
/* 00E0 */ lw     $gp, 0x18($sp)
/* 00E4 */ lh     $v1, 0x46($t7)
/* 00E8 */ lw     $t8, 0x38($sp)
/* 00EC */ beq    $v1, $at, .LFC
/* 00F0 */ addiu  $at, $zero, 0x170
/* 00F4 */ beq    $v1, $at, .L104
/* 00F8 */ addiu  $a1, $zero, 0x16F
.LFC:
/* 00FC */ b      .L104
/* 0100 */ addiu  $a1, $zero, 0x16C
.L104:
/* 0104 */ blez   $t8, .L140
/* 0108 */ or     $v1, $zero, $zero
/* 010C */ sll    $t9, $v1, 2
.L110:
/* 0110 */ addu   $t0, $v0, $t9
/* 0114 */ lw     $a0, 0x0($t0)
/* 0118 */ lh     $t1, 0x46($a0)
/* 011C */ bnel   $a1, $t1, .L130
/* 0120 */ lw     $t2, 0x38($sp)
/* 0124 */ sw     $a0, 0x0($s0)
/* 0128 */ lw     $v1, 0x38($sp)
/* 012C */ lw     $t2, 0x38($sp)
.L130:
/* 0130 */ addiu  $v1, $v1, 0x1
/* 0134 */ slt    $at, $v1, $t2
/* 0138 */ bnel   $at, $zero, .L110
/* 013C */ sll    $t9, $v1, 2
.L140:
/* 0140 */ lw     $t3, 0x48($sp)
.L144:
/* 0144 */ addiu  $at, $zero, 0x373
/* 0148 */ lh     $t4, 0x46($t3)
/* 014C */ beq    $t4, $at, .L16C
/* 0150 */ nop
/* 0154 */ lw     $t9, GOT_bitTableGet($gp)
/* 0158 */ addiu  $a0, $zero, 0x3A2
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ beqz   $v0, .L2FC
/* 0168 */ lw     $gp, 0x18($sp)
.L16C:
/* 016C */ lw     $t9, GOT_text($gp)
/* 0170 */ lw     $a0, 0x48($sp)
/* 0174 */ lw     $a1, 0x0($s0)
/* 0178 */ addiu  $t9, $t9, %lo(GPSharpClaw_animateRide)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $t5, 0x0($s0)
/* 0188 */ lw     $gp, 0x18($sp)
/* 018C */ addiu  $t1, $zero, 0xFF
/* 0190 */ beql   $t5, $zero, .L2DC
/* 0194 */ sb     $t1, 0x20($s0)
/* 0198 */ lw     $t9, GOT_objGetPlayer($gp)
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x18($sp)
/* 01A8 */ lw     $a0, 0x0($s0)
/* 01AC */ addiu  $a1, $v0, 0x18
/* 01B0 */ lw     $t9, GOT_vec3fDistance($gp)
/* 01B4 */ addiu  $a0, $a0, 0x18
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lui    $at, 0x4416
/* 01C4 */ mtc1   $at, $f4
/* 01C8 */ lui    $at, 0x4248
/* 01CC */ mtc1   $at, $f8
/* 01D0 */ sub.s  $f6, $f0, $f4
/* 01D4 */ mtc1   $zero, $f14
/* 01D8 */ lw     $gp, 0x18($sp)
/* 01DC */ lui    $at, 0x3F80
/* 01E0 */ div.s  $f12, $f6, $f8
/* 01E4 */ c.lt.s $f12, $f14
/* 01E8 */ mov.s  $f2, $f12
/* 01EC */ bc1fl  .L208
/* 01F0 */ mtc1   $at, $f0
/* 01F4 */ lui    $at, 0x3F80
/* 01F8 */ mtc1   $at, $f0
/* 01FC */ b      .L220
/* 0200 */ mov.s  $f2, $f14
/* 0204 */ mtc1   $at, $f0
.L208:
/* 0208 */ nop
/* 020C */ c.lt.s $f0, $f12
/* 0210 */ nop
/* 0214 */ bc1fl  .L224
/* 0218 */ sub.s  $f2, $f0, $f2
/* 021C */ mov.s  $f2, $f0
.L220:
/* 0220 */ sub.s  $f2, $f0, $f2
.L224:
/* 0224 */ lui    $at, 0x437F
/* 0228 */ mtc1   $at, $f10
/* 022C */ addiu  $t7, $zero, 0x1
/* 0230 */ lui    $at, 0x4F00
/* 0234 */ mul.s  $f16, $f2, $f10
/* 0238 */ cfc1   $t6, $31
/* 023C */ ctc1   $t7, $31
/* 0240 */ nop
/* 0244 */ cvt.w.s $f18, $f16
/* 0248 */ cfc1   $t7, $31
/* 024C */ nop
/* 0250 */ andi   $t7, $t7, 0x78
/* 0254 */ beql   $t7, $zero, .L2A4
/* 0258 */ mfc1   $t7, $f18
/* 025C */ mtc1   $at, $f18
/* 0260 */ addiu  $t7, $zero, 0x1
/* 0264 */ sub.s  $f18, $f16, $f18
/* 0268 */ ctc1   $t7, $31
/* 026C */ nop
/* 0270 */ cvt.w.s $f18, $f18
/* 0274 */ cfc1   $t7, $31
/* 0278 */ nop
/* 027C */ andi   $t7, $t7, 0x78
/* 0280 */ bnez   $t7, .L298
/* 0284 */ nop
/* 0288 */ mfc1   $t7, $f18
/* 028C */ lui    $at, 0x8000
/* 0290 */ b      .L2B0
/* 0294 */ or     $t7, $t7, $at
.L298:
/* 0298 */ b      .L2B0
/* 029C */ addiu  $t7, $zero, -0x1
/* 02A0 */ mfc1   $t7, $f18
.L2A4:
/* 02A4 */ nop
/* 02A8 */ bltz   $t7, .L298
/* 02AC */ nop
.L2B0:
/* 02B0 */ sb     $t7, 0x20($s0)
/* 02B4 */ lw     $t8, 0x48($sp)
/* 02B8 */ ctc1   $t6, $31
/* 02BC */ lw     $v0, 0x64($t8)
/* 02C0 */ beql   $v0, $zero, .L300
/* 02C4 */ lw     $ra, 0x1C($sp)
/* 02C8 */ lw     $t9, 0x30($v0)
/* 02CC */ ori    $t0, $t9, 0x1000
/* 02D0 */ b      .L2FC
/* 02D4 */ sw     $t0, 0x30($v0)
/* 02D8 */ sb     $t1, 0x20($s0)
.L2DC:
/* 02DC */ lw     $t2, 0x48($sp)
/* 02E0 */ lw     $v0, 0x64($t2)
/* 02E4 */ beql   $v0, $zero, .L300
/* 02E8 */ lw     $ra, 0x1C($sp)
/* 02EC */ lw     $t3, 0x30($v0)
/* 02F0 */ addiu  $at, $zero, -0x1001
/* 02F4 */ and    $t4, $t3, $at
/* 02F8 */ sw     $t4, 0x30($v0)
.L2FC:
/* 02FC */ lw     $ra, 0x1C($sp)
.L300:
/* 0300 */ lw     $s0, 0x14($sp)
/* 0304 */ addiu  $sp, $sp, 0x48
/* 0308 */ jr     $ra
/* 030C */ nop

# export 2
glabel GPSharpClaw_update
/* 0310 */ lui    $gp, 0x0
/* 0314 */ ori    $gp, $gp, 0x0
/* 0318 */ nop
/* 031C */ addiu  $sp, $sp, -0x40
/* 0320 */ sw     $ra, 0x34($sp)
/* 0324 */ sw     $gp, 0x30($sp)
/* 0328 */ sw     $a0, 0x40($sp)
/* 032C */ lw     $t6, 0x40($sp)
/* 0330 */ lw     $v1, 0xB8($t6)
/* 0334 */ lw     $a1, 0x0($v1)
/* 0338 */ beql   $a1, $zero, .L3A4
/* 033C */ lw     $ra, 0x34($sp)
/* 0340 */ sw     $v1, 0x3C($sp)
/* 0344 */ lw     $t7, 0x68($a1)
/* 0348 */ or     $a0, $a1, $zero
/* 034C */ lw     $t8, 0x0($t7)
/* 0350 */ lw     $t9, 0x38($t8)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ addiu  $at, $zero, 0x2
/* 0360 */ lw     $gp, 0x30($sp)
/* 0364 */ bne    $v0, $at, .L3A0
/* 0368 */ lw     $v1, 0x3C($sp)
/* 036C */ lw     $t9, GOT_text($gp)
/* 0370 */ lw     $a1, 0x0($v1)
/* 0374 */ sw     $zero, 0x20($sp)
/* 0378 */ addiu  $t9, $t9, %lo(GPSharpClaw_sitOnBike)
/* 037C */ sw     $zero, 0x1C($sp)
/* 0380 */ sw     $zero, 0x18($sp)
/* 0384 */ sw     $zero, 0x14($sp)
/* 0388 */ sw     $zero, 0x10($sp)
/* 038C */ lw     $a0, 0x40($sp)
/* 0390 */ or     $a2, $zero, $zero
/* 0394 */ jalr   $t9
/* 0398 */ or     $a3, $zero, $zero
/* 039C */ lw     $gp, 0x30($sp)
.L3A0:
/* 03A0 */ lw     $ra, 0x34($sp)
.L3A4:
/* 03A4 */ addiu  $sp, $sp, 0x40
/* 03A8 */ jr     $ra
/* 03AC */ nop

# export 3
glabel GPSharpClaw_print
/* 03B0 */ lui    $gp, 0x0
/* 03B4 */ ori    $gp, $gp, 0x0
/* 03B8 */ nop
/* 03BC */ addiu  $sp, $sp, -0x48
/* 03C0 */ sw     $s0, 0x2C($sp)
/* 03C4 */ or     $s0, $a0, $zero
/* 03C8 */ sw     $ra, 0x34($sp)
/* 03CC */ sw     $gp, 0x30($sp)
/* 03D0 */ sw     $a1, 0x4C($sp)
/* 03D4 */ sw     $a2, 0x50($sp)
/* 03D8 */ sw     $a3, 0x54($sp)
/* 03DC */ lh     $t6, 0x46($s0)
/* 03E0 */ addiu  $at, $zero, 0x373
/* 03E4 */ or     $a0, $s0, $zero
/* 03E8 */ beq    $t6, $at, .L59C
/* 03EC */ lw     $a1, 0x4C($sp)
/* 03F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 03F4 */ addiu  $a0, $zero, 0x6E
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ beqz   $v0, .L420
/* 0404 */ lw     $gp, 0x30($sp)
/* 0408 */ lw     $t9, GOT_bitTableGet($gp)
/* 040C */ addiu  $a0, $zero, 0x382
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ beqz   $v0, .L5C4
/* 041C */ lw     $gp, 0x30($sp)
.L420:
/* 0420 */ lw     $v1, 0xB8($s0)
/* 0424 */ or     $t0, $zero, $zero
/* 0428 */ lw     $a1, 0x0($v1)
/* 042C */ beqz   $a1, .L474
/* 0430 */ nop
/* 0434 */ sw     $v1, 0x44($sp)
/* 0438 */ sw     $a1, 0x40($sp)
/* 043C */ sw     $zero, 0x3C($sp)
/* 0440 */ lw     $t7, 0x68($a1)
/* 0444 */ or     $a0, $a1, $zero
/* 0448 */ lw     $t8, 0x0($t7)
/* 044C */ lw     $t9, 0x38($t8)
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ addiu  $at, $zero, 0x2
/* 045C */ lw     $gp, 0x30($sp)
/* 0460 */ lw     $v1, 0x44($sp)
/* 0464 */ lw     $a1, 0x40($sp)
/* 0468 */ bne    $v0, $at, .L474
/* 046C */ lw     $t0, 0x3C($sp)
/* 0470 */ addiu  $t0, $zero, 0x1
.L474:
/* 0474 */ beql   $t0, $zero, .L500
/* 0478 */ lh     $t7, 0x6($s0)
/* 047C */ lh     $t1, 0x6($s0)
/* 0480 */ or     $a0, $a1, $zero
/* 0484 */ ori    $t2, $t1, 0x8
/* 0488 */ sh     $t2, 0x6($s0)
/* 048C */ lw     $t9, GOT_objCalcOpacity($gp)
/* 0490 */ sw     $t0, 0x3C($sp)
/* 0494 */ sw     $a1, 0x40($sp)
/* 0498 */ jalr   $t9
/* 049C */ sw     $v1, 0x44($sp)
/* 04A0 */ lw     $gp, 0x30($sp)
/* 04A4 */ lw     $t3, 0x54($sp)
/* 04A8 */ lw     $t4, 0x58($sp)
/* 04AC */ lw     $v1, 0x44($sp)
/* 04B0 */ lw     $t9, GOT_text($gp)
/* 04B4 */ sb     $v0, 0x5F($sp)
/* 04B8 */ sw     $v0, 0x18($sp)
/* 04BC */ sw     $t3, 0x10($sp)
/* 04C0 */ sw     $t4, 0x14($sp)
/* 04C4 */ lbu    $t5, 0x20($v1)
/* 04C8 */ addiu  $t6, $zero, 0x1
/* 04CC */ addiu  $t9, $t9, %lo(GPSharpClaw_sitOnBike)
/* 04D0 */ lw     $a1, 0x40($sp)
/* 04D4 */ sw     $t6, 0x20($sp)
/* 04D8 */ or     $a0, $s0, $zero
/* 04DC */ lw     $a2, 0x4C($sp)
/* 04E0 */ lw     $a3, 0x50($sp)
/* 04E4 */ jalr   $t9
/* 04E8 */ sw     $t5, 0x1C($sp)
/* 04EC */ lw     $gp, 0x30($sp)
/* 04F0 */ lw     $v1, 0x44($sp)
/* 04F4 */ b      .L508
/* 04F8 */ lw     $t0, 0x3C($sp)
/* 04FC */ lh     $t7, 0x6($s0)
.L500:
/* 0500 */ andi   $t8, $t7, 0xFFF7
/* 0504 */ sh     $t8, 0x6($s0)
.L508:
/* 0508 */ lb     $t9, 0x5F($sp)
/* 050C */ beql   $t9, $zero, .L5C8
/* 0510 */ lw     $ra, 0x34($sp)
/* 0514 */ lbu    $v0, 0x20($v1)
/* 0518 */ or     $a0, $s0, $zero
/* 051C */ lui    $at, 0x3F80
/* 0520 */ blezl  $v0, .L5C8
/* 0524 */ lw     $ra, 0x34($sp)
/* 0528 */ lbu    $t1, 0x37($s0)
/* 052C */ mtc1   $at, $f4
/* 0530 */ beqz   $t0, .L53C
/* 0534 */ sw     $t1, 0x38($sp)
/* 0538 */ sb     $v0, 0x37($s0)
.L53C:
/* 053C */ lw     $t9, GOT_objDrawModel($gp)
/* 0540 */ lw     $t2, 0x58($sp)
/* 0544 */ lw     $a1, 0x4C($sp)
/* 0548 */ lw     $a2, 0x50($sp)
/* 054C */ lw     $a3, 0x54($sp)
/* 0550 */ swc1   $f4, 0x14($sp)
/* 0554 */ sw     $v1, 0x44($sp)
/* 0558 */ jalr   $t9
/* 055C */ sw     $t2, 0x10($sp)
/* 0560 */ lw     $gp, 0x30($sp)
/* 0564 */ lw     $v1, 0x44($sp)
/* 0568 */ or     $a0, $s0, $zero
/* 056C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0570 */ addiu  $t3, $v1, 0x1C
/* 0574 */ sw     $t3, 0x10($sp)
/* 0578 */ addiu  $a1, $zero, 0x1
/* 057C */ sw     $zero, 0x14($sp)
/* 0580 */ addiu  $a2, $v1, 0x14
/* 0584 */ jalr   $t9
/* 0588 */ addiu  $a3, $v1, 0x18
/* 058C */ lw     $t4, 0x38($sp)
/* 0590 */ lw     $gp, 0x30($sp)
/* 0594 */ b      .L5C4
/* 0598 */ sb     $t4, 0x37($s0)
.L59C:
/* 059C */ lw     $t9, GOT_objDrawModel($gp)
/* 05A0 */ lui    $at, 0x3F80
/* 05A4 */ mtc1   $at, $f6
/* 05A8 */ lw     $t5, 0x58($sp)
/* 05AC */ lw     $a2, 0x50($sp)
/* 05B0 */ lw     $a3, 0x54($sp)
/* 05B4 */ sw     $t5, 0x10($sp)
/* 05B8 */ jalr   $t9
/* 05BC */ swc1   $f6, 0x14($sp)
/* 05C0 */ lw     $gp, 0x30($sp)
.L5C4:
/* 05C4 */ lw     $ra, 0x34($sp)
.L5C8:
/* 05C8 */ lw     $s0, 0x2C($sp)
/* 05CC */ addiu  $sp, $sp, 0x48
/* 05D0 */ jr     $ra
/* 05D4 */ nop

# export 4
glabel GPSharpClaw_free
/* 05D8 */ lui    $gp, 0x0
/* 05DC */ ori    $gp, $gp, 0x0
/* 05E0 */ nop
/* 05E4 */ addiu  $sp, $sp, -0x20
/* 05E8 */ sw     $ra, 0x1C($sp)
/* 05EC */ sw     $gp, 0x18($sp)
/* 05F0 */ sw     $a1, 0x24($sp)
/* 05F4 */ lw     $a1, 0xC8($a0)
/* 05F8 */ beql   $a1, $zero, .L618
/* 05FC */ lw     $ra, 0x1C($sp)
/* 0600 */ lw     $t9, GOT_objFreeObject($gp)
/* 0604 */ or     $a0, $a1, $zero
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ lw     $gp, 0x18($sp)
/* 0614 */ lw     $ra, 0x1C($sp)
.L618:
/* 0618 */ addiu  $sp, $sp, 0x20
/* 061C */ jr     $ra
/* 0620 */ nop

# export 5
glabel GPSharpClaw_getModelFlags
/* 0624 */ sw     $a0, 0x0($sp)
/* 0628 */ addiu  $v0, $zero, 0x3
/* 062C */ jr     $ra
/* 0630 */ nop

# export 6
glabel GPSharpClaw_getStateSize
/* 0634 */ sw     $a0, 0x0($sp)
/* 0638 */ sw     $a1, 0x4($sp)
/* 063C */ addiu  $v0, $zero, 0x24
/* 0640 */ jr     $ra
/* 0644 */ nop

# Sequence commands: 2 = sit on the bike, 1 = get off, 3 = drop the held object.
glabel GPSharpClaw_seqCallback
/* 0648 */ lui    $gp, 0x0
/* 064C */ ori    $gp, $gp, 0x0
/* 0650 */ nop
/* 0654 */ addiu  $sp, $sp, -0x30
/* 0658 */ sw     $s1, 0x1C($sp)
/* 065C */ or     $s1, $a2, $zero
/* 0660 */ sw     $ra, 0x24($sp)
/* 0664 */ sw     $gp, 0x20($sp)
/* 0668 */ sw     $s0, 0x18($sp)
/* 066C */ sw     $a1, 0x34($sp)
/* 0670 */ sw     $a3, 0x3C($sp)
/* 0674 */ lw     $a3, 0xB8($a0)
/* 0678 */ addiu  $t6, $zero, 0xFF
/* 067C */ addiu  $at, $zero, 0x3
/* 0680 */ sb     $t6, 0x20($a3)
/* 0684 */ lbu    $t7, 0x8D($s1)
/* 0688 */ addiu  $t8, $zero, -0x1
/* 068C */ lw     $s0, 0x0($a3)
/* 0690 */ bne    $t7, $at, .L6A0
/* 0694 */ nop
/* 0698 */ sb     $t8, 0x21($a3)
/* 069C */ sb     $zero, 0x8D($s1)
.L6A0:
/* 06A0 */ lw     $t9, GOT_text($gp)
/* 06A4 */ or     $a1, $a3, $zero
/* 06A8 */ sw     $a0, 0x30($sp)
/* 06AC */ addiu  $t9, $t9, %lo(GPSharpClaw_updateHeldObject)
/* 06B0 */ jalr   $t9
/* 06B4 */ sw     $a3, 0x28($sp)
/* 06B8 */ lh     $t9, 0x7C($s1)
/* 06BC */ lw     $gp, 0x20($sp)
/* 06C0 */ lw     $a3, 0x28($sp)
/* 06C4 */ beqz   $s0, .L76C
/* 06C8 */ sh     $t9, 0x7A($s1)
/* 06CC */ lbu    $t0, 0x8D($s1)
/* 06D0 */ addiu  $at, $zero, 0x2
/* 06D4 */ bne    $t0, $at, .L76C
/* 06D8 */ lui    $at, 0x3F80
/* 06DC */ mtc1   $at, $f4
/* 06E0 */ lwc1   $f6, 0x14($a3)
/* 06E4 */ lwc1   $f8, 0x18($a3)
/* 06E8 */ lwc1   $f10, 0x1C($a3)
/* 06EC */ swc1   $f4, 0x4($a3)
/* 06F0 */ swc1   $f6, 0x8($a3)
/* 06F4 */ swc1   $f8, 0xC($a3)
/* 06F8 */ swc1   $f10, 0x10($a3)
/* 06FC */ lw     $t1, 0x68($s0)
/* 0700 */ or     $a0, $s0, $zero
/* 0704 */ addiu  $a1, $zero, 0x2
/* 0708 */ lw     $t2, 0x0($t1)
/* 070C */ lw     $t9, 0x3C($t2)
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x20($sp)
/* 071C */ lw     $a0, 0x30($sp)
/* 0720 */ addiu  $a1, $zero, 0x1A
/* 0724 */ lw     $t9, GOT_objSetAnim($gp)
/* 0728 */ addiu  $a2, $zero, 0x0
/* 072C */ addiu  $a3, $zero, 0x1
/* 0730 */ jalr   $t9
/* 0734 */ nop
/* 0738 */ lw     $t3, 0x30($sp)
/* 073C */ lw     $gp, 0x20($sp)
/* 0740 */ lw     $v1, 0x64($t3)
/* 0744 */ beql   $v1, $zero, .L75C
/* 0748 */ lh     $t6, 0x7A($s1)
/* 074C */ lw     $t4, 0x30($v1)
/* 0750 */ ori    $t5, $t4, 0x1000
/* 0754 */ sw     $t5, 0x30($v1)
/* 0758 */ lh     $t6, 0x7A($s1)
.L75C:
/* 075C */ sb     $zero, 0x8D($s1)
/* 0760 */ andi   $t7, $t6, 0xFFFB
/* 0764 */ b      .L7A8
/* 0768 */ sh     $t7, 0x7A($s1)
.L76C:
/* 076C */ beqz   $s0, .L7A8
/* 0770 */ nop
/* 0774 */ lbu    $t8, 0x8D($s1)
/* 0778 */ addiu  $at, $zero, 0x1
/* 077C */ bne    $t8, $at, .L7A8
/* 0780 */ nop
/* 0784 */ lw     $t0, 0x68($s0)
/* 0788 */ or     $a0, $s0, $zero
/* 078C */ or     $a1, $zero, $zero
/* 0790 */ lw     $t1, 0x0($t0)
/* 0794 */ lw     $t9, 0x3C($t1)
/* 0798 */ jalr   $t9
/* 079C */ nop
/* 07A0 */ lw     $gp, 0x20($sp)
/* 07A4 */ sb     $zero, 0x8D($s1)
.L7A8:
/* 07A8 */ beql   $s0, $zero, .L7E4
/* 07AC */ or     $v0, $zero, $zero
/* 07B0 */ lw     $t2, 0x68($s0)
/* 07B4 */ or     $a0, $s0, $zero
/* 07B8 */ lw     $t3, 0x0($t2)
/* 07BC */ lw     $t9, 0x38($t3)
/* 07C0 */ jalr   $t9
/* 07C4 */ nop
/* 07C8 */ addiu  $at, $zero, 0x2
/* 07CC */ bne    $v0, $at, .L7E0
/* 07D0 */ lw     $gp, 0x20($sp)
/* 07D4 */ lh     $t4, 0x7A($s1)
/* 07D8 */ andi   $t5, $t4, 0xFFFC
/* 07DC */ sh     $t5, 0x7A($s1)
.L7E0:
/* 07E0 */ or     $v0, $zero, $zero
.L7E4:
/* 07E4 */ lw     $ra, 0x24($sp)
/* 07E8 */ lw     $s0, 0x18($sp)
/* 07EC */ lw     $s1, 0x1C($sp)
/* 07F0 */ jr     $ra
/* 07F4 */ addiu  $sp, $sp, 0x30

# Copies the bike's seat position and angles; also draws the bike if asked.
glabel GPSharpClaw_sitOnBike
/* 07F8 */ lui    $gp, 0x0
/* 07FC */ ori    $gp, $gp, 0x0
/* 0800 */ nop
/* 0804 */ addiu  $sp, $sp, -0x40
/* 0808 */ sw     $s1, 0x24($sp)
/* 080C */ sw     $s0, 0x20($sp)
/* 0810 */ or     $s0, $a0, $zero
/* 0814 */ or     $s1, $a1, $zero
/* 0818 */ sw     $ra, 0x2C($sp)
/* 081C */ sw     $gp, 0x28($sp)
/* 0820 */ sw     $a2, 0x48($sp)
/* 0824 */ sw     $a3, 0x4C($sp)
/* 0828 */ lw     $t6, 0x60($sp)
/* 082C */ lb     $t7, 0x5B($sp)
/* 0830 */ beql   $t6, $zero, .L898
/* 0834 */ lwc1   $f4, 0x18($s0)
/* 0838 */ beqz   $t7, .L894
/* 083C */ lw     $v0, 0x5C($sp)
/* 0840 */ blezl  $v0, .L898
/* 0844 */ lwc1   $f4, 0x18($s0)
/* 0848 */ lbu    $t8, 0x37($s1)
/* 084C */ addiu  $t0, $zero, -0x1
/* 0850 */ or     $a0, $s1, $zero
/* 0854 */ sw     $t8, 0x3C($sp)
/* 0858 */ sb     $v0, 0x37($s1)
/* 085C */ lw     $t9, 0x54($sp)
/* 0860 */ sw     $t0, 0x14($sp)
/* 0864 */ lw     $a3, 0x50($sp)
/* 0868 */ sw     $t9, 0x10($sp)
/* 086C */ lw     $t1, 0x68($s1)
/* 0870 */ lw     $a2, 0x4C($sp)
/* 0874 */ lw     $a1, 0x48($sp)
/* 0878 */ lw     $t2, 0x0($t1)
/* 087C */ lw     $t9, 0x10($t2)
/* 0880 */ jalr   $t9
/* 0884 */ nop
/* 0888 */ lw     $t3, 0x3C($sp)
/* 088C */ lw     $gp, 0x28($sp)
/* 0890 */ sb     $t3, 0x37($s1)
.L894:
/* 0894 */ lwc1   $f4, 0x18($s0)
.L898:
/* 0898 */ lwc1   $f6, 0x1C($s0)
/* 089C */ lwc1   $f8, 0x20($s0)
/* 08A0 */ lwc1   $f10, 0xC($s0)
/* 08A4 */ lwc1   $f16, 0x10($s0)
/* 08A8 */ lwc1   $f18, 0x14($s0)
/* 08AC */ swc1   $f4, 0x8C($s0)
/* 08B0 */ swc1   $f6, 0x90($s0)
/* 08B4 */ swc1   $f8, 0x94($s0)
/* 08B8 */ swc1   $f10, 0x80($s0)
/* 08BC */ swc1   $f16, 0x84($s0)
/* 08C0 */ swc1   $f18, 0x88($s0)
/* 08C4 */ lw     $t4, 0x68($s1)
/* 08C8 */ or     $a0, $s1, $zero
/* 08CC */ addiu  $a1, $sp, 0x38
/* 08D0 */ lw     $t5, 0x0($t4)
/* 08D4 */ addiu  $a2, $sp, 0x34
/* 08D8 */ addiu  $a3, $sp, 0x30
/* 08DC */ lw     $t9, 0x28($t5)
/* 08E0 */ jalr   $t9
/* 08E4 */ nop
/* 08E8 */ lwc1   $f4, 0x38($sp)
/* 08EC */ lw     $gp, 0x28($sp)
/* 08F0 */ swc1   $f4, 0xC($s0)
/* 08F4 */ lwc1   $f6, 0x34($sp)
/* 08F8 */ lwc1   $f10, 0xC($s0)
/* 08FC */ swc1   $f6, 0x10($s0)
/* 0900 */ lwc1   $f8, 0x30($sp)
/* 0904 */ lwc1   $f16, 0x10($s0)
/* 0908 */ swc1   $f8, 0x14($s0)
/* 090C */ lh     $t6, 0x0($s1)
/* 0910 */ lwc1   $f18, 0x14($s0)
/* 0914 */ sh     $t6, 0x0($s0)
/* 0918 */ lh     $t7, 0x2($s1)
/* 091C */ sh     $t7, 0x2($s0)
/* 0920 */ lh     $t8, 0x4($s1)
/* 0924 */ swc1   $f10, 0x18($s0)
/* 0928 */ swc1   $f16, 0x1C($s0)
/* 092C */ swc1   $f18, 0x20($s0)
/* 0930 */ sh     $t8, 0x4($s0)
/* 0934 */ lwc1   $f4, 0x24($s1)
/* 0938 */ swc1   $f4, 0x24($s0)
/* 093C */ lwc1   $f6, 0x28($s1)
/* 0940 */ swc1   $f6, 0x28($s0)
/* 0944 */ lwc1   $f8, 0x2C($s1)
/* 0948 */ swc1   $f8, 0x2C($s0)
/* 094C */ lw     $ra, 0x2C($sp)
/* 0950 */ lw     $s0, 0x20($sp)
/* 0954 */ lw     $s1, 0x24($sp)
/* 0958 */ jr     $ra
/* 095C */ addiu  $sp, $sp, 0x40

# Leaning left and right and animation speed from the bike.
glabel GPSharpClaw_animateRide
/* 0960 */ lui    $gp, 0x0
/* 0964 */ ori    $gp, $gp, 0x0
/* 0968 */ nop
/* 096C */ addiu  $sp, $sp, -0x38
/* 0970 */ sw     $s0, 0x14($sp)
/* 0974 */ or     $s0, $a0, $zero
/* 0978 */ sw     $ra, 0x1C($sp)
/* 097C */ sw     $gp, 0x18($sp)
/* 0980 */ sw     $a1, 0x3C($sp)
/* 0984 */ lh     $t6, 0xA0($s0)
/* 0988 */ addiu  $at, $zero, 0x1A
/* 098C */ or     $a0, $s0, $zero
/* 0990 */ beql   $t6, $at, .L9B4
/* 0994 */ lw     $a0, 0x3C($sp)
/* 0998 */ lw     $t9, GOT_objSetAnim($gp)
/* 099C */ addiu  $a1, $zero, 0x1A
/* 09A0 */ addiu  $a2, $zero, 0x0
/* 09A4 */ jalr   $t9
/* 09A8 */ or     $a3, $zero, $zero
/* 09AC */ lw     $gp, 0x18($sp)
/* 09B0 */ lw     $a0, 0x3C($sp)
.L9B4:
/* 09B4 */ addiu  $a1, $sp, 0x2C
/* 09B8 */ lw     $t8, 0x68($a0)
/* 09BC */ lw     $t9, 0x0($t8)
/* 09C0 */ lw     $t9, 0x44($t9)
/* 09C4 */ jalr   $t9
/* 09C8 */ nop
/* 09CC */ lw     $gp, 0x18($sp)
/* 09D0 */ lw     $a0, 0x3C($sp)
/* 09D4 */ addiu  $a1, $sp, 0x34
/* 09D8 */ lw     $at, GOT_ro($gp)
/* 09DC */ addiu  $a2, $sp, 0x24
/* 09E0 */ lwc1   $f4, %lo(ro_8)($at)
/* 09E4 */ lw     $at, GOT_ro($gp)
/* 09E8 */ mul.s  $f6, $f0, $f4
/* 09EC */ lwc1   $f8, %lo(ro_C)($at)
/* 09F0 */ add.s  $f10, $f6, $f8
/* 09F4 */ swc1   $f10, 0x2C($sp)
/* 09F8 */ lw     $t1, 0x68($a0)
/* 09FC */ lw     $t2, 0x0($t1)
/* 0A00 */ lw     $t9, 0x40($t2)
/* 0A04 */ jalr   $t9
/* 0A08 */ nop
/* 0A0C */ lw     $gp, 0x18($sp)
/* 0A10 */ lwc1   $f16, 0x34($sp)
/* 0A14 */ lw     $t4, 0x24($sp)
/* 0A18 */ lw     $at, GOT_ro($gp)
/* 0A1C */ lwc1   $f18, %lo(ro_10)($at)
/* 0A20 */ mul.s  $f4, $f16, $f18
/* 0A24 */ trunc.w.s $f6, $f4
/* 0A28 */ mfc1   $v0, $f6
/* 0A2C */ nop
/* 0A30 */ bgez   $v0, .LA3C
/* 0A34 */ or     $a2, $v0, $zero
/* 0A38 */ negu   $a2, $v0
.LA3C:
/* 0A3C */ beqz   $t4, .LA60
/* 0A40 */ nop
/* 0A44 */ lw     $t9, GOT_objSetBlendAnim($gp)
/* 0A48 */ or     $a0, $s0, $zero
/* 0A4C */ addiu  $a1, $zero, 0x1B
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ b      .LA78
/* 0A5C */ lw     $gp, 0x18($sp)
.LA60:
/* 0A60 */ lw     $t9, GOT_objSetBlendAnim($gp)
/* 0A64 */ or     $a0, $s0, $zero
/* 0A68 */ addiu  $a1, $zero, 0x1C
/* 0A6C */ jalr   $t9
/* 0A70 */ nop
/* 0A74 */ lw     $gp, 0x18($sp)
.LA78:
/* 0A78 */ lw     $t5, GOT_D_8008C950($gp)
/* 0A7C */ or     $a0, $s0, $zero
/* 0A80 */ lw     $a1, 0x2C($sp)
/* 0A84 */ lbu    $t5, 0x0($t5)
/* 0A88 */ lui    $at, 0x4F80
/* 0A8C */ mtc1   $t5, $f8
/* 0A90 */ bgez   $t5, .LAA4
/* 0A94 */ cvt.s.w $f8, $f8
/* 0A98 */ mtc1   $at, $f10
/* 0A9C */ nop
/* 0AA0 */ add.s  $f8, $f8, $f10
.LAA4:
/* 0AA4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0AA8 */ mfc1   $a2, $f8
/* 0AAC */ or     $a3, $zero, $zero
/* 0AB0 */ jalr   $t9
/* 0AB4 */ nop
/* 0AB8 */ lw     $gp, 0x18($sp)
/* 0ABC */ lw     $ra, 0x1C($sp)
/* 0AC0 */ lw     $s0, 0x14($sp)
/* 0AC4 */ addiu  $sp, $sp, 0x38
/* 0AC8 */ jr     $ra
/* 0ACC */ nop

# Replaces the attached object when its number changes.
glabel GPSharpClaw_updateHeldObject
/* 0AD0 */ lui    $gp, 0x0
/* 0AD4 */ ori    $gp, $gp, 0x0
/* 0AD8 */ nop
/* 0ADC */ addiu  $sp, $sp, -0x40
/* 0AE0 */ sw     $s0, 0x1C($sp)
/* 0AE4 */ or     $s0, $a1, $zero
/* 0AE8 */ sw     $ra, 0x24($sp)
/* 0AEC */ sw     $gp, 0x20($sp)
/* 0AF0 */ sw     $a0, 0x40($sp)
/* 0AF4 */ lw     $t7, GOT_data($gp)
/* 0AF8 */ addiu  $t6, $sp, 0x34
/* 0AFC */ addiu  $t7, $t7, %lo(data_0)
/* 0B00 */ lw     $at, 0x0($t7)
/* 0B04 */ lw     $t0, 0x4($t7)
/* 0B08 */ sw     $at, 0x0($t6)
/* 0B0C */ lhu    $at, 0x8($t7)
/* 0B10 */ sw     $t0, 0x4($t6)
/* 0B14 */ sh     $at, 0x8($t6)
/* 0B18 */ lb     $t1, 0x22($s0)
/* 0B1C */ lb     $v1, 0x21($s0)
/* 0B20 */ lw     $t2, 0x40($sp)
/* 0B24 */ beql   $t1, $v1, .LBB8
/* 0B28 */ lw     $ra, 0x24($sp)
/* 0B2C */ lw     $a0, 0xC8($t2)
/* 0B30 */ beqz   $a0, .LB54
/* 0B34 */ nop
/* 0B38 */ lw     $t9, GOT_objFreeObject($gp)
/* 0B3C */ jalr   $t9
/* 0B40 */ nop
/* 0B44 */ lw     $t3, 0x40($sp)
/* 0B48 */ lw     $gp, 0x20($sp)
/* 0B4C */ sw     $zero, 0xC8($t3)
/* 0B50 */ lb     $v1, 0x21($s0)
.LB54:
/* 0B54 */ blez   $v1, .LBB0
/* 0B58 */ sll    $t4, $v1, 1
/* 0B5C */ addiu  $t5, $sp, 0x34
/* 0B60 */ addu   $t9, $t4, $t5
/* 0B64 */ lh     $a1, -0x2($t9)
/* 0B68 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0B6C */ addiu  $a0, $zero, 0x18
/* 0B70 */ jalr   $t9
/* 0B74 */ nop
/* 0B78 */ lw     $gp, 0x20($sp)
/* 0B7C */ lw     $t8, 0x40($sp)
/* 0B80 */ or     $a0, $v0, $zero
/* 0B84 */ lw     $t9, GOT_objSetupObject($gp)
/* 0B88 */ lw     $t6, 0x30($t8)
/* 0B8C */ addiu  $a1, $zero, 0x4
/* 0B90 */ addiu  $a2, $zero, -0x1
/* 0B94 */ addiu  $a3, $zero, -0x1
/* 0B98 */ jalr   $t9
/* 0B9C */ sw     $t6, 0x10($sp)
/* 0BA0 */ lw     $t7, 0x40($sp)
/* 0BA4 */ lw     $gp, 0x20($sp)
/* 0BA8 */ sw     $v0, 0xC8($t7)
/* 0BAC */ lb     $v1, 0x21($s0)
.LBB0:
/* 0BB0 */ sb     $v1, 0x22($s0)
/* 0BB4 */ lw     $ra, 0x24($sp)
.LBB8:
/* 0BB8 */ lw     $s0, 0x1C($sp)
/* 0BBC */ addiu  $sp, $sp, 0x40
/* 0BC0 */ jr     $ra
/* 0BC4 */ nop
/* 0BC8 */ nop
/* 0BCC */ nop

dll_rodata
ro_0:
    .asciz "mount\n"
    .balign 4
ro_8:
    .word 0x3D4CCCCD  # 0.05f
ro_C:
    .word 0x3C23D70A  # 0.01f
ro_10:
    .word 0x447FC000  # 1023f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00230069
    .word 0x00330064
    .word 0x001D0000
    .word 0x00000000
