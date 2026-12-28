# DLL 720 (id 0x81FF): FindKyteObject (objects: FindKyteObject)
# text 0x490, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 11, 1, 0
dll_ctor   FindKyteObject_ctor
dll_dtor   FindKyteObject_dtor
dll_export FindKyteObject_setup  # 0
dll_export FindKyteObject_control  # 1
dll_export FindKyteObject_update  # 2
dll_export FindKyteObject_print  # 3
dll_export FindKyteObject_free  # 4
dll_export FindKyteObject_getModelFlags  # 5
dll_export FindKyteObject_getStateSize  # 6
dll_export FindKyteObject_kyteCommand  # 7
dll_export FindKyteObject_emptyExport8  # 8
dll_export FindKyteObject_kyteQuery  # 9
dll_export FindKyteObject_getKyteTargetType  # 10
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import gDLL_walkgroups, 0x14
got_import bitTableGet, 0x18
got_import bitTableSet, 0x1C
got_import objGetSidekick, 0x20
got_import objGetPlayer, 0x24
got_import vec3fDistanceSquaredXZ, 0x28
got_import vec3fDistanceSquared, 0x2C
got_import gDLL_hud, 0x30
got_import D_8008C958, 0x34
got_import objFreeObjectType, 0x38
dll_gp_relocs
    .word FindKyteObject_setup
    .word FindKyteObject_control
    .word FindKyteObject_free
dll_data_relocs
dll_got_end

dll_text

glabel FindKyteObject_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel FindKyteObject_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel FindKyteObject_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ addiu  $a1, $zero, 0x30
/* 0040 */ sb     $zero, 0x8($v0)
/* 0044 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $ra, 0x1C($sp)
/* 0058 */ addiu  $sp, $sp, 0x20
/* 005C */ jr     $ra
/* 0060 */ nop

# export 1
glabel FindKyteObject_control
/* 0064 */ lui    $gp, 0x0
/* 0068 */ ori    $gp, $gp, 0x0
/* 006C */ nop
/* 0070 */ addiu  $sp, $sp, -0x30
/* 0074 */ sw     $ra, 0x1C($sp)
/* 0078 */ sw     $gp, 0x18($sp)
/* 007C */ sw     $s0, 0x14($sp)
/* 0080 */ or     $a2, $a0, $zero
/* 0084 */ lw     $t6, 0x4C($a2)
/* 0088 */ lw     $s0, 0xB8($a2)
/* 008C */ addiu  $at, $zero, 0x1
/* 0090 */ sw     $t6, 0x28($sp)
/* 0094 */ lbu    $v0, 0x8($s0)
/* 0098 */ beqz   $v0, .LC0
/* 009C */ nop
/* 00A0 */ beq    $v0, $at, .LFC
/* 00A4 */ addiu  $at, $zero, 0x2
/* 00A8 */ beq    $v0, $at, .L2D8
/* 00AC */ addiu  $at, $zero, 0x3
/* 00B0 */ beql   $v0, $at, .L39C
/* 00B4 */ lw     $ra, 0x1C($sp)
/* 00B8 */ b      .L39C
/* 00BC */ lw     $ra, 0x1C($sp)
.LC0:
/* 00C0 */ lw     $t8, GOT_gDLL_walkgroups($gp)
/* 00C4 */ lw     $t7, 0x28($sp)
/* 00C8 */ or     $a0, $a2, $zero
/* 00CC */ lw     $t8, 0x0($t8)
/* 00D0 */ lhu    $a1, 0x1A($t7)
/* 00D4 */ lw     $t9, 0x0($t8)
/* 00D8 */ lw     $t9, 0x34($t9)  # gDLL_walkgroups[12]
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ beqz   $v0, .L398
/* 00EC */ sw     $v0, 0xC($s0)
/* 00F0 */ addiu  $t0, $zero, 0x1
/* 00F4 */ b      .L398
/* 00F8 */ sb     $t0, 0x8($s0)
.LFC:
/* 00FC */ lw     $t1, 0xC($s0)
/* 0100 */ addiu  $at, $zero, -0x1
/* 0104 */ lh     $a0, 0x32($t1)
/* 0108 */ beq    $a0, $at, .L14C
/* 010C */ nop
/* 0110 */ lw     $t9, GOT_bitTableGet($gp)
/* 0114 */ sw     $a2, 0x30($sp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x18($sp)
/* 0124 */ beqz   $v0, .L14C
/* 0128 */ lw     $a2, 0x30($sp)
/* 012C */ lw     $t9, GOT_bitTableSet($gp)
/* 0130 */ addiu  $a0, $zero, 0x46E
/* 0134 */ lw     $a1, 0x4($s0)
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x18($sp)
/* 0144 */ b      .L398
/* 0148 */ sb     $zero, 0x8($s0)
.L14C:
/* 014C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0150 */ sw     $a2, 0x30($sp)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ lw     $a2, 0x30($sp)
/* 0164 */ beqz   $v0, .L398
/* 0168 */ sw     $v0, 0x24($sp)
/* 016C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0170 */ sw     $a2, 0x30($sp)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $t2, 0x28($sp)
/* 0180 */ lw     $gp, 0x18($sp)
/* 0184 */ lw     $a2, 0x30($sp)
/* 0188 */ lbu    $t3, 0x1E($t2)
/* 018C */ or     $v1, $v0, $zero
/* 0190 */ beqz   $t3, .L1B4
/* 0194 */ nop
/* 0198 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 019C */ addiu  $a0, $v0, 0x18
/* 01A0 */ addiu  $a1, $a2, 0x18
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ b      .L1CC
/* 01B0 */ lw     $gp, 0x18($sp)
.L1B4:
/* 01B4 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 01B8 */ addiu  $a0, $v1, 0x18
/* 01BC */ addiu  $a1, $a2, 0x18
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x18($sp)
.L1CC:
/* 01CC */ lw     $t4, 0x28($sp)
/* 01D0 */ lw     $a0, 0x24($sp)
/* 01D4 */ lbu    $v0, 0x18($t4)
/* 01D8 */ sll    $t5, $v0, 1
/* 01DC */ multu  $t5, $t5
/* 01E0 */ mflo   $t6
/* 01E4 */ mtc1   $t6, $f4
/* 01E8 */ nop
/* 01EC */ cvt.s.w $f6, $f4
/* 01F0 */ c.le.s $f0, $f6
/* 01F4 */ nop
/* 01F8 */ bc1fl  .L39C
/* 01FC */ lw     $ra, 0x1C($sp)
/* 0200 */ lw     $t7, 0x68($a0)
/* 0204 */ addiu  $a1, $zero, 0x1
/* 0208 */ lw     $t8, 0x0($t7)
/* 020C */ lw     $t9, 0x3C($t8)
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ lw     $gp, 0x18($sp)
/* 021C */ addiu  $a0, $zero, 0x1
/* 0220 */ lw     $t0, GOT_gDLL_hud($gp)
/* 0224 */ lw     $t0, 0x0($t0)
/* 0228 */ lw     $t1, 0x0($t0)
/* 022C */ lw     $t9, 0x20($t1)  # gDLL_hud[7]
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ beqz   $v0, .L398
/* 023C */ lw     $gp, 0x18($sp)
/* 0240 */ lw     $t9, GOT_bitTableGet($gp)
/* 0244 */ addiu  $a0, $zero, 0x46E
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x18($sp)
/* 0254 */ sw     $v0, 0x4($s0)
/* 0258 */ lw     $t2, 0x28($sp)
/* 025C */ lw     $t9, GOT_bitTableSet($gp)
/* 0260 */ addiu  $a0, $zero, 0x46E
/* 0264 */ lhu    $a1, 0x1A($t2)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $t3, 0x28($sp)
/* 0274 */ lw     $gp, 0x18($sp)
/* 0278 */ lbu    $a1, 0x1C($t3)
/* 027C */ beql   $a1, $zero, .L29C
/* 0280 */ lw     $t4, 0x28($sp)
/* 0284 */ lw     $t9, GOT_bitTableSet($gp)
/* 0288 */ addiu  $a0, $zero, 0x488
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lw     $gp, 0x18($sp)
/* 0298 */ lw     $t4, 0x28($sp)
.L29C:
/* 029C */ lui    $at, 0x4F80
/* 02A0 */ lbu    $t5, 0x19($t4)
/* 02A4 */ mtc1   $t5, $f8
/* 02A8 */ bgez   $t5, .L2BC
/* 02AC */ cvt.s.w $f10, $f8
/* 02B0 */ mtc1   $at, $f16
/* 02B4 */ nop
/* 02B8 */ add.s  $f10, $f10, $f16
.L2BC:
/* 02BC */ lui    $at, 0x4270
/* 02C0 */ mtc1   $at, $f18
/* 02C4 */ addiu  $t6, $zero, 0x2
/* 02C8 */ sb     $t6, 0x8($s0)
/* 02CC */ mul.s  $f4, $f10, $f18
/* 02D0 */ b      .L398
/* 02D4 */ swc1   $f4, 0x0($s0)
.L2D8:
/* 02D8 */ lw     $at, GOT_D_8008C958($gp)
/* 02DC */ lwc1   $f6, 0x0($s0)
/* 02E0 */ mtc1   $zero, $f10
/* 02E4 */ lwc1   $f8, 0x0($at)
/* 02E8 */ sub.s  $f16, $f6, $f8
/* 02EC */ swc1   $f16, 0x0($s0)
/* 02F0 */ lwc1   $f18, 0x0($s0)
/* 02F4 */ c.le.s $f18, $f10
/* 02F8 */ nop
/* 02FC */ bc1tl  .L330
/* 0300 */ lw     $t8, 0x28($sp)
/* 0304 */ lw     $t7, 0xC($s0)
/* 0308 */ addiu  $at, $zero, -0x1
/* 030C */ lh     $a0, 0x32($t7)
/* 0310 */ beql   $a0, $at, .L39C
/* 0314 */ lw     $ra, 0x1C($sp)
/* 0318 */ lw     $t9, GOT_bitTableGet($gp)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ beqz   $v0, .L398
/* 0328 */ lw     $gp, 0x18($sp)
/* 032C */ lw     $t8, 0x28($sp)
.L330:
/* 0330 */ lbu    $t0, 0x1C($t8)
/* 0334 */ beql   $t0, $zero, .L358
/* 0338 */ addiu  $t1, $zero, 0x1
/* 033C */ lw     $t9, GOT_bitTableSet($gp)
/* 0340 */ addiu  $a0, $zero, 0x488
/* 0344 */ addiu  $a1, $zero, -0x1
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x18($sp)
/* 0354 */ addiu  $t1, $zero, 0x1
.L358:
/* 0358 */ sb     $t1, 0x8($s0)
/* 035C */ lw     $t9, GOT_bitTableGet($gp)
/* 0360 */ addiu  $a0, $zero, 0x46E
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $t9, 0x28($sp)
/* 0370 */ lw     $gp, 0x18($sp)
/* 0374 */ lhu    $t2, 0x1A($t9)
/* 0378 */ bnel   $v0, $t2, .L39C
/* 037C */ lw     $ra, 0x1C($sp)
/* 0380 */ lw     $t9, GOT_bitTableSet($gp)
/* 0384 */ addiu  $a0, $zero, 0x46E
/* 0388 */ lw     $a1, 0x4($s0)
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $gp, 0x18($sp)
.L398:
/* 0398 */ lw     $ra, 0x1C($sp)
.L39C:
/* 039C */ lw     $s0, 0x14($sp)
/* 03A0 */ addiu  $sp, $sp, 0x30
/* 03A4 */ jr     $ra
/* 03A8 */ nop

# export 2
glabel FindKyteObject_update
/* 03AC */ sw     $a0, 0x0($sp)
/* 03B0 */ jr     $ra
/* 03B4 */ nop

# export 3
glabel FindKyteObject_print
/* 03B8 */ sw     $a0, 0x0($sp)
/* 03BC */ sw     $a1, 0x4($sp)
/* 03C0 */ sw     $a2, 0x8($sp)
/* 03C4 */ sw     $a3, 0xC($sp)
/* 03C8 */ jr     $ra
/* 03CC */ nop

# always 0
# export 7
glabel FindKyteObject_kyteCommand
/* 03D0 */ sw     $a0, 0x0($sp)
/* 03D4 */ sw     $a1, 0x4($sp)
/* 03D8 */ or     $v0, $zero, $zero
/* 03DC */ jr     $ra
/* 03E0 */ nop

# returns 0
# export 8
glabel FindKyteObject_emptyExport8
/* 03E4 */ sw     $a0, 0x0($sp)
/* 03E8 */ sw     $a1, 0x4($sp)
/* 03EC */ sw     $a2, 0x8($sp)
/* 03F0 */ or     $v0, $zero, $zero
/* 03F4 */ jr     $ra
/* 03F8 */ nop

# export 4
glabel FindKyteObject_free
/* 03FC */ lui    $gp, 0x0
/* 0400 */ ori    $gp, $gp, 0x0
/* 0404 */ nop
/* 0408 */ addiu  $sp, $sp, -0x20
/* 040C */ sw     $ra, 0x1C($sp)
/* 0410 */ sw     $gp, 0x18($sp)
/* 0414 */ sw     $a1, 0x24($sp)
/* 0418 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 041C */ addiu  $a1, $zero, 0x30
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $gp, 0x18($sp)
/* 042C */ lw     $ra, 0x1C($sp)
/* 0430 */ addiu  $sp, $sp, 0x20
/* 0434 */ jr     $ra
/* 0438 */ nop

# export 5
glabel FindKyteObject_getModelFlags
/* 043C */ sw     $a0, 0x0($sp)
/* 0440 */ or     $v0, $zero, $zero
/* 0444 */ jr     $ra
/* 0448 */ nop

# export 6
glabel FindKyteObject_getStateSize
/* 044C */ sw     $a0, 0x0($sp)
/* 0450 */ sw     $a1, 0x4($sp)
/* 0454 */ addiu  $v0, $zero, 0x10
/* 0458 */ jr     $ra
/* 045C */ nop

# always 0
# export 9
glabel FindKyteObject_kyteQuery
/* 0460 */ sw     $a0, 0x0($sp)
/* 0464 */ sw     $a1, 0x4($sp)
/* 0468 */ sw     $a2, 0x8($sp)
/* 046C */ or     $v0, $zero, $zero
/* 0470 */ jr     $ra
/* 0474 */ nop

# 1: target for the find command
# export 10
glabel FindKyteObject_getKyteTargetType
/* 0478 */ sw     $a0, 0x0($sp)
/* 047C */ addiu  $v0, $zero, 0x1
/* 0480 */ jr     $ra
/* 0484 */ nop
/* 0488 */ nop
/* 048C */ nop
