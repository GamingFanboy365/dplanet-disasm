# DLL 641 (id 0x81B0): DFPLift1 (objects: DFPLift1)
# text 0x940, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFPLift1_ctor
dll_dtor   DFPLift1_dtor
dll_export DFPLift1_setup  # 0
dll_export DFPLift1_control  # 1
dll_export DFPLift1_update  # 2
dll_export DFPLift1_print  # 3
dll_export DFPLift1_free  # 4
dll_export DFPLift1_getModelFlags  # 5
dll_export DFPLift1_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import bitTableGet, 0x14
got_import vec3fDistanceXZ, 0x18
got_import gDLL_amsfx, 0x1C
got_import D_8008C958, 0x20
got_import objDrawModel, 0x24
got_import gDLL_expgfx, 0x28
got_import envLightFxStart, 0x2C
dll_gp_relocs
    .word DFPLift1_setup
    .word DFPLift1_control
    .word DFPLift1_print
    .word DFPLift1_free
dll_data_relocs
dll_got_end

dll_text

glabel DFPLift1_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFPLift1_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFPLift1_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t6, GOT_text($gp)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ lw     $at, GOT_ro($gp)
/* 0034 */ addiu  $t6, $t6, %lo(DFPLift1_emptySeqCallback)
/* 0038 */ sw     $t6, 0xBC($a0)
/* 003C */ lb     $t7, 0x18($a1)
/* 0040 */ sll    $t8, $t7, 8
/* 0044 */ sh     $t8, 0x0($a0)
/* 0048 */ sh     $zero, 0x8($v0)
/* 004C */ lh     $t9, 0x20($a1)
/* 0050 */ sh     $t9, 0xA($v0)
/* 0054 */ lh     $t0, 0x1E($a1)
/* 0058 */ sh     $t0, 0xC($v0)
/* 005C */ lh     $t1, 0x1A($a1)
/* 0060 */ mtc1   $t1, $f4
/* 0064 */ nop
/* 0068 */ cvt.s.w $f6, $f4
/* 006C */ swc1   $f6, 0x0($v0)
/* 0070 */ lh     $t2, 0x1C($a1)
/* 0074 */ sb     $t2, 0x10($v0)
/* 0078 */ lwc1   $f8, 0x10($a0)
/* 007C */ lwc1   $f10, %lo(ro_0)($at)
/* 0080 */ lhu    $t3, 0xB0($a0)
/* 0084 */ sub.s  $f16, $f8, $f10
/* 0088 */ ori    $t4, $t3, 0x2000
/* 008C */ sh     $t4, 0xB0($a0)
/* 0090 */ swc1   $f16, 0x10($a0)
/* 0094 */ jr     $ra
/* 0098 */ nop

# export 1
glabel DFPLift1_control
/* 009C */ lui    $gp, 0x0
/* 00A0 */ ori    $gp, $gp, 0x0
/* 00A4 */ nop
/* 00A8 */ addiu  $sp, $sp, -0x40
/* 00AC */ sw     $s0, 0x24($sp)
/* 00B0 */ or     $s0, $a0, $zero
/* 00B4 */ sw     $ra, 0x2C($sp)
/* 00B8 */ sw     $gp, 0x28($sp)
/* 00BC */ lw     $t9, GOT_objGetPlayer($gp)
/* 00C0 */ lw     $t0, 0x4C($s0)
/* 00C4 */ lw     $v1, 0xB8($s0)
/* 00C8 */ sw     $t0, 0x3C($sp)
/* 00CC */ jalr   $t9
/* 00D0 */ sw     $v1, 0x38($sp)
/* 00D4 */ lw     $gp, 0x28($sp)
/* 00D8 */ lw     $v1, 0x38($sp)
/* 00DC */ lw     $t0, 0x3C($sp)
/* 00E0 */ beqz   $v0, .L7D8
/* 00E4 */ sw     $v0, 0x34($sp)
/* 00E8 */ lhu    $t6, 0x8($v1)
/* 00EC */ sltiu  $at, $t6, 0x5
/* 00F0 */ beql   $at, $zero, .L7DC
/* 00F4 */ lw     $ra, 0x2C($sp)
/* 00F8 */ lw     $at, GOT_ro($gp)
/* 00FC */ sll    $t6, $t6, 2
/* 0100 */ addu   $at, $at, $t6
/* 0104 */ lw     $t6, %lo(jtbl_4)($at)
/* 0108 */ addu   $t6, $t6, $gp
/* 010C */ jr     $t6
/* 0110 */ nop
.L114:
/* 0114 */ lw     $t9, GOT_bitTableGet($gp)
/* 0118 */ lh     $a0, 0xA($v1)
/* 011C */ sw     $t0, 0x3C($sp)
/* 0120 */ jalr   $t9
/* 0124 */ sw     $v1, 0x38($sp)
/* 0128 */ lw     $gp, 0x28($sp)
/* 012C */ lw     $v1, 0x38($sp)
/* 0130 */ beqz   $v0, .L27C
/* 0134 */ lw     $t0, 0x3C($sp)
/* 0138 */ lbu    $t7, 0x10($v1)
/* 013C */ addiu  $at, $zero, 0x1
/* 0140 */ addiu  $a0, $s0, 0x18
/* 0144 */ beq    $t7, $at, .L27C
/* 0148 */ lw     $a1, 0x34($sp)
/* 014C */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0150 */ addiu  $a1, $a1, 0x18
/* 0154 */ sw     $v1, 0x38($sp)
/* 0158 */ jalr   $t9
/* 015C */ sw     $t0, 0x3C($sp)
/* 0160 */ lui    $at, 0x4366
/* 0164 */ mtc1   $at, $f4
/* 0168 */ lui    $at, 0x4270
/* 016C */ lw     $gp, 0x28($sp)
/* 0170 */ c.lt.s $f0, $f4
/* 0174 */ lw     $v1, 0x38($sp)
/* 0178 */ lw     $t0, 0x3C($sp)
/* 017C */ bc1fl  .L280
/* 0180 */ lbu    $t6, 0x10($v1)
/* 0184 */ mtc1   $at, $f12
/* 0188 */ lwc1   $f6, 0xC($t0)
/* 018C */ lwc1   $f0, 0x10($s0)
/* 0190 */ add.s  $f8, $f6, $f12
/* 0194 */ c.lt.s $f0, $f8
/* 0198 */ nop
/* 019C */ bc1fl  .L7DC
/* 01A0 */ lw     $ra, 0x2C($sp)
/* 01A4 */ lw     $t8, 0x4($v1)
/* 01A8 */ bnez   $t8, .L20C
/* 01AC */ nop
/* 01B0 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 01B4 */ sw     $zero, 0x10($sp)
/* 01B8 */ sw     $zero, 0x14($sp)
/* 01BC */ lw     $t9, 0x0($t9)
/* 01C0 */ sw     $zero, 0x18($sp)
/* 01C4 */ sw     $v1, 0x38($sp)
/* 01C8 */ sw     $t0, 0x3C($sp)
/* 01CC */ lw     $t1, 0x0($t9)
/* 01D0 */ or     $a0, $s0, $zero
/* 01D4 */ addiu  $a1, $zero, 0x6EC
/* 01D8 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 01DC */ addiu  $a2, $zero, 0x75
/* 01E0 */ addiu  $a3, $v1, 0x4
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lw     $v1, 0x38($sp)
/* 01F0 */ lw     $gp, 0x28($sp)
/* 01F4 */ lw     $t0, 0x3C($sp)
/* 01F8 */ lui    $at, 0x4270
/* 01FC */ addiu  $t2, $zero, 0x1
/* 0200 */ sb     $t2, 0x11($v1)
/* 0204 */ mtc1   $at, $f12
/* 0208 */ lwc1   $f0, 0x10($s0)
.L20C:
/* 020C */ lw     $at, GOT_D_8008C958($gp)
/* 0210 */ lwc1   $f10, 0x0($at)
/* 0214 */ add.s  $f16, $f0, $f10
/* 0218 */ swc1   $f16, 0x10($s0)
/* 021C */ lwc1   $f18, 0xC($t0)
/* 0220 */ lwc1   $f4, 0x10($s0)
/* 0224 */ add.s  $f2, $f18, $f12
/* 0228 */ c.le.s $f2, $f4
/* 022C */ nop
/* 0230 */ bc1fl  .L7DC
/* 0234 */ lw     $ra, 0x2C($sp)
/* 0238 */ swc1   $f2, 0x10($s0)
/* 023C */ lw     $a0, 0x4($v1)
/* 0240 */ addiu  $t3, $zero, 0x1
/* 0244 */ sh     $t3, 0x8($v1)
/* 0248 */ beql   $a0, $zero, .L7DC
/* 024C */ lw     $ra, 0x2C($sp)
/* 0250 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0254 */ sw     $v1, 0x38($sp)
/* 0258 */ lw     $t4, 0x0($t4)
/* 025C */ lw     $t5, 0x0($t4)
/* 0260 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $v1, 0x38($sp)
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ b      .L7D8
/* 0278 */ sw     $zero, 0x4($v1)
.L27C:
/* 027C */ lbu    $t6, 0x10($v1)
.L280:
/* 0280 */ addiu  $at, $zero, 0x1
/* 0284 */ addiu  $a0, $s0, 0x18
/* 0288 */ bne    $t6, $at, .L7D8
/* 028C */ lw     $a1, 0x34($sp)
/* 0290 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0294 */ addiu  $a1, $a1, 0x18
/* 0298 */ sw     $v1, 0x38($sp)
/* 029C */ jalr   $t9
/* 02A0 */ sw     $t0, 0x3C($sp)
/* 02A4 */ lui    $at, 0x4366
/* 02A8 */ mtc1   $at, $f6
/* 02AC */ lui    $at, 0x4270
/* 02B0 */ lw     $gp, 0x28($sp)
/* 02B4 */ c.lt.s $f0, $f6
/* 02B8 */ lw     $v1, 0x38($sp)
/* 02BC */ lw     $t0, 0x3C($sp)
/* 02C0 */ bc1fl  .L7DC
/* 02C4 */ lw     $ra, 0x2C($sp)
/* 02C8 */ mtc1   $at, $f12
/* 02CC */ lwc1   $f8, 0xC($t0)
/* 02D0 */ lwc1   $f0, 0x10($s0)
/* 02D4 */ add.s  $f10, $f8, $f12
/* 02D8 */ c.lt.s $f0, $f10
/* 02DC */ nop
/* 02E0 */ bc1fl  .L7DC
/* 02E4 */ lw     $ra, 0x2C($sp)
/* 02E8 */ lw     $at, GOT_D_8008C958($gp)
/* 02EC */ addiu  $t7, $zero, 0x1
/* 02F0 */ lwc1   $f16, 0x0($at)
/* 02F4 */ add.s  $f18, $f0, $f16
/* 02F8 */ swc1   $f18, 0x10($s0)
/* 02FC */ lwc1   $f4, 0xC($t0)
/* 0300 */ lwc1   $f6, 0x10($s0)
/* 0304 */ add.s  $f2, $f4, $f12
/* 0308 */ c.le.s $f2, $f6
/* 030C */ nop
/* 0310 */ bc1fl  .L7DC
/* 0314 */ lw     $ra, 0x2C($sp)
/* 0318 */ swc1   $f2, 0x10($s0)
/* 031C */ b      .L7D8
/* 0320 */ sh     $t7, 0x8($v1)
.L324:
/* 0324 */ addiu  $t8, $zero, 0x2
/* 0328 */ addiu  $t1, $zero, 0x64
/* 032C */ sh     $t8, 0x8($v1)
/* 0330 */ b      .L7D8
/* 0334 */ sh     $t1, 0xE($v1)
.L338:
/* 0338 */ lh     $v0, 0xE($v1)
/* 033C */ addiu  $a0, $s0, 0x18
/* 0340 */ lw     $a1, 0x34($sp)
/* 0344 */ beqz   $v0, .L384
/* 0348 */ nop
/* 034C */ lw     $at, GOT_D_8008C958($gp)
/* 0350 */ lwc1   $f8, 0x0($at)
/* 0354 */ trunc.w.s $f10, $f8
/* 0358 */ mfc1   $t3, $f10
/* 035C */ nop
/* 0360 */ sll    $t4, $t3, 16
/* 0364 */ sra    $t5, $t4, 16
/* 0368 */ subu   $t9, $v0, $t5
/* 036C */ sh     $t9, 0xE($v1)
/* 0370 */ lh     $t6, 0xE($v1)
/* 0374 */ bgtzl  $t6, .L7DC
/* 0378 */ lw     $ra, 0x2C($sp)
/* 037C */ b      .L7D8
/* 0380 */ sh     $zero, 0xE($v1)
.L384:
/* 0384 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0388 */ addiu  $a1, $a1, 0x18
/* 038C */ sw     $v1, 0x38($sp)
/* 0390 */ jalr   $t9
/* 0394 */ sw     $t0, 0x3C($sp)
/* 0398 */ lui    $at, 0x4248
/* 039C */ mtc1   $at, $f16
/* 03A0 */ lui    $at, 0x4270
/* 03A4 */ lw     $gp, 0x28($sp)
/* 03A8 */ c.lt.s $f0, $f16
/* 03AC */ lw     $v1, 0x38($sp)
/* 03B0 */ lw     $t0, 0x3C($sp)
/* 03B4 */ lw     $t1, 0x34($sp)
/* 03B8 */ bc1fl  .L4C0
/* 03BC */ lwc1   $f0, 0x10($t1)
/* 03C0 */ mtc1   $at, $f12
/* 03C4 */ lwc1   $f2, 0xC($t0)
/* 03C8 */ lwc1   $f0, 0x10($s0)
/* 03CC */ add.s  $f18, $f2, $f12
/* 03D0 */ c.eq.s $f18, $f0
/* 03D4 */ nop
/* 03D8 */ bc1f   .L440
/* 03DC */ nop
/* 03E0 */ lw     $t8, 0x4($v1)
/* 03E4 */ addiu  $t7, $zero, 0x3
/* 03E8 */ sh     $t7, 0x8($v1)
/* 03EC */ bnez   $t8, .L7D8
/* 03F0 */ nop
/* 03F4 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 03F8 */ sw     $zero, 0x10($sp)
/* 03FC */ sw     $zero, 0x14($sp)
/* 0400 */ lw     $t1, 0x0($t1)
/* 0404 */ sw     $zero, 0x18($sp)
/* 0408 */ sw     $v1, 0x38($sp)
/* 040C */ lw     $t2, 0x0($t1)
/* 0410 */ or     $a0, $s0, $zero
/* 0414 */ addiu  $a1, $zero, 0x6EC
/* 0418 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 041C */ addiu  $a2, $zero, 0x6B
/* 0420 */ addiu  $a3, $v1, 0x4
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $v1, 0x38($sp)
/* 0430 */ lw     $gp, 0x28($sp)
/* 0434 */ addiu  $t3, $zero, 0x1
/* 0438 */ b      .L7D8
/* 043C */ sb     $t3, 0x11($v1)
.L440:
/* 0440 */ lw     $at, GOT_ro($gp)
/* 0444 */ lwc1   $f12, %lo(ro_18)($at)
/* 0448 */ sub.s  $f4, $f2, $f12
/* 044C */ c.eq.s $f4, $f0
/* 0450 */ nop
/* 0454 */ bc1fl  .L7DC
/* 0458 */ lw     $ra, 0x2C($sp)
/* 045C */ lw     $t5, 0x4($v1)
/* 0460 */ addiu  $t4, $zero, 0x4
/* 0464 */ sh     $t4, 0x8($v1)
/* 0468 */ bnel   $t5, $zero, .L7DC
/* 046C */ lw     $ra, 0x2C($sp)
/* 0470 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0474 */ sw     $zero, 0x10($sp)
/* 0478 */ sw     $zero, 0x14($sp)
/* 047C */ lw     $t6, 0x0($t6)
/* 0480 */ sw     $zero, 0x18($sp)
/* 0484 */ sw     $v1, 0x38($sp)
/* 0488 */ lw     $t7, 0x0($t6)
/* 048C */ or     $a0, $s0, $zero
/* 0490 */ addiu  $a1, $zero, 0x6EC
/* 0494 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0498 */ addiu  $a2, $zero, 0x43
/* 049C */ addiu  $a3, $v1, 0x4
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $v1, 0x38($sp)
/* 04AC */ lw     $gp, 0x28($sp)
/* 04B0 */ addiu  $t8, $zero, 0x1
/* 04B4 */ b      .L7D8
/* 04B8 */ sb     $t8, 0x11($v1)
/* 04BC */ lwc1   $f0, 0x10($t1)
.L4C0:
/* 04C0 */ lwc1   $f2, 0xC($t0)
/* 04C4 */ c.lt.s $f0, $f2
/* 04C8 */ nop
/* 04CC */ bc1fl  .L4F4
/* 04D0 */ c.lt.s $f2, $f0
/* 04D4 */ lbu    $t3, 0x11($v1)
/* 04D8 */ addiu  $t2, $zero, 0x3
/* 04DC */ addiu  $at, $zero, 0x1
/* 04E0 */ bne    $t3, $at, .L7D8
/* 04E4 */ sh     $t2, 0x8($v1)
/* 04E8 */ b      .L7D8
/* 04EC */ sb     $zero, 0x11($v1)
/* 04F0 */ c.lt.s $f2, $f0
.L4F4:
/* 04F4 */ nop
/* 04F8 */ bc1fl  .L7DC
/* 04FC */ lw     $ra, 0x2C($sp)
/* 0500 */ lbu    $t5, 0x11($v1)
/* 0504 */ addiu  $t4, $zero, 0x4
/* 0508 */ addiu  $at, $zero, 0x1
/* 050C */ bne    $t5, $at, .L7D8
/* 0510 */ sh     $t4, 0x8($v1)
/* 0514 */ b      .L7D8
/* 0518 */ sb     $zero, 0x11($v1)
.L51C:
/* 051C */ lw     $at, GOT_ro($gp)
/* 0520 */ lwc1   $f6, 0xC($t0)
/* 0524 */ lwc1   $f0, 0x10($s0)
/* 0528 */ lwc1   $f12, %lo(ro_1C)($at)
/* 052C */ sub.s  $f8, $f6, $f12
/* 0530 */ c.lt.s $f8, $f0
/* 0534 */ nop
/* 0538 */ bc1fl  .L608
/* 053C */ lw     $a0, 0x4($v1)
/* 0540 */ lw     $at, GOT_D_8008C958($gp)
/* 0544 */ lwc1   $f10, 0x0($at)
/* 0548 */ sub.s  $f16, $f0, $f10
/* 054C */ swc1   $f16, 0x10($s0)
/* 0550 */ lwc1   $f18, 0xC($t0)
/* 0554 */ lwc1   $f4, 0x10($s0)
/* 0558 */ sub.s  $f2, $f18, $f12
/* 055C */ c.le.s $f4, $f2
/* 0560 */ nop
/* 0564 */ bc1f   .L5B4
/* 0568 */ nop
/* 056C */ swc1   $f2, 0x10($s0)
/* 0570 */ lw     $a0, 0x4($v1)
/* 0574 */ addiu  $t6, $zero, 0x2
/* 0578 */ sh     $t6, 0x8($v1)
/* 057C */ beql   $a0, $zero, .L5B0
/* 0580 */ addiu  $t8, $zero, 0x64
/* 0584 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0588 */ sw     $v1, 0x38($sp)
/* 058C */ lw     $t7, 0x0($t7)
/* 0590 */ lw     $t9, 0x0($t7)
/* 0594 */ lw     $t9, 0x1C($t9)  # gDLL_amsfx[6]
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ lw     $v1, 0x38($sp)
/* 05A4 */ lw     $gp, 0x28($sp)
/* 05A8 */ sw     $zero, 0x4($v1)
/* 05AC */ addiu  $t8, $zero, 0x64
.L5B0:
/* 05B0 */ sh     $t8, 0xE($v1)
.L5B4:
/* 05B4 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 05B8 */ lw     $a1, 0x34($sp)
/* 05BC */ addiu  $a0, $s0, 0x18
/* 05C0 */ sw     $v1, 0x38($sp)
/* 05C4 */ jalr   $t9
/* 05C8 */ addiu  $a1, $a1, 0x18
/* 05CC */ lui    $at, 0x4248
/* 05D0 */ mtc1   $at, $f6
/* 05D4 */ lw     $gp, 0x28($sp)
/* 05D8 */ lw     $v1, 0x38($sp)
/* 05DC */ c.lt.s $f0, $f6
/* 05E0 */ nop
/* 05E4 */ bc1fl  .L7DC
/* 05E8 */ lw     $ra, 0x2C($sp)
/* 05EC */ lbu    $t1, 0x11($v1)
/* 05F0 */ addiu  $at, $zero, 0x1
/* 05F4 */ bnel   $t1, $at, .L7DC
/* 05F8 */ lw     $ra, 0x2C($sp)
/* 05FC */ b      .L7DC
/* 0600 */ lw     $ra, 0x2C($sp)
/* 0604 */ lw     $a0, 0x4($v1)
.L608:
/* 0608 */ beqz   $a0, .L638
/* 060C */ nop
/* 0610 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0614 */ sw     $v1, 0x38($sp)
/* 0618 */ lw     $t2, 0x0($t2)
/* 061C */ lw     $t3, 0x0($t2)
/* 0620 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ lw     $v1, 0x38($sp)
/* 0630 */ lw     $gp, 0x28($sp)
/* 0634 */ sw     $zero, 0x4($v1)
.L638:
/* 0638 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 063C */ lw     $a1, 0x34($sp)
/* 0640 */ addiu  $a0, $s0, 0x18
/* 0644 */ sw     $v1, 0x38($sp)
/* 0648 */ jalr   $t9
/* 064C */ addiu  $a1, $a1, 0x18
/* 0650 */ lw     $v1, 0x38($sp)
/* 0654 */ lw     $gp, 0x28($sp)
/* 0658 */ addiu  $t4, $zero, 0x2
/* 065C */ addiu  $t5, $zero, 0x64
/* 0660 */ sh     $t4, 0x8($v1)
/* 0664 */ b      .L7D8
/* 0668 */ sh     $t5, 0xE($v1)
.L66C:
/* 066C */ lui    $at, 0x4270
/* 0670 */ mtc1   $at, $f12
/* 0674 */ lwc1   $f8, 0xC($t0)
/* 0678 */ lwc1   $f0, 0x10($s0)
/* 067C */ addiu  $t3, $zero, 0x2
/* 0680 */ add.s  $f10, $f8, $f12
/* 0684 */ c.lt.s $f0, $f10
/* 0688 */ nop
/* 068C */ bc1fl  .L758
/* 0690 */ lw     $a0, 0x4($v1)
/* 0694 */ lw     $at, GOT_D_8008C958($gp)
/* 0698 */ addiu  $t6, $zero, 0x2
/* 069C */ lwc1   $f16, 0x0($at)
/* 06A0 */ add.s  $f18, $f0, $f16
/* 06A4 */ swc1   $f18, 0x10($s0)
/* 06A8 */ lwc1   $f4, 0xC($t0)
/* 06AC */ lwc1   $f6, 0x10($s0)
/* 06B0 */ add.s  $f2, $f4, $f12
/* 06B4 */ c.le.s $f2, $f6
/* 06B8 */ nop
/* 06BC */ bc1f   .L704
/* 06C0 */ nop
/* 06C4 */ swc1   $f2, 0x10($s0)
/* 06C8 */ lw     $a0, 0x4($v1)
/* 06CC */ addiu  $t7, $zero, 0x64
/* 06D0 */ sh     $t6, 0x8($v1)
/* 06D4 */ beqz   $a0, .L704
/* 06D8 */ sh     $t7, 0xE($v1)
/* 06DC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 06E0 */ sw     $v1, 0x38($sp)
/* 06E4 */ lw     $t8, 0x0($t8)
/* 06E8 */ lw     $t1, 0x0($t8)
/* 06EC */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ lw     $v1, 0x38($sp)
/* 06FC */ lw     $gp, 0x28($sp)
/* 0700 */ sw     $zero, 0x4($v1)
.L704:
/* 0704 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0708 */ lw     $a1, 0x34($sp)
/* 070C */ addiu  $a0, $s0, 0x18
/* 0710 */ sw     $v1, 0x38($sp)
/* 0714 */ jalr   $t9
/* 0718 */ addiu  $a1, $a1, 0x18
/* 071C */ lui    $at, 0x4248
/* 0720 */ mtc1   $at, $f8
/* 0724 */ lw     $gp, 0x28($sp)
/* 0728 */ lw     $v1, 0x38($sp)
/* 072C */ c.lt.s $f0, $f8
/* 0730 */ nop
/* 0734 */ bc1fl  .L7DC
/* 0738 */ lw     $ra, 0x2C($sp)
/* 073C */ lbu    $t2, 0x11($v1)
/* 0740 */ addiu  $at, $zero, 0x1
/* 0744 */ bnel   $t2, $at, .L7DC
/* 0748 */ lw     $ra, 0x2C($sp)
/* 074C */ b      .L7DC
/* 0750 */ lw     $ra, 0x2C($sp)
/* 0754 */ lw     $a0, 0x4($v1)
.L758:
/* 0758 */ addiu  $t4, $zero, 0x64
/* 075C */ sh     $t3, 0x8($v1)
/* 0760 */ beqz   $a0, .L790
/* 0764 */ sh     $t4, 0xE($v1)
/* 0768 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 076C */ sw     $v1, 0x38($sp)
/* 0770 */ lw     $t5, 0x0($t5)
/* 0774 */ lw     $t6, 0x0($t5)
/* 0778 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ lw     $v1, 0x38($sp)
/* 0788 */ lw     $gp, 0x28($sp)
/* 078C */ sw     $zero, 0x4($v1)
.L790:
/* 0790 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0794 */ lw     $a1, 0x34($sp)
/* 0798 */ addiu  $a0, $s0, 0x18
/* 079C */ sw     $v1, 0x38($sp)
/* 07A0 */ jalr   $t9
/* 07A4 */ addiu  $a1, $a1, 0x18
/* 07A8 */ lui    $at, 0x4248
/* 07AC */ mtc1   $at, $f10
/* 07B0 */ lw     $gp, 0x28($sp)
/* 07B4 */ lw     $v1, 0x38($sp)
/* 07B8 */ c.lt.s $f0, $f10
/* 07BC */ nop
/* 07C0 */ bc1fl  .L7DC
/* 07C4 */ lw     $ra, 0x2C($sp)
/* 07C8 */ lbu    $t7, 0x11($v1)
/* 07CC */ addiu  $at, $zero, 0x1
/* 07D0 */ bnel   $t7, $at, .L7DC
/* 07D4 */ lw     $ra, 0x2C($sp)
.L7D8:
/* 07D8 */ lw     $ra, 0x2C($sp)
.L7DC:
/* 07DC */ lw     $s0, 0x24($sp)
/* 07E0 */ addiu  $sp, $sp, 0x40
/* 07E4 */ jr     $ra
/* 07E8 */ nop

# export 2
glabel DFPLift1_update
/* 07EC */ sw     $a0, 0x0($sp)
/* 07F0 */ jr     $ra
/* 07F4 */ nop

# export 3
glabel DFPLift1_print
/* 07F8 */ lui    $gp, 0x0
/* 07FC */ ori    $gp, $gp, 0x0
/* 0800 */ nop
/* 0804 */ addiu  $sp, $sp, -0x28
/* 0808 */ sw     $ra, 0x24($sp)
/* 080C */ sw     $gp, 0x20($sp)
/* 0810 */ lb     $t6, 0x3F($sp)
/* 0814 */ lw     $t7, 0x38($sp)
/* 0818 */ lui    $at, 0x3F80
/* 081C */ beql   $t6, $zero, .L840
/* 0820 */ lw     $ra, 0x24($sp)
/* 0824 */ lw     $t9, GOT_objDrawModel($gp)
/* 0828 */ mtc1   $at, $f18
/* 082C */ sw     $t7, 0x10($sp)
/* 0830 */ jalr   $t9
/* 0834 */ swc1   $f18, 0x14($sp)
/* 0838 */ lw     $gp, 0x20($sp)
/* 083C */ lw     $ra, 0x24($sp)
.L840:
/* 0840 */ addiu  $sp, $sp, 0x28
/* 0844 */ jr     $ra
/* 0848 */ nop

# export 4
glabel DFPLift1_free
/* 084C */ lui    $gp, 0x0
/* 0850 */ ori    $gp, $gp, 0x0
/* 0854 */ nop
/* 0858 */ addiu  $sp, $sp, -0x30
/* 085C */ sw     $ra, 0x24($sp)
/* 0860 */ sw     $gp, 0x20($sp)
/* 0864 */ sw     $a1, 0x34($sp)
/* 0868 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 086C */ lw     $t6, 0xB8($a0)
/* 0870 */ sw     $a0, 0x30($sp)
/* 0874 */ lw     $t7, 0x0($t7)
/* 0878 */ sw     $t6, 0x2C($sp)
/* 087C */ lw     $t8, 0x0($t7)
/* 0880 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $t0, 0x2C($sp)
/* 0890 */ lw     $gp, 0x20($sp)
/* 0894 */ lw     $a0, 0x4($t0)
/* 0898 */ beqz   $a0, .L8C4
/* 089C */ nop
/* 08A0 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 08A4 */ lw     $t1, 0x0($t1)
/* 08A8 */ lw     $t2, 0x0($t1)
/* 08AC */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lw     $t3, 0x2C($sp)
/* 08BC */ lw     $gp, 0x20($sp)
/* 08C0 */ sw     $zero, 0x4($t3)
.L8C4:
/* 08C4 */ lw     $t9, GOT_envLightFxStart($gp)
/* 08C8 */ lw     $a0, 0x30($sp)
/* 08CC */ or     $a2, $zero, $zero
/* 08D0 */ or     $a3, $zero, $zero
/* 08D4 */ sw     $zero, 0x10($sp)
/* 08D8 */ sw     $zero, 0x14($sp)
/* 08DC */ jalr   $t9
/* 08E0 */ or     $a1, $a0, $zero
/* 08E4 */ lw     $gp, 0x20($sp)
/* 08E8 */ lw     $ra, 0x24($sp)
/* 08EC */ addiu  $sp, $sp, 0x30
/* 08F0 */ jr     $ra
/* 08F4 */ nop

# export 5
glabel DFPLift1_getModelFlags
/* 08F8 */ sw     $a0, 0x0($sp)
/* 08FC */ or     $v0, $zero, $zero
/* 0900 */ jr     $ra
/* 0904 */ nop

# export 6
glabel DFPLift1_getStateSize
/* 0908 */ sw     $a0, 0x0($sp)
/* 090C */ sw     $a1, 0x4($sp)
/* 0910 */ addiu  $v0, $zero, 0x14
/* 0914 */ jr     $ra
/* 0918 */ nop

# same code as Fall_Ladders_emptySeqCallback: sequence callback that does nothing
glabel DFPLift1_emptySeqCallback
/* 091C */ sw     $a0, 0x0($sp)
/* 0920 */ sw     $a1, 0x4($sp)
/* 0924 */ sw     $a2, 0x8($sp)
/* 0928 */ sw     $a3, 0xC($sp)
/* 092C */ or     $v0, $zero, $zero
/* 0930 */ jr     $ra
/* 0934 */ nop
/* 0938 */ nop
/* 093C */ nop

dll_rodata
ro_0:
    .word 0x44998000  # 1228f
jtbl_4:
    .gpword .L114
    .gpword .L324
    .gpword .L338
    .gpword .L51C
    .gpword .L66C
ro_18:
    .word 0x44998000  # 1228f
ro_1C:
    .word 0x44998000  # 1228f
