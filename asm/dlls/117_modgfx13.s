# DLL 117 (id 0x100D): modgfx13 (effect script for modgfx (DLL 14))
# text 0x4A0, rodata 0x20, data 0x120, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx13_ctor
dll_dtor   modgfx13_dtor
dll_export modgfx13_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx13_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx13_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx13_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# faint grey smoke column, 40 high and narrower at the top, over a fire, until modgfxFinish
# export 0
glabel modgfx13_start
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
/* 0040 */ lw     $t6, 0x3B4($sp)
/* 0044 */ addiu  $at, $zero, 0x1
/* 0048 */ mtc1   $zero, $f0
/* 004C */ bne    $t6, $at, .L60
/* 0050 */ addiu  $t8, $zero, 0x7
/* 0054 */ lw     $a2, GOT_data($gp)
/* 0058 */ addiu  $a2, $a2, %lo(data_110)
/* 005C */ sh     $zero, 0x2($a2)
.L60:
/* 0060 */ lw     $t7, 0x3B0($sp)
/* 0064 */ lui    $at, 0x4248
/* 0068 */ mtc1   $at, $f2
/* 006C */ lw     $a1, 0x4C($t7)
/* 0070 */ lui    $at, 0x4348
/* 0074 */ mtc1   $at, $f12
/* 0078 */ lbu    $a3, 0x1A($a1)
/* 007C */ lw     $at, GOT_ro($gp)
/* 0080 */ addiu  $t2, $zero, 0xE
/* 0084 */ addiu  $t9, $zero, 0x8
/* 0088 */ lwc1   $f14, %lo(ro_0)($at)
/* 008C */ lw     $at, GOT_ro($gp)
/* 0090 */ addiu  $t0, $zero, 0x7
/* 0094 */ sh     $t2, 0x94($sp)
/* 0098 */ lwc1   $f16, %lo(ro_4)($at)
/* 009C */ lw     $at, GOT_ro($gp)
/* 00A0 */ lw     $v0, GOT_data($gp)
/* 00A4 */ lw     $v1, GOT_data($gp)
/* 00A8 */ lwc1   $f18, %lo(ro_8)($at)
/* 00AC */ lw     $at, GOT_ro($gp)
/* 00B0 */ lw     $a0, GOT_data($gp)
/* 00B4 */ sh     $t8, 0x64($sp)
/* 00B8 */ lwc1   $f4, %lo(ro_C)($at)
/* 00BC */ lui    $at, 0x3F80
/* 00C0 */ mtc1   $at, $f6
/* 00C4 */ lui    $at, 0x41A0
/* 00C8 */ mtc1   $at, $f8
/* 00CC */ sw     $t9, 0x50($sp)
/* 00D0 */ sh     $t0, 0x7C($sp)
/* 00D4 */ addiu  $t1, $zero, 0x8
/* 00D8 */ addiu  $t3, $zero, 0x4
/* 00DC */ addiu  $t2, $zero, 0x7
/* 00E0 */ sw     $t1, 0x68($sp)
/* 00E4 */ addiu  $t4, $zero, 0x7
/* 00E8 */ addiu  $t5, $zero, 0x2
/* 00EC */ addiu  $t8, $zero, 0x1
/* 00F0 */ addiu  $t9, $zero, 0x12
/* 00F4 */ addiu  $t0, $zero, 0x100
/* 00F8 */ sh     $t2, 0xF4($sp)
/* 00FC */ lui    $at, 0x428C
/* 0100 */ mtc1   $at, $f10
/* 0104 */ sh     $t4, 0xAC($sp)
/* 0108 */ sw     $t5, 0x98($sp)
/* 010C */ addiu  $t7, $zero, 0x2
/* 0110 */ sb     $t8, 0xDE($sp)
/* 0114 */ sh     $t9, 0xDC($sp)
/* 0118 */ sw     $t0, 0xC8($sp)
/* 011C */ addiu  $t1, $zero, 0x1
/* 0120 */ addiu  $t2, $zero, 0x2000
/* 0124 */ sw     $t3, 0x80($sp)
/* 0128 */ addiu  $t6, $zero, 0x7
/* 012C */ sw     $t3, 0xE0($sp)
/* 0130 */ addiu  $t4, $zero, 0x1
/* 0134 */ addiu  $t5, $zero, 0x7
/* 0138 */ lui    $at, 0x4140
/* 013C */ addiu  $t8, $zero, 0x12
/* 0140 */ addiu  $t9, $zero, 0x4000
/* 0144 */ addiu  $t0, $zero, 0x3
/* 0148 */ sw     $t2, 0x128($sp)
/* 014C */ sb     $t3, 0x156($sp)
/* 0150 */ addiu  $v0, $v0, %lo(data_F0)
/* 0154 */ addiu  $v1, $v1, %lo(data_100)
/* 0158 */ addiu  $a0, $a0, %lo(data_D4)
/* 015C */ swc1   $f4, 0xA0($sp)
/* 0160 */ lw     $a2, GOT_data($gp)
/* 0164 */ mtc1   $at, $f4
/* 0168 */ lw     $t2, 0x3B0($sp)
/* 016C */ lw     $t3, 0x3B4($sp)
/* 0170 */ sh     $t6, 0xC4($sp)
/* 0174 */ sw     $t7, 0xB0($sp)
/* 0178 */ sb     $t1, 0xF6($sp)
/* 017C */ sb     $t4, 0x10E($sp)
/* 0180 */ sh     $t5, 0x10C($sp)
/* 0184 */ sb     $t7, 0x126($sp)
/* 0188 */ sh     $t8, 0x124($sp)
/* 018C */ sw     $t9, 0x110($sp)
/* 0190 */ sb     $t0, 0x13E($sp)
/* 0194 */ sh     $t1, 0x13C($sp)
/* 0198 */ addiu  $t6, $zero, 0x4
/* 019C */ addiu  $t4, $zero, 0x7
/* 01A0 */ addiu  $t5, $zero, 0x4
/* 01A4 */ addiu  $t7, $zero, 0x7
/* 01A8 */ addiu  $t8, $zero, 0x4
/* 01AC */ addiu  $t9, $zero, 0x4
/* 01B0 */ addiu  $t0, $zero, 0x12
/* 01B4 */ addiu  $t1, $zero, 0x4000
/* 01B8 */ sb     $zero, 0x66($sp)
/* 01BC */ sw     $v0, 0x60($sp)
/* 01C0 */ sb     $zero, 0x7E($sp)
/* 01C4 */ sw     $v1, 0x78($sp)
/* 01C8 */ sb     $zero, 0x96($sp)
/* 01CC */ sw     $a0, 0x90($sp)
/* 01D0 */ swc1   $f0, 0x84($sp)
/* 01D4 */ swc1   $f0, 0x88($sp)
/* 01D8 */ swc1   $f0, 0x8C($sp)
/* 01DC */ sb     $zero, 0xAE($sp)
/* 01E0 */ sw     $v1, 0xA8($sp)
/* 01E4 */ sb     $zero, 0xC6($sp)
/* 01E8 */ sw     $v0, 0xC0($sp)
/* 01EC */ sw     $a0, 0xD8($sp)
/* 01F0 */ swc1   $f0, 0xCC($sp)
/* 01F4 */ swc1   $f0, 0xD0($sp)
/* 01F8 */ sw     $v0, 0xF0($sp)
/* 01FC */ swc1   $f0, 0xE8($sp)
/* 0200 */ swc1   $f0, 0xEC($sp)
/* 0204 */ sw     $v1, 0x108($sp)
/* 0208 */ sw     $t6, 0xF8($sp)
/* 020C */ swc1   $f0, 0x100($sp)
/* 0210 */ swc1   $f0, 0x104($sp)
/* 0214 */ sw     $a0, 0x120($sp)
/* 0218 */ swc1   $f0, 0x118($sp)
/* 021C */ swc1   $f0, 0x11C($sp)
/* 0220 */ sw     $zero, 0x138($sp)
/* 0224 */ swc1   $f0, 0x12C($sp)
/* 0228 */ swc1   $f0, 0x130($sp)
/* 022C */ swc1   $f0, 0x134($sp)
/* 0230 */ sh     $t4, 0x154($sp)
/* 0234 */ sw     $v0, 0x150($sp)
/* 0238 */ sw     $t5, 0x140($sp)
/* 023C */ swc1   $f0, 0x144($sp)
/* 0240 */ swc1   $f0, 0x148($sp)
/* 0244 */ swc1   $f0, 0x14C($sp)
/* 0248 */ sb     $t6, 0x16E($sp)
/* 024C */ sh     $t7, 0x16C($sp)
/* 0250 */ sw     $v1, 0x168($sp)
/* 0254 */ sw     $t8, 0x158($sp)
/* 0258 */ swc1   $f0, 0x15C($sp)
/* 025C */ swc1   $f0, 0x160($sp)
/* 0260 */ swc1   $f0, 0x164($sp)
/* 0264 */ sb     $t9, 0x186($sp)
/* 0268 */ sh     $t0, 0x184($sp)
/* 026C */ sw     $a0, 0x180($sp)
/* 0270 */ sw     $t1, 0x170($sp)
/* 0274 */ swc1   $f0, 0x178($sp)
/* 0278 */ swc1   $f0, 0x17C($sp)
/* 027C */ sb     $zero, 0x3A8($sp)
/* 0280 */ swc1   $f0, 0x37C($sp)
/* 0284 */ swc1   $f0, 0x380($sp)
/* 0288 */ swc1   $f0, 0x384($sp)
/* 028C */ swc1   $f0, 0x370($sp)
/* 0290 */ swc1   $f0, 0x374($sp)
/* 0294 */ swc1   $f0, 0x378($sp)
/* 0298 */ swc1   $f2, 0x54($sp)
/* 029C */ swc1   $f2, 0x58($sp)
/* 02A0 */ swc1   $f2, 0x5C($sp)
/* 02A4 */ swc1   $f12, 0x6C($sp)
/* 02A8 */ swc1   $f12, 0x70($sp)
/* 02AC */ swc1   $f12, 0x74($sp)
/* 02B0 */ swc1   $f14, 0x9C($sp)
/* 02B4 */ swc1   $f14, 0xA4($sp)
/* 02B8 */ swc1   $f16, 0xB4($sp)
/* 02BC */ swc1   $f16, 0xBC($sp)
/* 02C0 */ swc1   $f18, 0x114($sp)
/* 02C4 */ swc1   $f18, 0x174($sp)
/* 02C8 */ swc1   $f6, 0xB8($sp)
/* 02CC */ swc1   $f8, 0xD4($sp)
/* 02D0 */ swc1   $f10, 0xE4($sp)
/* 02D4 */ addiu  $a2, $a2, %lo(data_110)
/* 02D8 */ swc1   $f4, 0xFC($sp)
/* 02DC */ sw     $t2, 0x354($sp)
/* 02E0 */ beqz   $a3, .L318
/* 02E4 */ sh     $t3, 0x394($sp)
/* 02E8 */ mtc1   $a3, $f6
/* 02EC */ lui    $at, 0x4F80
/* 02F0 */ bgez   $a3, .L304
/* 02F4 */ cvt.s.w $f8, $f6
/* 02F8 */ mtc1   $at, $f10
/* 02FC */ nop
/* 0300 */ add.s  $f8, $f8, $f10
.L304:
/* 0304 */ lw     $at, GOT_ro($gp)
/* 0308 */ lwc1   $f4, %lo(ro_10)($at)
/* 030C */ mul.s  $f6, $f8, $f4
/* 0310 */ b      .L328
/* 0314 */ swc1   $f6, 0x388($sp)
.L318:
/* 0318 */ lui    $at, 0x3F80
/* 031C */ mtc1   $at, $f10
/* 0320 */ nop
/* 0324 */ swc1   $f10, 0x388($sp)
.L328:
/* 0328 */ lw     $t8, GOT_data($gp)
/* 032C */ lw     $t9, GOT_data($gp)
/* 0330 */ lw     $t0, GOT_data($gp)
/* 0334 */ addiu  $a1, $zero, 0x3
/* 0338 */ sll    $a0, $a1, 1
/* 033C */ lh     $t8, %lo(data_110)($t8)
/* 0340 */ lh     $t9, %lo(data_110+2)($t9)
/* 0344 */ lh     $t0, %lo(data_114)($t0)
/* 0348 */ addu   $v1, $a2, $a0
/* 034C */ addiu  $t4, $zero, 0x1
/* 0350 */ addiu  $t5, $zero, 0xE
/* 0354 */ sw     $t4, 0x390($sp)
/* 0358 */ sb     $t5, 0x3A9($sp)
/* 035C */ addiu  $t6, $zero, 0x1E
/* 0360 */ addiu  $t7, $zero, 0xD
/* 0364 */ addiu  $t1, $sp, 0x350
/* 0368 */ sw     $zero, 0x38C($sp)
/* 036C */ sb     $zero, 0x3AA($sp)
/* 0370 */ sb     $t6, 0x3AB($sp)
/* 0374 */ sb     $t7, 0x3AD($sp)
/* 0378 */ addu   $v0, $a0, $t1
/* 037C */ sh     $t8, 0x396($sp)
/* 0380 */ sh     $t9, 0x398($sp)
/* 0384 */ sh     $t0, 0x39A($sp)
/* 0388 */ lh     $t5, 0x6($v1)
/* 038C */ lh     $t4, 0x4($v1)
/* 0390 */ lh     $t2, 0x0($v1)
/* 0394 */ lh     $t3, 0x2($v1)
/* 0398 */ sh     $t5, 0x4C($v0)
/* 039C */ sh     $t4, 0x4A($v0)
/* 03A0 */ sh     $t2, 0x46($v0)
/* 03A4 */ sh     $t3, 0x48($v0)
/* 03A8 */ lw     $v0, 0x3BC($sp)
/* 03AC */ lui    $at, 0x400
/* 03B0 */ ori    $at, $at, 0xC0
/* 03B4 */ or     $t7, $v0, $at
/* 03B8 */ addiu  $t6, $sp, 0x50
/* 03BC */ andi   $t8, $t7, 0x1
/* 03C0 */ sw     $t6, 0x350($sp)
/* 03C4 */ beqz   $t8, .L440
/* 03C8 */ sw     $t7, 0x3A4($sp)
/* 03CC */ lw     $t9, 0x354($sp)
/* 03D0 */ lwc1   $f8, 0x37C($sp)
/* 03D4 */ lw     $t0, 0x3B8($sp)
/* 03D8 */ beql   $t9, $zero, .L414
/* 03DC */ lwc1   $f4, 0x37C($sp)
/* 03E0 */ lwc1   $f4, 0x18($t9)
/* 03E4 */ lwc1   $f10, 0x380($sp)
/* 03E8 */ add.s  $f6, $f8, $f4
/* 03EC */ swc1   $f6, 0x37C($sp)
/* 03F0 */ lwc1   $f8, 0x1C($t9)
/* 03F4 */ lwc1   $f6, 0x384($sp)
/* 03F8 */ add.s  $f4, $f10, $f8
/* 03FC */ swc1   $f4, 0x380($sp)
/* 0400 */ lwc1   $f10, 0x20($t9)
/* 0404 */ add.s  $f8, $f6, $f10
/* 0408 */ b      .L440
/* 040C */ swc1   $f8, 0x384($sp)
/* 0410 */ lwc1   $f4, 0x37C($sp)
.L414:
/* 0414 */ lwc1   $f6, 0xC($t0)
/* 0418 */ lwc1   $f8, 0x380($sp)
/* 041C */ add.s  $f10, $f4, $f6
/* 0420 */ swc1   $f10, 0x37C($sp)
/* 0424 */ lwc1   $f4, 0x10($t0)
/* 0428 */ lwc1   $f10, 0x384($sp)
/* 042C */ add.s  $f6, $f8, $f4
/* 0430 */ swc1   $f6, 0x380($sp)
/* 0434 */ lwc1   $f8, 0x14($t0)
/* 0438 */ add.s  $f4, $f10, $f8
/* 043C */ swc1   $f4, 0x384($sp)
.L440:
/* 0440 */ lw     $t4, GOT_gDLL_modgfx($gp)
/* 0444 */ lw     $t2, GOT_data($gp)
/* 0448 */ addiu  $t1, $zero, 0xC
/* 044C */ lw     $t4, 0x0($t4)
/* 0450 */ addiu  $t3, $zero, 0x40
/* 0454 */ addiu  $t2, $t2, %lo(data_8C)
/* 0458 */ sw     $t2, 0x14($sp)
/* 045C */ sw     $t3, 0x18($sp)
/* 0460 */ sw     $t1, 0x10($sp)
/* 0464 */ sw     $zero, 0x1C($sp)
/* 0468 */ lw     $t5, 0x0($t4)
/* 046C */ lw     $a3, GOT_data($gp)
/* 0470 */ addiu  $a0, $sp, 0x350
/* 0474 */ lw     $t9, 0x8($t5)  # gDLL_modgfx[1]
/* 0478 */ or     $a1, $zero, $zero
/* 047C */ addiu  $a2, $zero, 0xE
/* 0480 */ jalr   $t9
/* 0484 */ addiu  $a3, $a3, %lo(data_0)
/* 0488 */ lw     $gp, 0x28($sp)
/* 048C */ lw     $ra, 0x2C($sp)
/* 0490 */ addiu  $sp, $sp, 0x3B0
/* 0494 */ jr     $ra
/* 0498 */ nop
/* 049C */ nop

dll_rodata
ro_0:
    .word 0x3E666666  # 0.225f
ro_4:
    .word 0x3F0CCCCD  # 0.55f
ro_8:
    .word 0xBF333333  # -0.7f
ro_C:
    .word 0x3F1EB852  # 0.62f
ro_10:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000362
    .word 0x00C801F4
    .word 0x0000000A
    .word 0x03620028
    .word 0xFE0C0000
    .word 0x00150000
    .word 0x0096FC18
    .word 0x0000001F
    .word 0xFC9E005A
    .word 0xFE0C0000
    .word 0x002AFC9E
    .word 0x000A01F4
    .word 0x00000034
    .word 0x00000096
    .word 0x03E80000
    .word 0x003F0000
    .word 0x190003E8
    .word 0x003F0000
    .word 0x0362189C
    .word 0x01F4003F
    .word 0x000A0362
    .word 0x1838FE0C
    .word 0x003F0015
    .word 0x00001932
    .word 0xFC18003F
    .word 0x001FFC9E
    .word 0x1900FE0C
    .word 0x003F002A
    .word 0xFC9E18EC
    .word 0x01F4003F
    .word 0x00340000
    .word 0x192803E8
    .word 0x003F003F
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
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
data_F0:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_100:
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
data_110:
    .word 0x00000104
data_114:
    .word 0x003C0001
    .word 0x01040000
    .word 0x00000000
