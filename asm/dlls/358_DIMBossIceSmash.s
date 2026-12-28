# DLL 358 (id 0x8095): DIMBossIceSmash (objects: DIMBossIceSmash, DIM2ExplodeWall, DFdebris3xxxx, SHmushroombit)
# text 0xEB0, rodata 0x10, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DIMBossIceSmash_ctor
dll_dtor   DIMBossIceSmash_dtor
dll_export DIMBossIceSmash_setup  # 0
dll_export DIMBossIceSmash_control  # 1
dll_export DIMBossIceSmash_update  # 2
dll_export DIMBossIceSmash_print  # 3
dll_export DIMBossIceSmash_free  # 4
dll_export DIMBossIceSmash_getModelFlags  # 5
dll_export DIMBossIceSmash_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_objcollide, 0x14
got_import objFreeObject, 0x18
got_import bitTableSet, 0x1C
got_import D_8008C950, 0x20
got_import D_8008C958, 0x24
got_import sqrtf, 0x28
got_import gDLL_partfx, 0x2C
got_import objDrawModel, 0x30
got_import gDLL_expgfx, 0x34
dll_gp_relocs
    .word DIMBossIceSmash_setup
    .word DIMBossIceSmash_control
    .word DIMBossIceSmash_print
    .word DIMBossIceSmash_free
    .word DIMBossIceSmash_start
dll_data_relocs
dll_got_end

dll_text

glabel DIMBossIceSmash_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMBossIceSmash_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMBossIceSmash_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x60
/* 0028 */ mtc1   $zero, $f0
/* 002C */ sw     $ra, 0x24($sp)
/* 0030 */ sw     $gp, 0x20($sp)
/* 0034 */ sw     $s0, 0x1C($sp)
/* 0038 */ sw     $a0, 0x60($sp)
/* 003C */ sw     $a1, 0x64($sp)
/* 0040 */ lw     $t7, 0x64($sp)
/* 0044 */ lw     $t9, 0x60($sp)
/* 0048 */ addiu  $t6, $zero, 0x5
/* 004C */ sb     $t6, 0x37($sp)
/* 0050 */ lbu    $t8, 0x18($t7)
/* 0054 */ lw     $s0, 0xB8($t9)
/* 0058 */ sb     $t8, 0xAD($t9)
/* 005C */ swc1   $f0, 0x264($s0)
/* 0060 */ swc1   $f0, 0x268($s0)
/* 0064 */ bnez   $a2, .L1F8
/* 0068 */ swc1   $f0, 0x26C($s0)
/* 006C */ lw     $t4, 0x60($sp)
/* 0070 */ or     $a2, $zero, $zero
/* 0074 */ or     $a3, $zero, $zero
/* 0078 */ lb     $t6, 0xAD($t4)
/* 007C */ lw     $t5, 0x7C($t4)
/* 0080 */ or     $t0, $zero, $zero
/* 0084 */ sll    $t7, $t6, 2
/* 0088 */ addu   $t8, $t5, $t7
/* 008C */ lw     $a1, 0x0($t8)
/* 0090 */ or     $a0, $zero, $zero
/* 0094 */ lw     $t3, 0x0($a1)
/* 0098 */ lh     $v1, 0x62($t3)
/* 009C */ blez   $v1, .LD4
/* 00A0 */ nop
/* 00A4 */ lw     $v0, 0x4($t3)
.LA8:
/* 00A8 */ lh     $t9, 0x0($v0)
/* 00AC */ lh     $t4, 0x2($v0)
/* 00B0 */ lh     $t6, 0x4($v0)
/* 00B4 */ addiu  $a0, $a0, 0x1
/* 00B8 */ slt    $at, $a0, $v1
/* 00BC */ addiu  $v0, $v0, 0x10
/* 00C0 */ addu   $a2, $a2, $t9
/* 00C4 */ addu   $a3, $a3, $t4
/* 00C8 */ bnez   $at, .LA8
/* 00CC */ addu   $t0, $t0, $t6
/* 00D0 */ or     $a0, $zero, $zero
.LD4:
/* 00D4 */ div    $zero, $a2, $v1
/* 00D8 */ bnez   $v1, .LE4
/* 00DC */ nop
/* 00E0 */ break  7
.LE4:
/* 00E4 */ addiu  $at, $zero, -0x1
/* 00E8 */ bne    $v1, $at, .LFC
/* 00EC */ lui    $at, 0x8000
/* 00F0 */ bne    $a2, $at, .LFC
/* 00F4 */ nop
/* 00F8 */ break  6
.LFC:
/* 00FC */ mflo   $a2
/* 0100 */ mtc1   $a2, $f4
/* 0104 */ lw     $t2, 0x4($a1)
/* 0108 */ div    $zero, $a3, $v1
/* 010C */ bnez   $v1, .L118
/* 0110 */ nop
/* 0114 */ break  7
.L118:
/* 0118 */ addiu  $at, $zero, -0x1
/* 011C */ bne    $v1, $at, .L130
/* 0120 */ lui    $at, 0x8000
/* 0124 */ bne    $a3, $at, .L130
/* 0128 */ nop
/* 012C */ break  6
.L130:
/* 0130 */ mflo   $a3
/* 0134 */ mtc1   $a3, $f8
/* 0138 */ lw     $t1, 0x8($a1)
/* 013C */ div    $zero, $t0, $v1
/* 0140 */ bnez   $v1, .L14C
/* 0144 */ nop
/* 0148 */ break  7
.L14C:
/* 014C */ addiu  $at, $zero, -0x1
/* 0150 */ bne    $v1, $at, .L164
/* 0154 */ lui    $at, 0x8000
/* 0158 */ bne    $t0, $at, .L164
/* 015C */ nop
/* 0160 */ break  6
.L164:
/* 0164 */ mflo   $t0
/* 0168 */ mtc1   $t0, $f16
/* 016C */ blez   $v1, .L1E4
/* 0170 */ cvt.s.w $f6, $f4
/* 0174 */ or     $a1, $zero, $zero
/* 0178 */ or     $v1, $t2, $zero
.L17C:
/* 017C */ lh     $t5, 0x0($v1)
/* 0180 */ lh     $t8, 0x2($v1)
/* 0184 */ lh     $t4, 0x4($v1)
/* 0188 */ subu   $t7, $t5, $a2
/* 018C */ subu   $t9, $t8, $a3
/* 0190 */ subu   $t6, $t4, $t0
/* 0194 */ sh     $t7, 0x0($v1)
/* 0198 */ sh     $t9, 0x2($v1)
/* 019C */ beq    $t1, $t2, .L1CC
/* 01A0 */ sh     $t6, 0x4($v1)
/* 01A4 */ addu   $v0, $t1, $a1
/* 01A8 */ lh     $t5, 0x0($v0)
/* 01AC */ lh     $t8, 0x2($v0)
/* 01B0 */ lh     $t4, 0x4($v0)
/* 01B4 */ subu   $t7, $t5, $a2
/* 01B8 */ subu   $t9, $t8, $a3
/* 01BC */ subu   $t6, $t4, $t0
/* 01C0 */ sh     $t7, 0x0($v0)
/* 01C4 */ sh     $t9, 0x2($v0)
/* 01C8 */ sh     $t6, 0x4($v0)
.L1CC:
/* 01CC */ lh     $t5, 0x62($t3)
/* 01D0 */ addiu  $a0, $a0, 0x1
/* 01D4 */ addiu  $a1, $a1, 0x10
/* 01D8 */ slt    $at, $a0, $t5
/* 01DC */ bnez   $at, .L17C
/* 01E0 */ addiu  $v1, $v1, 0x10
.L1E4:
/* 01E4 */ cvt.s.w $f10, $f8
/* 01E8 */ swc1   $f6, 0x264($s0)
/* 01EC */ cvt.s.w $f18, $f16
/* 01F0 */ swc1   $f10, 0x268($s0)
/* 01F4 */ swc1   $f18, 0x26C($s0)
.L1F8:
/* 01F8 */ lw     $t9, GOT_text($gp)
/* 01FC */ lw     $a0, 0x60($sp)
/* 0200 */ or     $a1, $s0, $zero
/* 0204 */ addiu  $t9, $t9, %lo(DIMBossIceSmash_start)
/* 0208 */ jalr   $t9
/* 020C */ lw     $a2, 0x64($sp)
/* 0210 */ lw     $gp, 0x20($sp)
/* 0214 */ lw     $t7, 0x64($sp)
/* 0218 */ lw     $t9, GOT_bitTableGet($gp)
/* 021C */ lh     $a0, 0x3E($t7)
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ beqz   $v0, .L23C
/* 022C */ lw     $gp, 0x20($sp)
/* 0230 */ addiu  $t8, $zero, 0x2
/* 0234 */ b      .L240
/* 0238 */ sb     $t8, 0x296($s0)
.L23C:
/* 023C */ sb     $zero, 0x296($s0)
.L240:
/* 0240 */ lw     $at, GOT_bss($gp)
/* 0244 */ lw     $t9, 0x64($sp)
/* 0248 */ sb     $zero, %lo(bss_0)($at)
/* 024C */ lbu    $t4, 0x3C($t9)
/* 0250 */ andi   $t6, $t4, 0x2
/* 0254 */ beql   $t6, $zero, .L2CC
/* 0258 */ lw     $ra, 0x24($sp)
/* 025C */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 0260 */ lui    $a2, 0x4
/* 0264 */ ori    $a2, $a2, 0x2
/* 0268 */ lw     $t5, 0x0($t5)
/* 026C */ or     $a0, $s0, $zero
/* 0270 */ or     $a1, $zero, $zero
/* 0274 */ lw     $t7, 0x0($t5)
/* 0278 */ addiu  $a3, $zero, 0x1
/* 027C */ lw     $t9, 0x4($t7)  # gDLL_objcollide[0]
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $gp, 0x20($sp)
/* 028C */ addiu  $t8, $sp, 0x37
/* 0290 */ sw     $t8, 0x10($sp)
/* 0294 */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 0298 */ lw     $a2, GOT_data($gp)
/* 029C */ lw     $a3, GOT_data($gp)
/* 02A0 */ lw     $t4, 0x0($t4)
/* 02A4 */ or     $a0, $s0, $zero
/* 02A8 */ addiu  $a1, $zero, 0x1
/* 02AC */ lw     $t6, 0x0($t4)
/* 02B0 */ addiu  $a2, $a2, %lo(data_0)
/* 02B4 */ addiu  $a3, $a3, %lo(data_C)
/* 02B8 */ lw     $t9, 0xC($t6)  # gDLL_objcollide[2]
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ lw     $gp, 0x20($sp)
/* 02C8 */ lw     $ra, 0x24($sp)
.L2CC:
/* 02CC */ lw     $s0, 0x1C($sp)
/* 02D0 */ addiu  $sp, $sp, 0x60
/* 02D4 */ jr     $ra
/* 02D8 */ nop

# export 1
glabel DIMBossIceSmash_control
/* 02DC */ lui    $gp, 0x0
/* 02E0 */ ori    $gp, $gp, 0x0
/* 02E4 */ nop
/* 02E8 */ addiu  $sp, $sp, -0xA8
/* 02EC */ sw     $s1, 0x24($sp)
/* 02F0 */ or     $s1, $a0, $zero
/* 02F4 */ sw     $ra, 0x2C($sp)
/* 02F8 */ sw     $gp, 0x28($sp)
/* 02FC */ sw     $s0, 0x20($sp)
/* 0300 */ lw     $s0, 0xB8($s1)
/* 0304 */ lbu    $v0, 0x296($s0)
/* 0308 */ andi   $t6, $v0, 0x2
/* 030C */ beql   $t6, $zero, .L344
/* 0310 */ andi   $t9, $v0, 0x1
/* 0314 */ lh     $t7, 0x6($s1)
/* 0318 */ andi   $t8, $t7, 0x2000
/* 031C */ beqz   $t8, .L338
/* 0320 */ nop
/* 0324 */ lw     $t9, GOT_objFreeObject($gp)
/* 0328 */ or     $a0, $s1, $zero
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x28($sp)
.L338:
/* 0338 */ b      .LA84
/* 033C */ sb     $zero, 0x36($s1)
/* 0340 */ andi   $t9, $v0, 0x1
.L344:
/* 0344 */ bnez   $t9, .L3DC
/* 0348 */ lw     $a3, 0x4C($s1)
/* 034C */ lb     $t0, 0xAD($s1)
/* 0350 */ bnez   $t0, .L3BC
/* 0354 */ nop
/* 0358 */ lw     $t9, GOT_bitTableGet($gp)
/* 035C */ lh     $a0, 0x40($a3)
/* 0360 */ sw     $a3, 0xA0($sp)
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x28($sp)
/* 0370 */ bnez   $v0, .L388
/* 0374 */ lw     $a3, 0xA0($sp)
/* 0378 */ lh     $t1, 0x40($a3)
/* 037C */ addiu  $at, $zero, -0x1
/* 0380 */ bne    $t1, $at, .L3D4
/* 0384 */ nop
.L388:
/* 0388 */ lbu    $t2, 0x296($s0)
/* 038C */ addiu  $a1, $zero, 0x1
/* 0390 */ ori    $t3, $t2, 0x1
/* 0394 */ sb     $t3, 0x296($s0)
/* 0398 */ lw     $t9, GOT_bitTableSet($gp)
/* 039C */ lh     $a0, 0x3E($a3)
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $gp, 0x28($sp)
/* 03AC */ addiu  $t4, $zero, 0x1
/* 03B0 */ lw     $at, GOT_bss($gp)
/* 03B4 */ b      .L3D4
/* 03B8 */ sb     $t4, %lo(bss_0)($at)
.L3BC:
/* 03BC */ lw     $t5, GOT_bss($gp)
/* 03C0 */ ori    $t6, $v0, 0x1
/* 03C4 */ lbu    $t5, %lo(bss_0)($t5)
/* 03C8 */ beqz   $t5, .L3D4
/* 03CC */ nop
/* 03D0 */ sb     $t6, 0x296($s0)
.L3D4:
/* 03D4 */ b      .LA84
/* 03D8 */ sb     $zero, 0x36($s1)
.L3DC:
/* 03DC */ lw     $t9, GOT_D_8008C950($gp)
/* 03E0 */ addiu  $t7, $zero, 0xFF
/* 03E4 */ sb     $t7, 0x36($s1)
/* 03E8 */ lh     $t8, 0x294($s0)
/* 03EC */ lbu    $t9, 0x0($t9)
/* 03F0 */ addu   $t0, $t8, $t9
/* 03F4 */ sh     $t0, 0x294($s0)
/* 03F8 */ lhu    $t1, 0x38($a3)
/* 03FC */ lh     $v0, 0x294($s0)
/* 0400 */ slt    $at, $v0, $t1
/* 0404 */ bnel   $at, $zero, .L420
/* 0408 */ lhu    $v1, 0x3A($a3)
/* 040C */ lbu    $t2, 0x296($s0)
/* 0410 */ lh     $v0, 0x294($s0)
/* 0414 */ ori    $t3, $t2, 0x2
/* 0418 */ sb     $t3, 0x296($s0)
/* 041C */ lhu    $v1, 0x3A($a3)
.L420:
/* 0420 */ slt    $at, $v1, $v0
/* 0424 */ beqz   $at, .L49C
/* 0428 */ nop
/* 042C */ lhu    $t4, 0x38($a3)
/* 0430 */ subu   $t5, $v0, $v1
/* 0434 */ subu   $a2, $t4, $v1
/* 0438 */ beqz   $a2, .L49C
/* 043C */ nop
/* 0440 */ mtc1   $t5, $f4
/* 0444 */ mtc1   $a2, $f8
/* 0448 */ lui    $at, 0x3F80
/* 044C */ cvt.s.w $f6, $f4
/* 0450 */ mtc1   $at, $f16
/* 0454 */ lui    $at, 0x437F
/* 0458 */ mtc1   $at, $f4
/* 045C */ cvt.s.w $f10, $f8
/* 0460 */ div.s  $f0, $f6, $f10
/* 0464 */ sub.s  $f18, $f16, $f0
/* 0468 */ mul.s  $f8, $f18, $f4
/* 046C */ trunc.w.s $f6, $f8
/* 0470 */ mfc1   $a1, $f6
/* 0474 */ nop
/* 0478 */ slti   $at, $a1, 0x100
/* 047C */ bnez   $at, .L48C
/* 0480 */ or     $a0, $a1, $zero
/* 0484 */ b      .L498
/* 0488 */ addiu  $a0, $zero, 0xFF
.L48C:
/* 048C */ bgezl  $a1, .L49C
/* 0490 */ sb     $a0, 0x36($s1)
/* 0494 */ or     $a0, $zero, $zero
.L498:
/* 0498 */ sb     $a0, 0x36($s1)
.L49C:
/* 049C */ lw     $v1, GOT_D_8008C958($gp)
/* 04A0 */ lwc1   $f16, 0x288($s0)
/* 04A4 */ lwc1   $f4, 0x24($s1)
/* 04A8 */ lwc1   $f10, 0x0($v1)
/* 04AC */ mul.s  $f18, $f10, $f16
/* 04B0 */ add.s  $f8, $f4, $f18
/* 04B4 */ lwc1   $f4, 0x28($s1)
/* 04B8 */ swc1   $f8, 0x24($s1)
/* 04BC */ lwc1   $f10, 0x28C($s0)
/* 04C0 */ lwc1   $f6, 0x0($v1)
/* 04C4 */ mul.s  $f16, $f6, $f10
/* 04C8 */ add.s  $f18, $f4, $f16
/* 04CC */ lwc1   $f4, 0x2C($s1)
/* 04D0 */ swc1   $f18, 0x28($s1)
/* 04D4 */ lwc1   $f6, 0x290($s0)
/* 04D8 */ lwc1   $f8, 0x0($v1)
/* 04DC */ mul.s  $f10, $f8, $f6
/* 04E0 */ add.s  $f16, $f4, $f10
/* 04E4 */ swc1   $f16, 0x2C($s1)
/* 04E8 */ lwc1   $f8, 0x27C($s0)
/* 04EC */ lwc1   $f18, 0x0($v1)
/* 04F0 */ lwc1   $f4, 0x270($s0)
/* 04F4 */ lbu    $v0, 0x297($s0)
/* 04F8 */ mul.s  $f6, $f18, $f8
/* 04FC */ lwc1   $f18, 0x280($s0)
/* 0500 */ andi   $t7, $v0, 0x1
/* 0504 */ add.s  $f10, $f4, $f6
/* 0508 */ lwc1   $f4, 0x274($s0)
/* 050C */ swc1   $f10, 0x270($s0)
/* 0510 */ lwc1   $f16, 0x0($v1)
/* 0514 */ mul.s  $f8, $f16, $f18
/* 0518 */ lwc1   $f16, 0x284($s0)
/* 051C */ add.s  $f6, $f4, $f8
/* 0520 */ lwc1   $f4, 0x278($s0)
/* 0524 */ swc1   $f6, 0x274($s0)
/* 0528 */ lwc1   $f10, 0x0($v1)
/* 052C */ mul.s  $f18, $f10, $f16
/* 0530 */ add.s  $f8, $f4, $f18
/* 0534 */ beqz   $t7, .L560
/* 0538 */ swc1   $f8, 0x278($s0)
/* 053C */ mtc1   $zero, $f2
/* 0540 */ lwc1   $f6, 0x24($s1)
/* 0544 */ c.lt.s $f6, $f2
/* 0548 */ nop
/* 054C */ bc1fl  .L584
/* 0550 */ andi   $t8, $v0, 0x2
/* 0554 */ swc1   $f2, 0x24($s1)
/* 0558 */ b      .L580
/* 055C */ lbu    $v0, 0x297($s0)
.L560:
/* 0560 */ mtc1   $zero, $f2
/* 0564 */ lwc1   $f10, 0x24($s1)
/* 0568 */ c.lt.s $f2, $f10
/* 056C */ nop
/* 0570 */ bc1fl  .L584
/* 0574 */ andi   $t8, $v0, 0x2
/* 0578 */ swc1   $f2, 0x24($s1)
/* 057C */ lbu    $v0, 0x297($s0)
.L580:
/* 0580 */ andi   $t8, $v0, 0x2
.L584:
/* 0584 */ beql   $t8, $zero, .L5B0
/* 0588 */ lwc1   $f4, 0x2C($s1)
/* 058C */ lwc1   $f16, 0x2C($s1)
/* 0590 */ c.lt.s $f16, $f2
/* 0594 */ nop
/* 0598 */ bc1fl  .L5CC
/* 059C */ andi   $t9, $v0, 0x4
/* 05A0 */ swc1   $f2, 0x2C($s1)
/* 05A4 */ b      .L5C8
/* 05A8 */ lbu    $v0, 0x297($s0)
/* 05AC */ lwc1   $f4, 0x2C($s1)
.L5B0:
/* 05B0 */ c.lt.s $f2, $f4
/* 05B4 */ nop
/* 05B8 */ bc1fl  .L5CC
/* 05BC */ andi   $t9, $v0, 0x4
/* 05C0 */ swc1   $f2, 0x2C($s1)
/* 05C4 */ lbu    $v0, 0x297($s0)
.L5C8:
/* 05C8 */ andi   $t9, $v0, 0x4
.L5CC:
/* 05CC */ beql   $t9, $zero, .L5F8
/* 05D0 */ lwc1   $f8, 0x270($s0)
/* 05D4 */ lwc1   $f18, 0x270($s0)
/* 05D8 */ c.lt.s $f18, $f2
/* 05DC */ nop
/* 05E0 */ bc1fl  .L614
/* 05E4 */ andi   $t0, $v0, 0x8
/* 05E8 */ swc1   $f2, 0x270($s0)
/* 05EC */ b      .L610
/* 05F0 */ lbu    $v0, 0x297($s0)
/* 05F4 */ lwc1   $f8, 0x270($s0)
.L5F8:
/* 05F8 */ c.lt.s $f2, $f8
/* 05FC */ nop
/* 0600 */ bc1fl  .L614
/* 0604 */ andi   $t0, $v0, 0x8
/* 0608 */ swc1   $f2, 0x270($s0)
/* 060C */ lbu    $v0, 0x297($s0)
.L610:
/* 0610 */ andi   $t0, $v0, 0x8
.L614:
/* 0614 */ beql   $t0, $zero, .L640
/* 0618 */ lwc1   $f10, 0x274($s0)
/* 061C */ lwc1   $f6, 0x274($s0)
/* 0620 */ c.lt.s $f6, $f2
/* 0624 */ nop
/* 0628 */ bc1fl  .L65C
/* 062C */ andi   $t1, $v0, 0x10
/* 0630 */ swc1   $f2, 0x274($s0)
/* 0634 */ b      .L658
/* 0638 */ lbu    $v0, 0x297($s0)
/* 063C */ lwc1   $f10, 0x274($s0)
.L640:
/* 0640 */ c.lt.s $f2, $f10
/* 0644 */ nop
/* 0648 */ bc1fl  .L65C
/* 064C */ andi   $t1, $v0, 0x10
/* 0650 */ swc1   $f2, 0x274($s0)
/* 0654 */ lbu    $v0, 0x297($s0)
.L658:
/* 0658 */ andi   $t1, $v0, 0x10
.L65C:
/* 065C */ beql   $t1, $zero, .L684
/* 0660 */ lwc1   $f4, 0x278($s0)
/* 0664 */ lwc1   $f16, 0x278($s0)
/* 0668 */ c.lt.s $f16, $f2
/* 066C */ nop
/* 0670 */ bc1fl  .L69C
/* 0674 */ lwc1   $f18, 0x24($s1)
/* 0678 */ b      .L698
/* 067C */ swc1   $f2, 0x278($s0)
/* 0680 */ lwc1   $f4, 0x278($s0)
.L684:
/* 0684 */ c.lt.s $f2, $f4
/* 0688 */ nop
/* 068C */ bc1fl  .L69C
/* 0690 */ lwc1   $f18, 0x24($s1)
/* 0694 */ swc1   $f2, 0x278($s0)
.L698:
/* 0698 */ lwc1   $f18, 0x24($s1)
.L69C:
/* 069C */ lwc1   $f8, 0x0($v1)
/* 06A0 */ lwc1   $f10, 0xC($s1)
/* 06A4 */ lwc1   $f4, 0x28($s1)
/* 06A8 */ mul.s  $f6, $f18, $f8
/* 06AC */ lh     $t2, 0x0($s1)
/* 06B0 */ lh     $t5, 0x2($s1)
/* 06B4 */ lh     $t8, 0x4($s1)
/* 06B8 */ add.s  $f16, $f10, $f6
/* 06BC */ lwc1   $f10, 0x10($s1)
/* 06C0 */ swc1   $f16, 0xC($s1)
/* 06C4 */ lwc1   $f18, 0x0($v1)
/* 06C8 */ lwc1   $f16, 0x2C($s1)
/* 06CC */ mul.s  $f8, $f4, $f18
/* 06D0 */ add.s  $f6, $f10, $f8
/* 06D4 */ lwc1   $f10, 0x14($s1)
/* 06D8 */ swc1   $f6, 0x10($s1)
/* 06DC */ lwc1   $f4, 0x0($v1)
/* 06E0 */ mul.s  $f18, $f16, $f4
/* 06E4 */ add.s  $f8, $f10, $f18
/* 06E8 */ mtc1   $t2, $f10
/* 06EC */ swc1   $f8, 0x14($s1)
/* 06F0 */ lwc1   $f16, 0x0($v1)
/* 06F4 */ lwc1   $f6, 0x270($s0)
/* 06F8 */ cvt.s.w $f18, $f10
/* 06FC */ mul.s  $f4, $f6, $f16
/* 0700 */ add.s  $f8, $f18, $f4
/* 0704 */ mtc1   $t5, $f4
/* 0708 */ trunc.w.s $f6, $f8
/* 070C */ cvt.s.w $f8, $f4
/* 0710 */ mfc1   $t4, $f6
/* 0714 */ nop
/* 0718 */ sh     $t4, 0x0($s1)
/* 071C */ lwc1   $f10, 0x0($v1)
/* 0720 */ lwc1   $f16, 0x274($s0)
/* 0724 */ mul.s  $f18, $f16, $f10
/* 0728 */ add.s  $f6, $f8, $f18
/* 072C */ mtc1   $t8, $f18
/* 0730 */ trunc.w.s $f16, $f6
/* 0734 */ cvt.s.w $f6, $f18
/* 0738 */ mfc1   $t7, $f16
/* 073C */ nop
/* 0740 */ sh     $t7, 0x2($s1)
/* 0744 */ lwc1   $f4, 0x0($v1)
/* 0748 */ lwc1   $f10, 0x278($s0)
/* 074C */ mul.s  $f8, $f10, $f4
/* 0750 */ add.s  $f16, $f6, $f8
/* 0754 */ trunc.w.s $f10, $f16
/* 0758 */ mfc1   $t0, $f10
/* 075C */ nop
/* 0760 */ sh     $t0, 0x4($s1)
/* 0764 */ lbu    $t1, 0x3C($a3)
/* 0768 */ andi   $t2, $t1, 0x2
/* 076C */ beql   $t2, $zero, .L99C
/* 0770 */ lbu    $t1, 0x3C($a3)
/* 0774 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 0778 */ sw     $a3, 0xA0($sp)
/* 077C */ or     $a0, $s1, $zero
/* 0780 */ lw     $t3, 0x0($t3)
/* 0784 */ or     $a1, $s0, $zero
/* 0788 */ lw     $a2, 0x0($v1)
/* 078C */ lw     $t4, 0x0($t3)
/* 0790 */ lw     $t9, 0x10($t4)  # gDLL_objcollide[3]
/* 0794 */ jalr   $t9
/* 0798 */ nop
/* 079C */ lw     $gp, 0x28($sp)
/* 07A0 */ or     $a0, $s1, $zero
/* 07A4 */ or     $a1, $s0, $zero
/* 07A8 */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 07AC */ lw     $t5, 0x0($t5)
/* 07B0 */ lw     $t6, 0x0($t5)
/* 07B4 */ lw     $t9, 0x14($t6)  # gDLL_objcollide[4]
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $gp, 0x28($sp)
/* 07C4 */ or     $a0, $s1, $zero
/* 07C8 */ or     $a1, $s0, $zero
/* 07CC */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 07D0 */ lw     $v1, GOT_D_8008C958($gp)
/* 07D4 */ lw     $t7, 0x0($t7)
/* 07D8 */ lw     $a2, 0x0($v1)
/* 07DC */ lw     $t8, 0x0($t7)
/* 07E0 */ lw     $t9, 0x18($t8)  # gDLL_objcollide[5]
/* 07E4 */ jalr   $t9
/* 07E8 */ nop
/* 07EC */ lb     $t0, 0x25D($s0)
/* 07F0 */ lw     $gp, 0x28($sp)
/* 07F4 */ lw     $a3, 0xA0($sp)
/* 07F8 */ beql   $t0, $zero, .L99C
/* 07FC */ lbu    $t1, 0x3C($a3)
/* 0800 */ lwc1   $f4, 0x24($s1)
/* 0804 */ lw     $t9, GOT_sqrtf($gp)
/* 0808 */ neg.s  $f18, $f4
/* 080C */ swc1   $f18, 0x78($sp)
/* 0810 */ lwc1   $f6, 0x28($s1)
/* 0814 */ lwc1   $f4, 0x78($sp)
/* 0818 */ neg.s  $f8, $f6
/* 081C */ mul.s  $f18, $f4, $f4
/* 0820 */ swc1   $f8, 0x7C($sp)
/* 0824 */ lwc1   $f16, 0x2C($s1)
/* 0828 */ lwc1   $f6, 0x7C($sp)
/* 082C */ sw     $a3, 0xA0($sp)
/* 0830 */ neg.s  $f10, $f16
/* 0834 */ mul.s  $f8, $f6, $f6
/* 0838 */ swc1   $f10, 0x80($sp)
/* 083C */ lwc1   $f10, 0x80($sp)
/* 0840 */ mul.s  $f4, $f10, $f10
/* 0844 */ add.s  $f16, $f18, $f8
/* 0848 */ jalr   $t9
/* 084C */ add.s  $f12, $f4, $f16
/* 0850 */ mtc1   $zero, $f2
/* 0854 */ lw     $gp, 0x28($sp)
/* 0858 */ lw     $a3, 0xA0($sp)
/* 085C */ c.eq.s $f0, $f2
/* 0860 */ lui    $at, 0x3F80
/* 0864 */ bc1tl  .L8A4
/* 0868 */ lwc1   $f18, 0x68($s0)
/* 086C */ mtc1   $at, $f6
/* 0870 */ lwc1   $f18, 0x78($sp)
/* 0874 */ lwc1   $f10, 0x7C($sp)
/* 0878 */ div.s  $f2, $f6, $f0
/* 087C */ lwc1   $f16, 0x80($sp)
/* 0880 */ mul.s  $f8, $f18, $f2
/* 0884 */ nop
/* 0888 */ mul.s  $f4, $f10, $f2
/* 088C */ nop
/* 0890 */ mul.s  $f6, $f16, $f2
/* 0894 */ swc1   $f8, 0x78($sp)
/* 0898 */ swc1   $f4, 0x7C($sp)
/* 089C */ swc1   $f6, 0x80($sp)
/* 08A0 */ lwc1   $f18, 0x68($s0)
.L8A4:
/* 08A4 */ lwc1   $f4, 0x78($sp)
/* 08A8 */ lui    $at, 0x3F40
/* 08AC */ swc1   $f18, 0x6C($sp)
/* 08B0 */ lwc1   $f8, 0x6C($s0)
/* 08B4 */ lwc1   $f16, 0x6C($sp)
/* 08B8 */ lwc1   $f18, 0x7C($sp)
/* 08BC */ swc1   $f8, 0x70($sp)
/* 08C0 */ lwc1   $f10, 0x70($s0)
/* 08C4 */ mul.s  $f6, $f4, $f16
/* 08C8 */ lwc1   $f8, 0x70($sp)
/* 08CC */ swc1   $f10, 0x74($sp)
/* 08D0 */ mul.s  $f10, $f18, $f8
/* 08D4 */ lwc1   $f8, 0x80($sp)
/* 08D8 */ lwc1   $f18, 0x74($sp)
/* 08DC */ add.s  $f4, $f6, $f10
/* 08E0 */ mul.s  $f6, $f18, $f8
/* 08E4 */ add.s  $f12, $f6, $f4
/* 08E8 */ add.s  $f2, $f12, $f12
/* 08EC */ mul.s  $f10, $f16, $f2
/* 08F0 */ swc1   $f10, 0x24($s1)
/* 08F4 */ lwc1   $f18, 0x70($sp)
/* 08F8 */ lwc1   $f16, 0x24($s1)
/* 08FC */ mul.s  $f8, $f18, $f2
/* 0900 */ swc1   $f8, 0x28($s1)
/* 0904 */ lwc1   $f6, 0x74($sp)
/* 0908 */ lwc1   $f8, 0x28($s1)
/* 090C */ mul.s  $f4, $f6, $f2
/* 0910 */ swc1   $f4, 0x2C($s1)
/* 0914 */ lwc1   $f10, 0x78($sp)
/* 0918 */ sub.s  $f18, $f16, $f10
/* 091C */ lwc1   $f16, 0x2C($s1)
/* 0920 */ swc1   $f18, 0x24($s1)
/* 0924 */ lwc1   $f6, 0x7C($sp)
/* 0928 */ sub.s  $f4, $f8, $f6
/* 092C */ swc1   $f4, 0x28($s1)
/* 0930 */ lwc1   $f8, 0x28($s1)
/* 0934 */ lwc1   $f10, 0x80($sp)
/* 0938 */ mul.s  $f6, $f8, $f0
/* 093C */ sub.s  $f18, $f16, $f10
/* 0940 */ mtc1   $at, $f16
/* 0944 */ lw     $at, GOT_ro($gp)
/* 0948 */ swc1   $f18, 0x2C($s1)
/* 094C */ lwc1   $f18, 0x24($s1)
/* 0950 */ swc1   $f6, 0x28($s1)
/* 0954 */ lwc1   $f4, 0x28($s1)
/* 0958 */ lwc1   $f6, 0x2C($s1)
/* 095C */ mul.s  $f10, $f4, $f16
/* 0960 */ nop
/* 0964 */ mul.s  $f8, $f18, $f0
/* 0968 */ nop
/* 096C */ mul.s  $f4, $f6, $f0
/* 0970 */ swc1   $f10, 0x28($s1)
/* 0974 */ lwc1   $f2, %lo(ro_0)($at)
/* 0978 */ swc1   $f8, 0x24($s1)
/* 097C */ lwc1   $f16, 0x24($s1)
/* 0980 */ swc1   $f4, 0x2C($s1)
/* 0984 */ mul.s  $f10, $f16, $f2
/* 0988 */ lwc1   $f18, 0x2C($s1)
/* 098C */ mul.s  $f8, $f18, $f2
/* 0990 */ swc1   $f10, 0x24($s1)
/* 0994 */ swc1   $f8, 0x2C($s1)
/* 0998 */ lbu    $t1, 0x3C($a3)
.L99C:
/* 099C */ andi   $t2, $t1, 0x4
/* 09A0 */ beql   $t2, $zero, .LA88
/* 09A4 */ lw     $ra, 0x2C($sp)
/* 09A8 */ lbu    $t3, 0x36($s1)
/* 09AC */ addiu  $at, $zero, 0xFF
/* 09B0 */ bnel   $t3, $at, .LA88
/* 09B4 */ lw     $ra, 0x2C($sp)
/* 09B8 */ lwc1   $f6, 0xC($s1)
/* 09BC */ lwc1   $f4, 0x80($s1)
/* 09C0 */ lwc1   $f16, 0x10($s1)
/* 09C4 */ lwc1   $f10, 0x84($s1)
/* 09C8 */ lwc1   $f18, 0x14($s1)
/* 09CC */ lwc1   $f8, 0x88($s1)
/* 09D0 */ sub.s  $f2, $f6, $f4
/* 09D4 */ or     $s0, $zero, $zero
/* 09D8 */ sub.s  $f12, $f16, $f10
/* 09DC */ swc1   $f2, 0x94($sp)
/* 09E0 */ sub.s  $f14, $f18, $f8
/* 09E4 */ swc1   $f12, 0x90($sp)
/* 09E8 */ swc1   $f14, 0x8C($sp)
.L9EC:
/* 09EC */ mtc1   $s0, $f6
/* 09F0 */ lui    $at, 0x3F00
/* 09F4 */ mtc1   $at, $f16
/* 09F8 */ cvt.s.w $f4, $f6
/* 09FC */ lwc1   $f2, 0x94($sp)
/* 0A00 */ lwc1   $f10, 0x80($s1)
/* 0A04 */ lwc1   $f12, 0x90($sp)
/* 0A08 */ lwc1   $f14, 0x8C($sp)
/* 0A0C */ lw     $t5, GOT_gDLL_partfx($gp)
/* 0A10 */ mul.s  $f0, $f4, $f16
/* 0A14 */ addiu  $t4, $zero, -0x1
/* 0A18 */ lw     $t5, 0x0($t5)
/* 0A1C */ lui    $a3, 0x20
/* 0A20 */ ori    $a3, $a3, 0x1
/* 0A24 */ or     $a0, $s1, $zero
/* 0A28 */ addiu  $a1, $zero, 0x3E8
/* 0A2C */ mul.s  $f18, $f2, $f0
/* 0A30 */ addiu  $a2, $sp, 0x44
/* 0A34 */ mul.s  $f4, $f12, $f0
/* 0A38 */ add.s  $f8, $f10, $f18
/* 0A3C */ mul.s  $f18, $f14, $f0
/* 0A40 */ swc1   $f8, 0x50($sp)
/* 0A44 */ lwc1   $f6, 0x84($s1)
/* 0A48 */ add.s  $f16, $f6, $f4
/* 0A4C */ swc1   $f16, 0x54($sp)
/* 0A50 */ lwc1   $f10, 0x88($s1)
/* 0A54 */ sw     $zero, 0x14($sp)
/* 0A58 */ sw     $t4, 0x10($sp)
/* 0A5C */ add.s  $f8, $f10, $f18
/* 0A60 */ swc1   $f8, 0x58($sp)
/* 0A64 */ lw     $t6, 0x0($t5)
/* 0A68 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0A6C */ jalr   $t9
/* 0A70 */ nop
/* 0A74 */ addiu  $s0, $s0, 0x1
/* 0A78 */ addiu  $at, $zero, 0x2
/* 0A7C */ bne    $s0, $at, .L9EC
/* 0A80 */ lw     $gp, 0x28($sp)
.LA84:
/* 0A84 */ lw     $ra, 0x2C($sp)
.LA88:
/* 0A88 */ lw     $s0, 0x20($sp)
/* 0A8C */ lw     $s1, 0x24($sp)
/* 0A90 */ jr     $ra
/* 0A94 */ addiu  $sp, $sp, 0xA8

# export 2
glabel DIMBossIceSmash_update
/* 0A98 */ sw     $a0, 0x0($sp)
/* 0A9C */ jr     $ra
/* 0AA0 */ nop

# export 3
glabel DIMBossIceSmash_print
/* 0AA4 */ lui    $gp, 0x0
/* 0AA8 */ ori    $gp, $gp, 0x0
/* 0AAC */ nop
/* 0AB0 */ addiu  $sp, $sp, -0x28
/* 0AB4 */ sw     $ra, 0x24($sp)
/* 0AB8 */ sw     $gp, 0x20($sp)
/* 0ABC */ lb     $t6, 0x3F($sp)
/* 0AC0 */ lw     $t7, 0x38($sp)
/* 0AC4 */ lui    $at, 0x3F80
/* 0AC8 */ beql   $t6, $zero, .LAEC
/* 0ACC */ lw     $ra, 0x24($sp)
/* 0AD0 */ lw     $t9, GOT_objDrawModel($gp)
/* 0AD4 */ mtc1   $at, $f18
/* 0AD8 */ sw     $t7, 0x10($sp)
/* 0ADC */ jalr   $t9
/* 0AE0 */ swc1   $f18, 0x14($sp)
/* 0AE4 */ lw     $gp, 0x20($sp)
/* 0AE8 */ lw     $ra, 0x24($sp)
.LAEC:
/* 0AEC */ addiu  $sp, $sp, 0x28
/* 0AF0 */ jr     $ra
/* 0AF4 */ nop

# export 4
glabel DIMBossIceSmash_free
/* 0AF8 */ lui    $gp, 0x0
/* 0AFC */ ori    $gp, $gp, 0x0
/* 0B00 */ nop
/* 0B04 */ addiu  $sp, $sp, -0x20
/* 0B08 */ sw     $ra, 0x1C($sp)
/* 0B0C */ sw     $gp, 0x18($sp)
/* 0B10 */ sw     $a1, 0x24($sp)
/* 0B14 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0B18 */ lw     $t6, 0x0($t6)
/* 0B1C */ lw     $t7, 0x0($t6)
/* 0B20 */ lw     $t9, 0x14($t7)  # gDLL_expgfx[4]
/* 0B24 */ jalr   $t9
/* 0B28 */ nop
/* 0B2C */ lw     $gp, 0x18($sp)
/* 0B30 */ lw     $ra, 0x1C($sp)
/* 0B34 */ addiu  $sp, $sp, 0x20
/* 0B38 */ jr     $ra
/* 0B3C */ nop

# export 5
glabel DIMBossIceSmash_getModelFlags
/* 0B40 */ lw     $v1, 0x4C($a0)
/* 0B44 */ lbu    $v0, 0x18($v1)
/* 0B48 */ sll    $t6, $v0, 11
/* 0B4C */ ori    $v0, $t6, 0x400
/* 0B50 */ jr     $ra
/* 0B54 */ nop

# export 6
glabel DIMBossIceSmash_getStateSize
/* 0B58 */ sw     $a0, 0x0($sp)
/* 0B5C */ sw     $a1, 0x4($sp)
/* 0B60 */ addiu  $v0, $zero, 0x298
/* 0B64 */ jr     $ra
/* 0B68 */ nop

# place relative to a parent point, speed, turn and acceleration from the placement
glabel DIMBossIceSmash_start
/* 0B6C */ lui    $gp, 0x0
/* 0B70 */ ori    $gp, $gp, 0x0
/* 0B74 */ nop
/* 0B78 */ addiu  $sp, $sp, -0x30
/* 0B7C */ sw     $ra, 0x1C($sp)
/* 0B80 */ sw     $gp, 0x18($sp)
/* 0B84 */ lwc1   $f0, 0x8($a0)
/* 0B88 */ lwc1   $f6, 0x264($a1)
/* 0B8C */ lwc1   $f4, 0x8($a2)
/* 0B90 */ mul.s  $f8, $f6, $f0
/* 0B94 */ add.s  $f10, $f4, $f8
/* 0B98 */ swc1   $f10, 0xC($a0)
/* 0B9C */ lwc1   $f4, 0x268($a1)
/* 0BA0 */ lwc1   $f6, 0xC($a2)
/* 0BA4 */ mul.s  $f8, $f4, $f0
/* 0BA8 */ add.s  $f10, $f6, $f8
/* 0BAC */ swc1   $f10, 0x10($a0)
/* 0BB0 */ lwc1   $f6, 0x26C($a1)
/* 0BB4 */ lwc1   $f4, 0x10($a2)
/* 0BB8 */ mul.s  $f8, $f6, $f0
/* 0BBC */ add.s  $f10, $f4, $f8
/* 0BC0 */ swc1   $f10, 0x14($a0)
/* 0BC4 */ lh     $t6, 0x1A($a2)
/* 0BC8 */ sh     $t6, 0x0($a0)
/* 0BCC */ lh     $t7, 0x1C($a2)
/* 0BD0 */ sh     $t7, 0x2($a0)
/* 0BD4 */ lh     $t8, 0x1E($a2)
/* 0BD8 */ sh     $t8, 0x4($a0)
/* 0BDC */ lbu    $t9, 0x3C($a2)
/* 0BE0 */ andi   $t0, $t9, 0x1
/* 0BE4 */ beql   $t0, $zero, .LCD8
/* 0BE8 */ lh     $t5, 0x20($a2)
/* 0BEC */ lh     $t1, 0x20($a2)
/* 0BF0 */ lh     $t2, 0x42($a2)
/* 0BF4 */ lh     $t3, 0x44($a2)
/* 0BF8 */ mtc1   $t1, $f6
/* 0BFC */ mtc1   $t2, $f10
/* 0C00 */ lwc1   $f8, 0xC($a0)
/* 0C04 */ cvt.s.w $f4, $f6
/* 0C08 */ lui    $at, 0x42C8
/* 0C0C */ mtc1   $at, $f0
/* 0C10 */ lh     $t4, 0x46($a2)
/* 0C14 */ lw     $t9, GOT_sqrtf($gp)
/* 0C18 */ cvt.s.w $f6, $f10
/* 0C1C */ mtc1   $t3, $f10
/* 0C20 */ div.s  $f18, $f4, $f0
/* 0C24 */ lwc1   $f4, 0x10($a0)
/* 0C28 */ sub.s  $f2, $f8, $f6
/* 0C2C */ lwc1   $f6, 0x14($a0)
/* 0C30 */ sw     $a2, 0x38($sp)
/* 0C34 */ cvt.s.w $f8, $f10
/* 0C38 */ mtc1   $t4, $f10
/* 0C3C */ swc1   $f2, 0x2C($sp)
/* 0C40 */ sw     $a1, 0x34($sp)
/* 0C44 */ sw     $a0, 0x30($sp)
/* 0C48 */ sub.s  $f14, $f4, $f8
/* 0C4C */ mul.s  $f8, $f2, $f2
/* 0C50 */ swc1   $f18, 0x20($sp)
/* 0C54 */ swc1   $f14, 0x28($sp)
/* 0C58 */ cvt.s.w $f4, $f10
/* 0C5C */ mul.s  $f10, $f14, $f14
/* 0C60 */ sub.s  $f16, $f6, $f4
/* 0C64 */ add.s  $f6, $f8, $f10
/* 0C68 */ mul.s  $f4, $f16, $f16
/* 0C6C */ swc1   $f16, 0x24($sp)
/* 0C70 */ jalr   $t9
/* 0C74 */ add.s  $f12, $f6, $f4
/* 0C78 */ mtc1   $zero, $f12
/* 0C7C */ lw     $gp, 0x18($sp)
/* 0C80 */ lw     $a0, 0x30($sp)
/* 0C84 */ c.eq.s $f0, $f12
/* 0C88 */ lw     $a1, 0x34($sp)
/* 0C8C */ lw     $a2, 0x38($sp)
/* 0C90 */ lwc1   $f2, 0x2C($sp)
/* 0C94 */ lwc1   $f14, 0x28($sp)
/* 0C98 */ lwc1   $f16, 0x24($sp)
/* 0C9C */ bc1t   .LCB0
/* 0CA0 */ lwc1   $f18, 0x20($sp)
/* 0CA4 */ div.s  $f2, $f2, $f0
/* 0CA8 */ div.s  $f14, $f14, $f0
/* 0CAC */ div.s  $f16, $f16, $f0
.LCB0:
/* 0CB0 */ mul.s  $f8, $f18, $f2
/* 0CB4 */ nop
/* 0CB8 */ mul.s  $f10, $f18, $f14
/* 0CBC */ nop
/* 0CC0 */ mul.s  $f6, $f18, $f16
/* 0CC4 */ swc1   $f8, 0x24($a0)
/* 0CC8 */ swc1   $f10, 0x28($a0)
/* 0CCC */ b      .LD24
/* 0CD0 */ swc1   $f6, 0x2C($a0)
/* 0CD4 */ lh     $t5, 0x20($a2)
.LCD8:
/* 0CD8 */ lui    $at, 0x42C8
/* 0CDC */ mtc1   $at, $f0
/* 0CE0 */ mtc1   $t5, $f4
/* 0CE4 */ mtc1   $zero, $f12
/* 0CE8 */ cvt.s.w $f8, $f4
/* 0CEC */ div.s  $f10, $f8, $f0
/* 0CF0 */ swc1   $f10, 0x24($a0)
/* 0CF4 */ lh     $t6, 0x22($a2)
/* 0CF8 */ mtc1   $t6, $f6
/* 0CFC */ nop
/* 0D00 */ cvt.s.w $f4, $f6
/* 0D04 */ div.s  $f8, $f4, $f0
/* 0D08 */ swc1   $f8, 0x28($a0)
/* 0D0C */ lh     $t7, 0x24($a2)
/* 0D10 */ mtc1   $t7, $f10
/* 0D14 */ nop
/* 0D18 */ cvt.s.w $f6, $f10
/* 0D1C */ div.s  $f4, $f6, $f0
/* 0D20 */ swc1   $f4, 0x2C($a0)
.LD24:
/* 0D24 */ lh     $t8, 0x2C($a2)
/* 0D28 */ mtc1   $t8, $f8
/* 0D2C */ nop
/* 0D30 */ cvt.s.w $f10, $f8
/* 0D34 */ swc1   $f10, 0x270($a1)
/* 0D38 */ lh     $t9, 0x2E($a2)
/* 0D3C */ mtc1   $t9, $f6
/* 0D40 */ nop
/* 0D44 */ cvt.s.w $f4, $f6
/* 0D48 */ swc1   $f4, 0x274($a1)
/* 0D4C */ lh     $t0, 0x30($a2)
/* 0D50 */ mtc1   $t0, $f8
/* 0D54 */ nop
/* 0D58 */ cvt.s.w $f10, $f8
/* 0D5C */ swc1   $f10, 0x278($a1)
/* 0D60 */ lwc1   $f6, 0x24($a0)
/* 0D64 */ c.lt.s $f12, $f6
/* 0D68 */ nop
/* 0D6C */ bc1fl  .LD84
/* 0D70 */ lwc1   $f4, 0x2C($a0)
/* 0D74 */ lbu    $t1, 0x297($a1)
/* 0D78 */ ori    $t2, $t1, 0x1
/* 0D7C */ sb     $t2, 0x297($a1)
/* 0D80 */ lwc1   $f4, 0x2C($a0)
.LD84:
/* 0D84 */ c.lt.s $f12, $f4
/* 0D88 */ nop
/* 0D8C */ bc1fl  .LDA4
/* 0D90 */ lwc1   $f8, 0x270($a1)
/* 0D94 */ lbu    $t3, 0x297($a1)
/* 0D98 */ ori    $t4, $t3, 0x2
/* 0D9C */ sb     $t4, 0x297($a1)
/* 0DA0 */ lwc1   $f8, 0x270($a1)
.LDA4:
/* 0DA4 */ c.lt.s $f12, $f8
/* 0DA8 */ nop
/* 0DAC */ bc1fl  .LDC4
/* 0DB0 */ lwc1   $f10, 0x274($a1)
/* 0DB4 */ lbu    $t5, 0x297($a1)
/* 0DB8 */ ori    $t6, $t5, 0x4
/* 0DBC */ sb     $t6, 0x297($a1)
/* 0DC0 */ lwc1   $f10, 0x274($a1)
.LDC4:
/* 0DC4 */ c.lt.s $f12, $f10
/* 0DC8 */ nop
/* 0DCC */ bc1fl  .LDE4
/* 0DD0 */ lwc1   $f6, 0x278($a1)
/* 0DD4 */ lbu    $t7, 0x297($a1)
/* 0DD8 */ ori    $t8, $t7, 0x8
/* 0DDC */ sb     $t8, 0x297($a1)
/* 0DE0 */ lwc1   $f6, 0x278($a1)
.LDE4:
/* 0DE4 */ c.lt.s $f12, $f6
/* 0DE8 */ nop
/* 0DEC */ bc1fl  .LE04
/* 0DF0 */ lh     $t1, 0x32($a2)
/* 0DF4 */ lbu    $t9, 0x297($a1)
/* 0DF8 */ ori    $t0, $t9, 0x10
/* 0DFC */ sb     $t0, 0x297($a1)
/* 0E00 */ lh     $t1, 0x32($a2)
.LE04:
/* 0E04 */ lui    $at, 0x4120
/* 0E08 */ mtc1   $at, $f0
/* 0E0C */ mtc1   $t1, $f4
/* 0E10 */ lui    $at, 0x447A
/* 0E14 */ mtc1   $at, $f2
/* 0E18 */ cvt.s.w $f8, $f4
/* 0E1C */ div.s  $f10, $f8, $f0
/* 0E20 */ swc1   $f10, 0x27C($a1)
/* 0E24 */ lh     $t2, 0x34($a2)
/* 0E28 */ mtc1   $t2, $f6
/* 0E2C */ nop
/* 0E30 */ cvt.s.w $f4, $f6
/* 0E34 */ div.s  $f8, $f4, $f0
/* 0E38 */ swc1   $f8, 0x280($a1)
/* 0E3C */ lh     $t3, 0x36($a2)
/* 0E40 */ mtc1   $t3, $f10
/* 0E44 */ nop
/* 0E48 */ cvt.s.w $f6, $f10
/* 0E4C */ div.s  $f4, $f6, $f0
/* 0E50 */ swc1   $f4, 0x284($a1)
/* 0E54 */ lh     $t4, 0x26($a2)
/* 0E58 */ mtc1   $t4, $f8
/* 0E5C */ nop
/* 0E60 */ cvt.s.w $f10, $f8
/* 0E64 */ div.s  $f6, $f10, $f2
/* 0E68 */ swc1   $f6, 0x288($a1)
/* 0E6C */ lh     $t5, 0x28($a2)
/* 0E70 */ mtc1   $t5, $f4
/* 0E74 */ nop
/* 0E78 */ cvt.s.w $f8, $f4
/* 0E7C */ div.s  $f10, $f8, $f2
/* 0E80 */ swc1   $f10, 0x28C($a1)
/* 0E84 */ lh     $t6, 0x2A($a2)
/* 0E88 */ sh     $zero, 0x294($a1)
/* 0E8C */ mtc1   $t6, $f6
/* 0E90 */ nop
/* 0E94 */ cvt.s.w $f4, $f6
/* 0E98 */ div.s  $f8, $f4, $f2
/* 0E9C */ swc1   $f8, 0x290($a1)
/* 0EA0 */ lw     $ra, 0x1C($sp)
/* 0EA4 */ jr     $ra
/* 0EA8 */ addiu  $sp, $sp, 0x30
/* 0EAC */ nop

dll_rodata
ro_0:
    .asciz "?fff"
    .balign 4
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_C:
    .word 0x40800000  # 4f

dll_bss
bss_0: .space 0x10
