# DLL 592 (id 0x817F): WLseqobject (objects: WLseqobject)
# text 0x3A0, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WLseqobject_ctor
dll_dtor   WLseqobject_dtor
dll_export WLseqobject_setup  # 0
dll_export WLseqobject_control  # 1
dll_export WLseqobject_update  # 2
dll_export WLseqobject_print  # 3
dll_export WLseqobject_free  # 4
dll_export WLseqobject_getModelFlags  # 5
dll_export WLseqobject_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetGroup, 0x14
got_import gDLL_animseq, 0x18
got_import bitTableSet, 0x1C
got_import gDLL_screenfade, 0x20
got_import objDrawModel, 0x24
dll_gp_relocs
    .word WLseqobject_setup
    .word WLseqobject_control
    .word WLseqobject_print
    .word WLseqobject_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel WLseqobject_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WLseqobject_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WLseqobject_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lb     $t6, 0x18($a1)
/* 002C */ lw     $t8, GOT_text($gp)
/* 0030 */ addiu  $t9, $zero, 0x14
/* 0034 */ sll    $t7, $t6, 8
/* 0038 */ addiu  $t8, $t8, %lo(WLseqobject_seqCallback)
/* 003C */ sh     $t7, 0x0($a0)
/* 0040 */ sw     $t8, 0xBC($a0)
/* 0044 */ sw     $t9, 0xE0($a0)
/* 0048 */ jr     $ra
/* 004C */ nop

# export 1
glabel WLseqobject_control
/* 0050 */ lui    $gp, 0x0
/* 0054 */ ori    $gp, $gp, 0x0
/* 0058 */ nop
/* 005C */ addiu  $sp, $sp, -0x48
/* 0060 */ sw     $ra, 0x1C($sp)
/* 0064 */ sw     $gp, 0x18($sp)
/* 0068 */ or     $a1, $a0, $zero
/* 006C */ lw     $v0, 0x4C($a1)
/* 0070 */ addiu  $at, $zero, 0x8
/* 0074 */ lb     $v1, 0x19($v0)
/* 0078 */ beql   $v1, $zero, .L94
/* 007C */ lw     $t6, 0xDC($a1)
/* 0080 */ beql   $v1, $at, .L288
/* 0084 */ lw     $ra, 0x1C($sp)
/* 0088 */ b      .L288
/* 008C */ lw     $ra, 0x1C($sp)
/* 0090 */ lw     $t6, 0xDC($a1)
.L94:
/* 0094 */ bnel   $t6, $zero, .L288
/* 0098 */ lw     $ra, 0x1C($sp)
/* 009C */ lw     $t9, GOT_bitTableGet($gp)
/* 00A0 */ addiu  $a0, $zero, 0xA4
/* 00A4 */ sw     $a1, 0x48($sp)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ bnez   $v0, .L284
/* 00B4 */ lw     $gp, 0x18($sp)
/* 00B8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00BC */ addiu  $a0, $zero, 0x78
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ bnez   $v0, .L284
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ lw     $t9, GOT_objGetGroup($gp)
/* 00D4 */ addiu  $a0, $zero, 0x7
/* 00D8 */ addiu  $a1, $sp, 0x3C
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $t7, 0x3C($sp)
/* 00E8 */ lw     $gp, 0x18($sp)
/* 00EC */ or     $a2, $zero, $zero
/* 00F0 */ blez   $t7, .L1B0
/* 00F4 */ or     $a0, $zero, $zero
/* 00F8 */ andi   $a1, $t7, 0x3
/* 00FC */ beqz   $a1, .L13C
/* 0100 */ or     $a3, $a1, $zero
/* 0104 */ sll    $t8, $zero, 2
/* 0108 */ addu   $v1, $v0, $t8
/* 010C */ addiu  $a1, $zero, 0x139
.L110:
/* 0110 */ lw     $t9, 0x0($v1)
/* 0114 */ addiu  $a0, $a0, 0x1
/* 0118 */ lh     $t0, 0x46($t9)
/* 011C */ bne    $a1, $t0, .L128
/* 0120 */ nop
/* 0124 */ addiu  $a2, $zero, 0x1
.L128:
/* 0128 */ bne    $a3, $a0, .L110
/* 012C */ addiu  $v1, $v1, 0x4
/* 0130 */ lw     $t1, 0x3C($sp)
/* 0134 */ beq    $a0, $t1, .L1B0
/* 0138 */ nop
.L13C:
/* 013C */ lw     $t2, 0x3C($sp)
/* 0140 */ sll    $t4, $a0, 2
/* 0144 */ addu   $v1, $v0, $t4
/* 0148 */ sll    $t3, $t2, 2
/* 014C */ addu   $a3, $t3, $v0
/* 0150 */ addiu  $a1, $zero, 0x139
/* 0154 */ lw     $t5, 0x0($v1)
.L158:
/* 0158 */ lh     $t6, 0x46($t5)
/* 015C */ bnel   $a1, $t6, .L16C
/* 0160 */ lw     $t7, 0x4($v1)
/* 0164 */ addiu  $a2, $zero, 0x1
/* 0168 */ lw     $t7, 0x4($v1)
.L16C:
/* 016C */ lh     $t8, 0x46($t7)
/* 0170 */ bnel   $a1, $t8, .L180
/* 0174 */ lw     $t9, 0x8($v1)
/* 0178 */ addiu  $a2, $zero, 0x1
/* 017C */ lw     $t9, 0x8($v1)
.L180:
/* 0180 */ lh     $t0, 0x46($t9)
/* 0184 */ bnel   $a1, $t0, .L194
/* 0188 */ lw     $t1, 0xC($v1)
/* 018C */ addiu  $a2, $zero, 0x1
/* 0190 */ lw     $t1, 0xC($v1)
.L194:
/* 0194 */ addiu  $v1, $v1, 0x10
/* 0198 */ lh     $t2, 0x46($t1)
/* 019C */ bne    $a1, $t2, .L1A8
/* 01A0 */ nop
/* 01A4 */ addiu  $a2, $zero, 0x1
.L1A8:
/* 01A8 */ bnel   $v1, $a3, .L158
/* 01AC */ lw     $t5, 0x0($v1)
.L1B0:
/* 01B0 */ beqz   $a2, .L240
/* 01B4 */ lw     $t2, 0x48($sp)
/* 01B8 */ lw     $a3, 0x48($sp)
/* 01BC */ lw     $t3, 0xE0($a3)
/* 01C0 */ bnez   $t3, .L218
/* 01C4 */ nop
/* 01C8 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 01CC */ or     $a0, $zero, $zero
/* 01D0 */ or     $a1, $a3, $zero
/* 01D4 */ lw     $t4, 0x0($t4)
/* 01D8 */ addiu  $a2, $zero, -0x1
/* 01DC */ lw     $t5, 0x0($t4)
/* 01E0 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lw     $t7, 0x48($sp)
/* 01F0 */ lw     $gp, 0x18($sp)
/* 01F4 */ addiu  $t6, $zero, 0x1
/* 01F8 */ sw     $t6, 0xDC($t7)
/* 01FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0200 */ addiu  $a0, $zero, 0xA4
/* 0204 */ addiu  $a1, $zero, 0x1
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ b      .L26C
/* 0214 */ lw     $gp, 0x18($sp)
.L218:
/* 0218 */ lw     $t8, GOT_gDLL_screenfade($gp)
/* 021C */ addiu  $a0, $zero, 0x50
/* 0220 */ addiu  $a1, $zero, 0x1
/* 0224 */ lw     $t8, 0x0($t8)
/* 0228 */ lw     $t0, 0x0($t8)
/* 022C */ lw     $t9, 0xC($t0)  # gDLL_screenfade[2]
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ b      .L26C
/* 023C */ lw     $gp, 0x18($sp)
.L240:
/* 0240 */ lw     $t3, GOT_gDLL_screenfade($gp)
/* 0244 */ addiu  $t1, $zero, 0x14
/* 0248 */ sw     $t1, 0xE0($t2)
/* 024C */ lw     $t3, 0x0($t3)
/* 0250 */ addiu  $a0, $zero, 0x50
/* 0254 */ addiu  $a1, $zero, 0x1
/* 0258 */ lw     $t4, 0x0($t3)
/* 025C */ lw     $t9, 0xC($t4)  # gDLL_screenfade[2]
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x18($sp)
.L26C:
/* 026C */ lw     $v0, 0x48($sp)
/* 0270 */ lw     $t5, 0xE0($v0)
/* 0274 */ addiu  $t6, $t5, -0x1
/* 0278 */ bgez   $t6, .L284
/* 027C */ sw     $t6, 0xE0($v0)
/* 0280 */ sw     $zero, 0xE0($v0)
.L284:
/* 0284 */ lw     $ra, 0x1C($sp)
.L288:
/* 0288 */ addiu  $sp, $sp, 0x48
/* 028C */ jr     $ra
/* 0290 */ nop

# export 2
glabel WLseqobject_update
/* 0294 */ sw     $a0, 0x0($sp)
/* 0298 */ jr     $ra
/* 029C */ nop

# export 3
glabel WLseqobject_print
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
/* 02CC */ lw     $t9, GOT_objDrawModel($gp)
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
glabel WLseqobject_free
/* 02F4 */ sw     $a0, 0x0($sp)
/* 02F8 */ sw     $a1, 0x4($sp)
/* 02FC */ jr     $ra
/* 0300 */ nop

# export 5
glabel WLseqobject_getModelFlags
/* 0304 */ sw     $a0, 0x0($sp)
/* 0308 */ or     $v0, $zero, $zero
/* 030C */ jr     $ra
/* 0310 */ nop

# export 6
glabel WLseqobject_getStateSize
/* 0314 */ sw     $a0, 0x0($sp)
/* 0318 */ sw     $a1, 0x4($sp)
/* 031C */ addiu  $v0, $zero, 0x1
/* 0320 */ jr     $ra
/* 0324 */ nop

# sequence callback; event 1 flips a byte
glabel WLseqobject_seqCallback
/* 0328 */ lui    $gp, 0x0
/* 032C */ ori    $gp, $gp, 0x0
/* 0330 */ nop
/* 0334 */ sw     $a1, 0x4($sp)
/* 0338 */ sw     $a3, 0xC($sp)
/* 033C */ lbu    $v1, 0x98($a2)
/* 0340 */ blez   $v1, .L388
/* 0344 */ addu   $a0, $v1, $a2
/* 0348 */ lw     $v1, GOT_data($gp)
/* 034C */ or     $v0, $a2, $zero
/* 0350 */ addiu  $a1, $zero, 0x1
/* 0354 */ lbu    $v1, %lo(data_0)($v1)
/* 0358 */ lbu    $t6, 0x8E($v0)
.L35C:
/* 035C */ addiu  $v0, $v0, 0x1
/* 0360 */ sltu   $at, $v0, $a0
/* 0364 */ bne    $a1, $t6, .L378
/* 0368 */ nop
/* 036C */ subu   $v1, $a1, $v1
/* 0370 */ andi   $t7, $v1, 0xFF
/* 0374 */ or     $v1, $t7, $zero
.L378:
/* 0378 */ bnel   $at, $zero, .L35C
/* 037C */ lbu    $t6, 0x8E($v0)
/* 0380 */ lw     $at, GOT_data($gp)
/* 0384 */ sb     $v1, %lo(data_0)($at)
.L388:
/* 0388 */ sb     $zero, 0x8D($a2)
/* 038C */ sb     $zero, 0x62($a2)
/* 0390 */ or     $v0, $zero, $zero
/* 0394 */ jr     $ra
/* 0398 */ nop
/* 039C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
