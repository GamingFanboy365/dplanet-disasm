.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osAiSetFrequency
    /* 7E870 8007DC70 3C058009 */  lui        $a1, %hi(D_80096C48)
    /* 7E874 8007DC74 24A56C48 */  addiu      $a1, $a1, %lo(D_80096C48)
    /* 7E878 8007DC78 8CAE0000 */  lw         $t6, 0x0($a1)
    /* 7E87C 8007DC7C 44844000 */  mtc1       $a0, $f8
    /* 7E880 8007DC80 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 7E884 8007DC84 448E2000 */  mtc1       $t6, $f4
    /* 7E888 8007DC88 468042A0 */  cvt.s.w    $f10, $f8
    /* 7E88C 8007DC8C 04810004 */  bgez       $a0, .L8007DCA0
    /* 7E890 8007DC90 468021A0 */   cvt.s.w   $f6, $f4
    /* 7E894 8007DC94 44818000 */  mtc1       $at, $f16
    /* 7E898 8007DC98 00000000 */  nop
    /* 7E89C 8007DC9C 46105280 */  add.s      $f10, $f10, $f16
  .L8007DCA0:
    /* 7E8A0 8007DCA0 460A3483 */  div.s      $f18, $f6, $f10
    /* 7E8A4 8007DCA4 3C013F00 */  lui        $at, (0x3F000000 >> 16)
    /* 7E8A8 8007DCA8 44812000 */  mtc1       $at, $f4
    /* 7E8AC 8007DCAC 24030001 */  addiu      $v1, $zero, 0x1
    /* 7E8B0 8007DCB0 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 7E8B4 8007DCB4 3C08A450 */  lui        $t0, %hi(AI_DACRATE_REG)
    /* 7E8B8 8007DCB8 3C0AA450 */  lui        $t2, %hi(AI_BITRATE_REG)
    /* 7E8BC 8007DCBC 46049000 */  add.s      $f0, $f18, $f4
    /* 7E8C0 8007DCC0 444FF800 */  cfc1       $t7, $31
    /* 7E8C4 8007DCC4 44C3F800 */  ctc1       $v1, $31
    /* 7E8C8 8007DCC8 00000000 */  nop
    /* 7E8CC 8007DCCC 46000224 */  cvt.w.s    $f8, $f0
    /* 7E8D0 8007DCD0 4443F800 */  cfc1       $v1, $31
    /* 7E8D4 8007DCD4 00000000 */  nop
    /* 7E8D8 8007DCD8 30630078 */  andi       $v1, $v1, 0x78
    /* 7E8DC 8007DCDC 50600013 */  beql       $v1, $zero, .L8007DD2C
    /* 7E8E0 8007DCE0 44034000 */   mfc1      $v1, $f8
    /* 7E8E4 8007DCE4 44814000 */  mtc1       $at, $f8
    /* 7E8E8 8007DCE8 24030001 */  addiu      $v1, $zero, 0x1
    /* 7E8EC 8007DCEC 46080201 */  sub.s      $f8, $f0, $f8
    /* 7E8F0 8007DCF0 44C3F800 */  ctc1       $v1, $31
    /* 7E8F4 8007DCF4 00000000 */  nop
    /* 7E8F8 8007DCF8 46004224 */  cvt.w.s    $f8, $f8
    /* 7E8FC 8007DCFC 4443F800 */  cfc1       $v1, $31
    /* 7E900 8007DD00 00000000 */  nop
    /* 7E904 8007DD04 30630078 */  andi       $v1, $v1, 0x78
    /* 7E908 8007DD08 14600005 */  bnez       $v1, .L8007DD20
    /* 7E90C 8007DD0C 00000000 */   nop
    /* 7E910 8007DD10 44034000 */  mfc1       $v1, $f8
    /* 7E914 8007DD14 3C018000 */  lui        $at, 0x8000
    /* 7E918 8007DD18 10000007 */  b          .L8007DD38
    /* 7E91C 8007DD1C 00611825 */   or        $v1, $v1, $at
  .L8007DD20:
    /* 7E920 8007DD20 10000005 */  b          .L8007DD38
    /* 7E924 8007DD24 2403FFFF */   addiu     $v1, $zero, -0x1
    /* 7E928 8007DD28 44034000 */  mfc1       $v1, $f8
  .L8007DD2C:
    /* 7E92C 8007DD2C 00000000 */  nop
    /* 7E930 8007DD30 0460FFFB */  bltz       $v1, .L8007DD20
    /* 7E934 8007DD34 00000000 */   nop
  .L8007DD38:
    /* 7E938 8007DD38 44CFF800 */  ctc1       $t7, $31
    /* 7E93C 8007DD3C 2C610084 */  sltiu      $at, $v1, 0x84
    /* 7E940 8007DD40 10200003 */  beqz       $at, .L8007DD50
    /* 7E944 8007DD44 2479FFFF */   addiu     $t9, $v1, -0x1
    /* 7E948 8007DD48 03E00008 */  jr         $ra
    /* 7E94C 8007DD4C 2402FFFF */   addiu     $v0, $zero, -0x1
  .L8007DD50:
    /* 7E950 8007DD50 24010042 */  addiu      $at, $zero, 0x42
    /* 7E954 8007DD54 0061001B */  divu       $zero, $v1, $at
    /* 7E958 8007DD58 00001012 */  mflo       $v0
    /* 7E95C 8007DD5C 305800FF */  andi       $t8, $v0, 0xFF
    /* 7E960 8007DD60 2B010011 */  slti       $at, $t8, 0x11
    /* 7E964 8007DD64 14200002 */  bnez       $at, .L8007DD70
    /* 7E968 8007DD68 304400FF */   andi      $a0, $v0, 0xFF
    /* 7E96C 8007DD6C 24040010 */  addiu      $a0, $zero, 0x10
  .L8007DD70:
    /* 7E970 8007DD70 AD190010 */  sw         $t9, %lo(AI_DACRATE_REG)($t0)
    /* 7E974 8007DD74 2489FFFF */  addiu      $t1, $a0, -0x1
    /* 7E978 8007DD78 AD490014 */  sw         $t1, %lo(AI_BITRATE_REG)($t2)
    /* 7E97C 8007DD7C 8CAB0000 */  lw         $t3, 0x0($a1)
    /* 7E980 8007DD80 0163001A */  div        $zero, $t3, $v1
    /* 7E984 8007DD84 00001012 */  mflo       $v0
    /* 7E988 8007DD88 14600002 */  bnez       $v1, .L8007DD94
    /* 7E98C 8007DD8C 00000000 */   nop
    /* 7E990 8007DD90 0007000D */  break      7
  .L8007DD94:
    /* 7E994 8007DD94 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7E998 8007DD98 14610004 */  bne        $v1, $at, .L8007DDAC
    /* 7E99C 8007DD9C 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 7E9A0 8007DDA0 15610002 */  bne        $t3, $at, .L8007DDAC
    /* 7E9A4 8007DDA4 00000000 */   nop
    /* 7E9A8 8007DDA8 0006000D */  break      6
  .L8007DDAC:
    /* 7E9AC 8007DDAC 03E00008 */  jr         $ra
    /* 7E9B0 8007DDB0 00000000 */   nop
endlabel osAiSetFrequency
    /* 7E9B4 8007DDB4 00000000 */  nop
    /* 7E9B8 8007DDB8 00000000 */  nop
    /* 7E9BC 8007DDBC 00000000 */  nop
