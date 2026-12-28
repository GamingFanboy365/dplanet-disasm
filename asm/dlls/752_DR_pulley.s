# DLL 752 (id 0x821F): DR_pulley (objects: DR_pulley)
# text 0x580, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DR_pulley_ctor
dll_dtor   DR_pulley_dtor
dll_export DR_pulley_setup  # 0
dll_export DR_pulley_control  # 1
dll_export DR_pulley_update  # 2
dll_export DR_pulley_print  # 3
dll_export DR_pulley_free  # 4
dll_export DR_pulley_getModelFlags  # 5
dll_export DR_pulley_getStateSize  # 6
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import bitTableGet, 0x14
got_import gDLL_amsfx, 0x18
got_import objFindNearestInGroup, 0x1C
got_import vec3fDistance, 0x20
got_import D_8008C958, 0x24
got_import objDrawModel, 0x28
got_import objRemoveFromGroup, 0x2C
dll_gp_relocs
    .word DR_pulley_setup
    .word DR_pulley_control
    .word DR_pulley_print
    .word DR_pulley_free
dll_data_relocs
dll_got_end

dll_text

glabel DR_pulley_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_pulley_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_pulley_setup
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
/* 0040 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ sw     $a3, 0x2C($sp)
/* 004C */ sw     $a2, 0x28($sp)
/* 0050 */ or     $a0, $a2, $zero
/* 0054 */ addiu  $a1, $zero, 0x1A
/* 0058 */ jalr   $t9
/* 005C */ sw     $v1, 0x24($sp)
/* 0060 */ lw     $a3, 0x2C($sp)
/* 0064 */ lw     $a2, 0x28($sp)
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lbu    $t6, 0x18($a3)
/* 0070 */ lwc1   $f4, 0x8($a2)
/* 0074 */ addiu  $a0, $zero, 0x65F
/* 0078 */ sll    $t7, $t6, 8
/* 007C */ sh     $t7, 0x4($a2)
/* 0080 */ lbu    $t8, 0x19($a3)
/* 0084 */ sll    $t9, $t8, 8
/* 0088 */ sh     $t9, 0x2($a2)
/* 008C */ lbu    $t0, 0x1A($a3)
/* 0090 */ sll    $t1, $t0, 8
/* 0094 */ sh     $t1, 0x0($a2)
/* 0098 */ lwc1   $f6, 0x1C($a3)
/* 009C */ mul.s  $f8, $f4, $f6
/* 00A0 */ swc1   $f8, 0x8($a2)
/* 00A4 */ lbu    $t2, 0x1B($a3)
/* 00A8 */ sh     $t2, 0xB0($a2)
/* 00AC */ lw     $t9, GOT_bitTableGet($gp)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $v1, 0x24($sp)
/* 00BC */ lw     $gp, 0x18($sp)
/* 00C0 */ andi   $t3, $v0, 0xFF
/* 00C4 */ beqz   $t3, .LD8
/* 00C8 */ sb     $v0, 0x6($v1)
/* 00CC */ addiu  $t4, $zero, 0x15E
/* 00D0 */ b      .LDC
/* 00D4 */ sh     $t4, 0x4($v1)
.LD8:
/* 00D8 */ sh     $zero, 0x4($v1)
.LDC:
/* 00DC */ lw     $ra, 0x1C($sp)
/* 00E0 */ addiu  $sp, $sp, 0x28
/* 00E4 */ jr     $ra
/* 00E8 */ nop

# export 1
glabel DR_pulley_control
/* 00EC */ lui    $gp, 0x0
/* 00F0 */ ori    $gp, $gp, 0x0
/* 00F4 */ nop
/* 00F8 */ addiu  $sp, $sp, -0x58
/* 00FC */ sw     $s0, 0x24($sp)
/* 0100 */ or     $s0, $a0, $zero
/* 0104 */ sw     $ra, 0x2C($sp)
/* 0108 */ sw     $gp, 0x28($sp)
/* 010C */ lui    $at, 0x44FA
/* 0110 */ mtc1   $at, $f4
/* 0114 */ lw     $a3, 0xB8($s0)
/* 0118 */ addiu  $at, $zero, 0x1
/* 011C */ swc1   $f4, 0x44($sp)
/* 0120 */ lbu    $v0, 0x6($a3)
/* 0124 */ beqz   $v0, .L144
/* 0128 */ nop
/* 012C */ beq    $v0, $at, .L168
/* 0130 */ addiu  $at, $zero, 0x2
/* 0134 */ beql   $v0, $at, .L40C
/* 0138 */ lhu    $v0, 0x4($a3)
/* 013C */ b      .L470
/* 0140 */ lw     $ra, 0x2C($sp)
.L144:
/* 0144 */ lw     $t9, GOT_bitTableGet($gp)
/* 0148 */ addiu  $a0, $zero, 0x65F
/* 014C */ sw     $a3, 0x50($sp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $a3, 0x50($sp)
/* 015C */ lw     $gp, 0x28($sp)
/* 0160 */ b      .L46C
/* 0164 */ sb     $v0, 0x6($a3)
.L168:
/* 0168 */ lh     $t6, 0x46($s0)
/* 016C */ addiu  $at, $zero, 0xAD
/* 0170 */ addiu  $t7, $zero, 0x2
/* 0174 */ bnel   $t6, $at, .L1BC
/* 0178 */ lhu    $t0, 0xB0($s0)
/* 017C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0180 */ sb     $t7, 0x6($a3)
/* 0184 */ sw     $zero, 0x18($sp)
/* 0188 */ lw     $t8, 0x0($t8)
/* 018C */ sw     $zero, 0x14($sp)
/* 0190 */ sw     $zero, 0x10($sp)
/* 0194 */ lw     $t9, 0x0($t8)
/* 0198 */ or     $a0, $s0, $zero
/* 019C */ addiu  $a1, $zero, 0x76F
/* 01A0 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 01A4 */ addiu  $a2, $zero, 0x7F
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ b      .L46C
/* 01B4 */ lw     $gp, 0x28($sp)
/* 01B8 */ lhu    $t0, 0xB0($s0)
.L1BC:
/* 01BC */ addiu  $a0, $zero, 0x7
/* 01C0 */ andi   $t1, $t0, 0x2
/* 01C4 */ bnel   $t1, $zero, .L470
/* 01C8 */ lw     $ra, 0x2C($sp)
/* 01CC */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 01D0 */ or     $a1, $s0, $zero
/* 01D4 */ addiu  $a2, $sp, 0x44
/* 01D8 */ jalr   $t9
/* 01DC */ sw     $a3, 0x50($sp)
/* 01E0 */ lw     $gp, 0x28($sp)
/* 01E4 */ lw     $t2, 0xB8($v0)
/* 01E8 */ addiu  $a0, $s0, 0x18
/* 01EC */ lw     $t9, GOT_vec3fDistance($gp)
/* 01F0 */ addiu  $a1, $v0, 0x18
/* 01F4 */ sw     $t2, 0x54($sp)
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lui    $at, 0x42F0
/* 0204 */ mtc1   $at, $f6
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ lw     $a3, 0x50($sp)
/* 0210 */ c.lt.s $f0, $f6
/* 0214 */ swc1   $f0, 0x48($sp)
/* 0218 */ bc1fl  .L3D4
/* 021C */ lw     $a0, 0x0($a3)
/* 0220 */ lw     $a0, 0x0($a3)
/* 0224 */ bnez   $a0, .L26C
/* 0228 */ nop
/* 022C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0230 */ sw     $zero, 0x10($sp)
/* 0234 */ sw     $zero, 0x14($sp)
/* 0238 */ lw     $t3, 0x0($t3)
/* 023C */ sw     $zero, 0x18($sp)
/* 0240 */ sw     $a3, 0x50($sp)
/* 0244 */ lw     $t4, 0x0($t3)
/* 0248 */ or     $a0, $s0, $zero
/* 024C */ addiu  $a1, $zero, 0x782
/* 0250 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0254 */ addiu  $a2, $zero, 0x7F
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $a3, 0x50($sp)
/* 0264 */ lw     $gp, 0x28($sp)
/* 0268 */ lw     $a0, 0x0($a3)
.L26C:
/* 026C */ beqz   $a0, .L46C
/* 0270 */ lw     $t5, 0x54($sp)
/* 0274 */ lui    $at, 0x3F00
/* 0278 */ mtc1   $at, $f0
/* 027C */ lwc1   $f8, 0x9C($t5)
/* 0280 */ lui    $at, 0x3F80
/* 0284 */ mtc1   $at, $f12
/* 0288 */ div.s  $f10, $f8, $f0
/* 028C */ mul.s  $f16, $f10, $f0
/* 0290 */ add.s  $f2, $f16, $f0
/* 0294 */ c.lt.s $f12, $f2
/* 0298 */ nop
/* 029C */ bc1fl  .L2B0
/* 02A0 */ mov.s  $f0, $f2
/* 02A4 */ b      .L2B0
/* 02A8 */ mov.s  $f0, $f12
/* 02AC */ mov.s  $f0, $f2
.L2B0:
/* 02B0 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 02B4 */ sw     $a3, 0x50($sp)
/* 02B8 */ swc1   $f0, 0x3C($sp)
/* 02BC */ lw     $t6, 0x0($t6)
/* 02C0 */ mfc1   $a1, $f0
/* 02C4 */ lw     $t7, 0x0($t6)
/* 02C8 */ lw     $t9, 0x18($t7)  # gDLL_amsfx[5]
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $t8, 0x54($sp)
/* 02D8 */ lui    $at, 0x42F0
/* 02DC */ mtc1   $at, $f18
/* 02E0 */ lbu    $t0, 0xB6($t8)
/* 02E4 */ lw     $gp, 0x28($sp)
/* 02E8 */ lw     $a3, 0x50($sp)
/* 02EC */ beqz   $t0, .L2FC
/* 02F0 */ lwc1   $f0, 0x3C($sp)
/* 02F4 */ mtc1   $zero, $f0
/* 02F8 */ nop
.L2FC:
/* 02FC */ lwc1   $f4, 0x48($sp)
/* 0300 */ mtc1   $at, $f8
/* 0304 */ lui    $at, 0x42FE
/* 0308 */ sub.s  $f6, $f18, $f4
/* 030C */ mtc1   $at, $f16
/* 0310 */ addiu  $a1, $zero, 0x1
/* 0314 */ lui    $at, 0x4F00
/* 0318 */ div.s  $f10, $f6, $f8
/* 031C */ lw     $a0, 0x0($a3)
/* 0320 */ mul.s  $f18, $f10, $f16
/* 0324 */ nop
/* 0328 */ mul.s  $f4, $f18, $f0
/* 032C */ cfc1   $t1, $31
/* 0330 */ ctc1   $a1, $31
/* 0334 */ nop
/* 0338 */ cvt.w.s $f6, $f4
/* 033C */ cfc1   $a1, $31
/* 0340 */ nop
/* 0344 */ andi   $a1, $a1, 0x78
/* 0348 */ beqz   $a1, .L394
/* 034C */ nop
/* 0350 */ mtc1   $at, $f6
/* 0354 */ addiu  $a1, $zero, 0x1
/* 0358 */ sub.s  $f6, $f4, $f6
/* 035C */ ctc1   $a1, $31
/* 0360 */ nop
/* 0364 */ cvt.w.s $f6, $f6
/* 0368 */ cfc1   $a1, $31
/* 036C */ nop
/* 0370 */ andi   $a1, $a1, 0x78
/* 0374 */ bnez   $a1, .L38C
/* 0378 */ nop
/* 037C */ mfc1   $a1, $f6
/* 0380 */ lui    $at, 0x8000
/* 0384 */ b      .L3A4
/* 0388 */ or     $a1, $a1, $at
.L38C:
/* 038C */ b      .L3A4
/* 0390 */ addiu  $a1, $zero, -0x1
.L394:
/* 0394 */ mfc1   $a1, $f6
/* 0398 */ nop
/* 039C */ bltz   $a1, .L38C
/* 03A0 */ nop
.L3A4:
/* 03A4 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 03A8 */ ctc1   $t1, $31
/* 03AC */ andi   $t2, $a1, 0xFF
/* 03B0 */ lw     $t3, 0x0($t3)
/* 03B4 */ or     $a1, $t2, $zero
/* 03B8 */ lw     $t4, 0x0($t3)
/* 03BC */ lw     $t9, 0x14($t4)  # gDLL_amsfx[4]
/* 03C0 */ jalr   $t9
/* 03C4 */ nop
/* 03C8 */ b      .L46C
/* 03CC */ lw     $gp, 0x28($sp)
/* 03D0 */ lw     $a0, 0x0($a3)
.L3D4:
/* 03D4 */ beql   $a0, $zero, .L470
/* 03D8 */ lw     $ra, 0x2C($sp)
/* 03DC */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 03E0 */ sw     $a3, 0x50($sp)
/* 03E4 */ lw     $t5, 0x0($t5)
/* 03E8 */ lw     $t6, 0x0($t5)
/* 03EC */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $a3, 0x50($sp)
/* 03FC */ lw     $gp, 0x28($sp)
/* 0400 */ b      .L46C
/* 0404 */ sw     $zero, 0x0($a3)
/* 0408 */ lhu    $v0, 0x4($a3)
.L40C:
/* 040C */ slti   $at, $v0, 0x15E
/* 0410 */ beqz   $at, .L424
/* 0414 */ or     $v1, $v0, $zero
/* 0418 */ addiu  $t7, $v1, 0x1E
/* 041C */ sh     $t7, 0x4($a3)
/* 0420 */ andi   $v0, $t7, 0xFFFF
.L424:
/* 0424 */ mtc1   $v0, $f8
/* 0428 */ lui    $at, 0x4F80
/* 042C */ bgez   $v0, .L440
/* 0430 */ cvt.s.w $f10, $f8
/* 0434 */ mtc1   $at, $f16
/* 0438 */ nop
/* 043C */ add.s  $f10, $f10, $f16
.L440:
/* 0440 */ lw     $at, GOT_D_8008C958($gp)
/* 0444 */ lh     $t8, 0x2($s0)
/* 0448 */ lwc1   $f18, 0x0($at)
/* 044C */ mtc1   $t8, $f6
/* 0450 */ mul.s  $f4, $f10, $f18
/* 0454 */ cvt.s.w $f8, $f6
/* 0458 */ sub.s  $f16, $f8, $f4
/* 045C */ trunc.w.s $f10, $f16
/* 0460 */ mfc1   $t1, $f10
/* 0464 */ nop
/* 0468 */ sh     $t1, 0x2($s0)
.L46C:
/* 046C */ lw     $ra, 0x2C($sp)
.L470:
/* 0470 */ lw     $s0, 0x24($sp)
/* 0474 */ addiu  $sp, $sp, 0x58
/* 0478 */ jr     $ra
/* 047C */ nop

# export 2
glabel DR_pulley_update
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ jr     $ra
/* 0488 */ nop

# export 3
glabel DR_pulley_print
/* 048C */ lui    $gp, 0x0
/* 0490 */ ori    $gp, $gp, 0x0
/* 0494 */ nop
/* 0498 */ addiu  $sp, $sp, -0x28
/* 049C */ sw     $ra, 0x24($sp)
/* 04A0 */ sw     $gp, 0x20($sp)
/* 04A4 */ lb     $t6, 0x3F($sp)
/* 04A8 */ lw     $t7, 0x38($sp)
/* 04AC */ lui    $at, 0x3F80
/* 04B0 */ beql   $t6, $zero, .L4D4
/* 04B4 */ lw     $ra, 0x24($sp)
/* 04B8 */ lw     $t9, GOT_objDrawModel($gp)
/* 04BC */ mtc1   $at, $f18
/* 04C0 */ sw     $t7, 0x10($sp)
/* 04C4 */ jalr   $t9
/* 04C8 */ swc1   $f18, 0x14($sp)
/* 04CC */ lw     $gp, 0x20($sp)
/* 04D0 */ lw     $ra, 0x24($sp)
.L4D4:
/* 04D4 */ addiu  $sp, $sp, 0x28
/* 04D8 */ jr     $ra
/* 04DC */ nop

# export 4
glabel DR_pulley_free
/* 04E0 */ lui    $gp, 0x0
/* 04E4 */ ori    $gp, $gp, 0x0
/* 04E8 */ nop
/* 04EC */ addiu  $sp, $sp, -0x28
/* 04F0 */ sw     $ra, 0x1C($sp)
/* 04F4 */ sw     $gp, 0x18($sp)
/* 04F8 */ sw     $a1, 0x2C($sp)
/* 04FC */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0500 */ lw     $t6, 0xB8($a0)
/* 0504 */ addiu  $a1, $zero, 0x1A
/* 0508 */ jalr   $t9
/* 050C */ sw     $t6, 0x24($sp)
/* 0510 */ lw     $t7, 0x24($sp)
/* 0514 */ lw     $gp, 0x18($sp)
/* 0518 */ lw     $a0, 0x0($t7)
/* 051C */ beql   $a0, $zero, .L544
/* 0520 */ lw     $ra, 0x1C($sp)
/* 0524 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0528 */ lw     $t8, 0x0($t8)
/* 052C */ lw     $t9, 0x0($t8)
/* 0530 */ lw     $t9, 0x1C($t9)  # gDLL_amsfx[6]
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ lw     $gp, 0x18($sp)
/* 0540 */ lw     $ra, 0x1C($sp)
.L544:
/* 0544 */ addiu  $sp, $sp, 0x28
/* 0548 */ jr     $ra
/* 054C */ nop

# export 5
glabel DR_pulley_getModelFlags
/* 0550 */ sw     $a0, 0x0($sp)
/* 0554 */ or     $v0, $zero, $zero
/* 0558 */ jr     $ra
/* 055C */ nop

# export 6
glabel DR_pulley_getStateSize
/* 0560 */ sw     $a0, 0x0($sp)
/* 0564 */ sw     $a1, 0x4($sp)
/* 0568 */ addiu  $v0, $zero, 0x8
/* 056C */ jr     $ra
/* 0570 */ nop
/* 0574 */ nop
/* 0578 */ nop
/* 057C */ nop

dll_rodata
ro_0:
    .asciz "start sfx\n"
    .balign 4
    .word 0x00000000
