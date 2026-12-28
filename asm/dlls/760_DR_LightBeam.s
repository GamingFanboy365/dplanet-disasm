# DLL 760 (id 0x8227): DR_LightBeam (objects: DR_LightBeam)
# text 0x390, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DR_LightBeam_ctor
dll_dtor   DR_LightBeam_dtor
dll_export DR_LightBeam_setup  # 0
dll_export DR_LightBeam_control  # 1
dll_export DR_LightBeam_update  # 2
dll_export DR_LightBeam_print  # 3
dll_export DR_LightBeam_free  # 4
dll_export DR_LightBeam_getModelFlags  # 5
dll_export DR_LightBeam_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import D_8008C958, 0x14
got_import bitTableSet, 0x18
got_import objFindTexture, 0x1C
got_import func_80060B20, 0x20
dll_gp_relocs
    .word DR_LightBeam_setup
    .word DR_LightBeam_control
    .word DR_LightBeam_scrollTexture
dll_data_relocs
dll_got_end

dll_text

glabel DR_LightBeam_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_LightBeam_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_LightBeam_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $t9, GOT_bitTableGet($gp)
/* 0040 */ lw     $v1, 0xB8($a2)
/* 0044 */ lh     $a0, 0x20($a1)
/* 0048 */ sw     $a2, 0x28($sp)
/* 004C */ sw     $a1, 0x2C($sp)
/* 0050 */ jalr   $t9
/* 0054 */ sw     $v1, 0x24($sp)
/* 0058 */ lw     $v1, 0x24($sp)
/* 005C */ sll    $t7, $v0, 3
/* 0060 */ andi   $t8, $t7, 0x8
/* 0064 */ lbu    $t9, 0x4($v1)
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $a1, 0x2C($sp)
/* 0070 */ andi   $t0, $t9, 0xFFF7
/* 0074 */ or     $t1, $t8, $t0
/* 0078 */ lw     $a2, 0x28($sp)
/* 007C */ sb     $t1, 0x4($v1)
/* 0080 */ lw     $t2, 0x4($v1)
/* 0084 */ addiu  $t8, $zero, 0x64
/* 0088 */ sll    $t4, $t2, 4
/* 008C */ bltzl  $t4, .LA4
/* 0090 */ lhu    $t7, 0xB0($a2)
/* 0094 */ lh     $t5, 0x6($a2)
/* 0098 */ ori    $t6, $t5, 0x4000
/* 009C */ sh     $t6, 0x6($a2)
/* 00A0 */ lhu    $t7, 0xB0($a2)
.LA4:
/* 00A4 */ ori    $t9, $t7, 0x6000
/* 00A8 */ sh     $t9, 0xB0($a2)
/* 00AC */ lh     $v0, 0x1A($a1)
/* 00B0 */ bnel   $v0, $zero, .LC4
/* 00B4 */ mtc1   $v0, $f4
/* 00B8 */ sh     $t8, 0x1A($a1)
/* 00BC */ lh     $v0, 0x1A($a1)
/* 00C0 */ mtc1   $v0, $f4
.LC4:
/* 00C4 */ lui    $at, 0x42C8
/* 00C8 */ mtc1   $at, $f8
/* 00CC */ cvt.s.w $f6, $f4
/* 00D0 */ lw     $t0, 0x4($v1)
/* 00D4 */ sll    $t2, $t0, 4
/* 00D8 */ div.s  $f10, $f6, $f8
/* 00DC */ bgez   $t2, .LF0
/* 00E0 */ swc1   $f10, 0x0($v1)
/* 00E4 */ lwc1   $f16, 0x0($v1)
/* 00E8 */ b      .LFC
/* 00EC */ swc1   $f16, 0x8($a2)
.LF0:
/* 00F0 */ lw     $at, GOT_ro($gp)
/* 00F4 */ lwc1   $f18, %lo(ro_C)($at)
/* 00F8 */ swc1   $f18, 0x8($a2)
.LFC:
/* 00FC */ lh     $t3, 0x1C($a1)
/* 0100 */ sh     $t3, 0x2($a2)
/* 0104 */ lw     $ra, 0x1C($sp)
/* 0108 */ jr     $ra
/* 010C */ addiu  $sp, $sp, 0x28

# export 1
glabel DR_LightBeam_control
/* 0110 */ lui    $gp, 0x0
/* 0114 */ ori    $gp, $gp, 0x0
/* 0118 */ nop
/* 011C */ addiu  $sp, $sp, -0x28
/* 0120 */ sw     $s0, 0x14($sp)
/* 0124 */ or     $s0, $a0, $zero
/* 0128 */ sw     $ra, 0x1C($sp)
/* 012C */ sw     $gp, 0x18($sp)
/* 0130 */ lw     $v1, 0xB8($s0)
/* 0134 */ lw     $a3, 0x4C($s0)
/* 0138 */ lw     $t6, 0x4($v1)
/* 013C */ sll    $t8, $t6, 4
/* 0140 */ bgez   $t8, .L1E4
/* 0144 */ nop
/* 0148 */ lwc1   $f0, 0x8($s0)
/* 014C */ lwc1   $f4, 0x0($v1)
/* 0150 */ c.eq.s $f4, $f0
/* 0154 */ nop
/* 0158 */ bc1tl  .L1B8
/* 015C */ lh     $t9, 0x6($s0)
/* 0160 */ lw     $at, GOT_ro($gp)
/* 0164 */ lwc1   $f6, %lo(ro_10)($at)
/* 0168 */ lw     $at, GOT_D_8008C958($gp)
/* 016C */ lwc1   $f8, 0x0($at)
/* 0170 */ mul.s  $f10, $f6, $f8
/* 0174 */ add.s  $f16, $f0, $f10
/* 0178 */ swc1   $f16, 0x8($s0)
/* 017C */ lwc1   $f18, 0x8($s0)
/* 0180 */ lwc1   $f2, 0x0($v1)
/* 0184 */ c.le.s $f2, $f18
/* 0188 */ nop
/* 018C */ bc1fl  .L1B8
/* 0190 */ lh     $t9, 0x6($s0)
/* 0194 */ swc1   $f2, 0x8($s0)
/* 0198 */ lw     $t9, GOT_bitTableSet($gp)
/* 019C */ lh     $a0, 0x1E($a3)
/* 01A0 */ sw     $a3, 0x20($sp)
/* 01A4 */ jalr   $t9
/* 01A8 */ addiu  $a1, $zero, 0x1
/* 01AC */ lw     $gp, 0x18($sp)
/* 01B0 */ lw     $a3, 0x20($sp)
/* 01B4 */ lh     $t9, 0x6($s0)
.L1B8:
/* 01B8 */ or     $a0, $s0, $zero
/* 01BC */ addiu  $a1, $zero, 0x1
/* 01C0 */ andi   $t0, $t9, 0xBFFF
/* 01C4 */ lw     $t9, GOT_text($gp)
/* 01C8 */ sh     $t0, 0x6($s0)
/* 01CC */ lb     $a2, 0x19($a3)
/* 01D0 */ addiu  $t9, $t9, %lo(DR_LightBeam_scrollTexture)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ b      .L290
/* 01E0 */ lw     $gp, 0x18($sp)
.L1E4:
/* 01E4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01E8 */ lh     $a0, 0x20($a3)
/* 01EC */ sw     $a3, 0x20($sp)
/* 01F0 */ jalr   $t9
/* 01F4 */ sw     $v1, 0x24($sp)
/* 01F8 */ lw     $v1, 0x24($sp)
/* 01FC */ lw     $gp, 0x18($sp)
/* 0200 */ sll    $t2, $v0, 3
/* 0204 */ lbu    $t4, 0x4($v1)
/* 0208 */ lw     $at, GOT_ro($gp)
/* 020C */ andi   $t3, $t2, 0x8
/* 0210 */ andi   $t5, $t4, 0xFFF7
/* 0214 */ lwc1   $f2, %lo(ro_14)($at)
/* 0218 */ or     $t6, $t3, $t5
/* 021C */ lw     $a3, 0x20($sp)
/* 0220 */ sb     $t6, 0x4($v1)
/* 0224 */ lwc1   $f0, 0x8($s0)
/* 0228 */ c.eq.s $f2, $f0
/* 022C */ nop
/* 0230 */ bc1tl  .L294
/* 0234 */ lw     $ra, 0x1C($sp)
/* 0238 */ lw     $at, GOT_ro($gp)
/* 023C */ lwc1   $f4, %lo(ro_18)($at)
/* 0240 */ lw     $at, GOT_D_8008C958($gp)
/* 0244 */ lwc1   $f6, 0x0($at)
/* 0248 */ mul.s  $f8, $f4, $f6
/* 024C */ sub.s  $f10, $f0, $f8
/* 0250 */ swc1   $f10, 0x8($s0)
/* 0254 */ lwc1   $f16, 0x8($s0)
/* 0258 */ c.le.s $f16, $f2
/* 025C */ nop
/* 0260 */ bc1fl  .L294
/* 0264 */ lw     $ra, 0x1C($sp)
/* 0268 */ swc1   $f2, 0x8($s0)
/* 026C */ lw     $t9, GOT_bitTableSet($gp)
/* 0270 */ lh     $a0, 0x1E($a3)
/* 0274 */ or     $a1, $zero, $zero
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lh     $t7, 0x6($s0)
/* 0284 */ lw     $gp, 0x18($sp)
/* 0288 */ ori    $t8, $t7, 0x4000
/* 028C */ sh     $t8, 0x6($s0)
.L290:
/* 0290 */ lw     $ra, 0x1C($sp)
.L294:
/* 0294 */ lw     $s0, 0x14($sp)
/* 0298 */ addiu  $sp, $sp, 0x28
/* 029C */ jr     $ra
/* 02A0 */ nop

# export 2
glabel DR_LightBeam_update
/* 02A4 */ sw     $a0, 0x0($sp)
/* 02A8 */ jr     $ra
/* 02AC */ nop

# export 3
glabel DR_LightBeam_print
/* 02B0 */ sw     $a0, 0x0($sp)
/* 02B4 */ sw     $a1, 0x4($sp)
/* 02B8 */ sw     $a2, 0x8($sp)
/* 02BC */ sw     $a3, 0xC($sp)
/* 02C0 */ jr     $ra
/* 02C4 */ nop

# export 4
glabel DR_LightBeam_free
/* 02C8 */ sw     $a0, 0x0($sp)
/* 02CC */ sw     $a1, 0x4($sp)
/* 02D0 */ jr     $ra
/* 02D4 */ nop

# export 5
glabel DR_LightBeam_getModelFlags
/* 02D8 */ sw     $a0, 0x0($sp)
/* 02DC */ or     $v0, $zero, $zero
/* 02E0 */ jr     $ra
/* 02E4 */ nop

# export 6
glabel DR_LightBeam_getStateSize
/* 02E8 */ sw     $a0, 0x0($sp)
/* 02EC */ sw     $a1, 0x4($sp)
/* 02F0 */ addiu  $v0, $zero, 0x8
/* 02F4 */ jr     $ra
/* 02F8 */ nop

# moves its texture (" ScROLL %i "), wraps at 2048
glabel DR_LightBeam_scrollTexture
/* 02FC */ lui    $gp, 0x0
/* 0300 */ ori    $gp, $gp, 0x0
/* 0304 */ nop
/* 0308 */ addiu  $sp, $sp, -0x28
/* 030C */ sw     $ra, 0x1C($sp)
/* 0310 */ sw     $gp, 0x18($sp)
/* 0314 */ sw     $a2, 0x30($sp)
/* 0318 */ or     $a3, $a1, $zero
/* 031C */ lw     $t9, GOT_objFindTexture($gp)
/* 0320 */ addiu  $a1, $a3, -0x1
/* 0324 */ or     $a2, $zero, $zero
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ beqz   $v0, .L37C
/* 0334 */ lw     $gp, 0x18($sp)
/* 0338 */ lw     $t9, GOT_func_80060B20($gp)
/* 033C */ lw     $a0, GOT_ro($gp)
/* 0340 */ lw     $a1, 0x30($sp)
/* 0344 */ sw     $v0, 0x24($sp)
/* 0348 */ jalr   $t9
/* 034C */ addiu  $a0, $a0, %lo(ro_0)
/* 0350 */ lw     $v1, 0x24($sp)
/* 0354 */ lw     $t7, 0x30($sp)
/* 0358 */ lw     $gp, 0x18($sp)
/* 035C */ lh     $t6, 0x8($v1)
/* 0360 */ addu   $t8, $t6, $t7
/* 0364 */ bgez   $t8, .L378
/* 0368 */ andi   $t9, $t8, 0x7FF
/* 036C */ beqz   $t9, .L378
/* 0370 */ nop
/* 0374 */ addiu  $t9, $t9, -0x800
.L378:
/* 0378 */ sh     $t9, 0x8($v1)
.L37C:
/* 037C */ lw     $ra, 0x1C($sp)
/* 0380 */ addiu  $sp, $sp, 0x28
/* 0384 */ jr     $ra
/* 0388 */ nop
/* 038C */ nop

dll_rodata
ro_0:
    .asciz " ScROLL %i "
    .balign 4
ro_C:
    .word 0x38D1B717  # 0.0001f
ro_10:
    .word 0x3C23D70A  # 0.01f
ro_14:
    .word 0x38D1B717  # 0.0001f
ro_18:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
