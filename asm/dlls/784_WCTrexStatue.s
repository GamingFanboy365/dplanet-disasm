# DLL 784 (id 0x823F): WCTrexStatue (objects: WCTrexStatue)
# text 0x370, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCTrexStatue_ctor
dll_dtor   WCTrexStatue_dtor
dll_export WCTrexStatue_setup  # 0
dll_export WCTrexStatue_control  # 1
dll_export WCTrexStatue_update  # 2
dll_export WCTrexStatue_print  # 3
dll_export WCTrexStatue_free  # 4
dll_export WCTrexStatue_getModelFlags  # 5
dll_export WCTrexStatue_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import bitTableGet, 0x14
got_import objFindTexture, 0x18
got_import mathRnd, 0x1C
got_import gDLL_partfx, 0x20
got_import objDrawModel, 0x24
dll_gp_relocs
    .word WCTrexStatue_setup
    .word WCTrexStatue_update
    .word WCTrexStatue_print
    .word WCTrexStatue_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel WCTrexStatue_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCTrexStatue_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCTrexStatue_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ lw     $t6, GOT_text($gp)
/* 003C */ lw     $t9, 0x50($s0)
/* 0040 */ addiu  $t6, $t6, %lo(WCTrexStatue_seqCallback)
/* 0044 */ sw     $t6, 0xBC($s0)
/* 0048 */ lb     $t7, 0x19($a1)
/* 004C */ sb     $t7, 0xAD($s0)
/* 0050 */ lb     $t8, 0xAD($s0)
/* 0054 */ lb     $t0, 0x5D($t9)
/* 0058 */ slt    $at, $t8, $t0
/* 005C */ bnel   $at, $zero, .L6C
/* 0060 */ lb     $t1, 0x18($a1)
/* 0064 */ sb     $zero, 0xAD($s0)
/* 0068 */ lb     $t1, 0x18($a1)
.L6C:
/* 006C */ sll    $t2, $t1, 8
/* 0070 */ bnez   $a2, .LBC
/* 0074 */ sh     $t2, 0x0($s0)
/* 0078 */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 007C */ lb     $a0, 0xAC($s0)
/* 0080 */ sw     $a1, 0x24($sp)
/* 0084 */ lw     $t3, 0x0($t3)
/* 0088 */ lw     $t4, 0x0($t3)
/* 008C */ lw     $t9, 0x40($t4)  # gDLL_gameplay[15]
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ addiu  $at, $zero, 0x2
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ bne    $v0, $at, .LBC
/* 00A4 */ lw     $a1, 0x24($sp)
/* 00A8 */ lui    $at, 0x41F0
/* 00AC */ mtc1   $at, $f6
/* 00B0 */ lwc1   $f4, 0x10($s0)
/* 00B4 */ add.s  $f8, $f4, $f6
/* 00B8 */ swc1   $f8, 0x10($s0)
.LBC:
/* 00BC */ lw     $t9, GOT_bitTableGet($gp)
/* 00C0 */ lh     $a0, 0x1E($a1)
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ beqz   $v0, .L100
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ lw     $t9, GOT_objFindTexture($gp)
/* 00D8 */ or     $a0, $s0, $zero
/* 00DC */ or     $a1, $zero, $zero
/* 00E0 */ jalr   $t9
/* 00E4 */ or     $a2, $zero, $zero
/* 00E8 */ beqz   $v0, .LF8
/* 00EC */ lw     $gp, 0x18($sp)
/* 00F0 */ addiu  $t5, $zero, 0x100
/* 00F4 */ sw     $t5, 0x0($v0)
.LF8:
/* 00F8 */ addiu  $t6, $zero, 0x1
/* 00FC */ sw     $t6, 0xDC($s0)
.L100:
/* 0100 */ lw     $ra, 0x1C($sp)
/* 0104 */ lw     $s0, 0x14($sp)
/* 0108 */ addiu  $sp, $sp, 0x20
/* 010C */ jr     $ra
/* 0110 */ nop

# export 1
glabel WCTrexStatue_control
/* 0114 */ sw     $a0, 0x0($sp)
/* 0118 */ jr     $ra
/* 011C */ nop

# export 2
glabel WCTrexStatue_update
/* 0120 */ lui    $gp, 0x0
/* 0124 */ ori    $gp, $gp, 0x0
/* 0128 */ nop
/* 012C */ addiu  $sp, $sp, -0x28
/* 0130 */ sw     $ra, 0x24($sp)
/* 0134 */ sw     $gp, 0x20($sp)
/* 0138 */ sw     $a0, 0x28($sp)
/* 013C */ lw     $t6, 0x28($sp)
/* 0140 */ lw     $t7, 0xDC($t6)
/* 0144 */ beql   $t7, $zero, .L1E8
/* 0148 */ lw     $ra, 0x24($sp)
/* 014C */ lw     $t9, GOT_mathRnd($gp)
/* 0150 */ or     $a0, $zero, $zero
/* 0154 */ addiu  $a1, $zero, 0x5
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $gp, 0x20($sp)
/* 0164 */ bnez   $v0, .L1E4
/* 0168 */ lw     $a0, 0x28($sp)
/* 016C */ lb     $t8, 0xAD($a0)
/* 0170 */ bnez   $t8, .L1B0
/* 0174 */ nop
/* 0178 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 017C */ addiu  $t9, $zero, -0x1
/* 0180 */ sw     $t9, 0x10($sp)
/* 0184 */ lw     $t0, 0x0($t0)
/* 0188 */ sw     $zero, 0x14($sp)
/* 018C */ addiu  $a1, $zero, 0x73F
/* 0190 */ lw     $t1, 0x0($t0)
/* 0194 */ or     $a2, $zero, $zero
/* 0198 */ addiu  $a3, $zero, 0x2
/* 019C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ b      .L1E4
/* 01AC */ lw     $gp, 0x20($sp)
.L1B0:
/* 01B0 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 01B4 */ addiu  $t2, $zero, -0x1
/* 01B8 */ sw     $t2, 0x10($sp)
/* 01BC */ lw     $t3, 0x0($t3)
/* 01C0 */ sw     $zero, 0x14($sp)
/* 01C4 */ addiu  $a1, $zero, 0x740
/* 01C8 */ lw     $t4, 0x0($t3)
/* 01CC */ or     $a2, $zero, $zero
/* 01D0 */ addiu  $a3, $zero, 0x2
/* 01D4 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x20($sp)
.L1E4:
/* 01E4 */ lw     $ra, 0x24($sp)
.L1E8:
/* 01E8 */ addiu  $sp, $sp, 0x28
/* 01EC */ jr     $ra
/* 01F0 */ nop

# export 3
glabel WCTrexStatue_print
/* 01F4 */ lui    $gp, 0x0
/* 01F8 */ ori    $gp, $gp, 0x0
/* 01FC */ nop
/* 0200 */ addiu  $sp, $sp, -0x28
/* 0204 */ sw     $ra, 0x24($sp)
/* 0208 */ sw     $gp, 0x20($sp)
/* 020C */ lb     $t6, 0x3F($sp)
/* 0210 */ lw     $t7, 0x38($sp)
/* 0214 */ lui    $at, 0x3F80
/* 0218 */ beql   $t6, $zero, .L23C
/* 021C */ lw     $ra, 0x24($sp)
/* 0220 */ lw     $t9, GOT_objDrawModel($gp)
/* 0224 */ mtc1   $at, $f18
/* 0228 */ sw     $t7, 0x10($sp)
/* 022C */ jalr   $t9
/* 0230 */ swc1   $f18, 0x14($sp)
/* 0234 */ lw     $gp, 0x20($sp)
/* 0238 */ lw     $ra, 0x24($sp)
.L23C:
/* 023C */ addiu  $sp, $sp, 0x28
/* 0240 */ jr     $ra
/* 0244 */ nop

# export 4
glabel WCTrexStatue_free
/* 0248 */ sw     $a0, 0x0($sp)
/* 024C */ sw     $a1, 0x4($sp)
/* 0250 */ jr     $ra
/* 0254 */ nop

# export 5
glabel WCTrexStatue_getModelFlags
/* 0258 */ lw     $v0, 0x4C($a0)
/* 025C */ lw     $t6, 0x50($a0)
/* 0260 */ lb     $v1, 0x19($v0)
/* 0264 */ lb     $t7, 0x5D($t6)
/* 0268 */ slt    $at, $v1, $t7
/* 026C */ bnel   $at, $zero, .L27C
/* 0270 */ sll    $v0, $v1, 11
/* 0274 */ or     $v1, $zero, $zero
/* 0278 */ sll    $v0, $v1, 11
.L27C:
/* 027C */ ori    $t8, $v0, 0x400
/* 0280 */ or     $v0, $t8, $zero
/* 0284 */ jr     $ra
/* 0288 */ nop

# export 6
glabel WCTrexStatue_getStateSize
/* 028C */ sw     $a0, 0x0($sp)
/* 0290 */ sw     $a1, 0x4($sp)
/* 0294 */ or     $v0, $zero, $zero
/* 0298 */ jr     $ra
/* 029C */ nop

# command 1 switches to its second texture frame for good
glabel WCTrexStatue_seqCallback
/* 02A0 */ lui    $gp, 0x0
/* 02A4 */ ori    $gp, $gp, 0x0
/* 02A8 */ nop
/* 02AC */ addiu  $sp, $sp, -0x38
/* 02B0 */ sw     $s4, 0x28($sp)
/* 02B4 */ sw     $s2, 0x20($sp)
/* 02B8 */ or     $s2, $a0, $zero
/* 02BC */ or     $s4, $a2, $zero
/* 02C0 */ sw     $ra, 0x34($sp)
/* 02C4 */ sw     $gp, 0x30($sp)
/* 02C8 */ sw     $s5, 0x2C($sp)
/* 02CC */ sw     $s3, 0x24($sp)
/* 02D0 */ sw     $s1, 0x1C($sp)
/* 02D4 */ sw     $s0, 0x18($sp)
/* 02D8 */ sw     $a1, 0x3C($sp)
/* 02DC */ sw     $a3, 0x44($sp)
/* 02E0 */ lbu    $v0, 0x98($s4)
/* 02E4 */ or     $s0, $zero, $zero
/* 02E8 */ or     $s1, $s4, $zero
/* 02EC */ blez   $v0, .L33C
/* 02F0 */ addiu  $s5, $zero, 0x100
/* 02F4 */ addiu  $s3, $zero, 0x1
.L2F8:
/* 02F8 */ lbu    $t6, 0x8E($s1)
/* 02FC */ bnel   $s3, $t6, .L330
/* 0300 */ addiu  $s0, $s0, 0x1
/* 0304 */ lw     $t9, GOT_objFindTexture($gp)
/* 0308 */ or     $a0, $s2, $zero
/* 030C */ or     $a1, $zero, $zero
/* 0310 */ jalr   $t9
/* 0314 */ or     $a2, $zero, $zero
/* 0318 */ beqz   $v0, .L324
/* 031C */ lw     $gp, 0x30($sp)
/* 0320 */ sw     $s5, 0x0($v0)
.L324:
/* 0324 */ sw     $s3, 0xDC($s2)
/* 0328 */ lbu    $v0, 0x98($s4)
/* 032C */ addiu  $s0, $s0, 0x1
.L330:
/* 0330 */ slt    $at, $s0, $v0
/* 0334 */ bnez   $at, .L2F8
/* 0338 */ addiu  $s1, $s1, 0x1
.L33C:
/* 033C */ or     $v0, $zero, $zero
/* 0340 */ lw     $ra, 0x34($sp)
/* 0344 */ lw     $s0, 0x18($sp)
/* 0348 */ lw     $s1, 0x1C($sp)
/* 034C */ lw     $s2, 0x20($sp)
/* 0350 */ lw     $s3, 0x24($sp)
/* 0354 */ lw     $s4, 0x28($sp)
/* 0358 */ lw     $s5, 0x2C($sp)
/* 035C */ jr     $ra
/* 0360 */ addiu  $sp, $sp, 0x38
/* 0364 */ nop
/* 0368 */ nop
/* 036C */ nop
