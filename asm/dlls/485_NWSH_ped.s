# DLL 485 (id 0x8114): NWSH_ped (objects: NWSH_ped)
# text 0x6A0, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   NWSH_ped_ctor
dll_dtor   NWSH_ped_dtor
dll_export NWSH_ped_setup  # 0
dll_export NWSH_ped_control  # 1
dll_export NWSH_ped_update  # 2
dll_export NWSH_ped_print  # 3
dll_export NWSH_ped_free  # 4
dll_export NWSH_ped_getModelFlags  # 5
dll_export NWSH_ped_getStateSize  # 6
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import func_800348A0, 0x14
got_import func_80023914, 0x18
got_import func_800147EC, 0x1C
got_import D_8008C9A4, 0x20
got_import D_8008C950, 0x24
got_import func_80010C44, 0x28
got_import func_8001621C, 0x2C
got_import func_80014670, 0x30
got_import D_8008C9C4, 0x34
got_import D_8008C958, 0x38
got_import func_80035000, 0x3C
dll_gp_relocs
    .word NWSH_ped_setup
    .word NWSH_ped_control
    .word NWSH_ped_print
dll_data_relocs
dll_got_end

dll_text

glabel NWSH_ped_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWSH_ped_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWSH_ped_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ lw     $at, GOT_ro($gp)
/* 002C */ sw     $s0, 0x14($sp)
/* 0030 */ or     $s0, $a0, $zero
/* 0034 */ sw     $ra, 0x1C($sp)
/* 0038 */ sw     $gp, 0x18($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ sw     $a2, 0x30($sp)
/* 0044 */ lwc1   $f0, %lo(ro_0)($at)
/* 0048 */ lw     $at, GOT_ro($gp)
/* 004C */ lw     $v1, 0xB8($s0)
/* 0050 */ addiu  $a0, $zero, 0x19
/* 0054 */ lwc1   $f4, %lo(ro_4)($at)
/* 0058 */ swc1   $f0, 0x4($v1)
/* 005C */ swc1   $f0, 0x8($v1)
/* 0060 */ swc1   $f4, 0x0($v1)
/* 0064 */ lw     $t9, GOT_func_800155C4($gp)
/* 0068 */ addiu  $a1, $zero, 0x4B
/* 006C */ sw     $v1, 0x24($sp)
/* 0070 */ jalr   $t9
/* 0074 */ nop
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ mtc1   $v0, $f6
/* 0080 */ lw     $v1, 0x24($sp)
/* 0084 */ lw     $at, GOT_ro($gp)
/* 0088 */ cvt.s.w $f8, $f6
/* 008C */ addiu  $a0, $zero, 0x28
/* 0090 */ lwc1   $f10, %lo(ro_8)($at)
/* 0094 */ addiu  $a1, $zero, 0x46
/* 0098 */ mul.s  $f16, $f8, $f10
/* 009C */ swc1   $f16, 0x18($v1)
/* 00A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ mtc1   $v0, $f4
/* 00B0 */ lw     $v1, 0x24($sp)
/* 00B4 */ lw     $gp, 0x18($sp)
/* 00B8 */ cvt.s.w $f6, $f4
/* 00BC */ lwc1   $f18, 0x18($v1)
/* 00C0 */ lwc1   $f10, 0x10($v1)
/* 00C4 */ lwc1   $f16, 0x4($v1)
/* 00C8 */ lui    $at, 0x437F
/* 00CC */ mtc1   $at, $f0
/* 00D0 */ div.s  $f8, $f18, $f6
/* 00D4 */ mtc1   $zero, $f12
/* 00D8 */ add.s  $f4, $f10, $f16
/* 00DC */ swc1   $f12, 0x20($v1)
/* 00E0 */ swc1   $f12, 0x24($v1)
/* 00E4 */ swc1   $f4, 0x10($v1)
/* 00E8 */ lwc1   $f2, 0x10($v1)
/* 00EC */ c.lt.s $f0, $f2
/* 00F0 */ swc1   $f8, 0x1C($v1)
/* 00F4 */ bc1fl  .L108
/* 00F8 */ c.lt.s $f2, $f12
/* 00FC */ b      .L118
/* 0100 */ swc1   $f0, 0x10($v1)
/* 0104 */ c.lt.s $f2, $f12
.L108:
/* 0108 */ nop
/* 010C */ bc1fl  .L11C
/* 0110 */ lwc1   $f18, 0x14($v1)
/* 0114 */ swc1   $f0, 0x10($v1)
.L118:
/* 0118 */ lwc1   $f18, 0x14($v1)
.L11C:
/* 011C */ lwc1   $f6, 0x8($v1)
/* 0120 */ add.s  $f8, $f18, $f6
/* 0124 */ swc1   $f8, 0x14($v1)
/* 0128 */ lwc1   $f2, 0x14($v1)
/* 012C */ c.lt.s $f0, $f2
/* 0130 */ nop
/* 0134 */ bc1fl  .L148
/* 0138 */ c.lt.s $f2, $f12
/* 013C */ b      .L158
/* 0140 */ swc1   $f0, 0x14($v1)
/* 0144 */ c.lt.s $f2, $f12
.L148:
/* 0148 */ nop
/* 014C */ bc1f   .L158
/* 0150 */ nop
/* 0154 */ swc1   $f0, 0x14($v1)
.L158:
/* 0158 */ lw     $t9, GOT_func_800348A0($gp)
/* 015C */ or     $a0, $s0, $zero
/* 0160 */ or     $a1, $zero, $zero
/* 0164 */ jalr   $t9
/* 0168 */ or     $a2, $zero, $zero
/* 016C */ beqz   $v0, .L188
/* 0170 */ lw     $gp, 0x18($sp)
/* 0174 */ addiu  $v1, $zero, 0x1E
/* 0178 */ addiu  $t6, $zero, 0xA
/* 017C */ sb     $v1, 0xC($v0)
/* 0180 */ sb     $t6, 0xD($v0)
/* 0184 */ sb     $v1, 0xE($v0)
.L188:
/* 0188 */ lwc1   $f10, 0xC($s0)
/* 018C */ lwc1   $f16, 0x10($s0)
/* 0190 */ lwc1   $f4, 0x14($s0)
/* 0194 */ swc1   $f10, 0x18($s0)
/* 0198 */ swc1   $f16, 0x1C($s0)
/* 019C */ swc1   $f4, 0x20($s0)
/* 01A0 */ lw     $ra, 0x1C($sp)
/* 01A4 */ lw     $s0, 0x14($sp)
/* 01A8 */ addiu  $sp, $sp, 0x28
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 1
glabel NWSH_ped_control
/* 01B4 */ lui    $gp, 0x0
/* 01B8 */ ori    $gp, $gp, 0x0
/* 01BC */ nop
/* 01C0 */ addiu  $sp, $sp, -0x48
/* 01C4 */ sw     $s2, 0x30($sp)
/* 01C8 */ or     $s2, $a0, $zero
/* 01CC */ sw     $ra, 0x3C($sp)
/* 01D0 */ sw     $gp, 0x38($sp)
/* 01D4 */ sw     $s3, 0x34($sp)
/* 01D8 */ sw     $s1, 0x2C($sp)
/* 01DC */ sw     $s0, 0x28($sp)
/* 01E0 */ lw     $t9, GOT_func_80023914($gp)
/* 01E4 */ lw     $s3, 0xB8($s2)
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x38($sp)
/* 01F4 */ beqz   $v0, .L5F4
/* 01F8 */ or     $s0, $v0, $zero
/* 01FC */ lw     $t9, GOT_func_800348A0($gp)
/* 0200 */ or     $a0, $s2, $zero
/* 0204 */ or     $a1, $zero, $zero
/* 0208 */ jalr   $t9
/* 020C */ or     $a2, $zero, $zero
/* 0210 */ lw     $gp, 0x38($sp)
/* 0214 */ sw     $v0, 0x40($sp)
/* 0218 */ addiu  $a0, $zero, 0x5BE
/* 021C */ lw     $t9, GOT_func_800147EC($gp)
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ bnez   $v0, .L5F4
/* 022C */ lw     $gp, 0x38($sp)
/* 0230 */ lw     $v1, GOT_data($gp)
/* 0234 */ lh     $v1, %lo(data_4)($v1)
/* 0238 */ bgtz   $v1, .L27C
/* 023C */ nop
/* 0240 */ lw     $t6, GOT_D_8008C9A4($gp)
/* 0244 */ sw     $zero, 0x10($sp)
/* 0248 */ sw     $zero, 0x14($sp)
/* 024C */ lw     $t6, 0x0($t6)
/* 0250 */ sw     $zero, 0x18($sp)
/* 0254 */ or     $a0, $zero, $zero
/* 0258 */ lw     $t7, 0x0($t6)
/* 025C */ addiu  $a1, $zero, 0x777
/* 0260 */ addiu  $a2, $zero, 0x44
/* 0264 */ lw     $t9, 0xC($t7)  # D_8008C9A4[2]
/* 0268 */ or     $a3, $zero, $zero
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x38($sp)
/* 0278 */ addiu  $v1, $zero, 0x64
.L27C:
/* 027C */ lw     $t8, GOT_D_8008C950($gp)
/* 0280 */ lw     $t9, GOT_func_80010C44($gp)
/* 0284 */ lw     $at, GOT_data($gp)
/* 0288 */ lbu    $t8, 0x0($t8)
/* 028C */ or     $a0, $zero, $zero
/* 0290 */ addu   $t1, $v1, $t8
/* 0294 */ jalr   $t9
/* 0298 */ sh     $t1, %lo(data_4)($at)
/* 029C */ andi   $t2, $v0, 0x8000
/* 02A0 */ beqz   $t2, .L2F4
/* 02A4 */ lw     $gp, 0x38($sp)
/* 02A8 */ lw     $t9, GOT_func_8001621C($gp)
/* 02AC */ addiu  $a0, $s2, 0x18
/* 02B0 */ addiu  $a1, $s0, 0x18
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lui    $at, 0x42C8
/* 02C0 */ mtc1   $at, $f4
/* 02C4 */ lw     $gp, 0x38($sp)
/* 02C8 */ c.lt.s $f0, $f4
/* 02CC */ nop
/* 02D0 */ bc1fl  .L2F8
/* 02D4 */ addiu  $s0, $zero, 0x5
/* 02D8 */ lw     $t9, GOT_func_80014670($gp)
/* 02DC */ addiu  $a0, $zero, 0x5BE
/* 02E0 */ addiu  $a1, $zero, 0x1
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ b      .L5F4
/* 02F0 */ lw     $gp, 0x38($sp)
.L2F4:
/* 02F4 */ addiu  $s0, $zero, 0x5
.L2F8:
/* 02F8 */ lw     $s1, GOT_D_8008C9C4($gp)
.L2FC:
/* 02FC */ lw     $t4, 0x0($s1)
/* 0300 */ addiu  $t3, $zero, -0x1
/* 0304 */ sw     $t3, 0x10($sp)
/* 0308 */ sw     $zero, 0x14($sp)
/* 030C */ lw     $t5, 0x0($t4)
/* 0310 */ or     $a0, $s2, $zero
/* 0314 */ addiu  $a1, $zero, 0x2AA
/* 0318 */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 031C */ or     $a2, $zero, $zero
/* 0320 */ or     $a3, $zero, $zero
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $t7, 0x0($s1)
/* 0330 */ addiu  $t6, $zero, -0x1
/* 0334 */ sw     $t6, 0x10($sp)
/* 0338 */ sw     $zero, 0x14($sp)
/* 033C */ lw     $t8, 0x0($t7)
/* 0340 */ lw     $gp, 0x38($sp)
/* 0344 */ or     $a0, $s2, $zero
/* 0348 */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 034C */ addiu  $a1, $zero, 0x2AB
/* 0350 */ or     $a2, $zero, $zero
/* 0354 */ jalr   $t9
/* 0358 */ or     $a3, $zero, $zero
/* 035C */ or     $v1, $s0, $zero
/* 0360 */ addiu  $s0, $s0, -0x1
/* 0364 */ sll    $t0, $s0, 16
/* 0368 */ sra    $s0, $t0, 16
/* 036C */ bnez   $v1, .L2FC
/* 0370 */ lw     $gp, 0x38($sp)
/* 0374 */ lw     $s0, GOT_D_8008C958($gp)
/* 0378 */ lwc1   $f12, 0x1C($s3)
/* 037C */ lwc1   $f6, 0x20($s3)
/* 0380 */ lwc1   $f8, 0x0($s0)
/* 0384 */ lwc1   $f18, 0x18($s3)
/* 0388 */ lui    $at, 0xBF80
/* 038C */ mul.s  $f10, $f12, $f8
/* 0390 */ add.s  $f16, $f6, $f10
/* 0394 */ swc1   $f16, 0x20($s3)
/* 0398 */ lwc1   $f0, 0x20($s3)
/* 039C */ c.le.s $f18, $f0
/* 03A0 */ nop
/* 03A4 */ bc1fl  .L3C4
/* 03A8 */ mtc1   $zero, $f14
/* 03AC */ mtc1   $at, $f2
/* 03B0 */ mtc1   $zero, $f14
/* 03B4 */ mul.s  $f4, $f12, $f2
/* 03B8 */ b      .L43C
/* 03BC */ swc1   $f4, 0x1C($s3)
/* 03C0 */ mtc1   $zero, $f14
.L3C4:
/* 03C4 */ nop
/* 03C8 */ c.lt.s $f0, $f14
/* 03CC */ nop
/* 03D0 */ bc1fl  .L440
/* 03D4 */ lw     $v0, 0x40($sp)
/* 03D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 03DC */ addiu  $a0, $zero, 0x19
/* 03E0 */ addiu  $a1, $zero, 0x4B
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $gp, 0x38($sp)
/* 03F0 */ mtc1   $v0, $f8
/* 03F4 */ addiu  $a0, $zero, 0x28
/* 03F8 */ lw     $at, GOT_ro($gp)
/* 03FC */ cvt.s.w $f6, $f8
/* 0400 */ addiu  $a1, $zero, 0x46
/* 0404 */ lwc1   $f10, %lo(ro_C)($at)
/* 0408 */ mul.s  $f16, $f6, $f10
/* 040C */ swc1   $f16, 0x18($s3)
/* 0410 */ lw     $t9, GOT_func_800155C4($gp)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ mtc1   $v0, $f4
/* 0420 */ lwc1   $f18, 0x18($s3)
/* 0424 */ mtc1   $zero, $f14
/* 0428 */ cvt.s.w $f8, $f4
/* 042C */ lw     $gp, 0x38($sp)
/* 0430 */ swc1   $f14, 0x20($s3)
/* 0434 */ div.s  $f6, $f18, $f8
/* 0438 */ swc1   $f6, 0x1C($s3)
.L43C:
/* 043C */ lw     $v0, 0x40($sp)
.L440:
/* 0440 */ lui    $at, 0xBF80
/* 0444 */ mtc1   $at, $f2
/* 0448 */ beql   $v0, $zero, .L5F8
/* 044C */ lw     $ra, 0x3C($sp)
/* 0450 */ lwc1   $f0, 0x0($s3)
/* 0454 */ lwc1   $f10, 0x0($s0)
/* 0458 */ lui    $at, 0x4120
/* 045C */ mtc1   $at, $f4
/* 0460 */ mul.s  $f16, $f0, $f10
/* 0464 */ lwc1   $f8, 0xC($s3)
/* 0468 */ lui    $at, 0x4375
/* 046C */ mtc1   $at, $f10
/* 0470 */ lui    $at, 0x430C
/* 0474 */ mul.s  $f18, $f16, $f4
/* 0478 */ add.s  $f6, $f8, $f18
/* 047C */ swc1   $f6, 0xC($s3)
/* 0480 */ lwc1   $f12, 0xC($s3)
/* 0484 */ c.le.s $f10, $f12
/* 0488 */ nop
/* 048C */ bc1fl  .L4C4
/* 0490 */ mtc1   $at, $f10
/* 0494 */ lwc1   $f16, 0x4($s3)
/* 0498 */ lwc1   $f8, 0x8($s3)
/* 049C */ mul.s  $f4, $f16, $f2
/* 04A0 */ nop
/* 04A4 */ mul.s  $f18, $f8, $f2
/* 04A8 */ nop
/* 04AC */ mul.s  $f6, $f0, $f2
/* 04B0 */ swc1   $f4, 0x4($s3)
/* 04B4 */ swc1   $f18, 0x8($s3)
/* 04B8 */ b      .L5F4
/* 04BC */ swc1   $f6, 0x0($s3)
/* 04C0 */ mtc1   $at, $f10
.L4C4:
/* 04C4 */ nop
/* 04C8 */ c.le.s $f12, $f10
/* 04CC */ nop
/* 04D0 */ bc1fl  .L514
/* 04D4 */ lwc1   $f6, 0x10($s3)
/* 04D8 */ lwc1   $f12, 0x4($s3)
/* 04DC */ c.le.s $f12, $f14
/* 04E0 */ nop
/* 04E4 */ bc1fl  .L514
/* 04E8 */ lwc1   $f6, 0x10($s3)
/* 04EC */ mul.s  $f16, $f12, $f2
/* 04F0 */ lwc1   $f4, 0x8($s3)
/* 04F4 */ mul.s  $f8, $f4, $f2
/* 04F8 */ nop
/* 04FC */ mul.s  $f18, $f0, $f2
/* 0500 */ swc1   $f16, 0x4($s3)
/* 0504 */ swc1   $f8, 0x8($s3)
/* 0508 */ b      .L5F4
/* 050C */ swc1   $f18, 0x0($s3)
/* 0510 */ lwc1   $f6, 0x10($s3)
.L514:
/* 0514 */ lwc1   $f10, 0x4($s3)
/* 0518 */ lui    $at, 0x437F
/* 051C */ mtc1   $at, $f2
/* 0520 */ add.s  $f16, $f6, $f10
/* 0524 */ lui    $at, 0x3E80
/* 0528 */ mtc1   $at, $f6
/* 052C */ swc1   $f16, 0x10($s3)
/* 0530 */ lwc1   $f0, 0x10($s3)
/* 0534 */ c.lt.s $f2, $f0
/* 0538 */ nop
/* 053C */ bc1fl  .L550
/* 0540 */ c.lt.s $f0, $f14
/* 0544 */ b      .L560
/* 0548 */ swc1   $f2, 0x10($s3)
/* 054C */ c.lt.s $f0, $f14
.L550:
/* 0550 */ nop
/* 0554 */ bc1fl  .L564
/* 0558 */ lwc1   $f4, 0x14($s3)
/* 055C */ swc1   $f2, 0x10($s3)
.L560:
/* 0560 */ lwc1   $f4, 0x14($s3)
.L564:
/* 0564 */ lwc1   $f8, 0x8($s3)
/* 0568 */ add.s  $f18, $f4, $f8
/* 056C */ swc1   $f18, 0x14($s3)
/* 0570 */ lwc1   $f0, 0x14($s3)
/* 0574 */ c.lt.s $f2, $f0
/* 0578 */ nop
/* 057C */ bc1fl  .L594
/* 0580 */ c.lt.s $f0, $f14
/* 0584 */ swc1   $f2, 0x14($s3)
/* 0588 */ b      .L5A8
/* 058C */ lwc1   $f0, 0x14($s3)
/* 0590 */ c.lt.s $f0, $f14
.L594:
/* 0594 */ nop
/* 0598 */ bc1fl  .L5AC
/* 059C */ lwc1   $f10, 0x20($s3)
/* 05A0 */ swc1   $f2, 0x14($s3)
/* 05A4 */ lwc1   $f0, 0x14($s3)
.L5A8:
/* 05A8 */ lwc1   $f10, 0x20($s3)
.L5AC:
/* 05AC */ lwc1   $f16, 0x10($s3)
/* 05B0 */ lwc1   $f4, 0xC($s3)
/* 05B4 */ add.s  $f2, $f6, $f10
/* 05B8 */ trunc.w.s $f8, $f4
/* 05BC */ mul.s  $f12, $f16, $f2
/* 05C0 */ nop
/* 05C4 */ mul.s  $f14, $f0, $f2
/* 05C8 */ mfc1   $t5, $f8
/* 05CC */ nop
/* 05D0 */ sb     $t5, 0xC($v0)
/* 05D4 */ trunc.w.s $f18, $f12
/* 05D8 */ trunc.w.s $f6, $f14
/* 05DC */ mfc1   $t7, $f18
/* 05E0 */ mfc1   $t3, $f6
/* 05E4 */ sll    $t8, $t7, 16
/* 05E8 */ sra    $t9, $t8, 16
/* 05EC */ sb     $t9, 0xD($v0)
/* 05F0 */ sb     $t3, 0xE($v0)
.L5F4:
/* 05F4 */ lw     $ra, 0x3C($sp)
.L5F8:
/* 05F8 */ lw     $s0, 0x28($sp)
/* 05FC */ lw     $s1, 0x2C($sp)
/* 0600 */ lw     $s2, 0x30($sp)
/* 0604 */ lw     $s3, 0x34($sp)
/* 0608 */ jr     $ra
/* 060C */ addiu  $sp, $sp, 0x48

# export 2
glabel NWSH_ped_update
/* 0610 */ sw     $a0, 0x0($sp)
/* 0614 */ jr     $ra
/* 0618 */ nop

# export 3
glabel NWSH_ped_print
/* 061C */ lui    $gp, 0x0
/* 0620 */ ori    $gp, $gp, 0x0
/* 0624 */ nop
/* 0628 */ addiu  $sp, $sp, -0x28
/* 062C */ sw     $ra, 0x24($sp)
/* 0630 */ sw     $gp, 0x20($sp)
/* 0634 */ lw     $t9, GOT_func_80035000($gp)
/* 0638 */ lw     $t6, 0x38($sp)
/* 063C */ lui    $at, 0x3F80
/* 0640 */ mtc1   $at, $f18
/* 0644 */ sw     $t6, 0x10($sp)
/* 0648 */ jalr   $t9
/* 064C */ swc1   $f18, 0x14($sp)
/* 0650 */ lw     $gp, 0x20($sp)
/* 0654 */ lw     $ra, 0x24($sp)
/* 0658 */ addiu  $sp, $sp, 0x28
/* 065C */ jr     $ra
/* 0660 */ nop

# export 4
glabel NWSH_ped_free
/* 0664 */ sw     $a0, 0x0($sp)
/* 0668 */ sw     $a1, 0x4($sp)
/* 066C */ jr     $ra
/* 0670 */ nop

# export 5
glabel NWSH_ped_getModelFlags
/* 0674 */ sw     $a0, 0x0($sp)
/* 0678 */ addiu  $v0, $zero, 0x48
/* 067C */ jr     $ra
/* 0680 */ nop

# export 6
glabel NWSH_ped_getStateSize
/* 0684 */ sw     $a0, 0x0($sp)
/* 0688 */ sw     $a1, 0x4($sp)
/* 068C */ addiu  $v0, $zero, 0x28
/* 0690 */ jr     $ra
/* 0694 */ nop
/* 0698 */ nop
/* 069C */ nop

dll_rodata
ro_0:
    .word 0x3F19999A  # 0.6f
ro_4:
    .word 0x3F99999A  # 1.2f
ro_8:
    .word 0x3C23D70A  # 0.01f
ro_C:
    .word 0x3C23D70A  # 0.01f

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
