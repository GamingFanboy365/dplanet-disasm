.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra: reads data from the host computer. */
glabel osReadHost
    /* 81EA0 800812A0 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 81EA4 800812A4 3C0E8009 */  lui        $t6, %hi(D_80097F40)
    /* 81EA8 800812A8 8DCE7F40 */  lw         $t6, %lo(D_80097F40)($t6)
    /* 81EAC 800812AC AFBF001C */  sw         $ra, 0x1C($sp)
    /* 81EB0 800812B0 AFA40030 */  sw         $a0, 0x30($sp)
    /* 81EB4 800812B4 AFA50034 */  sw         $a1, 0x34($sp)
    /* 81EB8 800812B8 AFB00018 */  sw         $s0, 0x18($sp)
    /* 81EBC 800812BC 15C0000F */  bnez       $t6, .L800812FC
    /* 81EC0 800812C0 AFA00028 */   sw        $zero, 0x28($sp)
    /* 81EC4 800812C4 3C04800D */  lui        $a0, %hi(D_800CEF10)
    /* 81EC8 800812C8 3C05800D */  lui        $a1, %hi(D_800CEF28)
    /* 81ECC 800812CC 24A5EF28 */  addiu      $a1, $a1, %lo(D_800CEF28)
    /* 81ED0 800812D0 2484EF10 */  addiu      $a0, $a0, %lo(D_800CEF10)
    /* 81ED4 800812D4 0C01F510 */  jal        osCreateMesgQueue
    /* 81ED8 800812D8 24060001 */   addiu     $a2, $zero, 0x1
    /* 81EDC 800812DC 3C05800D */  lui        $a1, %hi(D_800CEF10)
    /* 81EE0 800812E0 24A5EF10 */  addiu      $a1, $a1, %lo(D_800CEF10)
    /* 81EE4 800812E4 2404000F */  addiu      $a0, $zero, 0xF
    /* 81EE8 800812E8 0C01F51C */  jal        osSetEventMesg
    /* 81EEC 800812EC 00003025 */   or        $a2, $zero, $zero
    /* 81EF0 800812F0 240F0001 */  addiu      $t7, $zero, 0x1
    /* 81EF4 800812F4 3C018009 */  lui        $at, %hi(D_80097F40)
    /* 81EF8 800812F8 AC2F7F40 */  sw         $t7, %lo(D_80097F40)($at)
  .L800812FC:
    /* 81EFC 800812FC 8FB80030 */  lw         $t8, 0x30($sp)
    /* 81F00 80081300 8FA80028 */  lw         $t0, 0x28($sp)
    /* 81F04 80081304 3C01800D */  lui        $at, %hi(D_800CEF2C)
    /* 81F08 80081308 8FB90034 */  lw         $t9, 0x34($sp)
    /* 81F0C 8008130C AC38EF2C */  sw         $t8, %lo(D_800CEF2C)($at)
    /* 81F10 80081310 3C01800D */  lui        $at, %hi(D_800CEF30)
    /* 81F14 80081314 1500000C */  bnez       $t0, .L80081348
    /* 81F18 80081318 AC39EF30 */   sw        $t9, %lo(D_800CEF30)($at)
  .L8008131C:
    /* 81F1C 8008131C 27A4002C */  addiu      $a0, $sp, 0x2C
    /* 81F20 80081320 24050001 */  addiu      $a1, $zero, 0x1
    /* 81F24 80081324 0C0209B0 */  jal        __osRdbSend
    /* 81F28 80081328 24060005 */   addiu     $a2, $zero, 0x5
    /* 81F2C 8008132C 8FA90028 */  lw         $t1, 0x28($sp)
    /* 81F30 80081330 00408025 */  or         $s0, $v0, $zero
    /* 81F34 80081334 01305021 */  addu       $t2, $t1, $s0
    /* 81F38 80081338 AFAA0028 */  sw         $t2, 0x28($sp)
    /* 81F3C 8008133C 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 81F40 80081340 1160FFF6 */  beqz       $t3, .L8008131C
    /* 81F44 80081344 00000000 */   nop
  .L80081348:
    /* 81F48 80081348 3C04800D */  lui        $a0, %hi(D_800CEF10)
    /* 81F4C 8008134C 2484EF10 */  addiu      $a0, $a0, %lo(D_800CEF10)
    /* 81F50 80081350 00002825 */  or         $a1, $zero, $zero
    /* 81F54 80081354 0C01F4C0 */  jal        osRecvMesg
    /* 81F58 80081358 24060001 */   addiu     $a2, $zero, 0x1
    /* 81F5C 8008135C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 81F60 80081360 8FB00018 */  lw         $s0, 0x18($sp)
    /* 81F64 80081364 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 81F68 80081368 03E00008 */  jr         $ra
    /* 81F6C 8008136C 00000000 */   nop
endlabel osReadHost

/* DKR 73%. */
glabel rmonPrintf
    /* 81F70 80081370 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 81F74 80081374 3C0E800D */  lui        $t6, %hi(D_800CD320)
    /* 81F78 80081378 8DCED320 */  lw         $t6, %lo(D_800CD320)($t6)
    /* 81F7C 8008137C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 81F80 80081380 AFA40020 */  sw         $a0, 0x20($sp)
    /* 81F84 80081384 AFA50024 */  sw         $a1, 0x24($sp)
    /* 81F88 80081388 AFA60028 */  sw         $a2, 0x28($sp)
    /* 81F8C 8008138C 11C00007 */  beqz       $t6, .L800813AC
    /* 81F90 80081390 AFA7002C */   sw        $a3, 0x2C($sp)
    /* 81F94 80081394 3C048008 */  lui        $a0, %hi(isPutString)
    /* 81F98 80081398 24841488 */  addiu      $a0, $a0, %lo(isPutString)
    /* 81F9C 8008139C 00002825 */  or         $a1, $zero, $zero
    /* 81FA0 800813A0 8FA60020 */  lw         $a2, 0x20($sp)
    /* 81FA4 800813A4 0C020EAC */  jal        _Printf
    /* 81FA8 800813A8 27A70024 */   addiu     $a3, $sp, 0x24
  .L800813AC:
    /* 81FAC 800813AC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 81FB0 800813B0 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 81FB4 800813B4 03E00008 */  jr         $ra
    /* 81FB8 800813B8 00000000 */   nop
endlabel rmonPrintf

/* libultra: sends a text over the debug port. */
glabel rdbPutString
    /* 81FBC 800813BC 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 81FC0 800813C0 AFB20020 */  sw         $s2, 0x20($sp)
    /* 81FC4 800813C4 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 81FC8 800813C8 AFB00018 */  sw         $s0, 0x18($sp)
    /* 81FCC 800813CC 00C08825 */  or         $s1, $a2, $zero
    /* 81FD0 800813D0 00A09025 */  or         $s2, $a1, $zero
    /* 81FD4 800813D4 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 81FD8 800813D8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 81FDC 800813DC 10C00009 */  beqz       $a2, .L80081404
    /* 81FE0 800813E0 00008025 */   or        $s0, $zero, $zero
    /* 81FE4 800813E4 02502021 */  addu       $a0, $s2, $s0
  .L800813E8:
    /* 81FE8 800813E8 02302823 */  subu       $a1, $s1, $s0
    /* 81FEC 800813EC 0C0209B0 */  jal        __osRdbSend
    /* 81FF0 800813F0 24060001 */   addiu     $a2, $zero, 0x1
    /* 81FF4 800813F4 02028021 */  addu       $s0, $s0, $v0
    /* 81FF8 800813F8 0211082B */  sltu       $at, $s0, $s1
    /* 81FFC 800813FC 5420FFFA */  bnel       $at, $zero, .L800813E8
    /* 82000 80081400 02502021 */   addu      $a0, $s2, $s0
  .L80081404:
    /* 82004 80081404 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 82008 80081408 8FB00018 */  lw         $s0, 0x18($sp)
    /* 8200C 8008140C 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 82010 80081410 8FB20020 */  lw         $s2, 0x20($sp)
    /* 82014 80081414 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 82018 80081418 03E00008 */  jr         $ra
    /* 8201C 8008141C 24020001 */   addiu     $v0, $zero, 0x1
endlabel rdbPutString

/* libultra: waits and sends one letter to the debug hardware. */
glabel isPutChar
    /* 82020 80081420 3C028009 */  lui        $v0, %hi(D_80097F58)
    /* 82024 80081424 8C427F58 */  lw         $v0, %lo(D_80097F58)($v0)
    /* 82028 80081428 AFA40000 */  sw         $a0, 0x0($sp)
    /* 8202C 8008142C 308E00FF */  andi       $t6, $a0, 0xFF
    /* 82030 80081430 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 82034 80081434 01C02025 */  or         $a0, $t6, $zero
    /* 82038 80081438 31F80003 */  andi       $t8, $t7, 0x3
    /* 8203C 8008143C 13000005 */  beqz       $t8, .L80081454
    /* 82040 80081440 00000000 */   nop
    /* 82044 80081444 8C590000 */  lw         $t9, 0x0($v0)
  .L80081448:
    /* 82048 80081448 332E0003 */  andi       $t6, $t9, 0x3
    /* 8204C 8008144C 55C0FFFE */  bnel       $t6, $zero, .L80081448
    /* 82050 80081450 8C590000 */   lw        $t9, 0x0($v0)
  .L80081454:
    /* 82054 80081454 3C028009 */  lui        $v0, %hi(D_80097F50)
    /* 82058 80081458 8C427F50 */  lw         $v0, %lo(D_80097F50)($v0)
    /* 8205C 8008145C 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 82060 80081460 31F80004 */  andi       $t8, $t7, 0x4
    /* 82064 80081464 17000005 */  bnez       $t8, .L8008147C
    /* 82068 80081468 3C0F8009 */   lui       $t7, %hi(D_80097F54)
    /* 8206C 8008146C 8C590000 */  lw         $t9, 0x0($v0)
  .L80081470:
    /* 82070 80081470 332E0004 */  andi       $t6, $t9, 0x4
    /* 82074 80081474 51C0FFFE */  beql       $t6, $zero, .L80081470
    /* 82078 80081478 8C590000 */   lw        $t9, 0x0($v0)
  .L8008147C:
    /* 8207C 8008147C 8DEF7F54 */  lw         $t7, %lo(D_80097F54)($t7)
    /* 82080 80081480 03E00008 */  jr         $ra
    /* 82084 80081484 ADE40000 */   sw        $a0, 0x0($t7)
endlabel isPutChar

/* libultra: sends a text with tabs to the debug hardware. */
glabel isPutString
    /* 82088 80081488 27BDFF48 */  addiu      $sp, $sp, -0xB8
    /* 8208C 8008148C 27A90028 */  addiu      $t1, $sp, 0x28
    /* 82090 80081490 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 82094 80081494 AFB10018 */  sw         $s1, 0x18($sp)
    /* 82098 80081498 AFB00014 */  sw         $s0, 0x14($sp)
    /* 8209C 8008149C AFA400B8 */  sw         $a0, 0xB8($sp)
    /* 820A0 800814A0 00A05825 */  or         $t3, $a1, $zero
    /* 820A4 800814A4 00C06825 */  or         $t5, $a2, $zero
    /* 820A8 800814A8 01203825 */  or         $a3, $t1, $zero
    /* 820AC 800814AC 18C00035 */  blez       $a2, .L80081584
    /* 820B0 800814B0 00005025 */   or        $t2, $zero, $zero
    /* 820B4 800814B4 3C068009 */  lui        $a2, %hi(D_80097F5C)
    /* 820B8 800814B8 8CC67F5C */  lw         $a2, %lo(D_80097F5C)($a2)
    /* 820BC 800814BC 2411000A */  addiu      $s1, $zero, 0xA
    /* 820C0 800814C0 24100009 */  addiu      $s0, $zero, 0x9
    /* 820C4 800814C4 240C000A */  addiu      $t4, $zero, 0xA
    /* 820C8 800814C8 24080020 */  addiu      $t0, $zero, 0x20
    /* 820CC 800814CC 91620000 */  lbu        $v0, 0x0($t3)
  .L800814D0:
    /* 820D0 800814D0 256B0001 */  addiu      $t3, $t3, 0x1
    /* 820D4 800814D4 01202825 */  or         $a1, $t1, $zero
    /* 820D8 800814D8 1202000A */  beq        $s0, $v0, .L80081504
    /* 820DC 800814DC 00401825 */   or        $v1, $v0, $zero
    /* 820E0 800814E0 104C0004 */  beq        $v0, $t4, .L800814F4
    /* 820E4 800814E4 24C60001 */   addiu     $a2, $a2, 0x1
    /* 820E8 800814E8 A0E20000 */  sb         $v0, 0x0($a3)
    /* 820EC 800814EC 1000000F */  b          .L8008152C
    /* 820F0 800814F0 24E70001 */   addiu     $a3, $a3, 0x1
  .L800814F4:
    /* 820F4 800814F4 A0F10000 */  sb         $s1, 0x0($a3)
    /* 820F8 800814F8 24E70001 */  addiu      $a3, $a3, 0x1
    /* 820FC 800814FC 1000000B */  b          .L8008152C
    /* 82100 80081500 00003025 */   or        $a2, $zero, $zero
  .L80081504:
    /* 82104 80081504 24C60001 */  addiu      $a2, $a2, 0x1
  .L80081508:
    /* 82108 80081508 A0E80000 */  sb         $t0, 0x0($a3)
    /* 8210C 8008150C 24E70001 */  addiu      $a3, $a3, 0x1
    /* 82110 80081510 04C10004 */  bgez       $a2, .L80081524
    /* 82114 80081514 30CE0007 */   andi      $t6, $a2, 0x7
    /* 82118 80081518 11C00002 */  beqz       $t6, .L80081524
    /* 8211C 8008151C 00000000 */   nop
    /* 82120 80081520 25CEFFF8 */  addiu      $t6, $t6, -0x8
  .L80081524:
    /* 82124 80081524 55C0FFF8 */  bnel       $t6, $zero, .L80081508
    /* 82128 80081528 24C60001 */   addiu     $a2, $a2, 0x1
  .L8008152C:
    /* 8212C 8008152C 11830003 */  beq        $t4, $v1, .L8008153C
    /* 82130 80081530 00E97823 */   subu      $t7, $a3, $t1
    /* 82134 80081534 29E10065 */  slti       $at, $t7, 0x65
    /* 82138 80081538 1420000D */  bnez       $at, .L80081570
  .L8008153C:
    /* 8213C 8008153C 00E92023 */   subu      $a0, $a3, $t1
    /* 82140 80081540 2484FFFF */  addiu      $a0, $a0, -0x1
    /* 82144 80081544 309800FF */  andi       $t8, $a0, 0xFF
    /* 82148 80081548 0C020508 */  jal        isPutChar
    /* 8214C 8008154C 03002025 */   or        $a0, $t8, $zero
    /* 82150 80081550 50E90007 */  beql       $a3, $t1, .L80081570
    /* 82154 80081554 01203825 */   or        $a3, $t1, $zero
    /* 82158 80081558 90A40000 */  lbu        $a0, 0x0($a1)
  .L8008155C:
    /* 8215C 8008155C 0C020508 */  jal        isPutChar
    /* 82160 80081560 24A50001 */   addiu     $a1, $a1, 0x1
    /* 82164 80081564 54A7FFFD */  bnel       $a1, $a3, .L8008155C
    /* 82168 80081568 90A40000 */   lbu       $a0, 0x0($a1)
    /* 8216C 8008156C 01203825 */  or         $a3, $t1, $zero
  .L80081570:
    /* 82170 80081570 254A0001 */  addiu      $t2, $t2, 0x1
    /* 82174 80081574 554DFFD6 */  bnel       $t2, $t5, .L800814D0
    /* 82178 80081578 91620000 */   lbu       $v0, 0x0($t3)
    /* 8217C 8008157C 3C018009 */  lui        $at, %hi(D_80097F5C)
    /* 82180 80081580 AC267F5C */  sw         $a2, %lo(D_80097F5C)($at)
  .L80081584:
    /* 82184 80081584 10E9000D */  beq        $a3, $t1, .L800815BC
    /* 82188 80081588 00E92023 */   subu      $a0, $a3, $t1
    /* 8218C 8008158C 2484FFFF */  addiu      $a0, $a0, -0x1
    /* 82190 80081590 309900FF */  andi       $t9, $a0, 0xFF
    /* 82194 80081594 03202025 */  or         $a0, $t9, $zero
    /* 82198 80081598 0C020508 */  jal        isPutChar
    /* 8219C 8008159C 01202825 */   or        $a1, $t1, $zero
    /* 821A0 800815A0 50E90007 */  beql       $a3, $t1, .L800815C0
    /* 821A4 800815A4 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 821A8 800815A8 90A40000 */  lbu        $a0, 0x0($a1)
  .L800815AC:
    /* 821AC 800815AC 0C020508 */  jal        isPutChar
    /* 821B0 800815B0 24A50001 */   addiu     $a1, $a1, 0x1
    /* 821B4 800815B4 54A7FFFD */  bnel       $a1, $a3, .L800815AC
    /* 821B8 800815B8 90A40000 */   lbu       $a0, 0x0($a1)
  .L800815BC:
    /* 821BC 800815BC 8FBF001C */  lw         $ra, 0x1C($sp)
  .L800815C0:
    /* 821C0 800815C0 8FB00014 */  lw         $s0, 0x14($sp)
    /* 821C4 800815C4 8FB10018 */  lw         $s1, 0x18($sp)
    /* 821C8 800815C8 27BD00B8 */  addiu      $sp, $sp, 0xB8
    /* 821CC 800815CC 03E00008 */  jr         $ra
    /* 821D0 800815D0 24020001 */   addiu     $v0, $zero, 0x1
endlabel isPutString

/* libultra: formatted debug text; most calls in the game are for sounds. */
glabel osSyncPrintf
    /* 821D4 800815D4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 821D8 800815D8 3C0E800D */  lui        $t6, %hi(D_800CD320)
    /* 821DC 800815DC 8DCED320 */  lw         $t6, %lo(D_800CD320)($t6)
    /* 821E0 800815E0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 821E4 800815E4 AFA40020 */  sw         $a0, 0x20($sp)
    /* 821E8 800815E8 AFA50024 */  sw         $a1, 0x24($sp)
    /* 821EC 800815EC AFA60028 */  sw         $a2, 0x28($sp)
    /* 821F0 800815F0 11C00009 */  beqz       $t6, .L80081618
    /* 821F4 800815F4 AFA7002C */   sw        $a3, 0x2C($sp)
    /* 821F8 800815F8 3C048008 */  lui        $a0, %hi(isPutString)
    /* 821FC 800815FC 24841488 */  addiu      $a0, $a0, %lo(isPutString)
    /* 82200 80081600 00002825 */  or         $a1, $zero, $zero
    /* 82204 80081604 8FA60020 */  lw         $a2, 0x20($sp)
    /* 82208 80081608 0C020EAC */  jal        _Printf
    /* 8220C 8008160C 27A70024 */   addiu     $a3, $sp, 0x24
    /* 82210 80081610 10000008 */  b          .L80081634
    /* 82214 80081614 8FBF0014 */   lw        $ra, 0x14($sp)
  .L80081618:
    /* 82218 80081618 3C048008 */  lui        $a0, %hi(rdbPutString)
    /* 8221C 8008161C 248413BC */  addiu      $a0, $a0, %lo(rdbPutString)
    /* 82220 80081620 00002825 */  or         $a1, $zero, $zero
    /* 82224 80081624 8FA60020 */  lw         $a2, 0x20($sp)
    /* 82228 80081628 0C020EAC */  jal        _Printf
    /* 8222C 8008162C 27A70024 */   addiu     $a3, $sp, 0x24
    /* 82230 80081630 8FBF0014 */  lw         $ra, 0x14($sp)
  .L80081634:
    /* 82234 80081634 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 82238 80081638 03E00008 */  jr         $ra
    /* 8223C 8008163C 00000000 */   nop
endlabel osSyncPrintf

/* Handwritten function */

glabel __osSetSR
    /* 82240 80081640 40846000 */  mtc0       $a0, $12 /* handwritten instruction */
    /* 82244 80081644 00000000 */  nop
    /* 82248 80081648 03E00008 */  jr         $ra
    /* 8224C 8008164C 00000000 */   nop
endlabel __osSetSR

/* Handwritten function */

glabel __osGetSR
    /* 82250 80081650 40026000 */  mfc0       $v0, $12 /* handwritten instruction */
    /* 82254 80081654 03E00008 */  jr         $ra
    /* 82258 80081658 00000000 */   nop
endlabel __osGetSR
    /* 8225C 8008165C 00000000 */  nop
