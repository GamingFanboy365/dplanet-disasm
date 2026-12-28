.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel guMtxF2L
    /* 809E0 8007FDE0 3C014780 */  lui        $at, (0x47800000 >> 16)
    /* 809E4 8007FDE4 44810000 */  mtc1       $at, $f0
    /* 809E8 8007FDE8 00A01025 */  or         $v0, $a1, $zero
    /* 809EC 8007FDEC 24A30020 */  addiu      $v1, $a1, 0x20
    /* 809F0 8007FDF0 00003025 */  or         $a2, $zero, $zero
    /* 809F4 8007FDF4 00803825 */  or         $a3, $a0, $zero
    /* 809F8 8007FDF8 240C0004 */  addiu      $t4, $zero, 0x4
    /* 809FC 8007FDFC 240B0002 */  addiu      $t3, $zero, 0x2
    /* 80A00 8007FE00 3C0AFFFF */  lui        $t2, (0xFFFF0000 >> 16)
  .L8007FE04:
    /* 80A04 8007FE04 00002025 */  or         $a0, $zero, $zero
    /* 80A08 8007FE08 00E04025 */  or         $t0, $a3, $zero
    /* 80A0C 8007FE0C C50E0004 */  lwc1       $f14, 0x4($t0)
    /* 80A10 8007FE10 24840001 */  addiu      $a0, $a0, 0x1
    /* 80A14 8007FE14 C5120000 */  lwc1       $f18, 0x0($t0)
    /* 80A18 8007FE18 46007402 */  mul.s      $f16, $f14, $f0
    /* 80A1C 8007FE1C 108B0019 */  beq        $a0, $t3, .L8007FE84
    /* 80A20 8007FE20 00000000 */   nop
  .L8007FE24:
    /* 80A24 8007FE24 46009382 */  mul.s      $f14, $f18, $f0
    /* 80A28 8007FE28 24840001 */  addiu      $a0, $a0, 0x1
    /* 80A2C 8007FE2C 24420004 */  addiu      $v0, $v0, 0x4
    /* 80A30 8007FE30 24630004 */  addiu      $v1, $v1, 0x4
    /* 80A34 8007FE34 25080008 */  addiu      $t0, $t0, 0x8
    /* 80A38 8007FE38 4600830D */  trunc.w.s  $f12, $f16
    /* 80A3C 8007FE3C 4600738D */  trunc.w.s  $f14, $f14
    /* 80A40 8007FE40 44096000 */  mfc1       $t1, $f12
    /* 80A44 8007FE44 44057000 */  mfc1       $a1, $f14
    /* 80A48 8007FE48 0009CC03 */  sra        $t9, $t1, 16
    /* 80A4C 8007FE4C 332DFFFF */  andi       $t5, $t9, 0xFFFF
    /* 80A50 8007FE50 00AAC024 */  and        $t8, $a1, $t2
    /* 80A54 8007FE54 030D7025 */  or         $t6, $t8, $t5
    /* 80A58 8007FE58 00057C00 */  sll        $t7, $a1, 16
    /* 80A5C 8007FE5C 01EAC824 */  and        $t9, $t7, $t2
    /* 80A60 8007FE60 AC4EFFFC */  sw         $t6, -0x4($v0)
    /* 80A64 8007FE64 3138FFFF */  andi       $t8, $t1, 0xFFFF
    /* 80A68 8007FE68 03386825 */  or         $t5, $t9, $t8
    /* 80A6C 8007FE6C AC6DFFFC */  sw         $t5, -0x4($v1)
    /* 80A70 8007FE70 C50E0004 */  lwc1       $f14, 0x4($t0)
    /* 80A74 8007FE74 C5120000 */  lwc1       $f18, 0x0($t0)
    /* 80A78 8007FE78 46007402 */  mul.s      $f16, $f14, $f0
    /* 80A7C 8007FE7C 148BFFE9 */  bne        $a0, $t3, .L8007FE24
    /* 80A80 8007FE80 00000000 */   nop
  .L8007FE84:
    /* 80A84 8007FE84 46009382 */  mul.s      $f14, $f18, $f0
    /* 80A88 8007FE88 25080008 */  addiu      $t0, $t0, 0x8
    /* 80A8C 8007FE8C 24420004 */  addiu      $v0, $v0, 0x4
    /* 80A90 8007FE90 24630004 */  addiu      $v1, $v1, 0x4
    /* 80A94 8007FE94 4600830D */  trunc.w.s  $f12, $f16
    /* 80A98 8007FE98 4600738D */  trunc.w.s  $f14, $f14
    /* 80A9C 8007FE9C 44096000 */  mfc1       $t1, $f12
    /* 80AA0 8007FEA0 44057000 */  mfc1       $a1, $f14
    /* 80AA4 8007FEA4 0009CC03 */  sra        $t9, $t1, 16
    /* 80AA8 8007FEA8 332DFFFF */  andi       $t5, $t9, 0xFFFF
    /* 80AAC 8007FEAC 00AAC024 */  and        $t8, $a1, $t2
    /* 80AB0 8007FEB0 030D7025 */  or         $t6, $t8, $t5
    /* 80AB4 8007FEB4 00057C00 */  sll        $t7, $a1, 16
    /* 80AB8 8007FEB8 01EAC824 */  and        $t9, $t7, $t2
    /* 80ABC 8007FEBC 3138FFFF */  andi       $t8, $t1, 0xFFFF
    /* 80AC0 8007FEC0 AC4EFFFC */  sw         $t6, -0x4($v0)
    /* 80AC4 8007FEC4 03386825 */  or         $t5, $t9, $t8
    /* 80AC8 8007FEC8 AC6DFFFC */  sw         $t5, -0x4($v1)
    /* 80ACC 8007FECC 24C60001 */  addiu      $a2, $a2, 0x1
    /* 80AD0 8007FED0 14CCFFCC */  bne        $a2, $t4, .L8007FE04
    /* 80AD4 8007FED4 24E70010 */   addiu     $a3, $a3, 0x10
    /* 80AD8 8007FED8 03E00008 */  jr         $ra
    /* 80ADC 8007FEDC 00000000 */   nop
endlabel guMtxF2L

glabel guMtxIdentF
    /* 80AE0 8007FEE0 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 80AE4 8007FEE4 00801825 */  or         $v1, $a0, $zero
    /* 80AE8 8007FEE8 44810000 */  mtc1       $at, $f0
    /* 80AEC 8007FEEC 44801000 */  mtc1       $zero, $f2
    /* 80AF0 8007FEF0 24040001 */  addiu      $a0, $zero, 0x1
    /* 80AF4 8007FEF4 00001025 */  or         $v0, $zero, $zero
    /* 80AF8 8007FEF8 24070004 */  addiu      $a3, $zero, 0x4
    /* 80AFC 8007FEFC 24060003 */  addiu      $a2, $zero, 0x3
    /* 80B00 8007FF00 24050002 */  addiu      $a1, $zero, 0x2
  .L8007FF04:
    /* 80B04 8007FF04 54400004 */  bnel       $v0, $zero, .L8007FF18
    /* 80B08 8007FF08 E4620000 */   swc1      $f2, 0x0($v1)
    /* 80B0C 8007FF0C 10000002 */  b          .L8007FF18
    /* 80B10 8007FF10 E4600000 */   swc1      $f0, 0x0($v1)
    /* 80B14 8007FF14 E4620000 */  swc1       $f2, 0x0($v1)
  .L8007FF18:
    /* 80B18 8007FF18 54440004 */  bnel       $v0, $a0, .L8007FF2C
    /* 80B1C 8007FF1C E4620004 */   swc1      $f2, 0x4($v1)
    /* 80B20 8007FF20 10000002 */  b          .L8007FF2C
    /* 80B24 8007FF24 E4600004 */   swc1      $f0, 0x4($v1)
    /* 80B28 8007FF28 E4620004 */  swc1       $f2, 0x4($v1)
  .L8007FF2C:
    /* 80B2C 8007FF2C 54450004 */  bnel       $v0, $a1, .L8007FF40
    /* 80B30 8007FF30 E4620008 */   swc1      $f2, 0x8($v1)
    /* 80B34 8007FF34 10000002 */  b          .L8007FF40
    /* 80B38 8007FF38 E4600008 */   swc1      $f0, 0x8($v1)
    /* 80B3C 8007FF3C E4620008 */  swc1       $f2, 0x8($v1)
  .L8007FF40:
    /* 80B40 8007FF40 54460004 */  bnel       $v0, $a2, .L8007FF54
    /* 80B44 8007FF44 E462000C */   swc1      $f2, 0xC($v1)
    /* 80B48 8007FF48 10000002 */  b          .L8007FF54
    /* 80B4C 8007FF4C E460000C */   swc1      $f0, 0xC($v1)
    /* 80B50 8007FF50 E462000C */  swc1       $f2, 0xC($v1)
  .L8007FF54:
    /* 80B54 8007FF54 24420001 */  addiu      $v0, $v0, 0x1
    /* 80B58 8007FF58 1447FFEA */  bne        $v0, $a3, .L8007FF04
    /* 80B5C 8007FF5C 24630010 */   addiu     $v1, $v1, 0x10
    /* 80B60 8007FF60 03E00008 */  jr         $ra
    /* 80B64 8007FF64 00000000 */   nop
endlabel guMtxIdentF

glabel guMtxIdent
    /* 80B68 8007FF68 27BDFFA8 */  addiu      $sp, $sp, -0x58
    /* 80B6C 8007FF6C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 80B70 8007FF70 AFA40058 */  sw         $a0, 0x58($sp)
    /* 80B74 8007FF74 0C01FFB8 */  jal        guMtxIdentF
    /* 80B78 8007FF78 27A40018 */   addiu     $a0, $sp, 0x18
    /* 80B7C 8007FF7C 27A40018 */  addiu      $a0, $sp, 0x18
    /* 80B80 8007FF80 0C01FF78 */  jal        guMtxF2L
    /* 80B84 8007FF84 8FA50058 */   lw        $a1, 0x58($sp)
    /* 80B88 8007FF88 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 80B8C 8007FF8C 27BD0058 */  addiu      $sp, $sp, 0x58
    /* 80B90 8007FF90 03E00008 */  jr         $ra
    /* 80B94 8007FF94 00000000 */   nop
endlabel guMtxIdent

glabel guMtxL2F
    /* 80B98 8007FF98 3C013780 */  lui        $at, (0x37800000 >> 16)
    /* 80B9C 8007FF9C 44810000 */  mtc1       $at, $f0
    /* 80BA0 8007FFA0 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 80BA4 8007FFA4 00A01025 */  or         $v0, $a1, $zero
    /* 80BA8 8007FFA8 24A30020 */  addiu      $v1, $a1, 0x20
    /* 80BAC 8007FFAC 00003025 */  or         $a2, $zero, $zero
    /* 80BB0 8007FFB0 00804025 */  or         $t0, $a0, $zero
    /* 80BB4 8007FFB4 240C0004 */  addiu      $t4, $zero, 0x4
    /* 80BB8 8007FFB8 240B0002 */  addiu      $t3, $zero, 0x2
    /* 80BBC 8007FFBC 3C0AFFFF */  lui        $t2, (0xFFFF0000 >> 16)
  .L8007FFC0:
    /* 80BC0 8007FFC0 00002025 */  or         $a0, $zero, $zero
    /* 80BC4 8007FFC4 01004825 */  or         $t1, $t0, $zero
  .L8007FFC8:
    /* 80BC8 8007FFC8 8C6E0000 */  lw         $t6, 0x0($v1)
    /* 80BCC 8007FFCC 8C590000 */  lw         $t9, 0x0($v0)
    /* 80BD0 8007FFD0 24840001 */  addiu      $a0, $a0, 0x1
    /* 80BD4 8007FFD4 000E7C02 */  srl        $t7, $t6, 16
    /* 80BD8 8007FFD8 31F8FFFF */  andi       $t8, $t7, 0xFFFF
    /* 80BDC 8007FFDC 032A6824 */  and        $t5, $t9, $t2
    /* 80BE0 8007FFE0 030D7025 */  or         $t6, $t8, $t5
    /* 80BE4 8007FFE4 AFAE0004 */  sw         $t6, 0x4($sp)
    /* 80BE8 8007FFE8 8C580000 */  lw         $t8, 0x0($v0)
    /* 80BEC 8007FFEC 8FA50004 */  lw         $a1, 0x4($sp)
    /* 80BF0 8007FFF0 8C6F0000 */  lw         $t7, 0x0($v1)
    /* 80BF4 8007FFF4 00186C00 */  sll        $t5, $t8, 16
    /* 80BF8 8007FFF8 44852000 */  mtc1       $a1, $f4
    /* 80BFC 8007FFFC 01AA7024 */  and        $t6, $t5, $t2
    /* 80C00 80080000 31F9FFFF */  andi       $t9, $t7, 0xFFFF
    /* 80C04 80080004 032E3825 */  or         $a3, $t9, $t6
    /* 80C08 80080008 468021A0 */  cvt.s.w    $f6, $f4
    /* 80C0C 8008000C 44875000 */  mtc1       $a3, $f10
    /* 80C10 80080010 AFA70000 */  sw         $a3, 0x0($sp)
    /* 80C14 80080014 25290008 */  addiu      $t1, $t1, 0x8
    /* 80C18 80080018 24420004 */  addiu      $v0, $v0, 0x4
    /* 80C1C 8008001C 46805420 */  cvt.s.w    $f16, $f10
    /* 80C20 80080020 46003202 */  mul.s      $f8, $f6, $f0
    /* 80C24 80080024 24630004 */  addiu      $v1, $v1, 0x4
    /* 80C28 80080028 46008482 */  mul.s      $f18, $f16, $f0
    /* 80C2C 8008002C E528FFF8 */  swc1       $f8, -0x8($t1)
    /* 80C30 80080030 148BFFE5 */  bne        $a0, $t3, .L8007FFC8
    /* 80C34 80080034 E532FFFC */   swc1      $f18, -0x4($t1)
    /* 80C38 80080038 24C60001 */  addiu      $a2, $a2, 0x1
    /* 80C3C 8008003C 14CCFFE0 */  bne        $a2, $t4, .L8007FFC0
    /* 80C40 80080040 25080010 */   addiu     $t0, $t0, 0x10
    /* 80C44 80080044 03E00008 */  jr         $ra
    /* 80C48 80080048 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel guMtxL2F
    /* 80C4C 8008004C 00000000 */  nop
