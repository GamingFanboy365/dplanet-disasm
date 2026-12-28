# DLL 539 (id 0x814A): DIMBridgeCogMai (objects: DIMBridgeCogMai)
# text 0x3F0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIMBridgeCogMai_ctor
dll_dtor   DIMBridgeCogMai_dtor
dll_export DIMBridgeCogMai_setup  # 0
dll_export DIMBridgeCogMai_control  # 1
dll_export DIMBridgeCogMai_update  # 2
dll_export DIMBridgeCogMai_print  # 3
dll_export DIMBridgeCogMai_free  # 4
dll_export DIMBridgeCogMai_getModelFlags  # 5
dll_export DIMBridgeCogMai_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import bitTableSet, 0x18
got_import gDLL_animseq, 0x1C
got_import objDrawModel, 0x20
got_import objFreeObjectType, 0x24
dll_gp_relocs
    .word DIMBridgeCogMai_setup
    .word DIMBridgeCogMai_control
    .word DIMBridgeCogMai_print
    .word DIMBridgeCogMai_free
    .word DIMBridgeCogMai_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DIMBridgeCogMai_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMBridgeCogMai_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMBridgeCogMai_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ sw     $a1, 0x24($sp)
/* 0040 */ lw     $t6, 0x24($sp)
/* 0044 */ lw     $t9, GOT_text($gp)
/* 0048 */ or     $a0, $a2, $zero
/* 004C */ lbu    $t7, 0x1C($t6)
/* 0050 */ addiu  $t9, $t9, %lo(DIMBridgeCogMai_seqCallback)
/* 0054 */ sw     $t9, 0xBC($a2)
/* 0058 */ sll    $t8, $t7, 8
/* 005C */ sh     $t8, 0x0($a2)
/* 0060 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0064 */ sw     $a2, 0x20($sp)
/* 0068 */ addiu  $a1, $zero, 0x11
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lw     $t0, 0x24($sp)
/* 007C */ lw     $t9, GOT_bitTableGet($gp)
/* 0080 */ lh     $a0, 0x18($t0)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ andi   $t1, $v0, 0xFF
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ beqz   $t1, .LA8
/* 0098 */ lw     $a2, 0x20($sp)
/* 009C */ lhu    $t2, 0xB0($a2)
/* 00A0 */ ori    $t3, $t2, 0x8000
/* 00A4 */ sh     $t3, 0xB0($a2)
.LA8:
/* 00A8 */ lhu    $t4, 0xB0($a2)
/* 00AC */ ori    $t5, $t4, 0x6000
/* 00B0 */ sh     $t5, 0xB0($a2)
/* 00B4 */ lw     $ra, 0x1C($sp)
/* 00B8 */ jr     $ra
/* 00BC */ addiu  $sp, $sp, 0x20

# export 1
glabel DIMBridgeCogMai_control
/* 00C0 */ lui    $gp, 0x0
/* 00C4 */ ori    $gp, $gp, 0x0
/* 00C8 */ nop
/* 00CC */ addiu  $sp, $sp, -0x38
/* 00D0 */ sw     $ra, 0x1C($sp)
/* 00D4 */ sw     $gp, 0x18($sp)
/* 00D8 */ sw     $s0, 0x14($sp)
/* 00DC */ sw     $a0, 0x38($sp)
/* 00E0 */ lw     $t6, 0x38($sp)
/* 00E4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00E8 */ lw     $s0, 0x4C($t6)
/* 00EC */ jalr   $t9
/* 00F0 */ lh     $a0, 0x1A($s0)
/* 00F4 */ beqz   $v0, .L290
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ lb     $t7, 0x1E($s0)
/* 0100 */ addiu  $at, $zero, -0x1
/* 0104 */ beql   $t7, $at, .L26C
/* 0108 */ lbu    $t3, 0x1D($s0)
/* 010C */ lh     $v0, 0x1A($s0)
/* 0110 */ addiu  $at, $zero, 0x17A
/* 0114 */ beq    $v0, $at, .L12C
/* 0118 */ addiu  $at, $zero, 0x1E3
/* 011C */ beq    $v0, $at, .L184
/* 0120 */ or     $a0, $zero, $zero
/* 0124 */ b      .L244
/* 0128 */ lw     $a3, 0x2C($sp)
.L12C:
/* 012C */ lw     $t9, GOT_bitTableGet($gp)
/* 0130 */ addiu  $a0, $zero, 0x181
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ beqz   $v0, .L160
/* 0140 */ lw     $gp, 0x18($sp)
/* 0144 */ lw     $t8, 0x38($sp)
/* 0148 */ addiu  $a3, $zero, -0x1
/* 014C */ or     $a0, $zero, $zero
/* 0150 */ lhu    $t9, 0xB0($t8)
/* 0154 */ ori    $t0, $t9, 0x8000
/* 0158 */ b      .L244
/* 015C */ sh     $t0, 0xB0($t8)
.L160:
/* 0160 */ lw     $t9, GOT_bitTableSet($gp)
/* 0164 */ lh     $a0, 0x1A($s0)
/* 0168 */ or     $a1, $zero, $zero
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ addiu  $a3, $zero, 0xF
/* 017C */ b      .L244
/* 0180 */ addiu  $a0, $zero, 0x1
.L184:
/* 0184 */ lw     $t9, GOT_bitTableGet($gp)
/* 0188 */ addiu  $a0, $zero, 0x182
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x18($sp)
/* 0198 */ addiu  $a0, $zero, 0x183
/* 019C */ sb     $v0, 0x2B($sp)
/* 01A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x18($sp)
/* 01B0 */ lbu    $v1, 0x2B($sp)
/* 01B4 */ sll    $t1, $v0, 1
/* 01B8 */ lw     $t9, GOT_bitTableGet($gp)
/* 01BC */ or     $t2, $v1, $t1
/* 01C0 */ sb     $t2, 0x2B($sp)
/* 01C4 */ jalr   $t9
/* 01C8 */ addiu  $a0, $zero, 0x184
/* 01CC */ lbu    $v1, 0x2B($sp)
/* 01D0 */ sll    $t3, $v0, 2
/* 01D4 */ addiu  $at, $zero, 0x7
/* 01D8 */ or     $v1, $v1, $t3
/* 01DC */ andi   $a2, $v1, 0xFF
/* 01E0 */ bne    $a2, $at, .L204
/* 01E4 */ lw     $gp, 0x18($sp)
/* 01E8 */ lw     $t5, 0x38($sp)
/* 01EC */ addiu  $a3, $zero, -0x1
/* 01F0 */ addiu  $a0, $zero, 0x2
/* 01F4 */ lhu    $t6, 0xB0($t5)
/* 01F8 */ ori    $t7, $t6, 0x8000
/* 01FC */ b      .L244
/* 0200 */ sh     $t7, 0xB0($t5)
.L204:
/* 0204 */ lw     $t9, GOT_bitTableSet($gp)
/* 0208 */ lh     $a0, 0x1A($s0)
/* 020C */ sw     $a2, 0x20($sp)
/* 0210 */ jalr   $t9
/* 0214 */ or     $a1, $zero, $zero
/* 0218 */ lw     $a2, 0x20($sp)
/* 021C */ lw     $gp, 0x18($sp)
/* 0220 */ addiu  $a3, $zero, 0xD
/* 0224 */ andi   $t9, $a2, 0x4
/* 0228 */ beqz   $t9, .L244
/* 022C */ addiu  $a0, $zero, 0x1
/* 0230 */ andi   $t0, $a2, 0x2
/* 0234 */ beqz   $t0, .L244
/* 0238 */ addiu  $a3, $zero, 0xF
/* 023C */ ori    $t8, $a3, 0x10
/* 0240 */ or     $a3, $t8, $zero
.L244:
/* 0244 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0248 */ lw     $a1, 0x38($sp)
/* 024C */ or     $a2, $a3, $zero
/* 0250 */ lw     $t1, 0x0($t1)
/* 0254 */ lw     $t2, 0x0($t1)
/* 0258 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x18($sp)
/* 0268 */ lbu    $t3, 0x1D($s0)
.L26C:
/* 026C */ andi   $t4, $t3, 0x2
/* 0270 */ bnel   $t4, $zero, .L294
/* 0274 */ lw     $ra, 0x1C($sp)
/* 0278 */ lw     $t9, GOT_bitTableSet($gp)
/* 027C */ lh     $a0, 0x18($s0)
/* 0280 */ addiu  $a1, $zero, 0x1
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x18($sp)
.L290:
/* 0290 */ lw     $ra, 0x1C($sp)
.L294:
/* 0294 */ lw     $s0, 0x14($sp)
/* 0298 */ addiu  $sp, $sp, 0x38
/* 029C */ jr     $ra
/* 02A0 */ nop

# export 2
glabel DIMBridgeCogMai_update
/* 02A4 */ sw     $a0, 0x0($sp)
/* 02A8 */ jr     $ra
/* 02AC */ nop

# export 3
glabel DIMBridgeCogMai_print
/* 02B0 */ lui    $gp, 0x0
/* 02B4 */ ori    $gp, $gp, 0x0
/* 02B8 */ nop
/* 02BC */ addiu  $sp, $sp, -0x28
/* 02C0 */ sw     $ra, 0x24($sp)
/* 02C4 */ sw     $gp, 0x20($sp)
/* 02C8 */ lb     $t6, 0x3F($sp)
/* 02CC */ lw     $t7, 0x38($sp)
/* 02D0 */ lui    $at, 0x3F80
/* 02D4 */ beql   $t6, $zero, .L2F8
/* 02D8 */ lw     $ra, 0x24($sp)
/* 02DC */ lw     $t9, GOT_objDrawModel($gp)
/* 02E0 */ mtc1   $at, $f18
/* 02E4 */ sw     $t7, 0x10($sp)
/* 02E8 */ jalr   $t9
/* 02EC */ swc1   $f18, 0x14($sp)
/* 02F0 */ lw     $gp, 0x20($sp)
/* 02F4 */ lw     $ra, 0x24($sp)
.L2F8:
/* 02F8 */ addiu  $sp, $sp, 0x28
/* 02FC */ jr     $ra
/* 0300 */ nop

# export 4
glabel DIMBridgeCogMai_free
/* 0304 */ lui    $gp, 0x0
/* 0308 */ ori    $gp, $gp, 0x0
/* 030C */ nop
/* 0310 */ addiu  $sp, $sp, -0x20
/* 0314 */ sw     $ra, 0x1C($sp)
/* 0318 */ sw     $gp, 0x18($sp)
/* 031C */ sw     $a1, 0x24($sp)
/* 0320 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0324 */ addiu  $a1, $zero, 0x11
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $gp, 0x18($sp)
/* 0334 */ lw     $ra, 0x1C($sp)
/* 0338 */ addiu  $sp, $sp, 0x20
/* 033C */ jr     $ra
/* 0340 */ nop

# export 5
glabel DIMBridgeCogMai_getModelFlags
/* 0344 */ sw     $a0, 0x0($sp)
/* 0348 */ or     $v0, $zero, $zero
/* 034C */ jr     $ra
/* 0350 */ nop

# export 6
glabel DIMBridgeCogMai_getStateSize
/* 0354 */ sw     $a0, 0x0($sp)
/* 0358 */ sw     $a1, 0x4($sp)
/* 035C */ or     $v0, $zero, $zero
/* 0360 */ jr     $ra
/* 0364 */ nop

# Event 1 sets the bit from the placement.
glabel DIMBridgeCogMai_seqCallback
/* 0368 */ lui    $gp, 0x0
/* 036C */ ori    $gp, $gp, 0x0
/* 0370 */ nop
/* 0374 */ addiu  $sp, $sp, -0x20
/* 0378 */ sw     $ra, 0x1C($sp)
/* 037C */ sw     $gp, 0x18($sp)
/* 0380 */ sw     $a1, 0x24($sp)
/* 0384 */ sw     $a3, 0x2C($sp)
/* 0388 */ lw     $v0, 0x4C($a0)
/* 038C */ sb     $zero, 0x62($a2)
/* 0390 */ lbu    $t6, 0x1D($v0)
/* 0394 */ andi   $t7, $t6, 0x2
/* 0398 */ beql   $t7, $zero, .L3D4
/* 039C */ or     $v0, $zero, $zero
/* 03A0 */ lbu    $t8, 0x8D($a2)
/* 03A4 */ addiu  $at, $zero, 0x1
/* 03A8 */ bnel   $t8, $at, .L3D4
/* 03AC */ or     $v0, $zero, $zero
/* 03B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 03B4 */ lh     $a0, 0x18($v0)
/* 03B8 */ sw     $a2, 0x28($sp)
/* 03BC */ jalr   $t9
/* 03C0 */ addiu  $a1, $zero, 0x1
/* 03C4 */ lw     $a2, 0x28($sp)
/* 03C8 */ lw     $gp, 0x18($sp)
/* 03CC */ sb     $zero, 0x8D($a2)
/* 03D0 */ or     $v0, $zero, $zero
.L3D4:
/* 03D4 */ lw     $ra, 0x1C($sp)
/* 03D8 */ addiu  $sp, $sp, 0x20
/* 03DC */ jr     $ra
/* 03E0 */ nop
/* 03E4 */ nop
/* 03E8 */ nop
/* 03EC */ nop
