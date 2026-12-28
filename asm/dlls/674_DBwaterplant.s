# DLL 674 (id 0x81D1): DBwaterplant (objects: DBwaterplant)
# text 0x450, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DBwaterplant_ctor
dll_dtor   DBwaterplant_dtor
dll_export DBwaterplant_setup  # 0
dll_export DBwaterplant_control  # 1
dll_export DBwaterplant_update  # 2
dll_export DBwaterplant_print  # 3
dll_export DBwaterplant_free  # 4
dll_export DBwaterplant_getModelFlags  # 5
dll_export DBwaterplant_getStateSize  # 6
dll_header_end

dll_got
got_import func_800348A0, 0x10
got_import func_800147EC, 0x14
got_import func_80023D30, 0x18
got_import D_8008C950, 0x1C
got_import func_80016110, 0x20
got_import func_80024108, 0x24
got_import func_80025F40, 0x28
got_import func_80014670, 0x2C
got_import func_80035000, 0x30
dll_gp_relocs
    .word DBwaterplant_setup
    .word DBwaterplant_control
    .word DBwaterplant_update
    .word DBwaterplant_print
dll_data_relocs
dll_got_end

dll_text

glabel DBwaterplant_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBwaterplant_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBwaterplant_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t9, GOT_func_800348A0($gp)
/* 0044 */ lw     $t6, 0xB8($s0)
/* 0048 */ or     $a0, $s0, $zero
/* 004C */ or     $a1, $zero, $zero
/* 0050 */ or     $a2, $zero, $zero
/* 0054 */ jalr   $t9
/* 0058 */ sw     $t6, 0x24($sp)
/* 005C */ beqz   $v0, .L68
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ sw     $zero, 0x0($v0)
.L68:
/* 0068 */ lw     $t9, GOT_func_800147EC($gp)
/* 006C */ lw     $t7, 0x2C($sp)
/* 0070 */ jalr   $t9
/* 0074 */ lh     $a0, 0x1E($t7)
/* 0078 */ beqz   $v0, .LAC
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lw     $t9, 0x24($sp)
/* 0084 */ addiu  $t8, $zero, 0x3
/* 0088 */ or     $a0, $s0, $zero
/* 008C */ sb     $t8, 0x0($t9)
/* 0090 */ lw     $t9, GOT_func_80023D30($gp)
/* 0094 */ or     $a1, $zero, $zero
/* 0098 */ addiu  $a2, $zero, 0x0
/* 009C */ jalr   $t9
/* 00A0 */ or     $a3, $zero, $zero
/* 00A4 */ b      .LD4
/* 00A8 */ lw     $gp, 0x18($sp)
.LAC:
/* 00AC */ lw     $t0, 0x24($sp)
/* 00B0 */ or     $a0, $s0, $zero
/* 00B4 */ or     $a1, $zero, $zero
/* 00B8 */ sb     $zero, 0x0($t0)
/* 00BC */ lw     $t9, GOT_func_80023D30($gp)
/* 00C0 */ lui    $a2, 0x3F80
/* 00C4 */ or     $a3, $zero, $zero
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x18($sp)
.LD4:
/* 00D4 */ lw     $t1, 0x24($sp)
/* 00D8 */ lui    $at, 0x3C80
/* 00DC */ mtc1   $at, $f8
/* 00E0 */ sw     $zero, 0x4($t1)
/* 00E4 */ lw     $t2, 0x2C($sp)
/* 00E8 */ lw     $t4, 0x50($s0)
/* 00EC */ lh     $t3, 0x1C($t2)
/* 00F0 */ lwc1   $f16, 0x4($t4)
/* 00F4 */ mtc1   $t3, $f4
/* 00F8 */ nop
/* 00FC */ cvt.s.w $f6, $f4
/* 0100 */ mul.s  $f10, $f6, $f8
/* 0104 */ nop
/* 0108 */ mul.s  $f18, $f10, $f16
/* 010C */ swc1   $f18, 0x8($s0)
/* 0110 */ lw     $ra, 0x1C($sp)
/* 0114 */ lw     $s0, 0x14($sp)
/* 0118 */ jr     $ra
/* 011C */ addiu  $sp, $sp, 0x28

# export 1
glabel DBwaterplant_control
/* 0120 */ lui    $gp, 0x0
/* 0124 */ ori    $gp, $gp, 0x0
/* 0128 */ nop
/* 012C */ addiu  $sp, $sp, -0x30
/* 0130 */ sw     $ra, 0x1C($sp)
/* 0134 */ sw     $gp, 0x18($sp)
/* 0138 */ lw     $t9, GOT_func_800348A0($gp)
/* 013C */ lw     $v1, 0xB8($a0)
/* 0140 */ lw     $t6, 0x4C($a0)
/* 0144 */ sw     $a0, 0x30($sp)
/* 0148 */ or     $a1, $zero, $zero
/* 014C */ or     $a2, $zero, $zero
/* 0150 */ sw     $v1, 0x2C($sp)
/* 0154 */ jalr   $t9
/* 0158 */ sw     $t6, 0x24($sp)
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ beqz   $v0, .L1A8
/* 0164 */ lw     $v1, 0x2C($sp)
/* 0168 */ lh     $t7, 0x8($v0)
/* 016C */ addiu  $t8, $t7, 0x20
/* 0170 */ sh     $t8, 0x8($v0)
/* 0174 */ lh     $t9, 0x8($v0)
/* 0178 */ slti   $at, $t9, 0x3E1
/* 017C */ bnel   $at, $zero, .L18C
/* 0180 */ lh     $t0, 0xA($v0)
/* 0184 */ sh     $zero, 0x8($v0)
/* 0188 */ lh     $t0, 0xA($v0)
.L18C:
/* 018C */ addiu  $t1, $t0, 0x20
/* 0190 */ sh     $t1, 0xA($v0)
/* 0194 */ lh     $t2, 0xA($v0)
/* 0198 */ slti   $at, $t2, 0x3E1
/* 019C */ bnel   $at, $zero, .L1AC
/* 01A0 */ lbu    $v0, 0x0($v1)
/* 01A4 */ sh     $zero, 0xA($v0)
.L1A8:
/* 01A8 */ lbu    $v0, 0x0($v1)
.L1AC:
/* 01AC */ addiu  $at, $zero, 0x1
/* 01B0 */ beqz   $v0, .L208
/* 01B4 */ nop
/* 01B8 */ beq    $v0, $at, .L26C
/* 01BC */ lw     $t2, 0x30($sp)
/* 01C0 */ addiu  $at, $zero, 0x2
/* 01C4 */ beq    $v0, $at, .L238
/* 01C8 */ lw     $t0, 0x30($sp)
/* 01CC */ addiu  $at, $zero, 0x3
/* 01D0 */ bne    $v0, $at, .L2A4
/* 01D4 */ nop
/* 01D8 */ lw     $t4, GOT_D_8008C950($gp)
/* 01DC */ lw     $t3, 0x4($v1)
/* 01E0 */ addiu  $t9, $zero, 0x1
/* 01E4 */ lbu    $t4, 0x0($t4)
/* 01E8 */ addu   $t5, $t3, $t4
/* 01EC */ sw     $t5, 0x4($v1)
/* 01F0 */ lw     $t7, 0x24($sp)
/* 01F4 */ lh     $t8, 0x1A($t7)
/* 01F8 */ slt    $at, $t5, $t8
/* 01FC */ bnez   $at, .L208
/* 0200 */ nop
/* 0204 */ sb     $t9, 0x0($v1)
.L208:
/* 0208 */ lw     $t9, GOT_func_80016110($gp)
/* 020C */ lh     $a0, 0x2($v1)
/* 0210 */ sw     $v1, 0x2C($sp)
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x18($sp)
/* 0220 */ lw     $v1, 0x2C($sp)
/* 0224 */ lw     $at, GOT_ro($gp)
/* 0228 */ lwc1   $f4, %lo(ro_0)($at)
/* 022C */ mul.s  $f6, $f0, $f4
/* 0230 */ b      .L2A4
/* 0234 */ swc1   $f6, 0x20($sp)
.L238:
/* 0238 */ lw     $at, GOT_ro($gp)
/* 023C */ lwc1   $f0, 0x98($t0)
/* 0240 */ addiu  $t1, $zero, 0x3
/* 0244 */ lwc1   $f8, %lo(ro_4)($at)
/* 0248 */ lui    $at, 0x3E80
/* 024C */ mtc1   $at, $f18
/* 0250 */ mul.s  $f10, $f0, $f8
/* 0254 */ c.lt.s $f0, $f18
/* 0258 */ neg.s  $f16, $f10
/* 025C */ bc1f   .L2A4
/* 0260 */ swc1   $f16, 0x20($sp)
/* 0264 */ b      .L2A4
/* 0268 */ sb     $t1, 0x0($v1)
.L26C:
/* 026C */ lui    $at, 0x3F80
/* 0270 */ mtc1   $at, $f4
/* 0274 */ lw     $at, GOT_ro($gp)
/* 0278 */ lwc1   $f0, 0x98($t2)
/* 027C */ lwc1   $f8, %lo(ro_8)($at)
/* 0280 */ sub.s  $f6, $f4, $f0
/* 0284 */ lw     $at, GOT_ro($gp)
/* 0288 */ lwc1   $f16, %lo(ro_C)($at)
/* 028C */ mul.s  $f10, $f6, $f8
/* 0290 */ c.lt.s $f16, $f0
/* 0294 */ nop
/* 0298 */ bc1f   .L2A4
/* 029C */ swc1   $f10, 0x20($sp)
/* 02A0 */ sb     $zero, 0x0($v1)
.L2A4:
/* 02A4 */ lw     $t4, GOT_D_8008C950($gp)
/* 02A8 */ lh     $t3, 0x2($v1)
/* 02AC */ lw     $t6, GOT_D_8008C950($gp)
/* 02B0 */ lbu    $t4, 0x0($t4)
/* 02B4 */ lui    $at, 0x4F80
/* 02B8 */ sll    $t5, $t4, 9
/* 02BC */ addu   $t7, $t3, $t5
/* 02C0 */ sh     $t7, 0x2($v1)
/* 02C4 */ lbu    $t6, 0x0($t6)
/* 02C8 */ lw     $a1, 0x20($sp)
/* 02CC */ lw     $a0, 0x30($sp)
/* 02D0 */ mtc1   $t6, $f18
/* 02D4 */ bgez   $t6, .L2E8
/* 02D8 */ cvt.s.w $f18, $f18
/* 02DC */ mtc1   $at, $f4
/* 02E0 */ nop
/* 02E4 */ add.s  $f18, $f18, $f4
.L2E8:
/* 02E8 */ lw     $t9, GOT_func_80024108($gp)
/* 02EC */ mfc1   $a2, $f18
/* 02F0 */ or     $a3, $zero, $zero
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ lw     $gp, 0x18($sp)
/* 0300 */ lw     $ra, 0x1C($sp)
/* 0304 */ addiu  $sp, $sp, 0x30
/* 0308 */ jr     $ra
/* 030C */ nop

# export 2
glabel DBwaterplant_update
/* 0310 */ lui    $gp, 0x0
/* 0314 */ ori    $gp, $gp, 0x0
/* 0318 */ nop
/* 031C */ addiu  $sp, $sp, -0x30
/* 0320 */ sw     $ra, 0x1C($sp)
/* 0324 */ sw     $gp, 0x18($sp)
/* 0328 */ lw     $t6, 0x4C($a0)
/* 032C */ lw     $t9, GOT_func_80025F40($gp)
/* 0330 */ or     $a1, $zero, $zero
/* 0334 */ sw     $t6, 0x28($sp)
/* 0338 */ lw     $t7, 0xB8($a0)
/* 033C */ or     $a2, $zero, $zero
/* 0340 */ or     $a3, $zero, $zero
/* 0344 */ jalr   $t9
/* 0348 */ sw     $t7, 0x24($sp)
/* 034C */ beqz   $v0, .L3AC
/* 0350 */ lw     $gp, 0x18($sp)
/* 0354 */ lw     $t8, 0x24($sp)
/* 0358 */ lbu    $t9, 0x0($t8)
/* 035C */ slti   $at, $t9, 0x2
/* 0360 */ beql   $at, $zero, .L3B0
/* 0364 */ lw     $ra, 0x1C($sp)
/* 0368 */ lw     $t9, GOT_func_80014670($gp)
/* 036C */ lw     $t0, 0x28($sp)
/* 0370 */ addiu  $a1, $zero, 0x1
/* 0374 */ jalr   $t9
/* 0378 */ lh     $a0, 0x1E($t0)
/* 037C */ lw     $gp, 0x18($sp)
/* 0380 */ lw     $t1, 0x28($sp)
/* 0384 */ addiu  $a1, $zero, 0x1
/* 0388 */ lw     $t9, GOT_func_80014670($gp)
/* 038C */ lh     $a0, 0x20($t1)
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $t2, 0x24($sp)
/* 039C */ lw     $gp, 0x18($sp)
/* 03A0 */ addiu  $t3, $zero, 0x2
/* 03A4 */ sw     $zero, 0x4($t2)
/* 03A8 */ sb     $t3, 0x0($t2)
.L3AC:
/* 03AC */ lw     $ra, 0x1C($sp)
.L3B0:
/* 03B0 */ addiu  $sp, $sp, 0x30
/* 03B4 */ jr     $ra
/* 03B8 */ nop

# export 3
glabel DBwaterplant_print
/* 03BC */ lui    $gp, 0x0
/* 03C0 */ ori    $gp, $gp, 0x0
/* 03C4 */ nop
/* 03C8 */ addiu  $sp, $sp, -0x28
/* 03CC */ sw     $ra, 0x24($sp)
/* 03D0 */ sw     $gp, 0x20($sp)
/* 03D4 */ lb     $t6, 0x3F($sp)
/* 03D8 */ lw     $t7, 0x38($sp)
/* 03DC */ lui    $at, 0x3F80
/* 03E0 */ beql   $t6, $zero, .L404
/* 03E4 */ lw     $ra, 0x24($sp)
/* 03E8 */ lw     $t9, GOT_func_80035000($gp)
/* 03EC */ mtc1   $at, $f18
/* 03F0 */ sw     $t7, 0x10($sp)
/* 03F4 */ jalr   $t9
/* 03F8 */ swc1   $f18, 0x14($sp)
/* 03FC */ lw     $gp, 0x20($sp)
/* 0400 */ lw     $ra, 0x24($sp)
.L404:
/* 0404 */ addiu  $sp, $sp, 0x28
/* 0408 */ jr     $ra
/* 040C */ nop

# export 4
glabel DBwaterplant_free
/* 0410 */ sw     $a0, 0x0($sp)
/* 0414 */ sw     $a1, 0x4($sp)
/* 0418 */ jr     $ra
/* 041C */ nop

# export 5
glabel DBwaterplant_getModelFlags
/* 0420 */ sw     $a0, 0x0($sp)
/* 0424 */ or     $v0, $zero, $zero
/* 0428 */ jr     $ra
/* 042C */ nop

# export 6
glabel DBwaterplant_getStateSize
/* 0430 */ sw     $a0, 0x0($sp)
/* 0434 */ sw     $a1, 0x4($sp)
/* 0438 */ addiu  $v0, $zero, 0x8
/* 043C */ jr     $ra
/* 0440 */ nop
/* 0444 */ nop
/* 0448 */ nop
/* 044C */ nop

dll_rodata
ro_0:
    .word 0x3BA3D70A  # 0.005f
ro_4:
    .word 0x3C23D70A  # 0.01f
ro_8:
    .word 0x3BA3D70A  # 0.005f
ro_C:
    .word 0x3F733333  # 0.95f
