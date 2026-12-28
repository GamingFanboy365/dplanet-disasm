# DLL 441 (id 0x80E8): MMP_levelcontro (objects: MMP_levelcontro)
# text 0x440, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   MMP_levelcontro_ctor
dll_dtor   MMP_levelcontro_dtor
dll_export MMP_levelcontro_setup  # 0
dll_export MMP_levelcontro_control  # 1
dll_export MMP_levelcontro_update  # 2
dll_export MMP_levelcontro_print  # 3
dll_export MMP_levelcontro_free  # 4
dll_export MMP_levelcontro_getModelFlags  # 5
dll_export MMP_levelcontro_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import gDLL_amsfx, 0x14
got_import envFxActionStart, 0x18
got_import envLightFxStart, 0x1C
got_import gDLL_amseq2, 0x20
got_import objDrawModel, 0x24
got_func   MMP_levelcontro_control, 0x28
dll_gp_relocs
    .word MMP_levelcontro_setup
    .word MMP_levelcontro_control
    .word MMP_levelcontro_print
    .word MMP_levelcontro_free
    .word MMP_levelcontro_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel MMP_levelcontro_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MMP_levelcontro_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MMP_levelcontro_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lhu    $t6, 0xB0($a0)
/* 0030 */ lw     $t9, GOT_text($gp)
/* 0034 */ addiu  $t8, $zero, 0x1
/* 0038 */ ori    $t7, $t6, 0x6000
/* 003C */ addiu  $t9, $t9, %lo(MMP_levelcontro_seqCallback)
/* 0040 */ sh     $t7, 0xB0($a0)
/* 0044 */ sw     $t8, 0xDC($a0)
/* 0048 */ sw     $t9, 0xBC($a0)
/* 004C */ jr     $ra
/* 0050 */ nop

# export 1
glabel MMP_levelcontro_control
/* 0054 */ lui    $gp, 0x0
/* 0058 */ ori    $gp, $gp, 0x0
/* 005C */ nop
/* 0060 */ addiu  $sp, $sp, -0x30
/* 0064 */ sw     $s1, 0x24($sp)
/* 0068 */ or     $s1, $a0, $zero
/* 006C */ sw     $ra, 0x2C($sp)
/* 0070 */ sw     $gp, 0x28($sp)
/* 0074 */ sw     $s0, 0x20($sp)
/* 0078 */ lw     $t6, 0xDC($s1)
/* 007C */ beqz   $t6, .L170
/* 0080 */ nop
/* 0084 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x28($sp)
/* 0094 */ or     $s0, $v0, $zero
/* 0098 */ addiu  $a0, $zero, 0x10
/* 009C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 00A0 */ lw     $t7, 0x0($t7)
/* 00A4 */ lw     $t8, 0x0($t7)
/* 00A8 */ lw     $t9, 0x50($t8)  # gDLL_amsfx[19]
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ lw     $gp, 0x28($sp)
/* 00B8 */ or     $a0, $s1, $zero
/* 00BC */ or     $a1, $s0, $zero
/* 00C0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 00C4 */ addiu  $a2, $zero, 0x13A
/* 00C8 */ or     $a3, $zero, $zero
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x28($sp)
/* 00D8 */ or     $a0, $s1, $zero
/* 00DC */ or     $a1, $s0, $zero
/* 00E0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 00E4 */ addiu  $a2, $zero, 0x138
/* 00E8 */ or     $a3, $zero, $zero
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ lw     $gp, 0x28($sp)
/* 00F8 */ or     $a0, $s1, $zero
/* 00FC */ or     $a1, $s0, $zero
/* 0100 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0104 */ addiu  $a2, $zero, 0x139
/* 0108 */ or     $a3, $zero, $zero
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x28($sp)
/* 0118 */ or     $a0, $s1, $zero
/* 011C */ or     $a1, $s0, $zero
/* 0120 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0124 */ addiu  $a2, $zero, 0x1DC
/* 0128 */ or     $a3, $zero, $zero
/* 012C */ sw     $zero, 0x10($sp)
/* 0130 */ jalr   $t9
/* 0134 */ sw     $zero, 0x14($sp)
/* 0138 */ lw     $gp, 0x28($sp)
/* 013C */ sw     $zero, 0x10($sp)
/* 0140 */ or     $a0, $s1, $zero
/* 0144 */ lw     $t0, GOT_gDLL_amseq2($gp)
/* 0148 */ addiu  $a1, $zero, 0xF
/* 014C */ or     $a2, $zero, $zero
/* 0150 */ lw     $t0, 0x0($t0)
/* 0154 */ or     $a3, $zero, $zero
/* 0158 */ lw     $t1, 0x0($t0)
/* 015C */ lw     $t9, 0x4($t1)  # gDLL_amseq2[0]
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x28($sp)
/* 016C */ sw     $zero, 0xDC($s1)
.L170:
/* 0170 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0174 */ lw     $t2, 0x0($t2)
/* 0178 */ lw     $t3, 0x0($t2)
/* 017C */ lw     $t9, 0x4C($t3)  # gDLL_amsfx[18]
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x28($sp)
/* 018C */ lw     $ra, 0x2C($sp)
/* 0190 */ lw     $s0, 0x20($sp)
/* 0194 */ lw     $s1, 0x24($sp)
/* 0198 */ jr     $ra
/* 019C */ addiu  $sp, $sp, 0x30

# export 2
glabel MMP_levelcontro_update
/* 01A0 */ sw     $a0, 0x0($sp)
/* 01A4 */ jr     $ra
/* 01A8 */ nop

# export 3
glabel MMP_levelcontro_print
/* 01AC */ lui    $gp, 0x0
/* 01B0 */ ori    $gp, $gp, 0x0
/* 01B4 */ nop
/* 01B8 */ addiu  $sp, $sp, -0x28
/* 01BC */ sw     $ra, 0x24($sp)
/* 01C0 */ sw     $gp, 0x20($sp)
/* 01C4 */ lb     $t6, 0x3F($sp)
/* 01C8 */ lw     $t7, 0x38($sp)
/* 01CC */ lui    $at, 0x3F80
/* 01D0 */ beql   $t6, $zero, .L1F4
/* 01D4 */ lw     $ra, 0x24($sp)
/* 01D8 */ lw     $t9, GOT_objDrawModel($gp)
/* 01DC */ mtc1   $at, $f18
/* 01E0 */ sw     $t7, 0x10($sp)
/* 01E4 */ jalr   $t9
/* 01E8 */ swc1   $f18, 0x14($sp)
/* 01EC */ lw     $gp, 0x20($sp)
/* 01F0 */ lw     $ra, 0x24($sp)
.L1F4:
/* 01F4 */ addiu  $sp, $sp, 0x28
/* 01F8 */ jr     $ra
/* 01FC */ nop

# export 4
glabel MMP_levelcontro_free
/* 0200 */ lui    $gp, 0x0
/* 0204 */ ori    $gp, $gp, 0x0
/* 0208 */ nop
/* 020C */ addiu  $sp, $sp, -0x28
/* 0210 */ sw     $ra, 0x24($sp)
/* 0214 */ sw     $gp, 0x20($sp)
/* 0218 */ sw     $a0, 0x28($sp)
/* 021C */ sw     $a1, 0x2C($sp)
/* 0220 */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 0224 */ sw     $zero, 0x10($sp)
/* 0228 */ lw     $a0, 0x28($sp)
/* 022C */ lw     $t6, 0x0($t6)
/* 0230 */ addiu  $a1, $zero, 0xF
/* 0234 */ or     $a2, $zero, $zero
/* 0238 */ lw     $t7, 0x0($t6)
/* 023C */ or     $a3, $zero, $zero
/* 0240 */ lw     $t9, 0x8($t7)  # gDLL_amseq2[1]
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x20($sp)
/* 0250 */ sw     $zero, 0x10($sp)
/* 0254 */ lw     $a0, 0x28($sp)
/* 0258 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 025C */ addiu  $a1, $zero, 0x107
/* 0260 */ or     $a2, $zero, $zero
/* 0264 */ lw     $t8, 0x0($t8)
/* 0268 */ or     $a3, $zero, $zero
/* 026C */ lw     $t0, 0x0($t8)
/* 0270 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lw     $gp, 0x20($sp)
/* 0280 */ lw     $ra, 0x24($sp)
/* 0284 */ addiu  $sp, $sp, 0x28
/* 0288 */ jr     $ra
/* 028C */ nop

# export 5
glabel MMP_levelcontro_getModelFlags
/* 0290 */ sw     $a0, 0x0($sp)
/* 0294 */ or     $v0, $zero, $zero
/* 0298 */ jr     $ra
/* 029C */ nop

# export 6
glabel MMP_levelcontro_getStateSize
/* 02A0 */ sw     $a0, 0x0($sp)
/* 02A4 */ sw     $a1, 0x4($sp)
/* 02A8 */ or     $v0, $zero, $zero
/* 02AC */ jr     $ra
/* 02B0 */ nop

# Events 1 and 2 change weather and light; runs the normal control as well.
glabel MMP_levelcontro_seqCallback
/* 02B4 */ lui    $gp, 0x0
/* 02B8 */ ori    $gp, $gp, 0x0
/* 02BC */ nop
/* 02C0 */ addiu  $sp, $sp, -0x40
/* 02C4 */ sw     $s3, 0x2C($sp)
/* 02C8 */ sw     $s1, 0x24($sp)
/* 02CC */ or     $s1, $a2, $zero
/* 02D0 */ or     $s3, $a0, $zero
/* 02D4 */ sw     $ra, 0x3C($sp)
/* 02D8 */ sw     $gp, 0x38($sp)
/* 02DC */ sw     $s5, 0x34($sp)
/* 02E0 */ sw     $s4, 0x30($sp)
/* 02E4 */ sw     $s2, 0x28($sp)
/* 02E8 */ sw     $s0, 0x20($sp)
/* 02EC */ sw     $a1, 0x44($sp)
/* 02F0 */ sw     $a3, 0x4C($sp)
/* 02F4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lbu    $a0, 0x98($s1)
/* 0304 */ lw     $gp, 0x38($sp)
/* 0308 */ or     $s0, $v0, $zero
/* 030C */ blez   $a0, .L400
/* 0310 */ sb     $zero, 0x62($s1)
/* 0314 */ or     $s2, $s1, $zero
/* 0318 */ addiu  $s5, $zero, 0x2
/* 031C */ addiu  $s4, $zero, 0x1
/* 0320 */ lbu    $v0, 0x8E($s2)
.L324:
/* 0324 */ or     $a1, $s0, $zero
/* 0328 */ beq    $v0, $s4, .L340
/* 032C */ nop
/* 0330 */ beq    $v0, $s5, .L3AC
/* 0334 */ or     $a1, $s0, $zero
/* 0338 */ b      .L3F0
/* 033C */ addu   $v1, $a0, $s1
.L340:
/* 0340 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0344 */ or     $a0, $s3, $zero
/* 0348 */ addiu  $a2, $zero, 0x13B
/* 034C */ jalr   $t9
/* 0350 */ or     $a3, $zero, $zero
/* 0354 */ lw     $gp, 0x38($sp)
/* 0358 */ or     $a0, $s3, $zero
/* 035C */ or     $a1, $s0, $zero
/* 0360 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0364 */ addiu  $a2, $zero, 0x263
/* 0368 */ or     $a3, $zero, $zero
/* 036C */ sw     $zero, 0x10($sp)
/* 0370 */ jalr   $t9
/* 0374 */ sw     $zero, 0x14($sp)
/* 0378 */ lw     $gp, 0x38($sp)
/* 037C */ or     $a0, $s3, $zero
/* 0380 */ or     $a1, $s0, $zero
/* 0384 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0388 */ addiu  $a2, $zero, 0x264
/* 038C */ or     $a3, $zero, $zero
/* 0390 */ sw     $zero, 0x10($sp)
/* 0394 */ jalr   $t9
/* 0398 */ sw     $zero, 0x14($sp)
/* 039C */ lbu    $a0, 0x98($s1)
/* 03A0 */ lw     $gp, 0x38($sp)
/* 03A4 */ b      .L3F0
/* 03A8 */ addu   $v1, $a0, $s1
.L3AC:
/* 03AC */ lw     $t9, GOT_envFxActionStart($gp)
/* 03B0 */ or     $a0, $s3, $zero
/* 03B4 */ addiu  $a2, $zero, 0x138
/* 03B8 */ jalr   $t9
/* 03BC */ or     $a3, $zero, $zero
/* 03C0 */ lw     $gp, 0x38($sp)
/* 03C4 */ or     $a0, $s3, $zero
/* 03C8 */ or     $a1, $s0, $zero
/* 03CC */ lw     $t9, GOT_envLightFxStart($gp)
/* 03D0 */ addiu  $a2, $zero, 0x1DC
/* 03D4 */ or     $a3, $zero, $zero
/* 03D8 */ sw     $zero, 0x10($sp)
/* 03DC */ jalr   $t9
/* 03E0 */ sw     $zero, 0x14($sp)
/* 03E4 */ lbu    $a0, 0x98($s1)
/* 03E8 */ lw     $gp, 0x38($sp)
/* 03EC */ addu   $v1, $a0, $s1
.L3F0:
/* 03F0 */ addiu  $s2, $s2, 0x1
/* 03F4 */ sltu   $at, $s2, $v1
/* 03F8 */ bnel   $at, $zero, .L324
/* 03FC */ lbu    $v0, 0x8E($s2)
.L400:
/* 0400 */ lw     $t9, GOT_MMP_levelcontro_control($gp)
/* 0404 */ or     $a0, $s3, $zero
/* 0408 */ jalr   $t9
/* 040C */ nop
/* 0410 */ lw     $gp, 0x38($sp)
/* 0414 */ or     $v0, $zero, $zero
/* 0418 */ lw     $ra, 0x3C($sp)
/* 041C */ lw     $s0, 0x20($sp)
/* 0420 */ lw     $s1, 0x24($sp)
/* 0424 */ lw     $s2, 0x28($sp)
/* 0428 */ lw     $s3, 0x2C($sp)
/* 042C */ lw     $s4, 0x30($sp)
/* 0430 */ lw     $s5, 0x34($sp)
/* 0434 */ jr     $ra
/* 0438 */ addiu  $sp, $sp, 0x40
/* 043C */ nop
