.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Allocates and empties the footprint list and loads textures 0x18, 0x19 and 0x1A. */
glabel footprintInit
    /* 5D380 8005C780 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 5D384 8005C784 3C07800C */  lui        $a3, %hi(D_800BCC10)
    /* 5D388 8005C788 24E7CC10 */  addiu      $a3, $a3, %lo(D_800BCC10)
    /* 5D38C 8005C78C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5D390 8005C790 8CE40000 */  lw         $a0, 0x0($a3)
    /* 5D394 8005C794 50800004 */  beql       $a0, $zero, .L8005C7A8
    /* 5D398 8005C798 24040060 */   addiu     $a0, $zero, 0x60
    /* 5D39C 8005C79C 0C005CBA */  jal        mmFree
    /* 5D3A0 8005C7A0 00000000 */   nop
    /* 5D3A4 8005C7A4 24040060 */  addiu      $a0, $zero, 0x60
  .L8005C7A8:
    /* 5D3A8 8005C7A8 24050013 */  addiu      $a1, $zero, 0x13
    /* 5D3AC 8005C7AC 0C005AAA */  jal        mmAlloc
    /* 5D3B0 8005C7B0 00003025 */   or        $a2, $zero, $zero
    /* 5D3B4 8005C7B4 3C07800C */  lui        $a3, %hi(D_800BCC10)
    /* 5D3B8 8005C7B8 24E7CC10 */  addiu      $a3, $a3, %lo(D_800BCC10)
    /* 5D3BC 8005C7BC ACE20000 */  sw         $v0, 0x0($a3)
    /* 5D3C0 8005C7C0 3C03800C */  lui        $v1, %hi(D_800BB590)
    /* 5D3C4 8005C7C4 3C04800C */  lui        $a0, %hi(D_800BCC10)
    /* 5D3C8 8005C7C8 2484CC10 */  addiu      $a0, $a0, %lo(D_800BCC10)
    /* 5D3CC 8005C7CC 2463B590 */  addiu      $v1, $v1, %lo(D_800BB590)
    /* 5D3D0 8005C7D0 3C02DF00 */  lui        $v0, (0xDF000000 >> 16)
  .L8005C7D4:
    /* 5D3D4 8005C7D4 AC620000 */  sw         $v0, 0x0($v1)
    /* 5D3D8 8005C7D8 AC600004 */  sw         $zero, 0x4($v1)
    /* 5D3DC 8005C7DC 24630090 */  addiu      $v1, $v1, 0x90
    /* 5D3E0 8005C7E0 0064082B */  sltu       $at, $v1, $a0
    /* 5D3E4 8005C7E4 AC60FFF4 */  sw         $zero, -0xC($v1)
    /* 5D3E8 8005C7E8 1420FFFA */  bnez       $at, .L8005C7D4
    /* 5D3EC 8005C7EC A460FFF8 */   sh        $zero, -0x8($v1)
    /* 5D3F0 8005C7F0 44800000 */  mtc1       $zero, $f0
    /* 5D3F4 8005C7F4 3C01800C */  lui        $at, %hi(D_800BCC28)
    /* 5D3F8 8005C7F8 AC20CC28 */  sw         $zero, %lo(D_800BCC28)($at)
    /* 5D3FC 8005C7FC 3C01800C */  lui        $at, %hi(D_800BCC18)
    /* 5D400 8005C800 E420CC18 */  swc1       $f0, %lo(D_800BCC18)($at)
    /* 5D404 8005C804 E420CC1C */  swc1       $f0, %lo(D_800BCC1C)($at)
    /* 5D408 8005C808 3C01800C */  lui        $at, %hi(D_800BCC24)
    /* 5D40C 8005C80C A020CC24 */  sb         $zero, %lo(D_800BCC24)($at)
    /* 5D410 8005C810 E420CC20 */  swc1       $f0, %lo(D_800BCC20)($at)
    /* 5D414 8005C814 3C01800C */  lui        $at, %hi(D_800BCC3C)
    /* 5D418 8005C818 AC20CC3C */  sw         $zero, %lo(D_800BCC3C)($at)
    /* 5D41C 8005C81C 3C01800C */  lui        $at, %hi(D_800BCC2C)
    /* 5D420 8005C820 E420CC2C */  swc1       $f0, %lo(D_800BCC2C)($at)
    /* 5D424 8005C824 3C01800C */  lui        $at, %hi(D_800BCC30)
    /* 5D428 8005C828 E420CC30 */  swc1       $f0, %lo(D_800BCC30)($at)
    /* 5D42C 8005C82C E420CC34 */  swc1       $f0, %lo(D_800BCC34)($at)
    /* 5D430 8005C830 3C01800C */  lui        $at, %hi(D_800BCC38)
    /* 5D434 8005C834 A020CC38 */  sb         $zero, %lo(D_800BCC38)($at)
    /* 5D438 8005C838 3C01800C */  lui        $at, %hi(D_800BCC50)
    /* 5D43C 8005C83C AC20CC50 */  sw         $zero, %lo(D_800BCC50)($at)
    /* 5D440 8005C840 3C01800C */  lui        $at, %hi(D_800BCC40)
    /* 5D444 8005C844 E420CC40 */  swc1       $f0, %lo(D_800BCC40)($at)
    /* 5D448 8005C848 E420CC44 */  swc1       $f0, %lo(D_800BCC44)($at)
    /* 5D44C 8005C84C 3C01800C */  lui        $at, %hi(D_800BCC4C)
    /* 5D450 8005C850 A020CC4C */  sb         $zero, %lo(D_800BCC4C)($at)
    /* 5D454 8005C854 E420CC48 */  swc1       $f0, %lo(D_800BCC48)($at)
    /* 5D458 8005C858 3C01800C */  lui        $at, %hi(D_800BCC64)
    /* 5D45C 8005C85C AC20CC64 */  sw         $zero, %lo(D_800BCC64)($at)
    /* 5D460 8005C860 3C01800C */  lui        $at, %hi(D_800BCC54)
    /* 5D464 8005C864 E420CC54 */  swc1       $f0, %lo(D_800BCC54)($at)
    /* 5D468 8005C868 3C01800C */  lui        $at, %hi(D_800BCC58)
    /* 5D46C 8005C86C E420CC58 */  swc1       $f0, %lo(D_800BCC58)($at)
    /* 5D470 8005C870 E420CC5C */  swc1       $f0, %lo(D_800BCC5C)($at)
    /* 5D474 8005C874 3C01800C */  lui        $at, %hi(D_800BCC60)
    /* 5D478 8005C878 A020CC60 */  sb         $zero, %lo(D_800BCC60)($at)
    /* 5D47C 8005C87C 3C01C040 */  lui        $at, (0xC0400000 >> 16)
    /* 5D480 8005C880 44810000 */  mtc1       $at, $f0
    /* 5D484 8005C884 8CEE0000 */  lw         $t6, 0x0($a3)
    /* 5D488 8005C888 44801000 */  mtc1       $zero, $f2
    /* 5D48C 8005C88C 3C014040 */  lui        $at, (0x40400000 >> 16)
    /* 5D490 8005C890 E5C00000 */  swc1       $f0, 0x0($t6)
    /* 5D494 8005C894 8CEF0000 */  lw         $t7, 0x0($a3)
    /* 5D498 8005C898 44816000 */  mtc1       $at, $f12
    /* 5D49C 8005C89C 24040018 */  addiu      $a0, $zero, 0x18
    /* 5D4A0 8005C8A0 E5E20004 */  swc1       $f2, 0x4($t7)
    /* 5D4A4 8005C8A4 8CF80000 */  lw         $t8, 0x0($a3)
    /* 5D4A8 8005C8A8 E7000008 */  swc1       $f0, 0x8($t8)
    /* 5D4AC 8005C8AC 8CF90000 */  lw         $t9, 0x0($a3)
    /* 5D4B0 8005C8B0 E720000C */  swc1       $f0, 0xC($t9)
    /* 5D4B4 8005C8B4 8CE80000 */  lw         $t0, 0x0($a3)
    /* 5D4B8 8005C8B8 E5020010 */  swc1       $f2, 0x10($t0)
    /* 5D4BC 8005C8BC 8CE90000 */  lw         $t1, 0x0($a3)
    /* 5D4C0 8005C8C0 E52C0014 */  swc1       $f12, 0x14($t1)
    /* 5D4C4 8005C8C4 8CEA0000 */  lw         $t2, 0x0($a3)
    /* 5D4C8 8005C8C8 E54C0018 */  swc1       $f12, 0x18($t2)
    /* 5D4CC 8005C8CC 8CEB0000 */  lw         $t3, 0x0($a3)
    /* 5D4D0 8005C8D0 E562001C */  swc1       $f2, 0x1C($t3)
    /* 5D4D4 8005C8D4 8CEC0000 */  lw         $t4, 0x0($a3)
    /* 5D4D8 8005C8D8 E58C0020 */  swc1       $f12, 0x20($t4)
    /* 5D4DC 8005C8DC 8CED0000 */  lw         $t5, 0x0($a3)
    /* 5D4E0 8005C8E0 E5AC0024 */  swc1       $f12, 0x24($t5)
    /* 5D4E4 8005C8E4 8CEE0000 */  lw         $t6, 0x0($a3)
    /* 5D4E8 8005C8E8 E5C20028 */  swc1       $f2, 0x28($t6)
    /* 5D4EC 8005C8EC 8CEF0000 */  lw         $t7, 0x0($a3)
    /* 5D4F0 8005C8F0 E5E0002C */  swc1       $f0, 0x2C($t7)
    /* 5D4F4 8005C8F4 8CF80000 */  lw         $t8, 0x0($a3)
    /* 5D4F8 8005C8F8 E7000030 */  swc1       $f0, 0x30($t8)
    /* 5D4FC 8005C8FC 8CF90000 */  lw         $t9, 0x0($a3)
    /* 5D500 8005C900 E7220034 */  swc1       $f2, 0x34($t9)
    /* 5D504 8005C904 8CE80000 */  lw         $t0, 0x0($a3)
    /* 5D508 8005C908 E5000038 */  swc1       $f0, 0x38($t0)
    /* 5D50C 8005C90C 8CE90000 */  lw         $t1, 0x0($a3)
    /* 5D510 8005C910 E520003C */  swc1       $f0, 0x3C($t1)
    /* 5D514 8005C914 8CEA0000 */  lw         $t2, 0x0($a3)
    /* 5D518 8005C918 E5420040 */  swc1       $f2, 0x40($t2)
    /* 5D51C 8005C91C 8CEB0000 */  lw         $t3, 0x0($a3)
    /* 5D520 8005C920 E56C0044 */  swc1       $f12, 0x44($t3)
    /* 5D524 8005C924 8CEC0000 */  lw         $t4, 0x0($a3)
    /* 5D528 8005C928 E58C0048 */  swc1       $f12, 0x48($t4)
    /* 5D52C 8005C92C 8CED0000 */  lw         $t5, 0x0($a3)
    /* 5D530 8005C930 E5A2004C */  swc1       $f2, 0x4C($t5)
    /* 5D534 8005C934 8CEE0000 */  lw         $t6, 0x0($a3)
    /* 5D538 8005C938 E5CC0050 */  swc1       $f12, 0x50($t6)
    /* 5D53C 8005C93C 8CEF0000 */  lw         $t7, 0x0($a3)
    /* 5D540 8005C940 E5EC0054 */  swc1       $f12, 0x54($t7)
    /* 5D544 8005C944 8CF80000 */  lw         $t8, 0x0($a3)
    /* 5D548 8005C948 E7020058 */  swc1       $f2, 0x58($t8)
    /* 5D54C 8005C94C 8CF90000 */  lw         $t9, 0x0($a3)
    /* 5D550 8005C950 0C00F35F */  jal        texLoad
    /* 5D554 8005C954 E720005C */   swc1      $f0, 0x5C($t9)
    /* 5D558 8005C958 3C01800C */  lui        $at, %hi(D_800BCC68)
    /* 5D55C 8005C95C AC22CC68 */  sw         $v0, %lo(D_800BCC68)($at)
    /* 5D560 8005C960 0C00F35F */  jal        texLoad
    /* 5D564 8005C964 24040019 */   addiu     $a0, $zero, 0x19
    /* 5D568 8005C968 3C01800C */  lui        $at, %hi(D_800BCC6C)
    /* 5D56C 8005C96C AC22CC6C */  sw         $v0, %lo(D_800BCC6C)($at)
    /* 5D570 8005C970 0C00F35F */  jal        texLoad
    /* 5D574 8005C974 2404001A */   addiu     $a0, $zero, 0x1A
    /* 5D578 8005C978 3C01800C */  lui        $at, %hi(D_800BCC70)
    /* 5D57C 8005C97C AC22CC70 */  sw         $v0, %lo(D_800BCC70)($at)
    /* 5D580 8005C980 3C01800C */  lui        $at, %hi(D_800BCC78)
    /* 5D584 8005C984 A020CC78 */  sb         $zero, %lo(D_800BCC78)($at)
    /* 5D588 8005C988 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5D58C 8005C98C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 5D590 8005C990 03E00008 */  jr         $ra
    /* 5D594 8005C994 00000000 */   nop
endlabel footprintInit

/* Empties the footprint list. */
glabel footprintClear
    /* 5D598 8005C998 3C03800C */  lui        $v1, %hi(D_800BB590)
    /* 5D59C 8005C99C 3C04800C */  lui        $a0, %hi(D_800BCC10)
    /* 5D5A0 8005C9A0 2484CC10 */  addiu      $a0, $a0, %lo(D_800BCC10)
    /* 5D5A4 8005C9A4 2463B590 */  addiu      $v1, $v1, %lo(D_800BB590)
    /* 5D5A8 8005C9A8 3C02DF00 */  lui        $v0, (0xDF000000 >> 16)
  .L8005C9AC:
    /* 5D5AC 8005C9AC AC620000 */  sw         $v0, 0x0($v1)
    /* 5D5B0 8005C9B0 AC600004 */  sw         $zero, 0x4($v1)
    /* 5D5B4 8005C9B4 24630090 */  addiu      $v1, $v1, 0x90
    /* 5D5B8 8005C9B8 0064082B */  sltu       $at, $v1, $a0
    /* 5D5BC 8005C9BC AC60FFF4 */  sw         $zero, -0xC($v1)
    /* 5D5C0 8005C9C0 1420FFFA */  bnez       $at, .L8005C9AC
    /* 5D5C4 8005C9C4 A460FFF8 */   sh        $zero, -0x8($v1)
    /* 5D5C8 8005C9C8 44800000 */  mtc1       $zero, $f0
    /* 5D5CC 8005C9CC 3C01800C */  lui        $at, %hi(D_800BCC28)
    /* 5D5D0 8005C9D0 AC20CC28 */  sw         $zero, %lo(D_800BCC28)($at)
    /* 5D5D4 8005C9D4 3C01800C */  lui        $at, %hi(D_800BCC18)
    /* 5D5D8 8005C9D8 E420CC18 */  swc1       $f0, %lo(D_800BCC18)($at)
    /* 5D5DC 8005C9DC E420CC1C */  swc1       $f0, %lo(D_800BCC1C)($at)
    /* 5D5E0 8005C9E0 3C01800C */  lui        $at, %hi(D_800BCC24)
    /* 5D5E4 8005C9E4 A020CC24 */  sb         $zero, %lo(D_800BCC24)($at)
    /* 5D5E8 8005C9E8 E420CC20 */  swc1       $f0, %lo(D_800BCC20)($at)
    /* 5D5EC 8005C9EC 3C01800C */  lui        $at, %hi(D_800BCC3C)
    /* 5D5F0 8005C9F0 AC20CC3C */  sw         $zero, %lo(D_800BCC3C)($at)
    /* 5D5F4 8005C9F4 3C01800C */  lui        $at, %hi(D_800BCC2C)
    /* 5D5F8 8005C9F8 E420CC2C */  swc1       $f0, %lo(D_800BCC2C)($at)
    /* 5D5FC 8005C9FC 3C01800C */  lui        $at, %hi(D_800BCC30)
    /* 5D600 8005CA00 E420CC30 */  swc1       $f0, %lo(D_800BCC30)($at)
    /* 5D604 8005CA04 E420CC34 */  swc1       $f0, %lo(D_800BCC34)($at)
    /* 5D608 8005CA08 3C01800C */  lui        $at, %hi(D_800BCC38)
    /* 5D60C 8005CA0C A020CC38 */  sb         $zero, %lo(D_800BCC38)($at)
    /* 5D610 8005CA10 3C01800C */  lui        $at, %hi(D_800BCC50)
    /* 5D614 8005CA14 AC20CC50 */  sw         $zero, %lo(D_800BCC50)($at)
    /* 5D618 8005CA18 3C01800C */  lui        $at, %hi(D_800BCC40)
    /* 5D61C 8005CA1C E420CC40 */  swc1       $f0, %lo(D_800BCC40)($at)
    /* 5D620 8005CA20 E420CC44 */  swc1       $f0, %lo(D_800BCC44)($at)
    /* 5D624 8005CA24 3C01800C */  lui        $at, %hi(D_800BCC4C)
    /* 5D628 8005CA28 A020CC4C */  sb         $zero, %lo(D_800BCC4C)($at)
    /* 5D62C 8005CA2C E420CC48 */  swc1       $f0, %lo(D_800BCC48)($at)
    /* 5D630 8005CA30 3C01800C */  lui        $at, %hi(D_800BCC64)
    /* 5D634 8005CA34 AC20CC64 */  sw         $zero, %lo(D_800BCC64)($at)
    /* 5D638 8005CA38 3C01800C */  lui        $at, %hi(D_800BCC54)
    /* 5D63C 8005CA3C E420CC54 */  swc1       $f0, %lo(D_800BCC54)($at)
    /* 5D640 8005CA40 3C01800C */  lui        $at, %hi(D_800BCC58)
    /* 5D644 8005CA44 E420CC58 */  swc1       $f0, %lo(D_800BCC58)($at)
    /* 5D648 8005CA48 E420CC5C */  swc1       $f0, %lo(D_800BCC5C)($at)
    /* 5D64C 8005CA4C 3C01800C */  lui        $at, %hi(D_800BCC60)
    /* 5D650 8005CA50 A020CC60 */  sb         $zero, %lo(D_800BCC60)($at)
    /* 5D654 8005CA54 03E00008 */  jr         $ra
    /* 5D658 8005CA58 00000000 */   nop
endlabel footprintClear

/* Switches footprints on or off; off also clears them. */
glabel footprintSetEnabled
    /* 5D65C 8005CA5C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 5D660 8005CA60 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5D664 8005CA64 3C01800C */  lui        $at, %hi(D_800BCC78)
    /* 5D668 8005CA68 14800003 */  bnez       $a0, .L8005CA78
    /* 5D66C 8005CA6C A024CC78 */   sb        $a0, %lo(D_800BCC78)($at)
    /* 5D670 8005CA70 0C017266 */  jal        footprintClear
    /* 5D674 8005CA74 00000000 */   nop
  .L8005CA78:
    /* 5D678 8005CA78 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5D67C 8005CA7C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 5D680 8005CA80 03E00008 */  jr         $ra
    /* 5D684 8005CA84 00000000 */   nop
endlabel footprintSetEnabled

/* Asks for a footprint of an object at a position. */
glabel footprintAdd
    /* 5D688 8005CA88 AFA60008 */  sw         $a2, 0x8($sp)
    /* 5D68C 8005CA8C 30CE00FF */  andi       $t6, $a2, 0xFF
    /* 5D690 8005CA90 01C03025 */  or         $a2, $t6, $zero
    /* 5D694 8005CA94 3C0F800C */  lui        $t7, %hi(D_800BCC78)
    /* 5D698 8005CA98 91EFCC78 */  lbu        $t7, %lo(D_800BCC78)($t7)
    /* 5D69C 8005CA9C 3C028009 */  lui        $v0, %hi(D_80092FF8)
    /* 5D6A0 8005CAA0 11E00019 */  beqz       $t7, .L8005CB08
    /* 5D6A4 8005CAA4 00000000 */   nop
    /* 5D6A8 8005CAA8 8C422FF8 */  lw         $v0, %lo(D_80092FF8)($v0)
    /* 5D6AC 8005CAAC 3C19800C */  lui        $t9, %hi(D_800BCC18)
    /* 5D6B0 8005CAB0 2739CC18 */  addiu      $t9, $t9, %lo(D_800BCC18)
    /* 5D6B4 8005CAB4 0002C080 */  sll        $t8, $v0, 2
    /* 5D6B8 8005CAB8 0302C021 */  addu       $t8, $t8, $v0
    /* 5D6BC 8005CABC 0018C080 */  sll        $t8, $t8, 2
    /* 5D6C0 8005CAC0 03191821 */  addu       $v1, $t8, $t9
    /* 5D6C4 8005CAC4 AC640010 */  sw         $a0, 0x10($v1)
    /* 5D6C8 8005CAC8 C4A40000 */  lwc1       $f4, 0x0($a1)
    /* 5D6CC 8005CACC 3C018009 */  lui        $at, %hi(D_80092FF8)
    /* 5D6D0 8005CAD0 24420001 */  addiu      $v0, $v0, 0x1
    /* 5D6D4 8005CAD4 E4640000 */  swc1       $f4, 0x0($v1)
    /* 5D6D8 8005CAD8 C4880010 */  lwc1       $f8, 0x10($a0)
    /* 5D6DC 8005CADC C4A60004 */  lwc1       $f6, 0x4($a1)
    /* 5D6E0 8005CAE0 46083280 */  add.s      $f10, $f6, $f8
    /* 5D6E4 8005CAE4 E46A0004 */  swc1       $f10, 0x4($v1)
    /* 5D6E8 8005CAE8 C4B00008 */  lwc1       $f16, 0x8($a1)
    /* 5D6EC 8005CAEC A066000C */  sb         $a2, 0xC($v1)
    /* 5D6F0 8005CAF0 E4700008 */  swc1       $f16, 0x8($v1)
    /* 5D6F4 8005CAF4 AC222FF8 */  sw         $v0, %lo(D_80092FF8)($at)
    /* 5D6F8 8005CAF8 24010004 */  addiu      $at, $zero, 0x4
    /* 5D6FC 8005CAFC 14410002 */  bne        $v0, $at, .L8005CB08
    /* 5D700 8005CB00 3C018009 */   lui       $at, %hi(D_80092FF8)
    /* 5D704 8005CB04 AC202FF8 */  sw         $zero, %lo(D_80092FF8)($at)
  .L8005CB08:
    /* 5D708 8005CB08 03E00008 */  jr         $ra
    /* 5D70C 8005CB0C 00000000 */   nop
endlabel footprintAdd

/* Writes the display lists of an object's footprints. */
glabel footprintDrawAll
    /* 5D710 8005CB10 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 5D714 8005CB14 AFB10028 */  sw         $s1, 0x28($sp)
    /* 5D718 8005CB18 AFB00024 */  sw         $s0, 0x24($sp)
    /* 5D71C 8005CB1C 00808025 */  or         $s0, $a0, $zero
    /* 5D720 8005CB20 00A08825 */  or         $s1, $a1, $zero
    /* 5D724 8005CB24 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 5D728 8005CB28 86220046 */  lh         $v0, 0x46($s1)
    /* 5D72C 8005CB2C 02002025 */  or         $a0, $s0, $zero
    /* 5D730 8005CB30 00003025 */  or         $a2, $zero, $zero
    /* 5D734 8005CB34 10400007 */  beqz       $v0, .L8005CB54
    /* 5D738 8005CB38 2407001A */   addiu     $a3, $zero, 0x1A
    /* 5D73C 8005CB3C 2401001F */  addiu      $at, $zero, 0x1F
    /* 5D740 8005CB40 10410007 */  beq        $v0, $at, .L8005CB60
    /* 5D744 8005CB44 3C05800C */   lui       $a1, %hi(D_800BCC6C)
    /* 5D748 8005CB48 3C05800C */  lui        $a1, %hi(D_800BCC68)
    /* 5D74C 8005CB4C 10000005 */  b          .L8005CB64
    /* 5D750 8005CB50 8CA5CC68 */   lw        $a1, %lo(D_800BCC68)($a1)
  .L8005CB54:
    /* 5D754 8005CB54 3C05800C */  lui        $a1, %hi(D_800BCC68)
    /* 5D758 8005CB58 10000002 */  b          .L8005CB64
    /* 5D75C 8005CB5C 8CA5CC68 */   lw        $a1, %lo(D_800BCC68)($a1)
  .L8005CB60:
    /* 5D760 8005CB60 8CA5CC6C */  lw         $a1, %lo(D_800BCC6C)($a1)
  .L8005CB64:
    /* 5D764 8005CB64 240E0001 */  addiu      $t6, $zero, 0x1
    /* 5D768 8005CB68 AFAE0018 */  sw         $t6, 0x18($sp)
    /* 5D76C 8005CB6C AFA00010 */  sw         $zero, 0x10($sp)
    /* 5D770 8005CB70 0C00F863 */  jal        texSetup
    /* 5D774 8005CB74 AFA00014 */   sw        $zero, 0x14($sp)
    /* 5D778 8005CB78 3C05800C */  lui        $a1, %hi(D_800BB590)
    /* 5D77C 8005CB7C 3C07800C */  lui        $a3, %hi(D_800BB590)
    /* 5D780 8005CB80 00002025 */  or         $a0, $zero, $zero
    /* 5D784 8005CB84 24E7B590 */  addiu      $a3, $a3, %lo(D_800BB590)
    /* 5D788 8005CB88 24A5B590 */  addiu      $a1, $a1, %lo(D_800BB590)
    /* 5D78C 8005CB8C 24080028 */  addiu      $t0, $zero, 0x28
    /* 5D790 8005CB90 3C06DE00 */  lui        $a2, (0xDE000000 >> 16)
  .L8005CB94:
    /* 5D794 8005CB94 8CAF0080 */  lw         $t7, 0x80($a1)
    /* 5D798 8005CB98 0004C8C0 */  sll        $t9, $a0, 3
    /* 5D79C 8005CB9C 0324C821 */  addu       $t9, $t9, $a0
    /* 5D7A0 8005CBA0 162F0008 */  bne        $s1, $t7, .L8005CBC4
    /* 5D7A4 8005CBA4 000460C0 */   sll       $t4, $a0, 3
    /* 5D7A8 8005CBA8 8E030000 */  lw         $v1, 0x0($s0)
    /* 5D7AC 8005CBAC 0019C900 */  sll        $t9, $t9, 4
    /* 5D7B0 8005CBB0 00F94821 */  addu       $t1, $a3, $t9
    /* 5D7B4 8005CBB4 24780008 */  addiu      $t8, $v1, 0x8
    /* 5D7B8 8005CBB8 AE180000 */  sw         $t8, 0x0($s0)
    /* 5D7BC 8005CBBC AC690004 */  sw         $t1, 0x4($v1)
    /* 5D7C0 8005CBC0 AC660000 */  sw         $a2, 0x0($v1)
  .L8005CBC4:
    /* 5D7C4 8005CBC4 8CAA0110 */  lw         $t2, 0x110($a1)
    /* 5D7C8 8005CBC8 01846021 */  addu       $t4, $t4, $a0
    /* 5D7CC 8005CBCC 000C6100 */  sll        $t4, $t4, 4
    /* 5D7D0 8005CBD0 162A0008 */  bne        $s1, $t2, .L8005CBF4
    /* 5D7D4 8005CBD4 0004C8C0 */   sll       $t9, $a0, 3
    /* 5D7D8 8005CBD8 8E030000 */  lw         $v1, 0x0($s0)
    /* 5D7DC 8005CBDC 00EC6821 */  addu       $t5, $a3, $t4
    /* 5D7E0 8005CBE0 25AE0090 */  addiu      $t6, $t5, 0x90
    /* 5D7E4 8005CBE4 246B0008 */  addiu      $t3, $v1, 0x8
    /* 5D7E8 8005CBE8 AE0B0000 */  sw         $t3, 0x0($s0)
    /* 5D7EC 8005CBEC AC6E0004 */  sw         $t6, 0x4($v1)
    /* 5D7F0 8005CBF0 AC660000 */  sw         $a2, 0x0($v1)
  .L8005CBF4:
    /* 5D7F4 8005CBF4 8CAF01A0 */  lw         $t7, 0x1A0($a1)
    /* 5D7F8 8005CBF8 0324C821 */  addu       $t9, $t9, $a0
    /* 5D7FC 8005CBFC 0019C900 */  sll        $t9, $t9, 4
    /* 5D800 8005CC00 162F0008 */  bne        $s1, $t7, .L8005CC24
    /* 5D804 8005CC04 000468C0 */   sll       $t5, $a0, 3
    /* 5D808 8005CC08 8E030000 */  lw         $v1, 0x0($s0)
    /* 5D80C 8005CC0C 00F94821 */  addu       $t1, $a3, $t9
    /* 5D810 8005CC10 252A0120 */  addiu      $t2, $t1, 0x120
    /* 5D814 8005CC14 24780008 */  addiu      $t8, $v1, 0x8
    /* 5D818 8005CC18 AE180000 */  sw         $t8, 0x0($s0)
    /* 5D81C 8005CC1C AC6A0004 */  sw         $t2, 0x4($v1)
    /* 5D820 8005CC20 AC660000 */  sw         $a2, 0x0($v1)
  .L8005CC24:
    /* 5D824 8005CC24 8CAB0230 */  lw         $t3, 0x230($a1)
    /* 5D828 8005CC28 01A46821 */  addu       $t5, $t5, $a0
    /* 5D82C 8005CC2C 000D6900 */  sll        $t5, $t5, 4
    /* 5D830 8005CC30 562B0009 */  bnel       $s1, $t3, .L8005CC58
    /* 5D834 8005CC34 24840004 */   addiu     $a0, $a0, 0x4
    /* 5D838 8005CC38 8E030000 */  lw         $v1, 0x0($s0)
    /* 5D83C 8005CC3C 00ED7021 */  addu       $t6, $a3, $t5
    /* 5D840 8005CC40 25CF01B0 */  addiu      $t7, $t6, 0x1B0
    /* 5D844 8005CC44 246C0008 */  addiu      $t4, $v1, 0x8
    /* 5D848 8005CC48 AE0C0000 */  sw         $t4, 0x0($s0)
    /* 5D84C 8005CC4C AC6F0004 */  sw         $t7, 0x4($v1)
    /* 5D850 8005CC50 AC660000 */  sw         $a2, 0x0($v1)
    /* 5D854 8005CC54 24840004 */  addiu      $a0, $a0, 0x4
  .L8005CC58:
    /* 5D858 8005CC58 1488FFCE */  bne        $a0, $t0, .L8005CB94
    /* 5D85C 8005CC5C 24A50240 */   addiu     $a1, $a1, 0x240
    /* 5D860 8005CC60 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 5D864 8005CC64 8FB00024 */  lw         $s0, 0x24($sp)
    /* 5D868 8005CC68 8FB10028 */  lw         $s1, 0x28($sp)
    /* 5D86C 8005CC6C 03E00008 */  jr         $ra
    /* 5D870 8005CC70 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel footprintDrawAll

/* Makes the footprints that were asked for and draws them all. */
glabel footprintDraw
    /* 5D874 8005CC74 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 5D878 8005CC78 AFB20020 */  sw         $s2, 0x20($sp)
    /* 5D87C 8005CC7C 00A09025 */  or         $s2, $a1, $zero
    /* 5D880 8005CC80 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 5D884 8005CC84 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 5D888 8005CC88 AFB00018 */  sw         $s0, 0x18($sp)
    /* 5D88C 8005CC8C AFA40028 */  sw         $a0, 0x28($sp)
    /* 5D890 8005CC90 3C0E800C */  lui        $t6, %hi(D_800BCC78)
    /* 5D894 8005CC94 91CECC78 */  lbu        $t6, %lo(D_800BCC78)($t6)
    /* 5D898 8005CC98 3C0F8009 */  lui        $t7, %hi(D_80092FFC)
    /* 5D89C 8005CC9C 3C018009 */  lui        $at, %hi(D_80092A70)
    /* 5D8A0 8005CCA0 51C00032 */  beql       $t6, $zero, .L8005CD6C
    /* 5D8A4 8005CCA4 8FBF0024 */   lw        $ra, 0x24($sp)
    /* 5D8A8 8005CCA8 8DEF2FFC */  lw         $t7, %lo(D_80092FFC)($t7)
    /* 5D8AC 8005CCAC 11E00006 */  beqz       $t7, .L8005CCC8
    /* 5D8B0 8005CCB0 00000000 */   nop
    /* 5D8B4 8005CCB4 44800000 */  mtc1       $zero, $f0
    /* 5D8B8 8005CCB8 3C02800C */  lui        $v0, %hi(D_800BCC80)
    /* 5D8BC 8005CCBC 2442CC80 */  addiu      $v0, $v0, %lo(D_800BCC80)
    /* 5D8C0 8005CCC0 E4400000 */  swc1       $f0, 0x0($v0)
    /* 5D8C4 8005CCC4 E4400004 */  swc1       $f0, 0x4($v0)
  .L8005CCC8:
    /* 5D8C8 8005CCC8 3C02800C */  lui        $v0, %hi(D_800BCC80)
    /* 5D8CC 8005CCCC 2442CC80 */  addiu      $v0, $v0, %lo(D_800BCC80)
    /* 5D8D0 8005CCD0 C4440000 */  lwc1       $f4, 0x0($v0)
    /* 5D8D4 8005CCD4 C4202A70 */  lwc1       $f0, %lo(D_80092A70)($at)
    /* 5D8D8 8005CCD8 3C018009 */  lui        $at, %hi(D_80092A74)
    /* 5D8DC 8005CCDC 46040032 */  c.eq.s     $f0, $f4
    /* 5D8E0 8005CCE0 00000000 */  nop
    /* 5D8E4 8005CCE4 45020008 */  bc1fl      .L8005CD08
    /* 5D8E8 8005CCE8 E4400000 */   swc1      $f0, 0x0($v0)
    /* 5D8EC 8005CCEC C4262A74 */  lwc1       $f6, %lo(D_80092A74)($at)
    /* 5D8F0 8005CCF0 C4480004 */  lwc1       $f8, 0x4($v0)
    /* 5D8F4 8005CCF4 46083032 */  c.eq.s     $f6, $f8
    /* 5D8F8 8005CCF8 00000000 */  nop
    /* 5D8FC 8005CCFC 45010007 */  bc1t       .L8005CD1C
    /* 5D900 8005CD00 00000000 */   nop
    /* 5D904 8005CD04 E4400000 */  swc1       $f0, 0x0($v0)
  .L8005CD08:
    /* 5D908 8005CD08 3C018009 */  lui        $at, %hi(D_80092A74)
    /* 5D90C 8005CD0C C42A2A74 */  lwc1       $f10, %lo(D_80092A74)($at)
    /* 5D910 8005CD10 00002025 */  or         $a0, $zero, $zero
    /* 5D914 8005CD14 0C01737F */  jal        footprintShift
    /* 5D918 8005CD18 E44A0004 */   swc1      $f10, 0x4($v0)
  .L8005CD1C:
    /* 5D91C 8005CD1C 3C10800C */  lui        $s0, %hi(D_800BCC18)
    /* 5D920 8005CD20 3C11800C */  lui        $s1, %hi(D_800BCC68)
    /* 5D924 8005CD24 2631CC68 */  addiu      $s1, $s1, %lo(D_800BCC68)
    /* 5D928 8005CD28 2610CC18 */  addiu      $s0, $s0, %lo(D_800BCC18)
    /* 5D92C 8005CD2C 8E020010 */  lw         $v0, 0x10($s0)
  .L8005CD30:
    /* 5D930 8005CD30 50400006 */  beql       $v0, $zero, .L8005CD4C
    /* 5D934 8005CD34 26100014 */   addiu     $s0, $s0, 0x14
    /* 5D938 8005CD38 16420003 */  bne        $s2, $v0, .L8005CD48
    /* 5D93C 8005CD3C 02402025 */   or        $a0, $s2, $zero
    /* 5D940 8005CD40 0C0173D3 */  jal        footprintMake
    /* 5D944 8005CD44 02002825 */   or        $a1, $s0, $zero
  .L8005CD48:
    /* 5D948 8005CD48 26100014 */  addiu      $s0, $s0, 0x14
  .L8005CD4C:
    /* 5D94C 8005CD4C 5611FFF8 */  bnel       $s0, $s1, .L8005CD30
    /* 5D950 8005CD50 8E020010 */   lw        $v0, 0x10($s0)
    /* 5D954 8005CD54 8FA40028 */  lw         $a0, 0x28($sp)
    /* 5D958 8005CD58 0C0172C4 */  jal        footprintDrawAll
    /* 5D95C 8005CD5C 02402825 */   or        $a1, $s2, $zero
    /* 5D960 8005CD60 3C018009 */  lui        $at, %hi(D_80092FFC)
    /* 5D964 8005CD64 AC202FFC */  sw         $zero, %lo(D_80092FFC)($at)
    /* 5D968 8005CD68 8FBF0024 */  lw         $ra, 0x24($sp)
  .L8005CD6C:
    /* 5D96C 8005CD6C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 5D970 8005CD70 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 5D974 8005CD74 8FB20020 */  lw         $s2, 0x20($sp)
    /* 5D978 8005CD78 03E00008 */  jr         $ra
    /* 5D97C 8005CD7C 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel footprintDraw

/* Fades every footprint by 5 of 200. */
glabel footprintFade
    /* 5D980 8005CD80 3C03800C */  lui        $v1, %hi(D_800BB590)
    /* 5D984 8005CD84 3C04800C */  lui        $a0, %hi(D_800BB5A8)
    /* 5D988 8005CD88 3C07800C */  lui        $a3, %hi(D_800BCC28)
    /* 5D98C 8005CD8C 24E7CC28 */  addiu      $a3, $a3, %lo(D_800BCC28)
    /* 5D990 8005CD90 2484B5A8 */  addiu      $a0, $a0, %lo(D_800BB5A8)
    /* 5D994 8005CD94 2463B590 */  addiu      $v1, $v1, %lo(D_800BB590)
  .L8005CD98:
    /* 5D998 8005CD98 8C6E0084 */  lw         $t6, 0x84($v1)
    /* 5D99C 8005CD9C 51C00013 */  beql       $t6, $zero, .L8005CDEC
    /* 5D9A0 8005CDA0 24840090 */   addiu     $a0, $a0, 0x90
    /* 5D9A4 8005CDA4 846F0088 */  lh         $t7, 0x88($v1)
    /* 5D9A8 8005CDA8 24860010 */  addiu      $a2, $a0, 0x10
    /* 5D9AC 8005CDAC 25F8FFFB */  addiu      $t8, $t7, -0x5
    /* 5D9B0 8005CDB0 A4780088 */  sh         $t8, 0x88($v1)
    /* 5D9B4 8005CDB4 84650088 */  lh         $a1, 0x88($v1)
    /* 5D9B8 8005CDB8 04A30004 */  bgezl      $a1, .L8005CDCC
    /* 5D9BC 8005CDBC A085000F */   sb        $a1, 0xF($a0)
    /* 5D9C0 8005CDC0 A4600088 */  sh         $zero, 0x88($v1)
    /* 5D9C4 8005CDC4 84650088 */  lh         $a1, 0x88($v1)
    /* 5D9C8 8005CDC8 A085000F */  sb         $a1, 0xF($a0)
  .L8005CDCC:
    /* 5D9CC 8005CDCC 84790088 */  lh         $t9, 0x88($v1)
    /* 5D9D0 8005CDD0 24C20020 */  addiu      $v0, $a2, 0x20
    /* 5D9D4 8005CDD4 A0D9000F */  sb         $t9, 0xF($a2)
    /* 5D9D8 8005CDD8 84680088 */  lh         $t0, 0x88($v1)
    /* 5D9DC 8005CDDC A0C8001F */  sb         $t0, 0x1F($a2)
    /* 5D9E0 8005CDE0 84690088 */  lh         $t1, 0x88($v1)
    /* 5D9E4 8005CDE4 A049000F */  sb         $t1, 0xF($v0)
    /* 5D9E8 8005CDE8 24840090 */  addiu      $a0, $a0, 0x90
  .L8005CDEC:
    /* 5D9EC 8005CDEC 1487FFEA */  bne        $a0, $a3, .L8005CD98
    /* 5D9F0 8005CDF0 24630090 */   addiu     $v1, $v1, 0x90
    /* 5D9F4 8005CDF4 03E00008 */  jr         $ra
    /* 5D9F8 8005CDF8 00000000 */   nop
endlabel footprintFade

/* Moves all footprints when the map origin moves. */
glabel footprintShift
    /* 5D9FC 8005CDFC AFA40000 */  sw         $a0, 0x0($sp)
    /* 5DA00 8005CE00 3C03800C */  lui        $v1, %hi(D_800BB590)
    /* 5DA04 8005CE04 3C08800C */  lui        $t0, %hi(D_800BCC10)
    /* 5DA08 8005CE08 3C078009 */  lui        $a3, %hi(D_80092A74)
    /* 5DA0C 8005CE0C 3C068009 */  lui        $a2, %hi(D_80092A70)
    /* 5DA10 8005CE10 24C62A70 */  addiu      $a2, $a2, %lo(D_80092A70)
    /* 5DA14 8005CE14 24E72A74 */  addiu      $a3, $a3, %lo(D_80092A74)
    /* 5DA18 8005CE18 2508CC10 */  addiu      $t0, $t0, %lo(D_800BCC10)
    /* 5DA1C 8005CE1C 2463B590 */  addiu      $v1, $v1, %lo(D_800BB590)
    /* 5DA20 8005CE20 8C6E0084 */  lw         $t6, 0x84($v1)
  .L8005CE24:
    /* 5DA24 8005CE24 51C00045 */  beql       $t6, $zero, .L8005CF3C
    /* 5DA28 8005CE28 24630090 */   addiu     $v1, $v1, 0x90
    /* 5DA2C 8005CE2C C46C0078 */  lwc1       $f12, 0x78($v1)
    /* 5DA30 8005CE30 C4C40000 */  lwc1       $f4, 0x0($a2)
    /* 5DA34 8005CE34 C46E007C */  lwc1       $f14, 0x7C($v1)
    /* 5DA38 8005CE38 C4E60000 */  lwc1       $f6, 0x0($a3)
    /* 5DA3C 8005CE3C 460C2001 */  sub.s      $f0, $f4, $f12
    /* 5DA40 8005CE40 846F0018 */  lh         $t7, 0x18($v1)
    /* 5DA44 8005CE44 8469001C */  lh         $t1, 0x1C($v1)
    /* 5DA48 8005CE48 460E3081 */  sub.s      $f2, $f6, $f14
    /* 5DA4C 8005CE4C 448F8000 */  mtc1       $t7, $f16
    /* 5DA50 8005CE50 846F002C */  lh         $t7, 0x2C($v1)
    /* 5DA54 8005CE54 46006200 */  add.s      $f8, $f12, $f0
    /* 5DA58 8005CE58 846C0028 */  lh         $t4, 0x28($v1)
    /* 5DA5C 8005CE5C 24620048 */  addiu      $v0, $v1, 0x48
    /* 5DA60 8005CE60 46027280 */  add.s      $f10, $f14, $f2
    /* 5DA64 8005CE64 E4680078 */  swc1       $f8, 0x78($v1)
    /* 5DA68 8005CE68 44894000 */  mtc1       $t1, $f8
    /* 5DA6C 8005CE6C 468084A0 */  cvt.s.w    $f18, $f16
    /* 5DA70 8005CE70 E46A007C */  swc1       $f10, 0x7C($v1)
    /* 5DA74 8005CE74 84690038 */  lh         $t1, 0x38($v1)
    /* 5DA78 8005CE78 468042A0 */  cvt.s.w    $f10, $f8
    /* 5DA7C 8005CE7C 46009101 */  sub.s      $f4, $f18, $f0
    /* 5DA80 8005CE80 46025401 */  sub.s      $f16, $f10, $f2
    /* 5DA84 8005CE84 4600218D */  trunc.w.s  $f6, $f4
    /* 5DA88 8005CE88 448C2000 */  mtc1       $t4, $f4
    /* 5DA8C 8005CE8C 846C003C */  lh         $t4, 0x3C($v1)
    /* 5DA90 8005CE90 4600848D */  trunc.w.s  $f18, $f16
    /* 5DA94 8005CE94 448F8000 */  mtc1       $t7, $f16
    /* 5DA98 8005CE98 44193000 */  mfc1       $t9, $f6
    /* 5DA9C 8005CE9C 468021A0 */  cvt.s.w    $f6, $f4
    /* 5DAA0 8005CEA0 440B9000 */  mfc1       $t3, $f18
    /* 5DAA4 8005CEA4 A4790018 */  sh         $t9, 0x18($v1)
    /* 5DAA8 8005CEA8 A46B001C */  sh         $t3, 0x1C($v1)
    /* 5DAAC 8005CEAC 468084A0 */  cvt.s.w    $f18, $f16
    /* 5DAB0 8005CEB0 46003201 */  sub.s      $f8, $f6, $f0
    /* 5DAB4 8005CEB4 46029101 */  sub.s      $f4, $f18, $f2
    /* 5DAB8 8005CEB8 4600428D */  trunc.w.s  $f10, $f8
    /* 5DABC 8005CEBC 44894000 */  mtc1       $t1, $f8
    /* 5DAC0 8005CEC0 4600218D */  trunc.w.s  $f6, $f4
    /* 5DAC4 8005CEC4 448C2000 */  mtc1       $t4, $f4
    /* 5DAC8 8005CEC8 440E5000 */  mfc1       $t6, $f10
    /* 5DACC 8005CECC 468042A0 */  cvt.s.w    $f10, $f8
    /* 5DAD0 8005CED0 44193000 */  mfc1       $t9, $f6
    /* 5DAD4 8005CED4 A46E0028 */  sh         $t6, 0x28($v1)
    /* 5DAD8 8005CED8 A479002C */  sh         $t9, 0x2C($v1)
    /* 5DADC 8005CEDC 468021A0 */  cvt.s.w    $f6, $f4
    /* 5DAE0 8005CEE0 46005401 */  sub.s      $f16, $f10, $f0
    /* 5DAE4 8005CEE4 46023201 */  sub.s      $f8, $f6, $f2
    /* 5DAE8 8005CEE8 4600848D */  trunc.w.s  $f18, $f16
    /* 5DAEC 8005CEEC 4600428D */  trunc.w.s  $f10, $f8
    /* 5DAF0 8005CEF0 440B9000 */  mfc1       $t3, $f18
    /* 5DAF4 8005CEF4 440E5000 */  mfc1       $t6, $f10
    /* 5DAF8 8005CEF8 A46B0038 */  sh         $t3, 0x38($v1)
    /* 5DAFC 8005CEFC A46E003C */  sh         $t6, 0x3C($v1)
    /* 5DB00 8005CF00 84490004 */  lh         $t1, 0x4($v0)
    /* 5DB04 8005CF04 844F0000 */  lh         $t7, 0x0($v0)
    /* 5DB08 8005CF08 44894000 */  mtc1       $t1, $f8
    /* 5DB0C 8005CF0C 448F8000 */  mtc1       $t7, $f16
    /* 5DB10 8005CF10 468042A0 */  cvt.s.w    $f10, $f8
    /* 5DB14 8005CF14 468084A0 */  cvt.s.w    $f18, $f16
    /* 5DB18 8005CF18 46025401 */  sub.s      $f16, $f10, $f2
    /* 5DB1C 8005CF1C 46009101 */  sub.s      $f4, $f18, $f0
    /* 5DB20 8005CF20 4600848D */  trunc.w.s  $f18, $f16
    /* 5DB24 8005CF24 4600218D */  trunc.w.s  $f6, $f4
    /* 5DB28 8005CF28 440B9000 */  mfc1       $t3, $f18
    /* 5DB2C 8005CF2C 44193000 */  mfc1       $t9, $f6
    /* 5DB30 8005CF30 A44B0004 */  sh         $t3, 0x4($v0)
    /* 5DB34 8005CF34 A4590000 */  sh         $t9, 0x0($v0)
    /* 5DB38 8005CF38 24630090 */  addiu      $v1, $v1, 0x90
  .L8005CF3C:
    /* 5DB3C 8005CF3C 5468FFB9 */  bnel       $v1, $t0, .L8005CE24
    /* 5DB40 8005CF40 8C6E0084 */   lw        $t6, 0x84($v1)
    /* 5DB44 8005CF44 03E00008 */  jr         $ra
    /* 5DB48 8005CF48 00000000 */   nop
endlabel footprintShift

/* Places a footprint flat on the ground under a foot. */
glabel footprintMake
    /* 5DB4C 8005CF4C 27BDFF38 */  addiu      $sp, $sp, -0xC8
    /* 5DB50 8005CF50 F7B40020 */  sdc1       $f20, 0x20($sp)
    /* 5DB54 8005CF54 AFBE0048 */  sw         $fp, 0x48($sp)
    /* 5DB58 8005CF58 AFB40038 */  sw         $s4, 0x38($sp)
    /* 5DB5C 8005CF5C 3C068009 */  lui        $a2, %hi(D_80093000)
    /* 5DB60 8005CF60 4480A000 */  mtc1       $zero, $f20
    /* 5DB64 8005CF64 8CC63000 */  lw         $a2, %lo(D_80093000)($a2)
    /* 5DB68 8005CF68 00A0A025 */  or         $s4, $a1, $zero
    /* 5DB6C 8005CF6C 0080F025 */  or         $fp, $a0, $zero
    /* 5DB70 8005CF70 AFBF004C */  sw         $ra, 0x4C($sp)
    /* 5DB74 8005CF74 AFB70044 */  sw         $s7, 0x44($sp)
    /* 5DB78 8005CF78 AFB60040 */  sw         $s6, 0x40($sp)
    /* 5DB7C 8005CF7C AFB5003C */  sw         $s5, 0x3C($sp)
    /* 5DB80 8005CF80 AFB30034 */  sw         $s3, 0x34($sp)
    /* 5DB84 8005CF84 AFB20030 */  sw         $s2, 0x30($sp)
    /* 5DB88 8005CF88 AFB1002C */  sw         $s1, 0x2C($sp)
    /* 5DB8C 8005CF8C AFB00028 */  sw         $s0, 0x28($sp)
    /* 5DB90 8005CF90 E7B40068 */  swc1       $f20, 0x68($sp)
    /* 5DB94 8005CF94 E7B4006C */  swc1       $f20, 0x6C($sp)
    /* 5DB98 8005CF98 E7B40070 */  swc1       $f20, 0x70($sp)
    /* 5DB9C 8005CF9C 87CE0000 */  lh         $t6, 0x0($fp)
    /* 5DBA0 8005CFA0 24010027 */  addiu      $at, $zero, 0x27
    /* 5DBA4 8005CFA4 00009025 */  or         $s2, $zero, $zero
    /* 5DBA8 8005CFA8 A7AE0066 */  sh         $t6, 0x66($sp)
    /* 5DBAC 8005CFAC 00009825 */  or         $s3, $zero, $zero
    /* 5DBB0 8005CFB0 14C10003 */  bne        $a2, $at, .L8005CFC0
    /* 5DBB4 8005CFB4 AE800010 */   sw        $zero, 0x10($s4)
    /* 5DBB8 8005CFB8 3C018009 */  lui        $at, %hi(D_80093000)
    /* 5DBBC 8005CFBC AC203000 */  sw         $zero, %lo(D_80093000)($at)
  .L8005CFC0:
    /* 5DBC0 8005CFC0 3C028009 */  lui        $v0, %hi(D_80092BE0)
    /* 5DBC4 8005CFC4 8C422BE0 */  lw         $v0, %lo(D_80092BE0)($v0)
    /* 5DBC8 8005CFC8 C6840000 */  lwc1       $f4, 0x0($s4)
    /* 5DBCC 8005CFCC C6920008 */  lwc1       $f18, 0x8($s4)
    /* 5DBD0 8005CFD0 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 5DBD4 8005CFD4 8C490008 */  lw         $t1, 0x8($v0)
    /* 5DBD8 8005CFD8 3C0D8009 */  lui        $t5, %hi(D_80092C1C)
    /* 5DBDC 8005CFDC 448F3000 */  mtc1       $t7, $f6
    /* 5DBE0 8005CFE0 8DAD2C1C */  lw         $t5, %lo(D_80092C1C)($t5)
    /* 5DBE4 8005CFE4 3C078009 */  lui        $a3, %hi(D_80092BDC)
    /* 5DBE8 8005CFE8 46803220 */  cvt.s.w    $f8, $f6
    /* 5DBEC 8005CFEC 44893000 */  mtc1       $t1, $f6
    /* 5DBF0 8005CFF0 27AE0068 */  addiu      $t6, $sp, 0x68
    /* 5DBF4 8005CFF4 AFAE0014 */  sw         $t6, 0x14($sp)
    /* 5DBF8 8005CFF8 8CE72BDC */  lw         $a3, %lo(D_80092BDC)($a3)
    /* 5DBFC 8005CFFC 03C02025 */  or         $a0, $fp, $zero
    /* 5DC00 8005D000 46082281 */  sub.s      $f10, $f4, $f8
    /* 5DC04 8005D004 AFAD0010 */  sw         $t5, 0x10($sp)
    /* 5DC08 8005D008 46803120 */  cvt.s.w    $f4, $f6
    /* 5DC0C 8005D00C 4600540D */  trunc.w.s  $f16, $f10
    /* 5DC10 8005D010 46049201 */  sub.s      $f8, $f18, $f4
    /* 5DC14 8005D014 44058000 */  mfc1       $a1, $f16
    /* 5DC18 8005D018 4600428D */  trunc.w.s  $f10, $f8
    /* 5DC1C 8005D01C 0005CC00 */  sll        $t9, $a1, 16
    /* 5DC20 8005D020 00192C03 */  sra        $a1, $t9, 16
    /* 5DC24 8005D024 44065000 */  mfc1       $a2, $f10
    /* 5DC28 8005D028 00000000 */  nop
    /* 5DC2C 8005D02C 00065C00 */  sll        $t3, $a2, 16
    /* 5DC30 8005D030 0C01475A */  jal        geomGroundUnder
    /* 5DC34 8005D034 000B3403 */   sra       $a2, $t3, 16
    /* 5DC38 8005D038 104000CD */  beqz       $v0, .L8005D370
    /* 5DC3C 8005D03C C7AE006C */   lwc1      $f14, 0x6C($sp)
    /* 5DC40 8005D040 46147032 */  c.eq.s     $f14, $f20
    /* 5DC44 8005D044 C7AC0068 */  lwc1       $f12, 0x68($sp)
    /* 5DC48 8005D048 45010015 */  bc1t       .L8005D0A0
    /* 5DC4C 8005D04C 00000000 */   nop
    /* 5DC50 8005D050 46146032 */  c.eq.s     $f12, $f20
    /* 5DC54 8005D054 00000000 */  nop
    /* 5DC58 8005D058 45030008 */  bc1tl      .L8005D07C
    /* 5DC5C 8005D05C C7AC0070 */   lwc1      $f12, 0x70($sp)
    /* 5DC60 8005D060 0C005838 */  jal        arctan2f
    /* 5DC64 8005D064 00000000 */   nop
    /* 5DC68 8005D068 00029400 */  sll        $s2, $v0, 16
    /* 5DC6C 8005D06C 00127C03 */  sra        $t7, $s2, 16
    /* 5DC70 8005D070 01E09025 */  or         $s2, $t7, $zero
    /* 5DC74 8005D074 C7AE006C */  lwc1       $f14, 0x6C($sp)
    /* 5DC78 8005D078 C7AC0070 */  lwc1       $f12, 0x70($sp)
  .L8005D07C:
    /* 5DC7C 8005D07C 46146032 */  c.eq.s     $f12, $f20
    /* 5DC80 8005D080 00000000 */  nop
    /* 5DC84 8005D084 45010006 */  bc1t       .L8005D0A0
    /* 5DC88 8005D088 00000000 */   nop
    /* 5DC8C 8005D08C 0C005838 */  jal        arctan2f
    /* 5DC90 8005D090 00000000 */   nop
    /* 5DC94 8005D094 00029C00 */  sll        $s3, $v0, 16
    /* 5DC98 8005D098 0013C403 */  sra        $t8, $s3, 16
    /* 5DC9C 8005D09C 03009825 */  or         $s3, $t8, $zero
  .L8005D0A0:
    /* 5DCA0 8005D0A0 3C068009 */  lui        $a2, %hi(D_80093000)
    /* 5DCA4 8005D0A4 8CC63000 */  lw         $a2, %lo(D_80093000)($a2)
    /* 5DCA8 8005D0A8 3C08800C */  lui        $t0, %hi(D_800BB590)
    /* 5DCAC 8005D0AC 2508B590 */  addiu      $t0, $t0, %lo(D_800BB590)
    /* 5DCB0 8005D0B0 0006C8C0 */  sll        $t9, $a2, 3
    /* 5DCB4 8005D0B4 0326C821 */  addu       $t9, $t9, $a2
    /* 5DCB8 8005D0B8 0019C900 */  sll        $t9, $t9, 4
    /* 5DCBC 8005D0BC 03281021 */  addu       $v0, $t9, $t0
    /* 5DCC0 8005D0C0 3C168009 */  lui        $s6, %hi(D_80092A70)
    /* 5DCC4 8005D0C4 3C178009 */  lui        $s7, %hi(D_80092A74)
    /* 5DCC8 8005D0C8 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 5DCCC 8005D0CC 44810000 */  mtc1       $at, $f0
    /* 5DCD0 8005D0D0 26F72A74 */  addiu      $s7, $s7, %lo(D_80092A74)
    /* 5DCD4 8005D0D4 26D62A70 */  addiu      $s6, $s6, %lo(D_80092A70)
    /* 5DCD8 8005D0D8 C6D00000 */  lwc1       $f16, 0x0($s6)
    /* 5DCDC 8005D0DC C6E60000 */  lwc1       $f6, 0x0($s7)
    /* 5DCE0 8005D0E0 87AC0066 */  lh         $t4, 0x66($sp)
    /* 5DCE4 8005D0E4 AC5E0080 */  sw         $fp, 0x80($v0)
    /* 5DCE8 8005D0E8 E7B400A0 */  swc1       $f20, 0xA0($sp)
    /* 5DCEC 8005D0EC E7B400A4 */  swc1       $f20, 0xA4($sp)
    /* 5DCF0 8005D0F0 E7B400A8 */  swc1       $f20, 0xA8($sp)
    /* 5DCF4 8005D0F4 00125823 */  negu       $t3, $s2
    /* 5DCF8 8005D0F8 E7B40088 */  swc1       $f20, 0x88($sp)
    /* 5DCFC 8005D0FC E7B4008C */  swc1       $f20, 0x8C($sp)
    /* 5DD00 8005D100 E7B40090 */  swc1       $f20, 0x90($sp)
    /* 5DD04 8005D104 240900C8 */  addiu      $t1, $zero, 0xC8
    /* 5DD08 8005D108 240A0001 */  addiu      $t2, $zero, 0x1
    /* 5DD0C 8005D10C A7B30096 */  sh         $s3, 0x96($sp)
    /* 5DD10 8005D110 3C1E800C */  lui        $fp, %hi(D_800BCC10)
    /* 5DD14 8005D114 4481A000 */  mtc1       $at, $f20
    /* 5DD18 8005D118 24500018 */  addiu      $s0, $v0, 0x18
    /* 5DD1C 8005D11C 24550058 */  addiu      $s5, $v0, 0x58
    /* 5DD20 8005D120 AFA200B8 */  sw         $v0, 0xB8($sp)
    /* 5DD24 8005D124 A4490088 */  sh         $t1, 0x88($v0)
    /* 5DD28 8005D128 AC4A0084 */  sw         $t2, 0x84($v0)
    /* 5DD2C 8005D12C A7AB0098 */  sh         $t3, 0x98($sp)
    /* 5DD30 8005D130 A7A00094 */  sh         $zero, 0x94($sp)
    /* 5DD34 8005D134 A7A00080 */  sh         $zero, 0x80($sp)
    /* 5DD38 8005D138 A7A0007E */  sh         $zero, 0x7E($sp)
    /* 5DD3C 8005D13C 27DECC10 */  addiu      $fp, $fp, %lo(D_800BCC10)
    /* 5DD40 8005D140 241300E1 */  addiu      $s3, $zero, 0xE1
    /* 5DD44 8005D144 27B200AC */  addiu      $s2, $sp, 0xAC
    /* 5DD48 8005D148 00008825 */  or         $s1, $zero, $zero
    /* 5DD4C 8005D14C E7A0009C */  swc1       $f0, 0x9C($sp)
    /* 5DD50 8005D150 E7A00084 */  swc1       $f0, 0x84($sp)
    /* 5DD54 8005D154 E4500078 */  swc1       $f16, 0x78($v0)
    /* 5DD58 8005D158 E446007C */  swc1       $f6, 0x7C($v0)
    /* 5DD5C 8005D15C A7AC007C */  sh         $t4, 0x7C($sp)
  .L8005D160:
    /* 5DD60 8005D160 8FCD0000 */  lw         $t5, 0x0($fp)
    /* 5DD64 8005D164 27A4007C */  addiu      $a0, $sp, 0x7C
    /* 5DD68 8005D168 02402825 */  or         $a1, $s2, $zero
    /* 5DD6C 8005D16C 01B11021 */  addu       $v0, $t5, $s1
    /* 5DD70 8005D170 C4520000 */  lwc1       $f18, 0x0($v0)
    /* 5DD74 8005D174 E7B200AC */  swc1       $f18, 0xAC($sp)
    /* 5DD78 8005D178 C4440004 */  lwc1       $f4, 0x4($v0)
    /* 5DD7C 8005D17C E7A400B0 */  swc1       $f4, 0xB0($sp)
    /* 5DD80 8005D180 C4480008 */  lwc1       $f8, 0x8($v0)
    /* 5DD84 8005D184 0C00576B */  jal        vec3fRotate
    /* 5DD88 8005D188 E7A800B4 */   swc1      $f8, 0xB4($sp)
    /* 5DD8C 8005D18C 27A40094 */  addiu      $a0, $sp, 0x94
    /* 5DD90 8005D190 0C00576B */  jal        vec3fRotate
    /* 5DD94 8005D194 02402825 */   or        $a1, $s2, $zero
    /* 5DD98 8005D198 C7AA00AC */  lwc1       $f10, 0xAC($sp)
    /* 5DD9C 8005D19C C6900000 */  lwc1       $f16, 0x0($s4)
    /* 5DDA0 8005D1A0 C6D20000 */  lwc1       $f18, 0x0($s6)
    /* 5DDA4 8005D1A4 3C068009 */  lui        $a2, %hi(D_80093000)
    /* 5DDA8 8005D1A8 46105180 */  add.s      $f6, $f10, $f16
    /* 5DDAC 8005D1AC 8CC63000 */  lw         $a2, %lo(D_80093000)($a2)
    /* 5DDB0 8005D1B0 240A00FF */  addiu      $t2, $zero, 0xFF
    /* 5DDB4 8005D1B4 3C0C800C */  lui        $t4, %hi(D_800BB618)
    /* 5DDB8 8005D1B8 46123101 */  sub.s      $f4, $f6, $f18
    /* 5DDBC 8005D1BC 000658C0 */  sll        $t3, $a2, 3
    /* 5DDC0 8005D1C0 01665821 */  addu       $t3, $t3, $a2
    /* 5DDC4 8005D1C4 000B5900 */  sll        $t3, $t3, 4
    /* 5DDC8 8005D1C8 4600220D */  trunc.w.s  $f8, $f4
    /* 5DDCC 8005D1CC 018B6021 */  addu       $t4, $t4, $t3
    /* 5DDD0 8005D1D0 2631000C */  addiu      $s1, $s1, 0xC
    /* 5DDD4 8005D1D4 24010030 */  addiu      $at, $zero, 0x30
    /* 5DDD8 8005D1D8 440F4000 */  mfc1       $t7, $f8
    /* 5DDDC 8005D1DC 26100010 */  addiu      $s0, $s0, 0x10
    /* 5DDE0 8005D1E0 A60FFFF0 */  sh         $t7, -0x10($s0)
    /* 5DDE4 8005D1E4 C6900004 */  lwc1       $f16, 0x4($s4)
    /* 5DDE8 8005D1E8 C7AA00B0 */  lwc1       $f10, 0xB0($sp)
    /* 5DDEC 8005D1EC 46105180 */  add.s      $f6, $f10, $f16
    /* 5DDF0 8005D1F0 46143480 */  add.s      $f18, $f6, $f20
    /* 5DDF4 8005D1F4 4600910D */  trunc.w.s  $f4, $f18
    /* 5DDF8 8005D1F8 44192000 */  mfc1       $t9, $f4
    /* 5DDFC 8005D1FC 00000000 */  nop
    /* 5DE00 8005D200 A619FFF2 */  sh         $t9, -0xE($s0)
    /* 5DE04 8005D204 C68A0008 */  lwc1       $f10, 0x8($s4)
    /* 5DE08 8005D208 C7A800B4 */  lwc1       $f8, 0xB4($sp)
    /* 5DE0C 8005D20C C6E60000 */  lwc1       $f6, 0x0($s7)
    /* 5DE10 8005D210 A20AFFFC */  sb         $t2, -0x4($s0)
    /* 5DE14 8005D214 460A4400 */  add.s      $f16, $f8, $f10
    /* 5DE18 8005D218 A213FFFD */  sb         $s3, -0x3($s0)
    /* 5DE1C 8005D21C A213FFFE */  sb         $s3, -0x2($s0)
    /* 5DE20 8005D220 46068481 */  sub.s      $f18, $f16, $f6
    /* 5DE24 8005D224 4600910D */  trunc.w.s  $f4, $f18
    /* 5DE28 8005D228 44092000 */  mfc1       $t1, $f4
    /* 5DE2C 8005D22C 00000000 */  nop
    /* 5DE30 8005D230 A609FFF4 */  sh         $t1, -0xC($s0)
    /* 5DE34 8005D234 858CB618 */  lh         $t4, %lo(D_800BB618)($t4)
    /* 5DE38 8005D238 1621FFC9 */  bne        $s1, $at, .L8005D160
    /* 5DE3C 8005D23C A20CFFFF */   sb        $t4, -0x1($s0)
    /* 5DE40 8005D240 24020400 */  addiu      $v0, $zero, 0x400
    /* 5DE44 8005D244 A600FFC8 */  sh         $zero, -0x38($s0)
    /* 5DE48 8005D248 A602FFCA */  sh         $v0, -0x36($s0)
    /* 5DE4C 8005D24C A600FFD8 */  sh         $zero, -0x28($s0)
    /* 5DE50 8005D250 A600FFDA */  sh         $zero, -0x26($s0)
    /* 5DE54 8005D254 A602FFE8 */  sh         $v0, -0x18($s0)
    /* 5DE58 8005D258 A600FFEA */  sh         $zero, -0x16($s0)
    /* 5DE5C 8005D25C A602FFF8 */  sh         $v0, -0x8($s0)
    /* 5DE60 8005D260 A602FFFA */  sh         $v0, -0x6($s0)
    /* 5DE64 8005D264 9283000C */  lbu        $v1, 0xC($s4)
    /* 5DE68 8005D268 24010001 */  addiu      $at, $zero, 0x1
    /* 5DE6C 8005D26C 2610FFC0 */  addiu      $s0, $s0, -0x40
    /* 5DE70 8005D270 1461000C */  bne        $v1, $at, .L8005D2A4
    /* 5DE74 8005D274 3C090100 */   lui       $t1, (0x1004008 >> 16)
    /* 5DE78 8005D278 24020002 */  addiu      $v0, $zero, 0x2
    /* 5DE7C 8005D27C 240D0001 */  addiu      $t5, $zero, 0x1
    /* 5DE80 8005D280 240E0003 */  addiu      $t6, $zero, 0x3
    /* 5DE84 8005D284 A2A00001 */  sb         $zero, 0x1($s5)
    /* 5DE88 8005D288 A2AD0002 */  sb         $t5, 0x2($s5)
    /* 5DE8C 8005D28C A2A20003 */  sb         $v0, 0x3($s5)
    /* 5DE90 8005D290 26B50010 */  addiu      $s5, $s5, 0x10
    /* 5DE94 8005D294 A2A00001 */  sb         $zero, 0x1($s5)
    /* 5DE98 8005D298 A2A20002 */  sb         $v0, 0x2($s5)
    /* 5DE9C 8005D29C 1000000D */  b          .L8005D2D4
    /* 5DEA0 8005D2A0 A2AE0003 */   sb        $t6, 0x3($s5)
  .L8005D2A4:
    /* 5DEA4 8005D2A4 24010002 */  addiu      $at, $zero, 0x2
    /* 5DEA8 8005D2A8 1461000A */  bne        $v1, $at, .L8005D2D4
    /* 5DEAC 8005D2AC 24020002 */   addiu     $v0, $zero, 0x2
    /* 5DEB0 8005D2B0 240F0001 */  addiu      $t7, $zero, 0x1
    /* 5DEB4 8005D2B4 24180003 */  addiu      $t8, $zero, 0x3
    /* 5DEB8 8005D2B8 A2A00001 */  sb         $zero, 0x1($s5)
    /* 5DEBC 8005D2BC A2AF0002 */  sb         $t7, 0x2($s5)
    /* 5DEC0 8005D2C0 A2A20003 */  sb         $v0, 0x3($s5)
    /* 5DEC4 8005D2C4 26B50010 */  addiu      $s5, $s5, 0x10
    /* 5DEC8 8005D2C8 A2A00001 */  sb         $zero, 0x1($s5)
    /* 5DECC 8005D2CC A2A20002 */  sb         $v0, 0x2($s5)
    /* 5DED0 8005D2D0 A2B80003 */  sb         $t8, 0x3($s5)
  .L8005D2D4:
    /* 5DED4 8005D2D4 26B5FFF0 */  addiu      $s5, $s5, -0x10
    /* 5DED8 8005D2D8 8FB900B8 */  lw         $t9, 0xB8($sp)
    /* 5DEDC 8005D2DC 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 5DEE0 8005D2E0 02015021 */  addu       $t2, $s0, $at
    /* 5DEE4 8005D2E4 27280008 */  addiu      $t0, $t9, 0x8
    /* 5DEE8 8005D2E8 AFA800B8 */  sw         $t0, 0xB8($sp)
    /* 5DEEC 8005D2EC 35294008 */  ori        $t1, $t1, (0x1004008 & 0xFFFF)
    /* 5DEF0 8005D2F0 AF290000 */  sw         $t1, 0x0($t9)
    /* 5DEF4 8005D2F4 AF2A0004 */  sw         $t2, 0x4($t9)
    /* 5DEF8 8005D2F8 27A400B8 */  addiu      $a0, $sp, 0xB8
    /* 5DEFC 8005D2FC 02A02825 */  or         $a1, $s5, $zero
    /* 5DF00 8005D300 0C01063A */  jal        dlTriangles
    /* 5DF04 8005D304 24060002 */   addiu     $a2, $zero, 0x2
    /* 5DF08 8005D308 3C068009 */  lui        $a2, %hi(D_80093000)
    /* 5DF0C 8005D30C 8CC63000 */  lw         $a2, %lo(D_80093000)($a2)
    /* 5DF10 8005D310 8FAB00B8 */  lw         $t3, 0xB8($sp)
    /* 5DF14 8005D314 3C0DDF00 */  lui        $t5, (0xDF000000 >> 16)
    /* 5DF18 8005D318 24C60001 */  addiu      $a2, $a2, 0x1
    /* 5DF1C 8005D31C 256C0008 */  addiu      $t4, $t3, 0x8
    /* 5DF20 8005D320 AFAC00B8 */  sw         $t4, 0xB8($sp)
    /* 5DF24 8005D324 AD600004 */  sw         $zero, 0x4($t3)
    /* 5DF28 8005D328 AD6D0000 */  sw         $t5, 0x0($t3)
    /* 5DF2C 8005D32C 24010027 */  addiu      $at, $zero, 0x27
    /* 5DF30 8005D330 14C10006 */  bne        $a2, $at, .L8005D34C
    /* 5DF34 8005D334 000670C0 */   sll       $t6, $a2, 3
    /* 5DF38 8005D338 3C018009 */  lui        $at, %hi(D_80093000)
    /* 5DF3C 8005D33C AC263000 */  sw         $a2, %lo(D_80093000)($at)
    /* 5DF40 8005D340 3C01800C */  lui        $at, %hi(D_800BB614)
    /* 5DF44 8005D344 10000008 */  b          .L8005D368
    /* 5DF48 8005D348 AC20B614 */   sw        $zero, %lo(D_800BB614)($at)
  .L8005D34C:
    /* 5DF4C 8005D34C 01C67021 */  addu       $t6, $t6, $a2
    /* 5DF50 8005D350 000E7100 */  sll        $t6, $t6, 4
    /* 5DF54 8005D354 3C01800C */  lui        $at, %hi(D_800BB614)
    /* 5DF58 8005D358 002E0821 */  addu       $at, $at, $t6
    /* 5DF5C 8005D35C AC20B614 */  sw         $zero, %lo(D_800BB614)($at)
    /* 5DF60 8005D360 3C018009 */  lui        $at, %hi(D_80093000)
    /* 5DF64 8005D364 AC263000 */  sw         $a2, %lo(D_80093000)($at)
  .L8005D368:
    /* 5DF68 8005D368 0C017360 */  jal        footprintFade
    /* 5DF6C 8005D36C 00000000 */   nop
  .L8005D370:
    /* 5DF70 8005D370 8FBF004C */  lw         $ra, 0x4C($sp)
    /* 5DF74 8005D374 D7B40020 */  ldc1       $f20, 0x20($sp)
    /* 5DF78 8005D378 8FB00028 */  lw         $s0, 0x28($sp)
    /* 5DF7C 8005D37C 8FB1002C */  lw         $s1, 0x2C($sp)
    /* 5DF80 8005D380 8FB20030 */  lw         $s2, 0x30($sp)
    /* 5DF84 8005D384 8FB30034 */  lw         $s3, 0x34($sp)
    /* 5DF88 8005D388 8FB40038 */  lw         $s4, 0x38($sp)
    /* 5DF8C 8005D38C 8FB5003C */  lw         $s5, 0x3C($sp)
    /* 5DF90 8005D390 8FB60040 */  lw         $s6, 0x40($sp)
    /* 5DF94 8005D394 8FB70044 */  lw         $s7, 0x44($sp)
    /* 5DF98 8005D398 8FBE0048 */  lw         $fp, 0x48($sp)
    /* 5DF9C 8005D39C 03E00008 */  jr         $ra
    /* 5DFA0 8005D3A0 27BD00C8 */   addiu     $sp, $sp, 0xC8
endlabel footprintMake

/* one of five sound tables; Sabre_setup takes 3 to 5 */
glabel objGetPlayerSounds
    /* 5DFA4 8005D3A4 2C810006 */  sltiu      $at, $a0, 0x6
    /* 5DFA8 8005D3A8 10200015 */  beqz       $at, .L8005D400
    /* 5DFAC 8005D3AC 00047080 */   sll       $t6, $a0, 2
    /* 5DFB0 8005D3B0 3C01800A */  lui        $at, %hi(jtbl_8009ACC0)
    /* 5DFB4 8005D3B4 002E0821 */  addu       $at, $at, $t6
    /* 5DFB8 8005D3B8 8C2EACC0 */  lw         $t6, %lo(jtbl_8009ACC0)($at)
    /* 5DFBC 8005D3BC 01C00008 */  jr         $t6
    /* 5DFC0 8005D3C0 00000000 */   nop
  jlabel .L8005D3C4
    /* 5DFC4 8005D3C4 3C028009 */  lui        $v0, %hi(D_80092EC4)
    /* 5DFC8 8005D3C8 03E00008 */  jr         $ra
    /* 5DFCC 8005D3CC 24422EC4 */   addiu     $v0, $v0, %lo(D_80092EC4)
  jlabel .L8005D3D0
    /* 5DFD0 8005D3D0 3C028009 */  lui        $v0, %hi(D_80092F0C)
    /* 5DFD4 8005D3D4 03E00008 */  jr         $ra
    /* 5DFD8 8005D3D8 24422F0C */   addiu     $v0, $v0, %lo(D_80092F0C)
  jlabel .L8005D3DC
    /* 5DFDC 8005D3DC 3C028009 */  lui        $v0, %hi(D_80092F54)
    /* 5DFE0 8005D3E0 03E00008 */  jr         $ra
    /* 5DFE4 8005D3E4 24422F54 */   addiu     $v0, $v0, %lo(D_80092F54)
  jlabel .L8005D3E8
    /* 5DFE8 8005D3E8 3C028009 */  lui        $v0, %hi(D_80092F9C)
    /* 5DFEC 8005D3EC 03E00008 */  jr         $ra
    /* 5DFF0 8005D3F0 24422F9C */   addiu     $v0, $v0, %lo(D_80092F9C)
  jlabel .L8005D3F4
    /* 5DFF4 8005D3F4 3C028009 */  lui        $v0, %hi(D_80092FE4)
    /* 5DFF8 8005D3F8 03E00008 */  jr         $ra
    /* 5DFFC 8005D3FC 24422FE4 */   addiu     $v0, $v0, %lo(D_80092FE4)
  jlabel .L8005D400
    /* 5E000 8005D400 3C028009 */  lui        $v0, %hi(D_80092F54)
    /* 5E004 8005D404 24422F54 */  addiu      $v0, $v0, %lo(D_80092F54)
    /* 5E008 8005D408 03E00008 */  jr         $ra
    /* 5E00C 8005D40C 00000000 */   nop
endlabel objGetPlayerSounds

/* DKR 61% (video_init). */
glabel viInit
    /* 5E010 8005D410 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 5E014 8005D414 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5E018 8005D418 AFA40018 */  sw         $a0, 0x18($sp)
    /* 5E01C 8005D41C AFA5001C */  sw         $a1, 0x1C($sp)
    /* 5E020 8005D420 AFA60020 */  sw         $a2, 0x20($sp)
    /* 5E024 8005D424 3C028000 */  lui        $v0, %hi(osTvType)
    /* 5E028 8005D428 8C420300 */  lw         $v0, %lo(osTvType)($v0)
    /* 5E02C 8005D42C 1440000C */  bnez       $v0, .L8005D460
    /* 5E030 8005D430 240E0032 */   addiu     $t6, $zero, 0x32
    /* 5E034 8005D434 3C01800C */  lui        $at, %hi(D_800BCE28)
    /* 5E038 8005D438 AC2ECE28 */  sw         $t6, %lo(D_800BCE28)($at)
    /* 5E03C 8005D43C 3C01800A */  lui        $at, %hi(D_8009AD64)
    /* 5E040 8005D440 C424AD64 */  lwc1       $f4, %lo(D_8009AD64)($at)
    /* 5E044 8005D444 3C01800C */  lui        $at, %hi(D_800BCE30)
    /* 5E048 8005D448 E424CE30 */  swc1       $f4, %lo(D_800BCE30)($at)
    /* 5E04C 8005D44C 3C01800A */  lui        $at, %hi(D_8009AD68)
    /* 5E050 8005D450 C426AD68 */  lwc1       $f6, %lo(D_8009AD68)($at)
    /* 5E054 8005D454 3C01800C */  lui        $at, %hi(D_800BCCB8)
    /* 5E058 8005D458 1000001A */  b          .L8005D4C4
    /* 5E05C 8005D45C E426CCB8 */   swc1      $f6, %lo(D_800BCCB8)($at)
  .L8005D460:
    /* 5E060 8005D460 24010002 */  addiu      $at, $zero, 0x2
    /* 5E064 8005D464 1441000D */  bne        $v0, $at, .L8005D49C
    /* 5E068 8005D468 2418003C */   addiu     $t8, $zero, 0x3C
    /* 5E06C 8005D46C 240F003C */  addiu      $t7, $zero, 0x3C
    /* 5E070 8005D470 3C01800C */  lui        $at, %hi(D_800BCE28)
    /* 5E074 8005D474 AC2FCE28 */  sw         $t7, %lo(D_800BCE28)($at)
    /* 5E078 8005D478 3C01800A */  lui        $at, %hi(D_8009AD6C)
    /* 5E07C 8005D47C C428AD6C */  lwc1       $f8, %lo(D_8009AD6C)($at)
    /* 5E080 8005D480 3C01800C */  lui        $at, %hi(D_800BCE30)
    /* 5E084 8005D484 E428CE30 */  swc1       $f8, %lo(D_800BCE30)($at)
    /* 5E088 8005D488 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 5E08C 8005D48C 44815000 */  mtc1       $at, $f10
    /* 5E090 8005D490 3C01800C */  lui        $at, %hi(D_800BCCB8)
    /* 5E094 8005D494 1000000B */  b          .L8005D4C4
    /* 5E098 8005D498 E42ACCB8 */   swc1      $f10, %lo(D_800BCCB8)($at)
  .L8005D49C:
    /* 5E09C 8005D49C 3C01800C */  lui        $at, %hi(D_800BCE28)
    /* 5E0A0 8005D4A0 AC38CE28 */  sw         $t8, %lo(D_800BCE28)($at)
    /* 5E0A4 8005D4A4 3C01800A */  lui        $at, %hi(D_8009AD70)
    /* 5E0A8 8005D4A8 C430AD70 */  lwc1       $f16, %lo(D_8009AD70)($at)
    /* 5E0AC 8005D4AC 3C01800C */  lui        $at, %hi(D_800BCE30)
    /* 5E0B0 8005D4B0 E430CE30 */  swc1       $f16, %lo(D_800BCE30)($at)
    /* 5E0B4 8005D4B4 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 5E0B8 8005D4B8 44819000 */  mtc1       $at, $f18
    /* 5E0BC 8005D4BC 3C01800C */  lui        $at, %hi(D_800BCCB8)
    /* 5E0C0 8005D4C0 E432CCB8 */  swc1       $f18, %lo(D_800BCCB8)($at)
  .L8005D4C4:
    /* 5E0C4 8005D4C4 8FB90020 */  lw         $t9, 0x20($sp)
    /* 5E0C8 8005D4C8 13200014 */  beqz       $t9, .L8005D51C
    /* 5E0CC 8005D4CC 00000000 */   nop
    /* 5E0D0 8005D4D0 14400012 */  bnez       $v0, .L8005D51C
    /* 5E0D4 8005D4D4 3C038009 */   lui       $v1, %hi(D_80093060)
    /* 5E0D8 8005D4D8 3C028009 */  lui        $v0, %hi(D_80093020)
    /* 5E0DC 8005D4DC 24423020 */  addiu      $v0, $v0, %lo(D_80093020)
    /* 5E0E0 8005D4E0 24633060 */  addiu      $v1, $v1, %lo(D_80093060)
  .L8005D4E4:
    /* 5E0E4 8005D4E4 8C4A000C */  lw         $t2, 0xC($v0)
    /* 5E0E8 8005D4E8 8C4C0014 */  lw         $t4, 0x14($v0)
    /* 5E0EC 8005D4EC 8C4E001C */  lw         $t6, 0x1C($v0)
    /* 5E0F0 8005D4F0 8C480004 */  lw         $t0, 0x4($v0)
    /* 5E0F4 8005D4F4 24420020 */  addiu      $v0, $v0, 0x20
    /* 5E0F8 8005D4F8 254B0014 */  addiu      $t3, $t2, 0x14
    /* 5E0FC 8005D4FC 258D0014 */  addiu      $t5, $t4, 0x14
    /* 5E100 8005D500 25CF0014 */  addiu      $t7, $t6, 0x14
    /* 5E104 8005D504 25090014 */  addiu      $t1, $t0, 0x14
    /* 5E108 8005D508 AC4FFFFC */  sw         $t7, -0x4($v0)
    /* 5E10C 8005D50C AC4DFFF4 */  sw         $t5, -0xC($v0)
    /* 5E110 8005D510 AC4BFFEC */  sw         $t3, -0x14($v0)
    /* 5E114 8005D514 1443FFF3 */  bne        $v0, $v1, .L8005D4E4
    /* 5E118 8005D518 AC49FFE4 */   sw        $t1, -0x1C($v0)
  .L8005D51C:
    /* 5E11C 8005D51C 0C017676 */  jal        viResetTiming
    /* 5E120 8005D520 00000000 */   nop
    /* 5E124 8005D524 0C017594 */  jal        viSetMode
    /* 5E128 8005D528 8FA40018 */   lw        $a0, 0x18($sp)
    /* 5E12C 8005D52C 8FB80020 */  lw         $t8, 0x20($sp)
    /* 5E130 8005D530 3C02800C */  lui        $v0, %hi(D_800BCE00)
    /* 5E134 8005D534 2442CE00 */  addiu      $v0, $v0, %lo(D_800BCE00)
    /* 5E138 8005D538 AC400000 */  sw         $zero, 0x0($v0)
    /* 5E13C 8005D53C 1300000E */  beqz       $t8, .L8005D578
    /* 5E140 8005D540 AC400004 */   sw        $zero, 0x4($v0)
    /* 5E144 8005D544 3C04800C */  lui        $a0, %hi(D_800BCCE0)
    /* 5E148 8005D548 3C05800C */  lui        $a1, %hi(D_800BCCC0)
    /* 5E14C 8005D54C 24A5CCC0 */  addiu      $a1, $a1, %lo(D_800BCCC0)
    /* 5E150 8005D550 2484CCE0 */  addiu      $a0, $a0, %lo(D_800BCCE0)
    /* 5E154 8005D554 0C01F510 */  jal        osCreateMesgQueue
    /* 5E158 8005D558 24060008 */   addiu     $a2, $zero, 0x8
    /* 5E15C 8005D55C 3C05800C */  lui        $a1, %hi(D_800BCE60)
    /* 5E160 8005D560 3C06800C */  lui        $a2, %hi(D_800BCCE0)
    /* 5E164 8005D564 24C6CCE0 */  addiu      $a2, $a2, %lo(D_800BCCE0)
    /* 5E168 8005D568 24A5CE60 */  addiu      $a1, $a1, %lo(D_800BCE60)
    /* 5E16C 8005D56C 8FA4001C */  lw         $a0, 0x1C($sp)
    /* 5E170 8005D570 0C00EDB8 */  jal        osScAddClient
    /* 5E174 8005D574 24070002 */   addiu     $a3, $zero, 0x2
  .L8005D578:
    /* 5E178 8005D578 8FB90018 */  lw         $t9, 0x18($sp)
    /* 5E17C 8005D57C 2401000E */  addiu      $at, $zero, 0xE
    /* 5E180 8005D580 24050140 */  addiu      $a1, $zero, 0x140
    /* 5E184 8005D584 17210003 */  bne        $t9, $at, .L8005D594
    /* 5E188 8005D588 24060104 */   addiu     $a2, $zero, 0x104
    /* 5E18C 8005D58C 24050280 */  addiu      $a1, $zero, 0x280
    /* 5E190 8005D590 240601E0 */  addiu      $a2, $zero, 0x1E0
  .L8005D594:
    /* 5E194 8005D594 0C017630 */  jal        viSetBuffers
    /* 5E198 8005D598 8FA40020 */   lw        $a0, 0x20($sp)
    /* 5E19C 8005D59C 24080001 */  addiu      $t0, $zero, 0x1
    /* 5E1A0 8005D5A0 3C01800C */  lui        $at, %hi(D_800BCE0C)
    /* 5E1A4 8005D5A4 0C017732 */  jal        viSwapFb
    /* 5E1A8 8005D5A8 AC28CE0C */   sw        $t0, %lo(D_800BCE0C)($at)
    /* 5E1AC 8005D5AC 0C0175D7 */  jal        viMakeMode
    /* 5E1B0 8005D5B0 00000000 */   nop
    /* 5E1B4 8005D5B4 2409000C */  addiu      $t1, $zero, 0xC
    /* 5E1B8 8005D5B8 3C01800C */  lui        $at, %hi(D_800BCE14)
    /* 5E1BC 8005D5BC AC29CE14 */  sw         $t1, %lo(D_800BCE14)($at)
    /* 5E1C0 8005D5C0 0C01F9E4 */  jal        osViBlack
    /* 5E1C4 8005D5C4 24040001 */   addiu     $a0, $zero, 0x1
    /* 5E1C8 8005D5C8 8FAB0020 */  lw         $t3, 0x20($sp)
    /* 5E1CC 8005D5CC 3C01800C */  lui        $at, %hi(D_800BCE58)
    /* 5E1D0 8005D5D0 A020CE58 */  sb         $zero, %lo(D_800BCE58)($at)
    /* 5E1D4 8005D5D4 3C01800C */  lui        $at, %hi(D_800BCE2C)
    /* 5E1D8 8005D5D8 240A0005 */  addiu      $t2, $zero, 0x5
    /* 5E1DC 8005D5DC 1160000A */  beqz       $t3, .L8005D608
    /* 5E1E0 8005D5E0 A02ACE2C */   sb        $t2, %lo(D_800BCE2C)($at)
    /* 5E1E4 8005D5E4 240403C0 */  addiu      $a0, $zero, 0x3C0
    /* 5E1E8 8005D5E8 24050002 */  addiu      $a1, $zero, 0x2
    /* 5E1EC 8005D5EC 0C005AAA */  jal        mmAlloc
    /* 5E1F0 8005D5F0 00003025 */   or        $a2, $zero, $zero
    /* 5E1F4 8005D5F4 3C03800C */  lui        $v1, %hi(D_800BCE18)
    /* 5E1F8 8005D5F8 2463CE18 */  addiu      $v1, $v1, %lo(D_800BCE18)
    /* 5E1FC 8005D5FC 244D01E0 */  addiu      $t5, $v0, 0x1E0
    /* 5E200 8005D600 AC620000 */  sw         $v0, 0x0($v1)
    /* 5E204 8005D604 AC6D0004 */  sw         $t5, 0x4($v1)
  .L8005D608:
    /* 5E208 8005D608 3C03800C */  lui        $v1, %hi(D_800BCE18)
    /* 5E20C 8005D60C 2463CE18 */  addiu      $v1, $v1, %lo(D_800BCE18)
    /* 5E210 8005D610 8C640000 */  lw         $a0, 0x0($v1)
    /* 5E214 8005D614 0C01F3F8 */  jal        bzero
    /* 5E218 8005D618 240503C0 */   addiu     $a1, $zero, 0x3C0
    /* 5E21C 8005D61C 3C01800C */  lui        $at, %hi(D_800BCE20)
    /* 5E220 8005D620 3C02800C */  lui        $v0, %hi(D_800BCE22)
    /* 5E224 8005D624 A020CE20 */  sb         $zero, %lo(D_800BCE20)($at)
    /* 5E228 8005D628 2442CE22 */  addiu      $v0, $v0, %lo(D_800BCE22)
    /* 5E22C 8005D62C A0400000 */  sb         $zero, 0x0($v0)
    /* 5E230 8005D630 A0400001 */  sb         $zero, 0x1($v0)
    /* 5E234 8005D634 3C01800C */  lui        $at, %hi(D_800BCE34)
    /* 5E238 8005D638 240E0001 */  addiu      $t6, $zero, 0x1
    /* 5E23C 8005D63C A02ECE34 */  sb         $t6, %lo(D_800BCE34)($at)
    /* 5E240 8005D640 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5E244 8005D644 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 5E248 8005D648 03E00008 */  jr         $ra
    /* 5E24C 8005D64C 00000000 */   nop
endlabel viInit

/* stores the video mode number */
glabel viSetMode
    /* 5E250 8005D650 3C01800C */  lui        $at, %hi(D_800BCE10)
    /* 5E254 8005D654 AC24CE10 */  sw         $a0, %lo(D_800BCE10)($at)
    /* 5E258 8005D658 03E00008 */  jr         $ra
    /* 5E25C 8005D65C 00000000 */   nop
endlabel viSetMode

/* returns the video mode number */
glabel viGetMode
    /* 5E260 8005D660 3C02800C */  lui        $v0, %hi(D_800BCE10)
    /* 5E264 8005D664 8C42CE10 */  lw         $v0, %lo(D_800BCE10)($v0)
    /* 5E268 8005D668 03E00008 */  jr         $ra
    /* 5E26C 8005D66C 00000000 */   nop
endlabel viGetMode

/* returns the video message queue; no caller */
glabel viGetMesgQueue
    /* 5E270 8005D670 3C02800C */  lui        $v0, %hi(D_800BCCE0)
    /* 5E274 8005D674 2442CCE0 */  addiu      $v0, $v0, %lo(D_800BCCE0)
    /* 5E278 8005D678 03E00008 */  jr         $ra
    /* 5E27C 8005D67C 00000000 */   nop
endlabel viGetMesgQueue

/* DKR 88% (fb_mode_size). */
glabel viGetFbSize
    /* 5E280 8005D680 3C0E800C */  lui        $t6, %hi(D_800BCE10)
    /* 5E284 8005D684 8DCECE10 */  lw         $t6, %lo(D_800BCE10)($t6)
    /* 5E288 8005D688 3C198009 */  lui        $t9, %hi(D_80093020)
    /* 5E28C 8005D68C 27393020 */  addiu      $t9, $t9, %lo(D_80093020)
    /* 5E290 8005D690 31CF0007 */  andi       $t7, $t6, 0x7
    /* 5E294 8005D694 000FC0C0 */  sll        $t8, $t7, 3
    /* 5E298 8005D698 03191821 */  addu       $v1, $t8, $t9
    /* 5E29C 8005D69C 8C680000 */  lw         $t0, 0x0($v1)
    /* 5E2A0 8005D6A0 00041080 */  sll        $v0, $a0, 2
    /* 5E2A4 8005D6A4 3C01800C */  lui        $at, %hi(D_800BCDF0)
    /* 5E2A8 8005D6A8 00220821 */  addu       $at, $at, $v0
    /* 5E2AC 8005D6AC AC28CDF0 */  sw         $t0, %lo(D_800BCDF0)($at)
    /* 5E2B0 8005D6B0 8C690004 */  lw         $t1, 0x4($v1)
    /* 5E2B4 8005D6B4 3C01800C */  lui        $at, %hi(D_800BCDF8)
    /* 5E2B8 8005D6B8 00220821 */  addu       $at, $at, $v0
    /* 5E2BC 8005D6BC AC29CDF8 */  sw         $t1, %lo(D_800BCDF8)($at)
    /* 5E2C0 8005D6C0 03E00008 */  jr         $ra
    /* 5E2C4 8005D6C4 00000000 */   nop
endlabel viGetFbSize

/* Height and width of the current screen in one word. */
glabel viGetSize
    /* 5E2C8 8005D6C8 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 5E2CC 8005D6CC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5E2D0 8005D6D0 0C016F0E */  jal        shadowPictureGetSize
    /* 5E2D4 8005D6D4 27A4001C */   addiu     $a0, $sp, 0x1C
    /* 5E2D8 8005D6D8 1440000D */  bnez       $v0, .L8005D710
    /* 5E2DC 8005D6DC 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 5E2E0 8005D6E0 3C03800C */  lui        $v1, %hi(D_800BCE0C)
    /* 5E2E4 8005D6E4 8C63CE0C */  lw         $v1, %lo(D_800BCE0C)($v1)
    /* 5E2E8 8005D6E8 3C18800C */  lui        $t8, %hi(D_800BCDF8)
    /* 5E2EC 8005D6EC 3C0F800C */  lui        $t7, %hi(D_800BCDF0)
    /* 5E2F0 8005D6F0 00037080 */  sll        $t6, $v1, 2
    /* 5E2F4 8005D6F4 030EC021 */  addu       $t8, $t8, $t6
    /* 5E2F8 8005D6F8 8F18CDF8 */  lw         $t8, %lo(D_800BCDF8)($t8)
    /* 5E2FC 8005D6FC 01EE7821 */  addu       $t7, $t7, $t6
    /* 5E300 8005D700 8DEFCDF0 */  lw         $t7, %lo(D_800BCDF0)($t7)
    /* 5E304 8005D704 0018CC00 */  sll        $t9, $t8, 16
    /* 5E308 8005D708 10000004 */  b          .L8005D71C
    /* 5E30C 8005D70C 01F91025 */   or        $v0, $t7, $t9
  .L8005D710:
    /* 5E310 8005D710 8FA3001C */  lw         $v1, 0x1C($sp)
    /* 5E314 8005D714 00034400 */  sll        $t0, $v1, 16
    /* 5E318 8005D718 01031025 */  or         $v0, $t0, $v1
  .L8005D71C:
    /* 5E31C 8005D71C 03E00008 */  jr         $ra
    /* 5E320 8005D720 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel viGetSize

/* Height and width of the other of the two screen buffers. */
glabel viGetOtherSize
    /* 5E324 8005D724 3C03800C */  lui        $v1, %hi(D_800BCE0C)
    /* 5E328 8005D728 8C63CE0C */  lw         $v1, %lo(D_800BCE0C)($v1)
    /* 5E32C 8005D72C 3C19800C */  lui        $t9, %hi(D_800BCDF8)
    /* 5E330 8005D730 3C18800C */  lui        $t8, %hi(D_800BCDF0)
    /* 5E334 8005D734 2C6E0001 */  sltiu      $t6, $v1, 0x1
    /* 5E338 8005D738 000E7880 */  sll        $t7, $t6, 2
    /* 5E33C 8005D73C 032FC821 */  addu       $t9, $t9, $t7
    /* 5E340 8005D740 8F39CDF8 */  lw         $t9, %lo(D_800BCDF8)($t9)
    /* 5E344 8005D744 030FC021 */  addu       $t8, $t8, $t7
    /* 5E348 8005D748 8F18CDF0 */  lw         $t8, %lo(D_800BCDF0)($t8)
    /* 5E34C 8005D74C 00194400 */  sll        $t0, $t9, 16
    /* 5E350 8005D750 03081025 */  or         $v0, $t8, $t0
    /* 5E354 8005D754 03E00008 */  jr         $ra
    /* 5E358 8005D758 00000000 */   nop
endlabel viGetOtherSize

/* Copies the video mode table for the TV type and changes its lines and offset. */
glabel viMakeMode
    /* 5E35C 8005D75C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 5E360 8005D760 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5E364 8005D764 3C028000 */  lui        $v0, %hi(osTvType)
    /* 5E368 8005D768 8C420300 */  lw         $v0, %lo(osTvType)($v0)
    /* 5E36C 8005D76C 3C05800C */  lui        $a1, %hi(D_800BCDA0)
    /* 5E370 8005D770 00001825 */  or         $v1, $zero, $zero
    /* 5E374 8005D774 14400003 */  bnez       $v0, .L8005D784
    /* 5E378 8005D778 24A5CDA0 */   addiu     $a1, $a1, %lo(D_800BCDA0)
    /* 5E37C 8005D77C 10000005 */  b          .L8005D794
    /* 5E380 8005D780 2403000E */   addiu     $v1, $zero, 0xE
  .L8005D784:
    /* 5E384 8005D784 24010002 */  addiu      $at, $zero, 0x2
    /* 5E388 8005D788 14410002 */  bne        $v0, $at, .L8005D794
    /* 5E38C 8005D78C 00000000 */   nop
    /* 5E390 8005D790 2403001C */  addiu      $v1, $zero, 0x1C
  .L8005D794:
    /* 5E394 8005D794 3C02800C */  lui        $v0, %hi(D_800BCE10)
    /* 5E398 8005D798 8C42CE10 */  lw         $v0, %lo(D_800BCE10)($v0)
    /* 5E39C 8005D79C 24010001 */  addiu      $at, $zero, 0x1
    /* 5E3A0 8005D7A0 00037880 */  sll        $t7, $v1, 2
    /* 5E3A4 8005D7A4 304E0007 */  andi       $t6, $v0, 0x7
    /* 5E3A8 8005D7A8 11C10004 */  beq        $t6, $at, .L8005D7BC
    /* 5E3AC 8005D7AC 01E37821 */   addu      $t7, $t7, $v1
    /* 5E3B0 8005D7B0 24010006 */  addiu      $at, $zero, 0x6
    /* 5E3B4 8005D7B4 11C10007 */  beq        $t6, $at, .L8005D7D4
    /* 5E3B8 8005D7B8 00034080 */   sll       $t0, $v1, 2
  .L8005D7BC:
    /* 5E3BC 8005D7BC 000F7900 */  sll        $t7, $t7, 4
    /* 5E3C0 8005D7C0 3C198009 */  lui        $t9, %hi(D_80096CD0)
    /* 5E3C4 8005D7C4 27396CD0 */  addiu      $t9, $t9, %lo(D_80096CD0)
    /* 5E3C8 8005D7C8 25F800A0 */  addiu      $t8, $t7, 0xA0
    /* 5E3CC 8005D7CC 10000007 */  b          .L8005D7EC
    /* 5E3D0 8005D7D0 03192021 */   addu      $a0, $t8, $t9
  .L8005D7D4:
    /* 5E3D4 8005D7D4 01034021 */  addu       $t0, $t0, $v1
    /* 5E3D8 8005D7D8 00084100 */  sll        $t0, $t0, 4
    /* 5E3DC 8005D7DC 3C0A8009 */  lui        $t2, %hi(D_80096CD0)
    /* 5E3E0 8005D7E0 254A6CD0 */  addiu      $t2, $t2, %lo(D_80096CD0)
    /* 5E3E4 8005D7E4 25090370 */  addiu      $t1, $t0, 0x370
    /* 5E3E8 8005D7E8 012A2021 */  addu       $a0, $t1, $t2
  .L8005D7EC:
    /* 5E3EC 8005D7EC 0C01F140 */  jal        bcopy
    /* 5E3F0 8005D7F0 24060050 */   addiu     $a2, $zero, 0x50
    /* 5E3F4 8005D7F4 3C0B8000 */  lui        $t3, %hi(osTvType)
    /* 5E3F8 8005D7F8 8D6B0300 */  lw         $t3, %lo(osTvType)($t3)
    /* 5E3FC 8005D7FC 3C05800C */  lui        $a1, %hi(D_800BCDA0)
    /* 5E400 8005D800 24A5CDA0 */  addiu      $a1, $a1, %lo(D_800BCDA0)
    /* 5E404 8005D804 1560000C */  bnez       $t3, .L8005D838
    /* 5E408 8005D808 3C07800C */   lui       $a3, %hi(D_800BCE24)
    /* 5E40C 8005D80C 8CAC0030 */  lw         $t4, 0x30($a1)
    /* 5E410 8005D810 8CAE0044 */  lw         $t6, 0x44($a1)
    /* 5E414 8005D814 3C020018 */  lui        $v0, (0x180000 >> 16)
    /* 5E418 8005D818 01826823 */  subu       $t5, $t4, $v0
    /* 5E41C 8005D81C 01C27823 */  subu       $t7, $t6, $v0
    /* 5E420 8005D820 ACAD0030 */  sw         $t5, 0x30($a1)
    /* 5E424 8005D824 ACAF0044 */  sw         $t7, 0x44($a1)
    /* 5E428 8005D828 25B90010 */  addiu      $t9, $t5, 0x10
    /* 5E42C 8005D82C 25E90010 */  addiu      $t1, $t7, 0x10
    /* 5E430 8005D830 ACB90030 */  sw         $t9, 0x30($a1)
    /* 5E434 8005D834 ACA90044 */  sw         $t1, 0x44($a1)
  .L8005D838:
    /* 5E438 8005D838 3C02800C */  lui        $v0, %hi(D_800BCE25)
    /* 5E43C 8005D83C 8042CE25 */  lb         $v0, %lo(D_800BCE25)($v0)
    /* 5E440 8005D840 8CAA0030 */  lw         $t2, 0x30($a1)
    /* 5E444 8005D844 8CAC0044 */  lw         $t4, 0x44($a1)
    /* 5E448 8005D848 00021C40 */  sll        $v1, $v0, 17
    /* 5E44C 8005D84C 00023040 */  sll        $a2, $v0, 1
    /* 5E450 8005D850 01435821 */  addu       $t3, $t2, $v1
    /* 5E454 8005D854 01836821 */  addu       $t5, $t4, $v1
    /* 5E458 8005D858 ACAB0030 */  sw         $t3, 0x30($a1)
    /* 5E45C 8005D85C ACAD0044 */  sw         $t5, 0x44($a1)
    /* 5E460 8005D860 01667821 */  addu       $t7, $t3, $a2
    /* 5E464 8005D864 01A6C821 */  addu       $t9, $t5, $a2
    /* 5E468 8005D868 ACAF0030 */  sw         $t7, 0x30($a1)
    /* 5E46C 8005D86C ACB90044 */  sw         $t9, 0x44($a1)
    /* 5E470 8005D870 80E7CE24 */  lb         $a3, %lo(D_800BCE24)($a3)
    /* 5E474 8005D874 8CA8001C */  lw         $t0, 0x1C($a1)
    /* 5E478 8005D878 00A02025 */  or         $a0, $a1, $zero
    /* 5E47C 8005D87C 00074C40 */  sll        $t1, $a3, 17
    /* 5E480 8005D880 01095021 */  addu       $t2, $t0, $t1
    /* 5E484 8005D884 00076040 */  sll        $t4, $a3, 1
    /* 5E488 8005D888 ACAA001C */  sw         $t2, 0x1C($a1)
    /* 5E48C 8005D88C 014C6821 */  addu       $t5, $t2, $t4
    /* 5E490 8005D890 0C01FA18 */  jal        osViSetMode
    /* 5E494 8005D894 ACAD001C */   sw        $t5, 0x1C($a1)
    /* 5E498 8005D898 0C01FCAC */  jal        osViSetSpecialFeatures
    /* 5E49C 8005D89C 24040010 */   addiu     $a0, $zero, 0x10
    /* 5E4A0 8005D8A0 0C01FCAC */  jal        osViSetSpecialFeatures
    /* 5E4A4 8005D8A4 24040040 */   addiu     $a0, $zero, 0x40
    /* 5E4A8 8005D8A8 0C01FCAC */  jal        osViSetSpecialFeatures
    /* 5E4AC 8005D8AC 24040002 */   addiu     $a0, $zero, 0x2
    /* 5E4B0 8005D8B0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5E4B4 8005D8B4 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 5E4B8 8005D8B8 03E00008 */  jr         $ra
    /* 5E4BC 8005D8BC 00000000 */   nop
endlabel viMakeMode

/* Chooses the addresses of the picture buffers by memory size and mode. */
glabel viSetBuffers
    /* 5E4C0 8005D8C0 3C07800C */  lui        $a3, %hi(D_800BCDF0)
    /* 5E4C4 8005D8C4 3C08800C */  lui        $t0, %hi(D_800BCDF8)
    /* 5E4C8 8005D8C8 2508CDF8 */  addiu      $t0, $t0, %lo(D_800BCDF8)
    /* 5E4CC 8005D8CC 24E7CDF0 */  addiu      $a3, $a3, %lo(D_800BCDF0)
    /* 5E4D0 8005D8D0 AFA40000 */  sw         $a0, 0x0($sp)
    /* 5E4D4 8005D8D4 3C0E800C */  lui        $t6, %hi(D_800BCE10)
    /* 5E4D8 8005D8D8 8DCECE10 */  lw         $t6, %lo(D_800BCE10)($t6)
    /* 5E4DC 8005D8DC 3C198009 */  lui        $t9, %hi(D_80093020)
    /* 5E4E0 8005D8E0 27393020 */  addiu      $t9, $t9, %lo(D_80093020)
    /* 5E4E4 8005D8E4 31CF0007 */  andi       $t7, $t6, 0x7
    /* 5E4E8 8005D8E8 000FC0C0 */  sll        $t8, $t7, 3
    /* 5E4EC 8005D8EC 03191021 */  addu       $v0, $t8, $t9
    /* 5E4F0 8005D8F0 8C430000 */  lw         $v1, 0x0($v0)
    /* 5E4F4 8005D8F4 8C440004 */  lw         $a0, 0x4($v0)
    /* 5E4F8 8005D8F8 3C098000 */  lui        $t1, %hi(osMemSize)
    /* 5E4FC 8005D8FC ACE30000 */  sw         $v1, 0x0($a3)
    /* 5E500 8005D900 ACE30004 */  sw         $v1, 0x4($a3)
    /* 5E504 8005D904 AD040000 */  sw         $a0, 0x0($t0)
    /* 5E508 8005D908 AD040004 */  sw         $a0, 0x4($t0)
    /* 5E50C 8005D90C 8D290318 */  lw         $t1, %lo(osMemSize)($t1)
    /* 5E510 8005D910 3C010080 */  lui        $at, (0x800000 >> 16)
    /* 5E514 8005D914 5121000F */  beql       $t1, $at, .L8005D954
    /* 5E518 8005D918 240101E0 */   addiu     $at, $zero, 0x1E0
    /* 5E51C 8005D91C 00A60019 */  multu      $a1, $a2
    /* 5E520 8005D920 3C02802D */  lui        $v0, (0x802D4000 >> 16)
    /* 5E524 8005D924 3C04800C */  lui        $a0, %hi(D_800BCE00)
    /* 5E528 8005D928 2484CE00 */  addiu      $a0, $a0, %lo(D_800BCE00)
    /* 5E52C 8005D92C 34424000 */  ori        $v0, $v0, (0x802D4000 & 0xFFFF)
    /* 5E530 8005D930 AC820000 */  sw         $v0, 0x0($a0)
    /* 5E534 8005D934 3C018009 */  lui        $at, %hi(D_80093010)
    /* 5E538 8005D938 00005012 */  mflo       $t2
    /* 5E53C 8005D93C 000A5840 */  sll        $t3, $t2, 1
    /* 5E540 8005D940 01626021 */  addu       $t4, $t3, $v0
    /* 5E544 8005D944 AC8C0004 */  sw         $t4, 0x4($a0)
    /* 5E548 8005D948 03E00008 */  jr         $ra
    /* 5E54C 8005D94C AC223010 */   sw        $v0, %lo(D_80093010)($at)
    /* 5E550 8005D950 240101E0 */  addiu      $at, $zero, 0x1E0
  .L8005D954:
    /* 5E554 8005D954 14C1000E */  bne        $a2, $at, .L8005D990
    /* 5E558 8005D958 00000000 */   nop
    /* 5E55C 8005D95C 00A60019 */  multu      $a1, $a2
    /* 5E560 8005D960 3C04800C */  lui        $a0, %hi(D_800BCE00)
    /* 5E564 8005D964 3C078011 */  lui        $a3, (0x80119000 >> 16)
    /* 5E568 8005D968 34E79000 */  ori        $a3, $a3, (0x80119000 & 0xFFFF)
    /* 5E56C 8005D96C 2484CE00 */  addiu      $a0, $a0, %lo(D_800BCE00)
    /* 5E570 8005D970 AC870000 */  sw         $a3, 0x0($a0)
    /* 5E574 8005D974 3C018009 */  lui        $at, %hi(D_80093010)
    /* 5E578 8005D978 00006812 */  mflo       $t5
    /* 5E57C 8005D97C 000D7040 */  sll        $t6, $t5, 1
    /* 5E580 8005D980 01C77821 */  addu       $t7, $t6, $a3
    /* 5E584 8005D984 AC8F0004 */  sw         $t7, 0x4($a0)
    /* 5E588 8005D988 03E00008 */  jr         $ra
    /* 5E58C 8005D98C AC273010 */   sw        $a3, %lo(D_80093010)($at)
  .L8005D990:
    /* 5E590 8005D990 00A60019 */  multu      $a1, $a2
    /* 5E594 8005D994 3C078011 */  lui        $a3, (0x80119000 >> 16)
    /* 5E598 8005D998 34E79000 */  ori        $a3, $a3, (0x80119000 & 0xFFFF)
    /* 5E59C 8005D99C 3C04800C */  lui        $a0, %hi(D_800BCE00)
    /* 5E5A0 8005D9A0 2484CE00 */  addiu      $a0, $a0, %lo(D_800BCE00)
    /* 5E5A4 8005D9A4 AC870000 */  sw         $a3, 0x0($a0)
    /* 5E5A8 8005D9A8 3C01800C */  lui        $at, %hi(D_800BCE08)
    /* 5E5AC 8005D9AC 3C098020 */  lui        $t1, (0x80200000 >> 16)
    /* 5E5B0 8005D9B0 00001012 */  mflo       $v0
    /* 5E5B4 8005D9B4 0002C040 */  sll        $t8, $v0, 1
    /* 5E5B8 8005D9B8 03071821 */  addu       $v1, $t8, $a3
    /* 5E5BC 8005D9BC AC830004 */  sw         $v1, 0x4($a0)
    /* 5E5C0 8005D9C0 0078C821 */  addu       $t9, $v1, $t8
    /* 5E5C4 8005D9C4 AC39CE08 */  sw         $t9, %lo(D_800BCE08)($at)
    /* 5E5C8 8005D9C8 3C018009 */  lui        $at, %hi(D_80093010)
    /* 5E5CC 8005D9CC AC293010 */  sw         $t1, %lo(D_80093010)($at)
    /* 5E5D0 8005D9D0 03E00008 */  jr         $ra
    /* 5E5D4 8005D9D4 00000000 */   nop
endlabel viSetBuffers

/* Sets the counters of the frame timing to 0, 2 and 1. */
glabel viResetTiming
    /* 5E5D8 8005D9D8 3C01800C */  lui        $at, %hi(D_800BCE58)
    /* 5E5DC 8005D9DC A020CE58 */  sb         $zero, %lo(D_800BCE58)($at)
    /* 5E5E0 8005D9E0 3C01800C */  lui        $at, %hi(D_800BCE59)
    /* 5E5E4 8005D9E4 240E0002 */  addiu      $t6, $zero, 0x2
    /* 5E5E8 8005D9E8 A02ECE59 */  sb         $t6, %lo(D_800BCE59)($at)
    /* 5E5EC 8005D9EC 3C01800C */  lui        $at, %hi(D_800BCE34)
    /* 5E5F0 8005D9F0 240F0001 */  addiu      $t7, $zero, 0x1
    /* 5E5F4 8005D9F4 A02FCE34 */  sb         $t7, %lo(D_800BCE34)($at)
    /* 5E5F8 8005D9F8 03E00008 */  jr         $ra
    /* 5E5FC 8005D9FC 00000000 */   nop
endlabel viResetTiming

/* least number of retraces per picture; CRCloudRace and IMIceMountain */
glabel viSetMinFrames
    /* 5E600 8005DA00 3C01800C */  lui        $at, %hi(D_800BCE34)
    /* 5E604 8005DA04 A024CE34 */  sb         $a0, %lo(D_800BCE34)($at)
    /* 5E608 8005DA08 03E00008 */  jr         $ra
    /* 5E60C 8005DA0C 00000000 */   nop
endlabel viSetMinFrames

/* Shows the finished picture and waits for the frame rate; returns the frames passed. */
glabel viSwap
    /* 5E610 8005DA10 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 5E614 8005DA14 AFB10018 */  sw         $s1, 0x18($sp)
    /* 5E618 8005DA18 3C03800C */  lui        $v1, %hi(D_800BCE14)
    /* 5E61C 8005DA1C 2463CE14 */  addiu      $v1, $v1, %lo(D_800BCE14)
    /* 5E620 8005DA20 00808825 */  or         $s1, $a0, $zero
    /* 5E624 8005DA24 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 5E628 8005DA28 AFB00014 */  sw         $s0, 0x14($sp)
    /* 5E62C 8005DA2C 8C620000 */  lw         $v0, 0x0($v1)
    /* 5E630 8005DA30 24100001 */  addiu      $s0, $zero, 0x1
    /* 5E634 8005DA34 10400005 */  beqz       $v0, .L8005DA4C
    /* 5E638 8005DA38 244EFFFF */   addiu     $t6, $v0, -0x1
    /* 5E63C 8005DA3C 15C00003 */  bnez       $t6, .L8005DA4C
    /* 5E640 8005DA40 AC6E0000 */   sw        $t6, 0x0($v1)
    /* 5E644 8005DA44 0C01F9E4 */  jal        osViBlack
    /* 5E648 8005DA48 00002025 */   or        $a0, $zero, $zero
  .L8005DA4C:
    /* 5E64C 8005DA4C 24010008 */  addiu      $at, $zero, 0x8
    /* 5E650 8005DA50 12210003 */  beq        $s1, $at, .L8005DA60
    /* 5E654 8005DA54 00000000 */   nop
    /* 5E658 8005DA58 0C017732 */  jal        viSwapFb
    /* 5E65C 8005DA5C 00000000 */   nop
  .L8005DA60:
    /* 5E660 8005DA60 3C11800C */  lui        $s1, %hi(D_800BCCE0)
    /* 5E664 8005DA64 2631CCE0 */  addiu      $s1, $s1, %lo(D_800BCCE0)
    /* 5E668 8005DA68 02202025 */  or         $a0, $s1, $zero
    /* 5E66C 8005DA6C 00002825 */  or         $a1, $zero, $zero
    /* 5E670 8005DA70 0C01F4C0 */  jal        osRecvMesg
    /* 5E674 8005DA74 00003025 */   or        $a2, $zero, $zero
    /* 5E678 8005DA78 2401FFFF */  addiu      $at, $zero, -0x1
    /* 5E67C 8005DA7C 10410009 */  beq        $v0, $at, .L8005DAA4
    /* 5E680 8005DA80 00000000 */   nop
    /* 5E684 8005DA84 26100001 */  addiu      $s0, $s0, 0x1
  .L8005DA88:
    /* 5E688 8005DA88 02202025 */  or         $a0, $s1, $zero
    /* 5E68C 8005DA8C 00002825 */  or         $a1, $zero, $zero
    /* 5E690 8005DA90 0C01F4C0 */  jal        osRecvMesg
    /* 5E694 8005DA94 00003025 */   or        $a2, $zero, $zero
    /* 5E698 8005DA98 2401FFFF */  addiu      $at, $zero, -0x1
    /* 5E69C 8005DA9C 5441FFFA */  bnel       $v0, $at, .L8005DA88
    /* 5E6A0 8005DAA0 26100001 */   addiu     $s0, $s0, 0x1
  .L8005DAA4:
    /* 5E6A4 8005DAA4 3C03800C */  lui        $v1, %hi(D_800BCE59)
    /* 5E6A8 8005DAA8 2463CE59 */  addiu      $v1, $v1, %lo(D_800BCE59)
    /* 5E6AC 8005DAAC A0700000 */  sb         $s0, 0x0($v1)
    /* 5E6B0 8005DAB0 3C04800C */  lui        $a0, %hi(D_800BCE34)
    /* 5E6B4 8005DAB4 9084CE34 */  lbu        $a0, %lo(D_800BCE34)($a0)
    /* 5E6B8 8005DAB8 320200FF */  andi       $v0, $s0, 0xFF
    /* 5E6BC 8005DABC 0044082A */  slt        $at, $v0, $a0
    /* 5E6C0 8005DAC0 50200004 */  beql       $at, $zero, .L8005DAD4
    /* 5E6C4 8005DAC4 0202082A */   slt       $at, $s0, $v0
    /* 5E6C8 8005DAC8 A0640000 */  sb         $a0, 0x0($v1)
    /* 5E6CC 8005DACC 308200FF */  andi       $v0, $a0, 0xFF
    /* 5E6D0 8005DAD0 0202082A */  slt        $at, $s0, $v0
  .L8005DAD4:
    /* 5E6D4 8005DAD4 1020000B */  beqz       $at, .L8005DB04
    /* 5E6D8 8005DAD8 02202025 */   or        $a0, $s1, $zero
  .L8005DADC:
    /* 5E6DC 8005DADC 00002825 */  or         $a1, $zero, $zero
    /* 5E6E0 8005DAE0 0C01F4C0 */  jal        osRecvMesg
    /* 5E6E4 8005DAE4 24060001 */   addiu     $a2, $zero, 0x1
    /* 5E6E8 8005DAE8 3C03800C */  lui        $v1, %hi(D_800BCE59)
    /* 5E6EC 8005DAEC 2463CE59 */  addiu      $v1, $v1, %lo(D_800BCE59)
    /* 5E6F0 8005DAF0 90780000 */  lbu        $t8, 0x0($v1)
    /* 5E6F4 8005DAF4 26100001 */  addiu      $s0, $s0, 0x1
    /* 5E6F8 8005DAF8 0218082A */  slt        $at, $s0, $t8
    /* 5E6FC 8005DAFC 5420FFF7 */  bnel       $at, $zero, .L8005DADC
    /* 5E700 8005DB00 02202025 */   or        $a0, $s1, $zero
  .L8005DB04:
    /* 5E704 8005DB04 3C198009 */  lui        $t9, %hi(D_80093060)
    /* 5E708 8005DB08 83393060 */  lb         $t9, %lo(D_80093060)($t9)
    /* 5E70C 8005DB0C 13200036 */  beqz       $t9, .L8005DBE8
    /* 5E710 8005DB10 00000000 */   nop
    /* 5E714 8005DB14 0C017598 */  jal        viGetMode
    /* 5E718 8005DB18 00000000 */   nop
    /* 5E71C 8005DB1C 3C038009 */  lui        $v1, %hi(D_80093060)
    /* 5E720 8005DB20 80633060 */  lb         $v1, %lo(D_80093060)($v1)
    /* 5E724 8005DB24 24010003 */  addiu      $at, $zero, 0x3
    /* 5E728 8005DB28 00402025 */  or         $a0, $v0, $zero
    /* 5E72C 8005DB2C 5461000C */  bnel       $v1, $at, .L8005DB60
    /* 5E730 8005DB30 24010002 */   addiu     $at, $zero, 0x2
    /* 5E734 8005DB34 0C017594 */  jal        viSetMode
    /* 5E738 8005DB38 00000000 */   nop
    /* 5E73C 8005DB3C 3C04800C */  lui        $a0, %hi(D_800BCE0C)
    /* 5E740 8005DB40 0C0175A0 */  jal        viGetFbSize
    /* 5E744 8005DB44 8C84CE0C */   lw        $a0, %lo(D_800BCE0C)($a0)
    /* 5E748 8005DB48 3C04800C */  lui        $a0, %hi(D_800BCCAC)
    /* 5E74C 8005DB4C 0C01FA00 */  jal        osViSwapBuffer
    /* 5E750 8005DB50 8C84CCAC */   lw        $a0, %lo(D_800BCCAC)($a0)
    /* 5E754 8005DB54 1000001E */  b          .L8005DBD0
    /* 5E758 8005DB58 00000000 */   nop
    /* 5E75C 8005DB5C 24010002 */  addiu      $at, $zero, 0x2
  .L8005DB60:
    /* 5E760 8005DB60 14610009 */  bne        $v1, $at, .L8005DB88
    /* 5E764 8005DB64 3C05800C */   lui       $a1, %hi(D_800BCC90)
    /* 5E768 8005DB68 3C04800C */  lui        $a0, %hi(D_800BCE0C)
    /* 5E76C 8005DB6C 0C0175A0 */  jal        viGetFbSize
    /* 5E770 8005DB70 8C84CE0C */   lw        $a0, %lo(D_800BCE0C)($a0)
    /* 5E774 8005DB74 3C04800C */  lui        $a0, %hi(D_800BCCAC)
    /* 5E778 8005DB78 0C01FA00 */  jal        osViSwapBuffer
    /* 5E77C 8005DB7C 8C84CCAC */   lw        $a0, %lo(D_800BCCAC)($a0)
    /* 5E780 8005DB80 10000013 */  b          .L8005DBD0
    /* 5E784 8005DB84 00000000 */   nop
  .L8005DB88:
    /* 5E788 8005DB88 24A5CC90 */  addiu      $a1, $a1, %lo(D_800BCC90)
    /* 5E78C 8005DB8C 3C09800C */  lui        $t1, %hi(D_800BCDA0)
    /* 5E790 8005DB90 24080011 */  addiu      $t0, $zero, 0x11
    /* 5E794 8005DB94 2529CDA0 */  addiu      $t1, $t1, %lo(D_800BCDA0)
    /* 5E798 8005DB98 A4A80000 */  sh         $t0, 0x0($a1)
    /* 5E79C 8005DB9C ACA90004 */  sw         $t1, 0x4($a1)
    /* 5E7A0 8005DBA0 3C048009 */  lui        $a0, %hi(D_800930C0)
    /* 5E7A4 8005DBA4 8C8430C0 */  lw         $a0, %lo(D_800930C0)($a0)
    /* 5E7A8 8005DBA8 0C01F46C */  jal        osSendMesg
    /* 5E7AC 8005DBAC 24060001 */   addiu     $a2, $zero, 0x1
    /* 5E7B0 8005DBB0 3C04800C */  lui        $a0, %hi(D_800BCCAC)
    /* 5E7B4 8005DBB4 0C01FA00 */  jal        osViSwapBuffer
    /* 5E7B8 8005DBB8 8C84CCAC */   lw        $a0, %lo(D_800BCCAC)($a0)
    /* 5E7BC 8005DBBC 3C028009 */  lui        $v0, %hi(D_80093064)
    /* 5E7C0 8005DBC0 24423064 */  addiu      $v0, $v0, %lo(D_80093064)
    /* 5E7C4 8005DBC4 804A0000 */  lb         $t2, 0x0($v0)
    /* 5E7C8 8005DBC8 394B0001 */  xori       $t3, $t2, 0x1
    /* 5E7CC 8005DBCC A04B0000 */  sb         $t3, 0x0($v0)
  .L8005DBD0:
    /* 5E7D0 8005DBD0 3C0C8009 */  lui        $t4, %hi(D_80093060)
    /* 5E7D4 8005DBD4 818C3060 */  lb         $t4, %lo(D_80093060)($t4)
    /* 5E7D8 8005DBD8 3C018009 */  lui        $at, %hi(D_80093060)
    /* 5E7DC 8005DBDC 258DFFFF */  addiu      $t5, $t4, -0x1
    /* 5E7E0 8005DBE0 10000013 */  b          .L8005DC30
    /* 5E7E4 8005DBE4 A02D3060 */   sb        $t5, %lo(D_80093060)($at)
  .L8005DBE8:
    /* 5E7E8 8005DBE8 0C005107 */  jal        mainGetPauseState
    /* 5E7EC 8005DBEC 00000000 */   nop
    /* 5E7F0 8005DBF0 24010001 */  addiu      $at, $zero, 0x1
    /* 5E7F4 8005DBF4 1441000C */  bne        $v0, $at, .L8005DC28
    /* 5E7F8 8005DBF8 3C04800C */   lui       $a0, %hi(D_800BCCAC)
    /* 5E7FC 8005DBFC 0C00510F */  jal        mainSetPauseState
    /* 5E800 8005DC00 24040002 */   addiu     $a0, $zero, 0x2
    /* 5E804 8005DC04 3C04800C */  lui        $a0, %hi(D_800BCCA8)
    /* 5E808 8005DC08 3C05800C */  lui        $a1, %hi(D_800BCE08)
    /* 5E80C 8005DC0C 3C060002 */  lui        $a2, (0x25800 >> 16)
    /* 5E810 8005DC10 34C65800 */  ori        $a2, $a2, (0x25800 & 0xFFFF)
    /* 5E814 8005DC14 8CA5CE08 */  lw         $a1, %lo(D_800BCE08)($a1)
    /* 5E818 8005DC18 0C01F140 */  jal        bcopy
    /* 5E81C 8005DC1C 8C84CCA8 */   lw        $a0, %lo(D_800BCCA8)($a0)
    /* 5E820 8005DC20 10000003 */  b          .L8005DC30
    /* 5E824 8005DC24 00000000 */   nop
  .L8005DC28:
    /* 5E828 8005DC28 0C01FA00 */  jal        osViSwapBuffer
    /* 5E82C 8005DC2C 8C84CCAC */   lw        $a0, %lo(D_800BCCAC)($a0)
  .L8005DC30:
    /* 5E830 8005DC30 0C004080 */  jal        joySendFrameDone
    /* 5E834 8005DC34 00000000 */   nop
    /* 5E838 8005DC38 0C0177BA */  jal        viReadDepths
    /* 5E83C 8005DC3C 00000000 */   nop
    /* 5E840 8005DC40 02202025 */  or         $a0, $s1, $zero
    /* 5E844 8005DC44 00002825 */  or         $a1, $zero, $zero
    /* 5E848 8005DC48 0C01F4C0 */  jal        osRecvMesg
    /* 5E84C 8005DC4C 24060001 */   addiu     $a2, $zero, 0x1
    /* 5E850 8005DC50 02001025 */  or         $v0, $s0, $zero
    /* 5E854 8005DC54 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 5E858 8005DC58 8FB00014 */  lw         $s0, 0x14($sp)
    /* 5E85C 8005DC5C 8FB10018 */  lw         $s1, 0x18($sp)
    /* 5E860 8005DC60 03E00008 */  jr         $ra
    /* 5E864 8005DC64 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel viSwap

/* nothing but a return */
glabel viEmptyDC68
    /* 5E868 8005DC68 03E00008 */  jr         $ra
    /* 5E86C 8005DC6C 00000000 */   nop
endlabel viEmptyDC68

/* nothing but a return */
glabel viEmptyDC70
    /* 5E870 8005DC70 AFA40000 */  sw         $a0, 0x0($sp)
    /* 5E874 8005DC74 03E00008 */  jr         $ra
    /* 5E878 8005DC78 00000000 */   nop
endlabel viEmptyDC70

/* Average: a sum divided by the number of frames. */
glabel viGetAverage
    /* 5E87C 8005DC7C 3C0E800C */  lui        $t6, %hi(D_800BCE28)
    /* 5E880 8005DC80 3C0F800C */  lui        $t7, %hi(D_800BCE59)
    /* 5E884 8005DC84 91EFCE59 */  lbu        $t7, %lo(D_800BCE59)($t7)
    /* 5E888 8005DC88 8DCECE28 */  lw         $t6, %lo(D_800BCE28)($t6)
    /* 5E88C 8005DC8C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 5E890 8005DC90 448F4000 */  mtc1       $t7, $f8
    /* 5E894 8005DC94 448E2000 */  mtc1       $t6, $f4
    /* 5E898 8005DC98 468042A0 */  cvt.s.w    $f10, $f8
    /* 5E89C 8005DC9C 05E10004 */  bgez       $t7, .L8005DCB0
    /* 5E8A0 8005DCA0 468021A0 */   cvt.s.w   $f6, $f4
    /* 5E8A4 8005DCA4 44818000 */  mtc1       $at, $f16
    /* 5E8A8 8005DCA8 00000000 */  nop
    /* 5E8AC 8005DCAC 46105280 */  add.s      $f10, $f10, $f16
  .L8005DCB0:
    /* 5E8B0 8005DCB0 460A3483 */  div.s      $f18, $f6, $f10
    /* 5E8B4 8005DCB4 4600910D */  trunc.w.s  $f4, $f18
    /* 5E8B8 8005DCB8 44022000 */  mfc1       $v0, $f4
    /* 5E8BC 8005DCBC 00000000 */  nop
    /* 5E8C0 8005DCC0 03E00008 */  jr         $ra
    /* 5E8C4 8005DCC4 00000000 */   nop
endlabel viGetAverage

/* DKR 71% (fb_swap). */
glabel viSwapFb
    /* 5E8C8 8005DCC8 3C04800C */  lui        $a0, %hi(D_800BCE00)
    /* 5E8CC 8005DCCC 3C05800C */  lui        $a1, %hi(D_800BCE0C)
    /* 5E8D0 8005DCD0 24A5CE0C */  addiu      $a1, $a1, %lo(D_800BCE0C)
    /* 5E8D4 8005DCD4 2484CE00 */  addiu      $a0, $a0, %lo(D_800BCE00)
    /* 5E8D8 8005DCD8 8CA20000 */  lw         $v0, 0x0($a1)
    /* 5E8DC 8005DCDC 3C038009 */  lui        $v1, %hi(D_80093010)
    /* 5E8E0 8005DCE0 8C633010 */  lw         $v1, %lo(D_80093010)($v1)
    /* 5E8E4 8005DCE4 00027080 */  sll        $t6, $v0, 2
    /* 5E8E8 8005DCE8 008E7821 */  addu       $t7, $a0, $t6
    /* 5E8EC 8005DCEC 8DF80000 */  lw         $t8, 0x0($t7)
    /* 5E8F0 8005DCF0 3C01800C */  lui        $at, %hi(D_800BCCAC)
    /* 5E8F4 8005DCF4 38590001 */  xori       $t9, $v0, 0x1
    /* 5E8F8 8005DCF8 AC38CCAC */  sw         $t8, %lo(D_800BCCAC)($at)
    /* 5E8FC 8005DCFC 3C01800C */  lui        $at, %hi(D_800BCCB4)
    /* 5E900 8005DD00 00194880 */  sll        $t1, $t9, 2
    /* 5E904 8005DD04 00895021 */  addu       $t2, $a0, $t1
    /* 5E908 8005DD08 AC23CCB4 */  sw         $v1, %lo(D_800BCCB4)($at)
    /* 5E90C 8005DD0C 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 5E910 8005DD10 ACB90000 */  sw         $t9, 0x0($a1)
    /* 5E914 8005DD14 3C01800C */  lui        $at, %hi(D_800BCCA8)
    /* 5E918 8005DD18 AC2BCCA8 */  sw         $t3, %lo(D_800BCCA8)($at)
    /* 5E91C 8005DD1C 3C01800C */  lui        $at, %hi(D_800BCCB0)
    /* 5E920 8005DD20 AC23CCB0 */  sw         $v1, %lo(D_800BCCB0)($at)
    /* 5E924 8005DD24 03E00008 */  jr         $ra
    /* 5E928 8005DD28 00000000 */   nop
endlabel viSwapFb

/* returns the address of the depth buffer */
glabel viGetDepthBuffer
    /* 5E92C 8005DD2C 3C028009 */  lui        $v0, %hi(D_80093010)
    /* 5E930 8005DD30 8C423010 */  lw         $v0, %lo(D_80093010)($v0)
    /* 5E934 8005DD34 03E00008 */  jr         $ra
    /* 5E938 8005DD38 00000000 */   nop
endlabel viGetDepthBuffer

/* returns the buffer viSwap copies the picture to on pausing */
glabel viGetPausePicture
    /* 5E93C 8005DD3C 3C02800C */  lui        $v0, %hi(D_800BCE08)
    /* 5E940 8005DD40 8C42CE08 */  lw         $v0, %lo(D_800BCE08)($v0)
    /* 5E944 8005DD44 03E00008 */  jr         $ra
    /* 5E948 8005DD48 00000000 */   nop
endlabel viGetPausePicture

/* Asks for the depth at a screen position; gives last frame's answer. */
glabel viReadDepth
    /* 5E94C 8005DD4C 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 5E950 8005DD50 3C0C800C */  lui        $t4, %hi(D_800BCE18)
    /* 5E954 8005DD54 3C0D800C */  lui        $t5, %hi(D_800BCE22)
    /* 5E958 8005DD58 25ADCE22 */  addiu      $t5, $t5, %lo(D_800BCE22)
    /* 5E95C 8005DD5C 258CCE18 */  addiu      $t4, $t4, %lo(D_800BCE18)
    /* 5E960 8005DD60 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5E964 8005DD64 AFA40030 */  sw         $a0, 0x30($sp)
    /* 5E968 8005DD68 AFA50034 */  sw         $a1, 0x34($sp)
    /* 5E96C 8005DD6C 3C02800C */  lui        $v0, %hi(D_800BCE20)
    /* 5E970 8005DD70 904ACE20 */  lbu        $t2, %lo(D_800BCE20)($v0)
    /* 5E974 8005DD74 00005825 */  or         $t3, $zero, $zero
    /* 5E978 8005DD78 00001825 */  or         $v1, $zero, $zero
    /* 5E97C 8005DD7C 39480001 */  xori       $t0, $t2, 0x1
    /* 5E980 8005DD80 310E00FF */  andi       $t6, $t0, 0xFF
    /* 5E984 8005DD84 01AEC821 */  addu       $t9, $t5, $t6
    /* 5E988 8005DD88 93270000 */  lbu        $a3, 0x0($t9)
    /* 5E98C 8005DD8C 000E7880 */  sll        $t7, $t6, 2
    /* 5E990 8005DD90 018FC021 */  addu       $t8, $t4, $t7
    /* 5E994 8005DD94 18E0000B */  blez       $a3, .L8005DDC4
    /* 5E998 8005DD98 8F090000 */   lw        $t1, 0x0($t8)
    /* 5E99C 8005DD9C 01201025 */  or         $v0, $t1, $zero
  .L8005DDA0:
    /* 5E9A0 8005DDA0 8C4E0008 */  lw         $t6, 0x8($v0)
    /* 5E9A4 8005DDA4 24630001 */  addiu      $v1, $v1, 0x1
    /* 5E9A8 8005DDA8 0067082A */  slt        $at, $v1, $a3
    /* 5E9AC 8005DDAC 14CE0003 */  bne        $a2, $t6, .L8005DDBC
    /* 5E9B0 8005DDB0 00000000 */   nop
    /* 5E9B4 8005DDB4 10000003 */  b          .L8005DDC4
    /* 5E9B8 8005DDB8 8C4B0000 */   lw        $t3, 0x0($v0)
  .L8005DDBC:
    /* 5E9BC 8005DDBC 1420FFF8 */  bnez       $at, .L8005DDA0
    /* 5E9C0 8005DDC0 2442000C */   addiu     $v0, $v0, 0xC
  .L8005DDC4:
    /* 5E9C4 8005DDC4 01AA3821 */  addu       $a3, $t5, $t2
    /* 5E9C8 8005DDC8 90F90000 */  lbu        $t9, 0x0($a3)
    /* 5E9CC 8005DDCC 2402000C */  addiu      $v0, $zero, 0xC
    /* 5E9D0 8005DDD0 000A7880 */  sll        $t7, $t2, 2
    /* 5E9D4 8005DDD4 03220019 */  multu      $t9, $v0
    /* 5E9D8 8005DDD8 018FC021 */  addu       $t8, $t4, $t7
    /* 5E9DC 8005DDDC 8F090000 */  lw         $t1, 0x0($t8)
    /* 5E9E0 8005DDE0 00007012 */  mflo       $t6
    /* 5E9E4 8005DDE4 012E7821 */  addu       $t7, $t1, $t6
    /* 5E9E8 8005DDE8 ADE60008 */  sw         $a2, 0x8($t7)
    /* 5E9EC 8005DDEC 90F80000 */  lbu        $t8, 0x0($a3)
    /* 5E9F0 8005DDF0 03020019 */  multu      $t8, $v0
    /* 5E9F4 8005DDF4 0000C812 */  mflo       $t9
    /* 5E9F8 8005DDF8 01397021 */  addu       $t6, $t1, $t9
    /* 5E9FC 8005DDFC ADC00000 */  sw         $zero, 0x0($t6)
    /* 5EA00 8005DE00 AFAB002C */  sw         $t3, 0x2C($sp)
    /* 5EA04 8005DE04 AFA7001C */  sw         $a3, 0x1C($sp)
    /* 5EA08 8005DE08 8FA50034 */  lw         $a1, 0x34($sp)
    /* 5EA0C 8005DE0C 8FA40030 */  lw         $a0, 0x30($sp)
    /* 5EA10 8005DE10 0C0177A5 */  jal        viIsOnScreen
    /* 5EA14 8005DE14 AFA90024 */   sw        $t1, 0x24($sp)
    /* 5EA18 8005DE18 8FA7001C */  lw         $a3, 0x1C($sp)
    /* 5EA1C 8005DE1C 8FA90024 */  lw         $t1, 0x24($sp)
    /* 5EA20 8005DE20 14400003 */  bnez       $v0, .L8005DE30
    /* 5EA24 8005DE24 8FAB002C */   lw        $t3, 0x2C($sp)
    /* 5EA28 8005DE28 1000000D */  b          .L8005DE60
    /* 5EA2C 8005DE2C 2403FFFF */   addiu     $v1, $zero, -0x1
  .L8005DE30:
    /* 5EA30 8005DE30 3C0F800C */  lui        $t7, %hi(D_800BCE0C)
    /* 5EA34 8005DE34 8DEFCE0C */  lw         $t7, %lo(D_800BCE0C)($t7)
    /* 5EA38 8005DE38 3C19800C */  lui        $t9, %hi(D_800BCDF0)
    /* 5EA3C 8005DE3C 8FAE0034 */  lw         $t6, 0x34($sp)
    /* 5EA40 8005DE40 000FC080 */  sll        $t8, $t7, 2
    /* 5EA44 8005DE44 0338C821 */  addu       $t9, $t9, $t8
    /* 5EA48 8005DE48 8F39CDF0 */  lw         $t9, %lo(D_800BCDF0)($t9)
    /* 5EA4C 8005DE4C 8FB80030 */  lw         $t8, 0x30($sp)
    /* 5EA50 8005DE50 032E0019 */  multu      $t9, $t6
    /* 5EA54 8005DE54 00007812 */  mflo       $t7
    /* 5EA58 8005DE58 01F81821 */  addu       $v1, $t7, $t8
    /* 5EA5C 8005DE5C 00000000 */  nop
  .L8005DE60:
    /* 5EA60 8005DE60 90F90000 */  lbu        $t9, 0x0($a3)
    /* 5EA64 8005DE64 01601025 */  or         $v0, $t3, $zero
    /* 5EA68 8005DE68 00197080 */  sll        $t6, $t9, 2
    /* 5EA6C 8005DE6C 01D97023 */  subu       $t6, $t6, $t9
    /* 5EA70 8005DE70 000E7080 */  sll        $t6, $t6, 2
    /* 5EA74 8005DE74 012E7821 */  addu       $t7, $t1, $t6
    /* 5EA78 8005DE78 ADE30004 */  sw         $v1, 0x4($t7)
    /* 5EA7C 8005DE7C 90F80000 */  lbu        $t8, 0x0($a3)
    /* 5EA80 8005DE80 27190001 */  addiu      $t9, $t8, 0x1
    /* 5EA84 8005DE84 A0F90000 */  sb         $t9, 0x0($a3)
    /* 5EA88 8005DE88 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5EA8C 8005DE8C 03E00008 */  jr         $ra
    /* 5EA90 8005DE90 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel viReadDepth

/* Is a point inside the current screen size? */
glabel viIsOnScreen
    /* 5EA94 8005DE94 28820000 */  slti       $v0, $a0, 0x0
    /* 5EA98 8005DE98 38420001 */  xori       $v0, $v0, 0x1
    /* 5EA9C 8005DE9C 10400010 */  beqz       $v0, .L8005DEE0
    /* 5EAA0 8005DEA0 3C03800C */   lui       $v1, %hi(D_800BCE0C)
    /* 5EAA4 8005DEA4 8C63CE0C */  lw         $v1, %lo(D_800BCE0C)($v1)
    /* 5EAA8 8005DEA8 3C0F800C */  lui        $t7, %hi(D_800BCDF0)
    /* 5EAAC 8005DEAC 00037080 */  sll        $t6, $v1, 2
    /* 5EAB0 8005DEB0 01EE7821 */  addu       $t7, $t7, $t6
    /* 5EAB4 8005DEB4 8DEFCDF0 */  lw         $t7, %lo(D_800BCDF0)($t7)
    /* 5EAB8 8005DEB8 008F102B */  sltu       $v0, $a0, $t7
    /* 5EABC 8005DEBC 10400008 */  beqz       $v0, .L8005DEE0
    /* 5EAC0 8005DEC0 00000000 */   nop
    /* 5EAC4 8005DEC4 28A20000 */  slti       $v0, $a1, 0x0
    /* 5EAC8 8005DEC8 38420001 */  xori       $v0, $v0, 0x1
    /* 5EACC 8005DECC 10400004 */  beqz       $v0, .L8005DEE0
    /* 5EAD0 8005DED0 3C18800C */   lui       $t8, %hi(D_800BCDF8)
    /* 5EAD4 8005DED4 030EC021 */  addu       $t8, $t8, $t6
    /* 5EAD8 8005DED8 8F18CDF8 */  lw         $t8, %lo(D_800BCDF8)($t8)
    /* 5EADC 8005DEDC 00B8102B */  sltu       $v0, $a1, $t8
  .L8005DEE0:
    /* 5EAE0 8005DEE0 03E00008 */  jr         $ra
    /* 5EAE4 8005DEE4 00000000 */   nop
endlabel viIsOnScreen

/* Reads the asked depth values out of the depth buffer. */
glabel viReadDepths
    /* 5EAE8 8005DEE8 3C08800C */  lui        $t0, %hi(D_800BCE20)
    /* 5EAEC 8005DEEC 3C09800C */  lui        $t1, %hi(D_800BCE22)
    /* 5EAF0 8005DEF0 2529CE22 */  addiu      $t1, $t1, %lo(D_800BCE22)
    /* 5EAF4 8005DEF4 2508CE20 */  addiu      $t0, $t0, %lo(D_800BCE20)
    /* 5EAF8 8005DEF8 91030000 */  lbu        $v1, 0x0($t0)
    /* 5EAFC 8005DEFC 3C04800C */  lui        $a0, %hi(D_800BCE18)
    /* 5EB00 8005DF00 00002825 */  or         $a1, $zero, $zero
    /* 5EB04 8005DF04 01233021 */  addu       $a2, $t1, $v1
    /* 5EB08 8005DF08 90CF0000 */  lbu        $t7, 0x0($a2)
    /* 5EB0C 8005DF0C 00037080 */  sll        $t6, $v1, 2
    /* 5EB10 8005DF10 008E2021 */  addu       $a0, $a0, $t6
    /* 5EB14 8005DF14 19E00022 */  blez       $t7, .L8005DFA0
    /* 5EB18 8005DF18 8C84CE18 */   lw        $a0, %lo(D_800BCE18)($a0)
    /* 5EB1C 8005DF1C 3C0B8009 */  lui        $t3, %hi(D_80093068)
    /* 5EB20 8005DF20 3C0A8009 */  lui        $t2, %hi(D_80093010)
    /* 5EB24 8005DF24 254A3010 */  addiu      $t2, $t2, %lo(D_80093010)
    /* 5EB28 8005DF28 256B3068 */  addiu      $t3, $t3, %lo(D_80093068)
    /* 5EB2C 8005DF2C 00801825 */  or         $v1, $a0, $zero
    /* 5EB30 8005DF30 8C620004 */  lw         $v0, 0x4($v1)
  .L8005DF34:
    /* 5EB34 8005DF34 04420013 */  bltzl      $v0, .L8005DF84
    /* 5EB38 8005DF38 AC600000 */   sw        $zero, 0x0($v1)
    /* 5EB3C 8005DF3C 8D580000 */  lw         $t8, 0x0($t2)
    /* 5EB40 8005DF40 0002C840 */  sll        $t9, $v0, 1
    /* 5EB44 8005DF44 03196021 */  addu       $t4, $t8, $t9
    /* 5EB48 8005DF48 95840000 */  lhu        $a0, 0x0($t4)
    /* 5EB4C 8005DF4C 00046883 */  sra        $t5, $a0, 2
    /* 5EB50 8005DF50 000D72C2 */  srl        $t6, $t5, 11
    /* 5EB54 8005DF54 31CF0007 */  andi       $t7, $t6, 0x7
    /* 5EB58 8005DF58 000FC0C0 */  sll        $t8, $t7, 3
    /* 5EB5C 8005DF5C 01783821 */  addu       $a3, $t3, $t8
    /* 5EB60 8005DF60 8CEC0000 */  lw         $t4, 0x0($a3)
    /* 5EB64 8005DF64 8CEE0004 */  lw         $t6, 0x4($a3)
    /* 5EB68 8005DF68 31B907FF */  andi       $t9, $t5, 0x7FF
    /* 5EB6C 8005DF6C 01996804 */  sllv       $t5, $t9, $t4
    /* 5EB70 8005DF70 01CD7821 */  addu       $t7, $t6, $t5
    /* 5EB74 8005DF74 000FC0C2 */  srl        $t8, $t7, 3
    /* 5EB78 8005DF78 10000002 */  b          .L8005DF84
    /* 5EB7C 8005DF7C AC780000 */   sw        $t8, 0x0($v1)
    /* 5EB80 8005DF80 AC600000 */  sw         $zero, 0x0($v1)
  .L8005DF84:
    /* 5EB84 8005DF84 90D90000 */  lbu        $t9, 0x0($a2)
    /* 5EB88 8005DF88 24A50001 */  addiu      $a1, $a1, 0x1
    /* 5EB8C 8005DF8C 2463000C */  addiu      $v1, $v1, 0xC
    /* 5EB90 8005DF90 00B9082A */  slt        $at, $a1, $t9
    /* 5EB94 8005DF94 5420FFE7 */  bnel       $at, $zero, .L8005DF34
    /* 5EB98 8005DF98 8C620004 */   lw        $v0, 0x4($v1)
    /* 5EB9C 8005DF9C 91030000 */  lbu        $v1, 0x0($t0)
  .L8005DFA0:
    /* 5EBA0 8005DFA0 386C0001 */  xori       $t4, $v1, 0x1
    /* 5EBA4 8005DFA4 318E00FF */  andi       $t6, $t4, 0xFF
    /* 5EBA8 8005DFA8 012E6821 */  addu       $t5, $t1, $t6
    /* 5EBAC 8005DFAC A10C0000 */  sb         $t4, 0x0($t0)
    /* 5EBB0 8005DFB0 A1A00000 */  sb         $zero, 0x0($t5)
    /* 5EBB4 8005DFB4 03E00008 */  jr         $ra
    /* 5EBB8 8005DFB8 00000000 */   nop
endlabel viReadDepths

/* Changes between the normal and the high resolution mode. */
glabel viSetHighRes
    /* 5EBBC 8005DFBC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 5EBC0 8005DFC0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5EBC4 8005DFC4 10800016 */  beqz       $a0, .L8005E020
    /* 5EBC8 8005DFC8 00000000 */   nop
    /* 5EBCC 8005DFCC 0C017594 */  jal        viSetMode
    /* 5EBD0 8005DFD0 24040007 */   addiu     $a0, $zero, 0x7
    /* 5EBD4 8005DFD4 3C028009 */  lui        $v0, %hi(D_80093020)
    /* 5EBD8 8005DFD8 24423020 */  addiu      $v0, $v0, %lo(D_80093020)
    /* 5EBDC 8005DFDC 8C450038 */  lw         $a1, 0x38($v0)
    /* 5EBE0 8005DFE0 8C46003C */  lw         $a2, 0x3C($v0)
    /* 5EBE4 8005DFE4 0C017630 */  jal        viSetBuffers
    /* 5EBE8 8005DFE8 24040001 */   addiu     $a0, $zero, 0x1
    /* 5EBEC 8005DFEC 0C0175D7 */  jal        viMakeMode
    /* 5EBF0 8005DFF0 00000000 */   nop
    /* 5EBF4 8005DFF4 240E000C */  addiu      $t6, $zero, 0xC
    /* 5EBF8 8005DFF8 3C01800C */  lui        $at, %hi(D_800BCE14)
    /* 5EBFC 8005DFFC AC2ECE14 */  sw         $t6, %lo(D_800BCE14)($at)
    /* 5EC00 8005E000 0C01F9E4 */  jal        osViBlack
    /* 5EC04 8005E004 24040001 */   addiu     $a0, $zero, 0x1
    /* 5EC08 8005E008 3C01800C */  lui        $at, %hi(D_800BCE58)
    /* 5EC0C 8005E00C A020CE58 */  sb         $zero, %lo(D_800BCE58)($at)
    /* 5EC10 8005E010 3C01800C */  lui        $at, %hi(D_800BCE2C)
    /* 5EC14 8005E014 240F0005 */  addiu      $t7, $zero, 0x5
    /* 5EC18 8005E018 10000015 */  b          .L8005E070
    /* 5EC1C 8005E01C A02FCE2C */   sb        $t7, %lo(D_800BCE2C)($at)
  .L8005E020:
    /* 5EC20 8005E020 0C017594 */  jal        viSetMode
    /* 5EC24 8005E024 24040001 */   addiu     $a0, $zero, 0x1
    /* 5EC28 8005E028 3C028009 */  lui        $v0, %hi(D_80093020)
    /* 5EC2C 8005E02C 24423020 */  addiu      $v0, $v0, %lo(D_80093020)
    /* 5EC30 8005E030 8C450000 */  lw         $a1, 0x0($v0)
    /* 5EC34 8005E034 8C460004 */  lw         $a2, 0x4($v0)
    /* 5EC38 8005E038 0C017630 */  jal        viSetBuffers
    /* 5EC3C 8005E03C 24040001 */   addiu     $a0, $zero, 0x1
    /* 5EC40 8005E040 0C0175D7 */  jal        viMakeMode
    /* 5EC44 8005E044 00000000 */   nop
    /* 5EC48 8005E048 2418000C */  addiu      $t8, $zero, 0xC
    /* 5EC4C 8005E04C 3C01800C */  lui        $at, %hi(D_800BCE14)
    /* 5EC50 8005E050 AC38CE14 */  sw         $t8, %lo(D_800BCE14)($at)
    /* 5EC54 8005E054 0C01F9E4 */  jal        osViBlack
    /* 5EC58 8005E058 24040001 */   addiu     $a0, $zero, 0x1
    /* 5EC5C 8005E05C 3C01800C */  lui        $at, %hi(D_800BCE58)
    /* 5EC60 8005E060 A020CE58 */  sb         $zero, %lo(D_800BCE58)($at)
    /* 5EC64 8005E064 3C01800C */  lui        $at, %hi(D_800BCE2C)
    /* 5EC68 8005E068 24190005 */  addiu      $t9, $zero, 0x5
    /* 5EC6C 8005E06C A039CE2C */  sb         $t9, %lo(D_800BCE2C)($at)
  .L8005E070:
    /* 5EC70 8005E070 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5EC74 8005E074 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 5EC78 8005E078 03E00008 */  jr         $ra
    /* 5EC7C 8005E07C 00000000 */   nop
endlabel viSetHighRes

/* Moves the picture on the TV for the screen position option. */
glabel viSetOffset
    /* 5EC80 8005E080 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 5EC84 8005E084 AFA40018 */  sw         $a0, 0x18($sp)
    /* 5EC88 8005E088 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 5EC8C 8005E08C AFA60020 */  sw         $a2, 0x20($sp)
    /* 5EC90 8005E090 308E00FF */  andi       $t6, $a0, 0xFF
    /* 5EC94 8005E094 00057E00 */  sll        $t7, $a1, 24
    /* 5EC98 8005E098 0006CE00 */  sll        $t9, $a2, 24
    /* 5EC9C 8005E09C 00193603 */  sra        $a2, $t9, 24
    /* 5ECA0 8005E0A0 000F2E03 */  sra        $a1, $t7, 24
    /* 5ECA4 8005E0A4 01C02025 */  or         $a0, $t6, $zero
    /* 5ECA8 8005E0A8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5ECAC 8005E0AC 3C01800C */  lui        $at, %hi(D_800BCE24)
    /* 5ECB0 8005E0B0 A025CE24 */  sb         $a1, %lo(D_800BCE24)($at)
    /* 5ECB4 8005E0B4 3C01800C */  lui        $at, %hi(D_800BCE25)
    /* 5ECB8 8005E0B8 1080004D */  beqz       $a0, .L8005E1F0
    /* 5ECBC 8005E0BC A026CE25 */   sb        $a2, %lo(D_800BCE25)($at)
    /* 5ECC0 8005E0C0 3C028000 */  lui        $v0, %hi(osTvType)
    /* 5ECC4 8005E0C4 8C420300 */  lw         $v0, %lo(osTvType)($v0)
    /* 5ECC8 8005E0C8 3C05800C */  lui        $a1, %hi(D_800BCDA0)
    /* 5ECCC 8005E0CC 3C09800C */  lui        $t1, %hi(D_800BCE10)
    /* 5ECD0 8005E0D0 14400003 */  bnez       $v0, .L8005E0E0
    /* 5ECD4 8005E0D4 24A5CDA0 */   addiu     $a1, $a1, %lo(D_800BCDA0)
    /* 5ECD8 8005E0D8 10000007 */  b          .L8005E0F8
    /* 5ECDC 8005E0DC 2402000E */   addiu     $v0, $zero, 0xE
  .L8005E0E0:
    /* 5ECE0 8005E0E0 24010002 */  addiu      $at, $zero, 0x2
    /* 5ECE4 8005E0E4 54410004 */  bnel       $v0, $at, .L8005E0F8
    /* 5ECE8 8005E0E8 00001025 */   or        $v0, $zero, $zero
    /* 5ECEC 8005E0EC 10000002 */  b          .L8005E0F8
    /* 5ECF0 8005E0F0 2402001C */   addiu     $v0, $zero, 0x1C
    /* 5ECF4 8005E0F4 00001025 */  or         $v0, $zero, $zero
  .L8005E0F8:
    /* 5ECF8 8005E0F8 8D29CE10 */  lw         $t1, %lo(D_800BCE10)($t1)
    /* 5ECFC 8005E0FC 2401000E */  addiu      $at, $zero, 0xE
    /* 5ED00 8005E100 00026880 */  sll        $t5, $v0, 2
    /* 5ED04 8005E104 15210009 */  bne        $t1, $at, .L8005E12C
    /* 5ED08 8005E108 01A26821 */   addu      $t5, $t5, $v0
    /* 5ED0C 8005E10C 00025080 */  sll        $t2, $v0, 2
    /* 5ED10 8005E110 01425021 */  addu       $t2, $t2, $v0
    /* 5ED14 8005E114 000A5100 */  sll        $t2, $t2, 4
    /* 5ED18 8005E118 3C0C8009 */  lui        $t4, %hi(D_80096CD0)
    /* 5ED1C 8005E11C 258C6CD0 */  addiu      $t4, $t4, %lo(D_80096CD0)
    /* 5ED20 8005E120 254B0370 */  addiu      $t3, $t2, 0x370
    /* 5ED24 8005E124 10000006 */  b          .L8005E140
    /* 5ED28 8005E128 016C2021 */   addu      $a0, $t3, $t4
  .L8005E12C:
    /* 5ED2C 8005E12C 000D6900 */  sll        $t5, $t5, 4
    /* 5ED30 8005E130 3C0F8009 */  lui        $t7, %hi(D_80096CD0)
    /* 5ED34 8005E134 25EF6CD0 */  addiu      $t7, $t7, %lo(D_80096CD0)
    /* 5ED38 8005E138 25AE00A0 */  addiu      $t6, $t5, 0xA0
    /* 5ED3C 8005E13C 01CF2021 */  addu       $a0, $t6, $t7
  .L8005E140:
    /* 5ED40 8005E140 0C01F140 */  jal        bcopy
    /* 5ED44 8005E144 24060050 */   addiu     $a2, $zero, 0x50
    /* 5ED48 8005E148 3C188000 */  lui        $t8, %hi(osTvType)
    /* 5ED4C 8005E14C 8F180300 */  lw         $t8, %lo(osTvType)($t8)
    /* 5ED50 8005E150 3C05800C */  lui        $a1, %hi(D_800BCDA0)
    /* 5ED54 8005E154 24A5CDA0 */  addiu      $a1, $a1, %lo(D_800BCDA0)
    /* 5ED58 8005E158 1700000C */  bnez       $t8, .L8005E18C
    /* 5ED5C 8005E15C 3C06800C */   lui       $a2, %hi(D_800BCE24)
    /* 5ED60 8005E160 8CB90030 */  lw         $t9, 0x30($a1)
    /* 5ED64 8005E164 8CA90044 */  lw         $t1, 0x44($a1)
    /* 5ED68 8005E168 3C020018 */  lui        $v0, (0x180000 >> 16)
    /* 5ED6C 8005E16C 03224023 */  subu       $t0, $t9, $v0
    /* 5ED70 8005E170 01225023 */  subu       $t2, $t1, $v0
    /* 5ED74 8005E174 ACA80030 */  sw         $t0, 0x30($a1)
    /* 5ED78 8005E178 ACAA0044 */  sw         $t2, 0x44($a1)
    /* 5ED7C 8005E17C 250C0010 */  addiu      $t4, $t0, 0x10
    /* 5ED80 8005E180 254E0010 */  addiu      $t6, $t2, 0x10
    /* 5ED84 8005E184 ACAC0030 */  sw         $t4, 0x30($a1)
    /* 5ED88 8005E188 ACAE0044 */  sw         $t6, 0x44($a1)
  .L8005E18C:
    /* 5ED8C 8005E18C 3C02800C */  lui        $v0, %hi(D_800BCE25)
    /* 5ED90 8005E190 8042CE25 */  lb         $v0, %lo(D_800BCE25)($v0)
    /* 5ED94 8005E194 8CAF0030 */  lw         $t7, 0x30($a1)
    /* 5ED98 8005E198 8CB90044 */  lw         $t9, 0x44($a1)
    /* 5ED9C 8005E19C 00021C40 */  sll        $v1, $v0, 17
    /* 5EDA0 8005E1A0 00022040 */  sll        $a0, $v0, 1
    /* 5EDA4 8005E1A4 01E3C021 */  addu       $t8, $t7, $v1
    /* 5EDA8 8005E1A8 03234021 */  addu       $t0, $t9, $v1
    /* 5EDAC 8005E1AC ACB80030 */  sw         $t8, 0x30($a1)
    /* 5EDB0 8005E1B0 ACA80044 */  sw         $t0, 0x44($a1)
    /* 5EDB4 8005E1B4 03045021 */  addu       $t2, $t8, $a0
    /* 5EDB8 8005E1B8 01046021 */  addu       $t4, $t0, $a0
    /* 5EDBC 8005E1BC ACAA0030 */  sw         $t2, 0x30($a1)
    /* 5EDC0 8005E1C0 ACAC0044 */  sw         $t4, 0x44($a1)
    /* 5EDC4 8005E1C4 80C6CE24 */  lb         $a2, %lo(D_800BCE24)($a2)
    /* 5EDC8 8005E1C8 8CAD001C */  lw         $t5, 0x1C($a1)
    /* 5EDCC 8005E1CC 24090003 */  addiu      $t1, $zero, 0x3
    /* 5EDD0 8005E1D0 00067440 */  sll        $t6, $a2, 17
    /* 5EDD4 8005E1D4 01AE7821 */  addu       $t7, $t5, $t6
    /* 5EDD8 8005E1D8 0006C840 */  sll        $t9, $a2, 1
    /* 5EDDC 8005E1DC ACAF001C */  sw         $t7, 0x1C($a1)
    /* 5EDE0 8005E1E0 01F94021 */  addu       $t0, $t7, $t9
    /* 5EDE4 8005E1E4 ACA8001C */  sw         $t0, 0x1C($a1)
    /* 5EDE8 8005E1E8 3C018009 */  lui        $at, %hi(D_80093060)
    /* 5EDEC 8005E1EC A0293060 */  sb         $t1, %lo(D_80093060)($at)
  .L8005E1F0:
    /* 5EDF0 8005E1F0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5EDF4 8005E1F4 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 5EDF8 8005E1F8 03E00008 */  jr         $ra
    /* 5EDFC 8005E1FC 00000000 */   nop
endlabel viSetOffset

/* DKR 97%. */
glabel osCreateViManager
    /* 5EE00 8005E200 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 5EE04 8005E204 AFB00020 */  sw         $s0, 0x20($sp)
    /* 5EE08 8005E208 3C108009 */  lui        $s0, %hi(D_800930B4)
    /* 5EE0C 8005E20C 261030B4 */  addiu      $s0, $s0, %lo(D_800930B4)
    /* 5EE10 8005E210 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 5EE14 8005E214 AFA40030 */  sw         $a0, 0x30($sp)
    /* 5EE18 8005E218 8E0E0000 */  lw         $t6, 0x0($s0)
    /* 5EE1C 8005E21C 55C00054 */  bnel       $t6, $zero, .L8005E370
    /* 5EE20 8005E220 8FBF0024 */   lw        $ra, 0x24($sp)
    /* 5EE24 8005E224 0C01FD04 */  jal        __osTimerServicesInit
    /* 5EE28 8005E228 00000000 */   nop
    /* 5EE2C 8005E22C 3C018009 */  lui        $at, %hi(D_800930D0)
    /* 5EE30 8005E230 3C04800C */  lui        $a0, %hi(D_800BE0A8)
    /* 5EE34 8005E234 3C05800C */  lui        $a1, %hi(D_800BE0C0)
    /* 5EE38 8005E238 AC2030D0 */  sw         $zero, %lo(D_800930D0)($at)
    /* 5EE3C 8005E23C 24A5E0C0 */  addiu      $a1, $a1, %lo(D_800BE0C0)
    /* 5EE40 8005E240 2484E0A8 */  addiu      $a0, $a0, %lo(D_800BE0A8)
    /* 5EE44 8005E244 0C01F510 */  jal        osCreateMesgQueue
    /* 5EE48 8005E248 24060005 */   addiu     $a2, $zero, 0x5
    /* 5EE4C 8005E24C 3C06800C */  lui        $a2, %hi(D_800BE0D8)
    /* 5EE50 8005E250 3C07800C */  lui        $a3, %hi(D_800BE0F0)
    /* 5EE54 8005E254 24E7E0F0 */  addiu      $a3, $a3, %lo(D_800BE0F0)
    /* 5EE58 8005E258 24C6E0D8 */  addiu      $a2, $a2, %lo(D_800BE0D8)
    /* 5EE5C 8005E25C 240F000D */  addiu      $t7, $zero, 0xD
    /* 5EE60 8005E260 2418000E */  addiu      $t8, $zero, 0xE
    /* 5EE64 8005E264 3C05800C */  lui        $a1, %hi(D_800BE0A8)
    /* 5EE68 8005E268 A4CF0000 */  sh         $t7, 0x0($a2)
    /* 5EE6C 8005E26C A0C00002 */  sb         $zero, 0x2($a2)
    /* 5EE70 8005E270 ACC00004 */  sw         $zero, 0x4($a2)
    /* 5EE74 8005E274 A4F80000 */  sh         $t8, 0x0($a3)
    /* 5EE78 8005E278 A0E00002 */  sb         $zero, 0x2($a3)
    /* 5EE7C 8005E27C ACE00004 */  sw         $zero, 0x4($a3)
    /* 5EE80 8005E280 24A5E0A8 */  addiu      $a1, $a1, %lo(D_800BE0A8)
    /* 5EE84 8005E284 0C01F51C */  jal        osSetEventMesg
    /* 5EE88 8005E288 24040007 */   addiu     $a0, $zero, 0x7
    /* 5EE8C 8005E28C 3C07800C */  lui        $a3, %hi(D_800BE0F0)
    /* 5EE90 8005E290 3C05800C */  lui        $a1, %hi(D_800BE0A8)
    /* 5EE94 8005E294 24E6E0F0 */  addiu      $a2, $a3, %lo(D_800BE0F0)
    /* 5EE98 8005E298 24A5E0A8 */  addiu      $a1, $a1, %lo(D_800BE0A8)
    /* 5EE9C 8005E29C 0C01F51C */  jal        osSetEventMesg
    /* 5EEA0 8005E2A0 24040003 */   addiu     $a0, $zero, 0x3
    /* 5EEA4 8005E2A4 2419FFFF */  addiu      $t9, $zero, -0x1
    /* 5EEA8 8005E2A8 AFB90028 */  sw         $t9, 0x28($sp)
    /* 5EEAC 8005E2AC 0C01FE88 */  jal        osGetThreadPri
    /* 5EEB0 8005E2B0 00002025 */   or        $a0, $zero, $zero
    /* 5EEB4 8005E2B4 8FA80030 */  lw         $t0, 0x30($sp)
    /* 5EEB8 8005E2B8 00002025 */  or         $a0, $zero, $zero
    /* 5EEBC 8005E2BC 0048082A */  slt        $at, $v0, $t0
    /* 5EEC0 8005E2C0 10200003 */  beqz       $at, .L8005E2D0
    /* 5EEC4 8005E2C4 01002825 */   or        $a1, $t0, $zero
    /* 5EEC8 8005E2C8 0C01F3A4 */  jal        osSetThreadPri
    /* 5EECC 8005E2CC AFA20028 */   sw        $v0, 0x28($sp)
  .L8005E2D0:
    /* 5EED0 8005E2D0 0C01FE90 */  jal        __osDisableInt
    /* 5EED4 8005E2D4 00000000 */   nop
    /* 5EED8 8005E2D8 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 5EEDC 8005E2DC 3C03800C */  lui        $v1, %hi(D_800BE0A8)
    /* 5EEE0 8005E2E0 3C04800C */  lui        $a0, %hi(D_800BCE78)
    /* 5EEE4 8005E2E4 3C0A800C */  lui        $t2, %hi(D_800BE0A8)
    /* 5EEE8 8005E2E8 2484CE78 */  addiu      $a0, $a0, %lo(D_800BCE78)
    /* 5EEEC 8005E2EC 2463E0A8 */  addiu      $v1, $v1, %lo(D_800BE0A8)
    /* 5EEF0 8005E2F0 24090001 */  addiu      $t1, $zero, 0x1
    /* 5EEF4 8005E2F4 254AE0A8 */  addiu      $t2, $t2, %lo(D_800BE0A8)
    /* 5EEF8 8005E2F8 3C068006 */  lui        $a2, %hi(viMgrMain)
    /* 5EEFC 8005E2FC AFA2002C */  sw         $v0, 0x2C($sp)
    /* 5EF00 8005E300 AE090000 */  sw         $t1, 0x0($s0)
    /* 5EF04 8005E304 AE040004 */  sw         $a0, 0x4($s0)
    /* 5EF08 8005E308 AE030008 */  sw         $v1, 0x8($s0)
    /* 5EF0C 8005E30C AE03000C */  sw         $v1, 0xC($s0)
    /* 5EF10 8005E310 AE000010 */  sw         $zero, 0x10($s0)
    /* 5EF14 8005E314 AE000014 */  sw         $zero, 0x14($s0)
    /* 5EF18 8005E318 AE000018 */  sw         $zero, 0x18($s0)
    /* 5EF1C 8005E31C 24C6E380 */  addiu      $a2, $a2, %lo(viMgrMain)
    /* 5EF20 8005E320 AFAA0010 */  sw         $t2, 0x10($sp)
    /* 5EF24 8005E324 00002825 */  or         $a1, $zero, $zero
    /* 5EF28 8005E328 02003825 */  or         $a3, $s0, $zero
    /* 5EF2C 8005E32C 0C017A64 */  jal        osCreateThread
    /* 5EF30 8005E330 AFAB0014 */   sw        $t3, 0x14($sp)
    /* 5EF34 8005E334 0C01FE38 */  jal        __osViInit
    /* 5EF38 8005E338 00000000 */   nop
    /* 5EF3C 8005E33C 3C04800C */  lui        $a0, %hi(D_800BCE78)
    /* 5EF40 8005E340 0C01F350 */  jal        osStartThread
    /* 5EF44 8005E344 2484CE78 */   addiu     $a0, $a0, %lo(D_800BCE78)
    /* 5EF48 8005E348 0C01FEAC */  jal        __osRestoreInt
    /* 5EF4C 8005E34C 8FA4002C */   lw        $a0, 0x2C($sp)
    /* 5EF50 8005E350 8FAC0028 */  lw         $t4, 0x28($sp)
    /* 5EF54 8005E354 2401FFFF */  addiu      $at, $zero, -0x1
    /* 5EF58 8005E358 00002025 */  or         $a0, $zero, $zero
    /* 5EF5C 8005E35C 51810004 */  beql       $t4, $at, .L8005E370
    /* 5EF60 8005E360 8FBF0024 */   lw        $ra, 0x24($sp)
    /* 5EF64 8005E364 0C01F3A4 */  jal        osSetThreadPri
    /* 5EF68 8005E368 01802825 */   or        $a1, $t4, $zero
    /* 5EF6C 8005E36C 8FBF0024 */  lw         $ra, 0x24($sp)
  .L8005E370:
    /* 5EF70 8005E370 8FB00020 */  lw         $s0, 0x20($sp)
    /* 5EF74 8005E374 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 5EF78 8005E378 03E00008 */  jr         $ra
    /* 5EF7C 8005E37C 00000000 */   nop
endlabel osCreateViManager

/* libultra: thread of the video manager. */
glabel viMgrMain
    /* 5EF80 8005E380 27BDFFA0 */  addiu      $sp, $sp, -0x60
    /* 5EF84 8005E384 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 5EF88 8005E388 AFBE0038 */  sw         $fp, 0x38($sp)
    /* 5EF8C 8005E38C AFB70034 */  sw         $s7, 0x34($sp)
    /* 5EF90 8005E390 AFB60030 */  sw         $s6, 0x30($sp)
    /* 5EF94 8005E394 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 5EF98 8005E398 AFB40028 */  sw         $s4, 0x28($sp)
    /* 5EF9C 8005E39C AFB30024 */  sw         $s3, 0x24($sp)
    /* 5EFA0 8005E3A0 AFB20020 */  sw         $s2, 0x20($sp)
    /* 5EFA4 8005E3A4 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 5EFA8 8005E3A8 AFB00018 */  sw         $s0, 0x18($sp)
    /* 5EFAC 8005E3AC AFA40060 */  sw         $a0, 0x60($sp)
    /* 5EFB0 8005E3B0 0C01FEB4 */  jal        __osViGetCurrentContext
    /* 5EFB4 8005E3B4 AFA00054 */   sw        $zero, 0x54($sp)
    /* 5EFB8 8005E3B8 94430002 */  lhu        $v1, 0x2($v0)
    /* 5EFBC 8005E3BC 3C01800C */  lui        $at, %hi(D_800BCE70)
    /* 5EFC0 8005E3C0 241E0011 */  addiu      $fp, $zero, 0x11
    /* 5EFC4 8005E3C4 14600004 */  bnez       $v1, .L8005E3D8
    /* 5EFC8 8005E3C8 A423CE70 */   sh        $v1, %lo(D_800BCE70)($at)
    /* 5EFCC 8005E3CC 24030001 */  addiu      $v1, $zero, 0x1
    /* 5EFD0 8005E3D0 3C01800C */  lui        $at, %hi(D_800BCE70)
    /* 5EFD4 8005E3D4 A423CE70 */  sh         $v1, %lo(D_800BCE70)($at)
  .L8005E3D8:
    /* 5EFD8 8005E3D8 3C14800D */  lui        $s4, %hi(D_800CEEBC)
    /* 5EFDC 8005E3DC 3C13800D */  lui        $s3, %hi(D_800CEEB8)
    /* 5EFE0 8005E3E0 3C12800D */  lui        $s2, %hi(D_800CEEB0)
    /* 5EFE4 8005E3E4 3C118009 */  lui        $s1, %hi(D_800930B0)
    /* 5EFE8 8005E3E8 263130B0 */  addiu      $s1, $s1, %lo(D_800930B0)
    /* 5EFEC 8005E3EC 2652EEB0 */  addiu      $s2, $s2, %lo(D_800CEEB0)
    /* 5EFF0 8005E3F0 2673EEB8 */  addiu      $s3, $s3, %lo(D_800CEEB8)
    /* 5EFF4 8005E3F4 2694EEBC */  addiu      $s4, $s4, %lo(D_800CEEBC)
    /* 5EFF8 8005E3F8 2417000E */  addiu      $s7, $zero, 0xE
    /* 5EFFC 8005E3FC 2416000D */  addiu      $s6, $zero, 0xD
    /* 5F000 8005E400 27B50054 */  addiu      $s5, $sp, 0x54
  .L8005E404:
    /* 5F004 8005E404 8FAE0060 */  lw         $t6, 0x60($sp)
  .L8005E408:
    /* 5F008 8005E408 02A02825 */  or         $a1, $s5, $zero
    /* 5F00C 8005E40C 24060001 */  addiu      $a2, $zero, 0x1
    /* 5F010 8005E410 0C01F4C0 */  jal        osRecvMesg
    /* 5F014 8005E414 8DC4000C */   lw        $a0, 0xC($t6)
    /* 5F018 8005E418 8FAF0054 */  lw         $t7, 0x54($sp)
    /* 5F01C 8005E41C 95E30000 */  lhu        $v1, 0x0($t7)
    /* 5F020 8005E420 50760008 */  beql       $v1, $s6, .L8005E444
    /* 5F024 8005E424 8E220000 */   lw        $v0, 0x0($s1)
    /* 5F028 8005E428 10770033 */  beq        $v1, $s7, .L8005E4F8
    /* 5F02C 8005E42C 00000000 */   nop
    /* 5F030 8005E430 107E0035 */  beq        $v1, $fp, .L8005E508
    /* 5F034 8005E434 8FA80054 */   lw        $t0, 0x54($sp)
    /* 5F038 8005E438 1000FFF3 */  b          .L8005E408
    /* 5F03C 8005E43C 8FAE0060 */   lw        $t6, 0x60($sp)
    /* 5F040 8005E440 8E220000 */  lw         $v0, 0x0($s1)
  .L8005E444:
    /* 5F044 8005E444 3C188009 */  lui        $t8, %hi(__osViNext)
    /* 5F048 8005E448 10400004 */  beqz       $v0, .L8005E45C
    /* 5F04C 8005E44C 00000000 */   nop
    /* 5F050 8005E450 8F187EC4 */  lw         $t8, %lo(__osViNext)($t8)
    /* 5F054 8005E454 AF020008 */  sw         $v0, 0x8($t8)
    /* 5F058 8005E458 AE200000 */  sw         $zero, 0x0($s1)
  .L8005E45C:
    /* 5F05C 8005E45C 0C01FEB8 */  jal        __osViSwapContext
    /* 5F060 8005E460 00000000 */   nop
    /* 5F064 8005E464 3C03800C */  lui        $v1, %hi(D_800BCE70)
    /* 5F068 8005E468 9463CE70 */  lhu        $v1, %lo(D_800BCE70)($v1)
    /* 5F06C 8005E46C 3C01800C */  lui        $at, %hi(D_800BCE70)
    /* 5F070 8005E470 2463FFFF */  addiu      $v1, $v1, -0x1
    /* 5F074 8005E474 3079FFFF */  andi       $t9, $v1, 0xFFFF
    /* 5F078 8005E478 1720000E */  bnez       $t9, .L8005E4B4
    /* 5F07C 8005E47C A439CE70 */   sh        $t9, %lo(D_800BCE70)($at)
    /* 5F080 8005E480 0C01FEB4 */  jal        __osViGetCurrentContext
    /* 5F084 8005E484 00000000 */   nop
    /* 5F088 8005E488 8C480010 */  lw         $t0, 0x10($v0)
    /* 5F08C 8005E48C 00408025 */  or         $s0, $v0, $zero
    /* 5F090 8005E490 00003025 */  or         $a2, $zero, $zero
    /* 5F094 8005E494 51000005 */  beql       $t0, $zero, .L8005E4AC
    /* 5F098 8005E498 96030002 */   lhu       $v1, 0x2($s0)
    /* 5F09C 8005E49C 8C440010 */  lw         $a0, 0x10($v0)
    /* 5F0A0 8005E4A0 0C01F46C */  jal        osSendMesg
    /* 5F0A4 8005E4A4 8C450014 */   lw        $a1, 0x14($v0)
    /* 5F0A8 8005E4A8 96030002 */  lhu        $v1, 0x2($s0)
  .L8005E4AC:
    /* 5F0AC 8005E4AC 3C01800C */  lui        $at, %hi(D_800BCE70)
    /* 5F0B0 8005E4B0 A423CE70 */  sh         $v1, %lo(D_800BCE70)($at)
  .L8005E4B4:
    /* 5F0B4 8005E4B4 8E890000 */  lw         $t1, 0x0($s4)
    /* 5F0B8 8005E4B8 8E700000 */  lw         $s0, 0x0($s3)
    /* 5F0BC 8005E4BC 252A0001 */  addiu      $t2, $t1, 0x1
    /* 5F0C0 8005E4C0 0C01FBEC */  jal        osGetCount
    /* 5F0C4 8005E4C4 AE8A0000 */   sw        $t2, 0x0($s4)
    /* 5F0C8 8005E4C8 8E4F0004 */  lw         $t7, 0x4($s2)
    /* 5F0CC 8005E4CC 00508023 */  subu       $s0, $v0, $s0
    /* 5F0D0 8005E4D0 8E4E0000 */  lw         $t6, 0x0($s2)
    /* 5F0D4 8005E4D4 020FC821 */  addu       $t9, $s0, $t7
    /* 5F0D8 8005E4D8 240C0000 */  addiu      $t4, $zero, 0x0
    /* 5F0DC 8005E4DC 032F082B */  sltu       $at, $t9, $t7
    /* 5F0E0 8005E4E0 002CC021 */  addu       $t8, $at, $t4
    /* 5F0E4 8005E4E4 030EC021 */  addu       $t8, $t8, $t6
    /* 5F0E8 8005E4E8 AE620000 */  sw         $v0, 0x0($s3)
    /* 5F0EC 8005E4EC AE580000 */  sw         $t8, 0x0($s2)
    /* 5F0F0 8005E4F0 1000FFC4 */  b          .L8005E404
    /* 5F0F4 8005E4F4 AE590004 */   sw        $t9, 0x4($s2)
  .L8005E4F8:
    /* 5F0F8 8005E4F8 0C01FD27 */  jal        __osTimerInterrupt
    /* 5F0FC 8005E4FC 00000000 */   nop
    /* 5F100 8005E500 1000FFC1 */  b          .L8005E408
    /* 5F104 8005E504 8FAE0060 */   lw        $t6, 0x60($sp)
  .L8005E508:
    /* 5F108 8005E508 8D090004 */  lw         $t1, 0x4($t0)
    /* 5F10C 8005E50C 1000FFBD */  b          .L8005E404
    /* 5F110 8005E510 AE290000 */   sw        $t1, 0x0($s1)
    /* 5F114 8005E514 00000000 */  nop
    /* 5F118 8005E518 00000000 */  nop
    /* 5F11C 8005E51C 00000000 */  nop
    /* 5F120 8005E520 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 5F124 8005E524 8FB00018 */  lw         $s0, 0x18($sp)
    /* 5F128 8005E528 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 5F12C 8005E52C 8FB20020 */  lw         $s2, 0x20($sp)
    /* 5F130 8005E530 8FB30024 */  lw         $s3, 0x24($sp)
    /* 5F134 8005E534 8FB40028 */  lw         $s4, 0x28($sp)
    /* 5F138 8005E538 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 5F13C 8005E53C 8FB60030 */  lw         $s6, 0x30($sp)
    /* 5F140 8005E540 8FB70034 */  lw         $s7, 0x34($sp)
    /* 5F144 8005E544 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 5F148 8005E548 03E00008 */  jr         $ra
    /* 5F14C 8005E54C 27BD0060 */   addiu     $sp, $sp, 0x60
endlabel viMgrMain

/* Like guPerspectiveF, with the limit 0xFFFF and 131072 / (near + far) for the perspective norm. */
glabel mtxfPerspective
    /* 5F150 8005E550 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 5F154 8005E554 AFA60038 */  sw         $a2, 0x38($sp)
    /* 5F158 8005E558 00803025 */  or         $a2, $a0, $zero
    /* 5F15C 8005E55C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5F160 8005E560 AFA40030 */  sw         $a0, 0x30($sp)
    /* 5F164 8005E564 AFA7003C */  sw         $a3, 0x3C($sp)
    /* 5F168 8005E568 00C02025 */  or         $a0, $a2, $zero
    /* 5F16C 8005E56C AFA50034 */  sw         $a1, 0x34($sp)
    /* 5F170 8005E570 0C01FFB8 */  jal        guMtxIdentF
    /* 5F174 8005E574 AFA60030 */   sw        $a2, 0x30($sp)
    /* 5F178 8005E578 3C01800A */  lui        $at, %hi(D_8009AD80)
    /* 5F17C 8005E57C C426AD80 */  lwc1       $f6, %lo(D_8009AD80)($at)
    /* 5F180 8005E580 C7A40038 */  lwc1       $f4, 0x38($sp)
    /* 5F184 8005E584 46062202 */  mul.s      $f8, $f4, $f6
    /* 5F188 8005E588 4600428D */  trunc.w.s  $f10, $f8
    /* 5F18C 8005E58C 44045000 */  mfc1       $a0, $f10
    /* 5F190 8005E590 00000000 */  nop
    /* 5F194 8005E594 00047C00 */  sll        $t7, $a0, 16
    /* 5F198 8005E598 000F2403 */  sra        $a0, $t7, 16
    /* 5F19C 8005E59C 0C005851 */  jal        sinCosF_B
    /* 5F1A0 8005E5A0 AFA40018 */   sw        $a0, 0x18($sp)
    /* 5F1A4 8005E5A4 8FA40018 */  lw         $a0, 0x18($sp)
    /* 5F1A8 8005E5A8 0C005844 */  jal        sinCosF_A
    /* 5F1AC 8005E5AC E7A0001C */   swc1      $f0, 0x1C($sp)
    /* 5F1B0 8005E5B0 C7A4001C */  lwc1       $f4, 0x1C($sp)
    /* 5F1B4 8005E5B4 C7A6003C */  lwc1       $f6, 0x3C($sp)
    /* 5F1B8 8005E5B8 C7AC0040 */  lwc1       $f12, 0x40($sp)
    /* 5F1BC 8005E5BC 46002083 */  div.s      $f2, $f4, $f0
    /* 5F1C0 8005E5C0 C7B00044 */  lwc1       $f16, 0x44($sp)
    /* 5F1C4 8005E5C4 8FA20030 */  lw         $v0, 0x30($sp)
    /* 5F1C8 8005E5C8 8FA50034 */  lw         $a1, 0x34($sp)
    /* 5F1CC 8005E5CC 46106480 */  add.s      $f18, $f12, $f16
    /* 5F1D0 8005E5D0 3C01BF80 */  lui        $at, (0xBF800000 >> 16)
    /* 5F1D4 8005E5D4 44812000 */  mtc1       $at, $f4
    /* 5F1D8 8005E5D8 46106381 */  sub.s      $f14, $f12, $f16
    /* 5F1DC 8005E5DC 00001825 */  or         $v1, $zero, $zero
    /* 5F1E0 8005E5E0 E444002C */  swc1       $f4, 0x2C($v0)
    /* 5F1E4 8005E5E4 44802000 */  mtc1       $zero, $f4
    /* 5F1E8 8005E5E8 24040004 */  addiu      $a0, $zero, 0x4
    /* 5F1EC 8005E5EC E444003C */  swc1       $f4, 0x3C($v0)
    /* 5F1F0 8005E5F0 460E9283 */  div.s      $f10, $f18, $f14
    /* 5F1F4 8005E5F4 E4420014 */  swc1       $f2, 0x14($v0)
    /* 5F1F8 8005E5F8 46061203 */  div.s      $f8, $f2, $f6
    /* 5F1FC 8005E5FC E44A0028 */  swc1       $f10, 0x28($v0)
    /* 5F200 8005E600 460C6180 */  add.s      $f6, $f12, $f12
    /* 5F204 8005E604 E4480000 */  swc1       $f8, 0x0($v0)
    /* 5F208 8005E608 46103202 */  mul.s      $f8, $f6, $f16
    /* 5F20C 8005E60C 460E4283 */  div.s      $f10, $f8, $f14
    /* 5F210 8005E610 E44A0038 */  swc1       $f10, 0x38($v0)
    /* 5F214 8005E614 C7A00048 */  lwc1       $f0, 0x48($sp)
    /* 5F218 8005E618 C4460000 */  lwc1       $f6, 0x0($v0)
    /* 5F21C 8005E61C 24630001 */  addiu      $v1, $v1, 0x1
    /* 5F220 8005E620 C44C0004 */  lwc1       $f12, 0x4($v0)
    /* 5F224 8005E624 46003382 */  mul.s      $f14, $f6, $f0
    /* 5F228 8005E628 C4500008 */  lwc1       $f16, 0x8($v0)
    /* 5F22C 8005E62C 10640010 */  beq        $v1, $a0, .L8005E670
    /* 5F230 8005E630 C44A000C */   lwc1      $f10, 0xC($v0)
  .L8005E634:
    /* 5F234 8005E634 46006202 */  mul.s      $f8, $f12, $f0
    /* 5F238 8005E638 C4460010 */  lwc1       $f6, 0x10($v0)
    /* 5F23C 8005E63C C44C0014 */  lwc1       $f12, 0x14($v0)
    /* 5F240 8005E640 46008102 */  mul.s      $f4, $f16, $f0
    /* 5F244 8005E644 C4500018 */  lwc1       $f16, 0x18($v0)
    /* 5F248 8005E648 24630001 */  addiu      $v1, $v1, 0x1
    /* 5F24C 8005E64C 46005082 */  mul.s      $f2, $f10, $f0
    /* 5F250 8005E650 C44A001C */  lwc1       $f10, 0x1C($v0)
    /* 5F254 8005E654 E44E0000 */  swc1       $f14, 0x0($v0)
    /* 5F258 8005E658 46003382 */  mul.s      $f14, $f6, $f0
    /* 5F25C 8005E65C E4480004 */  swc1       $f8, 0x4($v0)
    /* 5F260 8005E660 E4440008 */  swc1       $f4, 0x8($v0)
    /* 5F264 8005E664 24420010 */  addiu      $v0, $v0, 0x10
    /* 5F268 8005E668 1464FFF2 */  bne        $v1, $a0, .L8005E634
    /* 5F26C 8005E66C E442FFFC */   swc1      $f2, -0x4($v0)
  .L8005E670:
    /* 5F270 8005E670 46006202 */  mul.s      $f8, $f12, $f0
    /* 5F274 8005E674 24420010 */  addiu      $v0, $v0, 0x10
    /* 5F278 8005E678 E44EFFF0 */  swc1       $f14, -0x10($v0)
    /* 5F27C 8005E67C 46008102 */  mul.s      $f4, $f16, $f0
    /* 5F280 8005E680 00000000 */  nop
    /* 5F284 8005E684 46005082 */  mul.s      $f2, $f10, $f0
    /* 5F288 8005E688 E448FFF4 */  swc1       $f8, -0xC($v0)
    /* 5F28C 8005E68C E444FFF8 */  swc1       $f4, -0x8($v0)
    /* 5F290 8005E690 E442FFFC */  swc1       $f2, -0x4($v0)
    /* 5F294 8005E694 10A00032 */  beqz       $a1, .L8005E760
    /* 5F298 8005E698 3C014000 */   lui       $at, (0x40000000 >> 16)
    /* 5F29C 8005E69C 44813000 */  mtc1       $at, $f6
    /* 5F2A0 8005E6A0 3419FFFF */  ori        $t9, $zero, 0xFFFF
    /* 5F2A4 8005E6A4 3C014800 */  lui        $at, (0x48000000 >> 16)
    /* 5F2A8 8005E6A8 4606903E */  c.le.s     $f18, $f6
    /* 5F2AC 8005E6AC 00000000 */  nop
    /* 5F2B0 8005E6B0 45020004 */  bc1fl      .L8005E6C4
    /* 5F2B4 8005E6B4 44814000 */   mtc1      $at, $f8
    /* 5F2B8 8005E6B8 10000029 */  b          .L8005E760
    /* 5F2BC 8005E6BC A4B90000 */   sh        $t9, 0x0($a1)
    /* 5F2C0 8005E6C0 44814000 */  mtc1       $at, $f8
  .L8005E6C4:
    /* 5F2C4 8005E6C4 24090001 */  addiu      $t1, $zero, 0x1
    /* 5F2C8 8005E6C8 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 5F2CC 8005E6CC 46124283 */  div.s      $f10, $f8, $f18
    /* 5F2D0 8005E6D0 240B0001 */  addiu      $t3, $zero, 0x1
    /* 5F2D4 8005E6D4 4448F800 */  cfc1       $t0, $31
    /* 5F2D8 8005E6D8 44C9F800 */  ctc1       $t1, $31
    /* 5F2DC 8005E6DC 00000000 */  nop
    /* 5F2E0 8005E6E0 46005124 */  cvt.w.s    $f4, $f10
    /* 5F2E4 8005E6E4 4449F800 */  cfc1       $t1, $31
    /* 5F2E8 8005E6E8 00000000 */  nop
    /* 5F2EC 8005E6EC 31290078 */  andi       $t1, $t1, 0x78
    /* 5F2F0 8005E6F0 51200013 */  beql       $t1, $zero, .L8005E740
    /* 5F2F4 8005E6F4 44092000 */   mfc1      $t1, $f4
    /* 5F2F8 8005E6F8 44812000 */  mtc1       $at, $f4
    /* 5F2FC 8005E6FC 24090001 */  addiu      $t1, $zero, 0x1
    /* 5F300 8005E700 46045101 */  sub.s      $f4, $f10, $f4
    /* 5F304 8005E704 44C9F800 */  ctc1       $t1, $31
    /* 5F308 8005E708 00000000 */  nop
    /* 5F30C 8005E70C 46002124 */  cvt.w.s    $f4, $f4
    /* 5F310 8005E710 4449F800 */  cfc1       $t1, $31
    /* 5F314 8005E714 00000000 */  nop
    /* 5F318 8005E718 31290078 */  andi       $t1, $t1, 0x78
    /* 5F31C 8005E71C 15200005 */  bnez       $t1, .L8005E734
    /* 5F320 8005E720 00000000 */   nop
    /* 5F324 8005E724 44092000 */  mfc1       $t1, $f4
    /* 5F328 8005E728 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 5F32C 8005E72C 10000007 */  b          .L8005E74C
    /* 5F330 8005E730 01214825 */   or        $t1, $t1, $at
  .L8005E734:
    /* 5F334 8005E734 10000005 */  b          .L8005E74C
    /* 5F338 8005E738 2409FFFF */   addiu     $t1, $zero, -0x1
    /* 5F33C 8005E73C 44092000 */  mfc1       $t1, $f4
  .L8005E740:
    /* 5F340 8005E740 00000000 */  nop
    /* 5F344 8005E744 0520FFFB */  bltz       $t1, .L8005E734
    /* 5F348 8005E748 00000000 */   nop
  .L8005E74C:
    /* 5F34C 8005E74C 44C8F800 */  ctc1       $t0, $31
    /* 5F350 8005E750 312AFFFF */  andi       $t2, $t1, 0xFFFF
    /* 5F354 8005E754 1D400002 */  bgtz       $t2, .L8005E760
    /* 5F358 8005E758 A4A90000 */   sh        $t1, 0x0($a1)
    /* 5F35C 8005E75C A4AB0000 */  sh         $t3, 0x0($a1)
  .L8005E760:
    /* 5F360 8005E760 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5F364 8005E764 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 5F368 8005E768 03E00008 */  jr         $ra
    /* 5F36C 8005E76C 00000000 */   nop
endlabel mtxfPerspective

/* Like guPerspective: mtxfPerspective, then to fixed point. */
glabel mtxPerspective
    /* 5F370 8005E770 27BDFF98 */  addiu      $sp, $sp, -0x68
    /* 5F374 8005E774 44866000 */  mtc1       $a2, $f12
    /* 5F378 8005E778 44877000 */  mtc1       $a3, $f14
    /* 5F37C 8005E77C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 5F380 8005E780 AFA40068 */  sw         $a0, 0x68($sp)
    /* 5F384 8005E784 C7A40078 */  lwc1       $f4, 0x78($sp)
    /* 5F388 8005E788 C7A6007C */  lwc1       $f6, 0x7C($sp)
    /* 5F38C 8005E78C C7A80080 */  lwc1       $f8, 0x80($sp)
    /* 5F390 8005E790 44066000 */  mfc1       $a2, $f12
    /* 5F394 8005E794 44077000 */  mfc1       $a3, $f14
    /* 5F398 8005E798 27A40028 */  addiu      $a0, $sp, 0x28
    /* 5F39C 8005E79C E7A40010 */  swc1       $f4, 0x10($sp)
    /* 5F3A0 8005E7A0 E7A60014 */  swc1       $f6, 0x14($sp)
    /* 5F3A4 8005E7A4 0C017954 */  jal        mtxfPerspective
    /* 5F3A8 8005E7A8 E7A80018 */   swc1      $f8, 0x18($sp)
    /* 5F3AC 8005E7AC 27A40028 */  addiu      $a0, $sp, 0x28
    /* 5F3B0 8005E7B0 0C01FF78 */  jal        guMtxF2L
    /* 5F3B4 8005E7B4 8FA50068 */   lw        $a1, 0x68($sp)
    /* 5F3B8 8005E7B8 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 5F3BC 8005E7BC 27BD0068 */  addiu      $sp, $sp, 0x68
    /* 5F3C0 8005E7C0 03E00008 */  jr         $ra
    /* 5F3C4 8005E7C4 00000000 */   nop
endlabel mtxPerspective
    /* 5F3C8 8005E7C8 00000000 */  nop
    /* 5F3CC 8005E7CC 00000000 */  nop
