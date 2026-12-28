# DLL 676 (id 0x81D3): DBplatform (objects: DBplatform)
# text 0x4A0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DBplatform_ctor
dll_dtor   DBplatform_dtor
dll_export DBplatform_setup  # 0
dll_export DBplatform_control  # 1
dll_export DBplatform_update  # 2
dll_export DBplatform_print  # 3
dll_export DBplatform_free  # 4
dll_export DBplatform_getModelFlags  # 5
dll_export DBplatform_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import D_8008C950, 0x14
got_import func_80023914, 0x18
got_import func_80016298, 0x1C
got_import func_80014670, 0x20
got_import func_80035000, 0x24
dll_gp_relocs
    .word DBplatform_setup
    .word DBplatform_control
    .word DBplatform_print
dll_data_relocs
dll_got_end

dll_text

glabel DBplatform_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBplatform_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBplatform_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $t9, GOT_func_800147EC($gp)
/* 0040 */ lw     $v1, 0xB8($a2)
/* 0044 */ lh     $a0, 0x1E($a1)
/* 0048 */ sw     $a2, 0x28($sp)
/* 004C */ sw     $a1, 0x2C($sp)
/* 0050 */ jalr   $t9
/* 0054 */ sw     $v1, 0x24($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $v1, 0x24($sp)
/* 0060 */ lw     $a1, 0x2C($sp)
/* 0064 */ beqz   $v0, .L74
/* 0068 */ lw     $a2, 0x28($sp)
/* 006C */ b      .L7C
/* 0070 */ sb     $zero, 0x8($v1)
.L74:
/* 0074 */ addiu  $t6, $zero, 0x3
/* 0078 */ sb     $t6, 0x8($v1)
.L7C:
/* 007C */ lwc1   $f4, 0xC($a1)
/* 0080 */ lw     $v0, 0x54($a2)
/* 0084 */ lui    $at, 0x4080
/* 0088 */ swc1   $f4, 0x10($a2)
/* 008C */ lwc1   $f6, 0x8($a1)
/* 0090 */ mtc1   $at, $f18
/* 0094 */ addiu  $v1, $zero, 0x10
/* 0098 */ swc1   $f6, 0xC($a2)
/* 009C */ lwc1   $f8, 0x10($a1)
/* 00A0 */ addiu  $t9, $zero, 0x64
/* 00A4 */ addiu  $t0, $zero, -0x64
/* 00A8 */ swc1   $f8, 0x14($a2)
/* 00AC */ lh     $t7, 0x1A($a1)
/* 00B0 */ addiu  $t1, $zero, 0x8
/* 00B4 */ addiu  $t2, $zero, 0x1
/* 00B8 */ sh     $t7, 0x52($v0)
/* 00BC */ lh     $t8, 0x1A($a1)
/* 00C0 */ mtc1   $t8, $f10
/* 00C4 */ nop
/* 00C8 */ cvt.s.w $f16, $f10
/* 00CC */ mul.s  $f4, $f16, $f18
/* 00D0 */ swc1   $f4, 0xA8($a2)
/* 00D4 */ lh     $t3, 0x58($v0)
/* 00D8 */ sh     $t9, 0x56($v0)
/* 00DC */ sh     $t0, 0x54($v0)
/* 00E0 */ ori    $t4, $t3, 0x1
/* 00E4 */ sb     $t1, 0x5F($v0)
/* 00E8 */ sb     $t2, 0x60($v0)
/* 00EC */ sh     $t4, 0x58($v0)
/* 00F0 */ sw     $v1, 0x44($v0)
/* 00F4 */ sw     $v1, 0x40($v0)
/* 00F8 */ lw     $ra, 0x1C($sp)
/* 00FC */ jr     $ra
/* 0100 */ addiu  $sp, $sp, 0x28

# export 1
glabel DBplatform_control
/* 0104 */ lui    $gp, 0x0
/* 0108 */ ori    $gp, $gp, 0x0
/* 010C */ nop
/* 0110 */ addiu  $sp, $sp, -0x30
/* 0114 */ sw     $s0, 0x14($sp)
/* 0118 */ or     $s0, $a0, $zero
/* 011C */ sw     $ra, 0x1C($sp)
/* 0120 */ sw     $gp, 0x18($sp)
/* 0124 */ lw     $v1, 0xB8($s0)
/* 0128 */ lw     $a2, 0x4C($s0)
/* 012C */ addiu  $at, $zero, 0x1
/* 0130 */ lbu    $v0, 0x8($v1)
/* 0134 */ beqz   $v0, .L368
/* 0138 */ nop
/* 013C */ beq    $v0, $at, .L300
/* 0140 */ addiu  $at, $zero, 0x2
/* 0144 */ beq    $v0, $at, .L1FC
/* 0148 */ addiu  $at, $zero, 0x3
/* 014C */ bnel   $v0, $at, .L3F8
/* 0150 */ lw     $ra, 0x1C($sp)
/* 0154 */ lw     $v0, 0x54($s0)
/* 0158 */ lbu    $t6, 0x5A($v0)
/* 015C */ ori    $t7, $t6, 0x2
/* 0160 */ sb     $t7, 0x5A($v0)
/* 0164 */ lw     $t9, GOT_func_800147EC($gp)
/* 0168 */ lh     $a0, 0x20($a2)
/* 016C */ sw     $a2, 0x2C($sp)
/* 0170 */ jalr   $t9
/* 0174 */ sw     $v1, 0x28($sp)
/* 0178 */ lw     $gp, 0x18($sp)
/* 017C */ lw     $v1, 0x28($sp)
/* 0180 */ beqz   $v0, .L19C
/* 0184 */ lw     $a2, 0x2C($sp)
/* 0188 */ addiu  $t8, $zero, 0x2
/* 018C */ sb     $t8, 0x8($v1)
/* 0190 */ lh     $t9, 0x1C($a2)
/* 0194 */ b      .L3F4
/* 0198 */ sw     $t9, 0x0($v1)
.L19C:
/* 019C */ lw     $v0, 0x54($s0)
/* 01A0 */ addiu  $t2, $zero, 0x8
/* 01A4 */ addiu  $v1, $zero, 0x10
/* 01A8 */ lh     $t0, 0x58($v0)
/* 01AC */ addiu  $t6, $zero, 0x1
/* 01B0 */ ori    $t1, $t0, 0x1
/* 01B4 */ sh     $t1, 0x58($v0)
/* 01B8 */ lw     $t3, 0x54($s0)
/* 01BC */ sb     $t2, 0x5F($t3)
/* 01C0 */ lw     $t4, 0x54($s0)
/* 01C4 */ sw     $v1, 0x44($t4)
/* 01C8 */ lw     $t5, 0x54($s0)
/* 01CC */ sw     $v1, 0x40($t5)
/* 01D0 */ lw     $t7, 0x54($s0)
/* 01D4 */ sb     $t6, 0x60($t7)
/* 01D8 */ lw     $v0, 0x54($s0)
/* 01DC */ lh     $t8, 0x58($v0)
/* 01E0 */ ori    $t9, $t8, 0x4
/* 01E4 */ sh     $t9, 0x58($v0)
/* 01E8 */ lw     $v0, 0x54($s0)
/* 01EC */ lh     $t0, 0x58($v0)
/* 01F0 */ ori    $t1, $t0, 0x40
/* 01F4 */ b      .L3F4
/* 01F8 */ sh     $t1, 0x58($v0)
.L1FC:
/* 01FC */ lw     $v0, 0x54($s0)
/* 0200 */ lw     $t5, GOT_D_8008C950($gp)
/* 0204 */ addiu  $t8, $zero, 0x3
/* 0208 */ lbu    $t2, 0x5A($v0)
/* 020C */ andi   $t3, $t2, 0xFFFD
/* 0210 */ sb     $t3, 0x5A($v0)
/* 0214 */ lw     $t4, 0x0($v1)
/* 0218 */ lbu    $t5, 0x0($t5)
/* 021C */ subu   $t6, $t4, $t5
/* 0220 */ bgez   $t6, .L230
/* 0224 */ sw     $t6, 0x0($v1)
/* 0228 */ b      .L3F4
/* 022C */ sb     $t8, 0x8($v1)
.L230:
/* 0230 */ lw     $t9, GOT_func_80023914($gp)
/* 0234 */ sw     $v1, 0x28($sp)
/* 0238 */ sw     $a2, 0x2C($sp)
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x18($sp)
/* 0248 */ sw     $v0, 0x24($sp)
/* 024C */ addiu  $a0, $v0, 0x18
/* 0250 */ lw     $t9, GOT_func_80016298($gp)
/* 0254 */ addiu  $a1, $s0, 0x18
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $a2, 0x2C($sp)
/* 0264 */ lw     $gp, 0x18($sp)
/* 0268 */ lw     $v1, 0x28($sp)
/* 026C */ lh     $t9, 0x1A($a2)
/* 0270 */ mtc1   $t9, $f4
/* 0274 */ nop
/* 0278 */ cvt.s.w $f6, $f4
/* 027C */ c.lt.s $f0, $f6
/* 0280 */ nop
/* 0284 */ bc1fl  .L3F8
/* 0288 */ lw     $ra, 0x1C($sp)
/* 028C */ lb     $t1, 0x19($a2)
/* 0290 */ lwc1   $f8, 0x10($s0)
/* 0294 */ lw     $t0, 0x24($sp)
/* 0298 */ mtc1   $t1, $f10
/* 029C */ lui    $at, 0x4120
/* 02A0 */ lwc1   $f0, 0x10($t0)
/* 02A4 */ cvt.s.w $f16, $f10
/* 02A8 */ add.s  $f2, $f8, $f16
/* 02AC */ c.lt.s $f0, $f2
/* 02B0 */ nop
/* 02B4 */ bc1fl  .L3F8
/* 02B8 */ lw     $ra, 0x1C($sp)
/* 02BC */ mtc1   $at, $f18
/* 02C0 */ nop
/* 02C4 */ sub.s  $f4, $f2, $f18
/* 02C8 */ c.lt.s $f4, $f0
/* 02CC */ nop
/* 02D0 */ bc1fl  .L3F8
/* 02D4 */ lw     $ra, 0x1C($sp)
/* 02D8 */ lw     $t9, GOT_func_80014670($gp)
/* 02DC */ lh     $a0, 0x1E($a2)
/* 02E0 */ sw     $v1, 0x28($sp)
/* 02E4 */ jalr   $t9
/* 02E8 */ addiu  $a1, $zero, 0x1
/* 02EC */ lw     $v1, 0x28($sp)
/* 02F0 */ lw     $gp, 0x18($sp)
/* 02F4 */ addiu  $t2, $zero, 0x1
/* 02F8 */ b      .L3F4
/* 02FC */ sb     $t2, 0x8($v1)
.L300:
/* 0300 */ lw     $t3, GOT_D_8008C950($gp)
/* 0304 */ lui    $at, 0x4F80
/* 0308 */ lbu    $t3, 0x0($t3)
/* 030C */ mtc1   $t3, $f6
/* 0310 */ bgez   $t3, .L324
/* 0314 */ cvt.s.w $f10, $f6
/* 0318 */ mtc1   $at, $f8
/* 031C */ nop
/* 0320 */ add.s  $f10, $f10, $f8
.L324:
/* 0324 */ lui    $at, 0x3F00
/* 0328 */ mtc1   $at, $f16
/* 032C */ lwc1   $f4, 0x10($s0)
/* 0330 */ lui    $at, 0x4120
/* 0334 */ mul.s  $f18, $f10, $f16
/* 0338 */ mtc1   $at, $f8
/* 033C */ sub.s  $f6, $f4, $f18
/* 0340 */ swc1   $f6, 0x10($s0)
/* 0344 */ lwc1   $f16, 0x10($s0)
/* 0348 */ lwc1   $f10, 0xC($a2)
/* 034C */ sub.s  $f4, $f10, $f16
/* 0350 */ c.lt.s $f8, $f4
/* 0354 */ nop
/* 0358 */ bc1fl  .L3F8
/* 035C */ lw     $ra, 0x1C($sp)
/* 0360 */ b      .L3F4
/* 0364 */ sb     $zero, 0x8($v1)
.L368:
/* 0368 */ lw     $t4, GOT_D_8008C950($gp)
/* 036C */ lui    $at, 0x4F80
/* 0370 */ lbu    $t4, 0x0($t4)
/* 0374 */ mtc1   $t4, $f18
/* 0378 */ bgez   $t4, .L38C
/* 037C */ cvt.s.w $f6, $f18
/* 0380 */ mtc1   $at, $f10
/* 0384 */ nop
/* 0388 */ add.s  $f6, $f6, $f10
.L38C:
/* 038C */ lw     $at, GOT_ro($gp)
/* 0390 */ lwc1   $f4, 0x10($s0)
/* 0394 */ lwc1   $f16, %lo(ro_14)($at)
/* 0398 */ mul.s  $f8, $f6, $f16
/* 039C */ sub.s  $f18, $f4, $f8
/* 03A0 */ swc1   $f18, 0x10($s0)
/* 03A4 */ lwc1   $f10, 0x10($s0)
/* 03A8 */ lwc1   $f0, 0xC($a2)
/* 03AC */ c.le.s $f0, $f10
/* 03B0 */ nop
/* 03B4 */ bc1fl  .L3F8
/* 03B8 */ lw     $ra, 0x1C($sp)
/* 03BC */ swc1   $f0, 0x10($s0)
/* 03C0 */ lw     $t9, GOT_func_80014670($gp)
/* 03C4 */ lh     $a0, 0x1E($a2)
/* 03C8 */ sw     $v1, 0x28($sp)
/* 03CC */ jalr   $t9
/* 03D0 */ or     $a1, $zero, $zero
/* 03D4 */ lw     $v1, 0x28($sp)
/* 03D8 */ lw     $gp, 0x18($sp)
/* 03DC */ addiu  $t5, $zero, 0x3
/* 03E0 */ sb     $t5, 0x8($v1)
/* 03E4 */ lw     $v0, 0x54($s0)
/* 03E8 */ lbu    $t6, 0x5A($v0)
/* 03EC */ ori    $t7, $t6, 0x2
/* 03F0 */ sb     $t7, 0x5A($v0)
.L3F4:
/* 03F4 */ lw     $ra, 0x1C($sp)
.L3F8:
/* 03F8 */ lw     $s0, 0x14($sp)
/* 03FC */ addiu  $sp, $sp, 0x30
/* 0400 */ jr     $ra
/* 0404 */ nop

# export 2
glabel DBplatform_update
/* 0408 */ sw     $a0, 0x0($sp)
/* 040C */ jr     $ra
/* 0410 */ nop

# export 3
glabel DBplatform_print
/* 0414 */ lui    $gp, 0x0
/* 0418 */ ori    $gp, $gp, 0x0
/* 041C */ nop
/* 0420 */ addiu  $sp, $sp, -0x28
/* 0424 */ sw     $ra, 0x24($sp)
/* 0428 */ sw     $gp, 0x20($sp)
/* 042C */ lb     $t6, 0x3F($sp)
/* 0430 */ lw     $t7, 0x38($sp)
/* 0434 */ lui    $at, 0x3F80
/* 0438 */ beql   $t6, $zero, .L45C
/* 043C */ lw     $ra, 0x24($sp)
/* 0440 */ lw     $t9, GOT_func_80035000($gp)
/* 0444 */ mtc1   $at, $f18
/* 0448 */ sw     $t7, 0x10($sp)
/* 044C */ jalr   $t9
/* 0450 */ swc1   $f18, 0x14($sp)
/* 0454 */ lw     $gp, 0x20($sp)
/* 0458 */ lw     $ra, 0x24($sp)
.L45C:
/* 045C */ addiu  $sp, $sp, 0x28
/* 0460 */ jr     $ra
/* 0464 */ nop

# export 4
glabel DBplatform_free
/* 0468 */ sw     $a0, 0x0($sp)
/* 046C */ sw     $a1, 0x4($sp)
/* 0470 */ jr     $ra
/* 0474 */ nop

# export 5
glabel DBplatform_getModelFlags
/* 0478 */ sw     $a0, 0x0($sp)
/* 047C */ or     $v0, $zero, $zero
/* 0480 */ jr     $ra
/* 0484 */ nop

# export 6
glabel DBplatform_getStateSize
/* 0488 */ sw     $a0, 0x0($sp)
/* 048C */ sw     $a1, 0x4($sp)
/* 0490 */ addiu  $v0, $zero, 0xC
/* 0494 */ jr     $ra
/* 0498 */ nop
/* 049C */ nop

dll_rodata
ro_0:
    .asciz " Removing Cylinder "
    .balign 4
ro_14:
    .word 0xBBA3D70A  # -0.005f
    .word 0x00000000
    .word 0x00000000
