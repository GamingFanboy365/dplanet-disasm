.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* volume of a channel */
glabel n_alSeqpGetChlVol
    /* 67E80 80067280 30A500FF */  andi       $a1, $a1, 0xFF
    /* 67E84 80067284 8C8E0060 */  lw         $t6, 0x60($a0)
    /* 67E88 80067288 00057900 */  sll        $t7, $a1, 4
    /* 67E8C 8006728C 01E57823 */  subu       $t7, $t7, $a1
    /* 67E90 80067290 000F7880 */  sll        $t7, $t7, 2
    /* 67E94 80067294 01CFC021 */  addu       $t8, $t6, $t7
    /* 67E98 80067298 03E00008 */  jr         $ra
    /* 67E9C 8006729C 93020009 */   lbu       $v0, 0x9($t8)
endlabel n_alSeqpGetChlVol

/* nothing but a return */
glabel n_alSeqpEmpty72A0
    /* 67EA0 800672A0 03E00008 */  jr         $ra
    /* 67EA4 800672A4 00000000 */   nop
    /* 67EA8 800672A8 03E00008 */  jr         $ra
    /* 67EAC 800672AC 00000000 */   nop
endlabel n_alSeqpEmpty72A0

/* libultra audio: posts controller 7 (volume) for a channel. */
glabel n_alSeqpSetChlVol
    /* 67EB0 800672B0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 67EB4 800672B4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 67EB8 800672B8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 67EBC 800672BC AFA5002C */  sw         $a1, 0x2C($sp)
    /* 67EC0 800672C0 AFA60030 */  sw         $a2, 0x30($sp)
    /* 67EC4 800672C4 240E0002 */  addiu      $t6, $zero, 0x2
    /* 67EC8 800672C8 A7AE0018 */  sh         $t6, 0x18($sp)
    /* 67ECC 800672CC AFA0001C */  sw         $zero, 0x1C($sp)
    /* 67ED0 800672D0 93AF002F */  lbu        $t7, 0x2F($sp)
    /* 67ED4 800672D4 35F800B0 */  ori        $t8, $t7, 0xB0
    /* 67ED8 800672D8 A3B80020 */  sb         $t8, 0x20($sp)
    /* 67EDC 800672DC 24190007 */  addiu      $t9, $zero, 0x7
    /* 67EE0 800672E0 A3B90021 */  sb         $t9, 0x21($sp)
    /* 67EE4 800672E4 93A80033 */  lbu        $t0, 0x33($sp)
    /* 67EE8 800672E8 A3A80022 */  sb         $t0, 0x22($sp)
    /* 67EEC 800672EC 8FA40028 */  lw         $a0, 0x28($sp)
    /* 67EF0 800672F0 27A50018 */  addiu      $a1, $sp, 0x18
    /* 67EF4 800672F4 00003025 */  or         $a2, $zero, $zero
    /* 67EF8 800672F8 00003825 */  or         $a3, $zero, $zero
    /* 67EFC 800672FC 0C01AE9C */  jal        n_alEvtqPostEvent
    /* 67F00 80067300 24840048 */   addiu     $a0, $a0, 0x48
    /* 67F04 80067304 10000001 */  b          .L8006730C
    /* 67F08 80067308 00000000 */   nop
  .L8006730C:
    /* 67F0C 8006730C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67F10 80067310 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 67F14 80067314 03E00008 */  jr         $ra
    /* 67F18 80067318 00000000 */   nop
endlabel n_alSeqpSetChlVol
    /* 67F1C 8006731C 00000000 */  nop
