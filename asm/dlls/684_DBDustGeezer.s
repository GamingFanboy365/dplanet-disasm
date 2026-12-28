# DLL 684 (id 0x81DB): DBDustGeezer (objects: DBDustGeezer)
# text 0xCB0, rodata 0x90, data 0x0, bss 0x0
.include "dll.inc"

dll_header 10, 1, 0
dll_ctor   DBDustGeezer_ctor
dll_dtor   DBDustGeezer_dtor
dll_export DBDustGeezer_setup  # 0
dll_export DBDustGeezer_control  # 1
dll_export DBDustGeezer_update  # 2
dll_export DBDustGeezer_print  # 3
dll_export DBDustGeezer_free  # 4
dll_export DBDustGeezer_getModelFlags  # 5
dll_export DBDustGeezer_getStateSize  # 6
dll_export DBDustGeezer_startBurst  # 7
dll_export DBDustGeezer_isState1  # 8
dll_export DBDustGeezer_returnZeroExport9  # 9
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import objSetAnim, 0x18
got_import mathRnd, 0x1C
got_import gDLL_amsfx, 0x20
got_import bitTableSet, 0x24
got_import gDLL_partfx, 0x28
got_import objGetPlayer, 0x2C
got_import objGetSidekick, 0x30
got_import vec3fDistanceSquared, 0x34
got_import D_8008C950, 0x38
got_import D_8008C958, 0x3C
got_import objAdvanceAnim, 0x40
got_import objDrawModel, 0x44
got_import objFreeObjectType, 0x48
got_import objFreeObject, 0x4C
got_import objNewPlacement, 0x50
got_import objSetupObject, 0x54
got_import objFindTexture, 0x58
dll_gp_relocs
    .word DBDustGeezer_setup
    .word DBDustGeezer_control
    .word DBDustGeezer_print
    .word DBDustGeezer_free
    .word DBDustGeezer_startBurst
    .word DBDustGeezer_throwDust
    .word DBDustGeezer_createDust
    .word DBDustGeezer_scrollTexture
dll_data_relocs
dll_got_end

dll_text

glabel DBDustGeezer_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBDustGeezer_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBDustGeezer_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s3, 0x20($sp)
/* 002C */ sw     $s0, 0x14($sp)
/* 0030 */ or     $s0, $a2, $zero
/* 0034 */ or     $s3, $a0, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $s4, 0x24($sp)
/* 0044 */ sw     $s2, 0x1C($sp)
/* 0048 */ sw     $s1, 0x18($sp)
/* 004C */ sw     $a1, 0x34($sp)
/* 0050 */ lw     $t9, GOT_bitTableGet($gp)
/* 0054 */ lw     $t6, 0x34($sp)
/* 0058 */ lw     $s4, 0xB8($s3)
/* 005C */ jalr   $t9
/* 0060 */ lh     $a0, 0x20($t6)
/* 0064 */ beqz   $v0, .L78
/* 0068 */ lw     $gp, 0x28($sp)
/* 006C */ addiu  $t7, $zero, 0x2
/* 0070 */ b      .L7C
/* 0074 */ sb     $t7, 0x34($s4)
.L78:
/* 0078 */ sb     $zero, 0x34($s4)
.L7C:
/* 007C */ bnez   $s0, .LB8
/* 0080 */ or     $s1, $s4, $zero
/* 0084 */ or     $s0, $zero, $zero
/* 0088 */ addiu  $s2, $zero, 0x8
.L8C:
/* 008C */ lw     $t9, GOT_text($gp)
/* 0090 */ or     $a0, $s3, $zero
/* 0094 */ addiu  $a1, $zero, 0x353
/* 0098 */ addiu  $t9, $t9, %lo(DBDustGeezer_createDust)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ addiu  $s0, $s0, 0x1
/* 00A8 */ lw     $gp, 0x28($sp)
/* 00AC */ addiu  $s1, $s1, 0x4
/* 00B0 */ bne    $s0, $s2, .L8C
/* 00B4 */ sw     $v0, -0x4($s1)
.LB8:
/* 00B8 */ lw     $t9, GOT_objAddObjectType($gp)
/* 00BC */ or     $a0, $s3, $zero
/* 00C0 */ addiu  $a1, $zero, 0x2C
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lw     $gp, 0x28($sp)
/* 00D0 */ or     $a0, $s3, $zero
/* 00D4 */ addiu  $a1, $zero, 0x33
/* 00D8 */ lw     $t9, GOT_objAddObjectType($gp)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x28($sp)
/* 00E8 */ sb     $zero, 0x35($s4)
/* 00EC */ sw     $zero, 0x2C($s4)
/* 00F0 */ lw     $t8, 0x34($sp)
/* 00F4 */ lui    $at, 0x3F00
/* 00F8 */ mtc1   $at, $f6
/* 00FC */ lb     $t9, 0x19($t8)
/* 0100 */ or     $a0, $s3, $zero
/* 0104 */ or     $a1, $zero, $zero
/* 0108 */ sw     $t9, 0x20($s4)
/* 010C */ lw     $t0, 0x50($s3)
/* 0110 */ addiu  $a2, $zero, 0x0
/* 0114 */ or     $a3, $zero, $zero
/* 0118 */ lwc1   $f4, 0x4($t0)
/* 011C */ mul.s  $f8, $f4, $f6
/* 0120 */ swc1   $f8, 0x8($s3)
/* 0124 */ lw     $t9, GOT_objSetAnim($gp)
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x28($sp)
/* 0134 */ lw     $ra, 0x2C($sp)
/* 0138 */ lw     $s0, 0x14($sp)
/* 013C */ lw     $s1, 0x18($sp)
/* 0140 */ lw     $s2, 0x1C($sp)
/* 0144 */ lw     $s3, 0x20($sp)
/* 0148 */ lw     $s4, 0x24($sp)
/* 014C */ jr     $ra
/* 0150 */ addiu  $sp, $sp, 0x30

# export 1
glabel DBDustGeezer_control
/* 0154 */ lui    $gp, 0x0
/* 0158 */ ori    $gp, $gp, 0x0
/* 015C */ nop
/* 0160 */ addiu  $sp, $sp, -0x68
/* 0164 */ sw     $s0, 0x24($sp)
/* 0168 */ or     $s0, $a0, $zero
/* 016C */ sw     $ra, 0x2C($sp)
/* 0170 */ sw     $gp, 0x28($sp)
/* 0174 */ lw     $v1, 0xB8($s0)
/* 0178 */ lw     $a2, 0x4C($s0)
/* 017C */ addiu  $at, $zero, 0x1
/* 0180 */ lbu    $v0, 0x34($v1)
/* 0184 */ beql   $v0, $zero, .L1A8
/* 0188 */ lbu    $t6, 0x35($v1)
/* 018C */ beq    $v0, $at, .L424
/* 0190 */ addiu  $at, $zero, 0x2
/* 0194 */ beq    $v0, $at, .L4D4
/* 0198 */ nop
/* 019C */ b      .L4D4
/* 01A0 */ nop
/* 01A4 */ lbu    $t6, 0x35($v1)
.L1A8:
/* 01A8 */ or     $a0, $zero, $zero
/* 01AC */ andi   $t7, $t6, 0x1
/* 01B0 */ beqz   $t7, .L3A0
/* 01B4 */ nop
/* 01B8 */ lw     $t9, GOT_mathRnd($gp)
/* 01BC */ addiu  $a1, $zero, 0x5
/* 01C0 */ sw     $v1, 0x60($sp)
/* 01C4 */ jalr   $t9
/* 01C8 */ sw     $a2, 0x64($sp)
/* 01CC */ lw     $gp, 0x28($sp)
/* 01D0 */ bnez   $v0, .L2DC
/* 01D4 */ lw     $v1, 0x60($sp)
/* 01D8 */ lw     $t9, GOT_text($gp)
/* 01DC */ or     $a0, $s0, $zero
/* 01E0 */ sw     $v1, 0x60($sp)
/* 01E4 */ addiu  $t9, $t9, %lo(DBDustGeezer_throwDust)
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x28($sp)
/* 01F4 */ lw     $v1, 0x60($sp)
/* 01F8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 01FC */ lw     $a0, 0x2C($v1)
/* 0200 */ sw     $v1, 0x60($sp)
/* 0204 */ lw     $t8, 0x0($t8)
/* 0208 */ lw     $t9, 0x0($t8)
/* 020C */ lw     $t9, 0x24($t9)  # gDLL_amsfx[8]
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ lw     $gp, 0x28($sp)
/* 021C */ beqz   $v0, .L24C
/* 0220 */ lw     $v1, 0x60($sp)
/* 0224 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0228 */ lw     $a0, 0x2C($v1)
/* 022C */ sw     $v1, 0x60($sp)
/* 0230 */ lw     $t0, 0x0($t0)
/* 0234 */ lw     $t1, 0x0($t0)
/* 0238 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x28($sp)
/* 0248 */ lw     $v1, 0x60($sp)
.L24C:
/* 024C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0250 */ sw     $zero, 0x10($sp)
/* 0254 */ sw     $zero, 0x14($sp)
/* 0258 */ lw     $t2, 0x0($t2)
/* 025C */ sw     $zero, 0x18($sp)
/* 0260 */ sw     $v1, 0x60($sp)
/* 0264 */ lw     $t3, 0x0($t2)
/* 0268 */ or     $a0, $s0, $zero
/* 026C */ addiu  $a1, $zero, 0xA21
/* 0270 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0274 */ addiu  $a2, $zero, 0x7F
/* 0278 */ or     $a3, $zero, $zero
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $v1, 0x60($sp)
/* 0288 */ lw     $gp, 0x28($sp)
/* 028C */ lw     $t4, 0x24($v1)
/* 0290 */ addiu  $t5, $t4, -0x1
/* 0294 */ bnez   $t5, .L2DC
/* 0298 */ sw     $t5, 0x24($v1)
/* 029C */ lbu    $t7, 0x35($v1)
/* 02A0 */ or     $a1, $zero, $zero
/* 02A4 */ andi   $t8, $t7, 0xFFFE
/* 02A8 */ sb     $t8, 0x35($v1)
/* 02AC */ lw     $t0, 0x64($sp)
/* 02B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 02B4 */ lh     $a0, 0x20($t0)
/* 02B8 */ jalr   $t9
/* 02BC */ sw     $v1, 0x60($sp)
/* 02C0 */ lw     $v1, 0x60($sp)
/* 02C4 */ lw     $gp, 0x28($sp)
/* 02C8 */ addiu  $t1, $zero, 0x1
/* 02CC */ sb     $t1, 0x34($v1)
/* 02D0 */ lw     $t2, 0x64($sp)
/* 02D4 */ lh     $t3, 0x1A($t2)
/* 02D8 */ sw     $t3, 0x28($v1)
.L2DC:
/* 02DC */ lw     $t9, GOT_mathRnd($gp)
/* 02E0 */ addiu  $a0, $zero, -0x14
/* 02E4 */ addiu  $a1, $zero, 0x14
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ lw     $gp, 0x28($sp)
/* 02F4 */ mtc1   $v0, $f4
/* 02F8 */ addiu  $a0, $zero, 0x14
/* 02FC */ lw     $at, GOT_ro($gp)
/* 0300 */ cvt.s.w $f6, $f4
/* 0304 */ lw     $t9, GOT_mathRnd($gp)
/* 0308 */ lwc1   $f8, %lo(ro_58)($at)
/* 030C */ addiu  $a1, $zero, 0x50
/* 0310 */ mul.s  $f10, $f6, $f8
/* 0314 */ jalr   $t9
/* 0318 */ swc1   $f10, 0x4C($sp)
/* 031C */ lw     $gp, 0x28($sp)
/* 0320 */ mtc1   $v0, $f16
/* 0324 */ addiu  $a0, $zero, -0x14
/* 0328 */ lw     $at, GOT_ro($gp)
/* 032C */ cvt.s.w $f18, $f16
/* 0330 */ lw     $t9, GOT_mathRnd($gp)
/* 0334 */ lwc1   $f4, %lo(ro_5C)($at)
/* 0338 */ addiu  $a1, $zero, 0x14
/* 033C */ mul.s  $f6, $f18, $f4
/* 0340 */ jalr   $t9
/* 0344 */ swc1   $f6, 0x54($sp)
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ mtc1   $v0, $f8
/* 0350 */ addiu  $t9, $zero, -0x1
/* 0354 */ lw     $at, GOT_ro($gp)
/* 0358 */ cvt.s.w $f10, $f8
/* 035C */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0360 */ lwc1   $f16, %lo(ro_60)($at)
/* 0364 */ sw     $t9, 0x10($sp)
/* 0368 */ lw     $t4, 0x0($t4)
/* 036C */ sw     $zero, 0x14($sp)
/* 0370 */ mul.s  $f18, $f10, $f16
/* 0374 */ or     $a0, $s0, $zero
/* 0378 */ addiu  $a1, $zero, 0x3C3
/* 037C */ addiu  $a2, $sp, 0x40
/* 0380 */ or     $a3, $zero, $zero
/* 0384 */ swc1   $f18, 0x50($sp)
/* 0388 */ lw     $t5, 0x0($t4)
/* 038C */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ b      .L4D4
/* 039C */ lw     $gp, 0x28($sp)
.L3A0:
/* 03A0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lw     $gp, 0x28($sp)
/* 03B0 */ sw     $v0, 0x3C($sp)
/* 03B4 */ lw     $t9, GOT_objGetSidekick($gp)
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ beqz   $v0, .L4D4
/* 03C4 */ lw     $gp, 0x28($sp)
/* 03C8 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 03CC */ lw     $a1, 0x3C($sp)
/* 03D0 */ addiu  $a0, $s0, 0x18
/* 03D4 */ sw     $v0, 0x38($sp)
/* 03D8 */ jalr   $t9
/* 03DC */ addiu  $a1, $a1, 0x18
/* 03E0 */ lw     $gp, 0x28($sp)
/* 03E4 */ lw     $a2, 0x38($sp)
/* 03E8 */ lw     $at, GOT_ro($gp)
/* 03EC */ lwc1   $f4, %lo(ro_64)($at)
/* 03F0 */ c.le.s $f0, $f4
/* 03F4 */ nop
/* 03F8 */ bc1f   .L4D4
/* 03FC */ nop
/* 0400 */ lw     $t6, 0x68($a2)
/* 0404 */ or     $a0, $a2, $zero
/* 0408 */ addiu  $a1, $zero, 0x1
/* 040C */ lw     $t7, 0x0($t6)
/* 0410 */ lw     $t9, 0x3C($t7)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ b      .L4D4
/* 0420 */ lw     $gp, 0x28($sp)
.L424:
/* 0424 */ lw     $t0, GOT_D_8008C950($gp)
/* 0428 */ lw     $t8, 0x28($v1)
/* 042C */ lbu    $t0, 0x0($t0)
/* 0430 */ subu   $t1, $t8, $t0
/* 0434 */ bgez   $t1, .L45C
/* 0438 */ sw     $t1, 0x28($v1)
/* 043C */ lw     $t9, GOT_bitTableSet($gp)
/* 0440 */ lh     $a0, 0x20($a2)
/* 0444 */ sw     $v1, 0x60($sp)
/* 0448 */ jalr   $t9
/* 044C */ addiu  $a1, $zero, 0x1
/* 0450 */ lw     $v1, 0x60($sp)
/* 0454 */ lw     $gp, 0x28($sp)
/* 0458 */ sb     $zero, 0x34($v1)
.L45C:
/* 045C */ lw     $t3, 0x50($s0)
/* 0460 */ lui    $at, 0x3F00
/* 0464 */ mtc1   $at, $f8
/* 0468 */ lwc1   $f6, 0x4($t3)
/* 046C */ lwc1   $f2, 0x8($s0)
/* 0470 */ mul.s  $f0, $f6, $f8
/* 0474 */ c.lt.s $f0, $f2
/* 0478 */ nop
/* 047C */ bc1f   .L4D4
/* 0480 */ nop
/* 0484 */ lw     $t4, GOT_D_8008C950($gp)
/* 0488 */ lw     $at, GOT_ro($gp)
/* 048C */ lbu    $t4, 0x0($t4)
/* 0490 */ lwc1   $f10, %lo(ro_68)($at)
/* 0494 */ lui    $at, 0x4F80
/* 0498 */ mtc1   $t4, $f16
/* 049C */ bgez   $t4, .L4B0
/* 04A0 */ cvt.s.w $f18, $f16
/* 04A4 */ mtc1   $at, $f4
/* 04A8 */ nop
/* 04AC */ add.s  $f18, $f18, $f4
.L4B0:
/* 04B0 */ mul.s  $f6, $f10, $f18
/* 04B4 */ lui    $at, 0x3F80
/* 04B8 */ mtc1   $at, $f8
/* 04BC */ lh     $t5, 0x0($s0)
/* 04C0 */ addiu  $t6, $t5, 0x200
/* 04C4 */ sub.s  $f16, $f8, $f6
/* 04C8 */ sh     $t6, 0x0($s0)
/* 04CC */ mul.s  $f4, $f2, $f16
/* 04D0 */ swc1   $f4, 0x8($s0)
.L4D4:
/* 04D4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 04D8 */ lw     $a2, GOT_D_8008C958($gp)
/* 04DC */ lui    $a1, 0x3C44
/* 04E0 */ ori    $a1, $a1, 0x9BA6
/* 04E4 */ or     $a0, $s0, $zero
/* 04E8 */ or     $a3, $zero, $zero
/* 04EC */ jalr   $t9
/* 04F0 */ lw     $a2, 0x0($a2)
/* 04F4 */ beqz   $v0, .L56C
/* 04F8 */ lw     $gp, 0x28($sp)
/* 04FC */ lw     $t7, 0x50($s0)
/* 0500 */ lui    $at, 0x3F00
/* 0504 */ mtc1   $at, $f18
/* 0508 */ lwc1   $f10, 0x4($t7)
/* 050C */ or     $a0, $s0, $zero
/* 0510 */ or     $a1, $zero, $zero
/* 0514 */ mul.s  $f8, $f10, $f18
/* 0518 */ addiu  $a2, $zero, 0x0
/* 051C */ or     $a3, $zero, $zero
/* 0520 */ swc1   $f8, 0x8($s0)
/* 0524 */ lw     $t9, GOT_objSetAnim($gp)
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $gp, 0x28($sp)
/* 0534 */ sw     $zero, 0x10($sp)
/* 0538 */ sw     $zero, 0x14($sp)
/* 053C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0540 */ sw     $zero, 0x18($sp)
/* 0544 */ or     $a0, $s0, $zero
/* 0548 */ lw     $t9, 0x0($t9)
/* 054C */ addiu  $a1, $zero, 0xA20
/* 0550 */ addiu  $a2, $zero, 0x7F
/* 0554 */ lw     $t8, 0x0($t9)
/* 0558 */ or     $a3, $zero, $zero
/* 055C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0560 */ jalr   $t9
/* 0564 */ nop
/* 0568 */ lw     $gp, 0x28($sp)
.L56C:
/* 056C */ lw     $t9, GOT_mathRnd($gp)
/* 0570 */ or     $a0, $zero, $zero
/* 0574 */ addiu  $a1, $zero, 0xA
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ bnez   $v0, .L5C0
/* 0584 */ lw     $gp, 0x28($sp)
/* 0588 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 058C */ addiu  $t0, $zero, -0x1
/* 0590 */ sw     $t0, 0x10($sp)
/* 0594 */ lw     $t1, 0x0($t1)
/* 0598 */ sw     $zero, 0x14($sp)
/* 059C */ or     $a0, $s0, $zero
/* 05A0 */ lw     $t2, 0x0($t1)
/* 05A4 */ addiu  $a1, $zero, 0x3BE
/* 05A8 */ or     $a2, $zero, $zero
/* 05AC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 05B0 */ or     $a3, $zero, $zero
/* 05B4 */ jalr   $t9
/* 05B8 */ nop
/* 05BC */ lw     $gp, 0x28($sp)
.L5C0:
/* 05C0 */ lw     $t9, GOT_text($gp)
/* 05C4 */ or     $a0, $s0, $zero
/* 05C8 */ addiu  $t9, $t9, %lo(DBDustGeezer_scrollTexture)
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ lw     $gp, 0x28($sp)
/* 05D8 */ lw     $ra, 0x2C($sp)
/* 05DC */ lw     $s0, 0x24($sp)
/* 05E0 */ addiu  $sp, $sp, 0x68
/* 05E4 */ jr     $ra
/* 05E8 */ nop

# export 2
glabel DBDustGeezer_update
/* 05EC */ sw     $a0, 0x0($sp)
/* 05F0 */ jr     $ra
/* 05F4 */ nop

# export 3
glabel DBDustGeezer_print
/* 05F8 */ lui    $gp, 0x0
/* 05FC */ ori    $gp, $gp, 0x0
/* 0600 */ nop
/* 0604 */ addiu  $sp, $sp, -0x28
/* 0608 */ sw     $ra, 0x24($sp)
/* 060C */ sw     $gp, 0x20($sp)
/* 0610 */ lb     $t6, 0x3F($sp)
/* 0614 */ lw     $v0, 0xB8($a0)
/* 0618 */ beql   $t6, $zero, .L654
/* 061C */ lw     $ra, 0x24($sp)
/* 0620 */ lbu    $t7, 0x34($v0)
/* 0624 */ addiu  $at, $zero, 0x2
/* 0628 */ lw     $t8, 0x38($sp)
/* 062C */ beql   $t7, $at, .L654
/* 0630 */ lw     $ra, 0x24($sp)
/* 0634 */ lw     $t9, GOT_objDrawModel($gp)
/* 0638 */ lui    $at, 0x3F80
/* 063C */ mtc1   $at, $f18
/* 0640 */ sw     $t8, 0x10($sp)
/* 0644 */ jalr   $t9
/* 0648 */ swc1   $f18, 0x14($sp)
/* 064C */ lw     $gp, 0x20($sp)
/* 0650 */ lw     $ra, 0x24($sp)
.L654:
/* 0654 */ addiu  $sp, $sp, 0x28
/* 0658 */ jr     $ra
/* 065C */ nop

# export 4
glabel DBDustGeezer_free
/* 0660 */ lui    $gp, 0x0
/* 0664 */ ori    $gp, $gp, 0x0
/* 0668 */ nop
/* 066C */ addiu  $sp, $sp, -0x28
/* 0670 */ sw     $s0, 0x14($sp)
/* 0674 */ or     $s0, $a1, $zero
/* 0678 */ sw     $ra, 0x24($sp)
/* 067C */ sw     $gp, 0x20($sp)
/* 0680 */ sw     $s2, 0x1C($sp)
/* 0684 */ sw     $s1, 0x18($sp)
/* 0688 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 068C */ lw     $s2, 0xB8($a0)
/* 0690 */ sw     $a0, 0x28($sp)
/* 0694 */ jalr   $t9
/* 0698 */ addiu  $a1, $zero, 0x2C
/* 069C */ lw     $a0, 0x2C($s2)
/* 06A0 */ lw     $gp, 0x20($sp)
/* 06A4 */ beql   $a0, $zero, .L6CC
/* 06A8 */ lw     $a0, 0x30($s2)
/* 06AC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 06B0 */ lw     $t6, 0x0($t6)
/* 06B4 */ lw     $t7, 0x0($t6)
/* 06B8 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ lw     $gp, 0x20($sp)
/* 06C8 */ lw     $a0, 0x30($s2)
.L6CC:
/* 06CC */ beqz   $a0, .L6F0
/* 06D0 */ nop
/* 06D4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 06D8 */ lw     $t8, 0x0($t8)
/* 06DC */ lw     $t0, 0x0($t8)
/* 06E0 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lw     $gp, 0x20($sp)
.L6F0:
/* 06F0 */ bnez   $s0, .L720
/* 06F4 */ or     $s1, $s2, $zero
/* 06F8 */ or     $s0, $zero, $zero
/* 06FC */ addiu  $s2, $zero, 0x20
.L700:
/* 0700 */ lw     $t9, GOT_objFreeObject($gp)
/* 0704 */ lw     $a0, 0x0($s1)
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ addiu  $s0, $s0, 0x4
/* 0714 */ addiu  $s1, $s1, 0x4
/* 0718 */ bne    $s0, $s2, .L700
/* 071C */ lw     $gp, 0x20($sp)
.L720:
/* 0720 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0724 */ lw     $a0, 0x28($sp)
/* 0728 */ addiu  $a1, $zero, 0x33
/* 072C */ jalr   $t9
/* 0730 */ nop
/* 0734 */ lw     $gp, 0x20($sp)
/* 0738 */ lw     $ra, 0x24($sp)
/* 073C */ lw     $s0, 0x14($sp)
/* 0740 */ lw     $s1, 0x18($sp)
/* 0744 */ lw     $s2, 0x1C($sp)
/* 0748 */ jr     $ra
/* 074C */ addiu  $sp, $sp, 0x28

# export 5
glabel DBDustGeezer_getModelFlags
/* 0750 */ sw     $a0, 0x0($sp)
/* 0754 */ or     $v0, $zero, $zero
/* 0758 */ jr     $ra
/* 075C */ nop

# export 6
glabel DBDustGeezer_getStateSize
/* 0760 */ sw     $a0, 0x0($sp)
/* 0764 */ sw     $a1, 0x4($sp)
/* 0768 */ addiu  $v0, $zero, 0x38
/* 076C */ jr     $ra
/* 0770 */ nop

# export 7; plays animation 1 at size 1.5 with a sound
# export 7
glabel DBDustGeezer_startBurst
/* 0774 */ lui    $gp, 0x0
/* 0778 */ ori    $gp, $gp, 0x0
/* 077C */ nop
/* 0780 */ addiu  $sp, $sp, -0x38
/* 0784 */ sw     $ra, 0x2C($sp)
/* 0788 */ sw     $gp, 0x28($sp)
/* 078C */ sw     $a1, 0x3C($sp)
/* 0790 */ lw     $t6, 0x4C($a0)
/* 0794 */ lw     $v0, 0xB8($a0)
/* 0798 */ sw     $t6, 0x30($sp)
/* 079C */ lw     $t7, 0x24($v0)
/* 07A0 */ bnel   $t7, $zero, .L848
/* 07A4 */ mtc1   $zero, $f0
/* 07A8 */ lbu    $t8, 0x34($v0)
/* 07AC */ addiu  $at, $zero, 0x1
/* 07B0 */ beql   $t8, $at, .L848
/* 07B4 */ mtc1   $zero, $f0
/* 07B8 */ lbu    $t9, 0x35($v0)
/* 07BC */ addiu  $a1, $zero, 0x1
/* 07C0 */ addiu  $a2, $zero, 0x0
/* 07C4 */ ori    $t0, $t9, 0x1
/* 07C8 */ sb     $t0, 0x35($v0)
/* 07CC */ lw     $t9, GOT_objSetAnim($gp)
/* 07D0 */ sw     $a0, 0x38($sp)
/* 07D4 */ sw     $v0, 0x34($sp)
/* 07D8 */ jalr   $t9
/* 07DC */ or     $a3, $zero, $zero
/* 07E0 */ lw     $gp, 0x28($sp)
/* 07E4 */ sw     $zero, 0x10($sp)
/* 07E8 */ sw     $zero, 0x14($sp)
/* 07EC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 07F0 */ sw     $zero, 0x18($sp)
/* 07F4 */ lw     $a0, 0x38($sp)
/* 07F8 */ lw     $t1, 0x0($t1)
/* 07FC */ addiu  $a1, $zero, 0xA22
/* 0800 */ addiu  $a2, $zero, 0x7F
/* 0804 */ lw     $t2, 0x0($t1)
/* 0808 */ or     $a3, $zero, $zero
/* 080C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0810 */ jalr   $t9
/* 0814 */ nop
/* 0818 */ lw     $a0, 0x38($sp)
/* 081C */ lui    $at, 0x3FC0
/* 0820 */ mtc1   $at, $f6
/* 0824 */ lwc1   $f4, 0x8($a0)
/* 0828 */ lw     $v0, 0x34($sp)
/* 082C */ lw     $gp, 0x28($sp)
/* 0830 */ mul.s  $f8, $f4, $f6
/* 0834 */ swc1   $f8, 0x8($a0)
/* 0838 */ lw     $t3, 0x30($sp)
/* 083C */ lh     $t4, 0x1C($t3)
/* 0840 */ sw     $t4, 0x24($v0)
/* 0844 */ mtc1   $zero, $f0
.L848:
/* 0848 */ lw     $ra, 0x2C($sp)
/* 084C */ jr     $ra
/* 0850 */ addiu  $sp, $sp, 0x38

# export 8; true in state 1 (closed, waits before it blows again)
# export 8
glabel DBDustGeezer_isState1
/* 0854 */ lw     $v1, 0xB8($a0)
/* 0858 */ lbu    $v0, 0x34($v1)
/* 085C */ xori   $t6, $v0, 0x1
/* 0860 */ sltiu  $t6, $t6, 0x1
/* 0864 */ andi   $v0, $t6, 0xFF
/* 0868 */ jr     $ra
/* 086C */ nop

# returns 0
# export 9
glabel DBDustGeezer_returnZeroExport9
/* 0870 */ sw     $a0, 0x0($sp)
/* 0874 */ or     $v0, $zero, $zero
/* 0878 */ jr     $ra
/* 087C */ nop

# first free one of its eight DBbonedust is thrown in a random direction, plus particles
glabel DBDustGeezer_throwDust
/* 0880 */ lui    $gp, 0x0
/* 0884 */ ori    $gp, $gp, 0x0
/* 0888 */ nop
/* 088C */ addiu  $sp, $sp, -0x78
/* 0890 */ sw     $ra, 0x34($sp)
/* 0894 */ sw     $gp, 0x30($sp)
/* 0898 */ sw     $s3, 0x2C($sp)
/* 089C */ sw     $s2, 0x28($sp)
/* 08A0 */ sw     $s1, 0x24($sp)
/* 08A4 */ sw     $s0, 0x20($sp)
/* 08A8 */ sw     $a0, 0x78($sp)
/* 08AC */ lw     $t6, 0x78($sp)
/* 08B0 */ or     $s0, $zero, $zero
/* 08B4 */ lw     $s2, 0xB8($t6)
/* 08B8 */ lw     $a0, 0x0($s2)
/* 08BC */ lw     $t7, 0x68($a0)
/* 08C0 */ lw     $t8, 0x0($t7)
/* 08C4 */ lw     $t9, 0x20($t8)
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ bnez   $v0, .L90C
/* 08D4 */ lw     $gp, 0x30($sp)
.L8D8:
/* 08D8 */ addiu  $s0, $s0, 0x1
/* 08DC */ slti   $at, $s0, 0x8
/* 08E0 */ beqz   $at, .L90C
/* 08E4 */ sll    $t0, $s0, 2
/* 08E8 */ addu   $t1, $s2, $t0
/* 08EC */ lw     $a0, 0x0($t1)
/* 08F0 */ lw     $t2, 0x68($a0)
/* 08F4 */ lw     $t3, 0x0($t2)
/* 08F8 */ lw     $t9, 0x20($t3)
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ beqz   $v0, .L8D8
/* 0908 */ lw     $gp, 0x30($sp)
.L90C:
/* 090C */ addiu  $at, $zero, 0x8
/* 0910 */ bne    $s0, $at, .L920
/* 0914 */ sll    $t4, $s0, 2
/* 0918 */ b      .LB70
/* 091C */ or     $v0, $zero, $zero
.L920:
/* 0920 */ lw     $s1, 0x20($s2)
/* 0924 */ lw     $t9, GOT_mathRnd($gp)
/* 0928 */ addu   $t5, $s2, $t4
/* 092C */ lw     $s3, 0x0($t5)
/* 0930 */ negu   $a0, $s1
/* 0934 */ jalr   $t9
/* 0938 */ or     $a1, $s1, $zero
/* 093C */ mtc1   $v0, $f4
/* 0940 */ lw     $v1, 0x78($sp)
/* 0944 */ lui    $at, 0x41A0
/* 0948 */ cvt.s.w $f6, $f4
/* 094C */ lwc1   $f8, 0xC($v1)
/* 0950 */ mtc1   $at, $f18
/* 0954 */ lw     $gp, 0x30($sp)
/* 0958 */ add.s  $f10, $f6, $f8
/* 095C */ lw     $t9, GOT_mathRnd($gp)
/* 0960 */ swc1   $f10, 0x64($sp)
/* 0964 */ lwc1   $f16, 0x10($v1)
/* 0968 */ add.s  $f4, $f16, $f18
/* 096C */ swc1   $f4, 0x68($sp)
/* 0970 */ lw     $s1, 0x20($s2)
/* 0974 */ negu   $a0, $s1
/* 0978 */ jalr   $t9
/* 097C */ or     $a1, $s1, $zero
/* 0980 */ mtc1   $v0, $f6
/* 0984 */ lw     $t6, 0x78($sp)
/* 0988 */ lw     $gp, 0x30($sp)
/* 098C */ cvt.s.w $f8, $f6
/* 0990 */ lwc1   $f10, 0x14($t6)
/* 0994 */ lw     $t9, GOT_mathRnd($gp)
/* 0998 */ add.s  $f16, $f8, $f10
/* 099C */ swc1   $f16, 0x6C($sp)
/* 09A0 */ lw     $s1, 0x20($s2)
/* 09A4 */ negu   $a0, $s1
/* 09A8 */ jalr   $t9
/* 09AC */ or     $a1, $s1, $zero
/* 09B0 */ lw     $gp, 0x30($sp)
/* 09B4 */ mtc1   $v0, $f18
/* 09B8 */ lw     $at, GOT_ro($gp)
/* 09BC */ cvt.s.w $f4, $f18
/* 09C0 */ lw     $t9, GOT_mathRnd($gp)
/* 09C4 */ lwc1   $f6, %lo(ro_6C)($at)
/* 09C8 */ mul.s  $f8, $f4, $f6
/* 09CC */ swc1   $f8, 0x58($sp)
/* 09D0 */ lw     $s1, 0x20($s2)
/* 09D4 */ negu   $a0, $s1
/* 09D8 */ jalr   $t9
/* 09DC */ or     $a1, $s1, $zero
/* 09E0 */ lw     $gp, 0x30($sp)
/* 09E4 */ mtc1   $v0, $f10
/* 09E8 */ addiu  $a0, $zero, 0x32
/* 09EC */ lw     $at, GOT_ro($gp)
/* 09F0 */ cvt.s.w $f16, $f10
/* 09F4 */ lw     $t9, GOT_mathRnd($gp)
/* 09F8 */ lwc1   $f18, %lo(ro_70)($at)
/* 09FC */ addiu  $a1, $zero, 0x64
/* 0A00 */ mul.s  $f4, $f16, $f18
/* 0A04 */ jalr   $t9
/* 0A08 */ swc1   $f4, 0x60($sp)
/* 0A0C */ lw     $gp, 0x30($sp)
/* 0A10 */ mtc1   $v0, $f6
/* 0A14 */ lw     $t7, 0x78($sp)
/* 0A18 */ lw     $at, GOT_ro($gp)
/* 0A1C */ cvt.s.w $f8, $f6
/* 0A20 */ or     $a0, $s3, $zero
/* 0A24 */ lwc1   $f10, %lo(ro_74)($at)
/* 0A28 */ lui    $at, 0x4170
/* 0A2C */ mtc1   $at, $f4
/* 0A30 */ addiu  $a1, $sp, 0x64
/* 0A34 */ mul.s  $f16, $f8, $f10
/* 0A38 */ addiu  $a2, $sp, 0x58
/* 0A3C */ swc1   $f16, 0x5C($sp)
/* 0A40 */ lw     $t8, 0x68($s3)
/* 0A44 */ lwc1   $f18, 0x10($t7)
/* 0A48 */ lw     $t0, 0x0($t8)
/* 0A4C */ add.s  $f6, $f18, $f4
/* 0A50 */ lw     $t9, 0x24($t0)
/* 0A54 */ mfc1   $a3, $f6
/* 0A58 */ jalr   $t9
/* 0A5C */ nop
/* 0A60 */ lw     $gp, 0x30($sp)
/* 0A64 */ lwc1   $f8, 0x58($sp)
/* 0A68 */ lwc1   $f10, 0x5C($sp)
/* 0A6C */ lw     $s0, GOT_gDLL_partfx($gp)
/* 0A70 */ lwc1   $f16, 0x60($sp)
/* 0A74 */ addiu  $t1, $zero, -0x1
/* 0A78 */ lw     $t2, 0x0($s0)
/* 0A7C */ sw     $t1, 0x10($sp)
/* 0A80 */ sw     $zero, 0x14($sp)
/* 0A84 */ swc1   $f8, 0x4C($sp)
/* 0A88 */ swc1   $f10, 0x50($sp)
/* 0A8C */ swc1   $f16, 0x54($sp)
/* 0A90 */ lw     $t3, 0x0($t2)
/* 0A94 */ or     $a0, $s3, $zero
/* 0A98 */ addiu  $a1, $zero, 0x3C3
/* 0A9C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0AA0 */ addiu  $a2, $sp, 0x40
/* 0AA4 */ or     $a3, $zero, $zero
/* 0AA8 */ jalr   $t9
/* 0AAC */ nop
/* 0AB0 */ lw     $gp, 0x30($sp)
/* 0AB4 */ lwc1   $f18, 0x4C($sp)
/* 0AB8 */ lwc1   $f8, 0x54($sp)
/* 0ABC */ lw     $at, GOT_ro($gp)
/* 0AC0 */ lw     $t5, 0x0($s0)
/* 0AC4 */ addiu  $t4, $zero, -0x1
/* 0AC8 */ lwc1   $f4, %lo(ro_78)($at)
/* 0ACC */ lw     $at, GOT_ro($gp)
/* 0AD0 */ sw     $t4, 0x10($sp)
/* 0AD4 */ mul.s  $f6, $f18, $f4
/* 0AD8 */ lwc1   $f10, %lo(ro_7C)($at)
/* 0ADC */ sw     $zero, 0x14($sp)
/* 0AE0 */ or     $a0, $s3, $zero
/* 0AE4 */ mul.s  $f16, $f8, $f10
/* 0AE8 */ addiu  $a1, $zero, 0x3C3
/* 0AEC */ or     $a2, $zero, $zero
/* 0AF0 */ swc1   $f6, 0x4C($sp)
/* 0AF4 */ or     $a3, $zero, $zero
/* 0AF8 */ swc1   $f16, 0x54($sp)
/* 0AFC */ lw     $t6, 0x0($t5)
/* 0B00 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0B04 */ jalr   $t9
/* 0B08 */ nop
/* 0B0C */ lw     $gp, 0x30($sp)
/* 0B10 */ lwc1   $f18, 0x4C($sp)
/* 0B14 */ lwc1   $f8, 0x54($sp)
/* 0B18 */ lw     $at, GOT_ro($gp)
/* 0B1C */ lw     $t8, 0x0($s0)
/* 0B20 */ addiu  $t7, $zero, -0x1
/* 0B24 */ lwc1   $f4, %lo(ro_80)($at)
/* 0B28 */ lw     $at, GOT_ro($gp)
/* 0B2C */ sw     $t7, 0x10($sp)
/* 0B30 */ mul.s  $f6, $f18, $f4
/* 0B34 */ lwc1   $f10, %lo(ro_84)($at)
/* 0B38 */ sw     $zero, 0x14($sp)
/* 0B3C */ or     $a0, $s3, $zero
/* 0B40 */ mul.s  $f16, $f8, $f10
/* 0B44 */ addiu  $a1, $zero, 0x3C3
/* 0B48 */ or     $a2, $zero, $zero
/* 0B4C */ swc1   $f6, 0x4C($sp)
/* 0B50 */ or     $a3, $zero, $zero
/* 0B54 */ swc1   $f16, 0x54($sp)
/* 0B58 */ lw     $t0, 0x0($t8)
/* 0B5C */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0B60 */ jalr   $t9
/* 0B64 */ nop
/* 0B68 */ lw     $gp, 0x30($sp)
/* 0B6C */ addiu  $v0, $zero, 0x1
.LB70:
/* 0B70 */ lw     $ra, 0x34($sp)
/* 0B74 */ lw     $s0, 0x20($sp)
/* 0B78 */ lw     $s1, 0x24($sp)
/* 0B7C */ lw     $s2, 0x28($sp)
/* 0B80 */ lw     $s3, 0x2C($sp)
/* 0B84 */ jr     $ra
/* 0B88 */ addiu  $sp, $sp, 0x78

# called eight times by setup; creates one DBbonedust 30 below itself
glabel DBDustGeezer_createDust
/* 0B8C */ lui    $gp, 0x0
/* 0B90 */ ori    $gp, $gp, 0x0
/* 0B94 */ nop
/* 0B98 */ addiu  $sp, $sp, -0x28
/* 0B9C */ sw     $s0, 0x1C($sp)
/* 0BA0 */ or     $s0, $a0, $zero
/* 0BA4 */ sw     $ra, 0x24($sp)
/* 0BA8 */ sw     $gp, 0x20($sp)
/* 0BAC */ lw     $t9, GOT_objNewPlacement($gp)
/* 0BB0 */ addiu  $a0, $zero, 0x24
/* 0BB4 */ jalr   $t9
/* 0BB8 */ nop
/* 0BBC */ lw     $gp, 0x20($sp)
/* 0BC0 */ addiu  $a3, $zero, -0x1
/* 0BC4 */ sh     $a3, 0x1E($v0)
/* 0BC8 */ lwc1   $f4, 0xC($s0)
/* 0BCC */ lui    $at, 0x41F0
/* 0BD0 */ mtc1   $at, $f8
/* 0BD4 */ swc1   $f4, 0x8($v0)
/* 0BD8 */ lwc1   $f6, 0x10($s0)
/* 0BDC */ addiu  $t0, $zero, 0xFF
/* 0BE0 */ addiu  $t6, $zero, 0x2
/* 0BE4 */ sub.s  $f10, $f6, $f8
/* 0BE8 */ addiu  $t7, $zero, 0x1
/* 0BEC */ or     $a0, $v0, $zero
/* 0BF0 */ addiu  $a1, $zero, 0x5
/* 0BF4 */ swc1   $f10, 0xC($v0)
/* 0BF8 */ lwc1   $f16, 0x14($s0)
/* 0BFC */ sh     $a3, 0x20($v0)
/* 0C00 */ sb     $t6, 0x4($v0)
/* 0C04 */ sb     $t7, 0x5($v0)
/* 0C08 */ sb     $t0, 0x6($v0)
/* 0C0C */ sb     $t0, 0x7($v0)
/* 0C10 */ swc1   $f16, 0x10($v0)
/* 0C14 */ lw     $t9, GOT_objSetupObject($gp)
/* 0C18 */ lw     $t8, 0x30($s0)
/* 0C1C */ lb     $a2, 0xAC($s0)
/* 0C20 */ jalr   $t9
/* 0C24 */ sw     $t8, 0x10($sp)
/* 0C28 */ lw     $gp, 0x20($sp)
/* 0C2C */ lw     $ra, 0x24($sp)
/* 0C30 */ lw     $s0, 0x1C($sp)
/* 0C34 */ addiu  $sp, $sp, 0x28
/* 0C38 */ jr     $ra
/* 0C3C */ nop

# moves the texture along
glabel DBDustGeezer_scrollTexture
/* 0C40 */ lui    $gp, 0x0
/* 0C44 */ ori    $gp, $gp, 0x0
/* 0C48 */ nop
/* 0C4C */ addiu  $sp, $sp, -0x20
/* 0C50 */ sw     $ra, 0x1C($sp)
/* 0C54 */ sw     $gp, 0x18($sp)
/* 0C58 */ lw     $t9, GOT_objFindTexture($gp)
/* 0C5C */ or     $a1, $zero, $zero
/* 0C60 */ or     $a2, $zero, $zero
/* 0C64 */ jalr   $t9
/* 0C68 */ nop
/* 0C6C */ beqz   $v0, .LC94
/* 0C70 */ lw     $gp, 0x18($sp)
/* 0C74 */ lh     $t6, 0xA($v0)
/* 0C78 */ addiu  $t7, $t6, 0x40
/* 0C7C */ sh     $t7, 0xA($v0)
/* 0C80 */ lh     $v1, 0xA($v0)
/* 0C84 */ slti   $at, $v1, 0x801
/* 0C88 */ bnez   $at, .LC94
/* 0C8C */ addiu  $t8, $v1, -0x800
/* 0C90 */ sh     $t8, 0xA($v0)
.LC94:
/* 0C94 */ lw     $ra, 0x1C($sp)
/* 0C98 */ addiu  $sp, $sp, 0x20
/* 0C9C */ jr     $ra
/* 0CA0 */ nop
/* 0CA4 */ nop
/* 0CA8 */ nop
/* 0CAC */ nop

dll_rodata
ro_0:
    .asciz " Creating BoneDust"
    .balign 4
    .asciz " Firing %i "
    .balign 4
    .asciz "WARNING: BoneDust Buffer Full "
    .balign 4
    .asciz " Called Part effect "
    .balign 4
ro_58:
    .word 0x3A83126F  # 0.001f
ro_5C:
    .word 0x3C23D70A  # 0.01f
ro_60:
    .word 0x3A83126F  # 0.001f
ro_64:
    .word 0x471C4000  # 40000f
ro_68:
    .word 0x3C75C28F  # 0.015f
ro_6C:
    .word 0x3C23D70A  # 0.01f
ro_70:
    .word 0x3C23D70A  # 0.01f
ro_74:
    .word 0x3CCCCCCD  # 0.025f
ro_78:
    .word 0x3F666666  # 0.9f
ro_7C:
    .word 0x3F8CCCCD  # 1.1f
ro_80:
    .word 0x3F666666  # 0.9f
ro_84:
    .word 0x3F8CCCCD  # 1.1f
    .word 0x00000000
    .word 0x00000000
