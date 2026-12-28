# DLL 629 (id 0x81A4): VFP_DoorSwitch (objects: VFP_DoorSwitch, VFP_LiftIndicat)
# text 0x490, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   VFP_DoorSwitch_ctor
dll_dtor   VFP_DoorSwitch_dtor
dll_export VFP_DoorSwitch_setup  # 0
dll_export VFP_DoorSwitch_control  # 1
dll_export VFP_DoorSwitch_update  # 2
dll_export VFP_DoorSwitch_print  # 3
dll_export VFP_DoorSwitch_free  # 4
dll_export VFP_DoorSwitch_getModelFlags  # 5
dll_export VFP_DoorSwitch_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objDrawModel, 0x14
got_import gDLL_expgfx, 0x18
got_import D_8008C958, 0x1C
got_import gDLL_amsfx, 0x20
got_import gDLL_partfx, 0x24
got_import dllLoad, 0x28
got_import dllFree, 0x2C
got_import objSetModelNo, 0x30
dll_gp_relocs
    .word VFP_DoorSwitch_setup
    .word VFP_DoorSwitch_control
    .word VFP_DoorSwitch_print
    .word VFP_DoorSwitch_free
    .word VFP_DoorSwitch_controlSwitch
    .word VFP_DoorSwitch_controlLiftIndicator
dll_data_relocs
dll_got_end

dll_text

glabel VFP_DoorSwitch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_DoorSwitch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_DoorSwitch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lw     $v1, 0xB8($a2)
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ sh     $t7, 0x0($a2)
/* 004C */ lb     $t8, 0x19($a1)
/* 0050 */ sll    $t9, $t8, 8
/* 0054 */ sh     $t9, 0x4($a2)
/* 0058 */ lh     $t0, 0x1C($a1)
/* 005C */ sh     $t0, 0x2($a2)
/* 0060 */ lh     $t1, 0x1E($a1)
/* 0064 */ sh     $t1, 0x0($v1)
/* 0068 */ lh     $t2, 0x1A($a1)
/* 006C */ lh     $a0, 0x0($v1)
/* 0070 */ sh     $t2, 0x2($v1)
/* 0074 */ lw     $t9, GOT_bitTableGet($gp)
/* 0078 */ sw     $a2, 0x28($sp)
/* 007C */ sw     $v1, 0x24($sp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $v1, 0x24($sp)
/* 0090 */ beqz   $v0, .LA0
/* 0094 */ lw     $a2, 0x28($sp)
/* 0098 */ addiu  $t3, $zero, 0x1
/* 009C */ sb     $t3, 0x4($v1)
.LA0:
/* 00A0 */ lh     $t4, 0x46($a2)
/* 00A4 */ addiu  $at, $zero, 0x3E7
/* 00A8 */ bnel   $t4, $at, .LC8
/* 00AC */ lhu    $t7, 0xB0($a2)
/* 00B0 */ lbu    $t5, 0x4($v1)
/* 00B4 */ addiu  $t6, $zero, 0x1
/* 00B8 */ beql   $t5, $zero, .LC8
/* 00BC */ lhu    $t7, 0xB0($a2)
/* 00C0 */ sb     $t6, 0xAD($a2)
/* 00C4 */ lhu    $t7, 0xB0($a2)
.LC8:
/* 00C8 */ ori    $t8, $t7, 0x2000
/* 00CC */ sh     $t8, 0xB0($a2)
/* 00D0 */ lw     $ra, 0x1C($sp)
/* 00D4 */ jr     $ra
/* 00D8 */ addiu  $sp, $sp, 0x28

# export 1
glabel VFP_DoorSwitch_control
/* 00DC */ lui    $gp, 0x0
/* 00E0 */ ori    $gp, $gp, 0x0
/* 00E4 */ nop
/* 00E8 */ addiu  $sp, $sp, -0x20
/* 00EC */ sw     $ra, 0x1C($sp)
/* 00F0 */ sw     $gp, 0x18($sp)
/* 00F4 */ lh     $t6, 0x46($a0)
/* 00F8 */ addiu  $at, $zero, 0x3E7
/* 00FC */ beq    $t6, $at, .L11C
/* 0100 */ nop
/* 0104 */ lw     $t9, GOT_text($gp)
/* 0108 */ addiu  $t9, $t9, %lo(VFP_DoorSwitch_controlSwitch)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ b      .L130
/* 0118 */ lw     $gp, 0x18($sp)
.L11C:
/* 011C */ lw     $t9, GOT_text($gp)
/* 0120 */ addiu  $t9, $t9, %lo(VFP_DoorSwitch_controlLiftIndicator)
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lw     $gp, 0x18($sp)
.L130:
/* 0130 */ lw     $ra, 0x1C($sp)
/* 0134 */ addiu  $sp, $sp, 0x20
/* 0138 */ jr     $ra
/* 013C */ nop

# export 2
glabel VFP_DoorSwitch_update
/* 0140 */ sw     $a0, 0x0($sp)
/* 0144 */ jr     $ra
/* 0148 */ nop

# export 3
glabel VFP_DoorSwitch_print
/* 014C */ lui    $gp, 0x0
/* 0150 */ ori    $gp, $gp, 0x0
/* 0154 */ nop
/* 0158 */ addiu  $sp, $sp, -0x28
/* 015C */ sw     $ra, 0x24($sp)
/* 0160 */ sw     $gp, 0x20($sp)
/* 0164 */ lh     $t6, 0x46($a0)
/* 0168 */ addiu  $at, $zero, 0x3E7
/* 016C */ lw     $v0, 0xB8($a0)
/* 0170 */ beq    $t6, $at, .L194
/* 0174 */ lb     $t7, 0x3F($sp)
/* 0178 */ beql   $t7, $zero, .L1C4
/* 017C */ lw     $ra, 0x24($sp)
/* 0180 */ lbu    $t8, 0x4($v0)
/* 0184 */ beqz   $t8, .L1A0
/* 0188 */ nop
/* 018C */ b      .L1C4
/* 0190 */ lw     $ra, 0x24($sp)
.L194:
/* 0194 */ lb     $t9, 0x3F($sp)
/* 0198 */ beql   $t9, $zero, .L1C4
/* 019C */ lw     $ra, 0x24($sp)
.L1A0:
/* 01A0 */ lw     $t9, GOT_objDrawModel($gp)
/* 01A4 */ lw     $t0, 0x38($sp)
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f18
/* 01B0 */ sw     $t0, 0x10($sp)
/* 01B4 */ jalr   $t9
/* 01B8 */ swc1   $f18, 0x14($sp)
/* 01BC */ lw     $gp, 0x20($sp)
/* 01C0 */ lw     $ra, 0x24($sp)
.L1C4:
/* 01C4 */ addiu  $sp, $sp, 0x28
/* 01C8 */ jr     $ra
/* 01CC */ nop

# export 4
glabel VFP_DoorSwitch_free
/* 01D0 */ lui    $gp, 0x0
/* 01D4 */ ori    $gp, $gp, 0x0
/* 01D8 */ nop
/* 01DC */ addiu  $sp, $sp, -0x20
/* 01E0 */ sw     $ra, 0x1C($sp)
/* 01E4 */ sw     $gp, 0x18($sp)
/* 01E8 */ sw     $a1, 0x24($sp)
/* 01EC */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 01F0 */ lw     $t6, 0x0($t6)
/* 01F4 */ lw     $t7, 0x0($t6)
/* 01F8 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $gp, 0x18($sp)
/* 0208 */ lw     $ra, 0x1C($sp)
/* 020C */ addiu  $sp, $sp, 0x20
/* 0210 */ jr     $ra
/* 0214 */ nop

# export 5
glabel VFP_DoorSwitch_getModelFlags
/* 0218 */ sw     $a0, 0x0($sp)
/* 021C */ or     $v0, $zero, $zero
/* 0220 */ jr     $ra
/* 0224 */ nop

# export 6
glabel VFP_DoorSwitch_getStateSize
/* 0228 */ sw     $a0, 0x0($sp)
/* 022C */ sw     $a1, 0x4($sp)
/* 0230 */ addiu  $v0, $zero, 0x6
/* 0234 */ jr     $ra
/* 0238 */ nop

# turns; when its bit is set: sound, 39 particles and an effect of DLL 0x1003
glabel VFP_DoorSwitch_controlSwitch
/* 023C */ lui    $gp, 0x0
/* 0240 */ ori    $gp, $gp, 0x0
/* 0244 */ nop
/* 0248 */ addiu  $sp, $sp, -0x40
/* 024C */ sw     $s2, 0x30($sp)
/* 0250 */ or     $s2, $a0, $zero
/* 0254 */ sw     $ra, 0x3C($sp)
/* 0258 */ sw     $gp, 0x38($sp)
/* 025C */ sw     $s3, 0x34($sp)
/* 0260 */ sw     $s1, 0x2C($sp)
/* 0264 */ sw     $s0, 0x28($sp)
/* 0268 */ lw     $at, GOT_D_8008C958($gp)
/* 026C */ lw     $s3, 0xB8($s2)
/* 0270 */ lh     $t2, 0x4($s2)
/* 0274 */ lwc1   $f4, 0x0($at)
/* 0278 */ lh     $t6, 0x2($s3)
/* 027C */ trunc.w.s $f6, $f4
/* 0280 */ mfc1   $t8, $f6
/* 0284 */ nop
/* 0288 */ sll    $t9, $t8, 16
/* 028C */ sra    $t0, $t9, 16
/* 0290 */ multu  $t6, $t0
/* 0294 */ mflo   $t1
/* 0298 */ addu   $t3, $t2, $t1
/* 029C */ sh     $t3, 0x4($s2)
/* 02A0 */ lbu    $t4, 0x4($s3)
/* 02A4 */ bnel   $t4, $zero, .L3BC
/* 02A8 */ lw     $ra, 0x3C($sp)
/* 02AC */ lw     $t9, GOT_bitTableGet($gp)
/* 02B0 */ lh     $a0, 0x0($s3)
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ beqz   $v0, .L3B8
/* 02C0 */ lw     $gp, 0x38($sp)
/* 02C4 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 02C8 */ sw     $zero, 0x10($sp)
/* 02CC */ sw     $zero, 0x14($sp)
/* 02D0 */ lw     $t5, 0x0($t5)
/* 02D4 */ sw     $zero, 0x18($sp)
/* 02D8 */ or     $a0, $s2, $zero
/* 02DC */ lw     $t7, 0x0($t5)
/* 02E0 */ addiu  $a1, $zero, 0xB55
/* 02E4 */ addiu  $a2, $zero, 0x7F
/* 02E8 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 02EC */ or     $a3, $zero, $zero
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ addiu  $v1, $zero, 0x28
/* 02FC */ lw     $gp, 0x38($sp)
/* 0300 */ beqz   $v1, .L34C
/* 0304 */ addiu  $s0, $zero, 0x27
/* 0308 */ lw     $s1, GOT_gDLL_partfx($gp)
.L30C:
/* 030C */ lw     $t6, 0x0($s1)
/* 0310 */ addiu  $t8, $zero, -0x1
/* 0314 */ sw     $t8, 0x10($sp)
/* 0318 */ sw     $zero, 0x14($sp)
/* 031C */ lw     $t0, 0x0($t6)
/* 0320 */ or     $a0, $s2, $zero
/* 0324 */ addiu  $a1, $zero, 0x551
/* 0328 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 032C */ or     $a2, $zero, $zero
/* 0330 */ addiu  $a3, $zero, 0x2
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ or     $v1, $s0, $zero
/* 0340 */ lw     $gp, 0x38($sp)
/* 0344 */ bnez   $s0, .L30C
/* 0348 */ addiu  $s0, $s0, -0x1
.L34C:
/* 034C */ lw     $t9, GOT_dllLoad($gp)
/* 0350 */ addiu  $a0, $zero, 0x1003
/* 0354 */ addiu  $a1, $zero, 0x1
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x38($sp)
/* 0364 */ addiu  $t2, $zero, -0x1
/* 0368 */ sw     $t2, 0x10($sp)
/* 036C */ lw     $at, GOT_data($gp)
/* 0370 */ sw     $zero, 0x14($sp)
/* 0374 */ or     $a0, $s2, $zero
/* 0378 */ sw     $v0, %lo(data_0)($at)
/* 037C */ lw     $t1, 0x0($v0)
/* 0380 */ addiu  $a1, $zero, 0x11
/* 0384 */ or     $a2, $zero, $zero
/* 0388 */ lw     $t9, 0x4($t1)
/* 038C */ addiu  $a3, $zero, 0x2
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x38($sp)
/* 039C */ lw     $t9, GOT_dllFree($gp)
/* 03A0 */ lw     $a0, GOT_data($gp)
/* 03A4 */ jalr   $t9
/* 03A8 */ lw     $a0, %lo(data_0)($a0)
/* 03AC */ lw     $gp, 0x38($sp)
/* 03B0 */ addiu  $t3, $zero, 0x1
/* 03B4 */ sb     $t3, 0x4($s3)
.L3B8:
/* 03B8 */ lw     $ra, 0x3C($sp)
.L3BC:
/* 03BC */ lw     $s0, 0x28($sp)
/* 03C0 */ lw     $s1, 0x2C($sp)
/* 03C4 */ lw     $s2, 0x30($sp)
/* 03C8 */ lw     $s3, 0x34($sp)
/* 03CC */ jr     $ra
/* 03D0 */ addiu  $sp, $sp, 0x40

# VFP_LiftIndicat (0x3E7): second model when its bit is set
glabel VFP_DoorSwitch_controlLiftIndicator
/* 03D4 */ lui    $gp, 0x0
/* 03D8 */ ori    $gp, $gp, 0x0
/* 03DC */ nop
/* 03E0 */ addiu  $sp, $sp, -0x38
/* 03E4 */ sw     $ra, 0x2C($sp)
/* 03E8 */ sw     $gp, 0x28($sp)
/* 03EC */ sw     $a0, 0x38($sp)
/* 03F0 */ lw     $t6, 0x38($sp)
/* 03F4 */ lw     $v0, 0xB8($t6)
/* 03F8 */ lbu    $t7, 0x4($v0)
/* 03FC */ bnel   $t7, $zero, .L480
/* 0400 */ lw     $ra, 0x2C($sp)
/* 0404 */ lw     $t9, GOT_bitTableGet($gp)
/* 0408 */ lh     $a0, 0x0($v0)
/* 040C */ sw     $v0, 0x34($sp)
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ beqz   $v0, .L47C
/* 041C */ lw     $gp, 0x28($sp)
/* 0420 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0424 */ sw     $zero, 0x10($sp)
/* 0428 */ sw     $zero, 0x14($sp)
/* 042C */ lw     $t8, 0x0($t8)
/* 0430 */ sw     $zero, 0x18($sp)
/* 0434 */ lw     $a0, 0x38($sp)
/* 0438 */ lw     $t9, 0x0($t8)
/* 043C */ addiu  $a1, $zero, 0xB55
/* 0440 */ addiu  $a2, $zero, 0x7F
/* 0444 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0448 */ or     $a3, $zero, $zero
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x28($sp)
/* 0458 */ lw     $a0, 0x38($sp)
/* 045C */ addiu  $a1, $zero, 0x1
/* 0460 */ lw     $t9, GOT_objSetModelNo($gp)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $t1, 0x34($sp)
/* 0470 */ lw     $gp, 0x28($sp)
/* 0474 */ addiu  $t0, $zero, 0x1
/* 0478 */ sb     $t0, 0x4($t1)
.L47C:
/* 047C */ lw     $ra, 0x2C($sp)
.L480:
/* 0480 */ addiu  $sp, $sp, 0x38
/* 0484 */ jr     $ra
/* 0488 */ nop
/* 048C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
