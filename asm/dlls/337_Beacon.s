# DLL 337 (id 0x8080): Beacon (objects: Beacon)
# text 0x720, rodata 0x20, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   Beacon_ctor
dll_dtor   Beacon_dtor
dll_export Beacon_setup  # 0
dll_export Beacon_control  # 1
dll_export Beacon_update  # 2
dll_export Beacon_print  # 3
dll_export Beacon_free  # 4
dll_export Beacon_getModelFlags  # 5
dll_export Beacon_getStateSize  # 6
dll_header_end

dll_got
got_import func_80015DAC, 0x10
got_import func_80003800, 0x14
got_import sqrtf, 0x18
got_import func_80016110, 0x1C
got_import func_8001EAA4, 0x20
got_import D_8008C9C4, 0x24
got_import func_80035000, 0x28
got_import D_8008C9B8, 0x2C
got_import D_8008C9B4, 0x30
dll_gp_relocs
    .word Beacon_setup
    .word Beacon_control
    .word Beacon_print
    .word Beacon_free
dll_data_relocs
dll_got_end

dll_text

glabel Beacon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Beacon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Beacon_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lh     $v0, 0x0($a1)
/* 002C */ addiu  $at, $zero, 0xBB
/* 0030 */ bne    $v0, $at, .L84
/* 0034 */ nop
/* 0038 */ lb     $t6, 0x18($a1)
/* 003C */ sh     $zero, 0x2($a0)
/* 0040 */ sll    $t7, $t6, 8
/* 0044 */ sh     $t7, 0x0($a0)
/* 0048 */ lh     $t8, 0x1C($a1)
/* 004C */ sh     $t8, 0x4($a0)
/* 0050 */ lh     $v0, 0x1A($a1)
/* 0054 */ blez   $v0, .L78
/* 0058 */ nop
/* 005C */ mtc1   $v0, $f4
/* 0060 */ lui    $at, 0x3900
/* 0064 */ mtc1   $at, $f8
/* 0068 */ cvt.s.w $f6, $f4
/* 006C */ mul.s  $f10, $f6, $f8
/* 0070 */ jr     $ra
/* 0074 */ swc1   $f10, 0x8($a0)
.L78:
/* 0078 */ lw     $at, GOT_ro($gp)
/* 007C */ lwc1   $f16, %lo(ro_0)($at)
/* 0080 */ swc1   $f16, 0x8($a0)
.L84:
/* 0084 */ jr     $ra
/* 0088 */ nop

# export 1
glabel Beacon_control
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x88
/* 009C */ sw     $ra, 0x24($sp)
/* 00A0 */ sw     $gp, 0x20($sp)
/* 00A4 */ addiu  $a1, $sp, 0x7C
/* 00A8 */ or     $a2, $a0, $zero
/* 00AC */ lw     $t6, GOT_data($gp)
/* 00B0 */ lw     $t1, GOT_data($gp)
/* 00B4 */ addiu  $t0, $sp, 0x70
/* 00B8 */ addiu  $t6, $t6, %lo(data_0)
/* 00BC */ lw     $at, 0x0($t6)
/* 00C0 */ addiu  $t1, $t1, %lo(data_C)
/* 00C4 */ addiu  $a0, $sp, 0x34
/* 00C8 */ sw     $at, 0x0($a1)
/* 00CC */ lw     $t9, 0x4($t6)
/* 00D0 */ sw     $t9, 0x4($a1)
/* 00D4 */ lw     $at, 0x8($t6)
/* 00D8 */ sw     $at, 0x8($a1)
/* 00DC */ lw     $at, 0x0($t1)
/* 00E0 */ lw     $t4, 0x4($t1)
/* 00E4 */ sw     $at, 0x0($t0)
/* 00E8 */ lw     $at, 0x8($t1)
/* 00EC */ sw     $t4, 0x4($t0)
/* 00F0 */ sw     $at, 0x8($t0)
/* 00F4 */ lh     $t5, 0x46($a2)
/* 00F8 */ addiu  $at, $zero, 0xBB
/* 00FC */ bnel   $t5, $at, .L61C
/* 0100 */ lw     $ra, 0x24($sp)
/* 0104 */ lh     $t8, 0x0($a2)
/* 0108 */ mtc1   $zero, $f0
/* 010C */ lui    $at, 0x3F80
/* 0110 */ addiu  $t7, $t8, 0x190
/* 0114 */ sh     $t7, 0x0($a2)
/* 0118 */ mtc1   $at, $f4
/* 011C */ lw     $t9, GOT_func_80015DAC($gp)
/* 0120 */ sh     $zero, 0x36($sp)
/* 0124 */ sh     $zero, 0x38($sp)
/* 0128 */ swc1   $f0, 0x48($sp)
/* 012C */ swc1   $f0, 0x44($sp)
/* 0130 */ swc1   $f0, 0x40($sp)
/* 0134 */ swc1   $f4, 0x3C($sp)
/* 0138 */ lh     $t6, 0x0($a2)
/* 013C */ sw     $a2, 0x88($sp)
/* 0140 */ jalr   $t9
/* 0144 */ sh     $t6, 0x34($sp)
/* 0148 */ lw     $gp, 0x20($sp)
/* 014C */ lw     $t9, GOT_func_80003800($gp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ beqz   $v0, .L618
/* 015C */ lw     $gp, 0x20($sp)
/* 0160 */ lh     $t9, 0x0($v0)
/* 0164 */ ori    $t3, $zero, 0x8000
/* 0168 */ sw     $v0, 0x30($sp)
/* 016C */ subu   $t2, $t3, $t9
/* 0170 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0174 */ sh     $t2, 0x34($sp)
/* 0178 */ addiu  $a0, $sp, 0x34
/* 017C */ jalr   $t9
/* 0180 */ addiu  $a1, $sp, 0x70
/* 0184 */ lw     $v0, 0x88($sp)
/* 0188 */ lw     $v1, 0x30($sp)
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ lwc1   $f6, 0xC($v0)
/* 0194 */ lwc1   $f8, 0xC($v1)
/* 0198 */ lw     $t9, GOT_sqrtf($gp)
/* 019C */ sub.s  $f10, $f6, $f8
/* 01A0 */ swc1   $f10, 0x64($sp)
/* 01A4 */ lwc1   $f4, 0x10($v0)
/* 01A8 */ lwc1   $f6, 0x10($v1)
/* 01AC */ sub.s  $f8, $f4, $f6
/* 01B0 */ swc1   $f8, 0x68($sp)
/* 01B4 */ lwc1   $f10, 0x14($v0)
/* 01B8 */ lwc1   $f4, 0x14($v1)
/* 01BC */ lwc1   $f8, 0x64($sp)
/* 01C0 */ sub.s  $f6, $f10, $f4
/* 01C4 */ mul.s  $f10, $f8, $f8
/* 01C8 */ lwc1   $f4, 0x68($sp)
/* 01CC */ swc1   $f6, 0x6C($sp)
/* 01D0 */ mul.s  $f6, $f4, $f4
/* 01D4 */ lwc1   $f4, 0x6C($sp)
/* 01D8 */ add.s  $f8, $f10, $f6
/* 01DC */ mul.s  $f10, $f4, $f4
/* 01E0 */ jalr   $t9
/* 01E4 */ add.s  $f12, $f10, $f8
/* 01E8 */ mtc1   $zero, $f6
/* 01EC */ lw     $gp, 0x20($sp)
/* 01F0 */ lw     $v1, 0x30($sp)
/* 01F4 */ c.eq.s $f0, $f6
/* 01F8 */ lwc1   $f14, 0x64($sp)
/* 01FC */ lwc1   $f16, 0x68($sp)
/* 0200 */ lwc1   $f18, 0x6C($sp)
/* 0204 */ bc1tl  .L228
/* 0208 */ lwc1   $f14, 0x64($sp)
/* 020C */ div.s  $f14, $f14, $f0
/* 0210 */ div.s  $f16, $f16, $f0
/* 0214 */ swc1   $f14, 0x64($sp)
/* 0218 */ div.s  $f18, $f18, $f0
/* 021C */ swc1   $f16, 0x68($sp)
/* 0220 */ swc1   $f18, 0x6C($sp)
/* 0224 */ lwc1   $f14, 0x64($sp)
.L228:
/* 0228 */ lwc1   $f4, 0x70($sp)
/* 022C */ lwc1   $f16, 0x68($sp)
/* 0230 */ lwc1   $f8, 0x74($sp)
/* 0234 */ mul.s  $f10, $f14, $f4
/* 0238 */ lwc1   $f0, 0x78($sp)
/* 023C */ lwc1   $f18, 0x6C($sp)
/* 0240 */ mul.s  $f6, $f16, $f8
/* 0244 */ add.s  $f10, $f10, $f6
/* 0248 */ mul.s  $f6, $f0, $f18
/* 024C */ add.s  $f6, $f6, $f10
/* 0250 */ mul.s  $f10, $f14, $f14
/* 0254 */ swc1   $f6, 0x5C($sp)
/* 0258 */ mul.s  $f6, $f16, $f16
/* 025C */ add.s  $f10, $f10, $f6
/* 0260 */ mul.s  $f6, $f18, $f18
/* 0264 */ add.s  $f12, $f6, $f10
/* 0268 */ mul.s  $f6, $f4, $f4
/* 026C */ nop
/* 0270 */ mul.s  $f10, $f8, $f8
/* 0274 */ add.s  $f4, $f6, $f10
/* 0278 */ mul.s  $f8, $f0, $f0
/* 027C */ mtc1   $zero, $f6
/* 0280 */ add.s  $f2, $f8, $f4
/* 0284 */ mul.s  $f12, $f12, $f2
/* 0288 */ c.eq.s $f12, $f6
/* 028C */ nop
/* 0290 */ bc1t   .L2B4
/* 0294 */ nop
/* 0298 */ lw     $t9, GOT_sqrtf($gp)
/* 029C */ sw     $v1, 0x30($sp)
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x20($sp)
/* 02AC */ lw     $v1, 0x30($sp)
/* 02B0 */ mov.s  $f2, $f0
.L2B4:
/* 02B4 */ mtc1   $zero, $f10
/* 02B8 */ lwc1   $f8, 0x5C($sp)
/* 02BC */ lw     $v0, 0x88($sp)
/* 02C0 */ c.eq.s $f2, $f10
/* 02C4 */ nop
/* 02C8 */ bc1tl  .L2DC
/* 02CC */ mtc1   $zero, $f0
/* 02D0 */ b      .L2E0
/* 02D4 */ div.s  $f0, $f8, $f2
/* 02D8 */ mtc1   $zero, $f0
.L2DC:
/* 02DC */ nop
.L2E0:
/* 02E0 */ lw     $at, GOT_ro($gp)
/* 02E4 */ lwc1   $f4, %lo(ro_4)($at)
/* 02E8 */ c.lt.s $f4, $f0
/* 02EC */ nop
/* 02F0 */ bc1fl  .L61C
/* 02F4 */ lw     $ra, 0x24($sp)
/* 02F8 */ lwc1   $f6, 0xC($v0)
/* 02FC */ lwc1   $f10, 0xC($v1)
/* 0300 */ mtc1   $zero, $f4
/* 0304 */ lw     $t9, GOT_sqrtf($gp)
/* 0308 */ sub.s  $f8, $f6, $f10
/* 030C */ swc1   $f4, 0x68($sp)
/* 0310 */ swc1   $f8, 0x64($sp)
/* 0314 */ lwc1   $f10, 0x14($v1)
/* 0318 */ lwc1   $f6, 0x14($v0)
/* 031C */ sub.s  $f8, $f6, $f10
/* 0320 */ lwc1   $f6, 0x64($sp)
/* 0324 */ mul.s  $f10, $f6, $f6
/* 0328 */ swc1   $f8, 0x6C($sp)
/* 032C */ mul.s  $f8, $f4, $f4
/* 0330 */ lwc1   $f4, 0x6C($sp)
/* 0334 */ add.s  $f6, $f10, $f8
/* 0338 */ mul.s  $f10, $f4, $f4
/* 033C */ jalr   $t9
/* 0340 */ add.s  $f12, $f10, $f6
/* 0344 */ mtc1   $zero, $f8
/* 0348 */ lw     $gp, 0x20($sp)
/* 034C */ swc1   $f0, 0x60($sp)
/* 0350 */ c.eq.s $f0, $f8
/* 0354 */ lwc1   $f14, 0x64($sp)
/* 0358 */ lwc1   $f16, 0x68($sp)
/* 035C */ lwc1   $f18, 0x6C($sp)
/* 0360 */ bc1tl  .L384
/* 0364 */ lwc1   $f14, 0x64($sp)
/* 0368 */ div.s  $f14, $f14, $f0
/* 036C */ div.s  $f16, $f16, $f0
/* 0370 */ swc1   $f14, 0x64($sp)
/* 0374 */ div.s  $f18, $f18, $f0
/* 0378 */ swc1   $f16, 0x68($sp)
/* 037C */ swc1   $f18, 0x6C($sp)
/* 0380 */ lwc1   $f14, 0x64($sp)
.L384:
/* 0384 */ lwc1   $f4, 0x7C($sp)
/* 0388 */ lwc1   $f0, 0x80($sp)
/* 038C */ lwc1   $f16, 0x68($sp)
/* 0390 */ mul.s  $f10, $f4, $f14
/* 0394 */ lwc1   $f18, 0x6C($sp)
/* 0398 */ mul.s  $f6, $f0, $f16
/* 039C */ add.s  $f8, $f10, $f6
/* 03A0 */ lwc1   $f10, 0x84($sp)
/* 03A4 */ mul.s  $f6, $f18, $f10
/* 03A8 */ add.s  $f6, $f6, $f8
/* 03AC */ mul.s  $f8, $f10, $f10
/* 03B0 */ swc1   $f6, 0x5C($sp)
/* 03B4 */ mul.s  $f6, $f4, $f4
/* 03B8 */ nop
/* 03BC */ mul.s  $f10, $f0, $f0
/* 03C0 */ add.s  $f4, $f6, $f10
/* 03C4 */ mul.s  $f6, $f14, $f14
/* 03C8 */ nop
/* 03CC */ mul.s  $f10, $f16, $f16
/* 03D0 */ add.s  $f12, $f8, $f4
/* 03D4 */ mul.s  $f4, $f18, $f18
/* 03D8 */ add.s  $f8, $f6, $f10
/* 03DC */ mtc1   $zero, $f6
/* 03E0 */ add.s  $f2, $f4, $f8
/* 03E4 */ mul.s  $f12, $f12, $f2
/* 03E8 */ c.eq.s $f12, $f6
/* 03EC */ nop
/* 03F0 */ bc1t   .L40C
/* 03F4 */ nop
/* 03F8 */ lw     $t9, GOT_sqrtf($gp)
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $gp, 0x20($sp)
/* 0408 */ mov.s  $f2, $f0
.L40C:
/* 040C */ mtc1   $zero, $f10
/* 0410 */ lwc1   $f4, 0x5C($sp)
/* 0414 */ c.eq.s $f2, $f10
/* 0418 */ nop
/* 041C */ bc1tl  .L430
/* 0420 */ mtc1   $zero, $f12
/* 0424 */ b      .L434
/* 0428 */ div.s  $f12, $f4, $f2
/* 042C */ mtc1   $zero, $f12
.L430:
/* 0430 */ nop
.L434:
/* 0434 */ lw     $at, GOT_ro($gp)
/* 0438 */ lwc1   $f2, %lo(ro_8)($at)
/* 043C */ c.le.s $f12, $f2
/* 0440 */ nop
/* 0444 */ bc1f   .L45C
/* 0448 */ nop
/* 044C */ mtc1   $zero, $f14
/* 0450 */ lw     $at, GOT_data($gp)
/* 0454 */ b      .L4A4
/* 0458 */ swc1   $f14, %lo(data_1C)($at)
.L45C:
/* 045C */ lw     $at, GOT_data($gp)
/* 0460 */ lwc1   $f8, %lo(data_18)($at)
/* 0464 */ lw     $at, GOT_ro($gp)
/* 0468 */ sub.s  $f0, $f8, $f12
/* 046C */ lwc1   $f6, %lo(ro_C)($at)
/* 0470 */ c.lt.s $f6, $f0
/* 0474 */ nop
/* 0478 */ bc1tl  .L49C
/* 047C */ mtc1   $zero, $f14
/* 0480 */ lw     $at, GOT_ro($gp)
/* 0484 */ lwc1   $f10, %lo(ro_10)($at)
/* 0488 */ c.lt.s $f0, $f10
/* 048C */ nop
/* 0490 */ bc1fl  .L4A8
/* 0494 */ c.lt.s $f2, $f12
/* 0498 */ mtc1   $zero, $f14
.L49C:
/* 049C */ lw     $at, GOT_data($gp)
/* 04A0 */ swc1   $f14, %lo(data_1C)($at)
.L4A4:
/* 04A4 */ c.lt.s $f2, $f12
.L4A8:
/* 04A8 */ lui    $at, 0x41A0
/* 04AC */ lwc1   $f4, 0x7C($sp)
/* 04B0 */ bc1f   .L610
/* 04B4 */ nop
/* 04B8 */ mtc1   $at, $f0
/* 04BC */ mtc1   $zero, $f6
/* 04C0 */ lwc1   $f10, 0x84($sp)
/* 04C4 */ mul.s  $f8, $f4, $f0
/* 04C8 */ lui    $at, 0x477A
/* 04CC */ swc1   $f6, 0x44($sp)
/* 04D0 */ mul.s  $f4, $f10, $f0
/* 04D4 */ mtc1   $at, $f6
/* 04D8 */ lw     $t9, GOT_func_80016110($gp)
/* 04DC */ swc1   $f12, 0x50($sp)
/* 04E0 */ swc1   $f8, 0x40($sp)
/* 04E4 */ sub.s  $f8, $f12, $f2
/* 04E8 */ swc1   $f4, 0x48($sp)
/* 04EC */ mul.s  $f10, $f8, $f6
/* 04F0 */ trunc.w.s $f4, $f10
/* 04F4 */ mfc1   $a0, $f4
/* 04F8 */ nop
/* 04FC */ sll    $t1, $a0, 16
/* 0500 */ jalr   $t9
/* 0504 */ sra    $a0, $t1, 16
/* 0508 */ lw     $gp, 0x20($sp)
/* 050C */ lwc1   $f12, 0x50($sp)
/* 0510 */ lw     $at, GOT_data($gp)
/* 0514 */ lwc1   $f14, %lo(data_1C)($at)
/* 0518 */ c.lt.s $f14, $f0
/* 051C */ nop
/* 0520 */ bc1f   .L534
/* 0524 */ nop
/* 0528 */ lw     $at, GOT_ro($gp)
/* 052C */ lwc1   $f8, %lo(ro_14)($at)
/* 0530 */ add.s  $f14, $f14, $f8
.L534:
/* 0534 */ lw     $at, GOT_ro($gp)
/* 0538 */ sub.s  $f2, $f0, $f14
/* 053C */ lwc1   $f16, %lo(ro_18)($at)
/* 0540 */ lw     $at, GOT_data($gp)
/* 0544 */ c.lt.s $f16, $f2
/* 0548 */ swc1   $f14, %lo(data_1C)($at)
/* 054C */ bc1fl  .L560
/* 0550 */ mov.s  $f14, $f16
/* 0554 */ b      .L560
/* 0558 */ mov.s  $f14, $f2
/* 055C */ mov.s  $f14, $f16
.L560:
/* 0560 */ lw     $at, GOT_ro($gp)
/* 0564 */ lwc1   $f8, 0x60($sp)
/* 0568 */ sh     $zero, 0x38($sp)
/* 056C */ lwc1   $f6, %lo(ro_1C)($at)
/* 0570 */ lui    $at, 0x43E1
/* 0574 */ sh     $zero, 0x36($sp)
/* 0578 */ mul.s  $f10, $f6, $f12
/* 057C */ mtc1   $at, $f6
/* 0580 */ swc1   $f14, 0x3C($sp)
/* 0584 */ lui    $at, 0x4060
/* 0588 */ c.lt.s $f8, $f6
/* 058C */ trunc.w.s $f4, $f10
/* 0590 */ mfc1   $t8, $f4
/* 0594 */ bc1f   .L5D0
/* 0598 */ sh     $t8, 0x34($sp)
/* 059C */ mtc1   $at, $f10
/* 05A0 */ lw     $t9, GOT_func_8001EAA4($gp)
/* 05A4 */ addiu  $a0, $zero, 0xFF
/* 05A8 */ mul.s  $f4, $f14, $f10
/* 05AC */ addiu  $a1, $zero, 0xFF
/* 05B0 */ addiu  $a2, $zero, 0xFF
/* 05B4 */ swc1   $f12, 0x50($sp)
/* 05B8 */ swc1   $f14, 0x3C($sp)
/* 05BC */ mfc1   $a3, $f4
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ lw     $gp, 0x20($sp)
/* 05CC */ lwc1   $f12, 0x50($sp)
.L5D0:
/* 05D0 */ lw     $t6, GOT_D_8008C9C4($gp)
/* 05D4 */ addiu  $t7, $zero, -0x1
/* 05D8 */ sw     $t7, 0x10($sp)
/* 05DC */ lw     $t6, 0x0($t6)
/* 05E0 */ sw     $zero, 0x14($sp)
/* 05E4 */ swc1   $f12, 0x50($sp)
/* 05E8 */ lw     $t3, 0x0($t6)
/* 05EC */ lui    $a3, 0x1
/* 05F0 */ ori    $a3, $a3, 0x2
/* 05F4 */ lw     $t9, 0x8($t3)  # D_8008C9C4[1]
/* 05F8 */ lw     $a0, 0x88($sp)
/* 05FC */ addiu  $a1, $zero, 0x6D
/* 0600 */ jalr   $t9
/* 0604 */ addiu  $a2, $sp, 0x34
/* 0608 */ lw     $gp, 0x20($sp)
/* 060C */ lwc1   $f12, 0x50($sp)
.L610:
/* 0610 */ lw     $at, GOT_data($gp)
/* 0614 */ swc1   $f12, %lo(data_18)($at)
.L618:
/* 0618 */ lw     $ra, 0x24($sp)
.L61C:
/* 061C */ addiu  $sp, $sp, 0x88
/* 0620 */ jr     $ra
/* 0624 */ nop

# export 2
glabel Beacon_update
/* 0628 */ sw     $a0, 0x0($sp)
/* 062C */ jr     $ra
/* 0630 */ nop

# export 3
glabel Beacon_print
/* 0634 */ lui    $gp, 0x0
/* 0638 */ ori    $gp, $gp, 0x0
/* 063C */ nop
/* 0640 */ addiu  $sp, $sp, -0x28
/* 0644 */ sw     $ra, 0x24($sp)
/* 0648 */ sw     $gp, 0x20($sp)
/* 064C */ lb     $t6, 0x3F($sp)
/* 0650 */ lw     $t7, 0x38($sp)
/* 0654 */ lui    $at, 0x3F80
/* 0658 */ beql   $t6, $zero, .L67C
/* 065C */ lw     $ra, 0x24($sp)
/* 0660 */ lw     $t9, GOT_func_80035000($gp)
/* 0664 */ mtc1   $at, $f18
/* 0668 */ sw     $t7, 0x10($sp)
/* 066C */ jalr   $t9
/* 0670 */ swc1   $f18, 0x14($sp)
/* 0674 */ lw     $gp, 0x20($sp)
/* 0678 */ lw     $ra, 0x24($sp)
.L67C:
/* 067C */ addiu  $sp, $sp, 0x28
/* 0680 */ jr     $ra
/* 0684 */ nop

# export 4
glabel Beacon_free
/* 0688 */ lui    $gp, 0x0
/* 068C */ ori    $gp, $gp, 0x0
/* 0690 */ nop
/* 0694 */ addiu  $sp, $sp, -0x20
/* 0698 */ sw     $ra, 0x1C($sp)
/* 069C */ sw     $gp, 0x18($sp)
/* 06A0 */ sw     $a0, 0x20($sp)
/* 06A4 */ sw     $a1, 0x24($sp)
/* 06A8 */ lw     $t6, GOT_D_8008C9B8($gp)
/* 06AC */ lw     $a0, 0x20($sp)
/* 06B0 */ lw     $t6, 0x0($t6)
/* 06B4 */ lw     $t7, 0x0($t6)
/* 06B8 */ lw     $t9, 0x18($t7)  # D_8008C9B8[5]
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ lw     $gp, 0x18($sp)
/* 06C8 */ lw     $a0, 0x20($sp)
/* 06CC */ lw     $t8, GOT_D_8008C9B4($gp)
/* 06D0 */ lw     $t8, 0x0($t8)
/* 06D4 */ lw     $t0, 0x0($t8)
/* 06D8 */ lw     $t9, 0x18($t0)  # D_8008C9B4[5]
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ lw     $gp, 0x18($sp)
/* 06E8 */ lw     $ra, 0x1C($sp)
/* 06EC */ addiu  $sp, $sp, 0x20
/* 06F0 */ jr     $ra
/* 06F4 */ nop

# export 5
glabel Beacon_getModelFlags
/* 06F8 */ sw     $a0, 0x0($sp)
/* 06FC */ addiu  $v0, $zero, 0x1
/* 0700 */ jr     $ra
/* 0704 */ nop

# export 6
glabel Beacon_getStateSize
/* 0708 */ sw     $a0, 0x0($sp)
/* 070C */ sw     $a1, 0x4($sp)
/* 0710 */ or     $v0, $zero, $zero
/* 0714 */ jr     $ra
/* 0718 */ nop
/* 071C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
ro_4:
    .word 0x3F19999A  # 0.6f
ro_8:
    .word 0x3F7D70A4  # 0.99f
ro_C:
    .word 0x3A83126F  # 0.001f
ro_10:
    .word 0xBA83126F  # -0.001f
ro_14:
    .word 0x3C75C28F  # 0.015f
ro_18:
    .word 0x3BA3D70A  # 0.005f
ro_1C:
    .word 0x477FFF00  # 65535f

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0xBF800000  # -1f
data_C:
    .word 0x00000000
    .word 0x00000000
    .word 0xBF800000  # -1f
data_18:
    .word 0x00000000  # 0f
data_1C:
    .word 0x00000000  # 0f
