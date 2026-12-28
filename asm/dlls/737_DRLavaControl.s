# DLL 737 (id 0x8210): DRLavaControl (objects: DRLavaControl)
# text 0x860, rodata 0x40, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DRLavaControl_ctor
dll_dtor   DRLavaControl_dtor
dll_export DRLavaControl_setup  # 0
dll_export DRLavaControl_control  # 1
dll_export DRLavaControl_update  # 2
dll_export DRLavaControl_print  # 3
dll_export DRLavaControl_free  # 4
dll_export DRLavaControl_getModelFlags  # 5
dll_export DRLavaControl_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_amseq2, 0x14
got_import objGetHit, 0x18
got_import objFreeObject, 0x1C
got_import gDLL_expgfx, 0x20
got_import gDLL_amsfx, 0x24
got_import gDLL_partfx, 0x28
got_import bitTableSet, 0x2C
got_import bitTableIncrement, 0x30
got_import objGetNearestType, 0x34
got_import objNewPlacement, 0x38
got_import mathRnd, 0x3C
got_import objSetupObject, 0x40
dll_gp_relocs
    .word DRLavaControl_setup
    .word DRLavaControl_control
    .word DRLavaControl_update
    .word DRLavaControl_free
    .word DRLavaControl_takeHit
    .word DRLavaControl_updateLevel
    .word DRLavaControl_createEffect
    .word DRLavaControl_emitParticles
dll_data_relocs
dll_got_end

dll_text

glabel DRLavaControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DRLavaControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DRLavaControl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x24($sp)
/* 002C */ sw     $gp, 0x20($sp)
/* 0030 */ sw     $a0, 0x30($sp)
/* 0034 */ sw     $a2, 0x38($sp)
/* 0038 */ lw     $t6, 0x30($sp)
/* 003C */ lh     $t7, 0x1A($a1)
/* 0040 */ lw     $a3, 0xB8($t6)
/* 0044 */ sb     $t7, 0x6($a3)
/* 0048 */ lb     $t8, 0x6($a3)
/* 004C */ sb     $t8, 0x7($a3)
/* 0050 */ lw     $t9, GOT_bitTableGet($gp)
/* 0054 */ lh     $a0, 0x1E($a1)
/* 0058 */ sw     $a1, 0x34($sp)
/* 005C */ jalr   $t9
/* 0060 */ sw     $a3, 0x2C($sp)
/* 0064 */ lw     $gp, 0x20($sp)
/* 0068 */ lw     $a1, 0x34($sp)
/* 006C */ beqz   $v0, .L7C
/* 0070 */ lw     $a3, 0x2C($sp)
/* 0074 */ b      .L80
/* 0078 */ addiu  $v0, $zero, 0x1
.L7C:
/* 007C */ or     $v0, $zero, $zero
.L80:
/* 0080 */ lb     $t9, 0x8($a3)
/* 0084 */ lw     $t3, GOT_data($gp)
/* 0088 */ or     $t0, $t9, $v0
/* 008C */ sb     $t0, 0x8($a3)
/* 0090 */ lb     $t1, 0x19($a1)
/* 0094 */ lb     $t6, 0x8($a3)
/* 0098 */ addiu  $t3, $t3, %lo(data_0)
/* 009C */ sll    $t2, $t1, 1
/* 00A0 */ addu   $t4, $t2, $t3
/* 00A4 */ lh     $t5, 0x0($t4)
/* 00A8 */ andi   $t7, $t6, 0x1
/* 00AC */ beqz   $t7, .LD4
/* 00B0 */ sh     $t5, 0x4($a3)
/* 00B4 */ lw     $t9, GOT_text($gp)
/* 00B8 */ lw     $a0, 0x30($sp)
/* 00BC */ or     $a1, $a3, $zero
/* 00C0 */ addiu  $t9, $t9, %lo(DRLavaControl_updateLevel)
/* 00C4 */ jalr   $t9
/* 00C8 */ or     $a2, $zero, $zero
/* 00CC */ b      .L120
/* 00D0 */ lw     $gp, 0x20($sp)
.LD4:
/* 00D4 */ lw     $t9, GOT_text($gp)
/* 00D8 */ lw     $a0, 0x30($sp)
/* 00DC */ or     $a1, $a3, $zero
/* 00E0 */ addiu  $t9, $t9, %lo(DRLavaControl_updateLevel)
/* 00E4 */ jalr   $t9
/* 00E8 */ addiu  $a2, $zero, 0x3
/* 00EC */ lw     $gp, 0x20($sp)
/* 00F0 */ sw     $zero, 0x10($sp)
/* 00F4 */ lw     $a0, 0x30($sp)
/* 00F8 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 00FC */ addiu  $a1, $zero, 0x102
/* 0100 */ or     $a2, $zero, $zero
/* 0104 */ lw     $t8, 0x0($t8)
/* 0108 */ or     $a3, $zero, $zero
/* 010C */ lw     $t9, 0x0($t8)
/* 0110 */ lw     $t9, 0x4($t9)  # gDLL_amseq2[0]
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lw     $gp, 0x20($sp)
.L120:
/* 0120 */ lw     $ra, 0x24($sp)
/* 0124 */ addiu  $sp, $sp, 0x30
/* 0128 */ jr     $ra
/* 012C */ nop

# export 1
glabel DRLavaControl_control
/* 0130 */ lui    $gp, 0x0
/* 0134 */ ori    $gp, $gp, 0x0
/* 0138 */ nop
/* 013C */ addiu  $sp, $sp, -0x20
/* 0140 */ sw     $ra, 0x1C($sp)
/* 0144 */ sw     $gp, 0x18($sp)
/* 0148 */ lw     $t9, GOT_text($gp)
/* 014C */ lw     $v0, 0xB8($a0)
/* 0150 */ addiu  $t9, $t9, %lo(DRLavaControl_emitParticles)
/* 0154 */ jalr   $t9
/* 0158 */ lb     $a1, 0x9($v0)
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ lw     $ra, 0x1C($sp)
/* 0164 */ addiu  $sp, $sp, 0x20
/* 0168 */ jr     $ra
/* 016C */ nop

# export 2
glabel DRLavaControl_update
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ addiu  $sp, $sp, -0x20
/* 0180 */ sw     $ra, 0x1C($sp)
/* 0184 */ sw     $gp, 0x18($sp)
/* 0188 */ sw     $a0, 0x20($sp)
/* 018C */ lw     $t9, GOT_objGetHit($gp)
/* 0190 */ lw     $a0, 0x20($sp)
/* 0194 */ or     $a1, $zero, $zero
/* 0198 */ or     $a2, $zero, $zero
/* 019C */ jalr   $t9
/* 01A0 */ or     $a3, $zero, $zero
/* 01A4 */ addiu  $at, $zero, 0x19
/* 01A8 */ bne    $v0, $at, .L1C8
/* 01AC */ lw     $gp, 0x18($sp)
/* 01B0 */ lw     $t9, GOT_text($gp)
/* 01B4 */ lw     $a0, 0x20($sp)
/* 01B8 */ addiu  $t9, $t9, %lo(DRLavaControl_takeHit)
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x18($sp)
.L1C8:
/* 01C8 */ lw     $ra, 0x1C($sp)
/* 01CC */ addiu  $sp, $sp, 0x20
/* 01D0 */ jr     $ra
/* 01D4 */ nop

# export 3
glabel DRLavaControl_print
/* 01D8 */ sw     $a0, 0x0($sp)
/* 01DC */ sw     $a1, 0x4($sp)
/* 01E0 */ sw     $a2, 0x8($sp)
/* 01E4 */ sw     $a3, 0xC($sp)
/* 01E8 */ jr     $ra
/* 01EC */ nop

# export 4
glabel DRLavaControl_free
/* 01F0 */ lui    $gp, 0x0
/* 01F4 */ ori    $gp, $gp, 0x0
/* 01F8 */ nop
/* 01FC */ addiu  $sp, $sp, -0x20
/* 0200 */ sw     $ra, 0x1C($sp)
/* 0204 */ sw     $gp, 0x18($sp)
/* 0208 */ or     $a3, $a0, $zero
/* 020C */ lw     $v0, 0xB8($a3)
/* 0210 */ lw     $a2, 0x0($v0)
/* 0214 */ beqz   $a2, .L240
/* 0218 */ nop
/* 021C */ bnez   $a1, .L240
/* 0220 */ nop
/* 0224 */ lw     $t9, GOT_objFreeObject($gp)
/* 0228 */ or     $a0, $a2, $zero
/* 022C */ sw     $a3, 0x20($sp)
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x18($sp)
/* 023C */ lw     $a3, 0x20($sp)
.L240:
/* 0240 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0244 */ or     $a0, $a3, $zero
/* 0248 */ lw     $t6, 0x0($t6)
/* 024C */ lw     $t7, 0x0($t6)
/* 0250 */ lw     $t9, 0x14($t7)  # gDLL_expgfx[4]
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $gp, 0x18($sp)
/* 0260 */ lw     $ra, 0x1C($sp)
/* 0264 */ addiu  $sp, $sp, 0x20
/* 0268 */ jr     $ra
/* 026C */ nop

# export 5
glabel DRLavaControl_getModelFlags
/* 0270 */ sw     $a0, 0x0($sp)
/* 0274 */ or     $v0, $zero, $zero
/* 0278 */ jr     $ra
/* 027C */ nop

# export 6
glabel DRLavaControl_getStateSize
/* 0280 */ sw     $a0, 0x0($sp)
/* 0284 */ sw     $a1, 0x4($sp)
/* 0288 */ addiu  $v0, $zero, 0xC
/* 028C */ jr     $ra
/* 0290 */ nop

# hit 25: one strength less with particles; at 0 sets its bit and counts bit 0x789 up
glabel DRLavaControl_takeHit
/* 0294 */ lui    $gp, 0x0
/* 0298 */ ori    $gp, $gp, 0x0
/* 029C */ nop
/* 02A0 */ addiu  $sp, $sp, -0x40
/* 02A4 */ sw     $s1, 0x2C($sp)
/* 02A8 */ or     $s1, $a0, $zero
/* 02AC */ sw     $ra, 0x34($sp)
/* 02B0 */ sw     $gp, 0x30($sp)
/* 02B4 */ sw     $s0, 0x28($sp)
/* 02B8 */ lw     $s0, 0xB8($s1)
/* 02BC */ lb     $t6, 0x8($s0)
/* 02C0 */ andi   $t7, $t6, 0x1
/* 02C4 */ bnel   $t7, $zero, .L46C
/* 02C8 */ lw     $ra, 0x34($sp)
/* 02CC */ lw     $t8, 0x4C($s1)
/* 02D0 */ sw     $t8, 0x38($sp)
/* 02D4 */ lb     $v0, 0x6($s0)
/* 02D8 */ blezl  $v0, .L448
/* 02DC */ addiu  $at, $zero, 0x5
/* 02E0 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 02E4 */ sw     $zero, 0x10($sp)
/* 02E8 */ sw     $zero, 0x14($sp)
/* 02EC */ lw     $t9, 0x0($t9)
/* 02F0 */ sw     $zero, 0x18($sp)
/* 02F4 */ or     $a0, $s1, $zero
/* 02F8 */ lw     $t0, 0x0($t9)
/* 02FC */ addiu  $a1, $zero, 0x80C
/* 0300 */ addiu  $a2, $zero, 0x7F
/* 0304 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0308 */ or     $a3, $zero, $zero
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $gp, 0x30($sp)
/* 0318 */ addiu  $t1, $zero, -0x1
/* 031C */ sw     $t1, 0x10($sp)
/* 0320 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0324 */ sw     $zero, 0x14($sp)
/* 0328 */ or     $a0, $s1, $zero
/* 032C */ lw     $t2, 0x0($t2)
/* 0330 */ addiu  $a1, $zero, 0x5A
/* 0334 */ or     $a2, $zero, $zero
/* 0338 */ lw     $t3, 0x0($t2)
/* 033C */ addiu  $a3, $zero, 0x2
/* 0340 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x30($sp)
/* 0350 */ addiu  $t4, $zero, -0x1
/* 0354 */ sw     $t4, 0x10($sp)
/* 0358 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 035C */ sw     $zero, 0x14($sp)
/* 0360 */ or     $a0, $s1, $zero
/* 0364 */ lw     $t5, 0x0($t5)
/* 0368 */ addiu  $a1, $zero, 0x5B
/* 036C */ or     $a2, $zero, $zero
/* 0370 */ lw     $t6, 0x0($t5)
/* 0374 */ addiu  $a3, $zero, 0x2
/* 0378 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ lb     $t7, 0x6($s0)
/* 0388 */ lw     $gp, 0x30($sp)
/* 038C */ addiu  $t8, $t7, -0x1
/* 0390 */ sb     $t8, 0x6($s0)
/* 0394 */ lb     $v0, 0x6($s0)
/* 0398 */ bnel   $v0, $zero, .L448
/* 039C */ addiu  $at, $zero, 0x5
/* 03A0 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 03A4 */ sw     $zero, 0x10($sp)
/* 03A8 */ sw     $zero, 0x14($sp)
/* 03AC */ lw     $t0, 0x0($t0)
/* 03B0 */ sw     $zero, 0x18($sp)
/* 03B4 */ or     $a0, $s1, $zero
/* 03B8 */ lw     $t1, 0x0($t0)
/* 03BC */ addiu  $a1, $zero, 0x80B
/* 03C0 */ addiu  $a2, $zero, 0x7F
/* 03C4 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 03C8 */ or     $a3, $zero, $zero
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lb     $t2, 0x8($s0)
/* 03D8 */ lw     $gp, 0x30($sp)
/* 03DC */ addiu  $a1, $zero, 0x1
/* 03E0 */ ori    $t3, $t2, 0x1
/* 03E4 */ sb     $t3, 0x8($s0)
/* 03E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 03EC */ lw     $t4, 0x38($sp)
/* 03F0 */ jalr   $t9
/* 03F4 */ lh     $a0, 0x1E($t4)
/* 03F8 */ lw     $gp, 0x30($sp)
/* 03FC */ addiu  $a0, $zero, 0x789
/* 0400 */ lw     $t9, GOT_bitTableIncrement($gp)
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x30($sp)
/* 0410 */ sw     $zero, 0x10($sp)
/* 0414 */ or     $a0, $s1, $zero
/* 0418 */ lw     $t5, GOT_gDLL_amseq2($gp)
/* 041C */ addiu  $a1, $zero, 0x102
/* 0420 */ or     $a2, $zero, $zero
/* 0424 */ lw     $t5, 0x0($t5)
/* 0428 */ or     $a3, $zero, $zero
/* 042C */ lw     $t6, 0x0($t5)
/* 0430 */ lw     $t9, 0x4($t6)  # gDLL_amseq2[0]
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ lw     $gp, 0x30($sp)
/* 0440 */ lb     $v0, 0x6($s0)
/* 0444 */ addiu  $at, $zero, 0x5
.L448:
/* 0448 */ div    $zero, $v0, $at
/* 044C */ lw     $t9, GOT_text($gp)
/* 0450 */ mflo   $a2
/* 0454 */ or     $a0, $s1, $zero
/* 0458 */ addiu  $t9, $t9, %lo(DRLavaControl_updateLevel)
/* 045C */ jalr   $t9
/* 0460 */ or     $a1, $s0, $zero
/* 0464 */ lw     $gp, 0x30($sp)
/* 0468 */ lw     $ra, 0x34($sp)
.L46C:
/* 046C */ lw     $s0, 0x28($sp)
/* 0470 */ lw     $s1, 0x2C($sp)
/* 0474 */ jr     $ra
/* 0478 */ addiu  $sp, $sp, 0x40

# brightness of the nearest light and size of the effect by the strength left
glabel DRLavaControl_updateLevel
/* 047C */ lui    $gp, 0x0
/* 0480 */ ori    $gp, $gp, 0x0
/* 0484 */ nop
/* 0488 */ addiu  $sp, $sp, -0x38
/* 048C */ sw     $s0, 0x14($sp)
/* 0490 */ or     $s0, $a1, $zero
/* 0494 */ sw     $ra, 0x1C($sp)
/* 0498 */ sw     $gp, 0x18($sp)
/* 049C */ sw     $a0, 0x38($sp)
/* 04A0 */ sw     $a2, 0x40($sp)
/* 04A4 */ lw     $t7, GOT_data($gp)
/* 04A8 */ addiu  $t6, $sp, 0x28
/* 04AC */ addiu  $a0, $zero, 0x1D
/* 04B0 */ addiu  $t7, $t7, %lo(data_8)
/* 04B4 */ lw     $at, 0x0($t7)
/* 04B8 */ lw     $t0, 0x4($t7)
/* 04BC */ addiu  $a2, $sp, 0x34
/* 04C0 */ sw     $at, 0x0($t6)
/* 04C4 */ sw     $t0, 0x4($t6)
/* 04C8 */ lb     $v0, 0x6($s0)
/* 04CC */ lui    $at, 0x43FA
/* 04D0 */ mtc1   $at, $f16
/* 04D4 */ bnel   $v0, $zero, .L4EC
/* 04D8 */ lb     $t1, 0x7($s0)
/* 04DC */ mtc1   $zero, $f0
/* 04E0 */ b      .L500
/* 04E4 */ nop
/* 04E8 */ lb     $t1, 0x7($s0)
.L4EC:
/* 04EC */ mtc1   $v0, $f4
/* 04F0 */ mtc1   $t1, $f8
/* 04F4 */ cvt.s.w $f6, $f4
/* 04F8 */ cvt.s.w $f10, $f8
/* 04FC */ div.s  $f0, $f6, $f10
.L500:
/* 0500 */ lw     $t9, GOT_objGetNearestType($gp)
/* 0504 */ swc1   $f16, 0x34($sp)
/* 0508 */ lw     $a1, 0x38($sp)
/* 050C */ jalr   $t9
/* 0510 */ swc1   $f0, 0x30($sp)
/* 0514 */ lw     $gp, 0x18($sp)
/* 0518 */ lwc1   $f0, 0x30($sp)
/* 051C */ beqz   $v0, .L58C
/* 0520 */ or     $a0, $v0, $zero
/* 0524 */ sw     $v0, 0x24($sp)
/* 0528 */ lw     $t2, 0x68($v0)
/* 052C */ mfc1   $a1, $f0
/* 0530 */ lw     $t3, 0x0($t2)
/* 0534 */ lw     $t9, 0x20($t3)
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ lw     $a0, 0x24($sp)
/* 0544 */ lw     $gp, 0x18($sp)
/* 0548 */ addiu  $a1, $zero, 0x1
/* 054C */ lw     $t4, 0x68($a0)
/* 0550 */ lw     $t5, 0x0($t4)
/* 0554 */ lw     $t9, 0x24($t5)
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ lw     $a0, 0x24($sp)
/* 0564 */ lw     $gp, 0x18($sp)
/* 0568 */ addiu  $a1, $zero, 0xB3
/* 056C */ lw     $t8, 0x68($a0)
/* 0570 */ addiu  $a2, $zero, 0x18
/* 0574 */ addiu  $a3, $zero, 0x18
/* 0578 */ lw     $t6, 0x0($t8)
/* 057C */ lw     $t9, 0x28($t6)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x18($sp)
.L58C:
/* 058C */ lw     $v0, 0x40($sp)
/* 0590 */ lb     $t7, 0x9($s0)
/* 0594 */ beql   $v0, $t7, .L5F4
/* 0598 */ lw     $ra, 0x1C($sp)
/* 059C */ lw     $a0, 0x0($s0)
/* 05A0 */ beqz   $a0, .L5BC
/* 05A4 */ nop
/* 05A8 */ lw     $t9, GOT_objFreeObject($gp)
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ lw     $gp, 0x18($sp)
/* 05B8 */ lw     $v0, 0x40($sp)
.L5BC:
/* 05BC */ beql   $v0, $zero, .L5F0
/* 05C0 */ sb     $v0, 0x9($s0)
/* 05C4 */ lh     $t0, 0x4($s0)
/* 05C8 */ lw     $t9, GOT_text($gp)
/* 05CC */ lw     $a0, 0x38($sp)
/* 05D0 */ subu   $a1, $t0, $v0
/* 05D4 */ addiu  $t9, $t9, %lo(DRLavaControl_createEffect)
/* 05D8 */ jalr   $t9
/* 05DC */ addiu  $a1, $a1, 0x3
/* 05E0 */ lw     $gp, 0x18($sp)
/* 05E4 */ sw     $v0, 0x0($s0)
/* 05E8 */ lw     $v0, 0x40($sp)
/* 05EC */ sb     $v0, 0x9($s0)
.L5F0:
/* 05F0 */ lw     $ra, 0x1C($sp)
.L5F4:
/* 05F4 */ lw     $s0, 0x14($sp)
/* 05F8 */ addiu  $sp, $sp, 0x38
/* 05FC */ jr     $ra
/* 0600 */ nop

# creates effect object 0x263 for the level, 30 above
glabel DRLavaControl_createEffect
/* 0604 */ lui    $gp, 0x0
/* 0608 */ ori    $gp, $gp, 0x0
/* 060C */ nop
/* 0610 */ addiu  $sp, $sp, -0x30
/* 0614 */ sw     $s1, 0x24($sp)
/* 0618 */ or     $s1, $a0, $zero
/* 061C */ sw     $ra, 0x2C($sp)
/* 0620 */ sw     $gp, 0x28($sp)
/* 0624 */ sw     $s0, 0x20($sp)
/* 0628 */ sw     $a1, 0x34($sp)
/* 062C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0630 */ addiu  $a0, $zero, 0x28
/* 0634 */ addiu  $a1, $zero, 0x263
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x28($sp)
/* 0644 */ addiu  $v1, $zero, 0xFF
/* 0648 */ addiu  $t6, $zero, 0x2
/* 064C */ addiu  $t7, $zero, 0x1
/* 0650 */ sb     $t6, 0x4($v0)
/* 0654 */ sb     $t7, 0x5($v0)
/* 0658 */ sb     $v1, 0x6($v0)
/* 065C */ sb     $v1, 0x7($v0)
/* 0660 */ lwc1   $f4, 0xC($s1)
/* 0664 */ lui    $at, 0x41F0
/* 0668 */ mtc1   $at, $f8
/* 066C */ swc1   $f4, 0x8($v0)
/* 0670 */ lwc1   $f6, 0x10($s1)
/* 0674 */ addiu  $t9, $zero, -0x1
/* 0678 */ or     $s0, $v0, $zero
/* 067C */ add.s  $f10, $f6, $f8
/* 0680 */ addiu  $a0, $zero, -0x1F4
/* 0684 */ addiu  $a1, $zero, 0x1F4
/* 0688 */ swc1   $f10, 0xC($v0)
/* 068C */ lwc1   $f16, 0x14($s1)
/* 0690 */ sh     $zero, 0x20($v0)
/* 0694 */ swc1   $f16, 0x10($v0)
/* 0698 */ lw     $t8, 0x34($sp)
/* 069C */ sh     $t9, 0x22($v0)
/* 06A0 */ sh     $zero, 0x18($v0)
/* 06A4 */ sh     $t8, 0x1E($v0)
/* 06A8 */ lw     $t9, GOT_mathRnd($gp)
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ lw     $gp, 0x28($sp)
/* 06B8 */ sh     $zero, 0x1A($s0)
/* 06BC */ sh     $zero, 0x1C($s0)
/* 06C0 */ lw     $t9, GOT_mathRnd($gp)
/* 06C4 */ addiu  $a0, $zero, -0x1F4
/* 06C8 */ addiu  $a1, $zero, 0x1F4
/* 06CC */ jalr   $t9
/* 06D0 */ nop
/* 06D4 */ lw     $gp, 0x28($sp)
/* 06D8 */ addiu  $t0, $zero, 0x1
/* 06DC */ addiu  $t1, $zero, 0x32
/* 06E0 */ sb     $t0, 0x24($s0)
/* 06E4 */ sb     $t1, 0x25($s0)
/* 06E8 */ lw     $t9, GOT_objSetupObject($gp)
/* 06EC */ lw     $t2, 0x30($s1)
/* 06F0 */ lb     $a2, 0xAC($s1)
/* 06F4 */ or     $a0, $s0, $zero
/* 06F8 */ addiu  $a1, $zero, 0x5
/* 06FC */ addiu  $a3, $zero, -0x1
/* 0700 */ jalr   $t9
/* 0704 */ sw     $t2, 0x10($sp)
/* 0708 */ lw     $gp, 0x28($sp)
/* 070C */ lw     $ra, 0x2C($sp)
/* 0710 */ lw     $s0, 0x20($sp)
/* 0714 */ lw     $s1, 0x24($sp)
/* 0718 */ jr     $ra
/* 071C */ addiu  $sp, $sp, 0x30

# particles 0x683 and 0x684, how often depends on the level
glabel DRLavaControl_emitParticles
/* 0720 */ lui    $gp, 0x0
/* 0724 */ ori    $gp, $gp, 0x0
/* 0728 */ nop
/* 072C */ addiu  $sp, $sp, -0x48
/* 0730 */ sw     $ra, 0x24($sp)
/* 0734 */ sw     $gp, 0x20($sp)
/* 0738 */ sw     $a0, 0x48($sp)
/* 073C */ addiu  $v1, $sp, 0x3C
/* 0740 */ or     $a2, $a1, $zero
/* 0744 */ lw     $t6, GOT_data($gp)
/* 0748 */ lw     $t1, GOT_data($gp)
/* 074C */ addiu  $t0, $sp, 0x30
/* 0750 */ addiu  $t6, $t6, %lo(data_10)
/* 0754 */ lw     $at, 0x0($t6)
/* 0758 */ addiu  $t1, $t1, %lo(data_1C)
/* 075C */ or     $a0, $zero, $zero
/* 0760 */ sw     $at, 0x0($v1)
/* 0764 */ lw     $t9, 0x4($t6)
/* 0768 */ sw     $t9, 0x4($v1)
/* 076C */ lw     $at, 0x8($t6)
/* 0770 */ sw     $at, 0x8($v1)
/* 0774 */ lw     $at, 0x0($t1)
/* 0778 */ lw     $t4, 0x4($t1)
/* 077C */ sw     $at, 0x0($t0)
/* 0780 */ lw     $at, 0x8($t1)
/* 0784 */ sw     $t4, 0x4($t0)
/* 0788 */ beqz   $a2, .L848
/* 078C */ sw     $at, 0x8($t0)
/* 0790 */ addiu  $a2, $a2, -0x1
/* 0794 */ lw     $t9, GOT_mathRnd($gp)
/* 0798 */ sll    $v0, $a2, 2
/* 079C */ addu   $t5, $v1, $v0
/* 07A0 */ lw     $a1, 0x0($t5)
/* 07A4 */ jalr   $t9
/* 07A8 */ sw     $v0, 0x2C($sp)
/* 07AC */ bnez   $v0, .L7EC
/* 07B0 */ lw     $gp, 0x20($sp)
/* 07B4 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 07B8 */ addiu  $t8, $zero, -0x1
/* 07BC */ sw     $t8, 0x10($sp)
/* 07C0 */ lw     $t7, 0x0($t7)
/* 07C4 */ sw     $zero, 0x14($sp)
/* 07C8 */ lw     $a0, 0x48($sp)
/* 07CC */ lw     $t6, 0x0($t7)
/* 07D0 */ addiu  $a1, $zero, 0x684
/* 07D4 */ or     $a2, $zero, $zero
/* 07D8 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 07DC */ addiu  $a3, $zero, 0x2
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ lw     $gp, 0x20($sp)
.L7EC:
/* 07EC */ lw     $t3, 0x2C($sp)
/* 07F0 */ lw     $t9, GOT_mathRnd($gp)
/* 07F4 */ addiu  $t2, $sp, 0x30
/* 07F8 */ addu   $t0, $t3, $t2
/* 07FC */ lw     $a1, 0x0($t0)
/* 0800 */ jalr   $t9
/* 0804 */ or     $a0, $zero, $zero
/* 0808 */ bnez   $v0, .L848
/* 080C */ lw     $gp, 0x20($sp)
/* 0810 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0814 */ addiu  $t1, $zero, -0x1
/* 0818 */ sw     $t1, 0x10($sp)
/* 081C */ lw     $t4, 0x0($t4)
/* 0820 */ sw     $zero, 0x14($sp)
/* 0824 */ lw     $a0, 0x48($sp)
/* 0828 */ lw     $t5, 0x0($t4)
/* 082C */ addiu  $a1, $zero, 0x683
/* 0830 */ or     $a2, $zero, $zero
/* 0834 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0838 */ addiu  $a3, $zero, 0x2
/* 083C */ jalr   $t9
/* 0840 */ nop
/* 0844 */ lw     $gp, 0x20($sp)
.L848:
/* 0848 */ lw     $ra, 0x24($sp)
/* 084C */ addiu  $sp, $sp, 0x48
/* 0850 */ jr     $ra
/* 0854 */ nop
/* 0858 */ nop
/* 085C */ nop

dll_rodata
ro_0:
    .asciz " bit set %i "
    .balign 4
    .asciz " WAVE OBJ %x "
    .balign 4
    .asciz " Creating LIGHT %i  x %f z %f \n"
    .balign 4

dll_data
data_0:
    .word 0x02230226
    .word 0x02290000
data_8:
    .word 0x0120011F
    .word 0x011E011A
data_10:
    .word 0x0000001E
    .word 0x00000005
    .word 0x00000005
data_1C:
    .word 0x0000003C
    .word 0x0000000A
    .word 0x0000000A
    .word 0x00000000
    .word 0x00000000
