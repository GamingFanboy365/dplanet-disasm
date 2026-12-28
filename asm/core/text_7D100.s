.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel bcopy
    /* 7D100 8007C500 10C0001A */  beqz       $a2, .L8007C56C
    /* 7D104 8007C504 00A03825 */   or        $a3, $a1, $zero
    /* 7D108 8007C508 10850018 */  beq        $a0, $a1, .L8007C56C
    /* 7D10C 8007C50C 00A4082A */   slt       $at, $a1, $a0
    /* 7D110 8007C510 54200008 */  bnel       $at, $zero, .L8007C534
    /* 7D114 8007C514 28C10010 */   slti      $at, $a2, 0x10
    /* 7D118 8007C518 00861020 */  add        $v0, $a0, $a2 /* handwritten instruction */
    /* 7D11C 8007C51C 00A2082A */  slt        $at, $a1, $v0
    /* 7D120 8007C520 50200004 */  beql       $at, $zero, .L8007C534
    /* 7D124 8007C524 28C10010 */   slti      $at, $a2, 0x10
    /* 7D128 8007C528 1000005B */  b          .L8007C698
    /* 7D12C 8007C52C 28C10010 */   slti      $at, $a2, 0x10
    /* 7D130 8007C530 28C10010 */  slti       $at, $a2, 0x10
  .L8007C534:
    /* 7D134 8007C534 14200005 */  bnez       $at, .L8007C54C
    /* 7D138 8007C538 00000000 */   nop
    /* 7D13C 8007C53C 30820003 */  andi       $v0, $a0, 0x3
    /* 7D140 8007C540 30A30003 */  andi       $v1, $a1, 0x3
    /* 7D144 8007C544 1043000B */  beq        $v0, $v1, .L8007C574
    /* 7D148 8007C548 00000000 */   nop
  .L8007C54C:
    /* 7D14C 8007C54C 10C00007 */  beqz       $a2, .L8007C56C
    /* 7D150 8007C550 00000000 */   nop
    /* 7D154 8007C554 00861821 */  addu       $v1, $a0, $a2
  .L8007C558:
    /* 7D158 8007C558 80820000 */  lb         $v0, 0x0($a0)
    /* 7D15C 8007C55C 24840001 */  addiu      $a0, $a0, 0x1
    /* 7D160 8007C560 24A50001 */  addiu      $a1, $a1, 0x1
    /* 7D164 8007C564 1483FFFC */  bne        $a0, $v1, .L8007C558
    /* 7D168 8007C568 A0A2FFFF */   sb        $v0, -0x1($a1)
  .L8007C56C:
    /* 7D16C 8007C56C 03E00008 */  jr         $ra
    /* 7D170 8007C570 00E01025 */   or        $v0, $a3, $zero
  .L8007C574:
    /* 7D174 8007C574 10400018 */  beqz       $v0, .L8007C5D8
    /* 7D178 8007C578 24010001 */   addiu     $at, $zero, 0x1
    /* 7D17C 8007C57C 1041000F */  beq        $v0, $at, .L8007C5BC
    /* 7D180 8007C580 24010002 */   addiu     $at, $zero, 0x2
    /* 7D184 8007C584 50410008 */  beql       $v0, $at, .L8007C5A8
    /* 7D188 8007C588 84820000 */   lh        $v0, 0x0($a0)
    /* 7D18C 8007C58C 80820000 */  lb         $v0, 0x0($a0)
    /* 7D190 8007C590 24840001 */  addiu      $a0, $a0, 0x1
    /* 7D194 8007C594 24A50001 */  addiu      $a1, $a1, 0x1
    /* 7D198 8007C598 24C6FFFF */  addiu      $a2, $a2, -0x1
    /* 7D19C 8007C59C 1000000E */  b          .L8007C5D8
    /* 7D1A0 8007C5A0 A0A2FFFF */   sb        $v0, -0x1($a1)
    /* 7D1A4 8007C5A4 84820000 */  lh         $v0, 0x0($a0)
  .L8007C5A8:
    /* 7D1A8 8007C5A8 24840002 */  addiu      $a0, $a0, 0x2
    /* 7D1AC 8007C5AC 24A50002 */  addiu      $a1, $a1, 0x2
    /* 7D1B0 8007C5B0 24C6FFFE */  addiu      $a2, $a2, -0x2
    /* 7D1B4 8007C5B4 10000008 */  b          .L8007C5D8
    /* 7D1B8 8007C5B8 A4A2FFFE */   sh        $v0, -0x2($a1)
  .L8007C5BC:
    /* 7D1BC 8007C5BC 80820000 */  lb         $v0, 0x0($a0)
    /* 7D1C0 8007C5C0 84830001 */  lh         $v1, 0x1($a0)
    /* 7D1C4 8007C5C4 24840003 */  addiu      $a0, $a0, 0x3
    /* 7D1C8 8007C5C8 24A50003 */  addiu      $a1, $a1, 0x3
    /* 7D1CC 8007C5CC 24C6FFFD */  addiu      $a2, $a2, -0x3
    /* 7D1D0 8007C5D0 A0A2FFFD */  sb         $v0, -0x3($a1)
    /* 7D1D4 8007C5D4 A4A3FFFE */  sh         $v1, -0x2($a1)
  .L8007C5D8:
    /* 7D1D8 8007C5D8 28C10020 */  slti       $at, $a2, 0x20
    /* 7D1DC 8007C5DC 54200016 */  bnel       $at, $zero, .L8007C638
    /* 7D1E0 8007C5E0 28C10010 */   slti      $at, $a2, 0x10
    /* 7D1E4 8007C5E4 8C820000 */  lw         $v0, 0x0($a0)
    /* 7D1E8 8007C5E8 8C830004 */  lw         $v1, 0x4($a0)
    /* 7D1EC 8007C5EC 8C880008 */  lw         $t0, 0x8($a0)
    /* 7D1F0 8007C5F0 8C89000C */  lw         $t1, 0xC($a0)
    /* 7D1F4 8007C5F4 8C8A0010 */  lw         $t2, 0x10($a0)
    /* 7D1F8 8007C5F8 8C8B0014 */  lw         $t3, 0x14($a0)
    /* 7D1FC 8007C5FC 8C8C0018 */  lw         $t4, 0x18($a0)
    /* 7D200 8007C600 8C8D001C */  lw         $t5, 0x1C($a0)
    /* 7D204 8007C604 24840020 */  addiu      $a0, $a0, 0x20
    /* 7D208 8007C608 24A50020 */  addiu      $a1, $a1, 0x20
    /* 7D20C 8007C60C 24C6FFE0 */  addiu      $a2, $a2, -0x20
    /* 7D210 8007C610 ACA2FFE0 */  sw         $v0, -0x20($a1)
    /* 7D214 8007C614 ACA3FFE4 */  sw         $v1, -0x1C($a1)
    /* 7D218 8007C618 ACA8FFE8 */  sw         $t0, -0x18($a1)
    /* 7D21C 8007C61C ACA9FFEC */  sw         $t1, -0x14($a1)
    /* 7D220 8007C620 ACAAFFF0 */  sw         $t2, -0x10($a1)
    /* 7D224 8007C624 ACABFFF4 */  sw         $t3, -0xC($a1)
    /* 7D228 8007C628 ACACFFF8 */  sw         $t4, -0x8($a1)
    /* 7D22C 8007C62C 1000FFEA */  b          .L8007C5D8
    /* 7D230 8007C630 ACADFFFC */   sw        $t5, -0x4($a1)
  .L8007C634:
    /* 7D234 8007C634 28C10010 */  slti       $at, $a2, 0x10
  .L8007C638:
    /* 7D238 8007C638 5420000E */  bnel       $at, $zero, .L8007C674
    /* 7D23C 8007C63C 28C10004 */   slti      $at, $a2, 0x4
    /* 7D240 8007C640 8C820000 */  lw         $v0, 0x0($a0)
    /* 7D244 8007C644 8C830004 */  lw         $v1, 0x4($a0)
    /* 7D248 8007C648 8C880008 */  lw         $t0, 0x8($a0)
    /* 7D24C 8007C64C 8C89000C */  lw         $t1, 0xC($a0)
    /* 7D250 8007C650 24840010 */  addiu      $a0, $a0, 0x10
    /* 7D254 8007C654 24A50010 */  addiu      $a1, $a1, 0x10
    /* 7D258 8007C658 24C6FFF0 */  addiu      $a2, $a2, -0x10
    /* 7D25C 8007C65C ACA2FFF0 */  sw         $v0, -0x10($a1)
    /* 7D260 8007C660 ACA3FFF4 */  sw         $v1, -0xC($a1)
    /* 7D264 8007C664 ACA8FFF8 */  sw         $t0, -0x8($a1)
    /* 7D268 8007C668 1000FFF2 */  b          .L8007C634
    /* 7D26C 8007C66C ACA9FFFC */   sw        $t1, -0x4($a1)
  .L8007C670:
    /* 7D270 8007C670 28C10004 */  slti       $at, $a2, 0x4
  .L8007C674:
    /* 7D274 8007C674 1420FFB5 */  bnez       $at, .L8007C54C
    /* 7D278 8007C678 00000000 */   nop
    /* 7D27C 8007C67C 8C820000 */  lw         $v0, 0x0($a0)
    /* 7D280 8007C680 24840004 */  addiu      $a0, $a0, 0x4
    /* 7D284 8007C684 24A50004 */  addiu      $a1, $a1, 0x4
    /* 7D288 8007C688 24C6FFFC */  addiu      $a2, $a2, -0x4
    /* 7D28C 8007C68C 1000FFF8 */  b          .L8007C670
    /* 7D290 8007C690 ACA2FFFC */   sw        $v0, -0x4($a1)
    /* 7D294 8007C694 28C10010 */  slti       $at, $a2, 0x10
  .L8007C698:
    /* 7D298 8007C698 00862020 */  add        $a0, $a0, $a2 /* handwritten instruction */
    /* 7D29C 8007C69C 14200005 */  bnez       $at, .L8007C6B4
    /* 7D2A0 8007C6A0 00A62820 */   add       $a1, $a1, $a2 /* handwritten instruction */
    /* 7D2A4 8007C6A4 30820003 */  andi       $v0, $a0, 0x3
    /* 7D2A8 8007C6A8 30A30003 */  andi       $v1, $a1, 0x3
    /* 7D2AC 8007C6AC 1043000D */  beq        $v0, $v1, .L8007C6E4
    /* 7D2B0 8007C6B0 00000000 */   nop
  .L8007C6B4:
    /* 7D2B4 8007C6B4 10C0FFAD */  beqz       $a2, .L8007C56C
    /* 7D2B8 8007C6B8 00000000 */   nop
    /* 7D2BC 8007C6BC 2484FFFF */  addiu      $a0, $a0, -0x1
    /* 7D2C0 8007C6C0 24A5FFFF */  addiu      $a1, $a1, -0x1
    /* 7D2C4 8007C6C4 00861823 */  subu       $v1, $a0, $a2
  .L8007C6C8:
    /* 7D2C8 8007C6C8 80820000 */  lb         $v0, 0x0($a0)
    /* 7D2CC 8007C6CC 2484FFFF */  addiu      $a0, $a0, -0x1
    /* 7D2D0 8007C6D0 24A5FFFF */  addiu      $a1, $a1, -0x1
    /* 7D2D4 8007C6D4 1483FFFC */  bne        $a0, $v1, .L8007C6C8
    /* 7D2D8 8007C6D8 A0A20001 */   sb        $v0, 0x1($a1)
    /* 7D2DC 8007C6DC 03E00008 */  jr         $ra
    /* 7D2E0 8007C6E0 00E01025 */   or        $v0, $a3, $zero
  .L8007C6E4:
    /* 7D2E4 8007C6E4 10400018 */  beqz       $v0, .L8007C748
    /* 7D2E8 8007C6E8 24010003 */   addiu     $at, $zero, 0x3
    /* 7D2EC 8007C6EC 1041000F */  beq        $v0, $at, .L8007C72C
    /* 7D2F0 8007C6F0 24010002 */   addiu     $at, $zero, 0x2
    /* 7D2F4 8007C6F4 50410008 */  beql       $v0, $at, .L8007C718
    /* 7D2F8 8007C6F8 8482FFFE */   lh        $v0, -0x2($a0)
    /* 7D2FC 8007C6FC 8082FFFF */  lb         $v0, -0x1($a0)
    /* 7D300 8007C700 2484FFFF */  addiu      $a0, $a0, -0x1
    /* 7D304 8007C704 24A5FFFF */  addiu      $a1, $a1, -0x1
    /* 7D308 8007C708 24C6FFFF */  addiu      $a2, $a2, -0x1
    /* 7D30C 8007C70C 1000000E */  b          .L8007C748
    /* 7D310 8007C710 A0A20000 */   sb        $v0, 0x0($a1)
    /* 7D314 8007C714 8482FFFE */  lh         $v0, -0x2($a0)
  .L8007C718:
    /* 7D318 8007C718 2484FFFE */  addiu      $a0, $a0, -0x2
    /* 7D31C 8007C71C 24A5FFFE */  addiu      $a1, $a1, -0x2
    /* 7D320 8007C720 24C6FFFE */  addiu      $a2, $a2, -0x2
    /* 7D324 8007C724 10000008 */  b          .L8007C748
    /* 7D328 8007C728 A4A20000 */   sh        $v0, 0x0($a1)
  .L8007C72C:
    /* 7D32C 8007C72C 8082FFFF */  lb         $v0, -0x1($a0)
    /* 7D330 8007C730 8483FFFD */  lh         $v1, -0x3($a0)
    /* 7D334 8007C734 2484FFFD */  addiu      $a0, $a0, -0x3
    /* 7D338 8007C738 24A5FFFD */  addiu      $a1, $a1, -0x3
    /* 7D33C 8007C73C 24C6FFFD */  addiu      $a2, $a2, -0x3
    /* 7D340 8007C740 A0A20002 */  sb         $v0, 0x2($a1)
    /* 7D344 8007C744 A4A30000 */  sh         $v1, 0x0($a1)
  .L8007C748:
    /* 7D348 8007C748 28C10020 */  slti       $at, $a2, 0x20
    /* 7D34C 8007C74C 54200016 */  bnel       $at, $zero, .L8007C7A8
    /* 7D350 8007C750 28C10010 */   slti      $at, $a2, 0x10
    /* 7D354 8007C754 8C82FFFC */  lw         $v0, -0x4($a0)
    /* 7D358 8007C758 8C83FFF8 */  lw         $v1, -0x8($a0)
    /* 7D35C 8007C75C 8C88FFF4 */  lw         $t0, -0xC($a0)
    /* 7D360 8007C760 8C89FFF0 */  lw         $t1, -0x10($a0)
    /* 7D364 8007C764 8C8AFFEC */  lw         $t2, -0x14($a0)
    /* 7D368 8007C768 8C8BFFE8 */  lw         $t3, -0x18($a0)
    /* 7D36C 8007C76C 8C8CFFE4 */  lw         $t4, -0x1C($a0)
    /* 7D370 8007C770 8C8DFFE0 */  lw         $t5, -0x20($a0)
    /* 7D374 8007C774 2484FFE0 */  addiu      $a0, $a0, -0x20
    /* 7D378 8007C778 24A5FFE0 */  addiu      $a1, $a1, -0x20
    /* 7D37C 8007C77C 24C6FFE0 */  addiu      $a2, $a2, -0x20
    /* 7D380 8007C780 ACA2001C */  sw         $v0, 0x1C($a1)
    /* 7D384 8007C784 ACA30018 */  sw         $v1, 0x18($a1)
    /* 7D388 8007C788 ACA80014 */  sw         $t0, 0x14($a1)
    /* 7D38C 8007C78C ACA90010 */  sw         $t1, 0x10($a1)
    /* 7D390 8007C790 ACAA000C */  sw         $t2, 0xC($a1)
    /* 7D394 8007C794 ACAB0008 */  sw         $t3, 0x8($a1)
    /* 7D398 8007C798 ACAC0004 */  sw         $t4, 0x4($a1)
    /* 7D39C 8007C79C 1000FFEA */  b          .L8007C748
    /* 7D3A0 8007C7A0 ACAD0000 */   sw        $t5, 0x0($a1)
  .L8007C7A4:
    /* 7D3A4 8007C7A4 28C10010 */  slti       $at, $a2, 0x10
  .L8007C7A8:
    /* 7D3A8 8007C7A8 5420000E */  bnel       $at, $zero, .L8007C7E4
    /* 7D3AC 8007C7AC 28C10004 */   slti      $at, $a2, 0x4
    /* 7D3B0 8007C7B0 8C82FFFC */  lw         $v0, -0x4($a0)
    /* 7D3B4 8007C7B4 8C83FFF8 */  lw         $v1, -0x8($a0)
    /* 7D3B8 8007C7B8 8C88FFF4 */  lw         $t0, -0xC($a0)
    /* 7D3BC 8007C7BC 8C89FFF0 */  lw         $t1, -0x10($a0)
    /* 7D3C0 8007C7C0 2484FFF0 */  addiu      $a0, $a0, -0x10
    /* 7D3C4 8007C7C4 24A5FFF0 */  addiu      $a1, $a1, -0x10
    /* 7D3C8 8007C7C8 24C6FFF0 */  addiu      $a2, $a2, -0x10
    /* 7D3CC 8007C7CC ACA2000C */  sw         $v0, 0xC($a1)
    /* 7D3D0 8007C7D0 ACA30008 */  sw         $v1, 0x8($a1)
    /* 7D3D4 8007C7D4 ACA80004 */  sw         $t0, 0x4($a1)
    /* 7D3D8 8007C7D8 1000FFF2 */  b          .L8007C7A4
    /* 7D3DC 8007C7DC ACA90000 */   sw        $t1, 0x0($a1)
  .L8007C7E0:
    /* 7D3E0 8007C7E0 28C10004 */  slti       $at, $a2, 0x4
  .L8007C7E4:
    /* 7D3E4 8007C7E4 1420FFB3 */  bnez       $at, .L8007C6B4
    /* 7D3E8 8007C7E8 00000000 */   nop
    /* 7D3EC 8007C7EC 8C82FFFC */  lw         $v0, -0x4($a0)
    /* 7D3F0 8007C7F0 2484FFFC */  addiu      $a0, $a0, -0x4
    /* 7D3F4 8007C7F4 24A5FFFC */  addiu      $a1, $a1, -0x4
    /* 7D3F8 8007C7F8 24C6FFFC */  addiu      $a2, $a2, -0x4
    /* 7D3FC 8007C7FC 1000FFF8 */  b          .L8007C7E0
    /* 7D400 8007C800 ACA20000 */   sw        $v0, 0x0($a1)
endlabel bcopy
    /* 7D404 8007C804 00000000 */  nop
    /* 7D408 8007C808 00000000 */  nop
    /* 7D40C 8007C80C 00000000 */  nop
