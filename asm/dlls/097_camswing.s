# DLL 97 (id 0x61): camswing (swings 80 degrees round the player at 22 units while sinking 15; no code asks for it)
# text 0x2A0, rodata 0x10, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camswing_ctor
dll_dtor   camswing_dtor
dll_export camswingStart  # 0
dll_export camswingUpdate  # 1
dll_export camswingEnd  # 2
dll_export camswingEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import curveEvalHermite, 0x14
got_import sinCosF_B, 0x18
got_import sinCosF_A, 0x1C
got_import D_8008C958, 0x20
got_import mmFree, 0x24
dll_gp_relocs
    .word camswingStart
    .word camswingUpdate
    .word camswingEnd
dll_data_relocs
dll_got_end

dll_text

glabel camswing_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camswing_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Allocates the record.
# export 0
glabel camswingStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_mmAlloc($gp)
/* 0040 */ addiu  $a0, $zero, 0x8
/* 0044 */ addiu  $a1, $zero, 0xF
/* 0048 */ jalr   $t9
/* 004C */ or     $a2, $zero, $zero
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ mtc1   $zero, $f4
/* 0058 */ lw     $v1, GOT_bss($gp)
/* 005C */ addiu  $v1, $v1, %lo(bss_0)
/* 0060 */ sw     $v0, 0x0($v1)
/* 0064 */ swc1   $f4, 0x4($v0)
/* 0068 */ lw     $ra, 0x1C($sp)
/* 006C */ jr     $ra
/* 0070 */ addiu  $sp, $sp, 0x20

# Per frame: moves round close to the player along a fixed curve.
# export 1
glabel camswingUpdate
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x50
/* 0084 */ sw     $s0, 0x14($sp)
/* 0088 */ mtc1   $zero, $f0
/* 008C */ or     $s0, $a0, $zero
/* 0090 */ sw     $ra, 0x1C($sp)
/* 0094 */ sw     $gp, 0x18($sp)
/* 0098 */ lw     $t6, GOT_bss($gp)
/* 009C */ lui    $at, 0x3F80
/* 00A0 */ mtc1   $at, $f4
/* 00A4 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 00A8 */ lw     $t6, %lo(bss_0)($t6)
/* 00AC */ swc1   $f0, 0x28($sp)
/* 00B0 */ swc1   $f0, 0x30($sp)
/* 00B4 */ swc1   $f0, 0x34($sp)
/* 00B8 */ swc1   $f4, 0x2C($sp)
/* 00BC */ addiu  $a0, $sp, 0x28
/* 00C0 */ or     $a2, $zero, $zero
/* 00C4 */ jalr   $t9
/* 00C8 */ lw     $a1, 0x4($t6)
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ swc1   $f0, 0x38($sp)
/* 00D4 */ lw     $v0, 0xA0($s0)
/* 00D8 */ lw     $at, GOT_ro($gp)
/* 00DC */ ori    $t8, $zero, 0x8000
/* 00E0 */ lh     $t7, 0x0($v0)
/* 00E4 */ lwc1   $f6, %lo(ro_0)($at)
/* 00E8 */ lw     $t9, GOT_sinCosF_B($gp)
/* 00EC */ subu   $t0, $t8, $t7
/* 00F0 */ mul.s  $f8, $f6, $f0
/* 00F4 */ sw     $v0, 0x4C($sp)
/* 00F8 */ trunc.w.s $f10, $f8
/* 00FC */ mfc1   $t2, $f10
/* 0100 */ nop
/* 0104 */ addu   $a0, $t0, $t2
/* 0108 */ sll    $t3, $a0, 16
/* 010C */ sra    $a0, $t3, 16
/* 0110 */ jalr   $t9
/* 0114 */ sh     $a0, 0x26($sp)
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ lh     $a0, 0x26($sp)
/* 0120 */ swc1   $f0, 0x48($sp)
/* 0124 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lui    $at, 0x41A0
/* 0134 */ mtc1   $at, $f12
/* 0138 */ lwc1   $f2, 0x48($sp)
/* 013C */ lui    $at, 0xC120
/* 0140 */ mtc1   $at, $f14
/* 0144 */ mul.s  $f4, $f12, $f2
/* 0148 */ lw     $v0, 0x4C($sp)
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ mul.s  $f6, $f14, $f0
/* 0154 */ lwc1   $f10, 0xC($v0)
/* 0158 */ lh     $a0, 0x26($sp)
/* 015C */ lwc1   $f18, 0x38($sp)
/* 0160 */ lui    $at, 0x420C
/* 0164 */ mtc1   $at, $f16
/* 0168 */ lui    $at, 0x4170
/* 016C */ sub.s  $f8, $f4, $f6
/* 0170 */ mul.s  $f6, $f12, $f0
/* 0174 */ addiu  $t8, $zero, 0x11C6
/* 0178 */ addiu  $t9, $a0, 0x1FFE
/* 017C */ lw     $v1, GOT_bss($gp)
/* 0180 */ add.s  $f4, $f10, $f8
/* 0184 */ mul.s  $f10, $f14, $f2
/* 0188 */ addiu  $v1, $v1, %lo(bss_0)
/* 018C */ swc1   $f4, 0xC($s0)
/* 0190 */ lwc1   $f4, 0x14($v0)
/* 0194 */ add.s  $f8, $f6, $f10
/* 0198 */ add.s  $f6, $f4, $f8
/* 019C */ mtc1   $at, $f8
/* 01A0 */ lui    $at, 0x4336
/* 01A4 */ swc1   $f6, 0x14($s0)
/* 01A8 */ mul.s  $f6, $f18, $f8
/* 01AC */ lwc1   $f10, 0x10($v0)
/* 01B0 */ mtc1   $at, $f8
/* 01B4 */ lui    $at, 0x3F80
/* 01B8 */ mtc1   $at, $f0
/* 01BC */ add.s  $f4, $f10, $f16
/* 01C0 */ lui    $at, 0x4270
/* 01C4 */ sh     $t9, 0x0($s0)
/* 01C8 */ sh     $zero, 0x4($s0)
/* 01CC */ sub.s  $f10, $f4, $f6
/* 01D0 */ mul.s  $f4, $f18, $f8
/* 01D4 */ mtc1   $at, $f8
/* 01D8 */ lw     $at, GOT_ro($gp)
/* 01DC */ swc1   $f10, 0x10($s0)
/* 01E0 */ sb     $zero, 0x115($s0)
/* 01E4 */ swc1   $f8, 0xB0($s0)
/* 01E8 */ mul.s  $f6, $f4, $f16
/* 01EC */ trunc.w.s $f10, $f6
/* 01F0 */ mfc1   $t6, $f10
/* 01F4 */ nop
/* 01F8 */ subu   $t7, $t8, $t6
/* 01FC */ sh     $t7, 0x2($s0)
/* 0200 */ lwc1   $f4, %lo(ro_4)($at)
/* 0204 */ lw     $at, GOT_D_8008C958($gp)
/* 0208 */ lw     $v0, 0x0($v1)
/* 020C */ lwc1   $f6, 0x0($at)
/* 0210 */ lwc1   $f8, 0x4($v0)
/* 0214 */ mul.s  $f10, $f4, $f6
/* 0218 */ add.s  $f4, $f8, $f10
/* 021C */ swc1   $f4, 0x4($v0)
/* 0220 */ lw     $v0, 0x0($v1)
/* 0224 */ lwc1   $f6, 0x4($v0)
/* 0228 */ c.lt.s $f0, $f6
/* 022C */ nop
/* 0230 */ bc1fl  .L240
/* 0234 */ lw     $ra, 0x1C($sp)
/* 0238 */ swc1   $f0, 0x4($v0)
/* 023C */ lw     $ra, 0x1C($sp)
.L240:
/* 0240 */ lw     $s0, 0x14($sp)
/* 0244 */ addiu  $sp, $sp, 0x50
/* 0248 */ jr     $ra
/* 024C */ nop

# Frees the record.
# export 2
glabel camswingEnd
/* 0250 */ lui    $gp, 0x0
/* 0254 */ ori    $gp, $gp, 0x0
/* 0258 */ nop
/* 025C */ addiu  $sp, $sp, -0x20
/* 0260 */ sw     $ra, 0x1C($sp)
/* 0264 */ sw     $gp, 0x18($sp)
/* 0268 */ sw     $a0, 0x20($sp)
/* 026C */ lw     $t9, GOT_mmFree($gp)
/* 0270 */ lw     $a0, GOT_bss($gp)
/* 0274 */ jalr   $t9
/* 0278 */ lw     $a0, %lo(bss_0)($a0)
/* 027C */ lw     $gp, 0x18($sp)
/* 0280 */ lw     $ra, 0x1C($sp)
/* 0284 */ addiu  $sp, $sp, 0x20
/* 0288 */ jr     $ra
/* 028C */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camswingEmptySetValues
/* 0290 */ sw     $a0, 0x0($sp)
/* 0294 */ sw     $a1, 0x4($sp)
/* 0298 */ jr     $ra
/* 029C */ nop

dll_rodata
ro_0:
    .word 0x46638000  # 14560f
ro_4:
    .word 0x3BA3D70A  # 0.005f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
