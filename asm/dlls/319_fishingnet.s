# DLL 319 (id 0x806E): fishingnet (objects: fishingnet)
# text 0x520, rodata 0x80, data 0x0, bss 0x0
.include "dll.inc"

dll_header 12, 1, 0
dll_ctor   fishingnet_ctor
dll_dtor   fishingnet_dtor
dll_export fishingnet_setup  # 0
dll_export fishingnet_control  # 1
dll_export fishingnet_update  # 2
dll_export fishingnet_print  # 3
dll_export fishingnet_free  # 4
dll_export fishingnet_getModelFlags  # 5
dll_export fishingnet_getStateSize  # 6
dll_export fishingnet_setVisible  # 7
dll_export fishingnet_draw  # 8
dll_export fishingnet_getPose  # 9
dll_export fishingnet_command  # 10
dll_export fishingnet_query  # 11
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import objAdvanceAnim, 0x14
got_import objDrawModel, 0x18
got_import arctan2f, 0x1C
got_import sqrtf, 0x20
got_import objGetAttachPoint, 0x24
got_import objGetPlayer, 0x28
dll_gp_relocs
    .word fishingnet_setup
    .word fishingnet_draw
    .word fishingnet_command
dll_data_relocs
dll_got_end

dll_text

glabel fishingnet_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel fishingnet_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel fishingnet_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ mtc1   $zero, $f0
/* 0028 */ sw     $a1, 0x4($sp)
/* 002C */ sw     $a2, 0x8($sp)
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ sb     $zero, 0x1($v0)
/* 0038 */ swc1   $f0, 0x4($v0)
/* 003C */ swc1   $f0, 0x8($v0)
/* 0040 */ swc1   $f0, 0xC($v0)
/* 0044 */ sw     $zero, 0x10($v0)
/* 0048 */ swc1   $f0, 0xC($a0)
/* 004C */ swc1   $f0, 0x10($a0)
/* 0050 */ swc1   $f0, 0x14($a0)
/* 0054 */ jr     $ra
/* 0058 */ nop

# export 1
glabel fishingnet_control
/* 005C */ sw     $a0, 0x0($sp)
/* 0060 */ jr     $ra
/* 0064 */ nop

# export 2
glabel fishingnet_update
/* 0068 */ sw     $a0, 0x0($sp)
/* 006C */ jr     $ra
/* 0070 */ nop

# export 3
glabel fishingnet_print
/* 0074 */ sw     $a0, 0x0($sp)
/* 0078 */ sw     $a1, 0x4($sp)
/* 007C */ sw     $a2, 0x8($sp)
/* 0080 */ sw     $a3, 0xC($sp)
/* 0084 */ jr     $ra
/* 0088 */ nop

# export 4
glabel fishingnet_free
/* 008C */ sw     $a0, 0x0($sp)
/* 0090 */ sw     $a1, 0x4($sp)
/* 0094 */ jr     $ra
/* 0098 */ nop

# export 5
glabel fishingnet_getModelFlags
/* 009C */ sw     $a0, 0x0($sp)
/* 00A0 */ or     $v0, $zero, $zero
/* 00A4 */ jr     $ra
/* 00A8 */ nop

# export 6
glabel fishingnet_getStateSize
/* 00AC */ sw     $a0, 0x0($sp)
/* 00B0 */ sw     $a1, 0x4($sp)
/* 00B4 */ addiu  $v0, $zero, 0x14
/* 00B8 */ jr     $ra
/* 00BC */ nop

# sets the flag that it is drawn
# export 7
glabel fishingnet_setVisible
/* 00C0 */ sw     $a1, 0x4($sp)
/* 00C4 */ andi   $t6, $a1, 0xFF
/* 00C8 */ or     $a1, $t6, $zero
/* 00CC */ lw     $v0, 0xB8($a0)
/* 00D0 */ sb     $a1, 0x1($v0)
/* 00D4 */ jr     $ra
/* 00D8 */ nop

# lies between two points of the holder's hands; draws the net and the fish in it
# export 8
glabel fishingnet_draw
/* 00DC */ lui    $gp, 0x0
/* 00E0 */ ori    $gp, $gp, 0x0
/* 00E4 */ nop
/* 00E8 */ addiu  $sp, $sp, -0x40
/* 00EC */ lui    $at, 0x3E80
/* 00F0 */ sw     $s2, 0x28($sp)
/* 00F4 */ sw     $s1, 0x24($sp)
/* 00F8 */ sw     $s0, 0x20($sp)
/* 00FC */ mtc1   $at, $f0
/* 0100 */ lw     $s0, 0x54($sp)
/* 0104 */ or     $s1, $a0, $zero
/* 0108 */ lw     $s2, 0x58($sp)
/* 010C */ sw     $ra, 0x34($sp)
/* 0110 */ sw     $gp, 0x30($sp)
/* 0114 */ sw     $s3, 0x2C($sp)
/* 0118 */ sw     $a1, 0x44($sp)
/* 011C */ sw     $a2, 0x48($sp)
/* 0120 */ sw     $a3, 0x4C($sp)
/* 0124 */ lwc1   $f4, 0x0($s0)
/* 0128 */ lw     $v0, 0xB8($s1)
/* 012C */ lw     $s3, 0x54($s1)
/* 0130 */ swc1   $f4, 0xC($s1)
/* 0134 */ lwc1   $f6, 0x4($s0)
/* 0138 */ lui    $a1, 0x3BC4
/* 013C */ ori    $a1, $a1, 0x9BA6
/* 0140 */ sub.s  $f8, $f6, $f0
/* 0144 */ or     $a0, $s1, $zero
/* 0148 */ or     $a3, $zero, $zero
/* 014C */ swc1   $f8, 0x10($s1)
/* 0150 */ lwc1   $f10, 0x8($s0)
/* 0154 */ swc1   $f10, 0x14($s1)
/* 0158 */ lwc1   $f16, 0x4($s2)
/* 015C */ add.s  $f18, $f16, $f0
/* 0160 */ swc1   $f18, 0x4($s2)
/* 0164 */ lbu    $t6, 0x1($v0)
/* 0168 */ beql   $t6, $zero, .L2EC
/* 016C */ lw     $ra, 0x34($sp)
/* 0170 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0174 */ lw     $a2, GOT_D_8008C958($gp)
/* 0178 */ sw     $v0, 0x3C($sp)
/* 017C */ jalr   $t9
/* 0180 */ lw     $a2, 0x0($a2)
/* 0184 */ lw     $gp, 0x30($sp)
/* 0188 */ lui    $at, 0x3F80
/* 018C */ mtc1   $at, $f4
/* 0190 */ lw     $t9, GOT_objDrawModel($gp)
/* 0194 */ lw     $t7, 0x50($sp)
/* 0198 */ or     $a0, $s1, $zero
/* 019C */ lw     $a1, 0x44($sp)
/* 01A0 */ lw     $a2, 0x48($sp)
/* 01A4 */ lw     $a3, 0x4C($sp)
/* 01A8 */ swc1   $f4, 0x14($sp)
/* 01AC */ jalr   $t9
/* 01B0 */ sw     $t7, 0x10($sp)
/* 01B4 */ lw     $gp, 0x30($sp)
/* 01B8 */ lwc1   $f6, 0x0($s0)
/* 01BC */ lwc1   $f8, 0x0($s2)
/* 01C0 */ lw     $t9, GOT_arctan2f($gp)
/* 01C4 */ lwc1   $f10, 0x8($s0)
/* 01C8 */ lwc1   $f16, 0x8($s2)
/* 01CC */ sub.s  $f12, $f6, $f8
/* 01D0 */ jalr   $t9
/* 01D4 */ sub.s  $f14, $f10, $f16
/* 01D8 */ lw     $gp, 0x30($sp)
/* 01DC */ addiu  $t8, $v0, -0x4000
/* 01E0 */ sh     $t8, 0x0($s1)
/* 01E4 */ lwc1   $f4, 0x8($s2)
/* 01E8 */ lwc1   $f18, 0x8($s0)
/* 01EC */ lwc1   $f8, 0x0($s2)
/* 01F0 */ lwc1   $f6, 0x0($s0)
/* 01F4 */ sub.s  $f2, $f18, $f4
/* 01F8 */ lw     $t9, GOT_sqrtf($gp)
/* 01FC */ sub.s  $f0, $f6, $f8
/* 0200 */ mul.s  $f10, $f2, $f2
/* 0204 */ nop
/* 0208 */ mul.s  $f16, $f0, $f0
/* 020C */ jalr   $t9
/* 0210 */ add.s  $f12, $f10, $f16
/* 0214 */ lw     $gp, 0x30($sp)
/* 0218 */ lwc1   $f18, 0x4($s0)
/* 021C */ lwc1   $f4, 0x4($s2)
/* 0220 */ lw     $t9, GOT_arctan2f($gp)
/* 0224 */ mov.s  $f14, $f0
/* 0228 */ sub.s  $f12, $f18, $f4
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x30($sp)
/* 0238 */ sh     $v0, 0x4($s1)
/* 023C */ addiu  $a0, $zero, 0x10
/* 0240 */ addiu  $t9, $zero, 0x11
/* 0244 */ sw     $a0, 0x40($s3)
/* 0248 */ sw     $a0, 0x44($s3)
/* 024C */ sb     $t9, 0x5F($s3)
/* 0250 */ sb     $zero, 0x60($s3)
/* 0254 */ lw     $t0, 0x3C($sp)
/* 0258 */ or     $a0, $s1, $zero
/* 025C */ or     $a1, $zero, $zero
/* 0260 */ lw     $v1, 0x10($t0)
/* 0264 */ beqz   $v1, .L2E8
/* 0268 */ or     $s0, $v1, $zero
/* 026C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0270 */ addiu  $t1, $v1, 0x14
/* 0274 */ sw     $t1, 0x10($sp)
/* 0278 */ addiu  $a2, $v1, 0xC
/* 027C */ addiu  $a3, $v1, 0x10
/* 0280 */ jalr   $t9
/* 0284 */ sw     $zero, 0x14($sp)
/* 0288 */ lw     $gp, 0x30($sp)
/* 028C */ lwc1   $f6, 0xC($s0)
/* 0290 */ lwc1   $f8, 0x10($s0)
/* 0294 */ lwc1   $f10, 0x14($s0)
/* 0298 */ swc1   $f6, 0x18($s0)
/* 029C */ swc1   $f8, 0x1C($s0)
/* 02A0 */ swc1   $f10, 0x20($s0)
/* 02A4 */ lh     $t2, 0x0($s1)
/* 02A8 */ lui    $at, 0x3F80
/* 02AC */ mtc1   $at, $f16
/* 02B0 */ sh     $t2, 0x0($s0)
/* 02B4 */ lh     $t3, 0x4($s1)
/* 02B8 */ sh     $zero, 0x4($s0)
/* 02BC */ or     $a0, $s0, $zero
/* 02C0 */ sh     $t3, 0x2($s0)
/* 02C4 */ lw     $t9, GOT_objDrawModel($gp)
/* 02C8 */ lw     $t4, 0x50($sp)
/* 02CC */ lw     $a3, 0x4C($sp)
/* 02D0 */ lw     $a2, 0x48($sp)
/* 02D4 */ lw     $a1, 0x44($sp)
/* 02D8 */ swc1   $f16, 0x14($sp)
/* 02DC */ jalr   $t9
/* 02E0 */ sw     $t4, 0x10($sp)
/* 02E4 */ lw     $gp, 0x30($sp)
.L2E8:
/* 02E8 */ lw     $ra, 0x34($sp)
.L2EC:
/* 02EC */ lw     $s0, 0x20($sp)
/* 02F0 */ lw     $s1, 0x24($sp)
/* 02F4 */ lw     $s2, 0x28($sp)
/* 02F8 */ lw     $s3, 0x2C($sp)
/* 02FC */ jr     $ra
/* 0300 */ addiu  $sp, $sp, 0x40

# copies its angles and place into an object
# export 9
glabel fishingnet_getPose
/* 0304 */ lh     $t6, 0x0($a0)
/* 0308 */ lw     $v0, 0xB8($a0)
/* 030C */ sh     $t6, 0x0($a1)
/* 0310 */ lh     $t7, 0x4($a0)
/* 0314 */ sh     $t7, 0x2($a1)
/* 0318 */ lwc1   $f4, 0x4($v0)
/* 031C */ swc1   $f4, 0xC($a1)
/* 0320 */ lwc1   $f6, 0x8($v0)
/* 0324 */ swc1   $f6, 0x10($a1)
/* 0328 */ lwc1   $f8, 0xC($v0)
/* 032C */ swc1   $f8, 0x14($a1)
/* 0330 */ jr     $ra
/* 0334 */ nop

# states 1 taken out, 2 caught, 4, 8 put away; 0x20/0x40 hits on/off; returns the state
# export 10
glabel fishingnet_command
/* 0338 */ lui    $gp, 0x0
/* 033C */ ori    $gp, $gp, 0x0
/* 0340 */ nop
/* 0344 */ addiu  $sp, $sp, -0x28
/* 0348 */ sw     $ra, 0x1C($sp)
/* 034C */ sw     $gp, 0x18($sp)
/* 0350 */ sw     $s0, 0x14($sp)
/* 0354 */ sw     $a2, 0x30($sp)
/* 0358 */ or     $a3, $a0, $zero
/* 035C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0360 */ lw     $s0, 0xB8($a3)
/* 0364 */ sw     $a3, 0x28($sp)
/* 0368 */ jalr   $t9
/* 036C */ sw     $a1, 0x2C($sp)
/* 0370 */ sw     $v0, 0x20($sp)
/* 0374 */ lw     $t6, 0x68($v0)
/* 0378 */ lw     $gp, 0x18($sp)
/* 037C */ or     $a0, $v0, $zero
/* 0380 */ lw     $t7, 0x0($t6)
/* 0384 */ lw     $t9, 0x84($t7)
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lw     $a1, 0x2C($sp)
/* 0394 */ lw     $gp, 0x18($sp)
/* 0398 */ lw     $a2, 0x20($sp)
/* 039C */ slti   $at, $a1, 0x21
/* 03A0 */ bnez   $at, .L3BC
/* 03A4 */ lw     $a3, 0x28($sp)
/* 03A8 */ addiu  $at, $zero, 0x40
/* 03AC */ beql   $a1, $at, .L4B0
/* 03B0 */ lw     $v0, 0x54($a3)
/* 03B4 */ b      .L4C0
/* 03B8 */ lbu    $v0, 0x0($s0)
.L3BC:
/* 03BC */ addiu  $t8, $a1, -0x1
/* 03C0 */ sltiu  $at, $t8, 0x20
/* 03C4 */ beql   $at, $zero, .L4C0
/* 03C8 */ lbu    $v0, 0x0($s0)
/* 03CC */ lw     $at, GOT_ro($gp)
/* 03D0 */ sll    $t8, $t8, 2
/* 03D4 */ addu   $at, $at, $t8
/* 03D8 */ lw     $t8, %lo(jtbl_0)($at)
/* 03DC */ addu   $t8, $t8, $gp
/* 03E0 */ jr     $t8
/* 03E4 */ nop
.L3E8:
/* 03E8 */ bnez   $v0, .L418
/* 03EC */ sw     $zero, 0x10($s0)
/* 03F0 */ addiu  $t0, $zero, 0x1
/* 03F4 */ sb     $t0, 0x1($s0)
/* 03F8 */ lw     $t1, 0x68($a2)
/* 03FC */ or     $a0, $a2, $zero
/* 0400 */ addiu  $a1, $zero, 0x3
/* 0404 */ lw     $t2, 0x0($t1)
/* 0408 */ lw     $t9, 0x80($t2)
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ lw     $gp, 0x18($sp)
.L418:
/* 0418 */ addiu  $t3, $zero, 0x1
/* 041C */ b      .L4BC
/* 0420 */ sb     $t3, 0x0($s0)
.L424:
/* 0424 */ lw     $v0, 0x30($sp)
/* 0428 */ beql   $v0, $zero, .L438
/* 042C */ lw     $v0, 0x54($a3)
/* 0430 */ sw     $v0, 0x10($s0)
/* 0434 */ lw     $v0, 0x54($a3)
.L438:
/* 0438 */ lh     $t4, 0x58($v0)
/* 043C */ andi   $t5, $t4, 0xFFFE
/* 0440 */ sh     $t5, 0x58($v0)
.L444:
/* 0444 */ b      .L4BC
/* 0448 */ sb     $a1, 0x0($s0)
.L44C:
/* 044C */ addiu  $at, $zero, 0x3
/* 0450 */ bne    $v0, $at, .L47C
/* 0454 */ sw     $zero, 0x10($s0)
/* 0458 */ sb     $zero, 0x1($s0)
/* 045C */ lw     $t6, 0x68($a2)
/* 0460 */ or     $a0, $a2, $zero
/* 0464 */ or     $a1, $zero, $zero
/* 0468 */ lw     $t7, 0x0($t6)
/* 046C */ lw     $t9, 0x80($t7)
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ lw     $gp, 0x18($sp)
.L47C:
/* 047C */ addiu  $t8, $zero, 0x8
/* 0480 */ b      .L4BC
/* 0484 */ sb     $t8, 0x0($s0)
.L488:
/* 0488 */ lbu    $t0, 0x0($s0)
/* 048C */ addiu  $at, $zero, 0x1
/* 0490 */ bnel   $t0, $at, .L4C0
/* 0494 */ lbu    $v0, 0x0($s0)
/* 0498 */ lw     $v0, 0x54($a3)
/* 049C */ lh     $t1, 0x58($v0)
/* 04A0 */ ori    $t2, $t1, 0x1
/* 04A4 */ b      .L4BC
/* 04A8 */ sh     $t2, 0x58($v0)
/* 04AC */ lw     $v0, 0x54($a3)
.L4B0:
/* 04B0 */ lh     $t3, 0x58($v0)
/* 04B4 */ andi   $t4, $t3, 0xFFFE
/* 04B8 */ sh     $t4, 0x58($v0)
.L4BC:
/* 04BC */ lbu    $v0, 0x0($s0)
.L4C0:
/* 04C0 */ lw     $ra, 0x1C($sp)
/* 04C4 */ lw     $s0, 0x14($sp)
/* 04C8 */ addiu  $sp, $sp, 0x28
/* 04CC */ jr     $ra
/* 04D0 */ nop

# 0: nothing caught just now? 1: out or put away?
# export 11
glabel fishingnet_query
/* 04D4 */ beqz   $a1, .L4F0
/* 04D8 */ lw     $v1, 0xB8($a0)
/* 04DC */ addiu  $at, $zero, 0x1
/* 04E0 */ beq    $a1, $at, .L500
/* 04E4 */ or     $v0, $zero, $zero
/* 04E8 */ b      .L510
/* 04EC */ nop
.L4F0:
/* 04F0 */ lbu    $v0, 0x0($v1)
/* 04F4 */ andi   $t6, $v0, 0x2
/* 04F8 */ jr     $ra
/* 04FC */ sltiu  $v0, $t6, 0x1
.L500:
/* 0500 */ lbu    $v0, 0x0($v1)
/* 0504 */ andi   $t8, $v0, 0x9
/* 0508 */ jr     $ra
/* 050C */ or     $v0, $t8, $zero
.L510:
/* 0510 */ jr     $ra
/* 0514 */ nop
/* 0518 */ nop
/* 051C */ nop

dll_rodata
jtbl_0:
    .gpword .L3E8
    .gpword .L424
    .gpword .L4BC
    .gpword .L444
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L44C
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L4BC
    .gpword .L488
