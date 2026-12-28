# DLL 168 (id 0x1040): modgfx64 (effect script for modgfx (DLL 14))
# text 0x460, rodata 0x10, data 0x230, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx64_ctor
dll_dtor   modgfx64_dtor
dll_export modgfx64_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx64_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx64_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx64_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# small glowing ring sliding 14 units along the sword and fading; colour by variant, other way with arg5
# export 0
glabel modgfx64_start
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
/* 0040 */ lw     $t9, GOT_mathRnd($gp)
/* 0044 */ or     $a0, $zero, $zero
/* 0048 */ addiu  $a1, $zero, 0x1E
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $gp, 0x28($sp)
/* 0058 */ addiu  $t6, $v0, 0x1E
/* 005C */ mtc1   $zero, $f0
/* 0060 */ lw     $a2, GOT_data($gp)
/* 0064 */ lw     $at, GOT_ro($gp)
/* 0068 */ lw     $a0, GOT_data($gp)
/* 006C */ addiu  $a2, $a2, %lo(data_214)
/* 0070 */ sh     $t6, 0x2($a2)
/* 0074 */ lh     $t7, 0x2($a2)
/* 0078 */ addiu  $a0, $a0, %lo(data_1DC)
/* 007C */ lw     $a3, 0x3C4($sp)
/* 0080 */ sh     $t7, 0x4($a2)
/* 0084 */ lwc1   $f2, %lo(ro_0)($at)
/* 0088 */ lw     $at, GOT_ro($gp)
/* 008C */ addiu  $t8, $zero, 0x12
/* 0090 */ addiu  $t9, $zero, 0x4
/* 0094 */ lwc1   $f4, %lo(ro_4)($at)
/* 0098 */ addiu  $t5, $zero, 0x12
/* 009C */ addiu  $t6, $zero, 0x2
/* 00A0 */ or     $v1, $sp, $zero
/* 00A4 */ lw     $t1, 0x3B4($sp)
/* 00A8 */ lw     $t4, 0x3B8($sp)
/* 00AC */ sb     $zero, 0x66($sp)
/* 00B0 */ sh     $t8, 0x64($sp)
/* 00B4 */ sw     $a0, 0x60($sp)
/* 00B8 */ sw     $t9, 0x50($sp)
/* 00BC */ sb     $zero, 0x7E($sp)
/* 00C0 */ sh     $t5, 0x7C($sp)
/* 00C4 */ sw     $a0, 0x78($sp)
/* 00C8 */ sw     $t6, 0x68($sp)
/* 00CC */ swc1   $f0, 0x54($sp)
/* 00D0 */ swc1   $f0, 0x58($sp)
/* 00D4 */ swc1   $f0, 0x5C($sp)
/* 00D8 */ swc1   $f2, 0x6C($sp)
/* 00DC */ swc1   $f2, 0x74($sp)
/* 00E0 */ swc1   $f4, 0x70($sp)
/* 00E4 */ lui    $at, 0x437F
/* 00E8 */ mtc1   $at, $f6
/* 00EC */ addiu  $v0, $zero, 0x12
/* 00F0 */ addiu  $a1, $zero, 0x1
/* 00F4 */ addiu  $t0, $zero, 0x4
/* 00F8 */ lui    $t2, 0x40
/* 00FC */ sb     $a1, 0x96($v1)
/* 0100 */ sh     $v0, 0x94($v1)
/* 0104 */ sw     $a0, 0x90($v1)
/* 0108 */ sw     $t0, 0x80($v1)
/* 010C */ addiu  $v1, $v1, 0x98
/* 0110 */ sb     $a1, 0x16($v1)
/* 0114 */ sh     $v0, 0x14($v1)
/* 0118 */ sw     $a0, 0x10($v1)
/* 011C */ sw     $t2, 0x0($v1)
/* 0120 */ swc1   $f0, -0x10($v1)
/* 0124 */ swc1   $f0, -0xC($v1)
/* 0128 */ swc1   $f0, 0x4($v1)
/* 012C */ beqz   $a3, .L144
/* 0130 */ swc1   $f6, -0x14($v1)
/* 0134 */ lui    $at, 0xC0E0
/* 0138 */ mtc1   $at, $f8
/* 013C */ b      .L154
/* 0140 */ swc1   $f8, 0x8($v1)
.L144:
/* 0144 */ lui    $at, 0x40E0
/* 0148 */ mtc1   $at, $f10
/* 014C */ nop
/* 0150 */ swc1   $f10, 0x8($v1)
.L154:
/* 0154 */ addiu  $t3, $zero, 0x4000
/* 0158 */ swc1   $f0, 0xC($v1)
/* 015C */ addiu  $v1, $v1, 0x18
/* 0160 */ sb     $a1, 0x16($v1)
/* 0164 */ sh     $v0, 0x14($v1)
/* 0168 */ sw     $a0, 0x10($v1)
/* 016C */ sw     $t3, 0x0($v1)
/* 0170 */ beqz   $a3, .L188
/* 0174 */ swc1   $f0, 0x4($v1)
/* 0178 */ lui    $at, 0x3F80
/* 017C */ mtc1   $at, $f2
/* 0180 */ b      .L19C
/* 0184 */ swc1   $f2, 0x8($v1)
.L188:
/* 0188 */ lui    $at, 0xBF80
/* 018C */ mtc1   $at, $f16
/* 0190 */ lui    $at, 0x3F80
/* 0194 */ mtc1   $at, $f2
/* 0198 */ swc1   $f16, 0x8($v1)
.L19C:
/* 019C */ addiu  $a1, $zero, 0x2
/* 01A0 */ swc1   $f0, 0xC($v1)
/* 01A4 */ sb     $a1, 0x2E($v1)
/* 01A8 */ sh     $v0, 0x2C($v1)
/* 01AC */ sw     $a0, 0x28($v1)
/* 01B0 */ sw     $t0, 0x18($v1)
/* 01B4 */ swc1   $f0, 0x1C($v1)
/* 01B8 */ swc1   $f0, 0x20($v1)
/* 01BC */ swc1   $f0, 0x24($v1)
/* 01C0 */ addiu  $v1, $v1, 0x30
/* 01C4 */ sb     $a1, 0x16($v1)
/* 01C8 */ sh     $v0, 0x14($v1)
/* 01CC */ sw     $a0, 0x10($v1)
/* 01D0 */ sw     $t2, 0x0($v1)
/* 01D4 */ beqz   $a3, .L1EC
/* 01D8 */ swc1   $f0, 0x4($v1)
/* 01DC */ lui    $at, 0xC0E0
/* 01E0 */ mtc1   $at, $f18
/* 01E4 */ b      .L1FC
/* 01E8 */ swc1   $f18, 0x8($v1)
.L1EC:
/* 01EC */ lui    $at, 0x40E0
/* 01F0 */ mtc1   $at, $f4
/* 01F4 */ nop
/* 01F8 */ swc1   $f4, 0x8($v1)
.L1FC:
/* 01FC */ swc1   $f0, 0xC($v1)
/* 0200 */ addiu  $v1, $v1, 0x18
/* 0204 */ sb     $a1, 0x16($v1)
/* 0208 */ sh     $v0, 0x14($v1)
/* 020C */ sw     $a0, 0x10($v1)
/* 0210 */ sw     $t3, 0x0($v1)
/* 0214 */ beqz   $a3, .L224
/* 0218 */ swc1   $f0, 0x4($v1)
/* 021C */ b      .L234
/* 0220 */ swc1   $f2, 0x8($v1)
.L224:
/* 0224 */ lui    $at, 0xBF80
/* 0228 */ mtc1   $at, $f6
/* 022C */ nop
/* 0230 */ swc1   $f6, 0x8($v1)
.L234:
/* 0234 */ addiu  $t7, $zero, 0x2
/* 0238 */ swc1   $f0, 0xC($v1)
/* 023C */ sb     $a1, 0x2E($v1)
/* 0240 */ sh     $v0, 0x2C($v1)
/* 0244 */ sw     $a0, 0x28($v1)
/* 0248 */ sw     $t7, 0x18($v1)
/* 024C */ swc1   $f2, 0x1C($v1)
/* 0250 */ swc1   $f2, 0x20($v1)
/* 0254 */ swc1   $f2, 0x24($v1)
/* 0258 */ lw     $t8, 0x3B0($sp)
/* 025C */ addiu  $v1, $v1, 0x30
/* 0260 */ sb     $zero, 0x3A8($sp)
/* 0264 */ sh     $t1, 0x394($sp)
/* 0268 */ swc1   $f0, 0x37C($sp)
/* 026C */ beqz   $a3, .L284
/* 0270 */ sw     $t8, 0x354($sp)
/* 0274 */ lui    $at, 0xC000
/* 0278 */ mtc1   $at, $f8
/* 027C */ b      .L294
/* 0280 */ swc1   $f8, 0x380($sp)
.L284:
/* 0284 */ lui    $at, 0x4000
/* 0288 */ mtc1   $at, $f10
/* 028C */ nop
/* 0290 */ swc1   $f10, 0x380($sp)
.L294:
/* 0294 */ addiu  $t0, $sp, 0x50
/* 0298 */ subu   $t7, $v1, $t0
/* 029C */ addiu  $at, $zero, 0x18
/* 02A0 */ div    $zero, $t7, $at
/* 02A4 */ addiu  $t9, $zero, 0x1
/* 02A8 */ addiu  $t5, $zero, 0x12
/* 02AC */ addiu  $t6, $zero, 0x10
/* 02B0 */ sw     $t9, 0x390($sp)
/* 02B4 */ sb     $t5, 0x3A9($sp)
/* 02B8 */ sb     $t6, 0x3AB($sp)
/* 02BC */ lw     $t6, GOT_data($gp)
/* 02C0 */ lw     $t5, GOT_data($gp)
/* 02C4 */ lw     $t9, GOT_data($gp)
/* 02C8 */ addiu  $a1, $zero, 0x3
/* 02CC */ lh     $t6, %lo(data_218)($t6)
/* 02D0 */ lh     $t5, %lo(data_214+2)($t5)
/* 02D4 */ lh     $t9, %lo(data_214)($t9)
/* 02D8 */ sll    $a0, $a1, 1
/* 02DC */ lui    $v0, 0x408
/* 02E0 */ addu   $v1, $a2, $a0
/* 02E4 */ ori    $v0, $v0, 0x400
/* 02E8 */ mflo   $t8
/* 02EC */ sb     $t8, 0x3AD($sp)
/* 02F0 */ sw     $v0, 0x3A4($sp)
/* 02F4 */ addiu  $t7, $sp, 0x350
/* 02F8 */ sh     $t6, 0x39A($sp)
/* 02FC */ sh     $t5, 0x398($sp)
/* 0300 */ sh     $t9, 0x396($sp)
/* 0304 */ swc1   $f0, 0x384($sp)
/* 0308 */ swc1   $f0, 0x370($sp)
/* 030C */ swc1   $f0, 0x374($sp)
/* 0310 */ swc1   $f0, 0x378($sp)
/* 0314 */ swc1   $f2, 0x388($sp)
/* 0318 */ sw     $zero, 0x38C($sp)
/* 031C */ sb     $zero, 0x3AA($sp)
/* 0320 */ addu   $v0, $a0, $t7
/* 0324 */ lh     $t9, 0x2($v1)
/* 0328 */ lh     $t5, 0x4($v1)
/* 032C */ lh     $t6, 0x6($v1)
/* 0330 */ lh     $t8, 0x0($v1)
/* 0334 */ sh     $t9, 0x48($v0)
/* 0338 */ sh     $t5, 0x4A($v0)
/* 033C */ sh     $t6, 0x4C($v0)
/* 0340 */ sh     $t8, 0x46($v0)
/* 0344 */ lw     $v0, 0x3A4($sp)
/* 0348 */ lw     $t7, 0x3BC($sp)
/* 034C */ sw     $t0, 0x350($sp)
/* 0350 */ addiu  $t5, $zero, 0x10
/* 0354 */ or     $v0, $v0, $t7
/* 0358 */ andi   $t8, $v0, 0x1
/* 035C */ beqz   $t8, .L3D4
/* 0360 */ sw     $v0, 0x3A4($sp)
/* 0364 */ lw     $t9, 0x354($sp)
/* 0368 */ lwc1   $f16, 0x37C($sp)
/* 036C */ lwc1   $f6, 0x37C($sp)
/* 0370 */ beql   $t9, $zero, .L3AC
/* 0374 */ lwc1   $f8, 0xC($t4)
/* 0378 */ lwc1   $f18, 0x18($t9)
/* 037C */ lwc1   $f6, 0x380($sp)
/* 0380 */ add.s  $f4, $f16, $f18
/* 0384 */ lwc1   $f16, 0x384($sp)
/* 0388 */ swc1   $f4, 0x37C($sp)
/* 038C */ lwc1   $f8, 0x1C($t9)
/* 0390 */ add.s  $f10, $f6, $f8
/* 0394 */ swc1   $f10, 0x380($sp)
/* 0398 */ lwc1   $f18, 0x20($t9)
/* 039C */ add.s  $f4, $f16, $f18
/* 03A0 */ b      .L3D4
/* 03A4 */ swc1   $f4, 0x384($sp)
/* 03A8 */ lwc1   $f8, 0xC($t4)
.L3AC:
/* 03AC */ lwc1   $f16, 0x380($sp)
/* 03B0 */ add.s  $f10, $f6, $f8
/* 03B4 */ lwc1   $f6, 0x384($sp)
/* 03B8 */ swc1   $f10, 0x37C($sp)
/* 03BC */ lwc1   $f18, 0x10($t4)
/* 03C0 */ add.s  $f4, $f16, $f18
/* 03C4 */ swc1   $f4, 0x380($sp)
/* 03C8 */ lwc1   $f8, 0x14($t4)
/* 03CC */ add.s  $f10, $f6, $f8
/* 03D0 */ swc1   $f10, 0x384($sp)
.L3D4:
/* 03D4 */ bnez   $t1, .L3E4
/* 03D8 */ addiu  $at, $zero, 0x1
/* 03DC */ b      .L3F4
/* 03E0 */ addiu  $v0, $zero, 0x3E9
.L3E4:
/* 03E4 */ bne    $t1, $at, .L3F4
/* 03E8 */ addiu  $v0, $zero, 0x3F3
/* 03EC */ b      .L3F4
/* 03F0 */ addiu  $v0, $zero, 0x3F0
.L3F4:
/* 03F4 */ beqz   $a3, .L408
/* 03F8 */ nop
/* 03FC */ lw     $a3, GOT_data($gp)
/* 0400 */ b      .L410
/* 0404 */ addiu  $a3, $a3, %lo(data_B4)
.L408:
/* 0408 */ lw     $a3, GOT_data($gp)
/* 040C */ addiu  $a3, $a3, %lo(data_0)
.L410:
/* 0410 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 0414 */ lw     $t6, GOT_data($gp)
/* 0418 */ sw     $t5, 0x10($sp)
/* 041C */ lw     $t7, 0x0($t7)
/* 0420 */ addiu  $t6, $t6, %lo(data_168)
/* 0424 */ sw     $t6, 0x14($sp)
/* 0428 */ sw     $v0, 0x18($sp)
/* 042C */ sw     $zero, 0x1C($sp)
/* 0430 */ lw     $t8, 0x0($t7)
/* 0434 */ addiu  $a0, $sp, 0x350
/* 0438 */ or     $a1, $zero, $zero
/* 043C */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 0440 */ addiu  $a2, $zero, 0x12
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x28($sp)
/* 0450 */ lw     $ra, 0x2C($sp)
/* 0454 */ addiu  $sp, $sp, 0x3B0
/* 0458 */ jr     $ra
/* 045C */ nop

dll_rodata
ro_0:
    .word 0x3E6147AE  # 0.22f
ro_4:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x03E80000
    .word 0x0000FD3D
    .word 0x000002C3
    .word 0x000F0000
    .word 0xFC180000
    .word 0x0000001F
    .word 0x0000FD3D
    .word 0x0000FD3D
    .word 0x002F0000
    .word 0x00000000
    .word 0xFC18003F
    .word 0x000002C3
    .word 0x0000FD3D
    .word 0x004F0000
    .word 0x03E80000
    .word 0x0000005F
    .word 0x000002C3
    .word 0x000002C3
    .word 0x006F0000
    .word 0x00000000
    .word 0x03E8007F
    .word 0x00000000
    .word 0x07D003E8
    .word 0x0000001F
    .word 0xFD3D07D0
    .word 0x02C3000F
    .word 0x001FFC18
    .word 0x07D00000
    .word 0x001F001F
    .word 0xFD3D07D0
    .word 0xFD3D002F
    .word 0x001F0000
    .word 0x07D0FC18
    .word 0x003F001F
    .word 0x02C307D0
    .word 0xFD3D004F
    .word 0x001F03E8
    .word 0x07D00000
    .word 0x005F001F
    .word 0x02C307D0
    .word 0x02C3006F
    .word 0x001F0000
    .word 0x07D003E8
    .word 0x007F001F
data_B4:
    .word 0x00000000
    .word 0x03E80000
    .word 0x0000FD3D
    .word 0x000002C3
    .word 0x000F0000
    .word 0xFC180000
    .word 0x0000001F
    .word 0x0000FD3D
    .word 0x0000FD3D
    .word 0x002F0000
    .word 0x00000000
    .word 0xFC18003F
    .word 0x000002C3
    .word 0x0000FD3D
    .word 0x004F0000
    .word 0x03E80000
    .word 0x0000005F
    .word 0x000002C3
    .word 0x000002C3
    .word 0x006F0000
    .word 0x00000000
    .word 0x03E8007F
    .word 0x00000000
    .word 0xF83003E8
    .word 0x0000001F
    .word 0xFD3DF830
    .word 0x02C3000F
    .word 0x001FFC18
    .word 0xF8300000
    .word 0x001F001F
    .word 0xFD3DF830
    .word 0xFD3D002F
    .word 0x001F0000
    .word 0xF830FC18
    .word 0x003F001F
    .word 0x02C3F830
    .word 0xFD3D004F
    .word 0x001F03E8
    .word 0xF8300000
    .word 0x005F001F
    .word 0x02C3F830
    .word 0x02C3006F
    .word 0x001F0000
    .word 0xF83003E8
    .word 0x007F001F
data_168:
    .word 0x00000001
    .word 0x000A0000
    .word 0x000A0009
    .word 0x00010002
    .word 0x000B0001
    .word 0x000B000A
    .word 0x00020003
    .word 0x000C0002
    .word 0x000C000B
    .word 0x00030004
    .word 0x000D0003
    .word 0x000D000C
    .word 0x00040005
    .word 0x000E0004
    .word 0x000E000D
    .word 0x00050006
    .word 0x000F0005
    .word 0x000F000E
    .word 0x00060007
    .word 0x00100006
    .word 0x0010000F
    .word 0x00070008
    .word 0x00110007
    .word 0x00110010
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080000
data_1DC:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
    .word 0x000E000F
    .word 0x00100011
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110000
data_214:
    .word 0x00000064
data_218:
    .word 0x00640000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
