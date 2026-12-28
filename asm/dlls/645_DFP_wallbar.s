# DLL 645 (id 0x81B4): DFP_wallbar (objects: DFP_wallbar)
# text 0x5C0, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFP_wallbar_ctor
dll_dtor   DFP_wallbar_dtor
dll_export DFP_wallbar_setup  # 0
dll_export DFP_wallbar_control  # 1
dll_export DFP_wallbar_update  # 2
dll_export DFP_wallbar_print  # 3
dll_export DFP_wallbar_free  # 4
dll_export DFP_wallbar_getModelFlags  # 5
dll_export DFP_wallbar_getStateSize  # 6
dll_header_end

dll_got
got_import objGetList, 0x10
got_import bitTableGet, 0x14
got_import objSetModelNo, 0x18
got_import gDLL_expgfx, 0x1C
dll_gp_relocs
    .word DFP_wallbar_setup
    .word DFP_wallbar_control
    .word DFP_wallbar_update
    .word DFP_wallbar_free
dll_data_relocs
dll_got_end

dll_text

glabel DFP_wallbar_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_wallbar_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_wallbar_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lb     $t6, 0x18($a1)
/* 002C */ lw     $t8, GOT_text($gp)
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ lwc1   $f4, 0x10($a0)
/* 0038 */ sll    $t7, $t6, 8
/* 003C */ addiu  $t8, $t8, %lo(DFP_wallbar_emptySeqCallback)
/* 0040 */ sh     $t7, 0x0($a0)
/* 0044 */ sw     $t8, 0xBC($a0)
/* 0048 */ swc1   $f4, 0x0($v0)
/* 004C */ lb     $t9, 0x19($a1)
/* 0050 */ sb     $t9, 0x4($v0)
/* 0054 */ lh     $v1, 0x1C($a1)
/* 0058 */ beql   $v1, $zero, .L88
/* 005C */ lh     $v0, 0x1A($a1)
/* 0060 */ mtc1   $v1, $f6
/* 0064 */ lui    $at, 0x447A
/* 0068 */ mtc1   $at, $f10
/* 006C */ cvt.s.w $f8, $f6
/* 0070 */ lui    $at, 0x3F80
/* 0074 */ mtc1   $at, $f18
/* 0078 */ div.s  $f16, $f8, $f10
/* 007C */ div.s  $f4, $f18, $f16
/* 0080 */ swc1   $f4, 0x8($a0)
/* 0084 */ lh     $v0, 0x1A($a1)
.L88:
/* 0088 */ beql   $v0, $zero, .L98
/* 008C */ lhu    $t0, 0xB0($a0)
/* 0090 */ sh     $v0, 0x4($a0)
/* 0094 */ lhu    $t0, 0xB0($a0)
.L98:
/* 0098 */ ori    $t1, $t0, 0x4000
/* 009C */ sh     $t1, 0xB0($a0)
/* 00A0 */ jr     $ra
/* 00A4 */ nop

# export 1
glabel DFP_wallbar_control
/* 00A8 */ lui    $gp, 0x0
/* 00AC */ ori    $gp, $gp, 0x0
/* 00B0 */ nop
/* 00B4 */ lw     $t1, GOT_data($gp)
/* 00B8 */ addiu  $sp, $sp, -0x40
/* 00BC */ sw     $ra, 0x1C($sp)
/* 00C0 */ sw     $gp, 0x18($sp)
/* 00C4 */ or     $a3, $a0, $zero
/* 00C8 */ addiu  $t1, $t1, %lo(data_0)
/* 00CC */ lw     $t6, 0x4C($a3)
/* 00D0 */ lw     $a2, 0x0($t1)
/* 00D4 */ sw     $t6, 0x3C($sp)
/* 00D8 */ beqz   $a2, .LF8
/* 00DC */ lw     $t0, 0xB8($a3)
/* 00E0 */ lh     $t7, 0x6($a2)
/* 00E4 */ andi   $t8, $t7, 0x40
/* 00E8 */ beqz   $t8, .LF8
/* 00EC */ nop
/* 00F0 */ b      .L4C4
/* 00F4 */ sw     $zero, 0x0($t1)
.LF8:
/* 00F8 */ bnez   $a2, .L180
/* 00FC */ addiu  $a0, $sp, 0x2C
/* 0100 */ lw     $t9, GOT_objGetList($gp)
/* 0104 */ addiu  $a1, $sp, 0x28
/* 0108 */ sw     $a3, 0x40($sp)
/* 010C */ jalr   $t9
/* 0110 */ sw     $t0, 0x38($sp)
/* 0114 */ lw     $gp, 0x18($sp)
/* 0118 */ lw     $v1, 0x2C($sp)
/* 011C */ lw     $t9, 0x28($sp)
/* 0120 */ lw     $t1, GOT_data($gp)
/* 0124 */ lw     $a3, 0x40($sp)
/* 0128 */ slt    $at, $v1, $t9
/* 012C */ lw     $t0, 0x38($sp)
/* 0130 */ beqz   $at, .L174
/* 0134 */ addiu  $t1, $t1, %lo(data_0)
/* 0138 */ addiu  $a1, $zero, 0x431
/* 013C */ sll    $t2, $v1, 2
.L140:
/* 0140 */ addu   $t3, $v0, $t2
/* 0144 */ lw     $a0, 0x0($t3)
/* 0148 */ lh     $t4, 0x46($a0)
/* 014C */ bnel   $a1, $t4, .L164
/* 0150 */ lw     $t5, 0x28($sp)
/* 0154 */ lw     $at, GOT_data($gp)
/* 0158 */ lw     $v1, 0x28($sp)
/* 015C */ sw     $a0, %lo(data_0)($at)
/* 0160 */ lw     $t5, 0x28($sp)
.L164:
/* 0164 */ addiu  $v1, $v1, 0x1
/* 0168 */ slt    $at, $v1, $t5
/* 016C */ bnel   $at, $zero, .L140
/* 0170 */ sll    $t2, $v1, 2
.L174:
/* 0174 */ lw     $a2, 0x0($t1)
/* 0178 */ beql   $a2, $zero, .L4C8
/* 017C */ lw     $ra, 0x1C($sp)
.L180:
/* 0180 */ sw     $a3, 0x40($sp)
/* 0184 */ sw     $t0, 0x38($sp)
/* 0188 */ lw     $t6, 0x68($a2)
/* 018C */ lw     $a1, GOT_data($gp)
/* 0190 */ or     $a0, $a2, $zero
/* 0194 */ lw     $t7, 0x0($t6)
/* 0198 */ addiu  $a1, $a1, %lo(data_4)
/* 019C */ lw     $t9, 0x20($t7)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x18($sp)
/* 01AC */ addiu  $a0, $zero, 0x5E4
/* 01B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lw     $gp, 0x18($sp)
/* 01C0 */ lw     $a3, 0x40($sp)
/* 01C4 */ bnez   $v0, .L1D4
/* 01C8 */ lw     $t0, 0x38($sp)
/* 01CC */ b      .L1EC
/* 01D0 */ sb     $zero, 0x5($t0)
.L1D4:
/* 01D4 */ lw     $t2, GOT_data($gp)
/* 01D8 */ lbu    $t8, 0x4($t0)
/* 01DC */ addiu  $t2, $t2, %lo(data_4)
/* 01E0 */ addu   $t3, $t8, $t2
/* 01E4 */ lbu    $t4, 0x0($t3)
/* 01E8 */ sb     $t4, 0x5($t0)
.L1EC:
/* 01EC */ lbu    $t5, 0x5($t0)
/* 01F0 */ sltiu  $at, $t5, 0x5
/* 01F4 */ beql   $at, $zero, .L45C
/* 01F8 */ lb     $t6, 0xAD($a3)
/* 01FC */ lw     $at, GOT_ro($gp)
/* 0200 */ sll    $t5, $t5, 2
/* 0204 */ addu   $at, $at, $t5
/* 0208 */ lw     $t5, %lo(jtbl_0)($at)
/* 020C */ addu   $t5, $t5, $gp
/* 0210 */ jr     $t5
/* 0214 */ nop
.L218:
/* 0218 */ lb     $t6, 0xAD($a3)
/* 021C */ beql   $t6, $zero, .L244
/* 0220 */ lw     $t7, 0x3C($sp)
/* 0224 */ lw     $t9, GOT_objSetModelNo($gp)
/* 0228 */ or     $a0, $a3, $zero
/* 022C */ or     $a1, $zero, $zero
/* 0230 */ jalr   $t9
/* 0234 */ sw     $a3, 0x40($sp)
/* 0238 */ lw     $gp, 0x18($sp)
/* 023C */ lw     $a3, 0x40($sp)
/* 0240 */ lw     $t7, 0x3C($sp)
.L244:
/* 0244 */ lh     $v0, 0x1C($t7)
/* 0248 */ beql   $v0, $zero, .L4C8
/* 024C */ lw     $ra, 0x1C($sp)
/* 0250 */ mtc1   $v0, $f4
/* 0254 */ lui    $at, 0x447A
/* 0258 */ mtc1   $at, $f8
/* 025C */ cvt.s.w $f6, $f4
/* 0260 */ lui    $at, 0x3F80
/* 0264 */ mtc1   $at, $f16
/* 0268 */ div.s  $f10, $f6, $f8
/* 026C */ div.s  $f18, $f16, $f10
/* 0270 */ b      .L4C4
/* 0274 */ swc1   $f18, 0x8($a3)
.L278:
/* 0278 */ lb     $t9, 0xAD($a3)
/* 027C */ addiu  $at, $zero, 0x1
/* 0280 */ beql   $t9, $at, .L2A8
/* 0284 */ lw     $t8, 0x3C($sp)
/* 0288 */ lw     $t9, GOT_objSetModelNo($gp)
/* 028C */ or     $a0, $a3, $zero
/* 0290 */ addiu  $a1, $zero, 0x1
/* 0294 */ jalr   $t9
/* 0298 */ sw     $a3, 0x40($sp)
/* 029C */ lw     $gp, 0x18($sp)
/* 02A0 */ lw     $a3, 0x40($sp)
/* 02A4 */ lw     $t8, 0x3C($sp)
.L2A8:
/* 02A8 */ lh     $v0, 0x1C($t8)
/* 02AC */ beql   $v0, $zero, .L2DC
/* 02B0 */ lh     $t2, 0x4($a3)
/* 02B4 */ mtc1   $v0, $f4
/* 02B8 */ lui    $at, 0x447A
/* 02BC */ mtc1   $at, $f8
/* 02C0 */ cvt.s.w $f6, $f4
/* 02C4 */ lui    $at, 0x3F80
/* 02C8 */ mtc1   $at, $f10
/* 02CC */ div.s  $f16, $f6, $f8
/* 02D0 */ div.s  $f18, $f10, $f16
/* 02D4 */ swc1   $f18, 0x8($a3)
/* 02D8 */ lh     $t2, 0x4($a3)
.L2DC:
/* 02DC */ beql   $t2, $zero, .L4C8
/* 02E0 */ lw     $ra, 0x1C($sp)
/* 02E4 */ b      .L4C4
/* 02E8 */ sh     $zero, 0x4($a3)
.L2EC:
/* 02EC */ lb     $t3, 0xAD($a3)
/* 02F0 */ addiu  $at, $zero, 0x2
/* 02F4 */ beql   $t3, $at, .L31C
/* 02F8 */ lw     $t4, 0x3C($sp)
/* 02FC */ lw     $t9, GOT_objSetModelNo($gp)
/* 0300 */ or     $a0, $a3, $zero
/* 0304 */ addiu  $a1, $zero, 0x2
/* 0308 */ jalr   $t9
/* 030C */ sw     $a3, 0x40($sp)
/* 0310 */ lw     $gp, 0x18($sp)
/* 0314 */ lw     $a3, 0x40($sp)
/* 0318 */ lw     $t4, 0x3C($sp)
.L31C:
/* 031C */ lh     $v0, 0x1C($t4)
/* 0320 */ beql   $v0, $zero, .L350
/* 0324 */ lh     $t5, 0x4($a3)
/* 0328 */ mtc1   $v0, $f4
/* 032C */ lui    $at, 0x447A
/* 0330 */ mtc1   $at, $f8
/* 0334 */ cvt.s.w $f6, $f4
/* 0338 */ lui    $at, 0x3F80
/* 033C */ mtc1   $at, $f16
/* 0340 */ div.s  $f10, $f6, $f8
/* 0344 */ div.s  $f18, $f16, $f10
/* 0348 */ swc1   $f18, 0x8($a3)
/* 034C */ lh     $t5, 0x4($a3)
.L350:
/* 0350 */ beql   $t5, $zero, .L4C8
/* 0354 */ lw     $ra, 0x1C($sp)
/* 0358 */ b      .L4C4
/* 035C */ sh     $zero, 0x4($a3)
.L360:
/* 0360 */ lb     $t6, 0xAD($a3)
/* 0364 */ addiu  $at, $zero, 0x2
/* 0368 */ beql   $t6, $at, .L390
/* 036C */ lw     $t7, 0x3C($sp)
/* 0370 */ lw     $t9, GOT_objSetModelNo($gp)
/* 0374 */ or     $a0, $a3, $zero
/* 0378 */ addiu  $a1, $zero, 0x2
/* 037C */ jalr   $t9
/* 0380 */ sw     $a3, 0x40($sp)
/* 0384 */ lw     $gp, 0x18($sp)
/* 0388 */ lw     $a3, 0x40($sp)
/* 038C */ lw     $t7, 0x3C($sp)
.L390:
/* 0390 */ addiu  $t8, $zero, 0x7FFF
/* 0394 */ lh     $v0, 0x1C($t7)
/* 0398 */ beql   $v0, $zero, .L3C8
/* 039C */ lh     $t9, 0x4($a3)
/* 03A0 */ mtc1   $v0, $f4
/* 03A4 */ lui    $at, 0x447A
/* 03A8 */ mtc1   $at, $f8
/* 03AC */ cvt.s.w $f6, $f4
/* 03B0 */ lui    $at, 0x3F80
/* 03B4 */ mtc1   $at, $f10
/* 03B8 */ div.s  $f16, $f6, $f8
/* 03BC */ div.s  $f18, $f10, $f16
/* 03C0 */ swc1   $f18, 0x8($a3)
/* 03C4 */ lh     $t9, 0x4($a3)
.L3C8:
/* 03C8 */ addiu  $at, $zero, 0x3FFF
/* 03CC */ beql   $t9, $at, .L4C8
/* 03D0 */ lw     $ra, 0x1C($sp)
/* 03D4 */ b      .L4C4
/* 03D8 */ sh     $t8, 0x4($a3)
.L3DC:
/* 03DC */ lb     $t2, 0xAD($a3)
/* 03E0 */ addiu  $at, $zero, 0x1
/* 03E4 */ beql   $t2, $at, .L40C
/* 03E8 */ lw     $t3, 0x3C($sp)
/* 03EC */ lw     $t9, GOT_objSetModelNo($gp)
/* 03F0 */ or     $a0, $a3, $zero
/* 03F4 */ addiu  $a1, $zero, 0x1
/* 03F8 */ jalr   $t9
/* 03FC */ sw     $a3, 0x40($sp)
/* 0400 */ lw     $gp, 0x18($sp)
/* 0404 */ lw     $a3, 0x40($sp)
/* 0408 */ lw     $t3, 0x3C($sp)
.L40C:
/* 040C */ addiu  $t5, $zero, 0x7FFF
/* 0410 */ lh     $v0, 0x1C($t3)
/* 0414 */ beql   $v0, $zero, .L444
/* 0418 */ lh     $t4, 0x4($a3)
/* 041C */ mtc1   $v0, $f4
/* 0420 */ lui    $at, 0x447A
/* 0424 */ mtc1   $at, $f8
/* 0428 */ cvt.s.w $f6, $f4
/* 042C */ lui    $at, 0x3F80
/* 0430 */ mtc1   $at, $f16
/* 0434 */ div.s  $f10, $f6, $f8
/* 0438 */ div.s  $f18, $f16, $f10
/* 043C */ swc1   $f18, 0x8($a3)
/* 0440 */ lh     $t4, 0x4($a3)
.L444:
/* 0444 */ addiu  $at, $zero, 0x3FFF
/* 0448 */ beql   $t4, $at, .L4C8
/* 044C */ lw     $ra, 0x1C($sp)
/* 0450 */ b      .L4C4
/* 0454 */ sh     $t5, 0x4($a3)
/* 0458 */ lb     $t6, 0xAD($a3)
.L45C:
/* 045C */ beql   $t6, $zero, .L484
/* 0460 */ lw     $t7, 0x3C($sp)
/* 0464 */ lw     $t9, GOT_objSetModelNo($gp)
/* 0468 */ or     $a0, $a3, $zero
/* 046C */ or     $a1, $zero, $zero
/* 0470 */ jalr   $t9
/* 0474 */ sw     $a3, 0x40($sp)
/* 0478 */ lw     $gp, 0x18($sp)
/* 047C */ lw     $a3, 0x40($sp)
/* 0480 */ lw     $t7, 0x3C($sp)
.L484:
/* 0484 */ lh     $v0, 0x1C($t7)
/* 0488 */ beql   $v0, $zero, .L4B8
/* 048C */ lh     $t9, 0x4($a3)
/* 0490 */ mtc1   $v0, $f4
/* 0494 */ lui    $at, 0x447A
/* 0498 */ mtc1   $at, $f8
/* 049C */ cvt.s.w $f6, $f4
/* 04A0 */ lui    $at, 0x3F80
/* 04A4 */ mtc1   $at, $f10
/* 04A8 */ div.s  $f16, $f6, $f8
/* 04AC */ div.s  $f18, $f10, $f16
/* 04B0 */ swc1   $f18, 0x8($a3)
/* 04B4 */ lh     $t9, 0x4($a3)
.L4B8:
/* 04B8 */ beql   $t9, $zero, .L4C8
/* 04BC */ lw     $ra, 0x1C($sp)
/* 04C0 */ sh     $zero, 0x4($a3)
.L4C4:
/* 04C4 */ lw     $ra, 0x1C($sp)
.L4C8:
/* 04C8 */ addiu  $sp, $sp, 0x40
/* 04CC */ jr     $ra
/* 04D0 */ nop

# export 2
glabel DFP_wallbar_update
/* 04D4 */ lui    $gp, 0x0
/* 04D8 */ ori    $gp, $gp, 0x0
/* 04DC */ nop
/* 04E0 */ lw     $v1, GOT_data($gp)
/* 04E4 */ sw     $a0, 0x0($sp)
/* 04E8 */ addiu  $v1, $v1, %lo(data_0)
/* 04EC */ lw     $v0, 0x0($v1)
/* 04F0 */ beqz   $v0, .L50C
/* 04F4 */ nop
/* 04F8 */ lh     $t6, 0x6($v0)
/* 04FC */ andi   $t7, $t6, 0x40
/* 0500 */ beqz   $t7, .L50C
/* 0504 */ nop
/* 0508 */ sw     $zero, 0x0($v1)
.L50C:
/* 050C */ jr     $ra
/* 0510 */ nop

# export 3
glabel DFP_wallbar_print
/* 0514 */ sw     $a0, 0x0($sp)
/* 0518 */ sw     $a1, 0x4($sp)
/* 051C */ sw     $a2, 0x8($sp)
/* 0520 */ sw     $a3, 0xC($sp)
/* 0524 */ jr     $ra
/* 0528 */ nop

# export 4
glabel DFP_wallbar_free
/* 052C */ lui    $gp, 0x0
/* 0530 */ ori    $gp, $gp, 0x0
/* 0534 */ nop
/* 0538 */ addiu  $sp, $sp, -0x20
/* 053C */ sw     $ra, 0x1C($sp)
/* 0540 */ sw     $gp, 0x18($sp)
/* 0544 */ sw     $a1, 0x24($sp)
/* 0548 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 054C */ lw     $t6, 0x0($t6)
/* 0550 */ lw     $t7, 0x0($t6)
/* 0554 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ lw     $gp, 0x18($sp)
/* 0564 */ lw     $ra, 0x1C($sp)
/* 0568 */ addiu  $sp, $sp, 0x20
/* 056C */ jr     $ra
/* 0570 */ nop

# export 5
glabel DFP_wallbar_getModelFlags
/* 0574 */ sw     $a0, 0x0($sp)
/* 0578 */ or     $v0, $zero, $zero
/* 057C */ jr     $ra
/* 0580 */ nop

# export 6
glabel DFP_wallbar_getStateSize
/* 0584 */ sw     $a0, 0x0($sp)
/* 0588 */ sw     $a1, 0x4($sp)
/* 058C */ addiu  $v0, $zero, 0x8
/* 0590 */ jr     $ra
/* 0594 */ nop

# same code as dll335_func_B48
glabel DFP_wallbar_emptySeqCallback
/* 0598 */ sw     $a0, 0x0($sp)
/* 059C */ sw     $a1, 0x4($sp)
/* 05A0 */ sw     $a2, 0x8($sp)
/* 05A4 */ sw     $a3, 0xC($sp)
/* 05A8 */ or     $v0, $zero, $zero
/* 05AC */ jr     $ra
/* 05B0 */ nop
/* 05B4 */ nop
/* 05B8 */ nop
/* 05BC */ nop

dll_rodata
jtbl_0:
    .gpword .L218
    .gpword .L278
    .gpword .L2EC
    .gpword .L360
    .gpword .L3DC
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
