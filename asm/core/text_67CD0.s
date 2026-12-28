.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: posts the tempo meta event (0xFF 0x51). */
glabel n_alSeqpSetTempo
    /* 67CD0 800670D0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 67CD4 800670D4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 67CD8 800670D8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 67CDC 800670DC AFA5002C */  sw         $a1, 0x2C($sp)
    /* 67CE0 800670E0 240E0007 */  addiu      $t6, $zero, 0x7
    /* 67CE4 800670E4 A7AE0018 */  sh         $t6, 0x18($sp)
    /* 67CE8 800670E8 240F00FF */  addiu      $t7, $zero, 0xFF
    /* 67CEC 800670EC A3AF0020 */  sb         $t7, 0x20($sp)
    /* 67CF0 800670F0 24180051 */  addiu      $t8, $zero, 0x51
    /* 67CF4 800670F4 A3B80021 */  sb         $t8, 0x21($sp)
    /* 67CF8 800670F8 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 67CFC 800670FC 3C0100FF */  lui        $at, (0xFF0000 >> 16)
    /* 67D00 80067100 03214024 */  and        $t0, $t9, $at
    /* 67D04 80067104 00084C03 */  sra        $t1, $t0, 16
    /* 67D08 80067108 A3A90023 */  sb         $t1, 0x23($sp)
    /* 67D0C 8006710C 8FAA002C */  lw         $t2, 0x2C($sp)
    /* 67D10 80067110 314BFF00 */  andi       $t3, $t2, 0xFF00
    /* 67D14 80067114 000B6203 */  sra        $t4, $t3, 8
    /* 67D18 80067118 A3AC0024 */  sb         $t4, 0x24($sp)
    /* 67D1C 8006711C 8FAD002C */  lw         $t5, 0x2C($sp)
    /* 67D20 80067120 31AE00FF */  andi       $t6, $t5, 0xFF
    /* 67D24 80067124 A3AE0025 */  sb         $t6, 0x25($sp)
    /* 67D28 80067128 8FA40028 */  lw         $a0, 0x28($sp)
    /* 67D2C 8006712C 27A50018 */  addiu      $a1, $sp, 0x18
    /* 67D30 80067130 00003025 */  or         $a2, $zero, $zero
    /* 67D34 80067134 00003825 */  or         $a3, $zero, $zero
    /* 67D38 80067138 0C01AE9C */  jal        n_alEvtqPostEvent
    /* 67D3C 8006713C 24840048 */   addiu     $a0, $a0, 0x48
    /* 67D40 80067140 10000001 */  b          .L80067148
    /* 67D44 80067144 00000000 */   nop
  .L80067148:
    /* 67D48 80067148 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67D4C 8006714C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 67D50 80067150 03E00008 */  jr         $ra
    /* 67D54 80067154 00000000 */   nop
endlabel n_alSeqpSetTempo
    /* 67D58 80067158 00000000 */  nop
    /* 67D5C 8006715C 00000000 */  nop
