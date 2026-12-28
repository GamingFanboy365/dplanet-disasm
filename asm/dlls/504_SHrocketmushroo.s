# DLL 504 (id 0x8127): SHrocketmushroo (objects: SHrocketmushroo)
# text 0x11C0, rodata 0x30, data 0x40, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SHrocketmushroo_ctor
dll_dtor   SHrocketmushroo_dtor
dll_export SHrocketmushroo_setup  # 0
dll_export SHrocketmushroo_control  # 1
dll_export SHrocketmushroo_update  # 2
dll_export SHrocketmushroo_print  # 3
dll_export SHrocketmushroo_free  # 4
dll_export SHrocketmushroo_getModelFlags  # 5
dll_export SHrocketmushroo_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetHit, 0x14
got_import gDLL_amsfx, 0x18
got_import mtxfFromTransform, 0x1C
got_import mtxfTransformPoint, 0x20
got_import gDLL_partfx, 0x24
got_import objSetHitCylinder, 0x28
got_import objHitsOn, 0x2C
got_import objHitsOff, 0x30
got_import objSetAttack, 0x34
got_import objClearAttack, 0x38
got_import objSetAnim, 0x3C
got_import D_8008C958, 0x40
got_import objAdvanceAnim, 0x44
got_import bitTableSet, 0x48
got_import mathRnd, 0x4C
got_import objNewPlacement, 0x50
got_import objSetupObject, 0x54
got_import objGetNearestType, 0x58
got_import objInitHitState, 0x5C
got_import objGetPlayer, 0x60
got_import vec3fDistanceSquared, 0x64
dll_gp_relocs
    .word SHrocketmushroo_setup
    .word SHrocketmushroo_control
    .word SHrocketmushroo_stateHidden
    .word SHrocketmushroo_stateGrow
    .word SHrocketmushroo_stateFire
    .word SHrocketmushroo_stateBurst
    .word SHrocketmushroo_stateIdle
    .word SHrocketmushroo_spawnSpore
    .word SHrocketmushroo_spawnBits
    .word SHrocketmushroo_reset
    .word SHrocketmushroo_isPlayerFar
dll_data_relocs
dll_got_end

dll_text

glabel SHrocketmushroo_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHrocketmushroo_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHrocketmushroo_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ or     $a3, $a0, $zero
/* 0038 */ lhu    $t8, 0xB0($a3)
/* 003C */ lb     $t6, 0x1F($a1)
/* 0040 */ lw     $s0, 0xB8($a3)
/* 0044 */ ori    $t9, $t8, 0x2000
/* 0048 */ lwc1   $f4, 0x8($a3)
/* 004C */ sh     $t9, 0xB0($a3)
/* 0050 */ ori    $t1, $t9, 0x4000
/* 0054 */ sll    $t7, $t6, 8
/* 0058 */ sh     $t7, 0x0($a3)
/* 005C */ sh     $t1, 0xB0($a3)
/* 0060 */ bnez   $a2, .LD8
/* 0064 */ swc1   $f4, 0xC($s0)
/* 0068 */ lh     $a0, 0x1C($a1)
/* 006C */ addiu  $at, $zero, -0x1
/* 0070 */ beq    $a0, $at, .LBC
/* 0074 */ nop
/* 0078 */ lw     $t9, GOT_bitTableGet($gp)
/* 007C */ sw     $a3, 0x20($sp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ bnez   $v0, .LBC
/* 0090 */ lw     $a3, 0x20($sp)
/* 0094 */ lw     $t9, GOT_text($gp)
/* 0098 */ or     $a0, $a3, $zero
/* 009C */ or     $a1, $s0, $zero
/* 00A0 */ addiu  $t9, $t9, %lo(SHrocketmushroo_reset)
/* 00A4 */ jalr   $t9
/* 00A8 */ addiu  $a2, $zero, 0x1
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ addiu  $t2, $zero, 0x1
/* 00B4 */ b      .LD8
/* 00B8 */ sb     $t2, 0x14($s0)
.LBC:
/* 00BC */ lw     $t9, GOT_text($gp)
/* 00C0 */ or     $a0, $a3, $zero
/* 00C4 */ or     $a1, $s0, $zero
/* 00C8 */ addiu  $t9, $t9, %lo(SHrocketmushroo_reset)
/* 00CC */ jalr   $t9
/* 00D0 */ or     $a2, $zero, $zero
/* 00D4 */ lw     $gp, 0x18($sp)
.LD8:
/* 00D8 */ lw     $ra, 0x1C($sp)
/* 00DC */ lw     $s0, 0x14($sp)
/* 00E0 */ addiu  $sp, $sp, 0x20
/* 00E4 */ jr     $ra
/* 00E8 */ nop

# export 1
glabel SHrocketmushroo_control
/* 00EC */ lui    $gp, 0x0
/* 00F0 */ ori    $gp, $gp, 0x0
/* 00F4 */ nop
/* 00F8 */ addiu  $sp, $sp, -0xB0
/* 00FC */ sw     $s0, 0x24($sp)
/* 0100 */ or     $s0, $a0, $zero
/* 0104 */ sw     $ra, 0x2C($sp)
/* 0108 */ sw     $gp, 0x28($sp)
/* 010C */ lw     $a2, 0xB8($s0)
/* 0110 */ lw     $t7, GOT_data($gp)
/* 0114 */ lbu    $v0, 0x14($a2)
/* 0118 */ addiu  $t7, $t7, %lo(data_0)
/* 011C */ sll    $t6, $v0, 2
/* 0120 */ subu   $t6, $t6, $v0
/* 0124 */ sll    $t6, $t6, 2
/* 0128 */ sltiu  $at, $v0, 0x5
/* 012C */ beqz   $at, .L1D0
/* 0130 */ addu   $a1, $t6, $t7
/* 0134 */ lw     $at, GOT_ro($gp)
/* 0138 */ sll    $t8, $v0, 2
/* 013C */ addu   $at, $at, $t8
/* 0140 */ lw     $t8, %lo(jtbl_0)($at)
/* 0144 */ addu   $t8, $t8, $gp
/* 0148 */ jr     $t8
/* 014C */ nop
.L150:
/* 0150 */ lw     $t9, GOT_text($gp)
/* 0154 */ or     $a0, $s0, $zero
/* 0158 */ sw     $a1, 0xA8($sp)
/* 015C */ addiu  $t9, $t9, %lo(SHrocketmushroo_stateHidden)
/* 0160 */ jalr   $t9
/* 0164 */ sw     $a2, 0xAC($sp)
/* 0168 */ b      .L1EC
/* 016C */ lw     $gp, 0x28($sp)
.L170:
/* 0170 */ lw     $t9, GOT_text($gp)
/* 0174 */ or     $a0, $s0, $zero
/* 0178 */ sw     $a1, 0xA8($sp)
/* 017C */ addiu  $t9, $t9, %lo(SHrocketmushroo_stateGrow)
/* 0180 */ jalr   $t9
/* 0184 */ sw     $a2, 0xAC($sp)
/* 0188 */ b      .L1EC
/* 018C */ lw     $gp, 0x28($sp)
.L190:
/* 0190 */ lw     $t9, GOT_text($gp)
/* 0194 */ or     $a0, $s0, $zero
/* 0198 */ sw     $a1, 0xA8($sp)
/* 019C */ addiu  $t9, $t9, %lo(SHrocketmushroo_stateFire)
/* 01A0 */ jalr   $t9
/* 01A4 */ sw     $a2, 0xAC($sp)
/* 01A8 */ b      .L1EC
/* 01AC */ lw     $gp, 0x28($sp)
.L1B0:
/* 01B0 */ lw     $t9, GOT_text($gp)
/* 01B4 */ or     $a0, $s0, $zero
/* 01B8 */ sw     $a1, 0xA8($sp)
/* 01BC */ addiu  $t9, $t9, %lo(SHrocketmushroo_stateBurst)
/* 01C0 */ jalr   $t9
/* 01C4 */ sw     $a2, 0xAC($sp)
/* 01C8 */ b      .L1EC
/* 01CC */ lw     $gp, 0x28($sp)
.L1D0:
/* 01D0 */ lw     $t9, GOT_text($gp)
/* 01D4 */ or     $a0, $s0, $zero
/* 01D8 */ sw     $a1, 0xA8($sp)
/* 01DC */ addiu  $t9, $t9, %lo(SHrocketmushroo_stateIdle)
/* 01E0 */ jalr   $t9
/* 01E4 */ sw     $a2, 0xAC($sp)
/* 01E8 */ lw     $gp, 0x28($sp)
.L1EC:
/* 01EC */ lw     $t9, 0xA8($sp)
/* 01F0 */ or     $a0, $s0, $zero
/* 01F4 */ lbu    $t0, 0x8($t9)
/* 01F8 */ andi   $t1, $t0, 0x1
/* 01FC */ beql   $t1, $zero, .L458
/* 0200 */ lw     $t5, 0xA8($sp)
/* 0204 */ lw     $t9, GOT_objGetHit($gp)
/* 0208 */ addiu  $a1, $sp, 0x9C
/* 020C */ addiu  $a2, $sp, 0xA4
/* 0210 */ jalr   $t9
/* 0214 */ addiu  $a3, $sp, 0xA0
/* 0218 */ beqz   $v0, .L454
/* 021C */ lw     $gp, 0x28($sp)
/* 0220 */ lw     $t2, 0xA0($sp)
/* 0224 */ beql   $t2, $zero, .L458
/* 0228 */ lw     $t5, 0xA8($sp)
/* 022C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0230 */ sw     $zero, 0x10($sp)
/* 0234 */ sw     $zero, 0x14($sp)
/* 0238 */ lw     $t3, 0x0($t3)
/* 023C */ sw     $zero, 0x18($sp)
/* 0240 */ or     $a0, $s0, $zero
/* 0244 */ lw     $t4, 0x0($t3)
/* 0248 */ addiu  $a1, $zero, 0x744
/* 024C */ addiu  $a2, $zero, 0x7F
/* 0250 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0254 */ or     $a3, $zero, $zero
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x28($sp)
/* 0264 */ lw     $a0, 0xAC($sp)
/* 0268 */ addiu  $a1, $zero, 0x4
/* 026C */ lw     $t9, GOT_text($gp)
/* 0270 */ addiu  $t9, $t9, %lo(SHrocketmushroo_setState)
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lh     $t5, 0x0($s0)
/* 0280 */ lw     $gp, 0x28($sp)
/* 0284 */ mtc1   $zero, $f0
/* 0288 */ sh     $t5, 0x84($sp)
/* 028C */ lh     $t6, 0x2($s0)
/* 0290 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0294 */ lui    $at, 0x3F80
/* 0298 */ sh     $t6, 0x86($sp)
/* 029C */ lh     $t7, 0x4($s0)
/* 02A0 */ mtc1   $at, $f4
/* 02A4 */ addiu  $a0, $sp, 0x34
/* 02A8 */ addiu  $a1, $sp, 0x84
/* 02AC */ swc1   $f0, 0x90($sp)
/* 02B0 */ swc1   $f0, 0x94($sp)
/* 02B4 */ swc1   $f0, 0x98($sp)
/* 02B8 */ sh     $t7, 0x88($sp)
/* 02BC */ jalr   $t9
/* 02C0 */ swc1   $f4, 0x8C($sp)
/* 02C4 */ lw     $gp, 0x28($sp)
/* 02C8 */ mtc1   $zero, $f0
/* 02CC */ addiu  $t8, $sp, 0x78
/* 02D0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 02D4 */ addiu  $t0, $sp, 0x7C
/* 02D8 */ addiu  $t1, $sp, 0x80
/* 02DC */ mfc1   $a1, $f0
/* 02E0 */ mfc1   $a3, $f0
/* 02E4 */ sw     $t1, 0x18($sp)
/* 02E8 */ sw     $t0, 0x14($sp)
/* 02EC */ sw     $t8, 0x10($sp)
/* 02F0 */ addiu  $a0, $sp, 0x34
/* 02F4 */ jalr   $t9
/* 02F8 */ lui    $a2, 0x3F80
/* 02FC */ lui    $at, 0x41B8
/* 0300 */ mtc1   $at, $f0
/* 0304 */ lwc1   $f8, 0x78($sp)
/* 0308 */ lwc1   $f6, 0xC($s0)
/* 030C */ lwc1   $f4, 0x7C($sp)
/* 0310 */ mul.s  $f10, $f8, $f0
/* 0314 */ lw     $gp, 0x28($sp)
/* 0318 */ addiu  $t2, $zero, -0x1
/* 031C */ mul.s  $f8, $f4, $f0
/* 0320 */ lw     $at, GOT_ro($gp)
/* 0324 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0328 */ lui    $a3, 0x20
/* 032C */ ori    $a3, $a3, 0x1
/* 0330 */ add.s  $f16, $f6, $f10
/* 0334 */ lw     $t3, 0x0($t3)
/* 0338 */ or     $a0, $s0, $zero
/* 033C */ addiu  $a1, $zero, 0x323
/* 0340 */ swc1   $f16, 0x90($sp)
/* 0344 */ lwc1   $f18, 0x10($s0)
/* 0348 */ lwc1   $f16, 0x80($sp)
/* 034C */ addiu  $a2, $sp, 0x84
/* 0350 */ add.s  $f6, $f18, $f8
/* 0354 */ mul.s  $f4, $f16, $f0
/* 0358 */ lwc1   $f8, %lo(ro_14)($at)
/* 035C */ swc1   $f6, 0x94($sp)
/* 0360 */ lwc1   $f10, 0x14($s0)
/* 0364 */ sw     $zero, 0x14($sp)
/* 0368 */ sw     $t2, 0x10($sp)
/* 036C */ add.s  $f18, $f10, $f4
/* 0370 */ swc1   $f8, 0x8C($sp)
/* 0374 */ swc1   $f18, 0x98($sp)
/* 0378 */ lw     $t4, 0x0($t3)
/* 037C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ lwc1   $f6, 0x90($sp)
/* 038C */ lwc1   $f16, 0xC($s0)
/* 0390 */ lwc1   $f4, 0x94($sp)
/* 0394 */ lw     $gp, 0x28($sp)
/* 0398 */ sub.s  $f10, $f6, $f16
/* 039C */ lwc1   $f6, 0x98($sp)
/* 03A0 */ or     $v1, $zero, $zero
/* 03A4 */ swc1   $f10, 0x90($sp)
/* 03A8 */ lwc1   $f18, 0x10($s0)
/* 03AC */ sub.s  $f8, $f4, $f18
/* 03B0 */ swc1   $f8, 0x94($sp)
/* 03B4 */ lwc1   $f16, 0x14($s0)
/* 03B8 */ sub.s  $f10, $f6, $f16
/* 03BC */ swc1   $f10, 0x98($sp)
.L3C0:
/* 03C0 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 03C4 */ addiu  $t5, $zero, -0x1
/* 03C8 */ sw     $t5, 0x10($sp)
/* 03CC */ lw     $t6, 0x0($t6)
/* 03D0 */ sw     $zero, 0x14($sp)
/* 03D4 */ sw     $v1, 0x74($sp)
/* 03D8 */ lw     $t7, 0x0($t6)
/* 03DC */ or     $a0, $s0, $zero
/* 03E0 */ addiu  $a1, $zero, 0x324
/* 03E4 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 03E8 */ addiu  $a2, $sp, 0x84
/* 03EC */ addiu  $a3, $zero, 0x2
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $v1, 0x74($sp)
/* 03FC */ addiu  $at, $zero, 0x14
/* 0400 */ lw     $gp, 0x28($sp)
/* 0404 */ addiu  $v1, $v1, 0x1
/* 0408 */ bne    $v1, $at, .L3C0
/* 040C */ nop
/* 0410 */ lw     $v0, 0x50($s0)
/* 0414 */ lw     $t9, GOT_objSetHitCylinder($gp)
/* 0418 */ or     $a0, $s0, $zero
/* 041C */ lbu    $a1, 0x90($v0)
/* 0420 */ lh     $a2, 0x94($v0)
/* 0424 */ lh     $a3, 0x96($v0)
/* 0428 */ addiu  $a1, $a1, 0x50
/* 042C */ addiu  $a2, $a2, -0x50
/* 0430 */ addiu  $a3, $a3, 0x50
/* 0434 */ sll    $t3, $a3, 16
/* 0438 */ sll    $t1, $a2, 16
/* 043C */ sll    $t8, $a1, 16
/* 0440 */ sra    $a1, $t8, 16
/* 0444 */ sra    $a2, $t1, 16
/* 0448 */ jalr   $t9
/* 044C */ sra    $a3, $t3, 16
/* 0450 */ lw     $gp, 0x28($sp)
.L454:
/* 0454 */ lw     $t5, 0xA8($sp)
.L458:
/* 0458 */ lbu    $t6, 0x8($t5)
/* 045C */ andi   $t7, $t6, 0x8
/* 0460 */ beqz   $t7, .L480
/* 0464 */ nop
/* 0468 */ lw     $t9, GOT_objHitsOn($gp)
/* 046C */ or     $a0, $s0, $zero
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ b      .L494
/* 047C */ lw     $gp, 0x28($sp)
.L480:
/* 0480 */ lw     $t9, GOT_objHitsOff($gp)
/* 0484 */ or     $a0, $s0, $zero
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ lw     $gp, 0x28($sp)
.L494:
/* 0494 */ lw     $t9, 0xA8($sp)
/* 0498 */ or     $a0, $s0, $zero
/* 049C */ lbu    $t8, 0x8($t9)
/* 04A0 */ andi   $t0, $t8, 0x10
/* 04A4 */ beqz   $t0, .L4C8
/* 04A8 */ nop
/* 04AC */ lw     $t9, GOT_objSetAttack($gp)
/* 04B0 */ addiu  $a1, $zero, 0xA
/* 04B4 */ addiu  $a2, $zero, 0x1
/* 04B8 */ jalr   $t9
/* 04BC */ or     $a3, $zero, $zero
/* 04C0 */ b      .L4DC
/* 04C4 */ lw     $gp, 0x28($sp)
.L4C8:
/* 04C8 */ lw     $t9, GOT_objClearAttack($gp)
/* 04CC */ or     $a0, $s0, $zero
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ lw     $gp, 0x28($sp)
.L4DC:
/* 04DC */ lw     $t1, 0xA8($sp)
/* 04E0 */ lbu    $t2, 0x8($t1)
/* 04E4 */ andi   $t3, $t2, 0x2
/* 04E8 */ beql   $t3, $zero, .L504
/* 04EC */ lbu    $t6, 0xAF($s0)
/* 04F0 */ lbu    $t4, 0xAF($s0)
/* 04F4 */ andi   $t5, $t4, 0xFFF7
/* 04F8 */ b      .L50C
/* 04FC */ sb     $t5, 0xAF($s0)
/* 0500 */ lbu    $t6, 0xAF($s0)
.L504:
/* 0504 */ ori    $t7, $t6, 0x8
/* 0508 */ sb     $t7, 0xAF($s0)
.L50C:
/* 050C */ lw     $t9, 0xA8($sp)
/* 0510 */ lbu    $t8, 0x8($t9)
/* 0514 */ andi   $t0, $t8, 0x4
/* 0518 */ beql   $t0, $zero, .L534
/* 051C */ lh     $t3, 0x6($s0)
/* 0520 */ lh     $t1, 0x6($s0)
/* 0524 */ ori    $t2, $t1, 0x4000
/* 0528 */ b      .L53C
/* 052C */ sh     $t2, 0x6($s0)
/* 0530 */ lh     $t3, 0x6($s0)
.L534:
/* 0534 */ andi   $t4, $t3, 0xBFFF
/* 0538 */ sh     $t4, 0x6($s0)
.L53C:
/* 053C */ lw     $t5, 0xA8($sp)
/* 0540 */ lh     $t6, 0xA0($s0)
/* 0544 */ lh     $a1, 0x0($t5)
/* 0548 */ beq    $a1, $t6, .L568
/* 054C */ nop
/* 0550 */ lw     $t9, GOT_objSetAnim($gp)
/* 0554 */ or     $a0, $s0, $zero
/* 0558 */ addiu  $a2, $zero, 0x0
/* 055C */ jalr   $t9
/* 0560 */ or     $a3, $zero, $zero
/* 0564 */ lw     $gp, 0x28($sp)
.L568:
/* 0568 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 056C */ lw     $t7, 0xA8($sp)
/* 0570 */ lw     $a2, GOT_D_8008C958($gp)
/* 0574 */ or     $a0, $s0, $zero
/* 0578 */ or     $a3, $zero, $zero
/* 057C */ lw     $a1, 0x4($t7)
/* 0580 */ jalr   $t9
/* 0584 */ lw     $a2, 0x0($a2)
/* 0588 */ beqz   $v0, .L5A4
/* 058C */ lw     $gp, 0x28($sp)
/* 0590 */ lw     $t9, 0xAC($sp)
/* 0594 */ lbu    $t8, 0x15($t9)
/* 0598 */ ori    $t0, $t8, 0x1
/* 059C */ b      .L5B4
/* 05A0 */ sb     $t0, 0x15($t9)
.L5A4:
/* 05A4 */ lw     $t1, 0xAC($sp)
/* 05A8 */ lbu    $t2, 0x15($t1)
/* 05AC */ andi   $t3, $t2, 0xFFFE
/* 05B0 */ sb     $t3, 0x15($t1)
.L5B4:
/* 05B4 */ lw     $ra, 0x2C($sp)
/* 05B8 */ lw     $s0, 0x24($sp)
/* 05BC */ addiu  $sp, $sp, 0xB0
/* 05C0 */ jr     $ra
/* 05C4 */ nop

# State 1: waits for the timer or bit and for the player to be 80 units away.
glabel SHrocketmushroo_stateHidden
/* 05C8 */ lui    $gp, 0x0
/* 05CC */ ori    $gp, $gp, 0x0
/* 05D0 */ nop
/* 05D4 */ addiu  $sp, $sp, -0x20
/* 05D8 */ sw     $s0, 0x14($sp)
/* 05DC */ sw     $a1, 0x24($sp)
/* 05E0 */ or     $a1, $a0, $zero
/* 05E4 */ or     $s0, $a2, $zero
/* 05E8 */ sw     $ra, 0x1C($sp)
/* 05EC */ sw     $gp, 0x18($sp)
/* 05F0 */ sw     $a0, 0x20($sp)
/* 05F4 */ lbu    $v1, 0x15($s0)
/* 05F8 */ lw     $v0, 0x4C($a1)
/* 05FC */ andi   $t6, $v1, 0x2
/* 0600 */ beqz   $t6, .L620
/* 0604 */ andi   $t7, $v1, 0xFFFD
/* 0608 */ sb     $t7, 0x15($s0)
/* 060C */ lh     $t8, 0x18($v0)
/* 0610 */ mtc1   $t8, $f4
/* 0614 */ nop
/* 0618 */ cvt.s.w $f6, $f4
/* 061C */ swc1   $f6, 0x0($s0)
.L620:
/* 0620 */ lh     $a0, 0x1C($v0)
/* 0624 */ addiu  $at, $zero, -0x1
/* 0628 */ beq    $a0, $at, .L688
/* 062C */ nop
/* 0630 */ lw     $t9, GOT_bitTableGet($gp)
/* 0634 */ sw     $a1, 0x20($sp)
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x18($sp)
/* 0644 */ beqz   $v0, .L6F8
/* 0648 */ lw     $a1, 0x20($sp)
/* 064C */ lw     $t9, GOT_text($gp)
/* 0650 */ or     $a0, $a1, $zero
/* 0654 */ addiu  $t9, $t9, %lo(SHrocketmushroo_isPlayerFar)
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ beqz   $v0, .L6F8
/* 0664 */ lw     $gp, 0x18($sp)
/* 0668 */ lw     $t9, GOT_text($gp)
/* 066C */ or     $a0, $s0, $zero
/* 0670 */ addiu  $a1, $zero, 0x2
/* 0674 */ addiu  $t9, $t9, %lo(SHrocketmushroo_setState)
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ b      .L6F8
/* 0684 */ lw     $gp, 0x18($sp)
.L688:
/* 0688 */ lw     $at, GOT_D_8008C958($gp)
/* 068C */ lwc1   $f8, 0x0($s0)
/* 0690 */ mtc1   $zero, $f18
/* 0694 */ lwc1   $f10, 0x0($at)
/* 0698 */ sub.s  $f16, $f8, $f10
/* 069C */ swc1   $f16, 0x0($s0)
/* 06A0 */ lwc1   $f4, 0x0($s0)
/* 06A4 */ c.le.s $f4, $f18
/* 06A8 */ nop
/* 06AC */ bc1fl  .L6FC
/* 06B0 */ lw     $ra, 0x1C($sp)
/* 06B4 */ lw     $t9, GOT_text($gp)
/* 06B8 */ or     $a0, $a1, $zero
/* 06BC */ addiu  $t9, $t9, %lo(SHrocketmushroo_isPlayerFar)
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ beqz   $v0, .L6EC
/* 06CC */ lw     $gp, 0x18($sp)
/* 06D0 */ lw     $t9, GOT_text($gp)
/* 06D4 */ or     $a0, $s0, $zero
/* 06D8 */ addiu  $a1, $zero, 0x2
/* 06DC */ addiu  $t9, $t9, %lo(SHrocketmushroo_setState)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ lw     $gp, 0x18($sp)
.L6EC:
/* 06EC */ mtc1   $zero, $f6
/* 06F0 */ nop
/* 06F4 */ swc1   $f6, 0x0($s0)
.L6F8:
/* 06F8 */ lw     $ra, 0x1C($sp)
.L6FC:
/* 06FC */ lw     $s0, 0x14($sp)
/* 0700 */ addiu  $sp, $sp, 0x20
/* 0704 */ jr     $ra
/* 0708 */ nop

# State 2: grows with sound 0x8A3, then idle.
glabel SHrocketmushroo_stateGrow
/* 070C */ lui    $gp, 0x0
/* 0710 */ ori    $gp, $gp, 0x0
/* 0714 */ nop
/* 0718 */ addiu  $sp, $sp, -0x30
/* 071C */ sw     $s0, 0x24($sp)
/* 0720 */ or     $s0, $a2, $zero
/* 0724 */ sw     $ra, 0x2C($sp)
/* 0728 */ sw     $gp, 0x28($sp)
/* 072C */ sw     $a1, 0x34($sp)
/* 0730 */ lbu    $t6, 0x15($s0)
/* 0734 */ andi   $t7, $t6, 0x2
/* 0738 */ beql   $t7, $zero, .L7A8
/* 073C */ lwc1   $f4, 0x4($s0)
/* 0740 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0744 */ sw     $zero, 0x10($sp)
/* 0748 */ sw     $zero, 0x14($sp)
/* 074C */ lw     $t8, 0x0($t8)
/* 0750 */ sw     $zero, 0x18($sp)
/* 0754 */ sw     $a0, 0x30($sp)
/* 0758 */ lw     $t9, 0x0($t8)
/* 075C */ addiu  $a1, $zero, 0x8A3
/* 0760 */ addiu  $a2, $zero, 0x7F
/* 0764 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0768 */ or     $a3, $zero, $zero
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ lw     $gp, 0x28($sp)
/* 0778 */ lbu    $t0, 0x15($s0)
/* 077C */ lw     $a0, 0x30($sp)
/* 0780 */ lw     $t9, GOT_text($gp)
/* 0784 */ andi   $t1, $t0, 0xFFFD
/* 0788 */ sb     $t1, 0x15($s0)
/* 078C */ addiu  $t9, $t9, %lo(SHrocketmushroo_reset)
/* 0790 */ or     $a1, $s0, $zero
/* 0794 */ jalr   $t9
/* 0798 */ addiu  $a2, $zero, 0x1
/* 079C */ lw     $gp, 0x28($sp)
/* 07A0 */ lw     $a0, 0x30($sp)
/* 07A4 */ lwc1   $f4, 0x4($s0)
.L7A8:
/* 07A8 */ lwc1   $f6, 0x8($a0)
/* 07AC */ c.lt.s $f4, $f6
/* 07B0 */ nop
/* 07B4 */ bc1f   .L7D0
/* 07B8 */ nop
/* 07BC */ lw     $at, GOT_ro($gp)
/* 07C0 */ lwc1   $f8, 0x10($s0)
/* 07C4 */ lwc1   $f10, %lo(ro_18)($at)
/* 07C8 */ div.s  $f16, $f8, $f10
/* 07CC */ swc1   $f16, 0x10($s0)
.L7D0:
/* 07D0 */ lw     $at, GOT_ro($gp)
/* 07D4 */ lwc1   $f0, 0x10($s0)
/* 07D8 */ lwc1   $f18, %lo(ro_1C)($at)
/* 07DC */ c.lt.s $f0, $f18
/* 07E0 */ nop
/* 07E4 */ bc1f   .L7FC
/* 07E8 */ nop
/* 07EC */ mtc1   $zero, $f4
/* 07F0 */ nop
/* 07F4 */ swc1   $f4, 0x10($s0)
/* 07F8 */ lwc1   $f0, 0x10($s0)
.L7FC:
/* 07FC */ lw     $v0, GOT_D_8008C958($gp)
/* 0800 */ lwc1   $f6, 0x8($a0)
/* 0804 */ lwc1   $f8, 0x0($v0)
/* 0808 */ mul.s  $f10, $f0, $f8
/* 080C */ add.s  $f16, $f6, $f10
/* 0810 */ mtc1   $zero, $f10
/* 0814 */ swc1   $f16, 0x8($a0)
/* 0818 */ lwc1   $f18, 0x0($s0)
/* 081C */ lwc1   $f4, 0x0($v0)
/* 0820 */ sub.s  $f8, $f18, $f4
/* 0824 */ swc1   $f8, 0x0($s0)
/* 0828 */ lwc1   $f6, 0x0($s0)
/* 082C */ c.lt.s $f6, $f10
/* 0830 */ nop
/* 0834 */ bc1fl  .L85C
/* 0838 */ lw     $ra, 0x2C($sp)
/* 083C */ lw     $t9, GOT_text($gp)
/* 0840 */ or     $a0, $s0, $zero
/* 0844 */ or     $a1, $zero, $zero
/* 0848 */ addiu  $t9, $t9, %lo(SHrocketmushroo_setState)
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lw     $gp, 0x28($sp)
/* 0858 */ lw     $ra, 0x2C($sp)
.L85C:
/* 085C */ lw     $s0, 0x24($sp)
/* 0860 */ addiu  $sp, $sp, 0x30
/* 0864 */ jr     $ra
/* 0868 */ nop

# State 3: sends off a spore at half of the animation (sound 0x8A1).
glabel SHrocketmushroo_stateFire
/* 086C */ lui    $gp, 0x0
/* 0870 */ ori    $gp, $gp, 0x0
/* 0874 */ nop
/* 0878 */ addiu  $sp, $sp, -0x30
/* 087C */ sw     $s0, 0x24($sp)
/* 0880 */ or     $s0, $a2, $zero
/* 0884 */ sw     $ra, 0x2C($sp)
/* 0888 */ sw     $gp, 0x28($sp)
/* 088C */ sw     $a1, 0x34($sp)
/* 0890 */ lbu    $v0, 0x15($s0)
/* 0894 */ lui    $at, 0x3F00
/* 0898 */ mtc1   $at, $f4
/* 089C */ andi   $t6, $v0, 0x2
/* 08A0 */ beqz   $t6, .L8B0
/* 08A4 */ andi   $t7, $v0, 0xFFF9
/* 08A8 */ sb     $t7, 0x15($s0)
/* 08AC */ andi   $v0, $t7, 0xFF
.L8B0:
/* 08B0 */ lwc1   $f6, 0x98($a0)
/* 08B4 */ andi   $t8, $v0, 0x4
/* 08B8 */ c.lt.s $f4, $f6
/* 08BC */ nop
/* 08C0 */ bc1fl  .L938
/* 08C4 */ andi   $t3, $v0, 0x1
/* 08C8 */ bnel   $t8, $zero, .L938
/* 08CC */ andi   $t3, $v0, 0x1
/* 08D0 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 08D4 */ sw     $zero, 0x10($sp)
/* 08D8 */ sw     $zero, 0x14($sp)
/* 08DC */ lw     $t9, 0x0($t9)
/* 08E0 */ sw     $zero, 0x18($sp)
/* 08E4 */ sw     $a0, 0x30($sp)
/* 08E8 */ lw     $t0, 0x0($t9)
/* 08EC */ addiu  $a1, $zero, 0x8A1
/* 08F0 */ addiu  $a2, $zero, 0x7F
/* 08F4 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 08F8 */ or     $a3, $zero, $zero
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ lw     $gp, 0x28($sp)
/* 0908 */ lw     $a0, 0x30($sp)
/* 090C */ or     $a1, $s0, $zero
/* 0910 */ lw     $t9, GOT_text($gp)
/* 0914 */ addiu  $t9, $t9, %lo(SHrocketmushroo_spawnSpore)
/* 0918 */ jalr   $t9
/* 091C */ nop
/* 0920 */ lbu    $t1, 0x15($s0)
/* 0924 */ lw     $gp, 0x28($sp)
/* 0928 */ ori    $t2, $t1, 0x4
/* 092C */ sb     $t2, 0x15($s0)
/* 0930 */ andi   $v0, $t2, 0xFF
/* 0934 */ andi   $t3, $v0, 0x1
.L938:
/* 0938 */ beql   $t3, $zero, .L960
/* 093C */ lw     $ra, 0x2C($sp)
/* 0940 */ lw     $t9, GOT_text($gp)
/* 0944 */ or     $a0, $s0, $zero
/* 0948 */ or     $a1, $zero, $zero
/* 094C */ addiu  $t9, $t9, %lo(SHrocketmushroo_setState)
/* 0950 */ jalr   $t9
/* 0954 */ nop
/* 0958 */ lw     $gp, 0x28($sp)
/* 095C */ lw     $ra, 0x2C($sp)
.L960:
/* 0960 */ lw     $s0, 0x24($sp)
/* 0964 */ addiu  $sp, $sp, 0x30
/* 0968 */ jr     $ra
/* 096C */ nop

# State 4: after a hit; throws bits about, then hidden.
glabel SHrocketmushroo_stateBurst
/* 0970 */ lui    $gp, 0x0
/* 0974 */ ori    $gp, $gp, 0x0
/* 0978 */ nop
/* 097C */ addiu  $sp, $sp, -0x38
/* 0980 */ sw     $ra, 0x2C($sp)
/* 0984 */ sw     $gp, 0x28($sp)
/* 0988 */ sw     $a1, 0x3C($sp)
/* 098C */ sw     $a2, 0x40($sp)
/* 0990 */ lw     $t6, 0x4C($a0)
/* 0994 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0998 */ sw     $a0, 0x38($sp)
/* 099C */ sw     $zero, 0x18($sp)
/* 09A0 */ lw     $t7, 0x0($t7)
/* 09A4 */ sw     $zero, 0x14($sp)
/* 09A8 */ sw     $zero, 0x10($sp)
/* 09AC */ sw     $t6, 0x34($sp)
/* 09B0 */ lw     $t8, 0x0($t7)
/* 09B4 */ addiu  $a1, $zero, 0x8A0
/* 09B8 */ addiu  $a2, $zero, 0x7F
/* 09BC */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 09C0 */ or     $a3, $zero, $zero
/* 09C4 */ jalr   $t9
/* 09C8 */ nop
/* 09CC */ lw     $gp, 0x28($sp)
/* 09D0 */ lw     $a0, 0x38($sp)
/* 09D4 */ lw     $a1, 0x40($sp)
/* 09D8 */ lw     $t9, GOT_text($gp)
/* 09DC */ addiu  $t9, $t9, %lo(SHrocketmushroo_spawnBits)
/* 09E0 */ jalr   $t9
/* 09E4 */ nop
/* 09E8 */ lw     $gp, 0x28($sp)
/* 09EC */ lw     $a0, 0x40($sp)
/* 09F0 */ addiu  $a1, $zero, 0x1
/* 09F4 */ lw     $t9, GOT_text($gp)
/* 09F8 */ addiu  $t9, $t9, %lo(SHrocketmushroo_setState)
/* 09FC */ jalr   $t9
/* 0A00 */ nop
/* 0A04 */ lw     $t0, 0x34($sp)
/* 0A08 */ addiu  $at, $zero, -0x1
/* 0A0C */ lw     $gp, 0x28($sp)
/* 0A10 */ lh     $a0, 0x1C($t0)
/* 0A14 */ beql   $a0, $at, .LA34
/* 0A18 */ lw     $ra, 0x2C($sp)
/* 0A1C */ lw     $t9, GOT_bitTableSet($gp)
/* 0A20 */ or     $a1, $zero, $zero
/* 0A24 */ jalr   $t9
/* 0A28 */ nop
/* 0A2C */ lw     $gp, 0x28($sp)
/* 0A30 */ lw     $ra, 0x2C($sp)
.LA34:
/* 0A34 */ addiu  $sp, $sp, 0x38
/* 0A38 */ jr     $ra
/* 0A3C */ nop

# State 0: waits a random time, then fires.
glabel SHrocketmushroo_stateIdle
/* 0A40 */ lui    $gp, 0x0
/* 0A44 */ ori    $gp, $gp, 0x0
/* 0A48 */ nop
/* 0A4C */ addiu  $sp, $sp, -0x28
/* 0A50 */ sw     $ra, 0x1C($sp)
/* 0A54 */ sw     $gp, 0x18($sp)
/* 0A58 */ sw     $a1, 0x2C($sp)
/* 0A5C */ lbu    $v0, 0x15($a2)
/* 0A60 */ lw     $v1, 0x4C($a0)
/* 0A64 */ addiu  $a0, $zero, -0x32
/* 0A68 */ andi   $t6, $v0, 0x2
/* 0A6C */ beqz   $t6, .LAB0
/* 0A70 */ andi   $t7, $v0, 0xFFFD
/* 0A74 */ sb     $t7, 0x15($a2)
/* 0A78 */ lw     $t9, GOT_mathRnd($gp)
/* 0A7C */ sw     $a2, 0x30($sp)
/* 0A80 */ sw     $v1, 0x24($sp)
/* 0A84 */ jalr   $t9
/* 0A88 */ addiu  $a1, $zero, 0x32
/* 0A8C */ lw     $v1, 0x24($sp)
/* 0A90 */ lw     $a2, 0x30($sp)
/* 0A94 */ lw     $gp, 0x18($sp)
/* 0A98 */ lh     $t8, 0x1A($v1)
/* 0A9C */ addu   $t9, $v0, $t8
/* 0AA0 */ mtc1   $t9, $f4
/* 0AA4 */ nop
/* 0AA8 */ cvt.s.w $f6, $f4
/* 0AAC */ swc1   $f6, 0x0($a2)
.LAB0:
/* 0AB0 */ lw     $at, GOT_D_8008C958($gp)
/* 0AB4 */ lwc1   $f8, 0x0($a2)
/* 0AB8 */ mtc1   $zero, $f18
/* 0ABC */ lwc1   $f10, 0x0($at)
/* 0AC0 */ sub.s  $f16, $f8, $f10
/* 0AC4 */ swc1   $f16, 0x0($a2)
/* 0AC8 */ lwc1   $f4, 0x0($a2)
/* 0ACC */ c.le.s $f4, $f18
/* 0AD0 */ nop
/* 0AD4 */ bc1fl  .LAFC
/* 0AD8 */ lw     $ra, 0x1C($sp)
/* 0ADC */ lw     $t9, GOT_text($gp)
/* 0AE0 */ or     $a0, $a2, $zero
/* 0AE4 */ addiu  $a1, $zero, 0x3
/* 0AE8 */ addiu  $t9, $t9, %lo(SHrocketmushroo_setState)
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ lw     $gp, 0x18($sp)
/* 0AF8 */ lw     $ra, 0x1C($sp)
.LAFC:
/* 0AFC */ addiu  $sp, $sp, 0x28
/* 0B00 */ jr     $ra
/* 0B04 */ nop

# Sets the state and marks it as new.
glabel SHrocketmushroo_setState
/* 0B08 */ lbu    $t6, 0x15($a0)
/* 0B0C */ sb     $a1, 0x14($a0)
/* 0B10 */ ori    $t7, $t6, 0x2
/* 0B14 */ sb     $t7, 0x15($a0)
/* 0B18 */ jr     $ra
/* 0B1C */ nop

# export 2
glabel SHrocketmushroo_update
/* 0B20 */ sw     $a0, 0x0($sp)
/* 0B24 */ jr     $ra
/* 0B28 */ nop

# export 3
glabel SHrocketmushroo_print
/* 0B2C */ sw     $a0, 0x0($sp)
/* 0B30 */ sw     $a1, 0x4($sp)
/* 0B34 */ sw     $a2, 0x8($sp)
/* 0B38 */ sw     $a3, 0xC($sp)
/* 0B3C */ jr     $ra
/* 0B40 */ nop

# export 4
glabel SHrocketmushroo_free
/* 0B44 */ sw     $a0, 0x0($sp)
/* 0B48 */ sw     $a1, 0x4($sp)
/* 0B4C */ jr     $ra
/* 0B50 */ nop

# export 5
glabel SHrocketmushroo_getModelFlags
/* 0B54 */ sw     $a0, 0x0($sp)
/* 0B58 */ or     $v0, $zero, $zero
/* 0B5C */ jr     $ra
/* 0B60 */ nop

# export 6
glabel SHrocketmushroo_getStateSize
/* 0B64 */ sw     $a0, 0x0($sp)
/* 0B68 */ sw     $a1, 0x4($sp)
/* 0B6C */ addiu  $v0, $zero, 0x18
/* 0B70 */ jr     $ra
/* 0B74 */ nop

# Creates an SHspore (id 0x198) on top.
glabel SHrocketmushroo_spawnSpore
/* 0B78 */ lui    $gp, 0x0
/* 0B7C */ ori    $gp, $gp, 0x0
/* 0B80 */ nop
/* 0B84 */ addiu  $sp, $sp, -0xA8
/* 0B88 */ sw     $s1, 0x2C($sp)
/* 0B8C */ or     $s1, $a0, $zero
/* 0B90 */ sw     $ra, 0x34($sp)
/* 0B94 */ sw     $gp, 0x30($sp)
/* 0B98 */ sw     $s0, 0x28($sp)
/* 0B9C */ sw     $a1, 0xAC($sp)
/* 0BA0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0BA4 */ lw     $t6, 0x4C($s1)
/* 0BA8 */ addiu  $a0, $zero, 0x24
/* 0BAC */ addiu  $a1, $zero, 0x198
/* 0BB0 */ jalr   $t9
/* 0BB4 */ sw     $t6, 0x3C($sp)
/* 0BB8 */ lh     $t7, 0x0($s1)
/* 0BBC */ lw     $gp, 0x30($sp)
/* 0BC0 */ mtc1   $zero, $f0
/* 0BC4 */ sh     $t7, 0x4C($sp)
/* 0BC8 */ lh     $t8, 0x2($s1)
/* 0BCC */ lui    $at, 0x3F80
/* 0BD0 */ mtc1   $at, $f4
/* 0BD4 */ sh     $t8, 0x4E($sp)
/* 0BD8 */ lh     $t9, 0x4($s1)
/* 0BDC */ or     $s0, $v0, $zero
/* 0BE0 */ addiu  $a0, $sp, 0x64
/* 0BE4 */ sh     $t9, 0x50($sp)
/* 0BE8 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0BEC */ addiu  $a1, $sp, 0x4C
/* 0BF0 */ swc1   $f0, 0x58($sp)
/* 0BF4 */ swc1   $f0, 0x5C($sp)
/* 0BF8 */ swc1   $f0, 0x60($sp)
/* 0BFC */ jalr   $t9
/* 0C00 */ swc1   $f4, 0x54($sp)
/* 0C04 */ lw     $gp, 0x30($sp)
/* 0C08 */ mtc1   $zero, $f0
/* 0C0C */ addiu  $t0, $sp, 0x40
/* 0C10 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0C14 */ addiu  $t1, $sp, 0x44
/* 0C18 */ addiu  $t2, $sp, 0x48
/* 0C1C */ mfc1   $a1, $f0
/* 0C20 */ mfc1   $a3, $f0
/* 0C24 */ sw     $t2, 0x18($sp)
/* 0C28 */ sw     $t1, 0x14($sp)
/* 0C2C */ sw     $t0, 0x10($sp)
/* 0C30 */ addiu  $a0, $sp, 0x64
/* 0C34 */ jalr   $t9
/* 0C38 */ lui    $a2, 0x3F80
/* 0C3C */ lui    $at, 0x41D0
/* 0C40 */ mtc1   $at, $f0
/* 0C44 */ lwc1   $f6, 0x40($sp)
/* 0C48 */ lwc1   $f10, 0x44($sp)
/* 0C4C */ lwc1   $f18, 0x48($sp)
/* 0C50 */ mul.s  $f8, $f6, $f0
/* 0C54 */ lw     $gp, 0x30($sp)
/* 0C58 */ addiu  $t3, $zero, 0x1
/* 0C5C */ mul.s  $f16, $f10, $f0
/* 0C60 */ addiu  $t4, $zero, 0x2
/* 0C64 */ or     $a0, $s0, $zero
/* 0C68 */ mul.s  $f4, $f18, $f0
/* 0C6C */ swc1   $f8, 0x58($sp)
/* 0C70 */ addiu  $a1, $zero, 0x5
/* 0C74 */ addiu  $a2, $zero, -0x1
/* 0C78 */ swc1   $f16, 0x5C($sp)
/* 0C7C */ addiu  $a3, $zero, -0x1
/* 0C80 */ swc1   $f4, 0x60($sp)
/* 0C84 */ lwc1   $f6, 0xC($s1)
/* 0C88 */ add.s  $f10, $f6, $f8
/* 0C8C */ swc1   $f10, 0x8($s0)
/* 0C90 */ lwc1   $f18, 0x5C($sp)
/* 0C94 */ lwc1   $f16, 0x10($s1)
/* 0C98 */ add.s  $f4, $f16, $f18
/* 0C9C */ swc1   $f4, 0xC($s0)
/* 0CA0 */ lwc1   $f8, 0x60($sp)
/* 0CA4 */ lwc1   $f6, 0x14($s1)
/* 0CA8 */ sb     $t3, 0x5($s0)
/* 0CAC */ sb     $t4, 0x4($s0)
/* 0CB0 */ add.s  $f10, $f6, $f8
/* 0CB4 */ swc1   $f10, 0x10($s0)
/* 0CB8 */ lw     $t5, 0x3C($sp)
/* 0CBC */ lb     $t6, 0x1E($t5)
/* 0CC0 */ sll    $t7, $t6, 8
/* 0CC4 */ sh     $t7, 0x1A($s0)
/* 0CC8 */ lh     $t8, 0x0($s1)
/* 0CCC */ sh     $t8, 0x1C($s0)
/* 0CD0 */ lw     $t9, GOT_objSetupObject($gp)
/* 0CD4 */ sw     $zero, 0x10($sp)
/* 0CD8 */ jalr   $t9
/* 0CDC */ nop
/* 0CE0 */ lw     $gp, 0x30($sp)
/* 0CE4 */ lw     $ra, 0x34($sp)
/* 0CE8 */ lw     $s0, 0x28($sp)
/* 0CEC */ lw     $s1, 0x2C($sp)
/* 0CF0 */ jr     $ra
/* 0CF4 */ addiu  $sp, $sp, 0xA8

# Creates five SHmushroombit objects; sets the bit of an object close by.
glabel SHrocketmushroo_spawnBits
/* 0CF8 */ lui    $gp, 0x0
/* 0CFC */ ori    $gp, $gp, 0x0
/* 0D00 */ nop
/* 0D04 */ addiu  $sp, $sp, -0xD8
/* 0D08 */ sdc1   $f20, 0x20($sp)
/* 0D0C */ sw     $s2, 0x34($sp)
/* 0D10 */ sw     $s1, 0x30($sp)
/* 0D14 */ sw     $s0, 0x2C($sp)
/* 0D18 */ mtc1   $zero, $f20
/* 0D1C */ addiu  $s0, $sp, 0x90
/* 0D20 */ or     $s1, $a0, $zero
/* 0D24 */ addiu  $s2, $sp, 0x68
/* 0D28 */ sw     $ra, 0x54($sp)
/* 0D2C */ sw     $fp, 0x50($sp)
/* 0D30 */ sw     $gp, 0x4C($sp)
/* 0D34 */ sw     $s7, 0x48($sp)
/* 0D38 */ sw     $s6, 0x44($sp)
/* 0D3C */ sw     $s5, 0x40($sp)
/* 0D40 */ sw     $s4, 0x3C($sp)
/* 0D44 */ sw     $s3, 0x38($sp)
/* 0D48 */ sw     $a1, 0xDC($sp)
/* 0D4C */ lui    $at, 0x42A0
/* 0D50 */ mtc1   $at, $f4
/* 0D54 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0D58 */ lui    $at, 0x3F80
/* 0D5C */ swc1   $f4, 0x8C($sp)
/* 0D60 */ lh     $t6, 0x0($s1)
/* 0D64 */ mtc1   $at, $f6
/* 0D68 */ or     $a0, $s0, $zero
/* 0D6C */ sh     $t6, 0x68($sp)
/* 0D70 */ lh     $t7, 0x2($s1)
/* 0D74 */ or     $a1, $s2, $zero
/* 0D78 */ sh     $t7, 0x6A($sp)
/* 0D7C */ lh     $t8, 0x4($s1)
/* 0D80 */ swc1   $f20, 0x74($sp)
/* 0D84 */ swc1   $f20, 0x78($sp)
/* 0D88 */ swc1   $f20, 0x7C($sp)
/* 0D8C */ swc1   $f6, 0x70($sp)
/* 0D90 */ jalr   $t9
/* 0D94 */ sh     $t8, 0x6C($sp)
/* 0D98 */ lw     $gp, 0x4C($sp)
/* 0D9C */ addiu  $t9, $sp, 0x80
/* 0DA0 */ sw     $t9, 0x10($sp)
/* 0DA4 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0DA8 */ mfc1   $a1, $f20
/* 0DAC */ mfc1   $a3, $f20
/* 0DB0 */ addiu  $t0, $sp, 0x84
/* 0DB4 */ addiu  $t1, $sp, 0x88
/* 0DB8 */ sw     $t1, 0x18($sp)
/* 0DBC */ sw     $t0, 0x14($sp)
/* 0DC0 */ or     $a0, $s0, $zero
/* 0DC4 */ jalr   $t9
/* 0DC8 */ lui    $a2, 0x3F80
/* 0DCC */ lui    $at, 0x41B8
/* 0DD0 */ mtc1   $at, $f0
/* 0DD4 */ lwc1   $f8, 0x80($sp)
/* 0DD8 */ lwc1   $f16, 0x84($sp)
/* 0DDC */ lwc1   $f4, 0x88($sp)
/* 0DE0 */ mul.s  $f10, $f8, $f0
/* 0DE4 */ lw     $gp, 0x4C($sp)
/* 0DE8 */ addiu  $t2, $zero, -0x1
/* 0DEC */ mul.s  $f18, $f16, $f0
/* 0DF0 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0DF4 */ sw     $t2, 0x10($sp)
/* 0DF8 */ mul.s  $f6, $f4, $f0
/* 0DFC */ lw     $t3, 0x0($t3)
/* 0E00 */ swc1   $f10, 0x74($sp)
/* 0E04 */ sw     $zero, 0x14($sp)
/* 0E08 */ swc1   $f18, 0x78($sp)
/* 0E0C */ or     $a0, $s1, $zero
/* 0E10 */ addiu  $a1, $zero, 0x3E9
/* 0E14 */ swc1   $f6, 0x7C($sp)
/* 0E18 */ lw     $t4, 0x0($t3)
/* 0E1C */ or     $a2, $s2, $zero
/* 0E20 */ addiu  $a3, $zero, 0x2
/* 0E24 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0E28 */ jalr   $t9
/* 0E2C */ nop
/* 0E30 */ lui    $at, 0x4150
/* 0E34 */ mtc1   $at, $f20
/* 0E38 */ lw     $gp, 0x4C($sp)
/* 0E3C */ or     $s2, $zero, $zero
/* 0E40 */ addiu  $fp, $zero, 0x96
/* 0E44 */ addiu  $s7, $zero, 0xC8
/* 0E48 */ addiu  $s6, $zero, -0x32
/* 0E4C */ addiu  $s5, $zero, 0x2
/* 0E50 */ addiu  $s4, $zero, 0x1
/* 0E54 */ addiu  $s3, $zero, -0x1
.LE58:
/* 0E58 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0E5C */ addiu  $a0, $zero, 0x48
/* 0E60 */ addiu  $a1, $zero, 0x36E
/* 0E64 */ jalr   $t9
/* 0E68 */ nop
/* 0E6C */ lw     $gp, 0x4C($sp)
/* 0E70 */ sb     $s4, 0x5($v0)
/* 0E74 */ sb     $s5, 0x4($v0)
/* 0E78 */ lwc1   $f8, 0xC($s1)
/* 0E7C */ lwc1   $f10, 0x74($sp)
/* 0E80 */ or     $s0, $v0, $zero
/* 0E84 */ addiu  $a0, $zero, 0xC8
/* 0E88 */ add.s  $f16, $f8, $f10
/* 0E8C */ addiu  $a1, $zero, 0x12C
/* 0E90 */ swc1   $f16, 0x8($v0)
/* 0E94 */ lwc1   $f18, 0x10($s1)
/* 0E98 */ lwc1   $f4, 0x78($sp)
/* 0E9C */ add.s  $f6, $f18, $f4
/* 0EA0 */ swc1   $f6, 0xC($v0)
/* 0EA4 */ lwc1   $f8, 0x14($s1)
/* 0EA8 */ lwc1   $f10, 0x7C($sp)
/* 0EAC */ add.s  $f16, $f8, $f10
/* 0EB0 */ swc1   $f16, 0x10($v0)
/* 0EB4 */ lwc1   $f4, 0x80($sp)
/* 0EB8 */ lwc1   $f18, 0xC($s1)
/* 0EBC */ mul.s  $f6, $f4, $f20
/* 0EC0 */ add.s  $f8, $f18, $f6
/* 0EC4 */ trunc.w.s $f10, $f8
/* 0EC8 */ mfc1   $t6, $f10
/* 0ECC */ nop
/* 0ED0 */ sh     $t6, 0x42($v0)
/* 0ED4 */ lwc1   $f4, 0x84($sp)
/* 0ED8 */ lwc1   $f16, 0x10($s1)
/* 0EDC */ mul.s  $f18, $f4, $f20
/* 0EE0 */ add.s  $f6, $f16, $f18
/* 0EE4 */ trunc.w.s $f8, $f6
/* 0EE8 */ mfc1   $t8, $f8
/* 0EEC */ nop
/* 0EF0 */ sh     $t8, 0x44($v0)
/* 0EF4 */ lwc1   $f4, 0x88($sp)
/* 0EF8 */ lwc1   $f10, 0x14($s1)
/* 0EFC */ sb     $s2, 0x18($v0)
/* 0F00 */ mul.s  $f16, $f4, $f20
/* 0F04 */ add.s  $f18, $f10, $f16
/* 0F08 */ trunc.w.s $f6, $f18
/* 0F0C */ mfc1   $t1, $f6
/* 0F10 */ nop
/* 0F14 */ sh     $t1, 0x46($v0)
/* 0F18 */ lh     $t2, 0x0($s1)
/* 0F1C */ sh     $t2, 0x1A($v0)
/* 0F20 */ lh     $t3, 0x2($s1)
/* 0F24 */ sh     $t3, 0x1C($v0)
/* 0F28 */ lh     $t4, 0x4($s1)
/* 0F2C */ sh     $t4, 0x1E($v0)
/* 0F30 */ lw     $t9, GOT_mathRnd($gp)
/* 0F34 */ jalr   $t9
/* 0F38 */ nop
/* 0F3C */ lw     $gp, 0x4C($sp)
/* 0F40 */ sh     $v0, 0x20($s0)
/* 0F44 */ sh     $s6, 0x28($s0)
/* 0F48 */ lw     $t9, GOT_mathRnd($gp)
/* 0F4C */ addiu  $a0, $zero, 0x4B0
/* 0F50 */ addiu  $a1, $zero, 0x7D0
/* 0F54 */ jalr   $t9
/* 0F58 */ nop
/* 0F5C */ lw     $gp, 0x4C($sp)
/* 0F60 */ sh     $v0, 0x2E($s0)
/* 0F64 */ addiu  $a0, $zero, 0x4B0
/* 0F68 */ lw     $t9, GOT_mathRnd($gp)
/* 0F6C */ addiu  $a1, $zero, 0x7D0
/* 0F70 */ jalr   $t9
/* 0F74 */ nop
/* 0F78 */ lw     $gp, 0x4C($sp)
/* 0F7C */ addiu  $t9, $zero, 0x7
/* 0F80 */ sh     $v0, 0x30($s0)
/* 0F84 */ sh     $s7, 0x38($s0)
/* 0F88 */ sh     $fp, 0x3A($s0)
/* 0F8C */ sb     $t9, 0x3C($s0)
/* 0F90 */ sh     $s3, 0x3E($s0)
/* 0F94 */ sh     $s3, 0x40($s0)
/* 0F98 */ lw     $t9, GOT_objSetupObject($gp)
/* 0F9C */ sw     $zero, 0x10($sp)
/* 0FA0 */ or     $a0, $s0, $zero
/* 0FA4 */ addiu  $a1, $zero, 0x5
/* 0FA8 */ or     $a2, $s3, $zero
/* 0FAC */ jalr   $t9
/* 0FB0 */ or     $a3, $s3, $zero
/* 0FB4 */ addiu  $s2, $s2, 0x1
/* 0FB8 */ addiu  $at, $zero, 0x5
/* 0FBC */ bne    $s2, $at, .LE58
/* 0FC0 */ lw     $gp, 0x4C($sp)
/* 0FC4 */ lw     $v0, 0x54($s1)
/* 0FC8 */ addiu  $a0, $zero, 0x1C
/* 0FCC */ or     $a1, $s1, $zero
/* 0FD0 */ lh     $t5, 0x58($v0)
/* 0FD4 */ addiu  $a2, $sp, 0x8C
/* 0FD8 */ ori    $t6, $t5, 0x40
/* 0FDC */ sh     $t6, 0x58($v0)
/* 0FE0 */ lw     $t9, GOT_objGetNearestType($gp)
/* 0FE4 */ jalr   $t9
/* 0FE8 */ nop
/* 0FEC */ beqz   $v0, .L1018
/* 0FF0 */ lw     $gp, 0x4C($sp)
/* 0FF4 */ lw     $v1, 0x4C($v0)
/* 0FF8 */ lh     $a0, 0x34($v1)
/* 0FFC */ beql   $s3, $a0, .L101C
/* 1000 */ lw     $ra, 0x54($sp)
/* 1004 */ lw     $t9, GOT_bitTableSet($gp)
/* 1008 */ addiu  $a1, $zero, 0x1
/* 100C */ jalr   $t9
/* 1010 */ nop
/* 1014 */ lw     $gp, 0x4C($sp)
.L1018:
/* 1018 */ lw     $ra, 0x54($sp)
.L101C:
/* 101C */ ldc1   $f20, 0x20($sp)
/* 1020 */ lw     $s0, 0x2C($sp)
/* 1024 */ lw     $s1, 0x30($sp)
/* 1028 */ lw     $s2, 0x34($sp)
/* 102C */ lw     $s3, 0x38($sp)
/* 1030 */ lw     $s4, 0x3C($sp)
/* 1034 */ lw     $s5, 0x40($sp)
/* 1038 */ lw     $s6, 0x44($sp)
/* 103C */ lw     $s7, 0x48($sp)
/* 1040 */ lw     $fp, 0x50($sp)
/* 1044 */ jr     $ra
/* 1048 */ addiu  $sp, $sp, 0xD8

# Back to the placement position with a random turn.
glabel SHrocketmushroo_reset
/* 104C */ lui    $gp, 0x0
/* 1050 */ ori    $gp, $gp, 0x0
/* 1054 */ nop
/* 1058 */ addiu  $sp, $sp, -0x28
/* 105C */ sw     $s0, 0x14($sp)
/* 1060 */ or     $s0, $a1, $zero
/* 1064 */ sw     $ra, 0x1C($sp)
/* 1068 */ sw     $gp, 0x18($sp)
/* 106C */ sw     $a2, 0x30($sp)
/* 1070 */ or     $a3, $a0, $zero
/* 1074 */ lw     $t9, GOT_mathRnd($gp)
/* 1078 */ lw     $v1, 0x4C($a3)
/* 107C */ sw     $a3, 0x28($sp)
/* 1080 */ addiu  $a0, $zero, -0x5DC
/* 1084 */ addiu  $a1, $zero, 0x5DC
/* 1088 */ jalr   $t9
/* 108C */ sw     $v1, 0x24($sp)
/* 1090 */ lw     $a3, 0x28($sp)
/* 1094 */ lw     $gp, 0x18($sp)
/* 1098 */ addiu  $a0, $zero, -0x5DC
/* 109C */ sh     $v0, 0x4($a3)
/* 10A0 */ lw     $t9, GOT_mathRnd($gp)
/* 10A4 */ addiu  $a1, $zero, 0x5DC
/* 10A8 */ jalr   $t9
/* 10AC */ nop
/* 10B0 */ lw     $a3, 0x28($sp)
/* 10B4 */ lw     $v1, 0x24($sp)
/* 10B8 */ lw     $gp, 0x18($sp)
/* 10BC */ lh     $t7, 0x6($a3)
/* 10C0 */ addiu  $t6, $zero, 0xFF
/* 10C4 */ sh     $v0, 0x2($a3)
/* 10C8 */ andi   $t8, $t7, 0xBFFF
/* 10CC */ sb     $t6, 0x36($a3)
/* 10D0 */ sh     $t8, 0x6($a3)
/* 10D4 */ lwc1   $f4, 0x8($v1)
/* 10D8 */ lui    $at, 0x4307
/* 10DC */ swc1   $f4, 0xC($a3)
/* 10E0 */ lwc1   $f6, 0xC($v1)
/* 10E4 */ swc1   $f6, 0x10($a3)
/* 10E8 */ lwc1   $f8, 0x10($v1)
/* 10EC */ swc1   $f8, 0x14($a3)
/* 10F0 */ lw     $t9, 0x30($sp)
/* 10F4 */ beqz   $t9, .L1124
/* 10F8 */ nop
/* 10FC */ mtc1   $at, $f2
/* 1100 */ lw     $at, GOT_ro($gp)
/* 1104 */ lwc1   $f10, %lo(ro_20)($at)
/* 1108 */ swc1   $f10, 0x8($a3)
/* 110C */ lwc1   $f0, 0xC($s0)
/* 1110 */ swc1   $f2, 0x8($s0)
/* 1114 */ swc1   $f2, 0x0($s0)
/* 1118 */ div.s  $f16, $f0, $f2
/* 111C */ swc1   $f0, 0x4($s0)
/* 1120 */ swc1   $f16, 0x10($s0)
.L1124:
/* 1124 */ lw     $t9, GOT_objInitHitState($gp)
/* 1128 */ or     $a0, $a3, $zero
/* 112C */ jalr   $t9
/* 1130 */ nop
/* 1134 */ lw     $gp, 0x18($sp)
/* 1138 */ lw     $ra, 0x1C($sp)
/* 113C */ lw     $s0, 0x14($sp)
/* 1140 */ addiu  $sp, $sp, 0x28
/* 1144 */ jr     $ra
/* 1148 */ nop

# Player more than 80 units away.
glabel SHrocketmushroo_isPlayerFar
/* 114C */ lui    $gp, 0x0
/* 1150 */ ori    $gp, $gp, 0x0
/* 1154 */ nop
/* 1158 */ addiu  $sp, $sp, -0x20
/* 115C */ sw     $ra, 0x1C($sp)
/* 1160 */ sw     $gp, 0x18($sp)
/* 1164 */ sw     $a0, 0x20($sp)
/* 1168 */ lw     $t9, GOT_objGetPlayer($gp)
/* 116C */ jalr   $t9
/* 1170 */ nop
/* 1174 */ lw     $gp, 0x18($sp)
/* 1178 */ lw     $a0, 0x20($sp)
/* 117C */ addiu  $a1, $v0, 0x18
/* 1180 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 1184 */ addiu  $a0, $a0, 0x18
/* 1188 */ jalr   $t9
/* 118C */ nop
/* 1190 */ lui    $at, 0x45C8
/* 1194 */ mtc1   $at, $f4
/* 1198 */ lw     $gp, 0x18($sp)
/* 119C */ or     $v0, $zero, $zero
/* 11A0 */ c.lt.s $f4, $f0
/* 11A4 */ lw     $ra, 0x1C($sp)
/* 11A8 */ bc1f   .L11B4
/* 11AC */ nop
/* 11B0 */ addiu  $v0, $zero, 0x1
.L11B4:
/* 11B4 */ jr     $ra
/* 11B8 */ addiu  $sp, $sp, 0x20
/* 11BC */ nop

dll_rodata
jtbl_0:
    .gpword .L1D0
    .gpword .L150
    .gpword .L170
    .gpword .L190
    .gpword .L1B0
ro_14:
    .word 0x44018000  # 518f
ro_18:
    .word 0x3F8CCCCD  # 1.1f
ro_1C:
    .word 0x3727C5AC  # 1e-05f
ro_20:
    .word 0x3727C5AC  # 1e-05f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x0B000000
    .word 0x00000000
    .word 0x00000000
    .word 0x04000000
    .word 0x00000000
    .word 0x00000000
    .word 0x08000000
    .word 0x00020000
    .word 0x3C23D70A  # 0.01f
    .word 0x0B000000
    .word 0x00010000
    .word 0x3C03126F  # 0.008f
    .word 0x18000000
    .word 0x00000000
