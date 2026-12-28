# DLL 716 (id 0x81FB): kyteFireFlys (objects: kyteFireFlys)
# text 0x610, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 11, 1, 0
dll_ctor   kyteFireFlys_ctor
dll_dtor   kyteFireFlys_dtor
dll_export kyteFireFlys_setup  # 0
dll_export kyteFireFlys_control  # 1
dll_export kyteFireFlys_update  # 2
dll_export kyteFireFlys_print  # 3
dll_export kyteFireFlys_free  # 4
dll_export kyteFireFlys_getModelFlags  # 5
dll_export kyteFireFlys_getStateSize  # 6
dll_export kyteFireFlys_kyteCommand  # 7
dll_export kyteFireFlys_emptyExport8  # 8
dll_export kyteFireFlys_kyteQuery  # 9
dll_export kyteFireFlys_getKyteTargetType  # 10
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import gDLL_walkgroups, 0x14
got_import objGetSidekick, 0x18
got_import objGetPlayer, 0x1C
got_import vec3fDistanceSquared, 0x20
got_import gDLL_hud, 0x24
got_import bitTableSet, 0x28
got_import objFreeObject, 0x2C
got_import objFreeObjectType, 0x30
got_import objNewPlacement, 0x34
got_import mathRnd, 0x38
got_import objSetupObject, 0x3C
dll_gp_relocs
    .word kyteFireFlys_setup
    .word kyteFireFlys_control
    .word kyteFireFlys_free
    .word kyteFireFlys_kyteCommand
    .word kyteFireFlys_createFirefly
dll_data_relocs
dll_got_end

dll_text

glabel kyteFireFlys_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel kyteFireFlys_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel kyteFireFlys_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s3, 0x20($sp)
/* 002C */ sw     $s2, 0x1C($sp)
/* 0030 */ or     $s2, $a1, $zero
/* 0034 */ or     $s3, $a0, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $s4, 0x24($sp)
/* 0044 */ sw     $s1, 0x18($sp)
/* 0048 */ sw     $s0, 0x14($sp)
/* 004C */ sw     $a2, 0x38($sp)
/* 0050 */ lbu    $v1, 0x1C($s2)
/* 0054 */ lw     $s4, 0xB8($s3)
/* 0058 */ or     $s0, $zero, $zero
/* 005C */ blez   $v1, .L9C
/* 0060 */ or     $s1, $s4, $zero
.L64:
/* 0064 */ lw     $t9, GOT_text($gp)
/* 0068 */ lbu    $a1, 0x18($s2)
/* 006C */ or     $a0, $s3, $zero
/* 0070 */ addiu  $t9, $t9, %lo(kyteFireFlys_createFirefly)
/* 0074 */ jalr   $t9
/* 0078 */ sra    $a2, $a1, 2
/* 007C */ lw     $gp, 0x28($sp)
/* 0080 */ sw     $v0, 0x0($s1)
/* 0084 */ lbu    $v1, 0x1C($s2)
/* 0088 */ addiu  $s0, $s0, 0x1
/* 008C */ addiu  $s1, $s1, 0x4
/* 0090 */ slt    $at, $s0, $v1
/* 0094 */ bnez   $at, .L64
/* 0098 */ nop
.L9C:
/* 009C */ sb     $v1, 0x34($s4)
/* 00A0 */ sb     $v1, 0x35($s4)
/* 00A4 */ sb     $zero, 0x36($s4)
/* 00A8 */ lw     $t9, GOT_objAddObjectType($gp)
/* 00AC */ or     $a0, $s3, $zero
/* 00B0 */ addiu  $a1, $zero, 0x30
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x28($sp)
/* 00C0 */ lw     $ra, 0x2C($sp)
/* 00C4 */ lw     $s0, 0x14($sp)
/* 00C8 */ lw     $s1, 0x18($sp)
/* 00CC */ lw     $s2, 0x1C($sp)
/* 00D0 */ lw     $s3, 0x20($sp)
/* 00D4 */ lw     $s4, 0x24($sp)
/* 00D8 */ jr     $ra
/* 00DC */ addiu  $sp, $sp, 0x30

# export 1
glabel kyteFireFlys_control
/* 00E0 */ lui    $gp, 0x0
/* 00E4 */ ori    $gp, $gp, 0x0
/* 00E8 */ nop
/* 00EC */ addiu  $sp, $sp, -0x30
/* 00F0 */ sw     $ra, 0x1C($sp)
/* 00F4 */ sw     $gp, 0x18($sp)
/* 00F8 */ lw     $v1, 0xB8($a0)
/* 00FC */ lw     $v0, 0x4C($a0)
/* 0100 */ lbu    $t6, 0x36($v1)
/* 0104 */ bnel   $t6, $zero, .L174
/* 0108 */ lbu    $t4, 0x34($v1)
/* 010C */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 0110 */ lhu    $a1, 0x1A($v0)
/* 0114 */ sw     $a0, 0x30($sp)
/* 0118 */ lw     $t7, 0x0($t7)
/* 011C */ sw     $v1, 0x2C($sp)
/* 0120 */ lw     $t8, 0x0($t7)
/* 0124 */ lw     $t9, 0x34($t8)  # gDLL_walkgroups[12]
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $v1, 0x2C($sp)
/* 0134 */ lw     $gp, 0x18($sp)
/* 0138 */ lw     $a0, 0x30($sp)
/* 013C */ beqz   $v0, .L25C
/* 0140 */ sw     $v0, 0x38($v1)
/* 0144 */ addiu  $t0, $zero, 0x1
/* 0148 */ sb     $t0, 0x36($v1)
/* 014C */ lwc1   $f4, 0x8($v0)
/* 0150 */ swc1   $f4, 0xC($a0)
/* 0154 */ lw     $t2, 0x38($v1)
/* 0158 */ lwc1   $f6, 0xC($t2)
/* 015C */ swc1   $f6, 0x10($a0)
/* 0160 */ lw     $t3, 0x38($v1)
/* 0164 */ lwc1   $f8, 0x10($t3)
/* 0168 */ b      .L25C
/* 016C */ swc1   $f8, 0x14($a0)
/* 0170 */ lbu    $t4, 0x34($v1)
.L174:
/* 0174 */ beql   $t4, $zero, .L260
/* 0178 */ lw     $ra, 0x1C($sp)
/* 017C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0180 */ sw     $v0, 0x28($sp)
/* 0184 */ sw     $v1, 0x2C($sp)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x18($sp)
/* 0194 */ beqz   $v0, .L25C
/* 0198 */ lw     $v1, 0x2C($sp)
/* 019C */ lw     $t9, GOT_objGetPlayer($gp)
/* 01A0 */ sw     $v1, 0x2C($sp)
/* 01A4 */ sw     $v0, 0x24($sp)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x18($sp)
/* 01B4 */ lw     $v1, 0x2C($sp)
/* 01B8 */ addiu  $a0, $v0, 0x18
/* 01BC */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 01C0 */ lw     $a1, 0x38($v1)
/* 01C4 */ jalr   $t9
/* 01C8 */ addiu  $a1, $a1, 0x8
/* 01CC */ lw     $t5, 0x28($sp)
/* 01D0 */ lw     $gp, 0x18($sp)
/* 01D4 */ lw     $a2, 0x24($sp)
/* 01D8 */ lbu    $v0, 0x18($t5)
/* 01DC */ multu  $v0, $v0
/* 01E0 */ mflo   $t6
/* 01E4 */ mtc1   $t6, $f10
/* 01E8 */ nop
/* 01EC */ cvt.s.w $f16, $f10
/* 01F0 */ c.le.s $f0, $f16
/* 01F4 */ nop
/* 01F8 */ bc1fl  .L260
/* 01FC */ lw     $ra, 0x1C($sp)
/* 0200 */ lw     $t7, 0x68($a2)
/* 0204 */ or     $a0, $a2, $zero
/* 0208 */ addiu  $a1, $zero, 0x1
/* 020C */ lw     $t8, 0x0($t7)
/* 0210 */ lw     $t9, 0x3C($t8)
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x18($sp)
/* 0220 */ addiu  $a0, $zero, 0x1
/* 0224 */ lw     $t0, GOT_gDLL_hud($gp)
/* 0228 */ lw     $t0, 0x0($t0)
/* 022C */ lw     $t1, 0x0($t0)
/* 0230 */ lw     $t9, 0x20($t1)  # gDLL_hud[7]
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ beqz   $v0, .L25C
/* 0240 */ lw     $gp, 0x18($sp)
/* 0244 */ lw     $t9, GOT_bitTableSet($gp)
/* 0248 */ lw     $t2, 0x28($sp)
/* 024C */ addiu  $a0, $zero, 0x46E
/* 0250 */ jalr   $t9
/* 0254 */ lhu    $a1, 0x1A($t2)
/* 0258 */ lw     $gp, 0x18($sp)
.L25C:
/* 025C */ lw     $ra, 0x1C($sp)
.L260:
/* 0260 */ addiu  $sp, $sp, 0x30
/* 0264 */ jr     $ra
/* 0268 */ nop

# export 2
glabel kyteFireFlys_update
/* 026C */ sw     $a0, 0x0($sp)
/* 0270 */ jr     $ra
/* 0274 */ nop

# export 3
glabel kyteFireFlys_print
/* 0278 */ sw     $a0, 0x0($sp)
/* 027C */ sw     $a1, 0x4($sp)
/* 0280 */ sw     $a2, 0x8($sp)
/* 0284 */ sw     $a3, 0xC($sp)
/* 0288 */ jr     $ra
/* 028C */ nop

# export 4
glabel kyteFireFlys_free
/* 0290 */ lui    $gp, 0x0
/* 0294 */ ori    $gp, $gp, 0x0
/* 0298 */ nop
/* 029C */ addiu  $sp, $sp, -0x28
/* 02A0 */ sw     $ra, 0x24($sp)
/* 02A4 */ sw     $gp, 0x20($sp)
/* 02A8 */ sw     $s2, 0x1C($sp)
/* 02AC */ sw     $s1, 0x18($sp)
/* 02B0 */ sw     $s0, 0x14($sp)
/* 02B4 */ sw     $a0, 0x28($sp)
/* 02B8 */ lw     $t6, 0x28($sp)
/* 02BC */ bnez   $a1, .L300
/* 02C0 */ lw     $s2, 0xB8($t6)
/* 02C4 */ lbu    $t7, 0x34($s2)
/* 02C8 */ or     $s0, $zero, $zero
/* 02CC */ or     $s1, $s2, $zero
/* 02D0 */ blez   $t7, .L300
/* 02D4 */ nop
.L2D8:
/* 02D8 */ lw     $t9, GOT_objFreeObject($gp)
/* 02DC */ lw     $a0, 0x0($s1)
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lbu    $t8, 0x34($s2)
/* 02EC */ addiu  $s0, $s0, 0x1
/* 02F0 */ addiu  $s1, $s1, 0x4
/* 02F4 */ slt    $at, $s0, $t8
/* 02F8 */ bnez   $at, .L2D8
/* 02FC */ lw     $gp, 0x20($sp)
.L300:
/* 0300 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0304 */ lw     $a0, 0x28($sp)
/* 0308 */ addiu  $a1, $zero, 0x30
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $gp, 0x20($sp)
/* 0318 */ lw     $ra, 0x24($sp)
/* 031C */ lw     $s0, 0x14($sp)
/* 0320 */ lw     $s1, 0x18($sp)
/* 0324 */ lw     $s2, 0x1C($sp)
/* 0328 */ jr     $ra
/* 032C */ addiu  $sp, $sp, 0x28

# export 5
glabel kyteFireFlys_getModelFlags
/* 0330 */ sw     $a0, 0x0($sp)
/* 0334 */ or     $v0, $zero, $zero
/* 0338 */ jr     $ra
/* 033C */ nop

# export 6
glabel kyteFireFlys_getStateSize
/* 0340 */ sw     $a0, 0x0($sp)
/* 0344 */ sw     $a1, 0x4($sp)
/* 0348 */ addiu  $v0, $zero, 0x3C
/* 034C */ jr     $ra
/* 0350 */ nop

# 2: Kyte takes one firefly and gets its value; 3: deletes the taken one
# export 7
glabel kyteFireFlys_kyteCommand
/* 0354 */ lui    $gp, 0x0
/* 0358 */ ori    $gp, $gp, 0x0
/* 035C */ nop
/* 0360 */ addiu  $sp, $sp, -0x48
/* 0364 */ sw     $ra, 0x1C($sp)
/* 0368 */ sw     $gp, 0x18($sp)
/* 036C */ sw     $a1, 0x4C($sp)
/* 0370 */ or     $a2, $a0, $zero
/* 0374 */ lw     $t6, 0x4C($a2)
/* 0378 */ lw     $t7, 0x4C($sp)
/* 037C */ addiu  $at, $zero, 0x2
/* 0380 */ sw     $t6, 0x44($sp)
/* 0384 */ lw     $v1, 0xB8($a2)
/* 0388 */ bne    $t7, $at, .L454
/* 038C */ or     $a3, $zero, $zero
/* 0390 */ lbu    $v0, 0x34($v1)
/* 0394 */ beql   $v0, $zero, .L458
/* 0398 */ lw     $t6, 0x4C($sp)
/* 039C */ lw     $t8, 0x38($v1)
/* 03A0 */ addiu  $at, $zero, -0x1
/* 03A4 */ addiu  $a1, $zero, 0x1
/* 03A8 */ lh     $a0, 0x32($t8)
/* 03AC */ beq    $a0, $at, .L3DC
/* 03B0 */ nop
/* 03B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 03B8 */ sw     $v1, 0x40($sp)
/* 03BC */ sw     $a2, 0x48($sp)
/* 03C0 */ jalr   $t9
/* 03C4 */ sw     $zero, 0x3C($sp)
/* 03C8 */ lw     $v1, 0x40($sp)
/* 03CC */ lw     $gp, 0x18($sp)
/* 03D0 */ lw     $a2, 0x48($sp)
/* 03D4 */ lw     $a3, 0x3C($sp)
/* 03D8 */ lbu    $v0, 0x34($v1)
.L3DC:
/* 03DC */ beql   $v0, $zero, .L458
/* 03E0 */ lw     $t6, 0x4C($sp)
/* 03E4 */ addiu  $t9, $v0, -0x1
/* 03E8 */ sb     $t9, 0x34($v1)
/* 03EC */ andi   $t0, $t9, 0xFF
/* 03F0 */ lwc1   $f4, 0xC($a2)
/* 03F4 */ sll    $t1, $t0, 2
/* 03F8 */ addu   $t2, $v1, $t1
/* 03FC */ lw     $a0, 0x0($t2)
/* 0400 */ swc1   $f4, 0x2C($sp)
/* 0404 */ lwc1   $f6, 0x10($a2)
/* 0408 */ lui    $at, 0x41C8
/* 040C */ mtc1   $at, $f16
/* 0410 */ swc1   $f6, 0x30($sp)
/* 0414 */ lwc1   $f10, 0x30($sp)
/* 0418 */ lwc1   $f8, 0x14($a2)
/* 041C */ sw     $v1, 0x40($sp)
/* 0420 */ add.s  $f18, $f10, $f16
/* 0424 */ swc1   $f8, 0x34($sp)
/* 0428 */ addiu  $a1, $sp, 0x2C
/* 042C */ swc1   $f18, 0x30($sp)
/* 0430 */ lw     $t3, 0x68($a0)
/* 0434 */ lw     $t4, 0x0($t3)
/* 0438 */ lw     $t9, 0x20($t4)
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $t5, 0x44($sp)
/* 0448 */ lw     $gp, 0x18($sp)
/* 044C */ lw     $v1, 0x40($sp)
/* 0450 */ lbu    $a3, 0x19($t5)
.L454:
/* 0454 */ lw     $t6, 0x4C($sp)
.L458:
/* 0458 */ addiu  $at, $zero, 0x3
/* 045C */ bnel   $t6, $at, .L48C
/* 0460 */ or     $v0, $a3, $zero
/* 0464 */ lbu    $t7, 0x34($v1)
/* 0468 */ lw     $t9, GOT_objFreeObject($gp)
/* 046C */ sll    $t8, $t7, 2
/* 0470 */ addu   $t0, $v1, $t8
/* 0474 */ lw     $a0, 0x0($t0)
/* 0478 */ jalr   $t9
/* 047C */ sw     $a3, 0x3C($sp)
/* 0480 */ lw     $gp, 0x18($sp)
/* 0484 */ lw     $a3, 0x3C($sp)
/* 0488 */ or     $v0, $a3, $zero
.L48C:
/* 048C */ lw     $ra, 0x1C($sp)
/* 0490 */ addiu  $sp, $sp, 0x48
/* 0494 */ jr     $ra
/* 0498 */ nop

# returns 0
# export 8
glabel kyteFireFlys_emptyExport8
/* 049C */ sw     $a0, 0x0($sp)
/* 04A0 */ sw     $a1, 0x4($sp)
/* 04A4 */ sw     $a2, 0x8($sp)
/* 04A8 */ or     $v0, $zero, $zero
/* 04AC */ jr     $ra
/* 04B0 */ nop

# always 0; perches answer questions of Kyte here
# export 9
glabel kyteFireFlys_kyteQuery
/* 04B4 */ sw     $a0, 0x0($sp)
/* 04B8 */ sw     $a1, 0x4($sp)
/* 04BC */ sw     $a2, 0x8($sp)
/* 04C0 */ or     $v0, $zero, $zero
/* 04C4 */ jr     $ra
/* 04C8 */ nop

# 8: mask by which Kyte finds targets
# export 10
glabel kyteFireFlys_getKyteTargetType
/* 04CC */ sw     $a0, 0x0($sp)
/* 04D0 */ addiu  $v0, $zero, 0x8
/* 04D4 */ jr     $ra
/* 04D8 */ nop

# creates object 0x259 at a random place in the range
glabel kyteFireFlys_createFirefly
/* 04DC */ lui    $gp, 0x0
/* 04E0 */ ori    $gp, $gp, 0x0
/* 04E4 */ nop
/* 04E8 */ addiu  $sp, $sp, -0x40
/* 04EC */ sw     $s1, 0x24($sp)
/* 04F0 */ or     $s1, $a2, $zero
/* 04F4 */ sw     $ra, 0x2C($sp)
/* 04F8 */ sw     $gp, 0x28($sp)
/* 04FC */ sw     $s0, 0x20($sp)
/* 0500 */ sw     $a0, 0x40($sp)
/* 0504 */ sw     $a1, 0x44($sp)
/* 0508 */ lw     $t6, 0x40($sp)
/* 050C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0510 */ addiu  $a0, $zero, 0x24
/* 0514 */ lw     $v1, 0x4C($t6)
/* 0518 */ addiu  $a1, $zero, 0x259
/* 051C */ jalr   $t9
/* 0520 */ sw     $v1, 0x3C($sp)
/* 0524 */ lw     $v1, 0x3C($sp)
/* 0528 */ lw     $gp, 0x28($sp)
/* 052C */ addiu  $t8, $zero, 0x2
/* 0530 */ lbu    $t7, 0x7($v1)
/* 0534 */ sb     $t8, 0x4($v0)
/* 0538 */ negu   $a0, $s1
/* 053C */ sb     $t7, 0x7($v0)
/* 0540 */ lbu    $t9, 0x5($v1)
/* 0544 */ or     $s0, $v0, $zero
/* 0548 */ or     $a1, $s1, $zero
/* 054C */ sb     $t9, 0x5($v0)
/* 0550 */ lw     $t9, GOT_mathRnd($gp)
/* 0554 */ sw     $a0, 0x34($sp)
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ mtc1   $v0, $f4
/* 0564 */ lw     $v1, 0x40($sp)
/* 0568 */ lw     $gp, 0x28($sp)
/* 056C */ cvt.s.w $f6, $f4
/* 0570 */ lwc1   $f8, 0xC($v1)
/* 0574 */ lw     $a0, 0x34($sp)
/* 0578 */ or     $a1, $s1, $zero
/* 057C */ add.s  $f10, $f6, $f8
/* 0580 */ swc1   $f10, 0x8($s0)
/* 0584 */ lwc1   $f16, 0x10($v1)
/* 0588 */ swc1   $f16, 0xC($s0)
/* 058C */ lw     $t9, GOT_mathRnd($gp)
/* 0590 */ jalr   $t9
/* 0594 */ nop
/* 0598 */ mtc1   $v0, $f18
/* 059C */ lw     $t0, 0x40($sp)
/* 05A0 */ lw     $gp, 0x28($sp)
/* 05A4 */ cvt.s.w $f4, $f18
/* 05A8 */ lwc1   $f6, 0x14($t0)
/* 05AC */ addiu  $t1, $zero, 0x3
/* 05B0 */ sb     $t1, 0x19($s0)
/* 05B4 */ or     $a0, $s0, $zero
/* 05B8 */ addiu  $a1, $zero, 0x5
/* 05BC */ add.s  $f8, $f4, $f6
/* 05C0 */ addiu  $a2, $zero, -0x1
/* 05C4 */ addiu  $a3, $zero, -0x1
/* 05C8 */ swc1   $f8, 0x10($s0)
/* 05CC */ lw     $t2, 0x44($sp)
/* 05D0 */ sh     $s1, 0x1C($s0)
/* 05D4 */ sb     $s1, 0x18($s0)
/* 05D8 */ sh     $t2, 0x1A($s0)
/* 05DC */ lw     $t9, GOT_objSetupObject($gp)
/* 05E0 */ sw     $zero, 0x10($sp)
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x28($sp)
/* 05F0 */ lw     $ra, 0x2C($sp)
/* 05F4 */ lw     $s0, 0x20($sp)
/* 05F8 */ lw     $s1, 0x24($sp)
/* 05FC */ jr     $ra
/* 0600 */ addiu  $sp, $sp, 0x40
/* 0604 */ nop
/* 0608 */ nop
/* 060C */ nop

dll_rodata
ro_0:
    .asciz "should activate the command\n"
    .balign 4
