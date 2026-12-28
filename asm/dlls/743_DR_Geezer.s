# DLL 743 (id 0x8216): DR_Geezer (objects: DR_Geezer)
# text 0x580, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DR_Geezer_ctor
dll_dtor   DR_Geezer_dtor
dll_export DR_Geezer_setup  # 0
dll_export DR_Geezer_control  # 1
dll_export DR_Geezer_update  # 2
dll_export DR_Geezer_print  # 3
dll_export DR_Geezer_free  # 4
dll_export DR_Geezer_getModelFlags  # 5
dll_export DR_Geezer_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_amsfx, 0x14
got_import D_8008C950, 0x18
got_import objFindNearestInGroup, 0x1C
got_import gDLL_partfx, 0x20
dll_gp_relocs
    .word DR_Geezer_setup
    .word DR_Geezer_control
dll_data_relocs
dll_got_end

dll_text

glabel DR_Geezer_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_Geezer_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_Geezer_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a0, 0x38($sp)
/* 0034 */ sw     $a1, 0x3C($sp)
/* 0038 */ sw     $a2, 0x40($sp)
/* 003C */ lw     $t6, 0x38($sp)
/* 0040 */ lw     $t7, 0x3C($sp)
/* 0044 */ lw     $t9, GOT_bitTableGet($gp)
/* 0048 */ lw     $t0, 0xB8($t6)
/* 004C */ lh     $a0, 0x20($t7)
/* 0050 */ jalr   $t9
/* 0054 */ sw     $t0, 0x34($sp)
/* 0058 */ lw     $t0, 0x34($sp)
/* 005C */ andi   $v1, $v0, 0x1
/* 0060 */ sll    $t8, $v1, 7
/* 0064 */ lbu    $t1, 0xC($t0)
/* 0068 */ andi   $t9, $t8, 0x80
/* 006C */ lw     $gp, 0x28($sp)
/* 0070 */ andi   $t2, $t1, 0xFF7F
/* 0074 */ or     $t3, $t9, $t2
/* 0078 */ beqz   $v1, .LF8
/* 007C */ sb     $t3, 0xC($t0)
/* 0080 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0084 */ sw     $zero, 0x10($sp)
/* 0088 */ sw     $zero, 0x14($sp)
/* 008C */ lw     $t4, 0x0($t4)
/* 0090 */ sw     $zero, 0x18($sp)
/* 0094 */ sw     $t0, 0x34($sp)
/* 0098 */ lw     $t5, 0x0($t4)
/* 009C */ lw     $a0, 0x38($sp)
/* 00A0 */ addiu  $a1, $zero, 0x85C
/* 00A4 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 00A8 */ addiu  $a2, $zero, 0x7F
/* 00AC */ or     $a3, $zero, $zero
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x28($sp)
/* 00BC */ sw     $zero, 0x10($sp)
/* 00C0 */ sw     $zero, 0x14($sp)
/* 00C4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 00C8 */ sw     $zero, 0x18($sp)
/* 00CC */ lw     $a0, 0x38($sp)
/* 00D0 */ lw     $t6, 0x0($t6)
/* 00D4 */ addiu  $a1, $zero, 0x85E
/* 00D8 */ addiu  $a2, $zero, 0x7F
/* 00DC */ lw     $t7, 0x0($t6)
/* 00E0 */ or     $a3, $zero, $zero
/* 00E4 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x28($sp)
/* 00F4 */ lw     $t0, 0x34($sp)
.LF8:
/* 00F8 */ lw     $v0, 0x3C($sp)
/* 00FC */ lui    $at, 0x4120
/* 0100 */ mtc1   $at, $f8
/* 0104 */ lh     $t8, 0x1A($v0)
/* 0108 */ lbu    $t2, 0xC($t0)
/* 010C */ sw     $t8, 0x8($t0)
/* 0110 */ lh     $t1, 0x1C($v0)
/* 0114 */ andi   $t3, $t2, 0xFFBF
/* 0118 */ sw     $zero, 0x0($t0)
/* 011C */ mtc1   $t1, $f4
/* 0120 */ sb     $t3, 0xC($t0)
/* 0124 */ cvt.s.w $f6, $f4
/* 0128 */ div.s  $f10, $f6, $f8
/* 012C */ swc1   $f10, 0x4($t0)
/* 0130 */ lw     $ra, 0x2C($sp)
/* 0134 */ jr     $ra
/* 0138 */ addiu  $sp, $sp, 0x38

# export 1
glabel DR_Geezer_control
/* 013C */ lui    $gp, 0x0
/* 0140 */ ori    $gp, $gp, 0x0
/* 0144 */ nop
/* 0148 */ addiu  $sp, $sp, -0x68
/* 014C */ sw     $s2, 0x2C($sp)
/* 0150 */ or     $s2, $a0, $zero
/* 0154 */ sw     $ra, 0x3C($sp)
/* 0158 */ sw     $gp, 0x38($sp)
/* 015C */ sw     $s4, 0x34($sp)
/* 0160 */ sw     $s3, 0x30($sp)
/* 0164 */ sw     $s1, 0x28($sp)
/* 0168 */ sw     $s0, 0x24($sp)
/* 016C */ lui    $at, 0x4220
/* 0170 */ mtc1   $at, $f4
/* 0174 */ lw     $t7, GOT_data($gp)
/* 0178 */ lw     $s3, 0xB8($s2)
/* 017C */ lw     $v0, 0x4C($s2)
/* 0180 */ swc1   $f4, 0x54($sp)
/* 0184 */ addiu  $t7, $t7, %lo(data_0)
/* 0188 */ lw     $at, 0x0($t7)
/* 018C */ addiu  $t6, $sp, 0x48
/* 0190 */ lw     $t0, 0x4($t7)
/* 0194 */ sw     $at, 0x0($t6)
/* 0198 */ lw     $at, 0x8($t7)
/* 019C */ sw     $t0, 0x4($t6)
/* 01A0 */ sw     $at, 0x8($t6)
/* 01A4 */ lw     $t1, 0xC($s3)
/* 01A8 */ srl    $t2, $t1, 31
/* 01AC */ beqz   $t2, .L464
/* 01B0 */ nop
/* 01B4 */ lw     $s4, GOT_D_8008C950($gp)
/* 01B8 */ lw     $t3, 0x0($s3)
/* 01BC */ lbu    $t4, 0x0($s4)
/* 01C0 */ subu   $t5, $t3, $t4
/* 01C4 */ bgez   $t5, .L320
/* 01C8 */ sw     $t5, 0x0($s3)
/* 01CC */ lw     $s1, GOT_gDLL_amsfx($gp)
/* 01D0 */ sw     $zero, 0x10($sp)
/* 01D4 */ sw     $zero, 0x14($sp)
/* 01D8 */ lw     $t8, 0x0($s1)
/* 01DC */ sw     $zero, 0x18($sp)
/* 01E0 */ or     $a0, $s2, $zero
/* 01E4 */ lw     $t6, 0x0($t8)
/* 01E8 */ addiu  $a1, $zero, 0x85B
/* 01EC */ addiu  $a2, $zero, 0x7F
/* 01F0 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 01F4 */ or     $a3, $zero, $zero
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x38($sp)
/* 0204 */ addiu  $a0, $zero, 0x1B
/* 0208 */ or     $a1, $s2, $zero
/* 020C */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0210 */ addiu  $a2, $sp, 0x54
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x38($sp)
/* 0220 */ beqz   $v0, .L30C
/* 0224 */ or     $s0, $v0, $zero
/* 0228 */ lw     $t7, 0x0($s1)
/* 022C */ sw     $zero, 0x10($sp)
/* 0230 */ sw     $zero, 0x14($sp)
/* 0234 */ sw     $zero, 0x18($sp)
/* 0238 */ lw     $t0, 0x0($t7)
/* 023C */ or     $a0, $s2, $zero
/* 0240 */ addiu  $a1, $zero, 0x85F
/* 0244 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0248 */ addiu  $a2, $zero, 0x7F
/* 024C */ or     $a3, $zero, $zero
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x38($sp)
/* 025C */ lui    $at, 0x447A
/* 0260 */ mtc1   $at, $f6
/* 0264 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0268 */ addiu  $a0, $zero, 0x20
/* 026C */ or     $a1, $s2, $zero
/* 0270 */ addiu  $a2, $sp, 0x54
/* 0274 */ jalr   $t9
/* 0278 */ swc1   $f6, 0x54($sp)
/* 027C */ beqz   $v0, .L2D4
/* 0280 */ lw     $gp, 0x38($sp)
/* 0284 */ lwc1   $f8, 0xC($v0)
/* 0288 */ lwc1   $f10, 0xC($s2)
/* 028C */ lui    $at, 0x4348
/* 0290 */ mtc1   $at, $f0
/* 0294 */ sub.s  $f16, $f8, $f10
/* 0298 */ swc1   $f16, 0x48($sp)
/* 029C */ lwc1   $f4, 0x10($s2)
/* 02A0 */ lwc1   $f18, 0x10($v0)
/* 02A4 */ sub.s  $f6, $f18, $f4
/* 02A8 */ lwc1   $f18, 0x48($sp)
/* 02AC */ swc1   $f6, 0x4C($sp)
/* 02B0 */ lwc1   $f10, 0x14($s2)
/* 02B4 */ lwc1   $f8, 0x14($v0)
/* 02B8 */ div.s  $f4, $f18, $f0
/* 02BC */ sub.s  $f16, $f8, $f10
/* 02C0 */ swc1   $f16, 0x50($sp)
/* 02C4 */ lwc1   $f6, 0x50($sp)
/* 02C8 */ div.s  $f8, $f6, $f0
/* 02CC */ swc1   $f4, 0x48($sp)
/* 02D0 */ swc1   $f8, 0x50($sp)
.L2D4:
/* 02D4 */ lwc1   $f10, 0x4($s3)
/* 02D8 */ or     $a0, $s0, $zero
/* 02DC */ addiu  $a1, $sp, 0x48
/* 02E0 */ swc1   $f10, 0x4C($sp)
/* 02E4 */ lw     $t1, 0x68($s0)
/* 02E8 */ lw     $t2, 0x0($t1)
/* 02EC */ lw     $t9, 0x20($t2)
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lbu    $t4, 0xC($s3)
/* 02FC */ lw     $gp, 0x38($sp)
/* 0300 */ ori    $t5, $t4, 0x40
/* 0304 */ b      .L318
/* 0308 */ sb     $t5, 0xC($s3)
.L30C:
/* 030C */ lbu    $t8, 0xC($s3)
/* 0310 */ andi   $t6, $t8, 0xFFBF
/* 0314 */ sb     $t6, 0xC($s3)
.L318:
/* 0318 */ lw     $t7, 0x8($s3)
/* 031C */ sw     $t7, 0x0($s3)
.L320:
/* 0320 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0324 */ addiu  $t0, $zero, -0x1
/* 0328 */ sw     $t0, 0x10($sp)
/* 032C */ lw     $t1, 0x0($s1)
/* 0330 */ sw     $zero, 0x14($sp)
/* 0334 */ or     $a0, $s2, $zero
/* 0338 */ lw     $t2, 0x0($t1)
/* 033C */ addiu  $a1, $zero, 0x5C
/* 0340 */ or     $a2, $zero, $zero
/* 0344 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0348 */ or     $a3, $zero, $zero
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ lw     $t3, 0x8($s3)
/* 0358 */ lw     $t4, 0x0($s3)
/* 035C */ lw     $gp, 0x38($sp)
/* 0360 */ subu   $t5, $t3, $t4
/* 0364 */ slti   $at, $t5, 0x3C
/* 0368 */ beql   $at, $zero, .L500
/* 036C */ lw     $ra, 0x3C($sp)
/* 0370 */ lbu    $t8, 0x0($s4)
/* 0374 */ or     $s0, $zero, $zero
/* 0378 */ bgez   $t8, .L388
/* 037C */ sra    $t6, $t8, 1
/* 0380 */ addiu  $at, $t8, 0x1
/* 0384 */ sra    $t6, $at, 1
.L388:
/* 0388 */ blezl  $t6, .L500
/* 038C */ lw     $ra, 0x3C($sp)
/* 0390 */ lw     $t0, 0x0($s1)
.L394:
/* 0394 */ addiu  $t7, $zero, -0x1
/* 0398 */ sw     $t7, 0x10($sp)
/* 039C */ sw     $zero, 0x14($sp)
/* 03A0 */ lw     $t1, 0x0($t0)
/* 03A4 */ or     $a0, $s2, $zero
/* 03A8 */ addiu  $a1, $zero, 0x5A
/* 03AC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 03B0 */ or     $a2, $zero, $zero
/* 03B4 */ or     $a3, $zero, $zero
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lw     $t3, 0x0($s1)
/* 03C4 */ addiu  $t2, $zero, -0x1
/* 03C8 */ sw     $t2, 0x10($sp)
/* 03CC */ sw     $zero, 0x14($sp)
/* 03D0 */ lw     $t4, 0x0($t3)
/* 03D4 */ lw     $gp, 0x38($sp)
/* 03D8 */ or     $a0, $s2, $zero
/* 03DC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 03E0 */ addiu  $a1, $zero, 0x5B
/* 03E4 */ or     $a2, $zero, $zero
/* 03E8 */ jalr   $t9
/* 03EC */ or     $a3, $zero, $zero
/* 03F0 */ lw     $t5, 0xC($s3)
/* 03F4 */ lw     $gp, 0x38($sp)
/* 03F8 */ addiu  $t7, $zero, -0x1
/* 03FC */ sll    $t6, $t5, 1
/* 0400 */ bgezl  $t6, .L43C
/* 0404 */ lbu    $t2, 0x0($s4)
/* 0408 */ lw     $t0, 0x0($s1)
/* 040C */ sw     $t7, 0x10($sp)
/* 0410 */ sw     $zero, 0x14($sp)
/* 0414 */ lw     $t1, 0x0($t0)
/* 0418 */ or     $a0, $s2, $zero
/* 041C */ addiu  $a1, $zero, 0x679
/* 0420 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0424 */ or     $a2, $zero, $zero
/* 0428 */ or     $a3, $zero, $zero
/* 042C */ jalr   $t9
/* 0430 */ nop
/* 0434 */ lw     $gp, 0x38($sp)
/* 0438 */ lbu    $t2, 0x0($s4)
.L43C:
/* 043C */ addiu  $s0, $s0, 0x1
/* 0440 */ bgez   $t2, .L450
/* 0444 */ sra    $t3, $t2, 1
/* 0448 */ addiu  $at, $t2, 0x1
/* 044C */ sra    $t3, $at, 1
.L450:
/* 0450 */ slt    $at, $s0, $t3
/* 0454 */ bnel   $at, $zero, .L394
/* 0458 */ lw     $t0, 0x0($s1)
/* 045C */ b      .L500
/* 0460 */ lw     $ra, 0x3C($sp)
.L464:
/* 0464 */ lw     $t9, GOT_bitTableGet($gp)
/* 0468 */ lh     $a0, 0x20($v0)
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lbu    $t8, 0xC($s3)
/* 0478 */ andi   $v1, $v0, 0x1
/* 047C */ sll    $t5, $v1, 7
/* 0480 */ andi   $t6, $t8, 0xFF7F
/* 0484 */ or     $t7, $t5, $t6
/* 0488 */ lw     $gp, 0x38($sp)
/* 048C */ beqz   $v1, .L4FC
/* 0490 */ sb     $t7, 0xC($s3)
/* 0494 */ lw     $s1, GOT_gDLL_amsfx($gp)
/* 0498 */ sw     $zero, 0x10($sp)
/* 049C */ sw     $zero, 0x14($sp)
/* 04A0 */ lw     $t0, 0x0($s1)
/* 04A4 */ sw     $zero, 0x18($sp)
/* 04A8 */ or     $a0, $s2, $zero
/* 04AC */ lw     $t1, 0x0($t0)
/* 04B0 */ addiu  $a1, $zero, 0x85C
/* 04B4 */ addiu  $a2, $zero, 0x7F
/* 04B8 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 04BC */ or     $a3, $zero, $zero
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $t2, 0x0($s1)
/* 04CC */ sw     $zero, 0x10($sp)
/* 04D0 */ sw     $zero, 0x14($sp)
/* 04D4 */ sw     $zero, 0x18($sp)
/* 04D8 */ lw     $t3, 0x0($t2)
/* 04DC */ lw     $gp, 0x38($sp)
/* 04E0 */ or     $a0, $s2, $zero
/* 04E4 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 04E8 */ addiu  $a1, $zero, 0x85E
/* 04EC */ addiu  $a2, $zero, 0x7F
/* 04F0 */ jalr   $t9
/* 04F4 */ or     $a3, $zero, $zero
/* 04F8 */ lw     $gp, 0x38($sp)
.L4FC:
/* 04FC */ lw     $ra, 0x3C($sp)
.L500:
/* 0500 */ lw     $s0, 0x24($sp)
/* 0504 */ lw     $s1, 0x28($sp)
/* 0508 */ lw     $s2, 0x2C($sp)
/* 050C */ lw     $s3, 0x30($sp)
/* 0510 */ lw     $s4, 0x34($sp)
/* 0514 */ jr     $ra
/* 0518 */ addiu  $sp, $sp, 0x68

# export 2
glabel DR_Geezer_update
/* 051C */ sw     $a0, 0x0($sp)
/* 0520 */ jr     $ra
/* 0524 */ nop

# export 3
glabel DR_Geezer_print
/* 0528 */ sw     $a0, 0x0($sp)
/* 052C */ sw     $a1, 0x4($sp)
/* 0530 */ sw     $a2, 0x8($sp)
/* 0534 */ sw     $a3, 0xC($sp)
/* 0538 */ jr     $ra
/* 053C */ nop

# export 4
glabel DR_Geezer_free
/* 0540 */ sw     $a0, 0x0($sp)
/* 0544 */ sw     $a1, 0x4($sp)
/* 0548 */ jr     $ra
/* 054C */ nop

# export 5
glabel DR_Geezer_getModelFlags
/* 0550 */ sw     $a0, 0x0($sp)
/* 0554 */ or     $v0, $zero, $zero
/* 0558 */ jr     $ra
/* 055C */ nop

# export 6
glabel DR_Geezer_getStateSize
/* 0560 */ sw     $a0, 0x0($sp)
/* 0564 */ sw     $a1, 0x4($sp)
/* 0568 */ addiu  $v0, $zero, 0x10
/* 056C */ jr     $ra
/* 0570 */ nop
/* 0574 */ nop
/* 0578 */ nop
/* 057C */ nop

dll_rodata
ro_0:
    .asciz " firing "
    .balign 4
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
