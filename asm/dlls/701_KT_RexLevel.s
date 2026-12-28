# DLL 701 (id 0x81EC): KT_RexLevel (objects: KT_RexLevel)
# text 0x590, rodata 0x0, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   KT_RexLevel_ctor
dll_dtor   KT_RexLevel_dtor
dll_export KT_RexLevel_setup  # 0
dll_export KT_RexLevel_control  # 1
dll_export KT_RexLevel_update  # 2
dll_export KT_RexLevel_print  # 3
dll_export KT_RexLevel_free  # 4
dll_export KT_RexLevel_getModelFlags  # 5
dll_export KT_RexLevel_getStateSize  # 6
dll_header_end

dll_got
got_import func_80000860, 0x10
got_import func_80000450, 0x14
got_import gDLL_amseq2, 0x18
got_import func_80014670, 0x1C
got_import func_800147EC, 0x20
got_import gDLL_amsfx, 0x24
got_import func_80035000, 0x28
dll_gp_relocs
    .word KT_RexLevel_setup
    .word KT_RexLevel_control
    .word KT_RexLevel_print
    .word KT_RexLevel_free
dll_data_relocs
dll_got_end

dll_text

glabel KT_RexLevel_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KT_RexLevel_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KT_RexLevel_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $a1, 0x34($sp)
/* 003C */ sw     $a2, 0x38($sp)
/* 0040 */ lw     $t9, GOT_func_80000860($gp)
/* 0044 */ lw     $t6, 0xB8($s0)
/* 0048 */ or     $a0, $s0, $zero
/* 004C */ or     $a1, $s0, $zero
/* 0050 */ addiu  $a2, $zero, 0x18E
/* 0054 */ or     $a3, $zero, $zero
/* 0058 */ jalr   $t9
/* 005C */ sw     $t6, 0x2C($sp)
/* 0060 */ lw     $gp, 0x20($sp)
/* 0064 */ or     $a0, $s0, $zero
/* 0068 */ or     $a1, $s0, $zero
/* 006C */ lw     $t9, GOT_func_80000860($gp)
/* 0070 */ addiu  $a2, $zero, 0x18F
/* 0074 */ or     $a3, $zero, $zero
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $gp, 0x20($sp)
/* 0084 */ or     $a0, $s0, $zero
/* 0088 */ or     $a1, $s0, $zero
/* 008C */ lw     $t9, GOT_func_80000450($gp)
/* 0090 */ addiu  $a2, $zero, 0x1FD
/* 0094 */ or     $a3, $zero, $zero
/* 0098 */ sw     $zero, 0x10($sp)
/* 009C */ jalr   $t9
/* 00A0 */ sw     $zero, 0x14($sp)
/* 00A4 */ lw     $gp, 0x20($sp)
/* 00A8 */ or     $a0, $s0, $zero
/* 00AC */ or     $a1, $s0, $zero
/* 00B0 */ lw     $t9, GOT_func_80000450($gp)
/* 00B4 */ addiu  $a2, $zero, 0x1FE
/* 00B8 */ or     $a3, $zero, $zero
/* 00BC */ sw     $zero, 0x10($sp)
/* 00C0 */ jalr   $t9
/* 00C4 */ sw     $zero, 0x14($sp)
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ sw     $zero, 0x10($sp)
/* 00D0 */ or     $a0, $s0, $zero
/* 00D4 */ lw     $t7, GOT_gDLL_amseq2($gp)
/* 00D8 */ addiu  $a1, $zero, 0xD5
/* 00DC */ or     $a2, $zero, $zero
/* 00E0 */ lw     $t7, 0x0($t7)
/* 00E4 */ or     $a3, $zero, $zero
/* 00E8 */ lw     $t8, 0x0($t7)
/* 00EC */ lw     $t9, 0x4($t8)  # gDLL_amseq2[0]
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $gp, 0x20($sp)
/* 00FC */ addiu  $a0, $zero, 0x572
/* 0100 */ or     $a1, $zero, $zero
/* 0104 */ lw     $t9, GOT_func_80014670($gp)
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lw     $gp, 0x20($sp)
/* 0114 */ addiu  $a0, $zero, 0x56E
/* 0118 */ addiu  $a1, $zero, 0x1
/* 011C */ lw     $t9, GOT_func_80014670($gp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x20($sp)
/* 012C */ addiu  $a0, $zero, 0x566
/* 0130 */ addiu  $a1, $zero, 0x1
/* 0134 */ lw     $t9, GOT_func_80014670($gp)
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x20($sp)
/* 0144 */ addiu  $a0, $zero, 0x569
/* 0148 */ addiu  $a1, $zero, 0x1
/* 014C */ lw     $t9, GOT_func_80014670($gp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lui    $at, 0x4416
/* 015C */ mtc1   $at, $f4
/* 0160 */ lw     $t0, 0x2C($sp)
/* 0164 */ lw     $gp, 0x20($sp)
/* 0168 */ addiu  $a0, $zero, 0x55A
/* 016C */ swc1   $f4, 0x0($t0)
/* 0170 */ lw     $t9, GOT_func_80014670($gp)
/* 0174 */ addiu  $a1, $zero, 0x1
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $gp, 0x20($sp)
/* 0184 */ addiu  $a0, $zero, 0x54A
/* 0188 */ addiu  $a1, $zero, 0x2
/* 018C */ lw     $t9, GOT_func_80014670($gp)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x20($sp)
/* 019C */ addiu  $a0, $zero, 0x54E
/* 01A0 */ addiu  $a1, $zero, 0x2
/* 01A4 */ lw     $t9, GOT_func_80014670($gp)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x20($sp)
/* 01B4 */ addiu  $a0, $zero, 0x552
/* 01B8 */ addiu  $a1, $zero, 0x1
/* 01BC */ lw     $t9, GOT_func_80014670($gp)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x20($sp)
/* 01CC */ addiu  $a0, $zero, 0x556
/* 01D0 */ addiu  $a1, $zero, 0x1
/* 01D4 */ lw     $t9, GOT_func_80014670($gp)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x20($sp)
/* 01E4 */ sw     $zero, 0xDC($s0)
/* 01E8 */ lw     $ra, 0x24($sp)
/* 01EC */ lw     $s0, 0x1C($sp)
/* 01F0 */ addiu  $sp, $sp, 0x30
/* 01F4 */ jr     $ra
/* 01F8 */ nop

# export 1
glabel KT_RexLevel_control
/* 01FC */ lui    $gp, 0x0
/* 0200 */ ori    $gp, $gp, 0x0
/* 0204 */ nop
/* 0208 */ addiu  $sp, $sp, -0x38
/* 020C */ sw     $ra, 0x2C($sp)
/* 0210 */ sw     $gp, 0x28($sp)
/* 0214 */ sw     $a0, 0x38($sp)
/* 0218 */ lw     $t6, 0x38($sp)
/* 021C */ lw     $t7, 0xDC($t6)
/* 0220 */ bnez   $t7, .L24C
/* 0224 */ nop
/* 0228 */ lw     $t9, GOT_func_80014670($gp)
/* 022C */ addiu  $a0, $zero, 0x55E
/* 0230 */ addiu  $a1, $zero, 0x1
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ lw     $t9, 0x38($sp)
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ addiu  $t8, $zero, 0x1
/* 0248 */ sw     $t8, 0xDC($t9)
.L24C:
/* 024C */ lw     $t9, GOT_func_800147EC($gp)
/* 0250 */ addiu  $a0, $zero, 0x572
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $gp, 0x28($sp)
/* 0260 */ sw     $v0, 0x34($sp)
/* 0264 */ andi   $t1, $v0, 0x1
/* 0268 */ lw     $t0, GOT_bss($gp)
/* 026C */ lw     $t0, %lo(bss_0)($t0)
/* 0270 */ beq    $t0, $v0, .L334
/* 0274 */ nop
/* 0278 */ beqz   $t1, .L2E4
/* 027C */ nop
/* 0280 */ lw     $t9, GOT_func_80014670($gp)
/* 0284 */ addiu  $a0, $zero, 0x54A
/* 0288 */ or     $a1, $zero, $zero
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lw     $gp, 0x28($sp)
/* 0298 */ addiu  $a0, $zero, 0x54E
/* 029C */ or     $a1, $zero, $zero
/* 02A0 */ lw     $t9, GOT_func_80014670($gp)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x28($sp)
/* 02B0 */ addiu  $a0, $zero, 0x552
/* 02B4 */ or     $a1, $zero, $zero
/* 02B8 */ lw     $t9, GOT_func_80014670($gp)
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ lw     $gp, 0x28($sp)
/* 02C8 */ addiu  $a0, $zero, 0x556
/* 02CC */ or     $a1, $zero, $zero
/* 02D0 */ lw     $t9, GOT_func_80014670($gp)
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ b      .L334
/* 02E0 */ lw     $gp, 0x28($sp)
.L2E4:
/* 02E4 */ lw     $t9, GOT_func_80014670($gp)
/* 02E8 */ addiu  $a0, $zero, 0x55C
/* 02EC */ addiu  $a1, $zero, 0x1
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x28($sp)
/* 02FC */ sw     $zero, 0x10($sp)
/* 0300 */ sw     $zero, 0x14($sp)
/* 0304 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0308 */ sw     $zero, 0x18($sp)
/* 030C */ lw     $a0, 0x38($sp)
/* 0310 */ lw     $t2, 0x0($t2)
/* 0314 */ addiu  $a1, $zero, 0x699
/* 0318 */ addiu  $a2, $zero, 0x7F
/* 031C */ lw     $t3, 0x0($t2)
/* 0320 */ or     $a3, $zero, $zero
/* 0324 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $gp, 0x28($sp)
.L334:
/* 0334 */ lw     $t9, GOT_func_800147EC($gp)
/* 0338 */ addiu  $a0, $zero, 0x55C
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ beqz   $v0, .L458
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ lw     $t9, GOT_func_800147EC($gp)
/* 0350 */ addiu  $a0, $zero, 0x55A
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ beqz   $v0, .L3C8
/* 0360 */ lw     $gp, 0x28($sp)
/* 0364 */ lw     $t9, GOT_func_80014670($gp)
/* 0368 */ addiu  $a0, $zero, 0x54A
/* 036C */ addiu  $a1, $zero, 0x2
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x28($sp)
/* 037C */ addiu  $a0, $zero, 0x54E
/* 0380 */ addiu  $a1, $zero, 0x2
/* 0384 */ lw     $t9, GOT_func_80014670($gp)
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lw     $gp, 0x28($sp)
/* 0394 */ addiu  $a0, $zero, 0x552
/* 0398 */ addiu  $a1, $zero, 0x1
/* 039C */ lw     $t9, GOT_func_80014670($gp)
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $gp, 0x28($sp)
/* 03AC */ addiu  $a0, $zero, 0x556
/* 03B0 */ addiu  $a1, $zero, 0x1
/* 03B4 */ lw     $t9, GOT_func_80014670($gp)
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ b      .L440
/* 03C4 */ lw     $gp, 0x28($sp)
.L3C8:
/* 03C8 */ lw     $t9, GOT_func_800147EC($gp)
/* 03CC */ addiu  $a0, $zero, 0x55B
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ beqz   $v0, .L440
/* 03DC */ lw     $gp, 0x28($sp)
/* 03E0 */ lw     $t9, GOT_func_80014670($gp)
/* 03E4 */ addiu  $a0, $zero, 0x54A
/* 03E8 */ addiu  $a1, $zero, 0x1
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $gp, 0x28($sp)
/* 03F8 */ addiu  $a0, $zero, 0x54E
/* 03FC */ addiu  $a1, $zero, 0x1
/* 0400 */ lw     $t9, GOT_func_80014670($gp)
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x28($sp)
/* 0410 */ addiu  $a0, $zero, 0x552
/* 0414 */ addiu  $a1, $zero, 0x2
/* 0418 */ lw     $t9, GOT_func_80014670($gp)
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ addiu  $a0, $zero, 0x556
/* 042C */ addiu  $a1, $zero, 0x2
/* 0430 */ lw     $t9, GOT_func_80014670($gp)
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ lw     $gp, 0x28($sp)
.L440:
/* 0440 */ lw     $t9, GOT_func_80014670($gp)
/* 0444 */ addiu  $a0, $zero, 0x55C
/* 0448 */ or     $a1, $zero, $zero
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x28($sp)
.L458:
/* 0458 */ lw     $t4, 0x34($sp)
/* 045C */ lw     $at, GOT_bss($gp)
/* 0460 */ lw     $ra, 0x2C($sp)
/* 0464 */ sw     $t4, %lo(bss_0)($at)
/* 0468 */ jr     $ra
/* 046C */ addiu  $sp, $sp, 0x38

# export 2
glabel KT_RexLevel_update
/* 0470 */ sw     $a0, 0x0($sp)
/* 0474 */ jr     $ra
/* 0478 */ nop

# export 3
glabel KT_RexLevel_print
/* 047C */ lui    $gp, 0x0
/* 0480 */ ori    $gp, $gp, 0x0
/* 0484 */ nop
/* 0488 */ addiu  $sp, $sp, -0x28
/* 048C */ sw     $ra, 0x24($sp)
/* 0490 */ sw     $gp, 0x20($sp)
/* 0494 */ lb     $t6, 0x3F($sp)
/* 0498 */ lw     $t7, 0x38($sp)
/* 049C */ lui    $at, 0x3F80
/* 04A0 */ beql   $t6, $zero, .L4C4
/* 04A4 */ lw     $ra, 0x24($sp)
/* 04A8 */ lw     $t9, GOT_func_80035000($gp)
/* 04AC */ mtc1   $at, $f18
/* 04B0 */ sw     $t7, 0x10($sp)
/* 04B4 */ jalr   $t9
/* 04B8 */ swc1   $f18, 0x14($sp)
/* 04BC */ lw     $gp, 0x20($sp)
/* 04C0 */ lw     $ra, 0x24($sp)
.L4C4:
/* 04C4 */ addiu  $sp, $sp, 0x28
/* 04C8 */ jr     $ra
/* 04CC */ nop

# export 4
glabel KT_RexLevel_free
/* 04D0 */ lui    $gp, 0x0
/* 04D4 */ ori    $gp, $gp, 0x0
/* 04D8 */ nop
/* 04DC */ addiu  $sp, $sp, -0x28
/* 04E0 */ sw     $ra, 0x24($sp)
/* 04E4 */ sw     $gp, 0x20($sp)
/* 04E8 */ sw     $a0, 0x28($sp)
/* 04EC */ sw     $a1, 0x2C($sp)
/* 04F0 */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 04F4 */ sw     $zero, 0x10($sp)
/* 04F8 */ lw     $a0, 0x28($sp)
/* 04FC */ lw     $t6, 0x0($t6)
/* 0500 */ addiu  $a1, $zero, 0xD6
/* 0504 */ or     $a2, $zero, $zero
/* 0508 */ lw     $t7, 0x0($t6)
/* 050C */ or     $a3, $zero, $zero
/* 0510 */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ lw     $gp, 0x20($sp)
/* 0520 */ sw     $zero, 0x10($sp)
/* 0524 */ lw     $a0, 0x28($sp)
/* 0528 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 052C */ addiu  $a1, $zero, 0xD5
/* 0530 */ or     $a2, $zero, $zero
/* 0534 */ lw     $t8, 0x0($t8)
/* 0538 */ or     $a3, $zero, $zero
/* 053C */ lw     $t0, 0x0($t8)
/* 0540 */ lw     $t9, 0x8($t0)  # gDLL_amseq2[1]
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ lw     $gp, 0x20($sp)
/* 0550 */ lw     $ra, 0x24($sp)
/* 0554 */ addiu  $sp, $sp, 0x28
/* 0558 */ jr     $ra
/* 055C */ nop

# export 5
glabel KT_RexLevel_getModelFlags
/* 0560 */ sw     $a0, 0x0($sp)
/* 0564 */ or     $v0, $zero, $zero
/* 0568 */ jr     $ra
/* 056C */ nop

# export 6
glabel KT_RexLevel_getStateSize
/* 0570 */ sw     $a0, 0x0($sp)
/* 0574 */ sw     $a1, 0x4($sp)
/* 0578 */ addiu  $v0, $zero, 0x4
/* 057C */ jr     $ra
/* 0580 */ nop
/* 0584 */ nop
/* 0588 */ nop
/* 058C */ nop

dll_data
data_0:
    .word 0x00000002
    .word 0x00000003
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
