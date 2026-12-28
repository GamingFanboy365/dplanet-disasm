# DLL 451 (id 0x80F2): CCbeacon (objects: CCbeacon)
# text 0x3D0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCbeacon_ctor
dll_dtor   CCbeacon_dtor
dll_export CCbeacon_setup  # 0
dll_export CCbeacon_control  # 1
dll_export CCbeacon_update  # 2
dll_export CCbeacon_print  # 3
dll_export CCbeacon_free  # 4
dll_export CCbeacon_getModelFlags  # 5
dll_export CCbeacon_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_animseq, 0x14
got_import gDLL_hud, 0x18
got_import bitTableSet, 0x1C
got_import bitTableDecrement, 0x20
got_import objFindTexture, 0x24
got_import D_8008C958, 0x28
dll_gp_relocs
    .word CCbeacon_setup
    .word CCbeacon_control
    .word CCbeacon_seqCallback
    .word CCbeacon_scrollTexture
dll_data_relocs
dll_got_end

dll_text

glabel CCbeacon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCbeacon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCbeacon_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lw     $t8, GOT_text($gp)
/* 0044 */ lhu    $t9, 0xB0($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ addiu  $t8, $t8, %lo(CCbeacon_seqCallback)
/* 0050 */ ori    $t0, $t9, 0x6000
/* 0054 */ sh     $t7, 0x0($a2)
/* 0058 */ sw     $t8, 0xBC($a2)
/* 005C */ sh     $t0, 0xB0($a2)
/* 0060 */ lw     $t9, GOT_bitTableGet($gp)
/* 0064 */ lw     $v1, 0xB8($a2)
/* 0068 */ lh     $a0, 0x1E($a1)
/* 006C */ jalr   $t9
/* 0070 */ sw     $v1, 0x24($sp)
/* 0074 */ lw     $v1, 0x24($sp)
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ addiu  $t1, $zero, 0x18
/* 0080 */ sb     $v0, 0x0($v1)
/* 0084 */ sb     $t1, 0x1($v1)
/* 0088 */ lw     $ra, 0x1C($sp)
/* 008C */ addiu  $sp, $sp, 0x28
/* 0090 */ jr     $ra
/* 0094 */ nop

# export 1
glabel CCbeacon_control
/* 0098 */ lui    $gp, 0x0
/* 009C */ ori    $gp, $gp, 0x0
/* 00A0 */ nop
/* 00A4 */ addiu  $sp, $sp, -0x30
/* 00A8 */ sw     $s0, 0x18($sp)
/* 00AC */ or     $s0, $a0, $zero
/* 00B0 */ sw     $ra, 0x24($sp)
/* 00B4 */ sw     $gp, 0x20($sp)
/* 00B8 */ sw     $s1, 0x1C($sp)
/* 00BC */ lw     $t9, GOT_text($gp)
/* 00C0 */ lw     $t6, 0x4C($s0)
/* 00C4 */ lw     $s1, 0xB8($s0)
/* 00C8 */ addiu  $t9, $t9, %lo(CCbeacon_scrollTexture)
/* 00CC */ or     $a0, $s0, $zero
/* 00D0 */ jalr   $t9
/* 00D4 */ sw     $t6, 0x28($sp)
/* 00D8 */ lbu    $v0, 0x0($s1)
/* 00DC */ addiu  $at, $zero, 0x1
/* 00E0 */ lw     $gp, 0x20($sp)
/* 00E4 */ bne    $v0, $at, .L150
/* 00E8 */ nop
/* 00EC */ lw     $t7, GOT_gDLL_animseq($gp)
/* 00F0 */ or     $a0, $s0, $zero
/* 00F4 */ addiu  $a1, $zero, 0x1F4
/* 00F8 */ lw     $t7, 0x0($t7)
/* 00FC */ lw     $t8, 0x0($t7)
/* 0100 */ lw     $t9, 0x54($t8)  # gDLL_animseq[20]
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x20($sp)
/* 0110 */ lw     $t0, 0x28($sp)
/* 0114 */ or     $a1, $s0, $zero
/* 0118 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 011C */ addiu  $a2, $zero, 0x2
/* 0120 */ lb     $a0, 0x19($t0)
/* 0124 */ lw     $t1, 0x0($t1)
/* 0128 */ lw     $t2, 0x0($t1)
/* 012C */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x20($sp)
/* 013C */ addiu  $t3, $zero, 0x30
/* 0140 */ addiu  $t4, $zero, 0x2
/* 0144 */ sb     $t3, 0x1($s1)
/* 0148 */ b      .L1C8
/* 014C */ sb     $t4, 0x0($s1)
.L150:
/* 0150 */ bnel   $v0, $zero, .L1CC
/* 0154 */ lw     $ra, 0x24($sp)
/* 0158 */ lbu    $t5, 0xAF($s0)
/* 015C */ andi   $t6, $t5, 0x1
/* 0160 */ beql   $t6, $zero, .L1CC
/* 0164 */ lw     $ra, 0x24($sp)
/* 0168 */ lw     $t7, GOT_gDLL_hud($gp)
/* 016C */ addiu  $a0, $zero, 0x3D5
/* 0170 */ lw     $t7, 0x0($t7)
/* 0174 */ lw     $t8, 0x0($t7)
/* 0178 */ lw     $t9, 0x20($t8)  # gDLL_hud[7]
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ beqz   $v0, .L1C8
/* 0188 */ lw     $gp, 0x20($sp)
/* 018C */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0190 */ lw     $t0, 0x28($sp)
/* 0194 */ or     $a1, $s0, $zero
/* 0198 */ lw     $t1, 0x0($t1)
/* 019C */ addiu  $a2, $zero, -0x1
/* 01A0 */ lb     $a0, 0x19($t0)
/* 01A4 */ lw     $t2, 0x0($t1)
/* 01A8 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x20($sp)
/* 01B8 */ addiu  $t3, $zero, 0x30
/* 01BC */ addiu  $t4, $zero, 0x2
/* 01C0 */ sb     $t3, 0x1($s1)
/* 01C4 */ sb     $t4, 0x0($s1)
.L1C8:
/* 01C8 */ lw     $ra, 0x24($sp)
.L1CC:
/* 01CC */ lw     $s0, 0x18($sp)
/* 01D0 */ lw     $s1, 0x1C($sp)
/* 01D4 */ jr     $ra
/* 01D8 */ addiu  $sp, $sp, 0x30

# export 2
glabel CCbeacon_update
/* 01DC */ sw     $a0, 0x0($sp)
/* 01E0 */ jr     $ra
/* 01E4 */ nop

# export 3
glabel CCbeacon_print
/* 01E8 */ sw     $a0, 0x0($sp)
/* 01EC */ sw     $a1, 0x4($sp)
/* 01F0 */ sw     $a2, 0x8($sp)
/* 01F4 */ sw     $a3, 0xC($sp)
/* 01F8 */ jr     $ra
/* 01FC */ nop

# export 4
glabel CCbeacon_free
/* 0200 */ sw     $a0, 0x0($sp)
/* 0204 */ sw     $a1, 0x4($sp)
/* 0208 */ jr     $ra
/* 020C */ nop

# export 5
glabel CCbeacon_getModelFlags
/* 0210 */ sw     $a0, 0x0($sp)
/* 0214 */ or     $v0, $zero, $zero
/* 0218 */ jr     $ra
/* 021C */ nop

# export 6
glabel CCbeacon_getStateSize
/* 0220 */ sw     $a0, 0x0($sp)
/* 0224 */ sw     $a1, 0x4($sp)
/* 0228 */ addiu  $v0, $zero, 0x2
/* 022C */ jr     $ra
/* 0230 */ nop

# Event 1 sets the beacon's bit and takes one item off count 0x3D5.
glabel CCbeacon_seqCallback
/* 0234 */ lui    $gp, 0x0
/* 0238 */ ori    $gp, $gp, 0x0
/* 023C */ nop
/* 0240 */ addiu  $sp, $sp, -0x30
/* 0244 */ sw     $s2, 0x1C($sp)
/* 0248 */ or     $s2, $a2, $zero
/* 024C */ sw     $ra, 0x2C($sp)
/* 0250 */ sw     $gp, 0x28($sp)
/* 0254 */ sw     $s4, 0x24($sp)
/* 0258 */ sw     $s3, 0x20($sp)
/* 025C */ sw     $s1, 0x18($sp)
/* 0260 */ sw     $s0, 0x14($sp)
/* 0264 */ sw     $a1, 0x34($sp)
/* 0268 */ sw     $a3, 0x3C($sp)
/* 026C */ lw     $t9, GOT_text($gp)
/* 0270 */ lw     $s3, 0x4C($a0)
/* 0274 */ addiu  $t9, $t9, %lo(CCbeacon_scrollTexture)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lbu    $v0, 0x98($s2)
/* 0284 */ lw     $gp, 0x28($sp)
/* 0288 */ or     $s0, $zero, $zero
/* 028C */ blez   $v0, .L2E4
/* 0290 */ or     $s1, $s2, $zero
/* 0294 */ addiu  $s4, $zero, 0x1
.L298:
/* 0298 */ lbu    $t6, 0x8E($s1)
/* 029C */ bnel   $s4, $t6, .L2D8
/* 02A0 */ addiu  $s0, $s0, 0x1
/* 02A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 02A8 */ lh     $a0, 0x1E($s3)
/* 02AC */ addiu  $a1, $zero, 0x1
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lw     $gp, 0x28($sp)
/* 02BC */ addiu  $a0, $zero, 0x3D5
/* 02C0 */ lw     $t9, GOT_bitTableDecrement($gp)
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x28($sp)
/* 02D0 */ lbu    $v0, 0x98($s2)
/* 02D4 */ addiu  $s0, $s0, 0x1
.L2D8:
/* 02D8 */ slt    $at, $s0, $v0
/* 02DC */ bnez   $at, .L298
/* 02E0 */ addiu  $s1, $s1, 0x1
.L2E4:
/* 02E4 */ or     $v0, $zero, $zero
/* 02E8 */ lw     $ra, 0x2C($sp)
/* 02EC */ lw     $s0, 0x14($sp)
/* 02F0 */ lw     $s1, 0x18($sp)
/* 02F4 */ lw     $s2, 0x1C($sp)
/* 02F8 */ lw     $s3, 0x20($sp)
/* 02FC */ lw     $s4, 0x24($sp)
/* 0300 */ jr     $ra
/* 0304 */ addiu  $sp, $sp, 0x30

# Scrolls the texture at the beacon's speed.
glabel CCbeacon_scrollTexture
/* 0308 */ lui    $gp, 0x0
/* 030C */ ori    $gp, $gp, 0x0
/* 0310 */ nop
/* 0314 */ addiu  $sp, $sp, -0x30
/* 0318 */ sw     $ra, 0x1C($sp)
/* 031C */ sw     $gp, 0x18($sp)
/* 0320 */ lw     $t9, GOT_objFindTexture($gp)
/* 0324 */ lw     $t6, 0xB8($a0)
/* 0328 */ or     $a1, $zero, $zero
/* 032C */ or     $a2, $zero, $zero
/* 0330 */ jalr   $t9
/* 0334 */ sw     $t6, 0x20($sp)
/* 0338 */ lw     $t9, 0x20($sp)
/* 033C */ lw     $gp, 0x18($sp)
/* 0340 */ lh     $v1, 0xA($v0)
/* 0344 */ lbu    $t0, 0x1($t9)
/* 0348 */ lw     $at, GOT_D_8008C958($gp)
/* 034C */ negu   $v1, $v1
/* 0350 */ mtc1   $t0, $f6
/* 0354 */ sll    $t7, $v1, 16
/* 0358 */ sra    $v1, $t7, 16
/* 035C */ lwc1   $f4, 0x0($at)
/* 0360 */ bgez   $t0, .L378
/* 0364 */ cvt.s.w $f8, $f6
/* 0368 */ lui    $at, 0x4F80
/* 036C */ mtc1   $at, $f10
/* 0370 */ nop
/* 0374 */ add.s  $f8, $f8, $f10
.L378:
/* 0378 */ mtc1   $v1, $f18
/* 037C */ mul.s  $f16, $f4, $f8
/* 0380 */ cvt.s.w $f6, $f18
/* 0384 */ add.s  $f10, $f6, $f16
/* 0388 */ trunc.w.s $f4, $f10
/* 038C */ mfc1   $v1, $f4
/* 0390 */ nop
/* 0394 */ sll    $t2, $v1, 16
/* 0398 */ sra    $t3, $t2, 16
/* 039C */ slti   $at, $t3, 0x801
/* 03A0 */ bnez   $at, .L3B4
/* 03A4 */ or     $v1, $t3, $zero
/* 03A8 */ addiu  $v1, $t3, -0x800
/* 03AC */ sll    $t4, $v1, 16
/* 03B0 */ sra    $v1, $t4, 16
.L3B4:
/* 03B4 */ negu   $t6, $v1
/* 03B8 */ sh     $t6, 0xA($v0)
/* 03BC */ lw     $ra, 0x1C($sp)
/* 03C0 */ addiu  $sp, $sp, 0x30
/* 03C4 */ jr     $ra
/* 03C8 */ nop
/* 03CC */ nop
