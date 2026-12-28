.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Sets start, length in bits and position of a bit stream. */
glabel bitStreamInit
    /* C4B0 8000B8B0 000670C3 */  sra        $t6, $a2, 3
    /* C4B4 8000B8B4 30CF0007 */  andi       $t7, $a2, 0x7
    /* C4B8 8000B8B8 11E00003 */  beqz       $t7, .L8000B8C8
    /* C4BC 8000B8BC AC8E0004 */   sw        $t6, 0x4($a0)
    /* C4C0 8000B8C0 25D90001 */  addiu      $t9, $t6, 0x1
    /* C4C4 8000B8C4 AC990004 */  sw         $t9, 0x4($a0)
  .L8000B8C8:
    /* C4C8 8000B8C8 AC860008 */  sw         $a2, 0x8($a0)
    /* C4CC 8000B8CC AC87000C */  sw         $a3, 0xC($a0)
    /* C4D0 8000B8D0 AC850000 */  sw         $a1, 0x0($a0)
    /* C4D4 8000B8D4 AC800010 */  sw         $zero, 0x10($a0)
    /* C4D8 8000B8D8 00801025 */  or         $v0, $a0, $zero
    /* C4DC 8000B8DC 03E00008 */  jr         $ra
    /* C4E0 8000B8E0 00000000 */   nop
endlabel bitStreamInit

/* Reads up to 32 bits from a bit stream. */
glabel bitStreamRead
    /* C4E4 8000B8E4 AFA50004 */  sw         $a1, 0x4($sp)
    /* C4E8 8000B8E8 30AE00FF */  andi       $t6, $a1, 0xFF
    /* C4EC 8000B8EC 01C02825 */  or         $a1, $t6, $zero
    /* C4F0 8000B8F0 00001825 */  or         $v1, $zero, $zero
    /* C4F4 8000B8F4 00001025 */  or         $v0, $zero, $zero
    /* C4F8 8000B8F8 8C860010 */  lw         $a2, 0x10($a0)
    /* C4FC 8000B8FC 10A00019 */  beqz       $a1, .L8000B964
    /* C500 8000B900 8C870008 */   lw        $a3, 0x8($a0)
    /* C504 8000B904 00C7082A */  slt        $at, $a2, $a3
    /* C508 8000B908 50200017 */  beql       $at, $zero, .L8000B968
    /* C50C 8000B90C 00601025 */   or        $v0, $v1, $zero
    /* C510 8000B910 8C8A0000 */  lw         $t2, 0x0($a0)
    /* C514 8000B914 000638C3 */  sra        $a3, $a2, 3
  .L8000B918:
    /* C518 8000B918 01477821 */  addu       $t7, $t2, $a3
    /* C51C 8000B91C 91F80000 */  lbu        $t8, 0x0($t7)
    /* C520 8000B920 30C80007 */  andi       $t0, $a2, 0x7
    /* C524 8000B924 24A5FFFF */  addiu      $a1, $a1, -0x1
    /* C528 8000B928 0118C807 */  srav       $t9, $t8, $t0
    /* C52C 8000B92C 332B0001 */  andi       $t3, $t9, 0x1
    /* C530 8000B930 004B6004 */  sllv       $t4, $t3, $v0
    /* C534 8000B934 24CD0001 */  addiu      $t5, $a2, 0x1
    /* C538 8000B938 30AE00FF */  andi       $t6, $a1, 0xFF
    /* C53C 8000B93C 006C1825 */  or         $v1, $v1, $t4
    /* C540 8000B940 24420001 */  addiu      $v0, $v0, 0x1
    /* C544 8000B944 AC8D0010 */  sw         $t5, 0x10($a0)
    /* C548 8000B948 11C00006 */  beqz       $t6, .L8000B964
    /* C54C 8000B94C 01C02825 */   or        $a1, $t6, $zero
    /* C550 8000B950 8C8F0008 */  lw         $t7, 0x8($a0)
    /* C554 8000B954 01A03025 */  or         $a2, $t5, $zero
    /* C558 8000B958 01AF082A */  slt        $at, $t5, $t7
    /* C55C 8000B95C 5420FFEE */  bnel       $at, $zero, .L8000B918
    /* C560 8000B960 000638C3 */   sra       $a3, $a2, 3
  .L8000B964:
    /* C564 8000B964 00601025 */  or         $v0, $v1, $zero
  .L8000B968:
    /* C568 8000B968 03E00008 */  jr         $ra
    /* C56C 8000B96C 00000000 */   nop
endlabel bitStreamRead

/* Writes up to 32 bits to a bit stream. */
glabel bitStreamWrite
    /* C570 8000B970 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* C574 8000B974 AFB00004 */  sw         $s0, 0x4($sp)
    /* C578 8000B978 AFA60010 */  sw         $a2, 0x10($sp)
    /* C57C 8000B97C 30CE00FF */  andi       $t6, $a2, 0xFF
    /* C580 8000B980 01C03025 */  or         $a2, $t6, $zero
    /* C584 8000B984 00A08025 */  or         $s0, $a1, $zero
    /* C588 8000B988 8C82000C */  lw         $v0, 0xC($a0)
    /* C58C 8000B98C 8C830010 */  lw         $v1, 0x10($a0)
    /* C590 8000B990 10C00020 */  beqz       $a2, .L8000BA14
    /* C594 8000B994 00002825 */   or        $a1, $zero, $zero
    /* C598 8000B998 0062082A */  slt        $at, $v1, $v0
    /* C59C 8000B99C 5020001E */  beql       $at, $zero, .L8000BA18
    /* C5A0 8000B9A0 8FB00004 */   lw        $s0, 0x4($sp)
    /* C5A4 8000B9A4 8C8F0000 */  lw         $t7, 0x0($a0)
  .L8000B9A8:
    /* C5A8 8000B9A8 000310C3 */  sra        $v0, $v1, 3
    /* C5AC 8000B9AC 00B05006 */  srlv       $t2, $s0, $a1
    /* C5B0 8000B9B0 01E24021 */  addu       $t0, $t7, $v0
    /* C5B4 8000B9B4 91180000 */  lbu        $t8, 0x0($t0)
    /* C5B8 8000B9B8 30670007 */  andi       $a3, $v1, 0x7
    /* C5BC 8000B9BC 314B0001 */  andi       $t3, $t2, 0x1
    /* C5C0 8000B9C0 00EB6004 */  sllv       $t4, $t3, $a3
    /* C5C4 8000B9C4 030C6825 */  or         $t5, $t8, $t4
    /* C5C8 8000B9C8 A10D0000 */  sb         $t5, 0x0($t0)
    /* C5CC 8000B9CC 8C8E0010 */  lw         $t6, 0x10($a0)
    /* C5D0 8000B9D0 8C890008 */  lw         $t1, 0x8($a0)
    /* C5D4 8000B9D4 24A50001 */  addiu      $a1, $a1, 0x1
    /* C5D8 8000B9D8 25CF0001 */  addiu      $t7, $t6, 0x1
    /* C5DC 8000B9DC 012F082A */  slt        $at, $t1, $t7
    /* C5E0 8000B9E0 10200003 */  beqz       $at, .L8000B9F0
    /* C5E4 8000B9E4 AC8F0010 */   sw        $t7, 0x10($a0)
    /* C5E8 8000B9E8 252A0001 */  addiu      $t2, $t1, 0x1
    /* C5EC 8000B9EC AC8A0008 */  sw         $t2, 0x8($a0)
  .L8000B9F0:
    /* C5F0 8000B9F0 24C6FFFF */  addiu      $a2, $a2, -0x1
    /* C5F4 8000B9F4 30CB00FF */  andi       $t3, $a2, 0xFF
    /* C5F8 8000B9F8 11600006 */  beqz       $t3, .L8000BA14
    /* C5FC 8000B9FC 01603025 */   or        $a2, $t3, $zero
    /* C600 8000BA00 8C830010 */  lw         $v1, 0x10($a0)
    /* C604 8000BA04 8C98000C */  lw         $t8, 0xC($a0)
    /* C608 8000BA08 0078082A */  slt        $at, $v1, $t8
    /* C60C 8000BA0C 5420FFE6 */  bnel       $at, $zero, .L8000B9A8
    /* C610 8000BA10 8C8F0000 */   lw        $t7, 0x0($a0)
  .L8000BA14:
    /* C614 8000BA14 8FB00004 */  lw         $s0, 0x4($sp)
  .L8000BA18:
    /* C618 8000BA18 03E00008 */  jr         $ra
    /* C61C 8000BA1C 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel bitStreamWrite

/* Goes to the end of a bit stream and writes. */
glabel bitStreamAppend
    /* C620 8000BA20 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* C624 8000BA24 AFA60020 */  sw         $a2, 0x20($sp)
    /* C628 8000BA28 30CE00FF */  andi       $t6, $a2, 0xFF
    /* C62C 8000BA2C 01C03025 */  or         $a2, $t6, $zero
    /* C630 8000BA30 AFBF0014 */  sw         $ra, 0x14($sp)
    /* C634 8000BA34 8C820008 */  lw         $v0, 0x8($a0)
    /* C638 8000BA38 0C002E5C */  jal        bitStreamWrite
    /* C63C 8000BA3C AC820010 */   sw        $v0, 0x10($a0)
    /* C640 8000BA40 8FBF0014 */  lw         $ra, 0x14($sp)
    /* C644 8000BA44 27BD0018 */  addiu      $sp, $sp, 0x18
    /* C648 8000BA48 03E00008 */  jr         $ra
    /* C64C 8000BA4C 00000000 */   nop
endlabel bitStreamAppend

/* sets the bit position of a bit stream */
glabel bitStreamSeek
    /* C650 8000BA50 AC850010 */  sw         $a1, 0x10($a0)
    /* C654 8000BA54 03E00008 */  jr         $ra
    /* C658 8000BA58 00000000 */   nop
endlabel bitStreamSeek
    /* C65C 8000BA5C 00000000 */  nop
