# DLL 626 (id 0x81A1): VFP_stepstone (objects: VFP_stepstone, VFPLift1, VFPLift2, VFPLift3)
# text 0x1850, rodata 0x60, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   VFP_stepstone_ctor
dll_dtor   VFP_stepstone_dtor
dll_export VFP_stepstone_setup  # 0
dll_export VFP_stepstone_control  # 1
dll_export VFP_stepstone_update  # 2
dll_export VFP_stepstone_print  # 3
dll_export VFP_stepstone_free  # 4
dll_export VFP_stepstone_getModelFlags  # 5
dll_export VFP_stepstone_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import envLightFxStart, 0x14
got_import objGetPlayer, 0x18
got_import vec3fDistanceXZ, 0x1C
got_import D_8008C958, 0x20
got_import gDLL_animseq, 0x24
got_import bitTableSet, 0x28
got_import gDLL_amsfx, 0x2C
got_import objDrawModel, 0x30
got_import gDLL_expgfx, 0x34
got_import diPrintf, 0x38
got_import vec3fDistance, 0x3C
dll_gp_relocs
    .word VFP_stepstone_setup
    .word VFP_stepstone_control
    .word VFP_stepstone_print
    .word VFP_stepstone_free
    .word VFP_stepstone_controlLift1
    .word VFP_stepstone_controlLift2
    .word VFP_stepstone_controlObject3C7
dll_data_relocs
dll_got_end

dll_text

glabel VFP_stepstone_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_stepstone_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_stepstone_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $t6, GOT_text($gp)
/* 0040 */ lw     $v0, 0xB8($s0)
/* 0044 */ addiu  $at, $zero, 0x3C7
/* 0048 */ addiu  $t6, $t6, %lo(VFP_stepstone_emptySeqCallback)
/* 004C */ sw     $t6, 0xBC($s0)
/* 0050 */ lb     $t7, 0x18($a1)
/* 0054 */ sll    $t8, $t7, 8
/* 0058 */ sh     $t8, 0x0($s0)
/* 005C */ sh     $zero, 0xE($v0)
/* 0060 */ lh     $t9, 0x20($a1)
/* 0064 */ sh     $t9, 0x10($v0)
/* 0068 */ lh     $t0, 0x1E($a1)
/* 006C */ sh     $t0, 0x12($v0)
/* 0070 */ lh     $t1, 0x1A($a1)
/* 0074 */ mtc1   $t1, $f4
/* 0078 */ nop
/* 007C */ cvt.s.w $f6, $f4
/* 0080 */ swc1   $f6, 0x0($v0)
/* 0084 */ lh     $t2, 0x1C($a1)
/* 0088 */ sb     $t2, 0x16($v0)
/* 008C */ lh     $t3, 0x46($s0)
/* 0090 */ bne    $t3, $at, .LE0
/* 0094 */ nop
/* 0098 */ lw     $t9, GOT_bitTableGet($gp)
/* 009C */ lh     $a0, 0x10($v0)
/* 00A0 */ sw     $a1, 0x2C($sp)
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ lw     $gp, 0x20($sp)
/* 00B0 */ beqz   $v0, .LE0
/* 00B4 */ lw     $a1, 0x2C($sp)
/* 00B8 */ lui    $at, 0x43B9
/* 00BC */ mtc1   $at, $f10
/* 00C0 */ lwc1   $f8, 0xC($a1)
/* 00C4 */ lwc1   $f16, 0x10($s0)
/* 00C8 */ sub.s  $f0, $f8, $f10
/* 00CC */ c.le.s $f16, $f0
/* 00D0 */ nop
/* 00D4 */ bc1f   .LE0
/* 00D8 */ nop
/* 00DC */ swc1   $f0, 0x10($s0)
.LE0:
/* 00E0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 00E4 */ or     $a0, $s0, $zero
/* 00E8 */ or     $a1, $s0, $zero
/* 00EC */ addiu  $a2, $zero, 0x175
/* 00F0 */ or     $a3, $zero, $zero
/* 00F4 */ sw     $zero, 0x10($sp)
/* 00F8 */ jalr   $t9
/* 00FC */ sw     $zero, 0x14($sp)
/* 0100 */ lhu    $t4, 0xB0($s0)
/* 0104 */ lw     $gp, 0x20($sp)
/* 0108 */ ori    $t5, $t4, 0x2000
/* 010C */ sh     $t5, 0xB0($s0)
/* 0110 */ lw     $ra, 0x24($sp)
/* 0114 */ lw     $s0, 0x1C($sp)
/* 0118 */ jr     $ra
/* 011C */ addiu  $sp, $sp, 0x28

# export 1
glabel VFP_stepstone_control
/* 0120 */ lui    $gp, 0x0
/* 0124 */ ori    $gp, $gp, 0x0
/* 0128 */ nop
/* 012C */ addiu  $sp, $sp, -0x40
/* 0130 */ sw     $s0, 0x24($sp)
/* 0134 */ or     $s0, $a0, $zero
/* 0138 */ sw     $ra, 0x2C($sp)
/* 013C */ sw     $gp, 0x28($sp)
/* 0140 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0144 */ lw     $a2, 0x4C($s0)
/* 0148 */ lw     $t0, 0xB8($s0)
/* 014C */ sw     $a2, 0x3C($sp)
/* 0150 */ jalr   $t9
/* 0154 */ sw     $t0, 0x38($sp)
/* 0158 */ lh     $v1, 0x46($s0)
/* 015C */ addiu  $at, $zero, 0x3B7
/* 0160 */ lw     $gp, 0x28($sp)
/* 0164 */ lw     $a2, 0x3C($sp)
/* 0168 */ lw     $t0, 0x38($sp)
/* 016C */ bne    $v1, $at, .L190
/* 0170 */ or     $a3, $v0, $zero
/* 0174 */ lw     $t9, GOT_text($gp)
/* 0178 */ or     $a0, $s0, $zero
/* 017C */ addiu  $t9, $t9, %lo(VFP_stepstone_controlLift1)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ b      .LA38
/* 018C */ lw     $gp, 0x28($sp)
.L190:
/* 0190 */ addiu  $at, $zero, 0x3BF
/* 0194 */ bnel   $v1, $at, .L1BC
/* 0198 */ addiu  $at, $zero, 0x3C7
/* 019C */ lw     $t9, GOT_text($gp)
/* 01A0 */ or     $a0, $s0, $zero
/* 01A4 */ addiu  $t9, $t9, %lo(VFP_stepstone_controlLift2)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ b      .LA38
/* 01B4 */ lw     $gp, 0x28($sp)
/* 01B8 */ addiu  $at, $zero, 0x3C7
.L1BC:
/* 01BC */ bnel   $v1, $at, .L1E4
/* 01C0 */ addiu  $at, $zero, 0x53F
/* 01C4 */ lw     $t9, GOT_text($gp)
/* 01C8 */ or     $a0, $s0, $zero
/* 01CC */ addiu  $t9, $t9, %lo(VFP_stepstone_controlObject3C7)
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ b      .LA38
/* 01DC */ lw     $gp, 0x28($sp)
/* 01E0 */ addiu  $at, $zero, 0x53F
.L1E4:
/* 01E4 */ bne    $v1, $at, .L208
/* 01E8 */ nop
/* 01EC */ lw     $t9, GOT_text($gp)
/* 01F0 */ or     $a0, $s0, $zero
/* 01F4 */ addiu  $t9, $t9, %lo(VFP_stepstone_controlLift2)
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ b      .LA38
/* 0204 */ lw     $gp, 0x28($sp)
.L208:
/* 0208 */ beql   $v0, $zero, .LA3C
/* 020C */ lw     $ra, 0x2C($sp)
/* 0210 */ lhu    $t6, 0xE($t0)
/* 0214 */ sltiu  $at, $t6, 0x5
/* 0218 */ beql   $at, $zero, .LA3C
/* 021C */ lw     $ra, 0x2C($sp)
/* 0220 */ lw     $at, GOT_ro($gp)
/* 0224 */ sll    $t6, $t6, 2
/* 0228 */ addu   $at, $at, $t6
/* 022C */ lw     $t6, %lo(jtbl_10)($at)
/* 0230 */ addu   $t6, $t6, $gp
/* 0234 */ jr     $t6
/* 0238 */ nop
.L23C:
/* 023C */ lbu    $t7, 0x16($t0)
/* 0240 */ addiu  $v1, $zero, 0x1
/* 0244 */ addiu  $a0, $s0, 0x18
/* 0248 */ beq    $v1, $t7, .L2F0
/* 024C */ addiu  $a1, $a3, 0x18
/* 0250 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0254 */ sw     $a2, 0x3C($sp)
/* 0258 */ sw     $a3, 0x34($sp)
/* 025C */ jalr   $t9
/* 0260 */ sw     $t0, 0x38($sp)
/* 0264 */ lui    $at, 0x4366
/* 0268 */ mtc1   $at, $f4
/* 026C */ lui    $at, 0x4270
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ c.lt.s $f0, $f4
/* 0278 */ addiu  $v1, $zero, 0x1
/* 027C */ lw     $a2, 0x3C($sp)
/* 0280 */ lw     $a3, 0x34($sp)
/* 0284 */ bc1f   .L2F0
/* 0288 */ lw     $t0, 0x38($sp)
/* 028C */ mtc1   $at, $f12
/* 0290 */ lwc1   $f6, 0xC($a2)
/* 0294 */ lwc1   $f0, 0x10($s0)
/* 0298 */ lui    $at, 0x3F00
/* 029C */ add.s  $f8, $f6, $f12
/* 02A0 */ c.lt.s $f0, $f8
/* 02A4 */ nop
/* 02A8 */ bc1fl  .LA3C
/* 02AC */ lw     $ra, 0x2C($sp)
/* 02B0 */ mtc1   $at, $f10
/* 02B4 */ lw     $at, GOT_D_8008C958($gp)
/* 02B8 */ lwc1   $f16, 0x0($at)
/* 02BC */ mul.s  $f18, $f10, $f16
/* 02C0 */ add.s  $f4, $f0, $f18
/* 02C4 */ swc1   $f4, 0x10($s0)
/* 02C8 */ lwc1   $f6, 0xC($a2)
/* 02CC */ lwc1   $f8, 0x10($s0)
/* 02D0 */ add.s  $f2, $f6, $f12
/* 02D4 */ c.le.s $f2, $f8
/* 02D8 */ nop
/* 02DC */ bc1fl  .LA3C
/* 02E0 */ lw     $ra, 0x2C($sp)
/* 02E4 */ swc1   $f2, 0x10($s0)
/* 02E8 */ b      .LA38
/* 02EC */ sh     $v1, 0xE($t0)
.L2F0:
/* 02F0 */ lbu    $t8, 0x16($t0)
/* 02F4 */ addiu  $a0, $s0, 0x18
/* 02F8 */ bnel   $v1, $t8, .LA3C
/* 02FC */ lw     $ra, 0x2C($sp)
/* 0300 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0304 */ addiu  $a1, $a3, 0x18
/* 0308 */ sw     $a2, 0x3C($sp)
/* 030C */ jalr   $t9
/* 0310 */ sw     $t0, 0x38($sp)
/* 0314 */ lui    $at, 0x4366
/* 0318 */ mtc1   $at, $f10
/* 031C */ lw     $gp, 0x28($sp)
/* 0320 */ lw     $a2, 0x3C($sp)
/* 0324 */ c.lt.s $f0, $f10
/* 0328 */ lw     $t0, 0x38($sp)
/* 032C */ bc1fl  .LA3C
/* 0330 */ lw     $ra, 0x2C($sp)
/* 0334 */ lw     $t9, GOT_bitTableGet($gp)
/* 0338 */ addiu  $a0, $zero, 0x4EB
/* 033C */ sw     $a2, 0x3C($sp)
/* 0340 */ jalr   $t9
/* 0344 */ sw     $t0, 0x38($sp)
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ addiu  $v1, $zero, 0x1
/* 0350 */ lw     $a2, 0x3C($sp)
/* 0354 */ beqz   $v0, .L388
/* 0358 */ lw     $t0, 0x38($sp)
/* 035C */ lui    $at, 0x4382
/* 0360 */ mtc1   $at, $f12
/* 0364 */ lwc1   $f16, 0xC($a2)
/* 0368 */ lwc1   $f4, 0x10($s0)
/* 036C */ sub.s  $f18, $f16, $f12
/* 0370 */ c.eq.s $f18, $f4
/* 0374 */ nop
/* 0378 */ bc1tl  .LA3C
/* 037C */ lw     $ra, 0x2C($sp)
/* 0380 */ b      .LA38
/* 0384 */ sh     $v1, 0xE($t0)
.L388:
/* 0388 */ lui    $at, 0x4270
/* 038C */ mtc1   $at, $f12
/* 0390 */ lwc1   $f6, 0xC($a2)
/* 0394 */ lwc1   $f0, 0x10($s0)
/* 0398 */ lui    $at, 0x3F00
/* 039C */ add.s  $f8, $f6, $f12
/* 03A0 */ c.lt.s $f0, $f8
/* 03A4 */ nop
/* 03A8 */ bc1fl  .LA3C
/* 03AC */ lw     $ra, 0x2C($sp)
/* 03B0 */ mtc1   $at, $f10
/* 03B4 */ lw     $at, GOT_D_8008C958($gp)
/* 03B8 */ lwc1   $f16, 0x0($at)
/* 03BC */ mul.s  $f18, $f10, $f16
/* 03C0 */ add.s  $f4, $f0, $f18
/* 03C4 */ swc1   $f4, 0x10($s0)
/* 03C8 */ lwc1   $f6, 0xC($a2)
/* 03CC */ lwc1   $f8, 0x10($s0)
/* 03D0 */ add.s  $f2, $f6, $f12
/* 03D4 */ c.le.s $f2, $f8
/* 03D8 */ nop
/* 03DC */ bc1fl  .LA3C
/* 03E0 */ lw     $ra, 0x2C($sp)
/* 03E4 */ swc1   $f2, 0x10($s0)
/* 03E8 */ b      .LA38
/* 03EC */ sh     $v1, 0xE($t0)
.L3F0:
/* 03F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 03F4 */ addiu  $a0, $zero, 0x507
/* 03F8 */ sw     $t0, 0x38($sp)
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $gp, 0x28($sp)
/* 0408 */ beqz   $v0, .L53C
/* 040C */ lw     $t0, 0x38($sp)
/* 0410 */ lw     $t9, GOT_bitTableGet($gp)
/* 0414 */ addiu  $a0, $zero, 0x508
/* 0418 */ sw     $t0, 0x38($sp)
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ beqz   $v0, .L53C
/* 042C */ lw     $t0, 0x38($sp)
/* 0430 */ lw     $t9, GOT_bitTableGet($gp)
/* 0434 */ addiu  $a0, $zero, 0x509
/* 0438 */ sw     $t0, 0x38($sp)
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $gp, 0x28($sp)
/* 0448 */ beqz   $v0, .L53C
/* 044C */ lw     $t0, 0x38($sp)
/* 0450 */ lw     $t9, GOT_bitTableGet($gp)
/* 0454 */ addiu  $a0, $zero, 0x50A
/* 0458 */ sw     $t0, 0x38($sp)
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x28($sp)
/* 0468 */ beqz   $v0, .L53C
/* 046C */ lw     $t0, 0x38($sp)
/* 0470 */ lw     $t9, GOT_bitTableGet($gp)
/* 0474 */ addiu  $a0, $zero, 0x4EE
/* 0478 */ sw     $t0, 0x38($sp)
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x28($sp)
/* 0488 */ bnez   $v0, .L4D8
/* 048C */ lw     $t0, 0x38($sp)
/* 0490 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 0494 */ sw     $t0, 0x38($sp)
/* 0498 */ or     $a0, $zero, $zero
/* 049C */ lw     $t9, 0x0($t9)
/* 04A0 */ or     $a1, $s0, $zero
/* 04A4 */ addiu  $a2, $zero, -0x1
/* 04A8 */ lw     $t1, 0x0($t9)
/* 04AC */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ lw     $gp, 0x28($sp)
/* 04BC */ addiu  $a0, $zero, 0x4EE
/* 04C0 */ addiu  $a1, $zero, 0x1
/* 04C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lw     $gp, 0x28($sp)
/* 04D4 */ lw     $t0, 0x38($sp)
.L4D8:
/* 04D8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 04DC */ or     $a0, $s0, $zero
/* 04E0 */ or     $a1, $s0, $zero
/* 04E4 */ addiu  $a2, $zero, 0x176
/* 04E8 */ or     $a3, $zero, $zero
/* 04EC */ sw     $zero, 0x10($sp)
/* 04F0 */ sw     $zero, 0x14($sp)
/* 04F4 */ jalr   $t9
/* 04F8 */ sw     $t0, 0x38($sp)
/* 04FC */ lw     $gp, 0x28($sp)
/* 0500 */ or     $a0, $s0, $zero
/* 0504 */ or     $a1, $s0, $zero
/* 0508 */ lw     $t9, GOT_envLightFxStart($gp)
/* 050C */ addiu  $a2, $zero, 0x177
/* 0510 */ or     $a3, $zero, $zero
/* 0514 */ sw     $zero, 0x10($sp)
/* 0518 */ jalr   $t9
/* 051C */ sw     $zero, 0x14($sp)
/* 0520 */ lw     $t0, 0x38($sp)
/* 0524 */ lw     $gp, 0x28($sp)
/* 0528 */ addiu  $t2, $zero, 0x2
/* 052C */ addiu  $t3, $zero, 0x64
/* 0530 */ sh     $t2, 0xE($t0)
/* 0534 */ b      .LA38
/* 0538 */ sh     $t3, 0x14($t0)
.L53C:
/* 053C */ lw     $t9, GOT_bitTableGet($gp)
/* 0540 */ addiu  $a0, $zero, 0x4EB
/* 0544 */ sw     $t0, 0x38($sp)
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $gp, 0x28($sp)
/* 0554 */ beqz   $v0, .LA38
/* 0558 */ lw     $t0, 0x38($sp)
/* 055C */ addiu  $t4, $zero, 0x2
/* 0560 */ addiu  $t5, $zero, 0x64
/* 0564 */ sh     $t4, 0xE($t0)
/* 0568 */ b      .LA38
/* 056C */ sh     $t5, 0x14($t0)
.L570:
/* 0570 */ lh     $v0, 0x14($t0)
/* 0574 */ addiu  $a0, $s0, 0x18
/* 0578 */ addiu  $a1, $a3, 0x18
/* 057C */ beqz   $v0, .L5BC
/* 0580 */ nop
/* 0584 */ lw     $at, GOT_D_8008C958($gp)
/* 0588 */ lwc1   $f10, 0x0($at)
/* 058C */ trunc.w.s $f16, $f10
/* 0590 */ mfc1   $t7, $f16
/* 0594 */ nop
/* 0598 */ sll    $t8, $t7, 16
/* 059C */ sra    $t1, $t8, 16
/* 05A0 */ subu   $t9, $v0, $t1
/* 05A4 */ sh     $t9, 0x14($t0)
/* 05A8 */ lh     $t2, 0x14($t0)
/* 05AC */ bgtzl  $t2, .LA3C
/* 05B0 */ lw     $ra, 0x2C($sp)
/* 05B4 */ b      .LA38
/* 05B8 */ sh     $zero, 0x14($t0)
.L5BC:
/* 05BC */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 05C0 */ sw     $a2, 0x3C($sp)
/* 05C4 */ sw     $a3, 0x34($sp)
/* 05C8 */ jalr   $t9
/* 05CC */ sw     $t0, 0x38($sp)
/* 05D0 */ lui    $at, 0x4248
/* 05D4 */ mtc1   $at, $f18
/* 05D8 */ lui    $at, 0x4270
/* 05DC */ lw     $gp, 0x28($sp)
/* 05E0 */ c.lt.s $f0, $f18
/* 05E4 */ lw     $a2, 0x3C($sp)
/* 05E8 */ lw     $a3, 0x34($sp)
/* 05EC */ lw     $t0, 0x38($sp)
/* 05F0 */ bc1fl  .L6FC
/* 05F4 */ lwc1   $f0, 0x10($a3)
/* 05F8 */ mtc1   $at, $f12
/* 05FC */ lwc1   $f2, 0xC($a2)
/* 0600 */ lwc1   $f0, 0x10($s0)
/* 0604 */ lui    $at, 0x4382
/* 0608 */ add.s  $f4, $f2, $f12
/* 060C */ c.eq.s $f4, $f0
/* 0610 */ nop
/* 0614 */ bc1fl  .L680
/* 0618 */ mtc1   $at, $f12
/* 061C */ lw     $t4, 0x8($t0)
/* 0620 */ addiu  $t3, $zero, 0x3
/* 0624 */ sh     $t3, 0xE($t0)
/* 0628 */ bnez   $t4, .LA38
/* 062C */ nop
/* 0630 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0634 */ sw     $zero, 0x10($sp)
/* 0638 */ sw     $zero, 0x14($sp)
/* 063C */ lw     $t5, 0x0($t5)
/* 0640 */ sw     $zero, 0x18($sp)
/* 0644 */ sw     $t0, 0x38($sp)
/* 0648 */ lw     $t6, 0x0($t5)
/* 064C */ or     $a0, $s0, $zero
/* 0650 */ addiu  $a1, $zero, 0x6EC
/* 0654 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0658 */ addiu  $a2, $zero, 0x43
/* 065C */ addiu  $a3, $t0, 0x8
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $t0, 0x38($sp)
/* 066C */ lw     $gp, 0x28($sp)
/* 0670 */ addiu  $t7, $zero, 0x1
/* 0674 */ b      .LA38
/* 0678 */ sb     $t7, 0x17($t0)
/* 067C */ mtc1   $at, $f12
.L680:
/* 0680 */ nop
/* 0684 */ sub.s  $f6, $f2, $f12
/* 0688 */ c.eq.s $f6, $f0
/* 068C */ nop
/* 0690 */ bc1fl  .LA3C
/* 0694 */ lw     $ra, 0x2C($sp)
/* 0698 */ lw     $t1, 0x8($t0)
/* 069C */ addiu  $t8, $zero, 0x4
/* 06A0 */ sh     $t8, 0xE($t0)
/* 06A4 */ bnel   $t1, $zero, .LA3C
/* 06A8 */ lw     $ra, 0x2C($sp)
/* 06AC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 06B0 */ sw     $zero, 0x10($sp)
/* 06B4 */ sw     $zero, 0x14($sp)
/* 06B8 */ lw     $t2, 0x0($t2)
/* 06BC */ sw     $zero, 0x18($sp)
/* 06C0 */ sw     $t0, 0x38($sp)
/* 06C4 */ lw     $t3, 0x0($t2)
/* 06C8 */ or     $a0, $s0, $zero
/* 06CC */ addiu  $a1, $zero, 0x6EC
/* 06D0 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 06D4 */ addiu  $a2, $zero, 0x43
/* 06D8 */ addiu  $a3, $t0, 0x8
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ lw     $t0, 0x38($sp)
/* 06E8 */ lw     $gp, 0x28($sp)
/* 06EC */ addiu  $t4, $zero, 0x1
/* 06F0 */ b      .LA38
/* 06F4 */ sb     $t4, 0x17($t0)
/* 06F8 */ lwc1   $f0, 0x10($a3)
.L6FC:
/* 06FC */ lwc1   $f2, 0xC($a2)
/* 0700 */ c.lt.s $f0, $f2
/* 0704 */ nop
/* 0708 */ bc1fl  .L730
/* 070C */ c.lt.s $f2, $f0
/* 0710 */ lbu    $t6, 0x17($t0)
/* 0714 */ addiu  $v1, $zero, 0x1
/* 0718 */ addiu  $t5, $zero, 0x3
/* 071C */ bne    $v1, $t6, .LA38
/* 0720 */ sh     $t5, 0xE($t0)
/* 0724 */ b      .LA38
/* 0728 */ sb     $zero, 0x17($t0)
/* 072C */ c.lt.s $f2, $f0
.L730:
/* 0730 */ nop
/* 0734 */ bc1fl  .LA3C
/* 0738 */ lw     $ra, 0x2C($sp)
/* 073C */ lbu    $t8, 0x17($t0)
/* 0740 */ addiu  $v1, $zero, 0x1
/* 0744 */ addiu  $t7, $zero, 0x4
/* 0748 */ bne    $v1, $t8, .LA38
/* 074C */ sh     $t7, 0xE($t0)
/* 0750 */ b      .LA38
/* 0754 */ sb     $zero, 0x17($t0)
.L758:
/* 0758 */ lui    $at, 0x4382
/* 075C */ mtc1   $at, $f12
/* 0760 */ lwc1   $f8, 0xC($a2)
/* 0764 */ lwc1   $f0, 0x10($s0)
/* 0768 */ sub.s  $f10, $f8, $f12
/* 076C */ c.lt.s $f10, $f0
/* 0770 */ nop
/* 0774 */ bc1fl  .L848
/* 0778 */ lw     $a0, 0x8($t0)
/* 077C */ lw     $at, GOT_D_8008C958($gp)
/* 0780 */ lwc1   $f16, 0x0($at)
/* 0784 */ sub.s  $f18, $f0, $f16
/* 0788 */ swc1   $f18, 0x10($s0)
/* 078C */ lwc1   $f4, 0xC($a2)
/* 0790 */ lwc1   $f6, 0x10($s0)
/* 0794 */ sub.s  $f2, $f4, $f12
/* 0798 */ c.le.s $f6, $f2
/* 079C */ nop
/* 07A0 */ bc1f   .L7F8
/* 07A4 */ nop
/* 07A8 */ swc1   $f2, 0x10($s0)
/* 07AC */ lw     $a0, 0x8($t0)
/* 07B0 */ addiu  $t1, $zero, 0x2
/* 07B4 */ sh     $t1, 0xE($t0)
/* 07B8 */ beql   $a0, $zero, .L7F4
/* 07BC */ addiu  $t4, $zero, 0x64
/* 07C0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 07C4 */ sw     $a3, 0x34($sp)
/* 07C8 */ sw     $t0, 0x38($sp)
/* 07CC */ lw     $t2, 0x0($t2)
/* 07D0 */ lw     $t3, 0x0($t2)
/* 07D4 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 07D8 */ jalr   $t9
/* 07DC */ nop
/* 07E0 */ lw     $t0, 0x38($sp)
/* 07E4 */ lw     $gp, 0x28($sp)
/* 07E8 */ lw     $a3, 0x34($sp)
/* 07EC */ sw     $zero, 0x8($t0)
/* 07F0 */ addiu  $t4, $zero, 0x64
.L7F4:
/* 07F4 */ sh     $t4, 0x14($t0)
.L7F8:
/* 07F8 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 07FC */ addiu  $a0, $s0, 0x18
/* 0800 */ addiu  $a1, $a3, 0x18
/* 0804 */ jalr   $t9
/* 0808 */ sw     $t0, 0x38($sp)
/* 080C */ lui    $at, 0x4248
/* 0810 */ mtc1   $at, $f8
/* 0814 */ lw     $gp, 0x28($sp)
/* 0818 */ lw     $t0, 0x38($sp)
/* 081C */ c.lt.s $f0, $f8
/* 0820 */ nop
/* 0824 */ bc1fl  .LA3C
/* 0828 */ lw     $ra, 0x2C($sp)
/* 082C */ lbu    $t5, 0x17($t0)
/* 0830 */ addiu  $v1, $zero, 0x1
/* 0834 */ bnel   $v1, $t5, .LA3C
/* 0838 */ lw     $ra, 0x2C($sp)
/* 083C */ b      .LA3C
/* 0840 */ lw     $ra, 0x2C($sp)
/* 0844 */ lw     $a0, 0x8($t0)
.L848:
/* 0848 */ beqz   $a0, .L880
/* 084C */ nop
/* 0850 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0854 */ sw     $a3, 0x34($sp)
/* 0858 */ sw     $t0, 0x38($sp)
/* 085C */ lw     $t6, 0x0($t6)
/* 0860 */ lw     $t7, 0x0($t6)
/* 0864 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0868 */ jalr   $t9
/* 086C */ nop
/* 0870 */ lw     $t0, 0x38($sp)
/* 0874 */ lw     $gp, 0x28($sp)
/* 0878 */ lw     $a3, 0x34($sp)
/* 087C */ sw     $zero, 0x8($t0)
.L880:
/* 0880 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0884 */ addiu  $a0, $s0, 0x18
/* 0888 */ addiu  $a1, $a3, 0x18
/* 088C */ jalr   $t9
/* 0890 */ sw     $t0, 0x38($sp)
/* 0894 */ lui    $at, 0x4248
/* 0898 */ mtc1   $at, $f10
/* 089C */ lw     $gp, 0x28($sp)
/* 08A0 */ lw     $t0, 0x38($sp)
/* 08A4 */ c.lt.s $f0, $f10
/* 08A8 */ addiu  $t8, $zero, 0x2
/* 08AC */ addiu  $t1, $zero, 0x64
/* 08B0 */ bc1fl  .L8BC
/* 08B4 */ sh     $t8, 0xE($t0)
/* 08B8 */ sh     $t8, 0xE($t0)
.L8BC:
/* 08BC */ b      .LA38
/* 08C0 */ sh     $t1, 0x14($t0)
.L8C4:
/* 08C4 */ lui    $at, 0x4270
/* 08C8 */ mtc1   $at, $f12
/* 08CC */ lwc1   $f16, 0xC($a2)
/* 08D0 */ lwc1   $f0, 0x10($s0)
/* 08D4 */ addiu  $t7, $zero, 0x2
/* 08D8 */ add.s  $f18, $f16, $f12
/* 08DC */ c.lt.s $f0, $f18
/* 08E0 */ nop
/* 08E4 */ bc1fl  .L9B4
/* 08E8 */ lw     $a0, 0x8($t0)
/* 08EC */ lw     $at, GOT_D_8008C958($gp)
/* 08F0 */ addiu  $t2, $zero, 0x2
/* 08F4 */ lwc1   $f4, 0x0($at)
/* 08F8 */ add.s  $f6, $f0, $f4
/* 08FC */ swc1   $f6, 0x10($s0)
/* 0900 */ lwc1   $f8, 0xC($a2)
/* 0904 */ lwc1   $f10, 0x10($s0)
/* 0908 */ add.s  $f2, $f8, $f12
/* 090C */ c.le.s $f2, $f10
/* 0910 */ nop
/* 0914 */ bc1f   .L964
/* 0918 */ nop
/* 091C */ swc1   $f2, 0x10($s0)
/* 0920 */ lw     $a0, 0x8($t0)
/* 0924 */ addiu  $t3, $zero, 0x64
/* 0928 */ sh     $t2, 0xE($t0)
/* 092C */ beqz   $a0, .L964
/* 0930 */ sh     $t3, 0x14($t0)
/* 0934 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0938 */ sw     $a3, 0x34($sp)
/* 093C */ sw     $t0, 0x38($sp)
/* 0940 */ lw     $t4, 0x0($t4)
/* 0944 */ lw     $t5, 0x0($t4)
/* 0948 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ lw     $t0, 0x38($sp)
/* 0958 */ lw     $gp, 0x28($sp)
/* 095C */ lw     $a3, 0x34($sp)
/* 0960 */ sw     $zero, 0x8($t0)
.L964:
/* 0964 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0968 */ addiu  $a0, $s0, 0x18
/* 096C */ addiu  $a1, $a3, 0x18
/* 0970 */ jalr   $t9
/* 0974 */ sw     $t0, 0x38($sp)
/* 0978 */ lui    $at, 0x4248
/* 097C */ mtc1   $at, $f16
/* 0980 */ lw     $gp, 0x28($sp)
/* 0984 */ lw     $t0, 0x38($sp)
/* 0988 */ c.lt.s $f0, $f16
/* 098C */ nop
/* 0990 */ bc1fl  .LA3C
/* 0994 */ lw     $ra, 0x2C($sp)
/* 0998 */ lbu    $t6, 0x17($t0)
/* 099C */ addiu  $v1, $zero, 0x1
/* 09A0 */ bnel   $v1, $t6, .LA3C
/* 09A4 */ lw     $ra, 0x2C($sp)
/* 09A8 */ b      .LA3C
/* 09AC */ lw     $ra, 0x2C($sp)
/* 09B0 */ lw     $a0, 0x8($t0)
.L9B4:
/* 09B4 */ addiu  $t8, $zero, 0x64
/* 09B8 */ sh     $t7, 0xE($t0)
/* 09BC */ beqz   $a0, .L9F4
/* 09C0 */ sh     $t8, 0x14($t0)
/* 09C4 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 09C8 */ sw     $a3, 0x34($sp)
/* 09CC */ sw     $t0, 0x38($sp)
/* 09D0 */ lw     $t1, 0x0($t1)
/* 09D4 */ lw     $t2, 0x0($t1)
/* 09D8 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 09DC */ jalr   $t9
/* 09E0 */ nop
/* 09E4 */ lw     $t0, 0x38($sp)
/* 09E8 */ lw     $gp, 0x28($sp)
/* 09EC */ lw     $a3, 0x34($sp)
/* 09F0 */ sw     $zero, 0x8($t0)
.L9F4:
/* 09F4 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 09F8 */ addiu  $a0, $s0, 0x18
/* 09FC */ addiu  $a1, $a3, 0x18
/* 0A00 */ jalr   $t9
/* 0A04 */ sw     $t0, 0x38($sp)
/* 0A08 */ lui    $at, 0x4248
/* 0A0C */ mtc1   $at, $f18
/* 0A10 */ lw     $gp, 0x28($sp)
/* 0A14 */ lw     $t0, 0x38($sp)
/* 0A18 */ c.lt.s $f0, $f18
/* 0A1C */ nop
/* 0A20 */ bc1fl  .LA3C
/* 0A24 */ lw     $ra, 0x2C($sp)
/* 0A28 */ lbu    $t3, 0x17($t0)
/* 0A2C */ addiu  $v1, $zero, 0x1
/* 0A30 */ bnel   $v1, $t3, .LA3C
/* 0A34 */ lw     $ra, 0x2C($sp)
.LA38:
/* 0A38 */ lw     $ra, 0x2C($sp)
.LA3C:
/* 0A3C */ lw     $s0, 0x24($sp)
/* 0A40 */ addiu  $sp, $sp, 0x40
/* 0A44 */ jr     $ra
/* 0A48 */ nop

# export 2
glabel VFP_stepstone_update
/* 0A4C */ sw     $a0, 0x0($sp)
/* 0A50 */ jr     $ra
/* 0A54 */ nop

# export 3
glabel VFP_stepstone_print
/* 0A58 */ lui    $gp, 0x0
/* 0A5C */ ori    $gp, $gp, 0x0
/* 0A60 */ nop
/* 0A64 */ addiu  $sp, $sp, -0x28
/* 0A68 */ sw     $ra, 0x24($sp)
/* 0A6C */ sw     $gp, 0x20($sp)
/* 0A70 */ lb     $t6, 0x3F($sp)
/* 0A74 */ lw     $t7, 0x38($sp)
/* 0A78 */ lui    $at, 0x3F80
/* 0A7C */ beql   $t6, $zero, .LAA0
/* 0A80 */ lw     $ra, 0x24($sp)
/* 0A84 */ lw     $t9, GOT_objDrawModel($gp)
/* 0A88 */ mtc1   $at, $f18
/* 0A8C */ sw     $t7, 0x10($sp)
/* 0A90 */ jalr   $t9
/* 0A94 */ swc1   $f18, 0x14($sp)
/* 0A98 */ lw     $gp, 0x20($sp)
/* 0A9C */ lw     $ra, 0x24($sp)
.LAA0:
/* 0AA0 */ addiu  $sp, $sp, 0x28
/* 0AA4 */ jr     $ra
/* 0AA8 */ nop

# export 4
glabel VFP_stepstone_free
/* 0AAC */ lui    $gp, 0x0
/* 0AB0 */ ori    $gp, $gp, 0x0
/* 0AB4 */ nop
/* 0AB8 */ addiu  $sp, $sp, -0x30
/* 0ABC */ sw     $ra, 0x24($sp)
/* 0AC0 */ sw     $gp, 0x20($sp)
/* 0AC4 */ sw     $a1, 0x34($sp)
/* 0AC8 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 0ACC */ lw     $t6, 0xB8($a0)
/* 0AD0 */ sw     $a0, 0x30($sp)
/* 0AD4 */ lw     $t7, 0x0($t7)
/* 0AD8 */ sw     $t6, 0x2C($sp)
/* 0ADC */ lw     $t8, 0x0($t7)
/* 0AE0 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 0AE4 */ jalr   $t9
/* 0AE8 */ nop
/* 0AEC */ lw     $t0, 0x2C($sp)
/* 0AF0 */ lw     $gp, 0x20($sp)
/* 0AF4 */ lw     $a0, 0x8($t0)
/* 0AF8 */ beqz   $a0, .LB24
/* 0AFC */ nop
/* 0B00 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0B04 */ lw     $t1, 0x0($t1)
/* 0B08 */ lw     $t2, 0x0($t1)
/* 0B0C */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ lw     $t3, 0x2C($sp)
/* 0B1C */ lw     $gp, 0x20($sp)
/* 0B20 */ sw     $zero, 0x8($t3)
.LB24:
/* 0B24 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0B28 */ lw     $a0, 0x30($sp)
/* 0B2C */ or     $a2, $zero, $zero
/* 0B30 */ or     $a3, $zero, $zero
/* 0B34 */ sw     $zero, 0x10($sp)
/* 0B38 */ sw     $zero, 0x14($sp)
/* 0B3C */ jalr   $t9
/* 0B40 */ or     $a1, $a0, $zero
/* 0B44 */ lw     $gp, 0x20($sp)
/* 0B48 */ lw     $ra, 0x24($sp)
/* 0B4C */ addiu  $sp, $sp, 0x30
/* 0B50 */ jr     $ra
/* 0B54 */ nop

# export 5
glabel VFP_stepstone_getModelFlags
/* 0B58 */ sw     $a0, 0x0($sp)
/* 0B5C */ or     $v0, $zero, $zero
/* 0B60 */ jr     $ra
/* 0B64 */ nop

# export 6
glabel VFP_stepstone_getStateSize
/* 0B68 */ sw     $a0, 0x0($sp)
/* 0B6C */ sw     $a1, 0x4($sp)
/* 0B70 */ addiu  $v0, $zero, 0x18
/* 0B74 */ jr     $ra
/* 0B78 */ nop

# VFPLift1: needs bits 0x507-0x50A, then rides 310 up or down by sequences where the player is
glabel VFP_stepstone_controlLift1
/* 0B7C */ lui    $gp, 0x0
/* 0B80 */ ori    $gp, $gp, 0x0
/* 0B84 */ nop
/* 0B88 */ addiu  $sp, $sp, -0x50
/* 0B8C */ sw     $s1, 0x2C($sp)
/* 0B90 */ or     $s1, $a0, $zero
/* 0B94 */ sw     $ra, 0x34($sp)
/* 0B98 */ sw     $gp, 0x30($sp)
/* 0B9C */ sw     $s0, 0x28($sp)
/* 0BA0 */ lw     $t6, 0x4C($s1)
/* 0BA4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0BA8 */ sw     $t6, 0x4C($sp)
/* 0BAC */ jalr   $t9
/* 0BB0 */ lw     $s0, 0xB8($s1)
/* 0BB4 */ sw     $v0, 0x44($sp)
/* 0BB8 */ lh     $t7, 0x46($s1)
/* 0BBC */ mtc1   $zero, $f0
/* 0BC0 */ addiu  $at, $zero, 0x3B7
/* 0BC4 */ bne    $t7, $at, .LBD8
/* 0BC8 */ lw     $gp, 0x30($sp)
/* 0BCC */ lui    $at, 0x439B
/* 0BD0 */ mtc1   $at, $f0
/* 0BD4 */ nop
.LBD8:
/* 0BD8 */ beql   $v0, $zero, .L119C
/* 0BDC */ lw     $ra, 0x34($sp)
/* 0BE0 */ lw     $t9, GOT_diPrintf($gp)
/* 0BE4 */ lw     $a0, GOT_ro($gp)
/* 0BE8 */ lh     $a1, 0xE($s0)
/* 0BEC */ swc1   $f0, 0x3C($sp)
/* 0BF0 */ jalr   $t9
/* 0BF4 */ addiu  $a0, $a0, %lo(ro_0)
/* 0BF8 */ lw     $gp, 0x30($sp)
/* 0BFC */ addiu  $a0, $zero, 0x507
/* 0C00 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C04 */ jalr   $t9
/* 0C08 */ nop
/* 0C0C */ beqz   $v0, .LD18
/* 0C10 */ lw     $gp, 0x30($sp)
/* 0C14 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C18 */ addiu  $a0, $zero, 0x508
/* 0C1C */ jalr   $t9
/* 0C20 */ nop
/* 0C24 */ beqz   $v0, .LD18
/* 0C28 */ lw     $gp, 0x30($sp)
/* 0C2C */ lw     $t9, GOT_bitTableGet($gp)
/* 0C30 */ addiu  $a0, $zero, 0x509
/* 0C34 */ jalr   $t9
/* 0C38 */ nop
/* 0C3C */ beqz   $v0, .LD18
/* 0C40 */ lw     $gp, 0x30($sp)
/* 0C44 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C48 */ addiu  $a0, $zero, 0x50A
/* 0C4C */ jalr   $t9
/* 0C50 */ nop
/* 0C54 */ beqz   $v0, .LD18
/* 0C58 */ lw     $gp, 0x30($sp)
/* 0C5C */ lh     $t8, 0xE($s0)
/* 0C60 */ bnez   $t8, .LD18
/* 0C64 */ nop
/* 0C68 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C6C */ addiu  $a0, $zero, 0x4EE
/* 0C70 */ jalr   $t9
/* 0C74 */ nop
/* 0C78 */ bnez   $v0, .LCC0
/* 0C7C */ lw     $gp, 0x30($sp)
/* 0C80 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 0C84 */ addiu  $a0, $zero, 0x4
/* 0C88 */ or     $a1, $s1, $zero
/* 0C8C */ lw     $t9, 0x0($t9)
/* 0C90 */ addiu  $a2, $zero, -0x1
/* 0C94 */ lw     $t0, 0x0($t9)
/* 0C98 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0C9C */ jalr   $t9
/* 0CA0 */ nop
/* 0CA4 */ lw     $gp, 0x30($sp)
/* 0CA8 */ addiu  $a0, $zero, 0x4EE
/* 0CAC */ addiu  $a1, $zero, 0x1
/* 0CB0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0CB4 */ jalr   $t9
/* 0CB8 */ nop
/* 0CBC */ lw     $gp, 0x30($sp)
.LCC0:
/* 0CC0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0CC4 */ or     $a0, $s1, $zero
/* 0CC8 */ or     $a1, $s1, $zero
/* 0CCC */ addiu  $a2, $zero, 0x176
/* 0CD0 */ or     $a3, $zero, $zero
/* 0CD4 */ sw     $zero, 0x10($sp)
/* 0CD8 */ jalr   $t9
/* 0CDC */ sw     $zero, 0x14($sp)
/* 0CE0 */ lw     $gp, 0x30($sp)
/* 0CE4 */ or     $a0, $s1, $zero
/* 0CE8 */ or     $a1, $s1, $zero
/* 0CEC */ lw     $t9, GOT_envLightFxStart($gp)
/* 0CF0 */ addiu  $a2, $zero, 0x177
/* 0CF4 */ or     $a3, $zero, $zero
/* 0CF8 */ sw     $zero, 0x10($sp)
/* 0CFC */ jalr   $t9
/* 0D00 */ sw     $zero, 0x14($sp)
/* 0D04 */ lw     $gp, 0x30($sp)
/* 0D08 */ addiu  $t1, $zero, 0x1
/* 0D0C */ addiu  $t2, $zero, 0x64
/* 0D10 */ sh     $t1, 0xE($s0)
/* 0D14 */ sh     $t2, 0x14($s0)
.LD18:
/* 0D18 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0D1C */ lw     $a1, 0x44($sp)
/* 0D20 */ addiu  $a0, $s1, 0x18
/* 0D24 */ jalr   $t9
/* 0D28 */ addiu  $a1, $a1, 0x18
/* 0D2C */ lhu    $t3, 0xE($s0)
/* 0D30 */ lw     $gp, 0x30($sp)
/* 0D34 */ sltiu  $at, $t3, 0x7
/* 0D38 */ beql   $at, $zero, .L119C
/* 0D3C */ lw     $ra, 0x34($sp)
/* 0D40 */ lw     $at, GOT_ro($gp)
/* 0D44 */ sll    $t3, $t3, 2
/* 0D48 */ addu   $at, $at, $t3
/* 0D4C */ lw     $t3, %lo(jtbl_24)($at)
/* 0D50 */ addu   $t3, $t3, $gp
/* 0D54 */ jr     $t3
/* 0D58 */ nop
.LD5C:
/* 0D5C */ addiu  $t4, $zero, 0x2
/* 0D60 */ addiu  $t5, $zero, 0x64
/* 0D64 */ sh     $t4, 0xE($s0)
/* 0D68 */ b      .L1198
/* 0D6C */ sh     $t5, 0x14($s0)
.LD70:
/* 0D70 */ lh     $v0, 0x14($s0)
/* 0D74 */ lw     $t4, 0x4C($sp)
/* 0D78 */ lui    $at, 0x42C8
/* 0D7C */ beql   $v0, $zero, .LE10
/* 0D80 */ lwc1   $f14, 0xC($t4)
/* 0D84 */ lw     $at, GOT_D_8008C958($gp)
/* 0D88 */ lwc1   $f4, 0x0($at)
/* 0D8C */ trunc.w.s $f6, $f4
/* 0D90 */ mfc1   $t7, $f6
/* 0D94 */ nop
/* 0D98 */ sll    $t8, $t7, 16
/* 0D9C */ sra    $t0, $t8, 16
/* 0DA0 */ subu   $t9, $v0, $t0
/* 0DA4 */ sh     $t9, 0x14($s0)
/* 0DA8 */ lh     $t1, 0x14($s0)
/* 0DAC */ bgtzl  $t1, .L119C
/* 0DB0 */ lw     $ra, 0x34($sp)
/* 0DB4 */ lh     $v0, 0xC($s0)
/* 0DB8 */ sh     $zero, 0x14($s0)
/* 0DBC */ addiu  $at, $zero, 0x4
/* 0DC0 */ beq    $v0, $at, .LDD4
/* 0DC4 */ lw     $t2, 0x4C($sp)
/* 0DC8 */ addiu  $at, $zero, 0x6
/* 0DCC */ bnel   $v0, $at, .LDEC
/* 0DD0 */ addiu  $at, $zero, 0x3
.LDD4:
/* 0DD4 */ lwc1   $f8, 0xC($t2)
/* 0DD8 */ lwc1   $f10, 0x3C($sp)
/* 0DDC */ add.s  $f16, $f8, $f10
/* 0DE0 */ swc1   $f16, 0x10($s1)
/* 0DE4 */ lh     $v0, 0xC($s0)
/* 0DE8 */ addiu  $at, $zero, 0x3
.LDEC:
/* 0DEC */ beq    $v0, $at, .LE00
/* 0DF0 */ lw     $t3, 0x4C($sp)
/* 0DF4 */ addiu  $at, $zero, 0x5
/* 0DF8 */ bnel   $v0, $at, .L119C
/* 0DFC */ lw     $ra, 0x34($sp)
.LE00:
/* 0E00 */ lwc1   $f18, 0xC($t3)
/* 0E04 */ b      .L1198
/* 0E08 */ swc1   $f18, 0x10($s1)
/* 0E0C */ lwc1   $f14, 0xC($t4)
.LE10:
/* 0E10 */ mtc1   $at, $f4
/* 0E14 */ lw     $t5, 0x44($sp)
/* 0E18 */ add.s  $f2, $f14, $f4
/* 0E1C */ lwc1   $f12, 0x10($t5)
/* 0E20 */ c.le.s $f12, $f2
/* 0E24 */ nop
/* 0E28 */ bc1fl  .LE98
/* 0E2C */ c.lt.s $f2, $f12
/* 0E30 */ lwc1   $f6, 0x10($s1)
/* 0E34 */ c.lt.s $f2, $f6
/* 0E38 */ nop
/* 0E3C */ bc1fl  .LE98
/* 0E40 */ c.lt.s $f2, $f12
/* 0E44 */ lw     $t7, 0x8($s0)
/* 0E48 */ addiu  $t6, $zero, 0x5
/* 0E4C */ sh     $t6, 0xE($s0)
/* 0E50 */ bnel   $t7, $zero, .L119C
/* 0E54 */ lw     $ra, 0x34($sp)
/* 0E58 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0E5C */ sw     $zero, 0x10($sp)
/* 0E60 */ sw     $zero, 0x14($sp)
/* 0E64 */ lw     $t8, 0x0($t8)
/* 0E68 */ sw     $zero, 0x18($sp)
/* 0E6C */ or     $a0, $s1, $zero
/* 0E70 */ lw     $t0, 0x0($t8)
/* 0E74 */ addiu  $a1, $zero, 0x6EC
/* 0E78 */ addiu  $a2, $zero, 0x43
/* 0E7C */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0E80 */ addiu  $a3, $s0, 0x8
/* 0E84 */ jalr   $t9
/* 0E88 */ nop
/* 0E8C */ b      .L1198
/* 0E90 */ lw     $gp, 0x30($sp)
/* 0E94 */ c.lt.s $f2, $f12
.LE98:
/* 0E98 */ lui    $at, 0x4248
/* 0E9C */ bc1fl  .LF0C
/* 0EA0 */ mtc1   $at, $f10
/* 0EA4 */ lwc1   $f8, 0x10($s1)
/* 0EA8 */ c.lt.s $f8, $f2
/* 0EAC */ nop
/* 0EB0 */ bc1fl  .LF0C
/* 0EB4 */ mtc1   $at, $f10
/* 0EB8 */ lw     $t2, 0x8($s0)
/* 0EBC */ addiu  $t1, $zero, 0x6
/* 0EC0 */ sh     $t1, 0xE($s0)
/* 0EC4 */ bnel   $t2, $zero, .L119C
/* 0EC8 */ lw     $ra, 0x34($sp)
/* 0ECC */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0ED0 */ sw     $zero, 0x10($sp)
/* 0ED4 */ sw     $zero, 0x14($sp)
/* 0ED8 */ lw     $t3, 0x0($t3)
/* 0EDC */ sw     $zero, 0x18($sp)
/* 0EE0 */ or     $a0, $s1, $zero
/* 0EE4 */ lw     $t4, 0x0($t3)
/* 0EE8 */ addiu  $a1, $zero, 0x6EC
/* 0EEC */ addiu  $a2, $zero, 0x43
/* 0EF0 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0EF4 */ addiu  $a3, $s0, 0x8
/* 0EF8 */ jalr   $t9
/* 0EFC */ nop
/* 0F00 */ b      .L1198
/* 0F04 */ lw     $gp, 0x30($sp)
/* 0F08 */ mtc1   $at, $f10
.LF0C:
/* 0F0C */ nop
/* 0F10 */ c.lt.s $f0, $f10
/* 0F14 */ nop
/* 0F18 */ bc1fl  .L119C
/* 0F1C */ lw     $ra, 0x34($sp)
/* 0F20 */ lwc1   $f0, 0x10($s1)
/* 0F24 */ lwc1   $f16, 0x3C($sp)
/* 0F28 */ c.eq.s $f14, $f0
/* 0F2C */ nop
/* 0F30 */ bc1fl  .LF8C
/* 0F34 */ add.s  $f18, $f14, $f16
/* 0F38 */ lw     $t6, 0x8($s0)
/* 0F3C */ addiu  $t5, $zero, 0x4
/* 0F40 */ sh     $t5, 0xE($s0)
/* 0F44 */ bnel   $t6, $zero, .L119C
/* 0F48 */ lw     $ra, 0x34($sp)
/* 0F4C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0F50 */ sw     $zero, 0x10($sp)
/* 0F54 */ sw     $zero, 0x14($sp)
/* 0F58 */ lw     $t7, 0x0($t7)
/* 0F5C */ sw     $zero, 0x18($sp)
/* 0F60 */ or     $a0, $s1, $zero
/* 0F64 */ lw     $t8, 0x0($t7)
/* 0F68 */ addiu  $a1, $zero, 0x6EC
/* 0F6C */ addiu  $a2, $zero, 0x43
/* 0F70 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0F74 */ addiu  $a3, $s0, 0x8
/* 0F78 */ jalr   $t9
/* 0F7C */ nop
/* 0F80 */ b      .L1198
/* 0F84 */ lw     $gp, 0x30($sp)
/* 0F88 */ add.s  $f18, $f14, $f16
.LF8C:
/* 0F8C */ c.eq.s $f18, $f0
/* 0F90 */ nop
/* 0F94 */ bc1fl  .L119C
/* 0F98 */ lw     $ra, 0x34($sp)
/* 0F9C */ lw     $t1, 0x8($s0)
/* 0FA0 */ addiu  $t0, $zero, 0x3
/* 0FA4 */ sh     $t0, 0xE($s0)
/* 0FA8 */ bnel   $t1, $zero, .L119C
/* 0FAC */ lw     $ra, 0x34($sp)
/* 0FB0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0FB4 */ sw     $zero, 0x10($sp)
/* 0FB8 */ sw     $zero, 0x14($sp)
/* 0FBC */ lw     $t2, 0x0($t2)
/* 0FC0 */ sw     $zero, 0x18($sp)
/* 0FC4 */ or     $a0, $s1, $zero
/* 0FC8 */ lw     $t3, 0x0($t2)
/* 0FCC */ addiu  $a1, $zero, 0x6EC
/* 0FD0 */ addiu  $a2, $zero, 0x43
/* 0FD4 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0FD8 */ addiu  $a3, $s0, 0x8
/* 0FDC */ jalr   $t9
/* 0FE0 */ nop
/* 0FE4 */ b      .L1198
/* 0FE8 */ lw     $gp, 0x30($sp)
.LFEC:
/* 0FEC */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0FF0 */ or     $a0, $zero, $zero
/* 0FF4 */ or     $a1, $s1, $zero
/* 0FF8 */ lw     $t4, 0x0($t4)
/* 0FFC */ addiu  $a2, $zero, -0x1
/* 1000 */ lw     $t5, 0x0($t4)
/* 1004 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 1008 */ jalr   $t9
/* 100C */ nop
/* 1010 */ lw     $a0, 0x8($s0)
/* 1014 */ lw     $gp, 0x30($sp)
/* 1018 */ addiu  $t6, $zero, 0x4
/* 101C */ addiu  $t7, $zero, 0x2
/* 1020 */ addiu  $t8, $zero, 0x64
/* 1024 */ sh     $t6, 0xC($s0)
/* 1028 */ sh     $t7, 0xE($s0)
/* 102C */ beqz   $a0, .L1198
/* 1030 */ sh     $t8, 0x14($s0)
/* 1034 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1038 */ lw     $t0, 0x0($t0)
/* 103C */ lw     $t1, 0x0($t0)
/* 1040 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 1044 */ jalr   $t9
/* 1048 */ nop
/* 104C */ lw     $gp, 0x30($sp)
/* 1050 */ b      .L1198
/* 1054 */ sw     $zero, 0x8($s0)
.L1058:
/* 1058 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 105C */ addiu  $a0, $zero, 0x1
/* 1060 */ or     $a1, $s1, $zero
/* 1064 */ lw     $t2, 0x0($t2)
/* 1068 */ addiu  $a2, $zero, -0x1
/* 106C */ lw     $t3, 0x0($t2)
/* 1070 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 1074 */ jalr   $t9
/* 1078 */ nop
/* 107C */ lw     $a0, 0x8($s0)
/* 1080 */ lw     $gp, 0x30($sp)
/* 1084 */ addiu  $t4, $zero, 0x3
/* 1088 */ addiu  $t5, $zero, 0x2
/* 108C */ addiu  $t6, $zero, 0x64
/* 1090 */ sh     $t4, 0xC($s0)
/* 1094 */ sh     $t5, 0xE($s0)
/* 1098 */ beqz   $a0, .L1198
/* 109C */ sh     $t6, 0x14($s0)
/* 10A0 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 10A4 */ lw     $t7, 0x0($t7)
/* 10A8 */ lw     $t8, 0x0($t7)
/* 10AC */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 10B0 */ jalr   $t9
/* 10B4 */ nop
/* 10B8 */ lw     $gp, 0x30($sp)
/* 10BC */ b      .L1198
/* 10C0 */ sw     $zero, 0x8($s0)
.L10C4:
/* 10C4 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 10C8 */ addiu  $a0, $zero, 0x2
/* 10CC */ or     $a1, $s1, $zero
/* 10D0 */ lw     $t0, 0x0($t0)
/* 10D4 */ addiu  $a2, $zero, -0x1
/* 10D8 */ lw     $t1, 0x0($t0)
/* 10DC */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 10E0 */ jalr   $t9
/* 10E4 */ nop
/* 10E8 */ lw     $a0, 0x8($s0)
/* 10EC */ lw     $gp, 0x30($sp)
/* 10F0 */ addiu  $t2, $zero, 0x6
/* 10F4 */ addiu  $t3, $zero, 0x2
/* 10F8 */ addiu  $t4, $zero, 0x64
/* 10FC */ sh     $t2, 0xC($s0)
/* 1100 */ sh     $t3, 0xE($s0)
/* 1104 */ beqz   $a0, .L1198
/* 1108 */ sh     $t4, 0x14($s0)
/* 110C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 1110 */ lw     $t5, 0x0($t5)
/* 1114 */ lw     $t6, 0x0($t5)
/* 1118 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 111C */ jalr   $t9
/* 1120 */ nop
/* 1124 */ lw     $gp, 0x30($sp)
/* 1128 */ b      .L1198
/* 112C */ sw     $zero, 0x8($s0)
.L1130:
/* 1130 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 1134 */ addiu  $a0, $zero, 0x3
/* 1138 */ or     $a1, $s1, $zero
/* 113C */ lw     $t7, 0x0($t7)
/* 1140 */ addiu  $a2, $zero, -0x1
/* 1144 */ lw     $t8, 0x0($t7)
/* 1148 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 114C */ jalr   $t9
/* 1150 */ nop
/* 1154 */ lw     $a0, 0x8($s0)
/* 1158 */ lw     $gp, 0x30($sp)
/* 115C */ addiu  $t0, $zero, 0x5
/* 1160 */ addiu  $t1, $zero, 0x2
/* 1164 */ addiu  $t2, $zero, 0x64
/* 1168 */ sh     $t0, 0xC($s0)
/* 116C */ sh     $t1, 0xE($s0)
/* 1170 */ beqz   $a0, .L1198
/* 1174 */ sh     $t2, 0x14($s0)
/* 1178 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 117C */ lw     $t3, 0x0($t3)
/* 1180 */ lw     $t4, 0x0($t3)
/* 1184 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 1188 */ jalr   $t9
/* 118C */ nop
/* 1190 */ lw     $gp, 0x30($sp)
/* 1194 */ sw     $zero, 0x8($s0)
.L1198:
/* 1198 */ lw     $ra, 0x34($sp)
.L119C:
/* 119C */ lw     $s0, 0x28($sp)
/* 11A0 */ lw     $s1, 0x2C($sp)
/* 11A4 */ jr     $ra
/* 11A8 */ addiu  $sp, $sp, 0x50

# VFPLift2 and 3: needs its own bit, then rides 370 or 310 up or down where the player is
glabel VFP_stepstone_controlLift2
/* 11AC */ lui    $gp, 0x0
/* 11B0 */ ori    $gp, $gp, 0x0
/* 11B4 */ nop
/* 11B8 */ addiu  $sp, $sp, -0x48
/* 11BC */ sw     $ra, 0x2C($sp)
/* 11C0 */ sw     $gp, 0x28($sp)
/* 11C4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 11C8 */ lw     $a3, 0x4C($a0)
/* 11CC */ lw     $v1, 0xB8($a0)
/* 11D0 */ sw     $a0, 0x48($sp)
/* 11D4 */ sw     $a3, 0x44($sp)
/* 11D8 */ jalr   $t9
/* 11DC */ sw     $v1, 0x40($sp)
/* 11E0 */ lw     $t0, 0x48($sp)
/* 11E4 */ mtc1   $zero, $f16
/* 11E8 */ addiu  $at, $zero, 0x53F
/* 11EC */ lh     $a0, 0x46($t0)
/* 11F0 */ lw     $gp, 0x28($sp)
/* 11F4 */ lw     $v1, 0x40($sp)
/* 11F8 */ lw     $a3, 0x44($sp)
/* 11FC */ bne    $a0, $at, .L1214
/* 1200 */ or     $a2, $v0, $zero
/* 1204 */ lui    $at, 0x439B
/* 1208 */ mtc1   $at, $f16
/* 120C */ b      .L1228
/* 1210 */ nop
.L1214:
/* 1214 */ addiu  $at, $zero, 0x3BF
/* 1218 */ bne    $a0, $at, .L1228
/* 121C */ lui    $at, 0x43B9
/* 1220 */ mtc1   $at, $f16
/* 1224 */ nop
.L1228:
/* 1228 */ beqz   $v0, .L171C
/* 122C */ addiu  $a0, $t0, 0x18
/* 1230 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 1234 */ addiu  $a1, $a2, 0x18
/* 1238 */ sw     $v1, 0x40($sp)
/* 123C */ sw     $a2, 0x3C($sp)
/* 1240 */ sw     $a3, 0x44($sp)
/* 1244 */ jalr   $t9
/* 1248 */ swc1   $f16, 0x34($sp)
/* 124C */ lw     $v1, 0x40($sp)
/* 1250 */ lw     $gp, 0x28($sp)
/* 1254 */ lw     $a0, 0x48($sp)
/* 1258 */ lhu    $t6, 0xE($v1)
/* 125C */ lw     $a2, 0x3C($sp)
/* 1260 */ lw     $a3, 0x44($sp)
/* 1264 */ sltiu  $at, $t6, 0x7
/* 1268 */ beqz   $at, .L171C
/* 126C */ lwc1   $f16, 0x34($sp)
/* 1270 */ lw     $at, GOT_ro($gp)
/* 1274 */ sll    $t6, $t6, 2
/* 1278 */ addu   $at, $at, $t6
/* 127C */ lw     $t6, %lo(jtbl_40)($at)
/* 1280 */ addu   $t6, $t6, $gp
/* 1284 */ jr     $t6
/* 1288 */ nop
.L128C:
/* 128C */ lui    $at, 0x4366
/* 1290 */ mtc1   $at, $f4
/* 1294 */ addiu  $t7, $zero, 0x1
/* 1298 */ c.lt.s $f0, $f4
/* 129C */ nop
/* 12A0 */ bc1fl  .L1720
/* 12A4 */ lw     $ra, 0x2C($sp)
/* 12A8 */ b      .L171C
/* 12AC */ sh     $t7, 0xE($v1)
.L12B0:
/* 12B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 12B4 */ lh     $a0, 0x10($v1)
/* 12B8 */ sw     $v1, 0x40($sp)
/* 12BC */ jalr   $t9
/* 12C0 */ nop
/* 12C4 */ lw     $gp, 0x28($sp)
/* 12C8 */ beqz   $v0, .L171C
/* 12CC */ lw     $v1, 0x40($sp)
/* 12D0 */ addiu  $t8, $zero, 0x2
/* 12D4 */ addiu  $t9, $zero, 0x64
/* 12D8 */ sh     $t8, 0xE($v1)
/* 12DC */ b      .L171C
/* 12E0 */ sh     $t9, 0x14($v1)
.L12E4:
/* 12E4 */ lh     $v0, 0x14($v1)
/* 12E8 */ lui    $at, 0x42C8
/* 12EC */ beql   $v0, $zero, .L136C
/* 12F0 */ lwc1   $f14, 0xC($a3)
/* 12F4 */ lw     $at, GOT_D_8008C958($gp)
/* 12F8 */ lwc1   $f6, 0x0($at)
/* 12FC */ trunc.w.s $f8, $f6
/* 1300 */ mfc1   $t4, $f8
/* 1304 */ nop
/* 1308 */ subu   $t5, $v0, $t4
/* 130C */ sh     $t5, 0x14($v1)
/* 1310 */ lh     $t6, 0x14($v1)
/* 1314 */ bgtzl  $t6, .L1720
/* 1318 */ lw     $ra, 0x2C($sp)
/* 131C */ lh     $v0, 0xC($v1)
/* 1320 */ addiu  $at, $zero, 0x4
/* 1324 */ sh     $zero, 0x14($v1)
/* 1328 */ beq    $v0, $at, .L1338
/* 132C */ addiu  $at, $zero, 0x6
/* 1330 */ bnel   $v0, $at, .L134C
/* 1334 */ addiu  $at, $zero, 0x3
.L1338:
/* 1338 */ lwc1   $f10, 0xC($a3)
/* 133C */ add.s  $f18, $f10, $f16
/* 1340 */ swc1   $f18, 0x10($a0)
/* 1344 */ lh     $v0, 0xC($v1)
/* 1348 */ addiu  $at, $zero, 0x3
.L134C:
/* 134C */ beq    $v0, $at, .L135C
/* 1350 */ addiu  $at, $zero, 0x5
/* 1354 */ bnel   $v0, $at, .L1720
/* 1358 */ lw     $ra, 0x2C($sp)
.L135C:
/* 135C */ lwc1   $f4, 0xC($a3)
/* 1360 */ b      .L171C
/* 1364 */ swc1   $f4, 0x10($a0)
/* 1368 */ lwc1   $f14, 0xC($a3)
.L136C:
/* 136C */ mtc1   $at, $f6
/* 1370 */ lwc1   $f12, 0x10($a2)
/* 1374 */ add.s  $f2, $f14, $f6
/* 1378 */ c.le.s $f12, $f2
/* 137C */ nop
/* 1380 */ bc1fl  .L13EC
/* 1384 */ c.lt.s $f2, $f12
/* 1388 */ lwc1   $f8, 0x10($a0)
/* 138C */ c.lt.s $f2, $f8
/* 1390 */ nop
/* 1394 */ bc1fl  .L13EC
/* 1398 */ c.lt.s $f2, $f12
/* 139C */ lw     $t8, 0x8($v1)
/* 13A0 */ addiu  $t7, $zero, 0x5
/* 13A4 */ sh     $t7, 0xE($v1)
/* 13A8 */ bnel   $t8, $zero, .L1720
/* 13AC */ lw     $ra, 0x2C($sp)
/* 13B0 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 13B4 */ sw     $zero, 0x10($sp)
/* 13B8 */ sw     $zero, 0x14($sp)
/* 13BC */ lw     $t9, 0x0($t9)
/* 13C0 */ sw     $zero, 0x18($sp)
/* 13C4 */ addiu  $a1, $zero, 0x6EC
/* 13C8 */ lw     $t1, 0x0($t9)
/* 13CC */ addiu  $a2, $zero, 0x43
/* 13D0 */ addiu  $a3, $v1, 0x8
/* 13D4 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 13D8 */ jalr   $t9
/* 13DC */ nop
/* 13E0 */ b      .L171C
/* 13E4 */ lw     $gp, 0x28($sp)
/* 13E8 */ c.lt.s $f2, $f12
.L13EC:
/* 13EC */ lui    $at, 0x4248
/* 13F0 */ bc1fl  .L145C
/* 13F4 */ mtc1   $at, $f18
/* 13F8 */ lwc1   $f10, 0x10($a0)
/* 13FC */ c.lt.s $f10, $f2
/* 1400 */ nop
/* 1404 */ bc1fl  .L145C
/* 1408 */ mtc1   $at, $f18
/* 140C */ lw     $t3, 0x8($v1)
/* 1410 */ addiu  $t2, $zero, 0x6
/* 1414 */ sh     $t2, 0xE($v1)
/* 1418 */ bnel   $t3, $zero, .L1720
/* 141C */ lw     $ra, 0x2C($sp)
/* 1420 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 1424 */ sw     $zero, 0x10($sp)
/* 1428 */ sw     $zero, 0x14($sp)
/* 142C */ lw     $t4, 0x0($t4)
/* 1430 */ sw     $zero, 0x18($sp)
/* 1434 */ addiu  $a1, $zero, 0x6EC
/* 1438 */ lw     $t5, 0x0($t4)
/* 143C */ addiu  $a2, $zero, 0x43
/* 1440 */ addiu  $a3, $v1, 0x8
/* 1444 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1448 */ jalr   $t9
/* 144C */ nop
/* 1450 */ b      .L171C
/* 1454 */ lw     $gp, 0x28($sp)
/* 1458 */ mtc1   $at, $f18
.L145C:
/* 145C */ nop
/* 1460 */ c.lt.s $f0, $f18
/* 1464 */ nop
/* 1468 */ bc1fl  .L1720
/* 146C */ lw     $ra, 0x2C($sp)
/* 1470 */ lwc1   $f0, 0x10($a0)
/* 1474 */ c.eq.s $f14, $f0
/* 1478 */ nop
/* 147C */ bc1fl  .L14D4
/* 1480 */ add.s  $f4, $f14, $f16
/* 1484 */ lw     $t7, 0x8($v1)
/* 1488 */ addiu  $t6, $zero, 0x4
/* 148C */ sh     $t6, 0xE($v1)
/* 1490 */ bnel   $t7, $zero, .L1720
/* 1494 */ lw     $ra, 0x2C($sp)
/* 1498 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 149C */ sw     $zero, 0x10($sp)
/* 14A0 */ sw     $zero, 0x14($sp)
/* 14A4 */ lw     $t8, 0x0($t8)
/* 14A8 */ sw     $zero, 0x18($sp)
/* 14AC */ addiu  $a1, $zero, 0x6EC
/* 14B0 */ lw     $t1, 0x0($t8)
/* 14B4 */ addiu  $a2, $zero, 0x43
/* 14B8 */ addiu  $a3, $v1, 0x8
/* 14BC */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 14C0 */ jalr   $t9
/* 14C4 */ nop
/* 14C8 */ b      .L171C
/* 14CC */ lw     $gp, 0x28($sp)
/* 14D0 */ add.s  $f4, $f14, $f16
.L14D4:
/* 14D4 */ c.eq.s $f4, $f0
/* 14D8 */ nop
/* 14DC */ bc1fl  .L1720
/* 14E0 */ lw     $ra, 0x2C($sp)
/* 14E4 */ lw     $t3, 0x8($v1)
/* 14E8 */ addiu  $t2, $zero, 0x3
/* 14EC */ sh     $t2, 0xE($v1)
/* 14F0 */ bnel   $t3, $zero, .L1720
/* 14F4 */ lw     $ra, 0x2C($sp)
/* 14F8 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 14FC */ sw     $zero, 0x10($sp)
/* 1500 */ sw     $zero, 0x14($sp)
/* 1504 */ lw     $t4, 0x0($t4)
/* 1508 */ sw     $zero, 0x18($sp)
/* 150C */ addiu  $a1, $zero, 0x6EC
/* 1510 */ lw     $t5, 0x0($t4)
/* 1514 */ addiu  $a2, $zero, 0x43
/* 1518 */ addiu  $a3, $v1, 0x8
/* 151C */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1520 */ jalr   $t9
/* 1524 */ nop
/* 1528 */ b      .L171C
/* 152C */ lw     $gp, 0x28($sp)
.L1530:
/* 1530 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 1534 */ sw     $v1, 0x40($sp)
/* 1538 */ or     $a0, $zero, $zero
/* 153C */ lw     $t6, 0x0($t6)
/* 1540 */ lw     $a1, 0x48($sp)
/* 1544 */ addiu  $a2, $zero, -0x1
/* 1548 */ lw     $t7, 0x0($t6)
/* 154C */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 1550 */ jalr   $t9
/* 1554 */ nop
/* 1558 */ lw     $v1, 0x40($sp)
/* 155C */ lw     $gp, 0x28($sp)
/* 1560 */ addiu  $t8, $zero, 0x4
/* 1564 */ lw     $a0, 0x8($v1)
/* 1568 */ addiu  $t1, $zero, 0x2
/* 156C */ addiu  $t2, $zero, 0x64
/* 1570 */ sh     $t8, 0xC($v1)
/* 1574 */ sh     $t1, 0xE($v1)
/* 1578 */ beqz   $a0, .L171C
/* 157C */ sh     $t2, 0x14($v1)
/* 1580 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1584 */ sw     $v1, 0x40($sp)
/* 1588 */ lw     $t3, 0x0($t3)
/* 158C */ lw     $t4, 0x0($t3)
/* 1590 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 1594 */ jalr   $t9
/* 1598 */ nop
/* 159C */ lw     $v1, 0x40($sp)
/* 15A0 */ lw     $gp, 0x28($sp)
/* 15A4 */ b      .L171C
/* 15A8 */ sw     $zero, 0x8($v1)
.L15AC:
/* 15AC */ lw     $t5, GOT_gDLL_animseq($gp)
/* 15B0 */ sw     $v1, 0x40($sp)
/* 15B4 */ addiu  $a0, $zero, 0x1
/* 15B8 */ lw     $t5, 0x0($t5)
/* 15BC */ lw     $a1, 0x48($sp)
/* 15C0 */ addiu  $a2, $zero, -0x1
/* 15C4 */ lw     $t6, 0x0($t5)
/* 15C8 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 15CC */ jalr   $t9
/* 15D0 */ nop
/* 15D4 */ lw     $v1, 0x40($sp)
/* 15D8 */ lw     $gp, 0x28($sp)
/* 15DC */ addiu  $t7, $zero, 0x3
/* 15E0 */ lw     $a0, 0x8($v1)
/* 15E4 */ addiu  $t8, $zero, 0x2
/* 15E8 */ addiu  $t1, $zero, 0x64
/* 15EC */ sh     $t7, 0xC($v1)
/* 15F0 */ sh     $t8, 0xE($v1)
/* 15F4 */ beqz   $a0, .L171C
/* 15F8 */ sh     $t1, 0x14($v1)
/* 15FC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1600 */ sw     $v1, 0x40($sp)
/* 1604 */ lw     $t2, 0x0($t2)
/* 1608 */ lw     $t3, 0x0($t2)
/* 160C */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 1610 */ jalr   $t9
/* 1614 */ nop
/* 1618 */ lw     $v1, 0x40($sp)
/* 161C */ lw     $gp, 0x28($sp)
/* 1620 */ b      .L171C
/* 1624 */ sw     $zero, 0x8($v1)
.L1628:
/* 1628 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 162C */ sw     $v1, 0x40($sp)
/* 1630 */ addiu  $a0, $zero, 0x2
/* 1634 */ lw     $t4, 0x0($t4)
/* 1638 */ lw     $a1, 0x48($sp)
/* 163C */ addiu  $a2, $zero, -0x1
/* 1640 */ lw     $t5, 0x0($t4)
/* 1644 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 1648 */ jalr   $t9
/* 164C */ nop
/* 1650 */ lw     $v1, 0x40($sp)
/* 1654 */ lw     $gp, 0x28($sp)
/* 1658 */ addiu  $t6, $zero, 0x6
/* 165C */ lw     $a0, 0x8($v1)
/* 1660 */ addiu  $t7, $zero, 0x2
/* 1664 */ addiu  $t8, $zero, 0x64
/* 1668 */ sh     $t6, 0xC($v1)
/* 166C */ sh     $t7, 0xE($v1)
/* 1670 */ beqz   $a0, .L171C
/* 1674 */ sh     $t8, 0x14($v1)
/* 1678 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 167C */ sw     $v1, 0x40($sp)
/* 1680 */ lw     $t1, 0x0($t1)
/* 1684 */ lw     $t2, 0x0($t1)
/* 1688 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 168C */ jalr   $t9
/* 1690 */ nop
/* 1694 */ lw     $v1, 0x40($sp)
/* 1698 */ lw     $gp, 0x28($sp)
/* 169C */ b      .L171C
/* 16A0 */ sw     $zero, 0x8($v1)
.L16A4:
/* 16A4 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 16A8 */ sw     $v1, 0x40($sp)
/* 16AC */ addiu  $a0, $zero, 0x3
/* 16B0 */ lw     $t3, 0x0($t3)
/* 16B4 */ lw     $a1, 0x48($sp)
/* 16B8 */ addiu  $a2, $zero, -0x1
/* 16BC */ lw     $t4, 0x0($t3)
/* 16C0 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 16C4 */ jalr   $t9
/* 16C8 */ nop
/* 16CC */ lw     $v1, 0x40($sp)
/* 16D0 */ lw     $gp, 0x28($sp)
/* 16D4 */ addiu  $t5, $zero, 0x5
/* 16D8 */ lw     $a0, 0x8($v1)
/* 16DC */ addiu  $t6, $zero, 0x2
/* 16E0 */ addiu  $t7, $zero, 0x64
/* 16E4 */ sh     $t5, 0xC($v1)
/* 16E8 */ sh     $t6, 0xE($v1)
/* 16EC */ beqz   $a0, .L171C
/* 16F0 */ sh     $t7, 0x14($v1)
/* 16F4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 16F8 */ sw     $v1, 0x40($sp)
/* 16FC */ lw     $t8, 0x0($t8)
/* 1700 */ lw     $t1, 0x0($t8)
/* 1704 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 1708 */ jalr   $t9
/* 170C */ nop
/* 1710 */ lw     $v1, 0x40($sp)
/* 1714 */ lw     $gp, 0x28($sp)
/* 1718 */ sw     $zero, 0x8($v1)
.L171C:
/* 171C */ lw     $ra, 0x2C($sp)
.L1720:
/* 1720 */ addiu  $sp, $sp, 0x48
/* 1724 */ jr     $ra
/* 1728 */ nop

# for the object 0x3C7 (VFP_stepstone): starts sequence 0 when the player is near, height limited
glabel VFP_stepstone_controlObject3C7
/* 172C */ lui    $gp, 0x0
/* 1730 */ ori    $gp, $gp, 0x0
/* 1734 */ nop
/* 1738 */ addiu  $sp, $sp, -0x30
/* 173C */ sw     $s0, 0x14($sp)
/* 1740 */ or     $s0, $a0, $zero
/* 1744 */ sw     $ra, 0x1C($sp)
/* 1748 */ sw     $gp, 0x18($sp)
/* 174C */ lw     $t9, GOT_objGetPlayer($gp)
/* 1750 */ lw     $t6, 0xB8($s0)
/* 1754 */ jalr   $t9
/* 1758 */ sw     $t6, 0x2C($sp)
/* 175C */ beqz   $v0, .L1820
/* 1760 */ lw     $gp, 0x18($sp)
/* 1764 */ lw     $t9, GOT_vec3fDistance($gp)
/* 1768 */ addiu  $a0, $s0, 0x18
/* 176C */ addiu  $a1, $v0, 0x18
/* 1770 */ jalr   $t9
/* 1774 */ nop
/* 1778 */ lw     $v0, 0x2C($sp)
/* 177C */ lw     $gp, 0x18($sp)
/* 1780 */ lwc1   $f4, 0x0($v0)
/* 1784 */ c.lt.s $f0, $f4
/* 1788 */ nop
/* 178C */ bc1fl  .L17D8
/* 1790 */ lw     $t0, 0x4C($s0)
/* 1794 */ lw     $t9, GOT_bitTableGet($gp)
/* 1798 */ lh     $a0, 0x12($v0)
/* 179C */ jalr   $t9
/* 17A0 */ nop
/* 17A4 */ bnez   $v0, .L17D4
/* 17A8 */ lw     $gp, 0x18($sp)
/* 17AC */ lw     $t7, GOT_gDLL_animseq($gp)
/* 17B0 */ or     $a0, $zero, $zero
/* 17B4 */ or     $a1, $s0, $zero
/* 17B8 */ lw     $t7, 0x0($t7)
/* 17BC */ addiu  $a2, $zero, -0x1
/* 17C0 */ lw     $t8, 0x0($t7)
/* 17C4 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 17C8 */ jalr   $t9
/* 17CC */ nop
/* 17D0 */ lw     $gp, 0x18($sp)
.L17D4:
/* 17D4 */ lw     $t0, 0x4C($s0)
.L17D8:
/* 17D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 17DC */ lw     $v0, 0x2C($sp)
/* 17E0 */ sw     $t0, 0x24($sp)
/* 17E4 */ jalr   $t9
/* 17E8 */ lh     $a0, 0x10($v0)
/* 17EC */ beqz   $v0, .L1820
/* 17F0 */ lw     $gp, 0x18($sp)
/* 17F4 */ lw     $t1, 0x24($sp)
/* 17F8 */ lui    $at, 0x43B9
/* 17FC */ mtc1   $at, $f8
/* 1800 */ lwc1   $f6, 0xC($t1)
/* 1804 */ lwc1   $f10, 0x10($s0)
/* 1808 */ sub.s  $f0, $f6, $f8
/* 180C */ c.le.s $f10, $f0
/* 1810 */ nop
/* 1814 */ bc1fl  .L1824
/* 1818 */ lw     $ra, 0x1C($sp)
/* 181C */ swc1   $f0, 0x10($s0)
.L1820:
/* 1820 */ lw     $ra, 0x1C($sp)
.L1824:
/* 1824 */ lw     $s0, 0x14($sp)
/* 1828 */ addiu  $sp, $sp, 0x30
/* 182C */ jr     $ra
/* 1830 */ nop

# same code as animseqReturnZeroExport15
glabel VFP_stepstone_emptySeqCallback
/* 1834 */ sw     $a0, 0x0($sp)
/* 1838 */ sw     $a1, 0x4($sp)
/* 183C */ sw     $a2, 0x8($sp)
/* 1840 */ sw     $a3, 0xC($sp)
/* 1844 */ or     $v0, $zero, $zero
/* 1848 */ jr     $ra
/* 184C */ nop

dll_rodata
ro_0:
    .asciz "lift state %d\n"
    .balign 4
jtbl_10:
    .gpword .L23C
    .gpword .L3F0
    .gpword .L570
    .gpword .L758
    .gpword .L8C4
jtbl_24:
    .gpword .L1198
    .gpword .LD5C
    .gpword .LD70
    .gpword .L1058
    .gpword .LFEC
    .gpword .L1130
    .gpword .L10C4
jtbl_40:
    .gpword .L128C
    .gpword .L12B0
    .gpword .L12E4
    .gpword .L15AC
    .gpword .L1530
    .gpword .L16A4
    .gpword .L1628
    .word 0x00000000
