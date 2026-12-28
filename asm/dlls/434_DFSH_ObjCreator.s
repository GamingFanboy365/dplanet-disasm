# DLL 434 (id 0x80E1): DFSH_ObjCreator (objects: DFSH_ObjCreator)
# text 0x470, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFSH_ObjCreator_ctor
dll_dtor   DFSH_ObjCreator_dtor
dll_export DFSH_ObjCreator_setup  # 0
dll_export DFSH_ObjCreator_control  # 1
dll_export DFSH_ObjCreator_update  # 2
dll_export DFSH_ObjCreator_print  # 3
dll_export DFSH_ObjCreator_free  # 4
dll_export DFSH_ObjCreator_getModelFlags  # 5
dll_export DFSH_ObjCreator_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import dllLoad, 0x14
got_import gDLL_amsfx, 0x18
got_import dllFree, 0x1C
got_import D_8008C958, 0x20
got_import func_800233F4, 0x24
got_import func_800213EC, 0x28
got_import func_80035000, 0x2C
dll_gp_relocs
    .word DFSH_ObjCreator_control
    .word DFSH_ObjCreator_print
dll_data_relocs
dll_got_end

dll_text

glabel DFSH_ObjCreator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFSH_ObjCreator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFSH_ObjCreator_setup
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
glabel DFSH_ObjCreator_control
/* 0050 */ lui    $gp, 0x0
/* 0054 */ ori    $gp, $gp, 0x0
/* 0058 */ nop
/* 005C */ addiu  $sp, $sp, -0x38
/* 0060 */ sw     $ra, 0x2C($sp)
/* 0064 */ sw     $gp, 0x28($sp)
/* 0068 */ sw     $s0, 0x24($sp)
/* 006C */ or     $a1, $a0, $zero
/* 0070 */ lw     $t6, 0x4C($a1)
/* 0074 */ lw     $t9, GOT_func_800147EC($gp)
/* 0078 */ addiu  $a0, $zero, 0x589
/* 007C */ sw     $t6, 0x34($sp)
/* 0080 */ lw     $t7, 0xB8($a1)
/* 0084 */ sw     $a1, 0x38($sp)
/* 0088 */ jalr   $t9
/* 008C */ sw     $t7, 0x30($sp)
/* 0090 */ beqz   $v0, .LA4
/* 0094 */ lw     $gp, 0x28($sp)
/* 0098 */ lw     $t8, 0x38($sp)
/* 009C */ b      .L3C4
/* 00A0 */ sw     $zero, 0xE0($t8)
.LA4:
/* 00A4 */ lw     $t9, 0x38($sp)
/* 00A8 */ lw     $t1, 0x34($sp)
/* 00AC */ lw     $t0, 0xE0($t9)
/* 00B0 */ bnel   $t0, $zero, .L1AC
/* 00B4 */ lw     $v1, 0x30($sp)
/* 00B8 */ lw     $t9, GOT_func_800147EC($gp)
/* 00BC */ lb     $a0, 0x1F($t1)
/* 00C0 */ jalr   $t9
/* 00C4 */ addiu  $a0, $a0, 0xF6
/* 00C8 */ beqz   $v0, .L1A8
/* 00CC */ lw     $gp, 0x28($sp)
/* 00D0 */ lw     $t9, GOT_dllLoad($gp)
/* 00D4 */ addiu  $a0, $zero, 0x102A
/* 00D8 */ addiu  $a1, $zero, 0x1
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ addiu  $t2, $zero, -0x1
/* 00E8 */ sw     $t2, 0x10($sp)
/* 00EC */ sw     $zero, 0x14($sp)
/* 00F0 */ lw     $t3, 0x0($v0)
/* 00F4 */ lw     $gp, 0x28($sp)
/* 00F8 */ or     $s0, $v0, $zero
/* 00FC */ lw     $t9, 0x4($t3)
/* 0100 */ lw     $a0, 0x38($sp)
/* 0104 */ or     $a1, $zero, $zero
/* 0108 */ or     $a2, $zero, $zero
/* 010C */ jalr   $t9
/* 0110 */ addiu  $a3, $zero, 0x1
/* 0114 */ addiu  $t4, $zero, -0x1
/* 0118 */ sw     $t4, 0x10($sp)
/* 011C */ sw     $zero, 0x14($sp)
/* 0120 */ lw     $t5, 0x0($s0)
/* 0124 */ lw     $gp, 0x28($sp)
/* 0128 */ lw     $a0, 0x38($sp)
/* 012C */ lw     $t9, 0x4($t5)
/* 0130 */ addiu  $a1, $zero, 0x1
/* 0134 */ or     $a2, $zero, $zero
/* 0138 */ jalr   $t9
/* 013C */ addiu  $a3, $zero, 0x1
/* 0140 */ lw     $gp, 0x28($sp)
/* 0144 */ sw     $zero, 0x10($sp)
/* 0148 */ sw     $zero, 0x14($sp)
/* 014C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0150 */ sw     $zero, 0x18($sp)
/* 0154 */ or     $a0, $zero, $zero
/* 0158 */ lw     $t6, 0x0($t6)
/* 015C */ addiu  $a1, $zero, 0x303
/* 0160 */ addiu  $a2, $zero, 0x7F
/* 0164 */ lw     $t7, 0x0($t6)
/* 0168 */ or     $a3, $zero, $zero
/* 016C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x28($sp)
/* 017C */ or     $a0, $s0, $zero
/* 0180 */ lw     $t9, GOT_dllFree($gp)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $v1, 0x30($sp)
/* 0190 */ lw     $gp, 0x28($sp)
/* 0194 */ addiu  $t8, $zero, 0x1
/* 0198 */ sh     $t8, 0x2($v1)
/* 019C */ lw     $t1, 0x38($sp)
/* 01A0 */ addiu  $t0, $zero, 0x1
/* 01A4 */ sw     $t0, 0xE0($t1)
.L1A8:
/* 01A8 */ lw     $v1, 0x30($sp)
.L1AC:
/* 01AC */ lh     $v0, 0x2($v1)
/* 01B0 */ beql   $v0, $zero, .L1EC
/* 01B4 */ lh     $t8, 0x0($v1)
/* 01B8 */ lw     $at, GOT_D_8008C958($gp)
/* 01BC */ lh     $t2, 0x0($v1)
/* 01C0 */ lwc1   $f4, 0x0($at)
/* 01C4 */ trunc.w.s $f6, $f4
/* 01C8 */ mfc1   $t4, $f6
/* 01CC */ nop
/* 01D0 */ sll    $t5, $t4, 16
/* 01D4 */ sra    $t6, $t5, 16
/* 01D8 */ multu  $v0, $t6
/* 01DC */ mflo   $t7
/* 01E0 */ subu   $t9, $t2, $t7
/* 01E4 */ sh     $t9, 0x0($v1)
/* 01E8 */ lh     $t8, 0x0($v1)
.L1EC:
/* 01EC */ bgtzl  $t8, .L3C8
/* 01F0 */ lw     $ra, 0x2C($sp)
/* 01F4 */ lw     $t9, GOT_func_800233F4($gp)
/* 01F8 */ addiu  $a0, $zero, 0x38
/* 01FC */ addiu  $a1, $zero, 0x11
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lw     $v1, 0x34($sp)
/* 020C */ lw     $gp, 0x28($sp)
/* 0210 */ addiu  $t5, $zero, 0x3
/* 0214 */ lwc1   $f8, 0x8($v1)
/* 0218 */ addiu  $t6, $zero, 0x1E7
/* 021C */ addiu  $t2, $zero, -0x1
/* 0220 */ swc1   $f8, 0x8($v0)
/* 0224 */ lwc1   $f10, 0xC($v1)
/* 0228 */ or     $s0, $v0, $zero
/* 022C */ addiu  $a0, $zero, 0xFC
/* 0230 */ swc1   $f10, 0xC($v0)
/* 0234 */ lwc1   $f16, 0x10($v1)
/* 0238 */ swc1   $f16, 0x10($v0)
/* 023C */ lbu    $t0, 0x4($v1)
/* 0240 */ sb     $t0, 0x4($v0)
/* 0244 */ lbu    $t1, 0x5($v1)
/* 0248 */ addiu  $t0, $zero, 0x2
/* 024C */ sb     $t1, 0x5($v0)
/* 0250 */ lbu    $t3, 0x6($v1)
/* 0254 */ sb     $t3, 0x6($v0)
/* 0258 */ lbu    $t4, 0x7($v1)
/* 025C */ sb     $t5, 0x27($v0)
/* 0260 */ sh     $t6, 0x18($v0)
/* 0264 */ sh     $t2, 0x30($v0)
/* 0268 */ sb     $t4, 0x7($v0)
/* 026C */ lw     $t7, 0x38($sp)
/* 0270 */ lh     $t9, 0x0($t7)
/* 0274 */ sb     $t0, 0x2B($v0)
/* 0278 */ sra    $t8, $t9, 8
/* 027C */ sb     $t8, 0x2A($v0)
/* 0280 */ lw     $t9, GOT_func_800147EC($gp)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x28($sp)
/* 0290 */ beqz   $v0, .L2A4
/* 0294 */ addiu  $v1, $zero, -0x1
/* 0298 */ addiu  $t1, $zero, 0x49
/* 029C */ b      .L2A8
/* 02A0 */ sh     $t1, 0x22($s0)
.L2A4:
/* 02A4 */ sh     $v1, 0x22($s0)
.L2A8:
/* 02A8 */ addiu  $t3, $zero, 0xFF
/* 02AC */ ori    $t4, $zero, 0xFFFF
/* 02B0 */ sb     $t3, 0x29($s0)
/* 02B4 */ sb     $v1, 0x2E($s0)
/* 02B8 */ sh     $t4, 0x34($s0)
/* 02BC */ lw     $t5, 0x34($sp)
/* 02C0 */ addiu  $at, $zero, 0x1
/* 02C4 */ addiu  $t2, $zero, 0x5
/* 02C8 */ lb     $v0, 0x1F($t5)
/* 02CC */ or     $a0, $s0, $zero
/* 02D0 */ addiu  $a1, $zero, 0x5
/* 02D4 */ beqz   $v0, .L308
/* 02D8 */ nop
/* 02DC */ beq    $v0, $at, .L310
/* 02E0 */ addiu  $t7, $zero, 0x3
/* 02E4 */ addiu  $at, $zero, 0x2
/* 02E8 */ beq    $v0, $at, .L318
/* 02EC */ addiu  $t9, $zero, 0x4
/* 02F0 */ addiu  $at, $zero, 0x3
/* 02F4 */ beq    $v0, $at, .L320
/* 02F8 */ addiu  $t8, $zero, 0x3
/* 02FC */ addiu  $t6, $zero, 0x3
/* 0300 */ b      .L324
/* 0304 */ sb     $t6, 0x32($s0)
.L308:
/* 0308 */ b      .L324
/* 030C */ sb     $t2, 0x32($s0)
.L310:
/* 0310 */ b      .L324
/* 0314 */ sb     $t7, 0x32($s0)
.L318:
/* 0318 */ b      .L324
/* 031C */ sb     $t9, 0x32($s0)
.L320:
/* 0320 */ sb     $t8, 0x32($s0)
.L324:
/* 0324 */ lw     $t0, 0x38($sp)
/* 0328 */ lw     $t9, GOT_func_800213EC($gp)
/* 032C */ addiu  $a3, $zero, -0x1
/* 0330 */ lw     $t1, 0x30($t0)
/* 0334 */ lb     $a2, 0xAC($t0)
/* 0338 */ jalr   $t9
/* 033C */ sw     $t1, 0x10($sp)
/* 0340 */ beqz   $v0, .L3B4
/* 0344 */ lw     $gp, 0x28($sp)
/* 0348 */ lw     $v1, 0xB8($v0)
/* 034C */ lw     $t3, 0x34($sp)
/* 0350 */ beql   $v1, $zero, .L3B8
/* 0354 */ lw     $t8, 0x30($sp)
/* 0358 */ lb     $v0, 0x1F($t3)
/* 035C */ addiu  $at, $zero, 0x1
/* 0360 */ addiu  $t5, $zero, 0x20
/* 0364 */ beqz   $v0, .L398
/* 0368 */ nop
/* 036C */ beq    $v0, $at, .L3A0
/* 0370 */ addiu  $t6, $zero, 0x20
/* 0374 */ addiu  $at, $zero, 0x2
/* 0378 */ beq    $v0, $at, .L3A8
/* 037C */ addiu  $t2, $zero, 0xA0
/* 0380 */ addiu  $at, $zero, 0x3
/* 0384 */ beq    $v0, $at, .L3B0
/* 0388 */ addiu  $t7, $zero, 0xA0
/* 038C */ addiu  $t4, $zero, 0x20
/* 0390 */ b      .L3B4
/* 0394 */ sb     $t4, 0x3B0($v1)
.L398:
/* 0398 */ b      .L3B4
/* 039C */ sb     $t5, 0x3B0($v1)
.L3A0:
/* 03A0 */ b      .L3B4
/* 03A4 */ sb     $t6, 0x3B0($v1)
.L3A8:
/* 03A8 */ b      .L3B4
/* 03AC */ sb     $t2, 0x3B0($v1)
.L3B0:
/* 03B0 */ sb     $t7, 0x3B0($v1)
.L3B4:
/* 03B4 */ lw     $t8, 0x30($sp)
.L3B8:
/* 03B8 */ addiu  $t9, $zero, 0x64
/* 03BC */ sh     $t9, 0x0($t8)
/* 03C0 */ sh     $zero, 0x2($t8)
.L3C4:
/* 03C4 */ lw     $ra, 0x2C($sp)
.L3C8:
/* 03C8 */ lw     $s0, 0x24($sp)
/* 03CC */ addiu  $sp, $sp, 0x38
/* 03D0 */ jr     $ra
/* 03D4 */ nop

# export 2
glabel DFSH_ObjCreator_update
/* 03D8 */ sw     $a0, 0x0($sp)
/* 03DC */ jr     $ra
/* 03E0 */ nop

# export 3
glabel DFSH_ObjCreator_print
/* 03E4 */ lui    $gp, 0x0
/* 03E8 */ ori    $gp, $gp, 0x0
/* 03EC */ nop
/* 03F0 */ addiu  $sp, $sp, -0x28
/* 03F4 */ sw     $ra, 0x24($sp)
/* 03F8 */ sw     $gp, 0x20($sp)
/* 03FC */ lb     $t6, 0x3F($sp)
/* 0400 */ lw     $t7, 0x38($sp)
/* 0404 */ lui    $at, 0x3F80
/* 0408 */ beql   $t6, $zero, .L42C
/* 040C */ lw     $ra, 0x24($sp)
/* 0410 */ lw     $t9, GOT_func_80035000($gp)
/* 0414 */ mtc1   $at, $f18
/* 0418 */ sw     $t7, 0x10($sp)
/* 041C */ jalr   $t9
/* 0420 */ swc1   $f18, 0x14($sp)
/* 0424 */ lw     $gp, 0x20($sp)
/* 0428 */ lw     $ra, 0x24($sp)
.L42C:
/* 042C */ addiu  $sp, $sp, 0x28
/* 0430 */ jr     $ra
/* 0434 */ nop

# export 4
glabel DFSH_ObjCreator_free
/* 0438 */ sw     $a0, 0x0($sp)
/* 043C */ sw     $a1, 0x4($sp)
/* 0440 */ jr     $ra
/* 0444 */ nop

# export 5
glabel DFSH_ObjCreator_getModelFlags
/* 0448 */ sw     $a0, 0x0($sp)
/* 044C */ or     $v0, $zero, $zero
/* 0450 */ jr     $ra
/* 0454 */ nop

# export 6
glabel DFSH_ObjCreator_getStateSize
/* 0458 */ sw     $a0, 0x0($sp)
/* 045C */ sw     $a1, 0x4($sp)
/* 0460 */ addiu  $v0, $zero, 0x4
/* 0464 */ jr     $ra
/* 0468 */ nop
/* 046C */ nop
