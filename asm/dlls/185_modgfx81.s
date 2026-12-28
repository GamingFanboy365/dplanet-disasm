# DLL 185 (id 0x1051): modgfx81 (effect script for modgfx (DLL 14))
# text 0x470, rodata 0x20, data 0x120, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx81_ctor
dll_dtor   modgfx81_dtor
dll_export modgfx81_createSlimTube  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx81_createSlimTube
dll_data_relocs
dll_got_end

dll_text

glabel modgfx81_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx81_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# as modgfx80 with two thirds of the width
# export 0
glabel modgfx81_createSlimTube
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
/* 00E0 */ lui    $at, 0x3FC0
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
/* 01A8 */ addiu  $a2, $zero, 0x4000
/* 01AC */ sb     $a1, 0x16($v0)
/* 01B0 */ sb     $a1, 0x2E($v0)
/* 01B4 */ sb     $a1, 0x46($v0)
/* 01B8 */ addiu  $a1, $zero, 0x4
/* 01BC */ lw     $at, GOT_ro($gp)
/* 01C0 */ addiu  $t0, $zero, 0x4
/* 01C4 */ sw     $a2, 0x30($v0)
/* 01C8 */ addiu  $t9, $zero, 0x2
/* 01CC */ sw     $a2, 0x48($v0)
/* 01D0 */ addiu  $t1, $zero, 0x3
/* 01D4 */ addiu  $t2, $zero, 0x1
/* 01D8 */ addiu  $t3, $zero, 0x2000
/* 01DC */ sw     $a2, 0x90($v0)
/* 01E0 */ sh     $v1, 0x14($v0)
/* 01E4 */ sw     $a0, 0x10($v0)
/* 01E8 */ sw     $a3, 0x0($v0)
/* 01EC */ sh     $v1, 0x2C($v0)
/* 01F0 */ sw     $a0, 0x28($v0)
/* 01F4 */ sw     $t0, 0x18($v0)
/* 01F8 */ swc1   $f0, 0x20($v0)
/* 01FC */ swc1   $f0, 0x24($v0)
/* 0200 */ sh     $v1, 0x44($v0)
/* 0204 */ sw     $a0, 0x40($v0)
/* 0208 */ swc1   $f12, 0x34($v0)
/* 020C */ swc1   $f0, 0x38($v0)
/* 0210 */ swc1   $f0, 0x3C($v0)
/* 0214 */ sb     $t9, 0x5E($v0)
/* 0218 */ sh     $v1, 0x5C($v0)
/* 021C */ sw     $a0, 0x58($v0)
/* 0220 */ swc1   $f12, 0x4C($v0)
/* 0224 */ swc1   $f0, 0x50($v0)
/* 0228 */ swc1   $f0, 0x54($v0)
/* 022C */ sb     $t1, 0x76($v0)
/* 0230 */ sh     $t2, 0x74($v0)
/* 0234 */ sw     $zero, 0x70($v0)
/* 0238 */ sw     $t3, 0x60($v0)
/* 023C */ swc1   $f0, 0x64($v0)
/* 0240 */ swc1   $f0, 0x68($v0)
/* 0244 */ swc1   $f0, 0x6C($v0)
/* 0248 */ sb     $a1, 0x8E($v0)
/* 024C */ sh     $v1, 0x8C($v0)
/* 0250 */ sw     $a0, 0x88($v0)
/* 0254 */ sw     $t0, 0x78($v0)
/* 0258 */ swc1   $f0, 0x7C($v0)
/* 025C */ swc1   $f0, 0x80($v0)
/* 0260 */ swc1   $f0, 0x84($v0)
/* 0264 */ sb     $a1, 0xA6($v0)
/* 0268 */ sh     $v1, 0xA4($v0)
/* 026C */ sw     $a0, 0xA0($v0)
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
/* 02A4 */ addiu  $a2, $sp, 0x50
/* 02A8 */ addiu  $v0, $v0, 0xC0
/* 02AC */ subu   $t9, $v0, $a2
/* 02B0 */ addiu  $at, $zero, 0x18
/* 02B4 */ div    $zero, $t9, $at
/* 02B8 */ swc1   $f2, -0xC($v0)
/* 02BC */ swc1   $f8, -0x10($v0)
/* 02C0 */ lw     $t4, 0x3B0($sp)
/* 02C4 */ addiu  $t6, $zero, 0x1
/* 02C8 */ sw     $t6, 0x390($sp)
/* 02CC */ lw     $t6, GOT_data($gp)
/* 02D0 */ sw     $t4, 0x354($sp)
/* 02D4 */ lw     $t4, GOT_data($gp)
/* 02D8 */ lw     $t3, GOT_data($gp)
/* 02DC */ lw     $t2, GOT_data($gp)
/* 02E0 */ lw     $t5, 0x3B4($sp)
/* 02E4 */ addiu  $a1, $zero, 0x3
/* 02E8 */ sll    $a0, $a1, 1
/* 02EC */ addiu  $t6, $t6, %lo(data_110)
/* 02F0 */ lh     $t4, %lo(data_114)($t4)
/* 02F4 */ lh     $t3, %lo(data_110+2)($t3)
/* 02F8 */ lh     $t2, %lo(data_110)($t2)
/* 02FC */ addu   $v1, $a0, $t6
/* 0300 */ addiu  $t7, $zero, 0xE
/* 0304 */ addiu  $t8, $zero, 0x1E
/* 0308 */ mflo   $t1
/* 030C */ sh     $t5, 0x394($sp)
/* 0310 */ sb     $t7, 0x3A9($sp)
/* 0314 */ sb     $t8, 0x3AB($sp)
/* 0318 */ sb     $t1, 0x3AD($sp)
/* 031C */ addiu  $t5, $sp, 0x350
/* 0320 */ sb     $zero, 0x3A8($sp)
/* 0324 */ swc1   $f0, 0x37C($sp)
/* 0328 */ swc1   $f0, 0x380($sp)
/* 032C */ swc1   $f0, 0x384($sp)
/* 0330 */ swc1   $f0, 0x370($sp)
/* 0334 */ swc1   $f0, 0x374($sp)
/* 0338 */ swc1   $f0, 0x378($sp)
/* 033C */ sw     $zero, 0x38C($sp)
/* 0340 */ sb     $zero, 0x3AA($sp)
/* 0344 */ addu   $v0, $a0, $t5
/* 0348 */ swc1   $f2, 0x388($sp)
/* 034C */ sh     $t4, 0x39A($sp)
/* 0350 */ sh     $t3, 0x398($sp)
/* 0354 */ sh     $t2, 0x396($sp)
/* 0358 */ lh     $t1, 0x6($v1)
/* 035C */ lh     $t8, 0x2($v1)
/* 0360 */ lh     $t7, 0x0($v1)
/* 0364 */ lh     $t9, 0x4($v1)
/* 0368 */ sh     $t1, 0x4C($v0)
/* 036C */ sh     $t8, 0x48($v0)
/* 0370 */ sh     $t7, 0x46($v0)
/* 0374 */ sh     $t9, 0x4A($v0)
/* 0378 */ lw     $v0, 0x3BC($sp)
/* 037C */ lui    $at, 0xC01
/* 0380 */ ori    $at, $at, 0x40
/* 0384 */ or     $t2, $v0, $at
/* 0388 */ andi   $t3, $t2, 0x1
/* 038C */ sw     $a2, 0x350($sp)
/* 0390 */ beqz   $t3, .L40C
/* 0394 */ sw     $t2, 0x3A4($sp)
/* 0398 */ lw     $t4, 0x354($sp)
/* 039C */ lwc1   $f10, 0x37C($sp)
/* 03A0 */ lw     $t5, 0x3B8($sp)
/* 03A4 */ beql   $t4, $zero, .L3E0
/* 03A8 */ lwc1   $f8, 0x37C($sp)
/* 03AC */ lwc1   $f18, 0x18($t4)
/* 03B0 */ lwc1   $f6, 0x380($sp)
/* 03B4 */ add.s  $f4, $f10, $f18
/* 03B8 */ lwc1   $f18, 0x384($sp)
/* 03BC */ swc1   $f4, 0x37C($sp)
/* 03C0 */ lwc1   $f8, 0x1C($t4)
/* 03C4 */ add.s  $f10, $f6, $f8
/* 03C8 */ swc1   $f10, 0x380($sp)
/* 03CC */ lwc1   $f4, 0x20($t4)
/* 03D0 */ add.s  $f6, $f18, $f4
/* 03D4 */ b      .L40C
/* 03D8 */ swc1   $f6, 0x384($sp)
/* 03DC */ lwc1   $f8, 0x37C($sp)
.L3E0:
/* 03E0 */ lwc1   $f10, 0xC($t5)
/* 03E4 */ lwc1   $f4, 0x380($sp)
/* 03E8 */ add.s  $f18, $f8, $f10
/* 03EC */ lwc1   $f10, 0x384($sp)
/* 03F0 */ swc1   $f18, 0x37C($sp)
/* 03F4 */ lwc1   $f6, 0x10($t5)
/* 03F8 */ add.s  $f8, $f4, $f6
/* 03FC */ swc1   $f8, 0x380($sp)
/* 0400 */ lwc1   $f18, 0x14($t5)
/* 0404 */ add.s  $f4, $f10, $f18
/* 0408 */ swc1   $f4, 0x384($sp)
.L40C:
/* 040C */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 0410 */ lw     $t7, GOT_data($gp)
/* 0414 */ addiu  $t6, $zero, 0xC
/* 0418 */ lw     $t9, 0x0($t9)
/* 041C */ addiu  $t8, $zero, 0x586
/* 0420 */ addiu  $t7, $t7, %lo(data_8C)
/* 0424 */ sw     $t7, 0x14($sp)
/* 0428 */ sw     $t8, 0x18($sp)
/* 042C */ sw     $t6, 0x10($sp)
/* 0430 */ sw     $zero, 0x1C($sp)
/* 0434 */ lw     $t1, 0x0($t9)
/* 0438 */ lw     $a3, GOT_data($gp)
/* 043C */ addiu  $a0, $sp, 0x350
/* 0440 */ lw     $t9, 0x8($t1)  # gDLL_modgfx[1]
/* 0444 */ or     $a1, $zero, $zero
/* 0448 */ addiu  $a2, $zero, 0xE
/* 044C */ jalr   $t9
/* 0450 */ addiu  $a3, $a3, %lo(data_0)
/* 0454 */ lw     $gp, 0x28($sp)
/* 0458 */ lw     $ra, 0x2C($sp)
/* 045C */ addiu  $sp, $sp, 0x3B0
/* 0460 */ jr     $ra
/* 0464 */ nop
/* 0468 */ nop
/* 046C */ nop

dll_rodata
ro_0:
    .word 0x3F4CCCCD  # 0.8f
ro_4:
    .word 0x3BC49BA6  # 0.006f
ro_8:
    .word 0x3F4CCCCD  # 0.8f
ro_C:
    .word 0x3CE56042  # 0.028f
ro_10:
    .word 0x3F99999A  # 1.2f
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
