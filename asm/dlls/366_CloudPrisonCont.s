# DLL 366 (id 0x809D): CloudPrisonCont (objects: CloudPrisonCont)
# text 0x3D0, rodata 0x40, data 0x10, bss 0x130
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CloudPrisonCont_ctor
dll_dtor   CloudPrisonCont_dtor
dll_export CloudPrisonCont_setup  # 0
dll_export CloudPrisonCont_control  # 1
dll_export CloudPrisonCont_update  # 2
dll_export CloudPrisonCont_print  # 3
dll_export CloudPrisonCont_free  # 4
dll_export CloudPrisonCont_getModelFlags  # 5
dll_export CloudPrisonCont_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import gDLL_curves, 0x14
got_import objPopMessage, 0x18
got_import objSendMessage, 0x1C
got_import objDrawModel, 0x20
dll_gp_relocs
    .word CloudPrisonCont_ctor
    .word CloudPrisonCont_setup
    .word CloudPrisonCont_control
    .word CloudPrisonCont_print
dll_data_relocs
dll_got_end

dll_text

glabel CloudPrisonCont_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $at, GOT_data($gp)
/* 0014 */ addiu  $t6, $zero, 0x1
/* 0018 */ sb     $t6, %lo(data_0)($at)
/* 001C */ jr     $ra
/* 0020 */ nop

glabel CloudPrisonCont_dtor
/* 0024 */ sw     $a0, 0x0($sp)
/* 0028 */ jr     $ra
/* 002C */ nop

# export 0
glabel CloudPrisonCont_setup
/* 0030 */ lui    $gp, 0x0
/* 0034 */ ori    $gp, $gp, 0x0
/* 0038 */ nop
/* 003C */ addiu  $sp, $sp, -0x20
/* 0040 */ sw     $ra, 0x1C($sp)
/* 0044 */ sw     $gp, 0x18($sp)
/* 0048 */ sw     $a1, 0x24($sp)
/* 004C */ sw     $a2, 0x28($sp)
/* 0050 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0054 */ addiu  $a1, $zero, 0xA
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $ra, 0x1C($sp)
/* 0068 */ addiu  $sp, $sp, 0x20
/* 006C */ jr     $ra
/* 0070 */ nop

# export 1
glabel CloudPrisonCont_control
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x60
/* 0084 */ sw     $s0, 0x18($sp)
/* 0088 */ lw     $s0, GOT_data($gp)
/* 008C */ sw     $s2, 0x20($sp)
/* 0090 */ or     $s2, $a0, $zero
/* 0094 */ sw     $ra, 0x2C($sp)
/* 0098 */ sw     $gp, 0x28($sp)
/* 009C */ sw     $s3, 0x24($sp)
/* 00A0 */ sw     $s1, 0x1C($sp)
/* 00A4 */ addiu  $s0, $s0, %lo(data_0)
/* 00A8 */ lb     $t6, 0x0($s0)
/* 00AC */ sw     $zero, 0x50($sp)
/* 00B0 */ beqz   $t6, .L108
/* 00B4 */ nop
/* 00B8 */ lw     $t7, GOT_gDLL_curves($gp)
/* 00BC */ addiu  $a0, $zero, 0x8
/* 00C0 */ lw     $t7, 0x0($t7)
/* 00C4 */ lw     $t8, 0x0($t7)
/* 00C8 */ lw     $t9, 0x40($t8)  # gDLL_curves[15]
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x28($sp)
/* 00D8 */ addiu  $at, $zero, -0x1
/* 00DC */ lw     $v1, GOT_bss($gp)
/* 00E0 */ addiu  $v1, $v1, %lo(bss_0)
/* 00E4 */ beq    $v0, $at, .L104
/* 00E8 */ sw     $v0, 0x0($v1)
/* 00EC */ lw     $t9, GOT_text($gp)
/* 00F0 */ or     $a0, $s2, $zero
/* 00F4 */ addiu  $t9, $t9, %lo(CloudPrisonCont_emptyStart)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x28($sp)
.L104:
/* 0104 */ sb     $zero, 0x0($s0)
.L108:
/* 0108 */ lw     $s3, GOT_data($gp)
/* 010C */ or     $a0, $s2, $zero
/* 0110 */ addiu  $a1, $sp, 0x5C
/* 0114 */ addiu  $s3, $s3, %lo(data_4)
/* 0118 */ sb     $zero, 0x0($s3)
/* 011C */ lw     $t9, GOT_objPopMessage($gp)
/* 0120 */ addiu  $a2, $sp, 0x58
/* 0124 */ addiu  $a3, $sp, 0x50
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ beqz   $v0, .L310
/* 0134 */ lw     $gp, 0x28($sp)
/* 0138 */ lw     $s1, GOT_data($gp)
/* 013C */ lw     $s0, GOT_bss($gp)
/* 0140 */ addiu  $s1, $s1, %lo(data_8)
/* 0144 */ addiu  $s0, $s0, %lo(bss_90)
.L148:
/* 0148 */ lw     $a1, 0x5C($sp)
/* 014C */ lui    $at, 0xFFF0
/* 0150 */ ori    $at, $at, 0xFFFC
/* 0154 */ addu   $t2, $a1, $at
/* 0158 */ sltiu  $at, $t2, 0x5
/* 015C */ beqz   $at, .L2BC
/* 0160 */ lw     $a0, 0x58($sp)
/* 0164 */ lw     $at, GOT_ro($gp)
/* 0168 */ sll    $t2, $t2, 2
/* 016C */ addu   $at, $at, $t2
/* 0170 */ lw     $t2, %lo(jtbl_20)($at)
/* 0174 */ addu   $t2, $t2, $gp
/* 0178 */ jr     $t2
/* 017C */ nop
.L180:
/* 0180 */ lw     $t4, 0x58($sp)
/* 0184 */ lb     $t3, 0xAC($s2)
/* 0188 */ or     $a2, $s2, $zero
/* 018C */ lb     $t5, 0xAC($t4)
/* 0190 */ bne    $t3, $t5, .L2F0
/* 0194 */ nop
/* 0198 */ lb     $a3, 0x0($s1)
/* 019C */ or     $a1, $zero, $zero
/* 01A0 */ blez   $a3, .L1E4
/* 01A4 */ sll    $t1, $a3, 3
/* 01A8 */ lw     $t6, GOT_bss($gp)
/* 01AC */ sll    $t7, $a3, 3
/* 01B0 */ or     $a0, $t4, $zero
/* 01B4 */ addiu  $v0, $t6, %lo(bss_90)
/* 01B8 */ addu   $v1, $t7, $v0
/* 01BC */ lw     $t8, 0x0($v0)
.L1C0:
/* 01C0 */ lw     $t9, 0x50($sp)
/* 01C4 */ bnel   $a0, $t8, .L1D8
/* 01C8 */ addiu  $v0, $v0, 0x8
/* 01CC */ sh     $t9, 0x4($v0)
/* 01D0 */ addiu  $a1, $zero, 0x1
/* 01D4 */ addiu  $v0, $v0, 0x8
.L1D8:
/* 01D8 */ sltu   $at, $v0, $v1
/* 01DC */ bnel   $at, $zero, .L1C0
/* 01E0 */ lw     $t8, 0x0($v0)
.L1E4:
/* 01E4 */ bnez   $a1, .L208
/* 01E8 */ lw     $a0, 0x58($sp)
/* 01EC */ lw     $t2, 0x50($sp)
/* 01F0 */ addu   $v0, $s0, $t1
/* 01F4 */ addiu  $t3, $a3, 0x1
/* 01F8 */ sw     $a0, 0x0($v0)
/* 01FC */ sb     $zero, 0x6($v0)
/* 0200 */ sb     $t3, 0x0($s1)
/* 0204 */ sh     $t2, 0x4($v0)
.L208:
/* 0208 */ lw     $t9, GOT_objSendMessage($gp)
/* 020C */ lui    $a1, 0xF
/* 0210 */ ori    $a1, $a1, 0x3
/* 0214 */ jalr   $t9
/* 0218 */ or     $a3, $zero, $zero
/* 021C */ b      .L2F0
/* 0220 */ lw     $gp, 0x28($sp)
.L224:
/* 0224 */ lb     $a3, 0x0($s1)
/* 0228 */ or     $a2, $zero, $zero
/* 022C */ blez   $a3, .L268
/* 0230 */ addiu  $t8, $a3, -0x1
/* 0234 */ lw     $t5, GOT_bss($gp)
/* 0238 */ lw     $a0, 0x58($sp)
/* 023C */ lw     $t5, %lo(bss_90)($t5)
/* 0240 */ beql   $a0, $t5, .L26C
/* 0244 */ sb     $t8, 0x0($s1)
/* 0248 */ addiu  $a2, $a2, 0x1
.L24C:
/* 024C */ slt    $at, $a2, $a3
/* 0250 */ beqz   $at, .L268
/* 0254 */ sll    $t7, $a2, 3
/* 0258 */ addu   $t6, $s0, $t7
/* 025C */ lw     $t4, 0x0($t6)
/* 0260 */ bnel   $a0, $t4, .L24C
/* 0264 */ addiu  $a2, $a2, 0x1
.L268:
/* 0268 */ sb     $t8, 0x0($s1)
.L26C:
/* 026C */ lb     $t0, 0x0($s1)
/* 0270 */ sll    $t1, $a2, 3
/* 0274 */ slt    $at, $a2, $t0
/* 0278 */ beqz   $at, .L2F0
/* 027C */ sll    $t9, $t0, 3
/* 0280 */ lw     $t2, GOT_bss($gp)
/* 0284 */ addu   $v0, $s0, $t9
/* 0288 */ lw     $v1, 0x0($v0)
/* 028C */ addiu  $t2, $t2, %lo(bss_90)
/* 0290 */ addu   $a3, $t1, $t2
/* 0294 */ lh     $a0, 0x4($v0)
/* 0298 */ lb     $a1, 0x6($v0)
.L29C:
/* 029C */ addiu  $v0, $v0, -0x8
/* 02A0 */ sltu   $at, $a3, $v0
/* 02A4 */ sw     $v1, 0x0($v0)
/* 02A8 */ sh     $a0, 0x4($v0)
/* 02AC */ bnez   $at, .L29C
/* 02B0 */ sb     $a1, 0x6($v0)
/* 02B4 */ b      .L2F0
/* 02B8 */ nop
.L2BC:
/* 02BC */ lb     $v1, 0x0($s3)
/* 02C0 */ lw     $t5, GOT_bss($gp)
/* 02C4 */ lw     $t7, 0x50($sp)
/* 02C8 */ sll    $t3, $v1, 2
/* 02CC */ subu   $t3, $t3, $v1
/* 02D0 */ sll    $t3, $t3, 2
/* 02D4 */ addiu  $t5, $t5, %lo(bss_8)
/* 02D8 */ addu   $v0, $t3, $t5
/* 02DC */ addiu  $t6, $v1, 0x1
/* 02E0 */ sw     $a0, 0x4($v0)
/* 02E4 */ sw     $a1, 0x0($v0)
/* 02E8 */ sb     $t6, 0x0($s3)
/* 02EC */ sw     $t7, 0x8($v0)
.L2F0:
/* 02F0 */ lw     $t9, GOT_objPopMessage($gp)
/* 02F4 */ or     $a0, $s2, $zero
/* 02F8 */ addiu  $a1, $sp, 0x5C
/* 02FC */ addiu  $a2, $sp, 0x58
/* 0300 */ jalr   $t9
/* 0304 */ addiu  $a3, $sp, 0x50
/* 0308 */ bnez   $v0, .L148
/* 030C */ lw     $gp, 0x28($sp)
.L310:
/* 0310 */ lw     $ra, 0x2C($sp)
/* 0314 */ lw     $s0, 0x18($sp)
/* 0318 */ lw     $s1, 0x1C($sp)
/* 031C */ lw     $s2, 0x20($sp)
/* 0320 */ lw     $s3, 0x24($sp)
/* 0324 */ jr     $ra
/* 0328 */ addiu  $sp, $sp, 0x60

# export 2
glabel CloudPrisonCont_update
/* 032C */ sw     $a0, 0x0($sp)
/* 0330 */ jr     $ra
/* 0334 */ nop

# export 3
glabel CloudPrisonCont_print
/* 0338 */ lui    $gp, 0x0
/* 033C */ ori    $gp, $gp, 0x0
/* 0340 */ nop
/* 0344 */ addiu  $sp, $sp, -0x28
/* 0348 */ sw     $ra, 0x24($sp)
/* 034C */ sw     $gp, 0x20($sp)
/* 0350 */ lb     $t6, 0x3F($sp)
/* 0354 */ lw     $t7, 0x38($sp)
/* 0358 */ lui    $at, 0x3F80
/* 035C */ beql   $t6, $zero, .L380
/* 0360 */ lw     $ra, 0x24($sp)
/* 0364 */ lw     $t9, GOT_objDrawModel($gp)
/* 0368 */ mtc1   $at, $f18
/* 036C */ sw     $t7, 0x10($sp)
/* 0370 */ jalr   $t9
/* 0374 */ swc1   $f18, 0x14($sp)
/* 0378 */ lw     $gp, 0x20($sp)
/* 037C */ lw     $ra, 0x24($sp)
.L380:
/* 0380 */ addiu  $sp, $sp, 0x28
/* 0384 */ jr     $ra
/* 0388 */ nop

# export 4
glabel CloudPrisonCont_free
/* 038C */ sw     $a0, 0x0($sp)
/* 0390 */ sw     $a1, 0x4($sp)
/* 0394 */ jr     $ra
/* 0398 */ nop

# export 5
glabel CloudPrisonCont_getModelFlags
/* 039C */ sw     $a0, 0x0($sp)
/* 03A0 */ or     $v0, $zero, $zero
/* 03A4 */ jr     $ra
/* 03A8 */ nop

# export 6
glabel CloudPrisonCont_getStateSize
/* 03AC */ sw     $a0, 0x0($sp)
/* 03B0 */ sw     $a1, 0x4($sp)
/* 03B4 */ or     $v0, $zero, $zero
/* 03B8 */ jr     $ra
/* 03BC */ nop

# called once when route tag 8 exists; does nothing
glabel CloudPrisonCont_emptyStart
/* 03C0 */ sw     $a0, 0x0($sp)
/* 03C4 */ jr     $ra
/* 03C8 */ nop
/* 03CC */ nop

dll_rodata
ro_0:
    .asciz "Pause\n"
    .balign 4
    .asciz "Continue\n"
    .balign 4
    .asciz "Level sync\n"
    .balign 4
jtbl_20:
    .gpword .L180
    .gpword .L2F0
    .gpword .L2F0
    .gpword .L2F0
    .gpword .L224
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x01000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x88
bss_90: .space 0xA0
