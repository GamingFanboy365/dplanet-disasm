# DLL 408 (id 0x80C7): IMIceMountain (objects: IMIceMountain)
# text 0xC90, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   IMIceMountain_ctor
dll_dtor   IMIceMountain_dtor
dll_export IMIceMountain_setup  # 0
dll_export IMIceMountain_control  # 1
dll_export IMIceMountain_update  # 2
dll_export IMIceMountain_print  # 3
dll_export IMIceMountain_free  # 4
dll_export IMIceMountain_getModelFlags  # 5
dll_export IMIceMountain_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import objGetPlayer, 0x14
got_import vec3fDistance, 0x18
got_import bitTableGet, 0x1C
got_import bitTableSet, 0x20
got_import viSetMinFrames, 0x24
got_import objDrawModel, 0x28
got_import gDLL_minic, 0x2C
got_import envFxActionStart, 0x30
got_import envLightFxStart, 0x34
got_import mapWarp, 0x38
got_import gDLL_hud, 0x3C
dll_gp_relocs
    .word IMIceMountain_setup
    .word IMIceMountain_control
    .word IMIceMountain_print
    .word IMIceMountain_seqCallback
    .word IMIceMountain_updateAct1
    .word IMIceMountain_updateRace
dll_data_relocs
dll_got_end

dll_text

glabel IMIceMountain_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel IMIceMountain_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel IMIceMountain_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t6, 0xB8($s0)
/* 0044 */ lw     $t7, GOT_text($gp)
/* 0048 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 004C */ sw     $t6, 0x24($sp)
/* 0050 */ addiu  $t7, $t7, %lo(IMIceMountain_seqCallback)
/* 0054 */ sw     $t7, 0xBC($s0)
/* 0058 */ lw     $t8, 0x0($t8)
/* 005C */ lb     $a0, 0xAC($s0)
/* 0060 */ addiu  $a1, $zero, 0x1
/* 0064 */ lw     $t9, 0x0($t8)
/* 0068 */ or     $a2, $zero, $zero
/* 006C */ lw     $t9, 0x50($t9)  # gDLL_gameplay[19]
/* 0070 */ jalr   $t9
/* 0074 */ nop
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ lb     $a0, 0xAC($s0)
/* 0080 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 0084 */ lw     $t0, 0x0($t0)
/* 0088 */ lw     $t1, 0x0($t0)
/* 008C */ lw     $t9, 0x40($t1)  # gDLL_gameplay[15]
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ addiu  $at, $zero, 0x1
/* 009C */ beq    $v0, $at, .LC8
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ addiu  $at, $zero, 0x2
/* 00A8 */ beq    $v0, $at, .L31C
/* 00AC */ addiu  $at, $zero, 0x3
/* 00B0 */ beq    $v0, $at, .L31C
/* 00B4 */ addiu  $at, $zero, 0x4
/* 00B8 */ beql   $v0, $at, .L320
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ b      .L320
/* 00C4 */ lw     $ra, 0x1C($sp)
.LC8:
/* 00C8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ beqz   $v0, .L118
/* 00D8 */ lw     $gp, 0x18($sp)
/* 00DC */ lw     $t9, GOT_vec3fDistance($gp)
/* 00E0 */ addiu  $a0, $v0, 0x18
/* 00E4 */ addiu  $a1, $s0, 0x18
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ lw     $t2, 0x24($sp)
/* 00F8 */ lw     $at, GOT_ro($gp)
/* 00FC */ lwc1   $f4, %lo(ro_0)($at)
/* 0100 */ c.lt.s $f0, $f4
/* 0104 */ nop
/* 0108 */ bc1f   .L118
/* 010C */ nop
/* 0110 */ b      .L31C
/* 0114 */ sb     $zero, 0x0($t2)
.L118:
/* 0118 */ lw     $t9, GOT_bitTableGet($gp)
/* 011C */ addiu  $a0, $zero, 0x72
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ beqz   $v0, .L1E0
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ lw     $t9, GOT_bitTableGet($gp)
/* 0134 */ addiu  $a0, $zero, 0x379
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ beqz   $v0, .L158
/* 0144 */ lw     $gp, 0x18($sp)
/* 0148 */ lw     $t4, 0x24($sp)
/* 014C */ addiu  $t3, $zero, 0x4
/* 0150 */ b      .L2A4
/* 0154 */ sb     $t3, 0x0($t4)
.L158:
/* 0158 */ lw     $t9, GOT_bitTableSet($gp)
/* 015C */ addiu  $a0, $zero, 0x72
/* 0160 */ or     $a1, $zero, $zero
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $gp, 0x18($sp)
/* 0170 */ addiu  $a0, $zero, 0x3A3
/* 0174 */ or     $a1, $zero, $zero
/* 0178 */ lw     $t9, GOT_bitTableSet($gp)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x18($sp)
/* 0188 */ addiu  $a0, $zero, 0x3A2
/* 018C */ or     $a1, $zero, $zero
/* 0190 */ lw     $t9, GOT_bitTableSet($gp)
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $gp, 0x18($sp)
/* 01A0 */ addiu  $a0, $zero, 0xCB
/* 01A4 */ or     $a1, $zero, $zero
/* 01A8 */ lw     $t9, GOT_bitTableSet($gp)
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x18($sp)
/* 01B8 */ addiu  $a0, $zero, 0x379
/* 01BC */ or     $a1, $zero, $zero
/* 01C0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $t6, 0x24($sp)
/* 01D0 */ lw     $gp, 0x18($sp)
/* 01D4 */ addiu  $t5, $zero, 0x2
/* 01D8 */ b      .L2A4
/* 01DC */ sb     $t5, 0x0($t6)
.L1E0:
/* 01E0 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 01E4 */ lb     $a0, 0xAC($s0)
/* 01E8 */ or     $a1, $zero, $zero
/* 01EC */ lw     $t7, 0x0($t7)
/* 01F0 */ addiu  $a2, $zero, 0x1
/* 01F4 */ lw     $t8, 0x0($t7)
/* 01F8 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $gp, 0x18($sp)
/* 0208 */ lb     $a0, 0xAC($s0)
/* 020C */ addiu  $a1, $zero, 0x5
/* 0210 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 0214 */ addiu  $a2, $zero, 0x1
/* 0218 */ lw     $t0, 0x0($t0)
/* 021C */ lw     $t1, 0x0($t0)
/* 0220 */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x18($sp)
/* 0230 */ addiu  $a0, $zero, 0x6E
/* 0234 */ lw     $t9, GOT_bitTableGet($gp)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ beqz   $v0, .L258
/* 0244 */ lw     $gp, 0x18($sp)
/* 0248 */ lw     $t3, 0x24($sp)
/* 024C */ addiu  $t2, $zero, 0x1
/* 0250 */ b      .L2A4
/* 0254 */ sb     $t2, 0x0($t3)
.L258:
/* 0258 */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 025C */ lb     $a0, 0xAC($s0)
/* 0260 */ addiu  $a1, $zero, 0x2
/* 0264 */ lw     $t4, 0x0($t4)
/* 0268 */ addiu  $a2, $zero, 0x1
/* 026C */ lw     $t5, 0x0($t4)
/* 0270 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lw     $t7, 0x24($sp)
/* 0280 */ lw     $gp, 0x18($sp)
/* 0284 */ addiu  $t6, $zero, 0x6
/* 0288 */ sb     $t6, 0x0($t7)
/* 028C */ lw     $t9, GOT_bitTableSet($gp)
/* 0290 */ addiu  $a0, $zero, 0x6D
/* 0294 */ addiu  $a1, $zero, 0x1
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $gp, 0x18($sp)
.L2A4:
/* 02A4 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 02A8 */ lb     $a0, 0xAC($s0)
/* 02AC */ addiu  $a1, $zero, 0x3
/* 02B0 */ lw     $t8, 0x0($t8)
/* 02B4 */ addiu  $a2, $zero, 0x1
/* 02B8 */ lw     $t0, 0x0($t8)
/* 02BC */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lw     $gp, 0x18($sp)
/* 02CC */ lb     $a0, 0xAC($s0)
/* 02D0 */ addiu  $a1, $zero, 0x4
/* 02D4 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 02D8 */ addiu  $a2, $zero, 0x1
/* 02DC */ lw     $t1, 0x0($t1)
/* 02E0 */ lw     $t2, 0x0($t1)
/* 02E4 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ lw     $gp, 0x18($sp)
/* 02F4 */ lb     $a0, 0xAC($s0)
/* 02F8 */ addiu  $a1, $zero, 0x7
/* 02FC */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 0300 */ addiu  $a2, $zero, 0x1
/* 0304 */ lw     $t3, 0x0($t3)
/* 0308 */ lw     $t4, 0x0($t3)
/* 030C */ lw     $t9, 0x50($t4)  # gDLL_gameplay[19]
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lw     $gp, 0x18($sp)
.L31C:
/* 031C */ lw     $ra, 0x1C($sp)
.L320:
/* 0320 */ lw     $s0, 0x14($sp)
/* 0324 */ addiu  $sp, $sp, 0x28
/* 0328 */ jr     $ra
/* 032C */ nop

# export 1
glabel IMIceMountain_control
/* 0330 */ lui    $gp, 0x0
/* 0334 */ ori    $gp, $gp, 0x0
/* 0338 */ nop
/* 033C */ addiu  $sp, $sp, -0x28
/* 0340 */ sw     $ra, 0x1C($sp)
/* 0344 */ sw     $gp, 0x18($sp)
/* 0348 */ or     $a1, $a0, $zero
/* 034C */ lw     $t9, GOT_viSetMinFrames($gp)
/* 0350 */ lw     $t6, 0xB8($a1)
/* 0354 */ sw     $a1, 0x28($sp)
/* 0358 */ addiu  $a0, $zero, 0x1
/* 035C */ jalr   $t9
/* 0360 */ sw     $t6, 0x24($sp)
/* 0364 */ lw     $gp, 0x18($sp)
/* 0368 */ lw     $a1, 0x28($sp)
/* 036C */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0370 */ lb     $a0, 0xAC($a1)
/* 0374 */ lw     $t7, 0x0($t7)
/* 0378 */ lw     $t8, 0x0($t7)
/* 037C */ lw     $t9, 0x40($t8)  # gDLL_gameplay[15]
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ addiu  $at, $zero, 0x1
/* 038C */ lw     $gp, 0x18($sp)
/* 0390 */ beq    $v0, $at, .L3BC
/* 0394 */ lw     $a1, 0x28($sp)
/* 0398 */ addiu  $at, $zero, 0x2
/* 039C */ beq    $v0, $at, .L3D8
/* 03A0 */ addiu  $at, $zero, 0x3
/* 03A4 */ beq    $v0, $at, .L3F4
/* 03A8 */ addiu  $at, $zero, 0x4
/* 03AC */ beq    $v0, $at, .L410
/* 03B0 */ nop
/* 03B4 */ b      .L42C
/* 03B8 */ lw     $v0, 0x24($sp)
.L3BC:
/* 03BC */ lw     $t9, GOT_text($gp)
/* 03C0 */ or     $a0, $a1, $zero
/* 03C4 */ addiu  $t9, $t9, %lo(IMIceMountain_updateAct1)
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ b      .L428
/* 03D4 */ lw     $gp, 0x18($sp)
.L3D8:
/* 03D8 */ lw     $t9, GOT_text($gp)
/* 03DC */ or     $a0, $a1, $zero
/* 03E0 */ addiu  $t9, $t9, %lo(IMIceMountain_emptyAct2)
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ b      .L428
/* 03F0 */ lw     $gp, 0x18($sp)
.L3F4:
/* 03F4 */ lw     $t9, GOT_text($gp)
/* 03F8 */ or     $a0, $a1, $zero
/* 03FC */ addiu  $t9, $t9, %lo(IMIceMountain_emptyAct3)
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ b      .L428
/* 040C */ lw     $gp, 0x18($sp)
.L410:
/* 0410 */ lw     $t9, GOT_text($gp)
/* 0414 */ or     $a0, $a1, $zero
/* 0418 */ addiu  $t9, $t9, %lo(IMIceMountain_emptyAct4)
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x18($sp)
.L428:
/* 0428 */ lw     $v0, 0x24($sp)
.L42C:
/* 042C */ lbu    $t0, 0x1($v0)
/* 0430 */ andi   $t1, $t0, 0xFFFE
/* 0434 */ sb     $t1, 0x1($v0)
/* 0438 */ lw     $ra, 0x1C($sp)
/* 043C */ jr     $ra
/* 0440 */ addiu  $sp, $sp, 0x28

# export 2
glabel IMIceMountain_update
/* 0444 */ sw     $a0, 0x0($sp)
/* 0448 */ jr     $ra
/* 044C */ nop

# export 3
glabel IMIceMountain_print
/* 0450 */ lui    $gp, 0x0
/* 0454 */ ori    $gp, $gp, 0x0
/* 0458 */ nop
/* 045C */ addiu  $sp, $sp, -0x28
/* 0460 */ sw     $ra, 0x24($sp)
/* 0464 */ sw     $gp, 0x20($sp)
/* 0468 */ lb     $t6, 0x3F($sp)
/* 046C */ lw     $t7, 0x38($sp)
/* 0470 */ lui    $at, 0x3F80
/* 0474 */ beql   $t6, $zero, .L498
/* 0478 */ lw     $ra, 0x24($sp)
/* 047C */ lw     $t9, GOT_objDrawModel($gp)
/* 0480 */ mtc1   $at, $f18
/* 0484 */ sw     $t7, 0x10($sp)
/* 0488 */ jalr   $t9
/* 048C */ swc1   $f18, 0x14($sp)
/* 0490 */ lw     $gp, 0x20($sp)
/* 0494 */ lw     $ra, 0x24($sp)
.L498:
/* 0498 */ addiu  $sp, $sp, 0x28
/* 049C */ jr     $ra
/* 04A0 */ nop

# export 4
glabel IMIceMountain_free
/* 04A4 */ sw     $a0, 0x0($sp)
/* 04A8 */ sw     $a1, 0x4($sp)
/* 04AC */ jr     $ra
/* 04B0 */ nop

# export 5
glabel IMIceMountain_getModelFlags
/* 04B4 */ sw     $a0, 0x0($sp)
/* 04B8 */ or     $v0, $zero, $zero
/* 04BC */ jr     $ra
/* 04C0 */ nop

# export 6
glabel IMIceMountain_getStateSize
/* 04C4 */ sw     $a0, 0x0($sp)
/* 04C8 */ sw     $a1, 0x4($sp)
/* 04CC */ addiu  $v0, $zero, 0x3
/* 04D0 */ jr     $ra
/* 04D4 */ nop

# Event 1 of the sequence starts snowfall and lights.
glabel IMIceMountain_seqCallback
/* 04D8 */ lui    $gp, 0x0
/* 04DC */ ori    $gp, $gp, 0x0
/* 04E0 */ nop
/* 04E4 */ addiu  $sp, $sp, -0x40
/* 04E8 */ sw     $s3, 0x2C($sp)
/* 04EC */ sw     $s0, 0x20($sp)
/* 04F0 */ or     $s0, $a0, $zero
/* 04F4 */ or     $s3, $a2, $zero
/* 04F8 */ sw     $ra, 0x3C($sp)
/* 04FC */ sw     $gp, 0x38($sp)
/* 0500 */ sw     $s5, 0x34($sp)
/* 0504 */ sw     $s4, 0x30($sp)
/* 0508 */ sw     $s2, 0x28($sp)
/* 050C */ sw     $s1, 0x24($sp)
/* 0510 */ sw     $a1, 0x44($sp)
/* 0514 */ sw     $a3, 0x4C($sp)
/* 0518 */ lw     $v1, 0xB8($s0)
/* 051C */ or     $s1, $zero, $zero
/* 0520 */ or     $s2, $s3, $zero
/* 0524 */ lbu    $t6, 0x1($v1)
/* 0528 */ addiu  $s4, $zero, 0x1
/* 052C */ ori    $t7, $t6, 0x1
/* 0530 */ sb     $t7, 0x1($v1)
/* 0534 */ lbu    $v0, 0x98($s3)
/* 0538 */ blezl  $v0, .L670
/* 053C */ or     $v0, $zero, $zero
/* 0540 */ lw     $s5, GOT_gDLL_minic($gp)
.L544:
/* 0544 */ lbu    $t8, 0x8E($s2)
/* 0548 */ or     $a0, $s0, $zero
/* 054C */ bnel   $s4, $t8, .L660
/* 0550 */ addiu  $s1, $s1, 0x1
/* 0554 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0558 */ or     $a1, $s0, $zero
/* 055C */ addiu  $a2, $zero, 0xA3
/* 0560 */ jalr   $t9
/* 0564 */ or     $a3, $zero, $zero
/* 0568 */ lw     $gp, 0x38($sp)
/* 056C */ or     $a0, $s0, $zero
/* 0570 */ or     $a1, $s0, $zero
/* 0574 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0578 */ addiu  $a2, $zero, 0x9E
/* 057C */ or     $a3, $zero, $zero
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x38($sp)
/* 058C */ or     $a0, $s0, $zero
/* 0590 */ or     $a1, $s0, $zero
/* 0594 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0598 */ addiu  $a2, $zero, 0x104
/* 059C */ or     $a3, $zero, $zero
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ lw     $gp, 0x38($sp)
/* 05AC */ or     $a0, $s0, $zero
/* 05B0 */ or     $a1, $s0, $zero
/* 05B4 */ lw     $t9, GOT_envLightFxStart($gp)
/* 05B8 */ addiu  $a2, $zero, 0x15B
/* 05BC */ or     $a3, $zero, $zero
/* 05C0 */ sw     $zero, 0x10($sp)
/* 05C4 */ jalr   $t9
/* 05C8 */ sw     $zero, 0x14($sp)
/* 05CC */ lw     $gp, 0x38($sp)
/* 05D0 */ or     $a0, $s0, $zero
/* 05D4 */ or     $a1, $s0, $zero
/* 05D8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 05DC */ addiu  $a2, $zero, 0x15A
/* 05E0 */ or     $a3, $zero, $zero
/* 05E4 */ sw     $zero, 0x10($sp)
/* 05E8 */ jalr   $t9
/* 05EC */ sw     $zero, 0x14($sp)
/* 05F0 */ lw     $gp, 0x38($sp)
/* 05F4 */ or     $a0, $s0, $zero
/* 05F8 */ or     $a1, $s0, $zero
/* 05FC */ lw     $t9, GOT_envLightFxStart($gp)
/* 0600 */ addiu  $a2, $zero, 0x17C
/* 0604 */ or     $a3, $zero, $zero
/* 0608 */ sw     $zero, 0x10($sp)
/* 060C */ jalr   $t9
/* 0610 */ sw     $zero, 0x14($sp)
/* 0614 */ lw     $gp, 0x38($sp)
/* 0618 */ or     $a0, $s0, $zero
/* 061C */ or     $a1, $s0, $zero
/* 0620 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0624 */ addiu  $a2, $zero, 0x17B
/* 0628 */ or     $a3, $zero, $zero
/* 062C */ sw     $zero, 0x10($sp)
/* 0630 */ jalr   $t9
/* 0634 */ sw     $zero, 0x14($sp)
/* 0638 */ lw     $t9, 0x0($s5)
/* 063C */ lw     $gp, 0x38($sp)
/* 0640 */ addiu  $a0, $zero, 0x1
/* 0644 */ lw     $t0, 0x0($t9)
/* 0648 */ lw     $t9, 0x1C($t0)  # gDLL_minic[6]
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lw     $gp, 0x38($sp)
/* 0658 */ lbu    $v0, 0x98($s3)
/* 065C */ addiu  $s1, $s1, 0x1
.L660:
/* 0660 */ slt    $at, $s1, $v0
/* 0664 */ bnez   $at, .L544
/* 0668 */ addiu  $s2, $s2, 0x1
/* 066C */ or     $v0, $zero, $zero
.L670:
/* 0670 */ lw     $ra, 0x3C($sp)
/* 0674 */ lw     $s0, 0x20($sp)
/* 0678 */ lw     $s1, 0x24($sp)
/* 067C */ lw     $s2, 0x28($sp)
/* 0680 */ lw     $s3, 0x2C($sp)
/* 0684 */ lw     $s4, 0x30($sp)
/* 0688 */ lw     $s5, 0x34($sp)
/* 068C */ jr     $ra
/* 0690 */ addiu  $sp, $sp, 0x40

# Act 1: state machine from the arrival to the end of the race, by bits 0x6E, 0x70, 0x72 and 0x3A2.
glabel IMIceMountain_updateAct1
/* 0694 */ lui    $gp, 0x0
/* 0698 */ ori    $gp, $gp, 0x0
/* 069C */ nop
/* 06A0 */ addiu  $sp, $sp, -0x30
/* 06A4 */ sw     $s0, 0x1C($sp)
/* 06A8 */ or     $s0, $a0, $zero
/* 06AC */ sw     $ra, 0x24($sp)
/* 06B0 */ sw     $gp, 0x20($sp)
/* 06B4 */ lw     $a3, 0xB8($s0)
/* 06B8 */ lbu    $t6, 0x0($a3)
/* 06BC */ sltiu  $at, $t6, 0x7
/* 06C0 */ beql   $at, $zero, .LAA4
/* 06C4 */ lw     $ra, 0x24($sp)
/* 06C8 */ lw     $at, GOT_ro($gp)
/* 06CC */ sll    $t6, $t6, 2
/* 06D0 */ addu   $at, $at, $t6
/* 06D4 */ lw     $t6, %lo(jtbl_4)($at)
/* 06D8 */ addu   $t6, $t6, $gp
/* 06DC */ jr     $t6
/* 06E0 */ nop
.L6E4:
/* 06E4 */ lw     $t9, GOT_bitTableGet($gp)
/* 06E8 */ addiu  $a0, $zero, 0x6E
/* 06EC */ sw     $a3, 0x2C($sp)
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ lw     $gp, 0x20($sp)
/* 06FC */ beqz   $v0, .LAA0
/* 0700 */ lw     $a3, 0x2C($sp)
/* 0704 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 0708 */ addiu  $t7, $zero, 0x1
/* 070C */ sb     $t7, 0x0($a3)
/* 0710 */ lw     $t8, 0x0($t8)
/* 0714 */ lb     $a0, 0xAC($s0)
/* 0718 */ addiu  $a1, $zero, 0x2
/* 071C */ lw     $t9, 0x0($t8)
/* 0720 */ or     $a2, $zero, $zero
/* 0724 */ lw     $t9, 0x50($t9)  # gDLL_gameplay[19]
/* 0728 */ jalr   $t9
/* 072C */ nop
/* 0730 */ b      .LAA0
/* 0734 */ lw     $gp, 0x20($sp)
.L738:
/* 0738 */ lw     $t9, GOT_bitTableGet($gp)
/* 073C */ addiu  $a0, $zero, 0x70
/* 0740 */ sw     $a3, 0x2C($sp)
/* 0744 */ jalr   $t9
/* 0748 */ nop
/* 074C */ lw     $gp, 0x20($sp)
/* 0750 */ beqz   $v0, .LAA0
/* 0754 */ lw     $a3, 0x2C($sp)
/* 0758 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 075C */ addiu  $t0, $zero, 0x2
/* 0760 */ sb     $t0, 0x0($a3)
/* 0764 */ lw     $t1, 0x0($t1)
/* 0768 */ lb     $a0, 0xAC($s0)
/* 076C */ addiu  $a1, $zero, 0x6
/* 0770 */ lw     $t2, 0x0($t1)
/* 0774 */ addiu  $a2, $zero, 0x1
/* 0778 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ b      .LAA0
/* 0788 */ lw     $gp, 0x20($sp)
.L78C:
/* 078C */ lw     $t9, GOT_bitTableGet($gp)
/* 0790 */ addiu  $a0, $zero, 0x72
/* 0794 */ sw     $a3, 0x2C($sp)
/* 0798 */ jalr   $t9
/* 079C */ nop
/* 07A0 */ lw     $gp, 0x20($sp)
/* 07A4 */ beqz   $v0, .L804
/* 07A8 */ lw     $a3, 0x2C($sp)
/* 07AC */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 07B0 */ lb     $a0, 0xAC($s0)
/* 07B4 */ sw     $a3, 0x2C($sp)
/* 07B8 */ lw     $t3, 0x0($t3)
/* 07BC */ or     $a1, $zero, $zero
/* 07C0 */ or     $a2, $zero, $zero
/* 07C4 */ lw     $t4, 0x0($t3)
/* 07C8 */ lw     $t9, 0x50($t4)  # gDLL_gameplay[19]
/* 07CC */ jalr   $t9
/* 07D0 */ nop
/* 07D4 */ lw     $gp, 0x20($sp)
/* 07D8 */ lb     $a0, 0xAC($s0)
/* 07DC */ addiu  $a1, $zero, 0x5
/* 07E0 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 07E4 */ or     $a2, $zero, $zero
/* 07E8 */ lw     $t5, 0x0($t5)
/* 07EC */ lw     $t6, 0x0($t5)
/* 07F0 */ lw     $t9, 0x50($t6)  # gDLL_gameplay[19]
/* 07F4 */ jalr   $t9
/* 07F8 */ nop
/* 07FC */ lw     $gp, 0x20($sp)
/* 0800 */ lw     $a3, 0x2C($sp)
.L804:
/* 0804 */ lw     $t9, GOT_bitTableGet($gp)
/* 0808 */ addiu  $a0, $zero, 0x3A2
/* 080C */ sw     $a3, 0x2C($sp)
/* 0810 */ jalr   $t9
/* 0814 */ nop
/* 0818 */ lw     $gp, 0x20($sp)
/* 081C */ beqz   $v0, .L82C
/* 0820 */ lw     $a3, 0x2C($sp)
/* 0824 */ addiu  $t7, $zero, 0x3
/* 0828 */ sb     $t7, 0x0($a3)
.L82C:
/* 082C */ lw     $t8, 0xDC($s0)
/* 0830 */ or     $a0, $s0, $zero
/* 0834 */ bnel   $t8, $zero, .LAA4
/* 0838 */ lw     $ra, 0x24($sp)
/* 083C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0840 */ or     $a1, $s0, $zero
/* 0844 */ addiu  $a2, $zero, 0xA3
/* 0848 */ jalr   $t9
/* 084C */ or     $a3, $zero, $zero
/* 0850 */ lw     $gp, 0x20($sp)
/* 0854 */ or     $a0, $s0, $zero
/* 0858 */ or     $a1, $s0, $zero
/* 085C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0860 */ addiu  $a2, $zero, 0x9E
/* 0864 */ or     $a3, $zero, $zero
/* 0868 */ jalr   $t9
/* 086C */ nop
/* 0870 */ lw     $gp, 0x20($sp)
/* 0874 */ or     $a0, $s0, $zero
/* 0878 */ or     $a1, $s0, $zero
/* 087C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0880 */ addiu  $a2, $zero, 0x119
/* 0884 */ or     $a3, $zero, $zero
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ lw     $gp, 0x20($sp)
/* 0894 */ or     $a0, $s0, $zero
/* 0898 */ or     $a1, $s0, $zero
/* 089C */ lw     $t9, GOT_envLightFxStart($gp)
/* 08A0 */ addiu  $a2, $zero, 0x15B
/* 08A4 */ or     $a3, $zero, $zero
/* 08A8 */ sw     $zero, 0x10($sp)
/* 08AC */ jalr   $t9
/* 08B0 */ sw     $zero, 0x14($sp)
/* 08B4 */ lw     $gp, 0x20($sp)
/* 08B8 */ or     $a0, $s0, $zero
/* 08BC */ or     $a1, $s0, $zero
/* 08C0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 08C4 */ addiu  $a2, $zero, 0x15C
/* 08C8 */ or     $a3, $zero, $zero
/* 08CC */ sw     $zero, 0x10($sp)
/* 08D0 */ jalr   $t9
/* 08D4 */ sw     $zero, 0x14($sp)
/* 08D8 */ lw     $gp, 0x20($sp)
/* 08DC */ or     $a0, $s0, $zero
/* 08E0 */ or     $a1, $s0, $zero
/* 08E4 */ lw     $t9, GOT_envLightFxStart($gp)
/* 08E8 */ addiu  $a2, $zero, 0x17C
/* 08EC */ or     $a3, $zero, $zero
/* 08F0 */ sw     $zero, 0x10($sp)
/* 08F4 */ jalr   $t9
/* 08F8 */ sw     $zero, 0x14($sp)
/* 08FC */ lw     $gp, 0x20($sp)
/* 0900 */ or     $a0, $s0, $zero
/* 0904 */ or     $a1, $s0, $zero
/* 0908 */ lw     $t9, GOT_envLightFxStart($gp)
/* 090C */ addiu  $a2, $zero, 0x17B
/* 0910 */ or     $a3, $zero, $zero
/* 0914 */ sw     $zero, 0x10($sp)
/* 0918 */ jalr   $t9
/* 091C */ sw     $zero, 0x14($sp)
/* 0920 */ lw     $gp, 0x20($sp)
/* 0924 */ addiu  $a0, $zero, 0x1
/* 0928 */ lw     $t0, GOT_gDLL_minic($gp)
/* 092C */ lw     $t0, 0x0($t0)
/* 0930 */ lw     $t1, 0x0($t0)
/* 0934 */ lw     $t9, 0x1C($t1)  # gDLL_minic[6]
/* 0938 */ jalr   $t9
/* 093C */ nop
/* 0940 */ lw     $gp, 0x20($sp)
/* 0944 */ addiu  $t2, $zero, 0x1
/* 0948 */ b      .LAA0
/* 094C */ sw     $t2, 0xDC($s0)
.L950:
/* 0950 */ lw     $t9, GOT_text($gp)
/* 0954 */ or     $a0, $s0, $zero
/* 0958 */ or     $a1, $a3, $zero
/* 095C */ addiu  $t9, $t9, %lo(IMIceMountain_updateRace)
/* 0960 */ jalr   $t9
/* 0964 */ nop
/* 0968 */ b      .LAA0
/* 096C */ lw     $gp, 0x20($sp)
.L970:
/* 0970 */ lbu    $t3, 0x1($a3)
/* 0974 */ andi   $t4, $t3, 0x1
/* 0978 */ beql   $t4, $zero, .LAA4
/* 097C */ lw     $ra, 0x24($sp)
/* 0980 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 0984 */ lb     $a0, 0xAC($s0)
/* 0988 */ sw     $a3, 0x2C($sp)
/* 098C */ lw     $t5, 0x0($t5)
/* 0990 */ addiu  $a1, $zero, 0x2
/* 0994 */ lw     $t6, 0x0($t5)
/* 0998 */ lw     $t9, 0x44($t6)  # gDLL_gameplay[16]
/* 099C */ jalr   $t9
/* 09A0 */ nop
/* 09A4 */ lw     $gp, 0x20($sp)
/* 09A8 */ lb     $a0, 0xAC($s0)
/* 09AC */ addiu  $a1, $zero, 0x3
/* 09B0 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 09B4 */ or     $a2, $zero, $zero
/* 09B8 */ lw     $t7, 0x0($t7)
/* 09BC */ lw     $t8, 0x0($t7)
/* 09C0 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 09C4 */ jalr   $t9
/* 09C8 */ nop
/* 09CC */ lw     $gp, 0x20($sp)
/* 09D0 */ lb     $a0, 0xAC($s0)
/* 09D4 */ addiu  $a1, $zero, 0x4
/* 09D8 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 09DC */ or     $a2, $zero, $zero
/* 09E0 */ lw     $t0, 0x0($t0)
/* 09E4 */ lw     $t1, 0x0($t0)
/* 09E8 */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 09EC */ jalr   $t9
/* 09F0 */ nop
/* 09F4 */ lw     $gp, 0x20($sp)
/* 09F8 */ lb     $a0, 0xAC($s0)
/* 09FC */ addiu  $a1, $zero, 0x6
/* 0A00 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 0A04 */ or     $a2, $zero, $zero
/* 0A08 */ lw     $t2, 0x0($t2)
/* 0A0C */ lw     $t3, 0x0($t2)
/* 0A10 */ lw     $t9, 0x50($t3)  # gDLL_gameplay[19]
/* 0A14 */ jalr   $t9
/* 0A18 */ nop
/* 0A1C */ lw     $gp, 0x20($sp)
/* 0A20 */ lb     $a0, 0xAC($s0)
/* 0A24 */ addiu  $a1, $zero, 0x7
/* 0A28 */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 0A2C */ or     $a2, $zero, $zero
/* 0A30 */ lw     $t4, 0x0($t4)
/* 0A34 */ lw     $t5, 0x0($t4)
/* 0A38 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ lw     $a3, 0x2C($sp)
/* 0A48 */ lw     $gp, 0x20($sp)
/* 0A4C */ b      .LAA0
/* 0A50 */ sb     $zero, 0x0($a3)
.LA54:
/* 0A54 */ lbu    $t6, 0x1($a3)
/* 0A58 */ addiu  $t8, $zero, 0x2
/* 0A5C */ andi   $t7, $t6, 0x1
/* 0A60 */ beql   $t7, $zero, .LA70
/* 0A64 */ lb     $v0, 0x2($a3)
/* 0A68 */ sb     $t8, 0x2($a3)
/* 0A6C */ lb     $v0, 0x2($a3)
.LA70:
/* 0A70 */ blez   $v0, .LAA0
/* 0A74 */ addiu  $t0, $v0, -0x1
/* 0A78 */ sb     $t0, 0x2($a3)
/* 0A7C */ lb     $t1, 0x2($a3)
/* 0A80 */ bnel   $t1, $zero, .LAA4
/* 0A84 */ lw     $ra, 0x24($sp)
/* 0A88 */ lw     $t9, GOT_mapWarp($gp)
/* 0A8C */ addiu  $a0, $zero, 0x1A
/* 0A90 */ or     $a1, $zero, $zero
/* 0A94 */ jalr   $t9
/* 0A98 */ nop
/* 0A9C */ lw     $gp, 0x20($sp)
.LAA0:
/* 0AA0 */ lw     $ra, 0x24($sp)
.LAA4:
/* 0AA4 */ lw     $s0, 0x1C($sp)
/* 0AA8 */ addiu  $sp, $sp, 0x30
/* 0AAC */ jr     $ra
/* 0AB0 */ nop

# Waits for the end of the race (bit 0x3A3), asks the bike and goes to won (4) or lost (5).
glabel IMIceMountain_updateRace
/* 0AB4 */ lui    $gp, 0x0
/* 0AB8 */ ori    $gp, $gp, 0x0
/* 0ABC */ nop
/* 0AC0 */ addiu  $sp, $sp, -0x28
/* 0AC4 */ sw     $ra, 0x1C($sp)
/* 0AC8 */ sw     $gp, 0x18($sp)
/* 0ACC */ sw     $a0, 0x28($sp)
/* 0AD0 */ sw     $a1, 0x2C($sp)
/* 0AD4 */ lw     $t6, GOT_gDLL_hud($gp)
/* 0AD8 */ addiu  $a0, $zero, 0x7
/* 0ADC */ lw     $t6, 0x0($t6)
/* 0AE0 */ lw     $t7, 0x0($t6)
/* 0AE4 */ lw     $t9, 0x40($t7)  # gDLL_hud[15]
/* 0AE8 */ jalr   $t9
/* 0AEC */ nop
/* 0AF0 */ lw     $gp, 0x18($sp)
/* 0AF4 */ addiu  $a0, $zero, 0x3
/* 0AF8 */ lw     $t9, GOT_viSetMinFrames($gp)
/* 0AFC */ jalr   $t9
/* 0B00 */ nop
/* 0B04 */ lw     $gp, 0x18($sp)
/* 0B08 */ addiu  $a0, $zero, 0x3A3
/* 0B0C */ lw     $t9, GOT_bitTableGet($gp)
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ beqz   $v0, .LC50
/* 0B1C */ lw     $gp, 0x18($sp)
/* 0B20 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B24 */ addiu  $a0, $zero, 0x3A3
/* 0B28 */ or     $a1, $zero, $zero
/* 0B2C */ jalr   $t9
/* 0B30 */ nop
/* 0B34 */ lw     $gp, 0x18($sp)
/* 0B38 */ addiu  $a0, $zero, 0x3A2
/* 0B3C */ or     $a1, $zero, $zero
/* 0B40 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B44 */ jalr   $t9
/* 0B48 */ nop
/* 0B4C */ lw     $gp, 0x18($sp)
/* 0B50 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B54 */ jalr   $t9
/* 0B58 */ nop
/* 0B5C */ lw     $t8, 0x68($v0)
/* 0B60 */ lw     $gp, 0x18($sp)
/* 0B64 */ or     $a0, $v0, $zero
/* 0B68 */ lw     $t0, 0x0($t8)
/* 0B6C */ lw     $t9, 0x20($t0)
/* 0B70 */ jalr   $t9
/* 0B74 */ nop
/* 0B78 */ lw     $gp, 0x18($sp)
/* 0B7C */ beqz   $v0, .LBA4
/* 0B80 */ or     $a0, $v0, $zero
/* 0B84 */ lw     $t1, 0x68($v0)
/* 0B88 */ lw     $t2, 0x0($t1)
/* 0B8C */ lw     $t9, 0x48($t2)
/* 0B90 */ jalr   $t9
/* 0B94 */ nop
/* 0B98 */ lw     $gp, 0x18($sp)
/* 0B9C */ b      .LBA8
/* 0BA0 */ or     $v1, $v0, $zero
.LBA4:
/* 0BA4 */ or     $v1, $zero, $zero
.LBA8:
/* 0BA8 */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 0BAC */ lw     $t3, 0x28($sp)
/* 0BB0 */ addiu  $a1, $zero, 0x1
/* 0BB4 */ lw     $t4, 0x0($t4)
/* 0BB8 */ lb     $a0, 0xAC($t3)
/* 0BBC */ sw     $v1, 0x24($sp)
/* 0BC0 */ lw     $t5, 0x0($t4)
/* 0BC4 */ addiu  $a2, $zero, 0x1
/* 0BC8 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 0BCC */ jalr   $t9
/* 0BD0 */ nop
/* 0BD4 */ lw     $v1, 0x24($sp)
/* 0BD8 */ addiu  $at, $zero, 0x1
/* 0BDC */ lw     $gp, 0x18($sp)
/* 0BE0 */ bne    $v1, $at, .LC30
/* 0BE4 */ lw     $t2, 0x2C($sp)
/* 0BE8 */ lw     $t6, GOT_gDLL_hud($gp)
/* 0BEC */ addiu  $a0, $zero, 0x1
/* 0BF0 */ lw     $t6, 0x0($t6)
/* 0BF4 */ lw     $t7, 0x0($t6)
/* 0BF8 */ lw     $t9, 0x40($t7)  # gDLL_hud[15]
/* 0BFC */ jalr   $t9
/* 0C00 */ nop
/* 0C04 */ lw     $t0, 0x2C($sp)
/* 0C08 */ lw     $gp, 0x18($sp)
/* 0C0C */ addiu  $t8, $zero, 0x4
/* 0C10 */ sb     $t8, 0x0($t0)
/* 0C14 */ lw     $t9, GOT_bitTableSet($gp)
/* 0C18 */ addiu  $a0, $zero, 0x379
/* 0C1C */ addiu  $a1, $zero, 0x1
/* 0C20 */ jalr   $t9
/* 0C24 */ nop
/* 0C28 */ b      .LC50
/* 0C2C */ lw     $gp, 0x18($sp)
.LC30:
/* 0C30 */ addiu  $t1, $zero, 0x5
/* 0C34 */ sb     $t1, 0x0($t2)
/* 0C38 */ lw     $t9, GOT_bitTableSet($gp)
/* 0C3C */ addiu  $a0, $zero, 0xCB
/* 0C40 */ addiu  $a1, $zero, 0x1
/* 0C44 */ jalr   $t9
/* 0C48 */ nop
/* 0C4C */ lw     $gp, 0x18($sp)
.LC50:
/* 0C50 */ lw     $ra, 0x1C($sp)
/* 0C54 */ addiu  $sp, $sp, 0x28
/* 0C58 */ jr     $ra
/* 0C5C */ nop

# Does nothing in act 2.
glabel IMIceMountain_emptyAct2
/* 0C60 */ sw     $a0, 0x0($sp)
/* 0C64 */ jr     $ra
/* 0C68 */ nop

# Does nothing in act 3.
glabel IMIceMountain_emptyAct3
/* 0C6C */ sw     $a0, 0x0($sp)
/* 0C70 */ jr     $ra
/* 0C74 */ nop

# Does nothing in act 4.
glabel IMIceMountain_emptyAct4
/* 0C78 */ sw     $a0, 0x0($sp)
/* 0C7C */ jr     $ra
/* 0C80 */ nop
/* 0C84 */ nop
/* 0C88 */ nop
/* 0C8C */ nop

dll_rodata
ro_0:
    .word 0x4BBEBC20  # 2.5e+07f
jtbl_4:
    .gpword .LAA0
    .gpword .L738
    .gpword .L78C
    .gpword .L950
    .gpword .L970
    .gpword .LA54
    .gpword .L6E4
