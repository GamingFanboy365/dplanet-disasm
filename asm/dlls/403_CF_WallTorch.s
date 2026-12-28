# DLL 403 (id 0x80C2): CF_WallTorch (objects: CF_WallTorch)
# text 0x490, rodata 0x10, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CF_WallTorch_ctor
dll_dtor   CF_WallTorch_dtor
dll_export CF_WallTorch_setup  # 0
dll_export CF_WallTorch_control  # 1
dll_export CF_WallTorch_update  # 2
dll_export CF_WallTorch_print  # 3
dll_export CF_WallTorch_free  # 4
dll_export CF_WallTorch_getModelFlags  # 5
dll_export CF_WallTorch_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import dllFree, 0x14
got_import objAddObjectType, 0x18
got_import objGetPlayer, 0x1C
got_import vec3fDistance, 0x20
got_import gDLL_amsfx, 0x24
got_import objDrawModel, 0x28
got_import objFreeObjectType, 0x2C
got_import objGetGroup, 0x30
got_import objFreeObject, 0x34
got_import gDLL_modgfx, 0x38
got_import gDLL_expgfx, 0x3C
dll_gp_relocs
    .word CF_WallTorch_setup
    .word CF_WallTorch_control
    .word CF_WallTorch_print
    .word CF_WallTorch_free
dll_data_relocs
dll_got_end

dll_text

glabel CF_WallTorch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CF_WallTorch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CF_WallTorch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x50
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $a2, 0x58($sp)
/* 003C */ lb     $t7, 0x18($a1)
/* 0040 */ lw     $v1, 0xB8($s0)
/* 0044 */ sll    $t8, $t7, 10
/* 0048 */ sh     $t8, 0x0($s0)
/* 004C */ lh     $v0, 0x1A($a1)
/* 0050 */ blez   $v0, .L74
/* 0054 */ nop
/* 0058 */ mtc1   $v0, $f4
/* 005C */ lui    $at, 0x3900
/* 0060 */ mtc1   $at, $f8
/* 0064 */ cvt.s.w $f6, $f4
/* 0068 */ mul.s  $f10, $f6, $f8
/* 006C */ b      .L80
/* 0070 */ swc1   $f10, 0x8($s0)
.L74:
/* 0074 */ lw     $at, GOT_ro($gp)
/* 0078 */ lwc1   $f16, %lo(ro_0)($at)
/* 007C */ swc1   $f16, 0x8($s0)
.L80:
/* 0080 */ lw     $t9, GOT_data($gp)
/* 0084 */ lui    $at, 0xC000
/* 0088 */ mtc1   $at, $f18
/* 008C */ lw     $t9, %lo(data_0)($t9)
/* 0090 */ addiu  $t2, $zero, 0x1
/* 0094 */ addiu  $a0, $zero, 0x1011
/* 0098 */ sw     $t9, 0x0($v1)
/* 009C */ lb     $t0, 0x19($a1)
/* 00A0 */ sb     $zero, 0xB($v1)
/* 00A4 */ sb     $zero, 0xE($v1)
/* 00A8 */ sb     $t0, 0xA($v1)
/* 00AC */ lh     $t1, 0x1E($a1)
/* 00B0 */ addiu  $a1, $zero, 0x1
/* 00B4 */ sw     $t1, 0x10($v1)
/* 00B8 */ swc1   $f18, 0x44($sp)
/* 00BC */ sb     $t2, 0xB($v1)
/* 00C0 */ lw     $t9, GOT_dllLoad($gp)
/* 00C4 */ sw     $v1, 0x30($sp)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ addiu  $t3, $zero, -0x1
/* 00D4 */ sw     $v0, 0x4C($sp)
/* 00D8 */ sw     $t3, 0x10($sp)
/* 00DC */ sw     $zero, 0x14($sp)
/* 00E0 */ lw     $t4, 0x0($v0)
/* 00E4 */ lui    $a3, 0x1
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ lw     $t9, 0x4($t4)
/* 00F0 */ ori    $a3, $a3, 0x4
/* 00F4 */ or     $a0, $s0, $zero
/* 00F8 */ or     $a1, $zero, $zero
/* 00FC */ jalr   $t9
/* 0100 */ addiu  $a2, $sp, 0x34
/* 0104 */ lw     $gp, 0x20($sp)
/* 0108 */ lw     $a0, 0x4C($sp)
/* 010C */ lw     $t9, GOT_dllFree($gp)
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $v1, 0x30($sp)
/* 011C */ lw     $gp, 0x20($sp)
/* 0120 */ or     $a0, $s0, $zero
/* 0124 */ sh     $zero, 0x8($v1)
/* 0128 */ lw     $t9, GOT_objAddObjectType($gp)
/* 012C */ addiu  $a1, $zero, 0x2F
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x20($sp)
/* 013C */ lw     $ra, 0x24($sp)
/* 0140 */ lw     $s0, 0x1C($sp)
/* 0144 */ addiu  $sp, $sp, 0x50
/* 0148 */ jr     $ra
/* 014C */ nop

# export 1
glabel CF_WallTorch_control
/* 0150 */ lui    $gp, 0x0
/* 0154 */ ori    $gp, $gp, 0x0
/* 0158 */ nop
/* 015C */ addiu  $sp, $sp, -0x58
/* 0160 */ sw     $s1, 0x2C($sp)
/* 0164 */ or     $s1, $a0, $zero
/* 0168 */ sw     $ra, 0x34($sp)
/* 016C */ sw     $gp, 0x30($sp)
/* 0170 */ sw     $s0, 0x28($sp)
/* 0174 */ lw     $t7, GOT_data($gp)
/* 0178 */ lw     $s0, 0xB8($s1)
/* 017C */ addiu  $t6, $sp, 0x40
/* 0180 */ addiu  $t7, $t7, %lo(data_4)
/* 0184 */ lw     $at, 0x0($t7)
/* 0188 */ lw     $t0, 0x4($t7)
/* 018C */ sw     $at, 0x0($t6)
/* 0190 */ sw     $t0, 0x4($t6)
/* 0194 */ lw     $t0, 0xC($t7)
/* 0198 */ lw     $at, 0x8($t7)
/* 019C */ sw     $t0, 0xC($t6)
/* 01A0 */ sw     $at, 0x8($t6)
/* 01A4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x30($sp)
/* 01B4 */ addiu  $a0, $v0, 0x18
/* 01B8 */ addiu  $a1, $s1, 0x18
/* 01BC */ lw     $t9, GOT_vec3fDistance($gp)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ swc1   $f0, 0x50($sp)
/* 01CC */ lw     $a0, 0x4($s0)
/* 01D0 */ lw     $gp, 0x30($sp)
/* 01D4 */ lui    $at, 0x42B4
/* 01D8 */ bnel   $a0, $zero, .L248
/* 01DC */ mtc1   $at, $f6
/* 01E0 */ lui    $at, 0x42B4
/* 01E4 */ mtc1   $at, $f4
/* 01E8 */ nop
/* 01EC */ c.lt.s $f0, $f4
/* 01F0 */ nop
/* 01F4 */ bc1fl  .L28C
/* 01F8 */ lui    $at, 0x4296
/* 01FC */ lbu    $t1, 0xB($s0)
/* 0200 */ beql   $t1, $zero, .L28C
/* 0204 */ lui    $at, 0x4296
/* 0208 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 020C */ sw     $zero, 0x10($sp)
/* 0210 */ sw     $zero, 0x14($sp)
/* 0214 */ lw     $t2, 0x0($t2)
/* 0218 */ sw     $zero, 0x18($sp)
/* 021C */ or     $a0, $s1, $zero
/* 0220 */ lw     $t3, 0x0($t2)
/* 0224 */ addiu  $a1, $zero, 0x1D3
/* 0228 */ addiu  $a2, $zero, 0x7F
/* 022C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0230 */ addiu  $a3, $s0, 0x4
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ b      .L288
/* 0240 */ lw     $gp, 0x30($sp)
/* 0244 */ mtc1   $at, $f6
.L248:
/* 0248 */ nop
/* 024C */ c.le.s $f6, $f0
/* 0250 */ nop
/* 0254 */ bc1fl  .L28C
/* 0258 */ lui    $at, 0x4296
/* 025C */ lbu    $t4, 0xB($s0)
/* 0260 */ beql   $t4, $zero, .L28C
/* 0264 */ lui    $at, 0x4296
/* 0268 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 026C */ lw     $t5, 0x0($t5)
/* 0270 */ lw     $t8, 0x0($t5)
/* 0274 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x30($sp)
/* 0284 */ sw     $zero, 0x4($s0)
.L288:
/* 0288 */ lui    $at, 0x4296
.L28C:
/* 028C */ mtc1   $at, $f10
/* 0290 */ lwc1   $f8, 0x50($sp)
/* 0294 */ c.lt.s $f8, $f10
/* 0298 */ nop
/* 029C */ bc1fl  .L2E0
/* 02A0 */ lw     $ra, 0x34($sp)
/* 02A4 */ lw     $t6, 0x0($s0)
/* 02A8 */ beql   $t6, $zero, .L2E0
/* 02AC */ lw     $ra, 0x34($sp)
/* 02B0 */ lw     $v0, GOT_data($gp)
/* 02B4 */ lwc1   $f16, 0xC($s1)
/* 02B8 */ addiu  $v0, $v0, %lo(data_0)
/* 02BC */ lw     $t7, 0x0($v0)
/* 02C0 */ swc1   $f16, 0xC($t7)
/* 02C4 */ lw     $t0, 0x0($v0)
/* 02C8 */ lwc1   $f18, 0x10($s1)
/* 02CC */ swc1   $f18, 0x10($t0)
/* 02D0 */ lw     $t1, 0x0($v0)
/* 02D4 */ lwc1   $f4, 0x14($s1)
/* 02D8 */ swc1   $f4, 0x14($t1)
/* 02DC */ lw     $ra, 0x34($sp)
.L2E0:
/* 02E0 */ lw     $s0, 0x28($sp)
/* 02E4 */ lw     $s1, 0x2C($sp)
/* 02E8 */ jr     $ra
/* 02EC */ addiu  $sp, $sp, 0x58

# export 2
glabel CF_WallTorch_update
/* 02F0 */ sw     $a0, 0x0($sp)
/* 02F4 */ jr     $ra
/* 02F8 */ nop

# export 3
glabel CF_WallTorch_print
/* 02FC */ lui    $gp, 0x0
/* 0300 */ ori    $gp, $gp, 0x0
/* 0304 */ nop
/* 0308 */ addiu  $sp, $sp, -0x28
/* 030C */ sw     $ra, 0x24($sp)
/* 0310 */ sw     $gp, 0x20($sp)
/* 0314 */ lb     $t6, 0x3F($sp)
/* 0318 */ lw     $t7, 0x38($sp)
/* 031C */ lui    $at, 0x3F80
/* 0320 */ beql   $t6, $zero, .L344
/* 0324 */ lw     $ra, 0x24($sp)
/* 0328 */ lw     $t9, GOT_objDrawModel($gp)
/* 032C */ mtc1   $at, $f18
/* 0330 */ sw     $t7, 0x10($sp)
/* 0334 */ jalr   $t9
/* 0338 */ swc1   $f18, 0x14($sp)
/* 033C */ lw     $gp, 0x20($sp)
/* 0340 */ lw     $ra, 0x24($sp)
.L344:
/* 0344 */ addiu  $sp, $sp, 0x28
/* 0348 */ jr     $ra
/* 034C */ nop

# export 4
glabel CF_WallTorch_free
/* 0350 */ lui    $gp, 0x0
/* 0354 */ ori    $gp, $gp, 0x0
/* 0358 */ nop
/* 035C */ addiu  $sp, $sp, -0x30
/* 0360 */ sw     $ra, 0x1C($sp)
/* 0364 */ sw     $gp, 0x18($sp)
/* 0368 */ sw     $s0, 0x14($sp)
/* 036C */ sw     $a1, 0x34($sp)
/* 0370 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0374 */ lw     $s0, 0xB8($a0)
/* 0378 */ sw     $a0, 0x30($sp)
/* 037C */ jalr   $t9
/* 0380 */ addiu  $a1, $zero, 0x2F
/* 0384 */ lw     $a0, 0x4($s0)
/* 0388 */ lw     $gp, 0x18($sp)
/* 038C */ beql   $a0, $zero, .L3B8
/* 0390 */ lw     $t8, 0x34($sp)
/* 0394 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0398 */ lw     $t6, 0x0($t6)
/* 039C */ lw     $t7, 0x0($t6)
/* 03A0 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lw     $gp, 0x18($sp)
/* 03B0 */ sw     $zero, 0x4($s0)
/* 03B4 */ lw     $t8, 0x34($sp)
.L3B8:
/* 03B8 */ bnez   $t8, .L410
/* 03BC */ nop
/* 03C0 */ lw     $t0, 0x0($s0)
/* 03C4 */ beqz   $t0, .L410
/* 03C8 */ nop
/* 03CC */ lw     $t9, GOT_objGetGroup($gp)
/* 03D0 */ addiu  $a0, $zero, 0x2F
/* 03D4 */ addiu  $a1, $sp, 0x28
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lw     $t1, 0x28($sp)
/* 03E4 */ lw     $gp, 0x18($sp)
/* 03E8 */ bnel   $t1, $zero, .L410
/* 03EC */ sw     $zero, 0x0($s0)
/* 03F0 */ lw     $t9, GOT_objFreeObject($gp)
/* 03F4 */ lw     $a0, 0x0($s0)
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lw     $gp, 0x18($sp)
/* 0404 */ lw     $at, GOT_data($gp)
/* 0408 */ sw     $zero, %lo(data_0)($at)
/* 040C */ sw     $zero, 0x0($s0)
.L410:
/* 0410 */ lw     $t2, GOT_gDLL_modgfx($gp)
/* 0414 */ lw     $a0, 0x30($sp)
/* 0418 */ lw     $t2, 0x0($t2)
/* 041C */ lw     $t3, 0x0($t2)
/* 0420 */ lw     $t9, 0x18($t3)  # gDLL_modgfx[5]
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x18($sp)
/* 0430 */ lw     $a0, 0x30($sp)
/* 0434 */ lw     $t4, GOT_gDLL_expgfx($gp)
/* 0438 */ lw     $t4, 0x0($t4)
/* 043C */ lw     $t5, 0x0($t4)
/* 0440 */ lw     $t9, 0x18($t5)  # gDLL_expgfx[5]
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x18($sp)
/* 0450 */ lw     $ra, 0x1C($sp)
/* 0454 */ lw     $s0, 0x14($sp)
/* 0458 */ addiu  $sp, $sp, 0x30
/* 045C */ jr     $ra
/* 0460 */ nop

# export 5
glabel CF_WallTorch_getModelFlags
/* 0464 */ sw     $a0, 0x0($sp)
/* 0468 */ addiu  $v0, $zero, 0x1
/* 046C */ jr     $ra
/* 0470 */ nop

# export 6
glabel CF_WallTorch_getStateSize
/* 0474 */ sw     $a0, 0x0($sp)
/* 0478 */ sw     $a1, 0x4($sp)
/* 047C */ addiu  $v0, $zero, 0x18
/* 0480 */ jr     $ra
/* 0484 */ nop
/* 0488 */ nop
/* 048C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x000003E7
    .word 0x0000008C
    .word 0x0000008D
    .word 0x00000050
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
