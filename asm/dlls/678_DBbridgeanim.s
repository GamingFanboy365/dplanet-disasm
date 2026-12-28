# DLL 678 (id 0x81D5): DBbridgeanim (objects: DBbridgeanim)
# text 0x460, rodata 0x40, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBbridgeanim_ctor
dll_dtor   DBbridgeanim_dtor
dll_export DBbridgeanim_setup  # 0
dll_export DBbridgeanim_control  # 1
dll_export DBbridgeanim_update  # 2
dll_export DBbridgeanim_print  # 3
dll_export DBbridgeanim_free  # 4
dll_export DBbridgeanim_getModelFlags  # 5
dll_export DBbridgeanim_getStateSize  # 6
dll_header_end

dll_got
got_import joyGetPressed, 0x10
got_import bitTableSet, 0x14
got_import bitTableGet, 0x18
got_import func_80060B20, 0x1C
got_import D_8008C950, 0x20
got_import objDrawModel, 0x24
got_import objGetGroup, 0x28
dll_gp_relocs
    .word DBbridgeanim_control
    .word DBbridgeanim_print
    .word DBbridgeanim_startBeam
    .word DBbridgeanim_stopBeam
dll_data_relocs
dll_got_end

dll_text

glabel DBbridgeanim_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBbridgeanim_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBbridgeanim_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ sb     $zero, 0x0($v0)
/* 0028 */ sw     $zero, 0x4($v0)
/* 002C */ sb     $zero, 0x8($v0)
/* 0030 */ jr     $ra
/* 0034 */ nop

# export 1
glabel DBbridgeanim_control
/* 0038 */ lui    $gp, 0x0
/* 003C */ ori    $gp, $gp, 0x0
/* 0040 */ nop
/* 0044 */ addiu  $sp, $sp, -0x30
/* 0048 */ sw     $ra, 0x1C($sp)
/* 004C */ sw     $gp, 0x18($sp)
/* 0050 */ sw     $s0, 0x14($sp)
/* 0054 */ or     $a1, $a0, $zero
/* 0058 */ lw     $t6, 0x4C($a1)
/* 005C */ lw     $t9, GOT_joyGetPressed($gp)
/* 0060 */ or     $a0, $zero, $zero
/* 0064 */ sw     $t6, 0x2C($sp)
/* 0068 */ jalr   $t9
/* 006C */ lw     $s0, 0xB8($a1)
/* 0070 */ andi   $t7, $v0, 0x4000
/* 0074 */ beqz   $t7, .L94
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ lw     $t9, GOT_bitTableSet($gp)
/* 0080 */ lw     $t8, 0x2C($sp)
/* 0084 */ addiu  $a1, $zero, 0x1
/* 0088 */ jalr   $t9
/* 008C */ lh     $a0, 0x20($t8)
/* 0090 */ lw     $gp, 0x18($sp)
.L94:
/* 0094 */ lbu    $v0, 0x0($s0)
/* 0098 */ addiu  $at, $zero, 0x1
/* 009C */ beql   $v0, $zero, .LB8
/* 00A0 */ lw     $t9, 0x2C($sp)
/* 00A4 */ beq    $v0, $at, .L114
/* 00A8 */ nop
/* 00AC */ b      .L214
/* 00B0 */ lw     $ra, 0x1C($sp)
/* 00B4 */ lw     $t9, 0x2C($sp)
.LB8:
/* 00B8 */ lh     $a0, 0x20($t9)
/* 00BC */ lw     $t9, GOT_bitTableGet($gp)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ beqz   $v0, .L210
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ lw     $t9, GOT_text($gp)
/* 00D4 */ addiu  $t0, $zero, 0x1
/* 00D8 */ sb     $t0, 0x0($s0)
/* 00DC */ addiu  $t9, $t9, %lo(DBbridgeanim_startBeam)
/* 00E0 */ jalr   $t9
/* 00E4 */ addiu  $a0, $zero, 0x1
/* 00E8 */ lw     $gp, 0x18($sp)
/* 00EC */ addiu  $t1, $zero, 0x1
/* 00F0 */ sw     $zero, 0x4($s0)
/* 00F4 */ sb     $t1, 0x8($s0)
/* 00F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 00FC */ lw     $t2, 0x2C($sp)
/* 0100 */ or     $a1, $zero, $zero
/* 0104 */ jalr   $t9
/* 0108 */ lh     $a0, 0x20($t2)
/* 010C */ b      .L210
/* 0110 */ lw     $gp, 0x18($sp)
.L114:
/* 0114 */ lw     $t9, GOT_func_80060B20($gp)
/* 0118 */ lw     $a0, GOT_ro($gp)
/* 011C */ jalr   $t9
/* 0120 */ addiu  $a0, $a0, %lo(ro_0)
/* 0124 */ lw     $gp, 0x18($sp)
/* 0128 */ addiu  $a0, $zero, 0x82B
/* 012C */ lw     $t9, GOT_bitTableGet($gp)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ beqz   $v0, .L1A8
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ lb     $t3, 0x8($s0)
/* 0144 */ slt    $at, $v0, $t3
/* 0148 */ bnez   $at, .L1A8
/* 014C */ nop
/* 0150 */ lw     $t9, GOT_text($gp)
/* 0154 */ addiu  $a2, $v0, 0x1
/* 0158 */ or     $a0, $a2, $zero
/* 015C */ addiu  $t9, $t9, %lo(DBbridgeanim_startBeam)
/* 0160 */ jalr   $t9
/* 0164 */ sw     $a2, 0x24($sp)
/* 0168 */ lw     $gp, 0x18($sp)
/* 016C */ addiu  $a0, $zero, 0x82B
/* 0170 */ or     $a1, $zero, $zero
/* 0174 */ lw     $t9, GOT_bitTableSet($gp)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $a2, 0x24($sp)
/* 0184 */ lb     $a0, 0x8($s0)
/* 0188 */ lw     $gp, 0x18($sp)
/* 018C */ sw     $zero, 0x4($s0)
/* 0190 */ slt    $at, $a2, $a0
/* 0194 */ beql   $at, $zero, .L1A8
/* 0198 */ sb     $a2, 0x8($s0)
/* 019C */ b      .L1A8
/* 01A0 */ sb     $a0, 0x8($s0)
/* 01A4 */ sb     $a2, 0x8($s0)
.L1A8:
/* 01A8 */ lw     $t5, GOT_D_8008C950($gp)
/* 01AC */ lw     $t4, 0x4($s0)
/* 01B0 */ lb     $a0, 0x8($s0)
/* 01B4 */ lw     $t8, GOT_data($gp)
/* 01B8 */ lbu    $t5, 0x0($t5)
/* 01BC */ sll    $t7, $a0, 2
/* 01C0 */ addiu  $t8, $t8, %lo(data_0)
/* 01C4 */ addu   $t6, $t4, $t5
/* 01C8 */ sw     $t6, 0x4($s0)
/* 01CC */ addu   $t9, $t7, $t8
/* 01D0 */ lw     $t0, 0x0($t9)
/* 01D4 */ slt    $at, $t0, $t6
/* 01D8 */ beql   $at, $zero, .L214
/* 01DC */ lw     $ra, 0x1C($sp)
/* 01E0 */ lw     $t9, GOT_text($gp)
/* 01E4 */ addiu  $t2, $a0, -0x1
/* 01E8 */ sb     $t2, 0x8($s0)
/* 01EC */ addiu  $t9, $t9, %lo(DBbridgeanim_stopBeam)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lb     $t3, 0x8($s0)
/* 01FC */ lw     $gp, 0x18($sp)
/* 0200 */ sw     $zero, 0x4($s0)
/* 0204 */ bnel   $t3, $zero, .L214
/* 0208 */ lw     $ra, 0x1C($sp)
/* 020C */ sb     $zero, 0x0($s0)
.L210:
/* 0210 */ lw     $ra, 0x1C($sp)
.L214:
/* 0214 */ lw     $s0, 0x14($sp)
/* 0218 */ addiu  $sp, $sp, 0x30
/* 021C */ jr     $ra
/* 0220 */ nop

# export 2
glabel DBbridgeanim_update
/* 0224 */ sw     $a0, 0x0($sp)
/* 0228 */ jr     $ra
/* 022C */ nop

# export 3
glabel DBbridgeanim_print
/* 0230 */ lui    $gp, 0x0
/* 0234 */ ori    $gp, $gp, 0x0
/* 0238 */ nop
/* 023C */ addiu  $sp, $sp, -0x28
/* 0240 */ sw     $ra, 0x24($sp)
/* 0244 */ sw     $gp, 0x20($sp)
/* 0248 */ lb     $t6, 0x3F($sp)
/* 024C */ lw     $t7, 0x38($sp)
/* 0250 */ lui    $at, 0x3F80
/* 0254 */ beql   $t6, $zero, .L278
/* 0258 */ lw     $ra, 0x24($sp)
/* 025C */ lw     $t9, GOT_objDrawModel($gp)
/* 0260 */ mtc1   $at, $f18
/* 0264 */ sw     $t7, 0x10($sp)
/* 0268 */ jalr   $t9
/* 026C */ swc1   $f18, 0x14($sp)
/* 0270 */ lw     $gp, 0x20($sp)
/* 0274 */ lw     $ra, 0x24($sp)
.L278:
/* 0278 */ addiu  $sp, $sp, 0x28
/* 027C */ jr     $ra
/* 0280 */ nop

# export 4
glabel DBbridgeanim_free
/* 0284 */ sw     $a0, 0x0($sp)
/* 0288 */ sw     $a1, 0x4($sp)
/* 028C */ jr     $ra
/* 0290 */ nop

# export 5
glabel DBbridgeanim_getModelFlags
/* 0294 */ sw     $a0, 0x0($sp)
/* 0298 */ or     $v0, $zero, $zero
/* 029C */ jr     $ra
/* 02A0 */ nop

# export 6
glabel DBbridgeanim_getStateSize
/* 02A4 */ sw     $a0, 0x0($sp)
/* 02A8 */ sw     $a1, 0x4($sp)
/* 02AC */ addiu  $v0, $zero, 0xC
/* 02B0 */ jr     $ra
/* 02B4 */ nop

# sets the light beam (group 0x2A) with its number to state 5
glabel DBbridgeanim_startBeam
/* 02B8 */ lui    $gp, 0x0
/* 02BC */ ori    $gp, $gp, 0x0
/* 02C0 */ nop
/* 02C4 */ addiu  $sp, $sp, -0x40
/* 02C8 */ sw     $s3, 0x24($sp)
/* 02CC */ or     $s3, $a0, $zero
/* 02D0 */ sw     $ra, 0x2C($sp)
/* 02D4 */ sw     $gp, 0x28($sp)
/* 02D8 */ sw     $s2, 0x20($sp)
/* 02DC */ sw     $s1, 0x1C($sp)
/* 02E0 */ sw     $s0, 0x18($sp)
/* 02E4 */ lw     $t9, GOT_objGetGroup($gp)
/* 02E8 */ addiu  $a0, $zero, 0x2A
/* 02EC */ addiu  $a1, $sp, 0x34
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $t6, 0x34($sp)
/* 02FC */ lw     $gp, 0x28($sp)
/* 0300 */ or     $s2, $v0, $zero
/* 0304 */ blez   $t6, .L370
/* 0308 */ or     $s0, $zero, $zero
/* 030C */ sll    $t7, $s0, 2
.L310:
/* 0310 */ addu   $s1, $s2, $t7
/* 0314 */ lw     $a0, 0x0($s1)
/* 0318 */ or     $a1, $s3, $zero
/* 031C */ lw     $t8, 0x68($a0)
/* 0320 */ lw     $t9, 0x0($t8)
/* 0324 */ lw     $t9, 0x28($t9)
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ beqz   $v0, .L35C
/* 0334 */ lw     $gp, 0x28($sp)
/* 0338 */ lw     $a0, 0x0($s1)
/* 033C */ addiu  $a1, $zero, 0x5
/* 0340 */ lw     $t0, 0x68($a0)
/* 0344 */ lw     $t1, 0x0($t0)
/* 0348 */ lw     $t9, 0x20($t1)
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ lw     $gp, 0x28($sp)
/* 0358 */ lw     $s0, 0x34($sp)
.L35C:
/* 035C */ lw     $t2, 0x34($sp)
/* 0360 */ addiu  $s0, $s0, 0x1
/* 0364 */ slt    $at, $s0, $t2
/* 0368 */ bnel   $at, $zero, .L310
/* 036C */ sll    $t7, $s0, 2
.L370:
/* 0370 */ lw     $ra, 0x2C($sp)
/* 0374 */ lw     $s0, 0x18($sp)
/* 0378 */ lw     $s1, 0x1C($sp)
/* 037C */ lw     $s2, 0x20($sp)
/* 0380 */ lw     $s3, 0x24($sp)
/* 0384 */ jr     $ra
/* 0388 */ addiu  $sp, $sp, 0x40

# sets the light beam (group 0x2A) with its number to state 6
glabel DBbridgeanim_stopBeam
/* 038C */ lui    $gp, 0x0
/* 0390 */ ori    $gp, $gp, 0x0
/* 0394 */ nop
/* 0398 */ addiu  $sp, $sp, -0x40
/* 039C */ sw     $s3, 0x24($sp)
/* 03A0 */ or     $s3, $a0, $zero
/* 03A4 */ sw     $ra, 0x2C($sp)
/* 03A8 */ sw     $gp, 0x28($sp)
/* 03AC */ sw     $s2, 0x20($sp)
/* 03B0 */ sw     $s1, 0x1C($sp)
/* 03B4 */ sw     $s0, 0x18($sp)
/* 03B8 */ lw     $t9, GOT_objGetGroup($gp)
/* 03BC */ addiu  $a0, $zero, 0x2A
/* 03C0 */ addiu  $a1, $sp, 0x34
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $t6, 0x34($sp)
/* 03D0 */ lw     $gp, 0x28($sp)
/* 03D4 */ or     $s2, $v0, $zero
/* 03D8 */ blez   $t6, .L444
/* 03DC */ or     $s0, $zero, $zero
/* 03E0 */ sll    $t7, $s0, 2
.L3E4:
/* 03E4 */ addu   $s1, $s2, $t7
/* 03E8 */ lw     $a0, 0x0($s1)
/* 03EC */ or     $a1, $s3, $zero
/* 03F0 */ lw     $t8, 0x68($a0)
/* 03F4 */ lw     $t9, 0x0($t8)
/* 03F8 */ lw     $t9, 0x28($t9)
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ beqz   $v0, .L430
/* 0408 */ lw     $gp, 0x28($sp)
/* 040C */ lw     $a0, 0x0($s1)
/* 0410 */ addiu  $a1, $zero, 0x6
/* 0414 */ lw     $t0, 0x68($a0)
/* 0418 */ lw     $t1, 0x0($t0)
/* 041C */ lw     $t9, 0x20($t1)
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $gp, 0x28($sp)
/* 042C */ lw     $s0, 0x34($sp)
.L430:
/* 0430 */ lw     $t2, 0x34($sp)
/* 0434 */ addiu  $s0, $s0, 0x1
/* 0438 */ slt    $at, $s0, $t2
/* 043C */ bnel   $at, $zero, .L3E4
/* 0440 */ sll    $t7, $s0, 2
.L444:
/* 0444 */ lw     $ra, 0x2C($sp)
/* 0448 */ lw     $s0, 0x18($sp)
/* 044C */ lw     $s1, 0x1C($sp)
/* 0450 */ lw     $s2, 0x20($sp)
/* 0454 */ lw     $s3, 0x24($sp)
/* 0458 */ jr     $ra
/* 045C */ addiu  $sp, $sp, 0x40

dll_rodata
ro_0:
    .asciz " On "
    .balign 4
    .asciz " Creating Step Number %i "
    .balign 4
    .asciz " Removing Step %i "
    .balign 4
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000226
    .word 0x0000015E
    .word 0x0000015E
    .word 0x0000015E
    .word 0x0000015E
    .word 0x0000015E
    .word 0x0000015E
    .word 0x0000015E
    .word 0x0000015E
    .word 0x0000015E
    .word 0x00000008
    .word 0x00000008
