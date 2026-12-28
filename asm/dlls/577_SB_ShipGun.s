# DLL 577 (id 0x8170): SB_ShipGun (objects: SB_ShipGun)
# text 0xCE0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SB_ShipGun_ctor
dll_dtor   SB_ShipGun_dtor
dll_export SB_ShipGun_setup  # 0
dll_export SB_ShipGun_control  # 1
dll_export SB_ShipGun_update  # 2
dll_export SB_ShipGun_print  # 3
dll_export SB_ShipGun_free  # 4
dll_export SB_ShipGun_getModelFlags  # 5
dll_export SB_ShipGun_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023914, 0x10
got_import func_80034804, 0x14
got_import func_80021150, 0x18
got_import func_80023D30, 0x1C
got_import D_8008C950, 0x20
got_import func_80024108, 0x24
got_import D_8008C9A4, 0x28
got_import func_80025F40, 0x2C
got_import D_8008C9C4, 0x30
got_import func_800160E0, 0x34
got_import sqrtf, 0x38
got_import func_80004464, 0x3C
got_import func_80015DAC, 0x40
got_import func_800233F4, 0x44
got_import func_800213EC, 0x48
got_import func_800013BC, 0x4C
got_import func_80003B70, 0x50
got_import func_80014670, 0x54
got_import func_80022338, 0x58
got_import func_80036F6C, 0x5C
got_import func_80035000, 0x60
got_import D_8008C9B4, 0x64
dll_gp_relocs
    .word SB_ShipGun_control
    .word SB_ShipGun_update
    .word SB_ShipGun_print
    .word SB_ShipGun_free
dll_data_relocs
dll_got_end

dll_text

glabel SB_ShipGun_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_ShipGun_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_ShipGun_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ addiu  $t6, $zero, 0x2
/* 0028 */ sb     $zero, 0xF($v0)
/* 002C */ sb     $t6, 0xE($v0)
/* 0030 */ sb     $zero, 0x10($v0)
/* 0034 */ jr     $ra
/* 0038 */ nop

# export 1
glabel SB_ShipGun_control
/* 003C */ lui    $gp, 0x0
/* 0040 */ ori    $gp, $gp, 0x0
/* 0044 */ nop
/* 0048 */ addiu  $sp, $sp, -0xE8
/* 004C */ sw     $s2, 0x2C($sp)
/* 0050 */ or     $s2, $a0, $zero
/* 0054 */ sw     $ra, 0x34($sp)
/* 0058 */ sw     $gp, 0x30($sp)
/* 005C */ sw     $s1, 0x28($sp)
/* 0060 */ sw     $s0, 0x24($sp)
/* 0064 */ lw     $t9, GOT_func_80023914($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x30($sp)
/* 0074 */ sw     $v0, 0xD4($sp)
/* 0078 */ lw     $t6, 0x4C($s2)
/* 007C */ lw     $t9, GOT_func_80034804($gp)
/* 0080 */ lw     $s1, 0xB8($s2)
/* 0084 */ or     $a0, $s2, $zero
/* 0088 */ or     $a1, $zero, $zero
/* 008C */ jalr   $t9
/* 0090 */ sw     $t6, 0xCC($sp)
/* 0094 */ sw     $v0, 0x44($sp)
/* 0098 */ lw     $t7, 0x30($s2)
/* 009C */ addiu  $at, $zero, 0x139
/* 00A0 */ lw     $gp, 0x30($sp)
/* 00A4 */ lh     $t8, 0x46($t7)
/* 00A8 */ bnel   $t8, $at, .LCC
/* 00AC */ lw     $t2, 0x0($s1)
/* 00B0 */ lw     $v0, 0x54($s2)
/* 00B4 */ lh     $t9, 0x58($v0)
/* 00B8 */ andi   $t1, $t9, 0xFFFE
/* 00BC */ sh     $t1, 0x58($v0)
/* 00C0 */ b      .LB28
/* 00C4 */ sb     $zero, 0xF($s1)
/* 00C8 */ lw     $t2, 0x0($s1)
.LCC:
/* 00CC */ bnel   $t2, $zero, .L138
/* 00D0 */ lw     $t8, 0x30($s2)
/* 00D4 */ lw     $t9, GOT_func_80021150($gp)
/* 00D8 */ addiu  $a0, $sp, 0x74
/* 00DC */ addiu  $a1, $sp, 0x70
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $s0, 0x74($sp)
/* 00EC */ lw     $t3, 0x70($sp)
/* 00F0 */ lw     $gp, 0x30($sp)
/* 00F4 */ addiu  $a0, $zero, 0x8C
/* 00F8 */ slt    $at, $s0, $t3
/* 00FC */ beqz   $at, .L134
/* 0100 */ sll    $t4, $s0, 2
.L104:
/* 0104 */ addu   $t5, $v0, $t4
/* 0108 */ lw     $v1, 0x0($t5)
/* 010C */ lh     $t6, 0x46($v1)
/* 0110 */ bnel   $a0, $t6, .L124
/* 0114 */ lw     $t7, 0x70($sp)
/* 0118 */ sw     $v1, 0x0($s1)
/* 011C */ lw     $s0, 0x70($sp)
/* 0120 */ lw     $t7, 0x70($sp)
.L124:
/* 0124 */ addiu  $s0, $s0, 0x1
/* 0128 */ slt    $at, $s0, $t7
/* 012C */ bnel   $at, $zero, .L104
/* 0130 */ sll    $t4, $s0, 2
.L134:
/* 0134 */ lw     $t8, 0x30($s2)
.L138:
/* 0138 */ or     $s0, $zero, $zero
/* 013C */ addiu  $t4, $zero, 0x4
/* 0140 */ sw     $t8, 0xD8($sp)
/* 0144 */ beqz   $t8, .L180
/* 0148 */ or     $t9, $t8, $zero
/* 014C */ lh     $t1, 0x46($t8)
/* 0150 */ addiu  $at, $zero, 0x8E
/* 0154 */ bnel   $t1, $at, .L184
/* 0158 */ sb     $t4, 0xC($s1)
/* 015C */ lw     $t2, 0x68($t8)
/* 0160 */ or     $a0, $t8, $zero
/* 0164 */ lw     $t3, 0x0($t2)
/* 0168 */ lw     $t9, 0x24($t3)
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x30($sp)
/* 0178 */ b      .L184
/* 017C */ or     $s0, $v0, $zero
.L180:
/* 0180 */ sb     $t4, 0xC($s1)
.L184:
/* 0184 */ lbu    $t6, 0xC($s1)
/* 0188 */ addiu  $t5, $zero, 0x1
/* 018C */ sb     $t5, 0xF($s1)
/* 0190 */ sltiu  $at, $t6, 0x5
/* 0194 */ beql   $at, $zero, .LB2C
/* 0198 */ lw     $ra, 0x34($sp)
/* 019C */ lw     $at, GOT_ro($gp)
/* 01A0 */ sll    $t6, $t6, 2
/* 01A4 */ addu   $at, $at, $t6
/* 01A8 */ lw     $t6, %lo(jtbl_0)($at)
/* 01AC */ addu   $t6, $t6, $gp
/* 01B0 */ jr     $t6
/* 01B4 */ nop
.L1B8:
/* 01B8 */ sb     $zero, 0xF($s1)
/* 01BC */ lh     $t7, 0xA0($s2)
/* 01C0 */ addiu  $at, $zero, 0x1
/* 01C4 */ or     $a0, $s2, $zero
/* 01C8 */ beq    $t7, $at, .L1EC
/* 01CC */ nop
/* 01D0 */ mtc1   $zero, $f0
/* 01D4 */ lw     $t9, GOT_func_80023D30($gp)
/* 01D8 */ addiu  $a1, $zero, 0x1
/* 01DC */ mfc1   $a2, $f0
/* 01E0 */ jalr   $t9
/* 01E4 */ or     $a3, $zero, $zero
/* 01E8 */ lw     $gp, 0x30($sp)
.L1EC:
/* 01EC */ lw     $t8, GOT_D_8008C950($gp)
/* 01F0 */ mtc1   $zero, $f0
/* 01F4 */ or     $a0, $s2, $zero
/* 01F8 */ lbu    $t8, 0x0($t8)
/* 01FC */ mfc1   $a1, $f0
/* 0200 */ lui    $at, 0x4F80
/* 0204 */ mtc1   $t8, $f4
/* 0208 */ bgez   $t8, .L21C
/* 020C */ cvt.s.w $f4, $f4
/* 0210 */ mtc1   $at, $f6
/* 0214 */ nop
/* 0218 */ add.s  $f4, $f4, $f6
.L21C:
/* 021C */ lw     $t9, GOT_func_80024108($gp)
/* 0220 */ mfc1   $a2, $f4
/* 0224 */ or     $a3, $zero, $zero
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $a0, 0xD8($sp)
/* 0234 */ lw     $gp, 0x30($sp)
/* 0238 */ beql   $a0, $zero, .L2A0
/* 023C */ lb     $t6, 0xC($s1)
/* 0240 */ lw     $t1, 0x68($a0)
/* 0244 */ lw     $t2, 0x0($t1)
/* 0248 */ lw     $t9, 0x28($t2)
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ bnez   $v0, .L29C
/* 0258 */ lw     $gp, 0x30($sp)
/* 025C */ lw     $t3, 0xCC($sp)
/* 0260 */ addiu  $v0, $zero, 0x1
/* 0264 */ lb     $t4, 0x19($t3)
/* 0268 */ bnez   $t4, .L288
/* 026C */ nop
/* 0270 */ beqz   $s0, .L27C
/* 0274 */ addiu  $at, $zero, 0x3
/* 0278 */ bne    $s0, $at, .L29C
.L27C:
/* 027C */ addiu  $t5, $zero, 0x1
/* 0280 */ b      .L29C
/* 0284 */ sb     $t5, 0xC($s1)
.L288:
/* 0288 */ beq    $s0, $v0, .L298
/* 028C */ addiu  $at, $zero, 0x4
/* 0290 */ bnel   $s0, $at, .L2A0
/* 0294 */ lb     $t6, 0xC($s1)
.L298:
/* 0298 */ sb     $v0, 0xC($s1)
.L29C:
/* 029C */ lb     $t6, 0xC($s1)
.L2A0:
/* 02A0 */ addiu  $at, $zero, 0x1
/* 02A4 */ bnel   $t6, $at, .L2E8
/* 02A8 */ lw     $v0, 0x54($s2)
/* 02AC */ lw     $t7, GOT_D_8008C9A4($gp)
/* 02B0 */ sw     $zero, 0x10($sp)
/* 02B4 */ sw     $zero, 0x14($sp)
/* 02B8 */ lw     $t7, 0x0($t7)
/* 02BC */ sw     $zero, 0x18($sp)
/* 02C0 */ or     $a0, $zero, $zero
/* 02C4 */ lw     $t8, 0x0($t7)
/* 02C8 */ addiu  $a1, $zero, 0x174
/* 02CC */ addiu  $a2, $zero, 0x7F
/* 02D0 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 02D4 */ or     $a3, $zero, $zero
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x30($sp)
/* 02E4 */ lw     $v0, 0x54($s2)
.L2E8:
/* 02E8 */ lh     $t1, 0x58($v0)
/* 02EC */ andi   $t2, $t1, 0xFFFE
/* 02F0 */ b      .LB28
/* 02F4 */ sh     $t2, 0x58($v0)
.L2F8:
/* 02F8 */ lw     $t3, 0xD8($sp)
/* 02FC */ beql   $t3, $zero, .L330
/* 0300 */ lw     $v0, 0x54($s2)
/* 0304 */ lw     $t4, 0x68($t3)
/* 0308 */ or     $a0, $t3, $zero
/* 030C */ lw     $t5, 0x0($t4)
/* 0310 */ lw     $t9, 0x28($t5)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ beqz   $v0, .L32C
/* 0320 */ lw     $gp, 0x30($sp)
/* 0324 */ addiu  $t6, $zero, 0x3
/* 0328 */ sb     $t6, 0xC($s1)
.L32C:
/* 032C */ lw     $v0, 0x54($s2)
.L330:
/* 0330 */ addiu  $at, $zero, 0x1
/* 0334 */ or     $a0, $s2, $zero
/* 0338 */ lh     $t7, 0x58($v0)
/* 033C */ andi   $t8, $t7, 0xFFFE
/* 0340 */ sh     $t8, 0x58($v0)
/* 0344 */ lh     $t1, 0xA0($s2)
/* 0348 */ beq    $t1, $at, .L36C
/* 034C */ nop
/* 0350 */ mtc1   $zero, $f0
/* 0354 */ lw     $t9, GOT_func_80023D30($gp)
/* 0358 */ addiu  $a1, $zero, 0x1
/* 035C */ mfc1   $a2, $f0
/* 0360 */ jalr   $t9
/* 0364 */ or     $a3, $zero, $zero
/* 0368 */ lw     $gp, 0x30($sp)
.L36C:
/* 036C */ lw     $t2, GOT_D_8008C950($gp)
/* 0370 */ lui    $a1, 0x3C23
/* 0374 */ ori    $a1, $a1, 0xD70A
/* 0378 */ lbu    $t2, 0x0($t2)
/* 037C */ or     $a0, $s2, $zero
/* 0380 */ lui    $at, 0x4F80
/* 0384 */ mtc1   $t2, $f8
/* 0388 */ bgez   $t2, .L39C
/* 038C */ cvt.s.w $f8, $f8
/* 0390 */ mtc1   $at, $f10
/* 0394 */ nop
/* 0398 */ add.s  $f8, $f8, $f10
.L39C:
/* 039C */ lw     $t9, GOT_func_80024108($gp)
/* 03A0 */ mfc1   $a2, $f8
/* 03A4 */ or     $a3, $zero, $zero
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ beqz   $v0, .L3C0
/* 03B4 */ lw     $gp, 0x30($sp)
/* 03B8 */ addiu  $t3, $zero, 0x2
/* 03BC */ sb     $t3, 0xC($s1)
.L3C0:
/* 03C0 */ addiu  $t4, $zero, 0x50
/* 03C4 */ b      .LB28
/* 03C8 */ sh     $t4, 0x8($s1)
.L3CC:
/* 03CC */ lh     $t5, 0xA0($s2)
/* 03D0 */ or     $a0, $s2, $zero
/* 03D4 */ beql   $t5, $zero, .L3F8
/* 03D8 */ lw     $v0, 0x54($s2)
/* 03DC */ lw     $t9, GOT_func_80023D30($gp)
/* 03E0 */ or     $a1, $zero, $zero
/* 03E4 */ lui    $a2, 0x3F00
/* 03E8 */ jalr   $t9
/* 03EC */ or     $a3, $zero, $zero
/* 03F0 */ lw     $gp, 0x30($sp)
/* 03F4 */ lw     $v0, 0x54($s2)
.L3F8:
/* 03F8 */ or     $a0, $s2, $zero
/* 03FC */ or     $a1, $zero, $zero
/* 0400 */ lh     $t9, 0x58($v0)
/* 0404 */ or     $a2, $zero, $zero
/* 0408 */ or     $a3, $zero, $zero
/* 040C */ ori    $t6, $t9, 0x1
/* 0410 */ sh     $t6, 0x58($v0)
/* 0414 */ lw     $t9, GOT_func_80025F40($gp)
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ beqz   $v0, .L568
/* 0424 */ lw     $gp, 0x30($sp)
/* 0428 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 042C */ addiu  $t7, $zero, 0xFF
/* 0430 */ sh     $t7, 0xA($s1)
/* 0434 */ lw     $t8, 0x0($t8)
/* 0438 */ sw     $zero, 0x18($sp)
/* 043C */ sw     $zero, 0x14($sp)
/* 0440 */ sw     $zero, 0x10($sp)
/* 0444 */ lw     $t1, 0x0($t8)
/* 0448 */ or     $a0, $zero, $zero
/* 044C */ addiu  $a1, $zero, 0x176
/* 0450 */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 0454 */ addiu  $a2, $zero, 0x7F
/* 0458 */ or     $a3, $zero, $zero
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lb     $t2, 0xD($s1)
/* 0468 */ lw     $gp, 0x30($sp)
/* 046C */ addiu  $at, $zero, 0x2
/* 0470 */ addiu  $t3, $t2, 0x1
/* 0474 */ sb     $t3, 0xD($s1)
/* 0478 */ lb     $v1, 0xD($s1)
/* 047C */ lw     $a0, 0xD8($sp)
/* 0480 */ addiu  $t4, $zero, 0x3
/* 0484 */ bnel   $v1, $at, .L4B4
/* 0488 */ addiu  $at, $zero, 0x4
/* 048C */ beqz   $a0, .L568
/* 0490 */ sb     $t4, 0xC($s1)
/* 0494 */ lw     $t5, 0x68($a0)
/* 0498 */ lw     $t6, 0x0($t5)
/* 049C */ lw     $t9, 0x20($t6)
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ b      .L568
/* 04AC */ lw     $gp, 0x30($sp)
/* 04B0 */ addiu  $at, $zero, 0x4
.L4B4:
/* 04B4 */ bnel   $v1, $at, .L56C
/* 04B8 */ lw     $a0, 0xD8($sp)
/* 04BC */ lw     $t7, GOT_D_8008C9A4($gp)
/* 04C0 */ sw     $zero, 0x10($sp)
/* 04C4 */ sw     $zero, 0x14($sp)
/* 04C8 */ lw     $t7, 0x0($t7)
/* 04CC */ sw     $zero, 0x18($sp)
/* 04D0 */ or     $a0, $zero, $zero
/* 04D4 */ lw     $t8, 0x0($t7)
/* 04D8 */ addiu  $a1, $zero, 0x177
/* 04DC */ addiu  $a2, $zero, 0x7F
/* 04E0 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 04E4 */ or     $a3, $zero, $zero
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ lw     $gp, 0x30($sp)
/* 04F4 */ addiu  $t1, $zero, 0x3
/* 04F8 */ sb     $t1, 0xC($s1)
/* 04FC */ addiu  $s0, $zero, 0x5
.L500:
/* 0500 */ lw     $t3, GOT_D_8008C9C4($gp)
/* 0504 */ addiu  $t2, $zero, -0x1
/* 0508 */ sw     $t2, 0x10($sp)
/* 050C */ lw     $t3, 0x0($t3)
/* 0510 */ sw     $zero, 0x14($sp)
/* 0514 */ or     $a0, $s2, $zero
/* 0518 */ lw     $t4, 0x0($t3)
/* 051C */ addiu  $a1, $zero, 0x9B
/* 0520 */ or     $a2, $zero, $zero
/* 0524 */ lw     $t9, 0x8($t4)  # D_8008C9C4[1]
/* 0528 */ addiu  $a3, $zero, 0x2
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ addiu  $s0, $s0, -0x1
/* 0538 */ bnez   $s0, .L500
/* 053C */ lw     $gp, 0x30($sp)
/* 0540 */ lw     $t5, 0xD8($sp)
/* 0544 */ beql   $t5, $zero, .L56C
/* 0548 */ lw     $a0, 0xD8($sp)
/* 054C */ lw     $t6, 0x68($t5)
/* 0550 */ or     $a0, $t5, $zero
/* 0554 */ lw     $t7, 0x0($t6)
/* 0558 */ lw     $t9, 0x20($t7)
/* 055C */ jalr   $t9
/* 0560 */ nop
/* 0564 */ lw     $gp, 0x30($sp)
.L568:
/* 0568 */ lw     $a0, 0xD8($sp)
.L56C:
/* 056C */ beql   $a0, $zero, .L59C
/* 0570 */ lw     $v0, 0xD4($sp)
/* 0574 */ lw     $t8, 0x68($a0)
/* 0578 */ lw     $t1, 0x0($t8)
/* 057C */ lw     $t9, 0x28($t1)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ beqz   $v0, .L598
/* 058C */ lw     $gp, 0x30($sp)
/* 0590 */ addiu  $t2, $zero, 0x3
/* 0594 */ sb     $t2, 0xC($s1)
.L598:
/* 0598 */ lw     $v0, 0xD4($sp)
.L59C:
/* 059C */ lwc1   $f10, 0x20($s2)
/* 05A0 */ lwc1   $f6, 0x18($s2)
/* 05A4 */ lwc1   $f8, 0x20($v0)
/* 05A8 */ lwc1   $f4, 0x18($v0)
/* 05AC */ lw     $t9, GOT_func_800160E0($gp)
/* 05B0 */ sub.s  $f2, $f8, $f10
/* 05B4 */ sub.s  $f14, $f4, $f6
/* 05B8 */ swc1   $f2, 0x9C($sp)
/* 05BC */ neg.s  $f12, $f2
/* 05C0 */ jalr   $t9
/* 05C4 */ swc1   $f14, 0xA4($sp)
/* 05C8 */ lwc1   $f18, 0xA4($sp)
/* 05CC */ lw     $gp, 0x30($sp)
/* 05D0 */ lwc1   $f2, 0x9C($sp)
/* 05D4 */ sll    $t3, $v0, 1
/* 05D8 */ sh     $t3, 0x0($s2)
/* 05DC */ mul.s  $f8, $f18, $f18
/* 05E0 */ lw     $t4, 0xD4($sp)
/* 05E4 */ lwc1   $f6, 0x1C($s2)
/* 05E8 */ mul.s  $f10, $f2, $f2
/* 05EC */ lwc1   $f4, 0x1C($t4)
/* 05F0 */ lw     $t9, GOT_sqrtf($gp)
/* 05F4 */ sub.s  $f16, $f4, $f6
/* 05F8 */ add.s  $f12, $f8, $f10
/* 05FC */ jalr   $t9
/* 0600 */ swc1   $f16, 0xA0($sp)
/* 0604 */ lw     $gp, 0x30($sp)
/* 0608 */ lwc1   $f16, 0xA0($sp)
/* 060C */ mov.s  $f14, $f0
/* 0610 */ lw     $t9, GOT_func_800160E0($gp)
/* 0614 */ neg.s  $f12, $f16
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lw     $gp, 0x30($sp)
/* 0624 */ sh     $v0, 0x6($s1)
/* 0628 */ lh     $v1, 0x6($s1)
/* 062C */ addiu  $t5, $zero, 0x1F40
/* 0630 */ or     $a0, $s2, $zero
/* 0634 */ slti   $at, $v1, 0x1F41
/* 0638 */ bnel   $at, $zero, .L650
/* 063C */ slti   $at, $v1, -0x1F40
/* 0640 */ sh     $t5, 0x6($s1)
/* 0644 */ b      .L660
/* 0648 */ lh     $v1, 0x6($s1)
/* 064C */ slti   $at, $v1, -0x1F40
.L650:
/* 0650 */ beqz   $at, .L660
/* 0654 */ addiu  $t6, $zero, -0x1F40
/* 0658 */ sh     $t6, 0x6($s1)
/* 065C */ lh     $v1, 0x6($s1)
.L660:
/* 0660 */ lw     $t7, 0x44($sp)
/* 0664 */ lw     $t1, GOT_D_8008C950($gp)
/* 0668 */ sh     $v1, 0x0($t7)
/* 066C */ lh     $t8, 0x8($s1)
/* 0670 */ lbu    $t1, 0x0($t1)
/* 0674 */ subu   $t9, $t8, $t1
/* 0678 */ sh     $t9, 0x8($s1)
/* 067C */ lh     $t2, 0x8($s1)
/* 0680 */ bgezl  $t2, .LB2C
/* 0684 */ lw     $ra, 0x34($sp)
/* 0688 */ lw     $t9, GOT_func_80004464($gp)
/* 068C */ addiu  $a1, $sp, 0x98
/* 0690 */ addiu  $a2, $sp, 0x94
/* 0694 */ jalr   $t9
/* 0698 */ addiu  $a3, $sp, 0x90
/* 069C */ mtc1   $zero, $f0
/* 06A0 */ lui    $at, 0x3F80
/* 06A4 */ mtc1   $at, $f4
/* 06A8 */ lw     $gp, 0x30($sp)
/* 06AC */ swc1   $f0, 0x54($sp)
/* 06B0 */ swc1   $f0, 0x58($sp)
/* 06B4 */ swc1   $f0, 0x5C($sp)
/* 06B8 */ swc1   $f4, 0x50($sp)
/* 06BC */ lh     $t3, 0x0($s2)
/* 06C0 */ lui    $at, 0x42C8
/* 06C4 */ mtc1   $at, $f6
/* 06C8 */ lw     $t9, GOT_func_80015DAC($gp)
/* 06CC */ lui    $at, 0x4307
/* 06D0 */ mtc1   $at, $f8
/* 06D4 */ sh     $zero, 0x4A($sp)
/* 06D8 */ sh     $zero, 0x4C($sp)
/* 06DC */ addiu  $a0, $sp, 0x48
/* 06E0 */ addiu  $a1, $sp, 0x84
/* 06E4 */ swc1   $f0, 0x8C($sp)
/* 06E8 */ sh     $t3, 0x48($sp)
/* 06EC */ swc1   $f6, 0x84($sp)
/* 06F0 */ jalr   $t9
/* 06F4 */ swc1   $f8, 0x88($sp)
/* 06F8 */ lw     $gp, 0x30($sp)
/* 06FC */ addiu  $a0, $zero, 0x18
/* 0700 */ addiu  $a1, $zero, 0x113
/* 0704 */ lw     $t9, GOT_func_800233F4($gp)
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lwc1   $f10, 0x84($sp)
/* 0714 */ lwc1   $f4, 0x98($sp)
/* 0718 */ lw     $gp, 0x30($sp)
/* 071C */ addiu  $t4, $zero, 0x2
/* 0720 */ add.s  $f6, $f10, $f4
/* 0724 */ addiu  $t5, $zero, 0x1
/* 0728 */ addiu  $t6, $zero, 0xFF
/* 072C */ addiu  $t7, $zero, 0xFF
/* 0730 */ swc1   $f6, 0x8($v0)
/* 0734 */ lwc1   $f10, 0x94($sp)
/* 0738 */ lwc1   $f8, 0x88($sp)
/* 073C */ or     $a0, $v0, $zero
/* 0740 */ addiu  $a1, $zero, 0x5
/* 0744 */ add.s  $f4, $f8, $f10
/* 0748 */ addiu  $a2, $zero, -0x1
/* 074C */ addiu  $a3, $zero, -0x1
/* 0750 */ swc1   $f4, 0xC($v0)
/* 0754 */ lwc1   $f8, 0x90($sp)
/* 0758 */ lwc1   $f6, 0x8C($sp)
/* 075C */ sb     $t4, 0x4($v0)
/* 0760 */ sb     $t5, 0x5($v0)
/* 0764 */ add.s  $f10, $f6, $f8
/* 0768 */ sb     $t6, 0x6($v0)
/* 076C */ sb     $t7, 0x7($v0)
/* 0770 */ swc1   $f10, 0x10($v0)
/* 0774 */ lw     $t9, GOT_func_800213EC($gp)
/* 0778 */ sw     $zero, 0x10($sp)
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ or     $s0, $v0, $zero
/* 0788 */ lw     $v0, 0x0($s1)
/* 078C */ lwc1   $f6, 0x18($s2)
/* 0790 */ lui    $at, 0x42C8
/* 0794 */ lwc1   $f4, 0x18($v0)
/* 0798 */ mtc1   $at, $f10
/* 079C */ lwc1   $f8, 0x1C($s2)
/* 07A0 */ sub.s  $f18, $f4, $f6
/* 07A4 */ lwc1   $f6, 0x1C($v0)
/* 07A8 */ lw     $gp, 0x30($sp)
/* 07AC */ add.s  $f4, $f8, $f10
/* 07B0 */ lwc1   $f10, 0x20($s2)
/* 07B4 */ lwc1   $f8, 0x20($v0)
/* 07B8 */ lw     $t9, GOT_sqrtf($gp)
/* 07BC */ sub.s  $f16, $f6, $f4
/* 07C0 */ mul.s  $f6, $f18, $f18
/* 07C4 */ swc1   $f18, 0xA4($sp)
/* 07C8 */ sub.s  $f2, $f8, $f10
/* 07CC */ mul.s  $f4, $f16, $f16
/* 07D0 */ swc1   $f16, 0xA0($sp)
/* 07D4 */ mul.s  $f10, $f2, $f2
/* 07D8 */ swc1   $f2, 0x9C($sp)
/* 07DC */ add.s  $f8, $f6, $f4
/* 07E0 */ jalr   $t9
/* 07E4 */ add.s  $f12, $f8, $f10
/* 07E8 */ lui    $at, 0x4120
/* 07EC */ mtc1   $at, $f6
/* 07F0 */ lwc1   $f18, 0xA4($sp)
/* 07F4 */ lw     $gp, 0x30($sp)
/* 07F8 */ div.s  $f4, $f6, $f0
/* 07FC */ lwc1   $f2, 0x9C($sp)
/* 0800 */ lwc1   $f16, 0xA0($sp)
/* 0804 */ lui    $at, 0x4100
/* 0808 */ mul.s  $f8, $f18, $f4
/* 080C */ swc1   $f4, 0x98($sp)
/* 0810 */ swc1   $f8, 0x24($s0)
/* 0814 */ lwc1   $f10, 0x98($sp)
/* 0818 */ lwc1   $f12, 0x24($s0)
/* 081C */ mul.s  $f6, $f16, $f10
/* 0820 */ lwc1   $f10, 0xC($s0)
/* 0824 */ swc1   $f6, 0x28($s0)
/* 0828 */ lwc1   $f4, 0x98($sp)
/* 082C */ mtc1   $at, $f6
/* 0830 */ mul.s  $f8, $f2, $f4
/* 0834 */ nop
/* 0838 */ mul.s  $f4, $f12, $f6
/* 083C */ lwc1   $f6, 0x28($s0)
/* 0840 */ swc1   $f8, 0x2C($s0)
/* 0844 */ lwc1   $f14, 0x2C($s0)
/* 0848 */ add.s  $f8, $f10, $f4
/* 084C */ mtc1   $at, $f10
/* 0850 */ nop
/* 0854 */ mul.s  $f4, $f6, $f10
/* 0858 */ swc1   $f8, 0xC($s0)
/* 085C */ lwc1   $f8, 0x10($s0)
/* 0860 */ lwc1   $f10, 0x14($s0)
/* 0864 */ add.s  $f6, $f8, $f4
/* 0868 */ mtc1   $at, $f8
/* 086C */ nop
/* 0870 */ mul.s  $f4, $f14, $f8
/* 0874 */ swc1   $f6, 0x10($s0)
/* 0878 */ add.s  $f6, $f10, $f4
/* 087C */ swc1   $f6, 0x14($s0)
/* 0880 */ lw     $t9, GOT_func_800160E0($gp)
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $gp, 0x30($sp)
/* 0890 */ addiu  $t8, $zero, 0xB4
/* 0894 */ sh     $v0, 0x0($s0)
/* 0898 */ sw     $t8, 0xDC($s0)
/* 089C */ lw     $t1, 0x0($s1)
/* 08A0 */ sw     $t1, 0xE0($s0)
/* 08A4 */ lw     $t9, GOT_func_800013BC($gp)
/* 08A8 */ jalr   $t9
/* 08AC */ nop
/* 08B0 */ lw     $gp, 0x30($sp)
/* 08B4 */ lw     $t9, GOT_func_80003B70($gp)
/* 08B8 */ lw     $at, GOT_ro($gp)
/* 08BC */ jalr   $t9
/* 08C0 */ lwc1   $f12, %lo(ro_14)($at)
/* 08C4 */ lw     $gp, 0x30($sp)
/* 08C8 */ sw     $zero, 0x10($sp)
/* 08CC */ sw     $zero, 0x14($sp)
/* 08D0 */ lw     $t9, GOT_D_8008C9A4($gp)
/* 08D4 */ sw     $zero, 0x18($sp)
/* 08D8 */ or     $a0, $zero, $zero
/* 08DC */ lw     $t9, 0x0($t9)
/* 08E0 */ addiu  $a1, $zero, 0x96
/* 08E4 */ addiu  $a2, $zero, 0x7F
/* 08E8 */ lw     $t2, 0x0($t9)
/* 08EC */ or     $a3, $zero, $zero
/* 08F0 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 08F4 */ jalr   $t9
/* 08F8 */ nop
/* 08FC */ lbu    $t3, 0x10($s1)
/* 0900 */ lw     $gp, 0x30($sp)
/* 0904 */ addiu  $at, $zero, 0x3
/* 0908 */ addiu  $t4, $t3, 0x1
/* 090C */ andi   $t5, $t4, 0xFF
/* 0910 */ bne    $t5, $at, .L928
/* 0914 */ sb     $t4, 0x10($s1)
/* 0918 */ addiu  $t6, $zero, 0x10E
/* 091C */ sh     $t6, 0x8($s1)
/* 0920 */ b      .LB28
/* 0924 */ sb     $zero, 0x10($s1)
.L928:
/* 0928 */ addiu  $t7, $zero, 0xA0
/* 092C */ b      .LB28
/* 0930 */ sh     $t7, 0x8($s1)
.L934:
/* 0934 */ lw     $v0, 0x54($s2)
/* 0938 */ or     $a0, $s2, $zero
/* 093C */ addiu  $a1, $sp, 0x98
/* 0940 */ lh     $t8, 0x58($v0)
/* 0944 */ addiu  $a2, $sp, 0x94
/* 0948 */ addiu  $a3, $sp, 0x90
/* 094C */ andi   $t1, $t8, 0xFFFE
/* 0950 */ sh     $t1, 0x58($v0)
/* 0954 */ lw     $t9, GOT_func_80004464($gp)
/* 0958 */ jalr   $t9
/* 095C */ nop
/* 0960 */ lh     $t2, 0xA0($s2)
/* 0964 */ addiu  $at, $zero, 0x1
/* 0968 */ lw     $gp, 0x30($sp)
/* 096C */ beq    $t2, $at, .LAC0
/* 0970 */ or     $s0, $zero, $zero
.L974:
/* 0974 */ lb     $t9, 0xE($s1)
/* 0978 */ addiu  $at, $zero, 0x1
/* 097C */ bne    $t9, $at, .L9FC
/* 0980 */ nop
/* 0984 */ lw     $t9, GOT_func_800233F4($gp)
/* 0988 */ addiu  $a0, $zero, 0x18
/* 098C */ addiu  $a1, $zero, 0x12F
/* 0990 */ jalr   $t9
/* 0994 */ nop
/* 0998 */ lwc1   $f8, 0x98($sp)
/* 099C */ lw     $gp, 0x30($sp)
/* 09A0 */ lui    $at, 0x4307
/* 09A4 */ swc1   $f8, 0x8($v0)
/* 09A8 */ lwc1   $f10, 0x94($sp)
/* 09AC */ mtc1   $at, $f4
/* 09B0 */ addiu  $v1, $zero, 0xFF
/* 09B4 */ addiu  $t0, $zero, 0x2
/* 09B8 */ add.s  $f6, $f10, $f4
/* 09BC */ or     $a0, $v0, $zero
/* 09C0 */ addiu  $a1, $zero, 0x5
/* 09C4 */ addiu  $a2, $zero, -0x1
/* 09C8 */ swc1   $f6, 0xC($v0)
/* 09CC */ lwc1   $f8, 0x90($sp)
/* 09D0 */ sb     $t0, 0x4($v0)
/* 09D4 */ sb     $t0, 0x5($v0)
/* 09D8 */ sb     $v1, 0x6($v0)
/* 09DC */ sb     $v1, 0x7($v0)
/* 09E0 */ swc1   $f8, 0x10($v0)
/* 09E4 */ lw     $t9, GOT_func_800213EC($gp)
/* 09E8 */ sw     $zero, 0x10($sp)
/* 09EC */ addiu  $a3, $zero, -0x1
/* 09F0 */ jalr   $t9
/* 09F4 */ nop
/* 09F8 */ lw     $gp, 0x30($sp)
.L9FC:
/* 09FC */ lw     $t4, GOT_D_8008C9C4($gp)
/* 0A00 */ addiu  $t3, $zero, -0x1
/* 0A04 */ sw     $t3, 0x10($sp)
/* 0A08 */ lw     $t4, 0x0($t4)
/* 0A0C */ sw     $zero, 0x14($sp)
/* 0A10 */ or     $a0, $s2, $zero
/* 0A14 */ lw     $t5, 0x0($t4)
/* 0A18 */ addiu  $a1, $zero, 0x9B
/* 0A1C */ or     $a2, $zero, $zero
/* 0A20 */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 0A24 */ addiu  $a3, $zero, 0x2
/* 0A28 */ jalr   $t9
/* 0A2C */ nop
/* 0A30 */ lw     $gp, 0x30($sp)
/* 0A34 */ lw     $t6, 0xCC($sp)
/* 0A38 */ addiu  $a1, $zero, 0x1
/* 0A3C */ lw     $t9, GOT_func_80014670($gp)
/* 0A40 */ lb     $a0, 0x19($t6)
/* 0A44 */ jalr   $t9
/* 0A48 */ addiu  $a0, $a0, 0x906
/* 0A4C */ addiu  $s0, $s0, 0x1
/* 0A50 */ addiu  $at, $zero, 0x6
/* 0A54 */ bne    $s0, $at, .L974
/* 0A58 */ lw     $gp, 0x30($sp)
/* 0A5C */ lb     $v0, 0xE($s1)
/* 0A60 */ or     $a0, $s2, $zero
/* 0A64 */ blez   $v0, .LA70
/* 0A68 */ addiu  $t7, $v0, -0x1
/* 0A6C */ sb     $t7, 0xE($s1)
.LA70:
/* 0A70 */ lw     $t9, GOT_func_80023D30($gp)
/* 0A74 */ addiu  $a1, $zero, 0x1
/* 0A78 */ lui    $a2, 0x3F80
/* 0A7C */ jalr   $t9
/* 0A80 */ or     $a3, $zero, $zero
/* 0A84 */ lw     $gp, 0x30($sp)
/* 0A88 */ sw     $zero, 0x10($sp)
/* 0A8C */ sw     $zero, 0x14($sp)
/* 0A90 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 0A94 */ sw     $zero, 0x18($sp)
/* 0A98 */ or     $a0, $zero, $zero
/* 0A9C */ lw     $t8, 0x0($t8)
/* 0AA0 */ addiu  $a1, $zero, 0x175
/* 0AA4 */ addiu  $a2, $zero, 0x7F
/* 0AA8 */ lw     $t1, 0x0($t8)
/* 0AAC */ or     $a3, $zero, $zero
/* 0AB0 */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 0AB4 */ jalr   $t9
/* 0AB8 */ nop
/* 0ABC */ lw     $gp, 0x30($sp)
.LAC0:
/* 0AC0 */ lw     $t2, GOT_D_8008C950($gp)
/* 0AC4 */ lui    $a1, 0xBC23
/* 0AC8 */ ori    $a1, $a1, 0xD70A
/* 0ACC */ lbu    $t2, 0x0($t2)
/* 0AD0 */ or     $a0, $s2, $zero
/* 0AD4 */ lui    $at, 0x4F80
/* 0AD8 */ mtc1   $t2, $f10
/* 0ADC */ bgez   $t2, .LAF0
/* 0AE0 */ cvt.s.w $f10, $f10
/* 0AE4 */ mtc1   $at, $f4
/* 0AE8 */ nop
/* 0AEC */ add.s  $f10, $f10, $f4
.LAF0:
/* 0AF0 */ lw     $t9, GOT_func_80024108($gp)
/* 0AF4 */ mfc1   $a2, $f10
/* 0AF8 */ or     $a3, $zero, $zero
/* 0AFC */ jalr   $t9
/* 0B00 */ nop
/* 0B04 */ beqz   $v0, .LB28
/* 0B08 */ lw     $gp, 0x30($sp)
/* 0B0C */ b      .LB28
/* 0B10 */ sb     $zero, 0xC($s1)
.LB14:
/* 0B14 */ lw     $t9, GOT_func_80022338($gp)
/* 0B18 */ or     $a0, $s2, $zero
/* 0B1C */ jalr   $t9
/* 0B20 */ nop
/* 0B24 */ lw     $gp, 0x30($sp)
.LB28:
/* 0B28 */ lw     $ra, 0x34($sp)
.LB2C:
/* 0B2C */ lw     $s0, 0x24($sp)
/* 0B30 */ lw     $s1, 0x28($sp)
/* 0B34 */ lw     $s2, 0x2C($sp)
/* 0B38 */ jr     $ra
/* 0B3C */ addiu  $sp, $sp, 0xE8

# export 2
glabel SB_ShipGun_update
/* 0B40 */ lui    $gp, 0x0
/* 0B44 */ ori    $gp, $gp, 0x0
/* 0B48 */ nop
/* 0B4C */ lw     $v0, 0xB8($a0)
/* 0B50 */ lh     $v1, 0xA($v0)
/* 0B54 */ blez   $v1, .LB84
/* 0B58 */ nop
/* 0B5C */ lw     $t6, GOT_D_8008C950($gp)
/* 0B60 */ lbu    $t6, 0x0($t6)
/* 0B64 */ sll    $t7, $t6, 2
/* 0B68 */ subu   $t7, $t7, $t6
/* 0B6C */ subu   $t8, $v1, $t7
/* 0B70 */ sh     $t8, 0xA($v0)
/* 0B74 */ lh     $t9, 0xA($v0)
/* 0B78 */ bgez   $t9, .LB84
/* 0B7C */ nop
/* 0B80 */ sh     $zero, 0xA($v0)
.LB84:
/* 0B84 */ jr     $ra
/* 0B88 */ nop

# export 3
glabel SB_ShipGun_print
/* 0B8C */ lui    $gp, 0x0
/* 0B90 */ ori    $gp, $gp, 0x0
/* 0B94 */ nop
/* 0B98 */ addiu  $sp, $sp, -0x28
/* 0B9C */ sw     $ra, 0x24($sp)
/* 0BA0 */ sw     $gp, 0x20($sp)
/* 0BA4 */ sw     $a0, 0x28($sp)
/* 0BA8 */ sw     $a1, 0x2C($sp)
/* 0BAC */ sw     $a2, 0x30($sp)
/* 0BB0 */ sw     $a3, 0x34($sp)
/* 0BB4 */ lw     $t6, 0x28($sp)
/* 0BB8 */ lb     $t8, 0x3F($sp)
/* 0BBC */ lw     $v0, 0x30($t6)
/* 0BC0 */ lw     $v1, 0xB8($t6)
/* 0BC4 */ beqz   $v0, .LBDC
/* 0BC8 */ nop
/* 0BCC */ lh     $t7, 0x46($v0)
/* 0BD0 */ addiu  $at, $zero, 0x139
/* 0BD4 */ beql   $t7, $at, .LC64
/* 0BD8 */ lw     $ra, 0x24($sp)
.LBDC:
/* 0BDC */ beql   $t8, $zero, .LC64
/* 0BE0 */ lw     $ra, 0x24($sp)
/* 0BE4 */ lb     $t9, 0xE($v1)
/* 0BE8 */ beql   $t9, $zero, .LC64
/* 0BEC */ lw     $ra, 0x24($sp)
/* 0BF0 */ lbu    $t0, 0xF($v1)
/* 0BF4 */ beql   $t0, $zero, .LC64
/* 0BF8 */ lw     $ra, 0x24($sp)
/* 0BFC */ lh     $v0, 0xA($v1)
/* 0C00 */ addiu  $t1, $zero, 0xFF
/* 0C04 */ addiu  $a0, $zero, 0xFF
/* 0C08 */ beqz   $v0, .LC30
/* 0C0C */ subu   $a1, $t1, $v0
/* 0C10 */ sll    $t2, $a1, 16
/* 0C14 */ lw     $t9, GOT_func_80036F6C($gp)
/* 0C18 */ sra    $a1, $t2, 16
/* 0C1C */ sll    $a2, $a1, 16
/* 0C20 */ sra    $t4, $a2, 16
/* 0C24 */ jalr   $t9
/* 0C28 */ or     $a2, $t4, $zero
/* 0C2C */ lw     $gp, 0x20($sp)
.LC30:
/* 0C30 */ lw     $t9, GOT_func_80035000($gp)
/* 0C34 */ lui    $at, 0x3F80
/* 0C38 */ mtc1   $at, $f4
/* 0C3C */ lw     $t5, 0x38($sp)
/* 0C40 */ lw     $a0, 0x28($sp)
/* 0C44 */ lw     $a1, 0x2C($sp)
/* 0C48 */ lw     $a2, 0x30($sp)
/* 0C4C */ lw     $a3, 0x34($sp)
/* 0C50 */ sw     $t5, 0x10($sp)
/* 0C54 */ jalr   $t9
/* 0C58 */ swc1   $f4, 0x14($sp)
/* 0C5C */ lw     $gp, 0x20($sp)
/* 0C60 */ lw     $ra, 0x24($sp)
.LC64:
/* 0C64 */ addiu  $sp, $sp, 0x28
/* 0C68 */ jr     $ra
/* 0C6C */ nop

# export 4
glabel SB_ShipGun_free
/* 0C70 */ lui    $gp, 0x0
/* 0C74 */ ori    $gp, $gp, 0x0
/* 0C78 */ nop
/* 0C7C */ addiu  $sp, $sp, -0x20
/* 0C80 */ sw     $ra, 0x1C($sp)
/* 0C84 */ sw     $gp, 0x18($sp)
/* 0C88 */ sw     $a1, 0x24($sp)
/* 0C8C */ lw     $t6, GOT_D_8008C9B4($gp)
/* 0C90 */ lw     $t6, 0x0($t6)
/* 0C94 */ lw     $t7, 0x0($t6)
/* 0C98 */ lw     $t9, 0x18($t7)  # D_8008C9B4[5]
/* 0C9C */ jalr   $t9
/* 0CA0 */ nop
/* 0CA4 */ lw     $gp, 0x18($sp)
/* 0CA8 */ lw     $ra, 0x1C($sp)
/* 0CAC */ addiu  $sp, $sp, 0x20
/* 0CB0 */ jr     $ra
/* 0CB4 */ nop

# export 5
glabel SB_ShipGun_getModelFlags
/* 0CB8 */ sw     $a0, 0x0($sp)
/* 0CBC */ or     $v0, $zero, $zero
/* 0CC0 */ jr     $ra
/* 0CC4 */ nop

# export 6
glabel SB_ShipGun_getStateSize
/* 0CC8 */ sw     $a0, 0x0($sp)
/* 0CCC */ sw     $a1, 0x4($sp)
/* 0CD0 */ addiu  $v0, $zero, 0x14
/* 0CD4 */ jr     $ra
/* 0CD8 */ nop
/* 0CDC */ nop

dll_rodata
jtbl_0:
    .gpword .L1B8
    .gpword .L2F8
    .gpword .L3CC
    .gpword .L934
    .gpword .LB14
ro_14:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
