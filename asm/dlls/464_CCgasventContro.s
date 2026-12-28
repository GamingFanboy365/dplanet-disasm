# DLL 464 (id 0x80FF): CCgasventContro (objects: CCgasventContro)
# text 0x410, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCgasventContro_ctor
dll_dtor   CCgasventContro_dtor
dll_export CCgasventContro_setup  # 0
dll_export CCgasventContro_control  # 1
dll_export CCgasventContro_update  # 2
dll_export CCgasventContro_print  # 3
dll_export CCgasventContro_free  # 4
dll_export CCgasventContro_getModelFlags  # 5
dll_export CCgasventContro_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetGroup, 0x14
got_import objGetPlayer, 0x18
got_import gDLL_animseq, 0x1C
got_import D_8008C958, 0x20
got_import objFindNearestInGroup, 0x24
got_import vec3fDistanceSquaredXZ, 0x28
got_import gDLL_amsfx, 0x2C
got_import objAddHit, 0x30
got_import objDrawModel, 0x34
dll_gp_relocs
    .word CCgasventContro_setup
    .word CCgasventContro_control
    .word CCgasventContro_print
dll_data_relocs
dll_got_end

dll_text

glabel CCgasventContro_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCgasventContro_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCgasventContro_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $t6, 0xB8($a2)
/* 0040 */ addiu  $a0, $zero, 0xA3
/* 0044 */ sw     $t6, 0x24($sp)
/* 0048 */ lbu    $t7, 0x1A($a1)
/* 004C */ sll    $t8, $t7, 8
/* 0050 */ sh     $t8, 0x0($a2)
/* 0054 */ lw     $t9, GOT_bitTableGet($gp)
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ beqz   $v0, .L74
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ lw     $t0, 0x24($sp)
/* 006C */ addiu  $t9, $zero, 0x3
/* 0070 */ sb     $t9, 0x0($t0)
.L74:
/* 0074 */ lw     $ra, 0x1C($sp)
/* 0078 */ addiu  $sp, $sp, 0x28
/* 007C */ jr     $ra
/* 0080 */ nop

# export 1
glabel CCgasventContro_control
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x68
/* 0094 */ sw     $ra, 0x44($sp)
/* 0098 */ sw     $gp, 0x40($sp)
/* 009C */ sw     $s4, 0x3C($sp)
/* 00A0 */ sw     $s3, 0x38($sp)
/* 00A4 */ sw     $s2, 0x34($sp)
/* 00A8 */ sw     $s1, 0x30($sp)
/* 00AC */ sw     $s0, 0x2C($sp)
/* 00B0 */ sdc1   $f20, 0x20($sp)
/* 00B4 */ sw     $a0, 0x68($sp)
/* 00B8 */ lw     $t6, 0x68($sp)
/* 00BC */ addiu  $at, $zero, 0x1
/* 00C0 */ lw     $s4, 0xB8($t6)
/* 00C4 */ lbu    $v0, 0x0($s4)
/* 00C8 */ beqz   $v0, .LF0
/* 00CC */ nop
/* 00D0 */ beq    $v0, $at, .L140
/* 00D4 */ addiu  $at, $zero, 0x2
/* 00D8 */ beq    $v0, $at, .L18C
/* 00DC */ addiu  $at, $zero, 0x3
/* 00E0 */ beq    $v0, $at, .L308
/* 00E4 */ nop
/* 00E8 */ b      .L35C
/* 00EC */ lw     $ra, 0x44($sp)
.LF0:
/* 00F0 */ lw     $t9, GOT_objGetGroup($gp)
/* 00F4 */ addiu  $a0, $zero, 0x40
/* 00F8 */ addiu  $a1, $sp, 0x58
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x40($sp)
/* 0108 */ lw     $t9, GOT_objGetPlayer($gp)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x40($sp)
/* 0118 */ sw     $v0, 0x4($s4)
/* 011C */ lw     $t7, 0x58($sp)
/* 0120 */ addiu  $at, $zero, 0x4
/* 0124 */ bnel   $t7, $at, .L35C
/* 0128 */ lw     $ra, 0x44($sp)
/* 012C */ beql   $v0, $zero, .L35C
/* 0130 */ lw     $ra, 0x44($sp)
/* 0134 */ addiu  $t9, $zero, 0x1
/* 0138 */ b      .L358
/* 013C */ sb     $t9, 0x0($s4)
.L140:
/* 0140 */ lw     $t9, GOT_bitTableGet($gp)
/* 0144 */ addiu  $a0, $zero, 0x3EC
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ beqz   $v0, .L358
/* 0154 */ lw     $gp, 0x40($sp)
/* 0158 */ lw     $s0, GOT_gDLL_animseq($gp)
/* 015C */ or     $a0, $zero, $zero
/* 0160 */ lw     $a1, 0x68($sp)
/* 0164 */ lw     $t0, 0x0($s0)
/* 0168 */ addiu  $a2, $zero, -0x1
/* 016C */ lw     $t1, 0x0($t0)
/* 0170 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x40($sp)
/* 0180 */ addiu  $t2, $zero, 0x2
/* 0184 */ b      .L358
/* 0188 */ sb     $t2, 0x0($s4)
.L18C:
/* 018C */ lw     $t9, GOT_objGetGroup($gp)
/* 0190 */ addiu  $a0, $zero, 0x40
/* 0194 */ addiu  $a1, $sp, 0x58
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ lw     $gp, 0x40($sp)
/* 01A4 */ lui    $at, 0x42C8
/* 01A8 */ mtc1   $at, $f20
/* 01AC */ sw     $zero, 0x58($sp)
/* 01B0 */ or     $s1, $zero, $zero
/* 01B4 */ or     $s0, $v0, $zero
/* 01B8 */ addiu  $s3, $zero, 0x10
/* 01BC */ lw     $s2, GOT_D_8008C958($gp)
.L1C0:
/* 01C0 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 01C4 */ addiu  $a0, $zero, 0x6
/* 01C8 */ lw     $a1, 0x0($s0)
/* 01CC */ jalr   $t9
/* 01D0 */ or     $a2, $zero, $zero
/* 01D4 */ lw     $gp, 0x40($sp)
/* 01D8 */ lw     $a0, 0x0($s0)
/* 01DC */ addiu  $a1, $v0, 0x18
/* 01E0 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 01E4 */ addiu  $a0, $a0, 0x18
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ c.lt.s $f20, $f0
/* 01F4 */ lw     $t3, 0x58($sp)
/* 01F8 */ addiu  $s1, $s1, 0x4
/* 01FC */ lw     $gp, 0x40($sp)
/* 0200 */ bc1f   .L21C
/* 0204 */ addiu  $t4, $t3, 0x1
/* 0208 */ sw     $t4, 0x58($sp)
/* 020C */ lwc1   $f4, 0x8($s4)
/* 0210 */ lwc1   $f6, 0x0($s2)
/* 0214 */ add.s  $f8, $f4, $f6
/* 0218 */ swc1   $f8, 0x8($s4)
.L21C:
/* 021C */ bne    $s1, $s3, .L1C0
/* 0220 */ addiu  $s0, $s0, 0x4
/* 0224 */ lw     $t5, 0x58($sp)
/* 0228 */ lui    $at, 0x4461
/* 022C */ bnel   $t5, $zero, .L2A4
/* 0230 */ mtc1   $at, $f2
/* 0234 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0238 */ sw     $zero, 0x10($sp)
/* 023C */ sw     $zero, 0x14($sp)
/* 0240 */ lw     $t6, 0x0($t6)
/* 0244 */ sw     $zero, 0x18($sp)
/* 0248 */ lw     $a0, 0x68($sp)
/* 024C */ lw     $t7, 0x0($t6)
/* 0250 */ addiu  $a1, $zero, 0x798
/* 0254 */ addiu  $a2, $zero, 0x7F
/* 0258 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 025C */ or     $a3, $zero, $zero
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x40($sp)
/* 026C */ addiu  $a0, $zero, 0x1
/* 0270 */ lw     $a1, 0x68($sp)
/* 0274 */ lw     $s0, GOT_gDLL_animseq($gp)
/* 0278 */ addiu  $a2, $zero, -0x1
/* 027C */ lw     $t8, 0x0($s0)
/* 0280 */ lw     $t0, 0x0($t8)
/* 0284 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x40($sp)
/* 0294 */ addiu  $t1, $zero, 0x4
/* 0298 */ b      .L358
/* 029C */ sb     $t1, 0x0($s4)
/* 02A0 */ mtc1   $at, $f2
.L2A4:
/* 02A4 */ lwc1   $f0, 0x8($s4)
/* 02A8 */ c.lt.s $f2, $f0
/* 02AC */ nop
/* 02B0 */ bc1fl  .L35C
/* 02B4 */ lw     $ra, 0x44($sp)
/* 02B8 */ sub.s  $f10, $f0, $f2
/* 02BC */ lw     $a0, 0x4($s4)
/* 02C0 */ swc1   $f10, 0x8($s4)
/* 02C4 */ lw     $t2, 0x68($a0)
/* 02C8 */ lw     $t3, 0x0($t2)
/* 02CC */ lw     $t9, 0xCC($t3)
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ addiu  $at, $zero, 0x1D7
/* 02DC */ beq    $v0, $at, .L358
/* 02E0 */ lw     $gp, 0x40($sp)
/* 02E4 */ lw     $t9, GOT_objAddHit($gp)
/* 02E8 */ lw     $a0, 0x4($s4)
/* 02EC */ sw     $zero, 0x10($sp)
/* 02F0 */ lw     $a1, 0x68($sp)
/* 02F4 */ addiu  $a2, $zero, 0x15
/* 02F8 */ jalr   $t9
/* 02FC */ addiu  $a3, $zero, 0x1
/* 0300 */ b      .L358
/* 0304 */ lw     $gp, 0x40($sp)
.L308:
/* 0308 */ lw     $s0, GOT_gDLL_animseq($gp)
/* 030C */ lw     $a0, 0x68($sp)
/* 0310 */ or     $a1, $zero, $zero
/* 0314 */ lw     $t4, 0x0($s0)
/* 0318 */ lw     $t5, 0x0($t4)
/* 031C */ lw     $t9, 0x54($t5)  # gDLL_animseq[20]
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ lw     $t6, 0x0($s0)
/* 032C */ lw     $gp, 0x40($sp)
/* 0330 */ addiu  $a0, $zero, 0x1
/* 0334 */ lw     $t7, 0x0($t6)
/* 0338 */ lw     $a1, 0x68($sp)
/* 033C */ addiu  $a2, $zero, 0xC
/* 0340 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x40($sp)
/* 0350 */ addiu  $t8, $zero, 0x4
/* 0354 */ sb     $t8, 0x0($s4)
.L358:
/* 0358 */ lw     $ra, 0x44($sp)
.L35C:
/* 035C */ ldc1   $f20, 0x20($sp)
/* 0360 */ lw     $s0, 0x2C($sp)
/* 0364 */ lw     $s1, 0x30($sp)
/* 0368 */ lw     $s2, 0x34($sp)
/* 036C */ lw     $s3, 0x38($sp)
/* 0370 */ lw     $s4, 0x3C($sp)
/* 0374 */ jr     $ra
/* 0378 */ addiu  $sp, $sp, 0x68

# export 2
glabel CCgasventContro_update
/* 037C */ sw     $a0, 0x0($sp)
/* 0380 */ jr     $ra
/* 0384 */ nop

# export 3
glabel CCgasventContro_print
/* 0388 */ lui    $gp, 0x0
/* 038C */ ori    $gp, $gp, 0x0
/* 0390 */ nop
/* 0394 */ addiu  $sp, $sp, -0x28
/* 0398 */ sw     $ra, 0x24($sp)
/* 039C */ sw     $gp, 0x20($sp)
/* 03A0 */ lb     $t6, 0x3F($sp)
/* 03A4 */ lw     $t7, 0x38($sp)
/* 03A8 */ lui    $at, 0x3F80
/* 03AC */ beql   $t6, $zero, .L3D0
/* 03B0 */ lw     $ra, 0x24($sp)
/* 03B4 */ lw     $t9, GOT_objDrawModel($gp)
/* 03B8 */ mtc1   $at, $f18
/* 03BC */ sw     $t7, 0x10($sp)
/* 03C0 */ jalr   $t9
/* 03C4 */ swc1   $f18, 0x14($sp)
/* 03C8 */ lw     $gp, 0x20($sp)
/* 03CC */ lw     $ra, 0x24($sp)
.L3D0:
/* 03D0 */ addiu  $sp, $sp, 0x28
/* 03D4 */ jr     $ra
/* 03D8 */ nop

# export 4
glabel CCgasventContro_free
/* 03DC */ sw     $a0, 0x0($sp)
/* 03E0 */ sw     $a1, 0x4($sp)
/* 03E4 */ jr     $ra
/* 03E8 */ nop

# export 5
glabel CCgasventContro_getModelFlags
/* 03EC */ sw     $a0, 0x0($sp)
/* 03F0 */ or     $v0, $zero, $zero
/* 03F4 */ jr     $ra
/* 03F8 */ nop

# export 6
glabel CCgasventContro_getStateSize
/* 03FC */ sw     $a0, 0x0($sp)
/* 0400 */ sw     $a1, 0x4($sp)
/* 0404 */ addiu  $v0, $zero, 0xC
/* 0408 */ jr     $ra
/* 040C */ nop
