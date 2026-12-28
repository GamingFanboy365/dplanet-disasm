# DLL 398 (id 0x80BD): CFMagicWall (objects: CFMagicWall)
# text 0x490, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFMagicWall_ctor
dll_dtor   CFMagicWall_dtor
dll_export CFMagicWall_setup  # 0
dll_export CFMagicWall_control  # 1
dll_export CFMagicWall_update  # 2
dll_export CFMagicWall_print  # 3
dll_export CFMagicWall_free  # 4
dll_export CFMagicWall_getModelFlags  # 5
dll_export CFMagicWall_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objGetPlayer, 0x14
got_import vec3fDistance, 0x18
got_import objGetSidekick, 0x1C
got_import camDistanceToActive, 0x20
got_import objDrawModel, 0x24
got_import objFreeObjectType, 0x28
got_import trackFindBlock, 0x2C
got_import trackGetBlockByIndex, 0x30
dll_gp_relocs
    .word CFMagicWall_setup
    .word CFMagicWall_control
    .word CFMagicWall_print
    .word CFMagicWall_free
    .word CFMagicWall_setBlockAlpha
dll_data_relocs
dll_got_end

dll_text

glabel CFMagicWall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFMagicWall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFMagicWall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t9, GOT_objAddObjectType($gp)
/* 003C */ addiu  $a1, $zero, 0x20
/* 0040 */ jalr   $t9
/* 0044 */ nop
/* 0048 */ lw     $gp, 0x18($sp)
/* 004C */ lw     $ra, 0x1C($sp)
/* 0050 */ addiu  $sp, $sp, 0x20
/* 0054 */ jr     $ra
/* 0058 */ nop

# export 1
glabel CFMagicWall_control
/* 005C */ lui    $gp, 0x0
/* 0060 */ ori    $gp, $gp, 0x0
/* 0064 */ nop
/* 0068 */ addiu  $sp, $sp, -0x48
/* 006C */ sw     $s0, 0x14($sp)
/* 0070 */ or     $s0, $a0, $zero
/* 0074 */ sw     $ra, 0x1C($sp)
/* 0078 */ sw     $gp, 0x18($sp)
/* 007C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0080 */ lw     $t6, 0x4C($s0)
/* 0084 */ jalr   $t9
/* 0088 */ sw     $t6, 0x44($sp)
/* 008C */ lw     $t7, 0x44($sp)
/* 0090 */ sw     $v0, 0x40($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ lbu    $t8, 0x1A($t7)
/* 009C */ lui    $at, 0x4F80
/* 00A0 */ addiu  $a0, $s0, 0x18
/* 00A4 */ mtc1   $t8, $f4
/* 00A8 */ bgez   $t8, .LBC
/* 00AC */ cvt.s.w $f6, $f4
/* 00B0 */ mtc1   $at, $f8
/* 00B4 */ nop
/* 00B8 */ add.s  $f6, $f6, $f8
.LBC:
/* 00BC */ lw     $t9, GOT_vec3fDistance($gp)
/* 00C0 */ swc1   $f6, 0x34($sp)
/* 00C4 */ addiu  $a1, $v0, 0x18
/* 00C8 */ jalr   $t9
/* 00CC */ sw     $a0, 0x20($sp)
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ swc1   $f0, 0x28($sp)
/* 00D8 */ lw     $t9, GOT_objGetSidekick($gp)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ lw     $a0, 0x20($sp)
/* 00EC */ addiu  $a1, $v0, 0x18
/* 00F0 */ lw     $t9, GOT_vec3fDistance($gp)
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ lwc1   $f10, 0x28($sp)
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ c.lt.s $f10, $f0
/* 0108 */ nop
/* 010C */ bc1f   .L134
/* 0110 */ nop
/* 0114 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0118 */ lw     $a1, 0x40($sp)
/* 011C */ lw     $a0, 0x20($sp)
/* 0120 */ jalr   $t9
/* 0124 */ addiu  $a1, $a1, 0x18
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ b      .L160
/* 0130 */ mov.s  $f2, $f0
.L134:
/* 0134 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x18($sp)
/* 0144 */ lw     $a0, 0x20($sp)
/* 0148 */ addiu  $a1, $v0, 0x18
/* 014C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x18($sp)
/* 015C */ mov.s  $f2, $f0
.L160:
/* 0160 */ lw     $t9, GOT_camDistanceToActive($gp)
/* 0164 */ lwc1   $f12, 0xC($s0)
/* 0168 */ lwc1   $f14, 0x10($s0)
/* 016C */ lw     $a2, 0x14($s0)
/* 0170 */ jalr   $t9
/* 0174 */ swc1   $f2, 0x38($sp)
/* 0178 */ lwc1   $f2, 0x38($sp)
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ c.lt.s $f0, $f2
/* 0184 */ nop
/* 0188 */ bc1fl  .L1B0
/* 018C */ lwc1   $f0, 0x34($sp)
/* 0190 */ lw     $t9, GOT_camDistanceToActive($gp)
/* 0194 */ lwc1   $f12, 0xC($s0)
/* 0198 */ lwc1   $f14, 0x10($s0)
/* 019C */ jalr   $t9
/* 01A0 */ lw     $a2, 0x14($s0)
/* 01A4 */ lw     $gp, 0x18($sp)
/* 01A8 */ mov.s  $f2, $f0
/* 01AC */ lwc1   $f0, 0x34($sp)
.L1B0:
/* 01B0 */ lw     $t0, 0x44($sp)
/* 01B4 */ lw     $t5, 0x44($sp)
/* 01B8 */ c.lt.s $f2, $f0
/* 01BC */ nop
/* 01C0 */ bc1fl  .L284
/* 01C4 */ lbu    $a1, 0x19($t5)
/* 01C8 */ div.s  $f16, $f2, $f0
/* 01CC */ lui    $at, 0x437F
/* 01D0 */ mtc1   $at, $f18
/* 01D4 */ addiu  $v0, $zero, 0x1
/* 01D8 */ lui    $at, 0x4F00
/* 01DC */ addiu  $t3, $zero, 0xFF
/* 01E0 */ mul.s  $f4, $f16, $f18
/* 01E4 */ cfc1   $t9, $31
/* 01E8 */ ctc1   $v0, $31
/* 01EC */ nop
/* 01F0 */ cvt.w.s $f8, $f4
/* 01F4 */ cfc1   $v0, $31
/* 01F8 */ nop
/* 01FC */ andi   $v0, $v0, 0x78
/* 0200 */ beql   $v0, $zero, .L250
/* 0204 */ mfc1   $v0, $f8
/* 0208 */ mtc1   $at, $f8
/* 020C */ addiu  $v0, $zero, 0x1
/* 0210 */ sub.s  $f8, $f4, $f8
/* 0214 */ ctc1   $v0, $31
/* 0218 */ nop
/* 021C */ cvt.w.s $f8, $f8
/* 0220 */ cfc1   $v0, $31
/* 0224 */ nop
/* 0228 */ andi   $v0, $v0, 0x78
/* 022C */ bnez   $v0, .L244
/* 0230 */ nop
/* 0234 */ mfc1   $v0, $f8
/* 0238 */ lui    $at, 0x8000
/* 023C */ b      .L25C
/* 0240 */ or     $v0, $v0, $at
.L244:
/* 0244 */ b      .L25C
/* 0248 */ addiu  $v0, $zero, -0x1
/* 024C */ mfc1   $v0, $f8
.L250:
/* 0250 */ nop
/* 0254 */ bltz   $v0, .L244
/* 0258 */ nop
.L25C:
/* 025C */ lbu    $t1, 0x19($t0)
/* 0260 */ ctc1   $t9, $31
/* 0264 */ andi   $a1, $v0, 0xFF
/* 0268 */ bnez   $t1, .L290
/* 026C */ nop
/* 0270 */ subu   $a1, $t3, $v0
/* 0274 */ andi   $t4, $a1, 0xFF
/* 0278 */ b      .L290
/* 027C */ or     $a1, $t4, $zero
/* 0280 */ lbu    $a1, 0x19($t5)
.L284:
/* 0284 */ sll    $t6, $a1, 8
/* 0288 */ subu   $t6, $t6, $a1
/* 028C */ andi   $a1, $t6, 0xFF
.L290:
/* 0290 */ lw     $t9, GOT_text($gp)
/* 0294 */ lw     $t8, 0x44($sp)
/* 0298 */ or     $a0, $s0, $zero
/* 029C */ addiu  $t9, $t9, %lo(CFMagicWall_setBlockAlpha)
/* 02A0 */ jalr   $t9
/* 02A4 */ lbu    $a2, 0x18($t8)
/* 02A8 */ lw     $gp, 0x18($sp)
/* 02AC */ lw     $ra, 0x1C($sp)
/* 02B0 */ lw     $s0, 0x14($sp)
/* 02B4 */ addiu  $sp, $sp, 0x48
/* 02B8 */ jr     $ra
/* 02BC */ nop

# export 2
glabel CFMagicWall_update
/* 02C0 */ sw     $a0, 0x0($sp)
/* 02C4 */ jr     $ra
/* 02C8 */ nop

# export 3
glabel CFMagicWall_print
/* 02CC */ lui    $gp, 0x0
/* 02D0 */ ori    $gp, $gp, 0x0
/* 02D4 */ nop
/* 02D8 */ addiu  $sp, $sp, -0x28
/* 02DC */ sw     $ra, 0x24($sp)
/* 02E0 */ sw     $gp, 0x20($sp)
/* 02E4 */ lb     $t6, 0x3F($sp)
/* 02E8 */ lw     $t7, 0x38($sp)
/* 02EC */ lui    $at, 0x3F80
/* 02F0 */ beql   $t6, $zero, .L314
/* 02F4 */ lw     $ra, 0x24($sp)
/* 02F8 */ lw     $t9, GOT_objDrawModel($gp)
/* 02FC */ mtc1   $at, $f18
/* 0300 */ sw     $t7, 0x10($sp)
/* 0304 */ jalr   $t9
/* 0308 */ swc1   $f18, 0x14($sp)
/* 030C */ lw     $gp, 0x20($sp)
/* 0310 */ lw     $ra, 0x24($sp)
.L314:
/* 0314 */ addiu  $sp, $sp, 0x28
/* 0318 */ jr     $ra
/* 031C */ nop

# export 4
glabel CFMagicWall_free
/* 0320 */ lui    $gp, 0x0
/* 0324 */ ori    $gp, $gp, 0x0
/* 0328 */ nop
/* 032C */ addiu  $sp, $sp, -0x20
/* 0330 */ sw     $ra, 0x1C($sp)
/* 0334 */ sw     $gp, 0x18($sp)
/* 0338 */ sw     $a1, 0x24($sp)
/* 033C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0340 */ addiu  $a1, $zero, 0x20
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x18($sp)
/* 0350 */ lw     $ra, 0x1C($sp)
/* 0354 */ addiu  $sp, $sp, 0x20
/* 0358 */ jr     $ra
/* 035C */ nop

# export 5
glabel CFMagicWall_getModelFlags
/* 0360 */ sw     $a0, 0x0($sp)
/* 0364 */ or     $v0, $zero, $zero
/* 0368 */ jr     $ra
/* 036C */ nop

# export 6
glabel CFMagicWall_getStateSize
/* 0370 */ sw     $a0, 0x0($sp)
/* 0374 */ sw     $a1, 0x4($sp)
/* 0378 */ or     $v0, $zero, $zero
/* 037C */ jr     $ra
/* 0380 */ nop

# Writes an alpha value to all vertices of the block's shapes with a given number.
glabel CFMagicWall_setBlockAlpha
/* 0384 */ lui    $gp, 0x0
/* 0388 */ ori    $gp, $gp, 0x0
/* 038C */ nop
/* 0390 */ addiu  $sp, $sp, -0x20
/* 0394 */ sw     $s0, 0x14($sp)
/* 0398 */ sw     $a1, 0x24($sp)
/* 039C */ andi   $t6, $a1, 0xFF
/* 03A0 */ or     $a1, $t6, $zero
/* 03A4 */ or     $s0, $a2, $zero
/* 03A8 */ sw     $ra, 0x1C($sp)
/* 03AC */ sw     $gp, 0x18($sp)
/* 03B0 */ lw     $t9, GOT_trackFindBlock($gp)
/* 03B4 */ lwc1   $f12, 0xC($a0)
/* 03B8 */ lwc1   $f14, 0x10($a0)
/* 03BC */ lw     $a2, 0x14($a0)
/* 03C0 */ jalr   $t9
/* 03C4 */ sb     $a1, 0x27($sp)
/* 03C8 */ lw     $gp, 0x18($sp)
/* 03CC */ or     $a0, $v0, $zero
/* 03D0 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $gp, 0x18($sp)
/* 03E0 */ lbu    $a1, 0x27($sp)
/* 03E4 */ beqz   $v0, .L474
/* 03E8 */ or     $t0, $v0, $zero
/* 03EC */ lh     $v1, 0x30($v0)
/* 03F0 */ or     $a2, $zero, $zero
/* 03F4 */ andi   $t7, $v1, 0x8
/* 03F8 */ beqz   $t7, .L474
/* 03FC */ andi   $t8, $v1, 0x1
/* 0400 */ lh     $t3, 0x36($v0)
/* 0404 */ sll    $t9, $t8, 2
/* 0408 */ addu   $t2, $v0, $t9
/* 040C */ lw     $a3, 0x20($t2)
/* 0410 */ blez   $t3, .L474
/* 0414 */ lw     $t1, 0xC($v0)
/* 0418 */ or     $a0, $t1, $zero
/* 041C */ lbu    $t4, 0x14($a0)
.L420:
/* 0420 */ bnel   $s0, $t4, .L460
/* 0424 */ lh     $t8, 0x36($t0)
/* 0428 */ lh     $v0, 0x4($a0)
/* 042C */ lh     $t5, 0x1C($a0)
/* 0430 */ sll    $t6, $v0, 4
/* 0434 */ slt    $at, $v0, $t5
/* 0438 */ beqz   $at, .L45C
/* 043C */ addu   $v1, $a3, $t6
/* 0440 */ sb     $a1, 0xF($v1)
.L444:
/* 0444 */ lh     $t7, 0x1C($a0)
/* 0448 */ addiu  $v0, $v0, 0x1
/* 044C */ addiu  $v1, $v1, 0x10
/* 0450 */ slt    $at, $v0, $t7
/* 0454 */ bnel   $at, $zero, .L444
/* 0458 */ sb     $a1, 0xF($v1)
.L45C:
/* 045C */ lh     $t8, 0x36($t0)
.L460:
/* 0460 */ addiu  $a2, $a2, 0x1
/* 0464 */ addiu  $a0, $a0, 0x18
/* 0468 */ slt    $at, $a2, $t8
/* 046C */ bnel   $at, $zero, .L420
/* 0470 */ lbu    $t4, 0x14($a0)
.L474:
/* 0474 */ lw     $ra, 0x1C($sp)
/* 0478 */ lw     $s0, 0x14($sp)
/* 047C */ addiu  $sp, $sp, 0x20
/* 0480 */ jr     $ra
/* 0484 */ nop
/* 0488 */ nop
/* 048C */ nop
