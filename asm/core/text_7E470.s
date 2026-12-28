.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osContStartReadData
    /* 7E470 8007D870 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7E474 8007D874 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7E478 8007D878 0C01F6A8 */  jal        __osSiGetAccess
    /* 7E47C 8007D87C AFA40020 */   sw        $a0, 0x20($sp)
    /* 7E480 8007D880 3C0E800D */  lui        $t6, %hi(D_800CD430)
    /* 7E484 8007D884 91CED430 */  lbu        $t6, %lo(D_800CD430)($t6)
    /* 7E488 8007D888 24010001 */  addiu      $at, $zero, 0x1
    /* 7E48C 8007D88C 11C1000B */  beq        $t6, $at, .L8007D8BC
    /* 7E490 8007D890 00000000 */   nop
    /* 7E494 8007D894 0C01F660 */  jal        __osPackReadData
    /* 7E498 8007D898 00000000 */   nop
    /* 7E49C 8007D89C 3C05800D */  lui        $a1, %hi(D_800CD3F0)
    /* 7E4A0 8007D8A0 24A5D3F0 */  addiu      $a1, $a1, %lo(D_800CD3F0)
    /* 7E4A4 8007D8A4 0C01F6C4 */  jal        __osSiRawStartDma
    /* 7E4A8 8007D8A8 24040001 */   addiu     $a0, $zero, 0x1
    /* 7E4AC 8007D8AC 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7E4B0 8007D8B0 00002825 */  or         $a1, $zero, $zero
    /* 7E4B4 8007D8B4 0C01F4C0 */  jal        osRecvMesg
    /* 7E4B8 8007D8B8 24060001 */   addiu     $a2, $zero, 0x1
  .L8007D8BC:
    /* 7E4BC 8007D8BC 3C05800D */  lui        $a1, %hi(D_800CD3F0)
    /* 7E4C0 8007D8C0 24A5D3F0 */  addiu      $a1, $a1, %lo(D_800CD3F0)
    /* 7E4C4 8007D8C4 0C01F6C4 */  jal        __osSiRawStartDma
    /* 7E4C8 8007D8C8 00002025 */   or        $a0, $zero, $zero
    /* 7E4CC 8007D8CC 240F0001 */  addiu      $t7, $zero, 0x1
    /* 7E4D0 8007D8D0 3C01800D */  lui        $at, %hi(D_800CD430)
    /* 7E4D4 8007D8D4 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7E4D8 8007D8D8 0C01F6B9 */  jal        __osSiRelAccess
    /* 7E4DC 8007D8DC A02FD430 */   sb        $t7, %lo(D_800CD430)($at)
    /* 7E4E0 8007D8E0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7E4E4 8007D8E4 8FA2001C */  lw         $v0, 0x1C($sp)
    /* 7E4E8 8007D8E8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7E4EC 8007D8EC 03E00008 */  jr         $ra
    /* 7E4F0 8007D8F0 00000000 */   nop
endlabel osContStartReadData

glabel osContGetReadData
    /* 7E4F4 8007D8F4 3C05800D */  lui        $a1, %hi(D_800CD431)
    /* 7E4F8 8007D8F8 24A5D431 */  addiu      $a1, $a1, %lo(D_800CD431)
    /* 7E4FC 8007D8FC 90AE0000 */  lbu        $t6, 0x0($a1)
    /* 7E500 8007D900 3C02800D */  lui        $v0, %hi(D_800CD3F0)
    /* 7E504 8007D904 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 7E508 8007D908 2442D3F0 */  addiu      $v0, $v0, %lo(D_800CD3F0)
    /* 7E50C 8007D90C 19C0001A */  blez       $t6, .L8007D978
    /* 7E510 8007D910 00001825 */   or        $v1, $zero, $zero
    /* 7E514 8007D914 27A60004 */  addiu      $a2, $sp, 0x4
  .L8007D918:
    /* 7E518 8007D918 88410000 */  lwl        $at, 0x0($v0)
    /* 7E51C 8007D91C 98410003 */  lwr        $at, 0x3($v0)
    /* 7E520 8007D920 ACC10000 */  sw         $at, 0x0($a2)
    /* 7E524 8007D924 88580004 */  lwl        $t8, 0x4($v0)
    /* 7E528 8007D928 98580007 */  lwr        $t8, 0x7($v0)
    /* 7E52C 8007D92C ACD80004 */  sw         $t8, 0x4($a2)
    /* 7E530 8007D930 93B90006 */  lbu        $t9, 0x6($sp)
    /* 7E534 8007D934 332800C0 */  andi       $t0, $t9, 0xC0
    /* 7E538 8007D938 00084903 */  sra        $t1, $t0, 4
    /* 7E53C 8007D93C 312A00FF */  andi       $t2, $t1, 0xFF
    /* 7E540 8007D940 15400007 */  bnez       $t2, .L8007D960
    /* 7E544 8007D944 A0890004 */   sb        $t1, 0x4($a0)
    /* 7E548 8007D948 97AB0008 */  lhu        $t3, 0x8($sp)
    /* 7E54C 8007D94C A48B0000 */  sh         $t3, 0x0($a0)
    /* 7E550 8007D950 83AC000A */  lb         $t4, 0xA($sp)
    /* 7E554 8007D954 A08C0002 */  sb         $t4, 0x2($a0)
    /* 7E558 8007D958 83AD000B */  lb         $t5, 0xB($sp)
    /* 7E55C 8007D95C A08D0003 */  sb         $t5, 0x3($a0)
  .L8007D960:
    /* 7E560 8007D960 90AE0000 */  lbu        $t6, 0x0($a1)
    /* 7E564 8007D964 24630001 */  addiu      $v1, $v1, 0x1
    /* 7E568 8007D968 24420008 */  addiu      $v0, $v0, 0x8
    /* 7E56C 8007D96C 006E082A */  slt        $at, $v1, $t6
    /* 7E570 8007D970 1420FFE9 */  bnez       $at, .L8007D918
    /* 7E574 8007D974 24840006 */   addiu     $a0, $a0, 0x6
  .L8007D978:
    /* 7E578 8007D978 03E00008 */  jr         $ra
    /* 7E57C 8007D97C 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel osContGetReadData

glabel __osPackReadData
    /* 7E580 8007D980 3C05800D */  lui        $a1, %hi(D_800CD3F0)
    /* 7E584 8007D984 24A5D3F0 */  addiu      $a1, $a1, %lo(D_800CD3F0)
    /* 7E588 8007D988 3C04800D */  lui        $a0, %hi(D_800CD3F0)
    /* 7E58C 8007D98C 3C03800D */  lui        $v1, %hi(D_800CD42C)
    /* 7E590 8007D990 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7E594 8007D994 00A01025 */  or         $v0, $a1, $zero
    /* 7E598 8007D998 2463D42C */  addiu      $v1, $v1, %lo(D_800CD42C)
    /* 7E59C 8007D99C 2484D3F0 */  addiu      $a0, $a0, %lo(D_800CD3F0)
  .L8007D9A0:
    /* 7E5A0 8007D9A0 24840004 */  addiu      $a0, $a0, 0x4
    /* 7E5A4 8007D9A4 0083082B */  sltu       $at, $a0, $v1
    /* 7E5A8 8007D9A8 1420FFFD */  bnez       $at, .L8007D9A0
    /* 7E5AC 8007D9AC AC80FFFC */   sw        $zero, -0x4($a0)
    /* 7E5B0 8007D9B0 3C04800D */  lui        $a0, %hi(D_800CD431)
    /* 7E5B4 8007D9B4 2484D431 */  addiu      $a0, $a0, %lo(D_800CD431)
    /* 7E5B8 8007D9B8 908C0000 */  lbu        $t4, 0x0($a0)
    /* 7E5BC 8007D9BC 240E0001 */  addiu      $t6, $zero, 0x1
    /* 7E5C0 8007D9C0 240F00FF */  addiu      $t7, $zero, 0xFF
    /* 7E5C4 8007D9C4 24180001 */  addiu      $t8, $zero, 0x1
    /* 7E5C8 8007D9C8 24190004 */  addiu      $t9, $zero, 0x4
    /* 7E5CC 8007D9CC 24080001 */  addiu      $t0, $zero, 0x1
    /* 7E5D0 8007D9D0 3409FFFF */  ori        $t1, $zero, 0xFFFF
    /* 7E5D4 8007D9D4 240AFFFF */  addiu      $t2, $zero, -0x1
    /* 7E5D8 8007D9D8 240BFFFF */  addiu      $t3, $zero, -0x1
    /* 7E5DC 8007D9DC ACAE003C */  sw         $t6, 0x3C($a1)
    /* 7E5E0 8007D9E0 A3AF000C */  sb         $t7, 0xC($sp)
    /* 7E5E4 8007D9E4 A3B8000D */  sb         $t8, 0xD($sp)
    /* 7E5E8 8007D9E8 A3B9000E */  sb         $t9, 0xE($sp)
    /* 7E5EC 8007D9EC A3A8000F */  sb         $t0, 0xF($sp)
    /* 7E5F0 8007D9F0 A7A90010 */  sh         $t1, 0x10($sp)
    /* 7E5F4 8007D9F4 A3AA0012 */  sb         $t2, 0x12($sp)
    /* 7E5F8 8007D9F8 A3AB0013 */  sb         $t3, 0x13($sp)
    /* 7E5FC 8007D9FC 1980000E */  blez       $t4, .L8007DA38
    /* 7E600 8007DA00 00001825 */   or        $v1, $zero, $zero
    /* 7E604 8007DA04 27A5000C */  addiu      $a1, $sp, 0xC
    /* 7E608 8007DA08 8CA10000 */  lw         $at, 0x0($a1)
  .L8007DA0C:
    /* 7E60C 8007DA0C 24630001 */  addiu      $v1, $v1, 0x1
    /* 7E610 8007DA10 24420008 */  addiu      $v0, $v0, 0x8
    /* 7E614 8007DA14 A841FFF8 */  swl        $at, -0x8($v0)
    /* 7E618 8007DA18 B841FFFB */  swr        $at, -0x5($v0)
    /* 7E61C 8007DA1C 8CAE0004 */  lw         $t6, 0x4($a1)
    /* 7E620 8007DA20 A84EFFFC */  swl        $t6, -0x4($v0)
    /* 7E624 8007DA24 B84EFFFF */  swr        $t6, -0x1($v0)
    /* 7E628 8007DA28 908F0000 */  lbu        $t7, 0x0($a0)
    /* 7E62C 8007DA2C 006F082A */  slt        $at, $v1, $t7
    /* 7E630 8007DA30 5420FFF6 */  bnel       $at, $zero, .L8007DA0C
    /* 7E634 8007DA34 8CA10000 */   lw        $at, 0x0($a1)
  .L8007DA38:
    /* 7E638 8007DA38 241800FE */  addiu      $t8, $zero, 0xFE
    /* 7E63C 8007DA3C A0580000 */  sb         $t8, 0x0($v0)
    /* 7E640 8007DA40 03E00008 */  jr         $ra
    /* 7E644 8007DA44 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel __osPackReadData
    /* 7E648 8007DA48 00000000 */  nop
    /* 7E64C 8007DA4C 00000000 */  nop
