# DLL 705 (id 0x81F0): KT_Lazerlight (objects: KT_Lazerlight)
# text 0x590, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   KT_Lazerlight_ctor
dll_dtor   KT_Lazerlight_dtor
dll_export KT_Lazerlight_setup  # 0
dll_export KT_Lazerlight_control  # 1
dll_export KT_Lazerlight_update  # 2
dll_export KT_Lazerlight_print  # 3
dll_export KT_Lazerlight_free  # 4
dll_export KT_Lazerlight_getModelFlags  # 5
dll_export KT_Lazerlight_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objFreeObject, 0x14
got_import mathRnd, 0x18
got_import gDLL_newlfx, 0x1C
got_import objNewPlacement, 0x20
got_import objSetupObject, 0x24
dll_gp_relocs
    .word KT_Lazerlight_control
    .word KT_Lazerlight_free
    .word KT_Lazerlight_createLight
dll_data_relocs
dll_got_end

dll_text

glabel KT_Lazerlight_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KT_Lazerlight_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KT_Lazerlight_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ sw     $zero, 0x4($v0)
/* 0028 */ sh     $zero, 0x10($v0)
/* 002C */ jr     $ra
/* 0030 */ nop

# export 1
glabel KT_Lazerlight_control
/* 0034 */ lui    $gp, 0x0
/* 0038 */ ori    $gp, $gp, 0x0
/* 003C */ nop
/* 0040 */ addiu  $sp, $sp, -0x30
/* 0044 */ sw     $ra, 0x1C($sp)
/* 0048 */ sw     $gp, 0x18($sp)
/* 004C */ or     $a3, $a0, $zero
/* 0050 */ lw     $v1, 0xB8($a3)
/* 0054 */ lw     $a2, 0x4C($a3)
/* 0058 */ lw     $a1, 0x4($v1)
/* 005C */ beqz   $a1, .L78
/* 0060 */ nop
/* 0064 */ lhu    $t6, 0xB0($a1)
/* 0068 */ andi   $t7, $t6, 0x40
/* 006C */ beqz   $t7, .L78
/* 0070 */ nop
/* 0074 */ sw     $zero, 0x4($v1)
.L78:
/* 0078 */ lw     $t9, GOT_bitTableGet($gp)
/* 007C */ lh     $a0, 0x1A($a2)
/* 0080 */ sw     $a3, 0x30($sp)
/* 0084 */ sw     $a2, 0x2C($sp)
/* 0088 */ jalr   $t9
/* 008C */ sw     $v1, 0x28($sp)
/* 0090 */ sll    $t9, $v0, 16
/* 0094 */ sra    $t0, $t9, 16
/* 0098 */ sll    $a1, $v0, 16
/* 009C */ slti   $at, $t0, 0xF
/* 00A0 */ sra    $t8, $a1, 16
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ lw     $v1, 0x28($sp)
/* 00AC */ lw     $a2, 0x2C($sp)
/* 00B0 */ beqz   $at, .LE4
/* 00B4 */ lw     $a3, 0x30($sp)
/* 00B8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00BC */ lh     $a0, 0x1C($a2)
/* 00C0 */ sw     $a3, 0x30($sp)
/* 00C4 */ sh     $t8, 0x22($sp)
/* 00C8 */ jalr   $t9
/* 00CC */ sw     $v1, 0x28($sp)
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ lw     $v1, 0x28($sp)
/* 00D8 */ lh     $a1, 0x22($sp)
/* 00DC */ beqz   $v0, .L134
/* 00E0 */ lw     $a3, 0x30($sp)
.LE4:
/* 00E4 */ lh     $t1, 0x10($v1)
/* 00E8 */ addiu  $at, $zero, 0x20C
/* 00EC */ beql   $t1, $at, .L118
/* 00F0 */ lui    $at, 0x42FE
/* 00F4 */ lw     $t9, GOT_text($gp)
/* 00F8 */ or     $a0, $a3, $zero
/* 00FC */ addiu  $a1, $zero, 0x20C
/* 0100 */ addiu  $t9, $t9, %lo(KT_Lazerlight_createLight)
/* 0104 */ jalr   $t9
/* 0108 */ sw     $v1, 0x28($sp)
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ lw     $v1, 0x28($sp)
/* 0114 */ lui    $at, 0x42FE
.L118:
/* 0118 */ mtc1   $at, $f4
/* 011C */ lui    $at, 0x437F
/* 0120 */ mtc1   $at, $f6
/* 0124 */ lw     $a1, 0x4($v1)
/* 0128 */ swc1   $f4, 0x8($v1)
/* 012C */ b      .L2D4
/* 0130 */ swc1   $f6, 0xC($v1)
.L134:
/* 0134 */ slti   $at, $a1, 0xD
/* 0138 */ bnel   $at, $zero, .L194
/* 013C */ slti   $at, $a1, 0x9
/* 0140 */ lh     $t2, 0x10($v1)
/* 0144 */ addiu  $at, $zero, 0x20B
/* 0148 */ beql   $t2, $at, .L174
/* 014C */ lui    $at, 0x431F
/* 0150 */ lw     $t9, GOT_text($gp)
/* 0154 */ or     $a0, $a3, $zero
/* 0158 */ addiu  $a1, $zero, 0x20B
/* 015C */ addiu  $t9, $t9, %lo(KT_Lazerlight_createLight)
/* 0160 */ jalr   $t9
/* 0164 */ sw     $v1, 0x28($sp)
/* 0168 */ lw     $gp, 0x18($sp)
/* 016C */ lw     $v1, 0x28($sp)
/* 0170 */ lui    $at, 0x431F
.L174:
/* 0174 */ mtc1   $at, $f8
/* 0178 */ lui    $at, 0x435F
/* 017C */ mtc1   $at, $f10
/* 0180 */ lw     $a1, 0x4($v1)
/* 0184 */ swc1   $f8, 0x8($v1)
/* 0188 */ b      .L2D4
/* 018C */ swc1   $f10, 0xC($v1)
/* 0190 */ slti   $at, $a1, 0x9
.L194:
/* 0194 */ bnel   $at, $zero, .L1F0
/* 0198 */ slti   $at, $a1, 0x5
/* 019C */ lh     $t3, 0x10($v1)
/* 01A0 */ addiu  $at, $zero, 0x20A
/* 01A4 */ beql   $t3, $at, .L1D0
/* 01A8 */ lui    $at, 0x42FE
/* 01AC */ lw     $t9, GOT_text($gp)
/* 01B0 */ or     $a0, $a3, $zero
/* 01B4 */ addiu  $a1, $zero, 0x20A
/* 01B8 */ addiu  $t9, $t9, %lo(KT_Lazerlight_createLight)
/* 01BC */ jalr   $t9
/* 01C0 */ sw     $v1, 0x28($sp)
/* 01C4 */ lw     $gp, 0x18($sp)
/* 01C8 */ lw     $v1, 0x28($sp)
/* 01CC */ lui    $at, 0x42FE
.L1D0:
/* 01D0 */ mtc1   $at, $f16
/* 01D4 */ lui    $at, 0x433F
/* 01D8 */ mtc1   $at, $f18
/* 01DC */ lw     $a1, 0x4($v1)
/* 01E0 */ swc1   $f16, 0x8($v1)
/* 01E4 */ b      .L2D4
/* 01E8 */ swc1   $f18, 0xC($v1)
/* 01EC */ slti   $at, $a1, 0x5
.L1F0:
/* 01F0 */ bnez   $at, .L248
/* 01F4 */ nop
/* 01F8 */ lh     $t4, 0x10($v1)
/* 01FC */ addiu  $at, $zero, 0x209
/* 0200 */ beql   $t4, $at, .L22C
/* 0204 */ lui    $at, 0x42C8
/* 0208 */ lw     $t9, GOT_text($gp)
/* 020C */ or     $a0, $a3, $zero
/* 0210 */ addiu  $a1, $zero, 0x209
/* 0214 */ addiu  $t9, $t9, %lo(KT_Lazerlight_createLight)
/* 0218 */ jalr   $t9
/* 021C */ sw     $v1, 0x28($sp)
/* 0220 */ lw     $gp, 0x18($sp)
/* 0224 */ lw     $v1, 0x28($sp)
/* 0228 */ lui    $at, 0x42C8
.L22C:
/* 022C */ mtc1   $at, $f4
/* 0230 */ lui    $at, 0x4320
/* 0234 */ mtc1   $at, $f6
/* 0238 */ lw     $a1, 0x4($v1)
/* 023C */ swc1   $f4, 0x8($v1)
/* 0240 */ b      .L2D4
/* 0244 */ swc1   $f6, 0xC($v1)
.L248:
/* 0248 */ blezl  $a1, .L2A4
/* 024C */ lw     $a1, 0x4($v1)
/* 0250 */ lh     $t5, 0x10($v1)
/* 0254 */ addiu  $at, $zero, 0x208
/* 0258 */ beql   $t5, $at, .L284
/* 025C */ lui    $at, 0x428C
/* 0260 */ lw     $t9, GOT_text($gp)
/* 0264 */ or     $a0, $a3, $zero
/* 0268 */ addiu  $a1, $zero, 0x208
/* 026C */ addiu  $t9, $t9, %lo(KT_Lazerlight_createLight)
/* 0270 */ jalr   $t9
/* 0274 */ sw     $v1, 0x28($sp)
/* 0278 */ lw     $gp, 0x18($sp)
/* 027C */ lw     $v1, 0x28($sp)
/* 0280 */ lui    $at, 0x428C
.L284:
/* 0284 */ mtc1   $at, $f8
/* 0288 */ lui    $at, 0x430C
/* 028C */ mtc1   $at, $f10
/* 0290 */ lw     $a1, 0x4($v1)
/* 0294 */ swc1   $f8, 0x8($v1)
/* 0298 */ b      .L2D4
/* 029C */ swc1   $f10, 0xC($v1)
/* 02A0 */ lw     $a1, 0x4($v1)
.L2A4:
/* 02A4 */ beqz   $a1, .L2D4
/* 02A8 */ nop
/* 02AC */ lw     $t9, GOT_objFreeObject($gp)
/* 02B0 */ or     $a0, $a1, $zero
/* 02B4 */ sw     $v1, 0x28($sp)
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ lw     $v1, 0x28($sp)
/* 02C4 */ lw     $gp, 0x18($sp)
/* 02C8 */ or     $a1, $zero, $zero
/* 02CC */ sw     $zero, 0x4($v1)
/* 02D0 */ sh     $zero, 0x10($v1)
.L2D4:
/* 02D4 */ beql   $a1, $zero, .L35C
/* 02D8 */ lw     $ra, 0x1C($sp)
/* 02DC */ lw     $a3, 0xB8($a1)
/* 02E0 */ lw     $t6, 0x108($a3)
/* 02E4 */ beql   $t6, $zero, .L35C
/* 02E8 */ lw     $ra, 0x1C($sp)
/* 02EC */ lwc1   $f16, 0x8($v1)
/* 02F0 */ lwc1   $f4, 0xC($v1)
/* 02F4 */ lw     $t9, GOT_mathRnd($gp)
/* 02F8 */ trunc.w.s $f18, $f16
/* 02FC */ sw     $a3, 0x24($sp)
/* 0300 */ trunc.w.s $f6, $f4
/* 0304 */ mfc1   $a0, $f18
/* 0308 */ mfc1   $a1, $f6
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ mtc1   $v0, $f8
/* 0318 */ lw     $gp, 0x18($sp)
/* 031C */ lw     $a3, 0x24($sp)
/* 0320 */ cvt.s.w $f10, $f8
/* 0324 */ lw     $t3, GOT_gDLL_newlfx($gp)
/* 0328 */ lw     $t9, 0x108($a3)
/* 032C */ or     $a1, $zero, $zero
/* 0330 */ lw     $t3, 0x0($t3)
/* 0334 */ lhu    $a0, 0x10($t9)
/* 0338 */ trunc.w.s $f16, $f10
/* 033C */ lw     $t4, 0x0($t3)
/* 0340 */ mfc1   $a2, $f16
/* 0344 */ lw     $t9, 0x1C($t4)  # gDLL_newlfx[6]
/* 0348 */ sll    $t1, $a2, 16
/* 034C */ jalr   $t9
/* 0350 */ sra    $a2, $t1, 16
/* 0354 */ lw     $gp, 0x18($sp)
/* 0358 */ lw     $ra, 0x1C($sp)
.L35C:
/* 035C */ addiu  $sp, $sp, 0x30
/* 0360 */ jr     $ra
/* 0364 */ nop

# export 2
glabel KT_Lazerlight_update
/* 0368 */ sw     $a0, 0x0($sp)
/* 036C */ jr     $ra
/* 0370 */ nop

# export 3
glabel KT_Lazerlight_print
/* 0374 */ sw     $a0, 0x0($sp)
/* 0378 */ sw     $a1, 0x4($sp)
/* 037C */ sw     $a2, 0x8($sp)
/* 0380 */ sw     $a3, 0xC($sp)
/* 0384 */ jr     $ra
/* 0388 */ nop

# export 4
glabel KT_Lazerlight_free
/* 038C */ lui    $gp, 0x0
/* 0390 */ ori    $gp, $gp, 0x0
/* 0394 */ nop
/* 0398 */ addiu  $sp, $sp, -0x28
/* 039C */ sw     $ra, 0x1C($sp)
/* 03A0 */ sw     $gp, 0x18($sp)
/* 03A4 */ bnez   $a1, .L3D8
/* 03A8 */ lw     $v0, 0xB8($a0)
/* 03AC */ lw     $a0, 0x4($v0)
/* 03B0 */ beql   $a0, $zero, .L3DC
/* 03B4 */ lw     $ra, 0x1C($sp)
/* 03B8 */ lw     $t9, GOT_objFreeObject($gp)
/* 03BC */ sw     $v0, 0x24($sp)
/* 03C0 */ jalr   $t9
/* 03C4 */ nop
/* 03C8 */ lw     $v0, 0x24($sp)
/* 03CC */ lw     $gp, 0x18($sp)
/* 03D0 */ sw     $zero, 0x4($v0)
/* 03D4 */ sh     $zero, 0x10($v0)
.L3D8:
/* 03D8 */ lw     $ra, 0x1C($sp)
.L3DC:
/* 03DC */ addiu  $sp, $sp, 0x28
/* 03E0 */ jr     $ra
/* 03E4 */ nop

# export 5
glabel KT_Lazerlight_getModelFlags
/* 03E8 */ sw     $a0, 0x0($sp)
/* 03EC */ or     $v0, $zero, $zero
/* 03F0 */ jr     $ra
/* 03F4 */ nop

# export 6
glabel KT_Lazerlight_getStateSize
/* 03F8 */ sw     $a0, 0x0($sp)
/* 03FC */ sw     $a1, 0x4($sp)
/* 0400 */ addiu  $v0, $zero, 0x14
/* 0404 */ jr     $ra
/* 0408 */ nop

# replaces its LFXEmitter (0x263) by one with the given number and a random range
glabel KT_Lazerlight_createLight
/* 040C */ lui    $gp, 0x0
/* 0410 */ ori    $gp, $gp, 0x0
/* 0414 */ nop
/* 0418 */ addiu  $sp, $sp, -0x38
/* 041C */ sw     $ra, 0x24($sp)
/* 0420 */ sw     $gp, 0x20($sp)
/* 0424 */ sw     $a1, 0x3C($sp)
/* 0428 */ or     $a2, $a0, $zero
/* 042C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0430 */ lw     $t0, 0xB8($a2)
/* 0434 */ lw     $v1, 0x4C($a2)
/* 0438 */ sw     $a2, 0x38($sp)
/* 043C */ addiu  $a0, $zero, 0x28
/* 0440 */ addiu  $a1, $zero, 0x263
/* 0444 */ sw     $t0, 0x34($sp)
/* 0448 */ jalr   $t9
/* 044C */ sw     $v1, 0x30($sp)
/* 0450 */ lw     $a1, 0x3C($sp)
/* 0454 */ lw     $t0, 0x34($sp)
/* 0458 */ lw     $v1, 0x30($sp)
/* 045C */ lw     $gp, 0x20($sp)
/* 0460 */ sw     $v0, 0x2C($sp)
/* 0464 */ sh     $a1, 0x10($t0)
/* 0468 */ lwc1   $f4, 0x8($v1)
/* 046C */ addiu  $t6, $zero, -0x1
/* 0470 */ addiu  $t7, $zero, 0x2
/* 0474 */ swc1   $f4, 0x8($v0)
/* 0478 */ lwc1   $f6, 0xC($v1)
/* 047C */ swc1   $f6, 0xC($v0)
/* 0480 */ lwc1   $f8, 0x10($v1)
/* 0484 */ sh     $t6, 0x22($v0)
/* 0488 */ sb     $t7, 0x4($v0)
/* 048C */ sh     $a1, 0x1E($v0)
/* 0490 */ swc1   $f8, 0x10($v0)
/* 0494 */ lbu    $t8, 0x6($v1)
/* 0498 */ sb     $t8, 0x6($v0)
/* 049C */ lbu    $t9, 0x7($v1)
/* 04A0 */ sb     $t9, 0x7($v0)
/* 04A4 */ lw     $a0, 0x4($t0)
/* 04A8 */ beql   $a0, $zero, .L4CC
/* 04AC */ lw     $v0, 0x38($sp)
/* 04B0 */ lw     $t9, GOT_objFreeObject($gp)
/* 04B4 */ sw     $t0, 0x34($sp)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x20($sp)
/* 04C4 */ lw     $t0, 0x34($sp)
/* 04C8 */ lw     $v0, 0x38($sp)
.L4CC:
/* 04CC */ lw     $t9, GOT_objSetupObject($gp)
/* 04D0 */ lw     $a0, 0x2C($sp)
/* 04D4 */ lw     $t1, 0x30($v0)
/* 04D8 */ lb     $a2, 0xAC($v0)
/* 04DC */ sw     $t0, 0x34($sp)
/* 04E0 */ addiu  $a1, $zero, 0x5
/* 04E4 */ addiu  $a3, $zero, -0x1
/* 04E8 */ jalr   $t9
/* 04EC */ sw     $t1, 0x10($sp)
/* 04F0 */ lw     $t0, 0x34($sp)
/* 04F4 */ lw     $gp, 0x20($sp)
/* 04F8 */ sw     $v0, 0x4($t0)
/* 04FC */ lw     $v1, 0xB8($v0)
/* 0500 */ lw     $t2, 0x108($v1)
/* 0504 */ beql   $t2, $zero, .L57C
/* 0508 */ lw     $ra, 0x24($sp)
/* 050C */ lwc1   $f10, 0x8($t0)
/* 0510 */ lwc1   $f18, 0xC($t0)
/* 0514 */ lw     $t9, GOT_mathRnd($gp)
/* 0518 */ trunc.w.s $f16, $f10
/* 051C */ sw     $v1, 0x28($sp)
/* 0520 */ trunc.w.s $f4, $f18
/* 0524 */ mfc1   $a0, $f16
/* 0528 */ mfc1   $a1, $f4
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ mtc1   $v0, $f6
/* 0538 */ lw     $gp, 0x20($sp)
/* 053C */ lw     $v1, 0x28($sp)
/* 0540 */ cvt.s.w $f8, $f6
/* 0544 */ lw     $t9, GOT_gDLL_newlfx($gp)
/* 0548 */ lw     $t5, 0x108($v1)
/* 054C */ or     $a1, $zero, $zero
/* 0550 */ lw     $t9, 0x0($t9)
/* 0554 */ lhu    $a0, 0x10($t5)
/* 0558 */ trunc.w.s $f10, $f8
/* 055C */ lw     $t1, 0x0($t9)
/* 0560 */ mfc1   $a2, $f10
/* 0564 */ lw     $t9, 0x1C($t1)  # gDLL_newlfx[6]
/* 0568 */ sll    $t7, $a2, 16
/* 056C */ jalr   $t9
/* 0570 */ sra    $a2, $t7, 16
/* 0574 */ lw     $gp, 0x20($sp)
/* 0578 */ lw     $ra, 0x24($sp)
.L57C:
/* 057C */ addiu  $sp, $sp, 0x38
/* 0580 */ jr     $ra
/* 0584 */ nop
/* 0588 */ nop
/* 058C */ nop
