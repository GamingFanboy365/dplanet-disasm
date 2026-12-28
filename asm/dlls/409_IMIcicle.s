# DLL 409 (id 0x80C8): IMIcicle (objects: IMIcicle)
# text 0xA30, rodata 0x10, data 0x0, bss 0x10
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   IMIcicle_ctor
dll_dtor   IMIcicle_dtor
dll_export IMIcicle_setup  # 0
dll_export IMIcicle_control  # 1
dll_export IMIcicle_update  # 2
dll_export IMIcicle_print  # 3
dll_export IMIcicle_free  # 4
dll_export IMIcicle_getModelFlags  # 5
dll_export IMIcicle_getStateSize  # 6
dll_header_end

dll_got
got_import dllFree, 0x10
got_import dllLoad, 0x14
got_import shadowMarkChanged, 0x18
got_import objGetPlayer, 0x1C
got_import vec3fDistance, 0x20
got_import bitTableGet, 0x24
got_import D_8008C950, 0x28
got_import gDLL_amsfx, 0x2C
got_import D_8008C958, 0x30
got_import objDrawModel, 0x34
got_import hitTrackGetHeights, 0x38
got_import vec3fDistanceXZ, 0x3C
dll_gp_relocs
    .word IMIcicle_ctor
    .word IMIcicle_dtor
    .word IMIcicle_setup
    .word IMIcicle_control
    .word IMIcicle_print
    .word IMIcicle_free
    .word IMIcicle_findFloor
    .word IMIcicle_isUnder
dll_data_relocs
dll_got_end

dll_text

glabel IMIcicle_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $at, GOT_bss($gp)
/* 0014 */ sw     $zero, %lo(bss_0)($at)
/* 0018 */ jr     $ra
/* 001C */ nop

glabel IMIcicle_dtor
/* 0020 */ lui    $gp, 0x0
/* 0024 */ ori    $gp, $gp, 0x0
/* 0028 */ nop
/* 002C */ addiu  $sp, $sp, -0x20
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ lw     $a0, GOT_bss($gp)
/* 0040 */ lw     $a0, %lo(bss_0)($a0)
/* 0044 */ beqz   $a0, .L5C
/* 0048 */ nop
/* 004C */ lw     $t9, GOT_dllFree($gp)
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $gp, 0x18($sp)
.L5C:
/* 005C */ lw     $at, GOT_bss($gp)
/* 0060 */ lw     $ra, 0x1C($sp)
/* 0064 */ sw     $zero, %lo(bss_0)($at)
/* 0068 */ jr     $ra
/* 006C */ addiu  $sp, $sp, 0x20

# export 0
glabel IMIcicle_setup
/* 0070 */ lui    $gp, 0x0
/* 0074 */ ori    $gp, $gp, 0x0
/* 0078 */ nop
/* 007C */ sw     $a2, 0x8($sp)
/* 0080 */ lw     $v0, 0xB8($a0)
/* 0084 */ lui    $at, 0x4F80
/* 0088 */ sb     $zero, 0xC($v0)
/* 008C */ lwc1   $f4, 0x10($a0)
/* 0090 */ swc1   $f4, 0x4($v0)
/* 0094 */ lh     $t6, 0x1E($a1)
/* 0098 */ sh     $t6, 0x10($v0)
/* 009C */ lbu    $t7, 0x1B($a1)
/* 00A0 */ mtc1   $t7, $f6
/* 00A4 */ bgez   $t7, .LB8
/* 00A8 */ cvt.s.w $f8, $f6
/* 00AC */ mtc1   $at, $f10
/* 00B0 */ nop
/* 00B4 */ add.s  $f8, $f8, $f10
.LB8:
/* 00B8 */ lui    $at, 0x42FE
/* 00BC */ mtc1   $at, $f16
/* 00C0 */ lw     $v1, 0x54($a0)
/* 00C4 */ div.s  $f18, $f8, $f16
/* 00C8 */ beqz   $v1, .L144
/* 00CC */ swc1   $f18, 0x8($a0)
/* 00D0 */ lh     $t8, 0x52($v1)
/* 00D4 */ lwc1   $f10, 0x8($a0)
/* 00D8 */ lh     $t1, 0x56($v1)
/* 00DC */ mtc1   $t8, $f4
/* 00E0 */ lh     $t4, 0x54($v1)
/* 00E4 */ mtc1   $t1, $f18
/* 00E8 */ cvt.s.w $f6, $f4
/* 00EC */ lh     $t7, 0x58($v1)
/* 00F0 */ andi   $t8, $t7, 0xFFFE
/* 00F4 */ cvt.s.w $f4, $f18
/* 00F8 */ mul.s  $f8, $f6, $f10
/* 00FC */ trunc.w.s $f16, $f8
/* 0100 */ mfc1   $t0, $f16
/* 0104 */ mtc1   $t4, $f16
/* 0108 */ sh     $t0, 0x52($v1)
/* 010C */ lwc1   $f6, 0x8($a0)
/* 0110 */ cvt.s.w $f18, $f16
/* 0114 */ mul.s  $f10, $f4, $f6
/* 0118 */ trunc.w.s $f8, $f10
/* 011C */ mfc1   $t3, $f8
/* 0120 */ nop
/* 0124 */ sh     $t3, 0x56($v1)
/* 0128 */ lwc1   $f4, 0x8($a0)
/* 012C */ sh     $t8, 0x58($v1)
/* 0130 */ mul.s  $f6, $f18, $f4
/* 0134 */ trunc.w.s $f10, $f6
/* 0138 */ mfc1   $t6, $f10
/* 013C */ nop
/* 0140 */ sh     $t6, 0x54($v1)
.L144:
/* 0144 */ lw     $v0, 0x64($a0)
/* 0148 */ beqz   $v0, .L184
/* 014C */ nop
/* 0150 */ lw     $t9, 0x30($v0)
/* 0154 */ lwc1   $f18, 0x0($v0)
/* 0158 */ ori    $t0, $t9, 0xB0
/* 015C */ sw     $t0, 0x30($v0)
/* 0160 */ ori    $t2, $t0, 0xC00
/* 0164 */ sw     $t2, 0x30($v0)
/* 0168 */ lwc1   $f8, 0xC($a0)
/* 016C */ swc1   $f8, 0x20($v0)
/* 0170 */ lwc1   $f16, 0x14($a0)
/* 0174 */ swc1   $f16, 0x28($v0)
/* 0178 */ lwc1   $f4, 0x8($a0)
/* 017C */ mul.s  $f6, $f18, $f4
/* 0180 */ swc1   $f6, 0x0($v0)
.L184:
/* 0184 */ jr     $ra
/* 0188 */ nop

# export 1
glabel IMIcicle_control
/* 018C */ lui    $gp, 0x0
/* 0190 */ ori    $gp, $gp, 0x0
/* 0194 */ nop
/* 0198 */ addiu  $sp, $sp, -0x60
/* 019C */ sw     $s0, 0x24($sp)
/* 01A0 */ or     $s0, $a0, $zero
/* 01A4 */ sw     $ra, 0x2C($sp)
/* 01A8 */ sw     $gp, 0x28($sp)
/* 01AC */ lw     $t6, 0x64($s0)
/* 01B0 */ lw     $t8, GOT_bss($gp)
/* 01B4 */ lw     $v1, 0xB8($s0)
/* 01B8 */ lw     $t0, 0x54($s0)
/* 01BC */ lw     $t8, %lo(bss_0)($t8)
/* 01C0 */ sw     $t6, 0x48($sp)
/* 01C4 */ lw     $t7, 0x4C($s0)
/* 01C8 */ addiu  $a0, $zero, 0x1003
/* 01CC */ bnez   $t8, .L1FC
/* 01D0 */ sw     $t7, 0x40($sp)
/* 01D4 */ lw     $t9, GOT_dllLoad($gp)
/* 01D8 */ addiu  $a1, $zero, 0x1
/* 01DC */ sw     $v1, 0x50($sp)
/* 01E0 */ jalr   $t9
/* 01E4 */ sw     $t0, 0x4C($sp)
/* 01E8 */ lw     $gp, 0x28($sp)
/* 01EC */ lw     $v1, 0x50($sp)
/* 01F0 */ lw     $t0, 0x4C($sp)
/* 01F4 */ lw     $at, GOT_bss($gp)
/* 01F8 */ sw     $v0, %lo(bss_0)($at)
.L1FC:
/* 01FC */ lbu    $t9, 0xE($v1)
/* 0200 */ lw     $t4, 0x48($sp)
/* 0204 */ bnez   $t9, .L260
/* 0208 */ nop
/* 020C */ lw     $t9, GOT_text($gp)
/* 0210 */ or     $a0, $s0, $zero
/* 0214 */ sw     $v1, 0x50($sp)
/* 0218 */ addiu  $t9, $t9, %lo(IMIcicle_findFloor)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $v1, 0x50($sp)
/* 0228 */ lw     $gp, 0x28($sp)
/* 022C */ lbu    $t2, 0xE($v1)
/* 0230 */ swc1   $f0, 0x0($v1)
/* 0234 */ lw     $t3, 0x48($sp)
/* 0238 */ beql   $t2, $zero, .L73C
/* 023C */ lw     $ra, 0x2C($sp)
/* 0240 */ lwc1   $f4, 0x0($v1)
/* 0244 */ or     $a0, $s0, $zero
/* 0248 */ swc1   $f4, 0x24($t3)
/* 024C */ lw     $t9, GOT_shadowMarkChanged($gp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ b      .L738
/* 025C */ lw     $gp, 0x28($sp)
.L260:
/* 0260 */ beql   $t4, $zero, .L404
/* 0264 */ lw     $t3, 0x40($sp)
/* 0268 */ lwc1   $f0, 0x0($v1)
/* 026C */ lwc1   $f6, 0x10($s0)
/* 0270 */ lwc1   $f10, 0x4($v1)
/* 0274 */ lui    $at, 0x3F80
/* 0278 */ sub.s  $f8, $f6, $f0
/* 027C */ mtc1   $at, $f2
/* 0280 */ sub.s  $f16, $f10, $f0
/* 0284 */ div.s  $f12, $f8, $f16
/* 0288 */ c.lt.s $f2, $f12
/* 028C */ nop
/* 0290 */ bc1fl  .L2A4
/* 0294 */ mtc1   $zero, $f18
/* 0298 */ b      .L2C0
/* 029C */ mov.s  $f12, $f2
/* 02A0 */ mtc1   $zero, $f18
.L2A4:
/* 02A4 */ nop
/* 02A8 */ c.lt.s $f12, $f18
/* 02AC */ nop
/* 02B0 */ bc1fl  .L2C4
/* 02B4 */ sub.s  $f12, $f2, $f12
/* 02B8 */ mtc1   $zero, $f12
/* 02BC */ nop
.L2C0:
/* 02C0 */ sub.s  $f12, $f2, $f12
.L2C4:
/* 02C4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 02C8 */ sw     $v1, 0x50($sp)
/* 02CC */ sw     $t0, 0x4C($sp)
/* 02D0 */ jalr   $t9
/* 02D4 */ swc1   $f12, 0x58($sp)
/* 02D8 */ lw     $gp, 0x28($sp)
/* 02DC */ lw     $v1, 0x50($sp)
/* 02E0 */ lw     $t0, 0x4C($sp)
/* 02E4 */ beqz   $v0, .L35C
/* 02E8 */ lwc1   $f12, 0x58($sp)
/* 02EC */ lw     $t9, GOT_vec3fDistance($gp)
/* 02F0 */ addiu  $a0, $s0, 0x18
/* 02F4 */ addiu  $a1, $v0, 0x18
/* 02F8 */ sw     $v1, 0x50($sp)
/* 02FC */ sw     $t0, 0x4C($sp)
/* 0300 */ jalr   $t9
/* 0304 */ swc1   $f12, 0x58($sp)
/* 0308 */ lui    $at, 0x43AF
/* 030C */ mtc1   $at, $f14
/* 0310 */ lw     $gp, 0x28($sp)
/* 0314 */ lw     $v1, 0x50($sp)
/* 0318 */ c.lt.s $f14, $f0
/* 031C */ lw     $t0, 0x4C($sp)
/* 0320 */ lwc1   $f12, 0x58($sp)
/* 0324 */ mov.s  $f2, $f0
/* 0328 */ bc1f   .L338
/* 032C */ lui    $at, 0x437A
/* 0330 */ b      .L368
/* 0334 */ mov.s  $f2, $f14
.L338:
/* 0338 */ mtc1   $at, $f4
/* 033C */ lui    $at, 0x437A
/* 0340 */ c.lt.s $f0, $f4
/* 0344 */ nop
/* 0348 */ bc1fl  .L36C
/* 034C */ lui    $at, 0x437A
/* 0350 */ mtc1   $at, $f2
/* 0354 */ b      .L36C
/* 0358 */ lui    $at, 0x437A
.L35C:
/* 035C */ lui    $at, 0x43AF
/* 0360 */ mtc1   $at, $f2
/* 0364 */ nop
.L368:
/* 0368 */ lui    $at, 0x437A
.L36C:
/* 036C */ mtc1   $at, $f6
/* 0370 */ lui    $at, 0x42C8
/* 0374 */ mtc1   $at, $f8
/* 0378 */ sub.s  $f10, $f2, $f6
/* 037C */ lbu    $t5, 0x37($s0)
/* 0380 */ lui    $at, 0x3F80
/* 0384 */ mtc1   $at, $f16
/* 0388 */ div.s  $f2, $f10, $f8
/* 038C */ mtc1   $t5, $f18
/* 0390 */ lui    $at, 0x4F80
/* 0394 */ cvt.s.w $f4, $f18
/* 0398 */ bgez   $t5, .L3AC
/* 039C */ sub.s  $f2, $f16, $f2
/* 03A0 */ mtc1   $at, $f6
/* 03A4 */ nop
/* 03A8 */ add.s  $f4, $f4, $f6
.L3AC:
/* 03AC */ lui    $at, 0x437F
/* 03B0 */ mtc1   $at, $f10
/* 03B4 */ lui    $at, 0x42F0
/* 03B8 */ mtc1   $at, $f16
/* 03BC */ div.s  $f8, $f4, $f10
/* 03C0 */ lw     $t2, 0x48($sp)
/* 03C4 */ mul.s  $f18, $f16, $f12
/* 03C8 */ trunc.w.s $f6, $f18
/* 03CC */ mfc1   $t7, $f6
/* 03D0 */ nop
/* 03D4 */ addiu  $t8, $t7, 0x40
/* 03D8 */ mtc1   $t8, $f4
/* 03DC */ nop
/* 03E0 */ cvt.s.w $f10, $f4
/* 03E4 */ mul.s  $f16, $f10, $f2
/* 03E8 */ nop
/* 03EC */ mul.s  $f18, $f16, $f8
/* 03F0 */ trunc.w.s $f6, $f18
/* 03F4 */ mfc1   $v0, $f6
/* 03F8 */ nop
/* 03FC */ sb     $v0, 0x40($t2)
/* 0400 */ lw     $t3, 0x40($sp)
.L404:
/* 0404 */ addiu  $at, $zero, -0x1
/* 0408 */ lh     $a0, 0x1C($t3)
/* 040C */ beql   $a0, $at, .L43C
/* 0410 */ lbu    $v0, 0xC($v1)
/* 0414 */ lw     $t9, GOT_bitTableGet($gp)
/* 0418 */ sw     $v1, 0x50($sp)
/* 041C */ sw     $t0, 0x4C($sp)
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $gp, 0x28($sp)
/* 042C */ lw     $v1, 0x50($sp)
/* 0430 */ beqz   $v0, .L738
/* 0434 */ lw     $t0, 0x4C($sp)
/* 0438 */ lbu    $v0, 0xC($v1)
.L43C:
/* 043C */ addiu  $t1, $zero, 0x1
/* 0440 */ beqz   $v0, .L46C
/* 0444 */ nop
/* 0448 */ beq    $v0, $t1, .L4D8
/* 044C */ addiu  $at, $zero, 0x2
/* 0450 */ beq    $v0, $at, .L650
/* 0454 */ addiu  $t6, $zero, 0xD
/* 0458 */ addiu  $at, $zero, 0x3
/* 045C */ beql   $v0, $at, .L668
/* 0460 */ lw     $t7, 0x48($t0)
/* 0464 */ b      .L668
/* 0468 */ lw     $t7, 0x48($t0)
.L46C:
/* 046C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0470 */ sw     $v1, 0x50($sp)
/* 0474 */ sw     $t0, 0x4C($sp)
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lw     $gp, 0x28($sp)
/* 0484 */ or     $a0, $s0, $zero
/* 0488 */ or     $a1, $v0, $zero
/* 048C */ lw     $t9, GOT_text($gp)
/* 0490 */ addiu  $t9, $t9, %lo(IMIcicle_isUnder)
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lw     $gp, 0x28($sp)
/* 04A0 */ lw     $v1, 0x50($sp)
/* 04A4 */ beqz   $v0, .L664
/* 04A8 */ lw     $t0, 0x4C($sp)
/* 04AC */ lw     $t5, GOT_D_8008C950($gp)
/* 04B0 */ lh     $t4, 0x10($v1)
/* 04B4 */ addiu  $t8, $zero, 0x1
/* 04B8 */ lbu    $t5, 0x0($t5)
/* 04BC */ subu   $t6, $t4, $t5
/* 04C0 */ sh     $t6, 0x10($v1)
/* 04C4 */ lh     $t7, 0x10($v1)
/* 04C8 */ bgtzl  $t7, .L668
/* 04CC */ lw     $t7, 0x48($t0)
/* 04D0 */ b      .L664
/* 04D4 */ sb     $t8, 0xC($v1)
.L4D8:
/* 04D8 */ lbu    $t9, 0xD($v1)
/* 04DC */ addiu  $t2, $zero, 0x1
/* 04E0 */ bnel   $t9, $zero, .L5D0
/* 04E4 */ addiu  $v0, $zero, 0x10
/* 04E8 */ mtc1   $zero, $f4
/* 04EC */ sb     $t2, 0xD($v1)
/* 04F0 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 04F4 */ swc1   $f4, 0x28($s0)
/* 04F8 */ sw     $t0, 0x4C($sp)
/* 04FC */ lw     $t3, 0x0($t3)
/* 0500 */ sw     $v1, 0x50($sp)
/* 0504 */ sw     $zero, 0x18($sp)
/* 0508 */ sw     $zero, 0x14($sp)
/* 050C */ sw     $zero, 0x10($sp)
/* 0510 */ lw     $t4, 0x0($t3)
/* 0514 */ or     $a0, $s0, $zero
/* 0518 */ addiu  $a1, $zero, 0x50E
/* 051C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0520 */ addiu  $a2, $zero, 0x7F
/* 0524 */ or     $a3, $zero, $zero
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $v1, 0x50($sp)
/* 0534 */ lw     $gp, 0x28($sp)
/* 0538 */ lw     $t0, 0x4C($sp)
/* 053C */ lw     $a0, 0x8($v1)
/* 0540 */ beqz   $a0, .L574
/* 0544 */ nop
/* 0548 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 054C */ sw     $v1, 0x50($sp)
/* 0550 */ sw     $t0, 0x4C($sp)
/* 0554 */ lw     $t5, 0x0($t5)
/* 0558 */ lw     $t6, 0x0($t5)
/* 055C */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0560 */ jalr   $t9
/* 0564 */ nop
/* 0568 */ lw     $gp, 0x28($sp)
/* 056C */ lw     $v1, 0x50($sp)
/* 0570 */ lw     $t0, 0x4C($sp)
.L574:
/* 0574 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0578 */ sw     $zero, 0x10($sp)
/* 057C */ sw     $zero, 0x14($sp)
/* 0580 */ lw     $t7, 0x0($t7)
/* 0584 */ sw     $zero, 0x18($sp)
/* 0588 */ sw     $v1, 0x50($sp)
/* 058C */ sw     $t0, 0x4C($sp)
/* 0590 */ lw     $t8, 0x0($t7)
/* 0594 */ or     $a0, $s0, $zero
/* 0598 */ addiu  $a1, $zero, 0x50F
/* 059C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 05A0 */ addiu  $a2, $zero, 0x7F
/* 05A4 */ addiu  $a3, $v1, 0x8
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lw     $t0, 0x4C($sp)
/* 05B4 */ lw     $gp, 0x28($sp)
/* 05B8 */ lw     $v1, 0x50($sp)
/* 05BC */ lh     $t2, 0x58($t0)
/* 05C0 */ addiu  $t1, $zero, 0x1
/* 05C4 */ ori    $t3, $t2, 0x1
/* 05C8 */ sh     $t3, 0x58($t0)
/* 05CC */ addiu  $v0, $zero, 0x10
.L5D0:
/* 05D0 */ lw     $a0, GOT_D_8008C958($gp)
/* 05D4 */ lw     $at, GOT_ro($gp)
/* 05D8 */ addiu  $t4, $zero, 0xD
/* 05DC */ sw     $v0, 0x40($t0)
/* 05E0 */ sw     $v0, 0x44($t0)
/* 05E4 */ sb     $t1, 0x60($t0)
/* 05E8 */ sb     $t4, 0x5F($t0)
/* 05EC */ lwc1   $f16, 0x0($a0)
/* 05F0 */ lwc1   $f10, %lo(ro_0)($at)
/* 05F4 */ lwc1   $f18, 0x28($s0)
/* 05F8 */ lui    $at, 0x41A0
/* 05FC */ mul.s  $f8, $f10, $f16
/* 0600 */ addiu  $t5, $zero, 0x2
/* 0604 */ add.s  $f6, $f18, $f8
/* 0608 */ lwc1   $f18, 0x10($s0)
/* 060C */ swc1   $f6, 0x28($s0)
/* 0610 */ lwc1   $f4, 0x28($s0)
/* 0614 */ lwc1   $f10, 0x0($a0)
/* 0618 */ mul.s  $f16, $f4, $f10
/* 061C */ mtc1   $at, $f4
/* 0620 */ add.s  $f8, $f18, $f16
/* 0624 */ swc1   $f8, 0x10($s0)
/* 0628 */ lwc1   $f6, 0x0($v1)
/* 062C */ lwc1   $f10, 0x10($s0)
/* 0630 */ add.s  $f0, $f6, $f4
/* 0634 */ c.lt.s $f10, $f0
/* 0638 */ nop
/* 063C */ bc1fl  .L668
/* 0640 */ lw     $t7, 0x48($t0)
/* 0644 */ swc1   $f0, 0x10($s0)
/* 0648 */ b      .L664
/* 064C */ sb     $t5, 0xC($v1)
.L650:
/* 0650 */ addiu  $v0, $zero, 0x10
/* 0654 */ sw     $v0, 0x40($t0)
/* 0658 */ sw     $v0, 0x44($t0)
/* 065C */ sb     $t1, 0x60($t0)
/* 0660 */ sb     $t6, 0x5F($t0)
.L664:
/* 0664 */ lw     $t7, 0x48($t0)
.L668:
/* 0668 */ beql   $t7, $zero, .L72C
/* 066C */ mtc1   $zero, $f0
/* 0670 */ lh     $t8, 0x58($t0)
/* 0674 */ addiu  $t2, $zero, 0x3
/* 0678 */ addiu  $a3, $v1, 0x8
/* 067C */ andi   $t9, $t8, 0xFFFE
/* 0680 */ sh     $t9, 0x58($t0)
/* 0684 */ lw     $a0, 0x8($v1)
/* 0688 */ sb     $t2, 0xC($v1)
/* 068C */ beqz   $a0, .L6B8
/* 0690 */ nop
/* 0694 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0698 */ sw     $a3, 0x30($sp)
/* 069C */ lw     $t3, 0x0($t3)
/* 06A0 */ lw     $t4, 0x0($t3)
/* 06A4 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 06A8 */ jalr   $t9
/* 06AC */ nop
/* 06B0 */ lw     $gp, 0x28($sp)
/* 06B4 */ lw     $a3, 0x30($sp)
.L6B8:
/* 06B8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 06BC */ sw     $zero, 0x10($sp)
/* 06C0 */ sw     $zero, 0x14($sp)
/* 06C4 */ lw     $t5, 0x0($t5)
/* 06C8 */ sw     $zero, 0x18($sp)
/* 06CC */ or     $a0, $s0, $zero
/* 06D0 */ lw     $t6, 0x0($t5)
/* 06D4 */ addiu  $a1, $zero, 0x510
/* 06D8 */ addiu  $a2, $zero, 0x7F
/* 06DC */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ lw     $gp, 0x28($sp)
/* 06EC */ addiu  $t7, $zero, -0x1
/* 06F0 */ sw     $t7, 0x10($sp)
/* 06F4 */ lw     $t8, GOT_bss($gp)
/* 06F8 */ sw     $zero, 0x14($sp)
/* 06FC */ lui    $a3, 0x1000
/* 0700 */ lw     $t8, %lo(bss_0)($t8)
/* 0704 */ ori    $a3, $a3, 0x2
/* 0708 */ or     $a0, $s0, $zero
/* 070C */ lw     $t2, 0x0($t8)
/* 0710 */ addiu  $a1, $zero, 0xE
/* 0714 */ or     $a2, $zero, $zero
/* 0718 */ lw     $t9, 0x4($t2)
/* 071C */ jalr   $t9
/* 0720 */ nop
/* 0724 */ lw     $gp, 0x28($sp)
/* 0728 */ mtc1   $zero, $f0
.L72C:
/* 072C */ nop
/* 0730 */ swc1   $f0, 0x24($s0)
/* 0734 */ swc1   $f0, 0x2C($s0)
.L738:
/* 0738 */ lw     $ra, 0x2C($sp)
.L73C:
/* 073C */ lw     $s0, 0x24($sp)
/* 0740 */ addiu  $sp, $sp, 0x60
/* 0744 */ jr     $ra
/* 0748 */ nop

# export 2
glabel IMIcicle_update
/* 074C */ sw     $a0, 0x0($sp)
/* 0750 */ jr     $ra
/* 0754 */ nop

# export 3
glabel IMIcicle_print
/* 0758 */ lui    $gp, 0x0
/* 075C */ ori    $gp, $gp, 0x0
/* 0760 */ nop
/* 0764 */ addiu  $sp, $sp, -0x28
/* 0768 */ sw     $ra, 0x24($sp)
/* 076C */ sw     $gp, 0x20($sp)
/* 0770 */ lw     $v0, 0xB8($a0)
/* 0774 */ addiu  $at, $zero, 0x3
/* 0778 */ lb     $t7, 0x3F($sp)
/* 077C */ lbu    $t6, 0xC($v0)
/* 0780 */ beql   $t6, $at, .L7B0
/* 0784 */ lw     $ra, 0x24($sp)
/* 0788 */ beqz   $t7, .L7AC
/* 078C */ lw     $t8, 0x38($sp)
/* 0790 */ lw     $t9, GOT_objDrawModel($gp)
/* 0794 */ lui    $at, 0x3F80
/* 0798 */ mtc1   $at, $f18
/* 079C */ sw     $t8, 0x10($sp)
/* 07A0 */ jalr   $t9
/* 07A4 */ swc1   $f18, 0x14($sp)
/* 07A8 */ lw     $gp, 0x20($sp)
.L7AC:
/* 07AC */ lw     $ra, 0x24($sp)
.L7B0:
/* 07B0 */ addiu  $sp, $sp, 0x28
/* 07B4 */ jr     $ra
/* 07B8 */ nop

# export 4
glabel IMIcicle_free
/* 07BC */ lui    $gp, 0x0
/* 07C0 */ ori    $gp, $gp, 0x0
/* 07C4 */ nop
/* 07C8 */ addiu  $sp, $sp, -0x20
/* 07CC */ sw     $ra, 0x1C($sp)
/* 07D0 */ sw     $gp, 0x18($sp)
/* 07D4 */ sw     $a1, 0x24($sp)
/* 07D8 */ lw     $v0, 0xB8($a0)
/* 07DC */ lw     $a1, 0x8($v0)
/* 07E0 */ beql   $a1, $zero, .L80C
/* 07E4 */ lw     $ra, 0x1C($sp)
/* 07E8 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 07EC */ or     $a0, $a1, $zero
/* 07F0 */ lw     $t6, 0x0($t6)
/* 07F4 */ lw     $t7, 0x0($t6)
/* 07F8 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 07FC */ jalr   $t9
/* 0800 */ nop
/* 0804 */ lw     $gp, 0x18($sp)
/* 0808 */ lw     $ra, 0x1C($sp)
.L80C:
/* 080C */ addiu  $sp, $sp, 0x20
/* 0810 */ jr     $ra
/* 0814 */ nop

# export 5
glabel IMIcicle_getModelFlags
/* 0818 */ sw     $a0, 0x0($sp)
/* 081C */ or     $v0, $zero, $zero
/* 0820 */ jr     $ra
/* 0824 */ nop

# export 6
glabel IMIcicle_getStateSize
/* 0828 */ sw     $a0, 0x0($sp)
/* 082C */ sw     $a1, 0x4($sp)
/* 0830 */ addiu  $v0, $zero, 0x14
/* 0834 */ jr     $ra
/* 0838 */ nop

# Height of the next ground more than 20 units below, sets flag 0x0E.
glabel IMIcicle_findFloor
/* 083C */ lui    $gp, 0x0
/* 0840 */ ori    $gp, $gp, 0x0
/* 0844 */ nop
/* 0848 */ addiu  $sp, $sp, -0x60
/* 084C */ sw     $s0, 0x24($sp)
/* 0850 */ or     $s0, $a0, $zero
/* 0854 */ sw     $ra, 0x2C($sp)
/* 0858 */ sw     $gp, 0x28($sp)
/* 085C */ lw     $t6, 0xB8($s0)
/* 0860 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0864 */ addiu  $t7, $sp, 0x3C
/* 0868 */ sw     $t6, 0x38($sp)
/* 086C */ lw     $a3, 0x14($s0)
/* 0870 */ lw     $a2, 0x10($s0)
/* 0874 */ lw     $a1, 0xC($s0)
/* 0878 */ sw     $zero, 0x18($sp)
/* 087C */ sw     $zero, 0x14($sp)
/* 0880 */ sw     $t7, 0x10($sp)
/* 0884 */ jalr   $t9
/* 0888 */ or     $a0, $s0, $zero
/* 088C */ lw     $gp, 0x28($sp)
/* 0890 */ or     $a1, $v0, $zero
/* 0894 */ addiu  $a0, $zero, -0x1
/* 0898 */ lw     $at, GOT_ro($gp)
/* 089C */ or     $v1, $zero, $zero
/* 08A0 */ blez   $v0, .L8FC
/* 08A4 */ lwc1   $f2, %lo(ro_4)($at)
/* 08A8 */ lui    $at, 0x41A0
/* 08AC */ mtc1   $at, $f14
/* 08B0 */ lwc1   $f12, 0x10($s0)
/* 08B4 */ lw     $v0, 0x3C($sp)
.L8B8:
/* 08B8 */ lw     $t8, 0x0($v0)
/* 08BC */ lwc1   $f4, 0x0($t8)
/* 08C0 */ sub.s  $f0, $f12, $f4
/* 08C4 */ c.lt.s $f14, $f0
/* 08C8 */ nop
/* 08CC */ bc1fl  .L8F0
/* 08D0 */ addiu  $v1, $v1, 0x1
/* 08D4 */ c.lt.s $f0, $f2
/* 08D8 */ nop
/* 08DC */ bc1fl  .L8F0
/* 08E0 */ addiu  $v1, $v1, 0x1
/* 08E4 */ mov.s  $f2, $f0
/* 08E8 */ or     $a0, $v1, $zero
/* 08EC */ addiu  $v1, $v1, 0x1
.L8F0:
/* 08F0 */ slt    $at, $v1, $a1
/* 08F4 */ bnez   $at, .L8B8
/* 08F8 */ addiu  $v0, $v0, 0x4
.L8FC:
/* 08FC */ addiu  $at, $zero, -0x1
/* 0900 */ beq    $a0, $at, .L928
/* 0904 */ lw     $t0, 0x38($sp)
/* 0908 */ addiu  $t9, $zero, 0x1
/* 090C */ sb     $t9, 0xE($t0)
/* 0910 */ lw     $t1, 0x3C($sp)
/* 0914 */ sll    $t2, $a0, 2
/* 0918 */ addu   $t3, $t1, $t2
/* 091C */ lw     $t4, 0x0($t3)
/* 0920 */ b      .L92C
/* 0924 */ lwc1   $f0, 0x0($t4)
.L928:
/* 0928 */ lwc1   $f0, 0x10($s0)
.L92C:
/* 092C */ lw     $ra, 0x2C($sp)
/* 0930 */ lw     $s0, 0x24($sp)
/* 0934 */ addiu  $sp, $sp, 0x60
/* 0938 */ jr     $ra
/* 093C */ nop

# True if an object is within the trigger radius and at most 100 units below.
glabel IMIcicle_isUnder
/* 0940 */ lui    $gp, 0x0
/* 0944 */ ori    $gp, $gp, 0x0
/* 0948 */ nop
/* 094C */ addiu  $sp, $sp, -0x30
/* 0950 */ sw     $ra, 0x1C($sp)
/* 0954 */ sw     $gp, 0x18($sp)
/* 0958 */ or     $a3, $a0, $zero
/* 095C */ or     $a2, $a1, $zero
/* 0960 */ bnez   $a2, .L970
/* 0964 */ addiu  $a0, $a3, 0x18
/* 0968 */ b      .LA14
/* 096C */ or     $v0, $zero, $zero
.L970:
/* 0970 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0974 */ lw     $t6, 0x4C($a3)
/* 0978 */ sw     $a3, 0x30($sp)
/* 097C */ sw     $a2, 0x34($sp)
/* 0980 */ addiu  $a1, $a2, 0x18
/* 0984 */ jalr   $t9
/* 0988 */ sw     $t6, 0x24($sp)
/* 098C */ lw     $a2, 0x34($sp)
/* 0990 */ lw     $a3, 0x30($sp)
/* 0994 */ mtc1   $zero, $f12
/* 0998 */ lwc1   $f6, 0x10($a2)
/* 099C */ lwc1   $f4, 0x10($a3)
/* 09A0 */ lw     $gp, 0x18($sp)
/* 09A4 */ lw     $t7, 0x24($sp)
/* 09A8 */ sub.s  $f2, $f4, $f6
/* 09AC */ lui    $at, 0x4F80
/* 09B0 */ or     $v0, $zero, $zero
/* 09B4 */ c.lt.s $f2, $f12
/* 09B8 */ nop
/* 09BC */ bc1fl  .L9CC
/* 09C0 */ lbu    $t8, 0x1A($t7)
/* 09C4 */ mov.s  $f2, $f12
/* 09C8 */ lbu    $t8, 0x1A($t7)
.L9CC:
/* 09CC */ mtc1   $t8, $f8
/* 09D0 */ bgez   $t8, .L9E4
/* 09D4 */ cvt.s.w $f10, $f8
/* 09D8 */ mtc1   $at, $f16
/* 09DC */ nop
/* 09E0 */ add.s  $f10, $f10, $f16
.L9E4:
/* 09E4 */ c.lt.s $f0, $f10
/* 09E8 */ lui    $at, 0x42C8
/* 09EC */ bc1f   .LA14
/* 09F0 */ nop
/* 09F4 */ mtc1   $at, $f18
/* 09F8 */ nop
/* 09FC */ c.lt.s $f2, $f18
/* 0A00 */ nop
/* 0A04 */ bc1f   .LA14
/* 0A08 */ nop
/* 0A0C */ b      .LA14
/* 0A10 */ addiu  $v0, $zero, 0x1
.LA14:
/* 0A14 */ lw     $ra, 0x1C($sp)
/* 0A18 */ addiu  $sp, $sp, 0x30
/* 0A1C */ jr     $ra
/* 0A20 */ nop
/* 0A24 */ nop
/* 0A28 */ nop
/* 0A2C */ nop

dll_rodata
ro_0:
    .word 0xBE19999A  # -0.15f
ro_4:
    .word 0x47C35000  # 100000f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
