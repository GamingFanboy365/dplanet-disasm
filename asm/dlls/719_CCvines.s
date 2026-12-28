# DLL 719 (id 0x81FE): CCvines (objects: CCvines, FlameWall)
# text 0x530, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 11, 1, 0
dll_ctor   CCvines_ctor
dll_dtor   CCvines_dtor
dll_export CCvines_setup  # 0
dll_export CCvines_control  # 1
dll_export CCvines_update  # 2
dll_export CCvines_print  # 3
dll_export CCvines_free  # 4
dll_export CCvines_getModelFlags  # 5
dll_export CCvines_getStateSize  # 6
dll_export CCvines_kyteCommand  # 7
dll_export CCvines_emptyExport8  # 8
dll_export CCvines_kyteQuery  # 9
dll_export CCvines_getKyteTargetType  # 10
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import gDLL_walkgroups, 0x14
got_import bitTableGet, 0x18
got_import objGetSidekick, 0x1C
got_import objGetPlayer, 0x20
got_import vec3fDistanceSquaredXZ, 0x24
got_import gDLL_hud, 0x28
got_import bitTableSet, 0x2C
got_import mathRnd, 0x30
got_import vec3fRotate, 0x34
got_import gDLL_partfx, 0x38
got_import D_8008C958, 0x3C
got_import gDLL_amsfx, 0x40
got_import objFreeObjectType, 0x44
dll_gp_relocs
    .word CCvines_setup
    .word CCvines_control
    .word CCvines_free
    .word CCvines_kyteCommand
dll_data_relocs
dll_got_end

dll_text

glabel CCvines_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCvines_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCvines_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ mtc1   $zero, $f4
/* 0040 */ addiu  $a1, $zero, 0x30
/* 0044 */ sb     $zero, 0x0($v0)
/* 0048 */ swc1   $f4, 0xC($v0)
/* 004C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $ra, 0x1C($sp)
/* 0060 */ addiu  $sp, $sp, 0x20
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 1
glabel CCvines_control
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ addiu  $sp, $sp, -0x70
/* 007C */ sw     $s1, 0x28($sp)
/* 0080 */ or     $s1, $a0, $zero
/* 0084 */ sw     $ra, 0x34($sp)
/* 0088 */ sw     $gp, 0x30($sp)
/* 008C */ sw     $s2, 0x2C($sp)
/* 0090 */ sw     $s0, 0x24($sp)
/* 0094 */ sdc1   $f20, 0x18($sp)
/* 0098 */ lw     $s0, 0xB8($s1)
/* 009C */ lw     $s2, 0x4C($s1)
/* 00A0 */ lbu    $t6, 0x0($s0)
/* 00A4 */ sltiu  $at, $t6, 0x5
/* 00A8 */ beql   $at, $zero, .L398
/* 00AC */ lw     $ra, 0x34($sp)
/* 00B0 */ lw     $at, GOT_ro($gp)
/* 00B4 */ sll    $t6, $t6, 2
/* 00B8 */ addu   $at, $at, $t6
/* 00BC */ lw     $t6, %lo(jtbl_30)($at)
/* 00C0 */ addu   $t6, $t6, $gp
/* 00C4 */ jr     $t6
/* 00C8 */ nop
.LCC:
/* 00CC */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 00D0 */ or     $a0, $s1, $zero
/* 00D4 */ lhu    $a1, 0x1A($s2)
/* 00D8 */ lw     $t7, 0x0($t7)
/* 00DC */ lw     $t8, 0x0($t7)
/* 00E0 */ lw     $t9, 0x38($t8)  # gDLL_walkgroups[13]
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x30($sp)
/* 00F0 */ beqz   $v0, .L394
/* 00F4 */ sw     $v0, 0x4($s0)
/* 00F8 */ lh     $a0, 0x32($v0)
/* 00FC */ addiu  $at, $zero, -0x1
/* 0100 */ beql   $a0, $at, .L12C
/* 0104 */ addiu  $t2, $zero, 0x1
/* 0108 */ lw     $t9, GOT_bitTableGet($gp)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ beqz   $v0, .L128
/* 0118 */ lw     $gp, 0x30($sp)
/* 011C */ addiu  $t1, $zero, 0x4
/* 0120 */ b      .L394
/* 0124 */ sb     $t1, 0x0($s0)
.L128:
/* 0128 */ addiu  $t2, $zero, 0x1
.L12C:
/* 012C */ b      .L394
/* 0130 */ sb     $t2, 0x0($s0)
.L134:
/* 0134 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x30($sp)
/* 0144 */ beqz   $v0, .L394
/* 0148 */ or     $s0, $v0, $zero
/* 014C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x30($sp)
/* 015C */ addiu  $a0, $v0, 0x18
/* 0160 */ addiu  $a1, $s1, 0x18
/* 0164 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ lbu    $v0, 0x18($s2)
/* 0174 */ lw     $gp, 0x30($sp)
/* 0178 */ multu  $v0, $v0
/* 017C */ mflo   $t3
/* 0180 */ mtc1   $t3, $f4
/* 0184 */ nop
/* 0188 */ cvt.s.w $f6, $f4
/* 018C */ c.le.s $f0, $f6
/* 0190 */ nop
/* 0194 */ bc1fl  .L398
/* 0198 */ lw     $ra, 0x34($sp)
/* 019C */ lw     $t4, 0x68($s0)
/* 01A0 */ or     $a0, $s0, $zero
/* 01A4 */ addiu  $a1, $zero, 0x4
/* 01A8 */ lw     $t5, 0x0($t4)
/* 01AC */ lw     $t9, 0x3C($t5)
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x30($sp)
/* 01BC */ addiu  $a0, $zero, 0x4
/* 01C0 */ lw     $t6, GOT_gDLL_hud($gp)
/* 01C4 */ lw     $t6, 0x0($t6)
/* 01C8 */ lw     $t7, 0x0($t6)
/* 01CC */ lw     $t9, 0x20($t7)  # gDLL_hud[7]
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ beqz   $v0, .L394
/* 01DC */ lw     $gp, 0x30($sp)
/* 01E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01E4 */ addiu  $a0, $zero, 0x46E
/* 01E8 */ lhu    $a1, 0x1A($s2)
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ b      .L394
/* 01F8 */ lw     $gp, 0x30($sp)
.L1FC:
/* 01FC */ lw     $t9, GOT_objGetSidekick($gp)
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lwc1   $f8, 0x10($v0)
/* 020C */ lwc1   $f10, 0x10($s1)
/* 0210 */ mtc1   $zero, $f4
/* 0214 */ lw     $gp, 0x30($sp)
/* 0218 */ sub.s  $f16, $f8, $f10
/* 021C */ lui    $at, 0x4F80
/* 0220 */ swc1   $f16, 0x58($sp)
/* 0224 */ lwc1   $f18, 0x58($sp)
/* 0228 */ lwc1   $f0, 0x58($sp)
/* 022C */ c.le.s $f4, $f18
/* 0230 */ nop
/* 0234 */ bc1fl  .L248
/* 0238 */ neg.s  $f0, $f0
/* 023C */ b      .L248
/* 0240 */ mov.s  $f0, $f18
/* 0244 */ neg.s  $f0, $f0
.L248:
/* 0248 */ lbu    $t8, 0x1D($s2)
/* 024C */ mtc1   $t8, $f6
/* 0250 */ bgez   $t8, .L264
/* 0254 */ cvt.s.w $f8, $f6
/* 0258 */ mtc1   $at, $f10
/* 025C */ nop
/* 0260 */ add.s  $f8, $f8, $f10
.L264:
/* 0264 */ c.le.s $f0, $f8
/* 0268 */ nop
/* 026C */ bc1fl  .L398
/* 0270 */ lw     $ra, 0x34($sp)
/* 0274 */ lbu    $t0, 0x1C($s2)
/* 0278 */ or     $s0, $zero, $zero
/* 027C */ blezl  $t0, .L398
/* 0280 */ lw     $ra, 0x34($sp)
/* 0284 */ mtc1   $zero, $f20
/* 0288 */ nop
.L28C:
/* 028C */ lw     $t9, GOT_mathRnd($gp)
/* 0290 */ lbu    $a1, 0x1E($s2)
/* 0294 */ jalr   $t9
/* 0298 */ negu   $a0, $a1
/* 029C */ lw     $gp, 0x30($sp)
/* 02A0 */ swc1   $f20, 0x5C($sp)
/* 02A4 */ swc1   $f20, 0x58($sp)
/* 02A8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 02AC */ swc1   $f20, 0x54($sp)
/* 02B0 */ or     $a0, $s1, $zero
/* 02B4 */ jalr   $t9
/* 02B8 */ addiu  $a1, $sp, 0x54
/* 02BC */ lw     $gp, 0x30($sp)
/* 02C0 */ addiu  $t1, $zero, -0x1
/* 02C4 */ sw     $t1, 0x10($sp)
/* 02C8 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 02CC */ sw     $zero, 0x14($sp)
/* 02D0 */ or     $a0, $s1, $zero
/* 02D4 */ lw     $t2, 0x0($t2)
/* 02D8 */ addiu  $a1, $zero, 0x3DE
/* 02DC */ addiu  $a2, $sp, 0x48
/* 02E0 */ lw     $t3, 0x0($t2)
/* 02E4 */ or     $a3, $zero, $zero
/* 02E8 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lbu    $t4, 0x1C($s2)
/* 02F8 */ addiu  $s0, $s0, 0x1
/* 02FC */ lw     $gp, 0x30($sp)
/* 0300 */ slt    $at, $s0, $t4
/* 0304 */ bnez   $at, .L28C
/* 0308 */ nop
/* 030C */ b      .L398
/* 0310 */ lw     $ra, 0x34($sp)
.L314:
/* 0314 */ lw     $at, GOT_D_8008C958($gp)
/* 0318 */ lwc1   $f16, 0xC($s0)
/* 031C */ lwc1   $f4, 0x0($at)
/* 0320 */ lui    $at, 0x41F0
/* 0324 */ mtc1   $at, $f6
/* 0328 */ add.s  $f18, $f16, $f4
/* 032C */ swc1   $f18, 0xC($s0)
/* 0330 */ lwc1   $f10, 0xC($s0)
/* 0334 */ c.lt.s $f6, $f10
/* 0338 */ nop
/* 033C */ bc1fl  .L398
/* 0340 */ lw     $ra, 0x34($sp)
/* 0344 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0348 */ lw     $a0, 0x8($s0)
/* 034C */ lw     $t5, 0x0($t5)
/* 0350 */ lw     $t6, 0x0($t5)
/* 0354 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $t7, 0x4($s0)
/* 0364 */ addiu  $at, $zero, -0x1
/* 0368 */ lw     $gp, 0x30($sp)
/* 036C */ lh     $a0, 0x32($t7)
/* 0370 */ beql   $a0, $at, .L390
/* 0374 */ addiu  $t8, $zero, 0x4
/* 0378 */ lw     $t9, GOT_bitTableSet($gp)
/* 037C */ addiu  $a1, $zero, 0x1
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ lw     $gp, 0x30($sp)
/* 038C */ addiu  $t8, $zero, 0x4
.L390:
/* 0390 */ sb     $t8, 0x0($s0)
.L394:
/* 0394 */ lw     $ra, 0x34($sp)
.L398:
/* 0398 */ ldc1   $f20, 0x18($sp)
/* 039C */ lw     $s0, 0x24($sp)
/* 03A0 */ lw     $s1, 0x28($sp)
/* 03A4 */ lw     $s2, 0x2C($sp)
/* 03A8 */ jr     $ra
/* 03AC */ addiu  $sp, $sp, 0x70

# export 2
glabel CCvines_update
/* 03B0 */ sw     $a0, 0x0($sp)
/* 03B4 */ jr     $ra
/* 03B8 */ nop

# export 3
glabel CCvines_print
/* 03BC */ sw     $a0, 0x0($sp)
/* 03C0 */ sw     $a1, 0x4($sp)
/* 03C4 */ sw     $a2, 0x8($sp)
/* 03C8 */ sw     $a3, 0xC($sp)
/* 03CC */ jr     $ra
/* 03D0 */ nop

# export 4
glabel CCvines_free
/* 03D4 */ lui    $gp, 0x0
/* 03D8 */ ori    $gp, $gp, 0x0
/* 03DC */ nop
/* 03E0 */ addiu  $sp, $sp, -0x20
/* 03E4 */ sw     $ra, 0x1C($sp)
/* 03E8 */ sw     $gp, 0x18($sp)
/* 03EC */ sw     $a1, 0x24($sp)
/* 03F0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 03F4 */ addiu  $a1, $zero, 0x30
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lw     $gp, 0x18($sp)
/* 0404 */ lw     $ra, 0x1C($sp)
/* 0408 */ addiu  $sp, $sp, 0x20
/* 040C */ jr     $ra
/* 0410 */ nop

# export 5
glabel CCvines_getModelFlags
/* 0414 */ sw     $a0, 0x0($sp)
/* 0418 */ or     $v0, $zero, $zero
/* 041C */ jr     $ra
/* 0420 */ nop

# export 6
glabel CCvines_getStateSize
/* 0424 */ sw     $a0, 0x0($sp)
/* 0428 */ sw     $a1, 0x4($sp)
/* 042C */ addiu  $v0, $zero, 0x10
/* 0430 */ jr     $ra
/* 0434 */ nop

# same code as FlameObject_kyteCommand: 0: Kyte starts to flame it (sound 0x591), 1: Kyte stops
# export 7
glabel CCvines_kyteCommand
/* 0438 */ lui    $gp, 0x0
/* 043C */ ori    $gp, $gp, 0x0
/* 0440 */ nop
/* 0444 */ addiu  $sp, $sp, -0x38
/* 0448 */ sw     $ra, 0x2C($sp)
/* 044C */ sw     $gp, 0x28($sp)
/* 0450 */ lw     $v1, 0xB8($a0)
/* 0454 */ bnez   $a1, .L4AC
/* 0458 */ or     $a2, $zero, $zero
/* 045C */ addiu  $t6, $zero, 0x2
/* 0460 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0464 */ sb     $t6, 0x0($v1)
/* 0468 */ sw     $v1, 0x34($sp)
/* 046C */ lw     $t7, 0x0($t7)
/* 0470 */ sw     $zero, 0x18($sp)
/* 0474 */ sw     $zero, 0x14($sp)
/* 0478 */ sw     $zero, 0x10($sp)
/* 047C */ lw     $t8, 0x0($t7)
/* 0480 */ addiu  $a1, $zero, 0x591
/* 0484 */ addiu  $a2, $zero, 0x7F
/* 0488 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 048C */ or     $a3, $zero, $zero
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ lw     $v1, 0x34($sp)
/* 049C */ lw     $gp, 0x28($sp)
/* 04A0 */ addiu  $a2, $zero, 0x1
/* 04A4 */ b      .L4D0
/* 04A8 */ sw     $v0, 0x8($v1)
.L4AC:
/* 04AC */ addiu  $v0, $zero, 0x1
/* 04B0 */ bnel   $a1, $v0, .L4D4
/* 04B4 */ or     $v0, $a2, $zero
/* 04B8 */ lbu    $t0, 0x0($v1)
/* 04BC */ addiu  $t1, $zero, 0x3
/* 04C0 */ beql   $v0, $t0, .L4D4
/* 04C4 */ or     $v0, $a2, $zero
/* 04C8 */ sb     $t1, 0x0($v1)
/* 04CC */ addiu  $a2, $zero, 0x1
.L4D0:
/* 04D0 */ or     $v0, $a2, $zero
.L4D4:
/* 04D4 */ lw     $ra, 0x2C($sp)
/* 04D8 */ addiu  $sp, $sp, 0x38
/* 04DC */ jr     $ra
/* 04E0 */ nop

# returns 0
# export 8
glabel CCvines_emptyExport8
/* 04E4 */ sw     $a0, 0x0($sp)
/* 04E8 */ sw     $a1, 0x4($sp)
/* 04EC */ sw     $a2, 0x8($sp)
/* 04F0 */ or     $v0, $zero, $zero
/* 04F4 */ jr     $ra
/* 04F8 */ nop

# always 0
# export 9
glabel CCvines_kyteQuery
/* 04FC */ sw     $a0, 0x0($sp)
/* 0500 */ sw     $a1, 0x4($sp)
/* 0504 */ sw     $a2, 0x8($sp)
/* 0508 */ or     $v0, $zero, $zero
/* 050C */ jr     $ra
/* 0510 */ nop

# 2: target for flaming
# export 10
glabel CCvines_getKyteTargetType
/* 0514 */ sw     $a0, 0x0($sp)
/* 0518 */ addiu  $v0, $zero, 0x2
/* 051C */ jr     $ra
/* 0520 */ nop
/* 0524 */ nop
/* 0528 */ nop
/* 052C */ nop

dll_rodata
ro_0:
    .asciz "trying to flame\n"
    .balign 4
    .asciz "particle\n"
    .balign 4
    .asciz "Start flaming\n"
    .balign 4
jtbl_30:
    .gpword .LCC
    .gpword .L134
    .gpword .L1FC
    .gpword .L314
    .gpword .L394
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
