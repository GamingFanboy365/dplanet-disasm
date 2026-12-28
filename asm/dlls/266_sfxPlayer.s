# DLL 266 (id 0x8039): sfxPlayer (objects: sfxPlayer)
# text 0x540, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   sfxPlayer_ctor
dll_dtor   sfxPlayer_dtor
dll_export sfxPlayer_setup  # 0
dll_export sfxPlayer_control  # 1
dll_export sfxPlayer_update  # 2
dll_export sfxPlayer_print  # 3
dll_export sfxPlayer_free  # 4
dll_export sfxPlayer_getModelFlags  # 5
dll_export sfxPlayer_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import D_8008C9A4, 0x14
got_import func_80023914, 0x18
got_import func_8001625C, 0x1C
got_import func_800155C4, 0x20
got_import func_80035000, 0x24
dll_gp_relocs
    .word sfxPlayer_setup
    .word sfxPlayer_control
    .word sfxPlayer_print
    .word sfxPlayer_free
dll_data_relocs
dll_got_end

dll_text

glabel sfxPlayer_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel sfxPlayer_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel sfxPlayer_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ lw     $t6, 0x4C($a2)
/* 0044 */ lw     $t7, 0x2C($sp)
/* 0048 */ lw     $v1, 0xB8($a2)
/* 004C */ lw     $t9, GOT_func_800147EC($gp)
/* 0050 */ sw     $t6, 0x20($sp)
/* 0054 */ lh     $a0, 0x18($t7)
/* 0058 */ sw     $a2, 0x28($sp)
/* 005C */ jalr   $t9
/* 0060 */ sw     $v1, 0x24($sp)
/* 0064 */ lw     $v1, 0x24($sp)
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $a2, 0x28($sp)
/* 0070 */ sb     $v0, 0x8($v1)
/* 0074 */ lw     $t8, 0x20($sp)
/* 0078 */ andi   $t0, $v0, 0xFF
/* 007C */ lbu    $a0, 0x1C($t8)
/* 0080 */ andi   $t9, $a0, 0x1
/* 0084 */ beql   $t9, $zero, .LA4
/* 0088 */ lhu    $t3, 0xB0($a2)
/* 008C */ bnez   $t0, .LA0
/* 0090 */ andi   $t1, $a0, 0x4
/* 0094 */ beqz   $t1, .LA0
/* 0098 */ addiu  $t2, $zero, 0x1
/* 009C */ sb     $t2, 0x8($v1)
.LA0:
/* 00A0 */ lhu    $t3, 0xB0($a2)
.LA4:
/* 00A4 */ lui    $at, 0x4120
/* 00A8 */ mtc1   $at, $f8
/* 00AC */ ori    $t4, $t3, 0x2000
/* 00B0 */ sh     $t4, 0xB0($a2)
/* 00B4 */ lw     $t5, 0x2C($sp)
/* 00B8 */ lbu    $t6, 0x1D($t5)
/* 00BC */ sll    $t7, $t6, 1
/* 00C0 */ mtc1   $t7, $f4
/* 00C4 */ nop
/* 00C8 */ cvt.s.w $f6, $f4
/* 00CC */ swc1   $f6, 0x0($v1)
/* 00D0 */ lwc1   $f0, 0x0($v1)
/* 00D4 */ add.s  $f10, $f0, $f8
/* 00D8 */ mul.s  $f16, $f0, $f0
/* 00DC */ swc1   $f10, 0x4($v1)
/* 00E0 */ lwc1   $f2, 0x4($v1)
/* 00E4 */ mul.s  $f18, $f2, $f2
/* 00E8 */ swc1   $f16, 0x0($v1)
/* 00EC */ swc1   $f18, 0x4($v1)
/* 00F0 */ lw     $ra, 0x1C($sp)
/* 00F4 */ jr     $ra
/* 00F8 */ addiu  $sp, $sp, 0x28

# export 1
glabel sfxPlayer_control
/* 00FC */ lui    $gp, 0x0
/* 0100 */ ori    $gp, $gp, 0x0
/* 0104 */ nop
/* 0108 */ addiu  $sp, $sp, -0x40
/* 010C */ sw     $ra, 0x2C($sp)
/* 0110 */ sw     $gp, 0x28($sp)
/* 0114 */ sw     $s0, 0x24($sp)
/* 0118 */ sw     $a0, 0x40($sp)
/* 011C */ lw     $t6, 0x40($sp)
/* 0120 */ lw     $t0, 0x4C($t6)
/* 0124 */ lw     $s0, 0xB8($t6)
/* 0128 */ sb     $zero, 0x37($sp)
/* 012C */ lh     $a1, 0x18($t0)
/* 0130 */ beql   $a1, $zero, .L15C
/* 0134 */ lbu    $v1, 0x1C($t0)
/* 0138 */ lw     $t9, GOT_func_800147EC($gp)
/* 013C */ or     $a0, $a1, $zero
/* 0140 */ sw     $t0, 0x38($sp)
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $gp, 0x28($sp)
/* 0150 */ lw     $t0, 0x38($sp)
/* 0154 */ sb     $v0, 0x37($sp)
/* 0158 */ lbu    $v1, 0x1C($t0)
.L15C:
/* 015C */ andi   $t7, $v1, 0x1
/* 0160 */ beqz   $t7, .L2EC
/* 0164 */ andi   $t6, $v1, 0x8
/* 0168 */ lh     $t8, 0x18($t0)
/* 016C */ addiu  $at, $zero, -0x1
/* 0170 */ lbu    $v0, 0x37($sp)
/* 0174 */ beq    $t8, $at, .L214
/* 0178 */ andi   $t1, $v1, 0x6
/* 017C */ lbu    $t9, 0x8($s0)
/* 0180 */ andi   $t1, $v1, 0x6
/* 0184 */ beql   $t9, $v0, .L444
/* 0188 */ lbu    $t8, 0x37($sp)
/* 018C */ beqz   $t1, .L440
/* 0190 */ andi   $t2, $v1, 0x4
/* 0194 */ xori   $t3, $t2, 0x4
/* 0198 */ sltiu  $t3, $t3, 0x1
/* 019C */ beql   $t3, $v0, .L1E8
/* 01A0 */ lw     $a0, 0xC($s0)
/* 01A4 */ lw     $t5, GOT_D_8008C9A4($gp)
/* 01A8 */ lhu    $a1, 0x1A($t0)
/* 01AC */ sw     $zero, 0x18($sp)
/* 01B0 */ lw     $t5, 0x0($t5)
/* 01B4 */ sw     $zero, 0x14($sp)
/* 01B8 */ sw     $zero, 0x10($sp)
/* 01BC */ lw     $t6, 0x0($t5)
/* 01C0 */ lw     $a0, 0x40($sp)
/* 01C4 */ addiu  $a2, $zero, 0x7F
/* 01C8 */ lw     $t9, 0xC($t6)  # D_8008C9A4[2]
/* 01CC */ or     $a3, $zero, $zero
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x28($sp)
/* 01DC */ b      .L440
/* 01E0 */ sw     $v0, 0xC($s0)
/* 01E4 */ lw     $a0, 0xC($s0)
.L1E8:
/* 01E8 */ beql   $a0, $zero, .L444
/* 01EC */ lbu    $t8, 0x37($sp)
/* 01F0 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 01F4 */ lw     $t7, 0x0($t7)
/* 01F8 */ lw     $t8, 0x0($t7)
/* 01FC */ lw     $t9, 0x1C($t8)  # D_8008C9A4[6]
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ b      .L440
/* 0210 */ sw     $zero, 0xC($s0)
.L214:
/* 0214 */ beql   $t1, $zero, .L444
/* 0218 */ lbu    $t8, 0x37($sp)
/* 021C */ lw     $t9, GOT_func_80023914($gp)
/* 0220 */ sw     $t0, 0x38($sp)
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x28($sp)
/* 0230 */ lw     $a0, 0x40($sp)
/* 0234 */ addiu  $a1, $v0, 0x18
/* 0238 */ lw     $t9, GOT_func_8001625C($gp)
/* 023C */ addiu  $a0, $a0, 0x18
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ lw     $a0, 0xC($s0)
/* 024C */ lw     $gp, 0x28($sp)
/* 0250 */ lw     $t0, 0x38($sp)
/* 0254 */ bnel   $a0, $zero, .L2B0
/* 0258 */ lwc1   $f6, 0x4($s0)
/* 025C */ lwc1   $f4, 0x0($s0)
/* 0260 */ c.lt.s $f0, $f4
/* 0264 */ nop
/* 0268 */ bc1fl  .L2B0
/* 026C */ lwc1   $f6, 0x4($s0)
/* 0270 */ lw     $t2, GOT_D_8008C9A4($gp)
/* 0274 */ lhu    $a1, 0x1A($t0)
/* 0278 */ sw     $zero, 0x18($sp)
/* 027C */ lw     $t2, 0x0($t2)
/* 0280 */ sw     $zero, 0x14($sp)
/* 0284 */ sw     $zero, 0x10($sp)
/* 0288 */ lw     $t3, 0x0($t2)
/* 028C */ lw     $a0, 0x40($sp)
/* 0290 */ addiu  $a2, $zero, 0x7F
/* 0294 */ lw     $t9, 0xC($t3)  # D_8008C9A4[2]
/* 0298 */ addiu  $a3, $s0, 0xC
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ b      .L440
/* 02A8 */ lw     $gp, 0x28($sp)
/* 02AC */ lwc1   $f6, 0x4($s0)
.L2B0:
/* 02B0 */ c.lt.s $f6, $f0
/* 02B4 */ nop
/* 02B8 */ bc1fl  .L444
/* 02BC */ lbu    $t8, 0x37($sp)
/* 02C0 */ beql   $a0, $zero, .L444
/* 02C4 */ lbu    $t8, 0x37($sp)
/* 02C8 */ lw     $t4, GOT_D_8008C9A4($gp)
/* 02CC */ lw     $t4, 0x0($t4)
/* 02D0 */ lw     $t5, 0x0($t4)
/* 02D4 */ lw     $t9, 0x1C($t5)  # D_8008C9A4[6]
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ b      .L440
/* 02E8 */ sw     $zero, 0xC($s0)
.L2EC:
/* 02EC */ beqz   $t6, .L39C
/* 02F0 */ lbu    $v0, 0x37($sp)
/* 02F4 */ lw     $t9, GOT_func_80023914($gp)
/* 02F8 */ sw     $t0, 0x38($sp)
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x28($sp)
/* 0308 */ lw     $a0, 0x40($sp)
/* 030C */ addiu  $a1, $v0, 0x18
/* 0310 */ lw     $t9, GOT_func_8001625C($gp)
/* 0314 */ addiu  $a0, $a0, 0x18
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x28($sp)
/* 0324 */ swc1   $f0, 0x30($sp)
/* 0328 */ or     $a0, $zero, $zero
/* 032C */ lw     $t9, GOT_func_800155C4($gp)
/* 0330 */ addiu  $a1, $zero, 0x12C
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ lw     $gp, 0x28($sp)
/* 0340 */ bnez   $v0, .L440
/* 0344 */ lw     $t0, 0x38($sp)
/* 0348 */ lwc1   $f8, 0x30($sp)
/* 034C */ lwc1   $f10, 0x0($s0)
/* 0350 */ c.lt.s $f8, $f10
/* 0354 */ nop
/* 0358 */ bc1fl  .L444
/* 035C */ lbu    $t8, 0x37($sp)
/* 0360 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 0364 */ lhu    $a1, 0x1A($t0)
/* 0368 */ sw     $zero, 0x18($sp)
/* 036C */ lw     $t7, 0x0($t7)
/* 0370 */ sw     $zero, 0x14($sp)
/* 0374 */ sw     $zero, 0x10($sp)
/* 0378 */ lw     $t8, 0x0($t7)
/* 037C */ lw     $a0, 0x40($sp)
/* 0380 */ addiu  $a2, $zero, 0x7F
/* 0384 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 0388 */ or     $a3, $zero, $zero
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ b      .L440
/* 0398 */ lw     $gp, 0x28($sp)
.L39C:
/* 039C */ lbu    $t1, 0x8($s0)
/* 03A0 */ addiu  $at, $zero, 0x1
/* 03A4 */ beql   $t1, $v0, .L444
/* 03A8 */ lbu    $t8, 0x37($sp)
/* 03AC */ bne    $v0, $at, .L3F8
/* 03B0 */ andi   $t2, $v1, 0x2
/* 03B4 */ beqz   $t2, .L3F8
/* 03B8 */ nop
/* 03BC */ lw     $t3, GOT_D_8008C9A4($gp)
/* 03C0 */ lhu    $a1, 0x1A($t0)
/* 03C4 */ sw     $zero, 0x18($sp)
/* 03C8 */ lw     $t3, 0x0($t3)
/* 03CC */ sw     $zero, 0x14($sp)
/* 03D0 */ sw     $zero, 0x10($sp)
/* 03D4 */ lw     $t4, 0x0($t3)
/* 03D8 */ lw     $a0, 0x40($sp)
/* 03DC */ addiu  $a2, $zero, 0x7F
/* 03E0 */ lw     $t9, 0xC($t4)  # D_8008C9A4[2]
/* 03E4 */ or     $a3, $zero, $zero
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ b      .L440
/* 03F4 */ lw     $gp, 0x28($sp)
.L3F8:
/* 03F8 */ bnez   $v0, .L440
/* 03FC */ andi   $t5, $v1, 0x4
/* 0400 */ beql   $t5, $zero, .L444
/* 0404 */ lbu    $t8, 0x37($sp)
/* 0408 */ lw     $t6, GOT_D_8008C9A4($gp)
/* 040C */ lhu    $a1, 0x1A($t0)
/* 0410 */ sw     $zero, 0x18($sp)
/* 0414 */ lw     $t6, 0x0($t6)
/* 0418 */ sw     $zero, 0x14($sp)
/* 041C */ sw     $zero, 0x10($sp)
/* 0420 */ lw     $t7, 0x0($t6)
/* 0424 */ lw     $a0, 0x40($sp)
/* 0428 */ addiu  $a2, $zero, 0x7F
/* 042C */ lw     $t9, 0xC($t7)  # D_8008C9A4[2]
/* 0430 */ or     $a3, $zero, $zero
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ lw     $gp, 0x28($sp)
.L440:
/* 0440 */ lbu    $t8, 0x37($sp)
.L444:
/* 0444 */ sb     $t8, 0x8($s0)
/* 0448 */ lw     $ra, 0x2C($sp)
/* 044C */ lw     $s0, 0x24($sp)
/* 0450 */ jr     $ra
/* 0454 */ addiu  $sp, $sp, 0x40

# export 2
glabel sfxPlayer_update
/* 0458 */ sw     $a0, 0x0($sp)
/* 045C */ jr     $ra
/* 0460 */ nop

# export 3
glabel sfxPlayer_print
/* 0464 */ lui    $gp, 0x0
/* 0468 */ ori    $gp, $gp, 0x0
/* 046C */ nop
/* 0470 */ addiu  $sp, $sp, -0x28
/* 0474 */ sw     $ra, 0x24($sp)
/* 0478 */ sw     $gp, 0x20($sp)
/* 047C */ sw     $a0, 0x28($sp)
/* 0480 */ lb     $t6, 0x3F($sp)
/* 0484 */ lw     $t7, 0x38($sp)
/* 0488 */ lui    $at, 0x3F80
/* 048C */ beql   $t6, $zero, .L4B4
/* 0490 */ lw     $ra, 0x24($sp)
/* 0494 */ lw     $t9, GOT_func_80035000($gp)
/* 0498 */ mtc1   $at, $f4
/* 049C */ lw     $a0, 0x28($sp)
/* 04A0 */ sw     $t7, 0x10($sp)
/* 04A4 */ jalr   $t9
/* 04A8 */ swc1   $f4, 0x14($sp)
/* 04AC */ lw     $gp, 0x20($sp)
/* 04B0 */ lw     $ra, 0x24($sp)
.L4B4:
/* 04B4 */ addiu  $sp, $sp, 0x28
/* 04B8 */ jr     $ra
/* 04BC */ nop

# export 4
glabel sfxPlayer_free
/* 04C0 */ lui    $gp, 0x0
/* 04C4 */ ori    $gp, $gp, 0x0
/* 04C8 */ nop
/* 04CC */ addiu  $sp, $sp, -0x20
/* 04D0 */ sw     $ra, 0x1C($sp)
/* 04D4 */ sw     $gp, 0x18($sp)
/* 04D8 */ sw     $a1, 0x24($sp)
/* 04DC */ lw     $v0, 0xB8($a0)
/* 04E0 */ lw     $a1, 0xC($v0)
/* 04E4 */ beql   $a1, $zero, .L510
/* 04E8 */ lw     $ra, 0x1C($sp)
/* 04EC */ lw     $t6, GOT_D_8008C9A4($gp)
/* 04F0 */ or     $a0, $a1, $zero
/* 04F4 */ lw     $t6, 0x0($t6)
/* 04F8 */ lw     $t7, 0x0($t6)
/* 04FC */ lw     $t9, 0x1C($t7)  # D_8008C9A4[6]
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lw     $gp, 0x18($sp)
/* 050C */ lw     $ra, 0x1C($sp)
.L510:
/* 0510 */ addiu  $sp, $sp, 0x20
/* 0514 */ jr     $ra
/* 0518 */ nop

# export 5
glabel sfxPlayer_getModelFlags
/* 051C */ sw     $a0, 0x0($sp)
/* 0520 */ or     $v0, $zero, $zero
/* 0524 */ jr     $ra
/* 0528 */ nop

# export 6
glabel sfxPlayer_getStateSize
/* 052C */ sw     $a0, 0x0($sp)
/* 0530 */ sw     $a1, 0x4($sp)
/* 0534 */ addiu  $v0, $zero, 0x10
/* 0538 */ jr     $ra
/* 053C */ nop
