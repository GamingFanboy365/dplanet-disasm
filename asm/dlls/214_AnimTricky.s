# DLL 214 (id 0x8005): AnimTricky (objects: AnimTricky, AnimKyte, AnimClub, AnimGuardClaw, BKfleshmelt, AnimSnowClaw, SpaceShip, DIMAnimSpellsto ... (178))
# text 0x4B0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   AnimTricky_ctor
dll_dtor   AnimTricky_dtor
dll_export AnimTricky_setup  # 0
dll_export AnimTricky_control  # 1
dll_export AnimTricky_update  # 2
dll_export AnimTricky_print  # 3
dll_export AnimTricky_free  # 4
dll_export AnimTricky_getModelFlags  # 5
dll_export AnimTricky_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023A00, 0x10
got_import gDLL_animseq, 0x14
got_import D_8008C950, 0x18
got_import func_80021150, 0x1C
got_import func_80035000, 0x20
got_import gDLL_amsfx, 0x24
got_import gDLL_amseq2, 0x28
dll_gp_relocs
    .word AnimTricky_setup
    .word AnimTricky_control
    .word AnimTricky_print
    .word AnimTricky_free
dll_data_relocs
dll_got_end

dll_text

glabel AnimTricky_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel AnimTricky_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel AnimTricky_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ sw     $s0, 0x18($sp)
/* 0030 */ or     $s0, $a1, $zero
/* 0034 */ or     $s1, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $a2, 0x38($sp)
/* 0044 */ lw     $t9, GOT_func_80023A00($gp)
/* 0048 */ or     $a0, $s1, $zero
/* 004C */ addiu  $a1, $zero, 0x64
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $a0, 0xB8($s1)
/* 005C */ lh     $t6, 0x1A($s0)
/* 0060 */ lw     $gp, 0x20($sp)
/* 0064 */ addiu  $v1, $zero, -0x1
/* 0068 */ sh     $v1, 0x7A($a0)
/* 006C */ sh     $t6, 0x76($a0)
/* 0070 */ lbu    $t7, 0x24($s0)
/* 0074 */ lui    $at, 0x3F80
/* 0078 */ mtc1   $at, $f0
/* 007C */ mtc1   $t7, $f4
/* 0080 */ lui    $at, 0x4F80
/* 0084 */ bgez   $t7, .L98
/* 0088 */ cvt.s.w $f6, $f4
/* 008C */ mtc1   $at, $f8
/* 0090 */ nop
/* 0094 */ add.s  $f6, $f6, $f8
.L98:
/* 0098 */ add.s  $f10, $f6, $f0
/* 009C */ sw     $v1, 0x28($a0)
/* 00A0 */ div.s  $f16, $f0, $f10
/* 00A4 */ swc1   $f16, 0x24($a0)
/* 00A8 */ lw     $v0, 0xDC($s1)
/* 00AC */ bnez   $v0, .LF4
/* 00B0 */ nop
/* 00B4 */ lh     $t8, 0x18($s0)
/* 00B8 */ addiu  $at, $zero, 0x1
/* 00BC */ beq    $t8, $at, .LF4
/* 00C0 */ nop
/* 00C4 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 00C8 */ or     $a1, $s0, $zero
/* 00CC */ lw     $t9, 0x0($t9)
/* 00D0 */ lw     $t0, 0x0($t9)
/* 00D4 */ lw     $t9, 0x1C($t0)  # gDLL_animseq[6]
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lh     $t1, 0x18($s0)
/* 00E4 */ lw     $gp, 0x20($sp)
/* 00E8 */ addiu  $t2, $t1, 0x1
/* 00EC */ b      .L168
/* 00F0 */ sw     $t2, 0xDC($s1)
.LF4:
/* 00F4 */ beql   $v0, $zero, .L16C
/* 00F8 */ lw     $v0, 0x64($s1)
/* 00FC */ lh     $t3, 0x18($s0)
/* 0100 */ addiu  $t4, $t3, 0x1
/* 0104 */ beql   $v0, $t4, .L16C
/* 0108 */ lw     $v0, 0x64($s1)
/* 010C */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0110 */ sw     $a0, 0x2C($sp)
/* 0114 */ lw     $t5, 0x0($t5)
/* 0118 */ lw     $t6, 0x0($t5)
/* 011C */ lw     $t9, 0x24($t6)  # gDLL_animseq[8]
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lh     $v0, 0x18($s0)
/* 012C */ addiu  $v1, $zero, -0x1
/* 0130 */ lw     $gp, 0x20($sp)
/* 0134 */ beq    $v1, $v0, .L160
/* 0138 */ lw     $a0, 0x2C($sp)
/* 013C */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0140 */ or     $a1, $s0, $zero
/* 0144 */ lw     $t7, 0x0($t7)
/* 0148 */ lw     $t8, 0x0($t7)
/* 014C */ lw     $t9, 0x1C($t8)  # gDLL_animseq[6]
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x20($sp)
/* 015C */ lh     $v0, 0x18($s0)
.L160:
/* 0160 */ addiu  $t0, $v0, 0x1
/* 0164 */ sw     $t0, 0xDC($s1)
.L168:
/* 0168 */ lw     $v0, 0x64($s1)
.L16C:
/* 016C */ addiu  $t1, $zero, 0x64
/* 0170 */ beql   $v0, $zero, .L18C
/* 0174 */ lw     $ra, 0x24($sp)
/* 0178 */ sb     $t1, 0x3A($v0)
/* 017C */ lw     $t3, 0x64($s1)
/* 0180 */ addiu  $t2, $zero, 0x96
/* 0184 */ sb     $t2, 0x3B($t3)
/* 0188 */ lw     $ra, 0x24($sp)
.L18C:
/* 018C */ lw     $s0, 0x18($sp)
/* 0190 */ lw     $s1, 0x1C($sp)
/* 0194 */ jr     $ra
/* 0198 */ addiu  $sp, $sp, 0x30

# export 1
glabel AnimTricky_control
/* 019C */ lui    $gp, 0x0
/* 01A0 */ ori    $gp, $gp, 0x0
/* 01A4 */ nop
/* 01A8 */ addiu  $sp, $sp, -0x50
/* 01AC */ sw     $ra, 0x1C($sp)
/* 01B0 */ sw     $gp, 0x18($sp)
/* 01B4 */ sw     $s0, 0x14($sp)
/* 01B8 */ lw     $v0, 0x4C($a0)
/* 01BC */ beql   $v0, $zero, .L308
/* 01C0 */ lw     $ra, 0x1C($sp)
/* 01C4 */ lh     $t6, 0x18($v0)
/* 01C8 */ addiu  $at, $zero, -0x1
/* 01CC */ beql   $t6, $at, .L308
/* 01D0 */ lw     $ra, 0x1C($sp)
/* 01D4 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 01D8 */ sw     $a0, 0x50($sp)
/* 01DC */ lw     $a1, GOT_D_8008C950($gp)
/* 01E0 */ lw     $t7, 0x0($t7)
/* 01E4 */ lbu    $a1, 0x0($a1)
/* 01E8 */ lw     $t8, 0x0($t7)
/* 01EC */ lw     $t9, 0x14($t8)  # gDLL_animseq[4]
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x18($sp)
/* 01FC */ beqz   $v0, .L304
/* 0200 */ sw     $v0, 0x4C($sp)
/* 0204 */ lw     $v0, 0x50($sp)
/* 0208 */ addiu  $t2, $zero, -0x2
/* 020C */ addiu  $a0, $sp, 0x4C
/* 0210 */ lh     $t3, 0xB4($v0)
/* 0214 */ bnel   $t2, $t3, .L308
/* 0218 */ lw     $ra, 0x1C($sp)
/* 021C */ lw     $a2, 0xB8($v0)
/* 0220 */ lw     $t9, GOT_func_80021150($gp)
/* 0224 */ addiu  $a1, $sp, 0x30
/* 0228 */ lb     $s0, 0x63($a2)
/* 022C */ jalr   $t9
/* 0230 */ sw     $zero, 0x38($sp)
/* 0234 */ lw     $t4, 0x30($sp)
/* 0238 */ lw     $gp, 0x18($sp)
/* 023C */ lw     $t1, 0x38($sp)
/* 0240 */ addiu  $t2, $zero, -0x2
/* 0244 */ or     $a3, $zero, $zero
/* 0248 */ blez   $t4, .L2B0
/* 024C */ sw     $zero, 0x4C($sp)
/* 0250 */ or     $a1, $v0, $zero
/* 0254 */ addiu  $t0, $zero, 0x10
.L258:
/* 0258 */ lw     $v1, 0x0($a1)
/* 025C */ lw     $t7, 0x4C($sp)
/* 0260 */ lh     $a0, 0xB4($v1)
/* 0264 */ bne    $s0, $a0, .L270
/* 0268 */ nop
/* 026C */ or     $t1, $v1, $zero
.L270:
/* 0270 */ bnel   $t2, $a0, .L29C
/* 0274 */ lw     $t9, 0x30($sp)
/* 0278 */ lh     $t5, 0x44($v1)
/* 027C */ bnel   $t0, $t5, .L29C
/* 0280 */ lw     $t9, 0x30($sp)
/* 0284 */ lw     $a2, 0xB8($v1)
/* 0288 */ lb     $t6, 0x63($a2)
/* 028C */ bnel   $s0, $t6, .L29C
/* 0290 */ lw     $t9, 0x30($sp)
/* 0294 */ addiu  $a3, $a3, 0x1
/* 0298 */ lw     $t9, 0x30($sp)
.L29C:
/* 029C */ addiu  $t8, $t7, 0x1
/* 02A0 */ sw     $t8, 0x4C($sp)
/* 02A4 */ slt    $at, $t8, $t9
/* 02A8 */ bnez   $at, .L258
/* 02AC */ addiu  $a1, $a1, 0x4
.L2B0:
/* 02B0 */ slti   $at, $a3, 0x2
/* 02B4 */ beql   $at, $zero, .L2FC
/* 02B8 */ lw     $t6, 0x50($sp)
/* 02BC */ beql   $t1, $zero, .L2FC
/* 02C0 */ lw     $t6, 0x50($sp)
/* 02C4 */ lh     $t3, 0xB4($t1)
/* 02C8 */ addiu  $v0, $zero, -0x1
/* 02CC */ beql   $v0, $t3, .L2FC
/* 02D0 */ lw     $t6, 0x50($sp)
/* 02D4 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 02D8 */ sh     $v0, 0xB4($t1)
/* 02DC */ or     $a0, $s0, $zero
/* 02E0 */ lw     $t4, 0x0($t4)
/* 02E4 */ lw     $t5, 0x0($t4)
/* 02E8 */ lw     $t9, 0x4C($t5)  # gDLL_animseq[18]
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x18($sp)
/* 02F8 */ lw     $t6, 0x50($sp)
.L2FC:
/* 02FC */ addiu  $v0, $zero, -0x1
/* 0300 */ sh     $v0, 0xB4($t6)
.L304:
/* 0304 */ lw     $ra, 0x1C($sp)
.L308:
/* 0308 */ lw     $s0, 0x14($sp)
/* 030C */ addiu  $sp, $sp, 0x50
/* 0310 */ jr     $ra
/* 0314 */ nop

# export 2
glabel AnimTricky_update
/* 0318 */ sw     $a0, 0x0($sp)
/* 031C */ jr     $ra
/* 0320 */ nop

# export 3
glabel AnimTricky_print
/* 0324 */ lui    $gp, 0x0
/* 0328 */ ori    $gp, $gp, 0x0
/* 032C */ nop
/* 0330 */ addiu  $sp, $sp, -0x28
/* 0334 */ sw     $ra, 0x24($sp)
/* 0338 */ sw     $gp, 0x20($sp)
/* 033C */ lb     $t6, 0x3F($sp)
/* 0340 */ lw     $t7, 0x38($sp)
/* 0344 */ lui    $at, 0x3F80
/* 0348 */ beql   $t6, $zero, .L36C
/* 034C */ lw     $ra, 0x24($sp)
/* 0350 */ lw     $t9, GOT_func_80035000($gp)
/* 0354 */ mtc1   $at, $f18
/* 0358 */ sw     $t7, 0x10($sp)
/* 035C */ jalr   $t9
/* 0360 */ swc1   $f18, 0x14($sp)
/* 0364 */ lw     $gp, 0x20($sp)
/* 0368 */ lw     $ra, 0x24($sp)
.L36C:
/* 036C */ addiu  $sp, $sp, 0x28
/* 0370 */ jr     $ra
/* 0374 */ nop

# export 4
glabel AnimTricky_free
/* 0378 */ lui    $gp, 0x0
/* 037C */ ori    $gp, $gp, 0x0
/* 0380 */ nop
/* 0384 */ addiu  $sp, $sp, -0x40
/* 0388 */ sw     $ra, 0x34($sp)
/* 038C */ sw     $gp, 0x30($sp)
/* 0390 */ sw     $s3, 0x2C($sp)
/* 0394 */ sw     $s2, 0x28($sp)
/* 0398 */ sw     $s1, 0x24($sp)
/* 039C */ sw     $s0, 0x20($sp)
/* 03A0 */ sw     $a0, 0x40($sp)
/* 03A4 */ sw     $a1, 0x44($sp)
/* 03A8 */ lw     $t6, 0x40($sp)
/* 03AC */ lw     $t7, GOT_gDLL_animseq($gp)
/* 03B0 */ lw     $a0, 0xB8($t6)
/* 03B4 */ lw     $t7, 0x0($t7)
/* 03B8 */ sw     $a0, 0x3C($sp)
/* 03BC */ lw     $t8, 0x0($t7)
/* 03C0 */ lw     $t9, 0x24($t8)  # gDLL_animseq[8]
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x30($sp)
/* 03D0 */ or     $s0, $zero, $zero
/* 03D4 */ lw     $s1, 0x3C($sp)
/* 03D8 */ addiu  $s2, $zero, 0x10
/* 03DC */ lw     $s3, GOT_gDLL_amsfx($gp)
.L3E0:
/* 03E0 */ lw     $a0, 0x34($s1)
/* 03E4 */ beql   $a0, $zero, .L408
/* 03E8 */ addiu  $s0, $s0, 0x4
/* 03EC */ lw     $t0, 0x0($s3)
/* 03F0 */ lw     $t1, 0x0($t0)
/* 03F4 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lw     $gp, 0x30($sp)
/* 0404 */ addiu  $s0, $s0, 0x4
.L408:
/* 0408 */ bne    $s0, $s2, .L3E0
/* 040C */ addiu  $s1, $s1, 0x4
/* 0410 */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 0414 */ sw     $zero, 0x10($sp)
/* 0418 */ lw     $a0, 0x40($sp)
/* 041C */ lw     $t2, 0x0($t2)
/* 0420 */ ori    $a1, $zero, 0xFFFF
/* 0424 */ or     $a2, $zero, $zero
/* 0428 */ lw     $t3, 0x0($t2)
/* 042C */ or     $a3, $zero, $zero
/* 0430 */ lw     $t9, 0x8($t3)  # gDLL_amseq2[1]
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ lw     $t4, 0x3C($sp)
/* 0440 */ lw     $gp, 0x30($sp)
/* 0444 */ lw     $a0, 0x30($t4)
/* 0448 */ beql   $a0, $zero, .L46C
/* 044C */ lw     $ra, 0x34($sp)
/* 0450 */ lw     $t5, 0x0($s3)
/* 0454 */ lw     $t6, 0x0($t5)
/* 0458 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x30($sp)
/* 0468 */ lw     $ra, 0x34($sp)
.L46C:
/* 046C */ lw     $s0, 0x20($sp)
/* 0470 */ lw     $s1, 0x24($sp)
/* 0474 */ lw     $s2, 0x28($sp)
/* 0478 */ lw     $s3, 0x2C($sp)
/* 047C */ jr     $ra
/* 0480 */ addiu  $sp, $sp, 0x40

# export 5
glabel AnimTricky_getModelFlags
/* 0484 */ sw     $a0, 0x0($sp)
/* 0488 */ addiu  $v0, $zero, 0xB
/* 048C */ jr     $ra
/* 0490 */ nop

# export 6
glabel AnimTricky_getStateSize
/* 0494 */ sw     $a0, 0x0($sp)
/* 0498 */ sw     $a1, 0x4($sp)
/* 049C */ addiu  $v0, $zero, 0x144
/* 04A0 */ jr     $ra
/* 04A4 */ nop
/* 04A8 */ nop
/* 04AC */ nop
