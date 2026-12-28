# DLL 329 (id 0x8078): WallTorch (objects: WallTorch)
# text 0x460, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WallTorch_ctor
dll_dtor   WallTorch_dtor
dll_export WallTorch_setup  # 0
dll_export WallTorch_control  # 1
dll_export WallTorch_update  # 2
dll_export WallTorch_print  # 3
dll_export WallTorch_free  # 4
dll_export WallTorch_getModelFlags  # 5
dll_export WallTorch_getStateSize  # 6
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import dllLoad, 0x14
got_import dllFree, 0x18
got_import objGetPlayer, 0x1C
got_import vec3fDistance, 0x20
got_import gDLL_amsfx, 0x24
got_import objFindNearestInGroup, 0x28
got_import objDrawModel, 0x2C
got_import gDLL_modgfx, 0x30
got_import objRemoveFromGroup, 0x34
dll_gp_relocs
    .word WallTorch_setup
    .word WallTorch_control
    .word WallTorch_print
    .word WallTorch_free
dll_data_relocs
dll_got_end

dll_text

glabel WallTorch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WallTorch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WallTorch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ lb     $t7, 0x18($a1)
/* 0038 */ lw     $v1, 0xB8($a0)
/* 003C */ sll    $t8, $t7, 10
/* 0040 */ sh     $t8, 0x0($a0)
/* 0044 */ lh     $v0, 0x1A($a1)
/* 0048 */ blez   $v0, .L6C
/* 004C */ nop
/* 0050 */ mtc1   $v0, $f4
/* 0054 */ lui    $at, 0x3900
/* 0058 */ mtc1   $at, $f8
/* 005C */ cvt.s.w $f6, $f4
/* 0060 */ mul.s  $f10, $f6, $f8
/* 0064 */ b      .L78
/* 0068 */ swc1   $f10, 0x8($a0)
.L6C:
/* 006C */ lw     $at, GOT_ro($gp)
/* 0070 */ lwc1   $f16, %lo(ro_0)($at)
/* 0074 */ swc1   $f16, 0x8($a0)
.L78:
/* 0078 */ lw     $t9, GOT_objAddToGroup($gp)
/* 007C */ addiu  $a1, $zero, 0x37
/* 0080 */ sw     $v1, 0x24($sp)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $v1, 0x24($sp)
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ addiu  $t9, $zero, 0x2
/* 0098 */ sb     $t9, 0x4($v1)
/* 009C */ lw     $ra, 0x1C($sp)
/* 00A0 */ addiu  $sp, $sp, 0x28
/* 00A4 */ jr     $ra
/* 00A8 */ nop

# export 1
glabel WallTorch_control
/* 00AC */ lui    $gp, 0x0
/* 00B0 */ ori    $gp, $gp, 0x0
/* 00B4 */ nop
/* 00B8 */ addiu  $sp, $sp, -0x68
/* 00BC */ sw     $ra, 0x2C($sp)
/* 00C0 */ sw     $gp, 0x28($sp)
/* 00C4 */ sw     $s0, 0x24($sp)
/* 00C8 */ sw     $a0, 0x68($sp)
/* 00CC */ lw     $t6, 0x68($sp)
/* 00D0 */ lui    $at, 0xC000
/* 00D4 */ addiu  $a0, $zero, 0x1011
/* 00D8 */ lw     $t7, 0x4C($t6)
/* 00DC */ sw     $t7, 0x58($sp)
/* 00E0 */ lw     $s0, 0xB8($t6)
/* 00E4 */ lbu    $t8, 0x4($s0)
/* 00E8 */ andi   $t9, $t8, 0x2
/* 00EC */ beqz   $t9, .L160
/* 00F0 */ nop
/* 00F4 */ lw     $t9, GOT_dllLoad($gp)
/* 00F8 */ mtc1   $at, $f4
/* 00FC */ addiu  $a1, $zero, 0x1
/* 0100 */ jalr   $t9
/* 0104 */ swc1   $f4, 0x4C($sp)
/* 0108 */ addiu  $t0, $zero, -0x1
/* 010C */ sw     $v0, 0x54($sp)
/* 0110 */ sw     $t0, 0x10($sp)
/* 0114 */ sw     $zero, 0x14($sp)
/* 0118 */ lw     $t1, 0x0($v0)
/* 011C */ lui    $a3, 0x1
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ lw     $t9, 0x4($t1)
/* 0128 */ ori    $a3, $a3, 0x4
/* 012C */ lw     $a0, 0x68($sp)
/* 0130 */ or     $a1, $zero, $zero
/* 0134 */ jalr   $t9
/* 0138 */ addiu  $a2, $sp, 0x3C
/* 013C */ lw     $gp, 0x28($sp)
/* 0140 */ lw     $a0, 0x54($sp)
/* 0144 */ lw     $t9, GOT_dllFree($gp)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lbu    $t2, 0x4($s0)
/* 0154 */ lw     $gp, 0x28($sp)
/* 0158 */ andi   $t3, $t2, 0xFFFD
/* 015C */ sb     $t3, 0x4($s0)
.L160:
/* 0160 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $gp, 0x28($sp)
/* 0170 */ lw     $a1, 0x68($sp)
/* 0174 */ addiu  $a0, $v0, 0x18
/* 0178 */ lw     $t9, GOT_vec3fDistance($gp)
/* 017C */ addiu  $a1, $a1, 0x18
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $a0, 0x0($s0)
/* 018C */ lw     $gp, 0x28($sp)
/* 0190 */ lui    $at, 0x42B4
/* 0194 */ bnel   $a0, $zero, .L1F8
/* 0198 */ mtc1   $at, $f8
/* 019C */ lui    $at, 0x42B4
/* 01A0 */ mtc1   $at, $f6
/* 01A4 */ nop
/* 01A8 */ c.lt.s $f0, $f6
/* 01AC */ nop
/* 01B0 */ bc1fl  .L230
/* 01B4 */ lw     $t8, 0x58($sp)
/* 01B8 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 01BC */ sw     $zero, 0x10($sp)
/* 01C0 */ sw     $zero, 0x14($sp)
/* 01C4 */ lw     $t4, 0x0($t4)
/* 01C8 */ sw     $zero, 0x18($sp)
/* 01CC */ lw     $a0, 0x68($sp)
/* 01D0 */ lw     $t5, 0x0($t4)
/* 01D4 */ addiu  $a1, $zero, 0x1D3
/* 01D8 */ addiu  $a2, $zero, 0x7F
/* 01DC */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 01E0 */ or     $a3, $s0, $zero
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ b      .L22C
/* 01F0 */ lw     $gp, 0x28($sp)
/* 01F4 */ mtc1   $at, $f8
.L1F8:
/* 01F8 */ nop
/* 01FC */ c.le.s $f8, $f0
/* 0200 */ nop
/* 0204 */ bc1fl  .L230
/* 0208 */ lw     $t8, 0x58($sp)
/* 020C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0210 */ lw     $t7, 0x0($t7)
/* 0214 */ lw     $t6, 0x0($t7)
/* 0218 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x28($sp)
/* 0228 */ sw     $zero, 0x0($s0)
.L22C:
/* 022C */ lw     $t8, 0x58($sp)
.L230:
/* 0230 */ addiu  $at, $zero, 0x1
/* 0234 */ lb     $t0, 0x19($t8)
/* 0238 */ bnel   $t0, $at, .L2F4
/* 023C */ lw     $ra, 0x2C($sp)
/* 0240 */ lh     $v0, 0x1C($t8)
/* 0244 */ lui    $at, 0x4220
/* 0248 */ bnel   $v0, $zero, .L260
/* 024C */ mtc1   $v0, $f16
/* 0250 */ mtc1   $at, $f10
/* 0254 */ b      .L26C
/* 0258 */ swc1   $f10, 0x60($sp)
/* 025C */ mtc1   $v0, $f16
.L260:
/* 0260 */ nop
/* 0264 */ cvt.s.w $f18, $f16
/* 0268 */ swc1   $f18, 0x60($sp)
.L26C:
/* 026C */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0270 */ addiu  $a0, $zero, 0x38
/* 0274 */ lw     $a1, 0x68($sp)
/* 0278 */ jalr   $t9
/* 027C */ addiu  $a2, $sp, 0x60
/* 0280 */ beqz   $v0, .L2C0
/* 0284 */ lw     $gp, 0x28($sp)
/* 0288 */ lbu    $v0, 0x4($s0)
/* 028C */ andi   $t1, $v0, 0x1
/* 0290 */ bnel   $t1, $zero, .L2F4
/* 0294 */ lw     $ra, 0x2C($sp)
/* 0298 */ lw     $v1, GOT_data($gp)
/* 029C */ ori    $t3, $v0, 0x1
/* 02A0 */ addiu  $t4, $zero, 0x1
/* 02A4 */ addiu  $v1, $v1, %lo(data_0)
/* 02A8 */ lbu    $t2, 0x0($v1)
/* 02AC */ bnel   $t2, $zero, .L2F4
/* 02B0 */ lw     $ra, 0x2C($sp)
/* 02B4 */ sb     $t3, 0x4($s0)
/* 02B8 */ b      .L2F0
/* 02BC */ sb     $t4, 0x0($v1)
.L2C0:
/* 02C0 */ lbu    $v0, 0x4($s0)
/* 02C4 */ andi   $t5, $v0, 0x1
/* 02C8 */ beql   $t5, $zero, .L2F4
/* 02CC */ lw     $ra, 0x2C($sp)
/* 02D0 */ lw     $v1, GOT_data($gp)
/* 02D4 */ andi   $t6, $v0, 0xFFFE
/* 02D8 */ addiu  $v1, $v1, %lo(data_0)
/* 02DC */ lbu    $t7, 0x0($v1)
/* 02E0 */ beql   $t7, $zero, .L2F4
/* 02E4 */ lw     $ra, 0x2C($sp)
/* 02E8 */ sb     $t6, 0x4($s0)
/* 02EC */ sb     $zero, 0x0($v1)
.L2F0:
/* 02F0 */ lw     $ra, 0x2C($sp)
.L2F4:
/* 02F4 */ lw     $s0, 0x24($sp)
/* 02F8 */ addiu  $sp, $sp, 0x68
/* 02FC */ jr     $ra
/* 0300 */ nop

# export 2
glabel WallTorch_update
/* 0304 */ sw     $a0, 0x0($sp)
/* 0308 */ jr     $ra
/* 030C */ nop

# export 3
glabel WallTorch_print
/* 0310 */ lui    $gp, 0x0
/* 0314 */ ori    $gp, $gp, 0x0
/* 0318 */ nop
/* 031C */ addiu  $sp, $sp, -0x28
/* 0320 */ sw     $ra, 0x24($sp)
/* 0324 */ sw     $gp, 0x20($sp)
/* 0328 */ lb     $t6, 0x3F($sp)
/* 032C */ lw     $t7, 0x38($sp)
/* 0330 */ lui    $at, 0x3F80
/* 0334 */ beql   $t6, $zero, .L358
/* 0338 */ lw     $ra, 0x24($sp)
/* 033C */ lw     $t9, GOT_objDrawModel($gp)
/* 0340 */ mtc1   $at, $f18
/* 0344 */ sw     $t7, 0x10($sp)
/* 0348 */ jalr   $t9
/* 034C */ swc1   $f18, 0x14($sp)
/* 0350 */ lw     $gp, 0x20($sp)
/* 0354 */ lw     $ra, 0x24($sp)
.L358:
/* 0358 */ addiu  $sp, $sp, 0x28
/* 035C */ jr     $ra
/* 0360 */ nop

# export 4
glabel WallTorch_free
/* 0364 */ lui    $gp, 0x0
/* 0368 */ ori    $gp, $gp, 0x0
/* 036C */ nop
/* 0370 */ addiu  $sp, $sp, -0x28
/* 0374 */ sw     $ra, 0x1C($sp)
/* 0378 */ sw     $gp, 0x18($sp)
/* 037C */ sw     $a1, 0x2C($sp)
/* 0380 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0384 */ lw     $v0, 0xB8($a0)
/* 0388 */ sw     $a0, 0x28($sp)
/* 038C */ lw     $t6, 0x0($t6)
/* 0390 */ sw     $v0, 0x24($sp)
/* 0394 */ lw     $t7, 0x0($t6)
/* 0398 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ lw     $v0, 0x24($sp)
/* 03A8 */ lw     $gp, 0x18($sp)
/* 03AC */ lbu    $t8, 0x4($v0)
/* 03B0 */ andi   $t0, $t8, 0x1
/* 03B4 */ beql   $t0, $zero, .L3D8
/* 03B8 */ lw     $a0, 0x0($v0)
/* 03BC */ lw     $v1, GOT_data($gp)
/* 03C0 */ addiu  $v1, $v1, %lo(data_0)
/* 03C4 */ lbu    $t1, 0x0($v1)
/* 03C8 */ beql   $t1, $zero, .L3D8
/* 03CC */ lw     $a0, 0x0($v0)
/* 03D0 */ sb     $zero, 0x0($v1)
/* 03D4 */ lw     $a0, 0x0($v0)
.L3D8:
/* 03D8 */ beqz   $a0, .L408
/* 03DC */ nop
/* 03E0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 03E4 */ sw     $v0, 0x24($sp)
/* 03E8 */ lw     $t2, 0x0($t2)
/* 03EC */ lw     $t3, 0x0($t2)
/* 03F0 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $v0, 0x24($sp)
/* 0400 */ lw     $gp, 0x18($sp)
/* 0404 */ sw     $zero, 0x0($v0)
.L408:
/* 0408 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 040C */ lw     $a0, 0x28($sp)
/* 0410 */ addiu  $a1, $zero, 0x37
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lw     $gp, 0x18($sp)
/* 0420 */ lw     $ra, 0x1C($sp)
/* 0424 */ addiu  $sp, $sp, 0x28
/* 0428 */ jr     $ra
/* 042C */ nop

# export 5
glabel WallTorch_getModelFlags
/* 0430 */ sw     $a0, 0x0($sp)
/* 0434 */ addiu  $v0, $zero, 0x1
/* 0438 */ jr     $ra
/* 043C */ nop

# export 6
glabel WallTorch_getStateSize
/* 0440 */ sw     $a0, 0x0($sp)
/* 0444 */ sw     $a1, 0x4($sp)
/* 0448 */ addiu  $v0, $zero, 0x8
/* 044C */ jr     $ra
/* 0450 */ nop
/* 0454 */ nop
/* 0458 */ nop
/* 045C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
