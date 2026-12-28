# DLL 92 (id 0x5C): camcloudrunner (camera at a fixed side, 75-100 above; SB_Cloudrunner asks for it through animseqSetCamera)
# text 0x520, rodata 0x20, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camcloudrunner_ctor
dll_dtor   camcloudrunner_dtor
dll_export camcloudrunnerStart  # 0
dll_export camcloudrunnerUpdate  # 1
dll_export camcloudrunnerEnd  # 2
dll_export camcloudrunnerEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import envFxActionStart, 0x14
got_import D_8008C958, 0x18
got_import mmFree, 0x1C
dll_gp_relocs
    .word camcloudrunnerStart
    .word camcloudrunnerUpdate
    .word camcloudrunnerEnd
dll_data_relocs
dll_got_end

dll_text

glabel camcloudrunner_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camcloudrunner_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Allocates the record and starts environment effect 0x84.
# export 0
glabel camcloudrunnerStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_mmAlloc($gp)
/* 0040 */ addiu  $a0, $zero, 0x2C
/* 0044 */ addiu  $a1, $zero, 0xF
/* 0048 */ jalr   $t9
/* 004C */ or     $a2, $zero, $zero
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ mtc1   $zero, $f0
/* 0058 */ lui    $at, 0x42C8
/* 005C */ lw     $v1, GOT_bss($gp)
/* 0060 */ mtc1   $at, $f4
/* 0064 */ lui    $at, 0x42F0
/* 0068 */ addiu  $v1, $v1, %lo(bss_0)
/* 006C */ sw     $v0, 0x0($v1)
/* 0070 */ swc1   $f0, 0x0($v0)
/* 0074 */ lw     $t7, 0x0($v1)
/* 0078 */ mtc1   $at, $f6
/* 007C */ lui    $at, 0x3F80
/* 0080 */ swc1   $f0, 0x4($t7)
/* 0084 */ lw     $t8, 0x0($v1)
/* 0088 */ mtc1   $at, $f10
/* 008C */ lui    $at, 0x4296
/* 0090 */ swc1   $f4, 0x8($t8)
/* 0094 */ lw     $t9, 0x0($v1)
/* 0098 */ mtc1   $at, $f16
/* 009C */ addiu  $a2, $zero, 0x84
/* 00A0 */ swc1   $f6, 0x10($t9)
/* 00A4 */ lw     $t0, 0x0($v1)
/* 00A8 */ or     $a3, $zero, $zero
/* 00AC */ lwc1   $f8, 0x10($t0)
/* 00B0 */ swc1   $f8, 0xC($t0)
/* 00B4 */ lw     $t1, 0x0($v1)
/* 00B8 */ swc1   $f10, 0x14($t1)
/* 00BC */ lw     $t2, 0x0($v1)
/* 00C0 */ sb     $zero, 0x28($t2)
/* 00C4 */ lw     $t3, 0x0($v1)
/* 00C8 */ swc1   $f16, 0x1C($t3)
/* 00CC */ lw     $t4, 0x20($sp)
/* 00D0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 00D4 */ lw     $a0, 0xA0($t4)
/* 00D8 */ jalr   $t9
/* 00DC */ or     $a1, $a0, $zero
/* 00E0 */ lw     $gp, 0x18($sp)
/* 00E4 */ lw     $ra, 0x1C($sp)
/* 00E8 */ addiu  $sp, $sp, 0x20
/* 00EC */ jr     $ra
/* 00F0 */ nop

# Per frame: view from a fixed side with a view angle of 40.
# export 1
glabel camcloudrunnerUpdate
/* 00F4 */ lui    $gp, 0x0
/* 00F8 */ ori    $gp, $gp, 0x0
/* 00FC */ nop
/* 0100 */ addiu  $sp, $sp, -0x28
/* 0104 */ sw     $ra, 0x1C($sp)
/* 0108 */ sw     $gp, 0x18($sp)
/* 010C */ or     $a3, $a0, $zero
/* 0110 */ lw     $a1, 0xA0($a3)
/* 0114 */ or     $a2, $zero, $zero
/* 0118 */ beqz   $a1, .L150
/* 011C */ nop
/* 0120 */ sw     $a1, 0x24($sp)
/* 0124 */ sw     $a3, 0x28($sp)
/* 0128 */ lw     $t6, 0x68($a1)
/* 012C */ or     $a0, $a1, $zero
/* 0130 */ lw     $t7, 0x0($t6)
/* 0134 */ lw     $t9, 0x30($t7)
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x18($sp)
/* 0144 */ lw     $a1, 0x24($sp)
/* 0148 */ lw     $a3, 0x28($sp)
/* 014C */ or     $a2, $v0, $zero
.L150:
/* 0150 */ lw     $v1, GOT_bss($gp)
/* 0154 */ addiu  $t0, $zero, 0x2
/* 0158 */ addiu  $v1, $v1, %lo(bss_0)
/* 015C */ lw     $v0, 0x0($v1)
/* 0160 */ lbu    $t8, 0x28($v0)
/* 0164 */ beql   $a2, $t8, .L20C
/* 0168 */ lui    $at, 0x3F80
/* 016C */ bne    $a2, $t0, .L184
/* 0170 */ lui    $at, 0x42F0
/* 0174 */ lui    $at, 0x435C
/* 0178 */ mtc1   $at, $f12
/* 017C */ b      .L18C
/* 0180 */ nop
.L184:
/* 0184 */ mtc1   $at, $f12
/* 0188 */ nop
.L18C:
/* 018C */ beq    $a2, $t0, .L1AC
/* 0190 */ addiu  $at, $zero, 0x5
/* 0194 */ beq    $a2, $at, .L1AC
/* 0198 */ lui    $at, 0x4296
/* 019C */ mtc1   $at, $f0
/* 01A0 */ mtc1   $zero, $f2
/* 01A4 */ b      .L1BC
/* 01A8 */ sb     $a2, 0x28($v0)
.L1AC:
/* 01AC */ lui    $at, 0x42C8
/* 01B0 */ mtc1   $at, $f0
/* 01B4 */ lwc1   $f2, 0x4($v0)
/* 01B8 */ sb     $a2, 0x28($v0)
.L1BC:
/* 01BC */ lw     $v0, 0x0($v1)
/* 01C0 */ lwc1   $f4, 0xC($v0)
/* 01C4 */ sub.s  $f6, $f12, $f4
/* 01C8 */ swc1   $f6, 0x18($v0)
/* 01CC */ lw     $v0, 0x0($v1)
/* 01D0 */ mtc1   $zero, $f6
/* 01D4 */ lwc1   $f8, 0xC($v0)
/* 01D8 */ swc1   $f8, 0x10($v0)
/* 01DC */ lw     $v0, 0x0($v1)
/* 01E0 */ lwc1   $f10, 0x1C($v0)
/* 01E4 */ add.s  $f16, $f10, $f2
/* 01E8 */ sub.s  $f18, $f0, $f16
/* 01EC */ swc1   $f18, 0x24($v0)
/* 01F0 */ lw     $v0, 0x0($v1)
/* 01F4 */ lwc1   $f4, 0x1C($v0)
/* 01F8 */ swc1   $f4, 0x20($v0)
/* 01FC */ lw     $t1, 0x0($v1)
/* 0200 */ swc1   $f6, 0x14($t1)
/* 0204 */ lw     $v0, 0x0($v1)
/* 0208 */ lui    $at, 0x3F80
.L20C:
/* 020C */ mtc1   $at, $f2
/* 0210 */ lwc1   $f0, 0x14($v0)
/* 0214 */ addiu  $t0, $zero, 0x2
/* 0218 */ c.lt.s $f0, $f2
/* 021C */ nop
/* 0220 */ bc1f   .L29C
/* 0224 */ nop
/* 0228 */ lw     $a0, GOT_D_8008C958($gp)
/* 022C */ lw     $at, GOT_ro($gp)
/* 0230 */ lwc1   $f10, 0x0($a0)
/* 0234 */ lwc1   $f8, %lo(ro_0)($at)
/* 0238 */ mul.s  $f16, $f8, $f10
/* 023C */ add.s  $f18, $f0, $f16
/* 0240 */ swc1   $f18, 0x14($v0)
/* 0244 */ lw     $v0, 0x0($v1)
/* 0248 */ lwc1   $f0, 0x14($v0)
/* 024C */ c.lt.s $f2, $f0
/* 0250 */ nop
/* 0254 */ bc1fl  .L26C
/* 0258 */ lwc1   $f6, 0x18($v0)
/* 025C */ swc1   $f2, 0x14($v0)
/* 0260 */ lw     $v0, 0x0($v1)
/* 0264 */ lwc1   $f0, 0x14($v0)
/* 0268 */ lwc1   $f6, 0x18($v0)
.L26C:
/* 026C */ lwc1   $f4, 0x10($v0)
/* 0270 */ mul.s  $f8, $f0, $f6
/* 0274 */ add.s  $f10, $f4, $f8
/* 0278 */ swc1   $f10, 0xC($v0)
/* 027C */ lw     $v0, 0x0($v1)
/* 0280 */ lwc1   $f16, 0x14($v0)
/* 0284 */ lwc1   $f18, 0x24($v0)
/* 0288 */ lwc1   $f4, 0x20($v0)
/* 028C */ mul.s  $f6, $f16, $f18
/* 0290 */ add.s  $f8, $f4, $f6
/* 0294 */ swc1   $f8, 0x1C($v0)
/* 0298 */ lw     $v0, 0x0($v1)
.L29C:
/* 029C */ beq    $a2, $t0, .L364
/* 02A0 */ lw     $a0, GOT_D_8008C958($gp)
/* 02A4 */ addiu  $at, $zero, 0x5
/* 02A8 */ beql   $a2, $at, .L368
/* 02AC */ lh     $t4, 0x2($a1)
/* 02B0 */ lh     $t2, 0x4($a1)
/* 02B4 */ lw     $at, GOT_ro($gp)
/* 02B8 */ lwc1   $f6, 0x0($v0)
/* 02BC */ mtc1   $t2, $f10
/* 02C0 */ lwc1   $f12, %lo(ro_4)($at)
/* 02C4 */ lw     $at, GOT_ro($gp)
/* 02C8 */ cvt.s.w $f16, $f10
/* 02CC */ lwc1   $f18, %lo(ro_8)($at)
/* 02D0 */ lw     $at, GOT_ro($gp)
/* 02D4 */ div.s  $f4, $f16, $f18
/* 02D8 */ sub.s  $f8, $f6, $f4
/* 02DC */ swc1   $f8, 0x0($v0)
/* 02E0 */ lh     $t3, 0x2($a1)
/* 02E4 */ lwc1   $f18, %lo(ro_C)($at)
/* 02E8 */ lw     $v0, 0x0($v1)
/* 02EC */ mtc1   $t3, $f10
/* 02F0 */ lwc1   $f4, 0x4($v0)
/* 02F4 */ cvt.s.w $f16, $f10
/* 02F8 */ div.s  $f6, $f16, $f18
/* 02FC */ sub.s  $f8, $f4, $f6
/* 0300 */ swc1   $f8, 0x4($v0)
/* 0304 */ lw     $v0, 0x0($v1)
/* 0308 */ lwc1   $f16, 0x0($a0)
/* 030C */ lwc1   $f2, 0x0($v0)
/* 0310 */ mul.s  $f10, $f2, $f12
/* 0314 */ nop
/* 0318 */ mul.s  $f18, $f10, $f16
/* 031C */ sub.s  $f4, $f2, $f18
/* 0320 */ swc1   $f4, 0x0($v0)
/* 0324 */ lw     $v0, 0x0($v1)
/* 0328 */ lwc1   $f8, 0x0($a0)
/* 032C */ lwc1   $f0, 0x4($v0)
/* 0330 */ mul.s  $f6, $f0, $f12
/* 0334 */ nop
/* 0338 */ mul.s  $f10, $f6, $f8
/* 033C */ sub.s  $f16, $f0, $f10
/* 0340 */ swc1   $f16, 0x4($v0)
/* 0344 */ lw     $v0, 0x0($v1)
/* 0348 */ lwc1   $f18, 0x10($a1)
/* 034C */ lwc1   $f4, 0x1C($v0)
/* 0350 */ lwc1   $f8, 0x4($v0)
/* 0354 */ add.s  $f6, $f18, $f4
/* 0358 */ add.s  $f10, $f6, $f8
/* 035C */ b      .L3EC
/* 0360 */ swc1   $f10, 0x10($a3)
.L364:
/* 0364 */ lh     $t4, 0x2($a1)
.L368:
/* 0368 */ lw     $at, GOT_ro($gp)
/* 036C */ lwc1   $f8, 0x4($v0)
/* 0370 */ mtc1   $t4, $f16
/* 0374 */ lwc1   $f12, %lo(ro_10)($at)
/* 0378 */ lw     $at, GOT_ro($gp)
/* 037C */ cvt.s.w $f18, $f16
/* 0380 */ lwc1   $f4, %lo(ro_14)($at)
/* 0384 */ lw     $at, GOT_ro($gp)
/* 0388 */ div.s  $f6, $f18, $f4
/* 038C */ sub.s  $f10, $f8, $f6
/* 0390 */ swc1   $f10, 0x4($v0)
/* 0394 */ lw     $v0, 0x0($v1)
/* 0398 */ lwc1   $f18, 0x0($a0)
/* 039C */ lwc1   $f2, 0x0($v0)
/* 03A0 */ mul.s  $f16, $f2, $f12
/* 03A4 */ nop
/* 03A8 */ mul.s  $f4, $f16, $f18
/* 03AC */ sub.s  $f8, $f2, $f4
/* 03B0 */ swc1   $f8, 0x0($v0)
/* 03B4 */ lw     $v0, 0x0($v1)
/* 03B8 */ lwc1   $f6, %lo(ro_18)($at)
/* 03BC */ lwc1   $f16, 0x0($a0)
/* 03C0 */ lwc1   $f0, 0x4($v0)
/* 03C4 */ mul.s  $f10, $f0, $f6
/* 03C8 */ nop
/* 03CC */ mul.s  $f18, $f10, $f16
/* 03D0 */ sub.s  $f4, $f0, $f18
/* 03D4 */ swc1   $f4, 0x4($v0)
/* 03D8 */ lw     $t5, 0x0($v1)
/* 03DC */ lwc1   $f8, 0x10($a1)
/* 03E0 */ lwc1   $f6, 0x1C($t5)
/* 03E4 */ add.s  $f10, $f8, $f6
/* 03E8 */ swc1   $f10, 0x10($a3)
.L3EC:
/* 03EC */ lui    $at, 0x4040
/* 03F0 */ mtc1   $at, $f12
/* 03F4 */ lui    $at, 0x42C4
/* 03F8 */ mtc1   $at, $f18
/* 03FC */ lwc1   $f16, 0xC($a1)
/* 0400 */ lw     $t6, 0x0($v1)
/* 0404 */ addiu  $t9, $zero, 0x708
/* 0408 */ add.s  $f4, $f16, $f18
/* 040C */ lwc1   $f8, 0x8($t6)
/* 0410 */ addiu  $t8, $zero, 0x4000
/* 0414 */ lui    $at, 0x4220
/* 0418 */ add.s  $f6, $f4, $f8
/* 041C */ mtc1   $at, $f4
/* 0420 */ addiu  $t4, $zero, 0x1E
/* 0424 */ lui    $at, 0x42C8
/* 0428 */ swc1   $f6, 0xC($a3)
/* 042C */ lw     $t7, 0x0($v1)
/* 0430 */ lwc1   $f10, 0x14($a1)
/* 0434 */ lwc1   $f16, 0x0($t7)
/* 0438 */ sh     $t9, 0x2($a3)
/* 043C */ sh     $t8, 0x0($a3)
/* 0440 */ add.s  $f18, $f10, $f16
/* 0444 */ mtc1   $at, $f10
/* 0448 */ lui    $at, 0xC040
/* 044C */ swc1   $f18, 0x14($a3)
/* 0450 */ lh     $t1, 0x4($a1)
/* 0454 */ sb     $t4, 0x115($a3)
/* 0458 */ swc1   $f4, 0xB0($a3)
/* 045C */ negu   $t2, $t1
/* 0460 */ sra    $t3, $t2, 3
/* 0464 */ sh     $t3, 0x4($a3)
/* 0468 */ lw     $v0, 0x0($v1)
/* 046C */ lwc1   $f2, 0x8($v0)
/* 0470 */ lwc1   $f8, 0xC($v0)
/* 0474 */ sub.s  $f6, $f8, $f2
/* 0478 */ div.s  $f0, $f6, $f10
/* 047C */ c.lt.s $f12, $f0
/* 0480 */ nop
/* 0484 */ bc1fl  .L498
/* 0488 */ mtc1   $at, $f12
/* 048C */ b      .L4B0
/* 0490 */ mov.s  $f0, $f12
/* 0494 */ mtc1   $at, $f12
.L498:
/* 0498 */ nop
/* 049C */ c.lt.s $f0, $f12
/* 04A0 */ nop
/* 04A4 */ bc1fl  .L4B4
/* 04A8 */ lwc1   $f16, 0x0($a0)
/* 04AC */ mov.s  $f0, $f12
.L4B0:
/* 04B0 */ lwc1   $f16, 0x0($a0)
.L4B4:
/* 04B4 */ mul.s  $f0, $f0, $f16
/* 04B8 */ add.s  $f18, $f2, $f0
/* 04BC */ swc1   $f18, 0x8($v0)
/* 04C0 */ lw     $ra, 0x1C($sp)
/* 04C4 */ jr     $ra
/* 04C8 */ addiu  $sp, $sp, 0x28

# Frees the record.
# export 2
glabel camcloudrunnerEnd
/* 04CC */ lui    $gp, 0x0
/* 04D0 */ ori    $gp, $gp, 0x0
/* 04D4 */ nop
/* 04D8 */ addiu  $sp, $sp, -0x20
/* 04DC */ sw     $ra, 0x1C($sp)
/* 04E0 */ sw     $gp, 0x18($sp)
/* 04E4 */ sw     $a0, 0x20($sp)
/* 04E8 */ lw     $t9, GOT_mmFree($gp)
/* 04EC */ lw     $a0, GOT_bss($gp)
/* 04F0 */ jalr   $t9
/* 04F4 */ lw     $a0, %lo(bss_0)($a0)
/* 04F8 */ lw     $gp, 0x18($sp)
/* 04FC */ lw     $ra, 0x1C($sp)
/* 0500 */ addiu  $sp, $sp, 0x20
/* 0504 */ jr     $ra
/* 0508 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camcloudrunnerEmptySetValues
/* 050C */ sw     $a0, 0x0($sp)
/* 0510 */ jr     $ra
/* 0514 */ nop
/* 0518 */ nop
/* 051C */ nop

dll_rodata
ro_0:
    .word 0x3BA3D70A  # 0.005f
ro_4:
    .word 0x3CA3D70A  # 0.02f
ro_8:
    .word 0x45527000  # 3367f
ro_C:
    .word 0x44AAA000  # 1365f
ro_10:
    .word 0x3CA3D70A  # 0.02f
ro_14:
    .word 0x450E3000  # 2275f
ro_18:
    .word 0x3C54FDF4  # 0.013f
    .word 0x00000000

dll_bss
bss_0: .space 0x10
