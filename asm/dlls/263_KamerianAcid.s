# DLL 263 (id 0x8036): KamerianAcid (objects: KamerianAcid)
# text 0x5C0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   KamerianAcid_ctor
dll_dtor   KamerianAcid_dtor
dll_export KamerianAcid_setup  # 0
dll_export KamerianAcid_control  # 1
dll_export KamerianAcid_update  # 2
dll_export KamerianAcid_print  # 3
dll_export KamerianAcid_free  # 4
dll_export KamerianAcid_getModelFlags  # 5
dll_export KamerianAcid_getStateSize  # 6
dll_header_end

dll_got
got_import func_800267A4, 0x10
got_import D_8008C9A4, 0x14
got_import D_8008C958, 0x18
got_import D_8008C950, 0x1C
got_import func_80022338, 0x20
got_import func_800160E0, 0x24
got_import sqrtf, 0x28
got_import func_800239C0, 0x2C
got_import func_800588D4, 0x30
got_import func_80026128, 0x34
got_import func_8002674C, 0x38
got_import func_80023914, 0x3C
got_import func_8002394C, 0x40
got_import func_800013BC, 0x44
got_import func_80003B70, 0x48
got_import D_8008C9C4, 0x4C
got_import func_80035000, 0x50
got_import func_800013D0, 0x54
dll_gp_relocs
    .word KamerianAcid_setup
    .word KamerianAcid_control
    .word KamerianAcid_update
    .word KamerianAcid_print
    .word KamerianAcid_free
dll_data_relocs
dll_got_end

dll_text

glabel KamerianAcid_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KamerianAcid_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KamerianAcid_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a1, 0x34($sp)
/* 0034 */ sw     $a2, 0x38($sp)
/* 0038 */ addiu  $t6, $zero, 0xB4
/* 003C */ addiu  $t7, $zero, 0xFF
/* 0040 */ sw     $t6, 0xDC($a0)
/* 0044 */ sb     $t7, 0x36($a0)
/* 0048 */ lw     $t9, GOT_func_800267A4($gp)
/* 004C */ sw     $a0, 0x30($sp)
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $a0, 0x30($sp)
/* 005C */ lw     $gp, 0x28($sp)
/* 0060 */ lw     $v0, 0x64($a0)
/* 0064 */ beqz   $v0, .L78
/* 0068 */ nop
/* 006C */ lw     $t8, 0x30($v0)
/* 0070 */ ori    $t9, $t8, 0x8A30
/* 0074 */ sw     $t9, 0x30($v0)
.L78:
/* 0078 */ lw     $t0, GOT_D_8008C9A4($gp)
/* 007C */ sw     $zero, 0x10($sp)
/* 0080 */ sw     $zero, 0x14($sp)
/* 0084 */ lw     $t0, 0x0($t0)
/* 0088 */ sw     $zero, 0x18($sp)
/* 008C */ addiu  $a1, $zero, 0x9AF
/* 0090 */ lw     $t1, 0x0($t0)
/* 0094 */ addiu  $a2, $zero, 0x7F
/* 0098 */ or     $a3, $zero, $zero
/* 009C */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x28($sp)
/* 00AC */ lw     $ra, 0x2C($sp)
/* 00B0 */ addiu  $sp, $sp, 0x30
/* 00B4 */ jr     $ra
/* 00B8 */ nop

# export 1
glabel KamerianAcid_control
/* 00BC */ lui    $gp, 0x0
/* 00C0 */ ori    $gp, $gp, 0x0
/* 00C4 */ nop
/* 00C8 */ addiu  $sp, $sp, -0x58
/* 00CC */ sw     $s2, 0x2C($sp)
/* 00D0 */ sw     $s1, 0x28($sp)
/* 00D4 */ lw     $s1, GOT_D_8008C958($gp)
/* 00D8 */ or     $s2, $a0, $zero
/* 00DC */ sw     $ra, 0x34($sp)
/* 00E0 */ sw     $gp, 0x30($sp)
/* 00E4 */ sw     $s0, 0x24($sp)
/* 00E8 */ lw     $t6, 0xDC($s2)
/* 00EC */ lwc1   $f8, 0x0($s1)
/* 00F0 */ lw     $s0, 0x64($s2)
/* 00F4 */ mtc1   $t6, $f4
/* 00F8 */ nop
/* 00FC */ cvt.s.w $f6, $f4
/* 0100 */ sub.s  $f10, $f6, $f8
/* 0104 */ trunc.w.s $f16, $f10
/* 0108 */ mfc1   $t9, $f16
/* 010C */ nop
/* 0110 */ bltz   $t9, .L134
/* 0114 */ sw     $t9, 0xDC($s2)
/* 0118 */ lw     $a0, GOT_D_8008C950($gp)
/* 011C */ lbu    $v1, 0x36($s2)
/* 0120 */ lbu    $a0, 0x0($a0)
/* 0124 */ or     $v0, $v1, $zero
/* 0128 */ slt    $at, $v1, $a0
/* 012C */ beqz   $at, .L150
/* 0130 */ nop
.L134:
/* 0134 */ sb     $zero, 0x36($s2)
/* 0138 */ lw     $t9, GOT_func_80022338($gp)
/* 013C */ or     $a0, $s2, $zero
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ b      .L434
/* 014C */ lw     $gp, 0x30($sp)
.L150:
/* 0150 */ beqz   $v1, .L168
/* 0154 */ addiu  $at, $zero, 0xFF
/* 0158 */ beq    $v0, $at, .L168
/* 015C */ subu   $t0, $v0, $a0
/* 0160 */ b      .L434
/* 0164 */ sb     $t0, 0x36($s2)
.L168:
/* 0168 */ lw     $at, GOT_ro($gp)
/* 016C */ lwc1   $f4, 0x0($s1)
/* 0170 */ lwc1   $f8, 0x28($s2)
/* 0174 */ lwc1   $f18, %lo(ro_0)($at)
/* 0178 */ lwc1   $f12, 0x24($s2)
/* 017C */ lwc1   $f14, 0x2C($s2)
/* 0180 */ mul.s  $f6, $f18, $f4
/* 0184 */ add.s  $f10, $f8, $f6
/* 0188 */ swc1   $f10, 0x28($s2)
/* 018C */ lw     $t9, GOT_func_800160E0($gp)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lwc1   $f0, 0x24($s2)
/* 019C */ lwc1   $f2, 0x2C($s2)
/* 01A0 */ lw     $gp, 0x30($sp)
/* 01A4 */ mul.s  $f16, $f0, $f0
/* 01A8 */ sh     $v0, 0x0($s2)
/* 01AC */ lw     $t9, GOT_sqrtf($gp)
/* 01B0 */ mul.s  $f18, $f2, $f2
/* 01B4 */ jalr   $t9
/* 01B8 */ add.s  $f12, $f16, $f18
/* 01BC */ lw     $gp, 0x30($sp)
/* 01C0 */ mov.s  $f12, $f0
/* 01C4 */ lwc1   $f14, 0x28($s2)
/* 01C8 */ lw     $t9, GOT_func_800160E0($gp)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x30($sp)
/* 01D8 */ addiu  $t1, $v0, -0x4000
/* 01DC */ sh     $t1, 0x2($s2)
/* 01E0 */ lwc1   $f0, 0x0($s1)
/* 01E4 */ lwc1   $f4, 0x24($s2)
/* 01E8 */ lwc1   $f6, 0x28($s2)
/* 01EC */ lwc1   $f16, 0x2C($s2)
/* 01F0 */ mul.s  $f8, $f4, $f0
/* 01F4 */ lw     $t9, GOT_func_800239C0($gp)
/* 01F8 */ or     $a0, $s2, $zero
/* 01FC */ mul.s  $f10, $f6, $f0
/* 0200 */ nop
/* 0204 */ mul.s  $f18, $f16, $f0
/* 0208 */ mfc1   $a1, $f8
/* 020C */ mfc1   $a2, $f10
/* 0210 */ mfc1   $a3, $f18
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lwc1   $f4, 0xC($s2)
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ addiu  $t2, $sp, 0x4C
/* 0228 */ swc1   $f4, 0x20($s0)
/* 022C */ lwc1   $f8, 0x14($s2)
/* 0230 */ or     $a0, $s2, $zero
/* 0234 */ swc1   $f8, 0x28($s0)
/* 0238 */ lw     $t9, GOT_func_800588D4($gp)
/* 023C */ lw     $a3, 0x14($s2)
/* 0240 */ lw     $a2, 0x10($s2)
/* 0244 */ lw     $a1, 0xC($s2)
/* 0248 */ sw     $zero, 0x14($sp)
/* 024C */ jalr   $t9
/* 0250 */ sw     $t2, 0x10($sp)
/* 0254 */ beqz   $v0, .L26C
/* 0258 */ lw     $gp, 0x30($sp)
/* 025C */ lwc1   $f6, 0x10($s2)
/* 0260 */ lwc1   $f10, 0x4C($sp)
/* 0264 */ sub.s  $f16, $f6, $f10
/* 0268 */ swc1   $f16, 0x24($s0)
.L26C:
/* 026C */ lw     $t9, GOT_func_80026128($gp)
/* 0270 */ or     $a0, $s2, $zero
/* 0274 */ addiu  $a1, $zero, 0xA
/* 0278 */ addiu  $a2, $zero, 0x1
/* 027C */ jalr   $t9
/* 0280 */ or     $a3, $zero, $zero
/* 0284 */ lw     $gp, 0x30($sp)
/* 0288 */ or     $a0, $s2, $zero
/* 028C */ lw     $t9, GOT_func_8002674C($gp)
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $t3, 0x54($s2)
/* 029C */ lw     $gp, 0x30($sp)
/* 02A0 */ lw     $t4, 0x48($t3)
/* 02A4 */ beqz   $t4, .L3B8
/* 02A8 */ nop
/* 02AC */ lw     $t9, GOT_func_80023914($gp)
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lw     $t5, 0x54($s2)
/* 02BC */ lw     $gp, 0x30($sp)
/* 02C0 */ lw     $t6, 0x48($t5)
/* 02C4 */ beq    $v0, $t6, .L2EC
/* 02C8 */ nop
/* 02CC */ lw     $t9, GOT_func_8002394C($gp)
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $t7, 0x54($s2)
/* 02DC */ lw     $gp, 0x30($sp)
/* 02E0 */ lw     $t8, 0x48($t7)
/* 02E4 */ bne    $v0, $t8, .L3B8
/* 02E8 */ nop
.L2EC:
/* 02EC */ lw     $t9, GOT_func_800013BC($gp)
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x30($sp)
/* 02FC */ lui    $at, 0x3F80
/* 0300 */ mtc1   $at, $f12
/* 0304 */ lw     $t9, GOT_func_80003B70($gp)
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x30($sp)
/* 0314 */ sw     $zero, 0x10($sp)
/* 0318 */ sw     $zero, 0x14($sp)
/* 031C */ lw     $t9, GOT_D_8008C9A4($gp)
/* 0320 */ sw     $zero, 0x18($sp)
/* 0324 */ or     $a0, $s2, $zero
/* 0328 */ lw     $t9, 0x0($t9)
/* 032C */ addiu  $a1, $zero, 0x9B0
/* 0330 */ addiu  $a2, $zero, 0x7F
/* 0334 */ lw     $t0, 0x0($t9)
/* 0338 */ or     $a3, $zero, $zero
/* 033C */ lw     $t9, 0xC($t0)  # D_8008C9A4[2]
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x30($sp)
/* 034C */ addiu  $s0, $zero, 0x18
/* 0350 */ lw     $s1, GOT_D_8008C9C4($gp)
.L354:
/* 0354 */ lw     $t2, 0x0($s1)
/* 0358 */ addiu  $t1, $zero, -0x1
/* 035C */ sw     $t1, 0x10($sp)
/* 0360 */ sw     $zero, 0x14($sp)
/* 0364 */ lw     $t3, 0x0($t2)
/* 0368 */ or     $a0, $s2, $zero
/* 036C */ addiu  $a1, $zero, 0x343
/* 0370 */ lw     $t9, 0x8($t3)  # D_8008C9C4[1]
/* 0374 */ or     $a2, $zero, $zero
/* 0378 */ addiu  $a3, $zero, 0x1
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ or     $v1, $s0, $zero
/* 0388 */ lw     $gp, 0x30($sp)
/* 038C */ bnez   $s0, .L354
/* 0390 */ addiu  $s0, $s0, -0x1
/* 0394 */ addiu  $t4, $zero, 0x78
/* 0398 */ sw     $t4, 0xDC($s2)
/* 039C */ sb     $zero, 0x36($s2)
/* 03A0 */ lw     $t9, GOT_func_800267A4($gp)
/* 03A4 */ or     $a0, $s2, $zero
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ b      .L434
/* 03B4 */ lw     $gp, 0x30($sp)
.L3B8:
/* 03B8 */ lw     $s1, GOT_D_8008C9C4($gp)
/* 03BC */ addiu  $t5, $zero, -0x1
/* 03C0 */ sw     $t5, 0x10($sp)
/* 03C4 */ lw     $t6, 0x0($s1)
/* 03C8 */ sw     $zero, 0x14($sp)
/* 03CC */ or     $a0, $s2, $zero
/* 03D0 */ lw     $t7, 0x0($t6)
/* 03D4 */ addiu  $a1, $zero, 0x4B5
/* 03D8 */ or     $a2, $zero, $zero
/* 03DC */ lw     $t9, 0x8($t7)  # D_8008C9C4[1]
/* 03E0 */ addiu  $a3, $zero, 0x1
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $gp, 0x30($sp)
/* 03F0 */ addiu  $s0, $zero, 0x3
.L3F4:
/* 03F4 */ lw     $t0, 0x0($s1)
/* 03F8 */ addiu  $t8, $zero, -0x1
/* 03FC */ sw     $t8, 0x10($sp)
/* 0400 */ sw     $zero, 0x14($sp)
/* 0404 */ lw     $t1, 0x0($t0)
/* 0408 */ or     $a0, $s2, $zero
/* 040C */ addiu  $a1, $zero, 0x4BA
/* 0410 */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 0414 */ or     $a2, $zero, $zero
/* 0418 */ addiu  $a3, $zero, 0x1
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ or     $v1, $s0, $zero
/* 0428 */ lw     $gp, 0x30($sp)
/* 042C */ bnez   $s0, .L3F4
/* 0430 */ addiu  $s0, $s0, -0x1
.L434:
/* 0434 */ lw     $ra, 0x34($sp)
/* 0438 */ lw     $s0, 0x24($sp)
/* 043C */ lw     $s1, 0x28($sp)
/* 0440 */ lw     $s2, 0x2C($sp)
/* 0444 */ jr     $ra
/* 0448 */ addiu  $sp, $sp, 0x58

# export 2
glabel KamerianAcid_update
/* 044C */ lui    $gp, 0x0
/* 0450 */ ori    $gp, $gp, 0x0
/* 0454 */ nop
/* 0458 */ addiu  $sp, $sp, -0x30
/* 045C */ sw     $ra, 0x2C($sp)
/* 0460 */ sw     $gp, 0x28($sp)
/* 0464 */ lw     $v0, 0x54($a0)
/* 0468 */ lb     $t6, 0x9D($v0)
/* 046C */ beql   $t6, $zero, .L4F8
/* 0470 */ lw     $ra, 0x2C($sp)
/* 0474 */ lwc1   $f4, 0x34($v0)
/* 0478 */ mtc1   $zero, $f0
/* 047C */ addiu  $t7, $zero, 0x78
/* 0480 */ swc1   $f4, 0xC($a0)
/* 0484 */ lwc1   $f6, 0x38($v0)
/* 0488 */ swc1   $f6, 0x10($a0)
/* 048C */ lwc1   $f8, 0x3C($v0)
/* 0490 */ sw     $t7, 0xDC($a0)
/* 0494 */ sb     $zero, 0x36($a0)
/* 0498 */ swc1   $f0, 0x24($a0)
/* 049C */ swc1   $f0, 0x28($a0)
/* 04A0 */ swc1   $f0, 0x2C($a0)
/* 04A4 */ swc1   $f8, 0x14($a0)
/* 04A8 */ lw     $t9, GOT_func_800267A4($gp)
/* 04AC */ sw     $a0, 0x30($sp)
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ lw     $gp, 0x28($sp)
/* 04BC */ sw     $zero, 0x10($sp)
/* 04C0 */ sw     $zero, 0x14($sp)
/* 04C4 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 04C8 */ sw     $zero, 0x18($sp)
/* 04CC */ lw     $a0, 0x30($sp)
/* 04D0 */ lw     $t8, 0x0($t8)
/* 04D4 */ addiu  $a1, $zero, 0x9B0
/* 04D8 */ addiu  $a2, $zero, 0x40
/* 04DC */ lw     $t9, 0x0($t8)
/* 04E0 */ or     $a3, $zero, $zero
/* 04E4 */ lw     $t9, 0xC($t9)  # D_8008C9A4[2]
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ lw     $gp, 0x28($sp)
/* 04F4 */ lw     $ra, 0x2C($sp)
.L4F8:
/* 04F8 */ addiu  $sp, $sp, 0x30
/* 04FC */ jr     $ra
/* 0500 */ nop

# export 3
glabel KamerianAcid_print
/* 0504 */ lui    $gp, 0x0
/* 0508 */ ori    $gp, $gp, 0x0
/* 050C */ nop
/* 0510 */ addiu  $sp, $sp, -0x28
/* 0514 */ sw     $ra, 0x24($sp)
/* 0518 */ sw     $gp, 0x20($sp)
/* 051C */ lb     $t6, 0x3F($sp)
/* 0520 */ lw     $t7, 0x38($sp)
/* 0524 */ lui    $at, 0x3F80
/* 0528 */ beql   $t6, $zero, .L54C
/* 052C */ lw     $ra, 0x24($sp)
/* 0530 */ lw     $t9, GOT_func_80035000($gp)
/* 0534 */ mtc1   $at, $f18
/* 0538 */ sw     $t7, 0x10($sp)
/* 053C */ jalr   $t9
/* 0540 */ swc1   $f18, 0x14($sp)
/* 0544 */ lw     $gp, 0x20($sp)
/* 0548 */ lw     $ra, 0x24($sp)
.L54C:
/* 054C */ addiu  $sp, $sp, 0x28
/* 0550 */ jr     $ra
/* 0554 */ nop

# export 4
glabel KamerianAcid_free
/* 0558 */ lui    $gp, 0x0
/* 055C */ ori    $gp, $gp, 0x0
/* 0560 */ nop
/* 0564 */ addiu  $sp, $sp, -0x20
/* 0568 */ sw     $ra, 0x1C($sp)
/* 056C */ sw     $gp, 0x18($sp)
/* 0570 */ sw     $a0, 0x20($sp)
/* 0574 */ sw     $a1, 0x24($sp)
/* 0578 */ lw     $t9, GOT_func_800013D0($gp)
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ lw     $gp, 0x18($sp)
/* 0588 */ lw     $ra, 0x1C($sp)
/* 058C */ addiu  $sp, $sp, 0x20
/* 0590 */ jr     $ra
/* 0594 */ nop

# export 5
glabel KamerianAcid_getModelFlags
/* 0598 */ sw     $a0, 0x0($sp)
/* 059C */ or     $v0, $zero, $zero
/* 05A0 */ jr     $ra
/* 05A4 */ nop

# export 6
glabel KamerianAcid_getStateSize
/* 05A8 */ sw     $a0, 0x0($sp)
/* 05AC */ sw     $a1, 0x4($sp)
/* 05B0 */ or     $v0, $zero, $zero
/* 05B4 */ jr     $ra
/* 05B8 */ nop
/* 05BC */ nop

dll_rodata
ro_0:
    .word 0xBE6147AE  # -0.22f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
