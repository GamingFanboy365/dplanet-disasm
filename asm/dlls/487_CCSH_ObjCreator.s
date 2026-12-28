# DLL 487 (id 0x8116): CCSH_ObjCreator (objects: CCSH_ObjCreator)
# text 0x3A0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCSH_ObjCreator_ctor
dll_dtor   CCSH_ObjCreator_dtor
dll_export CCSH_ObjCreator_setup  # 0
dll_export CCSH_ObjCreator_control  # 1
dll_export CCSH_ObjCreator_update  # 2
dll_export CCSH_ObjCreator_print  # 3
dll_export CCSH_ObjCreator_free  # 4
dll_export CCSH_ObjCreator_getModelFlags  # 5
dll_export CCSH_ObjCreator_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import dllLoad, 0x14
got_import D_8008C9A4, 0x18
got_import dllFree, 0x1C
got_import D_8008C950, 0x20
got_import func_800233F4, 0x24
got_import func_800213EC, 0x28
got_import func_80035000, 0x2C
dll_gp_relocs
    .word CCSH_ObjCreator_control
    .word CCSH_ObjCreator_print
dll_data_relocs
dll_got_end

dll_text

glabel CCSH_ObjCreator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCSH_ObjCreator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCSH_ObjCreator_setup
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
/* 0048 */ jr     $ra
/* 004C */ nop

# export 1
glabel CCSH_ObjCreator_control
/* 0050 */ lui    $gp, 0x0
/* 0054 */ ori    $gp, $gp, 0x0
/* 0058 */ nop
/* 005C */ addiu  $sp, $sp, -0x40
/* 0060 */ sw     $s1, 0x2C($sp)
/* 0064 */ or     $s1, $a0, $zero
/* 0068 */ sw     $ra, 0x3C($sp)
/* 006C */ sw     $gp, 0x38($sp)
/* 0070 */ sw     $s3, 0x34($sp)
/* 0074 */ sw     $s2, 0x30($sp)
/* 0078 */ sw     $s0, 0x28($sp)
/* 007C */ lw     $t9, GOT_func_800147EC($gp)
/* 0080 */ lw     $s2, 0x4C($s1)
/* 0084 */ lw     $s3, 0xB8($s1)
/* 0088 */ jalr   $t9
/* 008C */ addiu  $a0, $zero, 0x5B9
/* 0090 */ beqz   $v0, .LB8
/* 0094 */ lw     $gp, 0x38($sp)
/* 0098 */ sw     $zero, 0xE0($s1)
/* 009C */ addiu  $t6, $zero, 0x64
/* 00A0 */ addiu  $v0, $zero, 0xFF
/* 00A4 */ sh     $t6, 0x0($s3)
/* 00A8 */ sh     $zero, 0x2($s3)
/* 00AC */ sb     $v0, 0x37($s1)
/* 00B0 */ b      .L2EC
/* 00B4 */ sb     $v0, 0x36($s1)
.LB8:
/* 00B8 */ lw     $t7, 0xE0($s1)
/* 00BC */ bnel   $t7, $zero, .L1B0
/* 00C0 */ lh     $v0, 0x2($s3)
/* 00C4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00C8 */ lb     $a0, 0x1F($s2)
/* 00CC */ jalr   $t9
/* 00D0 */ addiu  $a0, $a0, 0x1CD
/* 00D4 */ beqz   $v0, .L1AC
/* 00D8 */ lw     $gp, 0x38($sp)
/* 00DC */ lw     $t9, GOT_dllLoad($gp)
/* 00E0 */ addiu  $a0, $zero, 0x102A
/* 00E4 */ addiu  $a1, $zero, 0x1
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ addiu  $t8, $zero, -0x1
/* 00F4 */ sw     $t8, 0x10($sp)
/* 00F8 */ sw     $zero, 0x14($sp)
/* 00FC */ lw     $t9, 0x0($v0)
/* 0100 */ lw     $gp, 0x38($sp)
/* 0104 */ or     $s0, $v0, $zero
/* 0108 */ lw     $t9, 0x4($t9)
/* 010C */ or     $a0, $s1, $zero
/* 0110 */ or     $a1, $zero, $zero
/* 0114 */ or     $a2, $zero, $zero
/* 0118 */ jalr   $t9
/* 011C */ addiu  $a3, $zero, 0x1
/* 0120 */ addiu  $t0, $zero, -0x1
/* 0124 */ sw     $t0, 0x10($sp)
/* 0128 */ sw     $zero, 0x14($sp)
/* 012C */ lw     $t1, 0x0($s0)
/* 0130 */ lw     $gp, 0x38($sp)
/* 0134 */ or     $a0, $s1, $zero
/* 0138 */ lw     $t9, 0x4($t1)
/* 013C */ addiu  $a1, $zero, 0x1
/* 0140 */ or     $a2, $zero, $zero
/* 0144 */ jalr   $t9
/* 0148 */ addiu  $a3, $zero, 0x1
/* 014C */ lw     $gp, 0x38($sp)
/* 0150 */ sw     $zero, 0x10($sp)
/* 0154 */ sw     $zero, 0x14($sp)
/* 0158 */ lw     $t2, GOT_D_8008C9A4($gp)
/* 015C */ sw     $zero, 0x18($sp)
/* 0160 */ or     $a0, $zero, $zero
/* 0164 */ lw     $t2, 0x0($t2)
/* 0168 */ addiu  $a1, $zero, 0x303
/* 016C */ addiu  $a2, $zero, 0x7F
/* 0170 */ lw     $t3, 0x0($t2)
/* 0174 */ or     $a3, $zero, $zero
/* 0178 */ lw     $t9, 0xC($t3)  # D_8008C9A4[2]
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x38($sp)
/* 0188 */ or     $a0, $s0, $zero
/* 018C */ lw     $t9, GOT_dllFree($gp)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x38($sp)
/* 019C */ addiu  $t4, $zero, 0x1
/* 01A0 */ sh     $t4, 0x2($s3)
/* 01A4 */ addiu  $t5, $zero, 0x1
/* 01A8 */ sw     $t5, 0xE0($s1)
.L1AC:
/* 01AC */ lh     $v0, 0x2($s3)
.L1B0:
/* 01B0 */ beql   $v0, $zero, .L1D8
/* 01B4 */ lh     $t1, 0x0($s3)
/* 01B8 */ lw     $t7, GOT_D_8008C950($gp)
/* 01BC */ lh     $t6, 0x0($s3)
/* 01C0 */ lbu    $t7, 0x0($t7)
/* 01C4 */ multu  $v0, $t7
/* 01C8 */ mflo   $t8
/* 01CC */ subu   $t0, $t6, $t8
/* 01D0 */ sh     $t0, 0x0($s3)
/* 01D4 */ lh     $t1, 0x0($s3)
.L1D8:
/* 01D8 */ bgtzl  $t1, .L2F0
/* 01DC */ lw     $ra, 0x3C($sp)
/* 01E0 */ lw     $t9, GOT_func_800233F4($gp)
/* 01E4 */ addiu  $a0, $zero, 0x38
/* 01E8 */ addiu  $a1, $zero, 0x2D0
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lwc1   $f4, 0x8($s2)
/* 01F8 */ lw     $gp, 0x38($sp)
/* 01FC */ addiu  $t5, $zero, 0x1
/* 0200 */ swc1   $f4, 0x8($v0)
/* 0204 */ lwc1   $f6, 0xC($s2)
/* 0208 */ addiu  $t7, $zero, 0x1E7
/* 020C */ addiu  $t6, $zero, -0x1
/* 0210 */ swc1   $f6, 0xC($v0)
/* 0214 */ lwc1   $f8, 0x10($s2)
/* 0218 */ addiu  $t1, $zero, 0x2
/* 021C */ or     $s0, $v0, $zero
/* 0220 */ swc1   $f8, 0x10($v0)
/* 0224 */ lbu    $t2, 0x4($s2)
/* 0228 */ addiu  $a0, $zero, 0x1CE
/* 022C */ sb     $t2, 0x4($v0)
/* 0230 */ lbu    $t3, 0x5($s2)
/* 0234 */ sb     $t3, 0x5($v0)
/* 0238 */ lbu    $t9, 0x6($s2)
/* 023C */ sb     $t9, 0x6($v0)
/* 0240 */ lbu    $t4, 0x7($s2)
/* 0244 */ sb     $t5, 0x27($v0)
/* 0248 */ sh     $t7, 0x18($v0)
/* 024C */ sh     $t6, 0x30($v0)
/* 0250 */ sb     $t4, 0x7($v0)
/* 0254 */ lh     $t8, 0x0($s1)
/* 0258 */ sb     $t1, 0x2B($v0)
/* 025C */ sra    $t0, $t8, 8
/* 0260 */ sb     $t0, 0x2A($v0)
/* 0264 */ lw     $t9, GOT_func_800147EC($gp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $gp, 0x38($sp)
/* 0274 */ beqz   $v0, .L288
/* 0278 */ addiu  $v1, $zero, -0x1
/* 027C */ addiu  $t2, $zero, 0x49
/* 0280 */ b      .L28C
/* 0284 */ sh     $t2, 0x22($s0)
.L288:
/* 0288 */ sh     $v1, 0x22($s0)
.L28C:
/* 028C */ addiu  $v0, $zero, 0xFF
/* 0290 */ sb     $v0, 0x29($s0)
/* 0294 */ sb     $v1, 0x2E($s0)
/* 0298 */ lb     $t3, 0x1F($s2)
/* 029C */ or     $a0, $s0, $zero
/* 02A0 */ addiu  $a1, $zero, 0x5
/* 02A4 */ sb     $t3, 0x32($s0)
/* 02A8 */ lw     $t9, 0x30($s1)
/* 02AC */ lb     $a2, 0xAC($s1)
/* 02B0 */ or     $a3, $v1, $zero
/* 02B4 */ sw     $t9, 0x10($sp)
/* 02B8 */ lw     $t9, GOT_func_800213EC($gp)
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ beqz   $v0, .L2E0
/* 02C8 */ lw     $gp, 0x38($sp)
/* 02CC */ lw     $v1, 0xB8($v0)
/* 02D0 */ addiu  $t4, $zero, 0x20
/* 02D4 */ beql   $v1, $zero, .L2E4
/* 02D8 */ addiu  $t5, $zero, 0x64
/* 02DC */ sb     $t4, 0x3B0($v1)
.L2E0:
/* 02E0 */ addiu  $t5, $zero, 0x64
.L2E4:
/* 02E4 */ sh     $t5, 0x0($s3)
/* 02E8 */ sh     $zero, 0x2($s3)
.L2EC:
/* 02EC */ lw     $ra, 0x3C($sp)
.L2F0:
/* 02F0 */ lw     $s0, 0x28($sp)
/* 02F4 */ lw     $s1, 0x2C($sp)
/* 02F8 */ lw     $s2, 0x30($sp)
/* 02FC */ lw     $s3, 0x34($sp)
/* 0300 */ jr     $ra
/* 0304 */ addiu  $sp, $sp, 0x40

# export 2
glabel CCSH_ObjCreator_update
/* 0308 */ sw     $a0, 0x0($sp)
/* 030C */ jr     $ra
/* 0310 */ nop

# export 3
glabel CCSH_ObjCreator_print
/* 0314 */ lui    $gp, 0x0
/* 0318 */ ori    $gp, $gp, 0x0
/* 031C */ nop
/* 0320 */ addiu  $sp, $sp, -0x28
/* 0324 */ sw     $ra, 0x24($sp)
/* 0328 */ sw     $gp, 0x20($sp)
/* 032C */ lb     $t6, 0x3F($sp)
/* 0330 */ lw     $t7, 0x38($sp)
/* 0334 */ lui    $at, 0x3F80
/* 0338 */ beql   $t6, $zero, .L35C
/* 033C */ lw     $ra, 0x24($sp)
/* 0340 */ lw     $t9, GOT_func_80035000($gp)
/* 0344 */ mtc1   $at, $f18
/* 0348 */ sw     $t7, 0x10($sp)
/* 034C */ jalr   $t9
/* 0350 */ swc1   $f18, 0x14($sp)
/* 0354 */ lw     $gp, 0x20($sp)
/* 0358 */ lw     $ra, 0x24($sp)
.L35C:
/* 035C */ addiu  $sp, $sp, 0x28
/* 0360 */ jr     $ra
/* 0364 */ nop

# export 4
glabel CCSH_ObjCreator_free
/* 0368 */ sw     $a0, 0x0($sp)
/* 036C */ sw     $a1, 0x4($sp)
/* 0370 */ jr     $ra
/* 0374 */ nop

# export 5
glabel CCSH_ObjCreator_getModelFlags
/* 0378 */ sw     $a0, 0x0($sp)
/* 037C */ or     $v0, $zero, $zero
/* 0380 */ jr     $ra
/* 0384 */ nop

# export 6
glabel CCSH_ObjCreator_getStateSize
/* 0388 */ sw     $a0, 0x0($sp)
/* 038C */ sw     $a1, 0x4($sp)
/* 0390 */ addiu  $v0, $zero, 0x4
/* 0394 */ jr     $ra
/* 0398 */ nop
/* 039C */ nop
