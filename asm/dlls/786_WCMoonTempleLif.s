# DLL 786 (id 0x8241): WCMoonTempleLif (objects: WCMoonTempleLif, WCSunTempleLift)
# text 0x320, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCMoonTempleLif_ctor
dll_dtor   WCMoonTempleLif_dtor
dll_export WCMoonTempleLif_setup  # 0
dll_export WCMoonTempleLif_control  # 1
dll_export WCMoonTempleLif_update  # 2
dll_export WCMoonTempleLif_print  # 3
dll_export WCMoonTempleLif_free  # 4
dll_export WCMoonTempleLif_getModelFlags  # 5
dll_export WCMoonTempleLif_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import gDLL_animseq, 0x14
got_import func_80023914, 0x18
got_import func_80035000, 0x1C
dll_gp_relocs
    .word WCMoonTempleLif_control
    .word WCMoonTempleLif_print
dll_data_relocs
dll_got_end

dll_text

glabel WCMoonTempleLif_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCMoonTempleLif_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCMoonTempleLif_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x18($a1)
/* 0020 */ sll    $t7, $t6, 8
/* 0024 */ sh     $t7, 0x0($a0)
/* 0028 */ jr     $ra
/* 002C */ nop

# export 1
glabel WCMoonTempleLif_control
/* 0030 */ lui    $gp, 0x0
/* 0034 */ ori    $gp, $gp, 0x0
/* 0038 */ nop
/* 003C */ addiu  $sp, $sp, -0x48
/* 0040 */ sdc1   $f22, 0x18($sp)
/* 0044 */ sw     $s3, 0x30($sp)
/* 0048 */ mtc1   $zero, $f22
/* 004C */ or     $s3, $a0, $zero
/* 0050 */ sw     $ra, 0x44($sp)
/* 0054 */ sw     $gp, 0x40($sp)
/* 0058 */ sw     $s6, 0x3C($sp)
/* 005C */ sw     $s5, 0x38($sp)
/* 0060 */ sw     $s4, 0x34($sp)
/* 0064 */ sw     $s2, 0x2C($sp)
/* 0068 */ sw     $s1, 0x28($sp)
/* 006C */ sw     $s0, 0x24($sp)
/* 0070 */ sdc1   $f20, 0x10($sp)
/* 0074 */ lw     $s2, 0xB8($s3)
/* 0078 */ lw     $at, GOT_D_8008C958($gp)
/* 007C */ lwc1   $f4, 0x0($s2)
/* 0080 */ lwc1   $f6, 0x0($at)
/* 0084 */ sub.s  $f8, $f4, $f6
/* 0088 */ swc1   $f8, 0x0($s2)
/* 008C */ lwc1   $f10, 0x0($s2)
/* 0090 */ c.lt.s $f10, $f22
/* 0094 */ nop
/* 0098 */ bc1fl  .LA8
/* 009C */ lbu    $t6, 0x4($s2)
/* 00A0 */ swc1   $f22, 0x0($s2)
/* 00A4 */ lbu    $t6, 0x4($s2)
.LA8:
/* 00A8 */ bnel   $t6, $zero, .L18C
/* 00AC */ lw     $v1, 0x58($s3)
/* 00B0 */ lw     $v1, 0x58($s3)
/* 00B4 */ lb     $v0, 0x10F($v1)
/* 00B8 */ blezl  $v0, .L258
/* 00BC */ lw     $ra, 0x44($sp)
/* 00C0 */ blez   $v0, .L254
/* 00C4 */ or     $s0, $zero, $zero
/* 00C8 */ lui    $at, 0x4396
/* 00CC */ mtc1   $at, $f20
/* 00D0 */ or     $s1, $zero, $zero
/* 00D4 */ addiu  $s6, $zero, 0x1
/* 00D8 */ lw     $s5, GOT_gDLL_animseq($gp)
/* 00DC */ addiu  $s4, $zero, 0x21
/* 00E0 */ addu   $t7, $v1, $s1
.LE4:
/* 00E4 */ lw     $v0, 0x100($t7)
/* 00E8 */ lh     $t8, 0x46($v0)
/* 00EC */ bnel   $t8, $zero, .L168
/* 00F0 */ lw     $v1, 0x58($s3)
/* 00F4 */ lw     $t9, GOT_func_80023914($gp)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lwc1   $f16, 0x0($s2)
/* 0104 */ lw     $gp, 0x40($sp)
/* 0108 */ or     $a0, $v0, $zero
/* 010C */ c.le.s $f16, $f22
/* 0110 */ nop
/* 0114 */ bc1fl  .L168
/* 0118 */ lw     $v1, 0x58($s3)
/* 011C */ lw     $t9, 0x68($v0)
/* 0120 */ lw     $t0, 0x0($t9)
/* 0124 */ lw     $t9, 0x11C($t0)
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ bne    $v0, $s4, .L164
/* 0134 */ lw     $gp, 0x40($sp)
/* 0138 */ lw     $t1, 0x0($s5)
/* 013C */ or     $a0, $zero, $zero
/* 0140 */ or     $a1, $s3, $zero
/* 0144 */ lw     $t2, 0x0($t1)
/* 0148 */ addiu  $a2, $zero, -0x1
/* 014C */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x40($sp)
/* 015C */ sb     $s6, 0x4($s2)
/* 0160 */ swc1   $f20, 0x0($s2)
.L164:
/* 0164 */ lw     $v1, 0x58($s3)
.L168:
/* 0168 */ addiu  $s0, $s0, 0x1
/* 016C */ addiu  $s1, $s1, 0x4
/* 0170 */ lb     $t3, 0x10F($v1)
/* 0174 */ slt    $at, $s0, $t3
/* 0178 */ bnel   $at, $zero, .LE4
/* 017C */ addu   $t7, $v1, $s1
/* 0180 */ b      .L258
/* 0184 */ lw     $ra, 0x44($sp)
/* 0188 */ lw     $v1, 0x58($s3)
.L18C:
/* 018C */ lb     $v0, 0x10F($v1)
/* 0190 */ blezl  $v0, .L258
/* 0194 */ lw     $ra, 0x44($sp)
/* 0198 */ blez   $v0, .L254
/* 019C */ or     $s0, $zero, $zero
/* 01A0 */ lui    $at, 0x4396
/* 01A4 */ mtc1   $at, $f20
/* 01A8 */ or     $s1, $zero, $zero
/* 01AC */ lw     $s5, GOT_gDLL_animseq($gp)
/* 01B0 */ addiu  $s4, $zero, 0x21
/* 01B4 */ addu   $t4, $v1, $s1
.L1B8:
/* 01B8 */ lw     $v0, 0x100($t4)
/* 01BC */ lh     $t5, 0x46($v0)
/* 01C0 */ bnel   $t5, $zero, .L23C
/* 01C4 */ lw     $v1, 0x58($s3)
/* 01C8 */ lw     $t9, GOT_func_80023914($gp)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lwc1   $f18, 0x0($s2)
/* 01D8 */ lw     $gp, 0x40($sp)
/* 01DC */ or     $a0, $v0, $zero
/* 01E0 */ c.le.s $f18, $f22
/* 01E4 */ nop
/* 01E8 */ bc1fl  .L23C
/* 01EC */ lw     $v1, 0x58($s3)
/* 01F0 */ lw     $t6, 0x68($v0)
/* 01F4 */ lw     $t7, 0x0($t6)
/* 01F8 */ lw     $t9, 0x11C($t7)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ bne    $v0, $s4, .L238
/* 0208 */ lw     $gp, 0x40($sp)
/* 020C */ lw     $t8, 0x0($s5)
/* 0210 */ addiu  $a0, $zero, 0x1
/* 0214 */ or     $a1, $s3, $zero
/* 0218 */ lw     $t0, 0x0($t8)
/* 021C */ addiu  $a2, $zero, -0x1
/* 0220 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x40($sp)
/* 0230 */ sb     $zero, 0x4($s2)
/* 0234 */ swc1   $f20, 0x0($s2)
.L238:
/* 0238 */ lw     $v1, 0x58($s3)
.L23C:
/* 023C */ addiu  $s0, $s0, 0x1
/* 0240 */ addiu  $s1, $s1, 0x4
/* 0244 */ lb     $t1, 0x10F($v1)
/* 0248 */ slt    $at, $s0, $t1
/* 024C */ bnel   $at, $zero, .L1B8
/* 0250 */ addu   $t4, $v1, $s1
.L254:
/* 0254 */ lw     $ra, 0x44($sp)
.L258:
/* 0258 */ ldc1   $f20, 0x10($sp)
/* 025C */ ldc1   $f22, 0x18($sp)
/* 0260 */ lw     $s0, 0x24($sp)
/* 0264 */ lw     $s1, 0x28($sp)
/* 0268 */ lw     $s2, 0x2C($sp)
/* 026C */ lw     $s3, 0x30($sp)
/* 0270 */ lw     $s4, 0x34($sp)
/* 0274 */ lw     $s5, 0x38($sp)
/* 0278 */ lw     $s6, 0x3C($sp)
/* 027C */ jr     $ra
/* 0280 */ addiu  $sp, $sp, 0x48

# export 2
glabel WCMoonTempleLif_update
/* 0284 */ sw     $a0, 0x0($sp)
/* 0288 */ jr     $ra
/* 028C */ nop

# export 3
glabel WCMoonTempleLif_print
/* 0290 */ lui    $gp, 0x0
/* 0294 */ ori    $gp, $gp, 0x0
/* 0298 */ nop
/* 029C */ addiu  $sp, $sp, -0x28
/* 02A0 */ sw     $ra, 0x24($sp)
/* 02A4 */ sw     $gp, 0x20($sp)
/* 02A8 */ lb     $t6, 0x3F($sp)
/* 02AC */ lw     $t7, 0x38($sp)
/* 02B0 */ lui    $at, 0x3F80
/* 02B4 */ beql   $t6, $zero, .L2D8
/* 02B8 */ lw     $ra, 0x24($sp)
/* 02BC */ lw     $t9, GOT_func_80035000($gp)
/* 02C0 */ mtc1   $at, $f18
/* 02C4 */ sw     $t7, 0x10($sp)
/* 02C8 */ jalr   $t9
/* 02CC */ swc1   $f18, 0x14($sp)
/* 02D0 */ lw     $gp, 0x20($sp)
/* 02D4 */ lw     $ra, 0x24($sp)
.L2D8:
/* 02D8 */ addiu  $sp, $sp, 0x28
/* 02DC */ jr     $ra
/* 02E0 */ nop

# export 4
glabel WCMoonTempleLif_free
/* 02E4 */ sw     $a0, 0x0($sp)
/* 02E8 */ sw     $a1, 0x4($sp)
/* 02EC */ jr     $ra
/* 02F0 */ nop

# export 5
glabel WCMoonTempleLif_getModelFlags
/* 02F4 */ sw     $a0, 0x0($sp)
/* 02F8 */ or     $v0, $zero, $zero
/* 02FC */ jr     $ra
/* 0300 */ nop

# export 6
glabel WCMoonTempleLif_getStateSize
/* 0304 */ sw     $a0, 0x0($sp)
/* 0308 */ sw     $a1, 0x4($sp)
/* 030C */ addiu  $v0, $zero, 0x8
/* 0310 */ jr     $ra
/* 0314 */ nop
/* 0318 */ nop
/* 031C */ nop
