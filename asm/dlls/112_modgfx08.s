# DLL 112 (id 0x1008): modgfx08 (effect script for modgfx (DLL 14))
# text 0x4A0, rodata 0x10, data 0x140, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx08_ctor
dll_dtor   modgfx08_dtor
dll_export modgfx08_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx08_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx08_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx08_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# pale blue bow wave (two arms) that grows 25-fold over 450 ticks, with sound and particles 83, 84
# export 0
glabel modgfx08_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B0
/* 0028 */ sw     $s0, 0x2C($sp)
/* 002C */ lw     $s0, GOT_data($gp)
/* 0030 */ lw     $at, GOT_ro($gp)
/* 0034 */ sdc1   $f20, 0x20($sp)
/* 0038 */ mtc1   $zero, $f20
/* 003C */ sw     $ra, 0x34($sp)
/* 0040 */ sw     $gp, 0x30($sp)
/* 0044 */ sw     $a0, 0x3B0($sp)
/* 0048 */ sw     $a1, 0x3B4($sp)
/* 004C */ sw     $a2, 0x3B8($sp)
/* 0050 */ sw     $a3, 0x3BC($sp)
/* 0054 */ addiu  $s0, $s0, %lo(data_F4)
/* 0058 */ lwc1   $f0, %lo(ro_0)($at)
/* 005C */ addiu  $t9, $zero, 0x2
/* 0060 */ sw     $t9, 0x68($sp)
/* 0064 */ lw     $t9, GOT_mathRnd($gp)
/* 0068 */ addiu  $t6, $zero, 0xE
/* 006C */ addiu  $t7, $zero, 0x4
/* 0070 */ addiu  $t8, $zero, 0xE
/* 0074 */ addiu  $t2, $zero, 0xE
/* 0078 */ addiu  $t3, $zero, 0x8
/* 007C */ sb     $zero, 0x66($sp)
/* 0080 */ sh     $t6, 0x64($sp)
/* 0084 */ sw     $s0, 0x60($sp)
/* 0088 */ sw     $t7, 0x50($sp)
/* 008C */ swc1   $f20, 0x54($sp)
/* 0090 */ swc1   $f20, 0x58($sp)
/* 0094 */ swc1   $f20, 0x5C($sp)
/* 0098 */ sb     $zero, 0x7E($sp)
/* 009C */ sh     $t8, 0x7C($sp)
/* 00A0 */ sw     $s0, 0x78($sp)
/* 00A4 */ swc1   $f0, 0x6C($sp)
/* 00A8 */ swc1   $f0, 0x70($sp)
/* 00AC */ swc1   $f0, 0x74($sp)
/* 00B0 */ sb     $zero, 0x96($sp)
/* 00B4 */ sh     $t2, 0x94($sp)
/* 00B8 */ sw     $s0, 0x90($sp)
/* 00BC */ sw     $t3, 0x80($sp)
/* 00C0 */ or     $a0, $zero, $zero
/* 00C4 */ jalr   $t9
/* 00C8 */ addiu  $a1, $zero, 0x69
/* 00CC */ mtc1   $v0, $f4
/* 00D0 */ lui    $at, 0x4316
/* 00D4 */ mtc1   $at, $f8
/* 00D8 */ cvt.s.w $f6, $f4
/* 00DC */ lw     $gp, 0x30($sp)
/* 00E0 */ or     $a0, $zero, $zero
/* 00E4 */ addiu  $a1, $zero, 0x69
/* 00E8 */ lw     $t9, GOT_mathRnd($gp)
/* 00EC */ add.s  $f10, $f6, $f8
/* 00F0 */ jalr   $t9
/* 00F4 */ swc1   $f10, 0x84($sp)
/* 00F8 */ mtc1   $v0, $f16
/* 00FC */ lui    $at, 0x4316
/* 0100 */ mtc1   $at, $f4
/* 0104 */ cvt.s.w $f18, $f16
/* 0108 */ lw     $gp, 0x30($sp)
/* 010C */ or     $a0, $zero, $zero
/* 0110 */ addiu  $a1, $zero, 0x69
/* 0114 */ lw     $t9, GOT_mathRnd($gp)
/* 0118 */ add.s  $f6, $f18, $f4
/* 011C */ jalr   $t9
/* 0120 */ swc1   $f6, 0x88($sp)
/* 0124 */ mtc1   $v0, $f8
/* 0128 */ lui    $at, 0x4316
/* 012C */ mtc1   $at, $f16
/* 0130 */ cvt.s.w $f10, $f8
/* 0134 */ lw     $gp, 0x30($sp)
/* 0138 */ addiu  $t4, $zero, 0x1D8
/* 013C */ lui    $t5, 0x1
/* 0140 */ lw     $t9, GOT_mathRnd($gp)
/* 0144 */ addiu  $v1, $sp, 0xB0
/* 0148 */ add.s  $f18, $f10, $f16
/* 014C */ sb     $zero, 0xAE($sp)
/* 0150 */ sh     $t4, 0xAC($sp)
/* 0154 */ sw     $zero, 0xA8($sp)
/* 0158 */ swc1   $f18, 0x8C($sp)
/* 015C */ sw     $t5, 0x98($sp)
/* 0160 */ swc1   $f20, 0x9C($sp)
/* 0164 */ swc1   $f20, 0xA0($sp)
/* 0168 */ swc1   $f20, 0xA4($sp)
/* 016C */ sw     $v1, 0x4C($sp)
/* 0170 */ or     $a0, $zero, $zero
/* 0174 */ jalr   $t9
/* 0178 */ ori    $a1, $zero, 0xFFFE
/* 017C */ lw     $v1, 0x4C($sp)
/* 0180 */ lw     $gp, 0x30($sp)
/* 0184 */ lui    $at, 0x437F
/* 0188 */ mtc1   $at, $f8
/* 018C */ lui    $at, 0x40A0
/* 0190 */ mtc1   $at, $f0
/* 0194 */ lui    $at, 0x3F00
/* 0198 */ mtc1   $at, $f2
/* 019C */ addiu  $a2, $zero, 0xA
/* 01A0 */ lui    $at, 0x3F80
/* 01A4 */ swc1   $f2, 0x4C($v1)
/* 01A8 */ swc1   $f2, 0x64($v1)
/* 01AC */ mtc1   $at, $f2
/* 01B0 */ lui    $t8, 0x80
/* 01B4 */ sh     $a2, 0x2C($v1)
/* 01B8 */ sh     $a2, 0xBC($v1)
/* 01BC */ lui    $at, 0x4100
/* 01C0 */ addiu  $a2, $sp, 0x50
/* 01C4 */ sw     $t8, 0x78($v1)
/* 01C8 */ addiu  $v1, $v1, 0xD8
/* 01CC */ mtc1   $at, $f10
/* 01D0 */ subu   $t8, $v1, $a2
/* 01D4 */ addiu  $at, $zero, 0x18
/* 01D8 */ div    $zero, $t8, $at
/* 01DC */ mtc1   $v0, $f4
/* 01E0 */ addiu  $v0, $zero, 0x2
/* 01E4 */ addiu  $a1, $zero, 0x1
/* 01E8 */ cvt.s.w $f6, $f4
/* 01EC */ lw     $a3, GOT_data($gp)
/* 01F0 */ addiu  $a0, $zero, 0xE
/* 01F4 */ sb     $a1, -0xAA($v1)
/* 01F8 */ sb     $a1, -0x92($v1)
/* 01FC */ addiu  $a1, $zero, 0x4000
/* 0200 */ addiu  $t0, $zero, 0x4
/* 0204 */ addiu  $t6, $zero, 0x80
/* 0208 */ addiu  $t1, $zero, 0x2
/* 020C */ addiu  $t7, $zero, 0x53
/* 0210 */ addiu  $t9, $zero, 0x54
/* 0214 */ lui    $t2, 0x180
/* 0218 */ addiu  $a3, $a3, %lo(data_118)
/* 021C */ sw     $t6, -0xD8($v1)
/* 0220 */ sh     $a0, -0x94($v1)
/* 0224 */ sw     $s0, -0x98($v1)
/* 0228 */ sb     $v0, -0x7A($v1)
/* 022C */ sh     $a0, -0x7C($v1)
/* 0230 */ sw     $s0, -0x80($v1)
/* 0234 */ sw     $a1, -0x90($v1)
/* 0238 */ sb     $v0, -0x62($v1)
/* 023C */ sh     $a0, -0x64($v1)
/* 0240 */ sw     $s0, -0x68($v1)
/* 0244 */ sw     $a1, -0x78($v1)
/* 0248 */ sb     $v0, -0x4A($v1)
/* 024C */ sh     $t7, -0x4C($v1)
/* 0250 */ sb     $v0, -0x32($v1)
/* 0254 */ sh     $t9, -0x34($v1)
/* 0258 */ sw     $t2, -0x48($v1)
/* 025C */ sb     $v0, -0x1A($v1)
/* 0260 */ sb     $v0, -0x2($v1)
/* 0264 */ sh     $a0, -0x4($v1)
/* 0268 */ sw     $s0, -0x8($v1)
/* 026C */ sb     $zero, -0xC2($v1)
/* 0270 */ sh     $zero, -0xC4($v1)
/* 0274 */ sw     $zero, -0xC8($v1)
/* 0278 */ swc1   $f20, -0xD4($v1)
/* 027C */ swc1   $f20, -0xD0($v1)
/* 0280 */ swc1   $f6, -0xCC($v1)
/* 0284 */ sw     $a3, -0xB0($v1)
/* 0288 */ sw     $t0, -0xC0($v1)
/* 028C */ swc1   $f20, -0xB8($v1)
/* 0290 */ swc1   $f20, -0xB4($v1)
/* 0294 */ sw     $t1, -0xA8($v1)
/* 0298 */ swc1   $f20, -0x88($v1)
/* 029C */ swc1   $f20, -0x84($v1)
/* 02A0 */ swc1   $f20, -0x70($v1)
/* 02A4 */ swc1   $f20, -0x6C($v1)
/* 02A8 */ sw     $zero, -0x50($v1)
/* 02AC */ swc1   $f20, -0x58($v1)
/* 02B0 */ swc1   $f20, -0x54($v1)
/* 02B4 */ sw     $zero, -0x38($v1)
/* 02B8 */ swc1   $f20, -0x40($v1)
/* 02BC */ sw     $a3, -0x20($v1)
/* 02C0 */ sw     $t0, -0x30($v1)
/* 02C4 */ swc1   $f20, -0x2C($v1)
/* 02C8 */ swc1   $f20, -0x28($v1)
/* 02CC */ swc1   $f20, -0x24($v1)
/* 02D0 */ sw     $t1, -0x18($v1)
/* 02D4 */ swc1   $f8, -0xBC($v1)
/* 02D8 */ swc1   $f0, -0xA4($v1)
/* 02DC */ swc1   $f0, -0xA0($v1)
/* 02E0 */ swc1   $f0, -0x9C($v1)
/* 02E4 */ swc1   $f0, -0x14($v1)
/* 02E8 */ swc1   $f0, -0x10($v1)
/* 02EC */ swc1   $f0, -0xC($v1)
/* 02F0 */ swc1   $f2, -0x5C($v1)
/* 02F4 */ swc1   $f2, -0x44($v1)
/* 02F8 */ swc1   $f10, -0x3C($v1)
/* 02FC */ lw     $t3, 0x3B0($sp)
/* 0300 */ lw     $t4, 0x3B4($sp)
/* 0304 */ addiu  $t5, $zero, 0x1
/* 0308 */ sw     $t5, 0x390($sp)
/* 030C */ lw     $t5, GOT_data($gp)
/* 0310 */ sw     $t3, 0x354($sp)
/* 0314 */ sh     $t4, 0x394($sp)
/* 0318 */ lw     $t4, GOT_data($gp)
/* 031C */ lw     $t3, GOT_data($gp)
/* 0320 */ lw     $t2, GOT_data($gp)
/* 0324 */ addiu  $a1, $zero, 0x3
/* 0328 */ sll    $a0, $a1, 1
/* 032C */ addiu  $t5, $t5, %lo(data_12C)
/* 0330 */ lh     $t4, %lo(data_130)($t4)
/* 0334 */ lh     $t3, %lo(data_12C+2)($t3)
/* 0338 */ lh     $t2, %lo(data_12C)($t2)
/* 033C */ addu   $v1, $a0, $t5
/* 0340 */ addiu  $t6, $zero, 0xE
/* 0344 */ addiu  $t7, $zero, 0x10
/* 0348 */ mflo   $t9
/* 034C */ sb     $t6, 0x3A9($sp)
/* 0350 */ sb     $t7, 0x3AB($sp)
/* 0354 */ sb     $t9, 0x3AD($sp)
/* 0358 */ addiu  $s0, $sp, 0x350
/* 035C */ sb     $zero, 0x3A8($sp)
/* 0360 */ swc1   $f20, 0x37C($sp)
/* 0364 */ swc1   $f20, 0x384($sp)
/* 0368 */ swc1   $f20, 0x370($sp)
/* 036C */ swc1   $f20, 0x374($sp)
/* 0370 */ swc1   $f20, 0x378($sp)
/* 0374 */ sw     $zero, 0x38C($sp)
/* 0378 */ sb     $zero, 0x3AA($sp)
/* 037C */ addu   $v0, $s0, $a0
/* 0380 */ swc1   $f0, 0x380($sp)
/* 0384 */ swc1   $f2, 0x388($sp)
/* 0388 */ sh     $t4, 0x39A($sp)
/* 038C */ sh     $t3, 0x398($sp)
/* 0390 */ sh     $t2, 0x396($sp)
/* 0394 */ lh     $t9, 0x6($v1)
/* 0398 */ lh     $t7, 0x2($v1)
/* 039C */ lh     $t6, 0x0($v1)
/* 03A0 */ lh     $t8, 0x4($v1)
/* 03A4 */ sh     $t9, 0x4C($v0)
/* 03A8 */ sh     $t7, 0x48($v0)
/* 03AC */ sh     $t6, 0x46($v0)
/* 03B0 */ sh     $t8, 0x4A($v0)
/* 03B4 */ lw     $v0, 0x3BC($sp)
/* 03B8 */ lui    $at, 0x100
/* 03BC */ sw     $a2, 0x350($sp)
/* 03C0 */ or     $t2, $v0, $at
/* 03C4 */ andi   $t3, $t2, 0x1
/* 03C8 */ beqz   $t3, .L440
/* 03CC */ sw     $t2, 0x3A4($sp)
/* 03D0 */ lw     $t4, 0x354($sp)
/* 03D4 */ lwc1   $f16, 0x37C($sp)
/* 03D8 */ lw     $v0, 0x3B8($sp)
/* 03DC */ beqz   $t4, .L414
/* 03E0 */ lwc1   $f6, 0x37C($sp)
/* 03E4 */ lwc1   $f18, 0x18($t4)
/* 03E8 */ lwc1   $f6, 0x380($sp)
/* 03EC */ add.s  $f4, $f16, $f18
/* 03F0 */ lwc1   $f16, 0x384($sp)
/* 03F4 */ swc1   $f4, 0x37C($sp)
/* 03F8 */ lwc1   $f8, 0x1C($t4)
/* 03FC */ add.s  $f10, $f6, $f8
/* 0400 */ swc1   $f10, 0x380($sp)
/* 0404 */ lwc1   $f18, 0x20($t4)
/* 0408 */ add.s  $f4, $f16, $f18
/* 040C */ b      .L440
/* 0410 */ swc1   $f4, 0x384($sp)
.L414:
/* 0414 */ lwc1   $f8, 0xC($v0)
/* 0418 */ lwc1   $f16, 0x380($sp)
/* 041C */ add.s  $f10, $f6, $f8
/* 0420 */ lwc1   $f6, 0x384($sp)
/* 0424 */ swc1   $f10, 0x37C($sp)
/* 0428 */ lwc1   $f18, 0x10($v0)
/* 042C */ add.s  $f4, $f16, $f18
/* 0430 */ swc1   $f4, 0x380($sp)
/* 0434 */ lwc1   $f8, 0x14($v0)
/* 0438 */ add.s  $f10, $f6, $f8
/* 043C */ swc1   $f10, 0x384($sp)
.L440:
/* 0440 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0444 */ lw     $t6, GOT_data($gp)
/* 0448 */ addiu  $t5, $zero, 0xC
/* 044C */ lw     $t8, 0x0($t8)
/* 0450 */ addiu  $t7, $zero, 0x46
/* 0454 */ addiu  $t6, $t6, %lo(data_8C)
/* 0458 */ sw     $t6, 0x14($sp)
/* 045C */ sw     $t7, 0x18($sp)
/* 0460 */ sw     $t5, 0x10($sp)
/* 0464 */ sw     $zero, 0x1C($sp)
/* 0468 */ lw     $t9, 0x0($t8)
/* 046C */ lw     $a3, GOT_data($gp)
/* 0470 */ or     $a0, $s0, $zero
/* 0474 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 0478 */ or     $a1, $zero, $zero
/* 047C */ addiu  $a2, $zero, 0xE
/* 0480 */ jalr   $t9
/* 0484 */ addiu  $a3, $a3, %lo(data_0)
/* 0488 */ lw     $gp, 0x30($sp)
/* 048C */ lw     $ra, 0x34($sp)
/* 0490 */ ldc1   $f20, 0x20($sp)
/* 0494 */ lw     $s0, 0x2C($sp)
/* 0498 */ jr     $ra
/* 049C */ addiu  $sp, $sp, 0x3B0

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xF4480000
    .word 0x00000000
    .word 0x0000F768
    .word 0x0000044C
    .word 0x000B0000
    .word 0xFC180000
    .word 0x08980016
    .word 0x00000000
    .word 0x000009C4
    .word 0x00200000
    .word 0x03E80000
    .word 0x0898002A
    .word 0x00000898
    .word 0x0000044C
    .word 0x00340000
    .word 0x0BB80000
    .word 0x0000003F
    .word 0x0000F448
    .word 0x05DC0000
    .word 0x0000001F
    .word 0xF76805DC
    .word 0x044C000B
    .word 0x001FFC18
    .word 0x05DC0898
    .word 0x0016001F
    .word 0x000005DC
    .word 0x09C40020
    .word 0x001F03E8
    .word 0x05DC0898
    .word 0x002A001F
    .word 0x089805DC
    .word 0x044C0034
    .word 0x001F0BB8
    .word 0x05DC0000
    .word 0x003F001F
data_8C:
    .word 0x00000008
    .word 0x00070000
    .word 0x00010008
    .word 0x00010009
    .word 0x00080001
    .word 0x00020009
    .word 0x0002000A
    .word 0x00090002
    .word 0x0003000A
    .word 0x0003000B
    .word 0x000A0003
    .word 0x0004000B
    .word 0x0004000C
    .word 0x000B0004
    .word 0x0005000C
    .word 0x0005000D
    .word 0x000C0005
    .word 0x0006000D
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
data_F4:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
    .word 0x00000007
    .word 0x0006000D
data_118:
    .word 0x00010002
    .word 0x00030004
    .word 0x00050008
    .word 0x0009000A
    .word 0x000B000C
data_12C:
    .word 0x00000032
data_130:
    .word 0x01900032
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
