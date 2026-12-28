# DLL 52 (id 0x34): partfx_1900 (particle effects 1900-1949)
# text 0x580, rodata 0x30, data 0x20, bss 0x0
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   partfx_1900_ctor
dll_dtor   partfx_1900_dtor
dll_export partfx_1900_emptyExport0  # 0
dll_export partfx_1900_start  # 1
dll_export partfx_1900_update  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import sinCosF_A, 0x18
got_import mathRnd, 0x1C
got_import gDLL_expgfx, 0x20
dll_gp_relocs
    .word partfx_1900_update
    .word partfx_1900_start
dll_data_relocs
dll_got_end

dll_text

glabel partfx_1900_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel partfx_1900_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0: empty
# export 0
glabel partfx_1900_emptyExport0
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2, every frame: advances two rising 0-1 values and two sines; no effect here reads them
# export 2
glabel partfx_1900_update
/* 0020 */ lui    $gp, 0x0
/* 0024 */ ori    $gp, $gp, 0x0
/* 0028 */ nop
/* 002C */ lw     $v0, GOT_data($gp)
/* 0030 */ addiu  $sp, $sp, -0x20
/* 0034 */ lui    $at, 0x3F80
/* 0038 */ mtc1   $at, $f2
/* 003C */ sw     $ra, 0x1C($sp)
/* 0040 */ sw     $gp, 0x18($sp)
/* 0044 */ sw     $a0, 0x20($sp)
/* 0048 */ addiu  $v0, $v0, %lo(data_8)
/* 004C */ lw     $at, GOT_D_8008C958($gp)
/* 0050 */ lwc1   $f8, 0x0($v0)
/* 0054 */ lwc1   $f4, 0x0($at)
/* 0058 */ lw     $at, GOT_ro($gp)
/* 005C */ lwc1   $f6, %lo(ro_0)($at)
/* 0060 */ mul.s  $f0, $f4, $f6
/* 0064 */ add.s  $f10, $f8, $f0
/* 0068 */ swc1   $f10, 0x0($v0)
/* 006C */ lwc1   $f16, 0x0($v0)
/* 0070 */ c.lt.s $f2, $f16
/* 0074 */ nop
/* 0078 */ bc1f   .L8C
/* 007C */ nop
/* 0080 */ lw     $at, GOT_ro($gp)
/* 0084 */ lwc1   $f18, %lo(ro_4)($at)
/* 0088 */ swc1   $f18, 0x0($v0)
.L8C:
/* 008C */ lw     $v0, GOT_data($gp)
/* 0090 */ addiu  $v0, $v0, %lo(data_C)
/* 0094 */ lwc1   $f4, 0x0($v0)
/* 0098 */ add.s  $f6, $f4, $f0
/* 009C */ swc1   $f6, 0x0($v0)
/* 00A0 */ lwc1   $f8, 0x0($v0)
/* 00A4 */ c.lt.s $f2, $f8
/* 00A8 */ nop
/* 00AC */ bc1f   .LC0
/* 00B0 */ nop
/* 00B4 */ lw     $at, GOT_ro($gp)
/* 00B8 */ lwc1   $f10, %lo(ro_8)($at)
/* 00BC */ swc1   $f10, 0x0($v0)
.LC0:
/* 00C0 */ lw     $t7, GOT_D_8008C950($gp)
/* 00C4 */ lw     $v1, GOT_data($gp)
/* 00C8 */ ori    $at, $zero, 0x8000
/* 00CC */ lbu    $t7, 0x0($t7)
/* 00D0 */ addiu  $v1, $v1, %lo(data_10)
/* 00D4 */ lw     $t6, 0x0($v1)
/* 00D8 */ sll    $t8, $t7, 2
/* 00DC */ subu   $t8, $t8, $t7
/* 00E0 */ sll    $t8, $t8, 3
/* 00E4 */ addu   $t8, $t8, $t7
/* 00E8 */ sll    $t8, $t8, 2
/* 00EC */ addu   $v0, $t6, $t8
/* 00F0 */ slt    $at, $v0, $at
/* 00F4 */ bnez   $at, .L104
/* 00F8 */ sw     $v0, 0x0($v1)
/* 00FC */ sw     $zero, 0x0($v1)
/* 0100 */ or     $v0, $zero, $zero
.L104:
/* 0104 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0108 */ sll    $a0, $v0, 16
/* 010C */ sra    $t0, $a0, 16
/* 0110 */ jalr   $t9
/* 0114 */ or     $a0, $t0, $zero
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ lw     $t2, GOT_D_8008C950($gp)
/* 0120 */ lw     $v1, GOT_data($gp)
/* 0124 */ lw     $at, GOT_data($gp)
/* 0128 */ lbu    $t2, 0x0($t2)
/* 012C */ addiu  $v1, $v1, %lo(data_14)
/* 0130 */ swc1   $f0, %lo(data_1C)($at)
/* 0134 */ sll    $t3, $t2, 2
/* 0138 */ subu   $t3, $t3, $t2
/* 013C */ lw     $t1, 0x0($v1)
/* 0140 */ sll    $t3, $t3, 3
/* 0144 */ addu   $t3, $t3, $t2
/* 0148 */ sll    $t3, $t3, 1
/* 014C */ ori    $at, $zero, 0x8000
/* 0150 */ addu   $v0, $t1, $t3
/* 0154 */ slt    $at, $v0, $at
/* 0158 */ bnez   $at, .L168
/* 015C */ sw     $v0, 0x0($v1)
/* 0160 */ sw     $zero, 0x0($v1)
/* 0164 */ or     $v0, $zero, $zero
.L168:
/* 0168 */ lw     $t9, GOT_sinCosF_A($gp)
/* 016C */ sll    $a0, $v0, 16
/* 0170 */ sra    $t5, $a0, 16
/* 0174 */ jalr   $t9
/* 0178 */ or     $a0, $t5, $zero
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ lw     $ra, 0x1C($sp)
/* 0184 */ lw     $at, GOT_data($gp)
/* 0188 */ swc1   $f0, %lo(data_18)($at)
/* 018C */ jr     $ra
/* 0190 */ addiu  $sp, $sp, 0x20

# export 1: fills the settings of effects 1900 only for expgfxAdd; else -1
# export 1
glabel partfx_1900_start
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ lw     $v0, GOT_data($gp)
/* 01A4 */ addiu  $sp, $sp, -0x98
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f0
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $a3, 0xA4($sp)
/* 01BC */ addiu  $v0, $v0, %lo(data_0)
/* 01C0 */ lw     $at, GOT_ro($gp)
/* 01C4 */ lwc1   $f4, 0x0($v0)
/* 01C8 */ lwc1   $f6, %lo(ro_C)($at)
/* 01CC */ add.s  $f8, $f4, $f6
/* 01D0 */ swc1   $f8, 0x0($v0)
/* 01D4 */ lwc1   $f10, 0x0($v0)
/* 01D8 */ c.lt.s $f0, $f10
/* 01DC */ nop
/* 01E0 */ bc1f   .L1F4
/* 01E4 */ nop
/* 01E8 */ lw     $at, GOT_ro($gp)
/* 01EC */ lwc1   $f16, %lo(ro_10)($at)
/* 01F0 */ swc1   $f16, 0x0($v0)
.L1F4:
/* 01F4 */ lw     $v0, GOT_data($gp)
/* 01F8 */ lw     $at, GOT_ro($gp)
/* 01FC */ addiu  $v0, $v0, %lo(data_4)
/* 0200 */ lwc1   $f18, 0x0($v0)
/* 0204 */ lwc1   $f4, %lo(ro_14)($at)
/* 0208 */ add.s  $f6, $f18, $f4
/* 020C */ swc1   $f6, 0x0($v0)
/* 0210 */ lwc1   $f8, 0x0($v0)
/* 0214 */ c.lt.s $f0, $f8
/* 0218 */ nop
/* 021C */ bc1f   .L230
/* 0220 */ nop
/* 0224 */ lw     $at, GOT_ro($gp)
/* 0228 */ lwc1   $f10, %lo(ro_18)($at)
/* 022C */ swc1   $f10, 0x0($v0)
.L230:
/* 0230 */ bnez   $a0, .L240
/* 0234 */ lw     $v0, 0xA4($sp)
/* 0238 */ b      .L56C
/* 023C */ addiu  $v0, $zero, -0x1
.L240:
/* 0240 */ lui    $at, 0x20
/* 0244 */ and    $t6, $v0, $at
/* 0248 */ beqz   $t6, .L2A0
/* 024C */ or     $v0, $t6, $zero
/* 0250 */ bnel   $a2, $zero, .L264
/* 0254 */ lwc1   $f16, 0xC($a2)
/* 0258 */ b      .L56C
/* 025C */ addiu  $v0, $zero, -0x1
/* 0260 */ lwc1   $f16, 0xC($a2)
.L264:
/* 0264 */ lb     $t0, 0xAB($sp)
/* 0268 */ swc1   $f16, 0x4C($sp)
/* 026C */ lwc1   $f18, 0x10($a2)
/* 0270 */ swc1   $f18, 0x50($sp)
/* 0274 */ lwc1   $f4, 0x14($a2)
/* 0278 */ swc1   $f4, 0x54($sp)
/* 027C */ lwc1   $f6, 0x8($a2)
/* 0280 */ swc1   $f6, 0x48($sp)
/* 0284 */ lh     $t7, 0x4($a2)
/* 0288 */ sh     $t7, 0x44($sp)
/* 028C */ lh     $t8, 0x2($a2)
/* 0290 */ sh     $t8, 0x42($sp)
/* 0294 */ lh     $t9, 0x0($a2)
/* 0298 */ sb     $t0, 0x96($sp)
/* 029C */ sh     $t9, 0x40($sp)
.L2A0:
/* 02A0 */ mtc1   $zero, $f0
/* 02A4 */ addiu  $t1, $zero, -0x1
/* 02A8 */ addiu  $t2, $zero, 0xFF
/* 02AC */ ori    $t3, $zero, 0xFFFF
/* 02B0 */ ori    $t4, $zero, 0xFFFF
/* 02B4 */ ori    $t5, $zero, 0xFFFF
/* 02B8 */ ori    $t6, $zero, 0xFFFF
/* 02BC */ ori    $t7, $zero, 0xFFFF
/* 02C0 */ ori    $t8, $zero, 0xFFFF
/* 02C4 */ addiu  $at, $zero, 0x76C
/* 02C8 */ sw     $zero, 0x7C($sp)
/* 02CC */ sb     $a1, 0x92($sp)
/* 02D0 */ sw     $a0, 0x34($sp)
/* 02D4 */ sw     $zero, 0x3C($sp)
/* 02D8 */ sw     $t1, 0x38($sp)
/* 02DC */ sb     $t2, 0x94($sp)
/* 02E0 */ sb     $zero, 0x95($sp)
/* 02E4 */ sh     $zero, 0x76($sp)
/* 02E8 */ sh     $t3, 0x8C($sp)
/* 02EC */ sh     $t4, 0x8E($sp)
/* 02F0 */ sh     $t5, 0x90($sp)
/* 02F4 */ sw     $t6, 0x80($sp)
/* 02F8 */ sw     $t7, 0x84($sp)
/* 02FC */ sw     $t8, 0x88($sp)
/* 0300 */ sh     $zero, 0x74($sp)
/* 0304 */ sw     $zero, 0x78($sp)
/* 0308 */ swc1   $f0, 0x64($sp)
/* 030C */ swc1   $f0, 0x68($sp)
/* 0310 */ swc1   $f0, 0x6C($sp)
/* 0314 */ swc1   $f0, 0x58($sp)
/* 0318 */ swc1   $f0, 0x5C($sp)
/* 031C */ swc1   $f0, 0x60($sp)
/* 0320 */ bne    $a1, $at, .L4A4
/* 0324 */ swc1   $f0, 0x70($sp)
/* 0328 */ lw     $t9, GOT_mathRnd($gp)
/* 032C */ addiu  $a0, $zero, 0x1E
/* 0330 */ addiu  $a1, $zero, 0x64
/* 0334 */ sw     $v0, 0x24($sp)
/* 0338 */ jalr   $t9
/* 033C */ sw     $a2, 0xA0($sp)
/* 0340 */ lw     $gp, 0x18($sp)
/* 0344 */ mtc1   $v0, $f8
/* 0348 */ lw     $a2, 0xA0($sp)
/* 034C */ lw     $at, GOT_ro($gp)
/* 0350 */ cvt.s.w $f10, $f8
/* 0354 */ mtc1   $zero, $f4
/* 0358 */ lwc1   $f16, %lo(ro_1C)($at)
/* 035C */ mul.s  $f18, $f10, $f16
/* 0360 */ swc1   $f18, 0x58($sp)
/* 0364 */ lwc1   $f6, 0xC($a2)
/* 0368 */ c.lt.s $f4, $f6
/* 036C */ nop
/* 0370 */ bc1f   .L380
/* 0374 */ nop
/* 0378 */ neg.s  $f8, $f18
/* 037C */ swc1   $f8, 0x58($sp)
.L380:
/* 0380 */ lw     $t9, GOT_mathRnd($gp)
/* 0384 */ or     $a0, $zero, $zero
/* 0388 */ addiu  $a1, $zero, 0x64
/* 038C */ jalr   $t9
/* 0390 */ sw     $a2, 0xA0($sp)
/* 0394 */ lw     $gp, 0x18($sp)
/* 0398 */ mtc1   $v0, $f10
/* 039C */ lw     $v1, 0xAC($sp)
/* 03A0 */ lw     $at, GOT_ro($gp)
/* 03A4 */ cvt.s.w $f16, $f10
/* 03A8 */ lw     $t9, GOT_mathRnd($gp)
/* 03AC */ lwc1   $f4, %lo(ro_20)($at)
/* 03B0 */ lw     $at, GOT_ro($gp)
/* 03B4 */ mul.s  $f6, $f16, $f4
/* 03B8 */ lwc1   $f18, %lo(ro_24)($at)
/* 03BC */ add.s  $f8, $f6, $f18
/* 03C0 */ swc1   $f8, 0x5C($sp)
/* 03C4 */ lwc1   $f4, 0x4($v1)
/* 03C8 */ lwc1   $f10, 0x0($v1)
/* 03CC */ trunc.w.s $f6, $f4
/* 03D0 */ trunc.w.s $f16, $f10
/* 03D4 */ mfc1   $a1, $f6
/* 03D8 */ mfc1   $a0, $f16
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ lw     $gp, 0x18($sp)
/* 03E8 */ mtc1   $v0, $f18
/* 03EC */ lw     $a2, 0xA0($sp)
/* 03F0 */ lw     $at, GOT_ro($gp)
/* 03F4 */ cvt.s.w $f8, $f18
/* 03F8 */ mtc1   $zero, $f6
/* 03FC */ lwc1   $f10, %lo(ro_28)($at)
/* 0400 */ lui    $at, 0x40A0
/* 0404 */ mtc1   $at, $f4
/* 0408 */ lui    $at, 0xC0A0
/* 040C */ mul.s  $f16, $f8, $f10
/* 0410 */ swc1   $f4, 0x64($sp)
/* 0414 */ swc1   $f16, 0x6C($sp)
/* 0418 */ lwc1   $f18, 0xC($a2)
/* 041C */ c.lt.s $f6, $f18
/* 0420 */ nop
/* 0424 */ bc1f   .L438
/* 0428 */ nop
/* 042C */ mtc1   $at, $f8
/* 0430 */ nop
/* 0434 */ swc1   $f8, 0x64($sp)
.L438:
/* 0438 */ lw     $t9, GOT_mathRnd($gp)
/* 043C */ addiu  $a0, $zero, -0x64
/* 0440 */ addiu  $a1, $zero, 0x64
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x18($sp)
/* 0450 */ mtc1   $v0, $f10
/* 0454 */ lw     $t1, 0xAC($sp)
/* 0458 */ lw     $at, GOT_ro($gp)
/* 045C */ cvt.s.w $f16, $f10
/* 0460 */ lwc1   $f18, 0x8($t1)
/* 0464 */ lwc1   $f4, %lo(ro_2C)($at)
/* 0468 */ lw     $t5, 0xA4($sp)
/* 046C */ lui    $a0, 0x8
/* 0470 */ ori    $a0, $a0, 0x108
/* 0474 */ mul.s  $f6, $f16, $f4
/* 0478 */ addiu  $t2, $zero, 0x23
/* 047C */ addiu  $t3, $zero, 0x60
/* 0480 */ addiu  $t4, $zero, 0xC4
/* 0484 */ sw     $t2, 0x3C($sp)
/* 0488 */ sw     $a0, 0x78($sp)
/* 048C */ sh     $t3, 0x76($sp)
/* 0490 */ add.s  $f8, $f6, $f18
/* 0494 */ sb     $t4, 0x94($sp)
/* 0498 */ or     $v1, $a0, $t5
/* 049C */ b      .L4AC
/* 04A0 */ swc1   $f8, 0x70($sp)
.L4A4:
/* 04A4 */ b      .L56C
/* 04A8 */ addiu  $v0, $zero, -0x1
.L4AC:
/* 04AC */ andi   $v0, $v1, 0x1
/* 04B0 */ beqz   $v0, .L4D0
/* 04B4 */ sw     $v1, 0x78($sp)
/* 04B8 */ andi   $t6, $v1, 0x2
/* 04BC */ beqz   $t6, .L4D0
/* 04C0 */ sw     $v1, 0x78($sp)
/* 04C4 */ xori   $t7, $v1, 0x2
/* 04C8 */ andi   $v0, $t7, 0x1
/* 04CC */ sw     $t7, 0x78($sp)
.L4D0:
/* 04D0 */ beqz   $v0, .L548
/* 04D4 */ lw     $t8, 0x24($sp)
/* 04D8 */ beqz   $t8, .L514
/* 04DC */ lw     $t9, 0x34($sp)
/* 04E0 */ lwc1   $f10, 0x64($sp)
/* 04E4 */ lwc1   $f16, 0x4C($sp)
/* 04E8 */ lwc1   $f6, 0x68($sp)
/* 04EC */ lwc1   $f18, 0x50($sp)
/* 04F0 */ add.s  $f4, $f10, $f16
/* 04F4 */ lwc1   $f16, 0x54($sp)
/* 04F8 */ lwc1   $f10, 0x6C($sp)
/* 04FC */ add.s  $f8, $f6, $f18
/* 0500 */ swc1   $f4, 0x64($sp)
/* 0504 */ add.s  $f4, $f10, $f16
/* 0508 */ swc1   $f8, 0x68($sp)
/* 050C */ b      .L548
/* 0510 */ swc1   $f4, 0x6C($sp)
.L514:
/* 0514 */ beqz   $t9, .L548
/* 0518 */ lwc1   $f6, 0x64($sp)
/* 051C */ lwc1   $f18, 0x18($t9)
/* 0520 */ lwc1   $f10, 0x68($sp)
/* 0524 */ add.s  $f8, $f6, $f18
/* 0528 */ lwc1   $f6, 0x6C($sp)
/* 052C */ swc1   $f8, 0x64($sp)
/* 0530 */ lwc1   $f16, 0x1C($t9)
/* 0534 */ add.s  $f4, $f10, $f16
/* 0538 */ swc1   $f4, 0x68($sp)
/* 053C */ lwc1   $f18, 0x20($t9)
/* 0540 */ add.s  $f8, $f6, $f18
/* 0544 */ swc1   $f8, 0x6C($sp)
.L548:
/* 0548 */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 054C */ addiu  $a0, $sp, 0x34
/* 0550 */ addiu  $a1, $zero, -0x1
/* 0554 */ lw     $t0, 0x0($t0)
/* 0558 */ lw     $t1, 0x0($t0)
/* 055C */ lw     $t9, 0x8($t1)  # gDLL_expgfx[1]
/* 0560 */ jalr   $t9
/* 0564 */ nop
/* 0568 */ lw     $gp, 0x18($sp)
.L56C:
/* 056C */ lw     $ra, 0x1C($sp)
/* 0570 */ addiu  $sp, $sp, 0x98
/* 0574 */ jr     $ra
/* 0578 */ nop
/* 057C */ nop

dll_rodata
ro_0:
    .word 0x3A83126F  # 0.001f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3E99999A  # 0.3f
ro_C:
    .word 0x3A83126F  # 0.001f
ro_10:
    .word 0x3DCCCCCD  # 0.1f
ro_14:
    .word 0x399D4952  # 0.0003f
ro_18:
    .word 0x3E99999A  # 0.3f
ro_1C:
    .word 0x3B03126F  # 0.002f
ro_20:
    .word 0x3A83126F  # 0.001f
ro_24:
    .word 0x3DCCCCCD  # 0.1f
ro_28:
    .word 0x3DCCCCCD  # 0.1f
ro_2C:
    .word 0x37FBA882  # 3e-05f

dll_data
data_0:
    .word 0x3DCCCCCD  # 0.1f
data_4:
    .word 0x3E99999A  # 0.3f
data_8:
    .word 0x3DCCCCCD  # 0.1f
data_C:
    .word 0x3E99999A  # 0.3f
data_10:
    .word 0x00000000
data_14:
    .word 0x00000000
data_18:
    .word 0x00000000
data_1C:
    .word 0x00000000
