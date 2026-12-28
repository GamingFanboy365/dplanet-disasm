# DLL 618 (id 0x8199): WM_TransTop (objects: WM_TransTop)
# text 0x4F0, rodata 0x130, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WM_TransTop_ctor
dll_dtor   WM_TransTop_dtor
dll_export WM_TransTop_setup  # 0
dll_export WM_TransTop_control  # 1
dll_export WM_TransTop_update  # 2
dll_export WM_TransTop_print  # 3
dll_export WM_TransTop_free  # 4
dll_export WM_TransTop_getModelFlags  # 5
dll_export WM_TransTop_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objDrawModel, 0x14
got_import gDLL_expgfx, 0x18
got_import dlSetPrimColour, 0x1C
got_import dlSetGeometryMode, 0x20
got_import dlSetCombine, 0x24
got_import dlSetOtherMode, 0x28
got_import camPushTransform, 0x2C
got_import dlTriangles, 0x30
got_import D_8008C958, 0x34
dll_gp_relocs
    .word WM_TransTop_setup
    .word WM_TransTop_print
    .word WM_TransTop_free
    .word WM_TransTop_drawBeam
dll_data_relocs
dll_got_end

dll_text

glabel WM_TransTop_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WM_TransTop_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WM_TransTop_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a1, 0x2C($sp)
/* 002C */ or     $a1, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t9, GOT_bitTableGet($gp)
/* 0044 */ lw     $v1, 0xB8($a1)
/* 0048 */ addiu  $a0, $zero, 0x899
/* 004C */ jalr   $t9
/* 0050 */ sw     $v1, 0x24($sp)
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ beqz   $v0, .L70
/* 005C */ lw     $v1, 0x24($sp)
/* 0060 */ lui    $at, 0x4348
/* 0064 */ mtc1   $at, $f4
/* 0068 */ b      .L80
/* 006C */ swc1   $f4, 0x0($v1)
.L70:
/* 0070 */ lui    $at, 0x4080
/* 0074 */ mtc1   $at, $f6
/* 0078 */ nop
/* 007C */ swc1   $f6, 0x0($v1)
.L80:
/* 0080 */ lw     $ra, 0x1C($sp)
/* 0084 */ addiu  $sp, $sp, 0x28
/* 0088 */ jr     $ra
/* 008C */ nop

# export 1
glabel WM_TransTop_control
/* 0090 */ sw     $a0, 0x0($sp)
/* 0094 */ jr     $ra
/* 0098 */ nop

# export 2
glabel WM_TransTop_update
/* 009C */ sw     $a0, 0x0($sp)
/* 00A0 */ jr     $ra
/* 00A4 */ nop

# export 3
glabel WM_TransTop_print
/* 00A8 */ lui    $gp, 0x0
/* 00AC */ ori    $gp, $gp, 0x0
/* 00B0 */ nop
/* 00B4 */ addiu  $sp, $sp, -0x30
/* 00B8 */ sw     $ra, 0x24($sp)
/* 00BC */ sw     $gp, 0x20($sp)
/* 00C0 */ sw     $a0, 0x30($sp)
/* 00C4 */ sw     $a1, 0x34($sp)
/* 00C8 */ sw     $a2, 0x38($sp)
/* 00CC */ sw     $a3, 0x3C($sp)
/* 00D0 */ lw     $t6, 0x30($sp)
/* 00D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00D8 */ addiu  $a0, $zero, 0x899
/* 00DC */ lw     $t7, 0xB8($t6)
/* 00E0 */ jalr   $t9
/* 00E4 */ sw     $t7, 0x2C($sp)
/* 00E8 */ beqz   $v0, .L174
/* 00EC */ lw     $gp, 0x20($sp)
/* 00F0 */ lw     $t8, 0x2C($sp)
/* 00F4 */ lui    $at, 0x4348
/* 00F8 */ mtc1   $at, $f6
/* 00FC */ lwc1   $f4, 0x0($t8)
/* 0100 */ c.lt.s $f4, $f6
/* 0104 */ nop
/* 0108 */ bc1fl  .L140
/* 010C */ lb     $t0, 0x47($sp)
/* 0110 */ lw     $t9, 0x40($sp)
/* 0114 */ lw     $a0, 0x30($sp)
/* 0118 */ lw     $a1, 0x34($sp)
/* 011C */ sw     $t9, 0x10($sp)
/* 0120 */ lw     $t9, GOT_text($gp)
/* 0124 */ lw     $a2, 0x38($sp)
/* 0128 */ lw     $a3, 0x3C($sp)
/* 012C */ addiu  $t9, $t9, %lo(WM_TransTop_drawBeam)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x20($sp)
/* 013C */ lb     $t0, 0x47($sp)
.L140:
/* 0140 */ lw     $a0, 0x30($sp)
/* 0144 */ lw     $a1, 0x34($sp)
/* 0148 */ beqz   $t0, .L174
/* 014C */ lw     $a2, 0x38($sp)
/* 0150 */ lw     $t9, GOT_objDrawModel($gp)
/* 0154 */ lui    $at, 0x3F80
/* 0158 */ mtc1   $at, $f8
/* 015C */ lw     $t1, 0x40($sp)
/* 0160 */ lw     $a3, 0x3C($sp)
/* 0164 */ swc1   $f8, 0x14($sp)
/* 0168 */ jalr   $t9
/* 016C */ sw     $t1, 0x10($sp)
/* 0170 */ lw     $gp, 0x20($sp)
.L174:
/* 0174 */ lw     $ra, 0x24($sp)
/* 0178 */ addiu  $sp, $sp, 0x30
/* 017C */ jr     $ra
/* 0180 */ nop

# export 4
glabel WM_TransTop_free
/* 0184 */ lui    $gp, 0x0
/* 0188 */ ori    $gp, $gp, 0x0
/* 018C */ nop
/* 0190 */ addiu  $sp, $sp, -0x20
/* 0194 */ sw     $ra, 0x1C($sp)
/* 0198 */ sw     $gp, 0x18($sp)
/* 019C */ sw     $a1, 0x24($sp)
/* 01A0 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 01A4 */ lw     $t6, 0x0($t6)
/* 01A8 */ lw     $t7, 0x0($t6)
/* 01AC */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x18($sp)
/* 01BC */ lw     $ra, 0x1C($sp)
/* 01C0 */ addiu  $sp, $sp, 0x20
/* 01C4 */ jr     $ra
/* 01C8 */ nop

# export 5
glabel WM_TransTop_getModelFlags
/* 01CC */ sw     $a0, 0x0($sp)
/* 01D0 */ or     $v0, $zero, $zero
/* 01D4 */ jr     $ra
/* 01D8 */ nop

# export 6
glabel WM_TransTop_getStateSize
/* 01DC */ sw     $a0, 0x0($sp)
/* 01E0 */ sw     $a1, 0x4($sp)
/* 01E4 */ addiu  $v0, $zero, 0x4
/* 01E8 */ jr     $ra
/* 01EC */ nop

# draws a cone of light with the height in its state, which keeps growing to 200
glabel WM_TransTop_drawBeam
/* 01F0 */ lui    $gp, 0x0
/* 01F4 */ ori    $gp, $gp, 0x0
/* 01F8 */ nop
/* 01FC */ addiu  $sp, $sp, -0x70
/* 0200 */ sw     $s2, 0x24($sp)
/* 0204 */ or     $s2, $a1, $zero
/* 0208 */ sw     $ra, 0x2C($sp)
/* 020C */ sw     $gp, 0x28($sp)
/* 0210 */ sw     $s1, 0x20($sp)
/* 0214 */ sw     $s0, 0x1C($sp)
/* 0218 */ sw     $a0, 0x70($sp)
/* 021C */ sw     $a2, 0x78($sp)
/* 0220 */ sw     $a3, 0x7C($sp)
/* 0224 */ lw     $t7, 0x7C($sp)
/* 0228 */ lw     $t6, 0x70($sp)
/* 022C */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0230 */ lw     $s0, 0x0($t7)
/* 0234 */ addiu  $t8, $zero, 0x80
/* 0238 */ lw     $s1, 0xB8($t6)
/* 023C */ sw     $t8, 0x10($sp)
/* 0240 */ or     $a0, $s2, $zero
/* 0244 */ addiu  $a1, $zero, 0xFF
/* 0248 */ addiu  $a2, $zero, 0xFF
/* 024C */ addiu  $a3, $zero, 0xFF
/* 0250 */ jalr   $t9
/* 0254 */ sw     $s0, 0x6C($sp)
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ lw     $v0, 0x0($s2)
/* 0260 */ lui    $t1, 0x21
/* 0264 */ ori    $t1, $t1, 0x405
/* 0268 */ lui    $t9, 0xD900
/* 026C */ sw     $t9, 0x0($v0)
/* 0270 */ sw     $t1, 0x4($v0)
/* 0274 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 0278 */ or     $a0, $s2, $zero
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $gp, 0x28($sp)
/* 0288 */ lw     $v0, 0x0($s2)
/* 028C */ lui    $t2, 0xFC12
/* 0290 */ ori    $t2, $t2, 0x1603
/* 0294 */ addiu  $t3, $zero, -0x8
/* 0298 */ sw     $t3, 0x4($v0)
/* 029C */ sw     $t2, 0x0($v0)
/* 02A0 */ lw     $t9, GOT_dlSetCombine($gp)
/* 02A4 */ or     $a0, $s2, $zero
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x28($sp)
/* 02B4 */ lui    $at, 0x41A0
/* 02B8 */ mtc1   $at, $f2
/* 02BC */ lw     $t4, GOT_ro($gp)
/* 02C0 */ lw     $v0, GOT_ro($gp)
/* 02C4 */ lw     $a3, GOT_ro($gp)
/* 02C8 */ addiu  $v1, $t4, %lo(ro_F0)
/* 02CC */ mtc1   $at, $f0
/* 02D0 */ or     $a0, $v1, $zero
/* 02D4 */ addiu  $t0, $zero, 0xFA0
/* 02D8 */ addiu  $a2, $zero, 0x40
/* 02DC */ addiu  $a1, $zero, 0xFF
/* 02E0 */ addiu  $v0, $v0, %lo(ro_C0)
/* 02E4 */ addiu  $a3, $a3, %lo(ro_120)
.L2E8:
/* 02E8 */ sltu   $at, $v0, $v1
/* 02EC */ beql   $at, $zero, .L310
/* 02F0 */ sh     $t0, 0x2($s0)
/* 02F4 */ lwc1   $f4, 0x0($s1)
/* 02F8 */ mul.s  $f6, $f4, $f2
/* 02FC */ trunc.w.s $f8, $f6
/* 0300 */ mfc1   $t6, $f8
/* 0304 */ b      .L310
/* 0308 */ sh     $t6, 0x2($s0)
/* 030C */ sh     $t0, 0x2($s0)
.L310:
/* 0310 */ sltu   $at, $v0, $a0
/* 0314 */ beql   $at, $zero, .L350
/* 0318 */ lwc1   $f10, 0x0($v0)
/* 031C */ lwc1   $f10, 0x0($v0)
/* 0320 */ mul.s  $f16, $f10, $f0
/* 0324 */ trunc.w.s $f18, $f16
/* 0328 */ mfc1   $t8, $f18
/* 032C */ nop
/* 0330 */ sh     $t8, 0x0($s0)
/* 0334 */ lwc1   $f4, 0x8($v0)
/* 0338 */ mul.s  $f6, $f4, $f0
/* 033C */ trunc.w.s $f8, $f6
/* 0340 */ mfc1   $t1, $f8
/* 0344 */ b      .L37C
/* 0348 */ sh     $t1, 0x4($s0)
/* 034C */ lwc1   $f10, 0x0($v0)
.L350:
/* 0350 */ mul.s  $f16, $f10, $f0
/* 0354 */ trunc.w.s $f18, $f16
/* 0358 */ mfc1   $t3, $f18
/* 035C */ nop
/* 0360 */ sh     $t3, 0x0($s0)
/* 0364 */ lwc1   $f4, 0x8($v0)
/* 0368 */ mul.s  $f6, $f4, $f0
/* 036C */ trunc.w.s $f8, $f6
/* 0370 */ mfc1   $t5, $f8
/* 0374 */ nop
/* 0378 */ sh     $t5, 0x4($s0)
.L37C:
/* 037C */ addiu  $v0, $v0, 0xC
/* 0380 */ sb     $a1, 0xC($s0)
/* 0384 */ sb     $zero, 0xD($s0)
/* 0388 */ sb     $zero, 0xE($s0)
/* 038C */ sb     $a2, 0xF($s0)
/* 0390 */ bne    $v0, $a3, .L2E8
/* 0394 */ addiu  $s0, $s0, 0x10
/* 0398 */ lw     $v0, 0x0($s2)
/* 039C */ lui    $t6, 0xEF18
/* 03A0 */ lui    $t7, 0xCB10
/* 03A4 */ ori    $t7, $t7, 0x4B70
/* 03A8 */ ori    $t6, $t6, 0x2C00
/* 03AC */ sw     $t6, 0x0($v0)
/* 03B0 */ sw     $t7, 0x4($v0)
/* 03B4 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 03B8 */ or     $a0, $s2, $zero
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ lw     $v0, 0x70($sp)
/* 03C8 */ lw     $gp, 0x28($sp)
/* 03CC */ mtc1   $zero, $f6
/* 03D0 */ lwc1   $f10, 0xC($v0)
/* 03D4 */ lw     $at, GOT_ro($gp)
/* 03D8 */ lw     $t9, GOT_camPushTransform($gp)
/* 03DC */ swc1   $f10, 0x58($sp)
/* 03E0 */ lwc1   $f16, 0x10($v0)
/* 03E4 */ lwc1   $f4, %lo(ro_120)($at)
/* 03E8 */ or     $a0, $s2, $zero
/* 03EC */ swc1   $f16, 0x5C($sp)
/* 03F0 */ lwc1   $f18, 0x14($v0)
/* 03F4 */ lw     $a1, 0x78($sp)
/* 03F8 */ addiu  $a2, $sp, 0x4C
/* 03FC */ swc1   $f18, 0x60($sp)
/* 0400 */ lh     $t8, 0x0($v0)
/* 0404 */ sh     $zero, 0x4E($sp)
/* 0408 */ sh     $zero, 0x50($sp)
/* 040C */ sw     $zero, 0x14($sp)
/* 0410 */ lui    $a3, 0x3F80
/* 0414 */ swc1   $f6, 0x10($sp)
/* 0418 */ swc1   $f4, 0x54($sp)
/* 041C */ jalr   $t9
/* 0420 */ sh     $t8, 0x4C($sp)
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ lw     $v0, 0x0($s2)
/* 042C */ lui    $t1, 0x100
/* 0430 */ ori    $t1, $t1, 0x8010
/* 0434 */ addiu  $t9, $v0, 0x8
/* 0438 */ sw     $t9, 0x0($s2)
/* 043C */ sw     $t1, 0x0($v0)
/* 0440 */ lw     $t2, 0x6C($sp)
/* 0444 */ lui    $at, 0x8000
/* 0448 */ or     $a0, $s2, $zero
/* 044C */ addu   $t3, $t2, $at
/* 0450 */ sw     $t3, 0x4($v0)
/* 0454 */ lw     $t9, GOT_dlTriangles($gp)
/* 0458 */ lw     $a1, GOT_ro($gp)
/* 045C */ addiu  $a2, $zero, 0xC
/* 0460 */ jalr   $t9
/* 0464 */ addiu  $a1, $a1, %lo(ro_0)
/* 0468 */ lw     $gp, 0x28($sp)
/* 046C */ lwc1   $f18, 0x0($s1)
/* 0470 */ mtc1   $zero, $f2
/* 0474 */ lw     $at, GOT_ro($gp)
/* 0478 */ lwc1   $f8, %lo(ro_124)($at)
/* 047C */ lw     $at, GOT_D_8008C958($gp)
/* 0480 */ lwc1   $f10, 0x0($at)
/* 0484 */ lui    $at, 0x4348
/* 0488 */ mul.s  $f16, $f8, $f10
/* 048C */ add.s  $f4, $f18, $f16
/* 0490 */ swc1   $f4, 0x0($s1)
/* 0494 */ lwc1   $f0, 0x0($s1)
/* 0498 */ c.lt.s $f0, $f2
/* 049C */ nop
/* 04A0 */ bc1fl  .L4B4
/* 04A4 */ mtc1   $at, $f2
/* 04A8 */ b      .L4CC
/* 04AC */ swc1   $f2, 0x0($s1)
/* 04B0 */ mtc1   $at, $f2
.L4B4:
/* 04B4 */ nop
/* 04B8 */ c.le.s $f2, $f0
/* 04BC */ nop
/* 04C0 */ bc1fl  .L4D0
/* 04C4 */ lw     $t4, 0x7C($sp)
/* 04C8 */ swc1   $f2, 0x0($s1)
.L4CC:
/* 04CC */ lw     $t4, 0x7C($sp)
.L4D0:
/* 04D0 */ sw     $s0, 0x0($t4)
/* 04D4 */ lw     $ra, 0x2C($sp)
/* 04D8 */ lw     $s0, 0x1C($sp)
/* 04DC */ lw     $s1, 0x20($sp)
/* 04E0 */ lw     $s2, 0x24($sp)
/* 04E4 */ jr     $ra
/* 04E8 */ addiu  $sp, $sp, 0x70
/* 04EC */ nop

dll_rodata
ro_0:
    .word 0x41020001  # 8.125f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41030201  # 8.18799f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41040605  # 8.25147f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41060705  # 8.37671f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41060203  # 8.37549f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41030706  # 8.18921f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41030107  # 8.18775f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41070105  # 8.43775f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41040100  # 8.25024f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41040501  # 8.25122f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41000204  # 8.00049f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41020604  # 8.12647f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
ro_C0:
    .word 0xC3160000  # -150f
    .word 0x00000000
    .word 0xC3160000  # -150f
    .word 0x43160000  # 150f
    .word 0x00000000
    .word 0xC3160000  # -150f
    .word 0xC3160000  # -150f
    .word 0x00000000
    .word 0x43160000  # 150f
    .word 0x43160000  # 150f
    .word 0x00000000
    .word 0x43160000  # 150f
ro_F0:
    .word 0xC3160000  # -150f
    .word 0x43480000  # 200f
    .word 0xC3160000  # -150f
    .word 0x43160000  # 150f
    .word 0x43480000  # 200f
    .word 0xC3160000  # -150f
    .word 0xC3160000  # -150f
    .word 0x43480000  # 200f
    .word 0x43160000  # 150f
    .word 0x43160000  # 150f
    .word 0x43480000  # 200f
    .word 0x43160000  # 150f
ro_120:
    .word 0x3D4CCCCD  # 0.05f
ro_124:
    .word 0x3E051EB8  # 0.13f
    .word 0x00000000
    .word 0x00000000
