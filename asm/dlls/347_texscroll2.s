# DLL 347 (id 0x808A): texscroll2 (objects: texscroll2)
# text 0x4A0, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   texscroll2_ctor
dll_dtor   texscroll2_dtor
dll_export texscroll2_setup  # 0
dll_export texscroll2_control  # 1
dll_export texscroll2_update  # 2
dll_export texscroll2_print  # 3
dll_export texscroll2_free  # 4
dll_export texscroll2_getModelFlags  # 5
dll_export texscroll2_getStateSize  # 6
dll_export texscroll2_setSpeedY  # 7
dll_header_end

dll_got
got_import trackFindBlock, 0x10
got_import trackGetBlockByIndex, 0x14
got_import objDrawModel, 0x18
got_import mapSetupGetList, 0x1C
got_import func_8003E960, 0x20
got_import texScrollSet, 0x24
got_import texScrollAdd, 0x28
dll_gp_relocs
    .word texscroll2_setup
    .word texscroll2_control
    .word texscroll2_print
    .word texscroll2_apply
dll_data_relocs
dll_got_end

dll_text

glabel texscroll2_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel texscroll2_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel texscroll2_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ lw     $a3, 0xB8($a0)
/* 0034 */ lb     $t6, 0x1E($a1)
/* 0038 */ sb     $t6, 0x9($a3)
/* 003C */ lb     $t7, 0x1F($a1)
/* 0040 */ sb     $t7, 0xA($a3)
/* 0044 */ lb     $t8, 0x1C($a1)
/* 0048 */ sb     $t8, 0xB($a3)
/* 004C */ lb     $t9, 0x1D($a1)
/* 0050 */ bnez   $a2, .L70
/* 0054 */ sb     $t9, 0xC($a3)
/* 0058 */ lw     $t9, GOT_text($gp)
/* 005C */ or     $a1, $a3, $zero
/* 0060 */ addiu  $t9, $t9, %lo(texscroll2_apply)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x18($sp)
.L70:
/* 0070 */ lw     $ra, 0x1C($sp)
/* 0074 */ addiu  $sp, $sp, 0x20
/* 0078 */ jr     $ra
/* 007C */ nop

# export 1
glabel texscroll2_control
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ addiu  $sp, $sp, -0x20
/* 0090 */ sw     $ra, 0x1C($sp)
/* 0094 */ sw     $gp, 0x18($sp)
/* 0098 */ sw     $s0, 0x14($sp)
/* 009C */ or     $a3, $a0, $zero
/* 00A0 */ lw     $t9, GOT_trackFindBlock($gp)
/* 00A4 */ lw     $s0, 0xB8($a3)
/* 00A8 */ lwc1   $f12, 0xC($a3)
/* 00AC */ lwc1   $f14, 0x10($a3)
/* 00B0 */ lw     $a2, 0x14($a3)
/* 00B4 */ jalr   $t9
/* 00B8 */ sw     $a3, 0x20($sp)
/* 00BC */ lw     $gp, 0x18($sp)
/* 00C0 */ or     $a0, $v0, $zero
/* 00C4 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ bnez   $v0, .LE8
/* 00D8 */ lw     $a3, 0x20($sp)
/* 00DC */ addiu  $t6, $zero, 0x1
/* 00E0 */ b      .L114
/* 00E4 */ sb     $t6, 0x8($s0)
.LE8:
/* 00E8 */ lbu    $t7, 0x8($s0)
/* 00EC */ beql   $t7, $zero, .L118
/* 00F0 */ lw     $ra, 0x1C($sp)
/* 00F4 */ lw     $t9, GOT_text($gp)
/* 00F8 */ or     $a0, $a3, $zero
/* 00FC */ or     $a1, $s0, $zero
/* 0100 */ addiu  $t9, $t9, %lo(texscroll2_apply)
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ sb     $zero, 0x8($s0)
.L114:
/* 0114 */ lw     $ra, 0x1C($sp)
.L118:
/* 0118 */ lw     $s0, 0x14($sp)
/* 011C */ addiu  $sp, $sp, 0x20
/* 0120 */ jr     $ra
/* 0124 */ nop

# export 2
glabel texscroll2_update
/* 0128 */ sw     $a0, 0x0($sp)
/* 012C */ jr     $ra
/* 0130 */ nop

# export 3
glabel texscroll2_print
/* 0134 */ lui    $gp, 0x0
/* 0138 */ ori    $gp, $gp, 0x0
/* 013C */ nop
/* 0140 */ addiu  $sp, $sp, -0x28
/* 0144 */ sw     $ra, 0x24($sp)
/* 0148 */ sw     $gp, 0x20($sp)
/* 014C */ lb     $t6, 0x3F($sp)
/* 0150 */ lw     $t7, 0x38($sp)
/* 0154 */ lui    $at, 0x3F80
/* 0158 */ beql   $t6, $zero, .L17C
/* 015C */ lw     $ra, 0x24($sp)
/* 0160 */ lw     $t9, GOT_objDrawModel($gp)
/* 0164 */ mtc1   $at, $f18
/* 0168 */ sw     $t7, 0x10($sp)
/* 016C */ jalr   $t9
/* 0170 */ swc1   $f18, 0x14($sp)
/* 0174 */ lw     $gp, 0x20($sp)
/* 0178 */ lw     $ra, 0x24($sp)
.L17C:
/* 017C */ addiu  $sp, $sp, 0x28
/* 0180 */ jr     $ra
/* 0184 */ nop

# export 4
glabel texscroll2_free
/* 0188 */ sw     $a0, 0x0($sp)
/* 018C */ sw     $a1, 0x4($sp)
/* 0190 */ jr     $ra
/* 0194 */ nop

# export 5
glabel texscroll2_getModelFlags
/* 0198 */ sw     $a0, 0x0($sp)
/* 019C */ or     $v0, $zero, $zero
/* 01A0 */ jr     $ra
/* 01A4 */ nop

# export 6
glabel texscroll2_getStateSize
/* 01A8 */ sw     $a0, 0x0($sp)
/* 01AC */ sw     $a1, 0x4($sp)
/* 01B0 */ addiu  $v0, $zero, 0x10
/* 01B4 */ jr     $ra
/* 01B8 */ nop

# finds the shapes with its one or two textures in the map block and sets their scrolling
glabel texscroll2_apply
/* 01BC */ lui    $gp, 0x0
/* 01C0 */ ori    $gp, $gp, 0x0
/* 01C4 */ nop
/* 01C8 */ addiu  $sp, $sp, -0x58
/* 01CC */ sw     $s1, 0x34($sp)
/* 01D0 */ or     $s1, $a1, $zero
/* 01D4 */ sw     $ra, 0x54($sp)
/* 01D8 */ sw     $gp, 0x50($sp)
/* 01DC */ sw     $s7, 0x4C($sp)
/* 01E0 */ sw     $s6, 0x48($sp)
/* 01E4 */ sw     $s5, 0x44($sp)
/* 01E8 */ sw     $s4, 0x40($sp)
/* 01EC */ sw     $s3, 0x3C($sp)
/* 01F0 */ sw     $s2, 0x38($sp)
/* 01F4 */ sw     $s0, 0x30($sp)
/* 01F8 */ lw     $t9, GOT_trackFindBlock($gp)
/* 01FC */ lw     $s2, 0x4C($a0)
/* 0200 */ lwc1   $f12, 0xC($a0)
/* 0204 */ lwc1   $f14, 0x10($a0)
/* 0208 */ jalr   $t9
/* 020C */ lw     $a2, 0x14($a0)
/* 0210 */ lw     $gp, 0x50($sp)
/* 0214 */ or     $a0, $v0, $zero
/* 0218 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x50($sp)
/* 0228 */ bnez   $v0, .L23C
/* 022C */ or     $s3, $v0, $zero
/* 0230 */ addiu  $t6, $zero, 0x1
/* 0234 */ b      .L43C
/* 0238 */ sb     $t6, 0x8($s1)
.L23C:
/* 023C */ lw     $t9, GOT_mapSetupGetList($gp)
/* 0240 */ addiu  $a0, $zero, 0xE
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x50($sp)
/* 0250 */ beqz   $v0, .L43C
/* 0254 */ or     $s0, $v0, $zero
/* 0258 */ lh     $t7, 0x18($s2)
/* 025C */ sll    $t8, $t7, 2
/* 0260 */ addu   $t9, $v0, $t8
/* 0264 */ lw     $a0, 0x0($t9)
/* 0268 */ lw     $t9, GOT_func_8003E960($gp)
/* 026C */ negu   $a0, $a0
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ beqz   $v0, .L43C
/* 027C */ lw     $gp, 0x50($sp)
/* 0280 */ lbu    $a1, 0x4A($s3)
/* 0284 */ or     $a0, $zero, $zero
/* 0288 */ addiu  $t3, $zero, -0x1
/* 028C */ blez   $a1, .L2B4
/* 0290 */ nop
/* 0294 */ lw     $v1, 0x0($s3)
.L298:
/* 0298 */ lw     $t0, 0x0($v1)
/* 029C */ beq    $v0, $t0, .L2B4
/* 02A0 */ nop
/* 02A4 */ addiu  $a0, $a0, 0x1
/* 02A8 */ slt    $at, $a0, $a1
/* 02AC */ bnez   $at, .L298
/* 02B0 */ addiu  $v1, $v1, 0xC
.L2B4:
/* 02B4 */ beq    $a0, $a1, .L43C
/* 02B8 */ addiu  $at, $zero, -0x1
/* 02BC */ lbu    $s6, 0x0($v0)
/* 02C0 */ lbu    $s7, 0x1($v0)
/* 02C4 */ sw     $a0, 0x0($s1)
/* 02C8 */ sw     $t3, 0x4($s1)
/* 02CC */ lh     $v1, 0x20($s2)
/* 02D0 */ sll    $s4, $s6, 6
/* 02D4 */ sll    $s5, $s7, 6
/* 02D8 */ or     $s6, $s4, $zero
/* 02DC */ beq    $v1, $at, .L358
/* 02E0 */ or     $s7, $s5, $zero
/* 02E4 */ sll    $t4, $v1, 2
/* 02E8 */ lw     $t9, GOT_func_8003E960($gp)
/* 02EC */ addu   $t5, $s0, $t4
/* 02F0 */ lw     $a0, 0x0($t5)
/* 02F4 */ jalr   $t9
/* 02F8 */ negu   $a0, $a0
/* 02FC */ beqz   $v0, .L358
/* 0300 */ lw     $gp, 0x50($sp)
/* 0304 */ lbu    $a1, 0x4A($s3)
/* 0308 */ or     $a0, $zero, $zero
/* 030C */ blez   $a1, .L334
/* 0310 */ nop
/* 0314 */ lw     $v1, 0x0($s3)
.L318:
/* 0318 */ lw     $t6, 0x0($v1)
/* 031C */ beq    $v0, $t6, .L334
/* 0320 */ nop
/* 0324 */ addiu  $a0, $a0, 0x1
/* 0328 */ slt    $at, $a0, $a1
/* 032C */ bnez   $at, .L318
/* 0330 */ addiu  $v1, $v1, 0xC
.L334:
/* 0334 */ beql   $a0, $a1, .L440
/* 0338 */ lw     $ra, 0x54($sp)
/* 033C */ lbu    $s4, 0x0($v0)
/* 0340 */ lbu    $s5, 0x1($v0)
/* 0344 */ sw     $a0, 0x4($s1)
/* 0348 */ sll    $t7, $s4, 6
/* 034C */ sll    $t8, $s5, 6
/* 0350 */ or     $s4, $t7, $zero
/* 0354 */ or     $s5, $t8, $zero
.L358:
/* 0358 */ lh     $a0, 0x36($s3)
/* 035C */ or     $s2, $zero, $zero
/* 0360 */ or     $s0, $zero, $zero
/* 0364 */ blezl  $a0, .L440
/* 0368 */ lw     $ra, 0x54($sp)
.L36C:
/* 036C */ lw     $t9, 0xC($s3)
/* 0370 */ lw     $t0, 0x0($s1)
/* 0374 */ addu   $v0, $t9, $s0
/* 0378 */ lbu    $t1, 0x12($v0)
/* 037C */ bnel   $t0, $t1, .L430
/* 0380 */ addiu  $s2, $s2, 0x1
/* 0384 */ lw     $v1, 0x4($s1)
/* 0388 */ addiu  $at, $zero, -0x1
/* 038C */ beql   $v1, $at, .L3A4
/* 0390 */ lbu    $a0, 0x16($v0)
/* 0394 */ lbu    $t2, 0x15($v0)
/* 0398 */ bnel   $v1, $t2, .L430
/* 039C */ addiu  $s2, $s2, 0x1
/* 03A0 */ lbu    $a0, 0x16($v0)
.L3A4:
/* 03A4 */ addiu  $at, $zero, 0xFF
/* 03A8 */ or     $a2, $s6, $zero
/* 03AC */ beq    $a0, $at, .L3F0
/* 03B0 */ or     $a3, $s7, $zero
/* 03B4 */ lb     $a1, 0x9($s1)
/* 03B8 */ lb     $a2, 0xA($s1)
/* 03BC */ sw     $s7, 0x10($sp)
/* 03C0 */ lb     $t3, 0xB($s1)
/* 03C4 */ lw     $t9, GOT_texScrollSet($gp)
/* 03C8 */ or     $a3, $s6, $zero
/* 03CC */ sw     $t3, 0x14($sp)
/* 03D0 */ lb     $t4, 0xC($s1)
/* 03D4 */ sw     $s5, 0x20($sp)
/* 03D8 */ sw     $s4, 0x1C($sp)
/* 03DC */ jalr   $t9
/* 03E0 */ sw     $t4, 0x18($sp)
/* 03E4 */ lw     $gp, 0x50($sp)
/* 03E8 */ b      .L42C
/* 03EC */ lh     $a0, 0x36($s3)
.L3F0:
/* 03F0 */ lb     $t5, 0xB($s1)
/* 03F4 */ lb     $a0, 0x9($s1)
/* 03F8 */ lb     $a1, 0xA($s1)
/* 03FC */ lw     $t9, GOT_texScrollAdd($gp)
/* 0400 */ sw     $t5, 0x10($sp)
/* 0404 */ lb     $t6, 0xC($s1)
/* 0408 */ sw     $s5, 0x1C($sp)
/* 040C */ sw     $s4, 0x18($sp)
/* 0410 */ jalr   $t9
/* 0414 */ sw     $t6, 0x14($sp)
/* 0418 */ lw     $t7, 0xC($s3)
/* 041C */ lw     $gp, 0x50($sp)
/* 0420 */ addu   $t8, $t7, $s0
/* 0424 */ sb     $v0, 0x16($t8)
/* 0428 */ lh     $a0, 0x36($s3)
.L42C:
/* 042C */ addiu  $s2, $s2, 0x1
.L430:
/* 0430 */ slt    $at, $s2, $a0
/* 0434 */ bnez   $at, .L36C
/* 0438 */ addiu  $s0, $s0, 0x18
.L43C:
/* 043C */ lw     $ra, 0x54($sp)
.L440:
/* 0440 */ lw     $s0, 0x30($sp)
/* 0444 */ lw     $s1, 0x34($sp)
/* 0448 */ lw     $s2, 0x38($sp)
/* 044C */ lw     $s3, 0x3C($sp)
/* 0450 */ lw     $s4, 0x40($sp)
/* 0454 */ lw     $s5, 0x44($sp)
/* 0458 */ lw     $s6, 0x48($sp)
/* 045C */ lw     $s7, 0x4C($sp)
/* 0460 */ jr     $ra
/* 0464 */ addiu  $sp, $sp, 0x58

# stores the second speed and has it applied again
# export 7
glabel texscroll2_setSpeedY
/* 0468 */ sw     $a1, 0x4($sp)
/* 046C */ sll    $t6, $a1, 24
/* 0470 */ sra    $a1, $t6, 24
/* 0474 */ lw     $v0, 0xB8($a0)
/* 0478 */ lb     $t8, 0xA($v0)
/* 047C */ beq    $a1, $t8, .L490
/* 0480 */ nop
/* 0484 */ addiu  $t9, $zero, 0x1
/* 0488 */ sb     $a1, 0xA($v0)
/* 048C */ sb     $t9, 0x8($v0)
.L490:
/* 0490 */ jr     $ra
/* 0494 */ nop
/* 0498 */ nop
/* 049C */ nop

dll_rodata
ro_0:
    .asciz "TEXSCROLL: no scroll table\n"
    .balign 4
    .asciz "TEXSCROLL: cannot find texture '%d' %f %f %f %d\n"
    .balign 4
