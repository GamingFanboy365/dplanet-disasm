# DLL 301 (id 0x805C): barrel (objects: barrel)
# text 0x4C0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   barrel_ctor
dll_dtor   barrel_dtor
dll_export barrel_setup  # 0
dll_export barrel_control  # 1
dll_export barrel_update  # 2
dll_export barrel_print  # 3
dll_export barrel_free  # 4
dll_export barrel_getModelFlags  # 5
dll_export barrel_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_carryable, 0x10
got_import objGetHit, 0x14
got_import gDLL_amsfx, 0x18
got_import objSetHitRadius, 0x1C
got_import objSetAttack, 0x20
got_import objNewPlacement, 0x24
got_import objSetupObject, 0x28
got_import gDLL_partfx, 0x2C
got_import objClearAttack, 0x30
got_import objHitsOff, 0x34
got_import D_8008C958, 0x38
got_import trackSphereInView, 0x3C
got_import objHitsOn, 0x40
got_import objDrawModel, 0x44
dll_gp_relocs
    .word barrel_setup
    .word barrel_control
    .word barrel_print
    .word barrel_free
dll_data_relocs
dll_got_end

dll_text

glabel barrel_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel barrel_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel barrel_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ or     $a3, $a0, $zero
/* 003C */ lw     $t6, 0x24($sp)
/* 0040 */ lhu    $t9, 0xB0($a3)
/* 0044 */ lw     $t1, GOT_gDLL_carryable($gp)
/* 0048 */ lbu    $t7, 0x1A($t6)
/* 004C */ ori    $t0, $t9, 0x2000
/* 0050 */ sh     $t0, 0xB0($a3)
/* 0054 */ sll    $t8, $t7, 8
/* 0058 */ sh     $t8, 0x0($a3)
/* 005C */ lw     $t1, 0x0($t1)
/* 0060 */ lw     $a1, 0xB8($a3)
/* 0064 */ sw     $a3, 0x20($sp)
/* 0068 */ lw     $t2, 0x0($t1)
/* 006C */ or     $a0, $a3, $zero
/* 0070 */ addiu  $a2, $zero, 0x21
/* 0074 */ lw     $t9, 0x4($t2)  # gDLL_carryable[0]
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ lw     $a3, 0x20($sp)
/* 0088 */ addiu  $a1, $zero, 0x1
/* 008C */ lw     $t3, GOT_gDLL_carryable($gp)
/* 0090 */ lw     $a0, 0xB8($a3)
/* 0094 */ lw     $t3, 0x0($t3)
/* 0098 */ lw     $t4, 0x0($t3)
/* 009C */ lw     $t9, 0x2C($t4)  # gDLL_carryable[10]
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ lw     $ra, 0x1C($sp)
/* 00B0 */ addiu  $sp, $sp, 0x20
/* 00B4 */ jr     $ra
/* 00B8 */ nop

# export 1
glabel barrel_control
/* 00BC */ lui    $gp, 0x0
/* 00C0 */ ori    $gp, $gp, 0x0
/* 00C4 */ nop
/* 00C8 */ addiu  $sp, $sp, -0x50
/* 00CC */ sw     $s0, 0x28($sp)
/* 00D0 */ or     $s0, $a0, $zero
/* 00D4 */ sw     $ra, 0x34($sp)
/* 00D8 */ sw     $gp, 0x30($sp)
/* 00DC */ sw     $s1, 0x2C($sp)
/* 00E0 */ lw     $s1, 0xB8($s0)
/* 00E4 */ lw     $v0, 0x4C($s0)
/* 00E8 */ addiu  $at, $zero, 0x1
/* 00EC */ lbu    $v1, 0xA($s1)
/* 00F0 */ beqz   $v1, .L110
/* 00F4 */ nop
/* 00F8 */ beq    $v1, $at, .L2BC
/* 00FC */ addiu  $at, $zero, 0x2
/* 0100 */ beq    $v1, $at, .L324
/* 0104 */ nop
/* 0108 */ b      .L398
/* 010C */ lw     $ra, 0x34($sp)
.L110:
/* 0110 */ lw     $t6, GOT_gDLL_carryable($gp)
/* 0114 */ or     $a0, $s0, $zero
/* 0118 */ or     $a1, $s1, $zero
/* 011C */ lw     $t6, 0x0($t6)
/* 0120 */ lw     $t7, 0x0($t6)
/* 0124 */ lw     $t9, 0x8($t7)  # gDLL_carryable[1]
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x30($sp)
/* 0134 */ or     $a0, $s0, $zero
/* 0138 */ or     $a1, $zero, $zero
/* 013C */ lw     $t9, GOT_objGetHit($gp)
/* 0140 */ or     $a2, $zero, $zero
/* 0144 */ addiu  $a3, $sp, 0x40
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ beqz   $v0, .L394
/* 0154 */ lw     $gp, 0x30($sp)
/* 0158 */ lw     $t8, GOT_gDLL_carryable($gp)
/* 015C */ or     $a0, $s0, $zero
/* 0160 */ or     $a1, $s1, $zero
/* 0164 */ lw     $t8, 0x0($t8)
/* 0168 */ lw     $t0, 0x0($t8)
/* 016C */ lw     $t9, 0x30($t0)  # gDLL_carryable[11]
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x30($sp)
/* 017C */ sw     $zero, 0x10($sp)
/* 0180 */ sw     $zero, 0x14($sp)
/* 0184 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0188 */ sw     $zero, 0x18($sp)
/* 018C */ or     $a0, $s0, $zero
/* 0190 */ lw     $t1, 0x0($t1)
/* 0194 */ addiu  $a1, $zero, 0x372
/* 0198 */ addiu  $a2, $zero, 0x7F
/* 019C */ lw     $t2, 0x0($t1)
/* 01A0 */ or     $a3, $zero, $zero
/* 01A4 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x30($sp)
/* 01B4 */ or     $a0, $s0, $zero
/* 01B8 */ addiu  $a1, $zero, 0x28
/* 01BC */ lw     $t9, GOT_objSetHitRadius($gp)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x30($sp)
/* 01CC */ or     $a0, $s0, $zero
/* 01D0 */ addiu  $a1, $zero, 0x5
/* 01D4 */ lw     $t9, GOT_objSetAttack($gp)
/* 01D8 */ addiu  $a2, $zero, 0x4
/* 01DC */ or     $a3, $zero, $zero
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x30($sp)
/* 01EC */ addiu  $a0, $zero, 0x24
/* 01F0 */ addiu  $a1, $zero, 0x253
/* 01F4 */ lw     $t9, GOT_objNewPlacement($gp)
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lwc1   $f4, 0xC($s0)
/* 0204 */ lw     $gp, 0x30($sp)
/* 0208 */ or     $a0, $v0, $zero
/* 020C */ swc1   $f4, 0x8($v0)
/* 0210 */ lwc1   $f6, 0x10($s0)
/* 0214 */ addiu  $a1, $zero, 0x5
/* 0218 */ addiu  $a3, $zero, -0x1
/* 021C */ swc1   $f6, 0xC($v0)
/* 0220 */ lwc1   $f8, 0x14($s0)
/* 0224 */ swc1   $f8, 0x10($v0)
/* 0228 */ lw     $t9, GOT_objSetupObject($gp)
/* 022C */ lw     $t3, 0x30($s0)
/* 0230 */ lb     $a2, 0xAC($s0)
/* 0234 */ jalr   $t9
/* 0238 */ sw     $t3, 0x10($sp)
/* 023C */ lw     $gp, 0x30($sp)
/* 0240 */ addiu  $t4, $zero, -0x1
/* 0244 */ sw     $t4, 0x10($sp)
/* 0248 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 024C */ sw     $zero, 0x14($sp)
/* 0250 */ or     $a0, $s0, $zero
/* 0254 */ lw     $t5, 0x0($t5)
/* 0258 */ addiu  $a1, $zero, 0x355
/* 025C */ or     $a2, $zero, $zero
/* 0260 */ lw     $t6, 0x0($t5)
/* 0264 */ or     $a3, $zero, $zero
/* 0268 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x30($sp)
/* 0278 */ addiu  $t7, $zero, -0x1
/* 027C */ sw     $t7, 0x10($sp)
/* 0280 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0284 */ sw     $zero, 0x14($sp)
/* 0288 */ or     $a0, $s0, $zero
/* 028C */ lw     $t8, 0x0($t8)
/* 0290 */ addiu  $a1, $zero, 0x352
/* 0294 */ or     $a2, $zero, $zero
/* 0298 */ lw     $t0, 0x0($t8)
/* 029C */ or     $a3, $zero, $zero
/* 02A0 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x30($sp)
/* 02B0 */ addiu  $t1, $zero, 0x1
/* 02B4 */ b      .L394
/* 02B8 */ sb     $t1, 0xA($s1)
.L2BC:
/* 02BC */ lw     $t9, GOT_objClearAttack($gp)
/* 02C0 */ or     $a0, $s0, $zero
/* 02C4 */ sw     $v0, 0x48($sp)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x30($sp)
/* 02D4 */ or     $a0, $s0, $zero
/* 02D8 */ lw     $t9, GOT_objHitsOff($gp)
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lbu    $t2, 0xAF($s0)
/* 02E8 */ lw     $v0, 0x48($sp)
/* 02EC */ mtc1   $zero, $f10
/* 02F0 */ lw     $gp, 0x30($sp)
/* 02F4 */ ori    $t3, $t2, 0x8
/* 02F8 */ sb     $t3, 0xAF($s0)
/* 02FC */ addiu  $t4, $zero, 0x2
/* 0300 */ sb     $t4, 0xA($s1)
/* 0304 */ swc1   $f10, 0xC($s1)
/* 0308 */ lwc1   $f16, 0x8($v0)
/* 030C */ swc1   $f16, 0xC($s0)
/* 0310 */ lwc1   $f18, 0xC($v0)
/* 0314 */ swc1   $f18, 0x10($s0)
/* 0318 */ lwc1   $f4, 0x10($v0)
/* 031C */ b      .L394
/* 0320 */ swc1   $f4, 0x14($s0)
.L324:
/* 0324 */ lw     $at, GOT_D_8008C958($gp)
/* 0328 */ lwc1   $f6, 0xC($s1)
/* 032C */ lwc1   $f8, 0x0($at)
/* 0330 */ lui    $at, 0x4396
/* 0334 */ mtc1   $at, $f16
/* 0338 */ add.s  $f10, $f6, $f8
/* 033C */ swc1   $f10, 0xC($s1)
/* 0340 */ lwc1   $f18, 0xC($s1)
/* 0344 */ c.lt.s $f16, $f18
/* 0348 */ nop
/* 034C */ bc1fl  .L398
/* 0350 */ lw     $ra, 0x34($sp)
/* 0354 */ lw     $t9, GOT_trackSphereInView($gp)
/* 0358 */ addiu  $a0, $s0, 0xC
/* 035C */ lw     $a1, 0xA8($s0)
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ bnez   $v0, .L394
/* 036C */ lw     $gp, 0x30($sp)
/* 0370 */ lw     $t9, GOT_objHitsOn($gp)
/* 0374 */ or     $a0, $s0, $zero
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lbu    $t5, 0xAF($s0)
/* 0384 */ lw     $gp, 0x30($sp)
/* 0388 */ andi   $t6, $t5, 0xFFF7
/* 038C */ sb     $t6, 0xAF($s0)
/* 0390 */ sb     $zero, 0xA($s1)
.L394:
/* 0394 */ lw     $ra, 0x34($sp)
.L398:
/* 0398 */ lw     $s0, 0x28($sp)
/* 039C */ lw     $s1, 0x2C($sp)
/* 03A0 */ jr     $ra
/* 03A4 */ addiu  $sp, $sp, 0x50

# export 2
glabel barrel_update
/* 03A8 */ sw     $a0, 0x0($sp)
/* 03AC */ jr     $ra
/* 03B0 */ nop

# export 3
glabel barrel_print
/* 03B4 */ lui    $gp, 0x0
/* 03B8 */ ori    $gp, $gp, 0x0
/* 03BC */ nop
/* 03C0 */ addiu  $sp, $sp, -0x28
/* 03C4 */ sw     $ra, 0x24($sp)
/* 03C8 */ sw     $gp, 0x20($sp)
/* 03CC */ sw     $a1, 0x2C($sp)
/* 03D0 */ sw     $a2, 0x30($sp)
/* 03D4 */ sw     $a3, 0x34($sp)
/* 03D8 */ lw     $v0, 0xB8($a0)
/* 03DC */ lbu    $t6, 0xA($v0)
/* 03E0 */ bnel   $t6, $zero, .L444
/* 03E4 */ lw     $ra, 0x24($sp)
/* 03E8 */ lw     $t7, GOT_gDLL_carryable($gp)
/* 03EC */ sw     $a0, 0x28($sp)
/* 03F0 */ lb     $a1, 0x3F($sp)
/* 03F4 */ lw     $t7, 0x0($t7)
/* 03F8 */ lw     $t8, 0x0($t7)
/* 03FC */ lw     $t9, 0xC($t8)  # gDLL_carryable[2]
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lw     $gp, 0x20($sp)
/* 040C */ beqz   $v0, .L440
/* 0410 */ lw     $a0, 0x28($sp)
/* 0414 */ lw     $t9, GOT_objDrawModel($gp)
/* 0418 */ lui    $at, 0x3F80
/* 041C */ mtc1   $at, $f4
/* 0420 */ lw     $t0, 0x38($sp)
/* 0424 */ lw     $a1, 0x2C($sp)
/* 0428 */ lw     $a2, 0x30($sp)
/* 042C */ lw     $a3, 0x34($sp)
/* 0430 */ sw     $t0, 0x10($sp)
/* 0434 */ jalr   $t9
/* 0438 */ swc1   $f4, 0x14($sp)
/* 043C */ lw     $gp, 0x20($sp)
.L440:
/* 0440 */ lw     $ra, 0x24($sp)
.L444:
/* 0444 */ addiu  $sp, $sp, 0x28
/* 0448 */ jr     $ra
/* 044C */ nop

# export 4
glabel barrel_free
/* 0450 */ lui    $gp, 0x0
/* 0454 */ ori    $gp, $gp, 0x0
/* 0458 */ nop
/* 045C */ addiu  $sp, $sp, -0x20
/* 0460 */ sw     $ra, 0x1C($sp)
/* 0464 */ sw     $gp, 0x18($sp)
/* 0468 */ sw     $a1, 0x24($sp)
/* 046C */ lw     $t6, GOT_gDLL_carryable($gp)
/* 0470 */ lw     $t6, 0x0($t6)
/* 0474 */ lw     $t7, 0x0($t6)
/* 0478 */ lw     $t9, 0x10($t7)  # gDLL_carryable[3]
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x18($sp)
/* 0488 */ lw     $ra, 0x1C($sp)
/* 048C */ addiu  $sp, $sp, 0x20
/* 0490 */ jr     $ra
/* 0494 */ nop

# export 5
glabel barrel_getModelFlags
/* 0498 */ sw     $a0, 0x0($sp)
/* 049C */ or     $v0, $zero, $zero
/* 04A0 */ jr     $ra
/* 04A4 */ nop

# export 6
glabel barrel_getStateSize
/* 04A8 */ sw     $a0, 0x0($sp)
/* 04AC */ sw     $a1, 0x4($sp)
/* 04B0 */ addiu  $v0, $zero, 0x10
/* 04B4 */ jr     $ra
/* 04B8 */ nop
/* 04BC */ nop
