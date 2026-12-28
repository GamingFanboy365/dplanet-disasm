# DLL 687 (id 0x81DE): DBScaleTile (objects: DBScaleTile)
# text 0x490, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DBScaleTile_ctor
dll_dtor   DBScaleTile_dtor
dll_export DBScaleTile_setup  # 0
dll_export DBScaleTile_control  # 1
dll_export DBScaleTile_update  # 2
dll_export DBScaleTile_print  # 3
dll_export DBScaleTile_free  # 4
dll_export DBScaleTile_getModelFlags  # 5
dll_export DBScaleTile_getStateSize  # 6
dll_header_end

dll_got
got_import objDrawModel, 0x10
dll_gp_relocs
    .word DBScaleTile_setup
    .word DBScaleTile_print
dll_data_relocs
dll_got_end

dll_text

glabel DBScaleTile_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBScaleTile_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBScaleTile_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ lui    $at, 0x3F00
/* 002C */ mtc1   $at, $f12
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x40($sp)
/* 003C */ sw     $a2, 0x48($sp)
/* 0040 */ or     $a3, $a1, $zero
/* 0044 */ lbu    $t6, 0x18($a3)
/* 0048 */ lui    $at, 0x4F80
/* 004C */ lw     $a0, 0x40($sp)
/* 0050 */ mtc1   $t6, $f4
/* 0054 */ bgez   $t6, .L68
/* 0058 */ cvt.s.w $f6, $f4
/* 005C */ mtc1   $at, $f8
/* 0060 */ nop
/* 0064 */ add.s  $f6, $f6, $f8
.L68:
/* 0068 */ lbu    $t7, 0x19($a3)
/* 006C */ mul.s  $f0, $f6, $f12
/* 0070 */ lui    $at, 0x4F80
/* 0074 */ mtc1   $t7, $f10
/* 0078 */ bgez   $t7, .L8C
/* 007C */ cvt.s.w $f16, $f10
/* 0080 */ mtc1   $at, $f18
/* 0084 */ nop
/* 0088 */ add.s  $f16, $f16, $f18
.L8C:
/* 008C */ mul.s  $f2, $f16, $f12
/* 0090 */ lw     $t9, GOT_text($gp)
/* 0094 */ addiu  $a1, $sp, 0x2C
/* 0098 */ addiu  $a2, $sp, 0x20
/* 009C */ addiu  $t9, $t9, %lo(DBScaleTile_calcBounds)
/* 00A0 */ swc1   $f0, 0x3C($sp)
/* 00A4 */ jalr   $t9
/* 00A8 */ swc1   $f2, 0x38($sp)
/* 00AC */ lwc1   $f0, 0x3C($sp)
/* 00B0 */ mtc1   $zero, $f12
/* 00B4 */ lw     $gp, 0x18($sp)
/* 00B8 */ lwc1   $f2, 0x38($sp)
/* 00BC */ c.eq.s $f0, $f12
/* 00C0 */ nop
/* 00C4 */ bc1tl  .L110
/* 00C8 */ lw     $t8, 0x48($sp)
/* 00CC */ c.eq.s $f2, $f12
/* 00D0 */ lwc1   $f4, 0x2C($sp)
/* 00D4 */ lwc1   $f6, 0x34($sp)
/* 00D8 */ bc1tl  .L110
/* 00DC */ lw     $t8, 0x48($sp)
/* 00E0 */ div.s  $f8, $f0, $f4
/* 00E4 */ lw     $t9, GOT_text($gp)
/* 00E8 */ lw     $a0, 0x40($sp)
/* 00EC */ lui    $a2, 0x3F80
/* 00F0 */ addiu  $t9, $t9, %lo(DBScaleTile_scaleVertices)
/* 00F4 */ div.s  $f10, $f2, $f6
/* 00F8 */ mfc1   $a1, $f8
/* 00FC */ mfc1   $a3, $f10
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x18($sp)
/* 010C */ lw     $t8, 0x48($sp)
.L110:
/* 0110 */ bnel   $t8, $zero, .L134
/* 0114 */ lw     $ra, 0x1C($sp)
/* 0118 */ lw     $t9, 0x40($sp)
/* 011C */ lui    $at, 0x3F80
/* 0120 */ mtc1   $at, $f16
/* 0124 */ lwc1   $f18, 0x10($t9)
/* 0128 */ sub.s  $f4, $f18, $f16
/* 012C */ swc1   $f4, 0x10($t9)
/* 0130 */ lw     $ra, 0x1C($sp)
.L134:
/* 0134 */ addiu  $sp, $sp, 0x40
/* 0138 */ jr     $ra
/* 013C */ nop

# export 1
glabel DBScaleTile_control
/* 0140 */ sw     $a0, 0x0($sp)
/* 0144 */ jr     $ra
/* 0148 */ nop

# export 2
glabel DBScaleTile_update
/* 014C */ sw     $a0, 0x0($sp)
/* 0150 */ jr     $ra
/* 0154 */ nop

# export 3
glabel DBScaleTile_print
/* 0158 */ lui    $gp, 0x0
/* 015C */ ori    $gp, $gp, 0x0
/* 0160 */ nop
/* 0164 */ addiu  $sp, $sp, -0x28
/* 0168 */ sw     $ra, 0x24($sp)
/* 016C */ sw     $gp, 0x20($sp)
/* 0170 */ lb     $t6, 0x3F($sp)
/* 0174 */ lw     $t7, 0x38($sp)
/* 0178 */ lui    $at, 0x3F80
/* 017C */ beql   $t6, $zero, .L1A0
/* 0180 */ lw     $ra, 0x24($sp)
/* 0184 */ lw     $t9, GOT_objDrawModel($gp)
/* 0188 */ mtc1   $at, $f18
/* 018C */ sw     $t7, 0x10($sp)
/* 0190 */ jalr   $t9
/* 0194 */ swc1   $f18, 0x14($sp)
/* 0198 */ lw     $gp, 0x20($sp)
/* 019C */ lw     $ra, 0x24($sp)
.L1A0:
/* 01A0 */ addiu  $sp, $sp, 0x28
/* 01A4 */ jr     $ra
/* 01A8 */ nop

# export 4
glabel DBScaleTile_free
/* 01AC */ sw     $a0, 0x0($sp)
/* 01B0 */ sw     $a1, 0x4($sp)
/* 01B4 */ jr     $ra
/* 01B8 */ nop

# export 5
glabel DBScaleTile_getModelFlags
/* 01BC */ sw     $a0, 0x0($sp)
/* 01C0 */ or     $v0, $zero, $zero
/* 01C4 */ jr     $ra
/* 01C8 */ nop

# export 6
glabel DBScaleTile_getStateSize
/* 01CC */ sw     $a0, 0x0($sp)
/* 01D0 */ sw     $a1, 0x4($sp)
/* 01D4 */ or     $v0, $zero, $zero
/* 01D8 */ jr     $ra
/* 01DC */ nop

# same code as CFBrickTest_calcBounds: Largest and smallest coordinates of the model's vertices, scaled.
glabel DBScaleTile_calcBounds
/* 01E0 */ addiu  $sp, $sp, -0x8
/* 01E4 */ sw     $s0, 0x4($sp)
/* 01E8 */ lw     $t6, 0x7C($a0)
/* 01EC */ or     $t0, $zero, $zero
/* 01F0 */ or     $t1, $a1, $zero
/* 01F4 */ lw     $v0, 0x0($t6)
/* 01F8 */ or     $t3, $a2, $zero
/* 01FC */ addiu  $t5, $zero, 0x3
/* 0200 */ lw     $v1, 0x0($v0)
/* 0204 */ lw     $t2, 0x4($v1)
/* 0208 */ addiu  $t0, $t0, 0x1
/* 020C */ beq    $t0, $t5, .L24C
/* 0210 */ lh     $t7, 0x0($t2)
.L214:
/* 0214 */ mtc1   $t7, $f18
/* 0218 */ addiu  $t0, $t0, 0x1
/* 021C */ addiu  $t1, $t1, 0x4
/* 0220 */ cvt.s.w $f18, $f18
/* 0224 */ addiu  $t2, $t2, 0x2
/* 0228 */ addiu  $t3, $t3, 0x4
/* 022C */ swc1   $f18, -0x4($t1)
/* 0230 */ lh     $t8, -0x2($t2)
/* 0234 */ mtc1   $t8, $f18
/* 0238 */ nop
/* 023C */ cvt.s.w $f18, $f18
/* 0240 */ swc1   $f18, -0x4($t3)
/* 0244 */ bne    $t0, $t5, .L214
/* 0248 */ lh     $t7, 0x0($t2)
.L24C:
/* 024C */ mtc1   $t7, $f18
/* 0250 */ addiu  $t1, $t1, 0x4
/* 0254 */ addiu  $t2, $t2, 0x2
/* 0258 */ cvt.s.w $f18, $f18
/* 025C */ addiu  $t3, $t3, 0x4
/* 0260 */ swc1   $f18, -0x4($t1)
/* 0264 */ lh     $t8, -0x2($t2)
/* 0268 */ mtc1   $t8, $f18
/* 026C */ nop
/* 0270 */ cvt.s.w $f18, $f18
/* 0274 */ swc1   $f18, -0x4($t3)
/* 0278 */ lh     $t9, 0x62($v1)
/* 027C */ addiu  $t4, $zero, 0x1
/* 0280 */ addiu  $s0, $zero, 0x6
/* 0284 */ slti   $at, $t9, 0x2
/* 0288 */ bnel   $at, $zero, .L324
/* 028C */ or     $t4, $zero, $zero
/* 0290 */ lw     $t6, 0x4($v1)
.L294:
/* 0294 */ sll    $t7, $t4, 4
/* 0298 */ or     $t1, $a1, $zero
/* 029C */ or     $v0, $zero, $zero
/* 02A0 */ or     $t3, $a2, $zero
/* 02A4 */ addu   $t2, $t6, $t7
.L2A8:
/* 02A8 */ lh     $t8, 0x0($t2)
/* 02AC */ lwc1   $f18, 0x0($t1)
/* 02B0 */ addiu  $v0, $v0, 0x2
/* 02B4 */ mtc1   $t8, $f16
/* 02B8 */ nop
/* 02BC */ cvt.s.w $f0, $f16
/* 02C0 */ c.lt.s $f18, $f0
/* 02C4 */ nop
/* 02C8 */ bc1fl  .L2E8
/* 02CC */ lwc1   $f6, 0x0($t3)
/* 02D0 */ swc1   $f0, 0x0($t1)
/* 02D4 */ lh     $t9, 0x0($t2)
/* 02D8 */ mtc1   $t9, $f4
/* 02DC */ nop
/* 02E0 */ cvt.s.w $f0, $f4
/* 02E4 */ lwc1   $f6, 0x0($t3)
.L2E8:
/* 02E8 */ addiu  $t1, $t1, 0x4
/* 02EC */ addiu  $t2, $t2, 0x2
/* 02F0 */ c.lt.s $f0, $f6
/* 02F4 */ nop
/* 02F8 */ bc1f   .L304
/* 02FC */ nop
/* 0300 */ swc1   $f0, 0x0($t3)
.L304:
/* 0304 */ bne    $v0, $s0, .L2A8
/* 0308 */ addiu  $t3, $t3, 0x4
/* 030C */ lh     $v0, 0x62($v1)
/* 0310 */ addiu  $t4, $t4, 0x1
/* 0314 */ slt    $at, $t4, $v0
/* 0318 */ bnel   $at, $zero, .L294
/* 031C */ lw     $t6, 0x4($v1)
/* 0320 */ or     $t4, $zero, $zero
.L324:
/* 0324 */ or     $v0, $a1, $zero
/* 0328 */ or     $v1, $a2, $zero
/* 032C */ lwc1   $f14, 0x0($v0)
/* 0330 */ lwc1   $f16, 0x8($a0)
/* 0334 */ addiu  $t4, $t4, 0x1
/* 0338 */ mul.s  $f18, $f14, $f16
/* 033C */ beql   $t4, $t5, .L37C
/* 0340 */ swc1   $f18, 0x0($v0)
/* 0344 */ swc1   $f18, 0x0($v0)
.L348:
/* 0348 */ lwc1   $f16, 0x0($v1)
/* 034C */ lwc1   $f14, 0x8($a0)
/* 0350 */ addiu  $t4, $t4, 0x1
/* 0354 */ addiu  $v0, $v0, 0x4
/* 0358 */ mul.s  $f14, $f16, $f14
/* 035C */ addiu  $v1, $v1, 0x4
/* 0360 */ swc1   $f14, -0x4($v1)
/* 0364 */ lwc1   $f14, 0x0($v0)
/* 0368 */ lwc1   $f16, 0x8($a0)
/* 036C */ mul.s  $f18, $f14, $f16
/* 0370 */ bnel   $t4, $t5, .L348
/* 0374 */ swc1   $f18, 0x0($v0)
/* 0378 */ swc1   $f18, 0x0($v0)
.L37C:
/* 037C */ lwc1   $f16, 0x0($v1)
/* 0380 */ lwc1   $f14, 0x8($a0)
/* 0384 */ addiu  $v0, $v0, 0x4
/* 0388 */ addiu  $v1, $v1, 0x4
/* 038C */ mul.s  $f14, $f16, $f14
/* 0390 */ swc1   $f14, -0x4($v1)
/* 0394 */ or     $v0, $zero, $zero
/* 0398 */ lw     $s0, 0x4($sp)
/* 039C */ jr     $ra
/* 03A0 */ addiu  $sp, $sp, 0x8

# scales the model's vertices
glabel DBScaleTile_scaleVertices
/* 03A4 */ addiu  $sp, $sp, -0x10
/* 03A8 */ sdc1   $f20, 0x8($sp)
/* 03AC */ mtc1   $a3, $f20
/* 03B0 */ mtc1   $a1, $f12
/* 03B4 */ mtc1   $a2, $f14
/* 03B8 */ nop
/* 03BC */ lw     $t6, 0x7C($a0)
/* 03C0 */ or     $a2, $zero, $zero
/* 03C4 */ addiu  $t1, $zero, 0x8
/* 03C8 */ lw     $a3, 0x0($t6)
/* 03CC */ lw     $v1, 0x0($a3)
/* 03D0 */ lh     $t0, 0x62($v1)
.L3D4:
/* 03D4 */ lw     $v0, 0x4($a3)
/* 03D8 */ blez   $t0, .L474
/* 03DC */ or     $a0, $zero, $zero
/* 03E0 */ or     $a1, $v0, $zero
/* 03E4 */ lw     $t7, 0x4($v1)
.L3E8:
/* 03E8 */ sll    $t8, $a0, 4
/* 03EC */ addiu  $a0, $a0, 0x1
/* 03F0 */ addu   $v0, $t7, $t8
/* 03F4 */ lh     $t9, 0x0($v0)
/* 03F8 */ addiu  $a1, $a1, 0x10
/* 03FC */ mtc1   $t9, $f4
/* 0400 */ nop
/* 0404 */ cvt.s.w $f6, $f4
/* 0408 */ mul.s  $f8, $f6, $f12
/* 040C */ trunc.w.s $f10, $f8
/* 0410 */ mfc1   $t3, $f10
/* 0414 */ nop
/* 0418 */ sh     $t3, -0x10($a1)
/* 041C */ lh     $t4, 0x2($v0)
/* 0420 */ mtc1   $t4, $f16
/* 0424 */ nop
/* 0428 */ cvt.s.w $f18, $f16
/* 042C */ mul.s  $f4, $f18, $f14
/* 0430 */ trunc.w.s $f6, $f4
/* 0434 */ mfc1   $t6, $f6
/* 0438 */ nop
/* 043C */ sh     $t6, -0xE($a1)
/* 0440 */ lh     $t7, 0x4($v0)
/* 0444 */ mtc1   $t7, $f8
/* 0448 */ nop
/* 044C */ cvt.s.w $f10, $f8
/* 0450 */ mul.s  $f16, $f10, $f20
/* 0454 */ trunc.w.s $f18, $f16
/* 0458 */ mfc1   $t9, $f18
/* 045C */ nop
/* 0460 */ sh     $t9, -0xC($a1)
/* 0464 */ lh     $t0, 0x62($v1)
/* 0468 */ slt    $at, $a0, $t0
/* 046C */ bnel   $at, $zero, .L3E8
/* 0470 */ lw     $t7, 0x4($v1)
.L474:
/* 0474 */ addiu  $a2, $a2, 0x4
/* 0478 */ bne    $a2, $t1, .L3D4
/* 047C */ addiu  $a3, $a3, 0x4
/* 0480 */ ldc1   $f20, 0x8($sp)
/* 0484 */ jr     $ra
/* 0488 */ addiu  $sp, $sp, 0x10
/* 048C */ nop
