# DLL 372 (id 0x80A3): CFMainCrystal (objects: CFMainCrystal)
# text 0x12C0, rodata 0x50, data 0x20, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CFMainCrystal_ctor
dll_dtor   CFMainCrystal_dtor
dll_export CFMainCrystal_setup  # 0
dll_export CFMainCrystal_control  # 1
dll_export CFMainCrystal_update  # 2
dll_export CFMainCrystal_print  # 3
dll_export CFMainCrystal_free  # 4
dll_export CFMainCrystal_getModelFlags  # 5
dll_export CFMainCrystal_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import objAllocMessages, 0x14
got_import objDrawModel, 0x18
got_import gDLL_expgfx, 0x1C
got_import gDLL_amsfx, 0x20
got_import dllFree, 0x24
got_import objGetPlayer, 0x28
got_import bitTableGet, 0x2C
got_import vec3fDistance, 0x30
got_import D_8008C950, 0x34
got_import objAddHit, 0x38
got_import bitTableSet, 0x3C
got_import camEnableShakeOffset, 0x40
got_import objPopMessage, 0x44
got_import envFxActionStart, 0x48
got_import objSendMessageToAll, 0x4C
got_import mathRnd, 0x50
got_import gDLL_partfx, 0x54
got_import objSendMessage, 0x58
dll_gp_relocs
    .word CFMainCrystal_setup
    .word CFMainCrystal_control
    .word CFMainCrystal_print
    .word CFMainCrystal_free
    .word CFMainCrystal_updateMain
    .word CFMainCrystal_updateOther
dll_data_relocs
dll_got_end

dll_text

glabel CFMainCrystal_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFMainCrystal_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFMainCrystal_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lw     $v0, 0xB8($a2)
/* 0044 */ addiu  $t9, $zero, 0x28
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ sh     $t7, 0x0($a2)
/* 0050 */ lb     $t8, 0x19($a1)
/* 0054 */ addiu  $t0, $zero, 0x46
/* 0058 */ addiu  $t1, $zero, 0x1
/* 005C */ bnez   $t8, .L88
/* 0060 */ nop
/* 0064 */ sb     $t9, 0x168($v0)
/* 0068 */ sb     $zero, 0x169($v0)
/* 006C */ sb     $zero, 0x16A($v0)
/* 0070 */ sb     $t0, 0x16B($v0)
/* 0074 */ sb     $t1, 0xAD($a2)
/* 0078 */ sw     $zero, 0x154($v0)
/* 007C */ sw     $zero, 0x158($v0)
/* 0080 */ sw     $zero, 0x15C($v0)
/* 0084 */ sw     $zero, 0x164($v0)
.L88:
/* 0088 */ lw     $t9, GOT_dllLoad($gp)
/* 008C */ addiu  $a0, $zero, 0x2003
/* 0090 */ addiu  $a1, $zero, 0x1
/* 0094 */ jalr   $t9
/* 0098 */ sw     $a2, 0x20($sp)
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ addiu  $a0, $zero, 0x101C
/* 00A4 */ addiu  $a1, $zero, 0x1
/* 00A8 */ lw     $t9, GOT_dllLoad($gp)
/* 00AC */ lw     $at, GOT_data($gp)
/* 00B0 */ jalr   $t9
/* 00B4 */ sw     $v0, %lo(data_C)($at)
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $a0, 0x20($sp)
/* 00C0 */ addiu  $a1, $zero, 0x2
/* 00C4 */ lw     $t9, GOT_objAllocMessages($gp)
/* 00C8 */ lw     $at, GOT_data($gp)
/* 00CC */ jalr   $t9
/* 00D0 */ sw     $v0, %lo(data_10)($at)
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ lw     $ra, 0x1C($sp)
/* 00DC */ addiu  $sp, $sp, 0x20
/* 00E0 */ jr     $ra
/* 00E4 */ nop

# export 1
glabel CFMainCrystal_control
/* 00E8 */ lui    $gp, 0x0
/* 00EC */ ori    $gp, $gp, 0x0
/* 00F0 */ nop
/* 00F4 */ addiu  $sp, $sp, -0x20
/* 00F8 */ sw     $ra, 0x1C($sp)
/* 00FC */ sw     $gp, 0x18($sp)
/* 0100 */ lw     $v0, 0x4C($a0)
/* 0104 */ addiu  $at, $zero, 0x1
/* 0108 */ lb     $v1, 0x19($v0)
/* 010C */ beqz   $v1, .L124
/* 0110 */ nop
/* 0114 */ beq    $v1, $at, .L13C
/* 0118 */ nop
/* 011C */ b      .L154
/* 0120 */ lw     $ra, 0x1C($sp)
.L124:
/* 0124 */ lw     $t9, GOT_text($gp)
/* 0128 */ addiu  $t9, $t9, %lo(CFMainCrystal_updateMain)
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ b      .L150
/* 0138 */ lw     $gp, 0x18($sp)
.L13C:
/* 013C */ lw     $t9, GOT_text($gp)
/* 0140 */ addiu  $t9, $t9, %lo(CFMainCrystal_updateOther)
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $gp, 0x18($sp)
.L150:
/* 0150 */ lw     $ra, 0x1C($sp)
.L154:
/* 0154 */ addiu  $sp, $sp, 0x20
/* 0158 */ jr     $ra
/* 015C */ nop

# export 2
glabel CFMainCrystal_update
/* 0160 */ sw     $a0, 0x0($sp)
/* 0164 */ jr     $ra
/* 0168 */ nop

# export 3
glabel CFMainCrystal_print
/* 016C */ lui    $gp, 0x0
/* 0170 */ ori    $gp, $gp, 0x0
/* 0174 */ nop
/* 0178 */ addiu  $sp, $sp, -0x28
/* 017C */ sw     $ra, 0x24($sp)
/* 0180 */ sw     $gp, 0x20($sp)
/* 0184 */ lb     $t6, 0x3F($sp)
/* 0188 */ lw     $t7, 0x38($sp)
/* 018C */ lui    $at, 0x3F80
/* 0190 */ beql   $t6, $zero, .L1B4
/* 0194 */ lw     $ra, 0x24($sp)
/* 0198 */ lw     $t9, GOT_objDrawModel($gp)
/* 019C */ mtc1   $at, $f18
/* 01A0 */ sw     $t7, 0x10($sp)
/* 01A4 */ jalr   $t9
/* 01A8 */ swc1   $f18, 0x14($sp)
/* 01AC */ lw     $gp, 0x20($sp)
/* 01B0 */ lw     $ra, 0x24($sp)
.L1B4:
/* 01B4 */ addiu  $sp, $sp, 0x28
/* 01B8 */ jr     $ra
/* 01BC */ nop

# export 4
glabel CFMainCrystal_free
/* 01C0 */ lui    $gp, 0x0
/* 01C4 */ ori    $gp, $gp, 0x0
/* 01C8 */ nop
/* 01CC */ addiu  $sp, $sp, -0x28
/* 01D0 */ sw     $ra, 0x1C($sp)
/* 01D4 */ sw     $gp, 0x18($sp)
/* 01D8 */ sw     $a1, 0x2C($sp)
/* 01DC */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 01E0 */ lw     $t6, 0xB8($a0)
/* 01E4 */ lw     $t7, 0x0($t7)
/* 01E8 */ sw     $t6, 0x24($sp)
/* 01EC */ lw     $t8, 0x0($t7)
/* 01F0 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $t0, 0x24($sp)
/* 0200 */ lw     $gp, 0x18($sp)
/* 0204 */ lw     $a0, 0x154($t0)
/* 0208 */ beqz   $a0, .L22C
/* 020C */ nop
/* 0210 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0214 */ lw     $t1, 0x0($t1)
/* 0218 */ lw     $t2, 0x0($t1)
/* 021C */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $gp, 0x18($sp)
.L22C:
/* 022C */ lw     $t9, GOT_dllFree($gp)
/* 0230 */ lw     $a0, GOT_data($gp)
/* 0234 */ jalr   $t9
/* 0238 */ lw     $a0, %lo(data_C)($a0)
/* 023C */ lw     $gp, 0x18($sp)
/* 0240 */ lw     $t9, GOT_dllFree($gp)
/* 0244 */ lw     $a0, GOT_data($gp)
/* 0248 */ jalr   $t9
/* 024C */ lw     $a0, %lo(data_10)($a0)
/* 0250 */ lw     $gp, 0x18($sp)
/* 0254 */ lw     $ra, 0x1C($sp)
/* 0258 */ addiu  $sp, $sp, 0x28
/* 025C */ jr     $ra
/* 0260 */ nop

# export 5
glabel CFMainCrystal_getModelFlags
/* 0264 */ sw     $a0, 0x0($sp)
/* 0268 */ addiu  $v0, $zero, 0x1
/* 026C */ jr     $ra
/* 0270 */ nop

# export 6
glabel CFMainCrystal_getStateSize
/* 0274 */ sw     $a0, 0x0($sp)
/* 0278 */ sw     $a1, 0x4($sp)
/* 027C */ addiu  $v0, $zero, 0x16C
/* 0280 */ jr     $ra
/* 0284 */ nop

# asks for the three bases and the other crystal, draws the beams, sounds and light; hurts who is near
glabel CFMainCrystal_updateMain
/* 0288 */ lui    $gp, 0x0
/* 028C */ ori    $gp, $gp, 0x0
/* 0290 */ nop
/* 0294 */ addiu  $sp, $sp, -0xA8
/* 0298 */ sw     $s4, 0x34($sp)
/* 029C */ or     $s4, $a0, $zero
/* 02A0 */ sw     $ra, 0x44($sp)
/* 02A4 */ sw     $gp, 0x40($sp)
/* 02A8 */ sw     $s6, 0x3C($sp)
/* 02AC */ sw     $s5, 0x38($sp)
/* 02B0 */ sw     $s3, 0x30($sp)
/* 02B4 */ sw     $s2, 0x2C($sp)
/* 02B8 */ sw     $s1, 0x28($sp)
/* 02BC */ sw     $s0, 0x24($sp)
/* 02C0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 02C4 */ lw     $s3, 0xB8($s4)
/* 02C8 */ sw     $zero, 0x80($sp)
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x40($sp)
/* 02D8 */ or     $s0, $v0, $zero
/* 02DC */ addiu  $a0, $zero, 0x57
/* 02E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ bnez   $v0, .L3D0
/* 02F0 */ lw     $gp, 0x40($sp)
/* 02F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 02F8 */ addiu  $a0, $zero, 0x4E0
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ bnez   $v0, .L3D0
/* 0308 */ lw     $gp, 0x40($sp)
/* 030C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0310 */ addiu  $a0, $s4, 0x18
/* 0314 */ addiu  $a1, $s0, 0x18
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lui    $at, 0x439B
/* 0324 */ mtc1   $at, $f4
/* 0328 */ lw     $gp, 0x40($sp)
/* 032C */ c.lt.s $f0, $f4
/* 0330 */ nop
/* 0334 */ bc1f   .L3D0
/* 0338 */ nop
/* 033C */ lw     $t7, GOT_D_8008C950($gp)
/* 0340 */ lw     $t6, 0x164($s3)
/* 0344 */ lbu    $t7, 0x0($t7)
/* 0348 */ addu   $t8, $t6, $t7
/* 034C */ sltiu  $at, $t8, 0xB5
/* 0350 */ bnez   $at, .L3D0
/* 0354 */ sw     $t8, 0x164($s3)
/* 0358 */ lw     $t0, 0x68($s0)
/* 035C */ or     $a0, $s0, $zero
/* 0360 */ lw     $t1, 0x0($t0)
/* 0364 */ lw     $t9, 0xCC($t1)
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ addiu  $at, $zero, 0x1D7
/* 0374 */ beq    $v0, $at, .L3AC
/* 0378 */ lw     $gp, 0x40($sp)
/* 037C */ lw     $t9, GOT_objAddHit($gp)
/* 0380 */ or     $a0, $s0, $zero
/* 0384 */ or     $a1, $s4, $zero
/* 0388 */ addiu  $a2, $zero, 0xA
/* 038C */ addiu  $a3, $zero, 0x1
/* 0390 */ jalr   $t9
/* 0394 */ sw     $zero, 0x10($sp)
/* 0398 */ lw     $t2, 0x164($s3)
/* 039C */ lw     $gp, 0x40($sp)
/* 03A0 */ addiu  $t3, $t2, -0xB4
/* 03A4 */ b      .L3D0
/* 03A8 */ sw     $t3, 0x164($s3)
.L3AC:
/* 03AC */ lw     $t9, GOT_bitTableSet($gp)
/* 03B0 */ addiu  $a0, $zero, 0x468
/* 03B4 */ addiu  $a1, $zero, 0x1
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lw     $t4, 0x164($s3)
/* 03C4 */ lw     $gp, 0x40($sp)
/* 03C8 */ addiu  $t5, $t4, -0x14
/* 03CC */ sw     $t5, 0x164($s3)
.L3D0:
/* 03D0 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $gp, 0x40($sp)
/* 03E0 */ addiu  $s1, $sp, 0x84
/* 03E4 */ addiu  $s2, $sp, 0xA0
/* 03E8 */ lw     $t9, GOT_objPopMessage($gp)
/* 03EC */ addiu  $s5, $sp, 0x80
/* 03F0 */ or     $a3, $s5, $zero
/* 03F4 */ or     $a2, $s2, $zero
/* 03F8 */ or     $a1, $s1, $zero
/* 03FC */ jalr   $t9
/* 0400 */ or     $a0, $s4, $zero
/* 0404 */ beqz   $v0, .L5E8
/* 0408 */ lw     $gp, 0x40($sp)
/* 040C */ addiu  $s6, $zero, 0x1
.L410:
/* 0410 */ lw     $v0, 0x84($sp)
/* 0414 */ lui    $at, 0x11
/* 0418 */ ori    $at, $at, 0x1
/* 041C */ beq    $v0, $at, .L45C
/* 0420 */ lw     $t6, 0xA0($sp)
/* 0424 */ lui    $at, 0x11
/* 0428 */ ori    $at, $at, 0x2
/* 042C */ beq    $v0, $at, .L4DC
/* 0430 */ lw     $t3, 0xA0($sp)
/* 0434 */ lui    $at, 0x11
/* 0438 */ ori    $at, $at, 0x3
/* 043C */ beq    $v0, $at, .L55C
/* 0440 */ lw     $t1, 0xA0($sp)
/* 0444 */ lui    $at, 0x11
/* 0448 */ ori    $at, $at, 0x4
/* 044C */ beq    $v0, $at, .L5A4
/* 0450 */ lw     $t2, 0xA0($sp)
/* 0454 */ b      .L5C8
/* 0458 */ nop
.L45C:
/* 045C */ lwc1   $f6, 0xC($t6)
/* 0460 */ lw     $at, GOT_ro($gp)
/* 0464 */ or     $a0, $s4, $zero
/* 0468 */ swc1   $f6, 0x0($s3)
/* 046C */ lwc1   $f8, %lo(ro_34)($at)
/* 0470 */ or     $a1, $s0, $zero
/* 0474 */ addiu  $a2, $zero, 0x7F
/* 0478 */ swc1   $f8, 0x10($s3)
/* 047C */ lw     $t7, 0xA0($sp)
/* 0480 */ or     $a3, $zero, $zero
/* 0484 */ lwc1   $f10, 0x14($t7)
/* 0488 */ sh     $s6, 0x30($s3)
/* 048C */ swc1   $f10, 0x20($s3)
/* 0490 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lh     $t8, 0x36($s3)
/* 04A0 */ lh     $t0, 0x32($s3)
/* 04A4 */ lh     $t9, 0x34($s3)
/* 04A8 */ lw     $gp, 0x40($sp)
/* 04AC */ addu   $t1, $t8, $t0
/* 04B0 */ addu   $a2, $t1, $t9
/* 04B4 */ lw     $t9, GOT_envFxActionStart($gp)
/* 04B8 */ addiu  $a2, $a2, 0x7C
/* 04BC */ andi   $t2, $a2, 0xFFFF
/* 04C0 */ or     $a2, $t2, $zero
/* 04C4 */ or     $a0, $s4, $zero
/* 04C8 */ or     $a1, $s0, $zero
/* 04CC */ jalr   $t9
/* 04D0 */ or     $a3, $zero, $zero
/* 04D4 */ b      .L5C8
/* 04D8 */ lw     $gp, 0x40($sp)
.L4DC:
/* 04DC */ lwc1   $f16, 0xC($t3)
/* 04E0 */ lw     $at, GOT_ro($gp)
/* 04E4 */ or     $a0, $s4, $zero
/* 04E8 */ swc1   $f16, 0x4($s3)
/* 04EC */ lwc1   $f18, %lo(ro_38)($at)
/* 04F0 */ or     $a1, $s0, $zero
/* 04F4 */ addiu  $a2, $zero, 0x7F
/* 04F8 */ swc1   $f18, 0x14($s3)
/* 04FC */ lw     $t4, 0xA0($sp)
/* 0500 */ or     $a3, $zero, $zero
/* 0504 */ lwc1   $f4, 0x14($t4)
/* 0508 */ sh     $s6, 0x32($s3)
/* 050C */ swc1   $f4, 0x24($s3)
/* 0510 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ lh     $t5, 0x36($s3)
/* 0520 */ lh     $t6, 0x32($s3)
/* 0524 */ lw     $gp, 0x40($sp)
/* 0528 */ lh     $t8, 0x34($s3)
/* 052C */ addu   $t7, $t5, $t6
/* 0530 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0534 */ addu   $a2, $t7, $t8
/* 0538 */ addiu  $a2, $a2, 0x7C
/* 053C */ andi   $t0, $a2, 0xFFFF
/* 0540 */ or     $a2, $t0, $zero
/* 0544 */ or     $a0, $s4, $zero
/* 0548 */ or     $a1, $s0, $zero
/* 054C */ jalr   $t9
/* 0550 */ or     $a3, $zero, $zero
/* 0554 */ b      .L5C8
/* 0558 */ lw     $gp, 0x40($sp)
.L55C:
/* 055C */ lwc1   $f6, 0xC($t1)
/* 0560 */ lw     $at, GOT_ro($gp)
/* 0564 */ or     $a0, $s4, $zero
/* 0568 */ swc1   $f6, 0x8($s3)
/* 056C */ lwc1   $f8, %lo(ro_3C)($at)
/* 0570 */ or     $a1, $s0, $zero
/* 0574 */ addiu  $a2, $zero, 0x7F
/* 0578 */ swc1   $f8, 0x18($s3)
/* 057C */ lw     $t9, 0xA0($sp)
/* 0580 */ or     $a3, $zero, $zero
/* 0584 */ lwc1   $f10, 0x14($t9)
/* 0588 */ sh     $s6, 0x34($s3)
/* 058C */ swc1   $f10, 0x28($s3)
/* 0590 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0594 */ jalr   $t9
/* 0598 */ nop
/* 059C */ b      .L5C8
/* 05A0 */ lw     $gp, 0x40($sp)
.L5A4:
/* 05A4 */ lwc1   $f16, 0xC($t2)
/* 05A8 */ swc1   $f16, 0xC($s3)
/* 05AC */ lw     $t3, 0xA0($sp)
/* 05B0 */ lwc1   $f18, 0x10($t3)
/* 05B4 */ swc1   $f18, 0x1C($s3)
/* 05B8 */ lw     $t4, 0xA0($sp)
/* 05BC */ lwc1   $f4, 0x14($t4)
/* 05C0 */ sh     $s6, 0x36($s3)
/* 05C4 */ swc1   $f4, 0x2C($s3)
.L5C8:
/* 05C8 */ lw     $t9, GOT_objPopMessage($gp)
/* 05CC */ or     $a0, $s4, $zero
/* 05D0 */ or     $a1, $s1, $zero
/* 05D4 */ or     $a2, $s2, $zero
/* 05D8 */ jalr   $t9
/* 05DC */ or     $a3, $s5, $zero
/* 05E0 */ bnez   $v0, .L410
/* 05E4 */ lw     $gp, 0x40($sp)
.L5E8:
/* 05E8 */ lh     $t5, 0x36($s3)
/* 05EC */ addiu  $s6, $zero, 0x1
/* 05F0 */ bnez   $t5, .L61C
/* 05F4 */ nop
/* 05F8 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 05FC */ lui    $a3, 0x11
/* 0600 */ ori    $a3, $a3, 0x4
/* 0604 */ addiu  $a0, $zero, 0xDC
/* 0608 */ addiu  $a1, $zero, 0x5
/* 060C */ or     $a2, $s4, $zero
/* 0610 */ jalr   $t9
/* 0614 */ sw     $zero, 0x10($sp)
/* 0618 */ lw     $gp, 0x40($sp)
.L61C:
/* 061C */ lw     $t9, GOT_bitTableGet($gp)
/* 0620 */ addiu  $a0, $zero, 0x54
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ beqz   $v0, .L660
/* 0630 */ lw     $gp, 0x40($sp)
/* 0634 */ lh     $t6, 0x30($s3)
/* 0638 */ addiu  $a0, $zero, 0xDA
/* 063C */ addiu  $a1, $zero, 0x4
/* 0640 */ bnez   $t6, .L660
/* 0644 */ or     $a2, $s4, $zero
/* 0648 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 064C */ lui    $a3, 0x11
/* 0650 */ ori    $a3, $a3, 0x1
/* 0654 */ jalr   $t9
/* 0658 */ sw     $zero, 0x10($sp)
/* 065C */ lw     $gp, 0x40($sp)
.L660:
/* 0660 */ lw     $t9, GOT_bitTableGet($gp)
/* 0664 */ addiu  $a0, $zero, 0x55
/* 0668 */ jalr   $t9
/* 066C */ nop
/* 0670 */ beqz   $v0, .L6A4
/* 0674 */ lw     $gp, 0x40($sp)
/* 0678 */ lh     $t7, 0x32($s3)
/* 067C */ addiu  $a0, $zero, 0xDA
/* 0680 */ addiu  $a1, $zero, 0x4
/* 0684 */ bnez   $t7, .L6A4
/* 0688 */ or     $a2, $s4, $zero
/* 068C */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 0690 */ lui    $a3, 0x11
/* 0694 */ ori    $a3, $a3, 0x2
/* 0698 */ jalr   $t9
/* 069C */ sw     $zero, 0x10($sp)
/* 06A0 */ lw     $gp, 0x40($sp)
.L6A4:
/* 06A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 06A8 */ addiu  $a0, $zero, 0x56
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ beqz   $v0, .L6E8
/* 06B8 */ lw     $gp, 0x40($sp)
/* 06BC */ lh     $t8, 0x34($s3)
/* 06C0 */ addiu  $a0, $zero, 0xDA
/* 06C4 */ addiu  $a1, $zero, 0x4
/* 06C8 */ bnez   $t8, .L6E8
/* 06CC */ or     $a2, $s4, $zero
/* 06D0 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 06D4 */ lui    $a3, 0x11
/* 06D8 */ ori    $a3, $a3, 0x3
/* 06DC */ jalr   $t9
/* 06E0 */ sw     $zero, 0x10($sp)
/* 06E4 */ lw     $gp, 0x40($sp)
.L6E8:
/* 06E8 */ or     $s1, $zero, $zero
/* 06EC */ or     $v0, $s3, $zero
.L6F0:
/* 06F0 */ addiu  $s1, $s1, 0x1
/* 06F4 */ slti   $at, $s1, 0xA
/* 06F8 */ sb     $zero, 0x53($v0)
/* 06FC */ bnez   $at, .L6F0
/* 0700 */ addiu  $v0, $v0, 0x1C
/* 0704 */ sw     $zero, 0x8C($sp)
/* 0708 */ lh     $t0, 0x36($s3)
/* 070C */ or     $s5, $zero, $zero
/* 0710 */ beql   $t0, $zero, .LF48
/* 0714 */ lw     $t3, 0x8C($sp)
/* 0718 */ lw     $t9, GOT_bitTableGet($gp)
/* 071C */ addiu  $a0, $zero, 0x57
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ beqz   $v0, .L770
/* 072C */ lw     $gp, 0x40($sp)
/* 0730 */ lh     $t1, 0x30($s3)
/* 0734 */ addiu  $v0, $zero, 0x78
/* 0738 */ addiu  $t3, $zero, 0x5A
/* 073C */ beql   $t1, $zero, .L74C
/* 0740 */ lh     $t9, 0x32($s3)
/* 0744 */ sh     $v0, 0x30($s3)
/* 0748 */ lh     $t9, 0x32($s3)
.L74C:
/* 074C */ addiu  $v0, $zero, 0x78
/* 0750 */ beql   $t9, $zero, .L760
/* 0754 */ lh     $t2, 0x34($s3)
/* 0758 */ sh     $v0, 0x32($s3)
/* 075C */ lh     $t2, 0x34($s3)
.L760:
/* 0760 */ beql   $t2, $zero, .L770
/* 0764 */ sh     $t3, 0x150($s3)
/* 0768 */ sh     $v0, 0x34($s3)
/* 076C */ sh     $t3, 0x150($s3)
.L770:
/* 0770 */ or     $s1, $zero, $zero
/* 0774 */ slti   $at, $s1, 0x3
.L778:
/* 0778 */ beqz   $at, .LA70
/* 077C */ sll    $t4, $s1, 1
/* 0780 */ addu   $v1, $s3, $t4
/* 0784 */ lh     $t5, 0x30($v1)
/* 0788 */ sll    $t6, $s5, 3
/* 078C */ subu   $t6, $t6, $s5
/* 0790 */ beqz   $t5, .LA70
/* 0794 */ sll    $t6, $t6, 2
/* 0798 */ addu   $s2, $s3, $t6
/* 079C */ addiu  $s2, $s2, 0x38
/* 07A0 */ or     $v0, $s2, $zero
/* 07A4 */ addiu  $t7, $zero, 0x1
/* 07A8 */ addiu  $t1, $zero, 0x7F
/* 07AC */ addiu  $t9, $zero, 0x7F
/* 07B0 */ addiu  $t2, $zero, 0xFF
/* 07B4 */ sb     $t7, 0x1B($v0)
/* 07B8 */ sb     $t1, 0x18($v0)
/* 07BC */ sb     $t9, 0x19($v0)
/* 07C0 */ sb     $t2, 0x1A($v0)
/* 07C4 */ lbu    $t3, 0x168($s3)
/* 07C8 */ sll    $t0, $s1, 2
/* 07CC */ addiu  $s2, $s2, 0x1C
/* 07D0 */ slti   $at, $t3, 0x65
/* 07D4 */ addiu  $s5, $s5, 0x1
/* 07D8 */ bnez   $at, .L880
/* 07DC */ addu   $s0, $s3, $t0
/* 07E0 */ lwc1   $f8, 0xC($s3)
/* 07E4 */ lui    $at, 0x4170
/* 07E8 */ mtc1   $at, $f16
/* 07EC */ swc1   $f8, 0x0($v0)
/* 07F0 */ lwc1   $f10, 0x1C($s3)
/* 07F4 */ lwc1   $f8, 0x0($v0)
/* 07F8 */ lui    $at, 0x42AA
/* 07FC */ add.s  $f18, $f10, $f16
/* 0800 */ lw     $t6, GOT_data($gp)
/* 0804 */ addiu  $t4, $zero, -0x1
/* 0808 */ addiu  $t5, $zero, 0x3
/* 080C */ swc1   $f18, 0x8($v0)
/* 0810 */ lwc1   $f4, 0x2C($s3)
/* 0814 */ mtc1   $at, $f18
/* 0818 */ or     $a0, $s4, $zero
/* 081C */ swc1   $f4, 0x10($v0)
/* 0820 */ lwc1   $f6, 0x0($s0)
/* 0824 */ lw     $t6, %lo(data_C)($t6)
/* 0828 */ or     $a1, $s1, $zero
/* 082C */ sub.s  $f10, $f6, $f8
/* 0830 */ addiu  $a2, $sp, 0x64
/* 0834 */ addiu  $a3, $zero, 0x1
/* 0838 */ swc1   $f10, 0x70($sp)
/* 083C */ lwc1   $f16, 0x10($s0)
/* 0840 */ lwc1   $f6, 0x8($v0)
/* 0844 */ add.s  $f4, $f16, $f18
/* 0848 */ sub.s  $f8, $f4, $f6
/* 084C */ swc1   $f8, 0x74($sp)
/* 0850 */ lwc1   $f16, 0x10($v0)
/* 0854 */ lwc1   $f10, 0x20($s0)
/* 0858 */ sw     $zero, 0x18($sp)
/* 085C */ sw     $t5, 0x14($sp)
/* 0860 */ sub.s  $f18, $f10, $f16
/* 0864 */ sw     $t4, 0x10($sp)
/* 0868 */ swc1   $f18, 0x78($sp)
/* 086C */ lw     $t7, 0x0($t6)
/* 0870 */ lw     $t9, 0x4($t7)
/* 0874 */ jalr   $t9
/* 0878 */ nop
/* 087C */ lw     $gp, 0x40($sp)
.L880:
/* 0880 */ lbu    $t8, 0x169($s3)
/* 0884 */ slti   $at, $t8, 0x65
/* 0888 */ bnel   $at, $zero, .L920
/* 088C */ lbu    $t4, 0x16B($s3)
/* 0890 */ lw     $a0, GOT_bss($gp)
/* 0894 */ lwc1   $f4, 0x0($s0)
/* 0898 */ lw     $t2, GOT_data($gp)
/* 089C */ lw     $a0, %lo(bss_0)($a0)
/* 08A0 */ addiu  $t0, $zero, -0x1
/* 08A4 */ lw     $t2, %lo(data_C)($t2)
/* 08A8 */ lwc1   $f6, 0xC($a0)
/* 08AC */ addiu  $t1, $zero, 0x3
/* 08B0 */ addiu  $a1, $s1, 0x3
/* 08B4 */ sub.s  $f8, $f4, $f6
/* 08B8 */ addiu  $a2, $sp, 0x64
/* 08BC */ addiu  $a3, $zero, 0x1
/* 08C0 */ swc1   $f8, 0x70($sp)
/* 08C4 */ lwc1   $f10, 0x10($s0)
/* 08C8 */ lwc1   $f16, 0x10($a0)
/* 08CC */ sub.s  $f18, $f10, $f16
/* 08D0 */ swc1   $f18, 0x74($sp)
/* 08D4 */ lwc1   $f4, 0x20($s0)
/* 08D8 */ lwc1   $f6, 0x14($a0)
/* 08DC */ sw     $zero, 0x18($sp)
/* 08E0 */ sw     $t1, 0x14($sp)
/* 08E4 */ sub.s  $f8, $f4, $f6
/* 08E8 */ sw     $t0, 0x10($sp)
/* 08EC */ swc1   $f8, 0x78($sp)
/* 08F0 */ lw     $t3, 0x0($t2)
/* 08F4 */ lw     $t9, 0x4($t3)
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ lwc1   $f10, 0x0($s0)
/* 0904 */ lw     $gp, 0x40($sp)
/* 0908 */ swc1   $f10, 0x70($sp)
/* 090C */ lwc1   $f16, 0x10($s0)
/* 0910 */ swc1   $f16, 0x74($sp)
/* 0914 */ lwc1   $f18, 0x20($s0)
/* 0918 */ swc1   $f18, 0x78($sp)
/* 091C */ lbu    $t4, 0x16B($s3)
.L920:
/* 0920 */ slti   $at, $t4, 0x15
/* 0924 */ bnel   $at, $zero, .L9F0
/* 0928 */ lwc1   $f10, 0x0($s0)
/* 092C */ lwc1   $f4, 0x0($s0)
/* 0930 */ lw     $t9, GOT_mathRnd($gp)
/* 0934 */ or     $a0, $zero, $zero
/* 0938 */ swc1   $f4, 0x70($sp)
/* 093C */ lwc1   $f6, 0x10($s0)
/* 0940 */ addiu  $a1, $zero, 0x4
/* 0944 */ swc1   $f6, 0x74($sp)
/* 0948 */ lwc1   $f8, 0x20($s0)
/* 094C */ sh     $s1, 0x68($sp)
/* 0950 */ jalr   $t9
/* 0954 */ swc1   $f8, 0x78($sp)
/* 0958 */ bnez   $v0, .L998
/* 095C */ lw     $gp, 0x40($sp)
/* 0960 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0964 */ addiu  $t5, $zero, -0x1
/* 0968 */ sw     $t5, 0x10($sp)
/* 096C */ lw     $t6, 0x0($t6)
/* 0970 */ sw     $zero, 0x14($sp)
/* 0974 */ or     $a0, $s4, $zero
/* 0978 */ lw     $t7, 0x0($t6)
/* 097C */ addiu  $a1, $zero, 0x7F
/* 0980 */ addiu  $a2, $sp, 0x64
/* 0984 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0988 */ addiu  $a3, $zero, 0x1
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lw     $gp, 0x40($sp)
.L998:
/* 0998 */ lw     $t9, GOT_mathRnd($gp)
/* 099C */ or     $a0, $zero, $zero
/* 09A0 */ addiu  $a1, $zero, 0x4
/* 09A4 */ jalr   $t9
/* 09A8 */ nop
/* 09AC */ bnez   $v0, .L9EC
/* 09B0 */ lw     $gp, 0x40($sp)
/* 09B4 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 09B8 */ addiu  $t8, $zero, -0x1
/* 09BC */ sw     $t8, 0x10($sp)
/* 09C0 */ lw     $t0, 0x0($t0)
/* 09C4 */ sw     $zero, 0x14($sp)
/* 09C8 */ or     $a0, $s4, $zero
/* 09CC */ lw     $t1, 0x0($t0)
/* 09D0 */ addiu  $a1, $zero, 0x7F
/* 09D4 */ addiu  $a2, $sp, 0x64
/* 09D8 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 09DC */ addiu  $a3, $zero, 0x1
/* 09E0 */ jalr   $t9
/* 09E4 */ nop
/* 09E8 */ lw     $gp, 0x40($sp)
.L9EC:
/* 09EC */ lwc1   $f10, 0x0($s0)
.L9F0:
/* 09F0 */ lw     $t9, GOT_mathRnd($gp)
/* 09F4 */ or     $a0, $zero, $zero
/* 09F8 */ swc1   $f10, 0x70($sp)
/* 09FC */ lwc1   $f16, 0x10($s0)
/* 0A00 */ addiu  $a1, $zero, 0x2
/* 0A04 */ swc1   $f16, 0x74($sp)
/* 0A08 */ lwc1   $f18, 0x20($s0)
/* 0A0C */ sh     $s1, 0x68($sp)
/* 0A10 */ jalr   $t9
/* 0A14 */ swc1   $f18, 0x78($sp)
/* 0A18 */ bnez   $v0, .LA58
/* 0A1C */ lw     $gp, 0x40($sp)
/* 0A20 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0A24 */ addiu  $t2, $zero, -0x1
/* 0A28 */ sw     $t2, 0x10($sp)
/* 0A2C */ lw     $t3, 0x0($t3)
/* 0A30 */ sw     $zero, 0x14($sp)
/* 0A34 */ or     $a0, $s4, $zero
/* 0A38 */ lw     $t4, 0x0($t3)
/* 0A3C */ addiu  $a1, $zero, 0x7E
/* 0A40 */ addiu  $a2, $sp, 0x64
/* 0A44 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0A48 */ addiu  $a3, $zero, 0x1
/* 0A4C */ jalr   $t9
/* 0A50 */ nop
/* 0A54 */ lw     $gp, 0x40($sp)
.LA58:
/* 0A58 */ addiu  $t5, $zero, 0x1
/* 0A5C */ sb     $t5, 0x1B($s2)
/* 0A60 */ lw     $t6, 0x8C($sp)
/* 0A64 */ addiu  $s5, $s5, 0x1
/* 0A68 */ addiu  $t7, $t6, 0x1
/* 0A6C */ sw     $t7, 0x8C($sp)
.LA70:
/* 0A70 */ addiu  $s1, $s1, 0x1
/* 0A74 */ addiu  $at, $zero, 0x3
/* 0A78 */ bnel   $s1, $at, .L778
/* 0A7C */ slti   $at, $s1, 0x3
/* 0A80 */ lh     $t8, 0x34($s3)
/* 0A84 */ lh     $t0, 0x30($s3)
/* 0A88 */ lh     $t2, 0x32($s3)
/* 0A8C */ addu   $t1, $t8, $t0
/* 0A90 */ addu   $v0, $t1, $t2
/* 0A94 */ slti   $at, $v0, 0x12C
/* 0A98 */ beqz   $at, .LBB8
/* 0A9C */ slti   $at, $v0, 0x101
/* 0AA0 */ bnel   $at, $zero, .LB04
/* 0AA4 */ slti   $at, $v0, 0x81
/* 0AA8 */ lw     $t9, GOT_mathRnd($gp)
/* 0AAC */ or     $a0, $zero, $zero
/* 0AB0 */ addiu  $a1, $zero, 0x9
/* 0AB4 */ jalr   $t9
/* 0AB8 */ nop
/* 0ABC */ bnez   $v0, .LBB8
/* 0AC0 */ lw     $gp, 0x40($sp)
/* 0AC4 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0AC8 */ addiu  $t3, $zero, -0x1
/* 0ACC */ sw     $t3, 0x10($sp)
/* 0AD0 */ lw     $t4, 0x0($t4)
/* 0AD4 */ sw     $zero, 0x14($sp)
/* 0AD8 */ or     $a0, $s4, $zero
/* 0ADC */ lw     $t9, 0x0($t4)
/* 0AE0 */ addiu  $a1, $zero, 0x83
/* 0AE4 */ or     $a2, $zero, $zero
/* 0AE8 */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 0AEC */ or     $a3, $zero, $zero
/* 0AF0 */ jalr   $t9
/* 0AF4 */ nop
/* 0AF8 */ b      .LBB8
/* 0AFC */ lw     $gp, 0x40($sp)
/* 0B00 */ slti   $at, $v0, 0x81
.LB04:
/* 0B04 */ bnez   $at, .LB64
/* 0B08 */ nop
/* 0B0C */ lw     $t9, GOT_mathRnd($gp)
/* 0B10 */ or     $a0, $zero, $zero
/* 0B14 */ addiu  $a1, $zero, 0x6
/* 0B18 */ jalr   $t9
/* 0B1C */ nop
/* 0B20 */ bnez   $v0, .LBB8
/* 0B24 */ lw     $gp, 0x40($sp)
/* 0B28 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0B2C */ addiu  $t5, $zero, -0x1
/* 0B30 */ sw     $t5, 0x10($sp)
/* 0B34 */ lw     $t6, 0x0($t6)
/* 0B38 */ sw     $zero, 0x14($sp)
/* 0B3C */ or     $a0, $s4, $zero
/* 0B40 */ lw     $t7, 0x0($t6)
/* 0B44 */ addiu  $a1, $zero, 0x82
/* 0B48 */ or     $a2, $zero, $zero
/* 0B4C */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0B50 */ or     $a3, $zero, $zero
/* 0B54 */ jalr   $t9
/* 0B58 */ nop
/* 0B5C */ b      .LBB8
/* 0B60 */ lw     $gp, 0x40($sp)
.LB64:
/* 0B64 */ lw     $t9, GOT_mathRnd($gp)
/* 0B68 */ or     $a0, $zero, $zero
/* 0B6C */ addiu  $a1, $zero, 0x3
/* 0B70 */ jalr   $t9
/* 0B74 */ nop
/* 0B78 */ bnez   $v0, .LBB8
/* 0B7C */ lw     $gp, 0x40($sp)
/* 0B80 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0B84 */ addiu  $t8, $zero, -0x1
/* 0B88 */ sw     $t8, 0x10($sp)
/* 0B8C */ lw     $t0, 0x0($t0)
/* 0B90 */ sw     $zero, 0x14($sp)
/* 0B94 */ or     $a0, $s4, $zero
/* 0B98 */ lw     $t1, 0x0($t0)
/* 0B9C */ addiu  $a1, $zero, 0x81
/* 0BA0 */ or     $a2, $zero, $zero
/* 0BA4 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0BA8 */ or     $a3, $zero, $zero
/* 0BAC */ jalr   $t9
/* 0BB0 */ nop
/* 0BB4 */ lw     $gp, 0x40($sp)
.LBB8:
/* 0BB8 */ lh     $v0, 0x30($s3)
/* 0BBC */ bnel   $v0, $zero, .LBE0
/* 0BC0 */ lbu    $t4, 0x16A($s3)
/* 0BC4 */ lh     $t2, 0x32($s3)
/* 0BC8 */ bnel   $t2, $zero, .LBE0
/* 0BCC */ lbu    $t4, 0x16A($s3)
/* 0BD0 */ lh     $t3, 0x34($s3)
/* 0BD4 */ beqz   $t3, .LD80
/* 0BD8 */ nop
/* 0BDC */ lbu    $t4, 0x16A($s3)
.LBE0:
/* 0BE0 */ slti   $at, $t4, 0x65
/* 0BE4 */ bnel   $at, $zero, .LC84
/* 0BE8 */ lbu    $t4, 0x168($s3)
/* 0BEC */ beqz   $v0, .LC48
/* 0BF0 */ nop
/* 0BF4 */ lh     $t5, 0x32($s3)
/* 0BF8 */ beqz   $t5, .LC48
/* 0BFC */ nop
/* 0C00 */ lh     $t6, 0x34($s3)
/* 0C04 */ beqz   $t6, .LC48
/* 0C08 */ nop
/* 0C0C */ lw     $t8, GOT_data($gp)
/* 0C10 */ addiu  $t7, $zero, -0x1
/* 0C14 */ sw     $t7, 0x10($sp)
/* 0C18 */ lw     $t8, %lo(data_10)($t8)
/* 0C1C */ sw     $zero, 0x14($sp)
/* 0C20 */ or     $a0, $s4, $zero
/* 0C24 */ lw     $t0, 0x0($t8)
/* 0C28 */ or     $a1, $zero, $zero
/* 0C2C */ or     $a2, $zero, $zero
/* 0C30 */ lw     $t9, 0x4($t0)
/* 0C34 */ addiu  $a3, $zero, 0x1
/* 0C38 */ jalr   $t9
/* 0C3C */ nop
/* 0C40 */ b      .LC80
/* 0C44 */ lw     $gp, 0x40($sp)
.LC48:
/* 0C48 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0C4C */ addiu  $t1, $zero, -0x1
/* 0C50 */ sw     $t1, 0x10($sp)
/* 0C54 */ lw     $t2, 0x0($t2)
/* 0C58 */ sw     $zero, 0x14($sp)
/* 0C5C */ or     $a0, $s4, $zero
/* 0C60 */ lw     $t3, 0x0($t2)
/* 0C64 */ addiu  $a1, $zero, 0x7B
/* 0C68 */ or     $a2, $zero, $zero
/* 0C6C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0C70 */ or     $a3, $zero, $zero
/* 0C74 */ jalr   $t9
/* 0C78 */ nop
/* 0C7C */ lw     $gp, 0x40($sp)
.LC80:
/* 0C80 */ lbu    $t4, 0x168($s3)
.LC84:
/* 0C84 */ slti   $at, $t4, 0x65
/* 0C88 */ bnel   $at, $zero, .LCF4
/* 0C8C */ lbu    $t2, 0x169($s3)
/* 0C90 */ lh     $t5, 0x30($s3)
/* 0C94 */ sb     $zero, 0x168($s3)
/* 0C98 */ beql   $t5, $zero, .LCF4
/* 0C9C */ lbu    $t2, 0x169($s3)
/* 0CA0 */ lh     $t6, 0x32($s3)
/* 0CA4 */ beql   $t6, $zero, .LCF4
/* 0CA8 */ lbu    $t2, 0x169($s3)
/* 0CAC */ lh     $t7, 0x34($s3)
/* 0CB0 */ beql   $t7, $zero, .LCF4
/* 0CB4 */ lbu    $t2, 0x169($s3)
/* 0CB8 */ lw     $t0, GOT_data($gp)
/* 0CBC */ addiu  $t8, $zero, -0x1
/* 0CC0 */ sw     $t8, 0x10($sp)
/* 0CC4 */ lw     $t0, %lo(data_10)($t0)
/* 0CC8 */ sw     $zero, 0x14($sp)
/* 0CCC */ or     $a0, $s4, $zero
/* 0CD0 */ lw     $t1, 0x0($t0)
/* 0CD4 */ or     $a1, $zero, $zero
/* 0CD8 */ or     $a2, $zero, $zero
/* 0CDC */ lw     $t9, 0x4($t1)
/* 0CE0 */ addiu  $a3, $zero, 0x1
/* 0CE4 */ jalr   $t9
/* 0CE8 */ nop
/* 0CEC */ lw     $gp, 0x40($sp)
/* 0CF0 */ lbu    $t2, 0x169($s3)
.LCF4:
/* 0CF4 */ slti   $at, $t2, 0x65
/* 0CF8 */ bnel   $at, $zero, .LD08
/* 0CFC */ lbu    $t3, 0x16A($s3)
/* 0D00 */ sb     $zero, 0x169($s3)
/* 0D04 */ lbu    $t3, 0x16A($s3)
.LD08:
/* 0D08 */ slti   $at, $t3, 0x65
/* 0D0C */ bnel   $at, $zero, .LD1C
/* 0D10 */ lbu    $v0, 0x16B($s3)
/* 0D14 */ sb     $zero, 0x16A($s3)
/* 0D18 */ lbu    $v0, 0x16B($s3)
.LD1C:
/* 0D1C */ slti   $at, $v0, 0x15
/* 0D20 */ bnez   $at, .LD30
/* 0D24 */ nop
/* 0D28 */ sb     $zero, 0x16B($s3)
/* 0D2C */ andi   $v0, $zero, 0xFF
.LD30:
/* 0D30 */ lw     $t5, GOT_D_8008C950($gp)
/* 0D34 */ lbu    $t4, 0x168($s3)
/* 0D38 */ lw     $t8, GOT_D_8008C950($gp)
/* 0D3C */ lbu    $t5, 0x0($t5)
/* 0D40 */ lbu    $t7, 0x169($s3)
/* 0D44 */ lw     $t9, GOT_D_8008C950($gp)
/* 0D48 */ addu   $t6, $t4, $t5
/* 0D4C */ sb     $t6, 0x168($s3)
/* 0D50 */ lbu    $t8, 0x0($t8)
/* 0D54 */ lbu    $t1, 0x16A($s3)
/* 0D58 */ lw     $t3, GOT_D_8008C950($gp)
/* 0D5C */ addu   $t0, $t7, $t8
/* 0D60 */ sb     $t0, 0x169($s3)
/* 0D64 */ lbu    $t9, 0x0($t9)
/* 0D68 */ addu   $t2, $t1, $t9
/* 0D6C */ sb     $t2, 0x16A($s3)
/* 0D70 */ lbu    $t3, 0x0($t3)
/* 0D74 */ addu   $t4, $v0, $t3
/* 0D78 */ b      .LDD4
/* 0D7C */ sb     $t4, 0x16B($s3)
.LD80:
/* 0D80 */ lw     $t9, GOT_mathRnd($gp)
/* 0D84 */ or     $a0, $zero, $zero
/* 0D88 */ addiu  $a1, $zero, 0x14
/* 0D8C */ jalr   $t9
/* 0D90 */ nop
/* 0D94 */ bnez   $v0, .LDD4
/* 0D98 */ lw     $gp, 0x40($sp)
/* 0D9C */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0DA0 */ addiu  $t5, $zero, -0x1
/* 0DA4 */ sw     $t5, 0x10($sp)
/* 0DA8 */ lw     $t6, 0x0($t6)
/* 0DAC */ sw     $zero, 0x14($sp)
/* 0DB0 */ or     $a0, $s4, $zero
/* 0DB4 */ lw     $t7, 0x0($t6)
/* 0DB8 */ addiu  $a1, $zero, 0x7B
/* 0DBC */ or     $a2, $zero, $zero
/* 0DC0 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0DC4 */ or     $a3, $zero, $zero
/* 0DC8 */ jalr   $t9
/* 0DCC */ nop
/* 0DD0 */ lw     $gp, 0x40($sp)
.LDD4:
/* 0DD4 */ lw     $t8, 0x8C($sp)
/* 0DD8 */ addiu  $at, $zero, 0x3
/* 0DDC */ bnel   $t8, $at, .LE40
/* 0DE0 */ lh     $v1, 0x150($s3)
/* 0DE4 */ lh     $v1, 0x150($s3)
/* 0DE8 */ bnez   $v1, .LE2C
/* 0DEC */ nop
/* 0DF0 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0DF4 */ sw     $zero, 0x10($sp)
/* 0DF8 */ sw     $zero, 0x14($sp)
/* 0DFC */ lw     $t0, 0x0($t0)
/* 0E00 */ sw     $zero, 0x18($sp)
/* 0E04 */ or     $a0, $s4, $zero
/* 0E08 */ lw     $t1, 0x0($t0)
/* 0E0C */ addiu  $a1, $zero, 0x798
/* 0E10 */ addiu  $a2, $zero, 0x7F
/* 0E14 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0E18 */ or     $a3, $zero, $zero
/* 0E1C */ jalr   $t9
/* 0E20 */ nop
/* 0E24 */ lw     $gp, 0x40($sp)
/* 0E28 */ lh     $v1, 0x150($s3)
.LE2C:
/* 0E2C */ lw     $t2, GOT_D_8008C950($gp)
/* 0E30 */ lbu    $t2, 0x0($t2)
/* 0E34 */ addu   $t3, $v1, $t2
/* 0E38 */ sh     $t3, 0x150($s3)
/* 0E3C */ lh     $v1, 0x150($s3)
.LE40:
/* 0E40 */ slti   $at, $v1, 0x1F
/* 0E44 */ bnel   $at, $zero, .LE84
/* 0E48 */ slti   $at, $v1, 0x3C
/* 0E4C */ lw     $t9, GOT_bitTableSet($gp)
/* 0E50 */ addiu  $a0, $zero, 0x4E0
/* 0E54 */ addiu  $a1, $zero, 0x1
/* 0E58 */ jalr   $t9
/* 0E5C */ nop
/* 0E60 */ lw     $gp, 0x40($sp)
/* 0E64 */ addiu  $a0, $zero, 0x1D9
/* 0E68 */ or     $a1, $zero, $zero
/* 0E6C */ lw     $t9, GOT_bitTableSet($gp)
/* 0E70 */ jalr   $t9
/* 0E74 */ nop
/* 0E78 */ lw     $gp, 0x40($sp)
/* 0E7C */ lh     $v1, 0x150($s3)
/* 0E80 */ slti   $at, $v1, 0x3C
.LE84:
/* 0E84 */ bnez   $at, .LF18
/* 0E88 */ addiu  $t4, $v1, -0x3C
/* 0E8C */ mtc1   $t4, $f4
/* 0E90 */ lui    $at, 0x41F0
/* 0E94 */ mtc1   $at, $f6
/* 0E98 */ cvt.s.w $f0, $f4
/* 0E9C */ sll    $t5, $s5, 3
/* 0EA0 */ subu   $t5, $t5, $s5
/* 0EA4 */ sll    $t5, $t5, 2
/* 0EA8 */ addu   $v0, $s3, $t5
/* 0EAC */ addiu  $t6, $zero, 0x1
/* 0EB0 */ div.s  $f0, $f0, $f6
/* 0EB4 */ sb     $t6, 0x53($v0)
/* 0EB8 */ sb     $zero, 0x50($v0)
/* 0EBC */ sb     $zero, 0x51($v0)
/* 0EC0 */ sb     $zero, 0x52($v0)
/* 0EC4 */ lwc1   $f8, 0xC($s4)
/* 0EC8 */ lui    $at, 0x4170
/* 0ECC */ mtc1   $at, $f16
/* 0ED0 */ swc1   $f8, 0x38($v0)
/* 0ED4 */ lwc1   $f10, 0x10($s4)
/* 0ED8 */ lui    $at, 0x437A
/* 0EDC */ lwc1   $f6, 0x38($v0)
/* 0EE0 */ addiu  $v0, $v0, 0x38
/* 0EE4 */ add.s  $f18, $f10, $f16
/* 0EE8 */ mtc1   $at, $f10
/* 0EEC */ nop
/* 0EF0 */ mul.s  $f16, $f10, $f0
/* 0EF4 */ swc1   $f18, 0x8($v0)
/* 0EF8 */ lwc1   $f4, 0x14($s4)
/* 0EFC */ lwc1   $f8, 0x8($v0)
/* 0F00 */ swc1   $f6, 0x4($v0)
/* 0F04 */ swc1   $f4, 0x10($v0)
/* 0F08 */ lwc1   $f4, 0x10($v0)
/* 0F0C */ sub.s  $f18, $f8, $f16
/* 0F10 */ swc1   $f4, 0x14($v0)
/* 0F14 */ swc1   $f18, 0xC($v0)
.LF18:
/* 0F18 */ lw     $t7, 0x8C($sp)
/* 0F1C */ lw     $t0, GOT_D_8008C950($gp)
/* 0F20 */ lh     $t9, 0x0($s4)
/* 0F24 */ sll    $t8, $t7, 6
/* 0F28 */ lbu    $t0, 0x0($t0)
/* 0F2C */ subu   $t8, $t8, $t7
/* 0F30 */ sll    $t8, $t8, 1
/* 0F34 */ multu  $t8, $t0
/* 0F38 */ mflo   $t1
/* 0F3C */ addu   $t2, $t9, $t1
/* 0F40 */ sh     $t2, 0x0($s4)
/* 0F44 */ lw     $t3, 0x8C($sp)
.LF48:
/* 0F48 */ beql   $t3, $zero, .L1064
/* 0F4C */ or     $s2, $zero, $zero
/* 0F50 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0F54 */ lw     $a0, 0x154($s3)
/* 0F58 */ lw     $t4, 0x0($t4)
/* 0F5C */ lw     $t5, 0x0($t4)
/* 0F60 */ lw     $t9, 0x24($t5)  # gDLL_amsfx[8]
/* 0F64 */ jalr   $t9
/* 0F68 */ nop
/* 0F6C */ bnez   $v0, .LF98
/* 0F70 */ lw     $gp, 0x40($sp)
/* 0F74 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0F78 */ lw     $a0, 0x154($s3)
/* 0F7C */ lw     $t6, 0x0($t6)
/* 0F80 */ lw     $t7, 0x0($t6)
/* 0F84 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0F88 */ jalr   $t9
/* 0F8C */ nop
/* 0F90 */ lw     $gp, 0x40($sp)
/* 0F94 */ sw     $zero, 0x154($s3)
.LF98:
/* 0F98 */ lw     $t8, 0x154($s3)
/* 0F9C */ lw     $t2, 0x8C($sp)
/* 0FA0 */ bnel   $t8, $zero, .LFF4
/* 0FA4 */ mtc1   $t2, $f10
/* 0FA8 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0FAC */ sw     $zero, 0x10($sp)
/* 0FB0 */ sw     $zero, 0x14($sp)
/* 0FB4 */ lw     $t0, 0x0($t0)
/* 0FB8 */ sw     $zero, 0x18($sp)
/* 0FBC */ or     $a0, $s4, $zero
/* 0FC0 */ lw     $t1, 0x0($t0)
/* 0FC4 */ addiu  $a1, $zero, 0x12D
/* 0FC8 */ addiu  $a2, $zero, 0x7F
/* 0FCC */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0FD0 */ addiu  $a3, $s3, 0x154
/* 0FD4 */ jalr   $t9
/* 0FD8 */ nop
/* 0FDC */ lw     $gp, 0x40($sp)
/* 0FE0 */ lw     $at, GOT_ro($gp)
/* 0FE4 */ lwc1   $f6, %lo(ro_40)($at)
/* 0FE8 */ b      .L1060
/* 0FEC */ swc1   $f6, 0x160($s3)
/* 0FF0 */ mtc1   $t2, $f10
.LFF4:
/* 0FF4 */ lui    $at, 0x4040
/* 0FF8 */ mtc1   $at, $f16
/* 0FFC */ cvt.s.w $f8, $f10
/* 1000 */ lw     $at, GOT_ro($gp)
/* 1004 */ lwc1   $f0, 0x160($s3)
/* 1008 */ lh     $t3, 0x150($s3)
/* 100C */ lwc1   $f4, %lo(ro_44)($at)
/* 1010 */ lui    $at, 0x3D80
/* 1014 */ div.s  $f18, $f8, $f16
/* 1018 */ mtc1   $at, $f10
/* 101C */ slti   $at, $t3, 0x3C
/* 1020 */ add.s  $f2, $f18, $f4
/* 1024 */ sub.s  $f6, $f2, $f0
/* 1028 */ mul.s  $f8, $f6, $f10
/* 102C */ add.s  $f16, $f0, $f8
/* 1030 */ bnez   $at, .L103C
/* 1034 */ swc1   $f16, 0x160($s3)
/* 1038 */ swc1   $f2, 0x160($s3)
.L103C:
/* 103C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 1040 */ lw     $a0, 0x154($s3)
/* 1044 */ lw     $a1, 0x160($s3)
/* 1048 */ lw     $t4, 0x0($t4)
/* 104C */ lw     $t5, 0x0($t4)
/* 1050 */ lw     $t9, 0x18($t5)  # gDLL_amsfx[5]
/* 1054 */ jalr   $t9
/* 1058 */ nop
/* 105C */ lw     $gp, 0x40($sp)
.L1060:
/* 1060 */ or     $s2, $zero, $zero
.L1064:
/* 1064 */ or     $v1, $s3, $zero
/* 1068 */ addiu  $s1, $zero, 0x6
.L106C:
/* 106C */ lh     $v0, 0x30($v1)
/* 1070 */ beqz   $v0, .L115C
/* 1074 */ slti   $at, $v0, 0x80
/* 1078 */ beql   $at, $zero, .L1160
/* 107C */ addiu  $s2, $s2, 0x2
/* 1080 */ lw     $t6, GOT_D_8008C950($gp)
/* 1084 */ or     $s0, $v0, $zero
/* 1088 */ lbu    $t6, 0x0($t6)
/* 108C */ addu   $t7, $v0, $t6
/* 1090 */ bne    $v0, $s6, .L10F4
/* 1094 */ sh     $t7, 0x30($v1)
/* 1098 */ lh     $t8, 0x30($v1)
/* 109C */ slti   $at, $t8, 0x2
/* 10A0 */ bnel   $at, $zero, .L10F8
/* 10A4 */ slti   $at, $s0, 0x1E
/* 10A8 */ lw     $t0, 0x158($s3)
/* 10AC */ bnel   $t0, $zero, .L10F8
/* 10B0 */ slti   $at, $s0, 0x1E
/* 10B4 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 10B8 */ sw     $zero, 0x10($sp)
/* 10BC */ sw     $zero, 0x14($sp)
/* 10C0 */ lw     $t1, 0x0($t1)
/* 10C4 */ sw     $zero, 0x18($sp)
/* 10C8 */ sw     $v1, 0x50($sp)
/* 10CC */ lw     $t2, 0x0($t1)
/* 10D0 */ or     $a0, $s4, $zero
/* 10D4 */ addiu  $a1, $zero, 0x12E
/* 10D8 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 10DC */ addiu  $a2, $zero, 0x7F
/* 10E0 */ addiu  $a3, $s3, 0x158
/* 10E4 */ jalr   $t9
/* 10E8 */ nop
/* 10EC */ lw     $gp, 0x40($sp)
/* 10F0 */ lw     $v1, 0x50($sp)
.L10F4:
/* 10F4 */ slti   $at, $s0, 0x1E
.L10F8:
/* 10F8 */ beql   $at, $zero, .L1160
/* 10FC */ addiu  $s2, $s2, 0x2
/* 1100 */ lh     $t3, 0x30($v1)
/* 1104 */ slti   $at, $t3, 0x1E
/* 1108 */ bnel   $at, $zero, .L1160
/* 110C */ addiu  $s2, $s2, 0x2
/* 1110 */ lw     $t4, 0x15C($s3)
/* 1114 */ bnel   $t4, $zero, .L1160
/* 1118 */ addiu  $s2, $s2, 0x2
/* 111C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 1120 */ sw     $zero, 0x10($sp)
/* 1124 */ sw     $zero, 0x14($sp)
/* 1128 */ lw     $t5, 0x0($t5)
/* 112C */ sw     $zero, 0x18($sp)
/* 1130 */ sw     $v1, 0x50($sp)
/* 1134 */ lw     $t6, 0x0($t5)
/* 1138 */ or     $a0, $s4, $zero
/* 113C */ addiu  $a1, $zero, 0x12F
/* 1140 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 1144 */ addiu  $a2, $zero, 0x7F
/* 1148 */ addiu  $a3, $s3, 0x15C
/* 114C */ jalr   $t9
/* 1150 */ nop
/* 1154 */ lw     $gp, 0x40($sp)
/* 1158 */ lw     $v1, 0x50($sp)
.L115C:
/* 115C */ addiu  $s2, $s2, 0x2
.L1160:
/* 1160 */ bne    $s2, $s1, .L106C
/* 1164 */ addiu  $v1, $v1, 0x2
/* 1168 */ lw     $t8, GOT_D_8008C950($gp)
/* 116C */ lh     $t7, 0x0($s4)
/* 1170 */ lbu    $t8, 0x0($t8)
/* 1174 */ sll    $t0, $t8, 2
/* 1178 */ addu   $t0, $t0, $t8
/* 117C */ sll    $t0, $t0, 2
/* 1180 */ addu   $t0, $t0, $t8
/* 1184 */ sll    $t0, $t0, 1
/* 1188 */ addu   $t1, $t7, $t0
/* 118C */ sh     $t1, 0x0($s4)
/* 1190 */ lw     $ra, 0x44($sp)
/* 1194 */ lw     $s0, 0x24($sp)
/* 1198 */ lw     $s1, 0x28($sp)
/* 119C */ lw     $s2, 0x2C($sp)
/* 11A0 */ lw     $s3, 0x30($sp)
/* 11A4 */ lw     $s4, 0x34($sp)
/* 11A8 */ lw     $s5, 0x38($sp)
/* 11AC */ lw     $s6, 0x3C($sp)
/* 11B0 */ jr     $ra
/* 11B4 */ addiu  $sp, $sp, 0xA8

# type 1: turns and answers message 0x110004
glabel CFMainCrystal_updateOther
/* 11B8 */ lui    $gp, 0x0
/* 11BC */ ori    $gp, $gp, 0x0
/* 11C0 */ nop
/* 11C4 */ addiu  $sp, $sp, -0x40
/* 11C8 */ sw     $s4, 0x24($sp)
/* 11CC */ sw     $s3, 0x20($sp)
/* 11D0 */ sw     $s2, 0x1C($sp)
/* 11D4 */ sw     $s1, 0x18($sp)
/* 11D8 */ or     $s1, $a0, $zero
/* 11DC */ addiu  $s2, $sp, 0x38
/* 11E0 */ addiu  $s3, $sp, 0x3C
/* 11E4 */ addiu  $s4, $sp, 0x34
/* 11E8 */ sw     $ra, 0x2C($sp)
/* 11EC */ sw     $gp, 0x28($sp)
/* 11F0 */ sw     $s0, 0x14($sp)
/* 11F4 */ lw     $t9, GOT_objPopMessage($gp)
/* 11F8 */ sw     $zero, 0x34($sp)
/* 11FC */ or     $a0, $s1, $zero
/* 1200 */ or     $a1, $s2, $zero
/* 1204 */ or     $a2, $s3, $zero
/* 1208 */ jalr   $t9
/* 120C */ or     $a3, $s4, $zero
/* 1210 */ beqz   $v0, .L1268
/* 1214 */ lw     $gp, 0x28($sp)
/* 1218 */ lui    $s0, 0x11
/* 121C */ ori    $s0, $s0, 0x4
.L1220:
/* 1220 */ lw     $t6, 0x38($sp)
/* 1224 */ lw     $a0, 0x3C($sp)
/* 1228 */ bne    $t6, $s0, .L1248
/* 122C */ nop
/* 1230 */ lw     $t9, GOT_objSendMessage($gp)
/* 1234 */ or     $a1, $s0, $zero
/* 1238 */ or     $a2, $s1, $zero
/* 123C */ jalr   $t9
/* 1240 */ or     $a3, $zero, $zero
/* 1244 */ lw     $gp, 0x28($sp)
.L1248:
/* 1248 */ lw     $t9, GOT_objPopMessage($gp)
/* 124C */ or     $a0, $s1, $zero
/* 1250 */ or     $a1, $s2, $zero
/* 1254 */ or     $a2, $s3, $zero
/* 1258 */ jalr   $t9
/* 125C */ or     $a3, $s4, $zero
/* 1260 */ bnez   $v0, .L1220
/* 1264 */ lw     $gp, 0x28($sp)
.L1268:
/* 1268 */ lw     $t8, GOT_D_8008C950($gp)
/* 126C */ lw     $at, GOT_bss($gp)
/* 1270 */ lbu    $t8, 0x0($t8)
/* 1274 */ sw     $s1, %lo(bss_0)($at)
/* 1278 */ lh     $t7, 0x0($s1)
/* 127C */ sll    $t9, $t8, 2
/* 1280 */ subu   $t9, $t9, $t8
/* 1284 */ sll    $t9, $t9, 3
/* 1288 */ subu   $t9, $t9, $t8
/* 128C */ sll    $t9, $t9, 2
/* 1290 */ subu   $t9, $t9, $t8
/* 1294 */ sll    $t9, $t9, 1
/* 1298 */ addu   $t0, $t7, $t9
/* 129C */ sh     $t0, 0x0($s1)
/* 12A0 */ lw     $ra, 0x2C($sp)
/* 12A4 */ lw     $s0, 0x14($sp)
/* 12A8 */ lw     $s1, 0x18($sp)
/* 12AC */ lw     $s2, 0x1C($sp)
/* 12B0 */ lw     $s3, 0x20($sp)
/* 12B4 */ lw     $s4, 0x24($sp)
/* 12B8 */ jr     $ra
/* 12BC */ addiu  $sp, $sp, 0x40

dll_rodata
ro_0:
    .asciz "Setting  FY %f \n"
    .balign 4
    .asciz " Cry action %d\n"
    .balign 4
    .asciz " Cry action %d\n"
    .balign 4
ro_34:
    .word 0x44F32000  # 1945f
ro_38:
    .word 0x44F32000  # 1945f
ro_3C:
    .word 0x44F32000  # 1945f
ro_40:
    .word 0x3F28F5C3  # 0.66f
ro_44:
    .word 0x3EA8F5C3  # 0.33f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_C:
    .word 0x00000000
data_10:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
