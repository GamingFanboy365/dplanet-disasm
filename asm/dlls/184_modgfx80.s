# DLL 184 (id 0x1050): modgfx80 (effect script for modgfx (DLL 14))
# text 0x470, rodata 0x20, data 0x120, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx80_ctor
dll_dtor   modgfx80_dtor
dll_export modgfx80_createTallTube  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx80_createTallTube
dll_data_relocs
dll_got_end

dll_text

glabel modgfx80_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx80_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# 14-point tube that grows to 130 times its height, texture scrolls up or down by arg5; used by GroundAnimator
# export 0
glabel modgfx80_createTallTube
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B0
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a0, 0x3B0($sp)
/* 0034 */ sw     $a1, 0x3B4($sp)
/* 0038 */ sw     $a2, 0x3B8($sp)
/* 003C */ sw     $a3, 0x3BC($sp)
/* 0040 */ lw     $t6, 0x3C4($sp)
/* 0044 */ mtc1   $zero, $f0
/* 0048 */ addiu  $t7, $zero, 0xE
/* 004C */ beqz   $t6, .L64
/* 0050 */ addiu  $t8, $zero, 0x4
/* 0054 */ lui    $at, 0xC000
/* 0058 */ mtc1   $at, $f12
/* 005C */ b      .L70
/* 0060 */ nop
.L64:
/* 0064 */ lui    $at, 0x4000
/* 0068 */ mtc1   $at, $f12
/* 006C */ nop
.L70:
/* 0070 */ lw     $a0, GOT_data($gp)
/* 0074 */ lw     $t9, 0x3C4($sp)
/* 0078 */ sb     $zero, 0x66($sp)
/* 007C */ addiu  $a0, $a0, %lo(data_F4)
/* 0080 */ sh     $t7, 0x64($sp)
/* 0084 */ sw     $a0, 0x60($sp)
/* 0088 */ sw     $t8, 0x50($sp)
/* 008C */ swc1   $f0, 0x54($sp)
/* 0090 */ swc1   $f0, 0x58($sp)
/* 0094 */ beqz   $t9, .L114
/* 0098 */ swc1   $f0, 0x5C($sp)
/* 009C */ lw     $at, GOT_ro($gp)
/* 00A0 */ lw     $t2, GOT_data($gp)
/* 00A4 */ addiu  $a3, $zero, 0x2
/* 00A8 */ lwc1   $f2, %lo(ro_0)($at)
/* 00AC */ lw     $at, GOT_ro($gp)
/* 00B0 */ addiu  $t1, $zero, 0x7
/* 00B4 */ or     $v0, $sp, $zero
/* 00B8 */ lwc1   $f14, %lo(ro_4)($at)
/* 00BC */ addiu  $t2, $t2, %lo(data_D4)
/* 00C0 */ sb     $zero, 0x7E($sp)
/* 00C4 */ sh     $t1, 0x7C($sp)
/* 00C8 */ sw     $t2, 0x78($sp)
/* 00CC */ sw     $a3, 0x68($sp)
/* 00D0 */ swc1   $f2, 0x6C($sp)
/* 00D4 */ swc1   $f2, 0x74($sp)
/* 00D8 */ swc1   $f14, 0x70($sp)
/* 00DC */ lw     $t4, GOT_data($gp)
/* 00E0 */ lui    $at, 0x4010
/* 00E4 */ mtc1   $at, $f16
/* 00E8 */ addiu  $t3, $zero, 0x7
/* 00EC */ addiu  $t4, $t4, %lo(data_E4)
/* 00F0 */ sb     $zero, 0x96($v0)
/* 00F4 */ sh     $t3, 0x94($v0)
/* 00F8 */ sw     $t4, 0x90($v0)
/* 00FC */ sw     $a3, 0x80($v0)
/* 0100 */ addiu  $v0, $v0, 0x98
/* 0104 */ swc1   $f14, -0x10($v0)
/* 0108 */ swc1   $f16, -0x14($v0)
/* 010C */ b      .L188
/* 0110 */ swc1   $f16, -0xC($v0)
.L114:
/* 0114 */ lw     $at, GOT_ro($gp)
/* 0118 */ lw     $t6, GOT_data($gp)
/* 011C */ addiu  $a3, $zero, 0x2
/* 0120 */ lwc1   $f2, %lo(ro_8)($at)
/* 0124 */ lw     $at, GOT_ro($gp)
/* 0128 */ addiu  $t5, $zero, 0x7
/* 012C */ or     $v0, $sp, $zero
/* 0130 */ lwc1   $f14, %lo(ro_C)($at)
/* 0134 */ lw     $at, GOT_ro($gp)
/* 0138 */ addiu  $t6, $t6, %lo(data_D4)
/* 013C */ sb     $zero, 0x7E($sp)
/* 0140 */ lwc1   $f16, %lo(ro_10)($at)
/* 0144 */ sh     $t5, 0x7C($sp)
/* 0148 */ sw     $t6, 0x78($sp)
/* 014C */ sw     $a3, 0x68($sp)
/* 0150 */ swc1   $f2, 0x6C($sp)
/* 0154 */ swc1   $f2, 0x74($sp)
/* 0158 */ swc1   $f14, 0x70($sp)
/* 015C */ lw     $t8, GOT_data($gp)
/* 0160 */ addiu  $t7, $zero, 0x7
/* 0164 */ sb     $zero, 0x96($v0)
/* 0168 */ addiu  $t8, $t8, %lo(data_E4)
/* 016C */ sh     $t7, 0x94($v0)
/* 0170 */ sw     $t8, 0x90($v0)
/* 0174 */ sw     $a3, 0x80($v0)
/* 0178 */ addiu  $v0, $v0, 0x98
/* 017C */ swc1   $f14, -0x10($v0)
/* 0180 */ swc1   $f16, -0x14($v0)
/* 0184 */ swc1   $f16, -0xC($v0)
.L188:
/* 0188 */ lui    $at, 0x3F80
/* 018C */ mtc1   $at, $f2
/* 0190 */ addiu  $v1, $zero, 0xE
/* 0194 */ addiu  $a1, $zero, 0x1
/* 0198 */ lui    $at, 0x4302
/* 019C */ mtc1   $at, $f4
/* 01A0 */ lui    $at, 0x437F
/* 01A4 */ mtc1   $at, $f6
/* 01A8 */ sb     $a1, 0x16($v0)
/* 01AC */ sb     $a1, 0x2E($v0)
/* 01B0 */ sb     $a1, 0x46($v0)
/* 01B4 */ addiu  $a2, $zero, 0x4000
/* 01B8 */ addiu  $a1, $zero, 0x4
/* 01BC */ lw     $at, GOT_ro($gp)
/* 01C0 */ addiu  $t0, $zero, 0x4
/* 01C4 */ addiu  $t9, $zero, 0x2
/* 01C8 */ addiu  $t1, $zero, 0x3
/* 01CC */ addiu  $t2, $zero, 0x1
/* 01D0 */ addiu  $t3, $zero, 0x2000
/* 01D4 */ sh     $v1, 0x14($v0)
/* 01D8 */ sw     $a0, 0x10($v0)
/* 01DC */ sw     $a3, 0x0($v0)
/* 01E0 */ sh     $v1, 0x2C($v0)
/* 01E4 */ sw     $a0, 0x28($v0)
/* 01E8 */ sw     $t0, 0x18($v0)
/* 01EC */ swc1   $f0, 0x20($v0)
/* 01F0 */ swc1   $f0, 0x24($v0)
/* 01F4 */ sh     $v1, 0x44($v0)
/* 01F8 */ sw     $a0, 0x40($v0)
/* 01FC */ sw     $a2, 0x30($v0)
/* 0200 */ swc1   $f12, 0x34($v0)
/* 0204 */ swc1   $f0, 0x38($v0)
/* 0208 */ swc1   $f0, 0x3C($v0)
/* 020C */ sb     $t9, 0x5E($v0)
/* 0210 */ sh     $v1, 0x5C($v0)
/* 0214 */ sw     $a0, 0x58($v0)
/* 0218 */ sw     $a2, 0x48($v0)
/* 021C */ swc1   $f12, 0x4C($v0)
/* 0220 */ swc1   $f0, 0x50($v0)
/* 0224 */ swc1   $f0, 0x54($v0)
/* 0228 */ sb     $t1, 0x76($v0)
/* 022C */ sh     $t2, 0x74($v0)
/* 0230 */ sw     $zero, 0x70($v0)
/* 0234 */ sw     $t3, 0x60($v0)
/* 0238 */ swc1   $f0, 0x64($v0)
/* 023C */ swc1   $f0, 0x68($v0)
/* 0240 */ swc1   $f0, 0x6C($v0)
/* 0244 */ sb     $a1, 0x8E($v0)
/* 0248 */ sh     $v1, 0x8C($v0)
/* 024C */ sw     $a0, 0x88($v0)
/* 0250 */ sw     $t0, 0x78($v0)
/* 0254 */ swc1   $f0, 0x7C($v0)
/* 0258 */ swc1   $f0, 0x80($v0)
/* 025C */ swc1   $f0, 0x84($v0)
/* 0260 */ sb     $a1, 0xA6($v0)
/* 0264 */ sh     $v1, 0xA4($v0)
/* 0268 */ sw     $a0, 0xA0($v0)
/* 026C */ sw     $a2, 0x90($v0)
/* 0270 */ swc1   $f12, 0x94($v0)
/* 0274 */ swc1   $f0, 0x98($v0)
/* 0278 */ swc1   $f0, 0x9C($v0)
/* 027C */ sb     $a1, 0xBE($v0)
/* 0280 */ sh     $v1, 0xBC($v0)
/* 0284 */ sw     $a0, 0xB8($v0)
/* 0288 */ sw     $a3, 0xA8($v0)
/* 028C */ swc1   $f2, 0x4($v0)
/* 0290 */ swc1   $f2, 0xC($v0)
/* 0294 */ swc1   $f2, 0xAC($v0)
/* 0298 */ swc1   $f4, 0x8($v0)
/* 029C */ swc1   $f6, 0x1C($v0)
/* 02A0 */ lwc1   $f8, %lo(ro_14)($at)
/* 02A4 */ lui    $at, 0xC100
/* 02A8 */ mtc1   $at, $f10
/* 02AC */ addiu  $a2, $sp, 0x50
/* 02B0 */ addiu  $v0, $v0, 0xC0
/* 02B4 */ subu   $t9, $v0, $a2
/* 02B8 */ addiu  $at, $zero, 0x18
/* 02BC */ div    $zero, $t9, $at
/* 02C0 */ swc1   $f2, -0xC($v0)
/* 02C4 */ swc1   $f8, -0x10($v0)
/* 02C8 */ lw     $t4, 0x3B0($sp)
/* 02CC */ addiu  $t6, $zero, 0x1
/* 02D0 */ sw     $t6, 0x390($sp)
/* 02D4 */ lw     $t6, GOT_data($gp)
/* 02D8 */ sw     $t4, 0x354($sp)
/* 02DC */ lw     $t4, GOT_data($gp)
/* 02E0 */ lw     $t3, GOT_data($gp)
/* 02E4 */ lw     $t2, GOT_data($gp)
/* 02E8 */ lw     $t5, 0x3B4($sp)
/* 02EC */ addiu  $a1, $zero, 0x3
/* 02F0 */ sll    $a0, $a1, 1
/* 02F4 */ addiu  $t6, $t6, %lo(data_110)
/* 02F8 */ lh     $t4, %lo(data_114)($t4)
/* 02FC */ lh     $t3, %lo(data_110+2)($t3)
/* 0300 */ lh     $t2, %lo(data_110)($t2)
/* 0304 */ addu   $v1, $a0, $t6
/* 0308 */ addiu  $t7, $zero, 0xE
/* 030C */ addiu  $t8, $zero, 0x1E
/* 0310 */ mflo   $t1
/* 0314 */ sh     $t5, 0x394($sp)
/* 0318 */ sb     $t7, 0x3A9($sp)
/* 031C */ sb     $t8, 0x3AB($sp)
/* 0320 */ sb     $t1, 0x3AD($sp)
/* 0324 */ addiu  $t5, $sp, 0x350
/* 0328 */ sb     $zero, 0x3A8($sp)
/* 032C */ swc1   $f0, 0x37C($sp)
/* 0330 */ swc1   $f0, 0x384($sp)
/* 0334 */ swc1   $f0, 0x370($sp)
/* 0338 */ swc1   $f0, 0x374($sp)
/* 033C */ swc1   $f0, 0x378($sp)
/* 0340 */ sw     $zero, 0x38C($sp)
/* 0344 */ sb     $zero, 0x3AA($sp)
/* 0348 */ addu   $v0, $a0, $t5
/* 034C */ swc1   $f2, 0x388($sp)
/* 0350 */ swc1   $f10, 0x380($sp)
/* 0354 */ sh     $t4, 0x39A($sp)
/* 0358 */ sh     $t3, 0x398($sp)
/* 035C */ sh     $t2, 0x396($sp)
/* 0360 */ lh     $t1, 0x6($v1)
/* 0364 */ lh     $t8, 0x2($v1)
/* 0368 */ lh     $t7, 0x0($v1)
/* 036C */ lh     $t9, 0x4($v1)
/* 0370 */ sh     $t1, 0x4C($v0)
/* 0374 */ sh     $t8, 0x48($v0)
/* 0378 */ sh     $t7, 0x46($v0)
/* 037C */ sh     $t9, 0x4A($v0)
/* 0380 */ lw     $v0, 0x3BC($sp)
/* 0384 */ lui    $at, 0xC01
/* 0388 */ ori    $at, $at, 0x40
/* 038C */ or     $t2, $v0, $at
/* 0390 */ andi   $t3, $t2, 0x1
/* 0394 */ sw     $a2, 0x350($sp)
/* 0398 */ beqz   $t3, .L414
/* 039C */ sw     $t2, 0x3A4($sp)
/* 03A0 */ lw     $t4, 0x354($sp)
/* 03A4 */ lwc1   $f18, 0x37C($sp)
/* 03A8 */ lw     $t5, 0x3B8($sp)
/* 03AC */ beql   $t4, $zero, .L3E8
/* 03B0 */ lwc1   $f10, 0x37C($sp)
/* 03B4 */ lwc1   $f4, 0x18($t4)
/* 03B8 */ lwc1   $f8, 0x380($sp)
/* 03BC */ add.s  $f6, $f18, $f4
/* 03C0 */ lwc1   $f4, 0x384($sp)
/* 03C4 */ swc1   $f6, 0x37C($sp)
/* 03C8 */ lwc1   $f10, 0x1C($t4)
/* 03CC */ add.s  $f18, $f8, $f10
/* 03D0 */ swc1   $f18, 0x380($sp)
/* 03D4 */ lwc1   $f6, 0x20($t4)
/* 03D8 */ add.s  $f8, $f4, $f6
/* 03DC */ b      .L414
/* 03E0 */ swc1   $f8, 0x384($sp)
/* 03E4 */ lwc1   $f10, 0x37C($sp)
.L3E8:
/* 03E8 */ lwc1   $f18, 0xC($t5)
/* 03EC */ lwc1   $f6, 0x380($sp)
/* 03F0 */ add.s  $f4, $f10, $f18
/* 03F4 */ lwc1   $f18, 0x384($sp)
/* 03F8 */ swc1   $f4, 0x37C($sp)
/* 03FC */ lwc1   $f8, 0x10($t5)
/* 0400 */ add.s  $f10, $f6, $f8
/* 0404 */ swc1   $f10, 0x380($sp)
/* 0408 */ lwc1   $f4, 0x14($t5)
/* 040C */ add.s  $f6, $f18, $f4
/* 0410 */ swc1   $f6, 0x384($sp)
.L414:
/* 0414 */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 0418 */ lw     $t7, GOT_data($gp)
/* 041C */ addiu  $t6, $zero, 0xC
/* 0420 */ lw     $t9, 0x0($t9)
/* 0424 */ addiu  $t8, $zero, 0x586
/* 0428 */ addiu  $t7, $t7, %lo(data_8C)
/* 042C */ sw     $t7, 0x14($sp)
/* 0430 */ sw     $t8, 0x18($sp)
/* 0434 */ sw     $t6, 0x10($sp)
/* 0438 */ sw     $zero, 0x1C($sp)
/* 043C */ lw     $t1, 0x0($t9)
/* 0440 */ lw     $a3, GOT_data($gp)
/* 0444 */ addiu  $a0, $sp, 0x350
/* 0448 */ lw     $t9, 0x8($t1)  # gDLL_modgfx[1]
/* 044C */ or     $a1, $zero, $zero
/* 0450 */ addiu  $a2, $zero, 0xE
/* 0454 */ jalr   $t9
/* 0458 */ addiu  $a3, $a3, %lo(data_0)
/* 045C */ lw     $gp, 0x28($sp)
/* 0460 */ lw     $ra, 0x2C($sp)
/* 0464 */ addiu  $sp, $sp, 0x3B0
/* 0468 */ jr     $ra
/* 046C */ nop

dll_rodata
ro_0:
    .word 0x3F99999A  # 1.2f
ro_4:
    .word 0x3C1374BC  # 0.009f
ro_8:
    .word 0x3F99999A  # 1.2f
ro_C:
    .word 0x3D2C0831  # 0.042f
ro_10:
    .word 0x3FE66666  # 1.8f
ro_14:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000362
    .word 0x000001F4
    .word 0x001F0000
    .word 0x03620000
    .word 0xFE0C003F
    .word 0x00000000
    .word 0x0000FC18
    .word 0x005F0000
    .word 0xFC9E0000
    .word 0xFE0C007F
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x009E0000
    .word 0x00000000
    .word 0x03E800BC
    .word 0x00000000
    .word 0x03E803E8
    .word 0x0000001F
    .word 0x036203E8
    .word 0x01F4001F
    .word 0x001F0362
    .word 0x03E8FE0C
    .word 0x003F001F
    .word 0x000003E8
    .word 0xFC18005F
    .word 0x001FFC9E
    .word 0x03E8FE0C
    .word 0x007F001F
    .word 0xFC9E03E8
    .word 0x01F4009E
    .word 0x001F0000
    .word 0x03E803E8
    .word 0x00BC001F
data_8C:
    .word 0x00000001
    .word 0x00080000
    .word 0x00080007
    .word 0x00010002
    .word 0x00090001
    .word 0x00090008
    .word 0x00020003
    .word 0x000A0002
    .word 0x000A0009
    .word 0x00030004
    .word 0x000B0003
    .word 0x000B000A
    .word 0x00040005
    .word 0x000C0004
    .word 0x000C000B
    .word 0x00050006
    .word 0x000D0005
    .word 0x000D000C
data_D4:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_E4:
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
data_110:
    .word 0x00000096
data_114:
    .word 0x00FA0001
    .word 0x00320000
    .word 0x00000000
