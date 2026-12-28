.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel string_to_u32
    /* 836D0 80082AD0 908E0000 */  lbu        $t6, 0x0($a0)
    /* 836D4 80082AD4 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 836D8 80082AD8 31CF00FF */  andi       $t7, $t6, 0xFF
    /* 836DC 80082ADC 000FC600 */  sll        $t8, $t7, 24
    /* 836E0 80082AE0 AFB80004 */  sw         $t8, 0x4($sp)
    /* 836E4 80082AE4 90990001 */  lbu        $t9, 0x1($a0)
    /* 836E8 80082AE8 332800FF */  andi       $t0, $t9, 0xFF
    /* 836EC 80082AEC 00084C00 */  sll        $t1, $t0, 16
    /* 836F0 80082AF0 03095025 */  or         $t2, $t8, $t1
    /* 836F4 80082AF4 AFAA0004 */  sw         $t2, 0x4($sp)
    /* 836F8 80082AF8 908B0002 */  lbu        $t3, 0x2($a0)
    /* 836FC 80082AFC 316C00FF */  andi       $t4, $t3, 0xFF
    /* 83700 80082B00 000C6A00 */  sll        $t5, $t4, 8
    /* 83704 80082B04 014D7025 */  or         $t6, $t2, $t5
    /* 83708 80082B08 AFAE0004 */  sw         $t6, 0x4($sp)
    /* 8370C 80082B0C 908F0003 */  lbu        $t7, 0x3($a0)
    /* 83710 80082B10 31F900FF */  andi       $t9, $t7, 0xFF
    /* 83714 80082B14 01D94025 */  or         $t0, $t6, $t9
    /* 83718 80082B18 AFA80004 */  sw         $t0, 0x4($sp)
    /* 8371C 80082B1C 27BD0008 */  addiu      $sp, $sp, 0x8
    /* 83720 80082B20 03E00008 */  jr         $ra
    /* 83724 80082B24 01001025 */   or        $v0, $t0, $zero
endlabel string_to_u32

glabel send_packet
    /* 83728 80082B28 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 8372C 80082B2C 93AE0004 */  lbu        $t6, 0x4($sp)
    /* 83730 80082B30 30B90003 */  andi       $t9, $a1, 0x3
    /* 83734 80082B34 33280003 */  andi       $t0, $t9, 0x3
    /* 83738 80082B38 31CFFF03 */  andi       $t7, $t6, 0xFF03
    /* 8373C 80082B3C 35F80030 */  ori        $t8, $t7, 0x30
    /* 83740 80082B40 330900FF */  andi       $t1, $t8, 0xFF
    /* 83744 80082B44 312AFFFC */  andi       $t2, $t1, 0xFFFC
    /* 83748 80082B48 A3B80004 */  sb         $t8, 0x4($sp)
    /* 8374C 80082B4C 010A5825 */  or         $t3, $t0, $t2
    /* 83750 80082B50 A3AB0004 */  sb         $t3, 0x4($sp)
    /* 83754 80082B54 10A0000B */  beqz       $a1, .L80082B84
    /* 83758 80082B58 AFA00000 */   sw        $zero, 0x0($sp)
  .L80082B5C:
    /* 8375C 80082B5C 8FAC0000 */  lw         $t4, 0x0($sp)
    /* 83760 80082B60 008C6821 */  addu       $t5, $a0, $t4
    /* 83764 80082B64 91AE0000 */  lbu        $t6, 0x0($t5)
    /* 83768 80082B68 03AC7821 */  addu       $t7, $sp, $t4
    /* 8376C 80082B6C A1EE0005 */  sb         $t6, 0x5($t7)
    /* 83770 80082B70 8FB90000 */  lw         $t9, 0x0($sp)
    /* 83774 80082B74 27380001 */  addiu      $t8, $t9, 0x1
    /* 83778 80082B78 0305082B */  sltu       $at, $t8, $a1
    /* 8377C 80082B7C 1420FFF7 */  bnez       $at, .L80082B5C
    /* 83780 80082B80 AFB80000 */   sw        $t8, 0x0($sp)
  .L80082B84:
    /* 83784 80082B84 27A90004 */  addiu      $t1, $sp, 0x4
    /* 83788 80082B88 8D280000 */  lw         $t0, 0x0($t1)
    /* 8378C 80082B8C 3C0AC000 */  lui        $t2, (0xC0000000 >> 16)
    /* 83790 80082B90 27BD0008 */  addiu      $sp, $sp, 0x8
    /* 83794 80082B94 03E00008 */  jr         $ra
    /* 83798 80082B98 AD480000 */   sw        $t0, (0xC0000000 & 0xFFFF)($t2)
endlabel send_packet

glabel clear_IP6
    /* 8379C 80082B9C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 837A0 80082BA0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 837A4 80082BA4 0C0205F0 */  jal        __osGetCause
    /* 837A8 80082BA8 00000000 */   nop
    /* 837AC 80082BAC 304E2000 */  andi       $t6, $v0, 0x2000
    /* 837B0 80082BB0 15C00006 */  bnez       $t6, .L80082BCC
    /* 837B4 80082BB4 00000000 */   nop
  .L80082BB8:
    /* 837B8 80082BB8 0C0205F0 */  jal        __osGetCause
    /* 837BC 80082BBC 00000000 */   nop
    /* 837C0 80082BC0 304F2000 */  andi       $t7, $v0, 0x2000
    /* 837C4 80082BC4 11E0FFFC */  beqz       $t7, .L80082BB8
    /* 837C8 80082BC8 00000000 */   nop
  .L80082BCC:
    /* 837CC 80082BCC 3C18C000 */  lui        $t8, (0xC000000C >> 16)
    /* 837D0 80082BD0 0C0205F0 */  jal        __osGetCause
    /* 837D4 80082BD4 AF00000C */   sw        $zero, (0xC000000C & 0xFFFF)($t8)
    /* 837D8 80082BD8 30592000 */  andi       $t9, $v0, 0x2000
    /* 837DC 80082BDC 13200006 */  beqz       $t9, .L80082BF8
    /* 837E0 80082BE0 00000000 */   nop
  .L80082BE4:
    /* 837E4 80082BE4 0C0205F0 */  jal        __osGetCause
    /* 837E8 80082BE8 00000000 */   nop
    /* 837EC 80082BEC 30482000 */  andi       $t0, $v0, 0x2000
    /* 837F0 80082BF0 1500FFFC */  bnez       $t0, .L80082BE4
    /* 837F4 80082BF4 00000000 */   nop
  .L80082BF8:
    /* 837F8 80082BF8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 837FC 80082BFC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 83800 80082C00 03E00008 */  jr         $ra
    /* 83804 80082C04 00000000 */   nop
endlabel clear_IP6

glabel send
    /* 83808 80082C08 3C0E8009 */  lui        $t6, %hi(D_80097F80)
    /* 8380C 80082C0C 8DCE7F80 */  lw         $t6, %lo(D_80097F80)($t6)
    /* 83810 80082C10 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 83814 80082C14 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 83818 80082C18 AFA40028 */  sw         $a0, 0x28($sp)
    /* 8381C 80082C1C AFA5002C */  sw         $a1, 0x2C($sp)
    /* 83820 80082C20 15C00005 */  bnez       $t6, .L80082C38
    /* 83824 80082C24 AFA00020 */   sw        $zero, 0x20($sp)
    /* 83828 80082C28 0C020AE7 */  jal        clear_IP6
    /* 8382C 80082C2C 00000000 */   nop
    /* 83830 80082C30 10000003 */  b          .L80082C40
    /* 83834 80082C34 AFA0001C */   sw        $zero, 0x1C($sp)
  .L80082C38:
    /* 83838 80082C38 240F0001 */  addiu      $t7, $zero, 0x1
    /* 8383C 80082C3C AFAF001C */  sw         $t7, 0x1C($sp)
  .L80082C40:
    /* 83840 80082C40 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 83844 80082C44 1300001B */  beqz       $t8, .L80082CB4
    /* 83848 80082C48 00000000 */   nop
  .L80082C4C:
    /* 8384C 80082C4C 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 83850 80082C50 2F210003 */  sltiu      $at, $t9, 0x3
    /* 83854 80082C54 10200003 */  beqz       $at, .L80082C64
    /* 83858 80082C58 00000000 */   nop
    /* 8385C 80082C5C 10000003 */  b          .L80082C6C
    /* 83860 80082C60 AFB90024 */   sw        $t9, 0x24($sp)
  .L80082C64:
    /* 83864 80082C64 24080003 */  addiu      $t0, $zero, 0x3
    /* 83868 80082C68 AFA80024 */  sw         $t0, 0x24($sp)
  .L80082C6C:
    /* 8386C 80082C6C 8FA90028 */  lw         $t1, 0x28($sp)
    /* 83870 80082C70 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 83874 80082C74 8FA50024 */  lw         $a1, 0x24($sp)
    /* 83878 80082C78 0C020ACA */  jal        send_packet
    /* 8387C 80082C7C 012A2021 */   addu      $a0, $t1, $t2
    /* 83880 80082C80 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 83884 80082C84 8FAB002C */  lw         $t3, 0x2C($sp)
    /* 83888 80082C88 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 8388C 80082C8C 016C6823 */  subu       $t5, $t3, $t4
    /* 83890 80082C90 01CC7821 */  addu       $t7, $t6, $t4
    /* 83894 80082C94 AFAD002C */  sw         $t5, 0x2C($sp)
    /* 83898 80082C98 11A00003 */  beqz       $t5, .L80082CA8
    /* 8389C 80082C9C AFAF0020 */   sw        $t7, 0x20($sp)
    /* 838A0 80082CA0 0C020AE7 */  jal        clear_IP6
    /* 838A4 80082CA4 00000000 */   nop
  .L80082CA8:
    /* 838A8 80082CA8 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 838AC 80082CAC 1700FFE7 */  bnez       $t8, .L80082C4C
    /* 838B0 80082CB0 00000000 */   nop
  .L80082CB4:
    /* 838B4 80082CB4 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 838B8 80082CB8 13200003 */  beqz       $t9, .L80082CC8
    /* 838BC 80082CBC 00000000 */   nop
    /* 838C0 80082CC0 0C020AE7 */  jal        clear_IP6
    /* 838C4 80082CC4 00000000 */   nop
  .L80082CC8:
    /* 838C8 80082CC8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 838CC 80082CCC 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 838D0 80082CD0 03E00008 */  jr         $ra
    /* 838D4 80082CD4 00000000 */   nop
endlabel send

/* Remote debugger stub: part of Nintendo's development libultra, left in the build. */
glabel kdebugserver
    /* 838D8 80082CD8 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 838DC 80082CDC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 838E0 80082CE0 AFA40028 */  sw         $a0, 0x28($sp)
    /* 838E4 80082CE4 AFA00024 */  sw         $zero, 0x24($sp)
  .L80082CE8:
    /* 838E8 80082CE8 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 838EC 80082CEC 3C18800A */  lui        $t8, %hi(D_80098080)
    /* 838F0 80082CF0 8F188080 */  lw         $t8, %lo(D_80098080)($t8)
    /* 838F4 80082CF4 03AE7821 */  addu       $t7, $sp, $t6
    /* 838F8 80082CF8 91EF0029 */  lbu        $t7, 0x29($t7)
    /* 838FC 80082CFC 3C19800A */  lui        $t9, %hi(D_80098080)
    /* 83900 80082D00 8F398080 */  lw         $t9, %lo(D_80098080)($t9)
    /* 83904 80082D04 3C01800D */  lui        $at, %hi(D_800CF110)
    /* 83908 80082D08 8FA90024 */  lw         $t1, 0x24($sp)
    /* 8390C 80082D0C 00380821 */  addu       $at, $at, $t8
    /* 83910 80082D10 A02FF110 */  sb         $t7, %lo(D_800CF110)($at)
    /* 83914 80082D14 3C01800A */  lui        $at, %hi(D_80098080)
    /* 83918 80082D18 27280001 */  addiu      $t0, $t9, 0x1
    /* 8391C 80082D1C AC288080 */  sw         $t0, %lo(D_80098080)($at)
    /* 83920 80082D20 252A0001 */  addiu      $t2, $t1, 0x1
    /* 83924 80082D24 2D410003 */  sltiu      $at, $t2, 0x3
    /* 83928 80082D28 1420FFEF */  bnez       $at, .L80082CE8
    /* 8392C 80082D2C AFAA0024 */   sw        $t2, 0x24($sp)
    /* 83930 80082D30 3C0B800D */  lui        $t3, %hi(D_800CF110)
    /* 83934 80082D34 256BF110 */  addiu      $t3, $t3, %lo(D_800CF110)
    /* 83938 80082D38 916C0000 */  lbu        $t4, 0x0($t3)
    /* 8393C 80082D3C 24010002 */  addiu      $at, $zero, 0x2
    /* 83940 80082D40 15810009 */  bne        $t4, $at, .L80082D68
    /* 83944 80082D44 00000000 */   nop
    /* 83948 80082D48 3C048009 */  lui        $a0, %hi(D_80097EE0)
    /* 8394C 80082D4C 8C847EE0 */  lw         $a0, %lo(D_80097EE0)($a0)
    /* 83950 80082D50 24050190 */  addiu      $a1, $zero, 0x190
    /* 83954 80082D54 0C020B02 */  jal        send
    /* 83958 80082D58 24840020 */   addiu     $a0, $a0, 0x20
    /* 8395C 80082D5C 3C01800A */  lui        $at, %hi(D_80098080)
    /* 83960 80082D60 10000019 */  b          .L80082DC8
    /* 83964 80082D64 AC208080 */   sw        $zero, %lo(D_80098080)($at)
  .L80082D68:
    /* 83968 80082D68 3C0D800A */  lui        $t5, %hi(D_80098080)
    /* 8396C 80082D6C 8DAD8080 */  lw         $t5, %lo(D_80098080)($t5)
    /* 83970 80082D70 2DA10009 */  sltiu      $at, $t5, 0x9
    /* 83974 80082D74 14200014 */  bnez       $at, .L80082DC8
    /* 83978 80082D78 00000000 */   nop
    /* 8397C 80082D7C 3C0E800D */  lui        $t6, %hi(D_800CF110)
    /* 83980 80082D80 25CEF110 */  addiu      $t6, $t6, %lo(D_800CF110)
    /* 83984 80082D84 91CF0000 */  lbu        $t7, 0x0($t6)
    /* 83988 80082D88 24010001 */  addiu      $at, $zero, 0x1
    /* 8398C 80082D8C 15E1000E */  bne        $t7, $at, .L80082DC8
    /* 83990 80082D90 00000000 */   nop
    /* 83994 80082D94 0C020AB4 */  jal        string_to_u32
    /* 83998 80082D98 25C40001 */   addiu     $a0, $t6, 0x1
    /* 8399C 80082D9C 3C04800D */  lui        $a0, %hi(D_800CF110)
    /* 839A0 80082DA0 2484F110 */  addiu      $a0, $a0, %lo(D_800CF110)
    /* 839A4 80082DA4 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 839A8 80082DA8 0C020AB4 */  jal        string_to_u32
    /* 839AC 80082DAC 24840005 */   addiu     $a0, $a0, 0x5
    /* 839B0 80082DB0 AFA20020 */  sw         $v0, 0x20($sp)
    /* 839B4 80082DB4 8FA50020 */  lw         $a1, 0x20($sp)
    /* 839B8 80082DB8 0C020B02 */  jal        send
    /* 839BC 80082DBC 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 839C0 80082DC0 3C01800A */  lui        $at, %hi(D_80098080)
    /* 839C4 80082DC4 AC208080 */  sw         $zero, %lo(D_80098080)($at)
  .L80082DC8:
    /* 839C8 80082DC8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 839CC 80082DCC 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 839D0 80082DD0 03E00008 */  jr         $ra
    /* 839D4 80082DD4 00000000 */   nop
endlabel kdebugserver
    /* 839D8 80082DD8 00000000 */  nop
    /* 839DC 80082DDC 00000000 */  nop
