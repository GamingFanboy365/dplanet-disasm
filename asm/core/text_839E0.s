.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra: sends the state of the thread that crashed (0x1B0 bytes). */
glabel __rmonSendFault
    /* 839E0 80082DE0 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 839E4 80082DE4 AFA40030 */  sw         $a0, 0x30($sp)
    /* 839E8 80082DE8 44802000 */  mtc1       $zero, $f4
    /* 839EC 80082DEC 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 839F0 80082DF0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 839F4 80082DF4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 839F8 80082DF8 AFA00024 */  sw         $zero, 0x24($sp)
    /* 839FC 80082DFC E7A4002C */  swc1       $f4, 0x2C($sp)
    /* 83A00 80082E00 AFAE0028 */  sw         $t6, 0x28($sp)
  .L80082E04:
    /* 83A04 80082E04 8FB80024 */  lw         $t8, 0x24($sp)
    /* 83A08 80082E08 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 83A0C 80082E0C 241901B0 */  addiu      $t9, $zero, 0x1B0
    /* 83A10 80082E10 24060002 */  addiu      $a2, $zero, 0x2
    /* 83A14 80082E14 03382823 */  subu       $a1, $t9, $t8
    /* 83A18 80082E18 0C0209B0 */  jal        __osRdbSend
    /* 83A1C 80082E1C 01F82021 */   addu      $a0, $t7, $t8
    /* 83A20 80082E20 8FA80024 */  lw         $t0, 0x24($sp)
    /* 83A24 80082E24 00408025 */  or         $s0, $v0, $zero
    /* 83A28 80082E28 01104821 */  addu       $t1, $t0, $s0
    /* 83A2C 80082E2C AFA90024 */  sw         $t1, 0x24($sp)
    /* 83A30 80082E30 8FAA0024 */  lw         $t2, 0x24($sp)
    /* 83A34 80082E34 2D4101B0 */  sltiu      $at, $t2, 0x1B0
    /* 83A38 80082E38 1420FFF2 */  bnez       $at, .L80082E04
    /* 83A3C 80082E3C 00000000 */   nop
    /* 83A40 80082E40 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 83A44 80082E44 8FB00018 */  lw         $s0, 0x18($sp)
    /* 83A48 80082E48 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 83A4C 80082E4C 03E00008 */  jr         $ra
    /* 83A50 80082E50 00000000 */   nop
endlabel __rmonSendFault

/* libultra: sends one byte to the debugger until it is taken. */
glabel __rmonSendHeader
    /* 83A54 80082E54 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 83A58 80082E58 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 83A5C 80082E5C AFB00018 */  sw         $s0, 0x18($sp)
    /* 83A60 80082E60 AFA0002C */  sw         $zero, 0x2C($sp)
  .L80082E64:
    /* 83A64 80082E64 27A40028 */  addiu      $a0, $sp, 0x28
    /* 83A68 80082E68 24050001 */  addiu      $a1, $zero, 0x1
    /* 83A6C 80082E6C 0C0209B0 */  jal        __osRdbSend
    /* 83A70 80082E70 2406000A */   addiu     $a2, $zero, 0xA
    /* 83A74 80082E74 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 83A78 80082E78 00408025 */  or         $s0, $v0, $zero
    /* 83A7C 80082E7C 01D07821 */  addu       $t7, $t6, $s0
    /* 83A80 80082E80 AFAF002C */  sw         $t7, 0x2C($sp)
    /* 83A84 80082E84 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 83A88 80082E88 1B00FFF6 */  blez       $t8, .L80082E64
    /* 83A8C 80082E8C 00000000 */   nop
    /* 83A90 80082E90 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 83A94 80082E94 8FB00018 */  lw         $s0, 0x18($sp)
    /* 83A98 80082E98 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 83A9C 80082E9C 03E00008 */  jr         $ra
    /* 83AA0 80082EA0 00000000 */   nop
endlabel __rmonSendHeader

/* libultra: sends one word to the debugger until it is taken. */
glabel __rmonSendWord
    /* 83AA4 80082EA4 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 83AA8 80082EA8 27AE0030 */  addiu      $t6, $sp, 0x30
    /* 83AAC 80082EAC AFBF001C */  sw         $ra, 0x1C($sp)
    /* 83AB0 80082EB0 AFA40030 */  sw         $a0, 0x30($sp)
    /* 83AB4 80082EB4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 83AB8 80082EB8 AFA0002C */  sw         $zero, 0x2C($sp)
    /* 83ABC 80082EBC AFAE0028 */  sw         $t6, 0x28($sp)
  .L80082EC0:
    /* 83AC0 80082EC0 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 83AC4 80082EC4 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 83AC8 80082EC8 24190004 */  addiu      $t9, $zero, 0x4
    /* 83ACC 80082ECC 24060008 */  addiu      $a2, $zero, 0x8
    /* 83AD0 80082ED0 03382823 */  subu       $a1, $t9, $t8
    /* 83AD4 80082ED4 0C0209B0 */  jal        __osRdbSend
    /* 83AD8 80082ED8 01F82021 */   addu      $a0, $t7, $t8
    /* 83ADC 80082EDC 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 83AE0 80082EE0 00408025 */  or         $s0, $v0, $zero
    /* 83AE4 80082EE4 01104821 */  addu       $t1, $t0, $s0
    /* 83AE8 80082EE8 AFA9002C */  sw         $t1, 0x2C($sp)
    /* 83AEC 80082EEC 8FAA002C */  lw         $t2, 0x2C($sp)
    /* 83AF0 80082EF0 29410004 */  slti       $at, $t2, 0x4
    /* 83AF4 80082EF4 1420FFF2 */  bnez       $at, .L80082EC0
    /* 83AF8 80082EF8 00000000 */   nop
    /* 83AFC 80082EFC 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 83B00 80082F00 8FB00018 */  lw         $s0, 0x18($sp)
    /* 83B04 80082F04 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 83B08 80082F08 03E00008 */  jr         $ra
    /* 83B0C 80082F0C 00000000 */   nop
endlabel __rmonSendWord

/* libultra: receives debugger requests and executes them. */
glabel __rmonIOhandler
    /* 83B10 80082F10 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 83B14 80082F14 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 83B18 80082F18 3C04800D */  lui        $a0, %hi(D_800CF120)
    /* 83B1C 80082F1C 3C05800D */  lui        $a1, %hi(D_800CF138)
    /* 83B20 80082F20 AFB00018 */  sw         $s0, 0x18($sp)
    /* 83B24 80082F24 24A5F138 */  addiu      $a1, $a1, %lo(D_800CF138)
    /* 83B28 80082F28 2484F120 */  addiu      $a0, $a0, %lo(D_800CF120)
    /* 83B2C 80082F2C 0C01F510 */  jal        osCreateMesgQueue
    /* 83B30 80082F30 24060001 */   addiu     $a2, $zero, 0x1
    /* 83B34 80082F34 3C05800D */  lui        $a1, %hi(D_800CF120)
    /* 83B38 80082F38 24A5F120 */  addiu      $a1, $a1, %lo(D_800CF120)
    /* 83B3C 80082F3C 24040014 */  addiu      $a0, $zero, 0x14
    /* 83B40 80082F40 0C01F51C */  jal        osSetEventMesg
    /* 83B44 80082F44 00003025 */   or        $a2, $zero, $zero
    /* 83B48 80082F48 3C0E800D */  lui        $t6, %hi(D_800CF140)
    /* 83B4C 80082F4C 25CEF140 */  addiu      $t6, $t6, %lo(D_800CF140)
    /* 83B50 80082F50 3C01800D */  lui        $at, %hi(D_800CF13C)
    /* 83B54 80082F54 AC2EF13C */  sw         $t6, %lo(D_800CF13C)($at)
  .L80082F58:
    /* 83B58 80082F58 3C04800D */  lui        $a0, %hi(D_800CF120)
    /* 83B5C 80082F5C 2484F120 */  addiu      $a0, $a0, %lo(D_800CF120)
    /* 83B60 80082F60 00002825 */  or         $a1, $zero, $zero
    /* 83B64 80082F64 0C01F4C0 */  jal        osRecvMesg
    /* 83B68 80082F68 24060001 */   addiu     $a2, $zero, 0x1
    /* 83B6C 80082F6C 3C04800D */  lui        $a0, %hi(D_800CF140)
    /* 83B70 80082F70 0C02127F */  jal        __rmonExecute
    /* 83B74 80082F74 2484F140 */   addiu     $a0, $a0, %lo(D_800CF140)
    /* 83B78 80082F78 3C0F800D */  lui        $t7, %hi(D_800CF140)
    /* 83B7C 80082F7C 25EFF140 */  addiu      $t7, $t7, %lo(D_800CF140)
    /* 83B80 80082F80 3C01800D */  lui        $at, %hi(D_800CF13C)
    /* 83B84 80082F84 AC2FF13C */  sw         $t7, %lo(D_800CF13C)($at)
    /* 83B88 80082F88 AFA0002C */  sw         $zero, 0x2C($sp)
  .L80082F8C:
    /* 83B8C 80082F8C 27A40028 */  addiu      $a0, $sp, 0x28
    /* 83B90 80082F90 24050001 */  addiu      $a1, $zero, 0x1
    /* 83B94 80082F94 0C0209B0 */  jal        __osRdbSend
    /* 83B98 80082F98 2406000B */   addiu     $a2, $zero, 0xB
    /* 83B9C 80082F9C 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 83BA0 80082FA0 00408025 */  or         $s0, $v0, $zero
    /* 83BA4 80082FA4 0310C821 */  addu       $t9, $t8, $s0
    /* 83BA8 80082FA8 AFB9002C */  sw         $t9, 0x2C($sp)
    /* 83BAC 80082FAC 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 83BB0 80082FB0 1900FFF6 */  blez       $t0, .L80082F8C
    /* 83BB4 80082FB4 00000000 */   nop
    /* 83BB8 80082FB8 1000FFE7 */  b          .L80082F58
    /* 83BBC 80082FBC 00000000 */   nop
    /* 83BC0 80082FC0 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 83BC4 80082FC4 8FB00018 */  lw         $s0, 0x18($sp)
    /* 83BC8 80082FC8 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 83BCC 80082FCC 03E00008 */  jr         $ra
    /* 83BD0 80082FD0 00000000 */   nop
endlabel __rmonIOhandler
    /* 83BD4 80082FD4 00000000 */  nop
    /* 83BD8 80082FD8 00000000 */  nop
    /* 83BDC 80082FDC 00000000 */  nop
