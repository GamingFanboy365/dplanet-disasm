# DLL 474 (id 0x8109): GPSH_Scene (objects: GPSH_Scene)
# text 0x2A0, rodata 0x90, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   GPSH_Scene_ctor
dll_dtor   GPSH_Scene_dtor
dll_export GPSH_Scene_setup  # 0
dll_export GPSH_Scene_control  # 1
dll_export GPSH_Scene_update  # 2
dll_export GPSH_Scene_print  # 3
dll_export GPSH_Scene_free  # 4
dll_export GPSH_Scene_getModelFlags  # 5
dll_export GPSH_Scene_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023914, 0x10
got_import func_80031238, 0x14
got_import func_800147EC, 0x18
got_import gDLL_amsfx, 0x1C
got_import func_80014670, 0x20
got_import func_80022338, 0x24
got_import gDLL_partfx, 0x28
dll_gp_relocs
    .word GPSH_Scene_control
dll_data_relocs
dll_got_end

dll_text

glabel GPSH_Scene_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel GPSH_Scene_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel GPSH_Scene_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lw     $v0, 0xB8($a0)
/* 0020 */ lh     $t6, 0x1E($a1)
/* 0024 */ addiu  $at, $zero, 0x64
/* 0028 */ sh     $t6, 0x4($v0)
/* 002C */ lb     $t7, 0x19($a1)
/* 0030 */ sb     $t7, 0x6($v0)
/* 0034 */ lh     $t8, 0x1A($a1)
/* 0038 */ div    $zero, $t8, $at
/* 003C */ mflo   $t9
/* 0040 */ mtc1   $t9, $f4
/* 0044 */ nop
/* 0048 */ cvt.s.w $f6, $f4
/* 004C */ swc1   $f6, 0x0($v0)
/* 0050 */ lb     $t0, 0x18($a1)
/* 0054 */ lwc1   $f8, 0xC($a0)
/* 0058 */ lwc1   $f10, 0x10($a0)
/* 005C */ lwc1   $f16, 0x14($a0)
/* 0060 */ sll    $t1, $t0, 8
/* 0064 */ sh     $t1, 0x0($a0)
/* 0068 */ swc1   $f8, 0x18($a0)
/* 006C */ swc1   $f10, 0x1C($a0)
/* 0070 */ swc1   $f16, 0x20($a0)
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 1
glabel GPSH_Scene_control
/* 007C */ lui    $gp, 0x0
/* 0080 */ ori    $gp, $gp, 0x0
/* 0084 */ nop
/* 0088 */ addiu  $sp, $sp, -0x60
/* 008C */ sw     $s3, 0x34($sp)
/* 0090 */ or     $s3, $a0, $zero
/* 0094 */ sw     $ra, 0x3C($sp)
/* 0098 */ sw     $gp, 0x38($sp)
/* 009C */ sw     $s2, 0x30($sp)
/* 00A0 */ sw     $s1, 0x2C($sp)
/* 00A4 */ sw     $s0, 0x28($sp)
/* 00A8 */ lw     $at, GOT_ro($gp)
/* 00AC */ lw     $s1, 0xB8($s3)
/* 00B0 */ lwc1   $f4, %lo(ro_80)($at)
/* 00B4 */ swc1   $f4, 0x50($sp)
/* 00B8 */ lwc1   $f6, 0xC($s3)
/* 00BC */ lwc1   $f8, 0x10($s3)
/* 00C0 */ lwc1   $f10, 0x14($s3)
/* 00C4 */ swc1   $f6, 0x18($s3)
/* 00C8 */ swc1   $f8, 0x1C($s3)
/* 00CC */ swc1   $f10, 0x20($s3)
/* 00D0 */ lw     $t9, GOT_func_80023914($gp)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lw     $gp, 0x38($sp)
/* 00E0 */ or     $s0, $v0, $zero
/* 00E4 */ addiu  $a0, $zero, 0x12
/* 00E8 */ lw     $t9, GOT_func_80031238($gp)
/* 00EC */ or     $a1, $s3, $zero
/* 00F0 */ addiu  $a2, $sp, 0x50
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ lw     $gp, 0x38($sp)
/* 0100 */ beqz   $s0, .L224
/* 0104 */ or     $s2, $v0, $zero
/* 0108 */ beqz   $v0, .L118
/* 010C */ nop
/* 0110 */ lw     $t6, 0xB8($v0)
/* 0114 */ sw     $t6, 0x4C($sp)
.L118:
/* 0118 */ beql   $v0, $zero, .L228
/* 011C */ lw     $ra, 0x3C($sp)
/* 0120 */ lbu    $v1, 0x6($s1)
/* 0124 */ lh     $t8, 0x46($v0)
/* 0128 */ lwc1   $f16, 0x50($sp)
/* 012C */ addiu  $t7, $v1, 0x1F4
/* 0130 */ bnel   $t7, $t8, .L228
/* 0134 */ lw     $ra, 0x3C($sp)
/* 0138 */ lwc1   $f18, 0x0($s1)
/* 013C */ c.lt.s $f16, $f18
/* 0140 */ nop
/* 0144 */ bc1fl  .L228
/* 0148 */ lw     $ra, 0x3C($sp)
/* 014C */ lw     $t9, 0x4C($sp)
/* 0150 */ lb     $t0, 0x5($t9)
/* 0154 */ bnel   $t0, $zero, .L228
/* 0158 */ lw     $ra, 0x3C($sp)
/* 015C */ lw     $t9, GOT_func_800147EC($gp)
/* 0160 */ addiu  $a0, $v1, 0x149
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ bnez   $v0, .L224
/* 0170 */ lw     $gp, 0x38($sp)
/* 0174 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0178 */ sw     $zero, 0x10($sp)
/* 017C */ sw     $zero, 0x14($sp)
/* 0180 */ lw     $t1, 0x0($t1)
/* 0184 */ sw     $zero, 0x18($sp)
/* 0188 */ or     $a0, $s3, $zero
/* 018C */ lw     $t2, 0x0($t1)
/* 0190 */ addiu  $a1, $zero, 0x424
/* 0194 */ addiu  $a2, $zero, 0x7F
/* 0198 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 019C */ or     $a3, $zero, $zero
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x38($sp)
/* 01AC */ lbu    $a0, 0x6($s1)
/* 01B0 */ addiu  $a1, $zero, 0x1
/* 01B4 */ lw     $t9, GOT_func_80014670($gp)
/* 01B8 */ addiu  $a0, $a0, 0x149
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x38($sp)
/* 01C8 */ or     $a0, $s2, $zero
/* 01CC */ lw     $t9, GOT_func_80022338($gp)
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x38($sp)
/* 01DC */ or     $s0, $zero, $zero
/* 01E0 */ addiu  $s2, $zero, 0xC8
/* 01E4 */ lw     $s1, GOT_gDLL_partfx($gp)
.L1E8:
/* 01E8 */ lw     $t4, 0x0($s1)
/* 01EC */ addiu  $t3, $zero, -0x1
/* 01F0 */ sw     $t3, 0x10($sp)
/* 01F4 */ sw     $zero, 0x14($sp)
/* 01F8 */ lw     $t5, 0x0($t4)
/* 01FC */ or     $a0, $s3, $zero
/* 0200 */ addiu  $a1, $zero, 0x289
/* 0204 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0208 */ or     $a2, $zero, $zero
/* 020C */ or     $a3, $zero, $zero
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ addiu  $s0, $s0, 0x1
/* 021C */ bne    $s0, $s2, .L1E8
/* 0220 */ lw     $gp, 0x38($sp)
.L224:
/* 0224 */ lw     $ra, 0x3C($sp)
.L228:
/* 0228 */ lw     $s0, 0x28($sp)
/* 022C */ lw     $s1, 0x2C($sp)
/* 0230 */ lw     $s2, 0x30($sp)
/* 0234 */ lw     $s3, 0x34($sp)
/* 0238 */ jr     $ra
/* 023C */ addiu  $sp, $sp, 0x60

# export 2
glabel GPSH_Scene_update
/* 0240 */ sw     $a0, 0x0($sp)
/* 0244 */ jr     $ra
/* 0248 */ nop

# export 3
glabel GPSH_Scene_print
/* 024C */ sw     $a0, 0x0($sp)
/* 0250 */ sw     $a1, 0x4($sp)
/* 0254 */ sw     $a2, 0x8($sp)
/* 0258 */ sw     $a3, 0xC($sp)
/* 025C */ jr     $ra
/* 0260 */ nop

# export 4
glabel GPSH_Scene_free
/* 0264 */ sw     $a0, 0x0($sp)
/* 0268 */ sw     $a1, 0x4($sp)
/* 026C */ jr     $ra
/* 0270 */ nop

# export 5
glabel GPSH_Scene_getModelFlags
/* 0274 */ sw     $a0, 0x0($sp)
/* 0278 */ or     $v0, $zero, $zero
/* 027C */ jr     $ra
/* 0280 */ nop

# export 6
glabel GPSH_Scene_getStateSize
/* 0284 */ sw     $a0, 0x0($sp)
/* 0288 */ sw     $a1, 0x4($sp)
/* 028C */ addiu  $v0, $zero, 0x8
/* 0290 */ jr     $ra
/* 0294 */ nop
/* 0298 */ nop
/* 029C */ nop

dll_rodata
ro_0:
    .asciz "Put the Root here\n"
    .balign 4
    .asciz "Put the Nugget here\n"
    .balign 4
    .asciz "Put the Egg here\n"
    .balign 4
    .asciz "Put the Gem here\n"
    .balign 4
    .asciz "Put the Barrel here\n"
    .balign 4
    .asciz "Put the Plant here\n"
    .balign 4
ro_80:
    .word 0x461C4000  # 10000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
