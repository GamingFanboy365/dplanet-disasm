# DLL 55 (id 0x37): projlib ("PROJLIB LOADED")
# text 0x6F0, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 3, 1, 0
dll_ctor   projlib_ctor
dll_dtor   projlib_dtor
dll_export projlibAim  # 0
dll_export projlibGetAngle  # 1
dll_export projlibBrakeSpeed  # 2
dll_header_end

dll_got
got_import voxWorldToCell, 0x10
got_import voxLineOfSight, 0x14
got_func   projlibGetAngle, 0x18
got_import arctan2f, 0x1C
got_import sinCosF_B, 0x20
got_import sinCosF_A, 0x24
got_import sqrtf, 0x28
dll_gp_relocs
    .word projlibAim
    .word projlibGetAngle
    .word projlibBrakeSpeed
dll_data_relocs
dll_got_end

dll_text

glabel projlib_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projlib_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Speed for a shot at a place, if there is a free line of sight; can turn the object.
# export 0
glabel projlibAim
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x70
/* 0028 */ sw     $s1, 0x34($sp)
/* 002C */ sw     $s0, 0x30($sp)
/* 0030 */ or     $s0, $a0, $zero
/* 0034 */ or     $s1, $a1, $zero
/* 0038 */ sw     $ra, 0x3C($sp)
/* 003C */ sw     $gp, 0x38($sp)
/* 0040 */ sw     $a2, 0x78($sp)
/* 0044 */ sw     $a3, 0x7C($sp)
/* 0048 */ lw     $t6, 0x80($sp)
/* 004C */ andi   $t7, $t6, 0x10
/* 0050 */ bnel   $t7, $zero, .LB8
/* 0054 */ lwc1   $f4, 0x4($s1)
/* 0058 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 005C */ addiu  $a0, $s0, 0xC
/* 0060 */ addiu  $a1, $sp, 0x68
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x38($sp)
/* 0070 */ or     $a0, $s1, $zero
/* 0074 */ addiu  $a1, $sp, 0x60
/* 0078 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x38($sp)
/* 0088 */ addiu  $a0, $sp, 0x68
/* 008C */ addiu  $a1, $sp, 0x60
/* 0090 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 0094 */ addiu  $a2, $sp, 0x58
/* 0098 */ or     $a3, $zero, $zero
/* 009C */ jalr   $t9
/* 00A0 */ sw     $zero, 0x10($sp)
/* 00A4 */ bnez   $v0, .LB4
/* 00A8 */ lw     $gp, 0x38($sp)
/* 00AC */ b      .L2F0
/* 00B0 */ or     $v0, $zero, $zero
.LB4:
/* 00B4 */ lwc1   $f4, 0x4($s1)
.LB8:
/* 00B8 */ lw     $t8, 0x80($sp)
/* 00BC */ lwc1   $f12, 0xC($s0)
/* 00C0 */ lwc1   $f14, 0x10($s0)
/* 00C4 */ lw     $a2, 0x14($s0)
/* 00C8 */ lw     $a3, 0x0($s1)
/* 00CC */ swc1   $f4, 0x10($sp)
/* 00D0 */ lwc1   $f6, 0x8($s1)
/* 00D4 */ andi   $t9, $t8, 0x1
/* 00D8 */ sw     $t9, 0x20($sp)
/* 00DC */ lw     $t9, GOT_projlibGetAngle($gp)
/* 00E0 */ lwc1   $f8, 0x78($sp)
/* 00E4 */ lwc1   $f10, 0x7C($sp)
/* 00E8 */ swc1   $f6, 0x14($sp)
/* 00EC */ swc1   $f8, 0x18($sp)
/* 00F0 */ jalr   $t9
/* 00F4 */ swc1   $f10, 0x1C($sp)
/* 00F8 */ lw     $gp, 0x38($sp)
/* 00FC */ sh     $v0, 0x54($sp)
/* 0100 */ lwc1   $f8, 0x14($s0)
/* 0104 */ lw     $t9, GOT_arctan2f($gp)
/* 0108 */ lwc1   $f6, 0x8($s1)
/* 010C */ lwc1   $f4, 0xC($s0)
/* 0110 */ lwc1   $f18, 0x0($s1)
/* 0114 */ sub.s  $f14, $f6, $f8
/* 0118 */ jalr   $t9
/* 011C */ sub.s  $f12, $f18, $f4
/* 0120 */ lw     $gp, 0x38($sp)
/* 0124 */ sh     $v0, 0x56($sp)
/* 0128 */ lh     $a0, 0x54($sp)
/* 012C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x38($sp)
/* 013C */ lh     $a0, 0x56($sp)
/* 0140 */ swc1   $f0, 0x40($sp)
/* 0144 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lwc1   $f12, 0x40($sp)
/* 0154 */ lwc1   $f10, 0x78($sp)
/* 0158 */ lw     $t0, 0x84($sp)
/* 015C */ lw     $gp, 0x38($sp)
/* 0160 */ mul.s  $f18, $f12, $f10
/* 0164 */ nop
/* 0168 */ mul.s  $f4, $f0, $f18
/* 016C */ swc1   $f4, 0x0($t0)
/* 0170 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0174 */ lh     $a0, 0x54($sp)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lwc1   $f6, 0x78($sp)
/* 0184 */ lw     $t1, 0x84($sp)
/* 0188 */ lw     $gp, 0x38($sp)
/* 018C */ mul.s  $f8, $f0, $f6
/* 0190 */ swc1   $f8, 0x4($t1)
/* 0194 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0198 */ lh     $a0, 0x54($sp)
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x38($sp)
/* 01A8 */ lh     $a0, 0x56($sp)
/* 01AC */ swc1   $f0, 0x40($sp)
/* 01B0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lwc1   $f12, 0x40($sp)
/* 01C0 */ lwc1   $f10, 0x78($sp)
/* 01C4 */ lw     $v0, 0x80($sp)
/* 01C8 */ lw     $t2, 0x84($sp)
/* 01CC */ mul.s  $f18, $f12, $f10
/* 01D0 */ lw     $gp, 0x38($sp)
/* 01D4 */ andi   $t3, $v0, 0x2
/* 01D8 */ andi   $t5, $v0, 0x4
/* 01DC */ andi   $t7, $v0, 0x20
/* 01E0 */ mul.s  $f4, $f0, $f18
/* 01E4 */ beqz   $t3, .L1F4
/* 01E8 */ swc1   $f4, 0x8($t2)
/* 01EC */ lh     $t4, 0x56($sp)
/* 01F0 */ sh     $t4, 0x0($s0)
.L1F4:
/* 01F4 */ beqz   $t5, .L200
/* 01F8 */ lh     $t6, 0x54($sp)
/* 01FC */ sh     $t6, 0x2($s0)
.L200:
/* 0200 */ beql   $t7, $zero, .L2F0
/* 0204 */ addiu  $v0, $zero, 0x1
/* 0208 */ lwc1   $f6, 0x0($s1)
/* 020C */ lwc1   $f8, 0xC($s0)
/* 0210 */ lw     $t9, GOT_sqrtf($gp)
/* 0214 */ sub.s  $f10, $f6, $f8
/* 0218 */ swc1   $f10, 0x48($sp)
/* 021C */ lwc1   $f4, 0x10($s0)
/* 0220 */ lwc1   $f18, 0x4($s1)
/* 0224 */ sub.s  $f6, $f18, $f4
/* 0228 */ swc1   $f6, 0x4C($sp)
/* 022C */ lwc1   $f10, 0x14($s0)
/* 0230 */ lwc1   $f8, 0x8($s1)
/* 0234 */ sub.s  $f18, $f8, $f10
/* 0238 */ lwc1   $f8, 0x48($sp)
/* 023C */ swc1   $f18, 0x50($sp)
/* 0240 */ lwc1   $f4, 0x50($sp)
/* 0244 */ mul.s  $f6, $f4, $f4
/* 0248 */ nop
/* 024C */ mul.s  $f10, $f8, $f8
/* 0250 */ jalr   $t9
/* 0254 */ add.s  $f12, $f6, $f10
/* 0258 */ lw     $t8, 0x84($sp)
/* 025C */ lw     $gp, 0x38($sp)
/* 0260 */ lwc1   $f14, 0x8($t8)
/* 0264 */ lwc1   $f16, 0x0($t8)
/* 0268 */ lw     $t9, GOT_sqrtf($gp)
/* 026C */ mul.s  $f18, $f14, $f14
/* 0270 */ swc1   $f0, 0x44($sp)
/* 0274 */ mul.s  $f4, $f16, $f16
/* 0278 */ jalr   $t9
/* 027C */ add.s  $f12, $f18, $f4
/* 0280 */ lwc1   $f2, 0x44($sp)
/* 0284 */ lw     $gp, 0x38($sp)
/* 0288 */ mtc1   $zero, $f12
/* 028C */ div.s  $f8, $f0, $f2
/* 0290 */ lw     $at, GOT_ro($gp)
/* 0294 */ lwc1   $f6, %lo(ro_28)($at)
/* 0298 */ mul.s  $f2, $f8, $f6
/* 029C */ c.lt.s $f2, $f12
/* 02A0 */ nop
/* 02A4 */ bc1f   .L2B4
/* 02A8 */ nop
/* 02AC */ b      .L2DC
/* 02B0 */ mov.s  $f2, $f12
.L2B4:
/* 02B4 */ lw     $at, GOT_ro($gp)
/* 02B8 */ lwc1   $f0, %lo(ro_2C)($at)
/* 02BC */ c.lt.s $f0, $f2
/* 02C0 */ nop
/* 02C4 */ bc1fl  .L2D8
/* 02C8 */ mov.s  $f12, $f2
/* 02CC */ b      .L2D8
/* 02D0 */ mov.s  $f12, $f0
/* 02D4 */ mov.s  $f12, $f2
.L2D8:
/* 02D8 */ mov.s  $f2, $f12
.L2DC:
/* 02DC */ trunc.w.s $f10, $f2
/* 02E0 */ mfc1   $t0, $f10
/* 02E4 */ nop
/* 02E8 */ sh     $t0, 0x2($s0)
/* 02EC */ addiu  $v0, $zero, 0x1
.L2F0:
/* 02F0 */ lw     $ra, 0x3C($sp)
/* 02F4 */ lw     $s0, 0x30($sp)
/* 02F8 */ lw     $s1, 0x34($sp)
/* 02FC */ jr     $ra
/* 0300 */ addiu  $sp, $sp, 0x70

# Angle of a shot that reaches a place, from speed and pull to the ground.
# export 1
glabel projlibGetAngle
/* 0304 */ lui    $gp, 0x0
/* 0308 */ ori    $gp, $gp, 0x0
/* 030C */ nop
/* 0310 */ addiu  $sp, $sp, -0xA8
/* 0314 */ sdc1   $f24, 0x20($sp)
/* 0318 */ sdc1   $f22, 0x18($sp)
/* 031C */ sdc1   $f26, 0x28($sp)
/* 0320 */ sdc1   $f20, 0x10($sp)
/* 0324 */ mtc1   $a3, $f22
/* 0328 */ mtc1   $a2, $f24
/* 032C */ mov.s  $f20, $f12
/* 0330 */ mov.s  $f26, $f14
/* 0334 */ sw     $ra, 0x54($sp)
/* 0338 */ sw     $gp, 0x50($sp)
/* 033C */ sw     $s2, 0x4C($sp)
/* 0340 */ sw     $s1, 0x48($sp)
/* 0344 */ sw     $s0, 0x44($sp)
/* 0348 */ sdc1   $f30, 0x38($sp)
/* 034C */ sdc1   $f28, 0x30($sp)
/* 0350 */ sub.s  $f0, $f20, $f22
/* 0354 */ lwc1   $f4, 0xBC($sp)
/* 0358 */ lw     $t9, GOT_sqrtf($gp)
/* 035C */ or     $s2, $zero, $zero
/* 0360 */ sub.s  $f2, $f24, $f4
/* 0364 */ mul.s  $f6, $f0, $f0
/* 0368 */ nop
/* 036C */ mul.s  $f8, $f2, $f2
/* 0370 */ jalr   $t9
/* 0374 */ add.s  $f12, $f6, $f8
/* 0378 */ lwc1   $f10, 0xB8($sp)
/* 037C */ lwc1   $f2, 0xC4($sp)
/* 0380 */ lwc1   $f14, 0xC0($sp)
/* 0384 */ sub.s  $f30, $f10, $f26
/* 0388 */ lw     $gp, 0x50($sp)
/* 038C */ mov.s  $f24, $f0
/* 0390 */ mul.s  $f18, $f30, $f2
/* 0394 */ nop
/* 0398 */ mul.s  $f4, $f14, $f14
/* 039C */ nop
/* 03A0 */ mul.s  $f20, $f30, $f30
/* 03A4 */ nop
/* 03A8 */ mul.s  $f6, $f2, $f2
/* 03AC */ add.s  $f16, $f18, $f4
/* 03B0 */ mul.s  $f8, $f0, $f0
/* 03B4 */ add.s  $f10, $f8, $f20
/* 03B8 */ mtc1   $zero, $f8
/* 03BC */ mul.s  $f18, $f6, $f10
/* 03C0 */ c.eq.s $f0, $f8
/* 03C4 */ mul.s  $f4, $f16, $f16
/* 03C8 */ bc1f   .L3D8
/* 03CC */ sub.s  $f12, $f4, $f18
/* 03D0 */ b      .L550
/* 03D4 */ addiu  $v0, $zero, 0x2000
.L3D8:
/* 03D8 */ mtc1   $zero, $f28
/* 03DC */ nop
/* 03E0 */ c.le.s $f28, $f12
/* 03E4 */ nop
/* 03E8 */ bc1fl  .L4CC
/* 03EC */ addiu  $at, $zero, 0x1
/* 03F0 */ lw     $t9, GOT_sqrtf($gp)
/* 03F4 */ swc1   $f16, 0x6C($sp)
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ addiu  $v1, $zero, 0x2
/* 0404 */ lw     $gp, 0x50($sp)
/* 0408 */ mov.s  $f26, $f0
/* 040C */ beqz   $v1, .L4C8
/* 0410 */ addiu  $s1, $zero, 0x1
/* 0414 */ mul.s  $f6, $f24, $f24
/* 0418 */ lui    $at, 0x3F80
/* 041C */ mtc1   $at, $f4
/* 0420 */ div.s  $f10, $f20, $f6
/* 0424 */ add.s  $f0, $f10, $f4
/* 0428 */ add.s  $f18, $f0, $f0
/* 042C */ swc1   $f18, 0x5C($sp)
.L430:
/* 0430 */ beqz   $s1, .L440
/* 0434 */ lwc1   $f8, 0x6C($sp)
/* 0438 */ b      .L444
/* 043C */ mov.s  $f0, $f26
.L440:
/* 0440 */ neg.s  $f0, $f26
.L444:
/* 0444 */ add.s  $f6, $f0, $f8
/* 0448 */ lwc1   $f10, 0x5C($sp)
/* 044C */ sll    $t6, $s2, 1
/* 0450 */ div.s  $f12, $f6, $f10
/* 0454 */ c.le.s $f28, $f12
/* 0458 */ nop
/* 045C */ bc1fl  .L4C0
/* 0460 */ or     $v1, $s1, $zero
/* 0464 */ div.s  $f22, $f30, $f24
/* 0468 */ lwc1   $f18, 0xC4($sp)
/* 046C */ lw     $t9, GOT_sqrtf($gp)
/* 0470 */ addiu  $t7, $sp, 0x7C
/* 0474 */ mul.s  $f20, $f18, $f24
/* 0478 */ jalr   $t9
/* 047C */ addu   $s0, $t6, $t7
/* 0480 */ c.lt.s $f24, $f28
/* 0484 */ lw     $gp, 0x50($sp)
/* 0488 */ mov.s  $f14, $f0
/* 048C */ bc1fl  .L49C
/* 0490 */ add.s  $f8, $f14, $f14
/* 0494 */ neg.s  $f14, $f0
/* 0498 */ add.s  $f8, $f14, $f14
.L49C:
/* 049C */ mul.s  $f18, $f22, $f14
/* 04A0 */ lw     $t9, GOT_arctan2f($gp)
/* 04A4 */ div.s  $f6, $f20, $f8
/* 04A8 */ jalr   $t9
/* 04AC */ sub.s  $f12, $f18, $f6
/* 04B0 */ lw     $gp, 0x50($sp)
/* 04B4 */ sh     $v0, 0x0($s0)
/* 04B8 */ addiu  $s2, $s2, 0x1
/* 04BC */ or     $v1, $s1, $zero
.L4C0:
/* 04C0 */ bnez   $s1, .L430
/* 04C4 */ addiu  $s1, $s1, -0x1
.L4C8:
/* 04C8 */ addiu  $at, $zero, 0x1
.L4CC:
/* 04CC */ beq    $s2, $at, .L548
/* 04D0 */ addiu  $at, $zero, 0x2
/* 04D4 */ bne    $s2, $at, .L550
/* 04D8 */ addiu  $v0, $zero, 0x2000
/* 04DC */ lh     $v0, 0x7E($sp)
/* 04E0 */ lh     $a0, 0x7C($sp)
/* 04E4 */ lw     $t8, 0xC8($sp)
/* 04E8 */ lw     $t0, 0xC8($sp)
/* 04EC */ slt    $at, $a0, $v0
/* 04F0 */ beqz   $at, .L520
/* 04F4 */ nop
/* 04F8 */ beqz   $t8, .L510
/* 04FC */ or     $v1, $a0, $zero
/* 0500 */ sll    $v0, $v0, 16
/* 0504 */ sra    $t9, $v0, 16
/* 0508 */ b      .L550
/* 050C */ or     $v0, $t9, $zero
.L510:
/* 0510 */ sll    $v0, $v1, 16
/* 0514 */ sra    $t9, $v0, 16
/* 0518 */ b      .L550
/* 051C */ or     $v0, $t9, $zero
.L520:
/* 0520 */ beqz   $t0, .L538
/* 0524 */ or     $v1, $v0, $zero
/* 0528 */ sll    $v0, $a0, 16
/* 052C */ sra    $t1, $v0, 16
/* 0530 */ b      .L550
/* 0534 */ or     $v0, $t1, $zero
.L538:
/* 0538 */ sll    $v0, $v1, 16
/* 053C */ sra    $t1, $v0, 16
/* 0540 */ b      .L550
/* 0544 */ or     $v0, $t1, $zero
.L548:
/* 0548 */ b      .L550
/* 054C */ lh     $v0, 0x7C($sp)
.L550:
/* 0550 */ lw     $ra, 0x54($sp)
/* 0554 */ ldc1   $f20, 0x10($sp)
/* 0558 */ ldc1   $f22, 0x18($sp)
/* 055C */ ldc1   $f24, 0x20($sp)
/* 0560 */ ldc1   $f26, 0x28($sp)
/* 0564 */ ldc1   $f28, 0x30($sp)
/* 0568 */ ldc1   $f30, 0x38($sp)
/* 056C */ lw     $s0, 0x44($sp)
/* 0570 */ lw     $s1, 0x48($sp)
/* 0574 */ lw     $s2, 0x4C($sp)
/* 0578 */ jr     $ra
/* 057C */ addiu  $sp, $sp, 0xA8

# Next speed for a way that is left, with a fixed change of speed per frame.
# export 2
glabel projlibBrakeSpeed
/* 0580 */ lui    $gp, 0x0
/* 0584 */ ori    $gp, $gp, 0x0
/* 0588 */ nop
/* 058C */ mtc1   $zero, $f18
/* 0590 */ addiu  $sp, $sp, -0x10
/* 0594 */ sdc1   $f20, 0x8($sp)
/* 0598 */ mtc1   $a2, $f20
/* 059C */ mtc1   $a1, $f14
/* 05A0 */ mov.s  $f0, $f18
/* 05A4 */ slti   $v0, $a0, 0x0
/* 05A8 */ beqz   $v0, .L5B8
/* 05AC */ mov.s  $f2, $f18
/* 05B0 */ negu   $a0, $a0
/* 05B4 */ neg.s  $f14, $f14
.L5B8:
/* 05B8 */ c.lt.s $f14, $f18
/* 05BC */ nop
/* 05C0 */ bc1fl  .L5EC
/* 05C4 */ mtc1   $a0, $f4
/* 05C8 */ beql   $v0, $zero, .L5E0
/* 05CC */ mov.s  $f2, $f20
/* 05D0 */ neg.s  $f2, $f20
/* 05D4 */ b      .L6DC
/* 05D8 */ mov.s  $f0, $f2
/* 05DC */ mov.s  $f2, $f20
.L5E0:
/* 05E0 */ b      .L6DC
/* 05E4 */ mov.s  $f0, $f2
/* 05E8 */ mtc1   $a0, $f4
.L5EC:
/* 05EC */ nop
/* 05F0 */ cvt.s.w $f12, $f4
/* 05F4 */ add.s  $f2, $f2, $f20
.L5F8:
/* 05F8 */ add.s  $f0, $f0, $f2
/* 05FC */ add.s  $f6, $f0, $f2
/* 0600 */ c.lt.s $f6, $f12
/* 0604 */ nop
/* 0608 */ bc1tl  .L5F8
/* 060C */ add.s  $f2, $f2, $f20
/* 0610 */ c.le.s $f12, $f20
/* 0614 */ nop
/* 0618 */ bc1fl  .L66C
/* 061C */ sub.s  $f0, $f2, $f20
/* 0620 */ c.le.s $f14, $f20
/* 0624 */ nop
/* 0628 */ bc1fl  .L66C
/* 062C */ sub.s  $f0, $f2, $f20
/* 0630 */ bltz   $a0, .L648
/* 0634 */ nop
/* 0638 */ c.le.s $f18, $f14
/* 063C */ nop
/* 0640 */ bc1t   .L660
/* 0644 */ nop
.L648:
/* 0648 */ bgtzl  $a0, .L66C
/* 064C */ sub.s  $f0, $f2, $f20
/* 0650 */ c.le.s $f14, $f18
/* 0654 */ nop
/* 0658 */ bc1fl  .L66C
/* 065C */ sub.s  $f0, $f2, $f20
.L660:
/* 0660 */ b      .L6C8
/* 0664 */ mov.s  $f12, $f18
/* 0668 */ sub.s  $f0, $f2, $f20
.L66C:
/* 066C */ add.s  $f16, $f14, $f20
/* 0670 */ c.le.s $f16, $f0
/* 0674 */ nop
/* 0678 */ bc1fl  .L68C
/* 067C */ sub.s  $f16, $f14, $f20
/* 0680 */ b      .L6C8
/* 0684 */ mov.s  $f12, $f16
/* 0688 */ sub.s  $f16, $f14, $f20
.L68C:
/* 068C */ c.lt.s $f16, $f2
/* 0690 */ nop
/* 0694 */ bc1fl  .L6B8
/* 0698 */ c.eq.s $f16, $f18
/* 069C */ c.eq.s $f2, $f20
/* 06A0 */ mov.s  $f12, $f0
/* 06A4 */ bc1f   .L6C8
/* 06A8 */ nop
/* 06AC */ b      .L6C8
/* 06B0 */ mov.s  $f12, $f20
/* 06B4 */ c.eq.s $f16, $f18
.L6B8:
/* 06B8 */ mov.s  $f12, $f16
/* 06BC */ bc1f   .L6C8
/* 06C0 */ nop
/* 06C4 */ mov.s  $f12, $f20
.L6C8:
/* 06C8 */ beql   $v0, $zero, .L6DC
/* 06CC */ sub.s  $f0, $f12, $f14
/* 06D0 */ neg.s  $f12, $f12
/* 06D4 */ neg.s  $f14, $f14
/* 06D8 */ sub.s  $f0, $f12, $f14
.L6DC:
/* 06DC */ ldc1   $f20, 0x8($sp)
/* 06E0 */ jr     $ra
/* 06E4 */ addiu  $sp, $sp, 0x10
/* 06E8 */ nop
/* 06EC */ nop

dll_rodata
ro_0:
    .asciz "\n PROJLIB LOADED \n"
    .balign 4
    .asciz "\n PROJLIB FREEDED \n"
    .balign 4
ro_28:
    .word 0x477FFF00  # 65535f
ro_2C:
    .word 0x477FFF00  # 65535f
