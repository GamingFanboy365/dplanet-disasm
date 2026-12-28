# DLL 471 (id 0x8106): ECSH_Creator (objects: ECSH_Creator)
# text 0x380, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   ECSH_Creator_ctor
dll_dtor   ECSH_Creator_dtor
dll_export ECSH_Creator_setup  # 0
dll_export ECSH_Creator_control  # 1
dll_export ECSH_Creator_update  # 2
dll_export ECSH_Creator_print  # 3
dll_export ECSH_Creator_free  # 4
dll_export ECSH_Creator_getModelFlags  # 5
dll_export ECSH_Creator_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import dllLoad, 0x14
got_import gDLL_amsfx, 0x18
got_import dllFree, 0x1C
got_import D_8008C950, 0x20
got_import mmAlloc, 0x24
got_import func_800213EC, 0x28
got_import func_80035000, 0x2C
dll_gp_relocs
    .word ECSH_Creator_control
    .word ECSH_Creator_print
dll_data_relocs
dll_got_end

dll_text

glabel ECSH_Creator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel ECSH_Creator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel ECSH_Creator_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ addiu  $v1, $zero, 0xFF
/* 0020 */ lb     $t6, 0x1E($a1)
/* 0024 */ lw     $v0, 0xB8($a0)
/* 0028 */ sw     $zero, 0xE0($a0)
/* 002C */ sll    $t7, $t6, 8
/* 0030 */ sh     $t7, 0x0($a0)
/* 0034 */ addiu  $t8, $zero, 0x64
/* 0038 */ sh     $t8, 0x0($v0)
/* 003C */ sh     $zero, 0x2($v0)
/* 0040 */ sb     $v1, 0x37($a0)
/* 0044 */ sb     $v1, 0x36($a0)
/* 0048 */ lh     $t9, 0x18($a1)
/* 004C */ addiu  $t0, $zero, 0x2
/* 0050 */ sh     $t0, 0x8($v0)
/* 0054 */ sh     $t9, 0x4($v0)
/* 0058 */ lbu    $t2, 0x20($a1)
/* 005C */ lh     $t1, 0x8($v0)
/* 0060 */ addu   $t3, $t1, $t2
/* 0064 */ sh     $t3, 0x8($v0)
/* 0068 */ jr     $ra
/* 006C */ nop

# export 1
glabel ECSH_Creator_control
/* 0070 */ lui    $gp, 0x0
/* 0074 */ ori    $gp, $gp, 0x0
/* 0078 */ nop
/* 007C */ addiu  $sp, $sp, -0x50
/* 0080 */ sw     $s2, 0x2C($sp)
/* 0084 */ or     $s2, $a0, $zero
/* 0088 */ sw     $ra, 0x34($sp)
/* 008C */ sw     $gp, 0x30($sp)
/* 0090 */ sw     $s1, 0x28($sp)
/* 0094 */ sw     $s0, 0x24($sp)
/* 0098 */ lw     $t6, 0xE0($s2)
/* 009C */ lw     $s1, 0x4C($s2)
/* 00A0 */ lw     $s0, 0xB8($s2)
/* 00A4 */ bnel   $t6, $zero, .L198
/* 00A8 */ lh     $v0, 0x2($s0)
/* 00AC */ lw     $t9, GOT_func_800147EC($gp)
/* 00B0 */ lh     $a0, 0x4($s0)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ beqz   $v0, .L194
/* 00C0 */ lw     $gp, 0x30($sp)
/* 00C4 */ lw     $t9, GOT_dllLoad($gp)
/* 00C8 */ addiu  $a0, $zero, 0x102A
/* 00CC */ addiu  $a1, $zero, 0x1
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ addiu  $t7, $zero, -0x1
/* 00DC */ sw     $v0, 0x3C($sp)
/* 00E0 */ sw     $t7, 0x10($sp)
/* 00E4 */ sw     $zero, 0x14($sp)
/* 00E8 */ lw     $t8, 0x0($v0)
/* 00EC */ lw     $gp, 0x30($sp)
/* 00F0 */ or     $a0, $s2, $zero
/* 00F4 */ lw     $t9, 0x4($t8)
/* 00F8 */ or     $a1, $zero, $zero
/* 00FC */ or     $a2, $zero, $zero
/* 0100 */ jalr   $t9
/* 0104 */ addiu  $a3, $zero, 0x1
/* 0108 */ lw     $t1, 0x3C($sp)
/* 010C */ addiu  $t0, $zero, -0x1
/* 0110 */ sw     $t0, 0x10($sp)
/* 0114 */ sw     $zero, 0x14($sp)
/* 0118 */ lw     $t2, 0x0($t1)
/* 011C */ lw     $gp, 0x30($sp)
/* 0120 */ or     $a0, $s2, $zero
/* 0124 */ lw     $t9, 0x4($t2)
/* 0128 */ addiu  $a1, $zero, 0x1
/* 012C */ or     $a2, $zero, $zero
/* 0130 */ jalr   $t9
/* 0134 */ addiu  $a3, $zero, 0x1
/* 0138 */ lw     $gp, 0x30($sp)
/* 013C */ sw     $zero, 0x10($sp)
/* 0140 */ sw     $zero, 0x14($sp)
/* 0144 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0148 */ sw     $zero, 0x18($sp)
/* 014C */ or     $a0, $zero, $zero
/* 0150 */ lw     $t3, 0x0($t3)
/* 0154 */ addiu  $a1, $zero, 0x303
/* 0158 */ addiu  $a2, $zero, 0x7F
/* 015C */ lw     $t4, 0x0($t3)
/* 0160 */ or     $a3, $zero, $zero
/* 0164 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ lw     $gp, 0x30($sp)
/* 0174 */ lw     $a0, 0x3C($sp)
/* 0178 */ lw     $t9, GOT_dllFree($gp)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x30($sp)
/* 0188 */ addiu  $v1, $zero, 0x1
/* 018C */ sh     $v1, 0x2($s0)
/* 0190 */ sw     $v1, 0xE0($s2)
.L194:
/* 0194 */ lh     $v0, 0x2($s0)
.L198:
/* 0198 */ beql   $v0, $zero, .L1C0
/* 019C */ lh     $t0, 0x0($s0)
/* 01A0 */ lw     $t6, GOT_D_8008C950($gp)
/* 01A4 */ lh     $t5, 0x0($s0)
/* 01A8 */ lbu    $t6, 0x0($t6)
/* 01AC */ multu  $v0, $t6
/* 01B0 */ mflo   $t7
/* 01B4 */ subu   $t8, $t5, $t7
/* 01B8 */ sh     $t8, 0x0($s0)
/* 01BC */ lh     $t0, 0x0($s0)
.L1C0:
/* 01C0 */ bgtzl  $t0, .L2D4
/* 01C4 */ lw     $ra, 0x34($sp)
/* 01C8 */ lw     $t9, GOT_mmAlloc($gp)
/* 01CC */ addiu  $a0, $zero, 0x38
/* 01D0 */ addiu  $a1, $zero, 0xE
/* 01D4 */ jalr   $t9
/* 01D8 */ or     $a2, $zero, $zero
/* 01DC */ lwc1   $f4, 0x8($s1)
/* 01E0 */ lw     $gp, 0x30($sp)
/* 01E4 */ addiu  $t1, $zero, 0x11
/* 01E8 */ swc1   $f4, 0x8($v0)
/* 01EC */ lwc1   $f6, 0xC($s1)
/* 01F0 */ addiu  $t2, $zero, -0x1
/* 01F4 */ addiu  $t5, $zero, 0x3
/* 01F8 */ swc1   $f6, 0xC($v0)
/* 01FC */ lwc1   $f8, 0x10($s1)
/* 0200 */ sh     $t1, 0x0($v0)
/* 0204 */ sw     $t2, 0x14($v0)
/* 0208 */ swc1   $f8, 0x10($v0)
/* 020C */ lbu    $t3, 0x4($s1)
/* 0210 */ addiu  $a3, $zero, -0x1
/* 0214 */ or     $a0, $v0, $zero
/* 0218 */ sb     $t3, 0x4($v0)
/* 021C */ lbu    $t4, 0x5($s1)
/* 0220 */ addiu  $t3, $zero, 0x2
/* 0224 */ addiu  $a1, $zero, 0x5
/* 0228 */ sb     $t4, 0x5($v0)
/* 022C */ lbu    $t9, 0x6($s1)
/* 0230 */ addiu  $t4, $zero, 0xFF
/* 0234 */ sb     $t9, 0x6($v0)
/* 0238 */ lbu    $t6, 0x7($s1)
/* 023C */ sb     $t5, 0x27($v0)
/* 0240 */ sb     $zero, 0x28($v0)
/* 0244 */ sb     $t6, 0x7($v0)
/* 0248 */ lb     $t8, 0x1F($s1)
/* 024C */ lh     $t7, 0x4($s0)
/* 0250 */ sh     $a3, 0x30($v0)
/* 0254 */ ori    $t9, $zero, 0xFFFF
/* 0258 */ addu   $t0, $t7, $t8
/* 025C */ sh     $t0, 0x18($v0)
/* 0260 */ lh     $t1, 0x0($s2)
/* 0264 */ sb     $t3, 0x2B($v0)
/* 0268 */ sh     $zero, 0x20($v0)
/* 026C */ sra    $t2, $t1, 8
/* 0270 */ sb     $t2, 0x2A($v0)
/* 0274 */ sh     $zero, 0x1E($v0)
/* 0278 */ sh     $a3, 0x22($v0)
/* 027C */ sb     $t4, 0x29($v0)
/* 0280 */ sb     $a3, 0x2E($v0)
/* 0284 */ sh     $zero, 0x24($v0)
/* 0288 */ sh     $zero, 0x2C($v0)
/* 028C */ sh     $t9, 0x34($v0)
/* 0290 */ sh     $zero, 0x1A($v0)
/* 0294 */ lh     $t6, 0x8($s0)
/* 0298 */ sb     $t6, 0x32($v0)
/* 029C */ lw     $t9, GOT_func_800213EC($gp)
/* 02A0 */ lw     $t5, 0x30($s2)
/* 02A4 */ lb     $a2, 0xAC($s2)
/* 02A8 */ jalr   $t9
/* 02AC */ sw     $t5, 0x10($sp)
/* 02B0 */ beqz   $v0, .L2C4
/* 02B4 */ lw     $gp, 0x30($sp)
/* 02B8 */ lw     $v1, 0xB8($v0)
/* 02BC */ addiu  $t7, $zero, 0x20
/* 02C0 */ sb     $t7, 0x3B0($v1)
.L2C4:
/* 02C4 */ addiu  $t8, $zero, 0x64
/* 02C8 */ sh     $t8, 0x0($s0)
/* 02CC */ sh     $zero, 0x2($s0)
/* 02D0 */ lw     $ra, 0x34($sp)
.L2D4:
/* 02D4 */ lw     $s0, 0x24($sp)
/* 02D8 */ lw     $s1, 0x28($sp)
/* 02DC */ lw     $s2, 0x2C($sp)
/* 02E0 */ jr     $ra
/* 02E4 */ addiu  $sp, $sp, 0x50

# export 2
glabel ECSH_Creator_update
/* 02E8 */ sw     $a0, 0x0($sp)
/* 02EC */ jr     $ra
/* 02F0 */ nop

# export 3
glabel ECSH_Creator_print
/* 02F4 */ lui    $gp, 0x0
/* 02F8 */ ori    $gp, $gp, 0x0
/* 02FC */ nop
/* 0300 */ addiu  $sp, $sp, -0x28
/* 0304 */ sw     $ra, 0x24($sp)
/* 0308 */ sw     $gp, 0x20($sp)
/* 030C */ lb     $t6, 0x3F($sp)
/* 0310 */ lw     $t7, 0x38($sp)
/* 0314 */ lui    $at, 0x3F80
/* 0318 */ beql   $t6, $zero, .L33C
/* 031C */ lw     $ra, 0x24($sp)
/* 0320 */ lw     $t9, GOT_func_80035000($gp)
/* 0324 */ mtc1   $at, $f18
/* 0328 */ sw     $t7, 0x10($sp)
/* 032C */ jalr   $t9
/* 0330 */ swc1   $f18, 0x14($sp)
/* 0334 */ lw     $gp, 0x20($sp)
/* 0338 */ lw     $ra, 0x24($sp)
.L33C:
/* 033C */ addiu  $sp, $sp, 0x28
/* 0340 */ jr     $ra
/* 0344 */ nop

# export 4
glabel ECSH_Creator_free
/* 0348 */ sw     $a0, 0x0($sp)
/* 034C */ sw     $a1, 0x4($sp)
/* 0350 */ jr     $ra
/* 0354 */ nop

# export 5
glabel ECSH_Creator_getModelFlags
/* 0358 */ sw     $a0, 0x0($sp)
/* 035C */ or     $v0, $zero, $zero
/* 0360 */ jr     $ra
/* 0364 */ nop

# export 6
glabel ECSH_Creator_getStateSize
/* 0368 */ sw     $a0, 0x0($sp)
/* 036C */ sw     $a1, 0x4($sp)
/* 0370 */ addiu  $v0, $zero, 0xA
/* 0374 */ jr     $ra
/* 0378 */ nop
/* 037C */ nop
