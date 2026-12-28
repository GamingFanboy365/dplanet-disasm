# DLL 685 (id 0x81DC): DBbonedust (objects: DBbonedust)
# text 0x5C0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 9, 1, 0
dll_ctor   DBbonedust_ctor
dll_dtor   DBbonedust_dtor
dll_export DBbonedust_setup  # 0
dll_export DBbonedust_control  # 1
dll_export DBbonedust_update  # 2
dll_export DBbonedust_print  # 3
dll_export DBbonedust_free  # 4
dll_export DBbonedust_getModelFlags  # 5
dll_export DBbonedust_getStateSize  # 6
dll_export DBbonedust_isFree  # 7
dll_export DBbonedust_throw  # 8
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import objGetPlayer, 0x14
got_import objMove, 0x18
got_import gDLL_partfx, 0x1C
got_import sinCosF_A, 0x20
got_import vec3fDistance, 0x24
got_import vec3fDistanceXZ, 0x28
got_import gDLL_amsfx, 0x2C
got_import guNormalize, 0x30
got_import D_8008C950, 0x34
got_import objDrawModel, 0x38
dll_gp_relocs
    .word DBbonedust_setup
    .word DBbonedust_control
    .word DBbonedust_print
    .word DBbonedust_throw
dll_data_relocs
dll_got_end

dll_text

glabel DBbonedust_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBbonedust_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBbonedust_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ mtc1   $zero, $f0
/* 0030 */ or     $a2, $a0, $zero
/* 0034 */ sw     $ra, 0x1C($sp)
/* 0038 */ sw     $gp, 0x18($sp)
/* 003C */ sw     $a0, 0x28($sp)
/* 0040 */ or     $a3, $a1, $zero
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ lui    $at, 0xC080
/* 004C */ mtc1   $at, $f16
/* 0050 */ sb     $zero, 0x8($v1)
/* 0054 */ lwc1   $f4, 0xC($a3)
/* 0058 */ or     $a0, $zero, $zero
/* 005C */ ori    $a1, $zero, 0xFFFF
/* 0060 */ swc1   $f4, 0x0($v1)
/* 0064 */ lwc1   $f6, 0x8($a3)
/* 0068 */ swc1   $f6, 0xC($a2)
/* 006C */ lwc1   $f8, 0xC($a3)
/* 0070 */ swc1   $f8, 0x10($a2)
/* 0074 */ lwc1   $f10, 0x10($a3)
/* 0078 */ swc1   $f0, 0x24($a2)
/* 007C */ swc1   $f0, 0x2C($a2)
/* 0080 */ swc1   $f16, 0x28($a2)
/* 0084 */ swc1   $f10, 0x14($a2)
/* 0088 */ lw     $t9, GOT_mathRnd($gp)
/* 008C */ sw     $v1, 0x24($sp)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $v1, 0x24($sp)
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ sw     $v0, 0x4($v1)
/* 00A4 */ lw     $ra, 0x1C($sp)
/* 00A8 */ jr     $ra
/* 00AC */ addiu  $sp, $sp, 0x28

# export 1
glabel DBbonedust_control
/* 00B0 */ lui    $gp, 0x0
/* 00B4 */ ori    $gp, $gp, 0x0
/* 00B8 */ nop
/* 00BC */ addiu  $sp, $sp, -0x80
/* 00C0 */ sw     $s0, 0x28($sp)
/* 00C4 */ or     $s0, $a0, $zero
/* 00C8 */ sw     $ra, 0x34($sp)
/* 00CC */ sw     $gp, 0x30($sp)
/* 00D0 */ sw     $s1, 0x2C($sp)
/* 00D4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00D8 */ lw     $s1, 0xB8($s0)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ sw     $v0, 0x78($sp)
/* 00E8 */ lbu    $v1, 0x8($s1)
/* 00EC */ lw     $gp, 0x30($sp)
/* 00F0 */ addiu  $at, $zero, 0x1
/* 00F4 */ beqz   $v1, .L454
/* 00F8 */ nop
/* 00FC */ beq    $v1, $at, .L11C
/* 0100 */ addiu  $at, $zero, 0x2
/* 0104 */ beq    $v1, $at, .L240
/* 0108 */ addiu  $at, $zero, 0x3
/* 010C */ beq    $v1, $at, .L2C4
/* 0110 */ nop
/* 0114 */ b      .L454
/* 0118 */ nop
.L11C:
/* 011C */ lwc1   $f4, 0x0($s1)
/* 0120 */ lwc1   $f6, 0x10($s0)
/* 0124 */ mtc1   $zero, $f12
/* 0128 */ sub.s  $f0, $f4, $f6
/* 012C */ c.lt.s $f12, $f0
/* 0130 */ nop
/* 0134 */ bc1f   .L1A4
/* 0138 */ nop
/* 013C */ lw     $at, GOT_ro($gp)
/* 0140 */ lwc1   $f8, 0x28($s0)
/* 0144 */ mtc1   $zero, $f4
/* 0148 */ lwc1   $f16, %lo(ro_C)($at)
/* 014C */ neg.s  $f10, $f8
/* 0150 */ addiu  $t6, $zero, 0x2
/* 0154 */ mul.s  $f18, $f10, $f16
/* 0158 */ swc1   $f18, 0x28($s0)
/* 015C */ lwc1   $f0, 0x28($s0)
/* 0160 */ c.le.s $f4, $f0
/* 0164 */ nop
/* 0168 */ bc1fl  .L17C
/* 016C */ neg.s  $f2, $f0
/* 0170 */ b      .L17C
/* 0174 */ mov.s  $f2, $f0
/* 0178 */ neg.s  $f2, $f0
.L17C:
/* 017C */ lw     $at, GOT_ro($gp)
/* 0180 */ lwc1   $f6, %lo(ro_10)($at)
/* 0184 */ c.lt.s $f2, $f6
/* 0188 */ nop
/* 018C */ bc1f   .L1A4
/* 0190 */ nop
/* 0194 */ sb     $t6, 0x8($s1)
/* 0198 */ swc1   $f12, 0x24($s0)
/* 019C */ b      .L454
/* 01A0 */ swc1   $f12, 0x2C($s0)
.L1A4:
/* 01A4 */ lw     $at, GOT_ro($gp)
/* 01A8 */ lwc1   $f8, 0x28($s0)
/* 01AC */ or     $a0, $s0, $zero
/* 01B0 */ lwc1   $f10, %lo(ro_14)($at)
/* 01B4 */ lw     $a1, 0x24($s0)
/* 01B8 */ lw     $a3, 0x2C($s0)
/* 01BC */ add.s  $f16, $f8, $f10
/* 01C0 */ swc1   $f16, 0x28($s0)
/* 01C4 */ lw     $t9, GOT_objMove($gp)
/* 01C8 */ lw     $a2, 0x28($s0)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ addiu  $t7, $zero, 0xFF
/* 01D8 */ sh     $t7, 0x4C($sp)
/* 01DC */ lw     $t8, 0x4($s1)
/* 01E0 */ addiu  $at, $zero, 0x500
/* 01E4 */ lw     $gp, 0x30($sp)
/* 01E8 */ div    $zero, $t8, $at
/* 01EC */ lw     $t4, GOT_gDLL_partfx($gp)
/* 01F0 */ mfhi   $t9
/* 01F4 */ addiu  $t0, $zero, 0xFF
/* 01F8 */ lw     $t4, 0x0($t4)
/* 01FC */ subu   $t1, $t0, $t9
/* 0200 */ addiu  $t2, $zero, 0xFF
/* 0204 */ addiu  $t3, $zero, -0x1
/* 0208 */ sh     $t1, 0x4A($sp)
/* 020C */ sh     $t2, 0x48($sp)
/* 0210 */ sw     $t3, 0x10($sp)
/* 0214 */ sw     $zero, 0x14($sp)
/* 0218 */ lw     $t5, 0x0($t4)
/* 021C */ or     $a0, $s0, $zero
/* 0220 */ addiu  $a1, $zero, 0x357
/* 0224 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0228 */ addiu  $a2, $sp, 0x48
/* 022C */ or     $a3, $zero, $zero
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ b      .L454
/* 023C */ lw     $gp, 0x30($sp)
.L240:
/* 0240 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0244 */ lh     $a0, 0x6($s1)
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x30($sp)
/* 0254 */ or     $a0, $s0, $zero
/* 0258 */ lw     $a1, 0x24($s0)
/* 025C */ lw     $at, GOT_ro($gp)
/* 0260 */ lw     $a3, 0x2C($s0)
/* 0264 */ lwc1   $f18, %lo(ro_18)($at)
/* 0268 */ mul.s  $f2, $f0, $f18
/* 026C */ swc1   $f2, 0x28($s0)
/* 0270 */ lw     $t9, GOT_objMove($gp)
/* 0274 */ mfc1   $a2, $f2
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x30($sp)
/* 0284 */ lw     $a1, 0x78($sp)
/* 0288 */ addiu  $a0, $s0, 0x18
/* 028C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0290 */ addiu  $a1, $a1, 0x18
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ lui    $at, 0x42C8
/* 02A0 */ mtc1   $at, $f4
/* 02A4 */ lw     $gp, 0x30($sp)
/* 02A8 */ addiu  $t6, $zero, 0x3
/* 02AC */ c.lt.s $f0, $f4
/* 02B0 */ nop
/* 02B4 */ bc1f   .L454
/* 02B8 */ nop
/* 02BC */ b      .L454
/* 02C0 */ sb     $t6, 0x8($s1)
.L2C4:
/* 02C4 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 02C8 */ lw     $a1, 0x78($sp)
/* 02CC */ addiu  $a0, $s0, 0x18
/* 02D0 */ jalr   $t9
/* 02D4 */ addiu  $a1, $a1, 0x18
/* 02D8 */ lui    $at, 0x40C0
/* 02DC */ mtc1   $at, $f6
/* 02E0 */ lw     $gp, 0x30($sp)
/* 02E4 */ lw     $v0, 0x78($sp)
/* 02E8 */ c.lt.s $f0, $f6
/* 02EC */ addiu  $a0, $sp, 0x70
/* 02F0 */ bc1fl  .L35C
/* 02F4 */ lwc1   $f8, 0xC($v0)
/* 02F8 */ lw     $a0, 0x78($sp)
/* 02FC */ addiu  $a1, $zero, 0x3
/* 0300 */ lw     $t7, 0x68($a0)
/* 0304 */ lw     $t8, 0x0($t7)
/* 0308 */ lw     $t9, 0x3C($t8)
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $gp, 0x30($sp)
/* 0318 */ sw     $zero, 0x10($sp)
/* 031C */ sw     $zero, 0x14($sp)
/* 0320 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0324 */ sw     $zero, 0x18($sp)
/* 0328 */ or     $a0, $s0, $zero
/* 032C */ lw     $t0, 0x0($t0)
/* 0330 */ addiu  $a1, $zero, 0x8E
/* 0334 */ addiu  $a2, $zero, 0x7F
/* 0338 */ lw     $t1, 0x0($t0)
/* 033C */ or     $a3, $zero, $zero
/* 0340 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x30($sp)
/* 0350 */ b      .L454
/* 0354 */ sb     $zero, 0x8($s1)
/* 0358 */ lwc1   $f8, 0xC($v0)
.L35C:
/* 035C */ lwc1   $f10, 0xC($s0)
/* 0360 */ lui    $at, 0x4080
/* 0364 */ mtc1   $at, $f2
/* 0368 */ sub.s  $f16, $f8, $f10
/* 036C */ lui    $at, 0x41C8
/* 0370 */ mtc1   $at, $f4
/* 0374 */ c.lt.s $f0, $f2
/* 0378 */ swc1   $f16, 0x70($sp)
/* 037C */ lwc1   $f18, 0x10($s0)
/* 0380 */ lwc1   $f8, 0x10($v0)
/* 0384 */ sub.s  $f6, $f18, $f4
/* 0388 */ sub.s  $f10, $f8, $f6
/* 038C */ swc1   $f10, 0x6C($sp)
/* 0390 */ lwc1   $f18, 0x14($s0)
/* 0394 */ lwc1   $f16, 0x14($v0)
/* 0398 */ sub.s  $f4, $f16, $f18
/* 039C */ bc1f   .L3A8
/* 03A0 */ swc1   $f4, 0x68($sp)
/* 03A4 */ mov.s  $f2, $f0
.L3A8:
/* 03A8 */ lw     $t9, GOT_guNormalize($gp)
/* 03AC */ addiu  $a1, $sp, 0x6C
/* 03B0 */ addiu  $a2, $sp, 0x68
/* 03B4 */ jalr   $t9
/* 03B8 */ swc1   $f2, 0x60($sp)
/* 03BC */ lwc1   $f2, 0x60($sp)
/* 03C0 */ lwc1   $f8, 0x70($sp)
/* 03C4 */ lw     $gp, 0x30($sp)
/* 03C8 */ or     $a0, $s0, $zero
/* 03CC */ mul.s  $f6, $f8, $f2
/* 03D0 */ swc1   $f6, 0x24($s0)
/* 03D4 */ lwc1   $f10, 0x6C($sp)
/* 03D8 */ lw     $a1, 0x24($s0)
/* 03DC */ mul.s  $f16, $f10, $f2
/* 03E0 */ swc1   $f16, 0x28($s0)
/* 03E4 */ lwc1   $f18, 0x68($sp)
/* 03E8 */ lw     $a2, 0x28($s0)
/* 03EC */ mul.s  $f4, $f18, $f2
/* 03F0 */ swc1   $f4, 0x2C($s0)
/* 03F4 */ lw     $t9, GOT_objMove($gp)
/* 03F8 */ lw     $a3, 0x2C($s0)
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $gp, 0x30($sp)
/* 0408 */ addiu  $t2, $zero, 0xFF
/* 040C */ addiu  $t3, $zero, 0xFF
/* 0410 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 0414 */ addiu  $t4, $zero, -0x1
/* 0418 */ sh     $t2, 0x4C($sp)
/* 041C */ lw     $t5, 0x0($t5)
/* 0420 */ sh     $zero, 0x4A($sp)
/* 0424 */ sh     $t3, 0x48($sp)
/* 0428 */ sw     $t4, 0x10($sp)
/* 042C */ sw     $zero, 0x14($sp)
/* 0430 */ lw     $t6, 0x0($t5)
/* 0434 */ or     $a0, $s0, $zero
/* 0438 */ addiu  $a1, $zero, 0x357
/* 043C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0440 */ addiu  $a2, $sp, 0x48
/* 0444 */ or     $a3, $zero, $zero
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lw     $gp, 0x30($sp)
.L454:
/* 0454 */ lw     $t8, GOT_D_8008C950($gp)
/* 0458 */ lw     $t7, 0x4($s1)
/* 045C */ lbu    $t8, 0x0($t8)
/* 0460 */ sll    $t0, $t8, 2
/* 0464 */ addu   $t0, $t0, $t8
/* 0468 */ sll    $t0, $t0, 8
/* 046C */ addu   $t1, $t7, $t0
/* 0470 */ sw     $t1, 0x4($s1)
/* 0474 */ lw     $ra, 0x34($sp)
/* 0478 */ lw     $s0, 0x28($sp)
/* 047C */ lw     $s1, 0x2C($sp)
/* 0480 */ jr     $ra
/* 0484 */ addiu  $sp, $sp, 0x80

# export 2
glabel DBbonedust_update
/* 0488 */ sw     $a0, 0x0($sp)
/* 048C */ jr     $ra
/* 0490 */ nop

# export 3
glabel DBbonedust_print
/* 0494 */ lui    $gp, 0x0
/* 0498 */ ori    $gp, $gp, 0x0
/* 049C */ nop
/* 04A0 */ addiu  $sp, $sp, -0x28
/* 04A4 */ sw     $ra, 0x24($sp)
/* 04A8 */ sw     $gp, 0x20($sp)
/* 04AC */ lb     $t6, 0x3F($sp)
/* 04B0 */ lw     $v0, 0xB8($a0)
/* 04B4 */ beql   $t6, $zero, .L4EC
/* 04B8 */ lw     $ra, 0x24($sp)
/* 04BC */ lbu    $t7, 0x8($v0)
/* 04C0 */ lw     $t8, 0x38($sp)
/* 04C4 */ lui    $at, 0x3F80
/* 04C8 */ beql   $t7, $zero, .L4EC
/* 04CC */ lw     $ra, 0x24($sp)
/* 04D0 */ lw     $t9, GOT_objDrawModel($gp)
/* 04D4 */ mtc1   $at, $f18
/* 04D8 */ sw     $t8, 0x10($sp)
/* 04DC */ jalr   $t9
/* 04E0 */ swc1   $f18, 0x14($sp)
/* 04E4 */ lw     $gp, 0x20($sp)
/* 04E8 */ lw     $ra, 0x24($sp)
.L4EC:
/* 04EC */ addiu  $sp, $sp, 0x28
/* 04F0 */ jr     $ra
/* 04F4 */ nop

# export 4
glabel DBbonedust_free
/* 04F8 */ sw     $a0, 0x0($sp)
/* 04FC */ sw     $a1, 0x4($sp)
/* 0500 */ jr     $ra
/* 0504 */ nop

# export 5
glabel DBbonedust_getModelFlags
/* 0508 */ sw     $a0, 0x0($sp)
/* 050C */ or     $v0, $zero, $zero
/* 0510 */ jr     $ra
/* 0514 */ nop

# export 6
glabel DBbonedust_getStateSize
/* 0518 */ sw     $a0, 0x0($sp)
/* 051C */ sw     $a1, 0x4($sp)
/* 0520 */ addiu  $v0, $zero, 0xC
/* 0524 */ jr     $ra
/* 0528 */ nop

# export 7; true when not flying
# export 7
glabel DBbonedust_isFree
/* 052C */ lw     $v1, 0xB8($a0)
/* 0530 */ lbu    $v0, 0x8($v1)
/* 0534 */ sltiu  $t6, $v0, 0x1
/* 0538 */ or     $v0, $t6, $zero
/* 053C */ jr     $ra
/* 0540 */ nop

# export 8; starts flying from the geyser with the given speed
# export 8
glabel DBbonedust_throw
/* 0544 */ lui    $gp, 0x0
/* 0548 */ ori    $gp, $gp, 0x0
/* 054C */ nop
/* 0550 */ mtc1   $a3, $f12
/* 0554 */ addiu  $t6, $zero, 0x1
/* 0558 */ beqz   $a1, .L578
/* 055C */ lw     $v0, 0xB8($a0)
/* 0560 */ lwc1   $f4, 0x0($a1)
/* 0564 */ swc1   $f4, 0xC($a0)
/* 0568 */ lwc1   $f6, 0x4($a1)
/* 056C */ swc1   $f6, 0x10($a0)
/* 0570 */ lwc1   $f8, 0x8($a1)
/* 0574 */ swc1   $f8, 0x14($a0)
.L578:
/* 0578 */ beqz   $a2, .L5A8
/* 057C */ lui    $at, 0x4080
/* 0580 */ mtc1   $at, $f0
/* 0584 */ lwc1   $f10, 0x0($a2)
/* 0588 */ mul.s  $f16, $f10, $f0
/* 058C */ swc1   $f16, 0x24($a0)
/* 0590 */ lwc1   $f18, 0x4($a2)
/* 0594 */ mul.s  $f4, $f18, $f0
/* 0598 */ swc1   $f4, 0x28($a0)
/* 059C */ lwc1   $f6, 0x8($a2)
/* 05A0 */ mul.s  $f8, $f6, $f0
/* 05A4 */ swc1   $f8, 0x2C($a0)
.L5A8:
/* 05A8 */ sw     $zero, 0x4($v0)
/* 05AC */ swc1   $f12, 0x0($v0)
/* 05B0 */ sb     $t6, 0x8($v0)
/* 05B4 */ jr     $ra
/* 05B8 */ nop
/* 05BC */ nop

dll_rodata
ro_0:
    .asciz " Attached "
    .balign 4
ro_C:
    .word 0x3F333333  # 0.7f
ro_10:
    .word 0x3DCCCCCD  # 0.1f
ro_14:
    .word 0xBECCCCCD  # -0.4f
ro_18:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000
