# DLL 141 (id 0x1025): modgfx37 (effect script for modgfx (DLL 14))
# text 0x430, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx37_ctor
dll_dtor   modgfx37_dtor
dll_export modgfx37_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx37_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx37_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx37_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# short backward jet of glowing embers behind the object that widens and fades (60 ticks)
# export 0
glabel modgfx37_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B0
/* 0028 */ lui    $at, 0x3F80
/* 002C */ mtc1   $at, $f14
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $a0, 0x3B0($sp)
/* 003C */ sw     $a3, 0x3BC($sp)
/* 0040 */ lw     $t6, 0x3C4($sp)
/* 0044 */ mtc1   $zero, $f0
/* 0048 */ mov.s  $f12, $f14
/* 004C */ beqz   $t6, .L58
/* 0050 */ addiu  $a3, $sp, 0x50
/* 0054 */ lwc1   $f12, 0x0($t6)
.L58:
/* 0058 */ lui    $at, 0x4040
/* 005C */ mtc1   $at, $f16
/* 0060 */ lui    $at, 0x437F
/* 0064 */ mtc1   $at, $f18
/* 0068 */ lw     $at, GOT_ro($gp)
/* 006C */ addiu  $t1, $zero, 0x1
/* 0070 */ sb     $t1, 0x96($sp)
/* 0074 */ lwc1   $f4, %lo(ro_0)($at)
/* 0078 */ lw     $at, GOT_ro($gp)
/* 007C */ addiu  $t2, $zero, 0x7
/* 0080 */ mul.s  $f2, $f4, $f12
/* 0084 */ lwc1   $f6, %lo(ro_4)($at)
/* 0088 */ lui    $at, 0x4000
/* 008C */ mtc1   $at, $f10
/* 0090 */ mul.s  $f8, $f6, $f12
/* 0094 */ mtc1   $at, $f4
/* 0098 */ lui    $at, 0x4080
/* 009C */ mtc1   $at, $f6
/* 00A0 */ lui    $at, 0xC0C0
/* 00A4 */ addiu  $t1, $zero, 0x2
/* 00A8 */ sb     $t1, 0xDE($sp)
/* 00AC */ swc1   $f8, 0x74($sp)
/* 00B0 */ mtc1   $at, $f8
/* 00B4 */ lui    $at, 0x4080
/* 00B8 */ swc1   $f10, 0xCC($sp)
/* 00BC */ mtc1   $at, $f10
/* 00C0 */ sh     $t2, 0x94($sp)
/* 00C4 */ sh     $t2, 0xDC($sp)
/* 00C8 */ addiu  $t1, $zero, 0x7
/* 00CC */ lui    $at, 0xC0C0
/* 00D0 */ sh     $t1, 0x124($sp)
/* 00D4 */ addiu  $t2, $zero, 0x4
/* 00D8 */ swc1   $f4, 0xD0($sp)
/* 00DC */ mtc1   $at, $f4
/* 00E0 */ sw     $t2, 0x110($sp)
/* 00E4 */ subu   $t1, $a3, $a3
/* 00E8 */ addiu  $t2, $t1, 0xF0
/* 00EC */ addiu  $at, $zero, 0x18
/* 00F0 */ div    $zero, $t2, $at
/* 00F4 */ addiu  $t8, $zero, 0x4
/* 00F8 */ sw     $t8, 0x50($sp)
/* 00FC */ addiu  $t6, $zero, 0x7
/* 0100 */ sh     $t6, 0xAC($sp)
/* 0104 */ addiu  $t8, $zero, 0x2
/* 0108 */ addiu  $t5, $zero, 0x2
/* 010C */ sb     $t8, 0xC6($sp)
/* 0110 */ addiu  $t6, $zero, 0x4000
/* 0114 */ addiu  $t4, $zero, 0x2
/* 0118 */ sb     $t5, 0xAE($sp)
/* 011C */ sw     $t6, 0xE0($sp)
/* 0120 */ addiu  $t8, $zero, 0x15
/* 0124 */ lw     $v1, GOT_data($gp)
/* 0128 */ lw     $a0, GOT_data($gp)
/* 012C */ lw     $t3, GOT_data($gp)
/* 0130 */ lw     $t6, 0x3B0($sp)
/* 0134 */ addiu  $t5, $zero, 0x15
/* 0138 */ sh     $t8, 0x10C($sp)
/* 013C */ addiu  $t7, $zero, 0x15
/* 0140 */ sw     $t4, 0x80($sp)
/* 0144 */ sb     $t4, 0xF6($sp)
/* 0148 */ sh     $t5, 0xF4($sp)
/* 014C */ addiu  $t8, $zero, 0x7
/* 0150 */ lw     $v0, GOT_data($gp)
/* 0154 */ sh     $t7, 0x64($sp)
/* 0158 */ addiu  $t9, $zero, 0x15
/* 015C */ addiu  $t0, $zero, 0x2
/* 0160 */ addiu  $t4, $zero, 0x7
/* 0164 */ addiu  $t5, $zero, 0x4
/* 0168 */ sw     $t8, 0x38C($sp)
/* 016C */ lw     $t8, GOT_data($gp)
/* 0170 */ sh     $t9, 0x7C($sp)
/* 0174 */ sw     $t0, 0x68($sp)
/* 0178 */ addiu  $t7, $zero, 0x4
/* 017C */ sh     $t4, 0x13C($sp)
/* 0180 */ sw     $t5, 0x128($sp)
/* 0184 */ addiu  $v1, $v1, %lo(data_174)
/* 0188 */ addiu  $a0, $a0, %lo(data_164)
/* 018C */ addiu  $t3, $t3, %lo(data_184)
/* 0190 */ sw     $t6, 0x354($sp)
/* 0194 */ lw     $t6, GOT_data($gp)
/* 0198 */ lw     $t5, GOT_data($gp)
/* 019C */ lw     $t4, GOT_data($gp)
/* 01A0 */ sw     $t3, 0x90($sp)
/* 01A4 */ sw     $t7, 0x98($sp)
/* 01A8 */ addiu  $t9, $zero, 0x7
/* 01AC */ addiu  $t0, $zero, 0x4
/* 01B0 */ sh     $a1, 0x394($sp)
/* 01B4 */ sw     $a0, 0xA8($sp)
/* 01B8 */ sh     $t9, 0xC4($sp)
/* 01BC */ sw     $t0, 0xB0($sp)
/* 01C0 */ addiu  $t3, $zero, 0x2
/* 01C4 */ addiu  $t7, $zero, 0x3
/* 01C8 */ sw     $a0, 0x120($sp)
/* 01CC */ addiu  $a1, $zero, 0x3
/* 01D0 */ addiu  $v0, $v0, %lo(data_1B0)
/* 01D4 */ sw     $v1, 0xC0($sp)
/* 01D8 */ sw     $v1, 0xD8($sp)
/* 01DC */ sw     $t3, 0xC8($sp)
/* 01E0 */ sb     $t7, 0x10E($sp)
/* 01E4 */ addiu  $t9, $zero, 0x4000
/* 01E8 */ addiu  $t0, $zero, 0x3
/* 01EC */ sw     $v1, 0x138($sp)
/* 01F0 */ sll    $a0, $a1, 1
/* 01F4 */ addiu  $t8, $t8, %lo(data_1F8)
/* 01F8 */ lh     $t6, %lo(data_1FC)($t6)
/* 01FC */ lh     $t5, %lo(data_1F8+2)($t5)
/* 0200 */ lh     $t4, %lo(data_1F8)($t4)
/* 0204 */ sw     $t9, 0xF8($sp)
/* 0208 */ sb     $t0, 0x126($sp)
/* 020C */ addiu  $t3, $zero, 0x3
/* 0210 */ addiu  $t7, $zero, 0x2
/* 0214 */ addu   $v1, $a0, $t8
/* 0218 */ sb     $t3, 0x13E($sp)
/* 021C */ sw     $t7, 0x390($sp)
/* 0220 */ addiu  $t9, $zero, 0xE
/* 0224 */ addiu  $t0, $zero, 0xA
/* 0228 */ sw     $v0, 0x60($sp)
/* 022C */ sw     $v0, 0x78($sp)
/* 0230 */ sw     $v0, 0xF0($sp)
/* 0234 */ sw     $v0, 0x108($sp)
/* 0238 */ sb     $t9, 0x3A9($sp)
/* 023C */ sb     $t0, 0x3AB($sp)
/* 0240 */ mflo   $t3
/* 0244 */ addiu  $t7, $sp, 0x350
/* 0248 */ sb     $zero, 0x66($sp)
/* 024C */ swc1   $f0, 0x54($sp)
/* 0250 */ swc1   $f0, 0x58($sp)
/* 0254 */ swc1   $f0, 0x5C($sp)
/* 0258 */ sb     $zero, 0x7E($sp)
/* 025C */ swc1   $f2, 0x6C($sp)
/* 0260 */ swc1   $f2, 0x70($sp)
/* 0264 */ swc1   $f14, 0x8C($sp)
/* 0268 */ swc1   $f0, 0xA0($sp)
/* 026C */ swc1   $f0, 0xA4($sp)
/* 0270 */ swc1   $f0, 0xB8($sp)
/* 0274 */ swc1   $f0, 0xBC($sp)
/* 0278 */ swc1   $f14, 0xD4($sp)
/* 027C */ swc1   $f0, 0xEC($sp)
/* 0280 */ swc1   $f0, 0x104($sp)
/* 0284 */ swc1   $f0, 0x114($sp)
/* 0288 */ swc1   $f0, 0x118($sp)
/* 028C */ swc1   $f0, 0x11C($sp)
/* 0290 */ swc1   $f0, 0x12C($sp)
/* 0294 */ swc1   $f0, 0x130($sp)
/* 0298 */ swc1   $f0, 0x134($sp)
/* 029C */ sb     $zero, 0x3A8($sp)
/* 02A0 */ swc1   $f0, 0x37C($sp)
/* 02A4 */ swc1   $f0, 0x380($sp)
/* 02A8 */ swc1   $f0, 0x384($sp)
/* 02AC */ swc1   $f0, 0x370($sp)
/* 02B0 */ swc1   $f0, 0x374($sp)
/* 02B4 */ swc1   $f0, 0x378($sp)
/* 02B8 */ swc1   $f14, 0x388($sp)
/* 02BC */ sb     $zero, 0x3AA($sp)
/* 02C0 */ sb     $t3, 0x3AD($sp)
/* 02C4 */ addu   $v0, $a0, $t7
/* 02C8 */ swc1   $f16, 0x84($sp)
/* 02CC */ swc1   $f16, 0x88($sp)
/* 02D0 */ swc1   $f18, 0x9C($sp)
/* 02D4 */ swc1   $f18, 0xB4($sp)
/* 02D8 */ swc1   $f6, 0xE4($sp)
/* 02DC */ swc1   $f8, 0xE8($sp)
/* 02E0 */ swc1   $f10, 0xFC($sp)
/* 02E4 */ swc1   $f4, 0x100($sp)
/* 02E8 */ sh     $t6, 0x39A($sp)
/* 02EC */ sh     $t5, 0x398($sp)
/* 02F0 */ sh     $t4, 0x396($sp)
/* 02F4 */ lh     $t0, 0x2($v1)
/* 02F8 */ lh     $t9, 0x0($v1)
/* 02FC */ lh     $t1, 0x4($v1)
/* 0300 */ lh     $t2, 0x6($v1)
/* 0304 */ sh     $t0, 0x48($v0)
/* 0308 */ sh     $t9, 0x46($v0)
/* 030C */ sh     $t1, 0x4A($v0)
/* 0310 */ sh     $t2, 0x4C($v0)
/* 0314 */ lw     $v0, 0x3BC($sp)
/* 0318 */ lui    $at, 0xC01
/* 031C */ ori    $at, $at, 0x80
/* 0320 */ or     $t3, $v0, $at
/* 0324 */ andi   $t4, $t3, 0x1
/* 0328 */ sw     $a3, 0x350($sp)
/* 032C */ beqz   $t4, .L3A4
/* 0330 */ sw     $t3, 0x3A4($sp)
/* 0334 */ lw     $t5, 0x354($sp)
/* 0338 */ lwc1   $f6, 0x37C($sp)
/* 033C */ lwc1   $f8, 0x37C($sp)
/* 0340 */ beql   $t5, $zero, .L37C
/* 0344 */ lwc1   $f10, 0xC($a2)
/* 0348 */ lwc1   $f8, 0x18($t5)
/* 034C */ lwc1   $f4, 0x380($sp)
/* 0350 */ add.s  $f10, $f6, $f8
/* 0354 */ swc1   $f10, 0x37C($sp)
/* 0358 */ lwc1   $f6, 0x1C($t5)
/* 035C */ lwc1   $f10, 0x384($sp)
/* 0360 */ add.s  $f8, $f4, $f6
/* 0364 */ swc1   $f8, 0x380($sp)
/* 0368 */ lwc1   $f4, 0x20($t5)
/* 036C */ add.s  $f6, $f10, $f4
/* 0370 */ b      .L3A4
/* 0374 */ swc1   $f6, 0x384($sp)
/* 0378 */ lwc1   $f10, 0xC($a2)
.L37C:
/* 037C */ lwc1   $f6, 0x380($sp)
/* 0380 */ add.s  $f4, $f8, $f10
/* 0384 */ swc1   $f4, 0x37C($sp)
/* 0388 */ lwc1   $f8, 0x10($a2)
/* 038C */ lwc1   $f4, 0x384($sp)
/* 0390 */ add.s  $f10, $f6, $f8
/* 0394 */ swc1   $f10, 0x380($sp)
/* 0398 */ lwc1   $f6, 0x14($a2)
/* 039C */ add.s  $f8, $f4, $f6
/* 03A0 */ swc1   $f8, 0x384($sp)
.L3A4:
/* 03A4 */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 03A8 */ lw     $t7, GOT_data($gp)
/* 03AC */ addiu  $t6, $zero, 0x18
/* 03B0 */ lw     $t9, 0x0($t9)
/* 03B4 */ addiu  $t8, $zero, 0x89
/* 03B8 */ addiu  $t7, $t7, %lo(data_D4)
/* 03BC */ sw     $t7, 0x14($sp)
/* 03C0 */ sw     $t8, 0x18($sp)
/* 03C4 */ sw     $t6, 0x10($sp)
/* 03C8 */ sw     $zero, 0x1C($sp)
/* 03CC */ lw     $t0, 0x0($t9)
/* 03D0 */ lw     $a3, GOT_data($gp)
/* 03D4 */ addiu  $a0, $sp, 0x350
/* 03D8 */ lw     $t9, 0x8($t0)  # gDLL_modgfx[1]
/* 03DC */ or     $a1, $zero, $zero
/* 03E0 */ addiu  $a2, $zero, 0x15
/* 03E4 */ jalr   $t9
/* 03E8 */ addiu  $a3, $a3, %lo(data_0)
/* 03EC */ lw     $gp, 0x28($sp)
/* 03F0 */ sll    $a0, $v0, 16
/* 03F4 */ sra    $t1, $a0, 16
/* 03F8 */ lw     $v1, GOT_data($gp)
/* 03FC */ or     $a0, $t1, $zero
/* 0400 */ addiu  $at, $zero, 0x5
/* 0404 */ addiu  $v1, $v1, %lo(data_208)
/* 0408 */ lw     $t2, 0x0($v1)
/* 040C */ or     $v0, $a0, $zero
/* 0410 */ addiu  $t3, $t2, 0x1
/* 0414 */ bne    $t3, $at, .L420
/* 0418 */ sw     $t3, 0x0($v1)
/* 041C */ sw     $zero, 0x0($v1)
.L420:
/* 0420 */ lw     $ra, 0x2C($sp)
/* 0424 */ addiu  $sp, $sp, 0x3B0
/* 0428 */ jr     $ra
/* 042C */ nop

dll_rodata
ro_0:
    .word 0x3E19999A  # 0.15f
ro_4:
    .asciz "?fff"
    .balign 4
    .word 0x00000000

dll_data
data_0:
    .word 0x00000D48
    .word 0x00000000
    .word 0x00000362
    .word 0x0B540000
    .word 0x00080000
    .word 0x0362076C
    .word 0x0000000F
    .word 0x00000000
    .word 0x05780000
    .word 0x001F0000
    .word 0xFC9E076C
    .word 0x0000000F
    .word 0x0000FC9E
    .word 0x0B540000
    .word 0x00080000
    .word 0x00000D48
    .word 0x00000000
    .word 0x00000000
    .word 0x0D4809C4
    .word 0x0000001F
    .word 0x03620B54
    .word 0x09C40008
    .word 0x001F0362
    .word 0x076C09C4
    .word 0x000F001F
    .word 0x00000578
    .word 0x09C4001F
    .word 0x001FFC9E
    .word 0x076C09C4
    .word 0x000F001F
    .word 0xFC9E0B54
    .word 0x09C40008
    .word 0x001F0000
    .word 0x0D4809C4
    .word 0x0000001F
    .word 0x00000D48
    .word 0x17700000
    .word 0x003F0362
    .word 0x0B541770
    .word 0x0008003F
    .word 0x0362076C
    .word 0x1770000F
    .word 0x003F0000
    .word 0x05781770
    .word 0x001F003F
    .word 0xFC9E076C
    .word 0x1770000F
    .word 0x003FFC9E
    .word 0x0B541770
    .word 0x0008003F
    .word 0x00000D48
    .word 0x17700000
    .word 0x003F0000
data_D4:
    .word 0x00000008
    .word 0x00010000
    .word 0x00070008
    .word 0x00010009
    .word 0x00020001
    .word 0x00080009
    .word 0x0002000A
    .word 0x00030002
    .word 0x0009000A
    .word 0x0003000B
    .word 0x00040003
    .word 0x000A000B
    .word 0x0004000C
    .word 0x00050004
    .word 0x000B000C
    .word 0x0005000D
    .word 0x00060005
    .word 0x000C000D
    .word 0x0007000F
    .word 0x00080007
    .word 0x000E000F
    .word 0x00080010
    .word 0x00090008
    .word 0x000F0010
    .word 0x00090011
    .word 0x000A0009
    .word 0x00100011
    .word 0x000A0012
    .word 0x000B000A
    .word 0x00110012
    .word 0x000B0013
    .word 0x000C000B
    .word 0x00120013
    .word 0x000C0014
    .word 0x000D000C
    .word 0x00130014
data_164:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_174:
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
data_184:
    .word 0x000E000F
    .word 0x00100011
    .word 0x00120013
    .word 0x00140000
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x0006000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1B0:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
    .word 0x000E000F
    .word 0x00100011
    .word 0x00120013
    .word 0x00140000
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1F8:
    .word 0x00000000
data_1FC:
    .word 0x000F002D
    .word 0x00000000
    .word 0x00000000
data_208:
    .word 0x00000000
    .word 0x00000000
