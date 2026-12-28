# DLL 276 (id 0x8043): InvHit (objects: InvHit)
# text 0x9B0, rodata 0xB0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   InvHit_ctor
dll_dtor   InvHit_dtor
dll_export InvHit_setup  # 0
dll_export InvHit_control  # 1
dll_export InvHit_update  # 2
dll_export InvHit_print  # 3
dll_export InvHit_free  # 4
dll_export InvHit_getModelFlags  # 5
dll_export InvHit_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023914, 0x10
got_import sqrtf, 0x14
got_import func_8002394C, 0x18
got_import func_8002AD3C, 0x1C
got_import func_8002635C, 0x20
got_import func_8003234C, 0x24
got_import func_80022338, 0x28
got_import D_8008C950, 0x2C
got_import D_8008C958, 0x30
got_import gDLL_partfx, 0x34
got_import func_80057F1C, 0x38
got_import func_80035000, 0x3C
got_import gDLL_expgfx, 0x40
dll_gp_relocs
    .word InvHit_setup
    .word InvHit_control
    .word InvHit_print
    .word InvHit_free
dll_data_relocs
dll_got_end

dll_text

glabel InvHit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel InvHit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel InvHit_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $v0, 0xB8($a0)
/* 002C */ lb     $t6, 0x1A($a1)
/* 0030 */ sb     $t6, 0x8($v0)
/* 0034 */ lw     $v1, 0x54($a0)
/* 0038 */ lh     $t7, 0x58($v1)
/* 003C */ andi   $t8, $t7, 0xFFFE
/* 0040 */ sh     $t8, 0x58($v1)
/* 0044 */ lbu    $t9, 0x8($v0)
/* 0048 */ sltiu  $at, $t9, 0x8
/* 004C */ beql   $at, $zero, .L1F8
/* 0050 */ lhu    $t9, 0xB0($a0)
/* 0054 */ lw     $at, GOT_ro($gp)
/* 0058 */ sll    $t9, $t9, 2
/* 005C */ addu   $at, $at, $t9
/* 0060 */ lw     $t9, %lo(jtbl_68)($at)
/* 0064 */ addu   $t9, $t9, $gp
/* 0068 */ jr     $t9
/* 006C */ nop
.L70:
/* 0070 */ lbu    $t0, 0x18($a1)
/* 0074 */ b      .L1F4
/* 0078 */ sw     $t0, 0xE0($a0)
.L7C:
/* 007C */ lh     $t3, 0x58($v1)
/* 0080 */ addiu  $a3, $zero, 0x10
/* 0084 */ addiu  $t1, $zero, 0x1
/* 0088 */ addiu  $t2, $zero, 0x23
/* 008C */ addiu  $t5, $zero, 0xB
/* 0090 */ addiu  $t6, $zero, 0x1
/* 0094 */ ori    $t4, $t3, 0x45
/* 0098 */ sb     $t1, 0x5A($v1)
/* 009C */ sh     $t2, 0x52($v1)
/* 00A0 */ sh     $t4, 0x58($v1)
/* 00A4 */ sb     $t5, 0x5F($v1)
/* 00A8 */ sb     $t6, 0x60($v1)
/* 00AC */ sb     $zero, 0x9E($v1)
/* 00B0 */ sb     $zero, 0x9F($v1)
/* 00B4 */ sw     $a3, 0x40($v1)
/* 00B8 */ sw     $a3, 0x44($v1)
/* 00BC */ sb     $zero, 0x5B($v1)
/* 00C0 */ b      .L1F4
/* 00C4 */ sb     $zero, 0x5C($v1)
.LC8:
/* 00C8 */ lbu    $t7, 0x18($a1)
/* 00CC */ sw     $zero, 0xDC($a0)
/* 00D0 */ b      .L1F4
/* 00D4 */ sw     $t7, 0xE0($a0)
.LD8:
/* 00D8 */ lbu    $t8, 0x18($a1)
/* 00DC */ sw     $zero, 0xDC($a0)
/* 00E0 */ b      .L1F4
/* 00E4 */ sw     $t8, 0xE0($a0)
.LE8:
/* 00E8 */ addiu  $t9, $zero, 0x1
/* 00EC */ sb     $t9, 0x5A($v1)
/* 00F0 */ lbu    $t0, 0x18($a1)
/* 00F4 */ lh     $t1, 0x58($v1)
/* 00F8 */ addiu  $a3, $zero, 0x10
/* 00FC */ addiu  $t3, $zero, 0xA
/* 0100 */ ori    $t2, $t1, 0x45
/* 0104 */ sh     $t2, 0x58($v1)
/* 0108 */ sb     $zero, 0x9E($v1)
/* 010C */ sb     $t3, 0x5F($v1)
/* 0110 */ sb     $zero, 0x60($v1)
/* 0114 */ sb     $zero, 0x9F($v1)
/* 0118 */ sw     $a3, 0x40($v1)
/* 011C */ sw     $a3, 0x44($v1)
/* 0120 */ sb     $zero, 0x5B($v1)
/* 0124 */ sb     $zero, 0x5C($v1)
/* 0128 */ b      .L1F4
/* 012C */ sh     $t0, 0x52($v1)
.L130:
/* 0130 */ addiu  $t4, $zero, 0x1
/* 0134 */ sb     $t4, 0x5A($v1)
/* 0138 */ lbu    $t5, 0x18($a1)
/* 013C */ lh     $t6, 0x58($v1)
/* 0140 */ addiu  $a3, $zero, 0x10
/* 0144 */ addiu  $t8, $zero, 0x10
/* 0148 */ addiu  $t9, $zero, 0x1
/* 014C */ ori    $t7, $t6, 0x45
/* 0150 */ sh     $t7, 0x58($v1)
/* 0154 */ sb     $zero, 0x9E($v1)
/* 0158 */ sb     $zero, 0x9F($v1)
/* 015C */ sb     $t8, 0x5F($v1)
/* 0160 */ sb     $t9, 0x60($v1)
/* 0164 */ sw     $a3, 0x40($v1)
/* 0168 */ sw     $a3, 0x44($v1)
/* 016C */ sb     $zero, 0x5B($v1)
/* 0170 */ sb     $zero, 0x5C($v1)
/* 0174 */ b      .L1F4
/* 0178 */ sh     $t5, 0x52($v1)
.L17C:
/* 017C */ lb     $t0, 0x19($a1)
/* 0180 */ lh     $t2, 0x58($v1)
/* 0184 */ sb     $t0, 0x5A($v1)
/* 0188 */ lbu    $t1, 0x18($a1)
/* 018C */ ori    $t3, $t2, 0x1
/* 0190 */ sh     $t3, 0x58($v1)
/* 0194 */ sb     $zero, 0x9E($v1)
/* 0198 */ sb     $zero, 0x9F($v1)
/* 019C */ sb     $zero, 0x5B($v1)
/* 01A0 */ sb     $zero, 0x5C($v1)
/* 01A4 */ b      .L1F4
/* 01A8 */ sh     $t1, 0x52($v1)
.L1AC:
/* 01AC */ addiu  $a3, $zero, 0x10
/* 01B0 */ addiu  $t4, $zero, 0x1
/* 01B4 */ addiu  $t5, $zero, 0xA
/* 01B8 */ addiu  $t6, $zero, 0x3
/* 01BC */ sb     $t4, 0x5A($v1)
/* 01C0 */ sh     $t5, 0x52($v1)
/* 01C4 */ sh     $t6, 0x58($v1)
/* 01C8 */ sw     $a3, 0x40($v1)
/* 01CC */ addiu  $t7, $zero, 0x78
/* 01D0 */ sw     $t7, 0xE0($a0)
/* 01D4 */ lw     $a2, 0x1C($a1)
/* 01D8 */ beql   $a2, $zero, .L1F8
/* 01DC */ lhu    $t9, 0xB0($a0)
/* 01E0 */ lwc1   $f4, 0xC($a2)
/* 01E4 */ swc1   $f4, 0x0($v0)
/* 01E8 */ lw     $t8, 0x1C($a1)
/* 01EC */ lwc1   $f6, 0x14($t8)
/* 01F0 */ swc1   $f6, 0x4($v0)
.L1F4:
/* 01F4 */ lhu    $t9, 0xB0($a0)
.L1F8:
/* 01F8 */ ori    $t0, $t9, 0x6000
/* 01FC */ sh     $t0, 0xB0($a0)
/* 0200 */ jr     $ra
/* 0204 */ nop

# export 1
glabel InvHit_control
/* 0208 */ lui    $gp, 0x0
/* 020C */ ori    $gp, $gp, 0x0
/* 0210 */ nop
/* 0214 */ addiu  $sp, $sp, -0xA8
/* 0218 */ sw     $s2, 0x30($sp)
/* 021C */ or     $s2, $a0, $zero
/* 0220 */ sw     $ra, 0x3C($sp)
/* 0224 */ sw     $gp, 0x38($sp)
/* 0228 */ sw     $s3, 0x34($sp)
/* 022C */ sw     $s1, 0x2C($sp)
/* 0230 */ sw     $s0, 0x28($sp)
/* 0234 */ lui    $at, 0x4000
/* 0238 */ mtc1   $at, $f4
/* 023C */ nop
/* 0240 */ swc1   $f4, 0x64($sp)
/* 0244 */ lwc1   $f6, 0xC($s2)
/* 0248 */ lwc1   $f8, 0x10($s2)
/* 024C */ lwc1   $f10, 0x14($s2)
/* 0250 */ lw     $s1, 0xB8($s2)
/* 0254 */ swc1   $f6, 0x80($s2)
/* 0258 */ swc1   $f8, 0x84($s2)
/* 025C */ swc1   $f10, 0x88($s2)
/* 0260 */ lbu    $t6, 0x8($s1)
/* 0264 */ sltiu  $at, $t6, 0x8
/* 0268 */ beql   $at, $zero, .L8C4
/* 026C */ lw     $ra, 0x3C($sp)
/* 0270 */ lw     $at, GOT_ro($gp)
/* 0274 */ sll    $t6, $t6, 2
/* 0278 */ addu   $at, $at, $t6
/* 027C */ lw     $t6, %lo(jtbl_88)($at)
/* 0280 */ addu   $t6, $t6, $gp
/* 0284 */ jr     $t6
/* 0288 */ nop
.L28C:
/* 028C */ lw     $t9, GOT_func_80023914($gp)
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $gp, 0x38($sp)
/* 029C */ beqz   $v0, .L8C0
/* 02A0 */ or     $s1, $v0, $zero
/* 02A4 */ addiu  $s3, $zero, -0x2
/* 02A8 */ lwc1   $f4, 0xC($s2)
.L2AC:
/* 02AC */ lwc1   $f6, 0xC($s1)
/* 02B0 */ lwc1   $f8, 0x10($s2)
/* 02B4 */ lwc1   $f10, 0x10($s1)
/* 02B8 */ sub.s  $f2, $f4, $f6
/* 02BC */ lwc1   $f6, 0x14($s1)
/* 02C0 */ lwc1   $f4, 0x14($s2)
/* 02C4 */ sub.s  $f0, $f8, $f10
/* 02C8 */ mul.s  $f8, $f2, $f2
/* 02CC */ lw     $t9, GOT_sqrtf($gp)
/* 02D0 */ sub.s  $f14, $f4, $f6
/* 02D4 */ mul.s  $f10, $f0, $f0
/* 02D8 */ add.s  $f4, $f8, $f10
/* 02DC */ mul.s  $f6, $f14, $f14
/* 02E0 */ jalr   $t9
/* 02E4 */ add.s  $f12, $f4, $f6
/* 02E8 */ lw     $t7, 0xE0($s2)
/* 02EC */ lw     $gp, 0x38($sp)
/* 02F0 */ mtc1   $t7, $f8
/* 02F4 */ nop
/* 02F8 */ cvt.s.w $f10, $f8
/* 02FC */ c.lt.s $f0, $f10
/* 0300 */ nop
/* 0304 */ bc1fl  .L33C
/* 0308 */ lh     $t4, 0x44($s1)
/* 030C */ lw     $s0, 0x54($s1)
/* 0310 */ lb     $t8, 0x62($s0)
/* 0314 */ lh     $t0, 0x58($s0)
/* 0318 */ addiu  $t9, $t8, 0x1
/* 031C */ and    $t1, $t0, $s3
/* 0320 */ sb     $t9, 0x62($s0)
/* 0324 */ sh     $t1, 0x58($s0)
/* 0328 */ lw     $s0, 0x54($s2)
/* 032C */ lb     $t2, 0x62($s0)
/* 0330 */ addiu  $t3, $t2, 0x1
/* 0334 */ sb     $t3, 0x62($s0)
/* 0338 */ lh     $t4, 0x44($s1)
.L33C:
/* 033C */ addiu  $at, $zero, 0x1
/* 0340 */ or     $s1, $zero, $zero
/* 0344 */ bne    $t4, $at, .L364
/* 0348 */ nop
/* 034C */ lw     $t9, GOT_func_8002394C($gp)
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x38($sp)
/* 035C */ b      .L364
/* 0360 */ or     $s1, $v0, $zero
.L364:
/* 0364 */ bnel   $s1, $zero, .L2AC
/* 0368 */ lwc1   $f4, 0xC($s2)
/* 036C */ b      .L8C4
/* 0370 */ lw     $ra, 0x3C($sp)
.L374:
/* 0374 */ lw     $t9, GOT_func_80023914($gp)
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x38($sp)
/* 0384 */ beqz   $v0, .L8C0
/* 0388 */ or     $s1, $v0, $zero
/* 038C */ lw     $at, GOT_ro($gp)
/* 0390 */ lwc1   $f4, 0x18($s2)
/* 0394 */ lw     $t9, GOT_func_8002AD3C($gp)
/* 0398 */ lwc1   $f0, %lo(ro_A8)($at)
/* 039C */ lw     $at, GOT_bss($gp)
/* 03A0 */ lw     $a1, GOT_bss($gp)
/* 03A4 */ addiu  $t5, $sp, 0x64
/* 03A8 */ lwc1   $f6, %lo(bss_0)($at)
/* 03AC */ lw     $at, GOT_bss($gp)
/* 03B0 */ or     $a0, $v0, $zero
/* 03B4 */ sub.s  $f8, $f4, $f6
/* 03B8 */ addiu  $a2, $sp, 0x74
/* 03BC */ addiu  $a3, $sp, 0x68
/* 03C0 */ addiu  $a1, $a1, %lo(bss_0)
/* 03C4 */ mul.s  $f10, $f8, $f0
/* 03C8 */ add.s  $f4, $f10, $f6
/* 03CC */ lwc1   $f10, %lo(bss_4)($at)
/* 03D0 */ lw     $at, GOT_bss($gp)
/* 03D4 */ swc1   $f4, 0x74($sp)
/* 03D8 */ lwc1   $f8, 0x1C($s2)
/* 03DC */ sub.s  $f6, $f8, $f10
/* 03E0 */ mul.s  $f4, $f6, $f0
/* 03E4 */ add.s  $f8, $f4, $f10
/* 03E8 */ lwc1   $f4, %lo(bss_8)($at)
/* 03EC */ swc1   $f8, 0x78($sp)
/* 03F0 */ lwc1   $f6, 0x20($s2)
/* 03F4 */ sub.s  $f10, $f6, $f4
/* 03F8 */ mul.s  $f8, $f10, $f0
/* 03FC */ add.s  $f6, $f8, $f4
/* 0400 */ swc1   $f6, 0x7C($sp)
/* 0404 */ lwc1   $f10, 0x18($s2)
/* 0408 */ swc1   $f10, 0x68($sp)
/* 040C */ lwc1   $f8, 0x1C($s2)
/* 0410 */ swc1   $f8, 0x6C($sp)
/* 0414 */ lwc1   $f4, 0x20($s2)
/* 0418 */ sw     $t5, 0x10($sp)
/* 041C */ jalr   $t9
/* 0420 */ swc1   $f4, 0x70($sp)
/* 0424 */ sll    $t6, $v0, 24
/* 0428 */ sra    $t7, $t6, 24
/* 042C */ beqz   $t7, .L45C
/* 0430 */ lw     $gp, 0x38($sp)
/* 0434 */ lw     $t9, GOT_func_8002635C($gp)
/* 0438 */ or     $a0, $s1, $zero
/* 043C */ or     $a1, $s2, $zero
/* 0440 */ addiu  $a2, $zero, 0x8
/* 0444 */ addiu  $a3, $zero, 0x1
/* 0448 */ jalr   $t9
/* 044C */ sw     $zero, 0x10($sp)
/* 0450 */ lw     $gp, 0x38($sp)
/* 0454 */ addiu  $t8, $zero, 0xFF
/* 0458 */ sw     $t8, 0xDC($s2)
.L45C:
/* 045C */ lwc1   $f6, 0x18($s2)
/* 0460 */ lw     $at, GOT_bss($gp)
/* 0464 */ swc1   $f6, %lo(bss_0)($at)
/* 0468 */ lwc1   $f10, 0x1C($s2)
/* 046C */ lw     $at, GOT_bss($gp)
/* 0470 */ swc1   $f10, %lo(bss_4)($at)
/* 0474 */ lwc1   $f8, 0x20($s2)
/* 0478 */ lw     $at, GOT_bss($gp)
/* 047C */ b      .L8C0
/* 0480 */ swc1   $f8, %lo(bss_8)($at)
.L484:
/* 0484 */ lw     $t9, GOT_func_80023914($gp)
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ lw     $t9, 0x68($v0)
/* 0494 */ lw     $gp, 0x38($sp)
/* 0498 */ or     $s1, $v0, $zero
/* 049C */ lw     $t0, 0x0($t9)
/* 04A0 */ or     $a0, $v0, $zero
/* 04A4 */ lw     $t9, 0xD8($t0)
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ lw     $gp, 0x38($sp)
/* 04B4 */ beqz   $s1, .L8C0
/* 04B8 */ or     $s3, $v0, $zero
/* 04BC */ beql   $v0, $zero, .L8C4
/* 04C0 */ lw     $ra, 0x3C($sp)
/* 04C4 */ lw     $at, GOT_ro($gp)
/* 04C8 */ lwc1   $f4, 0x18($s2)
/* 04CC */ lw     $t9, GOT_func_8002AD3C($gp)
/* 04D0 */ lwc1   $f0, %lo(ro_AC)($at)
/* 04D4 */ lw     $at, GOT_bss($gp)
/* 04D8 */ lw     $a1, GOT_bss($gp)
/* 04DC */ addiu  $t1, $sp, 0x64
/* 04E0 */ lwc1   $f6, %lo(bss_0)($at)
/* 04E4 */ lw     $at, GOT_bss($gp)
/* 04E8 */ or     $a0, $v0, $zero
/* 04EC */ sub.s  $f10, $f4, $f6
/* 04F0 */ addiu  $a2, $sp, 0x74
/* 04F4 */ addiu  $a3, $sp, 0x68
/* 04F8 */ addiu  $a1, $a1, %lo(bss_0)
/* 04FC */ mul.s  $f8, $f10, $f0
/* 0500 */ add.s  $f4, $f8, $f6
/* 0504 */ lwc1   $f8, %lo(bss_4)($at)
/* 0508 */ lw     $at, GOT_bss($gp)
/* 050C */ swc1   $f4, 0x74($sp)
/* 0510 */ lwc1   $f10, 0x1C($s2)
/* 0514 */ sub.s  $f6, $f10, $f8
/* 0518 */ mul.s  $f4, $f6, $f0
/* 051C */ add.s  $f10, $f4, $f8
/* 0520 */ lwc1   $f4, %lo(bss_8)($at)
/* 0524 */ swc1   $f10, 0x78($sp)
/* 0528 */ lwc1   $f6, 0x20($s2)
/* 052C */ sub.s  $f8, $f6, $f4
/* 0530 */ mul.s  $f10, $f8, $f0
/* 0534 */ add.s  $f6, $f10, $f4
/* 0538 */ swc1   $f6, 0x7C($sp)
/* 053C */ lwc1   $f8, 0x18($s2)
/* 0540 */ swc1   $f8, 0x68($sp)
/* 0544 */ lwc1   $f10, 0x1C($s2)
/* 0548 */ swc1   $f10, 0x6C($sp)
/* 054C */ lwc1   $f4, 0x20($s2)
/* 0550 */ sw     $t1, 0x10($sp)
/* 0554 */ jalr   $t9
/* 0558 */ swc1   $f4, 0x70($sp)
/* 055C */ sll    $t2, $v0, 24
/* 0560 */ sra    $t3, $t2, 24
/* 0564 */ beqz   $t3, .L594
/* 0568 */ lw     $gp, 0x38($sp)
/* 056C */ lw     $t9, GOT_func_8002635C($gp)
/* 0570 */ or     $a0, $s3, $zero
/* 0574 */ or     $a1, $s2, $zero
/* 0578 */ addiu  $a2, $zero, 0x8
/* 057C */ addiu  $a3, $zero, 0x1
/* 0580 */ jalr   $t9
/* 0584 */ sw     $zero, 0x10($sp)
/* 0588 */ lw     $gp, 0x38($sp)
/* 058C */ addiu  $t4, $zero, 0xFF
/* 0590 */ sw     $t4, 0xDC($s2)
.L594:
/* 0594 */ lwc1   $f6, 0x18($s2)
/* 0598 */ lw     $at, GOT_bss($gp)
/* 059C */ swc1   $f6, %lo(bss_0)($at)
/* 05A0 */ lwc1   $f8, 0x1C($s2)
/* 05A4 */ lw     $at, GOT_bss($gp)
/* 05A8 */ swc1   $f8, %lo(bss_4)($at)
/* 05AC */ lwc1   $f10, 0x20($s2)
/* 05B0 */ lw     $at, GOT_bss($gp)
/* 05B4 */ b      .L8C0
/* 05B8 */ swc1   $f10, %lo(bss_8)($at)
.L5BC:
/* 05BC */ lw     $t9, GOT_func_8003234C($gp)
/* 05C0 */ lw     $a0, 0xDC($s2)
/* 05C4 */ jalr   $t9
/* 05C8 */ nop
/* 05CC */ bnez   $v0, .L8C0
/* 05D0 */ lw     $gp, 0x38($sp)
/* 05D4 */ b      .L8C4
/* 05D8 */ lw     $ra, 0x3C($sp)
.L5DC:
/* 05DC */ lw     $s3, 0xDC($s2)
/* 05E0 */ lw     $s0, 0x54($s2)
/* 05E4 */ or     $v1, $zero, $zero
/* 05E8 */ lw     $a1, 0x54($s3)
/* 05EC */ addiu  $s3, $zero, -0x2
/* 05F0 */ lb     $v0, 0x62($a1)
/* 05F4 */ or     $s1, $a1, $zero
/* 05F8 */ blezl  $v0, .L8C4
/* 05FC */ lw     $ra, 0x3C($sp)
.L600:
/* 0600 */ lw     $t5, 0x6C($s1)
/* 0604 */ bnel   $s2, $t5, .L644
/* 0608 */ addiu  $v1, $v1, 0x1
/* 060C */ lh     $t6, 0x58($s0)
/* 0610 */ or     $a0, $s2, $zero
/* 0614 */ and    $t7, $t6, $s3
/* 0618 */ sh     $t7, 0x58($s0)
/* 061C */ lw     $t9, GOT_func_80022338($gp)
/* 0620 */ sw     $a1, 0x84($sp)
/* 0624 */ sw     $v1, 0x5C($sp)
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ lw     $a1, 0x84($sp)
/* 0634 */ lw     $gp, 0x38($sp)
/* 0638 */ lw     $v1, 0x5C($sp)
/* 063C */ lb     $v0, 0x62($a1)
/* 0640 */ addiu  $v1, $v1, 0x1
.L644:
/* 0644 */ slt    $at, $v1, $v0
/* 0648 */ bnez   $at, .L600
/* 064C */ addiu  $s1, $s1, 0x4
/* 0650 */ b      .L8C4
/* 0654 */ lw     $ra, 0x3C($sp)
.L658:
/* 0658 */ lw     $t0, GOT_D_8008C950($gp)
/* 065C */ lw     $t8, 0xE0($s2)
/* 0660 */ lw     $s0, 0x54($s2)
/* 0664 */ lbu    $t0, 0x0($t0)
/* 0668 */ subu   $t9, $t8, $t0
/* 066C */ sw     $t9, 0xE0($s2)
/* 0670 */ lw     $t1, 0x48($s0)
/* 0674 */ beql   $t1, $zero, .L684
/* 0678 */ lw     $s3, 0xDC($s2)
/* 067C */ sh     $zero, 0x58($s0)
/* 0680 */ lw     $s3, 0xDC($s2)
.L684:
/* 0684 */ beqz   $s3, .L810
/* 0688 */ nop
/* 068C */ lw     $t9, GOT_func_8003234C($gp)
/* 0690 */ or     $a0, $s3, $zero
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ beqz   $v0, .L8C0
/* 06A0 */ lw     $gp, 0x38($sp)
/* 06A4 */ lwc1   $f0, 0xC($s2)
/* 06A8 */ lwc1   $f4, 0xC($s3)
/* 06AC */ lui    $at, 0x4240
/* 06B0 */ mtc1   $at, $f18
/* 06B4 */ sub.s  $f2, $f4, $f0
/* 06B8 */ lw     $v0, GOT_D_8008C958($gp)
/* 06BC */ lwc1   $f16, 0x14($s2)
/* 06C0 */ lwc1   $f6, 0x14($s3)
/* 06C4 */ div.s  $f8, $f2, $f18
/* 06C8 */ lwc1   $f10, 0x0($v0)
/* 06CC */ sub.s  $f14, $f6, $f16
/* 06D0 */ mul.s  $f4, $f8, $f10
/* 06D4 */ div.s  $f8, $f14, $f18
/* 06D8 */ add.s  $f6, $f0, $f4
/* 06DC */ swc1   $f6, 0xC($s2)
/* 06E0 */ lwc1   $f10, 0x0($v0)
/* 06E4 */ mul.s  $f4, $f8, $f10
/* 06E8 */ add.s  $f6, $f16, $f4
/* 06EC */ swc1   $f6, 0x14($s2)
/* 06F0 */ lwc1   $f10, 0x0($s1)
/* 06F4 */ lwc1   $f8, 0xC($s3)
/* 06F8 */ lwc1   $f6, 0x4($s1)
/* 06FC */ lwc1   $f4, 0x14($s3)
/* 0700 */ sub.s  $f2, $f8, $f10
/* 0704 */ lw     $t9, GOT_sqrtf($gp)
/* 0708 */ sub.s  $f14, $f4, $f6
/* 070C */ mul.s  $f8, $f2, $f2
/* 0710 */ nop
/* 0714 */ mul.s  $f10, $f14, $f14
/* 0718 */ jalr   $t9
/* 071C */ add.s  $f12, $f8, $f10
/* 0720 */ lui    $at, 0x4120
/* 0724 */ mtc1   $at, $f4
/* 0728 */ lwc1   $f6, 0xC($s2)
/* 072C */ lwc1   $f8, 0x0($s1)
/* 0730 */ add.s  $f16, $f0, $f4
/* 0734 */ lwc1   $f4, 0x4($s1)
/* 0738 */ lwc1   $f10, 0x14($s2)
/* 073C */ sub.s  $f2, $f6, $f8
/* 0740 */ lw     $gp, 0x38($sp)
/* 0744 */ swc1   $f16, 0x90($sp)
/* 0748 */ sub.s  $f14, $f10, $f4
/* 074C */ mul.s  $f6, $f2, $f2
/* 0750 */ lw     $t9, GOT_sqrtf($gp)
/* 0754 */ swc1   $f2, 0x9C($sp)
/* 0758 */ mul.s  $f8, $f14, $f14
/* 075C */ swc1   $f14, 0x94($sp)
/* 0760 */ jalr   $t9
/* 0764 */ add.s  $f12, $f6, $f8
/* 0768 */ lwc1   $f16, 0x90($sp)
/* 076C */ lw     $gp, 0x38($sp)
/* 0770 */ lwc1   $f2, 0x9C($sp)
/* 0774 */ c.lt.s $f16, $f0
/* 0778 */ lwc1   $f14, 0x94($sp)
/* 077C */ bc1f   .L7A8
/* 0780 */ nop
/* 0784 */ div.s  $f12, $f16, $f0
/* 0788 */ lwc1   $f10, 0x0($s1)
/* 078C */ mul.s  $f2, $f2, $f12
/* 0790 */ add.s  $f4, $f10, $f2
/* 0794 */ mul.s  $f14, $f14, $f12
/* 0798 */ swc1   $f4, 0xC($s2)
/* 079C */ lwc1   $f6, 0x4($s1)
/* 07A0 */ add.s  $f8, $f6, $f14
/* 07A4 */ swc1   $f8, 0x14($s2)
.L7A8:
/* 07A8 */ lw     $s0, GOT_gDLL_partfx($gp)
/* 07AC */ addiu  $t2, $zero, -0x1
/* 07B0 */ sw     $t2, 0x10($sp)
/* 07B4 */ lw     $t3, 0x0($s0)
/* 07B8 */ sw     $zero, 0x14($sp)
/* 07BC */ or     $a0, $s2, $zero
/* 07C0 */ lw     $t4, 0x0($t3)
/* 07C4 */ addiu  $a1, $zero, 0x25
/* 07C8 */ or     $a2, $zero, $zero
/* 07CC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 07D0 */ or     $a3, $zero, $zero
/* 07D4 */ jalr   $t9
/* 07D8 */ nop
/* 07DC */ lw     $t6, 0x0($s0)
/* 07E0 */ addiu  $t5, $zero, -0x1
/* 07E4 */ sw     $t5, 0x10($sp)
/* 07E8 */ sw     $zero, 0x14($sp)
/* 07EC */ lw     $t7, 0x0($t6)
/* 07F0 */ lw     $gp, 0x38($sp)
/* 07F4 */ or     $a0, $s2, $zero
/* 07F8 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 07FC */ addiu  $a1, $zero, 0x56
/* 0800 */ or     $a2, $zero, $zero
/* 0804 */ jalr   $t9
/* 0808 */ or     $a3, $zero, $zero
/* 080C */ lw     $gp, 0x38($sp)
.L810:
/* 0810 */ lw     $t9, GOT_func_80057F1C($gp)
/* 0814 */ lw     $a1, 0xC($s2)
/* 0818 */ lw     $a2, 0x10($s2)
/* 081C */ lw     $a3, 0x14($s2)
/* 0820 */ addiu  $t8, $sp, 0x54
/* 0824 */ sw     $t8, 0x10($sp)
/* 0828 */ sw     $zero, 0x18($sp)
/* 082C */ sw     $zero, 0x14($sp)
/* 0830 */ jalr   $t9
/* 0834 */ or     $a0, $s2, $zero
/* 0838 */ sll    $a1, $v0, 24
/* 083C */ sll    $a0, $v0, 24
/* 0840 */ sra    $t0, $a1, 24
/* 0844 */ sra    $t1, $a0, 24
/* 0848 */ or     $a1, $t0, $zero
/* 084C */ lw     $gp, 0x38($sp)
/* 0850 */ or     $v1, $zero, $zero
/* 0854 */ blez   $t1, .L8C0
/* 0858 */ or     $a0, $t1, $zero
/* 085C */ lui    $at, 0x41A0
/* 0860 */ mtc1   $at, $f12
/* 0864 */ nop
/* 0868 */ lw     $t2, 0x54($sp)
.L86C:
/* 086C */ sll    $t3, $v1, 2
/* 0870 */ lwc1   $f2, 0x10($s2)
/* 0874 */ addu   $t4, $t2, $t3
/* 0878 */ lw     $t5, 0x0($t4)
/* 087C */ add.s  $f10, $f2, $f12
/* 0880 */ lwc1   $f0, 0x0($t5)
/* 0884 */ c.lt.s $f0, $f10
/* 0888 */ nop
/* 088C */ bc1fl  .L8B4
/* 0890 */ addiu  $v1, $v1, 0x1
/* 0894 */ sub.s  $f4, $f2, $f12
/* 0898 */ c.lt.s $f4, $f0
/* 089C */ nop
/* 08A0 */ bc1fl  .L8B4
/* 08A4 */ addiu  $v1, $v1, 0x1
/* 08A8 */ swc1   $f0, 0x10($s2)
/* 08AC */ or     $v1, $a0, $zero
/* 08B0 */ addiu  $v1, $v1, 0x1
.L8B4:
/* 08B4 */ slt    $at, $v1, $a1
/* 08B8 */ bnel   $at, $zero, .L86C
/* 08BC */ lw     $t2, 0x54($sp)
.L8C0:
/* 08C0 */ lw     $ra, 0x3C($sp)
.L8C4:
/* 08C4 */ lw     $s0, 0x28($sp)
/* 08C8 */ lw     $s1, 0x2C($sp)
/* 08CC */ lw     $s2, 0x30($sp)
/* 08D0 */ lw     $s3, 0x34($sp)
/* 08D4 */ jr     $ra
/* 08D8 */ addiu  $sp, $sp, 0xA8

# export 2
glabel InvHit_update
/* 08DC */ sw     $a0, 0x0($sp)
/* 08E0 */ jr     $ra
/* 08E4 */ nop

# export 3
glabel InvHit_print
/* 08E8 */ lui    $gp, 0x0
/* 08EC */ ori    $gp, $gp, 0x0
/* 08F0 */ nop
/* 08F4 */ addiu  $sp, $sp, -0x28
/* 08F8 */ sw     $ra, 0x24($sp)
/* 08FC */ sw     $gp, 0x20($sp)
/* 0900 */ lw     $t9, GOT_func_80035000($gp)
/* 0904 */ lw     $t6, 0x38($sp)
/* 0908 */ lui    $at, 0x3F80
/* 090C */ mtc1   $at, $f18
/* 0910 */ sw     $t6, 0x10($sp)
/* 0914 */ jalr   $t9
/* 0918 */ swc1   $f18, 0x14($sp)
/* 091C */ lw     $gp, 0x20($sp)
/* 0920 */ lw     $ra, 0x24($sp)
/* 0924 */ addiu  $sp, $sp, 0x28
/* 0928 */ jr     $ra
/* 092C */ nop

# export 4
glabel InvHit_free
/* 0930 */ lui    $gp, 0x0
/* 0934 */ ori    $gp, $gp, 0x0
/* 0938 */ nop
/* 093C */ addiu  $sp, $sp, -0x20
/* 0940 */ sw     $ra, 0x1C($sp)
/* 0944 */ sw     $gp, 0x18($sp)
/* 0948 */ sw     $a1, 0x24($sp)
/* 094C */ lw     $v0, 0xB8($a0)
/* 0950 */ addiu  $at, $zero, 0x4
/* 0954 */ lbu    $t6, 0x8($v0)
/* 0958 */ bnel   $t6, $at, .L980
/* 095C */ lw     $ra, 0x1C($sp)
/* 0960 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 0964 */ lw     $t7, 0x0($t7)
/* 0968 */ lw     $t8, 0x0($t7)
/* 096C */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lw     $gp, 0x18($sp)
/* 097C */ lw     $ra, 0x1C($sp)
.L980:
/* 0980 */ addiu  $sp, $sp, 0x20
/* 0984 */ jr     $ra
/* 0988 */ nop

# export 5
glabel InvHit_getModelFlags
/* 098C */ sw     $a0, 0x0($sp)
/* 0990 */ or     $v0, $zero, $zero
/* 0994 */ jr     $ra
/* 0998 */ nop

# export 6
glabel InvHit_getStateSize
/* 099C */ sw     $a0, 0x0($sp)
/* 09A0 */ sw     $a1, 0x4($sp)
/* 09A4 */ addiu  $v0, $zero, 0xC
/* 09A8 */ jr     $ra
/* 09AC */ nop

dll_rodata
ro_0:
    .asciz "OBJ_InvHit: warning INVHIT_TYPE_FULL, t0 deleted\n"
    .balign 4
    .asciz "OBJ_InvHit: warning INVHIT_TYPE_FULL, t0 deleted\n"
    .balign 4
jtbl_68:
    .gpword .L70
    .gpword .L130
    .gpword .L17C
    .gpword .LC8
    .gpword .L1AC
    .gpword .LD8
    .gpword .L7C
    .gpword .LE8
jtbl_88:
    .gpword .L28C
    .gpword .L5BC
    .gpword .L8C0
    .gpword .L374
    .gpword .L658
    .gpword .L484
    .gpword .L8C0
    .gpword .L5DC
ro_A8:
    .word 0x3F8CCCCD  # 1.1f
ro_AC:
    .word 0x3F8CCCCD  # 1.1f

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x8
