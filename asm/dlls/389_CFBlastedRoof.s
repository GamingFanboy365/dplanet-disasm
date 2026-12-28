# DLL 389 (id 0x80B4): CFBlastedRoof (objects: CFBlastedRoof, CFBlastedWall, CFBlastedTunnel, DRBlastedWall)
# text 0x570, rodata 0x70, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CFBlastedRoof_ctor
dll_dtor   CFBlastedRoof_dtor
dll_export CFBlastedRoof_setup  # 0
dll_export CFBlastedRoof_control  # 1
dll_export CFBlastedRoof_update  # 2
dll_export CFBlastedRoof_print  # 3
dll_export CFBlastedRoof_free  # 4
dll_export CFBlastedRoof_getModelFlags  # 5
dll_export CFBlastedRoof_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023A00, 0x10
got_import bitTableGet, 0x14
got_import objSetModelNo, 0x18
got_import bitTableSet, 0x1C
got_import objDrawModel, 0x20
got_import trackFindBlock, 0x24
got_import trackGetBlockByIndex, 0x28
dll_gp_relocs
    .word CFBlastedRoof_setup
    .word CFBlastedRoof_control
    .word CFBlastedRoof_print
    .word CFBlastedRoof_hideBlockShapes
dll_data_relocs
dll_got_end

dll_text

glabel CFBlastedRoof_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFBlastedRoof_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFBlastedRoof_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ or     $s1, $a0, $zero
/* 0034 */ or     $s2, $a1, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s0, 0x14($sp)
/* 0044 */ sw     $a2, 0x30($sp)
/* 0048 */ lw     $s0, 0xB8($s1)
/* 004C */ or     $a0, $s1, $zero
/* 0050 */ addiu  $a1, $zero, 0x51
/* 0054 */ sw     $zero, 0x0($s0)
/* 0058 */ lw     $t9, GOT_func_80023A00($gp)
/* 005C */ jalr   $t9
/* 0060 */ nop
/* 0064 */ lw     $v0, 0x54($s1)
/* 0068 */ lw     $gp, 0x20($sp)
/* 006C */ addiu  $at, $zero, -0x1
/* 0070 */ lh     $t6, 0x58($v0)
/* 0074 */ ori    $t7, $t6, 0x1
/* 0078 */ sh     $t7, 0x58($v0)
/* 007C */ lh     $t8, 0x1A($s2)
/* 0080 */ sb     $t8, 0x4($s0)
/* 0084 */ lh     $a0, 0x20($s2)
/* 0088 */ beq    $a0, $at, .LC4
/* 008C */ nop
/* 0090 */ lw     $t9, GOT_bitTableGet($gp)
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x20($sp)
/* 00A0 */ andi   $t9, $v0, 0xFF
/* 00A4 */ beqz   $t9, .LC4
/* 00A8 */ sb     $v0, 0x5($s0)
/* 00AC */ lw     $t9, GOT_objSetModelNo($gp)
/* 00B0 */ or     $a0, $s1, $zero
/* 00B4 */ andi   $a1, $v0, 0xFF
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $gp, 0x20($sp)
.LC4:
/* 00C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 00C8 */ addiu  $a0, $zero, 0x2DE
/* 00CC */ addiu  $a1, $zero, 0x1
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lb     $t0, 0x18($s2)
/* 00DC */ lw     $gp, 0x20($sp)
/* 00E0 */ sll    $t1, $t0, 8
/* 00E4 */ sh     $t1, 0x0($s1)
/* 00E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00EC */ lh     $a0, 0x1E($s2)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ beqz   $v0, .L120
/* 00FC */ lw     $gp, 0x20($sp)
/* 0100 */ lw     $t9, GOT_text($gp)
/* 0104 */ or     $a0, $s1, $zero
/* 0108 */ lh     $a1, 0x1C($s2)
/* 010C */ addiu  $t9, $t9, %lo(CFBlastedRoof_hideBlockShapes)
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x20($sp)
/* 011C */ sw     $v0, 0x0($s0)
.L120:
/* 0120 */ lw     $ra, 0x24($sp)
/* 0124 */ lw     $s0, 0x14($sp)
/* 0128 */ lw     $s1, 0x18($sp)
/* 012C */ lw     $s2, 0x1C($sp)
/* 0130 */ jr     $ra
/* 0134 */ addiu  $sp, $sp, 0x28

# export 1
glabel CFBlastedRoof_control
/* 0138 */ lui    $gp, 0x0
/* 013C */ ori    $gp, $gp, 0x0
/* 0140 */ nop
/* 0144 */ addiu  $sp, $sp, -0x40
/* 0148 */ sw     $s2, 0x1C($sp)
/* 014C */ or     $s2, $a0, $zero
/* 0150 */ sw     $ra, 0x3C($sp)
/* 0154 */ sw     $fp, 0x38($sp)
/* 0158 */ sw     $gp, 0x34($sp)
/* 015C */ sw     $s7, 0x30($sp)
/* 0160 */ sw     $s6, 0x2C($sp)
/* 0164 */ sw     $s5, 0x28($sp)
/* 0168 */ sw     $s4, 0x24($sp)
/* 016C */ sw     $s3, 0x20($sp)
/* 0170 */ sw     $s1, 0x18($sp)
/* 0174 */ sw     $s0, 0x14($sp)
/* 0178 */ lw     $s1, 0xB8($s2)
/* 017C */ lw     $s4, 0x4C($s2)
/* 0180 */ lw     $t6, 0x0($s1)
/* 0184 */ lh     $s7, 0x1A($s4)
/* 0188 */ bnel   $t6, $zero, .L3AC
/* 018C */ lw     $ra, 0x3C($sp)
/* 0190 */ lw     $t9, GOT_bitTableGet($gp)
/* 0194 */ lh     $a0, 0x1E($s4)
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ beqz   $v0, .L1CC
/* 01A4 */ lw     $gp, 0x34($sp)
/* 01A8 */ lw     $t9, GOT_text($gp)
/* 01AC */ or     $a0, $s2, $zero
/* 01B0 */ lh     $a1, 0x1C($s4)
/* 01B4 */ addiu  $t9, $t9, %lo(CFBlastedRoof_hideBlockShapes)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x34($sp)
/* 01C4 */ b      .L3A8
/* 01C8 */ sw     $v0, 0x0($s1)
.L1CC:
/* 01CC */ lw     $a1, 0x54($s2)
/* 01D0 */ or     $s3, $zero, $zero
/* 01D4 */ or     $s5, $zero, $zero
/* 01D8 */ lb     $t0, 0x62($a1)
/* 01DC */ blezl  $t0, .L3AC
/* 01E0 */ lw     $ra, 0x3C($sp)
/* 01E4 */ lw     $s0, GOT_bss($gp)
/* 01E8 */ addiu  $fp, $zero, -0x1
/* 01EC */ addiu  $s6, $zero, 0x5
/* 01F0 */ addiu  $s0, $s0, %lo(bss_0)
.L1F4:
/* 01F4 */ addu   $t7, $a1, $s3
/* 01F8 */ lb     $v0, 0x66($t7)
/* 01FC */ addu   $t8, $a1, $s5
/* 0200 */ lw     $a3, 0x6C($t8)
/* 0204 */ bne    $v0, $s6, .L398
/* 0208 */ or     $a0, $zero, $zero
/* 020C */ bnez   $s7, .L230
/* 0210 */ nop
/* 0214 */ lw     $t9, GOT_bitTableSet($gp)
/* 0218 */ lh     $a0, 0x1E($s4)
/* 021C */ addiu  $a1, $zero, 0x1
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ b      .L3A8
/* 022C */ lw     $gp, 0x34($sp)
.L230:
/* 0230 */ bne    $v0, $s6, .L270
/* 0234 */ nop
/* 0238 */ lbu    $a2, 0x5($s1)
/* 023C */ or     $v0, $zero, $zero
/* 0240 */ beqz   $a2, .L270
/* 0244 */ nop
/* 0248 */ sll    $t9, $v0, 2
.L24C:
/* 024C */ addu   $t1, $s0, $t9
/* 0250 */ lw     $t2, 0x0($t1)
/* 0254 */ addiu  $v0, $v0, 0x1
/* 0258 */ bne    $a3, $t2, .L268
/* 025C */ nop
/* 0260 */ or     $v0, $a2, $zero
/* 0264 */ addiu  $a0, $zero, 0x1
.L268:
/* 0268 */ bnel   $v0, $a2, .L24C
/* 026C */ sll    $t9, $v0, 2
.L270:
/* 0270 */ bnel   $a0, $zero, .L39C
/* 0274 */ addiu  $s3, $s3, 0x1
/* 0278 */ lbu    $t3, 0x5($s1)
/* 027C */ or     $a1, $zero, $zero
/* 0280 */ sll    $t4, $t3, 2
/* 0284 */ addu   $t5, $s0, $t4
/* 0288 */ sw     $a3, 0x0($t5)
/* 028C */ lw     $t9, GOT_bitTableSet($gp)
/* 0290 */ lbu    $a0, 0x5($s1)
/* 0294 */ jalr   $t9
/* 0298 */ addiu  $a0, $a0, 0x2DE
/* 029C */ lw     $gp, 0x34($sp)
/* 02A0 */ lbu    $a0, 0x5($s1)
/* 02A4 */ addiu  $a1, $zero, 0x1
/* 02A8 */ lw     $t9, GOT_bitTableSet($gp)
/* 02AC */ addiu  $a0, $a0, 0x2DF
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lh     $a0, 0x20($s4)
/* 02BC */ lw     $gp, 0x34($sp)
/* 02C0 */ beq    $fp, $a0, .L2DC
/* 02C4 */ nop
/* 02C8 */ lw     $t9, GOT_bitTableSet($gp)
/* 02CC */ lbu    $a1, 0x5($s1)
/* 02D0 */ jalr   $t9
/* 02D4 */ addiu  $a1, $a1, 0x1
/* 02D8 */ lw     $gp, 0x34($sp)
.L2DC:
/* 02DC */ lw     $at, GOT_data($gp)
/* 02E0 */ addiu  $t6, $zero, 0x12C
/* 02E4 */ sw     $t6, %lo(data_0)($at)
/* 02E8 */ lbu    $v0, 0x5($s1)
/* 02EC */ slt    $at, $v0, $s7
/* 02F0 */ bnez   $at, .L370
/* 02F4 */ or     $a2, $v0, $zero
/* 02F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 02FC */ addiu  $a0, $a2, 0x2DF
/* 0300 */ or     $a1, $zero, $zero
/* 0304 */ jalr   $t9
/* 0308 */ nop
/* 030C */ lw     $gp, 0x34($sp)
/* 0310 */ lh     $a0, 0x1E($s4)
/* 0314 */ addiu  $a1, $zero, 0x1
/* 0318 */ lw     $t9, GOT_bitTableSet($gp)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x34($sp)
/* 0328 */ or     $a0, $s2, $zero
/* 032C */ lh     $a1, 0x1C($s4)
/* 0330 */ lw     $t9, GOT_text($gp)
/* 0334 */ addiu  $t9, $t9, %lo(CFBlastedRoof_hideBlockShapes)
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $gp, 0x34($sp)
/* 0344 */ or     $a0, $s2, $zero
/* 0348 */ addiu  $a1, $zero, 0x2
/* 034C */ lw     $t9, GOT_objSetModelNo($gp)
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x34($sp)
/* 035C */ addiu  $t7, $zero, 0x1
/* 0360 */ sw     $t7, 0x0($s1)
/* 0364 */ lw     $a1, 0x54($s2)
/* 0368 */ b      .L398
/* 036C */ lb     $t0, 0x62($a1)
.L370:
/* 0370 */ addiu  $t8, $v0, 0x1
/* 0374 */ sb     $t8, 0x5($s1)
/* 0378 */ lw     $t9, GOT_objSetModelNo($gp)
/* 037C */ andi   $a1, $t8, 0xFF
/* 0380 */ or     $a0, $s2, $zero
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $a1, 0x54($s2)
/* 0390 */ lw     $gp, 0x34($sp)
/* 0394 */ lb     $t0, 0x62($a1)
.L398:
/* 0398 */ addiu  $s3, $s3, 0x1
.L39C:
/* 039C */ slt    $at, $s3, $t0
/* 03A0 */ bnez   $at, .L1F4
/* 03A4 */ addiu  $s5, $s5, 0x4
.L3A8:
/* 03A8 */ lw     $ra, 0x3C($sp)
.L3AC:
/* 03AC */ lw     $s0, 0x14($sp)
/* 03B0 */ lw     $s1, 0x18($sp)
/* 03B4 */ lw     $s2, 0x1C($sp)
/* 03B8 */ lw     $s3, 0x20($sp)
/* 03BC */ lw     $s4, 0x24($sp)
/* 03C0 */ lw     $s5, 0x28($sp)
/* 03C4 */ lw     $s6, 0x2C($sp)
/* 03C8 */ lw     $s7, 0x30($sp)
/* 03CC */ lw     $fp, 0x38($sp)
/* 03D0 */ jr     $ra
/* 03D4 */ addiu  $sp, $sp, 0x40

# export 2
glabel CFBlastedRoof_update
/* 03D8 */ sw     $a0, 0x0($sp)
/* 03DC */ jr     $ra
/* 03E0 */ nop

# export 3
glabel CFBlastedRoof_print
/* 03E4 */ lui    $gp, 0x0
/* 03E8 */ ori    $gp, $gp, 0x0
/* 03EC */ nop
/* 03F0 */ addiu  $sp, $sp, -0x28
/* 03F4 */ sw     $ra, 0x24($sp)
/* 03F8 */ sw     $gp, 0x20($sp)
/* 03FC */ lb     $t6, 0x3F($sp)
/* 0400 */ lw     $v0, 0x4C($a0)
/* 0404 */ lw     $v1, 0xB8($a0)
/* 0408 */ beql   $t6, $zero, .L450
/* 040C */ lw     $ra, 0x24($sp)
/* 0410 */ lh     $t7, 0x1A($v0)
/* 0414 */ beql   $t7, $zero, .L450
/* 0418 */ lw     $ra, 0x24($sp)
/* 041C */ lw     $t8, 0x0($v1)
/* 0420 */ bnel   $t8, $zero, .L450
/* 0424 */ lw     $ra, 0x24($sp)
/* 0428 */ lw     $t9, 0x38($sp)
/* 042C */ lui    $at, 0x3F80
/* 0430 */ mtc1   $at, $f4
/* 0434 */ sw     $t9, 0x10($sp)
/* 0438 */ lw     $t9, GOT_objDrawModel($gp)
/* 043C */ swc1   $f4, 0x14($sp)
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ lw     $gp, 0x20($sp)
/* 044C */ lw     $ra, 0x24($sp)
.L450:
/* 0450 */ addiu  $sp, $sp, 0x28
/* 0454 */ jr     $ra
/* 0458 */ nop

# export 4
glabel CFBlastedRoof_free
/* 045C */ sw     $a0, 0x0($sp)
/* 0460 */ sw     $a1, 0x4($sp)
/* 0464 */ jr     $ra
/* 0468 */ nop

# export 5
glabel CFBlastedRoof_getModelFlags
/* 046C */ sw     $a0, 0x0($sp)
/* 0470 */ or     $v0, $zero, $zero
/* 0474 */ jr     $ra
/* 0478 */ nop

# export 6
glabel CFBlastedRoof_getStateSize
/* 047C */ sw     $a0, 0x0($sp)
/* 0480 */ sw     $a1, 0x4($sp)
/* 0484 */ addiu  $v0, $zero, 0x8
/* 0488 */ jr     $ra
/* 048C */ nop

# Hides the shapes of the map block whose number is given (flags 0x800 and 0x200000).
glabel CFBlastedRoof_hideBlockShapes
/* 0490 */ lui    $gp, 0x0
/* 0494 */ ori    $gp, $gp, 0x0
/* 0498 */ nop
/* 049C */ addiu  $sp, $sp, -0x30
/* 04A0 */ sw     $s0, 0x14($sp)
/* 04A4 */ or     $s0, $a1, $zero
/* 04A8 */ sw     $ra, 0x1C($sp)
/* 04AC */ sw     $gp, 0x18($sp)
/* 04B0 */ lw     $t9, GOT_trackFindBlock($gp)
/* 04B4 */ lwc1   $f12, 0xC($a0)
/* 04B8 */ lwc1   $f14, 0x10($a0)
/* 04BC */ lw     $a2, 0x14($a0)
/* 04C0 */ jalr   $t9
/* 04C4 */ sw     $zero, 0x20($sp)
/* 04C8 */ lw     $gp, 0x18($sp)
/* 04CC */ or     $a0, $v0, $zero
/* 04D0 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $gp, 0x18($sp)
/* 04E0 */ lw     $a3, 0x20($sp)
/* 04E4 */ beqz   $v0, .L4FC
/* 04E8 */ or     $a2, $v0, $zero
/* 04EC */ lh     $t6, 0x30($v0)
/* 04F0 */ andi   $t7, $t6, 0x8
/* 04F4 */ bnel   $t7, $zero, .L508
/* 04F8 */ lh     $t8, 0x36($v0)
.L4FC:
/* 04FC */ b      .L55C
/* 0500 */ or     $v0, $zero, $zero
/* 0504 */ lh     $t8, 0x36($v0)
.L508:
/* 0508 */ lw     $v1, 0xC($v0)
/* 050C */ or     $a0, $zero, $zero
/* 0510 */ blez   $t8, .L558
/* 0514 */ or     $v0, $v1, $zero
/* 0518 */ lui    $a1, 0x20
/* 051C */ lbu    $v1, 0x14($v0)
.L520:
/* 0520 */ bnel   $s0, $v1, .L544
/* 0524 */ lh     $t3, 0x36($a2)
/* 0528 */ lw     $t9, 0x0($v0)
/* 052C */ addiu  $a3, $zero, 0x1
/* 0530 */ ori    $t0, $t9, 0x800
/* 0534 */ sw     $t0, 0x0($v0)
/* 0538 */ or     $t2, $t0, $a1
/* 053C */ sw     $t2, 0x0($v0)
/* 0540 */ lh     $t3, 0x36($a2)
.L544:
/* 0544 */ addiu  $a0, $a0, 0x1
/* 0548 */ addiu  $v0, $v0, 0x18
/* 054C */ slt    $at, $a0, $t3
/* 0550 */ bnel   $at, $zero, .L520
/* 0554 */ lbu    $v1, 0x14($v0)
.L558:
/* 0558 */ or     $v0, $a3, $zero
.L55C:
/* 055C */ lw     $ra, 0x1C($sp)
/* 0560 */ lw     $s0, 0x14($sp)
/* 0564 */ addiu  $sp, $sp, 0x30
/* 0568 */ jr     $ra
/* 056C */ nop

dll_rodata
ro_0:
    .asciz " Hit by barrels "
    .balign 4
    .asciz " Hello My Friend "
    .balign 4
    .asciz " Yee Had "
    .balign 4
    .asciz " AnimGroup %i \n"
    .balign 4
    .asciz " Found Group  G1 %i "
    .balign 4
    .asciz " Current Flag %i "
    .balign 4

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
