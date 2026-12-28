# DLL 258 (id 0x8031): Caictua_Thorn (objects: Caictua_Thorn)
# text 0x630, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   Caictua_Thorn_ctor
dll_dtor   Caictua_Thorn_dtor
dll_export Caictua_Thorn_setup  # 0
dll_export Caictua_Thorn_control  # 1
dll_export Caictua_Thorn_update  # 2
dll_export Caictua_Thorn_print  # 3
dll_export Caictua_Thorn_free  # 4
dll_export Caictua_Thorn_getModelFlags  # 5
dll_export Caictua_Thorn_getStateSize  # 6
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
got_import func_80023914, 0x30
got_import func_80026128, 0x34
got_import func_80026940, 0x38
got_import func_8002674C, 0x3C
got_import func_8002394C, 0x40
got_import func_800013BC, 0x44
got_import func_80003B70, 0x48
got_import D_8008C9C4, 0x4C
got_import func_80035000, 0x50
got_import func_800013D0, 0x54
dll_gp_relocs
    .word Caictua_Thorn_setup
    .word Caictua_Thorn_control
    .word Caictua_Thorn_update
    .word Caictua_Thorn_print
    .word Caictua_Thorn_free
dll_data_relocs
dll_got_end

dll_text

glabel Caictua_Thorn_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Caictua_Thorn_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Caictua_Thorn_setup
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
/* 0064 */ beqz   $v0, .L90
/* 0068 */ nop
/* 006C */ lw     $t8, 0x30($v0)
/* 0070 */ lui    $at, 0x4020
/* 0074 */ mtc1   $at, $f6
/* 0078 */ ori    $t9, $t8, 0x810
/* 007C */ sw     $t9, 0x30($v0)
/* 0080 */ lw     $v0, 0x64($a0)
/* 0084 */ lwc1   $f4, 0x0($v0)
/* 0088 */ mul.s  $f8, $f4, $f6
/* 008C */ swc1   $f8, 0x2C($v0)
.L90:
/* 0090 */ lw     $t0, GOT_D_8008C9A4($gp)
/* 0094 */ sw     $zero, 0x10($sp)
/* 0098 */ sw     $zero, 0x14($sp)
/* 009C */ lw     $t0, 0x0($t0)
/* 00A0 */ sw     $zero, 0x18($sp)
/* 00A4 */ sw     $a0, 0x30($sp)
/* 00A8 */ lw     $t1, 0x0($t0)
/* 00AC */ addiu  $a1, $zero, 0x849
/* 00B0 */ addiu  $a2, $zero, 0x7F
/* 00B4 */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 00B8 */ or     $a3, $zero, $zero
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $a0, 0x30($sp)
/* 00C8 */ lw     $gp, 0x28($sp)
/* 00CC */ sw     $v0, 0xE0($a0)
/* 00D0 */ lw     $ra, 0x2C($sp)
/* 00D4 */ jr     $ra
/* 00D8 */ addiu  $sp, $sp, 0x30

# export 1
glabel Caictua_Thorn_control
/* 00DC */ lui    $gp, 0x0
/* 00E0 */ ori    $gp, $gp, 0x0
/* 00E4 */ nop
/* 00E8 */ addiu  $sp, $sp, -0x38
/* 00EC */ sw     $s2, 0x2C($sp)
/* 00F0 */ sw     $s0, 0x24($sp)
/* 00F4 */ lw     $s0, GOT_D_8008C958($gp)
/* 00F8 */ or     $s2, $a0, $zero
/* 00FC */ sw     $ra, 0x34($sp)
/* 0100 */ sw     $gp, 0x30($sp)
/* 0104 */ sw     $s1, 0x28($sp)
/* 0108 */ lw     $t6, 0xDC($s2)
/* 010C */ lwc1   $f8, 0x0($s0)
/* 0110 */ mtc1   $t6, $f4
/* 0114 */ nop
/* 0118 */ cvt.s.w $f6, $f4
/* 011C */ sub.s  $f10, $f6, $f8
/* 0120 */ trunc.w.s $f16, $f10
/* 0124 */ mfc1   $t9, $f16
/* 0128 */ nop
/* 012C */ bltz   $t9, .L150
/* 0130 */ sw     $t9, 0xDC($s2)
/* 0134 */ lw     $a0, GOT_D_8008C950($gp)
/* 0138 */ lbu    $v1, 0x36($s2)
/* 013C */ lbu    $a0, 0x0($a0)
/* 0140 */ or     $v0, $v1, $zero
/* 0144 */ slt    $at, $v1, $a0
/* 0148 */ beqz   $at, .L16C
/* 014C */ nop
.L150:
/* 0150 */ sb     $zero, 0x36($s2)
/* 0154 */ lw     $t9, GOT_func_80022338($gp)
/* 0158 */ or     $a0, $s2, $zero
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ b      .L420
/* 0168 */ lw     $gp, 0x30($sp)
.L16C:
/* 016C */ beqz   $v1, .L184
/* 0170 */ addiu  $at, $zero, 0xFF
/* 0174 */ beq    $v0, $at, .L184
/* 0178 */ subu   $t0, $v0, $a0
/* 017C */ b      .L420
/* 0180 */ sb     $t0, 0x36($s2)
.L184:
/* 0184 */ lw     $at, GOT_ro($gp)
/* 0188 */ lwc1   $f4, 0x0($s0)
/* 018C */ lwc1   $f8, 0x28($s2)
/* 0190 */ lwc1   $f18, %lo(ro_0)($at)
/* 0194 */ lh     $t1, 0x4($s2)
/* 0198 */ lwc1   $f12, 0x24($s2)
/* 019C */ mul.s  $f6, $f18, $f4
/* 01A0 */ addiu  $t2, $t1, 0x38E
/* 01A4 */ sh     $t2, 0x4($s2)
/* 01A8 */ lwc1   $f14, 0x2C($s2)
/* 01AC */ sub.s  $f10, $f8, $f6
/* 01B0 */ swc1   $f10, 0x28($s2)
/* 01B4 */ lw     $t9, GOT_func_800160E0($gp)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lwc1   $f0, 0x24($s2)
/* 01C4 */ lwc1   $f2, 0x2C($s2)
/* 01C8 */ lw     $gp, 0x30($sp)
/* 01CC */ mul.s  $f16, $f0, $f0
/* 01D0 */ sh     $v0, 0x0($s2)
/* 01D4 */ lw     $t9, GOT_sqrtf($gp)
/* 01D8 */ mul.s  $f18, $f2, $f2
/* 01DC */ jalr   $t9
/* 01E0 */ add.s  $f12, $f16, $f18
/* 01E4 */ lw     $gp, 0x30($sp)
/* 01E8 */ mov.s  $f12, $f0
/* 01EC */ lwc1   $f14, 0x28($s2)
/* 01F0 */ lw     $t9, GOT_func_800160E0($gp)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $gp, 0x30($sp)
/* 0200 */ addiu  $t3, $v0, -0x4000
/* 0204 */ sh     $t3, 0x2($s2)
/* 0208 */ lwc1   $f0, 0x0($s0)
/* 020C */ lwc1   $f4, 0x24($s2)
/* 0210 */ lwc1   $f6, 0x28($s2)
/* 0214 */ lwc1   $f16, 0x2C($s2)
/* 0218 */ mul.s  $f8, $f4, $f0
/* 021C */ lw     $t9, GOT_func_800239C0($gp)
/* 0220 */ or     $a0, $s2, $zero
/* 0224 */ mul.s  $f10, $f6, $f0
/* 0228 */ nop
/* 022C */ mul.s  $f18, $f16, $f0
/* 0230 */ mfc1   $a1, $f8
/* 0234 */ mfc1   $a2, $f10
/* 0238 */ mfc1   $a3, $f18
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $t4, 0xE0($s2)
/* 0248 */ lw     $gp, 0x30($sp)
/* 024C */ beqz   $t4, .L290
/* 0250 */ nop
/* 0254 */ lw     $t9, GOT_func_80023914($gp)
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x30($sp)
/* 0264 */ lw     $a0, 0xE0($s2)
/* 0268 */ or     $a1, $s2, $zero
/* 026C */ lw     $t5, GOT_D_8008C9A4($gp)
/* 0270 */ or     $a2, $v0, $zero
/* 0274 */ lui    $a3, 0x4316
/* 0278 */ lw     $t5, 0x0($t5)
/* 027C */ lw     $t6, 0x0($t5)
/* 0280 */ lw     $t9, 0x48($t6)  # D_8008C9A4[17]
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x30($sp)
.L290:
/* 0290 */ lw     $t9, GOT_func_80026128($gp)
/* 0294 */ or     $a0, $s2, $zero
/* 0298 */ addiu  $a1, $zero, 0xA
/* 029C */ addiu  $a2, $zero, 0x1
/* 02A0 */ jalr   $t9
/* 02A4 */ or     $a3, $zero, $zero
/* 02A8 */ lw     $gp, 0x30($sp)
/* 02AC */ or     $a0, $s2, $zero
/* 02B0 */ addiu  $a1, $zero, 0x2
/* 02B4 */ lw     $t9, GOT_func_80026940($gp)
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ lw     $gp, 0x30($sp)
/* 02C4 */ or     $a0, $s2, $zero
/* 02C8 */ lw     $t9, GOT_func_8002674C($gp)
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $t7, 0x54($s2)
/* 02D8 */ lw     $gp, 0x30($sp)
/* 02DC */ lw     $t8, 0x48($t7)
/* 02E0 */ beql   $t8, $zero, .L424
/* 02E4 */ lw     $ra, 0x34($sp)
/* 02E8 */ lw     $t9, GOT_func_80023914($gp)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $t0, 0x54($s2)
/* 02F8 */ lw     $gp, 0x30($sp)
/* 02FC */ lw     $t1, 0x48($t0)
/* 0300 */ beq    $v0, $t1, .L328
/* 0304 */ nop
/* 0308 */ lw     $t9, GOT_func_8002394C($gp)
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $t2, 0x54($s2)
/* 0318 */ lw     $gp, 0x30($sp)
/* 031C */ lw     $t3, 0x48($t2)
/* 0320 */ bnel   $v0, $t3, .L424
/* 0324 */ lw     $ra, 0x34($sp)
.L328:
/* 0328 */ lw     $t9, GOT_func_800013BC($gp)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x30($sp)
/* 0338 */ lui    $at, 0x3F80
/* 033C */ mtc1   $at, $f12
/* 0340 */ lw     $t9, GOT_func_80003B70($gp)
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x30($sp)
/* 0350 */ sw     $zero, 0x10($sp)
/* 0354 */ sw     $zero, 0x14($sp)
/* 0358 */ lw     $t4, GOT_D_8008C9A4($gp)
/* 035C */ sw     $zero, 0x18($sp)
/* 0360 */ or     $a0, $s2, $zero
/* 0364 */ lw     $t4, 0x0($t4)
/* 0368 */ addiu  $a1, $zero, 0x721
/* 036C */ addiu  $a2, $zero, 0x7F
/* 0370 */ lw     $t5, 0x0($t4)
/* 0374 */ or     $a3, $zero, $zero
/* 0378 */ lw     $t9, 0xC($t5)  # D_8008C9A4[2]
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ lw     $gp, 0x30($sp)
/* 0388 */ addiu  $s0, $zero, 0x18
/* 038C */ lw     $s1, GOT_D_8008C9C4($gp)
.L390:
/* 0390 */ lw     $t7, 0x0($s1)
/* 0394 */ addiu  $t6, $zero, -0x1
/* 0398 */ sw     $t6, 0x10($sp)
/* 039C */ sw     $zero, 0x14($sp)
/* 03A0 */ lw     $t8, 0x0($t7)
/* 03A4 */ or     $a0, $s2, $zero
/* 03A8 */ addiu  $a1, $zero, 0x343
/* 03AC */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 03B0 */ or     $a2, $zero, $zero
/* 03B4 */ addiu  $a3, $zero, 0x1
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ or     $v1, $s0, $zero
/* 03C4 */ lw     $gp, 0x30($sp)
/* 03C8 */ bnez   $s0, .L390
/* 03CC */ addiu  $s0, $s0, -0x1
/* 03D0 */ addiu  $t0, $zero, 0x78
/* 03D4 */ sw     $t0, 0xDC($s2)
/* 03D8 */ sb     $zero, 0x36($s2)
/* 03DC */ lw     $t9, GOT_func_800267A4($gp)
/* 03E0 */ or     $a0, $s2, $zero
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $v0, 0xE0($s2)
/* 03F0 */ lw     $gp, 0x30($sp)
/* 03F4 */ beql   $v0, $zero, .L424
/* 03F8 */ lw     $ra, 0x34($sp)
/* 03FC */ lw     $t1, GOT_D_8008C9A4($gp)
/* 0400 */ or     $a0, $v0, $zero
/* 0404 */ lw     $t1, 0x0($t1)
/* 0408 */ lw     $t2, 0x0($t1)
/* 040C */ lw     $t9, 0x1C($t2)  # D_8008C9A4[6]
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ lw     $gp, 0x30($sp)
/* 041C */ sw     $zero, 0xE0($s2)
.L420:
/* 0420 */ lw     $ra, 0x34($sp)
.L424:
/* 0424 */ lw     $s0, 0x24($sp)
/* 0428 */ lw     $s1, 0x28($sp)
/* 042C */ lw     $s2, 0x2C($sp)
/* 0430 */ jr     $ra
/* 0434 */ addiu  $sp, $sp, 0x38

# export 2
glabel Caictua_Thorn_update
/* 0438 */ lui    $gp, 0x0
/* 043C */ ori    $gp, $gp, 0x0
/* 0440 */ nop
/* 0444 */ addiu  $sp, $sp, -0x30
/* 0448 */ sw     $s0, 0x24($sp)
/* 044C */ or     $s0, $a0, $zero
/* 0450 */ sw     $ra, 0x2C($sp)
/* 0454 */ sw     $gp, 0x28($sp)
/* 0458 */ lw     $v0, 0x54($s0)
/* 045C */ lb     $t6, 0x9D($v0)
/* 0460 */ beql   $t6, $zero, .L520
/* 0464 */ lw     $ra, 0x2C($sp)
/* 0468 */ lwc1   $f4, 0x34($v0)
/* 046C */ mtc1   $zero, $f0
/* 0470 */ addiu  $t7, $zero, 0x78
/* 0474 */ swc1   $f4, 0xC($s0)
/* 0478 */ lwc1   $f6, 0x38($v0)
/* 047C */ addiu  $t8, $zero, 0xFE
/* 0480 */ or     $a0, $s0, $zero
/* 0484 */ swc1   $f6, 0x10($s0)
/* 0488 */ lwc1   $f8, 0x3C($v0)
/* 048C */ sw     $t7, 0xDC($s0)
/* 0490 */ sb     $t8, 0x36($s0)
/* 0494 */ swc1   $f0, 0x24($s0)
/* 0498 */ swc1   $f0, 0x28($s0)
/* 049C */ swc1   $f0, 0x2C($s0)
/* 04A0 */ swc1   $f8, 0x14($s0)
/* 04A4 */ lw     $t9, GOT_func_800267A4($gp)
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ lw     $gp, 0x28($sp)
/* 04B4 */ sw     $zero, 0x10($sp)
/* 04B8 */ sw     $zero, 0x14($sp)
/* 04BC */ lw     $t9, GOT_D_8008C9A4($gp)
/* 04C0 */ sw     $zero, 0x18($sp)
/* 04C4 */ or     $a0, $s0, $zero
/* 04C8 */ lw     $t9, 0x0($t9)
/* 04CC */ addiu  $a1, $zero, 0x722
/* 04D0 */ addiu  $a2, $zero, 0x40
/* 04D4 */ lw     $t0, 0x0($t9)
/* 04D8 */ or     $a3, $zero, $zero
/* 04DC */ lw     $t9, 0xC($t0)  # D_8008C9A4[2]
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ lw     $v0, 0xE0($s0)
/* 04EC */ lw     $gp, 0x28($sp)
/* 04F0 */ beql   $v0, $zero, .L520
/* 04F4 */ lw     $ra, 0x2C($sp)
/* 04F8 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 04FC */ or     $a0, $v0, $zero
/* 0500 */ lw     $t1, 0x0($t1)
/* 0504 */ lw     $t2, 0x0($t1)
/* 0508 */ lw     $t9, 0x1C($t2)  # D_8008C9A4[6]
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lw     $gp, 0x28($sp)
/* 0518 */ sw     $zero, 0xE0($s0)
/* 051C */ lw     $ra, 0x2C($sp)
.L520:
/* 0520 */ lw     $s0, 0x24($sp)
/* 0524 */ addiu  $sp, $sp, 0x30
/* 0528 */ jr     $ra
/* 052C */ nop

# export 3
glabel Caictua_Thorn_print
/* 0530 */ lui    $gp, 0x0
/* 0534 */ ori    $gp, $gp, 0x0
/* 0538 */ nop
/* 053C */ addiu  $sp, $sp, -0x28
/* 0540 */ sw     $ra, 0x24($sp)
/* 0544 */ sw     $gp, 0x20($sp)
/* 0548 */ lb     $t6, 0x3F($sp)
/* 054C */ lw     $t7, 0x38($sp)
/* 0550 */ lui    $at, 0x3F80
/* 0554 */ beql   $t6, $zero, .L578
/* 0558 */ lw     $ra, 0x24($sp)
/* 055C */ lw     $t9, GOT_func_80035000($gp)
/* 0560 */ mtc1   $at, $f18
/* 0564 */ sw     $t7, 0x10($sp)
/* 0568 */ jalr   $t9
/* 056C */ swc1   $f18, 0x14($sp)
/* 0570 */ lw     $gp, 0x20($sp)
/* 0574 */ lw     $ra, 0x24($sp)
.L578:
/* 0578 */ addiu  $sp, $sp, 0x28
/* 057C */ jr     $ra
/* 0580 */ nop

# export 4
glabel Caictua_Thorn_free
/* 0584 */ lui    $gp, 0x0
/* 0588 */ ori    $gp, $gp, 0x0
/* 058C */ nop
/* 0590 */ addiu  $sp, $sp, -0x20
/* 0594 */ sw     $a1, 0x24($sp)
/* 0598 */ or     $a1, $a0, $zero
/* 059C */ sw     $ra, 0x1C($sp)
/* 05A0 */ sw     $gp, 0x18($sp)
/* 05A4 */ sw     $a0, 0x20($sp)
/* 05A8 */ lw     $v0, 0xE0($a1)
/* 05AC */ beqz   $v0, .L5E0
/* 05B0 */ nop
/* 05B4 */ lw     $t6, GOT_D_8008C9A4($gp)
/* 05B8 */ sw     $a1, 0x20($sp)
/* 05BC */ or     $a0, $v0, $zero
/* 05C0 */ lw     $t6, 0x0($t6)
/* 05C4 */ lw     $t7, 0x0($t6)
/* 05C8 */ lw     $t9, 0x1C($t7)  # D_8008C9A4[6]
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ lw     $a1, 0x20($sp)
/* 05D8 */ lw     $gp, 0x18($sp)
/* 05DC */ sw     $zero, 0xE0($a1)
.L5E0:
/* 05E0 */ lw     $t9, GOT_func_800013D0($gp)
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x18($sp)
/* 05F0 */ lw     $ra, 0x1C($sp)
/* 05F4 */ addiu  $sp, $sp, 0x20
/* 05F8 */ jr     $ra
/* 05FC */ nop

# export 5
glabel Caictua_Thorn_getModelFlags
/* 0600 */ sw     $a0, 0x0($sp)
/* 0604 */ or     $v0, $zero, $zero
/* 0608 */ jr     $ra
/* 060C */ nop

# export 6
glabel Caictua_Thorn_getStateSize
/* 0610 */ sw     $a0, 0x0($sp)
/* 0614 */ sw     $a1, 0x4($sp)
/* 0618 */ or     $v0, $zero, $zero
/* 061C */ jr     $ra
/* 0620 */ nop
/* 0624 */ nop
/* 0628 */ nop
/* 062C */ nop

dll_rodata
ro_0:
    .word 0x3CF5C28F  # 0.03f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
