.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra: sends data to the host computer. */
glabel osWriteHost
    /* 81CF0 800810F0 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 81CF4 800810F4 3C0F8009 */  lui        $t7, %hi(D_80097F30)
    /* 81CF8 800810F8 8DEF7F30 */  lw         $t7, %lo(D_80097F30)($t7)
    /* 81CFC 800810FC AFA40038 */  sw         $a0, 0x38($sp)
    /* 81D00 80081100 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 81D04 80081104 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 81D08 80081108 AFA5003C */  sw         $a1, 0x3C($sp)
    /* 81D0C 8008110C AFB00018 */  sw         $s0, 0x18($sp)
    /* 81D10 80081110 15E0000F */  bnez       $t7, .L80081150
    /* 81D14 80081114 AFAE0034 */   sw        $t6, 0x34($sp)
    /* 81D18 80081118 3C04800D */  lui        $a0, %hi(D_800CEEF0)
    /* 81D1C 8008111C 3C05800D */  lui        $a1, %hi(D_800CEF08)
    /* 81D20 80081120 24A5EF08 */  addiu      $a1, $a1, %lo(D_800CEF08)
    /* 81D24 80081124 2484EEF0 */  addiu      $a0, $a0, %lo(D_800CEEF0)
    /* 81D28 80081128 0C01F510 */  jal        osCreateMesgQueue
    /* 81D2C 8008112C 24060001 */   addiu     $a2, $zero, 0x1
    /* 81D30 80081130 3C05800D */  lui        $a1, %hi(D_800CEEF0)
    /* 81D34 80081134 24A5EEF0 */  addiu      $a1, $a1, %lo(D_800CEEF0)
    /* 81D38 80081138 24040011 */  addiu      $a0, $zero, 0x11
    /* 81D3C 8008113C 0C01F51C */  jal        osSetEventMesg
    /* 81D40 80081140 00003025 */   or        $a2, $zero, $zero
    /* 81D44 80081144 24180001 */  addiu      $t8, $zero, 0x1
    /* 81D48 80081148 3C018009 */  lui        $at, %hi(D_80097F30)
    /* 81D4C 8008114C AC387F30 */  sw         $t8, %lo(D_80097F30)($at)
  .L80081150:
    /* 81D50 80081150 8FB9003C */  lw         $t9, 0x3C($sp)
    /* 81D54 80081154 1320004C */  beqz       $t9, .L80081288
    /* 81D58 80081158 00000000 */   nop
  .L8008115C:
    /* 81D5C 8008115C 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 81D60 80081160 34018000 */  ori        $at, $zero, 0x8000
    /* 81D64 80081164 0101082B */  sltu       $at, $t0, $at
    /* 81D68 80081168 10200003 */  beqz       $at, .L80081178
    /* 81D6C 8008116C 00000000 */   nop
    /* 81D70 80081170 10000003 */  b          .L80081180
    /* 81D74 80081174 AFA80028 */   sw        $t0, 0x28($sp)
  .L80081178:
    /* 81D78 80081178 34098000 */  ori        $t1, $zero, 0x8000
    /* 81D7C 8008117C AFA90028 */  sw         $t1, 0x28($sp)
  .L80081180:
    /* 81D80 80081180 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 81D84 80081184 3C0100FF */  lui        $at, (0xFF0000 >> 16)
    /* 81D88 80081188 27AD002C */  addiu      $t5, $sp, 0x2C
    /* 81D8C 8008118C 01415824 */  and        $t3, $t2, $at
    /* 81D90 80081190 000B6402 */  srl        $t4, $t3, 16
    /* 81D94 80081194 A1AC0000 */  sb         $t4, 0x0($t5)
    /* 81D98 80081198 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 81D9C 8008119C 27B9002C */  addiu      $t9, $sp, 0x2C
    /* 81DA0 800811A0 27AA002C */  addiu      $t2, $sp, 0x2C
    /* 81DA4 800811A4 31CFFF00 */  andi       $t7, $t6, 0xFF00
    /* 81DA8 800811A8 000FC202 */  srl        $t8, $t7, 8
    /* 81DAC 800811AC A3380001 */  sb         $t8, 0x1($t9)
    /* 81DB0 800811B0 8FA80028 */  lw         $t0, 0x28($sp)
    /* 81DB4 800811B4 310900FF */  andi       $t1, $t0, 0xFF
    /* 81DB8 800811B8 A1490002 */  sb         $t1, 0x2($t2)
    /* 81DBC 800811BC AFA00030 */  sw         $zero, 0x30($sp)
  .L800811C0:
    /* 81DC0 800811C0 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 81DC4 800811C4 27AC002C */  addiu      $t4, $sp, 0x2C
    /* 81DC8 800811C8 240D0003 */  addiu      $t5, $zero, 0x3
    /* 81DCC 800811CC 24060006 */  addiu      $a2, $zero, 0x6
    /* 81DD0 800811D0 01AB2823 */  subu       $a1, $t5, $t3
    /* 81DD4 800811D4 0C0209B0 */  jal        __osRdbSend
    /* 81DD8 800811D8 016C2021 */   addu      $a0, $t3, $t4
    /* 81DDC 800811DC 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 81DE0 800811E0 00408025 */  or         $s0, $v0, $zero
    /* 81DE4 800811E4 01D07821 */  addu       $t7, $t6, $s0
    /* 81DE8 800811E8 AFAF0030 */  sw         $t7, 0x30($sp)
    /* 81DEC 800811EC 8FB80030 */  lw         $t8, 0x30($sp)
    /* 81DF0 800811F0 2F010003 */  sltiu      $at, $t8, 0x3
    /* 81DF4 800811F4 1420FFF2 */  bnez       $at, .L800811C0
    /* 81DF8 800811F8 00000000 */   nop
    /* 81DFC 800811FC 8FB90028 */  lw         $t9, 0x28($sp)
    /* 81E00 80081200 AFA00030 */  sw         $zero, 0x30($sp)
    /* 81E04 80081204 13200011 */  beqz       $t9, .L8008124C
    /* 81E08 80081208 00000000 */   nop
  .L8008120C:
    /* 81E0C 8008120C 8FA90030 */  lw         $t1, 0x30($sp)
    /* 81E10 80081210 8FA80034 */  lw         $t0, 0x34($sp)
    /* 81E14 80081214 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 81E18 80081218 24060007 */  addiu      $a2, $zero, 0x7
    /* 81E1C 8008121C 01092021 */  addu       $a0, $t0, $t1
    /* 81E20 80081220 0C0209B0 */  jal        __osRdbSend
    /* 81E24 80081224 01492823 */   subu      $a1, $t2, $t1
    /* 81E28 80081228 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 81E2C 8008122C 00408025 */  or         $s0, $v0, $zero
    /* 81E30 80081230 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 81E34 80081234 01906821 */  addu       $t5, $t4, $s0
    /* 81E38 80081238 AFAD0030 */  sw         $t5, 0x30($sp)
    /* 81E3C 8008123C 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 81E40 80081240 016E082B */  sltu       $at, $t3, $t6
    /* 81E44 80081244 1420FFF1 */  bnez       $at, .L8008120C
    /* 81E48 80081248 00000000 */   nop
  .L8008124C:
    /* 81E4C 8008124C 8FB80028 */  lw         $t8, 0x28($sp)
    /* 81E50 80081250 8FAF003C */  lw         $t7, 0x3C($sp)
    /* 81E54 80081254 8FA80034 */  lw         $t0, 0x34($sp)
    /* 81E58 80081258 3C04800D */  lui        $a0, %hi(D_800CEEF0)
    /* 81E5C 8008125C 01F8C823 */  subu       $t9, $t7, $t8
    /* 81E60 80081260 01185021 */  addu       $t2, $t0, $t8
    /* 81E64 80081264 AFB9003C */  sw         $t9, 0x3C($sp)
    /* 81E68 80081268 AFAA0034 */  sw         $t2, 0x34($sp)
    /* 81E6C 8008126C 2484EEF0 */  addiu      $a0, $a0, %lo(D_800CEEF0)
    /* 81E70 80081270 00002825 */  or         $a1, $zero, $zero
    /* 81E74 80081274 0C01F4C0 */  jal        osRecvMesg
    /* 81E78 80081278 24060001 */   addiu     $a2, $zero, 0x1
    /* 81E7C 8008127C 8FA9003C */  lw         $t1, 0x3C($sp)
    /* 81E80 80081280 1520FFB6 */  bnez       $t1, .L8008115C
    /* 81E84 80081284 00000000 */   nop
  .L80081288:
    /* 81E88 80081288 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 81E8C 8008128C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 81E90 80081290 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 81E94 80081294 03E00008 */  jr         $ra
    /* 81E98 80081298 00000000 */   nop
endlabel osWriteHost
    /* 81E9C 8008129C 00000000 */  nop
