# DLL 374 (id 0x80A5): LaserBeam (objects: LaserBeam)
# text 0xA90, rodata 0x10, data 0x80, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   LaserBeam_ctor
dll_dtor   LaserBeam_dtor
dll_export LaserBeam_setup  # 0
dll_export LaserBeam_control  # 1
dll_export LaserBeam_update  # 2
dll_export LaserBeam_print  # 3
dll_export LaserBeam_free  # 4
dll_export LaserBeam_getModelFlags  # 5
dll_export LaserBeam_getStateSize  # 6
dll_header_end

dll_got
got_import func_80031620, 0x10
got_import func_800147EC, 0x14
got_import D_8008C9A4, 0x18
got_import func_80016144, 0x1C
got_import func_80016110, 0x20
got_import func_800311E4, 0x24
got_import func_80014ED0, 0x28
got_import sqrtf, 0x2C
got_import func_80023914, 0x30
got_import D_8008C950, 0x34
got_import func_8003168C, 0x38
got_import func_800032C4, 0x3C
got_import func_8003E18C, 0x40
got_import bcopy, 0x44
got_import func_800418E8, 0x48
dll_gp_relocs
    .word LaserBeam_setup
    .word LaserBeam_control
    .word LaserBeam_print
    .word LaserBeam_free
dll_data_relocs
dll_got_end

dll_text

glabel LaserBeam_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel LaserBeam_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel LaserBeam_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $t9, GOT_func_80031620($gp)
/* 003C */ lw     $t6, 0xB8($a0)
/* 0040 */ sw     $a0, 0x28($sp)
/* 0044 */ addiu  $a1, $zero, 0x2
/* 0048 */ jalr   $t9
/* 004C */ sw     $t6, 0x24($sp)
/* 0050 */ lw     $v0, 0x2C($sp)
/* 0054 */ lw     $a0, 0x28($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lb     $t7, 0x18($v0)
/* 0060 */ sll    $t8, $t7, 8
/* 0064 */ sh     $t8, 0x0($a0)
/* 0068 */ lw     $t0, 0x24($sp)
/* 006C */ lh     $t9, 0x1E($v0)
/* 0070 */ sw     $t9, 0x0($t0)
/* 0074 */ lw     $ra, 0x1C($sp)
/* 0078 */ jr     $ra
/* 007C */ addiu  $sp, $sp, 0x28

# export 1
glabel LaserBeam_control
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ addiu  $sp, $sp, -0x118
/* 0090 */ sw     $s3, 0x60($sp)
/* 0094 */ or     $s3, $a0, $zero
/* 0098 */ sw     $ra, 0x6C($sp)
/* 009C */ sw     $gp, 0x68($sp)
/* 00A0 */ sw     $s4, 0x64($sp)
/* 00A4 */ sw     $s2, 0x5C($sp)
/* 00A8 */ sw     $s1, 0x58($sp)
/* 00AC */ sw     $s0, 0x54($sp)
/* 00B0 */ sdc1   $f30, 0x48($sp)
/* 00B4 */ sdc1   $f28, 0x40($sp)
/* 00B8 */ sdc1   $f26, 0x38($sp)
/* 00BC */ sdc1   $f24, 0x30($sp)
/* 00C0 */ sdc1   $f22, 0x28($sp)
/* 00C4 */ sdc1   $f20, 0x20($sp)
/* 00C8 */ lw     $s4, 0xB8($s3)
/* 00CC */ addiu  $at, $zero, -0x1
/* 00D0 */ lw     $s0, 0x4C($s3)
/* 00D4 */ lw     $a1, 0x0($s4)
/* 00D8 */ addiu  $v1, $zero, 0x1
/* 00DC */ beq    $a1, $at, .L108
/* 00E0 */ nop
/* 00E4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00E8 */ or     $a0, $a1, $zero
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ sll    $v1, $v0, 24
/* 00F8 */ sra    $t6, $v1, 24
/* 00FC */ or     $v1, $t6, $zero
/* 0100 */ b      .L108
/* 0104 */ lw     $gp, 0x68($sp)
.L108:
/* 0108 */ lh     $v0, 0x1C($s0)
/* 010C */ beqz   $v0, .L11C
/* 0110 */ nop
/* 0114 */ bnel   $v1, $zero, .L130
/* 0118 */ lw     $a0, 0x4($s4)
.L11C:
/* 011C */ bnel   $v0, $zero, .L164
/* 0120 */ lw     $t0, 0x4($s4)
/* 0124 */ bnel   $v1, $zero, .L164
/* 0128 */ lw     $t0, 0x4($s4)
/* 012C */ lw     $a0, 0x4($s4)
.L130:
/* 0130 */ sb     $zero, 0x23($s4)
/* 0134 */ beql   $a0, $zero, .L678
/* 0138 */ lw     $ra, 0x6C($sp)
/* 013C */ lw     $t7, GOT_D_8008C9A4($gp)
/* 0140 */ lw     $t7, 0x0($t7)
/* 0144 */ lw     $t8, 0x0($t7)
/* 0148 */ lw     $t9, 0x1C($t8)  # D_8008C9A4[6]
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x68($sp)
/* 0158 */ b      .L674
/* 015C */ sw     $zero, 0x4($s4)
/* 0160 */ lw     $t0, 0x4($s4)
.L164:
/* 0164 */ bnel   $t0, $zero, .L1A8
/* 0168 */ lh     $t3, 0x1A($s0)
/* 016C */ lw     $t1, GOT_D_8008C9A4($gp)
/* 0170 */ sw     $zero, 0x10($sp)
/* 0174 */ sw     $zero, 0x14($sp)
/* 0178 */ lw     $t1, 0x0($t1)
/* 017C */ sw     $zero, 0x18($sp)
/* 0180 */ or     $a0, $s3, $zero
/* 0184 */ lw     $t2, 0x0($t1)
/* 0188 */ addiu  $a1, $zero, 0x135
/* 018C */ addiu  $a2, $zero, 0x7F
/* 0190 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 0194 */ addiu  $a3, $s4, 0x4
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ lw     $gp, 0x68($sp)
/* 01A4 */ lh     $t3, 0x1A($s0)
.L1A8:
/* 01A8 */ lw     $t9, GOT_func_80016144($gp)
/* 01AC */ lh     $a0, 0x0($s3)
/* 01B0 */ mtc1   $t3, $f4
/* 01B4 */ nop
/* 01B8 */ cvt.s.w $f30, $f4
/* 01BC */ mul.s  $f26, $f30, $f30
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x68($sp)
/* 01CC */ mov.s  $f28, $f0
/* 01D0 */ lh     $a0, 0x0($s3)
/* 01D4 */ lw     $t9, GOT_func_80016110($gp)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ swc1   $f0, 0xE8($sp)
/* 01E4 */ lwc1   $f16, 0xC($s3)
/* 01E8 */ lwc1   $f18, 0x14($s3)
/* 01EC */ lw     $gp, 0x68($sp)
/* 01F0 */ mul.s  $f6, $f16, $f28
/* 01F4 */ addiu  $a0, $zero, 0x6
/* 01F8 */ lw     $t9, GOT_func_800311E4($gp)
/* 01FC */ mul.s  $f8, $f18, $f0
/* 0200 */ addiu  $a1, $sp, 0xBC
/* 0204 */ add.s  $f10, $f6, $f8
/* 0208 */ mul.s  $f6, $f30, $f0
/* 020C */ neg.s  $f4, $f10
/* 0210 */ swc1   $f4, 0xE4($sp)
/* 0214 */ mul.s  $f4, $f30, $f28
/* 0218 */ add.s  $f8, $f16, $f6
/* 021C */ swc1   $f8, 0xD8($sp)
/* 0220 */ lwc1   $f10, 0x10($s3)
/* 0224 */ sub.s  $f6, $f18, $f4
/* 0228 */ swc1   $f10, 0xD4($sp)
/* 022C */ jalr   $t9
/* 0230 */ swc1   $f6, 0xD0($sp)
/* 0234 */ lw     $t4, 0xBC($sp)
/* 0238 */ lw     $gp, 0x68($sp)
/* 023C */ or     $s1, $zero, $zero
/* 0240 */ blez   $t4, .L410
/* 0244 */ or     $s2, $v0, $zero
/* 0248 */ lwc1   $f24, 0xF0($sp)
/* 024C */ lw     $a0, 0x0($s2)
.L250:
/* 0250 */ lb     $t5, 0x24($s4)
/* 0254 */ lwc1   $f22, 0x10($s3)
/* 0258 */ lw     $t6, 0x7C($a0)
/* 025C */ lwc1   $f10, 0x10($a0)
/* 0260 */ mtc1   $t5, $f8
/* 0264 */ lw     $v1, 0x0($t6)
/* 0268 */ sub.s  $f0, $f10, $f22
/* 026C */ beqz   $v1, .L2A4
/* 0270 */ cvt.s.w $f12, $f8
/* 0274 */ lw     $v0, 0x0($v1)
/* 0278 */ lw     $at, GOT_ro($gp)
/* 027C */ lh     $t7, 0x60($v0)
/* 0280 */ lwc1   $f8, %lo(ro_0)($at)
/* 0284 */ mtc1   $t7, $f4
/* 0288 */ nop
/* 028C */ cvt.s.w $f6, $f4
/* 0290 */ lwc1   $f4, 0x8($a0)
/* 0294 */ mul.s  $f10, $f6, $f8
/* 0298 */ nop
/* 029C */ mul.s  $f6, $f10, $f4
/* 02A0 */ add.s  $f24, $f6, $f12
.L2A4:
/* 02A4 */ c.lt.s $f0, $f12
/* 02A8 */ lui    $at, 0x4220
/* 02AC */ bc1fl  .L3F8
/* 02B0 */ lw     $t8, 0xBC($sp)
/* 02B4 */ mtc1   $at, $f8
/* 02B8 */ nop
/* 02BC */ add.s  $f10, $f12, $f8
/* 02C0 */ neg.s  $f4, $f10
/* 02C4 */ c.lt.s $f4, $f0
/* 02C8 */ nop
/* 02CC */ bc1fl  .L3F8
/* 02D0 */ lw     $t8, 0xBC($sp)
/* 02D4 */ lwc1   $f12, 0xC($a0)
/* 02D8 */ lwc1   $f16, 0xC($s3)
/* 02DC */ lwc1   $f14, 0x14($a0)
/* 02E0 */ lwc1   $f18, 0x14($s3)
/* 02E4 */ sub.s  $f0, $f12, $f16
/* 02E8 */ lwc1   $f4, 0xE8($sp)
/* 02EC */ sub.s  $f2, $f14, $f18
/* 02F0 */ mul.s  $f6, $f0, $f0
/* 02F4 */ nop
/* 02F8 */ mul.s  $f8, $f2, $f2
/* 02FC */ add.s  $f20, $f6, $f8
/* 0300 */ c.lt.s $f20, $f26
/* 0304 */ nop
/* 0308 */ bc1f   .L3F4
/* 030C */ nop
/* 0310 */ mul.s  $f10, $f12, $f28
/* 0314 */ nop
/* 0318 */ mul.s  $f6, $f4, $f14
/* 031C */ lwc1   $f4, 0xE4($sp)
/* 0320 */ add.s  $f8, $f10, $f6
/* 0324 */ add.s  $f0, $f8, $f4
/* 0328 */ c.lt.s $f0, $f24
/* 032C */ nop
/* 0330 */ bc1f   .L3F4
/* 0334 */ nop
/* 0338 */ neg.s  $f10, $f24
/* 033C */ c.lt.s $f10, $f0
/* 0340 */ nop
/* 0344 */ bc1fl  .L3F8
/* 0348 */ lw     $t8, 0xBC($sp)
/* 034C */ lw     $v0, 0x58($a0)
/* 0350 */ beqz   $v0, .L3D8
/* 0354 */ nop
/* 0358 */ lbu    $t8, 0x10D($v0)
/* 035C */ addiu  $t9, $sp, 0x9C
/* 0360 */ addiu  $t3, $sp, 0xA0
/* 0364 */ bnez   $t8, .L3D8
/* 0368 */ addiu  $t4, $sp, 0xA4
/* 036C */ lbu    $t1, 0x10C($v0)
/* 0370 */ sw     $t9, 0x10($sp)
/* 0374 */ lw     $t9, GOT_func_80014ED0($gp)
/* 0378 */ sll    $t2, $t1, 6
/* 037C */ addu   $s0, $v0, $t2
/* 0380 */ mfc1   $a1, $f16
/* 0384 */ mfc1   $a2, $f22
/* 0388 */ mfc1   $a3, $f18
/* 038C */ or     $a0, $s0, $zero
/* 0390 */ sw     $t4, 0x18($sp)
/* 0394 */ jalr   $t9
/* 0398 */ sw     $t3, 0x14($sp)
/* 039C */ lw     $gp, 0x68($sp)
/* 03A0 */ addiu  $t5, $sp, 0x90
/* 03A4 */ addiu  $t6, $sp, 0x94
/* 03A8 */ lw     $t9, GOT_func_80014ED0($gp)
/* 03AC */ addiu  $t7, $sp, 0x98
/* 03B0 */ sw     $t7, 0x18($sp)
/* 03B4 */ sw     $t6, 0x14($sp)
/* 03B8 */ sw     $t5, 0x10($sp)
/* 03BC */ or     $a0, $s0, $zero
/* 03C0 */ lw     $a1, 0xD8($sp)
/* 03C4 */ lw     $a2, 0xD4($sp)
/* 03C8 */ jalr   $t9
/* 03CC */ lw     $a3, 0xD0($sp)
/* 03D0 */ b      .L3F4
/* 03D4 */ lw     $gp, 0x68($sp)
.L3D8:
/* 03D8 */ lw     $t9, GOT_sqrtf($gp)
/* 03DC */ mov.s  $f12, $f20
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x68($sp)
/* 03EC */ mov.s  $f30, $f0
/* 03F0 */ mov.s  $f26, $f20
.L3F4:
/* 03F4 */ lw     $t8, 0xBC($sp)
.L3F8:
/* 03F8 */ addiu  $s1, $s1, 0x1
/* 03FC */ addiu  $s2, $s2, 0x4
/* 0400 */ slt    $at, $s1, $t8
/* 0404 */ bnel   $at, $zero, .L250
/* 0408 */ lw     $a0, 0x0($s2)
/* 040C */ swc1   $f24, 0xF0($sp)
.L410:
/* 0410 */ lw     $t9, GOT_func_80023914($gp)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lw     $gp, 0x68($sp)
/* 0420 */ lb     $t0, 0x25($s4)
/* 0424 */ or     $a0, $v0, $zero
/* 0428 */ lw     $t1, GOT_D_8008C950($gp)
/* 042C */ lbu    $t1, 0x0($t1)
/* 0430 */ subu   $t2, $t0, $t1
/* 0434 */ sb     $t2, 0x25($s4)
/* 0438 */ lb     $t9, 0x25($s4)
/* 043C */ bgez   $t9, .L448
/* 0440 */ nop
/* 0444 */ sb     $zero, 0x25($s4)
.L448:
/* 0448 */ beqz   $v0, .L60C
/* 044C */ or     $s0, $zero, $zero
/* 0450 */ lb     $t3, 0x25($s4)
/* 0454 */ bnel   $t3, $zero, .L610
/* 0458 */ lw     $a0, 0x4($s4)
/* 045C */ lb     $t4, 0x24($s4)
/* 0460 */ lui    $at, 0x40A0
/* 0464 */ mtc1   $at, $f4
/* 0468 */ mtc1   $t4, $f6
/* 046C */ lwc1   $f10, 0x10($v0)
/* 0470 */ lui    $at, 0x41C8
/* 0474 */ cvt.s.w $f8, $f6
/* 0478 */ lwc1   $f6, 0x10($s3)
/* 047C */ sub.s  $f0, $f10, $f6
/* 0480 */ add.s  $f12, $f8, $f4
/* 0484 */ c.lt.s $f0, $f12
/* 0488 */ nop
/* 048C */ bc1fl  .L610
/* 0490 */ lw     $a0, 0x4($s4)
/* 0494 */ mtc1   $at, $f8
/* 0498 */ nop
/* 049C */ add.s  $f4, $f12, $f8
/* 04A0 */ neg.s  $f10, $f4
/* 04A4 */ c.lt.s $f10, $f0
/* 04A8 */ nop
/* 04AC */ bc1fl  .L610
/* 04B0 */ lw     $a0, 0x4($s4)
/* 04B4 */ lwc1   $f14, 0xC($v0)
/* 04B8 */ lwc1   $f6, 0xC($s3)
/* 04BC */ lwc1   $f16, 0x14($v0)
/* 04C0 */ lwc1   $f8, 0x14($s3)
/* 04C4 */ sub.s  $f0, $f14, $f6
/* 04C8 */ lwc1   $f18, 0xE8($sp)
/* 04CC */ sub.s  $f2, $f16, $f8
/* 04D0 */ mul.s  $f4, $f0, $f0
/* 04D4 */ nop
/* 04D8 */ mul.s  $f10, $f2, $f2
/* 04DC */ add.s  $f6, $f4, $f10
/* 04E0 */ c.lt.s $f6, $f26
/* 04E4 */ nop
/* 04E8 */ bc1f   .L60C
/* 04EC */ nop
/* 04F0 */ mul.s  $f8, $f14, $f28
/* 04F4 */ lw     $t5, 0x4($s4)
/* 04F8 */ lwc1   $f22, 0xE4($sp)
/* 04FC */ mul.s  $f4, $f18, $f16
/* 0500 */ lui    $at, 0x427C
/* 0504 */ add.s  $f10, $f8, $f4
/* 0508 */ beqz   $t5, .L558
/* 050C */ add.s  $f0, $f10, $f22
/* 0510 */ mtc1   $zero, $f20
/* 0514 */ mtc1   $at, $f14
/* 0518 */ mov.s  $f2, $f0
/* 051C */ c.lt.s $f0, $f20
/* 0520 */ nop
/* 0524 */ bc1fl  .L534
/* 0528 */ c.lt.s $f14, $f2
/* 052C */ neg.s  $f2, $f0
/* 0530 */ c.lt.s $f14, $f2
.L534:
/* 0534 */ nop
/* 0538 */ bc1fl  .L548
/* 053C */ sub.s  $f2, $f14, $f2
/* 0540 */ mov.s  $f2, $f14
/* 0544 */ sub.s  $f2, $f14, $f2
.L548:
/* 0548 */ add.s  $f6, $f2, $f2
/* 054C */ trunc.w.s $f8, $f6
/* 0550 */ mfc1   $s0, $f8
/* 0554 */ nop
.L558:
/* 0558 */ c.lt.s $f0, $f12
/* 055C */ mtc1   $zero, $f20
/* 0560 */ bc1fl  .L610
/* 0564 */ lw     $a0, 0x4($s4)
/* 0568 */ neg.s  $f4, $f12
/* 056C */ c.lt.s $f4, $f0
/* 0570 */ nop
/* 0574 */ bc1fl  .L610
/* 0578 */ lw     $a0, 0x4($s4)
/* 057C */ lwc1   $f10, 0x80($v0)
/* 0580 */ lwc1   $f8, 0x88($v0)
/* 0584 */ lui    $at, 0x41A0
/* 0588 */ mul.s  $f6, $f10, $f28
/* 058C */ nop
/* 0590 */ mul.s  $f4, $f18, $f8
/* 0594 */ add.s  $f10, $f6, $f4
/* 0598 */ add.s  $f2, $f10, $f22
/* 059C */ c.lt.s $f2, $f20
/* 05A0 */ nop
/* 05A4 */ bc1f   .L5BC
/* 05A8 */ nop
/* 05AC */ lui    $at, 0xC1A0
/* 05B0 */ mtc1   $at, $f2
/* 05B4 */ b      .L5C4
/* 05B8 */ nop
.L5BC:
/* 05BC */ mtc1   $at, $f2
/* 05C0 */ nop
.L5C4:
/* 05C4 */ mul.s  $f6, $f28, $f2
/* 05C8 */ lwc1   $f8, 0xC($a0)
/* 05CC */ lui    $a1, 0x6
/* 05D0 */ ori    $a1, $a1, 0x3
/* 05D4 */ addiu  $a2, $s4, 0x28
/* 05D8 */ or     $a3, $zero, $zero
/* 05DC */ add.s  $f4, $f8, $f6
/* 05E0 */ mul.s  $f8, $f18, $f2
/* 05E4 */ swc1   $f4, 0x34($s4)
/* 05E8 */ lwc1   $f10, 0x14($a0)
/* 05EC */ add.s  $f6, $f10, $f8
/* 05F0 */ swc1   $f6, 0x3C($s4)
/* 05F4 */ lw     $t9, GOT_func_8003168C($gp)
/* 05F8 */ jalr   $t9
/* 05FC */ nop
/* 0600 */ lw     $gp, 0x68($sp)
/* 0604 */ addiu  $t7, $zero, 0x14
/* 0608 */ sb     $t7, 0x25($s4)
.L60C:
/* 060C */ lw     $a0, 0x4($s4)
.L610:
/* 0610 */ mtc1   $zero, $f20
/* 0614 */ beql   $a0, $zero, .L640
/* 0618 */ addiu  $t1, $zero, 0xFF
/* 061C */ lw     $t8, GOT_D_8008C9A4($gp)
/* 0620 */ andi   $a1, $s0, 0xFF
/* 0624 */ lw     $t8, 0x0($t8)
/* 0628 */ lw     $t0, 0x0($t8)
/* 062C */ lw     $t9, 0x14($t0)  # D_8008C9A4[4]
/* 0630 */ jalr   $t9
/* 0634 */ nop
/* 0638 */ lw     $gp, 0x68($sp)
/* 063C */ addiu  $t1, $zero, 0xFF
.L640:
/* 0640 */ addiu  $t2, $zero, 0x4
/* 0644 */ addiu  $t3, $zero, 0x1
/* 0648 */ sb     $t1, 0x20($s4)
/* 064C */ sb     $zero, 0x21($s4)
/* 0650 */ sb     $zero, 0x22($s4)
/* 0654 */ swc1   $f20, 0x8($s4)
/* 0658 */ swc1   $f20, 0x10($s4)
/* 065C */ swc1   $f20, 0x18($s4)
/* 0660 */ swc1   $f20, 0xC($s4)
/* 0664 */ swc1   $f20, 0x14($s4)
/* 0668 */ swc1   $f30, 0x1C($s4)
/* 066C */ sb     $t2, 0x24($s4)
/* 0670 */ sb     $t3, 0x23($s4)
.L674:
/* 0674 */ lw     $ra, 0x6C($sp)
.L678:
/* 0678 */ ldc1   $f20, 0x20($sp)
/* 067C */ ldc1   $f22, 0x28($sp)
/* 0680 */ ldc1   $f24, 0x30($sp)
/* 0684 */ ldc1   $f26, 0x38($sp)
/* 0688 */ ldc1   $f28, 0x40($sp)
/* 068C */ ldc1   $f30, 0x48($sp)
/* 0690 */ lw     $s0, 0x54($sp)
/* 0694 */ lw     $s1, 0x58($sp)
/* 0698 */ lw     $s2, 0x5C($sp)
/* 069C */ lw     $s3, 0x60($sp)
/* 06A0 */ lw     $s4, 0x64($sp)
/* 06A4 */ jr     $ra
/* 06A8 */ addiu  $sp, $sp, 0x118

# export 2
glabel LaserBeam_update
/* 06AC */ sw     $a0, 0x0($sp)
/* 06B0 */ jr     $ra
/* 06B4 */ nop

# export 3
glabel LaserBeam_print
/* 06B8 */ lui    $gp, 0x0
/* 06BC */ ori    $gp, $gp, 0x0
/* 06C0 */ nop
/* 06C4 */ addiu  $sp, $sp, -0x70
/* 06C8 */ sw     $s2, 0x2C($sp)
/* 06CC */ sw     $s1, 0x28($sp)
/* 06D0 */ or     $s1, $a0, $zero
/* 06D4 */ or     $s2, $a1, $zero
/* 06D8 */ sw     $ra, 0x34($sp)
/* 06DC */ sw     $gp, 0x30($sp)
/* 06E0 */ sw     $s0, 0x24($sp)
/* 06E4 */ sw     $a2, 0x78($sp)
/* 06E8 */ sw     $a3, 0x7C($sp)
/* 06EC */ lw     $s0, 0xB8($s1)
/* 06F0 */ lbu    $t6, 0x23($s0)
/* 06F4 */ beql   $t6, $zero, .L9F0
/* 06F8 */ lw     $ra, 0x34($sp)
/* 06FC */ lwc1   $f4, 0xC($s1)
/* 0700 */ lui    $at, 0x3F80
/* 0704 */ mtc1   $at, $f0
/* 0708 */ swc1   $f4, 0x4C($sp)
/* 070C */ lwc1   $f6, 0x10($s1)
/* 0710 */ mtc1   $zero, $f10
/* 0714 */ mfc1   $a3, $f0
/* 0718 */ swc1   $f6, 0x50($sp)
/* 071C */ lwc1   $f8, 0x14($s1)
/* 0720 */ or     $a0, $s2, $zero
/* 0724 */ lw     $a1, 0x78($sp)
/* 0728 */ swc1   $f8, 0x54($sp)
/* 072C */ lh     $t7, 0x0($s1)
/* 0730 */ addiu  $a2, $sp, 0x40
/* 0734 */ sh     $t7, 0x40($sp)
/* 0738 */ lh     $t8, 0x2($s1)
/* 073C */ sh     $t8, 0x42($sp)
/* 0740 */ lh     $t9, 0x4($s1)
/* 0744 */ sw     $zero, 0x14($sp)
/* 0748 */ swc1   $f0, 0x48($sp)
/* 074C */ sh     $t9, 0x44($sp)
/* 0750 */ lw     $t9, GOT_func_800032C4($gp)
/* 0754 */ swc1   $f10, 0x10($sp)
/* 0758 */ jalr   $t9
/* 075C */ nop
/* 0760 */ lw     $gp, 0x30($sp)
/* 0764 */ addiu  $t4, $zero, 0x1
/* 0768 */ sw     $t4, 0x18($sp)
/* 076C */ lw     $t9, GOT_func_8003E18C($gp)
/* 0770 */ or     $a0, $s2, $zero
/* 0774 */ or     $a1, $zero, $zero
/* 0778 */ or     $a2, $zero, $zero
/* 077C */ addiu  $a3, $zero, 0x17
/* 0780 */ sw     $zero, 0x10($sp)
/* 0784 */ jalr   $t9
/* 0788 */ sw     $zero, 0x14($sp)
/* 078C */ lw     $gp, 0x30($sp)
/* 0790 */ lw     $t5, 0x7C($sp)
/* 0794 */ lw     $t6, 0x80($sp)
/* 0798 */ lw     $t9, GOT_bcopy($gp)
/* 079C */ lw     $a0, GOT_data($gp)
/* 07A0 */ lw     $v0, 0x0($t5)
/* 07A4 */ lw     $a1, 0x0($t6)
/* 07A8 */ addiu  $a2, $zero, 0x80
/* 07AC */ addiu  $a0, $a0, %lo(data_0)
/* 07B0 */ jalr   $t9
/* 07B4 */ sw     $v0, 0x6C($sp)
/* 07B8 */ lw     $gp, 0x30($sp)
/* 07BC */ lbu    $s1, 0x20($s0)
/* 07C0 */ lbu    $v1, 0x21($s0)
/* 07C4 */ lbu    $a3, 0x22($s0)
/* 07C8 */ lw     $t1, 0x0($s2)
/* 07CC */ lui    $t8, 0x100
/* 07D0 */ ori    $t8, $t8, 0x8010
/* 07D4 */ addiu  $t7, $t1, 0x8
/* 07D8 */ sw     $t7, 0x0($s2)
/* 07DC */ sw     $t8, 0x0($t1)
/* 07E0 */ lw     $t9, 0x7C($sp)
/* 07E4 */ lui    $at, 0x8000
/* 07E8 */ or     $a0, $s2, $zero
/* 07EC */ lw     $t4, 0x0($t9)
/* 07F0 */ addu   $t5, $t4, $at
/* 07F4 */ sw     $t5, 0x4($t1)
/* 07F8 */ lw     $t6, 0x80($sp)
/* 07FC */ lw     $t9, GOT_func_800418E8($gp)
/* 0800 */ addiu  $a2, $zero, 0x8
/* 0804 */ lw     $a1, 0x0($t6)
/* 0808 */ sb     $a3, 0x59($sp)
/* 080C */ jalr   $t9
/* 0810 */ sb     $v1, 0x5A($sp)
/* 0814 */ lw     $t0, 0x80($sp)
/* 0818 */ lw     $v0, 0x6C($sp)
/* 081C */ lbu    $v1, 0x5A($sp)
/* 0820 */ lw     $t7, 0x0($t0)
/* 0824 */ lbu    $a3, 0x59($sp)
/* 0828 */ lw     $gp, 0x30($sp)
/* 082C */ addiu  $t8, $t7, 0x80
/* 0830 */ sw     $t8, 0x0($t0)
/* 0834 */ lwc1   $f16, 0x8($s0)
/* 0838 */ lwc1   $f4, 0x10($s0)
/* 083C */ lwc1   $f8, 0x18($s0)
/* 0840 */ trunc.w.s $f18, $f16
/* 0844 */ lb     $t9, 0x24($s0)
/* 0848 */ lwc1   $f16, 0xC($s0)
/* 084C */ trunc.w.s $f6, $f4
/* 0850 */ mfc1   $a0, $f18
/* 0854 */ lwc1   $f4, 0x14($s0)
/* 0858 */ trunc.w.s $f10, $f8
/* 085C */ lwc1   $f8, 0x1C($s0)
/* 0860 */ addu   $t4, $a0, $t9
/* 0864 */ sh     $t4, 0x0($v0)
/* 0868 */ lb     $t5, 0x24($s0)
/* 086C */ mfc1   $a1, $f6
/* 0870 */ mfc1   $a2, $f10
/* 0874 */ addiu  $t0, $zero, 0x50
/* 0878 */ addu   $t6, $a1, $t5
/* 087C */ sh     $t6, 0x2($v0)
/* 0880 */ sb     $t0, 0xF($v0)
/* 0884 */ sb     $s1, 0xC($v0)
/* 0888 */ sb     $v1, 0xD($v0)
/* 088C */ sb     $a3, 0xE($v0)
/* 0890 */ sh     $a2, 0x4($v0)
/* 0894 */ lb     $t7, 0x24($s0)
/* 0898 */ trunc.w.s $f18, $f16
/* 089C */ addiu  $v0, $v0, 0x80
/* 08A0 */ subu   $t8, $a0, $t7
/* 08A4 */ sh     $t8, -0x70($v0)
/* 08A8 */ lb     $t9, 0x24($s0)
/* 08AC */ sb     $t0, -0x61($v0)
/* 08B0 */ sb     $s1, -0x64($v0)
/* 08B4 */ addu   $t4, $a1, $t9
/* 08B8 */ sh     $t4, -0x6E($v0)
/* 08BC */ sb     $v1, -0x63($v0)
/* 08C0 */ sb     $a3, -0x62($v0)
/* 08C4 */ sh     $a2, -0x6C($v0)
/* 08C8 */ lb     $t5, 0x24($s0)
/* 08CC */ mfc1   $t1, $f18
/* 08D0 */ trunc.w.s $f6, $f4
/* 08D4 */ addu   $t6, $a0, $t5
/* 08D8 */ sh     $t6, -0x60($v0)
/* 08DC */ lb     $t7, 0x24($s0)
/* 08E0 */ sb     $t0, -0x51($v0)
/* 08E4 */ sb     $s1, -0x54($v0)
/* 08E8 */ subu   $t8, $a1, $t7
/* 08EC */ sh     $t8, -0x5E($v0)
/* 08F0 */ sb     $v1, -0x53($v0)
/* 08F4 */ sb     $a3, -0x52($v0)
/* 08F8 */ sh     $a2, -0x5C($v0)
/* 08FC */ lb     $t9, 0x24($s0)
/* 0900 */ trunc.w.s $f10, $f8
/* 0904 */ mfc1   $t2, $f6
/* 0908 */ subu   $t4, $a0, $t9
/* 090C */ sh     $t4, -0x50($v0)
/* 0910 */ lb     $t5, 0x24($s0)
/* 0914 */ sb     $t0, -0x41($v0)
/* 0918 */ sb     $s1, -0x44($v0)
/* 091C */ subu   $t6, $a1, $t5
/* 0920 */ sh     $t6, -0x4E($v0)
/* 0924 */ sb     $v1, -0x43($v0)
/* 0928 */ sb     $a3, -0x42($v0)
/* 092C */ sh     $a2, -0x4C($v0)
/* 0930 */ lb     $t7, 0x24($s0)
/* 0934 */ mfc1   $t3, $f10
/* 0938 */ addu   $t8, $t1, $t7
/* 093C */ sh     $t8, -0x40($v0)
/* 0940 */ lb     $t9, 0x24($s0)
/* 0944 */ sb     $t0, -0x31($v0)
/* 0948 */ sb     $s1, -0x34($v0)
/* 094C */ addu   $t4, $t2, $t9
/* 0950 */ sh     $t4, -0x3E($v0)
/* 0954 */ sb     $v1, -0x33($v0)
/* 0958 */ sb     $a3, -0x32($v0)
/* 095C */ sh     $t3, -0x3C($v0)
/* 0960 */ lb     $t5, 0x24($s0)
/* 0964 */ subu   $t6, $t1, $t5
/* 0968 */ sh     $t6, -0x30($v0)
/* 096C */ lb     $t7, 0x24($s0)
/* 0970 */ sb     $t0, -0x21($v0)
/* 0974 */ sb     $s1, -0x24($v0)
/* 0978 */ addu   $t8, $t2, $t7
/* 097C */ sh     $t8, -0x2E($v0)
/* 0980 */ sb     $v1, -0x23($v0)
/* 0984 */ sb     $a3, -0x22($v0)
/* 0988 */ sh     $t3, -0x2C($v0)
/* 098C */ lb     $t9, 0x24($s0)
/* 0990 */ addu   $t4, $t1, $t9
/* 0994 */ sh     $t4, -0x20($v0)
/* 0998 */ lb     $t5, 0x24($s0)
/* 099C */ sb     $t0, -0x11($v0)
/* 09A0 */ sb     $s1, -0x14($v0)
/* 09A4 */ subu   $t6, $t2, $t5
/* 09A8 */ sh     $t6, -0x1E($v0)
/* 09AC */ sb     $v1, -0x13($v0)
/* 09B0 */ sb     $a3, -0x12($v0)
/* 09B4 */ sh     $t3, -0x1C($v0)
/* 09B8 */ lb     $t7, 0x24($s0)
/* 09BC */ subu   $t8, $t1, $t7
/* 09C0 */ sh     $t8, -0x10($v0)
/* 09C4 */ lb     $t9, 0x24($s0)
/* 09C8 */ sb     $t0, -0x1($v0)
/* 09CC */ sb     $s1, -0x4($v0)
/* 09D0 */ subu   $t4, $t2, $t9
/* 09D4 */ sh     $t4, -0xE($v0)
/* 09D8 */ sb     $v1, -0x3($v0)
/* 09DC */ sb     $a3, -0x2($v0)
/* 09E0 */ sh     $t3, -0xC($v0)
/* 09E4 */ lw     $t5, 0x7C($sp)
/* 09E8 */ sw     $v0, 0x0($t5)
/* 09EC */ lw     $ra, 0x34($sp)
.L9F0:
/* 09F0 */ lw     $s0, 0x24($sp)
/* 09F4 */ lw     $s1, 0x28($sp)
/* 09F8 */ lw     $s2, 0x2C($sp)
/* 09FC */ jr     $ra
/* 0A00 */ addiu  $sp, $sp, 0x70

# export 4
glabel LaserBeam_free
/* 0A04 */ lui    $gp, 0x0
/* 0A08 */ ori    $gp, $gp, 0x0
/* 0A0C */ nop
/* 0A10 */ addiu  $sp, $sp, -0x20
/* 0A14 */ sw     $ra, 0x1C($sp)
/* 0A18 */ sw     $gp, 0x18($sp)
/* 0A1C */ sw     $a1, 0x24($sp)
/* 0A20 */ lw     $v0, 0xB8($a0)
/* 0A24 */ lw     $a1, 0x4($v0)
/* 0A28 */ beql   $a1, $zero, .LA54
/* 0A2C */ lw     $ra, 0x1C($sp)
/* 0A30 */ lw     $t6, GOT_D_8008C9A4($gp)
/* 0A34 */ or     $a0, $a1, $zero
/* 0A38 */ lw     $t6, 0x0($t6)
/* 0A3C */ lw     $t7, 0x0($t6)
/* 0A40 */ lw     $t9, 0x1C($t7)  # D_8008C9A4[6]
/* 0A44 */ jalr   $t9
/* 0A48 */ nop
/* 0A4C */ lw     $gp, 0x18($sp)
/* 0A50 */ lw     $ra, 0x1C($sp)
.LA54:
/* 0A54 */ addiu  $sp, $sp, 0x20
/* 0A58 */ jr     $ra
/* 0A5C */ nop

# export 5
glabel LaserBeam_getModelFlags
/* 0A60 */ sw     $a0, 0x0($sp)
/* 0A64 */ or     $v0, $zero, $zero
/* 0A68 */ jr     $ra
/* 0A6C */ nop

# export 6
glabel LaserBeam_getStateSize
/* 0A70 */ sw     $a0, 0x0($sp)
/* 0A74 */ sw     $a1, 0x4($sp)
/* 0A78 */ addiu  $v0, $zero, 0x40
/* 0A7C */ jr     $ra
/* 0A80 */ nop
/* 0A84 */ nop
/* 0A88 */ nop
/* 0A8C */ nop

dll_rodata
ro_0:
    .word 0x3F4CCCCD  # 0.8f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x40000104  # 2.00006f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40010504  # 2.01593f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40020004  # 2.03125f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40040602  # 2.06287f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40030206  # 2.047f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40060703  # 2.09418f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40010307  # 2.01581f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40070501  # 2.10968f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
