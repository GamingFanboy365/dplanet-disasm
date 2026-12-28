# DLL 445 (id 0x80EC): MMP_moonrock (objects: MMP_moonrock)
# text 0xBC0, rodata 0x10, data 0x0, bss 0x20
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   MMP_moonrock_ctor
dll_dtor   MMP_moonrock_dtor
dll_export MMP_moonrock_setup  # 0
dll_export MMP_moonrock_control  # 1
dll_export MMP_moonrock_update  # 2
dll_export MMP_moonrock_print  # 3
dll_export MMP_moonrock_free  # 4
dll_export MMP_moonrock_getModelFlags  # 5
dll_export MMP_moonrock_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_carryable, 0x14
got_import gDLL_amsfx, 0x18
got_import D_8008C958, 0x1C
got_import objMove, 0x20
got_import sinCosF_A, 0x24
got_import gDLL_partfx, 0x28
got_import objDrawModel, 0x2C
got_import objGetList, 0x30
got_import vec3fDistance, 0x34
got_import bitTableSet, 0x38
got_import mapSaveObjectPosition, 0x3C
got_import objGetGroup, 0x40
got_import vec3fDistanceXZ, 0x44
dll_gp_relocs
    .word MMP_moonrock_setup
    .word MMP_moonrock_control
    .word MMP_moonrock_print
    .word MMP_moonrock_free
    .word MMP_moonrock_setOnGeyser
    .word MMP_moonrock_checkOtherRock
dll_data_relocs
dll_got_end

dll_text

glabel MMP_moonrock_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MMP_moonrock_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MMP_moonrock_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ or     $a3, $a0, $zero
/* 003C */ lhu    $t6, 0xB0($a3)
/* 0040 */ lw     $s0, 0xB8($a3)
/* 0044 */ ori    $t7, $t6, 0x2000
/* 0048 */ sh     $t7, 0xB0($a3)
/* 004C */ sb     $zero, 0xA($s0)
/* 0050 */ lw     $t9, GOT_bitTableGet($gp)
/* 0054 */ lh     $a0, 0x1A($a1)
/* 0058 */ sw     $a3, 0x20($sp)
/* 005C */ jalr   $t9
/* 0060 */ nop
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ lw     $a3, 0x20($sp)
/* 006C */ andi   $t8, $v0, 0xFF
/* 0070 */ beqz   $t8, .LA8
/* 0074 */ sb     $v0, 0xB($s0)
/* 0078 */ lw     $t9, GOT_gDLL_carryable($gp)
/* 007C */ sw     $a3, 0x20($sp)
/* 0080 */ or     $a0, $s0, $zero
/* 0084 */ lw     $t9, 0x0($t9)
/* 0088 */ or     $a1, $zero, $zero
/* 008C */ lw     $t0, 0x0($t9)
/* 0090 */ lw     $t9, 0x20($t0)  # gDLL_carryable[7]
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ b      .LD4
/* 00A4 */ lw     $a3, 0x20($sp)
.LA8:
/* 00A8 */ lw     $t1, GOT_gDLL_carryable($gp)
/* 00AC */ sw     $a3, 0x20($sp)
/* 00B0 */ or     $a0, $s0, $zero
/* 00B4 */ lw     $t1, 0x0($t1)
/* 00B8 */ addiu  $a1, $zero, 0x1
/* 00BC */ lw     $t2, 0x0($t1)
/* 00C0 */ lw     $t9, 0x20($t2)  # gDLL_carryable[7]
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ lw     $a3, 0x20($sp)
.LD4:
/* 00D4 */ lwc1   $f0, 0x10($a3)
/* 00D8 */ lw     $t3, GOT_gDLL_carryable($gp)
/* 00DC */ or     $a0, $a3, $zero
/* 00E0 */ swc1   $f0, 0x10($s0)
/* 00E4 */ swc1   $f0, 0x14($s0)
/* 00E8 */ lw     $t3, 0x0($t3)
/* 00EC */ lw     $a1, 0xB8($a3)
/* 00F0 */ addiu  $a2, $zero, 0x32
/* 00F4 */ lw     $t4, 0x0($t3)
/* 00F8 */ lw     $t9, 0x4($t4)  # gDLL_carryable[0]
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ lw     $ra, 0x1C($sp)
/* 010C */ lw     $s0, 0x14($sp)
/* 0110 */ addiu  $sp, $sp, 0x20
/* 0114 */ jr     $ra
/* 0118 */ nop

# export 1
glabel MMP_moonrock_control
/* 011C */ lui    $gp, 0x0
/* 0120 */ ori    $gp, $gp, 0x0
/* 0124 */ nop
/* 0128 */ addiu  $sp, $sp, -0x58
/* 012C */ sw     $s1, 0x2C($sp)
/* 0130 */ or     $s1, $a0, $zero
/* 0134 */ sw     $ra, 0x34($sp)
/* 0138 */ sw     $gp, 0x30($sp)
/* 013C */ sw     $s0, 0x28($sp)
/* 0140 */ lw     $t6, GOT_gDLL_carryable($gp)
/* 0144 */ lw     $a1, 0xB8($s1)
/* 0148 */ or     $a0, $s1, $zero
/* 014C */ lw     $t6, 0x0($t6)
/* 0150 */ or     $s0, $a1, $zero
/* 0154 */ lw     $t7, 0x0($t6)
/* 0158 */ lw     $t9, 0x8($t7)  # gDLL_carryable[1]
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ beqz   $v0, .L1CC
/* 0168 */ lw     $gp, 0x30($sp)
/* 016C */ lw     $t9, GOT_text($gp)
/* 0170 */ or     $a0, $s1, $zero
/* 0174 */ addiu  $t9, $t9, %lo(MMP_moonrock_checkOtherRock)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lbu    $v0, 0xA($s0)
/* 0184 */ lw     $gp, 0x30($sp)
/* 0188 */ andi   $t8, $v0, 0x2
/* 018C */ beql   $t8, $zero, .L1C4
/* 0190 */ ori    $t2, $v0, 0x1
/* 0194 */ lw     $t9, GOT_text($gp)
/* 0198 */ or     $a0, $s1, $zero
/* 019C */ or     $a1, $zero, $zero
/* 01A0 */ addiu  $t9, $t9, %lo(MMP_moonrock_setOnGeyser)
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lbu    $t0, 0xA($s0)
/* 01B0 */ lw     $gp, 0x30($sp)
/* 01B4 */ andi   $t1, $t0, 0xFFFD
/* 01B8 */ sb     $t1, 0xA($s0)
/* 01BC */ andi   $v0, $t1, 0xFF
/* 01C0 */ ori    $t2, $v0, 0x1
.L1C4:
/* 01C4 */ b      .L50C
/* 01C8 */ sb     $t2, 0xA($s0)
.L1CC:
/* 01CC */ lbu    $v0, 0xA($s0)
/* 01D0 */ andi   $t3, $v0, 0x1
/* 01D4 */ beql   $t3, $zero, .L20C
/* 01D8 */ lbu    $v1, 0xB($s0)
/* 01DC */ lw     $t9, GOT_text($gp)
/* 01E0 */ or     $a0, $s1, $zero
/* 01E4 */ addiu  $a1, $zero, 0x1
/* 01E8 */ addiu  $t9, $t9, %lo(MMP_moonrock_setOnGeyser)
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lbu    $t4, 0xA($s0)
/* 01F8 */ lw     $gp, 0x30($sp)
/* 01FC */ andi   $t5, $t4, 0xFFFE
/* 0200 */ sb     $t5, 0xA($s0)
/* 0204 */ andi   $v0, $t5, 0xFF
/* 0208 */ lbu    $v1, 0xB($s0)
.L20C:
/* 020C */ ori    $t6, $v0, 0x2
/* 0210 */ sb     $t6, 0xA($s0)
/* 0214 */ beqz   $v1, .L50C
/* 0218 */ addiu  $at, $zero, 0x3
/* 021C */ beq    $v1, $at, .L234
/* 0220 */ addiu  $at, $zero, 0x4
/* 0224 */ beq    $v1, $at, .L234
/* 0228 */ addiu  $at, $zero, 0x6
/* 022C */ bnel   $v1, $at, .L254
/* 0230 */ sb     $zero, 0xC($s0)
.L234:
/* 0234 */ lw     $t9, GOT_bitTableGet($gp)
/* 0238 */ addiu  $a0, $zero, 0x894
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x30($sp)
/* 0248 */ b      .L254
/* 024C */ sb     $v0, 0xC($s0)
/* 0250 */ sb     $zero, 0xC($s0)
.L254:
/* 0254 */ lbu    $t7, 0xC($s0)
/* 0258 */ beql   $t7, $zero, .L274
/* 025C */ lbu    $t0, 0xAF($s1)
/* 0260 */ lbu    $t9, 0xAF($s1)
/* 0264 */ ori    $t8, $t9, 0x8
/* 0268 */ b      .L27C
/* 026C */ sb     $t8, 0xAF($s1)
/* 0270 */ lbu    $t0, 0xAF($s1)
.L274:
/* 0274 */ andi   $t1, $t0, 0xFFF7
/* 0278 */ sb     $t1, 0xAF($s1)
.L27C:
/* 027C */ lhu    $a0, 0x1E($s0)
/* 0280 */ bnez   $a0, .L2C8
/* 0284 */ nop
/* 0288 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 028C */ sw     $zero, 0x10($sp)
/* 0290 */ sw     $zero, 0x14($sp)
/* 0294 */ lw     $t2, 0x0($t2)
/* 0298 */ sw     $zero, 0x18($sp)
/* 029C */ or     $a0, $s1, $zero
/* 02A0 */ lw     $t3, 0x0($t2)
/* 02A4 */ addiu  $a1, $zero, 0xAF7
/* 02A8 */ addiu  $a2, $zero, 0x1
/* 02AC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 02B0 */ or     $a3, $zero, $zero
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x30($sp)
/* 02C0 */ sh     $v0, 0x1E($s0)
/* 02C4 */ andi   $a0, $v0, 0xFFFF
.L2C8:
/* 02C8 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 02CC */ lbu    $a1, 0xC($s0)
/* 02D0 */ lw     $t6, 0x0($t6)
/* 02D4 */ sll    $t4, $a1, 5
/* 02D8 */ addiu  $a1, $t4, 0x20
/* 02DC */ lw     $t7, 0x0($t6)
/* 02E0 */ andi   $t5, $a1, 0xFF
/* 02E4 */ or     $a1, $t5, $zero
/* 02E8 */ lw     $t9, 0x14($t7)  # gDLL_amsfx[4]
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lbu    $t8, 0xC($s0)
/* 02F8 */ lw     $gp, 0x30($sp)
/* 02FC */ lui    $at, 0x4F80
/* 0300 */ mtc1   $t8, $f4
/* 0304 */ bgez   $t8, .L318
/* 0308 */ cvt.s.w $f6, $f4
/* 030C */ mtc1   $at, $f8
/* 0310 */ nop
/* 0314 */ add.s  $f6, $f6, $f8
.L318:
/* 0318 */ lui    $at, 0x41A0
/* 031C */ mtc1   $at, $f10
/* 0320 */ lwc1   $f18, 0x10($s0)
/* 0324 */ lwc1   $f4, 0x10($s1)
/* 0328 */ mul.s  $f16, $f6, $f10
/* 032C */ lw     $at, GOT_ro($gp)
/* 0330 */ lwc1   $f12, 0x28($s1)
/* 0334 */ lwc1   $f6, %lo(ro_0)($at)
/* 0338 */ add.s  $f0, $f18, $f16
/* 033C */ sub.s  $f8, $f0, $f4
/* 0340 */ mul.s  $f2, $f8, $f6
/* 0344 */ c.lt.s $f12, $f2
/* 0348 */ nop
/* 034C */ bc1f   .L368
/* 0350 */ nop
/* 0354 */ lw     $at, GOT_ro($gp)
/* 0358 */ lwc1   $f10, %lo(ro_4)($at)
/* 035C */ add.s  $f18, $f12, $f10
/* 0360 */ b      .L378
/* 0364 */ swc1   $f18, 0x28($s1)
.L368:
/* 0368 */ lw     $at, GOT_ro($gp)
/* 036C */ lwc1   $f16, %lo(ro_8)($at)
/* 0370 */ sub.s  $f4, $f12, $f16
/* 0374 */ swc1   $f4, 0x28($s1)
.L378:
/* 0378 */ lhu    $t0, 0x18($s0)
/* 037C */ lhu    $t2, 0x1A($s0)
/* 0380 */ lhu    $t4, 0x1C($s0)
/* 0384 */ lw     $at, GOT_D_8008C958($gp)
/* 0388 */ addiu  $t1, $t0, 0x1000
/* 038C */ addiu  $t3, $t2, 0xDAC
/* 0390 */ addiu  $t5, $t4, 0x800
/* 0394 */ sh     $t1, 0x18($s0)
/* 0398 */ sh     $t3, 0x1A($s0)
/* 039C */ sh     $t5, 0x1C($s0)
/* 03A0 */ lwc1   $f8, 0x28($s1)
/* 03A4 */ lwc1   $f6, 0x0($at)
/* 03A8 */ mtc1   $zero, $f0
/* 03AC */ lw     $t9, GOT_objMove($gp)
/* 03B0 */ mul.s  $f10, $f8, $f6
/* 03B4 */ mfc1   $a1, $f0
/* 03B8 */ mfc1   $a3, $f0
/* 03BC */ or     $a0, $s1, $zero
/* 03C0 */ mfc1   $a2, $f10
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x30($sp)
/* 03D0 */ lh     $a0, 0x18($s0)
/* 03D4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lwc1   $f18, 0x10($s1)
/* 03E4 */ lw     $gp, 0x30($sp)
/* 03E8 */ add.s  $f16, $f18, $f0
/* 03EC */ swc1   $f16, 0x10($s1)
/* 03F0 */ lwc1   $f4, 0x10($s1)
/* 03F4 */ lwc1   $f2, 0x10($s0)
/* 03F8 */ c.lt.s $f4, $f2
/* 03FC */ nop
/* 0400 */ bc1f   .L40C
/* 0404 */ nop
/* 0408 */ swc1   $f2, 0x10($s1)
.L40C:
/* 040C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0410 */ lh     $a0, 0x1A($s0)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lui    $at, 0x4336
/* 0420 */ mtc1   $at, $f8
/* 0424 */ lh     $t6, 0x4($s1)
/* 0428 */ lw     $gp, 0x30($sp)
/* 042C */ mul.s  $f6, $f0, $f8
/* 0430 */ trunc.w.s $f10, $f6
/* 0434 */ mfc1   $t9, $f10
/* 0438 */ nop
/* 043C */ addu   $t8, $t6, $t9
/* 0440 */ sh     $t8, 0x4($s1)
/* 0444 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0448 */ lh     $a0, 0x1C($s0)
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lui    $at, 0x4336
/* 0458 */ mtc1   $at, $f18
/* 045C */ lw     $gp, 0x30($sp)
/* 0460 */ lh     $t0, 0x2($s1)
/* 0464 */ mul.s  $f16, $f0, $f18
/* 0468 */ lui    $at, 0x3F80
/* 046C */ mtc1   $at, $f8
/* 0470 */ lw     $at, GOT_bss($gp)
/* 0474 */ lw     $t9, GOT_gDLL_partfx($gp)
/* 0478 */ addiu  $t7, $zero, -0x1
/* 047C */ addiu  $t6, $sp, 0x48
/* 0480 */ trunc.w.s $f4, $f16
/* 0484 */ lw     $a2, GOT_bss($gp)
/* 0488 */ lui    $a3, 0x20
/* 048C */ ori    $a3, $a3, 0x1
/* 0490 */ mfc1   $t2, $f4
/* 0494 */ or     $a0, $s1, $zero
/* 0498 */ addiu  $a1, $zero, 0x723
/* 049C */ addu   $t3, $t0, $t2
/* 04A0 */ sh     $t3, 0x2($s1)
/* 04A4 */ swc1   $f8, %lo(bss_8)($at)
/* 04A8 */ lwc1   $f6, 0xC($s1)
/* 04AC */ lw     $at, GOT_bss($gp)
/* 04B0 */ lw     $t9, 0x0($t9)
/* 04B4 */ addiu  $a2, $a2, %lo(bss_0)
/* 04B8 */ swc1   $f6, %lo(bss_C)($at)
/* 04BC */ lwc1   $f10, 0x10($s0)
/* 04C0 */ lw     $at, GOT_bss($gp)
/* 04C4 */ swc1   $f10, %lo(bss_10)($at)
/* 04C8 */ lwc1   $f18, 0x14($s1)
/* 04CC */ lw     $at, GOT_bss($gp)
/* 04D0 */ swc1   $f18, %lo(bss_14)($at)
/* 04D4 */ lwc1   $f4, 0x10($s0)
/* 04D8 */ lwc1   $f16, 0x10($s1)
/* 04DC */ sw     $t6, 0x14($sp)
/* 04E0 */ sw     $t7, 0x10($sp)
/* 04E4 */ sub.s  $f8, $f16, $f4
/* 04E8 */ trunc.w.s $f6, $f8
/* 04EC */ mfc1   $t5, $f6
/* 04F0 */ nop
/* 04F4 */ sw     $t5, 0x48($sp)
/* 04F8 */ lw     $t8, 0x0($t9)
/* 04FC */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lw     $gp, 0x30($sp)
.L50C:
/* 050C */ lw     $ra, 0x34($sp)
/* 0510 */ lw     $s0, 0x28($sp)
/* 0514 */ lw     $s1, 0x2C($sp)
/* 0518 */ jr     $ra
/* 051C */ addiu  $sp, $sp, 0x58

# export 2
glabel MMP_moonrock_update
/* 0520 */ sw     $a0, 0x0($sp)
/* 0524 */ jr     $ra
/* 0528 */ nop

# export 3
glabel MMP_moonrock_print
/* 052C */ lui    $gp, 0x0
/* 0530 */ ori    $gp, $gp, 0x0
/* 0534 */ nop
/* 0538 */ addiu  $sp, $sp, -0x28
/* 053C */ sw     $ra, 0x24($sp)
/* 0540 */ sw     $gp, 0x20($sp)
/* 0544 */ sw     $a0, 0x28($sp)
/* 0548 */ sw     $a1, 0x2C($sp)
/* 054C */ sw     $a2, 0x30($sp)
/* 0550 */ sw     $a3, 0x34($sp)
/* 0554 */ lw     $t6, GOT_gDLL_carryable($gp)
/* 0558 */ lw     $a0, 0x28($sp)
/* 055C */ lb     $a1, 0x3F($sp)
/* 0560 */ lw     $t6, 0x0($t6)
/* 0564 */ lw     $t7, 0x0($t6)
/* 0568 */ lw     $t9, 0xC($t7)  # gDLL_carryable[2]
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ beqz   $v0, .L5AC
/* 0578 */ lw     $gp, 0x20($sp)
/* 057C */ lw     $t9, GOT_objDrawModel($gp)
/* 0580 */ lui    $at, 0x3F80
/* 0584 */ mtc1   $at, $f4
/* 0588 */ lw     $t8, 0x38($sp)
/* 058C */ lw     $a0, 0x28($sp)
/* 0590 */ lw     $a1, 0x2C($sp)
/* 0594 */ lw     $a2, 0x30($sp)
/* 0598 */ lw     $a3, 0x34($sp)
/* 059C */ sw     $t8, 0x10($sp)
/* 05A0 */ jalr   $t9
/* 05A4 */ swc1   $f4, 0x14($sp)
/* 05A8 */ lw     $gp, 0x20($sp)
.L5AC:
/* 05AC */ lw     $ra, 0x24($sp)
/* 05B0 */ addiu  $sp, $sp, 0x28
/* 05B4 */ jr     $ra
/* 05B8 */ nop

# export 4
glabel MMP_moonrock_free
/* 05BC */ lui    $gp, 0x0
/* 05C0 */ ori    $gp, $gp, 0x0
/* 05C4 */ nop
/* 05C8 */ addiu  $sp, $sp, -0x20
/* 05CC */ sw     $ra, 0x1C($sp)
/* 05D0 */ sw     $gp, 0x18($sp)
/* 05D4 */ sw     $a1, 0x24($sp)
/* 05D8 */ lw     $t6, GOT_gDLL_carryable($gp)
/* 05DC */ lw     $t6, 0x0($t6)
/* 05E0 */ lw     $t7, 0x0($t6)
/* 05E4 */ lw     $t9, 0x10($t7)  # gDLL_carryable[3]
/* 05E8 */ jalr   $t9
/* 05EC */ nop
/* 05F0 */ lw     $gp, 0x18($sp)
/* 05F4 */ lw     $ra, 0x1C($sp)
/* 05F8 */ addiu  $sp, $sp, 0x20
/* 05FC */ jr     $ra
/* 0600 */ nop

# export 5
glabel MMP_moonrock_getModelFlags
/* 0604 */ sw     $a0, 0x0($sp)
/* 0608 */ or     $v0, $zero, $zero
/* 060C */ jr     $ra
/* 0610 */ nop

# export 6
glabel MMP_moonrock_getStateSize
/* 0614 */ sw     $a0, 0x0($sp)
/* 0618 */ sw     $a1, 0x4($sp)
/* 061C */ addiu  $v0, $zero, 0x20
/* 0620 */ jr     $ra
/* 0624 */ nop

# Rock put on or taken off a MMP_gyservent: bits of the vent, floating and the counts 0x88C and 0x894.
glabel MMP_moonrock_setOnGeyser
/* 0628 */ lui    $gp, 0x0
/* 062C */ ori    $gp, $gp, 0x0
/* 0630 */ nop
/* 0634 */ addiu  $sp, $sp, -0x78
/* 0638 */ sw     $s1, 0x28($sp)
/* 063C */ or     $s1, $a0, $zero
/* 0640 */ sw     $ra, 0x4C($sp)
/* 0644 */ sw     $fp, 0x48($sp)
/* 0648 */ sw     $gp, 0x44($sp)
/* 064C */ sw     $s7, 0x40($sp)
/* 0650 */ sw     $s6, 0x3C($sp)
/* 0654 */ sw     $s5, 0x38($sp)
/* 0658 */ sw     $s4, 0x34($sp)
/* 065C */ sw     $s3, 0x30($sp)
/* 0660 */ sw     $s2, 0x2C($sp)
/* 0664 */ sw     $s0, 0x24($sp)
/* 0668 */ sw     $a1, 0x7C($sp)
/* 066C */ lw     $t9, GOT_objGetList($gp)
/* 0670 */ lw     $s3, 0xB8($s1)
/* 0674 */ addiu  $a0, $sp, 0x60
/* 0678 */ jalr   $t9
/* 067C */ addiu  $a1, $sp, 0x5C
/* 0680 */ lw     $v1, 0x60($sp)
/* 0684 */ lw     $t6, 0x5C($sp)
/* 0688 */ lw     $gp, 0x44($sp)
/* 068C */ or     $s5, $v0, $zero
/* 0690 */ slt    $at, $v1, $t6
/* 0694 */ beqz   $at, .LA5C
/* 0698 */ addiu  $fp, $zero, -0x1
.L69C:
/* 069C */ lw     $t7, 0x60($sp)
/* 06A0 */ sll    $t8, $t7, 2
/* 06A4 */ addu   $t9, $s5, $t8
/* 06A8 */ lw     $v0, 0x0($t9)
/* 06AC */ beql   $s1, $v0, .LA48
/* 06B0 */ lw     $v1, 0x60($sp)
/* 06B4 */ lh     $t0, 0x46($v0)
/* 06B8 */ addiu  $at, $zero, 0x518
/* 06BC */ bnel   $t0, $at, .LA48
/* 06C0 */ lw     $v1, 0x60($sp)
/* 06C4 */ lw     $t9, GOT_vec3fDistance($gp)
/* 06C8 */ addiu  $a0, $s1, 0x18
/* 06CC */ addiu  $a1, $v0, 0x18
/* 06D0 */ jalr   $t9
/* 06D4 */ nop
/* 06D8 */ lui    $at, 0x41A0
/* 06DC */ mtc1   $at, $f4
/* 06E0 */ lw     $t1, 0x60($sp)
/* 06E4 */ lw     $gp, 0x44($sp)
/* 06E8 */ c.lt.s $f0, $f4
/* 06EC */ sll    $t2, $t1, 2
/* 06F0 */ addu   $t3, $s5, $t2
/* 06F4 */ addiu  $a0, $zero, 0x88C
/* 06F8 */ bc1f   .LA44
/* 06FC */ lbu    $s2, 0x7F($sp)
/* 0700 */ lw     $t9, GOT_bitTableGet($gp)
/* 0704 */ lw     $t4, 0x0($t3)
/* 0708 */ lw     $s6, 0x4C($s1)
/* 070C */ jalr   $t9
/* 0710 */ lw     $s0, 0x4C($t4)
/* 0714 */ lw     $gp, 0x44($sp)
/* 0718 */ sll    $s4, $v0, 24
/* 071C */ sra    $t5, $s4, 24
/* 0720 */ lw     $t9, GOT_bitTableGet($gp)
/* 0724 */ or     $s4, $t5, $zero
/* 0728 */ addiu  $a0, $zero, 0x894
/* 072C */ jalr   $t9
/* 0730 */ nop
/* 0734 */ sll    $s7, $v0, 24
/* 0738 */ sra    $t6, $s7, 24
/* 073C */ or     $s7, $t6, $zero
/* 0740 */ bnez   $s2, .L818
/* 0744 */ lw     $gp, 0x44($sp)
/* 0748 */ lw     $t7, GOT_gDLL_carryable($gp)
/* 074C */ or     $a0, $s3, $zero
/* 0750 */ addiu  $a1, $zero, 0x1
/* 0754 */ lw     $t7, 0x0($t7)
/* 0758 */ lw     $t8, 0x0($t7)
/* 075C */ lw     $t9, 0x20($t8)  # gDLL_carryable[7]
/* 0760 */ jalr   $t9
/* 0764 */ nop
/* 0768 */ lh     $a0, 0x1E($s0)
/* 076C */ lw     $gp, 0x44($sp)
/* 0770 */ beql   $fp, $a0, .L790
/* 0774 */ lbu    $v0, 0xB($s3)
/* 0778 */ lw     $t9, GOT_bitTableSet($gp)
/* 077C */ or     $a1, $zero, $zero
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lw     $gp, 0x44($sp)
/* 078C */ lbu    $v0, 0xB($s3)
.L790:
/* 0790 */ addiu  $at, $zero, 0x3
/* 0794 */ beq    $v0, $at, .L7AC
/* 0798 */ addiu  $at, $zero, 0x4
/* 079C */ beq    $v0, $at, .L7AC
/* 07A0 */ addiu  $at, $zero, 0x6
/* 07A4 */ bnel   $v0, $at, .L7C0
/* 07A8 */ addiu  $s7, $s7, -0x1
.L7AC:
/* 07AC */ addiu  $s4, $s4, -0x1
/* 07B0 */ sll    $t0, $s4, 24
/* 07B4 */ b      .L7C8
/* 07B8 */ sra    $s4, $t0, 24
/* 07BC */ addiu  $s7, $s7, -0x1
.L7C0:
/* 07C0 */ sll    $t2, $s7, 24
/* 07C4 */ sra    $s7, $t2, 24
.L7C8:
/* 07C8 */ lh     $a0, 0x1A($s6)
/* 07CC */ beql   $fp, $a0, .L7F0
/* 07D0 */ lw     $t4, 0x60($sp)
/* 07D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 07D8 */ or     $a1, $zero, $zero
/* 07DC */ jalr   $t9
/* 07E0 */ nop
/* 07E4 */ lw     $gp, 0x44($sp)
/* 07E8 */ sb     $zero, 0xB($s3)
/* 07EC */ lw     $t4, 0x60($sp)
.L7F0:
/* 07F0 */ sll    $t5, $t4, 2
/* 07F4 */ addu   $t6, $s5, $t5
/* 07F8 */ lw     $v0, 0x0($t6)
/* 07FC */ lbu    $t7, 0xAF($v0)
/* 0800 */ andi   $t8, $t7, 0xFFF7
/* 0804 */ sb     $t8, 0xAF($v0)
/* 0808 */ lwc1   $f0, 0x10($s1)
/* 080C */ swc1   $f0, 0x10($s3)
/* 0810 */ b      .L9D4
/* 0814 */ swc1   $f0, 0x14($s3)
.L818:
/* 0818 */ lw     $t9, GOT_gDLL_carryable($gp)
/* 081C */ or     $a0, $s3, $zero
/* 0820 */ or     $a1, $zero, $zero
/* 0824 */ lw     $t9, 0x0($t9)
/* 0828 */ lw     $t0, 0x0($t9)
/* 082C */ lw     $t9, 0x20($t0)  # gDLL_carryable[7]
/* 0830 */ jalr   $t9
/* 0834 */ nop
/* 0838 */ lh     $a0, 0x1E($s0)
/* 083C */ lw     $gp, 0x44($sp)
/* 0840 */ beql   $fp, $a0, .L860
/* 0844 */ lw     $t1, 0x60($sp)
/* 0848 */ lw     $t9, GOT_bitTableSet($gp)
/* 084C */ addiu  $a1, $zero, 0x1
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ lw     $gp, 0x44($sp)
/* 085C */ lw     $t1, 0x60($sp)
.L860:
/* 0860 */ lw     $a0, 0x4C($s1)
/* 0864 */ lb     $a1, 0xAC($s1)
/* 0868 */ sll    $t2, $t1, 2
/* 086C */ addu   $t3, $s5, $t2
/* 0870 */ lw     $t4, 0x0($t3)
/* 0874 */ lwc1   $f6, 0xC($t4)
/* 0878 */ swc1   $f6, 0xC($s1)
/* 087C */ lw     $t5, 0x60($sp)
/* 0880 */ lw     $a2, 0xC($s1)
/* 0884 */ sll    $t6, $t5, 2
/* 0888 */ addu   $t7, $s5, $t6
/* 088C */ lw     $t8, 0x0($t7)
/* 0890 */ lwc1   $f8, 0x10($t8)
/* 0894 */ swc1   $f8, 0x10($s1)
/* 0898 */ lw     $t0, 0x60($sp)
/* 089C */ lw     $a3, 0x10($s1)
/* 08A0 */ sll    $t9, $t0, 2
/* 08A4 */ addu   $t1, $s5, $t9
/* 08A8 */ lw     $t2, 0x0($t1)
/* 08AC */ lwc1   $f10, 0x14($t2)
/* 08B0 */ swc1   $f10, 0x14($s1)
/* 08B4 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 08B8 */ lwc1   $f16, 0x14($s1)
/* 08BC */ jalr   $t9
/* 08C0 */ swc1   $f16, 0x10($sp)
/* 08C4 */ lwc1   $f0, 0x10($s1)
/* 08C8 */ lw     $gp, 0x44($sp)
/* 08CC */ swc1   $f0, 0x14($s3)
/* 08D0 */ swc1   $f0, 0x10($s3)
/* 08D4 */ lh     $a0, 0x1A($s6)
/* 08D8 */ beql   $fp, $a0, .L900
/* 08DC */ lbu    $v0, 0xB($s3)
/* 08E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 08E4 */ lh     $a1, 0x1A($s0)
/* 08E8 */ jalr   $t9
/* 08EC */ nop
/* 08F0 */ lh     $t3, 0x1A($s0)
/* 08F4 */ lw     $gp, 0x44($sp)
/* 08F8 */ sb     $t3, 0xB($s3)
/* 08FC */ lbu    $v0, 0xB($s3)
.L900:
/* 0900 */ addiu  $at, $zero, 0x3
/* 0904 */ beq    $v0, $at, .L91C
/* 0908 */ addiu  $at, $zero, 0x4
/* 090C */ beq    $v0, $at, .L91C
/* 0910 */ addiu  $at, $zero, 0x6
/* 0914 */ bnel   $v0, $at, .L9B0
/* 0918 */ addiu  $s7, $s7, 0x1
.L91C:
/* 091C */ addiu  $s4, $s4, 0x1
/* 0920 */ sll    $t4, $s4, 24
/* 0924 */ sra    $s4, $t4, 24
/* 0928 */ slti   $at, $s4, 0x3
/* 092C */ beqz   $at, .L970
/* 0930 */ nop
/* 0934 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0938 */ sw     $zero, 0x10($sp)
/* 093C */ sw     $zero, 0x14($sp)
/* 0940 */ lw     $t6, 0x0($t6)
/* 0944 */ sw     $zero, 0x18($sp)
/* 0948 */ or     $a0, $s1, $zero
/* 094C */ lw     $t7, 0x0($t6)
/* 0950 */ addiu  $a1, $zero, 0xB01
/* 0954 */ addiu  $a2, $zero, 0x7F
/* 0958 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 095C */ or     $a3, $zero, $zero
/* 0960 */ jalr   $t9
/* 0964 */ nop
/* 0968 */ b      .L9B8
/* 096C */ lw     $gp, 0x44($sp)
.L970:
/* 0970 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0974 */ sw     $zero, 0x10($sp)
/* 0978 */ sw     $zero, 0x14($sp)
/* 097C */ lw     $t8, 0x0($t8)
/* 0980 */ sw     $zero, 0x18($sp)
/* 0984 */ or     $a0, $s1, $zero
/* 0988 */ lw     $t0, 0x0($t8)
/* 098C */ addiu  $a1, $zero, 0x798
/* 0990 */ addiu  $a2, $zero, 0x7F
/* 0994 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0998 */ or     $a3, $zero, $zero
/* 099C */ jalr   $t9
/* 09A0 */ nop
/* 09A4 */ b      .L9B8
/* 09A8 */ lw     $gp, 0x44($sp)
/* 09AC */ addiu  $s7, $s7, 0x1
.L9B0:
/* 09B0 */ sll    $t1, $s7, 24
/* 09B4 */ sra    $s7, $t1, 24
.L9B8:
/* 09B8 */ lw     $t3, 0x60($sp)
/* 09BC */ sll    $t4, $t3, 2
/* 09C0 */ addu   $t5, $s5, $t4
/* 09C4 */ lw     $v0, 0x0($t5)
/* 09C8 */ lbu    $t6, 0xAF($v0)
/* 09CC */ ori    $t7, $t6, 0x8
/* 09D0 */ sb     $t7, 0xAF($v0)
.L9D4:
/* 09D4 */ slti   $at, $s4, 0x3
/* 09D8 */ bnez   $at, .L9FC
/* 09DC */ nop
/* 09E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 09E4 */ addiu  $a0, $zero, 0x89B
/* 09E8 */ addiu  $a1, $zero, 0x1
/* 09EC */ jalr   $t9
/* 09F0 */ nop
/* 09F4 */ b      .LA14
/* 09F8 */ lw     $gp, 0x44($sp)
.L9FC:
/* 09FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0A00 */ addiu  $a0, $zero, 0x89B
/* 0A04 */ or     $a1, $zero, $zero
/* 0A08 */ jalr   $t9
/* 0A0C */ nop
/* 0A10 */ lw     $gp, 0x44($sp)
.LA14:
/* 0A14 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A18 */ addiu  $a0, $zero, 0x88C
/* 0A1C */ or     $a1, $s4, $zero
/* 0A20 */ jalr   $t9
/* 0A24 */ nop
/* 0A28 */ lw     $gp, 0x44($sp)
/* 0A2C */ addiu  $a0, $zero, 0x894
/* 0A30 */ or     $a1, $s7, $zero
/* 0A34 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A38 */ jalr   $t9
/* 0A3C */ nop
/* 0A40 */ lw     $gp, 0x44($sp)
.LA44:
/* 0A44 */ lw     $v1, 0x60($sp)
.LA48:
/* 0A48 */ lw     $t8, 0x5C($sp)
/* 0A4C */ addiu  $v1, $v1, 0x1
/* 0A50 */ slt    $at, $v1, $t8
/* 0A54 */ bnez   $at, .L69C
/* 0A58 */ sw     $v1, 0x60($sp)
.LA5C:
/* 0A5C */ lw     $ra, 0x4C($sp)
/* 0A60 */ lw     $s0, 0x24($sp)
/* 0A64 */ lw     $s1, 0x28($sp)
/* 0A68 */ lw     $s2, 0x2C($sp)
/* 0A6C */ lw     $s3, 0x30($sp)
/* 0A70 */ lw     $s4, 0x34($sp)
/* 0A74 */ lw     $s5, 0x38($sp)
/* 0A78 */ lw     $s6, 0x3C($sp)
/* 0A7C */ lw     $s7, 0x40($sp)
/* 0A80 */ lw     $fp, 0x48($sp)
/* 0A84 */ jr     $ra
/* 0A88 */ addiu  $sp, $sp, 0x78

# Sets a flag of carryable while another moon rock is within 40 units.
glabel MMP_moonrock_checkOtherRock
/* 0A8C */ lui    $gp, 0x0
/* 0A90 */ ori    $gp, $gp, 0x0
/* 0A94 */ nop
/* 0A98 */ addiu  $sp, $sp, -0x50
/* 0A9C */ sw     $s2, 0x28($sp)
/* 0AA0 */ or     $s2, $a0, $zero
/* 0AA4 */ sw     $ra, 0x34($sp)
/* 0AA8 */ sw     $gp, 0x30($sp)
/* 0AAC */ sw     $s3, 0x2C($sp)
/* 0AB0 */ sw     $s1, 0x24($sp)
/* 0AB4 */ sw     $s0, 0x20($sp)
/* 0AB8 */ sdc1   $f20, 0x18($sp)
/* 0ABC */ lw     $t6, GOT_gDLL_carryable($gp)
/* 0AC0 */ lw     $a0, 0xB8($s2)
/* 0AC4 */ or     $a1, $zero, $zero
/* 0AC8 */ lw     $t6, 0x0($t6)
/* 0ACC */ sw     $a0, 0x4C($sp)
/* 0AD0 */ lw     $t7, 0x0($t6)
/* 0AD4 */ lw     $t9, 0x24($t7)  # gDLL_carryable[8]
/* 0AD8 */ jalr   $t9
/* 0ADC */ nop
/* 0AE0 */ lw     $gp, 0x30($sp)
/* 0AE4 */ addiu  $a0, $zero, 0x12
/* 0AE8 */ addiu  $a1, $sp, 0x40
/* 0AEC */ lw     $t9, GOT_objGetGroup($gp)
/* 0AF0 */ jalr   $t9
/* 0AF4 */ nop
/* 0AF8 */ lw     $t8, 0x40($sp)
/* 0AFC */ lw     $gp, 0x30($sp)
/* 0B00 */ or     $s0, $zero, $zero
/* 0B04 */ blez   $t8, .LB94
/* 0B08 */ or     $s1, $v0, $zero
/* 0B0C */ lui    $at, 0x4220
/* 0B10 */ mtc1   $at, $f20
/* 0B14 */ addiu  $s3, $zero, 0x519
/* 0B18 */ lw     $v0, 0x0($s1)
.LB1C:
/* 0B1C */ beql   $s2, $v0, .LB80
/* 0B20 */ lw     $t3, 0x40($sp)
/* 0B24 */ lh     $t0, 0x46($v0)
/* 0B28 */ bnel   $s3, $t0, .LB80
/* 0B2C */ lw     $t3, 0x40($sp)
/* 0B30 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0B34 */ addiu  $a0, $s2, 0x18
/* 0B38 */ addiu  $a1, $v0, 0x18
/* 0B3C */ jalr   $t9
/* 0B40 */ nop
/* 0B44 */ c.lt.s $f0, $f20
/* 0B48 */ lw     $gp, 0x30($sp)
/* 0B4C */ bc1fl  .LB80
/* 0B50 */ lw     $t3, 0x40($sp)
/* 0B54 */ lw     $t1, GOT_gDLL_carryable($gp)
/* 0B58 */ lw     $a0, 0x4C($sp)
/* 0B5C */ addiu  $a1, $zero, 0x1
/* 0B60 */ lw     $t1, 0x0($t1)
/* 0B64 */ lw     $t2, 0x0($t1)
/* 0B68 */ lw     $t9, 0x24($t2)  # gDLL_carryable[8]
/* 0B6C */ jalr   $t9
/* 0B70 */ nop
/* 0B74 */ b      .LB94
/* 0B78 */ lw     $gp, 0x30($sp)
/* 0B7C */ lw     $t3, 0x40($sp)
.LB80:
/* 0B80 */ addiu  $s0, $s0, 0x1
/* 0B84 */ addiu  $s1, $s1, 0x4
/* 0B88 */ slt    $at, $s0, $t3
/* 0B8C */ bnel   $at, $zero, .LB1C
/* 0B90 */ lw     $v0, 0x0($s1)
.LB94:
/* 0B94 */ lw     $ra, 0x34($sp)
/* 0B98 */ ldc1   $f20, 0x18($sp)
/* 0B9C */ lw     $s0, 0x20($sp)
/* 0BA0 */ lw     $s1, 0x24($sp)
/* 0BA4 */ lw     $s2, 0x28($sp)
/* 0BA8 */ lw     $s3, 0x2C($sp)
/* 0BAC */ jr     $ra
/* 0BB0 */ addiu  $sp, $sp, 0x50
/* 0BB4 */ nop
/* 0BB8 */ nop
/* 0BBC */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
ro_4:
    .word 0x3CF5C28F  # 0.03f
ro_8:
    .word 0x3D50E560  # 0.051f
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0xC
