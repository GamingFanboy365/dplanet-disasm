# DLL 597 (id 0x8184): carryable_old (falls to the ground, picked up with A; knows id 0x146 (WL_Column_Top); no object definition uses this DLL)
# text 0x4A0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   carryable_old_ctor
dll_dtor   carryable_old_dtor
dll_export carryable_old_setup  # 0
dll_export carryable_old_control  # 1
dll_export carryable_old_update  # 2
dll_export carryable_old_print  # 3
dll_export carryable_old_free  # 4
dll_export carryable_old_getModelFlags  # 5
dll_export carryable_old_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import objHitsOn, 0x14
got_import D_8008C958, 0x18
got_import hitTrackGetHeights, 0x1C
got_import mapSaveObjectPosition, 0x20
got_import objHitsOff, 0x24
got_import joyGetPressed, 0x28
got_import joyMaskButtons, 0x2C
got_import objSendMessage, 0x30
got_import objDrawModel, 0x34
dll_gp_relocs
    .word carryable_old_control
    .word carryable_old_print
    .word carryable_old_checkPickup
dll_data_relocs
dll_got_end

dll_text

glabel carryable_old_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel carryable_old_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel carryable_old_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x18($a1)
/* 0020 */ addiu  $t8, $zero, -0x8000
/* 0024 */ sh     $t8, 0x2($a0)
/* 0028 */ sll    $t7, $t6, 8
/* 002C */ sh     $t7, 0x0($a0)
/* 0030 */ jr     $ra
/* 0034 */ nop

# export 1
glabel carryable_old_control
/* 0038 */ lui    $gp, 0x0
/* 003C */ ori    $gp, $gp, 0x0
/* 0040 */ nop
/* 0044 */ addiu  $sp, $sp, -0x68
/* 0048 */ sw     $s0, 0x28($sp)
/* 004C */ or     $s0, $a0, $zero
/* 0050 */ sw     $ra, 0x34($sp)
/* 0054 */ sw     $gp, 0x30($sp)
/* 0058 */ sw     $s1, 0x2C($sp)
/* 005C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0060 */ lw     $s1, 0xB8($s0)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lb     $t6, 0x5($s1)
/* 0070 */ lw     $gp, 0x30($sp)
/* 0074 */ or     $a1, $v0, $zero
/* 0078 */ bnez   $t6, .L234
/* 007C */ nop
/* 0080 */ lw     $t9, GOT_text($gp)
/* 0084 */ or     $a0, $s0, $zero
/* 0088 */ or     $a2, $s1, $zero
/* 008C */ addiu  $t9, $t9, %lo(carryable_old_checkPickup)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $gp, 0x30($sp)
/* 009C */ sb     $v0, 0x5($s1)
/* 00A0 */ lb     $t7, 0x5($s1)
/* 00A4 */ addiu  $t8, $zero, 0x1
/* 00A8 */ beql   $t7, $zero, .LB8
/* 00AC */ lw     $t9, 0xE0($s0)
/* 00B0 */ sb     $t8, 0x6($s1)
/* 00B4 */ lw     $t9, 0xE0($s0)
.LB8:
/* 00B8 */ bnel   $t9, $zero, .L304
/* 00BC */ lw     $ra, 0x34($sp)
/* 00C0 */ lw     $t9, GOT_objHitsOn($gp)
/* 00C4 */ or     $a0, $s0, $zero
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x30($sp)
/* 00D4 */ lbu    $t0, 0xAF($s0)
/* 00D8 */ lwc1   $f10, 0x28($s0)
/* 00DC */ lw     $v0, GOT_D_8008C958($gp)
/* 00E0 */ lw     $at, GOT_ro($gp)
/* 00E4 */ andi   $t1, $t0, 0xFFF7
/* 00E8 */ sb     $t1, 0xAF($s0)
/* 00EC */ lwc1   $f6, 0x0($v0)
/* 00F0 */ lwc1   $f4, %lo(ro_0)($at)
/* 00F4 */ lw     $a1, 0xC($s0)
/* 00F8 */ lw     $a3, 0x14($s0)
/* 00FC */ mul.s  $f8, $f4, $f6
/* 0100 */ addiu  $t2, $sp, 0x50
/* 0104 */ addiu  $t3, $zero, 0x1
/* 0108 */ or     $a0, $s0, $zero
/* 010C */ sub.s  $f16, $f10, $f8
/* 0110 */ lwc1   $f10, 0x10($s0)
/* 0114 */ swc1   $f16, 0x28($s0)
/* 0118 */ lwc1   $f18, 0x28($s0)
/* 011C */ lwc1   $f4, 0x0($v0)
/* 0120 */ mul.s  $f6, $f18, $f4
/* 0124 */ add.s  $f8, $f10, $f6
/* 0128 */ swc1   $f8, 0x10($s0)
/* 012C */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0130 */ lw     $a2, 0x10($s0)
/* 0134 */ sw     $t3, 0x18($sp)
/* 0138 */ sw     $zero, 0x14($sp)
/* 013C */ jalr   $t9
/* 0140 */ sw     $t2, 0x10($sp)
/* 0144 */ lw     $gp, 0x30($sp)
/* 0148 */ or     $a0, $v0, $zero
/* 014C */ blez   $v0, .L1D4
/* 0150 */ or     $a2, $zero, $zero
/* 0154 */ lui    $at, 0x4220
/* 0158 */ mtc1   $at, $f12
/* 015C */ mtc1   $zero, $f14
/* 0160 */ or     $v0, $zero, $zero
/* 0164 */ sll    $a1, $a0, 2
/* 0168 */ addiu  $a3, $zero, 0xE
/* 016C */ lw     $t4, 0x50($sp)
.L170:
/* 0170 */ addu   $t5, $t4, $v0
/* 0174 */ lw     $v1, 0x0($t5)
/* 0178 */ lb     $t6, 0x14($v1)
/* 017C */ beql   $a3, $t6, .L1C8
/* 0180 */ addiu  $v0, $v0, 0x4
/* 0184 */ lwc1   $f2, 0x10($s0)
/* 0188 */ lwc1   $f0, 0x0($v1)
/* 018C */ c.lt.s $f2, $f0
/* 0190 */ nop
/* 0194 */ bc1fl  .L1C8
/* 0198 */ addiu  $v0, $v0, 0x4
/* 019C */ sub.s  $f16, $f0, $f12
/* 01A0 */ c.lt.s $f16, $f2
/* 01A4 */ nop
/* 01A8 */ bc1tl  .L1BC
/* 01AC */ lw     $a2, 0x10($v1)
/* 01B0 */ bnel   $v0, $zero, .L1C8
/* 01B4 */ addiu  $v0, $v0, 0x4
/* 01B8 */ lw     $a2, 0x10($v1)
.L1BC:
/* 01BC */ swc1   $f0, 0x10($s0)
/* 01C0 */ swc1   $f14, 0x28($s0)
/* 01C4 */ addiu  $v0, $v0, 0x4
.L1C8:
/* 01C8 */ slt    $at, $v0, $a1
/* 01CC */ bnel   $at, $zero, .L170
/* 01D0 */ lw     $t4, 0x50($sp)
.L1D4:
/* 01D4 */ beqz   $a2, .L200
/* 01D8 */ lui    $at, 0x4120
/* 01DC */ lw     $v0, 0x58($a2)
/* 01E0 */ lb     $t7, 0x10F($v0)
/* 01E4 */ sll    $t8, $t7, 2
/* 01E8 */ addu   $t9, $v0, $t8
/* 01EC */ sw     $s0, 0x100($t9)
/* 01F0 */ lw     $v0, 0x58($a2)
/* 01F4 */ lb     $t0, 0x10F($v0)
/* 01F8 */ addiu  $t1, $t0, 0x1
/* 01FC */ sb     $t1, 0x10F($v0)
.L200:
/* 0200 */ lwc1   $f18, 0x10($s0)
/* 0204 */ mtc1   $at, $f4
/* 0208 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 020C */ lwc1   $f6, 0x14($s0)
/* 0210 */ add.s  $f10, $f18, $f4
/* 0214 */ lw     $a0, 0x4C($s0)
/* 0218 */ lb     $a1, 0xAC($s0)
/* 021C */ lw     $a2, 0xC($s0)
/* 0220 */ mfc1   $a3, $f10
/* 0224 */ jalr   $t9
/* 0228 */ swc1   $f6, 0x10($sp)
/* 022C */ b      .L300
/* 0230 */ lw     $gp, 0x30($sp)
.L234:
/* 0234 */ lw     $t9, GOT_objHitsOff($gp)
/* 0238 */ or     $a0, $s0, $zero
/* 023C */ sw     $a1, 0x64($sp)
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ lbu    $t2, 0xAF($s0)
/* 024C */ lw     $gp, 0x30($sp)
/* 0250 */ or     $a0, $zero, $zero
/* 0254 */ ori    $t3, $t2, 0x8
/* 0258 */ sb     $t3, 0xAF($s0)
/* 025C */ lw     $t9, GOT_joyGetPressed($gp)
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ andi   $t4, $v0, 0x8000
/* 026C */ beqz   $t4, .L290
/* 0270 */ lw     $gp, 0x30($sp)
/* 0274 */ sb     $zero, 0x6($s1)
/* 0278 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 027C */ or     $a0, $zero, $zero
/* 0280 */ ori    $a1, $zero, 0x8000
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x30($sp)
.L290:
/* 0290 */ lw     $t5, 0xE0($s0)
/* 0294 */ addiu  $at, $zero, 0x1
/* 0298 */ addiu  $t6, $zero, 0x2
/* 029C */ bne    $t5, $at, .L2A8
/* 02A0 */ lui    $a1, 0x10
/* 02A4 */ sb     $t6, 0x5($s1)
.L2A8:
/* 02A8 */ lb     $t7, 0x5($s1)
/* 02AC */ addiu  $at, $zero, 0x2
/* 02B0 */ ori    $a1, $a1, 0x8
/* 02B4 */ bne    $t7, $at, .L2D0
/* 02B8 */ or     $a2, $s0, $zero
/* 02BC */ lw     $t8, 0xE0($s0)
/* 02C0 */ bnel   $t8, $zero, .L2D4
/* 02C4 */ lb     $t9, 0x6($s1)
/* 02C8 */ sb     $zero, 0x5($s1)
/* 02CC */ sb     $zero, 0x6($s1)
.L2D0:
/* 02D0 */ lb     $t9, 0x6($s1)
.L2D4:
/* 02D4 */ lw     $a0, 0x64($sp)
/* 02D8 */ beql   $t9, $zero, .L304
/* 02DC */ lw     $ra, 0x34($sp)
/* 02E0 */ lh     $t0, 0x2($s1)
/* 02E4 */ lh     $t2, 0x0($s1)
/* 02E8 */ lw     $t9, GOT_objSendMessage($gp)
/* 02EC */ sll    $t1, $t0, 16
/* 02F0 */ andi   $t3, $t2, 0xFFFF
/* 02F4 */ jalr   $t9
/* 02F8 */ or     $a3, $t1, $t3
/* 02FC */ lw     $gp, 0x30($sp)
.L300:
/* 0300 */ lw     $ra, 0x34($sp)
.L304:
/* 0304 */ lw     $s0, 0x28($sp)
/* 0308 */ lw     $s1, 0x2C($sp)
/* 030C */ jr     $ra
/* 0310 */ addiu  $sp, $sp, 0x68

# export 2
glabel carryable_old_update
/* 0314 */ sw     $a0, 0x0($sp)
/* 0318 */ jr     $ra
/* 031C */ nop

# export 3
glabel carryable_old_print
/* 0320 */ lui    $gp, 0x0
/* 0324 */ ori    $gp, $gp, 0x0
/* 0328 */ nop
/* 032C */ addiu  $sp, $sp, -0x28
/* 0330 */ sw     $ra, 0x24($sp)
/* 0334 */ sw     $gp, 0x20($sp)
/* 0338 */ lw     $t6, 0xE0($a0)
/* 033C */ lb     $t7, 0x3F($sp)
/* 0340 */ addiu  $at, $zero, -0x1
/* 0344 */ beqz   $t6, .L35C
/* 0348 */ lb     $t8, 0x3F($sp)
/* 034C */ beql   $t7, $at, .L368
/* 0350 */ lw     $t9, 0x50($a0)
/* 0354 */ b      .L3D4
/* 0358 */ lw     $ra, 0x24($sp)
.L35C:
/* 035C */ beql   $t8, $zero, .L3D4
/* 0360 */ lw     $ra, 0x24($sp)
/* 0364 */ lw     $t9, 0x50($a0)
.L368:
/* 0368 */ addiu  $at, $zero, 0x2
/* 036C */ lh     $t0, 0x48($t9)
/* 0370 */ bne    $t0, $at, .L3B0
/* 0374 */ nop
/* 0378 */ lh     $t1, 0xB4($a0)
/* 037C */ addiu  $at, $zero, -0x1
/* 0380 */ bnel   $t1, $at, .L3A4
/* 0384 */ lw     $v0, 0x64($a0)
/* 0388 */ lw     $v0, 0x64($a0)
/* 038C */ addiu  $at, $zero, -0x1001
/* 0390 */ lw     $t2, 0x30($v0)
/* 0394 */ and    $t3, $t2, $at
/* 0398 */ b      .L3B0
/* 039C */ sw     $t3, 0x30($v0)
/* 03A0 */ lw     $v0, 0x64($a0)
.L3A4:
/* 03A4 */ lw     $t4, 0x30($v0)
/* 03A8 */ ori    $t5, $t4, 0x1000
/* 03AC */ sw     $t5, 0x30($v0)
.L3B0:
/* 03B0 */ lw     $t9, GOT_objDrawModel($gp)
/* 03B4 */ lw     $t6, 0x38($sp)
/* 03B8 */ lui    $at, 0x3F80
/* 03BC */ mtc1   $at, $f18
/* 03C0 */ sw     $t6, 0x10($sp)
/* 03C4 */ jalr   $t9
/* 03C8 */ swc1   $f18, 0x14($sp)
/* 03CC */ lw     $gp, 0x20($sp)
/* 03D0 */ lw     $ra, 0x24($sp)
.L3D4:
/* 03D4 */ addiu  $sp, $sp, 0x28
/* 03D8 */ jr     $ra
/* 03DC */ nop

# export 4
glabel carryable_old_free
/* 03E0 */ sw     $a0, 0x0($sp)
/* 03E4 */ sw     $a1, 0x4($sp)
/* 03E8 */ jr     $ra
/* 03EC */ nop

# export 5
glabel carryable_old_getModelFlags
/* 03F0 */ lh     $t6, 0x46($a0)
/* 03F4 */ addiu  $at, $zero, 0x146
/* 03F8 */ or     $v0, $zero, $zero
/* 03FC */ bne    $t6, $at, .L40C
/* 0400 */ nop
/* 0404 */ jr     $ra
/* 0408 */ addiu  $v0, $zero, 0x2
.L40C:
/* 040C */ jr     $ra
/* 0410 */ nop

# export 6
glabel carryable_old_getStateSize
/* 0414 */ sw     $a0, 0x0($sp)
/* 0418 */ sw     $a1, 0x4($sp)
/* 041C */ addiu  $v0, $zero, 0x8
/* 0420 */ jr     $ra
/* 0424 */ nop

# A pressed at it and not carried: sets the carry values 0 and 0x28 and returns 1
glabel carryable_old_checkPickup
/* 0428 */ lui    $gp, 0x0
/* 042C */ ori    $gp, $gp, 0x0
/* 0430 */ nop
/* 0434 */ addiu  $sp, $sp, -0x20
/* 0438 */ sw     $ra, 0x1C($sp)
/* 043C */ sw     $gp, 0x18($sp)
/* 0440 */ sw     $a1, 0x24($sp)
/* 0444 */ lbu    $t6, 0xAF($a0)
/* 0448 */ or     $v1, $zero, $zero
/* 044C */ andi   $t7, $t6, 0x1
/* 0450 */ beql   $t7, $zero, .L490
/* 0454 */ or     $v0, $v1, $zero
/* 0458 */ lw     $t8, 0xE0($a0)
/* 045C */ bnel   $t8, $zero, .L490
/* 0460 */ or     $v0, $v1, $zero
/* 0464 */ addiu  $t9, $zero, 0x28
/* 0468 */ sh     $zero, 0x0($a2)
/* 046C */ sh     $t9, 0x2($a2)
/* 0470 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0474 */ or     $a0, $zero, $zero
/* 0478 */ ori    $a1, $zero, 0x8000
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x18($sp)
/* 0488 */ addiu  $v1, $zero, 0x1
/* 048C */ or     $v0, $v1, $zero
.L490:
/* 0490 */ lw     $ra, 0x1C($sp)
/* 0494 */ addiu  $sp, $sp, 0x20
/* 0498 */ jr     $ra
/* 049C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
