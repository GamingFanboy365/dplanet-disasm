# DLL 625 (id 0x81A0): VFP_Ladders2 (objects: VFP_Ladders2, VFP_Ladders)
# text 0x460, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   VFP_Ladders2_ctor
dll_dtor   VFP_Ladders2_dtor
dll_export VFP_Ladders2_setup  # 0
dll_export VFP_Ladders2_control  # 1
dll_export VFP_Ladders2_update  # 2
dll_export VFP_Ladders2_print  # 3
dll_export VFP_Ladders2_free  # 4
dll_export VFP_Ladders2_getModelFlags  # 5
dll_export VFP_Ladders2_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import gDLL_amsfx, 0x14
got_import bitTableGet, 0x18
got_import gDLL_expgfx, 0x1C
got_import func_80060B20, 0x20
got_import gDLL_animseq, 0x24
dll_gp_relocs
    .word VFP_Ladders2_setup
    .word VFP_Ladders2_control
    .word VFP_Ladders2_free
    .word VFP_Ladders2_controlSequences
    .word VFP_Ladders2_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel VFP_Ladders2_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_Ladders2_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_Ladders2_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lb     $t6, 0x18($a1)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ lw     $t2, GOT_text($gp)
/* 0034 */ sll    $t7, $t6, 8
/* 0038 */ sh     $t7, 0x0($a0)
/* 003C */ lh     $t8, 0x20($a1)
/* 0040 */ addiu  $t2, $t2, %lo(VFP_Ladders2_seqCallback)
/* 0044 */ sh     $t8, 0x2($v0)
/* 0048 */ lh     $t9, 0x1E($a1)
/* 004C */ sh     $t9, 0x0($v0)
/* 0050 */ lhu    $t0, 0xB0($a0)
/* 0054 */ sw     $t2, 0xBC($a0)
/* 0058 */ ori    $t1, $t0, 0x6000
/* 005C */ sh     $t1, 0xB0($a0)
/* 0060 */ jr     $ra
/* 0064 */ nop

# export 1
glabel VFP_Ladders2_control
/* 0068 */ lui    $gp, 0x0
/* 006C */ ori    $gp, $gp, 0x0
/* 0070 */ nop
/* 0074 */ addiu  $sp, $sp, -0x38
/* 0078 */ sw     $s0, 0x24($sp)
/* 007C */ or     $s0, $a0, $zero
/* 0080 */ sw     $ra, 0x2C($sp)
/* 0084 */ sw     $gp, 0x28($sp)
/* 0088 */ lh     $t6, 0x46($s0)
/* 008C */ addiu  $at, $zero, 0x548
/* 0090 */ lw     $a1, 0x4C($s0)
/* 0094 */ bne    $t6, $at, .LB8
/* 0098 */ lw     $v1, 0xB8($s0)
/* 009C */ lw     $t9, GOT_text($gp)
/* 00A0 */ or     $a0, $s0, $zero
/* 00A4 */ addiu  $t9, $t9, %lo(VFP_Ladders2_controlSequences)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ b      .L1E8
/* 00B4 */ lw     $gp, 0x28($sp)
.LB8:
/* 00B8 */ lh     $v0, 0x6($v1)
/* 00BC */ beql   $v0, $zero, .L148
/* 00C0 */ lh     $t6, 0x4($v1)
/* 00C4 */ lw     $at, GOT_D_8008C958($gp)
/* 00C8 */ addiu  $t3, $zero, 0x1
/* 00CC */ lwc1   $f4, 0x0($at)
/* 00D0 */ trunc.w.s $f6, $f4
/* 00D4 */ mfc1   $t8, $f6
/* 00D8 */ nop
/* 00DC */ sll    $t9, $t8, 16
/* 00E0 */ sra    $t0, $t9, 16
/* 00E4 */ subu   $t1, $v0, $t0
/* 00E8 */ sh     $t1, 0x6($v1)
/* 00EC */ lh     $t2, 0x6($v1)
/* 00F0 */ bgtzl  $t2, .L1EC
/* 00F4 */ lw     $ra, 0x2C($sp)
/* 00F8 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 00FC */ sh     $t3, 0x4($v1)
/* 0100 */ sw     $v1, 0x30($sp)
/* 0104 */ lw     $t4, 0x0($t4)
/* 0108 */ sw     $zero, 0x18($sp)
/* 010C */ sw     $zero, 0x14($sp)
/* 0110 */ sw     $zero, 0x10($sp)
/* 0114 */ lw     $t5, 0x0($t4)
/* 0118 */ or     $a0, $s0, $zero
/* 011C */ addiu  $a1, $zero, 0x6E9
/* 0120 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0124 */ addiu  $a2, $zero, 0x7F
/* 0128 */ or     $a3, $zero, $zero
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ lw     $v1, 0x30($sp)
/* 0138 */ lw     $gp, 0x28($sp)
/* 013C */ b      .L1E8
/* 0140 */ sh     $zero, 0x6($v1)
/* 0144 */ lh     $t6, 0x4($v1)
.L148:
/* 0148 */ bnel   $t6, $zero, .L180
/* 014C */ lh     $t8, 0x4($v1)
/* 0150 */ lw     $t9, GOT_bitTableGet($gp)
/* 0154 */ lh     $a0, 0x2($v1)
/* 0158 */ sw     $a1, 0x34($sp)
/* 015C */ jalr   $t9
/* 0160 */ sw     $v1, 0x30($sp)
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ lw     $v1, 0x30($sp)
/* 016C */ beqz   $v0, .L17C
/* 0170 */ lw     $a1, 0x34($sp)
/* 0174 */ addiu  $t7, $zero, 0x5A
/* 0178 */ sh     $t7, 0x6($v1)
.L17C:
/* 017C */ lh     $t8, 0x4($v1)
.L180:
/* 0180 */ addiu  $at, $zero, 0x1
/* 0184 */ bne    $t8, $at, .L1E8
/* 0188 */ lui    $at, 0x4316
/* 018C */ mtc1   $at, $f14
/* 0190 */ lwc1   $f8, 0xC($a1)
/* 0194 */ lwc1   $f12, 0x10($s0)
/* 0198 */ sub.s  $f10, $f8, $f14
/* 019C */ c.lt.s $f10, $f12
/* 01A0 */ nop
/* 01A4 */ bc1fl  .L1EC
/* 01A8 */ lw     $ra, 0x2C($sp)
/* 01AC */ lw     $at, GOT_D_8008C958($gp)
/* 01B0 */ addiu  $t0, $zero, 0x2
/* 01B4 */ lwc1   $f0, 0x0($at)
/* 01B8 */ add.s  $f16, $f0, $f0
/* 01BC */ sub.s  $f18, $f12, $f16
/* 01C0 */ swc1   $f18, 0x10($s0)
/* 01C4 */ lwc1   $f4, 0xC($a1)
/* 01C8 */ lwc1   $f6, 0x10($s0)
/* 01CC */ sub.s  $f2, $f4, $f14
/* 01D0 */ c.lt.s $f6, $f2
/* 01D4 */ nop
/* 01D8 */ bc1fl  .L1EC
/* 01DC */ lw     $ra, 0x2C($sp)
/* 01E0 */ swc1   $f2, 0x10($s0)
/* 01E4 */ sh     $t0, 0x4($v1)
.L1E8:
/* 01E8 */ lw     $ra, 0x2C($sp)
.L1EC:
/* 01EC */ lw     $s0, 0x24($sp)
/* 01F0 */ addiu  $sp, $sp, 0x38
/* 01F4 */ jr     $ra
/* 01F8 */ nop

# export 2
glabel VFP_Ladders2_update
/* 01FC */ sw     $a0, 0x0($sp)
/* 0200 */ jr     $ra
/* 0204 */ nop

# export 3
glabel VFP_Ladders2_print
/* 0208 */ sw     $a0, 0x0($sp)
/* 020C */ sw     $a1, 0x4($sp)
/* 0210 */ sw     $a2, 0x8($sp)
/* 0214 */ sw     $a3, 0xC($sp)
/* 0218 */ jr     $ra
/* 021C */ nop

# export 4
glabel VFP_Ladders2_free
/* 0220 */ lui    $gp, 0x0
/* 0224 */ ori    $gp, $gp, 0x0
/* 0228 */ nop
/* 022C */ addiu  $sp, $sp, -0x20
/* 0230 */ sw     $ra, 0x1C($sp)
/* 0234 */ sw     $gp, 0x18($sp)
/* 0238 */ sw     $a1, 0x24($sp)
/* 023C */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0240 */ lw     $t6, 0x0($t6)
/* 0244 */ lw     $t7, 0x0($t6)
/* 0248 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lw     $gp, 0x18($sp)
/* 0258 */ lw     $ra, 0x1C($sp)
/* 025C */ addiu  $sp, $sp, 0x20
/* 0260 */ jr     $ra
/* 0264 */ nop

# export 5
glabel VFP_Ladders2_getModelFlags
/* 0268 */ sw     $a0, 0x0($sp)
/* 026C */ or     $v0, $zero, $zero
/* 0270 */ jr     $ra
/* 0274 */ nop

# export 6
glabel VFP_Ladders2_getStateSize
/* 0278 */ sw     $a0, 0x0($sp)
/* 027C */ sw     $a1, 0x4($sp)
/* 0280 */ addiu  $v0, $zero, 0x8
/* 0284 */ jr     $ra
/* 0288 */ nop

# for object 0x548: starts sequence 0 or 1 when one of its two bits is set without the other
glabel VFP_Ladders2_controlSequences
/* 028C */ lui    $gp, 0x0
/* 0290 */ ori    $gp, $gp, 0x0
/* 0294 */ nop
/* 0298 */ addiu  $sp, $sp, -0x38
/* 029C */ sw     $ra, 0x24($sp)
/* 02A0 */ sw     $gp, 0x20($sp)
/* 02A4 */ sw     $s0, 0x1C($sp)
/* 02A8 */ sw     $a0, 0x38($sp)
/* 02AC */ lw     $t6, 0x38($sp)
/* 02B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 02B4 */ lw     $s0, 0xB8($t6)
/* 02B8 */ jalr   $t9
/* 02BC */ lh     $a0, 0x2($s0)
/* 02C0 */ lw     $gp, 0x20($sp)
/* 02C4 */ sw     $v0, 0x2C($sp)
/* 02C8 */ lh     $a0, 0x0($s0)
/* 02CC */ lw     $t9, GOT_bitTableGet($gp)
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x20($sp)
/* 02DC */ lh     $a1, 0x2($s0)
/* 02E0 */ lh     $a2, 0x0($s0)
/* 02E4 */ lw     $t9, GOT_func_80060B20($gp)
/* 02E8 */ lw     $a0, GOT_ro($gp)
/* 02EC */ sw     $v0, 0x10($sp)
/* 02F0 */ lw     $a3, 0x2C($sp)
/* 02F4 */ jalr   $t9
/* 02F8 */ addiu  $a0, $a0, %lo(ro_0)
/* 02FC */ lw     $gp, 0x20($sp)
/* 0300 */ lh     $a0, 0x2($s0)
/* 0304 */ lw     $t9, GOT_bitTableGet($gp)
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ beqz   $v0, .L358
/* 0314 */ lw     $gp, 0x20($sp)
/* 0318 */ lw     $t9, GOT_bitTableGet($gp)
/* 031C */ lh     $a0, 0x0($s0)
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ bnez   $v0, .L358
/* 032C */ lw     $gp, 0x20($sp)
/* 0330 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0334 */ or     $a0, $zero, $zero
/* 0338 */ lw     $a1, 0x38($sp)
/* 033C */ lw     $t7, 0x0($t7)
/* 0340 */ addiu  $a2, $zero, -0x1
/* 0344 */ lw     $t8, 0x0($t7)
/* 0348 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ lw     $gp, 0x20($sp)
.L358:
/* 0358 */ lw     $t9, GOT_bitTableGet($gp)
/* 035C */ lh     $a0, 0x2($s0)
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ bnez   $v0, .L3B0
/* 036C */ lw     $gp, 0x20($sp)
/* 0370 */ lw     $t9, GOT_bitTableGet($gp)
/* 0374 */ lh     $a0, 0x0($s0)
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ beqz   $v0, .L3B0
/* 0384 */ lw     $gp, 0x20($sp)
/* 0388 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 038C */ addiu  $a0, $zero, 0x1
/* 0390 */ lw     $a1, 0x38($sp)
/* 0394 */ lw     $t0, 0x0($t0)
/* 0398 */ addiu  $a2, $zero, -0x1
/* 039C */ lw     $t1, 0x0($t0)
/* 03A0 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lw     $gp, 0x20($sp)
.L3B0:
/* 03B0 */ lw     $ra, 0x24($sp)
/* 03B4 */ lw     $s0, 0x1C($sp)
/* 03B8 */ addiu  $sp, $sp, 0x38
/* 03BC */ jr     $ra
/* 03C0 */ nop

# sequence callback; only prints the two bits with diPrintf
glabel VFP_Ladders2_seqCallback
/* 03C4 */ lui    $gp, 0x0
/* 03C8 */ ori    $gp, $gp, 0x0
/* 03CC */ nop
/* 03D0 */ addiu  $sp, $sp, -0x38
/* 03D4 */ sw     $a1, 0x3C($sp)
/* 03D8 */ or     $a1, $a0, $zero
/* 03DC */ sw     $ra, 0x24($sp)
/* 03E0 */ sw     $gp, 0x20($sp)
/* 03E4 */ sw     $a0, 0x38($sp)
/* 03E8 */ sw     $a2, 0x40($sp)
/* 03EC */ sw     $a3, 0x44($sp)
/* 03F0 */ lw     $v1, 0xB8($a1)
/* 03F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 03F8 */ lh     $a0, 0x2($v1)
/* 03FC */ jalr   $t9
/* 0400 */ sw     $v1, 0x34($sp)
/* 0404 */ lw     $gp, 0x20($sp)
/* 0408 */ lw     $v1, 0x34($sp)
/* 040C */ sw     $v0, 0x2C($sp)
/* 0410 */ lw     $t9, GOT_bitTableGet($gp)
/* 0414 */ lh     $a0, 0x0($v1)
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lw     $gp, 0x20($sp)
/* 0424 */ lw     $v1, 0x34($sp)
/* 0428 */ lw     $a3, 0x2C($sp)
/* 042C */ lw     $t9, GOT_func_80060B20($gp)
/* 0430 */ lw     $a0, GOT_ro($gp)
/* 0434 */ lh     $a1, 0x2($v1)
/* 0438 */ lh     $a2, 0x0($v1)
/* 043C */ sw     $v0, 0x10($sp)
/* 0440 */ jalr   $t9
/* 0444 */ addiu  $a0, $a0, %lo(ro_18)
/* 0448 */ lw     $gp, 0x20($sp)
/* 044C */ or     $v0, $zero, $zero
/* 0450 */ lw     $ra, 0x24($sp)
/* 0454 */ addiu  $sp, $sp, 0x38
/* 0458 */ jr     $ra
/* 045C */ nop

dll_rodata
ro_0:
    .asciz "bit %d %d set %d %d\n"
    .balign 4
ro_18:
    .asciz "bit %d %d set %d %d\n"
    .balign 4
