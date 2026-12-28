# DLL 81 (id 0x51): trigscript00 (Trigger command 0x19 loads DLL 81 + n: bits, music, sky on entering or leaving; one trigger in SwapStone Hollow)
# text 0x500, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 5, 1, 0
dll_ctor   trigscript00_ctor
dll_dtor   trigscript00_dtor
dll_export trigscript00SetBit351  # 0
dll_export trigscript00StartEnvironment  # 1
dll_export trigscript00StartMusic12  # 2
dll_export trigscript00StartMusic9  # 3
dll_export trigscript00EmptyExport4  # 4
dll_header_end

dll_got
got_import bitTableSet, 0x10
got_import gDLL_newday, 0x14
got_import envFxActionStart, 0x18
got_import gDLL_amseq2, 0x1C
dll_gp_relocs
    .word trigscript00SetBit351
    .word trigscript00StartEnvironment
    .word trigscript00StartMusic12
    .word trigscript00StartMusic9
dll_data_relocs
dll_got_end

dll_text

glabel trigscript00_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel trigscript00_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# run by Trigger command 0x19: game bit 0x351 on when entered, off when left
# export 0
glabel trigscript00SetBit351
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ sll    $t6, $a2, 24
/* 0030 */ sra    $a2, $t6, 24
/* 0034 */ sw     $ra, 0x1C($sp)
/* 0038 */ sw     $gp, 0x18($sp)
/* 003C */ sw     $a0, 0x20($sp)
/* 0040 */ sw     $a1, 0x24($sp)
/* 0044 */ sw     $a3, 0x2C($sp)
/* 0048 */ addiu  $at, $zero, 0x1
/* 004C */ bnel   $a2, $at, .L74
/* 0050 */ addiu  $at, $zero, -0x1
/* 0054 */ lw     $t9, GOT_bitTableSet($gp)
/* 0058 */ addiu  $a0, $zero, 0x351
/* 005C */ addiu  $a1, $zero, 0x1
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ b      .L94
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ addiu  $at, $zero, -0x1
.L74:
/* 0074 */ bnel   $a2, $at, .L98
/* 0078 */ lw     $ra, 0x1C($sp)
/* 007C */ lw     $t9, GOT_bitTableSet($gp)
/* 0080 */ addiu  $a0, $zero, 0x351
/* 0084 */ or     $a1, $zero, $zero
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x18($sp)
.L94:
/* 0094 */ lw     $ra, 0x1C($sp)
.L98:
/* 0098 */ addiu  $sp, $sp, 0x20
/* 009C */ jr     $ra
/* 00A0 */ nop

# entered: environment effect 0x142, music action 5, bit 0x178; left: effect 0x60 and music of day or night
# export 1
glabel trigscript00StartEnvironment
/* 00A4 */ lui    $gp, 0x0
/* 00A8 */ ori    $gp, $gp, 0x0
/* 00AC */ nop
/* 00B0 */ addiu  $sp, $sp, -0x30
/* 00B4 */ sw     $ra, 0x24($sp)
/* 00B8 */ sw     $gp, 0x20($sp)
/* 00BC */ sw     $a0, 0x30($sp)
/* 00C0 */ sw     $a1, 0x34($sp)
/* 00C4 */ sw     $a2, 0x38($sp)
/* 00C8 */ sw     $a3, 0x3C($sp)
/* 00CC */ lw     $t6, GOT_gDLL_newday($gp)
/* 00D0 */ addiu  $a0, $sp, 0x2C
/* 00D4 */ lw     $t6, 0x0($t6)
/* 00D8 */ lw     $t7, 0x0($t6)
/* 00DC */ lw     $t9, 0x24($t7)  # gDLL_newday[8]
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lb     $a0, 0x3B($sp)
/* 00EC */ addiu  $at, $zero, 0x1
/* 00F0 */ lw     $gp, 0x20($sp)
/* 00F4 */ lw     $a1, 0x34($sp)
/* 00F8 */ lw     $a3, 0x3C($sp)
/* 00FC */ bne    $a0, $at, .L168
/* 0100 */ or     $v1, $v0, $zero
/* 0104 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0108 */ lw     $a0, 0x30($sp)
/* 010C */ addiu  $a2, $zero, 0x142
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x20($sp)
/* 011C */ sw     $zero, 0x10($sp)
/* 0120 */ or     $a0, $zero, $zero
/* 0124 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0128 */ addiu  $a1, $zero, 0x5
/* 012C */ or     $a2, $zero, $zero
/* 0130 */ lw     $t8, 0x0($t8)
/* 0134 */ or     $a3, $zero, $zero
/* 0138 */ lw     $t0, 0x0($t8)
/* 013C */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x20($sp)
/* 014C */ addiu  $a0, $zero, 0x178
/* 0150 */ addiu  $a1, $zero, 0x1
/* 0154 */ lw     $t9, GOT_bitTableSet($gp)
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ b      .L214
/* 0164 */ lw     $gp, 0x20($sp)
.L168:
/* 0168 */ addiu  $at, $zero, -0x1
/* 016C */ bnel   $a0, $at, .L218
/* 0170 */ lw     $ra, 0x24($sp)
/* 0174 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0178 */ lw     $a0, 0x30($sp)
/* 017C */ addiu  $a2, $zero, 0x60
/* 0180 */ jalr   $t9
/* 0184 */ sw     $v1, 0x28($sp)
/* 0188 */ lw     $v1, 0x28($sp)
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ beqz   $v1, .L1CC
/* 0194 */ nop
/* 0198 */ lw     $t1, GOT_gDLL_amseq2($gp)
/* 019C */ sw     $zero, 0x10($sp)
/* 01A0 */ or     $a0, $zero, $zero
/* 01A4 */ lw     $t1, 0x0($t1)
/* 01A8 */ addiu  $a1, $zero, 0x4
/* 01AC */ or     $a2, $zero, $zero
/* 01B0 */ lw     $t2, 0x0($t1)
/* 01B4 */ or     $a3, $zero, $zero
/* 01B8 */ lw     $t9, 0x4($t2)  # gDLL_amseq2[0]
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ b      .L1FC
/* 01C8 */ lw     $gp, 0x20($sp)
.L1CC:
/* 01CC */ lw     $t3, GOT_gDLL_amseq2($gp)
/* 01D0 */ sw     $zero, 0x10($sp)
/* 01D4 */ or     $a0, $zero, $zero
/* 01D8 */ lw     $t3, 0x0($t3)
/* 01DC */ addiu  $a1, $zero, 0x1
/* 01E0 */ or     $a2, $zero, $zero
/* 01E4 */ lw     $t4, 0x0($t3)
/* 01E8 */ or     $a3, $zero, $zero
/* 01EC */ lw     $t9, 0x4($t4)  # gDLL_amseq2[0]
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x20($sp)
.L1FC:
/* 01FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0200 */ addiu  $a0, $zero, 0x178
/* 0204 */ or     $a1, $zero, $zero
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x20($sp)
.L214:
/* 0214 */ lw     $ra, 0x24($sp)
.L218:
/* 0218 */ addiu  $sp, $sp, 0x30
/* 021C */ jr     $ra
/* 0220 */ nop

# entered: music action 12, bit 0x177; left: two music actions for day or night
# export 2
glabel trigscript00StartMusic12
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ addiu  $sp, $sp, -0x30
/* 0234 */ sw     $ra, 0x24($sp)
/* 0238 */ sw     $gp, 0x20($sp)
/* 023C */ sw     $a0, 0x30($sp)
/* 0240 */ sw     $a1, 0x34($sp)
/* 0244 */ sw     $a2, 0x38($sp)
/* 0248 */ sw     $a3, 0x3C($sp)
/* 024C */ lw     $t6, GOT_gDLL_newday($gp)
/* 0250 */ addiu  $a0, $sp, 0x2C
/* 0254 */ lw     $t6, 0x0($t6)
/* 0258 */ lw     $t7, 0x0($t6)
/* 025C */ lw     $t9, 0x24($t7)  # gDLL_newday[8]
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lb     $v1, 0x3B($sp)
/* 026C */ addiu  $at, $zero, 0x1
/* 0270 */ lw     $gp, 0x20($sp)
/* 0274 */ bnel   $v1, $at, .L2CC
/* 0278 */ addiu  $at, $zero, -0x1
/* 027C */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0280 */ sw     $zero, 0x10($sp)
/* 0284 */ or     $a0, $zero, $zero
/* 0288 */ lw     $t8, 0x0($t8)
/* 028C */ addiu  $a1, $zero, 0xC
/* 0290 */ or     $a2, $zero, $zero
/* 0294 */ lw     $t0, 0x0($t8)
/* 0298 */ or     $a3, $zero, $zero
/* 029C */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x20($sp)
/* 02AC */ addiu  $a0, $zero, 0x177
/* 02B0 */ addiu  $a1, $zero, 0x1
/* 02B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ b      .L3B8
/* 02C4 */ lw     $gp, 0x20($sp)
/* 02C8 */ addiu  $at, $zero, -0x1
.L2CC:
/* 02CC */ bnel   $v1, $at, .L3BC
/* 02D0 */ lw     $ra, 0x24($sp)
/* 02D4 */ beqz   $v0, .L340
/* 02D8 */ nop
/* 02DC */ lw     $t1, GOT_gDLL_amseq2($gp)
/* 02E0 */ sw     $zero, 0x10($sp)
/* 02E4 */ or     $a0, $zero, $zero
/* 02E8 */ lw     $t1, 0x0($t1)
/* 02EC */ addiu  $a1, $zero, 0x4
/* 02F0 */ or     $a2, $zero, $zero
/* 02F4 */ lw     $t2, 0x0($t1)
/* 02F8 */ or     $a3, $zero, $zero
/* 02FC */ lw     $t9, 0x4($t2)  # gDLL_amseq2[0]
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x20($sp)
/* 030C */ sw     $zero, 0x10($sp)
/* 0310 */ or     $a0, $zero, $zero
/* 0314 */ lw     $t3, GOT_gDLL_amseq2($gp)
/* 0318 */ addiu  $a1, $zero, 0x16
/* 031C */ or     $a2, $zero, $zero
/* 0320 */ lw     $t3, 0x0($t3)
/* 0324 */ or     $a3, $zero, $zero
/* 0328 */ lw     $t4, 0x0($t3)
/* 032C */ lw     $t9, 0x4($t4)  # gDLL_amseq2[0]
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ b      .L3A0
/* 033C */ lw     $gp, 0x20($sp)
.L340:
/* 0340 */ lw     $t5, GOT_gDLL_amseq2($gp)
/* 0344 */ sw     $zero, 0x10($sp)
/* 0348 */ or     $a0, $zero, $zero
/* 034C */ lw     $t5, 0x0($t5)
/* 0350 */ addiu  $a1, $zero, 0x1
/* 0354 */ or     $a2, $zero, $zero
/* 0358 */ lw     $t6, 0x0($t5)
/* 035C */ or     $a3, $zero, $zero
/* 0360 */ lw     $t9, 0x4($t6)  # gDLL_amseq2[0]
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x20($sp)
/* 0370 */ sw     $zero, 0x10($sp)
/* 0374 */ or     $a0, $zero, $zero
/* 0378 */ lw     $t7, GOT_gDLL_amseq2($gp)
/* 037C */ addiu  $a1, $zero, 0x15
/* 0380 */ or     $a2, $zero, $zero
/* 0384 */ lw     $t7, 0x0($t7)
/* 0388 */ or     $a3, $zero, $zero
/* 038C */ lw     $t8, 0x0($t7)
/* 0390 */ lw     $t9, 0x4($t8)  # gDLL_amseq2[0]
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $gp, 0x20($sp)
.L3A0:
/* 03A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 03A4 */ addiu  $a0, $zero, 0x177
/* 03A8 */ or     $a1, $zero, $zero
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ lw     $gp, 0x20($sp)
.L3B8:
/* 03B8 */ lw     $ra, 0x24($sp)
.L3BC:
/* 03BC */ addiu  $sp, $sp, 0x30
/* 03C0 */ jr     $ra
/* 03C4 */ nop

# entered: music action 9; left: music action 4 at night, 1 by day
# export 3
glabel trigscript00StartMusic9
/* 03C8 */ lui    $gp, 0x0
/* 03CC */ ori    $gp, $gp, 0x0
/* 03D0 */ nop
/* 03D4 */ addiu  $sp, $sp, -0x30
/* 03D8 */ sw     $ra, 0x24($sp)
/* 03DC */ sw     $gp, 0x20($sp)
/* 03E0 */ sw     $a0, 0x30($sp)
/* 03E4 */ sw     $a1, 0x34($sp)
/* 03E8 */ sw     $a2, 0x38($sp)
/* 03EC */ sw     $a3, 0x3C($sp)
/* 03F0 */ lw     $t6, GOT_gDLL_newday($gp)
/* 03F4 */ addiu  $a0, $sp, 0x2C
/* 03F8 */ lw     $t6, 0x0($t6)
/* 03FC */ lw     $t7, 0x0($t6)
/* 0400 */ lw     $t9, 0x24($t7)  # gDLL_newday[8]
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lb     $v1, 0x3B($sp)
/* 0410 */ addiu  $at, $zero, 0x1
/* 0414 */ lw     $gp, 0x20($sp)
/* 0418 */ bnel   $v1, $at, .L458
/* 041C */ addiu  $at, $zero, -0x1
/* 0420 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0424 */ sw     $zero, 0x10($sp)
/* 0428 */ or     $a0, $zero, $zero
/* 042C */ lw     $t8, 0x0($t8)
/* 0430 */ addiu  $a1, $zero, 0x9
/* 0434 */ or     $a2, $zero, $zero
/* 0438 */ lw     $t0, 0x0($t8)
/* 043C */ or     $a3, $zero, $zero
/* 0440 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ b      .L4CC
/* 0450 */ lw     $gp, 0x20($sp)
/* 0454 */ addiu  $at, $zero, -0x1
.L458:
/* 0458 */ bnel   $v1, $at, .L4D0
/* 045C */ lw     $ra, 0x24($sp)
/* 0460 */ beqz   $v0, .L49C
/* 0464 */ nop
/* 0468 */ lw     $t1, GOT_gDLL_amseq2($gp)
/* 046C */ sw     $zero, 0x10($sp)
/* 0470 */ or     $a0, $zero, $zero
/* 0474 */ lw     $t1, 0x0($t1)
/* 0478 */ addiu  $a1, $zero, 0x4
/* 047C */ or     $a2, $zero, $zero
/* 0480 */ lw     $t2, 0x0($t1)
/* 0484 */ or     $a3, $zero, $zero
/* 0488 */ lw     $t9, 0x4($t2)  # gDLL_amseq2[0]
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ b      .L4CC
/* 0498 */ lw     $gp, 0x20($sp)
.L49C:
/* 049C */ lw     $t3, GOT_gDLL_amseq2($gp)
/* 04A0 */ sw     $zero, 0x10($sp)
/* 04A4 */ or     $a0, $zero, $zero
/* 04A8 */ lw     $t3, 0x0($t3)
/* 04AC */ addiu  $a1, $zero, 0x1
/* 04B0 */ or     $a2, $zero, $zero
/* 04B4 */ lw     $t4, 0x0($t3)
/* 04B8 */ or     $a3, $zero, $zero
/* 04BC */ lw     $t9, 0x4($t4)  # gDLL_amseq2[0]
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x20($sp)
.L4CC:
/* 04CC */ lw     $ra, 0x24($sp)
.L4D0:
/* 04D0 */ addiu  $sp, $sp, 0x30
/* 04D4 */ jr     $ra
/* 04D8 */ nop

# does nothing
# export 4
glabel trigscript00EmptyExport4
/* 04DC */ sw     $a0, 0x0($sp)
/* 04E0 */ sw     $a1, 0x4($sp)
/* 04E4 */ sw     $a2, 0x8($sp)
/* 04E8 */ sw     $a3, 0xC($sp)
/* 04EC */ jr     $ra
/* 04F0 */ nop
/* 04F4 */ nop
/* 04F8 */ nop
/* 04FC */ nop
