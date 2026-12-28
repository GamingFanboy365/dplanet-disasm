# DLL 660 (id 0x81C3): DBSpike (objects: DBSpike)
# text 0x440, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBSpike_ctor
dll_dtor   DBSpike_dtor
dll_export DBSpike_setup  # 0
dll_export DBSpike_control  # 1
dll_export DBSpike_update  # 2
dll_export DBSpike_print  # 3
dll_export DBSpike_free  # 4
dll_export DBSpike_getModelFlags  # 5
dll_export DBSpike_getStateSize  # 6
dll_header_end

dll_got
got_import func_8002674C, 0x10
got_import D_8008C950, 0x14
got_import func_80023A18, 0x18
got_import func_800147EC, 0x1C
got_import gDLL_amsfx, 0x20
got_import func_80026128, 0x24
got_import func_80014670, 0x28
got_import func_80025F40, 0x2C
got_import func_80035000, 0x30
dll_gp_relocs
    .word DBSpike_setup
    .word DBSpike_control
    .word DBSpike_update
    .word DBSpike_print
dll_data_relocs
dll_got_end

dll_text

glabel DBSpike_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBSpike_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBSpike_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x28($sp)
/* 0034 */ lb     $t6, 0x18($a1)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ addiu  $t9, $zero, -0x38
/* 0040 */ sll    $t7, $t6, 8
/* 0044 */ sh     $t7, 0x4($a0)
/* 0048 */ lh     $t8, 0x1A($a1)
/* 004C */ sh     $t8, 0x0($a0)
/* 0050 */ sb     $t9, 0x8($v0)
/* 0054 */ lh     $t0, 0x4($a0)
/* 0058 */ sb     $zero, 0x6($v0)
/* 005C */ sb     $zero, 0x7($v0)
/* 0060 */ sh     $t0, 0x4($v0)
/* 0064 */ lw     $t9, GOT_func_8002674C($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $ra, 0x1C($sp)
/* 0078 */ addiu  $sp, $sp, 0x20
/* 007C */ jr     $ra
/* 0080 */ nop

# export 1
glabel DBSpike_control
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x40
/* 0094 */ sw     $s1, 0x2C($sp)
/* 0098 */ or     $s1, $a0, $zero
/* 009C */ sw     $ra, 0x34($sp)
/* 00A0 */ sw     $gp, 0x30($sp)
/* 00A4 */ sw     $s0, 0x28($sp)
/* 00A8 */ lw     $t6, 0x4C($s1)
/* 00AC */ lw     $s0, 0xB8($s1)
/* 00B0 */ or     $a0, $s1, $zero
/* 00B4 */ sw     $t6, 0x38($sp)
/* 00B8 */ lbu    $t7, 0x7($s0)
/* 00BC */ andi   $t8, $t7, 0x1
/* 00C0 */ bnez   $t8, .L228
/* 00C4 */ nop
/* 00C8 */ lh     $v0, 0x4($s0)
/* 00CC */ lh     $v1, 0x4($s1)
/* 00D0 */ beq    $v0, $v1, .LE0
/* 00D4 */ addu   $t9, $v0, $v1
/* 00D8 */ sra    $t0, $t9, 1
/* 00DC */ sh     $t0, 0x4($s1)
.LE0:
/* 00E0 */ lb     $t1, 0xAD($s1)
/* 00E4 */ beqz   $t1, .L124
/* 00E8 */ nop
/* 00EC */ lw     $t3, GOT_D_8008C950($gp)
/* 00F0 */ lb     $t2, 0x8($s0)
/* 00F4 */ lbu    $t3, 0x0($t3)
/* 00F8 */ subu   $t4, $t2, $t3
/* 00FC */ sb     $t4, 0x8($s0)
/* 0100 */ lb     $t5, 0x8($s0)
/* 0104 */ bgez   $t5, .L124
/* 0108 */ nop
/* 010C */ lw     $t9, GOT_func_80023A18($gp)
/* 0110 */ or     $a0, $s1, $zero
/* 0114 */ or     $a1, $zero, $zero
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x30($sp)
.L124:
/* 0124 */ lw     $t9, GOT_func_800147EC($gp)
/* 0128 */ lw     $t6, 0x38($sp)
/* 012C */ jalr   $t9
/* 0130 */ lh     $a0, 0x1E($t6)
/* 0134 */ lbu    $t7, 0x6($s0)
/* 0138 */ lw     $gp, 0x30($sp)
/* 013C */ beql   $v0, $t7, .L318
/* 0140 */ lw     $ra, 0x34($sp)
/* 0144 */ lw     $t9, GOT_func_800147EC($gp)
/* 0148 */ lw     $t8, 0x38($sp)
/* 014C */ jalr   $t9
/* 0150 */ lh     $a0, 0x1E($t8)
/* 0154 */ lw     $gp, 0x30($sp)
/* 0158 */ lbu    $t9, 0x7($s0)
/* 015C */ andi   $a1, $v0, 0xFF
/* 0160 */ lw     $t2, GOT_data($gp)
/* 0164 */ ori    $t0, $t9, 0x1
/* 0168 */ sb     $v0, 0x6($s0)
/* 016C */ sb     $t0, 0x7($s0)
/* 0170 */ sll    $t1, $a1, 1
/* 0174 */ addiu  $t2, $t2, %lo(data_0)
/* 0178 */ addu   $t3, $t1, $t2
/* 017C */ lh     $t4, 0x0($t3)
/* 0180 */ lh     $t5, 0x4($s1)
/* 0184 */ addu   $t6, $t4, $t5
/* 0188 */ beqz   $a1, .L1EC
/* 018C */ sh     $t6, 0x4($s0)
/* 0190 */ lw     $t9, GOT_func_80023A18($gp)
/* 0194 */ or     $a0, $s1, $zero
/* 0198 */ addiu  $a1, $zero, 0x1
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x30($sp)
/* 01A8 */ addiu  $t7, $zero, -0x38
/* 01AC */ sb     $t7, 0x8($s0)
/* 01B0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 01B4 */ sw     $zero, 0x18($sp)
/* 01B8 */ sw     $zero, 0x14($sp)
/* 01BC */ lw     $t8, 0x0($t8)
/* 01C0 */ sw     $zero, 0x10($sp)
/* 01C4 */ or     $a0, $s1, $zero
/* 01C8 */ lw     $t9, 0x0($t8)
/* 01CC */ addiu  $a1, $zero, 0xA2A
/* 01D0 */ addiu  $a2, $zero, 0x7F
/* 01D4 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 01D8 */ or     $a3, $zero, $zero
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ b      .L314
/* 01E8 */ lw     $gp, 0x30($sp)
.L1EC:
/* 01EC */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 01F0 */ sw     $zero, 0x10($sp)
/* 01F4 */ sw     $zero, 0x14($sp)
/* 01F8 */ lw     $t0, 0x0($t0)
/* 01FC */ sw     $zero, 0x18($sp)
/* 0200 */ or     $a0, $s1, $zero
/* 0204 */ lw     $t1, 0x0($t0)
/* 0208 */ addiu  $a1, $zero, 0xA29
/* 020C */ addiu  $a2, $zero, 0x7F
/* 0210 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0214 */ or     $a3, $s0, $zero
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ b      .L314
/* 0224 */ lw     $gp, 0x30($sp)
.L228:
/* 0228 */ lw     $t9, GOT_func_80026128($gp)
/* 022C */ addiu  $a1, $zero, 0x8
/* 0230 */ addiu  $a2, $zero, 0x1
/* 0234 */ jalr   $t9
/* 0238 */ or     $a3, $zero, $zero
/* 023C */ lw     $gp, 0x30($sp)
/* 0240 */ or     $a0, $s1, $zero
/* 0244 */ addiu  $a1, $zero, 0x8
/* 0248 */ lw     $t9, GOT_func_80026128($gp)
/* 024C */ addiu  $a2, $zero, 0x1
/* 0250 */ addiu  $a3, $zero, 0x1
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $gp, 0x30($sp)
/* 0260 */ lbu    $t3, 0x6($s0)
/* 0264 */ lh     $t2, 0x4($s1)
/* 0268 */ lw     $t5, GOT_data($gp)
/* 026C */ sll    $t4, $t3, 1
/* 0270 */ addiu  $t5, $t5, %lo(data_4)
/* 0274 */ addu   $t6, $t4, $t5
/* 0278 */ lh     $t7, 0x0($t6)
/* 027C */ addu   $t8, $t2, $t7
/* 0280 */ sh     $t8, 0x4($s1)
/* 0284 */ lh     $v0, 0x4($s0)
/* 0288 */ lh     $v1, 0x4($s1)
/* 028C */ addiu  $t0, $v0, 0x500
/* 0290 */ slt    $at, $v1, $t0
/* 0294 */ beqz   $at, .L2E0
/* 0298 */ addiu  $t1, $v0, -0x500
/* 029C */ slt    $at, $t1, $v1
/* 02A0 */ beqz   $at, .L2E0
/* 02A4 */ nop
/* 02A8 */ lw     $a0, 0x0($s0)
/* 02AC */ beql   $a0, $zero, .L2D8
/* 02B0 */ lbu    $t4, 0x7($s0)
/* 02B4 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 02B8 */ lw     $t9, 0x0($t9)
/* 02BC */ lw     $t3, 0x0($t9)
/* 02C0 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x30($sp)
/* 02D0 */ sw     $zero, 0x0($s0)
/* 02D4 */ lbu    $t4, 0x7($s0)
.L2D8:
/* 02D8 */ andi   $t5, $t4, 0xFFFE
/* 02DC */ sb     $t5, 0x7($s0)
.L2E0:
/* 02E0 */ lw     $t9, GOT_func_800147EC($gp)
/* 02E4 */ lw     $t6, 0x38($sp)
/* 02E8 */ jalr   $t9
/* 02EC */ lh     $a0, 0x1E($t6)
/* 02F0 */ lbu    $a1, 0x6($s0)
/* 02F4 */ lw     $gp, 0x30($sp)
/* 02F8 */ beql   $v0, $a1, .L318
/* 02FC */ lw     $ra, 0x34($sp)
/* 0300 */ lw     $t9, GOT_func_80014670($gp)
/* 0304 */ lw     $t2, 0x38($sp)
/* 0308 */ jalr   $t9
/* 030C */ lh     $a0, 0x1E($t2)
/* 0310 */ lw     $gp, 0x30($sp)
.L314:
/* 0314 */ lw     $ra, 0x34($sp)
.L318:
/* 0318 */ lw     $s0, 0x28($sp)
/* 031C */ lw     $s1, 0x2C($sp)
/* 0320 */ jr     $ra
/* 0324 */ addiu  $sp, $sp, 0x40

# export 2
glabel DBSpike_update
/* 0328 */ lui    $gp, 0x0
/* 032C */ ori    $gp, $gp, 0x0
/* 0330 */ nop
/* 0334 */ addiu  $sp, $sp, -0x30
/* 0338 */ sw     $ra, 0x2C($sp)
/* 033C */ sw     $gp, 0x28($sp)
/* 0340 */ sw     $a0, 0x30($sp)
/* 0344 */ lw     $t9, GOT_func_80025F40($gp)
/* 0348 */ lw     $a0, 0x30($sp)
/* 034C */ or     $a1, $zero, $zero
/* 0350 */ or     $a2, $zero, $zero
/* 0354 */ jalr   $t9
/* 0358 */ or     $a3, $zero, $zero
/* 035C */ beqz   $v0, .L39C
/* 0360 */ lw     $gp, 0x28($sp)
/* 0364 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0368 */ sw     $zero, 0x10($sp)
/* 036C */ sw     $zero, 0x14($sp)
/* 0370 */ lw     $t6, 0x0($t6)
/* 0374 */ sw     $zero, 0x18($sp)
/* 0378 */ lw     $a0, 0x30($sp)
/* 037C */ lw     $t7, 0x0($t6)
/* 0380 */ addiu  $a1, $zero, 0xA28
/* 0384 */ addiu  $a2, $zero, 0x7F
/* 0388 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 038C */ or     $a3, $zero, $zero
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x28($sp)
.L39C:
/* 039C */ lw     $ra, 0x2C($sp)
/* 03A0 */ addiu  $sp, $sp, 0x30
/* 03A4 */ jr     $ra
/* 03A8 */ nop

# export 3
glabel DBSpike_print
/* 03AC */ lui    $gp, 0x0
/* 03B0 */ ori    $gp, $gp, 0x0
/* 03B4 */ nop
/* 03B8 */ addiu  $sp, $sp, -0x28
/* 03BC */ sw     $ra, 0x24($sp)
/* 03C0 */ sw     $gp, 0x20($sp)
/* 03C4 */ lb     $t6, 0x3F($sp)
/* 03C8 */ lw     $t7, 0x38($sp)
/* 03CC */ lui    $at, 0x3F80
/* 03D0 */ beql   $t6, $zero, .L3F4
/* 03D4 */ lw     $ra, 0x24($sp)
/* 03D8 */ lw     $t9, GOT_func_80035000($gp)
/* 03DC */ mtc1   $at, $f18
/* 03E0 */ sw     $t7, 0x10($sp)
/* 03E4 */ jalr   $t9
/* 03E8 */ swc1   $f18, 0x14($sp)
/* 03EC */ lw     $gp, 0x20($sp)
/* 03F0 */ lw     $ra, 0x24($sp)
.L3F4:
/* 03F4 */ addiu  $sp, $sp, 0x28
/* 03F8 */ jr     $ra
/* 03FC */ nop

# export 4
glabel DBSpike_free
/* 0400 */ sw     $a0, 0x0($sp)
/* 0404 */ sw     $a1, 0x4($sp)
/* 0408 */ jr     $ra
/* 040C */ nop

# export 5
glabel DBSpike_getModelFlags
/* 0410 */ sw     $a0, 0x0($sp)
/* 0414 */ or     $v0, $zero, $zero
/* 0418 */ jr     $ra
/* 041C */ nop

# export 6
glabel DBSpike_getStateSize
/* 0420 */ sw     $a0, 0x0($sp)
/* 0424 */ sw     $a1, 0x4($sp)
/* 0428 */ addiu  $v0, $zero, 0xC
/* 042C */ jr     $ra
/* 0430 */ nop
/* 0434 */ nop
/* 0438 */ nop
/* 043C */ nop

dll_data
data_0:
    .word 0xE0002000
data_4:
    .word 0xFFC00800
    .word 0x00000000
    .word 0x00000000
