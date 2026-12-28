# DLL 663 (id 0x81C6): DBlevelControl (objects: DBlevelControl)
# text 0x3F0, rodata 0x30, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBlevelControl_ctor
dll_dtor   DBlevelControl_dtor
dll_export DBlevelControl_setup  # 0
dll_export DBlevelControl_control  # 1
dll_export DBlevelControl_update  # 2
dll_export DBlevelControl_print  # 3
dll_export DBlevelControl_free  # 4
dll_export DBlevelControl_getModelFlags  # 5
dll_export DBlevelControl_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80030EF0, 0x14
got_import func_80014670, 0x18
got_import gDLL_amsfx, 0x1C
got_import gDLL_gameplay, 0x20
got_import func_80023914, 0x24
got_import func_80031080, 0x28
dll_gp_relocs
    .word DBlevelControl_setup
    .word DBlevelControl_control
    .word DBlevelControl_free
dll_data_relocs
dll_got_end

dll_text

glabel DBlevelControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBlevelControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBlevelControl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x24($sp)
/* 002C */ sw     $gp, 0x20($sp)
/* 0030 */ sw     $s2, 0x1C($sp)
/* 0034 */ sw     $s1, 0x18($sp)
/* 0038 */ sw     $s0, 0x14($sp)
/* 003C */ sw     $a0, 0x28($sp)
/* 0040 */ sw     $a1, 0x2C($sp)
/* 0044 */ sw     $a2, 0x30($sp)
/* 0048 */ lw     $t6, 0x28($sp)
/* 004C */ lw     $s0, GOT_data($gp)
/* 0050 */ lw     $s2, GOT_data($gp)
/* 0054 */ lw     $s1, 0xB8($t6)
/* 0058 */ addiu  $t7, $zero, 0xA
/* 005C */ addiu  $t8, $zero, 0x1
/* 0060 */ addiu  $s0, $s0, %lo(data_8)
/* 0064 */ addiu  $s2, $s2, %lo(data_C+2)
/* 0068 */ sb     $zero, 0x1($s1)
/* 006C */ sb     $zero, 0x2($s1)
/* 0070 */ sb     $t7, 0x3($s1)
/* 0074 */ sb     $t8, 0x0($s1)
.L78:
/* 0078 */ lw     $t9, GOT_func_800147EC($gp)
/* 007C */ lh     $a0, 0x0($s0)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ beqz   $v0, .L9C
/* 008C */ lw     $gp, 0x20($sp)
/* 0090 */ lbu    $t9, 0x2($s1)
/* 0094 */ addiu  $t0, $t9, 0x1
/* 0098 */ sb     $t0, 0x2($s1)
.L9C:
/* 009C */ addiu  $s0, $s0, 0x2
/* 00A0 */ bne    $s0, $s2, .L78
/* 00A4 */ nop
/* 00A8 */ lw     $a0, 0x28($sp)
/* 00AC */ addiu  $a1, $zero, 0x34
/* 00B0 */ lhu    $t2, 0xB0($a0)
/* 00B4 */ ori    $t3, $t2, 0x6000
/* 00B8 */ sh     $t3, 0xB0($a0)
/* 00BC */ lw     $t9, GOT_func_80030EF0($gp)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ lw     $ra, 0x24($sp)
/* 00D0 */ lw     $s0, 0x14($sp)
/* 00D4 */ lw     $s1, 0x18($sp)
/* 00D8 */ lw     $s2, 0x1C($sp)
/* 00DC */ jr     $ra
/* 00E0 */ addiu  $sp, $sp, 0x28

# export 1
glabel DBlevelControl_control
/* 00E4 */ lui    $gp, 0x0
/* 00E8 */ ori    $gp, $gp, 0x0
/* 00EC */ nop
/* 00F0 */ addiu  $sp, $sp, -0x30
/* 00F4 */ sw     $ra, 0x2C($sp)
/* 00F8 */ sw     $gp, 0x28($sp)
/* 00FC */ sw     $s3, 0x24($sp)
/* 0100 */ sw     $s2, 0x20($sp)
/* 0104 */ sw     $s1, 0x1C($sp)
/* 0108 */ sw     $s0, 0x18($sp)
/* 010C */ sw     $a0, 0x30($sp)
/* 0110 */ lw     $t9, GOT_func_800147EC($gp)
/* 0114 */ lw     $t6, 0x30($sp)
/* 0118 */ addiu  $a0, $zero, 0x3C4
/* 011C */ jalr   $t9
/* 0120 */ lw     $s2, 0xB8($t6)
/* 0124 */ beqz   $v0, .L1D4
/* 0128 */ lw     $gp, 0x28($sp)
/* 012C */ lw     $s0, GOT_data($gp)
/* 0130 */ lw     $s3, GOT_data($gp)
/* 0134 */ or     $s1, $zero, $zero
/* 0138 */ addiu  $s0, $s0, %lo(data_18)
/* 013C */ addiu  $s3, $s3, %lo(data_1C+2)
.L140:
/* 0140 */ lw     $t9, GOT_func_800147EC($gp)
/* 0144 */ lh     $a0, 0x0($s0)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ addiu  $s0, $s0, 0x2
/* 0154 */ lw     $gp, 0x28($sp)
/* 0158 */ bne    $s0, $s3, .L140
/* 015C */ addu   $s1, $s1, $v0
/* 0160 */ lbu    $v0, 0x1($s2)
/* 0164 */ slt    $at, $v0, $s1
/* 0168 */ beqz   $at, .L1D4
/* 016C */ nop
/* 0170 */ lw     $t8, GOT_data($gp)
/* 0174 */ sll    $t7, $v0, 1
/* 0178 */ addiu  $a1, $zero, 0x1
/* 017C */ addiu  $t8, $t8, %lo(data_0)
/* 0180 */ addu   $t9, $t7, $t8
/* 0184 */ lh     $a0, 0x0($t9)
/* 0188 */ lw     $t9, GOT_func_80014670($gp)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x28($sp)
/* 0198 */ addiu  $a0, $zero, 0x3C4
/* 019C */ or     $a1, $zero, $zero
/* 01A0 */ lw     $t9, GOT_func_80014670($gp)
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lbu    $t0, 0x1($s2)
/* 01B0 */ lw     $gp, 0x28($sp)
/* 01B4 */ addiu  $a0, $zero, 0x4B2
/* 01B8 */ addiu  $t1, $t0, 0x1
/* 01BC */ sb     $t1, 0x1($s2)
/* 01C0 */ lw     $t9, GOT_func_80014670($gp)
/* 01C4 */ andi   $a1, $t1, 0xFF
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x28($sp)
.L1D4:
/* 01D4 */ lw     $t9, GOT_func_800147EC($gp)
/* 01D8 */ addiu  $a0, $zero, 0x412
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ beqz   $v0, .L238
/* 01E8 */ lw     $gp, 0x28($sp)
/* 01EC */ lbu    $t2, 0x2($s2)
/* 01F0 */ lw     $t4, GOT_data($gp)
/* 01F4 */ lw     $t9, GOT_func_80014670($gp)
/* 01F8 */ sll    $t3, $t2, 1
/* 01FC */ addiu  $t4, $t4, %lo(data_10)
/* 0200 */ addu   $t5, $t3, $t4
/* 0204 */ lh     $a0, 0x0($t5)
/* 0208 */ jalr   $t9
/* 020C */ addiu  $a1, $zero, 0x1
/* 0210 */ lw     $gp, 0x28($sp)
/* 0214 */ addiu  $a0, $zero, 0x412
/* 0218 */ or     $a1, $zero, $zero
/* 021C */ lw     $t9, GOT_func_80014670($gp)
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lbu    $t6, 0x2($s2)
/* 022C */ lw     $gp, 0x28($sp)
/* 0230 */ addiu  $t7, $t6, 0x1
/* 0234 */ sb     $t7, 0x2($s2)
.L238:
/* 0238 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 023C */ lw     $t8, 0x0($t8)
/* 0240 */ lw     $t9, 0x0($t8)
/* 0244 */ lw     $t9, 0x4C($t9)  # gDLL_amsfx[18]
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x28($sp)
/* 0254 */ lbu    $t0, 0x0($s2)
/* 0258 */ lw     $s0, GOT_data($gp)
/* 025C */ lw     $t9, GOT_func_800147EC($gp)
/* 0260 */ sll    $t1, $t0, 1
/* 0264 */ addiu  $s0, $s0, %lo(data_20)
/* 0268 */ addu   $t2, $s0, $t1
/* 026C */ jalr   $t9
/* 0270 */ lh     $a0, -0x2($t2)
/* 0274 */ beqz   $v0, .L2A8
/* 0278 */ lw     $gp, 0x28($sp)
.L27C:
/* 027C */ lbu    $t3, 0x0($s2)
/* 0280 */ addiu  $t4, $t3, 0x1
/* 0284 */ sb     $t4, 0x0($s2)
/* 0288 */ lw     $t9, GOT_func_800147EC($gp)
/* 028C */ andi   $t5, $t4, 0xFF
/* 0290 */ sll    $t6, $t5, 1
/* 0294 */ addu   $t7, $s0, $t6
/* 0298 */ jalr   $t9
/* 029C */ lh     $a0, -0x2($t7)
/* 02A0 */ bnez   $v0, .L27C
/* 02A4 */ lw     $gp, 0x28($sp)
.L2A8:
/* 02A8 */ lw     $s0, GOT_gDLL_gameplay($gp)
/* 02AC */ lw     $t8, 0x30($sp)
/* 02B0 */ lw     $t9, 0x0($s0)
/* 02B4 */ lb     $a0, 0xAC($t8)
/* 02B8 */ lw     $t0, 0x0($t9)
/* 02BC */ lw     $t9, 0x40($t0)  # gDLL_gameplay[15]
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lbu    $a1, 0x0($s2)
/* 02CC */ lw     $gp, 0x28($sp)
/* 02D0 */ beq    $a1, $v0, .L2F8
/* 02D4 */ nop
/* 02D8 */ lw     $t2, 0x0($s0)
/* 02DC */ lw     $t1, 0x30($sp)
/* 02E0 */ lw     $t3, 0x0($t2)
/* 02E4 */ lb     $a0, 0xAC($t1)
/* 02E8 */ lw     $t9, 0x44($t3)  # gDLL_gameplay[16]
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x28($sp)
.L2F8:
/* 02F8 */ lw     $t9, GOT_func_80023914($gp)
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $t4, 0x68($v0)
/* 0308 */ lw     $gp, 0x28($sp)
/* 030C */ or     $a0, $v0, $zero
/* 0310 */ lw     $t5, 0x0($t4)
/* 0314 */ addiu  $a1, $zero, 0x2
/* 0318 */ lw     $t9, 0x9C($t5)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ beqz   $v0, .L344
/* 0328 */ lw     $gp, 0x28($sp)
/* 032C */ lw     $t9, GOT_func_80014670($gp)
/* 0330 */ addiu  $a0, $zero, 0x21F
/* 0334 */ addiu  $a1, $zero, 0x1
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $gp, 0x28($sp)
.L344:
/* 0344 */ lw     $ra, 0x2C($sp)
/* 0348 */ lw     $s0, 0x18($sp)
/* 034C */ lw     $s1, 0x1C($sp)
/* 0350 */ lw     $s2, 0x20($sp)
/* 0354 */ lw     $s3, 0x24($sp)
/* 0358 */ jr     $ra
/* 035C */ addiu  $sp, $sp, 0x30

# export 2
glabel DBlevelControl_update
/* 0360 */ sw     $a0, 0x0($sp)
/* 0364 */ jr     $ra
/* 0368 */ nop

# export 3
glabel DBlevelControl_print
/* 036C */ sw     $a0, 0x0($sp)
/* 0370 */ sw     $a1, 0x4($sp)
/* 0374 */ sw     $a2, 0x8($sp)
/* 0378 */ sw     $a3, 0xC($sp)
/* 037C */ jr     $ra
/* 0380 */ nop

# export 4
glabel DBlevelControl_free
/* 0384 */ lui    $gp, 0x0
/* 0388 */ ori    $gp, $gp, 0x0
/* 038C */ nop
/* 0390 */ addiu  $sp, $sp, -0x20
/* 0394 */ sw     $ra, 0x1C($sp)
/* 0398 */ sw     $gp, 0x18($sp)
/* 039C */ sw     $a1, 0x24($sp)
/* 03A0 */ lw     $t9, GOT_func_80031080($gp)
/* 03A4 */ addiu  $a1, $zero, 0x34
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ lw     $gp, 0x18($sp)
/* 03B4 */ lw     $ra, 0x1C($sp)
/* 03B8 */ addiu  $sp, $sp, 0x20
/* 03BC */ jr     $ra
/* 03C0 */ nop

# export 5
glabel DBlevelControl_getModelFlags
/* 03C4 */ sw     $a0, 0x0($sp)
/* 03C8 */ or     $v0, $zero, $zero
/* 03CC */ jr     $ra
/* 03D0 */ nop

# export 6
glabel DBlevelControl_getStateSize
/* 03D4 */ sw     $a0, 0x0($sp)
/* 03D8 */ sw     $a1, 0x4($sp)
/* 03DC */ addiu  $v0, $zero, 0x4
/* 03E0 */ jr     $ra
/* 03E4 */ nop
/* 03E8 */ nop
/* 03EC */ nop

dll_rodata
ro_0:
    .asciz " NO EGGS %i "
    .balign 4
    .asciz "Flood Level  %i "
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x039C039D
    .word 0x039E0000
data_8:
    .word 0x040C040D
data_C:
    .word 0x040E0000
data_10:
    .word 0x04130414
    .word 0x04150000
data_18:
    .word 0x03C503C6
data_1C:
    .word 0x03C70000
data_20:
    .word 0x04E9063C
    .word 0x063D0000
    .word 0x00000000
    .word 0x00000000
