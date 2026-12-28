# DLL 181 (id 0x104D): modgfx77 (effect script for modgfx (DLL 14))
# text 0x490, rodata 0x10, data 0xB0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx77_ctor
dll_dtor   modgfx77_dtor
dll_export modgfx77_createDragonBreath  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx77_createDragonBreath
dll_data_relocs
dll_got_end

dll_text

glabel modgfx77_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx77_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# effect that VFPDragBreath plays: 8 points, sound A7E, light 48/49, sound A7F, particles 3A0, fade
# export 0
glabel modgfx77_createDragonBreath
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x3F80
/* 0028 */ mtc1   $at, $f2
/* 002C */ lw     $at, GOT_ro($gp)
/* 0030 */ lw     $v0, GOT_data($gp)
/* 0034 */ addiu  $sp, $sp, -0x3B8
/* 0038 */ lwc1   $f12, %lo(ro_0)($at)
/* 003C */ lw     $at, GOT_ro($gp)
/* 0040 */ mtc1   $zero, $f0
/* 0044 */ sw     $ra, 0x2C($sp)
/* 0048 */ lwc1   $f14, %lo(ro_4)($at)
/* 004C */ lui    $at, 0x4240
/* 0050 */ mtc1   $at, $f16
/* 0054 */ lui    $at, 0x4244
/* 0058 */ mtc1   $at, $f18
/* 005C */ sw     $gp, 0x28($sp)
/* 0060 */ addiu  $t2, $sp, 0x58
/* 0064 */ lui    $v1, 0x1
/* 0068 */ lui    $t0, 0x2000
/* 006C */ lui    $t1, 0x40
/* 0070 */ addiu  $v0, $v0, %lo(data_78)
/* 0074 */ lw     $t9, GOT_data($gp)
/* 0078 */ lw     $t5, GOT_data($gp)
/* 007C */ addiu  $t6, $zero, 0x8
/* 0080 */ addiu  $t7, $zero, 0x4
/* 0084 */ sh     $t6, 0x6C($sp)
/* 0088 */ sw     $t7, 0x58($sp)
/* 008C */ addiu  $t8, $zero, 0x4
/* 0090 */ addiu  $t3, $zero, 0x2
/* 0094 */ addiu  $t4, $zero, 0x4
/* 0098 */ addiu  $t6, $zero, 0x2
/* 009C */ addiu  $t7, $zero, 0x80
/* 00A0 */ addiu  $t9, $t9, %lo(data_68)
/* 00A4 */ addiu  $t5, $t5, %lo(data_70)
/* 00A8 */ sb     $zero, 0x6E($sp)
/* 00AC */ sw     $v0, 0x68($sp)
/* 00B0 */ swc1   $f0, 0x5C($sp)
/* 00B4 */ swc1   $f0, 0x60($sp)
/* 00B8 */ swc1   $f0, 0x64($sp)
/* 00BC */ sb     $zero, 0x86($sp)
/* 00C0 */ sh     $t8, 0x84($sp)
/* 00C4 */ sw     $t9, 0x80($sp)
/* 00C8 */ sw     $t3, 0x70($sp)
/* 00CC */ swc1   $f2, 0x74($sp)
/* 00D0 */ swc1   $f2, 0x78($sp)
/* 00D4 */ swc1   $f12, 0x7C($sp)
/* 00D8 */ sb     $zero, 0x9E($sp)
/* 00DC */ sh     $t4, 0x9C($sp)
/* 00E0 */ sw     $t5, 0x98($sp)
/* 00E4 */ sw     $t6, 0x88($sp)
/* 00E8 */ swc1   $f14, 0x8C($sp)
/* 00EC */ swc1   $f14, 0x90($sp)
/* 00F0 */ swc1   $f12, 0x94($sp)
/* 00F4 */ sb     $zero, 0xB6($sp)
/* 00F8 */ sh     $zero, 0xB4($sp)
/* 00FC */ sw     $zero, 0xB0($sp)
/* 0100 */ sw     $t7, 0xA0($sp)
/* 0104 */ swc1   $f0, 0xA4($sp)
/* 0108 */ swc1   $f0, 0xA8($sp)
/* 010C */ lh     $t8, 0x0($a0)
/* 0110 */ addiu  $t9, $zero, 0xA7E
/* 0114 */ sh     $t9, 0xCC($sp)
/* 0118 */ mtc1   $t8, $f4
/* 011C */ addiu  $t8, $zero, 0x50
/* 0120 */ sh     $t8, 0x114($sp)
/* 0124 */ addiu  $t9, $zero, 0x1
/* 0128 */ lui    $t8, 0x180
/* 012C */ sb     $t9, 0x12E($sp)
/* 0130 */ sw     $t8, 0x148($sp)
/* 0134 */ cvt.s.w $f6, $f4
/* 0138 */ lui    $at, 0x437F
/* 013C */ addiu  $t9, $zero, 0x2
/* 0140 */ addiu  $t8, $zero, 0x2
/* 0144 */ mtc1   $at, $f8
/* 0148 */ sb     $t8, 0x1BE($sp)
/* 014C */ lui    $at, 0x4040
/* 0150 */ sb     $t9, 0x176($sp)
/* 0154 */ sb     $t9, 0x1D6($sp)
/* 0158 */ subu   $t8, $t2, $t2
/* 015C */ mtc1   $at, $f10
/* 0160 */ addiu  $t9, $t8, 0x180
/* 0164 */ lui    $at, 0x4000
/* 0168 */ mtc1   $at, $f4
/* 016C */ swc1   $f6, 0xAC($sp)
/* 0170 */ lui    $at, 0x41C8
/* 0174 */ mtc1   $at, $f6
/* 0178 */ addiu  $at, $zero, 0x18
/* 017C */ div    $zero, $t9, $at
/* 0180 */ addiu  $t4, $zero, 0x1
/* 0184 */ addiu  $t5, $zero, 0x8
/* 0188 */ sb     $t4, 0xFE($sp)
/* 018C */ sh     $t5, 0xFC($sp)
/* 0190 */ addiu  $t6, $zero, 0x4
/* 0194 */ sw     $t6, 0xE8($sp)
/* 0198 */ addiu  $t4, $zero, 0x8
/* 019C */ addiu  $t5, $zero, 0x2
/* 01A0 */ sh     $t4, 0x144($sp)
/* 01A4 */ sw     $t5, 0x130($sp)
/* 01A8 */ addiu  $t6, $zero, 0x1
/* 01AC */ sb     $t6, 0x15E($sp)
/* 01B0 */ addiu  $t4, $zero, 0x2
/* 01B4 */ addiu  $t5, $zero, 0x8
/* 01B8 */ addiu  $t3, $zero, 0xA80
/* 01BC */ sb     $t4, 0x18E($sp)
/* 01C0 */ sh     $t5, 0x18C($sp)
/* 01C4 */ addiu  $t6, $zero, 0x4
/* 01C8 */ sh     $t3, 0xE4($sp)
/* 01CC */ addiu  $t7, $zero, 0x1
/* 01D0 */ sw     $t6, 0x178($sp)
/* 01D4 */ lui    $t4, 0x80
/* 01D8 */ addiu  $t5, $zero, 0x1
/* 01DC */ sb     $t7, 0x116($sp)
/* 01E0 */ addiu  $t3, $zero, 0x1
/* 01E4 */ sw     $t4, 0x1C0($sp)
/* 01E8 */ sw     $t5, 0x398($sp)
/* 01EC */ addiu  $t6, $zero, 0x8
/* 01F0 */ lw     $t5, GOT_data($gp)
/* 01F4 */ lw     $t4, GOT_data($gp)
/* 01F8 */ lw     $t8, GOT_data($gp)
/* 01FC */ sb     $t3, 0x146($sp)
/* 0200 */ addiu  $t7, $zero, 0x3A1
/* 0204 */ sb     $t6, 0x3B1($sp)
/* 0208 */ lw     $t6, GOT_data($gp)
/* 020C */ sh     $t7, 0x15C($sp)
/* 0210 */ addiu  $t3, $zero, 0xA7F
/* 0214 */ sb     $a1, 0x3B0($sp)
/* 0218 */ sh     $a1, 0x39C($sp)
/* 021C */ sh     $t3, 0x174($sp)
/* 0220 */ addiu  $t7, $zero, 0x2
/* 0224 */ sw     $a0, 0x35C($sp)
/* 0228 */ addiu  $a1, $zero, 0x3
/* 022C */ lh     $t5, %lo(data_98+2)($t5)
/* 0230 */ lh     $t4, %lo(data_98)($t4)
/* 0234 */ sw     $v1, 0xB8($sp)
/* 0238 */ sw     $v1, 0xD0($sp)
/* 023C */ sw     $v1, 0x160($sp)
/* 0240 */ sb     $t7, 0x1A6($sp)
/* 0244 */ addiu  $t3, $zero, 0x3A0
/* 0248 */ sll    $a0, $a1, 1
/* 024C */ addiu  $t8, $t8, %lo(data_98)
/* 0250 */ lh     $t6, %lo(data_9C)($t6)
/* 0254 */ sh     $t3, 0x1D4($sp)
/* 0258 */ addiu  $t7, $zero, 0x3C
/* 025C */ addu   $v1, $a0, $t8
/* 0260 */ sb     $t7, 0x3B3($sp)
/* 0264 */ mflo   $t3
/* 0268 */ sw     $v0, 0xF8($sp)
/* 026C */ sw     $v0, 0x140($sp)
/* 0270 */ sw     $v0, 0x188($sp)
/* 0274 */ sb     $t3, 0x3B5($sp)
/* 0278 */ addiu  $t7, $sp, 0x358
/* 027C */ sh     $t5, 0x3A0($sp)
/* 0280 */ sh     $t4, 0x39E($sp)
/* 0284 */ sb     $zero, 0xCE($sp)
/* 0288 */ sw     $zero, 0xC8($sp)
/* 028C */ swc1   $f0, 0xBC($sp)
/* 0290 */ swc1   $f0, 0xC0($sp)
/* 0294 */ swc1   $f0, 0xC4($sp)
/* 0298 */ sb     $zero, 0xE6($sp)
/* 029C */ sw     $zero, 0xE0($sp)
/* 02A0 */ swc1   $f0, 0xD4($sp)
/* 02A4 */ swc1   $f0, 0xD8($sp)
/* 02A8 */ swc1   $f0, 0xDC($sp)
/* 02AC */ swc1   $f0, 0xF0($sp)
/* 02B0 */ swc1   $f0, 0xF4($sp)
/* 02B4 */ sw     $zero, 0x110($sp)
/* 02B8 */ sw     $t0, 0x100($sp)
/* 02BC */ swc1   $f2, 0x104($sp)
/* 02C0 */ swc1   $f16, 0x108($sp)
/* 02C4 */ swc1   $f18, 0x10C($sp)
/* 02C8 */ sh     $zero, 0x12C($sp)
/* 02CC */ sw     $zero, 0x128($sp)
/* 02D0 */ sw     $t1, 0x118($sp)
/* 02D4 */ swc1   $f0, 0x11C($sp)
/* 02D8 */ swc1   $f0, 0x120($sp)
/* 02DC */ swc1   $f2, 0x124($sp)
/* 02E0 */ swc1   $f2, 0x134($sp)
/* 02E4 */ swc1   $f2, 0x138($sp)
/* 02E8 */ sw     $zero, 0x158($sp)
/* 02EC */ swc1   $f2, 0x14C($sp)
/* 02F0 */ swc1   $f0, 0x150($sp)
/* 02F4 */ sw     $zero, 0x170($sp)
/* 02F8 */ swc1   $f0, 0x164($sp)
/* 02FC */ swc1   $f0, 0x168($sp)
/* 0300 */ swc1   $f0, 0x16C($sp)
/* 0304 */ swc1   $f0, 0x17C($sp)
/* 0308 */ swc1   $f0, 0x180($sp)
/* 030C */ swc1   $f0, 0x184($sp)
/* 0310 */ sh     $zero, 0x1A4($sp)
/* 0314 */ sw     $zero, 0x1A0($sp)
/* 0318 */ sw     $t0, 0x190($sp)
/* 031C */ swc1   $f2, 0x194($sp)
/* 0320 */ swc1   $f16, 0x198($sp)
/* 0324 */ swc1   $f18, 0x19C($sp)
/* 0328 */ sh     $zero, 0x1BC($sp)
/* 032C */ sw     $zero, 0x1B8($sp)
/* 0330 */ sw     $t1, 0x1A8($sp)
/* 0334 */ swc1   $f0, 0x1AC($sp)
/* 0338 */ swc1   $f0, 0x1B0($sp)
/* 033C */ sw     $zero, 0x1D0($sp)
/* 0340 */ swc1   $f2, 0x1C4($sp)
/* 0344 */ swc1   $f0, 0x1C8($sp)
/* 0348 */ swc1   $f0, 0x1CC($sp)
/* 034C */ swc1   $f0, 0x384($sp)
/* 0350 */ swc1   $f0, 0x388($sp)
/* 0354 */ swc1   $f0, 0x38C($sp)
/* 0358 */ swc1   $f0, 0x378($sp)
/* 035C */ swc1   $f0, 0x37C($sp)
/* 0360 */ swc1   $f0, 0x380($sp)
/* 0364 */ swc1   $f2, 0x390($sp)
/* 0368 */ sw     $zero, 0x394($sp)
/* 036C */ sb     $zero, 0x3B2($sp)
/* 0370 */ addu   $v0, $a0, $t7
/* 0374 */ swc1   $f8, 0xEC($sp)
/* 0378 */ swc1   $f10, 0x13C($sp)
/* 037C */ swc1   $f4, 0x154($sp)
/* 0380 */ swc1   $f6, 0x1B4($sp)
/* 0384 */ sh     $t6, 0x3A2($sp)
/* 0388 */ lh     $t4, 0x4($v1)
/* 038C */ lh     $t5, 0x6($v1)
/* 0390 */ lh     $t3, 0x2($v1)
/* 0394 */ lh     $t9, 0x0($v1)
/* 0398 */ lui    $at, 0x400
/* 039C */ sh     $t4, 0x4A($v0)
/* 03A0 */ sh     $t5, 0x4C($v0)
/* 03A4 */ sh     $t3, 0x48($v0)
/* 03A8 */ sh     $t9, 0x46($v0)
/* 03AC */ or     $v0, $a3, $at
/* 03B0 */ ori    $t6, $v0, 0x80
/* 03B4 */ andi   $t7, $t6, 0x1
/* 03B8 */ sw     $t2, 0x358($sp)
/* 03BC */ beqz   $t7, .L434
/* 03C0 */ sw     $t6, 0x3AC($sp)
/* 03C4 */ lw     $t8, 0x35C($sp)
/* 03C8 */ lwc1   $f8, 0x384($sp)
/* 03CC */ lwc1   $f10, 0x384($sp)
/* 03D0 */ beql   $t8, $zero, .L40C
/* 03D4 */ lwc1   $f4, 0xC($a2)
/* 03D8 */ lwc1   $f10, 0x18($t8)
/* 03DC */ lwc1   $f6, 0x388($sp)
/* 03E0 */ add.s  $f4, $f8, $f10
/* 03E4 */ swc1   $f4, 0x384($sp)
/* 03E8 */ lwc1   $f8, 0x1C($t8)
/* 03EC */ lwc1   $f4, 0x38C($sp)
/* 03F0 */ add.s  $f10, $f6, $f8
/* 03F4 */ swc1   $f10, 0x388($sp)
/* 03F8 */ lwc1   $f6, 0x20($t8)
/* 03FC */ add.s  $f8, $f4, $f6
/* 0400 */ b      .L434
/* 0404 */ swc1   $f8, 0x38C($sp)
/* 0408 */ lwc1   $f4, 0xC($a2)
.L40C:
/* 040C */ lwc1   $f8, 0x388($sp)
/* 0410 */ add.s  $f6, $f10, $f4
/* 0414 */ swc1   $f6, 0x384($sp)
/* 0418 */ lwc1   $f10, 0x10($a2)
/* 041C */ lwc1   $f6, 0x38C($sp)
/* 0420 */ add.s  $f4, $f8, $f10
/* 0424 */ swc1   $f4, 0x388($sp)
/* 0428 */ lwc1   $f8, 0x14($a2)
/* 042C */ add.s  $f10, $f6, $f8
/* 0430 */ swc1   $f10, 0x38C($sp)
.L434:
/* 0434 */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 0438 */ lw     $t3, GOT_data($gp)
/* 043C */ addiu  $t9, $zero, 0x4
/* 0440 */ lw     $t5, 0x0($t5)
/* 0444 */ addiu  $t4, $zero, 0x8E
/* 0448 */ addiu  $t3, $t3, %lo(data_50)
/* 044C */ sw     $t3, 0x14($sp)
/* 0450 */ sw     $t4, 0x18($sp)
/* 0454 */ sw     $t9, 0x10($sp)
/* 0458 */ sw     $zero, 0x1C($sp)
/* 045C */ lw     $t6, 0x0($t5)
/* 0460 */ lw     $a3, GOT_data($gp)
/* 0464 */ addiu  $a0, $sp, 0x358
/* 0468 */ lw     $t9, 0x8($t6)  # gDLL_modgfx[1]
/* 046C */ or     $a1, $zero, $zero
/* 0470 */ addiu  $a2, $zero, 0x8
/* 0474 */ jalr   $t9
/* 0478 */ addiu  $a3, $a3, %lo(data_0)
/* 047C */ lw     $gp, 0x28($sp)
/* 0480 */ lw     $ra, 0x2C($sp)
/* 0484 */ addiu  $sp, $sp, 0x3B8
/* 0488 */ jr     $ra
/* 048C */ nop

dll_rodata
ro_0:
    .word 0x3FA147AE  # 1.26f
ro_4:
    .word 0x3FF33333  # 1.9f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFC180578
    .word 0x00000000
    .word 0x00000000
    .word 0x01900000
    .word 0x00000000
    .word 0x03E80578
    .word 0x0000000F
    .word 0x00000000
    .word 0x09600000
    .word 0x000F0000
    .word 0xFC180578
    .word 0x0FA00000
    .word 0x001F0000
    .word 0x01900FA0
    .word 0x0000001F
    .word 0x03E80578
    .word 0x0FA0000F
    .word 0x001F0000
    .word 0x09600FA0
    .word 0x000F001F
data_50:
    .word 0x00000002
    .word 0x00060000
    .word 0x00060004
    .word 0x00010003
    .word 0x00070001
    .word 0x00070005
data_68:
    .word 0x00000001
    .word 0x00020003
data_70:
    .word 0x00040005
    .word 0x00060007
data_78:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00000002
    .word 0x00040006
    .word 0x00010003
    .word 0x00050007
data_98:
    .word 0x00000082
data_9C:
    .word 0x001A0000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
