# DLL 327 (id 0x8076): KT_Torch (objects: KT_Torch, Trex1, WCAperture, DIMBridgeCog1, DIMBridgeCog2, DIMBridgeCog3, DIMBridgeCog4, DIMBridgeCog5 ... (17))
# text 0x2D0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   KT_Torch_ctor
dll_dtor   KT_Torch_dtor
dll_export KT_Torch_setup  # 0
dll_export KT_Torch_control  # 1
dll_export KT_Torch_update  # 2
dll_export KT_Torch_print  # 3
dll_export KT_Torch_free  # 4
dll_export KT_Torch_getModelFlags  # 5
dll_export KT_Torch_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023D30, 0x10
got_import func_800147EC, 0x14
got_import D_8008C958, 0x18
got_import func_80024108, 0x1C
got_import func_80035000, 0x20
dll_gp_relocs
    .word KT_Torch_setup
    .word KT_Torch_control
    .word KT_Torch_print
dll_data_relocs
dll_got_end

dll_text

glabel KT_Torch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KT_Torch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KT_Torch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ lui    $at, 0x4120
/* 002C */ sw     $s1, 0x1C($sp)
/* 0030 */ sw     $s0, 0x18($sp)
/* 0034 */ mtc1   $at, $f2
/* 0038 */ or     $s0, $a0, $zero
/* 003C */ or     $s1, $a1, $zero
/* 0040 */ sw     $ra, 0x24($sp)
/* 0044 */ sw     $gp, 0x20($sp)
/* 0048 */ sw     $a2, 0x30($sp)
/* 004C */ lh     $t6, 0x6($s0)
/* 0050 */ lui    $at, 0x3C80
/* 0054 */ mtc1   $at, $f6
/* 0058 */ ori    $t7, $t6, 0x2
/* 005C */ sh     $t7, 0x6($s0)
/* 0060 */ lbu    $t9, 0x1C($s1)
/* 0064 */ mtc1   $t9, $f4
/* 0068 */ nop
/* 006C */ cvt.s.w $f0, $f4
/* 0070 */ c.lt.s $f0, $f2
/* 0074 */ nop
/* 0078 */ bc1f   .L84
/* 007C */ nop
/* 0080 */ mov.s  $f0, $f2
.L84:
/* 0084 */ mul.s  $f0, $f0, $f6
/* 0088 */ lw     $v0, 0x50($s0)
/* 008C */ lw     $v1, 0x64($s0)
/* 0090 */ lwc1   $f8, 0x4($v0)
/* 0094 */ mul.s  $f10, $f8, $f0
/* 0098 */ swc1   $f10, 0x8($s0)
/* 009C */ lbu    $t1, 0x1D($s1)
/* 00A0 */ sll    $t2, $t1, 10
/* 00A4 */ beqz   $v1, .LBC
/* 00A8 */ sh     $t2, 0x0($s0)
/* 00AC */ lwc1   $f16, 0x0($v0)
/* 00B0 */ mul.s  $f18, $f16, $f0
/* 00B4 */ swc1   $f18, 0x0($v1)
/* 00B8 */ lw     $v0, 0x50($s0)
.LBC:
/* 00BC */ lbu    $t3, 0x18($s1)
/* 00C0 */ sb     $t3, 0xAD($s0)
/* 00C4 */ lb     $t5, 0x5D($v0)
/* 00C8 */ lb     $t4, 0xAD($s0)
/* 00CC */ slt    $at, $t4, $t5
/* 00D0 */ bnel   $at, $zero, .LE0
/* 00D4 */ lbu    $t6, 0x1A($s1)
/* 00D8 */ sb     $zero, 0xAD($s0)
/* 00DC */ lbu    $t6, 0x1A($s1)
.LE0:
/* 00E0 */ or     $a0, $s0, $zero
/* 00E4 */ lbu    $a1, 0x19($s1)
/* 00E8 */ mtc1   $t6, $f4
/* 00EC */ lui    $at, 0x4F80
/* 00F0 */ bgez   $t6, .L104
/* 00F4 */ cvt.s.w $f6, $f4
/* 00F8 */ mtc1   $at, $f8
/* 00FC */ nop
/* 0100 */ add.s  $f6, $f6, $f8
.L104:
/* 0104 */ lui    $at, 0x3B80
/* 0108 */ mtc1   $at, $f10
/* 010C */ lw     $t9, GOT_func_80023D30($gp)
/* 0110 */ or     $a3, $zero, $zero
/* 0114 */ mul.s  $f16, $f6, $f10
/* 0118 */ mfc1   $a2, $f16
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ lh     $a0, 0x20($s1)
/* 0128 */ addiu  $at, $zero, -0x1
/* 012C */ lw     $gp, 0x20($sp)
/* 0130 */ beql   $a0, $at, .L160
/* 0134 */ lw     $ra, 0x24($sp)
/* 0138 */ lw     $t9, GOT_func_800147EC($gp)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ beqz   $v0, .L158
/* 0148 */ lw     $gp, 0x20($sp)
/* 014C */ addiu  $t7, $zero, 0xFF
/* 0150 */ b      .L15C
/* 0154 */ sb     $t7, 0x36($s0)
.L158:
/* 0158 */ sb     $zero, 0x36($s0)
.L15C:
/* 015C */ lw     $ra, 0x24($sp)
.L160:
/* 0160 */ lw     $s0, 0x18($sp)
/* 0164 */ lw     $s1, 0x1C($sp)
/* 0168 */ jr     $ra
/* 016C */ addiu  $sp, $sp, 0x28

# export 1
glabel KT_Torch_control
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ addiu  $sp, $sp, -0x28
/* 0180 */ sw     $ra, 0x1C($sp)
/* 0184 */ sw     $gp, 0x18($sp)
/* 0188 */ lw     $v1, 0x4C($a0)
/* 018C */ lui    $at, 0x4F80
/* 0190 */ lbu    $t6, 0x1B($v1)
/* 0194 */ mtc1   $t6, $f4
/* 0198 */ bgez   $t6, .L1AC
/* 019C */ cvt.s.w $f0, $f4
/* 01A0 */ mtc1   $at, $f6
/* 01A4 */ nop
/* 01A8 */ add.s  $f0, $f0, $f6
.L1AC:
/* 01AC */ lw     $at, GOT_ro($gp)
/* 01B0 */ lw     $t9, GOT_func_80024108($gp)
/* 01B4 */ lw     $a2, GOT_D_8008C958($gp)
/* 01B8 */ lwc1   $f8, %lo(ro_0)($at)
/* 01BC */ or     $a3, $zero, $zero
/* 01C0 */ sw     $v1, 0x24($sp)
/* 01C4 */ div.s  $f0, $f0, $f8
/* 01C8 */ sw     $a0, 0x28($sp)
/* 01CC */ lw     $a2, 0x0($a2)
/* 01D0 */ mfc1   $a1, $f0
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $v1, 0x24($sp)
/* 01E0 */ addiu  $at, $zero, -0x1
/* 01E4 */ lw     $gp, 0x18($sp)
/* 01E8 */ lh     $a0, 0x20($v1)
/* 01EC */ beql   $a0, $at, .L224
/* 01F0 */ lw     $ra, 0x1C($sp)
/* 01F4 */ lw     $t9, GOT_func_800147EC($gp)
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ beqz   $v0, .L218
/* 0204 */ lw     $gp, 0x18($sp)
/* 0208 */ lw     $t8, 0x28($sp)
/* 020C */ addiu  $t7, $zero, 0xFF
/* 0210 */ b      .L220
/* 0214 */ sb     $t7, 0x36($t8)
.L218:
/* 0218 */ lw     $t9, 0x28($sp)
/* 021C */ sb     $zero, 0x36($t9)
.L220:
/* 0220 */ lw     $ra, 0x1C($sp)
.L224:
/* 0224 */ addiu  $sp, $sp, 0x28
/* 0228 */ jr     $ra
/* 022C */ nop

# export 2
glabel KT_Torch_update
/* 0230 */ sw     $a0, 0x0($sp)
/* 0234 */ jr     $ra
/* 0238 */ nop

# export 3
glabel KT_Torch_print
/* 023C */ lui    $gp, 0x0
/* 0240 */ ori    $gp, $gp, 0x0
/* 0244 */ nop
/* 0248 */ addiu  $sp, $sp, -0x28
/* 024C */ sw     $ra, 0x24($sp)
/* 0250 */ sw     $gp, 0x20($sp)
/* 0254 */ lb     $t6, 0x3F($sp)
/* 0258 */ lw     $t7, 0x38($sp)
/* 025C */ lui    $at, 0x3F80
/* 0260 */ beql   $t6, $zero, .L284
/* 0264 */ lw     $ra, 0x24($sp)
/* 0268 */ lw     $t9, GOT_func_80035000($gp)
/* 026C */ mtc1   $at, $f18
/* 0270 */ sw     $t7, 0x10($sp)
/* 0274 */ jalr   $t9
/* 0278 */ swc1   $f18, 0x14($sp)
/* 027C */ lw     $gp, 0x20($sp)
/* 0280 */ lw     $ra, 0x24($sp)
.L284:
/* 0284 */ addiu  $sp, $sp, 0x28
/* 0288 */ jr     $ra
/* 028C */ nop

# export 4
glabel KT_Torch_free
/* 0290 */ sw     $a0, 0x0($sp)
/* 0294 */ sw     $a1, 0x4($sp)
/* 0298 */ jr     $ra
/* 029C */ nop

# export 5
glabel KT_Torch_getModelFlags
/* 02A0 */ sw     $a0, 0x0($sp)
/* 02A4 */ or     $v0, $zero, $zero
/* 02A8 */ jr     $ra
/* 02AC */ nop

# export 6
glabel KT_Torch_getStateSize
/* 02B0 */ sw     $a0, 0x0($sp)
/* 02B4 */ sw     $a1, 0x4($sp)
/* 02B8 */ or     $v0, $zero, $zero
/* 02BC */ jr     $ra
/* 02C0 */ nop
/* 02C4 */ nop
/* 02C8 */ nop
/* 02CC */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
