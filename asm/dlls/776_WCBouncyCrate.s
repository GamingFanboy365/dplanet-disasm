# DLL 776 (id 0x8237): WCBouncyCrate (objects: WCBouncyCrate)
# text 0x2F0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCBouncyCrate_ctor
dll_dtor   WCBouncyCrate_dtor
dll_export WCBouncyCrate_setup  # 0
dll_export WCBouncyCrate_control  # 1
dll_export WCBouncyCrate_update  # 2
dll_export WCBouncyCrate_print  # 3
dll_export WCBouncyCrate_free  # 4
dll_export WCBouncyCrate_getModelFlags  # 5
dll_export WCBouncyCrate_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import objDrawModel, 0x14
got_import objFindNearestInGroup, 0x18
dll_gp_relocs
    .word WCBouncyCrate_control
    .word WCBouncyCrate_print
    .word WCBouncyCrate_getJumpSpeed
dll_data_relocs
dll_got_end

dll_text

glabel WCBouncyCrate_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCBouncyCrate_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCBouncyCrate_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lw     $v0, 0xB8($a0)
/* 0020 */ lwc1   $f4, 0xC($a1)
/* 0024 */ addiu  $t6, $zero, 0x28
/* 0028 */ sh     $t6, 0x8($v0)
/* 002C */ swc1   $f4, 0x0($v0)
/* 0030 */ jr     $ra
/* 0034 */ nop

# export 1
glabel WCBouncyCrate_control
/* 0038 */ lui    $gp, 0x0
/* 003C */ ori    $gp, $gp, 0x0
/* 0040 */ nop
/* 0044 */ addiu  $sp, $sp, -0x28
/* 0048 */ sw     $ra, 0x1C($sp)
/* 004C */ sw     $gp, 0x18($sp)
/* 0050 */ lw     $v0, 0xB8($a0)
/* 0054 */ lbu    $t6, 0xA($v0)
/* 0058 */ andi   $t7, $t6, 0x1
/* 005C */ bnez   $t7, .LD4
/* 0060 */ nop
/* 0064 */ lh     $t8, 0x8($v0)
/* 0068 */ lw     $v1, GOT_D_8008C958($gp)
/* 006C */ mtc1   $t8, $f4
/* 0070 */ lwc1   $f8, 0x0($v1)
/* 0074 */ cvt.s.w $f6, $f4
/* 0078 */ sub.s  $f10, $f6, $f8
/* 007C */ trunc.w.s $f16, $f10
/* 0080 */ mfc1   $t0, $f16
/* 0084 */ nop
/* 0088 */ sh     $t0, 0x8($v0)
/* 008C */ lh     $t1, 0x8($v0)
/* 0090 */ bgtzl  $t1, .L184
/* 0094 */ lw     $ra, 0x1C($sp)
/* 0098 */ lw     $t9, GOT_text($gp)
/* 009C */ sw     $v0, 0x24($sp)
/* 00A0 */ sw     $a0, 0x28($sp)
/* 00A4 */ addiu  $t9, $t9, %lo(WCBouncyCrate_getJumpSpeed)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $a0, 0x28($sp)
/* 00B4 */ lw     $v0, 0x24($sp)
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ swc1   $f0, 0x28($a0)
/* 00C0 */ lbu    $t2, 0xA($v0)
/* 00C4 */ sb     $zero, 0xB($v0)
/* 00C8 */ ori    $t3, $t2, 0x1
/* 00CC */ b      .L180
/* 00D0 */ sb     $t3, 0xA($v0)
.LD4:
/* 00D4 */ lw     $v1, GOT_D_8008C958($gp)
/* 00D8 */ lw     $at, GOT_ro($gp)
/* 00DC */ lwc1   $f8, 0x28($a0)
/* 00E0 */ lwc1   $f4, 0x0($v1)
/* 00E4 */ lwc1   $f18, %lo(ro_0)($at)
/* 00E8 */ lwc1   $f16, 0x10($a0)
/* 00EC */ mul.s  $f6, $f18, $f4
/* 00F0 */ add.s  $f10, $f8, $f6
/* 00F4 */ swc1   $f10, 0x28($a0)
/* 00F8 */ lwc1   $f2, 0x28($a0)
/* 00FC */ lwc1   $f18, 0x0($v1)
/* 0100 */ mul.s  $f4, $f2, $f18
/* 0104 */ add.s  $f8, $f16, $f4
/* 0108 */ swc1   $f8, 0x10($a0)
/* 010C */ lwc1   $f0, 0x10($a0)
/* 0110 */ lwc1   $f12, 0x0($v0)
/* 0114 */ c.le.s $f0, $f12
/* 0118 */ nop
/* 011C */ bc1fl  .L184
/* 0120 */ lw     $ra, 0x1C($sp)
/* 0124 */ sub.s  $f6, $f12, $f0
/* 0128 */ lw     $at, GOT_ro($gp)
/* 012C */ neg.s  $f18, $f2
/* 0130 */ add.s  $f10, $f0, $f6
/* 0134 */ swc1   $f10, 0x10($a0)
/* 0138 */ lwc1   $f16, %lo(ro_4)($at)
/* 013C */ mul.s  $f4, $f18, $f16
/* 0140 */ swc1   $f4, 0x28($a0)
/* 0144 */ lbu    $t4, 0xB($v0)
/* 0148 */ addiu  $t5, $t4, 0x1
/* 014C */ andi   $t6, $t5, 0xFF
/* 0150 */ slti   $at, $t6, 0xB
/* 0154 */ bnez   $at, .L180
/* 0158 */ sb     $t5, 0xB($v0)
/* 015C */ lbu    $t7, 0xA($v0)
/* 0160 */ lwc1   $f8, 0x0($v0)
/* 0164 */ mtc1   $zero, $f6
/* 0168 */ addiu  $t9, $zero, 0x28
/* 016C */ andi   $t8, $t7, 0xFFFE
/* 0170 */ sb     $t8, 0xA($v0)
/* 0174 */ sh     $t9, 0x8($v0)
/* 0178 */ swc1   $f8, 0x10($a0)
/* 017C */ swc1   $f6, 0x28($a0)
.L180:
/* 0180 */ lw     $ra, 0x1C($sp)
.L184:
/* 0184 */ addiu  $sp, $sp, 0x28
/* 0188 */ jr     $ra
/* 018C */ nop

# export 2
glabel WCBouncyCrate_update
/* 0190 */ sw     $a0, 0x0($sp)
/* 0194 */ jr     $ra
/* 0198 */ nop

# export 3
glabel WCBouncyCrate_print
/* 019C */ lui    $gp, 0x0
/* 01A0 */ ori    $gp, $gp, 0x0
/* 01A4 */ nop
/* 01A8 */ addiu  $sp, $sp, -0x28
/* 01AC */ sw     $ra, 0x24($sp)
/* 01B0 */ sw     $gp, 0x20($sp)
/* 01B4 */ lb     $t6, 0x3F($sp)
/* 01B8 */ lw     $t7, 0x38($sp)
/* 01BC */ lui    $at, 0x3F80
/* 01C0 */ beql   $t6, $zero, .L1E4
/* 01C4 */ lw     $ra, 0x24($sp)
/* 01C8 */ lw     $t9, GOT_objDrawModel($gp)
/* 01CC */ mtc1   $at, $f18
/* 01D0 */ sw     $t7, 0x10($sp)
/* 01D4 */ jalr   $t9
/* 01D8 */ swc1   $f18, 0x14($sp)
/* 01DC */ lw     $gp, 0x20($sp)
/* 01E0 */ lw     $ra, 0x24($sp)
.L1E4:
/* 01E4 */ addiu  $sp, $sp, 0x28
/* 01E8 */ jr     $ra
/* 01EC */ nop

# export 4
glabel WCBouncyCrate_free
/* 01F0 */ sw     $a0, 0x0($sp)
/* 01F4 */ sw     $a1, 0x4($sp)
/* 01F8 */ jr     $ra
/* 01FC */ nop

# export 5
glabel WCBouncyCrate_getModelFlags
/* 0200 */ sw     $a0, 0x0($sp)
/* 0204 */ or     $v0, $zero, $zero
/* 0208 */ jr     $ra
/* 020C */ nop

# export 6
glabel WCBouncyCrate_getStateSize
/* 0210 */ sw     $a0, 0x0($sp)
/* 0214 */ sw     $a1, 0x4($sp)
/* 0218 */ addiu  $v0, $zero, 0xC
/* 021C */ jr     $ra
/* 0220 */ nop

# 2 near an object of group 4, fading to 0 between 200 and 500 away
glabel WCBouncyCrate_getJumpSpeed
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ addiu  $sp, $sp, -0x28
/* 0234 */ sw     $ra, 0x1C($sp)
/* 0238 */ sw     $gp, 0x18($sp)
/* 023C */ or     $a1, $a0, $zero
/* 0240 */ lw     $at, GOT_ro($gp)
/* 0244 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0248 */ addiu  $a0, $zero, 0x4
/* 024C */ lwc1   $f12, %lo(ro_8)($at)
/* 0250 */ addiu  $a2, $sp, 0x24
/* 0254 */ jalr   $t9
/* 0258 */ swc1   $f12, 0x24($sp)
/* 025C */ bnez   $v0, .L270
/* 0260 */ lw     $gp, 0x18($sp)
/* 0264 */ mtc1   $zero, $f0
/* 0268 */ b      .L2E4
/* 026C */ lw     $ra, 0x1C($sp)
.L270:
/* 0270 */ lui    $at, 0x4348
/* 0274 */ mtc1   $at, $f14
/* 0278 */ lwc1   $f12, 0x24($sp)
/* 027C */ lui    $at, 0x43FA
/* 0280 */ c.lt.s $f12, $f14
/* 0284 */ nop
/* 0288 */ bc1fl  .L2A4
/* 028C */ mtc1   $at, $f4
/* 0290 */ lui    $at, 0x4000
/* 0294 */ mtc1   $at, $f0
/* 0298 */ b      .L2E4
/* 029C */ lw     $ra, 0x1C($sp)
/* 02A0 */ mtc1   $at, $f4
.L2A4:
/* 02A4 */ lui    $at, 0x4396
/* 02A8 */ c.lt.s $f4, $f12
/* 02AC */ nop
/* 02B0 */ bc1fl  .L2C8
/* 02B4 */ sub.s  $f6, $f12, $f14
/* 02B8 */ mtc1   $zero, $f0
/* 02BC */ b      .L2E4
/* 02C0 */ lw     $ra, 0x1C($sp)
/* 02C4 */ sub.s  $f6, $f12, $f14
.L2C8:
/* 02C8 */ mtc1   $at, $f8
/* 02CC */ lui    $at, 0x3F80
/* 02D0 */ mtc1   $at, $f16
/* 02D4 */ div.s  $f10, $f6, $f8
/* 02D8 */ sub.s  $f2, $f16, $f10
/* 02DC */ add.s  $f0, $f2, $f2
/* 02E0 */ lw     $ra, 0x1C($sp)
.L2E4:
/* 02E4 */ addiu  $sp, $sp, 0x28
/* 02E8 */ jr     $ra
/* 02EC */ nop

dll_rodata
ro_0:
    .word 0xBE0F5C29  # -0.14f
ro_4:
    .word 0x3F4CCCCD  # 0.8f
ro_8:
    .word 0x461C4000  # 10000f
    .word 0x00000000
