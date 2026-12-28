# DLL 133 (id 0x101D): modgfx29 (effect script for modgfx (DLL 14))
# text 0x4A0, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx29_ctor
dll_dtor   modgfx29_dtor
dll_export modgfx29_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx29_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx29_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx29_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# no mesh: only a light moving over the object's surroundings; 9 variants of colour and time
# export 0
glabel modgfx29_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B8
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a0, 0x3B8($sp)
/* 0034 */ sw     $a2, 0x3C0($sp)
/* 0038 */ sw     $a3, 0x3C4($sp)
/* 003C */ lui    $at, 0x42A2
/* 0040 */ mtc1   $at, $f2
/* 0044 */ lui    $at, 0x42A4
/* 0048 */ mtc1   $at, $f12
/* 004C */ bnez   $a1, .L5C
/* 0050 */ addiu  $v1, $zero, 0x64
/* 0054 */ b      .L1B0
/* 0058 */ addiu  $v1, $zero, 0x8C
.L5C:
/* 005C */ addiu  $at, $zero, 0x1
/* 0060 */ bne    $a1, $at, .L7C
/* 0064 */ lui    $at, 0x42C8
/* 0068 */ mtc1   $at, $f2
/* 006C */ lui    $at, 0x42CA
/* 0070 */ mtc1   $at, $f12
/* 0074 */ b      .L1B0
/* 0078 */ addiu  $v1, $zero, 0x8C
.L7C:
/* 007C */ addiu  $at, $zero, 0x2
/* 0080 */ bne    $a1, $at, .L9C
/* 0084 */ lui    $at, 0x42CC
/* 0088 */ mtc1   $at, $f2
/* 008C */ lui    $at, 0x42CE
/* 0090 */ mtc1   $at, $f12
/* 0094 */ b      .L1B0
/* 0098 */ addiu  $v1, $zero, 0x8C
.L9C:
/* 009C */ addiu  $at, $zero, 0x3
/* 00A0 */ bne    $a1, $at, .LBC
/* 00A4 */ lui    $at, 0x42D0
/* 00A8 */ mtc1   $at, $f2
/* 00AC */ lui    $at, 0x42D2
/* 00B0 */ mtc1   $at, $f12
/* 00B4 */ b      .L1B0
/* 00B8 */ addiu  $v1, $zero, 0x8C
.LBC:
/* 00BC */ addiu  $at, $zero, 0x4
/* 00C0 */ bne    $a1, $at, .LDC
/* 00C4 */ lui    $at, 0x42D4
/* 00C8 */ mtc1   $at, $f2
/* 00CC */ lui    $at, 0x42D6
/* 00D0 */ mtc1   $at, $f12
/* 00D4 */ b      .L1B0
/* 00D8 */ addiu  $v1, $zero, 0x154
.LDC:
/* 00DC */ addiu  $at, $zero, 0x5
/* 00E0 */ bne    $a1, $at, .L10C
/* 00E4 */ addiu  $t6, $zero, 0x320
/* 00E8 */ lw     $a2, GOT_data($gp)
/* 00EC */ lui    $at, 0x42DE
/* 00F0 */ mtc1   $at, $f2
/* 00F4 */ lui    $at, 0x42E0
/* 00F8 */ mtc1   $at, $f12
/* 00FC */ addiu  $a2, $a2, %lo(data_0)
/* 0100 */ addiu  $v1, $zero, 0x280
/* 0104 */ b      .L1B0
/* 0108 */ sh     $t6, 0x4($a2)
.L10C:
/* 010C */ addiu  $at, $zero, 0x6
/* 0110 */ bnel   $a1, $at, .L140
/* 0114 */ addiu  $at, $zero, 0x7
/* 0118 */ lw     $a2, GOT_data($gp)
/* 011C */ lui    $at, 0x42FA
/* 0120 */ mtc1   $at, $f2
/* 0124 */ lui    $at, 0x42FC
/* 0128 */ addiu  $v0, $zero, 0x14
/* 012C */ mtc1   $at, $f12
/* 0130 */ addiu  $a2, $a2, %lo(data_0)
/* 0134 */ b      .L1B0
/* 0138 */ sh     $v0, 0x4($a2)
/* 013C */ addiu  $at, $zero, 0x7
.L140:
/* 0140 */ bnel   $a1, $at, .L17C
/* 0144 */ addiu  $at, $zero, 0x8
/* 0148 */ lw     $a2, GOT_data($gp)
/* 014C */ lui    $at, 0x4305
/* 0150 */ mtc1   $at, $f2
/* 0154 */ addiu  $v0, $zero, 0x14
/* 0158 */ lui    $at, 0x4306
/* 015C */ addiu  $a2, $a2, %lo(data_0)
/* 0160 */ mtc1   $at, $f12
/* 0164 */ addiu  $v1, $zero, 0xC8
/* 0168 */ sh     $v0, 0x2($a2)
/* 016C */ sh     $v0, 0x4($a2)
/* 0170 */ b      .L1B0
/* 0174 */ sh     $v0, 0x6($a2)
/* 0178 */ addiu  $at, $zero, 0x8
.L17C:
/* 017C */ bne    $a1, $at, .L1B0
/* 0180 */ nop
/* 0184 */ lw     $a2, GOT_data($gp)
/* 0188 */ lui    $at, 0x431D
/* 018C */ addiu  $v0, $zero, 0x14
/* 0190 */ mtc1   $at, $f2
/* 0194 */ addiu  $a2, $a2, %lo(data_0)
/* 0198 */ lui    $at, 0x431E
/* 019C */ mtc1   $at, $f12
/* 01A0 */ addiu  $v1, $zero, 0x41
/* 01A4 */ sh     $v0, 0x2($a2)
/* 01A8 */ sh     $v0, 0x4($a2)
/* 01AC */ sh     $v0, 0x6($a2)
.L1B0:
/* 01B0 */ lw     $at, GOT_ro($gp)
/* 01B4 */ lw     $a2, GOT_data($gp)
/* 01B8 */ lui    $a0, 0x2000
/* 01BC */ lwc1   $f16, %lo(ro_0)($at)
/* 01C0 */ sb     $zero, 0x6E($sp)
/* 01C4 */ sh     $v1, 0x6C($sp)
/* 01C8 */ sw     $zero, 0x68($sp)
/* 01CC */ sw     $a0, 0x58($sp)
/* 01D0 */ swc1   $f2, 0x60($sp)
/* 01D4 */ swc1   $f12, 0x64($sp)
/* 01D8 */ addiu  $v0, $sp, 0x70
/* 01DC */ addiu  $a2, $a2, %lo(data_0)
/* 01E0 */ bnez   $a1, .L260
/* 01E4 */ swc1   $f16, 0x5C($sp)
/* 01E8 */ mtc1   $zero, $f0
/* 01EC */ lui    $at, 0x4348
/* 01F0 */ mtc1   $at, $f14
/* 01F4 */ lui    $v1, 0x8
/* 01F8 */ or     $v0, $sp, $zero
/* 01FC */ sb     $zero, 0x86($sp)
/* 0200 */ sh     $zero, 0x84($sp)
/* 0204 */ sw     $zero, 0x80($sp)
/* 0208 */ sw     $v1, 0x70($sp)
/* 020C */ swc1   $f0, 0x74($sp)
/* 0210 */ swc1   $f0, 0x7C($sp)
/* 0214 */ swc1   $f14, 0x78($sp)
/* 0218 */ addiu  $t7, $zero, 0x1
/* 021C */ addiu  $t8, $zero, 0x3
/* 0220 */ sb     $t7, 0x9E($v0)
/* 0224 */ sh     $zero, 0x9C($v0)
/* 0228 */ sw     $zero, 0x98($v0)
/* 022C */ sw     $v1, 0x88($v0)
/* 0230 */ sb     $t8, 0xB6($v0)
/* 0234 */ sh     $zero, 0xB4($v0)
/* 0238 */ sw     $zero, 0xB0($v0)
/* 023C */ sw     $v1, 0xA0($v0)
/* 0240 */ addiu  $v0, $v0, 0xB8
/* 0244 */ swc1   $f0, -0x2C($v0)
/* 0248 */ swc1   $f0, -0x28($v0)
/* 024C */ swc1   $f0, -0x24($v0)
/* 0250 */ swc1   $f0, -0x14($v0)
/* 0254 */ swc1   $f0, -0xC($v0)
/* 0258 */ b      .L2D4
/* 025C */ swc1   $f14, -0x10($v0)
.L260:
/* 0260 */ addiu  $at, $zero, 0x6
/* 0264 */ bne    $a1, $at, .L29C
/* 0268 */ addiu  $t9, $zero, 0x3
/* 026C */ mtc1   $zero, $f0
/* 0270 */ addiu  $t0, $zero, 0x1
/* 0274 */ addiu  $t1, $zero, 0x2000
/* 0278 */ sb     $t9, 0x86($sp)
/* 027C */ sh     $t0, 0x84($sp)
/* 0280 */ sw     $zero, 0x80($sp)
/* 0284 */ sw     $t1, 0x70($sp)
/* 0288 */ addiu  $v0, $sp, 0x88
/* 028C */ swc1   $f0, 0x74($sp)
/* 0290 */ swc1   $f0, 0x78($sp)
/* 0294 */ b      .L2D4
/* 0298 */ swc1   $f0, 0x7C($sp)
.L29C:
/* 029C */ addiu  $at, $zero, 0x8
/* 02A0 */ bne    $a1, $at, .L2D4
/* 02A4 */ addiu  $t2, $zero, 0x3
/* 02A8 */ mtc1   $zero, $f0
/* 02AC */ addiu  $t3, $zero, 0x1
/* 02B0 */ addiu  $t4, $zero, 0x2000
/* 02B4 */ sb     $t2, 0x86($sp)
/* 02B8 */ sh     $t3, 0x84($sp)
/* 02BC */ sw     $zero, 0x80($sp)
/* 02C0 */ sw     $t4, 0x70($sp)
/* 02C4 */ addiu  $v0, $sp, 0x88
/* 02C8 */ swc1   $f0, 0x74($sp)
/* 02CC */ swc1   $f0, 0x78($sp)
/* 02D0 */ swc1   $f0, 0x7C($sp)
.L2D4:
/* 02D4 */ lui    $at, 0x3F80
/* 02D8 */ mtc1   $at, $f4
/* 02DC */ addiu  $a3, $sp, 0x58
/* 02E0 */ addiu  $v0, $v0, 0x18
/* 02E4 */ subu   $t7, $v0, $a3
/* 02E8 */ addiu  $at, $zero, 0x18
/* 02EC */ div    $zero, $t7, $at
/* 02F0 */ addiu  $t5, $zero, 0x4
/* 02F4 */ sw     $a0, -0x18($v0)
/* 02F8 */ sb     $t5, -0x2($v0)
/* 02FC */ sh     $zero, -0x4($v0)
/* 0300 */ sw     $zero, -0x8($v0)
/* 0304 */ swc1   $f16, -0x14($v0)
/* 0308 */ swc1   $f2, -0x10($v0)
/* 030C */ swc1   $f12, -0xC($v0)
/* 0310 */ mtc1   $zero, $f0
/* 0314 */ lw     $t9, GOT_data($gp)
/* 0318 */ lw     $t0, GOT_data($gp)
/* 031C */ lw     $t1, GOT_data($gp)
/* 0320 */ sh     $a1, 0x39C($sp)
/* 0324 */ addiu  $a1, $zero, 0x3
/* 0328 */ lw     $t6, 0x3B8($sp)
/* 032C */ sll    $a0, $a1, 1
/* 0330 */ lh     $t9, %lo(data_0)($t9)
/* 0334 */ lh     $t0, %lo(data_0+2)($t0)
/* 0338 */ lh     $t1, %lo(data_4)($t1)
/* 033C */ addu   $v1, $a2, $a0
/* 0340 */ mflo   $t8
/* 0344 */ addiu  $t2, $sp, 0x358
/* 0348 */ sw     $t6, 0x35C($sp)
/* 034C */ sb     $zero, 0x3B0($sp)
/* 0350 */ sw     $zero, 0x398($sp)
/* 0354 */ sw     $zero, 0x394($sp)
/* 0358 */ sb     $zero, 0x3B1($sp)
/* 035C */ sb     $zero, 0x3B2($sp)
/* 0360 */ sb     $zero, 0x3B3($sp)
/* 0364 */ sb     $t8, 0x3B5($sp)
/* 0368 */ addu   $v0, $a0, $t2
/* 036C */ swc1   $f4, 0x390($sp)
/* 0370 */ swc1   $f0, 0x384($sp)
/* 0374 */ swc1   $f0, 0x388($sp)
/* 0378 */ swc1   $f0, 0x38C($sp)
/* 037C */ swc1   $f0, 0x378($sp)
/* 0380 */ swc1   $f0, 0x37C($sp)
/* 0384 */ swc1   $f0, 0x380($sp)
/* 0388 */ sh     $t9, 0x39E($sp)
/* 038C */ sh     $t0, 0x3A0($sp)
/* 0390 */ sh     $t1, 0x3A2($sp)
/* 0394 */ lh     $t6, 0x6($v1)
/* 0398 */ lh     $t3, 0x0($v1)
/* 039C */ lh     $t4, 0x2($v1)
/* 03A0 */ lh     $t5, 0x4($v1)
/* 03A4 */ sh     $t6, 0x4C($v0)
/* 03A8 */ sh     $t3, 0x46($v0)
/* 03AC */ sh     $t4, 0x48($v0)
/* 03B0 */ sh     $t5, 0x4A($v0)
/* 03B4 */ lw     $v0, 0x3C4($sp)
/* 03B8 */ lui    $at, 0x1
/* 03BC */ ori    $at, $at, 0x800
/* 03C0 */ or     $t7, $v0, $at
/* 03C4 */ andi   $t8, $t7, 0x1
/* 03C8 */ sw     $a3, 0x358($sp)
/* 03CC */ beqz   $t8, .L448
/* 03D0 */ sw     $t7, 0x3AC($sp)
/* 03D4 */ lw     $t9, 0x35C($sp)
/* 03D8 */ lwc1   $f6, 0x384($sp)
/* 03DC */ lw     $t0, 0x3C0($sp)
/* 03E0 */ beql   $t9, $zero, .L41C
/* 03E4 */ lwc1   $f4, 0x384($sp)
/* 03E8 */ lwc1   $f8, 0x18($t9)
/* 03EC */ lwc1   $f18, 0x388($sp)
/* 03F0 */ add.s  $f10, $f6, $f8
/* 03F4 */ lwc1   $f8, 0x38C($sp)
/* 03F8 */ swc1   $f10, 0x384($sp)
/* 03FC */ lwc1   $f4, 0x1C($t9)
/* 0400 */ add.s  $f6, $f18, $f4
/* 0404 */ swc1   $f6, 0x388($sp)
/* 0408 */ lwc1   $f10, 0x20($t9)
/* 040C */ add.s  $f18, $f8, $f10
/* 0410 */ b      .L448
/* 0414 */ swc1   $f18, 0x38C($sp)
/* 0418 */ lwc1   $f4, 0x384($sp)
.L41C:
/* 041C */ lwc1   $f6, 0xC($t0)
/* 0420 */ lwc1   $f10, 0x388($sp)
/* 0424 */ add.s  $f8, $f4, $f6
/* 0428 */ lwc1   $f6, 0x38C($sp)
/* 042C */ swc1   $f8, 0x384($sp)
/* 0430 */ lwc1   $f18, 0x10($t0)
/* 0434 */ add.s  $f4, $f10, $f18
/* 0438 */ swc1   $f4, 0x388($sp)
/* 043C */ lwc1   $f8, 0x14($t0)
/* 0440 */ add.s  $f10, $f6, $f8
/* 0444 */ swc1   $f10, 0x38C($sp)
.L448:
/* 0448 */ lw     $t1, GOT_gDLL_modgfx($gp)
/* 044C */ sw     $zero, 0x10($sp)
/* 0450 */ sw     $zero, 0x14($sp)
/* 0454 */ lw     $t1, 0x0($t1)
/* 0458 */ sw     $zero, 0x18($sp)
/* 045C */ sw     $zero, 0x1C($sp)
/* 0460 */ lw     $t2, 0x0($t1)
/* 0464 */ addiu  $a0, $sp, 0x358
/* 0468 */ or     $a1, $zero, $zero
/* 046C */ lw     $t9, 0x8($t2)  # gDLL_modgfx[1]
/* 0470 */ or     $a2, $zero, $zero
/* 0474 */ or     $a3, $zero, $zero
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lw     $gp, 0x28($sp)
/* 0484 */ lw     $ra, 0x2C($sp)
/* 0488 */ addiu  $sp, $sp, 0x3B8
/* 048C */ jr     $ra
/* 0490 */ nop
/* 0494 */ nop
/* 0498 */ nop
/* 049C */ nop

dll_rodata
ro_0:
    .word 0x4479C000  # 999f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x0000009B
data_4:
    .word 0x00C8009B
    .word 0x00000000
    .word 0x00000000
