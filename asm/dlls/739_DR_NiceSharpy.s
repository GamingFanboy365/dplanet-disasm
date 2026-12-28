# DLL 739 (id 0x8212): DR_NiceSharpy (objects: DR_NiceSharpy, DR_SupGuardClaw)
# text 0xF50, rodata 0xB0, data 0x40, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DR_NiceSharpy_ctor
dll_dtor   DR_NiceSharpy_dtor
dll_export DR_NiceSharpy_setup  # 0
dll_export DR_NiceSharpy_control  # 1
dll_export DR_NiceSharpy_update  # 2
dll_export DR_NiceSharpy_print  # 3
dll_export DR_NiceSharpy_free  # 4
dll_export DR_NiceSharpy_getModelFlags  # 5
dll_export DR_NiceSharpy_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddToGroup, 0x14
got_import objListRemove, 0x18
got_import hitAddExtraObject, 0x1C
got_import mathRnd, 0x20
got_import objSetAnim, 0x24
got_import menuSet, 0x28
got_import D_8008CA24, 0x2C
got_import bitTableSet, 0x30
got_import func_80060B20, 0x34
got_import D_8008C950, 0x38
got_import func_80034B54, 0x3C
got_import D_8008C958, 0x40
got_import objAdvanceAnim, 0x44
got_import objBlinkEyes, 0x48
got_import objUpdateJawSound, 0x4C
got_import objFindNearestInGroup, 0x50
got_import objDrawModel, 0x54
got_import func_80014A80, 0x58
got_import objRemoveFromGroup, 0x5C
got_import objGetPlayer, 0x60
got_import objHitsOn, 0x64
got_import func_800267A4, 0x68
got_import gDLL_animseq, 0x6C
got_import joyMaskButtons, 0x70
got_import gDLL_hud, 0x74
got_import func_8002394C, 0x78
got_import vec3fDistanceXZ, 0x7C
got_import objSetAttack, 0x80
got_import gDLL_amsfx, 0x84
dll_gp_relocs
    .word DR_NiceSharpy_setup
    .word DR_NiceSharpy_control
    .word DR_NiceSharpy_print
    .word DR_NiceSharpy_free
    .word DR_NiceSharpy_seqCallback
    .word DR_NiceSharpy_controlNice
    .word DR_NiceSharpy_controlGuard
    .word DR_NiceSharpy_animSounds
dll_data_relocs
dll_got_end

dll_text

glabel DR_NiceSharpy_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_NiceSharpy_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_NiceSharpy_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x48
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s0, 0x20($sp)
/* 003C */ sw     $a2, 0x50($sp)
/* 0040 */ lw     $t7, GOT_data($gp)
/* 0044 */ lw     $s0, 0xB8($s1)
/* 0048 */ addiu  $t6, $sp, 0x3C
/* 004C */ addiu  $t7, $t7, %lo(data_30)
/* 0050 */ lw     $at, 0x0($t7)
/* 0054 */ lw     $t2, GOT_data($gp)
/* 0058 */ addiu  $t1, $sp, 0x34
/* 005C */ sw     $at, 0x0($t6)
/* 0060 */ lhu    $at, 0x4($t7)
/* 0064 */ addiu  $t2, $t2, %lo(data_38)
/* 0068 */ lw     $t9, GOT_text($gp)
/* 006C */ sh     $at, 0x4($t6)
/* 0070 */ lw     $at, 0x0($t2)
/* 0074 */ addiu  $t9, $t9, %lo(DR_NiceSharpy_seqCallback)
/* 0078 */ sw     $at, 0x0($t1)
/* 007C */ lhu    $at, 0x4($t2)
/* 0080 */ sh     $at, 0x4($t1)
/* 0084 */ sw     $t9, 0xBC($s1)
/* 0088 */ lb     $t8, 0x18($a1)
/* 008C */ sll    $t6, $t8, 8
/* 0090 */ sh     $t6, 0x0($s1)
/* 0094 */ lw     $t9, GOT_bitTableGet($gp)
/* 0098 */ lh     $a0, 0x1E($a1)
/* 009C */ sw     $a1, 0x4C($sp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x28($sp)
/* 00AC */ beqz   $v0, .LC0
/* 00B0 */ lw     $a1, 0x4C($sp)
/* 00B4 */ lbu    $t0, 0x556($s0)
/* 00B8 */ ori    $t4, $t0, 0x80
/* 00BC */ sb     $t4, 0x556($s0)
.LC0:
/* 00C0 */ lb     $t3, 0x19($a1)
/* 00C4 */ bnez   $t3, .LF8
/* 00C8 */ nop
/* 00CC */ lw     $t1, GOT_data($gp)
/* 00D0 */ lw     $t2, GOT_text($gp)
/* 00D4 */ lw     $t5, GOT_data($gp)
/* 00D8 */ addiu  $t1, $t1, %lo(data_18)
/* 00DC */ addiu  $t2, $t2, %lo(DR_NiceSharpy_controlNice)
/* 00E0 */ addiu  $t5, $t5, %lo(data_10)
/* 00E4 */ sw     $t1, 0x54C($s0)
/* 00E8 */ sw     $t2, 0x544($s0)
/* 00EC */ sw     $zero, 0x548($s0)
/* 00F0 */ b      .L180
/* 00F4 */ sw     $t5, 0x540($s0)
.LF8:
/* 00F8 */ lw     $t9, GOT_data($gp)
/* 00FC */ lw     $t8, GOT_text($gp)
/* 0100 */ lw     $t6, GOT_data($gp)
/* 0104 */ lw     $t7, GOT_data($gp)
/* 0108 */ addiu  $t9, $t9, %lo(data_24)
/* 010C */ addiu  $t8, $t8, %lo(DR_NiceSharpy_controlGuard)
/* 0110 */ addiu  $t6, $t6, %lo(data_0)
/* 0114 */ addiu  $t7, $t7, %lo(data_8)
/* 0118 */ sw     $t9, 0x54C($s0)
/* 011C */ sw     $t8, 0x544($s0)
/* 0120 */ sw     $t6, 0x548($s0)
/* 0124 */ sw     $t7, 0x540($s0)
/* 0128 */ lw     $t9, GOT_objAddToGroup($gp)
/* 012C */ or     $a0, $s1, $zero
/* 0130 */ addiu  $a1, $zero, 0x4
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lh     $t4, 0x556($s0)
/* 0140 */ lw     $gp, 0x28($sp)
/* 0144 */ bgez   $t4, .L16C
/* 0148 */ nop
/* 014C */ lw     $t9, GOT_objListRemove($gp)
/* 0150 */ or     $a0, $s1, $zero
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lh     $t3, 0x6($s1)
/* 0160 */ lw     $gp, 0x28($sp)
/* 0164 */ ori    $t1, $t3, 0x4000
/* 0168 */ sh     $t1, 0x6($s1)
.L16C:
/* 016C */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0170 */ or     $a0, $s1, $zero
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x28($sp)
.L180:
/* 0180 */ lw     $at, GOT_ro($gp)
/* 0184 */ or     $a0, $zero, $zero
/* 0188 */ addiu  $a1, $zero, 0x1
/* 018C */ lwc1   $f4, %lo(ro_74)($at)
/* 0190 */ swc1   $f4, 0x550($s0)
/* 0194 */ lw     $t9, GOT_mathRnd($gp)
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ lw     $t2, 0x54C($s0)
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ sll    $t5, $v0, 1
/* 01AC */ addu   $t9, $t2, $t5
/* 01B0 */ lh     $a1, 0x0($t9)
/* 01B4 */ lw     $t9, GOT_objSetAnim($gp)
/* 01B8 */ or     $a0, $s1, $zero
/* 01BC */ addiu  $a2, $zero, 0x0
/* 01C0 */ jalr   $t9
/* 01C4 */ or     $a3, $zero, $zero
/* 01C8 */ lhu    $t8, 0xB0($s1)
/* 01CC */ lw     $gp, 0x28($sp)
/* 01D0 */ addiu  $a0, $zero, 0x35
/* 01D4 */ ori    $t6, $t8, 0x2000
/* 01D8 */ sh     $t6, 0xB0($s1)
/* 01DC */ lw     $t9, GOT_menuSet($gp)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x28($sp)
/* 01EC */ addiu  $t7, $zero, 0x3
/* 01F0 */ sw     $t7, 0x10($sp)
/* 01F4 */ lw     $t0, GOT_D_8008CA24($gp)
/* 01F8 */ or     $a0, $s1, $zero
/* 01FC */ or     $a1, $s0, $zero
/* 0200 */ lw     $t0, 0x4($t0)
/* 0204 */ addiu  $a2, $zero, -0x11C7
/* 0208 */ addiu  $a3, $zero, 0x3554
/* 020C */ lw     $t4, 0x0($t0)
/* 0210 */ lw     $t9, 0xC($t4)
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x28($sp)
/* 0220 */ or     $a0, $s0, $zero
/* 0224 */ addiu  $a1, $zero, 0x12C
/* 0228 */ lw     $s1, GOT_D_8008CA24($gp)
/* 022C */ addiu  $a2, $zero, 0x78
/* 0230 */ lw     $t3, 0x4($s1)
/* 0234 */ lw     $t1, 0x0($t3)
/* 0238 */ lw     $t9, 0x18($t1)
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $t2, 0x4($s1)
/* 0248 */ lw     $gp, 0x28($sp)
/* 024C */ or     $a0, $s0, $zero
/* 0250 */ lw     $t5, 0x0($t2)
/* 0254 */ addiu  $a1, $sp, 0x34
/* 0258 */ addiu  $a2, $sp, 0x3C
/* 025C */ lw     $t9, 0x1C($t5)
/* 0260 */ addiu  $a3, $zero, 0x3
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lbu    $t8, 0x4A9($s0)
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ ori    $t6, $t8, 0xA
/* 0278 */ sb     $t6, 0x4A9($s0)
/* 027C */ lw     $ra, 0x2C($sp)
/* 0280 */ lw     $s0, 0x20($sp)
/* 0284 */ lw     $s1, 0x24($sp)
/* 0288 */ jr     $ra
/* 028C */ addiu  $sp, $sp, 0x48

# export 1
glabel DR_NiceSharpy_control
/* 0290 */ lui    $gp, 0x0
/* 0294 */ ori    $gp, $gp, 0x0
/* 0298 */ nop
/* 029C */ addiu  $sp, $sp, -0x50
/* 02A0 */ sw     $s1, 0x1C($sp)
/* 02A4 */ or     $s1, $a0, $zero
/* 02A8 */ sw     $ra, 0x24($sp)
/* 02AC */ sw     $gp, 0x20($sp)
/* 02B0 */ sw     $s0, 0x18($sp)
/* 02B4 */ lui    $at, 0x4348
/* 02B8 */ lw     $s0, 0xB8($s1)
/* 02BC */ lw     $t6, 0x4C($s1)
/* 02C0 */ mtc1   $at, $f4
/* 02C4 */ sw     $t6, 0x48($sp)
/* 02C8 */ swc1   $f4, 0x3C($sp)
/* 02CC */ lh     $t8, 0x556($s0)
/* 02D0 */ bltzl  $t8, .L318
/* 02D4 */ lw     $t5, 0x48($sp)
/* 02D8 */ lw     $t9, 0x544($s0)
/* 02DC */ or     $a0, $s1, $zero
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ beqz   $v0, .L314
/* 02EC */ lw     $gp, 0x20($sp)
/* 02F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 02F4 */ lw     $t1, 0x48($sp)
/* 02F8 */ addiu  $a1, $zero, 0x1
/* 02FC */ jalr   $t9
/* 0300 */ lh     $a0, 0x1E($t1)
/* 0304 */ lbu    $t3, 0x556($s0)
/* 0308 */ lw     $gp, 0x20($sp)
/* 030C */ ori    $t4, $t3, 0x80
/* 0310 */ sb     $t4, 0x556($s0)
.L314:
/* 0314 */ lw     $t5, 0x48($sp)
.L318:
/* 0318 */ lh     $t9, 0x0($s1)
/* 031C */ ori    $at, $zero, 0x8001
/* 0320 */ lb     $t6, 0x18($t5)
/* 0324 */ sll    $t7, $t6, 8
/* 0328 */ subu   $v1, $t7, $t9
/* 032C */ sll    $t1, $v1, 16
/* 0330 */ sra    $t2, $t1, 16
/* 0334 */ slt    $at, $t2, $at
/* 0338 */ bnez   $at, .L354
/* 033C */ or     $v1, $t2, $zero
/* 0340 */ lui    $at, 0xFFFF
/* 0344 */ ori    $at, $at, 0x1
/* 0348 */ addu   $v1, $t2, $at
/* 034C */ sll    $t3, $v1, 16
/* 0350 */ sra    $v1, $t3, 16
.L354:
/* 0354 */ slti   $at, $v1, -0x8000
/* 0358 */ beqz   $at, .L36C
/* 035C */ ori    $at, $zero, 0xFFFF
/* 0360 */ addu   $v1, $v1, $at
/* 0364 */ sll    $t5, $v1, 16
/* 0368 */ sra    $v1, $t5, 16
.L36C:
/* 036C */ beqz   $v1, .L474
/* 0370 */ nop
/* 0374 */ lw     $t9, GOT_func_80060B20($gp)
/* 0378 */ lw     $a0, GOT_ro($gp)
/* 037C */ sh     $v1, 0x46($sp)
/* 0380 */ jalr   $t9
/* 0384 */ addiu  $a0, $a0, %lo(ro_0)
/* 0388 */ lw     $t8, 0x54C($s0)
/* 038C */ lh     $t7, 0xA0($s1)
/* 0390 */ lw     $gp, 0x20($sp)
/* 0394 */ lh     $a1, 0x4($t8)
/* 0398 */ lh     $v1, 0x46($sp)
/* 039C */ or     $a0, $s1, $zero
/* 03A0 */ beql   $t7, $a1, .L3C8
/* 03A4 */ lh     $t9, 0x0($s1)
/* 03A8 */ lw     $t9, GOT_objSetAnim($gp)
/* 03AC */ addiu  $a2, $zero, 0x0
/* 03B0 */ or     $a3, $zero, $zero
/* 03B4 */ jalr   $t9
/* 03B8 */ sh     $v1, 0x46($sp)
/* 03BC */ lw     $gp, 0x20($sp)
/* 03C0 */ lh     $v1, 0x46($sp)
/* 03C4 */ lh     $t9, 0x0($s1)
.L3C8:
/* 03C8 */ addiu  $t1, $v1, 0x1
/* 03CC */ sra    $t2, $t1, 4
/* 03D0 */ addu   $t3, $t9, $t2
/* 03D4 */ sh     $t3, 0x0($s1)
/* 03D8 */ bgez   $v1, .L3E8
/* 03DC */ sra    $t4, $v1, 10
/* 03E0 */ addiu  $at, $v1, 0x3FF
/* 03E4 */ sra    $t4, $at, 10
.L3E8:
/* 03E8 */ mtc1   $t4, $f6
/* 03EC */ lw     $at, GOT_ro($gp)
/* 03F0 */ negu   $v0, $v1
/* 03F4 */ cvt.s.w $f8, $f6
/* 03F8 */ lwc1   $f10, %lo(ro_78)($at)
/* 03FC */ mul.s  $f16, $f8, $f10
/* 0400 */ bltz   $v1, .L410
/* 0404 */ swc1   $f16, 0x550($s0)
/* 0408 */ b      .L410
/* 040C */ or     $v0, $v1, $zero
.L410:
/* 0410 */ slti   $at, $v0, 0x400
/* 0414 */ beqz   $at, .L474
/* 0418 */ lw     $t5, 0x48($sp)
/* 041C */ lb     $t6, 0x18($t5)
/* 0420 */ or     $a0, $zero, $zero
/* 0424 */ addiu  $a1, $zero, 0x1
/* 0428 */ sll    $t8, $t6, 8
/* 042C */ sh     $t8, 0x0($s1)
/* 0430 */ lw     $t9, GOT_mathRnd($gp)
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ lw     $t7, 0x54C($s0)
/* 0440 */ lw     $gp, 0x20($sp)
/* 0444 */ sll    $t1, $v0, 1
/* 0448 */ addu   $t9, $t7, $t1
/* 044C */ lh     $a1, 0x0($t9)
/* 0450 */ lw     $t9, GOT_objSetAnim($gp)
/* 0454 */ or     $a0, $s1, $zero
/* 0458 */ addiu  $a2, $zero, 0x0
/* 045C */ jalr   $t9
/* 0460 */ or     $a3, $zero, $zero
/* 0464 */ lw     $gp, 0x20($sp)
/* 0468 */ lw     $at, GOT_ro($gp)
/* 046C */ lwc1   $f18, %lo(ro_7C)($at)
/* 0470 */ swc1   $f18, 0x550($s0)
.L474:
/* 0474 */ lw     $t3, GOT_D_8008C950($gp)
/* 0478 */ lh     $t2, 0x554($s0)
/* 047C */ lbu    $t3, 0x0($t3)
/* 0480 */ subu   $t4, $t2, $t3
/* 0484 */ sh     $t4, 0x554($s0)
/* 0488 */ lh     $t5, 0x554($s0)
/* 048C */ bgez   $t5, .L4EC
/* 0490 */ nop
/* 0494 */ lw     $t9, GOT_mathRnd($gp)
/* 0498 */ addiu  $a0, $zero, 0x32
/* 049C */ addiu  $a1, $zero, 0x1F4
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $gp, 0x20($sp)
/* 04AC */ sh     $v0, 0x554($s0)
/* 04B0 */ or     $a0, $zero, $zero
/* 04B4 */ lw     $t9, GOT_mathRnd($gp)
/* 04B8 */ addiu  $a1, $zero, 0x1
/* 04BC */ jalr   $t9
/* 04C0 */ nop
/* 04C4 */ lw     $gp, 0x20($sp)
/* 04C8 */ lw     $t8, 0x540($s0)
/* 04CC */ sll    $t6, $v0, 2
/* 04D0 */ lw     $t9, GOT_func_80034B54($gp)
/* 04D4 */ or     $a0, $s1, $zero
/* 04D8 */ addiu  $a1, $s0, 0x500
/* 04DC */ or     $a3, $zero, $zero
/* 04E0 */ jalr   $t9
/* 04E4 */ addu   $a2, $t6, $t8
/* 04E8 */ lw     $gp, 0x20($sp)
.L4EC:
/* 04EC */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 04F0 */ lw     $a2, GOT_D_8008C958($gp)
/* 04F4 */ lw     $a1, 0x550($s0)
/* 04F8 */ addiu  $a3, $s0, 0x524
/* 04FC */ addiu  $t7, $s0, 0x500
/* 0500 */ sw     $t7, 0x34($sp)
/* 0504 */ sw     $a3, 0x30($sp)
/* 0508 */ or     $a0, $s1, $zero
/* 050C */ jalr   $t9
/* 0510 */ lw     $a2, 0x0($a2)
/* 0514 */ beqz   $v0, .L5C8
/* 0518 */ lw     $gp, 0x20($sp)
/* 051C */ lw     $t9, GOT_mathRnd($gp)
/* 0520 */ or     $a0, $zero, $zero
/* 0524 */ addiu  $a1, $zero, 0x7
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ beqz   $v0, .L540
/* 0534 */ lw     $gp, 0x20($sp)
/* 0538 */ b      .L574
/* 053C */ or     $v1, $zero, $zero
.L540:
/* 0540 */ lw     $t9, GOT_mathRnd($gp)
/* 0544 */ or     $a0, $zero, $zero
/* 0548 */ addiu  $a1, $zero, 0x1
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ beqz   $v0, .L564
/* 0558 */ lw     $gp, 0x20($sp)
/* 055C */ b      .L568
/* 0560 */ addiu  $v0, $zero, 0x1
.L564:
/* 0564 */ addiu  $v0, $zero, 0x4
.L568:
/* 0568 */ sll    $v1, $v0, 16
/* 056C */ sra    $t1, $v1, 16
/* 0570 */ or     $v1, $t1, $zero
.L574:
/* 0574 */ lw     $t9, 0x54C($s0)
/* 0578 */ sll    $t0, $v1, 1
/* 057C */ or     $a0, $s1, $zero
/* 0580 */ addu   $t2, $t9, $t0
/* 0584 */ lw     $t9, GOT_objSetAnim($gp)
/* 0588 */ lh     $a1, 0x0($t2)
/* 058C */ sw     $t0, 0x2C($sp)
/* 0590 */ addiu  $a2, $zero, 0x0
/* 0594 */ jalr   $t9
/* 0598 */ or     $a3, $zero, $zero
/* 059C */ lw     $t0, 0x2C($sp)
/* 05A0 */ lw     $gp, 0x20($sp)
/* 05A4 */ bnez   $t0, .L5BC
/* 05A8 */ nop
/* 05AC */ lw     $at, GOT_ro($gp)
/* 05B0 */ lwc1   $f4, %lo(ro_80)($at)
/* 05B4 */ b      .L5C8
/* 05B8 */ swc1   $f4, 0x550($s0)
.L5BC:
/* 05BC */ lw     $at, GOT_ro($gp)
/* 05C0 */ lwc1   $f6, %lo(ro_84)($at)
/* 05C4 */ swc1   $f6, 0x550($s0)
.L5C8:
/* 05C8 */ lw     $t9, GOT_text($gp)
/* 05CC */ or     $a0, $s1, $zero
/* 05D0 */ lw     $a1, 0x30($sp)
/* 05D4 */ addiu  $t9, $t9, %lo(DR_NiceSharpy_animSounds)
/* 05D8 */ jalr   $t9
/* 05DC */ lw     $a2, 0x548($s0)
/* 05E0 */ lw     $gp, 0x20($sp)
/* 05E4 */ or     $a0, $s1, $zero
/* 05E8 */ or     $a1, $s0, $zero
/* 05EC */ lw     $t3, GOT_D_8008CA24($gp)
/* 05F0 */ lw     $t3, 0x4($t3)
/* 05F4 */ lw     $t4, 0x0($t3)
/* 05F8 */ lw     $t9, 0x4($t4)
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x20($sp)
/* 0608 */ or     $a0, $s1, $zero
/* 060C */ addiu  $a1, $s0, 0x4DC
/* 0610 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $gp, 0x20($sp)
/* 0620 */ or     $a0, $s1, $zero
/* 0624 */ lw     $a1, 0x34($sp)
/* 0628 */ lw     $t9, GOT_objUpdateJawSound($gp)
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lw     $gp, 0x20($sp)
/* 0638 */ addiu  $a0, $zero, 0x1
/* 063C */ or     $a1, $s1, $zero
/* 0640 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0644 */ addiu  $a2, $sp, 0x3C
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $gp, 0x20($sp)
/* 0654 */ beqz   $v0, .L678
/* 0658 */ or     $a0, $v0, $zero
/* 065C */ lw     $t5, 0x68($v0)
/* 0660 */ addiu  $a1, $zero, 0x2
/* 0664 */ lw     $t6, 0x0($t5)
/* 0668 */ lw     $t9, 0x3C($t6)
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $gp, 0x20($sp)
.L678:
/* 0678 */ lw     $ra, 0x24($sp)
/* 067C */ lw     $s0, 0x18($sp)
/* 0680 */ lw     $s1, 0x1C($sp)
/* 0684 */ jr     $ra
/* 0688 */ addiu  $sp, $sp, 0x50

# export 2
glabel DR_NiceSharpy_update
/* 068C */ sw     $a0, 0x0($sp)
/* 0690 */ jr     $ra
/* 0694 */ nop

# export 3
glabel DR_NiceSharpy_print
/* 0698 */ lui    $gp, 0x0
/* 069C */ ori    $gp, $gp, 0x0
/* 06A0 */ nop
/* 06A4 */ addiu  $sp, $sp, -0x30
/* 06A8 */ sw     $ra, 0x24($sp)
/* 06AC */ sw     $gp, 0x20($sp)
/* 06B0 */ lb     $t7, 0x47($sp)
/* 06B4 */ lw     $t6, 0xB8($a0)
/* 06B8 */ lw     $t8, 0x40($sp)
/* 06BC */ beqz   $t7, .L70C
/* 06C0 */ sw     $t6, 0x2C($sp)
/* 06C4 */ lw     $t9, GOT_objDrawModel($gp)
/* 06C8 */ lui    $at, 0x3F80
/* 06CC */ mtc1   $at, $f4
/* 06D0 */ sw     $t8, 0x10($sp)
/* 06D4 */ sw     $a0, 0x30($sp)
/* 06D8 */ jalr   $t9
/* 06DC */ swc1   $f4, 0x14($sp)
/* 06E0 */ lw     $gp, 0x20($sp)
/* 06E4 */ lw     $a0, 0x30($sp)
/* 06E8 */ lw     $a1, 0x2C($sp)
/* 06EC */ lw     $t9, GOT_D_8008CA24($gp)
/* 06F0 */ or     $a2, $zero, $zero
/* 06F4 */ lw     $t9, 0x4($t9)
/* 06F8 */ lw     $t0, 0x0($t9)
/* 06FC */ lw     $t9, 0x10($t0)
/* 0700 */ jalr   $t9
/* 0704 */ nop
/* 0708 */ lw     $gp, 0x20($sp)
.L70C:
/* 070C */ lw     $ra, 0x24($sp)
/* 0710 */ addiu  $sp, $sp, 0x30
/* 0714 */ jr     $ra
/* 0718 */ nop

# export 4
glabel DR_NiceSharpy_free
/* 071C */ lui    $gp, 0x0
/* 0720 */ ori    $gp, $gp, 0x0
/* 0724 */ nop
/* 0728 */ addiu  $sp, $sp, -0x28
/* 072C */ sw     $ra, 0x1C($sp)
/* 0730 */ sw     $gp, 0x18($sp)
/* 0734 */ sw     $a0, 0x28($sp)
/* 0738 */ sw     $a1, 0x2C($sp)
/* 073C */ lw     $t6, 0x28($sp)
/* 0740 */ lw     $t9, GOT_func_80014A80($gp)
/* 0744 */ addiu  $a0, $zero, 0x35
/* 0748 */ lw     $t7, 0x4C($t6)
/* 074C */ jalr   $t9
/* 0750 */ sw     $t7, 0x24($sp)
/* 0754 */ lw     $t8, 0x24($sp)
/* 0758 */ lw     $gp, 0x18($sp)
/* 075C */ lb     $t9, 0x19($t8)
/* 0760 */ beql   $t9, $zero, .L784
/* 0764 */ lw     $ra, 0x1C($sp)
/* 0768 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 076C */ lw     $a0, 0x28($sp)
/* 0770 */ addiu  $a1, $zero, 0x4
/* 0774 */ jalr   $t9
/* 0778 */ nop
/* 077C */ lw     $gp, 0x18($sp)
/* 0780 */ lw     $ra, 0x1C($sp)
.L784:
/* 0784 */ addiu  $sp, $sp, 0x28
/* 0788 */ jr     $ra
/* 078C */ nop

# export 5
glabel DR_NiceSharpy_getModelFlags
/* 0790 */ sw     $a0, 0x0($sp)
/* 0794 */ addiu  $v0, $zero, 0x43
/* 0798 */ jr     $ra
/* 079C */ nop

# export 6
glabel DR_NiceSharpy_getStateSize
/* 07A0 */ sw     $a0, 0x0($sp)
/* 07A4 */ sw     $a1, 0x4($sp)
/* 07A8 */ addiu  $v0, $zero, 0x558
/* 07AC */ jr     $ra
/* 07B0 */ nop

# sequence callback; command 1 removes the guard; reacts to the item the player shows
glabel DR_NiceSharpy_seqCallback
/* 07B4 */ lui    $gp, 0x0
/* 07B8 */ ori    $gp, $gp, 0x0
/* 07BC */ nop
/* 07C0 */ addiu  $sp, $sp, -0x50
/* 07C4 */ sw     $s4, 0x30($sp)
/* 07C8 */ sw     $s2, 0x28($sp)
/* 07CC */ or     $s2, $a0, $zero
/* 07D0 */ or     $s4, $a2, $zero
/* 07D4 */ sw     $ra, 0x3C($sp)
/* 07D8 */ sw     $gp, 0x38($sp)
/* 07DC */ sw     $s5, 0x34($sp)
/* 07E0 */ sw     $s3, 0x2C($sp)
/* 07E4 */ sw     $s1, 0x24($sp)
/* 07E8 */ sw     $s0, 0x20($sp)
/* 07EC */ sw     $a1, 0x54($sp)
/* 07F0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 07F4 */ lw     $t6, 0xB8($s2)
/* 07F8 */ jalr   $t9
/* 07FC */ sw     $t6, 0x4C($sp)
/* 0800 */ lw     $gp, 0x38($sp)
/* 0804 */ sw     $v0, 0x44($sp)
/* 0808 */ lw     $s5, 0x4C($s2)
/* 080C */ lw     $t9, GOT_objHitsOn($gp)
/* 0810 */ or     $a0, $s2, $zero
/* 0814 */ jalr   $t9
/* 0818 */ nop
/* 081C */ lw     $gp, 0x38($sp)
/* 0820 */ or     $a0, $s2, $zero
/* 0824 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0828 */ jalr   $t9
/* 082C */ nop
/* 0830 */ lbu    $v0, 0x98($s4)
/* 0834 */ lw     $gp, 0x38($sp)
/* 0838 */ or     $s0, $zero, $zero
/* 083C */ blez   $v0, .L8A8
/* 0840 */ or     $s1, $s4, $zero
/* 0844 */ addiu  $s3, $zero, 0x1
.L848:
/* 0848 */ lbu    $t7, 0x8E($s1)
/* 084C */ bnel   $s3, $t7, .L89C
/* 0850 */ addiu  $s0, $s0, 0x1
/* 0854 */ lb     $t8, 0x19($s5)
/* 0858 */ beql   $t8, $zero, .L89C
/* 085C */ addiu  $s0, $s0, 0x1
/* 0860 */ lw     $t9, GOT_objListRemove($gp)
/* 0864 */ or     $a0, $s2, $zero
/* 0868 */ jalr   $t9
/* 086C */ nop
/* 0870 */ lw     $gp, 0x38($sp)
/* 0874 */ or     $a0, $s2, $zero
/* 0878 */ lw     $t9, GOT_func_800267A4($gp)
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ lh     $t9, 0x6($s2)
/* 0888 */ lw     $gp, 0x38($sp)
/* 088C */ ori    $t0, $t9, 0x4000
/* 0890 */ sh     $t0, 0x6($s2)
/* 0894 */ lbu    $v0, 0x98($s4)
/* 0898 */ addiu  $s0, $s0, 0x1
.L89C:
/* 089C */ slt    $at, $s0, $v0
/* 08A0 */ bnez   $at, .L848
/* 08A4 */ addiu  $s1, $s1, 0x1
.L8A8:
/* 08A8 */ lw     $a2, 0x4C($sp)
/* 08AC */ lw     $t2, GOT_D_8008CA24($gp)
/* 08B0 */ or     $a0, $s2, $zero
/* 08B4 */ lw     $t1, 0x54C($a2)
/* 08B8 */ lw     $t2, 0x4($t2)
/* 08BC */ or     $a1, $s4, $zero
/* 08C0 */ lh     $a3, 0x4($t1)
/* 08C4 */ sw     $a3, 0x10($sp)
/* 08C8 */ lw     $t3, 0x0($t2)
/* 08CC */ lw     $t9, 0x14($t3)
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ beqz   $v0, .L8E8
/* 08DC */ lw     $gp, 0x38($sp)
/* 08E0 */ b      .L9A4
/* 08E4 */ addiu  $v0, $zero, 0x1
.L8E8:
/* 08E8 */ lw     $a0, 0x44($sp)
/* 08EC */ lw     $t4, 0x68($a0)
/* 08F0 */ lw     $t5, 0x0($t4)
/* 08F4 */ lw     $t9, 0x12C($t5)
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ addiu  $at, $zero, -0x1
/* 0904 */ beq    $v0, $at, .L9A0
/* 0908 */ lw     $gp, 0x38($sp)
/* 090C */ addiu  $at, $zero, 0x380
/* 0910 */ beq    $v0, $at, .L924
/* 0914 */ lw     $a0, 0x44($sp)
/* 0918 */ addiu  $at, $zero, 0x381
/* 091C */ bnel   $v0, $at, .L984
/* 0920 */ lw     $a0, 0x44($sp)
.L924:
/* 0924 */ lw     $t6, 0x68($a0)
/* 0928 */ addiu  $a1, $zero, 0x1
/* 092C */ lw     $t7, 0x0($t6)
/* 0930 */ lw     $t9, 0x130($t7)
/* 0934 */ jalr   $t9
/* 0938 */ nop
/* 093C */ lw     $gp, 0x38($sp)
/* 0940 */ lh     $a0, 0x1E($s5)
/* 0944 */ addiu  $a1, $zero, 0x1
/* 0948 */ lw     $t9, GOT_bitTableSet($gp)
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ lw     $gp, 0x38($sp)
/* 0958 */ lh     $a0, 0xB4($s2)
/* 095C */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0960 */ lw     $t8, 0x0($t8)
/* 0964 */ lw     $t0, 0x0($t8)
/* 0968 */ lw     $t9, 0x4C($t0)  # gDLL_animseq[18]
/* 096C */ jalr   $t9
/* 0970 */ nop
/* 0974 */ lw     $gp, 0x38($sp)
/* 0978 */ b      .L9A4
/* 097C */ or     $v0, $zero, $zero
/* 0980 */ lw     $a0, 0x44($sp)
.L984:
/* 0984 */ addiu  $a1, $zero, 0x2
/* 0988 */ lw     $t2, 0x68($a0)
/* 098C */ lw     $t3, 0x0($t2)
/* 0990 */ lw     $t9, 0x130($t3)
/* 0994 */ jalr   $t9
/* 0998 */ nop
/* 099C */ lw     $gp, 0x38($sp)
.L9A0:
/* 09A0 */ or     $v0, $zero, $zero
.L9A4:
/* 09A4 */ lw     $ra, 0x3C($sp)
/* 09A8 */ lw     $s0, 0x20($sp)
/* 09AC */ lw     $s1, 0x24($sp)
/* 09B0 */ lw     $s2, 0x28($sp)
/* 09B4 */ lw     $s3, 0x2C($sp)
/* 09B8 */ lw     $s4, 0x30($sp)
/* 09BC */ lw     $s5, 0x34($sp)
/* 09C0 */ jr     $ra
/* 09C4 */ addiu  $sp, $sp, 0x50

# variant 0: talks (sequence 0); true when shown item 0x380 or 0x381
glabel DR_NiceSharpy_controlNice
/* 09C8 */ lui    $gp, 0x0
/* 09CC */ ori    $gp, $gp, 0x0
/* 09D0 */ nop
/* 09D4 */ addiu  $sp, $sp, -0x28
/* 09D8 */ sw     $ra, 0x1C($sp)
/* 09DC */ sw     $gp, 0x18($sp)
/* 09E0 */ sw     $a0, 0x28($sp)
/* 09E4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $t6, 0x28($sp)
/* 09F4 */ lw     $gp, 0x18($sp)
/* 09F8 */ or     $a0, $v0, $zero
/* 09FC */ lbu    $t7, 0xAF($t6)
/* 0A00 */ andi   $t8, $t7, 0x1
/* 0A04 */ beql   $t8, $zero, .LA78
/* 0A08 */ sw     $a0, 0x24($sp)
/* 0A0C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0A10 */ or     $a0, $zero, $zero
/* 0A14 */ ori    $a1, $zero, 0x8000
/* 0A18 */ jalr   $t9
/* 0A1C */ nop
/* 0A20 */ lw     $gp, 0x18($sp)
/* 0A24 */ lw     $t9, GOT_gDLL_hud($gp)
/* 0A28 */ lw     $t9, 0x0($t9)
/* 0A2C */ lw     $t0, 0x0($t9)
/* 0A30 */ lw     $t9, 0x1C($t0)  # gDLL_hud[6]
/* 0A34 */ jalr   $t9
/* 0A38 */ nop
/* 0A3C */ bnez   $v0, .LA6C
/* 0A40 */ lw     $gp, 0x18($sp)
/* 0A44 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0A48 */ or     $a0, $zero, $zero
/* 0A4C */ lw     $a1, 0x28($sp)
/* 0A50 */ lw     $t1, 0x0($t1)
/* 0A54 */ addiu  $a2, $zero, -0x1
/* 0A58 */ lw     $t2, 0x0($t1)
/* 0A5C */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0A60 */ jalr   $t9
/* 0A64 */ nop
/* 0A68 */ lw     $gp, 0x18($sp)
.LA6C:
/* 0A6C */ b      .LAF4
/* 0A70 */ or     $v0, $zero, $zero
/* 0A74 */ sw     $a0, 0x24($sp)
.LA78:
/* 0A78 */ lw     $t3, 0x68($a0)
/* 0A7C */ lw     $t4, 0x0($t3)
/* 0A80 */ lw     $t9, 0x12C($t4)
/* 0A84 */ jalr   $t9
/* 0A88 */ nop
/* 0A8C */ addiu  $at, $zero, -0x1
/* 0A90 */ lw     $gp, 0x18($sp)
/* 0A94 */ beq    $v0, $at, .LAF0
/* 0A98 */ lw     $a0, 0x24($sp)
/* 0A9C */ addiu  $at, $zero, 0x380
/* 0AA0 */ beq    $v0, $at, .LAB0
/* 0AA4 */ addiu  $at, $zero, 0x381
/* 0AA8 */ bnel   $v0, $at, .LAD8
/* 0AAC */ lw     $t7, 0x68($a0)
.LAB0:
/* 0AB0 */ lw     $t5, 0x68($a0)
/* 0AB4 */ addiu  $a1, $zero, 0x1
/* 0AB8 */ lw     $t6, 0x0($t5)
/* 0ABC */ lw     $t9, 0x130($t6)
/* 0AC0 */ jalr   $t9
/* 0AC4 */ nop
/* 0AC8 */ lw     $gp, 0x18($sp)
/* 0ACC */ b      .LAF4
/* 0AD0 */ addiu  $v0, $zero, 0x1
/* 0AD4 */ lw     $t7, 0x68($a0)
.LAD8:
/* 0AD8 */ addiu  $a1, $zero, 0x2
/* 0ADC */ lw     $t8, 0x0($t7)
/* 0AE0 */ lw     $t9, 0x130($t8)
/* 0AE4 */ jalr   $t9
/* 0AE8 */ nop
/* 0AEC */ lw     $gp, 0x18($sp)
.LAF0:
/* 0AF0 */ or     $v0, $zero, $zero
.LAF4:
/* 0AF4 */ lw     $ra, 0x1C($sp)
/* 0AF8 */ addiu  $sp, $sp, 0x28
/* 0AFC */ jr     $ra
/* 0B00 */ nop

# variant 1: talks, attacks player or sidekick nearer than 40; true for player export state 0x40
glabel DR_NiceSharpy_controlGuard
/* 0B04 */ lui    $gp, 0x0
/* 0B08 */ ori    $gp, $gp, 0x0
/* 0B0C */ nop
/* 0B10 */ addiu  $sp, $sp, -0x30
/* 0B14 */ sw     $s0, 0x14($sp)
/* 0B18 */ or     $s0, $a0, $zero
/* 0B1C */ sw     $ra, 0x1C($sp)
/* 0B20 */ sw     $gp, 0x18($sp)
/* 0B24 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B28 */ jalr   $t9
/* 0B2C */ nop
/* 0B30 */ lw     $gp, 0x18($sp)
/* 0B34 */ sw     $v0, 0x2C($sp)
/* 0B38 */ lw     $t9, GOT_func_8002394C($gp)
/* 0B3C */ jalr   $t9
/* 0B40 */ nop
/* 0B44 */ sw     $v0, 0x28($sp)
/* 0B48 */ lw     $t6, 0xB8($s0)
/* 0B4C */ lw     $a0, 0x2C($sp)
/* 0B50 */ lw     $gp, 0x18($sp)
/* 0B54 */ sw     $t6, 0x24($sp)
/* 0B58 */ lw     $t7, 0x68($a0)
/* 0B5C */ lw     $t8, 0x0($t7)
/* 0B60 */ lw     $t9, 0xCC($t8)
/* 0B64 */ jalr   $t9
/* 0B68 */ nop
/* 0B6C */ addiu  $at, $zero, 0x40
/* 0B70 */ bne    $v0, $at, .LB80
/* 0B74 */ lw     $gp, 0x18($sp)
/* 0B78 */ b      .LD64
/* 0B7C */ addiu  $v0, $zero, 0x1
.LB80:
/* 0B80 */ lbu    $t0, 0xAF($s0)
/* 0B84 */ andi   $t1, $t0, 0x1
/* 0B88 */ beql   $t1, $zero, .LC24
/* 0B8C */ lw     $t1, 0x28($sp)
/* 0B90 */ lw     $t2, GOT_gDLL_hud($gp)
/* 0B94 */ lw     $t2, 0x0($t2)
/* 0B98 */ lw     $t3, 0x0($t2)
/* 0B9C */ lw     $t9, 0x1C($t3)  # gDLL_hud[6]
/* 0BA0 */ jalr   $t9
/* 0BA4 */ nop
/* 0BA8 */ bnez   $v0, .LC20
/* 0BAC */ lw     $gp, 0x18($sp)
/* 0BB0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0BB4 */ or     $a0, $zero, $zero
/* 0BB8 */ ori    $a1, $zero, 0x8000
/* 0BBC */ jalr   $t9
/* 0BC0 */ nop
/* 0BC4 */ lw     $t5, 0x54($s0)
/* 0BC8 */ lw     $gp, 0x18($sp)
/* 0BCC */ addiu  $t4, $zero, 0xB
/* 0BD0 */ sb     $t4, 0x5F($t5)
/* 0BD4 */ lw     $t7, 0x54($s0)
/* 0BD8 */ addiu  $t6, $zero, 0x4
/* 0BDC */ or     $a0, $zero, $zero
/* 0BE0 */ sb     $t6, 0x60($t7)
/* 0BE4 */ lw     $t9, GOT_mathRnd($gp)
/* 0BE8 */ addiu  $a1, $zero, 0x1
/* 0BEC */ jalr   $t9
/* 0BF0 */ nop
/* 0BF4 */ lw     $gp, 0x18($sp)
/* 0BF8 */ or     $a0, $v0, $zero
/* 0BFC */ or     $a1, $s0, $zero
/* 0C00 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0C04 */ addiu  $a2, $zero, -0x1
/* 0C08 */ lw     $t8, 0x0($t8)
/* 0C0C */ lw     $t0, 0x0($t8)
/* 0C10 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0C14 */ jalr   $t9
/* 0C18 */ nop
/* 0C1C */ lw     $gp, 0x18($sp)
.LC20:
/* 0C20 */ lw     $t1, 0x28($sp)
.LC24:
/* 0C24 */ beql   $t1, $zero, .LC60
/* 0C28 */ lw     $v0, 0x2C($sp)
/* 0C2C */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0C30 */ addiu  $a0, $s0, 0x18
/* 0C34 */ addiu  $a1, $t1, 0x18
/* 0C38 */ jalr   $t9
/* 0C3C */ nop
/* 0C40 */ lui    $at, 0x4220
/* 0C44 */ mtc1   $at, $f4
/* 0C48 */ lw     $gp, 0x18($sp)
/* 0C4C */ c.lt.s $f0, $f4
/* 0C50 */ nop
/* 0C54 */ bc1tl  .LC9C
/* 0C58 */ lh     $t2, 0xA0($s0)
/* 0C5C */ lw     $v0, 0x2C($sp)
.LC60:
/* 0C60 */ beql   $v0, $zero, .LD08
/* 0C64 */ lh     $t7, 0xA0($s0)
/* 0C68 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0C6C */ addiu  $a0, $s0, 0x18
/* 0C70 */ addiu  $a1, $v0, 0x18
/* 0C74 */ jalr   $t9
/* 0C78 */ nop
/* 0C7C */ lui    $at, 0x4220
/* 0C80 */ mtc1   $at, $f6
/* 0C84 */ lw     $gp, 0x18($sp)
/* 0C88 */ c.lt.s $f0, $f6
/* 0C8C */ nop
/* 0C90 */ bc1fl  .LD08
/* 0C94 */ lh     $t7, 0xA0($s0)
/* 0C98 */ lh     $t2, 0xA0($s0)
.LC9C:
/* 0C9C */ addiu  $at, $zero, 0x9
/* 0CA0 */ or     $a0, $s0, $zero
/* 0CA4 */ beql   $t2, $at, .LD08
/* 0CA8 */ lh     $t7, 0xA0($s0)
/* 0CAC */ lw     $t9, GOT_objSetAnim($gp)
/* 0CB0 */ addiu  $a1, $zero, 0x9
/* 0CB4 */ addiu  $a2, $zero, 0x0
/* 0CB8 */ jalr   $t9
/* 0CBC */ or     $a3, $zero, $zero
/* 0CC0 */ lw     $gp, 0x18($sp)
/* 0CC4 */ lw     $t3, 0x24($sp)
/* 0CC8 */ lw     $at, GOT_ro($gp)
/* 0CCC */ lwc1   $f8, %lo(ro_88)($at)
/* 0CD0 */ swc1   $f8, 0x550($t3)
/* 0CD4 */ lw     $t4, 0x28($sp)
/* 0CD8 */ beql   $t4, $zero, .LD08
/* 0CDC */ lh     $t7, 0xA0($s0)
/* 0CE0 */ lw     $t5, 0x68($t4)
/* 0CE4 */ or     $a0, $t4, $zero
/* 0CE8 */ or     $a1, $zero, $zero
/* 0CEC */ lw     $t6, 0x0($t5)
/* 0CF0 */ or     $a2, $zero, $zero
/* 0CF4 */ lw     $t9, 0x58($t6)
/* 0CF8 */ jalr   $t9
/* 0CFC */ nop
/* 0D00 */ lw     $gp, 0x18($sp)
/* 0D04 */ lh     $t7, 0xA0($s0)
.LD08:
/* 0D08 */ addiu  $at, $zero, 0x9
/* 0D0C */ bnel   $t7, $at, .LD64
/* 0D10 */ or     $v0, $zero, $zero
/* 0D14 */ lw     $t0, 0x54($s0)
/* 0D18 */ addiu  $t8, $zero, 0xB
/* 0D1C */ addiu  $t1, $zero, 0x4
/* 0D20 */ sb     $t8, 0x5F($t0)
/* 0D24 */ lw     $t2, 0x54($s0)
/* 0D28 */ or     $a0, $s0, $zero
/* 0D2C */ addiu  $a1, $zero, 0xB
/* 0D30 */ sb     $t1, 0x60($t2)
/* 0D34 */ lw     $t9, GOT_objSetAttack($gp)
/* 0D38 */ addiu  $a2, $zero, 0x4
/* 0D3C */ addiu  $a3, $zero, 0x7
/* 0D40 */ jalr   $t9
/* 0D44 */ nop
/* 0D48 */ lw     $gp, 0x18($sp)
/* 0D4C */ or     $a0, $s0, $zero
/* 0D50 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0D54 */ jalr   $t9
/* 0D58 */ nop
/* 0D5C */ lw     $gp, 0x18($sp)
/* 0D60 */ or     $v0, $zero, $zero
.LD64:
/* 0D64 */ lw     $ra, 0x1C($sp)
/* 0D68 */ lw     $s0, 0x14($sp)
/* 0D6C */ addiu  $sp, $sp, 0x30
/* 0D70 */ jr     $ra
/* 0D74 */ nop

# sounds for the animation events from the table of its variant
glabel DR_NiceSharpy_animSounds
/* 0D78 */ lui    $gp, 0x0
/* 0D7C */ ori    $gp, $gp, 0x0
/* 0D80 */ nop
/* 0D84 */ addiu  $sp, $sp, -0x48
/* 0D88 */ sw     $s4, 0x38($sp)
/* 0D8C */ sw     $s3, 0x34($sp)
/* 0D90 */ sw     $s0, 0x28($sp)
/* 0D94 */ or     $s0, $a1, $zero
/* 0D98 */ or     $s3, $a2, $zero
/* 0D9C */ or     $s4, $a0, $zero
/* 0DA0 */ sw     $ra, 0x44($sp)
/* 0DA4 */ sw     $gp, 0x40($sp)
/* 0DA8 */ sw     $s5, 0x3C($sp)
/* 0DAC */ sw     $s2, 0x30($sp)
/* 0DB0 */ sw     $s1, 0x2C($sp)
/* 0DB4 */ lb     $v1, 0x1B($s0)
/* 0DB8 */ or     $s1, $zero, $zero
/* 0DBC */ or     $s2, $s0, $zero
/* 0DC0 */ blez   $v1, .LEDC
/* 0DC4 */ nop
/* 0DC8 */ lw     $s5, GOT_gDLL_amsfx($gp)
/* 0DCC */ lbu    $t6, 0x13($s2)
.LDD0:
/* 0DD0 */ sltiu  $at, $t6, 0x8
/* 0DD4 */ beql   $at, $zero, .LECC
/* 0DD8 */ addu   $v0, $v1, $s0
/* 0DDC */ lw     $at, GOT_ro($gp)
/* 0DE0 */ sll    $t6, $t6, 2
/* 0DE4 */ addu   $at, $at, $t6
/* 0DE8 */ lw     $t6, %lo(jtbl_8C)($at)
/* 0DEC */ addu   $t6, $t6, $gp
/* 0DF0 */ jr     $t6
/* 0DF4 */ nop
.LDF8:
/* 0DF8 */ beqz   $s3, .LE38
/* 0DFC */ nop
/* 0E00 */ lhu    $a1, 0x0($s3)
/* 0E04 */ lw     $t7, 0x0($s5)
/* 0E08 */ sw     $zero, 0x18($sp)
/* 0E0C */ sw     $zero, 0x14($sp)
/* 0E10 */ sw     $zero, 0x10($sp)
/* 0E14 */ lw     $t8, 0x0($t7)
/* 0E18 */ or     $a0, $s4, $zero
/* 0E1C */ addiu  $a2, $zero, 0x7F
/* 0E20 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0E24 */ or     $a3, $zero, $zero
/* 0E28 */ jalr   $t9
/* 0E2C */ nop
/* 0E30 */ lw     $gp, 0x40($sp)
/* 0E34 */ lb     $v1, 0x1B($s0)
.LE38:
/* 0E38 */ b      .LECC
/* 0E3C */ addu   $v0, $v1, $s0
.LE40:
/* 0E40 */ beqz   $s3, .LE80
/* 0E44 */ nop
/* 0E48 */ lhu    $a1, 0x2($s3)
/* 0E4C */ lw     $t0, 0x0($s5)
/* 0E50 */ sw     $zero, 0x18($sp)
/* 0E54 */ sw     $zero, 0x14($sp)
/* 0E58 */ sw     $zero, 0x10($sp)
/* 0E5C */ lw     $t1, 0x0($t0)
/* 0E60 */ or     $a0, $s4, $zero
/* 0E64 */ addiu  $a2, $zero, 0x7F
/* 0E68 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0E6C */ or     $a3, $zero, $zero
/* 0E70 */ jalr   $t9
/* 0E74 */ nop
/* 0E78 */ lw     $gp, 0x40($sp)
/* 0E7C */ lb     $v1, 0x1B($s0)
.LE80:
/* 0E80 */ b      .LECC
/* 0E84 */ addu   $v0, $v1, $s0
.LE88:
/* 0E88 */ ori    $t2, $s1, 0x1
/* 0E8C */ andi   $s1, $t2, 0xFF
/* 0E90 */ b      .LECC
/* 0E94 */ addu   $v0, $v1, $s0
.LE98:
/* 0E98 */ ori    $t4, $s1, 0x2
/* 0E9C */ andi   $s1, $t4, 0xFF
/* 0EA0 */ b      .LECC
/* 0EA4 */ addu   $v0, $v1, $s0
.LEA8:
/* 0EA8 */ ori    $t6, $s1, 0x4
/* 0EAC */ andi   $s1, $t6, 0xFF
/* 0EB0 */ b      .LECC
/* 0EB4 */ addu   $v0, $v1, $s0
.LEB8:
/* 0EB8 */ ori    $t8, $s1, 0x8
/* 0EBC */ andi   $s1, $t8, 0xFF
/* 0EC0 */ b      .LECC
/* 0EC4 */ addu   $v0, $v1, $s0
.LEC8:
/* 0EC8 */ addu   $v0, $v1, $s0
.LECC:
/* 0ECC */ addiu  $s2, $s2, 0x1
/* 0ED0 */ sltu   $at, $s2, $v0
/* 0ED4 */ bnel   $at, $zero, .LDD0
/* 0ED8 */ lbu    $t6, 0x13($s2)
.LEDC:
/* 0EDC */ beqz   $s1, .LF20
/* 0EE0 */ lw     $s5, GOT_gDLL_amsfx($gp)
/* 0EE4 */ beql   $s3, $zero, .LF24
/* 0EE8 */ lw     $ra, 0x44($sp)
/* 0EEC */ lhu    $a1, 0x6($s3)
/* 0EF0 */ lw     $t1, 0x0($s5)
/* 0EF4 */ sw     $zero, 0x18($sp)
/* 0EF8 */ sw     $zero, 0x14($sp)
/* 0EFC */ sw     $zero, 0x10($sp)
/* 0F00 */ lw     $t9, 0x0($t1)
/* 0F04 */ or     $a0, $s4, $zero
/* 0F08 */ addiu  $a2, $zero, 0x7F
/* 0F0C */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0F10 */ or     $a3, $zero, $zero
/* 0F14 */ jalr   $t9
/* 0F18 */ nop
/* 0F1C */ lw     $gp, 0x40($sp)
.LF20:
/* 0F20 */ lw     $ra, 0x44($sp)
.LF24:
/* 0F24 */ lw     $s0, 0x28($sp)
/* 0F28 */ lw     $s1, 0x2C($sp)
/* 0F2C */ lw     $s2, 0x30($sp)
/* 0F30 */ lw     $s3, 0x34($sp)
/* 0F34 */ lw     $s4, 0x38($sp)
/* 0F38 */ lw     $s5, 0x3C($sp)
/* 0F3C */ jr     $ra
/* 0F40 */ addiu  $sp, $sp, 0x48
/* 0F44 */ nop
/* 0F48 */ nop
/* 0F4C */ nop

dll_rodata
ro_0:
    .asciz " YAW DIFF "
    .balign 4
    .asciz " Edanble FoodType %i "
    .balign 4
    .asciz " \n Have Set Bit %i \n"
    .balign 4
    .asciz " FoodType %i "
    .balign 4
    .asciz " Edanble FoodType %i "
    .balign 4
    .asciz " FoodType %i "
    .balign 4
ro_74:
    .word 0x3C23D70A  # 0.01f
ro_78:
    .word 0x3C23D70A  # 0.01f
ro_7C:
    .word 0x3C23D70A  # 0.01f
ro_80:
    .word 0x3C23D70A  # 0.01f
ro_84:
    .word 0x3BA3D70A  # 0.005f
ro_88:
    .word 0x3BC49BA6  # 0.006f
jtbl_8C:
    .gpword .LDF8
    .gpword .LE88
    .gpword .LE98
    .gpword .LEA8
    .gpword .LEB8
    .gpword .LEC8
    .gpword .LEC8
    .gpword .LE40
    .word 0x00000000

dll_data
data_0:
    .word 0x035E035D
    .word 0x035F0000
data_8:
    .word 0x03611000
    .word 0x03621000
data_10:
    .word 0x02361000
    .word 0x02391000
data_18:
    .word 0x00000206
    .word 0x01270000
    .word 0x030A0000
data_24:
    .word 0x00040005
    .word 0x00010008
    .word 0x00060000
data_30:
    .word 0x001E0000
    .word 0x00000000
data_38:
    .word 0x00190019
    .word 0x00190000
