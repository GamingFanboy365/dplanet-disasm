# DLL 303 (id 0x805E): FireFlyLantern (objects: FireFlyLantern)
# text 0x480, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   FireFlyLantern_ctor
dll_dtor   FireFlyLantern_dtor
dll_export FireFlyLantern_setup  # 0
dll_export FireFlyLantern_control  # 1
dll_export FireFlyLantern_update  # 2
dll_export FireFlyLantern_print  # 3
dll_export FireFlyLantern_free  # 4
dll_export FireFlyLantern_getModelFlags  # 5
dll_export FireFlyLantern_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import bitTableGet, 0x14
got_import objFreeObject, 0x18
got_import objFreeObjectType, 0x1C
got_import bitTableSet, 0x20
got_import objNewPlacement, 0x24
got_import objSetupObject, 0x28
dll_gp_relocs
    .word FireFlyLantern_setup
    .word FireFlyLantern_control
    .word FireFlyLantern_free
    .word FireFlyLantern_seqCallback
    .word FireFlyLantern_createFireFly
dll_data_relocs
dll_got_end

dll_text

glabel FireFlyLantern_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel FireFlyLantern_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel FireFlyLantern_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s3, 0x24($sp)
/* 002C */ or     $s3, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s2, 0x20($sp)
/* 003C */ sw     $s1, 0x1C($sp)
/* 0040 */ sw     $s0, 0x18($sp)
/* 0044 */ sw     $a1, 0x34($sp)
/* 0048 */ sw     $a2, 0x38($sp)
/* 004C */ lw     $t6, GOT_text($gp)
/* 0050 */ lw     $s2, 0xB8($s3)
/* 0054 */ addiu  $t6, $t6, %lo(FireFlyLantern_seqCallback)
/* 0058 */ sw     $t6, 0xBC($s3)
/* 005C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lh     $t7, 0x46($v0)
/* 006C */ lw     $gp, 0x28($sp)
/* 0070 */ addiu  $t8, $zero, 0x13D
/* 0074 */ beqz   $t7, .L84
/* 0078 */ addiu  $t9, $zero, 0x5D6
/* 007C */ b      .L88
/* 0080 */ sh     $t8, 0x52($s2)
.L84:
/* 0084 */ sh     $t9, 0x52($s2)
.L88:
/* 0088 */ lw     $t9, GOT_bitTableGet($gp)
/* 008C */ lh     $a0, 0x52($s2)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $gp, 0x28($sp)
/* 009C */ andi   $t0, $v0, 0xFF
/* 00A0 */ sb     $v0, 0x50($s2)
/* 00A4 */ blez   $t0, .LE4
/* 00A8 */ or     $s0, $zero, $zero
/* 00AC */ or     $s1, $s2, $zero
.LB0:
/* 00B0 */ lw     $t9, GOT_text($gp)
/* 00B4 */ or     $a0, $s3, $zero
/* 00B8 */ addiu  $t9, $t9, %lo(FireFlyLantern_createFireFly)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $gp, 0x28($sp)
/* 00C8 */ sw     $v0, 0x0($s1)
/* 00CC */ lbu    $t1, 0x50($s2)
/* 00D0 */ addiu  $s0, $s0, 0x1
/* 00D4 */ addiu  $s1, $s1, 0x4
/* 00D8 */ slt    $at, $s0, $t1
/* 00DC */ bnez   $at, .LB0
/* 00E0 */ nop
.LE4:
/* 00E4 */ lhu    $t2, 0xB0($s3)
/* 00E8 */ ori    $t3, $t2, 0x6000
/* 00EC */ sh     $t3, 0xB0($s3)
/* 00F0 */ lw     $ra, 0x2C($sp)
/* 00F4 */ lw     $s0, 0x18($sp)
/* 00F8 */ lw     $s1, 0x1C($sp)
/* 00FC */ lw     $s2, 0x20($sp)
/* 0100 */ lw     $s3, 0x24($sp)
/* 0104 */ jr     $ra
/* 0108 */ addiu  $sp, $sp, 0x30

# export 1
glabel FireFlyLantern_control
/* 010C */ lui    $gp, 0x0
/* 0110 */ ori    $gp, $gp, 0x0
/* 0114 */ nop
/* 0118 */ addiu  $sp, $sp, -0x28
/* 011C */ sw     $ra, 0x24($sp)
/* 0120 */ sw     $gp, 0x20($sp)
/* 0124 */ sw     $s2, 0x1C($sp)
/* 0128 */ sw     $s1, 0x18($sp)
/* 012C */ sw     $s0, 0x14($sp)
/* 0130 */ sw     $a0, 0x28($sp)
/* 0134 */ lw     $t6, 0x28($sp)
/* 0138 */ lw     $s2, 0xB8($t6)
/* 013C */ lb     $t8, 0x51($s2)
/* 0140 */ bgezl  $t8, .L19C
/* 0144 */ lw     $ra, 0x24($sp)
/* 0148 */ lbu    $t9, 0x50($s2)
/* 014C */ or     $s0, $zero, $zero
/* 0150 */ or     $s1, $s2, $zero
/* 0154 */ blez   $t9, .L184
/* 0158 */ nop
.L15C:
/* 015C */ lw     $t9, GOT_objFreeObject($gp)
/* 0160 */ lw     $a0, 0x0($s1)
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lbu    $t0, 0x50($s2)
/* 0170 */ addiu  $s0, $s0, 0x1
/* 0174 */ addiu  $s1, $s1, 0x4
/* 0178 */ slt    $at, $s0, $t0
/* 017C */ bnez   $at, .L15C
/* 0180 */ lw     $gp, 0x20($sp)
.L184:
/* 0184 */ lw     $t9, GOT_objFreeObject($gp)
/* 0188 */ lw     $a0, 0x28($sp)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x20($sp)
/* 0198 */ lw     $ra, 0x24($sp)
.L19C:
/* 019C */ lw     $s0, 0x14($sp)
/* 01A0 */ lw     $s1, 0x18($sp)
/* 01A4 */ lw     $s2, 0x1C($sp)
/* 01A8 */ jr     $ra
/* 01AC */ addiu  $sp, $sp, 0x28

# export 2
glabel FireFlyLantern_update
/* 01B0 */ sw     $a0, 0x0($sp)
/* 01B4 */ jr     $ra
/* 01B8 */ nop

# export 3
glabel FireFlyLantern_print
/* 01BC */ sw     $a0, 0x0($sp)
/* 01C0 */ sw     $a1, 0x4($sp)
/* 01C4 */ sw     $a2, 0x8($sp)
/* 01C8 */ sw     $a3, 0xC($sp)
/* 01CC */ jr     $ra
/* 01D0 */ nop

# export 4
glabel FireFlyLantern_free
/* 01D4 */ lui    $gp, 0x0
/* 01D8 */ ori    $gp, $gp, 0x0
/* 01DC */ nop
/* 01E0 */ addiu  $sp, $sp, -0x20
/* 01E4 */ sw     $ra, 0x1C($sp)
/* 01E8 */ sw     $gp, 0x18($sp)
/* 01EC */ sw     $a1, 0x24($sp)
/* 01F0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 01F4 */ addiu  $a1, $zero, 0x11
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x18($sp)
/* 0204 */ lw     $ra, 0x1C($sp)
/* 0208 */ addiu  $sp, $sp, 0x20
/* 020C */ jr     $ra
/* 0210 */ nop

# export 5
glabel FireFlyLantern_getModelFlags
/* 0214 */ sw     $a0, 0x0($sp)
/* 0218 */ or     $v0, $zero, $zero
/* 021C */ jr     $ra
/* 0220 */ nop

# export 6
glabel FireFlyLantern_getStateSize
/* 0224 */ sw     $a0, 0x0($sp)
/* 0228 */ sw     $a1, 0x4($sp)
/* 022C */ addiu  $v0, $zero, 0x54
/* 0230 */ jr     $ra
/* 0234 */ nop

# event 1 releases one of its fireflies; keeps the others at the lantern
glabel FireFlyLantern_seqCallback
/* 0238 */ lui    $gp, 0x0
/* 023C */ ori    $gp, $gp, 0x0
/* 0240 */ nop
/* 0244 */ addiu  $sp, $sp, -0x38
/* 0248 */ sw     $s4, 0x2C($sp)
/* 024C */ sw     $s3, 0x28($sp)
/* 0250 */ or     $s3, $a2, $zero
/* 0254 */ or     $s4, $a0, $zero
/* 0258 */ sw     $ra, 0x34($sp)
/* 025C */ sw     $gp, 0x30($sp)
/* 0260 */ sw     $s2, 0x24($sp)
/* 0264 */ sw     $s1, 0x20($sp)
/* 0268 */ sw     $s0, 0x1C($sp)
/* 026C */ sdc1   $f20, 0x10($sp)
/* 0270 */ sw     $a1, 0x3C($sp)
/* 0274 */ sw     $a3, 0x44($sp)
/* 0278 */ lbu    $v1, 0x98($s3)
/* 027C */ lw     $s1, 0xB8($s4)
/* 0280 */ or     $s2, $zero, $zero
/* 0284 */ blez   $v1, .L310
/* 0288 */ or     $s0, $s3, $zero
/* 028C */ addiu  $s2, $zero, 0x1
/* 0290 */ lbu    $t6, 0x8E($s0)
.L294:
/* 0294 */ bnel   $s2, $t6, .L2FC
/* 0298 */ addiu  $s0, $s0, 0x1
/* 029C */ lbu    $v0, 0x50($s1)
/* 02A0 */ beqz   $v0, .L2F8
/* 02A4 */ sll    $t7, $v0, 2
/* 02A8 */ addu   $t8, $s1, $t7
/* 02AC */ lw     $a0, -0x4($t8)
/* 02B0 */ beql   $a0, $zero, .L2D8
/* 02B4 */ addiu  $t1, $v0, -0x1
/* 02B8 */ lw     $t9, 0x68($a0)
/* 02BC */ lw     $t0, 0x0($t9)
/* 02C0 */ lw     $t9, 0x24($t0)
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x30($sp)
/* 02D0 */ lbu    $v0, 0x50($s1)
/* 02D4 */ addiu  $t1, $v0, -0x1
.L2D8:
/* 02D8 */ sb     $t1, 0x50($s1)
/* 02DC */ lw     $t9, GOT_bitTableSet($gp)
/* 02E0 */ andi   $a1, $t1, 0xFF
/* 02E4 */ lh     $a0, 0x52($s1)
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ lw     $gp, 0x30($sp)
/* 02F4 */ lbu    $v1, 0x98($s3)
.L2F8:
/* 02F8 */ addiu  $s0, $s0, 0x1
.L2FC:
/* 02FC */ addu   $v0, $v1, $s3
/* 0300 */ sltu   $at, $s0, $v0
/* 0304 */ bnel   $at, $zero, .L294
/* 0308 */ lbu    $t6, 0x8E($s0)
/* 030C */ or     $s2, $zero, $zero
.L310:
/* 0310 */ lbu    $t3, 0x51($s1)
/* 0314 */ lbu    $t5, 0x50($s1)
/* 0318 */ lui    $at, 0x40A0
/* 031C */ ori    $t4, $t3, 0x80
/* 0320 */ blez   $t5, .L374
/* 0324 */ sb     $t4, 0x51($s1)
/* 0328 */ mtc1   $at, $f20
/* 032C */ or     $s0, $s1, $zero
.L330:
/* 0330 */ lw     $a0, 0x0($s0)
/* 0334 */ lwc1   $f4, 0x10($s4)
/* 0338 */ lw     $a1, 0xC($s4)
/* 033C */ lw     $t6, 0x68($a0)
/* 0340 */ add.s  $f6, $f4, $f20
/* 0344 */ lw     $a3, 0x14($s4)
/* 0348 */ lw     $t7, 0x0($t6)
/* 034C */ mfc1   $a2, $f6
/* 0350 */ lw     $t9, 0x28($t7)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lbu    $t8, 0x50($s1)
/* 0360 */ addiu  $s2, $s2, 0x1
/* 0364 */ addiu  $s0, $s0, 0x4
/* 0368 */ slt    $at, $s2, $t8
/* 036C */ bnez   $at, .L330
/* 0370 */ lw     $gp, 0x30($sp)
.L374:
/* 0374 */ or     $v0, $zero, $zero
/* 0378 */ lw     $ra, 0x34($sp)
/* 037C */ ldc1   $f20, 0x10($sp)
/* 0380 */ lw     $s0, 0x1C($sp)
/* 0384 */ lw     $s1, 0x20($sp)
/* 0388 */ lw     $s2, 0x24($sp)
/* 038C */ lw     $s3, 0x28($sp)
/* 0390 */ lw     $s4, 0x2C($sp)
/* 0394 */ jr     $ra
/* 0398 */ addiu  $sp, $sp, 0x38

# creates a LanternFireFly (0x43C) at the lantern
glabel FireFlyLantern_createFireFly
/* 039C */ lui    $gp, 0x0
/* 03A0 */ ori    $gp, $gp, 0x0
/* 03A4 */ nop
/* 03A8 */ addiu  $sp, $sp, -0x28
/* 03AC */ sw     $ra, 0x24($sp)
/* 03B0 */ sw     $gp, 0x20($sp)
/* 03B4 */ sw     $a0, 0x28($sp)
/* 03B8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 03BC */ addiu  $a0, $zero, 0x24
/* 03C0 */ addiu  $a1, $zero, 0x43C
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $v1, 0x28($sp)
/* 03D0 */ lw     $gp, 0x20($sp)
/* 03D4 */ addiu  $t6, $zero, 0x43C
/* 03D8 */ addiu  $t7, $zero, 0x9
/* 03DC */ addiu  $t8, $zero, 0x2
/* 03E0 */ addiu  $t9, $zero, 0xFF
/* 03E4 */ addiu  $t0, $zero, 0x4
/* 03E8 */ addiu  $t1, $zero, 0x8
/* 03EC */ sh     $t6, 0x0($v0)
/* 03F0 */ sb     $t7, 0x2($v0)
/* 03F4 */ sb     $t8, 0x4($v0)
/* 03F8 */ sb     $t9, 0x6($v0)
/* 03FC */ sb     $t0, 0x5($v0)
/* 0400 */ sb     $t1, 0x7($v0)
/* 0404 */ lwc1   $f4, 0xC($v1)
/* 0408 */ lui    $at, 0x4000
/* 040C */ mtc1   $at, $f8
/* 0410 */ swc1   $f4, 0x8($v0)
/* 0414 */ lwc1   $f6, 0x10($v1)
/* 0418 */ addiu  $t2, $zero, 0x4
/* 041C */ addiu  $t3, $zero, 0xA28
/* 0420 */ add.s  $f10, $f6, $f8
/* 0424 */ addiu  $t4, $zero, 0x28
/* 0428 */ addiu  $t5, $zero, 0x1E
/* 042C */ or     $a0, $v0, $zero
/* 0430 */ swc1   $f10, 0xC($v0)
/* 0434 */ lwc1   $f16, 0x14($v1)
/* 0438 */ sb     $t2, 0x19($v0)
/* 043C */ sh     $t3, 0x1A($v0)
/* 0440 */ sh     $t4, 0x1C($v0)
/* 0444 */ sb     $t5, 0x18($v0)
/* 0448 */ swc1   $f16, 0x10($v0)
/* 044C */ lw     $t9, GOT_objSetupObject($gp)
/* 0450 */ lw     $t6, 0x30($v1)
/* 0454 */ addiu  $a1, $zero, 0x5
/* 0458 */ addiu  $a2, $zero, -0x1
/* 045C */ addiu  $a3, $zero, -0x1
/* 0460 */ jalr   $t9
/* 0464 */ sw     $t6, 0x10($sp)
/* 0468 */ lw     $gp, 0x20($sp)
/* 046C */ lw     $ra, 0x24($sp)
/* 0470 */ addiu  $sp, $sp, 0x28
/* 0474 */ jr     $ra
/* 0478 */ nop
/* 047C */ nop
