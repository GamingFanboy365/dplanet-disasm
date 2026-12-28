# DLL 774 (id 0x8235): WCKingEarthWalk (objects: WCKingEarthWalk)
# text 0x420, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WCKingEarthWalk_ctor
dll_dtor   WCKingEarthWalk_dtor
dll_export WCKingEarthWalk_setup  # 0
dll_export WCKingEarthWalk_control  # 1
dll_export WCKingEarthWalk_update  # 2
dll_export WCKingEarthWalk_print  # 3
dll_export WCKingEarthWalk_free  # 4
dll_export WCKingEarthWalk_getModelFlags  # 5
dll_export WCKingEarthWalk_getStateSize  # 6
dll_header_end

dll_got
got_import menuSet, 0x10
got_import D_8008CA24, 0x14
got_import objBlinkEyes, 0x18
got_import joyMaskButtons, 0x1C
got_import bitTableSet, 0x20
got_import D_8008C958, 0x24
got_import objAdvanceAnim, 0x28
got_import objDrawModel, 0x2C
got_import mtxfFromTransform, 0x30
got_import mtxfTransformPoint, 0x34
got_import shadowSetPosition, 0x38
dll_gp_relocs
    .word WCKingEarthWalk_setup
    .word WCKingEarthWalk_control
    .word WCKingEarthWalk_print
    .word WCKingEarthWalk_placeShadow
dll_data_relocs
dll_got_end

dll_text

glabel WCKingEarthWalk_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCKingEarthWalk_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCKingEarthWalk_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $a2, 0x40($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s0, 0x1C($sp)
/* 003C */ sw     $a0, 0x38($sp)
/* 0040 */ sw     $a1, 0x3C($sp)
/* 0044 */ lw     $t6, GOT_data($gp)
/* 0048 */ lw     $t7, GOT_data($gp)
/* 004C */ lw     $t8, GOT_text($gp)
/* 0050 */ lw     $t6, %lo(data_0)($t6)
/* 0054 */ lw     $t7, %lo(data_4)($t7)
/* 0058 */ lw     $s0, 0xB8($a2)
/* 005C */ addiu  $t8, $t8, %lo(WCKingEarthWalk_seqCallback)
/* 0060 */ sw     $t6, 0x30($sp)
/* 0064 */ sw     $t7, 0x2C($sp)
/* 0068 */ sw     $t8, 0xBC($a2)
/* 006C */ lw     $t9, GOT_menuSet($gp)
/* 0070 */ sw     $a2, 0x38($sp)
/* 0074 */ addiu  $a0, $zero, 0x35
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $gp, 0x20($sp)
/* 0084 */ addiu  $t9, $zero, 0x2
/* 0088 */ sw     $t9, 0x10($sp)
/* 008C */ lw     $t0, GOT_D_8008CA24($gp)
/* 0090 */ lw     $a0, 0x38($sp)
/* 0094 */ or     $a1, $s0, $zero
/* 0098 */ lw     $t0, 0x4($t0)
/* 009C */ addiu  $a2, $zero, -0x1FFF
/* 00A0 */ addiu  $a3, $zero, 0x31C6
/* 00A4 */ lw     $t1, 0x0($t0)
/* 00A8 */ lw     $t9, 0xC($t1)
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ lw     $gp, 0x20($sp)
/* 00B8 */ or     $a0, $s0, $zero
/* 00BC */ or     $a1, $zero, $zero
/* 00C0 */ lw     $t2, GOT_D_8008CA24($gp)
/* 00C4 */ addiu  $a2, $sp, 0x30
/* 00C8 */ addiu  $a3, $zero, 0x2
/* 00CC */ lw     $t2, 0x4($t2)
/* 00D0 */ lw     $t3, 0x0($t2)
/* 00D4 */ lw     $t9, 0x1C($t3)
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lbu    $t4, 0x4A9($s0)
/* 00E4 */ lw     $gp, 0x20($sp)
/* 00E8 */ ori    $t5, $t4, 0x2
/* 00EC */ sb     $t5, 0x4A9($s0)
/* 00F0 */ lw     $t6, 0x3C($sp)
/* 00F4 */ lw     $t0, 0x38($sp)
/* 00F8 */ lb     $t7, 0x18($t6)
/* 00FC */ sll    $t8, $t7, 8
/* 0100 */ sh     $t8, 0x0($t0)
/* 0104 */ lw     $ra, 0x24($sp)
/* 0108 */ lw     $s0, 0x1C($sp)
/* 010C */ jr     $ra
/* 0110 */ addiu  $sp, $sp, 0x38

# export 1
glabel WCKingEarthWalk_control
/* 0114 */ lui    $gp, 0x0
/* 0118 */ ori    $gp, $gp, 0x0
/* 011C */ nop
/* 0120 */ addiu  $sp, $sp, -0x28
/* 0124 */ sw     $s1, 0x1C($sp)
/* 0128 */ or     $s1, $a0, $zero
/* 012C */ sw     $ra, 0x24($sp)
/* 0130 */ sw     $gp, 0x20($sp)
/* 0134 */ sw     $s0, 0x18($sp)
/* 0138 */ lw     $t6, GOT_D_8008CA24($gp)
/* 013C */ lw     $s0, 0xB8($s1)
/* 0140 */ or     $a0, $s1, $zero
/* 0144 */ lw     $t6, 0x4($t6)
/* 0148 */ or     $a1, $s0, $zero
/* 014C */ lw     $t7, 0x0($t6)
/* 0150 */ lw     $t9, 0x4($t7)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x20($sp)
/* 0160 */ or     $a0, $s1, $zero
/* 0164 */ addiu  $a1, $s0, 0x4B8
/* 0168 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lbu    $t8, 0x4DD($s0)
/* 0178 */ lw     $gp, 0x20($sp)
/* 017C */ andi   $t0, $t8, 0x1
/* 0180 */ bnel   $t0, $zero, .L244
/* 0184 */ lw     $ra, 0x24($sp)
/* 0188 */ lbu    $v0, 0x4DC($s0)
/* 018C */ addiu  $at, $zero, 0x1
/* 0190 */ beql   $v0, $zero, .L1B4
/* 0194 */ lbu    $t1, 0xAF($s1)
/* 0198 */ beq    $v0, $at, .L204
/* 019C */ addiu  $at, $zero, 0x2
/* 01A0 */ beq    $v0, $at, .L204
/* 01A4 */ nop
/* 01A8 */ b      .L204
/* 01AC */ nop
/* 01B0 */ lbu    $t1, 0xAF($s1)
.L1B4:
/* 01B4 */ andi   $t2, $t1, 0x1
/* 01B8 */ beqz   $t2, .L204
/* 01BC */ nop
/* 01C0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 01C4 */ or     $a0, $zero, $zero
/* 01C8 */ ori    $a1, $zero, 0x8000
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x20($sp)
/* 01D8 */ addiu  $a0, $zero, 0x7FB
/* 01DC */ addiu  $a1, $zero, 0x1
/* 01E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lbu    $t4, 0x4DD($s0)
/* 01F0 */ lw     $gp, 0x20($sp)
/* 01F4 */ addiu  $t3, $zero, 0x1
/* 01F8 */ ori    $t5, $t4, 0x1
/* 01FC */ sb     $t3, 0x4DC($s0)
/* 0200 */ sb     $t5, 0x4DD($s0)
.L204:
/* 0204 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0208 */ lw     $a2, GOT_D_8008C958($gp)
/* 020C */ lui    $a1, 0x3BA3
/* 0210 */ ori    $a1, $a1, 0xD70A
/* 0214 */ or     $a0, $s1, $zero
/* 0218 */ or     $a3, $zero, $zero
/* 021C */ jalr   $t9
/* 0220 */ lw     $a2, 0x0($a2)
/* 0224 */ lw     $gp, 0x20($sp)
/* 0228 */ or     $a0, $s1, $zero
/* 022C */ lw     $t9, GOT_text($gp)
/* 0230 */ addiu  $t9, $t9, %lo(WCKingEarthWalk_placeShadow)
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ lw     $gp, 0x20($sp)
/* 0240 */ lw     $ra, 0x24($sp)
.L244:
/* 0244 */ lw     $s0, 0x18($sp)
/* 0248 */ lw     $s1, 0x1C($sp)
/* 024C */ jr     $ra
/* 0250 */ addiu  $sp, $sp, 0x28

# export 2
glabel WCKingEarthWalk_update
/* 0254 */ sw     $a0, 0x0($sp)
/* 0258 */ jr     $ra
/* 025C */ nop

# export 3
glabel WCKingEarthWalk_print
/* 0260 */ lui    $gp, 0x0
/* 0264 */ ori    $gp, $gp, 0x0
/* 0268 */ nop
/* 026C */ addiu  $sp, $sp, -0x30
/* 0270 */ sw     $ra, 0x24($sp)
/* 0274 */ sw     $gp, 0x20($sp)
/* 0278 */ lb     $t7, 0x47($sp)
/* 027C */ lw     $t6, 0xB8($a0)
/* 0280 */ lw     $t8, 0x40($sp)
/* 0284 */ beqz   $t7, .L2D4
/* 0288 */ sw     $t6, 0x2C($sp)
/* 028C */ lw     $t9, GOT_objDrawModel($gp)
/* 0290 */ lui    $at, 0x3F80
/* 0294 */ mtc1   $at, $f4
/* 0298 */ sw     $t8, 0x10($sp)
/* 029C */ sw     $a0, 0x30($sp)
/* 02A0 */ jalr   $t9
/* 02A4 */ swc1   $f4, 0x14($sp)
/* 02A8 */ lw     $gp, 0x20($sp)
/* 02AC */ lw     $a0, 0x30($sp)
/* 02B0 */ lw     $a1, 0x2C($sp)
/* 02B4 */ lw     $t9, GOT_D_8008CA24($gp)
/* 02B8 */ or     $a2, $zero, $zero
/* 02BC */ lw     $t9, 0x4($t9)
/* 02C0 */ lw     $t0, 0x0($t9)
/* 02C4 */ lw     $t9, 0x10($t0)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x20($sp)
.L2D4:
/* 02D4 */ lw     $ra, 0x24($sp)
/* 02D8 */ addiu  $sp, $sp, 0x30
/* 02DC */ jr     $ra
/* 02E0 */ nop

# export 4
glabel WCKingEarthWalk_free
/* 02E4 */ sw     $a0, 0x0($sp)
/* 02E8 */ sw     $a1, 0x4($sp)
/* 02EC */ jr     $ra
/* 02F0 */ nop

# export 5
glabel WCKingEarthWalk_getModelFlags
/* 02F4 */ sw     $a0, 0x0($sp)
/* 02F8 */ or     $v0, $zero, $zero
/* 02FC */ jr     $ra
/* 0300 */ nop

# export 6
glabel WCKingEarthWalk_getStateSize
/* 0304 */ sw     $a0, 0x0($sp)
/* 0308 */ sw     $a1, 0x4($sp)
/* 030C */ addiu  $v0, $zero, 0x4E0
/* 0310 */ jr     $ra
/* 0314 */ nop

# same code as WCQueenEarthWal_placeShadow: shadow at a point 8 in front of it
glabel WCKingEarthWalk_placeShadow
/* 0318 */ lui    $gp, 0x0
/* 031C */ ori    $gp, $gp, 0x0
/* 0320 */ nop
/* 0324 */ addiu  $sp, $sp, -0x98
/* 0328 */ sw     $s0, 0x24($sp)
/* 032C */ or     $s0, $a0, $zero
/* 0330 */ sw     $ra, 0x2C($sp)
/* 0334 */ sw     $gp, 0x28($sp)
/* 0338 */ lwc1   $f4, 0xC($s0)
/* 033C */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0340 */ lui    $at, 0x3F80
/* 0344 */ swc1   $f4, 0x8C($sp)
/* 0348 */ lwc1   $f6, 0x10($s0)
/* 034C */ mtc1   $at, $f10
/* 0350 */ addiu  $a0, $sp, 0x40
/* 0354 */ swc1   $f6, 0x90($sp)
/* 0358 */ lwc1   $f8, 0x14($s0)
/* 035C */ addiu  $a1, $sp, 0x80
/* 0360 */ swc1   $f8, 0x94($sp)
/* 0364 */ lh     $t6, 0x0($s0)
/* 0368 */ sh     $t6, 0x80($sp)
/* 036C */ lh     $t7, 0x2($s0)
/* 0370 */ sh     $t7, 0x82($sp)
/* 0374 */ lh     $t8, 0x4($s0)
/* 0378 */ swc1   $f10, 0x88($sp)
/* 037C */ jalr   $t9
/* 0380 */ sh     $t8, 0x84($sp)
/* 0384 */ lw     $gp, 0x28($sp)
/* 0388 */ mtc1   $zero, $f0
/* 038C */ addiu  $t9, $sp, 0x3C
/* 0390 */ sw     $t9, 0x10($sp)
/* 0394 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0398 */ addiu  $t0, $sp, 0x38
/* 039C */ addiu  $t1, $sp, 0x34
/* 03A0 */ mfc1   $a1, $f0
/* 03A4 */ mfc1   $a2, $f0
/* 03A8 */ sw     $t1, 0x18($sp)
/* 03AC */ sw     $t0, 0x14($sp)
/* 03B0 */ addiu  $a0, $sp, 0x40
/* 03B4 */ jalr   $t9
/* 03B8 */ lui    $a3, 0x4100
/* 03BC */ lw     $gp, 0x28($sp)
/* 03C0 */ or     $a0, $s0, $zero
/* 03C4 */ lw     $a1, 0x3C($sp)
/* 03C8 */ lw     $t9, GOT_shadowSetPosition($gp)
/* 03CC */ lw     $a2, 0x38($sp)
/* 03D0 */ lw     $a3, 0x34($sp)
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $gp, 0x28($sp)
/* 03E0 */ lw     $ra, 0x2C($sp)
/* 03E4 */ lw     $s0, 0x24($sp)
/* 03E8 */ addiu  $sp, $sp, 0x98
/* 03EC */ jr     $ra
/* 03F0 */ nop

# sequence callback: only clears flag 1
glabel WCKingEarthWalk_seqCallback
/* 03F4 */ sw     $a1, 0x4($sp)
/* 03F8 */ sw     $a2, 0x8($sp)
/* 03FC */ sw     $a3, 0xC($sp)
/* 0400 */ lw     $v1, 0xB8($a0)
/* 0404 */ or     $v0, $zero, $zero
/* 0408 */ lbu    $t6, 0x4DD($v1)
/* 040C */ andi   $t7, $t6, 0xFFFE
/* 0410 */ sb     $t7, 0x4DD($v1)
/* 0414 */ jr     $ra
/* 0418 */ nop
/* 041C */ nop

dll_data
data_0:
    .word 0x00000008
data_4:
    .word 0x000A0023
    .word 0x00000000
    .word 0x00000000
