# DLL 17 (id 0x11): unk
# text 0xB920, rodata 0xA40, data 0xB0, bss 0x40
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   dll17_ctor
dll_dtor   dll17_dtor
dll_export dll17_func_398  # 0
dll_export dll17_func_D74  # 1
dll_export dll17_func_3A0  # 2
dll_header_end

dll_got
got_import dllFree, 0x10
got_import D_8008C958, 0x14
got_import D_8008C950, 0x18
got_import func_80016110, 0x1C
got_import dllLoad, 0x20
got_import func_800155C4, 0x24
got_import D_8008C9B4, 0x28
got_import func_80015DAC, 0x2C
got_import func_80060B20, 0x30
got_import func_80015584, 0x34
dll_gp_relocs
    .word dll17_ctor
    .word dll17_dtor
    .word dll17_func_3A0
    .word dll17_func_D74
dll_data_relocs
dll_got_end

dll_text

glabel dll17_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $zero, 0x13
/* 0018 */ addiu  $v1, $v1, %lo(bss_18)
.L1C:
/* 001C */ addiu  $v0, $v0, -0x1
/* 0020 */ sll    $t6, $v0, 24
/* 0024 */ sra    $v0, $t6, 24
/* 0028 */ sll    $t8, $v0, 1
/* 002C */ addu   $t9, $v1, $t8
/* 0030 */ bnez   $v0, .L1C
/* 0034 */ sh     $zero, 0x0($t9)
/* 0038 */ lw     $at, GOT_data($gp)
/* 003C */ sb     $zero, %lo(data_0)($at)
/* 0040 */ jr     $ra
/* 0044 */ nop

glabel dll17_dtor
/* 0048 */ lui    $gp, 0x0
/* 004C */ ori    $gp, $gp, 0x0
/* 0050 */ nop
/* 0054 */ addiu  $sp, $sp, -0x20
/* 0058 */ sw     $ra, 0x1C($sp)
/* 005C */ sw     $gp, 0x18($sp)
/* 0060 */ sw     $a0, 0x20($sp)
/* 0064 */ lw     $v1, GOT_bss($gp)
/* 0068 */ addiu  $v0, $zero, 0x13
/* 006C */ addiu  $v1, $v1, %lo(bss_18)
.L70:
/* 0070 */ addiu  $v0, $v0, -0x1
/* 0074 */ sll    $t6, $v0, 24
/* 0078 */ sra    $v0, $t6, 24
/* 007C */ sll    $t8, $v0, 1
/* 0080 */ addu   $t9, $v1, $t8
/* 0084 */ bnez   $v0, .L70
/* 0088 */ sh     $zero, 0x0($t9)
/* 008C */ lw     $a0, GOT_data($gp)
/* 0090 */ lw     $a0, %lo(data_4)($a0)
/* 0094 */ beqz   $a0, .LAC
/* 0098 */ nop
/* 009C */ lw     $t9, GOT_dllFree($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x18($sp)
.LAC:
/* 00AC */ lw     $a0, GOT_data($gp)
/* 00B0 */ lw     $at, GOT_data($gp)
/* 00B4 */ lw     $a0, %lo(data_8)($a0)
/* 00B8 */ sw     $zero, %lo(data_4)($at)
/* 00BC */ beqz   $a0, .LD4
/* 00C0 */ nop
/* 00C4 */ lw     $t9, GOT_dllFree($gp)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x18($sp)
.LD4:
/* 00D4 */ lw     $a0, GOT_data($gp)
/* 00D8 */ lw     $at, GOT_data($gp)
/* 00DC */ lw     $a0, %lo(data_C)($a0)
/* 00E0 */ sw     $zero, %lo(data_8)($at)
/* 00E4 */ beqz   $a0, .LFC
/* 00E8 */ nop
/* 00EC */ lw     $t9, GOT_dllFree($gp)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $gp, 0x18($sp)
.LFC:
/* 00FC */ lw     $a0, GOT_data($gp)
/* 0100 */ lw     $at, GOT_data($gp)
/* 0104 */ lw     $a0, %lo(data_10)($a0)
/* 0108 */ sw     $zero, %lo(data_C)($at)
/* 010C */ beqz   $a0, .L124
/* 0110 */ nop
/* 0114 */ lw     $t9, GOT_dllFree($gp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x18($sp)
.L124:
/* 0124 */ lw     $a0, GOT_data($gp)
/* 0128 */ lw     $at, GOT_data($gp)
/* 012C */ lw     $a0, %lo(data_14)($a0)
/* 0130 */ sw     $zero, %lo(data_10)($at)
/* 0134 */ beqz   $a0, .L14C
/* 0138 */ nop
/* 013C */ lw     $t9, GOT_dllFree($gp)
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x18($sp)
.L14C:
/* 014C */ lw     $a0, GOT_data($gp)
/* 0150 */ lw     $at, GOT_data($gp)
/* 0154 */ lw     $a0, %lo(data_18)($a0)
/* 0158 */ sw     $zero, %lo(data_14)($at)
/* 015C */ beqz   $a0, .L174
/* 0160 */ nop
/* 0164 */ lw     $t9, GOT_dllFree($gp)
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ lw     $gp, 0x18($sp)
.L174:
/* 0174 */ lw     $a0, GOT_data($gp)
/* 0178 */ lw     $at, GOT_data($gp)
/* 017C */ lw     $a0, %lo(data_1C)($a0)
/* 0180 */ sw     $zero, %lo(data_18)($at)
/* 0184 */ beqz   $a0, .L19C
/* 0188 */ nop
/* 018C */ lw     $t9, GOT_dllFree($gp)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x18($sp)
.L19C:
/* 019C */ lw     $a0, GOT_data($gp)
/* 01A0 */ lw     $at, GOT_data($gp)
/* 01A4 */ lw     $a0, %lo(data_20)($a0)
/* 01A8 */ sw     $zero, %lo(data_1C)($at)
/* 01AC */ beqz   $a0, .L1C4
/* 01B0 */ nop
/* 01B4 */ lw     $t9, GOT_dllFree($gp)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x18($sp)
.L1C4:
/* 01C4 */ lw     $a0, GOT_data($gp)
/* 01C8 */ lw     $at, GOT_data($gp)
/* 01CC */ lw     $a0, %lo(data_24)($a0)
/* 01D0 */ sw     $zero, %lo(data_20)($at)
/* 01D4 */ beqz   $a0, .L1EC
/* 01D8 */ nop
/* 01DC */ lw     $t9, GOT_dllFree($gp)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x18($sp)
.L1EC:
/* 01EC */ lw     $a0, GOT_data($gp)
/* 01F0 */ lw     $at, GOT_data($gp)
/* 01F4 */ lw     $a0, %lo(data_28)($a0)
/* 01F8 */ sw     $zero, %lo(data_24)($at)
/* 01FC */ beqz   $a0, .L214
/* 0200 */ nop
/* 0204 */ lw     $t9, GOT_dllFree($gp)
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x18($sp)
.L214:
/* 0214 */ lw     $a0, GOT_data($gp)
/* 0218 */ lw     $at, GOT_data($gp)
/* 021C */ lw     $a0, %lo(data_2C)($a0)
/* 0220 */ sw     $zero, %lo(data_28)($at)
/* 0224 */ beqz   $a0, .L23C
/* 0228 */ nop
/* 022C */ lw     $t9, GOT_dllFree($gp)
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x18($sp)
.L23C:
/* 023C */ lw     $a0, GOT_data($gp)
/* 0240 */ lw     $at, GOT_data($gp)
/* 0244 */ lw     $a0, %lo(data_30)($a0)
/* 0248 */ sw     $zero, %lo(data_2C)($at)
/* 024C */ beqz   $a0, .L264
/* 0250 */ nop
/* 0254 */ lw     $t9, GOT_dllFree($gp)
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x18($sp)
.L264:
/* 0264 */ lw     $a0, GOT_data($gp)
/* 0268 */ lw     $at, GOT_data($gp)
/* 026C */ lw     $a0, %lo(data_34)($a0)
/* 0270 */ sw     $zero, %lo(data_30)($at)
/* 0274 */ beqz   $a0, .L28C
/* 0278 */ nop
/* 027C */ lw     $t9, GOT_dllFree($gp)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $gp, 0x18($sp)
.L28C:
/* 028C */ lw     $a0, GOT_data($gp)
/* 0290 */ lw     $at, GOT_data($gp)
/* 0294 */ lw     $a0, %lo(data_38)($a0)
/* 0298 */ sw     $zero, %lo(data_34)($at)
/* 029C */ beqz   $a0, .L2B4
/* 02A0 */ nop
/* 02A4 */ lw     $t9, GOT_dllFree($gp)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x18($sp)
.L2B4:
/* 02B4 */ lw     $a0, GOT_data($gp)
/* 02B8 */ lw     $at, GOT_data($gp)
/* 02BC */ lw     $a0, %lo(data_3C)($a0)
/* 02C0 */ sw     $zero, %lo(data_38)($at)
/* 02C4 */ beqz   $a0, .L2DC
/* 02C8 */ nop
/* 02CC */ lw     $t9, GOT_dllFree($gp)
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x18($sp)
.L2DC:
/* 02DC */ lw     $a0, GOT_data($gp)
/* 02E0 */ lw     $at, GOT_data($gp)
/* 02E4 */ lw     $a0, %lo(data_40)($a0)
/* 02E8 */ sw     $zero, %lo(data_3C)($at)
/* 02EC */ beqz   $a0, .L304
/* 02F0 */ nop
/* 02F4 */ lw     $t9, GOT_dllFree($gp)
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $gp, 0x18($sp)
.L304:
/* 0304 */ lw     $a0, GOT_data($gp)
/* 0308 */ lw     $at, GOT_data($gp)
/* 030C */ lw     $a0, %lo(data_44)($a0)
/* 0310 */ sw     $zero, %lo(data_40)($at)
/* 0314 */ beqz   $a0, .L32C
/* 0318 */ nop
/* 031C */ lw     $t9, GOT_dllFree($gp)
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ lw     $gp, 0x18($sp)
.L32C:
/* 032C */ lw     $a0, GOT_data($gp)
/* 0330 */ lw     $at, GOT_data($gp)
/* 0334 */ lw     $a0, %lo(data_48)($a0)
/* 0338 */ sw     $zero, %lo(data_44)($at)
/* 033C */ beqz   $a0, .L354
/* 0340 */ nop
/* 0344 */ lw     $t9, GOT_dllFree($gp)
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x18($sp)
.L354:
/* 0354 */ lw     $a0, GOT_data($gp)
/* 0358 */ lw     $at, GOT_data($gp)
/* 035C */ lw     $a0, %lo(data_4C)($a0)
/* 0360 */ sw     $zero, %lo(data_48)($at)
/* 0364 */ beqz   $a0, .L37C
/* 0368 */ nop
/* 036C */ lw     $t9, GOT_dllFree($gp)
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x18($sp)
.L37C:
/* 037C */ lw     $at, GOT_data($gp)
/* 0380 */ lw     $ra, 0x1C($sp)
/* 0384 */ sw     $zero, %lo(data_4C)($at)
/* 0388 */ lw     $at, GOT_data($gp)
/* 038C */ sb     $zero, %lo(data_0)($at)
/* 0390 */ jr     $ra
/* 0394 */ addiu  $sp, $sp, 0x20

# export 0
glabel dll17_func_398
/* 0398 */ jr     $ra
/* 039C */ nop

# export 2
glabel dll17_func_3A0
/* 03A0 */ lui    $gp, 0x0
/* 03A4 */ ori    $gp, $gp, 0x0
/* 03A8 */ nop
/* 03AC */ lw     $v0, GOT_data($gp)
/* 03B0 */ addiu  $sp, $sp, -0x20
/* 03B4 */ lui    $at, 0x3F80
/* 03B8 */ mtc1   $at, $f2
/* 03BC */ sw     $ra, 0x1C($sp)
/* 03C0 */ sw     $gp, 0x18($sp)
/* 03C4 */ sw     $a0, 0x20($sp)
/* 03C8 */ addiu  $v0, $v0, %lo(data_98)
/* 03CC */ lw     $at, GOT_D_8008C958($gp)
/* 03D0 */ lwc1   $f8, 0x0($v0)
/* 03D4 */ lwc1   $f4, 0x0($at)
/* 03D8 */ lw     $at, GOT_ro($gp)
/* 03DC */ lwc1   $f6, %lo(ro_C)($at)
/* 03E0 */ mul.s  $f0, $f4, $f6
/* 03E4 */ add.s  $f10, $f8, $f0
/* 03E8 */ swc1   $f10, 0x0($v0)
/* 03EC */ lwc1   $f16, 0x0($v0)
/* 03F0 */ c.lt.s $f2, $f16
/* 03F4 */ nop
/* 03F8 */ bc1f   .L40C
/* 03FC */ nop
/* 0400 */ lw     $at, GOT_ro($gp)
/* 0404 */ lwc1   $f18, %lo(ro_10)($at)
/* 0408 */ swc1   $f18, 0x0($v0)
.L40C:
/* 040C */ lw     $v0, GOT_data($gp)
/* 0410 */ addiu  $v0, $v0, %lo(data_9C)
/* 0414 */ lwc1   $f4, 0x0($v0)
/* 0418 */ add.s  $f6, $f4, $f0
/* 041C */ swc1   $f6, 0x0($v0)
/* 0420 */ lwc1   $f8, 0x0($v0)
/* 0424 */ c.lt.s $f2, $f8
/* 0428 */ nop
/* 042C */ bc1f   .L440
/* 0430 */ nop
/* 0434 */ lw     $at, GOT_ro($gp)
/* 0438 */ lwc1   $f10, %lo(ro_14)($at)
/* 043C */ swc1   $f10, 0x0($v0)
.L440:
/* 0440 */ lw     $t7, GOT_D_8008C950($gp)
/* 0444 */ lw     $v1, GOT_data($gp)
/* 0448 */ ori    $at, $zero, 0x8000
/* 044C */ lbu    $t7, 0x0($t7)
/* 0450 */ addiu  $v1, $v1, %lo(data_A0)
/* 0454 */ lw     $t6, 0x0($v1)
/* 0458 */ sll    $t8, $t7, 2
/* 045C */ subu   $t8, $t8, $t7
/* 0460 */ sll    $t8, $t8, 3
/* 0464 */ addu   $t8, $t8, $t7
/* 0468 */ sll    $t8, $t8, 2
/* 046C */ addu   $v0, $t6, $t8
/* 0470 */ slt    $at, $v0, $at
/* 0474 */ bnez   $at, .L484
/* 0478 */ sw     $v0, 0x0($v1)
/* 047C */ sw     $zero, 0x0($v1)
/* 0480 */ or     $v0, $zero, $zero
.L484:
/* 0484 */ lw     $t9, GOT_func_80016110($gp)
/* 0488 */ sll    $a0, $v0, 16
/* 048C */ sra    $t0, $a0, 16
/* 0490 */ jalr   $t9
/* 0494 */ or     $a0, $t0, $zero
/* 0498 */ lw     $gp, 0x18($sp)
/* 049C */ lw     $t2, GOT_D_8008C950($gp)
/* 04A0 */ lw     $v1, GOT_data($gp)
/* 04A4 */ lw     $at, GOT_data($gp)
/* 04A8 */ lbu    $t2, 0x0($t2)
/* 04AC */ addiu  $v1, $v1, %lo(data_A4)
/* 04B0 */ swc1   $f0, %lo(data_AC)($at)
/* 04B4 */ sll    $t3, $t2, 2
/* 04B8 */ subu   $t3, $t3, $t2
/* 04BC */ lw     $t1, 0x0($v1)
/* 04C0 */ sll    $t3, $t3, 3
/* 04C4 */ addu   $t3, $t3, $t2
/* 04C8 */ sll    $t3, $t3, 1
/* 04CC */ ori    $at, $zero, 0x8000
/* 04D0 */ addu   $v0, $t1, $t3
/* 04D4 */ slt    $at, $v0, $at
/* 04D8 */ bnez   $at, .L4E8
/* 04DC */ sw     $v0, 0x0($v1)
/* 04E0 */ sw     $zero, 0x0($v1)
/* 04E4 */ or     $v0, $zero, $zero
.L4E8:
/* 04E8 */ lw     $t9, GOT_func_80016110($gp)
/* 04EC */ sll    $a0, $v0, 16
/* 04F0 */ sra    $t5, $a0, 16
/* 04F4 */ jalr   $t9
/* 04F8 */ or     $a0, $t5, $zero
/* 04FC */ lw     $gp, 0x18($sp)
/* 0500 */ lw     $v0, GOT_bss($gp)
/* 0504 */ lw     $at, GOT_data($gp)
/* 0508 */ addiu  $v0, $v0, %lo(bss_18)
/* 050C */ swc1   $f0, %lo(data_A8)($at)
/* 0510 */ lh     $v1, 0x0($v0)
/* 0514 */ beql   $v1, $zero, .L584
/* 0518 */ lh     $v1, 0x2($v0)
/* 051C */ lw     $t7, GOT_D_8008C950($gp)
/* 0520 */ lbu    $t7, 0x0($t7)
/* 0524 */ subu   $t6, $v1, $t7
/* 0528 */ sh     $t6, 0x0($v0)
/* 052C */ lh     $t8, 0x0($v0)
/* 0530 */ bgtzl  $t8, .L584
/* 0534 */ lh     $v1, 0x2($v0)
/* 0538 */ lw     $a0, GOT_data($gp)
/* 053C */ lw     $a0, %lo(data_4)($a0)
/* 0540 */ beqz   $a0, .L560
/* 0544 */ nop
/* 0548 */ lw     $t9, GOT_dllFree($gp)
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x18($sp)
/* 0558 */ lw     $v0, GOT_bss($gp)
/* 055C */ addiu  $v0, $v0, %lo(bss_18)
.L560:
/* 0560 */ lw     $a1, GOT_data($gp)
/* 0564 */ lw     $at, GOT_data($gp)
/* 0568 */ addiu  $a1, $a1, %lo(data_0)
/* 056C */ sw     $zero, %lo(data_4)($at)
/* 0570 */ lb     $t9, 0x0($a1)
/* 0574 */ sh     $zero, 0x0($v0)
/* 0578 */ addiu  $t0, $t9, -0x1
/* 057C */ sb     $t0, 0x0($a1)
/* 0580 */ lh     $v1, 0x2($v0)
.L584:
/* 0584 */ lw     $a1, GOT_data($gp)
/* 0588 */ beqz   $v1, .L5F4
/* 058C */ addiu  $a1, $a1, %lo(data_0)
/* 0590 */ lw     $t2, GOT_D_8008C950($gp)
/* 0594 */ lbu    $t2, 0x0($t2)
/* 0598 */ subu   $t1, $v1, $t2
/* 059C */ sh     $t1, 0x2($v0)
/* 05A0 */ lh     $t3, 0x2($v0)
/* 05A4 */ bgtzl  $t3, .L5F8
/* 05A8 */ lh     $v1, 0x4($v0)
/* 05AC */ lw     $a0, GOT_data($gp)
/* 05B0 */ lw     $a0, %lo(data_8)($a0)
/* 05B4 */ beqz   $a0, .L5DC
/* 05B8 */ nop
/* 05BC */ lw     $t9, GOT_dllFree($gp)
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ lw     $gp, 0x18($sp)
/* 05CC */ lw     $v0, GOT_bss($gp)
/* 05D0 */ lw     $a1, GOT_data($gp)
/* 05D4 */ addiu  $v0, $v0, %lo(bss_18)
/* 05D8 */ addiu  $a1, $a1, %lo(data_0)
.L5DC:
/* 05DC */ lw     $at, GOT_data($gp)
/* 05E0 */ sw     $zero, %lo(data_8)($at)
/* 05E4 */ lb     $t4, 0x0($a1)
/* 05E8 */ sh     $zero, 0x2($v0)
/* 05EC */ addiu  $t5, $t4, -0x1
/* 05F0 */ sb     $t5, 0x0($a1)
.L5F4:
/* 05F4 */ lh     $v1, 0x4($v0)
.L5F8:
/* 05F8 */ beql   $v1, $zero, .L668
/* 05FC */ lh     $v1, 0x6($v0)
/* 0600 */ lw     $t7, GOT_D_8008C950($gp)
/* 0604 */ lbu    $t7, 0x0($t7)
/* 0608 */ subu   $t6, $v1, $t7
/* 060C */ sh     $t6, 0x4($v0)
/* 0610 */ lh     $t8, 0x4($v0)
/* 0614 */ bgtzl  $t8, .L668
/* 0618 */ lh     $v1, 0x6($v0)
/* 061C */ lw     $a0, GOT_data($gp)
/* 0620 */ lw     $a0, %lo(data_C)($a0)
/* 0624 */ beqz   $a0, .L64C
/* 0628 */ nop
/* 062C */ lw     $t9, GOT_dllFree($gp)
/* 0630 */ jalr   $t9
/* 0634 */ nop
/* 0638 */ lw     $gp, 0x18($sp)
/* 063C */ lw     $v0, GOT_bss($gp)
/* 0640 */ lw     $a1, GOT_data($gp)
/* 0644 */ addiu  $v0, $v0, %lo(bss_18)
/* 0648 */ addiu  $a1, $a1, %lo(data_0)
.L64C:
/* 064C */ lw     $at, GOT_data($gp)
/* 0650 */ sw     $zero, %lo(data_C)($at)
/* 0654 */ lb     $t9, 0x0($a1)
/* 0658 */ sh     $zero, 0x4($v0)
/* 065C */ addiu  $t0, $t9, -0x1
/* 0660 */ sb     $t0, 0x0($a1)
/* 0664 */ lh     $v1, 0x6($v0)
.L668:
/* 0668 */ beql   $v1, $zero, .L6D8
/* 066C */ lh     $v1, 0x8($v0)
/* 0670 */ lw     $t2, GOT_D_8008C950($gp)
/* 0674 */ lbu    $t2, 0x0($t2)
/* 0678 */ subu   $t1, $v1, $t2
/* 067C */ sh     $t1, 0x6($v0)
/* 0680 */ lh     $t3, 0x6($v0)
/* 0684 */ bgtzl  $t3, .L6D8
/* 0688 */ lh     $v1, 0x8($v0)
/* 068C */ lw     $a0, GOT_data($gp)
/* 0690 */ lw     $a0, %lo(data_10)($a0)
/* 0694 */ beqz   $a0, .L6BC
/* 0698 */ nop
/* 069C */ lw     $t9, GOT_dllFree($gp)
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ lw     $gp, 0x18($sp)
/* 06AC */ lw     $v0, GOT_bss($gp)
/* 06B0 */ lw     $a1, GOT_data($gp)
/* 06B4 */ addiu  $v0, $v0, %lo(bss_18)
/* 06B8 */ addiu  $a1, $a1, %lo(data_0)
.L6BC:
/* 06BC */ lw     $at, GOT_data($gp)
/* 06C0 */ sw     $zero, %lo(data_10)($at)
/* 06C4 */ lb     $t4, 0x0($a1)
/* 06C8 */ sh     $zero, 0x6($v0)
/* 06CC */ addiu  $t5, $t4, -0x1
/* 06D0 */ sb     $t5, 0x0($a1)
/* 06D4 */ lh     $v1, 0x8($v0)
.L6D8:
/* 06D8 */ beql   $v1, $zero, .L748
/* 06DC */ lh     $v1, 0xA($v0)
/* 06E0 */ lw     $t7, GOT_D_8008C950($gp)
/* 06E4 */ lbu    $t7, 0x0($t7)
/* 06E8 */ subu   $t6, $v1, $t7
/* 06EC */ sh     $t6, 0x8($v0)
/* 06F0 */ lh     $t8, 0x8($v0)
/* 06F4 */ bgtzl  $t8, .L748
/* 06F8 */ lh     $v1, 0xA($v0)
/* 06FC */ lw     $a0, GOT_data($gp)
/* 0700 */ lw     $a0, %lo(data_14)($a0)
/* 0704 */ beqz   $a0, .L72C
/* 0708 */ nop
/* 070C */ lw     $t9, GOT_dllFree($gp)
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x18($sp)
/* 071C */ lw     $v0, GOT_bss($gp)
/* 0720 */ lw     $a1, GOT_data($gp)
/* 0724 */ addiu  $v0, $v0, %lo(bss_18)
/* 0728 */ addiu  $a1, $a1, %lo(data_0)
.L72C:
/* 072C */ lw     $at, GOT_data($gp)
/* 0730 */ sw     $zero, %lo(data_14)($at)
/* 0734 */ lb     $t9, 0x0($a1)
/* 0738 */ sh     $zero, 0x8($v0)
/* 073C */ addiu  $t0, $t9, -0x1
/* 0740 */ sb     $t0, 0x0($a1)
/* 0744 */ lh     $v1, 0xA($v0)
.L748:
/* 0748 */ beql   $v1, $zero, .L7B8
/* 074C */ lh     $v1, 0x20($v0)
/* 0750 */ lw     $t2, GOT_D_8008C950($gp)
/* 0754 */ lbu    $t2, 0x0($t2)
/* 0758 */ subu   $t1, $v1, $t2
/* 075C */ sh     $t1, 0xA($v0)
/* 0760 */ lh     $t3, 0xA($v0)
/* 0764 */ bgtzl  $t3, .L7B8
/* 0768 */ lh     $v1, 0x20($v0)
/* 076C */ lw     $a0, GOT_data($gp)
/* 0770 */ lw     $a0, %lo(data_18)($a0)
/* 0774 */ beqz   $a0, .L79C
/* 0778 */ nop
/* 077C */ lw     $t9, GOT_dllFree($gp)
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lw     $gp, 0x18($sp)
/* 078C */ lw     $v0, GOT_bss($gp)
/* 0790 */ lw     $a1, GOT_data($gp)
/* 0794 */ addiu  $v0, $v0, %lo(bss_18)
/* 0798 */ addiu  $a1, $a1, %lo(data_0)
.L79C:
/* 079C */ lw     $at, GOT_data($gp)
/* 07A0 */ sw     $zero, %lo(data_18)($at)
/* 07A4 */ lb     $t4, 0x0($a1)
/* 07A8 */ sh     $zero, 0xA($v0)
/* 07AC */ addiu  $t5, $t4, -0x1
/* 07B0 */ sb     $t5, 0x0($a1)
/* 07B4 */ lh     $v1, 0x20($v0)
.L7B8:
/* 07B8 */ beql   $v1, $zero, .L828
/* 07BC */ lh     $v1, 0xC($v0)
/* 07C0 */ lw     $t7, GOT_D_8008C950($gp)
/* 07C4 */ lbu    $t7, 0x0($t7)
/* 07C8 */ subu   $t6, $v1, $t7
/* 07CC */ sh     $t6, 0x20($v0)
/* 07D0 */ lh     $t8, 0x20($v0)
/* 07D4 */ bgtzl  $t8, .L828
/* 07D8 */ lh     $v1, 0xC($v0)
/* 07DC */ lw     $a0, GOT_data($gp)
/* 07E0 */ lw     $a0, %lo(data_1C)($a0)
/* 07E4 */ beqz   $a0, .L80C
/* 07E8 */ nop
/* 07EC */ lw     $t9, GOT_dllFree($gp)
/* 07F0 */ jalr   $t9
/* 07F4 */ nop
/* 07F8 */ lw     $gp, 0x18($sp)
/* 07FC */ lw     $v0, GOT_bss($gp)
/* 0800 */ lw     $a1, GOT_data($gp)
/* 0804 */ addiu  $v0, $v0, %lo(bss_18)
/* 0808 */ addiu  $a1, $a1, %lo(data_0)
.L80C:
/* 080C */ lw     $at, GOT_data($gp)
/* 0810 */ sw     $zero, %lo(data_1C)($at)
/* 0814 */ lb     $t9, 0x0($a1)
/* 0818 */ sh     $zero, 0x20($v0)
/* 081C */ addiu  $t0, $t9, -0x1
/* 0820 */ sb     $t0, 0x0($a1)
/* 0824 */ lh     $v1, 0xC($v0)
.L828:
/* 0828 */ beql   $v1, $zero, .L898
/* 082C */ lh     $v1, 0xE($v0)
/* 0830 */ lw     $t2, GOT_D_8008C950($gp)
/* 0834 */ lbu    $t2, 0x0($t2)
/* 0838 */ subu   $t1, $v1, $t2
/* 083C */ sh     $t1, 0xC($v0)
/* 0840 */ lh     $t3, 0xC($v0)
/* 0844 */ bgtzl  $t3, .L898
/* 0848 */ lh     $v1, 0xE($v0)
/* 084C */ lw     $a0, GOT_data($gp)
/* 0850 */ lw     $a0, %lo(data_20)($a0)
/* 0854 */ beqz   $a0, .L87C
/* 0858 */ nop
/* 085C */ lw     $t9, GOT_dllFree($gp)
/* 0860 */ jalr   $t9
/* 0864 */ nop
/* 0868 */ lw     $gp, 0x18($sp)
/* 086C */ lw     $v0, GOT_bss($gp)
/* 0870 */ lw     $a1, GOT_data($gp)
/* 0874 */ addiu  $v0, $v0, %lo(bss_18)
/* 0878 */ addiu  $a1, $a1, %lo(data_0)
.L87C:
/* 087C */ lw     $at, GOT_data($gp)
/* 0880 */ sw     $zero, %lo(data_20)($at)
/* 0884 */ lb     $t4, 0x0($a1)
/* 0888 */ sh     $zero, 0xC($v0)
/* 088C */ addiu  $t5, $t4, -0x1
/* 0890 */ sb     $t5, 0x0($a1)
/* 0894 */ lh     $v1, 0xE($v0)
.L898:
/* 0898 */ beql   $v1, $zero, .L908
/* 089C */ lh     $v1, 0x10($v0)
/* 08A0 */ lw     $t7, GOT_D_8008C950($gp)
/* 08A4 */ lbu    $t7, 0x0($t7)
/* 08A8 */ subu   $t6, $v1, $t7
/* 08AC */ sh     $t6, 0xE($v0)
/* 08B0 */ lh     $t8, 0xE($v0)
/* 08B4 */ bgtzl  $t8, .L908
/* 08B8 */ lh     $v1, 0x10($v0)
/* 08BC */ lw     $a0, GOT_data($gp)
/* 08C0 */ lw     $a0, %lo(data_24)($a0)
/* 08C4 */ beqz   $a0, .L8EC
/* 08C8 */ nop
/* 08CC */ lw     $t9, GOT_dllFree($gp)
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ lw     $gp, 0x18($sp)
/* 08DC */ lw     $v0, GOT_bss($gp)
/* 08E0 */ lw     $a1, GOT_data($gp)
/* 08E4 */ addiu  $v0, $v0, %lo(bss_18)
/* 08E8 */ addiu  $a1, $a1, %lo(data_0)
.L8EC:
/* 08EC */ lw     $at, GOT_data($gp)
/* 08F0 */ sw     $zero, %lo(data_24)($at)
/* 08F4 */ lb     $t9, 0x0($a1)
/* 08F8 */ sh     $zero, 0xE($v0)
/* 08FC */ addiu  $t0, $t9, -0x1
/* 0900 */ sb     $t0, 0x0($a1)
/* 0904 */ lh     $v1, 0x10($v0)
.L908:
/* 0908 */ beql   $v1, $zero, .L978
/* 090C */ lh     $v1, 0x12($v0)
/* 0910 */ lw     $t2, GOT_D_8008C950($gp)
/* 0914 */ lbu    $t2, 0x0($t2)
/* 0918 */ subu   $t1, $v1, $t2
/* 091C */ sh     $t1, 0x10($v0)
/* 0920 */ lh     $t3, 0x10($v0)
/* 0924 */ bgtzl  $t3, .L978
/* 0928 */ lh     $v1, 0x12($v0)
/* 092C */ lw     $a0, GOT_data($gp)
/* 0930 */ lw     $a0, %lo(data_28)($a0)
/* 0934 */ beqz   $a0, .L95C
/* 0938 */ nop
/* 093C */ lw     $t9, GOT_dllFree($gp)
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $gp, 0x18($sp)
/* 094C */ lw     $v0, GOT_bss($gp)
/* 0950 */ lw     $a1, GOT_data($gp)
/* 0954 */ addiu  $v0, $v0, %lo(bss_18)
/* 0958 */ addiu  $a1, $a1, %lo(data_0)
.L95C:
/* 095C */ lw     $at, GOT_data($gp)
/* 0960 */ sw     $zero, %lo(data_28)($at)
/* 0964 */ lb     $t4, 0x0($a1)
/* 0968 */ sh     $zero, 0x10($v0)
/* 096C */ addiu  $t5, $t4, -0x1
/* 0970 */ sb     $t5, 0x0($a1)
/* 0974 */ lh     $v1, 0x12($v0)
.L978:
/* 0978 */ beql   $v1, $zero, .L9E8
/* 097C */ lh     $v1, 0x14($v0)
/* 0980 */ lw     $t7, GOT_D_8008C950($gp)
/* 0984 */ lbu    $t7, 0x0($t7)
/* 0988 */ subu   $t6, $v1, $t7
/* 098C */ sh     $t6, 0x12($v0)
/* 0990 */ lh     $t8, 0x12($v0)
/* 0994 */ bgtzl  $t8, .L9E8
/* 0998 */ lh     $v1, 0x14($v0)
/* 099C */ lw     $a0, GOT_data($gp)
/* 09A0 */ lw     $a0, %lo(data_2C)($a0)
/* 09A4 */ beqz   $a0, .L9CC
/* 09A8 */ nop
/* 09AC */ lw     $t9, GOT_dllFree($gp)
/* 09B0 */ jalr   $t9
/* 09B4 */ nop
/* 09B8 */ lw     $gp, 0x18($sp)
/* 09BC */ lw     $v0, GOT_bss($gp)
/* 09C0 */ lw     $a1, GOT_data($gp)
/* 09C4 */ addiu  $v0, $v0, %lo(bss_18)
/* 09C8 */ addiu  $a1, $a1, %lo(data_0)
.L9CC:
/* 09CC */ lw     $at, GOT_data($gp)
/* 09D0 */ sw     $zero, %lo(data_2C)($at)
/* 09D4 */ lb     $t9, 0x0($a1)
/* 09D8 */ sh     $zero, 0x12($v0)
/* 09DC */ addiu  $t0, $t9, -0x1
/* 09E0 */ sb     $t0, 0x0($a1)
/* 09E4 */ lh     $v1, 0x14($v0)
.L9E8:
/* 09E8 */ beql   $v1, $zero, .LA58
/* 09EC */ lh     $v1, 0x16($v0)
/* 09F0 */ lw     $t2, GOT_D_8008C950($gp)
/* 09F4 */ lbu    $t2, 0x0($t2)
/* 09F8 */ subu   $t1, $v1, $t2
/* 09FC */ sh     $t1, 0x14($v0)
/* 0A00 */ lh     $t3, 0x14($v0)
/* 0A04 */ bgtzl  $t3, .LA58
/* 0A08 */ lh     $v1, 0x16($v0)
/* 0A0C */ lw     $a0, GOT_data($gp)
/* 0A10 */ lw     $a0, %lo(data_30)($a0)
/* 0A14 */ beqz   $a0, .LA3C
/* 0A18 */ nop
/* 0A1C */ lw     $t9, GOT_dllFree($gp)
/* 0A20 */ jalr   $t9
/* 0A24 */ nop
/* 0A28 */ lw     $gp, 0x18($sp)
/* 0A2C */ lw     $v0, GOT_bss($gp)
/* 0A30 */ lw     $a1, GOT_data($gp)
/* 0A34 */ addiu  $v0, $v0, %lo(bss_18)
/* 0A38 */ addiu  $a1, $a1, %lo(data_0)
.LA3C:
/* 0A3C */ lw     $at, GOT_data($gp)
/* 0A40 */ sw     $zero, %lo(data_30)($at)
/* 0A44 */ lb     $t4, 0x0($a1)
/* 0A48 */ sh     $zero, 0x14($v0)
/* 0A4C */ addiu  $t5, $t4, -0x1
/* 0A50 */ sb     $t5, 0x0($a1)
/* 0A54 */ lh     $v1, 0x16($v0)
.LA58:
/* 0A58 */ beql   $v1, $zero, .LAC8
/* 0A5C */ lh     $v1, 0x18($v0)
/* 0A60 */ lw     $t7, GOT_D_8008C950($gp)
/* 0A64 */ lbu    $t7, 0x0($t7)
/* 0A68 */ subu   $t6, $v1, $t7
/* 0A6C */ sh     $t6, 0x16($v0)
/* 0A70 */ lh     $t8, 0x16($v0)
/* 0A74 */ bgtzl  $t8, .LAC8
/* 0A78 */ lh     $v1, 0x18($v0)
/* 0A7C */ lw     $a0, GOT_data($gp)
/* 0A80 */ lw     $a0, %lo(data_34)($a0)
/* 0A84 */ beqz   $a0, .LAAC
/* 0A88 */ nop
/* 0A8C */ lw     $t9, GOT_dllFree($gp)
/* 0A90 */ jalr   $t9
/* 0A94 */ nop
/* 0A98 */ lw     $gp, 0x18($sp)
/* 0A9C */ lw     $v0, GOT_bss($gp)
/* 0AA0 */ lw     $a1, GOT_data($gp)
/* 0AA4 */ addiu  $v0, $v0, %lo(bss_18)
/* 0AA8 */ addiu  $a1, $a1, %lo(data_0)
.LAAC:
/* 0AAC */ lw     $at, GOT_data($gp)
/* 0AB0 */ sw     $zero, %lo(data_34)($at)
/* 0AB4 */ lb     $t9, 0x0($a1)
/* 0AB8 */ sh     $zero, 0x16($v0)
/* 0ABC */ addiu  $t0, $t9, -0x1
/* 0AC0 */ sb     $t0, 0x0($a1)
/* 0AC4 */ lh     $v1, 0x18($v0)
.LAC8:
/* 0AC8 */ beql   $v1, $zero, .LB38
/* 0ACC */ lh     $v1, 0x1A($v0)
/* 0AD0 */ lw     $t2, GOT_D_8008C950($gp)
/* 0AD4 */ lbu    $t2, 0x0($t2)
/* 0AD8 */ subu   $t1, $v1, $t2
/* 0ADC */ sh     $t1, 0x18($v0)
/* 0AE0 */ lh     $t3, 0x18($v0)
/* 0AE4 */ bgtzl  $t3, .LB38
/* 0AE8 */ lh     $v1, 0x1A($v0)
/* 0AEC */ lw     $a0, GOT_data($gp)
/* 0AF0 */ lw     $a0, %lo(data_38)($a0)
/* 0AF4 */ beqz   $a0, .LB1C
/* 0AF8 */ nop
/* 0AFC */ lw     $t9, GOT_dllFree($gp)
/* 0B00 */ jalr   $t9
/* 0B04 */ nop
/* 0B08 */ lw     $gp, 0x18($sp)
/* 0B0C */ lw     $v0, GOT_bss($gp)
/* 0B10 */ lw     $a1, GOT_data($gp)
/* 0B14 */ addiu  $v0, $v0, %lo(bss_18)
/* 0B18 */ addiu  $a1, $a1, %lo(data_0)
.LB1C:
/* 0B1C */ lw     $at, GOT_data($gp)
/* 0B20 */ sw     $zero, %lo(data_38)($at)
/* 0B24 */ lb     $t4, 0x0($a1)
/* 0B28 */ sh     $zero, 0x18($v0)
/* 0B2C */ addiu  $t5, $t4, -0x1
/* 0B30 */ sb     $t5, 0x0($a1)
/* 0B34 */ lh     $v1, 0x1A($v0)
.LB38:
/* 0B38 */ beql   $v1, $zero, .LBA8
/* 0B3C */ lh     $v1, 0x1C($v0)
/* 0B40 */ lw     $t7, GOT_D_8008C950($gp)
/* 0B44 */ lbu    $t7, 0x0($t7)
/* 0B48 */ subu   $t6, $v1, $t7
/* 0B4C */ sh     $t6, 0x1A($v0)
/* 0B50 */ lh     $t8, 0x1A($v0)
/* 0B54 */ bgtzl  $t8, .LBA8
/* 0B58 */ lh     $v1, 0x1C($v0)
/* 0B5C */ lw     $a0, GOT_data($gp)
/* 0B60 */ lw     $a0, %lo(data_3C)($a0)
/* 0B64 */ beqz   $a0, .LB8C
/* 0B68 */ nop
/* 0B6C */ lw     $t9, GOT_dllFree($gp)
/* 0B70 */ jalr   $t9
/* 0B74 */ nop
/* 0B78 */ lw     $gp, 0x18($sp)
/* 0B7C */ lw     $v0, GOT_bss($gp)
/* 0B80 */ lw     $a1, GOT_data($gp)
/* 0B84 */ addiu  $v0, $v0, %lo(bss_18)
/* 0B88 */ addiu  $a1, $a1, %lo(data_0)
.LB8C:
/* 0B8C */ lw     $at, GOT_data($gp)
/* 0B90 */ sw     $zero, %lo(data_3C)($at)
/* 0B94 */ lb     $t9, 0x0($a1)
/* 0B98 */ sh     $zero, 0x1A($v0)
/* 0B9C */ addiu  $t0, $t9, -0x1
/* 0BA0 */ sb     $t0, 0x0($a1)
/* 0BA4 */ lh     $v1, 0x1C($v0)
.LBA8:
/* 0BA8 */ beql   $v1, $zero, .LC18
/* 0BAC */ lh     $v1, 0x1E($v0)
/* 0BB0 */ lw     $t2, GOT_D_8008C950($gp)
/* 0BB4 */ lbu    $t2, 0x0($t2)
/* 0BB8 */ subu   $t1, $v1, $t2
/* 0BBC */ sh     $t1, 0x1C($v0)
/* 0BC0 */ lh     $t3, 0x1C($v0)
/* 0BC4 */ bgtzl  $t3, .LC18
/* 0BC8 */ lh     $v1, 0x1E($v0)
/* 0BCC */ lw     $a0, GOT_data($gp)
/* 0BD0 */ lw     $a0, %lo(data_40)($a0)
/* 0BD4 */ beqz   $a0, .LBFC
/* 0BD8 */ nop
/* 0BDC */ lw     $t9, GOT_dllFree($gp)
/* 0BE0 */ jalr   $t9
/* 0BE4 */ nop
/* 0BE8 */ lw     $gp, 0x18($sp)
/* 0BEC */ lw     $v0, GOT_bss($gp)
/* 0BF0 */ lw     $a1, GOT_data($gp)
/* 0BF4 */ addiu  $v0, $v0, %lo(bss_18)
/* 0BF8 */ addiu  $a1, $a1, %lo(data_0)
.LBFC:
/* 0BFC */ lw     $at, GOT_data($gp)
/* 0C00 */ sw     $zero, %lo(data_40)($at)
/* 0C04 */ lb     $t4, 0x0($a1)
/* 0C08 */ sh     $zero, 0x1C($v0)
/* 0C0C */ addiu  $t5, $t4, -0x1
/* 0C10 */ sb     $t5, 0x0($a1)
/* 0C14 */ lh     $v1, 0x1E($v0)
.LC18:
/* 0C18 */ beql   $v1, $zero, .LC88
/* 0C1C */ lh     $v1, 0x22($v0)
/* 0C20 */ lw     $t7, GOT_D_8008C950($gp)
/* 0C24 */ lbu    $t7, 0x0($t7)
/* 0C28 */ subu   $t6, $v1, $t7
/* 0C2C */ sh     $t6, 0x1E($v0)
/* 0C30 */ lh     $t8, 0x1E($v0)
/* 0C34 */ bgtzl  $t8, .LC88
/* 0C38 */ lh     $v1, 0x22($v0)
/* 0C3C */ lw     $a0, GOT_data($gp)
/* 0C40 */ lw     $a0, %lo(data_44)($a0)
/* 0C44 */ beqz   $a0, .LC6C
/* 0C48 */ nop
/* 0C4C */ lw     $t9, GOT_dllFree($gp)
/* 0C50 */ jalr   $t9
/* 0C54 */ nop
/* 0C58 */ lw     $gp, 0x18($sp)
/* 0C5C */ lw     $v0, GOT_bss($gp)
/* 0C60 */ lw     $a1, GOT_data($gp)
/* 0C64 */ addiu  $v0, $v0, %lo(bss_18)
/* 0C68 */ addiu  $a1, $a1, %lo(data_0)
.LC6C:
/* 0C6C */ lw     $at, GOT_data($gp)
/* 0C70 */ sw     $zero, %lo(data_44)($at)
/* 0C74 */ lb     $t9, 0x0($a1)
/* 0C78 */ sh     $zero, 0x1E($v0)
/* 0C7C */ addiu  $t0, $t9, -0x1
/* 0C80 */ sb     $t0, 0x0($a1)
/* 0C84 */ lh     $v1, 0x22($v0)
.LC88:
/* 0C88 */ beql   $v1, $zero, .LCF8
/* 0C8C */ lh     $v1, 0x24($v0)
/* 0C90 */ lw     $t2, GOT_D_8008C950($gp)
/* 0C94 */ lbu    $t2, 0x0($t2)
/* 0C98 */ subu   $t1, $v1, $t2
/* 0C9C */ sh     $t1, 0x22($v0)
/* 0CA0 */ lh     $t3, 0x22($v0)
/* 0CA4 */ bgtzl  $t3, .LCF8
/* 0CA8 */ lh     $v1, 0x24($v0)
/* 0CAC */ lw     $a0, GOT_data($gp)
/* 0CB0 */ lw     $a0, %lo(data_48)($a0)
/* 0CB4 */ beqz   $a0, .LCDC
/* 0CB8 */ nop
/* 0CBC */ lw     $t9, GOT_dllFree($gp)
/* 0CC0 */ jalr   $t9
/* 0CC4 */ nop
/* 0CC8 */ lw     $gp, 0x18($sp)
/* 0CCC */ lw     $v0, GOT_bss($gp)
/* 0CD0 */ lw     $a1, GOT_data($gp)
/* 0CD4 */ addiu  $v0, $v0, %lo(bss_18)
/* 0CD8 */ addiu  $a1, $a1, %lo(data_0)
.LCDC:
/* 0CDC */ lw     $at, GOT_data($gp)
/* 0CE0 */ sw     $zero, %lo(data_48)($at)
/* 0CE4 */ lb     $t4, 0x0($a1)
/* 0CE8 */ sh     $zero, 0x22($v0)
/* 0CEC */ addiu  $t5, $t4, -0x1
/* 0CF0 */ sb     $t5, 0x0($a1)
/* 0CF4 */ lh     $v1, 0x24($v0)
.LCF8:
/* 0CF8 */ beql   $v1, $zero, .LD68
/* 0CFC */ lw     $ra, 0x1C($sp)
/* 0D00 */ lw     $t7, GOT_D_8008C950($gp)
/* 0D04 */ lbu    $t7, 0x0($t7)
/* 0D08 */ subu   $t6, $v1, $t7
/* 0D0C */ sh     $t6, 0x24($v0)
/* 0D10 */ lh     $t8, 0x24($v0)
/* 0D14 */ bgtzl  $t8, .LD68
/* 0D18 */ lw     $ra, 0x1C($sp)
/* 0D1C */ lw     $a0, GOT_data($gp)
/* 0D20 */ lw     $a0, %lo(data_4C)($a0)
/* 0D24 */ beqz   $a0, .LD4C
/* 0D28 */ nop
/* 0D2C */ lw     $t9, GOT_dllFree($gp)
/* 0D30 */ jalr   $t9
/* 0D34 */ nop
/* 0D38 */ lw     $gp, 0x18($sp)
/* 0D3C */ lw     $v0, GOT_bss($gp)
/* 0D40 */ lw     $a1, GOT_data($gp)
/* 0D44 */ addiu  $v0, $v0, %lo(bss_18)
/* 0D48 */ addiu  $a1, $a1, %lo(data_0)
.LD4C:
/* 0D4C */ lw     $at, GOT_data($gp)
/* 0D50 */ sw     $zero, %lo(data_4C)($at)
/* 0D54 */ lb     $t9, 0x0($a1)
/* 0D58 */ sh     $zero, 0x24($v0)
/* 0D5C */ addiu  $t0, $t9, -0x1
/* 0D60 */ sb     $t0, 0x0($a1)
/* 0D64 */ lw     $ra, 0x1C($sp)
.LD68:
/* 0D68 */ addiu  $sp, $sp, 0x20
/* 0D6C */ jr     $ra
/* 0D70 */ nop

# export 1
glabel dll17_func_D74
/* 0D74 */ lui    $gp, 0x0
/* 0D78 */ ori    $gp, $gp, 0x0
/* 0D7C */ nop
/* 0D80 */ addiu  $sp, $sp, -0xD0
/* 0D84 */ sw     $ra, 0x24($sp)
/* 0D88 */ sw     $gp, 0x20($sp)
/* 0D8C */ sw     $a0, 0xD0($sp)
/* 0D90 */ sw     $a1, 0xD4($sp)
/* 0D94 */ sw     $a2, 0xD8($sp)
/* 0D98 */ sw     $a3, 0xDC($sp)
/* 0D9C */ sw     $s0, 0x1C($sp)
/* 0DA0 */ lw     $t6, 0xD4($sp)
/* 0DA4 */ slti   $at, $t6, 0x384
/* 0DA8 */ bnez   $at, .LDB8
/* 0DAC */ slti   $at, $t6, 0x3B5
/* 0DB0 */ bnez   $at, .LDD0
/* 0DB4 */ nop
.LDB8:
/* 0DB8 */ lw     $t7, 0xD4($sp)
/* 0DBC */ slti   $at, $t7, 0x5DD
/* 0DC0 */ bnez   $at, .LE60
/* 0DC4 */ slti   $at, $t7, 0x641
/* 0DC8 */ beql   $at, $zero, .LE64
/* 0DCC */ lw     $t7, 0xD4($sp)
.LDD0:
/* 0DD0 */ lw     $t9, GOT_bss($gp)
/* 0DD4 */ lw     $t0, GOT_data($gp)
/* 0DD8 */ addiu  $t8, $zero, 0x7D0
/* 0DDC */ addiu  $t9, $t9, %lo(bss_18)
/* 0DE0 */ sh     $t8, 0x0($t9)
/* 0DE4 */ lw     $t0, %lo(data_4)($t0)
/* 0DE8 */ bnez   $t0, .LE20
/* 0DEC */ nop
/* 0DF0 */ lw     $t1, GOT_data($gp)
/* 0DF4 */ lw     $t9, GOT_dllLoad($gp)
/* 0DF8 */ lw     $at, GOT_data($gp)
/* 0DFC */ lb     $t1, %lo(data_0)($t1)
/* 0E00 */ addiu  $a0, $zero, 0x22
/* 0E04 */ addiu  $a1, $zero, 0x2
/* 0E08 */ addiu  $t2, $t1, 0x1
/* 0E0C */ jalr   $t9
/* 0E10 */ sb     $t2, %lo(data_0)($at)
/* 0E14 */ lw     $gp, 0x20($sp)
/* 0E18 */ lw     $at, GOT_data($gp)
/* 0E1C */ sw     $v0, %lo(data_4)($at)
.LE20:
/* 0E20 */ lw     $t5, GOT_data($gp)
/* 0E24 */ lb     $t3, 0xE3($sp)
/* 0E28 */ lw     $t4, 0xE4($sp)
/* 0E2C */ lw     $t5, %lo(data_4)($t5)
/* 0E30 */ sw     $t3, 0x10($sp)
/* 0E34 */ sw     $t4, 0x14($sp)
/* 0E38 */ lw     $t6, 0x0($t5)
/* 0E3C */ lw     $a0, 0xD0($sp)
/* 0E40 */ lw     $a1, 0xD4($sp)
/* 0E44 */ lw     $t9, 0x8($t6)
/* 0E48 */ lw     $a2, 0xD8($sp)
/* 0E4C */ lw     $a3, 0xDC($sp)
/* 0E50 */ jalr   $t9
/* 0E54 */ nop
/* 0E58 */ b      .LB904
/* 0E5C */ lw     $gp, 0x20($sp)
.LE60:
/* 0E60 */ lw     $t7, 0xD4($sp)
.LE64:
/* 0E64 */ slti   $at, $t7, 0x258
/* 0E68 */ bnez   $at, .LF08
/* 0E6C */ slti   $at, $t7, 0x2BC
/* 0E70 */ beql   $at, $zero, .LF0C
/* 0E74 */ lw     $t7, 0xD4($sp)
/* 0E78 */ lw     $t0, GOT_bss($gp)
/* 0E7C */ lw     $t1, GOT_data($gp)
/* 0E80 */ addiu  $t8, $zero, 0x7D0
/* 0E84 */ addiu  $t0, $t0, %lo(bss_18)
/* 0E88 */ sh     $t8, 0x2($t0)
/* 0E8C */ lw     $t1, %lo(data_8)($t1)
/* 0E90 */ bnez   $t1, .LEC8
/* 0E94 */ nop
/* 0E98 */ lw     $t2, GOT_data($gp)
/* 0E9C */ lw     $t9, GOT_dllLoad($gp)
/* 0EA0 */ lw     $at, GOT_data($gp)
/* 0EA4 */ lb     $t2, %lo(data_0)($t2)
/* 0EA8 */ addiu  $a0, $zero, 0x23
/* 0EAC */ addiu  $a1, $zero, 0x2
/* 0EB0 */ addiu  $t3, $t2, 0x1
/* 0EB4 */ jalr   $t9
/* 0EB8 */ sb     $t3, %lo(data_0)($at)
/* 0EBC */ lw     $gp, 0x20($sp)
/* 0EC0 */ lw     $at, GOT_data($gp)
/* 0EC4 */ sw     $v0, %lo(data_8)($at)
.LEC8:
/* 0EC8 */ lw     $t6, GOT_data($gp)
/* 0ECC */ lb     $t4, 0xE3($sp)
/* 0ED0 */ lw     $t5, 0xE4($sp)
/* 0ED4 */ lw     $t6, %lo(data_8)($t6)
/* 0ED8 */ sw     $t4, 0x10($sp)
/* 0EDC */ sw     $t5, 0x14($sp)
/* 0EE0 */ lw     $t9, 0x0($t6)
/* 0EE4 */ lw     $a0, 0xD0($sp)
/* 0EE8 */ lw     $a1, 0xD4($sp)
/* 0EEC */ lw     $t9, 0x8($t9)
/* 0EF0 */ lw     $a2, 0xD8($sp)
/* 0EF4 */ lw     $a3, 0xDC($sp)
/* 0EF8 */ jalr   $t9
/* 0EFC */ nop
/* 0F00 */ b      .LB904
/* 0F04 */ lw     $gp, 0x20($sp)
.LF08:
/* 0F08 */ lw     $t7, 0xD4($sp)
.LF0C:
/* 0F0C */ slti   $at, $t7, 0x1F4
/* 0F10 */ bnez   $at, .LFB0
/* 0F14 */ slti   $at, $t7, 0x258
/* 0F18 */ beql   $at, $zero, .LFB4
/* 0F1C */ lw     $t7, 0xD4($sp)
/* 0F20 */ lw     $t0, GOT_bss($gp)
/* 0F24 */ lw     $t1, GOT_data($gp)
/* 0F28 */ addiu  $t8, $zero, 0x7D0
/* 0F2C */ addiu  $t0, $t0, %lo(bss_18)
/* 0F30 */ sh     $t8, 0x4($t0)
/* 0F34 */ lw     $t1, %lo(data_C)($t1)
/* 0F38 */ bnez   $t1, .LF70
/* 0F3C */ nop
/* 0F40 */ lw     $t2, GOT_data($gp)
/* 0F44 */ lw     $t9, GOT_dllLoad($gp)
/* 0F48 */ lw     $at, GOT_data($gp)
/* 0F4C */ lb     $t2, %lo(data_0)($t2)
/* 0F50 */ addiu  $a0, $zero, 0x24
/* 0F54 */ addiu  $a1, $zero, 0x2
/* 0F58 */ addiu  $t3, $t2, 0x1
/* 0F5C */ jalr   $t9
/* 0F60 */ sb     $t3, %lo(data_0)($at)
/* 0F64 */ lw     $gp, 0x20($sp)
/* 0F68 */ lw     $at, GOT_data($gp)
/* 0F6C */ sw     $v0, %lo(data_C)($at)
.LF70:
/* 0F70 */ lw     $t6, GOT_data($gp)
/* 0F74 */ lb     $t4, 0xE3($sp)
/* 0F78 */ lw     $t5, 0xE4($sp)
/* 0F7C */ lw     $t6, %lo(data_C)($t6)
/* 0F80 */ sw     $t4, 0x10($sp)
/* 0F84 */ sw     $t5, 0x14($sp)
/* 0F88 */ lw     $t9, 0x0($t6)
/* 0F8C */ lw     $a0, 0xD0($sp)
/* 0F90 */ lw     $a1, 0xD4($sp)
/* 0F94 */ lw     $t9, 0x8($t9)
/* 0F98 */ lw     $a2, 0xD8($sp)
/* 0F9C */ lw     $a3, 0xDC($sp)
/* 0FA0 */ jalr   $t9
/* 0FA4 */ nop
/* 0FA8 */ b      .LB904
/* 0FAC */ lw     $gp, 0x20($sp)
.LFB0:
/* 0FB0 */ lw     $t7, 0xD4($sp)
.LFB4:
/* 0FB4 */ slti   $at, $t7, 0x190
/* 0FB8 */ bnez   $at, .L1058
/* 0FBC */ slti   $at, $t7, 0x1F4
/* 0FC0 */ beql   $at, $zero, .L105C
/* 0FC4 */ lw     $t7, 0xD4($sp)
/* 0FC8 */ lw     $t0, GOT_bss($gp)
/* 0FCC */ lw     $t1, GOT_data($gp)
/* 0FD0 */ addiu  $t8, $zero, 0x7D0
/* 0FD4 */ addiu  $t0, $t0, %lo(bss_18)
/* 0FD8 */ sh     $t8, 0x6($t0)
/* 0FDC */ lw     $t1, %lo(data_10)($t1)
/* 0FE0 */ bnez   $t1, .L1018
/* 0FE4 */ nop
/* 0FE8 */ lw     $t2, GOT_data($gp)
/* 0FEC */ lw     $t9, GOT_dllLoad($gp)
/* 0FF0 */ lw     $at, GOT_data($gp)
/* 0FF4 */ lb     $t2, %lo(data_0)($t2)
/* 0FF8 */ addiu  $a0, $zero, 0x25
/* 0FFC */ addiu  $a1, $zero, 0x2
/* 1000 */ addiu  $t3, $t2, 0x1
/* 1004 */ jalr   $t9
/* 1008 */ sb     $t3, %lo(data_0)($at)
/* 100C */ lw     $gp, 0x20($sp)
/* 1010 */ lw     $at, GOT_data($gp)
/* 1014 */ sw     $v0, %lo(data_10)($at)
.L1018:
/* 1018 */ lw     $t6, GOT_data($gp)
/* 101C */ lb     $t4, 0xE3($sp)
/* 1020 */ lw     $t5, 0xE4($sp)
/* 1024 */ lw     $t6, %lo(data_10)($t6)
/* 1028 */ sw     $t4, 0x10($sp)
/* 102C */ sw     $t5, 0x14($sp)
/* 1030 */ lw     $t9, 0x0($t6)
/* 1034 */ lw     $a0, 0xD0($sp)
/* 1038 */ lw     $a1, 0xD4($sp)
/* 103C */ lw     $t9, 0x8($t9)
/* 1040 */ lw     $a2, 0xD8($sp)
/* 1044 */ lw     $a3, 0xDC($sp)
/* 1048 */ jalr   $t9
/* 104C */ nop
/* 1050 */ b      .LB904
/* 1054 */ lw     $gp, 0x20($sp)
.L1058:
/* 1058 */ lw     $t7, 0xD4($sp)
.L105C:
/* 105C */ slti   $at, $t7, 0xC8
/* 1060 */ bnez   $at, .L1100
/* 1064 */ slti   $at, $t7, 0x12C
/* 1068 */ beql   $at, $zero, .L1104
/* 106C */ lw     $t7, 0xD4($sp)
/* 1070 */ lw     $t0, GOT_bss($gp)
/* 1074 */ lw     $t1, GOT_data($gp)
/* 1078 */ addiu  $t8, $zero, 0x7D0
/* 107C */ addiu  $t0, $t0, %lo(bss_18)
/* 1080 */ sh     $t8, 0x8($t0)
/* 1084 */ lw     $t1, %lo(data_14)($t1)
/* 1088 */ bnez   $t1, .L10C0
/* 108C */ nop
/* 1090 */ lw     $t2, GOT_data($gp)
/* 1094 */ lw     $t9, GOT_dllLoad($gp)
/* 1098 */ lw     $at, GOT_data($gp)
/* 109C */ lb     $t2, %lo(data_0)($t2)
/* 10A0 */ addiu  $a0, $zero, 0x26
/* 10A4 */ addiu  $a1, $zero, 0x2
/* 10A8 */ addiu  $t3, $t2, 0x1
/* 10AC */ jalr   $t9
/* 10B0 */ sb     $t3, %lo(data_0)($at)
/* 10B4 */ lw     $gp, 0x20($sp)
/* 10B8 */ lw     $at, GOT_data($gp)
/* 10BC */ sw     $v0, %lo(data_14)($at)
.L10C0:
/* 10C0 */ lw     $t6, GOT_data($gp)
/* 10C4 */ lb     $t4, 0xE3($sp)
/* 10C8 */ lw     $t5, 0xE4($sp)
/* 10CC */ lw     $t6, %lo(data_14)($t6)
/* 10D0 */ sw     $t4, 0x10($sp)
/* 10D4 */ sw     $t5, 0x14($sp)
/* 10D8 */ lw     $t9, 0x0($t6)
/* 10DC */ lw     $a0, 0xD0($sp)
/* 10E0 */ lw     $a1, 0xD4($sp)
/* 10E4 */ lw     $t9, 0x8($t9)
/* 10E8 */ lw     $a2, 0xD8($sp)
/* 10EC */ lw     $a3, 0xDC($sp)
/* 10F0 */ jalr   $t9
/* 10F4 */ nop
/* 10F8 */ b      .LB904
/* 10FC */ lw     $gp, 0x20($sp)
.L1100:
/* 1100 */ lw     $t7, 0xD4($sp)
.L1104:
/* 1104 */ slti   $at, $t7, 0x41A
/* 1108 */ bnez   $at, .L11A8
/* 110C */ slti   $at, $t7, 0x44C
/* 1110 */ beql   $at, $zero, .L11AC
/* 1114 */ lw     $t7, 0xD4($sp)
/* 1118 */ lw     $t0, GOT_bss($gp)
/* 111C */ lw     $t1, GOT_data($gp)
/* 1120 */ addiu  $t8, $zero, 0x7D0
/* 1124 */ addiu  $t0, $t0, %lo(bss_18)
/* 1128 */ sh     $t8, 0xA($t0)
/* 112C */ lw     $t1, %lo(data_18)($t1)
/* 1130 */ bnez   $t1, .L1168
/* 1134 */ nop
/* 1138 */ lw     $t2, GOT_data($gp)
/* 113C */ lw     $t9, GOT_dllLoad($gp)
/* 1140 */ lw     $at, GOT_data($gp)
/* 1144 */ lb     $t2, %lo(data_0)($t2)
/* 1148 */ addiu  $a0, $zero, 0x27
/* 114C */ addiu  $a1, $zero, 0x2
/* 1150 */ addiu  $t3, $t2, 0x1
/* 1154 */ jalr   $t9
/* 1158 */ sb     $t3, %lo(data_0)($at)
/* 115C */ lw     $gp, 0x20($sp)
/* 1160 */ lw     $at, GOT_data($gp)
/* 1164 */ sw     $v0, %lo(data_18)($at)
.L1168:
/* 1168 */ lw     $t6, GOT_data($gp)
/* 116C */ lb     $t4, 0xE3($sp)
/* 1170 */ lw     $t5, 0xE4($sp)
/* 1174 */ lw     $t6, %lo(data_18)($t6)
/* 1178 */ sw     $t4, 0x10($sp)
/* 117C */ sw     $t5, 0x14($sp)
/* 1180 */ lw     $t9, 0x0($t6)
/* 1184 */ lw     $a0, 0xD0($sp)
/* 1188 */ lw     $a1, 0xD4($sp)
/* 118C */ lw     $t9, 0x8($t9)
/* 1190 */ lw     $a2, 0xD8($sp)
/* 1194 */ lw     $a3, 0xDC($sp)
/* 1198 */ jalr   $t9
/* 119C */ nop
/* 11A0 */ b      .LB904
/* 11A4 */ lw     $gp, 0x20($sp)
.L11A8:
/* 11A8 */ lw     $t7, 0xD4($sp)
.L11AC:
/* 11AC */ slti   $at, $t7, 0x73A
/* 11B0 */ bnez   $at, .L1250
/* 11B4 */ slti   $at, $t7, 0x76C
/* 11B8 */ beql   $at, $zero, .L1254
/* 11BC */ lw     $t7, 0xD4($sp)
/* 11C0 */ lw     $t0, GOT_bss($gp)
/* 11C4 */ lw     $t1, GOT_data($gp)
/* 11C8 */ addiu  $t8, $zero, 0x7D0
/* 11CC */ addiu  $t0, $t0, %lo(bss_18)
/* 11D0 */ sh     $t8, 0x20($t0)
/* 11D4 */ lw     $t1, %lo(data_1C)($t1)
/* 11D8 */ bnez   $t1, .L1210
/* 11DC */ nop
/* 11E0 */ lw     $t2, GOT_data($gp)
/* 11E4 */ lw     $t9, GOT_dllLoad($gp)
/* 11E8 */ lw     $at, GOT_data($gp)
/* 11EC */ lb     $t2, %lo(data_0)($t2)
/* 11F0 */ addiu  $a0, $zero, 0x32
/* 11F4 */ addiu  $a1, $zero, 0x2
/* 11F8 */ addiu  $t3, $t2, 0x1
/* 11FC */ jalr   $t9
/* 1200 */ sb     $t3, %lo(data_0)($at)
/* 1204 */ lw     $gp, 0x20($sp)
/* 1208 */ lw     $at, GOT_data($gp)
/* 120C */ sw     $v0, %lo(data_1C)($at)
.L1210:
/* 1210 */ lw     $t6, GOT_data($gp)
/* 1214 */ lb     $t4, 0xE3($sp)
/* 1218 */ lw     $t5, 0xE4($sp)
/* 121C */ lw     $t6, %lo(data_1C)($t6)
/* 1220 */ sw     $t4, 0x10($sp)
/* 1224 */ sw     $t5, 0x14($sp)
/* 1228 */ lw     $t9, 0x0($t6)
/* 122C */ lw     $a0, 0xD0($sp)
/* 1230 */ lw     $a1, 0xD4($sp)
/* 1234 */ lw     $t9, 0x8($t9)
/* 1238 */ lw     $a2, 0xD8($sp)
/* 123C */ lw     $a3, 0xDC($sp)
/* 1240 */ jalr   $t9
/* 1244 */ nop
/* 1248 */ b      .LB904
/* 124C */ lw     $gp, 0x20($sp)
.L1250:
/* 1250 */ lw     $t7, 0xD4($sp)
.L1254:
/* 1254 */ addiu  $at, $zero, 0x84
/* 1258 */ beq    $t7, $at, .L1278
/* 125C */ addiu  $at, $zero, 0x85
/* 1260 */ beq    $t7, $at, .L1278
/* 1264 */ slti   $at, $t7, 0x8A
/* 1268 */ bnez   $at, .L1308
/* 126C */ slti   $at, $t7, 0xC8
/* 1270 */ beql   $at, $zero, .L130C
/* 1274 */ lw     $t7, 0xD4($sp)
.L1278:
/* 1278 */ lw     $t0, GOT_bss($gp)
/* 127C */ lw     $t1, GOT_data($gp)
/* 1280 */ addiu  $t8, $zero, 0x7D0
/* 1284 */ addiu  $t0, $t0, %lo(bss_18)
/* 1288 */ sh     $t8, 0xC($t0)
/* 128C */ lw     $t1, %lo(data_20)($t1)
/* 1290 */ bnez   $t1, .L12C8
/* 1294 */ nop
/* 1298 */ lw     $t2, GOT_data($gp)
/* 129C */ lw     $t9, GOT_dllLoad($gp)
/* 12A0 */ lw     $at, GOT_data($gp)
/* 12A4 */ lb     $t2, %lo(data_0)($t2)
/* 12A8 */ addiu  $a0, $zero, 0x28
/* 12AC */ addiu  $a1, $zero, 0x2
/* 12B0 */ addiu  $t3, $t2, 0x1
/* 12B4 */ jalr   $t9
/* 12B8 */ sb     $t3, %lo(data_0)($at)
/* 12BC */ lw     $gp, 0x20($sp)
/* 12C0 */ lw     $at, GOT_data($gp)
/* 12C4 */ sw     $v0, %lo(data_20)($at)
.L12C8:
/* 12C8 */ lw     $t6, GOT_data($gp)
/* 12CC */ lb     $t4, 0xE3($sp)
/* 12D0 */ lw     $t5, 0xE4($sp)
/* 12D4 */ lw     $t6, %lo(data_20)($t6)
/* 12D8 */ sw     $t4, 0x10($sp)
/* 12DC */ sw     $t5, 0x14($sp)
/* 12E0 */ lw     $t9, 0x0($t6)
/* 12E4 */ lw     $a0, 0xD0($sp)
/* 12E8 */ lw     $a1, 0xD4($sp)
/* 12EC */ lw     $t9, 0x8($t9)
/* 12F0 */ lw     $a2, 0xD8($sp)
/* 12F4 */ lw     $a3, 0xDC($sp)
/* 12F8 */ jalr   $t9
/* 12FC */ nop
/* 1300 */ b      .LB904
/* 1304 */ lw     $gp, 0x20($sp)
.L1308:
/* 1308 */ lw     $t7, 0xD4($sp)
.L130C:
/* 130C */ slti   $at, $t7, 0x3B6
/* 1310 */ bnez   $at, .L13B0
/* 1314 */ slti   $at, $t7, 0x3DE
/* 1318 */ beql   $at, $zero, .L13B4
/* 131C */ lw     $t7, 0xD4($sp)
/* 1320 */ lw     $t0, GOT_bss($gp)
/* 1324 */ lw     $t1, GOT_data($gp)
/* 1328 */ addiu  $t8, $zero, 0x7D0
/* 132C */ addiu  $t0, $t0, %lo(bss_18)
/* 1330 */ sh     $t8, 0x10($t0)
/* 1334 */ lw     $t1, %lo(data_28)($t1)
/* 1338 */ bnez   $t1, .L1370
/* 133C */ nop
/* 1340 */ lw     $t2, GOT_data($gp)
/* 1344 */ lw     $t9, GOT_dllLoad($gp)
/* 1348 */ lw     $at, GOT_data($gp)
/* 134C */ lb     $t2, %lo(data_0)($t2)
/* 1350 */ addiu  $a0, $zero, 0x2A
/* 1354 */ addiu  $a1, $zero, 0x2
/* 1358 */ addiu  $t3, $t2, 0x1
/* 135C */ jalr   $t9
/* 1360 */ sb     $t3, %lo(data_0)($at)
/* 1364 */ lw     $gp, 0x20($sp)
/* 1368 */ lw     $at, GOT_data($gp)
/* 136C */ sw     $v0, %lo(data_28)($at)
.L1370:
/* 1370 */ lw     $t6, GOT_data($gp)
/* 1374 */ lb     $t4, 0xE3($sp)
/* 1378 */ lw     $t5, 0xE4($sp)
/* 137C */ lw     $t6, %lo(data_28)($t6)
/* 1380 */ sw     $t4, 0x10($sp)
/* 1384 */ sw     $t5, 0x14($sp)
/* 1388 */ lw     $t9, 0x0($t6)
/* 138C */ lw     $a0, 0xD0($sp)
/* 1390 */ lw     $a1, 0xD4($sp)
/* 1394 */ lw     $t9, 0x8($t9)
/* 1398 */ lw     $a2, 0xD8($sp)
/* 139C */ lw     $a3, 0xDC($sp)
/* 13A0 */ jalr   $t9
/* 13A4 */ nop
/* 13A8 */ b      .LB904
/* 13AC */ lw     $gp, 0x20($sp)
.L13B0:
/* 13B0 */ lw     $t7, 0xD4($sp)
.L13B4:
/* 13B4 */ slti   $at, $t7, 0x352
/* 13B8 */ bnez   $at, .L1458
/* 13BC */ slti   $at, $t7, 0x384
/* 13C0 */ beql   $at, $zero, .L145C
/* 13C4 */ lw     $t7, 0xD4($sp)
/* 13C8 */ lw     $t0, GOT_bss($gp)
/* 13CC */ lw     $t1, GOT_data($gp)
/* 13D0 */ addiu  $t8, $zero, 0x7D0
/* 13D4 */ addiu  $t0, $t0, %lo(bss_18)
/* 13D8 */ sh     $t8, 0xE($t0)
/* 13DC */ lw     $t1, %lo(data_24)($t1)
/* 13E0 */ bnez   $t1, .L1418
/* 13E4 */ nop
/* 13E8 */ lw     $t2, GOT_data($gp)
/* 13EC */ lw     $t9, GOT_dllLoad($gp)
/* 13F0 */ lw     $at, GOT_data($gp)
/* 13F4 */ lb     $t2, %lo(data_0)($t2)
/* 13F8 */ addiu  $a0, $zero, 0x29
/* 13FC */ addiu  $a1, $zero, 0x2
/* 1400 */ addiu  $t3, $t2, 0x1
/* 1404 */ jalr   $t9
/* 1408 */ sb     $t3, %lo(data_0)($at)
/* 140C */ lw     $gp, 0x20($sp)
/* 1410 */ lw     $at, GOT_data($gp)
/* 1414 */ sw     $v0, %lo(data_24)($at)
.L1418:
/* 1418 */ lw     $t6, GOT_data($gp)
/* 141C */ lb     $t4, 0xE3($sp)
/* 1420 */ lw     $t5, 0xE4($sp)
/* 1424 */ lw     $t6, %lo(data_24)($t6)
/* 1428 */ sw     $t4, 0x10($sp)
/* 142C */ sw     $t5, 0x14($sp)
/* 1430 */ lw     $t9, 0x0($t6)
/* 1434 */ lw     $a0, 0xD0($sp)
/* 1438 */ lw     $a1, 0xD4($sp)
/* 143C */ lw     $t9, 0x8($t9)
/* 1440 */ lw     $a2, 0xD8($sp)
/* 1444 */ lw     $a3, 0xDC($sp)
/* 1448 */ jalr   $t9
/* 144C */ nop
/* 1450 */ b      .LB904
/* 1454 */ lw     $gp, 0x20($sp)
.L1458:
/* 1458 */ lw     $t7, 0xD4($sp)
.L145C:
/* 145C */ slti   $at, $t7, 0x32A
/* 1460 */ bnez   $at, .L1500
/* 1464 */ slti   $at, $t7, 0x351
/* 1468 */ beql   $at, $zero, .L1504
/* 146C */ lw     $t7, 0xD4($sp)
/* 1470 */ lw     $t0, GOT_bss($gp)
/* 1474 */ lw     $t1, GOT_data($gp)
/* 1478 */ addiu  $t8, $zero, 0x7D0
/* 147C */ addiu  $t0, $t0, %lo(bss_18)
/* 1480 */ sh     $t8, 0x12($t0)
/* 1484 */ lw     $t1, %lo(data_2C)($t1)
/* 1488 */ bnez   $t1, .L14C0
/* 148C */ nop
/* 1490 */ lw     $t2, GOT_data($gp)
/* 1494 */ lw     $t9, GOT_dllLoad($gp)
/* 1498 */ lw     $at, GOT_data($gp)
/* 149C */ lb     $t2, %lo(data_0)($t2)
/* 14A0 */ addiu  $a0, $zero, 0x2B
/* 14A4 */ addiu  $a1, $zero, 0x2
/* 14A8 */ addiu  $t3, $t2, 0x1
/* 14AC */ jalr   $t9
/* 14B0 */ sb     $t3, %lo(data_0)($at)
/* 14B4 */ lw     $gp, 0x20($sp)
/* 14B8 */ lw     $at, GOT_data($gp)
/* 14BC */ sw     $v0, %lo(data_2C)($at)
.L14C0:
/* 14C0 */ lw     $t6, GOT_data($gp)
/* 14C4 */ lb     $t4, 0xE3($sp)
/* 14C8 */ lw     $t5, 0xE4($sp)
/* 14CC */ lw     $t6, %lo(data_2C)($t6)
/* 14D0 */ sw     $t4, 0x10($sp)
/* 14D4 */ sw     $t5, 0x14($sp)
/* 14D8 */ lw     $t9, 0x0($t6)
/* 14DC */ lw     $a0, 0xD0($sp)
/* 14E0 */ lw     $a1, 0xD4($sp)
/* 14E4 */ lw     $t9, 0x8($t9)
/* 14E8 */ lw     $a2, 0xD8($sp)
/* 14EC */ lw     $a3, 0xDC($sp)
/* 14F0 */ jalr   $t9
/* 14F4 */ nop
/* 14F8 */ b      .LB904
/* 14FC */ lw     $gp, 0x20($sp)
.L1500:
/* 1500 */ lw     $t7, 0xD4($sp)
.L1504:
/* 1504 */ slti   $at, $t7, 0x12C
/* 1508 */ bnez   $at, .L15A8
/* 150C */ slti   $at, $t7, 0x190
/* 1510 */ beql   $at, $zero, .L15AC
/* 1514 */ lw     $t7, 0xD4($sp)
/* 1518 */ lw     $t0, GOT_bss($gp)
/* 151C */ lw     $t1, GOT_data($gp)
/* 1520 */ addiu  $t8, $zero, 0x7D0
/* 1524 */ addiu  $t0, $t0, %lo(bss_18)
/* 1528 */ sh     $t8, 0x14($t0)
/* 152C */ lw     $t1, %lo(data_30)($t1)
/* 1530 */ bnez   $t1, .L1568
/* 1534 */ nop
/* 1538 */ lw     $t2, GOT_data($gp)
/* 153C */ lw     $t9, GOT_dllLoad($gp)
/* 1540 */ lw     $at, GOT_data($gp)
/* 1544 */ lb     $t2, %lo(data_0)($t2)
/* 1548 */ addiu  $a0, $zero, 0x2C
/* 154C */ addiu  $a1, $zero, 0x2
/* 1550 */ addiu  $t3, $t2, 0x1
/* 1554 */ jalr   $t9
/* 1558 */ sb     $t3, %lo(data_0)($at)
/* 155C */ lw     $gp, 0x20($sp)
/* 1560 */ lw     $at, GOT_data($gp)
/* 1564 */ sw     $v0, %lo(data_30)($at)
.L1568:
/* 1568 */ lw     $t6, GOT_data($gp)
/* 156C */ lb     $t4, 0xE3($sp)
/* 1570 */ lw     $t5, 0xE4($sp)
/* 1574 */ lw     $t6, %lo(data_30)($t6)
/* 1578 */ sw     $t4, 0x10($sp)
/* 157C */ sw     $t5, 0x14($sp)
/* 1580 */ lw     $t9, 0x0($t6)
/* 1584 */ lw     $a0, 0xD0($sp)
/* 1588 */ lw     $a1, 0xD4($sp)
/* 158C */ lw     $t9, 0x8($t9)
/* 1590 */ lw     $a2, 0xD8($sp)
/* 1594 */ lw     $a3, 0xDC($sp)
/* 1598 */ jalr   $t9
/* 159C */ nop
/* 15A0 */ b      .LB904
/* 15A4 */ lw     $gp, 0x20($sp)
.L15A8:
/* 15A8 */ lw     $t7, 0xD4($sp)
.L15AC:
/* 15AC */ slti   $at, $t7, 0x47E
/* 15B0 */ bnez   $at, .L1650
/* 15B4 */ slti   $at, $t7, 0x4B0
/* 15B8 */ beql   $at, $zero, .L1654
/* 15BC */ lw     $t7, 0xD4($sp)
/* 15C0 */ lw     $t0, GOT_bss($gp)
/* 15C4 */ lw     $t1, GOT_data($gp)
/* 15C8 */ addiu  $t8, $zero, 0x7D0
/* 15CC */ addiu  $t0, $t0, %lo(bss_18)
/* 15D0 */ sh     $t8, 0x16($t0)
/* 15D4 */ lw     $t1, %lo(data_34)($t1)
/* 15D8 */ bnez   $t1, .L1610
/* 15DC */ nop
/* 15E0 */ lw     $t2, GOT_data($gp)
/* 15E4 */ lw     $t9, GOT_dllLoad($gp)
/* 15E8 */ lw     $at, GOT_data($gp)
/* 15EC */ lb     $t2, %lo(data_0)($t2)
/* 15F0 */ addiu  $a0, $zero, 0x2D
/* 15F4 */ addiu  $a1, $zero, 0x2
/* 15F8 */ addiu  $t3, $t2, 0x1
/* 15FC */ jalr   $t9
/* 1600 */ sb     $t3, %lo(data_0)($at)
/* 1604 */ lw     $gp, 0x20($sp)
/* 1608 */ lw     $at, GOT_data($gp)
/* 160C */ sw     $v0, %lo(data_34)($at)
.L1610:
/* 1610 */ lw     $t6, GOT_data($gp)
/* 1614 */ lb     $t4, 0xE3($sp)
/* 1618 */ lw     $t5, 0xE4($sp)
/* 161C */ lw     $t6, %lo(data_34)($t6)
/* 1620 */ sw     $t4, 0x10($sp)
/* 1624 */ sw     $t5, 0x14($sp)
/* 1628 */ lw     $t9, 0x0($t6)
/* 162C */ lw     $a0, 0xD0($sp)
/* 1630 */ lw     $a1, 0xD4($sp)
/* 1634 */ lw     $t9, 0x8($t9)
/* 1638 */ lw     $a2, 0xD8($sp)
/* 163C */ lw     $a3, 0xDC($sp)
/* 1640 */ jalr   $t9
/* 1644 */ nop
/* 1648 */ b      .LB904
/* 164C */ lw     $gp, 0x20($sp)
.L1650:
/* 1650 */ lw     $t7, 0xD4($sp)
.L1654:
/* 1654 */ slti   $at, $t7, 0x4B0
/* 1658 */ bnez   $at, .L16F8
/* 165C */ slti   $at, $t7, 0x4E2
/* 1660 */ beql   $at, $zero, .L16FC
/* 1664 */ lw     $t7, 0xD4($sp)
/* 1668 */ lw     $t0, GOT_bss($gp)
/* 166C */ lw     $t1, GOT_data($gp)
/* 1670 */ addiu  $t8, $zero, 0x7D0
/* 1674 */ addiu  $t0, $t0, %lo(bss_18)
/* 1678 */ sh     $t8, 0x18($t0)
/* 167C */ lw     $t1, %lo(data_38)($t1)
/* 1680 */ bnez   $t1, .L16B8
/* 1684 */ nop
/* 1688 */ lw     $t2, GOT_data($gp)
/* 168C */ lw     $t9, GOT_dllLoad($gp)
/* 1690 */ lw     $at, GOT_data($gp)
/* 1694 */ lb     $t2, %lo(data_0)($t2)
/* 1698 */ addiu  $a0, $zero, 0x2F
/* 169C */ addiu  $a1, $zero, 0x2
/* 16A0 */ addiu  $t3, $t2, 0x1
/* 16A4 */ jalr   $t9
/* 16A8 */ sb     $t3, %lo(data_0)($at)
/* 16AC */ lw     $gp, 0x20($sp)
/* 16B0 */ lw     $at, GOT_data($gp)
/* 16B4 */ sw     $v0, %lo(data_38)($at)
.L16B8:
/* 16B8 */ lw     $t6, GOT_data($gp)
/* 16BC */ lb     $t4, 0xE3($sp)
/* 16C0 */ lw     $t5, 0xE4($sp)
/* 16C4 */ lw     $t6, %lo(data_38)($t6)
/* 16C8 */ sw     $t4, 0x10($sp)
/* 16CC */ sw     $t5, 0x14($sp)
/* 16D0 */ lw     $t9, 0x0($t6)
/* 16D4 */ lw     $a0, 0xD0($sp)
/* 16D8 */ lw     $a1, 0xD4($sp)
/* 16DC */ lw     $t9, 0x8($t9)
/* 16E0 */ lw     $a2, 0xD8($sp)
/* 16E4 */ lw     $a3, 0xDC($sp)
/* 16E8 */ jalr   $t9
/* 16EC */ nop
/* 16F0 */ b      .LB904
/* 16F4 */ lw     $gp, 0x20($sp)
.L16F8:
/* 16F8 */ lw     $t7, 0xD4($sp)
.L16FC:
/* 16FC */ slti   $at, $t7, 0x3E8
/* 1700 */ bnez   $at, .L17A0
/* 1704 */ slti   $at, $t7, 0x41A
/* 1708 */ beql   $at, $zero, .L17A4
/* 170C */ lw     $t7, 0xD4($sp)
/* 1710 */ lw     $t0, GOT_bss($gp)
/* 1714 */ lw     $t1, GOT_data($gp)
/* 1718 */ addiu  $t8, $zero, 0x7D0
/* 171C */ addiu  $t0, $t0, %lo(bss_18)
/* 1720 */ sh     $t8, 0x1A($t0)
/* 1724 */ lw     $t1, %lo(data_3C)($t1)
/* 1728 */ bnez   $t1, .L1760
/* 172C */ nop
/* 1730 */ lw     $t2, GOT_data($gp)
/* 1734 */ lw     $t9, GOT_dllLoad($gp)
/* 1738 */ lw     $at, GOT_data($gp)
/* 173C */ lb     $t2, %lo(data_0)($t2)
/* 1740 */ addiu  $a0, $zero, 0x30
/* 1744 */ addiu  $a1, $zero, 0x2
/* 1748 */ addiu  $t3, $t2, 0x1
/* 174C */ jalr   $t9
/* 1750 */ sb     $t3, %lo(data_0)($at)
/* 1754 */ lw     $gp, 0x20($sp)
/* 1758 */ lw     $at, GOT_data($gp)
/* 175C */ sw     $v0, %lo(data_3C)($at)
.L1760:
/* 1760 */ lw     $t6, GOT_data($gp)
/* 1764 */ lb     $t4, 0xE3($sp)
/* 1768 */ lw     $t5, 0xE4($sp)
/* 176C */ lw     $t6, %lo(data_3C)($t6)
/* 1770 */ sw     $t4, 0x10($sp)
/* 1774 */ sw     $t5, 0x14($sp)
/* 1778 */ lw     $t9, 0x0($t6)
/* 177C */ lw     $a0, 0xD0($sp)
/* 1780 */ lw     $a1, 0xD4($sp)
/* 1784 */ lw     $t9, 0x8($t9)
/* 1788 */ lw     $a2, 0xD8($sp)
/* 178C */ lw     $a3, 0xDC($sp)
/* 1790 */ jalr   $t9
/* 1794 */ nop
/* 1798 */ b      .LB904
/* 179C */ lw     $gp, 0x20($sp)
.L17A0:
/* 17A0 */ lw     $t7, 0xD4($sp)
.L17A4:
/* 17A4 */ slti   $at, $t7, 0x44C
/* 17A8 */ bnez   $at, .L1848
/* 17AC */ slti   $at, $t7, 0x47E
/* 17B0 */ beql   $at, $zero, .L184C
/* 17B4 */ lw     $t7, 0xD4($sp)
/* 17B8 */ lw     $t0, GOT_bss($gp)
/* 17BC */ lw     $t1, GOT_data($gp)
/* 17C0 */ addiu  $t8, $zero, 0x7D0
/* 17C4 */ addiu  $t0, $t0, %lo(bss_18)
/* 17C8 */ sh     $t8, 0x1C($t0)
/* 17CC */ lw     $t1, %lo(data_40)($t1)
/* 17D0 */ bnez   $t1, .L1808
/* 17D4 */ nop
/* 17D8 */ lw     $t2, GOT_data($gp)
/* 17DC */ lw     $t9, GOT_dllLoad($gp)
/* 17E0 */ lw     $at, GOT_data($gp)
/* 17E4 */ lb     $t2, %lo(data_0)($t2)
/* 17E8 */ addiu  $a0, $zero, 0x2E
/* 17EC */ addiu  $a1, $zero, 0x2
/* 17F0 */ addiu  $t3, $t2, 0x1
/* 17F4 */ jalr   $t9
/* 17F8 */ sb     $t3, %lo(data_0)($at)
/* 17FC */ lw     $gp, 0x20($sp)
/* 1800 */ lw     $at, GOT_data($gp)
/* 1804 */ sw     $v0, %lo(data_40)($at)
.L1808:
/* 1808 */ lw     $t6, GOT_data($gp)
/* 180C */ lb     $t4, 0xE3($sp)
/* 1810 */ lw     $t5, 0xE4($sp)
/* 1814 */ lw     $t6, %lo(data_40)($t6)
/* 1818 */ sw     $t4, 0x10($sp)
/* 181C */ sw     $t5, 0x14($sp)
/* 1820 */ lw     $t9, 0x0($t6)
/* 1824 */ lw     $a0, 0xD0($sp)
/* 1828 */ lw     $a1, 0xD4($sp)
/* 182C */ lw     $t9, 0x8($t9)
/* 1830 */ lw     $a2, 0xD8($sp)
/* 1834 */ lw     $a3, 0xDC($sp)
/* 1838 */ jalr   $t9
/* 183C */ nop
/* 1840 */ b      .LB904
/* 1844 */ lw     $gp, 0x20($sp)
.L1848:
/* 1848 */ lw     $t7, 0xD4($sp)
.L184C:
/* 184C */ slti   $at, $t7, 0x6D7
/* 1850 */ bnez   $at, .L18F0
/* 1854 */ slti   $at, $t7, 0x708
/* 1858 */ beql   $at, $zero, .L18F4
/* 185C */ lw     $t7, 0xD4($sp)
/* 1860 */ lw     $t0, GOT_bss($gp)
/* 1864 */ lw     $t1, GOT_data($gp)
/* 1868 */ addiu  $t8, $zero, 0x7D0
/* 186C */ addiu  $t0, $t0, %lo(bss_18)
/* 1870 */ sh     $t8, 0x1E($t0)
/* 1874 */ lw     $t1, %lo(data_44)($t1)
/* 1878 */ bnez   $t1, .L18B0
/* 187C */ nop
/* 1880 */ lw     $t2, GOT_data($gp)
/* 1884 */ lw     $t9, GOT_dllLoad($gp)
/* 1888 */ lw     $at, GOT_data($gp)
/* 188C */ lb     $t2, %lo(data_0)($t2)
/* 1890 */ addiu  $a0, $zero, 0x31
/* 1894 */ addiu  $a1, $zero, 0x2
/* 1898 */ addiu  $t3, $t2, 0x1
/* 189C */ jalr   $t9
/* 18A0 */ sb     $t3, %lo(data_0)($at)
/* 18A4 */ lw     $gp, 0x20($sp)
/* 18A8 */ lw     $at, GOT_data($gp)
/* 18AC */ sw     $v0, %lo(data_44)($at)
.L18B0:
/* 18B0 */ lw     $t6, GOT_data($gp)
/* 18B4 */ lb     $t4, 0xE3($sp)
/* 18B8 */ lw     $t5, 0xE4($sp)
/* 18BC */ lw     $t6, %lo(data_44)($t6)
/* 18C0 */ sw     $t4, 0x10($sp)
/* 18C4 */ sw     $t5, 0x14($sp)
/* 18C8 */ lw     $t9, 0x0($t6)
/* 18CC */ lw     $a0, 0xD0($sp)
/* 18D0 */ lw     $a1, 0xD4($sp)
/* 18D4 */ lw     $t9, 0x8($t9)
/* 18D8 */ lw     $a2, 0xD8($sp)
/* 18DC */ lw     $a3, 0xDC($sp)
/* 18E0 */ jalr   $t9
/* 18E4 */ nop
/* 18E8 */ b      .LB904
/* 18EC */ lw     $gp, 0x20($sp)
.L18F0:
/* 18F0 */ lw     $t7, 0xD4($sp)
.L18F4:
/* 18F4 */ slti   $at, $t7, 0x708
/* 18F8 */ bnez   $at, .L1998
/* 18FC */ slti   $at, $t7, 0x73A
/* 1900 */ beql   $at, $zero, .L199C
/* 1904 */ lw     $t7, 0xD4($sp)
/* 1908 */ lw     $t0, GOT_bss($gp)
/* 190C */ lw     $t1, GOT_data($gp)
/* 1910 */ addiu  $t8, $zero, 0x7D0
/* 1914 */ addiu  $t0, $t0, %lo(bss_18)
/* 1918 */ sh     $t8, 0x22($t0)
/* 191C */ lw     $t1, %lo(data_48)($t1)
/* 1920 */ bnez   $t1, .L1958
/* 1924 */ nop
/* 1928 */ lw     $t2, GOT_data($gp)
/* 192C */ lw     $t9, GOT_dllLoad($gp)
/* 1930 */ lw     $at, GOT_data($gp)
/* 1934 */ lb     $t2, %lo(data_0)($t2)
/* 1938 */ addiu  $a0, $zero, 0x33
/* 193C */ addiu  $a1, $zero, 0x2
/* 1940 */ addiu  $t3, $t2, 0x1
/* 1944 */ jalr   $t9
/* 1948 */ sb     $t3, %lo(data_0)($at)
/* 194C */ lw     $gp, 0x20($sp)
/* 1950 */ lw     $at, GOT_data($gp)
/* 1954 */ sw     $v0, %lo(data_48)($at)
.L1958:
/* 1958 */ lw     $t6, GOT_data($gp)
/* 195C */ lb     $t4, 0xE3($sp)
/* 1960 */ lw     $t5, 0xE4($sp)
/* 1964 */ lw     $t6, %lo(data_48)($t6)
/* 1968 */ sw     $t4, 0x10($sp)
/* 196C */ sw     $t5, 0x14($sp)
/* 1970 */ lw     $t9, 0x0($t6)
/* 1974 */ lw     $a0, 0xD0($sp)
/* 1978 */ lw     $a1, 0xD4($sp)
/* 197C */ lw     $t9, 0x8($t9)
/* 1980 */ lw     $a2, 0xD8($sp)
/* 1984 */ lw     $a3, 0xDC($sp)
/* 1988 */ jalr   $t9
/* 198C */ nop
/* 1990 */ b      .LB904
/* 1994 */ lw     $gp, 0x20($sp)
.L1998:
/* 1998 */ lw     $t7, 0xD4($sp)
.L199C:
/* 199C */ slti   $at, $t7, 0x76C
/* 19A0 */ bnez   $at, .L1A40
/* 19A4 */ slti   $at, $t7, 0x79E
/* 19A8 */ beql   $at, $zero, .L1A44
/* 19AC */ lui    $at, 0x3F80
/* 19B0 */ lw     $t0, GOT_bss($gp)
/* 19B4 */ lw     $t1, GOT_data($gp)
/* 19B8 */ addiu  $t8, $zero, 0x7D0
/* 19BC */ addiu  $t0, $t0, %lo(bss_18)
/* 19C0 */ sh     $t8, 0x24($t0)
/* 19C4 */ lw     $t1, %lo(data_4C)($t1)
/* 19C8 */ bnez   $t1, .L1A00
/* 19CC */ nop
/* 19D0 */ lw     $t2, GOT_data($gp)
/* 19D4 */ lw     $t9, GOT_dllLoad($gp)
/* 19D8 */ lw     $at, GOT_data($gp)
/* 19DC */ lb     $t2, %lo(data_0)($t2)
/* 19E0 */ addiu  $a0, $zero, 0x34
/* 19E4 */ addiu  $a1, $zero, 0x2
/* 19E8 */ addiu  $t3, $t2, 0x1
/* 19EC */ jalr   $t9
/* 19F0 */ sb     $t3, %lo(data_0)($at)
/* 19F4 */ lw     $gp, 0x20($sp)
/* 19F8 */ lw     $at, GOT_data($gp)
/* 19FC */ sw     $v0, %lo(data_4C)($at)
.L1A00:
/* 1A00 */ lw     $t6, GOT_data($gp)
/* 1A04 */ lb     $t4, 0xE3($sp)
/* 1A08 */ lw     $t5, 0xE4($sp)
/* 1A0C */ lw     $t6, %lo(data_4C)($t6)
/* 1A10 */ sw     $t4, 0x10($sp)
/* 1A14 */ sw     $t5, 0x14($sp)
/* 1A18 */ lw     $t9, 0x0($t6)
/* 1A1C */ lw     $a0, 0xD0($sp)
/* 1A20 */ lw     $a1, 0xD4($sp)
/* 1A24 */ lw     $t9, 0x8($t9)
/* 1A28 */ lw     $a2, 0xD8($sp)
/* 1A2C */ lw     $a3, 0xDC($sp)
/* 1A30 */ jalr   $t9
/* 1A34 */ nop
/* 1A38 */ b      .LB904
/* 1A3C */ lw     $gp, 0x20($sp)
.L1A40:
/* 1A40 */ lui    $at, 0x3F80
.L1A44:
/* 1A44 */ mtc1   $at, $f10
/* 1A48 */ lw     $at, GOT_data($gp)
/* 1A4C */ mtc1   $zero, $f4
/* 1A50 */ mtc1   $zero, $f6
/* 1A54 */ lwc1   $f16, %lo(data_90)($at)
/* 1A58 */ lw     $at, GOT_ro($gp)
/* 1A5C */ swc1   $f4, 0x5C($sp)
/* 1A60 */ swc1   $f6, 0x58($sp)
/* 1A64 */ lwc1   $f18, %lo(ro_18)($at)
/* 1A68 */ lw     $at, GOT_data($gp)
/* 1A6C */ mtc1   $zero, $f8
/* 1A70 */ add.s  $f4, $f16, $f18
/* 1A74 */ lw     $t8, 0xE4($sp)
/* 1A78 */ addiu  $t7, $zero, -0x1
/* 1A7C */ addiu  $t0, $zero, -0x1
/* 1A80 */ swc1   $f4, %lo(data_90)($at)
/* 1A84 */ lui    $at, 0x3F80
/* 1A88 */ mtc1   $at, $f6
/* 1A8C */ sh     $t7, 0x62($sp)
/* 1A90 */ sw     $t0, 0x30($sp)
/* 1A94 */ c.lt.s $f6, $f4
/* 1A98 */ swc1   $f10, 0x38($sp)
/* 1A9C */ swc1   $f8, 0x54($sp)
/* 1AA0 */ sw     $t8, 0x34($sp)
/* 1AA4 */ bc1f   .L1ABC
/* 1AA8 */ nop
/* 1AAC */ lw     $at, GOT_ro($gp)
/* 1AB0 */ lwc1   $f8, %lo(ro_1C)($at)
/* 1AB4 */ lw     $at, GOT_data($gp)
/* 1AB8 */ swc1   $f8, %lo(data_90)($at)
.L1ABC:
/* 1ABC */ lw     $at, GOT_data($gp)
/* 1AC0 */ lwc1   $f10, %lo(data_94)($at)
/* 1AC4 */ lw     $at, GOT_ro($gp)
/* 1AC8 */ lwc1   $f16, %lo(ro_20)($at)
/* 1ACC */ lw     $at, GOT_data($gp)
/* 1AD0 */ add.s  $f18, $f10, $f16
/* 1AD4 */ swc1   $f18, %lo(data_94)($at)
/* 1AD8 */ lui    $at, 0x3F80
/* 1ADC */ mtc1   $at, $f4
/* 1AE0 */ nop
/* 1AE4 */ c.lt.s $f4, $f18
/* 1AE8 */ nop
/* 1AEC */ bc1fl  .L1B08
/* 1AF0 */ lw     $t1, 0xD0($sp)
/* 1AF4 */ lw     $at, GOT_ro($gp)
/* 1AF8 */ lwc1   $f6, %lo(ro_24)($at)
/* 1AFC */ lw     $at, GOT_data($gp)
/* 1B00 */ swc1   $f6, %lo(data_94)($at)
/* 1B04 */ lw     $t1, 0xD0($sp)
.L1B08:
/* 1B08 */ bnel   $t1, $zero, .L1B1C
/* 1B0C */ lw     $t2, 0xDC($sp)
/* 1B10 */ b      .LB904
/* 1B14 */ addiu  $v0, $zero, -0x1
/* 1B18 */ lw     $t2, 0xDC($sp)
.L1B1C:
/* 1B1C */ sll    $t3, $t2, 10
/* 1B20 */ bgezl  $t3, .L1B84
/* 1B24 */ mtc1   $zero, $f4
/* 1B28 */ lw     $t4, 0xD8($sp)
/* 1B2C */ bnel   $t4, $zero, .L1B40
/* 1B30 */ lw     $t5, 0xD8($sp)
/* 1B34 */ b      .LB904
/* 1B38 */ addiu  $v0, $zero, -0x1
/* 1B3C */ lw     $t5, 0xD8($sp)
.L1B40:
/* 1B40 */ lb     $t8, 0xE3($sp)
/* 1B44 */ lwc1   $f8, 0xC($t5)
/* 1B48 */ swc1   $f8, 0x84($sp)
/* 1B4C */ lwc1   $f10, 0x10($t5)
/* 1B50 */ swc1   $f10, 0x88($sp)
/* 1B54 */ lwc1   $f16, 0x14($t5)
/* 1B58 */ swc1   $f16, 0x8C($sp)
/* 1B5C */ lwc1   $f18, 0x8($t5)
/* 1B60 */ swc1   $f18, 0x80($sp)
/* 1B64 */ lh     $t6, 0x4($t5)
/* 1B68 */ sh     $t6, 0x7C($sp)
/* 1B6C */ lh     $t9, 0x2($t5)
/* 1B70 */ sh     $t9, 0x7A($sp)
/* 1B74 */ lh     $t7, 0x0($t5)
/* 1B78 */ sb     $t8, 0xCE($sp)
/* 1B7C */ sh     $t7, 0x78($sp)
/* 1B80 */ mtc1   $zero, $f4
.L1B84:
/* 1B84 */ lw     $t0, 0xD4($sp)
/* 1B88 */ lw     $t1, 0xD0($sp)
/* 1B8C */ swc1   $f4, 0x9C($sp)
/* 1B90 */ mtc1   $zero, $f6
/* 1B94 */ mtc1   $zero, $f8
/* 1B98 */ mtc1   $zero, $f10
/* 1B9C */ mtc1   $zero, $f16
/* 1BA0 */ mtc1   $zero, $f18
/* 1BA4 */ mtc1   $zero, $f4
/* 1BA8 */ addiu  $t2, $zero, -0x1
/* 1BAC */ addiu  $t3, $zero, 0xFF
/* 1BB0 */ sw     $t2, 0x70($sp)
/* 1BB4 */ sb     $t3, 0xCC($sp)
/* 1BB8 */ sb     $t0, 0xCA($sp)
/* 1BBC */ sw     $t1, 0x6C($sp)
/* 1BC0 */ sw     $zero, 0xB0($sp)
/* 1BC4 */ sw     $zero, 0xB4($sp)
/* 1BC8 */ sw     $zero, 0x74($sp)
/* 1BCC */ sb     $zero, 0xCD($sp)
/* 1BD0 */ sh     $zero, 0xAE($sp)
/* 1BD4 */ ori    $t4, $zero, 0xFFFF
/* 1BD8 */ addiu  $t6, $sp, 0x6C
/* 1BDC */ swc1   $f6, 0xA0($sp)
/* 1BE0 */ swc1   $f8, 0xA4($sp)
/* 1BE4 */ swc1   $f10, 0x90($sp)
/* 1BE8 */ swc1   $f16, 0x94($sp)
/* 1BEC */ swc1   $f18, 0x98($sp)
/* 1BF0 */ swc1   $f4, 0xA8($sp)
/* 1BF4 */ sh     $t4, 0x58($t6)
/* 1BF8 */ ori    $t9, $zero, 0xFFFF
/* 1BFC */ addiu  $t5, $sp, 0x6C
/* 1C00 */ sh     $t9, 0x5A($t5)
/* 1C04 */ ori    $t7, $zero, 0xFFFF
/* 1C08 */ addiu  $t8, $sp, 0x6C
/* 1C0C */ sh     $t7, 0x5C($t8)
/* 1C10 */ addiu  $t1, $sp, 0x6C
/* 1C14 */ ori    $t0, $zero, 0xFFFF
/* 1C18 */ sw     $t0, 0x4C($t1)
/* 1C1C */ addiu  $t3, $sp, 0x6C
/* 1C20 */ ori    $t2, $zero, 0xFFFF
/* 1C24 */ sw     $t2, 0x50($t3)
/* 1C28 */ sw     $t4, 0x54($t6)
/* 1C2C */ lw     $s0, 0xD4($sp)
/* 1C30 */ sh     $zero, 0xAC($sp)
/* 1C34 */ slti   $at, $s0, 0x3B9
/* 1C38 */ bnez   $at, .L1CBC
/* 1C3C */ slti   $at, $s0, 0x3E0
/* 1C40 */ bnez   $at, .L1C98
/* 1C44 */ slti   $at, $s0, 0x3E8
/* 1C48 */ bnel   $at, $zero, .L1C80
/* 1C4C */ addiu  $at, $zero, 0x3E6
/* 1C50 */ addiu  $t9, $s0, -0x514
/* 1C54 */ sltiu  $at, $t9, 0x4B
/* 1C58 */ beqz   $at, .L1C90
/* 1C5C */ nop
/* 1C60 */ lw     $at, GOT_ro($gp)
/* 1C64 */ sll    $t9, $t9, 2
/* 1C68 */ addu   $at, $at, $t9
/* 1C6C */ lw     $t9, %lo(jtbl_28)($at)
/* 1C70 */ addu   $t9, $t9, $gp
/* 1C74 */ jr     $t9
/* 1C78 */ nop
/* 1C7C */ addiu  $at, $zero, 0x3E6
.L1C80:
/* 1C80 */ beq    $s0, $at, .L85A8
/* 1C84 */ addiu  $at, $zero, 0x3E7
/* 1C88 */ beq    $s0, $at, .L6A10
/* 1C8C */ nop
.L1C90:
/* 1C90 */ b      .LB904
/* 1C94 */ addiu  $v0, $zero, -0x1
.L1C98:
/* 1C98 */ addiu  $at, $zero, 0x3B9
/* 1C9C */ beq    $s0, $at, .L5F9C
/* 1CA0 */ addiu  $at, $zero, 0x3DE
/* 1CA4 */ beq    $s0, $at, .LAD10
/* 1CA8 */ addiu  $at, $zero, 0x3DF
/* 1CAC */ beq    $s0, $at, .LAED4
/* 1CB0 */ nop
/* 1CB4 */ b      .LB904
/* 1CB8 */ addiu  $v0, $zero, -0x1
.L1CBC:
/* 1CBC */ slti   $at, $s0, 0x2BF
/* 1CC0 */ bnez   $at, .L1D28
/* 1CC4 */ slti   $at, $s0, 0x352
/* 1CC8 */ bnez   $at, .L1CE0
/* 1CCC */ addiu  $at, $zero, 0x3B8
/* 1CD0 */ beq    $s0, $at, .L608C
/* 1CD4 */ nop
/* 1CD8 */ b      .LB904
/* 1CDC */ addiu  $v0, $zero, -0x1
.L1CE0:
/* 1CE0 */ slti   $at, $s0, 0x32A
/* 1CE4 */ bnez   $at, .L1CFC
/* 1CE8 */ addiu  $at, $zero, 0x351
/* 1CEC */ beql   $s0, $at, .LB3B8
/* 1CF0 */ lw     $t0, 0xD8($sp)
/* 1CF4 */ b      .LB904
/* 1CF8 */ addiu  $v0, $zero, -0x1
.L1CFC:
/* 1CFC */ addiu  $t5, $s0, -0x320
/* 1D00 */ sltiu  $at, $t5, 0xA
/* 1D04 */ beqz   $at, .L1C90
/* 1D08 */ nop
/* 1D0C */ lw     $at, GOT_ro($gp)
/* 1D10 */ sll    $t5, $t5, 2
/* 1D14 */ addu   $at, $at, $t5
/* 1D18 */ lw     $t5, %lo(jtbl_154)($at)
/* 1D1C */ addu   $t5, $t5, $gp
/* 1D20 */ jr     $t5
/* 1D24 */ nop
.L1D28:
/* 1D28 */ slti   $at, $s0, 0x2BD
/* 1D2C */ bnez   $at, .L1D4C
/* 1D30 */ addiu  $at, $zero, 0x2BD
/* 1D34 */ beq    $s0, $at, .L5B3C
/* 1D38 */ addiu  $at, $zero, 0x2BE
/* 1D3C */ beql   $s0, $at, .L5B40
/* 1D40 */ lw     $t5, 0xD8($sp)
/* 1D44 */ b      .LB904
/* 1D48 */ addiu  $v0, $zero, -0x1
.L1D4C:
/* 1D4C */ slti   $at, $s0, 0x89
/* 1D50 */ bnez   $at, .L1D68
/* 1D54 */ addiu  $at, $zero, 0x2BC
/* 1D58 */ beql   $s0, $at, .L5B40
/* 1D5C */ lw     $t5, 0xD8($sp)
/* 1D60 */ b      .LB904
/* 1D64 */ addiu  $v0, $zero, -0x1
.L1D68:
/* 1D68 */ sltiu  $at, $s0, 0x89
/* 1D6C */ beqz   $at, .L1C90
/* 1D70 */ nop
/* 1D74 */ lw     $at, GOT_ro($gp)
/* 1D78 */ sll    $t7, $s0, 2
/* 1D7C */ addu   $at, $at, $t7
/* 1D80 */ lw     $t7, %lo(jtbl_17C)($at)
/* 1D84 */ addu   $t7, $t7, $gp
/* 1D88 */ jr     $t7
/* 1D8C */ nop
.L1D90:
/* 1D90 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D94 */ addiu  $a0, $zero, -0x1E
/* 1D98 */ addiu  $a1, $zero, 0x1E
/* 1D9C */ jalr   $t9
/* 1DA0 */ nop
/* 1DA4 */ lw     $gp, 0x20($sp)
/* 1DA8 */ mtc1   $v0, $f6
/* 1DAC */ addiu  $a0, $zero, 0x6
/* 1DB0 */ lw     $at, GOT_ro($gp)
/* 1DB4 */ cvt.s.w $f8, $f6
/* 1DB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 1DBC */ lwc1   $f10, %lo(ro_3A0)($at)
/* 1DC0 */ addiu  $a1, $zero, 0x16
/* 1DC4 */ mul.s  $f16, $f8, $f10
/* 1DC8 */ jalr   $t9
/* 1DCC */ swc1   $f16, 0x90($sp)
/* 1DD0 */ lw     $gp, 0x20($sp)
/* 1DD4 */ mtc1   $v0, $f18
/* 1DD8 */ addiu  $a0, $zero, -0x1E
/* 1DDC */ lw     $at, GOT_ro($gp)
/* 1DE0 */ cvt.s.w $f4, $f18
/* 1DE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1DE8 */ lwc1   $f6, %lo(ro_3A4)($at)
/* 1DEC */ addiu  $a1, $zero, 0x1E
/* 1DF0 */ mul.s  $f8, $f4, $f6
/* 1DF4 */ jalr   $t9
/* 1DF8 */ swc1   $f8, 0x94($sp)
/* 1DFC */ lw     $gp, 0x20($sp)
/* 1E00 */ mtc1   $v0, $f10
/* 1E04 */ lui    $t1, 0x300
/* 1E08 */ lw     $at, GOT_ro($gp)
/* 1E0C */ cvt.s.w $f16, $f10
/* 1E10 */ addiu  $t8, $zero, 0x91
/* 1E14 */ lwc1   $f18, %lo(ro_3A8)($at)
/* 1E18 */ lui    $at, 0x4180
/* 1E1C */ mtc1   $at, $f6
/* 1E20 */ lw     $at, GOT_ro($gp)
/* 1E24 */ mul.s  $f4, $f16, $f18
/* 1E28 */ addiu  $t0, $zero, 0xFF
/* 1E2C */ lwc1   $f8, %lo(ro_3AC)($at)
/* 1E30 */ ori    $t1, $t1, 0x30
/* 1E34 */ lui    $t2, 0x60
/* 1E38 */ addiu  $t3, $zero, 0xE4
/* 1E3C */ sw     $t8, 0x74($sp)
/* 1E40 */ swc1   $f4, 0x98($sp)
/* 1E44 */ sb     $t0, 0xCC($sp)
/* 1E48 */ sw     $t1, 0xB0($sp)
/* 1E4C */ sw     $t2, 0xB4($sp)
/* 1E50 */ sh     $t3, 0xAE($sp)
/* 1E54 */ swc1   $f6, 0xA4($sp)
/* 1E58 */ b      .LB820
/* 1E5C */ swc1   $f8, 0xA8($sp)
.L1E60:
/* 1E60 */ lui    $at, 0x41F0
/* 1E64 */ mtc1   $at, $f10
/* 1E68 */ lw     $at, GOT_ro($gp)
/* 1E6C */ lw     $t8, GOT_D_8008C9B4($gp)
/* 1E70 */ lui    $t9, 0x50
/* 1E74 */ lwc1   $f16, %lo(ro_3B0)($at)
/* 1E78 */ lw     $t8, 0x0($t8)
/* 1E7C */ lui    $t5, 0x40
/* 1E80 */ addiu  $t4, $zero, 0xAF
/* 1E84 */ addiu  $t6, $zero, 0xFF
/* 1E88 */ ori    $t9, $t9, 0x10
/* 1E8C */ ori    $t5, $t5, 0x200
/* 1E90 */ addiu  $t7, $zero, 0xE4
/* 1E94 */ sw     $t4, 0x74($sp)
/* 1E98 */ sb     $t6, 0xCC($sp)
/* 1E9C */ sw     $t9, 0xB0($sp)
/* 1EA0 */ sw     $t5, 0xB4($sp)
/* 1EA4 */ sh     $t7, 0xAE($sp)
/* 1EA8 */ swc1   $f10, 0xA0($sp)
/* 1EAC */ swc1   $f16, 0xA8($sp)
/* 1EB0 */ lw     $t0, 0x0($t8)
/* 1EB4 */ addiu  $a0, $sp, 0x6C
/* 1EB8 */ or     $a1, $zero, $zero
/* 1EBC */ lw     $t9, 0x8($t0)  # D_8008C9B4[1]
/* 1EC0 */ jalr   $t9
/* 1EC4 */ nop
/* 1EC8 */ lw     $gp, 0x20($sp)
.L1ECC:
/* 1ECC */ lui    $at, 0x41F0
/* 1ED0 */ mtc1   $at, $f18
/* 1ED4 */ lw     $at, GOT_ro($gp)
/* 1ED8 */ lw     $t5, GOT_D_8008C9B4($gp)
/* 1EDC */ lui    $t3, 0x50
/* 1EE0 */ lwc1   $f4, %lo(ro_3B4)($at)
/* 1EE4 */ lw     $t5, 0x0($t5)
/* 1EE8 */ lui    $t4, 0x40
/* 1EEC */ addiu  $t1, $zero, 0xAF
/* 1EF0 */ addiu  $t2, $zero, 0xFF
/* 1EF4 */ ori    $t3, $t3, 0x10
/* 1EF8 */ ori    $t4, $t4, 0x100
/* 1EFC */ addiu  $t6, $zero, 0xE4
/* 1F00 */ sw     $t1, 0x74($sp)
/* 1F04 */ sb     $t2, 0xCC($sp)
/* 1F08 */ sw     $t3, 0xB0($sp)
/* 1F0C */ sw     $t4, 0xB4($sp)
/* 1F10 */ sh     $t6, 0xAE($sp)
/* 1F14 */ swc1   $f18, 0xA0($sp)
/* 1F18 */ swc1   $f4, 0xA8($sp)
/* 1F1C */ lw     $t7, 0x0($t5)
/* 1F20 */ addiu  $a0, $sp, 0x6C
/* 1F24 */ or     $a1, $zero, $zero
/* 1F28 */ lw     $t9, 0x8($t7)  # D_8008C9B4[1]
/* 1F2C */ jalr   $t9
/* 1F30 */ nop
/* 1F34 */ lw     $gp, 0x20($sp)
.L1F38:
/* 1F38 */ lui    $at, 0x41F0
/* 1F3C */ mtc1   $at, $f6
/* 1F40 */ lw     $at, GOT_ro($gp)
/* 1F44 */ lw     $t4, GOT_D_8008C9B4($gp)
/* 1F48 */ lui    $t1, 0x10
/* 1F4C */ lwc1   $f8, %lo(ro_3B8)($at)
/* 1F50 */ lw     $t4, 0x0($t4)
/* 1F54 */ addiu  $t8, $zero, 0x2D
/* 1F58 */ addiu  $t0, $zero, 0xFF
/* 1F5C */ ori    $t1, $t1, 0x210
/* 1F60 */ addiu  $t2, $zero, 0x200
/* 1F64 */ addiu  $t3, $zero, 0xE4
/* 1F68 */ sw     $t8, 0x74($sp)
/* 1F6C */ sb     $t0, 0xCC($sp)
/* 1F70 */ sw     $t1, 0xB0($sp)
/* 1F74 */ sw     $t2, 0xB4($sp)
/* 1F78 */ sh     $t3, 0xAE($sp)
/* 1F7C */ swc1   $f6, 0xA0($sp)
/* 1F80 */ swc1   $f8, 0xA8($sp)
/* 1F84 */ lw     $t6, 0x0($t4)
/* 1F88 */ addiu  $a0, $sp, 0x6C
/* 1F8C */ or     $a1, $zero, $zero
/* 1F90 */ lw     $t9, 0x8($t6)  # D_8008C9B4[1]
/* 1F94 */ jalr   $t9
/* 1F98 */ nop
/* 1F9C */ lw     $gp, 0x20($sp)
.L1FA0:
/* 1FA0 */ lw     $t5, 0xE4($sp)
/* 1FA4 */ lui    $at, 0x41F0
/* 1FA8 */ mtc1   $at, $f10
/* 1FAC */ beqz   $t5, .L1FC4
/* 1FB0 */ swc1   $f10, 0xA0($sp)
/* 1FB4 */ lw     $at, GOT_ro($gp)
/* 1FB8 */ lwc1   $f16, %lo(ro_3BC)($at)
/* 1FBC */ b      .L1FD0
/* 1FC0 */ swc1   $f16, 0x94($sp)
.L1FC4:
/* 1FC4 */ lw     $at, GOT_ro($gp)
/* 1FC8 */ lwc1   $f18, %lo(ro_3C0)($at)
/* 1FCC */ swc1   $f18, 0x94($sp)
.L1FD0:
/* 1FD0 */ lw     $at, GOT_ro($gp)
/* 1FD4 */ lw     $t3, GOT_D_8008C9B4($gp)
/* 1FD8 */ lui    $t0, 0x50
/* 1FDC */ lwc1   $f4, %lo(ro_3C4)($at)
/* 1FE0 */ lw     $t3, 0x0($t3)
/* 1FE4 */ lui    $t1, 0x40
/* 1FE8 */ addiu  $t7, $zero, 0xAF
/* 1FEC */ addiu  $t8, $zero, 0xFF
/* 1FF0 */ ori    $t0, $t0, 0x10
/* 1FF4 */ ori    $t1, $t1, 0x200
/* 1FF8 */ addiu  $t2, $zero, 0xE4
/* 1FFC */ sw     $t7, 0x74($sp)
/* 2000 */ sb     $t8, 0xCC($sp)
/* 2004 */ sw     $t0, 0xB0($sp)
/* 2008 */ sw     $t1, 0xB4($sp)
/* 200C */ sh     $t2, 0xAE($sp)
/* 2010 */ swc1   $f4, 0xA8($sp)
/* 2014 */ lw     $t4, 0x0($t3)
/* 2018 */ addiu  $a0, $sp, 0x6C
/* 201C */ or     $a1, $zero, $zero
/* 2020 */ lw     $t9, 0x8($t4)  # D_8008C9B4[1]
/* 2024 */ jalr   $t9
/* 2028 */ nop
/* 202C */ lw     $gp, 0x20($sp)
.L2030:
/* 2030 */ lw     $t6, 0xE4($sp)
/* 2034 */ lui    $at, 0x41F0
/* 2038 */ mtc1   $at, $f6
/* 203C */ beqz   $t6, .L2054
/* 2040 */ swc1   $f6, 0xA0($sp)
/* 2044 */ lw     $at, GOT_ro($gp)
/* 2048 */ lwc1   $f8, %lo(ro_3C8)($at)
/* 204C */ b      .L2060
/* 2050 */ swc1   $f8, 0x94($sp)
.L2054:
/* 2054 */ lw     $at, GOT_ro($gp)
/* 2058 */ lwc1   $f10, %lo(ro_3CC)($at)
/* 205C */ swc1   $f10, 0x94($sp)
.L2060:
/* 2060 */ lw     $at, GOT_ro($gp)
/* 2064 */ lw     $t2, GOT_D_8008C9B4($gp)
/* 2068 */ lui    $t8, 0x50
/* 206C */ lwc1   $f16, %lo(ro_3D0)($at)
/* 2070 */ lw     $t2, 0x0($t2)
/* 2074 */ lui    $t0, 0x40
/* 2078 */ addiu  $t5, $zero, 0xAF
/* 207C */ addiu  $t7, $zero, 0xFF
/* 2080 */ ori    $t8, $t8, 0x10
/* 2084 */ ori    $t0, $t0, 0x200
/* 2088 */ addiu  $t1, $zero, 0xE4
/* 208C */ sw     $t5, 0x74($sp)
/* 2090 */ sb     $t7, 0xCC($sp)
/* 2094 */ sw     $t8, 0xB0($sp)
/* 2098 */ sw     $t0, 0xB4($sp)
/* 209C */ sh     $t1, 0xAE($sp)
/* 20A0 */ swc1   $f16, 0xA8($sp)
/* 20A4 */ lw     $t3, 0x0($t2)
/* 20A8 */ addiu  $a0, $sp, 0x6C
/* 20AC */ or     $a1, $zero, $zero
/* 20B0 */ lw     $t9, 0x8($t3)  # D_8008C9B4[1]
/* 20B4 */ jalr   $t9
/* 20B8 */ nop
/* 20BC */ lw     $gp, 0x20($sp)
.L20C0:
/* 20C0 */ lw     $t4, 0xE4($sp)
/* 20C4 */ lui    $at, 0x41F0
/* 20C8 */ mtc1   $at, $f18
/* 20CC */ beqz   $t4, .L20E4
/* 20D0 */ swc1   $f18, 0xA0($sp)
/* 20D4 */ lw     $at, GOT_ro($gp)
/* 20D8 */ lwc1   $f4, %lo(ro_3D4)($at)
/* 20DC */ b      .L20F0
/* 20E0 */ swc1   $f4, 0x94($sp)
.L20E4:
/* 20E4 */ lw     $at, GOT_ro($gp)
/* 20E8 */ lwc1   $f6, %lo(ro_3D8)($at)
/* 20EC */ swc1   $f6, 0x94($sp)
.L20F0:
/* 20F0 */ lw     $at, GOT_ro($gp)
/* 20F4 */ lw     $t1, GOT_D_8008C9B4($gp)
/* 20F8 */ lui    $t7, 0x50
/* 20FC */ lwc1   $f8, %lo(ro_3DC)($at)
/* 2100 */ lw     $t1, 0x0($t1)
/* 2104 */ lui    $t8, 0x40
/* 2108 */ addiu  $t6, $zero, 0xAF
/* 210C */ addiu  $t5, $zero, 0xFF
/* 2110 */ ori    $t7, $t7, 0x10
/* 2114 */ ori    $t8, $t8, 0x100
/* 2118 */ addiu  $t0, $zero, 0xE4
/* 211C */ sw     $t6, 0x74($sp)
/* 2120 */ sb     $t5, 0xCC($sp)
/* 2124 */ sw     $t7, 0xB0($sp)
/* 2128 */ sw     $t8, 0xB4($sp)
/* 212C */ sh     $t0, 0xAE($sp)
/* 2130 */ swc1   $f8, 0xA8($sp)
/* 2134 */ lw     $t2, 0x0($t1)
/* 2138 */ addiu  $a0, $sp, 0x6C
/* 213C */ or     $a1, $zero, $zero
/* 2140 */ lw     $t9, 0x8($t2)  # D_8008C9B4[1]
/* 2144 */ jalr   $t9
/* 2148 */ nop
/* 214C */ lw     $gp, 0x20($sp)
.L2150:
/* 2150 */ lw     $t3, 0xE4($sp)
/* 2154 */ lui    $at, 0x41F0
/* 2158 */ mtc1   $at, $f10
/* 215C */ beqz   $t3, .L2174
/* 2160 */ swc1   $f10, 0xA0($sp)
/* 2164 */ lw     $at, GOT_ro($gp)
/* 2168 */ lwc1   $f16, %lo(ro_3E0)($at)
/* 216C */ b      .L2180
/* 2170 */ swc1   $f16, 0x94($sp)
.L2174:
/* 2174 */ lw     $at, GOT_ro($gp)
/* 2178 */ lwc1   $f18, %lo(ro_3E4)($at)
/* 217C */ swc1   $f18, 0x94($sp)
.L2180:
/* 2180 */ lw     $at, GOT_ro($gp)
/* 2184 */ lui    $t5, 0x50
/* 2188 */ lui    $t7, 0x40
/* 218C */ lwc1   $f4, %lo(ro_3E8)($at)
/* 2190 */ addiu  $t4, $zero, 0xAF
/* 2194 */ addiu  $t6, $zero, 0xFF
/* 2198 */ ori    $t5, $t5, 0x10
/* 219C */ ori    $t7, $t7, 0x100
/* 21A0 */ addiu  $t8, $zero, 0xE4
/* 21A4 */ sw     $t4, 0x74($sp)
/* 21A8 */ sb     $t6, 0xCC($sp)
/* 21AC */ sw     $t5, 0xB0($sp)
/* 21B0 */ sw     $t7, 0xB4($sp)
/* 21B4 */ sh     $t8, 0xAE($sp)
/* 21B8 */ b      .LB820
/* 21BC */ swc1   $f4, 0xA8($sp)
.L21C0:
/* 21C0 */ lw     $t0, 0xD8($sp)
/* 21C4 */ bnez   $t0, .L222C
/* 21C8 */ nop
/* 21CC */ mtc1   $zero, $f6
/* 21D0 */ lw     $at, GOT_bss($gp)
/* 21D4 */ mtc1   $zero, $f8
/* 21D8 */ mtc1   $zero, $f10
/* 21DC */ swc1   $f6, %lo(bss_C)($at)
/* 21E0 */ lw     $at, GOT_bss($gp)
/* 21E4 */ lw     $t1, GOT_bss($gp)
/* 21E8 */ swc1   $f8, %lo(bss_10)($at)
/* 21EC */ lw     $at, GOT_bss($gp)
/* 21F0 */ addiu  $t1, $t1, %lo(bss_0)
/* 21F4 */ sw     $t1, 0xD8($sp)
/* 21F8 */ swc1   $f10, %lo(bss_14)($at)
/* 21FC */ lui    $at, 0x3F80
/* 2200 */ mtc1   $at, $f16
/* 2204 */ lw     $at, GOT_bss($gp)
/* 2208 */ swc1   $f16, %lo(bss_8)($at)
/* 220C */ lw     $at, GOT_bss($gp)
/* 2210 */ sh     $zero, %lo(bss_0)($at)
/* 2214 */ lw     $at, GOT_bss($gp)
/* 2218 */ sh     $zero, %lo(bss_2)($at)
/* 221C */ lw     $at, GOT_bss($gp)
/* 2220 */ sh     $zero, %lo(bss_4)($at)
/* 2224 */ lw     $at, GOT_bss($gp)
/* 2228 */ sh     $zero, %lo(bss_6)($at)
.L222C:
/* 222C */ lw     $t9, GOT_func_800155C4($gp)
/* 2230 */ addiu  $a0, $zero, -0x6
/* 2234 */ addiu  $a1, $zero, 0x6
/* 2238 */ jalr   $t9
/* 223C */ nop
/* 2240 */ mtc1   $v0, $f18
/* 2244 */ lw     $t2, 0xD8($sp)
/* 2248 */ lw     $gp, 0x20($sp)
/* 224C */ cvt.s.w $f4, $f18
/* 2250 */ lwc1   $f6, 0x10($t2)
/* 2254 */ lw     $t9, GOT_func_800155C4($gp)
/* 2258 */ addiu  $a0, $zero, -0x64
/* 225C */ addiu  $a1, $zero, 0x64
/* 2260 */ add.s  $f8, $f4, $f6
/* 2264 */ jalr   $t9
/* 2268 */ swc1   $f8, 0xA0($sp)
/* 226C */ lw     $gp, 0x20($sp)
/* 2270 */ mtc1   $v0, $f10
/* 2274 */ addiu  $a0, $zero, -0x64
/* 2278 */ lw     $at, GOT_ro($gp)
/* 227C */ cvt.s.w $f16, $f10
/* 2280 */ lw     $t9, GOT_func_800155C4($gp)
/* 2284 */ lwc1   $f18, %lo(ro_3EC)($at)
/* 2288 */ addiu  $a1, $zero, 0x64
/* 228C */ mul.s  $f4, $f16, $f18
/* 2290 */ jalr   $t9
/* 2294 */ swc1   $f4, 0x90($sp)
/* 2298 */ lw     $gp, 0x20($sp)
/* 229C */ mtc1   $v0, $f6
/* 22A0 */ lui    $t4, 0x40
/* 22A4 */ lw     $at, GOT_ro($gp)
/* 22A8 */ cvt.s.w $f8, $f6
/* 22AC */ lui    $t6, 0x40
/* 22B0 */ lwc1   $f10, %lo(ro_3F0)($at)
/* 22B4 */ lw     $at, GOT_ro($gp)
/* 22B8 */ addiu  $t9, $zero, 0x12
/* 22BC */ addiu  $t3, $zero, 0xFF
/* 22C0 */ mul.s  $f16, $f8, $f10
/* 22C4 */ lwc1   $f18, %lo(ro_3F4)($at)
/* 22C8 */ ori    $t4, $t4, 0x10
/* 22CC */ ori    $t6, $t6, 0x8
/* 22D0 */ addiu  $t5, $zero, 0xE4
/* 22D4 */ sw     $t9, 0x74($sp)
/* 22D8 */ sb     $t3, 0xCC($sp)
/* 22DC */ swc1   $f16, 0x98($sp)
/* 22E0 */ sw     $t4, 0xB0($sp)
/* 22E4 */ sw     $t6, 0xB4($sp)
/* 22E8 */ sh     $t5, 0xAE($sp)
/* 22EC */ b      .LB820
/* 22F0 */ swc1   $f18, 0xA8($sp)
.L22F4:
/* 22F4 */ lw     $t7, 0xD8($sp)
/* 22F8 */ bnel   $t7, $zero, .L2364
/* 22FC */ lui    $at, 0xC1D0
/* 2300 */ mtc1   $zero, $f4
/* 2304 */ lw     $at, GOT_bss($gp)
/* 2308 */ mtc1   $zero, $f6
/* 230C */ mtc1   $zero, $f8
/* 2310 */ swc1   $f4, %lo(bss_C)($at)
/* 2314 */ lw     $at, GOT_bss($gp)
/* 2318 */ lw     $t8, GOT_bss($gp)
/* 231C */ swc1   $f6, %lo(bss_10)($at)
/* 2320 */ lw     $at, GOT_bss($gp)
/* 2324 */ addiu  $t8, $t8, %lo(bss_0)
/* 2328 */ sw     $t8, 0xD8($sp)
/* 232C */ swc1   $f8, %lo(bss_14)($at)
/* 2330 */ lui    $at, 0x3F80
/* 2334 */ mtc1   $at, $f10
/* 2338 */ lw     $at, GOT_bss($gp)
/* 233C */ swc1   $f10, %lo(bss_8)($at)
/* 2340 */ lw     $at, GOT_bss($gp)
/* 2344 */ sh     $zero, %lo(bss_0)($at)
/* 2348 */ lw     $at, GOT_bss($gp)
/* 234C */ sh     $zero, %lo(bss_2)($at)
/* 2350 */ lw     $at, GOT_bss($gp)
/* 2354 */ sh     $zero, %lo(bss_4)($at)
/* 2358 */ lw     $at, GOT_bss($gp)
/* 235C */ sh     $zero, %lo(bss_6)($at)
/* 2360 */ lui    $at, 0xC1D0
.L2364:
/* 2364 */ mtc1   $at, $f16
/* 2368 */ lw     $at, GOT_ro($gp)
/* 236C */ lui    $t2, 0x10
/* 2370 */ addiu  $t0, $zero, 0x23
/* 2374 */ lwc1   $f18, %lo(ro_3F8)($at)
/* 2378 */ addiu  $t1, $zero, 0x9B
/* 237C */ ori    $t2, $t2, 0x210
/* 2380 */ addiu  $t9, $zero, 0x91
/* 2384 */ sw     $t0, 0x74($sp)
/* 2388 */ sb     $t1, 0xCC($sp)
/* 238C */ sw     $t2, 0xB0($sp)
/* 2390 */ sh     $t9, 0xAE($sp)
/* 2394 */ swc1   $f16, 0xA4($sp)
/* 2398 */ b      .LB820
/* 239C */ swc1   $f18, 0xA8($sp)
.L23A0:
/* 23A0 */ lw     $t3, 0xD8($sp)
/* 23A4 */ bnel   $t3, $zero, .L2410
/* 23A8 */ lui    $at, 0xC1D0
/* 23AC */ mtc1   $zero, $f4
/* 23B0 */ lw     $at, GOT_bss($gp)
/* 23B4 */ mtc1   $zero, $f6
/* 23B8 */ mtc1   $zero, $f8
/* 23BC */ swc1   $f4, %lo(bss_C)($at)
/* 23C0 */ lw     $at, GOT_bss($gp)
/* 23C4 */ lw     $t4, GOT_bss($gp)
/* 23C8 */ swc1   $f6, %lo(bss_10)($at)
/* 23CC */ lw     $at, GOT_bss($gp)
/* 23D0 */ addiu  $t4, $t4, %lo(bss_0)
/* 23D4 */ sw     $t4, 0xD8($sp)
/* 23D8 */ swc1   $f8, %lo(bss_14)($at)
/* 23DC */ lui    $at, 0x3F80
/* 23E0 */ mtc1   $at, $f10
/* 23E4 */ lw     $at, GOT_bss($gp)
/* 23E8 */ swc1   $f10, %lo(bss_8)($at)
/* 23EC */ lw     $at, GOT_bss($gp)
/* 23F0 */ sh     $zero, %lo(bss_0)($at)
/* 23F4 */ lw     $at, GOT_bss($gp)
/* 23F8 */ sh     $zero, %lo(bss_2)($at)
/* 23FC */ lw     $at, GOT_bss($gp)
/* 2400 */ sh     $zero, %lo(bss_4)($at)
/* 2404 */ lw     $at, GOT_bss($gp)
/* 2408 */ sh     $zero, %lo(bss_6)($at)
/* 240C */ lui    $at, 0xC1D0
.L2410:
/* 2410 */ mtc1   $at, $f16
/* 2414 */ lw     $at, GOT_ro($gp)
/* 2418 */ lui    $t7, 0xA10
/* 241C */ addiu  $t6, $zero, 0x23
/* 2420 */ lwc1   $f18, %lo(ro_3FC)($at)
/* 2424 */ addiu  $t5, $zero, 0x9B
/* 2428 */ ori    $t7, $t7, 0x210
/* 242C */ addiu  $t8, $zero, 0x91
/* 2430 */ sw     $t6, 0x74($sp)
/* 2434 */ sb     $t5, 0xCC($sp)
/* 2438 */ sw     $t7, 0xB0($sp)
/* 243C */ sh     $t8, 0xAE($sp)
/* 2440 */ swc1   $f16, 0xA4($sp)
/* 2444 */ b      .LB820
/* 2448 */ swc1   $f18, 0xA8($sp)
.L244C:
/* 244C */ lw     $t0, 0xD8($sp)
/* 2450 */ bnel   $t0, $zero, .L24BC
/* 2454 */ lui    $at, 0xC1D0
/* 2458 */ mtc1   $zero, $f4
/* 245C */ lw     $at, GOT_bss($gp)
/* 2460 */ mtc1   $zero, $f6
/* 2464 */ mtc1   $zero, $f8
/* 2468 */ swc1   $f4, %lo(bss_C)($at)
/* 246C */ lw     $at, GOT_bss($gp)
/* 2470 */ lw     $t1, GOT_bss($gp)
/* 2474 */ swc1   $f6, %lo(bss_10)($at)
/* 2478 */ lw     $at, GOT_bss($gp)
/* 247C */ addiu  $t1, $t1, %lo(bss_0)
/* 2480 */ sw     $t1, 0xD8($sp)
/* 2484 */ swc1   $f8, %lo(bss_14)($at)
/* 2488 */ lui    $at, 0x3F80
/* 248C */ mtc1   $at, $f10
/* 2490 */ lw     $at, GOT_bss($gp)
/* 2494 */ swc1   $f10, %lo(bss_8)($at)
/* 2498 */ lw     $at, GOT_bss($gp)
/* 249C */ sh     $zero, %lo(bss_0)($at)
/* 24A0 */ lw     $at, GOT_bss($gp)
/* 24A4 */ sh     $zero, %lo(bss_2)($at)
/* 24A8 */ lw     $at, GOT_bss($gp)
/* 24AC */ sh     $zero, %lo(bss_4)($at)
/* 24B0 */ lw     $at, GOT_bss($gp)
/* 24B4 */ sh     $zero, %lo(bss_6)($at)
/* 24B8 */ lui    $at, 0xC1D0
.L24BC:
/* 24BC */ mtc1   $at, $f16
/* 24C0 */ lw     $at, GOT_ro($gp)
/* 24C4 */ lui    $t3, 0xA10
/* 24C8 */ addiu  $t2, $zero, 0x37
/* 24CC */ lwc1   $f18, %lo(ro_400)($at)
/* 24D0 */ addiu  $t9, $zero, 0x9B
/* 24D4 */ ori    $t3, $t3, 0x210
/* 24D8 */ addiu  $t4, $zero, 0x73
/* 24DC */ sw     $t2, 0x74($sp)
/* 24E0 */ sb     $t9, 0xCC($sp)
/* 24E4 */ sw     $t3, 0xB0($sp)
/* 24E8 */ sh     $t4, 0xAE($sp)
/* 24EC */ swc1   $f16, 0xA4($sp)
/* 24F0 */ b      .LB820
/* 24F4 */ swc1   $f18, 0xA8($sp)
.L24F8:
/* 24F8 */ lw     $t6, 0xD8($sp)
/* 24FC */ bnez   $t6, .L2564
/* 2500 */ nop
/* 2504 */ mtc1   $zero, $f4
/* 2508 */ lw     $at, GOT_bss($gp)
/* 250C */ mtc1   $zero, $f6
/* 2510 */ mtc1   $zero, $f8
/* 2514 */ swc1   $f4, %lo(bss_C)($at)
/* 2518 */ lw     $at, GOT_bss($gp)
/* 251C */ lw     $t5, GOT_bss($gp)
/* 2520 */ swc1   $f6, %lo(bss_10)($at)
/* 2524 */ lw     $at, GOT_bss($gp)
/* 2528 */ addiu  $t5, $t5, %lo(bss_0)
/* 252C */ sw     $t5, 0xD8($sp)
/* 2530 */ swc1   $f8, %lo(bss_14)($at)
/* 2534 */ lui    $at, 0x3F80
/* 2538 */ mtc1   $at, $f10
/* 253C */ lw     $at, GOT_bss($gp)
/* 2540 */ swc1   $f10, %lo(bss_8)($at)
/* 2544 */ lw     $at, GOT_bss($gp)
/* 2548 */ sh     $zero, %lo(bss_0)($at)
/* 254C */ lw     $at, GOT_bss($gp)
/* 2550 */ sh     $zero, %lo(bss_2)($at)
/* 2554 */ lw     $at, GOT_bss($gp)
/* 2558 */ sh     $zero, %lo(bss_4)($at)
/* 255C */ lw     $at, GOT_bss($gp)
/* 2560 */ sh     $zero, %lo(bss_6)($at)
.L2564:
/* 2564 */ lw     $t9, GOT_func_800155C4($gp)
/* 2568 */ addiu  $a0, $zero, -0x1E
/* 256C */ addiu  $a1, $zero, 0x1E
/* 2570 */ jalr   $t9
/* 2574 */ nop
/* 2578 */ lw     $gp, 0x20($sp)
/* 257C */ mtc1   $v0, $f16
/* 2580 */ addiu  $a0, $zero, 0x14
/* 2584 */ lw     $at, GOT_ro($gp)
/* 2588 */ cvt.s.w $f18, $f16
/* 258C */ lw     $t9, GOT_func_800155C4($gp)
/* 2590 */ lwc1   $f4, %lo(ro_404)($at)
/* 2594 */ addiu  $a1, $zero, 0x1E
/* 2598 */ mul.s  $f6, $f18, $f4
/* 259C */ jalr   $t9
/* 25A0 */ swc1   $f6, 0x90($sp)
/* 25A4 */ lw     $gp, 0x20($sp)
/* 25A8 */ mtc1   $v0, $f8
/* 25AC */ addiu  $a0, $zero, -0x1E
/* 25B0 */ lw     $at, GOT_ro($gp)
/* 25B4 */ cvt.s.w $f10, $f8
/* 25B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 25BC */ lwc1   $f16, %lo(ro_408)($at)
/* 25C0 */ addiu  $a1, $zero, 0x1E
/* 25C4 */ mul.s  $f18, $f10, $f16
/* 25C8 */ jalr   $t9
/* 25CC */ swc1   $f18, 0x94($sp)
/* 25D0 */ lw     $gp, 0x20($sp)
/* 25D4 */ mtc1   $v0, $f4
/* 25D8 */ mtc1   $zero, $f18
/* 25DC */ lw     $at, GOT_ro($gp)
/* 25E0 */ cvt.s.w $f6, $f4
/* 25E4 */ mtc1   $zero, $f4
/* 25E8 */ lwc1   $f8, %lo(ro_40C)($at)
/* 25EC */ lui    $at, 0xC1D0
/* 25F0 */ mtc1   $at, $f16
/* 25F4 */ lui    $at, 0x3F80
/* 25F8 */ mul.s  $f10, $f6, $f8
/* 25FC */ mtc1   $zero, $f6
/* 2600 */ mtc1   $at, $f8
/* 2604 */ lw     $t7, 0xD0($sp)
/* 2608 */ lw     $t9, GOT_func_80015DAC($gp)
/* 260C */ sh     $zero, 0x40($sp)
/* 2610 */ sh     $zero, 0x3E($sp)
/* 2614 */ swc1   $f10, 0x98($sp)
/* 2618 */ swc1   $f18, 0x48($sp)
/* 261C */ swc1   $f4, 0x4C($sp)
/* 2620 */ swc1   $f16, 0xA4($sp)
/* 2624 */ swc1   $f6, 0x50($sp)
/* 2628 */ swc1   $f8, 0x44($sp)
/* 262C */ lh     $t8, 0x0($t7)
/* 2630 */ or     $a1, $sp, $zero
/* 2634 */ addiu  $a1, $a1, 0x9C
/* 2638 */ addiu  $a0, $sp, 0x3C
/* 263C */ jalr   $t9
/* 2640 */ sh     $t8, 0x3C($sp)
/* 2644 */ lw     $gp, 0x20($sp)
/* 2648 */ lui    $t2, 0x300
/* 264C */ addiu  $t0, $zero, 0x91
/* 2650 */ lw     $at, GOT_ro($gp)
/* 2654 */ addiu  $t1, $zero, 0xFF
/* 2658 */ ori    $t2, $t2, 0x10
/* 265C */ lwc1   $f10, %lo(ro_410)($at)
/* 2660 */ lui    $t9, 0x260
/* 2664 */ addiu  $t3, $zero, 0xE4
/* 2668 */ sw     $t0, 0x74($sp)
/* 266C */ sb     $t1, 0xCC($sp)
/* 2670 */ sw     $t2, 0xB0($sp)
/* 2674 */ sw     $t9, 0xB4($sp)
/* 2678 */ sh     $t3, 0xAE($sp)
/* 267C */ b      .LB820
/* 2680 */ swc1   $f10, 0xA8($sp)
.L2684:
/* 2684 */ lw     $t9, GOT_func_800155C4($gp)
/* 2688 */ addiu  $a0, $zero, -0xA
/* 268C */ addiu  $a1, $zero, 0xA
/* 2690 */ jalr   $t9
/* 2694 */ nop
/* 2698 */ lw     $gp, 0x20($sp)
/* 269C */ mtc1   $v0, $f16
/* 26A0 */ addiu  $a0, $zero, -0xA
/* 26A4 */ lw     $at, GOT_ro($gp)
/* 26A8 */ cvt.s.w $f18, $f16
/* 26AC */ lw     $t9, GOT_func_800155C4($gp)
/* 26B0 */ lwc1   $f4, %lo(ro_414)($at)
/* 26B4 */ addiu  $a1, $zero, 0xA
/* 26B8 */ mul.s  $f6, $f18, $f4
/* 26BC */ jalr   $t9
/* 26C0 */ swc1   $f6, 0x9C($sp)
/* 26C4 */ lw     $gp, 0x20($sp)
/* 26C8 */ mtc1   $v0, $f8
/* 26CC */ addiu  $a0, $zero, -0xA
/* 26D0 */ lw     $at, GOT_ro($gp)
/* 26D4 */ cvt.s.w $f10, $f8
/* 26D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 26DC */ lwc1   $f16, %lo(ro_418)($at)
/* 26E0 */ addiu  $a1, $zero, 0xA
/* 26E4 */ mul.s  $f18, $f10, $f16
/* 26E8 */ jalr   $t9
/* 26EC */ swc1   $f18, 0xA0($sp)
/* 26F0 */ lw     $gp, 0x20($sp)
/* 26F4 */ mtc1   $v0, $f4
/* 26F8 */ addiu  $a0, $zero, 0xA
/* 26FC */ lw     $at, GOT_ro($gp)
/* 2700 */ cvt.s.w $f6, $f4
/* 2704 */ lw     $t9, GOT_func_800155C4($gp)
/* 2708 */ lwc1   $f8, %lo(ro_41C)($at)
/* 270C */ addiu  $a1, $zero, 0x14
/* 2710 */ mul.s  $f10, $f6, $f8
/* 2714 */ jalr   $t9
/* 2718 */ swc1   $f10, 0xA4($sp)
/* 271C */ lw     $gp, 0x20($sp)
/* 2720 */ mtc1   $v0, $f16
/* 2724 */ addiu  $a0, $zero, 0x64
/* 2728 */ lw     $at, GOT_ro($gp)
/* 272C */ cvt.s.w $f18, $f16
/* 2730 */ lw     $t9, GOT_func_800155C4($gp)
/* 2734 */ lwc1   $f4, %lo(ro_420)($at)
/* 2738 */ addiu  $a1, $zero, 0x96
/* 273C */ mul.s  $f6, $f18, $f4
/* 2740 */ jalr   $t9
/* 2744 */ swc1   $f6, 0xA8($sp)
/* 2748 */ lw     $t5, 0xE4($sp)
/* 274C */ lui    $t6, 0x8048
/* 2750 */ addiu  $t4, $zero, 0xFF
/* 2754 */ ori    $t6, $t6, 0x110
/* 2758 */ lw     $gp, 0x20($sp)
/* 275C */ sw     $v0, 0x74($sp)
/* 2760 */ sb     $t4, 0xCC($sp)
/* 2764 */ beqz   $t5, .L2778
/* 2768 */ sw     $t6, 0xB0($sp)
/* 276C */ lui    $t7, 0xC048
/* 2770 */ ori    $t7, $t7, 0x110
/* 2774 */ sw     $t7, 0xB0($sp)
.L2778:
/* 2778 */ addiu  $t8, $zero, 0x85
/* 277C */ b      .LB820
/* 2780 */ sh     $t8, 0xAE($sp)
.L2784:
/* 2784 */ lw     $t9, GOT_func_800155C4($gp)
/* 2788 */ addiu  $a0, $zero, -0xA
/* 278C */ addiu  $a1, $zero, 0xA
/* 2790 */ jalr   $t9
/* 2794 */ nop
/* 2798 */ lw     $gp, 0x20($sp)
/* 279C */ mtc1   $v0, $f8
/* 27A0 */ addiu  $a0, $zero, -0xA
/* 27A4 */ lw     $at, GOT_ro($gp)
/* 27A8 */ cvt.s.w $f10, $f8
/* 27AC */ lw     $t9, GOT_func_800155C4($gp)
/* 27B0 */ lwc1   $f16, %lo(ro_424)($at)
/* 27B4 */ addiu  $a1, $zero, 0xA
/* 27B8 */ mul.s  $f18, $f10, $f16
/* 27BC */ jalr   $t9
/* 27C0 */ swc1   $f18, 0x9C($sp)
/* 27C4 */ lw     $gp, 0x20($sp)
/* 27C8 */ mtc1   $v0, $f4
/* 27CC */ addiu  $a0, $zero, -0xA
/* 27D0 */ lw     $at, GOT_ro($gp)
/* 27D4 */ cvt.s.w $f6, $f4
/* 27D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 27DC */ lwc1   $f8, %lo(ro_428)($at)
/* 27E0 */ addiu  $a1, $zero, 0xA
/* 27E4 */ mul.s  $f10, $f6, $f8
/* 27E8 */ jalr   $t9
/* 27EC */ swc1   $f10, 0xA0($sp)
/* 27F0 */ lw     $gp, 0x20($sp)
/* 27F4 */ mtc1   $v0, $f16
/* 27F8 */ addiu  $a0, $zero, 0xA
/* 27FC */ lw     $at, GOT_ro($gp)
/* 2800 */ cvt.s.w $f18, $f16
/* 2804 */ lw     $t9, GOT_func_800155C4($gp)
/* 2808 */ lwc1   $f4, %lo(ro_42C)($at)
/* 280C */ addiu  $a1, $zero, 0x14
/* 2810 */ mul.s  $f6, $f18, $f4
/* 2814 */ jalr   $t9
/* 2818 */ swc1   $f6, 0xA4($sp)
/* 281C */ lw     $gp, 0x20($sp)
/* 2820 */ mtc1   $v0, $f8
/* 2824 */ addiu  $a0, $zero, 0x64
/* 2828 */ lw     $at, GOT_ro($gp)
/* 282C */ cvt.s.w $f10, $f8
/* 2830 */ lw     $t9, GOT_func_800155C4($gp)
/* 2834 */ lwc1   $f16, %lo(ro_430)($at)
/* 2838 */ addiu  $a1, $zero, 0x96
/* 283C */ mul.s  $f18, $f10, $f16
/* 2840 */ jalr   $t9
/* 2844 */ swc1   $f18, 0xA8($sp)
/* 2848 */ lw     $t2, 0xE4($sp)
/* 284C */ lui    $t1, 0x8048
/* 2850 */ addiu  $t0, $zero, 0xFF
/* 2854 */ ori    $t1, $t1, 0x110
/* 2858 */ lw     $gp, 0x20($sp)
/* 285C */ sw     $v0, 0x74($sp)
/* 2860 */ sb     $t0, 0xCC($sp)
/* 2864 */ beqz   $t2, .L2878
/* 2868 */ sw     $t1, 0xB0($sp)
/* 286C */ lui    $t9, 0xC048
/* 2870 */ ori    $t9, $t9, 0x110
/* 2874 */ sw     $t9, 0xB0($sp)
.L2878:
/* 2878 */ addiu  $t3, $zero, 0x84
/* 287C */ b      .LB820
/* 2880 */ sh     $t3, 0xAE($sp)
.L2884:
/* 2884 */ lw     $t9, GOT_func_800155C4($gp)
/* 2888 */ addiu  $a0, $zero, -0xA
/* 288C */ addiu  $a1, $zero, 0xA
/* 2890 */ jalr   $t9
/* 2894 */ nop
/* 2898 */ lw     $gp, 0x20($sp)
/* 289C */ mtc1   $v0, $f4
/* 28A0 */ addiu  $a0, $zero, -0xA
/* 28A4 */ lw     $at, GOT_ro($gp)
/* 28A8 */ cvt.s.w $f6, $f4
/* 28AC */ lw     $t9, GOT_func_800155C4($gp)
/* 28B0 */ lwc1   $f8, %lo(ro_434)($at)
/* 28B4 */ addiu  $a1, $zero, 0xA
/* 28B8 */ mul.s  $f10, $f6, $f8
/* 28BC */ jalr   $t9
/* 28C0 */ swc1   $f10, 0x9C($sp)
/* 28C4 */ lw     $gp, 0x20($sp)
/* 28C8 */ mtc1   $v0, $f16
/* 28CC */ addiu  $a0, $zero, -0xA
/* 28D0 */ lw     $at, GOT_ro($gp)
/* 28D4 */ cvt.s.w $f18, $f16
/* 28D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 28DC */ lwc1   $f4, %lo(ro_438)($at)
/* 28E0 */ addiu  $a1, $zero, 0xA
/* 28E4 */ mul.s  $f6, $f18, $f4
/* 28E8 */ jalr   $t9
/* 28EC */ swc1   $f6, 0xA0($sp)
/* 28F0 */ lw     $gp, 0x20($sp)
/* 28F4 */ mtc1   $v0, $f8
/* 28F8 */ addiu  $a0, $zero, 0xA
/* 28FC */ lw     $at, GOT_ro($gp)
/* 2900 */ cvt.s.w $f10, $f8
/* 2904 */ lw     $t9, GOT_func_800155C4($gp)
/* 2908 */ lwc1   $f16, %lo(ro_43C)($at)
/* 290C */ addiu  $a1, $zero, 0x14
/* 2910 */ mul.s  $f18, $f10, $f16
/* 2914 */ jalr   $t9
/* 2918 */ swc1   $f18, 0xA4($sp)
/* 291C */ lw     $gp, 0x20($sp)
/* 2920 */ mtc1   $v0, $f4
/* 2924 */ addiu  $a0, $zero, 0x64
/* 2928 */ lw     $at, GOT_ro($gp)
/* 292C */ cvt.s.w $f6, $f4
/* 2930 */ lw     $t9, GOT_func_800155C4($gp)
/* 2934 */ lwc1   $f8, %lo(ro_440)($at)
/* 2938 */ addiu  $a1, $zero, 0x96
/* 293C */ mul.s  $f10, $f6, $f8
/* 2940 */ jalr   $t9
/* 2944 */ swc1   $f10, 0xA8($sp)
/* 2948 */ lw     $t5, 0xE4($sp)
/* 294C */ lui    $t6, 0x8048
/* 2950 */ addiu  $t4, $zero, 0xFF
/* 2954 */ ori    $t6, $t6, 0x110
/* 2958 */ lw     $gp, 0x20($sp)
/* 295C */ sw     $v0, 0x74($sp)
/* 2960 */ sb     $t4, 0xCC($sp)
/* 2964 */ beqz   $t5, .L2978
/* 2968 */ sw     $t6, 0xB0($sp)
/* 296C */ lui    $t7, 0xC048
/* 2970 */ ori    $t7, $t7, 0x110
/* 2974 */ sw     $t7, 0xB0($sp)
.L2978:
/* 2978 */ addiu  $t8, $zero, 0x32
/* 297C */ b      .LB820
/* 2980 */ sh     $t8, 0xAE($sp)
.L2984:
/* 2984 */ lw     $t9, GOT_func_800155C4($gp)
/* 2988 */ addiu  $a0, $zero, -0xA
/* 298C */ addiu  $a1, $zero, 0xA
/* 2990 */ jalr   $t9
/* 2994 */ nop
/* 2998 */ lw     $gp, 0x20($sp)
/* 299C */ mtc1   $v0, $f16
/* 29A0 */ addiu  $a0, $zero, -0xA
/* 29A4 */ lw     $at, GOT_ro($gp)
/* 29A8 */ cvt.s.w $f18, $f16
/* 29AC */ lw     $t9, GOT_func_800155C4($gp)
/* 29B0 */ lwc1   $f4, %lo(ro_444)($at)
/* 29B4 */ addiu  $a1, $zero, 0xA
/* 29B8 */ mul.s  $f6, $f18, $f4
/* 29BC */ jalr   $t9
/* 29C0 */ swc1   $f6, 0x9C($sp)
/* 29C4 */ lw     $gp, 0x20($sp)
/* 29C8 */ mtc1   $v0, $f8
/* 29CC */ addiu  $a0, $zero, -0xA
/* 29D0 */ lw     $at, GOT_ro($gp)
/* 29D4 */ cvt.s.w $f10, $f8
/* 29D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 29DC */ lwc1   $f16, %lo(ro_448)($at)
/* 29E0 */ addiu  $a1, $zero, 0xA
/* 29E4 */ mul.s  $f18, $f10, $f16
/* 29E8 */ jalr   $t9
/* 29EC */ swc1   $f18, 0xA0($sp)
/* 29F0 */ lw     $gp, 0x20($sp)
/* 29F4 */ mtc1   $v0, $f4
/* 29F8 */ addiu  $a0, $zero, 0xA
/* 29FC */ lw     $at, GOT_ro($gp)
/* 2A00 */ cvt.s.w $f6, $f4
/* 2A04 */ lw     $t9, GOT_func_800155C4($gp)
/* 2A08 */ lwc1   $f8, %lo(ro_44C)($at)
/* 2A0C */ addiu  $a1, $zero, 0x14
/* 2A10 */ mul.s  $f10, $f6, $f8
/* 2A14 */ jalr   $t9
/* 2A18 */ swc1   $f10, 0xA4($sp)
/* 2A1C */ lw     $gp, 0x20($sp)
/* 2A20 */ mtc1   $v0, $f16
/* 2A24 */ addiu  $a0, $zero, 0x64
/* 2A28 */ lw     $at, GOT_ro($gp)
/* 2A2C */ cvt.s.w $f18, $f16
/* 2A30 */ lw     $t9, GOT_func_800155C4($gp)
/* 2A34 */ lwc1   $f4, %lo(ro_450)($at)
/* 2A38 */ addiu  $a1, $zero, 0x96
/* 2A3C */ mul.s  $f6, $f18, $f4
/* 2A40 */ jalr   $t9
/* 2A44 */ swc1   $f6, 0xA8($sp)
/* 2A48 */ lw     $t2, 0xE4($sp)
/* 2A4C */ lui    $t1, 0x8048
/* 2A50 */ addiu  $t0, $zero, 0xFF
/* 2A54 */ ori    $t1, $t1, 0x110
/* 2A58 */ lw     $gp, 0x20($sp)
/* 2A5C */ sw     $v0, 0x74($sp)
/* 2A60 */ sb     $t0, 0xCC($sp)
/* 2A64 */ beqz   $t2, .L2A78
/* 2A68 */ sw     $t1, 0xB0($sp)
/* 2A6C */ lui    $t9, 0xC048
/* 2A70 */ ori    $t9, $t9, 0x110
/* 2A74 */ sw     $t9, 0xB0($sp)
.L2A78:
/* 2A78 */ addiu  $t3, $zero, 0x157
/* 2A7C */ b      .LB820
/* 2A80 */ sh     $t3, 0xAE($sp)
.L2A84:
/* 2A84 */ lw     $t4, 0xE4($sp)
/* 2A88 */ beql   $t4, $zero, .L2AA0
/* 2A8C */ sw     $zero, 0x64($sp)
/* 2A90 */ lbu    $t6, 0x0($t4)
/* 2A94 */ b      .L2AA0
/* 2A98 */ sw     $t6, 0x64($sp)
/* 2A9C */ sw     $zero, 0x64($sp)
.L2AA0:
/* 2AA0 */ lw     $t5, 0x64($sp)
/* 2AA4 */ addiu  $at, $zero, 0x1
/* 2AA8 */ bnel   $t5, $at, .L2AFC
/* 2AAC */ lw     $t0, 0x64($sp)
/* 2AB0 */ lw     $t9, GOT_func_800155C4($gp)
/* 2AB4 */ addiu  $a0, $zero, 0xA
/* 2AB8 */ addiu  $a1, $zero, 0x14
/* 2ABC */ jalr   $t9
/* 2AC0 */ nop
/* 2AC4 */ lw     $gp, 0x20($sp)
/* 2AC8 */ mtc1   $v0, $f8
/* 2ACC */ lui    $t7, 0x4C
/* 2AD0 */ lw     $at, GOT_ro($gp)
/* 2AD4 */ cvt.s.w $f10, $f8
/* 2AD8 */ ori    $t7, $t7, 0x800
/* 2ADC */ lwc1   $f16, %lo(ro_454)($at)
/* 2AE0 */ addiu  $t8, $zero, 0x202
/* 2AE4 */ sw     $t7, 0xB0($sp)
/* 2AE8 */ sw     $t8, 0xB4($sp)
/* 2AEC */ mul.s  $f18, $f10, $f16
/* 2AF0 */ b      .L2B94
/* 2AF4 */ swc1   $f18, 0xA8($sp)
/* 2AF8 */ lw     $t0, 0x64($sp)
.L2AFC:
/* 2AFC */ addiu  $at, $zero, 0x2
/* 2B00 */ bne    $t0, $at, .L2B50
/* 2B04 */ nop
/* 2B08 */ lw     $t9, GOT_func_800155C4($gp)
/* 2B0C */ addiu  $a0, $zero, 0xA
/* 2B10 */ addiu  $a1, $zero, 0x14
/* 2B14 */ jalr   $t9
/* 2B18 */ nop
/* 2B1C */ lw     $gp, 0x20($sp)
/* 2B20 */ mtc1   $v0, $f4
/* 2B24 */ lui    $t1, 0x4C
/* 2B28 */ lw     $at, GOT_ro($gp)
/* 2B2C */ cvt.s.w $f6, $f4
/* 2B30 */ ori    $t1, $t1, 0x800
/* 2B34 */ lwc1   $f8, %lo(ro_458)($at)
/* 2B38 */ addiu  $t2, $zero, 0x102
/* 2B3C */ sw     $t1, 0xB0($sp)
/* 2B40 */ sw     $t2, 0xB4($sp)
/* 2B44 */ mul.s  $f10, $f6, $f8
/* 2B48 */ b      .L2B94
/* 2B4C */ swc1   $f10, 0xA8($sp)
.L2B50:
/* 2B50 */ lw     $t9, GOT_func_800155C4($gp)
/* 2B54 */ addiu  $a0, $zero, 0x12
/* 2B58 */ addiu  $a1, $zero, 0x14
/* 2B5C */ jalr   $t9
/* 2B60 */ nop
/* 2B64 */ lw     $gp, 0x20($sp)
/* 2B68 */ mtc1   $v0, $f16
/* 2B6C */ lui    $t9, 0xC
/* 2B70 */ lw     $at, GOT_ro($gp)
/* 2B74 */ cvt.s.w $f18, $f16
/* 2B78 */ ori    $t9, $t9, 0x800
/* 2B7C */ lwc1   $f4, %lo(ro_45C)($at)
/* 2B80 */ addiu  $t3, $zero, 0x2
/* 2B84 */ sw     $t9, 0xB0($sp)
/* 2B88 */ sw     $t3, 0xB4($sp)
/* 2B8C */ mul.s  $f6, $f18, $f4
/* 2B90 */ swc1   $f6, 0xA8($sp)
.L2B94:
/* 2B94 */ addiu  $t4, $zero, 0x1
/* 2B98 */ addiu  $t6, $zero, 0x60
/* 2B9C */ addiu  $t5, $zero, 0x85
/* 2BA0 */ sw     $t4, 0x74($sp)
/* 2BA4 */ sb     $t6, 0xCC($sp)
/* 2BA8 */ b      .LB820
/* 2BAC */ sh     $t5, 0xAE($sp)
.L2BB0:
/* 2BB0 */ lw     $t7, 0xE4($sp)
/* 2BB4 */ beql   $t7, $zero, .L2BCC
/* 2BB8 */ sw     $zero, 0x64($sp)
/* 2BBC */ lbu    $t8, 0x0($t7)
/* 2BC0 */ b      .L2BCC
/* 2BC4 */ sw     $t8, 0x64($sp)
/* 2BC8 */ sw     $zero, 0x64($sp)
.L2BCC:
/* 2BCC */ lw     $t0, 0x64($sp)
/* 2BD0 */ addiu  $at, $zero, 0x1
/* 2BD4 */ bnel   $t0, $at, .L2C28
/* 2BD8 */ lw     $t9, 0x64($sp)
/* 2BDC */ lw     $t9, GOT_func_800155C4($gp)
/* 2BE0 */ addiu  $a0, $zero, 0xA
/* 2BE4 */ addiu  $a1, $zero, 0x14
/* 2BE8 */ jalr   $t9
/* 2BEC */ nop
/* 2BF0 */ lw     $gp, 0x20($sp)
/* 2BF4 */ mtc1   $v0, $f8
/* 2BF8 */ lui    $t1, 0x4C
/* 2BFC */ lw     $at, GOT_ro($gp)
/* 2C00 */ cvt.s.w $f10, $f8
/* 2C04 */ ori    $t1, $t1, 0x800
/* 2C08 */ lwc1   $f16, %lo(ro_460)($at)
/* 2C0C */ addiu  $t2, $zero, 0x202
/* 2C10 */ sw     $t1, 0xB0($sp)
/* 2C14 */ sw     $t2, 0xB4($sp)
/* 2C18 */ mul.s  $f18, $f10, $f16
/* 2C1C */ b      .L2CC0
/* 2C20 */ swc1   $f18, 0xA8($sp)
/* 2C24 */ lw     $t9, 0x64($sp)
.L2C28:
/* 2C28 */ addiu  $at, $zero, 0x2
/* 2C2C */ bne    $t9, $at, .L2C7C
/* 2C30 */ nop
/* 2C34 */ lw     $t9, GOT_func_800155C4($gp)
/* 2C38 */ addiu  $a0, $zero, 0xA
/* 2C3C */ addiu  $a1, $zero, 0x14
/* 2C40 */ jalr   $t9
/* 2C44 */ nop
/* 2C48 */ lw     $gp, 0x20($sp)
/* 2C4C */ mtc1   $v0, $f4
/* 2C50 */ lui    $t3, 0x4C
/* 2C54 */ lw     $at, GOT_ro($gp)
/* 2C58 */ cvt.s.w $f6, $f4
/* 2C5C */ ori    $t3, $t3, 0x800
/* 2C60 */ lwc1   $f8, %lo(ro_464)($at)
/* 2C64 */ addiu  $t4, $zero, 0x102
/* 2C68 */ sw     $t3, 0xB0($sp)
/* 2C6C */ sw     $t4, 0xB4($sp)
/* 2C70 */ mul.s  $f10, $f6, $f8
/* 2C74 */ b      .L2CC0
/* 2C78 */ swc1   $f10, 0xA8($sp)
.L2C7C:
/* 2C7C */ lw     $t9, GOT_func_800155C4($gp)
/* 2C80 */ addiu  $a0, $zero, 0x12
/* 2C84 */ addiu  $a1, $zero, 0x14
/* 2C88 */ jalr   $t9
/* 2C8C */ nop
/* 2C90 */ lw     $gp, 0x20($sp)
/* 2C94 */ mtc1   $v0, $f16
/* 2C98 */ lui    $t6, 0xC
/* 2C9C */ lw     $at, GOT_ro($gp)
/* 2CA0 */ cvt.s.w $f18, $f16
/* 2CA4 */ ori    $t6, $t6, 0x800
/* 2CA8 */ lwc1   $f4, %lo(ro_468)($at)
/* 2CAC */ addiu  $t5, $zero, 0x2
/* 2CB0 */ sw     $t6, 0xB0($sp)
/* 2CB4 */ sw     $t5, 0xB4($sp)
/* 2CB8 */ mul.s  $f6, $f18, $f4
/* 2CBC */ swc1   $f6, 0xA8($sp)
.L2CC0:
/* 2CC0 */ addiu  $t7, $zero, 0x1
/* 2CC4 */ addiu  $t8, $zero, 0x60
/* 2CC8 */ addiu  $t0, $zero, 0x84
/* 2CCC */ sw     $t7, 0x74($sp)
/* 2CD0 */ sb     $t8, 0xCC($sp)
/* 2CD4 */ b      .LB820
/* 2CD8 */ sh     $t0, 0xAE($sp)
.L2CDC:
/* 2CDC */ lw     $t1, 0xE4($sp)
/* 2CE0 */ beql   $t1, $zero, .L2CF8
/* 2CE4 */ sw     $zero, 0x64($sp)
/* 2CE8 */ lbu    $t2, 0x0($t1)
/* 2CEC */ b      .L2CF8
/* 2CF0 */ sw     $t2, 0x64($sp)
/* 2CF4 */ sw     $zero, 0x64($sp)
.L2CF8:
/* 2CF8 */ lw     $t9, 0x64($sp)
/* 2CFC */ addiu  $at, $zero, 0x1
/* 2D00 */ bnel   $t9, $at, .L2D54
/* 2D04 */ lw     $t6, 0x64($sp)
/* 2D08 */ lw     $t9, GOT_func_800155C4($gp)
/* 2D0C */ addiu  $a0, $zero, 0xA
/* 2D10 */ addiu  $a1, $zero, 0x14
/* 2D14 */ jalr   $t9
/* 2D18 */ nop
/* 2D1C */ lw     $gp, 0x20($sp)
/* 2D20 */ mtc1   $v0, $f8
/* 2D24 */ lui    $t3, 0x4C
/* 2D28 */ lw     $at, GOT_ro($gp)
/* 2D2C */ cvt.s.w $f10, $f8
/* 2D30 */ ori    $t3, $t3, 0x800
/* 2D34 */ lwc1   $f16, %lo(ro_46C)($at)
/* 2D38 */ addiu  $t4, $zero, 0x202
/* 2D3C */ sw     $t3, 0xB0($sp)
/* 2D40 */ sw     $t4, 0xB4($sp)
/* 2D44 */ mul.s  $f18, $f10, $f16
/* 2D48 */ b      .L2DEC
/* 2D4C */ swc1   $f18, 0xA8($sp)
/* 2D50 */ lw     $t6, 0x64($sp)
.L2D54:
/* 2D54 */ addiu  $at, $zero, 0x2
/* 2D58 */ bne    $t6, $at, .L2DA8
/* 2D5C */ nop
/* 2D60 */ lw     $t9, GOT_func_800155C4($gp)
/* 2D64 */ addiu  $a0, $zero, 0xA
/* 2D68 */ addiu  $a1, $zero, 0x14
/* 2D6C */ jalr   $t9
/* 2D70 */ nop
/* 2D74 */ lw     $gp, 0x20($sp)
/* 2D78 */ mtc1   $v0, $f4
/* 2D7C */ lui    $t5, 0x4C
/* 2D80 */ lw     $at, GOT_ro($gp)
/* 2D84 */ cvt.s.w $f6, $f4
/* 2D88 */ ori    $t5, $t5, 0x800
/* 2D8C */ lwc1   $f8, %lo(ro_470)($at)
/* 2D90 */ addiu  $t7, $zero, 0x102
/* 2D94 */ sw     $t5, 0xB0($sp)
/* 2D98 */ sw     $t7, 0xB4($sp)
/* 2D9C */ mul.s  $f10, $f6, $f8
/* 2DA0 */ b      .L2DEC
/* 2DA4 */ swc1   $f10, 0xA8($sp)
.L2DA8:
/* 2DA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 2DAC */ addiu  $a0, $zero, 0x12
/* 2DB0 */ addiu  $a1, $zero, 0x14
/* 2DB4 */ jalr   $t9
/* 2DB8 */ nop
/* 2DBC */ lw     $gp, 0x20($sp)
/* 2DC0 */ mtc1   $v0, $f16
/* 2DC4 */ lui    $t8, 0xC
/* 2DC8 */ lw     $at, GOT_ro($gp)
/* 2DCC */ cvt.s.w $f18, $f16
/* 2DD0 */ ori    $t8, $t8, 0x800
/* 2DD4 */ lwc1   $f4, %lo(ro_474)($at)
/* 2DD8 */ addiu  $t0, $zero, 0x2
/* 2DDC */ sw     $t8, 0xB0($sp)
/* 2DE0 */ sw     $t0, 0xB4($sp)
/* 2DE4 */ mul.s  $f6, $f18, $f4
/* 2DE8 */ swc1   $f6, 0xA8($sp)
.L2DEC:
/* 2DEC */ addiu  $t1, $zero, 0x1
/* 2DF0 */ addiu  $t2, $zero, 0x60
/* 2DF4 */ addiu  $t9, $zero, 0x32
/* 2DF8 */ sw     $t1, 0x74($sp)
/* 2DFC */ sb     $t2, 0xCC($sp)
/* 2E00 */ b      .LB820
/* 2E04 */ sh     $t9, 0xAE($sp)
.L2E08:
/* 2E08 */ lw     $t3, 0xE4($sp)
/* 2E0C */ beql   $t3, $zero, .L2E24
/* 2E10 */ sw     $zero, 0x64($sp)
/* 2E14 */ lbu    $t4, 0x0($t3)
/* 2E18 */ b      .L2E24
/* 2E1C */ sw     $t4, 0x64($sp)
/* 2E20 */ sw     $zero, 0x64($sp)
.L2E24:
/* 2E24 */ lw     $t6, 0x64($sp)
/* 2E28 */ addiu  $at, $zero, 0x1
/* 2E2C */ bnel   $t6, $at, .L2E80
/* 2E30 */ lw     $t8, 0x64($sp)
/* 2E34 */ lw     $t9, GOT_func_800155C4($gp)
/* 2E38 */ addiu  $a0, $zero, 0xA
/* 2E3C */ addiu  $a1, $zero, 0x14
/* 2E40 */ jalr   $t9
/* 2E44 */ nop
/* 2E48 */ lw     $gp, 0x20($sp)
/* 2E4C */ mtc1   $v0, $f8
/* 2E50 */ lui    $t5, 0x4C
/* 2E54 */ lw     $at, GOT_ro($gp)
/* 2E58 */ cvt.s.w $f10, $f8
/* 2E5C */ ori    $t5, $t5, 0x800
/* 2E60 */ lwc1   $f16, %lo(ro_478)($at)
/* 2E64 */ addiu  $t7, $zero, 0x202
/* 2E68 */ sw     $t5, 0xB0($sp)
/* 2E6C */ sw     $t7, 0xB4($sp)
/* 2E70 */ mul.s  $f18, $f10, $f16
/* 2E74 */ b      .L2F18
/* 2E78 */ swc1   $f18, 0xA8($sp)
/* 2E7C */ lw     $t8, 0x64($sp)
.L2E80:
/* 2E80 */ addiu  $at, $zero, 0x2
/* 2E84 */ bne    $t8, $at, .L2ED4
/* 2E88 */ nop
/* 2E8C */ lw     $t9, GOT_func_800155C4($gp)
/* 2E90 */ addiu  $a0, $zero, 0xA
/* 2E94 */ addiu  $a1, $zero, 0x14
/* 2E98 */ jalr   $t9
/* 2E9C */ nop
/* 2EA0 */ lw     $gp, 0x20($sp)
/* 2EA4 */ mtc1   $v0, $f4
/* 2EA8 */ lui    $t0, 0x4C
/* 2EAC */ lw     $at, GOT_ro($gp)
/* 2EB0 */ cvt.s.w $f6, $f4
/* 2EB4 */ ori    $t0, $t0, 0x800
/* 2EB8 */ lwc1   $f8, %lo(ro_47C)($at)
/* 2EBC */ addiu  $t1, $zero, 0x102
/* 2EC0 */ sw     $t0, 0xB0($sp)
/* 2EC4 */ sw     $t1, 0xB4($sp)
/* 2EC8 */ mul.s  $f10, $f6, $f8
/* 2ECC */ b      .L2F18
/* 2ED0 */ swc1   $f10, 0xA8($sp)
.L2ED4:
/* 2ED4 */ lw     $t9, GOT_func_800155C4($gp)
/* 2ED8 */ addiu  $a0, $zero, 0x12
/* 2EDC */ addiu  $a1, $zero, 0x14
/* 2EE0 */ jalr   $t9
/* 2EE4 */ nop
/* 2EE8 */ lw     $gp, 0x20($sp)
/* 2EEC */ mtc1   $v0, $f16
/* 2EF0 */ lui    $t2, 0xC
/* 2EF4 */ lw     $at, GOT_ro($gp)
/* 2EF8 */ cvt.s.w $f18, $f16
/* 2EFC */ ori    $t2, $t2, 0x800
/* 2F00 */ lwc1   $f4, %lo(ro_480)($at)
/* 2F04 */ addiu  $t9, $zero, 0x2
/* 2F08 */ sw     $t2, 0xB0($sp)
/* 2F0C */ sw     $t9, 0xB4($sp)
/* 2F10 */ mul.s  $f6, $f18, $f4
/* 2F14 */ swc1   $f6, 0xA8($sp)
.L2F18:
/* 2F18 */ addiu  $t3, $zero, 0x1
/* 2F1C */ addiu  $t4, $zero, 0x60
/* 2F20 */ addiu  $t6, $zero, 0x157
/* 2F24 */ sw     $t3, 0x74($sp)
/* 2F28 */ sb     $t4, 0xCC($sp)
/* 2F2C */ b      .LB820
/* 2F30 */ sh     $t6, 0xAE($sp)
.L2F34:
/* 2F34 */ lw     $t5, 0xD8($sp)
/* 2F38 */ bnel   $t5, $zero, .L2FA4
/* 2F3C */ lw     $t8, 0xD8($sp)
/* 2F40 */ mtc1   $zero, $f8
/* 2F44 */ lw     $at, GOT_bss($gp)
/* 2F48 */ mtc1   $zero, $f10
/* 2F4C */ mtc1   $zero, $f16
/* 2F50 */ swc1   $f8, %lo(bss_C)($at)
/* 2F54 */ lw     $at, GOT_bss($gp)
/* 2F58 */ lw     $t7, GOT_bss($gp)
/* 2F5C */ swc1   $f10, %lo(bss_10)($at)
/* 2F60 */ lw     $at, GOT_bss($gp)
/* 2F64 */ addiu  $t7, $t7, %lo(bss_0)
/* 2F68 */ sw     $t7, 0xD8($sp)
/* 2F6C */ swc1   $f16, %lo(bss_14)($at)
/* 2F70 */ lui    $at, 0x3F80
/* 2F74 */ mtc1   $at, $f18
/* 2F78 */ lw     $at, GOT_bss($gp)
/* 2F7C */ swc1   $f18, %lo(bss_8)($at)
/* 2F80 */ lw     $at, GOT_bss($gp)
/* 2F84 */ sh     $zero, %lo(bss_0)($at)
/* 2F88 */ lw     $at, GOT_bss($gp)
/* 2F8C */ sh     $zero, %lo(bss_2)($at)
/* 2F90 */ lw     $at, GOT_bss($gp)
/* 2F94 */ sh     $zero, %lo(bss_4)($at)
/* 2F98 */ lw     $at, GOT_bss($gp)
/* 2F9C */ sh     $zero, %lo(bss_6)($at)
/* 2FA0 */ lw     $t8, 0xD8($sp)
.L2FA4:
/* 2FA4 */ lui    $at, 0x3F00
/* 2FA8 */ mtc1   $at, $f6
/* 2FAC */ lwc1   $f4, 0x8($t8)
/* 2FB0 */ addiu  $t0, $zero, 0x4
/* 2FB4 */ lui    $t1, 0x48
/* 2FB8 */ mul.s  $f8, $f4, $f6
/* 2FBC */ addiu  $t2, $zero, 0x2
/* 2FC0 */ addiu  $t9, $zero, 0x527
/* 2FC4 */ addiu  $t3, $zero, 0x69
/* 2FC8 */ sw     $t0, 0x74($sp)
/* 2FCC */ sw     $t1, 0xB0($sp)
/* 2FD0 */ sw     $t2, 0xB4($sp)
/* 2FD4 */ swc1   $f8, 0xA8($sp)
/* 2FD8 */ sh     $t9, 0xAE($sp)
/* 2FDC */ b      .LB820
/* 2FE0 */ sb     $t3, 0xCC($sp)
.L2FE4:
/* 2FE4 */ lw     $t4, 0xD8($sp)
/* 2FE8 */ bnel   $t4, $zero, .L3054
/* 2FEC */ lw     $t5, 0xD8($sp)
/* 2FF0 */ mtc1   $zero, $f10
/* 2FF4 */ lw     $at, GOT_bss($gp)
/* 2FF8 */ mtc1   $zero, $f16
/* 2FFC */ mtc1   $zero, $f18
/* 3000 */ swc1   $f10, %lo(bss_C)($at)
/* 3004 */ lw     $at, GOT_bss($gp)
/* 3008 */ lw     $t6, GOT_bss($gp)
/* 300C */ swc1   $f16, %lo(bss_10)($at)
/* 3010 */ lw     $at, GOT_bss($gp)
/* 3014 */ addiu  $t6, $t6, %lo(bss_0)
/* 3018 */ sw     $t6, 0xD8($sp)
/* 301C */ swc1   $f18, %lo(bss_14)($at)
/* 3020 */ lui    $at, 0x3F80
/* 3024 */ mtc1   $at, $f4
/* 3028 */ lw     $at, GOT_bss($gp)
/* 302C */ swc1   $f4, %lo(bss_8)($at)
/* 3030 */ lw     $at, GOT_bss($gp)
/* 3034 */ sh     $zero, %lo(bss_0)($at)
/* 3038 */ lw     $at, GOT_bss($gp)
/* 303C */ sh     $zero, %lo(bss_2)($at)
/* 3040 */ lw     $at, GOT_bss($gp)
/* 3044 */ sh     $zero, %lo(bss_4)($at)
/* 3048 */ lw     $at, GOT_bss($gp)
/* 304C */ sh     $zero, %lo(bss_6)($at)
/* 3050 */ lw     $t5, 0xD8($sp)
.L3054:
/* 3054 */ lw     $at, GOT_ro($gp)
/* 3058 */ lui    $t0, 0x200
/* 305C */ lwc1   $f6, 0x8($t5)
/* 3060 */ lwc1   $f8, %lo(ro_484)($at)
/* 3064 */ addiu  $t7, $zero, 0x4
/* 3068 */ lui    $t8, 0x48
/* 306C */ mul.s  $f10, $f6, $f8
/* 3070 */ ori    $t0, $t0, 0x2
/* 3074 */ addiu  $t1, $zero, 0x158
/* 3078 */ addiu  $t2, $zero, 0x73
/* 307C */ sw     $t7, 0x74($sp)
/* 3080 */ sw     $t8, 0xB0($sp)
/* 3084 */ sw     $t0, 0xB4($sp)
/* 3088 */ swc1   $f10, 0xA8($sp)
/* 308C */ sh     $t1, 0xAE($sp)
/* 3090 */ b      .LB820
/* 3094 */ sb     $t2, 0xCC($sp)
.L3098:
/* 3098 */ lw     $t9, GOT_func_800155C4($gp)
/* 309C */ lui    $at, 0x4270
/* 30A0 */ mtc1   $at, $f16
/* 30A4 */ addiu  $a0, $zero, -0x50
/* 30A8 */ addiu  $a1, $zero, 0x50
/* 30AC */ jalr   $t9
/* 30B0 */ swc1   $f16, 0x9C($sp)
/* 30B4 */ mtc1   $v0, $f18
/* 30B8 */ lw     $gp, 0x20($sp)
/* 30BC */ addiu  $a0, $zero, -0x64
/* 30C0 */ cvt.s.w $f4, $f18
/* 30C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 30C8 */ addiu  $a1, $zero, 0x64
/* 30CC */ jalr   $t9
/* 30D0 */ swc1   $f4, 0xA0($sp)
/* 30D4 */ lw     $gp, 0x20($sp)
/* 30D8 */ mtc1   $v0, $f6
/* 30DC */ lw     $t9, 0xD8($sp)
/* 30E0 */ lw     $at, GOT_ro($gp)
/* 30E4 */ cvt.s.w $f8, $f6
/* 30E8 */ lwc1   $f10, %lo(ro_488)($at)
/* 30EC */ mul.s  $f16, $f8, $f10
/* 30F0 */ bnez   $t9, .L3158
/* 30F4 */ swc1   $f16, 0x94($sp)
/* 30F8 */ mtc1   $zero, $f18
/* 30FC */ lw     $at, GOT_bss($gp)
/* 3100 */ mtc1   $zero, $f4
/* 3104 */ mtc1   $zero, $f6
/* 3108 */ swc1   $f18, %lo(bss_C)($at)
/* 310C */ lw     $at, GOT_bss($gp)
/* 3110 */ lw     $t3, GOT_bss($gp)
/* 3114 */ swc1   $f4, %lo(bss_10)($at)
/* 3118 */ lw     $at, GOT_bss($gp)
/* 311C */ addiu  $t3, $t3, %lo(bss_0)
/* 3120 */ sw     $t3, 0xD8($sp)
/* 3124 */ swc1   $f6, %lo(bss_14)($at)
/* 3128 */ lui    $at, 0x3F80
/* 312C */ mtc1   $at, $f8
/* 3130 */ lw     $at, GOT_bss($gp)
/* 3134 */ swc1   $f8, %lo(bss_8)($at)
/* 3138 */ lw     $at, GOT_bss($gp)
/* 313C */ sh     $zero, %lo(bss_0)($at)
/* 3140 */ lw     $at, GOT_bss($gp)
/* 3144 */ sh     $zero, %lo(bss_2)($at)
/* 3148 */ lw     $at, GOT_bss($gp)
/* 314C */ sh     $zero, %lo(bss_4)($at)
/* 3150 */ lw     $at, GOT_bss($gp)
/* 3154 */ sh     $zero, %lo(bss_6)($at)
.L3158:
/* 3158 */ lw     $at, GOT_ro($gp)
/* 315C */ lw     $t9, GOT_func_800155C4($gp)
/* 3160 */ mtc1   $zero, $f18
/* 3164 */ lwc1   $f10, %lo(ro_48C)($at)
/* 3168 */ lui    $at, 0x42C8
/* 316C */ mtc1   $at, $f16
/* 3170 */ lui    $at, 0x3F80
/* 3174 */ mtc1   $zero, $f4
/* 3178 */ mtc1   $at, $f6
/* 317C */ addiu  $t1, $zero, 0xC8
/* 3180 */ addiu  $t4, $zero, 0x12C
/* 3184 */ lui    $t6, 0x48
/* 3188 */ lui    $t5, 0x200
/* 318C */ addiu  $t7, $zero, 0x158
/* 3190 */ addiu  $t8, $zero, 0xFF
/* 3194 */ addiu  $t0, $zero, 0x548
/* 3198 */ sh     $t1, 0x78($sp)
/* 319C */ sw     $t4, 0x74($sp)
/* 31A0 */ sw     $t6, 0xB0($sp)
/* 31A4 */ sw     $t5, 0xB4($sp)
/* 31A8 */ sh     $t7, 0xAE($sp)
/* 31AC */ sb     $t8, 0xCC($sp)
/* 31B0 */ sw     $t0, 0x70($sp)
/* 31B4 */ sh     $zero, 0x7A($sp)
/* 31B8 */ sh     $zero, 0x78($sp)
/* 31BC */ or     $a0, $zero, $zero
/* 31C0 */ addiu  $a1, $zero, 0x14
/* 31C4 */ swc1   $f10, 0xA8($sp)
/* 31C8 */ swc1   $f18, 0x88($sp)
/* 31CC */ swc1   $f16, 0x84($sp)
/* 31D0 */ swc1   $f4, 0x8C($sp)
/* 31D4 */ jalr   $t9
/* 31D8 */ swc1   $f6, 0x80($sp)
/* 31DC */ lw     $t3, 0xB0($sp)
/* 31E0 */ lui    $at, 0x2
/* 31E4 */ addiu  $t2, $v0, 0x28
/* 31E8 */ addiu  $t9, $zero, 0x10
/* 31EC */ or     $t4, $t3, $at
/* 31F0 */ sw     $t2, 0x74($sp)
/* 31F4 */ lw     $gp, 0x20($sp)
/* 31F8 */ sb     $t9, 0xCD($sp)
/* 31FC */ b      .LB820
/* 3200 */ sw     $t4, 0xB0($sp)
.L3204:
/* 3204 */ lw     $t6, 0xD8($sp)
/* 3208 */ bnez   $t6, .L3270
/* 320C */ nop
/* 3210 */ mtc1   $zero, $f8
/* 3214 */ lw     $at, GOT_bss($gp)
/* 3218 */ mtc1   $zero, $f10
/* 321C */ mtc1   $zero, $f16
/* 3220 */ swc1   $f8, %lo(bss_C)($at)
/* 3224 */ lw     $at, GOT_bss($gp)
/* 3228 */ lw     $t5, GOT_bss($gp)
/* 322C */ swc1   $f10, %lo(bss_10)($at)
/* 3230 */ lw     $at, GOT_bss($gp)
/* 3234 */ addiu  $t5, $t5, %lo(bss_0)
/* 3238 */ sw     $t5, 0xD8($sp)
/* 323C */ swc1   $f16, %lo(bss_14)($at)
/* 3240 */ lui    $at, 0x3F80
/* 3244 */ mtc1   $at, $f18
/* 3248 */ lw     $at, GOT_bss($gp)
/* 324C */ swc1   $f18, %lo(bss_8)($at)
/* 3250 */ lw     $at, GOT_bss($gp)
/* 3254 */ sh     $zero, %lo(bss_0)($at)
/* 3258 */ lw     $at, GOT_bss($gp)
/* 325C */ sh     $zero, %lo(bss_2)($at)
/* 3260 */ lw     $at, GOT_bss($gp)
/* 3264 */ sh     $zero, %lo(bss_4)($at)
/* 3268 */ lw     $at, GOT_bss($gp)
/* 326C */ sh     $zero, %lo(bss_6)($at)
.L3270:
/* 3270 */ lw     $at, GOT_ro($gp)
/* 3274 */ lui    $t8, 0x8
/* 3278 */ addiu  $t7, $zero, 0x50
/* 327C */ lwc1   $f4, %lo(ro_490)($at)
/* 3280 */ ori    $t8, $t8, 0x201
/* 3284 */ lui    $t0, 0x200
/* 3288 */ addiu  $t1, $zero, 0x158
/* 328C */ addiu  $t2, $zero, 0xFF
/* 3290 */ sw     $t7, 0x74($sp)
/* 3294 */ sw     $t8, 0xB0($sp)
/* 3298 */ sw     $t0, 0xB4($sp)
/* 329C */ sh     $t1, 0xAE($sp)
/* 32A0 */ sb     $t2, 0xCC($sp)
/* 32A4 */ b      .LB820
/* 32A8 */ swc1   $f4, 0xA8($sp)
.L32AC:
/* 32AC */ lw     $t9, 0xD8($sp)
/* 32B0 */ bnel   $t9, $zero, .L331C
/* 32B4 */ lw     $t4, 0xD8($sp)
/* 32B8 */ mtc1   $zero, $f6
/* 32BC */ lw     $at, GOT_bss($gp)
/* 32C0 */ mtc1   $zero, $f8
/* 32C4 */ mtc1   $zero, $f10
/* 32C8 */ swc1   $f6, %lo(bss_C)($at)
/* 32CC */ lw     $at, GOT_bss($gp)
/* 32D0 */ lw     $t3, GOT_bss($gp)
/* 32D4 */ swc1   $f8, %lo(bss_10)($at)
/* 32D8 */ lw     $at, GOT_bss($gp)
/* 32DC */ addiu  $t3, $t3, %lo(bss_0)
/* 32E0 */ sw     $t3, 0xD8($sp)
/* 32E4 */ swc1   $f10, %lo(bss_14)($at)
/* 32E8 */ lui    $at, 0x3F80
/* 32EC */ mtc1   $at, $f16
/* 32F0 */ lw     $at, GOT_bss($gp)
/* 32F4 */ swc1   $f16, %lo(bss_8)($at)
/* 32F8 */ lw     $at, GOT_bss($gp)
/* 32FC */ sh     $zero, %lo(bss_0)($at)
/* 3300 */ lw     $at, GOT_bss($gp)
/* 3304 */ sh     $zero, %lo(bss_2)($at)
/* 3308 */ lw     $at, GOT_bss($gp)
/* 330C */ sh     $zero, %lo(bss_4)($at)
/* 3310 */ lw     $at, GOT_bss($gp)
/* 3314 */ sh     $zero, %lo(bss_6)($at)
/* 3318 */ lw     $t4, 0xD8($sp)
.L331C:
/* 331C */ beqz   $t4, .L3364
/* 3320 */ nop
/* 3324 */ lwc1   $f18, 0xC($t4)
/* 3328 */ lw     $t6, 0x6C($sp)
/* 332C */ swc1   $f18, 0x9C($sp)
/* 3330 */ lwc1   $f4, 0x10($t4)
/* 3334 */ swc1   $f4, 0xA0($sp)
/* 3338 */ lwc1   $f6, 0x14($t4)
/* 333C */ swc1   $f6, 0xA4($sp)
/* 3340 */ lwc1   $f8, 0x18($t6)
/* 3344 */ sub.s  $f10, $f18, $f8
/* 3348 */ swc1   $f10, 0x9C($sp)
/* 334C */ lwc1   $f16, 0x1C($t6)
/* 3350 */ sub.s  $f18, $f4, $f16
/* 3354 */ swc1   $f18, 0xA0($sp)
/* 3358 */ lwc1   $f8, 0x20($t6)
/* 335C */ sub.s  $f10, $f6, $f8
/* 3360 */ swc1   $f10, 0xA4($sp)
.L3364:
/* 3364 */ lw     $t9, GOT_func_800155C4($gp)
/* 3368 */ or     $a0, $zero, $zero
/* 336C */ addiu  $a1, $zero, 0x28
/* 3370 */ jalr   $t9
/* 3374 */ nop
/* 3378 */ bnez   $v0, .L3390
/* 337C */ lw     $gp, 0x20($sp)
/* 3380 */ lw     $at, GOT_ro($gp)
/* 3384 */ lwc1   $f4, %lo(ro_494)($at)
/* 3388 */ b      .L339C
/* 338C */ swc1   $f4, 0xA8($sp)
.L3390:
/* 3390 */ lw     $at, GOT_ro($gp)
/* 3394 */ lwc1   $f16, %lo(ro_498)($at)
/* 3398 */ swc1   $f16, 0xA8($sp)
.L339C:
/* 339C */ lw     $t0, 0xD4($sp)
/* 33A0 */ lui    $t8, 0x8
/* 33A4 */ addiu  $t5, $zero, 0x14
/* 33A8 */ addiu  $t7, $zero, 0xFF
/* 33AC */ ori    $t8, $t8, 0x210
/* 33B0 */ addiu  $t1, $t0, -0x3D5
/* 33B4 */ sw     $t5, 0x74($sp)
/* 33B8 */ sb     $t7, 0xCC($sp)
/* 33BC */ sw     $t8, 0xB0($sp)
/* 33C0 */ b      .LB820
/* 33C4 */ sh     $t1, 0xAE($sp)
.L33C8:
/* 33C8 */ lw     $t2, 0xD8($sp)
/* 33CC */ bnel   $t2, $zero, .L3438
/* 33D0 */ lw     $t3, 0xD8($sp)
/* 33D4 */ mtc1   $zero, $f18
/* 33D8 */ lw     $at, GOT_bss($gp)
/* 33DC */ mtc1   $zero, $f6
/* 33E0 */ mtc1   $zero, $f8
/* 33E4 */ swc1   $f18, %lo(bss_C)($at)
/* 33E8 */ lw     $at, GOT_bss($gp)
/* 33EC */ lw     $t9, GOT_bss($gp)
/* 33F0 */ swc1   $f6, %lo(bss_10)($at)
/* 33F4 */ lw     $at, GOT_bss($gp)
/* 33F8 */ addiu  $t9, $t9, %lo(bss_0)
/* 33FC */ sw     $t9, 0xD8($sp)
/* 3400 */ swc1   $f8, %lo(bss_14)($at)
/* 3404 */ lui    $at, 0x3F80
/* 3408 */ mtc1   $at, $f10
/* 340C */ lw     $at, GOT_bss($gp)
/* 3410 */ swc1   $f10, %lo(bss_8)($at)
/* 3414 */ lw     $at, GOT_bss($gp)
/* 3418 */ sh     $zero, %lo(bss_0)($at)
/* 341C */ lw     $at, GOT_bss($gp)
/* 3420 */ sh     $zero, %lo(bss_2)($at)
/* 3424 */ lw     $at, GOT_bss($gp)
/* 3428 */ sh     $zero, %lo(bss_4)($at)
/* 342C */ lw     $at, GOT_bss($gp)
/* 3430 */ sh     $zero, %lo(bss_6)($at)
/* 3434 */ lw     $t3, 0xD8($sp)
.L3438:
/* 3438 */ beqz   $t3, .L348C
/* 343C */ nop
/* 3440 */ lwc1   $f4, 0xC($t3)
/* 3444 */ lw     $t4, 0x6C($sp)
/* 3448 */ lw     $at, GOT_ro($gp)
/* 344C */ swc1   $f4, 0x9C($sp)
/* 3450 */ lwc1   $f16, 0x10($t3)
/* 3454 */ swc1   $f16, 0xA0($sp)
/* 3458 */ lwc1   $f18, 0x14($t3)
/* 345C */ swc1   $f18, 0xA4($sp)
/* 3460 */ lwc1   $f6, 0x18($t4)
/* 3464 */ sub.s  $f8, $f4, $f6
/* 3468 */ swc1   $f8, 0x9C($sp)
/* 346C */ lwc1   $f10, 0x1C($t4)
/* 3470 */ sub.s  $f4, $f16, $f10
/* 3474 */ lwc1   $f16, %lo(ro_49C)($at)
/* 3478 */ swc1   $f4, 0xA0($sp)
/* 347C */ lwc1   $f6, 0x20($t4)
/* 3480 */ swc1   $f16, 0x98($sp)
/* 3484 */ sub.s  $f8, $f18, $f6
/* 3488 */ swc1   $f8, 0xA4($sp)
.L348C:
/* 348C */ lw     $at, GOT_ro($gp)
/* 3490 */ addiu  $t6, $zero, 0x64
/* 3494 */ sw     $t6, 0x74($sp)
/* 3498 */ lwc1   $f10, %lo(ro_4A0)($at)
/* 349C */ b      .LB820
/* 34A0 */ swc1   $f10, 0xA8($sp)
.L34A4:
/* 34A4 */ lw     $t5, 0xE4($sp)
/* 34A8 */ beqz   $t5, .L34F0
/* 34AC */ lui    $at, 0x3F80
/* 34B0 */ mtc1   $at, $f4
/* 34B4 */ lwc1   $f18, 0x0($t5)
/* 34B8 */ lui    $at, 0x437F
/* 34BC */ mtc1   $at, $f8
/* 34C0 */ sub.s  $f6, $f4, $f18
/* 34C4 */ lw     $t9, GOT_func_80060B20($gp)
/* 34C8 */ lw     $a0, GOT_ro($gp)
/* 34CC */ mul.s  $f16, $f6, $f8
/* 34D0 */ addiu  $a0, $a0, %lo(ro_0)
/* 34D4 */ trunc.w.s $f10, $f16
/* 34D8 */ mfc1   $t1, $f10
/* 34DC */ nop
/* 34E0 */ sb     $t1, 0xCC($sp)
/* 34E4 */ jalr   $t9
/* 34E8 */ andi   $a1, $t1, 0xFF
/* 34EC */ lw     $gp, 0x20($sp)
.L34F0:
/* 34F0 */ lui    $at, 0x4080
/* 34F4 */ mtc1   $at, $f4
/* 34F8 */ lui    $t9, 0x200
/* 34FC */ lui    $t2, 0x8
/* 3500 */ ori    $t9, $t9, 0x2
/* 3504 */ addiu  $t3, $zero, 0xE4
/* 3508 */ sw     $t2, 0xB0($sp)
/* 350C */ sw     $t9, 0xB4($sp)
/* 3510 */ sw     $zero, 0x74($sp)
/* 3514 */ sh     $t3, 0xAE($sp)
/* 3518 */ b      .LB820
/* 351C */ swc1   $f4, 0xA8($sp)
.L3520:
/* 3520 */ lw     $at, GOT_ro($gp)
/* 3524 */ mtc1   $zero, $f18
/* 3528 */ addiu  $t4, $zero, 0x69
/* 352C */ lwc1   $f6, %lo(ro_4A4)($at)
/* 3530 */ lui    $t6, 0x8
/* 3534 */ sb     $t4, 0xCC($sp)
/* 3538 */ ori    $t6, $t6, 0x14
/* 353C */ addiu  $t5, $zero, 0x22
/* 3540 */ addiu  $t7, $zero, 0x4FE
/* 3544 */ sw     $t6, 0xB0($sp)
/* 3548 */ sw     $t5, 0xB4($sp)
/* 354C */ sw     $zero, 0x74($sp)
/* 3550 */ sh     $t7, 0xAE($sp)
/* 3554 */ ori    $t8, $zero, 0xB1DF
/* 3558 */ addiu  $t0, $sp, 0x6C
/* 355C */ swc1   $f18, 0xA4($sp)
/* 3560 */ swc1   $f6, 0xA8($sp)
/* 3564 */ sh     $t8, 0x58($t0)
/* 3568 */ ori    $t1, $zero, 0xB1DF
/* 356C */ addiu  $t2, $sp, 0x6C
/* 3570 */ sh     $t1, 0x5A($t2)
/* 3574 */ ori    $t9, $zero, 0xFFFF
/* 3578 */ addiu  $t3, $sp, 0x6C
/* 357C */ sh     $t9, 0x5C($t3)
/* 3580 */ addiu  $t4, $sp, 0x6C
/* 3584 */ lhu    $t6, 0x58($t4)
/* 3588 */ addiu  $t5, $sp, 0x6C
/* 358C */ addiu  $t8, $sp, 0x6C
/* 3590 */ sw     $t6, 0x4C($t4)
/* 3594 */ lhu    $t7, 0x5A($t5)
/* 3598 */ lw     $t1, GOT_D_8008C9B4($gp)
/* 359C */ addiu  $a0, $sp, 0x6C
/* 35A0 */ sw     $t7, 0x50($t5)
/* 35A4 */ lhu    $t0, 0x5C($t8)
/* 35A8 */ or     $a1, $zero, $zero
/* 35AC */ sw     $t0, 0x54($t8)
/* 35B0 */ lw     $t1, 0x0($t1)
/* 35B4 */ lw     $t2, 0x0($t1)
/* 35B8 */ lw     $t9, 0x8($t2)  # D_8008C9B4[1]
/* 35BC */ jalr   $t9
/* 35C0 */ nop
/* 35C4 */ lw     $gp, 0x20($sp)
/* 35C8 */ lui    $at, 0xC348
/* 35CC */ mtc1   $at, $f8
/* 35D0 */ lw     $at, GOT_ro($gp)
/* 35D4 */ lui    $t6, 0x8
/* 35D8 */ addiu  $t3, $zero, 0x69
/* 35DC */ lwc1   $f16, %lo(ro_4A8)($at)
/* 35E0 */ ori    $t6, $t6, 0x14
/* 35E4 */ addiu  $t4, $zero, 0x22
/* 35E8 */ sh     $v0, 0x62($sp)
/* 35EC */ sb     $t3, 0xCC($sp)
/* 35F0 */ sw     $t6, 0xB0($sp)
/* 35F4 */ sw     $t4, 0xB4($sp)
/* 35F8 */ ori    $t7, $zero, 0xFFFF
/* 35FC */ addiu  $t5, $sp, 0x6C
/* 3600 */ swc1   $f8, 0xA4($sp)
/* 3604 */ swc1   $f16, 0xA8($sp)
/* 3608 */ sh     $t7, 0x58($t5)
/* 360C */ ori    $t0, $zero, 0xB1DF
/* 3610 */ addiu  $t8, $sp, 0x6C
/* 3614 */ sh     $t0, 0x5A($t8)
/* 3618 */ ori    $t1, $zero, 0xFFFF
/* 361C */ addiu  $t2, $sp, 0x6C
/* 3620 */ sh     $t1, 0x5C($t2)
/* 3624 */ addiu  $t9, $sp, 0x6C
/* 3628 */ lhu    $t3, 0x58($t9)
/* 362C */ addiu  $t6, $sp, 0x6C
/* 3630 */ addiu  $t7, $sp, 0x6C
/* 3634 */ sw     $t3, 0x4C($t9)
/* 3638 */ lhu    $t4, 0x5A($t6)
/* 363C */ lw     $t8, GOT_D_8008C9B4($gp)
/* 3640 */ addiu  $t0, $zero, 0x4FF
/* 3644 */ sw     $t4, 0x50($t6)
/* 3648 */ lhu    $t5, 0x5C($t7)
/* 364C */ addiu  $a0, $sp, 0x6C
/* 3650 */ or     $a1, $zero, $zero
/* 3654 */ sw     $t5, 0x54($t7)
/* 3658 */ lw     $t8, 0x0($t8)
/* 365C */ sw     $zero, 0x74($sp)
/* 3660 */ sh     $t0, 0xAE($sp)
/* 3664 */ lw     $t1, 0x0($t8)
/* 3668 */ lw     $t9, 0x8($t1)  # D_8008C9B4[1]
/* 366C */ jalr   $t9
/* 3670 */ nop
/* 3674 */ lw     $gp, 0x20($sp)
/* 3678 */ lui    $at, 0xC3C8
/* 367C */ mtc1   $at, $f10
/* 3680 */ lw     $at, GOT_ro($gp)
/* 3684 */ lui    $t3, 0x8
/* 3688 */ addiu  $t2, $zero, 0x69
/* 368C */ lwc1   $f4, %lo(ro_4AC)($at)
/* 3690 */ ori    $t3, $t3, 0x14
/* 3694 */ addiu  $t4, $zero, 0x22
/* 3698 */ sh     $v0, 0x62($sp)
/* 369C */ sb     $t2, 0xCC($sp)
/* 36A0 */ sw     $t3, 0xB0($sp)
/* 36A4 */ sw     $t4, 0xB4($sp)
/* 36A8 */ ori    $t6, $zero, 0xB1DF
/* 36AC */ addiu  $t5, $sp, 0x6C
/* 36B0 */ swc1   $f10, 0xA4($sp)
/* 36B4 */ swc1   $f4, 0xA8($sp)
/* 36B8 */ sh     $t6, 0x58($t5)
/* 36BC */ ori    $t7, $zero, 0xFFFF
/* 36C0 */ addiu  $t0, $sp, 0x6C
/* 36C4 */ sh     $t7, 0x5A($t0)
/* 36C8 */ ori    $t8, $zero, 0xFFFF
/* 36CC */ addiu  $t1, $sp, 0x6C
/* 36D0 */ sh     $t8, 0x5C($t1)
/* 36D4 */ addiu  $t9, $sp, 0x6C
/* 36D8 */ lhu    $t2, 0x58($t9)
/* 36DC */ addiu  $t3, $sp, 0x6C
/* 36E0 */ addiu  $t6, $sp, 0x6C
/* 36E4 */ sw     $t2, 0x4C($t9)
/* 36E8 */ lhu    $t4, 0x5A($t3)
/* 36EC */ addiu  $t7, $zero, 0x4FE
/* 36F0 */ sw     $t4, 0x50($t3)
/* 36F4 */ lhu    $t5, 0x5C($t6)
/* 36F8 */ sw     $t5, 0x54($t6)
/* 36FC */ sw     $zero, 0x74($sp)
/* 3700 */ b      .LB820
/* 3704 */ sh     $t7, 0xAE($sp)
.L3708:
/* 3708 */ lui    $at, 0xC1A0
/* 370C */ mtc1   $at, $f18
/* 3710 */ lw     $at, GOT_ro($gp)
/* 3714 */ lui    $t0, 0x8
/* 3718 */ ori    $t0, $t0, 0x10
/* 371C */ lwc1   $f6, %lo(ro_4B0)($at)
/* 3720 */ addiu  $t8, $zero, 0x2
/* 3724 */ addiu  $t1, $zero, 0x1
/* 3728 */ addiu  $t2, $zero, 0x64
/* 372C */ sw     $t0, 0xB0($sp)
/* 3730 */ sw     $t8, 0xB4($sp)
/* 3734 */ sw     $t1, 0x74($sp)
/* 3738 */ sh     $t2, 0xAE($sp)
/* 373C */ swc1   $f18, 0x9C($sp)
/* 3740 */ b      .LB820
/* 3744 */ swc1   $f6, 0xA8($sp)
.L3748:
/* 3748 */ lw     $at, GOT_ro($gp)
/* 374C */ lui    $t4, 0x8
/* 3750 */ addiu  $t9, $zero, 0x37
/* 3754 */ lwc1   $f8, %lo(ro_4B4)($at)
/* 3758 */ ori    $t4, $t4, 0x10
/* 375C */ addiu  $t3, $zero, 0x2
/* 3760 */ addiu  $t5, $zero, 0x1
/* 3764 */ addiu  $t6, $zero, 0x156
/* 3768 */ sb     $t9, 0xCC($sp)
/* 376C */ sw     $t4, 0xB0($sp)
/* 3770 */ sw     $t3, 0xB4($sp)
/* 3774 */ sw     $t5, 0x74($sp)
/* 3778 */ sh     $t6, 0xAE($sp)
/* 377C */ b      .LB820
/* 3780 */ swc1   $f8, 0xA8($sp)
.L3784:
/* 3784 */ lw     $t7, 0xD8($sp)
/* 3788 */ bnel   $t7, $zero, .L37F4
/* 378C */ lw     $t8, 0xD8($sp)
/* 3790 */ mtc1   $zero, $f16
/* 3794 */ lw     $at, GOT_bss($gp)
/* 3798 */ mtc1   $zero, $f10
/* 379C */ mtc1   $zero, $f4
/* 37A0 */ swc1   $f16, %lo(bss_C)($at)
/* 37A4 */ lw     $at, GOT_bss($gp)
/* 37A8 */ lw     $t0, GOT_bss($gp)
/* 37AC */ swc1   $f10, %lo(bss_10)($at)
/* 37B0 */ lw     $at, GOT_bss($gp)
/* 37B4 */ addiu  $t0, $t0, %lo(bss_0)
/* 37B8 */ sw     $t0, 0xD8($sp)
/* 37BC */ swc1   $f4, %lo(bss_14)($at)
/* 37C0 */ lui    $at, 0x3F80
/* 37C4 */ mtc1   $at, $f18
/* 37C8 */ lw     $at, GOT_bss($gp)
/* 37CC */ swc1   $f18, %lo(bss_8)($at)
/* 37D0 */ lw     $at, GOT_bss($gp)
/* 37D4 */ sh     $zero, %lo(bss_0)($at)
/* 37D8 */ lw     $at, GOT_bss($gp)
/* 37DC */ sh     $zero, %lo(bss_2)($at)
/* 37E0 */ lw     $at, GOT_bss($gp)
/* 37E4 */ sh     $zero, %lo(bss_4)($at)
/* 37E8 */ lw     $at, GOT_bss($gp)
/* 37EC */ sh     $zero, %lo(bss_6)($at)
/* 37F0 */ lw     $t8, 0xD8($sp)
.L37F4:
/* 37F4 */ bnel   $t8, $zero, .L3808
/* 37F8 */ lw     $t1, 0xD8($sp)
/* 37FC */ b      .LB904
/* 3800 */ addiu  $v0, $zero, -0x1
/* 3804 */ lw     $t1, 0xD8($sp)
.L3808:
/* 3808 */ lw     $t9, GOT_func_800155C4($gp)
/* 380C */ addiu  $a0, $zero, -0x1E
/* 3810 */ lwc1   $f6, 0xC($t1)
/* 3814 */ addiu  $a1, $zero, 0x1E
/* 3818 */ swc1   $f6, 0x9C($sp)
/* 381C */ lwc1   $f8, 0x10($t1)
/* 3820 */ swc1   $f8, 0xA0($sp)
/* 3824 */ lwc1   $f16, 0x14($t1)
/* 3828 */ jalr   $t9
/* 382C */ swc1   $f16, 0xA4($sp)
/* 3830 */ lw     $gp, 0x20($sp)
/* 3834 */ mtc1   $v0, $f10
/* 3838 */ addiu  $a0, $zero, -0x1E
/* 383C */ lw     $at, GOT_ro($gp)
/* 3840 */ cvt.s.w $f4, $f10
/* 3844 */ lw     $t9, GOT_func_800155C4($gp)
/* 3848 */ lwc1   $f18, %lo(ro_4B8)($at)
/* 384C */ addiu  $a1, $zero, 0x1E
/* 3850 */ mul.s  $f6, $f4, $f18
/* 3854 */ jalr   $t9
/* 3858 */ swc1   $f6, 0x90($sp)
/* 385C */ lw     $gp, 0x20($sp)
/* 3860 */ mtc1   $v0, $f8
/* 3864 */ addiu  $a0, $zero, 0x14
/* 3868 */ lw     $at, GOT_ro($gp)
/* 386C */ cvt.s.w $f16, $f8
/* 3870 */ lw     $t9, GOT_func_800155C4($gp)
/* 3874 */ lwc1   $f10, %lo(ro_4BC)($at)
/* 3878 */ addiu  $a1, $zero, 0x1E
/* 387C */ mul.s  $f4, $f16, $f10
/* 3880 */ jalr   $t9
/* 3884 */ swc1   $f4, 0x94($sp)
/* 3888 */ lw     $gp, 0x20($sp)
/* 388C */ mtc1   $v0, $f18
/* 3890 */ mtc1   $zero, $f10
/* 3894 */ lw     $at, GOT_ro($gp)
/* 3898 */ cvt.s.w $f6, $f18
/* 389C */ mtc1   $zero, $f4
/* 38A0 */ lwc1   $f8, %lo(ro_4C0)($at)
/* 38A4 */ lui    $at, 0x3F80
/* 38A8 */ mtc1   $zero, $f18
/* 38AC */ lw     $t2, 0xD0($sp)
/* 38B0 */ mul.s  $f16, $f6, $f8
/* 38B4 */ mtc1   $at, $f6
/* 38B8 */ swc1   $f10, 0x48($sp)
/* 38BC */ swc1   $f4, 0x4C($sp)
/* 38C0 */ swc1   $f18, 0x50($sp)
/* 38C4 */ swc1   $f6, 0x44($sp)
/* 38C8 */ or     $a1, $sp, $zero
/* 38CC */ swc1   $f16, 0x98($sp)
/* 38D0 */ lh     $t9, 0x4($t2)
/* 38D4 */ addiu  $a1, $a1, 0x90
/* 38D8 */ addiu  $a0, $sp, 0x3C
/* 38DC */ sh     $t9, 0x40($sp)
/* 38E0 */ lh     $t4, 0x2($t2)
/* 38E4 */ lw     $t9, GOT_func_80015DAC($gp)
/* 38E8 */ sh     $t4, 0x3E($sp)
/* 38EC */ lh     $t3, 0x0($t2)
/* 38F0 */ jalr   $t9
/* 38F4 */ sh     $t3, 0x3C($sp)
/* 38F8 */ lw     $gp, 0x20($sp)
/* 38FC */ lui    $t6, 0x10
/* 3900 */ addiu  $t5, $zero, 0xCD
/* 3904 */ lw     $t9, GOT_func_800155C4($gp)
/* 3908 */ ori    $t6, $t6, 0x110
/* 390C */ sb     $t5, 0xCC($sp)
/* 3910 */ sw     $t6, 0xB0($sp)
/* 3914 */ addiu  $a0, $zero, 0x96
/* 3918 */ jalr   $t9
/* 391C */ addiu  $a1, $zero, 0xC8
/* 3920 */ lw     $gp, 0x20($sp)
/* 3924 */ mtc1   $v0, $f8
/* 3928 */ addiu  $t7, $zero, 0x28
/* 392C */ lw     $at, GOT_ro($gp)
/* 3930 */ cvt.s.w $f16, $f8
/* 3934 */ addiu  $t0, $zero, 0x89
/* 3938 */ lwc1   $f10, %lo(ro_4C4)($at)
/* 393C */ sw     $t7, 0x74($sp)
/* 3940 */ sh     $t0, 0xAE($sp)
/* 3944 */ mul.s  $f4, $f16, $f10
/* 3948 */ b      .LB820
/* 394C */ swc1   $f4, 0xA8($sp)
.L3950:
/* 3950 */ lw     $t8, 0xD8($sp)
/* 3954 */ bnel   $t8, $zero, .L39C0
/* 3958 */ lw     $t9, 0xD8($sp)
/* 395C */ mtc1   $zero, $f18
/* 3960 */ lw     $at, GOT_bss($gp)
/* 3964 */ mtc1   $zero, $f6
/* 3968 */ mtc1   $zero, $f8
/* 396C */ swc1   $f18, %lo(bss_C)($at)
/* 3970 */ lw     $at, GOT_bss($gp)
/* 3974 */ lw     $t1, GOT_bss($gp)
/* 3978 */ swc1   $f6, %lo(bss_10)($at)
/* 397C */ lw     $at, GOT_bss($gp)
/* 3980 */ addiu  $t1, $t1, %lo(bss_0)
/* 3984 */ sw     $t1, 0xD8($sp)
/* 3988 */ swc1   $f8, %lo(bss_14)($at)
/* 398C */ lui    $at, 0x3F80
/* 3990 */ mtc1   $at, $f16
/* 3994 */ lw     $at, GOT_bss($gp)
/* 3998 */ swc1   $f16, %lo(bss_8)($at)
/* 399C */ lw     $at, GOT_bss($gp)
/* 39A0 */ sh     $zero, %lo(bss_0)($at)
/* 39A4 */ lw     $at, GOT_bss($gp)
/* 39A8 */ sh     $zero, %lo(bss_2)($at)
/* 39AC */ lw     $at, GOT_bss($gp)
/* 39B0 */ sh     $zero, %lo(bss_4)($at)
/* 39B4 */ lw     $at, GOT_bss($gp)
/* 39B8 */ sh     $zero, %lo(bss_6)($at)
/* 39BC */ lw     $t9, 0xD8($sp)
.L39C0:
/* 39C0 */ bnel   $t9, $zero, .L39D4
/* 39C4 */ lw     $t4, 0xD8($sp)
/* 39C8 */ b      .LB904
/* 39CC */ addiu  $v0, $zero, -0x1
/* 39D0 */ lw     $t4, 0xD8($sp)
.L39D4:
/* 39D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 39D8 */ addiu  $a0, $zero, -0x1E
/* 39DC */ lwc1   $f10, 0xC($t4)
/* 39E0 */ addiu  $a1, $zero, 0x1E
/* 39E4 */ swc1   $f10, 0x9C($sp)
/* 39E8 */ lwc1   $f4, 0x10($t4)
/* 39EC */ swc1   $f4, 0xA0($sp)
/* 39F0 */ lwc1   $f18, 0x14($t4)
/* 39F4 */ jalr   $t9
/* 39F8 */ swc1   $f18, 0xA4($sp)
/* 39FC */ lw     $gp, 0x20($sp)
/* 3A00 */ mtc1   $v0, $f6
/* 3A04 */ addiu  $a0, $zero, 0x8
/* 3A08 */ lw     $at, GOT_ro($gp)
/* 3A0C */ cvt.s.w $f8, $f6
/* 3A10 */ lw     $t9, GOT_func_800155C4($gp)
/* 3A14 */ lwc1   $f16, %lo(ro_4C8)($at)
/* 3A18 */ addiu  $a1, $zero, 0xA
/* 3A1C */ mul.s  $f10, $f8, $f16
/* 3A20 */ jalr   $t9
/* 3A24 */ swc1   $f10, 0x90($sp)
/* 3A28 */ lw     $gp, 0x20($sp)
/* 3A2C */ mtc1   $v0, $f4
/* 3A30 */ addiu  $a0, $zero, 0xA
/* 3A34 */ lw     $at, GOT_ro($gp)
/* 3A38 */ cvt.s.w $f18, $f4
/* 3A3C */ lw     $t9, GOT_func_800155C4($gp)
/* 3A40 */ lwc1   $f6, %lo(ro_4CC)($at)
/* 3A44 */ addiu  $a1, $zero, 0x1E
/* 3A48 */ mul.s  $f8, $f18, $f6
/* 3A4C */ jalr   $t9
/* 3A50 */ swc1   $f8, 0x94($sp)
/* 3A54 */ lw     $gp, 0x20($sp)
/* 3A58 */ mtc1   $v0, $f16
/* 3A5C */ mtc1   $zero, $f6
/* 3A60 */ lw     $at, GOT_ro($gp)
/* 3A64 */ cvt.s.w $f10, $f16
/* 3A68 */ mtc1   $zero, $f8
/* 3A6C */ lwc1   $f4, %lo(ro_4D0)($at)
/* 3A70 */ lui    $at, 0x3F80
/* 3A74 */ mtc1   $zero, $f16
/* 3A78 */ lw     $t2, 0xD0($sp)
/* 3A7C */ mul.s  $f18, $f10, $f4
/* 3A80 */ mtc1   $at, $f10
/* 3A84 */ swc1   $f6, 0x48($sp)
/* 3A88 */ swc1   $f8, 0x4C($sp)
/* 3A8C */ swc1   $f16, 0x50($sp)
/* 3A90 */ swc1   $f10, 0x44($sp)
/* 3A94 */ lw     $t9, GOT_func_80015DAC($gp)
/* 3A98 */ swc1   $f18, 0x98($sp)
/* 3A9C */ lh     $t3, 0x4($t2)
/* 3AA0 */ or     $a1, $sp, $zero
/* 3AA4 */ addiu  $a1, $a1, 0x90
/* 3AA8 */ sh     $t3, 0x40($sp)
/* 3AAC */ lh     $t5, 0x2($t2)
/* 3AB0 */ addiu  $a0, $sp, 0x3C
/* 3AB4 */ sh     $t5, 0x3E($sp)
/* 3AB8 */ lh     $t6, 0x0($t2)
/* 3ABC */ jalr   $t9
/* 3AC0 */ sh     $t6, 0x3C($sp)
/* 3AC4 */ lw     $gp, 0x20($sp)
/* 3AC8 */ addiu  $a0, $zero, 0x8
/* 3ACC */ addiu  $a1, $zero, 0x14
/* 3AD0 */ lw     $t9, GOT_func_800155C4($gp)
/* 3AD4 */ jalr   $t9
/* 3AD8 */ nop
/* 3ADC */ lw     $gp, 0x20($sp)
/* 3AE0 */ mtc1   $v0, $f4
/* 3AE4 */ addiu  $a0, $zero, 0x3C
/* 3AE8 */ lw     $at, GOT_ro($gp)
/* 3AEC */ cvt.s.w $f18, $f4
/* 3AF0 */ lw     $t9, GOT_func_800155C4($gp)
/* 3AF4 */ lwc1   $f6, %lo(ro_4D4)($at)
/* 3AF8 */ addiu  $a1, $zero, 0x78
/* 3AFC */ mul.s  $f8, $f18, $f6
/* 3B00 */ jalr   $t9
/* 3B04 */ swc1   $f8, 0xA8($sp)
/* 3B08 */ lui    $t0, 0x140
/* 3B0C */ lui    $t7, 0x8018
/* 3B10 */ ori    $t0, $t0, 0x20
/* 3B14 */ addiu  $t8, $zero, 0x162
/* 3B18 */ addiu  $t1, $zero, 0x7F
/* 3B1C */ lw     $gp, 0x20($sp)
/* 3B20 */ sw     $v0, 0x74($sp)
/* 3B24 */ sw     $t7, 0xB0($sp)
/* 3B28 */ sw     $t0, 0xB4($sp)
/* 3B2C */ sh     $t8, 0xAE($sp)
/* 3B30 */ sb     $t1, 0xCC($sp)
/* 3B34 */ ori    $t9, $zero, 0xFFFF
/* 3B38 */ addiu  $t4, $sp, 0x6C
/* 3B3C */ sh     $t9, 0x58($t4)
/* 3B40 */ ori    $t3, $zero, 0xFFFF
/* 3B44 */ addiu  $t5, $sp, 0x6C
/* 3B48 */ sh     $t3, 0x5A($t5)
/* 3B4C */ ori    $t2, $zero, 0xFFFF
/* 3B50 */ addiu  $t6, $sp, 0x6C
/* 3B54 */ sh     $t2, 0x5C($t6)
/* 3B58 */ addiu  $t0, $sp, 0x6C
/* 3B5C */ addiu  $t7, $zero, 0x3CAF
/* 3B60 */ sw     $t7, 0x4C($t0)
/* 3B64 */ addiu  $t1, $sp, 0x6C
/* 3B68 */ addiu  $t8, $zero, 0x3CAF
/* 3B6C */ sw     $t8, 0x50($t1)
/* 3B70 */ addiu  $t9, $zero, 0x3CAF
/* 3B74 */ b      .LB820
/* 3B78 */ sw     $t9, 0x54($t4)
.L3B7C:
/* 3B7C */ lw     $t3, 0xD8($sp)
/* 3B80 */ bnel   $t3, $zero, .L3BEC
/* 3B84 */ lw     $t2, 0xD8($sp)
/* 3B88 */ mtc1   $zero, $f16
/* 3B8C */ lw     $at, GOT_bss($gp)
/* 3B90 */ mtc1   $zero, $f10
/* 3B94 */ mtc1   $zero, $f4
/* 3B98 */ swc1   $f16, %lo(bss_C)($at)
/* 3B9C */ lw     $at, GOT_bss($gp)
/* 3BA0 */ lw     $t5, GOT_bss($gp)
/* 3BA4 */ swc1   $f10, %lo(bss_10)($at)
/* 3BA8 */ lw     $at, GOT_bss($gp)
/* 3BAC */ addiu  $t5, $t5, %lo(bss_0)
/* 3BB0 */ sw     $t5, 0xD8($sp)
/* 3BB4 */ swc1   $f4, %lo(bss_14)($at)
/* 3BB8 */ lui    $at, 0x3F80
/* 3BBC */ mtc1   $at, $f18
/* 3BC0 */ lw     $at, GOT_bss($gp)
/* 3BC4 */ swc1   $f18, %lo(bss_8)($at)
/* 3BC8 */ lw     $at, GOT_bss($gp)
/* 3BCC */ sh     $zero, %lo(bss_0)($at)
/* 3BD0 */ lw     $at, GOT_bss($gp)
/* 3BD4 */ sh     $zero, %lo(bss_2)($at)
/* 3BD8 */ lw     $at, GOT_bss($gp)
/* 3BDC */ sh     $zero, %lo(bss_4)($at)
/* 3BE0 */ lw     $at, GOT_bss($gp)
/* 3BE4 */ sh     $zero, %lo(bss_6)($at)
/* 3BE8 */ lw     $t2, 0xD8($sp)
.L3BEC:
/* 3BEC */ bnel   $t2, $zero, .L3C00
/* 3BF0 */ lw     $t6, 0xD8($sp)
/* 3BF4 */ b      .LB904
/* 3BF8 */ addiu  $v0, $zero, -0x1
/* 3BFC */ lw     $t6, 0xD8($sp)
.L3C00:
/* 3C00 */ lw     $t9, GOT_func_800155C4($gp)
/* 3C04 */ addiu  $a0, $zero, -0x1E
/* 3C08 */ lwc1   $f6, 0xC($t6)
/* 3C0C */ addiu  $a1, $zero, 0x1E
/* 3C10 */ swc1   $f6, 0x9C($sp)
/* 3C14 */ lwc1   $f8, 0x10($t6)
/* 3C18 */ swc1   $f8, 0xA0($sp)
/* 3C1C */ lwc1   $f16, 0x14($t6)
/* 3C20 */ jalr   $t9
/* 3C24 */ swc1   $f16, 0xA4($sp)
/* 3C28 */ lw     $gp, 0x20($sp)
/* 3C2C */ mtc1   $v0, $f10
/* 3C30 */ addiu  $a0, $zero, -0x1E
/* 3C34 */ lw     $at, GOT_ro($gp)
/* 3C38 */ cvt.s.w $f4, $f10
/* 3C3C */ lw     $t9, GOT_func_800155C4($gp)
/* 3C40 */ lwc1   $f18, %lo(ro_4D8)($at)
/* 3C44 */ addiu  $a1, $zero, 0x1E
/* 3C48 */ mul.s  $f6, $f4, $f18
/* 3C4C */ jalr   $t9
/* 3C50 */ swc1   $f6, 0x90($sp)
/* 3C54 */ lw     $gp, 0x20($sp)
/* 3C58 */ mtc1   $v0, $f8
/* 3C5C */ addiu  $a0, $zero, 0x14
/* 3C60 */ lw     $at, GOT_ro($gp)
/* 3C64 */ cvt.s.w $f16, $f8
/* 3C68 */ lw     $t9, GOT_func_800155C4($gp)
/* 3C6C */ lwc1   $f10, %lo(ro_4DC)($at)
/* 3C70 */ addiu  $a1, $zero, 0x1E
/* 3C74 */ mul.s  $f4, $f16, $f10
/* 3C78 */ jalr   $t9
/* 3C7C */ swc1   $f4, 0x94($sp)
/* 3C80 */ lw     $gp, 0x20($sp)
/* 3C84 */ mtc1   $v0, $f18
/* 3C88 */ mtc1   $zero, $f10
/* 3C8C */ lw     $at, GOT_ro($gp)
/* 3C90 */ cvt.s.w $f6, $f18
/* 3C94 */ mtc1   $zero, $f4
/* 3C98 */ lwc1   $f8, %lo(ro_4E0)($at)
/* 3C9C */ lui    $at, 0x3F80
/* 3CA0 */ mtc1   $zero, $f18
/* 3CA4 */ lw     $t7, 0xD0($sp)
/* 3CA8 */ mul.s  $f16, $f6, $f8
/* 3CAC */ mtc1   $at, $f6
/* 3CB0 */ swc1   $f10, 0x48($sp)
/* 3CB4 */ swc1   $f4, 0x4C($sp)
/* 3CB8 */ swc1   $f18, 0x50($sp)
/* 3CBC */ swc1   $f6, 0x44($sp)
/* 3CC0 */ lw     $t9, GOT_func_80015DAC($gp)
/* 3CC4 */ swc1   $f16, 0x98($sp)
/* 3CC8 */ lh     $t0, 0x4($t7)
/* 3CCC */ or     $a1, $sp, $zero
/* 3CD0 */ addiu  $a1, $a1, 0x90
/* 3CD4 */ sh     $t0, 0x40($sp)
/* 3CD8 */ lh     $t8, 0x2($t7)
/* 3CDC */ addiu  $a0, $sp, 0x3C
/* 3CE0 */ sh     $t8, 0x3E($sp)
/* 3CE4 */ lh     $t1, 0x0($t7)
/* 3CE8 */ jalr   $t9
/* 3CEC */ sh     $t1, 0x3C($sp)
/* 3CF0 */ lw     $gp, 0x20($sp)
/* 3CF4 */ addiu  $t9, $zero, 0xFF
/* 3CF8 */ sb     $t9, 0xCC($sp)
/* 3CFC */ lw     $t9, GOT_func_800155C4($gp)
/* 3D00 */ addiu  $a0, $zero, 0x96
/* 3D04 */ addiu  $a1, $zero, 0xC8
/* 3D08 */ jalr   $t9
/* 3D0C */ nop
/* 3D10 */ lw     $gp, 0x20($sp)
/* 3D14 */ mtc1   $v0, $f8
/* 3D18 */ lui    $t4, 0x200
/* 3D1C */ lw     $at, GOT_ro($gp)
/* 3D20 */ cvt.s.w $f16, $f8
/* 3D24 */ ori    $t4, $t4, 0x110
/* 3D28 */ lwc1   $f10, %lo(ro_4E4)($at)
/* 3D2C */ lui    $t3, 0x220
/* 3D30 */ addiu  $t5, $zero, 0x19
/* 3D34 */ addiu  $t2, $zero, 0x24
/* 3D38 */ mul.s  $f4, $f16, $f10
/* 3D3C */ sw     $t4, 0xB0($sp)
/* 3D40 */ sw     $t3, 0xB4($sp)
/* 3D44 */ sw     $t5, 0x74($sp)
/* 3D48 */ sh     $t2, 0xAE($sp)
/* 3D4C */ b      .LB820
/* 3D50 */ swc1   $f4, 0xA8($sp)
.L3D54:
/* 3D54 */ lw     $t9, GOT_func_800155C4($gp)
/* 3D58 */ lui    $at, 0x4120
/* 3D5C */ mtc1   $at, $f18
/* 3D60 */ addiu  $a0, $zero, -0xF
/* 3D64 */ addiu  $a1, $zero, 0xF
/* 3D68 */ jalr   $t9
/* 3D6C */ swc1   $f18, 0xA0($sp)
/* 3D70 */ lw     $gp, 0x20($sp)
/* 3D74 */ mtc1   $v0, $f6
/* 3D78 */ addiu  $a0, $zero, -0xF
/* 3D7C */ lw     $at, GOT_ro($gp)
/* 3D80 */ cvt.s.w $f8, $f6
/* 3D84 */ lw     $t9, GOT_func_800155C4($gp)
/* 3D88 */ lwc1   $f16, %lo(ro_4E8)($at)
/* 3D8C */ addiu  $a1, $zero, 0xF
/* 3D90 */ mul.s  $f10, $f8, $f16
/* 3D94 */ jalr   $t9
/* 3D98 */ swc1   $f10, 0x90($sp)
/* 3D9C */ lw     $gp, 0x20($sp)
/* 3DA0 */ mtc1   $v0, $f4
/* 3DA4 */ mtc1   $zero, $f10
/* 3DA8 */ lw     $at, GOT_ro($gp)
/* 3DAC */ cvt.s.w $f18, $f4
/* 3DB0 */ mtc1   $zero, $f4
/* 3DB4 */ lwc1   $f6, %lo(ro_4EC)($at)
/* 3DB8 */ lui    $at, 0xBF80
/* 3DBC */ mtc1   $at, $f16
/* 3DC0 */ lui    $at, 0x3F80
/* 3DC4 */ mul.s  $f8, $f18, $f6
/* 3DC8 */ mtc1   $zero, $f18
/* 3DCC */ mtc1   $at, $f6
/* 3DD0 */ lw     $t6, 0xD0($sp)
/* 3DD4 */ swc1   $f10, 0x48($sp)
/* 3DD8 */ swc1   $f4, 0x4C($sp)
/* 3DDC */ swc1   $f16, 0x98($sp)
/* 3DE0 */ swc1   $f8, 0x94($sp)
/* 3DE4 */ swc1   $f18, 0x50($sp)
/* 3DE8 */ swc1   $f6, 0x44($sp)
/* 3DEC */ lh     $t0, 0x4($t6)
/* 3DF0 */ lw     $t9, GOT_func_80015DAC($gp)
/* 3DF4 */ or     $a1, $sp, $zero
/* 3DF8 */ sh     $t0, 0x40($sp)
/* 3DFC */ lh     $t8, 0x2($t6)
/* 3E00 */ addiu  $a1, $a1, 0x90
/* 3E04 */ addiu  $a0, $sp, 0x3C
/* 3E08 */ sh     $t8, 0x3E($sp)
/* 3E0C */ lh     $t7, 0x0($t6)
/* 3E10 */ jalr   $t9
/* 3E14 */ sh     $t7, 0x3C($sp)
/* 3E18 */ lw     $gp, 0x20($sp)
/* 3E1C */ addiu  $t1, $zero, 0xFF
/* 3E20 */ sb     $t1, 0xCC($sp)
/* 3E24 */ lw     $t9, GOT_func_800155C4($gp)
/* 3E28 */ addiu  $a0, $zero, 0xA
/* 3E2C */ addiu  $a1, $zero, 0x14
/* 3E30 */ jalr   $t9
/* 3E34 */ nop
/* 3E38 */ lw     $gp, 0x20($sp)
/* 3E3C */ mtc1   $v0, $f8
/* 3E40 */ lui    $t9, 0x200
/* 3E44 */ lw     $at, GOT_ro($gp)
/* 3E48 */ cvt.s.w $f16, $f8
/* 3E4C */ ori    $t9, $t9, 0x110
/* 3E50 */ lwc1   $f10, %lo(ro_4F0)($at)
/* 3E54 */ lui    $t4, 0x20
/* 3E58 */ addiu  $t3, $zero, 0x19
/* 3E5C */ addiu  $t5, $zero, 0x156
/* 3E60 */ mul.s  $f4, $f16, $f10
/* 3E64 */ sw     $t9, 0xB0($sp)
/* 3E68 */ sw     $t4, 0xB4($sp)
/* 3E6C */ sw     $t3, 0x74($sp)
/* 3E70 */ sh     $t5, 0xAE($sp)
/* 3E74 */ b      .LB820
/* 3E78 */ swc1   $f4, 0xA8($sp)
.L3E7C:
/* 3E7C */ lw     $t2, 0xD8($sp)
/* 3E80 */ bnel   $t2, $zero, .L3EEC
/* 3E84 */ lw     $t8, 0xD8($sp)
/* 3E88 */ mtc1   $zero, $f18
/* 3E8C */ lw     $at, GOT_bss($gp)
/* 3E90 */ mtc1   $zero, $f6
/* 3E94 */ mtc1   $zero, $f8
/* 3E98 */ swc1   $f18, %lo(bss_C)($at)
/* 3E9C */ lw     $at, GOT_bss($gp)
/* 3EA0 */ lw     $t0, GOT_bss($gp)
/* 3EA4 */ swc1   $f6, %lo(bss_10)($at)
/* 3EA8 */ lw     $at, GOT_bss($gp)
/* 3EAC */ addiu  $t0, $t0, %lo(bss_0)
/* 3EB0 */ sw     $t0, 0xD8($sp)
/* 3EB4 */ swc1   $f8, %lo(bss_14)($at)
/* 3EB8 */ lui    $at, 0x3F80
/* 3EBC */ mtc1   $at, $f16
/* 3EC0 */ lw     $at, GOT_bss($gp)
/* 3EC4 */ swc1   $f16, %lo(bss_8)($at)
/* 3EC8 */ lw     $at, GOT_bss($gp)
/* 3ECC */ sh     $zero, %lo(bss_0)($at)
/* 3ED0 */ lw     $at, GOT_bss($gp)
/* 3ED4 */ sh     $zero, %lo(bss_2)($at)
/* 3ED8 */ lw     $at, GOT_bss($gp)
/* 3EDC */ sh     $zero, %lo(bss_4)($at)
/* 3EE0 */ lw     $at, GOT_bss($gp)
/* 3EE4 */ sh     $zero, %lo(bss_6)($at)
/* 3EE8 */ lw     $t8, 0xD8($sp)
.L3EEC:
/* 3EEC */ bnel   $t8, $zero, .L3F00
/* 3EF0 */ lw     $t6, 0xD8($sp)
/* 3EF4 */ b      .LB904
/* 3EF8 */ addiu  $v0, $zero, -0x1
/* 3EFC */ lw     $t6, 0xD8($sp)
.L3F00:
/* 3F00 */ lw     $at, GOT_ro($gp)
/* 3F04 */ lui    $t4, 0x8044
/* 3F08 */ lwc1   $f10, 0xC($t6)
/* 3F0C */ lwc1   $f6, %lo(ro_4F4)($at)
/* 3F10 */ addiu  $t7, $zero, 0xA
/* 3F14 */ swc1   $f10, 0x9C($sp)
/* 3F18 */ lwc1   $f4, 0x10($t6)
/* 3F1C */ addiu  $t1, $zero, 0xFF
/* 3F20 */ addiu  $t9, $zero, 0x10
/* 3F24 */ swc1   $f4, 0xA0($sp)
/* 3F28 */ lwc1   $f18, 0x14($t6)
/* 3F2C */ ori    $t4, $t4, 0x202
/* 3F30 */ addiu  $t3, $zero, 0x4F9
/* 3F34 */ lui    $t5, 0x200
/* 3F38 */ sw     $t7, 0x74($sp)
/* 3F3C */ sb     $t1, 0xCC($sp)
/* 3F40 */ sb     $t9, 0xCD($sp)
/* 3F44 */ sw     $t4, 0xB0($sp)
/* 3F48 */ sh     $t3, 0xAE($sp)
/* 3F4C */ sw     $t5, 0xB4($sp)
/* 3F50 */ swc1   $f6, 0xA8($sp)
/* 3F54 */ b      .LB820
/* 3F58 */ swc1   $f18, 0xA4($sp)
.L3F5C:
/* 3F5C */ lw     $at, GOT_ro($gp)
/* 3F60 */ lui    $t8, 0x10
/* 3F64 */ addiu  $t2, $zero, 0xA
/* 3F68 */ lwc1   $f8, %lo(ro_4F8)($at)
/* 3F6C */ addiu  $t0, $zero, 0xFF
/* 3F70 */ ori    $t8, $t8, 0x111
/* 3F74 */ addiu  $t6, $zero, 0xDC
/* 3F78 */ addiu  $t7, $zero, 0x20
/* 3F7C */ sw     $t2, 0x74($sp)
/* 3F80 */ sb     $t0, 0xCC($sp)
/* 3F84 */ sw     $t8, 0xB0($sp)
/* 3F88 */ sh     $t6, 0xAE($sp)
/* 3F8C */ sb     $t7, 0xCD($sp)
/* 3F90 */ b      .LB820
/* 3F94 */ swc1   $f8, 0xA8($sp)
.L3F98:
/* 3F98 */ lw     $t9, GOT_func_800155C4($gp)
/* 3F9C */ addiu  $a0, $zero, -0x28
/* 3FA0 */ addiu  $a1, $zero, 0x28
/* 3FA4 */ jalr   $t9
/* 3FA8 */ nop
/* 3FAC */ lw     $gp, 0x20($sp)
/* 3FB0 */ mtc1   $v0, $f16
/* 3FB4 */ addiu  $a0, $zero, -0x28
/* 3FB8 */ lw     $at, GOT_ro($gp)
/* 3FBC */ cvt.s.w $f10, $f16
/* 3FC0 */ lw     $t9, GOT_func_800155C4($gp)
/* 3FC4 */ lwc1   $f4, %lo(ro_4FC)($at)
/* 3FC8 */ addiu  $a1, $zero, 0x28
/* 3FCC */ mul.s  $f18, $f10, $f4
/* 3FD0 */ jalr   $t9
/* 3FD4 */ swc1   $f18, 0x9C($sp)
/* 3FD8 */ lw     $gp, 0x20($sp)
/* 3FDC */ mtc1   $v0, $f6
/* 3FE0 */ addiu  $a0, $zero, -0x28
/* 3FE4 */ lw     $at, GOT_ro($gp)
/* 3FE8 */ cvt.s.w $f8, $f6
/* 3FEC */ lw     $t9, GOT_func_800155C4($gp)
/* 3FF0 */ lwc1   $f16, %lo(ro_500)($at)
/* 3FF4 */ addiu  $a1, $zero, 0x28
/* 3FF8 */ mul.s  $f10, $f8, $f16
/* 3FFC */ jalr   $t9
/* 4000 */ swc1   $f10, 0xA0($sp)
/* 4004 */ lw     $gp, 0x20($sp)
/* 4008 */ mtc1   $v0, $f4
/* 400C */ addiu  $a0, $zero, 0x1
/* 4010 */ lw     $at, GOT_ro($gp)
/* 4014 */ cvt.s.w $f18, $f4
/* 4018 */ lw     $t9, GOT_func_800155C4($gp)
/* 401C */ lwc1   $f6, %lo(ro_504)($at)
/* 4020 */ addiu  $a1, $zero, 0x3
/* 4024 */ mul.s  $f8, $f18, $f6
/* 4028 */ jalr   $t9
/* 402C */ swc1   $f8, 0xA4($sp)
/* 4030 */ lw     $gp, 0x20($sp)
/* 4034 */ mtc1   $v0, $f16
/* 4038 */ or     $a0, $zero, $zero
/* 403C */ lw     $at, GOT_ro($gp)
/* 4040 */ cvt.s.w $f10, $f16
/* 4044 */ lw     $t9, GOT_func_800155C4($gp)
/* 4048 */ lwc1   $f4, %lo(ro_508)($at)
/* 404C */ addiu  $a1, $zero, 0x28
/* 4050 */ mul.s  $f18, $f10, $f4
/* 4054 */ jalr   $t9
/* 4058 */ swc1   $f18, 0xA8($sp)
/* 405C */ lw     $t2, 0x6C($sp)
/* 4060 */ lui    $t9, 0x10
/* 4064 */ addiu  $t1, $v0, 0x28
/* 4068 */ ori    $t9, $t9, 0x111
/* 406C */ addiu  $t4, $zero, 0x16E
/* 4070 */ addiu  $t3, $zero, 0xFF
/* 4074 */ addiu  $t5, $zero, 0x20
/* 4078 */ sw     $t1, 0x74($sp)
/* 407C */ lw     $gp, 0x20($sp)
/* 4080 */ sw     $t9, 0xB0($sp)
/* 4084 */ sh     $t4, 0xAE($sp)
/* 4088 */ sb     $t3, 0xCC($sp)
/* 408C */ beqz   $t2, .L40C8
/* 4090 */ sb     $t5, 0xCD($sp)
/* 4094 */ lwc1   $f6, 0x9C($sp)
/* 4098 */ lwc1   $f8, 0xC($t2)
/* 409C */ lwc1   $f10, 0xA0($sp)
/* 40A0 */ add.s  $f16, $f6, $f8
/* 40A4 */ lwc1   $f6, 0xA4($sp)
/* 40A8 */ swc1   $f16, 0x9C($sp)
/* 40AC */ lwc1   $f4, 0x10($t2)
/* 40B0 */ add.s  $f18, $f10, $f4
/* 40B4 */ swc1   $f18, 0xA0($sp)
/* 40B8 */ lwc1   $f8, 0x14($t2)
/* 40BC */ add.s  $f16, $f6, $f8
/* 40C0 */ b      .L40F8
/* 40C4 */ swc1   $f16, 0xA4($sp)
.L40C8:
/* 40C8 */ lwc1   $f10, 0x9C($sp)
/* 40CC */ lwc1   $f4, 0x84($sp)
/* 40D0 */ lwc1   $f6, 0xA0($sp)
/* 40D4 */ lwc1   $f8, 0x88($sp)
/* 40D8 */ add.s  $f18, $f10, $f4
/* 40DC */ lwc1   $f4, 0x8C($sp)
/* 40E0 */ lwc1   $f10, 0xA4($sp)
/* 40E4 */ add.s  $f16, $f6, $f8
/* 40E8 */ swc1   $f18, 0x9C($sp)
/* 40EC */ add.s  $f18, $f10, $f4
/* 40F0 */ swc1   $f16, 0xA0($sp)
/* 40F4 */ swc1   $f18, 0xA4($sp)
.L40F8:
/* 40F8 */ lw     $t0, GOT_D_8008C9B4($gp)
/* 40FC */ addiu  $a0, $sp, 0x6C
/* 4100 */ or     $a1, $zero, $zero
/* 4104 */ lw     $t0, 0x0($t0)
/* 4108 */ lw     $t8, 0x0($t0)
/* 410C */ lw     $t9, 0x8($t8)  # D_8008C9B4[1]
/* 4110 */ jalr   $t9
/* 4114 */ nop
/* 4118 */ sh     $v0, 0x62($sp)
/* 411C */ lw     $gp, 0x20($sp)
/* 4120 */ b      .LB904
/* 4124 */ lh     $v0, 0x62($sp)
.L4128:
/* 4128 */ lw     $at, GOT_ro($gp)
/* 412C */ addiu  $t7, $zero, 0xFF
/* 4130 */ lui    $t1, 0x10
/* 4134 */ lwc1   $f6, %lo(ro_50C)($at)
/* 4138 */ addiu  $t6, $zero, 0x1F4
/* 413C */ sb     $t7, 0xCC($sp)
/* 4140 */ ori    $t1, $t1, 0x211
/* 4144 */ addiu  $t4, $zero, 0xDC
/* 4148 */ addiu  $t3, $zero, 0xFF
/* 414C */ addiu  $t5, $zero, 0x20
/* 4150 */ sw     $t6, 0x74($sp)
/* 4154 */ sw     $t1, 0xB0($sp)
/* 4158 */ sh     $t4, 0xAE($sp)
/* 415C */ sb     $t3, 0xCC($sp)
/* 4160 */ sb     $t5, 0xCD($sp)
/* 4164 */ b      .LB820
/* 4168 */ swc1   $f6, 0xA8($sp)
.L416C:
/* 416C */ lw     $at, GOT_ro($gp)
/* 4170 */ lui    $t8, 0x18
/* 4174 */ addiu  $t2, $zero, 0xFF
/* 4178 */ lwc1   $f8, %lo(ro_510)($at)
/* 417C */ addiu  $t0, $zero, 0x32
/* 4180 */ ori    $t8, $t8, 0x200
/* 4184 */ addiu  $t9, $zero, 0x73
/* 4188 */ sb     $t2, 0xCC($sp)
/* 418C */ sw     $t0, 0x74($sp)
/* 4190 */ sw     $t8, 0xB0($sp)
/* 4194 */ sh     $t9, 0xAE($sp)
/* 4198 */ b      .LB820
/* 419C */ swc1   $f8, 0xA8($sp)
.L41A0:
/* 41A0 */ lw     $at, GOT_ro($gp)
/* 41A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 41A8 */ addiu  $t6, $zero, 0xFF
/* 41AC */ lwc1   $f16, %lo(ro_514)($at)
/* 41B0 */ sb     $t6, 0xCC($sp)
/* 41B4 */ or     $a0, $zero, $zero
/* 41B8 */ addiu  $a1, $zero, 0xA
/* 41BC */ jalr   $t9
/* 41C0 */ swc1   $f16, 0xA8($sp)
/* 41C4 */ lui    $t1, 0x18
/* 41C8 */ addiu  $t7, $v0, 0x14
/* 41CC */ ori    $t1, $t1, 0x200
/* 41D0 */ addiu  $t4, $zero, 0x73
/* 41D4 */ sw     $t7, 0x74($sp)
/* 41D8 */ lw     $gp, 0x20($sp)
/* 41DC */ sw     $t1, 0xB0($sp)
/* 41E0 */ b      .LB820
/* 41E4 */ sh     $t4, 0xAE($sp)
.L41E8:
/* 41E8 */ lw     $t3, 0xD8($sp)
/* 41EC */ bnez   $t3, .L4254
/* 41F0 */ nop
/* 41F4 */ mtc1   $zero, $f10
/* 41F8 */ lw     $at, GOT_bss($gp)
/* 41FC */ mtc1   $zero, $f4
/* 4200 */ mtc1   $zero, $f18
/* 4204 */ swc1   $f10, %lo(bss_C)($at)
/* 4208 */ lw     $at, GOT_bss($gp)
/* 420C */ lw     $t5, GOT_bss($gp)
/* 4210 */ swc1   $f4, %lo(bss_10)($at)
/* 4214 */ lw     $at, GOT_bss($gp)
/* 4218 */ addiu  $t5, $t5, %lo(bss_0)
/* 421C */ sw     $t5, 0xD8($sp)
/* 4220 */ swc1   $f18, %lo(bss_14)($at)
/* 4224 */ lui    $at, 0x3F80
/* 4228 */ mtc1   $at, $f6
/* 422C */ lw     $at, GOT_bss($gp)
/* 4230 */ swc1   $f6, %lo(bss_8)($at)
/* 4234 */ lw     $at, GOT_bss($gp)
/* 4238 */ sh     $zero, %lo(bss_0)($at)
/* 423C */ lw     $at, GOT_bss($gp)
/* 4240 */ sh     $zero, %lo(bss_2)($at)
/* 4244 */ lw     $at, GOT_bss($gp)
/* 4248 */ sh     $zero, %lo(bss_4)($at)
/* 424C */ lw     $at, GOT_bss($gp)
/* 4250 */ sh     $zero, %lo(bss_6)($at)
.L4254:
/* 4254 */ lw     $t9, GOT_func_800155C4($gp)
/* 4258 */ addiu  $a0, $zero, -0x1E
/* 425C */ addiu  $a1, $zero, 0x1E
/* 4260 */ jalr   $t9
/* 4264 */ nop
/* 4268 */ lw     $gp, 0x20($sp)
/* 426C */ mtc1   $v0, $f8
/* 4270 */ addiu  $a0, $zero, -0x1E
/* 4274 */ lw     $at, GOT_ro($gp)
/* 4278 */ cvt.s.w $f16, $f8
/* 427C */ lw     $t9, GOT_func_800155C4($gp)
/* 4280 */ lwc1   $f10, %lo(ro_518)($at)
/* 4284 */ addiu  $a1, $zero, 0x1E
/* 4288 */ mul.s  $f4, $f16, $f10
/* 428C */ jalr   $t9
/* 4290 */ swc1   $f4, 0x90($sp)
/* 4294 */ lw     $gp, 0x20($sp)
/* 4298 */ mtc1   $v0, $f18
/* 429C */ addiu  $a0, $zero, 0x14
/* 42A0 */ lw     $at, GOT_ro($gp)
/* 42A4 */ cvt.s.w $f6, $f18
/* 42A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 42AC */ lwc1   $f8, %lo(ro_51C)($at)
/* 42B0 */ addiu  $a1, $zero, 0x1E
/* 42B4 */ mul.s  $f16, $f6, $f8
/* 42B8 */ jalr   $t9
/* 42BC */ swc1   $f16, 0x90($sp)
/* 42C0 */ lw     $gp, 0x20($sp)
/* 42C4 */ mtc1   $v0, $f10
/* 42C8 */ mtc1   $zero, $f8
/* 42CC */ lw     $at, GOT_ro($gp)
/* 42D0 */ cvt.s.w $f4, $f10
/* 42D4 */ mtc1   $zero, $f16
/* 42D8 */ lwc1   $f18, %lo(ro_520)($at)
/* 42DC */ lui    $at, 0x3F80
/* 42E0 */ mtc1   $zero, $f10
/* 42E4 */ lw     $t2, 0xD0($sp)
/* 42E8 */ mul.s  $f6, $f4, $f18
/* 42EC */ mtc1   $at, $f4
/* 42F0 */ lw     $t8, 0xD8($sp)
/* 42F4 */ swc1   $f8, 0x48($sp)
/* 42F8 */ swc1   $f16, 0x4C($sp)
/* 42FC */ swc1   $f10, 0x50($sp)
/* 4300 */ swc1   $f4, 0x44($sp)
/* 4304 */ swc1   $f6, 0x94($sp)
/* 4308 */ lh     $t0, 0x4($t2)
/* 430C */ beqz   $t8, .L4328
/* 4310 */ sh     $t0, 0x40($sp)
/* 4314 */ lh     $t9, 0x2($t8)
/* 4318 */ lh     $t6, 0x2($t2)
/* 431C */ addu   $t7, $t9, $t6
/* 4320 */ b      .L4334
/* 4324 */ sh     $t7, 0x3E($sp)
.L4328:
/* 4328 */ lw     $t1, 0xD0($sp)
/* 432C */ lh     $t4, 0x2($t1)
/* 4330 */ sh     $t4, 0x3E($sp)
.L4334:
/* 4334 */ lw     $t3, 0xD0($sp)
/* 4338 */ lw     $t9, GOT_func_80015DAC($gp)
/* 433C */ or     $a1, $sp, $zero
/* 4340 */ lh     $t5, 0x0($t3)
/* 4344 */ addiu  $a1, $a1, 0x90
/* 4348 */ addiu  $a0, $sp, 0x3C
/* 434C */ jalr   $t9
/* 4350 */ sh     $t5, 0x3C($sp)
/* 4354 */ lw     $gp, 0x20($sp)
/* 4358 */ addiu  $t0, $zero, 0x9B
/* 435C */ addiu  $t8, $zero, 0x100
/* 4360 */ lw     $t9, GOT_func_800155C4($gp)
/* 4364 */ sb     $t0, 0xCC($sp)
/* 4368 */ sw     $t8, 0xB0($sp)
/* 436C */ addiu  $a0, $zero, 0xA
/* 4370 */ jalr   $t9
/* 4374 */ addiu  $a1, $zero, 0x14
/* 4378 */ lw     $gp, 0x20($sp)
/* 437C */ mtc1   $v0, $f18
/* 4380 */ addiu  $t2, $zero, 0x1E
/* 4384 */ lw     $at, GOT_ro($gp)
/* 4388 */ cvt.s.w $f6, $f18
/* 438C */ addiu  $t9, $zero, 0x60
/* 4390 */ lwc1   $f8, %lo(ro_524)($at)
/* 4394 */ sw     $t2, 0x74($sp)
/* 4398 */ sh     $t9, 0xAE($sp)
/* 439C */ mul.s  $f16, $f6, $f8
/* 43A0 */ b      .LB820
/* 43A4 */ swc1   $f16, 0xA8($sp)
.L43A8:
/* 43A8 */ lw     $t6, 0xD8($sp)
/* 43AC */ bnez   $t6, .L4414
/* 43B0 */ nop
/* 43B4 */ mtc1   $zero, $f10
/* 43B8 */ lw     $at, GOT_bss($gp)
/* 43BC */ mtc1   $zero, $f4
/* 43C0 */ mtc1   $zero, $f18
/* 43C4 */ swc1   $f10, %lo(bss_C)($at)
/* 43C8 */ lw     $at, GOT_bss($gp)
/* 43CC */ lw     $t7, GOT_bss($gp)
/* 43D0 */ swc1   $f4, %lo(bss_10)($at)
/* 43D4 */ lw     $at, GOT_bss($gp)
/* 43D8 */ addiu  $t7, $t7, %lo(bss_0)
/* 43DC */ sw     $t7, 0xD8($sp)
/* 43E0 */ swc1   $f18, %lo(bss_14)($at)
/* 43E4 */ lui    $at, 0x3F80
/* 43E8 */ mtc1   $at, $f6
/* 43EC */ lw     $at, GOT_bss($gp)
/* 43F0 */ swc1   $f6, %lo(bss_8)($at)
/* 43F4 */ lw     $at, GOT_bss($gp)
/* 43F8 */ sh     $zero, %lo(bss_0)($at)
/* 43FC */ lw     $at, GOT_bss($gp)
/* 4400 */ sh     $zero, %lo(bss_2)($at)
/* 4404 */ lw     $at, GOT_bss($gp)
/* 4408 */ sh     $zero, %lo(bss_4)($at)
/* 440C */ lw     $at, GOT_bss($gp)
/* 4410 */ sh     $zero, %lo(bss_6)($at)
.L4414:
/* 4414 */ lw     $t9, GOT_func_800155C4($gp)
/* 4418 */ addiu  $a0, $zero, -0x1E
/* 441C */ addiu  $a1, $zero, 0x1E
/* 4420 */ jalr   $t9
/* 4424 */ nop
/* 4428 */ lw     $gp, 0x20($sp)
/* 442C */ mtc1   $v0, $f8
/* 4430 */ addiu  $a0, $zero, -0x1E
/* 4434 */ lw     $at, GOT_ro($gp)
/* 4438 */ cvt.s.w $f16, $f8
/* 443C */ lw     $t9, GOT_func_800155C4($gp)
/* 4440 */ lwc1   $f10, %lo(ro_528)($at)
/* 4444 */ addiu  $a1, $zero, 0x1E
/* 4448 */ mul.s  $f4, $f16, $f10
/* 444C */ jalr   $t9
/* 4450 */ swc1   $f4, 0x90($sp)
/* 4454 */ lw     $gp, 0x20($sp)
/* 4458 */ mtc1   $v0, $f18
/* 445C */ addiu  $a0, $zero, 0x14
/* 4460 */ lw     $at, GOT_ro($gp)
/* 4464 */ cvt.s.w $f6, $f18
/* 4468 */ lw     $t9, GOT_func_800155C4($gp)
/* 446C */ lwc1   $f8, %lo(ro_52C)($at)
/* 4470 */ addiu  $a1, $zero, 0x1E
/* 4474 */ mul.s  $f16, $f6, $f8
/* 4478 */ jalr   $t9
/* 447C */ swc1   $f16, 0x90($sp)
/* 4480 */ lw     $gp, 0x20($sp)
/* 4484 */ mtc1   $v0, $f10
/* 4488 */ mtc1   $zero, $f8
/* 448C */ lw     $at, GOT_ro($gp)
/* 4490 */ cvt.s.w $f4, $f10
/* 4494 */ mtc1   $zero, $f16
/* 4498 */ lwc1   $f18, %lo(ro_530)($at)
/* 449C */ lui    $at, 0x3F80
/* 44A0 */ mtc1   $zero, $f10
/* 44A4 */ lw     $t1, 0xD0($sp)
/* 44A8 */ mul.s  $f6, $f4, $f18
/* 44AC */ mtc1   $at, $f4
/* 44B0 */ lw     $t3, 0xD8($sp)
/* 44B4 */ swc1   $f8, 0x48($sp)
/* 44B8 */ swc1   $f16, 0x4C($sp)
/* 44BC */ swc1   $f10, 0x50($sp)
/* 44C0 */ swc1   $f4, 0x44($sp)
/* 44C4 */ swc1   $f6, 0x94($sp)
/* 44C8 */ lh     $t4, 0x4($t1)
/* 44CC */ beqz   $t3, .L44E8
/* 44D0 */ sh     $t4, 0x40($sp)
/* 44D4 */ lh     $t5, 0x2($t3)
/* 44D8 */ lh     $t0, 0x2($t1)
/* 44DC */ addu   $t8, $t5, $t0
/* 44E0 */ b      .L44F4
/* 44E4 */ sh     $t8, 0x3E($sp)
.L44E8:
/* 44E8 */ lw     $t2, 0xD0($sp)
/* 44EC */ lh     $t9, 0x2($t2)
/* 44F0 */ sh     $t9, 0x3E($sp)
.L44F4:
/* 44F4 */ lw     $t6, 0xD0($sp)
/* 44F8 */ lw     $t9, GOT_func_80015DAC($gp)
/* 44FC */ or     $a1, $sp, $zero
/* 4500 */ lh     $t7, 0x0($t6)
/* 4504 */ addiu  $a1, $a1, 0x90
/* 4508 */ addiu  $a0, $sp, 0x3C
/* 450C */ jalr   $t9
/* 4510 */ sh     $t7, 0x3C($sp)
/* 4514 */ lw     $gp, 0x20($sp)
/* 4518 */ addiu  $t4, $zero, 0x9B
/* 451C */ sb     $t4, 0xCC($sp)
/* 4520 */ lw     $t9, GOT_func_800155C4($gp)
/* 4524 */ addiu  $a0, $zero, 0xA
/* 4528 */ addiu  $a1, $zero, 0x14
/* 452C */ jalr   $t9
/* 4530 */ nop
/* 4534 */ lw     $gp, 0x20($sp)
/* 4538 */ mtc1   $v0, $f18
/* 453C */ addiu  $t3, $zero, 0x100
/* 4540 */ lw     $at, GOT_ro($gp)
/* 4544 */ cvt.s.w $f6, $f18
/* 4548 */ addiu  $t1, $zero, 0x1E
/* 454C */ lwc1   $f8, %lo(ro_534)($at)
/* 4550 */ addiu  $t5, $zero, 0x158
/* 4554 */ sw     $t3, 0xB0($sp)
/* 4558 */ sw     $t1, 0x74($sp)
/* 455C */ mul.s  $f16, $f6, $f8
/* 4560 */ sh     $t5, 0xAE($sp)
/* 4564 */ b      .LB820
/* 4568 */ swc1   $f16, 0xA8($sp)
.L456C:
/* 456C */ lw     $t9, GOT_func_800155C4($gp)
/* 4570 */ addiu  $a0, $zero, -0xF
/* 4574 */ addiu  $a1, $zero, 0xF
/* 4578 */ jalr   $t9
/* 457C */ nop
/* 4580 */ lw     $gp, 0x20($sp)
/* 4584 */ mtc1   $v0, $f10
/* 4588 */ addiu  $a0, $zero, -0xF
/* 458C */ lw     $at, GOT_ro($gp)
/* 4590 */ cvt.s.w $f4, $f10
/* 4594 */ lw     $t9, GOT_func_800155C4($gp)
/* 4598 */ lwc1   $f18, %lo(ro_538)($at)
/* 459C */ addiu  $a1, $zero, 0xF
/* 45A0 */ mul.s  $f6, $f4, $f18
/* 45A4 */ jalr   $t9
/* 45A8 */ swc1   $f6, 0x90($sp)
/* 45AC */ lw     $gp, 0x20($sp)
/* 45B0 */ mtc1   $v0, $f8
/* 45B4 */ mtc1   $zero, $f6
/* 45B8 */ lw     $at, GOT_ro($gp)
/* 45BC */ cvt.s.w $f16, $f8
/* 45C0 */ mtc1   $zero, $f8
/* 45C4 */ lwc1   $f10, %lo(ro_53C)($at)
/* 45C8 */ lui    $at, 0xC0A0
/* 45CC */ mtc1   $at, $f18
/* 45D0 */ lui    $at, 0x3F80
/* 45D4 */ mul.s  $f4, $f16, $f10
/* 45D8 */ mtc1   $zero, $f16
/* 45DC */ mtc1   $at, $f10
/* 45E0 */ lw     $t0, 0xD0($sp)
/* 45E4 */ swc1   $f6, 0x48($sp)
/* 45E8 */ swc1   $f8, 0x4C($sp)
/* 45EC */ swc1   $f18, 0x94($sp)
/* 45F0 */ swc1   $f4, 0x98($sp)
/* 45F4 */ swc1   $f16, 0x50($sp)
/* 45F8 */ swc1   $f10, 0x44($sp)
/* 45FC */ lh     $t8, 0x4($t0)
/* 4600 */ or     $a1, $sp, $zero
/* 4604 */ addiu  $a1, $a1, 0x90
/* 4608 */ sh     $t8, 0x40($sp)
/* 460C */ lh     $t2, 0x2($t0)
/* 4610 */ addiu  $a0, $sp, 0x3C
/* 4614 */ sh     $t2, 0x3E($sp)
/* 4618 */ lh     $t9, 0x0($t0)
/* 461C */ sh     $t9, 0x3C($sp)
/* 4620 */ lw     $t9, GOT_func_80015DAC($gp)
/* 4624 */ jalr   $t9
/* 4628 */ nop
/* 462C */ lw     $gp, 0x20($sp)
/* 4630 */ addiu  $t6, $zero, 0xFF
/* 4634 */ sb     $t6, 0xCC($sp)
/* 4638 */ lw     $t9, GOT_func_800155C4($gp)
/* 463C */ addiu  $a0, $zero, 0xA
/* 4640 */ addiu  $a1, $zero, 0x14
/* 4644 */ jalr   $t9
/* 4648 */ nop
/* 464C */ lw     $gp, 0x20($sp)
/* 4650 */ mtc1   $v0, $f4
/* 4654 */ lui    $t7, 0x200
/* 4658 */ lw     $at, GOT_ro($gp)
/* 465C */ cvt.s.w $f18, $f4
/* 4660 */ ori    $t7, $t7, 0x100
/* 4664 */ lwc1   $f6, %lo(ro_540)($at)
/* 4668 */ lui    $t4, 0x20
/* 466C */ addiu  $t3, $zero, 0x19
/* 4670 */ addiu  $t1, $zero, 0x156
/* 4674 */ mul.s  $f8, $f18, $f6
/* 4678 */ sw     $t7, 0xB0($sp)
/* 467C */ sw     $t4, 0xB4($sp)
/* 4680 */ sw     $t3, 0x74($sp)
/* 4684 */ sh     $t1, 0xAE($sp)
/* 4688 */ b      .LB820
/* 468C */ swc1   $f8, 0xA8($sp)
.L4690:
/* 4690 */ lw     $t5, 0xD8($sp)
/* 4694 */ bnez   $t5, .L46FC
/* 4698 */ nop
/* 469C */ mtc1   $zero, $f16
/* 46A0 */ lw     $at, GOT_bss($gp)
/* 46A4 */ mtc1   $zero, $f10
/* 46A8 */ mtc1   $zero, $f4
/* 46AC */ swc1   $f16, %lo(bss_C)($at)
/* 46B0 */ lw     $at, GOT_bss($gp)
/* 46B4 */ lw     $t8, GOT_bss($gp)
/* 46B8 */ swc1   $f10, %lo(bss_10)($at)
/* 46BC */ lw     $at, GOT_bss($gp)
/* 46C0 */ addiu  $t8, $t8, %lo(bss_0)
/* 46C4 */ sw     $t8, 0xD8($sp)
/* 46C8 */ swc1   $f4, %lo(bss_14)($at)
/* 46CC */ lui    $at, 0x3F80
/* 46D0 */ mtc1   $at, $f18
/* 46D4 */ lw     $at, GOT_bss($gp)
/* 46D8 */ swc1   $f18, %lo(bss_8)($at)
/* 46DC */ lw     $at, GOT_bss($gp)
/* 46E0 */ sh     $zero, %lo(bss_0)($at)
/* 46E4 */ lw     $at, GOT_bss($gp)
/* 46E8 */ sh     $zero, %lo(bss_2)($at)
/* 46EC */ lw     $at, GOT_bss($gp)
/* 46F0 */ sh     $zero, %lo(bss_4)($at)
/* 46F4 */ lw     $at, GOT_bss($gp)
/* 46F8 */ sh     $zero, %lo(bss_6)($at)
.L46FC:
/* 46FC */ lw     $t9, GOT_func_800155C4($gp)
/* 4700 */ addiu  $a0, $zero, -0x1E
/* 4704 */ addiu  $a1, $zero, 0x1E
/* 4708 */ jalr   $t9
/* 470C */ nop
/* 4710 */ lw     $gp, 0x20($sp)
/* 4714 */ mtc1   $v0, $f6
/* 4718 */ addiu  $a0, $zero, -0x1E
/* 471C */ lw     $at, GOT_ro($gp)
/* 4720 */ cvt.s.w $f8, $f6
/* 4724 */ lw     $t9, GOT_func_800155C4($gp)
/* 4728 */ lwc1   $f16, %lo(ro_544)($at)
/* 472C */ addiu  $a1, $zero, 0x1E
/* 4730 */ mul.s  $f10, $f8, $f16
/* 4734 */ jalr   $t9
/* 4738 */ swc1   $f10, 0x90($sp)
/* 473C */ lw     $gp, 0x20($sp)
/* 4740 */ mtc1   $v0, $f4
/* 4744 */ addiu  $a0, $zero, -0x1E
/* 4748 */ lw     $at, GOT_ro($gp)
/* 474C */ cvt.s.w $f18, $f4
/* 4750 */ lw     $t9, GOT_func_800155C4($gp)
/* 4754 */ lwc1   $f6, %lo(ro_548)($at)
/* 4758 */ addiu  $a1, $zero, 0x1E
/* 475C */ mul.s  $f8, $f18, $f6
/* 4760 */ jalr   $t9
/* 4764 */ swc1   $f8, 0x98($sp)
/* 4768 */ lw     $gp, 0x20($sp)
/* 476C */ mtc1   $v0, $f16
/* 4770 */ lw     $t0, 0xD8($sp)
/* 4774 */ lw     $at, GOT_ro($gp)
/* 4778 */ cvt.s.w $f10, $f16
/* 477C */ addiu  $t2, $zero, 0xFF
/* 4780 */ lwc1   $f4, %lo(ro_54C)($at)
/* 4784 */ sb     $t2, 0xCC($sp)
/* 4788 */ mul.s  $f18, $f10, $f4
/* 478C */ beqz   $t0, .L47C4
/* 4790 */ swc1   $f18, 0x98($sp)
/* 4794 */ lwc1   $f6, 0x9C($sp)
/* 4798 */ lwc1   $f8, 0xC($t0)
/* 479C */ lwc1   $f10, 0xA0($sp)
/* 47A0 */ add.s  $f16, $f6, $f8
/* 47A4 */ lwc1   $f6, 0xA4($sp)
/* 47A8 */ swc1   $f16, 0x9C($sp)
/* 47AC */ lwc1   $f4, 0x10($t0)
/* 47B0 */ add.s  $f18, $f10, $f4
/* 47B4 */ swc1   $f18, 0xA0($sp)
/* 47B8 */ lwc1   $f8, 0x14($t0)
/* 47BC */ add.s  $f16, $f6, $f8
/* 47C0 */ swc1   $f16, 0xA4($sp)
.L47C4:
/* 47C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 47C8 */ addiu  $a0, $zero, 0xA
/* 47CC */ addiu  $a1, $zero, 0x14
/* 47D0 */ jalr   $t9
/* 47D4 */ nop
/* 47D8 */ lw     $gp, 0x20($sp)
/* 47DC */ mtc1   $v0, $f10
/* 47E0 */ addiu  $t9, $zero, 0xFF
/* 47E4 */ lw     $at, GOT_ro($gp)
/* 47E8 */ cvt.s.w $f4, $f10
/* 47EC */ sw     $t9, 0x74($sp)
/* 47F0 */ lwc1   $f18, %lo(ro_550)($at)
/* 47F4 */ ori    $t6, $zero, 0xFFFF
/* 47F8 */ addiu  $t7, $sp, 0x6C
/* 47FC */ or     $a0, $zero, $zero
/* 4800 */ mul.s  $f6, $f4, $f18
/* 4804 */ addiu  $a1, $zero, 0x2710
/* 4808 */ swc1   $f6, 0xA8($sp)
/* 480C */ sh     $t6, 0x58($t7)
/* 4810 */ lw     $t9, GOT_func_800155C4($gp)
/* 4814 */ jalr   $t9
/* 4818 */ nop
/* 481C */ lw     $gp, 0x20($sp)
/* 4820 */ ori    $at, $zero, 0xB1DF
/* 4824 */ addu   $t4, $v0, $at
/* 4828 */ addiu  $t3, $sp, 0x6C
/* 482C */ sh     $t4, 0x5A($t3)
/* 4830 */ lw     $t9, GOT_func_800155C4($gp)
/* 4834 */ or     $a0, $zero, $zero
/* 4838 */ addiu  $a1, $zero, 0x2710
/* 483C */ jalr   $t9
/* 4840 */ nop
/* 4844 */ lw     $gp, 0x20($sp)
/* 4848 */ addiu  $t1, $v0, 0x63BF
/* 484C */ addiu  $t5, $sp, 0x6C
/* 4850 */ sh     $t1, 0x5C($t5)
/* 4854 */ ori    $t8, $zero, 0xC350
/* 4858 */ addiu  $t2, $sp, 0x6C
/* 485C */ sw     $t8, 0x4C($t2)
/* 4860 */ lw     $t9, GOT_func_800155C4($gp)
/* 4864 */ or     $a0, $zero, $zero
/* 4868 */ addiu  $a1, $zero, 0x7530
/* 486C */ jalr   $t9
/* 4870 */ nop
/* 4874 */ lw     $gp, 0x20($sp)
/* 4878 */ addiu  $t0, $sp, 0x6C
/* 487C */ sw     $v0, 0x50($t0)
/* 4880 */ lw     $t9, GOT_func_800155C4($gp)
/* 4884 */ or     $a0, $zero, $zero
/* 4888 */ addiu  $a1, $zero, 0x7530
/* 488C */ jalr   $t9
/* 4890 */ nop
/* 4894 */ lw     $gp, 0x20($sp)
/* 4898 */ addiu  $t9, $sp, 0x6C
/* 489C */ lui    $t6, 0x20
/* 48A0 */ sw     $v0, 0x54($t9)
/* 48A4 */ ori    $t6, $t6, 0x20
/* 48A8 */ addiu  $t7, $zero, 0x60
/* 48AC */ sw     $t6, 0xB4($sp)
/* 48B0 */ b      .LB820
/* 48B4 */ sh     $t7, 0xAE($sp)
.L48B8:
/* 48B8 */ lw     $t4, 0xD8($sp)
/* 48BC */ bnel   $t4, $zero, .L4928
/* 48C0 */ lw     $t1, 0xD8($sp)
/* 48C4 */ mtc1   $zero, $f8
/* 48C8 */ lw     $at, GOT_bss($gp)
/* 48CC */ mtc1   $zero, $f16
/* 48D0 */ mtc1   $zero, $f10
/* 48D4 */ swc1   $f8, %lo(bss_C)($at)
/* 48D8 */ lw     $at, GOT_bss($gp)
/* 48DC */ lw     $t3, GOT_bss($gp)
/* 48E0 */ swc1   $f16, %lo(bss_10)($at)
/* 48E4 */ lw     $at, GOT_bss($gp)
/* 48E8 */ addiu  $t3, $t3, %lo(bss_0)
/* 48EC */ sw     $t3, 0xD8($sp)
/* 48F0 */ swc1   $f10, %lo(bss_14)($at)
/* 48F4 */ lui    $at, 0x3F80
/* 48F8 */ mtc1   $at, $f4
/* 48FC */ lw     $at, GOT_bss($gp)
/* 4900 */ swc1   $f4, %lo(bss_8)($at)
/* 4904 */ lw     $at, GOT_bss($gp)
/* 4908 */ sh     $zero, %lo(bss_0)($at)
/* 490C */ lw     $at, GOT_bss($gp)
/* 4910 */ sh     $zero, %lo(bss_2)($at)
/* 4914 */ lw     $at, GOT_bss($gp)
/* 4918 */ sh     $zero, %lo(bss_4)($at)
/* 491C */ lw     $at, GOT_bss($gp)
/* 4920 */ sh     $zero, %lo(bss_6)($at)
/* 4924 */ lw     $t1, 0xD8($sp)
.L4928:
/* 4928 */ beqz   $t1, .L4960
/* 492C */ nop
/* 4930 */ lwc1   $f18, 0x9C($sp)
/* 4934 */ lwc1   $f6, 0xC($t1)
/* 4938 */ lwc1   $f16, 0xA0($sp)
/* 493C */ add.s  $f8, $f18, $f6
/* 4940 */ lwc1   $f18, 0xA4($sp)
/* 4944 */ swc1   $f8, 0x9C($sp)
/* 4948 */ lwc1   $f10, 0x10($t1)
/* 494C */ add.s  $f4, $f16, $f10
/* 4950 */ swc1   $f4, 0xA0($sp)
/* 4954 */ lwc1   $f6, 0x14($t1)
/* 4958 */ add.s  $f8, $f18, $f6
/* 495C */ swc1   $f8, 0xA4($sp)
.L4960:
/* 4960 */ lw     $t9, GOT_func_800155C4($gp)
/* 4964 */ addiu  $a0, $zero, -0xA
/* 4968 */ addiu  $a1, $zero, 0xA
/* 496C */ jalr   $t9
/* 4970 */ nop
/* 4974 */ lw     $gp, 0x20($sp)
/* 4978 */ mtc1   $v0, $f16
/* 497C */ addiu  $a0, $zero, -0xA
/* 4980 */ lw     $at, GOT_ro($gp)
/* 4984 */ cvt.s.w $f10, $f16
/* 4988 */ lw     $t9, GOT_func_800155C4($gp)
/* 498C */ lwc1   $f4, %lo(ro_554)($at)
/* 4990 */ addiu  $a1, $zero, 0xA
/* 4994 */ mul.s  $f18, $f10, $f4
/* 4998 */ jalr   $t9
/* 499C */ swc1   $f18, 0x90($sp)
/* 49A0 */ lw     $gp, 0x20($sp)
/* 49A4 */ mtc1   $v0, $f6
/* 49A8 */ addiu  $a0, $zero, -0xA
/* 49AC */ lw     $at, GOT_ro($gp)
/* 49B0 */ cvt.s.w $f8, $f6
/* 49B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 49B8 */ lwc1   $f16, %lo(ro_558)($at)
/* 49BC */ addiu  $a1, $zero, 0xA
/* 49C0 */ mul.s  $f10, $f8, $f16
/* 49C4 */ jalr   $t9
/* 49C8 */ swc1   $f10, 0x98($sp)
/* 49CC */ lw     $gp, 0x20($sp)
/* 49D0 */ mtc1   $v0, $f4
/* 49D4 */ addiu  $t5, $zero, 0x14
/* 49D8 */ lw     $at, GOT_ro($gp)
/* 49DC */ cvt.s.w $f18, $f4
/* 49E0 */ lui    $t8, 0x48
/* 49E4 */ lwc1   $f6, %lo(ro_55C)($at)
/* 49E8 */ lw     $at, GOT_ro($gp)
/* 49EC */ addiu  $t2, $zero, 0x167
/* 49F0 */ addiu  $t0, $zero, 0xFF
/* 49F4 */ mul.s  $f8, $f18, $f6
/* 49F8 */ lwc1   $f16, %lo(ro_560)($at)
/* 49FC */ sw     $t5, 0x74($sp)
/* 4A00 */ sw     $t8, 0xB0($sp)
/* 4A04 */ sh     $t2, 0xAE($sp)
/* 4A08 */ sb     $t0, 0xCC($sp)
/* 4A0C */ swc1   $f16, 0xA8($sp)
/* 4A10 */ b      .LB820
/* 4A14 */ swc1   $f8, 0x94($sp)
.L4A18:
/* 4A18 */ lw     $t9, 0xD8($sp)
/* 4A1C */ bnez   $t9, .L4A84
/* 4A20 */ nop
/* 4A24 */ mtc1   $zero, $f10
/* 4A28 */ lw     $at, GOT_bss($gp)
/* 4A2C */ mtc1   $zero, $f4
/* 4A30 */ mtc1   $zero, $f18
/* 4A34 */ swc1   $f10, %lo(bss_C)($at)
/* 4A38 */ lw     $at, GOT_bss($gp)
/* 4A3C */ lw     $t6, GOT_bss($gp)
/* 4A40 */ swc1   $f4, %lo(bss_10)($at)
/* 4A44 */ lw     $at, GOT_bss($gp)
/* 4A48 */ addiu  $t6, $t6, %lo(bss_0)
/* 4A4C */ sw     $t6, 0xD8($sp)
/* 4A50 */ swc1   $f18, %lo(bss_14)($at)
/* 4A54 */ lui    $at, 0x3F80
/* 4A58 */ mtc1   $at, $f6
/* 4A5C */ lw     $at, GOT_bss($gp)
/* 4A60 */ swc1   $f6, %lo(bss_8)($at)
/* 4A64 */ lw     $at, GOT_bss($gp)
/* 4A68 */ sh     $zero, %lo(bss_0)($at)
/* 4A6C */ lw     $at, GOT_bss($gp)
/* 4A70 */ sh     $zero, %lo(bss_2)($at)
/* 4A74 */ lw     $at, GOT_bss($gp)
/* 4A78 */ sh     $zero, %lo(bss_4)($at)
/* 4A7C */ lw     $at, GOT_bss($gp)
/* 4A80 */ sh     $zero, %lo(bss_6)($at)
.L4A84:
/* 4A84 */ lw     $t9, GOT_func_800155C4($gp)
/* 4A88 */ addiu  $a0, $zero, -0xA
/* 4A8C */ addiu  $a1, $zero, -0xA
/* 4A90 */ jalr   $t9
/* 4A94 */ nop
/* 4A98 */ lw     $gp, 0x20($sp)
/* 4A9C */ mtc1   $v0, $f8
/* 4AA0 */ addiu  $a0, $zero, -0x14
/* 4AA4 */ lw     $at, GOT_ro($gp)
/* 4AA8 */ cvt.s.w $f16, $f8
/* 4AAC */ lw     $t9, GOT_func_800155C4($gp)
/* 4AB0 */ lwc1   $f10, %lo(ro_564)($at)
/* 4AB4 */ addiu  $a1, $zero, -0xA
/* 4AB8 */ mul.s  $f4, $f16, $f10
/* 4ABC */ jalr   $t9
/* 4AC0 */ swc1   $f4, 0x9C($sp)
/* 4AC4 */ lw     $gp, 0x20($sp)
/* 4AC8 */ mtc1   $v0, $f18
/* 4ACC */ addiu  $a0, $zero, -0xA
/* 4AD0 */ lw     $at, GOT_ro($gp)
/* 4AD4 */ cvt.s.w $f6, $f18
/* 4AD8 */ lw     $t9, GOT_func_800155C4($gp)
/* 4ADC */ lwc1   $f8, %lo(ro_568)($at)
/* 4AE0 */ addiu  $a1, $zero, 0xA
/* 4AE4 */ mul.s  $f16, $f6, $f8
/* 4AE8 */ jalr   $t9
/* 4AEC */ swc1   $f16, 0xA0($sp)
/* 4AF0 */ lw     $gp, 0x20($sp)
/* 4AF4 */ mtc1   $v0, $f10
/* 4AF8 */ addiu  $a0, $zero, -0xA
/* 4AFC */ lw     $at, GOT_ro($gp)
/* 4B00 */ cvt.s.w $f4, $f10
/* 4B04 */ lw     $t9, GOT_func_800155C4($gp)
/* 4B08 */ lwc1   $f18, %lo(ro_56C)($at)
/* 4B0C */ addiu  $a1, $zero, 0xA
/* 4B10 */ mul.s  $f6, $f4, $f18
/* 4B14 */ jalr   $t9
/* 4B18 */ swc1   $f6, 0xA4($sp)
/* 4B1C */ lw     $gp, 0x20($sp)
/* 4B20 */ mtc1   $v0, $f8
/* 4B24 */ addiu  $a0, $zero, -0xA
/* 4B28 */ lw     $at, GOT_ro($gp)
/* 4B2C */ cvt.s.w $f16, $f8
/* 4B30 */ lw     $t9, GOT_func_800155C4($gp)
/* 4B34 */ lwc1   $f10, %lo(ro_570)($at)
/* 4B38 */ addiu  $a1, $zero, 0xA
/* 4B3C */ mul.s  $f4, $f16, $f10
/* 4B40 */ jalr   $t9
/* 4B44 */ swc1   $f4, 0x90($sp)
/* 4B48 */ lw     $gp, 0x20($sp)
/* 4B4C */ mtc1   $v0, $f18
/* 4B50 */ lw     $t4, 0xD8($sp)
/* 4B54 */ lw     $at, GOT_ro($gp)
/* 4B58 */ cvt.s.w $f6, $f18
/* 4B5C */ addiu  $t7, $zero, 0xFF
/* 4B60 */ lwc1   $f8, %lo(ro_574)($at)
/* 4B64 */ sb     $t7, 0xCC($sp)
/* 4B68 */ mul.s  $f16, $f6, $f8
/* 4B6C */ beqz   $t4, .L4BA4
/* 4B70 */ swc1   $f16, 0x98($sp)
/* 4B74 */ lwc1   $f10, 0x9C($sp)
/* 4B78 */ lwc1   $f4, 0xC($t4)
/* 4B7C */ lwc1   $f6, 0xA0($sp)
/* 4B80 */ add.s  $f18, $f10, $f4
/* 4B84 */ lwc1   $f10, 0xA4($sp)
/* 4B88 */ swc1   $f18, 0x9C($sp)
/* 4B8C */ lwc1   $f8, 0x10($t4)
/* 4B90 */ add.s  $f16, $f6, $f8
/* 4B94 */ swc1   $f16, 0xA0($sp)
/* 4B98 */ lwc1   $f4, 0x14($t4)
/* 4B9C */ add.s  $f18, $f10, $f4
/* 4BA0 */ swc1   $f18, 0xA4($sp)
.L4BA4:
/* 4BA4 */ lw     $t9, GOT_func_800155C4($gp)
/* 4BA8 */ addiu  $a0, $zero, 0xA
/* 4BAC */ addiu  $a1, $zero, 0x14
/* 4BB0 */ jalr   $t9
/* 4BB4 */ nop
/* 4BB8 */ lw     $gp, 0x20($sp)
/* 4BBC */ mtc1   $v0, $f6
/* 4BC0 */ lui    $t1, 0x10
/* 4BC4 */ lw     $at, GOT_ro($gp)
/* 4BC8 */ cvt.s.w $f8, $f6
/* 4BCC */ addiu  $t3, $zero, 0x55
/* 4BD0 */ lwc1   $f16, %lo(ro_578)($at)
/* 4BD4 */ ori    $t1, $t1, 0x200
/* 4BD8 */ addiu  $t5, $zero, 0x60
/* 4BDC */ sw     $t3, 0x74($sp)
/* 4BE0 */ mul.s  $f10, $f8, $f16
/* 4BE4 */ sw     $t1, 0xB0($sp)
/* 4BE8 */ sh     $t5, 0xAE($sp)
/* 4BEC */ addiu  $t8, $zero, 0x7FFF
/* 4BF0 */ addiu  $t2, $sp, 0x6C
/* 4BF4 */ addiu  $t0, $zero, 0x7FFF
/* 4BF8 */ addiu  $t9, $sp, 0x6C
/* 4BFC */ swc1   $f10, 0xA8($sp)
/* 4C00 */ sh     $t8, 0x58($t2)
/* 4C04 */ sh     $t0, 0x5A($t9)
/* 4C08 */ addiu  $t6, $zero, 0x7FFF
/* 4C0C */ addiu  $t7, $sp, 0x6C
/* 4C10 */ sh     $t6, 0x5C($t7)
/* 4C14 */ lw     $t9, GOT_func_800155C4($gp)
/* 4C18 */ or     $a0, $zero, $zero
/* 4C1C */ addiu  $a1, $zero, 0xA
/* 4C20 */ jalr   $t9
/* 4C24 */ nop
/* 4C28 */ sll    $t4, $v0, 2
/* 4C2C */ subu   $t4, $t4, $v0
/* 4C30 */ sll    $t4, $t4, 2
/* 4C34 */ subu   $t4, $t4, $v0
/* 4C38 */ sll    $t4, $t4, 2
/* 4C3C */ subu   $t4, $t4, $v0
/* 4C40 */ sll    $t4, $t4, 2
/* 4C44 */ addu   $t4, $t4, $v0
/* 4C48 */ sll    $t4, $t4, 4
/* 4C4C */ subu   $t4, $t4, $v0
/* 4C50 */ lw     $gp, 0x20($sp)
/* 4C54 */ addiu  $t3, $sp, 0x6C
/* 4C58 */ sw     $t4, 0x4C($t3)
/* 4C5C */ addiu  $t1, $sp, 0x6C
/* 4C60 */ lw     $t5, 0x4C($t1)
/* 4C64 */ addiu  $t8, $sp, 0x6C
/* 4C68 */ addiu  $t0, $zero, 0xA0
/* 4C6C */ sw     $t5, 0x50($t1)
/* 4C70 */ lw     $t2, 0x4C($t8)
/* 4C74 */ sw     $t2, 0x54($t8)
/* 4C78 */ b      .LB820
/* 4C7C */ sw     $t0, 0xB4($sp)
.L4C80:
/* 4C80 */ lw     $t9, 0xD8($sp)
/* 4C84 */ beqz   $t9, .L4CBC
/* 4C88 */ nop
/* 4C8C */ lwc1   $f4, 0x9C($sp)
/* 4C90 */ lwc1   $f18, 0xC($t9)
/* 4C94 */ lwc1   $f8, 0xA0($sp)
/* 4C98 */ add.s  $f6, $f4, $f18
/* 4C9C */ lwc1   $f4, 0xA4($sp)
/* 4CA0 */ swc1   $f6, 0x9C($sp)
/* 4CA4 */ lwc1   $f16, 0x10($t9)
/* 4CA8 */ add.s  $f10, $f8, $f16
/* 4CAC */ swc1   $f10, 0xA0($sp)
/* 4CB0 */ lwc1   $f18, 0x14($t9)
/* 4CB4 */ add.s  $f6, $f4, $f18
/* 4CB8 */ swc1   $f6, 0xA4($sp)
.L4CBC:
/* 4CBC */ lw     $at, GOT_ro($gp)
/* 4CC0 */ lui    $t7, 0x8
/* 4CC4 */ addiu  $t6, $zero, 0x14
/* 4CC8 */ lwc1   $f8, %lo(ro_57C)($at)
/* 4CCC */ ori    $t7, $t7, 0x200
/* 4CD0 */ addiu  $t4, $zero, 0x167
/* 4CD4 */ addiu  $t3, $zero, 0xFF
/* 4CD8 */ sw     $t6, 0x74($sp)
/* 4CDC */ sw     $t7, 0xB0($sp)
/* 4CE0 */ sh     $t4, 0xAE($sp)
/* 4CE4 */ sb     $t3, 0xCC($sp)
/* 4CE8 */ b      .LB820
/* 4CEC */ swc1   $f8, 0xA8($sp)
.L4CF0:
/* 4CF0 */ lw     $t9, GOT_func_800155C4($gp)
/* 4CF4 */ addiu  $a0, $zero, -0x1E
/* 4CF8 */ addiu  $a1, $zero, 0x1E
/* 4CFC */ jalr   $t9
/* 4D00 */ nop
/* 4D04 */ lw     $gp, 0x20($sp)
/* 4D08 */ mtc1   $v0, $f16
/* 4D0C */ addiu  $a0, $zero, -0x1E
/* 4D10 */ lw     $at, GOT_ro($gp)
/* 4D14 */ cvt.s.w $f10, $f16
/* 4D18 */ lw     $t9, GOT_func_800155C4($gp)
/* 4D1C */ lwc1   $f4, %lo(ro_580)($at)
/* 4D20 */ addiu  $a1, $zero, 0x1E
/* 4D24 */ mul.s  $f18, $f10, $f4
/* 4D28 */ jalr   $t9
/* 4D2C */ swc1   $f18, 0x9C($sp)
/* 4D30 */ lw     $gp, 0x20($sp)
/* 4D34 */ mtc1   $v0, $f6
/* 4D38 */ addiu  $a0, $zero, 0x19
/* 4D3C */ lw     $at, GOT_ro($gp)
/* 4D40 */ cvt.s.w $f8, $f6
/* 4D44 */ lw     $t9, GOT_func_800155C4($gp)
/* 4D48 */ lwc1   $f16, %lo(ro_584)($at)
/* 4D4C */ addiu  $a1, $zero, 0x23
/* 4D50 */ mul.s  $f10, $f8, $f16
/* 4D54 */ jalr   $t9
/* 4D58 */ swc1   $f10, 0xA4($sp)
/* 4D5C */ lw     $gp, 0x20($sp)
/* 4D60 */ mtc1   $v0, $f4
/* 4D64 */ addiu  $a0, $zero, 0x64
/* 4D68 */ lw     $at, GOT_ro($gp)
/* 4D6C */ cvt.s.w $f18, $f4
/* 4D70 */ lw     $t9, GOT_func_800155C4($gp)
/* 4D74 */ lwc1   $f6, %lo(ro_588)($at)
/* 4D78 */ addiu  $a1, $zero, 0x96
/* 4D7C */ mul.s  $f8, $f18, $f6
/* 4D80 */ jalr   $t9
/* 4D84 */ swc1   $f8, 0x94($sp)
/* 4D88 */ lw     $gp, 0x20($sp)
/* 4D8C */ mtc1   $v0, $f16
/* 4D90 */ addiu  $t5, $zero, 0x55
/* 4D94 */ lw     $at, GOT_ro($gp)
/* 4D98 */ cvt.s.w $f10, $f16
/* 4D9C */ lw     $t9, GOT_func_800155C4($gp)
/* 4DA0 */ lwc1   $f4, %lo(ro_58C)($at)
/* 4DA4 */ sb     $t5, 0xCC($sp)
/* 4DA8 */ addiu  $a0, $zero, 0x28
/* 4DAC */ addiu  $a1, $zero, 0x50
/* 4DB0 */ mul.s  $f18, $f10, $f4
/* 4DB4 */ jalr   $t9
/* 4DB8 */ swc1   $f18, 0xA8($sp)
/* 4DBC */ lui    $t1, 0x8010
/* 4DC0 */ ori    $t1, $t1, 0x100
/* 4DC4 */ addiu  $t2, $zero, 0x62
/* 4DC8 */ lw     $gp, 0x20($sp)
/* 4DCC */ sw     $v0, 0x74($sp)
/* 4DD0 */ sw     $t1, 0xB0($sp)
/* 4DD4 */ b      .LB820
/* 4DD8 */ sh     $t2, 0xAE($sp)
.L4DDC:
/* 4DDC */ lui    $at, 0x4040
/* 4DE0 */ mtc1   $at, $f6
/* 4DE4 */ lw     $at, GOT_ro($gp)
/* 4DE8 */ lui    $t6, 0x8814
/* 4DEC */ addiu  $t8, $zero, 0x1E
/* 4DF0 */ lwc1   $f8, %lo(ro_590)($at)
/* 4DF4 */ addiu  $t0, $zero, 0xFF
/* 4DF8 */ addiu  $t9, $zero, 0x10
/* 4DFC */ ori    $t6, $t6, 0x210
/* 4E00 */ addiu  $t7, $zero, 0x159
/* 4E04 */ sw     $t8, 0x74($sp)
/* 4E08 */ sb     $t0, 0xCC($sp)
/* 4E0C */ sb     $t9, 0xCD($sp)
/* 4E10 */ sw     $t6, 0xB0($sp)
/* 4E14 */ sh     $t7, 0xAE($sp)
/* 4E18 */ swc1   $f6, 0xA0($sp)
/* 4E1C */ b      .LB820
/* 4E20 */ swc1   $f8, 0xA8($sp)
.L4E24:
/* 4E24 */ lw     $t4, 0xD8($sp)
/* 4E28 */ bnel   $t4, $zero, .L4E94
/* 4E2C */ lw     $t5, 0xD8($sp)
/* 4E30 */ mtc1   $zero, $f16
/* 4E34 */ lw     $at, GOT_bss($gp)
/* 4E38 */ mtc1   $zero, $f10
/* 4E3C */ mtc1   $zero, $f4
/* 4E40 */ swc1   $f16, %lo(bss_C)($at)
/* 4E44 */ lw     $at, GOT_bss($gp)
/* 4E48 */ lw     $t3, GOT_bss($gp)
/* 4E4C */ swc1   $f10, %lo(bss_10)($at)
/* 4E50 */ lw     $at, GOT_bss($gp)
/* 4E54 */ addiu  $t3, $t3, %lo(bss_0)
/* 4E58 */ sw     $t3, 0xD8($sp)
/* 4E5C */ swc1   $f4, %lo(bss_14)($at)
/* 4E60 */ lui    $at, 0x3F80
/* 4E64 */ mtc1   $at, $f18
/* 4E68 */ lw     $at, GOT_bss($gp)
/* 4E6C */ swc1   $f18, %lo(bss_8)($at)
/* 4E70 */ lw     $at, GOT_bss($gp)
/* 4E74 */ sh     $zero, %lo(bss_0)($at)
/* 4E78 */ lw     $at, GOT_bss($gp)
/* 4E7C */ sh     $zero, %lo(bss_2)($at)
/* 4E80 */ lw     $at, GOT_bss($gp)
/* 4E84 */ sh     $zero, %lo(bss_4)($at)
/* 4E88 */ lw     $at, GOT_bss($gp)
/* 4E8C */ sh     $zero, %lo(bss_6)($at)
/* 4E90 */ lw     $t5, 0xD8($sp)
.L4E94:
/* 4E94 */ bnel   $t5, $zero, .L4EA8
/* 4E98 */ lw     $t1, 0xD8($sp)
/* 4E9C */ b      .LB904
/* 4EA0 */ addiu  $v0, $zero, -0x1
/* 4EA4 */ lw     $t1, 0xD8($sp)
.L4EA8:
/* 4EA8 */ lw     $at, GOT_ro($gp)
/* 4EAC */ lui    $t9, 0x8044
/* 4EB0 */ lwc1   $f6, 0xC($t1)
/* 4EB4 */ lwc1   $f10, %lo(ro_594)($at)
/* 4EB8 */ addiu  $t2, $zero, 0xA
/* 4EBC */ swc1   $f6, 0x9C($sp)
/* 4EC0 */ lwc1   $f8, 0x10($t1)
/* 4EC4 */ addiu  $t8, $zero, 0xFF
/* 4EC8 */ addiu  $t0, $zero, 0x10
/* 4ECC */ swc1   $f8, 0xA0($sp)
/* 4ED0 */ lwc1   $f16, 0x14($t1)
/* 4ED4 */ ori    $t9, $t9, 0x202
/* 4ED8 */ addiu  $t6, $zero, 0x156
/* 4EDC */ sw     $t2, 0x74($sp)
/* 4EE0 */ sb     $t8, 0xCC($sp)
/* 4EE4 */ sb     $t0, 0xCD($sp)
/* 4EE8 */ sw     $t9, 0xB0($sp)
/* 4EEC */ sh     $t6, 0xAE($sp)
/* 4EF0 */ swc1   $f10, 0xA8($sp)
/* 4EF4 */ b      .LB820
/* 4EF8 */ swc1   $f16, 0xA4($sp)
.L4EFC:
/* 4EFC */ lw     $t7, 0xD8($sp)
/* 4F00 */ bnez   $t7, .L4F68
/* 4F04 */ nop
/* 4F08 */ mtc1   $zero, $f4
/* 4F0C */ lw     $at, GOT_bss($gp)
/* 4F10 */ mtc1   $zero, $f18
/* 4F14 */ mtc1   $zero, $f6
/* 4F18 */ swc1   $f4, %lo(bss_C)($at)
/* 4F1C */ lw     $at, GOT_bss($gp)
/* 4F20 */ lw     $t4, GOT_bss($gp)
/* 4F24 */ swc1   $f18, %lo(bss_10)($at)
/* 4F28 */ lw     $at, GOT_bss($gp)
/* 4F2C */ addiu  $t4, $t4, %lo(bss_0)
/* 4F30 */ sw     $t4, 0xD8($sp)
/* 4F34 */ swc1   $f6, %lo(bss_14)($at)
/* 4F38 */ lui    $at, 0x3F80
/* 4F3C */ mtc1   $at, $f8
/* 4F40 */ lw     $at, GOT_bss($gp)
/* 4F44 */ swc1   $f8, %lo(bss_8)($at)
/* 4F48 */ lw     $at, GOT_bss($gp)
/* 4F4C */ sh     $zero, %lo(bss_0)($at)
/* 4F50 */ lw     $at, GOT_bss($gp)
/* 4F54 */ sh     $zero, %lo(bss_2)($at)
/* 4F58 */ lw     $at, GOT_bss($gp)
/* 4F5C */ sh     $zero, %lo(bss_4)($at)
/* 4F60 */ lw     $at, GOT_bss($gp)
/* 4F64 */ sh     $zero, %lo(bss_6)($at)
.L4F68:
/* 4F68 */ lw     $t9, GOT_func_800155C4($gp)
/* 4F6C */ addiu  $a0, $zero, 0xA
/* 4F70 */ addiu  $a1, $zero, 0x3C
/* 4F74 */ jalr   $t9
/* 4F78 */ nop
/* 4F7C */ lw     $gp, 0x20($sp)
/* 4F80 */ sw     $v0, 0x74($sp)
/* 4F84 */ addiu  $a0, $zero, -0x14
/* 4F88 */ lw     $t9, GOT_func_800155C4($gp)
/* 4F8C */ addiu  $a1, $zero, 0x14
/* 4F90 */ jalr   $t9
/* 4F94 */ nop
/* 4F98 */ lw     $gp, 0x20($sp)
/* 4F9C */ mtc1   $v0, $f16
/* 4FA0 */ lw     $t3, 0x74($sp)
/* 4FA4 */ lw     $at, GOT_ro($gp)
/* 4FA8 */ cvt.s.w $f10, $f16
/* 4FAC */ mtc1   $t3, $f6
/* 4FB0 */ lwc1   $f4, %lo(ro_598)($at)
/* 4FB4 */ lw     $at, GOT_ro($gp)
/* 4FB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 4FBC */ cvt.s.w $f8, $f6
/* 4FC0 */ mul.s  $f18, $f10, $f4
/* 4FC4 */ lwc1   $f16, %lo(ro_59C)($at)
/* 4FC8 */ addiu  $a0, $zero, -0x14
/* 4FCC */ addiu  $a1, $zero, 0x14
/* 4FD0 */ mul.s  $f10, $f8, $f16
/* 4FD4 */ swc1   $f18, 0x90($sp)
/* 4FD8 */ jalr   $t9
/* 4FDC */ swc1   $f10, 0x94($sp)
/* 4FE0 */ lw     $gp, 0x20($sp)
/* 4FE4 */ mtc1   $v0, $f4
/* 4FE8 */ lw     $t5, 0xD8($sp)
/* 4FEC */ lw     $at, GOT_ro($gp)
/* 4FF0 */ cvt.s.w $f18, $f4
/* 4FF4 */ lwc1   $f6, %lo(ro_5A0)($at)
/* 4FF8 */ lw     $at, GOT_ro($gp)
/* 4FFC */ mul.s  $f8, $f18, $f6
/* 5000 */ lwc1   $f16, %lo(ro_5A4)($at)
/* 5004 */ swc1   $f16, 0xA8($sp)
/* 5008 */ beqz   $t5, .L5024
/* 500C */ swc1   $f8, 0x98($sp)
/* 5010 */ lw     $at, GOT_ro($gp)
/* 5014 */ lwc1   $f10, 0x8($t5)
/* 5018 */ lwc1   $f4, %lo(ro_5A8)($at)
/* 501C */ mul.s  $f18, $f10, $f4
/* 5020 */ swc1   $f18, 0xA8($sp)
.L5024:
/* 5024 */ lui    $t2, 0x60
/* 5028 */ lui    $t1, 0x300
/* 502C */ ori    $t2, $t2, 0x20
/* 5030 */ sw     $t1, 0xB0($sp)
/* 5034 */ sw     $t2, 0xB4($sp)
/* 5038 */ addiu  $t8, $zero, 0x33
/* 503C */ addiu  $t0, $zero, 0xFF
/* 5040 */ sh     $t8, 0xAE($sp)
/* 5044 */ sb     $t0, 0xCC($sp)
/* 5048 */ ori    $t9, $zero, 0xFFFF
/* 504C */ addiu  $t6, $sp, 0x6C
/* 5050 */ sh     $t9, 0x58($t6)
/* 5054 */ ori    $t7, $zero, 0xFFFF
/* 5058 */ addiu  $t4, $sp, 0x6C
/* 505C */ sh     $t7, 0x5A($t4)
/* 5060 */ ori    $t3, $zero, 0xFFFF
/* 5064 */ addiu  $t5, $sp, 0x6C
/* 5068 */ sh     $t3, 0x5C($t5)
/* 506C */ addiu  $t2, $sp, 0x6C
/* 5070 */ ori    $t1, $zero, 0xFFFF
/* 5074 */ sw     $t1, 0x4C($t2)
/* 5078 */ lw     $t9, GOT_func_800155C4($gp)
/* 507C */ or     $a0, $zero, $zero
/* 5080 */ ori    $a1, $zero, 0x8000
/* 5084 */ jalr   $t9
/* 5088 */ nop
/* 508C */ lw     $gp, 0x20($sp)
/* 5090 */ addiu  $t8, $sp, 0x6C
/* 5094 */ sw     $v0, 0x54($t8)
/* 5098 */ addiu  $t0, $sp, 0x6C
/* 509C */ b      .LB820
/* 50A0 */ sw     $v0, 0x50($t0)
.L50A4:
/* 50A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 50A8 */ addiu  $a0, $zero, -0x1E
/* 50AC */ addiu  $a1, $zero, 0x1E
/* 50B0 */ jalr   $t9
/* 50B4 */ nop
/* 50B8 */ lw     $gp, 0x20($sp)
/* 50BC */ mtc1   $v0, $f6
/* 50C0 */ addiu  $a0, $zero, -0x1E
/* 50C4 */ lw     $at, GOT_ro($gp)
/* 50C8 */ cvt.s.w $f8, $f6
/* 50CC */ lw     $t9, GOT_func_800155C4($gp)
/* 50D0 */ lwc1   $f16, %lo(ro_5AC)($at)
/* 50D4 */ lui    $at, 0x40E0
/* 50D8 */ mtc1   $at, $f4
/* 50DC */ addiu  $a1, $zero, 0x1E
/* 50E0 */ mul.s  $f10, $f8, $f16
/* 50E4 */ swc1   $f4, 0xA0($sp)
/* 50E8 */ jalr   $t9
/* 50EC */ swc1   $f10, 0x9C($sp)
/* 50F0 */ lw     $gp, 0x20($sp)
/* 50F4 */ mtc1   $v0, $f18
/* 50F8 */ addiu  $a0, $zero, 0x19
/* 50FC */ lw     $at, GOT_ro($gp)
/* 5100 */ cvt.s.w $f6, $f18
/* 5104 */ lw     $t9, GOT_func_800155C4($gp)
/* 5108 */ lwc1   $f8, %lo(ro_5B0)($at)
/* 510C */ addiu  $a1, $zero, 0x23
/* 5110 */ mul.s  $f16, $f6, $f8
/* 5114 */ jalr   $t9
/* 5118 */ swc1   $f16, 0xA4($sp)
/* 511C */ lw     $gp, 0x20($sp)
/* 5120 */ mtc1   $v0, $f10
/* 5124 */ addiu  $a0, $zero, 0x64
/* 5128 */ lw     $at, GOT_ro($gp)
/* 512C */ cvt.s.w $f4, $f10
/* 5130 */ lw     $t9, GOT_func_800155C4($gp)
/* 5134 */ lwc1   $f18, %lo(ro_5B4)($at)
/* 5138 */ addiu  $a1, $zero, 0x96
/* 513C */ mul.s  $f6, $f4, $f18
/* 5140 */ jalr   $t9
/* 5144 */ swc1   $f6, 0x94($sp)
/* 5148 */ lw     $gp, 0x20($sp)
/* 514C */ mtc1   $v0, $f8
/* 5150 */ addiu  $a0, $zero, 0x5A
/* 5154 */ lw     $at, GOT_ro($gp)
/* 5158 */ cvt.s.w $f16, $f8
/* 515C */ lw     $t9, GOT_func_800155C4($gp)
/* 5160 */ lwc1   $f10, %lo(ro_5B8)($at)
/* 5164 */ addiu  $a1, $zero, 0x78
/* 5168 */ mul.s  $f4, $f16, $f10
/* 516C */ jalr   $t9
/* 5170 */ swc1   $f4, 0xA8($sp)
/* 5174 */ lui    $t9, 0x8010
/* 5178 */ lw     $gp, 0x20($sp)
/* 517C */ ori    $t9, $t9, 0x100
/* 5180 */ addiu  $t6, $zero, 0x60
/* 5184 */ sw     $v0, 0x74($sp)
/* 5188 */ sw     $t9, 0xB0($sp)
/* 518C */ sh     $t6, 0xAE($sp)
/* 5190 */ addiu  $t7, $zero, 0x7FFF
/* 5194 */ addiu  $t4, $sp, 0x6C
/* 5198 */ sh     $t7, 0x58($t4)
/* 519C */ addiu  $t3, $zero, 0x7FFF
/* 51A0 */ addiu  $t5, $sp, 0x6C
/* 51A4 */ sh     $t3, 0x5A($t5)
/* 51A8 */ addiu  $t1, $zero, 0x7FFF
/* 51AC */ addiu  $t2, $sp, 0x6C
/* 51B0 */ sh     $t1, 0x5C($t2)
/* 51B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 51B8 */ or     $a0, $zero, $zero
/* 51BC */ addiu  $a1, $zero, 0xA
/* 51C0 */ jalr   $t9
/* 51C4 */ nop
/* 51C8 */ sll    $t8, $v0, 2
/* 51CC */ subu   $t8, $t8, $v0
/* 51D0 */ sll    $t8, $t8, 2
/* 51D4 */ subu   $t8, $t8, $v0
/* 51D8 */ sll    $t8, $t8, 2
/* 51DC */ subu   $t8, $t8, $v0
/* 51E0 */ sll    $t8, $t8, 2
/* 51E4 */ addu   $t8, $t8, $v0
/* 51E8 */ sll    $t8, $t8, 4
/* 51EC */ subu   $t8, $t8, $v0
/* 51F0 */ lw     $gp, 0x20($sp)
/* 51F4 */ addiu  $t0, $sp, 0x6C
/* 51F8 */ sw     $t8, 0x4C($t0)
/* 51FC */ addiu  $t9, $sp, 0x6C
/* 5200 */ lw     $t6, 0x4C($t9)
/* 5204 */ addiu  $t7, $sp, 0x6C
/* 5208 */ addiu  $t3, $zero, 0x20
/* 520C */ sw     $t6, 0x50($t9)
/* 5210 */ lw     $t4, 0x4C($t7)
/* 5214 */ sw     $t4, 0x54($t7)
/* 5218 */ b      .LB820
/* 521C */ sw     $t3, 0xB4($sp)
.L5220:
/* 5220 */ lw     $t9, GOT_func_800155C4($gp)
/* 5224 */ or     $a0, $zero, $zero
/* 5228 */ addiu  $a1, $zero, 0xF
/* 522C */ jalr   $t9
/* 5230 */ nop
/* 5234 */ lw     $gp, 0x20($sp)
/* 5238 */ mtc1   $v0, $f18
/* 523C */ addiu  $a0, $zero, -0x32
/* 5240 */ lw     $at, GOT_ro($gp)
/* 5244 */ cvt.s.w $f6, $f18
/* 5248 */ lw     $t9, GOT_func_800155C4($gp)
/* 524C */ lwc1   $f8, %lo(ro_5BC)($at)
/* 5250 */ lw     $at, GOT_ro($gp)
/* 5254 */ addiu  $a1, $zero, 0x32
/* 5258 */ mul.s  $f16, $f6, $f8
/* 525C */ lwc1   $f10, %lo(ro_5C0)($at)
/* 5260 */ add.s  $f4, $f16, $f10
/* 5264 */ jalr   $t9
/* 5268 */ swc1   $f4, 0xA8($sp)
/* 526C */ lw     $gp, 0x20($sp)
/* 5270 */ mtc1   $v0, $f18
/* 5274 */ addiu  $a0, $zero, -0x32
/* 5278 */ lw     $at, GOT_ro($gp)
/* 527C */ cvt.s.w $f6, $f18
/* 5280 */ lw     $t9, GOT_func_800155C4($gp)
/* 5284 */ lwc1   $f8, %lo(ro_5C4)($at)
/* 5288 */ addiu  $a1, $zero, 0x32
/* 528C */ mul.s  $f16, $f6, $f8
/* 5290 */ jalr   $t9
/* 5294 */ swc1   $f16, 0x9C($sp)
/* 5298 */ lw     $gp, 0x20($sp)
/* 529C */ mtc1   $v0, $f10
/* 52A0 */ addiu  $a0, $zero, -0x32
/* 52A4 */ lw     $at, GOT_ro($gp)
/* 52A8 */ cvt.s.w $f4, $f10
/* 52AC */ lw     $t9, GOT_func_800155C4($gp)
/* 52B0 */ lwc1   $f18, %lo(ro_5C8)($at)
/* 52B4 */ lui    $at, 0x4120
/* 52B8 */ mtc1   $at, $f8
/* 52BC */ addiu  $a1, $zero, 0x32
/* 52C0 */ mul.s  $f6, $f4, $f18
/* 52C4 */ add.s  $f16, $f6, $f8
/* 52C8 */ jalr   $t9
/* 52CC */ swc1   $f16, 0xA0($sp)
/* 52D0 */ lw     $gp, 0x20($sp)
/* 52D4 */ mtc1   $v0, $f10
/* 52D8 */ lwc1   $f8, 0x9C($sp)
/* 52DC */ lw     $at, GOT_ro($gp)
/* 52E0 */ cvt.s.w $f4, $f10
/* 52E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 52E8 */ lwc1   $f18, %lo(ro_5CC)($at)
/* 52EC */ lui    $at, 0x41C8
/* 52F0 */ mtc1   $at, $f16
/* 52F4 */ or     $a0, $zero, $zero
/* 52F8 */ mul.s  $f6, $f4, $f18
/* 52FC */ div.s  $f10, $f8, $f16
/* 5300 */ mtc1   $at, $f18
/* 5304 */ lwc1   $f4, 0xA0($sp)
/* 5308 */ mtc1   $at, $f16
/* 530C */ addiu  $a1, $zero, 0x14
/* 5310 */ swc1   $f6, 0xA4($sp)
/* 5314 */ div.s  $f8, $f4, $f18
/* 5318 */ swc1   $f10, 0x90($sp)
/* 531C */ div.s  $f10, $f6, $f16
/* 5320 */ swc1   $f8, 0x94($sp)
/* 5324 */ jalr   $t9
/* 5328 */ swc1   $f10, 0x98($sp)
/* 532C */ lui    $t2, 0x10
/* 5330 */ addiu  $t5, $v0, 0x14
/* 5334 */ addiu  $t1, $zero, 0xFF
/* 5338 */ ori    $t2, $t2, 0x110
/* 533C */ addiu  $t8, $zero, 0xE4
/* 5340 */ sw     $t5, 0x74($sp)
/* 5344 */ lw     $gp, 0x20($sp)
/* 5348 */ sb     $t1, 0xCC($sp)
/* 534C */ sw     $t2, 0xB0($sp)
/* 5350 */ b      .LB820
/* 5354 */ sh     $t8, 0xAE($sp)
.L5358:
/* 5358 */ lw     $t9, GOT_func_800155C4($gp)
/* 535C */ or     $a0, $zero, $zero
/* 5360 */ addiu  $a1, $zero, 0xF
/* 5364 */ jalr   $t9
/* 5368 */ nop
/* 536C */ lw     $gp, 0x20($sp)
/* 5370 */ mtc1   $v0, $f4
/* 5374 */ lw     $t4, 0xD8($sp)
/* 5378 */ lw     $at, GOT_ro($gp)
/* 537C */ cvt.s.w $f18, $f4
/* 5380 */ lui    $t9, 0x810
/* 5384 */ lwc1   $f8, %lo(ro_5D0)($at)
/* 5388 */ lw     $at, GOT_ro($gp)
/* 538C */ addiu  $t0, $zero, 0x3C
/* 5390 */ addiu  $t6, $zero, 0xFF
/* 5394 */ mul.s  $f6, $f18, $f8
/* 5398 */ lwc1   $f16, %lo(ro_5D4)($at)
/* 539C */ ori    $t9, $t9, 0x110
/* 53A0 */ sw     $t0, 0x74($sp)
/* 53A4 */ sb     $t6, 0xCC($sp)
/* 53A8 */ sw     $t9, 0xB0($sp)
/* 53AC */ add.s  $f10, $f6, $f16
/* 53B0 */ beqz   $t4, .L53CC
/* 53B4 */ swc1   $f10, 0xA8($sp)
/* 53B8 */ lwc1   $f4, 0x8($t4)
/* 53BC */ trunc.w.s $f18, $f4
/* 53C0 */ mfc1   $t3, $f18
/* 53C4 */ b      .LB820
/* 53C8 */ sh     $t3, 0xAE($sp)
.L53CC:
/* 53CC */ addiu  $t5, $zero, 0x26C
/* 53D0 */ b      .LB820
/* 53D4 */ sh     $t5, 0xAE($sp)
.L53D8:
/* 53D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 53DC */ addiu  $a0, $zero, -0x64
/* 53E0 */ addiu  $a1, $zero, 0x64
/* 53E4 */ jalr   $t9
/* 53E8 */ nop
/* 53EC */ lw     $gp, 0x20($sp)
/* 53F0 */ mtc1   $v0, $f8
/* 53F4 */ addiu  $a0, $zero, -0x64
/* 53F8 */ lw     $at, GOT_ro($gp)
/* 53FC */ cvt.s.w $f6, $f8
/* 5400 */ lw     $t9, GOT_func_800155C4($gp)
/* 5404 */ lwc1   $f16, %lo(ro_5D8)($at)
/* 5408 */ addiu  $a1, $zero, 0x64
/* 540C */ mul.s  $f10, $f6, $f16
/* 5410 */ jalr   $t9
/* 5414 */ swc1   $f10, 0x90($sp)
/* 5418 */ lw     $gp, 0x20($sp)
/* 541C */ mtc1   $v0, $f4
/* 5420 */ lui    $t8, 0x8048
/* 5424 */ lw     $at, GOT_ro($gp)
/* 5428 */ cvt.s.w $f18, $f4
/* 542C */ addiu  $t1, $zero, 0x3C
/* 5430 */ lwc1   $f8, %lo(ro_5DC)($at)
/* 5434 */ lw     $at, GOT_ro($gp)
/* 5438 */ addiu  $t2, $zero, 0xFF
/* 543C */ ori    $t8, $t8, 0x110
/* 5440 */ mul.s  $f6, $f18, $f8
/* 5444 */ lwc1   $f16, %lo(ro_5E0)($at)
/* 5448 */ addiu  $t0, $zero, 0x33
/* 544C */ sw     $t1, 0x74($sp)
/* 5450 */ sb     $t2, 0xCC($sp)
/* 5454 */ sw     $t8, 0xB0($sp)
/* 5458 */ sh     $t0, 0xAE($sp)
/* 545C */ swc1   $f6, 0x98($sp)
/* 5460 */ b      .LB820
/* 5464 */ swc1   $f16, 0xA8($sp)
.L5468:
/* 5468 */ lw     $t6, 0xD8($sp)
/* 546C */ bnel   $t6, $zero, .L54D8
/* 5470 */ lw     $t5, 0xD8($sp)
/* 5474 */ mtc1   $zero, $f10
/* 5478 */ lw     $at, GOT_bss($gp)
/* 547C */ mtc1   $zero, $f4
/* 5480 */ mtc1   $zero, $f18
/* 5484 */ swc1   $f10, %lo(bss_C)($at)
/* 5488 */ lw     $at, GOT_bss($gp)
/* 548C */ lw     $t9, GOT_bss($gp)
/* 5490 */ swc1   $f4, %lo(bss_10)($at)
/* 5494 */ lw     $at, GOT_bss($gp)
/* 5498 */ addiu  $t9, $t9, %lo(bss_0)
/* 549C */ sw     $t9, 0xD8($sp)
/* 54A0 */ swc1   $f18, %lo(bss_14)($at)
/* 54A4 */ lui    $at, 0x3F80
/* 54A8 */ mtc1   $at, $f8
/* 54AC */ lw     $at, GOT_bss($gp)
/* 54B0 */ swc1   $f8, %lo(bss_8)($at)
/* 54B4 */ lw     $at, GOT_bss($gp)
/* 54B8 */ sh     $zero, %lo(bss_0)($at)
/* 54BC */ lw     $at, GOT_bss($gp)
/* 54C0 */ sh     $zero, %lo(bss_2)($at)
/* 54C4 */ lw     $at, GOT_bss($gp)
/* 54C8 */ sh     $zero, %lo(bss_4)($at)
/* 54CC */ lw     $at, GOT_bss($gp)
/* 54D0 */ sh     $zero, %lo(bss_6)($at)
/* 54D4 */ lw     $t5, 0xD8($sp)
.L54D8:
/* 54D8 */ mtc1   $zero, $f6
/* 54DC */ mtc1   $zero, $f16
/* 54E0 */ mtc1   $zero, $f10
/* 54E4 */ addiu  $t4, $zero, 0x3E8
/* 54E8 */ addiu  $t7, $zero, 0x3E8
/* 54EC */ addiu  $t3, $zero, 0x3E8
/* 54F0 */ sh     $t4, 0x78($sp)
/* 54F4 */ sh     $t7, 0x7A($sp)
/* 54F8 */ sh     $t3, 0x7C($sp)
/* 54FC */ swc1   $f6, 0x84($sp)
/* 5500 */ swc1   $f16, 0x88($sp)
/* 5504 */ beqz   $t5, .L5524
/* 5508 */ swc1   $f10, 0x8C($sp)
/* 550C */ lwc1   $f4, 0xC($t5)
/* 5510 */ swc1   $f4, 0x9C($sp)
/* 5514 */ lwc1   $f18, 0x10($t5)
/* 5518 */ swc1   $f18, 0xA0($sp)
/* 551C */ lwc1   $f8, 0x14($t5)
/* 5520 */ swc1   $f8, 0xA4($sp)
.L5524:
/* 5524 */ lw     $t9, GOT_func_800155C4($gp)
/* 5528 */ lui    $t8, 0x4A
/* 552C */ addiu  $t1, $zero, 0x6
/* 5530 */ addiu  $t2, $zero, 0xE1
/* 5534 */ ori    $t8, $t8, 0x10
/* 5538 */ sw     $t1, 0x74($sp)
/* 553C */ sb     $t2, 0xCC($sp)
/* 5540 */ sw     $t8, 0xB0($sp)
/* 5544 */ or     $a0, $zero, $zero
/* 5548 */ jalr   $t9
/* 554C */ addiu  $a1, $zero, 0x1
/* 5550 */ beqz   $v0, .L5564
/* 5554 */ lw     $gp, 0x20($sp)
/* 5558 */ addiu  $t0, $zero, 0x202
/* 555C */ b      .L556C
/* 5560 */ sw     $t0, 0xB4($sp)
.L5564:
/* 5564 */ addiu  $t6, $zero, 0x102
/* 5568 */ sw     $t6, 0xB4($sp)
.L556C:
/* 556C */ lw     $t9, 0xD8($sp)
/* 5570 */ beql   $t9, $zero, .L55E0
/* 5574 */ lw     $t7, 0xD8($sp)
/* 5578 */ lwc1   $f6, 0x8($t9)
/* 557C */ mtc1   $zero, $f16
/* 5580 */ nop
/* 5584 */ c.eq.s $f6, $f16
/* 5588 */ nop
/* 558C */ bc1fl  .L55E0
/* 5590 */ lw     $t7, 0xD8($sp)
/* 5594 */ lw     $t9, GOT_func_800155C4($gp)
/* 5598 */ or     $a0, $zero, $zero
/* 559C */ addiu  $a1, $zero, 0x3
/* 55A0 */ jalr   $t9
/* 55A4 */ nop
/* 55A8 */ lw     $gp, 0x20($sp)
/* 55AC */ mtc1   $v0, $f10
/* 55B0 */ addiu  $t4, $zero, 0x33
/* 55B4 */ lw     $at, GOT_ro($gp)
/* 55B8 */ cvt.s.w $f4, $f10
/* 55BC */ sh     $t4, 0xAE($sp)
/* 55C0 */ lwc1   $f18, %lo(ro_5E4)($at)
/* 55C4 */ lw     $at, GOT_ro($gp)
/* 55C8 */ mul.s  $f8, $f4, $f18
/* 55CC */ lwc1   $f6, %lo(ro_5E8)($at)
/* 55D0 */ add.s  $f16, $f8, $f6
/* 55D4 */ b      .LB820
/* 55D8 */ swc1   $f16, 0xA8($sp)
/* 55DC */ lw     $t7, 0xD8($sp)
.L55E0:
/* 55E0 */ beqz   $t7, .L5648
/* 55E4 */ lui    $at, 0x4000
/* 55E8 */ mtc1   $at, $f4
/* 55EC */ lwc1   $f10, 0x8($t7)
/* 55F0 */ c.eq.s $f10, $f4
/* 55F4 */ nop
/* 55F8 */ bc1f   .L5648
/* 55FC */ nop
/* 5600 */ lw     $t9, GOT_func_800155C4($gp)
/* 5604 */ or     $a0, $zero, $zero
/* 5608 */ addiu  $a1, $zero, 0x3
/* 560C */ jalr   $t9
/* 5610 */ nop
/* 5614 */ lw     $gp, 0x20($sp)
/* 5618 */ mtc1   $v0, $f18
/* 561C */ addiu  $t3, $zero, 0x4F9
/* 5620 */ lw     $at, GOT_ro($gp)
/* 5624 */ cvt.s.w $f8, $f18
/* 5628 */ sh     $t3, 0xAE($sp)
/* 562C */ lwc1   $f6, %lo(ro_5EC)($at)
/* 5630 */ lw     $at, GOT_ro($gp)
/* 5634 */ mul.s  $f16, $f8, $f6
/* 5638 */ lwc1   $f10, %lo(ro_5F0)($at)
/* 563C */ add.s  $f4, $f16, $f10
/* 5640 */ b      .LB820
/* 5644 */ swc1   $f4, 0xA8($sp)
.L5648:
/* 5648 */ lw     $t9, GOT_func_800155C4($gp)
/* 564C */ or     $a0, $zero, $zero
/* 5650 */ addiu  $a1, $zero, 0x3
/* 5654 */ jalr   $t9
/* 5658 */ nop
/* 565C */ lw     $gp, 0x20($sp)
/* 5660 */ mtc1   $v0, $f18
/* 5664 */ addiu  $t5, $zero, 0x3F4
/* 5668 */ lw     $at, GOT_ro($gp)
/* 566C */ cvt.s.w $f8, $f18
/* 5670 */ sh     $t5, 0xAE($sp)
/* 5674 */ lwc1   $f6, %lo(ro_5F4)($at)
/* 5678 */ lw     $at, GOT_ro($gp)
/* 567C */ mul.s  $f16, $f8, $f6
/* 5680 */ lwc1   $f10, %lo(ro_5F8)($at)
/* 5684 */ add.s  $f4, $f16, $f10
/* 5688 */ b      .LB820
/* 568C */ swc1   $f4, 0xA8($sp)
.L5690:
/* 5690 */ lw     $t1, 0xD8($sp)
/* 5694 */ bnel   $t1, $zero, .L5700
/* 5698 */ lw     $t8, 0xD8($sp)
/* 569C */ mtc1   $zero, $f18
/* 56A0 */ lw     $at, GOT_bss($gp)
/* 56A4 */ mtc1   $zero, $f8
/* 56A8 */ mtc1   $zero, $f6
/* 56AC */ swc1   $f18, %lo(bss_C)($at)
/* 56B0 */ lw     $at, GOT_bss($gp)
/* 56B4 */ lw     $t2, GOT_bss($gp)
/* 56B8 */ swc1   $f8, %lo(bss_10)($at)
/* 56BC */ lw     $at, GOT_bss($gp)
/* 56C0 */ addiu  $t2, $t2, %lo(bss_0)
/* 56C4 */ sw     $t2, 0xD8($sp)
/* 56C8 */ swc1   $f6, %lo(bss_14)($at)
/* 56CC */ lui    $at, 0x3F80
/* 56D0 */ mtc1   $at, $f16
/* 56D4 */ lw     $at, GOT_bss($gp)
/* 56D8 */ swc1   $f16, %lo(bss_8)($at)
/* 56DC */ lw     $at, GOT_bss($gp)
/* 56E0 */ sh     $zero, %lo(bss_0)($at)
/* 56E4 */ lw     $at, GOT_bss($gp)
/* 56E8 */ sh     $zero, %lo(bss_2)($at)
/* 56EC */ lw     $at, GOT_bss($gp)
/* 56F0 */ sh     $zero, %lo(bss_4)($at)
/* 56F4 */ lw     $at, GOT_bss($gp)
/* 56F8 */ sh     $zero, %lo(bss_6)($at)
/* 56FC */ lw     $t8, 0xD8($sp)
.L5700:
/* 5700 */ beql   $t8, $zero, .L5724
/* 5704 */ lw     $t4, 0xD8($sp)
/* 5708 */ lwc1   $f10, 0xC($t8)
/* 570C */ swc1   $f10, 0x9C($sp)
/* 5710 */ lwc1   $f4, 0x10($t8)
/* 5714 */ swc1   $f4, 0xA0($sp)
/* 5718 */ lwc1   $f18, 0x14($t8)
/* 571C */ swc1   $f18, 0xA4($sp)
/* 5720 */ lw     $t4, 0xD8($sp)
.L5724:
/* 5724 */ lui    $t9, 0x48
/* 5728 */ addiu  $t0, $zero, 0x3C
/* 572C */ addiu  $t6, $zero, 0xFF
/* 5730 */ ori    $t9, $t9, 0x10
/* 5734 */ sw     $t0, 0x74($sp)
/* 5738 */ sb     $t6, 0xCC($sp)
/* 573C */ sw     $t9, 0xB0($sp)
/* 5740 */ mtc1   $zero, $f6
/* 5744 */ lwc1   $f8, 0x8($t4)
/* 5748 */ c.eq.s $f8, $f6
/* 574C */ nop
/* 5750 */ bc1f   .L5770
/* 5754 */ nop
/* 5758 */ lw     $at, GOT_ro($gp)
/* 575C */ addiu  $t7, $zero, 0x88
/* 5760 */ sh     $t7, 0xAE($sp)
/* 5764 */ lwc1   $f16, %lo(ro_5FC)($at)
/* 5768 */ b      .L5784
/* 576C */ swc1   $f16, 0xA8($sp)
.L5770:
/* 5770 */ lw     $at, GOT_ro($gp)
/* 5774 */ addiu  $t3, $zero, 0x88
/* 5778 */ sh     $t3, 0xAE($sp)
/* 577C */ lwc1   $f10, %lo(ro_600)($at)
/* 5780 */ swc1   $f10, 0xA8($sp)
.L5784:
/* 5784 */ addiu  $t5, $zero, 0x2
/* 5788 */ b      .LB820
/* 578C */ sw     $t5, 0xB4($sp)
.L5790:
/* 5790 */ lw     $t1, 0xD8($sp)
/* 5794 */ bnel   $t1, $zero, .L5800
/* 5798 */ lw     $t8, 0xD8($sp)
/* 579C */ mtc1   $zero, $f4
/* 57A0 */ lw     $at, GOT_bss($gp)
/* 57A4 */ mtc1   $zero, $f18
/* 57A8 */ mtc1   $zero, $f8
/* 57AC */ swc1   $f4, %lo(bss_C)($at)
/* 57B0 */ lw     $at, GOT_bss($gp)
/* 57B4 */ lw     $t2, GOT_bss($gp)
/* 57B8 */ swc1   $f18, %lo(bss_10)($at)
/* 57BC */ lw     $at, GOT_bss($gp)
/* 57C0 */ addiu  $t2, $t2, %lo(bss_0)
/* 57C4 */ sw     $t2, 0xD8($sp)
/* 57C8 */ swc1   $f8, %lo(bss_14)($at)
/* 57CC */ lui    $at, 0x3F80
/* 57D0 */ mtc1   $at, $f6
/* 57D4 */ lw     $at, GOT_bss($gp)
/* 57D8 */ swc1   $f6, %lo(bss_8)($at)
/* 57DC */ lw     $at, GOT_bss($gp)
/* 57E0 */ sh     $zero, %lo(bss_0)($at)
/* 57E4 */ lw     $at, GOT_bss($gp)
/* 57E8 */ sh     $zero, %lo(bss_2)($at)
/* 57EC */ lw     $at, GOT_bss($gp)
/* 57F0 */ sh     $zero, %lo(bss_4)($at)
/* 57F4 */ lw     $at, GOT_bss($gp)
/* 57F8 */ sh     $zero, %lo(bss_6)($at)
/* 57FC */ lw     $t8, 0xD8($sp)
.L5800:
/* 5800 */ beql   $t8, $zero, .L5824
/* 5804 */ lw     $t7, 0xD8($sp)
/* 5808 */ lwc1   $f16, 0xC($t8)
/* 580C */ swc1   $f16, 0x9C($sp)
/* 5810 */ lwc1   $f10, 0x10($t8)
/* 5814 */ swc1   $f10, 0xA0($sp)
/* 5818 */ lwc1   $f4, 0x14($t8)
/* 581C */ swc1   $f4, 0xA4($sp)
/* 5820 */ lw     $t7, 0xD8($sp)
.L5824:
/* 5824 */ lui    $t9, 0x48
/* 5828 */ addiu  $t0, $zero, 0x3C
/* 582C */ addiu  $t6, $zero, 0xFF
/* 5830 */ ori    $t9, $t9, 0x10
/* 5834 */ addiu  $t4, $zero, 0x2
/* 5838 */ sw     $t0, 0x74($sp)
/* 583C */ sb     $t6, 0xCC($sp)
/* 5840 */ sw     $t9, 0xB0($sp)
/* 5844 */ sw     $t4, 0xB4($sp)
/* 5848 */ mtc1   $zero, $f8
/* 584C */ lwc1   $f18, 0x8($t7)
/* 5850 */ c.eq.s $f18, $f8
/* 5854 */ nop
/* 5858 */ bc1f   .L5878
/* 585C */ nop
/* 5860 */ lw     $at, GOT_ro($gp)
/* 5864 */ addiu  $t3, $zero, 0x5C
/* 5868 */ sh     $t3, 0xAE($sp)
/* 586C */ lwc1   $f6, %lo(ro_604)($at)
/* 5870 */ b      .LB820
/* 5874 */ swc1   $f6, 0xA8($sp)
.L5878:
/* 5878 */ lw     $at, GOT_ro($gp)
/* 587C */ addiu  $t5, $zero, 0x5C
/* 5880 */ sh     $t5, 0xAE($sp)
/* 5884 */ lwc1   $f16, %lo(ro_608)($at)
/* 5888 */ b      .LB820
/* 588C */ swc1   $f16, 0xA8($sp)
.L5890:
/* 5890 */ lw     $t1, 0xD8($sp)
/* 5894 */ bnel   $t1, $zero, .L5900
/* 5898 */ lw     $t9, 0xD8($sp)
/* 589C */ mtc1   $zero, $f10
/* 58A0 */ lw     $at, GOT_bss($gp)
/* 58A4 */ mtc1   $zero, $f4
/* 58A8 */ mtc1   $zero, $f18
/* 58AC */ swc1   $f10, %lo(bss_C)($at)
/* 58B0 */ lw     $at, GOT_bss($gp)
/* 58B4 */ lw     $t2, GOT_bss($gp)
/* 58B8 */ swc1   $f4, %lo(bss_10)($at)
/* 58BC */ lw     $at, GOT_bss($gp)
/* 58C0 */ addiu  $t2, $t2, %lo(bss_0)
/* 58C4 */ sw     $t2, 0xD8($sp)
/* 58C8 */ swc1   $f18, %lo(bss_14)($at)
/* 58CC */ lui    $at, 0x3F80
/* 58D0 */ mtc1   $at, $f8
/* 58D4 */ lw     $at, GOT_bss($gp)
/* 58D8 */ swc1   $f8, %lo(bss_8)($at)
/* 58DC */ lw     $at, GOT_bss($gp)
/* 58E0 */ sh     $zero, %lo(bss_0)($at)
/* 58E4 */ lw     $at, GOT_bss($gp)
/* 58E8 */ sh     $zero, %lo(bss_2)($at)
/* 58EC */ lw     $at, GOT_bss($gp)
/* 58F0 */ sh     $zero, %lo(bss_4)($at)
/* 58F4 */ lw     $at, GOT_bss($gp)
/* 58F8 */ sh     $zero, %lo(bss_6)($at)
/* 58FC */ lw     $t9, 0xD8($sp)
.L5900:
/* 5900 */ lui    $t6, 0x18
/* 5904 */ addiu  $t8, $zero, 0x1E
/* 5908 */ addiu  $t0, $zero, 0x37
/* 590C */ ori    $t6, $t6, 0x10
/* 5910 */ sw     $t8, 0x74($sp)
/* 5914 */ sb     $zero, 0xCD($sp)
/* 5918 */ sb     $t0, 0xCC($sp)
/* 591C */ beqz   $t9, .L597C
/* 5920 */ sw     $t6, 0xB0($sp)
/* 5924 */ lwc1   $f6, 0x8($t9)
/* 5928 */ mtc1   $zero, $f16
/* 592C */ nop
/* 5930 */ c.eq.s $f6, $f16
/* 5934 */ nop
/* 5938 */ bc1f   .L597C
/* 593C */ nop
/* 5940 */ lw     $t9, GOT_func_800155C4($gp)
/* 5944 */ addiu  $a0, $zero, 0x14
/* 5948 */ addiu  $a1, $zero, 0x32
/* 594C */ jalr   $t9
/* 5950 */ nop
/* 5954 */ lw     $gp, 0x20($sp)
/* 5958 */ mtc1   $v0, $f10
/* 595C */ addiu  $t4, $zero, 0x73
/* 5960 */ lw     $at, GOT_ro($gp)
/* 5964 */ cvt.s.w $f4, $f10
/* 5968 */ sh     $t4, 0xAE($sp)
/* 596C */ lwc1   $f18, %lo(ro_60C)($at)
/* 5970 */ mul.s  $f8, $f4, $f18
/* 5974 */ b      .LB820
/* 5978 */ swc1   $f8, 0xA8($sp)
.L597C:
/* 597C */ lw     $t9, GOT_func_800155C4($gp)
/* 5980 */ addiu  $a0, $zero, 0x14
/* 5984 */ addiu  $a1, $zero, 0x32
/* 5988 */ jalr   $t9
/* 598C */ nop
/* 5990 */ lw     $gp, 0x20($sp)
/* 5994 */ mtc1   $v0, $f6
/* 5998 */ addiu  $t7, $zero, 0x72
/* 599C */ lw     $at, GOT_ro($gp)
/* 59A0 */ cvt.s.w $f16, $f6
/* 59A4 */ sh     $t7, 0xAE($sp)
/* 59A8 */ lwc1   $f10, %lo(ro_610)($at)
/* 59AC */ mul.s  $f4, $f16, $f10
/* 59B0 */ b      .LB820
/* 59B4 */ swc1   $f4, 0xA8($sp)
.L59B8:
/* 59B8 */ lw     $t3, 0xD8($sp)
/* 59BC */ bnel   $t3, $zero, .L5A28
/* 59C0 */ lw     $t6, 0xD8($sp)
/* 59C4 */ mtc1   $zero, $f18
/* 59C8 */ lw     $at, GOT_bss($gp)
/* 59CC */ mtc1   $zero, $f8
/* 59D0 */ mtc1   $zero, $f6
/* 59D4 */ swc1   $f18, %lo(bss_C)($at)
/* 59D8 */ lw     $at, GOT_bss($gp)
/* 59DC */ lw     $t5, GOT_bss($gp)
/* 59E0 */ swc1   $f8, %lo(bss_10)($at)
/* 59E4 */ lw     $at, GOT_bss($gp)
/* 59E8 */ addiu  $t5, $t5, %lo(bss_0)
/* 59EC */ sw     $t5, 0xD8($sp)
/* 59F0 */ swc1   $f6, %lo(bss_14)($at)
/* 59F4 */ lui    $at, 0x3F80
/* 59F8 */ mtc1   $at, $f16
/* 59FC */ lw     $at, GOT_bss($gp)
/* 5A00 */ swc1   $f16, %lo(bss_8)($at)
/* 5A04 */ lw     $at, GOT_bss($gp)
/* 5A08 */ sh     $zero, %lo(bss_0)($at)
/* 5A0C */ lw     $at, GOT_bss($gp)
/* 5A10 */ sh     $zero, %lo(bss_2)($at)
/* 5A14 */ lw     $at, GOT_bss($gp)
/* 5A18 */ sh     $zero, %lo(bss_4)($at)
/* 5A1C */ lw     $at, GOT_bss($gp)
/* 5A20 */ sh     $zero, %lo(bss_6)($at)
/* 5A24 */ lw     $t6, 0xD8($sp)
.L5A28:
/* 5A28 */ lui    $t8, 0x48
/* 5A2C */ addiu  $t1, $zero, 0x3C
/* 5A30 */ addiu  $t2, $zero, 0x37
/* 5A34 */ ori    $t8, $t8, 0x10
/* 5A38 */ addiu  $t0, $zero, 0x2
/* 5A3C */ sw     $t1, 0x74($sp)
/* 5A40 */ sb     $zero, 0xCD($sp)
/* 5A44 */ sb     $t2, 0xCC($sp)
/* 5A48 */ sw     $t8, 0xB0($sp)
/* 5A4C */ sw     $t0, 0xB4($sp)
/* 5A50 */ mtc1   $zero, $f4
/* 5A54 */ lwc1   $f10, 0x8($t6)
/* 5A58 */ c.eq.s $f10, $f4
/* 5A5C */ nop
/* 5A60 */ bc1fl  .L5AA8
/* 5A64 */ lw     $t4, 0xD8($sp)
/* 5A68 */ lw     $t9, GOT_func_800155C4($gp)
/* 5A6C */ addiu  $a0, $zero, 0x46
/* 5A70 */ addiu  $a1, $zero, 0x50
/* 5A74 */ jalr   $t9
/* 5A78 */ nop
/* 5A7C */ lw     $gp, 0x20($sp)
/* 5A80 */ mtc1   $v0, $f18
/* 5A84 */ addiu  $t9, $zero, 0x73
/* 5A88 */ lw     $at, GOT_ro($gp)
/* 5A8C */ cvt.s.w $f8, $f18
/* 5A90 */ sh     $t9, 0xAE($sp)
/* 5A94 */ lwc1   $f6, %lo(ro_614)($at)
/* 5A98 */ mul.s  $f16, $f8, $f6
/* 5A9C */ b      .LB820
/* 5AA0 */ swc1   $f16, 0xA8($sp)
/* 5AA4 */ lw     $t4, 0xD8($sp)
.L5AA8:
/* 5AA8 */ lui    $at, 0x4000
/* 5AAC */ mtc1   $at, $f4
/* 5AB0 */ lwc1   $f10, 0x8($t4)
/* 5AB4 */ c.eq.s $f10, $f4
/* 5AB8 */ nop
/* 5ABC */ bc1f   .L5B00
/* 5AC0 */ nop
/* 5AC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 5AC8 */ addiu  $a0, $zero, 0x46
/* 5ACC */ addiu  $a1, $zero, 0x50
/* 5AD0 */ jalr   $t9
/* 5AD4 */ nop
/* 5AD8 */ lw     $gp, 0x20($sp)
/* 5ADC */ mtc1   $v0, $f18
/* 5AE0 */ addiu  $t7, $zero, 0x77
/* 5AE4 */ lw     $at, GOT_ro($gp)
/* 5AE8 */ cvt.s.w $f8, $f18
/* 5AEC */ sh     $t7, 0xAE($sp)
/* 5AF0 */ lwc1   $f6, %lo(ro_618)($at)
/* 5AF4 */ mul.s  $f16, $f8, $f6
/* 5AF8 */ b      .LB820
/* 5AFC */ swc1   $f16, 0xA8($sp)
.L5B00:
/* 5B00 */ lw     $t9, GOT_func_800155C4($gp)
/* 5B04 */ addiu  $a0, $zero, 0x46
/* 5B08 */ addiu  $a1, $zero, 0x50
/* 5B0C */ jalr   $t9
/* 5B10 */ nop
/* 5B14 */ lw     $gp, 0x20($sp)
/* 5B18 */ mtc1   $v0, $f10
/* 5B1C */ addiu  $t3, $zero, 0x72
/* 5B20 */ lw     $at, GOT_ro($gp)
/* 5B24 */ cvt.s.w $f4, $f10
/* 5B28 */ sh     $t3, 0xAE($sp)
/* 5B2C */ lwc1   $f18, %lo(ro_61C)($at)
/* 5B30 */ mul.s  $f8, $f4, $f18
/* 5B34 */ b      .LB820
/* 5B38 */ swc1   $f8, 0xA8($sp)
.L5B3C:
/* 5B3C */ lw     $t5, 0xD8($sp)
.L5B40:
/* 5B40 */ bnel   $t5, $zero, .L5BAC
/* 5B44 */ lw     $t2, 0xD8($sp)
/* 5B48 */ mtc1   $zero, $f6
/* 5B4C */ lw     $at, GOT_bss($gp)
/* 5B50 */ mtc1   $zero, $f16
/* 5B54 */ mtc1   $zero, $f10
/* 5B58 */ swc1   $f6, %lo(bss_C)($at)
/* 5B5C */ lw     $at, GOT_bss($gp)
/* 5B60 */ lw     $t1, GOT_bss($gp)
/* 5B64 */ swc1   $f16, %lo(bss_10)($at)
/* 5B68 */ lw     $at, GOT_bss($gp)
/* 5B6C */ addiu  $t1, $t1, %lo(bss_0)
/* 5B70 */ sw     $t1, 0xD8($sp)
/* 5B74 */ swc1   $f10, %lo(bss_14)($at)
/* 5B78 */ lui    $at, 0x3F80
/* 5B7C */ mtc1   $at, $f4
/* 5B80 */ lw     $at, GOT_bss($gp)
/* 5B84 */ swc1   $f4, %lo(bss_8)($at)
/* 5B88 */ lw     $at, GOT_bss($gp)
/* 5B8C */ sh     $zero, %lo(bss_0)($at)
/* 5B90 */ lw     $at, GOT_bss($gp)
/* 5B94 */ sh     $zero, %lo(bss_2)($at)
/* 5B98 */ lw     $at, GOT_bss($gp)
/* 5B9C */ sh     $zero, %lo(bss_4)($at)
/* 5BA0 */ lw     $at, GOT_bss($gp)
/* 5BA4 */ sh     $zero, %lo(bss_6)($at)
/* 5BA8 */ lw     $t2, 0xD8($sp)
.L5BAC:
/* 5BAC */ beqz   $t2, .L5BF4
/* 5BB0 */ nop
/* 5BB4 */ lwc1   $f18, 0xC($t2)
/* 5BB8 */ lw     $t8, 0x6C($sp)
/* 5BBC */ swc1   $f18, 0x9C($sp)
/* 5BC0 */ lwc1   $f8, 0x10($t2)
/* 5BC4 */ swc1   $f8, 0xA0($sp)
/* 5BC8 */ lwc1   $f6, 0x14($t2)
/* 5BCC */ swc1   $f6, 0xA4($sp)
/* 5BD0 */ lwc1   $f16, 0x18($t8)
/* 5BD4 */ sub.s  $f10, $f18, $f16
/* 5BD8 */ swc1   $f10, 0x9C($sp)
/* 5BDC */ lwc1   $f4, 0x1C($t8)
/* 5BE0 */ sub.s  $f18, $f8, $f4
/* 5BE4 */ swc1   $f18, 0xA0($sp)
/* 5BE8 */ lwc1   $f16, 0x20($t8)
/* 5BEC */ sub.s  $f10, $f6, $f16
/* 5BF0 */ swc1   $f10, 0xA4($sp)
.L5BF4:
/* 5BF4 */ lw     $at, GOT_ro($gp)
/* 5BF8 */ lw     $t7, 0xD4($sp)
/* 5BFC */ lui    $t9, 0x8
/* 5C00 */ lwc1   $f8, %lo(ro_620)($at)
/* 5C04 */ addiu  $t0, $zero, 0x14
/* 5C08 */ addiu  $t6, $zero, 0xFF
/* 5C0C */ ori    $t9, $t9, 0x210
/* 5C10 */ addiu  $t4, $zero, 0x100
/* 5C14 */ addiu  $t3, $t7, -0x28C
/* 5C18 */ sw     $t0, 0x74($sp)
/* 5C1C */ sb     $t6, 0xCC($sp)
/* 5C20 */ sw     $t9, 0xB0($sp)
/* 5C24 */ sw     $t4, 0xB4($sp)
/* 5C28 */ sh     $t3, 0xAE($sp)
/* 5C2C */ b      .LB820
/* 5C30 */ swc1   $f8, 0xA8($sp)
.L5C34:
/* 5C34 */ lw     $at, GOT_ro($gp)
/* 5C38 */ mtc1   $zero, $f4
/* 5C3C */ mtc1   $zero, $f18
/* 5C40 */ mtc1   $zero, $f6
/* 5C44 */ lwc1   $f16, %lo(ro_624)($at)
/* 5C48 */ lui    $t1, 0x8
/* 5C4C */ addiu  $t5, $zero, 0x14
/* 5C50 */ ori    $t1, $t1, 0x100
/* 5C54 */ addiu  $t2, $zero, 0xDF
/* 5C58 */ sw     $t5, 0x74($sp)
/* 5C5C */ sb     $zero, 0xCD($sp)
/* 5C60 */ sw     $t1, 0xB0($sp)
/* 5C64 */ sh     $t2, 0xAE($sp)
/* 5C68 */ swc1   $f4, 0x90($sp)
/* 5C6C */ swc1   $f18, 0x94($sp)
/* 5C70 */ swc1   $f6, 0x98($sp)
/* 5C74 */ b      .LB820
/* 5C78 */ swc1   $f16, 0xA8($sp)
.L5C7C:
/* 5C7C */ lw     $t9, GOT_func_800155C4($gp)
/* 5C80 */ lui    $at, 0x41B0
/* 5C84 */ mtc1   $at, $f10
/* 5C88 */ addiu  $a0, $zero, 0x1
/* 5C8C */ addiu  $a1, $zero, 0xA
/* 5C90 */ jalr   $t9
/* 5C94 */ swc1   $f10, 0xA0($sp)
/* 5C98 */ lw     $gp, 0x20($sp)
/* 5C9C */ mtc1   $v0, $f8
/* 5CA0 */ addiu  $t8, $zero, 0xFF
/* 5CA4 */ lw     $at, GOT_ro($gp)
/* 5CA8 */ cvt.s.w $f4, $f8
/* 5CAC */ lw     $t9, GOT_func_800155C4($gp)
/* 5CB0 */ lwc1   $f18, %lo(ro_628)($at)
/* 5CB4 */ lw     $at, GOT_ro($gp)
/* 5CB8 */ sb     $t8, 0xCC($sp)
/* 5CBC */ or     $a0, $zero, $zero
/* 5CC0 */ mul.s  $f6, $f4, $f18
/* 5CC4 */ lwc1   $f16, %lo(ro_62C)($at)
/* 5CC8 */ ori    $a1, $zero, 0xFFFF
/* 5CCC */ add.s  $f10, $f6, $f16
/* 5CD0 */ jalr   $t9
/* 5CD4 */ swc1   $f10, 0xA8($sp)
/* 5CD8 */ lw     $gp, 0x20($sp)
/* 5CDC */ sh     $v0, 0x78($sp)
/* 5CE0 */ or     $a0, $zero, $zero
/* 5CE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 5CE8 */ ori    $a1, $zero, 0xFFFF
/* 5CEC */ jalr   $t9
/* 5CF0 */ nop
/* 5CF4 */ lw     $gp, 0x20($sp)
/* 5CF8 */ sh     $v0, 0x7A($sp)
/* 5CFC */ or     $a0, $zero, $zero
/* 5D00 */ lw     $t9, GOT_func_800155C4($gp)
/* 5D04 */ ori    $a1, $zero, 0xFFFF
/* 5D08 */ jalr   $t9
/* 5D0C */ nop
/* 5D10 */ lw     $gp, 0x20($sp)
/* 5D14 */ mtc1   $zero, $f8
/* 5D18 */ mtc1   $zero, $f4
/* 5D1C */ lw     $t9, GOT_func_800155C4($gp)
/* 5D20 */ mtc1   $zero, $f18
/* 5D24 */ sh     $v0, 0x78($sp)
/* 5D28 */ or     $a0, $zero, $zero
/* 5D2C */ addiu  $a1, $zero, 0x14
/* 5D30 */ swc1   $f8, 0x84($sp)
/* 5D34 */ swc1   $f4, 0x88($sp)
/* 5D38 */ jalr   $t9
/* 5D3C */ swc1   $f18, 0x8C($sp)
/* 5D40 */ lui    $t9, 0x610
/* 5D44 */ addiu  $t0, $v0, 0x28
/* 5D48 */ addiu  $t6, $zero, 0x10
/* 5D4C */ ori    $t9, $t9, 0x214
/* 5D50 */ addiu  $t4, $zero, 0x206
/* 5D54 */ sw     $t0, 0x74($sp)
/* 5D58 */ lw     $gp, 0x20($sp)
/* 5D5C */ sb     $t6, 0xCD($sp)
/* 5D60 */ sw     $t9, 0xB0($sp)
/* 5D64 */ b      .LB820
/* 5D68 */ sh     $t4, 0xAE($sp)
.L5D6C:
/* 5D6C */ lw     $t9, GOT_func_800155C4($gp)
/* 5D70 */ addiu  $a0, $zero, -0x64
/* 5D74 */ addiu  $a1, $zero, 0x64
/* 5D78 */ jalr   $t9
/* 5D7C */ nop
/* 5D80 */ lw     $gp, 0x20($sp)
/* 5D84 */ mtc1   $v0, $f6
/* 5D88 */ addiu  $a0, $zero, -0x64
/* 5D8C */ lw     $at, GOT_ro($gp)
/* 5D90 */ cvt.s.w $f16, $f6
/* 5D94 */ lw     $t9, GOT_func_800155C4($gp)
/* 5D98 */ lwc1   $f10, %lo(ro_630)($at)
/* 5D9C */ lui    $at, 0x4248
/* 5DA0 */ mtc1   $at, $f4
/* 5DA4 */ addiu  $a1, $zero, 0x64
/* 5DA8 */ mul.s  $f8, $f16, $f10
/* 5DAC */ swc1   $f4, 0xA0($sp)
/* 5DB0 */ jalr   $t9
/* 5DB4 */ swc1   $f8, 0x9C($sp)
/* 5DB8 */ lw     $gp, 0x20($sp)
/* 5DBC */ mtc1   $v0, $f18
/* 5DC0 */ addiu  $a0, $zero, 0x64
/* 5DC4 */ lw     $at, GOT_ro($gp)
/* 5DC8 */ cvt.s.w $f6, $f18
/* 5DCC */ lw     $t9, GOT_func_800155C4($gp)
/* 5DD0 */ lwc1   $f16, %lo(ro_634)($at)
/* 5DD4 */ addiu  $a1, $zero, 0xC8
/* 5DD8 */ mul.s  $f10, $f6, $f16
/* 5DDC */ jalr   $t9
/* 5DE0 */ swc1   $f10, 0xA4($sp)
/* 5DE4 */ lw     $gp, 0x20($sp)
/* 5DE8 */ mtc1   $v0, $f8
/* 5DEC */ addiu  $a0, $zero, 0x64
/* 5DF0 */ lw     $at, GOT_ro($gp)
/* 5DF4 */ cvt.s.w $f4, $f8
/* 5DF8 */ lw     $t9, GOT_func_800155C4($gp)
/* 5DFC */ lwc1   $f18, %lo(ro_638)($at)
/* 5E00 */ addiu  $a1, $zero, 0xC8
/* 5E04 */ mul.s  $f6, $f4, $f18
/* 5E08 */ jalr   $t9
/* 5E0C */ swc1   $f6, 0x90($sp)
/* 5E10 */ lw     $gp, 0x20($sp)
/* 5E14 */ mtc1   $v0, $f16
/* 5E18 */ addiu  $a0, $zero, -0x64
/* 5E1C */ lw     $at, GOT_ro($gp)
/* 5E20 */ cvt.s.w $f10, $f16
/* 5E24 */ lw     $t9, GOT_func_800155C4($gp)
/* 5E28 */ lwc1   $f8, %lo(ro_63C)($at)
/* 5E2C */ addiu  $a1, $zero, 0x64
/* 5E30 */ mul.s  $f4, $f10, $f8
/* 5E34 */ jalr   $t9
/* 5E38 */ swc1   $f4, 0x94($sp)
/* 5E3C */ lw     $gp, 0x20($sp)
/* 5E40 */ mtc1   $v0, $f18
/* 5E44 */ lui    $t7, 0x108
/* 5E48 */ lw     $at, GOT_ro($gp)
/* 5E4C */ cvt.s.w $f6, $f18
/* 5E50 */ lw     $t9, GOT_func_800155C4($gp)
/* 5E54 */ lwc1   $f16, %lo(ro_640)($at)
/* 5E58 */ ori    $t7, $t7, 0x1010
/* 5E5C */ sw     $t7, 0xB0($sp)
/* 5E60 */ or     $a0, $zero, $zero
/* 5E64 */ mul.s  $f10, $f6, $f16
/* 5E68 */ addiu  $a1, $zero, 0x3
/* 5E6C */ jalr   $t9
/* 5E70 */ swc1   $f10, 0x98($sp)
/* 5E74 */ bnez   $v0, .L5EB8
/* 5E78 */ lw     $gp, 0x20($sp)
/* 5E7C */ lw     $t9, GOT_func_800155C4($gp)
/* 5E80 */ addiu  $a0, $zero, 0x28
/* 5E84 */ addiu  $a1, $zero, 0x50
/* 5E88 */ jalr   $t9
/* 5E8C */ nop
/* 5E90 */ lw     $gp, 0x20($sp)
/* 5E94 */ mtc1   $v0, $f8
/* 5E98 */ addiu  $t3, $zero, 0x8C
/* 5E9C */ lw     $at, GOT_ro($gp)
/* 5EA0 */ cvt.s.w $f4, $f8
/* 5EA4 */ sb     $t3, 0xCC($sp)
/* 5EA8 */ lwc1   $f18, %lo(ro_644)($at)
/* 5EAC */ mul.s  $f6, $f4, $f18
/* 5EB0 */ b      .L5F00
/* 5EB4 */ swc1   $f6, 0xA8($sp)
.L5EB8:
/* 5EB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 5EBC */ addiu  $a0, $zero, 0x28
/* 5EC0 */ addiu  $a1, $zero, 0x50
/* 5EC4 */ jalr   $t9
/* 5EC8 */ nop
/* 5ECC */ lw     $gp, 0x20($sp)
/* 5ED0 */ mtc1   $v0, $f16
/* 5ED4 */ lw     $t1, 0xB0($sp)
/* 5ED8 */ lw     $at, GOT_ro($gp)
/* 5EDC */ cvt.s.w $f10, $f16
/* 5EE0 */ addiu  $t5, $zero, 0xA
/* 5EE4 */ lwc1   $f8, %lo(ro_648)($at)
/* 5EE8 */ lui    $at, 0x10
/* 5EEC */ or     $t2, $t1, $at
/* 5EF0 */ sb     $t5, 0xCC($sp)
/* 5EF4 */ mul.s  $f4, $f10, $f8
/* 5EF8 */ sw     $t2, 0xB0($sp)
/* 5EFC */ swc1   $f4, 0xA8($sp)
.L5F00:
/* 5F00 */ lw     $t9, GOT_func_800155C4($gp)
/* 5F04 */ or     $a0, $zero, $zero
/* 5F08 */ addiu  $a1, $zero, 0xA
/* 5F0C */ jalr   $t9
/* 5F10 */ nop
/* 5F14 */ bnez   $v0, .L5F30
/* 5F18 */ lw     $gp, 0x20($sp)
/* 5F1C */ lw     $t8, 0xDC($sp)
/* 5F20 */ xori   $t0, $t8, 0x4
/* 5F24 */ sw     $t0, 0xDC($sp)
/* 5F28 */ ori    $t6, $t0, 0x1
/* 5F2C */ sw     $t6, 0xDC($sp)
.L5F30:
/* 5F30 */ addiu  $t9, $zero, 0xDC
/* 5F34 */ sw     $t9, 0x74($sp)
/* 5F38 */ ori    $t4, $zero, 0xB1DF
/* 5F3C */ addiu  $t7, $sp, 0x6C
/* 5F40 */ sh     $t4, 0x58($t7)
/* 5F44 */ ori    $t3, $zero, 0x8ACF
/* 5F48 */ addiu  $t5, $sp, 0x6C
/* 5F4C */ sh     $t3, 0x5A($t5)
/* 5F50 */ addiu  $t1, $zero, 0x63BF
/* 5F54 */ addiu  $t2, $sp, 0x6C
/* 5F58 */ sh     $t1, 0x5C($t2)
/* 5F5C */ addiu  $t8, $zero, 0x3CAF
/* 5F60 */ addiu  $t0, $sp, 0x6C
/* 5F64 */ sw     $t8, 0x4C($t0)
/* 5F68 */ addiu  $t9, $sp, 0x6C
/* 5F6C */ addiu  $t6, $zero, 0x30F7
/* 5F70 */ sw     $t6, 0x50($t9)
/* 5F74 */ addiu  $t4, $zero, 0x2710
/* 5F78 */ sw     $t4, 0x54($t7)
/* 5F7C */ addiu  $t3, $zero, 0x20
/* 5F80 */ lui    $t5, 0x10
/* 5F84 */ sw     $t3, 0xB4($sp)
/* 5F88 */ ori    $t5, $t5, 0x20
/* 5F8C */ addiu  $t1, $zero, 0x60
/* 5F90 */ sw     $t5, 0xB4($sp)
/* 5F94 */ b      .LB820
/* 5F98 */ sh     $t1, 0xAE($sp)
.L5F9C:
/* 5F9C */ lw     $t9, GOT_func_800155C4($gp)
/* 5FA0 */ addiu  $a0, $zero, -0x14
/* 5FA4 */ addiu  $a1, $zero, 0x14
/* 5FA8 */ jalr   $t9
/* 5FAC */ nop
/* 5FB0 */ lw     $gp, 0x20($sp)
/* 5FB4 */ mtc1   $v0, $f18
/* 5FB8 */ addiu  $a0, $zero, -0x14
/* 5FBC */ lw     $at, GOT_ro($gp)
/* 5FC0 */ cvt.s.w $f6, $f18
/* 5FC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 5FC8 */ lwc1   $f16, %lo(ro_64C)($at)
/* 5FCC */ addiu  $a1, $zero, 0x14
/* 5FD0 */ mul.s  $f10, $f6, $f16
/* 5FD4 */ jalr   $t9
/* 5FD8 */ swc1   $f10, 0x90($sp)
/* 5FDC */ lw     $gp, 0x20($sp)
/* 5FE0 */ mtc1   $v0, $f8
/* 5FE4 */ addiu  $a0, $zero, -0x32
/* 5FE8 */ lw     $at, GOT_ro($gp)
/* 5FEC */ cvt.s.w $f4, $f8
/* 5FF0 */ lw     $t9, GOT_func_800155C4($gp)
/* 5FF4 */ lwc1   $f18, %lo(ro_650)($at)
/* 5FF8 */ addiu  $a1, $zero, 0x32
/* 5FFC */ mul.s  $f6, $f4, $f18
/* 6000 */ jalr   $t9
/* 6004 */ swc1   $f6, 0x98($sp)
/* 6008 */ mtc1   $v0, $f16
/* 600C */ lw     $gp, 0x20($sp)
/* 6010 */ addiu  $a0, $zero, -0x32
/* 6014 */ cvt.s.w $f10, $f16
/* 6018 */ lw     $t9, GOT_func_800155C4($gp)
/* 601C */ addiu  $a1, $zero, 0x32
/* 6020 */ jalr   $t9
/* 6024 */ swc1   $f10, 0x9C($sp)
/* 6028 */ mtc1   $v0, $f8
/* 602C */ lw     $gp, 0x20($sp)
/* 6030 */ addiu  $a0, $zero, 0x1E
/* 6034 */ cvt.s.w $f4, $f8
/* 6038 */ lw     $t9, GOT_func_800155C4($gp)
/* 603C */ addiu  $a1, $zero, 0x64
/* 6040 */ jalr   $t9
/* 6044 */ swc1   $f4, 0xA4($sp)
/* 6048 */ lw     $gp, 0x20($sp)
/* 604C */ mtc1   $v0, $f18
/* 6050 */ lui    $t0, 0x18
/* 6054 */ lw     $at, GOT_ro($gp)
/* 6058 */ cvt.s.w $f6, $f18
/* 605C */ addiu  $t2, $zero, 0x4B0
/* 6060 */ lwc1   $f16, %lo(ro_654)($at)
/* 6064 */ addiu  $t8, $zero, 0xC8
/* 6068 */ ori    $t0, $t0, 0x100
/* 606C */ addiu  $t6, $zero, 0x62
/* 6070 */ swc1   $f6, 0xA0($sp)
/* 6074 */ sw     $t2, 0x74($sp)
/* 6078 */ sb     $t8, 0xCC($sp)
/* 607C */ sw     $t0, 0xB0($sp)
/* 6080 */ sh     $t6, 0xAE($sp)
/* 6084 */ b      .LB820
/* 6088 */ swc1   $f16, 0xA8($sp)
.L608C:
/* 608C */ lw     $t9, GOT_func_800155C4($gp)
/* 6090 */ or     $a0, $zero, $zero
/* 6094 */ addiu  $a1, $zero, 0x78
/* 6098 */ jalr   $t9
/* 609C */ nop
/* 60A0 */ addiu  $t9, $zero, 0x3C
/* 60A4 */ subu   $t4, $t9, $v0
/* 60A8 */ mtc1   $t4, $f10
/* 60AC */ lui    $at, 0x3E80
/* 60B0 */ mtc1   $at, $f4
/* 60B4 */ cvt.s.w $f8, $f10
/* 60B8 */ lw     $gp, 0x20($sp)
/* 60BC */ lui    $at, 0x4120
/* 60C0 */ mtc1   $at, $f6
/* 60C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 60C8 */ or     $a0, $zero, $zero
/* 60CC */ mul.s  $f18, $f8, $f4
/* 60D0 */ addiu  $a1, $zero, 0x78
/* 60D4 */ swc1   $f6, 0xA0($sp)
/* 60D8 */ jalr   $t9
/* 60DC */ swc1   $f18, 0x9C($sp)
/* 60E0 */ addiu  $t7, $zero, 0x3C
/* 60E4 */ subu   $t3, $t7, $v0
/* 60E8 */ mtc1   $t3, $f16
/* 60EC */ lui    $at, 0x3E80
/* 60F0 */ mtc1   $at, $f8
/* 60F4 */ cvt.s.w $f10, $f16
/* 60F8 */ lw     $gp, 0x20($sp)
/* 60FC */ or     $a0, $zero, $zero
/* 6100 */ addiu  $a1, $zero, 0x50
/* 6104 */ lw     $t9, GOT_func_800155C4($gp)
/* 6108 */ mul.s  $f4, $f10, $f8
/* 610C */ jalr   $t9
/* 6110 */ swc1   $f4, 0xA4($sp)
/* 6114 */ addiu  $t5, $zero, 0x28
/* 6118 */ subu   $t1, $t5, $v0
/* 611C */ mtc1   $t1, $f18
/* 6120 */ lw     $gp, 0x20($sp)
/* 6124 */ or     $a0, $zero, $zero
/* 6128 */ cvt.s.w $f6, $f18
/* 612C */ lw     $at, GOT_ro($gp)
/* 6130 */ lw     $t9, GOT_func_800155C4($gp)
/* 6134 */ addiu  $a1, $zero, 0x50
/* 6138 */ lwc1   $f16, %lo(ro_658)($at)
/* 613C */ mul.s  $f10, $f6, $f16
/* 6140 */ jalr   $t9
/* 6144 */ swc1   $f10, 0x90($sp)
/* 6148 */ addiu  $t2, $zero, 0x28
/* 614C */ subu   $t8, $t2, $v0
/* 6150 */ mtc1   $t8, $f8
/* 6154 */ lw     $gp, 0x20($sp)
/* 6158 */ addiu  $a0, $zero, 0x28
/* 615C */ cvt.s.w $f4, $f8
/* 6160 */ lw     $at, GOT_ro($gp)
/* 6164 */ lw     $t9, GOT_func_800155C4($gp)
/* 6168 */ addiu  $a1, $zero, 0x50
/* 616C */ lwc1   $f18, %lo(ro_65C)($at)
/* 6170 */ mul.s  $f6, $f4, $f18
/* 6174 */ jalr   $t9
/* 6178 */ swc1   $f6, 0x98($sp)
/* 617C */ lw     $gp, 0x20($sp)
/* 6180 */ mtc1   $v0, $f16
/* 6184 */ addiu  $a0, $zero, 0x28
/* 6188 */ lw     $at, GOT_ro($gp)
/* 618C */ cvt.s.w $f10, $f16
/* 6190 */ lw     $t9, GOT_func_800155C4($gp)
/* 6194 */ lwc1   $f8, %lo(ro_660)($at)
/* 6198 */ addiu  $a1, $zero, 0x50
/* 619C */ mul.s  $f4, $f10, $f8
/* 61A0 */ jalr   $t9
/* 61A4 */ swc1   $f4, 0x94($sp)
/* 61A8 */ lw     $gp, 0x20($sp)
/* 61AC */ mtc1   $v0, $f18
/* 61B0 */ lui    $t6, 0x8040
/* 61B4 */ lw     $at, GOT_ro($gp)
/* 61B8 */ cvt.s.w $f6, $f18
/* 61BC */ addiu  $t0, $zero, 0xB4
/* 61C0 */ lwc1   $f16, %lo(ro_664)($at)
/* 61C4 */ ori    $t6, $t6, 0x201
/* 61C8 */ addiu  $t9, $zero, 0x47
/* 61CC */ sw     $t0, 0x74($sp)
/* 61D0 */ mul.s  $f10, $f6, $f16
/* 61D4 */ sb     $zero, 0xCD($sp)
/* 61D8 */ sw     $t6, 0xB0($sp)
/* 61DC */ sh     $t9, 0xAE($sp)
/* 61E0 */ b      .LB820
/* 61E4 */ swc1   $f10, 0xA8($sp)
.L61E8:
/* 61E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 61EC */ lui    $at, 0x42A0
/* 61F0 */ mtc1   $at, $f8
/* 61F4 */ addiu  $a0, $zero, -0xF
/* 61F8 */ addiu  $a1, $zero, 0xF
/* 61FC */ jalr   $t9
/* 6200 */ swc1   $f8, 0xA0($sp)
/* 6204 */ lw     $gp, 0x20($sp)
/* 6208 */ mtc1   $v0, $f16
/* 620C */ addiu  $a0, $zero, 0x5
/* 6210 */ lw     $at, GOT_data($gp)
/* 6214 */ cvt.s.w $f10, $f16
/* 6218 */ lw     $t9, GOT_func_800155C4($gp)
/* 621C */ lwc1   $f4, %lo(data_98)($at)
/* 6220 */ lw     $at, GOT_ro($gp)
/* 6224 */ addiu  $a1, $zero, 0x14
/* 6228 */ lwc1   $f18, %lo(ro_668)($at)
/* 622C */ mul.s  $f6, $f4, $f18
/* 6230 */ nop
/* 6234 */ mul.s  $f8, $f10, $f6
/* 6238 */ jalr   $t9
/* 623C */ swc1   $f8, 0x90($sp)
/* 6240 */ lw     $gp, 0x20($sp)
/* 6244 */ mtc1   $v0, $f4
/* 6248 */ addiu  $a0, $zero, -0xF
/* 624C */ lw     $at, GOT_ro($gp)
/* 6250 */ cvt.s.w $f18, $f4
/* 6254 */ lw     $t9, GOT_func_800155C4($gp)
/* 6258 */ lwc1   $f16, %lo(ro_66C)($at)
/* 625C */ addiu  $a1, $zero, 0xF
/* 6260 */ mul.s  $f10, $f18, $f16
/* 6264 */ jalr   $t9
/* 6268 */ swc1   $f10, 0x94($sp)
/* 626C */ lw     $gp, 0x20($sp)
/* 6270 */ mtc1   $v0, $f18
/* 6274 */ or     $a0, $zero, $zero
/* 6278 */ lw     $at, GOT_data($gp)
/* 627C */ cvt.s.w $f16, $f18
/* 6280 */ lw     $t9, GOT_func_800155C4($gp)
/* 6284 */ lwc1   $f6, %lo(data_98)($at)
/* 6288 */ lw     $at, GOT_ro($gp)
/* 628C */ addiu  $a1, $zero, 0xA
/* 6290 */ lwc1   $f8, %lo(ro_670)($at)
/* 6294 */ mul.s  $f4, $f6, $f8
/* 6298 */ nop
/* 629C */ mul.s  $f10, $f16, $f4
/* 62A0 */ jalr   $t9
/* 62A4 */ swc1   $f10, 0x98($sp)
/* 62A8 */ lw     $gp, 0x20($sp)
/* 62AC */ mtc1   $v0, $f6
/* 62B0 */ lui    $t3, 0x58
/* 62B4 */ lw     $at, GOT_ro($gp)
/* 62B8 */ cvt.s.w $f8, $f6
/* 62BC */ addiu  $t4, $zero, 0xFF
/* 62C0 */ lwc1   $f18, %lo(ro_674)($at)
/* 62C4 */ lw     $at, GOT_ro($gp)
/* 62C8 */ addiu  $t7, $zero, 0xF
/* 62CC */ ori    $t3, $t3, 0x8008
/* 62D0 */ mul.s  $f16, $f8, $f18
/* 62D4 */ lwc1   $f4, %lo(ro_678)($at)
/* 62D8 */ lui    $t5, 0x1
/* 62DC */ addiu  $t1, $zero, 0x23B
/* 62E0 */ addiu  $t2, $zero, 0x4
/* 62E4 */ sb     $t4, 0xCC($sp)
/* 62E8 */ sb     $t7, 0xCD($sp)
/* 62EC */ add.s  $f10, $f16, $f4
/* 62F0 */ sw     $t3, 0xB0($sp)
/* 62F4 */ sw     $t5, 0xB4($sp)
/* 62F8 */ sh     $t1, 0xAE($sp)
/* 62FC */ swc1   $f10, 0xA8($sp)
/* 6300 */ b      .LB820
/* 6304 */ sw     $t2, 0x70($sp)
.L6308:
/* 6308 */ lw     $t9, GOT_func_800155C4($gp)
/* 630C */ addiu  $a0, $zero, 0xA
/* 6310 */ addiu  $a1, $zero, 0x14
/* 6314 */ jalr   $t9
/* 6318 */ nop
/* 631C */ lw     $gp, 0x20($sp)
/* 6320 */ mtc1   $v0, $f6
/* 6324 */ or     $a0, $zero, $zero
/* 6328 */ lw     $at, GOT_ro($gp)
/* 632C */ cvt.s.w $f8, $f6
/* 6330 */ lw     $t9, GOT_func_800155C4($gp)
/* 6334 */ lwc1   $f18, %lo(ro_67C)($at)
/* 6338 */ addiu  $a1, $zero, 0xA
/* 633C */ mul.s  $f16, $f8, $f18
/* 6340 */ jalr   $t9
/* 6344 */ swc1   $f16, 0x94($sp)
/* 6348 */ lw     $gp, 0x20($sp)
/* 634C */ mtc1   $v0, $f4
/* 6350 */ lui    $t9, 0xA10
/* 6354 */ lw     $at, GOT_ro($gp)
/* 6358 */ cvt.s.w $f10, $f4
/* 635C */ addiu  $t8, $zero, 0x3C
/* 6360 */ lwc1   $f6, %lo(ro_680)($at)
/* 6364 */ lw     $at, GOT_ro($gp)
/* 6368 */ addiu  $t0, $zero, 0xCD
/* 636C */ addiu  $t6, $zero, 0x6
/* 6370 */ mul.s  $f8, $f10, $f6
/* 6374 */ lwc1   $f18, %lo(ro_684)($at)
/* 6378 */ ori    $t9, $t9, 0x200
/* 637C */ addiu  $t4, $zero, 0x47
/* 6380 */ sw     $t8, 0x74($sp)
/* 6384 */ sb     $t0, 0xCC($sp)
/* 6388 */ sb     $t6, 0xCD($sp)
/* 638C */ add.s  $f16, $f8, $f18
/* 6390 */ sw     $t9, 0xB0($sp)
/* 6394 */ sh     $t4, 0xAE($sp)
/* 6398 */ b      .LB820
/* 639C */ swc1   $f16, 0xA8($sp)
.L63A0:
/* 63A0 */ lw     $t7, 0xD8($sp)
/* 63A4 */ bnez   $t7, .L63B4
/* 63A8 */ nop
/* 63AC */ b      .LB904
/* 63B0 */ addiu  $v0, $zero, -0x1
.L63B4:
/* 63B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 63B8 */ addiu  $a0, $zero, 0x14
/* 63BC */ addiu  $a1, $zero, 0x3C
/* 63C0 */ jalr   $t9
/* 63C4 */ nop
/* 63C8 */ lw     $gp, 0x20($sp)
/* 63CC */ mtc1   $v0, $f4
/* 63D0 */ lw     $t8, 0xD8($sp)
/* 63D4 */ lw     $at, GOT_ro($gp)
/* 63D8 */ cvt.s.w $f10, $f4
/* 63DC */ lui    $t2, 0x910
/* 63E0 */ lwc1   $f6, %lo(ro_688)($at)
/* 63E4 */ lw     $at, GOT_ro($gp)
/* 63E8 */ addiu  $t3, $zero, 0x23
/* 63EC */ addiu  $t5, $zero, 0x96
/* 63F0 */ mul.s  $f8, $f10, $f6
/* 63F4 */ lwc1   $f18, %lo(ro_68C)($at)
/* 63F8 */ addiu  $t1, $zero, 0x14
/* 63FC */ ori    $t2, $t2, 0x110
/* 6400 */ sw     $t3, 0x74($sp)
/* 6404 */ sb     $t5, 0xCC($sp)
/* 6408 */ sb     $t1, 0xCD($sp)
/* 640C */ swc1   $f8, 0xA0($sp)
/* 6410 */ sw     $t2, 0xB0($sp)
/* 6414 */ swc1   $f18, 0xA8($sp)
/* 6418 */ lh     $t0, 0x4($t8)
/* 641C */ b      .LB820
/* 6420 */ sh     $t0, 0xAE($sp)
.L6424:
/* 6424 */ lw     $t6, 0xD8($sp)
/* 6428 */ bnez   $t6, .L6438
/* 642C */ nop
/* 6430 */ b      .LB904
/* 6434 */ addiu  $v0, $zero, -0x1
.L6438:
/* 6438 */ lw     $t9, GOT_func_800155C4($gp)
/* 643C */ addiu  $a0, $zero, -0x1E
/* 6440 */ addiu  $a1, $zero, 0x1E
/* 6444 */ jalr   $t9
/* 6448 */ nop
/* 644C */ lw     $gp, 0x20($sp)
/* 6450 */ mtc1   $v0, $f16
/* 6454 */ addiu  $a0, $zero, -0x1E
/* 6458 */ lw     $at, GOT_ro($gp)
/* 645C */ cvt.s.w $f4, $f16
/* 6460 */ lw     $t9, GOT_func_800155C4($gp)
/* 6464 */ lwc1   $f10, %lo(ro_690)($at)
/* 6468 */ addiu  $a1, $zero, 0x1E
/* 646C */ mul.s  $f6, $f4, $f10
/* 6470 */ jalr   $t9
/* 6474 */ swc1   $f6, 0x9C($sp)
/* 6478 */ lw     $gp, 0x20($sp)
/* 647C */ mtc1   $v0, $f8
/* 6480 */ addiu  $a0, $zero, -0x1E
/* 6484 */ lw     $at, GOT_ro($gp)
/* 6488 */ cvt.s.w $f18, $f8
/* 648C */ lw     $t9, GOT_func_800155C4($gp)
/* 6490 */ lwc1   $f16, %lo(ro_694)($at)
/* 6494 */ addiu  $a1, $zero, 0x1E
/* 6498 */ mul.s  $f4, $f18, $f16
/* 649C */ jalr   $t9
/* 64A0 */ swc1   $f4, 0xA0($sp)
/* 64A4 */ lw     $gp, 0x20($sp)
/* 64A8 */ mtc1   $v0, $f10
/* 64AC */ addiu  $a0, $zero, 0xF
/* 64B0 */ lw     $at, GOT_ro($gp)
/* 64B4 */ cvt.s.w $f6, $f10
/* 64B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 64BC */ lwc1   $f8, %lo(ro_698)($at)
/* 64C0 */ addiu  $a1, $zero, 0x23
/* 64C4 */ mul.s  $f18, $f6, $f8
/* 64C8 */ jalr   $t9
/* 64CC */ swc1   $f18, 0xA4($sp)
/* 64D0 */ lw     $gp, 0x20($sp)
/* 64D4 */ mtc1   $v0, $f16
/* 64D8 */ addiu  $a0, $zero, 0x64
/* 64DC */ lw     $at, GOT_ro($gp)
/* 64E0 */ cvt.s.w $f4, $f16
/* 64E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 64E8 */ lwc1   $f10, %lo(ro_69C)($at)
/* 64EC */ addiu  $a1, $zero, 0x96
/* 64F0 */ mul.s  $f6, $f4, $f10
/* 64F4 */ jalr   $t9
/* 64F8 */ swc1   $f6, 0x94($sp)
/* 64FC */ lw     $gp, 0x20($sp)
/* 6500 */ mtc1   $v0, $f8
/* 6504 */ addiu  $a0, $zero, 0x32
/* 6508 */ lw     $at, GOT_ro($gp)
/* 650C */ cvt.s.w $f18, $f8
/* 6510 */ lw     $t9, GOT_func_800155C4($gp)
/* 6514 */ lwc1   $f16, %lo(ro_6A0)($at)
/* 6518 */ addiu  $a1, $zero, 0x50
/* 651C */ mul.s  $f4, $f18, $f16
/* 6520 */ jalr   $t9
/* 6524 */ swc1   $f4, 0xA8($sp)
/* 6528 */ lw     $gp, 0x20($sp)
/* 652C */ sw     $v0, 0x74($sp)
/* 6530 */ addiu  $a0, $zero, 0xA
/* 6534 */ lw     $t9, GOT_func_800155C4($gp)
/* 6538 */ addiu  $a1, $zero, 0x1E
/* 653C */ jalr   $t9
/* 6540 */ nop
/* 6544 */ lw     $t4, 0xD8($sp)
/* 6548 */ lui    $t9, 0x10
/* 654C */ ori    $t9, $t9, 0x218
/* 6550 */ sb     $v0, 0xCD($sp)
/* 6554 */ sw     $t9, 0xB0($sp)
/* 6558 */ lh     $t7, 0x4($t4)
/* 655C */ addiu  $at, $zero, 0x4C
/* 6560 */ lw     $gp, 0x20($sp)
/* 6564 */ sh     $t7, 0xAE($sp)
/* 6568 */ lh     $t3, 0x4($t4)
/* 656C */ bne    $t3, $at, .LB820
/* 6570 */ addiu  $t5, $zero, 0x6400
/* 6574 */ addiu  $t1, $sp, 0x6C
/* 6578 */ sh     $t5, 0x58($t1)
/* 657C */ addiu  $t2, $zero, 0x3200
/* 6580 */ addiu  $t8, $sp, 0x6C
/* 6584 */ sh     $t2, 0x5A($t8)
/* 6588 */ ori    $t0, $zero, 0xA000
/* 658C */ addiu  $t6, $sp, 0x6C
/* 6590 */ sh     $t0, 0x5C($t6)
/* 6594 */ addiu  $t9, $zero, 0x1F4
/* 6598 */ addiu  $t7, $sp, 0x6C
/* 659C */ sw     $t9, 0x4C($t7)
/* 65A0 */ addiu  $t4, $sp, 0x6C
/* 65A4 */ sw     $zero, 0x50($t4)
/* 65A8 */ addiu  $t5, $sp, 0x6C
/* 65AC */ addiu  $t3, $zero, 0x3E8
/* 65B0 */ sw     $t3, 0x54($t5)
/* 65B4 */ addiu  $t1, $zero, 0x20
/* 65B8 */ b      .LB820
/* 65BC */ sw     $t1, 0xB4($sp)
.L65C0:
/* 65C0 */ lw     $t2, 0xD8($sp)
/* 65C4 */ bnez   $t2, .L65D4
/* 65C8 */ nop
/* 65CC */ b      .LB904
/* 65D0 */ addiu  $v0, $zero, -0x1
.L65D4:
/* 65D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 65D8 */ addiu  $a0, $zero, -0x1E
/* 65DC */ addiu  $a1, $zero, 0x1E
/* 65E0 */ jalr   $t9
/* 65E4 */ nop
/* 65E8 */ lw     $gp, 0x20($sp)
/* 65EC */ mtc1   $v0, $f10
/* 65F0 */ addiu  $a0, $zero, -0x1E
/* 65F4 */ lw     $at, GOT_ro($gp)
/* 65F8 */ cvt.s.w $f6, $f10
/* 65FC */ lw     $t9, GOT_func_800155C4($gp)
/* 6600 */ lwc1   $f8, %lo(ro_6A4)($at)
/* 6604 */ addiu  $a1, $zero, 0x1E
/* 6608 */ mul.s  $f18, $f6, $f8
/* 660C */ jalr   $t9
/* 6610 */ swc1   $f18, 0x9C($sp)
/* 6614 */ lw     $gp, 0x20($sp)
/* 6618 */ mtc1   $v0, $f16
/* 661C */ addiu  $a0, $zero, -0x1E
/* 6620 */ lw     $at, GOT_ro($gp)
/* 6624 */ cvt.s.w $f4, $f16
/* 6628 */ lw     $t9, GOT_func_800155C4($gp)
/* 662C */ lwc1   $f10, %lo(ro_6A8)($at)
/* 6630 */ addiu  $a1, $zero, 0x1E
/* 6634 */ mul.s  $f6, $f4, $f10
/* 6638 */ jalr   $t9
/* 663C */ swc1   $f6, 0xA0($sp)
/* 6640 */ lw     $gp, 0x20($sp)
/* 6644 */ mtc1   $v0, $f8
/* 6648 */ addiu  $a0, $zero, -0x28
/* 664C */ lw     $at, GOT_ro($gp)
/* 6650 */ cvt.s.w $f18, $f8
/* 6654 */ lw     $t9, GOT_func_800155C4($gp)
/* 6658 */ lwc1   $f16, %lo(ro_6AC)($at)
/* 665C */ addiu  $a1, $zero, 0x28
/* 6660 */ mul.s  $f4, $f18, $f16
/* 6664 */ jalr   $t9
/* 6668 */ swc1   $f4, 0xA4($sp)
/* 666C */ lw     $gp, 0x20($sp)
/* 6670 */ mtc1   $v0, $f10
/* 6674 */ addiu  $a0, $zero, 0xA
/* 6678 */ lw     $at, GOT_ro($gp)
/* 667C */ cvt.s.w $f6, $f10
/* 6680 */ lw     $t9, GOT_func_800155C4($gp)
/* 6684 */ lwc1   $f8, %lo(ro_6B0)($at)
/* 6688 */ addiu  $a1, $zero, 0x28
/* 668C */ mul.s  $f18, $f6, $f8
/* 6690 */ jalr   $t9
/* 6694 */ swc1   $f18, 0x90($sp)
/* 6698 */ lw     $gp, 0x20($sp)
/* 669C */ mtc1   $v0, $f16
/* 66A0 */ addiu  $a0, $zero, -0x28
/* 66A4 */ lw     $at, GOT_ro($gp)
/* 66A8 */ cvt.s.w $f4, $f16
/* 66AC */ lw     $t9, GOT_func_800155C4($gp)
/* 66B0 */ lwc1   $f10, %lo(ro_6B4)($at)
/* 66B4 */ addiu  $a1, $zero, 0x28
/* 66B8 */ mul.s  $f6, $f4, $f10
/* 66BC */ jalr   $t9
/* 66C0 */ swc1   $f6, 0x94($sp)
/* 66C4 */ lw     $gp, 0x20($sp)
/* 66C8 */ mtc1   $v0, $f8
/* 66CC */ addiu  $a0, $zero, 0x14
/* 66D0 */ lw     $at, GOT_ro($gp)
/* 66D4 */ cvt.s.w $f18, $f8
/* 66D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 66DC */ lwc1   $f16, %lo(ro_6B8)($at)
/* 66E0 */ lw     $at, GOT_ro($gp)
/* 66E4 */ addiu  $a1, $zero, 0x32
/* 66E8 */ mul.s  $f4, $f18, $f16
/* 66EC */ lwc1   $f10, %lo(ro_6BC)($at)
/* 66F0 */ swc1   $f10, 0xA8($sp)
/* 66F4 */ jalr   $t9
/* 66F8 */ swc1   $f4, 0x98($sp)
/* 66FC */ lw     $t6, 0xD8($sp)
/* 6700 */ addiu  $t8, $zero, 0x1E
/* 6704 */ addiu  $t0, $zero, 0x511
/* 6708 */ sw     $v0, 0x74($sp)
/* 670C */ sb     $t8, 0xCD($sp)
/* 6710 */ sw     $t0, 0xB0($sp)
/* 6714 */ lh     $t9, 0x4($t6)
/* 6718 */ lw     $gp, 0x20($sp)
/* 671C */ b      .LB820
/* 6720 */ sh     $t9, 0xAE($sp)
.L6724:
/* 6724 */ lw     $t9, GOT_func_800155C4($gp)
/* 6728 */ or     $a0, $zero, $zero
/* 672C */ addiu  $a1, $zero, 0xA
/* 6730 */ jalr   $t9
/* 6734 */ nop
/* 6738 */ lw     $gp, 0x20($sp)
/* 673C */ mtc1   $v0, $f6
/* 6740 */ lui    $at, 0x42F0
/* 6744 */ mtc1   $at, $f18
/* 6748 */ cvt.s.w $f8, $f6
/* 674C */ lw     $at, GOT_ro($gp)
/* 6750 */ lui    $t4, 0x810
/* 6754 */ addiu  $t7, $zero, 0x50
/* 6758 */ lwc1   $f4, %lo(ro_6C0)($at)
/* 675C */ lw     $at, GOT_ro($gp)
/* 6760 */ add.s  $f16, $f8, $f18
/* 6764 */ ori    $t4, $t4, 0x208
/* 6768 */ lwc1   $f10, %lo(ro_6C4)($at)
/* 676C */ addiu  $t3, $zero, 0x91
/* 6770 */ swc1   $f16, 0xA0($sp)
/* 6774 */ sw     $t7, 0x74($sp)
/* 6778 */ sb     $zero, 0xCD($sp)
/* 677C */ sw     $t4, 0xB0($sp)
/* 6780 */ sh     $t3, 0xAE($sp)
/* 6784 */ swc1   $f4, 0x94($sp)
/* 6788 */ b      .LB820
/* 678C */ swc1   $f10, 0xA8($sp)
.L6790:
/* 6790 */ lw     $at, GOT_ro($gp)
/* 6794 */ lh     $s0, 0x7C($sp)
/* 6798 */ lui    $t2, 0x40
/* 679C */ lwc1   $f6, %lo(ro_6C8)($at)
/* 67A0 */ addiu  $t5, $zero, 0x64
/* 67A4 */ addiu  $t1, $zero, 0x37
/* 67A8 */ ori    $t2, $t2, 0x100
/* 67AC */ sw     $t5, 0x74($sp)
/* 67B0 */ sb     $t1, 0xCC($sp)
/* 67B4 */ sw     $t2, 0xB0($sp)
/* 67B8 */ beqz   $s0, .L67DC
/* 67BC */ swc1   $f6, 0xA8($sp)
/* 67C0 */ addiu  $at, $zero, 0x1
/* 67C4 */ beq    $s0, $at, .L67E8
/* 67C8 */ addiu  $at, $zero, 0x2
/* 67CC */ beql   $s0, $at, .L67F8
/* 67D0 */ addiu  $t6, $zero, 0x15D
/* 67D4 */ b      .L6804
/* 67D8 */ addiu  $t9, $zero, 0x15E
.L67DC:
/* 67DC */ addiu  $t8, $zero, 0x15E
/* 67E0 */ b      .L6808
/* 67E4 */ sh     $t8, 0xAE($sp)
.L67E8:
/* 67E8 */ addiu  $t0, $zero, 0x15F
/* 67EC */ b      .L6808
/* 67F0 */ sh     $t0, 0xAE($sp)
/* 67F4 */ addiu  $t6, $zero, 0x15D
.L67F8:
/* 67F8 */ b      .L6808
/* 67FC */ sh     $t6, 0xAE($sp)
/* 6800 */ addiu  $t9, $zero, 0x15E
.L6804:
/* 6804 */ sh     $t9, 0xAE($sp)
.L6808:
/* 6808 */ b      .LB820
/* 680C */ sh     $zero, 0x7C($sp)
.L6810:
/* 6810 */ lw     $t9, GOT_func_800155C4($gp)
/* 6814 */ addiu  $a0, $zero, -0x1E
/* 6818 */ addiu  $a1, $zero, 0x1E
/* 681C */ jalr   $t9
/* 6820 */ nop
/* 6824 */ mtc1   $v0, $f8
/* 6828 */ lw     $gp, 0x20($sp)
/* 682C */ addiu  $a0, $zero, -0x1E
/* 6830 */ cvt.s.w $f18, $f8
/* 6834 */ lw     $at, GOT_ro($gp)
/* 6838 */ lw     $t9, GOT_func_800155C4($gp)
/* 683C */ addiu  $a1, $zero, 0x1E
/* 6840 */ ldc1   $f4, %lo(ro_6D0)($at)
/* 6844 */ cvt.d.s $f16, $f18
/* 6848 */ mul.d  $f10, $f16, $f4
/* 684C */ cvt.s.d $f6, $f10
/* 6850 */ jalr   $t9
/* 6854 */ swc1   $f6, 0x90($sp)
/* 6858 */ mtc1   $v0, $f8
/* 685C */ lw     $gp, 0x20($sp)
/* 6860 */ lui    $t3, 0x41
/* 6864 */ cvt.s.w $f18, $f8
/* 6868 */ lw     $at, GOT_ro($gp)
/* 686C */ addiu  $t7, $zero, 0x12C
/* 6870 */ addiu  $t4, $zero, 0x7D
/* 6874 */ ldc1   $f4, %lo(ro_6D8)($at)
/* 6878 */ lw     $at, GOT_ro($gp)
/* 687C */ cvt.d.s $f16, $f18
/* 6880 */ ori    $t3, $t3, 0x1C
/* 6884 */ mul.d  $f10, $f16, $f4
/* 6888 */ lwc1   $f8, %lo(ro_6E0)($at)
/* 688C */ addiu  $t5, $zero, 0x65
/* 6890 */ sw     $t7, 0x74($sp)
/* 6894 */ sb     $zero, 0xCD($sp)
/* 6898 */ sw     $t4, 0x70($sp)
/* 689C */ sw     $t3, 0xB0($sp)
/* 68A0 */ sh     $t5, 0xAE($sp)
/* 68A4 */ cvt.s.d $f6, $f10
/* 68A8 */ swc1   $f8, 0xA8($sp)
/* 68AC */ b      .LB820
/* 68B0 */ swc1   $f6, 0x98($sp)
.L68B4:
/* 68B4 */ lw     $at, GOT_ro($gp)
/* 68B8 */ mtc1   $zero, $f18
/* 68BC */ lui    $t8, 0x40
/* 68C0 */ lwc1   $f16, %lo(ro_6E4)($at)
/* 68C4 */ addiu  $t1, $zero, 0x14
/* 68C8 */ addiu  $t2, $zero, 0x32
/* 68CC */ ori    $t8, $t8, 0x100
/* 68D0 */ addiu  $t0, $zero, 0x65
/* 68D4 */ sw     $t1, 0x74($sp)
/* 68D8 */ sb     $zero, 0xCD($sp)
/* 68DC */ sb     $t2, 0xCC($sp)
/* 68E0 */ sw     $t8, 0xB0($sp)
/* 68E4 */ sh     $t0, 0xAE($sp)
/* 68E8 */ swc1   $f18, 0xA0($sp)
/* 68EC */ b      .LB820
/* 68F0 */ swc1   $f16, 0xA8($sp)
.L68F4:
/* 68F4 */ lui    $t9, 0x40
/* 68F8 */ ori    $t9, $t9, 0x100
/* 68FC */ sw     $t9, 0xB0($sp)
/* 6900 */ lw     $t9, GOT_func_800155C4($gp)
/* 6904 */ addiu  $t6, $zero, 0x32
/* 6908 */ sw     $t6, 0x74($sp)
/* 690C */ addiu  $a0, $zero, -0x4
/* 6910 */ jalr   $t9
/* 6914 */ addiu  $a1, $zero, 0x4
/* 6918 */ lw     $gp, 0x20($sp)
/* 691C */ mtc1   $v0, $f4
/* 6920 */ addiu  $a0, $zero, -0x4
/* 6924 */ lw     $at, GOT_ro($gp)
/* 6928 */ cvt.s.w $f10, $f4
/* 692C */ lw     $t9, GOT_func_800155C4($gp)
/* 6930 */ lwc1   $f6, %lo(ro_6E8)($at)
/* 6934 */ addiu  $a1, $zero, 0x4
/* 6938 */ mul.s  $f8, $f10, $f6
/* 693C */ jalr   $t9
/* 6940 */ swc1   $f8, 0x90($sp)
/* 6944 */ lw     $gp, 0x20($sp)
/* 6948 */ mtc1   $v0, $f18
/* 694C */ addiu  $a0, $zero, 0x28
/* 6950 */ lw     $at, GOT_ro($gp)
/* 6954 */ cvt.s.w $f16, $f18
/* 6958 */ lw     $t9, GOT_func_800155C4($gp)
/* 695C */ lwc1   $f4, %lo(ro_6EC)($at)
/* 6960 */ addiu  $a1, $zero, 0x50
/* 6964 */ mul.s  $f10, $f16, $f4
/* 6968 */ jalr   $t9
/* 696C */ swc1   $f10, 0x98($sp)
/* 6970 */ lw     $gp, 0x20($sp)
/* 6974 */ mtc1   $v0, $f6
/* 6978 */ addiu  $a0, $zero, 0x28
/* 697C */ lw     $at, GOT_ro($gp)
/* 6980 */ cvt.s.w $f8, $f6
/* 6984 */ lw     $t9, GOT_func_800155C4($gp)
/* 6988 */ lwc1   $f18, %lo(ro_6F0)($at)
/* 698C */ addiu  $a1, $zero, 0x50
/* 6990 */ mul.s  $f16, $f8, $f18
/* 6994 */ jalr   $t9
/* 6998 */ swc1   $f16, 0x94($sp)
/* 699C */ lw     $gp, 0x20($sp)
/* 69A0 */ mtc1   $v0, $f4
/* 69A4 */ lh     $s0, 0x7C($sp)
/* 69A8 */ lw     $at, GOT_ro($gp)
/* 69AC */ cvt.s.w $f10, $f4
/* 69B0 */ lwc1   $f6, %lo(ro_6F4)($at)
/* 69B4 */ mul.s  $f8, $f10, $f6
/* 69B8 */ beqz   $s0, .L69DC
/* 69BC */ swc1   $f8, 0xA8($sp)
/* 69C0 */ addiu  $at, $zero, 0x1
/* 69C4 */ beq    $s0, $at, .L69E8
/* 69C8 */ addiu  $at, $zero, 0x2
/* 69CC */ beql   $s0, $at, .L69F8
/* 69D0 */ addiu  $t3, $zero, 0xDF
/* 69D4 */ b      .L6A04
/* 69D8 */ addiu  $t5, $zero, 0xDF
.L69DC:
/* 69DC */ addiu  $t7, $zero, 0xDD
/* 69E0 */ b      .L6A08
/* 69E4 */ sh     $t7, 0xAE($sp)
.L69E8:
/* 69E8 */ addiu  $t4, $zero, 0x160
/* 69EC */ b      .L6A08
/* 69F0 */ sh     $t4, 0xAE($sp)
/* 69F4 */ addiu  $t3, $zero, 0xDF
.L69F8:
/* 69F8 */ b      .L6A08
/* 69FC */ sh     $t3, 0xAE($sp)
/* 6A00 */ addiu  $t5, $zero, 0xDF
.L6A04:
/* 6A04 */ sh     $t5, 0xAE($sp)
.L6A08:
/* 6A08 */ b      .LB820
/* 6A0C */ sh     $zero, 0x7C($sp)
.L6A10:
/* 6A10 */ lw     $t9, GOT_func_800155C4($gp)
/* 6A14 */ lui    $t2, 0x8040
/* 6A18 */ addiu  $t1, $zero, 0x12C
/* 6A1C */ ori    $t2, $t2, 0x500
/* 6A20 */ sw     $t1, 0x74($sp)
/* 6A24 */ sw     $t2, 0xB0($sp)
/* 6A28 */ addiu  $a0, $zero, -0x4
/* 6A2C */ jalr   $t9
/* 6A30 */ addiu  $a1, $zero, 0x4
/* 6A34 */ lw     $gp, 0x20($sp)
/* 6A38 */ mtc1   $v0, $f18
/* 6A3C */ addiu  $a0, $zero, -0x4
/* 6A40 */ lw     $at, GOT_ro($gp)
/* 6A44 */ cvt.s.w $f16, $f18
/* 6A48 */ lw     $t9, GOT_func_800155C4($gp)
/* 6A4C */ lwc1   $f4, %lo(ro_6F8)($at)
/* 6A50 */ addiu  $a1, $zero, 0x4
/* 6A54 */ mul.s  $f10, $f16, $f4
/* 6A58 */ jalr   $t9
/* 6A5C */ swc1   $f10, 0x90($sp)
/* 6A60 */ lw     $gp, 0x20($sp)
/* 6A64 */ mtc1   $v0, $f6
/* 6A68 */ addiu  $a0, $zero, 0x28
/* 6A6C */ lw     $at, GOT_ro($gp)
/* 6A70 */ cvt.s.w $f8, $f6
/* 6A74 */ lw     $t9, GOT_func_800155C4($gp)
/* 6A78 */ lwc1   $f18, %lo(ro_6FC)($at)
/* 6A7C */ addiu  $a1, $zero, 0x50
/* 6A80 */ mul.s  $f16, $f8, $f18
/* 6A84 */ jalr   $t9
/* 6A88 */ swc1   $f16, 0x98($sp)
/* 6A8C */ lw     $gp, 0x20($sp)
/* 6A90 */ mtc1   $v0, $f4
/* 6A94 */ addiu  $a0, $zero, 0x28
/* 6A98 */ lw     $at, GOT_ro($gp)
/* 6A9C */ cvt.s.w $f10, $f4
/* 6AA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 6AA4 */ lwc1   $f6, %lo(ro_700)($at)
/* 6AA8 */ addiu  $a1, $zero, 0x50
/* 6AAC */ mul.s  $f8, $f10, $f6
/* 6AB0 */ jalr   $t9
/* 6AB4 */ swc1   $f8, 0x94($sp)
/* 6AB8 */ lw     $gp, 0x20($sp)
/* 6ABC */ mtc1   $v0, $f18
/* 6AC0 */ lh     $s0, 0x7C($sp)
/* 6AC4 */ lw     $at, GOT_ro($gp)
/* 6AC8 */ cvt.s.w $f16, $f18
/* 6ACC */ lwc1   $f4, %lo(ro_704)($at)
/* 6AD0 */ mul.s  $f10, $f16, $f4
/* 6AD4 */ beqz   $s0, .L6AF8
/* 6AD8 */ swc1   $f10, 0xA8($sp)
/* 6ADC */ addiu  $at, $zero, 0x1
/* 6AE0 */ beq    $s0, $at, .L6B04
/* 6AE4 */ addiu  $at, $zero, 0x2
/* 6AE8 */ beql   $s0, $at, .L6B14
/* 6AEC */ addiu  $t6, $zero, 0xDF
/* 6AF0 */ b      .L6B20
/* 6AF4 */ addiu  $t9, $zero, 0xDF
.L6AF8:
/* 6AF8 */ addiu  $t8, $zero, 0xDD
/* 6AFC */ b      .L6B24
/* 6B00 */ sh     $t8, 0xAE($sp)
.L6B04:
/* 6B04 */ addiu  $t0, $zero, 0x160
/* 6B08 */ b      .L6B24
/* 6B0C */ sh     $t0, 0xAE($sp)
/* 6B10 */ addiu  $t6, $zero, 0xDF
.L6B14:
/* 6B14 */ b      .L6B24
/* 6B18 */ sh     $t6, 0xAE($sp)
/* 6B1C */ addiu  $t9, $zero, 0xDF
.L6B20:
/* 6B20 */ sh     $t9, 0xAE($sp)
.L6B24:
/* 6B24 */ b      .LB820
/* 6B28 */ sh     $zero, 0x7C($sp)
.L6B2C:
/* 6B2C */ lw     $at, GOT_ro($gp)
/* 6B30 */ lui    $t3, 0x40
/* 6B34 */ addiu  $t7, $zero, 0x2
/* 6B38 */ lwc1   $f6, %lo(ro_708)($at)
/* 6B3C */ addiu  $t4, $zero, 0x32
/* 6B40 */ ori    $t3, $t3, 0x110
/* 6B44 */ addiu  $t5, $zero, 0xDF
/* 6B48 */ sw     $t7, 0x74($sp)
/* 6B4C */ sb     $zero, 0xCD($sp)
/* 6B50 */ sb     $t4, 0xCC($sp)
/* 6B54 */ sw     $t3, 0xB0($sp)
/* 6B58 */ sh     $t5, 0xAE($sp)
/* 6B5C */ b      .LB820
/* 6B60 */ swc1   $f6, 0xA8($sp)
.L6B64:
/* 6B64 */ lw     $t9, GOT_func_800155C4($gp)
/* 6B68 */ addiu  $a0, $zero, -0xA0
/* 6B6C */ addiu  $a1, $zero, 0xA0
/* 6B70 */ jalr   $t9
/* 6B74 */ nop
/* 6B78 */ mtc1   $v0, $f8
/* 6B7C */ lw     $gp, 0x20($sp)
/* 6B80 */ addiu  $a0, $zero, -0x32
/* 6B84 */ cvt.s.w $f18, $f8
/* 6B88 */ lw     $t9, GOT_func_800155C4($gp)
/* 6B8C */ addiu  $a1, $zero, 0xFA
/* 6B90 */ jalr   $t9
/* 6B94 */ swc1   $f18, 0x9C($sp)
/* 6B98 */ mtc1   $v0, $f16
/* 6B9C */ lw     $gp, 0x20($sp)
/* 6BA0 */ addiu  $a0, $zero, -0xA0
/* 6BA4 */ cvt.s.w $f4, $f16
/* 6BA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 6BAC */ addiu  $a1, $zero, 0xA0
/* 6BB0 */ jalr   $t9
/* 6BB4 */ swc1   $f4, 0xA0($sp)
/* 6BB8 */ lw     $gp, 0x20($sp)
/* 6BBC */ mtc1   $v0, $f10
/* 6BC0 */ lui    $t8, 0x8000
/* 6BC4 */ lw     $at, GOT_ro($gp)
/* 6BC8 */ cvt.s.w $f6, $f10
/* 6BCC */ addiu  $t1, $zero, 0xC8
/* 6BD0 */ lwc1   $f8, %lo(ro_70C)($at)
/* 6BD4 */ addiu  $t2, $zero, 0x10
/* 6BD8 */ ori    $t8, $t8, 0x108
/* 6BDC */ addiu  $t0, $zero, 0x165
/* 6BE0 */ addiu  $t6, $zero, 0x7D
/* 6BE4 */ swc1   $f6, 0x9C($sp)
/* 6BE8 */ sw     $t1, 0x74($sp)
/* 6BEC */ sb     $t2, 0xCD($sp)
/* 6BF0 */ sw     $t8, 0xB0($sp)
/* 6BF4 */ sh     $t0, 0xAE($sp)
/* 6BF8 */ sw     $t6, 0x70($sp)
/* 6BFC */ b      .LB820
/* 6C00 */ swc1   $f8, 0xA8($sp)
.L6C04:
/* 6C04 */ lw     $t9, GOT_func_800155C4($gp)
/* 6C08 */ addiu  $a0, $zero, -0xA0
/* 6C0C */ addiu  $a1, $zero, 0xA0
/* 6C10 */ jalr   $t9
/* 6C14 */ nop
/* 6C18 */ mtc1   $v0, $f18
/* 6C1C */ lw     $gp, 0x20($sp)
/* 6C20 */ addiu  $a0, $zero, -0x32
/* 6C24 */ cvt.s.w $f16, $f18
/* 6C28 */ lw     $t9, GOT_func_800155C4($gp)
/* 6C2C */ addiu  $a1, $zero, 0xFA
/* 6C30 */ jalr   $t9
/* 6C34 */ swc1   $f16, 0x9C($sp)
/* 6C38 */ mtc1   $v0, $f4
/* 6C3C */ lw     $gp, 0x20($sp)
/* 6C40 */ addiu  $a0, $zero, -0xA0
/* 6C44 */ cvt.s.w $f10, $f4
/* 6C48 */ lw     $t9, GOT_func_800155C4($gp)
/* 6C4C */ addiu  $a1, $zero, 0xA0
/* 6C50 */ jalr   $t9
/* 6C54 */ swc1   $f10, 0xA0($sp)
/* 6C58 */ lw     $gp, 0x20($sp)
/* 6C5C */ mtc1   $v0, $f6
/* 6C60 */ lui    $t4, 0x8000
/* 6C64 */ lw     $at, GOT_ro($gp)
/* 6C68 */ cvt.s.w $f8, $f6
/* 6C6C */ addiu  $t9, $zero, 0xC8
/* 6C70 */ lwc1   $f18, %lo(ro_710)($at)
/* 6C74 */ addiu  $t7, $zero, 0x10
/* 6C78 */ ori    $t4, $t4, 0x108
/* 6C7C */ addiu  $t3, $zero, 0x166
/* 6C80 */ addiu  $t5, $zero, 0x7D
/* 6C84 */ swc1   $f8, 0x9C($sp)
/* 6C88 */ sw     $t9, 0x74($sp)
/* 6C8C */ sb     $t7, 0xCD($sp)
/* 6C90 */ sw     $t4, 0xB0($sp)
/* 6C94 */ sh     $t3, 0xAE($sp)
/* 6C98 */ sw     $t5, 0x70($sp)
/* 6C9C */ b      .LB820
/* 6CA0 */ swc1   $f18, 0xA8($sp)
.L6CA4:
/* 6CA4 */ lw     $t9, GOT_func_800155C4($gp)
/* 6CA8 */ addiu  $a0, $zero, -0xA0
/* 6CAC */ addiu  $a1, $zero, 0xA0
/* 6CB0 */ jalr   $t9
/* 6CB4 */ nop
/* 6CB8 */ mtc1   $v0, $f16
/* 6CBC */ lw     $gp, 0x20($sp)
/* 6CC0 */ addiu  $a0, $zero, -0x32
/* 6CC4 */ cvt.s.w $f4, $f16
/* 6CC8 */ lw     $t9, GOT_func_800155C4($gp)
/* 6CCC */ addiu  $a1, $zero, 0xFA
/* 6CD0 */ jalr   $t9
/* 6CD4 */ swc1   $f4, 0x9C($sp)
/* 6CD8 */ mtc1   $v0, $f10
/* 6CDC */ lw     $gp, 0x20($sp)
/* 6CE0 */ addiu  $a0, $zero, -0xA0
/* 6CE4 */ cvt.s.w $f6, $f10
/* 6CE8 */ lw     $t9, GOT_func_800155C4($gp)
/* 6CEC */ addiu  $a1, $zero, 0xA0
/* 6CF0 */ jalr   $t9
/* 6CF4 */ swc1   $f6, 0xA0($sp)
/* 6CF8 */ lw     $gp, 0x20($sp)
/* 6CFC */ mtc1   $v0, $f8
/* 6D00 */ lui    $t8, 0x8000
/* 6D04 */ lw     $at, GOT_ro($gp)
/* 6D08 */ cvt.s.w $f18, $f8
/* 6D0C */ addiu  $t1, $zero, 0xC8
/* 6D10 */ lwc1   $f16, %lo(ro_714)($at)
/* 6D14 */ addiu  $t2, $zero, 0x10
/* 6D18 */ ori    $t8, $t8, 0x108
/* 6D1C */ addiu  $t0, $zero, 0x167
/* 6D20 */ addiu  $t6, $zero, 0x7D
/* 6D24 */ swc1   $f18, 0x9C($sp)
/* 6D28 */ sw     $t1, 0x74($sp)
/* 6D2C */ sb     $t2, 0xCD($sp)
/* 6D30 */ sw     $t8, 0xB0($sp)
/* 6D34 */ sh     $t0, 0xAE($sp)
/* 6D38 */ sw     $t6, 0x70($sp)
/* 6D3C */ b      .LB820
/* 6D40 */ swc1   $f16, 0xA8($sp)
.L6D44:
/* 6D44 */ lw     $t9, GOT_func_800155C4($gp)
/* 6D48 */ addiu  $a0, $zero, -0x2
/* 6D4C */ addiu  $a1, $zero, 0x2
/* 6D50 */ jalr   $t9
/* 6D54 */ nop
/* 6D58 */ mtc1   $v0, $f4
/* 6D5C */ lw     $gp, 0x20($sp)
/* 6D60 */ lui    $at, 0x41A0
/* 6D64 */ cvt.s.w $f10, $f4
/* 6D68 */ lw     $t9, GOT_func_800155C4($gp)
/* 6D6C */ mtc1   $at, $f6
/* 6D70 */ addiu  $a0, $zero, -0x10
/* 6D74 */ addiu  $a1, $zero, 0x10
/* 6D78 */ swc1   $f6, 0xA0($sp)
/* 6D7C */ jalr   $t9
/* 6D80 */ swc1   $f10, 0x9C($sp)
/* 6D84 */ mtc1   $v0, $f8
/* 6D88 */ lw     $gp, 0x20($sp)
/* 6D8C */ addiu  $a0, $zero, -0x3
/* 6D90 */ cvt.s.w $f18, $f8
/* 6D94 */ lw     $t9, GOT_func_800155C4($gp)
/* 6D98 */ addiu  $a1, $zero, -0x1
/* 6D9C */ jalr   $t9
/* 6DA0 */ swc1   $f18, 0xA4($sp)
/* 6DA4 */ lw     $gp, 0x20($sp)
/* 6DA8 */ mtc1   $v0, $f16
/* 6DAC */ addiu  $a0, $zero, 0x1
/* 6DB0 */ lw     $at, GOT_ro($gp)
/* 6DB4 */ cvt.s.w $f4, $f16
/* 6DB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 6DBC */ lwc1   $f10, %lo(ro_718)($at)
/* 6DC0 */ addiu  $a1, $zero, 0x3
/* 6DC4 */ mul.s  $f6, $f4, $f10
/* 6DC8 */ jalr   $t9
/* 6DCC */ swc1   $f6, 0x94($sp)
/* 6DD0 */ lw     $gp, 0x20($sp)
/* 6DD4 */ mtc1   $v0, $f8
/* 6DD8 */ lui    $t3, 0x8000
/* 6DDC */ lw     $at, GOT_ro($gp)
/* 6DE0 */ cvt.s.w $f18, $f8
/* 6DE4 */ addiu  $t9, $zero, 0x64
/* 6DE8 */ lwc1   $f16, %lo(ro_71C)($at)
/* 6DEC */ addiu  $t7, $zero, 0x7D
/* 6DF0 */ addiu  $t4, $zero, 0x10
/* 6DF4 */ ori    $t3, $t3, 0x100
/* 6DF8 */ mul.s  $f4, $f18, $f16
/* 6DFC */ addiu  $t5, $zero, 0x2C
/* 6E00 */ sw     $t9, 0x74($sp)
/* 6E04 */ sb     $t7, 0xCC($sp)
/* 6E08 */ sb     $t4, 0xCD($sp)
/* 6E0C */ sw     $t3, 0xB0($sp)
/* 6E10 */ sh     $t5, 0xAE($sp)
/* 6E14 */ b      .LB820
/* 6E18 */ swc1   $f4, 0xA8($sp)
.L6E1C:
/* 6E1C */ lw     $t1, 0xD8($sp)
/* 6E20 */ bnel   $t1, $zero, .L6E8C
/* 6E24 */ lw     $t8, 0xD8($sp)
/* 6E28 */ mtc1   $zero, $f10
/* 6E2C */ lw     $at, GOT_bss($gp)
/* 6E30 */ mtc1   $zero, $f6
/* 6E34 */ mtc1   $zero, $f8
/* 6E38 */ swc1   $f10, %lo(bss_C)($at)
/* 6E3C */ lw     $at, GOT_bss($gp)
/* 6E40 */ lw     $t2, GOT_bss($gp)
/* 6E44 */ swc1   $f6, %lo(bss_10)($at)
/* 6E48 */ lw     $at, GOT_bss($gp)
/* 6E4C */ addiu  $t2, $t2, %lo(bss_0)
/* 6E50 */ sw     $t2, 0xD8($sp)
/* 6E54 */ swc1   $f8, %lo(bss_14)($at)
/* 6E58 */ lui    $at, 0x3F80
/* 6E5C */ mtc1   $at, $f18
/* 6E60 */ lw     $at, GOT_bss($gp)
/* 6E64 */ swc1   $f18, %lo(bss_8)($at)
/* 6E68 */ lw     $at, GOT_bss($gp)
/* 6E6C */ sh     $zero, %lo(bss_0)($at)
/* 6E70 */ lw     $at, GOT_bss($gp)
/* 6E74 */ sh     $zero, %lo(bss_2)($at)
/* 6E78 */ lw     $at, GOT_bss($gp)
/* 6E7C */ sh     $zero, %lo(bss_4)($at)
/* 6E80 */ lw     $at, GOT_bss($gp)
/* 6E84 */ sh     $zero, %lo(bss_6)($at)
/* 6E88 */ lw     $t8, 0xD8($sp)
.L6E8C:
/* 6E8C */ bnel   $t8, $zero, .L6EA0
/* 6E90 */ lw     $t0, 0xD8($sp)
/* 6E94 */ b      .LB904
/* 6E98 */ addiu  $v0, $zero, -0x1
/* 6E9C */ lw     $t0, 0xD8($sp)
.L6EA0:
/* 6EA0 */ addiu  $t6, $zero, 0x1
/* 6EA4 */ addiu  $t9, $zero, 0x19
/* 6EA8 */ lwc1   $f16, 0xC($t0)
/* 6EAC */ swc1   $f16, 0x9C($sp)
/* 6EB0 */ lwc1   $f4, 0x10($t0)
/* 6EB4 */ swc1   $f4, 0xA0($sp)
/* 6EB8 */ lwc1   $f10, 0x14($t0)
/* 6EBC */ swc1   $f10, 0xA4($sp)
/* 6EC0 */ lwc1   $f6, 0x8($t0)
/* 6EC4 */ sw     $t6, 0x74($sp)
/* 6EC8 */ sb     $zero, 0xCD($sp)
/* 6ECC */ sb     $t9, 0xCC($sp)
/* 6ED0 */ swc1   $f6, 0xA8($sp)
/* 6ED4 */ lh     $t7, 0x4($t0)
/* 6ED8 */ beqz   $t7, .L6EE4
/* 6EDC */ addiu  $t4, $zero, 0x7D
/* 6EE0 */ sb     $t4, 0xCC($sp)
.L6EE4:
/* 6EE4 */ lui    $t3, 0xC
/* 6EE8 */ ori    $t3, $t3, 0x12
/* 6EEC */ addiu  $t5, $zero, 0x77
/* 6EF0 */ sw     $t3, 0xB0($sp)
/* 6EF4 */ b      .LB820
/* 6EF8 */ sh     $t5, 0xAE($sp)
.L6EFC:
/* 6EFC */ lw     $t9, GOT_func_800155C4($gp)
/* 6F00 */ addiu  $a0, $zero, -0xA
/* 6F04 */ addiu  $a1, $zero, 0xA
/* 6F08 */ jalr   $t9
/* 6F0C */ nop
/* 6F10 */ mtc1   $v0, $f8
/* 6F14 */ lwc1   $f16, 0x38($sp)
/* 6F18 */ lw     $gp, 0x20($sp)
/* 6F1C */ cvt.s.w $f18, $f8
/* 6F20 */ mtc1   $zero, $f10
/* 6F24 */ lw     $t9, GOT_func_800155C4($gp)
/* 6F28 */ addiu  $a0, $zero, -0xA
/* 6F2C */ addiu  $a1, $zero, 0xA
/* 6F30 */ swc1   $f10, 0xA0($sp)
/* 6F34 */ mul.s  $f4, $f18, $f16
/* 6F38 */ jalr   $t9
/* 6F3C */ swc1   $f4, 0x9C($sp)
/* 6F40 */ mtc1   $v0, $f6
/* 6F44 */ lwc1   $f18, 0x38($sp)
/* 6F48 */ lw     $gp, 0x20($sp)
/* 6F4C */ cvt.s.w $f8, $f6
/* 6F50 */ mtc1   $zero, $f4
/* 6F54 */ lw     $t9, GOT_func_800155C4($gp)
/* 6F58 */ addiu  $a0, $zero, 0x1
/* 6F5C */ addiu  $a1, $zero, 0x3
/* 6F60 */ swc1   $f4, 0x90($sp)
/* 6F64 */ mul.s  $f16, $f8, $f18
/* 6F68 */ jalr   $t9
/* 6F6C */ swc1   $f16, 0xA4($sp)
/* 6F70 */ lw     $gp, 0x20($sp)
/* 6F74 */ mtc1   $v0, $f10
/* 6F78 */ mtc1   $zero, $f16
/* 6F7C */ lw     $at, GOT_ro($gp)
/* 6F80 */ cvt.s.w $f6, $f10
/* 6F84 */ lui    $t6, 0x10
/* 6F88 */ lwc1   $f8, %lo(ro_720)($at)
/* 6F8C */ lw     $at, GOT_ro($gp)
/* 6F90 */ addiu  $t1, $zero, 0x78
/* 6F94 */ addiu  $t2, $zero, 0xFF
/* 6F98 */ mul.s  $f18, $f6, $f8
/* 6F9C */ lwc1   $f4, %lo(ro_724)($at)
/* 6FA0 */ addiu  $t8, $zero, 0x10
/* 6FA4 */ ori    $t6, $t6, 0x200
/* 6FA8 */ addiu  $t9, $zero, 0x5F
/* 6FAC */ sw     $t1, 0x74($sp)
/* 6FB0 */ sb     $t2, 0xCC($sp)
/* 6FB4 */ swc1   $f18, 0x94($sp)
/* 6FB8 */ sb     $t8, 0xCD($sp)
/* 6FBC */ sw     $t6, 0xB0($sp)
/* 6FC0 */ sh     $t9, 0xAE($sp)
/* 6FC4 */ swc1   $f16, 0x98($sp)
/* 6FC8 */ b      .LB820
/* 6FCC */ swc1   $f4, 0xA8($sp)
.L6FD0:
/* 6FD0 */ lw     $at, GOT_ro($gp)
/* 6FD4 */ addiu  $t0, $zero, 0x20
/* 6FD8 */ addiu  $t7, $zero, 0x50
/* 6FDC */ lwc1   $f10, %lo(ro_728)($at)
/* 6FE0 */ addiu  $t4, $zero, 0x67
/* 6FE4 */ lui    $t3, 0x40
/* 6FE8 */ addiu  $t5, $zero, 0x156
/* 6FEC */ sb     $t0, 0xCD($sp)
/* 6FF0 */ sw     $t7, 0x74($sp)
/* 6FF4 */ sw     $t4, 0x70($sp)
/* 6FF8 */ sw     $t3, 0xB0($sp)
/* 6FFC */ sh     $t5, 0xAE($sp)
/* 7000 */ b      .LB820
/* 7004 */ swc1   $f10, 0xA8($sp)
.L7008:
/* 7008 */ lw     $at, GOT_ro($gp)
/* 700C */ lw     $t9, GOT_func_800155C4($gp)
/* 7010 */ addiu  $t1, $zero, 0x1E
/* 7014 */ lwc1   $f6, %lo(ro_72C)($at)
/* 7018 */ addiu  $t2, $zero, 0xFF
/* 701C */ addiu  $t8, $zero, 0x200
/* 7020 */ sw     $t1, 0x74($sp)
/* 7024 */ sb     $t2, 0xCC($sp)
/* 7028 */ sw     $t8, 0xB0($sp)
/* 702C */ or     $a0, $zero, $zero
/* 7030 */ addiu  $a1, $zero, 0x2
/* 7034 */ jalr   $t9
/* 7038 */ swc1   $f6, 0xA8($sp)
/* 703C */ addiu  $t6, $v0, 0x156
/* 7040 */ sh     $t6, 0xAE($sp)
/* 7044 */ b      .LB820
/* 7048 */ lw     $gp, 0x20($sp)
.L704C:
/* 704C */ lw     $t9, GOT_func_800155C4($gp)
/* 7050 */ addiu  $a0, $zero, -0xA
/* 7054 */ addiu  $a1, $zero, 0xA
/* 7058 */ jalr   $t9
/* 705C */ nop
/* 7060 */ lw     $gp, 0x20($sp)
/* 7064 */ mtc1   $v0, $f8
/* 7068 */ addiu  $a0, $zero, -0xA
/* 706C */ lw     $at, GOT_ro($gp)
/* 7070 */ cvt.s.w $f18, $f8
/* 7074 */ lw     $t9, GOT_func_800155C4($gp)
/* 7078 */ lwc1   $f16, %lo(ro_730)($at)
/* 707C */ addiu  $a1, $zero, 0xA
/* 7080 */ mul.s  $f4, $f18, $f16
/* 7084 */ jalr   $t9
/* 7088 */ swc1   $f4, 0x90($sp)
/* 708C */ lw     $gp, 0x20($sp)
/* 7090 */ mtc1   $v0, $f10
/* 7094 */ addiu  $a0, $zero, -0xA
/* 7098 */ lw     $at, GOT_ro($gp)
/* 709C */ cvt.s.w $f6, $f10
/* 70A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 70A4 */ lwc1   $f8, %lo(ro_734)($at)
/* 70A8 */ addiu  $a1, $zero, 0xA
/* 70AC */ mul.s  $f18, $f6, $f8
/* 70B0 */ jalr   $t9
/* 70B4 */ swc1   $f18, 0x94($sp)
/* 70B8 */ lw     $gp, 0x20($sp)
/* 70BC */ mtc1   $v0, $f16
/* 70C0 */ lui    $t0, 0x48
/* 70C4 */ lw     $at, GOT_ro($gp)
/* 70C8 */ cvt.s.w $f4, $f16
/* 70CC */ addiu  $t9, $zero, 0x69
/* 70D0 */ lwc1   $f10, %lo(ro_738)($at)
/* 70D4 */ lw     $at, GOT_ro($gp)
/* 70D8 */ ori    $t0, $t0, 0x200
/* 70DC */ addiu  $t7, $zero, 0x156
/* 70E0 */ mul.s  $f6, $f4, $f10
/* 70E4 */ lwc1   $f8, %lo(ro_73C)($at)
/* 70E8 */ sw     $t9, 0x74($sp)
/* 70EC */ sw     $t0, 0xB0($sp)
/* 70F0 */ sh     $t7, 0xAE($sp)
/* 70F4 */ swc1   $f8, 0xA8($sp)
/* 70F8 */ b      .LB820
/* 70FC */ swc1   $f6, 0x98($sp)
.L7100:
/* 7100 */ lw     $t4, 0xD8($sp)
/* 7104 */ bnel   $t4, $zero, .L7170
/* 7108 */ lw     $t5, 0xD8($sp)
/* 710C */ mtc1   $zero, $f18
/* 7110 */ lw     $at, GOT_bss($gp)
/* 7114 */ mtc1   $zero, $f16
/* 7118 */ mtc1   $zero, $f4
/* 711C */ swc1   $f18, %lo(bss_C)($at)
/* 7120 */ lw     $at, GOT_bss($gp)
/* 7124 */ lw     $t3, GOT_bss($gp)
/* 7128 */ swc1   $f16, %lo(bss_10)($at)
/* 712C */ lw     $at, GOT_bss($gp)
/* 7130 */ addiu  $t3, $t3, %lo(bss_0)
/* 7134 */ sw     $t3, 0xD8($sp)
/* 7138 */ swc1   $f4, %lo(bss_14)($at)
/* 713C */ lui    $at, 0x3F80
/* 7140 */ mtc1   $at, $f10
/* 7144 */ lw     $at, GOT_bss($gp)
/* 7148 */ swc1   $f10, %lo(bss_8)($at)
/* 714C */ lw     $at, GOT_bss($gp)
/* 7150 */ sh     $zero, %lo(bss_0)($at)
/* 7154 */ lw     $at, GOT_bss($gp)
/* 7158 */ sh     $zero, %lo(bss_2)($at)
/* 715C */ lw     $at, GOT_bss($gp)
/* 7160 */ sh     $zero, %lo(bss_4)($at)
/* 7164 */ lw     $at, GOT_bss($gp)
/* 7168 */ sh     $zero, %lo(bss_6)($at)
/* 716C */ lw     $t5, 0xD8($sp)
.L7170:
/* 7170 */ bnel   $t5, $zero, .L7184
/* 7174 */ lw     $t1, 0xD8($sp)
/* 7178 */ b      .LB904
/* 717C */ addiu  $v0, $zero, -0x1
/* 7180 */ lw     $t1, 0xD8($sp)
.L7184:
/* 7184 */ ori    $t2, $zero, 0xFFFF
/* 7188 */ addiu  $t8, $sp, 0x6C
/* 718C */ lwc1   $f6, 0xC($t1)
/* 7190 */ ori    $t6, $zero, 0xFFFF
/* 7194 */ addiu  $t9, $sp, 0x6C
/* 7198 */ swc1   $f6, 0x9C($sp)
/* 719C */ lwc1   $f8, 0x10($t1)
/* 71A0 */ ori    $t0, $zero, 0xFFFF
/* 71A4 */ addiu  $t7, $sp, 0x6C
/* 71A8 */ swc1   $f8, 0xA0($sp)
/* 71AC */ lwc1   $f18, 0x14($t1)
/* 71B0 */ addiu  $t4, $sp, 0x6C
/* 71B4 */ addiu  $t3, $sp, 0x6C
/* 71B8 */ swc1   $f18, 0xA4($sp)
/* 71BC */ sw     $t2, 0x4C($t8)
/* 71C0 */ sw     $t6, 0x50($t9)
/* 71C4 */ sw     $t0, 0x54($t7)
/* 71C8 */ sh     $zero, 0x58($t4)
/* 71CC */ sh     $zero, 0x5A($t3)
/* 71D0 */ addiu  $t5, $sp, 0x6C
/* 71D4 */ lw     $at, GOT_ro($gp)
/* 71D8 */ sh     $zero, 0x5C($t5)
/* 71DC */ addiu  $t1, $zero, 0x64
/* 71E0 */ lwc1   $f16, %lo(ro_740)($at)
/* 71E4 */ addiu  $t2, $zero, 0xFF
/* 71E8 */ addiu  $t8, $zero, 0x20
/* 71EC */ addiu  $t6, $zero, 0x30
/* 71F0 */ sw     $t1, 0x74($sp)
/* 71F4 */ sb     $t2, 0xCC($sp)
/* 71F8 */ sw     $t8, 0xB4($sp)
/* 71FC */ sh     $t6, 0xAE($sp)
/* 7200 */ b      .LB820
/* 7204 */ swc1   $f16, 0xA8($sp)
.L7208:
/* 7208 */ lw     $t9, GOT_func_800155C4($gp)
/* 720C */ addiu  $a0, $zero, 0x1
/* 7210 */ addiu  $a1, $zero, 0x5
/* 7214 */ jalr   $t9
/* 7218 */ nop
/* 721C */ lw     $gp, 0x20($sp)
/* 7220 */ mtc1   $v0, $f4
/* 7224 */ addiu  $a0, $zero, 0x1E
/* 7228 */ lw     $at, GOT_ro($gp)
/* 722C */ cvt.s.w $f10, $f4
/* 7230 */ lw     $t9, GOT_func_800155C4($gp)
/* 7234 */ lwc1   $f6, %lo(ro_744)($at)
/* 7238 */ addiu  $a1, $zero, 0x28
/* 723C */ mul.s  $f8, $f10, $f6
/* 7240 */ jalr   $t9
/* 7244 */ swc1   $f8, 0xA8($sp)
/* 7248 */ addiu  $t9, $zero, 0x2
/* 724C */ addiu  $t0, $zero, 0xDE
/* 7250 */ lw     $gp, 0x20($sp)
/* 7254 */ sw     $v0, 0x74($sp)
/* 7258 */ sw     $zero, 0xB0($sp)
/* 725C */ sw     $t9, 0xB4($sp)
/* 7260 */ sb     $zero, 0xCD($sp)
/* 7264 */ b      .LB820
/* 7268 */ sh     $t0, 0xAE($sp)
.L726C:
/* 726C */ lw     $t9, GOT_func_800155C4($gp)
/* 7270 */ addiu  $a0, $zero, 0x4
/* 7274 */ addiu  $a1, $zero, 0x5
/* 7278 */ jalr   $t9
/* 727C */ nop
/* 7280 */ lw     $gp, 0x20($sp)
/* 7284 */ mtc1   $v0, $f18
/* 7288 */ addiu  $a0, $zero, 0x1E
/* 728C */ lw     $at, GOT_ro($gp)
/* 7290 */ cvt.s.w $f16, $f18
/* 7294 */ lw     $t9, GOT_func_800155C4($gp)
/* 7298 */ lwc1   $f4, %lo(ro_748)($at)
/* 729C */ lui    $at, 0x3F00
/* 72A0 */ mtc1   $at, $f6
/* 72A4 */ addiu  $a1, $zero, 0x28
/* 72A8 */ mul.s  $f10, $f16, $f4
/* 72AC */ nop
/* 72B0 */ mul.s  $f8, $f10, $f6
/* 72B4 */ swc1   $f10, 0xA8($sp)
/* 72B8 */ jalr   $t9
/* 72BC */ swc1   $f8, 0xA8($sp)
/* 72C0 */ addiu  $t7, $zero, 0x2
/* 72C4 */ addiu  $t4, $zero, 0x10
/* 72C8 */ addiu  $t3, $zero, 0xDF
/* 72CC */ lw     $gp, 0x20($sp)
/* 72D0 */ sw     $v0, 0x74($sp)
/* 72D4 */ sw     $zero, 0xB0($sp)
/* 72D8 */ sw     $t7, 0xB4($sp)
/* 72DC */ sb     $t4, 0xCD($sp)
/* 72E0 */ b      .LB820
/* 72E4 */ sh     $t3, 0xAE($sp)
.L72E8:
/* 72E8 */ lw     $at, GOT_ro($gp)
/* 72EC */ lui    $t8, 0xA10
/* 72F0 */ addiu  $t5, $zero, 0x78
/* 72F4 */ lwc1   $f18, %lo(ro_74C)($at)
/* 72F8 */ addiu  $t1, $zero, 0xFF
/* 72FC */ addiu  $t2, $zero, 0x20
/* 7300 */ ori    $t8, $t8, 0x201
/* 7304 */ addiu  $t6, $zero, 0x56
/* 7308 */ sw     $t5, 0x74($sp)
/* 730C */ sb     $t1, 0xCC($sp)
/* 7310 */ sb     $t2, 0xCD($sp)
/* 7314 */ sw     $t8, 0xB0($sp)
/* 7318 */ sh     $t6, 0xAE($sp)
/* 731C */ b      .LB820
/* 7320 */ swc1   $f18, 0xA8($sp)
.L7324:
/* 7324 */ lw     $t9, GOT_func_800155C4($gp)
/* 7328 */ or     $a0, $zero, $zero
/* 732C */ addiu  $a1, $zero, 0x4
/* 7330 */ jalr   $t9
/* 7334 */ nop
/* 7338 */ mtc1   $v0, $f4
/* 733C */ lui    $at, 0x4000
/* 7340 */ mtc1   $at, $f16
/* 7344 */ cvt.s.w $f10, $f4
/* 7348 */ lw     $gp, 0x20($sp)
/* 734C */ or     $a0, $zero, $zero
/* 7350 */ addiu  $a1, $zero, 0x4
/* 7354 */ lw     $t9, GOT_func_800155C4($gp)
/* 7358 */ sub.s  $f6, $f16, $f10
/* 735C */ jalr   $t9
/* 7360 */ swc1   $f6, 0x90($sp)
/* 7364 */ mtc1   $v0, $f18
/* 7368 */ lui    $at, 0x4000
/* 736C */ mtc1   $at, $f8
/* 7370 */ cvt.s.w $f4, $f18
/* 7374 */ lw     $gp, 0x20($sp)
/* 7378 */ or     $a0, $zero, $zero
/* 737C */ addiu  $a1, $zero, 0x4
/* 7380 */ lw     $t9, GOT_func_800155C4($gp)
/* 7384 */ sub.s  $f16, $f8, $f4
/* 7388 */ jalr   $t9
/* 738C */ swc1   $f16, 0x94($sp)
/* 7390 */ mtc1   $v0, $f6
/* 7394 */ lui    $at, 0x4000
/* 7398 */ mtc1   $at, $f10
/* 739C */ cvt.s.w $f18, $f6
/* 73A0 */ lw     $gp, 0x20($sp)
/* 73A4 */ addiu  $a0, $zero, 0x1
/* 73A8 */ addiu  $a1, $zero, 0x28
/* 73AC */ lw     $t9, GOT_func_800155C4($gp)
/* 73B0 */ sub.s  $f8, $f10, $f18
/* 73B4 */ jalr   $t9
/* 73B8 */ swc1   $f8, 0x98($sp)
/* 73BC */ lw     $gp, 0x20($sp)
/* 73C0 */ mtc1   $v0, $f4
/* 73C4 */ addiu  $t9, $zero, 0x28
/* 73C8 */ lw     $at, GOT_ro($gp)
/* 73CC */ cvt.s.w $f16, $f4
/* 73D0 */ addiu  $t0, $zero, 0x200
/* 73D4 */ lwc1   $f6, %lo(ro_750)($at)
/* 73D8 */ addiu  $t7, $zero, 0x2B
/* 73DC */ sw     $t9, 0x74($sp)
/* 73E0 */ sw     $t0, 0xB0($sp)
/* 73E4 */ mul.s  $f10, $f16, $f6
/* 73E8 */ sh     $t7, 0xAE($sp)
/* 73EC */ b      .LB820
/* 73F0 */ swc1   $f10, 0xA8($sp)
.L73F4:
/* 73F4 */ lw     $at, GOT_ro($gp)
/* 73F8 */ addiu  $t4, $zero, 0xA
/* 73FC */ addiu  $t3, $zero, 0x200
/* 7400 */ lwc1   $f18, %lo(ro_754)($at)
/* 7404 */ addiu  $t5, $zero, 0x2B
/* 7408 */ sw     $t4, 0x74($sp)
/* 740C */ sw     $t3, 0xB0($sp)
/* 7410 */ sh     $t5, 0xAE($sp)
/* 7414 */ b      .LB820
/* 7418 */ swc1   $f18, 0xA8($sp)
.L741C:
/* 741C */ lw     $at, GOT_ro($gp)
/* 7420 */ addiu  $t1, $zero, 0xA
/* 7424 */ addiu  $t2, $zero, 0x200
/* 7428 */ lwc1   $f8, %lo(ro_758)($at)
/* 742C */ addiu  $t8, $zero, 0x2B
/* 7430 */ sw     $t1, 0x74($sp)
/* 7434 */ sw     $t2, 0xB0($sp)
/* 7438 */ sh     $t8, 0xAE($sp)
/* 743C */ b      .LB820
/* 7440 */ swc1   $f8, 0xA8($sp)
.L7444:
/* 7444 */ lui    $at, 0x44FA
/* 7448 */ mtc1   $at, $f4
/* 744C */ lw     $at, GOT_ro($gp)
/* 7450 */ addiu  $t9, $zero, 0x4E
/* 7454 */ sw     $t9, 0x70($sp)
/* 7458 */ lwc1   $f16, %lo(ro_75C)($at)
/* 745C */ lw     $t9, GOT_func_800155C4($gp)
/* 7460 */ lui    $at, 0x3F80
/* 7464 */ mtc1   $zero, $f6
/* 7468 */ mtc1   $zero, $f10
/* 746C */ mtc1   $zero, $f18
/* 7470 */ mtc1   $at, $f8
/* 7474 */ lui    $t0, 0x2
/* 7478 */ addiu  $t6, $zero, 0x190
/* 747C */ ori    $t0, $t0, 0x100
/* 7480 */ addiu  $t7, $zero, 0xDF
/* 7484 */ sw     $t6, 0x74($sp)
/* 7488 */ sb     $zero, 0xCD($sp)
/* 748C */ sw     $t0, 0xB0($sp)
/* 7490 */ sh     $t7, 0xAE($sp)
/* 7494 */ or     $a0, $zero, $zero
/* 7498 */ addiu  $a1, $zero, 0xC8
/* 749C */ swc1   $f4, 0xA0($sp)
/* 74A0 */ swc1   $f16, 0xA8($sp)
/* 74A4 */ swc1   $f6, 0x84($sp)
/* 74A8 */ swc1   $f10, 0x88($sp)
/* 74AC */ swc1   $f18, 0x8C($sp)
/* 74B0 */ jalr   $t9
/* 74B4 */ swc1   $f8, 0x80($sp)
/* 74B8 */ lw     $gp, 0x20($sp)
/* 74BC */ addiu  $t4, $zero, 0x64
/* 74C0 */ subu   $t3, $t4, $v0
/* 74C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 74C8 */ sh     $t3, 0x7C($sp)
/* 74CC */ or     $a0, $zero, $zero
/* 74D0 */ jalr   $t9
/* 74D4 */ addiu  $a1, $zero, 0xC8
/* 74D8 */ lw     $gp, 0x20($sp)
/* 74DC */ addiu  $t5, $zero, 0x64
/* 74E0 */ subu   $t1, $t5, $v0
/* 74E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 74E8 */ sh     $t1, 0x7A($sp)
/* 74EC */ or     $a0, $zero, $zero
/* 74F0 */ jalr   $t9
/* 74F4 */ addiu  $a1, $zero, 0xC8
/* 74F8 */ addiu  $t2, $zero, 0x64
/* 74FC */ subu   $t8, $t2, $v0
/* 7500 */ sh     $t8, 0x78($sp)
/* 7504 */ b      .LB820
/* 7508 */ lw     $gp, 0x20($sp)
.L750C:
/* 750C */ lw     $t9, GOT_func_800155C4($gp)
/* 7510 */ or     $a0, $zero, $zero
/* 7514 */ addiu  $a1, $zero, 0x2
/* 7518 */ jalr   $t9
/* 751C */ nop
/* 7520 */ addiu  $t6, $zero, 0x1
/* 7524 */ subu   $t9, $t6, $v0
/* 7528 */ mtc1   $t9, $f4
/* 752C */ lw     $gp, 0x20($sp)
/* 7530 */ or     $a0, $zero, $zero
/* 7534 */ cvt.s.w $f16, $f4
/* 7538 */ lw     $at, GOT_ro($gp)
/* 753C */ lw     $t9, GOT_func_800155C4($gp)
/* 7540 */ addiu  $a1, $zero, 0x2
/* 7544 */ lwc1   $f6, %lo(ro_760)($at)
/* 7548 */ mul.s  $f10, $f16, $f6
/* 754C */ jalr   $t9
/* 7550 */ swc1   $f10, 0x90($sp)
/* 7554 */ addiu  $t0, $zero, 0x1
/* 7558 */ subu   $t7, $t0, $v0
/* 755C */ mtc1   $t7, $f18
/* 7560 */ lw     $gp, 0x20($sp)
/* 7564 */ addiu  $t4, $zero, 0x4B
/* 7568 */ cvt.s.w $f8, $f18
/* 756C */ lw     $at, GOT_ro($gp)
/* 7570 */ addiu  $t3, $zero, 0x200
/* 7574 */ addiu  $t5, $zero, 0x7B
/* 7578 */ lwc1   $f4, %lo(ro_764)($at)
/* 757C */ lw     $at, GOT_ro($gp)
/* 7580 */ sw     $t4, 0x74($sp)
/* 7584 */ mul.s  $f16, $f8, $f4
/* 7588 */ lwc1   $f6, %lo(ro_768)($at)
/* 758C */ sb     $zero, 0xCD($sp)
/* 7590 */ sw     $t3, 0xB0($sp)
/* 7594 */ sh     $t5, 0xAE($sp)
/* 7598 */ swc1   $f6, 0xA8($sp)
/* 759C */ b      .LB820
/* 75A0 */ swc1   $f16, 0x98($sp)
.L75A4:
/* 75A4 */ lui    $at, 0x4220
/* 75A8 */ mtc1   $at, $f10
/* 75AC */ lw     $at, GOT_ro($gp)
/* 75B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 75B4 */ addiu  $t1, $zero, 0x78
/* 75B8 */ lwc1   $f18, %lo(ro_76C)($at)
/* 75BC */ addiu  $t2, $zero, 0x4B
/* 75C0 */ lui    $t8, 0x7
/* 75C4 */ sw     $t1, 0x74($sp)
/* 75C8 */ sb     $zero, 0xCD($sp)
/* 75CC */ sw     $t2, 0x70($sp)
/* 75D0 */ sw     $t8, 0xB0($sp)
/* 75D4 */ or     $a0, $zero, $zero
/* 75D8 */ addiu  $a1, $zero, 0x3
/* 75DC */ swc1   $f10, 0xA0($sp)
/* 75E0 */ jalr   $t9
/* 75E4 */ swc1   $f18, 0xA8($sp)
/* 75E8 */ lw     $gp, 0x20($sp)
/* 75EC */ addiu  $t9, $v0, 0xDD
/* 75F0 */ lui    $at, 0x41F0
/* 75F4 */ mtc1   $at, $f4
/* 75F8 */ sh     $t9, 0xAE($sp)
/* 75FC */ lw     $t9, GOT_func_800155C4($gp)
/* 7600 */ lui    $at, 0x3F80
/* 7604 */ mtc1   $zero, $f8
/* 7608 */ mtc1   $zero, $f16
/* 760C */ mtc1   $at, $f6
/* 7610 */ sw     $v0, 0x64($sp)
/* 7614 */ sh     $zero, 0x7C($sp)
/* 7618 */ or     $a0, $zero, $zero
/* 761C */ addiu  $a1, $zero, 0x3E8
/* 7620 */ swc1   $f4, 0x88($sp)
/* 7624 */ swc1   $f8, 0x84($sp)
/* 7628 */ swc1   $f16, 0x8C($sp)
/* 762C */ jalr   $t9
/* 7630 */ swc1   $f6, 0x80($sp)
/* 7634 */ lw     $gp, 0x20($sp)
/* 7638 */ addiu  $t0, $zero, 0x1F4
/* 763C */ subu   $t7, $t0, $v0
/* 7640 */ lw     $t9, GOT_func_800155C4($gp)
/* 7644 */ sh     $t7, 0x7A($sp)
/* 7648 */ or     $a0, $zero, $zero
/* 764C */ jalr   $t9
/* 7650 */ addiu  $a1, $zero, 0x3E8
/* 7654 */ addiu  $t4, $zero, 0x1F4
/* 7658 */ subu   $t3, $t4, $v0
/* 765C */ sh     $t3, 0x78($sp)
/* 7660 */ b      .LB820
/* 7664 */ lw     $gp, 0x20($sp)
.L7668:
/* 7668 */ lui    $at, 0x41A0
/* 766C */ mtc1   $at, $f10
/* 7670 */ lui    $at, 0x3F00
/* 7674 */ mtc1   $at, $f18
/* 7678 */ lui    $t1, 0x11
/* 767C */ addiu  $t5, $zero, 0xE
/* 7680 */ ori    $t1, $t1, 0x210
/* 7684 */ addiu  $t2, $zero, 0x31
/* 7688 */ sw     $t5, 0x74($sp)
/* 768C */ sb     $zero, 0xCC($sp)
/* 7690 */ sw     $t1, 0xB0($sp)
/* 7694 */ sh     $t2, 0xAE($sp)
/* 7698 */ swc1   $f10, 0xA0($sp)
/* 769C */ b      .LB820
/* 76A0 */ swc1   $f18, 0xA8($sp)
.L76A4:
/* 76A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 76A8 */ or     $a0, $zero, $zero
/* 76AC */ addiu  $a1, $zero, 0x4
/* 76B0 */ jalr   $t9
/* 76B4 */ nop
/* 76B8 */ mtc1   $v0, $f4
/* 76BC */ lui    $at, 0x4000
/* 76C0 */ mtc1   $at, $f8
/* 76C4 */ cvt.s.w $f16, $f4
/* 76C8 */ lw     $gp, 0x20($sp)
/* 76CC */ or     $a0, $zero, $zero
/* 76D0 */ addiu  $a1, $zero, 0x4
/* 76D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 76D8 */ sub.s  $f6, $f8, $f16
/* 76DC */ jalr   $t9
/* 76E0 */ swc1   $f6, 0x9C($sp)
/* 76E4 */ mtc1   $v0, $f18
/* 76E8 */ lui    $at, 0x4000
/* 76EC */ mtc1   $at, $f10
/* 76F0 */ cvt.s.w $f4, $f18
/* 76F4 */ lw     $gp, 0x20($sp)
/* 76F8 */ or     $a0, $zero, $zero
/* 76FC */ addiu  $a1, $zero, 0x4
/* 7700 */ lw     $t9, GOT_func_800155C4($gp)
/* 7704 */ sub.s  $f8, $f10, $f4
/* 7708 */ jalr   $t9
/* 770C */ swc1   $f8, 0xA0($sp)
/* 7710 */ mtc1   $v0, $f6
/* 7714 */ lw     $gp, 0x20($sp)
/* 7718 */ lui    $at, 0x4000
/* 771C */ cvt.s.w $f18, $f6
/* 7720 */ mtc1   $at, $f16
/* 7724 */ lw     $at, GOT_ro($gp)
/* 7728 */ lw     $t9, GOT_func_800155C4($gp)
/* 772C */ addiu  $a0, $zero, 0x4
/* 7730 */ lwc1   $f4, %lo(ro_770)($at)
/* 7734 */ sub.s  $f10, $f16, $f18
/* 7738 */ addiu  $a1, $zero, 0xE
/* 773C */ swc1   $f4, 0xA8($sp)
/* 7740 */ jalr   $t9
/* 7744 */ swc1   $f10, 0xA4($sp)
/* 7748 */ lui    $t8, 0x11
/* 774C */ ori    $t8, $t8, 0x100
/* 7750 */ addiu  $t6, $zero, 0xDC
/* 7754 */ lw     $gp, 0x20($sp)
/* 7758 */ sw     $v0, 0x74($sp)
/* 775C */ sw     $t8, 0xB0($sp)
/* 7760 */ b      .LB820
/* 7764 */ sh     $t6, 0xAE($sp)
.L7768:
/* 7768 */ lw     $t9, GOT_func_800155C4($gp)
/* 776C */ or     $a0, $zero, $zero
/* 7770 */ addiu  $a1, $zero, 0x4
/* 7774 */ jalr   $t9
/* 7778 */ nop
/* 777C */ mtc1   $v0, $f6
/* 7780 */ lui    $at, 0x4000
/* 7784 */ mtc1   $at, $f8
/* 7788 */ cvt.s.w $f16, $f6
/* 778C */ lw     $gp, 0x20($sp)
/* 7790 */ or     $a0, $zero, $zero
/* 7794 */ addiu  $a1, $zero, 0x4
/* 7798 */ lw     $t9, GOT_func_800155C4($gp)
/* 779C */ sub.s  $f18, $f8, $f16
/* 77A0 */ jalr   $t9
/* 77A4 */ swc1   $f18, 0x9C($sp)
/* 77A8 */ mtc1   $v0, $f4
/* 77AC */ lui    $at, 0x4000
/* 77B0 */ mtc1   $at, $f10
/* 77B4 */ cvt.s.w $f6, $f4
/* 77B8 */ lw     $gp, 0x20($sp)
/* 77BC */ or     $a0, $zero, $zero
/* 77C0 */ addiu  $a1, $zero, 0x4
/* 77C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 77C8 */ sub.s  $f8, $f10, $f6
/* 77CC */ jalr   $t9
/* 77D0 */ swc1   $f8, 0xA0($sp)
/* 77D4 */ mtc1   $v0, $f18
/* 77D8 */ lw     $gp, 0x20($sp)
/* 77DC */ lui    $at, 0x4000
/* 77E0 */ cvt.s.w $f4, $f18
/* 77E4 */ mtc1   $at, $f16
/* 77E8 */ lw     $at, GOT_ro($gp)
/* 77EC */ addiu  $t9, $zero, 0x1
/* 77F0 */ sw     $t9, 0x74($sp)
/* 77F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 77F8 */ sub.s  $f10, $f16, $f4
/* 77FC */ lwc1   $f6, %lo(ro_774)($at)
/* 7800 */ lui    $t0, 0x7
/* 7804 */ ori    $t0, $t0, 0x800
/* 7808 */ swc1   $f10, 0xA4($sp)
/* 780C */ sw     $t0, 0xB0($sp)
/* 7810 */ or     $a0, $zero, $zero
/* 7814 */ addiu  $a1, $zero, 0x1
/* 7818 */ jalr   $t9
/* 781C */ swc1   $f6, 0xA8($sp)
/* 7820 */ lw     $gp, 0x20($sp)
/* 7824 */ lui    $at, 0x3F80
/* 7828 */ mtc1   $zero, $f8
/* 782C */ lw     $t9, GOT_func_800155C4($gp)
/* 7830 */ mtc1   $zero, $f18
/* 7834 */ mtc1   $zero, $f16
/* 7838 */ mtc1   $at, $f4
/* 783C */ addiu  $t7, $v0, 0xDD
/* 7840 */ sh     $t7, 0xAE($sp)
/* 7844 */ or     $a0, $zero, $zero
/* 7848 */ addiu  $a1, $zero, 0x3E8
/* 784C */ swc1   $f8, 0x84($sp)
/* 7850 */ swc1   $f18, 0x88($sp)
/* 7854 */ swc1   $f16, 0x8C($sp)
/* 7858 */ jalr   $t9
/* 785C */ swc1   $f4, 0x80($sp)
/* 7860 */ lw     $gp, 0x20($sp)
/* 7864 */ addiu  $t4, $zero, 0x1F4
/* 7868 */ subu   $t3, $t4, $v0
/* 786C */ lw     $t9, GOT_func_800155C4($gp)
/* 7870 */ sh     $t3, 0x7C($sp)
/* 7874 */ or     $a0, $zero, $zero
/* 7878 */ jalr   $t9
/* 787C */ addiu  $a1, $zero, 0x3E8
/* 7880 */ lw     $gp, 0x20($sp)
/* 7884 */ addiu  $t5, $zero, 0x1F4
/* 7888 */ subu   $t1, $t5, $v0
/* 788C */ lw     $t9, GOT_func_800155C4($gp)
/* 7890 */ sh     $t1, 0x7A($sp)
/* 7894 */ or     $a0, $zero, $zero
/* 7898 */ jalr   $t9
/* 789C */ addiu  $a1, $zero, 0x3E8
/* 78A0 */ addiu  $t2, $zero, 0x1F4
/* 78A4 */ subu   $t8, $t2, $v0
/* 78A8 */ sh     $t8, 0x78($sp)
/* 78AC */ b      .LB820
/* 78B0 */ lw     $gp, 0x20($sp)
.L78B4:
/* 78B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 78B8 */ or     $a0, $zero, $zero
/* 78BC */ addiu  $a1, $zero, 0x28
/* 78C0 */ jalr   $t9
/* 78C4 */ nop
/* 78C8 */ mtc1   $v0, $f10
/* 78CC */ lw     $gp, 0x20($sp)
/* 78D0 */ or     $a0, $zero, $zero
/* 78D4 */ cvt.s.w $f6, $f10
/* 78D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 78DC */ addiu  $a1, $zero, 0x2
/* 78E0 */ jalr   $t9
/* 78E4 */ swc1   $f6, 0xA0($sp)
/* 78E8 */ addiu  $t6, $zero, 0x1
/* 78EC */ subu   $t9, $t6, $v0
/* 78F0 */ mtc1   $t9, $f8
/* 78F4 */ lw     $gp, 0x20($sp)
/* 78F8 */ addiu  $a0, $zero, 0x1
/* 78FC */ cvt.s.w $f18, $f8
/* 7900 */ lw     $at, GOT_ro($gp)
/* 7904 */ lw     $t9, GOT_func_800155C4($gp)
/* 7908 */ addiu  $a1, $zero, 0x3
/* 790C */ lwc1   $f16, %lo(ro_778)($at)
/* 7910 */ mul.s  $f4, $f18, $f16
/* 7914 */ jalr   $t9
/* 7918 */ swc1   $f4, 0x90($sp)
/* 791C */ lw     $gp, 0x20($sp)
/* 7920 */ mtc1   $v0, $f10
/* 7924 */ or     $a0, $zero, $zero
/* 7928 */ lw     $at, GOT_ro($gp)
/* 792C */ cvt.s.w $f6, $f10
/* 7930 */ lw     $t9, GOT_func_800155C4($gp)
/* 7934 */ lwc1   $f8, %lo(ro_77C)($at)
/* 7938 */ addiu  $a1, $zero, 0x2
/* 793C */ mul.s  $f18, $f6, $f8
/* 7940 */ jalr   $t9
/* 7944 */ swc1   $f18, 0x94($sp)
/* 7948 */ addiu  $t0, $zero, 0x1
/* 794C */ subu   $t7, $t0, $v0
/* 7950 */ mtc1   $t7, $f16
/* 7954 */ lw     $gp, 0x20($sp)
/* 7958 */ addiu  $t4, $zero, 0x96
/* 795C */ cvt.s.w $f4, $f16
/* 7960 */ lw     $at, GOT_ro($gp)
/* 7964 */ addiu  $t3, $zero, 0x108
/* 7968 */ addiu  $t5, $zero, 0x5C
/* 796C */ lwc1   $f10, %lo(ro_780)($at)
/* 7970 */ lw     $at, GOT_ro($gp)
/* 7974 */ sw     $t4, 0x74($sp)
/* 7978 */ mul.s  $f6, $f4, $f10
/* 797C */ lwc1   $f8, %lo(ro_784)($at)
/* 7980 */ sw     $t3, 0xB0($sp)
/* 7984 */ sh     $t5, 0xAE($sp)
/* 7988 */ swc1   $f8, 0xA8($sp)
/* 798C */ b      .LB820
/* 7990 */ swc1   $f6, 0x98($sp)
.L7994:
/* 7994 */ sh     $zero, 0x60($sp)
.L7998:
/* 7998 */ lw     $t9, GOT_func_800155C4($gp)
/* 799C */ lui    $at, 0xC120
/* 79A0 */ mtc1   $at, $f18
/* 79A4 */ or     $a0, $zero, $zero
/* 79A8 */ addiu  $a1, $zero, 0x4
/* 79AC */ jalr   $t9
/* 79B0 */ swc1   $f18, 0xA0($sp)
/* 79B4 */ addiu  $t1, $zero, 0x2
/* 79B8 */ subu   $t2, $t1, $v0
/* 79BC */ mtc1   $t2, $f16
/* 79C0 */ lw     $gp, 0x20($sp)
/* 79C4 */ addiu  $a0, $zero, 0x1
/* 79C8 */ cvt.s.w $f4, $f16
/* 79CC */ lw     $at, GOT_ro($gp)
/* 79D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 79D4 */ addiu  $a1, $zero, 0x2
/* 79D8 */ lwc1   $f10, %lo(ro_788)($at)
/* 79DC */ mul.s  $f6, $f4, $f10
/* 79E0 */ jalr   $t9
/* 79E4 */ swc1   $f6, 0x90($sp)
/* 79E8 */ lw     $gp, 0x20($sp)
/* 79EC */ mtc1   $v0, $f8
/* 79F0 */ or     $a0, $zero, $zero
/* 79F4 */ lw     $at, GOT_ro($gp)
/* 79F8 */ cvt.s.w $f18, $f8
/* 79FC */ lw     $t9, GOT_func_800155C4($gp)
/* 7A00 */ lwc1   $f16, %lo(ro_78C)($at)
/* 7A04 */ addiu  $a1, $zero, 0x4
/* 7A08 */ mul.s  $f4, $f18, $f16
/* 7A0C */ jalr   $t9
/* 7A10 */ swc1   $f4, 0x94($sp)
/* 7A14 */ addiu  $t8, $zero, 0x2
/* 7A18 */ subu   $t6, $t8, $v0
/* 7A1C */ mtc1   $t6, $f10
/* 7A20 */ lw     $gp, 0x20($sp)
/* 7A24 */ addiu  $t9, $zero, 0x3C
/* 7A28 */ cvt.s.w $f6, $f10
/* 7A2C */ lw     $at, GOT_ro($gp)
/* 7A30 */ lw     $t4, GOT_D_8008C9B4($gp)
/* 7A34 */ addiu  $t0, $zero, 0x108
/* 7A38 */ lwc1   $f8, %lo(ro_790)($at)
/* 7A3C */ lw     $at, GOT_ro($gp)
/* 7A40 */ lw     $t4, 0x0($t4)
/* 7A44 */ mul.s  $f18, $f6, $f8
/* 7A48 */ lwc1   $f16, %lo(ro_794)($at)
/* 7A4C */ addiu  $t7, $zero, 0x5C
/* 7A50 */ sw     $t9, 0x74($sp)
/* 7A54 */ sw     $t0, 0xB0($sp)
/* 7A58 */ sh     $t7, 0xAE($sp)
/* 7A5C */ swc1   $f16, 0xA8($sp)
/* 7A60 */ swc1   $f18, 0x98($sp)
/* 7A64 */ lw     $t3, 0x0($t4)
/* 7A68 */ addiu  $a0, $sp, 0x6C
/* 7A6C */ or     $a1, $zero, $zero
/* 7A70 */ lw     $t9, 0x8($t3)  # D_8008C9B4[1]
/* 7A74 */ jalr   $t9
/* 7A78 */ nop
/* 7A7C */ lh     $t5, 0x60($sp)
/* 7A80 */ lw     $gp, 0x20($sp)
/* 7A84 */ sh     $v0, 0x62($sp)
/* 7A88 */ addiu  $t1, $t5, 0x1
/* 7A8C */ sll    $t2, $t1, 16
/* 7A90 */ sra    $t8, $t2, 16
/* 7A94 */ slti   $at, $t8, 0x1E
/* 7A98 */ bnez   $at, .L7998
/* 7A9C */ sh     $t1, 0x60($sp)
/* 7AA0 */ b      .LB824
/* 7AA4 */ lw     $t8, 0xB0($sp)
.L7AA8:
/* 7AA8 */ lw     $t7, 0xD4($sp)
/* 7AAC */ lui    $t6, 0x10
/* 7AB0 */ ori    $t6, $t6, 0x100
/* 7AB4 */ addiu  $t0, $zero, 0x190
/* 7AB8 */ addiu  $at, $zero, 0x3D
/* 7ABC */ sw     $t6, 0xB0($sp)
/* 7AC0 */ bne    $t7, $at, .L7B60
/* 7AC4 */ sw     $t0, 0x74($sp)
/* 7AC8 */ lw     $t9, GOT_func_800155C4($gp)
/* 7ACC */ or     $a0, $zero, $zero
/* 7AD0 */ addiu  $a1, $zero, 0x14
/* 7AD4 */ jalr   $t9
/* 7AD8 */ nop
/* 7ADC */ mtc1   $v0, $f10
/* 7AE0 */ lui    $at, 0x4120
/* 7AE4 */ mtc1   $at, $f4
/* 7AE8 */ cvt.s.w $f6, $f10
/* 7AEC */ lw     $gp, 0x20($sp)
/* 7AF0 */ lui    $at, 0x420C
/* 7AF4 */ mtc1   $at, $f18
/* 7AF8 */ lw     $t9, GOT_func_800155C4($gp)
/* 7AFC */ or     $a0, $zero, $zero
/* 7B00 */ sub.s  $f8, $f4, $f6
/* 7B04 */ addiu  $a1, $zero, 0x14
/* 7B08 */ swc1   $f18, 0xA0($sp)
/* 7B0C */ jalr   $t9
/* 7B10 */ swc1   $f8, 0x9C($sp)
/* 7B14 */ mtc1   $v0, $f10
/* 7B18 */ lui    $at, 0x4120
/* 7B1C */ mtc1   $at, $f16
/* 7B20 */ cvt.s.w $f4, $f10
/* 7B24 */ lw     $gp, 0x20($sp)
/* 7B28 */ addiu  $a0, $zero, 0x1
/* 7B2C */ addiu  $a1, $zero, 0x3
/* 7B30 */ lw     $t9, GOT_func_800155C4($gp)
/* 7B34 */ sub.s  $f6, $f16, $f4
/* 7B38 */ jalr   $t9
/* 7B3C */ swc1   $f6, 0xA4($sp)
/* 7B40 */ lw     $gp, 0x20($sp)
/* 7B44 */ mtc1   $v0, $f8
/* 7B48 */ lw     $at, GOT_ro($gp)
/* 7B4C */ cvt.s.w $f18, $f8
/* 7B50 */ lwc1   $f10, %lo(ro_798)($at)
/* 7B54 */ mul.s  $f16, $f18, $f10
/* 7B58 */ b      .L7D70
/* 7B5C */ swc1   $f16, 0xA8($sp)
.L7B60:
/* 7B60 */ lw     $t4, 0xD4($sp)
/* 7B64 */ addiu  $at, $zero, 0x3E
/* 7B68 */ bnel   $t4, $at, .L7C0C
/* 7B6C */ lw     $t3, 0xD4($sp)
/* 7B70 */ lw     $t9, GOT_func_800155C4($gp)
/* 7B74 */ or     $a0, $zero, $zero
/* 7B78 */ addiu  $a1, $zero, 0x14
/* 7B7C */ jalr   $t9
/* 7B80 */ nop
/* 7B84 */ mtc1   $v0, $f6
/* 7B88 */ lui    $at, 0x4120
/* 7B8C */ mtc1   $at, $f4
/* 7B90 */ cvt.s.w $f8, $f6
/* 7B94 */ lw     $gp, 0x20($sp)
/* 7B98 */ lui    $at, 0x435C
/* 7B9C */ mtc1   $at, $f10
/* 7BA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 7BA4 */ or     $a0, $zero, $zero
/* 7BA8 */ sub.s  $f18, $f4, $f8
/* 7BAC */ addiu  $a1, $zero, 0x14
/* 7BB0 */ swc1   $f10, 0xA0($sp)
/* 7BB4 */ jalr   $t9
/* 7BB8 */ swc1   $f18, 0x9C($sp)
/* 7BBC */ mtc1   $v0, $f6
/* 7BC0 */ lui    $at, 0x4120
/* 7BC4 */ mtc1   $at, $f16
/* 7BC8 */ cvt.s.w $f4, $f6
/* 7BCC */ lw     $gp, 0x20($sp)
/* 7BD0 */ addiu  $a0, $zero, 0x1
/* 7BD4 */ addiu  $a1, $zero, 0x3
/* 7BD8 */ lw     $t9, GOT_func_800155C4($gp)
/* 7BDC */ sub.s  $f8, $f16, $f4
/* 7BE0 */ jalr   $t9
/* 7BE4 */ swc1   $f8, 0xA4($sp)
/* 7BE8 */ lw     $gp, 0x20($sp)
/* 7BEC */ mtc1   $v0, $f18
/* 7BF0 */ lw     $at, GOT_ro($gp)
/* 7BF4 */ cvt.s.w $f10, $f18
/* 7BF8 */ lwc1   $f6, %lo(ro_79C)($at)
/* 7BFC */ mul.s  $f16, $f10, $f6
/* 7C00 */ b      .L7D70
/* 7C04 */ swc1   $f16, 0xA8($sp)
/* 7C08 */ lw     $t3, 0xD4($sp)
.L7C0C:
/* 7C0C */ addiu  $at, $zero, 0x3F
/* 7C10 */ bne    $t3, $at, .L7C68
/* 7C14 */ addiu  $t9, $zero, 0x64
/* 7C18 */ sw     $t9, 0x74($sp)
/* 7C1C */ lw     $t9, GOT_func_800155C4($gp)
/* 7C20 */ lui    $at, 0xC190
/* 7C24 */ mtc1   $zero, $f4
/* 7C28 */ mtc1   $at, $f8
/* 7C2C */ mtc1   $zero, $f18
/* 7C30 */ addiu  $a0, $zero, 0x1
/* 7C34 */ addiu  $a1, $zero, 0x3
/* 7C38 */ swc1   $f4, 0x9C($sp)
/* 7C3C */ swc1   $f8, 0xA0($sp)
/* 7C40 */ jalr   $t9
/* 7C44 */ swc1   $f18, 0xA4($sp)
/* 7C48 */ lw     $gp, 0x20($sp)
/* 7C4C */ mtc1   $v0, $f10
/* 7C50 */ lw     $at, GOT_ro($gp)
/* 7C54 */ cvt.s.w $f6, $f10
/* 7C58 */ lwc1   $f16, %lo(ro_7A0)($at)
/* 7C5C */ mul.s  $f4, $f6, $f16
/* 7C60 */ b      .L7D70
/* 7C64 */ swc1   $f4, 0xA8($sp)
.L7C68:
/* 7C68 */ lw     $t5, 0xD4($sp)
/* 7C6C */ addiu  $at, $zero, 0x43
/* 7C70 */ bne    $t5, $at, .L7CF4
/* 7C74 */ lui    $at, 0x42DC
/* 7C78 */ mtc1   $at, $f8
/* 7C7C */ lw     $t9, GOT_func_800155C4($gp)
/* 7C80 */ lui    $at, 0x4270
/* 7C84 */ mtc1   $at, $f18
/* 7C88 */ or     $a0, $zero, $zero
/* 7C8C */ addiu  $a1, $zero, 0x78
/* 7C90 */ swc1   $f8, 0x9C($sp)
/* 7C94 */ jalr   $t9
/* 7C98 */ swc1   $f18, 0xA0($sp)
/* 7C9C */ mtc1   $v0, $f10
/* 7CA0 */ lui    $at, 0xC1A0
/* 7CA4 */ mtc1   $at, $f16
/* 7CA8 */ cvt.s.w $f6, $f10
/* 7CAC */ lw     $gp, 0x20($sp)
/* 7CB0 */ addiu  $a0, $zero, 0x1
/* 7CB4 */ addiu  $a1, $zero, 0x8
/* 7CB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 7CBC */ add.s  $f4, $f6, $f16
/* 7CC0 */ jalr   $t9
/* 7CC4 */ swc1   $f4, 0xA4($sp)
/* 7CC8 */ lw     $gp, 0x20($sp)
/* 7CCC */ mtc1   $v0, $f8
/* 7CD0 */ lw     $t1, 0xB0($sp)
/* 7CD4 */ lw     $at, GOT_ro($gp)
/* 7CD8 */ cvt.s.w $f18, $f8
/* 7CDC */ ori    $t2, $t1, 0x8
/* 7CE0 */ lwc1   $f10, %lo(ro_7A4)($at)
/* 7CE4 */ sw     $t2, 0xB0($sp)
/* 7CE8 */ mul.s  $f6, $f18, $f10
/* 7CEC */ b      .L7D70
/* 7CF0 */ swc1   $f6, 0xA8($sp)
.L7CF4:
/* 7CF4 */ lw     $t8, 0xD4($sp)
/* 7CF8 */ addiu  $at, $zero, 0x44
/* 7CFC */ bne    $t8, $at, .L7D70
/* 7D00 */ lui    $at, 0x42DC
/* 7D04 */ mtc1   $at, $f16
/* 7D08 */ lw     $t9, GOT_func_800155C4($gp)
/* 7D0C */ lui    $at, 0x42AA
/* 7D10 */ mtc1   $at, $f4
/* 7D14 */ or     $a0, $zero, $zero
/* 7D18 */ addiu  $a1, $zero, 0x78
/* 7D1C */ swc1   $f16, 0x9C($sp)
/* 7D20 */ jalr   $t9
/* 7D24 */ swc1   $f4, 0xA0($sp)
/* 7D28 */ lw     $gp, 0x20($sp)
/* 7D2C */ mtc1   $v0, $f8
/* 7D30 */ addiu  $a0, $zero, 0x1
/* 7D34 */ lw     $at, GOT_ro($gp)
/* 7D38 */ cvt.s.w $f18, $f8
/* 7D3C */ lw     $t9, GOT_func_800155C4($gp)
/* 7D40 */ lwc1   $f10, %lo(ro_7A8)($at)
/* 7D44 */ addiu  $a1, $zero, 0x8
/* 7D48 */ swc1   $f10, 0x94($sp)
/* 7D4C */ jalr   $t9
/* 7D50 */ swc1   $f18, 0xA4($sp)
/* 7D54 */ lw     $gp, 0x20($sp)
/* 7D58 */ mtc1   $v0, $f6
/* 7D5C */ lw     $at, GOT_ro($gp)
/* 7D60 */ cvt.s.w $f16, $f6
/* 7D64 */ lwc1   $f4, %lo(ro_7AC)($at)
/* 7D68 */ mul.s  $f8, $f16, $f4
/* 7D6C */ swc1   $f8, 0xA8($sp)
.L7D70:
/* 7D70 */ lw     $t7, 0xB0($sp)
/* 7D74 */ lw     $t4, 0xDC($sp)
/* 7D78 */ addiu  $t6, $zero, 0x20
/* 7D7C */ addiu  $t0, $zero, 0x5F
/* 7D80 */ or     $t3, $t7, $t4
/* 7D84 */ andi   $t9, $t3, 0x1
/* 7D88 */ sb     $t6, 0xCD($sp)
/* 7D8C */ sh     $t0, 0xAE($sp)
/* 7D90 */ beqz   $t9, .L7E08
/* 7D94 */ sw     $t3, 0xB0($sp)
/* 7D98 */ lw     $t5, 0x6C($sp)
/* 7D9C */ beql   $t5, $zero, .L7DDC
/* 7DA0 */ lwc1   $f16, 0x9C($sp)
/* 7DA4 */ lwc1   $f18, 0x9C($sp)
/* 7DA8 */ lwc1   $f10, 0x18($t5)
/* 7DAC */ lwc1   $f16, 0xA0($sp)
/* 7DB0 */ add.s  $f6, $f18, $f10
/* 7DB4 */ lwc1   $f18, 0xA4($sp)
/* 7DB8 */ swc1   $f6, 0x9C($sp)
/* 7DBC */ lwc1   $f4, 0x1C($t5)
/* 7DC0 */ add.s  $f8, $f16, $f4
/* 7DC4 */ swc1   $f8, 0xA0($sp)
/* 7DC8 */ lwc1   $f10, 0x20($t5)
/* 7DCC */ add.s  $f6, $f18, $f10
/* 7DD0 */ b      .L7E08
/* 7DD4 */ swc1   $f6, 0xA4($sp)
/* 7DD8 */ lwc1   $f16, 0x9C($sp)
.L7DDC:
/* 7DDC */ lwc1   $f4, 0x84($sp)
/* 7DE0 */ lwc1   $f18, 0xA0($sp)
/* 7DE4 */ lwc1   $f10, 0x88($sp)
/* 7DE8 */ add.s  $f8, $f16, $f4
/* 7DEC */ lwc1   $f4, 0x8C($sp)
/* 7DF0 */ lwc1   $f16, 0xA4($sp)
/* 7DF4 */ add.s  $f6, $f18, $f10
/* 7DF8 */ swc1   $f8, 0x9C($sp)
/* 7DFC */ add.s  $f8, $f16, $f4
/* 7E00 */ swc1   $f6, 0xA0($sp)
/* 7E04 */ swc1   $f8, 0xA4($sp)
.L7E08:
/* 7E08 */ lw     $t1, 0xD4($sp)
/* 7E0C */ addiu  $at, $zero, 0x3E
/* 7E10 */ beq    $t1, $at, .L7E20
/* 7E14 */ addiu  $at, $zero, 0x3F
/* 7E18 */ bnel   $t1, $at, .LB824
/* 7E1C */ lw     $t8, 0xB0($sp)
.L7E20:
/* 7E20 */ lw     $t2, 0xB0($sp)
/* 7E24 */ lui    $at, 0x800
/* 7E28 */ or     $t8, $t2, $at
/* 7E2C */ b      .LB820
/* 7E30 */ sw     $t8, 0xB0($sp)
.L7E34:
/* 7E34 */ lw     $t6, 0xD8($sp)
/* 7E38 */ bnez   $t6, .L7EA0
/* 7E3C */ nop
/* 7E40 */ mtc1   $zero, $f18
/* 7E44 */ lw     $at, GOT_bss($gp)
/* 7E48 */ mtc1   $zero, $f10
/* 7E4C */ mtc1   $zero, $f6
/* 7E50 */ swc1   $f18, %lo(bss_C)($at)
/* 7E54 */ lw     $at, GOT_bss($gp)
/* 7E58 */ lw     $t0, GOT_bss($gp)
/* 7E5C */ swc1   $f10, %lo(bss_10)($at)
/* 7E60 */ lw     $at, GOT_bss($gp)
/* 7E64 */ addiu  $t0, $t0, %lo(bss_0)
/* 7E68 */ sw     $t0, 0xD8($sp)
/* 7E6C */ swc1   $f6, %lo(bss_14)($at)
/* 7E70 */ lui    $at, 0x3F80
/* 7E74 */ mtc1   $at, $f16
/* 7E78 */ lw     $at, GOT_bss($gp)
/* 7E7C */ swc1   $f16, %lo(bss_8)($at)
/* 7E80 */ lw     $at, GOT_bss($gp)
/* 7E84 */ sh     $zero, %lo(bss_0)($at)
/* 7E88 */ lw     $at, GOT_bss($gp)
/* 7E8C */ sh     $zero, %lo(bss_2)($at)
/* 7E90 */ lw     $at, GOT_bss($gp)
/* 7E94 */ sh     $zero, %lo(bss_4)($at)
/* 7E98 */ lw     $at, GOT_bss($gp)
/* 7E9C */ sh     $zero, %lo(bss_6)($at)
.L7EA0:
/* 7EA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 7EA4 */ mtc1   $zero, $f4
/* 7EA8 */ addiu  $a0, $zero, 0x1
/* 7EAC */ addiu  $a1, $zero, 0xA
/* 7EB0 */ jalr   $t9
/* 7EB4 */ swc1   $f4, 0xA0($sp)
/* 7EB8 */ lw     $gp, 0x20($sp)
/* 7EBC */ mtc1   $v0, $f8
/* 7EC0 */ mtc1   $zero, $f16
/* 7EC4 */ lw     $at, GOT_ro($gp)
/* 7EC8 */ cvt.s.w $f18, $f8
/* 7ECC */ lw     $t9, GOT_func_800155C4($gp)
/* 7ED0 */ lwc1   $f10, %lo(ro_7B0)($at)
/* 7ED4 */ lui    $at, 0x3F00
/* 7ED8 */ mtc1   $zero, $f4
/* 7EDC */ mtc1   $zero, $f8
/* 7EE0 */ mul.s  $f6, $f18, $f10
/* 7EE4 */ mtc1   $at, $f18
/* 7EE8 */ or     $a0, $zero, $zero
/* 7EEC */ addiu  $a1, $zero, 0xFA0
/* 7EF0 */ swc1   $f16, 0x48($sp)
/* 7EF4 */ swc1   $f4, 0x4C($sp)
/* 7EF8 */ swc1   $f8, 0x50($sp)
/* 7EFC */ swc1   $f6, 0x94($sp)
/* 7F00 */ jalr   $t9
/* 7F04 */ swc1   $f18, 0x44($sp)
/* 7F08 */ lw     $gp, 0x20($sp)
/* 7F0C */ addiu  $t7, $zero, 0x7D0
/* 7F10 */ subu   $t4, $t7, $v0
/* 7F14 */ lw     $t9, GOT_func_800155C4($gp)
/* 7F18 */ sh     $t4, 0x40($sp)
/* 7F1C */ or     $a0, $zero, $zero
/* 7F20 */ jalr   $t9
/* 7F24 */ addiu  $a1, $zero, 0xFA0
/* 7F28 */ lw     $gp, 0x20($sp)
/* 7F2C */ addiu  $t3, $zero, 0x7D0
/* 7F30 */ subu   $t9, $t3, $v0
/* 7F34 */ sh     $t9, 0x3E($sp)
/* 7F38 */ lw     $t9, GOT_func_800155C4($gp)
/* 7F3C */ or     $a0, $zero, $zero
/* 7F40 */ addiu  $a1, $zero, 0xFA0
/* 7F44 */ jalr   $t9
/* 7F48 */ nop
/* 7F4C */ lw     $gp, 0x20($sp)
/* 7F50 */ addiu  $t5, $zero, 0x7D0
/* 7F54 */ subu   $t1, $t5, $v0
/* 7F58 */ lw     $t9, GOT_func_80015DAC($gp)
/* 7F5C */ or     $a1, $sp, $zero
/* 7F60 */ sh     $t1, 0x3C($sp)
/* 7F64 */ addiu  $a1, $a1, 0x90
/* 7F68 */ jalr   $t9
/* 7F6C */ addiu  $a0, $sp, 0x3C
/* 7F70 */ lw     $gp, 0x20($sp)
/* 7F74 */ addiu  $t2, $zero, 0x50
/* 7F78 */ addiu  $t8, $zero, 0x8
/* 7F7C */ lw     $at, GOT_ro($gp)
/* 7F80 */ addiu  $t6, $zero, 0x100
/* 7F84 */ addiu  $t0, $zero, 0xDD
/* 7F88 */ lwc1   $f10, %lo(ro_7B4)($at)
/* 7F8C */ sw     $t2, 0x74($sp)
/* 7F90 */ sb     $t8, 0xCD($sp)
/* 7F94 */ sw     $t6, 0xB0($sp)
/* 7F98 */ sh     $t0, 0xAE($sp)
/* 7F9C */ b      .LB820
/* 7FA0 */ swc1   $f10, 0xA8($sp)
.L7FA4:
/* 7FA4 */ lw     $t9, GOT_func_80015584($gp)
/* 7FA8 */ lui    $a0, 0x4
/* 7FAC */ ori    $a0, $a0, 0x233D
/* 7FB0 */ jalr   $t9
/* 7FB4 */ nop
/* 7FB8 */ lw     $gp, 0x20($sp)
/* 7FBC */ sh     $zero, 0x60($sp)
.L7FC0:
/* 7FC0 */ lw     $t9, GOT_func_800155C4($gp)
/* 7FC4 */ lui    $at, 0x420C
/* 7FC8 */ mtc1   $at, $f6
/* 7FCC */ or     $a0, $zero, $zero
/* 7FD0 */ addiu  $a1, $zero, 0xA0
/* 7FD4 */ jalr   $t9
/* 7FD8 */ swc1   $f6, 0xA0($sp)
/* 7FDC */ addiu  $t7, $zero, 0x50
/* 7FE0 */ subu   $t4, $t7, $v0
/* 7FE4 */ mtc1   $t4, $f16
/* 7FE8 */ lw     $gp, 0x20($sp)
/* 7FEC */ or     $a0, $zero, $zero
/* 7FF0 */ cvt.s.w $f4, $f16
/* 7FF4 */ lw     $at, GOT_ro($gp)
/* 7FF8 */ lw     $t9, GOT_func_800155C4($gp)
/* 7FFC */ addiu  $a1, $zero, 0xA0
/* 8000 */ lwc1   $f8, %lo(ro_7B8)($at)
/* 8004 */ mul.s  $f18, $f4, $f8
/* 8008 */ jalr   $t9
/* 800C */ swc1   $f18, 0x90($sp)
/* 8010 */ addiu  $t3, $zero, 0x50
/* 8014 */ subu   $t9, $t3, $v0
/* 8018 */ mtc1   $t9, $f10
/* 801C */ lw     $gp, 0x20($sp)
/* 8020 */ addiu  $a0, $zero, 0x1
/* 8024 */ cvt.s.w $f6, $f10
/* 8028 */ lw     $at, GOT_ro($gp)
/* 802C */ lw     $t9, GOT_func_800155C4($gp)
/* 8030 */ addiu  $a1, $zero, 0x4
/* 8034 */ lwc1   $f16, %lo(ro_7BC)($at)
/* 8038 */ lw     $at, GOT_ro($gp)
/* 803C */ mul.s  $f4, $f6, $f16
/* 8040 */ lwc1   $f8, %lo(ro_7C0)($at)
/* 8044 */ swc1   $f8, 0xA8($sp)
/* 8048 */ jalr   $t9
/* 804C */ swc1   $f4, 0x98($sp)
/* 8050 */ mtc1   $v0, $f18
/* 8054 */ lui    $at, 0x4204
/* 8058 */ mtc1   $at, $f6
/* 805C */ cvt.s.w $f10, $f18
/* 8060 */ lw     $t6, 0x6C($sp)
/* 8064 */ lui    $t2, 0x10
/* 8068 */ ori    $t2, $t2, 0x11
/* 806C */ addiu  $t8, $zero, 0x30
/* 8070 */ lw     $gp, 0x20($sp)
/* 8074 */ mul.s  $f16, $f10, $f6
/* 8078 */ sw     $t2, 0xB0($sp)
/* 807C */ sh     $t8, 0xAE($sp)
/* 8080 */ trunc.w.s $f4, $f16
/* 8084 */ mfc1   $t1, $f4
/* 8088 */ beqz   $t6, .L80C4
/* 808C */ sw     $t1, 0x74($sp)
/* 8090 */ lwc1   $f8, 0x9C($sp)
/* 8094 */ lwc1   $f18, 0xC($t6)
/* 8098 */ lwc1   $f6, 0xA0($sp)
/* 809C */ add.s  $f10, $f8, $f18
/* 80A0 */ lwc1   $f8, 0xA4($sp)
/* 80A4 */ swc1   $f10, 0x9C($sp)
/* 80A8 */ lwc1   $f16, 0x10($t6)
/* 80AC */ add.s  $f4, $f6, $f16
/* 80B0 */ swc1   $f4, 0xA0($sp)
/* 80B4 */ lwc1   $f18, 0x14($t6)
/* 80B8 */ add.s  $f10, $f8, $f18
/* 80BC */ b      .L80F4
/* 80C0 */ swc1   $f10, 0xA4($sp)
.L80C4:
/* 80C4 */ lwc1   $f6, 0x9C($sp)
/* 80C8 */ lwc1   $f16, 0x84($sp)
/* 80CC */ lwc1   $f8, 0xA0($sp)
/* 80D0 */ lwc1   $f18, 0x88($sp)
/* 80D4 */ add.s  $f4, $f6, $f16
/* 80D8 */ lwc1   $f16, 0x8C($sp)
/* 80DC */ lwc1   $f6, 0xA4($sp)
/* 80E0 */ add.s  $f10, $f8, $f18
/* 80E4 */ swc1   $f4, 0x9C($sp)
/* 80E8 */ add.s  $f4, $f6, $f16
/* 80EC */ swc1   $f10, 0xA0($sp)
/* 80F0 */ swc1   $f4, 0xA4($sp)
.L80F4:
/* 80F4 */ lw     $t0, GOT_D_8008C9B4($gp)
/* 80F8 */ addiu  $a0, $sp, 0x6C
/* 80FC */ or     $a1, $zero, $zero
/* 8100 */ lw     $t0, 0x0($t0)
/* 8104 */ lw     $t7, 0x0($t0)
/* 8108 */ lw     $t9, 0x8($t7)  # D_8008C9B4[1]
/* 810C */ jalr   $t9
/* 8110 */ nop
/* 8114 */ lh     $t4, 0x60($sp)
/* 8118 */ lw     $gp, 0x20($sp)
/* 811C */ sh     $v0, 0x62($sp)
/* 8120 */ addiu  $t3, $t4, 0x1
/* 8124 */ sll    $t5, $t3, 16
/* 8128 */ sra    $t1, $t5, 16
/* 812C */ slti   $at, $t1, 0x28
/* 8130 */ bnez   $at, .L7FC0
/* 8134 */ sh     $t3, 0x60($sp)
/* 8138 */ b      .LB824
/* 813C */ lw     $t8, 0xB0($sp)
.L8140:
/* 8140 */ lw     $t9, GOT_func_800155C4($gp)
/* 8144 */ or     $a0, $zero, $zero
/* 8148 */ addiu  $a1, $zero, 0x3C
/* 814C */ jalr   $t9
/* 8150 */ nop
/* 8154 */ addiu  $t2, $zero, 0x1E
/* 8158 */ subu   $t8, $t2, $v0
/* 815C */ mtc1   $t8, $f8
/* 8160 */ lw     $gp, 0x20($sp)
/* 8164 */ or     $a0, $zero, $zero
/* 8168 */ cvt.s.w $f18, $f8
/* 816C */ lw     $at, GOT_ro($gp)
/* 8170 */ lw     $t9, GOT_func_800155C4($gp)
/* 8174 */ addiu  $a1, $zero, 0x3C
/* 8178 */ lwc1   $f10, %lo(ro_7C4)($at)
/* 817C */ lui    $at, 0x4230
/* 8180 */ mtc1   $at, $f16
/* 8184 */ mul.s  $f6, $f18, $f10
/* 8188 */ swc1   $f16, 0xA0($sp)
/* 818C */ jalr   $t9
/* 8190 */ swc1   $f6, 0x9C($sp)
/* 8194 */ addiu  $t6, $zero, 0x1E
/* 8198 */ subu   $t0, $t6, $v0
/* 819C */ mtc1   $t0, $f4
/* 81A0 */ lw     $gp, 0x20($sp)
/* 81A4 */ addiu  $a0, $zero, 0x28
/* 81A8 */ cvt.s.w $f8, $f4
/* 81AC */ lw     $at, GOT_ro($gp)
/* 81B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 81B4 */ addiu  $a1, $zero, 0x50
/* 81B8 */ lwc1   $f18, %lo(ro_7C8)($at)
/* 81BC */ mul.s  $f10, $f8, $f18
/* 81C0 */ jalr   $t9
/* 81C4 */ swc1   $f10, 0xA4($sp)
/* 81C8 */ lw     $gp, 0x20($sp)
/* 81CC */ mtc1   $v0, $f6
/* 81D0 */ addiu  $a0, $zero, 0x28
/* 81D4 */ lw     $at, GOT_ro($gp)
/* 81D8 */ cvt.s.w $f16, $f6
/* 81DC */ lw     $t9, GOT_func_800155C4($gp)
/* 81E0 */ lwc1   $f4, %lo(ro_7CC)($at)
/* 81E4 */ addiu  $a1, $zero, 0x50
/* 81E8 */ mul.s  $f8, $f16, $f4
/* 81EC */ jalr   $t9
/* 81F0 */ swc1   $f8, 0x94($sp)
/* 81F4 */ lw     $gp, 0x20($sp)
/* 81F8 */ mtc1   $v0, $f18
/* 81FC */ addiu  $a0, $zero, 0x28
/* 8200 */ lw     $at, GOT_ro($gp)
/* 8204 */ cvt.s.w $f10, $f18
/* 8208 */ lw     $t9, GOT_func_800155C4($gp)
/* 820C */ lwc1   $f6, %lo(ro_7D0)($at)
/* 8210 */ addiu  $a1, $zero, 0x50
/* 8214 */ mul.s  $f16, $f10, $f6
/* 8218 */ jalr   $t9
/* 821C */ swc1   $f16, 0xA8($sp)
/* 8220 */ lui    $t7, 0x8040
/* 8224 */ ori    $t7, $t7, 0x1
/* 8228 */ addiu  $t9, $zero, 0x47
/* 822C */ lw     $gp, 0x20($sp)
/* 8230 */ sw     $v0, 0x74($sp)
/* 8234 */ sb     $zero, 0xCD($sp)
/* 8238 */ sw     $t7, 0xB0($sp)
/* 823C */ b      .LB820
/* 8240 */ sh     $t9, 0xAE($sp)
.L8244:
/* 8244 */ lw     $t9, GOT_func_800155C4($gp)
/* 8248 */ or     $a0, $zero, $zero
/* 824C */ addiu  $a1, $zero, 0x3C
/* 8250 */ jalr   $t9
/* 8254 */ nop
/* 8258 */ addiu  $t4, $zero, 0x1E
/* 825C */ subu   $t3, $t4, $v0
/* 8260 */ mtc1   $t3, $f4
/* 8264 */ lw     $gp, 0x20($sp)
/* 8268 */ or     $a0, $zero, $zero
/* 826C */ cvt.s.w $f8, $f4
/* 8270 */ lw     $at, GOT_ro($gp)
/* 8274 */ lw     $t9, GOT_func_800155C4($gp)
/* 8278 */ addiu  $a1, $zero, 0x3C
/* 827C */ lwc1   $f18, %lo(ro_7D4)($at)
/* 8280 */ lui    $at, 0x4120
/* 8284 */ mtc1   $at, $f6
/* 8288 */ mul.s  $f10, $f8, $f18
/* 828C */ swc1   $f6, 0xA0($sp)
/* 8290 */ jalr   $t9
/* 8294 */ swc1   $f10, 0x9C($sp)
/* 8298 */ addiu  $t5, $zero, 0x1E
/* 829C */ subu   $t1, $t5, $v0
/* 82A0 */ mtc1   $t1, $f16
/* 82A4 */ lw     $gp, 0x20($sp)
/* 82A8 */ addiu  $a0, $zero, 0x28
/* 82AC */ cvt.s.w $f4, $f16
/* 82B0 */ lw     $at, GOT_ro($gp)
/* 82B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 82B8 */ addiu  $a1, $zero, 0x50
/* 82BC */ lwc1   $f8, %lo(ro_7D8)($at)
/* 82C0 */ mul.s  $f18, $f4, $f8
/* 82C4 */ jalr   $t9
/* 82C8 */ swc1   $f18, 0xA4($sp)
/* 82CC */ lw     $gp, 0x20($sp)
/* 82D0 */ mtc1   $v0, $f10
/* 82D4 */ addiu  $a0, $zero, 0x28
/* 82D8 */ lw     $at, GOT_ro($gp)
/* 82DC */ cvt.s.w $f6, $f10
/* 82E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 82E4 */ lwc1   $f16, %lo(ro_7DC)($at)
/* 82E8 */ addiu  $a1, $zero, 0x50
/* 82EC */ mul.s  $f4, $f6, $f16
/* 82F0 */ jalr   $t9
/* 82F4 */ swc1   $f4, 0x94($sp)
/* 82F8 */ lw     $gp, 0x20($sp)
/* 82FC */ mtc1   $v0, $f8
/* 8300 */ lui    $t8, 0x8040
/* 8304 */ lw     $at, GOT_ro($gp)
/* 8308 */ cvt.s.w $f18, $f8
/* 830C */ addiu  $t2, $zero, 0xB4
/* 8310 */ lwc1   $f10, %lo(ro_7E0)($at)
/* 8314 */ ori    $t8, $t8, 0x200
/* 8318 */ addiu  $t6, $zero, 0x47
/* 831C */ sw     $t2, 0x74($sp)
/* 8320 */ mul.s  $f6, $f18, $f10
/* 8324 */ sb     $zero, 0xCD($sp)
/* 8328 */ sw     $t8, 0xB0($sp)
/* 832C */ sh     $t6, 0xAE($sp)
/* 8330 */ b      .LB820
/* 8334 */ swc1   $f6, 0xA8($sp)
.L8338:
/* 8338 */ lw     $t9, GOT_func_800155C4($gp)
/* 833C */ or     $a0, $zero, $zero
/* 8340 */ addiu  $a1, $zero, 0x3C
/* 8344 */ jalr   $t9
/* 8348 */ nop
/* 834C */ addiu  $t0, $zero, 0x1E
/* 8350 */ subu   $t7, $t0, $v0
/* 8354 */ mtc1   $t7, $f16
/* 8358 */ lw     $gp, 0x20($sp)
/* 835C */ or     $a0, $zero, $zero
/* 8360 */ cvt.s.w $f4, $f16
/* 8364 */ lw     $at, GOT_ro($gp)
/* 8368 */ lw     $t9, GOT_func_800155C4($gp)
/* 836C */ addiu  $a1, $zero, 0x3C
/* 8370 */ lwc1   $f8, %lo(ro_7E4)($at)
/* 8374 */ lui    $at, 0x41A0
/* 8378 */ mtc1   $at, $f10
/* 837C */ mul.s  $f18, $f4, $f8
/* 8380 */ swc1   $f10, 0xA0($sp)
/* 8384 */ jalr   $t9
/* 8388 */ swc1   $f18, 0x9C($sp)
/* 838C */ addiu  $t9, $zero, 0x1E
/* 8390 */ subu   $t4, $t9, $v0
/* 8394 */ mtc1   $t4, $f6
/* 8398 */ lw     $gp, 0x20($sp)
/* 839C */ addiu  $a0, $zero, 0x28
/* 83A0 */ cvt.s.w $f16, $f6
/* 83A4 */ lw     $at, GOT_ro($gp)
/* 83A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 83AC */ addiu  $a1, $zero, 0x50
/* 83B0 */ lwc1   $f4, %lo(ro_7E8)($at)
/* 83B4 */ mul.s  $f8, $f16, $f4
/* 83B8 */ jalr   $t9
/* 83BC */ swc1   $f8, 0xA4($sp)
/* 83C0 */ lw     $gp, 0x20($sp)
/* 83C4 */ mtc1   $v0, $f18
/* 83C8 */ addiu  $a0, $zero, 0x28
/* 83CC */ lw     $at, GOT_ro($gp)
/* 83D0 */ cvt.s.w $f10, $f18
/* 83D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 83D8 */ lwc1   $f6, %lo(ro_7EC)($at)
/* 83DC */ addiu  $a1, $zero, 0x50
/* 83E0 */ mul.s  $f16, $f10, $f6
/* 83E4 */ jalr   $t9
/* 83E8 */ swc1   $f16, 0x94($sp)
/* 83EC */ lw     $gp, 0x20($sp)
/* 83F0 */ mtc1   $v0, $f4
/* 83F4 */ lui    $t5, 0x8040
/* 83F8 */ lw     $at, GOT_ro($gp)
/* 83FC */ cvt.s.w $f8, $f4
/* 8400 */ addiu  $t3, $zero, 0x78
/* 8404 */ lwc1   $f18, %lo(ro_7F0)($at)
/* 8408 */ ori    $t5, $t5, 0x201
/* 840C */ addiu  $t1, $zero, 0x47
/* 8410 */ sw     $t3, 0x74($sp)
/* 8414 */ mul.s  $f10, $f8, $f18
/* 8418 */ sb     $zero, 0xCD($sp)
/* 841C */ sw     $t5, 0xB0($sp)
/* 8420 */ sh     $t1, 0xAE($sp)
/* 8424 */ b      .LB820
/* 8428 */ swc1   $f10, 0xA8($sp)
.L842C:
/* 842C */ lw     $t9, GOT_func_800155C4($gp)
/* 8430 */ or     $a0, $zero, $zero
/* 8434 */ addiu  $a1, $zero, 0x3C
/* 8438 */ jalr   $t9
/* 843C */ nop
/* 8440 */ addiu  $t2, $zero, 0x1E
/* 8444 */ subu   $t8, $t2, $v0
/* 8448 */ mtc1   $t8, $f6
/* 844C */ lw     $gp, 0x20($sp)
/* 8450 */ or     $a0, $zero, $zero
/* 8454 */ cvt.s.w $f16, $f6
/* 8458 */ lw     $at, GOT_ro($gp)
/* 845C */ lw     $t9, GOT_func_800155C4($gp)
/* 8460 */ addiu  $a1, $zero, 0x3C
/* 8464 */ lwc1   $f4, %lo(ro_7F4)($at)
/* 8468 */ mul.s  $f8, $f16, $f4
/* 846C */ jalr   $t9
/* 8470 */ swc1   $f8, 0x9C($sp)
/* 8474 */ addiu  $t6, $zero, 0x1E
/* 8478 */ subu   $t0, $t6, $v0
/* 847C */ mtc1   $t0, $f18
/* 8480 */ lw     $gp, 0x20($sp)
/* 8484 */ addiu  $a0, $zero, 0x28
/* 8488 */ cvt.s.w $f10, $f18
/* 848C */ lw     $at, GOT_ro($gp)
/* 8490 */ lw     $t9, GOT_func_800155C4($gp)
/* 8494 */ addiu  $a1, $zero, 0x50
/* 8498 */ lwc1   $f6, %lo(ro_7F8)($at)
/* 849C */ mul.s  $f16, $f10, $f6
/* 84A0 */ jalr   $t9
/* 84A4 */ swc1   $f16, 0xA4($sp)
/* 84A8 */ lw     $gp, 0x20($sp)
/* 84AC */ mtc1   $v0, $f4
/* 84B0 */ addiu  $a0, $zero, 0x28
/* 84B4 */ lw     $at, GOT_ro($gp)
/* 84B8 */ cvt.s.w $f8, $f4
/* 84BC */ lw     $t9, GOT_func_800155C4($gp)
/* 84C0 */ lwc1   $f18, %lo(ro_7FC)($at)
/* 84C4 */ addiu  $a1, $zero, 0x50
/* 84C8 */ mul.s  $f10, $f8, $f18
/* 84CC */ jalr   $t9
/* 84D0 */ swc1   $f10, 0x94($sp)
/* 84D4 */ lw     $gp, 0x20($sp)
/* 84D8 */ mtc1   $v0, $f6
/* 84DC */ lui    $t9, 0x8000
/* 84E0 */ lw     $at, GOT_ro($gp)
/* 84E4 */ cvt.s.w $f16, $f6
/* 84E8 */ ori    $t9, $t9, 0x201
/* 84EC */ lwc1   $f4, %lo(ro_800)($at)
/* 84F0 */ sw     $t9, 0xB0($sp)
/* 84F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 84F8 */ addiu  $t7, $zero, 0xD2
/* 84FC */ mul.s  $f8, $f16, $f4
/* 8500 */ sw     $t7, 0x74($sp)
/* 8504 */ or     $a0, $zero, $zero
/* 8508 */ addiu  $a1, $zero, 0x3
/* 850C */ jalr   $t9
/* 8510 */ swc1   $f8, 0xA8($sp)
/* 8514 */ addiu  $t4, $v0, 0xDD
/* 8518 */ sh     $t4, 0xAE($sp)
/* 851C */ b      .LB820
/* 8520 */ lw     $gp, 0x20($sp)
.L8524:
/* 8524 */ lw     $at, GOT_ro($gp)
/* 8528 */ lui    $t5, 0x810
/* 852C */ addiu  $t3, $zero, 0x30
/* 8530 */ lwc1   $f18, %lo(ro_804)($at)
/* 8534 */ ori    $t5, $t5, 0x210
/* 8538 */ addiu  $t1, $zero, 0x5E
/* 853C */ sw     $t3, 0x74($sp)
/* 8540 */ sb     $zero, 0xCD($sp)
/* 8544 */ sw     $t5, 0xB0($sp)
/* 8548 */ sh     $t1, 0xAE($sp)
/* 854C */ b      .LB820
/* 8550 */ swc1   $f18, 0xA8($sp)
.L8554:
/* 8554 */ lw     $t9, GOT_func_800155C4($gp)
/* 8558 */ or     $a0, $zero, $zero
/* 855C */ addiu  $a1, $zero, 0x64
/* 8560 */ jalr   $t9
/* 8564 */ nop
/* 8568 */ lw     $gp, 0x20($sp)
/* 856C */ mtc1   $v0, $f10
/* 8570 */ lui    $t8, 0x810
/* 8574 */ lw     $at, GOT_ro($gp)
/* 8578 */ cvt.s.w $f6, $f10
/* 857C */ addiu  $t2, $zero, 0x30
/* 8580 */ lwc1   $f16, %lo(ro_808)($at)
/* 8584 */ ori    $t8, $t8, 0x210
/* 8588 */ addiu  $t6, $zero, 0x5E
/* 858C */ sw     $t2, 0x74($sp)
/* 8590 */ swc1   $f6, 0xA0($sp)
/* 8594 */ sb     $zero, 0xCD($sp)
/* 8598 */ sw     $t8, 0xB0($sp)
/* 859C */ sh     $t6, 0xAE($sp)
/* 85A0 */ b      .LB820
/* 85A4 */ swc1   $f16, 0xA8($sp)
.L85A8:
/* 85A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 85AC */ addiu  $a0, $zero, -0x4
/* 85B0 */ addiu  $a1, $zero, 0x4
/* 85B4 */ jalr   $t9
/* 85B8 */ nop
/* 85BC */ mtc1   $v0, $f4
/* 85C0 */ lw     $gp, 0x20($sp)
/* 85C4 */ addiu  $a0, $zero, -0x4
/* 85C8 */ cvt.s.w $f8, $f4
/* 85CC */ lw     $t9, GOT_func_800155C4($gp)
/* 85D0 */ addiu  $a1, $zero, 0x4
/* 85D4 */ jalr   $t9
/* 85D8 */ swc1   $f8, 0x9C($sp)
/* 85DC */ mtc1   $v0, $f18
/* 85E0 */ lw     $gp, 0x20($sp)
/* 85E4 */ addiu  $a0, $zero, 0x4
/* 85E8 */ cvt.s.w $f10, $f18
/* 85EC */ lw     $t9, GOT_func_800155C4($gp)
/* 85F0 */ addiu  $a1, $zero, 0xA
/* 85F4 */ jalr   $t9
/* 85F8 */ swc1   $f10, 0xA4($sp)
/* 85FC */ lw     $gp, 0x20($sp)
/* 8600 */ mtc1   $v0, $f6
/* 8604 */ addiu  $a0, $zero, 0x28
/* 8608 */ lw     $at, GOT_ro($gp)
/* 860C */ cvt.s.w $f16, $f6
/* 8610 */ lw     $t9, GOT_func_800155C4($gp)
/* 8614 */ lwc1   $f4, %lo(ro_80C)($at)
/* 8618 */ addiu  $a1, $zero, 0x50
/* 861C */ mul.s  $f8, $f16, $f4
/* 8620 */ jalr   $t9
/* 8624 */ swc1   $f8, 0x94($sp)
/* 8628 */ lw     $gp, 0x20($sp)
/* 862C */ mtc1   $v0, $f18
/* 8630 */ lui    $t4, 0x8040
/* 8634 */ lw     $at, GOT_ro($gp)
/* 8638 */ cvt.s.w $f10, $f18
/* 863C */ addiu  $t0, $zero, 0x15E
/* 8640 */ lwc1   $f6, %lo(ro_810)($at)
/* 8644 */ addiu  $t7, $zero, 0x85
/* 8648 */ addiu  $t9, $zero, 0xFF
/* 864C */ ori    $t4, $t4, 0x201
/* 8650 */ mul.s  $f16, $f10, $f6
/* 8654 */ addiu  $t3, $zero, 0xDF
/* 8658 */ sw     $t0, 0x74($sp)
/* 865C */ sw     $t7, 0x70($sp)
/* 8660 */ sb     $t9, 0xCC($sp)
/* 8664 */ sw     $t4, 0xB0($sp)
/* 8668 */ sh     $t3, 0xAE($sp)
/* 866C */ b      .LB820
/* 8670 */ swc1   $f16, 0xA8($sp)
.L8674:
/* 8674 */ lw     $t9, GOT_func_800155C4($gp)
/* 8678 */ addiu  $a0, $zero, -0x4
/* 867C */ addiu  $a1, $zero, 0x4
/* 8680 */ jalr   $t9
/* 8684 */ nop
/* 8688 */ mtc1   $v0, $f4
/* 868C */ lw     $gp, 0x20($sp)
/* 8690 */ or     $a0, $zero, $zero
/* 8694 */ cvt.s.w $f8, $f4
/* 8698 */ lw     $t9, GOT_func_800155C4($gp)
/* 869C */ addiu  $a1, $zero, 0x28
/* 86A0 */ jalr   $t9
/* 86A4 */ swc1   $f8, 0x9C($sp)
/* 86A8 */ mtc1   $v0, $f18
/* 86AC */ lw     $gp, 0x20($sp)
/* 86B0 */ addiu  $a0, $zero, -0x4
/* 86B4 */ cvt.s.w $f10, $f18
/* 86B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 86BC */ addiu  $a1, $zero, 0x4
/* 86C0 */ jalr   $t9
/* 86C4 */ swc1   $f10, 0xA0($sp)
/* 86C8 */ mtc1   $v0, $f6
/* 86CC */ lw     $gp, 0x20($sp)
/* 86D0 */ addiu  $a0, $zero, -0x28
/* 86D4 */ cvt.s.w $f16, $f6
/* 86D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 86DC */ addiu  $a1, $zero, 0x28
/* 86E0 */ jalr   $t9
/* 86E4 */ swc1   $f16, 0xA4($sp)
/* 86E8 */ lw     $gp, 0x20($sp)
/* 86EC */ mtc1   $v0, $f4
/* 86F0 */ or     $a0, $zero, $zero
/* 86F4 */ lw     $at, GOT_ro($gp)
/* 86F8 */ cvt.s.w $f8, $f4
/* 86FC */ lw     $t9, GOT_func_800155C4($gp)
/* 8700 */ lwc1   $f18, %lo(ro_814)($at)
/* 8704 */ addiu  $a1, $zero, 0x50
/* 8708 */ mul.s  $f10, $f8, $f18
/* 870C */ jalr   $t9
/* 8710 */ swc1   $f10, 0x90($sp)
/* 8714 */ lw     $gp, 0x20($sp)
/* 8718 */ mtc1   $v0, $f6
/* 871C */ addiu  $a0, $zero, -0x28
/* 8720 */ lw     $at, GOT_ro($gp)
/* 8724 */ cvt.s.w $f16, $f6
/* 8728 */ lw     $t9, GOT_func_800155C4($gp)
/* 872C */ lwc1   $f4, %lo(ro_818)($at)
/* 8730 */ addiu  $a1, $zero, 0x28
/* 8734 */ mul.s  $f8, $f16, $f4
/* 8738 */ jalr   $t9
/* 873C */ swc1   $f8, 0x94($sp)
/* 8740 */ lw     $gp, 0x20($sp)
/* 8744 */ mtc1   $v0, $f18
/* 8748 */ addiu  $a0, $zero, 0x28
/* 874C */ lw     $at, GOT_ro($gp)
/* 8750 */ cvt.s.w $f10, $f18
/* 8754 */ lw     $t9, GOT_func_800155C4($gp)
/* 8758 */ lwc1   $f6, %lo(ro_81C)($at)
/* 875C */ addiu  $a1, $zero, 0x50
/* 8760 */ mul.s  $f16, $f10, $f6
/* 8764 */ jalr   $t9
/* 8768 */ swc1   $f16, 0x98($sp)
/* 876C */ lw     $gp, 0x20($sp)
/* 8770 */ mtc1   $v0, $f4
/* 8774 */ or     $a0, $zero, $zero
/* 8778 */ lw     $at, GOT_ro($gp)
/* 877C */ cvt.s.w $f8, $f4
/* 8780 */ lw     $t9, GOT_func_800155C4($gp)
/* 8784 */ lwc1   $f18, %lo(ro_820)($at)
/* 8788 */ addiu  $a1, $zero, 0x118
/* 878C */ mul.s  $f10, $f8, $f18
/* 8790 */ jalr   $t9
/* 8794 */ swc1   $f10, 0xA8($sp)
/* 8798 */ lui    $t2, 0x40
/* 879C */ addiu  $t5, $v0, 0x96
/* 87A0 */ addiu  $t1, $zero, 0xFF
/* 87A4 */ ori    $t2, $t2, 0x101
/* 87A8 */ addiu  $t8, $zero, 0xDF
/* 87AC */ sw     $t5, 0x74($sp)
/* 87B0 */ lw     $gp, 0x20($sp)
/* 87B4 */ sb     $t1, 0xCC($sp)
/* 87B8 */ sw     $t2, 0xB0($sp)
/* 87BC */ b      .LB820
/* 87C0 */ sh     $t8, 0xAE($sp)
.L87C4:
/* 87C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 87C8 */ addiu  $a0, $zero, -0x4
/* 87CC */ addiu  $a1, $zero, 0x4
/* 87D0 */ jalr   $t9
/* 87D4 */ nop
/* 87D8 */ mtc1   $v0, $f6
/* 87DC */ lw     $gp, 0x20($sp)
/* 87E0 */ or     $a0, $zero, $zero
/* 87E4 */ cvt.s.w $f16, $f6
/* 87E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 87EC */ addiu  $a1, $zero, 0x23
/* 87F0 */ jalr   $t9
/* 87F4 */ swc1   $f16, 0x9C($sp)
/* 87F8 */ mtc1   $v0, $f4
/* 87FC */ lw     $gp, 0x20($sp)
/* 8800 */ addiu  $a0, $zero, -0x4
/* 8804 */ cvt.s.w $f8, $f4
/* 8808 */ lw     $t9, GOT_func_800155C4($gp)
/* 880C */ addiu  $a1, $zero, 0x4
/* 8810 */ jalr   $t9
/* 8814 */ swc1   $f8, 0xA0($sp)
/* 8818 */ mtc1   $v0, $f18
/* 881C */ lw     $gp, 0x20($sp)
/* 8820 */ addiu  $a0, $zero, -0x28
/* 8824 */ cvt.s.w $f10, $f18
/* 8828 */ lw     $t9, GOT_func_800155C4($gp)
/* 882C */ addiu  $a1, $zero, 0x28
/* 8830 */ jalr   $t9
/* 8834 */ swc1   $f10, 0xA4($sp)
/* 8838 */ lw     $gp, 0x20($sp)
/* 883C */ mtc1   $v0, $f6
/* 8840 */ addiu  $a0, $zero, -0x28
/* 8844 */ lw     $at, GOT_ro($gp)
/* 8848 */ cvt.s.w $f16, $f6
/* 884C */ lw     $t9, GOT_func_800155C4($gp)
/* 8850 */ lwc1   $f4, %lo(ro_824)($at)
/* 8854 */ addiu  $a1, $zero, 0x28
/* 8858 */ mul.s  $f8, $f16, $f4
/* 885C */ jalr   $t9
/* 8860 */ swc1   $f8, 0x90($sp)
/* 8864 */ lw     $gp, 0x20($sp)
/* 8868 */ mtc1   $v0, $f18
/* 886C */ or     $a0, $zero, $zero
/* 8870 */ lw     $at, GOT_ro($gp)
/* 8874 */ cvt.s.w $f10, $f18
/* 8878 */ lw     $t9, GOT_func_800155C4($gp)
/* 887C */ lwc1   $f6, %lo(ro_828)($at)
/* 8880 */ addiu  $a1, $zero, 0x50
/* 8884 */ mul.s  $f16, $f10, $f6
/* 8888 */ jalr   $t9
/* 888C */ swc1   $f16, 0x98($sp)
/* 8890 */ lw     $gp, 0x20($sp)
/* 8894 */ mtc1   $v0, $f4
/* 8898 */ addiu  $a0, $zero, 0x28
/* 889C */ lw     $at, GOT_ro($gp)
/* 88A0 */ cvt.s.w $f8, $f4
/* 88A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 88A8 */ lwc1   $f18, %lo(ro_82C)($at)
/* 88AC */ addiu  $a1, $zero, 0x50
/* 88B0 */ mul.s  $f10, $f8, $f18
/* 88B4 */ jalr   $t9
/* 88B8 */ swc1   $f10, 0x94($sp)
/* 88BC */ lw     $gp, 0x20($sp)
/* 88C0 */ mtc1   $v0, $f6
/* 88C4 */ or     $a0, $zero, $zero
/* 88C8 */ lw     $at, GOT_ro($gp)
/* 88CC */ cvt.s.w $f16, $f6
/* 88D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 88D4 */ lwc1   $f4, %lo(ro_830)($at)
/* 88D8 */ addiu  $a1, $zero, 0x118
/* 88DC */ mul.s  $f8, $f16, $f4
/* 88E0 */ jalr   $t9
/* 88E4 */ swc1   $f8, 0xA8($sp)
/* 88E8 */ lui    $t0, 0xC8
/* 88EC */ addiu  $t6, $v0, 0xB4
/* 88F0 */ ori    $t0, $t0, 0x404
/* 88F4 */ addiu  $t7, $zero, 0xDF
/* 88F8 */ sw     $t6, 0x74($sp)
/* 88FC */ lw     $gp, 0x20($sp)
/* 8900 */ sb     $zero, 0xCC($sp)
/* 8904 */ sw     $t0, 0xB0($sp)
/* 8908 */ b      .LB820
/* 890C */ sh     $t7, 0xAE($sp)
.L8910:
/* 8910 */ lw     $t9, GOT_func_800155C4($gp)
/* 8914 */ addiu  $a0, $zero, 0x1
/* 8918 */ addiu  $a1, $zero, 0x8
/* 891C */ jalr   $t9
/* 8920 */ nop
/* 8924 */ lw     $gp, 0x20($sp)
/* 8928 */ mtc1   $v0, $f18
/* 892C */ or     $a0, $zero, $zero
/* 8930 */ lw     $at, GOT_ro($gp)
/* 8934 */ cvt.s.w $f10, $f18
/* 8938 */ lw     $t9, GOT_func_800155C4($gp)
/* 893C */ lwc1   $f6, %lo(ro_834)($at)
/* 8940 */ addiu  $a1, $zero, 0x32
/* 8944 */ mul.s  $f16, $f10, $f6
/* 8948 */ jalr   $t9
/* 894C */ swc1   $f16, 0xA8($sp)
/* 8950 */ mtc1   $zero, $f4
/* 8954 */ mtc1   $zero, $f8
/* 8958 */ mtc1   $zero, $f18
/* 895C */ lui    $t3, 0x610
/* 8960 */ addiu  $t9, $v0, 0x26
/* 8964 */ addiu  $t4, $zero, 0xFF
/* 8968 */ ori    $t3, $t3, 0x110
/* 896C */ addiu  $t5, $zero, 0x159
/* 8970 */ sw     $t9, 0x74($sp)
/* 8974 */ lw     $gp, 0x20($sp)
/* 8978 */ sb     $t4, 0xCC($sp)
/* 897C */ sw     $t3, 0xB0($sp)
/* 8980 */ sh     $t5, 0xAE($sp)
/* 8984 */ swc1   $f4, 0x84($sp)
/* 8988 */ swc1   $f8, 0x88($sp)
/* 898C */ b      .LB820
/* 8990 */ swc1   $f18, 0x8C($sp)
.L8994:
/* 8994 */ lw     $at, GOT_ro($gp)
/* 8998 */ lui    $t8, 0x40
/* 899C */ addiu  $t1, $zero, 0x32
/* 89A0 */ lwc1   $f10, %lo(ro_838)($at)
/* 89A4 */ addiu  $t2, $zero, 0x20
/* 89A8 */ ori    $t8, $t8, 0x10
/* 89AC */ addiu  $t6, $zero, 0x71
/* 89B0 */ sw     $t1, 0x74($sp)
/* 89B4 */ sb     $t2, 0xCD($sp)
/* 89B8 */ sw     $t8, 0xB0($sp)
/* 89BC */ sh     $t6, 0xAE($sp)
/* 89C0 */ b      .LB820
/* 89C4 */ swc1   $f10, 0xA8($sp)
.L89C8:
/* 89C8 */ lw     $at, GOT_ro($gp)
/* 89CC */ lui    $t9, 0x40
/* 89D0 */ addiu  $t0, $zero, 0x1E
/* 89D4 */ lwc1   $f6, %lo(ro_83C)($at)
/* 89D8 */ addiu  $t7, $zero, 0x20
/* 89DC */ ori    $t9, $t9, 0x210
/* 89E0 */ addiu  $t4, $zero, 0x71
/* 89E4 */ sw     $t0, 0x74($sp)
/* 89E8 */ sb     $t7, 0xCD($sp)
/* 89EC */ sw     $t9, 0xB0($sp)
/* 89F0 */ sh     $t4, 0xAE($sp)
/* 89F4 */ b      .LB820
/* 89F8 */ swc1   $f6, 0xA8($sp)
.L89FC:
/* 89FC */ lui    $at, 0x3F80
/* 8A00 */ mtc1   $at, $f16
/* 8A04 */ lui    $t5, 0x40
/* 8A08 */ addiu  $t3, $zero, 0x14
/* 8A0C */ ori    $t5, $t5, 0x10
/* 8A10 */ addiu  $t1, $zero, 0x7C
/* 8A14 */ sw     $t3, 0x74($sp)
/* 8A18 */ sw     $t5, 0xB0($sp)
/* 8A1C */ sh     $t1, 0xAE($sp)
/* 8A20 */ b      .LB820
/* 8A24 */ swc1   $f16, 0xA8($sp)
.L8A28:
/* 8A28 */ lw     $t9, GOT_func_800155C4($gp)
/* 8A2C */ or     $a0, $zero, $zero
/* 8A30 */ addiu  $a1, $zero, 0x1
/* 8A34 */ jalr   $t9
/* 8A38 */ nop
/* 8A3C */ beqz   $v0, .L8A54
/* 8A40 */ lw     $gp, 0x20($sp)
/* 8A44 */ lui    $at, 0xC3C8
/* 8A48 */ mtc1   $at, $f4
/* 8A4C */ b      .L8A64
/* 8A50 */ swc1   $f4, 0xA4($sp)
.L8A54:
/* 8A54 */ lui    $at, 0x4348
/* 8A58 */ mtc1   $at, $f8
/* 8A5C */ nop
/* 8A60 */ swc1   $f8, 0xA4($sp)
.L8A64:
/* 8A64 */ lw     $t9, GOT_func_800155C4($gp)
/* 8A68 */ addiu  $a0, $zero, 0x1
/* 8A6C */ addiu  $a1, $zero, 0x4
/* 8A70 */ jalr   $t9
/* 8A74 */ nop
/* 8A78 */ lw     $gp, 0x20($sp)
/* 8A7C */ mtc1   $v0, $f18
/* 8A80 */ or     $a0, $zero, $zero
/* 8A84 */ lw     $at, GOT_ro($gp)
/* 8A88 */ cvt.s.w $f10, $f18
/* 8A8C */ lw     $t9, GOT_func_800155C4($gp)
/* 8A90 */ lwc1   $f6, %lo(ro_840)($at)
/* 8A94 */ addiu  $a1, $zero, 0x18
/* 8A98 */ mul.s  $f16, $f10, $f6
/* 8A9C */ jalr   $t9
/* 8AA0 */ swc1   $f16, 0xA8($sp)
/* 8AA4 */ addiu  $t2, $v0, 0x18
/* 8AA8 */ addiu  $t8, $zero, 0xFF
/* 8AAC */ addiu  $t6, $zero, 0x100
/* 8AB0 */ addiu  $t0, $zero, 0x33
/* 8AB4 */ sw     $t2, 0x74($sp)
/* 8AB8 */ lw     $gp, 0x20($sp)
/* 8ABC */ sb     $t8, 0xCC($sp)
/* 8AC0 */ sw     $t6, 0xB0($sp)
/* 8AC4 */ b      .LB820
/* 8AC8 */ sh     $t0, 0xAE($sp)
.L8ACC:
/* 8ACC */ lw     $t9, GOT_func_800155C4($gp)
/* 8AD0 */ or     $a0, $zero, $zero
/* 8AD4 */ addiu  $a1, $zero, 0x1
/* 8AD8 */ jalr   $t9
/* 8ADC */ nop
/* 8AE0 */ beqz   $v0, .L8AF8
/* 8AE4 */ lw     $gp, 0x20($sp)
/* 8AE8 */ lui    $at, 0xC190
/* 8AEC */ mtc1   $at, $f4
/* 8AF0 */ b      .L8B08
/* 8AF4 */ swc1   $f4, 0x9C($sp)
.L8AF8:
/* 8AF8 */ lui    $at, 0x4190
/* 8AFC */ mtc1   $at, $f8
/* 8B00 */ nop
/* 8B04 */ swc1   $f8, 0x9C($sp)
.L8B08:
/* 8B08 */ lw     $t9, GOT_func_800155C4($gp)
/* 8B0C */ addiu  $a0, $zero, 0xA
/* 8B10 */ addiu  $a1, $zero, 0x3C
/* 8B14 */ jalr   $t9
/* 8B18 */ nop
/* 8B1C */ mtc1   $v0, $f18
/* 8B20 */ lw     $gp, 0x20($sp)
/* 8B24 */ addiu  $a0, $zero, -0x3
/* 8B28 */ cvt.s.w $f10, $f18
/* 8B2C */ lw     $t9, GOT_func_800155C4($gp)
/* 8B30 */ addiu  $a1, $zero, 0x3
/* 8B34 */ jalr   $t9
/* 8B38 */ swc1   $f10, 0xA0($sp)
/* 8B3C */ mtc1   $v0, $f6
/* 8B40 */ lw     $gp, 0x20($sp)
/* 8B44 */ addiu  $a0, $zero, 0x1
/* 8B48 */ cvt.s.w $f16, $f6
/* 8B4C */ lw     $t9, GOT_func_800155C4($gp)
/* 8B50 */ addiu  $a1, $zero, 0x14
/* 8B54 */ jalr   $t9
/* 8B58 */ swc1   $f16, 0xA4($sp)
/* 8B5C */ lw     $gp, 0x20($sp)
/* 8B60 */ mtc1   $v0, $f4
/* 8B64 */ addiu  $a0, $zero, 0x1
/* 8B68 */ lw     $at, GOT_ro($gp)
/* 8B6C */ cvt.s.w $f8, $f4
/* 8B70 */ lw     $t9, GOT_func_800155C4($gp)
/* 8B74 */ lwc1   $f18, %lo(ro_844)($at)
/* 8B78 */ addiu  $a1, $zero, 0x7
/* 8B7C */ mul.s  $f10, $f8, $f18
/* 8B80 */ jalr   $t9
/* 8B84 */ swc1   $f10, 0x94($sp)
/* 8B88 */ lw     $gp, 0x20($sp)
/* 8B8C */ mtc1   $v0, $f6
/* 8B90 */ or     $a0, $zero, $zero
/* 8B94 */ lw     $at, GOT_ro($gp)
/* 8B98 */ cvt.s.w $f16, $f6
/* 8B9C */ lw     $t9, GOT_func_800155C4($gp)
/* 8BA0 */ lwc1   $f4, %lo(ro_848)($at)
/* 8BA4 */ addiu  $a1, $zero, 0xF
/* 8BA8 */ mul.s  $f8, $f16, $f4
/* 8BAC */ jalr   $t9
/* 8BB0 */ swc1   $f8, 0xA8($sp)
/* 8BB4 */ lui    $t4, 0x10
/* 8BB8 */ addiu  $t7, $v0, 0xF
/* 8BBC */ addiu  $t9, $zero, 0x9B
/* 8BC0 */ ori    $t4, $t4, 0x100
/* 8BC4 */ addiu  $t3, $zero, 0x156
/* 8BC8 */ sw     $t7, 0x74($sp)
/* 8BCC */ lw     $gp, 0x20($sp)
/* 8BD0 */ sb     $t9, 0xCC($sp)
/* 8BD4 */ sw     $t4, 0xB0($sp)
/* 8BD8 */ b      .LB820
/* 8BDC */ sh     $t3, 0xAE($sp)
.L8BE0:
/* 8BE0 */ lw     $at, GOT_ro($gp)
/* 8BE4 */ lui    $t8, 0x810
/* 8BE8 */ addiu  $t5, $zero, 0x62
/* 8BEC */ lwc1   $f18, %lo(ro_84C)($at)
/* 8BF0 */ addiu  $t1, $zero, 0xFF
/* 8BF4 */ addiu  $t2, $zero, 0xA9
/* 8BF8 */ ori    $t8, $t8, 0x210
/* 8BFC */ addiu  $t6, $zero, 0x159
/* 8C00 */ sw     $t5, 0x74($sp)
/* 8C04 */ sb     $t1, 0xCC($sp)
/* 8C08 */ sh     $t2, 0xAC($sp)
/* 8C0C */ sb     $zero, 0xCD($sp)
/* 8C10 */ sw     $t8, 0xB0($sp)
/* 8C14 */ sh     $t6, 0xAE($sp)
/* 8C18 */ b      .LB820
/* 8C1C */ swc1   $f18, 0xA8($sp)
.L8C20:
/* 8C20 */ lw     $at, GOT_ro($gp)
/* 8C24 */ lui    $t7, 0x40
/* 8C28 */ addiu  $t0, $zero, 0x96
/* 8C2C */ lwc1   $f10, %lo(ro_850)($at)
/* 8C30 */ ori    $t7, $t7, 0x12
/* 8C34 */ addiu  $t9, $zero, 0x7C
/* 8C38 */ sw     $t0, 0x74($sp)
/* 8C3C */ sw     $t7, 0xB0($sp)
/* 8C40 */ sh     $t9, 0xAE($sp)
/* 8C44 */ b      .LB820
/* 8C48 */ swc1   $f10, 0xA8($sp)
.L8C4C:
/* 8C4C */ lui    $at, 0x420C
/* 8C50 */ mtc1   $at, $f6
/* 8C54 */ lw     $at, GOT_ro($gp)
/* 8C58 */ lui    $t3, 0x40
/* 8C5C */ addiu  $t4, $zero, 0x55
/* 8C60 */ lwc1   $f16, %lo(ro_854)($at)
/* 8C64 */ ori    $t3, $t3, 0x12
/* 8C68 */ addiu  $t5, $zero, 0x7C
/* 8C6C */ sw     $t4, 0x74($sp)
/* 8C70 */ sw     $t3, 0xB0($sp)
/* 8C74 */ sh     $t5, 0xAE($sp)
/* 8C78 */ swc1   $f6, 0xA0($sp)
/* 8C7C */ b      .LB820
/* 8C80 */ swc1   $f16, 0xA8($sp)
.L8C84:
/* 8C84 */ lw     $at, GOT_ro($gp)
/* 8C88 */ lui    $t2, 0x10
/* 8C8C */ addiu  $t1, $zero, 0x44
/* 8C90 */ lwc1   $f4, %lo(ro_858)($at)
/* 8C94 */ ori    $t2, $t2, 0x201
/* 8C98 */ addiu  $t8, $zero, 0x60
/* 8C9C */ sw     $t1, 0x74($sp)
/* 8CA0 */ sw     $t2, 0xB0($sp)
/* 8CA4 */ sh     $t8, 0xAE($sp)
/* 8CA8 */ b      .LB820
/* 8CAC */ swc1   $f4, 0xA8($sp)
.L8CB0:
/* 8CB0 */ lw     $t9, GOT_func_800155C4($gp)
/* 8CB4 */ addiu  $a0, $zero, -0x14
/* 8CB8 */ addiu  $a1, $zero, 0x14
/* 8CBC */ jalr   $t9
/* 8CC0 */ nop
/* 8CC4 */ lw     $gp, 0x20($sp)
/* 8CC8 */ mtc1   $v0, $f8
/* 8CCC */ addiu  $a0, $zero, -0x14
/* 8CD0 */ lw     $at, GOT_ro($gp)
/* 8CD4 */ cvt.s.w $f18, $f8
/* 8CD8 */ lw     $t9, GOT_func_800155C4($gp)
/* 8CDC */ lwc1   $f10, %lo(ro_85C)($at)
/* 8CE0 */ addiu  $a1, $zero, 0x14
/* 8CE4 */ mul.s  $f6, $f18, $f10
/* 8CE8 */ jalr   $t9
/* 8CEC */ swc1   $f6, 0x9C($sp)
/* 8CF0 */ lw     $gp, 0x20($sp)
/* 8CF4 */ mtc1   $v0, $f16
/* 8CF8 */ addiu  $a0, $zero, -0x14
/* 8CFC */ lw     $at, GOT_ro($gp)
/* 8D00 */ cvt.s.w $f4, $f16
/* 8D04 */ lw     $t9, GOT_func_800155C4($gp)
/* 8D08 */ lwc1   $f8, %lo(ro_860)($at)
/* 8D0C */ addiu  $a1, $zero, 0x14
/* 8D10 */ mul.s  $f18, $f4, $f8
/* 8D14 */ jalr   $t9
/* 8D18 */ swc1   $f18, 0xA0($sp)
/* 8D1C */ lw     $gp, 0x20($sp)
/* 8D20 */ mtc1   $v0, $f10
/* 8D24 */ or     $a0, $zero, $zero
/* 8D28 */ lw     $at, GOT_ro($gp)
/* 8D2C */ cvt.s.w $f6, $f10
/* 8D30 */ lw     $t9, GOT_func_800155C4($gp)
/* 8D34 */ lwc1   $f16, %lo(ro_864)($at)
/* 8D38 */ addiu  $a1, $zero, 0x1E
/* 8D3C */ mul.s  $f4, $f6, $f16
/* 8D40 */ jalr   $t9
/* 8D44 */ swc1   $f4, 0xA4($sp)
/* 8D48 */ lw     $gp, 0x20($sp)
/* 8D4C */ mtc1   $v0, $f8
/* 8D50 */ or     $a0, $zero, $zero
/* 8D54 */ lw     $at, GOT_ro($gp)
/* 8D58 */ cvt.s.w $f18, $f8
/* 8D5C */ lw     $t9, GOT_func_800155C4($gp)
/* 8D60 */ lwc1   $f10, %lo(ro_868)($at)
/* 8D64 */ lw     $at, GOT_ro($gp)
/* 8D68 */ addiu  $a1, $zero, 0x8
/* 8D6C */ mul.s  $f6, $f18, $f10
/* 8D70 */ lwc1   $f16, %lo(ro_86C)($at)
/* 8D74 */ add.s  $f4, $f6, $f16
/* 8D78 */ jalr   $t9
/* 8D7C */ swc1   $f4, 0xA8($sp)
/* 8D80 */ lui    $t7, 0x10
/* 8D84 */ addiu  $t6, $v0, 0x8
/* 8D88 */ addiu  $t0, $zero, 0xFF
/* 8D8C */ ori    $t7, $t7, 0x100
/* 8D90 */ addiu  $t9, $zero, 0x33
/* 8D94 */ sw     $t6, 0x74($sp)
/* 8D98 */ lw     $gp, 0x20($sp)
/* 8D9C */ sb     $t0, 0xCC($sp)
/* 8DA0 */ sw     $t7, 0xB0($sp)
/* 8DA4 */ b      .LB820
/* 8DA8 */ sh     $t9, 0xAE($sp)
.L8DAC:
/* 8DAC */ lw     $t9, GOT_func_800155C4($gp)
/* 8DB0 */ addiu  $a0, $zero, -0x1E
/* 8DB4 */ addiu  $a1, $zero, 0x1E
/* 8DB8 */ jalr   $t9
/* 8DBC */ nop
/* 8DC0 */ lw     $gp, 0x20($sp)
/* 8DC4 */ mtc1   $v0, $f8
/* 8DC8 */ addiu  $a0, $zero, -0x1E
/* 8DCC */ lw     $at, GOT_ro($gp)
/* 8DD0 */ cvt.s.w $f18, $f8
/* 8DD4 */ lw     $t9, GOT_func_800155C4($gp)
/* 8DD8 */ lwc1   $f10, %lo(ro_870)($at)
/* 8DDC */ addiu  $a1, $zero, 0x1E
/* 8DE0 */ mul.s  $f6, $f18, $f10
/* 8DE4 */ jalr   $t9
/* 8DE8 */ swc1   $f6, 0x9C($sp)
/* 8DEC */ lw     $gp, 0x20($sp)
/* 8DF0 */ mtc1   $v0, $f16
/* 8DF4 */ addiu  $a0, $zero, -0x1E
/* 8DF8 */ lw     $at, GOT_ro($gp)
/* 8DFC */ cvt.s.w $f4, $f16
/* 8E00 */ lw     $t9, GOT_func_800155C4($gp)
/* 8E04 */ lwc1   $f8, %lo(ro_874)($at)
/* 8E08 */ addiu  $a1, $zero, 0x1E
/* 8E0C */ mul.s  $f18, $f4, $f8
/* 8E10 */ jalr   $t9
/* 8E14 */ swc1   $f18, 0xA0($sp)
/* 8E18 */ lw     $gp, 0x20($sp)
/* 8E1C */ mtc1   $v0, $f10
/* 8E20 */ or     $a0, $zero, $zero
/* 8E24 */ lw     $at, GOT_ro($gp)
/* 8E28 */ cvt.s.w $f6, $f10
/* 8E2C */ lw     $t9, GOT_func_800155C4($gp)
/* 8E30 */ lwc1   $f16, %lo(ro_878)($at)
/* 8E34 */ addiu  $a1, $zero, 0xA
/* 8E38 */ mul.s  $f4, $f6, $f16
/* 8E3C */ jalr   $t9
/* 8E40 */ swc1   $f4, 0xA4($sp)
/* 8E44 */ lw     $gp, 0x20($sp)
/* 8E48 */ mtc1   $v0, $f8
/* 8E4C */ addiu  $a0, $zero, 0x14
/* 8E50 */ lw     $at, GOT_ro($gp)
/* 8E54 */ cvt.s.w $f18, $f8
/* 8E58 */ lw     $t9, GOT_func_800155C4($gp)
/* 8E5C */ lwc1   $f10, %lo(ro_87C)($at)
/* 8E60 */ lw     $at, GOT_ro($gp)
/* 8E64 */ addiu  $a1, $zero, 0x32
/* 8E68 */ mul.s  $f6, $f18, $f10
/* 8E6C */ lwc1   $f16, %lo(ro_880)($at)
/* 8E70 */ add.s  $f4, $f6, $f16
/* 8E74 */ jalr   $t9
/* 8E78 */ swc1   $f4, 0xA8($sp)
/* 8E7C */ lw     $t1, 0xE4($sp)
/* 8E80 */ lui    $t5, 0x10
/* 8E84 */ addiu  $t4, $zero, 0x9B
/* 8E88 */ addiu  $t3, $zero, 0xE
/* 8E8C */ ori    $t5, $t5, 0x110
/* 8E90 */ lw     $gp, 0x20($sp)
/* 8E94 */ sw     $v0, 0x74($sp)
/* 8E98 */ sb     $t4, 0xCC($sp)
/* 8E9C */ sb     $t3, 0xCD($sp)
/* 8EA0 */ beqz   $t1, .L8EFC
/* 8EA4 */ sw     $t5, 0xB0($sp)
/* 8EA8 */ sw     $t1, 0x68($sp)
/* 8EAC */ lh     $t2, 0x72($t1)
/* 8EB0 */ sra    $t8, $t2, 1
/* 8EB4 */ addiu  $t6, $t8, -0x1
/* 8EB8 */ bgez   $t6, .L8EC4
/* 8EBC */ sw     $t6, 0x64($sp)
/* 8EC0 */ sw     $zero, 0x64($sp)
.L8EC4:
/* 8EC4 */ lw     $t7, 0x64($sp)
/* 8EC8 */ addiu  $t0, $zero, 0x78
/* 8ECC */ addiu  $at, $zero, 0x1
/* 8ED0 */ bne    $t7, $at, .L8EE4
/* 8ED4 */ sh     $t0, 0xAE($sp)
/* 8ED8 */ addiu  $t9, $zero, 0x87
/* 8EDC */ b      .LB820
/* 8EE0 */ sh     $t9, 0xAE($sp)
.L8EE4:
/* 8EE4 */ lw     $t4, 0x64($sp)
/* 8EE8 */ addiu  $at, $zero, 0x2
/* 8EEC */ bne    $t4, $at, .LB820
/* 8EF0 */ addiu  $t3, $zero, 0x88
/* 8EF4 */ b      .LB820
/* 8EF8 */ sh     $t3, 0xAE($sp)
.L8EFC:
/* 8EFC */ addiu  $t5, $zero, 0x88
/* 8F00 */ b      .LB820
/* 8F04 */ sh     $t5, 0xAE($sp)
.L8F08:
/* 8F08 */ lw     $at, GOT_ro($gp)
/* 8F0C */ lui    $t8, 0x2010
/* 8F10 */ addiu  $t1, $zero, 0x14
/* 8F14 */ lwc1   $f8, %lo(ro_884)($at)
/* 8F18 */ addiu  $t2, $zero, 0x9A
/* 8F1C */ ori    $t8, $t8, 0x210
/* 8F20 */ addiu  $t6, $zero, 0x87
/* 8F24 */ sw     $t1, 0x74($sp)
/* 8F28 */ sh     $t2, 0xAC($sp)
/* 8F2C */ sw     $t8, 0xB0($sp)
/* 8F30 */ sh     $t6, 0xAE($sp)
/* 8F34 */ b      .LB820
/* 8F38 */ swc1   $f8, 0xA8($sp)
.L8F3C:
/* 8F3C */ lw     $t0, 0xD8($sp)
/* 8F40 */ bnez   $t0, .L8FA8
/* 8F44 */ nop
/* 8F48 */ mtc1   $zero, $f18
/* 8F4C */ lw     $at, GOT_bss($gp)
/* 8F50 */ mtc1   $zero, $f10
/* 8F54 */ mtc1   $zero, $f6
/* 8F58 */ swc1   $f18, %lo(bss_C)($at)
/* 8F5C */ lw     $at, GOT_bss($gp)
/* 8F60 */ lw     $t7, GOT_bss($gp)
/* 8F64 */ swc1   $f10, %lo(bss_10)($at)
/* 8F68 */ lw     $at, GOT_bss($gp)
/* 8F6C */ addiu  $t7, $t7, %lo(bss_0)
/* 8F70 */ sw     $t7, 0xD8($sp)
/* 8F74 */ swc1   $f6, %lo(bss_14)($at)
/* 8F78 */ lui    $at, 0x3F80
/* 8F7C */ mtc1   $at, $f16
/* 8F80 */ lw     $at, GOT_bss($gp)
/* 8F84 */ swc1   $f16, %lo(bss_8)($at)
/* 8F88 */ lw     $at, GOT_bss($gp)
/* 8F8C */ sh     $zero, %lo(bss_0)($at)
/* 8F90 */ lw     $at, GOT_bss($gp)
/* 8F94 */ sh     $zero, %lo(bss_2)($at)
/* 8F98 */ lw     $at, GOT_bss($gp)
/* 8F9C */ sh     $zero, %lo(bss_4)($at)
/* 8FA0 */ lw     $at, GOT_bss($gp)
/* 8FA4 */ sh     $zero, %lo(bss_6)($at)
.L8FA8:
/* 8FA8 */ lw     $at, GOT_ro($gp)
/* 8FAC */ lw     $t9, GOT_func_800155C4($gp)
/* 8FB0 */ or     $a0, $zero, $zero
/* 8FB4 */ lwc1   $f4, %lo(ro_888)($at)
/* 8FB8 */ ori    $a1, $zero, 0xFFFE
/* 8FBC */ jalr   $t9
/* 8FC0 */ swc1   $f4, 0x90($sp)
/* 8FC4 */ mtc1   $v0, $f8
/* 8FC8 */ lw     $gp, 0x20($sp)
/* 8FCC */ or     $a0, $zero, $zero
/* 8FD0 */ cvt.s.w $f18, $f8
/* 8FD4 */ lw     $t9, GOT_func_800155C4($gp)
/* 8FD8 */ ori    $a1, $zero, 0xFFFE
/* 8FDC */ jalr   $t9
/* 8FE0 */ swc1   $f18, 0x5C($sp)
/* 8FE4 */ mtc1   $v0, $f10
/* 8FE8 */ lw     $gp, 0x20($sp)
/* 8FEC */ or     $a0, $zero, $zero
/* 8FF0 */ cvt.s.w $f6, $f10
/* 8FF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 8FF8 */ ori    $a1, $zero, 0xFFFE
/* 8FFC */ jalr   $t9
/* 9000 */ swc1   $f6, 0x58($sp)
/* 9004 */ mtc1   $v0, $f16
/* 9008 */ mtc1   $zero, $f8
/* 900C */ mtc1   $zero, $f10
/* 9010 */ cvt.s.w $f4, $f16
/* 9014 */ lui    $at, 0x3F80
/* 9018 */ mtc1   $zero, $f18
/* 901C */ mtc1   $at, $f6
/* 9020 */ swc1   $f8, 0x48($sp)
/* 9024 */ swc1   $f10, 0x50($sp)
/* 9028 */ swc1   $f4, 0x54($sp)
/* 902C */ lwc1   $f16, 0x54($sp)
/* 9030 */ lwc1   $f8, 0x58($sp)
/* 9034 */ lwc1   $f10, 0x5C($sp)
/* 9038 */ swc1   $f18, 0x4C($sp)
/* 903C */ swc1   $f6, 0x44($sp)
/* 9040 */ trunc.w.s $f4, $f16
/* 9044 */ lw     $gp, 0x20($sp)
/* 9048 */ or     $a1, $sp, $zero
/* 904C */ trunc.w.s $f18, $f8
/* 9050 */ lw     $t9, GOT_func_80015DAC($gp)
/* 9054 */ mfc1   $t4, $f4
/* 9058 */ trunc.w.s $f6, $f10
/* 905C */ mfc1   $t5, $f18
/* 9060 */ addiu  $a1, $a1, 0x90
/* 9064 */ addiu  $a0, $sp, 0x3C
/* 9068 */ mfc1   $t2, $f6
/* 906C */ sh     $t4, 0x40($sp)
/* 9070 */ sh     $t5, 0x3E($sp)
/* 9074 */ jalr   $t9
/* 9078 */ sh     $t2, 0x3C($sp)
/* 907C */ lw     $gp, 0x20($sp)
/* 9080 */ addiu  $t8, $zero, 0x32
/* 9084 */ addiu  $t6, $zero, 0x100
/* 9088 */ lw     $at, GOT_ro($gp)
/* 908C */ addiu  $t0, $zero, 0x30
/* 9090 */ sw     $t8, 0x74($sp)
/* 9094 */ lwc1   $f16, %lo(ro_88C)($at)
/* 9098 */ sh     $zero, 0xAC($sp)
/* 909C */ sw     $t6, 0xB0($sp)
/* 90A0 */ sh     $t0, 0xAE($sp)
/* 90A4 */ b      .LB820
/* 90A8 */ swc1   $f16, 0xA8($sp)
.L90AC:
/* 90AC */ lw     $at, GOT_ro($gp)
/* 90B0 */ lui    $t9, 0x8
/* 90B4 */ addiu  $t7, $zero, 0xA
/* 90B8 */ lwc1   $f4, %lo(ro_890)($at)
/* 90BC */ ori    $t9, $t9, 0x211
/* 90C0 */ addiu  $t4, $zero, 0x3FF
/* 90C4 */ sw     $t7, 0x74($sp)
/* 90C8 */ sb     $zero, 0xCD($sp)
/* 90CC */ sw     $t9, 0xB0($sp)
/* 90D0 */ sh     $t4, 0xAE($sp)
/* 90D4 */ b      .LB820
/* 90D8 */ swc1   $f4, 0xA8($sp)
.L90DC:
/* 90DC */ lw     $at, GOT_ro($gp)
/* 90E0 */ lui    $t5, 0xB10
/* 90E4 */ addiu  $t3, $zero, 0x46
/* 90E8 */ lwc1   $f8, %lo(ro_894)($at)
/* 90EC */ ori    $t5, $t5, 0x200
/* 90F0 */ addiu  $t1, $zero, 0x74
/* 90F4 */ sw     $t3, 0x74($sp)
/* 90F8 */ sw     $t5, 0xB0($sp)
/* 90FC */ sh     $t1, 0xAE($sp)
/* 9100 */ b      .LB820
/* 9104 */ swc1   $f8, 0xA8($sp)
.L9108:
/* 9108 */ lw     $at, GOT_ro($gp)
/* 910C */ lui    $t8, 0xB10
/* 9110 */ addiu  $t2, $zero, 0x46
/* 9114 */ lwc1   $f18, %lo(ro_898)($at)
/* 9118 */ ori    $t8, $t8, 0x200
/* 911C */ addiu  $t6, $zero, 0x74
/* 9120 */ sw     $t2, 0x74($sp)
/* 9124 */ sb     $zero, 0xCD($sp)
/* 9128 */ sw     $t8, 0xB0($sp)
/* 912C */ sh     $t6, 0xAE($sp)
/* 9130 */ b      .LB820
/* 9134 */ swc1   $f18, 0xA8($sp)
.L9138:
/* 9138 */ lw     $t9, GOT_func_800155C4($gp)
/* 913C */ lui    $at, 0x420C
/* 9140 */ mtc1   $at, $f10
/* 9144 */ or     $a0, $zero, $zero
/* 9148 */ addiu  $a1, $zero, 0xA0
/* 914C */ jalr   $t9
/* 9150 */ swc1   $f10, 0xA0($sp)
/* 9154 */ addiu  $t0, $zero, 0x50
/* 9158 */ subu   $t7, $t0, $v0
/* 915C */ mtc1   $t7, $f6
/* 9160 */ lw     $gp, 0x20($sp)
/* 9164 */ or     $a0, $zero, $zero
/* 9168 */ cvt.s.w $f16, $f6
/* 916C */ lw     $at, GOT_ro($gp)
/* 9170 */ lw     $t9, GOT_func_800155C4($gp)
/* 9174 */ addiu  $a1, $zero, 0xA0
/* 9178 */ lwc1   $f4, %lo(ro_89C)($at)
/* 917C */ mul.s  $f8, $f16, $f4
/* 9180 */ jalr   $t9
/* 9184 */ swc1   $f8, 0x90($sp)
/* 9188 */ addiu  $t9, $zero, 0x50
/* 918C */ subu   $t4, $t9, $v0
/* 9190 */ mtc1   $t4, $f18
/* 9194 */ lw     $gp, 0x20($sp)
/* 9198 */ addiu  $a0, $zero, 0x1
/* 919C */ cvt.s.w $f10, $f18
/* 91A0 */ lw     $at, GOT_ro($gp)
/* 91A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 91A8 */ addiu  $a1, $zero, 0x4
/* 91AC */ lwc1   $f6, %lo(ro_8A0)($at)
/* 91B0 */ lw     $at, GOT_ro($gp)
/* 91B4 */ mul.s  $f16, $f10, $f6
/* 91B8 */ lwc1   $f4, %lo(ro_8A4)($at)
/* 91BC */ swc1   $f4, 0xA8($sp)
/* 91C0 */ jalr   $t9
/* 91C4 */ swc1   $f16, 0x98($sp)
/* 91C8 */ mtc1   $v0, $f8
/* 91CC */ lui    $at, 0x4204
/* 91D0 */ mtc1   $at, $f10
/* 91D4 */ cvt.s.w $f18, $f8
/* 91D8 */ lui    $t1, 0x10
/* 91DC */ addiu  $t2, $zero, 0x30
/* 91E0 */ lw     $gp, 0x20($sp)
/* 91E4 */ sw     $t1, 0xB0($sp)
/* 91E8 */ sh     $t2, 0xAE($sp)
/* 91EC */ mul.s  $f6, $f18, $f10
/* 91F0 */ trunc.w.s $f16, $f6
/* 91F4 */ mfc1   $t5, $f16
/* 91F8 */ b      .LB820
/* 91FC */ sw     $t5, 0x74($sp)
.L9200:
/* 9200 */ lw     $t8, 0xD8($sp)
/* 9204 */ bnel   $t8, $zero, .L9270
/* 9208 */ lw     $t0, 0xD8($sp)
/* 920C */ mtc1   $zero, $f4
/* 9210 */ lw     $at, GOT_bss($gp)
/* 9214 */ mtc1   $zero, $f8
/* 9218 */ mtc1   $zero, $f18
/* 921C */ swc1   $f4, %lo(bss_C)($at)
/* 9220 */ lw     $at, GOT_bss($gp)
/* 9224 */ lw     $t6, GOT_bss($gp)
/* 9228 */ swc1   $f8, %lo(bss_10)($at)
/* 922C */ lw     $at, GOT_bss($gp)
/* 9230 */ addiu  $t6, $t6, %lo(bss_0)
/* 9234 */ sw     $t6, 0xD8($sp)
/* 9238 */ swc1   $f18, %lo(bss_14)($at)
/* 923C */ lui    $at, 0x3F80
/* 9240 */ mtc1   $at, $f10
/* 9244 */ lw     $at, GOT_bss($gp)
/* 9248 */ swc1   $f10, %lo(bss_8)($at)
/* 924C */ lw     $at, GOT_bss($gp)
/* 9250 */ sh     $zero, %lo(bss_0)($at)
/* 9254 */ lw     $at, GOT_bss($gp)
/* 9258 */ sh     $zero, %lo(bss_2)($at)
/* 925C */ lw     $at, GOT_bss($gp)
/* 9260 */ sh     $zero, %lo(bss_4)($at)
/* 9264 */ lw     $at, GOT_bss($gp)
/* 9268 */ sh     $zero, %lo(bss_6)($at)
/* 926C */ lw     $t0, 0xD8($sp)
.L9270:
/* 9270 */ bnez   $t0, .L9280
/* 9274 */ nop
/* 9278 */ b      .LB904
/* 927C */ addiu  $v0, $zero, -0x1
.L9280:
/* 9280 */ lw     $t9, GOT_func_800155C4($gp)
/* 9284 */ or     $a0, $zero, $zero
/* 9288 */ addiu  $a1, $zero, 0x6
/* 928C */ jalr   $t9
/* 9290 */ nop
/* 9294 */ mtc1   $v0, $f6
/* 9298 */ lw     $t7, 0xD8($sp)
/* 929C */ lw     $gp, 0x20($sp)
/* 92A0 */ cvt.s.w $f16, $f6
/* 92A4 */ lwc1   $f4, 0xC($t7)
/* 92A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 92AC */ or     $a0, $zero, $zero
/* 92B0 */ addiu  $a1, $zero, 0x6
/* 92B4 */ add.s  $f8, $f16, $f4
/* 92B8 */ swc1   $f8, 0x9C($sp)
/* 92BC */ lwc1   $f18, 0x10($t7)
/* 92C0 */ jalr   $t9
/* 92C4 */ swc1   $f18, 0xA0($sp)
/* 92C8 */ mtc1   $v0, $f10
/* 92CC */ lw     $t9, 0xD8($sp)
/* 92D0 */ lw     $gp, 0x20($sp)
/* 92D4 */ cvt.s.w $f6, $f10
/* 92D8 */ lwc1   $f16, 0x14($t9)
/* 92DC */ lw     $t9, GOT_func_800155C4($gp)
/* 92E0 */ or     $a0, $zero, $zero
/* 92E4 */ addiu  $a1, $zero, 0xA
/* 92E8 */ add.s  $f4, $f6, $f16
/* 92EC */ jalr   $t9
/* 92F0 */ swc1   $f4, 0xA4($sp)
/* 92F4 */ lw     $gp, 0x20($sp)
/* 92F8 */ mtc1   $v0, $f8
/* 92FC */ addiu  $a0, $zero, 0x4
/* 9300 */ lw     $at, GOT_ro($gp)
/* 9304 */ cvt.s.w $f18, $f8
/* 9308 */ lw     $t9, GOT_func_800155C4($gp)
/* 930C */ lwc1   $f10, %lo(ro_8A8)($at)
/* 9310 */ addiu  $a1, $zero, 0x8
/* 9314 */ mul.s  $f6, $f18, $f10
/* 9318 */ jalr   $t9
/* 931C */ swc1   $f6, 0x94($sp)
/* 9320 */ lw     $gp, 0x20($sp)
/* 9324 */ mtc1   $v0, $f16
/* 9328 */ lui    $t5, 0x10
/* 932C */ lw     $at, GOT_ro($gp)
/* 9330 */ cvt.s.w $f4, $f16
/* 9334 */ addiu  $t4, $zero, 0x24
/* 9338 */ lwc1   $f8, %lo(ro_8AC)($at)
/* 933C */ addiu  $t3, $zero, 0x41
/* 9340 */ ori    $t5, $t5, 0x112
/* 9344 */ addiu  $t1, $zero, 0x61
/* 9348 */ mul.s  $f18, $f4, $f8
/* 934C */ sw     $t4, 0x74($sp)
/* 9350 */ sb     $t3, 0xCC($sp)
/* 9354 */ sw     $t5, 0xB0($sp)
/* 9358 */ sh     $t1, 0xAE($sp)
/* 935C */ b      .LB820
/* 9360 */ swc1   $f18, 0xA8($sp)
.L9364:
/* 9364 */ lw     $t2, 0xE4($sp)
/* 9368 */ bnez   $t2, .L9378
/* 936C */ nop
/* 9370 */ b      .LB904
/* 9374 */ addiu  $v0, $zero, -0x1
.L9378:
/* 9378 */ lw     $at, GOT_ro($gp)
/* 937C */ mtc1   $zero, $f10
/* 9380 */ lw     $t8, 0xE4($sp)
/* 9384 */ lwc1   $f6, %lo(ro_8B0)($at)
/* 9388 */ lui    $t9, 0x110
/* 938C */ addiu  $t6, $zero, 0x20
/* 9390 */ addiu  $t0, $zero, 0xFF
/* 9394 */ addiu  $t7, $zero, 0x20
/* 9398 */ ori    $t9, $t9, 0x201
/* 939C */ addiu  $t4, $zero, 0x249
/* 93A0 */ sw     $t6, 0x74($sp)
/* 93A4 */ sb     $t0, 0xCC($sp)
/* 93A8 */ sb     $t7, 0xCD($sp)
/* 93AC */ sw     $t9, 0xB0($sp)
/* 93B0 */ sh     $t4, 0xAE($sp)
/* 93B4 */ sw     $t8, 0x68($sp)
/* 93B8 */ swc1   $f10, 0xA4($sp)
/* 93BC */ swc1   $f10, 0xA0($sp)
/* 93C0 */ swc1   $f10, 0x9C($sp)
/* 93C4 */ b      .LB820
/* 93C8 */ swc1   $f6, 0xA8($sp)
.L93CC:
/* 93CC */ lw     $t9, GOT_func_800155C4($gp)
/* 93D0 */ addiu  $a0, $zero, -0x1
/* 93D4 */ addiu  $a1, $zero, 0x1
/* 93D8 */ jalr   $t9
/* 93DC */ nop
/* 93E0 */ mtc1   $v0, $f16
/* 93E4 */ lw     $t3, 0xE4($sp)
/* 93E8 */ lw     $gp, 0x20($sp)
/* 93EC */ cvt.s.w $f4, $f16
/* 93F0 */ beqz   $t3, .L9408
/* 93F4 */ swc1   $f4, 0x9C($sp)
/* 93F8 */ lwc1   $f8, 0x9C($sp)
/* 93FC */ lwc1   $f18, 0x4($t3)
/* 9400 */ add.s  $f10, $f8, $f18
/* 9404 */ swc1   $f10, 0x9C($sp)
.L9408:
/* 9408 */ lw     $t9, GOT_func_800155C4($gp)
/* 940C */ mtc1   $zero, $f6
/* 9410 */ addiu  $a0, $zero, -0x1
/* 9414 */ addiu  $a1, $zero, 0x1
/* 9418 */ jalr   $t9
/* 941C */ swc1   $f6, 0xA0($sp)
/* 9420 */ lw     $gp, 0x20($sp)
/* 9424 */ mtc1   $v0, $f16
/* 9428 */ lw     $t5, 0xE4($sp)
/* 942C */ lw     $at, GOT_ro($gp)
/* 9430 */ cvt.s.w $f4, $f16
/* 9434 */ lwc1   $f8, %lo(ro_8B4)($at)
/* 9438 */ lw     $at, GOT_ro($gp)
/* 943C */ swc1   $f8, 0x94($sp)
/* 9440 */ lwc1   $f18, %lo(ro_8B8)($at)
/* 9444 */ swc1   $f4, 0xA4($sp)
/* 9448 */ beqz   $t5, .L9464
/* 944C */ swc1   $f18, 0xA8($sp)
/* 9450 */ lwc1   $f10, 0x0($t5)
/* 9454 */ trunc.w.s $f6, $f10
/* 9458 */ mfc1   $t2, $f6
/* 945C */ b      .L946C
/* 9460 */ sw     $t2, 0x74($sp)
.L9464:
/* 9464 */ addiu  $t8, $zero, 0x78
/* 9468 */ sw     $t8, 0x74($sp)
.L946C:
/* 946C */ lui    $at, 0x3F80
/* 9470 */ mtc1   $zero, $f16
/* 9474 */ mtc1   $zero, $f4
/* 9478 */ mtc1   $zero, $f8
/* 947C */ mtc1   $at, $f18
/* 9480 */ lui    $t6, 0x8010
/* 9484 */ lw     $t9, 0xD0($sp)
/* 9488 */ ori    $t6, $t6, 0x201
/* 948C */ lui    $t0, 0x10
/* 9490 */ sw     $t6, 0xB0($sp)
/* 9494 */ ori    $t0, $t0, 0x201
/* 9498 */ addiu  $t7, $zero, 0x63
/* 949C */ sb     $zero, 0xCD($sp)
/* 94A0 */ sw     $t0, 0xB0($sp)
/* 94A4 */ sh     $t7, 0xAE($sp)
/* 94A8 */ sh     $zero, 0x40($sp)
/* 94AC */ sh     $zero, 0x3E($sp)
/* 94B0 */ swc1   $f16, 0x48($sp)
/* 94B4 */ swc1   $f4, 0x4C($sp)
/* 94B8 */ swc1   $f8, 0x50($sp)
/* 94BC */ swc1   $f18, 0x44($sp)
/* 94C0 */ lh     $t4, 0x0($t9)
/* 94C4 */ lw     $t9, GOT_func_80015DAC($gp)
/* 94C8 */ or     $a1, $sp, $zero
/* 94CC */ addiu  $a1, $a1, 0x9C
/* 94D0 */ addiu  $a0, $sp, 0x3C
/* 94D4 */ jalr   $t9
/* 94D8 */ sh     $t4, 0x3C($sp)
/* 94DC */ b      .LB820
/* 94E0 */ lw     $gp, 0x20($sp)
.L94E4:
/* 94E4 */ lw     $at, GOT_ro($gp)
/* 94E8 */ addiu  $t3, $zero, 0x8A
/* 94EC */ lui    $t5, 0x1
/* 94F0 */ lwc1   $f10, %lo(ro_8BC)($at)
/* 94F4 */ addiu  $t1, $zero, 0x30
/* 94F8 */ sw     $t3, 0x74($sp)
/* 94FC */ sw     $t5, 0xB0($sp)
/* 9500 */ sh     $t1, 0xAE($sp)
/* 9504 */ b      .LB820
/* 9508 */ swc1   $f10, 0xA8($sp)
.L950C:
/* 950C */ lw     $at, GOT_ro($gp)
/* 9510 */ addiu  $t2, $zero, 0x8A
/* 9514 */ lui    $t8, 0x1
/* 9518 */ lwc1   $f6, %lo(ro_8C0)($at)
/* 951C */ addiu  $t6, $zero, 0x30
/* 9520 */ sw     $t2, 0x74($sp)
/* 9524 */ sw     $t8, 0xB0($sp)
/* 9528 */ sh     $t6, 0xAE($sp)
/* 952C */ b      .LB820
/* 9530 */ swc1   $f6, 0xA8($sp)
.L9534:
/* 9534 */ lui    $at, 0x41A0
/* 9538 */ mtc1   $at, $f16
/* 953C */ lw     $at, GOT_ro($gp)
/* 9540 */ lui    $t7, 0x1
/* 9544 */ addiu  $t0, $zero, 0x8A
/* 9548 */ lwc1   $f4, %lo(ro_8C4)($at)
/* 954C */ ori    $t7, $t7, 0x2
/* 9550 */ addiu  $t9, $zero, 0x30
/* 9554 */ sw     $t0, 0x74($sp)
/* 9558 */ sw     $t7, 0xB0($sp)
/* 955C */ sh     $t9, 0xAE($sp)
/* 9560 */ swc1   $f16, 0xA0($sp)
/* 9564 */ b      .LB820
/* 9568 */ swc1   $f4, 0xA8($sp)
.L956C:
/* 956C */ lw     $at, GOT_ro($gp)
/* 9570 */ addiu  $t4, $zero, 0x6
/* 9574 */ addiu  $t3, $zero, 0x10
/* 9578 */ lwc1   $f8, %lo(ro_8C8)($at)
/* 957C */ addiu  $t5, $zero, 0x87
/* 9580 */ sw     $t4, 0x74($sp)
/* 9584 */ sh     $zero, 0xAC($sp)
/* 9588 */ sw     $t3, 0xB0($sp)
/* 958C */ sh     $t5, 0xAE($sp)
/* 9590 */ b      .LB820
/* 9594 */ swc1   $f8, 0xA8($sp)
.L9598:
/* 9598 */ lui    $at, 0x4100
/* 959C */ mtc1   $at, $f18
/* 95A0 */ lui    $at, 0x4220
/* 95A4 */ mtc1   $at, $f10
/* 95A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 95AC */ lui    $at, 0x40A0
/* 95B0 */ mtc1   $at, $f6
/* 95B4 */ or     $a0, $zero, $zero
/* 95B8 */ addiu  $a1, $zero, 0xA0
/* 95BC */ swc1   $f18, 0x9C($sp)
/* 95C0 */ swc1   $f10, 0xA0($sp)
/* 95C4 */ jalr   $t9
/* 95C8 */ swc1   $f6, 0xA4($sp)
/* 95CC */ addiu  $t1, $zero, 0x50
/* 95D0 */ subu   $t2, $t1, $v0
/* 95D4 */ mtc1   $t2, $f16
/* 95D8 */ lw     $gp, 0x20($sp)
/* 95DC */ or     $a0, $zero, $zero
/* 95E0 */ cvt.s.w $f4, $f16
/* 95E4 */ lw     $at, GOT_ro($gp)
/* 95E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 95EC */ addiu  $a1, $zero, 0xA0
/* 95F0 */ lwc1   $f8, %lo(ro_8CC)($at)
/* 95F4 */ mul.s  $f18, $f4, $f8
/* 95F8 */ jalr   $t9
/* 95FC */ swc1   $f18, 0x90($sp)
/* 9600 */ addiu  $t8, $zero, 0x50
/* 9604 */ subu   $t6, $t8, $v0
/* 9608 */ mtc1   $t6, $f10
/* 960C */ lw     $gp, 0x20($sp)
/* 9610 */ or     $a0, $zero, $zero
/* 9614 */ cvt.s.w $f6, $f10
/* 9618 */ lw     $at, GOT_ro($gp)
/* 961C */ lw     $t9, GOT_func_800155C4($gp)
/* 9620 */ addiu  $a1, $zero, 0x3
/* 9624 */ lwc1   $f16, %lo(ro_8D0)($at)
/* 9628 */ lw     $at, GOT_ro($gp)
/* 962C */ mul.s  $f4, $f6, $f16
/* 9630 */ lwc1   $f8, %lo(ro_8D4)($at)
/* 9634 */ swc1   $f8, 0xA8($sp)
/* 9638 */ jalr   $t9
/* 963C */ swc1   $f4, 0x98($sp)
/* 9640 */ addiu  $t0, $v0, 0x1
/* 9644 */ mtc1   $t0, $f18
/* 9648 */ lui    $at, 0x4204
/* 964C */ mtc1   $at, $f6
/* 9650 */ cvt.s.w $f10, $f18
/* 9654 */ lui    $t4, 0x11
/* 9658 */ ori    $t4, $t4, 0x214
/* 965C */ addiu  $t3, $zero, 0x30
/* 9660 */ lw     $gp, 0x20($sp)
/* 9664 */ sw     $t4, 0xB0($sp)
/* 9668 */ mul.s  $f16, $f10, $f6
/* 966C */ sh     $t3, 0xAE($sp)
/* 9670 */ trunc.w.s $f4, $f16
/* 9674 */ mfc1   $t9, $f4
/* 9678 */ b      .LB820
/* 967C */ sw     $t9, 0x74($sp)
.L9680:
/* 9680 */ lw     $t9, GOT_func_800155C4($gp)
/* 9684 */ or     $a0, $zero, $zero
/* 9688 */ addiu  $a1, $zero, 0xA0
/* 968C */ jalr   $t9
/* 9690 */ nop
/* 9694 */ addiu  $t5, $zero, 0x50
/* 9698 */ subu   $t1, $t5, $v0
/* 969C */ mtc1   $t1, $f8
/* 96A0 */ lw     $gp, 0x20($sp)
/* 96A4 */ or     $a0, $zero, $zero
/* 96A8 */ cvt.s.w $f18, $f8
/* 96AC */ lw     $at, GOT_ro($gp)
/* 96B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 96B4 */ addiu  $a1, $zero, 0x50
/* 96B8 */ lwc1   $f10, %lo(ro_8D8)($at)
/* 96BC */ mul.s  $f6, $f18, $f10
/* 96C0 */ jalr   $t9
/* 96C4 */ swc1   $f6, 0x90($sp)
/* 96C8 */ lw     $gp, 0x20($sp)
/* 96CC */ mtc1   $v0, $f16
/* 96D0 */ or     $a0, $zero, $zero
/* 96D4 */ lw     $at, GOT_ro($gp)
/* 96D8 */ cvt.s.w $f4, $f16
/* 96DC */ lw     $t9, GOT_func_800155C4($gp)
/* 96E0 */ lwc1   $f8, %lo(ro_8DC)($at)
/* 96E4 */ addiu  $a1, $zero, 0xA0
/* 96E8 */ mul.s  $f18, $f4, $f8
/* 96EC */ jalr   $t9
/* 96F0 */ swc1   $f18, 0x94($sp)
/* 96F4 */ addiu  $t2, $zero, 0x50
/* 96F8 */ subu   $t8, $t2, $v0
/* 96FC */ mtc1   $t8, $f10
/* 9700 */ lw     $gp, 0x20($sp)
/* 9704 */ or     $a0, $zero, $zero
/* 9708 */ cvt.s.w $f6, $f10
/* 970C */ lw     $at, GOT_ro($gp)
/* 9710 */ lw     $t9, GOT_func_800155C4($gp)
/* 9714 */ addiu  $a1, $zero, 0x3
/* 9718 */ lwc1   $f16, %lo(ro_8E0)($at)
/* 971C */ lw     $at, GOT_ro($gp)
/* 9720 */ mul.s  $f4, $f6, $f16
/* 9724 */ lwc1   $f8, %lo(ro_8E4)($at)
/* 9728 */ swc1   $f8, 0xA8($sp)
/* 972C */ jalr   $t9
/* 9730 */ swc1   $f4, 0x98($sp)
/* 9734 */ addiu  $t6, $v0, 0x1
/* 9738 */ mtc1   $t6, $f18
/* 973C */ lui    $at, 0x4204
/* 9740 */ mtc1   $at, $f6
/* 9744 */ cvt.s.w $f10, $f18
/* 9748 */ lui    $t9, 0x111
/* 974C */ ori    $t9, $t9, 0x214
/* 9750 */ addiu  $t4, $zero, 0x33
/* 9754 */ lw     $gp, 0x20($sp)
/* 9758 */ sw     $t9, 0xB0($sp)
/* 975C */ mul.s  $f16, $f10, $f6
/* 9760 */ sh     $t4, 0xAE($sp)
/* 9764 */ trunc.w.s $f4, $f16
/* 9768 */ mfc1   $t7, $f4
/* 976C */ b      .LB820
/* 9770 */ sw     $t7, 0x74($sp)
.L9774:
/* 9774 */ lw     $t9, GOT_func_800155C4($gp)
/* 9778 */ addiu  $a0, $zero, -0xA
/* 977C */ addiu  $a1, $zero, 0xA
/* 9780 */ jalr   $t9
/* 9784 */ nop
/* 9788 */ lw     $gp, 0x20($sp)
/* 978C */ mtc1   $v0, $f8
/* 9790 */ addiu  $a0, $zero, -0xA
/* 9794 */ lw     $at, GOT_ro($gp)
/* 9798 */ cvt.s.w $f18, $f8
/* 979C */ lw     $t9, GOT_func_800155C4($gp)
/* 97A0 */ lwc1   $f10, %lo(ro_8E8)($at)
/* 97A4 */ addiu  $a1, $zero, 0xA
/* 97A8 */ mul.s  $f6, $f18, $f10
/* 97AC */ jalr   $t9
/* 97B0 */ swc1   $f6, 0x90($sp)
/* 97B4 */ lw     $gp, 0x20($sp)
/* 97B8 */ mtc1   $v0, $f16
/* 97BC */ addiu  $a0, $zero, -0xA
/* 97C0 */ lw     $at, GOT_ro($gp)
/* 97C4 */ cvt.s.w $f4, $f16
/* 97C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 97CC */ lwc1   $f8, %lo(ro_8EC)($at)
/* 97D0 */ addiu  $a1, $zero, 0xA
/* 97D4 */ mul.s  $f18, $f4, $f8
/* 97D8 */ jalr   $t9
/* 97DC */ swc1   $f18, 0x94($sp)
/* 97E0 */ lw     $gp, 0x20($sp)
/* 97E4 */ mtc1   $v0, $f10
/* 97E8 */ addiu  $t3, $zero, 0x32
/* 97EC */ lw     $at, GOT_ro($gp)
/* 97F0 */ cvt.s.w $f6, $f10
/* 97F4 */ addiu  $t5, $zero, 0x211
/* 97F8 */ lwc1   $f16, %lo(ro_8F0)($at)
/* 97FC */ lw     $at, GOT_ro($gp)
/* 9800 */ addiu  $t1, $zero, 0x30
/* 9804 */ sw     $t3, 0x74($sp)
/* 9808 */ mul.s  $f4, $f6, $f16
/* 980C */ lwc1   $f8, %lo(ro_8F4)($at)
/* 9810 */ sw     $t5, 0xB0($sp)
/* 9814 */ sh     $t1, 0xAE($sp)
/* 9818 */ swc1   $f8, 0xA8($sp)
/* 981C */ b      .LB820
/* 9820 */ swc1   $f4, 0x98($sp)
.L9824:
/* 9824 */ lw     $t9, GOT_func_800155C4($gp)
/* 9828 */ or     $a0, $zero, $zero
/* 982C */ addiu  $a1, $zero, 0x14
/* 9830 */ jalr   $t9
/* 9834 */ nop
/* 9838 */ addiu  $t2, $zero, 0xA
/* 983C */ subu   $t8, $t2, $v0
/* 9840 */ mtc1   $t8, $f18
/* 9844 */ lw     $gp, 0x20($sp)
/* 9848 */ or     $a0, $zero, $zero
/* 984C */ cvt.s.w $f10, $f18
/* 9850 */ lw     $at, GOT_ro($gp)
/* 9854 */ lw     $t9, GOT_func_800155C4($gp)
/* 9858 */ addiu  $a1, $zero, 0x3C
/* 985C */ lwc1   $f6, %lo(ro_8F8)($at)
/* 9860 */ mul.s  $f16, $f10, $f6
/* 9864 */ jalr   $t9
/* 9868 */ swc1   $f16, 0x90($sp)
/* 986C */ lw     $gp, 0x20($sp)
/* 9870 */ mtc1   $v0, $f4
/* 9874 */ or     $a0, $zero, $zero
/* 9878 */ lw     $at, GOT_ro($gp)
/* 987C */ cvt.s.w $f8, $f4
/* 9880 */ lw     $t9, GOT_func_800155C4($gp)
/* 9884 */ lwc1   $f18, %lo(ro_8FC)($at)
/* 9888 */ addiu  $a1, $zero, 0x14
/* 988C */ mul.s  $f10, $f8, $f18
/* 9890 */ jalr   $t9
/* 9894 */ swc1   $f10, 0x94($sp)
/* 9898 */ addiu  $t6, $zero, 0xA
/* 989C */ subu   $t0, $t6, $v0
/* 98A0 */ mtc1   $t0, $f6
/* 98A4 */ lw     $gp, 0x20($sp)
/* 98A8 */ or     $a0, $zero, $zero
/* 98AC */ cvt.s.w $f16, $f6
/* 98B0 */ lw     $at, GOT_ro($gp)
/* 98B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 98B8 */ addiu  $a1, $zero, 0x4
/* 98BC */ lwc1   $f4, %lo(ro_900)($at)
/* 98C0 */ mul.s  $f8, $f16, $f4
/* 98C4 */ jalr   $t9
/* 98C8 */ swc1   $f8, 0x98($sp)
/* 98CC */ lw     $gp, 0x20($sp)
/* 98D0 */ mtc1   $v0, $f18
/* 98D4 */ or     $a0, $zero, $zero
/* 98D8 */ lw     $at, GOT_ro($gp)
/* 98DC */ cvt.s.w $f10, $f18
/* 98E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 98E4 */ lwc1   $f6, %lo(ro_904)($at)
/* 98E8 */ addiu  $a1, $zero, 0x3
/* 98EC */ mul.s  $f16, $f10, $f6
/* 98F0 */ jalr   $t9
/* 98F4 */ swc1   $f16, 0xA8($sp)
/* 98F8 */ addiu  $t7, $v0, 0x1
/* 98FC */ mtc1   $t7, $f4
/* 9900 */ lui    $at, 0x4160
/* 9904 */ mtc1   $at, $f18
/* 9908 */ cvt.s.w $f8, $f4
/* 990C */ lui    $t3, 0x100
/* 9910 */ ori    $t3, $t3, 0x211
/* 9914 */ addiu  $t5, $zero, 0x30
/* 9918 */ lw     $gp, 0x20($sp)
/* 991C */ sw     $t3, 0xB0($sp)
/* 9920 */ mul.s  $f10, $f8, $f18
/* 9924 */ sh     $t5, 0xAE($sp)
/* 9928 */ trunc.w.s $f6, $f10
/* 992C */ mfc1   $t4, $f6
/* 9930 */ b      .LB820
/* 9934 */ sw     $t4, 0x74($sp)
.L9938:
/* 9938 */ lw     $t9, GOT_func_800155C4($gp)
/* 993C */ or     $a0, $zero, $zero
/* 9940 */ addiu  $a1, $zero, 0x3C
/* 9944 */ jalr   $t9
/* 9948 */ nop
/* 994C */ lw     $gp, 0x20($sp)
/* 9950 */ mtc1   $v0, $f16
/* 9954 */ or     $a0, $zero, $zero
/* 9958 */ lw     $at, GOT_ro($gp)
/* 995C */ cvt.s.w $f4, $f16
/* 9960 */ lw     $t9, GOT_func_800155C4($gp)
/* 9964 */ lwc1   $f8, %lo(ro_908)($at)
/* 9968 */ addiu  $a1, $zero, 0x4
/* 996C */ mul.s  $f18, $f4, $f8
/* 9970 */ jalr   $t9
/* 9974 */ swc1   $f18, 0x94($sp)
/* 9978 */ lw     $gp, 0x20($sp)
/* 997C */ mtc1   $v0, $f10
/* 9980 */ or     $a0, $zero, $zero
/* 9984 */ lw     $at, GOT_ro($gp)
/* 9988 */ cvt.s.w $f6, $f10
/* 998C */ lw     $t9, GOT_func_800155C4($gp)
/* 9990 */ lwc1   $f16, %lo(ro_90C)($at)
/* 9994 */ addiu  $a1, $zero, 0x3
/* 9998 */ mul.s  $f4, $f6, $f16
/* 999C */ jalr   $t9
/* 99A0 */ swc1   $f4, 0xA8($sp)
/* 99A4 */ addiu  $t1, $v0, 0x1
/* 99A8 */ mtc1   $t1, $f8
/* 99AC */ lui    $at, 0x429C
/* 99B0 */ mtc1   $at, $f10
/* 99B4 */ cvt.s.w $f18, $f8
/* 99B8 */ lui    $t0, 0x100
/* 99BC */ addiu  $t6, $zero, 0x5
/* 99C0 */ ori    $t0, $t0, 0x211
/* 99C4 */ addiu  $t7, $zero, 0x30
/* 99C8 */ lw     $gp, 0x20($sp)
/* 99CC */ mul.s  $f6, $f18, $f10
/* 99D0 */ sb     $t6, 0xCD($sp)
/* 99D4 */ sw     $t0, 0xB0($sp)
/* 99D8 */ sh     $t7, 0xAE($sp)
/* 99DC */ trunc.w.s $f16, $f6
/* 99E0 */ mfc1   $t8, $f16
/* 99E4 */ b      .LB820
/* 99E8 */ sw     $t8, 0x74($sp)
.L99EC:
/* 99EC */ lui    $at, 0x4248
/* 99F0 */ mtc1   $at, $f4
/* 99F4 */ lw     $at, GOT_ro($gp)
/* 99F8 */ addiu  $t9, $zero, 0xC8
/* 99FC */ addiu  $t4, $zero, 0x9B
/* 9A00 */ lwc1   $f8, %lo(ro_910)($at)
/* 9A04 */ addiu  $t3, $zero, 0x12
/* 9A08 */ addiu  $t5, $zero, 0x22D
/* 9A0C */ sw     $t9, 0x74($sp)
/* 9A10 */ sb     $t4, 0xCC($sp)
/* 9A14 */ sw     $t3, 0xB0($sp)
/* 9A18 */ sh     $t5, 0xAE($sp)
/* 9A1C */ swc1   $f4, 0xA0($sp)
/* 9A20 */ b      .LB820
/* 9A24 */ swc1   $f8, 0xA8($sp)
.L9A28:
/* 9A28 */ lw     $t9, GOT_func_800155C4($gp)
/* 9A2C */ or     $a0, $zero, $zero
/* 9A30 */ addiu  $a1, $zero, 0x14
/* 9A34 */ jalr   $t9
/* 9A38 */ nop
/* 9A3C */ addiu  $t1, $zero, 0xA
/* 9A40 */ subu   $t2, $t1, $v0
/* 9A44 */ mtc1   $t2, $f18
/* 9A48 */ lw     $gp, 0x20($sp)
/* 9A4C */ or     $a0, $zero, $zero
/* 9A50 */ cvt.s.w $f10, $f18
/* 9A54 */ lw     $t9, GOT_func_800155C4($gp)
/* 9A58 */ addiu  $a1, $zero, 0x14
/* 9A5C */ jalr   $t9
/* 9A60 */ swc1   $f10, 0x9C($sp)
/* 9A64 */ lw     $gp, 0x20($sp)
/* 9A68 */ addiu  $t8, $zero, 0xA
/* 9A6C */ subu   $t6, $t8, $v0
/* 9A70 */ lw     $at, GOT_ro($gp)
/* 9A74 */ mtc1   $t6, $f6
/* 9A78 */ addiu  $t0, $zero, 0x32
/* 9A7C */ lwc1   $f4, %lo(ro_914)($at)
/* 9A80 */ lui    $at, 0x4040
/* 9A84 */ mtc1   $at, $f8
/* 9A88 */ lw     $at, GOT_ro($gp)
/* 9A8C */ cvt.s.w $f16, $f6
/* 9A90 */ addiu  $t7, $zero, 0x201
/* 9A94 */ lwc1   $f18, %lo(ro_918)($at)
/* 9A98 */ lw     $at, GOT_ro($gp)
/* 9A9C */ addiu  $t9, $zero, 0x321
/* 9AA0 */ sw     $t0, 0x74($sp)
/* 9AA4 */ lwc1   $f10, %lo(ro_91C)($at)
/* 9AA8 */ swc1   $f16, 0xA4($sp)
/* 9AAC */ sw     $t7, 0xB0($sp)
/* 9AB0 */ sh     $t9, 0xAE($sp)
/* 9AB4 */ swc1   $f4, 0x90($sp)
/* 9AB8 */ swc1   $f8, 0x94($sp)
/* 9ABC */ swc1   $f18, 0x98($sp)
/* 9AC0 */ b      .LB820
/* 9AC4 */ swc1   $f10, 0xA8($sp)
.L9AC8:
/* 9AC8 */ lui    $at, 0x41F0
/* 9ACC */ mtc1   $at, $f6
/* 9AD0 */ lw     $at, GOT_ro($gp)
/* 9AD4 */ addiu  $t4, $zero, 0x178E
/* 9AD8 */ addiu  $t3, $zero, 0xFF
/* 9ADC */ lwc1   $f16, %lo(ro_920)($at)
/* 9AE0 */ addiu  $t5, $zero, 0x10
/* 9AE4 */ addiu  $t1, $zero, 0x14
/* 9AE8 */ addiu  $t2, $zero, 0x30
/* 9AEC */ sw     $t4, 0x74($sp)
/* 9AF0 */ sb     $t3, 0xCC($sp)
/* 9AF4 */ sb     $t5, 0xCD($sp)
/* 9AF8 */ sw     $t1, 0xB0($sp)
/* 9AFC */ sh     $t2, 0xAE($sp)
/* 9B00 */ swc1   $f6, 0xA4($sp)
/* 9B04 */ b      .LB820
/* 9B08 */ swc1   $f16, 0xA8($sp)
.L9B0C:
/* 9B0C */ lui    $at, 0x4120
/* 9B10 */ mtc1   $at, $f4
/* 9B14 */ lw     $at, GOT_ro($gp)
/* 9B18 */ lui    $t6, 0x40
/* 9B1C */ addiu  $t8, $zero, 0x69
/* 9B20 */ lwc1   $f8, %lo(ro_924)($at)
/* 9B24 */ ori    $t6, $t6, 0x10
/* 9B28 */ addiu  $t0, $zero, 0x4B
/* 9B2C */ sw     $t8, 0x74($sp)
/* 9B30 */ sw     $t6, 0xB0($sp)
/* 9B34 */ sh     $t0, 0xAE($sp)
/* 9B38 */ swc1   $f4, 0xA0($sp)
/* 9B3C */ b      .LB820
/* 9B40 */ swc1   $f8, 0xA8($sp)
.L9B44:
/* 9B44 */ lw     $at, GOT_ro($gp)
/* 9B48 */ lui    $t9, 0x40
/* 9B4C */ addiu  $t7, $zero, 0x5F
/* 9B50 */ lwc1   $f18, %lo(ro_928)($at)
/* 9B54 */ ori    $t9, $t9, 0x212
/* 9B58 */ addiu  $t4, $zero, 0x4B
/* 9B5C */ sw     $t7, 0x74($sp)
/* 9B60 */ sw     $t9, 0xB0($sp)
/* 9B64 */ sh     $t4, 0xAE($sp)
/* 9B68 */ b      .LB820
/* 9B6C */ swc1   $f18, 0xA8($sp)
.L9B70:
/* 9B70 */ lw     $t9, GOT_func_800155C4($gp)
/* 9B74 */ addiu  $a0, $zero, -0xC8
/* 9B78 */ addiu  $a1, $zero, 0xC8
/* 9B7C */ jalr   $t9
/* 9B80 */ nop
/* 9B84 */ mtc1   $v0, $f10
/* 9B88 */ lw     $gp, 0x20($sp)
/* 9B8C */ lui    $at, 0x4396
/* 9B90 */ cvt.s.w $f6, $f10
/* 9B94 */ lw     $t9, GOT_func_800155C4($gp)
/* 9B98 */ mtc1   $at, $f16
/* 9B9C */ addiu  $a0, $zero, -0xC8
/* 9BA0 */ addiu  $a1, $zero, 0xC8
/* 9BA4 */ swc1   $f16, 0xA0($sp)
/* 9BA8 */ jalr   $t9
/* 9BAC */ swc1   $f6, 0x9C($sp)
/* 9BB0 */ mtc1   $v0, $f4
/* 9BB4 */ lw     $gp, 0x20($sp)
/* 9BB8 */ or     $a0, $zero, $zero
/* 9BBC */ cvt.s.w $f8, $f4
/* 9BC0 */ lw     $t9, GOT_func_800155C4($gp)
/* 9BC4 */ addiu  $a1, $zero, 0x14
/* 9BC8 */ jalr   $t9
/* 9BCC */ swc1   $f8, 0xA4($sp)
/* 9BD0 */ addiu  $t3, $zero, 0xA
/* 9BD4 */ subu   $t5, $t3, $v0
/* 9BD8 */ mtc1   $t5, $f18
/* 9BDC */ lw     $gp, 0x20($sp)
/* 9BE0 */ or     $a0, $zero, $zero
/* 9BE4 */ cvt.s.w $f10, $f18
/* 9BE8 */ lw     $at, GOT_ro($gp)
/* 9BEC */ lw     $t9, GOT_func_800155C4($gp)
/* 9BF0 */ addiu  $a1, $zero, 0x14
/* 9BF4 */ lwc1   $f6, %lo(ro_92C)($at)
/* 9BF8 */ mul.s  $f16, $f10, $f6
/* 9BFC */ jalr   $t9
/* 9C00 */ swc1   $f16, 0x90($sp)
/* 9C04 */ addiu  $t1, $zero, 0xA
/* 9C08 */ subu   $t2, $t1, $v0
/* 9C0C */ mtc1   $t2, $f4
/* 9C10 */ lw     $gp, 0x20($sp)
/* 9C14 */ or     $a0, $zero, $zero
/* 9C18 */ cvt.s.w $f8, $f4
/* 9C1C */ lw     $at, GOT_ro($gp)
/* 9C20 */ lw     $t9, GOT_func_800155C4($gp)
/* 9C24 */ addiu  $a1, $zero, 0x14
/* 9C28 */ lwc1   $f18, %lo(ro_930)($at)
/* 9C2C */ mul.s  $f10, $f8, $f18
/* 9C30 */ jalr   $t9
/* 9C34 */ swc1   $f10, 0x98($sp)
/* 9C38 */ addiu  $t8, $zero, 0xA
/* 9C3C */ subu   $t6, $t8, $v0
/* 9C40 */ mtc1   $t6, $f6
/* 9C44 */ lw     $gp, 0x20($sp)
/* 9C48 */ addiu  $t9, $zero, 0x1E
/* 9C4C */ cvt.s.w $f16, $f6
/* 9C50 */ lw     $at, GOT_ro($gp)
/* 9C54 */ sw     $t9, 0x70($sp)
/* 9C58 */ lw     $t9, GOT_func_800155C4($gp)
/* 9C5C */ lwc1   $f4, %lo(ro_934)($at)
/* 9C60 */ lw     $at, GOT_ro($gp)
/* 9C64 */ mtc1   $zero, $f10
/* 9C68 */ mul.s  $f8, $f16, $f4
/* 9C6C */ lwc1   $f18, %lo(ro_938)($at)
/* 9C70 */ lui    $at, 0x42C8
/* 9C74 */ mtc1   $at, $f6
/* 9C78 */ mtc1   $zero, $f16
/* 9C7C */ lui    $t7, 0x100
/* 9C80 */ addiu  $t0, $zero, 0x104
/* 9C84 */ ori    $t7, $t7, 0x202
/* 9C88 */ swc1   $f8, 0x94($sp)
/* 9C8C */ sw     $t0, 0x74($sp)
/* 9C90 */ sw     $t7, 0xB0($sp)
/* 9C94 */ or     $a0, $zero, $zero
/* 9C98 */ addiu  $a1, $zero, 0x14
/* 9C9C */ swc1   $f10, 0x9C($sp)
/* 9CA0 */ swc1   $f18, 0xA8($sp)
/* 9CA4 */ swc1   $f6, 0xA0($sp)
/* 9CA8 */ jalr   $t9
/* 9CAC */ swc1   $f16, 0xA4($sp)
/* 9CB0 */ addiu  $t4, $zero, 0xA
/* 9CB4 */ subu   $t3, $t4, $v0
/* 9CB8 */ mtc1   $t3, $f4
/* 9CBC */ lw     $gp, 0x20($sp)
/* 9CC0 */ lui    $t1, 0x100
/* 9CC4 */ cvt.s.w $f8, $f4
/* 9CC8 */ lw     $at, GOT_ro($gp)
/* 9CCC */ ori    $t1, $t1, 0x204
/* 9CD0 */ lui    $t2, 0x1100
/* 9CD4 */ lwc1   $f18, %lo(ro_93C)($at)
/* 9CD8 */ lw     $at, GOT_ro($gp)
/* 9CDC */ addiu  $t5, $zero, 0xA0
/* 9CE0 */ mul.s  $f10, $f8, $f18
/* 9CE4 */ lwc1   $f6, %lo(ro_940)($at)
/* 9CE8 */ sw     $t1, 0xB0($sp)
/* 9CEC */ ori    $t2, $t2, 0x204
/* 9CF0 */ addiu  $t8, $zero, 0x151
/* 9CF4 */ sw     $t5, 0x74($sp)
/* 9CF8 */ sw     $t2, 0xB0($sp)
/* 9CFC */ swc1   $f10, 0x98($sp)
/* 9D00 */ sh     $t8, 0xAE($sp)
/* 9D04 */ b      .LB820
/* 9D08 */ swc1   $f6, 0xA8($sp)
.L9D0C:
/* 9D0C */ lw     $t9, GOT_func_800155C4($gp)
/* 9D10 */ addiu  $a0, $zero, -0x50
/* 9D14 */ addiu  $a1, $zero, 0x50
/* 9D18 */ jalr   $t9
/* 9D1C */ nop
/* 9D20 */ mtc1   $v0, $f16
/* 9D24 */ lw     $gp, 0x20($sp)
/* 9D28 */ mtc1   $zero, $f8
/* 9D2C */ cvt.s.w $f4, $f16
/* 9D30 */ lw     $t9, GOT_func_800155C4($gp)
/* 9D34 */ addiu  $a0, $zero, -0x50
/* 9D38 */ addiu  $a1, $zero, 0x50
/* 9D3C */ swc1   $f8, 0xA0($sp)
/* 9D40 */ jalr   $t9
/* 9D44 */ swc1   $f4, 0x9C($sp)
/* 9D48 */ mtc1   $v0, $f18
/* 9D4C */ lw     $gp, 0x20($sp)
/* 9D50 */ addiu  $a0, $zero, 0x1
/* 9D54 */ cvt.s.w $f10, $f18
/* 9D58 */ lw     $t9, GOT_func_800155C4($gp)
/* 9D5C */ addiu  $a1, $zero, 0x4
/* 9D60 */ jalr   $t9
/* 9D64 */ swc1   $f10, 0xA4($sp)
/* 9D68 */ lw     $gp, 0x20($sp)
/* 9D6C */ mtc1   $v0, $f6
/* 9D70 */ lui    $t7, 0x100
/* 9D74 */ lw     $at, GOT_ro($gp)
/* 9D78 */ cvt.s.w $f16, $f6
/* 9D7C */ addiu  $t6, $zero, 0x140
/* 9D80 */ lwc1   $f4, %lo(ro_944)($at)
/* 9D84 */ lw     $at, GOT_ro($gp)
/* 9D88 */ addiu  $t0, $zero, 0xFF
/* 9D8C */ ori    $t7, $t7, 0x204
/* 9D90 */ mul.s  $f8, $f16, $f4
/* 9D94 */ lwc1   $f18, %lo(ro_948)($at)
/* 9D98 */ addiu  $t9, $zero, 0x151
/* 9D9C */ sw     $t6, 0x74($sp)
/* 9DA0 */ sb     $t0, 0xCC($sp)
/* 9DA4 */ sw     $t7, 0xB0($sp)
/* 9DA8 */ sh     $t9, 0xAE($sp)
/* 9DAC */ swc1   $f8, 0x94($sp)
/* 9DB0 */ b      .LB820
/* 9DB4 */ swc1   $f18, 0xA8($sp)
.L9DB8:
/* 9DB8 */ lui    $at, 0x4240
/* 9DBC */ mtc1   $at, $f10
/* 9DC0 */ lw     $t9, GOT_func_800155C4($gp)
/* 9DC4 */ lui    $at, 0xC2DC
/* 9DC8 */ mtc1   $at, $f6
/* 9DCC */ or     $a0, $zero, $zero
/* 9DD0 */ addiu  $a1, $zero, 0x14
/* 9DD4 */ swc1   $f10, 0xA0($sp)
/* 9DD8 */ jalr   $t9
/* 9DDC */ swc1   $f6, 0xA4($sp)
/* 9DE0 */ addiu  $t4, $zero, 0xA
/* 9DE4 */ subu   $t3, $t4, $v0
/* 9DE8 */ mtc1   $t3, $f16
/* 9DEC */ lw     $gp, 0x20($sp)
/* 9DF0 */ or     $a0, $zero, $zero
/* 9DF4 */ cvt.s.w $f4, $f16
/* 9DF8 */ lw     $at, GOT_ro($gp)
/* 9DFC */ lw     $t9, GOT_func_800155C4($gp)
/* 9E00 */ addiu  $a1, $zero, 0x14
/* 9E04 */ lwc1   $f8, %lo(ro_94C)($at)
/* 9E08 */ mul.s  $f18, $f4, $f8
/* 9E0C */ jalr   $t9
/* 9E10 */ swc1   $f18, 0x90($sp)
/* 9E14 */ addiu  $t5, $zero, 0xA
/* 9E18 */ subu   $t1, $t5, $v0
/* 9E1C */ mtc1   $t1, $f10
/* 9E20 */ lw     $gp, 0x20($sp)
/* 9E24 */ addiu  $t2, $zero, 0x78
/* 9E28 */ cvt.s.w $f6, $f10
/* 9E2C */ lw     $at, GOT_ro($gp)
/* 9E30 */ addiu  $t8, $zero, 0x204
/* 9E34 */ addiu  $t6, $zero, 0x1F0
/* 9E38 */ lwc1   $f16, %lo(ro_950)($at)
/* 9E3C */ lw     $at, GOT_ro($gp)
/* 9E40 */ sw     $t2, 0x74($sp)
/* 9E44 */ mul.s  $f4, $f6, $f16
/* 9E48 */ lwc1   $f8, %lo(ro_954)($at)
/* 9E4C */ sw     $t8, 0xB0($sp)
/* 9E50 */ sh     $t6, 0xAE($sp)
/* 9E54 */ swc1   $f8, 0xA8($sp)
/* 9E58 */ b      .LB820
/* 9E5C */ swc1   $f4, 0x94($sp)
.L9E60:
/* 9E60 */ lw     $t9, GOT_func_800155C4($gp)
/* 9E64 */ addiu  $a0, $zero, 0x1
/* 9E68 */ addiu  $a1, $zero, 0x4
/* 9E6C */ jalr   $t9
/* 9E70 */ nop
/* 9E74 */ lw     $gp, 0x20($sp)
/* 9E78 */ mtc1   $v0, $f18
/* 9E7C */ lui    $t9, 0xA10
/* 9E80 */ lw     $at, GOT_ro($gp)
/* 9E84 */ cvt.s.w $f10, $f18
/* 9E88 */ addiu  $t0, $zero, 0x5A
/* 9E8C */ lwc1   $f6, %lo(ro_958)($at)
/* 9E90 */ addiu  $t7, $zero, 0xFF
/* 9E94 */ ori    $t9, $t9, 0x100
/* 9E98 */ addiu  $t4, $zero, 0x56
/* 9E9C */ mul.s  $f16, $f10, $f6
/* 9EA0 */ sw     $t0, 0x74($sp)
/* 9EA4 */ sb     $t7, 0xCC($sp)
/* 9EA8 */ sw     $t9, 0xB0($sp)
/* 9EAC */ sh     $t4, 0xAE($sp)
/* 9EB0 */ sb     $zero, 0xCD($sp)
/* 9EB4 */ b      .LB820
/* 9EB8 */ swc1   $f16, 0xA8($sp)
.L9EBC:
/* 9EBC */ lw     $t9, GOT_func_800155C4($gp)
/* 9EC0 */ addiu  $a0, $zero, 0x2
/* 9EC4 */ addiu  $a1, $zero, 0x4
/* 9EC8 */ jalr   $t9
/* 9ECC */ nop
/* 9ED0 */ lw     $gp, 0x20($sp)
/* 9ED4 */ mtc1   $v0, $f4
/* 9ED8 */ lui    $t5, 0xA10
/* 9EDC */ lw     $at, GOT_ro($gp)
/* 9EE0 */ cvt.s.w $f8, $f4
/* 9EE4 */ addiu  $t3, $zero, 0xC8
/* 9EE8 */ lwc1   $f18, %lo(ro_95C)($at)
/* 9EEC */ ori    $t5, $t5, 0x201
/* 9EF0 */ addiu  $t1, $zero, 0x56
/* 9EF4 */ sw     $t3, 0x74($sp)
/* 9EF8 */ mul.s  $f10, $f8, $f18
/* 9EFC */ sw     $t5, 0xB0($sp)
/* 9F00 */ sh     $t1, 0xAE($sp)
/* 9F04 */ b      .LB820
/* 9F08 */ swc1   $f10, 0xA8($sp)
.L9F0C:
/* 9F0C */ lw     $t9, GOT_func_800155C4($gp)
/* 9F10 */ or     $a0, $zero, $zero
/* 9F14 */ addiu  $a1, $zero, 0xA
/* 9F18 */ jalr   $t9
/* 9F1C */ nop
/* 9F20 */ addiu  $t2, $zero, 0x5
/* 9F24 */ subu   $t8, $t2, $v0
/* 9F28 */ mtc1   $t8, $f6
/* 9F2C */ lw     $gp, 0x20($sp)
/* 9F30 */ or     $a0, $zero, $zero
/* 9F34 */ cvt.s.w $f16, $f6
/* 9F38 */ lw     $t9, GOT_func_800155C4($gp)
/* 9F3C */ addiu  $a1, $zero, 0xA
/* 9F40 */ jalr   $t9
/* 9F44 */ swc1   $f16, 0x9C($sp)
/* 9F48 */ addiu  $t6, $zero, 0x5
/* 9F4C */ subu   $t0, $t6, $v0
/* 9F50 */ mtc1   $t0, $f4
/* 9F54 */ lw     $gp, 0x20($sp)
/* 9F58 */ addiu  $a0, $zero, 0x2
/* 9F5C */ cvt.s.w $f8, $f4
/* 9F60 */ lw     $t9, GOT_func_800155C4($gp)
/* 9F64 */ addiu  $a1, $zero, 0xC
/* 9F68 */ jalr   $t9
/* 9F6C */ swc1   $f8, 0xA4($sp)
/* 9F70 */ lw     $gp, 0x20($sp)
/* 9F74 */ mtc1   $v0, $f18
/* 9F78 */ lui    $t9, 0xA10
/* 9F7C */ lw     $at, GOT_ro($gp)
/* 9F80 */ cvt.s.w $f10, $f18
/* 9F84 */ addiu  $t7, $zero, 0x78
/* 9F88 */ lwc1   $f6, %lo(ro_960)($at)
/* 9F8C */ ori    $t9, $t9, 0x201
/* 9F90 */ addiu  $t4, $zero, 0x56
/* 9F94 */ sw     $t7, 0x74($sp)
/* 9F98 */ mul.s  $f16, $f10, $f6
/* 9F9C */ sw     $t9, 0xB0($sp)
/* 9FA0 */ sh     $t4, 0xAE($sp)
/* 9FA4 */ b      .LB820
/* 9FA8 */ swc1   $f16, 0xA8($sp)
.L9FAC:
/* 9FAC */ lw     $t9, GOT_func_800155C4($gp)
/* 9FB0 */ lui    $at, 0x4120
/* 9FB4 */ mtc1   $at, $f4
/* 9FB8 */ addiu  $a0, $zero, 0x1
/* 9FBC */ addiu  $a1, $zero, 0x2
/* 9FC0 */ jalr   $t9
/* 9FC4 */ swc1   $f4, 0xA0($sp)
/* 9FC8 */ lw     $gp, 0x20($sp)
/* 9FCC */ mtc1   $v0, $f8
/* 9FD0 */ lui    $t5, 0xA10
/* 9FD4 */ lw     $at, GOT_ro($gp)
/* 9FD8 */ cvt.s.w $f18, $f8
/* 9FDC */ addiu  $t3, $zero, 0xC8
/* 9FE0 */ lwc1   $f10, %lo(ro_964)($at)
/* 9FE4 */ ori    $t5, $t5, 0x201
/* 9FE8 */ addiu  $t1, $zero, 0x6B
/* 9FEC */ sw     $t3, 0x74($sp)
/* 9FF0 */ mul.s  $f6, $f18, $f10
/* 9FF4 */ sw     $t5, 0xB0($sp)
/* 9FF8 */ sh     $t1, 0xAE($sp)
/* 9FFC */ b      .LB820
/* A000 */ swc1   $f6, 0xA8($sp)
.LA004:
/* A004 */ lui    $at, 0x4020
/* A008 */ mtc1   $at, $f16
/* A00C */ addiu  $t2, $zero, 0xD05
/* A010 */ addiu  $t8, $zero, 0x11
/* A014 */ addiu  $t6, $zero, 0x30
/* A018 */ sw     $t2, 0x74($sp)
/* A01C */ sb     $zero, 0xCC($sp)
/* A020 */ sw     $t8, 0xB0($sp)
/* A024 */ sh     $t6, 0xAE($sp)
/* A028 */ b      .LB820
/* A02C */ swc1   $f16, 0xA8($sp)
.LA030:
/* A030 */ lui    $at, 0x3F00
/* A034 */ mtc1   $at, $f4
/* A038 */ lui    $t7, 0x11
/* A03C */ addiu  $t0, $zero, 0xD
/* A040 */ ori    $t7, $t7, 0x212
/* A044 */ addiu  $t9, $zero, 0x33
/* A048 */ sw     $t0, 0x74($sp)
/* A04C */ sw     $t7, 0xB0($sp)
/* A050 */ sh     $t9, 0xAE($sp)
/* A054 */ b      .LB820
/* A058 */ swc1   $f4, 0xA8($sp)
.LA05C:
/* A05C */ lui    $at, 0x4220
/* A060 */ mtc1   $at, $f8
/* A064 */ lw     $at, GOT_ro($gp)
/* A068 */ lui    $t3, 0x1
/* A06C */ addiu  $t4, $zero, 0x14D
/* A070 */ lwc1   $f18, %lo(ro_968)($at)
/* A074 */ ori    $t3, $t3, 0x12
/* A078 */ addiu  $t5, $zero, 0x33
/* A07C */ sw     $t4, 0x74($sp)
/* A080 */ sw     $t3, 0xB0($sp)
/* A084 */ sh     $t5, 0xAE($sp)
/* A088 */ swc1   $f8, 0xA0($sp)
/* A08C */ b      .LB820
/* A090 */ swc1   $f18, 0xA8($sp)
.LA094:
/* A094 */ lw     $t9, GOT_func_800155C4($gp)
/* A098 */ or     $a0, $zero, $zero
/* A09C */ addiu  $a1, $zero, 0x28
/* A0A0 */ jalr   $t9
/* A0A4 */ nop
/* A0A8 */ addiu  $t1, $zero, 0x14
/* A0AC */ subu   $t2, $t1, $v0
/* A0B0 */ mtc1   $t2, $f10
/* A0B4 */ lw     $gp, 0x20($sp)
/* A0B8 */ or     $a0, $zero, $zero
/* A0BC */ cvt.s.w $f6, $f10
/* A0C0 */ lw     $t9, GOT_func_800155C4($gp)
/* A0C4 */ addiu  $a1, $zero, 0xA0
/* A0C8 */ jalr   $t9
/* A0CC */ swc1   $f6, 0xA0($sp)
/* A0D0 */ addiu  $t8, $zero, 0x50
/* A0D4 */ subu   $t6, $t8, $v0
/* A0D8 */ mtc1   $t6, $f16
/* A0DC */ lw     $gp, 0x20($sp)
/* A0E0 */ or     $a0, $zero, $zero
/* A0E4 */ cvt.s.w $f4, $f16
/* A0E8 */ lw     $at, GOT_ro($gp)
/* A0EC */ lw     $t9, GOT_func_800155C4($gp)
/* A0F0 */ addiu  $a1, $zero, 0xA0
/* A0F4 */ lwc1   $f8, %lo(ro_96C)($at)
/* A0F8 */ mul.s  $f18, $f4, $f8
/* A0FC */ jalr   $t9
/* A100 */ swc1   $f18, 0x90($sp)
/* A104 */ addiu  $t0, $zero, 0x50
/* A108 */ subu   $t7, $t0, $v0
/* A10C */ mtc1   $t7, $f10
/* A110 */ lw     $gp, 0x20($sp)
/* A114 */ or     $a0, $zero, $zero
/* A118 */ cvt.s.w $f6, $f10
/* A11C */ lw     $at, GOT_ro($gp)
/* A120 */ lw     $t9, GOT_func_800155C4($gp)
/* A124 */ addiu  $a1, $zero, 0x3
/* A128 */ lwc1   $f16, %lo(ro_970)($at)
/* A12C */ lw     $at, GOT_ro($gp)
/* A130 */ mul.s  $f4, $f6, $f16
/* A134 */ lwc1   $f8, %lo(ro_974)($at)
/* A138 */ swc1   $f8, 0xA8($sp)
/* A13C */ jalr   $t9
/* A140 */ swc1   $f4, 0x98($sp)
/* A144 */ addiu  $t9, $v0, 0x1
/* A148 */ mtc1   $t9, $f18
/* A14C */ lui    $at, 0x40C0
/* A150 */ mtc1   $at, $f6
/* A154 */ cvt.s.w $f10, $f18
/* A158 */ lui    $t5, 0x11
/* A15C */ ori    $t5, $t5, 0x204
/* A160 */ addiu  $t1, $zero, 0x30
/* A164 */ lw     $gp, 0x20($sp)
/* A168 */ sw     $t5, 0xB0($sp)
/* A16C */ mul.s  $f16, $f10, $f6
/* A170 */ sh     $t1, 0xAE($sp)
/* A174 */ trunc.w.s $f4, $f16
/* A178 */ mfc1   $t3, $f4
/* A17C */ b      .LB820
/* A180 */ sw     $t3, 0x74($sp)
.LA184:
/* A184 */ lw     $at, GOT_ro($gp)
/* A188 */ lui    $t8, 0x30
/* A18C */ addiu  $t2, $zero, 0x12
/* A190 */ lwc1   $f8, %lo(ro_978)($at)
/* A194 */ ori    $t8, $t8, 0x200
/* A198 */ addiu  $t6, $zero, 0x33
/* A19C */ sw     $t2, 0x74($sp)
/* A1A0 */ sw     $t8, 0xB0($sp)
/* A1A4 */ sh     $t6, 0xAE($sp)
/* A1A8 */ b      .LB820
/* A1AC */ swc1   $f8, 0xA8($sp)
.LA1B0:
/* A1B0 */ lui    $at, 0x420C
/* A1B4 */ mtc1   $at, $f18
/* A1B8 */ lw     $at, GOT_ro($gp)
/* A1BC */ lui    $t9, 0x30
/* A1C0 */ addiu  $t0, $zero, 0x30
/* A1C4 */ lwc1   $f10, %lo(ro_97C)($at)
/* A1C8 */ addiu  $t7, $zero, 0xC8
/* A1CC */ ori    $t9, $t9, 0x2
/* A1D0 */ addiu  $t4, $zero, 0x2C
/* A1D4 */ sw     $t0, 0x74($sp)
/* A1D8 */ sb     $t7, 0xCC($sp)
/* A1DC */ sw     $t9, 0xB0($sp)
/* A1E0 */ sh     $t4, 0xAE($sp)
/* A1E4 */ swc1   $f18, 0xA0($sp)
/* A1E8 */ b      .LB820
/* A1EC */ swc1   $f10, 0xA8($sp)
.LA1F0:
/* A1F0 */ lui    $at, 0x420C
/* A1F4 */ mtc1   $at, $f6
/* A1F8 */ lui    $at, 0x4248
/* A1FC */ mtc1   $at, $f16
/* A200 */ lw     $at, GOT_ro($gp)
/* A204 */ addiu  $t3, $zero, 0x3C
/* A208 */ addiu  $t5, $zero, 0xC8
/* A20C */ lwc1   $f4, %lo(ro_980)($at)
/* A210 */ lui    $t1, 0x30
/* A214 */ addiu  $t2, $zero, 0x2C
/* A218 */ sw     $t3, 0x74($sp)
/* A21C */ sb     $t5, 0xCC($sp)
/* A220 */ sw     $t1, 0xB0($sp)
/* A224 */ sh     $t2, 0xAE($sp)
/* A228 */ swc1   $f6, 0xA0($sp)
/* A22C */ swc1   $f16, 0xA4($sp)
/* A230 */ b      .LB820
/* A234 */ swc1   $f4, 0xA8($sp)
.LA238:
/* A238 */ lw     $at, GOT_ro($gp)
/* A23C */ addiu  $t8, $zero, 0x3C
/* A240 */ addiu  $t6, $zero, 0xC8
/* A244 */ lwc1   $f8, %lo(ro_984)($at)
/* A248 */ lui    $t0, 0x30
/* A24C */ addiu  $t7, $zero, 0x2C
/* A250 */ sw     $t8, 0x74($sp)
/* A254 */ sb     $t6, 0xCC($sp)
/* A258 */ sw     $t0, 0xB0($sp)
/* A25C */ sh     $t7, 0xAE($sp)
/* A260 */ b      .LB820
/* A264 */ swc1   $f8, 0xA8($sp)
.LA268:
/* A268 */ lw     $t9, 0xD8($sp)
/* A26C */ bnel   $t9, $zero, .LA2D8
/* A270 */ lw     $t3, 0xE4($sp)
/* A274 */ mtc1   $zero, $f18
/* A278 */ lw     $at, GOT_bss($gp)
/* A27C */ mtc1   $zero, $f10
/* A280 */ mtc1   $zero, $f6
/* A284 */ swc1   $f18, %lo(bss_C)($at)
/* A288 */ lw     $at, GOT_bss($gp)
/* A28C */ lw     $t4, GOT_bss($gp)
/* A290 */ swc1   $f10, %lo(bss_10)($at)
/* A294 */ lw     $at, GOT_bss($gp)
/* A298 */ addiu  $t4, $t4, %lo(bss_0)
/* A29C */ sw     $t4, 0xD8($sp)
/* A2A0 */ swc1   $f6, %lo(bss_14)($at)
/* A2A4 */ lui    $at, 0x3F80
/* A2A8 */ mtc1   $at, $f16
/* A2AC */ lw     $at, GOT_bss($gp)
/* A2B0 */ swc1   $f16, %lo(bss_8)($at)
/* A2B4 */ lw     $at, GOT_bss($gp)
/* A2B8 */ sh     $zero, %lo(bss_0)($at)
/* A2BC */ lw     $at, GOT_bss($gp)
/* A2C0 */ sh     $zero, %lo(bss_2)($at)
/* A2C4 */ lw     $at, GOT_bss($gp)
/* A2C8 */ sh     $zero, %lo(bss_4)($at)
/* A2CC */ lw     $at, GOT_bss($gp)
/* A2D0 */ sh     $zero, %lo(bss_6)($at)
/* A2D4 */ lw     $t3, 0xE4($sp)
.LA2D8:
/* A2D8 */ bnel   $t3, $zero, .LA2EC
/* A2DC */ lw     $t5, 0xD8($sp)
/* A2E0 */ b      .LB904
/* A2E4 */ addiu  $v0, $zero, -0x1
/* A2E8 */ lw     $t5, 0xD8($sp)
.LA2EC:
/* A2EC */ lw     $t1, 0xE4($sp)
/* A2F0 */ lw     $at, GOT_ro($gp)
/* A2F4 */ lwc1   $f4, 0xC($t5)
/* A2F8 */ addiu  $t2, $zero, 0x28
/* A2FC */ cfc1   $t8, $31
/* A300 */ swc1   $f4, 0x9C($sp)
/* A304 */ lwc1   $f8, 0x10($t5)
/* A308 */ lwc1   $f4, %lo(ro_988)($at)
/* A30C */ addiu  $t6, $zero, 0x1
/* A310 */ swc1   $f8, 0xA0($sp)
/* A314 */ lwc1   $f18, 0x14($t5)
/* A318 */ ctc1   $t6, $31
/* A31C */ swc1   $f18, 0xA4($sp)
/* A320 */ lwc1   $f10, 0x0($t1)
/* A324 */ swc1   $f10, 0x90($sp)
/* A328 */ lwc1   $f6, 0x4($t1)
/* A32C */ swc1   $f6, 0x94($sp)
/* A330 */ lwc1   $f16, 0x8($t1)
/* A334 */ sw     $t2, 0x74($sp)
/* A338 */ swc1   $f4, 0xA8($sp)
/* A33C */ swc1   $f16, 0x98($sp)
/* A340 */ lwc1   $f8, 0x8($t5)
/* A344 */ cvt.w.s $f18, $f8
/* A348 */ cfc1   $t6, $31
/* A34C */ nop
/* A350 */ andi   $t6, $t6, 0x78
/* A354 */ beqz   $t6, .LA3A0
/* A358 */ lui    $at, 0x4F00
/* A35C */ mtc1   $at, $f18
/* A360 */ addiu  $t6, $zero, 0x1
/* A364 */ sub.s  $f18, $f8, $f18
/* A368 */ ctc1   $t6, $31
/* A36C */ nop
/* A370 */ cvt.w.s $f18, $f18
/* A374 */ cfc1   $t6, $31
/* A378 */ nop
/* A37C */ andi   $t6, $t6, 0x78
/* A380 */ bnez   $t6, .LA398
/* A384 */ nop
/* A388 */ mfc1   $t6, $f18
/* A38C */ lui    $at, 0x8000
/* A390 */ b      .LA3B0
/* A394 */ or     $t6, $t6, $at
.LA398:
/* A398 */ b      .LA3B0
/* A39C */ addiu  $t6, $zero, -0x1
.LA3A0:
/* A3A0 */ mfc1   $t6, $f18
/* A3A4 */ nop
/* A3A8 */ bltz   $t6, .LA398
/* A3AC */ nop
.LA3B0:
/* A3B0 */ lui    $at, 0x3F80
/* A3B4 */ mtc1   $zero, $f10
/* A3B8 */ mtc1   $zero, $f6
/* A3BC */ mtc1   $zero, $f16
/* A3C0 */ mtc1   $at, $f4
/* A3C4 */ addiu  $t0, $zero, 0xA
/* A3C8 */ addiu  $t7, $zero, 0x200
/* A3CC */ addiu  $t9, $zero, 0x65
/* A3D0 */ sb     $t6, 0xCC($sp)
/* A3D4 */ sb     $t0, 0xCD($sp)
/* A3D8 */ sw     $t7, 0xB0($sp)
/* A3DC */ sh     $t9, 0xAE($sp)
/* A3E0 */ sh     $zero, 0x7C($sp)
/* A3E4 */ sh     $zero, 0x7A($sp)
/* A3E8 */ swc1   $f10, 0x84($sp)
/* A3EC */ swc1   $f6, 0x88($sp)
/* A3F0 */ swc1   $f16, 0x8C($sp)
/* A3F4 */ swc1   $f4, 0x80($sp)
/* A3F8 */ lh     $t4, 0x0($t5)
/* A3FC */ ctc1   $t8, $31
/* A400 */ b      .LB820
/* A404 */ sh     $t4, 0x78($sp)
.LA408:
/* A408 */ lw     $at, GOT_ro($gp)
/* A40C */ addiu  $t3, $zero, 0x1
/* A410 */ addiu  $t1, $zero, 0x11
/* A414 */ lwc1   $f8, %lo(ro_98C)($at)
/* A418 */ addiu  $t2, $zero, 0x2
/* A41C */ addiu  $t8, $zero, 0xDD
/* A420 */ sw     $t3, 0x74($sp)
/* A424 */ sb     $zero, 0xCD($sp)
/* A428 */ sw     $t1, 0xB0($sp)
/* A42C */ sw     $t2, 0xB4($sp)
/* A430 */ sh     $t8, 0xAE($sp)
/* A434 */ b      .LB820
/* A438 */ swc1   $f8, 0xA8($sp)
.LA43C:
/* A43C */ lw     $t6, 0xD8($sp)
/* A440 */ bnez   $t6, .LA4A8
/* A444 */ nop
/* A448 */ mtc1   $zero, $f18
/* A44C */ lw     $at, GOT_bss($gp)
/* A450 */ mtc1   $zero, $f10
/* A454 */ mtc1   $zero, $f6
/* A458 */ swc1   $f18, %lo(bss_C)($at)
/* A45C */ lw     $at, GOT_bss($gp)
/* A460 */ lw     $t0, GOT_bss($gp)
/* A464 */ swc1   $f10, %lo(bss_10)($at)
/* A468 */ lw     $at, GOT_bss($gp)
/* A46C */ addiu  $t0, $t0, %lo(bss_0)
/* A470 */ sw     $t0, 0xD8($sp)
/* A474 */ swc1   $f6, %lo(bss_14)($at)
/* A478 */ lui    $at, 0x3F80
/* A47C */ mtc1   $at, $f16
/* A480 */ lw     $at, GOT_bss($gp)
/* A484 */ swc1   $f16, %lo(bss_8)($at)
/* A488 */ lw     $at, GOT_bss($gp)
/* A48C */ sh     $zero, %lo(bss_0)($at)
/* A490 */ lw     $at, GOT_bss($gp)
/* A494 */ sh     $zero, %lo(bss_2)($at)
/* A498 */ lw     $at, GOT_bss($gp)
/* A49C */ sh     $zero, %lo(bss_4)($at)
/* A4A0 */ lw     $at, GOT_bss($gp)
/* A4A4 */ sh     $zero, %lo(bss_6)($at)
.LA4A8:
/* A4A8 */ lw     $t9, GOT_func_800155C4($gp)
/* A4AC */ addiu  $a0, $zero, -0x6
/* A4B0 */ addiu  $a1, $zero, 0x6
/* A4B4 */ jalr   $t9
/* A4B8 */ nop
/* A4BC */ mtc1   $v0, $f4
/* A4C0 */ lw     $gp, 0x20($sp)
/* A4C4 */ addiu  $a0, $zero, -0x6
/* A4C8 */ cvt.s.w $f8, $f4
/* A4CC */ lw     $t9, GOT_func_800155C4($gp)
/* A4D0 */ addiu  $a1, $zero, 0x6
/* A4D4 */ jalr   $t9
/* A4D8 */ swc1   $f8, 0x9C($sp)
/* A4DC */ mtc1   $v0, $f18
/* A4E0 */ lw     $gp, 0x20($sp)
/* A4E4 */ addiu  $a0, $zero, -0x2
/* A4E8 */ cvt.s.w $f10, $f18
/* A4EC */ lw     $t9, GOT_func_800155C4($gp)
/* A4F0 */ addiu  $a1, $zero, 0x2
/* A4F4 */ jalr   $t9
/* A4F8 */ swc1   $f10, 0xA4($sp)
/* A4FC */ lw     $gp, 0x20($sp)
/* A500 */ mtc1   $v0, $f6
/* A504 */ lw     $t7, 0xD8($sp)
/* A508 */ lw     $at, GOT_ro($gp)
/* A50C */ cvt.s.w $f16, $f6
/* A510 */ lwc1   $f18, 0x8($t7)
/* A514 */ lwc1   $f4, %lo(ro_990)($at)
/* A518 */ lw     $t9, GOT_func_800155C4($gp)
/* A51C */ or     $a0, $zero, $zero
/* A520 */ addiu  $a1, $zero, 0x4
/* A524 */ mul.s  $f8, $f16, $f4
/* A528 */ nop
/* A52C */ mul.s  $f10, $f8, $f18
/* A530 */ jalr   $t9
/* A534 */ swc1   $f10, 0x90($sp)
/* A538 */ lw     $gp, 0x20($sp)
/* A53C */ mtc1   $v0, $f6
/* A540 */ lw     $t9, 0xD8($sp)
/* A544 */ lw     $at, GOT_ro($gp)
/* A548 */ cvt.s.w $f16, $f6
/* A54C */ lwc1   $f18, 0x8($t9)
/* A550 */ lwc1   $f4, %lo(ro_994)($at)
/* A554 */ lw     $t9, GOT_func_800155C4($gp)
/* A558 */ addiu  $a0, $zero, -0x2
/* A55C */ addiu  $a1, $zero, 0x2
/* A560 */ mul.s  $f8, $f16, $f4
/* A564 */ nop
/* A568 */ mul.s  $f10, $f8, $f18
/* A56C */ jalr   $t9
/* A570 */ swc1   $f10, 0x94($sp)
/* A574 */ lw     $gp, 0x20($sp)
/* A578 */ mtc1   $v0, $f6
/* A57C */ lw     $t5, 0xD8($sp)
/* A580 */ lw     $at, GOT_ro($gp)
/* A584 */ cvt.s.w $f16, $f6
/* A588 */ lwc1   $f18, 0x8($t5)
/* A58C */ lwc1   $f4, %lo(ro_998)($at)
/* A590 */ lw     $at, GOT_ro($gp)
/* A594 */ lw     $t8, 0xE4($sp)
/* A598 */ addiu  $t4, $zero, 0x18
/* A59C */ mul.s  $f8, $f16, $f4
/* A5A0 */ lwc1   $f16, %lo(ro_99C)($at)
/* A5A4 */ lui    $t3, 0x108
/* A5A8 */ lui    $t1, 0x100
/* A5AC */ addiu  $t2, $zero, 0xA5
/* A5B0 */ mul.s  $f10, $f8, $f18
/* A5B4 */ swc1   $f10, 0x98($sp)
/* A5B8 */ lwc1   $f6, 0x8($t5)
/* A5BC */ sw     $t4, 0x74($sp)
/* A5C0 */ sw     $t3, 0xB0($sp)
/* A5C4 */ mul.s  $f4, $f6, $f16
/* A5C8 */ sw     $t1, 0xB4($sp)
/* A5CC */ sb     $t2, 0xCC($sp)
/* A5D0 */ beqz   $t8, .LA634
/* A5D4 */ swc1   $f4, 0xA8($sp)
/* A5D8 */ lbu    $s0, 0x0($t8)
/* A5DC */ addiu  $t0, $sp, 0x6C
/* A5E0 */ addiu  $t7, $sp, 0x6C
/* A5E4 */ sll    $t6, $s0, 8
/* A5E8 */ sw     $t6, 0x4C($t0)
/* A5EC */ sh     $t6, 0x58($t7)
/* A5F0 */ lw     $t9, 0xE4($sp)
/* A5F4 */ addiu  $t4, $sp, 0x6C
/* A5F8 */ addiu  $t3, $sp, 0x6C
/* A5FC */ lbu    $s0, 0x1($t9)
/* A600 */ addiu  $t8, $sp, 0x6C
/* A604 */ addiu  $t6, $sp, 0x6C
/* A608 */ sll    $t5, $s0, 8
/* A60C */ sw     $t5, 0x50($t4)
/* A610 */ sh     $t5, 0x5A($t3)
/* A614 */ lw     $t1, 0xE4($sp)
/* A618 */ lbu    $s0, 0x2($t1)
/* A61C */ sll    $t2, $s0, 8
/* A620 */ sw     $t2, 0x54($t8)
/* A624 */ sh     $t2, 0x5C($t6)
/* A628 */ lw     $t0, 0xB4($sp)
/* A62C */ ori    $t7, $t0, 0x20
/* A630 */ sw     $t7, 0xB4($sp)
.LA634:
/* A634 */ addiu  $t9, $zero, 0x60
/* A638 */ b      .LB820
/* A63C */ sh     $t9, 0xAE($sp)
.LA640:
/* A640 */ lw     $t5, 0xD8($sp)
/* A644 */ bnez   $t5, .LA6AC
/* A648 */ nop
/* A64C */ mtc1   $zero, $f8
/* A650 */ lw     $at, GOT_bss($gp)
/* A654 */ mtc1   $zero, $f18
/* A658 */ mtc1   $zero, $f10
/* A65C */ swc1   $f8, %lo(bss_C)($at)
/* A660 */ lw     $at, GOT_bss($gp)
/* A664 */ lw     $t4, GOT_bss($gp)
/* A668 */ swc1   $f18, %lo(bss_10)($at)
/* A66C */ lw     $at, GOT_bss($gp)
/* A670 */ addiu  $t4, $t4, %lo(bss_0)
/* A674 */ sw     $t4, 0xD8($sp)
/* A678 */ swc1   $f10, %lo(bss_14)($at)
/* A67C */ lui    $at, 0x3F80
/* A680 */ mtc1   $at, $f6
/* A684 */ lw     $at, GOT_bss($gp)
/* A688 */ swc1   $f6, %lo(bss_8)($at)
/* A68C */ lw     $at, GOT_bss($gp)
/* A690 */ sh     $zero, %lo(bss_0)($at)
/* A694 */ lw     $at, GOT_bss($gp)
/* A698 */ sh     $zero, %lo(bss_2)($at)
/* A69C */ lw     $at, GOT_bss($gp)
/* A6A0 */ sh     $zero, %lo(bss_4)($at)
/* A6A4 */ lw     $at, GOT_bss($gp)
/* A6A8 */ sh     $zero, %lo(bss_6)($at)
.LA6AC:
/* A6AC */ lw     $t9, GOT_func_800155C4($gp)
/* A6B0 */ or     $a0, $zero, $zero
/* A6B4 */ addiu  $a1, $zero, 0xA
/* A6B8 */ jalr   $t9
/* A6BC */ nop
/* A6C0 */ mtc1   $v0, $f16
/* A6C4 */ lw     $gp, 0x20($sp)
/* A6C8 */ addiu  $a0, $zero, -0x64
/* A6CC */ cvt.s.w $f4, $f16
/* A6D0 */ lw     $t9, GOT_func_800155C4($gp)
/* A6D4 */ addiu  $a1, $zero, 0x64
/* A6D8 */ jalr   $t9
/* A6DC */ swc1   $f4, 0xA0($sp)
/* A6E0 */ lw     $gp, 0x20($sp)
/* A6E4 */ mtc1   $v0, $f8
/* A6E8 */ lw     $t3, 0xD8($sp)
/* A6EC */ lw     $at, GOT_ro($gp)
/* A6F0 */ cvt.s.w $f18, $f8
/* A6F4 */ lwc1   $f16, 0x8($t3)
/* A6F8 */ lwc1   $f10, %lo(ro_9A0)($at)
/* A6FC */ lw     $t9, GOT_func_800155C4($gp)
/* A700 */ addiu  $a0, $zero, 0xC8
/* A704 */ addiu  $a1, $zero, 0x190
/* A708 */ mul.s  $f6, $f18, $f10
/* A70C */ nop
/* A710 */ mul.s  $f4, $f6, $f16
/* A714 */ jalr   $t9
/* A718 */ swc1   $f4, 0x90($sp)
/* A71C */ lw     $gp, 0x20($sp)
/* A720 */ mtc1   $v0, $f8
/* A724 */ lw     $t1, 0xD8($sp)
/* A728 */ lw     $at, GOT_ro($gp)
/* A72C */ cvt.s.w $f18, $f8
/* A730 */ lwc1   $f16, 0x8($t1)
/* A734 */ lwc1   $f10, %lo(ro_9A4)($at)
/* A738 */ lw     $t9, GOT_func_800155C4($gp)
/* A73C */ addiu  $a0, $zero, -0x64
/* A740 */ addiu  $a1, $zero, 0x64
/* A744 */ mul.s  $f6, $f18, $f10
/* A748 */ nop
/* A74C */ mul.s  $f4, $f6, $f16
/* A750 */ jalr   $t9
/* A754 */ swc1   $f4, 0x94($sp)
/* A758 */ lw     $gp, 0x20($sp)
/* A75C */ mtc1   $v0, $f8
/* A760 */ lw     $t2, 0xD8($sp)
/* A764 */ lw     $at, GOT_ro($gp)
/* A768 */ cvt.s.w $f18, $f8
/* A76C */ lwc1   $f16, 0x8($t2)
/* A770 */ lwc1   $f10, %lo(ro_9A8)($at)
/* A774 */ lw     $t9, GOT_func_800155C4($gp)
/* A778 */ addiu  $a0, $zero, 0x8
/* A77C */ addiu  $a1, $zero, 0xB
/* A780 */ mul.s  $f6, $f18, $f10
/* A784 */ nop
/* A788 */ mul.s  $f4, $f6, $f16
/* A78C */ jalr   $t9
/* A790 */ swc1   $f4, 0x98($sp)
/* A794 */ lw     $gp, 0x20($sp)
/* A798 */ mtc1   $v0, $f8
/* A79C */ lw     $t8, 0xD8($sp)
/* A7A0 */ lw     $at, GOT_ro($gp)
/* A7A4 */ cvt.s.w $f18, $f8
/* A7A8 */ lwc1   $f16, 0x8($t8)
/* A7AC */ lwc1   $f10, %lo(ro_9AC)($at)
/* A7B0 */ addiu  $t6, $zero, 0xBE
/* A7B4 */ sb     $t6, 0xCC($sp)
/* A7B8 */ lui    $at, 0x4296
/* A7BC */ mul.s  $f6, $f18, $f10
/* A7C0 */ mtc1   $at, $f18
/* A7C4 */ lw     $t3, 0xE4($sp)
/* A7C8 */ lui    $t9, 0x120
/* A7CC */ lui    $t5, 0x100
/* A7D0 */ addiu  $t4, $zero, 0x77
/* A7D4 */ mul.s  $f4, $f6, $f16
/* A7D8 */ swc1   $f4, 0xA8($sp)
/* A7DC */ lwc1   $f8, 0x8($t8)
/* A7E0 */ sw     $t9, 0xB0($sp)
/* A7E4 */ sw     $t5, 0xB4($sp)
/* A7E8 */ mul.s  $f10, $f8, $f18
/* A7EC */ sh     $t4, 0xAE($sp)
/* A7F0 */ trunc.w.s $f6, $f10
/* A7F4 */ mfc1   $t7, $f6
/* A7F8 */ beqz   $t3, .LB820
/* A7FC */ sw     $t7, 0x74($sp)
/* A800 */ lbu    $s0, 0x0($t3)
/* A804 */ addiu  $t2, $sp, 0x6C
/* A808 */ addiu  $t6, $sp, 0x6C
/* A80C */ sll    $t1, $s0, 8
/* A810 */ sw     $t1, 0x4C($t2)
/* A814 */ sh     $t1, 0x58($t6)
/* A818 */ lw     $t8, 0xE4($sp)
/* A81C */ addiu  $t7, $sp, 0x6C
/* A820 */ addiu  $t9, $sp, 0x6C
/* A824 */ lbu    $s0, 0x1($t8)
/* A828 */ addiu  $t3, $sp, 0x6C
/* A82C */ addiu  $t1, $sp, 0x6C
/* A830 */ sll    $t0, $s0, 8
/* A834 */ sw     $t0, 0x50($t7)
/* A838 */ sh     $t0, 0x5A($t9)
/* A83C */ lw     $t5, 0xE4($sp)
/* A840 */ lbu    $s0, 0x2($t5)
/* A844 */ sll    $t4, $s0, 8
/* A848 */ sw     $t4, 0x54($t3)
/* A84C */ sh     $t4, 0x5C($t1)
/* A850 */ lw     $t2, 0xB4($sp)
/* A854 */ ori    $t6, $t2, 0x20
/* A858 */ b      .LB820
/* A85C */ sw     $t6, 0xB4($sp)
.LA860:
/* A860 */ lw     $t8, 0xD8($sp)
/* A864 */ bnez   $t8, .LA8CC
/* A868 */ nop
/* A86C */ mtc1   $zero, $f16
/* A870 */ lw     $at, GOT_bss($gp)
/* A874 */ mtc1   $zero, $f4
/* A878 */ mtc1   $zero, $f8
/* A87C */ swc1   $f16, %lo(bss_C)($at)
/* A880 */ lw     $at, GOT_bss($gp)
/* A884 */ lw     $t0, GOT_bss($gp)
/* A888 */ swc1   $f4, %lo(bss_10)($at)
/* A88C */ lw     $at, GOT_bss($gp)
/* A890 */ addiu  $t0, $t0, %lo(bss_0)
/* A894 */ sw     $t0, 0xD8($sp)
/* A898 */ swc1   $f8, %lo(bss_14)($at)
/* A89C */ lui    $at, 0x3F80
/* A8A0 */ mtc1   $at, $f18
/* A8A4 */ lw     $at, GOT_bss($gp)
/* A8A8 */ swc1   $f18, %lo(bss_8)($at)
/* A8AC */ lw     $at, GOT_bss($gp)
/* A8B0 */ sh     $zero, %lo(bss_0)($at)
/* A8B4 */ lw     $at, GOT_bss($gp)
/* A8B8 */ sh     $zero, %lo(bss_2)($at)
/* A8BC */ lw     $at, GOT_bss($gp)
/* A8C0 */ sh     $zero, %lo(bss_4)($at)
/* A8C4 */ lw     $at, GOT_bss($gp)
/* A8C8 */ sh     $zero, %lo(bss_6)($at)
.LA8CC:
/* A8CC */ lw     $t9, GOT_func_800155C4($gp)
/* A8D0 */ addiu  $a0, $zero, -0x64
/* A8D4 */ addiu  $a1, $zero, 0x64
/* A8D8 */ jalr   $t9
/* A8DC */ nop
/* A8E0 */ lw     $gp, 0x20($sp)
/* A8E4 */ mtc1   $v0, $f10
/* A8E8 */ lw     $t7, 0xD8($sp)
/* A8EC */ lw     $at, GOT_ro($gp)
/* A8F0 */ cvt.s.w $f6, $f10
/* A8F4 */ lwc1   $f8, 0x8($t7)
/* A8F8 */ lwc1   $f16, %lo(ro_9B0)($at)
/* A8FC */ lw     $t9, GOT_func_800155C4($gp)
/* A900 */ addiu  $a0, $zero, 0xA
/* A904 */ addiu  $a1, $zero, 0xC8
/* A908 */ mul.s  $f4, $f6, $f16
/* A90C */ nop
/* A910 */ mul.s  $f18, $f4, $f8
/* A914 */ jalr   $t9
/* A918 */ swc1   $f18, 0x90($sp)
/* A91C */ lw     $gp, 0x20($sp)
/* A920 */ mtc1   $v0, $f10
/* A924 */ lw     $t9, 0xD8($sp)
/* A928 */ lw     $at, GOT_ro($gp)
/* A92C */ cvt.s.w $f6, $f10
/* A930 */ lwc1   $f8, 0x8($t9)
/* A934 */ lwc1   $f16, %lo(ro_9B4)($at)
/* A938 */ lw     $t9, GOT_func_800155C4($gp)
/* A93C */ addiu  $a0, $zero, -0x64
/* A940 */ addiu  $a1, $zero, 0x64
/* A944 */ mul.s  $f4, $f6, $f16
/* A948 */ nop
/* A94C */ mul.s  $f18, $f4, $f8
/* A950 */ jalr   $t9
/* A954 */ swc1   $f18, 0x94($sp)
/* A958 */ lw     $gp, 0x20($sp)
/* A95C */ mtc1   $v0, $f10
/* A960 */ lw     $t5, 0xD8($sp)
/* A964 */ lw     $at, GOT_ro($gp)
/* A968 */ cvt.s.w $f6, $f10
/* A96C */ lwc1   $f8, 0x8($t5)
/* A970 */ lwc1   $f16, %lo(ro_9B8)($at)
/* A974 */ lw     $t9, GOT_func_800155C4($gp)
/* A978 */ addiu  $a0, $zero, 0x8
/* A97C */ addiu  $a1, $zero, 0xB
/* A980 */ mul.s  $f4, $f6, $f16
/* A984 */ nop
/* A988 */ mul.s  $f18, $f4, $f8
/* A98C */ jalr   $t9
/* A990 */ swc1   $f18, 0x98($sp)
/* A994 */ lw     $gp, 0x20($sp)
/* A998 */ mtc1   $v0, $f10
/* A99C */ lw     $t4, 0xD8($sp)
/* A9A0 */ lw     $at, GOT_ro($gp)
/* A9A4 */ cvt.s.w $f6, $f10
/* A9A8 */ lwc1   $f8, 0x8($t4)
/* A9AC */ lwc1   $f16, %lo(ro_9BC)($at)
/* A9B0 */ lw     $t8, 0xE4($sp)
/* A9B4 */ addiu  $t3, $zero, 0x4B
/* A9B8 */ lui    $t1, 0x108
/* A9BC */ mul.s  $f4, $f6, $f16
/* A9C0 */ lui    $t2, 0x100
/* A9C4 */ addiu  $t6, $zero, 0x77
/* A9C8 */ sw     $t3, 0x74($sp)
/* A9CC */ sw     $t1, 0xB0($sp)
/* A9D0 */ sw     $t2, 0xB4($sp)
/* A9D4 */ sh     $t6, 0xAE($sp)
/* A9D8 */ mul.s  $f18, $f4, $f8
/* A9DC */ beqz   $t8, .LB820
/* A9E0 */ swc1   $f18, 0xA8($sp)
/* A9E4 */ lbu    $s0, 0x0($t8)
/* A9E8 */ addiu  $t7, $sp, 0x6C
/* A9EC */ addiu  $t9, $sp, 0x6C
/* A9F0 */ sll    $t0, $s0, 8
/* A9F4 */ sw     $t0, 0x4C($t7)
/* A9F8 */ sh     $t0, 0x58($t9)
/* A9FC */ lw     $t5, 0xE4($sp)
/* AA00 */ addiu  $t3, $sp, 0x6C
/* AA04 */ addiu  $t1, $sp, 0x6C
/* AA08 */ lbu    $s0, 0x1($t5)
/* AA0C */ addiu  $t8, $sp, 0x6C
/* AA10 */ addiu  $t0, $sp, 0x6C
/* AA14 */ sll    $t4, $s0, 8
/* AA18 */ sw     $t4, 0x50($t3)
/* AA1C */ sh     $t4, 0x5A($t1)
/* AA20 */ lw     $t2, 0xE4($sp)
/* AA24 */ lbu    $s0, 0x2($t2)
/* AA28 */ sll    $t6, $s0, 8
/* AA2C */ sw     $t6, 0x54($t8)
/* AA30 */ sh     $t6, 0x5C($t0)
/* AA34 */ lw     $t7, 0xB4($sp)
/* AA38 */ ori    $t9, $t7, 0x20
/* AA3C */ b      .LB820
/* AA40 */ sw     $t9, 0xB4($sp)
.LAA44:
/* AA44 */ lw     $t5, 0xD8($sp)
/* AA48 */ bnel   $t5, $zero, .LAAB4
/* AA4C */ lw     $t2, 0xB4($sp)
/* AA50 */ mtc1   $zero, $f10
/* AA54 */ lw     $at, GOT_bss($gp)
/* AA58 */ mtc1   $zero, $f6
/* AA5C */ mtc1   $zero, $f16
/* AA60 */ swc1   $f10, %lo(bss_C)($at)
/* AA64 */ lw     $at, GOT_bss($gp)
/* AA68 */ lw     $t4, GOT_bss($gp)
/* AA6C */ swc1   $f6, %lo(bss_10)($at)
/* AA70 */ lw     $at, GOT_bss($gp)
/* AA74 */ addiu  $t4, $t4, %lo(bss_0)
/* AA78 */ sw     $t4, 0xD8($sp)
/* AA7C */ swc1   $f16, %lo(bss_14)($at)
/* AA80 */ lui    $at, 0x3F80
/* AA84 */ mtc1   $at, $f4
/* AA88 */ lw     $at, GOT_bss($gp)
/* AA8C */ swc1   $f4, %lo(bss_8)($at)
/* AA90 */ lw     $at, GOT_bss($gp)
/* AA94 */ sh     $zero, %lo(bss_0)($at)
/* AA98 */ lw     $at, GOT_bss($gp)
/* AA9C */ sh     $zero, %lo(bss_2)($at)
/* AAA0 */ lw     $at, GOT_bss($gp)
/* AAA4 */ sh     $zero, %lo(bss_4)($at)
/* AAA8 */ lw     $at, GOT_bss($gp)
/* AAAC */ sh     $zero, %lo(bss_6)($at)
/* AAB0 */ lw     $t2, 0xB4($sp)
.LAAB4:
/* AAB4 */ lui    $at, 0x200
/* AAB8 */ lw     $t8, 0xD8($sp)
/* AABC */ or     $t6, $t2, $at
/* AAC0 */ lw     $at, GOT_ro($gp)
/* AAC4 */ lui    $t1, 0x8
/* AAC8 */ addiu  $t3, $zero, 0x1E
/* AACC */ lwc1   $f8, %lo(ro_9C0)($at)
/* AAD0 */ ori    $t1, $t1, 0x210
/* AAD4 */ sw     $t3, 0x74($sp)
/* AAD8 */ sw     $t1, 0xB0($sp)
/* AADC */ sw     $t6, 0xB4($sp)
/* AAE0 */ beqz   $t8, .LAAFC
/* AAE4 */ swc1   $f8, 0xA8($sp)
/* AAE8 */ lwc1   $f18, 0x8($t8)
/* AAEC */ trunc.w.s $f10, $f18
/* AAF0 */ mfc1   $t7, $f10
/* AAF4 */ b      .LAB04
/* AAF8 */ sh     $t7, 0xAE($sp)
.LAAFC:
/* AAFC */ addiu  $t9, $zero, 0x206
/* AB00 */ sh     $t9, 0xAE($sp)
.LAB04:
/* AB04 */ lw     $t5, 0x34($sp)
/* AB08 */ beql   $t5, $zero, .LB824
/* AB0C */ lw     $t8, 0xB0($sp)
/* AB10 */ lwc1   $f6, 0x0($t5)
/* AB14 */ b      .LB820
/* AB18 */ swc1   $f6, 0xA8($sp)
.LAB1C:
/* AB1C */ lw     $t4, 0xD8($sp)
/* AB20 */ bnel   $t4, $zero, .LAB8C
/* AB24 */ lw     $t1, 0xD8($sp)
/* AB28 */ mtc1   $zero, $f16
/* AB2C */ lw     $at, GOT_bss($gp)
/* AB30 */ mtc1   $zero, $f4
/* AB34 */ mtc1   $zero, $f8
/* AB38 */ swc1   $f16, %lo(bss_C)($at)
/* AB3C */ lw     $at, GOT_bss($gp)
/* AB40 */ lw     $t3, GOT_bss($gp)
/* AB44 */ swc1   $f4, %lo(bss_10)($at)
/* AB48 */ lw     $at, GOT_bss($gp)
/* AB4C */ addiu  $t3, $t3, %lo(bss_0)
/* AB50 */ sw     $t3, 0xD8($sp)
/* AB54 */ swc1   $f8, %lo(bss_14)($at)
/* AB58 */ lui    $at, 0x3F80
/* AB5C */ mtc1   $at, $f18
/* AB60 */ lw     $at, GOT_bss($gp)
/* AB64 */ swc1   $f18, %lo(bss_8)($at)
/* AB68 */ lw     $at, GOT_bss($gp)
/* AB6C */ sh     $zero, %lo(bss_0)($at)
/* AB70 */ lw     $at, GOT_bss($gp)
/* AB74 */ sh     $zero, %lo(bss_2)($at)
/* AB78 */ lw     $at, GOT_bss($gp)
/* AB7C */ sh     $zero, %lo(bss_4)($at)
/* AB80 */ lw     $at, GOT_bss($gp)
/* AB84 */ sh     $zero, %lo(bss_6)($at)
/* AB88 */ lw     $t1, 0xD8($sp)
.LAB8C:
/* AB8C */ lw     $t9, GOT_func_800155C4($gp)
/* AB90 */ addiu  $a0, $zero, -0x64
/* AB94 */ lwc1   $f10, 0xC($t1)
/* AB98 */ addiu  $a1, $zero, 0x64
/* AB9C */ swc1   $f10, 0x9C($sp)
/* ABA0 */ lwc1   $f6, 0x10($t1)
/* ABA4 */ swc1   $f6, 0xA0($sp)
/* ABA8 */ lwc1   $f16, 0x14($t1)
/* ABAC */ jalr   $t9
/* ABB0 */ swc1   $f16, 0xA4($sp)
/* ABB4 */ lw     $gp, 0x20($sp)
/* ABB8 */ mtc1   $v0, $f4
/* ABBC */ or     $a0, $zero, $zero
/* ABC0 */ lw     $at, GOT_ro($gp)
/* ABC4 */ cvt.s.w $f8, $f4
/* ABC8 */ lw     $t9, GOT_func_800155C4($gp)
/* ABCC */ lwc1   $f18, %lo(ro_9C4)($at)
/* ABD0 */ addiu  $a1, $zero, 0x64
/* ABD4 */ mul.s  $f10, $f8, $f18
/* ABD8 */ jalr   $t9
/* ABDC */ swc1   $f10, 0x90($sp)
/* ABE0 */ lw     $gp, 0x20($sp)
/* ABE4 */ mtc1   $v0, $f6
/* ABE8 */ addiu  $a0, $zero, -0x64
/* ABEC */ lw     $at, GOT_ro($gp)
/* ABF0 */ cvt.s.w $f16, $f6
/* ABF4 */ lw     $t9, GOT_func_800155C4($gp)
/* ABF8 */ lwc1   $f4, %lo(ro_9C8)($at)
/* ABFC */ addiu  $a1, $zero, 0x64
/* AC00 */ mul.s  $f8, $f16, $f4
/* AC04 */ jalr   $t9
/* AC08 */ swc1   $f8, 0x94($sp)
/* AC0C */ lw     $gp, 0x20($sp)
/* AC10 */ mtc1   $v0, $f18
/* AC14 */ addiu  $a0, $zero, 0x1F4
/* AC18 */ lw     $at, GOT_ro($gp)
/* AC1C */ cvt.s.w $f10, $f18
/* AC20 */ lw     $t9, GOT_func_800155C4($gp)
/* AC24 */ lwc1   $f6, %lo(ro_9CC)($at)
/* AC28 */ addiu  $a1, $zero, 0x320
/* AC2C */ mul.s  $f16, $f10, $f6
/* AC30 */ jalr   $t9
/* AC34 */ swc1   $f16, 0x98($sp)
/* AC38 */ lw     $gp, 0x20($sp)
/* AC3C */ mtc1   $v0, $f4
/* AC40 */ lw     $t0, 0xD8($sp)
/* AC44 */ lw     $at, GOT_ro($gp)
/* AC48 */ cvt.s.w $f8, $f4
/* AC4C */ lui    $t6, 0x108
/* AC50 */ lwc1   $f18, %lo(ro_9D0)($at)
/* AC54 */ addiu  $t2, $zero, 0x50
/* AC58 */ ori    $t6, $t6, 0x8200
/* AC5C */ lui    $t8, 0x10
/* AC60 */ mul.s  $f10, $f8, $f18
/* AC64 */ sw     $t2, 0x74($sp)
/* AC68 */ sw     $t6, 0xB0($sp)
/* AC6C */ sw     $t8, 0xB4($sp)
/* AC70 */ swc1   $f10, 0xA8($sp)
/* AC74 */ lwc1   $f6, 0x8($t0)
/* AC78 */ trunc.w.s $f16, $f6
/* AC7C */ mfc1   $t9, $f16
/* AC80 */ b      .LB820
/* AC84 */ sh     $t9, 0xAE($sp)
.LAC88:
/* AC88 */ lw     $at, GOT_ro($gp)
/* AC8C */ lw     $t1, 0x34($sp)
/* AC90 */ lui    $t4, 0x18
/* AC94 */ lwc1   $f4, %lo(ro_9D4)($at)
/* AC98 */ addiu  $t5, $zero, 0x1E
/* AC9C */ ori    $t4, $t4, 0x210
/* ACA0 */ addiu  $t3, $zero, 0x159
/* ACA4 */ sw     $t5, 0x74($sp)
/* ACA8 */ sw     $t4, 0xB0($sp)
/* ACAC */ sh     $t3, 0xAE($sp)
/* ACB0 */ beqz   $t1, .LB820
/* ACB4 */ swc1   $f4, 0xA8($sp)
/* ACB8 */ lwc1   $f8, 0x0($t1)
/* ACBC */ b      .LB820
/* ACC0 */ swc1   $f8, 0xA8($sp)
.LACC4:
/* ACC4 */ lw     $t9, GOT_func_800155C4($gp)
/* ACC8 */ lui    $t6, 0x18
/* ACCC */ addiu  $t2, $zero, 0x28
/* ACD0 */ ori    $t6, $t6, 0x210
/* ACD4 */ sw     $t2, 0x74($sp)
/* ACD8 */ sw     $t6, 0xB0($sp)
/* ACDC */ addiu  $a0, $zero, 0x8
/* ACE0 */ jalr   $t9
/* ACE4 */ addiu  $a1, $zero, 0xC
/* ACE8 */ lw     $gp, 0x20($sp)
/* ACEC */ mtc1   $v0, $f18
/* ACF0 */ addiu  $t8, $zero, 0x5C
/* ACF4 */ lw     $at, GOT_ro($gp)
/* ACF8 */ cvt.s.w $f10, $f18
/* ACFC */ sh     $t8, 0xAE($sp)
/* AD00 */ lwc1   $f6, %lo(ro_9D8)($at)
/* AD04 */ mul.s  $f16, $f10, $f6
/* AD08 */ b      .LB820
/* AD0C */ swc1   $f16, 0xA8($sp)
.LAD10:
/* AD10 */ lw     $t0, 0xD8($sp)
/* AD14 */ bnel   $t0, $zero, .LAD80
/* AD18 */ lw     $t9, 0xD8($sp)
/* AD1C */ mtc1   $zero, $f4
/* AD20 */ lw     $at, GOT_bss($gp)
/* AD24 */ mtc1   $zero, $f8
/* AD28 */ mtc1   $zero, $f18
/* AD2C */ swc1   $f4, %lo(bss_C)($at)
/* AD30 */ lw     $at, GOT_bss($gp)
/* AD34 */ lw     $t7, GOT_bss($gp)
/* AD38 */ swc1   $f8, %lo(bss_10)($at)
/* AD3C */ lw     $at, GOT_bss($gp)
/* AD40 */ addiu  $t7, $t7, %lo(bss_0)
/* AD44 */ sw     $t7, 0xD8($sp)
/* AD48 */ swc1   $f18, %lo(bss_14)($at)
/* AD4C */ lui    $at, 0x3F80
/* AD50 */ mtc1   $at, $f10
/* AD54 */ lw     $at, GOT_bss($gp)
/* AD58 */ swc1   $f10, %lo(bss_8)($at)
/* AD5C */ lw     $at, GOT_bss($gp)
/* AD60 */ sh     $zero, %lo(bss_0)($at)
/* AD64 */ lw     $at, GOT_bss($gp)
/* AD68 */ sh     $zero, %lo(bss_2)($at)
/* AD6C */ lw     $at, GOT_bss($gp)
/* AD70 */ sh     $zero, %lo(bss_4)($at)
/* AD74 */ lw     $at, GOT_bss($gp)
/* AD78 */ sh     $zero, %lo(bss_6)($at)
/* AD7C */ lw     $t9, 0xD8($sp)
.LAD80:
/* AD80 */ beqz   $t9, .LADA4
/* AD84 */ nop
/* AD88 */ lwc1   $f6, 0xC($t9)
/* AD8C */ swc1   $f6, 0x9C($sp)
/* AD90 */ lwc1   $f16, 0x10($t9)
/* AD94 */ swc1   $f16, 0xA0($sp)
/* AD98 */ lwc1   $f4, 0x14($t9)
/* AD9C */ b      .LAE2C
/* ADA0 */ swc1   $f4, 0xA4($sp)
.LADA4:
/* ADA4 */ lw     $t9, GOT_func_800155C4($gp)
/* ADA8 */ addiu  $a0, $zero, -0xA
/* ADAC */ addiu  $a1, $zero, 0xA
/* ADB0 */ jalr   $t9
/* ADB4 */ nop
/* ADB8 */ lw     $gp, 0x20($sp)
/* ADBC */ mtc1   $v0, $f8
/* ADC0 */ addiu  $a0, $zero, -0xA
/* ADC4 */ lw     $at, GOT_ro($gp)
/* ADC8 */ cvt.s.w $f18, $f8
/* ADCC */ lw     $t9, GOT_func_800155C4($gp)
/* ADD0 */ lwc1   $f10, %lo(ro_9DC)($at)
/* ADD4 */ addiu  $a1, $zero, 0xA
/* ADD8 */ mul.s  $f6, $f18, $f10
/* ADDC */ jalr   $t9
/* ADE0 */ swc1   $f6, 0x9C($sp)
/* ADE4 */ lw     $gp, 0x20($sp)
/* ADE8 */ mtc1   $v0, $f16
/* ADEC */ addiu  $a0, $zero, -0xA
/* ADF0 */ lw     $at, GOT_ro($gp)
/* ADF4 */ cvt.s.w $f4, $f16
/* ADF8 */ lw     $t9, GOT_func_800155C4($gp)
/* ADFC */ lwc1   $f8, %lo(ro_9E0)($at)
/* AE00 */ addiu  $a1, $zero, 0xA
/* AE04 */ mul.s  $f18, $f4, $f8
/* AE08 */ jalr   $t9
/* AE0C */ swc1   $f18, 0xA0($sp)
/* AE10 */ lw     $gp, 0x20($sp)
/* AE14 */ mtc1   $v0, $f10
/* AE18 */ lw     $at, GOT_ro($gp)
/* AE1C */ cvt.s.w $f6, $f10
/* AE20 */ lwc1   $f16, %lo(ro_9E4)($at)
/* AE24 */ mul.s  $f4, $f6, $f16
/* AE28 */ swc1   $f4, 0xA4($sp)
.LAE2C:
/* AE2C */ lw     $at, GOT_ro($gp)
/* AE30 */ mtc1   $zero, $f8
/* AE34 */ mtc1   $zero, $f10
/* AE38 */ lwc1   $f18, %lo(ro_9E8)($at)
/* AE3C */ lw     $at, GOT_ro($gp)
/* AE40 */ lui    $t1, 0x8008
/* AE44 */ lui    $t2, 0x100
/* AE48 */ lwc1   $f6, %lo(ro_9EC)($at)
/* AE4C */ addiu  $t5, $zero, 0x96
/* AE50 */ addiu  $t4, $zero, 0x1E
/* AE54 */ addiu  $t3, $zero, 0xFF
/* AE58 */ ori    $t1, $t1, 0x209
/* AE5C */ ori    $t2, $t2, 0x20
/* AE60 */ addiu  $t6, $zero, 0x5F
/* AE64 */ sw     $t5, 0x74($sp)
/* AE68 */ sb     $t4, 0xCD($sp)
/* AE6C */ sb     $t3, 0xCC($sp)
/* AE70 */ sw     $t1, 0xB0($sp)
/* AE74 */ sw     $t2, 0xB4($sp)
/* AE78 */ sh     $t6, 0xAE($sp)
/* AE7C */ ori    $t8, $zero, 0xFFFF
/* AE80 */ addiu  $t0, $sp, 0x6C
/* AE84 */ swc1   $f8, 0x90($sp)
/* AE88 */ swc1   $f18, 0x94($sp)
/* AE8C */ swc1   $f10, 0x98($sp)
/* AE90 */ swc1   $f6, 0xA8($sp)
/* AE94 */ sh     $t8, 0x58($t0)
/* AE98 */ ori    $t7, $zero, 0xFFFF
/* AE9C */ addiu  $t9, $sp, 0x6C
/* AEA0 */ sh     $t7, 0x5A($t9)
/* AEA4 */ addiu  $t4, $sp, 0x6C
/* AEA8 */ ori    $t5, $zero, 0xA000
/* AEAC */ sh     $t5, 0x5C($t4)
/* AEB0 */ addiu  $t1, $sp, 0x6C
/* AEB4 */ ori    $t3, $zero, 0xFFFF
/* AEB8 */ sw     $t3, 0x4C($t1)
/* AEBC */ addiu  $t6, $sp, 0x6C
/* AEC0 */ ori    $t2, $zero, 0xFFFF
/* AEC4 */ sw     $t2, 0x50($t6)
/* AEC8 */ ori    $t8, $zero, 0xC000
/* AECC */ b      .LB820
/* AED0 */ sw     $t8, 0x54($t0)
.LAED4:
/* AED4 */ lw     $t9, GOT_func_800155C4($gp)
/* AED8 */ addiu  $a0, $zero, -0x64
/* AEDC */ addiu  $a1, $zero, 0x64
/* AEE0 */ jalr   $t9
/* AEE4 */ nop
/* AEE8 */ lw     $gp, 0x20($sp)
/* AEEC */ mtc1   $v0, $f16
/* AEF0 */ addiu  $a0, $zero, -0x64
/* AEF4 */ lw     $at, GOT_ro($gp)
/* AEF8 */ cvt.s.w $f4, $f16
/* AEFC */ lw     $t9, GOT_func_800155C4($gp)
/* AF00 */ lwc1   $f8, %lo(ro_9F0)($at)
/* AF04 */ addiu  $a1, $zero, 0x64
/* AF08 */ mul.s  $f18, $f4, $f8
/* AF0C */ jalr   $t9
/* AF10 */ swc1   $f18, 0x9C($sp)
/* AF14 */ lw     $gp, 0x20($sp)
/* AF18 */ mtc1   $v0, $f10
/* AF1C */ addiu  $a0, $zero, -0x64
/* AF20 */ lw     $at, GOT_ro($gp)
/* AF24 */ cvt.s.w $f6, $f10
/* AF28 */ lw     $t9, GOT_func_800155C4($gp)
/* AF2C */ lwc1   $f16, %lo(ro_9F4)($at)
/* AF30 */ addiu  $a1, $zero, 0x64
/* AF34 */ mul.s  $f4, $f6, $f16
/* AF38 */ jalr   $t9
/* AF3C */ swc1   $f4, 0xA0($sp)
/* AF40 */ lw     $gp, 0x20($sp)
/* AF44 */ mtc1   $v0, $f8
/* AF48 */ addiu  $a0, $zero, 0x8
/* AF4C */ lw     $at, GOT_ro($gp)
/* AF50 */ cvt.s.w $f18, $f8
/* AF54 */ lw     $t9, GOT_func_800155C4($gp)
/* AF58 */ lwc1   $f10, %lo(ro_9F8)($at)
/* AF5C */ addiu  $a1, $zero, 0xA
/* AF60 */ mul.s  $f6, $f18, $f10
/* AF64 */ jalr   $t9
/* AF68 */ swc1   $f6, 0xA4($sp)
/* AF6C */ lw     $gp, 0x20($sp)
/* AF70 */ mtc1   $v0, $f16
/* AF74 */ or     $a0, $zero, $zero
/* AF78 */ lw     $at, GOT_ro($gp)
/* AF7C */ cvt.s.w $f4, $f16
/* AF80 */ lw     $t9, GOT_func_800155C4($gp)
/* AF84 */ lwc1   $f8, %lo(ro_9FC)($at)
/* AF88 */ addiu  $a1, $zero, 0x28
/* AF8C */ mul.s  $f18, $f4, $f8
/* AF90 */ jalr   $t9
/* AF94 */ swc1   $f18, 0x94($sp)
/* AF98 */ beqz   $v0, .LAFEC
/* AF9C */ lw     $gp, 0x20($sp)
/* AFA0 */ lw     $t9, GOT_func_800155C4($gp)
/* AFA4 */ addiu  $a0, $zero, 0x8
/* AFA8 */ addiu  $a1, $zero, 0x14
/* AFAC */ jalr   $t9
/* AFB0 */ nop
/* AFB4 */ lw     $gp, 0x20($sp)
/* AFB8 */ mtc1   $v0, $f10
/* AFBC */ addiu  $a0, $zero, 0x5A
/* AFC0 */ lw     $at, GOT_ro($gp)
/* AFC4 */ cvt.s.w $f6, $f10
/* AFC8 */ lw     $t9, GOT_func_800155C4($gp)
/* AFCC */ lwc1   $f16, %lo(ro_A00)($at)
/* AFD0 */ addiu  $a1, $zero, 0x78
/* AFD4 */ mul.s  $f4, $f6, $f16
/* AFD8 */ jalr   $t9
/* AFDC */ swc1   $f4, 0xA8($sp)
/* AFE0 */ lw     $gp, 0x20($sp)
/* AFE4 */ b      .LB024
/* AFE8 */ sw     $v0, 0x74($sp)
.LAFEC:
/* AFEC */ lw     $t9, GOT_func_800155C4($gp)
/* AFF0 */ addiu  $a0, $zero, 0x15
/* AFF4 */ addiu  $a1, $zero, 0x29
/* AFF8 */ jalr   $t9
/* AFFC */ nop
/* B000 */ lw     $gp, 0x20($sp)
/* B004 */ mtc1   $v0, $f8
/* B008 */ addiu  $t7, $zero, 0x1CC
/* B00C */ lw     $at, GOT_ro($gp)
/* B010 */ cvt.s.w $f18, $f8
/* B014 */ sw     $t7, 0x74($sp)
/* B018 */ lwc1   $f10, %lo(ro_A04)($at)
/* B01C */ mul.s  $f6, $f18, $f10
/* B020 */ swc1   $f6, 0xA8($sp)
.LB024:
/* B024 */ lui    $t9, 0x8038
/* B028 */ lui    $t5, 0x100
/* B02C */ ori    $t9, $t9, 0x201
/* B030 */ ori    $t5, $t5, 0x20
/* B034 */ addiu  $t4, $zero, 0x162
/* B038 */ addiu  $t3, $zero, 0x7F
/* B03C */ sw     $t9, 0xB0($sp)
/* B040 */ sw     $t5, 0xB4($sp)
/* B044 */ sh     $t4, 0xAE($sp)
/* B048 */ sb     $t3, 0xCC($sp)
/* B04C */ ori    $t1, $zero, 0xFF00
/* B050 */ addiu  $t2, $sp, 0x6C
/* B054 */ sw     $t1, 0x4C($t2)
/* B058 */ ori    $t6, $zero, 0xAC00
/* B05C */ addiu  $t8, $sp, 0x6C
/* B060 */ sw     $t6, 0x50($t8)
/* B064 */ addiu  $t0, $zero, 0x2800
/* B068 */ addiu  $t7, $sp, 0x6C
/* B06C */ sw     $t0, 0x54($t7)
/* B070 */ addiu  $t5, $sp, 0x6C
/* B074 */ ori    $t9, $zero, 0xE100
/* B078 */ sh     $t9, 0x58($t5)
/* B07C */ addiu  $t3, $sp, 0x6C
/* B080 */ ori    $t4, $zero, 0xAC00
/* B084 */ sh     $t4, 0x5A($t3)
/* B088 */ addiu  $t1, $zero, 0xB00
/* B08C */ b      .LB820
/* B090 */ sh     $t1, 0x5C($t2)
.LB094:
/* B094 */ lw     $t6, 0xD8($sp)
/* B098 */ bnez   $t6, .LB100
/* B09C */ nop
/* B0A0 */ mtc1   $zero, $f16
/* B0A4 */ lw     $at, GOT_bss($gp)
/* B0A8 */ mtc1   $zero, $f4
/* B0AC */ mtc1   $zero, $f8
/* B0B0 */ swc1   $f16, %lo(bss_C)($at)
/* B0B4 */ lw     $at, GOT_bss($gp)
/* B0B8 */ lw     $t8, GOT_bss($gp)
/* B0BC */ swc1   $f4, %lo(bss_10)($at)
/* B0C0 */ lw     $at, GOT_bss($gp)
/* B0C4 */ addiu  $t8, $t8, %lo(bss_0)
/* B0C8 */ sw     $t8, 0xD8($sp)
/* B0CC */ swc1   $f8, %lo(bss_14)($at)
/* B0D0 */ lui    $at, 0x3F80
/* B0D4 */ mtc1   $at, $f18
/* B0D8 */ lw     $at, GOT_bss($gp)
/* B0DC */ swc1   $f18, %lo(bss_8)($at)
/* B0E0 */ lw     $at, GOT_bss($gp)
/* B0E4 */ sh     $zero, %lo(bss_0)($at)
/* B0E8 */ lw     $at, GOT_bss($gp)
/* B0EC */ sh     $zero, %lo(bss_2)($at)
/* B0F0 */ lw     $at, GOT_bss($gp)
/* B0F4 */ sh     $zero, %lo(bss_4)($at)
/* B0F8 */ lw     $at, GOT_bss($gp)
/* B0FC */ sh     $zero, %lo(bss_6)($at)
.LB100:
/* B100 */ lw     $t9, GOT_func_800155C4($gp)
/* B104 */ addiu  $a0, $zero, -0x2
/* B108 */ addiu  $a1, $zero, 0x2
/* B10C */ jalr   $t9
/* B110 */ nop
/* B114 */ lw     $gp, 0x20($sp)
/* B118 */ mtc1   $v0, $f10
/* B11C */ addiu  $a0, $zero, 0x2
/* B120 */ lw     $at, GOT_ro($gp)
/* B124 */ cvt.s.w $f6, $f10
/* B128 */ lw     $t9, GOT_func_800155C4($gp)
/* B12C */ lwc1   $f16, %lo(ro_A08)($at)
/* B130 */ addiu  $a1, $zero, 0x5
/* B134 */ mul.s  $f4, $f6, $f16
/* B138 */ jalr   $t9
/* B13C */ swc1   $f4, 0x90($sp)
/* B140 */ lw     $gp, 0x20($sp)
/* B144 */ mtc1   $v0, $f8
/* B148 */ addiu  $a0, $zero, 0x1
/* B14C */ lw     $at, GOT_ro($gp)
/* B150 */ cvt.s.w $f18, $f8
/* B154 */ lw     $t9, GOT_func_800155C4($gp)
/* B158 */ lwc1   $f10, %lo(ro_A0C)($at)
/* B15C */ addiu  $a1, $zero, 0x3
/* B160 */ mul.s  $f6, $f18, $f10
/* B164 */ jalr   $t9
/* B168 */ swc1   $f6, 0x94($sp)
/* B16C */ lw     $gp, 0x20($sp)
/* B170 */ mtc1   $v0, $f16
/* B174 */ lw     $t0, 0xD8($sp)
/* B178 */ lw     $at, GOT_ro($gp)
/* B17C */ cvt.s.w $f4, $f16
/* B180 */ lui    $t5, 0x1C
/* B184 */ lwc1   $f8, %lo(ro_A10)($at)
/* B188 */ lw     $at, GOT_ro($gp)
/* B18C */ addiu  $t7, $zero, 0x28
/* B190 */ lui    $t9, 0x100
/* B194 */ mul.s  $f18, $f4, $f8
/* B198 */ lwc1   $f4, %lo(ro_A14)($at)
/* B19C */ ori    $t5, $t5, 0x208
/* B1A0 */ addiu  $t4, $zero, 0x5F
/* B1A4 */ swc1   $f18, 0x98($sp)
/* B1A8 */ lwc1   $f10, 0xC($t0)
/* B1AC */ swc1   $f10, 0x9C($sp)
/* B1B0 */ lwc1   $f6, 0x10($t0)
/* B1B4 */ swc1   $f6, 0xA0($sp)
/* B1B8 */ lwc1   $f16, 0x14($t0)
/* B1BC */ sw     $t7, 0x74($sp)
/* B1C0 */ sw     $t9, 0xB4($sp)
/* B1C4 */ sw     $t5, 0xB0($sp)
/* B1C8 */ sh     $t4, 0xAE($sp)
/* B1CC */ swc1   $f4, 0xA8($sp)
/* B1D0 */ b      .LB820
/* B1D4 */ swc1   $f16, 0xA4($sp)
.LB1D8:
/* B1D8 */ lw     $t3, 0xD8($sp)
/* B1DC */ bnez   $t3, .LB244
/* B1E0 */ nop
/* B1E4 */ mtc1   $zero, $f8
/* B1E8 */ lw     $at, GOT_bss($gp)
/* B1EC */ mtc1   $zero, $f18
/* B1F0 */ mtc1   $zero, $f10
/* B1F4 */ swc1   $f8, %lo(bss_C)($at)
/* B1F8 */ lw     $at, GOT_bss($gp)
/* B1FC */ lw     $t1, GOT_bss($gp)
/* B200 */ swc1   $f18, %lo(bss_10)($at)
/* B204 */ lw     $at, GOT_bss($gp)
/* B208 */ addiu  $t1, $t1, %lo(bss_0)
/* B20C */ sw     $t1, 0xD8($sp)
/* B210 */ swc1   $f10, %lo(bss_14)($at)
/* B214 */ lui    $at, 0x3F80
/* B218 */ mtc1   $at, $f6
/* B21C */ lw     $at, GOT_bss($gp)
/* B220 */ swc1   $f6, %lo(bss_8)($at)
/* B224 */ lw     $at, GOT_bss($gp)
/* B228 */ sh     $zero, %lo(bss_0)($at)
/* B22C */ lw     $at, GOT_bss($gp)
/* B230 */ sh     $zero, %lo(bss_2)($at)
/* B234 */ lw     $at, GOT_bss($gp)
/* B238 */ sh     $zero, %lo(bss_4)($at)
/* B23C */ lw     $at, GOT_bss($gp)
/* B240 */ sh     $zero, %lo(bss_6)($at)
.LB244:
/* B244 */ lw     $t9, GOT_func_800155C4($gp)
/* B248 */ or     $a0, $zero, $zero
/* B24C */ addiu  $a1, $zero, 0x4
/* B250 */ jalr   $t9
/* B254 */ nop
/* B258 */ lw     $gp, 0x20($sp)
/* B25C */ mtc1   $v0, $f16
/* B260 */ addiu  $a0, $zero, 0x2
/* B264 */ lw     $at, GOT_ro($gp)
/* B268 */ cvt.s.w $f4, $f16
/* B26C */ lw     $t9, GOT_func_800155C4($gp)
/* B270 */ lwc1   $f8, %lo(ro_A18)($at)
/* B274 */ addiu  $a1, $zero, 0x4
/* B278 */ mul.s  $f18, $f4, $f8
/* B27C */ jalr   $t9
/* B280 */ swc1   $f18, 0x94($sp)
/* B284 */ lw     $gp, 0x20($sp)
/* B288 */ mtc1   $v0, $f10
/* B28C */ lw     $t2, 0xD8($sp)
/* B290 */ lw     $at, GOT_ro($gp)
/* B294 */ cvt.s.w $f6, $f10
/* B298 */ lui    $t8, 0x11C
/* B29C */ lwc1   $f16, %lo(ro_A1C)($at)
/* B2A0 */ lw     $at, GOT_ro($gp)
/* B2A4 */ addiu  $t6, $zero, 0x64
/* B2A8 */ ori    $t8, $t8, 0x200
/* B2AC */ mul.s  $f4, $f6, $f16
/* B2B0 */ lwc1   $f6, %lo(ro_A20)($at)
/* B2B4 */ lui    $t0, 0x100
/* B2B8 */ addiu  $t7, $zero, 0x60
/* B2BC */ swc1   $f4, 0x98($sp)
/* B2C0 */ lwc1   $f8, 0xC($t2)
/* B2C4 */ swc1   $f8, 0x9C($sp)
/* B2C8 */ lwc1   $f18, 0x10($t2)
/* B2CC */ swc1   $f18, 0xA0($sp)
/* B2D0 */ lwc1   $f10, 0x14($t2)
/* B2D4 */ sw     $t6, 0x74($sp)
/* B2D8 */ sw     $t8, 0xB0($sp)
/* B2DC */ sw     $t0, 0xB4($sp)
/* B2E0 */ sh     $t7, 0xAE($sp)
/* B2E4 */ swc1   $f6, 0xA8($sp)
/* B2E8 */ b      .LB820
/* B2EC */ swc1   $f10, 0xA4($sp)
.LB2F0:
/* B2F0 */ lw     $t9, 0xD8($sp)
/* B2F4 */ bnel   $t9, $zero, .LB360
/* B2F8 */ lw     $t4, 0xD8($sp)
/* B2FC */ mtc1   $zero, $f16
/* B300 */ lw     $at, GOT_bss($gp)
/* B304 */ mtc1   $zero, $f4
/* B308 */ mtc1   $zero, $f8
/* B30C */ swc1   $f16, %lo(bss_C)($at)
/* B310 */ lw     $at, GOT_bss($gp)
/* B314 */ lw     $t5, GOT_bss($gp)
/* B318 */ swc1   $f4, %lo(bss_10)($at)
/* B31C */ lw     $at, GOT_bss($gp)
/* B320 */ addiu  $t5, $t5, %lo(bss_0)
/* B324 */ sw     $t5, 0xD8($sp)
/* B328 */ swc1   $f8, %lo(bss_14)($at)
/* B32C */ lui    $at, 0x3F80
/* B330 */ mtc1   $at, $f18
/* B334 */ lw     $at, GOT_bss($gp)
/* B338 */ swc1   $f18, %lo(bss_8)($at)
/* B33C */ lw     $at, GOT_bss($gp)
/* B340 */ sh     $zero, %lo(bss_0)($at)
/* B344 */ lw     $at, GOT_bss($gp)
/* B348 */ sh     $zero, %lo(bss_2)($at)
/* B34C */ lw     $at, GOT_bss($gp)
/* B350 */ sh     $zero, %lo(bss_4)($at)
/* B354 */ lw     $at, GOT_bss($gp)
/* B358 */ sh     $zero, %lo(bss_6)($at)
/* B35C */ lw     $t4, 0xD8($sp)
.LB360:
/* B360 */ lw     $at, GOT_ro($gp)
/* B364 */ lui    $t1, 0x1C
/* B368 */ lwc1   $f10, 0xC($t4)
/* B36C */ lwc1   $f4, %lo(ro_A24)($at)
/* B370 */ addiu  $t3, $zero, 0x50
/* B374 */ swc1   $f10, 0x9C($sp)
/* B378 */ lwc1   $f6, 0x10($t4)
/* B37C */ ori    $t1, $t1, 0x200
/* B380 */ lui    $t2, 0x100
/* B384 */ swc1   $f6, 0xA0($sp)
/* B388 */ lwc1   $f16, 0x14($t4)
/* B38C */ addiu  $t6, $zero, 0x60
/* B390 */ addiu  $t8, $zero, 0xA5
/* B394 */ sw     $t3, 0x74($sp)
/* B398 */ sw     $t1, 0xB0($sp)
/* B39C */ sw     $t2, 0xB4($sp)
/* B3A0 */ sh     $t6, 0xAE($sp)
/* B3A4 */ sb     $t8, 0xCC($sp)
/* B3A8 */ swc1   $f4, 0xA8($sp)
/* B3AC */ b      .LB820
/* B3B0 */ swc1   $f16, 0xA4($sp)
/* B3B4 */ lw     $t0, 0xD8($sp)
.LB3B8:
/* B3B8 */ bnel   $t0, $zero, .LB424
/* B3BC */ lui    $at, 0xBF00
/* B3C0 */ mtc1   $zero, $f8
/* B3C4 */ lw     $at, GOT_bss($gp)
/* B3C8 */ mtc1   $zero, $f18
/* B3CC */ mtc1   $zero, $f10
/* B3D0 */ swc1   $f8, %lo(bss_C)($at)
/* B3D4 */ lw     $at, GOT_bss($gp)
/* B3D8 */ lw     $t7, GOT_bss($gp)
/* B3DC */ swc1   $f18, %lo(bss_10)($at)
/* B3E0 */ lw     $at, GOT_bss($gp)
/* B3E4 */ addiu  $t7, $t7, %lo(bss_0)
/* B3E8 */ sw     $t7, 0xD8($sp)
/* B3EC */ swc1   $f10, %lo(bss_14)($at)
/* B3F0 */ lui    $at, 0x3F80
/* B3F4 */ mtc1   $at, $f6
/* B3F8 */ lw     $at, GOT_bss($gp)
/* B3FC */ swc1   $f6, %lo(bss_8)($at)
/* B400 */ lw     $at, GOT_bss($gp)
/* B404 */ sh     $zero, %lo(bss_0)($at)
/* B408 */ lw     $at, GOT_bss($gp)
/* B40C */ sh     $zero, %lo(bss_2)($at)
/* B410 */ lw     $at, GOT_bss($gp)
/* B414 */ sh     $zero, %lo(bss_4)($at)
/* B418 */ lw     $at, GOT_bss($gp)
/* B41C */ sh     $zero, %lo(bss_6)($at)
/* B420 */ lui    $at, 0xBF00
.LB424:
/* B424 */ mtc1   $at, $f16
/* B428 */ lw     $t9, 0xD8($sp)
/* B42C */ addiu  $a0, $zero, 0x32
/* B430 */ swc1   $f16, 0x98($sp)
/* B434 */ lwc1   $f4, 0xC($t9)
/* B438 */ addiu  $a1, $zero, 0x64
/* B43C */ swc1   $f4, 0x9C($sp)
/* B440 */ lwc1   $f8, 0x10($t9)
/* B444 */ swc1   $f8, 0xA0($sp)
/* B448 */ lwc1   $f18, 0x14($t9)
/* B44C */ lw     $t9, GOT_func_800155C4($gp)
/* B450 */ swc1   $f18, 0xA4($sp)
/* B454 */ jalr   $t9
/* B458 */ nop
/* B45C */ lw     $gp, 0x20($sp)
/* B460 */ mtc1   $v0, $f10
/* B464 */ addiu  $a0, $zero, 0x28
/* B468 */ lw     $at, GOT_ro($gp)
/* B46C */ cvt.s.w $f6, $f10
/* B470 */ lw     $t9, GOT_func_800155C4($gp)
/* B474 */ lwc1   $f16, %lo(ro_A28)($at)
/* B478 */ addiu  $a1, $zero, 0x50
/* B47C */ mul.s  $f4, $f6, $f16
/* B480 */ jalr   $t9
/* B484 */ swc1   $f4, 0xA8($sp)
/* B488 */ lui    $t5, 0x814
/* B48C */ ori    $t5, $t5, 0x200
/* B490 */ lui    $t4, 0x100
/* B494 */ addiu  $t3, $zero, 0x5F
/* B498 */ lw     $gp, 0x20($sp)
/* B49C */ sw     $v0, 0x74($sp)
/* B4A0 */ sw     $t5, 0xB0($sp)
/* B4A4 */ sw     $t4, 0xB4($sp)
/* B4A8 */ b      .LB820
/* B4AC */ sh     $t3, 0xAE($sp)
.LB4B0:
/* B4B0 */ lw     $t1, 0xD8($sp)
/* B4B4 */ bnel   $t1, $zero, .LB520
/* B4B8 */ lw     $t0, 0xD8($sp)
/* B4BC */ mtc1   $zero, $f8
/* B4C0 */ lw     $at, GOT_bss($gp)
/* B4C4 */ mtc1   $zero, $f18
/* B4C8 */ mtc1   $zero, $f10
/* B4CC */ swc1   $f8, %lo(bss_C)($at)
/* B4D0 */ lw     $at, GOT_bss($gp)
/* B4D4 */ lw     $t2, GOT_bss($gp)
/* B4D8 */ swc1   $f18, %lo(bss_10)($at)
/* B4DC */ lw     $at, GOT_bss($gp)
/* B4E0 */ addiu  $t2, $t2, %lo(bss_0)
/* B4E4 */ sw     $t2, 0xD8($sp)
/* B4E8 */ swc1   $f10, %lo(bss_14)($at)
/* B4EC */ lui    $at, 0x3F80
/* B4F0 */ mtc1   $at, $f6
/* B4F4 */ lw     $at, GOT_bss($gp)
/* B4F8 */ swc1   $f6, %lo(bss_8)($at)
/* B4FC */ lw     $at, GOT_bss($gp)
/* B500 */ sh     $zero, %lo(bss_0)($at)
/* B504 */ lw     $at, GOT_bss($gp)
/* B508 */ sh     $zero, %lo(bss_2)($at)
/* B50C */ lw     $at, GOT_bss($gp)
/* B510 */ sh     $zero, %lo(bss_4)($at)
/* B514 */ lw     $at, GOT_bss($gp)
/* B518 */ sh     $zero, %lo(bss_6)($at)
/* B51C */ lw     $t0, 0xD8($sp)
.LB520:
/* B520 */ addiu  $t6, $zero, 0x2BC
/* B524 */ addiu  $t8, $zero, 0x462
/* B528 */ sh     $t6, 0x78($sp)
/* B52C */ sh     $t8, 0xAE($sp)
/* B530 */ lwc1   $f16, 0xC($t0)
/* B534 */ lw     $t9, GOT_func_800155C4($gp)
/* B538 */ addiu  $a0, $zero, 0xA
/* B53C */ swc1   $f16, 0x9C($sp)
/* B540 */ lwc1   $f4, 0x10($t0)
/* B544 */ addiu  $a1, $zero, 0x14
/* B548 */ jalr   $t9
/* B54C */ swc1   $f4, 0xA0($sp)
/* B550 */ lw     $gp, 0x20($sp)
/* B554 */ mtc1   $v0, $f8
/* B558 */ mtc1   $zero, $f16
/* B55C */ lw     $at, GOT_ro($gp)
/* B560 */ cvt.s.w $f18, $f8
/* B564 */ mtc1   $zero, $f4
/* B568 */ lwc1   $f10, %lo(ro_A2C)($at)
/* B56C */ lui    $at, 0x3F80
/* B570 */ mtc1   $zero, $f8
/* B574 */ lui    $t9, 0xA
/* B578 */ mul.s  $f6, $f18, $f10
/* B57C */ mtc1   $at, $f18
/* B580 */ addiu  $t7, $zero, 0xAA
/* B584 */ ori    $t9, $t9, 0x104
/* B588 */ sw     $t7, 0x74($sp)
/* B58C */ sw     $t9, 0xB0($sp)
/* B590 */ sh     $zero, 0x7A($sp)
/* B594 */ swc1   $f6, 0xA8($sp)
/* B598 */ sh     $zero, 0x7C($sp)
/* B59C */ swc1   $f16, 0x84($sp)
/* B5A0 */ swc1   $f4, 0x88($sp)
/* B5A4 */ swc1   $f8, 0x8C($sp)
/* B5A8 */ b      .LB820
/* B5AC */ swc1   $f18, 0x80($sp)
.LB5B0:
/* B5B0 */ lw     $t5, 0xD8($sp)
/* B5B4 */ bnez   $t5, .LB61C
/* B5B8 */ nop
/* B5BC */ mtc1   $zero, $f10
/* B5C0 */ lw     $at, GOT_bss($gp)
/* B5C4 */ mtc1   $zero, $f6
/* B5C8 */ mtc1   $zero, $f16
/* B5CC */ swc1   $f10, %lo(bss_C)($at)
/* B5D0 */ lw     $at, GOT_bss($gp)
/* B5D4 */ lw     $t4, GOT_bss($gp)
/* B5D8 */ swc1   $f6, %lo(bss_10)($at)
/* B5DC */ lw     $at, GOT_bss($gp)
/* B5E0 */ addiu  $t4, $t4, %lo(bss_0)
/* B5E4 */ sw     $t4, 0xD8($sp)
/* B5E8 */ swc1   $f16, %lo(bss_14)($at)
/* B5EC */ lui    $at, 0x3F80
/* B5F0 */ mtc1   $at, $f4
/* B5F4 */ lw     $at, GOT_bss($gp)
/* B5F8 */ swc1   $f4, %lo(bss_8)($at)
/* B5FC */ lw     $at, GOT_bss($gp)
/* B600 */ sh     $zero, %lo(bss_0)($at)
/* B604 */ lw     $at, GOT_bss($gp)
/* B608 */ sh     $zero, %lo(bss_2)($at)
/* B60C */ lw     $at, GOT_bss($gp)
/* B610 */ sh     $zero, %lo(bss_4)($at)
/* B614 */ lw     $at, GOT_bss($gp)
/* B618 */ sh     $zero, %lo(bss_6)($at)
.LB61C:
/* B61C */ lw     $t9, GOT_func_800155C4($gp)
/* B620 */ addiu  $a0, $zero, -0x28
/* B624 */ addiu  $a1, $zero, 0x28
/* B628 */ jalr   $t9
/* B62C */ nop
/* B630 */ lw     $gp, 0x20($sp)
/* B634 */ mtc1   $v0, $f8
/* B638 */ addiu  $a0, $zero, 0xA
/* B63C */ lw     $at, GOT_ro($gp)
/* B640 */ cvt.s.w $f18, $f8
/* B644 */ lw     $t9, GOT_func_800155C4($gp)
/* B648 */ lwc1   $f10, %lo(ro_A30)($at)
/* B64C */ addiu  $a1, $zero, 0x50
/* B650 */ mul.s  $f6, $f18, $f10
/* B654 */ jalr   $t9
/* B658 */ swc1   $f6, 0x90($sp)
/* B65C */ lw     $gp, 0x20($sp)
/* B660 */ mtc1   $v0, $f16
/* B664 */ addiu  $a0, $zero, -0x28
/* B668 */ lw     $at, GOT_ro($gp)
/* B66C */ cvt.s.w $f4, $f16
/* B670 */ lw     $t9, GOT_func_800155C4($gp)
/* B674 */ lwc1   $f8, %lo(ro_A34)($at)
/* B678 */ addiu  $a1, $zero, 0x28
/* B67C */ mul.s  $f18, $f4, $f8
/* B680 */ jalr   $t9
/* B684 */ swc1   $f18, 0x94($sp)
/* B688 */ lw     $gp, 0x20($sp)
/* B68C */ mtc1   $v0, $f10
/* B690 */ addiu  $a0, $zero, 0x5
/* B694 */ lw     $at, GOT_ro($gp)
/* B698 */ cvt.s.w $f6, $f10
/* B69C */ lw     $t9, GOT_func_800155C4($gp)
/* B6A0 */ lwc1   $f16, %lo(ro_A38)($at)
/* B6A4 */ addiu  $a1, $zero, 0x19
/* B6A8 */ mul.s  $f4, $f6, $f16
/* B6AC */ jalr   $t9
/* B6B0 */ swc1   $f4, 0x98($sp)
/* B6B4 */ lw     $gp, 0x20($sp)
/* B6B8 */ mtc1   $v0, $f8
/* B6BC */ addiu  $a0, $zero, 0x122
/* B6C0 */ lw     $at, GOT_ro($gp)
/* B6C4 */ cvt.s.w $f18, $f8
/* B6C8 */ lw     $t9, GOT_func_800155C4($gp)
/* B6CC */ lwc1   $f10, %lo(ro_A3C)($at)
/* B6D0 */ addiu  $a1, $zero, 0x15E
/* B6D4 */ mul.s  $f6, $f18, $f10
/* B6D8 */ jalr   $t9
/* B6DC */ swc1   $f6, 0xA8($sp)
/* B6E0 */ lw     $gp, 0x20($sp)
/* B6E4 */ addiu  $t3, $zero, 0xFF
/* B6E8 */ sw     $v0, 0x74($sp)
/* B6EC */ lw     $t9, GOT_func_800155C4($gp)
/* B6F0 */ sb     $t3, 0xCC($sp)
/* B6F4 */ or     $a0, $zero, $zero
/* B6F8 */ jalr   $t9
/* B6FC */ ori    $a1, $zero, 0xFFFF
/* B700 */ lw     $gp, 0x20($sp)
/* B704 */ sh     $v0, 0x78($sp)
/* B708 */ or     $a0, $zero, $zero
/* B70C */ lw     $t9, GOT_func_800155C4($gp)
/* B710 */ ori    $a1, $zero, 0xFFFF
/* B714 */ jalr   $t9
/* B718 */ nop
/* B71C */ lw     $gp, 0x20($sp)
/* B720 */ sh     $v0, 0x7A($sp)
/* B724 */ or     $a0, $zero, $zero
/* B728 */ lw     $t9, GOT_func_800155C4($gp)
/* B72C */ ori    $a1, $zero, 0xFFFF
/* B730 */ jalr   $t9
/* B734 */ nop
/* B738 */ lw     $gp, 0x20($sp)
/* B73C */ sh     $v0, 0x78($sp)
/* B740 */ addiu  $a0, $zero, 0xE6
/* B744 */ lw     $t9, GOT_func_800155C4($gp)
/* B748 */ addiu  $a1, $zero, 0x320
/* B74C */ jalr   $t9
/* B750 */ nop
/* B754 */ mtc1   $v0, $f16
/* B758 */ lw     $gp, 0x20($sp)
/* B75C */ addiu  $a0, $zero, 0xE6
/* B760 */ cvt.s.w $f4, $f16
/* B764 */ lw     $t9, GOT_func_800155C4($gp)
/* B768 */ addiu  $a1, $zero, 0x320
/* B76C */ jalr   $t9
/* B770 */ swc1   $f4, 0x84($sp)
/* B774 */ mtc1   $v0, $f8
/* B778 */ lw     $gp, 0x20($sp)
/* B77C */ addiu  $a0, $zero, 0xE6
/* B780 */ cvt.s.w $f18, $f8
/* B784 */ lw     $t9, GOT_func_800155C4($gp)
/* B788 */ addiu  $a1, $zero, 0x320
/* B78C */ jalr   $t9
/* B790 */ swc1   $f18, 0x88($sp)
/* B794 */ mtc1   $v0, $f10
/* B798 */ lw     $gp, 0x20($sp)
/* B79C */ lui    $t1, 0x100
/* B7A0 */ cvt.s.w $f6, $f10
/* B7A4 */ lw     $t9, GOT_func_800155C4($gp)
/* B7A8 */ lui    $t2, 0x8600
/* B7AC */ ori    $t1, $t1, 0x20
/* B7B0 */ ori    $t2, $t2, 0x8
/* B7B4 */ sw     $t1, 0xB4($sp)
/* B7B8 */ swc1   $f6, 0x8C($sp)
/* B7BC */ sw     $t2, 0xB0($sp)
/* B7C0 */ or     $a0, $zero, $zero
/* B7C4 */ jalr   $t9
/* B7C8 */ addiu  $a1, $zero, 0xFFF
/* B7CC */ ori    $at, $zero, 0xF000
/* B7D0 */ addu   $s0, $v0, $at
/* B7D4 */ lw     $gp, 0x20($sp)
/* B7D8 */ addiu  $t6, $sp, 0x6C
/* B7DC */ sw     $s0, 0x4C($t6)
/* B7E0 */ addiu  $t8, $sp, 0x6C
/* B7E4 */ sh     $s0, 0x58($t8)
/* B7E8 */ ori    $t0, $zero, 0xE000
/* B7EC */ addiu  $t7, $sp, 0x6C
/* B7F0 */ sw     $t0, 0x50($t7)
/* B7F4 */ addiu  $t9, $sp, 0x6C
/* B7F8 */ lw     $t5, 0x50($t9)
/* B7FC */ ori    $t4, $zero, 0xE000
/* B800 */ addiu  $t3, $sp, 0x6C
/* B804 */ sh     $t5, 0x5A($t9)
/* B808 */ sw     $t4, 0x54($t3)
/* B80C */ addiu  $t1, $sp, 0x6C
/* B810 */ lw     $t2, 0x54($t1)
/* B814 */ addiu  $t6, $zero, 0x567
/* B818 */ sh     $t2, 0x5C($t1)
/* B81C */ sh     $t6, 0xAE($sp)
.LB820:
/* B820 */ lw     $t8, 0xB0($sp)
.LB824:
/* B824 */ lw     $t0, 0xDC($sp)
/* B828 */ or     $t7, $t8, $t0
/* B82C */ andi   $t5, $t7, 0x1
/* B830 */ beqz   $t5, .LB848
/* B834 */ sw     $t7, 0xB0($sp)
/* B838 */ andi   $t9, $t7, 0x2
/* B83C */ beqz   $t9, .LB848
/* B840 */ xori   $t4, $t7, 0x2
/* B844 */ sw     $t4, 0xB0($sp)
.LB848:
/* B848 */ lw     $t3, 0xB0($sp)
/* B84C */ andi   $t2, $t3, 0x1
/* B850 */ beqz   $t2, .LB8D8
/* B854 */ nop
/* B858 */ lw     $t1, 0xDC($sp)
/* B85C */ sll    $t6, $t1, 10
/* B860 */ bgezl  $t6, .LB8A0
/* B864 */ lw     $t8, 0x6C($sp)
/* B868 */ lwc1   $f16, 0x9C($sp)
/* B86C */ lwc1   $f4, 0x84($sp)
/* B870 */ lwc1   $f18, 0xA0($sp)
/* B874 */ lwc1   $f10, 0x88($sp)
/* B878 */ add.s  $f8, $f16, $f4
/* B87C */ lwc1   $f4, 0x8C($sp)
/* B880 */ lwc1   $f16, 0xA4($sp)
/* B884 */ add.s  $f6, $f18, $f10
/* B888 */ swc1   $f8, 0x9C($sp)
/* B88C */ add.s  $f8, $f16, $f4
/* B890 */ swc1   $f6, 0xA0($sp)
/* B894 */ b      .LB8D8
/* B898 */ swc1   $f8, 0xA4($sp)
/* B89C */ lw     $t8, 0x6C($sp)
.LB8A0:
/* B8A0 */ beqz   $t8, .LB8D8
/* B8A4 */ nop
/* B8A8 */ lwc1   $f18, 0x9C($sp)
/* B8AC */ lwc1   $f10, 0x18($t8)
/* B8B0 */ lwc1   $f16, 0xA0($sp)
/* B8B4 */ add.s  $f6, $f18, $f10
/* B8B8 */ lwc1   $f18, 0xA4($sp)
/* B8BC */ swc1   $f6, 0x9C($sp)
/* B8C0 */ lwc1   $f4, 0x1C($t8)
/* B8C4 */ add.s  $f8, $f16, $f4
/* B8C8 */ swc1   $f8, 0xA0($sp)
/* B8CC */ lwc1   $f10, 0x20($t8)
/* B8D0 */ add.s  $f6, $f18, $f10
/* B8D4 */ swc1   $f6, 0xA4($sp)
.LB8D8:
/* B8D8 */ lw     $t0, GOT_D_8008C9B4($gp)
/* B8DC */ addiu  $a0, $sp, 0x6C
/* B8E0 */ lw     $a1, 0x30($sp)
/* B8E4 */ lw     $t0, 0x0($t0)
/* B8E8 */ lw     $t5, 0x0($t0)
/* B8EC */ lw     $t9, 0x8($t5)  # D_8008C9B4[1]
/* B8F0 */ jalr   $t9
/* B8F4 */ nop
/* B8F8 */ sh     $v0, 0x62($sp)
/* B8FC */ lw     $gp, 0x20($sp)
/* B900 */ lh     $v0, 0x62($sp)
.LB904:
/* B904 */ lw     $ra, 0x24($sp)
/* B908 */ lw     $s0, 0x1C($sp)
/* B90C */ addiu  $sp, $sp, 0xD0
/* B910 */ jr     $ra
/* B914 */ nop
/* B918 */ nop
/* B91C */ nop

dll_rodata
ro_0:
    .asciz "alpha %d\n"
    .balign 4
ro_C:
    .word 0x3A83126F  # 0.001f
ro_10:
    .word 0x3DCCCCCD  # 0.1f
ro_14:
    .word 0x3E99999A  # 0.3f
ro_18:
    .word 0x3A83126F  # 0.001f
ro_1C:
    .word 0x3DCCCCCD  # 0.1f
ro_20:
    .word 0x399D4952  # 0.0003f
ro_24:
    .word 0x3E99999A  # 0.3f
jtbl_28:
    .gpword .L5468
    .gpword .L5690
    .gpword .L5790
    .gpword .L5890
    .gpword .L59B8
    .gpword .L53D8
    .gpword .L5358
    .gpword .L5220
    .gpword .L50A4
    .gpword .LB4B0
    .gpword .L4E24
    .gpword .L4DDC
    .gpword .L4CF0
    .gpword .L4C80
    .gpword .L4A18
    .gpword .L48B8
    .gpword .L4690
    .gpword .L456C
    .gpword .L41E8
    .gpword .L41A0
    .gpword .L416C
    .gpword .L43A8
    .gpword .L3E7C
    .gpword .L32AC
    .gpword .L32AC
    .gpword .L32AC
    .gpword .L1C90
    .gpword .L33C8
    .gpword .L33C8
    .gpword .L33C8
    .gpword .L3784
    .gpword .L3950
    .gpword .L3D54
    .gpword .L3B7C
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L4EFC
    .gpword .L1C90
    .gpword .L34A4
    .gpword .L3520
    .gpword .L3708
    .gpword .L3748
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L2F34
    .gpword .L2FE4
    .gpword .L3098
    .gpword .L3204
    .gpword .L2684
    .gpword .L2784
    .gpword .L2884
    .gpword .L2984
    .gpword .L2A84
    .gpword .L2BB0
    .gpword .L2CDC
    .gpword .L2E08
    .gpword .L22F4
    .gpword .L23A0
    .gpword .L24F8
    .gpword .L244C
    .gpword .L1D90
    .gpword .L1E60
    .gpword .L1FA0
    .gpword .L2030
    .gpword .L20C0
    .gpword .LB5B0
    .gpword .L2150
    .gpword .L1ECC
    .gpword .L1F38
    .gpword .L21C0
jtbl_154:
    .gpword .LB094
    .gpword .LB1D8
    .gpword .LB2F0
    .gpword .LAA44
    .gpword .LAB1C
    .gpword .LAC88
    .gpword .L1C90
    .gpword .L1C90
    .gpword .LACC4
    .gpword .L5D6C
jtbl_17C:
    .gpword .L956C
    .gpword .L61E8
    .gpword .L8CB0
    .gpword .L63A0
    .gpword .L6308
    .gpword .L6424
    .gpword .LA184
    .gpword .L65C0
    .gpword .LA1B0
    .gpword .LA1F0
    .gpword .LA238
    .gpword .L1C90
    .gpword .L94E4
    .gpword .L950C
    .gpword .L9534
    .gpword .L9598
    .gpword .LA094
    .gpword .L9680
    .gpword .LA05C
    .gpword .LA004
    .gpword .LA030
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L9774
    .gpword .L9824
    .gpword .L9938
    .gpword .L9B70
    .gpword .L9DB8
    .gpword .L9E60
    .gpword .L9EBC
    .gpword .L99EC
    .gpword .L9A28
    .gpword .L9AC8
    .gpword .L9B0C
    .gpword .L9B44
    .gpword .L9200
    .gpword .L93CC
    .gpword .L9FAC
    .gpword .L90DC
    .gpword .L1C90
    .gpword .L8DAC
    .gpword .L8F3C
    .gpword .L90AC
    .gpword .L9138
    .gpword .L8524
    .gpword .L8994
    .gpword .L89FC
    .gpword .L9108
    .gpword .L8C20
    .gpword .L8C4C
    .gpword .L89C8
    .gpword .L8140
    .gpword .L9364
    .gpword .L8F08
    .gpword .L7FA4
    .gpword .L8A28
    .gpword .L8244
    .gpword .L8338
    .gpword .L5C7C
    .gpword .L7AA8
    .gpword .L7AA8
    .gpword .L7AA8
    .gpword .L78B4
    .gpword .L7994
    .gpword .L7768
    .gpword .L7AA8
    .gpword .L7AA8
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L76A4
    .gpword .L7E34
    .gpword .L7668
    .gpword .L75A4
    .gpword .L5C34
    .gpword .L1C90
    .gpword .L7444
    .gpword .L750C
    .gpword .L7AA8
    .gpword .L741C
    .gpword .L73F4
    .gpword .L1C90
    .gpword .L842C
    .gpword .L9F0C
    .gpword .L72E8
    .gpword .LA43C
    .gpword .LA640
    .gpword .LA860
    .gpword .L7324
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L7100
    .gpword .L6FD0
    .gpword .L7008
    .gpword .L704C
    .gpword .L8C84
    .gpword .L6EFC
    .gpword .LA268
    .gpword .LA408
    .gpword .L6E1C
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L6D44
    .gpword .L7208
    .gpword .L726C
    .gpword .L9D0C
    .gpword .L8BE0
    .gpword .L8910
    .gpword .L8674
    .gpword .L8554
    .gpword .L8ACC
    .gpword .L87C4
    .gpword .L6724
    .gpword .L6810
    .gpword .L68B4
    .gpword .L68F4
    .gpword .L6790
    .gpword .L6B2C
    .gpword .L6B64
    .gpword .L6C04
    .gpword .L6CA4
    .gpword .L1C90
    .gpword .L1C90
    .gpword .L3F5C
    .gpword .L3F98
    .gpword .L4128
ro_3A0:
    .word 0x3D23D70A  # 0.04f
ro_3A4:
    .word 0x3DF5C28F  # 0.12f
ro_3A8:
    .word 0x3D23D70A  # 0.04f
ro_3AC:
    .word 0x3BCB295F  # 0.0062f
ro_3B0:
    .word 0x3C16BB99  # 0.0092f
ro_3B4:
    .word 0x3C23D70A  # 0.01f
ro_3B8:
    .word 0x3C75C28F  # 0.015f
ro_3BC:
    .word 0x3E4CCCCD  # 0.2f
ro_3C0:
    .word 0xBE4CCCCD  # -0.2f
ro_3C4:
    .word 0x3B89A027  # 0.0042f
ro_3C8:
    .word 0xBE4CCCCD  # -0.2f
ro_3CC:
    .word 0x3E4CCCCD  # 0.2f
ro_3D0:
    .word 0x3B89A027  # 0.0042f
ro_3D4:
    .word 0x3E4CCCCD  # 0.2f
ro_3D8:
    .word 0xBE4CCCCD  # -0.2f
ro_3DC:
    .word 0x3BA3D70A  # 0.005f
ro_3E0:
    .word 0xBE4CCCCD  # -0.2f
ro_3E4:
    .word 0x3E4CCCCD  # 0.2f
ro_3E8:
    .word 0x3BA3D70A  # 0.005f
ro_3EC:
    .word 0x3C23D70A  # 0.01f
ro_3F0:
    .word 0x3C23D70A  # 0.01f
ro_3F4:
    .word 0x3AC49BA6  # 0.0015f
ro_3F8:
    .word 0x3D75C28F  # 0.06f
ro_3FC:
    .word 0x3D75C28F  # 0.06f
ro_400:
    .word 0x3E23D70A  # 0.16f
ro_404:
    .word 0x3CA3D70A  # 0.02f
ro_408:
    .word 0x3D75C28F  # 0.06f
ro_40C:
    .word 0x3CA3D70A  # 0.02f
ro_410:
    .word 0x3B51B717  # 0.0032f
ro_414:
    .word 0x3E4CCCCD  # 0.2f
ro_418:
    .word 0x3E4CCCCD  # 0.2f
ro_41C:
    .word 0x3E4CCCCD  # 0.2f
ro_420:
    .word 0x38D1B717  # 0.0001f
ro_424:
    .word 0x3E4CCCCD  # 0.2f
ro_428:
    .word 0x3E4CCCCD  # 0.2f
ro_42C:
    .word 0x3E4CCCCD  # 0.2f
ro_430:
    .word 0x38D1B717  # 0.0001f
ro_434:
    .word 0x3E4CCCCD  # 0.2f
ro_438:
    .word 0x3E4CCCCD  # 0.2f
ro_43C:
    .word 0x3E4CCCCD  # 0.2f
ro_440:
    .word 0x38D1B717  # 0.0001f
ro_444:
    .word 0x3E4CCCCD  # 0.2f
ro_448:
    .word 0x3E4CCCCD  # 0.2f
ro_44C:
    .word 0x3E4CCCCD  # 0.2f
ro_450:
    .word 0x38D1B717  # 0.0001f
ro_454:
    .word 0x38D1B717  # 0.0001f
ro_458:
    .word 0x391D4952  # 0.00015f
ro_45C:
    .word 0x3A1D4952  # 0.0006f
ro_460:
    .word 0x38D1B717  # 0.0001f
ro_464:
    .word 0x391D4952  # 0.00015f
ro_468:
    .word 0x3A1D4952  # 0.0006f
ro_46C:
    .word 0x38D1B717  # 0.0001f
ro_470:
    .word 0x391D4952  # 0.00015f
ro_474:
    .word 0x3A1D4952  # 0.0006f
ro_478:
    .word 0x38D1B717  # 0.0001f
ro_47C:
    .word 0x391D4952  # 0.00015f
ro_480:
    .word 0x3A1D4952  # 0.0006f
ro_484:
    .word 0x3F266666  # 0.65f
ro_488:
    .word 0x3C23D70A  # 0.01f
ro_48C:
    .word 0x3BD4FDF4  # 0.0065f
ro_490:
    .word 0x3BB43958  # 0.0055f
ro_494:
    .word 0x399D4952  # 0.0003f
ro_498:
    .word 0x3AC49BA6  # 0.0015f
ro_49C:
    .word 0x3E99999A  # 0.3f
ro_4A0:
    .word 0x3AC49BA6  # 0.0015f
ro_4A4:
    .word 0x3CF5C28F  # 0.03f
ro_4A8:
    .word 0x3D1374BC  # 0.036f
ro_4AC:
    .word 0x3D2C0831  # 0.042f
ro_4B0:
    .word 0x3E4CCCCD  # 0.2f
ro_4B4:
    .word 0x3DCCCCCD  # 0.1f
ro_4B8:
    .word 0x3B03126F  # 0.002f
ro_4BC:
    .word 0x3B03126F  # 0.002f
ro_4C0:
    .word 0xBCD4FDF4  # -0.026f
ro_4C4:
    .word 0x37FBA882  # 3e-05f
ro_4C8:
    .word 0x3B03126F  # 0.002f
ro_4CC:
    .word 0x3C23D70A  # 0.01f
ro_4D0:
    .word 0xBBA3D70A  # -0.005f
ro_4D4:
    .word 0x399D4952  # 0.0003f
ro_4D8:
    .word 0x3C23D70A  # 0.01f
ro_4DC:
    .word 0x3C23D70A  # 0.01f
ro_4E0:
    .word 0xBCA3D70A  # -0.02f
ro_4E4:
    .word 0x36C9539C  # 6e-06f
ro_4E8:
    .word 0x3CA3D70A  # 0.02f
ro_4EC:
    .word 0x3CA3D70A  # 0.02f
ro_4F0:
    .word 0x3827C5AC  # 4e-05f
ro_4F4:
    .word 0x3C70068E  # 0.01465f
ro_4F8:
    .word 0x3C75C28F  # 0.015f
ro_4FC:
    .word 0x3DCCCCCD  # 0.1f
ro_500:
    .word 0x3DCCCCCD  # 0.1f
ro_504:
    .word 0x3DCCCCCD  # 0.1f
ro_508:
    .word 0x3BA3D70A  # 0.005f
ro_50C:
    .word 0x3CF5C28F  # 0.03f
ro_510:
    .word 0x3DCCCCCD  # 0.1f
ro_514:
    .word 0x3C75C28F  # 0.015f
ro_518:
    .word 0x3C23D70A  # 0.01f
ro_51C:
    .word 0x3C23D70A  # 0.01f
ro_520:
    .word 0xBE4CCCCD  # -0.2f
ro_524:
    .word 0x3A902DE0  # 0.0011f
ro_528:
    .word 0x3C23D70A  # 0.01f
ro_52C:
    .word 0x3C23D70A  # 0.01f
ro_530:
    .word 0xBE4CCCCD  # -0.2f
ro_534:
    .word 0x3A902DE0  # 0.0011f
ro_538:
    .word 0x3DCCCCCD  # 0.1f
ro_53C:
    .word 0x3DCCCCCD  # 0.1f
ro_540:
    .word 0x3996FEB5  # 0.000288f
ro_544:
    .word 0x3E99999A  # 0.3f
ro_548:
    .word 0x3E99999A  # 0.3f
ro_54C:
    .word 0x3E99999A  # 0.3f
ro_550:
    .word 0x3A66AFCD  # 0.00088f
ro_554:
    .word 0x3CF5C28F  # 0.03f
ro_558:
    .word 0x3CF5C28F  # 0.03f
ro_55C:
    .word 0x3CF5C28F  # 0.03f
ro_560:
    .word 0x3992CCF7  # 0.00028f
ro_564:
    .word 0x3DCCCCCD  # 0.1f
ro_568:
    .word 0x3DCCCCCD  # 0.1f
ro_56C:
    .word 0x3DCCCCCD  # 0.1f
ro_570:
    .word 0x3B449BA6  # 0.003f
ro_574:
    .word 0x3B449BA6  # 0.003f
ro_578:
    .word 0x3A66AFCD  # 0.00088f
ro_57C:
    .word 0x3B378034  # 0.0028f
ro_580:
    .word 0x3DCCCCCD  # 0.1f
ro_584:
    .word 0x3DCCCCCD  # 0.1f
ro_588:
    .word 0x3BA3D70A  # 0.005f
ro_58C:
    .word 0x3851B717  # 5e-05f
ro_590:
    .word 0x3C7F0457  # 0.015565f
ro_594:
    .word 0x3BB65A9B  # 0.005565f
ro_598:
    .word 0x3CF5C28F  # 0.03f
ro_59C:
    .word 0x3CA3D70A  # 0.02f
ro_5A0:
    .word 0x3CF5C28F  # 0.03f
ro_5A4:
    .word 0x3AC49BA6  # 0.0015f
ro_5A8:
    .word 0x3B03126F  # 0.002f
ro_5AC:
    .word 0x3DCCCCCD  # 0.1f
ro_5B0:
    .word 0x3DCCCCCD  # 0.1f
ro_5B4:
    .word 0x3BA3D70A  # 0.005f
ro_5B8:
    .word 0x3851B717  # 5e-05f
ro_5BC:
    .word 0x3B03126F  # 0.002f
ro_5C0:
    .word 0x3CF5C28F  # 0.03f
ro_5C4:
    .word 0x3DCCCCCD  # 0.1f
ro_5C8:
    .word 0x3DCCCCCD  # 0.1f
ro_5CC:
    .word 0x3DCCCCCD  # 0.1f
ro_5D0:
    .word 0x3A83126F  # 0.001f
ro_5D4:
    .word 0x3BA3D70A  # 0.005f
ro_5D8:
    .word 0x3B23D70A  # 0.0025f
ro_5DC:
    .word 0x3B23D70A  # 0.0025f
ro_5E0:
    .word 0x3A83126F  # 0.001f
ro_5E4:
    .word 0x3A83126F  # 0.001f
ro_5E8:
    .word 0x3B449BA6  # 0.003f
ro_5EC:
    .word 0x3A83126F  # 0.001f
ro_5F0:
    .word 0x3B449BA6  # 0.003f
ro_5F4:
    .word 0x3A83126F  # 0.001f
ro_5F8:
    .word 0x3B83126F  # 0.004f
ro_5FC:
    .word 0x3C1374BC  # 0.009f
ro_600:
    .word 0x3C449BA6  # 0.012f
ro_604:
    .word 0x3CDD2F1B  # 0.027f
ro_608:
    .word 0x3D1374BC  # 0.036f
ro_60C:
    .word 0x39D1B717  # 0.0004f
ro_610:
    .word 0x3A0AEFB3  # 0.00053f
ro_614:
    .word 0x399D4952  # 0.0003f
ro_618:
    .word 0x399D4952  # 0.0003f
ro_61C:
    .word 0x39D1B717  # 0.0004f
ro_620:
    .word 0x39A50BBE  # 0.0003148f
ro_624:
    .word 0x3B102DE0  # 0.0022f
ro_628:
    .word 0x3B449BA6  # 0.003f
ro_62C:
    .word 0x3CF5C28F  # 0.03f
ro_630:
    .word 0x3DCCCCCD  # 0.1f
ro_634:
    .word 0x3DCCCCCD  # 0.1f
ro_638:
    .word 0x3A83126F  # 0.001f
ro_63C:
    .word 0x3A83126F  # 0.001f
ro_640:
    .word 0x3A83126F  # 0.001f
ro_644:
    .word 0x3888509C  # 6.5e-05f
ro_648:
    .word 0x3AB0F27C  # 0.00135f
ro_64C:
    .word 0x3C23D70A  # 0.01f
ro_650:
    .word 0x3C23D70A  # 0.01f
ro_654:
    .word 0x3DCCCCCD  # 0.1f
ro_658:
    .word 0x3BA3D70A  # 0.005f
ro_65C:
    .word 0x3BA3D70A  # 0.005f
ro_660:
    .word 0x3BA3D70A  # 0.005f
ro_664:
    .word 0x3851B717  # 5e-05f
ro_668:
    .word 0x3B03126F  # 0.002f
ro_66C:
    .word 0x3B449BA6  # 0.003f
ro_670:
    .word 0x3B03126F  # 0.002f
ro_674:
    .word 0x38D1B717  # 0.0001f
ro_678:
    .word 0x3B449BA6  # 0.003f
ro_67C:
    .word 0x3B83126F  # 0.004f
ro_680:
    .word 0x38D1B717  # 0.0001f
ro_684:
    .word 0x3BC49BA6  # 0.006f
ro_688:
    .word 0x3E99999A  # 0.3f
ro_68C:
    .word 0x3E19999A  # 0.15f
ro_690:
    .word 0x3E3851EC  # 0.18f
ro_694:
    .word 0x3E3851EC  # 0.18f
ro_698:
    .word 0x3E3851EC  # 0.18f
ro_69C:
    .word 0x3CCCCCCD  # 0.025f
ro_6A0:
    .word 0x39B78034  # 0.00035f
ro_6A4:
    .word 0x3E3851EC  # 0.18f
ro_6A8:
    .word 0x3E3851EC  # 0.18f
ro_6AC:
    .word 0x3E3851EC  # 0.18f
ro_6B0:
    .word 0x3D0F5C29  # 0.035f
ro_6B4:
    .word 0x3D0F5C29  # 0.035f
ro_6B8:
    .word 0x3D0F5C29  # 0.035f
ro_6BC:
    .word 0x3B03126F  # 0.002f
ro_6C0:
    .word 0xBF2B851F  # -0.67f
ro_6C4:
    .word 0x3E4CCCCD  # 0.2f
ro_6C8:
    .word 0x3D03126F  # 0.032f
    .word 0x00000000
ro_6D0:
    .word 0x3F9EB851, 0xEB851EB8  # 0.03
ro_6D8:
    .word 0x3F9EB851, 0xEB851EB8  # 0.03
ro_6E0:
    .word 0x3AD1B717  # 0.0016f
ro_6E4:
    .word 0x3B03126F  # 0.002f
ro_6E8:
    .word 0x3D75C28F  # 0.06f
ro_6EC:
    .word 0x3D75C28F  # 0.06f
ro_6F0:
    .word 0x3BC49BA6  # 0.006f
ro_6F4:
    .word 0x3908509C  # 0.00013f
ro_6F8:
    .word 0x3CA3D70A  # 0.02f
ro_6FC:
    .word 0x3CF5C28F  # 0.03f
ro_700:
    .word 0x3B03126F  # 0.002f
ro_704:
    .word 0x3908509C  # 0.00013f
ro_708:
    .word 0x3B83126F  # 0.004f
ro_70C:
    .word 0x3B23D70A  # 0.0025f
ro_710:
    .word 0x3B23D70A  # 0.0025f
ro_714:
    .word 0x3B23D70A  # 0.0025f
ro_718:
    .word 0x3D4CCCCD  # 0.05f
ro_71C:
    .word 0x3983126F  # 0.00025f
ro_720:
    .word 0x3E19999A  # 0.15f
ro_724:
    .word 0x3CA3D70A  # 0.02f
ro_728:
    .word 0x3C83126F  # 0.016f
ro_72C:
    .word 0x3C83126F  # 0.016f
ro_730:
    .word 0x3D03126F  # 0.032f
ro_734:
    .word 0x3D03126F  # 0.032f
ro_738:
    .word 0x3D03126F  # 0.032f
ro_73C:
    .word 0x3AF66A55  # 0.00188f
ro_740:
    .word 0x3BB65A9B  # 0.005565f
ro_744:
    .word 0x39C1FC8F  # 0.00037f
ro_748:
    .word 0x3A7E4799  # 0.00097f
ro_74C:
    .word 0x3C23D70A  # 0.01f
ro_750:
    .word 0x38D1B717  # 0.0001f
ro_754:
    .word 0x3A83126F  # 0.001f
ro_758:
    .word 0x3B83126F  # 0.004f
ro_75C:
    .word 0x3D23D70A  # 0.04f
ro_760:
    .word 0x3F19999A  # 0.6f
ro_764:
    .word 0x3F19999A  # 0.6f
ro_768:
    .word 0x3C03126F  # 0.008f
ro_76C:
    .word 0x3C449BA6  # 0.012f
ro_770:
    .word 0x3C75C28F  # 0.015f
ro_774:
    .word 0x3B03126F  # 0.002f
ro_778:
    .word 0x3ECCCCCD  # 0.4f
ro_77C:
    .word 0x3ECCCCCD  # 0.4f
ro_780:
    .word 0x3ECCCCCD  # 0.4f
ro_784:
    .word 0x3B83126F  # 0.004f
ro_788:
    .word 0x3FCCCCCD  # 1.6f
ro_78C:
    .word 0x3ECCCCCD  # 0.4f
ro_790:
    .word 0x3FCCCCCD  # 1.6f
ro_794:
    .word 0x3B449BA6  # 0.003f
ro_798:
    .word 0x3D75C28F  # 0.06f
ro_79C:
    .word 0x3D23D70A  # 0.04f
ro_7A0:
    .word 0x3D23D70A  # 0.04f
ro_7A4:
    .word 0x3C23D70A  # 0.01f
ro_7A8:
    .word 0xBE851EB8  # -0.26f
ro_7AC:
    .word 0x3C23D70A  # 0.01f
ro_7B0:
    .word 0x3E4CCCCD  # 0.2f
ro_7B4:
    .word 0x3B6BEDFA  # 0.0036f
ro_7B8:
    .word 0x3C23D70A  # 0.01f
ro_7BC:
    .word 0x3C23D70A  # 0.01f
ro_7C0:
    .word 0x3B23D70A  # 0.0025f
ro_7C4:
    .word 0x3E0F5C29  # 0.14f
ro_7C8:
    .word 0x3E0F5C29  # 0.14f
ro_7CC:
    .word 0x3B9374BC  # 0.0045f
ro_7D0:
    .word 0x37A7C5AC  # 2e-05f
ro_7D4:
    .word 0x3E0F5C29  # 0.14f
ro_7D8:
    .word 0x3E0F5C29  # 0.14f
ro_7DC:
    .word 0x3B9374BC  # 0.0045f
ro_7E0:
    .word 0x37A7C5AC  # 2e-05f
ro_7E4:
    .word 0x3D23D70A  # 0.04f
ro_7E8:
    .word 0x3D23D70A  # 0.04f
ro_7EC:
    .word 0x3B9374BC  # 0.0045f
ro_7F0:
    .word 0x37A7C5AC  # 2e-05f
ro_7F4:
    .word 0x3E0F5C29  # 0.14f
ro_7F8:
    .word 0x3E0F5C29  # 0.14f
ro_7FC:
    .word 0x3AC49BA6  # 0.0015f
ro_800:
    .word 0x37A7C5AC  # 2e-05f
ro_804:
    .word 0x3DCCCCCD  # 0.1f
ro_808:
    .word 0x3DCCCCCD  # 0.1f
ro_80C:
    .word 0x3D8F5C29  # 0.07f
ro_810:
    .word 0x3851B717  # 5e-05f
ro_814:
    .word 0x3B23D70A  # 0.0025f
ro_818:
    .word 0x3B9374BC  # 0.0045f
ro_81C:
    .word 0x3B23D70A  # 0.0025f
ro_820:
    .word 0x3851B717  # 5e-05f
ro_824:
    .word 0x3B23D70A  # 0.0025f
ro_828:
    .word 0x3B23D70A  # 0.0025f
ro_82C:
    .word 0x3B23D70A  # 0.0025f
ro_830:
    .word 0x3851B717  # 5e-05f
ro_834:
    .word 0x3C4CCCCD  # 0.0125f
ro_838:
    .word 0x3D4CCCCD  # 0.05f
ro_83C:
    .word 0x3D4CCCCD  # 0.05f
ro_840:
    .word 0x3F0CCCCD  # 0.55f
ro_844:
    .word 0x3C23D70A  # 0.01f
ro_848:
    .word 0x3BC49BA6  # 0.006f
ro_84C:
    .word 0x3ECCCCCD  # 0.4f
ro_850:
    .word 0x3D0F5C29  # 0.035f
ro_854:
    .word 0x3C03126F  # 0.008f
ro_858:
    .word 0x3DF5C28F  # 0.12f
ro_85C:
    .word 0x3ECCCCCD  # 0.4f
ro_860:
    .word 0x3ECCCCCD  # 0.4f
ro_864:
    .word 0x3ECCCCCD  # 0.4f
ro_868:
    .word 0x3A83126F  # 0.001f
ro_86C:
    .word 0x3DA3D70A  # 0.08f
ro_870:
    .word 0x3DCCCCCD  # 0.1f
ro_874:
    .word 0x3DCCCCCD  # 0.1f
ro_878:
    .word 0x3DCCCCCD  # 0.1f
ro_87C:
    .word 0x399D4952  # 0.0003f
ro_880:
    .word 0x3C03126F  # 0.008f
ro_884:
    .word 0x3CCCCCCD  # 0.025f
ro_888:
    .word 0x3D4CCCCD  # 0.05f
ro_88C:
    .word 0x3A03126F  # 0.0005f
ro_890:
    .word 0x3C23D70A  # 0.01f
ro_894:
    .word 0x3DCCCCCD  # 0.1f
ro_898:
    .word 0x3D072B02  # 0.033f
ro_89C:
    .word 0x3C23D70A  # 0.01f
ro_8A0:
    .word 0x3C23D70A  # 0.01f
ro_8A4:
    .word 0x3B23D70A  # 0.0025f
ro_8A8:
    .word 0x3C449BA6  # 0.012f
ro_8AC:
    .word 0x3B449BA6  # 0.003f
ro_8B0:
    .word 0x3B03126F  # 0.002f
ro_8B4:
    .word 0x3D4CCCCD  # 0.05f
ro_8B8:
    .word 0x3BA3D70A  # 0.005f
ro_8BC:
    .word 0x3CA3D70A  # 0.02f
ro_8C0:
    .word 0x3CA3D70A  # 0.02f
ro_8C4:
    .word 0x3CA3D70A  # 0.02f
ro_8C8:
    .word 0x3C23D70A  # 0.01f
ro_8CC:
    .word 0x3CCCCCCD  # 0.025f
ro_8D0:
    .word 0x3CCCCCCD  # 0.025f
ro_8D4:
    .word 0x3BA3D70A  # 0.005f
ro_8D8:
    .word 0x3CCCCCCD  # 0.025f
ro_8DC:
    .word 0x3D4CCCCD  # 0.05f
ro_8E0:
    .word 0x3CCCCCCD  # 0.025f
ro_8E4:
    .word 0x3BA3D70A  # 0.005f
ro_8E8:
    .word 0x3C23D70A  # 0.01f
ro_8EC:
    .word 0x3C23D70A  # 0.01f
ro_8F0:
    .word 0x3C23D70A  # 0.01f
ro_8F4:
    .word 0x3A83126F  # 0.001f
ro_8F8:
    .word 0x3CA3D70A  # 0.02f
ro_8FC:
    .word 0x3CA3D70A  # 0.02f
ro_900:
    .word 0x3CA3D70A  # 0.02f
ro_904:
    .word 0x3A03126F  # 0.0005f
ro_908:
    .word 0x3CA3D70A  # 0.02f
ro_90C:
    .word 0x3A03126F  # 0.0005f
ro_910:
    .word 0x3C03126F  # 0.008f
ro_914:
    .word 0x3F19999A  # 0.6f
ro_918:
    .word 0x3F19999A  # 0.6f
ro_91C:
    .word 0x3C03126F  # 0.008f
ro_920:
    .word 0x3A83126F  # 0.001f
ro_924:
    .word 0x3C9BA5E3  # 0.019f
ro_928:
    .word 0x3C9BA5E3  # 0.019f
ro_92C:
    .word 0x3D75C28F  # 0.06f
ro_930:
    .word 0x3D75C28F  # 0.06f
ro_934:
    .word 0x3DA3D70A  # 0.08f
ro_938:
    .word 0x3A902DE0  # 0.0011f
ro_93C:
    .word 0x3D75C28F  # 0.06f
ro_940:
    .word 0x3B23D70A  # 0.0025f
ro_944:
    .word 0x3DCCCCCD  # 0.1f
ro_948:
    .word 0x3B102DE0  # 0.0022f
ro_94C:
    .word 0x3DA3D70A  # 0.08f
ro_950:
    .word 0x3DA3D70A  # 0.08f
ro_954:
    .word 0x3C102DE0  # 0.0088f
ro_958:
    .word 0x3B449BA6  # 0.003f
ro_95C:
    .word 0x3CA3D70A  # 0.02f
ro_960:
    .word 0x3B83126F  # 0.004f
ro_964:
    .word 0x3D23D70A  # 0.04f
ro_968:
    .word 0x3BA3D70A  # 0.005f
ro_96C:
    .word 0x3CCCCCCD  # 0.025f
ro_970:
    .word 0x3CCCCCCD  # 0.025f
ro_974:
    .word 0x3BA3D70A  # 0.005f
ro_978:
    .word 0x3D23D70A  # 0.04f
ro_97C:
    .word 0x3D75C28F  # 0.06f
ro_980:
    .word 0x3D75C28F  # 0.06f
ro_984:
    .word 0x3D75C28F  # 0.06f
ro_988:
    .word 0x3A83126F  # 0.001f
ro_98C:
    .word 0x3B03126F  # 0.002f
ro_990:
    .word 0x3E4CCCCD  # 0.2f
ro_994:
    .word 0x3DCCCCCD  # 0.1f
ro_998:
    .word 0x3E4CCCCD  # 0.2f
ro_99C:
    .word 0x3C449BA6  # 0.012f
ro_9A0:
    .word 0x3B449BA6  # 0.003f
ro_9A4:
    .word 0x3B449BA6  # 0.003f
ro_9A8:
    .word 0x3B449BA6  # 0.003f
ro_9AC:
    .word 0x38D1B717  # 0.0001f
ro_9B0:
    .word 0x3CA3D70A  # 0.02f
ro_9B4:
    .word 0x3CA3D70A  # 0.02f
ro_9B8:
    .word 0x3CA3D70A  # 0.02f
ro_9BC:
    .word 0x38D1B717  # 0.0001f
ro_9C0:
    .word 0x3CCCCCCD  # 0.025f
ro_9C4:
    .word 0x3B656042  # 0.0035f
ro_9C8:
    .word 0x3BF5C28F  # 0.0075f
ro_9CC:
    .word 0x3B656042  # 0.0035f
ro_9D0:
    .word 0x360637BD  # 2e-06f
ro_9D4:
    .word 0x3C75C28F  # 0.015f
ro_9D8:
    .word 0x3B03126F  # 0.002f
ro_9DC:
    .word 0x3DCCCCCD  # 0.1f
ro_9E0:
    .word 0x3DCCCCCD  # 0.1f
ro_9E4:
    .word 0x3DCCCCCD  # 0.1f
ro_9E8:
    .word 0x3E4CCCCD  # 0.2f
ro_9EC:
    .word 0x3C75C28F  # 0.015f
ro_9F0:
    .word 0x3DCCCCCD  # 0.1f
ro_9F4:
    .word 0x3DCCCCCD  # 0.1f
ro_9F8:
    .word 0x3DCCCCCD  # 0.1f
ro_9FC:
    .word 0x3D4CCCCD  # 0.05f
ro_A00:
    .word 0x3A83126F  # 0.001f
ro_A04:
    .word 0x3A83126F  # 0.001f
ro_A08:
    .word 0x3D4CCCCD  # 0.05f
ro_A0C:
    .word 0x3D8F5C29  # 0.07f
ro_A10:
    .word 0xBDCCCCCD  # -0.1f
ro_A14:
    .word 0x3CF5C28F  # 0.03f
ro_A18:
    .word 0x3DCCCCCD  # 0.1f
ro_A1C:
    .word 0xBE19999A  # -0.15f
ro_A20:
    .word 0x3C23D70A  # 0.01f
ro_A24:
    .word 0x3C75C28F  # 0.015f
ro_A28:
    .word 0x3951B717  # 0.0002f
ro_A2C:
    .word 0x38D1B717  # 0.0001f
ro_A30:
    .word 0x3B83126F  # 0.004f
ro_A34:
    .word 0x3B03126F  # 0.002f
ro_A38:
    .word 0x3B83126F  # 0.004f
ro_A3C:
    .word 0x391D4952  # 0.00015f

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
data_C:
    .word 0x00000000
data_10:
    .word 0x00000000
data_14:
    .word 0x00000000
data_18:
    .word 0x00000000
data_1C:
    .word 0x00000000
data_20:
    .word 0x00000000
data_24:
    .word 0x00000000
data_28:
    .word 0x00000000
data_2C:
    .word 0x00000000
data_30:
    .word 0x00000000
data_34:
    .word 0x00000000
data_38:
    .word 0x00000000
data_3C:
    .word 0x00000000
data_40:
    .word 0x00000000
data_44:
    .word 0x00000000
data_48:
    .word 0x00000000
data_4C:
    .word 0x00000000
    .word 0x000000DF
    .word 0x000001FC
    .word 0x00000200
    .word 0x000001FB
    .word 0x42B40000  # 90f
    .word 0x42960000  # 75f
    .word 0xC2B40000  # -90f
    .word 0x42960000  # 75f
    .word 0x42C80000  # 100f
    .word 0xC2AA0000  # -85f
    .word 0xC2C80000  # -100f
    .word 0xC2AA0000  # -85f
    .word 0x00000000
    .word 0x43200000  # 160f
    .word 0x00000000
    .word 0xC2E60000  # -115f
data_90:
    .word 0x3DCCCCCD  # 0.1f
data_94:
    .word 0x3E99999A  # 0.3f
data_98:
    .word 0x3DCCCCCD  # 0.1f
data_9C:
    .word 0x3E99999A  # 0.3f
data_A0:
    .word 0x00000000
data_A4:
    .word 0x00000000
data_A8:
    .word 0x00000000
data_AC:
    .word 0x00000000

dll_bss
bss_0: .space 0x2
bss_2: .space 0x2
bss_4: .space 0x2
bss_6: .space 0x2
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x28
