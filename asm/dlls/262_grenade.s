# DLL 262 (id 0x8035): grenade (objects: grenade)
# text 0xBF0, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   grenade_ctor
dll_dtor   grenade_dtor
dll_export grenade_setup  # 0
dll_export grenade_control  # 1
dll_export grenade_update  # 2
dll_export grenade_print  # 3
dll_export grenade_free  # 4
dll_export grenade_getModelFlags  # 5
dll_export grenade_getStateSize  # 6
dll_header_end

dll_got
got_import objSetAttack, 0x10
got_import mathRnd, 0x14
got_import envLightFxStart, 0x18
got_import objSetHitRadius, 0x1C
got_import D_8008C958, 0x20
got_import gDLL_partfx, 0x24
got_import gDLL_amsfx, 0x28
got_import camSetShake, 0x2C
got_import objFreeObject, 0x30
got_import camEnableShakeOffset, 0x34
got_import D_8008C950, 0x38
got_import hitTrackHeightNearest, 0x3C
got_import objDrawModel, 0x40
got_import gDLL_modgfx, 0x44
got_import gDLL_expgfx, 0x48
got_import bitTableSet, 0x4C
got_import objGetPlayer, 0x50
dll_gp_relocs
    .word grenade_setup
    .word grenade_control
    .word grenade_update
    .word grenade_print
    .word grenade_free
dll_data_relocs
dll_got_end

dll_text

glabel grenade_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel grenade_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel grenade_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s0, 0x20($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s1, 0x24($sp)
/* 003C */ sw     $a1, 0x3C($sp)
/* 0040 */ sw     $a2, 0x40($sp)
/* 0044 */ lw     $v0, 0x4C($s0)
/* 0048 */ lw     $s1, 0xB8($s0)
/* 004C */ or     $a0, $s0, $zero
/* 0050 */ lb     $t6, 0x19($v0)
/* 0054 */ addiu  $a2, $zero, 0x1
/* 0058 */ beqz   $t6, .L68
/* 005C */ nop
/* 0060 */ b      .L68
/* 0064 */ addiu  $a2, $zero, 0x3
.L68:
/* 0068 */ lw     $t9, GOT_objSetAttack($gp)
/* 006C */ addiu  $a1, $zero, 0xF
/* 0070 */ or     $a3, $zero, $zero
/* 0074 */ jalr   $t9
/* 0078 */ sw     $v0, 0x30($sp)
/* 007C */ lw     $t7, 0x54($s0)
/* 0080 */ lw     $gp, 0x28($sp)
/* 0084 */ addiu  $a0, $zero, 0x258
/* 0088 */ lh     $t8, 0x52($t7)
/* 008C */ addiu  $a1, $zero, 0x384
/* 0090 */ mtc1   $t8, $f4
/* 0094 */ nop
/* 0098 */ cvt.s.w $f6, $f4
/* 009C */ swc1   $f6, 0x278($s1)
/* 00A0 */ lw     $t9, GOT_mathRnd($gp)
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ lw     $gp, 0x28($sp)
/* 00B0 */ sh     $v0, 0x298($s1)
/* 00B4 */ addiu  $a0, $zero, -0x258
/* 00B8 */ lw     $t9, GOT_mathRnd($gp)
/* 00BC */ addiu  $a1, $zero, 0x258
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x28($sp)
/* 00CC */ sh     $v0, 0x29A($s1)
/* 00D0 */ lw     $t9, 0x30($sp)
/* 00D4 */ addiu  $at, $zero, 0x1
/* 00D8 */ or     $a0, $s0, $zero
/* 00DC */ lb     $v1, 0x19($t9)
/* 00E0 */ or     $a1, $s0, $zero
/* 00E4 */ addiu  $a2, $zero, 0x203
/* 00E8 */ bnel   $v1, $at, .L110
/* 00EC */ addiu  $at, $zero, 0x2
/* 00F0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 00F4 */ or     $a3, $zero, $zero
/* 00F8 */ sw     $zero, 0x10($sp)
/* 00FC */ jalr   $t9
/* 0100 */ sw     $zero, 0x14($sp)
/* 0104 */ b      .L160
/* 0108 */ lw     $gp, 0x28($sp)
/* 010C */ addiu  $at, $zero, 0x2
.L110:
/* 0110 */ bne    $v1, $at, .L140
/* 0114 */ or     $a0, $s0, $zero
/* 0118 */ lw     $t9, GOT_envLightFxStart($gp)
/* 011C */ or     $a0, $s0, $zero
/* 0120 */ or     $a1, $s0, $zero
/* 0124 */ addiu  $a2, $zero, 0x204
/* 0128 */ or     $a3, $zero, $zero
/* 012C */ sw     $zero, 0x10($sp)
/* 0130 */ jalr   $t9
/* 0134 */ sw     $zero, 0x14($sp)
/* 0138 */ b      .L160
/* 013C */ lw     $gp, 0x28($sp)
.L140:
/* 0140 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0144 */ or     $a1, $s0, $zero
/* 0148 */ addiu  $a2, $zero, 0x201
/* 014C */ or     $a3, $zero, $zero
/* 0150 */ sw     $zero, 0x10($sp)
/* 0154 */ jalr   $t9
/* 0158 */ sw     $zero, 0x14($sp)
/* 015C */ lw     $gp, 0x28($sp)
.L160:
/* 0160 */ lw     $t0, 0x30($sp)
/* 0164 */ lh     $t1, 0x1A($t0)
/* 0168 */ beqz   $t1, .L17C
/* 016C */ nop
/* 0170 */ lbu    $t2, 0x2A4($s1)
/* 0174 */ ori    $t3, $t2, 0x4
/* 0178 */ sb     $t3, 0x2A4($s1)
.L17C:
/* 017C */ lw     $t9, GOT_objSetHitRadius($gp)
/* 0180 */ or     $a0, $s0, $zero
/* 0184 */ addiu  $a1, $zero, 0x2
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x28($sp)
/* 0194 */ lw     $ra, 0x2C($sp)
/* 0198 */ lw     $s0, 0x20($sp)
/* 019C */ lw     $s1, 0x24($sp)
/* 01A0 */ jr     $ra
/* 01A4 */ addiu  $sp, $sp, 0x38

# export 1
glabel grenade_control
/* 01A8 */ lui    $gp, 0x0
/* 01AC */ ori    $gp, $gp, 0x0
/* 01B0 */ nop
/* 01B4 */ addiu  $sp, $sp, -0x78
/* 01B8 */ sw     $s2, 0x2C($sp)
/* 01BC */ or     $s2, $a0, $zero
/* 01C0 */ sw     $ra, 0x3C($sp)
/* 01C4 */ sw     $gp, 0x38($sp)
/* 01C8 */ sw     $s4, 0x34($sp)
/* 01CC */ sw     $s3, 0x30($sp)
/* 01D0 */ sw     $s1, 0x28($sp)
/* 01D4 */ sw     $s0, 0x24($sp)
/* 01D8 */ lw     $s3, 0xB8($s2)
/* 01DC */ lw     $v1, 0x4C($s2)
/* 01E0 */ lh     $v0, 0x2A0($s3)
/* 01E4 */ beql   $v0, $zero, .L3EC
/* 01E8 */ mtc1   $zero, $f0
/* 01EC */ lw     $at, GOT_D_8008C958($gp)
/* 01F0 */ lwc1   $f4, 0x0($at)
/* 01F4 */ trunc.w.s $f6, $f4
/* 01F8 */ mfc1   $t7, $f6
/* 01FC */ nop
/* 0200 */ sll    $t8, $t7, 16
/* 0204 */ sra    $t9, $t8, 16
/* 0208 */ subu   $t0, $v0, $t9
/* 020C */ sh     $t0, 0x2A0($s3)
/* 0210 */ lh     $t1, 0x2A0($s3)
/* 0214 */ bgez   $t1, .L228
/* 0218 */ andi   $t2, $t1, 0x3
/* 021C */ beqz   $t2, .L228
/* 0220 */ nop
/* 0224 */ addiu  $t2, $t2, -0x4
.L228:
/* 0228 */ bnel   $t2, $zero, .L26C
/* 022C */ lw     $t6, 0x0($s3)
/* 0230 */ lw     $s4, GOT_gDLL_partfx($gp)
/* 0234 */ addiu  $t3, $zero, -0x1
/* 0238 */ sw     $t3, 0x10($sp)
/* 023C */ lw     $t4, 0x0($s4)
/* 0240 */ sw     $zero, 0x14($sp)
/* 0244 */ or     $a0, $s2, $zero
/* 0248 */ lw     $t5, 0x0($t4)
/* 024C */ addiu  $a1, $zero, 0x527
/* 0250 */ or     $a2, $zero, $zero
/* 0254 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0258 */ addiu  $a3, $zero, 0x2
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x38($sp)
/* 0268 */ lw     $t6, 0x0($s3)
.L26C:
/* 026C */ lw     $s4, GOT_gDLL_partfx($gp)
/* 0270 */ bnel   $t6, $zero, .L2B4
/* 0274 */ lh     $t0, 0x2A0($s3)
/* 0278 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 027C */ sw     $zero, 0x10($sp)
/* 0280 */ sw     $zero, 0x14($sp)
/* 0284 */ lw     $t7, 0x0($s0)
/* 0288 */ sw     $zero, 0x18($sp)
/* 028C */ or     $a0, $s2, $zero
/* 0290 */ lw     $t8, 0x0($t7)
/* 0294 */ addiu  $a1, $zero, 0x937
/* 0298 */ addiu  $a2, $zero, 0x7F
/* 029C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 02A0 */ or     $a3, $s3, $zero
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x38($sp)
/* 02B0 */ lh     $t0, 0x2A0($s3)
.L2B4:
/* 02B4 */ addiu  $t1, $zero, 0x190
/* 02B8 */ lui    $at, 0x3F80
/* 02BC */ subu   $t2, $t1, $t0
/* 02C0 */ mtc1   $t2, $f8
/* 02C4 */ mtc1   $at, $f16
/* 02C8 */ lui    $at, 0x4416
/* 02CC */ cvt.s.w $f10, $f8
/* 02D0 */ mtc1   $at, $f18
/* 02D4 */ lui    $at, 0x3E80
/* 02D8 */ mtc1   $at, $f6
/* 02DC */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 02E0 */ div.s  $f4, $f10, $f18
/* 02E4 */ add.s  $f0, $f4, $f6
/* 02E8 */ c.le.s $f16, $f0
/* 02EC */ swc1   $f0, 0x27C($s3)
/* 02F0 */ bc1fl  .L300
/* 02F4 */ lw     $a0, 0x0($s3)
/* 02F8 */ swc1   $f16, 0x27C($s3)
/* 02FC */ lw     $a0, 0x0($s3)
.L300:
/* 0300 */ beql   $a0, $zero, .L328
/* 0304 */ lh     $t5, 0x2A0($s3)
/* 0308 */ lw     $t3, 0x0($s0)
/* 030C */ lw     $a1, 0x27C($s3)
/* 0310 */ lw     $t4, 0x0($t3)
/* 0314 */ lw     $t9, 0x18($t4)  # gDLL_amsfx[5]
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x38($sp)
/* 0324 */ lh     $t5, 0x2A0($s3)
.L328:
/* 0328 */ bgtzl  $t5, .L938
/* 032C */ lw     $ra, 0x3C($sp)
/* 0330 */ lw     $t6, 0x0($s0)
/* 0334 */ sw     $zero, 0x10($sp)
/* 0338 */ sw     $zero, 0x14($sp)
/* 033C */ sw     $zero, 0x18($sp)
/* 0340 */ lw     $t7, 0x0($t6)
/* 0344 */ or     $a0, $s2, $zero
/* 0348 */ addiu  $a1, $zero, 0x6C3
/* 034C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0350 */ addiu  $a2, $zero, 0x7F
/* 0354 */ or     $a3, $zero, $zero
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x38($sp)
/* 0364 */ addiu  $t8, $zero, 0x28
/* 0368 */ sh     $t8, 0x29E($s3)
/* 036C */ sh     $zero, 0x2A0($s3)
/* 0370 */ lw     $t0, 0x0($s4)
/* 0374 */ addiu  $t1, $zero, -0x1
/* 0378 */ sw     $t1, 0x10($sp)
/* 037C */ sw     $zero, 0x14($sp)
/* 0380 */ lw     $t2, 0x0($t0)
/* 0384 */ or     $a0, $s2, $zero
/* 0388 */ addiu  $a1, $zero, 0x528
/* 038C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0390 */ or     $a2, $zero, $zero
/* 0394 */ addiu  $a3, $zero, 0x2
/* 0398 */ jalr   $t9
/* 039C */ nop
/* 03A0 */ lw     $gp, 0x38($sp)
/* 03A4 */ lui    $at, 0x4000
/* 03A8 */ mtc1   $at, $f12
/* 03AC */ lw     $t9, GOT_camSetShake($gp)
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $a0, 0x0($s3)
/* 03BC */ lw     $gp, 0x38($sp)
/* 03C0 */ beql   $a0, $zero, .L938
/* 03C4 */ lw     $ra, 0x3C($sp)
/* 03C8 */ lw     $t3, 0x0($s0)
/* 03CC */ lw     $t4, 0x0($t3)
/* 03D0 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $gp, 0x38($sp)
/* 03E0 */ b      .L934
/* 03E4 */ sw     $zero, 0x0($s3)
/* 03E8 */ mtc1   $zero, $f0
.L3EC:
/* 03EC */ nop
/* 03F0 */ swc1   $f0, 0x64($sp)
/* 03F4 */ swc1   $f0, 0x68($sp)
/* 03F8 */ swc1   $f0, 0x6C($sp)
/* 03FC */ lb     $t5, 0x19($v1)
/* 0400 */ mtc1   $t5, $f8
/* 0404 */ nop
/* 0408 */ cvt.s.w $f10, $f8
/* 040C */ swc1   $f10, 0x60($sp)
/* 0410 */ lbu    $v0, 0x2A4($s3)
/* 0414 */ andi   $t6, $v0, 0x1
/* 0418 */ bnel   $t6, $zero, .L444
/* 041C */ lh     $t8, 0x29E($s3)
/* 0420 */ lwc1   $f18, 0xC($s2)
/* 0424 */ ori    $t7, $v0, 0x1
/* 0428 */ swc1   $f18, 0x26C($s3)
/* 042C */ lwc1   $f4, 0x10($s2)
/* 0430 */ swc1   $f4, 0x270($s3)
/* 0434 */ lwc1   $f6, 0x14($s2)
/* 0438 */ sb     $t7, 0x2A4($s3)
/* 043C */ swc1   $f6, 0x274($s3)
/* 0440 */ lh     $t8, 0x29E($s3)
.L444:
/* 0444 */ beql   $t8, $zero, .L534
/* 0448 */ lw     $t4, 0x54($s2)
/* 044C */ lbu    $t1, 0x2A4($s3)
/* 0450 */ or     $a0, $s2, $zero
/* 0454 */ or     $a1, $s2, $zero
/* 0458 */ andi   $t0, $t1, 0x2
/* 045C */ bnez   $t0, .L48C
/* 0460 */ addiu  $a2, $zero, 0x1
/* 0464 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0468 */ or     $a3, $zero, $zero
/* 046C */ sw     $zero, 0x10($sp)
/* 0470 */ jalr   $t9
/* 0474 */ sw     $zero, 0x14($sp)
/* 0478 */ lbu    $t2, 0x2A4($s3)
/* 047C */ lw     $gp, 0x38($sp)
/* 0480 */ mtc1   $zero, $f0
/* 0484 */ ori    $t3, $t2, 0x2
/* 0488 */ sb     $t3, 0x2A4($s3)
.L48C:
/* 048C */ lw     $at, GOT_D_8008C958($gp)
/* 0490 */ swc1   $f0, 0x24($s2)
/* 0494 */ swc1   $f0, 0x28($s2)
/* 0498 */ swc1   $f0, 0x2C($s2)
/* 049C */ lwc1   $f8, 0x278($s3)
/* 04A0 */ lwc1   $f10, 0x0($at)
/* 04A4 */ or     $a0, $s2, $zero
/* 04A8 */ add.s  $f18, $f8, $f10
/* 04AC */ swc1   $f18, 0x278($s3)
/* 04B0 */ lwc1   $f4, 0x278($s3)
/* 04B4 */ trunc.w.s $f6, $f4
/* 04B8 */ mfc1   $a1, $f6
/* 04BC */ nop
/* 04C0 */ sll    $t9, $a1, 16
/* 04C4 */ sra    $a1, $t9, 16
/* 04C8 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $gp, 0x38($sp)
/* 04D8 */ lh     $t6, 0x29E($s3)
/* 04DC */ lw     $at, GOT_D_8008C958($gp)
/* 04E0 */ lwc1   $f0, 0x0($at)
/* 04E4 */ add.s  $f8, $f0, $f0
/* 04E8 */ trunc.w.s $f10, $f8
/* 04EC */ mfc1   $t0, $f10
/* 04F0 */ nop
/* 04F4 */ subu   $t2, $t6, $t0
/* 04F8 */ sh     $t2, 0x29E($s3)
/* 04FC */ lh     $t3, 0x29E($s3)
/* 0500 */ bgtz   $t3, .L51C
/* 0504 */ nop
/* 0508 */ lw     $t9, GOT_objFreeObject($gp)
/* 050C */ or     $a0, $s2, $zero
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lw     $gp, 0x38($sp)
.L51C:
/* 051C */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ b      .L934
/* 052C */ lw     $gp, 0x38($sp)
/* 0530 */ lw     $t4, 0x54($s2)
.L534:
/* 0534 */ lb     $t9, 0x9D($t4)
/* 0538 */ beql   $t9, $zero, .L594
/* 053C */ lwc1   $f18, 0xC($s2)
/* 0540 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 0544 */ sw     $zero, 0x10($sp)
/* 0548 */ sw     $zero, 0x14($sp)
/* 054C */ lw     $t5, 0x0($s0)
/* 0550 */ sw     $zero, 0x18($sp)
/* 0554 */ or     $a0, $s2, $zero
/* 0558 */ lw     $t7, 0x0($t5)
/* 055C */ addiu  $a1, $zero, 0x936
/* 0560 */ addiu  $a2, $zero, 0x7F
/* 0564 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0568 */ or     $a3, $zero, $zero
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ mtc1   $zero, $f0
/* 0578 */ lw     $gp, 0x38($sp)
/* 057C */ addiu  $t8, $zero, 0x190
/* 0580 */ sh     $t8, 0x2A0($s3)
/* 0584 */ swc1   $f0, 0x24($s2)
/* 0588 */ swc1   $f0, 0x28($s2)
/* 058C */ swc1   $f0, 0x2C($s2)
/* 0590 */ lwc1   $f18, 0xC($s2)
.L594:
/* 0594 */ lwc1   $f4, 0x10($s2)
/* 0598 */ lwc1   $f6, 0x14($s2)
/* 059C */ lw     $v0, GOT_D_8008C950($gp)
/* 05A0 */ swc1   $f18, 0x80($s2)
/* 05A4 */ swc1   $f4, 0x84($s2)
/* 05A8 */ swc1   $f6, 0x88($s2)
/* 05AC */ lh     $t1, 0x29A($s3)
/* 05B0 */ lbu    $t6, 0x0($v0)
/* 05B4 */ lh     $t2, 0x0($s2)
/* 05B8 */ lh     $t9, 0x4($s2)
/* 05BC */ multu  $t1, $t6
/* 05C0 */ lw     $s4, GOT_gDLL_partfx($gp)
/* 05C4 */ addiu  $t1, $zero, -0x1
/* 05C8 */ or     $a0, $s2, $zero
/* 05CC */ addiu  $a1, $zero, 0x521
/* 05D0 */ or     $a2, $zero, $zero
/* 05D4 */ addiu  $a3, $zero, 0x1
/* 05D8 */ mflo   $t0
/* 05DC */ addu   $t3, $t2, $t0
/* 05E0 */ sh     $t3, 0x0($s2)
/* 05E4 */ lh     $t4, 0x298($s3)
/* 05E8 */ lbu    $t5, 0x0($v0)
/* 05EC */ multu  $t4, $t5
/* 05F0 */ mflo   $t7
/* 05F4 */ addu   $t8, $t9, $t7
/* 05F8 */ sh     $t8, 0x4($s2)
/* 05FC */ lw     $t6, 0x0($s4)
/* 0600 */ sw     $zero, 0x14($sp)
/* 0604 */ sw     $t1, 0x10($sp)
/* 0608 */ lw     $t2, 0x0($t6)
/* 060C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lw     $gp, 0x38($sp)
/* 061C */ or     $a0, $zero, $zero
/* 0620 */ addiu  $a1, $zero, 0x1
/* 0624 */ lw     $t9, GOT_mathRnd($gp)
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ beqz   $v0, .L66C
/* 0634 */ lw     $gp, 0x38($sp)
/* 0638 */ lw     $t3, 0x0($s4)
/* 063C */ addiu  $t0, $zero, -0x1
/* 0640 */ sw     $t0, 0x10($sp)
/* 0644 */ sw     $zero, 0x14($sp)
/* 0648 */ lw     $t4, 0x0($t3)
/* 064C */ lui    $a3, 0x8
/* 0650 */ ori    $a3, $a3, 0x1
/* 0654 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0658 */ or     $a0, $s2, $zero
/* 065C */ addiu  $a1, $zero, 0x522
/* 0660 */ jalr   $t9
/* 0664 */ or     $a2, $zero, $zero
/* 0668 */ lw     $gp, 0x38($sp)
.L66C:
/* 066C */ lw     $t7, GOT_D_8008C950($gp)
/* 0670 */ lh     $t5, 0x29C($s3)
/* 0674 */ addiu  $t6, $zero, 0x32
/* 0678 */ lbu    $t7, 0x0($t7)
/* 067C */ subu   $t8, $t5, $t7
/* 0680 */ sh     $t8, 0x29C($s3)
/* 0684 */ lh     $t1, 0x29C($s3)
/* 0688 */ bgtz   $t1, .L694
/* 068C */ nop
/* 0690 */ sh     $t6, 0x29C($s3)
.L694:
/* 0694 */ lw     $v0, GOT_D_8008C958($gp)
/* 0698 */ lwc1   $f8, 0x24($s2)
/* 069C */ lwc1   $f4, 0x26C($s3)
/* 06A0 */ lwc1   $f10, 0x0($v0)
/* 06A4 */ lui    $at, 0x40A0
/* 06A8 */ mtc1   $at, $f14
/* 06AC */ mul.s  $f18, $f8, $f10
/* 06B0 */ lui    $at, 0x3F80
/* 06B4 */ mtc1   $at, $f16
/* 06B8 */ addiu  $t2, $zero, 0x1
/* 06BC */ or     $s0, $zero, $zero
/* 06C0 */ addiu  $s1, $sp, 0x58
/* 06C4 */ add.s  $f6, $f4, $f18
/* 06C8 */ lwc1   $f18, 0x270($s3)
/* 06CC */ swc1   $f6, 0x26C($s3)
/* 06D0 */ lwc1   $f8, 0x28($s2)
/* 06D4 */ lwc1   $f10, 0x0($v0)
/* 06D8 */ mul.s  $f4, $f8, $f10
/* 06DC */ add.s  $f6, $f18, $f4
/* 06E0 */ lwc1   $f4, 0x274($s3)
/* 06E4 */ swc1   $f6, 0x270($s3)
/* 06E8 */ lwc1   $f8, 0x2C($s2)
/* 06EC */ lwc1   $f10, 0x0($v0)
/* 06F0 */ mul.s  $f18, $f8, $f10
/* 06F4 */ add.s  $f6, $f4, $f18
/* 06F8 */ swc1   $f6, 0x274($s3)
/* 06FC */ swc1   $f16, 0x60($sp)
/* 0700 */ lwc1   $f10, 0x26C($s3)
/* 0704 */ lwc1   $f8, 0x80($s2)
/* 0708 */ lwc1   $f6, 0x270($s3)
/* 070C */ lwc1   $f18, 0x84($s2)
/* 0710 */ sub.s  $f4, $f8, $f10
/* 0714 */ lwc1   $f10, 0x88($s2)
/* 0718 */ sub.s  $f8, $f18, $f6
/* 071C */ div.s  $f0, $f4, $f14
/* 0720 */ lwc1   $f4, 0x274($s3)
/* 0724 */ sh     $t2, 0x58($sp)
/* 0728 */ sh     $zero, 0x5A($sp)
/* 072C */ sub.s  $f18, $f10, $f4
/* 0730 */ sh     $zero, 0x5C($sp)
/* 0734 */ div.s  $f2, $f8, $f14
/* 0738 */ swc1   $f0, 0x4C($sp)
/* 073C */ div.s  $f12, $f18, $f14
/* 0740 */ swc1   $f2, 0x48($sp)
/* 0744 */ swc1   $f12, 0x44($sp)
.L748:
/* 0748 */ lwc1   $f0, 0x4C($sp)
/* 074C */ lwc1   $f6, 0x64($sp)
/* 0750 */ lwc1   $f2, 0x48($sp)
/* 0754 */ lwc1   $f12, 0x44($sp)
/* 0758 */ lwc1   $f10, 0x68($sp)
/* 075C */ lwc1   $f18, 0x6C($sp)
/* 0760 */ add.s  $f8, $f6, $f0
/* 0764 */ lw     $t3, 0x0($s4)
/* 0768 */ addiu  $t0, $zero, -0x1
/* 076C */ add.s  $f4, $f10, $f2
/* 0770 */ swc1   $f8, 0x64($sp)
/* 0774 */ sw     $t0, 0x10($sp)
/* 0778 */ add.s  $f6, $f18, $f12
/* 077C */ swc1   $f4, 0x68($sp)
/* 0780 */ sw     $zero, 0x14($sp)
/* 0784 */ or     $a0, $s2, $zero
/* 0788 */ swc1   $f6, 0x6C($sp)
/* 078C */ lw     $t4, 0x0($t3)
/* 0790 */ addiu  $a1, $zero, 0x521
/* 0794 */ or     $a2, $s1, $zero
/* 0798 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 079C */ addiu  $a3, $zero, 0x1
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ lw     $t7, 0x0($s4)
/* 07AC */ addiu  $t5, $zero, -0x1
/* 07B0 */ sw     $t5, 0x10($sp)
/* 07B4 */ sw     $zero, 0x14($sp)
/* 07B8 */ lw     $t8, 0x0($t7)
/* 07BC */ lw     $gp, 0x38($sp)
/* 07C0 */ or     $a0, $s2, $zero
/* 07C4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 07C8 */ addiu  $a1, $zero, 0x523
/* 07CC */ or     $a2, $s1, $zero
/* 07D0 */ jalr   $t9
/* 07D4 */ addiu  $a3, $zero, 0x1
/* 07D8 */ addiu  $s0, $s0, 0x1
/* 07DC */ addiu  $at, $zero, 0x5
/* 07E0 */ bne    $s0, $at, .L748
/* 07E4 */ lw     $gp, 0x38($sp)
/* 07E8 */ lui    $at, 0xC120
/* 07EC */ mtc1   $at, $f8
/* 07F0 */ lwc1   $f0, 0x28($s2)
/* 07F4 */ c.lt.s $f8, $f0
/* 07F8 */ nop
/* 07FC */ bc1f   .L820
/* 0800 */ nop
/* 0804 */ lw     $at, GOT_D_8008C958($gp)
/* 0808 */ lwc1   $f10, 0x0($at)
/* 080C */ lw     $at, GOT_ro($gp)
/* 0810 */ lwc1   $f4, %lo(ro_0)($at)
/* 0814 */ mul.s  $f18, $f10, $f4
/* 0818 */ add.s  $f6, $f0, $f18
/* 081C */ swc1   $f6, 0x28($s2)
.L820:
/* 0820 */ lw     $t6, GOT_D_8008C950($gp)
/* 0824 */ lhu    $t1, 0x2A2($s3)
/* 0828 */ lbu    $t3, 0x2A4($s3)
/* 082C */ lbu    $t6, 0x0($t6)
/* 0830 */ andi   $t4, $t3, 0x4
/* 0834 */ sll    $t2, $t6, 2
/* 0838 */ subu   $t2, $t2, $t6
/* 083C */ sll    $t2, $t2, 4
/* 0840 */ subu   $t2, $t2, $t6
/* 0844 */ sll    $t2, $t2, 3
/* 0848 */ subu   $t2, $t2, $t6
/* 084C */ sll    $t2, $t2, 2
/* 0850 */ addu   $t0, $t1, $t2
/* 0854 */ beqz   $t4, .L8F0
/* 0858 */ sh     $t0, 0x2A2($s3)
/* 085C */ lw     $at, GOT_D_8008C958($gp)
/* 0860 */ lwc1   $f8, 0x270($s3)
/* 0864 */ lw     $a1, 0x26C($s3)
/* 0868 */ lwc1   $f0, 0x0($at)
/* 086C */ lw     $a3, 0x274($s3)
/* 0870 */ addiu  $t5, $sp, 0x54
/* 0874 */ add.s  $f10, $f0, $f0
/* 0878 */ or     $a0, $s2, $zero
/* 087C */ sub.s  $f4, $f8, $f10
/* 0880 */ swc1   $f4, 0x270($s3)
/* 0884 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 0888 */ lw     $a2, 0x270($s3)
/* 088C */ sw     $zero, 0x14($sp)
/* 0890 */ jalr   $t9
/* 0894 */ sw     $t5, 0x10($sp)
/* 0898 */ bnez   $v0, .L8F0
/* 089C */ lw     $gp, 0x38($sp)
/* 08A0 */ lui    $at, 0x4120
/* 08A4 */ lwc1   $f0, 0x54($sp)
/* 08A8 */ mtc1   $at, $f18
/* 08AC */ mtc1   $zero, $f6
/* 08B0 */ lui    $at, 0xC170
/* 08B4 */ sub.s  $f0, $f0, $f18
/* 08B8 */ c.lt.s $f0, $f6
/* 08BC */ swc1   $f0, 0x54($sp)
/* 08C0 */ bc1fl  .L8F4
/* 08C4 */ lwc1   $f6, 0x26C($s3)
/* 08C8 */ mtc1   $at, $f8
/* 08CC */ swc1   $f0, 0x54($sp)
/* 08D0 */ lwc1   $f4, 0x54($sp)
/* 08D4 */ c.lt.s $f8, $f0
/* 08D8 */ nop
/* 08DC */ bc1fl  .L8F4
/* 08E0 */ lwc1   $f6, 0x26C($s3)
/* 08E4 */ lwc1   $f10, 0x270($s3)
/* 08E8 */ sub.s  $f18, $f10, $f4
/* 08EC */ swc1   $f18, 0x270($s3)
.L8F0:
/* 08F0 */ lwc1   $f6, 0x26C($s3)
.L8F4:
/* 08F4 */ swc1   $f6, 0xC($s2)
/* 08F8 */ lwc1   $f8, 0x270($s3)
/* 08FC */ swc1   $f8, 0x10($s2)
/* 0900 */ lwc1   $f10, 0x274($s3)
/* 0904 */ swc1   $f10, 0x14($s2)
/* 0908 */ lh     $t7, 0x29E($s3)
/* 090C */ bnel   $t7, $zero, .L938
/* 0910 */ lw     $ra, 0x3C($sp)
/* 0914 */ lw     $t9, GOT_D_8008C950($gp)
/* 0918 */ lw     $t8, 0xDC($s2)
/* 091C */ addiu  $t2, $zero, 0xA
/* 0920 */ lbu    $t9, 0x0($t9)
/* 0924 */ subu   $t6, $t8, $t9
/* 0928 */ bgez   $t6, .L934
/* 092C */ sw     $t6, 0xDC($s2)
/* 0930 */ sh     $t2, 0x2A0($s3)
.L934:
/* 0934 */ lw     $ra, 0x3C($sp)
.L938:
/* 0938 */ lw     $s0, 0x24($sp)
/* 093C */ lw     $s1, 0x28($sp)
/* 0940 */ lw     $s2, 0x2C($sp)
/* 0944 */ lw     $s3, 0x30($sp)
/* 0948 */ lw     $s4, 0x34($sp)
/* 094C */ jr     $ra
/* 0950 */ addiu  $sp, $sp, 0x78

# export 2
glabel grenade_update
/* 0954 */ lui    $gp, 0x0
/* 0958 */ ori    $gp, $gp, 0x0
/* 095C */ nop
/* 0960 */ addiu  $sp, $sp, -0x28
/* 0964 */ sw     $ra, 0x1C($sp)
/* 0968 */ sw     $gp, 0x18($sp)
/* 096C */ lw     $v0, 0xB8($a0)
/* 0970 */ lh     $t6, 0x29E($v0)
/* 0974 */ bnel   $t6, $zero, .L9D8
/* 0978 */ lw     $ra, 0x1C($sp)
/* 097C */ lh     $t7, 0x2A0($v0)
/* 0980 */ bnel   $t7, $zero, .L9D8
/* 0984 */ lw     $ra, 0x1C($sp)
/* 0988 */ lw     $t8, 0x54($a0)
/* 098C */ lw     $t9, 0x48($t8)
/* 0990 */ beql   $t9, $zero, .L9D8
/* 0994 */ lw     $ra, 0x1C($sp)
/* 0998 */ lw     $a0, 0x0($v0)
/* 099C */ addiu  $t0, $zero, 0x32
/* 09A0 */ sh     $t0, 0x29E($v0)
/* 09A4 */ beql   $a0, $zero, .L9D8
/* 09A8 */ lw     $ra, 0x1C($sp)
/* 09AC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 09B0 */ sw     $v0, 0x24($sp)
/* 09B4 */ lw     $t1, 0x0($t1)
/* 09B8 */ lw     $t2, 0x0($t1)
/* 09BC */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ lw     $v0, 0x24($sp)
/* 09CC */ lw     $gp, 0x18($sp)
/* 09D0 */ sw     $zero, 0x0($v0)
/* 09D4 */ lw     $ra, 0x1C($sp)
.L9D8:
/* 09D8 */ addiu  $sp, $sp, 0x28
/* 09DC */ jr     $ra
/* 09E0 */ nop

# export 3
glabel grenade_print
/* 09E4 */ lui    $gp, 0x0
/* 09E8 */ ori    $gp, $gp, 0x0
/* 09EC */ nop
/* 09F0 */ addiu  $sp, $sp, -0x28
/* 09F4 */ sw     $ra, 0x24($sp)
/* 09F8 */ sw     $gp, 0x20($sp)
/* 09FC */ lw     $v0, 0xB8($a0)
/* 0A00 */ lw     $t7, 0x38($sp)
/* 0A04 */ lui    $at, 0x3F80
/* 0A08 */ lh     $t6, 0x29E($v0)
/* 0A0C */ bnel   $t6, $zero, .LA30
/* 0A10 */ lw     $ra, 0x24($sp)
/* 0A14 */ lw     $t9, GOT_objDrawModel($gp)
/* 0A18 */ mtc1   $at, $f18
/* 0A1C */ sw     $t7, 0x10($sp)
/* 0A20 */ jalr   $t9
/* 0A24 */ swc1   $f18, 0x14($sp)
/* 0A28 */ lw     $gp, 0x20($sp)
/* 0A2C */ lw     $ra, 0x24($sp)
.LA30:
/* 0A30 */ addiu  $sp, $sp, 0x28
/* 0A34 */ jr     $ra
/* 0A38 */ nop

# export 4
glabel grenade_free
/* 0A3C */ lui    $gp, 0x0
/* 0A40 */ ori    $gp, $gp, 0x0
/* 0A44 */ nop
/* 0A48 */ addiu  $sp, $sp, -0x28
/* 0A4C */ sw     $ra, 0x24($sp)
/* 0A50 */ sw     $gp, 0x20($sp)
/* 0A54 */ sw     $s0, 0x1C($sp)
/* 0A58 */ sw     $a1, 0x2C($sp)
/* 0A5C */ lw     $s0, 0xB8($a0)
/* 0A60 */ lbu    $t6, 0x2A4($s0)
/* 0A64 */ andi   $t7, $t6, 0x2
/* 0A68 */ bnez   $t7, .LAA4
/* 0A6C */ nop
/* 0A70 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0A74 */ or     $a1, $a0, $zero
/* 0A78 */ addiu  $a2, $zero, 0x1
/* 0A7C */ or     $a3, $zero, $zero
/* 0A80 */ sw     $zero, 0x10($sp)
/* 0A84 */ sw     $zero, 0x14($sp)
/* 0A88 */ jalr   $t9
/* 0A8C */ sw     $a0, 0x28($sp)
/* 0A90 */ lbu    $t8, 0x2A4($s0)
/* 0A94 */ lw     $gp, 0x20($sp)
/* 0A98 */ lw     $a0, 0x28($sp)
/* 0A9C */ ori    $t9, $t8, 0x2
/* 0AA0 */ sb     $t9, 0x2A4($s0)
.LAA4:
/* 0AA4 */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0AA8 */ sw     $a0, 0x28($sp)
/* 0AAC */ lw     $t0, 0x0($t0)
/* 0AB0 */ lw     $t1, 0x0($t0)
/* 0AB4 */ lw     $t9, 0x18($t1)  # gDLL_modgfx[5]
/* 0AB8 */ jalr   $t9
/* 0ABC */ nop
/* 0AC0 */ lw     $gp, 0x20($sp)
/* 0AC4 */ lw     $a0, 0x28($sp)
/* 0AC8 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0ACC */ lw     $t2, 0x0($t2)
/* 0AD0 */ lw     $t3, 0x0($t2)
/* 0AD4 */ lw     $t9, 0x18($t3)  # gDLL_expgfx[5]
/* 0AD8 */ jalr   $t9
/* 0ADC */ nop
/* 0AE0 */ lw     $gp, 0x20($sp)
/* 0AE4 */ addiu  $a0, $zero, 0x77A
/* 0AE8 */ or     $a1, $zero, $zero
/* 0AEC */ lw     $t9, GOT_bitTableSet($gp)
/* 0AF0 */ jalr   $t9
/* 0AF4 */ nop
/* 0AF8 */ lw     $gp, 0x20($sp)
/* 0AFC */ addiu  $a0, $zero, 0x77B
/* 0B00 */ or     $a1, $zero, $zero
/* 0B04 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B08 */ jalr   $t9
/* 0B0C */ nop
/* 0B10 */ lw     $gp, 0x20($sp)
/* 0B14 */ addiu  $a0, $zero, 0x77C
/* 0B18 */ or     $a1, $zero, $zero
/* 0B1C */ lw     $t9, GOT_bitTableSet($gp)
/* 0B20 */ jalr   $t9
/* 0B24 */ nop
/* 0B28 */ lw     $gp, 0x20($sp)
/* 0B2C */ addiu  $a0, $zero, 0x77D
/* 0B30 */ or     $a1, $zero, $zero
/* 0B34 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B38 */ jalr   $t9
/* 0B3C */ nop
/* 0B40 */ lw     $a0, 0x0($s0)
/* 0B44 */ lw     $gp, 0x20($sp)
/* 0B48 */ beqz   $a0, .LB70
/* 0B4C */ nop
/* 0B50 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0B54 */ lw     $t4, 0x0($t4)
/* 0B58 */ lw     $t5, 0x0($t4)
/* 0B5C */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 0B60 */ jalr   $t9
/* 0B64 */ nop
/* 0B68 */ lw     $gp, 0x20($sp)
/* 0B6C */ sw     $zero, 0x0($s0)
.LB70:
/* 0B70 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B74 */ jalr   $t9
/* 0B78 */ nop
/* 0B7C */ lw     $gp, 0x20($sp)
/* 0B80 */ or     $s0, $v0, $zero
/* 0B84 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B88 */ jalr   $t9
/* 0B8C */ nop
/* 0B90 */ lw     $t6, 0x68($s0)
/* 0B94 */ lw     $gp, 0x20($sp)
/* 0B98 */ or     $a0, $v0, $zero
/* 0B9C */ lw     $t7, 0x0($t6)
/* 0BA0 */ addiu  $a1, $zero, 0x14
/* 0BA4 */ lw     $t9, 0x3C($t7)
/* 0BA8 */ jalr   $t9
/* 0BAC */ nop
/* 0BB0 */ lw     $gp, 0x20($sp)
/* 0BB4 */ lw     $ra, 0x24($sp)
/* 0BB8 */ lw     $s0, 0x1C($sp)
/* 0BBC */ addiu  $sp, $sp, 0x28
/* 0BC0 */ jr     $ra
/* 0BC4 */ nop

# export 5
glabel grenade_getModelFlags
/* 0BC8 */ sw     $a0, 0x0($sp)
/* 0BCC */ or     $v0, $zero, $zero
/* 0BD0 */ jr     $ra
/* 0BD4 */ nop

# export 6
glabel grenade_getStateSize
/* 0BD8 */ sw     $a0, 0x0($sp)
/* 0BDC */ sw     $a1, 0x4($sp)
/* 0BE0 */ addiu  $v0, $zero, 0x2A8
/* 0BE4 */ jr     $ra
/* 0BE8 */ nop
/* 0BEC */ nop

dll_rodata
ro_0:
    .word 0xBCF5C28F  # -0.03f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
