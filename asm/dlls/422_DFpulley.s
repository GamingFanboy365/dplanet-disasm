# DLL 422 (id 0x80D5): DFpulley (objects: DFpulley, DFturbine)
# text 0x5D0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFpulley_ctor
dll_dtor   DFpulley_dtor
dll_export DFpulley_setup  # 0
dll_export DFpulley_control  # 1
dll_export DFpulley_update  # 2
dll_export DFpulley_print  # 3
dll_export DFpulley_free  # 4
dll_export DFpulley_getModelFlags  # 5
dll_export DFpulley_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import gDLL_amsfx, 0x18
got_import objFindByPlacementId, 0x1C
got_import vec3fDistance, 0x20
got_import D_8008C958, 0x24
got_import objDrawModel, 0x28
got_import objFreeObjectType, 0x2C
dll_gp_relocs
    .word DFpulley_setup
    .word DFpulley_control
    .word DFpulley_print
    .word DFpulley_free
dll_data_relocs
dll_got_end

dll_text

glabel DFpulley_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFpulley_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFpulley_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lh     $t6, 0x46($a2)
/* 0044 */ addiu  $at, $zero, 0x96
/* 0048 */ lw     $v1, 0xB8($a2)
/* 004C */ bne    $t6, $at, .L7C
/* 0050 */ or     $a0, $a2, $zero
/* 0054 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0058 */ addiu  $a1, $zero, 0x1A
/* 005C */ sw     $v1, 0x24($sp)
/* 0060 */ sw     $a2, 0x28($sp)
/* 0064 */ jalr   $t9
/* 0068 */ sw     $a3, 0x2C($sp)
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ lw     $v1, 0x24($sp)
/* 0074 */ lw     $a2, 0x28($sp)
/* 0078 */ lw     $a3, 0x2C($sp)
.L7C:
/* 007C */ lbu    $t7, 0x18($a3)
/* 0080 */ lwc1   $f4, 0x8($a2)
/* 0084 */ addiu  $a0, $zero, 0x19
/* 0088 */ sll    $t8, $t7, 8
/* 008C */ sh     $t8, 0x4($a2)
/* 0090 */ lbu    $t9, 0x19($a3)
/* 0094 */ sll    $t0, $t9, 8
/* 0098 */ sh     $t0, 0x2($a2)
/* 009C */ lbu    $t1, 0x1A($a3)
/* 00A0 */ sll    $t2, $t1, 8
/* 00A4 */ sh     $t2, 0x0($a2)
/* 00A8 */ lwc1   $f6, 0x1C($a3)
/* 00AC */ mul.s  $f8, $f4, $f6
/* 00B0 */ swc1   $f8, 0x8($a2)
/* 00B4 */ lbu    $t3, 0x1B($a3)
/* 00B8 */ sh     $t3, 0xB0($a2)
/* 00BC */ lw     $t9, GOT_bitTableGet($gp)
/* 00C0 */ sw     $v1, 0x24($sp)
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lw     $v1, 0x24($sp)
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ andi   $t4, $v0, 0xFF
/* 00D8 */ beqz   $t4, .LEC
/* 00DC */ sb     $v0, 0x6($v1)
/* 00E0 */ addiu  $t5, $zero, 0x15E
/* 00E4 */ b      .LF0
/* 00E8 */ sh     $t5, 0x4($v1)
.LEC:
/* 00EC */ sh     $zero, 0x4($v1)
.LF0:
/* 00F0 */ lw     $ra, 0x1C($sp)
/* 00F4 */ addiu  $sp, $sp, 0x28
/* 00F8 */ jr     $ra
/* 00FC */ nop

# export 1
glabel DFpulley_control
/* 0100 */ lui    $gp, 0x0
/* 0104 */ ori    $gp, $gp, 0x0
/* 0108 */ nop
/* 010C */ addiu  $sp, $sp, -0x48
/* 0110 */ sw     $ra, 0x2C($sp)
/* 0114 */ sw     $gp, 0x28($sp)
/* 0118 */ sw     $a0, 0x48($sp)
/* 011C */ lw     $t6, 0x48($sp)
/* 0120 */ addiu  $at, $zero, 0x1
/* 0124 */ lw     $v1, 0xB8($t6)
/* 0128 */ lbu    $v0, 0x6($v1)
/* 012C */ beqz   $v0, .L150
/* 0130 */ nop
/* 0134 */ beq    $v0, $at, .L174
/* 0138 */ lw     $t7, 0x48($sp)
/* 013C */ addiu  $at, $zero, 0x2
/* 0140 */ beql   $v0, $at, .L43C
/* 0144 */ lhu    $v0, 0x4($v1)
/* 0148 */ b      .L4A4
/* 014C */ lw     $ra, 0x2C($sp)
.L150:
/* 0150 */ lw     $t9, GOT_bitTableGet($gp)
/* 0154 */ addiu  $a0, $zero, 0x19
/* 0158 */ sw     $v1, 0x40($sp)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $v1, 0x40($sp)
/* 0168 */ lw     $gp, 0x28($sp)
/* 016C */ b      .L4A0
/* 0170 */ sb     $v0, 0x6($v1)
.L174:
/* 0174 */ lh     $t8, 0x46($t7)
/* 0178 */ addiu  $at, $zero, 0xAD
/* 017C */ lw     $t2, 0x48($sp)
/* 0180 */ bnel   $t8, $at, .L1DC
/* 0184 */ lhu    $t3, 0xB0($t2)
/* 0188 */ addiu  $t9, $zero, 0x2
/* 018C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0190 */ sb     $t9, 0x6($v1)
/* 0194 */ sw     $v1, 0x40($sp)
/* 0198 */ lw     $t0, 0x0($t0)
/* 019C */ sw     $zero, 0x18($sp)
/* 01A0 */ sw     $zero, 0x14($sp)
/* 01A4 */ sw     $zero, 0x10($sp)
/* 01A8 */ lw     $t1, 0x0($t0)
/* 01AC */ lw     $a0, 0x48($sp)
/* 01B0 */ addiu  $a1, $zero, 0x76F
/* 01B4 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 01B8 */ addiu  $a2, $zero, 0x7F
/* 01BC */ or     $a3, $zero, $zero
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $v1, 0x40($sp)
/* 01CC */ lw     $gp, 0x28($sp)
/* 01D0 */ b      .L4A0
/* 01D4 */ sw     $v0, 0x0($v1)
/* 01D8 */ lhu    $t3, 0xB0($t2)
.L1DC:
/* 01DC */ andi   $t4, $t3, 0x2
/* 01E0 */ bnel   $t4, $zero, .L4A4
/* 01E4 */ lw     $ra, 0x2C($sp)
/* 01E8 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 01EC */ addiu  $a0, $zero, 0x2CA7
/* 01F0 */ sw     $v1, 0x40($sp)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $gp, 0x28($sp)
/* 0200 */ lw     $t5, 0xB8($v0)
/* 0204 */ lw     $a0, 0x48($sp)
/* 0208 */ lw     $t9, GOT_vec3fDistance($gp)
/* 020C */ addiu  $a1, $v0, 0x18
/* 0210 */ sw     $t5, 0x44($sp)
/* 0214 */ jalr   $t9
/* 0218 */ addiu  $a0, $a0, 0x18
/* 021C */ lui    $at, 0x42F0
/* 0220 */ mtc1   $at, $f4
/* 0224 */ lw     $gp, 0x28($sp)
/* 0228 */ lw     $v1, 0x40($sp)
/* 022C */ c.lt.s $f0, $f4
/* 0230 */ swc1   $f0, 0x38($sp)
/* 0234 */ bc1fl  .L404
/* 0238 */ lw     $a0, 0x0($v1)
/* 023C */ lw     $a0, 0x0($v1)
/* 0240 */ bnez   $a0, .L290
/* 0244 */ nop
/* 0248 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 024C */ sw     $zero, 0x10($sp)
/* 0250 */ sw     $zero, 0x14($sp)
/* 0254 */ lw     $t6, 0x0($t6)
/* 0258 */ sw     $zero, 0x18($sp)
/* 025C */ sw     $v1, 0x40($sp)
/* 0260 */ lw     $t7, 0x0($t6)
/* 0264 */ lw     $a0, 0x48($sp)
/* 0268 */ addiu  $a1, $zero, 0x782
/* 026C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0270 */ addiu  $a2, $zero, 0x7F
/* 0274 */ or     $a3, $zero, $zero
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $v1, 0x40($sp)
/* 0284 */ lw     $gp, 0x28($sp)
/* 0288 */ or     $a0, $v0, $zero
/* 028C */ sw     $v0, 0x0($v1)
.L290:
/* 0290 */ beqz   $a0, .L4A0
/* 0294 */ lui    $at, 0x3F00
/* 0298 */ mtc1   $at, $f0
/* 029C */ lw     $t8, 0x44($sp)
/* 02A0 */ lui    $at, 0x3F80
/* 02A4 */ mtc1   $at, $f12
/* 02A8 */ lui    $at, 0x3F00
/* 02AC */ mtc1   $at, $f8
/* 02B0 */ lwc1   $f6, 0x9C($t8)
/* 02B4 */ mul.s  $f10, $f6, $f8
/* 02B8 */ nop
/* 02BC */ mul.s  $f16, $f10, $f0
/* 02C0 */ add.s  $f2, $f16, $f0
/* 02C4 */ c.lt.s $f12, $f2
/* 02C8 */ nop
/* 02CC */ bc1f   .L2DC
/* 02D0 */ nop
/* 02D4 */ b      .L2E0
/* 02D8 */ mov.s  $f0, $f12
.L2DC:
/* 02DC */ mov.s  $f0, $f2
.L2E0:
/* 02E0 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 02E4 */ sw     $v1, 0x40($sp)
/* 02E8 */ swc1   $f0, 0x30($sp)
/* 02EC */ lw     $t0, 0x0($t0)
/* 02F0 */ mfc1   $a1, $f0
/* 02F4 */ lw     $t1, 0x0($t0)
/* 02F8 */ lw     $t9, 0x18($t1)  # gDLL_amsfx[5]
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $t2, 0x44($sp)
/* 0308 */ lui    $at, 0x42F0
/* 030C */ mtc1   $at, $f18
/* 0310 */ lbu    $t3, 0xB6($t2)
/* 0314 */ lw     $gp, 0x28($sp)
/* 0318 */ lw     $v1, 0x40($sp)
/* 031C */ beqz   $t3, .L32C
/* 0320 */ lwc1   $f0, 0x30($sp)
/* 0324 */ mtc1   $zero, $f0
/* 0328 */ nop
.L32C:
/* 032C */ lwc1   $f4, 0x38($sp)
/* 0330 */ mtc1   $at, $f8
/* 0334 */ lui    $at, 0x42FE
/* 0338 */ sub.s  $f6, $f18, $f4
/* 033C */ mtc1   $at, $f16
/* 0340 */ addiu  $a1, $zero, 0x1
/* 0344 */ lui    $at, 0x4F00
/* 0348 */ div.s  $f10, $f6, $f8
/* 034C */ lw     $a0, 0x0($v1)
/* 0350 */ mul.s  $f18, $f10, $f16
/* 0354 */ nop
/* 0358 */ mul.s  $f4, $f18, $f0
/* 035C */ cfc1   $t4, $31
/* 0360 */ ctc1   $a1, $31
/* 0364 */ nop
/* 0368 */ cvt.w.s $f6, $f4
/* 036C */ cfc1   $a1, $31
/* 0370 */ nop
/* 0374 */ andi   $a1, $a1, 0x78
/* 0378 */ beqz   $a1, .L3C4
/* 037C */ nop
/* 0380 */ mtc1   $at, $f6
/* 0384 */ addiu  $a1, $zero, 0x1
/* 0388 */ sub.s  $f6, $f4, $f6
/* 038C */ ctc1   $a1, $31
/* 0390 */ nop
/* 0394 */ cvt.w.s $f6, $f6
/* 0398 */ cfc1   $a1, $31
/* 039C */ nop
/* 03A0 */ andi   $a1, $a1, 0x78
/* 03A4 */ bnez   $a1, .L3BC
/* 03A8 */ nop
/* 03AC */ mfc1   $a1, $f6
/* 03B0 */ lui    $at, 0x8000
/* 03B4 */ b      .L3D4
/* 03B8 */ or     $a1, $a1, $at
.L3BC:
/* 03BC */ b      .L3D4
/* 03C0 */ addiu  $a1, $zero, -0x1
.L3C4:
/* 03C4 */ mfc1   $a1, $f6
/* 03C8 */ nop
/* 03CC */ bltz   $a1, .L3BC
/* 03D0 */ nop
.L3D4:
/* 03D4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 03D8 */ ctc1   $t4, $31
/* 03DC */ andi   $t5, $a1, 0xFF
/* 03E0 */ lw     $t6, 0x0($t6)
/* 03E4 */ or     $a1, $t5, $zero
/* 03E8 */ lw     $t7, 0x0($t6)
/* 03EC */ lw     $t9, 0x14($t7)  # gDLL_amsfx[4]
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ b      .L4A0
/* 03FC */ lw     $gp, 0x28($sp)
/* 0400 */ lw     $a0, 0x0($v1)
.L404:
/* 0404 */ beql   $a0, $zero, .L4A4
/* 0408 */ lw     $ra, 0x2C($sp)
/* 040C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0410 */ sw     $v1, 0x40($sp)
/* 0414 */ lw     $t8, 0x0($t8)
/* 0418 */ lw     $t0, 0x0($t8)
/* 041C */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $v1, 0x40($sp)
/* 042C */ lw     $gp, 0x28($sp)
/* 0430 */ b      .L4A0
/* 0434 */ sw     $zero, 0x0($v1)
/* 0438 */ lhu    $v0, 0x4($v1)
.L43C:
/* 043C */ slti   $at, $v0, 0x15E
/* 0440 */ beqz   $at, .L454
/* 0444 */ or     $a0, $v0, $zero
/* 0448 */ addiu  $t1, $a0, 0x1E
/* 044C */ sh     $t1, 0x4($v1)
/* 0450 */ andi   $v0, $t1, 0xFFFF
.L454:
/* 0454 */ mtc1   $v0, $f8
/* 0458 */ lw     $t2, 0x48($sp)
/* 045C */ bgez   $v0, .L474
/* 0460 */ cvt.s.w $f10, $f8
/* 0464 */ lui    $at, 0x4F80
/* 0468 */ mtc1   $at, $f16
/* 046C */ nop
/* 0470 */ add.s  $f10, $f10, $f16
.L474:
/* 0474 */ lw     $at, GOT_D_8008C958($gp)
/* 0478 */ lh     $t3, 0x2($t2)
/* 047C */ lwc1   $f18, 0x0($at)
/* 0480 */ mtc1   $t3, $f6
/* 0484 */ mul.s  $f4, $f10, $f18
/* 0488 */ cvt.s.w $f8, $f6
/* 048C */ sub.s  $f16, $f8, $f4
/* 0490 */ trunc.w.s $f10, $f16
/* 0494 */ mfc1   $t5, $f10
/* 0498 */ nop
/* 049C */ sh     $t5, 0x2($t2)
.L4A0:
/* 04A0 */ lw     $ra, 0x2C($sp)
.L4A4:
/* 04A4 */ addiu  $sp, $sp, 0x48
/* 04A8 */ jr     $ra
/* 04AC */ nop

# export 2
glabel DFpulley_update
/* 04B0 */ sw     $a0, 0x0($sp)
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# export 3
glabel DFpulley_print
/* 04BC */ lui    $gp, 0x0
/* 04C0 */ ori    $gp, $gp, 0x0
/* 04C4 */ nop
/* 04C8 */ addiu  $sp, $sp, -0x28
/* 04CC */ sw     $ra, 0x24($sp)
/* 04D0 */ sw     $gp, 0x20($sp)
/* 04D4 */ lb     $t6, 0x3F($sp)
/* 04D8 */ lw     $t7, 0x38($sp)
/* 04DC */ lui    $at, 0x3F80
/* 04E0 */ beql   $t6, $zero, .L504
/* 04E4 */ lw     $ra, 0x24($sp)
/* 04E8 */ lw     $t9, GOT_objDrawModel($gp)
/* 04EC */ mtc1   $at, $f18
/* 04F0 */ sw     $t7, 0x10($sp)
/* 04F4 */ jalr   $t9
/* 04F8 */ swc1   $f18, 0x14($sp)
/* 04FC */ lw     $gp, 0x20($sp)
/* 0500 */ lw     $ra, 0x24($sp)
.L504:
/* 0504 */ addiu  $sp, $sp, 0x28
/* 0508 */ jr     $ra
/* 050C */ nop

# export 4
glabel DFpulley_free
/* 0510 */ lui    $gp, 0x0
/* 0514 */ ori    $gp, $gp, 0x0
/* 0518 */ nop
/* 051C */ addiu  $sp, $sp, -0x28
/* 0520 */ sw     $ra, 0x1C($sp)
/* 0524 */ sw     $gp, 0x18($sp)
/* 0528 */ sw     $a1, 0x2C($sp)
/* 052C */ lh     $t6, 0x46($a0)
/* 0530 */ addiu  $at, $zero, 0x96
/* 0534 */ lw     $v0, 0xB8($a0)
/* 0538 */ bnel   $t6, $at, .L560
/* 053C */ lw     $a0, 0x0($v0)
/* 0540 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0544 */ addiu  $a1, $zero, 0x1A
/* 0548 */ sw     $v0, 0x24($sp)
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x18($sp)
/* 0558 */ lw     $v0, 0x24($sp)
/* 055C */ lw     $a0, 0x0($v0)
.L560:
/* 0560 */ beql   $a0, $zero, .L594
/* 0564 */ lw     $ra, 0x1C($sp)
/* 0568 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 056C */ sw     $v0, 0x24($sp)
/* 0570 */ lw     $t7, 0x0($t7)
/* 0574 */ lw     $t8, 0x0($t7)
/* 0578 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ lw     $v0, 0x24($sp)
/* 0588 */ lw     $gp, 0x18($sp)
/* 058C */ sw     $zero, 0x0($v0)
/* 0590 */ lw     $ra, 0x1C($sp)
.L594:
/* 0594 */ addiu  $sp, $sp, 0x28
/* 0598 */ jr     $ra
/* 059C */ nop

# export 5
glabel DFpulley_getModelFlags
/* 05A0 */ sw     $a0, 0x0($sp)
/* 05A4 */ or     $v0, $zero, $zero
/* 05A8 */ jr     $ra
/* 05AC */ nop

# export 6
glabel DFpulley_getStateSize
/* 05B0 */ sw     $a0, 0x0($sp)
/* 05B4 */ sw     $a1, 0x4($sp)
/* 05B8 */ addiu  $v0, $zero, 0x8
/* 05BC */ jr     $ra
/* 05C0 */ nop
/* 05C4 */ nop
/* 05C8 */ nop
/* 05CC */ nop
