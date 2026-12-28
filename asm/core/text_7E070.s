.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osSetEventMesg
    /* 7E070 8007D470 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7E074 8007D474 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7E078 8007D478 AFA40028 */  sw         $a0, 0x28($sp)
    /* 7E07C 8007D47C AFA5002C */  sw         $a1, 0x2C($sp)
    /* 7E080 8007D480 AFA60030 */  sw         $a2, 0x30($sp)
    /* 7E084 8007D484 0C01FE90 */  jal        __osDisableInt
    /* 7E088 8007D488 AFB00018 */   sw        $s0, 0x18($sp)
    /* 7E08C 8007D48C 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 7E090 8007D490 3C18800D */  lui        $t8, %hi(D_800CD330)
    /* 7E094 8007D494 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 7E098 8007D498 2718D330 */  addiu      $t8, $t8, %lo(D_800CD330)
    /* 7E09C 8007D49C 000E78C0 */  sll        $t7, $t6, 3
    /* 7E0A0 8007D4A0 01F8C821 */  addu       $t9, $t7, $t8
    /* 7E0A4 8007D4A4 AFB90020 */  sw         $t9, 0x20($sp)
    /* 7E0A8 8007D4A8 AF280000 */  sw         $t0, 0x0($t9)
    /* 7E0AC 8007D4AC 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 7E0B0 8007D4B0 8FA90030 */  lw         $t1, 0x30($sp)
    /* 7E0B4 8007D4B4 2401000E */  addiu      $at, $zero, 0xE
    /* 7E0B8 8007D4B8 00408025 */  or         $s0, $v0, $zero
    /* 7E0BC 8007D4BC AD490004 */  sw         $t1, 0x4($t2)
    /* 7E0C0 8007D4C0 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 7E0C4 8007D4C4 15610010 */  bne        $t3, $at, .L8007D508
    /* 7E0C8 8007D4C8 00000000 */   nop
    /* 7E0CC 8007D4CC 3C0C8009 */  lui        $t4, %hi(D_80096C4C)
    /* 7E0D0 8007D4D0 8D8C6C4C */  lw         $t4, %lo(D_80096C4C)($t4)
    /* 7E0D4 8007D4D4 11800009 */  beqz       $t4, .L8007D4FC
    /* 7E0D8 8007D4D8 00000000 */   nop
    /* 7E0DC 8007D4DC 3C0D8009 */  lui        $t5, %hi(D_80096C60)
    /* 7E0E0 8007D4E0 8DAD6C60 */  lw         $t5, %lo(D_80096C60)($t5)
    /* 7E0E4 8007D4E4 15A00005 */  bnez       $t5, .L8007D4FC
    /* 7E0E8 8007D4E8 00000000 */   nop
    /* 7E0EC 8007D4EC 8FA4002C */  lw         $a0, 0x2C($sp)
    /* 7E0F0 8007D4F0 8FA50030 */  lw         $a1, 0x30($sp)
    /* 7E0F4 8007D4F4 0C01F46C */  jal        osSendMesg
    /* 7E0F8 8007D4F8 00003025 */   or        $a2, $zero, $zero
  .L8007D4FC:
    /* 7E0FC 8007D4FC 240E0001 */  addiu      $t6, $zero, 0x1
    /* 7E100 8007D500 3C018009 */  lui        $at, %hi(D_80096C60)
    /* 7E104 8007D504 AC2E6C60 */  sw         $t6, %lo(D_80096C60)($at)
  .L8007D508:
    /* 7E108 8007D508 0C01FEAC */  jal        __osRestoreInt
    /* 7E10C 8007D50C 02002025 */   or        $a0, $s0, $zero
    /* 7E110 8007D510 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7E114 8007D514 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7E118 8007D518 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 7E11C 8007D51C 03E00008 */  jr         $ra
    /* 7E120 8007D520 00000000 */   nop
endlabel osSetEventMesg
    /* 7E124 8007D524 00000000 */  nop
    /* 7E128 8007D528 00000000 */  nop
    /* 7E12C 8007D52C 00000000 */  nop
