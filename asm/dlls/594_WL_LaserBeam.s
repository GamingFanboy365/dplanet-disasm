# DLL 594 (id 0x8181): WL_LaserBeam (objects: WL_LaserBeam)
# text 0x1050, rodata 0x10, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WL_LaserBeam_ctor
dll_dtor   WL_LaserBeam_dtor
dll_export WL_LaserBeam_setup  # 0
dll_export WL_LaserBeam_control  # 1
dll_export WL_LaserBeam_update  # 2
dll_export WL_LaserBeam_print  # 3
dll_export WL_LaserBeam_free  # 4
dll_export WL_LaserBeam_getModelFlags  # 5
dll_export WL_LaserBeam_getStateSize  # 6
dll_header_end

dll_got
got_import func_80031620, 0x10
got_import func_800155C4, 0x14
got_import dllLoad, 0x18
got_import func_8003CD7C, 0x1C
got_import D_8008C950, 0x20
got_import func_800147EC, 0x24
got_import D_8008C9A4, 0x28
got_import D_8008C958, 0x2C
got_import func_80016144, 0x30
got_import func_80016110, 0x34
got_import func_80023914, 0x38
got_import D_8008C9B8, 0x3C
got_import func_80014670, 0x40
got_import D_8008C9C4, 0x44
got_import func_8003168C, 0x48
got_import func_800032C4, 0x4C
got_import func_80041328, 0x50
got_import func_8003E18C, 0x54
got_import bcopy, 0x58
got_import func_800418E8, 0x5C
got_import dllFree, 0x60
got_import func_8003DA40, 0x64
dll_gp_relocs
    .word WL_LaserBeam_setup
    .word WL_LaserBeam_control
    .word WL_LaserBeam_print
    .word WL_LaserBeam_free
dll_data_relocs
dll_got_end

dll_text

glabel WL_LaserBeam_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_LaserBeam_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_LaserBeam_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $s0, 0x14($sp)
/* 003C */ sw     $a0, 0x20($sp)
/* 0040 */ sw     $a1, 0x24($sp)
/* 0044 */ lw     $t9, GOT_func_80031620($gp)
/* 0048 */ lw     $s0, 0xB8($a2)
/* 004C */ sw     $a2, 0x20($sp)
/* 0050 */ or     $a0, $a2, $zero
/* 0054 */ jalr   $t9
/* 0058 */ addiu  $a1, $zero, 0x2
/* 005C */ lw     $t6, 0x24($sp)
/* 0060 */ lw     $a2, 0x20($sp)
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ lb     $t7, 0x18($t6)
/* 006C */ addiu  $a0, $zero, -0x50
/* 0070 */ addiu  $a1, $zero, 0x50
/* 0074 */ sll    $t8, $t7, 8
/* 0078 */ sh     $t8, 0x0($a2)
/* 007C */ lw     $t9, GOT_func_800155C4($gp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ addiu  $t9, $v0, 0x190
/* 0090 */ sh     $t9, 0x30($s0)
/* 0094 */ sb     $zero, 0x4D($s0)
/* 0098 */ lw     $t9, GOT_dllLoad($gp)
/* 009C */ addiu  $a0, $zero, 0x1029
/* 00A0 */ addiu  $a1, $zero, 0x1
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ mtc1   $zero, $f4
/* 00B4 */ addiu  $t2, $zero, 0x118
/* 00B8 */ lw     $at, GOT_data($gp)
/* 00BC */ sw     $v0, %lo(data_0)($at)
/* 00C0 */ swc1   $f4, 0x20($s0)
/* 00C4 */ lw     $t0, 0x24($sp)
/* 00C8 */ addiu  $at, $zero, 0x1E
/* 00CC */ lb     $t1, 0x19($t0)
/* 00D0 */ sh     $t2, 0x32($s0)
/* 00D4 */ andi   $v1, $t1, 0xFF
/* 00D8 */ bne    $v1, $at, .L108
/* 00DC */ sb     $t1, 0x4E($s0)
/* 00E0 */ lw     $t3, 0x0($s0)
/* 00E4 */ bnel   $t3, $zero, .L164
/* 00E8 */ lw     $ra, 0x1C($sp)
/* 00EC */ lw     $t9, GOT_func_8003CD7C($gp)
/* 00F0 */ addiu  $a0, $zero, 0x3E9
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ b      .L160
/* 0104 */ sw     $v0, 0x0($s0)
.L108:
/* 0108 */ addiu  $at, $zero, 0x1
/* 010C */ bnel   $v1, $at, .L140
/* 0110 */ lw     $t5, 0x0($s0)
/* 0114 */ lw     $t4, 0x0($s0)
/* 0118 */ bnel   $t4, $zero, .L164
/* 011C */ lw     $ra, 0x1C($sp)
/* 0120 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 0124 */ addiu  $a0, $zero, 0x23D
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x18($sp)
/* 0134 */ b      .L160
/* 0138 */ sw     $v0, 0x0($s0)
/* 013C */ lw     $t5, 0x0($s0)
.L140:
/* 0140 */ bnel   $t5, $zero, .L164
/* 0144 */ lw     $ra, 0x1C($sp)
/* 0148 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 014C */ addiu  $a0, $zero, 0xD9
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x18($sp)
/* 015C */ sw     $v0, 0x0($s0)
.L160:
/* 0160 */ lw     $ra, 0x1C($sp)
.L164:
/* 0164 */ lw     $s0, 0x14($sp)
/* 0168 */ addiu  $sp, $sp, 0x20
/* 016C */ jr     $ra
/* 0170 */ nop

# export 1
glabel WL_LaserBeam_control
/* 0174 */ lui    $gp, 0x0
/* 0178 */ ori    $gp, $gp, 0x0
/* 017C */ nop
/* 0180 */ addiu  $sp, $sp, -0x70
/* 0184 */ sw     $ra, 0x2C($sp)
/* 0188 */ sw     $gp, 0x28($sp)
/* 018C */ sw     $s0, 0x24($sp)
/* 0190 */ or     $a1, $a0, $zero
/* 0194 */ lw     $s0, 0xB8($a1)
/* 0198 */ lw     $t7, GOT_D_8008C950($gp)
/* 019C */ lw     $v0, 0x4C($a1)
/* 01A0 */ lh     $t6, 0x30($s0)
/* 01A4 */ lbu    $t7, 0x0($t7)
/* 01A8 */ subu   $t8, $t6, $t7
/* 01AC */ sh     $t8, 0x30($s0)
/* 01B0 */ lw     $t9, GOT_func_800147EC($gp)
/* 01B4 */ lh     $a0, 0x1E($v0)
/* 01B8 */ sw     $a1, 0x70($sp)
/* 01BC */ jalr   $t9
/* 01C0 */ sw     $v0, 0x6C($sp)
/* 01C4 */ bnez   $v0, .L5E0
/* 01C8 */ lw     $gp, 0x28($sp)
/* 01CC */ lh     $v0, 0x30($s0)
/* 01D0 */ bgezl  $v0, .L284
/* 01D4 */ lh     $t5, 0x32($s0)
/* 01D8 */ lbu    $t9, 0x29($s0)
/* 01DC */ addiu  $t4, $zero, 0x113
/* 01E0 */ bnel   $t9, $zero, .L278
/* 01E4 */ sh     $t4, 0x30($s0)
/* 01E8 */ lbu    $v0, 0x4E($s0)
/* 01EC */ addiu  $at, $zero, 0x3
/* 01F0 */ beq    $v0, $at, .L200
/* 01F4 */ addiu  $at, $zero, 0x1E
/* 01F8 */ bne    $v0, $at, .L22C
/* 01FC */ addiu  $t1, $zero, 0x190
.L200:
/* 0200 */ lw     $t9, GOT_func_800155C4($gp)
/* 0204 */ addiu  $a0, $zero, 0xA
/* 0208 */ addiu  $a1, $zero, 0x14
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ sll    $t0, $v0, 4
/* 0218 */ subu   $t0, $t0, $v0
/* 021C */ sll    $t0, $t0, 1
/* 0220 */ lw     $gp, 0x28($sp)
/* 0224 */ b      .L230
/* 0228 */ sh     $t0, 0x30($s0)
.L22C:
/* 022C */ sh     $t1, 0x30($s0)
.L230:
/* 0230 */ lw     $t2, GOT_D_8008C9A4($gp)
/* 0234 */ sw     $zero, 0x10($sp)
/* 0238 */ sw     $zero, 0x14($sp)
/* 023C */ lw     $t2, 0x0($t2)
/* 0240 */ sw     $zero, 0x18($sp)
/* 0244 */ lw     $a0, 0x70($sp)
/* 0248 */ lw     $t3, 0x0($t2)
/* 024C */ addiu  $a1, $zero, 0x2BB
/* 0250 */ addiu  $a2, $zero, 0x7F
/* 0254 */ lw     $t9, 0xC($t3)  # D_8008C9A4[2]
/* 0258 */ or     $a3, $zero, $zero
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ mtc1   $zero, $f4
/* 0268 */ lw     $gp, 0x28($sp)
/* 026C */ b      .L278
/* 0270 */ swc1   $f4, 0x20($s0)
/* 0274 */ sh     $t4, 0x30($s0)
.L278:
/* 0278 */ b      .L60C
/* 027C */ sb     $zero, 0x4D($s0)
/* 0280 */ lh     $t5, 0x32($s0)
.L284:
/* 0284 */ slt    $at, $v0, $t5
/* 0288 */ beql   $at, $zero, .L610
/* 028C */ lbu    $t7, 0x28($s0)
/* 0290 */ lbu    $t6, 0x4D($s0)
/* 0294 */ bnel   $t6, $zero, .L414
/* 0298 */ lh     $v0, 0x30($s0)
/* 029C */ lw     $t7, 0x4($s0)
/* 02A0 */ bnel   $t7, $zero, .L2E4
/* 02A4 */ lbu    $t1, 0x29($s0)
/* 02A8 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 02AC */ sw     $zero, 0x10($sp)
/* 02B0 */ sw     $zero, 0x14($sp)
/* 02B4 */ lw     $t8, 0x0($t8)
/* 02B8 */ sw     $zero, 0x18($sp)
/* 02BC */ lw     $a0, 0x70($sp)
/* 02C0 */ lw     $t0, 0x0($t8)
/* 02C4 */ addiu  $a1, $zero, 0x2BC
/* 02C8 */ addiu  $a2, $zero, 0x7F
/* 02CC */ lw     $t9, 0xC($t0)  # D_8008C9A4[2]
/* 02D0 */ addiu  $a3, $s0, 0x4
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lw     $gp, 0x28($sp)
/* 02E0 */ lbu    $t1, 0x29($s0)
.L2E4:
/* 02E4 */ bnel   $t1, $zero, .L328
/* 02E8 */ lbu    $v0, 0x4E($s0)
/* 02EC */ lw     $t2, GOT_D_8008C9A4($gp)
/* 02F0 */ sw     $zero, 0x10($sp)
/* 02F4 */ sw     $zero, 0x14($sp)
/* 02F8 */ lw     $t2, 0x0($t2)
/* 02FC */ sw     $zero, 0x18($sp)
/* 0300 */ lw     $a0, 0x70($sp)
/* 0304 */ lw     $t3, 0x0($t2)
/* 0308 */ addiu  $a1, $zero, 0x2BA
/* 030C */ addiu  $a2, $zero, 0x7F
/* 0310 */ lw     $t9, 0xC($t3)  # D_8008C9A4[2]
/* 0314 */ or     $a3, $zero, $zero
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x28($sp)
/* 0324 */ lbu    $v0, 0x4E($s0)
.L328:
/* 0328 */ addiu  $t4, $zero, 0x1
/* 032C */ addiu  $at, $zero, 0x1
/* 0330 */ bne    $v0, $at, .L380
/* 0334 */ sb     $t4, 0x4D($s0)
/* 0338 */ lw     $v1, GOT_data($gp)
/* 033C */ addiu  $t5, $zero, -0x1
/* 0340 */ addiu  $v1, $v1, %lo(data_0)
/* 0344 */ lw     $v0, 0x0($v1)
/* 0348 */ beql   $v0, $zero, .L414
/* 034C */ lh     $v0, 0x30($s0)
/* 0350 */ sw     $t5, 0x10($sp)
/* 0354 */ sw     $zero, 0x14($sp)
/* 0358 */ lw     $t6, 0x0($v0)
/* 035C */ lui    $a3, 0x1
/* 0360 */ ori    $a3, $a3, 0x4
/* 0364 */ lw     $t9, 0x4($t6)
/* 0368 */ lw     $a0, 0x70($sp)
/* 036C */ addiu  $a1, $zero, 0x2
/* 0370 */ jalr   $t9
/* 0374 */ or     $a2, $zero, $zero
/* 0378 */ b      .L410
/* 037C */ lw     $gp, 0x28($sp)
.L380:
/* 0380 */ addiu  $at, $zero, 0x1E
/* 0384 */ bne    $v0, $at, .L3D0
/* 0388 */ nop
/* 038C */ lw     $v0, GOT_data($gp)
/* 0390 */ addiu  $t7, $zero, -0x1
/* 0394 */ lw     $v0, %lo(data_0)($v0)
/* 0398 */ beql   $v0, $zero, .L414
/* 039C */ lh     $v0, 0x30($s0)
/* 03A0 */ sw     $t7, 0x10($sp)
/* 03A4 */ sw     $zero, 0x14($sp)
/* 03A8 */ lw     $t8, 0x0($v0)
/* 03AC */ lui    $a3, 0x1
/* 03B0 */ ori    $a3, $a3, 0x4
/* 03B4 */ lw     $t9, 0x4($t8)
/* 03B8 */ lw     $a0, 0x70($sp)
/* 03BC */ addiu  $a1, $zero, 0x1E
/* 03C0 */ jalr   $t9
/* 03C4 */ or     $a2, $zero, $zero
/* 03C8 */ b      .L410
/* 03CC */ lw     $gp, 0x28($sp)
.L3D0:
/* 03D0 */ lw     $v0, GOT_data($gp)
/* 03D4 */ addiu  $t0, $zero, -0x1
/* 03D8 */ lw     $v0, %lo(data_0)($v0)
/* 03DC */ beql   $v0, $zero, .L414
/* 03E0 */ lh     $v0, 0x30($s0)
/* 03E4 */ sw     $t0, 0x10($sp)
/* 03E8 */ sw     $zero, 0x14($sp)
/* 03EC */ lw     $t1, 0x0($v0)
/* 03F0 */ lui    $a3, 0x1
/* 03F4 */ ori    $a3, $a3, 0x4
/* 03F8 */ lw     $t9, 0x4($t1)
/* 03FC */ lw     $a0, 0x70($sp)
/* 0400 */ or     $a1, $zero, $zero
/* 0404 */ jalr   $t9
/* 0408 */ or     $a2, $zero, $zero
/* 040C */ lw     $gp, 0x28($sp)
.L410:
/* 0410 */ lh     $v0, 0x30($s0)
.L414:
/* 0414 */ lw     $v1, GOT_data($gp)
/* 0418 */ slti   $at, $v0, 0x28
/* 041C */ beqz   $at, .L4A8
/* 0420 */ addiu  $v1, $v1, %lo(data_0)
/* 0424 */ lw     $a0, 0x4($s0)
/* 0428 */ beql   $a0, $zero, .L464
/* 042C */ lwc1   $f0, 0x20($s0)
/* 0430 */ lbu    $t2, 0x29($s0)
/* 0434 */ addiu  $at, $zero, 0x1
/* 0438 */ bnel   $t2, $at, .L464
/* 043C */ lwc1   $f0, 0x20($s0)
/* 0440 */ lw     $t3, GOT_D_8008C9A4($gp)
/* 0444 */ lw     $t3, 0x0($t3)
/* 0448 */ lw     $t4, 0x0($t3)
/* 044C */ lw     $t9, 0x1C($t4)  # D_8008C9A4[6]
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ lw     $gp, 0x28($sp)
/* 045C */ sw     $zero, 0x4($s0)
/* 0460 */ lwc1   $f0, 0x20($s0)
.L464:
/* 0464 */ mtc1   $zero, $f6
/* 0468 */ nop
/* 046C */ c.le.s $f6, $f0
/* 0470 */ nop
/* 0474 */ bc1fl  .L610
/* 0478 */ lbu    $t7, 0x28($s0)
/* 047C */ lbu    $t5, 0x29($s0)
/* 0480 */ bnel   $t5, $zero, .L610
/* 0484 */ lbu    $t7, 0x28($s0)
/* 0488 */ lw     $at, GOT_ro($gp)
/* 048C */ lwc1   $f8, %lo(ro_0)($at)
/* 0490 */ lw     $at, GOT_D_8008C958($gp)
/* 0494 */ lwc1   $f10, 0x0($at)
/* 0498 */ mul.s  $f4, $f8, $f10
/* 049C */ sub.s  $f6, $f0, $f4
/* 04A0 */ b      .L60C
/* 04A4 */ swc1   $f6, 0x20($s0)
.L4A8:
/* 04A8 */ slti   $at, $v0, 0x8C
/* 04AC */ beql   $at, $zero, .L5A8
/* 04B0 */ lui    $at, 0x3F80
/* 04B4 */ lbu    $t6, 0x4D($s0)
/* 04B8 */ addiu  $at, $zero, 0x1
/* 04BC */ bnel   $t6, $at, .L610
/* 04C0 */ lbu    $t7, 0x28($s0)
/* 04C4 */ lbu    $v0, 0x4E($s0)
/* 04C8 */ addiu  $t7, $zero, 0x2
/* 04CC */ addiu  $at, $zero, 0x1
/* 04D0 */ bne    $v0, $at, .L518
/* 04D4 */ sb     $t7, 0x4D($s0)
/* 04D8 */ lw     $v0, 0x0($v1)
/* 04DC */ addiu  $t8, $zero, -0x1
/* 04E0 */ beql   $v0, $zero, .L610
/* 04E4 */ lbu    $t7, 0x28($s0)
/* 04E8 */ sw     $t8, 0x10($sp)
/* 04EC */ sw     $zero, 0x14($sp)
/* 04F0 */ lw     $t0, 0x0($v0)
/* 04F4 */ lui    $a3, 0x1
/* 04F8 */ ori    $a3, $a3, 0x4
/* 04FC */ lw     $t9, 0x4($t0)
/* 0500 */ lw     $a0, 0x70($sp)
/* 0504 */ addiu  $a1, $zero, 0x3
/* 0508 */ jalr   $t9
/* 050C */ or     $a2, $zero, $zero
/* 0510 */ b      .L60C
/* 0514 */ lw     $gp, 0x28($sp)
.L518:
/* 0518 */ addiu  $at, $zero, 0x1E
/* 051C */ bnel   $v0, $at, .L568
/* 0520 */ lw     $v0, 0x0($v1)
/* 0524 */ lw     $v0, 0x0($v1)
/* 0528 */ addiu  $t1, $zero, -0x1
/* 052C */ beql   $v0, $zero, .L610
/* 0530 */ lbu    $t7, 0x28($s0)
/* 0534 */ sw     $t1, 0x10($sp)
/* 0538 */ sw     $zero, 0x14($sp)
/* 053C */ lw     $t2, 0x0($v0)
/* 0540 */ lui    $a3, 0x1
/* 0544 */ ori    $a3, $a3, 0x4
/* 0548 */ lw     $t9, 0x4($t2)
/* 054C */ lw     $a0, 0x70($sp)
/* 0550 */ addiu  $a1, $zero, 0x1E
/* 0554 */ jalr   $t9
/* 0558 */ or     $a2, $zero, $zero
/* 055C */ b      .L60C
/* 0560 */ lw     $gp, 0x28($sp)
/* 0564 */ lw     $v0, 0x0($v1)
.L568:
/* 0568 */ addiu  $t3, $zero, -0x1
/* 056C */ beql   $v0, $zero, .L610
/* 0570 */ lbu    $t7, 0x28($s0)
/* 0574 */ sw     $t3, 0x10($sp)
/* 0578 */ sw     $zero, 0x14($sp)
/* 057C */ lw     $t4, 0x0($v0)
/* 0580 */ lui    $a3, 0x1
/* 0584 */ ori    $a3, $a3, 0x4
/* 0588 */ lw     $t9, 0x4($t4)
/* 058C */ lw     $a0, 0x70($sp)
/* 0590 */ addiu  $a1, $zero, 0x1
/* 0594 */ jalr   $t9
/* 0598 */ or     $a2, $zero, $zero
/* 059C */ b      .L60C
/* 05A0 */ lw     $gp, 0x28($sp)
/* 05A4 */ lui    $at, 0x3F80
.L5A8:
/* 05A8 */ mtc1   $at, $f8
/* 05AC */ lwc1   $f0, 0x20($s0)
/* 05B0 */ c.le.s $f0, $f8
/* 05B4 */ nop
/* 05B8 */ bc1fl  .L610
/* 05BC */ lbu    $t7, 0x28($s0)
/* 05C0 */ lw     $at, GOT_ro($gp)
/* 05C4 */ lwc1   $f10, %lo(ro_4)($at)
/* 05C8 */ lw     $at, GOT_D_8008C958($gp)
/* 05CC */ lwc1   $f4, 0x0($at)
/* 05D0 */ mul.s  $f6, $f10, $f4
/* 05D4 */ add.s  $f8, $f0, $f6
/* 05D8 */ b      .L60C
/* 05DC */ swc1   $f8, 0x20($s0)
.L5E0:
/* 05E0 */ lw     $a0, 0x4($s0)
/* 05E4 */ beql   $a0, $zero, .L610
/* 05E8 */ lbu    $t7, 0x28($s0)
/* 05EC */ lw     $t5, GOT_D_8008C9A4($gp)
/* 05F0 */ lw     $t5, 0x0($t5)
/* 05F4 */ lw     $t6, 0x0($t5)
/* 05F8 */ lw     $t9, 0x1C($t6)  # D_8008C9A4[6]
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x28($sp)
/* 0608 */ sw     $zero, 0x4($s0)
.L60C:
/* 060C */ lbu    $t7, 0x28($s0)
.L610:
/* 0610 */ beql   $t7, $zero, .L65C
/* 0614 */ lw     $t5, 0x6C($sp)
/* 0618 */ lw     $a0, 0x4($s0)
/* 061C */ lui    $at, 0x42FE
/* 0620 */ beql   $a0, $zero, .L65C
/* 0624 */ lw     $t5, 0x6C($sp)
/* 0628 */ lwc1   $f10, 0x20($s0)
/* 062C */ mtc1   $at, $f4
/* 0630 */ lw     $t3, GOT_D_8008C9A4($gp)
/* 0634 */ mul.s  $f6, $f10, $f4
/* 0638 */ lw     $t3, 0x0($t3)
/* 063C */ lw     $t4, 0x0($t3)
/* 0640 */ trunc.w.s $f8, $f6
/* 0644 */ lw     $t9, 0x14($t4)  # D_8008C9A4[4]
/* 0648 */ mfc1   $t1, $f8
/* 064C */ jalr   $t9
/* 0650 */ andi   $a1, $t1, 0xFF
/* 0654 */ lw     $gp, 0x28($sp)
/* 0658 */ lw     $t5, 0x6C($sp)
.L65C:
/* 065C */ lw     $t9, GOT_func_80016144($gp)
/* 0660 */ lw     $t7, 0x70($sp)
/* 0664 */ lh     $t6, 0x1A($t5)
/* 0668 */ mtc1   $t6, $f10
/* 066C */ nop
/* 0670 */ cvt.s.w $f4, $f10
/* 0674 */ swc1   $f4, 0x64($sp)
/* 0678 */ jalr   $t9
/* 067C */ lh     $a0, 0x0($t7)
/* 0680 */ lw     $gp, 0x28($sp)
/* 0684 */ lw     $t8, 0x70($sp)
/* 0688 */ swc1   $f0, 0x48($sp)
/* 068C */ lw     $t9, GOT_func_80016110($gp)
/* 0690 */ lh     $a0, 0x0($t8)
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ lw     $v0, 0x70($sp)
/* 06A0 */ swc1   $f0, 0x44($sp)
/* 06A4 */ lwc1   $f8, 0x48($sp)
/* 06A8 */ lwc1   $f6, 0xC($v0)
/* 06AC */ lwc1   $f4, 0x14($v0)
/* 06B0 */ lw     $gp, 0x28($sp)
/* 06B4 */ mul.s  $f10, $f6, $f8
/* 06B8 */ lw     $t9, GOT_func_80023914($gp)
/* 06BC */ mul.s  $f6, $f4, $f0
/* 06C0 */ add.s  $f8, $f10, $f6
/* 06C4 */ neg.s  $f4, $f8
/* 06C8 */ jalr   $t9
/* 06CC */ swc1   $f4, 0x40($sp)
/* 06D0 */ lw     $gp, 0x28($sp)
/* 06D4 */ sw     $v0, 0x34($sp)
/* 06D8 */ lb     $t0, 0x2B($s0)
/* 06DC */ lw     $v1, GOT_D_8008C950($gp)
/* 06E0 */ lbu    $t1, 0x0($v1)
/* 06E4 */ subu   $t2, $t0, $t1
/* 06E8 */ sb     $t2, 0x2B($s0)
/* 06EC */ lb     $t3, 0x2B($s0)
/* 06F0 */ bgezl  $t3, .L700
/* 06F4 */ lwc1   $f10, 0xC($v0)
/* 06F8 */ sb     $zero, 0x2B($s0)
/* 06FC */ lwc1   $f10, 0xC($v0)
.L700:
/* 0700 */ lwc1   $f6, 0x48($sp)
/* 0704 */ lwc1   $f4, 0x44($sp)
/* 0708 */ mul.s  $f8, $f10, $f6
/* 070C */ lwc1   $f10, 0x14($v0)
/* 0710 */ mul.s  $f6, $f4, $f10
/* 0714 */ lwc1   $f10, 0x40($sp)
/* 0718 */ add.s  $f4, $f8, $f6
/* 071C */ mtc1   $zero, $f8
/* 0720 */ add.s  $f2, $f4, $f10
/* 0724 */ c.lt.s $f8, $f2
/* 0728 */ nop
/* 072C */ bc1fl  .L748
/* 0730 */ lbu    $t9, 0x4E($s0)
/* 0734 */ lbu    $t4, 0x4E($s0)
/* 0738 */ addiu  $at, $zero, 0x2
/* 073C */ bnel   $t4, $at, .L758
/* 0740 */ lh     $t5, 0x2E($s0)
/* 0744 */ lbu    $t9, 0x4E($s0)
.L748:
/* 0748 */ addiu  $at, $zero, 0x1E
/* 074C */ bnel   $t9, $at, .L780
/* 0750 */ lh     $t0, 0x2E($s0)
/* 0754 */ lh     $t5, 0x2E($s0)
.L758:
/* 0758 */ lbu    $t6, 0x0($v1)
/* 075C */ subu   $t7, $t5, $t6
/* 0760 */ sh     $t7, 0x2E($s0)
/* 0764 */ lh     $t8, 0x2E($s0)
/* 0768 */ bgezl  $t8, .L7B0
/* 076C */ lbu    $t5, 0x29($s0)
/* 0770 */ sh     $zero, 0x2E($s0)
/* 0774 */ b      .L7AC
/* 0778 */ sb     $zero, 0x29($s0)
/* 077C */ lh     $t0, 0x2E($s0)
.L780:
/* 0780 */ lbu    $t1, 0x0($v1)
/* 0784 */ addiu  $t4, $zero, 0x3C
/* 0788 */ addiu  $t9, $zero, 0x1
/* 078C */ addu   $t2, $t0, $t1
/* 0790 */ sh     $t2, 0x2E($s0)
/* 0794 */ lh     $t3, 0x2E($s0)
/* 0798 */ slti   $at, $t3, 0x3D
/* 079C */ bnel   $at, $zero, .L7B0
/* 07A0 */ lbu    $t5, 0x29($s0)
/* 07A4 */ sh     $t4, 0x2E($s0)
/* 07A8 */ sb     $t9, 0x29($s0)
.L7AC:
/* 07AC */ lbu    $t5, 0x29($s0)
.L7B0:
/* 07B0 */ addiu  $t8, $zero, 0x1
/* 07B4 */ bnel   $t5, $zero, .L7D0
/* 07B8 */ sb     $t8, 0x28($s0)
/* 07BC */ lbu    $t6, 0x4D($s0)
/* 07C0 */ andi   $t7, $t6, 0x3
/* 07C4 */ b      .L7D0
/* 07C8 */ sb     $t7, 0x28($s0)
/* 07CC */ sb     $t8, 0x28($s0)
.L7D0:
/* 07D0 */ lw     $t9, GOT_func_800147EC($gp)
/* 07D4 */ lw     $t0, 0x6C($sp)
/* 07D8 */ jalr   $t9
/* 07DC */ lh     $a0, 0x1E($t0)
/* 07E0 */ beqz   $v0, .L7EC
/* 07E4 */ lw     $gp, 0x28($sp)
/* 07E8 */ sb     $zero, 0x28($s0)
.L7EC:
/* 07EC */ lb     $t1, 0x2B($s0)
/* 07F0 */ bnel   $t1, $zero, .L800
/* 07F4 */ lw     $a1, 0x34($sp)
/* 07F8 */ sh     $zero, 0x2C($s0)
/* 07FC */ lw     $a1, 0x34($sp)
.L800:
/* 0800 */ beql   $a1, $zero, .LBAC
/* 0804 */ lbu    $t2, 0x28($s0)
/* 0808 */ lb     $t2, 0x2B($s0)
/* 080C */ bnel   $t2, $zero, .LBAC
/* 0810 */ lbu    $t2, 0x28($s0)
/* 0814 */ lbu    $t3, 0x28($s0)
/* 0818 */ beql   $t3, $zero, .LBAC
/* 081C */ lbu    $t2, 0x28($s0)
/* 0820 */ lb     $t4, 0x2A($s0)
/* 0824 */ lw     $a2, 0x70($sp)
/* 0828 */ lui    $at, 0x40A0
/* 082C */ mtc1   $t4, $f6
/* 0830 */ mtc1   $at, $f10
/* 0834 */ lwc1   $f8, 0x10($a1)
/* 0838 */ cvt.s.w $f4, $f6
/* 083C */ lwc1   $f6, 0x10($a2)
/* 0840 */ lui    $at, 0x41C8
/* 0844 */ sub.s  $f0, $f8, $f6
/* 0848 */ add.s  $f16, $f4, $f10
/* 084C */ c.lt.s $f0, $f16
/* 0850 */ nop
/* 0854 */ bc1fl  .LBAC
/* 0858 */ lbu    $t2, 0x28($s0)
/* 085C */ mtc1   $at, $f4
/* 0860 */ nop
/* 0864 */ add.s  $f10, $f16, $f4
/* 0868 */ neg.s  $f8, $f10
/* 086C */ c.lt.s $f8, $f0
/* 0870 */ nop
/* 0874 */ bc1fl  .LBAC
/* 0878 */ lbu    $t2, 0x28($s0)
/* 087C */ lwc1   $f12, 0xC($a1)
/* 0880 */ lwc1   $f6, 0xC($a2)
/* 0884 */ lwc1   $f14, 0x14($a1)
/* 0888 */ lwc1   $f4, 0x14($a2)
/* 088C */ sub.s  $f0, $f12, $f6
/* 0890 */ lui    $at, 0x427C
/* 0894 */ sub.s  $f2, $f14, $f4
/* 0898 */ mul.s  $f10, $f0, $f0
/* 089C */ lwc1   $f4, 0x64($sp)
/* 08A0 */ mul.s  $f8, $f2, $f2
/* 08A4 */ add.s  $f6, $f10, $f8
/* 08A8 */ mul.s  $f10, $f4, $f4
/* 08AC */ lwc1   $f8, 0x48($sp)
/* 08B0 */ c.lt.s $f6, $f10
/* 08B4 */ lwc1   $f6, 0x44($sp)
/* 08B8 */ bc1fl  .LBAC
/* 08BC */ lbu    $t2, 0x28($s0)
/* 08C0 */ mul.s  $f4, $f12, $f8
/* 08C4 */ mtc1   $zero, $f18
/* 08C8 */ mtc1   $at, $f12
/* 08CC */ mul.s  $f10, $f6, $f14
/* 08D0 */ lwc1   $f6, 0x40($sp)
/* 08D4 */ add.s  $f8, $f4, $f10
/* 08D8 */ add.s  $f2, $f8, $f6
/* 08DC */ c.lt.s $f2, $f18
/* 08E0 */ mov.s  $f0, $f2
/* 08E4 */ bc1fl  .L8F4
/* 08E8 */ c.lt.s $f12, $f0
/* 08EC */ neg.s  $f0, $f2
/* 08F0 */ c.lt.s $f12, $f0
.L8F4:
/* 08F4 */ nop
/* 08F8 */ bc1fl  .L908
/* 08FC */ sub.s  $f0, $f12, $f0
/* 0900 */ mov.s  $f0, $f12
/* 0904 */ sub.s  $f0, $f12, $f0
.L908:
/* 0908 */ lui    $at, 0x428C
/* 090C */ mtc1   $at, $f8
/* 0910 */ lui    $at, 0xC28C
/* 0914 */ add.s  $f4, $f0, $f0
/* 0918 */ c.lt.s $f2, $f8
/* 091C */ trunc.w.s $f10, $f4
/* 0920 */ mfc1   $t5, $f10
/* 0924 */ bc1f   .L944
/* 0928 */ sh     $t5, 0x2C($s0)
/* 092C */ mtc1   $at, $f6
/* 0930 */ nop
/* 0934 */ c.lt.s $f6, $f2
/* 0938 */ nop
/* 093C */ bc1tl  .L990
/* 0940 */ c.lt.s $f2, $f16
.L944:
/* 0944 */ lbu    $t6, 0x4C($s0)
/* 0948 */ addiu  $at, $zero, 0x1
/* 094C */ bnel   $t6, $at, .L990
/* 0950 */ c.lt.s $f2, $f16
/* 0954 */ lw     $t7, GOT_D_8008C9B8($gp)
/* 0958 */ swc1   $f2, 0x3C($sp)
/* 095C */ swc1   $f16, 0x4C($sp)
/* 0960 */ lw     $t7, 0x0($t7)
/* 0964 */ or     $a0, $a2, $zero
/* 0968 */ lw     $t8, 0x0($t7)
/* 096C */ lw     $t9, 0x18($t8)  # D_8008C9B8[5]
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lw     $gp, 0x28($sp)
/* 097C */ lwc1   $f2, 0x3C($sp)
/* 0980 */ lwc1   $f16, 0x4C($sp)
/* 0984 */ sb     $zero, 0x4C($s0)
/* 0988 */ lw     $a1, 0x34($sp)
/* 098C */ c.lt.s $f2, $f16
.L990:
/* 0990 */ nop
/* 0994 */ bc1fl  .LBAC
/* 0998 */ lbu    $t2, 0x28($s0)
/* 099C */ neg.s  $f4, $f16
/* 09A0 */ c.lt.s $f4, $f2
/* 09A4 */ nop
/* 09A8 */ bc1fl  .LBAC
/* 09AC */ lbu    $t2, 0x28($s0)
/* 09B0 */ lw     $t0, 0x68($a1)
/* 09B4 */ or     $a0, $a1, $zero
/* 09B8 */ lw     $t1, 0x0($t0)
/* 09BC */ lw     $t9, 0xCC($t1)
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ addiu  $at, $zero, 0x1D7
/* 09CC */ bne    $v0, $at, .LA00
/* 09D0 */ lw     $gp, 0x28($sp)
/* 09D4 */ lbu    $t2, 0x4E($s0)
/* 09D8 */ addiu  $at, $zero, 0x1
/* 09DC */ beql   $t2, $at, .LA04
/* 09E0 */ lw     $v0, 0x34($sp)
/* 09E4 */ lw     $t9, GOT_func_80014670($gp)
/* 09E8 */ addiu  $a0, $zero, 0x468
/* 09EC */ addiu  $a1, $zero, 0x1
/* 09F0 */ jalr   $t9
/* 09F4 */ nop
/* 09F8 */ b      .LBA8
/* 09FC */ lw     $gp, 0x28($sp)
.LA00:
/* 0A00 */ lw     $v0, 0x34($sp)
.LA04:
/* 0A04 */ lwc1   $f8, 0x48($sp)
/* 0A08 */ lwc1   $f4, 0x44($sp)
/* 0A0C */ lwc1   $f10, 0x80($v0)
/* 0A10 */ lui    $at, 0x41A0
/* 0A14 */ mul.s  $f6, $f10, $f8
/* 0A18 */ lwc1   $f10, 0x88($v0)
/* 0A1C */ mul.s  $f8, $f4, $f10
/* 0A20 */ lwc1   $f10, 0x40($sp)
/* 0A24 */ add.s  $f4, $f6, $f8
/* 0A28 */ mtc1   $zero, $f6
/* 0A2C */ add.s  $f0, $f4, $f10
/* 0A30 */ c.lt.s $f0, $f6
/* 0A34 */ nop
/* 0A38 */ bc1fl  .LA54
/* 0A3C */ mtc1   $at, $f4
/* 0A40 */ lui    $at, 0xC1A0
/* 0A44 */ mtc1   $at, $f8
/* 0A48 */ b      .LA5C
/* 0A4C */ swc1   $f8, 0x38($sp)
/* 0A50 */ mtc1   $at, $f4
.LA54:
/* 0A54 */ nop
/* 0A58 */ swc1   $f4, 0x38($sp)
.LA5C:
/* 0A5C */ lw     $t3, GOT_D_8008C9A4($gp)
/* 0A60 */ sw     $zero, 0x10($sp)
/* 0A64 */ sw     $zero, 0x14($sp)
/* 0A68 */ lw     $t3, 0x0($t3)
/* 0A6C */ sw     $zero, 0x18($sp)
/* 0A70 */ lw     $a0, 0x70($sp)
/* 0A74 */ lw     $t4, 0x0($t3)
/* 0A78 */ addiu  $a1, $zero, 0x228
/* 0A7C */ addiu  $a2, $zero, 0x7F
/* 0A80 */ lw     $t9, 0xC($t4)  # D_8008C9A4[2]
/* 0A84 */ or     $a3, $zero, $zero
/* 0A88 */ jalr   $t9
/* 0A8C */ nop
/* 0A90 */ lw     $gp, 0x28($sp)
/* 0A94 */ or     $v1, $zero, $zero
.LA98:
/* 0A98 */ lw     $t9, GOT_func_80023914($gp)
/* 0A9C */ sw     $v1, 0x30($sp)
/* 0AA0 */ jalr   $t9
/* 0AA4 */ nop
/* 0AA8 */ lw     $gp, 0x28($sp)
/* 0AAC */ addiu  $t5, $zero, -0x1
/* 0AB0 */ sw     $t5, 0x10($sp)
/* 0AB4 */ lw     $t6, GOT_D_8008C9C4($gp)
/* 0AB8 */ sw     $zero, 0x14($sp)
/* 0ABC */ or     $a0, $v0, $zero
/* 0AC0 */ lw     $t6, 0x0($t6)
/* 0AC4 */ addiu  $a1, $zero, 0x198
/* 0AC8 */ or     $a2, $zero, $zero
/* 0ACC */ lw     $t7, 0x0($t6)
/* 0AD0 */ addiu  $a3, $zero, 0x4
/* 0AD4 */ lw     $t9, 0x8($t7)  # D_8008C9C4[1]
/* 0AD8 */ jalr   $t9
/* 0ADC */ nop
/* 0AE0 */ lw     $v1, 0x30($sp)
/* 0AE4 */ addiu  $at, $zero, 0x4
/* 0AE8 */ lw     $gp, 0x28($sp)
/* 0AEC */ addiu  $v1, $v1, 0x1
/* 0AF0 */ bne    $v1, $at, .LA98
/* 0AF4 */ nop
/* 0AF8 */ lwc1   $f0, 0x38($sp)
/* 0AFC */ lwc1   $f6, 0x48($sp)
/* 0B00 */ lw     $t8, 0x34($sp)
/* 0B04 */ lbu    $v0, 0x4E($s0)
/* 0B08 */ mul.s  $f8, $f6, $f0
/* 0B0C */ lwc1   $f10, 0xC($t8)
/* 0B10 */ lui    $a1, 0x6
/* 0B14 */ addiu  $at, $zero, 0x1
/* 0B18 */ ori    $a1, $a1, 0x3
/* 0B1C */ add.s  $f4, $f10, $f8
/* 0B20 */ swc1   $f4, 0x40($s0)
/* 0B24 */ lwc1   $f10, 0x44($sp)
/* 0B28 */ lw     $t0, 0x34($sp)
/* 0B2C */ mul.s  $f8, $f10, $f0
/* 0B30 */ lwc1   $f6, 0x14($t0)
/* 0B34 */ add.s  $f4, $f6, $f8
/* 0B38 */ beqz   $v0, .LB48
/* 0B3C */ swc1   $f4, 0x48($s0)
/* 0B40 */ bnel   $v0, $at, .LB68
/* 0B44 */ addiu  $at, $zero, 0x2
.LB48:
/* 0B48 */ lw     $t9, GOT_func_8003168C($gp)
/* 0B4C */ lw     $a0, 0x34($sp)
/* 0B50 */ addiu  $a2, $s0, 0x34
/* 0B54 */ jalr   $t9
/* 0B58 */ or     $a3, $zero, $zero
/* 0B5C */ b      .LBA0
/* 0B60 */ lw     $gp, 0x28($sp)
/* 0B64 */ addiu  $at, $zero, 0x2
.LB68:
/* 0B68 */ beq    $v0, $at, .LB84
/* 0B6C */ lw     $a0, 0x34($sp)
/* 0B70 */ addiu  $at, $zero, 0x3
/* 0B74 */ beq    $v0, $at, .LB84
/* 0B78 */ addiu  $at, $zero, 0x1E
/* 0B7C */ bnel   $v0, $at, .LBA4
/* 0B80 */ addiu  $t1, $zero, 0x14
.LB84:
/* 0B84 */ lw     $t9, GOT_func_8003168C($gp)
/* 0B88 */ lui    $a1, 0x6
/* 0B8C */ ori    $a1, $a1, 0x4
/* 0B90 */ addiu  $a2, $s0, 0x34
/* 0B94 */ jalr   $t9
/* 0B98 */ addiu  $a3, $zero, 0x2
/* 0B9C */ lw     $gp, 0x28($sp)
.LBA0:
/* 0BA0 */ addiu  $t1, $zero, 0x14
.LBA4:
/* 0BA4 */ sb     $t1, 0x2B($s0)
.LBA8:
/* 0BA8 */ lbu    $t2, 0x28($s0)
.LBAC:
/* 0BAC */ mtc1   $zero, $f18
/* 0BB0 */ lw     $a2, 0x70($sp)
/* 0BB4 */ bnel   $t2, $zero, .LBFC
/* 0BB8 */ swc1   $f18, 0x8($s0)
/* 0BBC */ lbu    $t3, 0x4C($s0)
/* 0BC0 */ addiu  $at, $zero, 0x1
/* 0BC4 */ bnel   $t3, $at, .LBFC
/* 0BC8 */ swc1   $f18, 0x8($s0)
/* 0BCC */ lw     $t4, GOT_D_8008C9B8($gp)
/* 0BD0 */ or     $a0, $a2, $zero
/* 0BD4 */ lw     $t4, 0x0($t4)
/* 0BD8 */ lw     $t5, 0x0($t4)
/* 0BDC */ lw     $t9, 0x18($t5)  # D_8008C9B8[5]
/* 0BE0 */ jalr   $t9
/* 0BE4 */ nop
/* 0BE8 */ lw     $gp, 0x28($sp)
/* 0BEC */ sb     $zero, 0x4C($s0)
/* 0BF0 */ mtc1   $zero, $f18
/* 0BF4 */ lw     $a2, 0x70($sp)
/* 0BF8 */ swc1   $f18, 0x8($s0)
.LBFC:
/* 0BFC */ swc1   $f18, 0x10($s0)
/* 0C00 */ swc1   $f18, 0x18($s0)
/* 0C04 */ swc1   $f18, 0xC($s0)
/* 0C08 */ swc1   $f18, 0x14($s0)
/* 0C0C */ lwc1   $f10, 0x64($sp)
/* 0C10 */ lw     $at, GOT_ro($gp)
/* 0C14 */ addiu  $t6, $zero, 0x8
/* 0C18 */ sb     $t6, 0x2A($s0)
/* 0C1C */ swc1   $f10, 0x1C($s0)
/* 0C20 */ lwc1   $f6, %lo(ro_8)($at)
/* 0C24 */ lw     $at, GOT_D_8008C958($gp)
/* 0C28 */ lwc1   $f10, 0x98($a2)
/* 0C2C */ lwc1   $f8, 0x0($at)
/* 0C30 */ lui    $at, 0x3F80
/* 0C34 */ mul.s  $f4, $f6, $f8
/* 0C38 */ mtc1   $at, $f8
/* 0C3C */ lui    $at, 0x3F80
/* 0C40 */ add.s  $f6, $f10, $f4
/* 0C44 */ swc1   $f6, 0x98($a2)
/* 0C48 */ lwc1   $f0, 0x98($a2)
/* 0C4C */ c.lt.s $f8, $f0
/* 0C50 */ nop
/* 0C54 */ bc1fl  .LC70
/* 0C58 */ lw     $ra, 0x2C($sp)
/* 0C5C */ mtc1   $at, $f10
/* 0C60 */ nop
/* 0C64 */ sub.s  $f4, $f0, $f10
/* 0C68 */ swc1   $f4, 0x98($a2)
/* 0C6C */ lw     $ra, 0x2C($sp)
.LC70:
/* 0C70 */ lw     $s0, 0x24($sp)
/* 0C74 */ addiu  $sp, $sp, 0x70
/* 0C78 */ jr     $ra
/* 0C7C */ nop

# export 2
glabel WL_LaserBeam_update
/* 0C80 */ sw     $a0, 0x0($sp)
/* 0C84 */ jr     $ra
/* 0C88 */ nop

# export 3
glabel WL_LaserBeam_print
/* 0C8C */ lui    $gp, 0x0
/* 0C90 */ ori    $gp, $gp, 0x0
/* 0C94 */ nop
/* 0C98 */ addiu  $sp, $sp, -0x70
/* 0C9C */ sw     $s2, 0x2C($sp)
/* 0CA0 */ sw     $s0, 0x24($sp)
/* 0CA4 */ or     $s0, $a0, $zero
/* 0CA8 */ or     $s2, $a1, $zero
/* 0CAC */ sw     $ra, 0x34($sp)
/* 0CB0 */ sw     $gp, 0x30($sp)
/* 0CB4 */ sw     $s1, 0x28($sp)
/* 0CB8 */ sw     $a2, 0x78($sp)
/* 0CBC */ sw     $a3, 0x7C($sp)
/* 0CC0 */ lw     $s1, 0xB8($s0)
/* 0CC4 */ lbu    $t6, 0x28($s1)
/* 0CC8 */ beql   $t6, $zero, .LF4C
/* 0CCC */ lw     $ra, 0x34($sp)
/* 0CD0 */ lwc1   $f4, 0xC($s0)
/* 0CD4 */ mtc1   $zero, $f16
/* 0CD8 */ or     $a0, $s2, $zero
/* 0CDC */ swc1   $f4, 0x50($sp)
/* 0CE0 */ lwc1   $f6, 0x10($s0)
/* 0CE4 */ lw     $a1, 0x78($sp)
/* 0CE8 */ addiu  $a2, $sp, 0x44
/* 0CEC */ swc1   $f6, 0x54($sp)
/* 0CF0 */ lwc1   $f8, 0x14($s0)
/* 0CF4 */ lui    $a3, 0x3F80
/* 0CF8 */ swc1   $f8, 0x58($sp)
/* 0CFC */ lh     $t7, 0x0($s0)
/* 0D00 */ sh     $t7, 0x44($sp)
/* 0D04 */ lh     $t8, 0x2($s0)
/* 0D08 */ sh     $t8, 0x46($sp)
/* 0D0C */ lh     $t9, 0x4($s0)
/* 0D10 */ sh     $t9, 0x48($sp)
/* 0D14 */ lw     $t9, GOT_func_800032C4($gp)
/* 0D18 */ lwc1   $f10, 0x20($s1)
/* 0D1C */ sw     $zero, 0x14($sp)
/* 0D20 */ swc1   $f16, 0x10($sp)
/* 0D24 */ jalr   $t9
/* 0D28 */ swc1   $f10, 0x4C($sp)
/* 0D2C */ lui    $at, 0x4100
/* 0D30 */ mtc1   $at, $f4
/* 0D34 */ lwc1   $f18, 0x98($s0)
/* 0D38 */ lui    $at, 0x4780
/* 0D3C */ mtc1   $at, $f8
/* 0D40 */ mul.s  $f6, $f18, $f4
/* 0D44 */ lw     $gp, 0x30($sp)
/* 0D48 */ addiu  $t5, $zero, 0xFF
/* 0D4C */ sw     $t5, 0x10($sp)
/* 0D50 */ lw     $t9, GOT_func_80041328($gp)
/* 0D54 */ or     $a0, $s2, $zero
/* 0D58 */ addiu  $a1, $zero, 0xFF
/* 0D5C */ mul.s  $f10, $f6, $f8
/* 0D60 */ addiu  $a2, $zero, 0xFF
/* 0D64 */ addiu  $a3, $zero, 0xFF
/* 0D68 */ trunc.w.s $f16, $f10
/* 0D6C */ mfc1   $t4, $f16
/* 0D70 */ jalr   $t9
/* 0D74 */ sw     $t4, 0x40($sp)
/* 0D78 */ lw     $gp, 0x30($sp)
/* 0D7C */ lw     $t6, 0x40($sp)
/* 0D80 */ lw     $a1, 0x0($s1)
/* 0D84 */ lw     $t9, GOT_func_8003E18C($gp)
/* 0D88 */ lui    $a3, 0x8000
/* 0D8C */ addiu  $t7, $zero, 0x1
/* 0D90 */ sw     $t7, 0x18($sp)
/* 0D94 */ ori    $a3, $a3, 0x7
/* 0D98 */ sw     $zero, 0x14($sp)
/* 0D9C */ or     $a0, $s2, $zero
/* 0DA0 */ or     $a2, $zero, $zero
/* 0DA4 */ jalr   $t9
/* 0DA8 */ sw     $t6, 0x10($sp)
/* 0DAC */ lw     $gp, 0x30($sp)
/* 0DB0 */ lw     $t8, 0x7C($sp)
/* 0DB4 */ lw     $s0, 0x80($sp)
/* 0DB8 */ lw     $t9, GOT_bcopy($gp)
/* 0DBC */ lw     $a0, GOT_data($gp)
/* 0DC0 */ lw     $v0, 0x0($t8)
/* 0DC4 */ lw     $a1, 0x0($s0)
/* 0DC8 */ addiu  $a2, $zero, 0x40
/* 0DCC */ addiu  $a0, $a0, %lo(data_8)
/* 0DD0 */ jalr   $t9
/* 0DD4 */ sw     $v0, 0x6C($sp)
/* 0DD8 */ lwc1   $f18, 0x8($s1)
/* 0DDC */ lwc1   $f6, 0x10($s1)
/* 0DE0 */ lwc1   $f10, 0x18($s1)
/* 0DE4 */ trunc.w.s $f4, $f18
/* 0DE8 */ lw     $v0, 0x6C($sp)
/* 0DEC */ lwc1   $f18, 0xC($s1)
/* 0DF0 */ trunc.w.s $f8, $f6
/* 0DF4 */ mfc1   $a0, $f4
/* 0DF8 */ lwc1   $f6, 0x14($s1)
/* 0DFC */ trunc.w.s $f16, $f10
/* 0E00 */ lwc1   $f10, 0x1C($s1)
/* 0E04 */ lw     $gp, 0x30($sp)
/* 0E08 */ sh     $a0, 0x0($v0)
/* 0E0C */ lb     $t6, 0x2A($s1)
/* 0E10 */ mfc1   $a1, $f8
/* 0E14 */ addiu  $v1, $zero, 0xFF
/* 0E18 */ mfc1   $t3, $f16
/* 0E1C */ addu   $t7, $a1, $t6
/* 0E20 */ sh     $t7, 0x2($v0)
/* 0E24 */ sb     $v1, 0xC($v0)
/* 0E28 */ sb     $v1, 0xD($v0)
/* 0E2C */ sb     $v1, 0xE($v0)
/* 0E30 */ sb     $v1, 0xF($v0)
/* 0E34 */ sh     $zero, 0xA($v0)
/* 0E38 */ sh     $zero, 0x8($v0)
/* 0E3C */ sh     $a0, 0x10($v0)
/* 0E40 */ sh     $t3, 0x4($v0)
/* 0E44 */ lb     $t8, 0x2A($s1)
/* 0E48 */ trunc.w.s $f4, $f18
/* 0E4C */ addiu  $t2, $zero, 0x400
/* 0E50 */ subu   $t9, $a1, $t8
/* 0E54 */ sh     $t9, 0x12($v0)
/* 0E58 */ mfc1   $a3, $f4
/* 0E5C */ sb     $v1, 0x1F($v0)
/* 0E60 */ sb     $v1, 0x1E($v0)
/* 0E64 */ sb     $v1, 0x1D($v0)
/* 0E68 */ sb     $v1, 0x1C($v0)
/* 0E6C */ sh     $t2, 0x1A($v0)
/* 0E70 */ sh     $zero, 0x18($v0)
/* 0E74 */ sh     $t3, 0x14($v0)
/* 0E78 */ sh     $a3, 0x20($v0)
/* 0E7C */ lb     $t3, 0x2A($s1)
/* 0E80 */ trunc.w.s $f8, $f6
/* 0E84 */ addiu  $a0, $zero, 0x1400
/* 0E88 */ sb     $v1, 0x2F($v0)
/* 0E8C */ trunc.w.s $f16, $f10
/* 0E90 */ mfc1   $t0, $f8
/* 0E94 */ sb     $v1, 0x2E($v0)
/* 0E98 */ sb     $v1, 0x2D($v0)
/* 0E9C */ mfc1   $t1, $f16
/* 0EA0 */ addu   $t4, $t0, $t3
/* 0EA4 */ sh     $t4, 0x22($v0)
/* 0EA8 */ sb     $v1, 0x2C($v0)
/* 0EAC */ sh     $a0, 0x28($v0)
/* 0EB0 */ sh     $zero, 0x2A($v0)
/* 0EB4 */ sh     $a3, 0x30($v0)
/* 0EB8 */ sh     $t1, 0x24($v0)
/* 0EBC */ lb     $t5, 0x2A($s1)
/* 0EC0 */ sb     $v1, 0x3F($v0)
/* 0EC4 */ sb     $v1, 0x3E($v0)
/* 0EC8 */ subu   $t6, $t0, $t5
/* 0ECC */ sh     $t6, 0x32($v0)
/* 0ED0 */ sb     $v1, 0x3D($v0)
/* 0ED4 */ sb     $v1, 0x3C($v0)
/* 0ED8 */ sh     $t2, 0x3A($v0)
/* 0EDC */ sh     $a0, 0x38($v0)
/* 0EE0 */ addiu  $v0, $v0, 0x40
/* 0EE4 */ sh     $t1, -0xC($v0)
/* 0EE8 */ lw     $a3, 0x0($s2)
/* 0EEC */ lui    $t8, 0x100
/* 0EF0 */ ori    $t8, $t8, 0x4008
/* 0EF4 */ addiu  $t7, $a3, 0x8
/* 0EF8 */ sw     $t7, 0x0($s2)
/* 0EFC */ sw     $t8, 0x0($a3)
/* 0F00 */ lw     $t9, 0x7C($sp)
/* 0F04 */ lui    $at, 0x8000
/* 0F08 */ or     $a0, $s2, $zero
/* 0F0C */ lw     $t3, 0x0($t9)
/* 0F10 */ addu   $t4, $t3, $at
/* 0F14 */ sw     $t4, 0x4($a3)
/* 0F18 */ lw     $t9, GOT_func_800418E8($gp)
/* 0F1C */ lw     $a1, 0x0($s0)
/* 0F20 */ sw     $v0, 0x6C($sp)
/* 0F24 */ jalr   $t9
/* 0F28 */ addiu  $a2, $zero, 0x2
/* 0F2C */ lw     $t5, 0x0($s0)
/* 0F30 */ lw     $v0, 0x6C($sp)
/* 0F34 */ lw     $gp, 0x30($sp)
/* 0F38 */ addiu  $t6, $t5, 0x40
/* 0F3C */ sw     $t6, 0x0($s0)
/* 0F40 */ lw     $t7, 0x7C($sp)
/* 0F44 */ sw     $v0, 0x0($t7)
/* 0F48 */ lw     $ra, 0x34($sp)
.LF4C:
/* 0F4C */ lw     $s0, 0x24($sp)
/* 0F50 */ lw     $s1, 0x28($sp)
/* 0F54 */ lw     $s2, 0x2C($sp)
/* 0F58 */ jr     $ra
/* 0F5C */ addiu  $sp, $sp, 0x70

# export 4
glabel WL_LaserBeam_free
/* 0F60 */ lui    $gp, 0x0
/* 0F64 */ ori    $gp, $gp, 0x0
/* 0F68 */ nop
/* 0F6C */ addiu  $sp, $sp, -0x28
/* 0F70 */ sw     $ra, 0x1C($sp)
/* 0F74 */ sw     $gp, 0x18($sp)
/* 0F78 */ sw     $a1, 0x2C($sp)
/* 0F7C */ or     $a2, $a0, $zero
/* 0F80 */ lw     $t6, 0xB8($a2)
/* 0F84 */ sw     $t6, 0x24($sp)
/* 0F88 */ lw     $a1, 0x4($t6)
/* 0F8C */ beqz   $a1, .LFBC
/* 0F90 */ nop
/* 0F94 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 0F98 */ sw     $a2, 0x28($sp)
/* 0F9C */ or     $a0, $a1, $zero
/* 0FA0 */ lw     $t8, 0x0($t8)
/* 0FA4 */ lw     $t9, 0x0($t8)
/* 0FA8 */ lw     $t9, 0x1C($t9)  # D_8008C9A4[6]
/* 0FAC */ jalr   $t9
/* 0FB0 */ nop
/* 0FB4 */ lw     $gp, 0x18($sp)
/* 0FB8 */ lw     $a2, 0x28($sp)
.LFBC:
/* 0FBC */ lw     $t0, GOT_D_8008C9B8($gp)
/* 0FC0 */ or     $a0, $a2, $zero
/* 0FC4 */ lw     $t0, 0x0($t0)
/* 0FC8 */ lw     $t1, 0x0($t0)
/* 0FCC */ lw     $t9, 0x18($t1)  # D_8008C9B8[5]
/* 0FD0 */ jalr   $t9
/* 0FD4 */ nop
/* 0FD8 */ lw     $gp, 0x18($sp)
/* 0FDC */ lw     $t9, GOT_dllFree($gp)
/* 0FE0 */ lw     $a0, GOT_data($gp)
/* 0FE4 */ jalr   $t9
/* 0FE8 */ lw     $a0, %lo(data_0)($a0)
/* 0FEC */ lw     $t2, 0x24($sp)
/* 0FF0 */ lw     $gp, 0x18($sp)
/* 0FF4 */ lw     $a0, 0x0($t2)
/* 0FF8 */ beql   $a0, $zero, .L1014
/* 0FFC */ lw     $t3, 0x24($sp)
/* 1000 */ lw     $t9, GOT_func_8003DA40($gp)
/* 1004 */ jalr   $t9
/* 1008 */ nop
/* 100C */ lw     $gp, 0x18($sp)
/* 1010 */ lw     $t3, 0x24($sp)
.L1014:
/* 1014 */ sw     $zero, 0x0($t3)
/* 1018 */ lw     $ra, 0x1C($sp)
/* 101C */ jr     $ra
/* 1020 */ addiu  $sp, $sp, 0x28

# export 5
glabel WL_LaserBeam_getModelFlags
/* 1024 */ sw     $a0, 0x0($sp)
/* 1028 */ or     $v0, $zero, $zero
/* 102C */ jr     $ra
/* 1030 */ nop

# export 6
glabel WL_LaserBeam_getStateSize
/* 1034 */ sw     $a0, 0x0($sp)
/* 1038 */ sw     $a1, 0x4($sp)
/* 103C */ addiu  $v0, $zero, 0x50
/* 1040 */ jr     $ra
/* 1044 */ nop
/* 1048 */ nop
/* 104C */ nop

dll_rodata
ro_0:
    .word 0x3B2A64C3  # 0.0026f
ro_4:
    .word 0x3D54FDF4  # 0.052f
ro_8:
    .word 0x3D23D70A  # 0.04f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
data_8:
    .word 0x40000103  # 2.00006f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40000302  # 2.00018f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
