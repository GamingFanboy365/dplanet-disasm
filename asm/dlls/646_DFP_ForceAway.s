# DLL 646 (id 0x81B5): DFP_ForceAway (objects: DFP_ForceAway)
# text 0xF70, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFP_ForceAway_ctor
dll_dtor   DFP_ForceAway_dtor
dll_export DFP_ForceAway_setup  # 0
dll_export DFP_ForceAway_control  # 1
dll_export DFP_ForceAway_update  # 2
dll_export DFP_ForceAway_print  # 3
dll_export DFP_ForceAway_free  # 4
dll_export DFP_ForceAway_getModelFlags  # 5
dll_export DFP_ForceAway_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_expgfx, 0x10
got_import objGetPlayer, 0x14
got_import bitTableGet, 0x18
got_import bitTableSet, 0x1C
got_import objSendMessage, 0x20
got_import gDLL_partfx, 0x24
got_import gDLL_amsfx, 0x28
got_import mathRnd, 0x2C
got_import D_8008C958, 0x30
got_import objAddHit, 0x34
dll_gp_relocs
    .word DFP_ForceAway_control
    .word DFP_ForceAway_free
    .word DFP_ForceAway_pushPlayer
    .word DFP_ForceAway_shakePlayer
    .word DFP_ForceAway_pushUnlessSpell
    .word DFP_ForceAway_hurtUnlessSpell
dll_data_relocs
dll_got_end

dll_text

glabel DFP_ForceAway_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_ForceAway_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_ForceAway_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lw     $v0, 0xB8($a0)
/* 0020 */ lb     $t6, 0x19($a1)
/* 0024 */ sb     $t6, 0x8($v0)
/* 0028 */ lb     $t7, 0x18($a1)
/* 002C */ sll    $t8, $t7, 2
/* 0030 */ sh     $t8, 0x4($v0)
/* 0034 */ lh     $t9, 0x1A($a1)
/* 0038 */ sh     $t9, 0x0($v0)
/* 003C */ lh     $t0, 0x1C($a1)
/* 0040 */ sh     $t0, 0x2($v0)
/* 0044 */ lb     $t1, 0x19($a1)
/* 0048 */ sb     $zero, 0xC($v0)
/* 004C */ sb     $zero, 0xD($v0)
/* 0050 */ sb     $zero, 0xE($v0)
/* 0054 */ sh     $zero, 0x6($v0)
/* 0058 */ sb     $t1, 0xA($v0)
/* 005C */ lhu    $t2, 0xB0($a0)
/* 0060 */ ori    $t3, $t2, 0x2000
/* 0064 */ sh     $t3, 0xB0($a0)
/* 0068 */ jr     $ra
/* 006C */ nop

# export 1
glabel DFP_ForceAway_control
/* 0070 */ lui    $gp, 0x0
/* 0074 */ ori    $gp, $gp, 0x0
/* 0078 */ nop
/* 007C */ addiu  $sp, $sp, -0x20
/* 0080 */ sw     $ra, 0x1C($sp)
/* 0084 */ sw     $gp, 0x18($sp)
/* 0088 */ lw     $v1, 0xB8($a0)
/* 008C */ addiu  $at, $zero, 0x1
/* 0090 */ lbu    $v0, 0xA($v1)
/* 0094 */ bnez   $v0, .LB4
/* 0098 */ nop
/* 009C */ lw     $t9, GOT_text($gp)
/* 00A0 */ addiu  $t9, $t9, %lo(DFP_ForceAway_pushPlayer)
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ b      .L118
/* 00B0 */ lw     $gp, 0x18($sp)
.LB4:
/* 00B4 */ bnel   $v0, $at, .LD8
/* 00B8 */ addiu  $at, $zero, 0x2
/* 00BC */ lw     $t9, GOT_text($gp)
/* 00C0 */ addiu  $t9, $t9, %lo(DFP_ForceAway_shakePlayer)
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ b      .L118
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ addiu  $at, $zero, 0x2
.LD8:
/* 00D8 */ bnel   $v0, $at, .LFC
/* 00DC */ addiu  $at, $zero, 0x3
/* 00E0 */ lw     $t9, GOT_text($gp)
/* 00E4 */ addiu  $t9, $t9, %lo(DFP_ForceAway_pushUnlessSpell)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ b      .L118
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ addiu  $at, $zero, 0x3
.LFC:
/* 00FC */ bnel   $v0, $at, .L11C
/* 0100 */ lw     $ra, 0x1C($sp)
/* 0104 */ lw     $t9, GOT_text($gp)
/* 0108 */ addiu  $t9, $t9, %lo(DFP_ForceAway_hurtUnlessSpell)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x18($sp)
.L118:
/* 0118 */ lw     $ra, 0x1C($sp)
.L11C:
/* 011C */ addiu  $sp, $sp, 0x20
/* 0120 */ jr     $ra
/* 0124 */ nop

# export 2
glabel DFP_ForceAway_update
/* 0128 */ sw     $a0, 0x0($sp)
/* 012C */ jr     $ra
/* 0130 */ nop

# export 3
glabel DFP_ForceAway_print
/* 0134 */ sw     $a0, 0x0($sp)
/* 0138 */ sw     $a1, 0x4($sp)
/* 013C */ sw     $a2, 0x8($sp)
/* 0140 */ sw     $a3, 0xC($sp)
/* 0144 */ jr     $ra
/* 0148 */ nop

# export 4
glabel DFP_ForceAway_free
/* 014C */ lui    $gp, 0x0
/* 0150 */ ori    $gp, $gp, 0x0
/* 0154 */ nop
/* 0158 */ addiu  $sp, $sp, -0x20
/* 015C */ sw     $ra, 0x1C($sp)
/* 0160 */ sw     $gp, 0x18($sp)
/* 0164 */ sw     $a1, 0x24($sp)
/* 0168 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 016C */ lw     $t6, 0x0($t6)
/* 0170 */ lw     $t7, 0x0($t6)
/* 0174 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $gp, 0x18($sp)
/* 0184 */ lw     $ra, 0x1C($sp)
/* 0188 */ addiu  $sp, $sp, 0x20
/* 018C */ jr     $ra
/* 0190 */ nop

# export 5
glabel DFP_ForceAway_getModelFlags
/* 0194 */ sw     $a0, 0x0($sp)
/* 0198 */ or     $v0, $zero, $zero
/* 019C */ jr     $ra
/* 01A0 */ nop

# export 6
glabel DFP_ForceAway_getStateSize
/* 01A4 */ sw     $a0, 0x0($sp)
/* 01A8 */ sw     $a1, 0x4($sp)
/* 01AC */ addiu  $v0, $zero, 0x10
/* 01B0 */ jr     $ra
/* 01B4 */ nop

# type 0: player in the box gets message 0x60004 (pushed away), effect and sound
glabel DFP_ForceAway_pushPlayer
/* 01B8 */ lui    $gp, 0x0
/* 01BC */ ori    $gp, $gp, 0x0
/* 01C0 */ nop
/* 01C4 */ addiu  $sp, $sp, -0x60
/* 01C8 */ sw     $ra, 0x2C($sp)
/* 01CC */ sw     $gp, 0x28($sp)
/* 01D0 */ sw     $s0, 0x24($sp)
/* 01D4 */ sw     $a0, 0x60($sp)
/* 01D8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01DC */ lw     $t6, 0x60($sp)
/* 01E0 */ jalr   $t9
/* 01E4 */ lw     $s0, 0xB8($t6)
/* 01E8 */ lw     $t0, 0x60($sp)
/* 01EC */ mtc1   $zero, $f14
/* 01F0 */ sw     $v0, 0x58($sp)
/* 01F4 */ lwc1   $f18, 0xC($v0)
/* 01F8 */ lwc1   $f16, 0xC($t0)
/* 01FC */ lwc1   $f10, 0x10($v0)
/* 0200 */ lwc1   $f8, 0x10($t0)
/* 0204 */ sub.s  $f0, $f18, $f16
/* 0208 */ lwc1   $f16, 0x14($v0)
/* 020C */ lwc1   $f18, 0x14($t0)
/* 0210 */ sub.s  $f2, $f10, $f8
/* 0214 */ lw     $gp, 0x28($sp)
/* 0218 */ or     $v1, $zero, $zero
/* 021C */ c.le.s $f0, $f14
/* 0220 */ or     $a1, $zero, $zero
/* 0224 */ sub.s  $f12, $f16, $f18
/* 0228 */ or     $a2, $zero, $zero
/* 022C */ bc1f   .L260
/* 0230 */ or     $a3, $zero, $zero
/* 0234 */ lh     $t7, 0x0($s0)
/* 0238 */ mtc1   $t7, $f4
/* 023C */ nop
/* 0240 */ cvt.s.w $f6, $f4
/* 0244 */ neg.s  $f8, $f6
/* 0248 */ c.lt.s $f8, $f0
/* 024C */ nop
/* 0250 */ bc1fl  .L264
/* 0254 */ c.lt.s $f14, $f0
/* 0258 */ addiu  $v1, $zero, 0x1
/* 025C */ addiu  $a1, $zero, 0x1
.L260:
/* 0260 */ c.lt.s $f14, $f0
.L264:
/* 0264 */ addiu  $at, $zero, 0x3
/* 0268 */ bc1fl  .L2AC
/* 026C */ c.le.s $f12, $f14
/* 0270 */ lh     $t8, 0x0($s0)
/* 0274 */ mtc1   $t8, $f10
/* 0278 */ nop
/* 027C */ cvt.s.w $f16, $f10
/* 0280 */ c.lt.s $f0, $f16
/* 0284 */ nop
/* 0288 */ bc1fl  .L2AC
/* 028C */ c.le.s $f12, $f14
/* 0290 */ addiu  $v1, $v1, 0x1
/* 0294 */ addiu  $a1, $a1, -0x1
/* 0298 */ andi   $t9, $v1, 0xFF
/* 029C */ andi   $t1, $a1, 0xFF
/* 02A0 */ or     $v1, $t9, $zero
/* 02A4 */ or     $a1, $t1, $zero
/* 02A8 */ c.le.s $f12, $f14
.L2AC:
/* 02AC */ nop
/* 02B0 */ bc1fl  .L2F0
/* 02B4 */ c.lt.s $f14, $f12
/* 02B8 */ lh     $t2, 0x2($s0)
/* 02BC */ mtc1   $t2, $f18
/* 02C0 */ nop
/* 02C4 */ cvt.s.w $f4, $f18
/* 02C8 */ neg.s  $f6, $f4
/* 02CC */ c.lt.s $f6, $f12
/* 02D0 */ nop
/* 02D4 */ bc1fl  .L2F0
/* 02D8 */ c.lt.s $f14, $f12
/* 02DC */ addiu  $v1, $v1, 0x1
/* 02E0 */ andi   $t3, $v1, 0xFF
/* 02E4 */ or     $v1, $t3, $zero
/* 02E8 */ addiu  $a3, $zero, 0x1
/* 02EC */ c.lt.s $f14, $f12
.L2F0:
/* 02F0 */ addiu  $a0, $zero, 0x1D9
/* 02F4 */ bc1fl  .L338
/* 02F8 */ c.le.s $f2, $f14
/* 02FC */ lh     $t4, 0x2($s0)
/* 0300 */ mtc1   $t4, $f8
/* 0304 */ nop
/* 0308 */ cvt.s.w $f10, $f8
/* 030C */ c.lt.s $f12, $f10
/* 0310 */ nop
/* 0314 */ bc1fl  .L338
/* 0318 */ c.le.s $f2, $f14
/* 031C */ addiu  $v1, $v1, 0x1
/* 0320 */ addiu  $a3, $a3, -0x1
/* 0324 */ andi   $t5, $v1, 0xFF
/* 0328 */ andi   $t6, $a3, 0xFF
/* 032C */ or     $v1, $t5, $zero
/* 0330 */ or     $a3, $t6, $zero
/* 0334 */ c.le.s $f2, $f14
.L338:
/* 0338 */ nop
/* 033C */ bc1fl  .L37C
/* 0340 */ c.lt.s $f14, $f2
/* 0344 */ lh     $t7, 0x4($s0)
/* 0348 */ mtc1   $t7, $f16
/* 034C */ nop
/* 0350 */ cvt.s.w $f18, $f16
/* 0354 */ neg.s  $f4, $f18
/* 0358 */ c.lt.s $f4, $f2
/* 035C */ nop
/* 0360 */ bc1fl  .L37C
/* 0364 */ c.lt.s $f14, $f2
/* 0368 */ addiu  $v1, $v1, 0x1
/* 036C */ andi   $t8, $v1, 0xFF
/* 0370 */ or     $v1, $t8, $zero
/* 0374 */ addiu  $a2, $zero, 0x1
/* 0378 */ c.lt.s $f14, $f2
.L37C:
/* 037C */ nop
/* 0380 */ bc1f   .L3C0
/* 0384 */ nop
/* 0388 */ lh     $t9, 0x4($s0)
/* 038C */ mtc1   $t9, $f6
/* 0390 */ nop
/* 0394 */ cvt.s.w $f8, $f6
/* 0398 */ c.lt.s $f2, $f8
/* 039C */ nop
/* 03A0 */ bc1f   .L3C0
/* 03A4 */ nop
/* 03A8 */ addiu  $v1, $v1, 0x1
/* 03AC */ addiu  $a2, $a2, -0x1
/* 03B0 */ andi   $t1, $v1, 0xFF
/* 03B4 */ andi   $t2, $a2, 0xFF
/* 03B8 */ or     $v1, $t1, $zero
/* 03BC */ or     $a2, $t2, $zero
.L3C0:
/* 03C0 */ bne    $v1, $at, .L528
/* 03C4 */ lui    $at, 0x3F80
/* 03C8 */ mtc1   $at, $f10
/* 03CC */ swc1   $f0, 0x3C($sp)
/* 03D0 */ swc1   $f2, 0x40($sp)
/* 03D4 */ swc1   $f12, 0x44($sp)
/* 03D8 */ sh     $zero, 0x34($sp)
/* 03DC */ sh     $zero, 0x32($sp)
/* 03E0 */ sh     $zero, 0x30($sp)
/* 03E4 */ swc1   $f10, 0x38($sp)
/* 03E8 */ lbu    $t3, 0xC($s0)
/* 03EC */ addiu  $t4, $zero, 0x3FFF
/* 03F0 */ beq    $t3, $a1, .L3FC
/* 03F4 */ nop
/* 03F8 */ sh     $t4, 0x30($sp)
.L3FC:
/* 03FC */ lw     $t9, GOT_bitTableGet($gp)
/* 0400 */ sb     $a1, 0x56($sp)
/* 0404 */ sb     $a2, 0x55($sp)
/* 0408 */ jalr   $t9
/* 040C */ sb     $a3, 0x54($sp)
/* 0410 */ beqz   $v0, .L48C
/* 0414 */ lw     $gp, 0x28($sp)
/* 0418 */ lw     $t9, GOT_bitTableSet($gp)
/* 041C */ addiu  $a0, $zero, 0x468
/* 0420 */ addiu  $a1, $zero, 0x1
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x28($sp)
/* 0430 */ lui    $a1, 0x6
/* 0434 */ ori    $a1, $a1, 0x4
/* 0438 */ lw     $t9, GOT_objSendMessage($gp)
/* 043C */ lw     $a0, 0x58($sp)
/* 0440 */ lw     $a2, 0x60($sp)
/* 0444 */ jalr   $t9
/* 0448 */ or     $a3, $zero, $zero
/* 044C */ lw     $gp, 0x28($sp)
/* 0450 */ addiu  $t5, $zero, -0x1
/* 0454 */ sw     $t5, 0x10($sp)
/* 0458 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 045C */ sw     $zero, 0x14($sp)
/* 0460 */ lw     $a0, 0x60($sp)
/* 0464 */ lw     $t6, 0x0($t6)
/* 0468 */ addiu  $a1, $zero, 0x5ED
/* 046C */ addiu  $a2, $sp, 0x30
/* 0470 */ lw     $t7, 0x0($t6)
/* 0474 */ addiu  $a3, $zero, 0x2
/* 0478 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ b      .L4E4
/* 0488 */ lw     $gp, 0x28($sp)
.L48C:
/* 048C */ lw     $t9, GOT_objSendMessage($gp)
/* 0490 */ lui    $a1, 0x6
/* 0494 */ ori    $a1, $a1, 0x4
/* 0498 */ lw     $a0, 0x58($sp)
/* 049C */ lw     $a2, 0x60($sp)
/* 04A0 */ jalr   $t9
/* 04A4 */ addiu  $a3, $zero, 0x1
/* 04A8 */ lw     $gp, 0x28($sp)
/* 04AC */ addiu  $t8, $zero, -0x1
/* 04B0 */ sw     $t8, 0x10($sp)
/* 04B4 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 04B8 */ sw     $zero, 0x14($sp)
/* 04BC */ lw     $a0, 0x60($sp)
/* 04C0 */ lw     $t1, 0x0($t1)
/* 04C4 */ addiu  $a1, $zero, 0x5ED
/* 04C8 */ addiu  $a2, $sp, 0x30
/* 04CC */ lw     $t2, 0x0($t1)
/* 04D0 */ addiu  $a3, $zero, 0x2
/* 04D4 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lw     $gp, 0x28($sp)
.L4E4:
/* 04E4 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 04E8 */ sw     $zero, 0x10($sp)
/* 04EC */ sw     $zero, 0x14($sp)
/* 04F0 */ lw     $t3, 0x0($t3)
/* 04F4 */ sw     $zero, 0x18($sp)
/* 04F8 */ lw     $a0, 0x60($sp)
/* 04FC */ lw     $t4, 0x0($t3)
/* 0500 */ addiu  $a1, $zero, 0x837
/* 0504 */ addiu  $a2, $zero, 0x7F
/* 0508 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 050C */ or     $a3, $zero, $zero
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lw     $gp, 0x28($sp)
/* 051C */ lbu    $a3, 0x54($sp)
/* 0520 */ lbu    $a2, 0x55($sp)
/* 0524 */ lbu    $a1, 0x56($sp)
.L528:
/* 0528 */ sb     $a1, 0xC($s0)
/* 052C */ sb     $a2, 0xD($s0)
/* 0530 */ sb     $a3, 0xE($s0)
/* 0534 */ lw     $ra, 0x2C($sp)
/* 0538 */ lw     $s0, 0x24($sp)
/* 053C */ addiu  $sp, $sp, 0x60
/* 0540 */ jr     $ra
/* 0544 */ nop

# type 1: player in the box gets small random pushes by export 0x128
glabel DFP_ForceAway_shakePlayer
/* 0548 */ lui    $gp, 0x0
/* 054C */ ori    $gp, $gp, 0x0
/* 0550 */ nop
/* 0554 */ addiu  $sp, $sp, -0x40
/* 0558 */ sw     $ra, 0x1C($sp)
/* 055C */ sw     $gp, 0x18($sp)
/* 0560 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0564 */ lw     $a1, 0xB8($a0)
/* 0568 */ sw     $a0, 0x40($sp)
/* 056C */ jalr   $t9
/* 0570 */ sw     $a1, 0x3C($sp)
/* 0574 */ lw     $a0, 0x40($sp)
/* 0578 */ lwc1   $f4, 0xC($v0)
/* 057C */ mtc1   $zero, $f14
/* 0580 */ lwc1   $f6, 0xC($a0)
/* 0584 */ lwc1   $f8, 0x10($v0)
/* 0588 */ lwc1   $f16, 0x14($v0)
/* 058C */ sub.s  $f0, $f4, $f6
/* 0590 */ lwc1   $f10, 0x10($a0)
/* 0594 */ lwc1   $f18, 0x14($a0)
/* 0598 */ lw     $gp, 0x18($sp)
/* 059C */ c.le.s $f0, $f14
/* 05A0 */ lw     $a1, 0x3C($sp)
/* 05A4 */ or     $a3, $v0, $zero
/* 05A8 */ or     $v1, $zero, $zero
/* 05AC */ sub.s  $f12, $f8, $f10
/* 05B0 */ bc1f   .L5E0
/* 05B4 */ sub.s  $f2, $f16, $f18
/* 05B8 */ lh     $t6, 0x0($a1)
/* 05BC */ mtc1   $t6, $f4
/* 05C0 */ nop
/* 05C4 */ cvt.s.w $f6, $f4
/* 05C8 */ neg.s  $f8, $f6
/* 05CC */ c.lt.s $f8, $f0
/* 05D0 */ nop
/* 05D4 */ bc1fl  .L5E4
/* 05D8 */ c.lt.s $f14, $f0
/* 05DC */ addiu  $v1, $zero, 0x1
.L5E0:
/* 05E0 */ c.lt.s $f14, $f0
.L5E4:
/* 05E4 */ addiu  $at, $zero, 0x3
/* 05E8 */ bc1fl  .L620
/* 05EC */ c.le.s $f2, $f14
/* 05F0 */ lh     $t7, 0x0($a1)
/* 05F4 */ mtc1   $t7, $f10
/* 05F8 */ nop
/* 05FC */ cvt.s.w $f16, $f10
/* 0600 */ c.lt.s $f0, $f16
/* 0604 */ nop
/* 0608 */ bc1fl  .L620
/* 060C */ c.le.s $f2, $f14
/* 0610 */ addiu  $v1, $v1, 0x1
/* 0614 */ andi   $t8, $v1, 0xFF
/* 0618 */ or     $v1, $t8, $zero
/* 061C */ c.le.s $f2, $f14
.L620:
/* 0620 */ nop
/* 0624 */ bc1fl  .L660
/* 0628 */ c.lt.s $f14, $f2
/* 062C */ lh     $t9, 0x2($a1)
/* 0630 */ mtc1   $t9, $f18
/* 0634 */ nop
/* 0638 */ cvt.s.w $f4, $f18
/* 063C */ neg.s  $f6, $f4
/* 0640 */ c.lt.s $f6, $f2
/* 0644 */ nop
/* 0648 */ bc1fl  .L660
/* 064C */ c.lt.s $f14, $f2
/* 0650 */ addiu  $v1, $v1, 0x1
/* 0654 */ andi   $t0, $v1, 0xFF
/* 0658 */ or     $v1, $t0, $zero
/* 065C */ c.lt.s $f14, $f2
.L660:
/* 0660 */ nop
/* 0664 */ bc1fl  .L69C
/* 0668 */ c.le.s $f12, $f14
/* 066C */ lh     $t1, 0x2($a1)
/* 0670 */ mtc1   $t1, $f8
/* 0674 */ nop
/* 0678 */ cvt.s.w $f10, $f8
/* 067C */ c.lt.s $f2, $f10
/* 0680 */ nop
/* 0684 */ bc1fl  .L69C
/* 0688 */ c.le.s $f12, $f14
/* 068C */ addiu  $v1, $v1, 0x1
/* 0690 */ andi   $t2, $v1, 0xFF
/* 0694 */ or     $v1, $t2, $zero
/* 0698 */ c.le.s $f12, $f14
.L69C:
/* 069C */ nop
/* 06A0 */ bc1fl  .L6DC
/* 06A4 */ c.lt.s $f14, $f12
/* 06A8 */ lh     $t3, 0x4($a1)
/* 06AC */ mtc1   $t3, $f16
/* 06B0 */ nop
/* 06B4 */ cvt.s.w $f18, $f16
/* 06B8 */ neg.s  $f4, $f18
/* 06BC */ c.lt.s $f4, $f12
/* 06C0 */ nop
/* 06C4 */ bc1fl  .L6DC
/* 06C8 */ c.lt.s $f14, $f12
/* 06CC */ addiu  $v1, $v1, 0x1
/* 06D0 */ andi   $t4, $v1, 0xFF
/* 06D4 */ or     $v1, $t4, $zero
/* 06D8 */ c.lt.s $f14, $f12
.L6DC:
/* 06DC */ nop
/* 06E0 */ bc1f   .L714
/* 06E4 */ nop
/* 06E8 */ lh     $t5, 0x4($a1)
/* 06EC */ mtc1   $t5, $f6
/* 06F0 */ nop
/* 06F4 */ cvt.s.w $f8, $f6
/* 06F8 */ c.lt.s $f12, $f8
/* 06FC */ nop
/* 0700 */ bc1f   .L714
/* 0704 */ nop
/* 0708 */ addiu  $v1, $v1, 0x1
/* 070C */ andi   $t6, $v1, 0xFF
/* 0710 */ or     $v1, $t6, $zero
.L714:
/* 0714 */ bnel   $v1, $at, .L79C
/* 0718 */ lw     $ra, 0x1C($sp)
/* 071C */ lw     $t9, GOT_mathRnd($gp)
/* 0720 */ addiu  $a0, $zero, -0x17
/* 0724 */ addiu  $a1, $zero, 0x17
/* 0728 */ jalr   $t9
/* 072C */ sw     $a3, 0x38($sp)
/* 0730 */ lw     $gp, 0x18($sp)
/* 0734 */ mtc1   $v0, $f10
/* 0738 */ addiu  $a0, $zero, -0x17
/* 073C */ lw     $at, GOT_ro($gp)
/* 0740 */ cvt.s.w $f16, $f10
/* 0744 */ lw     $t9, GOT_mathRnd($gp)
/* 0748 */ lwc1   $f18, %lo(ro_0)($at)
/* 074C */ addiu  $a1, $zero, 0x17
/* 0750 */ mul.s  $f4, $f16, $f18
/* 0754 */ jalr   $t9
/* 0758 */ swc1   $f4, 0x24($sp)
/* 075C */ lw     $gp, 0x18($sp)
/* 0760 */ mtc1   $v0, $f6
/* 0764 */ lw     $a0, 0x38($sp)
/* 0768 */ lw     $at, GOT_ro($gp)
/* 076C */ cvt.s.w $f8, $f6
/* 0770 */ lw     $t7, 0x68($a0)
/* 0774 */ lwc1   $f10, %lo(ro_4)($at)
/* 0778 */ lw     $a1, 0x24($sp)
/* 077C */ lw     $t8, 0x0($t7)
/* 0780 */ mul.s  $f16, $f8, $f10
/* 0784 */ lw     $t9, 0x128($t8)
/* 0788 */ mfc1   $a2, $f16
/* 078C */ jalr   $t9
/* 0790 */ nop
/* 0794 */ lw     $gp, 0x18($sp)
/* 0798 */ lw     $ra, 0x1C($sp)
.L79C:
/* 079C */ addiu  $sp, $sp, 0x40
/* 07A0 */ jr     $ra
/* 07A4 */ nop

# type 2: pushes the player away unless his current spell is 0x1D7
glabel DFP_ForceAway_pushUnlessSpell
/* 07A8 */ lui    $gp, 0x0
/* 07AC */ ori    $gp, $gp, 0x0
/* 07B0 */ nop
/* 07B4 */ addiu  $sp, $sp, -0x68
/* 07B8 */ sw     $ra, 0x2C($sp)
/* 07BC */ sw     $gp, 0x28($sp)
/* 07C0 */ sw     $s0, 0x24($sp)
/* 07C4 */ sw     $a0, 0x68($sp)
/* 07C8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 07CC */ lw     $t6, 0x68($sp)
/* 07D0 */ jalr   $t9
/* 07D4 */ lw     $s0, 0xB8($t6)
/* 07D8 */ lw     $t0, 0x68($sp)
/* 07DC */ lwc1   $f4, 0xC($v0)
/* 07E0 */ lw     $gp, 0x28($sp)
/* 07E4 */ lwc1   $f6, 0xC($t0)
/* 07E8 */ mtc1   $zero, $f14
/* 07EC */ lw     $t7, GOT_data($gp)
/* 07F0 */ sub.s  $f0, $f4, $f6
/* 07F4 */ lwc1   $f8, 0x10($v0)
/* 07F8 */ lbu    $t7, %lo(data_0)($t7)
/* 07FC */ lwc1   $f16, 0x14($v0)
/* 0800 */ c.le.s $f0, $f14
/* 0804 */ lwc1   $f10, 0x10($t0)
/* 0808 */ lwc1   $f18, 0x14($t0)
/* 080C */ lw     $at, GOT_data($gp)
/* 0810 */ addiu  $t8, $t7, 0x1
/* 0814 */ or     $a0, $v0, $zero
/* 0818 */ or     $v1, $zero, $zero
/* 081C */ or     $a1, $zero, $zero
/* 0820 */ or     $a2, $zero, $zero
/* 0824 */ or     $a3, $zero, $zero
/* 0828 */ sub.s  $f2, $f8, $f10
/* 082C */ sb     $t8, %lo(data_0)($at)
/* 0830 */ bc1f   .L864
/* 0834 */ sub.s  $f12, $f16, $f18
/* 0838 */ lh     $t9, 0x0($s0)
/* 083C */ mtc1   $t9, $f4
/* 0840 */ nop
/* 0844 */ cvt.s.w $f6, $f4
/* 0848 */ neg.s  $f8, $f6
/* 084C */ c.lt.s $f8, $f0
/* 0850 */ nop
/* 0854 */ bc1fl  .L868
/* 0858 */ c.lt.s $f14, $f0
/* 085C */ addiu  $v1, $zero, 0x1
/* 0860 */ addiu  $a1, $zero, 0x1
.L864:
/* 0864 */ c.lt.s $f14, $f0
.L868:
/* 0868 */ addiu  $at, $zero, 0x3
/* 086C */ bc1fl  .L8B0
/* 0870 */ c.le.s $f12, $f14
/* 0874 */ lh     $t1, 0x0($s0)
/* 0878 */ mtc1   $t1, $f10
/* 087C */ nop
/* 0880 */ cvt.s.w $f16, $f10
/* 0884 */ c.lt.s $f0, $f16
/* 0888 */ nop
/* 088C */ bc1fl  .L8B0
/* 0890 */ c.le.s $f12, $f14
/* 0894 */ addiu  $v1, $v1, 0x1
/* 0898 */ addiu  $a1, $a1, -0x1
/* 089C */ andi   $t2, $v1, 0xFF
/* 08A0 */ andi   $t3, $a1, 0xFF
/* 08A4 */ or     $v1, $t2, $zero
/* 08A8 */ or     $a1, $t3, $zero
/* 08AC */ c.le.s $f12, $f14
.L8B0:
/* 08B0 */ nop
/* 08B4 */ bc1fl  .L8F4
/* 08B8 */ c.lt.s $f14, $f12
/* 08BC */ lh     $t4, 0x2($s0)
/* 08C0 */ mtc1   $t4, $f18
/* 08C4 */ nop
/* 08C8 */ cvt.s.w $f4, $f18
/* 08CC */ neg.s  $f6, $f4
/* 08D0 */ c.lt.s $f6, $f12
/* 08D4 */ nop
/* 08D8 */ bc1fl  .L8F4
/* 08DC */ c.lt.s $f14, $f12
/* 08E0 */ addiu  $v1, $v1, 0x1
/* 08E4 */ andi   $t5, $v1, 0xFF
/* 08E8 */ or     $v1, $t5, $zero
/* 08EC */ addiu  $a3, $zero, 0x1
/* 08F0 */ c.lt.s $f14, $f12
.L8F4:
/* 08F4 */ nop
/* 08F8 */ bc1fl  .L93C
/* 08FC */ c.le.s $f2, $f14
/* 0900 */ lh     $t6, 0x2($s0)
/* 0904 */ mtc1   $t6, $f8
/* 0908 */ nop
/* 090C */ cvt.s.w $f10, $f8
/* 0910 */ c.lt.s $f12, $f10
/* 0914 */ nop
/* 0918 */ bc1fl  .L93C
/* 091C */ c.le.s $f2, $f14
/* 0920 */ addiu  $v1, $v1, 0x1
/* 0924 */ addiu  $a3, $a3, -0x1
/* 0928 */ andi   $t7, $v1, 0xFF
/* 092C */ andi   $t8, $a3, 0xFF
/* 0930 */ or     $v1, $t7, $zero
/* 0934 */ or     $a3, $t8, $zero
/* 0938 */ c.le.s $f2, $f14
.L93C:
/* 093C */ nop
/* 0940 */ bc1fl  .L980
/* 0944 */ c.lt.s $f14, $f2
/* 0948 */ lh     $t9, 0x4($s0)
/* 094C */ mtc1   $t9, $f16
/* 0950 */ nop
/* 0954 */ cvt.s.w $f18, $f16
/* 0958 */ neg.s  $f4, $f18
/* 095C */ c.lt.s $f4, $f2
/* 0960 */ nop
/* 0964 */ bc1fl  .L980
/* 0968 */ c.lt.s $f14, $f2
/* 096C */ addiu  $v1, $v1, 0x1
/* 0970 */ andi   $t1, $v1, 0xFF
/* 0974 */ or     $v1, $t1, $zero
/* 0978 */ addiu  $a2, $zero, 0x1
/* 097C */ c.lt.s $f14, $f2
.L980:
/* 0980 */ nop
/* 0984 */ bc1f   .L9C4
/* 0988 */ nop
/* 098C */ lh     $t2, 0x4($s0)
/* 0990 */ mtc1   $t2, $f6
/* 0994 */ nop
/* 0998 */ cvt.s.w $f8, $f6
/* 099C */ c.lt.s $f2, $f8
/* 09A0 */ nop
/* 09A4 */ bc1f   .L9C4
/* 09A8 */ nop
/* 09AC */ addiu  $v1, $v1, 0x1
/* 09B0 */ addiu  $a2, $a2, -0x1
/* 09B4 */ andi   $t3, $v1, 0xFF
/* 09B8 */ andi   $t4, $a2, 0xFF
/* 09BC */ or     $v1, $t3, $zero
/* 09C0 */ or     $a2, $t4, $zero
.L9C4:
/* 09C4 */ bne    $v1, $at, .LB94
/* 09C8 */ lui    $at, 0x3F80
/* 09CC */ mtc1   $at, $f10
/* 09D0 */ swc1   $f0, 0x44($sp)
/* 09D4 */ swc1   $f2, 0x48($sp)
/* 09D8 */ swc1   $f12, 0x4C($sp)
/* 09DC */ sh     $zero, 0x3C($sp)
/* 09E0 */ sh     $zero, 0x3A($sp)
/* 09E4 */ sh     $zero, 0x38($sp)
/* 09E8 */ swc1   $f10, 0x40($sp)
/* 09EC */ lbu    $t5, 0xC($s0)
/* 09F0 */ addiu  $t6, $zero, 0x3FFF
/* 09F4 */ beql   $t5, $a1, .LA04
/* 09F8 */ sw     $a0, 0x60($sp)
/* 09FC */ sh     $t6, 0x38($sp)
/* 0A00 */ sw     $a0, 0x60($sp)
.LA04:
/* 0A04 */ sb     $a1, 0x5E($sp)
/* 0A08 */ sb     $a2, 0x5D($sp)
/* 0A0C */ sb     $a3, 0x5C($sp)
/* 0A10 */ lw     $t7, 0x68($a0)
/* 0A14 */ lw     $t8, 0x0($t7)
/* 0A18 */ lw     $t9, 0xCC($t8)
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ addiu  $at, $zero, 0x1D7
/* 0A28 */ bne    $v0, $at, .LAE0
/* 0A2C */ lw     $gp, 0x28($sp)
/* 0A30 */ lw     $t1, GOT_data($gp)
/* 0A34 */ addiu  $a0, $zero, 0x468
/* 0A38 */ lbu    $t1, %lo(data_0)($t1)
/* 0A3C */ slti   $at, $t1, 0x15
/* 0A40 */ bnez   $at, .LA98
/* 0A44 */ nop
/* 0A48 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A4C */ lw     $at, GOT_data($gp)
/* 0A50 */ addiu  $a1, $zero, 0x1
/* 0A54 */ jalr   $t9
/* 0A58 */ sb     $zero, %lo(data_0)($at)
/* 0A5C */ lw     $gp, 0x28($sp)
/* 0A60 */ sw     $zero, 0x10($sp)
/* 0A64 */ sw     $zero, 0x14($sp)
/* 0A68 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0A6C */ sw     $zero, 0x18($sp)
/* 0A70 */ lw     $a0, 0x68($sp)
/* 0A74 */ lw     $t2, 0x0($t2)
/* 0A78 */ addiu  $a1, $zero, 0x837
/* 0A7C */ addiu  $a2, $zero, 0x7F
/* 0A80 */ lw     $t3, 0x0($t2)
/* 0A84 */ or     $a3, $zero, $zero
/* 0A88 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0A8C */ jalr   $t9
/* 0A90 */ nop
/* 0A94 */ lw     $gp, 0x28($sp)
.LA98:
/* 0A98 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 0A9C */ addiu  $t4, $zero, -0x1
/* 0AA0 */ sw     $t4, 0x10($sp)
/* 0AA4 */ lw     $t5, 0x0($t5)
/* 0AA8 */ sw     $zero, 0x14($sp)
/* 0AAC */ lw     $a0, 0x60($sp)
/* 0AB0 */ lw     $t6, 0x0($t5)
/* 0AB4 */ addiu  $a1, $zero, 0x397
/* 0AB8 */ or     $a2, $zero, $zero
/* 0ABC */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0AC0 */ addiu  $a3, $zero, 0x2
/* 0AC4 */ jalr   $t9
/* 0AC8 */ nop
/* 0ACC */ lw     $gp, 0x28($sp)
/* 0AD0 */ lbu    $a3, 0x5C($sp)
/* 0AD4 */ lbu    $a2, 0x5D($sp)
/* 0AD8 */ b      .LB94
/* 0ADC */ lbu    $a1, 0x5E($sp)
.LAE0:
/* 0AE0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0AE4 */ addiu  $a0, $zero, 0x468
/* 0AE8 */ addiu  $a1, $zero, 0x1
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ lw     $gp, 0x28($sp)
/* 0AF8 */ lui    $a1, 0x6
/* 0AFC */ ori    $a1, $a1, 0x4
/* 0B00 */ lw     $t9, GOT_objSendMessage($gp)
/* 0B04 */ lw     $a0, 0x60($sp)
/* 0B08 */ lw     $a2, 0x68($sp)
/* 0B0C */ jalr   $t9
/* 0B10 */ addiu  $a3, $zero, 0x2
/* 0B14 */ lw     $gp, 0x28($sp)
/* 0B18 */ addiu  $t7, $zero, -0x1
/* 0B1C */ sw     $t7, 0x10($sp)
/* 0B20 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0B24 */ sw     $zero, 0x14($sp)
/* 0B28 */ lw     $a0, 0x68($sp)
/* 0B2C */ lw     $t8, 0x0($t8)
/* 0B30 */ addiu  $a1, $zero, 0x399
/* 0B34 */ addiu  $a2, $sp, 0x38
/* 0B38 */ lw     $t1, 0x0($t8)
/* 0B3C */ addiu  $a3, $zero, 0x2
/* 0B40 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0B44 */ jalr   $t9
/* 0B48 */ nop
/* 0B4C */ lw     $gp, 0x28($sp)
/* 0B50 */ sw     $zero, 0x10($sp)
/* 0B54 */ sw     $zero, 0x14($sp)
/* 0B58 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0B5C */ sw     $zero, 0x18($sp)
/* 0B60 */ lw     $a0, 0x68($sp)
/* 0B64 */ lw     $t2, 0x0($t2)
/* 0B68 */ addiu  $a1, $zero, 0x837
/* 0B6C */ addiu  $a2, $zero, 0x7F
/* 0B70 */ lw     $t3, 0x0($t2)
/* 0B74 */ or     $a3, $zero, $zero
/* 0B78 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0B7C */ jalr   $t9
/* 0B80 */ nop
/* 0B84 */ lw     $gp, 0x28($sp)
/* 0B88 */ lbu    $a3, 0x5C($sp)
/* 0B8C */ lbu    $a2, 0x5D($sp)
/* 0B90 */ lbu    $a1, 0x5E($sp)
.LB94:
/* 0B94 */ sb     $a1, 0xC($s0)
/* 0B98 */ sb     $a2, 0xD($s0)
/* 0B9C */ sb     $a3, 0xE($s0)
/* 0BA0 */ lw     $ra, 0x2C($sp)
/* 0BA4 */ lw     $s0, 0x24($sp)
/* 0BA8 */ addiu  $sp, $sp, 0x68
/* 0BAC */ jr     $ra
/* 0BB0 */ nop

# type 3: hurts the player in the box every 200 frames unless his current spell is 0x1D7
glabel DFP_ForceAway_hurtUnlessSpell
/* 0BB4 */ lui    $gp, 0x0
/* 0BB8 */ ori    $gp, $gp, 0x0
/* 0BBC */ nop
/* 0BC0 */ addiu  $sp, $sp, -0x40
/* 0BC4 */ sw     $ra, 0x2C($sp)
/* 0BC8 */ sw     $gp, 0x28($sp)
/* 0BCC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0BD0 */ lw     $t0, 0xB8($a0)
/* 0BD4 */ sw     $a0, 0x40($sp)
/* 0BD8 */ jalr   $t9
/* 0BDC */ sw     $t0, 0x3C($sp)
/* 0BE0 */ lw     $a0, 0x40($sp)
/* 0BE4 */ lwc1   $f18, 0xC($v0)
/* 0BE8 */ mtc1   $zero, $f14
/* 0BEC */ lwc1   $f16, 0xC($a0)
/* 0BF0 */ lwc1   $f10, 0x10($v0)
/* 0BF4 */ lwc1   $f8, 0x10($a0)
/* 0BF8 */ sub.s  $f0, $f18, $f16
/* 0BFC */ lwc1   $f16, 0x14($v0)
/* 0C00 */ lwc1   $f18, 0x14($a0)
/* 0C04 */ sub.s  $f12, $f10, $f8
/* 0C08 */ lw     $gp, 0x28($sp)
/* 0C0C */ lw     $t0, 0x3C($sp)
/* 0C10 */ c.le.s $f0, $f14
/* 0C14 */ or     $a1, $v0, $zero
/* 0C18 */ sub.s  $f2, $f16, $f18
/* 0C1C */ or     $v1, $zero, $zero
/* 0C20 */ or     $a2, $zero, $zero
/* 0C24 */ or     $a3, $zero, $zero
/* 0C28 */ bc1f   .LC5C
/* 0C2C */ or     $t1, $zero, $zero
/* 0C30 */ lh     $t6, 0x0($t0)
/* 0C34 */ mtc1   $t6, $f4
/* 0C38 */ nop
/* 0C3C */ cvt.s.w $f6, $f4
/* 0C40 */ neg.s  $f8, $f6
/* 0C44 */ c.lt.s $f8, $f0
/* 0C48 */ nop
/* 0C4C */ bc1fl  .LC60
/* 0C50 */ c.lt.s $f14, $f0
/* 0C54 */ addiu  $v1, $zero, 0x1
/* 0C58 */ addiu  $a2, $zero, 0x1
.LC5C:
/* 0C5C */ c.lt.s $f14, $f0
.LC60:
/* 0C60 */ nop
/* 0C64 */ bc1fl  .LCA8
/* 0C68 */ c.le.s $f2, $f14
/* 0C6C */ lh     $t7, 0x0($t0)
/* 0C70 */ mtc1   $t7, $f10
/* 0C74 */ nop
/* 0C78 */ cvt.s.w $f16, $f10
/* 0C7C */ c.lt.s $f0, $f16
/* 0C80 */ nop
/* 0C84 */ bc1fl  .LCA8
/* 0C88 */ c.le.s $f2, $f14
/* 0C8C */ addiu  $v1, $v1, 0x1
/* 0C90 */ addiu  $a2, $a2, -0x1
/* 0C94 */ andi   $t8, $v1, 0xFF
/* 0C98 */ andi   $t9, $a2, 0xFF
/* 0C9C */ or     $v1, $t8, $zero
/* 0CA0 */ or     $a2, $t9, $zero
/* 0CA4 */ c.le.s $f2, $f14
.LCA8:
/* 0CA8 */ nop
/* 0CAC */ bc1fl  .LCEC
/* 0CB0 */ c.lt.s $f14, $f2
/* 0CB4 */ lh     $t2, 0x2($t0)
/* 0CB8 */ mtc1   $t2, $f18
/* 0CBC */ nop
/* 0CC0 */ cvt.s.w $f4, $f18
/* 0CC4 */ neg.s  $f6, $f4
/* 0CC8 */ c.lt.s $f6, $f2
/* 0CCC */ nop
/* 0CD0 */ bc1fl  .LCEC
/* 0CD4 */ c.lt.s $f14, $f2
/* 0CD8 */ addiu  $v1, $v1, 0x1
/* 0CDC */ andi   $t3, $v1, 0xFF
/* 0CE0 */ or     $v1, $t3, $zero
/* 0CE4 */ addiu  $t1, $zero, 0x1
/* 0CE8 */ c.lt.s $f14, $f2
.LCEC:
/* 0CEC */ nop
/* 0CF0 */ bc1fl  .LD34
/* 0CF4 */ c.le.s $f12, $f14
/* 0CF8 */ lh     $t4, 0x2($t0)
/* 0CFC */ mtc1   $t4, $f8
/* 0D00 */ nop
/* 0D04 */ cvt.s.w $f10, $f8
/* 0D08 */ c.lt.s $f2, $f10
/* 0D0C */ nop
/* 0D10 */ bc1fl  .LD34
/* 0D14 */ c.le.s $f12, $f14
/* 0D18 */ addiu  $v1, $v1, 0x1
/* 0D1C */ addiu  $t1, $t1, -0x1
/* 0D20 */ andi   $t5, $v1, 0xFF
/* 0D24 */ andi   $t6, $t1, 0xFF
/* 0D28 */ or     $v1, $t5, $zero
/* 0D2C */ or     $t1, $t6, $zero
/* 0D30 */ c.le.s $f12, $f14
.LD34:
/* 0D34 */ nop
/* 0D38 */ bc1fl  .LD78
/* 0D3C */ c.lt.s $f14, $f12
/* 0D40 */ lh     $t7, 0x4($t0)
/* 0D44 */ mtc1   $t7, $f16
/* 0D48 */ nop
/* 0D4C */ cvt.s.w $f18, $f16
/* 0D50 */ neg.s  $f4, $f18
/* 0D54 */ c.lt.s $f4, $f12
/* 0D58 */ nop
/* 0D5C */ bc1fl  .LD78
/* 0D60 */ c.lt.s $f14, $f12
/* 0D64 */ addiu  $v1, $v1, 0x1
/* 0D68 */ andi   $t8, $v1, 0xFF
/* 0D6C */ or     $v1, $t8, $zero
/* 0D70 */ addiu  $a3, $zero, 0x1
/* 0D74 */ c.lt.s $f14, $f12
.LD78:
/* 0D78 */ nop
/* 0D7C */ bc1fl  .LDC0
/* 0D80 */ lh     $v0, 0x6($t0)
/* 0D84 */ lh     $t9, 0x4($t0)
/* 0D88 */ mtc1   $t9, $f6
/* 0D8C */ nop
/* 0D90 */ cvt.s.w $f8, $f6
/* 0D94 */ c.lt.s $f12, $f8
/* 0D98 */ nop
/* 0D9C */ bc1fl  .LDC0
/* 0DA0 */ lh     $v0, 0x6($t0)
/* 0DA4 */ addiu  $v1, $v1, 0x1
/* 0DA8 */ addiu  $a3, $a3, -0x1
/* 0DAC */ andi   $t2, $v1, 0xFF
/* 0DB0 */ andi   $t3, $a3, 0xFF
/* 0DB4 */ or     $v1, $t2, $zero
/* 0DB8 */ or     $a3, $t3, $zero
/* 0DBC */ lh     $v0, 0x6($t0)
.LDC0:
/* 0DC0 */ bltzl  $v0, .LDE8
/* 0DC4 */ addiu  $at, $zero, 0x3
/* 0DC8 */ lw     $at, GOT_D_8008C958($gp)
/* 0DCC */ lwc1   $f10, 0x0($at)
/* 0DD0 */ trunc.w.s $f16, $f10
/* 0DD4 */ mfc1   $t7, $f16
/* 0DD8 */ nop
/* 0DDC */ subu   $t8, $v0, $t7
/* 0DE0 */ sh     $t8, 0x6($t0)
/* 0DE4 */ addiu  $at, $zero, 0x3
.LDE8:
/* 0DE8 */ bnel   $v1, $at, .LF54
/* 0DEC */ sb     $a2, 0xC($t0)
/* 0DF0 */ lh     $t9, 0x6($t0)
/* 0DF4 */ bgtzl  $t9, .LF54
/* 0DF8 */ sb     $a2, 0xC($t0)
/* 0DFC */ sw     $a1, 0x38($sp)
/* 0E00 */ sb     $a2, 0x36($sp)
/* 0E04 */ sb     $a3, 0x35($sp)
/* 0E08 */ sw     $t0, 0x3C($sp)
/* 0E0C */ sb     $t1, 0x34($sp)
/* 0E10 */ lw     $t2, 0x68($a1)
/* 0E14 */ or     $a0, $a1, $zero
/* 0E18 */ lw     $t3, 0x0($t2)
/* 0E1C */ lw     $t9, 0xCC($t3)
/* 0E20 */ jalr   $t9
/* 0E24 */ nop
/* 0E28 */ addiu  $at, $zero, 0x1D7
/* 0E2C */ lw     $gp, 0x28($sp)
/* 0E30 */ bne    $v0, $at, .LEDC
/* 0E34 */ lw     $t0, 0x3C($sp)
/* 0E38 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E3C */ addiu  $a0, $zero, 0x468
/* 0E40 */ addiu  $a1, $zero, 0x1
/* 0E44 */ jalr   $t9
/* 0E48 */ sw     $t0, 0x3C($sp)
/* 0E4C */ lw     $gp, 0x28($sp)
/* 0E50 */ sw     $zero, 0x10($sp)
/* 0E54 */ sw     $zero, 0x14($sp)
/* 0E58 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0E5C */ sw     $zero, 0x18($sp)
/* 0E60 */ lw     $a0, 0x38($sp)
/* 0E64 */ lw     $t4, 0x0($t4)
/* 0E68 */ addiu  $a1, $zero, 0xB47
/* 0E6C */ addiu  $a2, $zero, 0x7F
/* 0E70 */ lw     $t5, 0x0($t4)
/* 0E74 */ or     $a3, $zero, $zero
/* 0E78 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0E7C */ jalr   $t9
/* 0E80 */ nop
/* 0E84 */ lw     $gp, 0x28($sp)
/* 0E88 */ addiu  $t6, $zero, -0x1
/* 0E8C */ sw     $t6, 0x10($sp)
/* 0E90 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0E94 */ sw     $zero, 0x14($sp)
/* 0E98 */ lw     $a0, 0x38($sp)
/* 0E9C */ lw     $t7, 0x0($t7)
/* 0EA0 */ addiu  $a1, $zero, 0x397
/* 0EA4 */ or     $a2, $zero, $zero
/* 0EA8 */ lw     $t8, 0x0($t7)
/* 0EAC */ addiu  $a3, $zero, 0x2
/* 0EB0 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0EB4 */ jalr   $t9
/* 0EB8 */ nop
/* 0EBC */ lw     $t0, 0x3C($sp)
/* 0EC0 */ lw     $gp, 0x28($sp)
/* 0EC4 */ addiu  $t2, $zero, 0xC8
/* 0EC8 */ sh     $t2, 0x6($t0)
/* 0ECC */ lbu    $a2, 0x36($sp)
/* 0ED0 */ lbu    $a3, 0x35($sp)
/* 0ED4 */ b      .LF50
/* 0ED8 */ lbu    $t1, 0x34($sp)
.LEDC:
/* 0EDC */ lw     $t9, GOT_objAddHit($gp)
/* 0EE0 */ lw     $a0, 0x38($sp)
/* 0EE4 */ or     $a1, $zero, $zero
/* 0EE8 */ addiu  $a2, $zero, 0x13
/* 0EEC */ addiu  $a3, $zero, 0x2
/* 0EF0 */ sw     $zero, 0x10($sp)
/* 0EF4 */ jalr   $t9
/* 0EF8 */ sw     $t0, 0x3C($sp)
/* 0EFC */ lw     $gp, 0x28($sp)
/* 0F00 */ sw     $zero, 0x10($sp)
/* 0F04 */ sw     $zero, 0x14($sp)
/* 0F08 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0F0C */ sw     $zero, 0x18($sp)
/* 0F10 */ lw     $a0, 0x38($sp)
/* 0F14 */ lw     $t3, 0x0($t3)
/* 0F18 */ addiu  $a1, $zero, 0xB47
/* 0F1C */ addiu  $a2, $zero, 0x7F
/* 0F20 */ lw     $t4, 0x0($t3)
/* 0F24 */ or     $a3, $zero, $zero
/* 0F28 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0F2C */ jalr   $t9
/* 0F30 */ nop
/* 0F34 */ lw     $t0, 0x3C($sp)
/* 0F38 */ lw     $gp, 0x28($sp)
/* 0F3C */ addiu  $t5, $zero, 0xC8
/* 0F40 */ sh     $t5, 0x6($t0)
/* 0F44 */ lbu    $a2, 0x36($sp)
/* 0F48 */ lbu    $a3, 0x35($sp)
/* 0F4C */ lbu    $t1, 0x34($sp)
.LF50:
/* 0F50 */ sb     $a2, 0xC($t0)
.LF54:
/* 0F54 */ sb     $a3, 0xD($t0)
/* 0F58 */ sb     $t1, 0xE($t0)
/* 0F5C */ lw     $ra, 0x2C($sp)
/* 0F60 */ addiu  $sp, $sp, 0x40
/* 0F64 */ jr     $ra
/* 0F68 */ nop
/* 0F6C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
