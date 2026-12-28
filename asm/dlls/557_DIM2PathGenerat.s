# DLL 557 (id 0x815C): DIM2PathGenerat (objects: DIM2PathGenerat)
# text 0x510, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   DIM2PathGenerat_ctor
dll_dtor   DIM2PathGenerat_dtor
dll_export DIM2PathGenerat_setup  # 0
dll_export DIM2PathGenerat_control  # 1
dll_export DIM2PathGenerat_update  # 2
dll_export DIM2PathGenerat_print  # 3
dll_export DIM2PathGenerat_free  # 4
dll_export DIM2PathGenerat_getModelFlags  # 5
dll_export DIM2PathGenerat_getStateSize  # 6
dll_export DIM2PathGenerat_getPath  # 7
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_curves, 0x14
got_import D_8008C950, 0x18
got_import objGetGroup, 0x1C
got_import objFreeObjectType, 0x20
got_import objNewPlacement, 0x24
got_import objSetupObject, 0x28
dll_gp_relocs
    .word DIM2PathGenerat_control
dll_data_relocs
dll_got_end

dll_text

glabel DIM2PathGenerat_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM2PathGenerat_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM2PathGenerat_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lbu    $t6, 0x1C($a1)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ addiu  $at, $zero, -0x1
/* 0028 */ sll    $t7, $t6, 8
/* 002C */ sh     $t7, 0x0($a0)
/* 0030 */ lh     $t8, 0x18($a1)
/* 0034 */ sh     $t8, 0x5CC($v0)
/* 0038 */ lbu    $t9, 0x1D($a1)
/* 003C */ sh     $t9, 0x5CA($v0)
/* 0040 */ lhu    $t0, 0x1E($a1)
/* 0044 */ sh     $t0, 0x5CE($v0)
/* 0048 */ lh     $v1, 0x20($a1)
/* 004C */ bnel   $v1, $at, .L64
/* 0050 */ sh     $v1, 0x5D0($v0)
/* 0054 */ lhu    $t1, 0x1E($a1)
/* 0058 */ b      .L64
/* 005C */ sh     $t1, 0x5D0($v0)
/* 0060 */ sh     $v1, 0x5D0($v0)
.L64:
/* 0064 */ lbu    $t2, 0x5D3($v0)
/* 0068 */ ori    $t3, $t2, 0x4
/* 006C */ sb     $t3, 0x5D3($v0)
/* 0070 */ lhu    $t4, 0xB0($a0)
/* 0074 */ ori    $t5, $t4, 0x2000
/* 0078 */ sh     $t5, 0xB0($a0)
/* 007C */ jr     $ra
/* 0080 */ nop

# export 1
glabel DIM2PathGenerat_control
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x70
/* 0094 */ sw     $s0, 0x20($sp)
/* 0098 */ or     $s0, $a0, $zero
/* 009C */ sw     $ra, 0x2C($sp)
/* 00A0 */ sw     $gp, 0x28($sp)
/* 00A4 */ sw     $s1, 0x24($sp)
/* 00A8 */ lw     $t0, 0x4C($s0)
/* 00AC */ lw     $t9, GOT_bitTableGet($gp)
/* 00B0 */ lw     $s1, 0xB8($s0)
/* 00B4 */ lh     $a0, 0x22($t0)
/* 00B8 */ jalr   $t9
/* 00BC */ sw     $t0, 0x68($sp)
/* 00C0 */ lw     $gp, 0x28($sp)
/* 00C4 */ beqz   $v0, .L464
/* 00C8 */ lw     $t0, 0x68($sp)
/* 00CC */ lbu    $v0, 0x5D3($s1)
/* 00D0 */ andi   $t6, $v0, 0x4
/* 00D4 */ beqz   $t6, .L1E4
/* 00D8 */ andi   $t7, $v0, 0x2
/* 00DC */ bnez   $t7, .L1FC
/* 00E0 */ addiu  $t8, $zero, 0x15
/* 00E4 */ sw     $t8, 0x54($sp)
/* 00E8 */ lw     $t4, GOT_gDLL_curves($gp)
/* 00EC */ lw     $a2, 0x14($s0)
/* 00F0 */ lwc1   $f14, 0x10($s0)
/* 00F4 */ lwc1   $f12, 0xC($s0)
/* 00F8 */ lw     $t4, 0x0($t4)
/* 00FC */ addiu  $t9, $zero, 0x1
/* 0100 */ addiu  $t3, $zero, 0xA
/* 0104 */ sw     $t3, 0x14($sp)
/* 0108 */ sw     $t9, 0x10($sp)
/* 010C */ sw     $t0, 0x68($sp)
/* 0110 */ lw     $t5, 0x0($t4)
/* 0114 */ addiu  $a3, $sp, 0x54
/* 0118 */ lw     $t9, 0x14($t5)  # gDLL_curves[4]
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ addiu  $at, $zero, -0x1
/* 0128 */ lw     $gp, 0x28($sp)
/* 012C */ lw     $t0, 0x68($sp)
/* 0130 */ beq    $v0, $at, .L1FC
/* 0134 */ or     $a0, $v0, $zero
/* 0138 */ lw     $t6, GOT_gDLL_curves($gp)
/* 013C */ sw     $t0, 0x68($sp)
/* 0140 */ lw     $t6, 0x0($t6)
/* 0144 */ lw     $t7, 0x0($t6)
/* 0148 */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x28($sp)
/* 0158 */ sw     $v0, 0x60($sp)
/* 015C */ or     $a0, $v0, $zero
/* 0160 */ lw     $t8, GOT_gDLL_curves($gp)
/* 0164 */ lw     $t8, 0x0($t8)
/* 0168 */ lw     $t3, 0x0($t8)
/* 016C */ lw     $t9, 0x74($t3)  # gDLL_curves[28]
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x28($sp)
/* 017C */ addiu  $t4, $s1, 0x5AC
/* 0180 */ sw     $t4, 0x10($sp)
/* 0184 */ lw     $t5, GOT_gDLL_curves($gp)
/* 0188 */ lw     $a0, 0x60($sp)
/* 018C */ addiu  $a1, $s1, 0xC
/* 0190 */ lw     $t5, 0x0($t5)
/* 0194 */ addiu  $a2, $s1, 0x1EC
/* 0198 */ addiu  $a3, $s1, 0x3CC
/* 019C */ lw     $t6, 0x0($t5)
/* 01A0 */ lw     $t9, 0x78($t6)  # gDLL_curves[29]
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lbu    $t7, 0x5D3($s1)
/* 01B0 */ lw     $a0, 0x60($sp)
/* 01B4 */ lw     $gp, 0x28($sp)
/* 01B8 */ lw     $t0, 0x68($sp)
/* 01BC */ ori    $t8, $t7, 0x2
/* 01C0 */ sb     $v0, 0x5D2($s1)
/* 01C4 */ sb     $t8, 0x5D3($s1)
/* 01C8 */ lwc1   $f4, 0x8($a0)
/* 01CC */ swc1   $f4, 0x0($s1)
/* 01D0 */ lwc1   $f6, 0xC($a0)
/* 01D4 */ swc1   $f6, 0x4($s1)
/* 01D8 */ lwc1   $f8, 0x10($a0)
/* 01DC */ b      .L1FC
/* 01E0 */ swc1   $f8, 0x8($s1)
.L1E4:
/* 01E4 */ lwc1   $f10, 0xC($s0)
/* 01E8 */ swc1   $f10, 0x0($s1)
/* 01EC */ lwc1   $f16, 0x10($s0)
/* 01F0 */ swc1   $f16, 0x4($s1)
/* 01F4 */ lwc1   $f18, 0x14($s0)
/* 01F8 */ swc1   $f18, 0x8($s1)
.L1FC:
/* 01FC */ lw     $t4, GOT_D_8008C950($gp)
/* 0200 */ lh     $t3, 0x5CA($s1)
/* 0204 */ addiu  $a0, $zero, 0x31
/* 0208 */ lbu    $t4, 0x0($t4)
/* 020C */ subu   $t5, $t3, $t4
/* 0210 */ sh     $t5, 0x5CA($s1)
/* 0214 */ lh     $t6, 0x5CA($s1)
/* 0218 */ bgtzl  $t6, .L468
/* 021C */ lw     $ra, 0x2C($sp)
/* 0220 */ lbu    $v0, 0x5D3($s1)
/* 0224 */ lh     $t9, 0x5CC($s1)
/* 0228 */ addiu  $a1, $sp, 0x48
/* 022C */ andi   $t7, $v0, 0xFFFE
/* 0230 */ sb     $t7, 0x5D3($s1)
/* 0234 */ sh     $t9, 0x5CA($s1)
/* 0238 */ lw     $t9, GOT_objGetGroup($gp)
/* 023C */ andi   $t1, $v0, 0x1
/* 0240 */ sw     $t1, 0x50($sp)
/* 0244 */ jalr   $t9
/* 0248 */ sw     $t0, 0x68($sp)
/* 024C */ lw     $t8, 0x48($sp)
/* 0250 */ lw     $gp, 0x28($sp)
/* 0254 */ lw     $t0, 0x68($sp)
/* 0258 */ lw     $t1, 0x50($sp)
/* 025C */ or     $t2, $v0, $zero
/* 0260 */ blez   $t8, .L3A0
/* 0264 */ or     $a2, $zero, $zero
/* 0268 */ sll    $t3, $t1, 1
/* 026C */ addu   $t4, $s1, $t3
/* 0270 */ lh     $a0, 0x5CE($t4)
/* 0274 */ or     $a3, $zero, $zero
/* 0278 */ or     $v1, $v0, $zero
.L27C:
/* 027C */ lw     $t5, 0x0($v1)
/* 0280 */ lw     $t7, 0x48($sp)
/* 0284 */ lh     $t6, 0x46($t5)
/* 0288 */ bne    $t6, $a0, .L38C
/* 028C */ addu   $v0, $t2, $a3
/* 0290 */ lw     $t9, 0x0($v0)
/* 0294 */ lwc1   $f4, 0x0($s1)
/* 0298 */ addiu  $a2, $zero, 0x1
/* 029C */ lw     $a1, 0x4C($t9)
/* 02A0 */ swc1   $f4, 0x8($a1)
/* 02A4 */ lwc1   $f6, 0x4($s1)
/* 02A8 */ swc1   $f6, 0xC($a1)
/* 02AC */ lwc1   $f8, 0x8($s1)
/* 02B0 */ swc1   $f8, 0x10($a1)
/* 02B4 */ lw     $t7, 0x14($t0)
/* 02B8 */ sw     $t7, 0x14($a1)
/* 02BC */ lw     $a0, 0x0($v0)
/* 02C0 */ sw     $t1, 0x50($sp)
/* 02C4 */ sw     $v0, 0x38($sp)
/* 02C8 */ lw     $t8, 0x68($a0)
/* 02CC */ lw     $t3, 0x0($t8)
/* 02D0 */ lw     $t9, 0x4($t3)
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lw     $gp, 0x28($sp)
/* 02E0 */ lw     $v0, 0x38($sp)
/* 02E4 */ addiu  $a1, $zero, 0x31
/* 02E8 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 02EC */ lw     $a0, 0x0($v0)
/* 02F0 */ sw     $zero, 0x44($sp)
/* 02F4 */ jalr   $t9
/* 02F8 */ or     $a2, $zero, $zero
/* 02FC */ lw     $gp, 0x28($sp)
/* 0300 */ addiu  $a0, $zero, 0x31
/* 0304 */ addiu  $a1, $sp, 0x48
/* 0308 */ lw     $t9, GOT_objGetGroup($gp)
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $t4, 0x48($sp)
/* 0318 */ lw     $gp, 0x28($sp)
/* 031C */ lw     $a2, 0x44($sp)
/* 0320 */ blez   $t4, .L374
/* 0324 */ lw     $t1, 0x50($sp)
/* 0328 */ andi   $a1, $t4, 0x3
/* 032C */ beqz   $a1, .L354
/* 0330 */ or     $a0, $a1, $zero
/* 0334 */ sll    $t5, $a2, 2
/* 0338 */ addu   $v1, $v0, $t5
.L33C:
/* 033C */ addiu  $a2, $a2, 0x1
/* 0340 */ bne    $a0, $a2, .L33C
/* 0344 */ addiu  $v1, $v1, 0x4
/* 0348 */ lw     $t6, 0x48($sp)
/* 034C */ beql   $a2, $t6, .L378
/* 0350 */ lbu    $t4, 0x5D3($s1)
.L354:
/* 0354 */ lw     $t7, 0x48($sp)
/* 0358 */ sll    $t3, $a2, 2
/* 035C */ addu   $v1, $v0, $t3
/* 0360 */ sll    $t8, $t7, 2
/* 0364 */ addu   $a0, $t8, $v0
/* 0368 */ addiu  $v1, $v1, 0x10
.L36C:
/* 036C */ bnel   $v1, $a0, .L36C
/* 0370 */ addiu  $v1, $v1, 0x10
.L374:
/* 0374 */ lbu    $t4, 0x5D3($s1)
.L378:
/* 0378 */ xori   $t9, $t1, 0x1
/* 037C */ andi   $t5, $t9, 0x1
/* 0380 */ or     $t6, $t4, $t5
/* 0384 */ b      .L464
/* 0388 */ sb     $t6, 0x5D3($s1)
.L38C:
/* 038C */ addiu  $a2, $a2, 0x1
/* 0390 */ slt    $at, $a2, $t7
/* 0394 */ addiu  $a3, $a3, 0x4
/* 0398 */ bnez   $at, .L27C
/* 039C */ addiu  $v1, $v1, 0x4
.L3A0:
/* 03A0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 03A4 */ sll    $t8, $t1, 1
/* 03A8 */ addu   $t3, $s1, $t8
/* 03AC */ lh     $a1, 0x5CE($t3)
/* 03B0 */ sw     $t1, 0x50($sp)
/* 03B4 */ sw     $t0, 0x68($sp)
/* 03B8 */ jalr   $t9
/* 03BC */ addiu  $a0, $zero, 0x24
/* 03C0 */ lwc1   $f10, 0x0($s1)
/* 03C4 */ lw     $gp, 0x28($sp)
/* 03C8 */ lw     $t0, 0x68($sp)
/* 03CC */ swc1   $f10, 0x8($v0)
/* 03D0 */ lwc1   $f16, 0x4($s1)
/* 03D4 */ addiu  $t6, $zero, 0xFF
/* 03D8 */ or     $a0, $v0, $zero
/* 03DC */ swc1   $f16, 0xC($v0)
/* 03E0 */ lwc1   $f18, 0x8($s1)
/* 03E4 */ addiu  $a1, $zero, 0x5
/* 03E8 */ addiu  $a3, $zero, -0x1
/* 03EC */ swc1   $f18, 0x10($v0)
/* 03F0 */ lbu    $t9, 0x4($t0)
/* 03F4 */ sb     $t9, 0x4($v0)
/* 03F8 */ lbu    $t4, 0x6($t0)
/* 03FC */ sb     $t4, 0x6($v0)
/* 0400 */ lbu    $t5, 0x5($t0)
/* 0404 */ sb     $t6, 0x7($v0)
/* 0408 */ sb     $t5, 0x5($v0)
/* 040C */ lbu    $t7, 0x3($t0)
/* 0410 */ sb     $t7, 0x3($v0)
/* 0414 */ lbu    $t8, 0x1C($t0)
/* 0418 */ sb     $t8, 0x18($v0)
/* 041C */ lbu    $t3, 0x1A($t0)
/* 0420 */ sh     $t3, 0x1A($v0)
/* 0424 */ lbu    $t9, 0x1B($t0)
/* 0428 */ sh     $t9, 0x1C($v0)
/* 042C */ lw     $t4, 0x14($t0)
/* 0430 */ sw     $t4, 0x14($v0)
/* 0434 */ lw     $t9, GOT_objSetupObject($gp)
/* 0438 */ lb     $a2, 0xAC($s0)
/* 043C */ sw     $zero, 0x10($sp)
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ lw     $t1, 0x50($sp)
/* 044C */ lbu    $t6, 0x5D3($s1)
/* 0450 */ lw     $gp, 0x28($sp)
/* 0454 */ xori   $t5, $t1, 0x1
/* 0458 */ andi   $t7, $t5, 0x1
/* 045C */ or     $t8, $t6, $t7
/* 0460 */ sb     $t8, 0x5D3($s1)
.L464:
/* 0464 */ lw     $ra, 0x2C($sp)
.L468:
/* 0468 */ lw     $s0, 0x20($sp)
/* 046C */ lw     $s1, 0x24($sp)
/* 0470 */ jr     $ra
/* 0474 */ addiu  $sp, $sp, 0x70

# export 2
glabel DIM2PathGenerat_update
/* 0478 */ sw     $a0, 0x0($sp)
/* 047C */ jr     $ra
/* 0480 */ nop

# export 3
glabel DIM2PathGenerat_print
/* 0484 */ sw     $a0, 0x0($sp)
/* 0488 */ sw     $a1, 0x4($sp)
/* 048C */ sw     $a2, 0x8($sp)
/* 0490 */ sw     $a3, 0xC($sp)
/* 0494 */ jr     $ra
/* 0498 */ nop

# export 4
glabel DIM2PathGenerat_free
/* 049C */ sw     $a0, 0x0($sp)
/* 04A0 */ sw     $a1, 0x4($sp)
/* 04A4 */ jr     $ra
/* 04A8 */ nop

# export 5
glabel DIM2PathGenerat_getModelFlags
/* 04AC */ sw     $a0, 0x0($sp)
/* 04B0 */ or     $v0, $zero, $zero
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# export 6
glabel DIM2PathGenerat_getStateSize
/* 04BC */ sw     $a0, 0x0($sp)
/* 04C0 */ sw     $a1, 0x4($sp)
/* 04C4 */ addiu  $v0, $zero, 0x5D4
/* 04C8 */ jr     $ra
/* 04CC */ nop

# export 7; gives pointers to the spline arrays (x, y, z, attributes) and returns the point count
# export 7
glabel DIM2PathGenerat_getPath
/* 04D0 */ lw     $v1, 0xB8($a0)
/* 04D4 */ addiu  $t6, $v1, 0xC
/* 04D8 */ sw     $t6, 0x0($a1)
/* 04DC */ addiu  $t7, $v1, 0x1EC
/* 04E0 */ sw     $t7, 0x0($a2)
/* 04E4 */ addiu  $t8, $v1, 0x3CC
/* 04E8 */ sw     $t8, 0x0($a3)
/* 04EC */ lw     $t9, 0x10($sp)
/* 04F0 */ addiu  $t0, $v1, 0x5AC
/* 04F4 */ beql   $t9, $zero, .L504
/* 04F8 */ lbu    $v0, 0x5D2($v1)
/* 04FC */ sw     $t0, 0x0($t9)
/* 0500 */ lbu    $v0, 0x5D2($v1)
.L504:
/* 0504 */ jr     $ra
/* 0508 */ nop
/* 050C */ nop

dll_rodata
ro_0:
    .asciz "DIM2pathgenerator: Cannot find start node\n"
    .balign 4
    .asciz "still in the obj type list\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
