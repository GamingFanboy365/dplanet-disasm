# DLL 101 (id 0x65): camfront (camera mode: stands in front of the player)
# text 0x320, rodata 0x0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camfront_ctor
dll_dtor   camfront_dtor
dll_export camFrontStart  # 0
dll_export camFrontUpdate  # 1
dll_export camFrontEnd  # 2
dll_export camFrontEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import arctan2f, 0x14
got_import sinCosF_A, 0x18
got_import sinCosF_B, 0x1C
got_import sqrtf, 0x20
got_import mmFree, 0x24
dll_gp_relocs
    .word camFrontStart
    .word camFrontUpdate
    .word camFrontEnd
dll_data_relocs
dll_got_end

dll_text

glabel camfront_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camfront_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Keeps a place and a distance.
# export 0
glabel camFrontStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x48
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x48($sp)
/* 0034 */ sw     $a1, 0x4C($sp)
/* 0038 */ or     $a3, $a2, $zero
/* 003C */ lw     $t6, 0x48($sp)
/* 0040 */ lw     $t9, GOT_mmAlloc($gp)
/* 0044 */ addiu  $a0, $zero, 0x10
/* 0048 */ lw     $t0, 0xA0($t6)
/* 004C */ sw     $a3, 0x50($sp)
/* 0050 */ addiu  $a1, $zero, 0xF
/* 0054 */ or     $a2, $zero, $zero
/* 0058 */ jalr   $t9
/* 005C */ sw     $t0, 0x20($sp)
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $a3, 0x50($sp)
/* 0068 */ lw     $t0, 0x20($sp)
/* 006C */ lw     $v1, GOT_bss($gp)
/* 0070 */ addiu  $v1, $v1, %lo(bss_0)
/* 0074 */ beqz   $a3, .LA4
/* 0078 */ sw     $v0, 0x0($v1)
/* 007C */ lwc1   $f4, 0x0($a3)
/* 0080 */ swc1   $f4, 0x0($v0)
/* 0084 */ lw     $t8, 0x0($v1)
/* 0088 */ lwc1   $f6, 0x4($a3)
/* 008C */ swc1   $f6, 0x4($t8)
/* 0090 */ lw     $t9, 0x0($v1)
/* 0094 */ lwc1   $f8, 0x8($a3)
/* 0098 */ swc1   $f8, 0x8($t9)
/* 009C */ b      .LD0
/* 00A0 */ lwc1   $f0, 0xC($a3)
.LA4:
/* 00A4 */ lwc1   $f10, 0xC($t0)
/* 00A8 */ lw     $t1, 0x0($v1)
/* 00AC */ lui    $at, 0x4316
/* 00B0 */ mtc1   $at, $f0
/* 00B4 */ swc1   $f10, 0x0($t1)
/* 00B8 */ lw     $t2, 0x0($v1)
/* 00BC */ lwc1   $f16, 0x10($t0)
/* 00C0 */ swc1   $f16, 0x4($t2)
/* 00C4 */ lw     $t3, 0x0($v1)
/* 00C8 */ lwc1   $f18, 0x14($t0)
/* 00CC */ swc1   $f18, 0x8($t3)
.LD0:
/* 00D0 */ lw     $t4, 0x0($v1)
/* 00D4 */ lw     $v0, 0x48($sp)
/* 00D8 */ swc1   $f0, 0xC($t4)
/* 00DC */ lw     $a1, 0x0($v1)
/* 00E0 */ lw     $t9, GOT_arctan2f($gp)
/* 00E4 */ lwc1   $f4, 0xC($v0)
/* 00E8 */ lwc1   $f8, 0x14($v0)
/* 00EC */ lwc1   $f6, 0x0($a1)
/* 00F0 */ lwc1   $f10, 0x8($a1)
/* 00F4 */ sub.s  $f12, $f4, $f6
/* 00F8 */ jalr   $t9
/* 00FC */ sub.s  $f14, $f8, $f10
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ lw     $t5, 0x48($sp)
/* 0108 */ sw     $v0, 0x2C($sp)
/* 010C */ lw     $v1, GOT_bss($gp)
/* 0110 */ lw     $a0, 0xA0($t5)
/* 0114 */ lw     $t9, GOT_arctan2f($gp)
/* 0118 */ addiu  $v1, $v1, %lo(bss_0)
/* 011C */ lw     $a1, 0x0($v1)
/* 0120 */ lwc1   $f16, 0xC($a0)
/* 0124 */ lwc1   $f4, 0x14($a0)
/* 0128 */ lwc1   $f18, 0x0($a1)
/* 012C */ lwc1   $f6, 0x8($a1)
/* 0130 */ sub.s  $f12, $f16, $f18
/* 0134 */ jalr   $t9
/* 0138 */ sub.s  $f14, $f4, $f6
/* 013C */ lw     $t6, 0x2C($sp)
/* 0140 */ ori    $at, $zero, 0x8001
/* 0144 */ lw     $gp, 0x18($sp)
/* 0148 */ andi   $t7, $t6, 0xFFFF
/* 014C */ subu   $a0, $v0, $t7
/* 0150 */ slt    $at, $a0, $at
/* 0154 */ bnez   $at, .L168
/* 0158 */ or     $v1, $a0, $zero
/* 015C */ lui    $at, 0xFFFF
/* 0160 */ ori    $at, $at, 0x1
/* 0164 */ addu   $v1, $a0, $at
.L168:
/* 0168 */ slti   $at, $v1, -0x8000
/* 016C */ beqz   $at, .L174
/* 0170 */ lw     $ra, 0x1C($sp)
.L174:
/* 0174 */ jr     $ra
/* 0178 */ addiu  $sp, $sp, 0x48

# Per frame: stands before the player and looks at him.
# export 1
glabel camFrontUpdate
/* 017C */ lui    $gp, 0x0
/* 0180 */ ori    $gp, $gp, 0x0
/* 0184 */ nop
/* 0188 */ addiu  $sp, $sp, -0x38
/* 018C */ sw     $s0, 0x1C($sp)
/* 0190 */ or     $s0, $a0, $zero
/* 0194 */ sw     $ra, 0x24($sp)
/* 0198 */ sw     $gp, 0x20($sp)
/* 019C */ sdc1   $f20, 0x10($sp)
/* 01A0 */ lw     $v0, 0xA0($s0)
/* 01A4 */ beql   $v0, $zero, .L2B4
/* 01A8 */ lw     $ra, 0x24($sp)
/* 01AC */ lw     $t9, GOT_sinCosF_A($gp)
/* 01B0 */ lh     $a0, 0x0($v0)
/* 01B4 */ sw     $v0, 0x28($sp)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ lw     $v0, 0x28($sp)
/* 01C8 */ mov.s  $f20, $f0
/* 01CC */ lw     $t9, GOT_sinCosF_B($gp)
/* 01D0 */ lh     $a0, 0x0($v0)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x20($sp)
/* 01E0 */ lw     $v0, 0x28($sp)
/* 01E4 */ lui    $at, 0x41C8
/* 01E8 */ lw     $v1, GOT_bss($gp)
/* 01EC */ lwc1   $f4, 0xC($v0)
/* 01F0 */ mtc1   $at, $f18
/* 01F4 */ addiu  $v1, $v1, %lo(bss_0)
/* 01F8 */ lw     $t6, 0x0($v1)
/* 01FC */ lwc1   $f6, 0xC($t6)
/* 0200 */ mul.s  $f8, $f20, $f6
/* 0204 */ add.s  $f10, $f4, $f8
/* 0208 */ swc1   $f10, 0xC($s0)
/* 020C */ lwc1   $f16, 0x10($v0)
/* 0210 */ add.s  $f6, $f16, $f18
/* 0214 */ lwc1   $f18, 0xC($s0)
/* 0218 */ swc1   $f6, 0x10($s0)
/* 021C */ lw     $t7, 0x0($v1)
/* 0220 */ lwc1   $f4, 0x14($v0)
/* 0224 */ lwc1   $f8, 0xC($t7)
/* 0228 */ mul.s  $f10, $f0, $f8
/* 022C */ lwc1   $f8, 0x10($s0)
/* 0230 */ add.s  $f16, $f4, $f10
/* 0234 */ swc1   $f16, 0x14($s0)
/* 0238 */ lwc1   $f4, 0x10($v0)
/* 023C */ lwc1   $f6, 0xC($v0)
/* 0240 */ lw     $t9, GOT_arctan2f($gp)
/* 0244 */ sub.s  $f10, $f8, $f4
/* 0248 */ sub.s  $f20, $f18, $f6
/* 024C */ swc1   $f10, 0x2C($sp)
/* 0250 */ lwc1   $f16, 0x14($s0)
/* 0254 */ lwc1   $f18, 0x14($v0)
/* 0258 */ mov.s  $f12, $f20
/* 025C */ sub.s  $f14, $f16, $f18
/* 0260 */ jalr   $t9
/* 0264 */ swc1   $f14, 0x30($sp)
/* 0268 */ mul.s  $f6, $f20, $f20
/* 026C */ lwc1   $f14, 0x30($sp)
/* 0270 */ lw     $gp, 0x20($sp)
/* 0274 */ ori    $t8, $zero, 0x8000
/* 0278 */ mul.s  $f8, $f14, $f14
/* 027C */ subu   $t9, $t8, $v0
/* 0280 */ sh     $t9, 0x0($s0)
/* 0284 */ lw     $t9, GOT_sqrtf($gp)
/* 0288 */ jalr   $t9
/* 028C */ add.s  $f12, $f6, $f8
/* 0290 */ lw     $gp, 0x20($sp)
/* 0294 */ lwc1   $f12, 0x2C($sp)
/* 0298 */ mov.s  $f14, $f0
/* 029C */ lw     $t9, GOT_arctan2f($gp)
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x20($sp)
/* 02AC */ sh     $v0, 0x2($s0)
/* 02B0 */ lw     $ra, 0x24($sp)
.L2B4:
/* 02B4 */ ldc1   $f20, 0x10($sp)
/* 02B8 */ lw     $s0, 0x1C($sp)
/* 02BC */ jr     $ra
/* 02C0 */ addiu  $sp, $sp, 0x38

# Frees the record.
# export 2
glabel camFrontEnd
/* 02C4 */ lui    $gp, 0x0
/* 02C8 */ ori    $gp, $gp, 0x0
/* 02CC */ nop
/* 02D0 */ addiu  $sp, $sp, -0x20
/* 02D4 */ sw     $ra, 0x1C($sp)
/* 02D8 */ sw     $gp, 0x18($sp)
/* 02DC */ sw     $a0, 0x20($sp)
/* 02E0 */ lw     $t9, GOT_mmFree($gp)
/* 02E4 */ lw     $a0, GOT_bss($gp)
/* 02E8 */ jalr   $t9
/* 02EC */ lw     $a0, %lo(bss_0)($a0)
/* 02F0 */ lw     $gp, 0x18($sp)
/* 02F4 */ lw     $ra, 0x1C($sp)
/* 02F8 */ addiu  $sp, $sp, 0x20
/* 02FC */ jr     $ra
/* 0300 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camFrontEmptySetValues
/* 0304 */ sw     $a0, 0x0($sp)
/* 0308 */ sw     $a1, 0x4($sp)
/* 030C */ jr     $ra
/* 0310 */ nop
/* 0314 */ nop
/* 0318 */ nop
/* 031C */ nop

dll_bss
bss_0: .space 0x10
