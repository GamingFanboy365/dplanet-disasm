# DLL 742 (id 0x8215): DR_ExplodeDoor (objects: DR_ExplodeDoor)
# text 0x480, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DR_ExplodeDoor_ctor
dll_dtor   DR_ExplodeDoor_dtor
dll_export DR_ExplodeDoor_setup  # 0
dll_export DR_ExplodeDoor_control  # 1
dll_export DR_ExplodeDoor_update  # 2
dll_export DR_ExplodeDoor_print  # 3
dll_export DR_ExplodeDoor_free  # 4
dll_export DR_ExplodeDoor_getModelFlags  # 5
dll_export DR_ExplodeDoor_getStateSize  # 6
dll_header_end

dll_got
got_import func_8002674C, 0x10
got_import func_800147EC, 0x14
got_import func_80022274, 0x18
got_import func_80026940, 0x1C
got_import dllLoad, 0x20
got_import dllFree, 0x24
got_import gDLL_amsfx, 0x28
got_import func_80025F40, 0x2C
got_import bzero, 0x30
got_import func_80014670, 0x34
got_import func_800267A4, 0x38
got_import func_80035000, 0x3C
dll_gp_relocs
    .word DR_ExplodeDoor_setup
    .word DR_ExplodeDoor_control
    .word DR_ExplodeDoor_update
    .word DR_ExplodeDoor_print
dll_data_relocs
dll_got_end

dll_text

glabel DR_ExplodeDoor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_ExplodeDoor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_ExplodeDoor_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ sw     $a2, 0x28($sp)
/* 0040 */ lw     $t9, GOT_func_8002674C($gp)
/* 0044 */ or     $a0, $s0, $zero
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $v0, 0x24($sp)
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lb     $t6, 0x19($v0)
/* 005C */ beqz   $t6, .L70
/* 0060 */ nop
/* 0064 */ lh     $t7, 0x6($s0)
/* 0068 */ ori    $t8, $t7, 0x4000
/* 006C */ sh     $t8, 0x6($s0)
.L70:
/* 0070 */ lw     $t9, GOT_func_800147EC($gp)
/* 0074 */ lh     $a0, 0x1E($v0)
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ beqz   $v0, .LB4
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ lh     $t9, 0x6($s0)
/* 008C */ lhu    $t1, 0xB0($s0)
/* 0090 */ or     $a0, $s0, $zero
/* 0094 */ ori    $t0, $t9, 0x4000
/* 0098 */ ori    $t2, $t1, 0x2000
/* 009C */ sh     $t0, 0x6($s0)
/* 00A0 */ sh     $t2, 0xB0($s0)
/* 00A4 */ lw     $t9, GOT_func_80022274($gp)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x18($sp)
.LB4:
/* 00B4 */ lw     $t3, 0x24($sp)
/* 00B8 */ lh     $v0, 0x1A($t3)
/* 00BC */ beql   $v0, $zero, .L104
/* 00C0 */ lw     $t7, 0x24($sp)
/* 00C4 */ bltz   $v0, .LD4
/* 00C8 */ negu   $v1, $v0
/* 00CC */ b      .LD4
/* 00D0 */ or     $v1, $v0, $zero
.LD4:
/* 00D4 */ mtc1   $v1, $f4
/* 00D8 */ lw     $t9, GOT_func_80026940($gp)
/* 00DC */ or     $a0, $s0, $zero
/* 00E0 */ cvt.s.w $f6, $f4
/* 00E4 */ trunc.w.s $f8, $f6
/* 00E8 */ mfc1   $a1, $f8
/* 00EC */ nop
/* 00F0 */ sll    $t5, $a1, 16
/* 00F4 */ jalr   $t9
/* 00F8 */ sra    $a1, $t5, 16
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ lw     $t7, 0x24($sp)
.L104:
/* 0104 */ lb     $t8, 0x18($t7)
/* 0108 */ sll    $t9, $t8, 8
/* 010C */ sh     $t9, 0x0($s0)
/* 0110 */ lw     $ra, 0x1C($sp)
/* 0114 */ lw     $s0, 0x14($sp)
/* 0118 */ jr     $ra
/* 011C */ addiu  $sp, $sp, 0x20

# export 1
glabel DR_ExplodeDoor_control
/* 0120 */ lui    $gp, 0x0
/* 0124 */ ori    $gp, $gp, 0x0
/* 0128 */ nop
/* 012C */ addiu  $sp, $sp, -0x40
/* 0130 */ sw     $ra, 0x2C($sp)
/* 0134 */ sw     $gp, 0x28($sp)
/* 0138 */ sw     $a0, 0x40($sp)
/* 013C */ lw     $t8, GOT_data($gp)
/* 0140 */ lw     $t6, 0x40($sp)
/* 0144 */ addiu  $t7, $sp, 0x34
/* 0148 */ addiu  $t8, $t8, %lo(data_0)
/* 014C */ lw     $at, 0x0($t8)
/* 0150 */ lw     $v0, 0x4C($t6)
/* 0154 */ sw     $at, 0x0($t7)
/* 0158 */ lhu    $at, 0x4($t8)
/* 015C */ sh     $at, 0x4($t7)
/* 0160 */ lb     $t2, 0x19($v0)
/* 0164 */ addiu  $at, $zero, 0x2
/* 0168 */ bnel   $t2, $at, .L238
/* 016C */ lw     $ra, 0x2C($sp)
/* 0170 */ lw     $t9, GOT_func_800147EC($gp)
/* 0174 */ lh     $a0, 0x1E($v0)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ beqz   $v0, .L234
/* 0184 */ lw     $gp, 0x28($sp)
/* 0188 */ lw     $t9, GOT_dllLoad($gp)
/* 018C */ addiu  $a0, $zero, 0x1003
/* 0190 */ addiu  $a1, $zero, 0x1
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ addiu  $t3, $zero, -0x1
/* 01A0 */ addiu  $t4, $sp, 0x34
/* 01A4 */ sw     $v0, 0x30($sp)
/* 01A8 */ sw     $t4, 0x14($sp)
/* 01AC */ sw     $t3, 0x10($sp)
/* 01B0 */ lw     $t5, 0x0($v0)
/* 01B4 */ lw     $gp, 0x28($sp)
/* 01B8 */ lw     $a0, 0x40($sp)
/* 01BC */ lw     $t9, 0x4($t5)
/* 01C0 */ addiu  $a1, $zero, 0x10
/* 01C4 */ or     $a2, $zero, $zero
/* 01C8 */ jalr   $t9
/* 01CC */ addiu  $a3, $zero, 0x2
/* 01D0 */ lw     $gp, 0x28($sp)
/* 01D4 */ lw     $a0, 0x30($sp)
/* 01D8 */ lw     $t9, GOT_dllFree($gp)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x28($sp)
/* 01E8 */ sw     $zero, 0x10($sp)
/* 01EC */ sw     $zero, 0x14($sp)
/* 01F0 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 01F4 */ sw     $zero, 0x18($sp)
/* 01F8 */ lw     $a0, 0x40($sp)
/* 01FC */ lw     $t6, 0x0($t6)
/* 0200 */ addiu  $a1, $zero, 0x8C7
/* 0204 */ addiu  $a2, $zero, 0x7F
/* 0208 */ lw     $t0, 0x0($t6)
/* 020C */ or     $a3, $zero, $zero
/* 0210 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x28($sp)
/* 0220 */ lw     $a0, 0x40($sp)
/* 0224 */ lw     $t9, GOT_func_80022274($gp)
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x28($sp)
.L234:
/* 0234 */ lw     $ra, 0x2C($sp)
.L238:
/* 0238 */ addiu  $sp, $sp, 0x40
/* 023C */ jr     $ra
/* 0240 */ nop

# export 2
glabel DR_ExplodeDoor_update
/* 0244 */ lui    $gp, 0x0
/* 0248 */ ori    $gp, $gp, 0x0
/* 024C */ nop
/* 0250 */ addiu  $sp, $sp, -0x68
/* 0254 */ sw     $s0, 0x28($sp)
/* 0258 */ or     $s0, $a0, $zero
/* 025C */ sw     $ra, 0x34($sp)
/* 0260 */ sw     $gp, 0x30($sp)
/* 0264 */ sw     $s1, 0x2C($sp)
/* 0268 */ lw     $t7, GOT_data($gp)
/* 026C */ lw     $s1, 0x4C($s0)
/* 0270 */ addiu  $t6, $sp, 0x54
/* 0274 */ addiu  $t7, $t7, %lo(data_8)
/* 0278 */ lw     $at, 0x0($t7)
/* 027C */ or     $a0, $s0, $zero
/* 0280 */ or     $a1, $zero, $zero
/* 0284 */ sw     $at, 0x0($t6)
/* 0288 */ lhu    $at, 0x4($t7)
/* 028C */ or     $a2, $zero, $zero
/* 0290 */ addiu  $a3, $sp, 0x60
/* 0294 */ sh     $at, 0x4($t6)
/* 0298 */ lw     $t9, GOT_func_80025F40($gp)
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ addiu  $at, $zero, 0x5
/* 02A8 */ beq    $v0, $at, .L2C8
/* 02AC */ lw     $gp, 0x30($sp)
/* 02B0 */ lw     $t9, GOT_func_800147EC($gp)
/* 02B4 */ lh     $a0, 0x1E($s1)
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ beqz   $v0, .L3D8
/* 02C4 */ lw     $gp, 0x30($sp)
.L2C8:
/* 02C8 */ lw     $t9, GOT_bzero($gp)
/* 02CC */ addiu  $a0, $sp, 0x38
/* 02D0 */ addiu  $a1, $zero, 0x18
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lh     $t1, 0x1A($s1)
/* 02E0 */ lui    $at, 0x3D00
/* 02E4 */ mtc1   $at, $f8
/* 02E8 */ mtc1   $t1, $f4
/* 02EC */ lw     $gp, 0x30($sp)
/* 02F0 */ addiu  $a0, $zero, 0x104C
/* 02F4 */ cvt.s.w $f6, $f4
/* 02F8 */ lw     $t9, GOT_dllLoad($gp)
/* 02FC */ addiu  $a1, $zero, 0x1
/* 0300 */ mul.s  $f10, $f6, $f8
/* 0304 */ jalr   $t9
/* 0308 */ swc1   $f10, 0x40($sp)
/* 030C */ sw     $v0, 0x50($sp)
/* 0310 */ lh     $a1, 0x1C($s1)
/* 0314 */ addiu  $t2, $zero, -0x1
/* 0318 */ addiu  $t3, $sp, 0x54
/* 031C */ sw     $t3, 0x14($sp)
/* 0320 */ sw     $t2, 0x10($sp)
/* 0324 */ lw     $t4, 0x0($v0)
/* 0328 */ lw     $gp, 0x30($sp)
/* 032C */ or     $a0, $s0, $zero
/* 0330 */ lw     $t9, 0x4($t4)
/* 0334 */ addiu  $a2, $sp, 0x38
/* 0338 */ addiu  $a3, $zero, 0x2
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $gp, 0x30($sp)
/* 0348 */ lw     $a0, 0x50($sp)
/* 034C */ lw     $t9, GOT_dllFree($gp)
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x30($sp)
/* 035C */ sw     $zero, 0x10($sp)
/* 0360 */ sw     $zero, 0x14($sp)
/* 0364 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0368 */ sw     $zero, 0x18($sp)
/* 036C */ or     $a0, $s0, $zero
/* 0370 */ lw     $t5, 0x0($t5)
/* 0374 */ addiu  $a1, $zero, 0x860
/* 0378 */ addiu  $a2, $zero, 0x7F
/* 037C */ lw     $t8, 0x0($t5)
/* 0380 */ or     $a3, $zero, $zero
/* 0384 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lhu    $t6, 0xB0($s0)
/* 0394 */ lh     $t0, 0x6($s0)
/* 0398 */ lw     $gp, 0x30($sp)
/* 039C */ ori    $t7, $t6, 0x2000
/* 03A0 */ ori    $t1, $t0, 0x4000
/* 03A4 */ sh     $t7, 0xB0($s0)
/* 03A8 */ sh     $t1, 0x6($s0)
/* 03AC */ lw     $t9, GOT_func_80014670($gp)
/* 03B0 */ lh     $a0, 0x1E($s1)
/* 03B4 */ addiu  $a1, $zero, 0x1
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lw     $gp, 0x30($sp)
/* 03C4 */ or     $a0, $s0, $zero
/* 03C8 */ lw     $t9, GOT_func_800267A4($gp)
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lw     $gp, 0x30($sp)
.L3D8:
/* 03D8 */ lw     $ra, 0x34($sp)
/* 03DC */ lw     $s0, 0x28($sp)
/* 03E0 */ lw     $s1, 0x2C($sp)
/* 03E4 */ jr     $ra
/* 03E8 */ addiu  $sp, $sp, 0x68

# export 3
glabel DR_ExplodeDoor_print
/* 03EC */ lui    $gp, 0x0
/* 03F0 */ ori    $gp, $gp, 0x0
/* 03F4 */ nop
/* 03F8 */ addiu  $sp, $sp, -0x28
/* 03FC */ sw     $ra, 0x24($sp)
/* 0400 */ sw     $gp, 0x20($sp)
/* 0404 */ lb     $t6, 0x3F($sp)
/* 0408 */ lw     $t7, 0x38($sp)
/* 040C */ lui    $at, 0x3F80
/* 0410 */ beql   $t6, $zero, .L434
/* 0414 */ lw     $ra, 0x24($sp)
/* 0418 */ lw     $t9, GOT_func_80035000($gp)
/* 041C */ mtc1   $at, $f18
/* 0420 */ sw     $t7, 0x10($sp)
/* 0424 */ jalr   $t9
/* 0428 */ swc1   $f18, 0x14($sp)
/* 042C */ lw     $gp, 0x20($sp)
/* 0430 */ lw     $ra, 0x24($sp)
.L434:
/* 0434 */ addiu  $sp, $sp, 0x28
/* 0438 */ jr     $ra
/* 043C */ nop

# export 4
glabel DR_ExplodeDoor_free
/* 0440 */ sw     $a0, 0x0($sp)
/* 0444 */ sw     $a1, 0x4($sp)
/* 0448 */ jr     $ra
/* 044C */ nop

# export 5
glabel DR_ExplodeDoor_getModelFlags
/* 0450 */ sw     $a0, 0x0($sp)
/* 0454 */ or     $v0, $zero, $zero
/* 0458 */ jr     $ra
/* 045C */ nop

# export 6
glabel DR_ExplodeDoor_getStateSize
/* 0460 */ sw     $a0, 0x0($sp)
/* 0464 */ sw     $a1, 0x4($sp)
/* 0468 */ addiu  $v0, $zero, 0x4
/* 046C */ jr     $ra
/* 0470 */ nop
/* 0474 */ nop
/* 0478 */ nop
/* 047C */ nop

dll_data
data_0:
    .word 0x000A0014
    .word 0x00000000
data_8:
    .word 0x000A000F
    .word 0x00000000
