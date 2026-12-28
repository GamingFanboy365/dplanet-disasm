# DLL 621 (id 0x819C): VFP_MiniFire (objects: VFP_MiniFire)
# text 0x6E0, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   VFP_MiniFire_ctor
dll_dtor   VFP_MiniFire_dtor
dll_export VFP_MiniFire_setup  # 0
dll_export VFP_MiniFire_control  # 1
dll_export VFP_MiniFire_update  # 2
dll_export VFP_MiniFire_print  # 3
dll_export VFP_MiniFire_free  # 4
dll_export VFP_MiniFire_getModelFlags  # 5
dll_export VFP_MiniFire_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C9C4, 0x10
got_import D_8008C9A4, 0x14
got_import func_80058680, 0x18
got_import D_8008C958, 0x1C
got_import func_800155C4, 0x20
got_import func_80022338, 0x24
got_import func_8003E9B4, 0x28
got_import func_80035000, 0x2C
got_import func_8003E9D0, 0x30
got_import D_8008C9B4, 0x34
dll_gp_relocs
    .word VFP_MiniFire_setup
    .word VFP_MiniFire_control
    .word VFP_MiniFire_print
    .word VFP_MiniFire_free
dll_data_relocs
dll_got_end

dll_text

glabel VFP_MiniFire_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_MiniFire_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_MiniFire_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a1, 0x3C($sp)
/* 0034 */ sw     $a2, 0x40($sp)
/* 0038 */ lw     $t6, 0xB8($a0)
/* 003C */ lui    $at, 0xC170
/* 0040 */ mtc1   $at, $f4
/* 0044 */ sw     $t6, 0x34($sp)
/* 0048 */ lui    $at, 0x43C8
/* 004C */ swc1   $f4, 0x28($a0)
/* 0050 */ lw     $t7, 0x3C($sp)
/* 0054 */ mtc1   $at, $f8
/* 0058 */ lwc1   $f0, 0x8($a0)
/* 005C */ lwc1   $f6, 0xC($t7)
/* 0060 */ lw     $t9, GOT_D_8008C9C4($gp)
/* 0064 */ add.s  $f16, $f0, $f0
/* 0068 */ addiu  $t8, $zero, -0x1
/* 006C */ addiu  $a1, $zero, 0x38C
/* 0070 */ add.s  $f10, $f6, $f8
/* 0074 */ swc1   $f16, 0x8($a0)
/* 0078 */ or     $a2, $zero, $zero
/* 007C */ addiu  $a3, $zero, 0x2
/* 0080 */ swc1   $f10, 0x10($a0)
/* 0084 */ lw     $t9, 0x0($t9)
/* 0088 */ sw     $a0, 0x38($sp)
/* 008C */ sw     $zero, 0x14($sp)
/* 0090 */ sw     $t8, 0x10($sp)
/* 0094 */ lw     $t0, 0x0($t9)
/* 0098 */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $gp, 0x28($sp)
/* 00A8 */ sw     $zero, 0x10($sp)
/* 00AC */ sw     $zero, 0x14($sp)
/* 00B0 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 00B4 */ sw     $zero, 0x18($sp)
/* 00B8 */ lw     $a3, 0x34($sp)
/* 00BC */ lw     $t1, 0x0($t1)
/* 00C0 */ lw     $a0, 0x38($sp)
/* 00C4 */ addiu  $a1, $zero, 0x5F8
/* 00C8 */ lw     $t2, 0x0($t1)
/* 00CC */ addiu  $a2, $zero, 0x7F
/* 00D0 */ addiu  $a3, $a3, 0x4
/* 00D4 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lw     $a0, 0x38($sp)
/* 00E4 */ lw     $gp, 0x28($sp)
/* 00E8 */ lhu    $t3, 0xB0($a0)
/* 00EC */ ori    $t4, $t3, 0x2000
/* 00F0 */ sh     $t4, 0xB0($a0)
/* 00F4 */ lw     $ra, 0x2C($sp)
/* 00F8 */ jr     $ra
/* 00FC */ addiu  $sp, $sp, 0x38

# export 1
glabel VFP_MiniFire_control
/* 0100 */ lui    $gp, 0x0
/* 0104 */ ori    $gp, $gp, 0x0
/* 0108 */ nop
/* 010C */ addiu  $sp, $sp, -0x80
/* 0110 */ sw     $s1, 0x2C($sp)
/* 0114 */ mtc1   $zero, $f2
/* 0118 */ or     $s1, $a0, $zero
/* 011C */ sw     $ra, 0x3C($sp)
/* 0120 */ sw     $gp, 0x38($sp)
/* 0124 */ sw     $s3, 0x34($sp)
/* 0128 */ sw     $s2, 0x30($sp)
/* 012C */ sw     $s0, 0x28($sp)
/* 0130 */ lw     $t6, 0x4C($s1)
/* 0134 */ sw     $t6, 0x78($sp)
/* 0138 */ lw     $s3, 0xB8($s1)
/* 013C */ lwc1   $f4, 0x0($s3)
/* 0140 */ c.eq.s $f2, $f4
/* 0144 */ nop
/* 0148 */ bc1fl  .L18C
/* 014C */ lui    $at, 0xC170
/* 0150 */ lw     $t9, GOT_func_80058680($gp)
/* 0154 */ lw     $a1, 0xC($s1)
/* 0158 */ lw     $a2, 0x10($s1)
/* 015C */ lw     $a3, 0x14($s1)
/* 0160 */ sw     $zero, 0x14($sp)
/* 0164 */ sw     $s3, 0x10($sp)
/* 0168 */ jalr   $t9
/* 016C */ or     $a0, $s1, $zero
/* 0170 */ lwc1   $f6, 0x10($s1)
/* 0174 */ lwc1   $f8, 0x0($s3)
/* 0178 */ lw     $gp, 0x38($sp)
/* 017C */ mtc1   $zero, $f2
/* 0180 */ sub.s  $f10, $f6, $f8
/* 0184 */ swc1   $f10, 0x0($s3)
/* 0188 */ lui    $at, 0xC170
.L18C:
/* 018C */ mtc1   $at, $f16
/* 0190 */ lwc1   $f0, 0x28($s1)
/* 0194 */ c.lt.s $f16, $f0
/* 0198 */ nop
/* 019C */ bc1f   .L1B8
/* 01A0 */ nop
/* 01A4 */ lw     $at, GOT_ro($gp)
/* 01A8 */ lwc1   $f18, %lo(ro_0)($at)
/* 01AC */ add.s  $f4, $f0, $f18
/* 01B0 */ swc1   $f4, 0x28($s1)
/* 01B4 */ lwc1   $f0, 0x28($s1)
.L1B8:
/* 01B8 */ lw     $v0, GOT_D_8008C958($gp)
/* 01BC */ lwc1   $f6, 0x24($s1)
/* 01C0 */ lwc1   $f16, 0xC($s1)
/* 01C4 */ lwc1   $f8, 0x0($v0)
/* 01C8 */ lwc1   $f4, 0x10($s1)
/* 01CC */ lui    $at, 0x3F80
/* 01D0 */ mul.s  $f10, $f6, $f8
/* 01D4 */ or     $a0, $zero, $zero
/* 01D8 */ addiu  $a1, $zero, 0x4
/* 01DC */ add.s  $f18, $f16, $f10
/* 01E0 */ lwc1   $f10, 0x2C($s1)
/* 01E4 */ swc1   $f18, 0xC($s1)
/* 01E8 */ lwc1   $f6, 0x0($v0)
/* 01EC */ mul.s  $f8, $f0, $f6
/* 01F0 */ add.s  $f16, $f4, $f8
/* 01F4 */ lwc1   $f4, 0x14($s1)
/* 01F8 */ swc1   $f16, 0x10($s1)
/* 01FC */ lwc1   $f18, 0x0($v0)
/* 0200 */ mtc1   $at, $f16
/* 0204 */ mul.s  $f6, $f10, $f18
/* 0208 */ add.s  $f8, $f4, $f6
/* 020C */ swc1   $f8, 0x14($s1)
/* 0210 */ lw     $t9, GOT_func_800155C4($gp)
/* 0214 */ swc1   $f2, 0x5C($sp)
/* 0218 */ swc1   $f2, 0x60($sp)
/* 021C */ swc1   $f2, 0x64($sp)
/* 0220 */ sh     $zero, 0x54($sp)
/* 0224 */ sh     $zero, 0x52($sp)
/* 0228 */ sh     $zero, 0x50($sp)
/* 022C */ jalr   $t9
/* 0230 */ swc1   $f16, 0x58($sp)
/* 0234 */ bnez   $v0, .L278
/* 0238 */ lw     $gp, 0x38($sp)
/* 023C */ lw     $s2, GOT_D_8008C9C4($gp)
/* 0240 */ addiu  $t7, $zero, -0x1
/* 0244 */ sw     $t7, 0x10($sp)
/* 0248 */ lw     $t8, 0x0($s2)
/* 024C */ sw     $zero, 0x14($sp)
/* 0250 */ lui    $s0, 0x8
/* 0254 */ lw     $t9, 0x0($t8)
/* 0258 */ ori    $a3, $s0, 0x1
/* 025C */ or     $a0, $s1, $zero
/* 0260 */ lw     $t9, 0x8($t9)  # D_8008C9C4[1]
/* 0264 */ addiu  $a1, $zero, 0x38A
/* 0268 */ addiu  $a2, $sp, 0x50
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x38($sp)
.L278:
/* 0278 */ lwc1   $f10, 0xC($s1)
/* 027C */ lwc1   $f18, 0x80($s1)
/* 0280 */ lwc1   $f4, 0x10($s1)
/* 0284 */ lwc1   $f6, 0x84($s1)
/* 0288 */ lwc1   $f8, 0x14($s1)
/* 028C */ lwc1   $f16, 0x88($s1)
/* 0290 */ lui    $at, 0x4040
/* 0294 */ mtc1   $at, $f14
/* 0298 */ sub.s  $f0, $f10, $f18
/* 029C */ lw     $t9, GOT_func_800155C4($gp)
/* 02A0 */ lui    $s0, 0x8
/* 02A4 */ sub.s  $f2, $f4, $f6
/* 02A8 */ ori    $s0, $s0, 0x1
/* 02AC */ lw     $s2, GOT_D_8008C9C4($gp)
/* 02B0 */ sub.s  $f12, $f8, $f16
/* 02B4 */ or     $a0, $zero, $zero
/* 02B8 */ addiu  $a1, $zero, 0x4
/* 02BC */ div.s  $f10, $f0, $f14
/* 02C0 */ div.s  $f18, $f2, $f14
/* 02C4 */ swc1   $f10, 0x5C($sp)
/* 02C8 */ div.s  $f4, $f12, $f14
/* 02CC */ swc1   $f18, 0x60($sp)
/* 02D0 */ jalr   $t9
/* 02D4 */ swc1   $f4, 0x64($sp)
/* 02D8 */ bnez   $v0, .L314
/* 02DC */ lw     $gp, 0x38($sp)
/* 02E0 */ lw     $t1, 0x0($s2)
/* 02E4 */ addiu  $t0, $zero, -0x1
/* 02E8 */ sw     $t0, 0x10($sp)
/* 02EC */ sw     $zero, 0x14($sp)
/* 02F0 */ lw     $t2, 0x0($t1)
/* 02F4 */ or     $a0, $s1, $zero
/* 02F8 */ addiu  $a1, $zero, 0x38A
/* 02FC */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 0300 */ addiu  $a2, $sp, 0x50
/* 0304 */ or     $a3, $s0, $zero
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x38($sp)
.L314:
/* 0314 */ lwc1   $f0, 0x5C($sp)
/* 0318 */ lwc1   $f2, 0x60($sp)
/* 031C */ lwc1   $f12, 0x64($sp)
/* 0320 */ add.s  $f0, $f0, $f0
/* 0324 */ lw     $t9, GOT_func_800155C4($gp)
/* 0328 */ or     $a0, $zero, $zero
/* 032C */ add.s  $f2, $f2, $f2
/* 0330 */ swc1   $f0, 0x5C($sp)
/* 0334 */ addiu  $a1, $zero, 0x4
/* 0338 */ add.s  $f12, $f12, $f12
/* 033C */ swc1   $f2, 0x60($sp)
/* 0340 */ jalr   $t9
/* 0344 */ swc1   $f12, 0x64($sp)
/* 0348 */ bnez   $v0, .L384
/* 034C */ lw     $gp, 0x38($sp)
/* 0350 */ lw     $t4, 0x0($s2)
/* 0354 */ addiu  $t3, $zero, -0x1
/* 0358 */ sw     $t3, 0x10($sp)
/* 035C */ sw     $zero, 0x14($sp)
/* 0360 */ lw     $t5, 0x0($t4)
/* 0364 */ or     $a0, $s1, $zero
/* 0368 */ addiu  $a1, $zero, 0x38A
/* 036C */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 0370 */ addiu  $a2, $sp, 0x50
/* 0374 */ or     $a3, $s0, $zero
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x38($sp)
.L384:
/* 0384 */ lw     $t9, GOT_func_800155C4($gp)
/* 0388 */ or     $a0, $zero, $zero
/* 038C */ addiu  $a1, $zero, 0x2
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ bnez   $v0, .L3D4
/* 039C */ lw     $gp, 0x38($sp)
/* 03A0 */ lw     $t7, 0x0($s2)
/* 03A4 */ addiu  $t6, $zero, -0x1
/* 03A8 */ sw     $t6, 0x10($sp)
/* 03AC */ sw     $zero, 0x14($sp)
/* 03B0 */ lw     $t8, 0x0($t7)
/* 03B4 */ or     $a0, $s1, $zero
/* 03B8 */ addiu  $a1, $zero, 0x38B
/* 03BC */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 03C0 */ addiu  $a2, $sp, 0x50
/* 03C4 */ addiu  $a3, $zero, 0x1
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $gp, 0x38($sp)
.L3D4:
/* 03D4 */ lw     $v0, 0x54($s1)
/* 03D8 */ addiu  $v1, $zero, 0x10
/* 03DC */ addiu  $t0, $zero, 0xB
/* 03E0 */ beqz   $v0, .L3F8
/* 03E4 */ addiu  $t1, $zero, 0x1
/* 03E8 */ sb     $t0, 0x5F($v0)
/* 03EC */ sb     $t1, 0x60($v0)
/* 03F0 */ sw     $v1, 0x40($v0)
/* 03F4 */ sw     $v1, 0x44($v0)
.L3F8:
/* 03F8 */ beql   $v0, $zero, .L410
/* 03FC */ lwc1   $f6, 0x10($s1)
/* 0400 */ lw     $t2, 0x48($v0)
/* 0404 */ bnez   $t2, .L430
/* 0408 */ nop
/* 040C */ lwc1   $f6, 0x10($s1)
.L410:
/* 0410 */ lwc1   $f8, 0x0($s3)
/* 0414 */ c.lt.s $f6, $f8
/* 0418 */ nop
/* 041C */ bc1fl  .L4D4
/* 0420 */ lbu    $t3, 0xA($s3)
/* 0424 */ lbu    $t3, 0xA($s3)
/* 0428 */ bnel   $t3, $zero, .L4D4
/* 042C */ lbu    $t3, 0xA($s3)
.L430:
/* 0430 */ lw     $t5, GOT_D_8008C9A4($gp)
/* 0434 */ addiu  $t4, $zero, 0x1
/* 0438 */ sb     $t4, 0xA($s3)
/* 043C */ lw     $t5, 0x0($t5)
/* 0440 */ addiu  $s0, $zero, 0xA
/* 0444 */ lw     $a0, 0x4($s3)
/* 0448 */ lw     $t6, 0x0($t5)
/* 044C */ lw     $t9, 0x1C($t6)  # D_8008C9A4[6]
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ lw     $gp, 0x38($sp)
/* 045C */ sw     $zero, 0x10($sp)
/* 0460 */ sw     $zero, 0x14($sp)
/* 0464 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 0468 */ sw     $zero, 0x18($sp)
/* 046C */ or     $a0, $s1, $zero
/* 0470 */ lw     $t7, 0x0($t7)
/* 0474 */ addiu  $a1, $zero, 0x5F9
/* 0478 */ addiu  $a2, $zero, 0x7F
/* 047C */ lw     $t8, 0x0($t7)
/* 0480 */ or     $a3, $zero, $zero
/* 0484 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ lw     $gp, 0x38($sp)
.L494:
/* 0494 */ lw     $t1, 0x0($s2)
/* 0498 */ addiu  $t0, $zero, -0x1
/* 049C */ sw     $t0, 0x10($sp)
/* 04A0 */ sw     $zero, 0x14($sp)
/* 04A4 */ lw     $t2, 0x0($t1)
/* 04A8 */ or     $a0, $s1, $zero
/* 04AC */ addiu  $a1, $zero, 0x38E
/* 04B0 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 04B4 */ addiu  $a2, $sp, 0x50
/* 04B8 */ addiu  $a3, $zero, 0x1
/* 04BC */ jalr   $t9
/* 04C0 */ nop
/* 04C4 */ addiu  $s0, $s0, -0x1
/* 04C8 */ bnez   $s0, .L494
/* 04CC */ lw     $gp, 0x38($sp)
/* 04D0 */ lbu    $t3, 0xA($s3)
.L4D4:
/* 04D4 */ lw     $t2, 0x78($sp)
/* 04D8 */ beql   $t3, $zero, .L51C
/* 04DC */ lwc1   $f18, 0x10($s1)
/* 04E0 */ lw     $at, GOT_D_8008C958($gp)
/* 04E4 */ lbu    $t4, 0x36($s1)
/* 04E8 */ lwc1   $f16, 0x0($at)
/* 04EC */ trunc.w.s $f10, $f16
/* 04F0 */ mfc1   $t8, $f10
/* 04F4 */ nop
/* 04F8 */ subu   $v0, $t4, $t8
/* 04FC */ sll    $t0, $v0, 16
/* 0500 */ sra    $v0, $t0, 16
/* 0504 */ bgez   $v0, .L510
/* 0508 */ nop
/* 050C */ or     $v0, $zero, $zero
.L510:
/* 0510 */ b      .L560
/* 0514 */ sb     $v0, 0x36($s1)
/* 0518 */ lwc1   $f18, 0x10($s1)
.L51C:
/* 051C */ lwc1   $f4, 0xC($t2)
/* 0520 */ lui    $at, 0x4416
/* 0524 */ mtc1   $at, $f8
/* 0528 */ sub.s  $f6, $f18, $f4
/* 052C */ lw     $t9, GOT_D_8008C9A4($gp)
/* 0530 */ lui    $at, 0x3E80
/* 0534 */ mtc1   $at, $f10
/* 0538 */ div.s  $f16, $f6, $f8
/* 053C */ lw     $t9, 0x0($t9)
/* 0540 */ lw     $a0, 0x4($s3)
/* 0544 */ lw     $t3, 0x0($t9)
/* 0548 */ lw     $t9, 0x18($t3)  # D_8008C9A4[5]
/* 054C */ add.s  $f18, $f16, $f10
/* 0550 */ mfc1   $a1, $f18
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ lw     $gp, 0x38($sp)
.L560:
/* 0560 */ lui    $at, 0x43B4
/* 0564 */ mtc1   $at, $f8
/* 0568 */ lwc1   $f6, 0x0($s3)
/* 056C */ lwc1   $f4, 0x10($s1)
/* 0570 */ sub.s  $f16, $f6, $f8
/* 0574 */ c.lt.s $f4, $f16
/* 0578 */ nop
/* 057C */ bc1fl  .L59C
/* 0580 */ lw     $ra, 0x3C($sp)
/* 0584 */ lw     $t9, GOT_func_80022338($gp)
/* 0588 */ or     $a0, $s1, $zero
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ lw     $gp, 0x38($sp)
/* 0598 */ lw     $ra, 0x3C($sp)
.L59C:
/* 059C */ lw     $s0, 0x28($sp)
/* 05A0 */ lw     $s1, 0x2C($sp)
/* 05A4 */ lw     $s2, 0x30($sp)
/* 05A8 */ lw     $s3, 0x34($sp)
/* 05AC */ jr     $ra
/* 05B0 */ addiu  $sp, $sp, 0x80

# export 2
glabel VFP_MiniFire_update
/* 05B4 */ sw     $a0, 0x0($sp)
/* 05B8 */ jr     $ra
/* 05BC */ nop

# export 3
glabel VFP_MiniFire_print
/* 05C0 */ lui    $gp, 0x0
/* 05C4 */ ori    $gp, $gp, 0x0
/* 05C8 */ nop
/* 05CC */ addiu  $sp, $sp, -0x28
/* 05D0 */ sw     $ra, 0x24($sp)
/* 05D4 */ sw     $gp, 0x20($sp)
/* 05D8 */ sw     $a0, 0x28($sp)
/* 05DC */ sw     $a1, 0x2C($sp)
/* 05E0 */ sw     $a2, 0x30($sp)
/* 05E4 */ sw     $a3, 0x34($sp)
/* 05E8 */ lb     $t6, 0x3F($sp)
/* 05EC */ lw     $t7, 0x28($sp)
/* 05F0 */ beql   $t6, $zero, .L660
/* 05F4 */ lw     $ra, 0x24($sp)
/* 05F8 */ lbu    $t8, 0x36($t7)
/* 05FC */ beql   $t8, $zero, .L660
/* 0600 */ lw     $ra, 0x24($sp)
/* 0604 */ lw     $t9, GOT_func_8003E9B4($gp)
/* 0608 */ addiu  $a0, $zero, 0x8
/* 060C */ jalr   $t9
/* 0610 */ nop
/* 0614 */ lw     $t9, 0x38($sp)
/* 0618 */ lw     $gp, 0x20($sp)
/* 061C */ lui    $at, 0x3F80
/* 0620 */ sw     $t9, 0x10($sp)
/* 0624 */ lw     $t9, GOT_func_80035000($gp)
/* 0628 */ mtc1   $at, $f4
/* 062C */ lw     $a0, 0x28($sp)
/* 0630 */ lw     $a1, 0x2C($sp)
/* 0634 */ lw     $a2, 0x30($sp)
/* 0638 */ lw     $a3, 0x34($sp)
/* 063C */ jalr   $t9
/* 0640 */ swc1   $f4, 0x14($sp)
/* 0644 */ lw     $gp, 0x20($sp)
/* 0648 */ addiu  $a0, $zero, 0x8
/* 064C */ lw     $t9, GOT_func_8003E9D0($gp)
/* 0650 */ jalr   $t9
/* 0654 */ nop
/* 0658 */ lw     $gp, 0x20($sp)
/* 065C */ lw     $ra, 0x24($sp)
.L660:
/* 0660 */ addiu  $sp, $sp, 0x28
/* 0664 */ jr     $ra
/* 0668 */ nop

# export 4
glabel VFP_MiniFire_free
/* 066C */ lui    $gp, 0x0
/* 0670 */ ori    $gp, $gp, 0x0
/* 0674 */ nop
/* 0678 */ addiu  $sp, $sp, -0x20
/* 067C */ sw     $ra, 0x1C($sp)
/* 0680 */ sw     $gp, 0x18($sp)
/* 0684 */ sw     $a1, 0x24($sp)
/* 0688 */ lw     $t6, GOT_D_8008C9B4($gp)
/* 068C */ lw     $t6, 0x0($t6)
/* 0690 */ lw     $t7, 0x0($t6)
/* 0694 */ lw     $t9, 0x18($t7)  # D_8008C9B4[5]
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x18($sp)
/* 06A4 */ lw     $ra, 0x1C($sp)
/* 06A8 */ addiu  $sp, $sp, 0x20
/* 06AC */ jr     $ra
/* 06B0 */ nop

# export 5
glabel VFP_MiniFire_getModelFlags
/* 06B4 */ sw     $a0, 0x0($sp)
/* 06B8 */ or     $v0, $zero, $zero
/* 06BC */ jr     $ra
/* 06C0 */ nop

# export 6
glabel VFP_MiniFire_getStateSize
/* 06C4 */ sw     $a0, 0x0($sp)
/* 06C8 */ sw     $a1, 0x4($sp)
/* 06CC */ addiu  $v0, $zero, 0xC
/* 06D0 */ jr     $ra
/* 06D4 */ nop
/* 06D8 */ nop
/* 06DC */ nop

dll_rodata
ro_0:
    .word 0xBCF5C28F  # -0.03f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000001
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
