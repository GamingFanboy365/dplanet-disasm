.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Sets all channels to on with full fade values. */
glabel n_alCSPClearMasks
    /* 7A0B0 800794B0 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7A0B4 800794B4 340EFFFF */  ori        $t6, $zero, 0xFFFF
    /* 7A0B8 800794B8 A48E0030 */  sh         $t6, 0x30($a0)
    /* 7A0BC 800794BC AFA00004 */  sw         $zero, 0x4($sp)
    /* 7A0C0 800794C0 908F0034 */  lbu        $t7, 0x34($a0)
    /* 7A0C4 800794C4 19E00018 */  blez       $t7, .L80079528
    /* 7A0C8 800794C8 00000000 */   nop
  .L800794CC:
    /* 7A0CC 800794CC 8FA80004 */  lw         $t0, 0x4($sp)
    /* 7A0D0 800794D0 8C990060 */  lw         $t9, 0x60($a0)
    /* 7A0D4 800794D4 241800FF */  addiu      $t8, $zero, 0xFF
    /* 7A0D8 800794D8 00084900 */  sll        $t1, $t0, 4
    /* 7A0DC 800794DC 01284823 */  subu       $t1, $t1, $t0
    /* 7A0E0 800794E0 00094880 */  sll        $t1, $t1, 2
    /* 7A0E4 800794E4 03295021 */  addu       $t2, $t9, $t1
    /* 7A0E8 800794E8 A158000E */  sb         $t8, 0xE($t2)
    /* 7A0EC 800794EC 8FAD0004 */  lw         $t5, 0x4($sp)
    /* 7A0F0 800794F0 8C8C0060 */  lw         $t4, 0x60($a0)
    /* 7A0F4 800794F4 240B00FF */  addiu      $t3, $zero, 0xFF
    /* 7A0F8 800794F8 000D7100 */  sll        $t6, $t5, 4
    /* 7A0FC 800794FC 01CD7023 */  subu       $t6, $t6, $t5
    /* 7A100 80079500 000E7080 */  sll        $t6, $t6, 2
    /* 7A104 80079504 018E7821 */  addu       $t7, $t4, $t6
    /* 7A108 80079508 A1EB000D */  sb         $t3, 0xD($t7)
    /* 7A10C 8007950C 8FA80004 */  lw         $t0, 0x4($sp)
    /* 7A110 80079510 25190001 */  addiu      $t9, $t0, 0x1
    /* 7A114 80079514 AFB90004 */  sw         $t9, 0x4($sp)
    /* 7A118 80079518 90890034 */  lbu        $t1, 0x34($a0)
    /* 7A11C 8007951C 0329082A */  slt        $at, $t9, $t1
    /* 7A120 80079520 1420FFEA */  bnez       $at, .L800794CC
    /* 7A124 80079524 00000000 */   nop
  .L80079528:
    /* 7A128 80079528 10000001 */  b          .L80079530
    /* 7A12C 8007952C 00000000 */   nop
  .L80079530:
    /* 7A130 80079530 03E00008 */  jr         $ra
    /* 7A134 80079534 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel n_alCSPClearMasks

/* sends controller 0xFC with 0 to a channel */
glabel n_alCSPChlOff
    /* 7A138 80079538 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7A13C 8007953C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7A140 80079540 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7A144 80079544 AFA50024 */  sw         $a1, 0x24($sp)
    /* 7A148 80079548 8FA60024 */  lw         $a2, 0x24($sp)
    /* 7A14C 8007954C 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7A150 80079550 00002825 */  or         $a1, $zero, $zero
    /* 7A154 80079554 240700FC */  addiu      $a3, $zero, 0xFC
    /* 7A158 80079558 AFA00010 */  sw         $zero, 0x10($sp)
    /* 7A15C 8007955C 0C01F094 */  jal        n_alCSPSendController
    /* 7A160 80079560 34C600B0 */   ori       $a2, $a2, 0xB0
    /* 7A164 80079564 10000001 */  b          .L8007956C
    /* 7A168 80079568 00000000 */   nop
  .L8007956C:
    /* 7A16C 8007956C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7A170 80079570 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7A174 80079574 03E00008 */  jr         $ra
    /* 7A178 80079578 00000000 */   nop
endlabel n_alCSPChlOff

/* Sets a channel's bit in the mask and posts controller 0xFC. */
glabel n_alCSPChlOn
    /* 7A17C 8007957C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7A180 80079580 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7A184 80079584 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7A188 80079588 AFA50024 */  sw         $a1, 0x24($sp)
    /* 7A18C 8007958C 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 7A190 80079590 8FB80024 */  lw         $t8, 0x24($sp)
    /* 7A194 80079594 24190001 */  addiu      $t9, $zero, 0x1
    /* 7A198 80079598 95CF0030 */  lhu        $t7, 0x30($t6)
    /* 7A19C 8007959C 03194004 */  sllv       $t0, $t9, $t8
    /* 7A1A0 800795A0 01E84825 */  or         $t1, $t7, $t0
    /* 7A1A4 800795A4 A5C90030 */  sh         $t1, 0x30($t6)
    /* 7A1A8 800795A8 8FA60024 */  lw         $a2, 0x24($sp)
    /* 7A1AC 800795AC 240A00FF */  addiu      $t2, $zero, 0xFF
    /* 7A1B0 800795B0 AFAA0010 */  sw         $t2, 0x10($sp)
    /* 7A1B4 800795B4 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7A1B8 800795B8 00002825 */  or         $a1, $zero, $zero
    /* 7A1BC 800795BC 240700FC */  addiu      $a3, $zero, 0xFC
    /* 7A1C0 800795C0 0C01F094 */  jal        n_alCSPSendController
    /* 7A1C4 800795C4 34C600B0 */   ori       $a2, $a2, 0xB0
    /* 7A1C8 800795C8 10000001 */  b          .L800795D0
    /* 7A1CC 800795CC 00000000 */   nop
  .L800795D0:
    /* 7A1D0 800795D0 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7A1D4 800795D4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7A1D8 800795D8 03E00008 */  jr         $ra
    /* 7A1DC 800795DC 00000000 */   nop
endlabel n_alCSPChlOn

/* sends controllers 0xFD (speed) and 0xFF (target) to a channel */
glabel n_alCSPFadeChl
    /* 7A1E0 800795E0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7A1E4 800795E4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7A1E8 800795E8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7A1EC 800795EC AFA50024 */  sw         $a1, 0x24($sp)
    /* 7A1F0 800795F0 AFA60028 */  sw         $a2, 0x28($sp)
    /* 7A1F4 800795F4 AFA7002C */  sw         $a3, 0x2C($sp)
    /* 7A1F8 800795F8 8FA60024 */  lw         $a2, 0x24($sp)
    /* 7A1FC 800795FC 93AE002F */  lbu        $t6, 0x2F($sp)
    /* 7A200 80079600 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7A204 80079604 00002825 */  or         $a1, $zero, $zero
    /* 7A208 80079608 240700FD */  addiu      $a3, $zero, 0xFD
    /* 7A20C 8007960C 34C600B0 */  ori        $a2, $a2, 0xB0
    /* 7A210 80079610 0C01F094 */  jal        n_alCSPSendController
    /* 7A214 80079614 AFAE0010 */   sw        $t6, 0x10($sp)
    /* 7A218 80079618 8FA60024 */  lw         $a2, 0x24($sp)
    /* 7A21C 8007961C 93AF002B */  lbu        $t7, 0x2B($sp)
    /* 7A220 80079620 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7A224 80079624 00002825 */  or         $a1, $zero, $zero
    /* 7A228 80079628 240700FF */  addiu      $a3, $zero, 0xFF
    /* 7A22C 8007962C 34C600B0 */  ori        $a2, $a2, 0xB0
    /* 7A230 80079630 0C01F094 */  jal        n_alCSPSendController
    /* 7A234 80079634 AFAF0010 */   sw        $t7, 0x10($sp)
    /* 7A238 80079638 10000001 */  b          .L80079640
    /* 7A23C 8007963C 00000000 */   nop
  .L80079640:
    /* 7A240 80079640 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7A244 80079644 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7A248 80079648 03E00008 */  jr         $ra
    /* 7A24C 8007964C 00000000 */   nop
endlabel n_alCSPFadeChl

/* sends controller 0x41, the top bit of the effect share */
glabel n_alCSPSetChlFXBit
    /* 7A250 80079650 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7A254 80079654 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7A258 80079658 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7A25C 8007965C AFA50024 */  sw         $a1, 0x24($sp)
    /* 7A260 80079660 AFA60028 */  sw         $a2, 0x28($sp)
    /* 7A264 80079664 8FA60024 */  lw         $a2, 0x24($sp)
    /* 7A268 80079668 93AE002B */  lbu        $t6, 0x2B($sp)
    /* 7A26C 8007966C 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7A270 80079670 00002825 */  or         $a1, $zero, $zero
    /* 7A274 80079674 24070041 */  addiu      $a3, $zero, 0x41
    /* 7A278 80079678 34C600B0 */  ori        $a2, $a2, 0xB0
    /* 7A27C 8007967C 0C01F094 */  jal        n_alCSPSendController
    /* 7A280 80079680 AFAE0010 */   sw        $t6, 0x10($sp)
    /* 7A284 80079684 10000001 */  b          .L8007968C
    /* 7A288 80079688 00000000 */   nop
  .L8007968C:
    /* 7A28C 8007968C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7A290 80079690 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7A294 80079694 03E00008 */  jr         $ra
    /* 7A298 80079698 00000000 */   nop
endlabel n_alCSPSetChlFXBit

/* sends controller 0xFC with a value to a channel */
glabel n_alCSPSetChlLevel
    /* 7A29C 8007969C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7A2A0 800796A0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7A2A4 800796A4 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7A2A8 800796A8 AFA50024 */  sw         $a1, 0x24($sp)
    /* 7A2AC 800796AC AFA60028 */  sw         $a2, 0x28($sp)
    /* 7A2B0 800796B0 8FA60024 */  lw         $a2, 0x24($sp)
    /* 7A2B4 800796B4 93AE002B */  lbu        $t6, 0x2B($sp)
    /* 7A2B8 800796B8 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7A2BC 800796BC 00002825 */  or         $a1, $zero, $zero
    /* 7A2C0 800796C0 240700FC */  addiu      $a3, $zero, 0xFC
    /* 7A2C4 800796C4 34C600B0 */  ori        $a2, $a2, 0xB0
    /* 7A2C8 800796C8 0C01F094 */  jal        n_alCSPSendController
    /* 7A2CC 800796CC AFAE0010 */   sw        $t6, 0x10($sp)
    /* 7A2D0 800796D0 10000001 */  b          .L800796D8
    /* 7A2D4 800796D4 00000000 */   nop
  .L800796D8:
    /* 7A2D8 800796D8 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7A2DC 800796DC 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7A2E0 800796E0 03E00008 */  jr         $ra
    /* 7A2E4 800796E4 00000000 */   nop
endlabel n_alCSPSetChlLevel
    /* 7A2E8 800796E8 00000000 */  nop
    /* 7A2EC 800796EC 00000000 */  nop
