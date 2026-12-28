# DLL 721 (id 0x8200): SC_beacon (objects: SC_beacon)
# text 0xC50, rodata 0x40, data 0x0, bss 0x0
.include "dll.inc"

dll_header 11, 1, 0
dll_ctor   SC_beacon_ctor
dll_dtor   SC_beacon_dtor
dll_export SC_beacon_setup  # 0
dll_export SC_beacon_control  # 1
dll_export SC_beacon_update  # 2
dll_export SC_beacon_print  # 3
dll_export SC_beacon_free  # 4
dll_export SC_beacon_getModelFlags  # 5
dll_export SC_beacon_getStateSize  # 6
dll_export SC_beacon_kyteCommand  # 7
dll_export SC_beacon_emptyExport8  # 8
dll_export SC_beacon_kyteQuery  # 9
dll_export SC_beacon_getKyteTargetType  # 10
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objGetPlayer, 0x14
got_import vec3fDistanceSquaredXZ, 0x18
got_import bitTableSet, 0x1C
got_import bitTableGet, 0x20
got_import gDLL_animseq, 0x24
got_import objGetSidekick, 0x28
got_import gDLL_hud, 0x2C
got_import gDLL_partfx, 0x30
got_import envLightFxStart, 0x34
got_import objDrawModel, 0x38
got_import gDLL_modgfx, 0x3C
got_import gDLL_expgfx, 0x40
got_import objFreeObjectType, 0x44
got_import gDLL_gameplay, 0x48
got_import mapWarp, 0x4C
got_import gDLL_amsfx, 0x50
got_import dllLoad, 0x54
got_import dllFree, 0x58
got_import gDLL_walkgroups, 0x5C
dll_gp_relocs
    .word SC_beacon_setup
    .word SC_beacon_control
    .word SC_beacon_print
    .word SC_beacon_free
    .word SC_beacon_kyteCommand
    .word SC_beacon_light
    .word SC_beacon_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel SC_beacon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_beacon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_beacon_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $t6, GOT_text($gp)
/* 003C */ lw     $v0, 0xB8($a0)
/* 0040 */ addiu  $a1, $zero, 0x30
/* 0044 */ addiu  $t6, $t6, %lo(SC_beacon_seqCallback)
/* 0048 */ sw     $t6, 0xBC($a0)
/* 004C */ lw     $t7, 0x2C($sp)
/* 0050 */ lbu    $t8, 0x1F($t7)
/* 0054 */ sll    $t9, $t8, 8
/* 0058 */ sh     $t9, 0x0($a0)
/* 005C */ sb     $zero, 0x0($v0)
/* 0060 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0064 */ sw     $v0, 0x24($sp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $t0, 0x2C($sp)
/* 0074 */ addiu  $at, $zero, 0x28CE
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ lw     $v1, 0x14($t0)
/* 0080 */ lw     $v0, 0x24($sp)
/* 0084 */ addiu  $t1, $zero, 0x2CD
/* 0088 */ beq    $v1, $at, .LB0
/* 008C */ addiu  $t2, $zero, 0x82
/* 0090 */ addiu  $at, $zero, 0x28CF
/* 0094 */ beq    $v1, $at, .LC8
/* 0098 */ addiu  $t4, $zero, 0x2CE
/* 009C */ addiu  $at, $zero, 0x28D0
/* 00A0 */ beq    $v1, $at, .LE4
/* 00A4 */ addiu  $t7, $zero, 0x2CF
/* 00A8 */ b      .L100
/* 00AC */ sw     $zero, 0x14($v0)
.LB0:
/* 00B0 */ addiu  $t3, $zero, 0x1
/* 00B4 */ sh     $t1, 0x10($v0)
/* 00B8 */ sh     $t2, 0x12($v0)
/* 00BC */ sw     $zero, 0x4($v0)
/* 00C0 */ b      .LFC
/* 00C4 */ sw     $t3, 0x8($v0)
.LC8:
/* 00C8 */ addiu  $t5, $zero, 0x83
/* 00CC */ addiu  $t6, $zero, 0x1
/* 00D0 */ sh     $t4, 0x10($v0)
/* 00D4 */ sh     $t5, 0x12($v0)
/* 00D8 */ sw     $zero, 0x4($v0)
/* 00DC */ b      .LFC
/* 00E0 */ sw     $t6, 0x8($v0)
.LE4:
/* 00E4 */ addiu  $t8, $zero, 0x84
/* 00E8 */ addiu  $t9, $zero, 0x1
/* 00EC */ sh     $t7, 0x10($v0)
/* 00F0 */ sh     $t8, 0x12($v0)
/* 00F4 */ sw     $zero, 0x4($v0)
/* 00F8 */ sw     $t9, 0x8($v0)
.LFC:
/* 00FC */ sw     $zero, 0x14($v0)
.L100:
/* 0100 */ lw     $ra, 0x1C($sp)
/* 0104 */ addiu  $sp, $sp, 0x28
/* 0108 */ jr     $ra
/* 010C */ nop

# export 1
glabel SC_beacon_control
/* 0110 */ lui    $gp, 0x0
/* 0114 */ ori    $gp, $gp, 0x0
/* 0118 */ nop
/* 011C */ addiu  $sp, $sp, -0x48
/* 0120 */ sw     $s1, 0x24($sp)
/* 0124 */ or     $s1, $a0, $zero
/* 0128 */ sw     $ra, 0x2C($sp)
/* 012C */ sw     $gp, 0x28($sp)
/* 0130 */ sw     $s0, 0x20($sp)
/* 0134 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0138 */ lw     $t6, 0x4C($s1)
/* 013C */ lw     $s0, 0xB8($s1)
/* 0140 */ jalr   $t9
/* 0144 */ sw     $t6, 0x40($sp)
/* 0148 */ lw     $gp, 0x28($sp)
/* 014C */ addiu  $a1, $s1, 0x18
/* 0150 */ sw     $v0, 0x38($sp)
/* 0154 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0158 */ sw     $a1, 0x30($sp)
/* 015C */ addiu  $a0, $v0, 0x18
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $t7, 0x40($sp)
/* 016C */ lw     $gp, 0x28($sp)
/* 0170 */ or     $v1, $zero, $zero
/* 0174 */ lbu    $v0, 0x18($t7)
/* 0178 */ addiu  $t4, $zero, 0x2
/* 017C */ addiu  $t5, $zero, 0x1
/* 0180 */ multu  $v0, $v0
/* 0184 */ mflo   $t8
/* 0188 */ mtc1   $t8, $f4
/* 018C */ nop
/* 0190 */ cvt.s.w $f6, $f4
/* 0194 */ c.le.s $f0, $f6
/* 0198 */ nop
/* 019C */ bc1fl  .L1AC
/* 01A0 */ lbu    $t0, 0x1($s0)
/* 01A4 */ addiu  $v1, $zero, 0x1
/* 01A8 */ lbu    $t0, 0x1($s0)
.L1AC:
/* 01AC */ andi   $t9, $v1, 0xFF
/* 01B0 */ or     $v1, $t9, $zero
/* 01B4 */ andi   $t2, $t0, 0xFFFD
/* 01B8 */ andi   $t3, $t2, 0x1
/* 01BC */ beqz   $t3, .L1F4
/* 01C0 */ sb     $t2, 0x1($s0)
/* 01C4 */ sb     $t4, 0x0($s0)
/* 01C8 */ sb     $t5, 0xAD($s1)
/* 01CC */ lw     $t9, GOT_bitTableSet($gp)
/* 01D0 */ lh     $a0, 0x10($s0)
/* 01D4 */ sb     $v1, 0x37($sp)
/* 01D8 */ jalr   $t9
/* 01DC */ addiu  $a1, $zero, 0x1
/* 01E0 */ lbu    $t6, 0x1($s0)
/* 01E4 */ lw     $gp, 0x28($sp)
/* 01E8 */ lbu    $v1, 0x37($sp)
/* 01EC */ andi   $t7, $t6, 0xFFFE
/* 01F0 */ sb     $t7, 0x1($s0)
.L1F4:
/* 01F4 */ lbu    $t8, 0x0($s0)
/* 01F8 */ sltiu  $at, $t8, 0x5
/* 01FC */ beql   $at, $zero, .L4D8
/* 0200 */ lbu    $t0, 0x1($s0)
/* 0204 */ lw     $at, GOT_ro($gp)
/* 0208 */ sll    $t8, $t8, 2
/* 020C */ addu   $at, $at, $t8
/* 0210 */ lw     $t8, %lo(jtbl_20)($at)
/* 0214 */ addu   $t8, $t8, $gp
/* 0218 */ jr     $t8
/* 021C */ nop
.L220:
/* 0220 */ sb     $zero, 0xAD($s1)
/* 0224 */ addiu  $t9, $zero, 0x1
/* 0228 */ sb     $t9, 0x0($s0)
/* 022C */ lw     $t9, GOT_bitTableGet($gp)
/* 0230 */ lh     $a0, 0x10($s0)
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ beqz   $v0, .L254
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ addiu  $t0, $zero, 0x1
/* 0248 */ sb     $t0, 0xAD($s1)
/* 024C */ addiu  $t1, $zero, 0x2
/* 0250 */ sb     $t1, 0x0($s0)
.L254:
/* 0254 */ lw     $t9, GOT_bitTableGet($gp)
/* 0258 */ lh     $a0, 0x12($s0)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ beqz   $v0, .L4D4
/* 0268 */ lw     $gp, 0x28($sp)
/* 026C */ lw     $t9, GOT_text($gp)
/* 0270 */ or     $a0, $s1, $zero
/* 0274 */ addiu  $t9, $t9, %lo(SC_beacon_light)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ b      .L4D4
/* 0284 */ lw     $gp, 0x28($sp)
.L288:
/* 0288 */ beqz   $v1, .L2D8
/* 028C */ lw     $a0, 0x38($sp)
/* 0290 */ lw     $t2, 0x68($a0)
/* 0294 */ lw     $t3, 0x0($t2)
/* 0298 */ lw     $t9, 0xC4($t3)
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ addiu  $at, $zero, 0x40A
/* 02A8 */ bne    $v0, $at, .L2D8
/* 02AC */ lw     $gp, 0x28($sp)
/* 02B0 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 02B4 */ lw     $a0, 0x4($s0)
/* 02B8 */ or     $a1, $s1, $zero
/* 02BC */ lw     $t4, 0x0($t4)
/* 02C0 */ addiu  $a2, $zero, -0x1
/* 02C4 */ lw     $t5, 0x0($t4)
/* 02C8 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x28($sp)
.L2D8:
/* 02D8 */ lw     $t9, GOT_objGetSidekick($gp)
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lw     $gp, 0x28($sp)
/* 02E8 */ beqz   $v0, .L4D4
/* 02EC */ or     $a0, $v0, $zero
/* 02F0 */ lbu    $t6, 0xAF($s1)
/* 02F4 */ andi   $t7, $t6, 0x4
/* 02F8 */ beql   $t7, $zero, .L4D8
/* 02FC */ lbu    $t0, 0x1($s0)
/* 0300 */ lw     $t8, 0x68($v0)
/* 0304 */ addiu  $a1, $zero, 0x4
/* 0308 */ lw     $t0, 0x0($t8)
/* 030C */ lw     $t9, 0x3C($t0)
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lw     $gp, 0x28($sp)
/* 031C */ addiu  $a0, $zero, 0x4
/* 0320 */ lw     $t1, GOT_gDLL_hud($gp)
/* 0324 */ lw     $t1, 0x0($t1)
/* 0328 */ lw     $t2, 0x0($t1)
/* 032C */ lw     $t9, 0x20($t2)  # gDLL_hud[7]
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ beqz   $v0, .L4D4
/* 033C */ lw     $gp, 0x28($sp)
/* 0340 */ lw     $t9, GOT_bitTableSet($gp)
/* 0344 */ lw     $t3, 0x40($sp)
/* 0348 */ addiu  $a0, $zero, 0x46E
/* 034C */ jalr   $t9
/* 0350 */ lhu    $a1, 0x1A($t3)
/* 0354 */ b      .L4D4
/* 0358 */ lw     $gp, 0x28($sp)
.L35C:
/* 035C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $gp, 0x28($sp)
/* 036C */ addiu  $a0, $v0, 0x18
/* 0370 */ lw     $a1, 0x30($sp)
/* 0374 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x28($sp)
/* 0384 */ lw     $at, GOT_ro($gp)
/* 0388 */ lwc1   $f8, %lo(ro_34)($at)
/* 038C */ c.le.s $f0, $f8
/* 0390 */ nop
/* 0394 */ bc1fl  .L4D8
/* 0398 */ lbu    $t0, 0x1($s0)
/* 039C */ lw     $t5, GOT_gDLL_partfx($gp)
/* 03A0 */ addiu  $t4, $zero, -0x1
/* 03A4 */ sw     $t4, 0x10($sp)
/* 03A8 */ lw     $t5, 0x0($t5)
/* 03AC */ sw     $zero, 0x14($sp)
/* 03B0 */ or     $a0, $s1, $zero
/* 03B4 */ lw     $t6, 0x0($t5)
/* 03B8 */ addiu  $a1, $zero, 0x425
/* 03BC */ or     $a2, $zero, $zero
/* 03C0 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 03C4 */ addiu  $a3, $zero, 0x2
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $gp, 0x28($sp)
/* 03D4 */ addiu  $t7, $zero, -0x1
/* 03D8 */ sw     $t7, 0x10($sp)
/* 03DC */ lw     $t8, GOT_gDLL_partfx($gp)
/* 03E0 */ sw     $zero, 0x14($sp)
/* 03E4 */ or     $a0, $s1, $zero
/* 03E8 */ lw     $t8, 0x0($t8)
/* 03EC */ addiu  $a1, $zero, 0x426
/* 03F0 */ or     $a2, $zero, $zero
/* 03F4 */ lw     $t0, 0x0($t8)
/* 03F8 */ addiu  $a3, $zero, 0x2
/* 03FC */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ b      .L4D4
/* 040C */ lw     $gp, 0x28($sp)
.L410:
/* 0410 */ beqz   $v1, .L424
/* 0414 */ lbu    $v0, 0x1($s0)
/* 0418 */ ori    $t1, $v0, 0x2
/* 041C */ sb     $t1, 0x1($s0)
/* 0420 */ andi   $v0, $t1, 0xFF
.L424:
/* 0424 */ andi   $v1, $v0, 0x2
/* 0428 */ beqz   $v1, .L464
/* 042C */ nop
/* 0430 */ lbu    $t2, 0x2($s0)
/* 0434 */ or     $a0, $s1, $zero
/* 0438 */ or     $a1, $s1, $zero
/* 043C */ andi   $t3, $t2, 0x2
/* 0440 */ bnez   $t3, .L464
/* 0444 */ addiu  $a2, $zero, 0x59
/* 0448 */ lw     $t9, GOT_envLightFxStart($gp)
/* 044C */ or     $a3, $zero, $zero
/* 0450 */ sw     $zero, 0x10($sp)
/* 0454 */ jalr   $t9
/* 0458 */ sw     $zero, 0x14($sp)
/* 045C */ b      .L49C
/* 0460 */ lw     $gp, 0x28($sp)
.L464:
/* 0464 */ bnez   $v1, .L49C
/* 0468 */ nop
/* 046C */ lbu    $t4, 0x2($s0)
/* 0470 */ or     $a0, $s1, $zero
/* 0474 */ or     $a1, $s1, $zero
/* 0478 */ andi   $t5, $t4, 0x2
/* 047C */ beqz   $t5, .L49C
/* 0480 */ addiu  $a2, $zero, 0x5A
/* 0484 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0488 */ or     $a3, $zero, $zero
/* 048C */ sw     $zero, 0x10($sp)
/* 0490 */ jalr   $t9
/* 0494 */ sw     $zero, 0x14($sp)
/* 0498 */ lw     $gp, 0x28($sp)
.L49C:
/* 049C */ lw     $t7, GOT_gDLL_partfx($gp)
/* 04A0 */ addiu  $t6, $zero, -0x1
/* 04A4 */ sw     $t6, 0x10($sp)
/* 04A8 */ lw     $t7, 0x0($t7)
/* 04AC */ sw     $zero, 0x14($sp)
/* 04B0 */ or     $a0, $s1, $zero
/* 04B4 */ lw     $t8, 0x0($t7)
/* 04B8 */ addiu  $a1, $zero, 0x425
/* 04BC */ or     $a2, $zero, $zero
/* 04C0 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 04C4 */ addiu  $a3, $zero, 0x2
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lw     $gp, 0x28($sp)
.L4D4:
/* 04D4 */ lbu    $t0, 0x1($s0)
.L4D8:
/* 04D8 */ sb     $t0, 0x2($s0)
/* 04DC */ lw     $ra, 0x2C($sp)
/* 04E0 */ lw     $s0, 0x20($sp)
/* 04E4 */ lw     $s1, 0x24($sp)
/* 04E8 */ jr     $ra
/* 04EC */ addiu  $sp, $sp, 0x48

# export 2
glabel SC_beacon_update
/* 04F0 */ sw     $a0, 0x0($sp)
/* 04F4 */ jr     $ra
/* 04F8 */ nop

# export 3
glabel SC_beacon_print
/* 04FC */ lui    $gp, 0x0
/* 0500 */ ori    $gp, $gp, 0x0
/* 0504 */ nop
/* 0508 */ addiu  $sp, $sp, -0x28
/* 050C */ sw     $ra, 0x24($sp)
/* 0510 */ sw     $gp, 0x20($sp)
/* 0514 */ lb     $t6, 0x3F($sp)
/* 0518 */ lw     $t7, 0x38($sp)
/* 051C */ lui    $at, 0x3F80
/* 0520 */ beql   $t6, $zero, .L544
/* 0524 */ lw     $ra, 0x24($sp)
/* 0528 */ lw     $t9, GOT_objDrawModel($gp)
/* 052C */ mtc1   $at, $f18
/* 0530 */ sw     $t7, 0x10($sp)
/* 0534 */ jalr   $t9
/* 0538 */ swc1   $f18, 0x14($sp)
/* 053C */ lw     $gp, 0x20($sp)
/* 0540 */ lw     $ra, 0x24($sp)
.L544:
/* 0544 */ addiu  $sp, $sp, 0x28
/* 0548 */ jr     $ra
/* 054C */ nop

# export 4
glabel SC_beacon_free
/* 0550 */ lui    $gp, 0x0
/* 0554 */ ori    $gp, $gp, 0x0
/* 0558 */ nop
/* 055C */ addiu  $sp, $sp, -0x20
/* 0560 */ sw     $ra, 0x1C($sp)
/* 0564 */ sw     $gp, 0x18($sp)
/* 0568 */ sw     $a0, 0x20($sp)
/* 056C */ sw     $a1, 0x24($sp)
/* 0570 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0574 */ lw     $a0, 0x20($sp)
/* 0578 */ lw     $t6, 0x0($t6)
/* 057C */ lw     $t7, 0x0($t6)
/* 0580 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0584 */ jalr   $t9
/* 0588 */ nop
/* 058C */ lw     $gp, 0x18($sp)
/* 0590 */ lw     $a0, 0x20($sp)
/* 0594 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 0598 */ lw     $t8, 0x0($t8)
/* 059C */ lw     $t0, 0x0($t8)
/* 05A0 */ lw     $t9, 0x18($t0)  # gDLL_expgfx[5]
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ lw     $gp, 0x18($sp)
/* 05B0 */ lw     $a0, 0x20($sp)
/* 05B4 */ addiu  $a1, $zero, 0x30
/* 05B8 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ lw     $gp, 0x18($sp)
/* 05C8 */ lw     $ra, 0x1C($sp)
/* 05CC */ addiu  $sp, $sp, 0x20
/* 05D0 */ jr     $ra
/* 05D4 */ nop

# export 5
glabel SC_beacon_getModelFlags
/* 05D8 */ sw     $a0, 0x0($sp)
/* 05DC */ addiu  $v0, $zero, 0x1
/* 05E0 */ jr     $ra
/* 05E4 */ nop

# export 6
glabel SC_beacon_getStateSize
/* 05E8 */ sw     $a0, 0x0($sp)
/* 05EC */ sw     $a1, 0x4($sp)
/* 05F0 */ addiu  $v0, $zero, 0x18
/* 05F4 */ jr     $ra
/* 05F8 */ nop

# 0: Kyte starts to flame, 1: lit if wood is there; all three lit warps the player
# export 7
glabel SC_beacon_kyteCommand
/* 05FC */ lui    $gp, 0x0
/* 0600 */ ori    $gp, $gp, 0x0
/* 0604 */ nop
/* 0608 */ addiu  $sp, $sp, -0x28
/* 060C */ sw     $ra, 0x1C($sp)
/* 0610 */ sw     $gp, 0x18($sp)
/* 0614 */ or     $a3, $a0, $zero
/* 0618 */ lw     $v1, 0xB8($a3)
/* 061C */ bnez   $a1, .L668
/* 0620 */ sw     $zero, 0x20($sp)
/* 0624 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0628 */ lw     $a0, 0x8($v1)
/* 062C */ sw     $v1, 0x24($sp)
/* 0630 */ lw     $t6, 0x0($t6)
/* 0634 */ or     $a1, $a3, $zero
/* 0638 */ addiu  $a2, $zero, -0x1
/* 063C */ lw     $t7, 0x0($t6)
/* 0640 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ lw     $v1, 0x24($sp)
/* 0650 */ lw     $gp, 0x18($sp)
/* 0654 */ addiu  $t8, $zero, 0x3
/* 0658 */ addiu  $t0, $zero, 0x1
/* 065C */ sb     $t8, 0x0($v1)
/* 0660 */ b      .L7C0
/* 0664 */ sw     $t0, 0x20($sp)
.L668:
/* 0668 */ addiu  $at, $zero, 0x1
/* 066C */ bnel   $a1, $at, .L7C4
/* 0670 */ lw     $v0, 0x20($sp)
/* 0674 */ lbu    $t1, 0x0($v1)
/* 0678 */ addiu  $at, $zero, 0x3
/* 067C */ addiu  $t2, $zero, 0x1
/* 0680 */ bne    $t1, $at, .L68C
/* 0684 */ nop
/* 0688 */ sw     $t2, 0x20($sp)
.L68C:
/* 068C */ lw     $t9, GOT_bitTableGet($gp)
/* 0690 */ lh     $a0, 0x10($v1)
/* 0694 */ sw     $a3, 0x28($sp)
/* 0698 */ jalr   $t9
/* 069C */ sw     $v1, 0x24($sp)
/* 06A0 */ lw     $gp, 0x18($sp)
/* 06A4 */ lw     $v1, 0x24($sp)
/* 06A8 */ beqz   $v0, .L7B8
/* 06AC */ lw     $a3, 0x28($sp)
/* 06B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 06B4 */ lh     $a0, 0x12($v1)
/* 06B8 */ sw     $a3, 0x28($sp)
/* 06BC */ jalr   $t9
/* 06C0 */ sw     $v1, 0x24($sp)
/* 06C4 */ lw     $gp, 0x18($sp)
/* 06C8 */ lw     $v1, 0x24($sp)
/* 06CC */ bnez   $v0, .L7B8
/* 06D0 */ lw     $a3, 0x28($sp)
/* 06D4 */ lw     $t9, GOT_text($gp)
/* 06D8 */ or     $a0, $a3, $zero
/* 06DC */ addiu  $t9, $t9, %lo(SC_beacon_light)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ lw     $gp, 0x18($sp)
/* 06EC */ addiu  $a0, $zero, 0x82
/* 06F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 06F4 */ jalr   $t9
/* 06F8 */ nop
/* 06FC */ beqz   $v0, .L7C0
/* 0700 */ lw     $gp, 0x18($sp)
/* 0704 */ lw     $t9, GOT_bitTableGet($gp)
/* 0708 */ addiu  $a0, $zero, 0x83
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ beqz   $v0, .L7C0
/* 0718 */ lw     $gp, 0x18($sp)
/* 071C */ lw     $t9, GOT_bitTableGet($gp)
/* 0720 */ addiu  $a0, $zero, 0x84
/* 0724 */ jalr   $t9
/* 0728 */ nop
/* 072C */ beqz   $v0, .L7C0
/* 0730 */ lw     $gp, 0x18($sp)
/* 0734 */ lw     $t9, GOT_bitTableSet($gp)
/* 0738 */ addiu  $a0, $zero, 0x2D7
/* 073C */ addiu  $a1, $zero, 0x1
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ lw     $gp, 0x18($sp)
/* 074C */ addiu  $a0, $zero, 0xE
/* 0750 */ or     $a1, $zero, $zero
/* 0754 */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 0758 */ addiu  $a2, $zero, 0x1
/* 075C */ lw     $t3, 0x0($t3)
/* 0760 */ lw     $t4, 0x0($t3)
/* 0764 */ lw     $t9, 0x50($t4)  # gDLL_gameplay[19]
/* 0768 */ jalr   $t9
/* 076C */ nop
/* 0770 */ lw     $gp, 0x18($sp)
/* 0774 */ addiu  $a0, $zero, 0x55
/* 0778 */ addiu  $a1, $zero, 0x1
/* 077C */ lw     $t9, GOT_mapWarp($gp)
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lw     $gp, 0x18($sp)
/* 078C */ addiu  $a0, $zero, 0xE
/* 0790 */ addiu  $a1, $zero, 0x3
/* 0794 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 0798 */ or     $a2, $zero, $zero
/* 079C */ lw     $t5, 0x0($t5)
/* 07A0 */ lw     $t6, 0x0($t5)
/* 07A4 */ lw     $t9, 0x50($t6)  # gDLL_gameplay[19]
/* 07A8 */ jalr   $t9
/* 07AC */ nop
/* 07B0 */ b      .L7C0
/* 07B4 */ lw     $gp, 0x18($sp)
.L7B8:
/* 07B8 */ addiu  $t7, $zero, 0x1
/* 07BC */ sb     $t7, 0x0($v1)
.L7C0:
/* 07C0 */ lw     $v0, 0x20($sp)
.L7C4:
/* 07C4 */ lw     $ra, 0x1C($sp)
/* 07C8 */ addiu  $sp, $sp, 0x28
/* 07CC */ jr     $ra
/* 07D0 */ nop

# returns 0
# export 8
glabel SC_beacon_emptyExport8
/* 07D4 */ sw     $a0, 0x0($sp)
/* 07D8 */ sw     $a1, 0x4($sp)
/* 07DC */ sw     $a2, 0x8($sp)
/* 07E0 */ or     $v0, $zero, $zero
/* 07E4 */ jr     $ra
/* 07E8 */ nop

# always 0
# export 9
glabel SC_beacon_kyteQuery
/* 07EC */ sw     $a0, 0x0($sp)
/* 07F0 */ sw     $a1, 0x4($sp)
/* 07F4 */ sw     $a2, 0x8($sp)
/* 07F8 */ or     $v0, $zero, $zero
/* 07FC */ jr     $ra
/* 0800 */ nop

# 2: target for flaming
# export 10
glabel SC_beacon_getKyteTargetType
/* 0804 */ sw     $a0, 0x0($sp)
/* 0808 */ addiu  $v0, $zero, 0x2
/* 080C */ jr     $ra
/* 0810 */ nop

# fire sounds and effect 0x100A, sets its lit bit, state 4
glabel SC_beacon_light
/* 0814 */ lui    $gp, 0x0
/* 0818 */ ori    $gp, $gp, 0x0
/* 081C */ nop
/* 0820 */ addiu  $sp, $sp, -0x48
/* 0824 */ sw     $s0, 0x28($sp)
/* 0828 */ or     $s0, $a0, $zero
/* 082C */ sw     $ra, 0x34($sp)
/* 0830 */ sw     $gp, 0x30($sp)
/* 0834 */ sw     $s1, 0x2C($sp)
/* 0838 */ lw     $t6, 0x4C($s0)
/* 083C */ lw     $s1, 0xB8($s0)
/* 0840 */ lw     $t9, GOT_bitTableGet($gp)
/* 0844 */ sw     $t6, 0x40($sp)
/* 0848 */ lh     $a0, 0x10($s1)
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ beqz   $v0, .L9CC
/* 0858 */ lw     $gp, 0x30($sp)
/* 085C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0860 */ sw     $zero, 0x10($sp)
/* 0864 */ sw     $zero, 0x14($sp)
/* 0868 */ lw     $t7, 0x0($t7)
/* 086C */ sw     $zero, 0x18($sp)
/* 0870 */ or     $a0, $s0, $zero
/* 0874 */ lw     $t8, 0x0($t7)
/* 0878 */ addiu  $a1, $zero, 0x50A
/* 087C */ addiu  $a2, $zero, 0x7F
/* 0880 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0884 */ or     $a3, $zero, $zero
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ lw     $gp, 0x30($sp)
/* 0894 */ sw     $zero, 0x10($sp)
/* 0898 */ sw     $zero, 0x14($sp)
/* 089C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 08A0 */ sw     $zero, 0x18($sp)
/* 08A4 */ or     $a0, $s0, $zero
/* 08A8 */ lw     $t0, 0x0($t0)
/* 08AC */ addiu  $a1, $zero, 0x50B
/* 08B0 */ addiu  $a2, $zero, 0x7F
/* 08B4 */ lw     $t1, 0x0($t0)
/* 08B8 */ or     $a3, $zero, $zero
/* 08BC */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ lw     $gp, 0x30($sp)
/* 08CC */ or     $a0, $s0, $zero
/* 08D0 */ lw     $t2, GOT_gDLL_modgfx($gp)
/* 08D4 */ lw     $t2, 0x0($t2)
/* 08D8 */ lw     $t3, 0x0($t2)
/* 08DC */ lw     $t9, 0x2C($t3)  # gDLL_modgfx[10]
/* 08E0 */ jalr   $t9
/* 08E4 */ nop
/* 08E8 */ lw     $gp, 0x30($sp)
/* 08EC */ addiu  $a0, $zero, 0x100A
/* 08F0 */ addiu  $a1, $zero, 0x1
/* 08F4 */ lw     $t9, GOT_dllLoad($gp)
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ addiu  $t4, $zero, -0x1
/* 0904 */ sw     $v0, 0x3C($sp)
/* 0908 */ sw     $t4, 0x10($sp)
/* 090C */ sw     $zero, 0x14($sp)
/* 0910 */ lw     $t5, 0x0($v0)
/* 0914 */ lui    $a3, 0x1
/* 0918 */ lw     $gp, 0x30($sp)
/* 091C */ lw     $t9, 0x4($t5)
/* 0920 */ ori    $a3, $a3, 0x4
/* 0924 */ or     $a0, $s0, $zero
/* 0928 */ addiu  $a1, $zero, 0x2
/* 092C */ jalr   $t9
/* 0930 */ or     $a2, $zero, $zero
/* 0934 */ lw     $gp, 0x30($sp)
/* 0938 */ lw     $a0, 0x3C($sp)
/* 093C */ lw     $t9, GOT_dllFree($gp)
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lbu    $t6, 0xAF($s0)
/* 094C */ lw     $gp, 0x30($sp)
/* 0950 */ addiu  $a1, $zero, 0x1
/* 0954 */ ori    $t7, $t6, 0x8
/* 0958 */ sb     $t7, 0xAF($s0)
/* 095C */ lw     $t9, GOT_bitTableSet($gp)
/* 0960 */ lh     $a0, 0x12($s1)
/* 0964 */ jalr   $t9
/* 0968 */ nop
/* 096C */ lw     $gp, 0x30($sp)
/* 0970 */ addiu  $t8, $zero, 0x4
/* 0974 */ sb     $t8, 0x0($s1)
/* 0978 */ lw     $t1, GOT_gDLL_walkgroups($gp)
/* 097C */ lw     $t0, 0x40($sp)
/* 0980 */ or     $a0, $s0, $zero
/* 0984 */ lw     $t1, 0x0($t1)
/* 0988 */ lhu    $a1, 0x1A($t0)
/* 098C */ lw     $t2, 0x0($t1)
/* 0990 */ lw     $t9, 0x38($t2)  # gDLL_walkgroups[13]
/* 0994 */ jalr   $t9
/* 0998 */ nop
/* 099C */ lw     $gp, 0x30($sp)
/* 09A0 */ sw     $v0, 0xC($s1)
/* 09A4 */ lh     $t3, 0x32($v0)
/* 09A8 */ addiu  $at, $zero, -0x1
/* 09AC */ beql   $t3, $at, .L9D0
/* 09B0 */ lw     $ra, 0x34($sp)
/* 09B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 09B8 */ lh     $a0, 0x32($v0)
/* 09BC */ addiu  $a1, $zero, 0x1
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ lw     $gp, 0x30($sp)
.L9CC:
/* 09CC */ lw     $ra, 0x34($sp)
.L9D0:
/* 09D0 */ lw     $s0, 0x28($sp)
/* 09D4 */ lw     $s1, 0x2C($sp)
/* 09D8 */ jr     $ra
/* 09DC */ addiu  $sp, $sp, 0x48

# sequence callback: flames while lit, light effect while the player is near
glabel SC_beacon_seqCallback
/* 09E0 */ lui    $gp, 0x0
/* 09E4 */ ori    $gp, $gp, 0x0
/* 09E8 */ nop
/* 09EC */ addiu  $sp, $sp, -0x50
/* 09F0 */ sw     $s0, 0x20($sp)
/* 09F4 */ or     $s0, $a0, $zero
/* 09F8 */ sw     $ra, 0x2C($sp)
/* 09FC */ sw     $gp, 0x28($sp)
/* 0A00 */ sw     $s1, 0x24($sp)
/* 0A04 */ sw     $a1, 0x54($sp)
/* 0A08 */ sw     $a2, 0x58($sp)
/* 0A0C */ sw     $a3, 0x5C($sp)
/* 0A10 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A14 */ jalr   $t9
/* 0A18 */ nop
/* 0A1C */ lw     $t6, 0x4C($s0)
/* 0A20 */ lw     $s1, 0xB8($s0)
/* 0A24 */ lw     $gp, 0x28($sp)
/* 0A28 */ sw     $t6, 0x3C($sp)
/* 0A2C */ lbu    $t7, 0x1($s1)
/* 0A30 */ addiu  $a1, $s0, 0x18
/* 0A34 */ addiu  $a0, $v0, 0x18
/* 0A38 */ ori    $t8, $t7, 0x1
/* 0A3C */ sb     $t8, 0x1($s1)
/* 0A40 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0A44 */ sw     $a1, 0x34($sp)
/* 0A48 */ jalr   $t9
/* 0A4C */ nop
/* 0A50 */ lw     $t9, 0x3C($sp)
/* 0A54 */ lw     $gp, 0x28($sp)
/* 0A58 */ or     $a0, $zero, $zero
/* 0A5C */ lbu    $v0, 0x18($t9)
/* 0A60 */ multu  $v0, $v0
/* 0A64 */ mflo   $t0
/* 0A68 */ mtc1   $t0, $f4
/* 0A6C */ nop
/* 0A70 */ cvt.s.w $f6, $f4
/* 0A74 */ c.le.s $f0, $f6
/* 0A78 */ nop
/* 0A7C */ bc1fl  .LA8C
/* 0A80 */ lbu    $v1, 0x0($s1)
/* 0A84 */ addiu  $a0, $zero, 0x1
/* 0A88 */ lbu    $v1, 0x0($s1)
.LA8C:
/* 0A8C */ andi   $t1, $a0, 0xFF
/* 0A90 */ addiu  $at, $zero, 0x3
/* 0A94 */ beq    $v1, $at, .LAB0
/* 0A98 */ or     $a0, $t1, $zero
/* 0A9C */ addiu  $at, $zero, 0x4
/* 0AA0 */ beq    $v1, $at, .LB64
/* 0AA4 */ nop
/* 0AA8 */ b      .LC30
/* 0AAC */ lbu    $t8, 0x1($s1)
.LAB0:
/* 0AB0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0AB4 */ jalr   $t9
/* 0AB8 */ nop
/* 0ABC */ lw     $gp, 0x28($sp)
/* 0AC0 */ addiu  $a0, $v0, 0x18
/* 0AC4 */ lw     $a1, 0x34($sp)
/* 0AC8 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0ACC */ jalr   $t9
/* 0AD0 */ nop
/* 0AD4 */ lw     $gp, 0x28($sp)
/* 0AD8 */ lw     $at, GOT_ro($gp)
/* 0ADC */ lwc1   $f8, %lo(ro_38)($at)
/* 0AE0 */ c.le.s $f0, $f8
/* 0AE4 */ nop
/* 0AE8 */ bc1fl  .LC30
/* 0AEC */ lbu    $t8, 0x1($s1)
/* 0AF0 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0AF4 */ addiu  $t2, $zero, -0x1
/* 0AF8 */ sw     $t2, 0x10($sp)
/* 0AFC */ lw     $t3, 0x0($t3)
/* 0B00 */ sw     $zero, 0x14($sp)
/* 0B04 */ or     $a0, $s0, $zero
/* 0B08 */ lw     $t4, 0x0($t3)
/* 0B0C */ addiu  $a1, $zero, 0x425
/* 0B10 */ or     $a2, $zero, $zero
/* 0B14 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0B18 */ addiu  $a3, $zero, 0x2
/* 0B1C */ jalr   $t9
/* 0B20 */ nop
/* 0B24 */ lw     $gp, 0x28($sp)
/* 0B28 */ addiu  $t5, $zero, -0x1
/* 0B2C */ sw     $t5, 0x10($sp)
/* 0B30 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0B34 */ sw     $zero, 0x14($sp)
/* 0B38 */ or     $a0, $s0, $zero
/* 0B3C */ lw     $t6, 0x0($t6)
/* 0B40 */ addiu  $a1, $zero, 0x426
/* 0B44 */ or     $a2, $zero, $zero
/* 0B48 */ lw     $t7, 0x0($t6)
/* 0B4C */ addiu  $a3, $zero, 0x2
/* 0B50 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0B54 */ jalr   $t9
/* 0B58 */ nop
/* 0B5C */ b      .LC2C
/* 0B60 */ lw     $gp, 0x28($sp)
.LB64:
/* 0B64 */ beql   $a0, $zero, .LB7C
/* 0B68 */ lbu    $v0, 0x1($s1)
/* 0B6C */ lbu    $t8, 0x1($s1)
/* 0B70 */ ori    $t0, $t8, 0x2
/* 0B74 */ sb     $t0, 0x1($s1)
/* 0B78 */ lbu    $v0, 0x1($s1)
.LB7C:
/* 0B7C */ andi   $t1, $v0, 0x2
/* 0B80 */ beqz   $t1, .LBBC
/* 0B84 */ or     $v0, $t1, $zero
/* 0B88 */ lbu    $t2, 0x2($s1)
/* 0B8C */ or     $a0, $s0, $zero
/* 0B90 */ or     $a1, $s0, $zero
/* 0B94 */ andi   $t3, $t2, 0x2
/* 0B98 */ bnez   $t3, .LBBC
/* 0B9C */ addiu  $a2, $zero, 0x59
/* 0BA0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0BA4 */ or     $a3, $zero, $zero
/* 0BA8 */ sw     $zero, 0x10($sp)
/* 0BAC */ jalr   $t9
/* 0BB0 */ sw     $zero, 0x14($sp)
/* 0BB4 */ b      .LBF4
/* 0BB8 */ lw     $gp, 0x28($sp)
.LBBC:
/* 0BBC */ bnez   $v0, .LBF4
/* 0BC0 */ nop
/* 0BC4 */ lbu    $t4, 0x2($s1)
/* 0BC8 */ or     $a0, $s0, $zero
/* 0BCC */ or     $a1, $s0, $zero
/* 0BD0 */ andi   $t5, $t4, 0x2
/* 0BD4 */ beqz   $t5, .LBF4
/* 0BD8 */ addiu  $a2, $zero, 0x5A
/* 0BDC */ lw     $t9, GOT_envLightFxStart($gp)
/* 0BE0 */ or     $a3, $zero, $zero
/* 0BE4 */ sw     $zero, 0x10($sp)
/* 0BE8 */ jalr   $t9
/* 0BEC */ sw     $zero, 0x14($sp)
/* 0BF0 */ lw     $gp, 0x28($sp)
.LBF4:
/* 0BF4 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0BF8 */ addiu  $t6, $zero, -0x1
/* 0BFC */ sw     $t6, 0x10($sp)
/* 0C00 */ lw     $t7, 0x0($t7)
/* 0C04 */ sw     $zero, 0x14($sp)
/* 0C08 */ or     $a0, $s0, $zero
/* 0C0C */ lw     $t9, 0x0($t7)
/* 0C10 */ addiu  $a1, $zero, 0x425
/* 0C14 */ or     $a2, $zero, $zero
/* 0C18 */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 0C1C */ addiu  $a3, $zero, 0x2
/* 0C20 */ jalr   $t9
/* 0C24 */ nop
/* 0C28 */ lw     $gp, 0x28($sp)
.LC2C:
/* 0C2C */ lbu    $t8, 0x1($s1)
.LC30:
/* 0C30 */ or     $v0, $zero, $zero
/* 0C34 */ sb     $t8, 0x2($s1)
/* 0C38 */ lw     $ra, 0x2C($sp)
/* 0C3C */ lw     $s0, 0x20($sp)
/* 0C40 */ lw     $s1, 0x24($sp)
/* 0C44 */ jr     $ra
/* 0C48 */ addiu  $sp, $sp, 0x50
/* 0C4C */ nop

dll_rodata
ro_0:
    .asciz "Error romdef ident no known!\n"
    .balign 4
jtbl_20:
    .gpword .L220
    .gpword .L288
    .gpword .L2D8
    .gpword .L35C
    .gpword .L410
ro_34:
    .word 0x451C4000  # 2500f
ro_38:
    .word 0x451C4000  # 2500f
    .word 0x00000000
