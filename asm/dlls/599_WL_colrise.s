# DLL 599 (id 0x8186): WL_colrise (objects: WL_colrise)
# text 0x4B0, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WL_colrise_ctor
dll_dtor   WL_colrise_dtor
dll_export WL_colrise_setup  # 0
dll_export WL_colrise_control  # 1
dll_export WL_colrise_update  # 2
dll_export WL_colrise_print  # 3
dll_export WL_colrise_free  # 4
dll_export WL_colrise_getModelFlags  # 5
dll_export WL_colrise_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import bitTableGet, 0x14
got_import D_8008C958, 0x18
got_import gDLL_amsfx, 0x1C
got_import mathRnd, 0x20
got_import objDrawModel, 0x24
got_import dllFree, 0x28
dll_gp_relocs
    .word WL_colrise_setup
    .word WL_colrise_control
    .word WL_colrise_print
    .word WL_colrise_free
dll_data_relocs
dll_got_end

dll_text

glabel WL_colrise_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_colrise_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_colrise_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x28($sp)
/* 0034 */ lw     $t6, GOT_text($gp)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ lw     $t0, GOT_data($gp)
/* 0040 */ addiu  $t6, $t6, %lo(WL_colrise_seqCallback)
/* 0044 */ sw     $t6, 0xBC($a0)
/* 0048 */ lb     $t7, 0x18($a1)
/* 004C */ sll    $t8, $t7, 8
/* 0050 */ sh     $t8, 0x0($a0)
/* 0054 */ lh     $t9, 0x1E($a1)
/* 0058 */ sh     $t9, 0x0($v0)
/* 005C */ lw     $t0, %lo(data_0)($t0)
/* 0060 */ bnel   $t0, $zero, .L8C
/* 0064 */ lw     $ra, 0x1C($sp)
/* 0068 */ lw     $t9, GOT_dllLoad($gp)
/* 006C */ addiu  $a0, $zero, 0x1024
/* 0070 */ addiu  $a1, $zero, 0x1
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lw     $at, GOT_data($gp)
/* 0084 */ sw     $v0, %lo(data_0)($at)
/* 0088 */ lw     $ra, 0x1C($sp)
.L8C:
/* 008C */ addiu  $sp, $sp, 0x20
/* 0090 */ jr     $ra
/* 0094 */ nop

# export 1
glabel WL_colrise_control
/* 0098 */ lui    $gp, 0x0
/* 009C */ ori    $gp, $gp, 0x0
/* 00A0 */ nop
/* 00A4 */ addiu  $sp, $sp, -0x48
/* 00A8 */ sw     $s0, 0x24($sp)
/* 00AC */ or     $s0, $a0, $zero
/* 00B0 */ sw     $ra, 0x2C($sp)
/* 00B4 */ sw     $gp, 0x28($sp)
/* 00B8 */ lw     $t0, 0xB8($s0)
/* 00BC */ lw     $t1, 0x4C($s0)
/* 00C0 */ lb     $t6, 0x8($t0)
/* 00C4 */ addiu  $t7, $t6, -0x1
/* 00C8 */ sb     $t7, 0x8($t0)
/* 00CC */ lb     $t8, 0x8($t0)
/* 00D0 */ bgezl  $t8, .LE0
/* 00D4 */ lw     $a1, 0x58($s0)
/* 00D8 */ sb     $zero, 0x8($t0)
/* 00DC */ lw     $a1, 0x58($s0)
.LE0:
/* 00E0 */ lb     $a2, 0x10F($a1)
/* 00E4 */ blezl  $a2, .L148
/* 00E8 */ lh     $a0, 0x0($t0)
/* 00EC */ blez   $a2, .L144
/* 00F0 */ or     $v1, $zero, $zero
/* 00F4 */ lui    $at, 0x4040
/* 00F8 */ mtc1   $at, $f2
/* 00FC */ or     $a0, $zero, $zero
/* 0100 */ addiu  $a3, $zero, 0x3C
.L104:
/* 0104 */ addu   $t9, $a1, $a0
/* 0108 */ lw     $v0, 0x100($t9)
/* 010C */ lwc1   $f6, 0x10($s0)
/* 0110 */ addiu  $v1, $v1, 0x1
/* 0114 */ lwc1   $f4, 0x10($v0)
/* 0118 */ sub.s  $f0, $f4, $f6
/* 011C */ c.lt.s $f2, $f0
/* 0120 */ nop
/* 0124 */ bc1fl  .L13C
/* 0128 */ slt    $at, $v1, $a2
/* 012C */ sb     $a3, 0x8($t0)
/* 0130 */ lw     $a1, 0x58($s0)
/* 0134 */ lb     $a2, 0x10F($a1)
/* 0138 */ slt    $at, $v1, $a2
.L13C:
/* 013C */ bnez   $at, .L104
/* 0140 */ addiu  $a0, $a0, 0x4
.L144:
/* 0144 */ lh     $a0, 0x0($t0)
.L148:
/* 0148 */ addiu  $at, $zero, -0x1
/* 014C */ or     $v1, $zero, $zero
/* 0150 */ beql   $a0, $at, .L184
/* 0154 */ lb     $t2, 0x8($t0)
/* 0158 */ lw     $t9, GOT_bitTableGet($gp)
/* 015C */ sb     $zero, 0x37($sp)
/* 0160 */ sw     $t0, 0x38($sp)
/* 0164 */ jalr   $t9
/* 0168 */ sw     $t1, 0x3C($sp)
/* 016C */ lw     $gp, 0x28($sp)
/* 0170 */ lb     $v1, 0x37($sp)
/* 0174 */ lw     $t0, 0x38($sp)
/* 0178 */ beqz   $v0, .L234
/* 017C */ lw     $t1, 0x3C($sp)
/* 0180 */ lb     $t2, 0x8($t0)
.L184:
/* 0184 */ lui    $at, 0x42C8
/* 0188 */ beql   $t2, $zero, .L238
/* 018C */ lui    $at, 0x3E00
/* 0190 */ lwc1   $f8, 0xC($t1)
/* 0194 */ mtc1   $at, $f10
/* 0198 */ lui    $at, 0x41A0
/* 019C */ mtc1   $at, $f18
/* 01A0 */ add.s  $f16, $f8, $f10
/* 01A4 */ lwc1   $f2, 0x10($s0)
/* 01A8 */ lui    $at, 0x3E80
/* 01AC */ add.s  $f0, $f16, $f18
/* 01B0 */ c.lt.s $f0, $f2
/* 01B4 */ nop
/* 01B8 */ bc1fl  .L1FC
/* 01BC */ mtc1   $at, $f18
/* 01C0 */ lui    $at, 0x3F00
/* 01C4 */ mtc1   $at, $f4
/* 01C8 */ lw     $at, GOT_D_8008C958($gp)
/* 01CC */ lwc1   $f6, 0x0($at)
/* 01D0 */ mul.s  $f8, $f4, $f6
/* 01D4 */ sub.s  $f10, $f2, $f8
/* 01D8 */ swc1   $f10, 0x10($s0)
/* 01DC */ lwc1   $f16, 0x10($s0)
/* 01E0 */ c.lt.s $f0, $f16
/* 01E4 */ nop
/* 01E8 */ bc1f   .L278
/* 01EC */ nop
/* 01F0 */ b      .L278
/* 01F4 */ swc1   $f0, 0x10($s0)
/* 01F8 */ mtc1   $at, $f18
.L1FC:
/* 01FC */ lw     $at, GOT_D_8008C958($gp)
/* 0200 */ lwc1   $f4, 0x0($at)
/* 0204 */ mul.s  $f6, $f18, $f4
/* 0208 */ add.s  $f8, $f2, $f6
/* 020C */ swc1   $f8, 0x10($s0)
/* 0210 */ lwc1   $f10, 0x10($s0)
/* 0214 */ c.lt.s $f0, $f10
/* 0218 */ nop
/* 021C */ bc1f   .L22C
/* 0220 */ nop
/* 0224 */ b      .L278
/* 0228 */ swc1   $f0, 0x10($s0)
.L22C:
/* 022C */ b      .L278
/* 0230 */ addiu  $v1, $zero, 0x1
.L234:
/* 0234 */ lui    $at, 0x3E00
.L238:
/* 0238 */ mtc1   $at, $f16
/* 023C */ lw     $at, GOT_D_8008C958($gp)
/* 0240 */ lwc1   $f6, 0x10($s0)
/* 0244 */ lwc1   $f18, 0x0($at)
/* 0248 */ mul.s  $f4, $f16, $f18
/* 024C */ sub.s  $f8, $f6, $f4
/* 0250 */ swc1   $f8, 0x10($s0)
/* 0254 */ lwc1   $f10, 0x10($s0)
/* 0258 */ lwc1   $f0, 0xC($t1)
/* 025C */ c.lt.s $f10, $f0
/* 0260 */ nop
/* 0264 */ bc1fl  .L278
/* 0268 */ addiu  $v1, $zero, 0x1
/* 026C */ b      .L278
/* 0270 */ swc1   $f0, 0x10($s0)
/* 0274 */ addiu  $v1, $zero, 0x1
.L278:
/* 0278 */ beqz   $v1, .L2C8
/* 027C */ nop
/* 0280 */ lw     $t3, 0x4($t0)
/* 0284 */ bnel   $t3, $zero, .L374
/* 0288 */ lw     $ra, 0x2C($sp)
/* 028C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0290 */ sw     $zero, 0x10($sp)
/* 0294 */ sw     $zero, 0x14($sp)
/* 0298 */ lw     $t4, 0x0($t4)
/* 029C */ sw     $zero, 0x18($sp)
/* 02A0 */ or     $a0, $s0, $zero
/* 02A4 */ lw     $t5, 0x0($t4)
/* 02A8 */ addiu  $a1, $zero, 0x1E1
/* 02AC */ addiu  $a2, $zero, 0x7F
/* 02B0 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 02B4 */ addiu  $a3, $t0, 0x4
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ b      .L370
/* 02C4 */ lw     $gp, 0x28($sp)
.L2C8:
/* 02C8 */ lw     $t9, GOT_mathRnd($gp)
/* 02CC */ or     $a0, $zero, $zero
/* 02D0 */ addiu  $a1, $zero, 0x28
/* 02D4 */ jalr   $t9
/* 02D8 */ sw     $t0, 0x38($sp)
/* 02DC */ lw     $gp, 0x28($sp)
/* 02E0 */ bnez   $v0, .L33C
/* 02E4 */ lw     $t0, 0x38($sp)
/* 02E8 */ lw     $t9, GOT_mathRnd($gp)
/* 02EC */ or     $a0, $zero, $zero
/* 02F0 */ addiu  $a1, $zero, 0x5
/* 02F4 */ jalr   $t9
/* 02F8 */ sw     $t0, 0x38($sp)
/* 02FC */ lw     $gp, 0x28($sp)
/* 0300 */ addiu  $t6, $zero, -0x1
/* 0304 */ sw     $t6, 0x10($sp)
/* 0308 */ lw     $t7, GOT_data($gp)
/* 030C */ sw     $zero, 0x14($sp)
/* 0310 */ or     $a0, $s0, $zero
/* 0314 */ lw     $t7, %lo(data_0)($t7)
/* 0318 */ or     $a1, $v0, $zero
/* 031C */ or     $a2, $zero, $zero
/* 0320 */ lw     $t8, 0x0($t7)
/* 0324 */ addiu  $a3, $zero, 0x1
/* 0328 */ lw     $t9, 0x4($t8)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x28($sp)
/* 0338 */ lw     $t0, 0x38($sp)
.L33C:
/* 033C */ lw     $a0, 0x4($t0)
/* 0340 */ beql   $a0, $zero, .L374
/* 0344 */ lw     $ra, 0x2C($sp)
/* 0348 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 034C */ sw     $t0, 0x38($sp)
/* 0350 */ lw     $t2, 0x0($t2)
/* 0354 */ lw     $t3, 0x0($t2)
/* 0358 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $t0, 0x38($sp)
/* 0368 */ lw     $gp, 0x28($sp)
/* 036C */ sw     $zero, 0x4($t0)
.L370:
/* 0370 */ lw     $ra, 0x2C($sp)
.L374:
/* 0374 */ lw     $s0, 0x24($sp)
/* 0378 */ addiu  $sp, $sp, 0x48
/* 037C */ jr     $ra
/* 0380 */ nop

# export 2
glabel WL_colrise_update
/* 0384 */ sw     $a0, 0x0($sp)
/* 0388 */ jr     $ra
/* 038C */ nop

# export 3
glabel WL_colrise_print
/* 0390 */ lui    $gp, 0x0
/* 0394 */ ori    $gp, $gp, 0x0
/* 0398 */ nop
/* 039C */ addiu  $sp, $sp, -0x28
/* 03A0 */ sw     $ra, 0x24($sp)
/* 03A4 */ sw     $gp, 0x20($sp)
/* 03A8 */ lb     $t6, 0x3F($sp)
/* 03AC */ lw     $t7, 0x38($sp)
/* 03B0 */ lui    $at, 0x3F80
/* 03B4 */ beql   $t6, $zero, .L3D8
/* 03B8 */ lw     $ra, 0x24($sp)
/* 03BC */ lw     $t9, GOT_objDrawModel($gp)
/* 03C0 */ mtc1   $at, $f18
/* 03C4 */ sw     $t7, 0x10($sp)
/* 03C8 */ jalr   $t9
/* 03CC */ swc1   $f18, 0x14($sp)
/* 03D0 */ lw     $gp, 0x20($sp)
/* 03D4 */ lw     $ra, 0x24($sp)
.L3D8:
/* 03D8 */ addiu  $sp, $sp, 0x28
/* 03DC */ jr     $ra
/* 03E0 */ nop

# export 4
glabel WL_colrise_free
/* 03E4 */ lui    $gp, 0x0
/* 03E8 */ ori    $gp, $gp, 0x0
/* 03EC */ nop
/* 03F0 */ addiu  $sp, $sp, -0x28
/* 03F4 */ sw     $ra, 0x1C($sp)
/* 03F8 */ sw     $gp, 0x18($sp)
/* 03FC */ sw     $a1, 0x2C($sp)
/* 0400 */ lw     $a1, GOT_data($gp)
/* 0404 */ lw     $v0, 0xB8($a0)
/* 0408 */ lw     $a1, %lo(data_0)($a1)
/* 040C */ beql   $a1, $zero, .L434
/* 0410 */ lw     $a0, 0x4($v0)
/* 0414 */ lw     $t9, GOT_dllFree($gp)
/* 0418 */ or     $a0, $a1, $zero
/* 041C */ sw     $v0, 0x24($sp)
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $gp, 0x18($sp)
/* 042C */ lw     $v0, 0x24($sp)
/* 0430 */ lw     $a0, 0x4($v0)
.L434:
/* 0434 */ beql   $a0, $zero, .L45C
/* 0438 */ lw     $ra, 0x1C($sp)
/* 043C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0440 */ lw     $t6, 0x0($t6)
/* 0444 */ lw     $t7, 0x0($t6)
/* 0448 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x18($sp)
/* 0458 */ lw     $ra, 0x1C($sp)
.L45C:
/* 045C */ addiu  $sp, $sp, 0x28
/* 0460 */ jr     $ra
/* 0464 */ nop

# export 5
glabel WL_colrise_getModelFlags
/* 0468 */ sw     $a0, 0x0($sp)
/* 046C */ or     $v0, $zero, $zero
/* 0470 */ jr     $ra
/* 0474 */ nop

# export 6
glabel WL_colrise_getStateSize
/* 0478 */ sw     $a0, 0x0($sp)
/* 047C */ sw     $a1, 0x4($sp)
/* 0480 */ addiu  $v0, $zero, 0xC
/* 0484 */ jr     $ra
/* 0488 */ nop

# sequence callback; only sets the flags
glabel WL_colrise_seqCallback
/* 048C */ sw     $a0, 0x0($sp)
/* 0490 */ sw     $a1, 0x4($sp)
/* 0494 */ sw     $a3, 0xC($sp)
/* 0498 */ addiu  $t6, $zero, -0x1
/* 049C */ sh     $t6, 0x7A($a2)
/* 04A0 */ sb     $zero, 0x62($a2)
/* 04A4 */ or     $v0, $zero, $zero
/* 04A8 */ jr     $ra
/* 04AC */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
