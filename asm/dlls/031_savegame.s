# DLL 31 (id 0x1F): savegame (flash saves: "flashLoadGame", "flashSaveGame")
# text 0xC30, rodata 0x280, data 0x0, bss 0xF0
.include "dll.inc"

dll_header 2, 1, 0
dll_ctor   savegame_ctor
dll_dtor   savegame_dtor
dll_export savegameRead  # 0
dll_export savegameWrite  # 1
dll_header_end

dll_got
got_import osCreateMesgQueue, 0x10
got_import osInvalDCache, 0x14
got_import osRecvMesg, 0x18
got_import osWritebackDCache, 0x1C
got_import mmAlloc, 0x20
got_import bzero, 0x24
got_import osEPiLinkHandle, 0x28
got_import osEPiWriteIo, 0x2C
got_import osEPiReadIo, 0x30
got_import osEPiStartDma, 0x34
dll_gp_relocs
    .word savegame_ctor
    .word savegameRead
    .word savegameWrite
    .word savegameFlashInit
    .word savegameFlashGetStatus
    .word savegameFlashReadId
    .word savegameFlashClearStatus
    .word savegameFlashErase
    .word savegameFlashWriteBuffer
    .word savegameFlashWritePage
    .word savegameFlashRead
dll_data_relocs
dll_got_end

dll_text

glabel savegame_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_text($gp)
/* 0020 */ addiu  $t9, $t9, %lo(savegameFlashInit)
/* 0024 */ jalr   $t9
/* 0028 */ nop
/* 002C */ lw     $gp, 0x18($sp)
/* 0030 */ addiu  $a2, $zero, 0x1
/* 0034 */ lw     $t9, GOT_osCreateMesgQueue($gp)
/* 0038 */ lw     $a0, GOT_bss($gp)
/* 003C */ lw     $a1, GOT_bss($gp)
/* 0040 */ addiu  $a0, $a0, %lo(bss_8)
/* 0044 */ jalr   $t9
/* 0048 */ addiu  $a1, $a1, %lo(bss_0)
/* 004C */ lw     $gp, 0x18($sp)
/* 0050 */ lw     $ra, 0x1C($sp)
/* 0054 */ addiu  $sp, $sp, 0x20
/* 0058 */ jr     $ra
/* 005C */ nop

glabel savegame_dtor
/* 0060 */ sw     $a0, 0x0($sp)
/* 0064 */ jr     $ra
/* 0068 */ nop

# Reads a part of the flash; checks the sums if asked, up to three tries.
# export 0
glabel savegameRead
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ addiu  $sp, $sp, -0x60
/* 007C */ sw     $s6, 0x34($sp)
/* 0080 */ sw     $s3, 0x28($sp)
/* 0084 */ sw     $s0, 0x1C($sp)
/* 0088 */ sw     $a1, 0x64($sp)
/* 008C */ andi   $t6, $a1, 0xFF
/* 0090 */ or     $a1, $t6, $zero
/* 0094 */ or     $s0, $a0, $zero
/* 0098 */ or     $s3, $a2, $zero
/* 009C */ or     $s6, $a3, $zero
/* 00A0 */ sw     $ra, 0x44($sp)
/* 00A4 */ sw     $fp, 0x40($sp)
/* 00A8 */ sw     $gp, 0x3C($sp)
/* 00AC */ sw     $s7, 0x38($sp)
/* 00B0 */ sw     $s5, 0x30($sp)
/* 00B4 */ sw     $s4, 0x2C($sp)
/* 00B8 */ sw     $s2, 0x24($sp)
/* 00BC */ sw     $s1, 0x20($sp)
/* 00C0 */ lw     $s7, GOT_bss($gp)
/* 00C4 */ lw     $s2, GOT_bss($gp)
/* 00C8 */ or     $s1, $zero, $zero
/* 00CC */ sll    $s4, $a1, 7
/* 00D0 */ bgez   $s3, .LE0
/* 00D4 */ sra    $s5, $s3, 7
/* 00D8 */ addiu  $at, $s3, 0x7F
/* 00DC */ sra    $s5, $at, 7
.LE0:
/* 00E0 */ addiu  $fp, $zero, -0x1
/* 00E4 */ addiu  $s7, $s7, %lo(bss_20)
/* 00E8 */ addiu  $s2, $s2, %lo(bss_8)
.LEC:
/* 00EC */ lw     $t9, GOT_osInvalDCache($gp)
/* 00F0 */ or     $a0, $s0, $zero
/* 00F4 */ or     $a1, $s3, $zero
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x3C($sp)
/* 0104 */ or     $a0, $s7, $zero
/* 0108 */ or     $a1, $zero, $zero
/* 010C */ lw     $t9, GOT_text($gp)
/* 0110 */ or     $a2, $s4, $zero
/* 0114 */ or     $a3, $s0, $zero
/* 0118 */ addiu  $t9, $t9, %lo(savegameFlashRead)
/* 011C */ sw     $s5, 0x10($sp)
/* 0120 */ jalr   $t9
/* 0124 */ sw     $s2, 0x14($sp)
/* 0128 */ sll    $t7, $v0, 16
/* 012C */ sra    $t8, $t7, 16
/* 0130 */ bne    $fp, $t8, .L140
/* 0134 */ lw     $gp, 0x3C($sp)
/* 0138 */ b      .L1F4
/* 013C */ or     $v0, $zero, $zero
.L140:
/* 0140 */ lw     $t9, GOT_osRecvMesg($gp)
/* 0144 */ or     $a0, $s2, $zero
/* 0148 */ or     $a1, $zero, $zero
/* 014C */ jalr   $t9
/* 0150 */ addiu  $a2, $zero, 0x1
/* 0154 */ beqz   $s6, .L1D0
/* 0158 */ lw     $gp, 0x3C($sp)
/* 015C */ lw     $t0, 0x17F0($s0)
/* 0160 */ lw     $t1, 0x17F4($s0)
/* 0164 */ lw     $t9, GOT_text($gp)
/* 0168 */ sw     $t0, 0x50($sp)
/* 016C */ sw     $t1, 0x54($sp)
/* 0170 */ lw     $t3, 0x17FC($s0)
/* 0174 */ lw     $t2, 0x17F8($s0)
/* 0178 */ addiu  $t9, $t9, %lo(savegameChecksum)
/* 017C */ or     $a0, $s0, $zero
/* 0180 */ sw     $t3, 0x4C($sp)
/* 0184 */ jalr   $t9
/* 0188 */ sw     $t2, 0x48($sp)
/* 018C */ lw     $t4, 0x50($sp)
/* 0190 */ lw     $t6, 0x17F0($s0)
/* 0194 */ lw     $gp, 0x3C($sp)
/* 0198 */ lw     $t5, 0x54($sp)
/* 019C */ bne    $t4, $t6, .L1D8
/* 01A0 */ lw     $t7, 0x17F4($s0)
/* 01A4 */ bne    $t5, $t7, .L1D8
/* 01A8 */ lw     $t8, 0x48($sp)
/* 01AC */ lw     $t0, 0x17F8($s0)
/* 01B0 */ lw     $t9, 0x4C($sp)
/* 01B4 */ lw     $t1, 0x17FC($s0)
/* 01B8 */ bnel   $t8, $t0, .L1DC
/* 01BC */ addiu  $s1, $s1, 0x1
/* 01C0 */ bnel   $t9, $t1, .L1DC
/* 01C4 */ addiu  $s1, $s1, 0x1
/* 01C8 */ b      .L1F4
/* 01CC */ addiu  $v0, $zero, 0x1
.L1D0:
/* 01D0 */ b      .L1F4
/* 01D4 */ addiu  $v0, $zero, 0x1
.L1D8:
/* 01D8 */ addiu  $s1, $s1, 0x1
.L1DC:
/* 01DC */ sll    $t2, $s1, 16
/* 01E0 */ sra    $s1, $t2, 16
/* 01E4 */ slti   $at, $s1, 0x3
/* 01E8 */ bnez   $at, .LEC
/* 01EC */ nop
/* 01F0 */ or     $v0, $zero, $zero
.L1F4:
/* 01F4 */ lw     $ra, 0x44($sp)
/* 01F8 */ lw     $s0, 0x1C($sp)
/* 01FC */ lw     $s1, 0x20($sp)
/* 0200 */ lw     $s2, 0x24($sp)
/* 0204 */ lw     $s3, 0x28($sp)
/* 0208 */ lw     $s4, 0x2C($sp)
/* 020C */ lw     $s5, 0x30($sp)
/* 0210 */ lw     $s6, 0x34($sp)
/* 0214 */ lw     $s7, 0x38($sp)
/* 0218 */ lw     $fp, 0x40($sp)
/* 021C */ jr     $ra
/* 0220 */ addiu  $sp, $sp, 0x60

# Erases and writes a part of the flash.
# export 1
glabel savegameWrite
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ addiu  $sp, $sp, -0x58
/* 0234 */ sw     $s5, 0x28($sp)
/* 0238 */ sw     $s0, 0x14($sp)
/* 023C */ andi   $s0, $a1, 0xFF
/* 0240 */ or     $s5, $a0, $zero
/* 0244 */ sw     $ra, 0x3C($sp)
/* 0248 */ sw     $fp, 0x38($sp)
/* 024C */ sw     $gp, 0x34($sp)
/* 0250 */ sw     $s7, 0x30($sp)
/* 0254 */ sw     $s6, 0x2C($sp)
/* 0258 */ sw     $s4, 0x24($sp)
/* 025C */ sw     $s3, 0x20($sp)
/* 0260 */ sw     $s2, 0x1C($sp)
/* 0264 */ sw     $s1, 0x18($sp)
/* 0268 */ sw     $a1, 0x5C($sp)
/* 026C */ sw     $a2, 0x60($sp)
/* 0270 */ sw     $a3, 0x64($sp)
/* 0274 */ lw     $t7, 0x64($sp)
/* 0278 */ addiu  $t6, $zero, 0x1
/* 027C */ sh     $t6, 0x48($sp)
/* 0280 */ beqz   $t7, .L2A0
/* 0284 */ nop
/* 0288 */ lw     $t9, GOT_text($gp)
/* 028C */ or     $a0, $s5, $zero
/* 0290 */ addiu  $t9, $t9, %lo(savegameChecksum)
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ lw     $gp, 0x34($sp)
.L2A0:
/* 02A0 */ lw     $s7, GOT_bss($gp)
/* 02A4 */ lw     $s4, GOT_bss($gp)
/* 02A8 */ sll    $s6, $s0, 7
/* 02AC */ sw     $s6, 0x40($sp)
/* 02B0 */ or     $fp, $zero, $zero
/* 02B4 */ addiu  $s2, $zero, -0x1
/* 02B8 */ addiu  $s7, $s7, %lo(bss_20)
/* 02BC */ addiu  $s4, $s4, %lo(bss_8)
.L2C0:
/* 02C0 */ lw     $t9, GOT_text($gp)
/* 02C4 */ lw     $a0, 0x40($sp)
/* 02C8 */ addiu  $t9, $t9, %lo(savegameFlashErase)
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ bne    $v0, $s2, .L2E4
/* 02D8 */ lw     $gp, 0x34($sp)
/* 02DC */ b      .L3D0
/* 02E0 */ sh     $zero, 0x48($sp)
.L2E4:
/* 02E4 */ lw     $s3, 0x60($sp)
/* 02E8 */ or     $s0, $zero, $zero
/* 02EC */ bgez   $s3, .L2FC
/* 02F0 */ sra    $t8, $s3, 7
/* 02F4 */ addiu  $at, $s3, 0x7F
/* 02F8 */ sra    $t8, $at, 7
.L2FC:
/* 02FC */ blez   $t8, .L3B8
/* 0300 */ or     $s3, $t8, $zero
/* 0304 */ sll    $t9, $s0, 7
.L308:
/* 0308 */ addu   $s1, $t9, $s5
/* 030C */ lw     $t9, GOT_osWritebackDCache($gp)
/* 0310 */ or     $a0, $s1, $zero
/* 0314 */ addiu  $a1, $zero, 0x80
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x34($sp)
/* 0324 */ or     $a0, $s7, $zero
/* 0328 */ or     $a1, $zero, $zero
/* 032C */ lw     $t9, GOT_text($gp)
/* 0330 */ or     $a2, $s1, $zero
/* 0334 */ or     $a3, $s4, $zero
/* 0338 */ addiu  $t9, $t9, %lo(savegameFlashWriteBuffer)
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ sll    $t0, $v0, 16
/* 0348 */ sra    $t1, $t0, 16
/* 034C */ bne    $s2, $t1, .L35C
/* 0350 */ lw     $gp, 0x34($sp)
/* 0354 */ b      .L3B8
/* 0358 */ sh     $zero, 0x48($sp)
.L35C:
/* 035C */ lw     $t9, GOT_osRecvMesg($gp)
/* 0360 */ or     $a0, $s4, $zero
/* 0364 */ or     $a1, $zero, $zero
/* 0368 */ jalr   $t9
/* 036C */ addiu  $a2, $zero, 0x1
/* 0370 */ lw     $gp, 0x34($sp)
/* 0374 */ addu   $a0, $s6, $s0
/* 0378 */ lw     $t9, GOT_text($gp)
/* 037C */ addiu  $t9, $t9, %lo(savegameFlashWritePage)
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ sll    $t2, $v0, 16
/* 038C */ sra    $t3, $t2, 16
/* 0390 */ bne    $s2, $t3, .L3A0
/* 0394 */ lw     $gp, 0x34($sp)
/* 0398 */ b      .L3B8
/* 039C */ sh     $zero, 0x48($sp)
.L3A0:
/* 03A0 */ addiu  $s0, $s0, 0x1
/* 03A4 */ sll    $t4, $s0, 16
/* 03A8 */ sra    $s0, $t4, 16
/* 03AC */ slt    $at, $s0, $s3
/* 03B0 */ bnel   $at, $zero, .L308
/* 03B4 */ sll    $t9, $s0, 7
.L3B8:
/* 03B8 */ addiu  $fp, $fp, 0x1
/* 03BC */ sll    $t6, $fp, 16
/* 03C0 */ sra    $fp, $t6, 16
/* 03C4 */ slti   $at, $fp, 0x3
/* 03C8 */ bnez   $at, .L2C0
/* 03CC */ nop
.L3D0:
/* 03D0 */ lh     $v0, 0x48($sp)
/* 03D4 */ lw     $ra, 0x3C($sp)
/* 03D8 */ lw     $s0, 0x14($sp)
/* 03DC */ lw     $s1, 0x18($sp)
/* 03E0 */ lw     $s2, 0x1C($sp)
/* 03E4 */ lw     $s3, 0x20($sp)
/* 03E8 */ lw     $s4, 0x24($sp)
/* 03EC */ lw     $s5, 0x28($sp)
/* 03F0 */ lw     $s6, 0x2C($sp)
/* 03F4 */ lw     $s7, 0x30($sp)
/* 03F8 */ lw     $fp, 0x38($sp)
/* 03FC */ jr     $ra
/* 0400 */ addiu  $sp, $sp, 0x58

# Writes an exclusive or and a sum to the end of a slot.
glabel savegameChecksum
/* 0404 */ addiu  $sp, $sp, -0x18
/* 0408 */ addiu  $t6, $zero, 0x0
/* 040C */ addiu  $t7, $zero, 0x0
/* 0410 */ addiu  $t8, $zero, 0x0
/* 0414 */ addiu  $t9, $zero, 0x0
/* 0418 */ sw     $t7, 0x17F4($a0)
/* 041C */ sw     $t6, 0x17F0($a0)
/* 0420 */ sw     $t9, 0x17FC($a0)
/* 0424 */ sw     $t8, 0x17F8($a0)
/* 0428 */ or     $v0, $zero, $zero
.L42C:
/* 042C */ sll    $t0, $v0, 3
/* 0430 */ addu   $v1, $a0, $t0
/* 0434 */ lw     $t4, 0x0($v1)
/* 0438 */ lw     $t5, 0x4($v1)
/* 043C */ lw     $t2, 0x17F0($a0)
/* 0440 */ lw     $t3, 0x17F4($a0)
/* 0444 */ lw     $t1, 0x17FC($a0)
/* 0448 */ xor    $t6, $t2, $t4
/* 044C */ xor    $t7, $t3, $t5
/* 0450 */ sw     $t7, 0x17F4($a0)
/* 0454 */ sw     $t6, 0x17F0($a0)
/* 0458 */ lw     $t9, 0x4($v1)
/* 045C */ lw     $t8, 0x0($v1)
/* 0460 */ lw     $t0, 0x17F8($a0)
/* 0464 */ addu   $t3, $t9, $t1
/* 0468 */ sltu   $at, $t3, $t1
/* 046C */ addiu  $v0, $v0, 0x1
/* 0470 */ addu   $t2, $at, $t8
/* 0474 */ andi   $t4, $v0, 0xFFFF
/* 0478 */ sltiu  $at, $t4, 0x2F5
/* 047C */ addu   $t2, $t2, $t0
/* 0480 */ or     $v0, $t4, $zero
/* 0484 */ sw     $t2, 0x17F8($a0)
/* 0488 */ bnez   $at, .L42C
/* 048C */ sw     $t3, 0x17FC($a0)
/* 0490 */ addiu  $t1, $t3, 0x3
/* 0494 */ sltiu  $at, $t1, 0x3
/* 0498 */ addu   $t0, $t2, $at
/* 049C */ xor    $t2, $t6, $t0
/* 04A0 */ xor    $t9, $t7, $t1
/* 04A4 */ sw     $t9, 0x17F4($a0)
/* 04A8 */ sw     $t2, 0x17F0($a0)
/* 04AC */ sw     $t9, 0x4($sp)
/* 04B0 */ sw     $t2, 0x0($sp)
/* 04B4 */ sw     $t9, 0x17FC($a0)
/* 04B8 */ sw     $t2, 0x17F8($a0)
/* 04BC */ lw     $t6, 0x0($sp)
/* 04C0 */ lw     $t7, 0x4($sp)
/* 04C4 */ bnez   $t6, .L4D4
/* 04C8 */ nop
/* 04CC */ bnez   $t7, .L4D4
/* 04D0 */ nop
.L4D4:
/* 04D4 */ jr     $ra
/* 04D8 */ addiu  $sp, $sp, 0x18

# Sets up the flash and finds its kind.
glabel savegameFlashInit
/* 04DC */ lui    $gp, 0x0
/* 04E0 */ ori    $gp, $gp, 0x0
/* 04E4 */ nop
/* 04E8 */ addiu  $sp, $sp, -0x28
/* 04EC */ sw     $ra, 0x1C($sp)
/* 04F0 */ sw     $gp, 0x18($sp)
/* 04F4 */ sw     $s0, 0x14($sp)
/* 04F8 */ lw     $t9, GOT_osCreateMesgQueue($gp)
/* 04FC */ lw     $a0, GOT_bss($gp)
/* 0500 */ lw     $a1, GOT_bss($gp)
/* 0504 */ addiu  $a2, $zero, 0x1
/* 0508 */ addiu  $a0, $a0, %lo(bss_58)
/* 050C */ jalr   $t9
/* 0510 */ addiu  $a1, $a1, %lo(bss_E4)
/* 0514 */ lw     $gp, 0x18($sp)
/* 0518 */ lui    $a1, 0xFFFF
/* 051C */ ori    $a1, $a1, 0xFF
/* 0520 */ lw     $t9, GOT_mmAlloc($gp)
/* 0524 */ addiu  $a0, $zero, 0x10
/* 0528 */ or     $a2, $zero, $zero
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ lw     $gp, 0x18($sp)
/* 0538 */ lui    $v1, 0xA800
/* 053C */ addiu  $t7, $zero, 0x8
/* 0540 */ lw     $s0, GOT_bss($gp)
/* 0544 */ lw     $at, GOT_bss($gp)
/* 0548 */ addiu  $t8, $zero, 0x5
/* 054C */ addiu  $s0, $s0, %lo(bss_70)
/* 0550 */ sw     $v0, %lo(bss_38)($at)
/* 0554 */ lw     $t6, 0xC($s0)
/* 0558 */ addiu  $t0, $zero, 0xF
/* 055C */ addiu  $t1, $zero, 0x2
/* 0560 */ bne    $v1, $t6, .L570
/* 0564 */ addiu  $t2, $zero, 0x1
/* 0568 */ b      .L624
/* 056C */ or     $v0, $s0, $zero
.L570:
/* 0570 */ addiu  $t9, $zero, 0xC
/* 0574 */ sb     $t7, 0x4($s0)
/* 0578 */ sw     $v1, 0xC($s0)
/* 057C */ sb     $t8, 0x5($s0)
/* 0580 */ sb     $t9, 0x8($s0)
/* 0584 */ sb     $t0, 0x6($s0)
/* 0588 */ sb     $t1, 0x7($s0)
/* 058C */ sb     $t2, 0x9($s0)
/* 0590 */ sw     $zero, 0x10($s0)
/* 0594 */ lw     $t9, GOT_bzero($gp)
/* 0598 */ lw     $a0, GOT_bss($gp)
/* 059C */ addiu  $a1, $zero, 0x60
/* 05A0 */ jalr   $t9
/* 05A4 */ addiu  $a0, $a0, %lo(bss_84)
/* 05A8 */ lw     $gp, 0x18($sp)
/* 05AC */ or     $a0, $s0, $zero
/* 05B0 */ lw     $t9, GOT_osEPiLinkHandle($gp)
/* 05B4 */ jalr   $t9
/* 05B8 */ nop
/* 05BC */ lw     $gp, 0x18($sp)
/* 05C0 */ addiu  $a0, $sp, 0x24
/* 05C4 */ addiu  $a1, $sp, 0x20
/* 05C8 */ lw     $t9, GOT_text($gp)
/* 05CC */ addiu  $t9, $t9, %lo(savegameFlashReadId)
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $v0, 0x20($sp)
/* 05DC */ lui    $at, 0xC2
/* 05E0 */ ori    $at, $at, 0x1E
/* 05E4 */ beq    $v0, $at, .L604
/* 05E8 */ lw     $gp, 0x18($sp)
/* 05EC */ lui    $at, 0xC2
/* 05F0 */ ori    $at, $at, 0x1
/* 05F4 */ beq    $v0, $at, .L604
/* 05F8 */ lui    $at, 0xC2
/* 05FC */ bne    $v0, $at, .L614
/* 0600 */ nop
.L604:
/* 0604 */ lw     $at, GOT_bss($gp)
/* 0608 */ addiu  $t3, $zero, 0x40
/* 060C */ b      .L620
/* 0610 */ sw     $t3, %lo(bss_E8)($at)
.L614:
/* 0614 */ lw     $at, GOT_bss($gp)
/* 0618 */ addiu  $t4, $zero, 0x80
/* 061C */ sw     $t4, %lo(bss_E8)($at)
.L620:
/* 0620 */ or     $v0, $s0, $zero
.L624:
/* 0624 */ lw     $ra, 0x1C($sp)
/* 0628 */ lw     $s0, 0x14($sp)
/* 062C */ addiu  $sp, $sp, 0x28
/* 0630 */ jr     $ra
/* 0634 */ nop

# does nothing and is neither exported nor called
glabel savegameEmptyUnused
/* 0638 */ jr     $ra
/* 063C */ nop

# Command 0xD2, then reads the status.
glabel savegameFlashGetStatus
/* 0640 */ lui    $gp, 0x0
/* 0644 */ ori    $gp, $gp, 0x0
/* 0648 */ nop
/* 064C */ addiu  $sp, $sp, -0x28
/* 0650 */ sw     $s0, 0x14($sp)
/* 0654 */ lw     $s0, GOT_bss($gp)
/* 0658 */ sw     $ra, 0x1C($sp)
/* 065C */ sw     $gp, 0x18($sp)
/* 0660 */ sw     $a0, 0x28($sp)
/* 0664 */ addiu  $s0, $s0, %lo(bss_70)
/* 0668 */ lw     $a1, 0xC($s0)
/* 066C */ lw     $t9, GOT_osEPiWriteIo($gp)
/* 0670 */ lui    $at, 0x1
/* 0674 */ or     $t6, $a1, $at
/* 0678 */ or     $a1, $t6, $zero
/* 067C */ or     $a0, $s0, $zero
/* 0680 */ jalr   $t9
/* 0684 */ lui    $a2, 0xD200
/* 0688 */ lw     $gp, 0x18($sp)
/* 068C */ or     $a0, $s0, $zero
/* 0690 */ lw     $a1, 0xC($s0)
/* 0694 */ lw     $t9, GOT_osEPiReadIo($gp)
/* 0698 */ addiu  $a2, $sp, 0x24
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ lw     $gp, 0x18($sp)
/* 06A8 */ lw     $a1, 0xC($s0)
/* 06AC */ lui    $at, 0x1
/* 06B0 */ lw     $t9, GOT_osEPiWriteIo($gp)
/* 06B4 */ or     $t7, $a1, $at
/* 06B8 */ or     $a1, $t7, $zero
/* 06BC */ or     $a0, $s0, $zero
/* 06C0 */ jalr   $t9
/* 06C4 */ lui    $a2, 0xD200
/* 06C8 */ lw     $gp, 0x18($sp)
/* 06CC */ or     $a0, $s0, $zero
/* 06D0 */ lw     $a1, 0xC($s0)
/* 06D4 */ lw     $t9, GOT_osEPiReadIo($gp)
/* 06D8 */ addiu  $a2, $sp, 0x24
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ lw     $t8, 0x24($sp)
/* 06E8 */ lw     $t0, 0x28($sp)
/* 06EC */ lw     $gp, 0x18($sp)
/* 06F0 */ andi   $t9, $t8, 0xFF
/* 06F4 */ sb     $t9, 0x0($t0)
/* 06F8 */ lw     $ra, 0x1C($sp)
/* 06FC */ lw     $s0, 0x14($sp)
/* 0700 */ addiu  $sp, $sp, 0x28
/* 0704 */ jr     $ra
/* 0708 */ nop

# Command 0xE1, then reads the 8 byte number of the chip.
glabel savegameFlashReadId
/* 070C */ lui    $gp, 0x0
/* 0710 */ ori    $gp, $gp, 0x0
/* 0714 */ nop
/* 0718 */ addiu  $sp, $sp, -0x28
/* 071C */ sw     $ra, 0x1C($sp)
/* 0720 */ sw     $gp, 0x18($sp)
/* 0724 */ sw     $a0, 0x28($sp)
/* 0728 */ sw     $a1, 0x2C($sp)
/* 072C */ lw     $t9, GOT_text($gp)
/* 0730 */ addiu  $a0, $sp, 0x27
/* 0734 */ addiu  $t9, $t9, %lo(savegameFlashGetStatus)
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lw     $gp, 0x18($sp)
/* 0744 */ lui    $at, 0x1
/* 0748 */ lui    $a2, 0xE100
/* 074C */ lw     $a0, GOT_bss($gp)
/* 0750 */ lw     $t9, GOT_osEPiWriteIo($gp)
/* 0754 */ addiu  $a0, $a0, %lo(bss_70)
/* 0758 */ lw     $a1, 0xC($a0)
/* 075C */ or     $t6, $a1, $at
/* 0760 */ jalr   $t9
/* 0764 */ or     $a1, $t6, $zero
/* 0768 */ lw     $gp, 0x18($sp)
/* 076C */ addiu  $t8, $zero, 0x8
/* 0770 */ addiu  $a1, $zero, 0x10
/* 0774 */ lw     $a3, GOT_bss($gp)
/* 0778 */ lw     $t7, GOT_bss($gp)
/* 077C */ lw     $a0, GOT_bss($gp)
/* 0780 */ addiu  $a3, $a3, %lo(bss_40)
/* 0784 */ addiu  $t7, $t7, %lo(bss_58)
/* 0788 */ sb     $zero, 0x2($a3)
/* 078C */ sw     $t7, 0x4($a3)
/* 0790 */ lw     $a0, %lo(bss_38)($a0)
/* 0794 */ sw     $zero, 0xC($a3)
/* 0798 */ sw     $t8, 0x10($a3)
/* 079C */ sw     $a0, 0x8($a3)
/* 07A0 */ lw     $t9, GOT_osWritebackDCache($gp)
/* 07A4 */ jalr   $t9
/* 07A8 */ nop
/* 07AC */ lw     $gp, 0x18($sp)
/* 07B0 */ or     $a2, $zero, $zero
/* 07B4 */ lw     $t9, GOT_osEPiStartDma($gp)
/* 07B8 */ lw     $a3, GOT_bss($gp)
/* 07BC */ lw     $a0, GOT_bss($gp)
/* 07C0 */ addiu  $a1, $a3, %lo(bss_40)
/* 07C4 */ jalr   $t9
/* 07C8 */ addiu  $a0, $a0, %lo(bss_70)
/* 07CC */ lw     $gp, 0x18($sp)
/* 07D0 */ or     $a1, $zero, $zero
/* 07D4 */ addiu  $a2, $zero, 0x1
/* 07D8 */ lw     $t9, GOT_osRecvMesg($gp)
/* 07DC */ lw     $a0, GOT_bss($gp)
/* 07E0 */ jalr   $t9
/* 07E4 */ addiu  $a0, $a0, %lo(bss_58)
/* 07E8 */ lw     $gp, 0x18($sp)
/* 07EC */ lw     $t1, 0x28($sp)
/* 07F0 */ lw     $v0, GOT_bss($gp)
/* 07F4 */ addiu  $v0, $v0, %lo(bss_38)
/* 07F8 */ lw     $t9, 0x0($v0)
/* 07FC */ lw     $t0, 0x0($t9)
/* 0800 */ sw     $t0, 0x0($t1)
/* 0804 */ lw     $t2, 0x0($v0)
/* 0808 */ lw     $t4, 0x2C($sp)
/* 080C */ lw     $t3, 0x4($t2)
/* 0810 */ sw     $t3, 0x0($t4)
/* 0814 */ lw     $ra, 0x1C($sp)
/* 0818 */ jr     $ra
/* 081C */ addiu  $sp, $sp, 0x28

# Command 0xD2, then writes 0.
glabel savegameFlashClearStatus
/* 0820 */ lui    $gp, 0x0
/* 0824 */ ori    $gp, $gp, 0x0
/* 0828 */ nop
/* 082C */ lw     $a0, GOT_bss($gp)
/* 0830 */ addiu  $sp, $sp, -0x20
/* 0834 */ sw     $ra, 0x1C($sp)
/* 0838 */ sw     $gp, 0x18($sp)
/* 083C */ addiu  $a0, $a0, %lo(bss_70)
/* 0840 */ lw     $a1, 0xC($a0)
/* 0844 */ lw     $t9, GOT_osEPiWriteIo($gp)
/* 0848 */ lui    $at, 0x1
/* 084C */ or     $t6, $a1, $at
/* 0850 */ or     $a1, $t6, $zero
/* 0854 */ jalr   $t9
/* 0858 */ lui    $a2, 0xD200
/* 085C */ lw     $gp, 0x18($sp)
/* 0860 */ or     $a2, $zero, $zero
/* 0864 */ lw     $a0, GOT_bss($gp)
/* 0868 */ lw     $t9, GOT_osEPiWriteIo($gp)
/* 086C */ addiu  $a0, $a0, %lo(bss_70)
/* 0870 */ jalr   $t9
/* 0874 */ lw     $a1, 0xC($a0)
/* 0878 */ lw     $gp, 0x18($sp)
/* 087C */ lw     $ra, 0x1C($sp)
/* 0880 */ addiu  $sp, $sp, 0x20
/* 0884 */ jr     $ra
/* 0888 */ nop

# Commands 0x4B and 0x78, then waits for the end.
glabel savegameFlashErase
/* 088C */ lui    $gp, 0x0
/* 0890 */ ori    $gp, $gp, 0x0
/* 0894 */ nop
/* 0898 */ addiu  $sp, $sp, -0x30
/* 089C */ sw     $s0, 0x14($sp)
/* 08A0 */ lw     $s0, GOT_bss($gp)
/* 08A4 */ sw     $s1, 0x18($sp)
/* 08A8 */ lui    $s1, 0x1
/* 08AC */ sw     $ra, 0x24($sp)
/* 08B0 */ sw     $gp, 0x20($sp)
/* 08B4 */ sw     $s2, 0x1C($sp)
/* 08B8 */ or     $a3, $a0, $zero
/* 08BC */ addiu  $s0, $s0, %lo(bss_70)
/* 08C0 */ lw     $t9, GOT_osEPiWriteIo($gp)
/* 08C4 */ lw     $t6, 0xC($s0)
/* 08C8 */ lui    $at, 0x4B00
/* 08CC */ or     $a2, $a3, $at
/* 08D0 */ or     $a0, $s0, $zero
/* 08D4 */ jalr   $t9
/* 08D8 */ or     $a1, $t6, $s1
/* 08DC */ lw     $gp, 0x20($sp)
/* 08E0 */ lw     $t7, 0xC($s0)
/* 08E4 */ or     $a0, $s0, $zero
/* 08E8 */ lw     $t9, GOT_osEPiWriteIo($gp)
/* 08EC */ lui    $a2, 0x7800
/* 08F0 */ or     $a1, $t7, $s1
/* 08F4 */ jalr   $t9
/* 08F8 */ nop
/* 08FC */ lw     $gp, 0x20($sp)
/* 0900 */ addiu  $s2, $zero, 0x2
/* 0904 */ addiu  $s1, $sp, 0x2C
.L908:
/* 0908 */ lw     $t9, GOT_osEPiReadIo($gp)
/* 090C */ or     $a0, $s0, $zero
/* 0910 */ lw     $a1, 0xC($s0)
/* 0914 */ jalr   $t9
/* 0918 */ or     $a2, $s1, $zero
/* 091C */ lw     $v1, 0x2C($sp)
/* 0920 */ lw     $gp, 0x20($sp)
/* 0924 */ andi   $t8, $v1, 0x2
/* 0928 */ beq    $s2, $t8, .L908
/* 092C */ nop
/* 0930 */ lw     $t9, GOT_osEPiReadIo($gp)
/* 0934 */ or     $a0, $s0, $zero
/* 0938 */ lw     $a1, 0xC($s0)
/* 093C */ jalr   $t9
/* 0940 */ or     $a2, $s1, $zero
/* 0944 */ lw     $gp, 0x20($sp)
/* 0948 */ lw     $t9, GOT_text($gp)
/* 094C */ addiu  $t9, $t9, %lo(savegameFlashClearStatus)
/* 0950 */ jalr   $t9
/* 0954 */ nop
/* 0958 */ lw     $v1, 0x2C($sp)
/* 095C */ addiu  $a0, $zero, 0x8
/* 0960 */ lw     $gp, 0x20($sp)
/* 0964 */ andi   $v0, $v1, 0xFF
/* 0968 */ beq    $a0, $v0, .L988
/* 096C */ lw     $s0, 0x14($sp)
/* 0970 */ addiu  $at, $zero, 0x48
/* 0974 */ beq    $v0, $at, .L988
/* 0978 */ nop
/* 097C */ andi   $t9, $v1, 0x8
/* 0980 */ bne    $a0, $t9, .L990
/* 0984 */ addiu  $v0, $zero, -0x1
.L988:
/* 0988 */ b      .L990
/* 098C */ or     $v0, $zero, $zero
.L990:
/* 0990 */ lw     $ra, 0x24($sp)
/* 0994 */ lw     $s1, 0x18($sp)
/* 0998 */ lw     $s2, 0x1C($sp)
/* 099C */ jr     $ra
/* 09A0 */ addiu  $sp, $sp, 0x30

# Command 0xB4, then sends 128 bytes.
glabel savegameFlashWriteBuffer
/* 09A4 */ lui    $gp, 0x0
/* 09A8 */ ori    $gp, $gp, 0x0
/* 09AC */ nop
/* 09B0 */ addiu  $sp, $sp, -0x20
/* 09B4 */ sw     $s0, 0x14($sp)
/* 09B8 */ or     $s0, $a0, $zero
/* 09BC */ lw     $a0, GOT_bss($gp)
/* 09C0 */ sw     $ra, 0x1C($sp)
/* 09C4 */ sw     $gp, 0x18($sp)
/* 09C8 */ sw     $a1, 0x24($sp)
/* 09CC */ sw     $a2, 0x28($sp)
/* 09D0 */ sw     $a3, 0x2C($sp)
/* 09D4 */ addiu  $a0, $a0, %lo(bss_70)
/* 09D8 */ lw     $a1, 0xC($a0)
/* 09DC */ lw     $t9, GOT_osEPiWriteIo($gp)
/* 09E0 */ lui    $at, 0x1
/* 09E4 */ or     $t6, $a1, $at
/* 09E8 */ or     $a1, $t6, $zero
/* 09EC */ jalr   $t9
/* 09F0 */ lui    $a2, 0xB400
/* 09F4 */ lw     $t7, 0x24($sp)
/* 09F8 */ lw     $gp, 0x18($sp)
/* 09FC */ addiu  $t0, $zero, 0x80
/* 0A00 */ sb     $t7, 0x2($s0)
/* 0A04 */ lw     $t8, 0x2C($sp)
/* 0A08 */ lw     $a0, GOT_bss($gp)
/* 0A0C */ or     $a1, $s0, $zero
/* 0A10 */ sw     $t8, 0x4($s0)
/* 0A14 */ lw     $t9, 0x28($sp)
/* 0A18 */ sw     $zero, 0xC($s0)
/* 0A1C */ sw     $t0, 0x10($s0)
/* 0A20 */ sw     $t9, 0x8($s0)
/* 0A24 */ lw     $t9, GOT_osEPiStartDma($gp)
/* 0A28 */ addiu  $a2, $zero, 0x1
/* 0A2C */ addiu  $a0, $a0, %lo(bss_70)
/* 0A30 */ jalr   $t9
/* 0A34 */ nop
/* 0A38 */ lw     $gp, 0x18($sp)
/* 0A3C */ lw     $ra, 0x1C($sp)
/* 0A40 */ lw     $s0, 0x14($sp)
/* 0A44 */ addiu  $sp, $sp, 0x20
/* 0A48 */ jr     $ra
/* 0A4C */ nop

# Command 0xA5 with the page, then waits for the end.
glabel savegameFlashWritePage
/* 0A50 */ lui    $gp, 0x0
/* 0A54 */ ori    $gp, $gp, 0x0
/* 0A58 */ nop
/* 0A5C */ addiu  $sp, $sp, -0x30
/* 0A60 */ sw     $s0, 0x14($sp)
/* 0A64 */ lw     $s0, GOT_bss($gp)
/* 0A68 */ sw     $ra, 0x24($sp)
/* 0A6C */ sw     $gp, 0x20($sp)
/* 0A70 */ sw     $s2, 0x1C($sp)
/* 0A74 */ sw     $s1, 0x18($sp)
/* 0A78 */ or     $a3, $a0, $zero
/* 0A7C */ addiu  $s0, $s0, %lo(bss_70)
/* 0A80 */ lw     $a1, 0xC($s0)
/* 0A84 */ lw     $t9, GOT_osEPiWriteIo($gp)
/* 0A88 */ lui    $at, 0x1
/* 0A8C */ or     $t6, $a1, $at
/* 0A90 */ lui    $at, 0xA500
/* 0A94 */ or     $a2, $a3, $at
/* 0A98 */ or     $a1, $t6, $zero
/* 0A9C */ jalr   $t9
/* 0AA0 */ or     $a0, $s0, $zero
/* 0AA4 */ lw     $gp, 0x20($sp)
/* 0AA8 */ addiu  $s2, $zero, 0x1
/* 0AAC */ addiu  $s1, $sp, 0x2C
.LAB0:
/* 0AB0 */ lw     $t9, GOT_osEPiReadIo($gp)
/* 0AB4 */ or     $a0, $s0, $zero
/* 0AB8 */ lw     $a1, 0xC($s0)
/* 0ABC */ jalr   $t9
/* 0AC0 */ or     $a2, $s1, $zero
/* 0AC4 */ lw     $v1, 0x2C($sp)
/* 0AC8 */ lw     $gp, 0x20($sp)
/* 0ACC */ andi   $t7, $v1, 0x1
/* 0AD0 */ beq    $s2, $t7, .LAB0
/* 0AD4 */ nop
/* 0AD8 */ lw     $t9, GOT_osEPiReadIo($gp)
/* 0ADC */ or     $a0, $s0, $zero
/* 0AE0 */ lw     $a1, 0xC($s0)
/* 0AE4 */ jalr   $t9
/* 0AE8 */ or     $a2, $s1, $zero
/* 0AEC */ lw     $gp, 0x20($sp)
/* 0AF0 */ lw     $t9, GOT_text($gp)
/* 0AF4 */ addiu  $t9, $t9, %lo(savegameFlashClearStatus)
/* 0AF8 */ jalr   $t9
/* 0AFC */ nop
/* 0B00 */ lw     $v1, 0x2C($sp)
/* 0B04 */ addiu  $a0, $zero, 0x4
/* 0B08 */ lw     $gp, 0x20($sp)
/* 0B0C */ andi   $v0, $v1, 0xFF
/* 0B10 */ beq    $a0, $v0, .LB2C
/* 0B14 */ lw     $s0, 0x14($sp)
/* 0B18 */ addiu  $at, $zero, 0x44
/* 0B1C */ beq    $v0, $at, .LB2C
/* 0B20 */ andi   $t8, $v1, 0x4
/* 0B24 */ bne    $a0, $t8, .LB34
/* 0B28 */ addiu  $v0, $zero, -0x1
.LB2C:
/* 0B2C */ b      .LB34
/* 0B30 */ or     $v0, $zero, $zero
.LB34:
/* 0B34 */ lw     $ra, 0x24($sp)
/* 0B38 */ lw     $s1, 0x18($sp)
/* 0B3C */ lw     $s2, 0x1C($sp)
/* 0B40 */ jr     $ra
/* 0B44 */ addiu  $sp, $sp, 0x30

# Command 0xF0, then reads pages.
glabel savegameFlashRead
/* 0B48 */ lui    $gp, 0x0
/* 0B4C */ ori    $gp, $gp, 0x0
/* 0B50 */ nop
/* 0B54 */ addiu  $sp, $sp, -0x28
/* 0B58 */ sw     $s0, 0x14($sp)
/* 0B5C */ or     $s0, $a0, $zero
/* 0B60 */ lw     $a0, GOT_bss($gp)
/* 0B64 */ sw     $ra, 0x1C($sp)
/* 0B68 */ sw     $gp, 0x18($sp)
/* 0B6C */ sw     $a1, 0x2C($sp)
/* 0B70 */ sw     $a2, 0x30($sp)
/* 0B74 */ sw     $a3, 0x34($sp)
/* 0B78 */ addiu  $a0, $a0, %lo(bss_70)
/* 0B7C */ lw     $a1, 0xC($a0)
/* 0B80 */ lw     $t9, GOT_osEPiWriteIo($gp)
/* 0B84 */ lui    $at, 0x1
/* 0B88 */ or     $t6, $a1, $at
/* 0B8C */ or     $a1, $t6, $zero
/* 0B90 */ jalr   $t9
/* 0B94 */ lui    $a2, 0xF000
/* 0B98 */ lw     $gp, 0x18($sp)
/* 0B9C */ addiu  $a2, $sp, 0x20
/* 0BA0 */ lw     $a0, GOT_bss($gp)
/* 0BA4 */ lw     $t9, GOT_osEPiReadIo($gp)
/* 0BA8 */ addiu  $a0, $a0, %lo(bss_70)
/* 0BAC */ jalr   $t9
/* 0BB0 */ lw     $a1, 0xC($a0)
/* 0BB4 */ lw     $t7, 0x2C($sp)
/* 0BB8 */ lw     $gp, 0x18($sp)
/* 0BBC */ or     $a1, $s0, $zero
/* 0BC0 */ sb     $t7, 0x2($s0)
/* 0BC4 */ lw     $t8, 0x3C($sp)
/* 0BC8 */ lw     $t1, GOT_bss($gp)
/* 0BCC */ lw     $a0, GOT_bss($gp)
/* 0BD0 */ sw     $t8, 0x4($s0)
/* 0BD4 */ lw     $t9, 0x34($sp)
/* 0BD8 */ or     $a2, $zero, $zero
/* 0BDC */ addiu  $a0, $a0, %lo(bss_70)
/* 0BE0 */ sw     $t9, 0x8($s0)
/* 0BE4 */ lw     $t0, 0x30($sp)
/* 0BE8 */ lw     $t1, %lo(bss_E8)($t1)
/* 0BEC */ multu  $t0, $t1
/* 0BF0 */ mflo   $t2
/* 0BF4 */ sw     $t2, 0xC($s0)
/* 0BF8 */ lw     $t3, 0x38($sp)
/* 0BFC */ sll    $t4, $t3, 7
/* 0C00 */ sw     $t4, 0x10($s0)
/* 0C04 */ lw     $t9, GOT_osEPiStartDma($gp)
/* 0C08 */ jalr   $t9
/* 0C0C */ nop
/* 0C10 */ lw     $gp, 0x18($sp)
/* 0C14 */ lw     $ra, 0x1C($sp)
/* 0C18 */ lw     $s0, 0x14($sp)
/* 0C1C */ addiu  $sp, $sp, 0x28
/* 0C20 */ jr     $ra
/* 0C24 */ nop
/* 0C28 */ nop
/* 0C2C */ nop

dll_rodata
ro_0:
    .asciz "Savegame size in pages: %d %d\n"
    .balign 4
    .asciz "flashLoadGame: dest=%x slotno=%d size=%d\n"
    .balign 4
    .asciz "Error reading from flash\n"
    .balign 4
    .asciz "Flash checksum passed:\n"
    .balign 4
    .asciz "\tloaded:     XOR %x %x "
    .balign 4
    .asciz "SUM %x %x\n"
    .balign 4
    .asciz "\tcalculated: XOR %x %x "
    .balign 4
    .asciz "SUM %x %x\n"
    .balign 4
    .asciz "Flash checksum failed:\n"
    .balign 4
    .asciz "\tloaded:     XOR %x %x "
    .balign 4
    .asciz "SUM %x %x\n"
    .balign 4
    .asciz "\tcalculated: XOR %x %x "
    .balign 4
    .asciz "SUM %x %x\n"
    .balign 4
    .asciz "Error in loading game number:%d\n"
    .balign 4
    .asciz "flashSaveGame: slotno %d\n"
    .balign 4
    .asciz "Error erasing flash sector\n"
    .balign 4
    .asciz "Error writing to flash write buffer\n"
    .balign 4
    .asciz "Error writing to flash\n"
    .balign 4
    .asciz "Flash saved worked: %d\n"
    .balign 4
    .asciz "Checksum: XOR %x %x, "
    .balign 4
    .asciz "SUM %x %x\n"
    .balign 4
    .word 0x0A000000
    .asciz "Flash checksum was zero!, it is possible (about a million to one), but it's more likely that your flash is bust\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x18
bss_20: .space 0x18
bss_38: .space 0x8
bss_40: .space 0x18
bss_58: .space 0x18
bss_70: .space 0x14
bss_84: .space 0x60
bss_E4: .space 0x4
bss_E8: .space 0x8
