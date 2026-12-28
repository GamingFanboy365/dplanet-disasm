# DLL 545 (id 0x8150): DIMTent (objects: DIMTent, DIMBigTent)
# text 0xA00, rodata 0x140, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DIMTent_ctor
dll_dtor   DIMTent_dtor
dll_export DIMTent_setup  # 0
dll_export DIMTent_control  # 1
dll_export DIMTent_update  # 2
dll_export DIMTent_print  # 3
dll_export DIMTent_free  # 4
dll_export DIMTent_getModelFlags  # 5
dll_export DIMTent_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import dllLoad, 0x14
got_import D_8008C958, 0x18
got_import bitTableSet, 0x1C
got_import objNewPlacement, 0x20
got_import objSetupObject, 0x24
got_import objDrawModel, 0x28
got_import dllFree, 0x2C
got_import dlSetPrimColour, 0x30
got_import dlSetGeometryMode, 0x34
got_import dlSetCombine, 0x38
got_import dlSetOtherMode, 0x3C
got_import camPushTransform, 0x40
got_import dlTriangles, 0x44
got_import gDLL_partfx, 0x48
got_import mathRnd, 0x4C
got_import D_8008C950, 0x50
dll_gp_relocs
    .word DIMTent_setup
    .word DIMTent_control
    .word DIMTent_print
    .word DIMTent_free
    .word DIMTent_drawBurning
dll_data_relocs
dll_got_end

dll_text

glabel DIMTent_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMTent_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMTent_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lhu    $t8, 0xB0($a2)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ ori    $t9, $t8, 0x2000
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sh     $t9, 0xB0($a2)
/* 0058 */ addiu  $t0, $zero, 0x1
/* 005C */ sb     $t0, 0x9($v1)
/* 0060 */ lw     $t9, GOT_bitTableGet($gp)
/* 0064 */ lh     $a0, 0x1E($a1)
/* 0068 */ sw     $a2, 0x28($sp)
/* 006C */ jalr   $t9
/* 0070 */ sw     $v1, 0x24($sp)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lw     $v1, 0x24($sp)
/* 007C */ beqz   $v0, .L9C
/* 0080 */ lw     $a2, 0x28($sp)
/* 0084 */ sb     $zero, 0x9($v1)
/* 0088 */ lw     $v0, 0x54($a2)
/* 008C */ lh     $t1, 0x58($v0)
/* 0090 */ andi   $t2, $t1, 0xFFFE
/* 0094 */ sh     $t2, 0x58($v0)
/* 0098 */ sb     $zero, 0x36($a2)
.L9C:
/* 009C */ lw     $at, GOT_ro($gp)
/* 00A0 */ addiu  $a0, $zero, 0x103D
/* 00A4 */ addiu  $a1, $zero, 0x1
/* 00A8 */ lwc1   $f4, %lo(ro_120)($at)
/* 00AC */ swc1   $f4, 0x4($v1)
/* 00B0 */ lw     $t9, GOT_dllLoad($gp)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x18($sp)
/* 00C0 */ lw     $ra, 0x1C($sp)
/* 00C4 */ lw     $at, GOT_data($gp)
/* 00C8 */ sw     $v0, %lo(data_0)($at)
/* 00CC */ jr     $ra
/* 00D0 */ addiu  $sp, $sp, 0x28

# export 1
glabel DIMTent_control
/* 00D4 */ lui    $gp, 0x0
/* 00D8 */ ori    $gp, $gp, 0x0
/* 00DC */ nop
/* 00E0 */ addiu  $sp, $sp, -0x38
/* 00E4 */ sw     $s0, 0x1C($sp)
/* 00E8 */ or     $s0, $a0, $zero
/* 00EC */ sw     $ra, 0x24($sp)
/* 00F0 */ sw     $gp, 0x20($sp)
/* 00F4 */ lbu    $t6, 0x36($s0)
/* 00F8 */ lw     $t2, 0x4C($s0)
/* 00FC */ lw     $t1, 0xB8($s0)
/* 0100 */ beql   $t6, $zero, .L36C
/* 0104 */ lw     $ra, 0x24($sp)
/* 0108 */ lb     $t7, 0x9($t1)
/* 010C */ bgtzl  $t7, .L1F8
/* 0110 */ lh     $t8, 0x46($s0)
/* 0114 */ lw     $v0, 0x54($s0)
/* 0118 */ addiu  $at, $zero, -0x2
/* 011C */ lh     $t8, 0x58($v0)
/* 0120 */ and    $t9, $t8, $at
/* 0124 */ sh     $t9, 0x58($v0)
/* 0128 */ lbu    $t4, 0x8($t1)
/* 012C */ addiu  $at, $zero, 0x1
/* 0130 */ bne    $t4, $at, .L1F4
/* 0134 */ lui    $at, 0x42A4
/* 0138 */ mtc1   $at, $f2
/* 013C */ lw     $at, GOT_D_8008C958($gp)
/* 0140 */ lwc1   $f4, 0x4($t1)
/* 0144 */ lwc1   $f10, 0x0($t1)
/* 0148 */ lwc1   $f6, 0x0($at)
/* 014C */ lui    $at, 0xC0A0
/* 0150 */ mul.s  $f8, $f4, $f6
/* 0154 */ add.s  $f16, $f10, $f8
/* 0158 */ swc1   $f16, 0x0($t1)
/* 015C */ lwc1   $f0, 0x0($t1)
/* 0160 */ c.lt.s $f2, $f0
/* 0164 */ nop
/* 0168 */ bc1fl  .L188
/* 016C */ mtc1   $at, $f2
/* 0170 */ lw     $at, GOT_ro($gp)
/* 0174 */ swc1   $f2, 0x0($t1)
/* 0178 */ lwc1   $f18, %lo(ro_124)($at)
/* 017C */ b      .L1F4
/* 0180 */ swc1   $f18, 0x4($t1)
/* 0184 */ mtc1   $at, $f2
.L188:
/* 0188 */ nop
/* 018C */ c.lt.s $f0, $f2
/* 0190 */ nop
/* 0194 */ bc1fl  .L1F8
/* 0198 */ lh     $t8, 0x46($s0)
/* 019C */ lw     $at, GOT_ro($gp)
/* 01A0 */ swc1   $f2, 0x0($t1)
/* 01A4 */ lw     $t6, GOT_data($gp)
/* 01A8 */ lwc1   $f4, %lo(ro_128)($at)
/* 01AC */ addiu  $t5, $zero, -0x1
/* 01B0 */ or     $a0, $s0, $zero
/* 01B4 */ swc1   $f4, 0x4($t1)
/* 01B8 */ lw     $t6, %lo(data_0)($t6)
/* 01BC */ sw     $t2, 0x30($sp)
/* 01C0 */ sw     $t1, 0x2C($sp)
/* 01C4 */ sw     $zero, 0x14($sp)
/* 01C8 */ sw     $t5, 0x10($sp)
/* 01CC */ lw     $t7, 0x0($t6)
/* 01D0 */ or     $a1, $zero, $zero
/* 01D4 */ or     $a2, $zero, $zero
/* 01D8 */ lw     $t9, 0x4($t7)
/* 01DC */ addiu  $a3, $zero, 0x4
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x20($sp)
/* 01EC */ lw     $t1, 0x2C($sp)
/* 01F0 */ lw     $t2, 0x30($sp)
.L1F4:
/* 01F4 */ lh     $t8, 0x46($s0)
.L1F8:
/* 01F8 */ addiu  $at, $zero, 0x334
/* 01FC */ beql   $t8, $at, .L36C
/* 0200 */ lw     $ra, 0x24($sp)
/* 0204 */ lw     $v0, 0x58($s0)
/* 0208 */ or     $t3, $zero, $zero
/* 020C */ or     $v1, $zero, $zero
/* 0210 */ lb     $a2, 0x10F($v0)
/* 0214 */ addiu  $t0, $zero, 0x1D6
/* 0218 */ addiu  $a3, $zero, 0x18F
/* 021C */ blez   $a2, .L254
/* 0220 */ or     $a0, $v0, $zero
.L224:
/* 0224 */ lw     $v0, 0x100($a0)
/* 0228 */ addiu  $v1, $v1, 0x1
/* 022C */ slt    $at, $v1, $a2
/* 0230 */ lh     $a1, 0x46($v0)
/* 0234 */ beq    $a3, $a1, .L244
/* 0238 */ nop
/* 023C */ bne    $t0, $a1, .L24C
/* 0240 */ nop
.L244:
/* 0244 */ b      .L254
/* 0248 */ addiu  $t3, $zero, 0x1
.L24C:
/* 024C */ bnez   $at, .L224
/* 0250 */ addiu  $a0, $a0, 0x4
.L254:
/* 0254 */ beql   $t3, $zero, .L36C
/* 0258 */ lw     $ra, 0x24($sp)
/* 025C */ lb     $t4, 0x9($t1)
/* 0260 */ addiu  $a1, $zero, 0x1
/* 0264 */ addiu  $t5, $t4, -0x1
/* 0268 */ sb     $t5, 0x9($t1)
/* 026C */ lb     $t6, 0x9($t1)
/* 0270 */ bgtzl  $t6, .L36C
/* 0274 */ lw     $ra, 0x24($sp)
/* 0278 */ lw     $t9, GOT_bitTableSet($gp)
/* 027C */ lh     $a0, 0x1E($t2)
/* 0280 */ sw     $t2, 0x30($sp)
/* 0284 */ jalr   $t9
/* 0288 */ sw     $t1, 0x2C($sp)
/* 028C */ lw     $t1, 0x2C($sp)
/* 0290 */ lw     $gp, 0x20($sp)
/* 0294 */ addiu  $t7, $zero, 0x1
/* 0298 */ sb     $t7, 0x8($t1)
/* 029C */ lw     $t9, GOT_bitTableGet($gp)
/* 02A0 */ addiu  $a0, $zero, 0x46D
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $t2, 0x30($sp)
/* 02B0 */ lw     $gp, 0x20($sp)
/* 02B4 */ lh     $t9, 0x1A($t2)
/* 02B8 */ bnel   $v0, $t9, .L36C
/* 02BC */ lw     $ra, 0x24($sp)
/* 02C0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 02C4 */ addiu  $a0, $zero, 0x30
/* 02C8 */ addiu  $a1, $zero, 0x246
/* 02CC */ jalr   $t9
/* 02D0 */ sw     $t2, 0x30($sp)
/* 02D4 */ lw     $t2, 0x30($sp)
/* 02D8 */ lw     $gp, 0x20($sp)
/* 02DC */ lui    $at, 0x4100
/* 02E0 */ lwc1   $f6, 0x8($t2)
/* 02E4 */ mtc1   $at, $f8
/* 02E8 */ addiu  $a3, $zero, -0x1
/* 02EC */ swc1   $f6, 0x8($v0)
/* 02F0 */ lwc1   $f10, 0xC($t2)
/* 02F4 */ addiu  $t7, $zero, 0x17F
/* 02F8 */ addiu  $t9, $zero, 0x5
/* 02FC */ add.s  $f16, $f10, $f8
/* 0300 */ or     $a0, $v0, $zero
/* 0304 */ addiu  $a1, $zero, 0x5
/* 0308 */ swc1   $f16, 0xC($v0)
/* 030C */ lwc1   $f18, 0x10($t2)
/* 0310 */ swc1   $f18, 0x10($v0)
/* 0314 */ lbu    $t8, 0x4($t2)
/* 0318 */ sb     $t8, 0x4($v0)
/* 031C */ lbu    $t4, 0x5($t2)
/* 0320 */ sb     $t4, 0x5($v0)
/* 0324 */ lbu    $t5, 0x6($t2)
/* 0328 */ sb     $t5, 0x6($v0)
/* 032C */ lbu    $t6, 0x7($t2)
/* 0330 */ sh     $t7, 0x1C($v0)
/* 0334 */ sh     $a3, 0x24($v0)
/* 0338 */ sh     $a3, 0x2C($v0)
/* 033C */ sb     $t9, 0x1A($v0)
/* 0340 */ sb     $t6, 0x7($v0)
/* 0344 */ lh     $t8, 0x0($s0)
/* 0348 */ sra    $t4, $t8, 8
/* 034C */ sb     $t4, 0x1B($v0)
/* 0350 */ lw     $t9, GOT_objSetupObject($gp)
/* 0354 */ lb     $a2, 0xAC($s0)
/* 0358 */ sw     $zero, 0x10($sp)
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $gp, 0x20($sp)
/* 0368 */ lw     $ra, 0x24($sp)
.L36C:
/* 036C */ lw     $s0, 0x1C($sp)
/* 0370 */ addiu  $sp, $sp, 0x38
/* 0374 */ jr     $ra
/* 0378 */ nop

# export 2
glabel DIMTent_update
/* 037C */ sw     $a0, 0x0($sp)
/* 0380 */ jr     $ra
/* 0384 */ nop

# export 3
glabel DIMTent_print
/* 0388 */ lui    $gp, 0x0
/* 038C */ ori    $gp, $gp, 0x0
/* 0390 */ nop
/* 0394 */ addiu  $sp, $sp, -0x28
/* 0398 */ sw     $ra, 0x24($sp)
/* 039C */ sw     $gp, 0x20($sp)
/* 03A0 */ sw     $a1, 0x2C($sp)
/* 03A4 */ sw     $a2, 0x30($sp)
/* 03A8 */ sw     $a3, 0x34($sp)
/* 03AC */ lb     $t6, 0x3F($sp)
/* 03B0 */ lw     $v0, 0xB8($a0)
/* 03B4 */ beql   $t6, $zero, .L424
/* 03B8 */ lw     $ra, 0x24($sp)
/* 03BC */ lbu    $t7, 0x8($v0)
/* 03C0 */ addiu  $at, $zero, 0x1
/* 03C4 */ lw     $a1, 0x2C($sp)
/* 03C8 */ bne    $t7, $at, .L3F4
/* 03CC */ lw     $a2, 0x30($sp)
/* 03D0 */ lw     $t9, GOT_text($gp)
/* 03D4 */ lw     $t8, 0x38($sp)
/* 03D8 */ lw     $a3, 0x34($sp)
/* 03DC */ addiu  $t9, $t9, %lo(DIMTent_drawBurning)
/* 03E0 */ sw     $a0, 0x28($sp)
/* 03E4 */ jalr   $t9
/* 03E8 */ sw     $t8, 0x10($sp)
/* 03EC */ lw     $gp, 0x20($sp)
/* 03F0 */ lw     $a0, 0x28($sp)
.L3F4:
/* 03F4 */ lw     $t9, 0x38($sp)
/* 03F8 */ lui    $at, 0x3F80
/* 03FC */ mtc1   $at, $f4
/* 0400 */ sw     $t9, 0x10($sp)
/* 0404 */ lw     $t9, GOT_objDrawModel($gp)
/* 0408 */ lw     $a1, 0x2C($sp)
/* 040C */ lw     $a2, 0x30($sp)
/* 0410 */ lw     $a3, 0x34($sp)
/* 0414 */ jalr   $t9
/* 0418 */ swc1   $f4, 0x14($sp)
/* 041C */ lw     $gp, 0x20($sp)
/* 0420 */ lw     $ra, 0x24($sp)
.L424:
/* 0424 */ addiu  $sp, $sp, 0x28
/* 0428 */ jr     $ra
/* 042C */ nop

# export 4
glabel DIMTent_free
/* 0430 */ lui    $gp, 0x0
/* 0434 */ ori    $gp, $gp, 0x0
/* 0438 */ nop
/* 043C */ addiu  $sp, $sp, -0x20
/* 0440 */ sw     $ra, 0x1C($sp)
/* 0444 */ sw     $gp, 0x18($sp)
/* 0448 */ sw     $a0, 0x20($sp)
/* 044C */ sw     $a1, 0x24($sp)
/* 0450 */ lw     $a0, GOT_data($gp)
/* 0454 */ lw     $a0, %lo(data_0)($a0)
/* 0458 */ beql   $a0, $zero, .L474
/* 045C */ lw     $ra, 0x1C($sp)
/* 0460 */ lw     $t9, GOT_dllFree($gp)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x18($sp)
/* 0470 */ lw     $ra, 0x1C($sp)
.L474:
/* 0474 */ addiu  $sp, $sp, 0x20
/* 0478 */ jr     $ra
/* 047C */ nop

# export 5
glabel DIMTent_getModelFlags
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ or     $v0, $zero, $zero
/* 0488 */ jr     $ra
/* 048C */ nop

# export 6
glabel DIMTent_getStateSize
/* 0490 */ sw     $a0, 0x0($sp)
/* 0494 */ sw     $a1, 0x4($sp)
/* 0498 */ addiu  $v0, $zero, 0xC
/* 049C */ jr     $ra
/* 04A0 */ nop

# Draws the burn line that moves up the tent, with fire particles; fades it out.
glabel DIMTent_drawBurning
/* 04A4 */ lui    $gp, 0x0
/* 04A8 */ ori    $gp, $gp, 0x0
/* 04AC */ nop
/* 04B0 */ addiu  $sp, $sp, -0x88
/* 04B4 */ sw     $s3, 0x28($sp)
/* 04B8 */ sw     $s1, 0x20($sp)
/* 04BC */ or     $s1, $a1, $zero
/* 04C0 */ or     $s3, $a0, $zero
/* 04C4 */ sw     $ra, 0x34($sp)
/* 04C8 */ sw     $gp, 0x30($sp)
/* 04CC */ sw     $s4, 0x2C($sp)
/* 04D0 */ sw     $s2, 0x24($sp)
/* 04D4 */ sw     $s0, 0x1C($sp)
/* 04D8 */ sw     $a2, 0x90($sp)
/* 04DC */ sw     $a3, 0x94($sp)
/* 04E0 */ lw     $s4, 0xB8($s3)
/* 04E4 */ lui    $at, 0x42A4
/* 04E8 */ mtc1   $at, $f4
/* 04EC */ lwc1   $f0, 0x0($s4)
/* 04F0 */ lw     $t6, 0x94($sp)
/* 04F4 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 04F8 */ div.s  $f2, $f0, $f4
/* 04FC */ lw     $s0, 0x0($t6)
/* 0500 */ addiu  $t7, $zero, 0x80
/* 0504 */ sw     $t7, 0x10($sp)
/* 0508 */ or     $a0, $s1, $zero
/* 050C */ addiu  $a1, $zero, 0xFF
/* 0510 */ addiu  $a2, $zero, 0xFF
/* 0514 */ addiu  $a3, $zero, 0xFF
/* 0518 */ swc1   $f0, 0x74($sp)
/* 051C */ sw     $s0, 0x84($sp)
/* 0520 */ jalr   $t9
/* 0524 */ swc1   $f2, 0x70($sp)
/* 0528 */ lw     $gp, 0x30($sp)
/* 052C */ lw     $v0, 0x0($s1)
/* 0530 */ lui    $t9, 0x21
/* 0534 */ ori    $t9, $t9, 0x405
/* 0538 */ lui    $t8, 0xD900
/* 053C */ sw     $t8, 0x0($v0)
/* 0540 */ sw     $t9, 0x4($v0)
/* 0544 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 0548 */ or     $a0, $s1, $zero
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x30($sp)
/* 0558 */ lw     $v0, 0x0($s1)
/* 055C */ lui    $t1, 0xFC12
/* 0560 */ ori    $t1, $t1, 0x1603
/* 0564 */ addiu  $t2, $zero, -0x8
/* 0568 */ sw     $t2, 0x4($v0)
/* 056C */ sw     $t1, 0x0($v0)
/* 0570 */ lw     $t9, GOT_dlSetCombine($gp)
/* 0574 */ or     $a0, $s1, $zero
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ lw     $gp, 0x30($sp)
/* 0584 */ lui    $at, 0x42A4
/* 0588 */ mtc1   $at, $f6
/* 058C */ lw     $t3, GOT_ro($gp)
/* 0590 */ lwc1   $f8, 0x74($sp)
/* 0594 */ lw     $v0, GOT_ro($gp)
/* 0598 */ lw     $t0, GOT_ro($gp)
/* 059C */ lui    $at, 0x41A0
/* 05A0 */ addiu  $v1, $t3, %lo(ro_F0)
/* 05A4 */ mtc1   $at, $f0
/* 05A8 */ lwc1   $f2, 0x70($sp)
/* 05AC */ or     $a1, $v1, $zero
/* 05B0 */ addiu  $a3, $zero, 0x40
/* 05B4 */ addiu  $a2, $zero, 0xFF
/* 05B8 */ addiu  $a0, $zero, 0x668
/* 05BC */ sub.s  $f12, $f6, $f8
/* 05C0 */ addiu  $v0, $v0, %lo(ro_C0)
/* 05C4 */ addiu  $t0, $t0, %lo(ro_120)
.L5C8:
/* 05C8 */ sltu   $at, $v0, $v1
/* 05CC */ beqz   $at, .L5DC
/* 05D0 */ nop
/* 05D4 */ b      .L5F0
/* 05D8 */ sh     $a0, 0x2($s0)
.L5DC:
/* 05DC */ mul.s  $f10, $f12, $f0
/* 05E0 */ trunc.w.s $f16, $f10
/* 05E4 */ mfc1   $t5, $f16
/* 05E8 */ nop
/* 05EC */ sh     $t5, 0x2($s0)
.L5F0:
/* 05F0 */ sltu   $at, $v0, $a1
/* 05F4 */ beql   $at, $zero, .L630
/* 05F8 */ lwc1   $f18, 0x0($v0)
/* 05FC */ lwc1   $f18, 0x0($v0)
/* 0600 */ mul.s  $f4, $f18, $f0
/* 0604 */ trunc.w.s $f6, $f4
/* 0608 */ mfc1   $t7, $f6
/* 060C */ nop
/* 0610 */ sh     $t7, 0x0($s0)
/* 0614 */ lwc1   $f8, 0x8($v0)
/* 0618 */ mul.s  $f10, $f8, $f0
/* 061C */ trunc.w.s $f16, $f10
/* 0620 */ mfc1   $t9, $f16
/* 0624 */ b      .L66C
/* 0628 */ sh     $t9, 0x4($s0)
/* 062C */ lwc1   $f18, 0x0($v0)
.L630:
/* 0630 */ mul.s  $f4, $f18, $f2
/* 0634 */ nop
/* 0638 */ mul.s  $f6, $f4, $f0
/* 063C */ trunc.w.s $f8, $f6
/* 0640 */ mfc1   $t2, $f8
/* 0644 */ nop
/* 0648 */ sh     $t2, 0x0($s0)
/* 064C */ lwc1   $f10, 0x8($v0)
/* 0650 */ mul.s  $f16, $f10, $f2
/* 0654 */ nop
/* 0658 */ mul.s  $f18, $f16, $f0
/* 065C */ trunc.w.s $f4, $f18
/* 0660 */ mfc1   $t4, $f4
/* 0664 */ nop
/* 0668 */ sh     $t4, 0x4($s0)
.L66C:
/* 066C */ addiu  $v0, $v0, 0xC
/* 0670 */ sltu   $at, $v0, $t0
/* 0674 */ sb     $a2, 0xC($s0)
/* 0678 */ sb     $zero, 0xD($s0)
/* 067C */ sb     $zero, 0xE($s0)
/* 0680 */ sb     $a3, 0xF($s0)
/* 0684 */ bnez   $at, .L5C8
/* 0688 */ addiu  $s0, $s0, 0x10
/* 068C */ lw     $v0, 0x0($s1)
/* 0690 */ lui    $t5, 0xEF18
/* 0694 */ lui    $t6, 0xCB10
/* 0698 */ ori    $t6, $t6, 0x4B70
/* 069C */ ori    $t5, $t5, 0x2C00
/* 06A0 */ sw     $t5, 0x0($v0)
/* 06A4 */ sw     $t6, 0x4($v0)
/* 06A8 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 06AC */ or     $a0, $s1, $zero
/* 06B0 */ swc1   $f2, 0x70($sp)
/* 06B4 */ jalr   $t9
/* 06B8 */ swc1   $f12, 0x3C($sp)
/* 06BC */ lwc1   $f6, 0xC($s3)
/* 06C0 */ lw     $gp, 0x30($sp)
/* 06C4 */ mtc1   $zero, $f18
/* 06C8 */ swc1   $f6, 0x64($sp)
/* 06CC */ lwc1   $f8, 0x10($s3)
/* 06D0 */ lw     $at, GOT_ro($gp)
/* 06D4 */ lw     $t9, GOT_camPushTransform($gp)
/* 06D8 */ swc1   $f8, 0x68($sp)
/* 06DC */ lwc1   $f10, 0x14($s3)
/* 06E0 */ lwc1   $f16, %lo(ro_12C)($at)
/* 06E4 */ addiu  $s2, $sp, 0x58
/* 06E8 */ swc1   $f10, 0x6C($sp)
/* 06EC */ lh     $t7, 0x0($s3)
/* 06F0 */ sh     $zero, 0x5A($sp)
/* 06F4 */ sh     $zero, 0x5C($sp)
/* 06F8 */ sw     $zero, 0x14($sp)
/* 06FC */ or     $a2, $s2, $zero
/* 0700 */ or     $a0, $s1, $zero
/* 0704 */ lw     $a1, 0x90($sp)
/* 0708 */ lui    $a3, 0x3F80
/* 070C */ swc1   $f18, 0x10($sp)
/* 0710 */ swc1   $f16, 0x60($sp)
/* 0714 */ jalr   $t9
/* 0718 */ sh     $t7, 0x58($sp)
/* 071C */ lw     $gp, 0x30($sp)
/* 0720 */ lw     $v0, 0x0($s1)
/* 0724 */ lui    $t9, 0x100
/* 0728 */ ori    $t9, $t9, 0x8010
/* 072C */ addiu  $t8, $v0, 0x8
/* 0730 */ sw     $t8, 0x0($s1)
/* 0734 */ sw     $t9, 0x0($v0)
/* 0738 */ lw     $t1, 0x84($sp)
/* 073C */ lui    $at, 0x8000
/* 0740 */ or     $a0, $s1, $zero
/* 0744 */ addu   $t2, $t1, $at
/* 0748 */ sw     $t2, 0x4($v0)
/* 074C */ lw     $t9, GOT_dlTriangles($gp)
/* 0750 */ lw     $a1, GOT_ro($gp)
/* 0754 */ addiu  $a2, $zero, 0xC
/* 0758 */ jalr   $t9
/* 075C */ addiu  $a1, $a1, %lo(ro_0)
/* 0760 */ lui    $at, 0x41F0
/* 0764 */ lwc1   $f2, 0x70($sp)
/* 0768 */ mtc1   $at, $f4
/* 076C */ lui    $at, 0x4000
/* 0770 */ mtc1   $at, $f8
/* 0774 */ mul.s  $f6, $f4, $f2
/* 0778 */ lui    $at, 0x4080
/* 077C */ lwc1   $f12, 0x3C($sp)
/* 0780 */ mtc1   $at, $f10
/* 0784 */ lw     $gp, 0x30($sp)
/* 0788 */ sub.s  $f16, $f12, $f10
/* 078C */ lw     $at, GOT_ro($gp)
/* 0790 */ add.s  $f14, $f6, $f8
/* 0794 */ swc1   $f16, 0x68($sp)
/* 0798 */ lwc1   $f18, %lo(ro_130)($at)
/* 079C */ lui    $at, 0x4288
/* 07A0 */ swc1   $f14, 0x64($sp)
/* 07A4 */ swc1   $f14, 0x6C($sp)
/* 07A8 */ lh     $t3, 0x0($s3)
/* 07AC */ sh     $zero, 0x5A($sp)
/* 07B0 */ sh     $zero, 0x5C($sp)
/* 07B4 */ swc1   $f18, 0x60($sp)
/* 07B8 */ sh     $t3, 0x58($sp)
/* 07BC */ lwc1   $f0, 0x0($s4)
/* 07C0 */ mtc1   $at, $f4
/* 07C4 */ lui    $at, 0x4120
/* 07C8 */ c.lt.s $f0, $f4
/* 07CC */ nop
/* 07D0 */ bc1fl  .L868
/* 07D4 */ lui    $at, 0x4270
/* 07D8 */ mtc1   $at, $f6
/* 07DC */ or     $v1, $zero, $zero
/* 07E0 */ div.s  $f8, $f0, $f6
/* 07E4 */ trunc.w.s $f10, $f8
/* 07E8 */ mfc1   $t5, $f10
/* 07EC */ nop
/* 07F0 */ blezl  $t5, .L868
/* 07F4 */ lui    $at, 0x4270
/* 07F8 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 07FC */ lw     $t7, 0x0($s1)
.L800:
/* 0800 */ addiu  $t6, $zero, -0x1
/* 0804 */ sw     $t6, 0x10($sp)
/* 0808 */ sw     $zero, 0x14($sp)
/* 080C */ sw     $v1, 0x7C($sp)
/* 0810 */ lw     $t8, 0x0($t7)
/* 0814 */ or     $a0, $s3, $zero
/* 0818 */ addiu  $a1, $zero, 0x203
/* 081C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0820 */ or     $a2, $s2, $zero
/* 0824 */ addiu  $a3, $zero, 0x4
/* 0828 */ jalr   $t9
/* 082C */ nop
/* 0830 */ lui    $at, 0x4120
/* 0834 */ mtc1   $at, $f16
/* 0838 */ lwc1   $f0, 0x0($s4)
/* 083C */ lw     $v1, 0x7C($sp)
/* 0840 */ lw     $gp, 0x30($sp)
/* 0844 */ div.s  $f18, $f0, $f16
/* 0848 */ addiu  $v1, $v1, 0x1
/* 084C */ trunc.w.s $f4, $f18
/* 0850 */ mfc1   $t2, $f4
/* 0854 */ nop
/* 0858 */ slt    $at, $v1, $t2
/* 085C */ bnel   $at, $zero, .L800
/* 0860 */ lw     $t7, 0x0($s1)
/* 0864 */ lui    $at, 0x4270
.L868:
/* 0868 */ mtc1   $at, $f6
/* 086C */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0870 */ addiu  $t6, $zero, -0x1
/* 0874 */ c.lt.s $f6, $f0
/* 0878 */ nop
/* 087C */ bc1fl  .L8DC
/* 0880 */ lw     $t7, 0x0($s1)
/* 0884 */ lw     $t9, GOT_mathRnd($gp)
/* 0888 */ or     $a0, $zero, $zero
/* 088C */ addiu  $a1, $zero, 0x2
/* 0890 */ jalr   $t9
/* 0894 */ nop
/* 0898 */ bnez   $v0, .L998
/* 089C */ lw     $gp, 0x30($sp)
/* 08A0 */ lw     $t4, 0x0($s1)
/* 08A4 */ addiu  $t3, $zero, -0x1
/* 08A8 */ sw     $t3, 0x10($sp)
/* 08AC */ sw     $zero, 0x14($sp)
/* 08B0 */ lw     $t5, 0x0($t4)
/* 08B4 */ or     $a0, $s3, $zero
/* 08B8 */ addiu  $a1, $zero, 0x206
/* 08BC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 08C0 */ or     $a2, $s2, $zero
/* 08C4 */ addiu  $a3, $zero, 0x4
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ b      .L998
/* 08D4 */ lw     $gp, 0x30($sp)
/* 08D8 */ lw     $t7, 0x0($s1)
.L8DC:
/* 08DC */ sw     $t6, 0x10($sp)
/* 08E0 */ sw     $zero, 0x14($sp)
/* 08E4 */ lw     $t8, 0x0($t7)
/* 08E8 */ or     $a0, $s3, $zero
/* 08EC */ addiu  $a1, $zero, 0x203
/* 08F0 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 08F4 */ or     $a2, $s2, $zero
/* 08F8 */ addiu  $a3, $zero, 0x4
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ lw     $t2, 0x0($s1)
/* 0908 */ addiu  $t1, $zero, -0x1
/* 090C */ sw     $t1, 0x10($sp)
/* 0910 */ sw     $zero, 0x14($sp)
/* 0914 */ lw     $t3, 0x0($t2)
/* 0918 */ lw     $gp, 0x30($sp)
/* 091C */ or     $a0, $s3, $zero
/* 0920 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0924 */ addiu  $a1, $zero, 0x203
/* 0928 */ or     $a2, $s2, $zero
/* 092C */ jalr   $t9
/* 0930 */ addiu  $a3, $zero, 0x4
/* 0934 */ lw     $t5, 0x0($s1)
/* 0938 */ addiu  $t4, $zero, -0x1
/* 093C */ sw     $t4, 0x10($sp)
/* 0940 */ sw     $zero, 0x14($sp)
/* 0944 */ lw     $t6, 0x0($t5)
/* 0948 */ lw     $gp, 0x30($sp)
/* 094C */ or     $a0, $s3, $zero
/* 0950 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0954 */ addiu  $a1, $zero, 0x205
/* 0958 */ or     $a2, $s2, $zero
/* 095C */ jalr   $t9
/* 0960 */ addiu  $a3, $zero, 0x4
/* 0964 */ lw     $t8, 0x0($s1)
/* 0968 */ addiu  $t7, $zero, -0x1
/* 096C */ sw     $t7, 0x10($sp)
/* 0970 */ sw     $zero, 0x14($sp)
/* 0974 */ lw     $t1, 0x0($t8)
/* 0978 */ lw     $gp, 0x30($sp)
/* 097C */ or     $a0, $s3, $zero
/* 0980 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0984 */ addiu  $a1, $zero, 0x204
/* 0988 */ or     $a2, $s2, $zero
/* 098C */ jalr   $t9
/* 0990 */ addiu  $a3, $zero, 0x4
/* 0994 */ lw     $gp, 0x30($sp)
.L998:
/* 0998 */ lui    $at, 0x4288
/* 099C */ mtc1   $at, $f10
/* 09A0 */ lwc1   $f8, 0x0($s4)
/* 09A4 */ c.le.s $f10, $f8
/* 09A8 */ nop
/* 09AC */ bc1fl  .L9DC
/* 09B0 */ lw     $t5, 0x94($sp)
/* 09B4 */ lw     $t3, GOT_D_8008C950($gp)
/* 09B8 */ lbu    $t2, 0x36($s3)
/* 09BC */ lbu    $t3, 0x0($t3)
/* 09C0 */ sll    $t4, $t3, 2
/* 09C4 */ subu   $v0, $t2, $t4
/* 09C8 */ bgezl  $v0, .L9D8
/* 09CC */ sb     $v0, 0x36($s3)
/* 09D0 */ or     $v0, $zero, $zero
/* 09D4 */ sb     $v0, 0x36($s3)
.L9D8:
/* 09D8 */ lw     $t5, 0x94($sp)
.L9DC:
/* 09DC */ sw     $s0, 0x0($t5)
/* 09E0 */ lw     $ra, 0x34($sp)
/* 09E4 */ lw     $s0, 0x1C($sp)
/* 09E8 */ lw     $s1, 0x20($sp)
/* 09EC */ lw     $s2, 0x24($sp)
/* 09F0 */ lw     $s3, 0x28($sp)
/* 09F4 */ lw     $s4, 0x2C($sp)
/* 09F8 */ jr     $ra
/* 09FC */ addiu  $sp, $sp, 0x88

dll_rodata
ro_0:
    .word 0x40020100  # 2.03131f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40030102  # 2.04694f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40040506  # 2.06281f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40060507  # 2.09406f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40060302  # 2.09393f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40030607  # 2.04724f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40030701  # 2.0473f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40070501  # 2.10968f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40040001  # 2.0625f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40040105  # 2.06256f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40000402  # 2.00024f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40020406  # 2.0315f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
ro_C0:
    .word 0xC0000000  # -2f
    .word 0x41A00000  # 20f
    .word 0xC0000000  # -2f
    .word 0x40000000  # 2f
    .word 0x41A00000  # 20f
    .word 0xC0000000  # -2f
    .word 0xC0000000  # -2f
    .word 0x41A00000  # 20f
    .word 0x40000000  # 2f
    .word 0x40000000  # 2f
    .word 0x41A00000  # 20f
    .word 0x40000000  # 2f
ro_F0:
    .word 0xC20A0000  # -34.5f
    .word 0xC0E00000  # -7f
    .word 0xC20A0000  # -34.5f
    .word 0x420A0000  # 34.5f
    .word 0xC0E00000  # -7f
    .word 0xC20A0000  # -34.5f
    .word 0xC20A0000  # -34.5f
    .word 0xC0E00000  # -7f
    .word 0x420A0000  # 34.5f
    .word 0x420A0000  # 34.5f
    .word 0xC0E00000  # -7f
    .word 0x420A0000  # 34.5f
ro_120:
    .word 0xBDCCCCCD  # -0.1f
ro_124:
    .word 0xBDCCCCCD  # -0.1f
ro_128:
    .word 0x3DCCCCCD  # 0.1f
ro_12C:
    .word 0x3D4CCCCD  # 0.05f
ro_130:
    .word 0x3A83126F  # 0.001f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
