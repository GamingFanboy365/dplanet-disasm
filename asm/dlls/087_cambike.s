# DLL 87 (id 0x57): cambike (camera behind the player, view angle 80; Sabre_stateMount asks for it on an IMSnowBike or CRSnowBike)
# text 0x6A0, rodata 0x10, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   cambike_ctor
dll_dtor   cambike_dtor
dll_export cambikeStart  # 0
dll_export cambikeUpdate  # 1
dll_export cambikeEnd  # 2
dll_export cambikeEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import gDLL_camcontrol, 0x14
got_import D_8008C958, 0x18
got_import mmFree, 0x1C
got_import arctan2f, 0x20
got_import D_8008C950, 0x24
dll_gp_relocs
    .word cambikeStart
    .word cambikeUpdate
    .word cambikeEnd
    .word cambikeKeepDistance
    .word cambikeKeepHeight
    .word cambikeAimYaw
    .word cambikeAimPitch
dll_data_relocs
dll_got_end

dll_text

glabel cambike_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel cambike_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Allocates the record with a view angle of 80.
# export 0
glabel cambikeStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_mmAlloc($gp)
/* 0040 */ addiu  $a0, $zero, 0x20
/* 0044 */ addiu  $a1, $zero, 0xF
/* 0048 */ jalr   $t9
/* 004C */ or     $a2, $zero, $zero
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $t6, 0x20($sp)
/* 0058 */ lui    $at, 0x42A0
/* 005C */ lw     $v1, GOT_bss($gp)
/* 0060 */ mtc1   $at, $f6
/* 0064 */ lui    $at, 0x3F80
/* 0068 */ addiu  $v1, $v1, %lo(bss_0)
/* 006C */ sw     $v0, 0x0($v1)
/* 0070 */ lwc1   $f4, 0xB0($t6)
/* 0074 */ mtc1   $at, $f8
/* 0078 */ swc1   $f4, 0x18($v0)
/* 007C */ lw     $t8, 0x0($v1)
/* 0080 */ swc1   $f6, 0x0($t8)
/* 0084 */ lw     $t9, 0x0($v1)
/* 0088 */ swc1   $f8, 0x14($t9)
/* 008C */ lw     $ra, 0x1C($sp)
/* 0090 */ jr     $ra
/* 0094 */ addiu  $sp, $sp, 0x20

# Per frame: distance 68 and height 48 around the target.
# export 1
glabel cambikeUpdate
/* 0098 */ lui    $gp, 0x0
/* 009C */ ori    $gp, $gp, 0x0
/* 00A0 */ nop
/* 00A4 */ addiu  $sp, $sp, -0x68
/* 00A8 */ sw     $s0, 0x1C($sp)
/* 00AC */ or     $s0, $a0, $zero
/* 00B0 */ sw     $ra, 0x24($sp)
/* 00B4 */ sw     $gp, 0x20($sp)
/* 00B8 */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 00BC */ lw     $t6, 0x0($t6)
/* 00C0 */ lw     $t7, 0x0($t6)
/* 00C4 */ lw     $t9, 0x18($t7)  # gDLL_camcontrol[5]
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ sw     $v0, 0x40($sp)
/* 00D4 */ lw     $t8, 0xA0($s0)
/* 00D8 */ lw     $gp, 0x20($sp)
/* 00DC */ beqz   $t8, .L3B8
/* 00E0 */ sw     $t8, 0x64($sp)
/* 00E4 */ lw     $v1, GOT_bss($gp)
/* 00E8 */ lui    $at, 0x3F80
/* 00EC */ mtc1   $at, $f2
/* 00F0 */ addiu  $v1, $v1, %lo(bss_0)
/* 00F4 */ lw     $v0, 0x0($v1)
/* 00F8 */ lui    $at, 0x4288
/* 00FC */ lwc1   $f4, 0x14($v0)
/* 0100 */ c.lt.s $f4, $f2
/* 0104 */ nop
/* 0108 */ bc1fl  .L26C
/* 010C */ mtc1   $at, $f12
/* 0110 */ lw     $t2, 0x40($sp)
/* 0114 */ addiu  $t1, $sp, 0x3C
/* 0118 */ sw     $t1, 0x10($sp)
/* 011C */ lw     $t3, 0x4($t2)
/* 0120 */ addiu  $a0, $sp, 0x50
/* 0124 */ addiu  $a1, $sp, 0x4C
/* 0128 */ lw     $t4, 0x0($t3)
/* 012C */ addiu  $a2, $sp, 0x48
/* 0130 */ addiu  $a3, $sp, 0x44
/* 0134 */ lw     $t9, 0x20($t4)
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x20($sp)
/* 0144 */ lui    $at, 0x3F80
/* 0148 */ mtc1   $at, $f2
/* 014C */ lw     $v1, GOT_bss($gp)
/* 0150 */ lui    $at, 0x4288
/* 0154 */ mtc1   $at, $f12
/* 0158 */ lwc1   $f6, 0x50($sp)
/* 015C */ addiu  $v1, $v1, %lo(bss_0)
/* 0160 */ lw     $v0, 0x0($v1)
/* 0164 */ sub.s  $f8, $f12, $f6
/* 0168 */ lui    $at, 0x4240
/* 016C */ lwc1   $f10, 0x14($v0)
/* 0170 */ mtc1   $at, $f14
/* 0174 */ lui    $at, 0x44B6
/* 0178 */ mul.s  $f16, $f8, $f10
/* 017C */ add.s  $f18, $f16, $f6
/* 0180 */ swc1   $f18, 0x4($v0)
/* 0184 */ lwc1   $f4, 0x4C($sp)
/* 0188 */ lw     $v0, 0x0($v1)
/* 018C */ sub.s  $f8, $f12, $f4
/* 0190 */ lwc1   $f10, 0x14($v0)
/* 0194 */ mul.s  $f16, $f8, $f10
/* 0198 */ add.s  $f6, $f16, $f4
/* 019C */ swc1   $f6, 0x8($v0)
/* 01A0 */ lwc1   $f18, 0x48($sp)
/* 01A4 */ lw     $v0, 0x0($v1)
/* 01A8 */ sub.s  $f8, $f14, $f18
/* 01AC */ lwc1   $f10, 0x14($v0)
/* 01B0 */ mul.s  $f16, $f8, $f10
/* 01B4 */ add.s  $f4, $f16, $f18
/* 01B8 */ swc1   $f4, 0xC($v0)
/* 01BC */ lwc1   $f6, 0x44($sp)
/* 01C0 */ lw     $v0, 0x0($v1)
/* 01C4 */ mtc1   $at, $f4
/* 01C8 */ sub.s  $f8, $f14, $f6
/* 01CC */ lwc1   $f10, 0x14($v0)
/* 01D0 */ lw     $at, GOT_D_8008C958($gp)
/* 01D4 */ mul.s  $f16, $f8, $f10
/* 01D8 */ add.s  $f18, $f16, $f6
/* 01DC */ swc1   $f18, 0x10($v0)
/* 01E0 */ lwc1   $f8, 0x3C($sp)
/* 01E4 */ lw     $v0, 0x0($v1)
/* 01E8 */ sub.s  $f10, $f4, $f8
/* 01EC */ lwc1   $f16, 0x14($v0)
/* 01F0 */ mul.s  $f6, $f10, $f16
/* 01F4 */ add.s  $f18, $f8, $f6
/* 01F8 */ trunc.w.s $f4, $f18
/* 01FC */ mfc1   $t6, $f4
/* 0200 */ nop
/* 0204 */ sh     $t6, 0x1C($v0)
/* 0208 */ lw     $v0, 0x0($v1)
/* 020C */ lwc1   $f0, 0x18($v0)
/* 0210 */ lwc1   $f10, 0x0($v0)
/* 0214 */ lwc1   $f8, 0x14($v0)
/* 0218 */ sub.s  $f16, $f10, $f0
/* 021C */ mul.s  $f6, $f16, $f8
/* 0220 */ add.s  $f18, $f0, $f6
/* 0224 */ swc1   $f18, 0xB0($s0)
/* 0228 */ lwc1   $f4, 0x0($at)
/* 022C */ lw     $at, GOT_ro($gp)
/* 0230 */ lw     $v0, 0x0($v1)
/* 0234 */ lwc1   $f10, %lo(ro_0)($at)
/* 0238 */ lwc1   $f8, 0x14($v0)
/* 023C */ mul.s  $f16, $f4, $f10
/* 0240 */ add.s  $f6, $f8, $f16
/* 0244 */ swc1   $f6, 0x14($v0)
/* 0248 */ lw     $v0, 0x0($v1)
/* 024C */ lwc1   $f18, 0x14($v0)
/* 0250 */ c.lt.s $f2, $f18
/* 0254 */ nop
/* 0258 */ bc1f   .L2A8
/* 025C */ nop
/* 0260 */ b      .L2A8
/* 0264 */ swc1   $f2, 0x14($v0)
/* 0268 */ mtc1   $at, $f12
.L26C:
/* 026C */ lui    $at, 0x4240
/* 0270 */ mtc1   $at, $f14
/* 0274 */ swc1   $f12, 0x4($v0)
/* 0278 */ lw     $t7, 0x0($v1)
/* 027C */ addiu  $t1, $zero, 0x5B0
/* 0280 */ swc1   $f12, 0x8($t7)
/* 0284 */ lw     $t8, 0x0($v1)
/* 0288 */ swc1   $f14, 0xC($t8)
/* 028C */ lw     $t0, 0x0($v1)
/* 0290 */ swc1   $f14, 0x10($t0)
/* 0294 */ lw     $t2, 0x0($v1)
/* 0298 */ sh     $t1, 0x1C($t2)
/* 029C */ lw     $t3, 0x0($v1)
/* 02A0 */ lwc1   $f4, 0x0($t3)
/* 02A4 */ swc1   $f4, 0xB0($s0)
.L2A8:
/* 02A8 */ lw     $t9, GOT_text($gp)
/* 02AC */ or     $a0, $s0, $zero
/* 02B0 */ lw     $a1, 0x64($sp)
/* 02B4 */ addiu  $t9, $t9, %lo(cambikeKeepDistance)
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ lw     $gp, 0x20($sp)
/* 02C4 */ or     $a0, $s0, $zero
/* 02C8 */ lw     $a1, 0x64($sp)
/* 02CC */ lw     $t9, GOT_text($gp)
/* 02D0 */ addiu  $t9, $t9, %lo(cambikeKeepHeight)
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lw     $gp, 0x20($sp)
/* 02E0 */ mtc1   $zero, $f10
/* 02E4 */ addiu  $t4, $sp, 0x54
/* 02E8 */ lw     $t9, GOT_gDLL_camcontrol($gp)
/* 02EC */ sw     $t4, 0x10($sp)
/* 02F0 */ swc1   $f10, 0x14($sp)
/* 02F4 */ lw     $t9, 0x0($t9)
/* 02F8 */ or     $a0, $s0, $zero
/* 02FC */ addiu  $a1, $sp, 0x60
/* 0300 */ lw     $t5, 0x0($t9)
/* 0304 */ addiu  $a2, $sp, 0x5C
/* 0308 */ addiu  $a3, $sp, 0x58
/* 030C */ lw     $t9, 0x38($t5)  # gDLL_camcontrol[13]
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lw     $gp, 0x20($sp)
/* 031C */ or     $a0, $s0, $zero
/* 0320 */ lw     $a1, 0x60($sp)
/* 0324 */ lw     $t9, GOT_text($gp)
/* 0328 */ lw     $a2, 0x58($sp)
/* 032C */ addiu  $t9, $t9, %lo(cambikeAimYaw)
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ lw     $gp, 0x20($sp)
/* 033C */ or     $a0, $s0, $zero
/* 0340 */ lw     $a1, 0x5C($sp)
/* 0344 */ lw     $t9, GOT_text($gp)
/* 0348 */ lw     $a2, 0x54($sp)
/* 034C */ addiu  $t9, $t9, %lo(cambikeAimPitch)
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $t7, 0x40($sp)
/* 035C */ addiu  $t6, $sp, 0x34
/* 0360 */ sw     $t6, 0x10($sp)
/* 0364 */ lw     $t8, 0x4($t7)
/* 0368 */ lw     $gp, 0x20($sp)
/* 036C */ or     $a0, $s0, $zero
/* 0370 */ lw     $t0, 0x0($t8)
/* 0374 */ addiu  $a1, $zero, 0x2
/* 0378 */ or     $a2, $zero, $zero
/* 037C */ lw     $t9, 0x24($t0)
/* 0380 */ addiu  $a3, $sp, 0x38
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lui    $at, 0x40A0
/* 0390 */ mtc1   $at, $f16
/* 0394 */ lwc1   $f8, 0x38($sp)
/* 0398 */ lwc1   $f6, 0x10($s0)
/* 039C */ lw     $gp, 0x20($sp)
/* 03A0 */ add.s  $f0, $f8, $f16
/* 03A4 */ c.lt.s $f6, $f0
/* 03A8 */ nop
/* 03AC */ bc1fl  .L3BC
/* 03B0 */ lw     $ra, 0x24($sp)
/* 03B4 */ swc1   $f0, 0x10($s0)
.L3B8:
/* 03B8 */ lw     $ra, 0x24($sp)
.L3BC:
/* 03BC */ lw     $s0, 0x1C($sp)
/* 03C0 */ addiu  $sp, $sp, 0x68
/* 03C4 */ jr     $ra
/* 03C8 */ nop

# Frees the record.
# export 2
glabel cambikeEnd
/* 03CC */ lui    $gp, 0x0
/* 03D0 */ ori    $gp, $gp, 0x0
/* 03D4 */ nop
/* 03D8 */ addiu  $sp, $sp, -0x20
/* 03DC */ sw     $ra, 0x1C($sp)
/* 03E0 */ sw     $gp, 0x18($sp)
/* 03E4 */ sw     $a0, 0x20($sp)
/* 03E8 */ lw     $t9, GOT_mmFree($gp)
/* 03EC */ lw     $a0, GOT_bss($gp)
/* 03F0 */ jalr   $t9
/* 03F4 */ lw     $a0, %lo(bss_0)($a0)
/* 03F8 */ lw     $gp, 0x18($sp)
/* 03FC */ lw     $ra, 0x1C($sp)
/* 0400 */ addiu  $sp, $sp, 0x20
/* 0404 */ jr     $ra
/* 0408 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel cambikeEmptySetValues
/* 040C */ sw     $a0, 0x0($sp)
/* 0410 */ sw     $a1, 0x4($sp)
/* 0414 */ jr     $ra
/* 0418 */ nop

# Keeps the distance.
glabel cambikeKeepDistance
/* 041C */ lui    $gp, 0x0
/* 0420 */ ori    $gp, $gp, 0x0
/* 0424 */ nop
/* 0428 */ addiu  $sp, $sp, -0x50
/* 042C */ sw     $ra, 0x24($sp)
/* 0430 */ sw     $gp, 0x20($sp)
/* 0434 */ sw     $a1, 0x54($sp)
/* 0438 */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 043C */ mtc1   $zero, $f4
/* 0440 */ addiu  $t6, $sp, 0x34
/* 0444 */ lw     $t7, 0x0($t7)
/* 0448 */ sw     $t6, 0x10($sp)
/* 044C */ sw     $a0, 0x50($sp)
/* 0450 */ swc1   $f4, 0x14($sp)
/* 0454 */ lw     $t8, 0x0($t7)
/* 0458 */ addiu  $a1, $sp, 0x40
/* 045C */ addiu  $a2, $sp, 0x3C
/* 0460 */ lw     $t9, 0x38($t8)  # gDLL_camcontrol[13]
/* 0464 */ addiu  $a3, $sp, 0x38
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lw     $gp, 0x20($sp)
/* 0474 */ lwc1   $f6, 0x34($sp)
/* 0478 */ mtc1   $zero, $f10
/* 047C */ lw     $v0, GOT_bss($gp)
/* 0480 */ lw     $v1, 0x54($sp)
/* 0484 */ lw     $a0, 0x50($sp)
/* 0488 */ lw     $v0, %lo(bss_0)($v0)
/* 048C */ lwc1   $f16, 0x40($sp)
/* 0490 */ lwc1   $f14, 0x8($v0)
/* 0494 */ sub.s  $f0, $f6, $f14
/* 0498 */ add.s  $f8, $f6, $f0
/* 049C */ div.s  $f2, $f8, $f6
/* 04A0 */ c.eq.s $f10, $f2
/* 04A4 */ nop
/* 04A8 */ bc1tl  .L4D8
/* 04AC */ lw     $ra, 0x24($sp)
/* 04B0 */ div.s  $f18, $f16, $f2
/* 04B4 */ lwc1   $f4, 0xC($v1)
/* 04B8 */ add.s  $f8, $f18, $f4
/* 04BC */ swc1   $f8, 0xC($a0)
/* 04C0 */ lwc1   $f6, 0x38($sp)
/* 04C4 */ lwc1   $f16, 0x14($v1)
/* 04C8 */ div.s  $f10, $f6, $f2
/* 04CC */ add.s  $f18, $f10, $f16
/* 04D0 */ swc1   $f18, 0x14($a0)
/* 04D4 */ lw     $ra, 0x24($sp)
.L4D8:
/* 04D8 */ addiu  $sp, $sp, 0x50
/* 04DC */ jr     $ra
/* 04E0 */ nop

# Keeps the height between two limits.
glabel cambikeKeepHeight
/* 04E4 */ lui    $gp, 0x0
/* 04E8 */ ori    $gp, $gp, 0x0
/* 04EC */ nop
/* 04F0 */ lw     $v0, GOT_bss($gp)
/* 04F4 */ lwc1   $f2, 0x10($a1)
/* 04F8 */ lwc1   $f14, 0x10($a0)
/* 04FC */ lw     $v0, %lo(bss_0)($v0)
/* 0500 */ lwc1   $f6, 0xC($v0)
/* 0504 */ lwc1   $f4, 0x10($v0)
/* 0508 */ add.s  $f12, $f2, $f6
/* 050C */ add.s  $f0, $f2, $f4
/* 0510 */ c.lt.s $f14, $f12
/* 0514 */ nop
/* 0518 */ bc1fl  .L52C
/* 051C */ c.lt.s $f0, $f14
/* 0520 */ b      .L548
/* 0524 */ sub.s  $f2, $f12, $f14
/* 0528 */ c.lt.s $f0, $f14
.L52C:
/* 052C */ nop
/* 0530 */ bc1fl  .L544
/* 0534 */ mtc1   $zero, $f2
/* 0538 */ b      .L548
/* 053C */ sub.s  $f2, $f0, $f14
/* 0540 */ mtc1   $zero, $f2
.L544:
/* 0544 */ nop
.L548:
/* 0548 */ add.s  $f8, $f14, $f2
/* 054C */ swc1   $f8, 0x10($a0)
/* 0550 */ jr     $ra
/* 0554 */ nop

# Turns to the target.
glabel cambikeAimYaw
/* 0558 */ lui    $gp, 0x0
/* 055C */ ori    $gp, $gp, 0x0
/* 0560 */ nop
/* 0564 */ addiu  $sp, $sp, -0x20
/* 0568 */ mtc1   $a1, $f12
/* 056C */ mtc1   $a2, $f14
/* 0570 */ sw     $ra, 0x1C($sp)
/* 0574 */ sw     $gp, 0x18($sp)
/* 0578 */ sw     $a0, 0x20($sp)
/* 057C */ lw     $t9, GOT_arctan2f($gp)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $a1, 0x20($sp)
/* 058C */ negu   $t6, $v0
/* 0590 */ ori    $at, $zero, 0x8000
/* 0594 */ lh     $a0, 0x0($a1)
/* 0598 */ lw     $gp, 0x18($sp)
/* 059C */ andi   $t7, $a0, 0xFFFF
/* 05A0 */ subu   $v1, $t6, $t7
/* 05A4 */ addu   $v1, $v1, $at
/* 05A8 */ ori    $at, $zero, 0x8001
/* 05AC */ slt    $at, $v1, $at
/* 05B0 */ bnez   $at, .L5C0
/* 05B4 */ lui    $at, 0xFFFF
/* 05B8 */ ori    $at, $at, 0x1
/* 05BC */ addu   $v1, $v1, $at
.L5C0:
/* 05C0 */ slti   $at, $v1, -0x8000
/* 05C4 */ beqz   $at, .L5D0
/* 05C8 */ ori    $at, $zero, 0xFFFF
/* 05CC */ addu   $v1, $v1, $at
.L5D0:
/* 05D0 */ addu   $t8, $a0, $v1
/* 05D4 */ sh     $t8, 0x0($a1)
/* 05D8 */ lw     $ra, 0x1C($sp)
/* 05DC */ addiu  $sp, $sp, 0x20
/* 05E0 */ jr     $ra
/* 05E4 */ nop

# Turns up or down to the target.
glabel cambikeAimPitch
/* 05E8 */ lui    $gp, 0x0
/* 05EC */ ori    $gp, $gp, 0x0
/* 05F0 */ nop
/* 05F4 */ addiu  $sp, $sp, -0x20
/* 05F8 */ mtc1   $a1, $f12
/* 05FC */ sw     $ra, 0x1C($sp)
/* 0600 */ sw     $gp, 0x18($sp)
/* 0604 */ sw     $a0, 0x20($sp)
/* 0608 */ sw     $a2, 0x28($sp)
/* 060C */ lw     $t9, GOT_arctan2f($gp)
/* 0610 */ lui    $at, 0x42C8
/* 0614 */ mtc1   $at, $f14
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lw     $gp, 0x18($sp)
/* 0624 */ lw     $a1, 0x20($sp)
/* 0628 */ ori    $at, $zero, 0x8001
/* 062C */ lw     $t6, GOT_bss($gp)
/* 0630 */ lh     $a0, 0x2($a1)
/* 0634 */ lw     $t6, %lo(bss_0)($t6)
/* 0638 */ andi   $t9, $a0, 0xFFFF
/* 063C */ lhu    $t7, 0x1C($t6)
/* 0640 */ subu   $t8, $v0, $t7
/* 0644 */ subu   $v1, $t8, $t9
/* 0648 */ slt    $at, $v1, $at
/* 064C */ bnez   $at, .L65C
/* 0650 */ lui    $at, 0xFFFF
/* 0654 */ ori    $at, $at, 0x1
/* 0658 */ addu   $v1, $v1, $at
.L65C:
/* 065C */ slti   $at, $v1, -0x8000
/* 0660 */ beqz   $at, .L66C
/* 0664 */ ori    $at, $zero, 0xFFFF
/* 0668 */ addu   $v1, $v1, $at
.L66C:
/* 066C */ lw     $t0, GOT_D_8008C950($gp)
/* 0670 */ lbu    $t0, 0x0($t0)
/* 0674 */ multu  $v1, $t0
/* 0678 */ mflo   $t1
/* 067C */ sra    $t2, $t1, 3
/* 0680 */ addu   $t3, $a0, $t2
/* 0684 */ sh     $t3, 0x2($a1)
/* 0688 */ lw     $ra, 0x1C($sp)
/* 068C */ jr     $ra
/* 0690 */ addiu  $sp, $sp, 0x20
/* 0694 */ nop
/* 0698 */ nop
/* 069C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
