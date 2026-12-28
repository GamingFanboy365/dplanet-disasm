# DLL 473 (id 0x8108): GPSH_ObjCreator (objects: GPSH_ObjCreator)
# text 0x530, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   GPSH_ObjCreator_ctor
dll_dtor   GPSH_ObjCreator_dtor
dll_export GPSH_ObjCreator_setup  # 0
dll_export GPSH_ObjCreator_control  # 1
dll_export GPSH_ObjCreator_update  # 2
dll_export GPSH_ObjCreator_print  # 3
dll_export GPSH_ObjCreator_free  # 4
dll_export GPSH_ObjCreator_getModelFlags  # 5
dll_export GPSH_ObjCreator_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import dllLoad, 0x14
got_import gDLL_amsfx, 0x18
got_import dllFree, 0x1C
got_import D_8008C950, 0x20
got_import func_800233F4, 0x24
got_import func_800213EC, 0x28
got_import func_80035000, 0x2C
dll_gp_relocs
    .word GPSH_ObjCreator_control
    .word GPSH_ObjCreator_print
dll_data_relocs
dll_got_end

dll_text

glabel GPSH_ObjCreator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel GPSH_ObjCreator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel GPSH_ObjCreator_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ addiu  $v1, $zero, 0xFF
/* 0020 */ lb     $t6, 0x1E($a1)
/* 0024 */ lw     $v0, 0xB8($a0)
/* 0028 */ sw     $zero, 0xE0($a0)
/* 002C */ sll    $t7, $t6, 8
/* 0030 */ sh     $t7, 0x0($a0)
/* 0034 */ addiu  $t8, $zero, 0x64
/* 0038 */ sh     $t8, 0x0($v0)
/* 003C */ sh     $zero, 0x2($v0)
/* 0040 */ lh     $t9, 0x1A($a1)
/* 0044 */ sb     $zero, 0x5($v0)
/* 0048 */ sb     $t9, 0x4($v0)
/* 004C */ sb     $v1, 0x37($a0)
/* 0050 */ sb     $v1, 0x36($a0)
/* 0054 */ jr     $ra
/* 0058 */ nop

# export 1
glabel GPSH_ObjCreator_control
/* 005C */ lui    $gp, 0x0
/* 0060 */ ori    $gp, $gp, 0x0
/* 0064 */ nop
/* 0068 */ addiu  $sp, $sp, -0x50
/* 006C */ sw     $s0, 0x28($sp)
/* 0070 */ or     $s0, $a0, $zero
/* 0074 */ sw     $ra, 0x34($sp)
/* 0078 */ sw     $gp, 0x30($sp)
/* 007C */ sw     $s1, 0x2C($sp)
/* 0080 */ lw     $t6, 0x4C($s0)
/* 0084 */ lw     $t9, GOT_func_800147EC($gp)
/* 0088 */ addiu  $a0, $zero, 0x5AF
/* 008C */ sw     $t6, 0x4C($sp)
/* 0090 */ jalr   $t9
/* 0094 */ lw     $s1, 0xB8($s0)
/* 0098 */ beqz   $v0, .LC4
/* 009C */ lw     $gp, 0x30($sp)
/* 00A0 */ sw     $zero, 0xE0($s0)
/* 00A4 */ addiu  $t7, $zero, 0x64
/* 00A8 */ sh     $t7, 0x0($s1)
/* 00AC */ sh     $zero, 0x2($s1)
/* 00B0 */ sb     $zero, 0x5($s1)
/* 00B4 */ addiu  $t8, $zero, 0xFF
/* 00B8 */ addiu  $t9, $zero, 0xFF
/* 00BC */ sb     $t8, 0x37($s0)
/* 00C0 */ sb     $t9, 0x36($s0)
.LC4:
/* 00C4 */ lbu    $t0, 0x5($s1)
/* 00C8 */ bnel   $t0, $zero, .L484
/* 00CC */ lw     $ra, 0x34($sp)
/* 00D0 */ lbu    $t1, 0x4($s1)
/* 00D4 */ addiu  $at, $zero, 0x6
/* 00D8 */ bnel   $t1, $at, .L1DC
/* 00DC */ lw     $t1, 0xE0($s0)
/* 00E0 */ lw     $t2, 0xE0($s0)
/* 00E4 */ bnel   $t2, $zero, .L1DC
/* 00E8 */ lw     $t1, 0xE0($s0)
/* 00EC */ lw     $t9, GOT_func_800147EC($gp)
/* 00F0 */ addiu  $a0, $zero, 0x5AC
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ beqz   $v0, .L1D8
/* 0100 */ lw     $gp, 0x30($sp)
/* 0104 */ lw     $t9, GOT_dllLoad($gp)
/* 0108 */ addiu  $a0, $zero, 0x102A
/* 010C */ addiu  $a1, $zero, 0x1
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ addiu  $t3, $zero, -0x1
/* 011C */ sw     $v0, 0x38($sp)
/* 0120 */ sw     $t3, 0x10($sp)
/* 0124 */ sw     $zero, 0x14($sp)
/* 0128 */ lw     $t4, 0x0($v0)
/* 012C */ lw     $gp, 0x30($sp)
/* 0130 */ or     $a0, $s0, $zero
/* 0134 */ lw     $t9, 0x4($t4)
/* 0138 */ addiu  $a1, $zero, 0x3
/* 013C */ or     $a2, $zero, $zero
/* 0140 */ jalr   $t9
/* 0144 */ addiu  $a3, $zero, 0x1
/* 0148 */ lw     $t6, 0x38($sp)
/* 014C */ addiu  $t5, $zero, -0x1
/* 0150 */ sw     $t5, 0x10($sp)
/* 0154 */ sw     $zero, 0x14($sp)
/* 0158 */ lw     $t7, 0x0($t6)
/* 015C */ lw     $gp, 0x30($sp)
/* 0160 */ or     $a0, $s0, $zero
/* 0164 */ lw     $t9, 0x4($t7)
/* 0168 */ addiu  $a1, $zero, 0x4
/* 016C */ or     $a2, $zero, $zero
/* 0170 */ jalr   $t9
/* 0174 */ addiu  $a3, $zero, 0x1
/* 0178 */ lw     $gp, 0x30($sp)
/* 017C */ sw     $zero, 0x10($sp)
/* 0180 */ sw     $zero, 0x14($sp)
/* 0184 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0188 */ sw     $zero, 0x18($sp)
/* 018C */ or     $a0, $zero, $zero
/* 0190 */ lw     $t8, 0x0($t8)
/* 0194 */ addiu  $a1, $zero, 0x303
/* 0198 */ addiu  $a2, $zero, 0x7F
/* 019C */ lw     $t0, 0x0($t8)
/* 01A0 */ or     $a3, $zero, $zero
/* 01A4 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x30($sp)
/* 01B4 */ lw     $a0, 0x38($sp)
/* 01B8 */ lw     $t9, GOT_dllFree($gp)
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x30($sp)
/* 01C8 */ addiu  $v1, $zero, 0x1
/* 01CC */ sh     $v1, 0x2($s1)
/* 01D0 */ b      .L2CC
/* 01D4 */ sw     $v1, 0xE0($s0)
.L1D8:
/* 01D8 */ lw     $t1, 0xE0($s0)
.L1DC:
/* 01DC */ bnel   $t1, $zero, .L2D0
/* 01E0 */ lh     $v0, 0x2($s1)
/* 01E4 */ lw     $t9, GOT_func_800147EC($gp)
/* 01E8 */ addiu  $a0, $zero, 0x148
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ beqz   $v0, .L2CC
/* 01F8 */ lw     $gp, 0x30($sp)
/* 01FC */ lw     $t9, GOT_dllLoad($gp)
/* 0200 */ addiu  $a0, $zero, 0x102A
/* 0204 */ addiu  $a1, $zero, 0x1
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ addiu  $t2, $zero, -0x1
/* 0214 */ sw     $v0, 0x38($sp)
/* 0218 */ sw     $t2, 0x10($sp)
/* 021C */ sw     $zero, 0x14($sp)
/* 0220 */ lw     $t3, 0x0($v0)
/* 0224 */ lw     $gp, 0x30($sp)
/* 0228 */ or     $a0, $s0, $zero
/* 022C */ lw     $t9, 0x4($t3)
/* 0230 */ addiu  $a1, $zero, 0x3
/* 0234 */ or     $a2, $zero, $zero
/* 0238 */ jalr   $t9
/* 023C */ addiu  $a3, $zero, 0x1
/* 0240 */ lw     $t5, 0x38($sp)
/* 0244 */ addiu  $t4, $zero, -0x1
/* 0248 */ sw     $t4, 0x10($sp)
/* 024C */ sw     $zero, 0x14($sp)
/* 0250 */ lw     $t6, 0x0($t5)
/* 0254 */ lw     $gp, 0x30($sp)
/* 0258 */ or     $a0, $s0, $zero
/* 025C */ lw     $t9, 0x4($t6)
/* 0260 */ addiu  $a1, $zero, 0x4
/* 0264 */ or     $a2, $zero, $zero
/* 0268 */ jalr   $t9
/* 026C */ addiu  $a3, $zero, 0x1
/* 0270 */ lw     $gp, 0x30($sp)
/* 0274 */ sw     $zero, 0x10($sp)
/* 0278 */ sw     $zero, 0x14($sp)
/* 027C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0280 */ sw     $zero, 0x18($sp)
/* 0284 */ or     $a0, $zero, $zero
/* 0288 */ lw     $t7, 0x0($t7)
/* 028C */ addiu  $a1, $zero, 0x303
/* 0290 */ addiu  $a2, $zero, 0x7F
/* 0294 */ lw     $t8, 0x0($t7)
/* 0298 */ or     $a3, $zero, $zero
/* 029C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x30($sp)
/* 02AC */ lw     $a0, 0x38($sp)
/* 02B0 */ lw     $t9, GOT_dllFree($gp)
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x30($sp)
/* 02C0 */ addiu  $v1, $zero, 0x1
/* 02C4 */ sh     $v1, 0x2($s1)
/* 02C8 */ sw     $v1, 0xE0($s0)
.L2CC:
/* 02CC */ lh     $v0, 0x2($s1)
.L2D0:
/* 02D0 */ beql   $v0, $zero, .L2F8
/* 02D4 */ lbu    $v0, 0x4($s1)
/* 02D8 */ lw     $t1, GOT_D_8008C950($gp)
/* 02DC */ lh     $t0, 0x0($s1)
/* 02E0 */ lbu    $t1, 0x0($t1)
/* 02E4 */ multu  $v0, $t1
/* 02E8 */ mflo   $t2
/* 02EC */ subu   $t3, $t0, $t2
/* 02F0 */ sh     $t3, 0x0($s1)
/* 02F4 */ lbu    $v0, 0x4($s1)
.L2F8:
/* 02F8 */ addiu  $at, $zero, 0x6
/* 02FC */ beql   $v0, $at, .L3D0
/* 0300 */ lh     $t1, 0x0($s1)
/* 0304 */ lh     $t4, 0x0($s1)
/* 0308 */ bgtzl  $t4, .L484
/* 030C */ lw     $ra, 0x34($sp)
/* 0310 */ lw     $t9, GOT_func_800233F4($gp)
/* 0314 */ addiu  $a0, $zero, 0x24
/* 0318 */ addiu  $a1, $v0, 0x1F4
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x30($sp)
/* 0328 */ addiu  $t5, $zero, 0x1
/* 032C */ sb     $t5, 0x5($s1)
/* 0330 */ addiu  $t6, $zero, 0xFF
/* 0334 */ addiu  $t7, $zero, 0x20
/* 0338 */ addiu  $t8, $zero, 0x2
/* 033C */ sb     $t6, 0x7($v0)
/* 0340 */ sb     $t7, 0x4($v0)
/* 0344 */ sb     $t8, 0x5($v0)
/* 0348 */ lwc1   $f4, 0xC($s0)
/* 034C */ lw     $t5, GOT_data($gp)
/* 0350 */ or     $a0, $v0, $zero
/* 0354 */ swc1   $f4, 0x8($v0)
/* 0358 */ lwc1   $f6, 0x10($s0)
/* 035C */ addiu  $t5, $t5, %lo(data_0)
/* 0360 */ addiu  $a1, $zero, 0x5
/* 0364 */ swc1   $f6, 0xC($v0)
/* 0368 */ lwc1   $f8, 0x14($s0)
/* 036C */ addiu  $a3, $zero, -0x1
/* 0370 */ swc1   $f8, 0x10($v0)
/* 0374 */ lbu    $t9, 0x4($s1)
/* 0378 */ addiu  $t1, $t9, 0x1F4
/* 037C */ sh     $t1, 0x0($v0)
/* 0380 */ lh     $t0, 0x0($s0)
/* 0384 */ sra    $t2, $t0, 8
/* 0388 */ sb     $t2, 0x18($v0)
/* 038C */ lbu    $t3, 0x4($s1)
/* 0390 */ sll    $t4, $t3, 1
/* 0394 */ addu   $t6, $t4, $t5
/* 0398 */ lh     $t7, 0x0($t6)
/* 039C */ sh     $t7, 0x1A($v0)
/* 03A0 */ lw     $t9, GOT_func_800213EC($gp)
/* 03A4 */ lw     $t8, 0x30($s0)
/* 03A8 */ lb     $a2, 0xAC($s0)
/* 03AC */ jalr   $t9
/* 03B0 */ sw     $t8, 0x10($sp)
/* 03B4 */ lw     $gp, 0x30($sp)
/* 03B8 */ sb     $zero, 0xAD($v0)
/* 03BC */ addiu  $t9, $zero, 0x64
/* 03C0 */ sh     $t9, 0x0($s1)
/* 03C4 */ b      .L480
/* 03C8 */ sh     $zero, 0x2($s1)
/* 03CC */ lh     $t1, 0x0($s1)
.L3D0:
/* 03D0 */ bgtzl  $t1, .L484
/* 03D4 */ lw     $ra, 0x34($sp)
/* 03D8 */ lw     $t9, GOT_func_800233F4($gp)
/* 03DC */ addiu  $a0, $zero, 0x24
/* 03E0 */ addiu  $a1, $zero, 0x404
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $v1, 0x4C($sp)
/* 03F0 */ lw     $gp, 0x30($sp)
/* 03F4 */ lui    $at, 0x4248
/* 03F8 */ lwc1   $f10, 0x8($v1)
/* 03FC */ mtc1   $at, $f18
/* 0400 */ addiu  $t0, $zero, 0x404
/* 0404 */ swc1   $f10, 0x8($v0)
/* 0408 */ lwc1   $f16, 0xC($v1)
/* 040C */ addiu  $t2, $zero, -0x1
/* 0410 */ addiu  $t7, $zero, -0x3C
/* 0414 */ add.s  $f4, $f16, $f18
/* 0418 */ or     $a0, $v0, $zero
/* 041C */ addiu  $a1, $zero, 0x5
/* 0420 */ addiu  $a3, $zero, -0x1
/* 0424 */ swc1   $f4, 0xC($v0)
/* 0428 */ lwc1   $f6, 0x10($v1)
/* 042C */ sh     $t0, 0x0($v0)
/* 0430 */ sw     $t2, 0x14($v0)
/* 0434 */ swc1   $f6, 0x10($v0)
/* 0438 */ lbu    $t3, 0x4($v1)
/* 043C */ sb     $t3, 0x4($v0)
/* 0440 */ lbu    $t4, 0x5($v1)
/* 0444 */ sb     $t4, 0x5($v0)
/* 0448 */ lbu    $t5, 0x6($v1)
/* 044C */ sb     $t5, 0x6($v0)
/* 0450 */ lbu    $t6, 0x7($v1)
/* 0454 */ sh     $t7, 0x1A($v0)
/* 0458 */ sb     $t6, 0x7($v0)
/* 045C */ lw     $t9, GOT_func_800213EC($gp)
/* 0460 */ lw     $t8, 0x30($s0)
/* 0464 */ lb     $a2, 0xAC($s0)
/* 0468 */ jalr   $t9
/* 046C */ sw     $t8, 0x10($sp)
/* 0470 */ lw     $gp, 0x30($sp)
/* 0474 */ addiu  $t9, $zero, 0x64
/* 0478 */ sh     $t9, 0x0($s1)
/* 047C */ sh     $zero, 0x2($s1)
.L480:
/* 0480 */ lw     $ra, 0x34($sp)
.L484:
/* 0484 */ lw     $s0, 0x28($sp)
/* 0488 */ lw     $s1, 0x2C($sp)
/* 048C */ jr     $ra
/* 0490 */ addiu  $sp, $sp, 0x50

# export 2
glabel GPSH_ObjCreator_update
/* 0494 */ sw     $a0, 0x0($sp)
/* 0498 */ jr     $ra
/* 049C */ nop

# export 3
glabel GPSH_ObjCreator_print
/* 04A0 */ lui    $gp, 0x0
/* 04A4 */ ori    $gp, $gp, 0x0
/* 04A8 */ nop
/* 04AC */ addiu  $sp, $sp, -0x28
/* 04B0 */ sw     $ra, 0x24($sp)
/* 04B4 */ sw     $gp, 0x20($sp)
/* 04B8 */ lb     $t6, 0x3F($sp)
/* 04BC */ lw     $t7, 0x38($sp)
/* 04C0 */ lui    $at, 0x3F80
/* 04C4 */ beql   $t6, $zero, .L4E8
/* 04C8 */ lw     $ra, 0x24($sp)
/* 04CC */ lw     $t9, GOT_func_80035000($gp)
/* 04D0 */ mtc1   $at, $f18
/* 04D4 */ sw     $t7, 0x10($sp)
/* 04D8 */ jalr   $t9
/* 04DC */ swc1   $f18, 0x14($sp)
/* 04E0 */ lw     $gp, 0x20($sp)
/* 04E4 */ lw     $ra, 0x24($sp)
.L4E8:
/* 04E8 */ addiu  $sp, $sp, 0x28
/* 04EC */ jr     $ra
/* 04F0 */ nop

# export 4
glabel GPSH_ObjCreator_free
/* 04F4 */ sw     $a0, 0x0($sp)
/* 04F8 */ sw     $a1, 0x4($sp)
/* 04FC */ jr     $ra
/* 0500 */ nop

# export 5
glabel GPSH_ObjCreator_getModelFlags
/* 0504 */ sw     $a0, 0x0($sp)
/* 0508 */ or     $v0, $zero, $zero
/* 050C */ jr     $ra
/* 0510 */ nop

# export 6
glabel GPSH_ObjCreator_getStateSize
/* 0514 */ sw     $a0, 0x0($sp)
/* 0518 */ sw     $a1, 0x4($sp)
/* 051C */ addiu  $v0, $zero, 0x6
/* 0520 */ jr     $ra
/* 0524 */ nop
/* 0528 */ nop
/* 052C */ nop

dll_rodata
ro_0:
    .asciz "type %d\n"
    .balign 4
    .word 0x00000000

dll_data
data_0:
    .word 0x00280028
    .word 0x00300030
    .word 0x002D002D
    .word 0x00000000
