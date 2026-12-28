# DLL 353 (id 0x8090): HitAnimator (objects: HitAnimator)
# text 0x4A0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   HitAnimator_ctor
dll_dtor   HitAnimator_dtor
dll_export HitAnimator_setup  # 0
dll_export HitAnimator_control  # 1
dll_export HitAnimator_update  # 2
dll_export HitAnimator_print  # 3
dll_export HitAnimator_free  # 4
dll_export HitAnimator_getModelFlags  # 5
dll_export HitAnimator_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import trackFindBlock, 0x14
got_import trackGetBlockByIndex, 0x18
got_import hitLinesArePending, 0x1C
got_import hitLinesEnable, 0x20
got_import objDrawModel, 0x24
dll_gp_relocs
    .word HitAnimator_setup
    .word HitAnimator_control
    .word HitAnimator_print
dll_data_relocs
dll_got_end

dll_text

glabel HitAnimator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel HitAnimator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel HitAnimator_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ or     $s1, $a1, $zero
/* 0034 */ or     $s2, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s0, 0x14($sp)
/* 0044 */ sw     $a2, 0x30($sp)
/* 0048 */ lw     $s0, 0xB8($s2)
/* 004C */ lbu    $t6, 0x1C($s1)
/* 0050 */ sb     $zero, 0x1($s0)
/* 0054 */ andi   $t7, $t6, 0x1
/* 0058 */ sb     $t7, 0x0($s0)
/* 005C */ lw     $t9, GOT_bitTableGet($gp)
/* 0060 */ lh     $a0, 0x18($s1)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ beqz   $v0, .L9C
/* 0070 */ lw     $gp, 0x20($sp)
/* 0074 */ lb     $t8, 0x0($s0)
/* 0078 */ addiu  $at, $zero, 0x1
/* 007C */ xori   $t9, $t8, 0x1
/* 0080 */ sb     $t9, 0x0($s0)
/* 0084 */ lbu    $t0, 0x1A($s1)
/* 0088 */ bne    $t0, $at, .L9C
/* 008C */ nop
/* 0090 */ lbu    $t1, 0x1($s0)
/* 0094 */ ori    $t2, $t1, 0x1
/* 0098 */ sb     $t2, 0x1($s0)
.L9C:
/* 009C */ lw     $t9, GOT_trackFindBlock($gp)
/* 00A0 */ lwc1   $f12, 0xC($s2)
/* 00A4 */ lwc1   $f14, 0x10($s2)
/* 00A8 */ jalr   $t9
/* 00AC */ lw     $a2, 0x14($s2)
/* 00B0 */ lw     $gp, 0x20($sp)
/* 00B4 */ or     $a0, $v0, $zero
/* 00B8 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $gp, 0x20($sp)
/* 00C8 */ beqz   $v0, .L108
/* 00CC */ or     $a0, $v0, $zero
/* 00D0 */ lbu    $t3, 0x1C($s1)
/* 00D4 */ andi   $t4, $t3, 0x4
/* 00D8 */ beql   $t4, $zero, .L10C
/* 00DC */ lbu    $t6, 0x1($s0)
/* 00E0 */ lbu    $t5, 0x1B($s1)
/* 00E4 */ beql   $t5, $zero, .L10C
/* 00E8 */ lbu    $t6, 0x1($s0)
/* 00EC */ lw     $t9, GOT_text($gp)
/* 00F0 */ or     $a1, $s2, $zero
/* 00F4 */ or     $a2, $s0, $zero
/* 00F8 */ addiu  $t9, $t9, %lo(HitAnimator_apply)
/* 00FC */ jalr   $t9
/* 0100 */ or     $a3, $s1, $zero
/* 0104 */ lw     $gp, 0x20($sp)
.L108:
/* 0108 */ lbu    $t6, 0x1($s0)
.L10C:
/* 010C */ ori    $t7, $t6, 0x2
/* 0110 */ sb     $t7, 0x1($s0)
/* 0114 */ lbu    $t8, 0x1C($s1)
/* 0118 */ ori    $t1, $t7, 0x4
/* 011C */ andi   $t9, $t8, 0x4
/* 0120 */ beqz   $t9, .L12C
/* 0124 */ nop
/* 0128 */ sb     $t1, 0x1($s0)
.L12C:
/* 012C */ lw     $t9, GOT_bitTableGet($gp)
/* 0130 */ lh     $a0, 0x18($s1)
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x20($sp)
/* 0140 */ sb     $v0, 0x3($s0)
/* 0144 */ sb     $v0, 0x2($s0)
/* 0148 */ lw     $ra, 0x24($sp)
/* 014C */ lw     $s0, 0x14($sp)
/* 0150 */ lw     $s1, 0x18($sp)
/* 0154 */ lw     $s2, 0x1C($sp)
/* 0158 */ jr     $ra
/* 015C */ addiu  $sp, $sp, 0x28

# export 1
glabel HitAnimator_control
/* 0160 */ lui    $gp, 0x0
/* 0164 */ ori    $gp, $gp, 0x0
/* 0168 */ nop
/* 016C */ addiu  $sp, $sp, -0x38
/* 0170 */ sw     $s2, 0x1C($sp)
/* 0174 */ or     $s2, $a0, $zero
/* 0178 */ sw     $ra, 0x24($sp)
/* 017C */ sw     $gp, 0x20($sp)
/* 0180 */ sw     $s1, 0x18($sp)
/* 0184 */ sw     $s0, 0x14($sp)
/* 0188 */ lw     $t9, GOT_trackFindBlock($gp)
/* 018C */ lw     $s1, 0x4C($s2)
/* 0190 */ lw     $s0, 0xB8($s2)
/* 0194 */ lwc1   $f12, 0xC($s2)
/* 0198 */ lwc1   $f14, 0x10($s2)
/* 019C */ jalr   $t9
/* 01A0 */ lw     $a2, 0x14($s2)
/* 01A4 */ lw     $gp, 0x20($sp)
/* 01A8 */ or     $a0, $v0, $zero
/* 01AC */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x20($sp)
/* 01BC */ bnez   $v0, .L1E0
/* 01C0 */ sw     $v0, 0x2C($sp)
/* 01C4 */ lbu    $t6, 0x1($s0)
/* 01C8 */ andi   $t7, $t6, 0xFFFE
/* 01CC */ andi   $t8, $t7, 0xFF
/* 01D0 */ sb     $t7, 0x1($s0)
/* 01D4 */ ori    $t9, $t8, 0x4
/* 01D8 */ b      .L33C
/* 01DC */ sb     $t9, 0x1($s0)
.L1E0:
/* 01E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01E4 */ lh     $a0, 0x18($s1)
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lbu    $t1, 0x3($s0)
/* 01F4 */ lw     $gp, 0x20($sp)
/* 01F8 */ andi   $t0, $v0, 0xFF
/* 01FC */ beq    $t0, $t1, .L264
/* 0200 */ sb     $v0, 0x2($s0)
/* 0204 */ lb     $t2, 0x0($s0)
/* 0208 */ addiu  $at, $zero, 0x1
/* 020C */ xori   $t3, $t2, 0x1
/* 0210 */ sb     $t3, 0x0($s0)
/* 0214 */ lbu    $t4, 0x1A($s1)
/* 0218 */ bnel   $t4, $at, .L230
/* 021C */ lbu    $v0, 0x1C($s1)
/* 0220 */ lbu    $t5, 0x1($s0)
/* 0224 */ ori    $t6, $t5, 0x1
/* 0228 */ sb     $t6, 0x1($s0)
/* 022C */ lbu    $v0, 0x1C($s1)
.L230:
/* 0230 */ andi   $t7, $v0, 0x8
/* 0234 */ beql   $t7, $zero, .L250
/* 0238 */ andi   $t0, $v0, 0x4
/* 023C */ lbu    $t8, 0x1($s0)
/* 0240 */ ori    $t9, $t8, 0x2
/* 0244 */ sb     $t9, 0x1($s0)
/* 0248 */ lbu    $v0, 0x1C($s1)
/* 024C */ andi   $t0, $v0, 0x4
.L250:
/* 0250 */ beql   $t0, $zero, .L268
/* 0254 */ lbu    $t3, 0x2($s0)
/* 0258 */ lbu    $t1, 0x1($s0)
/* 025C */ ori    $t2, $t1, 0x4
/* 0260 */ sb     $t2, 0x1($s0)
.L264:
/* 0264 */ lbu    $t3, 0x2($s0)
.L268:
/* 0268 */ sb     $t3, 0x3($s0)
/* 026C */ lbu    $t4, 0x1C($s1)
/* 0270 */ andi   $t5, $t4, 0x8
/* 0274 */ beql   $t5, $zero, .L2E8
/* 0278 */ lbu    $t2, 0x1C($s1)
/* 027C */ lw     $t9, GOT_hitLinesArePending($gp)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ beqz   $v0, .L29C
/* 028C */ lw     $gp, 0x20($sp)
/* 0290 */ lbu    $t6, 0x1($s0)
/* 0294 */ ori    $t7, $t6, 0x2
/* 0298 */ sb     $t7, 0x1($s0)
.L29C:
/* 029C */ lbu    $t8, 0x1($s0)
/* 02A0 */ andi   $t9, $t8, 0x2
/* 02A4 */ beql   $t9, $zero, .L2E8
/* 02A8 */ lbu    $t2, 0x1C($s1)
/* 02AC */ lw     $t9, GOT_hitLinesArePending($gp)
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ bnez   $v0, .L2E4
/* 02BC */ lw     $gp, 0x20($sp)
/* 02C0 */ lw     $t9, GOT_hitLinesEnable($gp)
/* 02C4 */ lbu    $a0, 0x1D($s1)
/* 02C8 */ lw     $a1, 0x30($s2)
/* 02CC */ jalr   $t9
/* 02D0 */ lb     $a2, 0x0($s0)
/* 02D4 */ lbu    $t0, 0x1($s0)
/* 02D8 */ lw     $gp, 0x20($sp)
/* 02DC */ andi   $t1, $t0, 0xFFFD
/* 02E0 */ sb     $t1, 0x1($s0)
.L2E4:
/* 02E4 */ lbu    $t2, 0x1C($s1)
.L2E8:
/* 02E8 */ andi   $t3, $t2, 0x4
/* 02EC */ beql   $t3, $zero, .L340
/* 02F0 */ lw     $ra, 0x24($sp)
/* 02F4 */ lbu    $t4, 0x1B($s1)
/* 02F8 */ beql   $t4, $zero, .L340
/* 02FC */ lw     $ra, 0x24($sp)
/* 0300 */ lbu    $t5, 0x1($s0)
/* 0304 */ lw     $a0, 0x2C($sp)
/* 0308 */ andi   $t6, $t5, 0x4
/* 030C */ beql   $t6, $zero, .L340
/* 0310 */ lw     $ra, 0x24($sp)
/* 0314 */ lw     $t9, GOT_text($gp)
/* 0318 */ or     $a1, $s2, $zero
/* 031C */ or     $a2, $s0, $zero
/* 0320 */ addiu  $t9, $t9, %lo(HitAnimator_apply)
/* 0324 */ jalr   $t9
/* 0328 */ or     $a3, $s1, $zero
/* 032C */ lbu    $t7, 0x1($s0)
/* 0330 */ lw     $gp, 0x20($sp)
/* 0334 */ andi   $t8, $t7, 0xFFFB
/* 0338 */ sb     $t8, 0x1($s0)
.L33C:
/* 033C */ lw     $ra, 0x24($sp)
.L340:
/* 0340 */ lw     $s0, 0x14($sp)
/* 0344 */ lw     $s1, 0x18($sp)
/* 0348 */ lw     $s2, 0x1C($sp)
/* 034C */ jr     $ra
/* 0350 */ addiu  $sp, $sp, 0x38

# export 2
glabel HitAnimator_update
/* 0354 */ sw     $a0, 0x0($sp)
/* 0358 */ jr     $ra
/* 035C */ nop

# export 3
glabel HitAnimator_print
/* 0360 */ lui    $gp, 0x0
/* 0364 */ ori    $gp, $gp, 0x0
/* 0368 */ nop
/* 036C */ addiu  $sp, $sp, -0x28
/* 0370 */ sw     $ra, 0x24($sp)
/* 0374 */ sw     $gp, 0x20($sp)
/* 0378 */ lb     $t6, 0x3F($sp)
/* 037C */ lw     $t7, 0x38($sp)
/* 0380 */ lui    $at, 0x3F80
/* 0384 */ beql   $t6, $zero, .L3A8
/* 0388 */ lw     $ra, 0x24($sp)
/* 038C */ lw     $t9, GOT_objDrawModel($gp)
/* 0390 */ mtc1   $at, $f18
/* 0394 */ sw     $t7, 0x10($sp)
/* 0398 */ jalr   $t9
/* 039C */ swc1   $f18, 0x14($sp)
/* 03A0 */ lw     $gp, 0x20($sp)
/* 03A4 */ lw     $ra, 0x24($sp)
.L3A8:
/* 03A8 */ addiu  $sp, $sp, 0x28
/* 03AC */ jr     $ra
/* 03B0 */ nop

# export 4
glabel HitAnimator_free
/* 03B4 */ sw     $a0, 0x0($sp)
/* 03B8 */ sw     $a1, 0x4($sp)
/* 03BC */ jr     $ra
/* 03C0 */ nop

# export 5
glabel HitAnimator_getModelFlags
/* 03C4 */ sw     $a0, 0x0($sp)
/* 03C8 */ or     $v0, $zero, $zero
/* 03CC */ jr     $ra
/* 03D0 */ nop

# export 6
glabel HitAnimator_getStateSize
/* 03D4 */ sw     $a0, 0x0($sp)
/* 03D8 */ sw     $a1, 0x4($sp)
/* 03DC */ addiu  $v0, $zero, 0x4
/* 03E0 */ jr     $ra
/* 03E4 */ nop

# turns the hits (and with flag 2 the drawing) of its shapes on or off
glabel HitAnimator_apply
/* 03E8 */ sw     $a1, 0x4($sp)
/* 03EC */ lh     $t6, 0x36($a0)
/* 03F0 */ lw     $v1, 0xC($a0)
/* 03F4 */ or     $v0, $zero, $zero
/* 03F8 */ blez   $t6, .L490
/* 03FC */ or     $a1, $v1, $zero
/* 0400 */ lui    $t0, 0xFFDF
/* 0404 */ ori    $t0, $t0, 0xFFFF
/* 0408 */ lui    $t1, 0x20
/* 040C */ addiu  $v1, $zero, -0x801
/* 0410 */ lbu    $t7, 0x1B($a3)
.L414:
/* 0414 */ lbu    $t8, 0x14($a1)
/* 0418 */ bnel   $t7, $t8, .L47C
/* 041C */ lh     $t6, 0x36($a0)
/* 0420 */ lb     $t9, 0x0($a2)
/* 0424 */ beql   $t9, $zero, .L458
/* 0428 */ lw     $t8, 0x0($a1)
/* 042C */ lw     $t2, 0x0($a1)
/* 0430 */ and    $t3, $t2, $v1
/* 0434 */ sw     $t3, 0x0($a1)
/* 0438 */ lbu    $t4, 0x1C($a3)
/* 043C */ and    $t7, $t3, $t0
/* 0440 */ andi   $t5, $t4, 0x2
/* 0444 */ beql   $t5, $zero, .L47C
/* 0448 */ lh     $t6, 0x36($a0)
/* 044C */ b      .L478
/* 0450 */ sw     $t7, 0x0($a1)
/* 0454 */ lw     $t8, 0x0($a1)
.L458:
/* 0458 */ ori    $t9, $t8, 0x800
/* 045C */ sw     $t9, 0x0($a1)
/* 0460 */ lbu    $t2, 0x1C($a3)
/* 0464 */ or     $t5, $t9, $t1
/* 0468 */ andi   $t3, $t2, 0x2
/* 046C */ beql   $t3, $zero, .L47C
/* 0470 */ lh     $t6, 0x36($a0)
/* 0474 */ sw     $t5, 0x0($a1)
.L478:
/* 0478 */ lh     $t6, 0x36($a0)
.L47C:
/* 047C */ addiu  $v0, $v0, 0x1
/* 0480 */ addiu  $a1, $a1, 0x18
/* 0484 */ slt    $at, $v0, $t6
/* 0488 */ bnel   $at, $zero, .L414
/* 048C */ lbu    $t7, 0x1B($a3)
.L490:
/* 0490 */ jr     $ra
/* 0494 */ nop
/* 0498 */ nop
/* 049C */ nop
