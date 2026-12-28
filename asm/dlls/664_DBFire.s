# DLL 664 (id 0x81C7): DBFire (objects: DBFire)
# text 0x560, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DBFire_ctor
dll_dtor   DBFire_dtor
dll_export DBFire_setup  # 0
dll_export DBFire_control  # 1
dll_export DBFire_update  # 2
dll_export DBFire_print  # 3
dll_export DBFire_free  # 4
dll_export DBFire_getModelFlags  # 5
dll_export DBFire_getStateSize  # 6
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import D_8008C950, 0x14
got_import dllLoad, 0x18
got_import dllFree, 0x1C
got_import func_800147EC, 0x20
got_import D_8008C9B8, 0x24
got_import D_8008C9C4, 0x28
got_import D_8008C9B4, 0x2C
dll_gp_relocs
    .word DBFire_setup
    .word DBFire_control
    .word DBFire_free
dll_data_relocs
dll_got_end

dll_text

glabel DBFire_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBFire_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBFire_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lbu    $v0, 0x1A($a3)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ or     $a0, $zero, $zero
/* 004C */ beql   $v0, $zero, .L84
/* 0050 */ lbu    $t6, 0x1B($a3)
/* 0054 */ mtc1   $v0, $f4
/* 0058 */ lui    $at, 0x4F80
/* 005C */ bgez   $v0, .L70
/* 0060 */ cvt.s.w $f6, $f4
/* 0064 */ mtc1   $at, $f8
/* 0068 */ nop
/* 006C */ add.s  $f6, $f6, $f8
.L70:
/* 0070 */ lw     $at, GOT_ro($gp)
/* 0074 */ lwc1   $f10, %lo(ro_0)($at)
/* 0078 */ mul.s  $f16, $f6, $f10
/* 007C */ swc1   $f16, 0x8($a2)
/* 0080 */ lbu    $t6, 0x1B($a3)
.L84:
/* 0084 */ sh     $zero, 0x6($v1)
/* 0088 */ sb     $zero, 0x8($v1)
/* 008C */ sb     $t6, 0x4($v1)
/* 0090 */ lw     $t9, GOT_func_800155C4($gp)
/* 0094 */ sw     $a2, 0x28($sp)
/* 0098 */ sw     $v1, 0x24($sp)
/* 009C */ jalr   $t9
/* 00A0 */ addiu  $a1, $zero, 0x3E8
/* 00A4 */ lw     $v1, 0x24($sp)
/* 00A8 */ lui    $at, 0x4348
/* 00AC */ lw     $a2, 0x28($sp)
/* 00B0 */ mtc1   $at, $f18
/* 00B4 */ lw     $gp, 0x18($sp)
/* 00B8 */ sh     $v0, 0x2($v1)
/* 00BC */ swc1   $f18, 0xA8($a2)
/* 00C0 */ lw     $ra, 0x1C($sp)
/* 00C4 */ addiu  $sp, $sp, 0x28
/* 00C8 */ jr     $ra
/* 00CC */ nop

# export 1
glabel DBFire_control
/* 00D0 */ lui    $gp, 0x0
/* 00D4 */ ori    $gp, $gp, 0x0
/* 00D8 */ nop
/* 00DC */ addiu  $sp, $sp, -0x30
/* 00E0 */ sw     $ra, 0x24($sp)
/* 00E4 */ sw     $gp, 0x20($sp)
/* 00E8 */ sw     $s0, 0x1C($sp)
/* 00EC */ sw     $a0, 0x30($sp)
/* 00F0 */ lw     $t6, 0x30($sp)
/* 00F4 */ lw     $s0, 0xB8($t6)
/* 00F8 */ lbu    $v0, 0x8($s0)
/* 00FC */ slti   $at, $v0, 0x2
/* 0100 */ beql   $at, $zero, .L2C0
/* 0104 */ addiu  $at, $zero, 0x2
/* 0108 */ lw     $v1, GOT_D_8008C950($gp)
/* 010C */ lh     $t7, 0x6($s0)
/* 0110 */ lh     $v0, 0x2($s0)
/* 0114 */ lbu    $t8, 0x0($v1)
/* 0118 */ subu   $t9, $t7, $t8
/* 011C */ blez   $v0, .L130
/* 0120 */ sh     $t9, 0x6($s0)
/* 0124 */ lbu    $t0, 0x0($v1)
/* 0128 */ subu   $t1, $v0, $t0
/* 012C */ sh     $t1, 0x2($s0)
.L130:
/* 0130 */ lh     $t2, 0x6($s0)
/* 0134 */ bgezl  $t2, .L24C
/* 0138 */ lh     $t2, 0x2($s0)
/* 013C */ lbu    $t3, 0x8($s0)
/* 0140 */ beqz   $t3, .L1C0
/* 0144 */ nop
/* 0148 */ lw     $t9, GOT_func_800155C4($gp)
/* 014C */ addiu  $a0, $zero, 0xB
/* 0150 */ addiu  $a1, $zero, 0xC
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x20($sp)
/* 0160 */ addiu  $a0, $zero, 0x103A
/* 0164 */ addiu  $a1, $zero, 0x1
/* 0168 */ lw     $t9, GOT_dllLoad($gp)
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ addiu  $t4, $zero, -0x1
/* 0178 */ sw     $v0, 0x28($sp)
/* 017C */ sw     $t4, 0x10($sp)
/* 0180 */ sw     $zero, 0x14($sp)
/* 0184 */ lw     $t5, 0x0($v0)
/* 0188 */ lw     $gp, 0x20($sp)
/* 018C */ lw     $a0, 0x30($sp)
/* 0190 */ lw     $t9, 0x4($t5)
/* 0194 */ or     $a1, $zero, $zero
/* 0198 */ or     $a2, $zero, $zero
/* 019C */ jalr   $t9
/* 01A0 */ addiu  $a3, $zero, 0x1
/* 01A4 */ lw     $gp, 0x20($sp)
/* 01A8 */ lw     $a0, 0x28($sp)
/* 01AC */ lw     $t9, GOT_dllFree($gp)
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ b      .L234
/* 01BC */ lw     $gp, 0x20($sp)
.L1C0:
/* 01C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 01C4 */ addiu  $a0, $zero, 0xB
/* 01C8 */ addiu  $a1, $zero, 0xC
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x20($sp)
/* 01D8 */ addiu  $a0, $zero, 0x103A
/* 01DC */ addiu  $a1, $zero, 0x1
/* 01E0 */ lw     $t9, GOT_dllLoad($gp)
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ addiu  $t6, $zero, -0x1
/* 01F0 */ sw     $v0, 0x28($sp)
/* 01F4 */ sw     $t6, 0x10($sp)
/* 01F8 */ sw     $zero, 0x14($sp)
/* 01FC */ lw     $t7, 0x0($v0)
/* 0200 */ lw     $gp, 0x20($sp)
/* 0204 */ lw     $a0, 0x30($sp)
/* 0208 */ lw     $t9, 0x4($t7)
/* 020C */ or     $a1, $zero, $zero
/* 0210 */ or     $a2, $zero, $zero
/* 0214 */ jalr   $t9
/* 0218 */ addiu  $a3, $zero, 0x1
/* 021C */ lw     $gp, 0x20($sp)
/* 0220 */ lw     $a0, 0x28($sp)
/* 0224 */ lw     $t9, GOT_dllFree($gp)
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x20($sp)
.L234:
/* 0234 */ lbu    $t8, 0x8($s0)
/* 0238 */ addiu  $t1, $zero, 0x64
/* 023C */ sh     $t1, 0x6($s0)
/* 0240 */ xori   $t0, $t8, 0x1
/* 0244 */ sb     $t0, 0x8($s0)
/* 0248 */ lh     $t2, 0x2($s0)
.L24C:
/* 024C */ addiu  $t3, $zero, 0x5DC
/* 0250 */ bgtz   $t2, .L25C
/* 0254 */ nop
/* 0258 */ sh     $t3, 0x2($s0)
.L25C:
/* 025C */ lw     $t9, GOT_func_800147EC($gp)
/* 0260 */ addiu  $a0, $zero, 0x432
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ beqz   $v0, .L488
/* 0270 */ lw     $gp, 0x20($sp)
/* 0274 */ addiu  $t4, $zero, 0x2
/* 0278 */ sb     $t4, 0x8($s0)
/* 027C */ lw     $t9, GOT_func_800155C4($gp)
/* 0280 */ or     $a0, $zero, $zero
/* 0284 */ addiu  $a1, $zero, 0xA
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ mtc1   $v0, $f4
/* 0294 */ lui    $at, 0x428C
/* 0298 */ mtc1   $at, $f8
/* 029C */ cvt.s.w $f6, $f4
/* 02A0 */ mtc1   $zero, $f0
/* 02A4 */ lw     $gp, 0x20($sp)
/* 02A8 */ swc1   $f0, 0x1C($s0)
/* 02AC */ swc1   $f0, 0x24($s0)
/* 02B0 */ add.s  $f10, $f6, $f8
/* 02B4 */ b      .L488
/* 02B8 */ swc1   $f10, 0x20($s0)
/* 02BC */ addiu  $at, $zero, 0x2
.L2C0:
/* 02C0 */ bnel   $v0, $at, .L424
/* 02C4 */ addiu  $at, $zero, 0x3
/* 02C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 02CC */ or     $a0, $zero, $zero
/* 02D0 */ addiu  $a1, $zero, 0x28
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lui    $at, 0x3F80
/* 02E0 */ mtc1   $at, $f18
/* 02E4 */ lwc1   $f16, 0x20($s0)
/* 02E8 */ lw     $gp, 0x20($sp)
/* 02EC */ addiu  $at, $zero, 0xA
/* 02F0 */ sub.s  $f4, $f16, $f18
/* 02F4 */ addiu  $t5, $v0, 0x64
/* 02F8 */ sh     $t5, 0x14($s0)
/* 02FC */ sh     $zero, 0x10($s0)
/* 0300 */ swc1   $f4, 0x20($s0)
/* 0304 */ lwc1   $f0, 0x20($s0)
/* 0308 */ trunc.w.s $f6, $f0
/* 030C */ mfc1   $t7, $f6
/* 0310 */ nop
/* 0314 */ div    $zero, $t7, $at
/* 0318 */ mfhi   $t9
/* 031C */ bnel   $t9, $zero, .L3A8
/* 0320 */ mtc1   $zero, $f8
/* 0324 */ lw     $t8, GOT_D_8008C9B8($gp)
/* 0328 */ lw     $a0, 0x30($sp)
/* 032C */ lw     $t8, 0x0($t8)
/* 0330 */ lw     $t0, 0x0($t8)
/* 0334 */ lw     $t9, 0x2C($t0)  # D_8008C9B8[10]
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $gp, 0x20($sp)
/* 0344 */ addiu  $a0, $zero, 0x1020
/* 0348 */ addiu  $a1, $zero, 0x1
/* 034C */ lw     $t9, GOT_dllLoad($gp)
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ addiu  $t1, $zero, -0x1
/* 035C */ sw     $v0, 0x28($sp)
/* 0360 */ sw     $t1, 0x10($sp)
/* 0364 */ sw     $zero, 0x14($sp)
/* 0368 */ lw     $t2, 0x0($v0)
/* 036C */ lw     $gp, 0x20($sp)
/* 0370 */ lw     $a0, 0x30($sp)
/* 0374 */ lw     $t9, 0x4($t2)
/* 0378 */ addiu  $a1, $zero, 0x20
/* 037C */ addiu  $a2, $s0, 0x10
/* 0380 */ jalr   $t9
/* 0384 */ or     $a3, $zero, $zero
/* 0388 */ lw     $gp, 0x20($sp)
/* 038C */ lw     $a0, 0x28($sp)
/* 0390 */ lw     $t9, GOT_dllFree($gp)
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $gp, 0x20($sp)
/* 03A0 */ lwc1   $f0, 0x20($s0)
/* 03A4 */ mtc1   $zero, $f8
.L3A8:
/* 03A8 */ addiu  $t3, $zero, 0x5DC
/* 03AC */ addiu  $t4, $zero, 0x3
/* 03B0 */ c.lt.s $f0, $f8
/* 03B4 */ nop
/* 03B8 */ bc1f   .L3C8
/* 03BC */ nop
/* 03C0 */ sh     $t3, 0x2($s0)
/* 03C4 */ sb     $t4, 0x8($s0)
.L3C8:
/* 03C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 03CC */ or     $a0, $zero, $zero
/* 03D0 */ addiu  $a1, $zero, 0xA
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ bnez   $v0, .L488
/* 03E0 */ lw     $gp, 0x20($sp)
/* 03E4 */ lw     $t6, GOT_D_8008C9C4($gp)
/* 03E8 */ addiu  $t5, $zero, -0x1
/* 03EC */ sw     $t5, 0x10($sp)
/* 03F0 */ lw     $t6, 0x0($t6)
/* 03F4 */ sw     $zero, 0x14($sp)
/* 03F8 */ lw     $a0, 0x30($sp)
/* 03FC */ lw     $t7, 0x0($t6)
/* 0400 */ addiu  $a1, $zero, 0x3B9
/* 0404 */ or     $a2, $zero, $zero
/* 0408 */ lw     $t9, 0x8($t7)  # D_8008C9C4[1]
/* 040C */ or     $a3, $zero, $zero
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ b      .L488
/* 041C */ lw     $gp, 0x20($sp)
/* 0420 */ addiu  $at, $zero, 0x3
.L424:
/* 0424 */ bnel   $v0, $at, .L48C
/* 0428 */ lw     $ra, 0x24($sp)
/* 042C */ lw     $v1, GOT_D_8008C950($gp)
/* 0430 */ lh     $t8, 0x2($s0)
/* 0434 */ lbu    $t0, 0x0($v1)
/* 0438 */ subu   $t1, $t8, $t0
/* 043C */ sh     $t1, 0x2($s0)
/* 0440 */ lh     $t2, 0x2($s0)
/* 0444 */ bgezl  $t2, .L48C
/* 0448 */ lw     $ra, 0x24($sp)
/* 044C */ lw     $t9, GOT_func_800147EC($gp)
/* 0450 */ addiu  $a0, $zero, 0x437
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ bnez   $v0, .L488
/* 0460 */ lw     $gp, 0x20($sp)
/* 0464 */ lw     $t9, GOT_func_800155C4($gp)
/* 0468 */ or     $a0, $zero, $zero
/* 046C */ addiu  $a1, $zero, 0x3E8
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ lw     $gp, 0x20($sp)
/* 047C */ sh     $v0, 0x2($s0)
/* 0480 */ sh     $zero, 0x6($s0)
/* 0484 */ sb     $zero, 0x8($s0)
.L488:
/* 0488 */ lw     $ra, 0x24($sp)
.L48C:
/* 048C */ lw     $s0, 0x1C($sp)
/* 0490 */ addiu  $sp, $sp, 0x30
/* 0494 */ jr     $ra
/* 0498 */ nop

# export 2
glabel DBFire_update
/* 049C */ sw     $a0, 0x0($sp)
/* 04A0 */ jr     $ra
/* 04A4 */ nop

# export 3
glabel DBFire_print
/* 04A8 */ sw     $a0, 0x0($sp)
/* 04AC */ sw     $a1, 0x4($sp)
/* 04B0 */ sw     $a2, 0x8($sp)
/* 04B4 */ sw     $a3, 0xC($sp)
/* 04B8 */ jr     $ra
/* 04BC */ nop

# export 4
glabel DBFire_free
/* 04C0 */ lui    $gp, 0x0
/* 04C4 */ ori    $gp, $gp, 0x0
/* 04C8 */ nop
/* 04CC */ addiu  $sp, $sp, -0x20
/* 04D0 */ sw     $ra, 0x1C($sp)
/* 04D4 */ sw     $gp, 0x18($sp)
/* 04D8 */ sw     $a0, 0x20($sp)
/* 04DC */ sw     $a1, 0x24($sp)
/* 04E0 */ lw     $t6, GOT_D_8008C9B8($gp)
/* 04E4 */ lw     $a0, 0x20($sp)
/* 04E8 */ lw     $t6, 0x0($t6)
/* 04EC */ lw     $t7, 0x0($t6)
/* 04F0 */ lw     $t9, 0x18($t7)  # D_8008C9B8[5]
/* 04F4 */ jalr   $t9
/* 04F8 */ nop
/* 04FC */ lw     $gp, 0x18($sp)
/* 0500 */ lw     $a0, 0x20($sp)
/* 0504 */ lw     $t8, GOT_D_8008C9B4($gp)
/* 0508 */ lw     $t8, 0x0($t8)
/* 050C */ lw     $t0, 0x0($t8)
/* 0510 */ lw     $t9, 0x18($t0)  # D_8008C9B4[5]
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ lw     $gp, 0x18($sp)
/* 0520 */ lw     $ra, 0x1C($sp)
/* 0524 */ addiu  $sp, $sp, 0x20
/* 0528 */ jr     $ra
/* 052C */ nop

# export 5
glabel DBFire_getModelFlags
/* 0530 */ sw     $a0, 0x0($sp)
/* 0534 */ addiu  $v0, $zero, 0x1
/* 0538 */ jr     $ra
/* 053C */ nop

# export 6
glabel DBFire_getStateSize
/* 0540 */ sw     $a0, 0x0($sp)
/* 0544 */ sw     $a1, 0x4($sp)
/* 0548 */ addiu  $v0, $zero, 0x28
/* 054C */ jr     $ra
/* 0550 */ nop
/* 0554 */ nop
/* 0558 */ nop
/* 055C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
