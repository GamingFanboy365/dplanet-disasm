# DLL 541 (id 0x814C): DIMExplosion (objects: DIMExplosion)
# text 0x390, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIMExplosion_ctor
dll_dtor   DIMExplosion_dtor
dll_export DIMExplosion_setup  # 0
dll_export DIMExplosion_control  # 1
dll_export DIMExplosion_update  # 2
dll_export DIMExplosion_print  # 3
dll_export DIMExplosion_free  # 4
dll_export DIMExplosion_getModelFlags  # 5
dll_export DIMExplosion_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C9A4, 0x10
got_import func_800348A0, 0x14
got_import D_8008C958, 0x18
got_import func_80022338, 0x1C
got_import D_8008C950, 0x20
got_import func_80035000, 0x24
dll_gp_relocs
    .word DIMExplosion_setup
    .word DIMExplosion_control
    .word DIMExplosion_print
dll_data_relocs
dll_got_end

dll_text

glabel DIMExplosion_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMExplosion_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMExplosion_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ lw     $at, GOT_ro($gp)
/* 002C */ sw     $ra, 0x2C($sp)
/* 0030 */ sw     $gp, 0x28($sp)
/* 0034 */ sw     $a1, 0x34($sp)
/* 0038 */ sw     $a2, 0x38($sp)
/* 003C */ lwc1   $f0, %lo(ro_0)($at)
/* 0040 */ lw     $v0, 0xB8($a0)
/* 0044 */ lw     $t6, GOT_D_8008C9A4($gp)
/* 0048 */ addiu  $a1, $zero, 0x389
/* 004C */ swc1   $f0, 0x8($v0)
/* 0050 */ swc1   $f0, 0x8($a0)
/* 0054 */ lw     $t6, 0x0($t6)
/* 0058 */ sw     $a0, 0x30($sp)
/* 005C */ sw     $zero, 0x18($sp)
/* 0060 */ sw     $zero, 0x14($sp)
/* 0064 */ sw     $zero, 0x10($sp)
/* 0068 */ lw     $t7, 0x0($t6)
/* 006C */ addiu  $a2, $zero, 0x7F
/* 0070 */ or     $a3, $zero, $zero
/* 0074 */ lw     $t9, 0xC($t7)  # D_8008C9A4[2]
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $a0, 0x30($sp)
/* 0084 */ lw     $gp, 0x28($sp)
/* 0088 */ lhu    $t8, 0xB0($a0)
/* 008C */ ori    $t0, $t8, 0x2000
/* 0090 */ sh     $t0, 0xB0($a0)
/* 0094 */ lw     $ra, 0x2C($sp)
/* 0098 */ jr     $ra
/* 009C */ addiu  $sp, $sp, 0x30

# export 1
glabel DIMExplosion_control
/* 00A0 */ lui    $gp, 0x0
/* 00A4 */ ori    $gp, $gp, 0x0
/* 00A8 */ nop
/* 00AC */ addiu  $sp, $sp, -0x20
/* 00B0 */ sw     $ra, 0x1C($sp)
/* 00B4 */ sw     $gp, 0x18($sp)
/* 00B8 */ lw     $t9, GOT_func_800348A0($gp)
/* 00BC */ or     $a1, $zero, $zero
/* 00C0 */ or     $a2, $zero, $zero
/* 00C4 */ jalr   $t9
/* 00C8 */ sw     $a0, 0x20($sp)
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ beqz   $v0, .LF8
/* 00D4 */ lw     $a0, 0x20($sp)
/* 00D8 */ lh     $t6, 0xA($v0)
/* 00DC */ addiu  $t7, $t6, -0x80
/* 00E0 */ sh     $t7, 0xA($v0)
/* 00E4 */ lh     $t8, 0xA($v0)
/* 00E8 */ slti   $at, $t8, -0x3E0
/* 00EC */ beqz   $at, .LF8
/* 00F0 */ nop
/* 00F4 */ sh     $zero, 0xA($v0)
.LF8:
/* 00F8 */ lw     $at, GOT_ro($gp)
/* 00FC */ lwc1   $f10, 0x8($a0)
/* 0100 */ lwc1   $f4, %lo(ro_4)($at)
/* 0104 */ lw     $at, GOT_D_8008C958($gp)
/* 0108 */ lwc1   $f6, 0x0($at)
/* 010C */ lw     $at, GOT_ro($gp)
/* 0110 */ mul.s  $f8, $f4, $f6
/* 0114 */ add.s  $f16, $f10, $f8
/* 0118 */ swc1   $f16, 0x8($a0)
/* 011C */ lwc1   $f4, 0x8($a0)
/* 0120 */ lwc1   $f18, %lo(ro_8)($at)
/* 0124 */ c.lt.s $f18, $f4
/* 0128 */ nop
/* 012C */ bc1f   .L14C
/* 0130 */ nop
/* 0134 */ lw     $t9, GOT_func_80022338($gp)
/* 0138 */ sw     $a0, 0x20($sp)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x18($sp)
/* 0148 */ lw     $a0, 0x20($sp)
.L14C:
/* 014C */ lw     $t0, GOT_D_8008C950($gp)
/* 0150 */ lh     $t9, 0x0($a0)
/* 0154 */ lbu    $t0, 0x0($t0)
/* 0158 */ sll    $t1, $t0, 2
/* 015C */ subu   $t1, $t1, $t0
/* 0160 */ sll    $t1, $t1, 3
/* 0164 */ addu   $t1, $t1, $t0
/* 0168 */ sll    $t1, $t1, 4
/* 016C */ addu   $t2, $t9, $t1
/* 0170 */ sh     $t2, 0x0($a0)
/* 0174 */ lw     $ra, 0x1C($sp)
/* 0178 */ jr     $ra
/* 017C */ addiu  $sp, $sp, 0x20

# export 2
glabel DIMExplosion_update
/* 0180 */ sw     $a0, 0x0($sp)
/* 0184 */ jr     $ra
/* 0188 */ nop

# export 3
glabel DIMExplosion_print
/* 018C */ lui    $gp, 0x0
/* 0190 */ ori    $gp, $gp, 0x0
/* 0194 */ nop
/* 0198 */ addiu  $sp, $sp, -0x50
/* 019C */ sw     $s0, 0x1C($sp)
/* 01A0 */ or     $s0, $a0, $zero
/* 01A4 */ sw     $ra, 0x24($sp)
/* 01A8 */ sw     $gp, 0x20($sp)
/* 01AC */ sw     $a1, 0x54($sp)
/* 01B0 */ sw     $a2, 0x58($sp)
/* 01B4 */ sw     $a3, 0x5C($sp)
/* 01B8 */ lb     $t6, 0x67($sp)
/* 01BC */ lui    $t7, 0xEF18
/* 01C0 */ lui    $at, 0x3E80
/* 01C4 */ beqz   $t6, .L340
/* 01C8 */ ori    $t7, $t7, 0x2C00
/* 01CC */ mtc1   $at, $f2
/* 01D0 */ lw     $v0, 0xB8($s0)
/* 01D4 */ lui    $t8, 0xC810
/* 01D8 */ ori    $t8, $t8, 0x49D8
/* 01DC */ sw     $t8, 0x44($sp)
/* 01E0 */ sw     $t7, 0x40($sp)
/* 01E4 */ lwc1   $f0, 0x8($s0)
/* 01E8 */ addiu  $t2, $zero, 0xFF
/* 01EC */ addiu  $t3, $zero, 0x1
/* 01F0 */ c.lt.s $f2, $f0
/* 01F4 */ addiu  $t7, $zero, 0xFF
/* 01F8 */ or     $a0, $s0, $zero
/* 01FC */ bc1fl  .L22C
/* 0200 */ sw     $zero, 0x4($v0)
/* 0204 */ sub.s  $f4, $f0, $f2
/* 0208 */ lui    $at, 0x437F
/* 020C */ mtc1   $at, $f8
/* 0210 */ div.s  $f6, $f4, $f2
/* 0214 */ mul.s  $f10, $f6, $f8
/* 0218 */ trunc.w.s $f16, $f10
/* 021C */ mfc1   $t0, $f16
/* 0220 */ b      .L22C
/* 0224 */ sw     $t0, 0x4($v0)
/* 0228 */ sw     $zero, 0x4($v0)
.L22C:
/* 022C */ lw     $t1, 0x4($v0)
/* 0230 */ addiu  $t5, $zero, 0x1FF
/* 0234 */ slti   $at, $t1, 0x100
/* 0238 */ bnel   $at, $zero, .L248
/* 023C */ sb     $t3, 0xAD($s0)
/* 0240 */ sw     $t2, 0x4($v0)
/* 0244 */ sb     $t3, 0xAD($s0)
.L248:
/* 0248 */ lw     $v1, 0x4($v0)
/* 024C */ slti   $at, $v1, 0x81
/* 0250 */ bnez   $at, .L264
/* 0254 */ sll    $t4, $v1, 1
/* 0258 */ subu   $t6, $t5, $t4
/* 025C */ b      .L268
/* 0260 */ sb     $t6, 0x37($s0)
.L264:
/* 0264 */ sb     $t7, 0x37($s0)
.L268:
/* 0268 */ lw     $t9, GOT_func_80035000($gp)
/* 026C */ lui    $at, 0x3F80
/* 0270 */ mtc1   $at, $f18
/* 0274 */ lw     $t8, 0x60($sp)
/* 0278 */ lw     $a1, 0x54($sp)
/* 027C */ lw     $a2, 0x58($sp)
/* 0280 */ lw     $a3, 0x5C($sp)
/* 0284 */ sw     $t8, 0x10($sp)
/* 0288 */ jalr   $t9
/* 028C */ swc1   $f18, 0x14($sp)
/* 0290 */ lw     $gp, 0x20($sp)
/* 0294 */ sb     $zero, 0xAD($s0)
/* 0298 */ lb     $t0, 0xAD($s0)
/* 029C */ lw     $t9, 0x7C($s0)
/* 02A0 */ sll    $t1, $t0, 2
/* 02A4 */ addu   $t2, $t9, $t1
/* 02A8 */ lw     $a0, 0x0($t2)
/* 02AC */ lhu    $t3, 0x34($a0)
/* 02B0 */ lw     $v1, 0x0($a0)
/* 02B4 */ andi   $t5, $t3, 0xFFF7
/* 02B8 */ sh     $t5, 0x34($a0)
/* 02BC */ lbu    $t4, 0x75($v1)
/* 02C0 */ lw     $v0, 0x38($v1)
/* 02C4 */ addiu  $v1, $sp, 0x40
/* 02C8 */ sll    $t6, $t4, 2
/* 02CC */ subu   $t6, $t6, $t4
/* 02D0 */ sll    $t6, $t6, 3
/* 02D4 */ addu   $a1, $t6, $v0
/* 02D8 */ sltu   $at, $v0, $a1
/* 02DC */ beqz   $at, .L310
/* 02E0 */ nop
.L2E4:
/* 02E4 */ lh     $t8, 0x10($v0)
/* 02E8 */ lw     $t7, 0x18($a0)
/* 02EC */ lw     $at, 0x0($v1)
/* 02F0 */ sll    $t0, $t8, 3
/* 02F4 */ addu   $t9, $t7, $t0
/* 02F8 */ sw     $at, 0x0($t9)
/* 02FC */ lw     $t2, 0x4($v1)
/* 0300 */ addiu  $v0, $v0, 0x18
/* 0304 */ sltu   $at, $v0, $a1
/* 0308 */ bnez   $at, .L2E4
/* 030C */ sw     $t2, 0x4($t9)
.L310:
/* 0310 */ lw     $t9, GOT_func_80035000($gp)
/* 0314 */ lui    $at, 0x3F80
/* 0318 */ mtc1   $at, $f4
/* 031C */ lw     $t3, 0x60($sp)
/* 0320 */ or     $a0, $s0, $zero
/* 0324 */ lw     $a1, 0x54($sp)
/* 0328 */ lw     $a2, 0x58($sp)
/* 032C */ lw     $a3, 0x5C($sp)
/* 0330 */ sw     $t3, 0x10($sp)
/* 0334 */ jalr   $t9
/* 0338 */ swc1   $f4, 0x14($sp)
/* 033C */ lw     $gp, 0x20($sp)
.L340:
/* 0340 */ lw     $ra, 0x24($sp)
/* 0344 */ lw     $s0, 0x1C($sp)
/* 0348 */ addiu  $sp, $sp, 0x50
/* 034C */ jr     $ra
/* 0350 */ nop

# export 4
glabel DIMExplosion_free
/* 0354 */ sw     $a0, 0x0($sp)
/* 0358 */ sw     $a1, 0x4($sp)
/* 035C */ jr     $ra
/* 0360 */ nop

# export 5
glabel DIMExplosion_getModelFlags
/* 0364 */ sw     $a0, 0x0($sp)
/* 0368 */ or     $v0, $zero, $zero
/* 036C */ jr     $ra
/* 0370 */ nop

# export 6
glabel DIMExplosion_getStateSize
/* 0374 */ sw     $a0, 0x0($sp)
/* 0378 */ sw     $a1, 0x4($sp)
/* 037C */ addiu  $v0, $zero, 0xC
/* 0380 */ jr     $ra
/* 0384 */ nop
/* 0388 */ nop
/* 038C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3C03126F  # 0.008f
ro_8:
    .word 0x3F19999A  # 0.6f
    .word 0x00000000
