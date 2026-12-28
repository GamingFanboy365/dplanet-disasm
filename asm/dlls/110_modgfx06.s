# DLL 110 (id 0x1006): modgfx06 (effect script for modgfx (DLL 14))
# text 0x5E0, rodata 0x10, data 0x2F0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx06_ctor
dll_dtor   modgfx06_dtor
dll_export modgfx06_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx06_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx06_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx06_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# turning yellow-brown ring of cloud texture around the object, with particles 1504 (220 ticks)
# export 0
glabel modgfx06_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ sw     $s0, 0x34($sp)
/* 002C */ lw     $s0, GOT_gDLL_modgfx($gp)
/* 0030 */ sw     $ra, 0x3C($sp)
/* 0034 */ sw     $gp, 0x38($sp)
/* 0038 */ sdc1   $f22, 0x28($sp)
/* 003C */ sdc1   $f20, 0x20($sp)
/* 0040 */ sw     $a1, 0x44($sp)
/* 0044 */ sw     $a2, 0x48($sp)
/* 0048 */ sw     $a3, 0x4C($sp)
/* 004C */ lw     $t7, 0x0($s0)
/* 0050 */ addiu  $t6, $zero, 0x9
/* 0054 */ sw     $t6, 0x10($sp)
/* 0058 */ lw     $t8, 0x0($t7)
/* 005C */ lbu    $a1, 0x47($sp)
/* 0060 */ addiu  $a2, $zero, 0x12
/* 0064 */ lw     $t9, 0x34($t8)  # gDLL_modgfx[12]
/* 0068 */ addiu  $a3, $zero, 0x3
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $t0, 0x4C($sp)
/* 0078 */ lui    $at, 0x400
/* 007C */ lw     $t2, 0x0($s0)
/* 0080 */ ori    $at, $at, 0x4484
/* 0084 */ or     $t1, $t0, $at
/* 0088 */ sw     $t1, 0x4C($sp)
/* 008C */ lw     $t3, 0x0($t2)
/* 0090 */ lw     $gp, 0x38($sp)
/* 0094 */ lw     $t9, 0x4C($t3)  # gDLL_modgfx[18]
/* 0098 */ lw     $a0, GOT_data($gp)
/* 009C */ jalr   $t9
/* 00A0 */ addiu  $a0, $a0, %lo(data_2CC)
/* 00A4 */ lw     $t4, 0x0($s0)
/* 00A8 */ lw     $gp, 0x38($sp)
/* 00AC */ lw     $a0, 0x4C($sp)
/* 00B0 */ lw     $t5, 0x0($t4)
/* 00B4 */ lw     $t9, 0x54($t5)  # gDLL_modgfx[20]
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $t6, 0x0($s0)
/* 00C4 */ lw     $gp, 0x38($sp)
/* 00C8 */ lw     $t7, 0x0($t6)
/* 00CC */ lw     $t9, 0x38($t7)  # gDLL_modgfx[13]
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x38($sp)
/* 00DC */ lw     $t1, 0x0($s0)
/* 00E0 */ addiu  $t8, $zero, 0x9
/* 00E4 */ lw     $at, GOT_ro($gp)
/* 00E8 */ lw     $t0, GOT_data($gp)
/* 00EC */ sw     $t8, 0x10($sp)
/* 00F0 */ lwc1   $f0, %lo(ro_0)($at)
/* 00F4 */ addiu  $t0, $t0, %lo(data_1C8)
/* 00F8 */ lw     $at, GOT_ro($gp)
/* 00FC */ sw     $t0, 0x14($sp)
/* 0100 */ lw     $t2, 0x0($t1)
/* 0104 */ lwc1   $f20, %lo(ro_4)($at)
/* 0108 */ mfc1   $a1, $f0
/* 010C */ lw     $t9, 0x3C($t2)  # gDLL_modgfx[14]
/* 0110 */ mfc1   $a3, $f0
/* 0114 */ mfc1   $a2, $f20
/* 0118 */ jalr   $t9
/* 011C */ addiu  $a0, $zero, 0x2
/* 0120 */ lw     $gp, 0x38($sp)
/* 0124 */ lw     $t5, 0x0($s0)
/* 0128 */ addiu  $t3, $zero, 0x9
/* 012C */ lw     $t4, GOT_data($gp)
/* 0130 */ sw     $t3, 0x10($sp)
/* 0134 */ lui    $a1, 0x3C75
/* 0138 */ addiu  $t4, $t4, %lo(data_1DC)
/* 013C */ sw     $t4, 0x14($sp)
/* 0140 */ lw     $t6, 0x0($t5)
/* 0144 */ mfc1   $a2, $f20
/* 0148 */ lui    $a3, 0x3C65
/* 014C */ lw     $t9, 0x3C($t6)  # gDLL_modgfx[14]
/* 0150 */ ori    $a3, $a3, 0x6042
/* 0154 */ ori    $a1, $a1, 0xC28F
/* 0158 */ jalr   $t9
/* 015C */ addiu  $a0, $zero, 0x2
/* 0160 */ lw     $gp, 0x38($sp)
/* 0164 */ lw     $t0, 0x0($s0)
/* 0168 */ addiu  $t7, $zero, 0x9
/* 016C */ lw     $t8, GOT_data($gp)
/* 0170 */ lw     $at, GOT_ro($gp)
/* 0174 */ sw     $t7, 0x10($sp)
/* 0178 */ addiu  $t8, $t8, %lo(data_1F0)
/* 017C */ sw     $t8, 0x14($sp)
/* 0180 */ lw     $t1, 0x0($t0)
/* 0184 */ lwc1   $f22, %lo(ro_8)($at)
/* 0188 */ mfc1   $a2, $f20
/* 018C */ lw     $t9, 0x3C($t1)  # gDLL_modgfx[14]
/* 0190 */ mfc1   $a1, $f22
/* 0194 */ mfc1   $a3, $f22
/* 0198 */ jalr   $t9
/* 019C */ addiu  $a0, $zero, 0x2
/* 01A0 */ lw     $gp, 0x38($sp)
/* 01A4 */ lw     $t4, 0x0($s0)
/* 01A8 */ addiu  $t2, $zero, 0x9
/* 01AC */ lw     $t3, GOT_data($gp)
/* 01B0 */ sw     $t2, 0x10($sp)
/* 01B4 */ mfc1   $a1, $f22
/* 01B8 */ addiu  $t3, $t3, %lo(data_204)
/* 01BC */ sw     $t3, 0x14($sp)
/* 01C0 */ lw     $t5, 0x0($t4)
/* 01C4 */ mfc1   $a2, $f20
/* 01C8 */ mfc1   $a3, $f22
/* 01CC */ lw     $t9, 0x3C($t5)  # gDLL_modgfx[14]
/* 01D0 */ addiu  $a0, $zero, 0x2
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x38($sp)
/* 01E0 */ lw     $t8, 0x0($s0)
/* 01E4 */ addiu  $t6, $zero, 0x24
/* 01E8 */ lw     $t7, GOT_data($gp)
/* 01EC */ sw     $t6, 0x10($sp)
/* 01F0 */ mtc1   $zero, $f20
/* 01F4 */ addiu  $t7, $t7, %lo(data_260)
/* 01F8 */ sw     $t7, 0x14($sp)
/* 01FC */ lw     $t0, 0x0($t8)
/* 0200 */ mfc1   $a1, $f20
/* 0204 */ mfc1   $a2, $f20
/* 0208 */ lw     $t9, 0x3C($t0)  # gDLL_modgfx[14]
/* 020C */ mfc1   $a3, $f20
/* 0210 */ addiu  $a0, $zero, 0x4
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x38($sp)
/* 0220 */ lw     $t3, 0x0($s0)
/* 0224 */ addiu  $t1, $zero, 0x24
/* 0228 */ lw     $t2, GOT_data($gp)
/* 022C */ sw     $t1, 0x10($sp)
/* 0230 */ addiu  $a0, $zero, 0x8
/* 0234 */ addiu  $t2, $t2, %lo(data_260)
/* 0238 */ sw     $t2, 0x14($sp)
/* 023C */ lw     $t4, 0x0($t3)
/* 0240 */ lui    $a1, 0x432F
/* 0244 */ lui    $a2, 0x4325
/* 0248 */ lw     $t9, 0x3C($t4)  # gDLL_modgfx[14]
/* 024C */ lui    $a3, 0x4220
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $t5, 0x0($s0)
/* 025C */ lw     $gp, 0x38($sp)
/* 0260 */ lw     $t6, 0x0($t5)
/* 0264 */ lw     $t9, 0x40($t6)  # gDLL_modgfx[15]
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $t7, 0x0($s0)
/* 0274 */ sw     $zero, 0x10($sp)
/* 0278 */ sw     $zero, 0x14($sp)
/* 027C */ lw     $t8, 0x0($t7)
/* 0280 */ lui    $at, 0x4214
/* 0284 */ mtc1   $at, $f0
/* 0288 */ lw     $t9, 0x3C($t8)  # gDLL_modgfx[14]
/* 028C */ lw     $gp, 0x38($sp)
/* 0290 */ mfc1   $a1, $f0
/* 0294 */ mfc1   $a3, $f0
/* 0298 */ addiu  $a0, $zero, 0x2
/* 029C */ jalr   $t9
/* 02A0 */ lui    $a2, 0x4130
/* 02A4 */ lw     $t0, 0x0($s0)
/* 02A8 */ sw     $zero, 0x10($sp)
/* 02AC */ sw     $zero, 0x14($sp)
/* 02B0 */ lw     $t1, 0x0($t0)
/* 02B4 */ mtc1   $zero, $f22
/* 02B8 */ mfc1   $a3, $f20
/* 02BC */ lw     $t9, 0x3C($t1)  # gDLL_modgfx[14]
/* 02C0 */ mfc1   $a1, $f22
/* 02C4 */ lw     $gp, 0x38($sp)
/* 02C8 */ addiu  $a0, $zero, 0x4000
/* 02CC */ jalr   $t9
/* 02D0 */ lui    $a2, 0xC080
/* 02D4 */ lw     $t3, 0x0($s0)
/* 02D8 */ addiu  $t2, $zero, 0x5E0
/* 02DC */ sw     $t2, 0x10($sp)
/* 02E0 */ sw     $zero, 0x14($sp)
/* 02E4 */ lw     $t4, 0x0($t3)
/* 02E8 */ lui    $at, 0x3F80
/* 02EC */ mtc1   $at, $f0
/* 02F0 */ lw     $t9, 0x3C($t4)  # gDLL_modgfx[14]
/* 02F4 */ lw     $gp, 0x38($sp)
/* 02F8 */ mfc1   $a1, $f0
/* 02FC */ mfc1   $a2, $f0
/* 0300 */ lui    $a0, 0x180
/* 0304 */ jalr   $t9
/* 0308 */ lui    $a3, 0x4040
/* 030C */ lw     $t5, 0x0($s0)
/* 0310 */ lw     $gp, 0x38($sp)
/* 0314 */ lw     $t6, 0x0($t5)
/* 0318 */ lw     $t9, 0x40($t6)  # gDLL_modgfx[15]
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x38($sp)
/* 0328 */ lw     $t0, 0x0($s0)
/* 032C */ addiu  $t7, $zero, 0x12
/* 0330 */ lw     $t8, GOT_data($gp)
/* 0334 */ sw     $t7, 0x10($sp)
/* 0338 */ mfc1   $a2, $f20
/* 033C */ addiu  $t8, $t8, %lo(data_2A8)
/* 0340 */ sw     $t8, 0x14($sp)
/* 0344 */ lw     $t1, 0x0($t0)
/* 0348 */ mfc1   $a3, $f20
/* 034C */ addiu  $a0, $zero, 0x4
/* 0350 */ lw     $t9, 0x3C($t1)  # gDLL_modgfx[14]
/* 0354 */ lui    $a1, 0x437E
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x38($sp)
/* 0364 */ lw     $t4, 0x0($s0)
/* 0368 */ addiu  $t2, $zero, 0x24
/* 036C */ lw     $t3, GOT_data($gp)
/* 0370 */ sw     $t2, 0x10($sp)
/* 0374 */ mfc1   $a1, $f22
/* 0378 */ addiu  $t3, $t3, %lo(data_260)
/* 037C */ sw     $t3, 0x14($sp)
/* 0380 */ lw     $t5, 0x0($t4)
/* 0384 */ mfc1   $a3, $f20
/* 0388 */ addiu  $a0, $zero, 0x4000
/* 038C */ lw     $t9, 0x3C($t5)  # gDLL_modgfx[14]
/* 0390 */ lui    $a2, 0xC080
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $t6, 0x0($s0)
/* 03A0 */ sw     $zero, 0x10($sp)
/* 03A4 */ sw     $zero, 0x14($sp)
/* 03A8 */ lw     $t7, 0x0($t6)
/* 03AC */ mfc1   $a1, $f22
/* 03B0 */ mfc1   $a2, $f22
/* 03B4 */ lw     $t9, 0x3C($t7)  # gDLL_modgfx[14]
/* 03B8 */ lw     $gp, 0x38($sp)
/* 03BC */ addiu  $a0, $zero, 0x100
/* 03C0 */ jalr   $t9
/* 03C4 */ lui    $a3, 0x44E1
/* 03C8 */ lw     $t0, 0x0($s0)
/* 03CC */ addiu  $t8, $zero, 0x5E0
/* 03D0 */ sw     $t8, 0x10($sp)
/* 03D4 */ sw     $zero, 0x14($sp)
/* 03D8 */ lw     $t1, 0x0($t0)
/* 03DC */ lui    $at, 0x3F80
/* 03E0 */ mtc1   $at, $f0
/* 03E4 */ lw     $t9, 0x3C($t1)  # gDLL_modgfx[14]
/* 03E8 */ lw     $gp, 0x38($sp)
/* 03EC */ mfc1   $a1, $f0
/* 03F0 */ mfc1   $a2, $f0
/* 03F4 */ lui    $a0, 0x180
/* 03F8 */ jalr   $t9
/* 03FC */ lui    $a3, 0x4040
/* 0400 */ lw     $t2, 0x0($s0)
/* 0404 */ lw     $gp, 0x38($sp)
/* 0408 */ lw     $t3, 0x0($t2)
/* 040C */ lw     $t9, 0x40($t3)  # gDLL_modgfx[15]
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ lw     $gp, 0x38($sp)
/* 041C */ lw     $t6, 0x0($s0)
/* 0420 */ addiu  $t4, $zero, 0x24
/* 0424 */ lw     $t5, GOT_data($gp)
/* 0428 */ sw     $t4, 0x10($sp)
/* 042C */ mfc1   $a1, $f22
/* 0430 */ addiu  $t5, $t5, %lo(data_260)
/* 0434 */ sw     $t5, 0x14($sp)
/* 0438 */ lw     $t7, 0x0($t6)
/* 043C */ mfc1   $a3, $f20
/* 0440 */ addiu  $a0, $zero, 0x4000
/* 0444 */ lw     $t9, 0x3C($t7)  # gDLL_modgfx[14]
/* 0448 */ lui    $a2, 0xC080
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $t8, 0x0($s0)
/* 0458 */ sw     $zero, 0x10($sp)
/* 045C */ sw     $zero, 0x14($sp)
/* 0460 */ lw     $t0, 0x0($t8)
/* 0464 */ mfc1   $a1, $f22
/* 0468 */ mfc1   $a2, $f22
/* 046C */ lw     $t9, 0x3C($t0)  # gDLL_modgfx[14]
/* 0470 */ lw     $gp, 0x38($sp)
/* 0474 */ addiu  $a0, $zero, 0x100
/* 0478 */ jalr   $t9
/* 047C */ lui    $a3, 0x44E1
/* 0480 */ lw     $t2, 0x0($s0)
/* 0484 */ addiu  $t1, $zero, 0x5E0
/* 0488 */ sw     $t1, 0x10($sp)
/* 048C */ sw     $zero, 0x14($sp)
/* 0490 */ lw     $t3, 0x0($t2)
/* 0494 */ lw     $gp, 0x38($sp)
/* 0498 */ lui    $a0, 0x180
/* 049C */ lw     $t9, 0x3C($t3)  # gDLL_modgfx[14]
/* 04A0 */ lui    $a1, 0x3F80
/* 04A4 */ lui    $a2, 0x3F80
/* 04A8 */ jalr   $t9
/* 04AC */ lui    $a3, 0x4040
/* 04B0 */ lw     $t4, 0x0($s0)
/* 04B4 */ lw     $gp, 0x38($sp)
/* 04B8 */ lw     $t5, 0x0($t4)
/* 04BC */ lw     $t9, 0x40($t5)  # gDLL_modgfx[15]
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x38($sp)
/* 04CC */ lw     $t8, 0x0($s0)
/* 04D0 */ addiu  $t6, $zero, 0x24
/* 04D4 */ lw     $t7, GOT_data($gp)
/* 04D8 */ sw     $t6, 0x10($sp)
/* 04DC */ mfc1   $a1, $f22
/* 04E0 */ addiu  $t7, $t7, %lo(data_260)
/* 04E4 */ sw     $t7, 0x14($sp)
/* 04E8 */ lw     $t0, 0x0($t8)
/* 04EC */ mfc1   $a3, $f20
/* 04F0 */ addiu  $a0, $zero, 0x4000
/* 04F4 */ lw     $t9, 0x3C($t0)  # gDLL_modgfx[14]
/* 04F8 */ lui    $a2, 0xC080
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ lw     $t1, 0x0($s0)
/* 0508 */ sw     $zero, 0x10($sp)
/* 050C */ sw     $zero, 0x14($sp)
/* 0510 */ lw     $t2, 0x0($t1)
/* 0514 */ mfc1   $a1, $f22
/* 0518 */ mfc1   $a2, $f22
/* 051C */ lw     $t9, 0x3C($t2)  # gDLL_modgfx[14]
/* 0520 */ lw     $gp, 0x38($sp)
/* 0524 */ addiu  $a0, $zero, 0x100
/* 0528 */ jalr   $t9
/* 052C */ lui    $a3, 0x44E1
/* 0530 */ lw     $gp, 0x38($sp)
/* 0534 */ lw     $t5, 0x0($s0)
/* 0538 */ addiu  $t3, $zero, 0x24
/* 053C */ lw     $t4, GOT_data($gp)
/* 0540 */ sw     $t3, 0x10($sp)
/* 0544 */ mfc1   $a1, $f20
/* 0548 */ addiu  $t4, $t4, %lo(data_260)
/* 054C */ sw     $t4, 0x14($sp)
/* 0550 */ lw     $t6, 0x0($t5)
/* 0554 */ mfc1   $a2, $f20
/* 0558 */ mfc1   $a3, $f20
/* 055C */ lw     $t9, 0x3C($t6)  # gDLL_modgfx[14]
/* 0560 */ addiu  $a0, $zero, 0x4
/* 0564 */ jalr   $t9
/* 0568 */ nop
/* 056C */ lw     $t0, 0x0($s0)
/* 0570 */ addiu  $t7, $zero, 0x10
/* 0574 */ addiu  $t8, $zero, 0x120
/* 0578 */ sw     $t8, 0x14($sp)
/* 057C */ sw     $t7, 0x10($sp)
/* 0580 */ sw     $zero, 0x18($sp)
/* 0584 */ lw     $gp, 0x38($sp)
/* 0588 */ lw     $t1, 0x0($t0)
/* 058C */ lw     $a0, 0x48($sp)
/* 0590 */ lw     $a1, GOT_data($gp)
/* 0594 */ lw     $t9, 0x50($t1)  # gDLL_modgfx[19]
/* 0598 */ lw     $a3, GOT_data($gp)
/* 059C */ addiu  $a2, $zero, 0x24
/* 05A0 */ addiu  $a1, $a1, %lo(data_0)
/* 05A4 */ jalr   $t9
/* 05A8 */ addiu  $a3, $a3, %lo(data_168)
/* 05AC */ lw     $t2, 0x0($s0)
/* 05B0 */ lw     $gp, 0x38($sp)
/* 05B4 */ lw     $t3, 0x0($t2)
/* 05B8 */ lw     $t9, 0x58($t3)  # gDLL_modgfx[21]
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ lw     $gp, 0x38($sp)
/* 05C8 */ lw     $ra, 0x3C($sp)
/* 05CC */ ldc1   $f20, 0x20($sp)
/* 05D0 */ ldc1   $f22, 0x28($sp)
/* 05D4 */ lw     $s0, 0x34($sp)
/* 05D8 */ jr     $ra
/* 05DC */ addiu  $sp, $sp, 0x40

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3CA3D70A  # 0.02f
ro_8:
    .word 0x3C75C28F  # 0.015f
    .word 0x00000000

dll_data
data_0:
    .word 0x044C0000
    .word 0x00000000
    .word 0x00000327
    .word 0x0000FD3D
    .word 0x000F0000
    .word 0x00000000
    .word 0xFC18001F
    .word 0x0000FDA1
    .word 0x0000FD3D
    .word 0x002F0000
    .word 0xFC7C0000
    .word 0x0000003F
    .word 0x0000FDA1
    .word 0x000002C3
    .word 0x004F0000
    .word 0x00000000
    .word 0x03E8005F
    .word 0x00000327
    .word 0x000002C3
    .word 0x006F0000
    .word 0x044C0000
    .word 0x0000007F
    .word 0x000004B0
    .word 0x07D00064
    .word 0x0000001F
    .word 0x032707D0
    .word 0xFDA1000F
    .word 0x001F0064
    .word 0x07D0FC7C
    .word 0x001F001F
    .word 0xFDA107D0
    .word 0xFDA1002F
    .word 0x001FFC7C
    .word 0x07D00064
    .word 0x003F001F
    .word 0xFDA107D0
    .word 0x0327004F
    .word 0x001F0000
    .word 0x07D0044C
    .word 0x005F001F
    .word 0x032707D0
    .word 0x0327006F
    .word 0x001F04B0
    .word 0x07D00064
    .word 0x007F001F
    .word 0x03840FA0
    .word 0x00640000
    .word 0x003F025F
    .word 0x0FA0FDA1
    .word 0x000F003F
    .word 0xFF9C0FA0
    .word 0xFC7C001F
    .word 0x003FFCD9
    .word 0x0FA0FDA1
    .word 0x002F003F
    .word 0xFBB40FA0
    .word 0x0064003F
    .word 0x003FFCD9
    .word 0x0FA00327
    .word 0x004F003F
    .word 0x00640FA0
    .word 0x044C005F
    .word 0x003F025F
    .word 0x0FA00327
    .word 0x006F003F
    .word 0x03840FA0
    .word 0x0064007F
    .word 0x003F03E8
    .word 0x1770FF9C
    .word 0x0000005E
    .word 0x02C31770
    .word 0xFCD9000F
    .word 0x005E0000
    .word 0x1770FBB4
    .word 0x001F005E
    .word 0xFD3D1770
    .word 0xFCD9002F
    .word 0x005EFC18
    .word 0x1770FF9C
    .word 0x003F005E
    .word 0xFD3D1770
    .word 0x025F004F
    .word 0x005E0000
    .word 0x17700384
    .word 0x005F005E
    .word 0x02C31770
    .word 0x025F006F
    .word 0x005E03E8
    .word 0x1770FF9C
    .word 0x007F005E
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
data_1C8:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080000
data_1DC:
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110000
data_1F0:
    .word 0x00120013
    .word 0x00140015
    .word 0x00160017
    .word 0x00180019
    .word 0x001A0000
data_204:
    .word 0x001B001C
    .word 0x001D001E
    .word 0x001F0020
    .word 0x00210022
    .word 0x00230000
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
    .word 0x00140015
    .word 0x00160017
    .word 0x00180019
    .word 0x001A001B
    .word 0x001C001D
    .word 0x001E001F
    .word 0x00200021
    .word 0x00220023
data_260:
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
    .word 0x00140015
    .word 0x00160017
    .word 0x00180019
    .word 0x001A001B
    .word 0x001C001D
    .word 0x001E001F
    .word 0x00200021
    .word 0x00220023
data_2A8:
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
    .word 0x00150016
    .word 0x00170018
    .word 0x0019001A
data_2CC:
    .word 0x0000000A
    .word 0x00780050
    .word 0x000A0000
    .word 0x00000000
    .word 0x000001D9
    .word 0x000001FD
    .word 0x00000201
    .word 0x00000203
    .word 0x00000000
