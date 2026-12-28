# DLL 780 (id 0x823B): WCBeacon (objects: WCBeacon)
# text 0x5A0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCBeacon_ctor
dll_dtor   WCBeacon_dtor
dll_export WCBeacon_setup  # 0
dll_export WCBeacon_control  # 1
dll_export WCBeacon_update  # 2
dll_export WCBeacon_print  # 3
dll_export WCBeacon_free  # 4
dll_export WCBeacon_getModelFlags  # 5
dll_export WCBeacon_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_800348A0, 0x14
got_import gDLL_animseq, 0x18
got_import func_80025F40, 0x1C
got_import gDLL_amsfx, 0x20
got_import gDLL_partfx, 0x24
got_import D_8008C958, 0x28
got_import func_80014670, 0x2C
got_import func_80035000, 0x30
dll_gp_relocs
    .word WCBeacon_setup
    .word WCBeacon_control
    .word WCBeacon_print
dll_data_relocs
dll_got_end

dll_text

glabel WCBeacon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCBeacon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCBeacon_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ or     $a3, $a0, $zero
/* 0038 */ lb     $t6, 0x18($a1)
/* 003C */ lw     $t0, 0x50($a3)
/* 0040 */ lw     $v1, 0xB8($a3)
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ sh     $t7, 0x0($a3)
/* 004C */ lb     $t8, 0x19($a1)
/* 0050 */ sb     $t8, 0xAD($a3)
/* 0054 */ lb     $t9, 0xAD($a3)
/* 0058 */ lb     $t1, 0x5D($t0)
/* 005C */ slt    $at, $t9, $t1
/* 0060 */ bnez   $at, .L6C
/* 0064 */ nop
/* 0068 */ sb     $zero, 0xAD($a3)
.L6C:
/* 006C */ lw     $t9, GOT_func_800147EC($gp)
/* 0070 */ lh     $a0, 0x20($a1)
/* 0074 */ sw     $a3, 0x28($sp)
/* 0078 */ sw     $a1, 0x2C($sp)
/* 007C */ jalr   $t9
/* 0080 */ sw     $v1, 0x24($sp)
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ lw     $v1, 0x24($sp)
/* 008C */ lw     $a1, 0x2C($sp)
/* 0090 */ beqz   $v0, .LD0
/* 0094 */ lw     $a3, 0x28($sp)
/* 0098 */ lw     $t9, GOT_func_800147EC($gp)
/* 009C */ lh     $a0, 0x1E($a1)
/* 00A0 */ sw     $a3, 0x28($sp)
/* 00A4 */ jalr   $t9
/* 00A8 */ sw     $v1, 0x24($sp)
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ lw     $v1, 0x24($sp)
/* 00B4 */ beqz   $v0, .LC8
/* 00B8 */ lw     $a3, 0x28($sp)
/* 00BC */ addiu  $t2, $zero, 0x3
/* 00C0 */ b      .LD0
/* 00C4 */ sb     $t2, 0x4($v1)
.LC8:
/* 00C8 */ addiu  $t3, $zero, 0x1
/* 00CC */ sb     $t3, 0x4($v1)
.LD0:
/* 00D0 */ lw     $t9, GOT_func_800348A0($gp)
/* 00D4 */ or     $a0, $a3, $zero
/* 00D8 */ or     $a1, $zero, $zero
/* 00DC */ or     $a2, $zero, $zero
/* 00E0 */ jalr   $t9
/* 00E4 */ sw     $v1, 0x24($sp)
/* 00E8 */ lw     $gp, 0x18($sp)
/* 00EC */ beqz   $v0, .L10C
/* 00F0 */ lw     $v1, 0x24($sp)
/* 00F4 */ lbu    $t4, 0x4($v1)
/* 00F8 */ addiu  $at, $zero, 0x3
/* 00FC */ addiu  $t5, $zero, 0x100
/* 0100 */ bnel   $t4, $at, .L110
/* 0104 */ lw     $ra, 0x1C($sp)
/* 0108 */ sw     $t5, 0x0($v0)
.L10C:
/* 010C */ lw     $ra, 0x1C($sp)
.L110:
/* 0110 */ addiu  $sp, $sp, 0x28
/* 0114 */ jr     $ra
/* 0118 */ nop

# export 1
glabel WCBeacon_control
/* 011C */ lui    $gp, 0x0
/* 0120 */ ori    $gp, $gp, 0x0
/* 0124 */ nop
/* 0128 */ addiu  $sp, $sp, -0x40
/* 012C */ sw     $s0, 0x24($sp)
/* 0130 */ or     $s0, $a0, $zero
/* 0134 */ sw     $ra, 0x2C($sp)
/* 0138 */ sw     $gp, 0x28($sp)
/* 013C */ lw     $v1, 0xB8($s0)
/* 0140 */ addiu  $at, $zero, 0x1
/* 0144 */ lw     $t0, 0x4C($s0)
/* 0148 */ lbu    $v0, 0x4($v1)
/* 014C */ bne    $v0, $at, .L25C
/* 0150 */ nop
/* 0154 */ lw     $t9, GOT_func_800147EC($gp)
/* 0158 */ lh     $a0, 0x20($t0)
/* 015C */ sw     $v1, 0x38($sp)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x28($sp)
/* 016C */ bnez   $v0, .L1A8
/* 0170 */ lw     $v1, 0x38($sp)
/* 0174 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0178 */ sw     $v1, 0x38($sp)
/* 017C */ addiu  $a0, $zero, 0x1
/* 0180 */ lw     $t6, 0x0($t6)
/* 0184 */ or     $a1, $s0, $zero
/* 0188 */ addiu  $a2, $zero, -0x1
/* 018C */ lw     $t7, 0x0($t6)
/* 0190 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $v1, 0x38($sp)
/* 01A0 */ lw     $gp, 0x28($sp)
/* 01A4 */ sb     $zero, 0x4($v1)
.L1A8:
/* 01A8 */ lw     $t9, GOT_func_80025F40($gp)
/* 01AC */ or     $a0, $s0, $zero
/* 01B0 */ or     $a1, $zero, $zero
/* 01B4 */ or     $a2, $zero, $zero
/* 01B8 */ or     $a3, $zero, $zero
/* 01BC */ jalr   $t9
/* 01C0 */ sw     $v1, 0x38($sp)
/* 01C4 */ lw     $gp, 0x28($sp)
/* 01C8 */ beqz   $v0, .L4CC
/* 01CC */ lw     $v1, 0x38($sp)
/* 01D0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 01D4 */ sw     $zero, 0x10($sp)
/* 01D8 */ sw     $zero, 0x14($sp)
/* 01DC */ lw     $t8, 0x0($t8)
/* 01E0 */ sw     $zero, 0x18($sp)
/* 01E4 */ sw     $v1, 0x38($sp)
/* 01E8 */ lw     $t1, 0x0($t8)
/* 01EC */ or     $a0, $s0, $zero
/* 01F0 */ addiu  $a1, $zero, 0x50A
/* 01F4 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 01F8 */ addiu  $a2, $zero, 0x7F
/* 01FC */ or     $a3, $zero, $zero
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ sw     $zero, 0x10($sp)
/* 0210 */ sw     $zero, 0x14($sp)
/* 0214 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0218 */ sw     $zero, 0x18($sp)
/* 021C */ or     $a0, $s0, $zero
/* 0220 */ lw     $t2, 0x0($t2)
/* 0224 */ addiu  $a1, $zero, 0x50B
/* 0228 */ addiu  $a2, $zero, 0x7F
/* 022C */ lw     $t3, 0x0($t2)
/* 0230 */ or     $a3, $zero, $zero
/* 0234 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $v1, 0x38($sp)
/* 0244 */ mtc1   $zero, $f4
/* 0248 */ lw     $gp, 0x28($sp)
/* 024C */ addiu  $t4, $zero, 0x2
/* 0250 */ sb     $t4, 0x4($v1)
/* 0254 */ b      .L4CC
/* 0258 */ swc1   $f4, 0x0($v1)
.L25C:
/* 025C */ bnez   $v0, .L2C0
/* 0260 */ addiu  $at, $zero, 0x2
/* 0264 */ lw     $t9, GOT_func_800147EC($gp)
/* 0268 */ lh     $a0, 0x20($t0)
/* 026C */ sw     $v1, 0x38($sp)
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ lw     $gp, 0x28($sp)
/* 027C */ beqz   $v0, .L4CC
/* 0280 */ lw     $v1, 0x38($sp)
/* 0284 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0288 */ sw     $v1, 0x38($sp)
/* 028C */ or     $a0, $zero, $zero
/* 0290 */ lw     $t5, 0x0($t5)
/* 0294 */ or     $a1, $s0, $zero
/* 0298 */ addiu  $a2, $zero, -0x1
/* 029C */ lw     $t6, 0x0($t5)
/* 02A0 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $v1, 0x38($sp)
/* 02B0 */ lw     $gp, 0x28($sp)
/* 02B4 */ addiu  $t7, $zero, 0x1
/* 02B8 */ b      .L4CC
/* 02BC */ sb     $t7, 0x4($v1)
.L2C0:
/* 02C0 */ bnel   $v0, $at, .L3EC
/* 02C4 */ addiu  $at, $zero, 0x3
/* 02C8 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 02CC */ addiu  $t8, $zero, -0x1
/* 02D0 */ sw     $t8, 0x10($sp)
/* 02D4 */ lw     $t1, 0x0($t1)
/* 02D8 */ sw     $zero, 0x14($sp)
/* 02DC */ sw     $v1, 0x38($sp)
/* 02E0 */ lw     $t2, 0x0($t1)
/* 02E4 */ or     $a0, $s0, $zero
/* 02E8 */ addiu  $a1, $zero, 0x73A
/* 02EC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 02F0 */ or     $a2, $zero, $zero
/* 02F4 */ addiu  $a3, $zero, 0x2
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $gp, 0x28($sp)
/* 0304 */ addiu  $t3, $zero, -0x1
/* 0308 */ sw     $t3, 0x10($sp)
/* 030C */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0310 */ sw     $zero, 0x14($sp)
/* 0314 */ or     $a0, $s0, $zero
/* 0318 */ lw     $t4, 0x0($t4)
/* 031C */ addiu  $a1, $zero, 0x73B
/* 0320 */ or     $a2, $zero, $zero
/* 0324 */ lw     $t5, 0x0($t4)
/* 0328 */ addiu  $a3, $zero, 0x2
/* 032C */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ lw     $gp, 0x28($sp)
/* 033C */ lw     $v1, 0x38($sp)
/* 0340 */ addiu  $t6, $zero, 0x3
/* 0344 */ lw     $at, GOT_D_8008C958($gp)
/* 0348 */ lwc1   $f6, 0x0($v1)
/* 034C */ or     $a0, $s0, $zero
/* 0350 */ lwc1   $f8, 0x0($at)
/* 0354 */ lui    $at, 0x42B4
/* 0358 */ mtc1   $at, $f16
/* 035C */ add.s  $f10, $f6, $f8
/* 0360 */ lui    $at, 0x4234
/* 0364 */ mtc1   $at, $f18
/* 0368 */ swc1   $f10, 0x0($v1)
/* 036C */ lwc1   $f0, 0x0($v1)
/* 0370 */ c.le.s $f16, $f0
/* 0374 */ nop
/* 0378 */ bc1fl  .L38C
/* 037C */ div.s  $f4, $f0, $f18
/* 0380 */ sb     $t6, 0x4($v1)
/* 0384 */ lwc1   $f0, 0x0($v1)
/* 0388 */ div.s  $f4, $f0, $f18
.L38C:
/* 038C */ lui    $at, 0x4380
/* 0390 */ mtc1   $at, $f6
/* 0394 */ nop
/* 0398 */ mul.s  $f8, $f4, $f6
/* 039C */ trunc.w.s $f10, $f8
/* 03A0 */ mfc1   $v1, $f10
/* 03A4 */ nop
/* 03A8 */ sll    $t8, $v1, 16
/* 03AC */ sra    $v1, $t8, 16
/* 03B0 */ slti   $at, $v1, 0x101
/* 03B4 */ bnez   $at, .L3C0
/* 03B8 */ nop
/* 03BC */ addiu  $v1, $zero, 0x100
.L3C0:
/* 03C0 */ lw     $t9, GOT_func_800348A0($gp)
/* 03C4 */ or     $a1, $zero, $zero
/* 03C8 */ or     $a2, $zero, $zero
/* 03CC */ jalr   $t9
/* 03D0 */ sh     $v1, 0x32($sp)
/* 03D4 */ lw     $gp, 0x28($sp)
/* 03D8 */ beqz   $v0, .L4CC
/* 03DC */ lh     $v1, 0x32($sp)
/* 03E0 */ b      .L4CC
/* 03E4 */ sw     $v1, 0x0($v0)
/* 03E8 */ addiu  $at, $zero, 0x3
.L3EC:
/* 03EC */ bnel   $v0, $at, .L4D0
/* 03F0 */ addiu  $t3, $zero, 0x1
/* 03F4 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 03F8 */ addiu  $t2, $zero, -0x1
/* 03FC */ sw     $t2, 0x10($sp)
/* 0400 */ lw     $t3, 0x0($t3)
/* 0404 */ sw     $zero, 0x14($sp)
/* 0408 */ sw     $t0, 0x3C($sp)
/* 040C */ lw     $t4, 0x0($t3)
/* 0410 */ or     $a0, $s0, $zero
/* 0414 */ addiu  $a1, $zero, 0x73A
/* 0418 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 041C */ or     $a2, $zero, $zero
/* 0420 */ addiu  $a3, $zero, 0x2
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x28($sp)
/* 0430 */ lw     $t0, 0x3C($sp)
/* 0434 */ addiu  $a1, $zero, 0x1
/* 0438 */ lw     $t9, GOT_func_80014670($gp)
/* 043C */ lh     $a0, 0x1E($t0)
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ lw     $gp, 0x28($sp)
/* 044C */ or     $a0, $s0, $zero
/* 0450 */ or     $a1, $zero, $zero
/* 0454 */ lw     $t9, GOT_func_800348A0($gp)
/* 0458 */ or     $a2, $zero, $zero
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ beqz   $v0, .L474
/* 0468 */ lw     $gp, 0x28($sp)
/* 046C */ addiu  $t5, $zero, 0x100
/* 0470 */ sw     $t5, 0x0($v0)
.L474:
/* 0474 */ lw     $t6, 0xDC($s0)
/* 0478 */ bnel   $t6, $zero, .L4D0
/* 047C */ addiu  $t3, $zero, 0x1
/* 0480 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0484 */ or     $a0, $s0, $zero
/* 0488 */ addiu  $a1, $zero, 0x69
/* 048C */ lw     $t7, 0x0($t7)
/* 0490 */ lw     $t8, 0x0($t7)
/* 0494 */ lw     $t9, 0x54($t8)  # gDLL_animseq[20]
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ lw     $gp, 0x28($sp)
/* 04A4 */ or     $a0, $zero, $zero
/* 04A8 */ or     $a1, $s0, $zero
/* 04AC */ lw     $t1, GOT_gDLL_animseq($gp)
/* 04B0 */ addiu  $a2, $zero, 0x1
/* 04B4 */ lw     $t1, 0x0($t1)
/* 04B8 */ lw     $t2, 0x0($t1)
/* 04BC */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x28($sp)
.L4CC:
/* 04CC */ addiu  $t3, $zero, 0x1
.L4D0:
/* 04D0 */ sw     $t3, 0xDC($s0)
/* 04D4 */ lw     $ra, 0x2C($sp)
/* 04D8 */ lw     $s0, 0x24($sp)
/* 04DC */ addiu  $sp, $sp, 0x40
/* 04E0 */ jr     $ra
/* 04E4 */ nop

# export 2
glabel WCBeacon_update
/* 04E8 */ sw     $a0, 0x0($sp)
/* 04EC */ jr     $ra
/* 04F0 */ nop

# export 3
glabel WCBeacon_print
/* 04F4 */ lui    $gp, 0x0
/* 04F8 */ ori    $gp, $gp, 0x0
/* 04FC */ nop
/* 0500 */ addiu  $sp, $sp, -0x28
/* 0504 */ sw     $ra, 0x24($sp)
/* 0508 */ sw     $gp, 0x20($sp)
/* 050C */ lb     $t6, 0x3F($sp)
/* 0510 */ lw     $t7, 0x38($sp)
/* 0514 */ lui    $at, 0x3F80
/* 0518 */ beql   $t6, $zero, .L53C
/* 051C */ lw     $ra, 0x24($sp)
/* 0520 */ lw     $t9, GOT_func_80035000($gp)
/* 0524 */ mtc1   $at, $f18
/* 0528 */ sw     $t7, 0x10($sp)
/* 052C */ jalr   $t9
/* 0530 */ swc1   $f18, 0x14($sp)
/* 0534 */ lw     $gp, 0x20($sp)
/* 0538 */ lw     $ra, 0x24($sp)
.L53C:
/* 053C */ addiu  $sp, $sp, 0x28
/* 0540 */ jr     $ra
/* 0544 */ nop

# export 4
glabel WCBeacon_free
/* 0548 */ sw     $a0, 0x0($sp)
/* 054C */ sw     $a1, 0x4($sp)
/* 0550 */ jr     $ra
/* 0554 */ nop

# export 5
glabel WCBeacon_getModelFlags
/* 0558 */ lw     $v0, 0x4C($a0)
/* 055C */ lw     $t6, 0x50($a0)
/* 0560 */ lb     $v1, 0x19($v0)
/* 0564 */ lb     $t7, 0x5D($t6)
/* 0568 */ slt    $at, $v1, $t7
/* 056C */ bnel   $at, $zero, .L57C
/* 0570 */ sll    $v0, $v1, 11
/* 0574 */ or     $v1, $zero, $zero
/* 0578 */ sll    $v0, $v1, 11
.L57C:
/* 057C */ ori    $t8, $v0, 0x400
/* 0580 */ or     $v0, $t8, $zero
/* 0584 */ jr     $ra
/* 0588 */ nop

# export 6
glabel WCBeacon_getStateSize
/* 058C */ sw     $a0, 0x0($sp)
/* 0590 */ sw     $a1, 0x4($sp)
/* 0594 */ addiu  $v0, $zero, 0x8
/* 0598 */ jr     $ra
/* 059C */ nop
