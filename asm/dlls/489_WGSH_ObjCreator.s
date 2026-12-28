# DLL 489 (id 0x8118): WGSH_ObjCreator (objects: WGSH_ObjCreator)
# text 0x330, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WGSH_ObjCreator_ctor
dll_dtor   WGSH_ObjCreator_dtor
dll_export WGSH_ObjCreator_setup  # 0
dll_export WGSH_ObjCreator_control  # 1
dll_export WGSH_ObjCreator_update  # 2
dll_export WGSH_ObjCreator_print  # 3
dll_export WGSH_ObjCreator_free  # 4
dll_export WGSH_ObjCreator_getModelFlags  # 5
dll_export WGSH_ObjCreator_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import dllLoad, 0x14
got_import gDLL_amsfx, 0x18
got_import dllFree, 0x1C
got_import D_8008C950, 0x20
got_import func_800233F4, 0x24
got_import func_800213EC, 0x28
got_import func_80035000, 0x2C
dll_gp_relocs
    .word WGSH_ObjCreator_control
    .word WGSH_ObjCreator_print
dll_data_relocs
dll_got_end

dll_text

glabel WGSH_ObjCreator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WGSH_ObjCreator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WGSH_ObjCreator_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ addiu  $v1, $zero, 0xFF
/* 0020 */ lb     $t6, 0x1E($a1)
/* 0024 */ lw     $v0, 0xB8($a0)
/* 0028 */ sw     $zero, 0xE0($a0)
/* 002C */ sll    $t7, $t6, 8
/* 0030 */ sh     $t7, 0x0($a0)
/* 0034 */ addiu  $t8, $zero, 0x64
/* 0038 */ sh     $t8, 0x4($v0)
/* 003C */ sh     $zero, 0x6($v0)
/* 0040 */ sw     $zero, 0x0($v0)
/* 0044 */ sb     $v1, 0x37($a0)
/* 0048 */ sb     $v1, 0x36($a0)
/* 004C */ jr     $ra
/* 0050 */ nop

# export 1
glabel WGSH_ObjCreator_control
/* 0054 */ lui    $gp, 0x0
/* 0058 */ ori    $gp, $gp, 0x0
/* 005C */ nop
/* 0060 */ addiu  $sp, $sp, -0x48
/* 0064 */ sw     $s0, 0x24($sp)
/* 0068 */ or     $s0, $a0, $zero
/* 006C */ sw     $ra, 0x34($sp)
/* 0070 */ sw     $gp, 0x30($sp)
/* 0074 */ sw     $s2, 0x2C($sp)
/* 0078 */ sw     $s1, 0x28($sp)
/* 007C */ lw     $t6, 0xE0($s0)
/* 0080 */ lw     $s1, 0x4C($s0)
/* 0084 */ lw     $s2, 0xB8($s0)
/* 0088 */ beql   $t6, $zero, .LB0
/* 008C */ lw     $t7, 0xE0($s0)
/* 0090 */ lw     $t9, GOT_func_800147EC($gp)
/* 0094 */ addiu  $a0, $zero, 0x1D4
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ beqz   $v0, .LAC
/* 00A4 */ lw     $gp, 0x30($sp)
/* 00A8 */ sw     $zero, 0xE0($s0)
.LAC:
/* 00AC */ lw     $t7, 0xE0($s0)
.LB0:
/* 00B0 */ bnel   $t7, $zero, .L1A4
/* 00B4 */ lh     $v0, 0x6($s2)
/* 00B8 */ lw     $t9, GOT_func_800147EC($gp)
/* 00BC */ addiu  $a0, $zero, 0x1D3
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ beqz   $v0, .L1A0
/* 00CC */ lw     $gp, 0x30($sp)
/* 00D0 */ lw     $t9, GOT_dllLoad($gp)
/* 00D4 */ addiu  $a0, $zero, 0x102A
/* 00D8 */ addiu  $a1, $zero, 0x1
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ addiu  $t8, $zero, -0x1
/* 00E8 */ sw     $v0, 0x38($sp)
/* 00EC */ sw     $t8, 0x10($sp)
/* 00F0 */ sw     $zero, 0x14($sp)
/* 00F4 */ lw     $t9, 0x0($v0)
/* 00F8 */ lw     $gp, 0x30($sp)
/* 00FC */ or     $a0, $s0, $zero
/* 0100 */ lw     $t9, 0x4($t9)
/* 0104 */ or     $a1, $zero, $zero
/* 0108 */ or     $a2, $zero, $zero
/* 010C */ jalr   $t9
/* 0110 */ addiu  $a3, $zero, 0x1
/* 0114 */ lw     $t1, 0x38($sp)
/* 0118 */ addiu  $t0, $zero, -0x1
/* 011C */ sw     $t0, 0x10($sp)
/* 0120 */ sw     $zero, 0x14($sp)
/* 0124 */ lw     $t2, 0x0($t1)
/* 0128 */ lw     $gp, 0x30($sp)
/* 012C */ or     $a0, $s0, $zero
/* 0130 */ lw     $t9, 0x4($t2)
/* 0134 */ addiu  $a1, $zero, 0x1
/* 0138 */ or     $a2, $zero, $zero
/* 013C */ jalr   $t9
/* 0140 */ addiu  $a3, $zero, 0x1
/* 0144 */ lw     $gp, 0x30($sp)
/* 0148 */ sw     $zero, 0x10($sp)
/* 014C */ sw     $zero, 0x14($sp)
/* 0150 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0154 */ sw     $zero, 0x18($sp)
/* 0158 */ or     $a0, $zero, $zero
/* 015C */ lw     $t3, 0x0($t3)
/* 0160 */ addiu  $a1, $zero, 0x303
/* 0164 */ addiu  $a2, $zero, 0x7F
/* 0168 */ lw     $t4, 0x0($t3)
/* 016C */ or     $a3, $zero, $zero
/* 0170 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x30($sp)
/* 0180 */ lw     $a0, 0x38($sp)
/* 0184 */ lw     $t9, GOT_dllFree($gp)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x30($sp)
/* 0194 */ addiu  $v1, $zero, 0x1
/* 0198 */ sh     $v1, 0x6($s2)
/* 019C */ sw     $v1, 0xE0($s0)
.L1A0:
/* 01A0 */ lh     $v0, 0x6($s2)
.L1A4:
/* 01A4 */ beql   $v0, $zero, .L1CC
/* 01A8 */ lh     $t0, 0x4($s2)
/* 01AC */ lw     $t6, GOT_D_8008C950($gp)
/* 01B0 */ lh     $t5, 0x4($s2)
/* 01B4 */ lbu    $t6, 0x0($t6)
/* 01B8 */ multu  $v0, $t6
/* 01BC */ mflo   $t7
/* 01C0 */ subu   $t8, $t5, $t7
/* 01C4 */ sh     $t8, 0x4($s2)
/* 01C8 */ lh     $t0, 0x4($s2)
.L1CC:
/* 01CC */ bgtzl  $t0, .L280
/* 01D0 */ lw     $ra, 0x34($sp)
/* 01D4 */ lb     $t1, 0x1F($s1)
/* 01D8 */ bnel   $t1, $zero, .L280
/* 01DC */ lw     $ra, 0x34($sp)
/* 01E0 */ lw     $t9, GOT_func_800233F4($gp)
/* 01E4 */ addiu  $a0, $zero, 0x18
/* 01E8 */ addiu  $a1, $zero, 0x248
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lwc1   $f4, 0x8($s1)
/* 01F8 */ lw     $gp, 0x30($sp)
/* 01FC */ lui    $at, 0x4248
/* 0200 */ swc1   $f4, 0x8($v0)
/* 0204 */ lwc1   $f6, 0xC($s1)
/* 0208 */ mtc1   $at, $f8
/* 020C */ addiu  $t2, $zero, 0x248
/* 0210 */ addiu  $t3, $zero, -0x1
/* 0214 */ add.s  $f10, $f6, $f8
/* 0218 */ or     $a0, $v0, $zero
/* 021C */ addiu  $a1, $zero, 0x5
/* 0220 */ addiu  $a3, $zero, -0x1
/* 0224 */ swc1   $f10, 0xC($v0)
/* 0228 */ lwc1   $f16, 0x10($s1)
/* 022C */ sh     $t2, 0x0($v0)
/* 0230 */ sw     $t3, 0x14($v0)
/* 0234 */ swc1   $f16, 0x10($v0)
/* 0238 */ lbu    $t4, 0x4($s1)
/* 023C */ sb     $t4, 0x4($v0)
/* 0240 */ lbu    $t9, 0x5($s1)
/* 0244 */ sb     $t9, 0x5($v0)
/* 0248 */ lbu    $t6, 0x6($s1)
/* 024C */ sb     $t6, 0x6($v0)
/* 0250 */ lbu    $t5, 0x7($s1)
/* 0254 */ sb     $t5, 0x7($v0)
/* 0258 */ lw     $t9, GOT_func_800213EC($gp)
/* 025C */ lw     $t7, 0x30($s0)
/* 0260 */ lb     $a2, 0xAC($s0)
/* 0264 */ jalr   $t9
/* 0268 */ sw     $t7, 0x10($sp)
/* 026C */ lw     $gp, 0x30($sp)
/* 0270 */ addiu  $t8, $zero, 0x64
/* 0274 */ sh     $t8, 0x4($s2)
/* 0278 */ sh     $zero, 0x6($s2)
/* 027C */ lw     $ra, 0x34($sp)
.L280:
/* 0280 */ lw     $s0, 0x24($sp)
/* 0284 */ lw     $s1, 0x28($sp)
/* 0288 */ lw     $s2, 0x2C($sp)
/* 028C */ jr     $ra
/* 0290 */ addiu  $sp, $sp, 0x48

# export 2
glabel WGSH_ObjCreator_update
/* 0294 */ sw     $a0, 0x0($sp)
/* 0298 */ jr     $ra
/* 029C */ nop

# export 3
glabel WGSH_ObjCreator_print
/* 02A0 */ lui    $gp, 0x0
/* 02A4 */ ori    $gp, $gp, 0x0
/* 02A8 */ nop
/* 02AC */ addiu  $sp, $sp, -0x28
/* 02B0 */ sw     $ra, 0x24($sp)
/* 02B4 */ sw     $gp, 0x20($sp)
/* 02B8 */ lb     $t6, 0x3F($sp)
/* 02BC */ lw     $t7, 0x38($sp)
/* 02C0 */ lui    $at, 0x3F80
/* 02C4 */ beql   $t6, $zero, .L2E8
/* 02C8 */ lw     $ra, 0x24($sp)
/* 02CC */ lw     $t9, GOT_func_80035000($gp)
/* 02D0 */ mtc1   $at, $f18
/* 02D4 */ sw     $t7, 0x10($sp)
/* 02D8 */ jalr   $t9
/* 02DC */ swc1   $f18, 0x14($sp)
/* 02E0 */ lw     $gp, 0x20($sp)
/* 02E4 */ lw     $ra, 0x24($sp)
.L2E8:
/* 02E8 */ addiu  $sp, $sp, 0x28
/* 02EC */ jr     $ra
/* 02F0 */ nop

# export 4
glabel WGSH_ObjCreator_free
/* 02F4 */ sw     $a0, 0x0($sp)
/* 02F8 */ sw     $a1, 0x4($sp)
/* 02FC */ jr     $ra
/* 0300 */ nop

# export 5
glabel WGSH_ObjCreator_getModelFlags
/* 0304 */ sw     $a0, 0x0($sp)
/* 0308 */ or     $v0, $zero, $zero
/* 030C */ jr     $ra
/* 0310 */ nop

# export 6
glabel WGSH_ObjCreator_getStateSize
/* 0314 */ sw     $a0, 0x0($sp)
/* 0318 */ sw     $a1, 0x4($sp)
/* 031C */ addiu  $v0, $zero, 0x8
/* 0320 */ jr     $ra
/* 0324 */ nop
/* 0328 */ nop
/* 032C */ nop
