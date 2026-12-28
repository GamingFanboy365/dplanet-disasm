# DLL 482 (id 0x8111): NWSH_creator (objects: NWSH_creator)
# text 0x4F0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   NWSH_creator_ctor
dll_dtor   NWSH_creator_dtor
dll_export NWSH_creator_setup  # 0
dll_export NWSH_creator_control  # 1
dll_export NWSH_creator_update  # 2
dll_export NWSH_creator_print  # 3
dll_export NWSH_creator_free  # 4
dll_export NWSH_creator_getModelFlags  # 5
dll_export NWSH_creator_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import D_8008C9A4, 0x14
got_import D_8008C9C4, 0x18
got_import func_800155C4, 0x1C
got_import func_800233F4, 0x20
got_import func_800213EC, 0x24
dll_gp_relocs
    .word NWSH_creator_setup
    .word NWSH_creator_control
dll_data_relocs
dll_got_end

dll_text

glabel NWSH_creator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWSH_creator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWSH_creator_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $v0, 0xB8($a0)
/* 002C */ lh     $t6, 0x1A($a1)
/* 0030 */ addiu  $t0, $zero, 0x5
/* 0034 */ sh     $t6, 0x2($v0)
/* 0038 */ lh     $t7, 0x1C($a1)
/* 003C */ sh     $t7, 0x4($v0)
/* 0040 */ lb     $t8, 0x18($a1)
/* 0044 */ sh     $t8, 0x0($v0)
/* 0048 */ lh     $t9, 0x0($v0)
/* 004C */ slti   $at, $t9, 0x6
/* 0050 */ bnel   $at, $zero, .L60
/* 0054 */ lb     $t1, 0x19($a1)
/* 0058 */ sh     $t0, 0x0($v0)
/* 005C */ lb     $t1, 0x19($a1)
.L60:
/* 0060 */ sb     $zero, 0x9($v0)
/* 0064 */ lui    $at, 0x3E80
/* 0068 */ sb     $t1, 0x8($v0)
/* 006C */ lh     $t2, 0x1E($a1)
/* 0070 */ mtc1   $at, $f4
/* 0074 */ addiu  $v1, $zero, 0xFF
/* 0078 */ sh     $t2, 0x6($v0)
/* 007C */ sb     $v1, 0x37($a0)
/* 0080 */ sb     $v1, 0x36($a0)
/* 0084 */ swc1   $f4, 0x8($a0)
/* 0088 */ jr     $ra
/* 008C */ nop

# export 1
glabel NWSH_creator_control
/* 0090 */ lui    $gp, 0x0
/* 0094 */ ori    $gp, $gp, 0x0
/* 0098 */ nop
/* 009C */ addiu  $sp, $sp, -0x90
/* 00A0 */ sw     $s1, 0x38($sp)
/* 00A4 */ or     $s1, $a0, $zero
/* 00A8 */ sw     $ra, 0x5C($sp)
/* 00AC */ sw     $fp, 0x58($sp)
/* 00B0 */ sw     $gp, 0x54($sp)
/* 00B4 */ sw     $s7, 0x50($sp)
/* 00B8 */ sw     $s6, 0x4C($sp)
/* 00BC */ sw     $s5, 0x48($sp)
/* 00C0 */ sw     $s4, 0x44($sp)
/* 00C4 */ sw     $s3, 0x40($sp)
/* 00C8 */ sw     $s2, 0x3C($sp)
/* 00CC */ sw     $s0, 0x34($sp)
/* 00D0 */ sdc1   $f22, 0x28($sp)
/* 00D4 */ sdc1   $f20, 0x20($sp)
/* 00D8 */ lw     $s2, 0xB8($s1)
/* 00DC */ lw     $s6, 0x4C($s1)
/* 00E0 */ or     $fp, $zero, $zero
/* 00E4 */ lbu    $t6, 0x9($s2)
/* 00E8 */ bnel   $t6, $zero, .L45C
/* 00EC */ lw     $ra, 0x5C($sp)
/* 00F0 */ lh     $a0, 0x6($s2)
/* 00F4 */ addiu  $at, $zero, -0x1
/* 00F8 */ beql   $a0, $at, .L45C
/* 00FC */ lw     $ra, 0x5C($sp)
/* 0100 */ lw     $t9, GOT_func_800147EC($gp)
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ beqz   $v0, .L458
/* 0110 */ lw     $gp, 0x54($sp)
/* 0114 */ lbu    $t7, 0x8($s2)
/* 0118 */ slti   $at, $t7, 0x2
/* 011C */ beqz   $at, .L3C0
/* 0120 */ nop
/* 0124 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 0128 */ sw     $zero, 0x10($sp)
/* 012C */ sw     $zero, 0x14($sp)
/* 0130 */ lw     $t8, 0x0($t8)
/* 0134 */ sw     $zero, 0x18($sp)
/* 0138 */ or     $a0, $zero, $zero
/* 013C */ lw     $t9, 0x0($t8)
/* 0140 */ addiu  $a1, $zero, 0x35C
/* 0144 */ addiu  $a2, $zero, 0x64
/* 0148 */ lw     $t9, 0xC($t9)  # D_8008C9A4[2]
/* 014C */ or     $a3, $zero, $zero
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lh     $t0, 0x0($s2)
/* 015C */ lw     $gp, 0x54($sp)
/* 0160 */ or     $s7, $zero, $zero
/* 0164 */ blez   $t0, .L458
/* 0168 */ lui    $at, 0x430C
/* 016C */ mtc1   $at, $f22
/* 0170 */ lui    $at, 0x4320
/* 0174 */ lui    $s4, 0x1
/* 0178 */ mtc1   $at, $f20
/* 017C */ ori    $s4, $s4, 0x2
/* 0180 */ lw     $s5, GOT_D_8008C9C4($gp)
/* 0184 */ addiu  $s3, $sp, 0x6C
/* 0188 */ lbu    $t1, 0x8($s2)
.L18C:
/* 018C */ slti   $at, $fp, 0x5
/* 0190 */ bnez   $t1, .L2CC
/* 0194 */ nop
/* 0198 */ bnez   $at, .L1BC
/* 019C */ nop
/* 01A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 01A4 */ or     $a0, $zero, $zero
/* 01A8 */ addiu  $a1, $zero, 0x3
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ bnez   $v0, .L2CC
/* 01B8 */ lw     $gp, 0x54($sp)
.L1BC:
/* 01BC */ lw     $t9, GOT_func_800233F4($gp)
/* 01C0 */ addiu  $a0, $zero, 0x24
/* 01C4 */ addiu  $a1, $zero, 0x221
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x54($sp)
/* 01D4 */ lh     $a1, 0x2($s2)
/* 01D8 */ or     $s0, $v0, $zero
/* 01DC */ lw     $t9, GOT_func_800155C4($gp)
/* 01E0 */ negu   $a0, $a1
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ mtc1   $v0, $f4
/* 01F0 */ lwc1   $f8, 0xC($s1)
/* 01F4 */ lw     $gp, 0x54($sp)
/* 01F8 */ cvt.s.w $f6, $f4
/* 01FC */ or     $a0, $zero, $zero
/* 0200 */ addiu  $a1, $zero, 0x3C
/* 0204 */ add.s  $f10, $f6, $f8
/* 0208 */ swc1   $f10, 0x8($s0)
/* 020C */ lw     $t9, GOT_func_800155C4($gp)
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ mtc1   $v0, $f16
/* 021C */ lwc1   $f4, 0x10($s1)
/* 0220 */ lw     $gp, 0x54($sp)
/* 0224 */ cvt.s.w $f18, $f16
/* 0228 */ add.s  $f6, $f4, $f22
/* 022C */ add.s  $f8, $f18, $f6
/* 0230 */ swc1   $f8, 0xC($s0)
/* 0234 */ lw     $t9, GOT_func_800155C4($gp)
/* 0238 */ lh     $a1, 0x4($s2)
/* 023C */ jalr   $t9
/* 0240 */ negu   $a0, $a1
/* 0244 */ mtc1   $v0, $f10
/* 0248 */ lwc1   $f4, 0x14($s1)
/* 024C */ lw     $gp, 0x54($sp)
/* 0250 */ cvt.s.w $f16, $f10
/* 0254 */ sh     $zero, 0x1A($s0)
/* 0258 */ sh     $zero, 0x1C($s0)
/* 025C */ addiu  $t6, $zero, -0x1
/* 0260 */ or     $a0, $s0, $zero
/* 0264 */ addiu  $a1, $zero, 0x5
/* 0268 */ add.s  $f18, $f16, $f4
/* 026C */ addiu  $a3, $zero, -0x1
/* 0270 */ swc1   $f18, 0x10($s0)
/* 0274 */ lbu    $t2, 0x4($s6)
/* 0278 */ sb     $t2, 0x4($s0)
/* 027C */ lbu    $t3, 0x5($s6)
/* 0280 */ sb     $t3, 0x5($s0)
/* 0284 */ lbu    $t4, 0x6($s6)
/* 0288 */ sb     $t4, 0x6($s0)
/* 028C */ lbu    $t5, 0x7($s6)
/* 0290 */ sh     $t6, 0x1E($s0)
/* 0294 */ sb     $t5, 0x7($s0)
/* 0298 */ lh     $t7, 0x0($s1)
/* 029C */ sra    $t8, $t7, 8
/* 02A0 */ sb     $t8, 0x18($s0)
/* 02A4 */ lw     $t9, 0x30($s1)
/* 02A8 */ lb     $a2, 0xAC($s1)
/* 02AC */ sw     $t9, 0x10($sp)
/* 02B0 */ lw     $t9, GOT_func_800213EC($gp)
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ addiu  $fp, $fp, 0x1
/* 02C0 */ andi   $t0, $fp, 0xFF
/* 02C4 */ lw     $gp, 0x54($sp)
/* 02C8 */ or     $fp, $t0, $zero
.L2CC:
/* 02CC */ lw     $t9, GOT_func_800155C4($gp)
/* 02D0 */ addiu  $s7, $s7, 0x1
/* 02D4 */ sll    $t1, $s7, 16
/* 02D8 */ sra    $s7, $t1, 16
/* 02DC */ addiu  $a0, $zero, 0xC
/* 02E0 */ jalr   $t9
/* 02E4 */ addiu  $a1, $zero, 0xF
/* 02E8 */ lw     $gp, 0x54($sp)
/* 02EC */ sll    $s0, $v0, 16
/* 02F0 */ sra    $t3, $s0, 16
/* 02F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 02F8 */ or     $s0, $t3, $zero
/* 02FC */ or     $a0, $zero, $zero
/* 0300 */ jalr   $t9
/* 0304 */ addiu  $a1, $zero, 0x3
/* 0308 */ bnez   $v0, .L3A8
/* 030C */ lw     $gp, 0x54($sp)
/* 0310 */ beql   $s0, $zero, .L3AC
/* 0314 */ lh     $t0, 0x0($s2)
.L318:
/* 0318 */ lw     $t9, GOT_func_800155C4($gp)
/* 031C */ lh     $a1, 0x2($s2)
/* 0320 */ jalr   $t9
/* 0324 */ negu   $a0, $a1
/* 0328 */ mtc1   $v0, $f6
/* 032C */ lw     $gp, 0x54($sp)
/* 0330 */ cvt.s.w $f8, $f6
/* 0334 */ lw     $t9, GOT_func_800155C4($gp)
/* 0338 */ swc1   $f8, 0x78($sp)
/* 033C */ lh     $a1, 0x4($s2)
/* 0340 */ jalr   $t9
/* 0344 */ negu   $a0, $a1
/* 0348 */ mtc1   $v0, $f10
/* 034C */ lw     $t5, 0x0($s5)
/* 0350 */ addiu  $t4, $zero, -0x1
/* 0354 */ cvt.s.w $f16, $f10
/* 0358 */ lw     $gp, 0x54($sp)
/* 035C */ or     $a0, $s1, $zero
/* 0360 */ addiu  $a1, $zero, 0x280
/* 0364 */ or     $a2, $s3, $zero
/* 0368 */ or     $a3, $s4, $zero
/* 036C */ swc1   $f16, 0x80($sp)
/* 0370 */ lwc1   $f4, 0x10($s1)
/* 0374 */ sw     $zero, 0x14($sp)
/* 0378 */ sw     $t4, 0x10($sp)
/* 037C */ add.s  $f18, $f4, $f20
/* 0380 */ swc1   $f18, 0x7C($sp)
/* 0384 */ lw     $t6, 0x0($t5)
/* 0388 */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ addiu  $s0, $s0, -0x1
/* 0398 */ sll    $t7, $s0, 16
/* 039C */ sra    $s0, $t7, 16
/* 03A0 */ bnez   $s0, .L318
/* 03A4 */ lw     $gp, 0x54($sp)
.L3A8:
/* 03A8 */ lh     $t0, 0x0($s2)
.L3AC:
/* 03AC */ slt    $at, $s7, $t0
/* 03B0 */ bnel   $at, $zero, .L18C
/* 03B4 */ lbu    $t1, 0x8($s2)
/* 03B8 */ b      .L45C
/* 03BC */ lw     $ra, 0x5C($sp)
.L3C0:
/* 03C0 */ lw     $t9, GOT_func_800233F4($gp)
/* 03C4 */ addiu  $a0, $zero, 0x24
/* 03C8 */ addiu  $a1, $zero, 0x412
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lwc1   $f6, 0xC($s1)
/* 03D8 */ lw     $gp, 0x54($sp)
/* 03DC */ addiu  $t5, $zero, -0x1
/* 03E0 */ swc1   $f6, 0x8($v0)
/* 03E4 */ lwc1   $f8, 0x10($s1)
/* 03E8 */ or     $a0, $v0, $zero
/* 03EC */ addiu  $a1, $zero, 0x5
/* 03F0 */ swc1   $f8, 0xC($v0)
/* 03F4 */ lwc1   $f10, 0x14($s1)
/* 03F8 */ sh     $zero, 0x1A($v0)
/* 03FC */ sh     $zero, 0x1C($v0)
/* 0400 */ swc1   $f10, 0x10($v0)
/* 0404 */ lbu    $t1, 0x4($s6)
/* 0408 */ addiu  $a3, $zero, -0x1
/* 040C */ sb     $t1, 0x4($v0)
/* 0410 */ lbu    $t2, 0x5($s6)
/* 0414 */ sb     $t2, 0x5($v0)
/* 0418 */ lbu    $t3, 0x6($s6)
/* 041C */ sb     $t3, 0x6($v0)
/* 0420 */ lbu    $t4, 0x7($s6)
/* 0424 */ sh     $t5, 0x1E($v0)
/* 0428 */ sb     $t4, 0x7($v0)
/* 042C */ lh     $t6, 0x0($s1)
/* 0430 */ sra    $t9, $t6, 8
/* 0434 */ sb     $t9, 0x18($v0)
/* 0438 */ lw     $t9, GOT_func_800213EC($gp)
/* 043C */ lw     $t7, 0x30($s1)
/* 0440 */ lb     $a2, 0xAC($s1)
/* 0444 */ jalr   $t9
/* 0448 */ sw     $t7, 0x10($sp)
/* 044C */ lw     $gp, 0x54($sp)
/* 0450 */ addiu  $t8, $zero, 0x1
/* 0454 */ sb     $t8, 0x9($s2)
.L458:
/* 0458 */ lw     $ra, 0x5C($sp)
.L45C:
/* 045C */ ldc1   $f20, 0x20($sp)
/* 0460 */ ldc1   $f22, 0x28($sp)
/* 0464 */ lw     $s0, 0x34($sp)
/* 0468 */ lw     $s1, 0x38($sp)
/* 046C */ lw     $s2, 0x3C($sp)
/* 0470 */ lw     $s3, 0x40($sp)
/* 0474 */ lw     $s4, 0x44($sp)
/* 0478 */ lw     $s5, 0x48($sp)
/* 047C */ lw     $s6, 0x4C($sp)
/* 0480 */ lw     $s7, 0x50($sp)
/* 0484 */ lw     $fp, 0x58($sp)
/* 0488 */ jr     $ra
/* 048C */ addiu  $sp, $sp, 0x90

# export 2
glabel NWSH_creator_update
/* 0490 */ sw     $a0, 0x0($sp)
/* 0494 */ jr     $ra
/* 0498 */ nop

# export 3
glabel NWSH_creator_print
/* 049C */ sw     $a0, 0x0($sp)
/* 04A0 */ sw     $a1, 0x4($sp)
/* 04A4 */ sw     $a2, 0x8($sp)
/* 04A8 */ sw     $a3, 0xC($sp)
/* 04AC */ jr     $ra
/* 04B0 */ nop

# export 4
glabel NWSH_creator_free
/* 04B4 */ sw     $a0, 0x0($sp)
/* 04B8 */ sw     $a1, 0x4($sp)
/* 04BC */ jr     $ra
/* 04C0 */ nop

# export 5
glabel NWSH_creator_getModelFlags
/* 04C4 */ sw     $a0, 0x0($sp)
/* 04C8 */ or     $v0, $zero, $zero
/* 04CC */ jr     $ra
/* 04D0 */ nop

# export 6
glabel NWSH_creator_getStateSize
/* 04D4 */ sw     $a0, 0x0($sp)
/* 04D8 */ sw     $a1, 0x4($sp)
/* 04DC */ addiu  $v0, $zero, 0xA
/* 04E0 */ jr     $ra
/* 04E4 */ nop
/* 04E8 */ nop
/* 04EC */ nop
