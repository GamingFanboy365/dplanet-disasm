.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* pan of a channel */
glabel n_alSeqpGetChlPan
    /* 67D80 80067180 30A500FF */  andi       $a1, $a1, 0xFF
    /* 67D84 80067184 8C8E0060 */  lw         $t6, 0x60($a0)
    /* 67D88 80067188 00057900 */  sll        $t7, $a1, 4
    /* 67D8C 8006718C 01E57823 */  subu       $t7, $t7, $a1
    /* 67D90 80067190 000F7880 */  sll        $t7, $t7, 2
    /* 67D94 80067194 01CFC021 */  addu       $t8, $t6, $t7
    /* 67D98 80067198 03E00008 */  jr         $ra
    /* 67D9C 8006719C 93020007 */   lbu       $v0, 0x7($t8)
endlabel n_alSeqpGetChlPan

/* nothing but a return */
glabel n_alSeqpEmpty71A0
    /* 67DA0 800671A0 03E00008 */  jr         $ra
    /* 67DA4 800671A4 00000000 */   nop
    /* 67DA8 800671A8 03E00008 */  jr         $ra
    /* 67DAC 800671AC 00000000 */   nop
endlabel n_alSeqpEmpty71A0

/* libultra audio: posts controller 10 (pan) for a channel. */
glabel n_alSeqpSetChlPan
    /* 67DB0 800671B0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 67DB4 800671B4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 67DB8 800671B8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 67DBC 800671BC AFA5002C */  sw         $a1, 0x2C($sp)
    /* 67DC0 800671C0 AFA60030 */  sw         $a2, 0x30($sp)
    /* 67DC4 800671C4 240E0002 */  addiu      $t6, $zero, 0x2
    /* 67DC8 800671C8 A7AE0018 */  sh         $t6, 0x18($sp)
    /* 67DCC 800671CC AFA0001C */  sw         $zero, 0x1C($sp)
    /* 67DD0 800671D0 93AF002F */  lbu        $t7, 0x2F($sp)
    /* 67DD4 800671D4 35F800B0 */  ori        $t8, $t7, 0xB0
    /* 67DD8 800671D8 A3B80020 */  sb         $t8, 0x20($sp)
    /* 67DDC 800671DC 2419000A */  addiu      $t9, $zero, 0xA
    /* 67DE0 800671E0 A3B90021 */  sb         $t9, 0x21($sp)
    /* 67DE4 800671E4 93A80033 */  lbu        $t0, 0x33($sp)
    /* 67DE8 800671E8 A3A80022 */  sb         $t0, 0x22($sp)
    /* 67DEC 800671EC 8FA40028 */  lw         $a0, 0x28($sp)
    /* 67DF0 800671F0 27A50018 */  addiu      $a1, $sp, 0x18
    /* 67DF4 800671F4 00003025 */  or         $a2, $zero, $zero
    /* 67DF8 800671F8 00003825 */  or         $a3, $zero, $zero
    /* 67DFC 800671FC 0C01AE9C */  jal        n_alEvtqPostEvent
    /* 67E00 80067200 24840048 */   addiu     $a0, $a0, 0x48
    /* 67E04 80067204 10000001 */  b          .L8006720C
    /* 67E08 80067208 00000000 */   nop
  .L8006720C:
    /* 67E0C 8006720C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67E10 80067210 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 67E14 80067214 03E00008 */  jr         $ra
    /* 67E18 80067218 00000000 */   nop
endlabel n_alSeqpSetChlPan

/* posts event 26 with a channel and a float; no caller */
glabel n_alSeqpSendEvent26
    /* 67E1C 8006721C 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 67E20 80067220 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 67E24 80067224 AFA40028 */  sw         $a0, 0x28($sp)
    /* 67E28 80067228 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 67E2C 8006722C AFA60030 */  sw         $a2, 0x30($sp)
    /* 67E30 80067230 240E001A */  addiu      $t6, $zero, 0x1A
    /* 67E34 80067234 A7AE0018 */  sh         $t6, 0x18($sp)
    /* 67E38 80067238 93AF002F */  lbu        $t7, 0x2F($sp)
    /* 67E3C 8006723C A3AF001C */  sb         $t7, 0x1C($sp)
    /* 67E40 80067240 C7A40030 */  lwc1       $f4, 0x30($sp)
    /* 67E44 80067244 E7A40020 */  swc1       $f4, 0x20($sp)
    /* 67E48 80067248 8FA40028 */  lw         $a0, 0x28($sp)
    /* 67E4C 8006724C 27A50018 */  addiu      $a1, $sp, 0x18
    /* 67E50 80067250 00003025 */  or         $a2, $zero, $zero
    /* 67E54 80067254 00003825 */  or         $a3, $zero, $zero
    /* 67E58 80067258 0C01AE9C */  jal        n_alEvtqPostEvent
    /* 67E5C 8006725C 24840048 */   addiu     $a0, $a0, 0x48
    /* 67E60 80067260 10000001 */  b          .L80067268
    /* 67E64 80067264 00000000 */   nop
  .L80067268:
    /* 67E68 80067268 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67E6C 8006726C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 67E70 80067270 03E00008 */  jr         $ra
    /* 67E74 80067274 00000000 */   nop
endlabel n_alSeqpSendEvent26
    /* 67E78 80067278 00000000 */  nop
    /* 67E7C 8006727C 00000000 */  nop
