# DLL 444 (id 0x80EB): MMP_trenchFX (objects: MMP_trenchFX)
# text 0x450, rodata 0x10, data 0x0, bss 0x20
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   MMP_trenchFX_ctor
dll_dtor   MMP_trenchFX_dtor
dll_export MMP_trenchFX_setup  # 0
dll_export MMP_trenchFX_control  # 1
dll_export MMP_trenchFX_update  # 2
dll_export MMP_trenchFX_print  # 3
dll_export MMP_trenchFX_free  # 4
dll_export MMP_trenchFX_getModelFlags  # 5
dll_export MMP_trenchFX_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import D_8008C958, 0x14
got_import func_800155C4, 0x18
got_import func_80015DAC, 0x1C
got_import D_8008C9C4, 0x20
got_import D_8008C9B4, 0x24
dll_gp_relocs
    .word MMP_trenchFX_setup
    .word MMP_trenchFX_control
    .word MMP_trenchFX_free
dll_data_relocs
dll_got_end

dll_text

glabel MMP_trenchFX_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MMP_trenchFX_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MMP_trenchFX_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $v0, 0xB8($a0)
/* 002C */ lh     $t6, 0x24($a1)
/* 0030 */ lw     $at, GOT_ro($gp)
/* 0034 */ sh     $t6, 0x0($v0)
/* 0038 */ lbu    $t7, 0x1C($a1)
/* 003C */ sll    $t8, $t7, 2
/* 0040 */ sh     $t8, 0x2($v0)
/* 0044 */ lbu    $t9, 0x1D($a1)
/* 0048 */ sll    $t0, $t9, 2
/* 004C */ sh     $t0, 0x4($v0)
/* 0050 */ lbu    $t1, 0x1E($a1)
/* 0054 */ sll    $t2, $t1, 2
/* 0058 */ sh     $t2, 0x6($v0)
/* 005C */ lb     $v1, 0x19($a1)
/* 0060 */ sll    $t5, $v1, 8
/* 0064 */ sh     $t5, 0xC($v0)
/* 0068 */ sh     $t5, 0x4($a0)
/* 006C */ lb     $v1, 0x1A($a1)
/* 0070 */ sll    $t8, $v1, 8
/* 0074 */ sh     $t8, 0xA($v0)
/* 0078 */ sh     $t8, 0x2($a0)
/* 007C */ lb     $v1, 0x1B($a1)
/* 0080 */ sll    $t9, $v1, 8
/* 0084 */ sh     $t9, 0x8($v0)
/* 0088 */ sh     $t9, 0x0($a0)
/* 008C */ lwc1   $f4, %lo(ro_0)($at)
/* 0090 */ swc1   $f4, 0x8($a0)
/* 0094 */ jr     $ra
/* 0098 */ nop

# export 1
glabel MMP_trenchFX_control
/* 009C */ lui    $gp, 0x0
/* 00A0 */ ori    $gp, $gp, 0x0
/* 00A4 */ nop
/* 00A8 */ addiu  $sp, $sp, -0x38
/* 00AC */ sw     $s1, 0x24($sp)
/* 00B0 */ or     $s1, $a0, $zero
/* 00B4 */ sw     $ra, 0x2C($sp)
/* 00B8 */ sw     $gp, 0x28($sp)
/* 00BC */ sw     $s0, 0x20($sp)
/* 00C0 */ lw     $s0, 0xB8($s1)
/* 00C4 */ addiu  $at, $zero, -0x1
/* 00C8 */ lh     $a1, 0x0($s0)
/* 00CC */ beq    $a1, $at, .LEC
/* 00D0 */ nop
/* 00D4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00D8 */ or     $a0, $a1, $zero
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ beqz   $v0, .L3A0
/* 00E8 */ lw     $gp, 0x28($sp)
.LEC:
/* 00EC */ lw     $at, GOT_D_8008C958($gp)
/* 00F0 */ lwc1   $f4, 0x28($s0)
/* 00F4 */ mtc1   $zero, $f16
/* 00F8 */ lwc1   $f6, 0x0($at)
/* 00FC */ lui    $at, 0x3F80
/* 0100 */ sub.s  $f8, $f4, $f6
/* 0104 */ swc1   $f8, 0x28($s0)
/* 0108 */ lwc1   $f10, 0x28($s0)
/* 010C */ c.lt.s $f10, $f16
/* 0110 */ nop
/* 0114 */ bc1f   .L220
/* 0118 */ nop
/* 011C */ mtc1   $at, $f18
/* 0120 */ lhu    $a1, 0x2($s0)
/* 0124 */ swc1   $f18, 0x18($s0)
/* 0128 */ lw     $t9, GOT_func_800155C4($gp)
/* 012C */ negu   $a0, $a1
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ mtc1   $v0, $f4
/* 013C */ lw     $gp, 0x28($sp)
/* 0140 */ lhu    $a1, 0x6($s0)
/* 0144 */ cvt.s.w $f6, $f4
/* 0148 */ negu   $a0, $a1
/* 014C */ swc1   $f6, 0x1C($s0)
/* 0150 */ lw     $t9, GOT_func_800155C4($gp)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ mtc1   $v0, $f8
/* 0160 */ lw     $gp, 0x28($sp)
/* 0164 */ lhu    $a1, 0x4($s0)
/* 0168 */ cvt.s.w $f10, $f8
/* 016C */ negu   $a0, $a1
/* 0170 */ swc1   $f10, 0x20($s0)
/* 0174 */ lw     $t9, GOT_func_800155C4($gp)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ mtc1   $v0, $f16
/* 0184 */ lw     $gp, 0x28($sp)
/* 0188 */ addiu  $a0, $s0, 0x8
/* 018C */ cvt.s.w $f18, $f16
/* 0190 */ addiu  $a1, $s0, 0x1C
/* 0194 */ swc1   $f18, 0x24($s0)
/* 0198 */ lw     $t9, GOT_func_80015DAC($gp)
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lwc1   $f4, 0x1C($s0)
/* 01A8 */ lwc1   $f6, 0xC($s1)
/* 01AC */ lw     $gp, 0x28($sp)
/* 01B0 */ lwc1   $f10, 0x20($s0)
/* 01B4 */ add.s  $f8, $f4, $f6
/* 01B8 */ lwc1   $f4, 0x24($s0)
/* 01BC */ addiu  $a0, $zero, 0x64
/* 01C0 */ addiu  $a1, $zero, 0xC8
/* 01C4 */ swc1   $f8, 0x1C($s0)
/* 01C8 */ lwc1   $f16, 0x10($s1)
/* 01CC */ add.s  $f18, $f10, $f16
/* 01D0 */ swc1   $f18, 0x20($s0)
/* 01D4 */ lwc1   $f6, 0x14($s1)
/* 01D8 */ add.s  $f8, $f4, $f6
/* 01DC */ swc1   $f8, 0x24($s0)
/* 01E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ mtc1   $v0, $f10
/* 01F0 */ lw     $gp, 0x28($sp)
/* 01F4 */ addiu  $a0, $zero, 0x32
/* 01F8 */ cvt.s.w $f16, $f10
/* 01FC */ addiu  $a1, $zero, 0x64
/* 0200 */ swc1   $f16, 0x28($s0)
/* 0204 */ lw     $t9, GOT_func_800155C4($gp)
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ mtc1   $v0, $f18
/* 0214 */ lw     $gp, 0x28($sp)
/* 0218 */ cvt.s.w $f4, $f18
/* 021C */ swc1   $f4, 0x2C($s0)
.L220:
/* 0220 */ lw     $at, GOT_D_8008C958($gp)
/* 0224 */ lwc1   $f6, 0x2C($s0)
/* 0228 */ addiu  $t6, $s0, 0x8
/* 022C */ lwc1   $f8, 0x0($at)
/* 0230 */ mtc1   $zero, $f16
/* 0234 */ sub.s  $f10, $f6, $f8
/* 0238 */ swc1   $f10, 0x2C($s0)
/* 023C */ sw     $t6, 0x30($sp)
/* 0240 */ lwc1   $f18, 0x2C($s0)
/* 0244 */ c.lt.s $f16, $f18
/* 0248 */ nop
/* 024C */ bc1fl  .L294
/* 0250 */ lui    $at, 0x3F80
/* 0254 */ lw     $t8, GOT_D_8008C9C4($gp)
/* 0258 */ addiu  $t7, $zero, -0x1
/* 025C */ sw     $t7, 0x10($sp)
/* 0260 */ lw     $t8, 0x0($t8)
/* 0264 */ sw     $zero, 0x14($sp)
/* 0268 */ lui    $a3, 0x20
/* 026C */ lw     $t9, 0x0($t8)
/* 0270 */ ori    $a3, $a3, 0x1
/* 0274 */ or     $a0, $s1, $zero
/* 0278 */ lw     $t9, 0x8($t9)  # D_8008C9C4[1]
/* 027C */ addiu  $a1, $zero, 0x71F
/* 0280 */ addiu  $a2, $s0, 0x10
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x28($sp)
/* 0290 */ lui    $at, 0x3F80
.L294:
/* 0294 */ mtc1   $at, $f4
/* 0298 */ lw     $at, GOT_bss($gp)
/* 029C */ lw     $t9, GOT_func_800155C4($gp)
/* 02A0 */ swc1   $f4, %lo(bss_8)($at)
/* 02A4 */ lhu    $a1, 0x2($s0)
/* 02A8 */ jalr   $t9
/* 02AC */ negu   $a0, $a1
/* 02B0 */ mtc1   $v0, $f6
/* 02B4 */ lw     $gp, 0x28($sp)
/* 02B8 */ cvt.s.w $f8, $f6
/* 02BC */ lw     $at, GOT_bss($gp)
/* 02C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 02C4 */ swc1   $f8, %lo(bss_C)($at)
/* 02C8 */ lhu    $a1, 0x6($s0)
/* 02CC */ jalr   $t9
/* 02D0 */ negu   $a0, $a1
/* 02D4 */ mtc1   $v0, $f10
/* 02D8 */ lw     $gp, 0x28($sp)
/* 02DC */ cvt.s.w $f16, $f10
/* 02E0 */ lw     $at, GOT_bss($gp)
/* 02E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 02E8 */ swc1   $f16, %lo(bss_10)($at)
/* 02EC */ lhu    $a1, 0x4($s0)
/* 02F0 */ jalr   $t9
/* 02F4 */ negu   $a0, $a1
/* 02F8 */ mtc1   $v0, $f18
/* 02FC */ lw     $gp, 0x28($sp)
/* 0300 */ lw     $a0, 0x30($sp)
/* 0304 */ cvt.s.w $f4, $f18
/* 0308 */ lw     $t9, GOT_func_80015DAC($gp)
/* 030C */ lw     $at, GOT_bss($gp)
/* 0310 */ lw     $a1, GOT_bss($gp)
/* 0314 */ swc1   $f4, %lo(bss_14)($at)
/* 0318 */ jalr   $t9
/* 031C */ addiu  $a1, $a1, %lo(bss_C)
/* 0320 */ lw     $gp, 0x28($sp)
/* 0324 */ lwc1   $f8, 0xC($s1)
/* 0328 */ addiu  $t0, $zero, -0x1
/* 032C */ lw     $at, GOT_bss($gp)
/* 0330 */ lw     $t1, GOT_D_8008C9C4($gp)
/* 0334 */ lw     $a2, GOT_bss($gp)
/* 0338 */ lwc1   $f6, %lo(bss_C)($at)
/* 033C */ lw     $t1, 0x0($t1)
/* 0340 */ lui    $a3, 0x20
/* 0344 */ add.s  $f10, $f6, $f8
/* 0348 */ ori    $a3, $a3, 0x1
/* 034C */ or     $a0, $s1, $zero
/* 0350 */ addiu  $a1, $zero, 0x720
/* 0354 */ swc1   $f10, %lo(bss_C)($at)
/* 0358 */ lw     $at, GOT_bss($gp)
/* 035C */ lwc1   $f18, 0x10($s1)
/* 0360 */ addiu  $a2, $a2, %lo(bss_0)
/* 0364 */ lwc1   $f16, %lo(bss_10)($at)
/* 0368 */ add.s  $f4, $f16, $f18
/* 036C */ swc1   $f4, %lo(bss_10)($at)
/* 0370 */ lw     $at, GOT_bss($gp)
/* 0374 */ lwc1   $f8, 0x14($s1)
/* 0378 */ sw     $zero, 0x14($sp)
/* 037C */ lwc1   $f6, %lo(bss_14)($at)
/* 0380 */ sw     $t0, 0x10($sp)
/* 0384 */ add.s  $f10, $f6, $f8
/* 0388 */ swc1   $f10, %lo(bss_14)($at)
/* 038C */ lw     $t2, 0x0($t1)
/* 0390 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $gp, 0x28($sp)
.L3A0:
/* 03A0 */ lw     $ra, 0x2C($sp)
/* 03A4 */ lw     $s0, 0x20($sp)
/* 03A8 */ lw     $s1, 0x24($sp)
/* 03AC */ jr     $ra
/* 03B0 */ addiu  $sp, $sp, 0x38

# export 2
glabel MMP_trenchFX_update
/* 03B4 */ sw     $a0, 0x0($sp)
/* 03B8 */ jr     $ra
/* 03BC */ nop

# export 3
glabel MMP_trenchFX_print
/* 03C0 */ sw     $a0, 0x0($sp)
/* 03C4 */ sw     $a1, 0x4($sp)
/* 03C8 */ sw     $a2, 0x8($sp)
/* 03CC */ sw     $a3, 0xC($sp)
/* 03D0 */ jr     $ra
/* 03D4 */ nop

# export 4
glabel MMP_trenchFX_free
/* 03D8 */ lui    $gp, 0x0
/* 03DC */ ori    $gp, $gp, 0x0
/* 03E0 */ nop
/* 03E4 */ addiu  $sp, $sp, -0x20
/* 03E8 */ sw     $ra, 0x1C($sp)
/* 03EC */ sw     $gp, 0x18($sp)
/* 03F0 */ sw     $a1, 0x24($sp)
/* 03F4 */ lw     $t6, GOT_D_8008C9B4($gp)
/* 03F8 */ lw     $t6, 0x0($t6)
/* 03FC */ lw     $t7, 0x0($t6)
/* 0400 */ lw     $t9, 0x18($t7)  # D_8008C9B4[5]
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x18($sp)
/* 0410 */ lw     $ra, 0x1C($sp)
/* 0414 */ addiu  $sp, $sp, 0x20
/* 0418 */ jr     $ra
/* 041C */ nop

# export 5
glabel MMP_trenchFX_getModelFlags
/* 0420 */ sw     $a0, 0x0($sp)
/* 0424 */ or     $v0, $zero, $zero
/* 0428 */ jr     $ra
/* 042C */ nop

# export 6
glabel MMP_trenchFX_getStateSize
/* 0430 */ sw     $a0, 0x0($sp)
/* 0434 */ sw     $a1, 0x4($sp)
/* 0438 */ addiu  $v0, $zero, 0x30
/* 043C */ jr     $ra
/* 0440 */ nop
/* 0444 */ nop
/* 0448 */ nop
/* 044C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0xC
