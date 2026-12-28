# DLL 273 (id 0x8040): EffectBox (objects: EffectBox)
# text 0x520, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   EffectBox_ctor
dll_dtor   EffectBox_dtor
dll_export EffectBox_setup  # 0
dll_export EffectBox_control  # 1
dll_export EffectBox_update  # 2
dll_export EffectBox_print  # 3
dll_export EffectBox_free  # 4
dll_export EffectBox_getModelFlags  # 5
dll_export EffectBox_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023B34, 0x10
got_import func_800147EC, 0x14
got_import func_80016144, 0x18
got_import func_80016110, 0x1C
got_import func_80023914, 0x20
got_import func_8002394C, 0x24
got_import func_800311E4, 0x28
got_import func_80035000, 0x2C
got_import func_80023B60, 0x30
dll_gp_relocs
    .word EffectBox_setup
    .word EffectBox_control
    .word EffectBox_print
    .word EffectBox_free
dll_data_relocs
dll_got_end

dll_text

glabel EffectBox_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel EffectBox_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel EffectBox_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t6, 0xDC($a0)
/* 003C */ bnel   $t6, $zero, .L60
/* 0040 */ addiu  $t7, $zero, 0x1
/* 0044 */ lw     $t9, GOT_func_80023B34($gp)
/* 0048 */ sw     $a0, 0x20($sp)
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lw     $a0, 0x20($sp)
/* 005C */ addiu  $t7, $zero, 0x1
.L60:
/* 0060 */ sw     $t7, 0xDC($a0)
/* 0064 */ lw     $t8, 0x24($sp)
/* 0068 */ lh     $v0, 0x20($t8)
/* 006C */ bltzl  $v0, .L80
/* 0070 */ addiu  $t9, $zero, -0x1
/* 0074 */ b      .L84
/* 0078 */ sw     $v0, 0xE0($a0)
/* 007C */ addiu  $t9, $zero, -0x1
.L80:
/* 0080 */ sw     $t9, 0xE0($a0)
.L84:
/* 0084 */ lhu    $t0, 0xB0($a0)
/* 0088 */ ori    $t1, $t0, 0x6000
/* 008C */ sh     $t1, 0xB0($a0)
/* 0090 */ lw     $ra, 0x1C($sp)
/* 0094 */ jr     $ra
/* 0098 */ addiu  $sp, $sp, 0x20

# export 1
glabel EffectBox_control
/* 009C */ lui    $gp, 0x0
/* 00A0 */ ori    $gp, $gp, 0x0
/* 00A4 */ nop
/* 00A8 */ addiu  $sp, $sp, -0xB8
/* 00AC */ sw     $s3, 0x54($sp)
/* 00B0 */ or     $s3, $a0, $zero
/* 00B4 */ sw     $ra, 0x5C($sp)
/* 00B8 */ sw     $gp, 0x58($sp)
/* 00BC */ sw     $s2, 0x50($sp)
/* 00C0 */ sw     $s1, 0x4C($sp)
/* 00C4 */ sw     $s0, 0x48($sp)
/* 00C8 */ sdc1   $f30, 0x40($sp)
/* 00CC */ sdc1   $f28, 0x38($sp)
/* 00D0 */ sdc1   $f26, 0x30($sp)
/* 00D4 */ sdc1   $f24, 0x28($sp)
/* 00D8 */ sdc1   $f22, 0x20($sp)
/* 00DC */ sdc1   $f20, 0x18($sp)
/* 00E0 */ lw     $a1, 0xE0($s3)
/* 00E4 */ lw     $s2, 0x4C($s3)
/* 00E8 */ bltzl  $a1, .L114
/* 00EC */ lbu    $a0, 0x18($s2)
/* 00F0 */ lw     $t9, GOT_func_800147EC($gp)
/* 00F4 */ or     $a0, $a1, $zero
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lbu    $t6, 0x1F($s2)
/* 0104 */ lw     $gp, 0x58($sp)
/* 0108 */ beql   $v0, $t6, .L42C
/* 010C */ lw     $ra, 0x5C($sp)
/* 0110 */ lbu    $a0, 0x18($s2)
.L114:
/* 0114 */ lw     $t9, GOT_func_80016144($gp)
/* 0118 */ sll    $t7, $a0, 8
/* 011C */ negu   $a0, $t7
/* 0120 */ sll    $t8, $a0, 16
/* 0124 */ jalr   $t9
/* 0128 */ sra    $a0, $t8, 16
/* 012C */ lw     $gp, 0x58($sp)
/* 0130 */ lbu    $a0, 0x18($s2)
/* 0134 */ mov.s  $f28, $f0
/* 0138 */ lw     $t9, GOT_func_80016110($gp)
/* 013C */ sll    $t0, $a0, 8
/* 0140 */ negu   $a0, $t0
/* 0144 */ sll    $t1, $a0, 16
/* 0148 */ jalr   $t9
/* 014C */ sra    $a0, $t1, 16
/* 0150 */ lw     $gp, 0x58($sp)
/* 0154 */ lbu    $a0, 0x19($s2)
/* 0158 */ mov.s  $f20, $f0
/* 015C */ lw     $t9, GOT_func_80016144($gp)
/* 0160 */ sll    $t3, $a0, 8
/* 0164 */ negu   $a0, $t3
/* 0168 */ sll    $t4, $a0, 16
/* 016C */ jalr   $t9
/* 0170 */ sra    $a0, $t4, 16
/* 0174 */ lw     $gp, 0x58($sp)
/* 0178 */ lbu    $a0, 0x19($s2)
/* 017C */ mov.s  $f22, $f0
/* 0180 */ lw     $t9, GOT_func_80016110($gp)
/* 0184 */ sll    $t6, $a0, 8
/* 0188 */ negu   $a0, $t6
/* 018C */ sll    $t7, $a0, 16
/* 0190 */ jalr   $t9
/* 0194 */ sra    $a0, $t7, 16
/* 0198 */ lbu    $t9, 0x1A($s2)
/* 019C */ lw     $gp, 0x58($sp)
/* 01A0 */ mov.s  $f24, $f0
/* 01A4 */ mtc1   $t9, $f4
/* 01A8 */ lui    $at, 0x4F80
/* 01AC */ bgez   $t9, .L1C0
/* 01B0 */ cvt.s.w $f30, $f4
/* 01B4 */ mtc1   $at, $f6
/* 01B8 */ nop
/* 01BC */ add.s  $f30, $f30, $f6
.L1C0:
/* 01C0 */ lbu    $t0, 0x1B($s2)
/* 01C4 */ lui    $at, 0x4F80
/* 01C8 */ sll    $t1, $t0, 1
/* 01CC */ mtc1   $t1, $f8
/* 01D0 */ nop
/* 01D4 */ cvt.s.w $f10, $f8
/* 01D8 */ swc1   $f10, 0x90($sp)
/* 01DC */ lbu    $t2, 0x1C($s2)
/* 01E0 */ mtc1   $t2, $f16
/* 01E4 */ bgez   $t2, .L1F8
/* 01E8 */ cvt.s.w $f26, $f16
/* 01EC */ mtc1   $at, $f18
/* 01F0 */ nop
/* 01F4 */ add.s  $f26, $f26, $f18
.L1F8:
/* 01F8 */ lbu    $v0, 0x22($s2)
/* 01FC */ addiu  $at, $zero, 0x1
/* 0200 */ beqz   $v0, .L220
/* 0204 */ nop
/* 0208 */ beq    $v0, $at, .L24C
/* 020C */ addiu  $at, $zero, 0x2
/* 0210 */ beq    $v0, $at, .L278
/* 0214 */ nop
/* 0218 */ b      .L29C
/* 021C */ lw     $t7, 0xA4($sp)
.L220:
/* 0220 */ lw     $t9, GOT_func_80023914($gp)
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x58($sp)
/* 0230 */ beqz   $v0, .L428
/* 0234 */ sw     $v0, 0xB0($sp)
/* 0238 */ addiu  $t3, $sp, 0xB0
/* 023C */ addiu  $t4, $zero, 0x1
/* 0240 */ sw     $t3, 0xAC($sp)
/* 0244 */ b      .L298
/* 0248 */ sw     $t4, 0xA4($sp)
.L24C:
/* 024C */ lw     $t9, GOT_func_8002394C($gp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x58($sp)
/* 025C */ beqz   $v0, .L428
/* 0260 */ sw     $v0, 0xB0($sp)
/* 0264 */ addiu  $t5, $sp, 0xB0
/* 0268 */ addiu  $t6, $zero, 0x1
/* 026C */ sw     $t5, 0xAC($sp)
/* 0270 */ b      .L298
/* 0274 */ sw     $t6, 0xA4($sp)
.L278:
/* 0278 */ lw     $t9, GOT_func_800311E4($gp)
/* 027C */ addiu  $a0, $zero, 0x6
/* 0280 */ addiu  $a1, $sp, 0xA4
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x58($sp)
/* 0290 */ beqz   $v0, .L428
/* 0294 */ sw     $v0, 0xAC($sp)
.L298:
/* 0298 */ lw     $t7, 0xA4($sp)
.L29C:
/* 029C */ or     $s1, $zero, $zero
/* 02A0 */ blezl  $t7, .L42C
/* 02A4 */ lw     $ra, 0x5C($sp)
/* 02A8 */ neg.s  $f4, $f30
/* 02AC */ lw     $s0, 0xAC($sp)
/* 02B0 */ swc1   $f4, 0x64($sp)
/* 02B4 */ lw     $a0, 0x0($s0)
.L2B8:
/* 02B8 */ lwc1   $f6, 0xC($s3)
/* 02BC */ lwc1   $f10, 0x14($s3)
/* 02C0 */ lwc1   $f12, 0xC($a0)
/* 02C4 */ lwc1   $f0, 0x14($a0)
/* 02C8 */ lwc1   $f4, 0x64($sp)
/* 02CC */ sub.s  $f12, $f12, $f6
/* 02D0 */ lwc1   $f8, 0x10($s3)
/* 02D4 */ lwc1   $f2, 0x10($a0)
/* 02D8 */ sub.s  $f0, $f0, $f10
/* 02DC */ mul.s  $f16, $f12, $f28
/* 02E0 */ sub.s  $f2, $f2, $f8
/* 02E4 */ mul.s  $f18, $f0, $f20
/* 02E8 */ add.s  $f14, $f16, $f18
/* 02EC */ c.lt.s $f4, $f14
/* 02F0 */ nop
/* 02F4 */ bc1fl  .L414
/* 02F8 */ lw     $t3, 0xA4($sp)
/* 02FC */ c.lt.s $f14, $f30
/* 0300 */ nop
/* 0304 */ bc1fl  .L414
/* 0308 */ lw     $t3, 0xA4($sp)
/* 030C */ neg.s  $f6, $f12
/* 0310 */ neg.s  $f16, $f2
/* 0314 */ mul.s  $f8, $f6, $f20
/* 0318 */ neg.s  $f6, $f26
/* 031C */ mul.s  $f10, $f0, $f28
/* 0320 */ add.s  $f0, $f8, $f10
/* 0324 */ mul.s  $f18, $f16, $f24
/* 0328 */ nop
/* 032C */ mul.s  $f4, $f0, $f22
/* 0330 */ add.s  $f0, $f18, $f4
/* 0334 */ c.lt.s $f6, $f0
/* 0338 */ nop
/* 033C */ bc1f   .L410
/* 0340 */ nop
/* 0344 */ c.lt.s $f0, $f26
/* 0348 */ nop
/* 034C */ bc1fl  .L414
/* 0350 */ lw     $t3, 0xA4($sp)
/* 0354 */ mul.s  $f8, $f2, $f22
/* 0358 */ mtc1   $zero, $f16
/* 035C */ lwc1   $f18, 0x90($sp)
/* 0360 */ mul.s  $f10, $f0, $f24
/* 0364 */ add.s  $f2, $f8, $f10
/* 0368 */ c.le.s $f16, $f2
/* 036C */ nop
/* 0370 */ bc1fl  .L414
/* 0374 */ lw     $t3, 0xA4($sp)
/* 0378 */ c.lt.s $f2, $f18
/* 037C */ nop
/* 0380 */ bc1fl  .L414
/* 0384 */ lw     $t3, 0xA4($sp)
/* 0388 */ lbu    $v0, 0x22($s2)
/* 038C */ addiu  $at, $zero, 0x1
/* 0390 */ beql   $v0, $zero, .L3B4
/* 0394 */ lbu    $t8, 0x1D($s2)
/* 0398 */ beq    $v0, $at, .L410
/* 039C */ addiu  $at, $zero, 0x2
/* 03A0 */ beql   $v0, $at, .L3F8
/* 03A4 */ lw     $t1, 0x68($a0)
/* 03A8 */ b      .L414
/* 03AC */ lw     $t3, 0xA4($sp)
/* 03B0 */ lbu    $t8, 0x1D($s2)
.L3B4:
/* 03B4 */ addiu  $a1, $zero, 0x1
/* 03B8 */ lui    $at, 0x4F80
/* 03BC */ mtc1   $t8, $f4
/* 03C0 */ bgez   $t8, .L3D4
/* 03C4 */ cvt.s.w $f4, $f4
/* 03C8 */ mtc1   $at, $f6
/* 03CC */ nop
/* 03D0 */ add.s  $f4, $f4, $f6
.L3D4:
/* 03D4 */ lw     $t9, 0x68($a0)
/* 03D8 */ mfc1   $a2, $f4
/* 03DC */ lw     $t0, 0x0($t9)
/* 03E0 */ lw     $t9, 0x110($t0)
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ b      .L410
/* 03F0 */ lw     $gp, 0x58($sp)
/* 03F4 */ lw     $t1, 0x68($a0)
.L3F8:
/* 03F8 */ lbu    $a1, 0x1D($s2)
/* 03FC */ lw     $t2, 0x0($t1)
/* 0400 */ lw     $t9, 0x28($t2)
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x58($sp)
.L410:
/* 0410 */ lw     $t3, 0xA4($sp)
.L414:
/* 0414 */ addiu  $s1, $s1, 0x1
/* 0418 */ addiu  $s0, $s0, 0x4
/* 041C */ slt    $at, $s1, $t3
/* 0420 */ bnel   $at, $zero, .L2B8
/* 0424 */ lw     $a0, 0x0($s0)
.L428:
/* 0428 */ lw     $ra, 0x5C($sp)
.L42C:
/* 042C */ ldc1   $f20, 0x18($sp)
/* 0430 */ ldc1   $f22, 0x20($sp)
/* 0434 */ ldc1   $f24, 0x28($sp)
/* 0438 */ ldc1   $f26, 0x30($sp)
/* 043C */ ldc1   $f28, 0x38($sp)
/* 0440 */ ldc1   $f30, 0x40($sp)
/* 0444 */ lw     $s0, 0x48($sp)
/* 0448 */ lw     $s1, 0x4C($sp)
/* 044C */ lw     $s2, 0x50($sp)
/* 0450 */ lw     $s3, 0x54($sp)
/* 0454 */ jr     $ra
/* 0458 */ addiu  $sp, $sp, 0xB8

# export 2
glabel EffectBox_update
/* 045C */ sw     $a0, 0x0($sp)
/* 0460 */ jr     $ra
/* 0464 */ nop

# export 3
glabel EffectBox_print
/* 0468 */ lui    $gp, 0x0
/* 046C */ ori    $gp, $gp, 0x0
/* 0470 */ nop
/* 0474 */ addiu  $sp, $sp, -0x28
/* 0478 */ sw     $ra, 0x24($sp)
/* 047C */ sw     $gp, 0x20($sp)
/* 0480 */ lb     $t6, 0x3F($sp)
/* 0484 */ lw     $t7, 0x38($sp)
/* 0488 */ lui    $at, 0x3F80
/* 048C */ beql   $t6, $zero, .L4B0
/* 0490 */ lw     $ra, 0x24($sp)
/* 0494 */ lw     $t9, GOT_func_80035000($gp)
/* 0498 */ mtc1   $at, $f18
/* 049C */ sw     $t7, 0x10($sp)
/* 04A0 */ jalr   $t9
/* 04A4 */ swc1   $f18, 0x14($sp)
/* 04A8 */ lw     $gp, 0x20($sp)
/* 04AC */ lw     $ra, 0x24($sp)
.L4B0:
/* 04B0 */ addiu  $sp, $sp, 0x28
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# export 4
glabel EffectBox_free
/* 04BC */ lui    $gp, 0x0
/* 04C0 */ ori    $gp, $gp, 0x0
/* 04C4 */ nop
/* 04C8 */ addiu  $sp, $sp, -0x20
/* 04CC */ sw     $ra, 0x1C($sp)
/* 04D0 */ sw     $gp, 0x18($sp)
/* 04D4 */ sw     $a1, 0x24($sp)
/* 04D8 */ lw     $t9, GOT_func_80023B60($gp)
/* 04DC */ jalr   $t9
/* 04E0 */ nop
/* 04E4 */ lw     $gp, 0x18($sp)
/* 04E8 */ lw     $ra, 0x1C($sp)
/* 04EC */ addiu  $sp, $sp, 0x20
/* 04F0 */ jr     $ra
/* 04F4 */ nop

# export 5
glabel EffectBox_getModelFlags
/* 04F8 */ sw     $a0, 0x0($sp)
/* 04FC */ or     $v0, $zero, $zero
/* 0500 */ jr     $ra
/* 0504 */ nop

# export 6
glabel EffectBox_getStateSize
/* 0508 */ sw     $a0, 0x0($sp)
/* 050C */ sw     $a1, 0x4($sp)
/* 0510 */ or     $v0, $zero, $zero
/* 0514 */ jr     $ra
/* 0518 */ nop
/* 051C */ nop
