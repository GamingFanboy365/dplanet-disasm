# DLL 427 (id 0x80DA): DFlevelcontrol (objects: DFlevelcontrol)
# text 0x4F0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFlevelcontrol_ctor
dll_dtor   DFlevelcontrol_dtor
dll_export DFlevelcontrol_setup  # 0
dll_export DFlevelcontrol_control  # 1
dll_export DFlevelcontrol_update  # 2
dll_export DFlevelcontrol_print  # 3
dll_export DFlevelcontrol_free  # 4
dll_export DFlevelcontrol_getModelFlags  # 5
dll_export DFlevelcontrol_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import bitTableSet, 0x14
got_import objGetPlayer, 0x18
got_import gDLL_amsfx, 0x1C
got_import trackGetMapAt, 0x20
got_import gDLL_gameplay, 0x24
got_import objDrawModel, 0x28
got_import envFxActionStart, 0x2C
got_import envLightFxStart, 0x30
dll_gp_relocs
    .word DFlevelcontrol_setup
    .word DFlevelcontrol_control
    .word DFlevelcontrol_print
    .word DFlevelcontrol_updateAct1
    .word DFlevelcontrol_startWeather
dll_data_relocs
dll_got_end

dll_text

glabel DFlevelcontrol_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFlevelcontrol_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFlevelcontrol_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a1, 0x24($sp)
/* 002C */ or     $a1, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $s0, 0x14($sp)
/* 003C */ sw     $a0, 0x20($sp)
/* 0040 */ sw     $a2, 0x28($sp)
/* 0044 */ lw     $t9, GOT_bitTableGet($gp)
/* 0048 */ lw     $s0, 0xB8($a1)
/* 004C */ addiu  $a0, $zero, 0x10D
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ beqz   $v0, .L6C
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ addiu  $t6, $zero, 0x2
/* 0064 */ b      .L70
/* 0068 */ sb     $t6, 0x0($s0)
.L6C:
/* 006C */ sb     $zero, 0x0($s0)
.L70:
/* 0070 */ lw     $t9, GOT_bitTableGet($gp)
/* 0074 */ addiu  $a0, $zero, 0x342
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ sb     $v0, 0x1($s0)
/* 0088 */ andi   $t7, $v0, 0xFF
/* 008C */ lw     $t9, GOT_bitTableSet($gp)
/* 0090 */ addiu  $t8, $zero, 0x1
/* 0094 */ subu   $a1, $t8, $t7
/* 0098 */ jalr   $t9
/* 009C */ addiu  $a0, $zero, 0x8DE
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ addiu  $t9, $zero, 0xFF
/* 00A8 */ sb     $t9, 0x2($s0)
/* 00AC */ lw     $ra, 0x1C($sp)
/* 00B0 */ lw     $s0, 0x14($sp)
/* 00B4 */ addiu  $sp, $sp, 0x20
/* 00B8 */ jr     $ra
/* 00BC */ nop

# export 1
glabel DFlevelcontrol_control
/* 00C0 */ lui    $gp, 0x0
/* 00C4 */ ori    $gp, $gp, 0x0
/* 00C8 */ nop
/* 00CC */ addiu  $sp, $sp, -0x28
/* 00D0 */ sw     $ra, 0x1C($sp)
/* 00D4 */ sw     $gp, 0x18($sp)
/* 00D8 */ sw     $s0, 0x14($sp)
/* 00DC */ sw     $a0, 0x28($sp)
/* 00E0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00E4 */ lw     $t6, 0x28($sp)
/* 00E8 */ jalr   $t9
/* 00EC */ lw     $s0, 0xB8($t6)
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ sw     $v0, 0x20($sp)
/* 00F8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 00FC */ lw     $t7, 0x0($t7)
/* 0100 */ lw     $t8, 0x0($t7)
/* 0104 */ lw     $t9, 0x4C($t8)  # gDLL_amsfx[18]
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lbu    $t0, 0x2($s0)
/* 0114 */ addiu  $at, $zero, 0x6
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ beq    $t0, $at, .L15C
/* 0120 */ lw     $v0, 0x20($sp)
/* 0124 */ lw     $t9, GOT_trackGetMapAt($gp)
/* 0128 */ lwc1   $f12, 0xC($v0)
/* 012C */ lwc1   $f14, 0x14($v0)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ addiu  $at, $zero, 0x6
/* 013C */ bne    $v0, $at, .L2E0
/* 0140 */ lw     $gp, 0x18($sp)
/* 0144 */ lw     $t9, GOT_text($gp)
/* 0148 */ lw     $a0, 0x28($sp)
/* 014C */ addiu  $t9, $t9, %lo(DFlevelcontrol_updateAct1)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x18($sp)
.L15C:
/* 015C */ lw     $t1, 0x20($sp)
/* 0160 */ lw     $t9, GOT_trackGetMapAt($gp)
/* 0164 */ lwc1   $f12, 0xC($t1)
/* 0168 */ jalr   $t9
/* 016C */ lwc1   $f14, 0x14($t1)
/* 0170 */ lbu    $t2, 0x1($s0)
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ sb     $v0, 0x2($s0)
/* 017C */ bnel   $t2, $zero, .L1D8
/* 0180 */ lbu    $v0, 0x0($s0)
/* 0184 */ lw     $t9, GOT_bitTableGet($gp)
/* 0188 */ addiu  $a0, $zero, 0x342
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ beqz   $v0, .L1D4
/* 0198 */ lw     $gp, 0x18($sp)
/* 019C */ lw     $t9, GOT_bitTableSet($gp)
/* 01A0 */ addiu  $a0, $zero, 0x46E
/* 01A4 */ addiu  $a1, $zero, 0x46
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x18($sp)
/* 01B4 */ addiu  $a0, $zero, 0x8DE
/* 01B8 */ or     $a1, $zero, $zero
/* 01BC */ lw     $t9, GOT_bitTableSet($gp)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x18($sp)
/* 01CC */ addiu  $t3, $zero, 0x1
/* 01D0 */ sb     $t3, 0x1($s0)
.L1D4:
/* 01D4 */ lbu    $v0, 0x0($s0)
.L1D8:
/* 01D8 */ addiu  $at, $zero, 0x1
/* 01DC */ beqz   $v0, .L1F4
/* 01E0 */ nop
/* 01E4 */ beq    $v0, $at, .L290
/* 01E8 */ nop
/* 01EC */ b      .L2E4
/* 01F0 */ lw     $ra, 0x1C($sp)
.L1F4:
/* 01F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01F8 */ addiu  $a0, $zero, 0xD
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ beqz   $v0, .L2E0
/* 0208 */ lw     $gp, 0x18($sp)
/* 020C */ lw     $t9, GOT_bitTableGet($gp)
/* 0210 */ addiu  $a0, $zero, 0xE
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ beqz   $v0, .L2E0
/* 0220 */ lw     $gp, 0x18($sp)
/* 0224 */ lw     $t9, GOT_bitTableGet($gp)
/* 0228 */ addiu  $a0, $zero, 0xF
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ beqz   $v0, .L2E0
/* 0238 */ lw     $gp, 0x18($sp)
/* 023C */ lw     $t9, GOT_bitTableGet($gp)
/* 0240 */ addiu  $a0, $zero, 0x10
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ beqz   $v0, .L2E0
/* 0250 */ lw     $gp, 0x18($sp)
/* 0254 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 0258 */ lw     $t4, 0x28($sp)
/* 025C */ addiu  $a1, $zero, 0xB
/* 0260 */ lw     $t5, 0x0($t5)
/* 0264 */ addiu  $a2, $zero, 0x1
/* 0268 */ lb     $a0, 0xAC($t4)
/* 026C */ lw     $t6, 0x0($t5)
/* 0270 */ lw     $t9, 0x50($t6)  # gDLL_gameplay[19]
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lbu    $t7, 0x0($s0)
/* 0280 */ lw     $gp, 0x18($sp)
/* 0284 */ addiu  $t8, $t7, 0x1
/* 0288 */ b      .L2E0
/* 028C */ sb     $t8, 0x0($s0)
.L290:
/* 0290 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 0294 */ lw     $t0, 0x28($sp)
/* 0298 */ addiu  $a1, $zero, 0xB
/* 029C */ lw     $t1, 0x0($t1)
/* 02A0 */ lb     $a0, 0xAC($t0)
/* 02A4 */ lw     $t2, 0x0($t1)
/* 02A8 */ lw     $t9, 0x4C($t2)  # gDLL_gameplay[18]
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ beqz   $v0, .L2E0
/* 02B8 */ lw     $gp, 0x18($sp)
/* 02BC */ lw     $t9, GOT_bitTableSet($gp)
/* 02C0 */ addiu  $a0, $zero, 0x4A1
/* 02C4 */ addiu  $a1, $zero, 0x1
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lbu    $t3, 0x0($s0)
/* 02D4 */ lw     $gp, 0x18($sp)
/* 02D8 */ addiu  $t4, $t3, 0x1
/* 02DC */ sb     $t4, 0x0($s0)
.L2E0:
/* 02E0 */ lw     $ra, 0x1C($sp)
.L2E4:
/* 02E4 */ lw     $s0, 0x14($sp)
/* 02E8 */ addiu  $sp, $sp, 0x28
/* 02EC */ jr     $ra
/* 02F0 */ nop

# export 2
glabel DFlevelcontrol_update
/* 02F4 */ sw     $a0, 0x0($sp)
/* 02F8 */ jr     $ra
/* 02FC */ nop

# export 3
glabel DFlevelcontrol_print
/* 0300 */ lui    $gp, 0x0
/* 0304 */ ori    $gp, $gp, 0x0
/* 0308 */ nop
/* 030C */ addiu  $sp, $sp, -0x28
/* 0310 */ sw     $ra, 0x24($sp)
/* 0314 */ sw     $gp, 0x20($sp)
/* 0318 */ lb     $t6, 0x3F($sp)
/* 031C */ lw     $t7, 0x38($sp)
/* 0320 */ lui    $at, 0x3F80
/* 0324 */ beql   $t6, $zero, .L348
/* 0328 */ lw     $ra, 0x24($sp)
/* 032C */ lw     $t9, GOT_objDrawModel($gp)
/* 0330 */ mtc1   $at, $f18
/* 0334 */ sw     $t7, 0x10($sp)
/* 0338 */ jalr   $t9
/* 033C */ swc1   $f18, 0x14($sp)
/* 0340 */ lw     $gp, 0x20($sp)
/* 0344 */ lw     $ra, 0x24($sp)
.L348:
/* 0348 */ addiu  $sp, $sp, 0x28
/* 034C */ jr     $ra
/* 0350 */ nop

# export 4
glabel DFlevelcontrol_free
/* 0354 */ sw     $a0, 0x0($sp)
/* 0358 */ sw     $a1, 0x4($sp)
/* 035C */ jr     $ra
/* 0360 */ nop

# export 5
glabel DFlevelcontrol_getModelFlags
/* 0364 */ sw     $a0, 0x0($sp)
/* 0368 */ or     $v0, $zero, $zero
/* 036C */ jr     $ra
/* 0370 */ nop

# export 6
glabel DFlevelcontrol_getStateSize
/* 0374 */ sw     $a0, 0x0($sp)
/* 0378 */ sw     $a1, 0x4($sp)
/* 037C */ addiu  $v0, $zero, 0x4
/* 0380 */ jr     $ra
/* 0384 */ nop

# Sets the weather; sets bit 0x8B5 when the player's export 38 says so.
glabel DFlevelcontrol_updateAct1
/* 0388 */ lui    $gp, 0x0
/* 038C */ ori    $gp, $gp, 0x0
/* 0390 */ nop
/* 0394 */ addiu  $sp, $sp, -0x28
/* 0398 */ sw     $ra, 0x1C($sp)
/* 039C */ sw     $gp, 0x18($sp)
/* 03A0 */ sw     $a0, 0x28($sp)
/* 03A4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ lw     $gp, 0x18($sp)
/* 03B4 */ lw     $a0, 0x28($sp)
/* 03B8 */ addiu  $a1, $zero, 0x1
/* 03BC */ lw     $t9, GOT_text($gp)
/* 03C0 */ sw     $v0, 0x24($sp)
/* 03C4 */ addiu  $t9, $t9, %lo(DFlevelcontrol_startWeather)
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $a0, 0x24($sp)
/* 03D4 */ lw     $gp, 0x18($sp)
/* 03D8 */ addiu  $a1, $zero, 0x1
/* 03DC */ lw     $t6, 0x68($a0)
/* 03E0 */ lw     $t7, 0x0($t6)
/* 03E4 */ lw     $t9, 0x9C($t7)
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ beqz   $v0, .L410
/* 03F4 */ lw     $gp, 0x18($sp)
/* 03F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 03FC */ addiu  $a0, $zero, 0x8B5
/* 0400 */ addiu  $a1, $zero, 0x1
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x18($sp)
.L410:
/* 0410 */ lw     $ra, 0x1C($sp)
/* 0414 */ addiu  $sp, $sp, 0x28
/* 0418 */ jr     $ra
/* 041C */ nop

# Environment effects 0x35, 0x36, 0x37 and light 0x24 at the player.
glabel DFlevelcontrol_startWeather
/* 0420 */ lui    $gp, 0x0
/* 0424 */ ori    $gp, $gp, 0x0
/* 0428 */ nop
/* 042C */ addiu  $sp, $sp, -0x30
/* 0430 */ sw     $ra, 0x24($sp)
/* 0434 */ sw     $gp, 0x20($sp)
/* 0438 */ sw     $a0, 0x30($sp)
/* 043C */ sw     $a1, 0x34($sp)
/* 0440 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x20($sp)
/* 0450 */ sw     $v0, 0x2C($sp)
/* 0454 */ lw     $a0, 0x30($sp)
/* 0458 */ lw     $t9, GOT_envFxActionStart($gp)
/* 045C */ or     $a1, $v0, $zero
/* 0460 */ addiu  $a2, $zero, 0x35
/* 0464 */ jalr   $t9
/* 0468 */ or     $a3, $zero, $zero
/* 046C */ lw     $gp, 0x20($sp)
/* 0470 */ lw     $a0, 0x30($sp)
/* 0474 */ lw     $a1, 0x2C($sp)
/* 0478 */ lw     $t9, GOT_envFxActionStart($gp)
/* 047C */ addiu  $a2, $zero, 0x36
/* 0480 */ or     $a3, $zero, $zero
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ lw     $gp, 0x20($sp)
/* 0490 */ lw     $a0, 0x30($sp)
/* 0494 */ lw     $a1, 0x2C($sp)
/* 0498 */ lw     $t9, GOT_envFxActionStart($gp)
/* 049C */ addiu  $a2, $zero, 0x37
/* 04A0 */ or     $a3, $zero, $zero
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lw     $gp, 0x20($sp)
/* 04B0 */ lw     $a0, 0x30($sp)
/* 04B4 */ lw     $a1, 0x2C($sp)
/* 04B8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 04BC */ addiu  $a2, $zero, 0x24
/* 04C0 */ or     $a3, $zero, $zero
/* 04C4 */ sw     $zero, 0x10($sp)
/* 04C8 */ jalr   $t9
/* 04CC */ sw     $zero, 0x14($sp)
/* 04D0 */ lw     $gp, 0x20($sp)
/* 04D4 */ lw     $ra, 0x24($sp)
/* 04D8 */ addiu  $sp, $sp, 0x30
/* 04DC */ jr     $ra
/* 04E0 */ nop
/* 04E4 */ nop
/* 04E8 */ nop
/* 04EC */ nop
