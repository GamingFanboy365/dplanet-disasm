.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* empty list; stores the offset of the link field in its entries */
glabel listInit
    /* C660 8000BA60 AFA50004 */  sw         $a1, 0x4($sp)
    /* C664 8000BA64 00057400 */  sll        $t6, $a1, 16
    /* C668 8000BA68 000E2C03 */  sra        $a1, $t6, 16
    /* C66C 8000BA6C AC800004 */  sw         $zero, 0x4($a0)
    /* C670 8000BA70 A4850002 */  sh         $a1, 0x2($a0)
    /* C674 8000BA74 00801025 */  or         $v0, $a0, $zero
    /* C678 8000BA78 03E00008 */  jr         $ra
    /* C67C 8000BA7C 00000000 */   nop
endlabel listInit

/* Puts a block back at the front of a free list. */
glabel freeListPut
    /* C680 8000BA80 848E0002 */  lh         $t6, 0x2($a0)
    /* C684 8000BA84 8C820004 */  lw         $v0, 0x4($a0)
    /* C688 8000BA88 AC850004 */  sw         $a1, 0x4($a0)
    /* C68C 8000BA8C 00AE7821 */  addu       $t7, $a1, $t6
    /* C690 8000BA90 ADE20000 */  sw         $v0, 0x0($t7)
    /* C694 8000BA94 84980000 */  lh         $t8, 0x0($a0)
    /* C698 8000BA98 27190001 */  addiu      $t9, $t8, 0x1
    /* C69C 8000BA9C A4990000 */  sh         $t9, 0x0($a0)
    /* C6A0 8000BAA0 03E00008 */  jr         $ra
    /* C6A4 8000BAA4 00000000 */   nop
endlabel freeListPut

/* Adds a node to the end of a linked list. */
glabel listAppend
    /* C6A8 8000BAA8 8C820004 */  lw         $v0, 0x4($a0)
    /* C6AC 8000BAAC 14400003 */  bnez       $v0, .L8000BABC
    /* C6B0 8000BAB0 00401825 */   or        $v1, $v0, $zero
    /* C6B4 8000BAB4 1000000C */  b          .L8000BAE8
    /* C6B8 8000BAB8 AC850004 */   sw        $a1, 0x4($a0)
  .L8000BABC:
    /* C6BC 8000BABC 10400007 */  beqz       $v0, .L8000BADC
    /* C6C0 8000BAC0 00403025 */   or        $a2, $v0, $zero
    /* C6C4 8000BAC4 84820002 */  lh         $v0, 0x2($a0)
    /* C6C8 8000BAC8 00603025 */  or         $a2, $v1, $zero
  .L8000BACC:
    /* C6CC 8000BACC 00437021 */  addu       $t6, $v0, $v1
    /* C6D0 8000BAD0 8DC30000 */  lw         $v1, 0x0($t6)
    /* C6D4 8000BAD4 5460FFFD */  bnel       $v1, $zero, .L8000BACC
    /* C6D8 8000BAD8 00603025 */   or        $a2, $v1, $zero
  .L8000BADC:
    /* C6DC 8000BADC 848F0002 */  lh         $t7, 0x2($a0)
    /* C6E0 8000BAE0 00CFC021 */  addu       $t8, $a2, $t7
    /* C6E4 8000BAE4 AF050000 */  sw         $a1, 0x0($t8)
  .L8000BAE8:
    /* C6E8 8000BAE8 84990002 */  lh         $t9, 0x2($a0)
    /* C6EC 8000BAEC 00B94021 */  addu       $t0, $a1, $t9
    /* C6F0 8000BAF0 AD000000 */  sw         $zero, 0x0($t0)
    /* C6F4 8000BAF4 84890000 */  lh         $t1, 0x0($a0)
    /* C6F8 8000BAF8 252A0001 */  addiu      $t2, $t1, 0x1
    /* C6FC 8000BAFC A48A0000 */  sh         $t2, 0x0($a0)
    /* C700 8000BB00 03E00008 */  jr         $ra
    /* C704 8000BB04 00000000 */   nop
endlabel listAppend

/* Puts a node into a linked list after another one. */
glabel listInsertAfter
    /* C708 8000BB08 8C820004 */  lw         $v0, 0x4($a0)
    /* C70C 8000BB0C 14400003 */  bnez       $v0, .L8000BB1C
    /* C710 8000BB10 00000000 */   nop
    /* C714 8000BB14 1000000C */  b          .L8000BB48
    /* C718 8000BB18 AC860004 */   sw        $a2, 0x4($a0)
  .L8000BB1C:
    /* C71C 8000BB1C 14A00003 */  bnez       $a1, .L8000BB2C
    /* C720 8000BB20 00401825 */   or        $v1, $v0, $zero
    /* C724 8000BB24 10000005 */  b          .L8000BB3C
    /* C728 8000BB28 AC860004 */   sw        $a2, 0x4($a0)
  .L8000BB2C:
    /* C72C 8000BB2C 848E0002 */  lh         $t6, 0x2($a0)
    /* C730 8000BB30 01C51021 */  addu       $v0, $t6, $a1
    /* C734 8000BB34 8C430000 */  lw         $v1, 0x0($v0)
    /* C738 8000BB38 AC460000 */  sw         $a2, 0x0($v0)
  .L8000BB3C:
    /* C73C 8000BB3C 848F0002 */  lh         $t7, 0x2($a0)
    /* C740 8000BB40 00CFC021 */  addu       $t8, $a2, $t7
    /* C744 8000BB44 AF030000 */  sw         $v1, 0x0($t8)
  .L8000BB48:
    /* C748 8000BB48 84990000 */  lh         $t9, 0x0($a0)
    /* C74C 8000BB4C 27280001 */  addiu      $t0, $t9, 0x1
    /* C750 8000BB50 A4880000 */  sh         $t0, 0x0($a0)
    /* C754 8000BB54 03E00008 */  jr         $ra
    /* C758 8000BB58 00000000 */   nop
endlabel listInsertAfter

/* Searches a node in a linked list and takes it out. */
glabel listRemove
    /* C75C 8000BB5C 8C820004 */  lw         $v0, 0x4($a0)
    /* C760 8000BB60 14A20009 */  bne        $a1, $v0, .L8000BB88
    /* C764 8000BB64 00403025 */   or        $a2, $v0, $zero
    /* C768 8000BB68 848E0002 */  lh         $t6, 0x2($a0)
    /* C76C 8000BB6C 84990000 */  lh         $t9, 0x0($a0)
    /* C770 8000BB70 004E7821 */  addu       $t7, $v0, $t6
    /* C774 8000BB74 8DF80000 */  lw         $t8, 0x0($t7)
    /* C778 8000BB78 2728FFFF */  addiu      $t0, $t9, -0x1
    /* C77C 8000BB7C A4880000 */  sh         $t0, 0x0($a0)
    /* C780 8000BB80 03E00008 */  jr         $ra
    /* C784 8000BB84 AC980004 */   sw        $t8, 0x4($a0)
  .L8000BB88:
    /* C788 8000BB88 1040000B */  beqz       $v0, .L8000BBB8
    /* C78C 8000BB8C 00403825 */   or        $a3, $v0, $zero
    /* C790 8000BB90 10C50009 */  beq        $a2, $a1, .L8000BBB8
    /* C794 8000BB94 00000000 */   nop
    /* C798 8000BB98 84830002 */  lh         $v1, 0x2($a0)
    /* C79C 8000BB9C 00C03825 */  or         $a3, $a2, $zero
  .L8000BBA0:
    /* C7A0 8000BBA0 00664821 */  addu       $t1, $v1, $a2
    /* C7A4 8000BBA4 8D260000 */  lw         $a2, 0x0($t1)
    /* C7A8 8000BBA8 10C00003 */  beqz       $a2, .L8000BBB8
    /* C7AC 8000BBAC 00000000 */   nop
    /* C7B0 8000BBB0 54C5FFFB */  bnel       $a2, $a1, .L8000BBA0
    /* C7B4 8000BBB4 00C03825 */   or        $a3, $a2, $zero
  .L8000BBB8:
    /* C7B8 8000BBB8 10C0000C */  beqz       $a2, .L8000BBEC
    /* C7BC 8000BBBC 00000000 */   nop
    /* C7C0 8000BBC0 84830002 */  lh         $v1, 0x2($a0)
    /* C7C4 8000BBC4 00665021 */  addu       $t2, $v1, $a2
    /* C7C8 8000BBC8 14C20003 */  bne        $a2, $v0, .L8000BBD8
    /* C7CC 8000BBCC 8D450000 */   lw        $a1, 0x0($t2)
    /* C7D0 8000BBD0 10000003 */  b          .L8000BBE0
    /* C7D4 8000BBD4 AC850004 */   sw        $a1, 0x4($a0)
  .L8000BBD8:
    /* C7D8 8000BBD8 00E35821 */  addu       $t3, $a3, $v1
    /* C7DC 8000BBDC AD650000 */  sw         $a1, 0x0($t3)
  .L8000BBE0:
    /* C7E0 8000BBE0 848C0000 */  lh         $t4, 0x0($a0)
    /* C7E4 8000BBE4 258DFFFF */  addiu      $t5, $t4, -0x1
    /* C7E8 8000BBE8 A48D0000 */  sh         $t5, 0x0($a0)
  .L8000BBEC:
    /* C7EC 8000BBEC 03E00008 */  jr         $ra
    /* C7F0 8000BBF0 00000000 */   nop
endlabel listRemove

/* Takes a node out of a linked list, given the one before it. */
glabel listRemoveAfter
    /* C7F4 8000BBF4 10C0000D */  beqz       $a2, .L8000BC2C
    /* C7F8 8000BBF8 00000000 */   nop
    /* C7FC 8000BBFC 84830002 */  lh         $v1, 0x2($a0)
    /* C800 8000BC00 8C8F0004 */  lw         $t7, 0x4($a0)
    /* C804 8000BC04 00667021 */  addu       $t6, $v1, $a2
    /* C808 8000BC08 14CF0003 */  bne        $a2, $t7, .L8000BC18
    /* C80C 8000BC0C 8DC20000 */   lw        $v0, 0x0($t6)
    /* C810 8000BC10 10000003 */  b          .L8000BC20
    /* C814 8000BC14 AC820004 */   sw        $v0, 0x4($a0)
  .L8000BC18:
    /* C818 8000BC18 00A3C021 */  addu       $t8, $a1, $v1
    /* C81C 8000BC1C AF020000 */  sw         $v0, 0x0($t8)
  .L8000BC20:
    /* C820 8000BC20 84990000 */  lh         $t9, 0x0($a0)
    /* C824 8000BC24 2728FFFF */  addiu      $t0, $t9, -0x1
    /* C828 8000BC28 A4880000 */  sh         $t0, 0x0($a0)
  .L8000BC2C:
    /* C82C 8000BC2C 03E00008 */  jr         $ra
    /* C830 8000BC30 00000000 */   nop
endlabel listRemoveAfter
    /* C834 8000BC34 00000000 */  nop
    /* C838 8000BC38 00000000 */  nop
    /* C83C 8000BC3C 00000000 */  nop
