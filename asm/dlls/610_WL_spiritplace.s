# DLL 610 (id 0x8191): WL_spiritplace (objects: WL_spiritplace)
# text 0x5F0, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WL_spiritplace_ctor
dll_dtor   WL_spiritplace_dtor
dll_export WL_spiritplace_setup  # 0
dll_export WL_spiritplace_control  # 1
dll_export WL_spiritplace_update  # 2
dll_export WL_spiritplace_print  # 3
dll_export WL_spiritplace_free  # 4
dll_export WL_spiritplace_getModelFlags  # 5
dll_export WL_spiritplace_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import bitTableGet, 0x14
got_import D_8008C950, 0x18
got_import mathRnd, 0x1C
got_import objGetPlayer, 0x20
got_import vec3fDistance, 0x24
got_import objDrawModel, 0x28
got_import dllFree, 0x2C
dll_gp_relocs
    .word WL_spiritplace_setup
    .word WL_spiritplace_control
    .word WL_spiritplace_print
    .word WL_spiritplace_free
dll_data_relocs
dll_got_end

dll_text

glabel WL_spiritplace_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_spiritplace_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_spiritplace_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x28($sp)
/* 0034 */ lw     $t6, GOT_text($gp)
/* 0038 */ lw     $at, GOT_ro($gp)
/* 003C */ lw     $v0, 0xB8($a0)
/* 0040 */ addiu  $t6, $t6, %lo(WL_spiritplace_seqCallback)
/* 0044 */ sw     $t6, 0xBC($a0)
/* 0048 */ lb     $t7, 0x18($a1)
/* 004C */ sll    $t8, $t7, 8
/* 0050 */ sh     $t8, 0x0($a0)
/* 0054 */ lh     $t9, 0x1A($a1)
/* 0058 */ sll    $t0, $t9, 8
/* 005C */ sh     $t0, 0x2($a0)
/* 0060 */ lh     $t1, 0x1C($a1)
/* 0064 */ lwc1   $f8, %lo(ro_0)($at)
/* 0068 */ lui    $at, 0x42C8
/* 006C */ mtc1   $t1, $f4
/* 0070 */ mtc1   $at, $f16
/* 0074 */ sw     $zero, 0x0($v0)
/* 0078 */ cvt.s.w $f6, $f4
/* 007C */ sh     $zero, 0x4($v0)
/* 0080 */ sh     $zero, 0x6($v0)
/* 0084 */ addiu  $at, $zero, 0x2
/* 0088 */ div.s  $f10, $f6, $f8
/* 008C */ div.s  $f18, $f10, $f16
/* 0090 */ swc1   $f18, 0x10($v0)
/* 0094 */ lh     $t2, 0x1E($a1)
/* 0098 */ sh     $t2, 0xA($v0)
/* 009C */ lh     $t3, 0x20($a1)
/* 00A0 */ sh     $t3, 0x8($v0)
/* 00A4 */ lb     $t4, 0x19($a1)
/* 00A8 */ sh     $t4, 0xC($v0)
/* 00AC */ lh     $v1, 0xC($v0)
/* 00B0 */ bnez   $v1, .LF8
/* 00B4 */ nop
/* 00B8 */ lw     $t9, GOT_dllLoad($gp)
/* 00BC */ addiu  $a0, $zero, 0x1033
/* 00C0 */ addiu  $a1, $zero, 0x1
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ addiu  $a0, $zero, 0x102D
/* 00D4 */ addiu  $a1, $zero, 0x1
/* 00D8 */ lw     $t9, GOT_dllLoad($gp)
/* 00DC */ lw     $at, GOT_data($gp)
/* 00E0 */ jalr   $t9
/* 00E4 */ sw     $v0, %lo(data_0)($at)
/* 00E8 */ lw     $gp, 0x18($sp)
/* 00EC */ lw     $at, GOT_data($gp)
/* 00F0 */ b      .L120
/* 00F4 */ sw     $v0, %lo(data_4)($at)
.LF8:
/* 00F8 */ bnel   $v1, $at, .L124
/* 00FC */ lw     $ra, 0x1C($sp)
/* 0100 */ lw     $t9, GOT_dllLoad($gp)
/* 0104 */ addiu  $a0, $zero, 0x1033
/* 0108 */ addiu  $a1, $zero, 0x1
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x18($sp)
/* 0118 */ lw     $at, GOT_data($gp)
/* 011C */ sw     $v0, %lo(data_0)($at)
.L120:
/* 0120 */ lw     $ra, 0x1C($sp)
.L124:
/* 0124 */ addiu  $sp, $sp, 0x20
/* 0128 */ jr     $ra
/* 012C */ nop

# export 1
glabel WL_spiritplace_control
/* 0130 */ lui    $gp, 0x0
/* 0134 */ ori    $gp, $gp, 0x0
/* 0138 */ nop
/* 013C */ addiu  $sp, $sp, -0x40
/* 0140 */ sw     $s1, 0x24($sp)
/* 0144 */ or     $s1, $a0, $zero
/* 0148 */ sw     $ra, 0x2C($sp)
/* 014C */ sw     $gp, 0x28($sp)
/* 0150 */ sw     $s0, 0x20($sp)
/* 0154 */ lw     $t9, GOT_bitTableGet($gp)
/* 0158 */ lw     $s0, 0xB8($s1)
/* 015C */ addiu  $a0, $zero, 0x227
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ beqz   $v0, .L314
/* 016C */ lw     $gp, 0x28($sp)
/* 0170 */ lh     $t6, 0xC($s0)
/* 0174 */ bnez   $t6, .L314
/* 0178 */ nop
/* 017C */ lh     $v1, 0x4($s0)
/* 0180 */ bgtz   $v1, .L300
/* 0184 */ nop
/* 0188 */ lh     $v1, 0x6($s0)
/* 018C */ addiu  $at, $zero, 0x4
/* 0190 */ bnez   $v1, .L1DC
/* 0194 */ nop
/* 0198 */ lw     $t9, GOT_data($gp)
/* 019C */ addiu  $t7, $zero, -0x1
/* 01A0 */ addiu  $t8, $s0, 0x10
/* 01A4 */ lw     $t9, %lo(data_0)($t9)
/* 01A8 */ sw     $t8, 0x14($sp)
/* 01AC */ sw     $t7, 0x10($sp)
/* 01B0 */ lw     $t0, 0x0($t9)
/* 01B4 */ or     $a0, $s1, $zero
/* 01B8 */ addiu  $a1, $zero, 0x4
/* 01BC */ lw     $t9, 0x4($t0)
/* 01C0 */ or     $a2, $zero, $zero
/* 01C4 */ addiu  $a3, $zero, 0x4
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x28($sp)
/* 01D4 */ b      .L2D8
/* 01D8 */ lh     $v1, 0x6($s0)
.L1DC:
/* 01DC */ bne    $v1, $at, .L2D8
/* 01E0 */ addiu  $t1, $zero, -0x1
/* 01E4 */ lw     $t2, GOT_data($gp)
/* 01E8 */ addiu  $v0, $s0, 0x10
/* 01EC */ sw     $v0, 0x14($sp)
/* 01F0 */ lw     $t2, %lo(data_0)($t2)
/* 01F4 */ sw     $v0, 0x34($sp)
/* 01F8 */ sw     $t1, 0x10($sp)
/* 01FC */ lw     $t3, 0x0($t2)
/* 0200 */ or     $a0, $s1, $zero
/* 0204 */ or     $a1, $zero, $zero
/* 0208 */ lw     $t9, 0x4($t3)
/* 020C */ or     $a2, $zero, $zero
/* 0210 */ addiu  $a3, $zero, 0x4
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x28($sp)
/* 0220 */ lw     $t5, 0x34($sp)
/* 0224 */ addiu  $t4, $zero, -0x1
/* 0228 */ lw     $t6, GOT_data($gp)
/* 022C */ sw     $t4, 0x10($sp)
/* 0230 */ sw     $t5, 0x14($sp)
/* 0234 */ lw     $t6, %lo(data_0)($t6)
/* 0238 */ or     $a0, $s1, $zero
/* 023C */ addiu  $a1, $zero, 0x1
/* 0240 */ lw     $t7, 0x0($t6)
/* 0244 */ or     $a2, $zero, $zero
/* 0248 */ addiu  $a3, $zero, 0x4
/* 024C */ lw     $t9, 0x4($t7)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ lw     $t0, 0x34($sp)
/* 0260 */ addiu  $t8, $zero, -0x1
/* 0264 */ lw     $t1, GOT_data($gp)
/* 0268 */ sw     $t8, 0x10($sp)
/* 026C */ sw     $t0, 0x14($sp)
/* 0270 */ lw     $t1, %lo(data_0)($t1)
/* 0274 */ or     $a0, $s1, $zero
/* 0278 */ addiu  $a1, $zero, 0x2
/* 027C */ lw     $t2, 0x0($t1)
/* 0280 */ or     $a2, $zero, $zero
/* 0284 */ addiu  $a3, $zero, 0x4
/* 0288 */ lw     $t9, 0x4($t2)
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lw     $gp, 0x28($sp)
/* 0298 */ lw     $t4, 0x34($sp)
/* 029C */ addiu  $t3, $zero, -0x1
/* 02A0 */ lw     $t5, GOT_data($gp)
/* 02A4 */ sw     $t3, 0x10($sp)
/* 02A8 */ sw     $t4, 0x14($sp)
/* 02AC */ lw     $t5, %lo(data_0)($t5)
/* 02B0 */ or     $a0, $s1, $zero
/* 02B4 */ addiu  $a1, $zero, 0x3
/* 02B8 */ lw     $t6, 0x0($t5)
/* 02BC */ or     $a2, $zero, $zero
/* 02C0 */ addiu  $a3, $zero, 0x4
/* 02C4 */ lw     $t9, 0x4($t6)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x28($sp)
/* 02D4 */ lh     $v1, 0x6($s0)
.L2D8:
/* 02D8 */ addiu  $t7, $v1, 0x1
/* 02DC */ sh     $t7, 0x6($s0)
/* 02E0 */ lh     $t8, 0x6($s0)
/* 02E4 */ addiu  $t0, $zero, 0xF
/* 02E8 */ slti   $at, $t8, 0x9
/* 02EC */ bnel   $at, $zero, .L2FC
/* 02F0 */ sh     $t0, 0x4($s0)
/* 02F4 */ sh     $zero, 0x6($s0)
/* 02F8 */ sh     $t0, 0x4($s0)
.L2FC:
/* 02FC */ lh     $v1, 0x4($s0)
.L300:
/* 0300 */ lw     $t1, GOT_D_8008C950($gp)
/* 0304 */ lbu    $t1, 0x0($t1)
/* 0308 */ subu   $t2, $v1, $t1
/* 030C */ b      .L478
/* 0310 */ sh     $t2, 0x4($s0)
.L314:
/* 0314 */ lw     $t9, GOT_bitTableGet($gp)
/* 0318 */ addiu  $a0, $zero, 0x227
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ beqz   $v0, .L3BC
/* 0328 */ lw     $gp, 0x28($sp)
/* 032C */ lh     $t3, 0xC($s0)
/* 0330 */ addiu  $at, $zero, 0x2
/* 0334 */ bne    $t3, $at, .L3BC
/* 0338 */ nop
/* 033C */ lh     $v1, 0x4($s0)
/* 0340 */ bgtz   $v1, .L3A8
/* 0344 */ nop
/* 0348 */ lw     $t6, GOT_data($gp)
/* 034C */ addiu  $t4, $zero, -0x1
/* 0350 */ addiu  $t5, $s0, 0x10
/* 0354 */ lw     $t6, %lo(data_0)($t6)
/* 0358 */ sw     $t5, 0x14($sp)
/* 035C */ sw     $t4, 0x10($sp)
/* 0360 */ lw     $t9, 0x0($t6)
/* 0364 */ or     $a0, $s1, $zero
/* 0368 */ addiu  $a1, $zero, 0x4
/* 036C */ lw     $t9, 0x4($t9)
/* 0370 */ or     $a2, $zero, $zero
/* 0374 */ addiu  $a3, $zero, 0x4
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x28($sp)
/* 0384 */ or     $a0, $zero, $zero
/* 0388 */ addiu  $a1, $zero, 0x23
/* 038C */ lw     $t9, GOT_mathRnd($gp)
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x28($sp)
/* 039C */ addiu  $t7, $v0, 0xC3
/* 03A0 */ sh     $t7, 0x4($s0)
/* 03A4 */ lh     $v1, 0x4($s0)
.L3A8:
/* 03A8 */ lw     $t8, GOT_D_8008C950($gp)
/* 03AC */ lbu    $t8, 0x0($t8)
/* 03B0 */ subu   $t0, $v1, $t8
/* 03B4 */ b      .L478
/* 03B8 */ sh     $t0, 0x4($s0)
.L3BC:
/* 03BC */ lw     $t9, GOT_bitTableGet($gp)
/* 03C0 */ lh     $a0, 0xA($s0)
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ beqz   $v0, .L478
/* 03D0 */ lw     $gp, 0x28($sp)
/* 03D4 */ lh     $t1, 0xC($s0)
/* 03D8 */ bnez   $t1, .L478
/* 03DC */ nop
/* 03E0 */ lw     $t9, GOT_mathRnd($gp)
/* 03E4 */ addiu  $a0, $zero, 0x1
/* 03E8 */ addiu  $a1, $zero, 0x2
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ addiu  $at, $zero, 0x2
/* 03F8 */ bne    $v0, $at, .L478
/* 03FC */ lw     $gp, 0x28($sp)
/* 0400 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x28($sp)
/* 0410 */ addiu  $a0, $v0, 0x18
/* 0414 */ addiu  $a1, $s1, 0x18
/* 0418 */ lw     $t9, GOT_vec3fDistance($gp)
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lui    $at, 0x42B4
/* 0428 */ mtc1   $at, $f4
/* 042C */ lw     $gp, 0x28($sp)
/* 0430 */ c.lt.s $f0, $f4
/* 0434 */ nop
/* 0438 */ bc1f   .L478
/* 043C */ nop
/* 0440 */ lw     $t3, GOT_data($gp)
/* 0444 */ addiu  $t2, $zero, -0x1
/* 0448 */ sw     $t2, 0x10($sp)
/* 044C */ lw     $t3, %lo(data_4)($t3)
/* 0450 */ sw     $zero, 0x14($sp)
/* 0454 */ or     $a0, $s1, $zero
/* 0458 */ lw     $t4, 0x0($t3)
/* 045C */ addiu  $a1, $zero, 0x4
/* 0460 */ or     $a2, $zero, $zero
/* 0464 */ lw     $t9, 0x4($t4)
/* 0468 */ addiu  $a3, $zero, 0x1
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x28($sp)
.L478:
/* 0478 */ lw     $t9, GOT_bitTableGet($gp)
/* 047C */ lh     $a0, 0x8($s0)
/* 0480 */ jalr   $t9
/* 0484 */ nop
/* 0488 */ beqz   $v0, .L4A8
/* 048C */ lw     $gp, 0x28($sp)
/* 0490 */ lw     $t5, 0x0($s0)
/* 0494 */ bnel   $t5, $zero, .L4AC
/* 0498 */ lw     $ra, 0x2C($sp)
/* 049C */ lh     $t6, 0x4($s1)
/* 04A0 */ addiu  $t7, $t6, 0xC8
/* 04A4 */ sh     $t7, 0x4($s1)
.L4A8:
/* 04A8 */ lw     $ra, 0x2C($sp)
.L4AC:
/* 04AC */ lw     $s0, 0x20($sp)
/* 04B0 */ lw     $s1, 0x24($sp)
/* 04B4 */ jr     $ra
/* 04B8 */ addiu  $sp, $sp, 0x40

# export 2
glabel WL_spiritplace_update
/* 04BC */ sw     $a0, 0x0($sp)
/* 04C0 */ jr     $ra
/* 04C4 */ nop

# export 3
glabel WL_spiritplace_print
/* 04C8 */ lui    $gp, 0x0
/* 04CC */ ori    $gp, $gp, 0x0
/* 04D0 */ nop
/* 04D4 */ addiu  $sp, $sp, -0x28
/* 04D8 */ sw     $ra, 0x24($sp)
/* 04DC */ sw     $gp, 0x20($sp)
/* 04E0 */ lb     $t6, 0x3F($sp)
/* 04E4 */ lw     $t7, 0x38($sp)
/* 04E8 */ lui    $at, 0x3F80
/* 04EC */ beql   $t6, $zero, .L510
/* 04F0 */ lw     $ra, 0x24($sp)
/* 04F4 */ lw     $t9, GOT_objDrawModel($gp)
/* 04F8 */ mtc1   $at, $f18
/* 04FC */ sw     $t7, 0x10($sp)
/* 0500 */ jalr   $t9
/* 0504 */ swc1   $f18, 0x14($sp)
/* 0508 */ lw     $gp, 0x20($sp)
/* 050C */ lw     $ra, 0x24($sp)
.L510:
/* 0510 */ addiu  $sp, $sp, 0x28
/* 0514 */ jr     $ra
/* 0518 */ nop

# export 4
glabel WL_spiritplace_free
/* 051C */ lui    $gp, 0x0
/* 0520 */ ori    $gp, $gp, 0x0
/* 0524 */ nop
/* 0528 */ addiu  $sp, $sp, -0x20
/* 052C */ sw     $ra, 0x1C($sp)
/* 0530 */ sw     $gp, 0x18($sp)
/* 0534 */ sw     $a1, 0x24($sp)
/* 0538 */ lw     $v0, 0xB8($a0)
/* 053C */ lh     $v1, 0xC($v0)
/* 0540 */ bnez   $v1, .L574
/* 0544 */ nop
/* 0548 */ lw     $t9, GOT_dllFree($gp)
/* 054C */ lw     $a0, GOT_data($gp)
/* 0550 */ jalr   $t9
/* 0554 */ lw     $a0, %lo(data_0)($a0)
/* 0558 */ lw     $gp, 0x18($sp)
/* 055C */ lw     $t9, GOT_dllFree($gp)
/* 0560 */ lw     $a0, GOT_data($gp)
/* 0564 */ jalr   $t9
/* 0568 */ lw     $a0, %lo(data_4)($a0)
/* 056C */ b      .L590
/* 0570 */ lw     $gp, 0x18($sp)
.L574:
/* 0574 */ bnel   $v1, $zero, .L594
/* 0578 */ lw     $ra, 0x1C($sp)
/* 057C */ lw     $t9, GOT_dllFree($gp)
/* 0580 */ lw     $a0, GOT_data($gp)
/* 0584 */ jalr   $t9
/* 0588 */ lw     $a0, %lo(data_0)($a0)
/* 058C */ lw     $gp, 0x18($sp)
.L590:
/* 0590 */ lw     $ra, 0x1C($sp)
.L594:
/* 0594 */ addiu  $sp, $sp, 0x20
/* 0598 */ jr     $ra
/* 059C */ nop

# export 5
glabel WL_spiritplace_getModelFlags
/* 05A0 */ sw     $a0, 0x0($sp)
/* 05A4 */ or     $v0, $zero, $zero
/* 05A8 */ jr     $ra
/* 05AC */ nop

# export 6
glabel WL_spiritplace_getStateSize
/* 05B0 */ sw     $a0, 0x0($sp)
/* 05B4 */ sw     $a1, 0x4($sp)
/* 05B8 */ addiu  $v0, $zero, 0x14
/* 05BC */ jr     $ra
/* 05C0 */ nop

# same code as GPSH_Colrise_seqCallback: Only sets two fields of the sequence.
glabel WL_spiritplace_seqCallback
/* 05C4 */ sw     $a0, 0x0($sp)
/* 05C8 */ sw     $a1, 0x4($sp)
/* 05CC */ sw     $a3, 0xC($sp)
/* 05D0 */ addiu  $t6, $zero, -0x1
/* 05D4 */ sh     $t6, 0x7A($a2)
/* 05D8 */ sb     $zero, 0x62($a2)
/* 05DC */ or     $v0, $zero, $zero
/* 05E0 */ jr     $ra
/* 05E4 */ nop
/* 05E8 */ nop
/* 05EC */ nop

dll_rodata
ro_0:
    .word 0x46FFFE00  # 32767f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
