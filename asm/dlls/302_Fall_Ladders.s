# DLL 302 (id 0x805D): Fall_Ladders (objects: Fall_Ladders)
# text 0x450, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   Fall_Ladders_ctor
dll_dtor   Fall_Ladders_dtor
dll_export Fall_Ladders_setup  # 0
dll_export Fall_Ladders_control  # 1
dll_export Fall_Ladders_update  # 2
dll_export Fall_Ladders_print  # 3
dll_export Fall_Ladders_free  # 4
dll_export Fall_Ladders_getModelFlags  # 5
dll_export Fall_Ladders_getStateSize  # 6
dll_header_end

dll_got
got_import objSetModelNo, 0x10
got_import D_8008C958, 0x14
got_import gDLL_amsfx, 0x18
got_import bitTableGet, 0x1C
got_import gDLL_expgfx, 0x20
got_import gDLL_animseq, 0x24
dll_gp_relocs
    .word Fall_Ladders_setup
    .word Fall_Ladders_control
    .word Fall_Ladders_free
    .word Fall_Ladders_checkBits
dll_data_relocs
dll_got_end

dll_text

glabel Fall_Ladders_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Fall_Ladders_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Fall_Ladders_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ lb     $t6, 0x18($a2)
/* 0040 */ lw     $v0, 0xB8($a0)
/* 0044 */ lw     $t3, GOT_text($gp)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ sh     $t7, 0x0($a0)
/* 0050 */ lh     $t8, 0x20($a2)
/* 0054 */ addiu  $t3, $t3, %lo(Fall_Ladders_emptySeqCallback)
/* 0058 */ sh     $t8, 0x6($v0)
/* 005C */ lh     $t9, 0x1E($a2)
/* 0060 */ sh     $t9, 0x4($v0)
/* 0064 */ lh     $t0, 0x1A($a2)
/* 0068 */ mtc1   $t0, $f4
/* 006C */ nop
/* 0070 */ cvt.s.w $f6, $f4
/* 0074 */ swc1   $f6, 0x0($v0)
/* 0078 */ lhu    $t1, 0xB0($a0)
/* 007C */ sw     $t3, 0xBC($a0)
/* 0080 */ ori    $t2, $t1, 0x6000
/* 0084 */ sh     $t2, 0xB0($a0)
/* 0088 */ lwc1   $f8, 0xC($a2)
/* 008C */ lwc1   $f10, 0x0($v0)
/* 0090 */ add.s  $f16, $f8, $f10
/* 0094 */ swc1   $f16, 0x10($a0)
/* 0098 */ lw     $t9, GOT_objSetModelNo($gp)
/* 009C */ lb     $a1, 0x19($a2)
/* 00A0 */ sw     $v0, 0x24($sp)
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ lw     $v0, 0x24($sp)
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ sh     $zero, 0x8($v0)
/* 00B8 */ lw     $ra, 0x1C($sp)
/* 00BC */ jr     $ra
/* 00C0 */ addiu  $sp, $sp, 0x28

# export 1
glabel Fall_Ladders_control
/* 00C4 */ lui    $gp, 0x0
/* 00C8 */ ori    $gp, $gp, 0x0
/* 00CC */ nop
/* 00D0 */ addiu  $sp, $sp, -0x38
/* 00D4 */ sw     $s0, 0x24($sp)
/* 00D8 */ or     $s0, $a0, $zero
/* 00DC */ sw     $ra, 0x2C($sp)
/* 00E0 */ sw     $gp, 0x28($sp)
/* 00E4 */ lh     $t6, 0x46($s0)
/* 00E8 */ addiu  $at, $zero, 0x548
/* 00EC */ lw     $a1, 0x4C($s0)
/* 00F0 */ bne    $t6, $at, .L114
/* 00F4 */ lw     $v1, 0xB8($s0)
/* 00F8 */ lw     $t9, GOT_text($gp)
/* 00FC */ or     $a0, $s0, $zero
/* 0100 */ addiu  $t9, $t9, %lo(Fall_Ladders_checkBits)
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ b      .L2A0
/* 0110 */ lw     $gp, 0x28($sp)
.L114:
/* 0114 */ lh     $v0, 0xA($v1)
/* 0118 */ beql   $v0, $zero, .L1A4
/* 011C */ lh     $t6, 0x8($v1)
/* 0120 */ lw     $at, GOT_D_8008C958($gp)
/* 0124 */ addiu  $t3, $zero, 0x1
/* 0128 */ lwc1   $f4, 0x0($at)
/* 012C */ trunc.w.s $f6, $f4
/* 0130 */ mfc1   $t8, $f6
/* 0134 */ nop
/* 0138 */ sll    $t9, $t8, 16
/* 013C */ sra    $t0, $t9, 16
/* 0140 */ subu   $t1, $v0, $t0
/* 0144 */ sh     $t1, 0xA($v1)
/* 0148 */ lh     $t2, 0xA($v1)
/* 014C */ bgtzl  $t2, .L2A4
/* 0150 */ lw     $ra, 0x2C($sp)
/* 0154 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0158 */ sh     $t3, 0x8($v1)
/* 015C */ sw     $v1, 0x30($sp)
/* 0160 */ lw     $t4, 0x0($t4)
/* 0164 */ sw     $zero, 0x18($sp)
/* 0168 */ sw     $zero, 0x14($sp)
/* 016C */ sw     $zero, 0x10($sp)
/* 0170 */ lw     $t5, 0x0($t4)
/* 0174 */ or     $a0, $s0, $zero
/* 0178 */ addiu  $a1, $zero, 0x6E9
/* 017C */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0180 */ addiu  $a2, $zero, 0x7F
/* 0184 */ or     $a3, $zero, $zero
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $v1, 0x30($sp)
/* 0194 */ lw     $gp, 0x28($sp)
/* 0198 */ b      .L2A0
/* 019C */ sh     $zero, 0xA($v1)
/* 01A0 */ lh     $t6, 0x8($v1)
.L1A4:
/* 01A4 */ bnel   $t6, $zero, .L1DC
/* 01A8 */ lh     $t8, 0x8($v1)
/* 01AC */ lw     $t9, GOT_bitTableGet($gp)
/* 01B0 */ lh     $a0, 0x6($v1)
/* 01B4 */ sw     $a1, 0x34($sp)
/* 01B8 */ jalr   $t9
/* 01BC */ sw     $v1, 0x30($sp)
/* 01C0 */ lw     $gp, 0x28($sp)
/* 01C4 */ lw     $v1, 0x30($sp)
/* 01C8 */ beqz   $v0, .L1D8
/* 01CC */ lw     $a1, 0x34($sp)
/* 01D0 */ addiu  $t7, $zero, 0xA
/* 01D4 */ sh     $t7, 0xA($v1)
.L1D8:
/* 01D8 */ lh     $t8, 0x8($v1)
.L1DC:
/* 01DC */ addiu  $at, $zero, 0x1
/* 01E0 */ bnel   $t8, $at, .L2A4
/* 01E4 */ lw     $ra, 0x2C($sp)
/* 01E8 */ lwc1   $f2, 0x10($s0)
/* 01EC */ lwc1   $f8, 0xC($a1)
/* 01F0 */ c.le.s $f8, $f2
/* 01F4 */ nop
/* 01F8 */ bc1fl  .L2A4
/* 01FC */ lw     $ra, 0x2C($sp)
/* 0200 */ lw     $at, GOT_ro($gp)
/* 0204 */ lwc1   $f10, 0x28($s0)
/* 0208 */ lwc1   $f16, %lo(ro_0)($at)
/* 020C */ lw     $at, GOT_D_8008C958($gp)
/* 0210 */ sub.s  $f18, $f10, $f16
/* 0214 */ swc1   $f18, 0x28($s0)
/* 0218 */ lwc1   $f0, 0x28($s0)
/* 021C */ lwc1   $f4, 0x0($at)
/* 0220 */ mul.s  $f6, $f0, $f4
/* 0224 */ add.s  $f8, $f2, $f6
/* 0228 */ swc1   $f8, 0x10($s0)
/* 022C */ lwc1   $f10, 0x10($s0)
/* 0230 */ lwc1   $f12, 0xC($a1)
/* 0234 */ c.le.s $f10, $f12
/* 0238 */ nop
/* 023C */ bc1fl  .L2A4
/* 0240 */ lw     $ra, 0x2C($sp)
/* 0244 */ lw     $at, GOT_ro($gp)
/* 0248 */ swc1   $f12, 0x10($s0)
/* 024C */ neg.s  $f16, $f0
/* 0250 */ lwc1   $f18, %lo(ro_4)($at)
/* 0254 */ mtc1   $zero, $f6
/* 0258 */ addiu  $t0, $zero, 0x2
/* 025C */ mul.s  $f4, $f16, $f18
/* 0260 */ swc1   $f4, 0x28($s0)
/* 0264 */ lwc1   $f0, 0x28($s0)
/* 0268 */ c.le.s $f6, $f0
/* 026C */ nop
/* 0270 */ bc1fl  .L284
/* 0274 */ neg.s  $f2, $f0
/* 0278 */ b      .L284
/* 027C */ mov.s  $f2, $f0
/* 0280 */ neg.s  $f2, $f0
.L284:
/* 0284 */ lw     $at, GOT_ro($gp)
/* 0288 */ lwc1   $f8, %lo(ro_8)($at)
/* 028C */ c.lt.s $f2, $f8
/* 0290 */ nop
/* 0294 */ bc1fl  .L2A4
/* 0298 */ lw     $ra, 0x2C($sp)
/* 029C */ sh     $t0, 0x8($v1)
.L2A0:
/* 02A0 */ lw     $ra, 0x2C($sp)
.L2A4:
/* 02A4 */ lw     $s0, 0x24($sp)
/* 02A8 */ addiu  $sp, $sp, 0x38
/* 02AC */ jr     $ra
/* 02B0 */ nop

# export 2
glabel Fall_Ladders_update
/* 02B4 */ sw     $a0, 0x0($sp)
/* 02B8 */ jr     $ra
/* 02BC */ nop

# export 3
glabel Fall_Ladders_print
/* 02C0 */ sw     $a0, 0x0($sp)
/* 02C4 */ sw     $a1, 0x4($sp)
/* 02C8 */ sw     $a2, 0x8($sp)
/* 02CC */ sw     $a3, 0xC($sp)
/* 02D0 */ jr     $ra
/* 02D4 */ nop

# export 4
glabel Fall_Ladders_free
/* 02D8 */ lui    $gp, 0x0
/* 02DC */ ori    $gp, $gp, 0x0
/* 02E0 */ nop
/* 02E4 */ addiu  $sp, $sp, -0x20
/* 02E8 */ sw     $ra, 0x1C($sp)
/* 02EC */ sw     $gp, 0x18($sp)
/* 02F0 */ sw     $a1, 0x24($sp)
/* 02F4 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 02F8 */ lw     $t6, 0x0($t6)
/* 02FC */ lw     $t7, 0x0($t6)
/* 0300 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0304 */ jalr   $t9
/* 0308 */ nop
/* 030C */ lw     $gp, 0x18($sp)
/* 0310 */ lw     $ra, 0x1C($sp)
/* 0314 */ addiu  $sp, $sp, 0x20
/* 0318 */ jr     $ra
/* 031C */ nop

# export 5
glabel Fall_Ladders_getModelFlags
/* 0320 */ sw     $a0, 0x0($sp)
/* 0324 */ or     $v0, $zero, $zero
/* 0328 */ jr     $ra
/* 032C */ nop

# export 6
glabel Fall_Ladders_getStateSize
/* 0330 */ sw     $a0, 0x0($sp)
/* 0334 */ sw     $a1, 0x4($sp)
/* 0338 */ addiu  $v0, $zero, 0xC
/* 033C */ jr     $ra
/* 0340 */ nop

# plays sequence 0 or 1 when its two bits differ
glabel Fall_Ladders_checkBits
/* 0344 */ lui    $gp, 0x0
/* 0348 */ ori    $gp, $gp, 0x0
/* 034C */ nop
/* 0350 */ addiu  $sp, $sp, -0x20
/* 0354 */ sw     $ra, 0x1C($sp)
/* 0358 */ sw     $gp, 0x18($sp)
/* 035C */ sw     $s0, 0x14($sp)
/* 0360 */ sw     $a0, 0x20($sp)
/* 0364 */ lw     $t6, 0x20($sp)
/* 0368 */ lw     $t9, GOT_bitTableGet($gp)
/* 036C */ lw     $s0, 0xB8($t6)
/* 0370 */ jalr   $t9
/* 0374 */ lh     $a0, 0x6($s0)
/* 0378 */ beqz   $v0, .L3C0
/* 037C */ lw     $gp, 0x18($sp)
/* 0380 */ lw     $t9, GOT_bitTableGet($gp)
/* 0384 */ lh     $a0, 0x4($s0)
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ bnez   $v0, .L3C0
/* 0394 */ lw     $gp, 0x18($sp)
/* 0398 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 039C */ or     $a0, $zero, $zero
/* 03A0 */ lw     $a1, 0x20($sp)
/* 03A4 */ lw     $t7, 0x0($t7)
/* 03A8 */ addiu  $a2, $zero, -0x1
/* 03AC */ lw     $t8, 0x0($t7)
/* 03B0 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ lw     $gp, 0x18($sp)
.L3C0:
/* 03C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 03C4 */ lh     $a0, 0x6($s0)
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ bnez   $v0, .L418
/* 03D4 */ lw     $gp, 0x18($sp)
/* 03D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 03DC */ lh     $a0, 0x4($s0)
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ beqz   $v0, .L418
/* 03EC */ lw     $gp, 0x18($sp)
/* 03F0 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 03F4 */ addiu  $a0, $zero, 0x1
/* 03F8 */ lw     $a1, 0x20($sp)
/* 03FC */ lw     $t0, 0x0($t0)
/* 0400 */ addiu  $a2, $zero, -0x1
/* 0404 */ lw     $t1, 0x0($t0)
/* 0408 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ lw     $gp, 0x18($sp)
.L418:
/* 0418 */ lw     $ra, 0x1C($sp)
/* 041C */ lw     $s0, 0x14($sp)
/* 0420 */ addiu  $sp, $sp, 0x20
/* 0424 */ jr     $ra
/* 0428 */ nop

# sequence callback that does nothing
glabel Fall_Ladders_emptySeqCallback
/* 042C */ sw     $a0, 0x0($sp)
/* 0430 */ sw     $a1, 0x4($sp)
/* 0434 */ sw     $a2, 0x8($sp)
/* 0438 */ sw     $a3, 0xC($sp)
/* 043C */ or     $v0, $zero, $zero
/* 0440 */ jr     $ra
/* 0444 */ nop
/* 0448 */ nop
/* 044C */ nop

dll_rodata
ro_0:
    .word 0x3F666666  # 0.9f
ro_4:
    .word 0x3E99999A  # 0.3f
ro_8:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
