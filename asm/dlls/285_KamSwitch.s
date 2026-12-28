# DLL 285 (id 0x804C): KamSwitch (objects: KamSwitch, ProjectileSwitc, ProjectileTarge)
# text 0x560, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   KamSwitch_ctor
dll_dtor   KamSwitch_dtor
dll_export KamSwitch_setup  # 0
dll_export KamSwitch_control  # 1
dll_export KamSwitch_update  # 2
dll_export KamSwitch_print  # 3
dll_export KamSwitch_free  # 4
dll_export KamSwitch_getModelFlags  # 5
dll_export KamSwitch_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import D_8008C950, 0x14
got_import bitTableSet, 0x18
got_import objGetHit, 0x1C
got_import objSetNextTint, 0x20
got_import objDrawModel, 0x24
got_import gDLL_amsfx, 0x28
got_import objFindTexture, 0x2C
dll_gp_relocs
    .word KamSwitch_setup
    .word KamSwitch_control
    .word KamSwitch_print
    .word KamSwitch_setState
dll_data_relocs
dll_got_end

dll_text

glabel KamSwitch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KamSwitch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KamSwitch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lbu    $t6, 0x1F($a3)
/* 0044 */ lw     $a2, 0xB8($s0)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ sh     $t7, 0x0($s0)
/* 0050 */ lbu    $t8, 0x1C($a3)
/* 0054 */ sll    $t9, $t8, 8
/* 0058 */ sh     $t9, 0x2($s0)
/* 005C */ lbu    $v1, 0x1D($a3)
/* 0060 */ bnel   $v1, $zero, .L7C
/* 0064 */ mtc1   $v1, $f6
/* 0068 */ lw     $v0, 0x50($s0)
/* 006C */ lwc1   $f4, 0x4($v0)
/* 0070 */ b      .LB4
/* 0074 */ swc1   $f4, 0x8($s0)
/* 0078 */ mtc1   $v1, $f6
.L7C:
/* 007C */ lw     $v0, 0x50($s0)
/* 0080 */ bgez   $v1, .L98
/* 0084 */ cvt.s.w $f8, $f6
/* 0088 */ lui    $at, 0x4F80
/* 008C */ mtc1   $at, $f10
/* 0090 */ nop
/* 0094 */ add.s  $f8, $f8, $f10
.L98:
/* 0098 */ lwc1   $f16, 0x4($v0)
/* 009C */ lui    $at, 0x3C80
/* 00A0 */ mtc1   $at, $f4
/* 00A4 */ mul.s  $f18, $f8, $f16
/* 00A8 */ nop
/* 00AC */ mul.s  $f6, $f18, $f4
/* 00B0 */ swc1   $f6, 0x8($s0)
.LB4:
/* 00B4 */ lbu    $t0, 0x1D($a3)
/* 00B8 */ lbu    $t1, 0x90($v0)
/* 00BC */ lw     $t4, 0x54($s0)
/* 00C0 */ multu  $t0, $t1
/* 00C4 */ mflo   $t2
/* 00C8 */ bgez   $t2, .LD8
/* 00CC */ sra    $t3, $t2, 6
/* 00D0 */ addiu  $at, $t2, 0x3F
/* 00D4 */ sra    $t3, $at, 6
.LD8:
/* 00D8 */ sh     $t3, 0x52($t4)
/* 00DC */ lbu    $t5, 0x1E($a3)
/* 00E0 */ lw     $t8, 0x50($s0)
/* 00E4 */ sra    $t6, $t5, 2
/* 00E8 */ sb     $t6, 0xAD($s0)
/* 00EC */ lb     $t7, 0xAD($s0)
/* 00F0 */ lb     $t9, 0x5D($t8)
/* 00F4 */ slt    $at, $t7, $t9
/* 00F8 */ bnez   $at, .L104
/* 00FC */ nop
/* 0100 */ sb     $zero, 0xAD($s0)
.L104:
/* 0104 */ lw     $t9, GOT_bitTableGet($gp)
/* 0108 */ lh     $a0, 0x18($a3)
/* 010C */ sw     $a3, 0x2C($sp)
/* 0110 */ jalr   $t9
/* 0114 */ sw     $a2, 0x24($sp)
/* 0118 */ lw     $a2, 0x24($sp)
/* 011C */ lw     $gp, 0x18($sp)
/* 0120 */ lw     $a3, 0x2C($sp)
/* 0124 */ andi   $t0, $v0, 0xFF
/* 0128 */ beqz   $t0, .L158
/* 012C */ sb     $v0, 0x0($a2)
/* 0130 */ lw     $t9, GOT_text($gp)
/* 0134 */ or     $a0, $s0, $zero
/* 0138 */ addiu  $a1, $zero, 0x1
/* 013C */ addiu  $t9, $t9, %lo(KamSwitch_setState)
/* 0140 */ or     $a2, $zero, $zero
/* 0144 */ jalr   $t9
/* 0148 */ sw     $a3, 0x2C($sp)
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ b      .L17C
/* 0154 */ lw     $a3, 0x2C($sp)
.L158:
/* 0158 */ lw     $t9, GOT_text($gp)
/* 015C */ or     $a0, $s0, $zero
/* 0160 */ or     $a1, $zero, $zero
/* 0164 */ addiu  $t9, $t9, %lo(KamSwitch_setState)
/* 0168 */ or     $a2, $zero, $zero
/* 016C */ jalr   $t9
/* 0170 */ sw     $a3, 0x2C($sp)
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ lw     $a3, 0x2C($sp)
.L17C:
/* 017C */ lbu    $t1, 0x23($a3)
/* 0180 */ bnel   $t1, $zero, .L198
/* 0184 */ lhu    $t4, 0xB0($s0)
/* 0188 */ lhu    $t2, 0xB0($s0)
/* 018C */ ori    $t3, $t2, 0x4000
/* 0190 */ sh     $t3, 0xB0($s0)
/* 0194 */ lhu    $t4, 0xB0($s0)
.L198:
/* 0198 */ ori    $t5, $t4, 0x2000
/* 019C */ sh     $t5, 0xB0($s0)
/* 01A0 */ lw     $ra, 0x1C($sp)
/* 01A4 */ lw     $s0, 0x14($sp)
/* 01A8 */ jr     $ra
/* 01AC */ addiu  $sp, $sp, 0x28

# export 1
glabel KamSwitch_control
/* 01B0 */ lui    $gp, 0x0
/* 01B4 */ ori    $gp, $gp, 0x0
/* 01B8 */ nop
/* 01BC */ addiu  $sp, $sp, -0x28
/* 01C0 */ sw     $ra, 0x24($sp)
/* 01C4 */ sw     $gp, 0x20($sp)
/* 01C8 */ sw     $s1, 0x1C($sp)
/* 01CC */ sw     $s0, 0x18($sp)
/* 01D0 */ sw     $a0, 0x28($sp)
/* 01D4 */ lw     $t6, 0x28($sp)
/* 01D8 */ lw     $s0, 0xB8($t6)
/* 01DC */ lw     $s1, 0x4C($t6)
/* 01E0 */ lbu    $t7, 0x0($s0)
/* 01E4 */ beql   $t7, $zero, .L224
/* 01E8 */ mtc1   $zero, $f2
/* 01EC */ lw     $t9, GOT_bitTableGet($gp)
/* 01F0 */ lh     $a0, 0x18($s1)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ bnez   $v0, .L220
/* 0200 */ lw     $gp, 0x20($sp)
/* 0204 */ lw     $t9, GOT_text($gp)
/* 0208 */ lw     $a0, 0x28($sp)
/* 020C */ or     $a1, $zero, $zero
/* 0210 */ addiu  $t9, $t9, %lo(KamSwitch_setState)
/* 0214 */ jalr   $t9
/* 0218 */ addiu  $a2, $zero, 0x1
/* 021C */ lw     $gp, 0x20($sp)
.L220:
/* 0220 */ mtc1   $zero, $f2
.L224:
/* 0224 */ lwc1   $f0, 0x4($s0)
/* 0228 */ c.lt.s $f2, $f0
/* 022C */ nop
/* 0230 */ bc1f   .L294
/* 0234 */ nop
/* 0238 */ lw     $t8, GOT_D_8008C950($gp)
/* 023C */ lui    $at, 0x4F80
/* 0240 */ lbu    $t8, 0x0($t8)
/* 0244 */ mtc1   $t8, $f4
/* 0248 */ bgez   $t8, .L25C
/* 024C */ cvt.s.w $f6, $f4
/* 0250 */ mtc1   $at, $f8
/* 0254 */ nop
/* 0258 */ add.s  $f6, $f6, $f8
.L25C:
/* 025C */ sub.s  $f10, $f0, $f6
/* 0260 */ swc1   $f10, 0x4($s0)
/* 0264 */ lwc1   $f16, 0x4($s0)
/* 0268 */ c.le.s $f16, $f2
/* 026C */ nop
/* 0270 */ bc1fl  .L388
/* 0274 */ lw     $ra, 0x24($sp)
/* 0278 */ swc1   $f2, 0x4($s0)
/* 027C */ lw     $t9, GOT_bitTableSet($gp)
/* 0280 */ lh     $a0, 0x18($s1)
/* 0284 */ or     $a1, $zero, $zero
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x20($sp)
.L294:
/* 0294 */ lw     $t9, GOT_objGetHit($gp)
/* 0298 */ lw     $a0, 0x28($sp)
/* 029C */ or     $a1, $zero, $zero
/* 02A0 */ or     $a2, $zero, $zero
/* 02A4 */ jalr   $t9
/* 02A8 */ or     $a3, $zero, $zero
/* 02AC */ addiu  $at, $zero, 0xF
/* 02B0 */ bne    $v0, $at, .L384
/* 02B4 */ lw     $gp, 0x20($sp)
/* 02B8 */ lbu    $t9, 0x0($s0)
/* 02BC */ beqz   $t9, .L310
/* 02C0 */ nop
/* 02C4 */ lbu    $t0, 0x1E($s1)
/* 02C8 */ addiu  $at, $zero, 0x1
/* 02CC */ andi   $t1, $t0, 0x3
/* 02D0 */ bnel   $t1, $at, .L388
/* 02D4 */ lw     $ra, 0x24($sp)
/* 02D8 */ lw     $t9, GOT_text($gp)
/* 02DC */ lw     $a0, 0x28($sp)
/* 02E0 */ or     $a1, $zero, $zero
/* 02E4 */ addiu  $t9, $t9, %lo(KamSwitch_setState)
/* 02E8 */ jalr   $t9
/* 02EC */ addiu  $a2, $zero, 0x1
/* 02F0 */ lw     $gp, 0x20($sp)
/* 02F4 */ lh     $a0, 0x18($s1)
/* 02F8 */ or     $a1, $zero, $zero
/* 02FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ b      .L384
/* 030C */ lw     $gp, 0x20($sp)
.L310:
/* 0310 */ lw     $t9, GOT_text($gp)
/* 0314 */ lw     $a0, 0x28($sp)
/* 0318 */ addiu  $a1, $zero, 0x1
/* 031C */ addiu  $t9, $t9, %lo(KamSwitch_setState)
/* 0320 */ jalr   $t9
/* 0324 */ addiu  $a2, $zero, 0x1
/* 0328 */ lw     $gp, 0x20($sp)
/* 032C */ lh     $a0, 0x18($s1)
/* 0330 */ addiu  $a1, $zero, 0x1
/* 0334 */ lw     $t9, GOT_bitTableSet($gp)
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lbu    $t2, 0x1E($s1)
/* 0344 */ addiu  $at, $zero, 0x2
/* 0348 */ lw     $gp, 0x20($sp)
/* 034C */ andi   $t3, $t2, 0x3
/* 0350 */ bnel   $t3, $at, .L388
/* 0354 */ lw     $ra, 0x24($sp)
/* 0358 */ lh     $t4, 0x1A($s1)
/* 035C */ lw     $at, GOT_ro($gp)
/* 0360 */ mtc1   $t4, $f18
/* 0364 */ lwc1   $f8, %lo(ro_0)($at)
/* 0368 */ lui    $at, 0x4270
/* 036C */ cvt.s.w $f4, $f18
/* 0370 */ mtc1   $at, $f10
/* 0374 */ mul.s  $f6, $f4, $f8
/* 0378 */ nop
/* 037C */ mul.s  $f16, $f6, $f10
/* 0380 */ swc1   $f16, 0x4($s0)
.L384:
/* 0384 */ lw     $ra, 0x24($sp)
.L388:
/* 0388 */ lw     $s0, 0x18($sp)
/* 038C */ lw     $s1, 0x1C($sp)
/* 0390 */ jr     $ra
/* 0394 */ addiu  $sp, $sp, 0x28

# export 2
glabel KamSwitch_update
/* 0398 */ sw     $a0, 0x0($sp)
/* 039C */ jr     $ra
/* 03A0 */ nop

# export 3
glabel KamSwitch_print
/* 03A4 */ lui    $gp, 0x0
/* 03A8 */ ori    $gp, $gp, 0x0
/* 03AC */ nop
/* 03B0 */ addiu  $sp, $sp, -0x28
/* 03B4 */ sw     $ra, 0x24($sp)
/* 03B8 */ sw     $gp, 0x20($sp)
/* 03BC */ sw     $a0, 0x28($sp)
/* 03C0 */ sw     $a1, 0x2C($sp)
/* 03C4 */ sw     $a2, 0x30($sp)
/* 03C8 */ sw     $a3, 0x34($sp)
/* 03CC */ lb     $t7, 0x3F($sp)
/* 03D0 */ lw     $t6, 0x28($sp)
/* 03D4 */ beqz   $t7, .L430
/* 03D8 */ lw     $v0, 0x4C($t6)
/* 03DC */ lbu    $t8, 0x23($v0)
/* 03E0 */ beql   $t8, $zero, .L404
/* 03E4 */ lw     $t9, 0x38($sp)
/* 03E8 */ lw     $t9, GOT_objSetNextTint($gp)
/* 03EC */ lbu    $a0, 0x20($v0)
/* 03F0 */ lbu    $a1, 0x21($v0)
/* 03F4 */ jalr   $t9
/* 03F8 */ lbu    $a2, 0x22($v0)
/* 03FC */ lw     $gp, 0x20($sp)
/* 0400 */ lw     $t9, 0x38($sp)
.L404:
/* 0404 */ lui    $at, 0x3F80
/* 0408 */ mtc1   $at, $f4
/* 040C */ sw     $t9, 0x10($sp)
/* 0410 */ lw     $t9, GOT_objDrawModel($gp)
/* 0414 */ lw     $a0, 0x28($sp)
/* 0418 */ lw     $a1, 0x2C($sp)
/* 041C */ lw     $a2, 0x30($sp)
/* 0420 */ lw     $a3, 0x34($sp)
/* 0424 */ jalr   $t9
/* 0428 */ swc1   $f4, 0x14($sp)
/* 042C */ lw     $gp, 0x20($sp)
.L430:
/* 0430 */ lw     $ra, 0x24($sp)
/* 0434 */ addiu  $sp, $sp, 0x28
/* 0438 */ jr     $ra
/* 043C */ nop

# export 4
glabel KamSwitch_free
/* 0440 */ sw     $a0, 0x0($sp)
/* 0444 */ sw     $a1, 0x4($sp)
/* 0448 */ jr     $ra
/* 044C */ nop

# export 5
glabel KamSwitch_getModelFlags
/* 0450 */ lw     $v0, 0x4C($a0)
/* 0454 */ lw     $t7, 0x50($a0)
/* 0458 */ lbu    $v1, 0x1E($v0)
/* 045C */ lb     $t8, 0x5D($t7)
/* 0460 */ sra    $t6, $v1, 2
/* 0464 */ slt    $at, $t6, $t8
/* 0468 */ bnez   $at, .L474
/* 046C */ or     $v1, $t6, $zero
/* 0470 */ or     $v1, $zero, $zero
.L474:
/* 0474 */ sll    $v0, $v1, 11
/* 0478 */ ori    $t9, $v0, 0x400
/* 047C */ or     $v0, $t9, $zero
/* 0480 */ jr     $ra
/* 0484 */ nop

# export 6
glabel KamSwitch_getStateSize
/* 0488 */ sw     $a0, 0x0($sp)
/* 048C */ sw     $a1, 0x4($sp)
/* 0490 */ addiu  $v0, $zero, 0x8
/* 0494 */ jr     $ra
/* 0498 */ nop

# sets on or off with its texture and, if wanted, the sound
glabel KamSwitch_setState
/* 049C */ lui    $gp, 0x0
/* 04A0 */ ori    $gp, $gp, 0x0
/* 04A4 */ nop
/* 04A8 */ addiu  $sp, $sp, -0x38
/* 04AC */ sw     $ra, 0x2C($sp)
/* 04B0 */ sw     $gp, 0x28($sp)
/* 04B4 */ sw     $a1, 0x3C($sp)
/* 04B8 */ lw     $t6, 0xB8($a0)
/* 04BC */ lw     $t7, 0x3C($sp)
/* 04C0 */ beqz   $a2, .L514
/* 04C4 */ sw     $t6, 0x34($sp)
/* 04C8 */ beqz   $t7, .L4D8
/* 04CC */ addiu  $v0, $zero, 0x7AF
/* 04D0 */ b      .L4D8
/* 04D4 */ addiu  $v0, $zero, 0x7AE
.L4D8:
/* 04D8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 04DC */ sw     $zero, 0x10($sp)
/* 04E0 */ sw     $zero, 0x14($sp)
/* 04E4 */ lw     $t8, 0x0($t8)
/* 04E8 */ sw     $zero, 0x18($sp)
/* 04EC */ sw     $a0, 0x38($sp)
/* 04F0 */ lw     $t9, 0x0($t8)
/* 04F4 */ andi   $a1, $v0, 0xFFFF
/* 04F8 */ addiu  $a2, $zero, 0x7F
/* 04FC */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0500 */ or     $a3, $zero, $zero
/* 0504 */ jalr   $t9
/* 0508 */ nop
/* 050C */ lw     $gp, 0x28($sp)
/* 0510 */ lw     $a0, 0x38($sp)
.L514:
/* 0514 */ lw     $t9, GOT_objFindTexture($gp)
/* 0518 */ or     $a1, $zero, $zero
/* 051C */ or     $a2, $zero, $zero
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ beqz   $v0, .L53C
/* 052C */ lw     $gp, 0x28($sp)
/* 0530 */ lw     $t0, 0x3C($sp)
/* 0534 */ sll    $t1, $t0, 8
/* 0538 */ sw     $t1, 0x0($v0)
.L53C:
/* 053C */ lw     $t2, 0x3C($sp)
/* 0540 */ lw     $t3, 0x34($sp)
/* 0544 */ sb     $t2, 0x0($t3)
/* 0548 */ lw     $ra, 0x2C($sp)
/* 054C */ jr     $ra
/* 0550 */ addiu  $sp, $sp, 0x38
/* 0554 */ nop
/* 0558 */ nop
/* 055C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
