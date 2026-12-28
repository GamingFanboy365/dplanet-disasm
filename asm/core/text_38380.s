.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Fills in a graphics task and sends it to the scheduler. */
glabel rcpSendGfxTask
    /* 38380 80037780 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 38384 80037784 AFA60028 */  sw         $a2, 0x28($sp)
    /* 38388 80037788 3C038009 */  lui        $v1, %hi(D_800917C0)
    /* 3838C 8003778C 246317C0 */  addiu      $v1, $v1, %lo(D_800917C0)
    /* 38390 80037790 24060002 */  addiu      $a2, $zero, 0x2
    /* 38394 80037794 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 38398 80037798 240E0001 */  addiu      $t6, $zero, 0x1
    /* 3839C 8003779C 3C018009 */  lui        $at, %hi(D_800917C8)
    /* 383A0 800377A0 AC2E17C8 */  sw         $t6, %lo(D_800917C8)($at)
    /* 383A4 800377A4 8C620000 */  lw         $v0, 0x0($v1)
    /* 383A8 800377A8 3C18800B */  lui        $t8, %hi(D_800B3C20)
    /* 383AC 800377AC 27183C20 */  addiu      $t8, $t8, %lo(D_800B3C20)
    /* 383B0 800377B0 000278C0 */  sll        $t7, $v0, 3
    /* 383B4 800377B4 01E27823 */  subu       $t7, $t7, $v0
    /* 383B8 800377B8 000F7900 */  sll        $t7, $t7, 4
    /* 383BC 800377BC 24590001 */  addiu      $t9, $v0, 0x1
    /* 383C0 800377C0 01F83821 */  addu       $a3, $t7, $t8
    /* 383C4 800377C4 14D90002 */  bne        $a2, $t9, .L800377D0
    /* 383C8 800377C8 AC790000 */   sw        $t9, 0x0($v1)
    /* 383CC 800377CC AC600000 */  sw         $zero, 0x0($v1)
  .L800377D0:
    /* 383D0 800377D0 3C02FF00 */  lui        $v0, (0xFF0000FF >> 16)
    /* 383D4 800377D4 3C038009 */  lui        $v1, %hi(D_8008B090)
    /* 383D8 800377D8 3C188009 */  lui        $t8, %hi(D_8008B160)
    /* 383DC 800377DC 2463B090 */  addiu      $v1, $v1, %lo(D_8008B090)
    /* 383E0 800377E0 344200FF */  ori        $v0, $v0, (0xFF0000FF & 0xFFFF)
    /* 383E4 800377E4 3C0B800B */  lui        $t3, %hi(D_800B3BC8)
    /* 383E8 800377E8 00A46023 */  subu       $t4, $a1, $a0
    /* 383EC 800377EC 2718B160 */  addiu      $t8, $t8, %lo(D_8008B160)
    /* 383F0 800377F0 3C088009 */  lui        $t0, %hi(D_800917CC)
    /* 383F4 800377F4 240A0023 */  addiu      $t2, $zero, 0x23
    /* 383F8 800377F8 256B3BC8 */  addiu      $t3, $t3, %lo(D_800B3BC8)
    /* 383FC 800377FC 000C68C3 */  sra        $t5, $t4, 3
    /* 38400 80037800 240E0001 */  addiu      $t6, $zero, 0x1
    /* 38404 80037804 240F0006 */  addiu      $t7, $zero, 0x6
    /* 38408 80037808 0303C823 */  subu       $t9, $t8, $v1
    /* 3840C 8003780C 250817CC */  addiu      $t0, $t0, %lo(D_800917CC)
    /* 38410 80037810 ACEA0008 */  sw         $t2, 0x8($a3)
    /* 38414 80037814 ACEB0050 */  sw         $t3, 0x50($a3)
    /* 38418 80037818 ACE20058 */  sw         $v0, 0x58($a3)
    /* 3841C 8003781C ACE2005C */  sw         $v0, 0x5C($a3)
    /* 38420 80037820 ACE6006C */  sw         $a2, 0x6C($a3)
    /* 38424 80037824 ACE40040 */  sw         $a0, 0x40($a3)
    /* 38428 80037828 ACED0044 */  sw         $t5, 0x44($a3)
    /* 3842C 8003782C ACEE0010 */  sw         $t6, 0x10($a3)
    /* 38430 80037830 ACEF0014 */  sw         $t7, 0x14($a3)
    /* 38434 80037834 ACE30018 */  sw         $v1, 0x18($a3)
    /* 38438 80037838 ACF9001C */  sw         $t9, 0x1C($a3)
    /* 3843C 8003783C 91090000 */  lbu        $t1, 0x0($t0)
    /* 38440 80037840 3C0D800B */  lui        $t5, %hi(D_800B3790)
    /* 38444 80037844 240C0800 */  addiu      $t4, $zero, 0x800
    /* 38448 80037848 11200007 */  beqz       $t1, .L80037868
    /* 3844C 8003784C 25AD3790 */   addiu     $t5, $t5, %lo(D_800B3790)
    /* 38450 80037850 3C0A8009 */  lui        $t2, %hi(D_8008B160)
    /* 38454 80037854 3C0B800A */  lui        $t3, %hi(D_800A3950)
    /* 38458 80037858 254AB160 */  addiu      $t2, $t2, %lo(D_8008B160)
    /* 3845C 8003785C 256B3950 */  addiu      $t3, $t3, %lo(D_800A3950)
    /* 38460 80037860 ACEA0020 */  sw         $t2, 0x20($a3)
    /* 38464 80037864 ACEB0028 */  sw         $t3, 0x28($a3)
  .L80037868:
    /* 38468 80037868 240E0400 */  addiu      $t6, $zero, 0x400
    /* 3846C 8003786C ACEC002C */  sw         $t4, 0x2C($a3)
    /* 38470 80037870 ACED0030 */  sw         $t5, 0x30($a3)
    /* 38474 80037874 ACEE0034 */  sw         $t6, 0x34($a3)
    /* 38478 80037878 910F0000 */  lbu        $t7, 0x0($t0)
    /* 3847C 8003787C 3C18800B */  lui        $t8, %hi(D_800B3D20)
    /* 38480 80037880 240200FF */  addiu      $v0, $zero, 0xFF
    /* 38484 80037884 11E00003 */  beqz       $t7, .L80037894
    /* 38488 80037888 27183D20 */   addiu     $t8, $t8, %lo(D_800B3D20)
    /* 3848C 8003788C ACE00038 */  sw         $zero, 0x38($a3)
    /* 38490 80037890 ACE0003C */  sw         $zero, 0x3C($a3)
  .L80037894:
    /* 38494 80037894 24190C00 */  addiu      $t9, $zero, 0xC00
    /* 38498 80037898 ACF80048 */  sw         $t8, 0x48($a3)
    /* 3849C 8003789C ACF9004C */  sw         $t9, 0x4C($a3)
    /* 384A0 800378A0 ACE00000 */  sw         $zero, 0x0($a3)
    /* 384A4 800378A4 3C09800C */  lui        $t1, %hi(D_800BCCA8)
    /* 384A8 800378A8 8D29CCA8 */  lw         $t1, %lo(D_800BCCA8)($t1)
    /* 384AC 800378AC ACE20060 */  sw         $v0, 0x60($a3)
    /* 384B0 800378B0 ACE20064 */  sw         $v0, 0x64($a3)
    /* 384B4 800378B4 ACE9000C */  sw         $t1, 0xC($a3)
    /* 384B8 800378B8 0C01F7EC */  jal        osWritebackDCacheAll
    /* 384BC 800378BC AFA7001C */   sw        $a3, 0x1C($sp)
    /* 384C0 800378C0 3C04800B */  lui        $a0, %hi(D_800B3D00)
    /* 384C4 800378C4 8FA5001C */  lw         $a1, 0x1C($sp)
    /* 384C8 800378C8 8C843D00 */  lw         $a0, %lo(D_800B3D00)($a0)
    /* 384CC 800378CC 0C01F46C */  jal        osSendMesg
    /* 384D0 800378D0 24060001 */   addiu     $a2, $zero, 0x1
    /* 384D4 800378D4 00001025 */  or         $v0, $zero, $zero
    /* 384D8 800378D8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 384DC 800378DC 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 384E0 800378E0 03E00008 */  jr         $ra
    /* 384E4 800378E4 00000000 */   nop
endlabel rcpSendGfxTask

/* nothing but a return */
glabel rcpEmpty78E8
    /* 384E8 800378E8 AFA40000 */  sw         $a0, 0x0($sp)
    /* 384EC 800378EC AFA50004 */  sw         $a1, 0x4($sp)
    /* 384F0 800378F0 AFA60008 */  sw         $a2, 0x8($sp)
    /* 384F4 800378F4 03E00008 */  jr         $ra
    /* 384F8 800378F8 00000000 */   nop
endlabel rcpEmpty78E8

/* nothing but a return */
glabel rcpEmpty78FC
    /* 384FC 800378FC AFA40000 */  sw         $a0, 0x0($sp)
    /* 38500 80037900 AFA50004 */  sw         $a1, 0x4($sp)
    /* 38504 80037904 AFA60008 */  sw         $a2, 0x8($sp)
    /* 38508 80037908 03E00008 */  jr         $ra
    /* 3850C 8003790C 00000000 */   nop
endlabel rcpEmpty78FC

/* nothing but a return */
glabel rcpEmpty7910
    /* 38510 80037910 AFA40000 */  sw         $a0, 0x0($sp)
    /* 38514 80037914 AFA50004 */  sw         $a1, 0x4($sp)
    /* 38518 80037918 AFA60008 */  sw         $a2, 0x8($sp)
    /* 3851C 8003791C 03E00008 */  jr         $ra
    /* 38520 80037920 00000000 */   nop
endlabel rcpEmpty7910

/* DKR 68% (gfxtask_wait). */
glabel rcpWaitGfxTask
    /* 38524 80037924 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 38528 80037928 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3852C 8003792C 3C0E8009 */  lui        $t6, %hi(D_800917C8)
    /* 38530 80037930 8DCE17C8 */  lw         $t6, %lo(D_800917C8)($t6)
    /* 38534 80037934 3C04800B */  lui        $a0, %hi(D_800B3BC8)
    /* 38538 80037938 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 3853C 8003793C 15C00003 */  bnez       $t6, .L8003794C
    /* 38540 80037940 24843BC8 */   addiu     $a0, $a0, %lo(D_800B3BC8)
    /* 38544 80037944 10000008 */  b          .L80037968
    /* 38548 80037948 00001025 */   or        $v0, $zero, $zero
  .L8003794C:
    /* 3854C 8003794C 27A5001C */  addiu      $a1, $sp, 0x1C
    /* 38550 80037950 0C01F4C0 */  jal        osRecvMesg
    /* 38554 80037954 24060001 */   addiu     $a2, $zero, 0x1
    /* 38558 80037958 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 3855C 8003795C 3C018009 */  lui        $at, %hi(D_800917C8)
    /* 38560 80037960 AC2017C8 */  sw         $zero, %lo(D_800917C8)($at)
    /* 38564 80037964 8DE20004 */  lw         $v0, 0x4($t7)
  .L80037968:
    /* 38568 80037968 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3856C 8003796C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 38570 80037970 03E00008 */  jr         $ra
    /* 38574 80037974 00000000 */   nop
endlabel rcpWaitGfxTask

/* nothing but a return */
glabel rcpEmpty7978
    /* 38578 80037978 AFA40000 */  sw         $a0, 0x0($sp)
    /* 3857C 8003797C AFA50004 */  sw         $a1, 0x4($sp)
    /* 38580 80037980 AFA60008 */  sw         $a2, 0x8($sp)
    /* 38584 80037984 03E00008 */  jr         $ra
    /* 38588 80037988 00000000 */   nop
endlabel rcpEmpty7978

/* colour rcpClearBuffers fills the screen with */
glabel rcpSetClearColour
    /* 3858C 8003798C AFA40000 */  sw         $a0, 0x0($sp)
    /* 38590 80037990 308E00FF */  andi       $t6, $a0, 0xFF
    /* 38594 80037994 AFA50004 */  sw         $a1, 0x4($sp)
    /* 38598 80037998 30AF00FF */  andi       $t7, $a1, 0xFF
    /* 3859C 8003799C AFA60008 */  sw         $a2, 0x8($sp)
    /* 385A0 800379A0 30D800FF */  andi       $t8, $a2, 0xFF
    /* 385A4 800379A4 03003025 */  or         $a2, $t8, $zero
    /* 385A8 800379A8 01E02825 */  or         $a1, $t7, $zero
    /* 385AC 800379AC 01C02025 */  or         $a0, $t6, $zero
    /* 385B0 800379B0 3C018009 */  lui        $at, %hi(D_800917A0)
    /* 385B4 800379B4 A02417A0 */  sb         $a0, %lo(D_800917A0)($at)
    /* 385B8 800379B8 3C018009 */  lui        $at, %hi(D_800917A4)
    /* 385BC 800379BC A02517A4 */  sb         $a1, %lo(D_800917A4)($at)
    /* 385C0 800379C0 3C018009 */  lui        $at, %hi(D_800917A8)
    /* 385C4 800379C4 A02617A8 */  sb         $a2, %lo(D_800917A8)($at)
    /* 385C8 800379C8 03E00008 */  jr         $ra
    /* 385CC 800379CC 00000000 */   nop
endlabel rcpSetClearColour

/* DKR 81% (bgdraw_fillcolour). */
glabel rcpSetFillColour
    /* 385D0 800379D0 3C038009 */  lui        $v1, %hi(D_800917AC)
    /* 385D4 800379D4 246317AC */  addiu      $v1, $v1, %lo(D_800917AC)
    /* 385D8 800379D8 00047200 */  sll        $t6, $a0, 8
    /* 385DC 800379DC 0005C0C0 */  sll        $t8, $a1, 3
    /* 385E0 800379E0 331907C0 */  andi       $t9, $t8, 0x7C0
    /* 385E4 800379E4 31CFF800 */  andi       $t7, $t6, 0xF800
    /* 385E8 800379E8 00064883 */  sra        $t1, $a2, 2
    /* 385EC 800379EC 312A003E */  andi       $t2, $t1, 0x3E
    /* 385F0 800379F0 01F94025 */  or         $t0, $t7, $t9
    /* 385F4 800379F4 010A5825 */  or         $t3, $t0, $t2
    /* 385F8 800379F8 356C0001 */  ori        $t4, $t3, 0x1
    /* 385FC 800379FC 000C6C00 */  sll        $t5, $t4, 16
    /* 38600 80037A00 AC6C0000 */  sw         $t4, 0x0($v1)
    /* 38604 80037A04 018D7025 */  or         $t6, $t4, $t5
    /* 38608 80037A08 AC6E0000 */  sw         $t6, 0x0($v1)
    /* 3860C 80037A0C 03E00008 */  jr         $ra
    /* 38610 80037A10 00000000 */   nop
endlabel rcpSetFillColour

/* Display list part that clears depth buffer and picture. */
glabel rcpClearBuffers
    /* 38614 80037A14 27BDFF88 */  addiu      $sp, $sp, -0x78
    /* 38618 80037A18 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3861C 80037A1C 00808025 */  or         $s0, $a0, $zero
    /* 38620 80037A20 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 38624 80037A24 AFA5007C */  sw         $a1, 0x7C($sp)
    /* 38628 80037A28 AFA60080 */  sw         $a2, 0x80($sp)
    /* 3862C 80037A2C 27A40068 */  addiu      $a0, $sp, 0x68
    /* 38630 80037A30 27A50064 */  addiu      $a1, $sp, 0x64
    /* 38634 80037A34 27A60060 */  addiu      $a2, $sp, 0x60
    /* 38638 80037A38 0C00084C */  jal        camGetViewArea
    /* 3863C 80037A3C 27A7005C */   addiu     $a3, $sp, 0x5C
    /* 38640 80037A40 0C001293 */  jal        camGetBarHeight
    /* 38644 80037A44 00000000 */   nop
    /* 38648 80037A48 0C0175B2 */  jal        viGetSize
    /* 3864C 80037A4C AFA20058 */   sw        $v0, 0x58($sp)
    /* 38650 80037A50 3C014080 */  lui        $at, (0x40800000 >> 16)
    /* 38654 80037A54 3045FFFF */  andi       $a1, $v0, 0xFFFF
    /* 38658 80037A58 00023403 */  sra        $a2, $v0, 16
    /* 3865C 80037A5C 44810000 */  mtc1       $at, $f0
    /* 38660 80037A60 AFA50070 */  sw         $a1, 0x70($sp)
    /* 38664 80037A64 AFA6006C */  sw         $a2, 0x6C($sp)
    /* 38668 80037A68 8E030000 */  lw         $v1, 0x0($s0)
    /* 3866C 80037A6C 24B8FFFF */  addiu      $t8, $a1, -0x1
    /* 38670 80037A70 44982000 */  mtc1       $t8, $f4
    /* 38674 80037A74 246E0008 */  addiu      $t6, $v1, 0x8
    /* 38678 80037A78 AE0E0000 */  sw         $t6, 0x0($s0)
    /* 3867C 80037A7C 24CEFFFF */  addiu      $t6, $a2, -0x1
    /* 38680 80037A80 468021A0 */  cvt.s.w    $f6, $f4
    /* 38684 80037A84 448E8000 */  mtc1       $t6, $f16
    /* 38688 80037A88 3C0FED00 */  lui        $t7, (0xED000000 >> 16)
    /* 3868C 80037A8C 3C0EFFFD */  lui        $t6, (0xFFFDF6FB >> 16)
    /* 38690 80037A90 35CEF6FB */  ori        $t6, $t6, (0xFFFDF6FB & 0xFFFF)
    /* 38694 80037A94 468084A0 */  cvt.s.w    $f18, $f16
    /* 38698 80037A98 46003202 */  mul.s      $f8, $f6, $f0
    /* 3869C 80037A9C AC6F0000 */  sw         $t7, 0x0($v1)
    /* 386A0 80037AA0 46009102 */  mul.s      $f4, $f18, $f0
    /* 386A4 80037AA4 4600428D */  trunc.w.s  $f10, $f8
    /* 386A8 80037AA8 4600218D */  trunc.w.s  $f6, $f4
    /* 386AC 80037AAC 440B5000 */  mfc1       $t3, $f10
    /* 386B0 80037AB0 44183000 */  mfc1       $t8, $f6
    /* 386B4 80037AB4 316C0FFF */  andi       $t4, $t3, 0xFFF
    /* 386B8 80037AB8 000C6B00 */  sll        $t5, $t4, 12
    /* 386BC 80037ABC 33190FFF */  andi       $t9, $t8, 0xFFF
    /* 386C0 80037AC0 01B95825 */  or         $t3, $t5, $t9
    /* 386C4 80037AC4 AC6B0004 */  sw         $t3, 0x4($v1)
    /* 386C8 80037AC8 8E080000 */  lw         $t0, 0x0($s0)
    /* 386CC 80037ACC 3C0CFCFF */  lui        $t4, (0xFCFFFFFF >> 16)
    /* 386D0 80037AD0 358CFFFF */  ori        $t4, $t4, (0xFCFFFFFF & 0xFFFF)
    /* 386D4 80037AD4 AD0C0000 */  sw         $t4, 0x0($t0)
    /* 386D8 80037AD8 AD0E0004 */  sw         $t6, 0x4($t0)
    /* 386DC 80037ADC 0C010410 */  jal        dlSetCombine
    /* 386E0 80037AE0 02002025 */   or        $a0, $s0, $zero
    /* 386E4 80037AE4 8E020000 */  lw         $v0, 0x0($s0)
    /* 386E8 80037AE8 3C0FEF38 */  lui        $t7, (0xEF382C00 >> 16)
    /* 386EC 80037AEC 3C180F0A */  lui        $t8, (0xF0A4000 >> 16)
    /* 386F0 80037AF0 37184000 */  ori        $t8, $t8, (0xF0A4000 & 0xFFFF)
    /* 386F4 80037AF4 35EF2C00 */  ori        $t7, $t7, (0xEF382C00 & 0xFFFF)
    /* 386F8 80037AF8 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 386FC 80037AFC AC580004 */  sw         $t8, 0x4($v0)
    /* 38700 80037B00 0C010446 */  jal        dlSetOtherMode
    /* 38704 80037B04 02002025 */   or        $a0, $s0, $zero
    /* 38708 80037B08 3C098009 */  lui        $t1, %hi(D_80092A90)
    /* 3870C 80037B0C 25292A90 */  addiu      $t1, $t1, %lo(D_80092A90)
    /* 38710 80037B10 8D220000 */  lw         $v0, 0x0($t1)
    /* 38714 80037B14 3C05FFFC */  lui        $a1, (0xFFFCFFFC >> 16)
    /* 38718 80037B18 34A5FFFC */  ori        $a1, $a1, (0xFFFCFFFC & 0xFFFF)
    /* 3871C 80037B1C 904D0028 */  lbu        $t5, 0x28($v0)
    /* 38720 80037B20 02002025 */  or         $a0, $s0, $zero
    /* 38724 80037B24 51A00009 */  beql       $t5, $zero, .L80037B4C
    /* 38728 80037B28 8E030000 */   lw        $v1, 0x0($s0)
    /* 3872C 80037B2C A0400028 */  sb         $zero, 0x28($v0)
    /* 38730 80037B30 8E030000 */  lw         $v1, 0x0($s0)
    /* 38734 80037B34 3C0BE700 */  lui        $t3, (0xE7000000 >> 16)
    /* 38738 80037B38 24790008 */  addiu      $t9, $v1, 0x8
    /* 3873C 80037B3C AE190000 */  sw         $t9, 0x0($s0)
    /* 38740 80037B40 AC600004 */  sw         $zero, 0x4($v1)
    /* 38744 80037B44 AC6B0000 */  sw         $t3, 0x0($v1)
    /* 38748 80037B48 8E030000 */  lw         $v1, 0x0($s0)
  .L80037B4C:
    /* 3874C 80037B4C 3C01FF10 */  lui        $at, (0xFF100000 >> 16)
    /* 38750 80037B50 3C0F0200 */  lui        $t7, (0x2000000 >> 16)
    /* 38754 80037B54 246C0008 */  addiu      $t4, $v1, 0x8
    /* 38758 80037B58 AE0C0000 */  sw         $t4, 0x0($s0)
    /* 3875C 80037B5C 8FA70070 */  lw         $a3, 0x70($sp)
    /* 38760 80037B60 AC6F0004 */  sw         $t7, 0x4($v1)
    /* 38764 80037B64 24E7FFFF */  addiu      $a3, $a3, -0x1
    /* 38768 80037B68 30E80FFF */  andi       $t0, $a3, 0xFFF
    /* 3876C 80037B6C 01017025 */  or         $t6, $t0, $at
    /* 38770 80037B70 AC6E0000 */  sw         $t6, 0x0($v1)
    /* 38774 80037B74 01C04025 */  or         $t0, $t6, $zero
    /* 38778 80037B78 8FB80080 */  lw         $t8, 0x80($sp)
    /* 3877C 80037B7C 330D0002 */  andi       $t5, $t8, 0x2
    /* 38780 80037B80 51A00021 */  beql       $t5, $zero, .L80037C08
    /* 38784 80037B84 8D220000 */   lw        $v0, 0x0($t1)
    /* 38788 80037B88 AFA70024 */  sw         $a3, 0x24($sp)
    /* 3878C 80037B8C 0C0105CA */  jal        dlSetFillColour
    /* 38790 80037B90 AFA80020 */   sw        $t0, 0x20($sp)
    /* 38794 80037B94 3C098009 */  lui        $t1, %hi(D_80092A90)
    /* 38798 80037B98 25292A90 */  addiu      $t1, $t1, %lo(D_80092A90)
    /* 3879C 80037B9C 8FA70024 */  lw         $a3, 0x24($sp)
    /* 387A0 80037BA0 8FA80020 */  lw         $t0, 0x20($sp)
    /* 387A4 80037BA4 240A0001 */  addiu      $t2, $zero, 0x1
    /* 387A8 80037BA8 8E030000 */  lw         $v1, 0x0($s0)
    /* 387AC 80037BAC 3C01F600 */  lui        $at, (0xF6000000 >> 16)
    /* 387B0 80037BB0 24790008 */  addiu      $t9, $v1, 0x8
    /* 387B4 80037BB4 AE190000 */  sw         $t9, 0x0($s0)
    /* 387B8 80037BB8 8FAB0060 */  lw         $t3, 0x60($sp)
    /* 387BC 80037BBC 8FB8005C */  lw         $t8, 0x5C($sp)
    /* 387C0 80037BC0 316C03FF */  andi       $t4, $t3, 0x3FF
    /* 387C4 80037BC4 000C7380 */  sll        $t6, $t4, 14
    /* 387C8 80037BC8 330D03FF */  andi       $t5, $t8, 0x3FF
    /* 387CC 80037BCC 000DC880 */  sll        $t9, $t5, 2
    /* 387D0 80037BD0 01C17825 */  or         $t7, $t6, $at
    /* 387D4 80037BD4 01F95825 */  or         $t3, $t7, $t9
    /* 387D8 80037BD8 AC6B0000 */  sw         $t3, 0x0($v1)
    /* 387DC 80037BDC 8FAD0064 */  lw         $t5, 0x64($sp)
    /* 387E0 80037BE0 8FAC0068 */  lw         $t4, 0x68($sp)
    /* 387E4 80037BE4 31AF03FF */  andi       $t7, $t5, 0x3FF
    /* 387E8 80037BE8 318E03FF */  andi       $t6, $t4, 0x3FF
    /* 387EC 80037BEC 000EC380 */  sll        $t8, $t6, 14
    /* 387F0 80037BF0 000FC880 */  sll        $t9, $t7, 2
    /* 387F4 80037BF4 03195825 */  or         $t3, $t8, $t9
    /* 387F8 80037BF8 AC6B0004 */  sw         $t3, 0x4($v1)
    /* 387FC 80037BFC 8D2C0000 */  lw         $t4, 0x0($t1)
    /* 38800 80037C00 A18A0028 */  sb         $t2, 0x28($t4)
    /* 38804 80037C04 8D220000 */  lw         $v0, 0x0($t1)
  .L80037C08:
    /* 38808 80037C08 02002025 */  or         $a0, $s0, $zero
    /* 3880C 80037C0C 904E0028 */  lbu        $t6, 0x28($v0)
    /* 38810 80037C10 51C00009 */  beql       $t6, $zero, .L80037C38
    /* 38814 80037C14 8E030000 */   lw        $v1, 0x0($s0)
    /* 38818 80037C18 A0400028 */  sb         $zero, 0x28($v0)
    /* 3881C 80037C1C 8E030000 */  lw         $v1, 0x0($s0)
    /* 38820 80037C20 3C0FE700 */  lui        $t7, (0xE7000000 >> 16)
    /* 38824 80037C24 246D0008 */  addiu      $t5, $v1, 0x8
    /* 38828 80037C28 AE0D0000 */  sw         $t5, 0x0($s0)
    /* 3882C 80037C2C AC600004 */  sw         $zero, 0x4($v1)
    /* 38830 80037C30 AC6F0000 */  sw         $t7, 0x0($v1)
    /* 38834 80037C34 8E030000 */  lw         $v1, 0x0($s0)
  .L80037C38:
    /* 38838 80037C38 3C190100 */  lui        $t9, (0x1000000 >> 16)
    /* 3883C 80037C3C 3C0E8009 */  lui        $t6, %hi(D_800917A0)
    /* 38840 80037C40 24780008 */  addiu      $t8, $v1, 0x8
    /* 38844 80037C44 AE180000 */  sw         $t8, 0x0($s0)
    /* 38848 80037C48 AC790004 */  sw         $t9, 0x4($v1)
    /* 3884C 80037C4C AC680000 */  sw         $t0, 0x0($v1)
    /* 38850 80037C50 8FA60080 */  lw         $a2, 0x80($sp)
    /* 38854 80037C54 30CB0001 */  andi       $t3, $a2, 0x1
    /* 38858 80037C58 15600004 */  bnez       $t3, .L80037C6C
    /* 3885C 80037C5C 01603025 */   or        $a2, $t3, $zero
    /* 38860 80037C60 8FAC0058 */  lw         $t4, 0x58($sp)
    /* 38864 80037C64 1180004D */  beqz       $t4, .L80037D9C
    /* 38868 80037C68 00000000 */   nop
  .L80037C6C:
    /* 3886C 80037C6C 91CE17A0 */  lbu        $t6, %lo(D_800917A0)($t6)
    /* 38870 80037C70 3C188009 */  lui        $t8, %hi(D_800917A4)
    /* 38874 80037C74 931817A4 */  lbu        $t8, %lo(D_800917A4)($t8)
    /* 38878 80037C78 000E6A00 */  sll        $t5, $t6, 8
    /* 3887C 80037C7C 3C0E8009 */  lui        $t6, %hi(D_800917A8)
    /* 38880 80037C80 91CE17A8 */  lbu        $t6, %lo(D_800917A8)($t6)
    /* 38884 80037C84 31AFF800 */  andi       $t7, $t5, 0xF800
    /* 38888 80037C88 0018C8C0 */  sll        $t9, $t8, 3
    /* 3888C 80037C8C 332B07C0 */  andi       $t3, $t9, 0x7C0
    /* 38890 80037C90 000E6883 */  sra        $t5, $t6, 2
    /* 38894 80037C94 31B8003E */  andi       $t8, $t5, 0x3E
    /* 38898 80037C98 01EB6025 */  or         $t4, $t7, $t3
    /* 3889C 80037C9C 01981025 */  or         $v0, $t4, $t8
    /* 388A0 80037CA0 34590001 */  ori        $t9, $v0, 0x1
    /* 388A4 80037CA4 00197C00 */  sll        $t7, $t9, 16
    /* 388A8 80037CA8 01F92825 */  or         $a1, $t7, $t9
    /* 388AC 80037CAC 03201025 */  or         $v0, $t9, $zero
    /* 388B0 80037CB0 AFA60028 */  sw         $a2, 0x28($sp)
    /* 388B4 80037CB4 0C0105CA */  jal        dlSetFillColour
    /* 388B8 80037CB8 AFA70024 */   sw        $a3, 0x24($sp)
    /* 388BC 80037CBC 8FA60028 */  lw         $a2, 0x28($sp)
    /* 388C0 80037CC0 3C098009 */  lui        $t1, %hi(D_80092A90)
    /* 388C4 80037CC4 25292A90 */  addiu      $t1, $t1, %lo(D_80092A90)
    /* 388C8 80037CC8 8FA70024 */  lw         $a3, 0x24($sp)
    /* 388CC 80037CCC 3C08F600 */  lui        $t0, (0xF6000000 >> 16)
    /* 388D0 80037CD0 10C00011 */  beqz       $a2, .L80037D18
    /* 388D4 80037CD4 240A0001 */   addiu     $t2, $zero, 0x1
    /* 388D8 80037CD8 8E030000 */  lw         $v1, 0x0($s0)
    /* 388DC 80037CDC 30EE03FF */  andi       $t6, $a3, 0x3FF
    /* 388E0 80037CE0 000E6B80 */  sll        $t5, $t6, 14
    /* 388E4 80037CE4 246B0008 */  addiu      $t3, $v1, 0x8
    /* 388E8 80037CE8 AE0B0000 */  sw         $t3, 0x0($s0)
    /* 388EC 80037CEC 8FB8006C */  lw         $t8, 0x6C($sp)
    /* 388F0 80037CF0 01A86025 */  or         $t4, $t5, $t0
    /* 388F4 80037CF4 AC600004 */  sw         $zero, 0x4($v1)
    /* 388F8 80037CF8 2719FFFF */  addiu      $t9, $t8, -0x1
    /* 388FC 80037CFC 332F03FF */  andi       $t7, $t9, 0x3FF
    /* 38900 80037D00 000F5880 */  sll        $t3, $t7, 2
    /* 38904 80037D04 018B7025 */  or         $t6, $t4, $t3
    /* 38908 80037D08 AC6E0000 */  sw         $t6, 0x0($v1)
    /* 3890C 80037D0C 8D2D0000 */  lw         $t5, 0x0($t1)
    /* 38910 80037D10 10000022 */  b          .L80037D9C
    /* 38914 80037D14 A1AA0028 */   sb        $t2, 0x28($t5)
  .L80037D18:
    /* 38918 80037D18 8FB80058 */  lw         $t8, 0x58($sp)
    /* 3891C 80037D1C 1300001F */  beqz       $t8, .L80037D9C
    /* 38920 80037D20 00000000 */   nop
    /* 38924 80037D24 8E030000 */  lw         $v1, 0x0($s0)
    /* 38928 80037D28 30EF03FF */  andi       $t7, $a3, 0x3FF
    /* 3892C 80037D2C 000F6380 */  sll        $t4, $t7, 14
    /* 38930 80037D30 24790008 */  addiu      $t9, $v1, 0x8
    /* 38934 80037D34 AE190000 */  sw         $t9, 0x0($s0)
    /* 38938 80037D38 8FAB0064 */  lw         $t3, 0x64($sp)
    /* 3893C 80037D3C 01881025 */  or         $v0, $t4, $t0
    /* 38940 80037D40 AC600004 */  sw         $zero, 0x4($v1)
    /* 38944 80037D44 256EFFFF */  addiu      $t6, $t3, -0x1
    /* 38948 80037D48 31CD03FF */  andi       $t5, $t6, 0x3FF
    /* 3894C 80037D4C 000DC080 */  sll        $t8, $t5, 2
    /* 38950 80037D50 0058C825 */  or         $t9, $v0, $t8
    /* 38954 80037D54 AC790000 */  sw         $t9, 0x0($v1)
    /* 38958 80037D58 8D2F0000 */  lw         $t7, 0x0($t1)
    /* 3895C 80037D5C A1EA0028 */  sb         $t2, 0x28($t7)
    /* 38960 80037D60 8E030000 */  lw         $v1, 0x0($s0)
    /* 38964 80037D64 246C0008 */  addiu      $t4, $v1, 0x8
    /* 38968 80037D68 AE0C0000 */  sw         $t4, 0x0($s0)
    /* 3896C 80037D6C 8FAB006C */  lw         $t3, 0x6C($sp)
    /* 38970 80037D70 256EFFFF */  addiu      $t6, $t3, -0x1
    /* 38974 80037D74 31CD03FF */  andi       $t5, $t6, 0x3FF
    /* 38978 80037D78 000DC080 */  sll        $t8, $t5, 2
    /* 3897C 80037D7C 0058C825 */  or         $t9, $v0, $t8
    /* 38980 80037D80 AC790000 */  sw         $t9, 0x0($v1)
    /* 38984 80037D84 8FAF005C */  lw         $t7, 0x5C($sp)
    /* 38988 80037D88 31EC03FF */  andi       $t4, $t7, 0x3FF
    /* 3898C 80037D8C 000C5880 */  sll        $t3, $t4, 2
    /* 38990 80037D90 AC6B0004 */  sw         $t3, 0x4($v1)
    /* 38994 80037D94 8D2E0000 */  lw         $t6, 0x0($t1)
    /* 38998 80037D98 A1CA0028 */  sb         $t2, 0x28($t6)
  .L80037D9C:
    /* 3899C 80037D9C 0C000924 */  jal        camSetScissor
    /* 389A0 80037DA0 02002025 */   or        $a0, $s0, $zero
    /* 389A4 80037DA4 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 389A8 80037DA8 8FB00018 */  lw         $s0, 0x18($sp)
    /* 389AC 80037DAC 27BD0078 */  addiu      $sp, $sp, 0x78
    /* 389B0 80037DB0 03E00008 */  jr         $ra
    /* 389B4 80037DB4 00000000 */   nop
endlabel rcpClearBuffers

/* Display list part that sets picture and depth buffer. */
glabel rcpSetBuffers
    /* 389B8 80037DB8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 389BC 80037DBC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 389C0 80037DC0 0C0175B2 */  jal        viGetSize
    /* 389C4 80037DC4 AFA40018 */   sw        $a0, 0x18($sp)
    /* 389C8 80037DC8 3C078009 */  lui        $a3, %hi(D_80092A90)
    /* 389CC 80037DCC 24E72A90 */  addiu      $a3, $a3, %lo(D_80092A90)
    /* 389D0 80037DD0 8CE50000 */  lw         $a1, 0x0($a3)
    /* 389D4 80037DD4 2449FFFF */  addiu      $t1, $v0, -0x1
    /* 389D8 80037DD8 312A0FFF */  andi       $t2, $t1, 0xFFF
    /* 389DC 80037DDC 90AE0028 */  lbu        $t6, 0x28($a1)
    /* 389E0 80037DE0 8FA40018 */  lw         $a0, 0x18($sp)
    /* 389E4 80037DE4 3C01FF10 */  lui        $at, (0xFF100000 >> 16)
    /* 389E8 80037DE8 11C00008 */  beqz       $t6, .L80037E0C
    /* 389EC 80037DEC 3C09FCFF */   lui       $t1, (0xFCFFFFFF >> 16)
    /* 389F0 80037DF0 A0A00028 */  sb         $zero, 0x28($a1)
    /* 389F4 80037DF4 8C830000 */  lw         $v1, 0x0($a0)
    /* 389F8 80037DF8 3C18E700 */  lui        $t8, (0xE7000000 >> 16)
    /* 389FC 80037DFC 246F0008 */  addiu      $t7, $v1, 0x8
    /* 38A00 80037E00 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 38A04 80037E04 AC600004 */  sw         $zero, 0x4($v1)
    /* 38A08 80037E08 AC780000 */  sw         $t8, 0x0($v1)
  .L80037E0C:
    /* 38A0C 80037E0C 8C830000 */  lw         $v1, 0x0($a0)
    /* 38A10 80037E10 01415825 */  or         $t3, $t2, $at
    /* 38A14 80037E14 3C0C0100 */  lui        $t4, (0x1000000 >> 16)
    /* 38A18 80037E18 24790008 */  addiu      $t9, $v1, 0x8
    /* 38A1C 80037E1C AC990000 */  sw         $t9, 0x0($a0)
    /* 38A20 80037E20 AC6C0004 */  sw         $t4, 0x4($v1)
    /* 38A24 80037E24 AC6B0000 */  sw         $t3, 0x0($v1)
    /* 38A28 80037E28 8CE50000 */  lw         $a1, 0x0($a3)
    /* 38A2C 80037E2C 3529FFFF */  ori        $t1, $t1, (0xFCFFFFFF & 0xFFFF)
    /* 38A30 80037E30 90AD0028 */  lbu        $t5, 0x28($a1)
    /* 38A34 80037E34 51A00009 */  beql       $t5, $zero, .L80037E5C
    /* 38A38 80037E38 8C830000 */   lw        $v1, 0x0($a0)
    /* 38A3C 80037E3C A0A00028 */  sb         $zero, 0x28($a1)
    /* 38A40 80037E40 8C830000 */  lw         $v1, 0x0($a0)
    /* 38A44 80037E44 3C0FE700 */  lui        $t7, (0xE7000000 >> 16)
    /* 38A48 80037E48 246E0008 */  addiu      $t6, $v1, 0x8
    /* 38A4C 80037E4C AC8E0000 */  sw         $t6, 0x0($a0)
    /* 38A50 80037E50 AC600004 */  sw         $zero, 0x4($v1)
    /* 38A54 80037E54 AC6F0000 */  sw         $t7, 0x0($v1)
    /* 38A58 80037E58 8C830000 */  lw         $v1, 0x0($a0)
  .L80037E5C:
    /* 38A5C 80037E5C 3C19FE00 */  lui        $t9, (0xFE000000 >> 16)
    /* 38A60 80037E60 3C080200 */  lui        $t0, (0x2000000 >> 16)
    /* 38A64 80037E64 24780008 */  addiu      $t8, $v1, 0x8
    /* 38A68 80037E68 AC980000 */  sw         $t8, 0x0($a0)
    /* 38A6C 80037E6C AC680004 */  sw         $t0, 0x4($v1)
    /* 38A70 80037E70 AC790000 */  sw         $t9, 0x0($v1)
    /* 38A74 80037E74 8C850000 */  lw         $a1, 0x0($a0)
    /* 38A78 80037E78 3C0AFFFC */  lui        $t2, (0xFFFCF87C >> 16)
    /* 38A7C 80037E7C 354AF87C */  ori        $t2, $t2, (0xFFFCF87C & 0xFFFF)
    /* 38A80 80037E80 ACAA0004 */  sw         $t2, 0x4($a1)
    /* 38A84 80037E84 ACA90000 */  sw         $t1, 0x0($a1)
    /* 38A88 80037E88 0C010410 */  jal        dlSetCombine
    /* 38A8C 80037E8C AFA40018 */   sw        $a0, 0x18($sp)
    /* 38A90 80037E90 8FA40018 */  lw         $a0, 0x18($sp)
    /* 38A94 80037E94 8C820000 */  lw         $v0, 0x0($a0)
    /* 38A98 80037E98 3C0BEF88 */  lui        $t3, (0xEF882C00 >> 16)
    /* 38A9C 80037E9C 3C0C0F0A */  lui        $t4, (0xF0A4000 >> 16)
    /* 38AA0 80037EA0 358C4000 */  ori        $t4, $t4, (0xF0A4000 & 0xFFFF)
    /* 38AA4 80037EA4 356B2C00 */  ori        $t3, $t3, (0xEF882C00 & 0xFFFF)
    /* 38AA8 80037EA8 AC4B0000 */  sw         $t3, 0x0($v0)
    /* 38AAC 80037EAC AC4C0004 */  sw         $t4, 0x4($v0)
    /* 38AB0 80037EB0 0C010446 */  jal        dlSetOtherMode
    /* 38AB4 80037EB4 00000000 */   nop
    /* 38AB8 80037EB8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 38ABC 80037EBC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 38AC0 80037EC0 03E00008 */  jr         $ra
    /* 38AC4 80037EC4 00000000 */   nop
endlabel rcpSetBuffers

/* geometry mode 0 and the start display list D_800917D0 */
glabel rcpResetState
    /* 38AC8 80037EC8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 38ACC 80037ECC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 38AD0 80037ED0 8C820000 */  lw         $v0, 0x0($a0)
    /* 38AD4 80037ED4 3C0ED900 */  lui        $t6, (0xD9000000 >> 16)
    /* 38AD8 80037ED8 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 38ADC 80037EDC AC400004 */  sw         $zero, 0x4($v0)
    /* 38AE0 80037EE0 0C010484 */  jal        dlSetGeometryMode
    /* 38AE4 80037EE4 AFA40018 */   sw        $a0, 0x18($sp)
    /* 38AE8 80037EE8 8FA40018 */  lw         $a0, 0x18($sp)
    /* 38AEC 80037EEC 8C820000 */  lw         $v0, 0x0($a0)
    /* 38AF0 80037EF0 3C190009 */  lui        $t9, %hi(D_917D0)
    /* 38AF4 80037EF4 273917D0 */  addiu      $t9, $t9, %lo(D_917D0)
    /* 38AF8 80037EF8 244F0008 */  addiu      $t7, $v0, 0x8
    /* 38AFC 80037EFC AC8F0000 */  sw         $t7, 0x0($a0)
    /* 38B00 80037F00 3C18DE00 */  lui        $t8, (0xDE000000 >> 16)
    /* 38B04 80037F04 AC580000 */  sw         $t8, 0x0($v0)
    /* 38B08 80037F08 AC590004 */  sw         $t9, 0x4($v0)
    /* 38B0C 80037F0C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 38B10 80037F10 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 38B14 80037F14 03E00008 */  jr         $ra
    /* 38B18 80037F18 00000000 */   nop
endlabel rcpResetState

/* DKR 100% (gfxtask_init). */
glabel rcpInitGfxTask
    /* 38B1C 80037F1C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 38B20 80037F20 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 38B24 80037F24 0C00EDF5 */  jal        osScGetInterruptQueue
    /* 38B28 80037F28 00000000 */   nop
    /* 38B2C 80037F2C 3C01800B */  lui        $at, %hi(D_800B3D00)
    /* 38B30 80037F30 3C04800B */  lui        $a0, %hi(D_800B3B90)
    /* 38B34 80037F34 3C05800B */  lui        $a1, %hi(D_800B3BA8)
    /* 38B38 80037F38 AC223D00 */  sw         $v0, %lo(D_800B3D00)($at)
    /* 38B3C 80037F3C 24A53BA8 */  addiu      $a1, $a1, %lo(D_800B3BA8)
    /* 38B40 80037F40 24843B90 */  addiu      $a0, $a0, %lo(D_800B3B90)
    /* 38B44 80037F44 0C01F510 */  jal        osCreateMesgQueue
    /* 38B48 80037F48 24060001 */   addiu     $a2, $zero, 0x1
    /* 38B4C 80037F4C 3C04800B */  lui        $a0, %hi(D_800B3BB0)
    /* 38B50 80037F50 3C05800B */  lui        $a1, %hi(D_800B3BE0)
    /* 38B54 80037F54 24A53BE0 */  addiu      $a1, $a1, %lo(D_800B3BE0)
    /* 38B58 80037F58 24843BB0 */  addiu      $a0, $a0, %lo(D_800B3BB0)
    /* 38B5C 80037F5C 0C01F510 */  jal        osCreateMesgQueue
    /* 38B60 80037F60 24060008 */   addiu     $a2, $zero, 0x8
    /* 38B64 80037F64 3C04800B */  lui        $a0, %hi(D_800B3BC8)
    /* 38B68 80037F68 3C05800B */  lui        $a1, %hi(D_800B3C00)
    /* 38B6C 80037F6C 24A53C00 */  addiu      $a1, $a1, %lo(D_800B3C00)
    /* 38B70 80037F70 24843BC8 */  addiu      $a0, $a0, %lo(D_800B3BC8)
    /* 38B74 80037F74 0C01F510 */  jal        osCreateMesgQueue
    /* 38B78 80037F78 24060008 */   addiu     $a2, $zero, 0x8
    /* 38B7C 80037F7C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 38B80 80037F80 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 38B84 80037F84 03E00008 */  jr         $ra
    /* 38B88 80037F88 00000000 */   nop
endlabel rcpInitGfxTask

/* writes D_800917BC, which nothing reads */
glabel rcpSetField17BC
    /* 38B8C 80037F8C 3C018009 */  lui        $at, %hi(D_800917BC)
    /* 38B90 80037F90 AC2417BC */  sw         $a0, %lo(D_800917BC)($at)
    /* 38B94 80037F94 03E00008 */  jr         $ra
    /* 38B98 80037F98 00000000 */   nop
endlabel rcpSetField17BC

/* Draws a list of textures as screen rectangles in one colour. */
glabel texDrawRects
    /* 38B9C 80037F9C 27BDFF68 */  addiu      $sp, $sp, -0x98
    /* 38BA0 80037FA0 AFBE0040 */  sw         $fp, 0x40($sp)
    /* 38BA4 80037FA4 AFB7003C */  sw         $s7, 0x3C($sp)
    /* 38BA8 80037FA8 AFB20028 */  sw         $s2, 0x28($sp)
    /* 38BAC 80037FAC 00A09025 */  or         $s2, $a1, $zero
    /* 38BB0 80037FB0 00C0B825 */  or         $s7, $a2, $zero
    /* 38BB4 80037FB4 00E0F025 */  or         $fp, $a3, $zero
    /* 38BB8 80037FB8 AFBF0044 */  sw         $ra, 0x44($sp)
    /* 38BBC 80037FBC AFB60038 */  sw         $s6, 0x38($sp)
    /* 38BC0 80037FC0 AFB50034 */  sw         $s5, 0x34($sp)
    /* 38BC4 80037FC4 AFB40030 */  sw         $s4, 0x30($sp)
    /* 38BC8 80037FC8 AFB3002C */  sw         $s3, 0x2C($sp)
    /* 38BCC 80037FCC AFB10024 */  sw         $s1, 0x24($sp)
    /* 38BD0 80037FD0 AFB00020 */  sw         $s0, 0x20($sp)
    /* 38BD4 80037FD4 AFA40098 */  sw         $a0, 0x98($sp)
    /* 38BD8 80037FD8 8FAE0098 */  lw         $t6, 0x98($sp)
    /* 38BDC 80037FDC 3C190020 */  lui        $t9, (0x200404 >> 16)
    /* 38BE0 80037FE0 00008825 */  or         $s1, $zero, $zero
    /* 38BE4 80037FE4 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 38BE8 80037FE8 37390404 */  ori        $t9, $t9, (0x200404 & 0xFFFF)
    /* 38BEC 80037FEC 3C18D900 */  lui        $t8, (0xD9000000 >> 16)
    /* 38BF0 80037FF0 AFAF0068 */  sw         $t7, 0x68($sp)
    /* 38BF4 80037FF4 ADF80000 */  sw         $t8, 0x0($t7)
    /* 38BF8 80037FF8 ADF90004 */  sw         $t9, 0x4($t7)
    /* 38BFC 80037FFC 0C010484 */  jal        dlSetGeometryMode
    /* 38C00 80038000 27A40068 */   addiu     $a0, $sp, 0x68
    /* 38C04 80038004 8FA80068 */  lw         $t0, 0x68($sp)
    /* 38C08 80038008 3C09FC11 */  lui        $t1, (0xFC119623 >> 16)
    /* 38C0C 8003800C 3C0AFF2F */  lui        $t2, (0xFF2FFFFF >> 16)
    /* 38C10 80038010 354AFFFF */  ori        $t2, $t2, (0xFF2FFFFF & 0xFFFF)
    /* 38C14 80038014 35299623 */  ori        $t1, $t1, (0xFC119623 & 0xFFFF)
    /* 38C18 80038018 AD090000 */  sw         $t1, 0x0($t0)
    /* 38C1C 8003801C AD0A0004 */  sw         $t2, 0x4($t0)
    /* 38C20 80038020 0C010410 */  jal        dlSetCombine
    /* 38C24 80038024 27A40068 */   addiu     $a0, $sp, 0x68
    /* 38C28 80038028 8FAB0068 */  lw         $t3, 0x68($sp)
    /* 38C2C 8003802C 3C0CEF00 */  lui        $t4, (0xEF000C00 >> 16)
    /* 38C30 80038030 3C0D0050 */  lui        $t5, (0x504240 >> 16)
    /* 38C34 80038034 35AD4240 */  ori        $t5, $t5, (0x504240 & 0xFFFF)
    /* 38C38 80038038 358C0C00 */  ori        $t4, $t4, (0xEF000C00 & 0xFFFF)
    /* 38C3C 8003803C AD6C0000 */  sw         $t4, 0x0($t3)
    /* 38C40 80038040 AD6D0004 */  sw         $t5, 0x4($t3)
    /* 38C44 80038044 0C010446 */  jal        dlSetOtherMode
    /* 38C48 80038048 27A40068 */   addiu     $a0, $sp, 0x68
    /* 38C4C 8003804C 8E450000 */  lw         $a1, 0x0($s2)
    /* 38C50 80038050 00177080 */  sll        $t6, $s7, 2
    /* 38C54 80038054 001EC080 */  sll        $t8, $fp, 2
    /* 38C58 80038058 01C0B825 */  or         $s7, $t6, $zero
    /* 38C5C 8003805C 10A0006E */  beqz       $a1, .L80038218
    /* 38C60 80038060 0300F025 */   or        $fp, $t8, $zero
    /* 38C64 80038064 00117880 */  sll        $t7, $s1, 2
    /* 38C68 80038068 01F17823 */  subu       $t7, $t7, $s1
    /* 38C6C 8003806C 000F7880 */  sll        $t7, $t7, 2
    /* 38C70 80038070 024F8021 */  addu       $s0, $s2, $t7
    /* 38C74 80038074 86190008 */  lh         $t9, 0x8($s0)
  .L80038078:
    /* 38C78 80038078 8608000A */  lh         $t0, 0xA($s0)
    /* 38C7C 8003807C 90AC0000 */  lbu        $t4, 0x0($a1)
    /* 38C80 80038080 90AD0001 */  lbu        $t5, 0x1($a1)
    /* 38C84 80038084 00194880 */  sll        $t1, $t9, 2
    /* 38C88 80038088 01378821 */  addu       $s1, $t1, $s7
    /* 38C8C 8003808C 00085080 */  sll        $t2, $t0, 2
    /* 38C90 80038090 000C5880 */  sll        $t3, $t4, 2
    /* 38C94 80038094 015E9021 */  addu       $s2, $t2, $fp
    /* 38C98 80038098 0171A821 */  addu       $s5, $t3, $s1
    /* 38C9C 8003809C 000D7080 */  sll        $t6, $t5, 2
    /* 38CA0 800380A0 1AA00059 */  blez       $s5, .L80038208
    /* 38CA4 800380A4 01D2B021 */   addu      $s6, $t6, $s2
    /* 38CA8 800380A8 1AC00057 */  blez       $s6, .L80038208
    /* 38CAC 800380AC 00009825 */   or        $s3, $zero, $zero
    /* 38CB0 800380B0 0000A025 */  or         $s4, $zero, $zero
    /* 38CB4 800380B4 06210004 */  bgez       $s1, .L800380C8
    /* 38CB8 800380B8 00001825 */   or        $v1, $zero, $zero
    /* 38CBC 800380BC 001198C0 */  sll        $s3, $s1, 3
    /* 38CC0 800380C0 00139823 */  negu       $s3, $s3
    /* 38CC4 800380C4 00008825 */  or         $s1, $zero, $zero
  .L800380C8:
    /* 38CC8 800380C8 06410004 */  bgez       $s2, .L800380DC
    /* 38CCC 800380CC 3C0EDE00 */   lui       $t6, (0xDE000000 >> 16)
    /* 38CD0 800380D0 0012A0C0 */  sll        $s4, $s2, 3
    /* 38CD4 800380D4 0014A023 */  negu       $s4, $s4
    /* 38CD8 800380D8 00009025 */  or         $s2, $zero, $zero
  .L800380DC:
    /* 38CDC 800380DC 8E040004 */  lw         $a0, 0x4($s0)
    /* 38CE0 800380E0 00A01025 */  or         $v0, $a1, $zero
    /* 38CE4 800380E4 0004C203 */  sra        $t8, $a0, 8
    /* 38CE8 800380E8 1B000008 */  blez       $t8, .L8003810C
    /* 38CEC 800380EC 03002025 */   or        $a0, $t8, $zero
    /* 38CF0 800380F0 10A00006 */  beqz       $a1, .L8003810C
    /* 38CF4 800380F4 24630001 */   addiu     $v1, $v1, 0x1
  .L800380F8:
    /* 38CF8 800380F8 0064082A */  slt        $at, $v1, $a0
    /* 38CFC 800380FC 10200003 */  beqz       $at, .L8003810C
    /* 38D00 80038100 8C420014 */   lw        $v0, 0x14($v0)
    /* 38D04 80038104 5440FFFC */  bnel       $v0, $zero, .L800380F8
    /* 38D08 80038108 24630001 */   addiu     $v1, $v1, 0x1
  .L8003810C:
    /* 38D0C 8003810C 8C4F0008 */  lw         $t7, 0x8($v0)
    /* 38D10 80038110 8FA90068 */  lw         $t1, 0x68($sp)
    /* 38D14 80038114 3C018000 */  lui        $at, (0x80000020 >> 16)
    /* 38D18 80038118 8DF90000 */  lw         $t9, 0x0($t7)
    /* 38D1C 8003811C 34210020 */  ori        $at, $at, (0x80000020 & 0xFFFF)
    /* 38D20 80038120 00414021 */  addu       $t0, $v0, $at
    /* 38D24 80038124 AD390000 */  sw         $t9, 0x0($t1)
    /* 38D28 80038128 8FAA0068 */  lw         $t2, 0x68($sp)
    /* 38D2C 8003812C 27A40068 */  addiu      $a0, $sp, 0x68
    /* 38D30 80038130 AD480004 */  sw         $t0, 0x4($t2)
    /* 38D34 80038134 8FAC0068 */  lw         $t4, 0x68($sp)
    /* 38D38 80038138 258B0008 */  addiu      $t3, $t4, 0x8
    /* 38D3C 8003813C AFAB0068 */  sw         $t3, 0x68($sp)
    /* 38D40 80038140 256D0008 */  addiu      $t5, $t3, 0x8
    /* 38D44 80038144 AFAD0068 */  sw         $t5, 0x68($sp)
    /* 38D48 80038148 AD6E0000 */  sw         $t6, 0x0($t3)
    /* 38D4C 8003814C 8C580008 */  lw         $t8, 0x8($v0)
    /* 38D50 80038150 3C018000 */  lui        $at, (0x80000008 >> 16)
    /* 38D54 80038154 34210008 */  ori        $at, $at, (0x80000008 & 0xFFFF)
    /* 38D58 80038158 03017821 */  addu       $t7, $t8, $at
    /* 38D5C 8003815C AD6F0004 */  sw         $t7, 0x4($t3)
    /* 38D60 80038160 93B900B7 */  lbu        $t9, 0xB7($sp)
    /* 38D64 80038164 93A500AB */  lbu        $a1, 0xAB($sp)
    /* 38D68 80038168 93A600AF */  lbu        $a2, 0xAF($sp)
    /* 38D6C 8003816C 93A700B3 */  lbu        $a3, 0xB3($sp)
    /* 38D70 80038170 0C0104CA */  jal        dlSetPrimColour
    /* 38D74 80038174 AFB90010 */   sw        $t9, 0x10($sp)
    /* 38D78 80038178 8FA20068 */  lw         $v0, 0x68($sp)
    /* 38D7C 8003817C 32AA0FFF */  andi       $t2, $s5, 0xFFF
    /* 38D80 80038180 000A6300 */  sll        $t4, $t2, 12
    /* 38D84 80038184 3C01E400 */  lui        $at, (0xE4000000 >> 16)
    /* 38D88 80038188 32380FFF */  andi       $t8, $s1, 0xFFF
    /* 38D8C 8003818C 24480008 */  addiu      $t0, $v0, 0x8
    /* 38D90 80038190 AFA80068 */  sw         $t0, 0x68($sp)
    /* 38D94 80038194 00187B00 */  sll        $t7, $t8, 12
    /* 38D98 80038198 01815825 */  or         $t3, $t4, $at
    /* 38D9C 8003819C 32CD0FFF */  andi       $t5, $s6, 0xFFF
    /* 38DA0 800381A0 32590FFF */  andi       $t9, $s2, 0xFFF
    /* 38DA4 800381A4 01F94825 */  or         $t1, $t7, $t9
    /* 38DA8 800381A8 016D7025 */  or         $t6, $t3, $t5
    /* 38DAC 800381AC AC4E0000 */  sw         $t6, 0x0($v0)
    /* 38DB0 800381B0 AC490004 */  sw         $t1, 0x4($v0)
    /* 38DB4 800381B4 8FA80068 */  lw         $t0, 0x68($sp)
    /* 38DB8 800381B8 00136C00 */  sll        $t5, $s3, 16
    /* 38DBC 800381BC 328EFFFF */  andi       $t6, $s4, 0xFFFF
    /* 38DC0 800381C0 250A0008 */  addiu      $t2, $t0, 0x8
    /* 38DC4 800381C4 AFAA0068 */  sw         $t2, 0x68($sp)
    /* 38DC8 800381C8 01AEC025 */  or         $t8, $t5, $t6
    /* 38DCC 800381CC 3C0CE100 */  lui        $t4, (0xE1000000 >> 16)
    /* 38DD0 800381D0 AD0C0000 */  sw         $t4, 0x0($t0)
    /* 38DD4 800381D4 AD180004 */  sw         $t8, 0x4($t0)
    /* 38DD8 800381D8 8FAF0068 */  lw         $t7, 0x68($sp)
    /* 38DDC 800381DC 3C080400 */  lui        $t0, (0x4000400 >> 16)
    /* 38DE0 800381E0 35080400 */  ori        $t0, $t0, (0x4000400 & 0xFFFF)
    /* 38DE4 800381E4 25F90008 */  addiu      $t9, $t7, 0x8
    /* 38DE8 800381E8 AFB90068 */  sw         $t9, 0x68($sp)
    /* 38DEC 800381EC 3C09F100 */  lui        $t1, (0xF1000000 >> 16)
    /* 38DF0 800381F0 ADE90000 */  sw         $t1, 0x0($t7)
    /* 38DF4 800381F4 ADE80004 */  sw         $t0, 0x4($t7)
    /* 38DF8 800381F8 3C0C8009 */  lui        $t4, %hi(D_80092A90)
    /* 38DFC 800381FC 8D8C2A90 */  lw         $t4, %lo(D_80092A90)($t4)
    /* 38E00 80038200 240A0001 */  addiu      $t2, $zero, 0x1
    /* 38E04 80038204 A18A0028 */  sb         $t2, 0x28($t4)
  .L80038208:
    /* 38E08 80038208 8E05000C */  lw         $a1, 0xC($s0)
    /* 38E0C 8003820C 2610000C */  addiu      $s0, $s0, 0xC
    /* 38E10 80038210 54A0FF99 */  bnel       $a1, $zero, .L80038078
    /* 38E14 80038214 86190008 */   lh        $t9, 0x8($s0)
  .L80038218:
    /* 38E18 80038218 0C00F6D7 */  jal        texResetState
    /* 38E1C 8003821C 00000000 */   nop
    /* 38E20 80038220 8FAB0068 */  lw         $t3, 0x68($sp)
    /* 38E24 80038224 8FAD0098 */  lw         $t5, 0x98($sp)
    /* 38E28 80038228 ADAB0000 */  sw         $t3, 0x0($t5)
    /* 38E2C 8003822C 8FBF0044 */  lw         $ra, 0x44($sp)
    /* 38E30 80038230 8FB00020 */  lw         $s0, 0x20($sp)
    /* 38E34 80038234 8FB10024 */  lw         $s1, 0x24($sp)
    /* 38E38 80038238 8FB20028 */  lw         $s2, 0x28($sp)
    /* 38E3C 8003823C 8FB3002C */  lw         $s3, 0x2C($sp)
    /* 38E40 80038240 8FB40030 */  lw         $s4, 0x30($sp)
    /* 38E44 80038244 8FB50034 */  lw         $s5, 0x34($sp)
    /* 38E48 80038248 8FB60038 */  lw         $s6, 0x38($sp)
    /* 38E4C 8003824C 8FB7003C */  lw         $s7, 0x3C($sp)
    /* 38E50 80038250 8FBE0040 */  lw         $fp, 0x40($sp)
    /* 38E54 80038254 03E00008 */  jr         $ra
    /* 38E58 80038258 27BD0098 */   addiu     $sp, $sp, 0x98
endlabel texDrawRects

/* texDrawRectPart for the whole picture */
glabel texDrawRectWhole
    /* 38E5C 8003825C 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 38E60 80038260 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 38E64 80038264 90AF001B */  lbu        $t7, 0x1B($a1)
    /* 38E68 80038268 90AE0001 */  lbu        $t6, 0x1($a1)
    /* 38E6C 8003826C 8FA80044 */  lw         $t0, 0x44($sp)
    /* 38E70 80038270 31F8000F */  andi       $t8, $t7, 0xF
    /* 38E74 80038274 8FA90048 */  lw         $t1, 0x48($sp)
    /* 38E78 80038278 8FAA004C */  lw         $t2, 0x4C($sp)
    /* 38E7C 8003827C 0018CA00 */  sll        $t9, $t8, 8
    /* 38E80 80038280 01D91025 */  or         $v0, $t6, $t9
    /* 38E84 80038284 AFA20014 */  sw         $v0, 0x14($sp)
    /* 38E88 80038288 AFA00010 */  sw         $zero, 0x10($sp)
    /* 38E8C 8003828C AFA80018 */  sw         $t0, 0x18($sp)
    /* 38E90 80038290 AFA9001C */  sw         $t1, 0x1C($sp)
    /* 38E94 80038294 0C00E0CF */  jal        texDrawRectPart
    /* 38E98 80038298 AFAA0020 */   sw        $t2, 0x20($sp)
    /* 38E9C 8003829C 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 38EA0 800382A0 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 38EA4 800382A4 03E00008 */  jr         $ra
    /* 38EA8 800382A8 00000000 */   nop
endlabel texDrawRectWhole

/* Draws some rows of a texture on screen. */
glabel texDrawRectRows
    /* 38EAC 800382AC 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 38EB0 800382B0 AFB00030 */  sw         $s0, 0x30($sp)
    /* 38EB4 800382B4 8FB00048 */  lw         $s0, 0x48($sp)
    /* 38EB8 800382B8 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 38EBC 800382BC 90AF001B */  lbu        $t7, 0x1B($a1)
    /* 38EC0 800382C0 90AE0001 */  lbu        $t6, 0x1($a1)
    /* 38EC4 800382C4 02078023 */  subu       $s0, $s0, $a3
    /* 38EC8 800382C8 31F8000F */  andi       $t8, $t7, 0xF
    /* 38ECC 800382CC 0018CA00 */  sll        $t9, $t8, 8
    /* 38ED0 800382D0 06010002 */  bgez       $s0, .L800382DC
    /* 38ED4 800382D4 01D91825 */   or        $v1, $t6, $t9
    /* 38ED8 800382D8 00008025 */  or         $s0, $zero, $zero
  .L800382DC:
    /* 38EDC 800382DC 8FA2004C */  lw         $v0, 0x4C($sp)
    /* 38EE0 800382E0 00471023 */  subu       $v0, $v0, $a3
    /* 38EE4 800382E4 0062082A */  slt        $at, $v1, $v0
    /* 38EE8 800382E8 50200003 */  beql       $at, $zero, .L800382F8
    /* 38EEC 800382EC 0203082A */   slt       $at, $s0, $v1
    /* 38EF0 800382F0 00601025 */  or         $v0, $v1, $zero
    /* 38EF4 800382F4 0203082A */  slt        $at, $s0, $v1
  .L800382F8:
    /* 38EF8 800382F8 5020000C */  beql       $at, $zero, .L8003832C
    /* 38EFC 800382FC 8FBF0034 */   lw        $ra, 0x34($sp)
    /* 38F00 80038300 0442000A */  bltzl      $v0, .L8003832C
    /* 38F04 80038304 8FBF0034 */   lw        $ra, 0x34($sp)
    /* 38F08 80038308 8FA80050 */  lw         $t0, 0x50($sp)
    /* 38F0C 8003830C 8FA90054 */  lw         $t1, 0x54($sp)
    /* 38F10 80038310 AFB00010 */  sw         $s0, 0x10($sp)
    /* 38F14 80038314 AFA20014 */  sw         $v0, 0x14($sp)
    /* 38F18 80038318 AFA00018 */  sw         $zero, 0x18($sp)
    /* 38F1C 8003831C AFA8001C */  sw         $t0, 0x1C($sp)
    /* 38F20 80038320 0C00E0CF */  jal        texDrawRectPart
    /* 38F24 80038324 AFA90020 */   sw        $t1, 0x20($sp)
    /* 38F28 80038328 8FBF0034 */  lw         $ra, 0x34($sp)
  .L8003832C:
    /* 38F2C 8003832C 8FB00030 */  lw         $s0, 0x30($sp)
    /* 38F30 80038330 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 38F34 80038334 03E00008 */  jr         $ra
    /* 38F38 80038338 00000000 */   nop
endlabel texDrawRectRows

/* Draws a large texture on screen in strips that fit into texture memory. */
glabel texDrawRectPart
    /* 38F3C 8003833C 27BDFEB0 */  addiu      $sp, $sp, -0x150
    /* 38F40 80038340 AFB00020 */  sw         $s0, 0x20($sp)
    /* 38F44 80038344 00A08025 */  or         $s0, $a1, $zero
    /* 38F48 80038348 AFBF0044 */  sw         $ra, 0x44($sp)
    /* 38F4C 8003834C AFBE0040 */  sw         $fp, 0x40($sp)
    /* 38F50 80038350 AFB7003C */  sw         $s7, 0x3C($sp)
    /* 38F54 80038354 AFB60038 */  sw         $s6, 0x38($sp)
    /* 38F58 80038358 AFB50034 */  sw         $s5, 0x34($sp)
    /* 38F5C 8003835C AFB40030 */  sw         $s4, 0x30($sp)
    /* 38F60 80038360 AFB3002C */  sw         $s3, 0x2C($sp)
    /* 38F64 80038364 AFB20028 */  sw         $s2, 0x28($sp)
    /* 38F68 80038368 AFB10024 */  sw         $s1, 0x24($sp)
    /* 38F6C 8003836C AFA60158 */  sw         $a2, 0x158($sp)
    /* 38F70 80038370 AFA7015C */  sw         $a3, 0x15C($sp)
    /* 38F74 80038374 0C01076F */  jal        trackIsWidescreen
    /* 38F78 80038378 AFA40150 */   sw        $a0, 0x150($sp)
    /* 38F7C 8003837C 0C010782 */  jal        trackIsHighRes
    /* 38F80 80038380 AFA2012C */   sw        $v0, 0x12C($sp)
    /* 38F84 80038384 AFA20128 */  sw         $v0, 0x128($sp)
    /* 38F88 80038388 9603000C */  lhu        $v1, 0xC($s0)
    /* 38F8C 8003838C 8FA40150 */  lw         $a0, 0x150($sp)
    /* 38F90 80038390 00001025 */  or         $v0, $zero, $zero
    /* 38F94 80038394 10600003 */  beqz       $v1, .L800383A4
    /* 38F98 80038398 8FA50168 */   lw        $a1, 0x168($sp)
    /* 38F9C 8003839C 10000001 */  b          .L800383A4
    /* 38FA0 800383A0 00031203 */   sra       $v0, $v1, 8
  .L800383A4:
    /* 38FA4 800383A4 28410002 */  slti       $at, $v0, 0x2
    /* 38FA8 800383A8 1420000D */  bnez       $at, .L800383E0
    /* 38FAC 800383AC 02001825 */   or        $v1, $s0, $zero
    /* 38FB0 800383B0 00A2082A */  slt        $at, $a1, $v0
    /* 38FB4 800383B4 5020000B */  beql       $at, $zero, .L800383E4
    /* 38FB8 800383B8 8C820000 */   lw        $v0, 0x0($a0)
    /* 38FBC 800383BC 18A00008 */  blez       $a1, .L800383E0
    /* 38FC0 800383C0 00001025 */   or        $v0, $zero, $zero
    /* 38FC4 800383C4 12000006 */  beqz       $s0, .L800383E0
    /* 38FC8 800383C8 24420001 */   addiu     $v0, $v0, 0x1
  .L800383CC:
    /* 38FCC 800383CC 0045082A */  slt        $at, $v0, $a1
    /* 38FD0 800383D0 10200003 */  beqz       $at, .L800383E0
    /* 38FD4 800383D4 8C630014 */   lw        $v1, 0x14($v1)
    /* 38FD8 800383D8 5460FFFC */  bnel       $v1, $zero, .L800383CC
    /* 38FDC 800383DC 24420001 */   addiu     $v0, $v0, 0x1
  .L800383E0:
    /* 38FE0 800383E0 8C820000 */  lw         $v0, 0x0($a0)
  .L800383E4:
    /* 38FE4 800383E4 3C0ED900 */  lui        $t6, (0xD9000000 >> 16)
    /* 38FE8 800383E8 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 38FEC 800383EC AC400004 */  sw         $zero, 0x4($v0)
    /* 38FF0 800383F0 AFA3011C */  sw         $v1, 0x11C($sp)
    /* 38FF4 800383F4 0C010484 */  jal        dlSetGeometryMode
    /* 38FF8 800383F8 AFA40150 */   sw        $a0, 0x150($sp)
    /* 38FFC 800383FC 9205001B */  lbu        $a1, 0x1B($s0)
    /* 39000 80038400 8FB9012C */  lw         $t9, 0x12C($sp)
    /* 39004 80038404 92020000 */  lbu        $v0, 0x0($s0)
    /* 39008 80038408 30AF00F0 */  andi       $t7, $a1, 0xF0
    /* 3900C 8003840C 000FC100 */  sll        $t8, $t7, 4
    /* 39010 80038410 8FA3011C */  lw         $v1, 0x11C($sp)
    /* 39014 80038414 8FA40150 */  lw         $a0, 0x150($sp)
    /* 39018 80038418 03002825 */  or         $a1, $t8, $zero
    /* 3901C 8003841C 13200012 */  beqz       $t9, .L80038468
    /* 39020 80038420 0058A825 */   or        $s5, $v0, $t8
    /* 39024 80038424 44822000 */  mtc1       $v0, $f4
    /* 39028 80038428 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 3902C 8003842C 04410004 */  bgez       $v0, .L80038440
    /* 39030 80038430 468021A0 */   cvt.s.w   $f6, $f4
    /* 39034 80038434 44814000 */  mtc1       $at, $f8
    /* 39038 80038438 00000000 */  nop
    /* 3903C 8003843C 46083180 */  add.s      $f6, $f6, $f8
  .L80038440:
    /* 39040 80038440 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 39044 80038444 44815000 */  mtc1       $at, $f10
    /* 39048 80038448 00000000 */  nop
    /* 3904C 8003844C 460A3402 */  mul.s      $f16, $f6, $f10
    /* 39050 80038450 4600848D */  trunc.w.s  $f18, $f16
    /* 39054 80038454 440F9000 */  mfc1       $t7, $f18
    /* 39058 80038458 00000000 */  nop
    /* 3905C 8003845C 01E5C025 */  or         $t8, $t7, $a1
    /* 39060 80038460 10000002 */  b          .L8003846C
    /* 39064 80038464 AFB80148 */   sw        $t8, 0x148($sp)
  .L80038468:
    /* 39068 80038468 AFB50148 */  sw         $s5, 0x148($sp)
  .L8003846C:
    /* 3906C 8003846C 92110002 */  lbu        $s1, 0x2($s0)
    /* 39070 80038470 24010001 */  addiu      $at, $zero, 0x1
    /* 39074 80038474 3239000F */  andi       $t9, $s1, 0xF
    /* 39078 80038478 17210013 */  bne        $t9, $at, .L800384C8
    /* 3907C 8003847C 03208825 */   or        $s1, $t9, $zero
    /* 39080 80038480 240F0800 */  addiu      $t7, $zero, 0x800
    /* 39084 80038484 01F5001A */  div        $zero, $t7, $s5
    /* 39088 80038488 00006812 */  mflo       $t5
    /* 3908C 8003848C 240E0002 */  addiu      $t6, $zero, 0x2
    /* 39090 80038490 AFAE0130 */  sw         $t6, 0x130($sp)
    /* 39094 80038494 16A00002 */  bnez       $s5, .L800384A0
    /* 39098 80038498 00000000 */   nop
    /* 3909C 8003849C 0007000D */  break      7
  .L800384A0:
    /* 390A0 800384A0 2401FFFF */  addiu      $at, $zero, -0x1
    /* 390A4 800384A4 16A10004 */  bne        $s5, $at, .L800384B8
    /* 390A8 800384A8 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 390AC 800384AC 15E10002 */  bne        $t7, $at, .L800384B8
    /* 390B0 800384B0 00000000 */   nop
    /* 390B4 800384B4 0006000D */  break      6
  .L800384B8:
    /* 390B8 800384B8 2401FFFE */  addiu      $at, $zero, -0x2
    /* 390BC 800384BC 01A1C024 */  and        $t8, $t5, $at
    /* 390C0 800384C0 10000026 */  b          .L8003855C
    /* 390C4 800384C4 03006825 */   or        $t5, $t8, $zero
  .L800384C8:
    /* 390C8 800384C8 24010005 */  addiu      $at, $zero, 0x5
    /* 390CC 800384CC 16210013 */  bne        $s1, $at, .L8003851C
    /* 390D0 800384D0 24190400 */   addiu     $t9, $zero, 0x400
    /* 390D4 800384D4 240E1000 */  addiu      $t6, $zero, 0x1000
    /* 390D8 800384D8 01D5001A */  div        $zero, $t6, $s5
    /* 390DC 800384DC 00006812 */  mflo       $t5
    /* 390E0 800384E0 24190001 */  addiu      $t9, $zero, 0x1
    /* 390E4 800384E4 AFB90130 */  sw         $t9, 0x130($sp)
    /* 390E8 800384E8 16A00002 */  bnez       $s5, .L800384F4
    /* 390EC 800384EC 00000000 */   nop
    /* 390F0 800384F0 0007000D */  break      7
  .L800384F4:
    /* 390F4 800384F4 2401FFFF */  addiu      $at, $zero, -0x1
    /* 390F8 800384F8 16A10004 */  bne        $s5, $at, .L8003850C
    /* 390FC 800384FC 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 39100 80038500 15C10002 */  bne        $t6, $at, .L8003850C
    /* 39104 80038504 00000000 */   nop
    /* 39108 80038508 0006000D */  break      6
  .L8003850C:
    /* 3910C 8003850C 2401FFFE */  addiu      $at, $zero, -0x2
    /* 39110 80038510 01A17824 */  and        $t7, $t5, $at
    /* 39114 80038514 10000011 */  b          .L8003855C
    /* 39118 80038518 01E06825 */   or        $t5, $t7, $zero
  .L8003851C:
    /* 3911C 8003851C 0335001A */  div        $zero, $t9, $s5
    /* 39120 80038520 00006812 */  mflo       $t5
    /* 39124 80038524 24180004 */  addiu      $t8, $zero, 0x4
    /* 39128 80038528 AFB80130 */  sw         $t8, 0x130($sp)
    /* 3912C 8003852C 16A00002 */  bnez       $s5, .L80038538
    /* 39130 80038530 00000000 */   nop
    /* 39134 80038534 0007000D */  break      7
  .L80038538:
    /* 39138 80038538 2401FFFF */  addiu      $at, $zero, -0x1
    /* 3913C 8003853C 16A10004 */  bne        $s5, $at, .L80038550
    /* 39140 80038540 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 39144 80038544 17210002 */  bne        $t9, $at, .L80038550
    /* 39148 80038548 00000000 */   nop
    /* 3914C 8003854C 0006000D */  break      6
  .L80038550:
    /* 39150 80038550 2401FFFE */  addiu      $at, $zero, -0x2
    /* 39154 80038554 01A17024 */  and        $t6, $t5, $at
    /* 39158 80038558 01C06825 */  or         $t5, $t6, $zero
  .L8003855C:
    /* 3915C 8003855C 11A0020C */  beqz       $t5, .L80038D90
    /* 39160 80038560 8FB20160 */   lw        $s2, 0x160($sp)
    /* 39164 80038564 02B20019 */  multu      $s5, $s2
    /* 39168 80038568 8FB80130 */  lw         $t8, 0x130($sp)
    /* 3916C 8003856C 8FA20170 */  lw         $v0, 0x170($sp)
    /* 39170 80038570 3C0EFCFF */  lui        $t6, (0xFCFFFFFF >> 16)
    /* 39174 80038574 35CEFFFF */  ori        $t6, $t6, (0xFCFFFFFF & 0xFFFF)
    /* 39178 80038578 30500002 */  andi       $s0, $v0, 0x2
    /* 3917C 8003857C 00007812 */  mflo       $t7
    /* 39180 80038580 00000000 */  nop
    /* 39184 80038584 00000000 */  nop
    /* 39188 80038588 01F80019 */  multu      $t7, $t8
    /* 3918C 8003858C 0000C812 */  mflo       $t9
    /* 39190 80038590 0079B021 */  addu       $s6, $v1, $t9
    /* 39194 80038594 12000014 */  beqz       $s0, .L800385E8
    /* 39198 80038598 26D60020 */   addiu     $s6, $s6, 0x20
    /* 3919C 8003859C 8C820000 */  lw         $v0, 0x0($a0)
    /* 391A0 800385A0 3C0FFFFC */  lui        $t7, (0xFFFCF279 >> 16)
    /* 391A4 800385A4 35EFF279 */  ori        $t7, $t7, (0xFFFCF279 & 0xFFFF)
    /* 391A8 800385A8 AC4F0004 */  sw         $t7, 0x4($v0)
    /* 391AC 800385AC AC4E0000 */  sw         $t6, 0x0($v0)
    /* 391B0 800385B0 AFA40150 */  sw         $a0, 0x150($sp)
    /* 391B4 800385B4 0C010410 */  jal        dlSetCombine
    /* 391B8 800385B8 AFAD013C */   sw        $t5, 0x13C($sp)
    /* 391BC 800385BC 8FA40150 */  lw         $a0, 0x150($sp)
    /* 391C0 800385C0 8C820000 */  lw         $v0, 0x0($a0)
    /* 391C4 800385C4 3C18EF20 */  lui        $t8, (0xEF200CC0 >> 16)
    /* 391C8 800385C8 37180CC0 */  ori        $t8, $t8, (0xEF200CC0 & 0xFFFF)
    /* 391CC 800385CC AC580000 */  sw         $t8, 0x0($v0)
    /* 391D0 800385D0 AC400004 */  sw         $zero, 0x4($v0)
    /* 391D4 800385D4 0C010446 */  jal        dlSetOtherMode
    /* 391D8 800385D8 00000000 */   nop
    /* 391DC 800385DC 8FA40150 */  lw         $a0, 0x150($sp)
    /* 391E0 800385E0 10000033 */  b          .L800386B0
    /* 391E4 800385E4 8FAD013C */   lw        $t5, 0x13C($sp)
  .L800385E8:
    /* 391E8 800385E8 8FB9016C */  lw         $t9, 0x16C($sp)
    /* 391EC 800385EC 240100FF */  addiu      $at, $zero, 0xFF
    /* 391F0 800385F0 304E0001 */  andi       $t6, $v0, 0x1
    /* 391F4 800385F4 17210019 */  bne        $t9, $at, .L8003865C
    /* 391F8 800385F8 3C0FFCFF */   lui       $t7, (0xFCFF97FF >> 16)
    /* 391FC 800385FC 11C00017 */  beqz       $t6, .L8003865C
    /* 39200 80038600 3C18FFFC */   lui       $t8, (0xFFFCF279 >> 16)
    /* 39204 80038604 8C820000 */  lw         $v0, 0x0($a0)
    /* 39208 80038608 3C0FFCFF */  lui        $t7, (0xFCFFFFFF >> 16)
    /* 3920C 8003860C 35EFFFFF */  ori        $t7, $t7, (0xFCFFFFFF & 0xFFFF)
    /* 39210 80038610 3718F279 */  ori        $t8, $t8, (0xFFFCF279 & 0xFFFF)
    /* 39214 80038614 AC580004 */  sw         $t8, 0x4($v0)
    /* 39218 80038618 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 3921C 8003861C AFA40150 */  sw         $a0, 0x150($sp)
    /* 39220 80038620 0C010410 */  jal        dlSetCombine
    /* 39224 80038624 AFAD013C */   sw        $t5, 0x13C($sp)
    /* 39228 80038628 8FA40150 */  lw         $a0, 0x150($sp)
    /* 3922C 8003862C 8C820000 */  lw         $v0, 0x0($a0)
    /* 39230 80038630 3C19EF00 */  lui        $t9, (0xEF000CC0 >> 16)
    /* 39234 80038634 3C0E0F0A */  lui        $t6, (0xF0A4000 >> 16)
    /* 39238 80038638 35CE4000 */  ori        $t6, $t6, (0xF0A4000 & 0xFFFF)
    /* 3923C 8003863C 37390CC0 */  ori        $t9, $t9, (0xEF000CC0 & 0xFFFF)
    /* 39240 80038640 AC590000 */  sw         $t9, 0x0($v0)
    /* 39244 80038644 AC4E0004 */  sw         $t6, 0x4($v0)
    /* 39248 80038648 0C010446 */  jal        dlSetOtherMode
    /* 3924C 8003864C 00000000 */   nop
    /* 39250 80038650 8FA40150 */  lw         $a0, 0x150($sp)
    /* 39254 80038654 10000016 */  b          .L800386B0
    /* 39258 80038658 8FAD013C */   lw        $t5, 0x13C($sp)
  .L8003865C:
    /* 3925C 8003865C 8C820000 */  lw         $v0, 0x0($a0)
    /* 39260 80038660 3C18FF2C */  lui        $t8, (0xFF2CFE7F >> 16)
    /* 39264 80038664 3718FE7F */  ori        $t8, $t8, (0xFF2CFE7F & 0xFFFF)
    /* 39268 80038668 35EF97FF */  ori        $t7, $t7, (0xFCFF97FF & 0xFFFF)
    /* 3926C 8003866C AC4F0000 */  sw         $t7, 0x0($v0)
    /* 39270 80038670 AC580004 */  sw         $t8, 0x4($v0)
    /* 39274 80038674 AFA40150 */  sw         $a0, 0x150($sp)
    /* 39278 80038678 0C010410 */  jal        dlSetCombine
    /* 3927C 8003867C AFAD013C */   sw        $t5, 0x13C($sp)
    /* 39280 80038680 8FA40150 */  lw         $a0, 0x150($sp)
    /* 39284 80038684 8C820000 */  lw         $v0, 0x0($a0)
    /* 39288 80038688 3C19EF00 */  lui        $t9, (0xEF000CC0 >> 16)
    /* 3928C 8003868C 3C0E0050 */  lui        $t6, (0x504240 >> 16)
    /* 39290 80038690 35CE4240 */  ori        $t6, $t6, (0x504240 & 0xFFFF)
    /* 39294 80038694 37390CC0 */  ori        $t9, $t9, (0xEF000CC0 & 0xFFFF)
    /* 39298 80038698 AC590000 */  sw         $t9, 0x0($v0)
    /* 3929C 8003869C AC4E0004 */  sw         $t6, 0x4($v0)
    /* 392A0 800386A0 0C010446 */  jal        dlSetOtherMode
    /* 392A4 800386A4 00000000 */   nop
    /* 392A8 800386A8 8FA40150 */  lw         $a0, 0x150($sp)
    /* 392AC 800386AC 8FAD013C */  lw         $t5, 0x13C($sp)
  .L800386B0:
    /* 392B0 800386B0 8FAF016C */  lw         $t7, 0x16C($sp)
    /* 392B4 800386B4 240500FF */  addiu      $a1, $zero, 0xFF
    /* 392B8 800386B8 240600FF */  addiu      $a2, $zero, 0xFF
    /* 392BC 800386BC 240700FF */  addiu      $a3, $zero, 0xFF
    /* 392C0 800386C0 AFA40150 */  sw         $a0, 0x150($sp)
    /* 392C4 800386C4 AFAD013C */  sw         $t5, 0x13C($sp)
    /* 392C8 800386C8 AFB00068 */  sw         $s0, 0x68($sp)
    /* 392CC 800386CC AFB10134 */  sw         $s1, 0x134($sp)
    /* 392D0 800386D0 0C0104CA */  jal        dlSetPrimColour
    /* 392D4 800386D4 AFAF0010 */   sw        $t7, 0x10($sp)
    /* 392D8 800386D8 8FBF0158 */  lw         $ra, 0x158($sp)
    /* 392DC 800386DC 26B8FFFF */  addiu      $t8, $s5, -0x1
    /* 392E0 800386E0 0018C880 */  sll        $t9, $t8, 2
    /* 392E4 800386E4 332E0FFF */  andi       $t6, $t9, 0xFFF
    /* 392E8 800386E8 001FC080 */  sll        $t8, $ra, 2
    /* 392EC 800386EC 02405825 */  or         $t3, $s2, $zero
    /* 392F0 800386F0 33190FFF */  andi       $t9, $t8, 0xFFF
    /* 392F4 800386F4 000E7B00 */  sll        $t7, $t6, 12
    /* 392F8 800386F8 3C1E0708 */  lui        $fp, (0x7080200 >> 16)
    /* 392FC 800386FC 3C138009 */  lui        $s3, %hi(D_80092A90)
    /* 39300 80038700 8FA40150 */  lw         $a0, 0x150($sp)
    /* 39304 80038704 8FAD013C */  lw         $t5, 0x13C($sp)
    /* 39308 80038708 26732A90 */  addiu      $s3, $s3, %lo(D_80092A90)
    /* 3930C 8003870C 37DE0200 */  ori        $fp, $fp, (0x7080200 & 0xFFFF)
    /* 39310 80038710 AFAF0058 */  sw         $t7, 0x58($sp)
    /* 39314 80038714 0019FB00 */  sll        $ra, $t9, 12
    /* 39318 80038718 3C12F100 */  lui        $s2, (0xF1000000 >> 16)
    /* 3931C 8003871C 3C178000 */  lui        $s7, (0x80000000 >> 16)
    /* 39320 80038720 24140001 */  addiu      $s4, $zero, 0x1
    /* 39324 80038724 3C11E100 */  lui        $s1, (0xE1000000 >> 16)
    /* 39328 80038728 3C10E400 */  lui        $s0, (0xE4000000 >> 16)
  .L8003872C:
    /* 3932C 8003872C 8FAF0164 */  lw         $t7, 0x164($sp)
    /* 39330 80038730 00155040 */  sll        $t2, $s5, 1
    /* 39334 80038734 254A0007 */  addiu      $t2, $t2, 0x7
    /* 39338 80038738 01EB1023 */  subu       $v0, $t7, $t3
    /* 3933C 8003873C 004D082A */  slt        $at, $v0, $t5
    /* 39340 80038740 10200002 */  beqz       $at, .L8003874C
    /* 39344 80038744 00000000 */   nop
    /* 39348 80038748 00406825 */  or         $t5, $v0, $zero
  .L8003874C:
    /* 3934C 8003874C 02AD0019 */  multu      $s5, $t5
    /* 39350 80038750 25B9FFFF */  addiu      $t9, $t5, -0x1
    /* 39354 80038754 00197080 */  sll        $t6, $t9, 2
    /* 39358 80038758 8FB90130 */  lw         $t9, 0x130($sp)
    /* 3935C 8003875C 8FB80058 */  lw         $t8, 0x58($sp)
    /* 39360 80038760 31CF0FFF */  andi       $t7, $t6, 0xFFF
    /* 39364 80038764 24010001 */  addiu      $at, $zero, 0x1
    /* 39368 80038768 030F6025 */  or         $t4, $t8, $t7
    /* 3936C 8003876C 8FB80134 */  lw         $t8, 0x134($sp)
    /* 39370 80038770 00003812 */  mflo       $a3
    /* 39374 80038774 24E8FFFF */  addiu      $t0, $a3, -0x1
    /* 39378 80038778 00000000 */  nop
    /* 3937C 8003877C 00F90019 */  multu      $a3, $t9
    /* 39380 80038780 00007012 */  mflo       $t6
    /* 39384 80038784 AFAE004C */  sw         $t6, 0x4C($sp)
    /* 39388 80038788 1701003D */  bne        $t8, $at, .L80038880
    /* 3938C 8003878C 8FAE0134 */   lw        $t6, 0x134($sp)
    /* 39390 80038790 8C820000 */  lw         $v0, 0x0($a0)
    /* 39394 80038794 3C19FD10 */  lui        $t9, (0xFD100000 >> 16)
    /* 39398 80038798 02D77021 */  addu       $t6, $s6, $s7
    /* 3939C 8003879C 244F0008 */  addiu      $t7, $v0, 0x8
    /* 393A0 800387A0 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 393A4 800387A4 AC4E0004 */  sw         $t6, 0x4($v0)
    /* 393A8 800387A8 AC590000 */  sw         $t9, 0x0($v0)
    /* 393AC 800387AC 8C820000 */  lw         $v0, 0x0($a0)
    /* 393B0 800387B0 3C0FF510 */  lui        $t7, (0xF5100000 >> 16)
    /* 393B4 800387B4 3C01F510 */  lui        $at, (0xF5100000 >> 16)
    /* 393B8 800387B8 24580008 */  addiu      $t8, $v0, 0x8
    /* 393BC 800387BC AC980000 */  sw         $t8, 0x0($a0)
    /* 393C0 800387C0 AC5E0004 */  sw         $fp, 0x4($v0)
    /* 393C4 800387C4 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 393C8 800387C8 8C820000 */  lw         $v0, 0x0($a0)
    /* 393CC 800387CC 3C0EE600 */  lui        $t6, (0xE6000000 >> 16)
    /* 393D0 800387D0 3C0FF300 */  lui        $t7, (0xF3000000 >> 16)
    /* 393D4 800387D4 24590008 */  addiu      $t9, $v0, 0x8
    /* 393D8 800387D8 AC990000 */  sw         $t9, 0x0($a0)
    /* 393DC 800387DC AC400004 */  sw         $zero, 0x4($v0)
    /* 393E0 800387E0 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 393E4 800387E4 8C890000 */  lw         $t1, 0x0($a0)
    /* 393E8 800387E8 000AC8C3 */  sra        $t9, $t2, 3
    /* 393EC 800387EC 332E01FF */  andi       $t6, $t9, 0x1FF
    /* 393F0 800387F0 25380008 */  addiu      $t8, $t1, 0x8
    /* 393F4 800387F4 AC980000 */  sw         $t8, 0x0($a0)
    /* 393F8 800387F8 000EC240 */  sll        $t8, $t6, 9
    /* 393FC 800387FC 03015025 */  or         $t2, $t8, $at
    /* 39400 80038800 290107FF */  slti       $at, $t0, 0x7FF
    /* 39404 80038804 10200003 */  beqz       $at, .L80038814
    /* 39408 80038808 AD2F0000 */   sw        $t7, 0x0($t1)
    /* 3940C 8003880C 10000002 */  b          .L80038818
    /* 39410 80038810 01001825 */   or        $v1, $t0, $zero
  .L80038814:
    /* 39414 80038814 240307FF */  addiu      $v1, $zero, 0x7FF
  .L80038818:
    /* 39418 80038818 30790FFF */  andi       $t9, $v1, 0xFFF
    /* 3941C 8003881C 00197300 */  sll        $t6, $t9, 12
    /* 39420 80038820 3C010700 */  lui        $at, (0x7000000 >> 16)
    /* 39424 80038824 01C1C025 */  or         $t8, $t6, $at
    /* 39428 80038828 AD380004 */  sw         $t8, 0x4($t1)
    /* 3942C 8003882C 8C820000 */  lw         $v0, 0x0($a0)
    /* 39430 80038830 3C19E700 */  lui        $t9, (0xE7000000 >> 16)
    /* 39434 80038834 244F0008 */  addiu      $t7, $v0, 0x8
    /* 39438 80038838 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 3943C 8003883C AC400004 */  sw         $zero, 0x4($v0)
    /* 39440 80038840 AC590000 */  sw         $t9, 0x0($v0)
    /* 39444 80038844 8C820000 */  lw         $v0, 0x0($a0)
    /* 39448 80038848 3C180008 */  lui        $t8, (0x80200 >> 16)
    /* 3944C 8003884C 37180200 */  ori        $t8, $t8, (0x80200 & 0xFFFF)
    /* 39450 80038850 244E0008 */  addiu      $t6, $v0, 0x8
    /* 39454 80038854 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 39458 80038858 AC580004 */  sw         $t8, 0x4($v0)
    /* 3945C 8003885C AC4A0000 */  sw         $t2, 0x0($v0)
    /* 39460 80038860 8C820000 */  lw         $v0, 0x0($a0)
    /* 39464 80038864 3C19F200 */  lui        $t9, (0xF2000000 >> 16)
    /* 39468 80038868 244F0008 */  addiu      $t7, $v0, 0x8
    /* 3946C 8003886C AC8F0000 */  sw         $t7, 0x0($a0)
    /* 39470 80038870 AC4C0004 */  sw         $t4, 0x4($v0)
    /* 39474 80038874 AC590000 */  sw         $t9, 0x0($v0)
    /* 39478 80038878 10000081 */  b          .L80038A80
    /* 3947C 8003887C 8FAF0068 */   lw        $t7, 0x68($sp)
  .L80038880:
    /* 39480 80038880 24010005 */  addiu      $at, $zero, 0x5
    /* 39484 80038884 15C10041 */  bne        $t6, $at, .L8003898C
    /* 39488 80038888 24E8FFFF */   addiu     $t0, $a3, -0x1
    /* 3948C 8003888C 8C820000 */  lw         $v0, 0x0($a0)
    /* 39490 80038890 3C0FFD70 */  lui        $t7, (0xFD700000 >> 16)
    /* 39494 80038894 02D7C821 */  addu       $t9, $s6, $s7
    /* 39498 80038898 24580008 */  addiu      $t8, $v0, 0x8
    /* 3949C 8003889C AC980000 */  sw         $t8, 0x0($a0)
    /* 394A0 800388A0 AC590004 */  sw         $t9, 0x4($v0)
    /* 394A4 800388A4 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 394A8 800388A8 8C820000 */  lw         $v0, 0x0($a0)
    /* 394AC 800388AC 3C18F570 */  lui        $t8, (0xF5700000 >> 16)
    /* 394B0 800388B0 24E90001 */  addiu      $t1, $a3, 0x1
    /* 394B4 800388B4 244E0008 */  addiu      $t6, $v0, 0x8
    /* 394B8 800388B8 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 394BC 800388BC AC5E0004 */  sw         $fp, 0x4($v0)
    /* 394C0 800388C0 AC580000 */  sw         $t8, 0x0($v0)
    /* 394C4 800388C4 8C820000 */  lw         $v0, 0x0($a0)
    /* 394C8 800388C8 3C19E600 */  lui        $t9, (0xE6000000 >> 16)
    /* 394CC 800388CC 3C18F300 */  lui        $t8, (0xF3000000 >> 16)
    /* 394D0 800388D0 244F0008 */  addiu      $t7, $v0, 0x8
    /* 394D4 800388D4 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 394D8 800388D8 AC400004 */  sw         $zero, 0x4($v0)
    /* 394DC 800388DC AC590000 */  sw         $t9, 0x0($v0)
    /* 394E0 800388E0 8C880000 */  lw         $t0, 0x0($a0)
    /* 394E4 800388E4 26AA0007 */  addiu      $t2, $s5, 0x7
    /* 394E8 800388E8 000AC8C3 */  sra        $t9, $t2, 3
    /* 394EC 800388EC 250E0008 */  addiu      $t6, $t0, 0x8
    /* 394F0 800388F0 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 394F4 800388F4 332E01FF */  andi       $t6, $t9, 0x1FF
    /* 394F8 800388F8 AD180000 */  sw         $t8, 0x0($t0)
    /* 394FC 800388FC 000EC240 */  sll        $t8, $t6, 9
    /* 39500 80038900 00097843 */  sra        $t7, $t1, 1
    /* 39504 80038904 3C01F568 */  lui        $at, (0xF5680000 >> 16)
    /* 39508 80038908 03015025 */  or         $t2, $t8, $at
    /* 3950C 8003890C 25E9FFFF */  addiu      $t1, $t7, -0x1
    /* 39510 80038910 292107FF */  slti       $at, $t1, 0x7FF
    /* 39514 80038914 10200003 */  beqz       $at, .L80038924
    /* 39518 80038918 240307FF */   addiu     $v1, $zero, 0x7FF
    /* 3951C 8003891C 10000001 */  b          .L80038924
    /* 39520 80038920 01201825 */   or        $v1, $t1, $zero
  .L80038924:
    /* 39524 80038924 30790FFF */  andi       $t9, $v1, 0xFFF
    /* 39528 80038928 00197300 */  sll        $t6, $t9, 12
    /* 3952C 8003892C 3C010700 */  lui        $at, (0x7000000 >> 16)
    /* 39530 80038930 01C1C025 */  or         $t8, $t6, $at
    /* 39534 80038934 AD180004 */  sw         $t8, 0x4($t0)
    /* 39538 80038938 8C820000 */  lw         $v0, 0x0($a0)
    /* 3953C 8003893C 3C19E700 */  lui        $t9, (0xE7000000 >> 16)
    /* 39540 80038940 244F0008 */  addiu      $t7, $v0, 0x8
    /* 39544 80038944 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 39548 80038948 AC400004 */  sw         $zero, 0x4($v0)
    /* 3954C 8003894C AC590000 */  sw         $t9, 0x0($v0)
    /* 39550 80038950 8C820000 */  lw         $v0, 0x0($a0)
    /* 39554 80038954 3C180008 */  lui        $t8, (0x80200 >> 16)
    /* 39558 80038958 37180200 */  ori        $t8, $t8, (0x80200 & 0xFFFF)
    /* 3955C 8003895C 244E0008 */  addiu      $t6, $v0, 0x8
    /* 39560 80038960 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 39564 80038964 AC580004 */  sw         $t8, 0x4($v0)
    /* 39568 80038968 AC4A0000 */  sw         $t2, 0x0($v0)
    /* 3956C 8003896C 8C820000 */  lw         $v0, 0x0($a0)
    /* 39570 80038970 3C19F200 */  lui        $t9, (0xF2000000 >> 16)
    /* 39574 80038974 244F0008 */  addiu      $t7, $v0, 0x8
    /* 39578 80038978 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 3957C 8003897C AC4C0004 */  sw         $t4, 0x4($v0)
    /* 39580 80038980 AC590000 */  sw         $t9, 0x0($v0)
    /* 39584 80038984 1000003E */  b          .L80038A80
    /* 39588 80038988 8FAF0068 */   lw        $t7, 0x68($sp)
  .L8003898C:
    /* 3958C 8003898C 8C820000 */  lw         $v0, 0x0($a0)
    /* 39590 80038990 3C18FD18 */  lui        $t8, (0xFD180000 >> 16)
    /* 39594 80038994 02D77821 */  addu       $t7, $s6, $s7
    /* 39598 80038998 244E0008 */  addiu      $t6, $v0, 0x8
    /* 3959C 8003899C AC8E0000 */  sw         $t6, 0x0($a0)
    /* 395A0 800389A0 AC4F0004 */  sw         $t7, 0x4($v0)
    /* 395A4 800389A4 AC580000 */  sw         $t8, 0x0($v0)
    /* 395A8 800389A8 8C820000 */  lw         $v0, 0x0($a0)
    /* 395AC 800389AC 3C0EF518 */  lui        $t6, (0xF5180000 >> 16)
    /* 395B0 800389B0 00155040 */  sll        $t2, $s5, 1
    /* 395B4 800389B4 24590008 */  addiu      $t9, $v0, 0x8
    /* 395B8 800389B8 AC990000 */  sw         $t9, 0x0($a0)
    /* 395BC 800389BC AC5E0004 */  sw         $fp, 0x4($v0)
    /* 395C0 800389C0 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 395C4 800389C4 8C820000 */  lw         $v0, 0x0($a0)
    /* 395C8 800389C8 3C0FE600 */  lui        $t7, (0xE6000000 >> 16)
    /* 395CC 800389CC 3C0EF300 */  lui        $t6, (0xF3000000 >> 16)
    /* 395D0 800389D0 24580008 */  addiu      $t8, $v0, 0x8
    /* 395D4 800389D4 AC980000 */  sw         $t8, 0x0($a0)
    /* 395D8 800389D8 AC400004 */  sw         $zero, 0x4($v0)
    /* 395DC 800389DC AC4F0000 */  sw         $t7, 0x0($v0)
    /* 395E0 800389E0 8C890000 */  lw         $t1, 0x0($a0)
    /* 395E4 800389E4 254A0007 */  addiu      $t2, $t2, 0x7
    /* 395E8 800389E8 000AC0C3 */  sra        $t8, $t2, 3
    /* 395EC 800389EC 25390008 */  addiu      $t9, $t1, 0x8
    /* 395F0 800389F0 AC990000 */  sw         $t9, 0x0($a0)
    /* 395F4 800389F4 330F01FF */  andi       $t7, $t8, 0x1FF
    /* 395F8 800389F8 000FCA40 */  sll        $t9, $t7, 9
    /* 395FC 800389FC 3C01F518 */  lui        $at, (0xF5180000 >> 16)
    /* 39600 80038A00 03215025 */  or         $t2, $t9, $at
    /* 39604 80038A04 290107FF */  slti       $at, $t0, 0x7FF
    /* 39608 80038A08 10200003 */  beqz       $at, .L80038A18
    /* 3960C 80038A0C AD2E0000 */   sw        $t6, 0x0($t1)
    /* 39610 80038A10 10000002 */  b          .L80038A1C
    /* 39614 80038A14 01001825 */   or        $v1, $t0, $zero
  .L80038A18:
    /* 39618 80038A18 240307FF */  addiu      $v1, $zero, 0x7FF
  .L80038A1C:
    /* 3961C 80038A1C 30780FFF */  andi       $t8, $v1, 0xFFF
    /* 39620 80038A20 00187B00 */  sll        $t7, $t8, 12
    /* 39624 80038A24 3C010700 */  lui        $at, (0x7000000 >> 16)
    /* 39628 80038A28 01E1C825 */  or         $t9, $t7, $at
    /* 3962C 80038A2C AD390004 */  sw         $t9, 0x4($t1)
    /* 39630 80038A30 8C820000 */  lw         $v0, 0x0($a0)
    /* 39634 80038A34 3C18E700 */  lui        $t8, (0xE7000000 >> 16)
    /* 39638 80038A38 244E0008 */  addiu      $t6, $v0, 0x8
    /* 3963C 80038A3C AC8E0000 */  sw         $t6, 0x0($a0)
    /* 39640 80038A40 AC400004 */  sw         $zero, 0x4($v0)
    /* 39644 80038A44 AC580000 */  sw         $t8, 0x0($v0)
    /* 39648 80038A48 8C820000 */  lw         $v0, 0x0($a0)
    /* 3964C 80038A4C 3C190008 */  lui        $t9, (0x80200 >> 16)
    /* 39650 80038A50 37390200 */  ori        $t9, $t9, (0x80200 & 0xFFFF)
    /* 39654 80038A54 244F0008 */  addiu      $t7, $v0, 0x8
    /* 39658 80038A58 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 3965C 80038A5C AC590004 */  sw         $t9, 0x4($v0)
    /* 39660 80038A60 AC4A0000 */  sw         $t2, 0x0($v0)
    /* 39664 80038A64 8C820000 */  lw         $v0, 0x0($a0)
    /* 39668 80038A68 3C18F200 */  lui        $t8, (0xF2000000 >> 16)
    /* 3966C 80038A6C 244E0008 */  addiu      $t6, $v0, 0x8
    /* 39670 80038A70 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 39674 80038A74 AC4C0004 */  sw         $t4, 0x4($v0)
    /* 39678 80038A78 AC580000 */  sw         $t8, 0x0($v0)
    /* 3967C 80038A7C 8FAF0068 */  lw         $t7, 0x68($sp)
  .L80038A80:
    /* 39680 80038A80 8FA20128 */  lw         $v0, 0x128($sp)
    /* 39684 80038A84 11E00025 */  beqz       $t7, .L80038B1C
    /* 39688 80038A88 00000000 */   nop
    /* 3968C 80038A8C 8C820000 */  lw         $v0, 0x0($a0)
    /* 39690 80038A90 24590008 */  addiu      $t9, $v0, 0x8
    /* 39694 80038A94 AC990000 */  sw         $t9, 0x0($a0)
    /* 39698 80038A98 8FB80158 */  lw         $t8, 0x158($sp)
    /* 3969C 80038A9C 8FAE015C */  lw         $t6, 0x15C($sp)
    /* 396A0 80038AA0 03157821 */  addu       $t7, $t8, $s5
    /* 396A4 80038AA4 000FC880 */  sll        $t9, $t7, 2
    /* 396A8 80038AA8 01CB1821 */  addu       $v1, $t6, $t3
    /* 396AC 80038AAC 332E0FFF */  andi       $t6, $t9, 0xFFF
    /* 396B0 80038AB0 000EC300 */  sll        $t8, $t6, 12
    /* 396B4 80038AB4 006DC821 */  addu       $t9, $v1, $t5
    /* 396B8 80038AB8 272EFFFF */  addiu      $t6, $t9, -0x1
    /* 396BC 80038ABC 03107825 */  or         $t7, $t8, $s0
    /* 396C0 80038AC0 000EC080 */  sll        $t8, $t6, 2
    /* 396C4 80038AC4 33190FFF */  andi       $t9, $t8, 0xFFF
    /* 396C8 80038AC8 01F97025 */  or         $t6, $t7, $t9
    /* 396CC 80038ACC 0003C080 */  sll        $t8, $v1, 2
    /* 396D0 80038AD0 330F0FFF */  andi       $t7, $t8, 0xFFF
    /* 396D4 80038AD4 03EFC825 */  or         $t9, $ra, $t7
    /* 396D8 80038AD8 AC590004 */  sw         $t9, 0x4($v0)
    /* 396DC 80038ADC AC4E0000 */  sw         $t6, 0x0($v0)
    /* 396E0 80038AE0 8C820000 */  lw         $v0, 0x0($a0)
    /* 396E4 80038AE4 244E0008 */  addiu      $t6, $v0, 0x8
    /* 396E8 80038AE8 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 396EC 80038AEC AC400004 */  sw         $zero, 0x4($v0)
    /* 396F0 80038AF0 AC510000 */  sw         $s1, 0x0($v0)
    /* 396F4 80038AF4 8C820000 */  lw         $v0, 0x0($a0)
    /* 396F8 80038AF8 3C0F1000 */  lui        $t7, (0x10000400 >> 16)
    /* 396FC 80038AFC 35EF0400 */  ori        $t7, $t7, (0x10000400 & 0xFFFF)
    /* 39700 80038B00 24580008 */  addiu      $t8, $v0, 0x8
    /* 39704 80038B04 AC980000 */  sw         $t8, 0x0($a0)
    /* 39708 80038B08 AC4F0004 */  sw         $t7, 0x4($v0)
    /* 3970C 80038B0C AC520000 */  sw         $s2, 0x0($v0)
    /* 39710 80038B10 8E790000 */  lw         $t9, 0x0($s3)
    /* 39714 80038B14 10000098 */  b          .L80038D78
    /* 39718 80038B18 A3340028 */   sb        $s4, 0x28($t9)
  .L80038B1C:
    /* 3971C 80038B1C 10400027 */  beqz       $v0, .L80038BBC
    /* 39720 80038B20 8FAE012C */   lw        $t6, 0x12C($sp)
    /* 39724 80038B24 51C00026 */  beql       $t6, $zero, .L80038BC0
    /* 39728 80038B28 8FAF012C */   lw        $t7, 0x12C($sp)
    /* 3972C 80038B2C 8C820000 */  lw         $v0, 0x0($a0)
    /* 39730 80038B30 24580008 */  addiu      $t8, $v0, 0x8
    /* 39734 80038B34 AC980000 */  sw         $t8, 0x0($a0)
    /* 39738 80038B38 8FAE0148 */  lw         $t6, 0x148($sp)
    /* 3973C 80038B3C 8FB90158 */  lw         $t9, 0x158($sp)
    /* 39740 80038B40 8FAF015C */  lw         $t7, 0x15C($sp)
    /* 39744 80038B44 032EC021 */  addu       $t8, $t9, $t6
    /* 39748 80038B48 01EB1821 */  addu       $v1, $t7, $t3
    /* 3974C 80038B4C 00187880 */  sll        $t7, $t8, 2
    /* 39750 80038B50 31F90FFF */  andi       $t9, $t7, 0xFFF
    /* 39754 80038B54 00197300 */  sll        $t6, $t9, 12
    /* 39758 80038B58 006D7821 */  addu       $t7, $v1, $t5
    /* 3975C 80038B5C 000FC880 */  sll        $t9, $t7, 2
    /* 39760 80038B60 01D0C025 */  or         $t8, $t6, $s0
    /* 39764 80038B64 332E0FFF */  andi       $t6, $t9, 0xFFF
    /* 39768 80038B68 030E7825 */  or         $t7, $t8, $t6
    /* 3976C 80038B6C 0003C880 */  sll        $t9, $v1, 2
    /* 39770 80038B70 33380FFF */  andi       $t8, $t9, 0xFFF
    /* 39774 80038B74 03F87025 */  or         $t6, $ra, $t8
    /* 39778 80038B78 AC4E0004 */  sw         $t6, 0x4($v0)
    /* 3977C 80038B7C AC4F0000 */  sw         $t7, 0x0($v0)
    /* 39780 80038B80 8C820000 */  lw         $v0, 0x0($a0)
    /* 39784 80038B84 244F0008 */  addiu      $t7, $v0, 0x8
    /* 39788 80038B88 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 3978C 80038B8C AC400004 */  sw         $zero, 0x4($v0)
    /* 39790 80038B90 AC510000 */  sw         $s1, 0x0($v0)
    /* 39794 80038B94 8C820000 */  lw         $v0, 0x0($a0)
    /* 39798 80038B98 3C1804FF */  lui        $t8, (0x4FF04FF >> 16)
    /* 3979C 80038B9C 371804FF */  ori        $t8, $t8, (0x4FF04FF & 0xFFFF)
    /* 397A0 80038BA0 24590008 */  addiu      $t9, $v0, 0x8
    /* 397A4 80038BA4 AC990000 */  sw         $t9, 0x0($a0)
    /* 397A8 80038BA8 AC580004 */  sw         $t8, 0x4($v0)
    /* 397AC 80038BAC AC520000 */  sw         $s2, 0x0($v0)
    /* 397B0 80038BB0 8E6E0000 */  lw         $t6, 0x0($s3)
    /* 397B4 80038BB4 10000070 */  b          .L80038D78
    /* 397B8 80038BB8 A1D40028 */   sb        $s4, 0x28($t6)
  .L80038BBC:
    /* 397BC 80038BBC 8FAF012C */  lw         $t7, 0x12C($sp)
  .L80038BC0:
    /* 397C0 80038BC0 11E00025 */  beqz       $t7, .L80038C58
    /* 397C4 80038BC4 00000000 */   nop
    /* 397C8 80038BC8 8C820000 */  lw         $v0, 0x0($a0)
    /* 397CC 80038BCC 24590008 */  addiu      $t9, $v0, 0x8
    /* 397D0 80038BD0 AC990000 */  sw         $t9, 0x0($a0)
    /* 397D4 80038BD4 8FAF0148 */  lw         $t7, 0x148($sp)
    /* 397D8 80038BD8 8FAE0158 */  lw         $t6, 0x158($sp)
    /* 397DC 80038BDC 8FB8015C */  lw         $t8, 0x15C($sp)
    /* 397E0 80038BE0 01CFC821 */  addu       $t9, $t6, $t7
    /* 397E4 80038BE4 030B1821 */  addu       $v1, $t8, $t3
    /* 397E8 80038BE8 0019C080 */  sll        $t8, $t9, 2
    /* 397EC 80038BEC 330E0FFF */  andi       $t6, $t8, 0xFFF
    /* 397F0 80038BF0 000E7B00 */  sll        $t7, $t6, 12
    /* 397F4 80038BF4 006DC021 */  addu       $t8, $v1, $t5
    /* 397F8 80038BF8 00187080 */  sll        $t6, $t8, 2
    /* 397FC 80038BFC 01F0C825 */  or         $t9, $t7, $s0
    /* 39800 80038C00 31CF0FFF */  andi       $t7, $t6, 0xFFF
    /* 39804 80038C04 032FC025 */  or         $t8, $t9, $t7
    /* 39808 80038C08 00037080 */  sll        $t6, $v1, 2
    /* 3980C 80038C0C 31D90FFF */  andi       $t9, $t6, 0xFFF
    /* 39810 80038C10 03F97825 */  or         $t7, $ra, $t9
    /* 39814 80038C14 AC4F0004 */  sw         $t7, 0x4($v0)
    /* 39818 80038C18 AC580000 */  sw         $t8, 0x0($v0)
    /* 3981C 80038C1C 8C820000 */  lw         $v0, 0x0($a0)
    /* 39820 80038C20 24580008 */  addiu      $t8, $v0, 0x8
    /* 39824 80038C24 AC980000 */  sw         $t8, 0x0($a0)
    /* 39828 80038C28 AC400004 */  sw         $zero, 0x4($v0)
    /* 3982C 80038C2C AC510000 */  sw         $s1, 0x0($v0)
    /* 39830 80038C30 8C820000 */  lw         $v0, 0x0($a0)
    /* 39834 80038C34 3C1904FF */  lui        $t9, (0x4FF0400 >> 16)
    /* 39838 80038C38 37390400 */  ori        $t9, $t9, (0x4FF0400 & 0xFFFF)
    /* 3983C 80038C3C 244E0008 */  addiu      $t6, $v0, 0x8
    /* 39840 80038C40 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 39844 80038C44 AC590004 */  sw         $t9, 0x4($v0)
    /* 39848 80038C48 AC520000 */  sw         $s2, 0x0($v0)
    /* 3984C 80038C4C 8E6F0000 */  lw         $t7, 0x0($s3)
    /* 39850 80038C50 10000049 */  b          .L80038D78
    /* 39854 80038C54 A1F40028 */   sb        $s4, 0x28($t7)
  .L80038C58:
    /* 39858 80038C58 50400026 */  beql       $v0, $zero, .L80038CF4
    /* 3985C 80038C5C 8C820000 */   lw        $v0, 0x0($a0)
    /* 39860 80038C60 8C820000 */  lw         $v0, 0x0($a0)
    /* 39864 80038C64 24580008 */  addiu      $t8, $v0, 0x8
    /* 39868 80038C68 AC980000 */  sw         $t8, 0x0($a0)
    /* 3986C 80038C6C 8FAF0148 */  lw         $t7, 0x148($sp)
    /* 39870 80038C70 8FB90158 */  lw         $t9, 0x158($sp)
    /* 39874 80038C74 8FAE015C */  lw         $t6, 0x15C($sp)
    /* 39878 80038C78 032FC021 */  addu       $t8, $t9, $t7
    /* 3987C 80038C7C 01CB1821 */  addu       $v1, $t6, $t3
    /* 39880 80038C80 00187080 */  sll        $t6, $t8, 2
    /* 39884 80038C84 31D90FFF */  andi       $t9, $t6, 0xFFF
    /* 39888 80038C88 00197B00 */  sll        $t7, $t9, 12
    /* 3988C 80038C8C 006D7021 */  addu       $t6, $v1, $t5
    /* 39890 80038C90 000EC880 */  sll        $t9, $t6, 2
    /* 39894 80038C94 01F0C025 */  or         $t8, $t7, $s0
    /* 39898 80038C98 332F0FFF */  andi       $t7, $t9, 0xFFF
    /* 3989C 80038C9C 030F7025 */  or         $t6, $t8, $t7
    /* 398A0 80038CA0 0003C880 */  sll        $t9, $v1, 2
    /* 398A4 80038CA4 33380FFF */  andi       $t8, $t9, 0xFFF
    /* 398A8 80038CA8 03F87825 */  or         $t7, $ra, $t8
    /* 398AC 80038CAC AC4F0004 */  sw         $t7, 0x4($v0)
    /* 398B0 80038CB0 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 398B4 80038CB4 8C820000 */  lw         $v0, 0x0($a0)
    /* 398B8 80038CB8 244E0008 */  addiu      $t6, $v0, 0x8
    /* 398BC 80038CBC AC8E0000 */  sw         $t6, 0x0($a0)
    /* 398C0 80038CC0 AC400004 */  sw         $zero, 0x4($v0)
    /* 398C4 80038CC4 AC510000 */  sw         $s1, 0x0($v0)
    /* 398C8 80038CC8 8C820000 */  lw         $v0, 0x0($a0)
    /* 398CC 80038CCC 3C180400 */  lui        $t8, (0x4000400 >> 16)
    /* 398D0 80038CD0 37180400 */  ori        $t8, $t8, (0x4000400 & 0xFFFF)
    /* 398D4 80038CD4 24590008 */  addiu      $t9, $v0, 0x8
    /* 398D8 80038CD8 AC990000 */  sw         $t9, 0x0($a0)
    /* 398DC 80038CDC AC580004 */  sw         $t8, 0x4($v0)
    /* 398E0 80038CE0 AC520000 */  sw         $s2, 0x0($v0)
    /* 398E4 80038CE4 8E6F0000 */  lw         $t7, 0x0($s3)
    /* 398E8 80038CE8 10000023 */  b          .L80038D78
    /* 398EC 80038CEC A1F40028 */   sb        $s4, 0x28($t7)
    /* 398F0 80038CF0 8C820000 */  lw         $v0, 0x0($a0)
  .L80038CF4:
    /* 398F4 80038CF4 244E0008 */  addiu      $t6, $v0, 0x8
    /* 398F8 80038CF8 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 398FC 80038CFC 8FB80158 */  lw         $t8, 0x158($sp)
    /* 39900 80038D00 8FB9015C */  lw         $t9, 0x15C($sp)
    /* 39904 80038D04 03157821 */  addu       $t7, $t8, $s5
    /* 39908 80038D08 000F7080 */  sll        $t6, $t7, 2
    /* 3990C 80038D0C 032B1821 */  addu       $v1, $t9, $t3
    /* 39910 80038D10 31D90FFF */  andi       $t9, $t6, 0xFFF
    /* 39914 80038D14 0019C300 */  sll        $t8, $t9, 12
    /* 39918 80038D18 006D7021 */  addu       $t6, $v1, $t5
    /* 3991C 80038D1C 000EC880 */  sll        $t9, $t6, 2
    /* 39920 80038D20 03107825 */  or         $t7, $t8, $s0
    /* 39924 80038D24 33380FFF */  andi       $t8, $t9, 0xFFF
    /* 39928 80038D28 01F87025 */  or         $t6, $t7, $t8
    /* 3992C 80038D2C 0003C880 */  sll        $t9, $v1, 2
    /* 39930 80038D30 332F0FFF */  andi       $t7, $t9, 0xFFF
    /* 39934 80038D34 03EFC025 */  or         $t8, $ra, $t7
    /* 39938 80038D38 AC580004 */  sw         $t8, 0x4($v0)
    /* 3993C 80038D3C AC4E0000 */  sw         $t6, 0x0($v0)
    /* 39940 80038D40 8C820000 */  lw         $v0, 0x0($a0)
    /* 39944 80038D44 244E0008 */  addiu      $t6, $v0, 0x8
    /* 39948 80038D48 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 3994C 80038D4C AC400004 */  sw         $zero, 0x4($v0)
    /* 39950 80038D50 AC510000 */  sw         $s1, 0x0($v0)
    /* 39954 80038D54 8C820000 */  lw         $v0, 0x0($a0)
    /* 39958 80038D58 3C0F0400 */  lui        $t7, (0x4000400 >> 16)
    /* 3995C 80038D5C 35EF0400 */  ori        $t7, $t7, (0x4000400 & 0xFFFF)
    /* 39960 80038D60 24590008 */  addiu      $t9, $v0, 0x8
    /* 39964 80038D64 AC990000 */  sw         $t9, 0x0($a0)
    /* 39968 80038D68 AC4F0004 */  sw         $t7, 0x4($v0)
    /* 3996C 80038D6C AC520000 */  sw         $s2, 0x0($v0)
    /* 39970 80038D70 8E780000 */  lw         $t8, 0x0($s3)
    /* 39974 80038D74 A3140028 */  sb         $s4, 0x28($t8)
  .L80038D78:
    /* 39978 80038D78 8FB90164 */  lw         $t9, 0x164($sp)
    /* 3997C 80038D7C 8FAE004C */  lw         $t6, 0x4C($sp)
    /* 39980 80038D80 016D5821 */  addu       $t3, $t3, $t5
    /* 39984 80038D84 0179082A */  slt        $at, $t3, $t9
    /* 39988 80038D88 1420FE68 */  bnez       $at, .L8003872C
    /* 3998C 80038D8C 02CEB021 */   addu      $s6, $s6, $t6
  .L80038D90:
    /* 39990 80038D90 8FBF0044 */  lw         $ra, 0x44($sp)
    /* 39994 80038D94 8FB00020 */  lw         $s0, 0x20($sp)
    /* 39998 80038D98 8FB10024 */  lw         $s1, 0x24($sp)
    /* 3999C 80038D9C 8FB20028 */  lw         $s2, 0x28($sp)
    /* 399A0 80038DA0 8FB3002C */  lw         $s3, 0x2C($sp)
    /* 399A4 80038DA4 8FB40030 */  lw         $s4, 0x30($sp)
    /* 399A8 80038DA8 8FB50034 */  lw         $s5, 0x34($sp)
    /* 399AC 80038DAC 8FB60038 */  lw         $s6, 0x38($sp)
    /* 399B0 80038DB0 8FB7003C */  lw         $s7, 0x3C($sp)
    /* 399B4 80038DB4 8FBE0040 */  lw         $fp, 0x40($sp)
    /* 399B8 80038DB8 03E00008 */  jr         $ra
    /* 399BC 80038DBC 27BD0150 */   addiu     $sp, $sp, 0x150
endlabel texDrawRectPart

/* Draws a full-screen picture (320 x 240) in strips of six lines. */
glabel rcpDrawBackdrop
    /* 399C0 80038DC0 27BDFFA8 */  addiu      $sp, $sp, -0x58
    /* 399C4 80038DC4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 399C8 80038DC8 00808025 */  or         $s0, $a0, $zero
    /* 399CC 80038DCC AFBF003C */  sw         $ra, 0x3C($sp)
    /* 399D0 80038DD0 AFBE0038 */  sw         $fp, 0x38($sp)
    /* 399D4 80038DD4 AFB70034 */  sw         $s7, 0x34($sp)
    /* 399D8 80038DD8 AFB60030 */  sw         $s6, 0x30($sp)
    /* 399DC 80038DDC AFB5002C */  sw         $s5, 0x2C($sp)
    /* 399E0 80038DE0 AFB40028 */  sw         $s4, 0x28($sp)
    /* 399E4 80038DE4 AFB30024 */  sw         $s3, 0x24($sp)
    /* 399E8 80038DE8 AFB20020 */  sw         $s2, 0x20($sp)
    /* 399EC 80038DEC AFB1001C */  sw         $s1, 0x1C($sp)
    /* 399F0 80038DF0 240E00F0 */  addiu      $t6, $zero, 0xF0
    /* 399F4 80038DF4 0C01774F */  jal        viGetPausePicture
    /* 399F8 80038DF8 AFAE0048 */   sw        $t6, 0x48($sp)
    /* 399FC 80038DFC 00406025 */  or         $t4, $v0, $zero
    /* 39A00 80038E00 240A0006 */  addiu      $t2, $zero, 0x6
    /* 39A04 80038E04 8E030000 */  lw         $v1, 0x0($s0)
    /* 39A08 80038E08 3C0FD900 */  lui        $t7, (0xD9000000 >> 16)
    /* 39A0C 80038E0C 02002025 */  or         $a0, $s0, $zero
    /* 39A10 80038E10 AC6F0000 */  sw         $t7, 0x0($v1)
    /* 39A14 80038E14 AC600004 */  sw         $zero, 0x4($v1)
    /* 39A18 80038E18 AFAA0044 */  sw         $t2, 0x44($sp)
    /* 39A1C 80038E1C 0C010484 */  jal        dlSetGeometryMode
    /* 39A20 80038E20 AFAC0054 */   sw        $t4, 0x54($sp)
    /* 39A24 80038E24 8E020000 */  lw         $v0, 0x0($s0)
    /* 39A28 80038E28 3C18FCFF */  lui        $t8, (0xFCFFFFFF >> 16)
    /* 39A2C 80038E2C 3C19FFFC */  lui        $t9, (0xFFFCF279 >> 16)
    /* 39A30 80038E30 3739F279 */  ori        $t9, $t9, (0xFFFCF279 & 0xFFFF)
    /* 39A34 80038E34 3718FFFF */  ori        $t8, $t8, (0xFCFFFFFF & 0xFFFF)
    /* 39A38 80038E38 AC580000 */  sw         $t8, 0x0($v0)
    /* 39A3C 80038E3C AC590004 */  sw         $t9, 0x4($v0)
    /* 39A40 80038E40 0C010410 */  jal        dlSetCombine
    /* 39A44 80038E44 02002025 */   or        $a0, $s0, $zero
    /* 39A48 80038E48 8E020000 */  lw         $v0, 0x0($s0)
    /* 39A4C 80038E4C 3C0EEF20 */  lui        $t6, (0xEF200CC0 >> 16)
    /* 39A50 80038E50 35CE0CC0 */  ori        $t6, $t6, (0xEF200CC0 & 0xFFFF)
    /* 39A54 80038E54 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 39A58 80038E58 AC400004 */  sw         $zero, 0x4($v0)
    /* 39A5C 80038E5C 0C010446 */  jal        dlSetOtherMode
    /* 39A60 80038E60 02002025 */   or        $a0, $s0, $zero
    /* 39A64 80038E64 3C150708 */  lui        $s5, (0x7080200 >> 16)
    /* 39A68 80038E68 8FAA0044 */  lw         $t2, 0x44($sp)
    /* 39A6C 80038E6C 8FAC0054 */  lw         $t4, 0x54($sp)
    /* 39A70 80038E70 00004025 */  or         $t0, $zero, $zero
    /* 39A74 80038E74 36B50200 */  ori        $s5, $s5, (0x7080200 & 0xFFFF)
    /* 39A78 80038E78 3C1E0700 */  lui        $fp, (0x7000000 >> 16)
    /* 39A7C 80038E7C 3C17F300 */  lui        $s7, (0xF3000000 >> 16)
    /* 39A80 80038E80 3C16E600 */  lui        $s6, (0xE6000000 >> 16)
    /* 39A84 80038E84 3C14F510 */  lui        $s4, (0xF5100000 >> 16)
    /* 39A88 80038E88 3C138000 */  lui        $s3, (0x80000000 >> 16)
    /* 39A8C 80038E8C 3C12FD10 */  lui        $s2, (0xFD100000 >> 16)
    /* 39A90 80038E90 241100F0 */  addiu      $s1, $zero, 0xF0
    /* 39A94 80038E94 02281023 */  subu       $v0, $s1, $t0
  .L80038E98:
    /* 39A98 80038E98 004A082A */  slt        $at, $v0, $t2
    /* 39A9C 80038E9C 10200002 */  beqz       $at, .L80038EA8
    /* 39AA0 80038EA0 240907FF */   addiu     $t1, $zero, 0x7FF
    /* 39AA4 80038EA4 00405025 */  or         $t2, $v0, $zero
  .L80038EA8:
    /* 39AA8 80038EA8 8E030000 */  lw         $v1, 0x0($s0)
    /* 39AAC 80038EAC 0193C021 */  addu       $t8, $t4, $s3
    /* 39AB0 80038EB0 000A3080 */  sll        $a2, $t2, 2
    /* 39AB4 80038EB4 246F0008 */  addiu      $t7, $v1, 0x8
    /* 39AB8 80038EB8 AE0F0000 */  sw         $t7, 0x0($s0)
    /* 39ABC 80038EBC AC780004 */  sw         $t8, 0x4($v1)
    /* 39AC0 80038EC0 AC720000 */  sw         $s2, 0x0($v1)
    /* 39AC4 80038EC4 8E040000 */  lw         $a0, 0x0($s0)
    /* 39AC8 80038EC8 00CA3021 */  addu       $a2, $a2, $t2
    /* 39ACC 80038ECC 00063180 */  sll        $a2, $a2, 6
    /* 39AD0 80038ED0 24990008 */  addiu      $t9, $a0, 0x8
    /* 39AD4 80038ED4 AE190000 */  sw         $t9, 0x0($s0)
    /* 39AD8 80038ED8 AC950004 */  sw         $s5, 0x4($a0)
    /* 39ADC 80038EDC AC940000 */  sw         $s4, 0x0($a0)
    /* 39AE0 80038EE0 8E050000 */  lw         $a1, 0x0($s0)
    /* 39AE4 80038EE4 00066840 */  sll        $t5, $a2, 1
    /* 39AE8 80038EE8 255FFFFF */  addiu      $ra, $t2, -0x1
    /* 39AEC 80038EEC 24AE0008 */  addiu      $t6, $a1, 0x8
    /* 39AF0 80038EF0 AE0E0000 */  sw         $t6, 0x0($s0)
    /* 39AF4 80038EF4 ACA00004 */  sw         $zero, 0x4($a1)
    /* 39AF8 80038EF8 ACB60000 */  sw         $s6, 0x0($a1)
    /* 39AFC 80038EFC 8E020000 */  lw         $v0, 0x0($s0)
    /* 39B00 80038F00 001FC080 */  sll        $t8, $ra, 2
    /* 39B04 80038F04 3C01004F */  lui        $at, (0x4FC000 >> 16)
    /* 39B08 80038F08 3421C000 */  ori        $at, $at, (0x4FC000 & 0xFFFF)
    /* 39B0C 80038F0C 33190FFF */  andi       $t9, $t8, 0xFFF
    /* 39B10 80038F10 03217025 */  or         $t6, $t9, $at
    /* 39B14 80038F14 24C7FFFF */  addiu      $a3, $a2, -0x1
    /* 39B18 80038F18 244F0008 */  addiu      $t7, $v0, 0x8
    /* 39B1C 80038F1C AE0F0000 */  sw         $t7, 0x0($s0)
    /* 39B20 80038F20 28E107FF */  slti       $at, $a3, 0x7FF
    /* 39B24 80038F24 01C0F825 */  or         $ra, $t6, $zero
    /* 39B28 80038F28 AC570000 */  sw         $s7, 0x0($v0)
    /* 39B2C 80038F2C 10200003 */  beqz       $at, .L80038F3C
    /* 39B30 80038F30 00405825 */   or        $t3, $v0, $zero
    /* 39B34 80038F34 10000001 */  b          .L80038F3C
    /* 39B38 80038F38 00E04825 */   or        $t1, $a3, $zero
  .L80038F3C:
    /* 39B3C 80038F3C 24070050 */  addiu      $a3, $zero, 0x50
    /* 39B40 80038F40 24EF07FF */  addiu      $t7, $a3, 0x7FF
    /* 39B44 80038F44 24060050 */  addiu      $a2, $zero, 0x50
    /* 39B48 80038F48 01E6001A */  div        $zero, $t7, $a2
    /* 39B4C 80038F4C 0000C012 */  mflo       $t8
    /* 39B50 80038F50 33190FFF */  andi       $t9, $t8, 0xFFF
    /* 39B54 80038F54 14C00002 */  bnez       $a2, .L80038F60
    /* 39B58 80038F58 00000000 */   nop
    /* 39B5C 80038F5C 0007000D */  break      7
  .L80038F60:
    /* 39B60 80038F60 2401FFFF */  addiu      $at, $zero, -0x1
    /* 39B64 80038F64 14C10004 */  bne        $a2, $at, .L80038F78
    /* 39B68 80038F68 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 39B6C 80038F6C 15E10002 */  bne        $t7, $at, .L80038F78
    /* 39B70 80038F70 00000000 */   nop
    /* 39B74 80038F74 0006000D */  break      6
  .L80038F78:
    /* 39B78 80038F78 312F0FFF */  andi       $t7, $t1, 0xFFF
    /* 39B7C 80038F7C 000FC300 */  sll        $t8, $t7, 12
    /* 39B80 80038F80 033E7025 */  or         $t6, $t9, $fp
    /* 39B84 80038F84 01D8C825 */  or         $t9, $t6, $t8
    /* 39B88 80038F88 AD790004 */  sw         $t9, 0x4($t3)
    /* 39B8C 80038F8C 8E020000 */  lw         $v0, 0x0($s0)
    /* 39B90 80038F90 3C0EE700 */  lui        $t6, (0xE7000000 >> 16)
    /* 39B94 80038F94 3C19F510 */  lui        $t9, (0xF510A000 >> 16)
    /* 39B98 80038F98 244F0008 */  addiu      $t7, $v0, 0x8
    /* 39B9C 80038F9C AE0F0000 */  sw         $t7, 0x0($s0)
    /* 39BA0 80038FA0 AC400004 */  sw         $zero, 0x4($v0)
    /* 39BA4 80038FA4 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 39BA8 80038FA8 8E020000 */  lw         $v0, 0x0($s0)
    /* 39BAC 80038FAC 3C0F0008 */  lui        $t7, (0x80200 >> 16)
    /* 39BB0 80038FB0 35EF0200 */  ori        $t7, $t7, (0x80200 & 0xFFFF)
    /* 39BB4 80038FB4 24580008 */  addiu      $t8, $v0, 0x8
    /* 39BB8 80038FB8 AE180000 */  sw         $t8, 0x0($s0)
    /* 39BBC 80038FBC 3739A000 */  ori        $t9, $t9, (0xF510A000 & 0xFFFF)
    /* 39BC0 80038FC0 AC590000 */  sw         $t9, 0x0($v0)
    /* 39BC4 80038FC4 AC4F0004 */  sw         $t7, 0x4($v0)
    /* 39BC8 80038FC8 8E020000 */  lw         $v0, 0x0($s0)
    /* 39BCC 80038FCC 3C18F200 */  lui        $t8, (0xF2000000 >> 16)
    /* 39BD0 80038FD0 010A3021 */  addu       $a2, $t0, $t2
    /* 39BD4 80038FD4 244E0008 */  addiu      $t6, $v0, 0x8
    /* 39BD8 80038FD8 AE0E0000 */  sw         $t6, 0x0($s0)
    /* 39BDC 80038FDC AC5F0004 */  sw         $ra, 0x4($v0)
    /* 39BE0 80038FE0 AC580000 */  sw         $t8, 0x0($v0)
    /* 39BE4 80038FE4 8E020000 */  lw         $v0, 0x0($s0)
    /* 39BE8 80038FE8 24CFFFFF */  addiu      $t7, $a2, -0x1
    /* 39BEC 80038FEC 000F7080 */  sll        $t6, $t7, 2
    /* 39BF0 80038FF0 24590008 */  addiu      $t9, $v0, 0x8
    /* 39BF4 80038FF4 AE190000 */  sw         $t9, 0x0($s0)
    /* 39BF8 80038FF8 31D80FFF */  andi       $t8, $t6, 0xFFF
    /* 39BFC 80038FFC 00087880 */  sll        $t7, $t0, 2
    /* 39C00 80039000 3C01E450 */  lui        $at, (0xE4500000 >> 16)
    /* 39C04 80039004 0301C825 */  or         $t9, $t8, $at
    /* 39C08 80039008 31EE0FFF */  andi       $t6, $t7, 0xFFF
    /* 39C0C 8003900C AC4E0004 */  sw         $t6, 0x4($v0)
    /* 39C10 80039010 AC590000 */  sw         $t9, 0x0($v0)
    /* 39C14 80039014 8E020000 */  lw         $v0, 0x0($s0)
    /* 39C18 80039018 3C19E100 */  lui        $t9, (0xE1000000 >> 16)
    /* 39C1C 8003901C 3C0EF100 */  lui        $t6, (0xF1000000 >> 16)
    /* 39C20 80039020 24580008 */  addiu      $t8, $v0, 0x8
    /* 39C24 80039024 AE180000 */  sw         $t8, 0x0($s0)
    /* 39C28 80039028 AC400004 */  sw         $zero, 0x4($v0)
    /* 39C2C 8003902C AC590000 */  sw         $t9, 0x0($v0)
    /* 39C30 80039030 8E020000 */  lw         $v0, 0x0($s0)
    /* 39C34 80039034 3C181000 */  lui        $t8, (0x10000400 >> 16)
    /* 39C38 80039038 37180400 */  ori        $t8, $t8, (0x10000400 & 0xFFFF)
    /* 39C3C 8003903C 244F0008 */  addiu      $t7, $v0, 0x8
    /* 39C40 80039040 AE0F0000 */  sw         $t7, 0x0($s0)
    /* 39C44 80039044 AC580004 */  sw         $t8, 0x4($v0)
    /* 39C48 80039048 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 39C4C 8003904C 3C0F8009 */  lui        $t7, %hi(D_80092A90)
    /* 39C50 80039050 8DEF2A90 */  lw         $t7, %lo(D_80092A90)($t7)
    /* 39C54 80039054 24190001 */  addiu      $t9, $zero, 0x1
    /* 39C58 80039058 018D6021 */  addu       $t4, $t4, $t5
    /* 39C5C 8003905C A1F90028 */  sb         $t9, 0x28($t7)
    /* 39C60 80039060 8FAE0048 */  lw         $t6, 0x48($sp)
    /* 39C64 80039064 00C04025 */  or         $t0, $a2, $zero
    /* 39C68 80039068 00CE082A */  slt        $at, $a2, $t6
    /* 39C6C 8003906C 5420FF8A */  bnel       $at, $zero, .L80038E98
    /* 39C70 80039070 02281023 */   subu      $v0, $s1, $t0
    /* 39C74 80039074 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 39C78 80039078 8FB00018 */  lw         $s0, 0x18($sp)
    /* 39C7C 8003907C 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 39C80 80039080 8FB20020 */  lw         $s2, 0x20($sp)
    /* 39C84 80039084 8FB30024 */  lw         $s3, 0x24($sp)
    /* 39C88 80039088 8FB40028 */  lw         $s4, 0x28($sp)
    /* 39C8C 8003908C 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 39C90 80039090 8FB60030 */  lw         $s6, 0x30($sp)
    /* 39C94 80039094 8FB70034 */  lw         $s7, 0x34($sp)
    /* 39C98 80039098 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 39C9C 8003909C 03E00008 */  jr         $ra
    /* 39CA0 800390A0 27BD0058 */   addiu     $sp, $sp, 0x58
endlabel rcpDrawBackdrop

/* texDrawRects with scale, flipping and a choice of blend modes. */
glabel texDrawRectsScaled
    /* 39CA4 800390A4 27BDFF20 */  addiu      $sp, $sp, -0xE0
    /* 39CA8 800390A8 F7BA0038 */  sdc1       $f26, 0x38($sp)
    /* 39CAC 800390AC F7B80030 */  sdc1       $f24, 0x30($sp)
    /* 39CB0 800390B0 AFB20048 */  sw         $s2, 0x48($sp)
    /* 39CB4 800390B4 4486C000 */  mtc1       $a2, $f24
    /* 39CB8 800390B8 4487D000 */  mtc1       $a3, $f26
    /* 39CBC 800390BC 00A09025 */  or         $s2, $a1, $zero
    /* 39CC0 800390C0 AFBF0064 */  sw         $ra, 0x64($sp)
    /* 39CC4 800390C4 AFBE0060 */  sw         $fp, 0x60($sp)
    /* 39CC8 800390C8 AFB7005C */  sw         $s7, 0x5C($sp)
    /* 39CCC 800390CC AFB60058 */  sw         $s6, 0x58($sp)
    /* 39CD0 800390D0 AFB50054 */  sw         $s5, 0x54($sp)
    /* 39CD4 800390D4 AFB40050 */  sw         $s4, 0x50($sp)
    /* 39CD8 800390D8 AFB3004C */  sw         $s3, 0x4C($sp)
    /* 39CDC 800390DC AFB10044 */  sw         $s1, 0x44($sp)
    /* 39CE0 800390E0 AFB00040 */  sw         $s0, 0x40($sp)
    /* 39CE4 800390E4 F7B60028 */  sdc1       $f22, 0x28($sp)
    /* 39CE8 800390E8 F7B40020 */  sdc1       $f20, 0x20($sp)
    /* 39CEC 800390EC AFA400E0 */  sw         $a0, 0xE0($sp)
    /* 39CF0 800390F0 8FAE00E0 */  lw         $t6, 0xE0($sp)
    /* 39CF4 800390F4 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 39CF8 800390F8 0C0175B2 */  jal        viGetSize
    /* 39CFC 800390FC AFAF00A8 */   sw        $t7, 0xA8($sp)
    /* 39D00 80039100 0002C403 */  sra        $t8, $v0, 16
    /* 39D04 80039104 8FAD010C */  lw         $t5, 0x10C($sp)
    /* 39D08 80039108 3319FFFF */  andi       $t9, $t8, 0xFFFF
    /* 39D0C 8003910C 00197080 */  sll        $t6, $t9, 2
    /* 39D10 80039110 304FFFFF */  andi       $t7, $v0, 0xFFFF
    /* 39D14 80039114 000FC080 */  sll        $t8, $t7, 2
    /* 39D18 80039118 31B94000 */  andi       $t9, $t5, 0x4000
    /* 39D1C 8003911C AFAE00C8 */  sw         $t6, 0xC8($sp)
    /* 39D20 80039120 13200009 */  beqz       $t9, .L80039148
    /* 39D24 80039124 AFB800CC */   sw        $t8, 0xCC($sp)
    /* 39D28 80039128 31AE00FF */  andi       $t6, $t5, 0xFF
    /* 39D2C 8003912C 000E7880 */  sll        $t7, $t6, 2
    /* 39D30 80039130 01EE7823 */  subu       $t7, $t7, $t6
    /* 39D34 80039134 3C198009 */  lui        $t9, %hi(D_80091868)
    /* 39D38 80039138 27391868 */  addiu      $t9, $t9, %lo(D_80091868)
    /* 39D3C 8003913C 000FC0C0 */  sll        $t8, $t7, 3
    /* 39D40 80039140 10000008 */  b          .L80039164
    /* 39D44 80039144 03198021 */   addu      $s0, $t8, $t9
  .L80039148:
    /* 39D48 80039148 31AE00FF */  andi       $t6, $t5, 0xFF
    /* 39D4C 8003914C 000E7880 */  sll        $t7, $t6, 2
    /* 39D50 80039150 01EE7823 */  subu       $t7, $t7, $t6
    /* 39D54 80039154 3C198009 */  lui        $t9, %hi(D_80091828)
    /* 39D58 80039158 27391828 */  addiu      $t9, $t9, %lo(D_80091828)
    /* 39D5C 8003915C 000FC0C0 */  sll        $t8, $t7, 3
    /* 39D60 80039160 03198021 */  addu       $s0, $t8, $t9
  .L80039164:
    /* 39D64 80039164 27B100A8 */  addiu      $s1, $sp, 0xA8
    /* 39D68 80039168 8FAE00A8 */  lw         $t6, 0xA8($sp)
    /* 39D6C 8003916C 3C180020 */  lui        $t8, (0x200004 >> 16)
    /* 39D70 80039170 37180004 */  ori        $t8, $t8, (0x200004 & 0xFFFF)
    /* 39D74 80039174 3C0FD900 */  lui        $t7, (0xD9000000 >> 16)
    /* 39D78 80039178 ADCF0000 */  sw         $t7, 0x0($t6)
    /* 39D7C 8003917C ADD80004 */  sw         $t8, 0x4($t6)
    /* 39D80 80039180 0C010484 */  jal        dlSetGeometryMode
    /* 39D84 80039184 02202025 */   or        $a0, $s1, $zero
    /* 39D88 80039188 02002025 */  or         $a0, $s0, $zero
    /* 39D8C 8003918C 8FA500A8 */  lw         $a1, 0xA8($sp)
    /* 39D90 80039190 0C01F140 */  jal        bcopy
    /* 39D94 80039194 24060008 */   addiu     $a2, $zero, 0x8
    /* 39D98 80039198 0C010410 */  jal        dlSetCombine
    /* 39D9C 8003919C 02202025 */   or        $a0, $s1, $zero
    /* 39DA0 800391A0 26040008 */  addiu      $a0, $s0, 0x8
    /* 39DA4 800391A4 8FA500A8 */  lw         $a1, 0xA8($sp)
    /* 39DA8 800391A8 0C01F140 */  jal        bcopy
    /* 39DAC 800391AC 24060008 */   addiu     $a2, $zero, 0x8
    /* 39DB0 800391B0 0C010446 */  jal        dlSetOtherMode
    /* 39DB4 800391B4 02202025 */   or        $a0, $s1, $zero
    /* 39DB8 800391B8 8FA20108 */  lw         $v0, 0x108($sp)
    /* 39DBC 800391BC 02202025 */  or         $a0, $s1, $zero
    /* 39DC0 800391C0 0002CE02 */  srl        $t9, $v0, 24
    /* 39DC4 800391C4 00027402 */  srl        $t6, $v0, 16
    /* 39DC8 800391C8 31C600FF */  andi       $a2, $t6, 0xFF
    /* 39DCC 800391CC 332500FF */  andi       $a1, $t9, 0xFF
    /* 39DD0 800391D0 0002CA02 */  srl        $t9, $v0, 8
    /* 39DD4 800391D4 304E00FF */  andi       $t6, $v0, 0xFF
    /* 39DD8 800391D8 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 39DDC 800391DC 0C0104CA */  jal        dlSetPrimColour
    /* 39DE0 800391E0 332700FF */   andi      $a3, $t9, 0xFF
    /* 39DE4 800391E4 3C014080 */  lui        $at, (0x40800000 >> 16)
    /* 39DE8 800391E8 44810000 */  mtc1       $at, $f0
    /* 39DEC 800391EC C7B40100 */  lwc1       $f20, 0x100($sp)
    /* 39DF0 800391F0 C7B60104 */  lwc1       $f22, 0x104($sp)
    /* 39DF4 800391F4 8E570000 */  lw         $s7, 0x0($s2)
    /* 39DF8 800391F8 4600A502 */  mul.s      $f20, $f20, $f0
    /* 39DFC 800391FC 8FAD010C */  lw         $t5, 0x10C($sp)
    /* 39E00 80039200 3C014080 */  lui        $at, (0x40800000 >> 16)
    /* 39E04 80039204 4600B582 */  mul.s      $f22, $f22, $f0
    /* 39E08 80039208 12E000C0 */  beqz       $s7, .L8003950C
    /* 39E0C 8003920C 00000000 */   nop
    /* 39E10 80039210 44812000 */  mtc1       $at, $f4
    /* 39E14 80039214 44815000 */  mtc1       $at, $f10
    /* 39E18 80039218 0240A025 */  or         $s4, $s2, $zero
    /* 39E1C 8003921C 4604C182 */  mul.s      $f6, $f24, $f4
    /* 39E20 80039220 C7B800F0 */  lwc1       $f24, 0xF0($sp)
    /* 39E24 80039224 8FBE00F8 */  lw         $fp, 0xF8($sp)
    /* 39E28 80039228 460AD402 */  mul.s      $f16, $f26, $f10
    /* 39E2C 8003922C C7BA00F4 */  lwc1       $f26, 0xF4($sp)
    /* 39E30 80039230 3C0C8000 */  lui        $t4, (0x80000000 >> 16)
    /* 39E34 80039234 8FA900FC */  lw         $t1, 0xFC($sp)
    /* 39E38 80039238 4600320D */  trunc.w.s  $f8, $f6
    /* 39E3C 8003923C 4600848D */  trunc.w.s  $f18, $f16
    /* 39E40 80039240 441F4000 */  mfc1       $ra, $f8
    /* 39E44 80039244 440F9000 */  mfc1       $t7, $f18
    /* 39E48 80039248 00000000 */  nop
    /* 39E4C 8003924C AFAF008C */  sw         $t7, 0x8C($sp)
    /* 39E50 80039250 868E0008 */  lh         $t6, 0x8($s4)
  .L80039254:
    /* 39E54 80039254 868F000A */  lh         $t7, 0xA($s4)
    /* 39E58 80039258 448E2000 */  mtc1       $t6, $f4
    /* 39E5C 8003925C 448F8000 */  mtc1       $t7, $f16
    /* 39E60 80039260 8FAF00CC */  lw         $t7, 0xCC($sp)
    /* 39E64 80039264 468021A0 */  cvt.s.w    $f6, $f4
    /* 39E68 80039268 8FAE00C8 */  lw         $t6, 0xC8($sp)
    /* 39E6C 8003926C 468084A0 */  cvt.s.w    $f18, $f16
    /* 39E70 80039270 46143202 */  mul.s      $f8, $f6, $f20
    /* 39E74 80039274 4600428D */  trunc.w.s  $f10, $f8
    /* 39E78 80039278 46169102 */  mul.s      $f4, $f18, $f22
    /* 39E7C 8003927C 44195000 */  mfc1       $t9, $f10
    /* 39E80 80039280 00000000 */  nop
    /* 39E84 80039284 033F8821 */  addu       $s1, $t9, $ra
    /* 39E88 80039288 4600218D */  trunc.w.s  $f6, $f4
    /* 39E8C 8003928C 8FB9008C */  lw         $t9, 0x8C($sp)
    /* 39E90 80039290 022F082A */  slt        $at, $s1, $t7
    /* 39E94 80039294 44183000 */  mfc1       $t8, $f6
    /* 39E98 80039298 10200096 */  beqz       $at, .L800394F4
    /* 39E9C 8003929C 03199021 */   addu      $s2, $t8, $t9
    /* 39EA0 800392A0 024E082A */  slt        $at, $s2, $t6
    /* 39EA4 800392A4 50200094 */  beql       $at, $zero, .L800394F8
    /* 39EA8 800392A8 8E97000C */   lw        $s7, 0xC($s4)
    /* 39EAC 800392AC 4614C202 */  mul.s      $f8, $f24, $f20
    /* 39EB0 800392B0 00000000 */  nop
    /* 39EB4 800392B4 4616D402 */  mul.s      $f16, $f26, $f22
    /* 39EB8 800392B8 4600428D */  trunc.w.s  $f10, $f8
    /* 39EBC 800392BC 4600848D */  trunc.w.s  $f18, $f16
    /* 39EC0 800392C0 44195000 */  mfc1       $t9, $f10
    /* 39EC4 800392C4 440E9000 */  mfc1       $t6, $f18
    /* 39EC8 800392C8 03311021 */  addu       $v0, $t9, $s1
    /* 39ECC 800392CC 00405025 */  or         $t2, $v0, $zero
    /* 39ED0 800392D0 01D21821 */  addu       $v1, $t6, $s2
    /* 39ED4 800392D4 18400087 */  blez       $v0, .L800394F4
    /* 39ED8 800392D8 00605825 */   or        $t3, $v1, $zero
    /* 39EDC 800392DC 18600085 */  blez       $v1, .L800394F4
    /* 39EE0 800392E0 0222082A */   slt       $at, $s1, $v0
    /* 39EE4 800392E4 10200083 */  beqz       $at, .L800394F4
    /* 39EE8 800392E8 0243082A */   slt       $at, $s2, $v1
    /* 39EEC 800392EC 50200082 */  beql       $at, $zero, .L800394F8
    /* 39EF0 800392F0 8E97000C */   lw        $s7, 0xC($s4)
    /* 39EF4 800392F4 4600C10D */  trunc.w.s  $f4, $f24
    /* 39EF8 800392F8 00517823 */  subu       $t7, $v0, $s1
    /* 39EFC 800392FC 31B81000 */  andi       $t8, $t5, 0x1000
    /* 39F00 80039300 4600D18D */  trunc.w.s  $f6, $f26
    /* 39F04 80039304 44042000 */  mfc1       $a0, $f4
    /* 39F08 80039308 31A82000 */  andi       $t0, $t5, 0x2000
    /* 39F0C 8003930C 00117023 */  negu       $t6, $s1
    /* 39F10 80039310 2484FFFF */  addiu      $a0, $a0, -0x1
    /* 39F14 80039314 0004CB00 */  sll        $t9, $a0, 12
    /* 39F18 80039318 032F001A */  div        $zero, $t9, $t7
    /* 39F1C 8003931C 44053000 */  mfc1       $a1, $f6
    /* 39F20 80039320 00003012 */  mflo       $a2
    /* 39F24 80039324 00C0A825 */  or         $s5, $a2, $zero
    /* 39F28 80039328 15E00002 */  bnez       $t7, .L80039334
    /* 39F2C 8003932C 00000000 */   nop
    /* 39F30 80039330 0007000D */  break      7
  .L80039334:
    /* 39F34 80039334 2401FFFF */  addiu      $at, $zero, -0x1
    /* 39F38 80039338 15E10004 */  bne        $t7, $at, .L8003934C
    /* 39F3C 8003933C 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 39F40 80039340 17210002 */  bne        $t9, $at, .L8003934C
    /* 39F44 80039344 00000000 */   nop
    /* 39F48 80039348 0006000D */  break      6
  .L8003934C:
    /* 39F4C 8003934C 24A5FFFF */  addiu      $a1, $a1, -0x1
    /* 39F50 80039350 13000004 */  beqz       $t8, .L80039364
    /* 39F54 80039354 00053B00 */   sll       $a3, $a1, 12
    /* 39F58 80039358 0004C940 */  sll        $t9, $a0, 5
    /* 39F5C 8003935C 03D9F021 */  addu       $fp, $fp, $t9
    /* 39F60 80039360 0006A823 */  negu       $s5, $a2
  .L80039364:
    /* 39F64 80039364 00727823 */  subu       $t7, $v1, $s2
    /* 39F68 80039368 00EF001A */  div        $zero, $a3, $t7
    /* 39F6C 8003936C 00001012 */  mflo       $v0
    /* 39F70 80039370 00409825 */  or         $s3, $v0, $zero
    /* 39F74 80039374 15E00002 */  bnez       $t7, .L80039380
    /* 39F78 80039378 00000000 */   nop
    /* 39F7C 8003937C 0007000D */  break      7
  .L80039380:
    /* 39F80 80039380 2401FFFF */  addiu      $at, $zero, -0x1
    /* 39F84 80039384 15E10004 */  bne        $t7, $at, .L80039398
    /* 39F88 80039388 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 39F8C 8003938C 14E10002 */  bne        $a3, $at, .L80039398
    /* 39F90 80039390 00000000 */   nop
    /* 39F94 80039394 0006000D */  break      6
  .L80039398:
    /* 39F98 80039398 11000003 */  beqz       $t0, .L800393A8
    /* 39F9C 8003939C 00000000 */   nop
    /* 39FA0 800393A0 00054940 */  sll        $t1, $a1, 5
    /* 39FA4 800393A4 00029823 */  negu       $s3, $v0
  .L800393A8:
    /* 39FA8 800393A8 06230007 */  bgezl      $s1, .L800393C8
    /* 39FAC 800393AC 03C01025 */   or        $v0, $fp, $zero
    /* 39FB0 800393B0 01D50019 */  multu      $t6, $s5
    /* 39FB4 800393B4 00008825 */  or         $s1, $zero, $zero
    /* 39FB8 800393B8 0000C012 */  mflo       $t8
    /* 39FBC 800393BC 0018C9C3 */  sra        $t9, $t8, 7
    /* 39FC0 800393C0 03D9F021 */  addu       $fp, $fp, $t9
    /* 39FC4 800393C4 03C01025 */  or         $v0, $fp, $zero
  .L800393C8:
    /* 39FC8 800393C8 00027C00 */  sll        $t7, $v0, 16
    /* 39FCC 800393CC 06410007 */  bgez       $s2, .L800393EC
    /* 39FD0 800393D0 01E01025 */   or        $v0, $t7, $zero
    /* 39FD4 800393D4 00127023 */  negu       $t6, $s2
    /* 39FD8 800393D8 01D30019 */  multu      $t6, $s3
    /* 39FDC 800393DC 00009025 */  or         $s2, $zero, $zero
    /* 39FE0 800393E0 0000C012 */  mflo       $t8
    /* 39FE4 800393E4 0018C9C3 */  sra        $t9, $t8, 7
    /* 39FE8 800393E8 01394821 */  addu       $t1, $t1, $t9
  .L800393EC:
    /* 39FEC 800393EC 8EF00008 */  lw         $s0, 0x8($s7)
    /* 39FF0 800393F0 8FAE00A8 */  lw         $t6, 0xA8($sp)
    /* 39FF4 800393F4 3138FFFF */  andi       $t8, $t1, 0xFFFF
    /* 39FF8 800393F8 8E0F0000 */  lw         $t7, 0x0($s0)
    /* 39FFC 800393FC 0058B025 */  or         $s6, $v0, $t8
    /* 3A000 80039400 02E02025 */  or         $a0, $s7, $zero
    /* 3A004 80039404 ADCF0000 */  sw         $t7, 0x0($t6)
    /* 3A008 80039408 8E850004 */  lw         $a1, 0x4($s4)
    /* 3A00C 8003940C AFBF0090 */  sw         $ra, 0x90($sp)
    /* 3A010 80039410 AFAB00B4 */  sw         $t3, 0xB4($sp)
    /* 3A014 80039414 AFAA00B8 */  sw         $t2, 0xB8($sp)
    /* 3A018 80039418 0C00FA41 */  jal        texGetFrame
    /* 3A01C 8003941C AFA900FC */   sw        $t1, 0xFC($sp)
    /* 3A020 80039420 8FAF00A8 */  lw         $t7, 0xA8($sp)
    /* 3A024 80039424 3C0C8000 */  lui        $t4, (0x80000000 >> 16)
    /* 3A028 80039428 004CC821 */  addu       $t9, $v0, $t4
    /* 3A02C 8003942C 8FA900FC */  lw         $t1, 0xFC($sp)
    /* 3A030 80039430 8FAA00B8 */  lw         $t2, 0xB8($sp)
    /* 3A034 80039434 8FAB00B4 */  lw         $t3, 0xB4($sp)
    /* 3A038 80039438 8FAD010C */  lw         $t5, 0x10C($sp)
    /* 3A03C 8003943C 8FBF0090 */  lw         $ra, 0x90($sp)
    /* 3A040 80039440 ADF90004 */  sw         $t9, 0x4($t7)
    /* 3A044 80039444 8FAE00A8 */  lw         $t6, 0xA8($sp)
    /* 3A048 80039448 26100008 */  addiu      $s0, $s0, 0x8
    /* 3A04C 8003944C 3C0FDE00 */  lui        $t7, (0xDE000000 >> 16)
    /* 3A050 80039450 25D80008 */  addiu      $t8, $t6, 0x8
    /* 3A054 80039454 AFB800A8 */  sw         $t8, 0xA8($sp)
    /* 3A058 80039458 27190008 */  addiu      $t9, $t8, 0x8
    /* 3A05C 8003945C AFB900A8 */  sw         $t9, 0xA8($sp)
    /* 3A060 80039460 020C7021 */  addu       $t6, $s0, $t4
    /* 3A064 80039464 AF0E0004 */  sw         $t6, 0x4($t8)
    /* 3A068 80039468 AF0F0000 */  sw         $t7, 0x0($t8)
    /* 3A06C 8003946C 8FA400A8 */  lw         $a0, 0xA8($sp)
    /* 3A070 80039470 314F0FFF */  andi       $t7, $t2, 0xFFF
    /* 3A074 80039474 000F7300 */  sll        $t6, $t7, 12
    /* 3A078 80039478 24990008 */  addiu      $t9, $a0, 0x8
    /* 3A07C 8003947C AFB900A8 */  sw         $t9, 0xA8($sp)
    /* 3A080 80039480 3C01E400 */  lui        $at, (0xE4000000 >> 16)
    /* 3A084 80039484 01C1C025 */  or         $t8, $t6, $at
    /* 3A088 80039488 31790FFF */  andi       $t9, $t3, 0xFFF
    /* 3A08C 8003948C 03197825 */  or         $t7, $t8, $t9
    /* 3A090 80039490 322E0FFF */  andi       $t6, $s1, 0xFFF
    /* 3A094 80039494 000EC300 */  sll        $t8, $t6, 12
    /* 3A098 80039498 32590FFF */  andi       $t9, $s2, 0xFFF
    /* 3A09C 8003949C AC8F0000 */  sw         $t7, 0x0($a0)
    /* 3A0A0 800394A0 03197825 */  or         $t7, $t8, $t9
    /* 3A0A4 800394A4 AC8F0004 */  sw         $t7, 0x4($a0)
    /* 3A0A8 800394A8 8FA500A8 */  lw         $a1, 0xA8($sp)
    /* 3A0AC 800394AC 3C19E100 */  lui        $t9, (0xE1000000 >> 16)
    /* 3A0B0 800394B0 24B80008 */  addiu      $t8, $a1, 0x8
    /* 3A0B4 800394B4 AFB800A8 */  sw         $t8, 0xA8($sp)
    /* 3A0B8 800394B8 ACB60004 */  sw         $s6, 0x4($a1)
    /* 3A0BC 800394BC ACB90000 */  sw         $t9, 0x0($a1)
    /* 3A0C0 800394C0 8FA200A8 */  lw         $v0, 0xA8($sp)
    /* 3A0C4 800394C4 3C18F100 */  lui        $t8, (0xF1000000 >> 16)
    /* 3A0C8 800394C8 00157C00 */  sll        $t7, $s5, 16
    /* 3A0CC 800394CC 244E0008 */  addiu      $t6, $v0, 0x8
    /* 3A0D0 800394D0 AFAE00A8 */  sw         $t6, 0xA8($sp)
    /* 3A0D4 800394D4 326EFFFF */  andi       $t6, $s3, 0xFFFF
    /* 3A0D8 800394D8 AC580000 */  sw         $t8, 0x0($v0)
    /* 3A0DC 800394DC 01EEC025 */  or         $t8, $t7, $t6
    /* 3A0E0 800394E0 AC580004 */  sw         $t8, 0x4($v0)
    /* 3A0E4 800394E4 3C0F8009 */  lui        $t7, %hi(D_80092A90)
    /* 3A0E8 800394E8 8DEF2A90 */  lw         $t7, %lo(D_80092A90)($t7)
    /* 3A0EC 800394EC 24190001 */  addiu      $t9, $zero, 0x1
    /* 3A0F0 800394F0 A1F90028 */  sb         $t9, 0x28($t7)
  .L800394F4:
    /* 3A0F4 800394F4 8E97000C */  lw         $s7, 0xC($s4)
  .L800394F8:
    /* 3A0F8 800394F8 2694000C */  addiu      $s4, $s4, 0xC
    /* 3A0FC 800394FC 56E0FF55 */  bnel       $s7, $zero, .L80039254
    /* 3A100 80039500 868E0008 */   lh        $t6, 0x8($s4)
    /* 3A104 80039504 AFBE00F8 */  sw         $fp, 0xF8($sp)
    /* 3A108 80039508 AFA900FC */  sw         $t1, 0xFC($sp)
  .L8003950C:
    /* 3A10C 8003950C 0C00F6D7 */  jal        texResetState
    /* 3A110 80039510 00000000 */   nop
    /* 3A114 80039514 8FAE00A8 */  lw         $t6, 0xA8($sp)
    /* 3A118 80039518 8FB800E0 */  lw         $t8, 0xE0($sp)
    /* 3A11C 8003951C AF0E0000 */  sw         $t6, 0x0($t8)
    /* 3A120 80039520 8FBF0064 */  lw         $ra, 0x64($sp)
    /* 3A124 80039524 D7B40020 */  ldc1       $f20, 0x20($sp)
    /* 3A128 80039528 D7B60028 */  ldc1       $f22, 0x28($sp)
    /* 3A12C 8003952C D7B80030 */  ldc1       $f24, 0x30($sp)
    /* 3A130 80039530 D7BA0038 */  ldc1       $f26, 0x38($sp)
    /* 3A134 80039534 8FB00040 */  lw         $s0, 0x40($sp)
    /* 3A138 80039538 8FB10044 */  lw         $s1, 0x44($sp)
    /* 3A13C 8003953C 8FB20048 */  lw         $s2, 0x48($sp)
    /* 3A140 80039540 8FB3004C */  lw         $s3, 0x4C($sp)
    /* 3A144 80039544 8FB40050 */  lw         $s4, 0x50($sp)
    /* 3A148 80039548 8FB50054 */  lw         $s5, 0x54($sp)
    /* 3A14C 8003954C 8FB60058 */  lw         $s6, 0x58($sp)
    /* 3A150 80039550 8FB7005C */  lw         $s7, 0x5C($sp)
    /* 3A154 80039554 8FBE0060 */  lw         $fp, 0x60($sp)
    /* 3A158 80039558 03E00008 */  jr         $ra
    /* 3A15C 8003955C 27BD00E0 */   addiu     $sp, $sp, 0xE0
endlabel texDrawRectsScaled

/* nothing but a return */
glabel texEmpty9560
    /* 3A160 80039560 AFA40000 */  sw         $a0, 0x0($sp)
    /* 3A164 80039564 AFA50004 */  sw         $a1, 0x4($sp)
    /* 3A168 80039568 AFA60008 */  sw         $a2, 0x8($sp)
    /* 3A16C 8003956C AFA7000C */  sw         $a3, 0xC($sp)
    /* 3A170 80039570 03E00008 */  jr         $ra
    /* 3A174 80039574 00000000 */   nop
endlabel texEmpty9560

/* nothing but a return */
glabel texEmpty9578
    /* 3A178 80039578 AFA40000 */  sw         $a0, 0x0($sp)
    /* 3A17C 8003957C AFA50004 */  sw         $a1, 0x4($sp)
    /* 3A180 80039580 AFA60008 */  sw         $a2, 0x8($sp)
    /* 3A184 80039584 AFA7000C */  sw         $a3, 0xC($sp)
    /* 3A188 80039588 03E00008 */  jr         $ra
    /* 3A18C 8003958C 00000000 */   nop
endlabel texEmpty9578

/* takes the memory of a route search; Tricky and Kyte setup */
glabel routeAlloc
    /* 3A190 80039590 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3A194 80039594 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3A198 80039598 00803825 */  or         $a3, $a0, $zero
    /* 3A19C 8003959C 24041960 */  addiu      $a0, $zero, 0x1960
    /* 3A1A0 800395A0 24050010 */  addiu      $a1, $zero, 0x10
    /* 3A1A4 800395A4 00003025 */  or         $a2, $zero, $zero
    /* 3A1A8 800395A8 0C005AAA */  jal        mmAlloc
    /* 3A1AC 800395AC AFA70018 */   sw        $a3, 0x18($sp)
    /* 3A1B0 800395B0 8FA70018 */  lw         $a3, 0x18($sp)
    /* 3A1B4 800395B4 24430FE0 */  addiu      $v1, $v0, 0xFE0
    /* 3A1B8 800395B8 246E07F0 */  addiu      $t6, $v1, 0x7F0
    /* 3A1BC 800395BC ACE20000 */  sw         $v0, 0x0($a3)
    /* 3A1C0 800395C0 ACE30004 */  sw         $v1, 0x4($a3)
    /* 3A1C4 800395C4 ACEE0008 */  sw         $t6, 0x8($a3)
    /* 3A1C8 800395C8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3A1CC 800395CC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 3A1D0 800395D0 03E00008 */  jr         $ra
    /* 3A1D4 800395D4 00000000 */   nop
endlabel routeAlloc

/* frees the memory of a route search */
glabel routeFree
    /* 3A1D8 800395D8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3A1DC 800395DC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3A1E0 800395E0 00803025 */  or         $a2, $a0, $zero
    /* 3A1E4 800395E4 8CC50000 */  lw         $a1, 0x0($a2)
    /* 3A1E8 800395E8 10A00005 */  beqz       $a1, .L80039600
    /* 3A1EC 800395EC 00A02025 */   or        $a0, $a1, $zero
    /* 3A1F0 800395F0 0C005CBA */  jal        mmFree
    /* 3A1F4 800395F4 AFA60018 */   sw        $a2, 0x18($sp)
    /* 3A1F8 800395F8 8FA60018 */  lw         $a2, 0x18($sp)
    /* 3A1FC 800395FC ACC00000 */  sw         $zero, 0x0($a2)
  .L80039600:
    /* 3A200 80039600 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3A204 80039604 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 3A208 80039608 03E00008 */  jr         $ra
    /* 3A20C 8003960C 00000000 */   nop
endlabel routeFree

/* Starts a route search over the curve points from one point to another. */
glabel routeInit
    /* 3A210 80039610 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3A214 80039614 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3A218 80039618 00808025 */  or         $s0, $a0, $zero
    /* 3A21C 8003961C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3A220 80039620 AFA50024 */  sw         $a1, 0x24($sp)
    /* 3A224 80039624 AFA60028 */  sw         $a2, 0x28($sp)
    /* 3A228 80039628 AFA7002C */  sw         $a3, 0x2C($sp)
    /* 3A22C 8003962C 0C00E774 */  jal        routeClear
    /* 3A230 80039630 02002025 */   or        $a0, $s0, $zero
    /* 3A234 80039634 8FA50024 */  lw         $a1, 0x24($sp)
    /* 3A238 80039638 24082710 */  addiu      $t0, $zero, 0x2710
    /* 3A23C 8003963C 02002025 */  or         $a0, $s0, $zero
    /* 3A240 80039640 AE050018 */  sw         $a1, 0x18($s0)
    /* 3A244 80039644 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 3A248 80039648 00003025 */  or         $a2, $zero, $zero
    /* 3A24C 8003964C 240700FF */  addiu      $a3, $zero, 0xFF
    /* 3A250 80039650 AE0E000C */  sw         $t6, 0xC($s0)
    /* 3A254 80039654 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 3A258 80039658 AE0F0010 */  sw         $t7, 0x10($s0)
    /* 3A25C 8003965C 8FB80030 */  lw         $t8, 0x30($sp)
    /* 3A260 80039660 AE080024 */  sw         $t0, 0x24($s0)
    /* 3A264 80039664 33190001 */  andi       $t9, $t8, 0x1
    /* 3A268 80039668 0C00E84C */  jal        routeAddNode
    /* 3A26C 8003966C A2190028 */   sb        $t9, 0x28($s0)
    /* 3A270 80039670 86060020 */  lh         $a2, 0x20($s0)
    /* 3A274 80039674 8C4A0004 */  lw         $t2, 0x4($v0)
    /* 3A278 80039678 8C4B0008 */  lw         $t3, 0x8($v0)
    /* 3A27C 8003967C 24C6FFFF */  addiu      $a2, $a2, -0x1
    /* 3A280 80039680 30C9FFFF */  andi       $t1, $a2, 0xFFFF
    /* 3A284 80039684 01203025 */  or         $a2, $t1, $zero
    /* 3A288 80039688 8E040004 */  lw         $a0, 0x4($s0)
    /* 3A28C 8003968C 26050022 */  addiu      $a1, $s0, 0x22
    /* 3A290 80039690 0C00E7E9 */  jal        routeHeapPush
    /* 3A294 80039694 014B3821 */   addu      $a3, $t2, $t3
    /* 3A298 80039698 00001025 */  or         $v0, $zero, $zero
    /* 3A29C 8003969C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 3A2A0 800396A0 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3A2A4 800396A4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3A2A8 800396A8 03E00008 */  jr         $ra
    /* 3A2AC 800396AC 00000000 */   nop
endlabel routeInit

/* Takes the best open point and follows its links, up to n steps. */
glabel routeSearch
    /* 3A2B0 800396B0 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 3A2B4 800396B4 AFB40024 */  sw         $s4, 0x24($sp)
    /* 3A2B8 800396B8 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 3A2BC 800396BC 00809025 */  or         $s2, $a0, $zero
    /* 3A2C0 800396C0 00A0A025 */  or         $s4, $a1, $zero
    /* 3A2C4 800396C4 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 3A2C8 800396C8 AFB70030 */  sw         $s7, 0x30($sp)
    /* 3A2CC 800396CC AFB6002C */  sw         $s6, 0x2C($sp)
    /* 3A2D0 800396D0 AFB50028 */  sw         $s5, 0x28($sp)
    /* 3A2D4 800396D4 AFB30020 */  sw         $s3, 0x20($sp)
    /* 3A2D8 800396D8 AFB10018 */  sw         $s1, 0x18($sp)
    /* 3A2DC 800396DC AFB00014 */  sw         $s0, 0x14($sp)
    /* 3A2E0 800396E0 00009825 */  or         $s3, $zero, $zero
    /* 3A2E4 800396E4 12800020 */  beqz       $s4, .L80039768
    /* 3A2E8 800396E8 0000A825 */   or        $s5, $zero, $zero
    /* 3A2EC 800396EC 26560022 */  addiu      $s6, $s2, 0x22
    /* 3A2F0 800396F0 24170001 */  addiu      $s7, $zero, 0x1
    /* 3A2F4 800396F4 8E440004 */  lw         $a0, 0x4($s2)
  .L800396F8:
    /* 3A2F8 800396F8 0C00E82E */  jal        routeHeapPop
    /* 3A2FC 800396FC 02C02825 */   or        $a1, $s6, $zero
    /* 3A300 80039700 04400013 */  bltz       $v0, .L80039750
    /* 3A304 80039704 00408025 */   or        $s0, $v0, $zero
    /* 3A308 80039708 8E4E0000 */  lw         $t6, 0x0($s2)
    /* 3A30C 8003970C 00027900 */  sll        $t7, $v0, 4
    /* 3A310 80039710 AE42001C */  sw         $v0, 0x1C($s2)
    /* 3A314 80039714 01CF8821 */  addu       $s1, $t6, $t7
    /* 3A318 80039718 02202825 */  or         $a1, $s1, $zero
    /* 3A31C 8003971C 0C00E8A6 */  jal        routeIsGoal
    /* 3A320 80039720 02402025 */   or        $a0, $s2, $zero
    /* 3A324 80039724 10400004 */  beqz       $v0, .L80039738
    /* 3A328 80039728 02402025 */   or        $a0, $s2, $zero
    /* 3A32C 8003972C 24130001 */  addiu      $s3, $zero, 0x1
    /* 3A330 80039730 10000009 */  b          .L80039758
    /* 3A334 80039734 24150001 */   addiu     $s5, $zero, 0x1
  .L80039738:
    /* 3A338 80039738 A237000E */  sb         $s7, 0xE($s1)
    /* 3A33C 8003973C 02202825 */  or         $a1, $s1, $zero
    /* 3A340 80039740 0C00E65F */  jal        routeExpand
    /* 3A344 80039744 02003025 */   or        $a2, $s0, $zero
    /* 3A348 80039748 10000003 */  b          .L80039758
    /* 3A34C 8003974C 00000000 */   nop
  .L80039750:
    /* 3A350 80039750 24130001 */  addiu      $s3, $zero, 0x1
    /* 3A354 80039754 2415FFFF */  addiu      $s5, $zero, -0x1
  .L80039758:
    /* 3A358 80039758 16600003 */  bnez       $s3, .L80039768
    /* 3A35C 8003975C 2694FFFF */   addiu     $s4, $s4, -0x1
    /* 3A360 80039760 5680FFE5 */  bnel       $s4, $zero, .L800396F8
    /* 3A364 80039764 8E440004 */   lw        $a0, 0x4($s2)
  .L80039768:
    /* 3A368 80039768 02A01025 */  or         $v0, $s5, $zero
    /* 3A36C 8003976C 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 3A370 80039770 8FB00014 */  lw         $s0, 0x14($sp)
    /* 3A374 80039774 8FB10018 */  lw         $s1, 0x18($sp)
    /* 3A378 80039778 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 3A37C 8003977C 8FB30020 */  lw         $s3, 0x20($sp)
    /* 3A380 80039780 8FB40024 */  lw         $s4, 0x24($sp)
    /* 3A384 80039784 8FB50028 */  lw         $s5, 0x28($sp)
    /* 3A388 80039788 8FB6002C */  lw         $s6, 0x2C($sp)
    /* 3A38C 8003978C 8FB70030 */  lw         $s7, 0x30($sp)
    /* 3A390 80039790 03E00008 */  jr         $ra
    /* 3A394 80039794 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel routeSearch

/* Turns the links of a finished search around and lists the points of the route. */
glabel routeBuild
    /* 3A398 80039798 240800FF */  addiu      $t0, $zero, 0xFF
    /* 3A39C 8003979C 8C82001C */  lw         $v0, 0x1C($a0)
    /* 3A3A0 800397A0 8C8E0000 */  lw         $t6, 0x0($a0)
    /* 3A3A4 800397A4 241800FF */  addiu      $t8, $zero, 0xFF
    /* 3A3A8 800397A8 00027900 */  sll        $t7, $v0, 4
    /* 3A3AC 800397AC 01CF1821 */  addu       $v1, $t6, $t7
    /* 3A3B0 800397B0 9065000C */  lbu        $a1, 0xC($v1)
    /* 3A3B4 800397B4 A078000D */  sb         $t8, 0xD($v1)
    /* 3A3B8 800397B8 11050009 */  beq        $t0, $a1, .L800397E0
    /* 3A3BC 800397BC 00A03025 */   or        $a2, $a1, $zero
  .L800397C0:
    /* 3A3C0 800397C0 8C990000 */  lw         $t9, 0x0($a0)
    /* 3A3C4 800397C4 00054900 */  sll        $t1, $a1, 4
    /* 3A3C8 800397C8 03291821 */  addu       $v1, $t9, $t1
    /* 3A3CC 800397CC 9065000C */  lbu        $a1, 0xC($v1)
    /* 3A3D0 800397D0 A062000D */  sb         $v0, 0xD($v1)
    /* 3A3D4 800397D4 00C01025 */  or         $v0, $a2, $zero
    /* 3A3D8 800397D8 1505FFF9 */  bne        $t0, $a1, .L800397C0
    /* 3A3DC 800397DC 00A03025 */   or        $a2, $a1, $zero
  .L800397E0:
    /* 3A3E0 800397E0 9062000D */  lbu        $v0, 0xD($v1)
    /* 3A3E4 800397E4 55020004 */  bnel       $t0, $v0, .L800397F8
    /* 3A3E8 800397E8 8C8A0000 */   lw        $t2, 0x0($a0)
    /* 3A3EC 800397EC 10000004 */  b          .L80039800
    /* 3A3F0 800397F0 00001825 */   or        $v1, $zero, $zero
    /* 3A3F4 800397F4 8C8A0000 */  lw         $t2, 0x0($a0)
  .L800397F8:
    /* 3A3F8 800397F8 00025900 */  sll        $t3, $v0, 4
    /* 3A3FC 800397FC 014B1821 */  addu       $v1, $t2, $t3
  .L80039800:
    /* 3A400 80039800 10600016 */  beqz       $v1, .L8003985C
    /* 3A404 80039804 00002825 */   or        $a1, $zero, $zero
    /* 3A408 80039808 00001025 */  or         $v0, $zero, $zero
    /* 3A40C 8003980C 8C8D0008 */  lw         $t5, 0x8($a0)
  .L80039810:
    /* 3A410 80039810 8C6C0000 */  lw         $t4, 0x0($v1)
    /* 3A414 80039814 24A50001 */  addiu      $a1, $a1, 0x1
    /* 3A418 80039818 28A10064 */  slti       $at, $a1, 0x64
    /* 3A41C 8003981C 01A27021 */  addu       $t6, $t5, $v0
    /* 3A420 80039820 24420004 */  addiu      $v0, $v0, 0x4
    /* 3A424 80039824 14200003 */  bnez       $at, .L80039834
    /* 3A428 80039828 ADCC0000 */   sw        $t4, 0x0($t6)
    /* 3A42C 8003982C 10000009 */  b          .L80039854
    /* 3A430 80039830 00001825 */   or        $v1, $zero, $zero
  .L80039834:
    /* 3A434 80039834 9066000D */  lbu        $a2, 0xD($v1)
    /* 3A438 80039838 55060004 */  bnel       $t0, $a2, .L8003984C
    /* 3A43C 8003983C 8C8F0000 */   lw        $t7, 0x0($a0)
    /* 3A440 80039840 10000004 */  b          .L80039854
    /* 3A444 80039844 00001825 */   or        $v1, $zero, $zero
    /* 3A448 80039848 8C8F0000 */  lw         $t7, 0x0($a0)
  .L8003984C:
    /* 3A44C 8003984C 0006C100 */  sll        $t8, $a2, 4
    /* 3A450 80039850 01F81821 */  addu       $v1, $t7, $t8
  .L80039854:
    /* 3A454 80039854 5460FFEE */  bnel       $v1, $zero, .L80039810
    /* 3A458 80039858 8C8D0008 */   lw        $t5, 0x8($a0)
  .L8003985C:
    /* 3A45C 8003985C A485002A */  sh         $a1, 0x2A($a0)
    /* 3A460 80039860 A480002C */  sh         $zero, 0x2C($a0)
    /* 3A464 80039864 00A01025 */  or         $v0, $a1, $zero
    /* 3A468 80039868 03E00008 */  jr         $ra
    /* 3A46C 8003986C 00000000 */   nop
endlabel routeBuild

/* next curve point of the route found, 0 at its end */
glabel routeNextPoint
    /* 3A470 80039870 8483002C */  lh         $v1, 0x2C($a0)
    /* 3A474 80039874 848E002A */  lh         $t6, 0x2A($a0)
    /* 3A478 80039878 00001025 */  or         $v0, $zero, $zero
    /* 3A47C 8003987C 006E082A */  slt        $at, $v1, $t6
    /* 3A480 80039880 10200008 */  beqz       $at, .L800398A4
    /* 3A484 80039884 00000000 */   nop
    /* 3A488 80039888 8C8F0008 */  lw         $t7, 0x8($a0)
    /* 3A48C 8003988C 0003C080 */  sll        $t8, $v1, 2
    /* 3A490 80039890 24680001 */  addiu      $t0, $v1, 0x1
    /* 3A494 80039894 01F8C821 */  addu       $t9, $t7, $t8
    /* 3A498 80039898 8F220000 */  lw         $v0, 0x0($t9)
    /* 3A49C 8003989C 03E00008 */  jr         $ra
    /* 3A4A0 800398A0 A488002C */   sh        $t0, 0x2C($a0)
  .L800398A4:
    /* 3A4A4 800398A4 03E00008 */  jr         $ra
    /* 3A4A8 800398A8 00000000 */   nop
endlabel routeNextPoint

/* Are the game bits of a curve point right to pass it? */
glabel routeIsAllowed
    /* 3A4AC 800398AC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3A4B0 800398B0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3A4B4 800398B4 00803825 */  or         $a3, $a0, $zero
    /* 3A4B8 800398B8 84E60030 */  lh         $a2, 0x30($a3)
    /* 3A4BC 800398BC 2401FFFF */  addiu      $at, $zero, -0x1
    /* 3A4C0 800398C0 10C10007 */  beq        $a2, $at, .L800398E0
    /* 3A4C4 800398C4 00C02025 */   or        $a0, $a2, $zero
    /* 3A4C8 800398C8 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 3A4CC 800398CC 0C0051FB */  jal        bitTableGet
    /* 3A4D0 800398D0 AFA70018 */   sw        $a3, 0x18($sp)
    /* 3A4D4 800398D4 8FA5001C */  lw         $a1, 0x1C($sp)
    /* 3A4D8 800398D8 10400023 */  beqz       $v0, .L80039968
    /* 3A4DC 800398DC 8FA70018 */   lw        $a3, 0x18($sp)
  .L800398E0:
    /* 3A4E0 800398E0 84E40032 */  lh         $a0, 0x32($a3)
    /* 3A4E4 800398E4 2401FFFF */  addiu      $at, $zero, -0x1
    /* 3A4E8 800398E8 50810008 */  beql       $a0, $at, .L8003990C
    /* 3A4EC 800398EC 94E20004 */   lhu       $v0, 0x4($a3)
    /* 3A4F0 800398F0 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 3A4F4 800398F4 0C0051FB */  jal        bitTableGet
    /* 3A4F8 800398F8 AFA70018 */   sw        $a3, 0x18($sp)
    /* 3A4FC 800398FC 8FA5001C */  lw         $a1, 0x1C($sp)
    /* 3A500 80039900 14400019 */  bnez       $v0, .L80039968
    /* 3A504 80039904 8FA70018 */   lw        $a3, 0x18($sp)
    /* 3A508 80039908 94E20004 */  lhu        $v0, 0x4($a3)
  .L8003990C:
    /* 3A50C 8003990C 94AE0000 */  lhu        $t6, 0x0($a1)
    /* 3A510 80039910 55C20004 */  bnel       $t6, $v0, .L80039924
    /* 3A514 80039914 80EF001A */   lb        $t7, 0x1A($a3)
    /* 3A518 80039918 10000014 */  b          .L8003996C
    /* 3A51C 8003991C 24020001 */   addiu     $v0, $zero, 0x1
    /* 3A520 80039920 80EF001A */  lb         $t7, 0x1A($a3)
  .L80039924:
    /* 3A524 80039924 29E10003 */  slti       $at, $t7, 0x3
    /* 3A528 80039928 50200004 */  beql       $at, $zero, .L8003993C
    /* 3A52C 8003992C 8CA30004 */   lw        $v1, 0x4($a1)
    /* 3A530 80039930 1000000E */  b          .L8003996C
    /* 3A534 80039934 24020001 */   addiu     $v0, $zero, 0x1
    /* 3A538 80039938 8CA30004 */  lw         $v1, 0x4($a1)
  .L8003993C:
    /* 3A53C 8003993C 50600006 */  beql       $v1, $zero, .L80039958
    /* 3A540 80039940 94B80002 */   lhu       $t8, 0x2($a1)
    /* 3A544 80039944 54E30009 */  bnel       $a3, $v1, .L8003996C
    /* 3A548 80039948 00001025 */   or        $v0, $zero, $zero
    /* 3A54C 8003994C 10000007 */  b          .L8003996C
    /* 3A550 80039950 24020001 */   addiu     $v0, $zero, 0x1
    /* 3A554 80039954 94B80002 */  lhu        $t8, 0x2($a1)
  .L80039958:
    /* 3A558 80039958 54580004 */  bnel       $v0, $t8, .L8003996C
    /* 3A55C 8003995C 00001025 */   or        $v0, $zero, $zero
    /* 3A560 80039960 10000002 */  b          .L8003996C
    /* 3A564 80039964 24020001 */   addiu     $v0, $zero, 0x1
  .L80039968:
    /* 3A568 80039968 00001025 */  or         $v0, $zero, $zero
  .L8003996C:
    /* 3A56C 8003996C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3A570 80039970 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 3A574 80039974 03E00008 */  jr         $ra
    /* 3A578 80039978 00000000 */   nop
endlabel routeIsAllowed

/* Tries every curve point linked to the present one. */
glabel routeExpand
    /* 3A57C 8003997C 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 3A580 80039980 AFB7003C */  sw         $s7, 0x3C($sp)
    /* 3A584 80039984 AFB40030 */  sw         $s4, 0x30($sp)
    /* 3A588 80039988 AFB20028 */  sw         $s2, 0x28($sp)
    /* 3A58C 8003998C 00A09025 */  or         $s2, $a1, $zero
    /* 3A590 80039990 0080A025 */  or         $s4, $a0, $zero
    /* 3A594 80039994 00C0B825 */  or         $s7, $a2, $zero
    /* 3A598 80039998 AFBF0044 */  sw         $ra, 0x44($sp)
    /* 3A59C 8003999C AFBE0040 */  sw         $fp, 0x40($sp)
    /* 3A5A0 800399A0 AFB60038 */  sw         $s6, 0x38($sp)
    /* 3A5A4 800399A4 AFB50034 */  sw         $s5, 0x34($sp)
    /* 3A5A8 800399A8 AFB3002C */  sw         $s3, 0x2C($sp)
    /* 3A5AC 800399AC AFB10024 */  sw         $s1, 0x24($sp)
    /* 3A5B0 800399B0 AFB00020 */  sw         $s0, 0x20($sp)
    /* 3A5B4 800399B4 928E0028 */  lbu        $t6, 0x28($s4)
    /* 3A5B8 800399B8 8E550000 */  lw         $s5, 0x0($s2)
    /* 3A5BC 800399BC 00008825 */  or         $s1, $zero, $zero
    /* 3A5C0 800399C0 11C00003 */  beqz       $t6, .L800399D0
    /* 3A5C4 800399C4 02A09825 */   or        $s3, $s5, $zero
    /* 3A5C8 800399C8 10000005 */  b          .L800399E0
    /* 3A5CC 800399CC 92BE001B */   lbu       $fp, 0x1B($s5)
  .L800399D0:
    /* 3A5D0 800399D0 82BE001B */  lb         $fp, 0x1B($s5)
    /* 3A5D4 800399D4 03C0F027 */  not        $fp, $fp
    /* 3A5D8 800399D8 33CF00FF */  andi       $t7, $fp, 0xFF
    /* 3A5DC 800399DC 01E0F025 */  or         $fp, $t7, $zero
  .L800399E0:
    /* 3A5E0 800399E0 2416FFFF */  addiu      $s6, $zero, -0x1
  .L800399E4:
    /* 3A5E4 800399E4 8E64001C */  lw         $a0, 0x1C($s3)
    /* 3A5E8 800399E8 24180001 */  addiu      $t8, $zero, 0x1
    /* 3A5EC 800399EC 0238C804 */  sllv       $t9, $t8, $s1
    /* 3A5F0 800399F0 0480008E */  bltz       $a0, .L80039C2C
    /* 3A5F4 800399F4 03D94024 */   and       $t0, $fp, $t9
    /* 3A5F8 800399F8 1100008C */  beqz       $t0, .L80039C2C
    /* 3A5FC 800399FC 3C098009 */   lui       $t1, %hi(gDLL_curves)
    /* 3A600 80039A00 8D29C9E4 */  lw         $t1, %lo(gDLL_curves)($t1)
    /* 3A604 80039A04 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 3A608 80039A08 8D59001C */  lw         $t9, 0x1C($t2)
    /* 3A60C 80039A0C 0320F809 */  jalr       $t9
    /* 3A610 80039A10 00000000 */   nop
    /* 3A614 80039A14 10400085 */  beqz       $v0, .L80039C2C
    /* 3A618 80039A18 00408025 */   or        $s0, $v0, $zero
    /* 3A61C 80039A1C 80430019 */  lb         $v1, 0x19($v0)
    /* 3A620 80039A20 24010022 */  addiu      $at, $zero, 0x22
    /* 3A624 80039A24 02002025 */  or         $a0, $s0, $zero
    /* 3A628 80039A28 10610005 */  beq        $v1, $at, .L80039A40
    /* 3A62C 80039A2C 24010024 */   addiu     $at, $zero, 0x24
    /* 3A630 80039A30 1061003A */  beq        $v1, $at, .L80039B1C
    /* 3A634 80039A34 00000000 */   nop
    /* 3A638 80039A38 1000007B */  b          .L80039C28
    /* 3A63C 80039A3C 3C01800B */   lui       $at, %hi(D_800B4920)
  .L80039A40:
    /* 3A640 80039A40 0C00E62B */  jal        routeIsAllowed
    /* 3A644 80039A44 8E850010 */   lw        $a1, 0x10($s4)
    /* 3A648 80039A48 10400078 */  beqz       $v0, .L80039C2C
    /* 3A64C 80039A4C 26A40008 */   addiu     $a0, $s5, 0x8
    /* 3A650 80039A50 0C005897 */  jal        vec3fDistanceSquared
    /* 3A654 80039A54 26050008 */   addiu     $a1, $s0, 0x8
    /* 3A658 80039A58 8E4B0008 */  lw         $t3, 0x8($s2)
    /* 3A65C 80039A5C 02802025 */  or         $a0, $s4, $zero
    /* 3A660 80039A60 02402825 */  or         $a1, $s2, $zero
    /* 3A664 80039A64 448B2000 */  mtc1       $t3, $f4
    /* 3A668 80039A68 02E03025 */  or         $a2, $s7, $zero
    /* 3A66C 80039A6C 05610005 */  bgez       $t3, .L80039A84
    /* 3A670 80039A70 468021A0 */   cvt.s.w   $f6, $f4
    /* 3A674 80039A74 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 3A678 80039A78 44814000 */  mtc1       $at, $f8
    /* 3A67C 80039A7C 00000000 */  nop
    /* 3A680 80039A80 46083180 */  add.s      $f6, $f6, $f8
  .L80039A84:
    /* 3A684 80039A84 46060280 */  add.s      $f10, $f0, $f6
    /* 3A688 80039A88 24070001 */  addiu      $a3, $zero, 0x1
    /* 3A68C 80039A8C 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 3A690 80039A90 444CF800 */  cfc1       $t4, $31
    /* 3A694 80039A94 44C7F800 */  ctc1       $a3, $31
    /* 3A698 80039A98 00000000 */  nop
    /* 3A69C 80039A9C 46005424 */  cvt.w.s    $f16, $f10
    /* 3A6A0 80039AA0 4447F800 */  cfc1       $a3, $31
    /* 3A6A4 80039AA4 00000000 */  nop
    /* 3A6A8 80039AA8 30E70078 */  andi       $a3, $a3, 0x78
    /* 3A6AC 80039AAC 50E00013 */  beql       $a3, $zero, .L80039AFC
    /* 3A6B0 80039AB0 44078000 */   mfc1      $a3, $f16
    /* 3A6B4 80039AB4 44818000 */  mtc1       $at, $f16
    /* 3A6B8 80039AB8 24070001 */  addiu      $a3, $zero, 0x1
    /* 3A6BC 80039ABC 46105401 */  sub.s      $f16, $f10, $f16
    /* 3A6C0 80039AC0 44C7F800 */  ctc1       $a3, $31
    /* 3A6C4 80039AC4 00000000 */  nop
    /* 3A6C8 80039AC8 46008424 */  cvt.w.s    $f16, $f16
    /* 3A6CC 80039ACC 4447F800 */  cfc1       $a3, $31
    /* 3A6D0 80039AD0 00000000 */  nop
    /* 3A6D4 80039AD4 30E70078 */  andi       $a3, $a3, 0x78
    /* 3A6D8 80039AD8 14E00005 */  bnez       $a3, .L80039AF0
    /* 3A6DC 80039ADC 00000000 */   nop
    /* 3A6E0 80039AE0 44078000 */  mfc1       $a3, $f16
    /* 3A6E4 80039AE4 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 3A6E8 80039AE8 10000007 */  b          .L80039B08
    /* 3A6EC 80039AEC 00E13825 */   or        $a3, $a3, $at
  .L80039AF0:
    /* 3A6F0 80039AF0 10000005 */  b          .L80039B08
    /* 3A6F4 80039AF4 2407FFFF */   addiu     $a3, $zero, -0x1
    /* 3A6F8 80039AF8 44078000 */  mfc1       $a3, $f16
  .L80039AFC:
    /* 3A6FC 80039AFC 00000000 */  nop
    /* 3A700 80039B00 04E0FFFB */  bltz       $a3, .L80039AF0
    /* 3A704 80039B04 00000000 */   nop
  .L80039B08:
    /* 3A708 80039B08 44CCF800 */  ctc1       $t4, $31
    /* 3A70C 80039B0C 0C00E71B */  jal        routeVisit
    /* 3A710 80039B10 AFB00010 */   sw        $s0, 0x10($sp)
    /* 3A714 80039B14 10000046 */  b          .L80039C30
    /* 3A718 80039B18 26310001 */   addiu     $s1, $s1, 0x1
  .L80039B1C:
    /* 3A71C 80039B1C 0C0051FB */  jal        bitTableGet
    /* 3A720 80039B20 240404E2 */   addiu     $a0, $zero, 0x4E2
    /* 3A724 80039B24 86040030 */  lh         $a0, 0x30($s0)
    /* 3A728 80039B28 52C40006 */  beql       $s6, $a0, .L80039B44
    /* 3A72C 80039B2C 86040032 */   lh        $a0, 0x32($s0)
    /* 3A730 80039B30 0C0051FB */  jal        bitTableGet
    /* 3A734 80039B34 00000000 */   nop
    /* 3A738 80039B38 5040003D */  beql       $v0, $zero, .L80039C30
    /* 3A73C 80039B3C 26310001 */   addiu     $s1, $s1, 0x1
    /* 3A740 80039B40 86040032 */  lh         $a0, 0x32($s0)
  .L80039B44:
    /* 3A744 80039B44 52C40005 */  beql       $s6, $a0, .L80039B5C
    /* 3A748 80039B48 26A40008 */   addiu     $a0, $s5, 0x8
    /* 3A74C 80039B4C 0C0051FB */  jal        bitTableGet
    /* 3A750 80039B50 00000000 */   nop
    /* 3A754 80039B54 14400035 */  bnez       $v0, .L80039C2C
    /* 3A758 80039B58 26A40008 */   addiu     $a0, $s5, 0x8
  .L80039B5C:
    /* 3A75C 80039B5C 0C005897 */  jal        vec3fDistanceSquared
    /* 3A760 80039B60 26050008 */   addiu     $a1, $s0, 0x8
    /* 3A764 80039B64 8E4D0008 */  lw         $t5, 0x8($s2)
    /* 3A768 80039B68 02802025 */  or         $a0, $s4, $zero
    /* 3A76C 80039B6C 02402825 */  or         $a1, $s2, $zero
    /* 3A770 80039B70 448D9000 */  mtc1       $t5, $f18
    /* 3A774 80039B74 02E03025 */  or         $a2, $s7, $zero
    /* 3A778 80039B78 05A10005 */  bgez       $t5, .L80039B90
    /* 3A77C 80039B7C 46809120 */   cvt.s.w   $f4, $f18
    /* 3A780 80039B80 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 3A784 80039B84 44814000 */  mtc1       $at, $f8
    /* 3A788 80039B88 00000000 */  nop
    /* 3A78C 80039B8C 46082100 */  add.s      $f4, $f4, $f8
  .L80039B90:
    /* 3A790 80039B90 46040180 */  add.s      $f6, $f0, $f4
    /* 3A794 80039B94 24070001 */  addiu      $a3, $zero, 0x1
    /* 3A798 80039B98 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 3A79C 80039B9C 444EF800 */  cfc1       $t6, $31
    /* 3A7A0 80039BA0 44C7F800 */  ctc1       $a3, $31
    /* 3A7A4 80039BA4 00000000 */  nop
    /* 3A7A8 80039BA8 460032A4 */  cvt.w.s    $f10, $f6
    /* 3A7AC 80039BAC 4447F800 */  cfc1       $a3, $31
    /* 3A7B0 80039BB0 00000000 */  nop
    /* 3A7B4 80039BB4 30E70078 */  andi       $a3, $a3, 0x78
    /* 3A7B8 80039BB8 50E00013 */  beql       $a3, $zero, .L80039C08
    /* 3A7BC 80039BBC 44075000 */   mfc1      $a3, $f10
    /* 3A7C0 80039BC0 44815000 */  mtc1       $at, $f10
    /* 3A7C4 80039BC4 24070001 */  addiu      $a3, $zero, 0x1
    /* 3A7C8 80039BC8 460A3281 */  sub.s      $f10, $f6, $f10
    /* 3A7CC 80039BCC 44C7F800 */  ctc1       $a3, $31
    /* 3A7D0 80039BD0 00000000 */  nop
    /* 3A7D4 80039BD4 460052A4 */  cvt.w.s    $f10, $f10
    /* 3A7D8 80039BD8 4447F800 */  cfc1       $a3, $31
    /* 3A7DC 80039BDC 00000000 */  nop
    /* 3A7E0 80039BE0 30E70078 */  andi       $a3, $a3, 0x78
    /* 3A7E4 80039BE4 14E00005 */  bnez       $a3, .L80039BFC
    /* 3A7E8 80039BE8 00000000 */   nop
    /* 3A7EC 80039BEC 44075000 */  mfc1       $a3, $f10
    /* 3A7F0 80039BF0 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 3A7F4 80039BF4 10000007 */  b          .L80039C14
    /* 3A7F8 80039BF8 00E13825 */   or        $a3, $a3, $at
  .L80039BFC:
    /* 3A7FC 80039BFC 10000005 */  b          .L80039C14
    /* 3A800 80039C00 2407FFFF */   addiu     $a3, $zero, -0x1
    /* 3A804 80039C04 44075000 */  mfc1       $a3, $f10
  .L80039C08:
    /* 3A808 80039C08 00000000 */  nop
    /* 3A80C 80039C0C 04E0FFFB */  bltz       $a3, .L80039BFC
    /* 3A810 80039C10 00000000 */   nop
  .L80039C14:
    /* 3A814 80039C14 44CEF800 */  ctc1       $t6, $31
    /* 3A818 80039C18 0C00E71B */  jal        routeVisit
    /* 3A81C 80039C1C AFB00010 */   sw        $s0, 0x10($sp)
    /* 3A820 80039C20 10000003 */  b          .L80039C30
    /* 3A824 80039C24 26310001 */   addiu     $s1, $s1, 0x1
  .L80039C28:
    /* 3A828 80039C28 AC224920 */  sw         $v0, %lo(D_800B4920)($at)
  .L80039C2C:
    /* 3A82C 80039C2C 26310001 */  addiu      $s1, $s1, 0x1
  .L80039C30:
    /* 3A830 80039C30 24010004 */  addiu      $at, $zero, 0x4
    /* 3A834 80039C34 1621FF6B */  bne        $s1, $at, .L800399E4
    /* 3A838 80039C38 26730004 */   addiu     $s3, $s3, 0x4
    /* 3A83C 80039C3C 8FBF0044 */  lw         $ra, 0x44($sp)
    /* 3A840 80039C40 8FB00020 */  lw         $s0, 0x20($sp)
    /* 3A844 80039C44 8FB10024 */  lw         $s1, 0x24($sp)
    /* 3A848 80039C48 8FB20028 */  lw         $s2, 0x28($sp)
    /* 3A84C 80039C4C 8FB3002C */  lw         $s3, 0x2C($sp)
    /* 3A850 80039C50 8FB40030 */  lw         $s4, 0x30($sp)
    /* 3A854 80039C54 8FB50034 */  lw         $s5, 0x34($sp)
    /* 3A858 80039C58 8FB60038 */  lw         $s6, 0x38($sp)
    /* 3A85C 80039C5C 8FB7003C */  lw         $s7, 0x3C($sp)
    /* 3A860 80039C60 8FBE0040 */  lw         $fp, 0x40($sp)
    /* 3A864 80039C64 03E00008 */  jr         $ra
    /* 3A868 80039C68 27BD0048 */   addiu     $sp, $sp, 0x48
endlabel routeExpand

/* Adds a point to the search, or improves it if the new way is shorter. */
glabel routeVisit
    /* 3A86C 80039C6C 27BDFFC0 */  addiu      $sp, $sp, -0x40
    /* 3A870 80039C70 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3A874 80039C74 00808025 */  or         $s0, $a0, $zero
    /* 3A878 80039C78 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3A87C 80039C7C AFA60048 */  sw         $a2, 0x48($sp)
    /* 3A880 80039C80 AFA7004C */  sw         $a3, 0x4C($sp)
    /* 3A884 80039C84 0C00E8A6 */  jal        routeIsGoal
    /* 3A888 80039C88 02002025 */   or        $a0, $s0, $zero
    /* 3A88C 80039C8C 1040000D */  beqz       $v0, .L80039CC4
    /* 3A890 80039C90 02002025 */   or        $a0, $s0, $zero
    /* 3A894 80039C94 86080020 */  lh         $t0, 0x20($s0)
    /* 3A898 80039C98 8FA50050 */  lw         $a1, 0x50($sp)
    /* 3A89C 80039C9C 8FA6004C */  lw         $a2, 0x4C($sp)
    /* 3A8A0 80039CA0 97A7004A */  lhu        $a3, 0x4A($sp)
    /* 3A8A4 80039CA4 0C00E84C */  jal        routeAddNode
    /* 3A8A8 80039CA8 AFA80038 */   sw        $t0, 0x38($sp)
    /* 3A8AC 80039CAC 8FA80038 */  lw         $t0, 0x38($sp)
    /* 3A8B0 80039CB0 8E040004 */  lw         $a0, 0x4($s0)
    /* 3A8B4 80039CB4 26050022 */  addiu      $a1, $s0, 0x22
    /* 3A8B8 80039CB8 24070001 */  addiu      $a3, $zero, 0x1
    /* 3A8BC 80039CBC 0C00E7E9 */  jal        routeHeapPush
    /* 3A8C0 80039CC0 3106FFFF */   andi      $a2, $t0, 0xFFFF
  .L80039CC4:
    /* 3A8C4 80039CC4 02002025 */  or         $a0, $s0, $zero
    /* 3A8C8 80039CC8 8FA50050 */  lw         $a1, 0x50($sp)
    /* 3A8CC 80039CCC 0C00E890 */  jal        routeFindNode
    /* 3A8D0 80039CD0 27A6003C */   addiu     $a2, $sp, 0x3C
    /* 3A8D4 80039CD4 04400017 */  bltz       $v0, .L80039D34
    /* 3A8D8 80039CD8 00404025 */   or        $t0, $v0, $zero
    /* 3A8DC 80039CDC 8FAE003C */  lw         $t6, 0x3C($sp)
    /* 3A8E0 80039CE0 15C00014 */  bnez       $t6, .L80039D34
    /* 3A8E4 80039CE4 00000000 */   nop
    /* 3A8E8 80039CE8 8E0F0000 */  lw         $t7, 0x0($s0)
    /* 3A8EC 80039CEC 0002C100 */  sll        $t8, $v0, 4
    /* 3A8F0 80039CF0 8FA9004C */  lw         $t1, 0x4C($sp)
    /* 3A8F4 80039CF4 01F81821 */  addu       $v1, $t7, $t8
    /* 3A8F8 80039CF8 8C790008 */  lw         $t9, 0x8($v1)
    /* 3A8FC 80039CFC 8FAA0048 */  lw         $t2, 0x48($sp)
    /* 3A900 80039D00 3106FFFF */  andi       $a2, $t0, 0xFFFF
    /* 3A904 80039D04 0139082B */  sltu       $at, $t1, $t9
    /* 3A908 80039D08 5020002D */  beql       $at, $zero, .L80039DC0
    /* 3A90C 80039D0C 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 3A910 80039D10 8C6B0004 */  lw         $t3, 0x4($v1)
    /* 3A914 80039D14 A06A000C */  sb         $t2, 0xC($v1)
    /* 3A918 80039D18 AC690008 */  sw         $t1, 0x8($v1)
    /* 3A91C 80039D1C 86050022 */  lh         $a1, 0x22($s0)
    /* 3A920 80039D20 8E040004 */  lw         $a0, 0x4($s0)
    /* 3A924 80039D24 0C00E804 */  jal        routeHeapChange
    /* 3A928 80039D28 01693821 */   addu      $a3, $t3, $t1
    /* 3A92C 80039D2C 10000024 */  b          .L80039DC0
    /* 3A930 80039D30 8FBF001C */   lw        $ra, 0x1C($sp)
  .L80039D34:
    /* 3A934 80039D34 04410021 */  bgez       $v0, .L80039DBC
    /* 3A938 80039D38 02002025 */   or        $a0, $s0, $zero
    /* 3A93C 80039D3C 86080020 */  lh         $t0, 0x20($s0)
    /* 3A940 80039D40 8FA50050 */  lw         $a1, 0x50($sp)
    /* 3A944 80039D44 8FA6004C */  lw         $a2, 0x4C($sp)
    /* 3A948 80039D48 97A7004A */  lhu        $a3, 0x4A($sp)
    /* 3A94C 80039D4C 0C00E84C */  jal        routeAddNode
    /* 3A950 80039D50 AFA80038 */   sw        $t0, 0x38($sp)
    /* 3A954 80039D54 8FA80038 */  lw         $t0, 0x38($sp)
    /* 3A958 80039D58 10400018 */  beqz       $v0, .L80039DBC
    /* 3A95C 80039D5C 00401825 */   or        $v1, $v0, $zero
    /* 3A960 80039D60 8E060024 */  lw         $a2, 0x24($s0)
    /* 3A964 80039D64 8C440004 */  lw         $a0, 0x4($v0)
    /* 3A968 80039D68 26050022 */  addiu      $a1, $s0, 0x22
    /* 3A96C 80039D6C 00C4082B */  sltu       $at, $a2, $a0
    /* 3A970 80039D70 5020000A */  beql       $at, $zero, .L80039D9C
    /* 3A974 80039D74 0086082B */   sltu      $at, $a0, $a2
    /* 3A978 80039D78 8C4C0004 */  lw         $t4, 0x4($v0)
    /* 3A97C 80039D7C 8C4D0008 */  lw         $t5, 0x8($v0)
    /* 3A980 80039D80 8E040004 */  lw         $a0, 0x4($s0)
    /* 3A984 80039D84 3106FFFF */  andi       $a2, $t0, 0xFFFF
    /* 3A988 80039D88 0C00E7E9 */  jal        routeHeapPush
    /* 3A98C 80039D8C 018D3821 */   addu      $a3, $t4, $t5
    /* 3A990 80039D90 1000000B */  b          .L80039DC0
    /* 3A994 80039D94 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 3A998 80039D98 0086082B */  sltu       $at, $a0, $a2
  .L80039D9C:
    /* 3A99C 80039D9C 10200002 */  beqz       $at, .L80039DA8
    /* 3A9A0 80039DA0 3106FFFF */   andi      $a2, $t0, 0xFFFF
    /* 3A9A4 80039DA4 AE040024 */  sw         $a0, 0x24($s0)
  .L80039DA8:
    /* 3A9A8 80039DA8 8C6E0004 */  lw         $t6, 0x4($v1)
    /* 3A9AC 80039DAC 8C6F0008 */  lw         $t7, 0x8($v1)
    /* 3A9B0 80039DB0 8E040004 */  lw         $a0, 0x4($s0)
    /* 3A9B4 80039DB4 0C00E7E9 */  jal        routeHeapPush
    /* 3A9B8 80039DB8 01CF3821 */   addu      $a3, $t6, $t7
  .L80039DBC:
    /* 3A9BC 80039DBC 8FBF001C */  lw         $ra, 0x1C($sp)
  .L80039DC0:
    /* 3A9C0 80039DC0 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3A9C4 80039DC4 27BD0040 */  addiu      $sp, $sp, 0x40
    /* 3A9C8 80039DC8 03E00008 */  jr         $ra
    /* 3A9CC 80039DCC 00000000 */   nop
endlabel routeVisit

/* Empties the points and the heap of a search. */
glabel routeClear
    /* 3A9D0 80039DD0 8C8E0004 */  lw         $t6, 0x4($a0)
    /* 3A9D4 80039DD4 A4800022 */  sh         $zero, 0x22($a0)
    /* 3A9D8 80039DD8 A4800020 */  sh         $zero, 0x20($a0)
    /* 3A9DC 80039DDC ADC00000 */  sw         $zero, 0x0($t6)
    /* 3A9E0 80039DE0 8C8F0000 */  lw         $t7, 0x0($a0)
    /* 3A9E4 80039DE4 24030010 */  addiu      $v1, $zero, 0x10
    /* 3A9E8 80039DE8 24050020 */  addiu      $a1, $zero, 0x20
    /* 3A9EC 80039DEC A1E0000E */  sb         $zero, 0xE($t7)
    /* 3A9F0 80039DF0 8C980004 */  lw         $t8, 0x4($a0)
    /* 3A9F4 80039DF4 24020FE0 */  addiu      $v0, $zero, 0xFE0
    /* 3A9F8 80039DF8 AF000008 */  sw         $zero, 0x8($t8)
    /* 3A9FC 80039DFC 8C990000 */  lw         $t9, 0x0($a0)
    /* 3AA00 80039E00 A320001E */  sb         $zero, 0x1E($t9)
  .L80039E04:
    /* 3AA04 80039E04 8C880004 */  lw         $t0, 0x4($a0)
    /* 3AA08 80039E08 01034821 */  addu       $t1, $t0, $v1
    /* 3AA0C 80039E0C AD200000 */  sw         $zero, 0x0($t1)
    /* 3AA10 80039E10 8C8A0000 */  lw         $t2, 0x0($a0)
    /* 3AA14 80039E14 01455821 */  addu       $t3, $t2, $a1
    /* 3AA18 80039E18 A160000E */  sb         $zero, 0xE($t3)
    /* 3AA1C 80039E1C 8C8C0004 */  lw         $t4, 0x4($a0)
    /* 3AA20 80039E20 01836821 */  addu       $t5, $t4, $v1
    /* 3AA24 80039E24 ADA00008 */  sw         $zero, 0x8($t5)
    /* 3AA28 80039E28 8C8E0000 */  lw         $t6, 0x0($a0)
    /* 3AA2C 80039E2C 01C57821 */  addu       $t7, $t6, $a1
    /* 3AA30 80039E30 A1E0001E */  sb         $zero, 0x1E($t7)
    /* 3AA34 80039E34 8C980004 */  lw         $t8, 0x4($a0)
    /* 3AA38 80039E38 0303C821 */  addu       $t9, $t8, $v1
    /* 3AA3C 80039E3C AF200010 */  sw         $zero, 0x10($t9)
    /* 3AA40 80039E40 8C880000 */  lw         $t0, 0x0($a0)
    /* 3AA44 80039E44 01054821 */  addu       $t1, $t0, $a1
    /* 3AA48 80039E48 A120002E */  sb         $zero, 0x2E($t1)
    /* 3AA4C 80039E4C 8C8A0004 */  lw         $t2, 0x4($a0)
    /* 3AA50 80039E50 01435821 */  addu       $t3, $t2, $v1
    /* 3AA54 80039E54 AD600018 */  sw         $zero, 0x18($t3)
    /* 3AA58 80039E58 8C8C0000 */  lw         $t4, 0x0($a0)
    /* 3AA5C 80039E5C 24630020 */  addiu      $v1, $v1, 0x20
    /* 3AA60 80039E60 01856821 */  addu       $t5, $t4, $a1
    /* 3AA64 80039E64 24A50040 */  addiu      $a1, $a1, 0x40
    /* 3AA68 80039E68 14A2FFE6 */  bne        $a1, $v0, .L80039E04
    /* 3AA6C 80039E6C A1A0003E */   sb        $zero, 0x3E($t5)
    /* 3AA70 80039E70 03E00008 */  jr         $ra
    /* 3AA74 80039E74 00000000 */   nop
endlabel routeClear

/* Moves a heap entry up to its place. */
glabel routeHeapUp
    /* 3AA78 80039E78 000570C0 */  sll        $t6, $a1, 3
    /* 3AA7C 80039E7C 008E1821 */  addu       $v1, $a0, $t6
    /* 3AA80 80039E80 00054043 */  sra        $t0, $a1, 1
    /* 3AA84 80039E84 8C620000 */  lw         $v0, 0x0($v1)
    /* 3AA88 80039E88 94660004 */  lhu        $a2, 0x4($v1)
    /* 3AA8C 80039E8C 240FFFFF */  addiu      $t7, $zero, -0x1
    /* 3AA90 80039E90 0008C0C0 */  sll        $t8, $t0, 3
    /* 3AA94 80039E94 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 3AA98 80039E98 0098C821 */  addu       $t9, $a0, $t8
    /* 3AA9C 80039E9C 8F290000 */  lw         $t1, 0x0($t9)
    /* 3AAA0 80039EA0 01003825 */  or         $a3, $t0, $zero
    /* 3AAA4 80039EA4 000850C0 */  sll        $t2, $t0, 3
    /* 3AAA8 80039EA8 0122082B */  sltu       $at, $t1, $v0
    /* 3AAAC 80039EAC 10200012 */  beqz       $at, .L80039EF8
    /* 3AAB0 80039EB0 008A4021 */   addu      $t0, $a0, $t2
    /* 3AAB4 80039EB4 950C0004 */  lhu        $t4, 0x4($t0)
  .L80039EB8:
    /* 3AAB8 80039EB8 000558C0 */  sll        $t3, $a1, 3
    /* 3AABC 80039EBC 008B1821 */  addu       $v1, $a0, $t3
    /* 3AAC0 80039EC0 A46C0004 */  sh         $t4, 0x4($v1)
    /* 3AAC4 80039EC4 8D0D0000 */  lw         $t5, 0x0($t0)
    /* 3AAC8 80039EC8 00077043 */  sra        $t6, $a3, 1
    /* 3AACC 80039ECC 000E78C0 */  sll        $t7, $t6, 3
    /* 3AAD0 80039ED0 008F4021 */  addu       $t0, $a0, $t7
    /* 3AAD4 80039ED4 AC6D0000 */  sw         $t5, 0x0($v1)
    /* 3AAD8 80039ED8 8D180000 */  lw         $t8, 0x0($t0)
    /* 3AADC 80039EDC 00E02825 */  or         $a1, $a3, $zero
    /* 3AAE0 80039EE0 01C03825 */  or         $a3, $t6, $zero
    /* 3AAE4 80039EE4 0302082B */  sltu       $at, $t8, $v0
    /* 3AAE8 80039EE8 5420FFF3 */  bnel       $at, $zero, .L80039EB8
    /* 3AAEC 80039EEC 950C0004 */   lhu       $t4, 0x4($t0)
    /* 3AAF0 80039EF0 0005C8C0 */  sll        $t9, $a1, 3
    /* 3AAF4 80039EF4 00991821 */  addu       $v1, $a0, $t9
  .L80039EF8:
    /* 3AAF8 80039EF8 AC620000 */  sw         $v0, 0x0($v1)
    /* 3AAFC 80039EFC A4660004 */  sh         $a2, 0x4($v1)
    /* 3AB00 80039F00 03E00008 */  jr         $ra
    /* 3AB04 80039F04 00000000 */   nop
endlabel routeHeapUp

/* Moves a heap entry down to its place. */
glabel routeHeapDown
    /* 3AB08 80039F08 000670C0 */  sll        $t6, $a2, 3
    /* 3AB0C 80039F0C 00054043 */  sra        $t0, $a1, 1
    /* 3AB10 80039F10 008E1821 */  addu       $v1, $a0, $t6
    /* 3AB14 80039F14 0106082A */  slt        $at, $t0, $a2
    /* 3AB18 80039F18 8C620000 */  lw         $v0, 0x0($v1)
    /* 3AB1C 80039F1C 1420001D */  bnez       $at, .L80039F94
    /* 3AB20 80039F20 94670004 */   lhu       $a3, 0x4($v1)
  .L80039F24:
    /* 3AB24 80039F24 00C65021 */  addu       $t2, $a2, $a2
    /* 3AB28 80039F28 0145082A */  slt        $at, $t2, $a1
    /* 3AB2C 80039F2C 000678C0 */  sll        $t7, $a2, 3
    /* 3AB30 80039F30 01404825 */  or         $t1, $t2, $zero
    /* 3AB34 80039F34 10200009 */  beqz       $at, .L80039F5C
    /* 3AB38 80039F38 008F1821 */   addu      $v1, $a0, $t7
    /* 3AB3C 80039F3C 000AC0C0 */  sll        $t8, $t2, 3
    /* 3AB40 80039F40 00983021 */  addu       $a2, $a0, $t8
    /* 3AB44 80039F44 8CD90000 */  lw         $t9, 0x0($a2)
    /* 3AB48 80039F48 8CCC0008 */  lw         $t4, 0x8($a2)
    /* 3AB4C 80039F4C 032C082B */  sltu       $at, $t9, $t4
    /* 3AB50 80039F50 50200003 */  beql       $at, $zero, .L80039F60
    /* 3AB54 80039F54 000968C0 */   sll       $t5, $t1, 3
    /* 3AB58 80039F58 25490001 */  addiu      $t1, $t2, 0x1
  .L80039F5C:
    /* 3AB5C 80039F5C 000968C0 */  sll        $t5, $t1, 3
  .L80039F60:
    /* 3AB60 80039F60 008D5021 */  addu       $t2, $a0, $t5
    /* 3AB64 80039F64 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 3AB68 80039F68 01203025 */  or         $a2, $t1, $zero
    /* 3AB6C 80039F6C 004B082B */  sltu       $at, $v0, $t3
    /* 3AB70 80039F70 50200009 */  beql       $at, $zero, .L80039F98
    /* 3AB74 80039F74 AC620000 */   sw        $v0, 0x0($v1)
    /* 3AB78 80039F78 AC6B0000 */  sw         $t3, 0x0($v1)
    /* 3AB7C 80039F7C 954E0004 */  lhu        $t6, 0x4($t2)
    /* 3AB80 80039F80 0109082A */  slt        $at, $t0, $t1
    /* 3AB84 80039F84 1020FFE7 */  beqz       $at, .L80039F24
    /* 3AB88 80039F88 A46E0004 */   sh        $t6, 0x4($v1)
    /* 3AB8C 80039F8C 000978C0 */  sll        $t7, $t1, 3
    /* 3AB90 80039F90 008F1821 */  addu       $v1, $a0, $t7
  .L80039F94:
    /* 3AB94 80039F94 AC620000 */  sw         $v0, 0x0($v1)
  .L80039F98:
    /* 3AB98 80039F98 A4670004 */  sh         $a3, 0x4($v1)
    /* 3AB9C 80039F9C 03E00008 */  jr         $ra
    /* 3ABA0 80039FA0 00000000 */   nop
endlabel routeHeapDown

/* Adds an entry to the heap. */
glabel routeHeapPush
    /* 3ABA4 80039FA4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3ABA8 80039FA8 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3ABAC 80039FAC AFA60028 */  sw         $a2, 0x28($sp)
    /* 3ABB0 80039FB0 30CEFFFF */  andi       $t6, $a2, 0xFFFF
    /* 3ABB4 80039FB4 01C03025 */  or         $a2, $t6, $zero
    /* 3ABB8 80039FB8 00A08025 */  or         $s0, $a1, $zero
    /* 3ABBC 80039FBC AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3ABC0 80039FC0 860F0000 */  lh         $t7, 0x0($s0)
    /* 3ABC4 80039FC4 240AFFFF */  addiu      $t2, $zero, -0x1
    /* 3ABC8 80039FC8 01475823 */  subu       $t3, $t2, $a3
    /* 3ABCC 80039FCC 25F80001 */  addiu      $t8, $t7, 0x1
    /* 3ABD0 80039FD0 A6180000 */  sh         $t8, 0x0($s0)
    /* 3ABD4 80039FD4 86190000 */  lh         $t9, 0x0($s0)
    /* 3ABD8 80039FD8 001940C0 */  sll        $t0, $t9, 3
    /* 3ABDC 80039FDC 00884821 */  addu       $t1, $a0, $t0
    /* 3ABE0 80039FE0 A5260004 */  sh         $a2, 0x4($t1)
    /* 3ABE4 80039FE4 860C0000 */  lh         $t4, 0x0($s0)
    /* 3ABE8 80039FE8 000C68C0 */  sll        $t5, $t4, 3
    /* 3ABEC 80039FEC 008D7021 */  addu       $t6, $a0, $t5
    /* 3ABF0 80039FF0 ADCB0000 */  sw         $t3, 0x0($t6)
    /* 3ABF4 80039FF4 0C00E79E */  jal        routeHeapUp
    /* 3ABF8 80039FF8 86050000 */   lh        $a1, 0x0($s0)
    /* 3ABFC 80039FFC 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 3AC00 8003A000 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3AC04 8003A004 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3AC08 8003A008 03E00008 */  jr         $ra
    /* 3AC0C 8003A00C 00000000 */   nop
endlabel routeHeapPush

/* Changes the value of an entry and puts it in its place. */
glabel routeHeapChange
    /* 3AC10 8003A010 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3AC14 8003A014 AFA60028 */  sw         $a2, 0x28($sp)
    /* 3AC18 8003A018 30CEFFFF */  andi       $t6, $a2, 0xFFFF
    /* 3AC1C 8003A01C 01C03025 */  or         $a2, $t6, $zero
    /* 3AC20 8003A020 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3AC24 8003A024 04A0000F */  bltz       $a1, .L8003A064
    /* 3AC28 8003A028 00001025 */   or        $v0, $zero, $zero
    /* 3AC2C 8003A02C 00C01825 */  or         $v1, $a2, $zero
    /* 3AC30 8003A030 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 3AC34 8003A034 000278C0 */  sll        $t7, $v0, 3
  .L8003A038:
    /* 3AC38 8003A038 008FC021 */  addu       $t8, $a0, $t7
    /* 3AC3C 8003A03C 97190004 */  lhu        $t9, 0x4($t8)
    /* 3AC40 8003A040 54790004 */  bnel       $v1, $t9, .L8003A054
    /* 3AC44 8003A044 24420001 */   addiu     $v0, $v0, 0x1
    /* 3AC48 8003A048 00403025 */  or         $a2, $v0, $zero
    /* 3AC4C 8003A04C 24A20001 */  addiu      $v0, $a1, 0x1
    /* 3AC50 8003A050 24420001 */  addiu      $v0, $v0, 0x1
  .L8003A054:
    /* 3AC54 8003A054 00A2082A */  slt        $at, $a1, $v0
    /* 3AC58 8003A058 5020FFF7 */  beql       $at, $zero, .L8003A038
    /* 3AC5C 8003A05C 000278C0 */   sll       $t7, $v0, 3
    /* 3AC60 8003A060 AFA6001C */  sw         $a2, 0x1C($sp)
  .L8003A064:
    /* 3AC64 8003A064 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 3AC68 8003A068 000640C0 */  sll        $t0, $a2, 3
    /* 3AC6C 8003A06C 00881021 */  addu       $v0, $a0, $t0
    /* 3AC70 8003A070 8C430000 */  lw         $v1, 0x0($v0)
    /* 3AC74 8003A074 AC470000 */  sw         $a3, 0x0($v0)
    /* 3AC78 8003A078 00E3082B */  sltu       $at, $a3, $v1
    /* 3AC7C 8003A07C 50200006 */  beql       $at, $zero, .L8003A098
    /* 3AC80 8003A080 0067082B */   sltu      $at, $v1, $a3
    /* 3AC84 8003A084 0C00E7C2 */  jal        routeHeapDown
    /* 3AC88 8003A088 00000000 */   nop
    /* 3AC8C 8003A08C 10000007 */  b          .L8003A0AC
    /* 3AC90 8003A090 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 3AC94 8003A094 0067082B */  sltu       $at, $v1, $a3
  .L8003A098:
    /* 3AC98 8003A098 50200004 */  beql       $at, $zero, .L8003A0AC
    /* 3AC9C 8003A09C 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 3ACA0 8003A0A0 0C00E79E */  jal        routeHeapUp
    /* 3ACA4 8003A0A4 00C02825 */   or        $a1, $a2, $zero
    /* 3ACA8 8003A0A8 8FBF0014 */  lw         $ra, 0x14($sp)
  .L8003A0AC:
    /* 3ACAC 8003A0AC 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3ACB0 8003A0B0 03E00008 */  jr         $ra
    /* 3ACB4 8003A0B4 00000000 */   nop
endlabel routeHeapChange

/* Takes the best entry out of the heap. */
glabel routeHeapPop
    /* 3ACB8 8003A0B8 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3ACBC 8003A0BC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3ACC0 8003A0C0 00A03825 */  or         $a3, $a1, $zero
    /* 3ACC4 8003A0C4 84E20000 */  lh         $v0, 0x0($a3)
    /* 3ACC8 8003A0C8 54400004 */  bnel       $v0, $zero, .L8003A0DC
    /* 3ACCC 8003A0CC 948E000C */   lhu       $t6, 0xC($a0)
    /* 3ACD0 8003A0D0 10000013 */  b          .L8003A120
    /* 3ACD4 8003A0D4 2402FFFF */   addiu     $v0, $zero, -0x1
    /* 3ACD8 8003A0D8 948E000C */  lhu        $t6, 0xC($a0)
  .L8003A0DC:
    /* 3ACDC 8003A0DC 000278C0 */  sll        $t7, $v0, 3
    /* 3ACE0 8003A0E0 008FC021 */  addu       $t8, $a0, $t7
    /* 3ACE4 8003A0E4 A7AE001E */  sh         $t6, 0x1E($sp)
    /* 3ACE8 8003A0E8 8F190000 */  lw         $t9, 0x0($t8)
    /* 3ACEC 8003A0EC 24060001 */  addiu      $a2, $zero, 0x1
    /* 3ACF0 8003A0F0 AC990008 */  sw         $t9, 0x8($a0)
    /* 3ACF4 8003A0F4 84E80000 */  lh         $t0, 0x0($a3)
    /* 3ACF8 8003A0F8 000848C0 */  sll        $t1, $t0, 3
    /* 3ACFC 8003A0FC 00895021 */  addu       $t2, $a0, $t1
    /* 3AD00 8003A100 954B0004 */  lhu        $t3, 0x4($t2)
    /* 3AD04 8003A104 A48B000C */  sh         $t3, 0xC($a0)
    /* 3AD08 8003A108 84EC0000 */  lh         $t4, 0x0($a3)
    /* 3AD0C 8003A10C 258DFFFF */  addiu      $t5, $t4, -0x1
    /* 3AD10 8003A110 A4ED0000 */  sh         $t5, 0x0($a3)
    /* 3AD14 8003A114 0C00E7C2 */  jal        routeHeapDown
    /* 3AD18 8003A118 84E50000 */   lh        $a1, 0x0($a3)
    /* 3AD1C 8003A11C 97A2001E */  lhu        $v0, 0x1E($sp)
  .L8003A120:
    /* 3AD20 8003A120 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3AD24 8003A124 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3AD28 8003A128 03E00008 */  jr         $ra
    /* 3AD2C 8003A12C 00000000 */   nop
endlabel routeHeapPop

/* Adds a point with its cost and its distance to the goal (at most 254). */
glabel routeAddNode
    /* 3AD30 8003A130 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3AD34 8003A134 AFA7002C */  sw         $a3, 0x2C($sp)
    /* 3AD38 8003A138 30EEFFFF */  andi       $t6, $a3, 0xFFFF
    /* 3AD3C 8003A13C 01C03825 */  or         $a3, $t6, $zero
    /* 3AD40 8003A140 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3AD44 8003A144 AFA40020 */  sw         $a0, 0x20($sp)
    /* 3AD48 8003A148 AFA50024 */  sw         $a1, 0x24($sp)
    /* 3AD4C 8003A14C 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 3AD50 8003A150 240100FE */  addiu      $at, $zero, 0xFE
    /* 3AD54 8003A154 8FB90020 */  lw         $t9, 0x20($sp)
    /* 3AD58 8003A158 85E20020 */  lh         $v0, 0x20($t7)
    /* 3AD5C 8003A15C 14410003 */  bne        $v0, $at, .L8003A16C
    /* 3AD60 8003A160 24490001 */   addiu     $t1, $v0, 0x1
    /* 3AD64 8003A164 10000032 */  b          .L8003A230
    /* 3AD68 8003A168 00001025 */   or        $v0, $zero, $zero
  .L8003A16C:
    /* 3AD6C 8003A16C 8F280000 */  lw         $t0, 0x0($t9)
    /* 3AD70 8003A170 0002C100 */  sll        $t8, $v0, 4
    /* 3AD74 8003A174 A7290020 */  sh         $t1, 0x20($t9)
    /* 3AD78 8003A178 8FAA0024 */  lw         $t2, 0x24($sp)
    /* 3AD7C 8003A17C 03081821 */  addu       $v1, $t8, $t0
    /* 3AD80 8003A180 AC660008 */  sw         $a2, 0x8($v1)
    /* 3AD84 8003A184 A067000C */  sb         $a3, 0xC($v1)
    /* 3AD88 8003A188 AC6A0000 */  sw         $t2, 0x0($v1)
    /* 3AD8C 8003A18C 8FAB0020 */  lw         $t3, 0x20($sp)
    /* 3AD90 8003A190 8FA40024 */  lw         $a0, 0x24($sp)
    /* 3AD94 8003A194 8D65000C */  lw         $a1, 0xC($t3)
    /* 3AD98 8003A198 AFA3001C */  sw         $v1, 0x1C($sp)
    /* 3AD9C 8003A19C 0C005897 */  jal        vec3fDistanceSquared
    /* 3ADA0 8003A1A0 24840008 */   addiu     $a0, $a0, 0x8
    /* 3ADA4 8003A1A4 444CF800 */  cfc1       $t4, $31
    /* 3ADA8 8003A1A8 240D0001 */  addiu      $t5, $zero, 0x1
    /* 3ADAC 8003A1AC 44CDF800 */  ctc1       $t5, $31
    /* 3ADB0 8003A1B0 8FA3001C */  lw         $v1, 0x1C($sp)
    /* 3ADB4 8003A1B4 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 3ADB8 8003A1B8 46000124 */  cvt.w.s    $f4, $f0
    /* 3ADBC 8003A1BC 444DF800 */  cfc1       $t5, $31
    /* 3ADC0 8003A1C0 00000000 */  nop
    /* 3ADC4 8003A1C4 31AD0078 */  andi       $t5, $t5, 0x78
    /* 3ADC8 8003A1C8 51A00013 */  beql       $t5, $zero, .L8003A218
    /* 3ADCC 8003A1CC 440D2000 */   mfc1      $t5, $f4
    /* 3ADD0 8003A1D0 44812000 */  mtc1       $at, $f4
    /* 3ADD4 8003A1D4 240D0001 */  addiu      $t5, $zero, 0x1
    /* 3ADD8 8003A1D8 46040101 */  sub.s      $f4, $f0, $f4
    /* 3ADDC 8003A1DC 44CDF800 */  ctc1       $t5, $31
    /* 3ADE0 8003A1E0 00000000 */  nop
    /* 3ADE4 8003A1E4 46002124 */  cvt.w.s    $f4, $f4
    /* 3ADE8 8003A1E8 444DF800 */  cfc1       $t5, $31
    /* 3ADEC 8003A1EC 00000000 */  nop
    /* 3ADF0 8003A1F0 31AD0078 */  andi       $t5, $t5, 0x78
    /* 3ADF4 8003A1F4 15A00005 */  bnez       $t5, .L8003A20C
    /* 3ADF8 8003A1F8 00000000 */   nop
    /* 3ADFC 8003A1FC 440D2000 */  mfc1       $t5, $f4
    /* 3AE00 8003A200 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 3AE04 8003A204 10000007 */  b          .L8003A224
    /* 3AE08 8003A208 01A16825 */   or        $t5, $t5, $at
  .L8003A20C:
    /* 3AE0C 8003A20C 10000005 */  b          .L8003A224
    /* 3AE10 8003A210 240DFFFF */   addiu     $t5, $zero, -0x1
    /* 3AE14 8003A214 440D2000 */  mfc1       $t5, $f4
  .L8003A218:
    /* 3AE18 8003A218 00000000 */  nop
    /* 3AE1C 8003A21C 05A0FFFB */  bltz       $t5, .L8003A20C
    /* 3AE20 8003A220 00000000 */   nop
  .L8003A224:
    /* 3AE24 8003A224 44CCF800 */  ctc1       $t4, $31
    /* 3AE28 8003A228 AC6D0004 */  sw         $t5, 0x4($v1)
    /* 3AE2C 8003A22C 00601025 */  or         $v0, $v1, $zero
  .L8003A230:
    /* 3AE30 8003A230 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3AE34 8003A234 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3AE38 8003A238 03E00008 */  jr         $ra
    /* 3AE3C 8003A23C 00000000 */   nop
endlabel routeAddNode

/* finds the node of a curve point in a route search */
glabel routeFindNode
    /* 3AE40 8003A240 00A03825 */  or         $a3, $a1, $zero
    /* 3AE44 8003A244 84820020 */  lh         $v0, 0x20($a0)
    /* 3AE48 8003A248 00001825 */  or         $v1, $zero, $zero
    /* 3AE4C 8003A24C 58400010 */  blezl      $v0, .L8003A290
    /* 3AE50 8003A250 2402FFFF */   addiu     $v0, $zero, -0x1
    /* 3AE54 8003A254 8C850000 */  lw         $a1, 0x0($a0)
    /* 3AE58 8003A258 00037100 */  sll        $t6, $v1, 4
  .L8003A25C:
    /* 3AE5C 8003A25C 00AE2021 */  addu       $a0, $a1, $t6
    /* 3AE60 8003A260 8C8F0000 */  lw         $t7, 0x0($a0)
    /* 3AE64 8003A264 54EF0006 */  bnel       $a3, $t7, .L8003A280
    /* 3AE68 8003A268 24630001 */   addiu     $v1, $v1, 0x1
    /* 3AE6C 8003A26C 9098000E */  lbu        $t8, 0xE($a0)
    /* 3AE70 8003A270 00601025 */  or         $v0, $v1, $zero
    /* 3AE74 8003A274 03E00008 */  jr         $ra
    /* 3AE78 8003A278 ACD80000 */   sw        $t8, 0x0($a2)
    /* 3AE7C 8003A27C 24630001 */  addiu      $v1, $v1, 0x1
  .L8003A280:
    /* 3AE80 8003A280 0062082A */  slt        $at, $v1, $v0
    /* 3AE84 8003A284 5420FFF5 */  bnel       $at, $zero, .L8003A25C
    /* 3AE88 8003A288 00037100 */   sll       $t6, $v1, 4
    /* 3AE8C 8003A28C 2402FFFF */  addiu      $v0, $zero, -0x1
  .L8003A290:
    /* 3AE90 8003A290 03E00008 */  jr         $ra
    /* 3AE94 8003A294 00000000 */   nop
endlabel routeFindNode

/* Is this point the goal of the search? */
glabel routeIsGoal
    /* 3AE98 8003A298 8CA70000 */  lw         $a3, 0x0($a1)
    /* 3AE9C 8003A29C 8C820010 */  lw         $v0, 0x10($a0)
    /* 3AEA0 8003A2A0 24010022 */  addiu      $at, $zero, 0x22
    /* 3AEA4 8003A2A4 80E60019 */  lb         $a2, 0x19($a3)
    /* 3AEA8 8003A2A8 00401825 */  or         $v1, $v0, $zero
    /* 3AEAC 8003A2AC 10C10005 */  beq        $a2, $at, .L8003A2C4
    /* 3AEB0 8003A2B0 24010024 */   addiu     $at, $zero, 0x24
    /* 3AEB4 8003A2B4 10C1000E */  beq        $a2, $at, .L8003A2F0
    /* 3AEB8 8003A2B8 00671026 */   xor       $v0, $v1, $a3
    /* 3AEBC 8003A2BC 1000003A */  b          .L8003A3A8
    /* 3AEC0 8003A2C0 2C420001 */   sltiu     $v0, $v0, 0x1
  .L8003A2C4:
    /* 3AEC4 8003A2C4 8C440004 */  lw         $a0, 0x4($v0)
    /* 3AEC8 8003A2C8 00401825 */  or         $v1, $v0, $zero
    /* 3AECC 8003A2CC 10800003 */  beqz       $a0, .L8003A2DC
    /* 3AED0 8003A2D0 00E41026 */   xor       $v0, $a3, $a0
    /* 3AED4 8003A2D4 03E00008 */  jr         $ra
    /* 3AED8 8003A2D8 2C420001 */   sltiu     $v0, $v0, 0x1
  .L8003A2DC:
    /* 3AEDC 8003A2DC 94EE0004 */  lhu        $t6, 0x4($a3)
    /* 3AEE0 8003A2E0 946F0002 */  lhu        $t7, 0x2($v1)
    /* 3AEE4 8003A2E4 01CF1026 */  xor        $v0, $t6, $t7
    /* 3AEE8 8003A2E8 03E00008 */  jr         $ra
    /* 3AEEC 8003A2EC 2C420001 */   sltiu     $v0, $v0, 0x1
  .L8003A2F0:
    /* 3AEF0 8003A2F0 90A2000C */  lbu        $v0, 0xC($a1)
    /* 3AEF4 8003A2F4 30580080 */  andi       $t8, $v0, 0x80
    /* 3AEF8 8003A2F8 17000029 */  bnez       $t8, .L8003A3A0
    /* 3AEFC 8003A2FC 00000000 */   nop
    /* 3AF00 8003A300 90E60003 */  lbu        $a2, 0x3($a3)
    /* 3AF04 8003A304 50C00005 */  beql       $a2, $zero, .L8003A31C
    /* 3AF08 8003A308 8C990000 */   lw        $t9, 0x0($a0)
    /* 3AF0C 8003A30C 00661026 */  xor        $v0, $v1, $a2
    /* 3AF10 8003A310 03E00008 */  jr         $ra
    /* 3AF14 8003A314 2C420001 */   sltiu     $v0, $v0, 0x1
    /* 3AF18 8003A318 8C990000 */  lw         $t9, 0x0($a0)
  .L8003A31C:
    /* 3AF1C 8003A31C 00024100 */  sll        $t0, $v0, 4
    /* 3AF20 8003A320 8CE20014 */  lw         $v0, 0x14($a3)
    /* 3AF24 8003A324 03284821 */  addu       $t1, $t9, $t0
    /* 3AF28 8003A328 8D250000 */  lw         $a1, 0x0($t1)
    /* 3AF2C 8003A32C 8CAA001C */  lw         $t2, 0x1C($a1)
    /* 3AF30 8003A330 00A02025 */  or         $a0, $a1, $zero
    /* 3AF34 8003A334 544A0006 */  bnel       $v0, $t2, .L8003A350
    /* 3AF38 8003A338 8C8C0020 */   lw        $t4, 0x20($a0)
    /* 3AF3C 8003A33C 90AB0004 */  lbu        $t3, 0x4($a1)
    /* 3AF40 8003A340 006B1026 */  xor        $v0, $v1, $t3
    /* 3AF44 8003A344 03E00008 */  jr         $ra
    /* 3AF48 8003A348 2C420001 */   sltiu     $v0, $v0, 0x1
    /* 3AF4C 8003A34C 8C8C0020 */  lw         $t4, 0x20($a0)
  .L8003A350:
    /* 3AF50 8003A350 544C0006 */  bnel       $v0, $t4, .L8003A36C
    /* 3AF54 8003A354 8C8E0024 */   lw        $t6, 0x24($a0)
    /* 3AF58 8003A358 908D0005 */  lbu        $t5, 0x5($a0)
    /* 3AF5C 8003A35C 006D1026 */  xor        $v0, $v1, $t5
    /* 3AF60 8003A360 03E00008 */  jr         $ra
    /* 3AF64 8003A364 2C420001 */   sltiu     $v0, $v0, 0x1
    /* 3AF68 8003A368 8C8E0024 */  lw         $t6, 0x24($a0)
  .L8003A36C:
    /* 3AF6C 8003A36C 544E0006 */  bnel       $v0, $t6, .L8003A388
    /* 3AF70 8003A370 8C980028 */   lw        $t8, 0x28($a0)
    /* 3AF74 8003A374 908F0006 */  lbu        $t7, 0x6($a0)
    /* 3AF78 8003A378 006F1026 */  xor        $v0, $v1, $t7
    /* 3AF7C 8003A37C 03E00008 */  jr         $ra
    /* 3AF80 8003A380 2C420001 */   sltiu     $v0, $v0, 0x1
    /* 3AF84 8003A384 8C980028 */  lw         $t8, 0x28($a0)
  .L8003A388:
    /* 3AF88 8003A388 14580005 */  bne        $v0, $t8, .L8003A3A0
    /* 3AF8C 8003A38C 00000000 */   nop
    /* 3AF90 8003A390 90990007 */  lbu        $t9, 0x7($a0)
    /* 3AF94 8003A394 00791026 */  xor        $v0, $v1, $t9
    /* 3AF98 8003A398 03E00008 */  jr         $ra
    /* 3AF9C 8003A39C 2C420001 */   sltiu     $v0, $v0, 0x1
  .L8003A3A0:
    /* 3AFA0 8003A3A0 03E00008 */  jr         $ra
    /* 3AFA4 8003A3A4 00001025 */   or        $v0, $zero, $zero
  .L8003A3A8:
    /* 3AFA8 8003A3A8 03E00008 */  jr         $ra
    /* 3AFAC 8003A3AC 00000000 */   nop
endlabel routeIsGoal

/* DKR gzip_init; allocates the tables of the inflate routines. */
glabel rzipInit
    /* 3AFB0 8003A3B0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3AFB4 8003A3B4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3AFB8 8003A3B8 3C057F7F */  lui        $a1, (0x7F7F7FFF >> 16)
    /* 3AFBC 8003A3BC 34A57FFF */  ori        $a1, $a1, (0x7F7F7FFF & 0xFFFF)
    /* 3AFC0 8003A3C0 24044000 */  addiu      $a0, $zero, 0x4000
    /* 3AFC4 8003A3C4 0C005AAA */  jal        mmAlloc
    /* 3AFC8 8003A3C8 00003025 */   or        $a2, $zero, $zero
    /* 3AFCC 8003A3CC 3C018009 */  lui        $at, %hi(D_800918C0)
    /* 3AFD0 8003A3D0 3C057F7F */  lui        $a1, (0x7F7F7FFF >> 16)
    /* 3AFD4 8003A3D4 AC2218C0 */  sw         $v0, %lo(D_800918C0)($at)
    /* 3AFD8 8003A3D8 34A57FFF */  ori        $a1, $a1, (0x7F7F7FFF & 0xFFFF)
    /* 3AFDC 8003A3DC 24042800 */  addiu      $a0, $zero, 0x2800
    /* 3AFE0 8003A3E0 0C005AAA */  jal        mmAlloc
    /* 3AFE4 8003A3E4 00003025 */   or        $a2, $zero, $zero
    /* 3AFE8 8003A3E8 3C018009 */  lui        $at, %hi(D_800918B0)
    /* 3AFEC 8003A3EC AC2218B0 */  sw         $v0, %lo(D_800918B0)($at)
    /* 3AFF0 8003A3F0 24040020 */  addiu      $a0, $zero, 0x20
    /* 3AFF4 8003A3F4 240500FF */  addiu      $a1, $zero, 0xFF
    /* 3AFF8 8003A3F8 0C005AAA */  jal        mmAlloc
    /* 3AFFC 8003A3FC 00003025 */   or        $a2, $zero, $zero
    /* 3B000 8003A400 3C018009 */  lui        $at, %hi(D_800918B4)
    /* 3B004 8003A404 AC2218B4 */  sw         $v0, %lo(D_800918B4)($at)
    /* 3B008 8003A408 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3B00C 8003A40C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 3B010 8003A410 03E00008 */  jr         $ra
    /* 3B014 8003A414 00000000 */   nop
endlabel rzipInit

/* Little-endian 32-bit read. DKR 92% (byteswap32). */
glabel rzipReadSize
    /* 3B018 8003A418 908E0001 */  lbu        $t6, 0x1($a0)
    /* 3B01C 8003A41C 90830000 */  lbu        $v1, 0x0($a0)
    /* 3B020 8003A420 90980002 */  lbu        $t8, 0x2($a0)
    /* 3B024 8003A424 90880003 */  lbu        $t0, 0x3($a0)
    /* 3B028 8003A428 000E7A00 */  sll        $t7, $t6, 8
    /* 3B02C 8003A42C 006F1825 */  or         $v1, $v1, $t7
    /* 3B030 8003A430 0018CC00 */  sll        $t9, $t8, 16
    /* 3B034 8003A434 00791825 */  or         $v1, $v1, $t9
    /* 3B038 8003A438 00084E00 */  sll        $t1, $t0, 24
    /* 3B03C 8003A43C 24840003 */  addiu      $a0, $a0, 0x3
    /* 3B040 8003A440 00691025 */  or         $v0, $v1, $t1
    /* 3B044 8003A444 03E00008 */  jr         $ra
    /* 3B048 8003A448 00000000 */   nop
endlabel rzipReadSize

/* Reads the first 8 bytes of a packed file part and returns its unpacked size. */
glabel rzipReadFileSize
    /* 3B04C 8003A44C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3B050 8003A450 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3B054 8003A454 AFA40018 */  sw         $a0, 0x18($sp)
    /* 3B058 8003A458 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 3B05C 8003A45C 10C00009 */  beqz       $a2, .L8003A484
    /* 3B060 8003A460 3C048009 */   lui       $a0, %hi(D_800918B4)
    /* 3B064 8003A464 3C058009 */  lui        $a1, %hi(D_800918B4)
    /* 3B068 8003A468 8CA518B4 */  lw         $a1, %lo(D_800918B4)($a1)
    /* 3B06C 8003A46C 8FA40018 */  lw         $a0, 0x18($sp)
    /* 3B070 8003A470 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 3B074 8003A474 0C00DC91 */  jal        romReadFilePart
    /* 3B078 8003A478 24070008 */   addiu     $a3, $zero, 0x8
    /* 3B07C 8003A47C 10000006 */  b          .L8003A498
    /* 3B080 8003A480 00000000 */   nop
  .L8003A484:
    /* 3B084 8003A484 8C8418B4 */  lw         $a0, %lo(D_800918B4)($a0)
    /* 3B088 8003A488 8FA50018 */  lw         $a1, 0x18($sp)
    /* 3B08C 8003A48C 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 3B090 8003A490 0C0049B8 */  jal        queueReadFilePart
    /* 3B094 8003A494 24070008 */   addiu     $a3, $zero, 0x8
  .L8003A498:
    /* 3B098 8003A498 3C048009 */  lui        $a0, %hi(D_800918B4)
    /* 3B09C 8003A49C 0C00E906 */  jal        rzipReadSize
    /* 3B0A0 8003A4A0 8C8418B4 */   lw        $a0, %lo(D_800918B4)($a0)
    /* 3B0A4 8003A4A4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3B0A8 8003A4A8 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 3B0AC 8003A4AC 03E00008 */  jr         $ra
    /* 3B0B0 8003A4B0 00000000 */   nop
endlabel rzipReadFileSize

/* Unpacks a whole rzip stream; called by all loaders of packed files. */
glabel rzipUncompress
    /* 3B0B4 8003A4B4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3B0B8 8003A4B8 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3B0BC 8003A4BC 3C078009 */  lui        $a3, %hi(D_800918B8)
    /* 3B0C0 8003A4C0 24E718B8 */  addiu      $a3, $a3, %lo(D_800918B8)
    /* 3B0C4 8003A4C4 00A08025 */  or         $s0, $a1, $zero
    /* 3B0C8 8003A4C8 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3B0CC 8003A4CC AFA40020 */  sw         $a0, 0x20($sp)
    /* 3B0D0 8003A4D0 AFA60028 */  sw         $a2, 0x28($sp)
    /* 3B0D4 8003A4D4 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 3B0D8 8003A4D8 3C018009 */  lui        $at, %hi(D_800918BC)
    /* 3B0DC 8003A4DC 25CF0005 */  addiu      $t7, $t6, 0x5
    /* 3B0E0 8003A4E0 ACEF0000 */  sw         $t7, 0x0($a3)
    /* 3B0E4 8003A4E4 AC3018BC */  sw         $s0, %lo(D_800918BC)($at)
    /* 3B0E8 8003A4E8 3C01800B */  lui        $at, %hi(D_800B4934)
    /* 3B0EC 8003A4EC AC204934 */  sw         $zero, %lo(D_800B4934)($at)
    /* 3B0F0 8003A4F0 3C01800B */  lui        $at, %hi(D_800B4930)
    /* 3B0F4 8003A4F4 0C00EAD4 */  jal        rzipInflateBlock
    /* 3B0F8 8003A4F8 AC204930 */   sw        $zero, %lo(D_800B4930)($at)
    /* 3B0FC 8003A4FC 50400006 */  beql       $v0, $zero, .L8003A518
    /* 3B100 8003A500 8FA40028 */   lw        $a0, 0x28($sp)
  .L8003A504:
    /* 3B104 8003A504 0C00EAD4 */  jal        rzipInflateBlock
    /* 3B108 8003A508 00000000 */   nop
    /* 3B10C 8003A50C 1440FFFD */  bnez       $v0, .L8003A504
    /* 3B110 8003A510 00000000 */   nop
    /* 3B114 8003A514 8FA40028 */  lw         $a0, 0x28($sp)
  .L8003A518:
    /* 3B118 8003A518 2401FFFF */  addiu      $at, $zero, -0x1
    /* 3B11C 8003A51C 02001025 */  or         $v0, $s0, $zero
    /* 3B120 8003A520 10810001 */  beq        $a0, $at, .L8003A528
    /* 3B124 8003A524 8FBF001C */   lw        $ra, 0x1C($sp)
  .L8003A528:
    /* 3B128 8003A528 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3B12C 8003A52C 03E00008 */  jr         $ra
    /* 3B130 8003A530 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel rzipUncompress

/* DKR 85% (gzip_huft_build). */
glabel rzipHuftBuild
    /* 3B134 8003A534 27BDFA08 */  addiu      $sp, $sp, -0x5F8
    /* 3B138 8003A538 AFB20020 */  sw         $s2, 0x20($sp)
    /* 3B13C 8003A53C AFB1001C */  sw         $s1, 0x1C($sp)
    /* 3B140 8003A540 27B105B0 */  addiu      $s1, $sp, 0x5B0
    /* 3B144 8003A544 00809025 */  or         $s2, $a0, $zero
    /* 3B148 8003A548 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 3B14C 8003A54C AFBE0038 */  sw         $fp, 0x38($sp)
    /* 3B150 8003A550 AFB70034 */  sw         $s7, 0x34($sp)
    /* 3B154 8003A554 AFB60030 */  sw         $s6, 0x30($sp)
    /* 3B158 8003A558 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 3B15C 8003A55C AFB40028 */  sw         $s4, 0x28($sp)
    /* 3B160 8003A560 AFB30024 */  sw         $s3, 0x24($sp)
    /* 3B164 8003A564 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3B168 8003A568 AFA505FC */  sw         $a1, 0x5FC($sp)
    /* 3B16C 8003A56C AFA60600 */  sw         $a2, 0x600($sp)
    /* 3B170 8003A570 AFA70604 */  sw         $a3, 0x604($sp)
    /* 3B174 8003A574 02202025 */  or         $a0, $s1, $zero
    /* 3B178 8003A578 0C01F3F8 */  jal        bzero
    /* 3B17C 8003A57C 24050044 */   addiu     $a1, $zero, 0x44
    /* 3B180 8003A580 8FAE05FC */  lw         $t6, 0x5FC($sp)
    /* 3B184 8003A584 0240F025 */  or         $fp, $s2, $zero
    /* 3B188 8003A588 24070001 */  addiu      $a3, $zero, 0x1
    /* 3B18C 8003A58C 31C20003 */  andi       $v0, $t6, 0x3
    /* 3B190 8003A590 00021023 */  negu       $v0, $v0
    /* 3B194 8003A594 1040000D */  beqz       $v0, .L8003A5CC
    /* 3B198 8003A598 01C0F825 */   or        $ra, $t6, $zero
    /* 3B19C 8003A59C 004E1821 */  addu       $v1, $v0, $t6
  .L8003A5A0:
    /* 3B1A0 8003A5A0 8FCF0000 */  lw         $t7, 0x0($fp)
    /* 3B1A4 8003A5A4 27FFFFFF */  addiu      $ra, $ra, -0x1
    /* 3B1A8 8003A5A8 27DE0004 */  addiu      $fp, $fp, 0x4
    /* 3B1AC 8003A5AC 000FC080 */  sll        $t8, $t7, 2
    /* 3B1B0 8003A5B0 02381021 */  addu       $v0, $s1, $t8
    /* 3B1B4 8003A5B4 8C590000 */  lw         $t9, 0x0($v0)
    /* 3B1B8 8003A5B8 272E0001 */  addiu      $t6, $t9, 0x1
    /* 3B1BC 8003A5BC 147FFFF8 */  bne        $v1, $ra, .L8003A5A0
    /* 3B1C0 8003A5C0 AC4E0000 */   sw        $t6, 0x0($v0)
    /* 3B1C4 8003A5C4 53E0001D */  beql       $ra, $zero, .L8003A63C
    /* 3B1C8 8003A5C8 8FAF05FC */   lw        $t7, 0x5FC($sp)
  .L8003A5CC:
    /* 3B1CC 8003A5CC 8FCF0000 */  lw         $t7, 0x0($fp)
    /* 3B1D0 8003A5D0 27FFFFFC */  addiu      $ra, $ra, -0x4
    /* 3B1D4 8003A5D4 27DE0010 */  addiu      $fp, $fp, 0x10
    /* 3B1D8 8003A5D8 000FC080 */  sll        $t8, $t7, 2
    /* 3B1DC 8003A5DC 02381021 */  addu       $v0, $s1, $t8
    /* 3B1E0 8003A5E0 8C590000 */  lw         $t9, 0x0($v0)
    /* 3B1E4 8003A5E4 272E0001 */  addiu      $t6, $t9, 0x1
    /* 3B1E8 8003A5E8 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 3B1EC 8003A5EC 8FCFFFF4 */  lw         $t7, -0xC($fp)
    /* 3B1F0 8003A5F0 000FC080 */  sll        $t8, $t7, 2
    /* 3B1F4 8003A5F4 02381021 */  addu       $v0, $s1, $t8
    /* 3B1F8 8003A5F8 8C590000 */  lw         $t9, 0x0($v0)
    /* 3B1FC 8003A5FC 272E0001 */  addiu      $t6, $t9, 0x1
    /* 3B200 8003A600 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 3B204 8003A604 8FCFFFF8 */  lw         $t7, -0x8($fp)
    /* 3B208 8003A608 000FC080 */  sll        $t8, $t7, 2
    /* 3B20C 8003A60C 02381021 */  addu       $v0, $s1, $t8
    /* 3B210 8003A610 8C590000 */  lw         $t9, 0x0($v0)
    /* 3B214 8003A614 272E0001 */  addiu      $t6, $t9, 0x1
    /* 3B218 8003A618 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 3B21C 8003A61C 8FCFFFFC */  lw         $t7, -0x4($fp)
    /* 3B220 8003A620 000FC080 */  sll        $t8, $t7, 2
    /* 3B224 8003A624 02381021 */  addu       $v0, $s1, $t8
    /* 3B228 8003A628 8C590000 */  lw         $t9, 0x0($v0)
    /* 3B22C 8003A62C 272E0001 */  addiu      $t6, $t9, 0x1
    /* 3B230 8003A630 17E0FFE6 */  bnez       $ra, .L8003A5CC
    /* 3B234 8003A634 AC4E0000 */   sw        $t6, 0x0($v0)
    /* 3B238 8003A638 8FAF05FC */  lw         $t7, 0x5FC($sp)
  .L8003A63C:
    /* 3B23C 8003A63C 8FB805B0 */  lw         $t8, 0x5B0($sp)
    /* 3B240 8003A640 8FA50610 */  lw         $a1, 0x610($sp)
    /* 3B244 8003A644 27A405B4 */  addiu      $a0, $sp, 0x5B4
    /* 3B248 8003A648 15F80006 */  bne        $t7, $t8, .L8003A664
    /* 3B24C 8003A64C 24020011 */   addiu     $v0, $zero, 0x11
    /* 3B250 8003A650 8FB5060C */  lw         $s5, 0x60C($sp)
    /* 3B254 8003A654 8FA50610 */  lw         $a1, 0x610($sp)
    /* 3B258 8003A658 AEA00000 */  sw         $zero, 0x0($s5)
    /* 3B25C 8003A65C 1000012F */  b          .L8003AB1C
    /* 3B260 8003A660 ACA00000 */   sw        $zero, 0x0($a1)
  .L8003A664:
    /* 3B264 8003A664 8CB00000 */  lw         $s0, 0x0($a1)
  .L8003A668:
    /* 3B268 8003A668 8C990000 */  lw         $t9, 0x0($a0)
    /* 3B26C 8003A66C 57200005 */  bnel       $t9, $zero, .L8003A684
    /* 3B270 8003A670 0207082B */   sltu      $at, $s0, $a3
    /* 3B274 8003A674 24E70001 */  addiu      $a3, $a3, 0x1
    /* 3B278 8003A678 14E2FFFB */  bne        $a3, $v0, .L8003A668
    /* 3B27C 8003A67C 24840004 */   addiu     $a0, $a0, 0x4
    /* 3B280 8003A680 0207082B */  sltu       $at, $s0, $a3
  .L8003A684:
    /* 3B284 8003A684 10200002 */  beqz       $at, .L8003A690
    /* 3B288 8003A688 00E0A025 */   or        $s4, $a3, $zero
    /* 3B28C 8003A68C 00E08025 */  or         $s0, $a3, $zero
  .L8003A690:
    /* 3B290 8003A690 241F0010 */  addiu      $ra, $zero, 0x10
    /* 3B294 8003A694 27A305F0 */  addiu      $v1, $sp, 0x5F0
  .L8003A698:
    /* 3B298 8003A698 8C6E0000 */  lw         $t6, 0x0($v1)
    /* 3B29C 8003A69C 55C00005 */  bnel       $t6, $zero, .L8003A6B4
    /* 3B2A0 8003A6A0 03F0082B */   sltu      $at, $ra, $s0
    /* 3B2A4 8003A6A4 27FFFFFF */  addiu      $ra, $ra, -0x1
    /* 3B2A8 8003A6A8 17E0FFFB */  bnez       $ra, .L8003A698
    /* 3B2AC 8003A6AC 2463FFFC */   addiu     $v1, $v1, -0x4
    /* 3B2B0 8003A6B0 03F0082B */  sltu       $at, $ra, $s0
  .L8003A6B4:
    /* 3B2B4 8003A6B4 10200002 */  beqz       $at, .L8003A6C0
    /* 3B2B8 8003A6B8 AFBF05A8 */   sw        $ra, 0x5A8($sp)
    /* 3B2BC 8003A6BC 03E08025 */  or         $s0, $ra, $zero
  .L8003A6C0:
    /* 3B2C0 8003A6C0 240F0001 */  addiu      $t7, $zero, 0x1
    /* 3B2C4 8003A6C4 00FF082B */  sltu       $at, $a3, $ra
    /* 3B2C8 8003A6C8 ACB00000 */  sw         $s0, 0x0($a1)
    /* 3B2CC 8003A6CC 1020000B */  beqz       $at, .L8003A6FC
    /* 3B2D0 8003A6D0 00EF1004 */   sllv      $v0, $t7, $a3
    /* 3B2D4 8003A6D4 001FC080 */  sll        $t8, $ra, 2
    /* 3B2D8 8003A6D8 27B905B0 */  addiu      $t9, $sp, 0x5B0
    /* 3B2DC 8003A6DC 03192821 */  addu       $a1, $t8, $t9
  .L8003A6E0:
    /* 3B2E0 8003A6E0 8C8E0000 */  lw         $t6, 0x0($a0)
    /* 3B2E4 8003A6E4 24840004 */  addiu      $a0, $a0, 0x4
    /* 3B2E8 8003A6E8 0085082B */  sltu       $at, $a0, $a1
    /* 3B2EC 8003A6EC 004E1023 */  subu       $v0, $v0, $t6
    /* 3B2F0 8003A6F0 00027840 */  sll        $t7, $v0, 1
    /* 3B2F4 8003A6F4 1420FFFA */  bnez       $at, .L8003A6E0
    /* 3B2F8 8003A6F8 01E01025 */   or        $v0, $t7, $zero
  .L8003A6FC:
    /* 3B2FC 8003A6FC 8C640000 */  lw         $a0, 0x0($v1)
    /* 3B300 8003A700 27FFFFFF */  addiu      $ra, $ra, -0x1
    /* 3B304 8003A704 00003825 */  or         $a3, $zero, $zero
    /* 3B308 8003A708 00441023 */  subu       $v0, $v0, $a0
    /* 3B30C 8003A70C 0082C021 */  addu       $t8, $a0, $v0
    /* 3B310 8003A710 AC780000 */  sw         $t8, 0x0($v1)
    /* 3B314 8003A714 AFA00080 */  sw         $zero, 0x80($sp)
    /* 3B318 8003A718 27BE05B4 */  addiu      $fp, $sp, 0x5B4
    /* 3B31C 8003A71C 27A60084 */  addiu      $a2, $sp, 0x84
    /* 3B320 8003A720 13E00022 */  beqz       $ra, .L8003A7AC
    /* 3B324 8003A724 2463FFFC */   addiu     $v1, $v1, -0x4
    /* 3B328 8003A728 33E50003 */  andi       $a1, $ra, 0x3
    /* 3B32C 8003A72C 00052823 */  negu       $a1, $a1
    /* 3B330 8003A730 10A0000D */  beqz       $a1, .L8003A768
    /* 3B334 8003A734 00BF1021 */   addu      $v0, $a1, $ra
    /* 3B338 8003A738 0002C880 */  sll        $t9, $v0, 2
    /* 3B33C 8003A73C 27AE05B0 */  addiu      $t6, $sp, 0x5B0
    /* 3B340 8003A740 032E2021 */  addu       $a0, $t9, $t6
  .L8003A744:
    /* 3B344 8003A744 8FCF0000 */  lw         $t7, 0x0($fp)
    /* 3B348 8003A748 2463FFFC */  addiu      $v1, $v1, -0x4
    /* 3B34C 8003A74C 24C60004 */  addiu      $a2, $a2, 0x4
    /* 3B350 8003A750 00EF3821 */  addu       $a3, $a3, $t7
    /* 3B354 8003A754 ACC7FFFC */  sw         $a3, -0x4($a2)
    /* 3B358 8003A758 1483FFFA */  bne        $a0, $v1, .L8003A744
    /* 3B35C 8003A75C 27DE0004 */   addiu     $fp, $fp, 0x4
    /* 3B360 8003A760 27B805B0 */  addiu      $t8, $sp, 0x5B0
    /* 3B364 8003A764 10780011 */  beq        $v1, $t8, .L8003A7AC
  .L8003A768:
    /* 3B368 8003A768 27A205B0 */   addiu     $v0, $sp, 0x5B0
  .L8003A76C:
    /* 3B36C 8003A76C 8FD90000 */  lw         $t9, 0x0($fp)
    /* 3B370 8003A770 2463FFF0 */  addiu      $v1, $v1, -0x10
    /* 3B374 8003A774 24C60010 */  addiu      $a2, $a2, 0x10
    /* 3B378 8003A778 00F93821 */  addu       $a3, $a3, $t9
    /* 3B37C 8003A77C ACC7FFF0 */  sw         $a3, -0x10($a2)
    /* 3B380 8003A780 8FCE0004 */  lw         $t6, 0x4($fp)
    /* 3B384 8003A784 27DE0010 */  addiu      $fp, $fp, 0x10
    /* 3B388 8003A788 00EE3821 */  addu       $a3, $a3, $t6
    /* 3B38C 8003A78C ACC7FFF4 */  sw         $a3, -0xC($a2)
    /* 3B390 8003A790 8FCFFFF8 */  lw         $t7, -0x8($fp)
    /* 3B394 8003A794 00EF3821 */  addu       $a3, $a3, $t7
    /* 3B398 8003A798 ACC7FFF8 */  sw         $a3, -0x8($a2)
    /* 3B39C 8003A79C 8FD8FFFC */  lw         $t8, -0x4($fp)
    /* 3B3A0 8003A7A0 00F83821 */  addu       $a3, $a3, $t8
    /* 3B3A4 8003A7A4 1462FFF1 */  bne        $v1, $v0, .L8003A76C
    /* 3B3A8 8003A7A8 ACC7FFFC */   sw        $a3, -0x4($a2)
  .L8003A7AC:
    /* 3B3AC 8003A7AC 0240F025 */  or         $fp, $s2, $zero
    /* 3B3B0 8003A7B0 0000F825 */  or         $ra, $zero, $zero
    /* 3B3B4 8003A7B4 27A5007C */  addiu      $a1, $sp, 0x7C
    /* 3B3B8 8003A7B8 27A400C4 */  addiu      $a0, $sp, 0xC4
    /* 3B3BC 8003A7BC 8FC70000 */  lw         $a3, 0x0($fp)
  .L8003A7C0:
    /* 3B3C0 8003A7C0 27DE0004 */  addiu      $fp, $fp, 0x4
    /* 3B3C4 8003A7C4 10E00008 */  beqz       $a3, .L8003A7E8
    /* 3B3C8 8003A7C8 0007C880 */   sll       $t9, $a3, 2
    /* 3B3CC 8003A7CC 00B91021 */  addu       $v0, $a1, $t9
    /* 3B3D0 8003A7D0 8C430000 */  lw         $v1, 0x0($v0)
    /* 3B3D4 8003A7D4 00037080 */  sll        $t6, $v1, 2
    /* 3B3D8 8003A7D8 008E7821 */  addu       $t7, $a0, $t6
    /* 3B3DC 8003A7DC ADFF0000 */  sw         $ra, 0x0($t7)
    /* 3B3E0 8003A7E0 24780001 */  addiu      $t8, $v1, 0x1
    /* 3B3E4 8003A7E4 AC580000 */  sw         $t8, 0x0($v0)
  .L8003A7E8:
    /* 3B3E8 8003A7E8 8FB905FC */  lw         $t9, 0x5FC($sp)
    /* 3B3EC 8003A7EC 27FF0001 */  addiu      $ra, $ra, 0x1
    /* 3B3F0 8003A7F0 03F9082B */  sltu       $at, $ra, $t9
    /* 3B3F4 8003A7F4 5420FFF2 */  bnel       $at, $zero, .L8003A7C0
    /* 3B3F8 8003A7F8 8FC70000 */   lw        $a3, 0x0($fp)
    /* 3B3FC 8003A7FC 8FAE05A8 */  lw         $t6, 0x5A8($sp)
    /* 3B400 8003A800 0000F825 */  or         $ra, $zero, $zero
    /* 3B404 8003A804 AFA0007C */  sw         $zero, 0x7C($sp)
    /* 3B408 8003A808 01D4082A */  slt        $at, $t6, $s4
    /* 3B40C 8003A80C 0080F025 */  or         $fp, $a0, $zero
    /* 3B410 8003A810 240CFFFF */  addiu      $t4, $zero, -0x1
    /* 3B414 8003A814 00105023 */  negu       $t2, $s0
    /* 3B418 8003A818 AFA00544 */  sw         $zero, 0x544($sp)
    /* 3B41C 8003A81C 00003025 */  or         $a2, $zero, $zero
    /* 3B420 8003A820 142000BE */  bnez       $at, .L8003AB1C
    /* 3B424 8003A824 00004025 */   or        $t0, $zero, $zero
    /* 3B428 8003A828 00147880 */  sll        $t7, $s4, 2
    /* 3B42C 8003A82C 27B805B0 */  addiu      $t8, $sp, 0x5B0
    /* 3B430 8003A830 3C178009 */  lui        $s7, %hi(D_800918B0)
    /* 3B434 8003A834 3C12800B */  lui        $s2, %hi(D_800B4938)
    /* 3B438 8003A838 26524938 */  addiu      $s2, $s2, %lo(D_800B4938)
    /* 3B43C 8003A83C 26F718B0 */  addiu      $s7, $s7, %lo(D_800918B0)
    /* 3B440 8003A840 01F81021 */  addu       $v0, $t7, $t8
    /* 3B444 8003A844 8FB5060C */  lw         $s5, 0x60C($sp)
    /* 3B448 8003A848 27B30584 */  addiu      $s3, $sp, 0x584
    /* 3B44C 8003A84C 8C560000 */  lw         $s6, 0x0($v0)
  .L8003A850:
    /* 3B450 8003A850 000C6880 */  sll        $t5, $t4, 2
    /* 3B454 8003A854 27B9007C */  addiu      $t9, $sp, 0x7C
    /* 3B458 8003A858 02C02825 */  or         $a1, $s6, $zero
    /* 3B45C 8003A85C 12C000A8 */  beqz       $s6, .L8003AB00
    /* 3B460 8003A860 26D6FFFF */   addiu     $s6, $s6, -0x1
    /* 3B464 8003A864 8FAE05FC */  lw         $t6, 0x5FC($sp)
    /* 3B468 8003A868 01B95821 */  addu       $t3, $t5, $t9
    /* 3B46C 8003A86C 27B800C4 */  addiu      $t8, $sp, 0xC4
    /* 3B470 8003A870 000E7880 */  sll        $t7, $t6, 2
    /* 3B474 8003A874 01F8C821 */  addu       $t9, $t7, $t8
    /* 3B478 8003A878 240F0001 */  addiu      $t7, $zero, 0x1
    /* 3B47C 8003A87C 268E001F */  addiu      $t6, $s4, 0x1F
    /* 3B480 8003A880 01CFC004 */  sllv       $t8, $t7, $t6
    /* 3B484 8003A884 AFB80040 */  sw         $t8, 0x40($sp)
    /* 3B488 8003A888 AFB90044 */  sw         $t9, 0x44($sp)
    /* 3B48C 8003A88C AFA2005C */  sw         $v0, 0x5C($sp)
  .L8003A890:
    /* 3B490 8003A890 01501821 */  addu       $v1, $t2, $s0
    /* 3B494 8003A894 0074082A */  slt        $at, $v1, $s4
    /* 3B498 8003A898 10200047 */  beqz       $at, .L8003A9B8
    /* 3B49C 8003A89C 26D10001 */   addiu     $s1, $s6, 0x1
    /* 3B4A0 8003A8A0 27B90544 */  addiu      $t9, $sp, 0x544
    /* 3B4A4 8003A8A4 01B94821 */  addu       $t1, $t5, $t9
    /* 3B4A8 8003A8A8 8FAF05A8 */  lw         $t7, 0x5A8($sp)
  .L8003A8AC:
    /* 3B4AC 8003A8AC 258C0001 */  addiu      $t4, $t4, 0x1
    /* 3B4B0 8003A8B0 25AD0004 */  addiu      $t5, $t5, 0x4
    /* 3B4B4 8003A8B4 01E34023 */  subu       $t0, $t7, $v1
    /* 3B4B8 8003A8B8 0208082B */  sltu       $at, $s0, $t0
    /* 3B4BC 8003A8BC 25290004 */  addiu      $t1, $t1, 0x4
    /* 3B4C0 8003A8C0 256B0004 */  addiu      $t3, $t3, 0x4
    /* 3B4C4 8003A8C4 10200002 */  beqz       $at, .L8003A8D0
    /* 3B4C8 8003A8C8 00605025 */   or        $t2, $v1, $zero
    /* 3B4CC 8003A8CC 02004025 */  or         $t0, $s0, $zero
  .L8003A8D0:
    /* 3B4D0 8003A8D0 028A1023 */  subu       $v0, $s4, $t2
    /* 3B4D4 8003A8D4 240E0001 */  addiu      $t6, $zero, 0x1
    /* 3B4D8 8003A8D8 004E2004 */  sllv       $a0, $t6, $v0
    /* 3B4DC 8003A8DC 0224082B */  sltu       $at, $s1, $a0
    /* 3B4E0 8003A8E0 10200013 */  beqz       $at, .L8003A930
    /* 3B4E4 8003A8E4 00403825 */   or        $a3, $v0, $zero
    /* 3B4E8 8003A8E8 24470001 */  addiu      $a3, $v0, 0x1
    /* 3B4EC 8003A8EC 00961823 */  subu       $v1, $a0, $s6
    /* 3B4F0 8003A8F0 0014C080 */  sll        $t8, $s4, 2
    /* 3B4F4 8003A8F4 27B905B0 */  addiu      $t9, $sp, 0x5B0
    /* 3B4F8 8003A8F8 00E8082B */  sltu       $at, $a3, $t0
    /* 3B4FC 8003A8FC 2463FFFF */  addiu      $v1, $v1, -0x1
    /* 3B500 8003A900 1020000B */  beqz       $at, .L8003A930
    /* 3B504 8003A904 03193021 */   addu      $a2, $t8, $t9
  .L8003A908:
    /* 3B508 8003A908 8CC40004 */  lw         $a0, 0x4($a2)
    /* 3B50C 8003A90C 00031040 */  sll        $v0, $v1, 1
    /* 3B510 8003A910 24C60004 */  addiu      $a2, $a2, 0x4
    /* 3B514 8003A914 0082082B */  sltu       $at, $a0, $v0
    /* 3B518 8003A918 50200006 */  beql       $at, $zero, .L8003A934
    /* 3B51C 8003A91C 8E430000 */   lw        $v1, 0x0($s2)
    /* 3B520 8003A920 24E70001 */  addiu      $a3, $a3, 0x1
    /* 3B524 8003A924 00E8082B */  sltu       $at, $a3, $t0
    /* 3B528 8003A928 1420FFF7 */  bnez       $at, .L8003A908
    /* 3B52C 8003A92C 00441823 */   subu      $v1, $v0, $a0
  .L8003A930:
    /* 3B530 8003A930 8E430000 */  lw         $v1, 0x0($s2)
  .L8003A934:
    /* 3B534 8003A934 8EF80000 */  lw         $t8, 0x0($s7)
    /* 3B538 8003A938 240F0001 */  addiu      $t7, $zero, 0x1
    /* 3B53C 8003A93C 00EF4004 */  sllv       $t0, $t7, $a3
    /* 3B540 8003A940 000370C0 */  sll        $t6, $v1, 3
    /* 3B544 8003A944 0068C821 */  addu       $t9, $v1, $t0
    /* 3B548 8003A948 272F0001 */  addiu      $t7, $t9, 0x1
    /* 3B54C 8003A94C 01D83021 */  addu       $a2, $t6, $t8
    /* 3B550 8003A950 AE4F0000 */  sw         $t7, 0x0($s2)
    /* 3B554 8003A954 24C40008 */  addiu      $a0, $a2, 0x8
    /* 3B558 8003A958 AEA40000 */  sw         $a0, 0x0($s5)
    /* 3B55C 8003A95C ACC00004 */  sw         $zero, 0x4($a2)
    /* 3B560 8003A960 24D50004 */  addiu      $s5, $a2, 0x4
    /* 3B564 8003A964 00803025 */  or         $a2, $a0, $zero
    /* 3B568 8003A968 1180000F */  beqz       $t4, .L8003A9A8
    /* 3B56C 8003A96C AD240000 */   sw        $a0, 0x0($t1)
    /* 3B570 8003A970 AD7F0000 */  sw         $ra, 0x0($t3)
    /* 3B574 8003A974 24EE0010 */  addiu      $t6, $a3, 0x10
    /* 3B578 8003A978 A3B00585 */  sb         $s0, 0x585($sp)
    /* 3B57C 8003A97C A3AE0584 */  sb         $t6, 0x584($sp)
    /* 3B580 8003A980 AFA40588 */  sw         $a0, 0x588($sp)
    /* 3B584 8003A984 8D38FFFC */  lw         $t8, -0x4($t1)
    /* 3B588 8003A988 0150C823 */  subu       $t9, $t2, $s0
    /* 3B58C 8003A98C 8E610000 */  lw         $at, 0x0($s3)
    /* 3B590 8003A990 033F7806 */  srlv       $t7, $ra, $t9
    /* 3B594 8003A994 000F70C0 */  sll        $t6, $t7, 3
    /* 3B598 8003A998 030EC821 */  addu       $t9, $t8, $t6
    /* 3B59C 8003A99C AF210000 */  sw         $at, 0x0($t9)
    /* 3B5A0 8003A9A0 8E6E0004 */  lw         $t6, 0x4($s3)
    /* 3B5A4 8003A9A4 AF2E0004 */  sw         $t6, 0x4($t9)
  .L8003A9A8:
    /* 3B5A8 8003A9A8 01501821 */  addu       $v1, $t2, $s0
    /* 3B5AC 8003A9AC 0074082A */  slt        $at, $v1, $s4
    /* 3B5B0 8003A9B0 5420FFBE */  bnel       $at, $zero, .L8003A8AC
    /* 3B5B4 8003A9B4 8FAF05A8 */   lw        $t7, 0x5A8($sp)
  .L8003A9B8:
    /* 3B5B8 8003A9B8 8FAF0044 */  lw         $t7, 0x44($sp)
    /* 3B5BC 8003A9BC 24180001 */  addiu      $t8, $zero, 0x1
    /* 3B5C0 8003A9C0 028A1823 */  subu       $v1, $s4, $t2
    /* 3B5C4 8003A9C4 01582804 */  sllv       $a1, $t8, $t2
    /* 3B5C8 8003A9C8 03CF082B */  sltu       $at, $fp, $t7
    /* 3B5CC 8003A9CC A3A30585 */  sb         $v1, 0x585($sp)
    /* 3B5D0 8003A9D0 14200004 */  bnez       $at, .L8003A9E4
    /* 3B5D4 8003A9D4 24A5FFFF */   addiu     $a1, $a1, -0x1
    /* 3B5D8 8003A9D8 24190063 */  addiu      $t9, $zero, 0x63
    /* 3B5DC 8003A9DC 10000020 */  b          .L8003AA60
    /* 3B5E0 8003A9E0 A3B90584 */   sb        $t9, 0x584($sp)
  .L8003A9E4:
    /* 3B5E4 8003A9E4 8FC20000 */  lw         $v0, 0x0($fp)
    /* 3B5E8 8003A9E8 8FAE0600 */  lw         $t6, 0x600($sp)
    /* 3B5EC 8003A9EC 8FA40600 */  lw         $a0, 0x600($sp)
    /* 3B5F0 8003A9F0 8FB80608 */  lw         $t8, 0x608($sp)
    /* 3B5F4 8003A9F4 004E082B */  sltu       $at, $v0, $t6
    /* 3B5F8 8003A9F8 1020000B */  beqz       $at, .L8003AA28
    /* 3B5FC 8003A9FC 2C410100 */   sltiu     $at, $v0, 0x100
    /* 3B600 8003AA00 10200004 */  beqz       $at, .L8003AA14
    /* 3B604 8003AA04 240F000F */   addiu     $t7, $zero, 0xF
    /* 3B608 8003AA08 24180010 */  addiu      $t8, $zero, 0x10
    /* 3B60C 8003AA0C 10000002 */  b          .L8003AA18
    /* 3B610 8003AA10 A3B80584 */   sb        $t8, 0x584($sp)
  .L8003AA14:
    /* 3B614 8003AA14 A3AF0584 */  sb         $t7, 0x584($sp)
  .L8003AA18:
    /* 3B618 8003AA18 8FD90000 */  lw         $t9, 0x0($fp)
    /* 3B61C 8003AA1C 27DE0004 */  addiu      $fp, $fp, 0x4
    /* 3B620 8003AA20 1000000F */  b          .L8003AA60
    /* 3B624 8003AA24 A7B90588 */   sh        $t9, 0x588($sp)
  .L8003AA28:
    /* 3B628 8003AA28 00447023 */  subu       $t6, $v0, $a0
    /* 3B62C 8003AA2C 01D87821 */  addu       $t7, $t6, $t8
    /* 3B630 8003AA30 91F90000 */  lbu        $t9, 0x0($t7)
    /* 3B634 8003AA34 8FAE0604 */  lw         $t6, 0x604($sp)
    /* 3B638 8003AA38 27DE0004 */  addiu      $fp, $fp, 0x4
    /* 3B63C 8003AA3C A3B90584 */  sb         $t9, 0x584($sp)
    /* 3B640 8003AA40 8FD8FFFC */  lw         $t8, -0x4($fp)
    /* 3B644 8003AA44 00187840 */  sll        $t7, $t8, 1
    /* 3B648 8003AA48 0004C040 */  sll        $t8, $a0, 1
    /* 3B64C 8003AA4C 01CFC821 */  addu       $t9, $t6, $t7
    /* 3B650 8003AA50 00187023 */  negu       $t6, $t8
    /* 3B654 8003AA54 032E7821 */  addu       $t7, $t9, $t6
    /* 3B658 8003AA58 95F80000 */  lhu        $t8, 0x0($t7)
    /* 3B65C 8003AA5C A7B80588 */  sh         $t8, 0x588($sp)
  .L8003AA60:
    /* 3B660 8003AA60 015F3806 */  srlv       $a3, $ra, $t2
    /* 3B664 8003AA64 00E8082B */  sltu       $at, $a3, $t0
    /* 3B668 8003AA68 1020000B */  beqz       $at, .L8003AA98
    /* 3B66C 8003AA6C 24190001 */   addiu     $t9, $zero, 0x1
    /* 3B670 8003AA70 00791004 */  sllv       $v0, $t9, $v1
  .L8003AA74:
    /* 3B674 8003AA74 8E610000 */  lw         $at, 0x0($s3)
    /* 3B678 8003AA78 000770C0 */  sll        $t6, $a3, 3
    /* 3B67C 8003AA7C 00CE7821 */  addu       $t7, $a2, $t6
    /* 3B680 8003AA80 ADE10000 */  sw         $at, 0x0($t7)
    /* 3B684 8003AA84 8E790004 */  lw         $t9, 0x4($s3)
    /* 3B688 8003AA88 00E23821 */  addu       $a3, $a3, $v0
    /* 3B68C 8003AA8C 00E8082B */  sltu       $at, $a3, $t0
    /* 3B690 8003AA90 1420FFF8 */  bnez       $at, .L8003AA74
    /* 3B694 8003AA94 ADF90004 */   sw        $t9, 0x4($t7)
  .L8003AA98:
    /* 3B698 8003AA98 8FA70040 */  lw         $a3, 0x40($sp)
    /* 3B69C 8003AA9C 8D620000 */  lw         $v0, 0x0($t3)
    /* 3B6A0 8003AAA0 03E77024 */  and        $t6, $ra, $a3
    /* 3B6A4 8003AAA4 11C00005 */  beqz       $t6, .L8003AABC
  .L8003AAA8:
    /* 3B6A8 8003AAA8 0007C042 */   srl       $t8, $a3, 1
    /* 3B6AC 8003AAAC 03E7F826 */  xor        $ra, $ra, $a3
    /* 3B6B0 8003AAB0 03F87824 */  and        $t7, $ra, $t8
    /* 3B6B4 8003AAB4 15E0FFFC */  bnez       $t7, .L8003AAA8
    /* 3B6B8 8003AAB8 03003825 */   or        $a3, $t8, $zero
  .L8003AABC:
    /* 3B6BC 8003AABC 03E7F826 */  xor        $ra, $ra, $a3
    /* 3B6C0 8003AAC0 03E5C824 */  and        $t9, $ra, $a1
    /* 3B6C4 8003AAC4 1322000B */  beq        $t9, $v0, .L8003AAF4
    /* 3B6C8 8003AAC8 02C02825 */   or        $a1, $s6, $zero
  .L8003AACC:
    /* 3B6CC 8003AACC 01505023 */  subu       $t2, $t2, $s0
    /* 3B6D0 8003AAD0 240E0001 */  addiu      $t6, $zero, 0x1
    /* 3B6D4 8003AAD4 014EC004 */  sllv       $t8, $t6, $t2
    /* 3B6D8 8003AAD8 8D6EFFFC */  lw         $t6, -0x4($t3)
    /* 3B6DC 8003AADC 270FFFFF */  addiu      $t7, $t8, -0x1
    /* 3B6E0 8003AAE0 03EFC824 */  and        $t9, $ra, $t7
    /* 3B6E4 8003AAE4 258CFFFF */  addiu      $t4, $t4, -0x1
    /* 3B6E8 8003AAE8 25ADFFFC */  addiu      $t5, $t5, -0x4
    /* 3B6EC 8003AAEC 172EFFF7 */  bne        $t9, $t6, .L8003AACC
    /* 3B6F0 8003AAF0 256BFFFC */   addiu     $t3, $t3, -0x4
  .L8003AAF4:
    /* 3B6F4 8003AAF4 16C0FF66 */  bnez       $s6, .L8003A890
    /* 3B6F8 8003AAF8 26D6FFFF */   addiu     $s6, $s6, -0x1
    /* 3B6FC 8003AAFC 8FA2005C */  lw         $v0, 0x5C($sp)
  .L8003AB00:
    /* 3B700 8003AB00 8FB805A8 */  lw         $t8, 0x5A8($sp)
    /* 3B704 8003AB04 26940001 */  addiu      $s4, $s4, 0x1
    /* 3B708 8003AB08 24420004 */  addiu      $v0, $v0, 0x4
    /* 3B70C 8003AB0C 0314082A */  slt        $at, $t8, $s4
    /* 3B710 8003AB10 5020FF4F */  beql       $at, $zero, .L8003A850
    /* 3B714 8003AB14 8C560000 */   lw        $s6, 0x0($v0)
    /* 3B718 8003AB18 AFB5060C */  sw         $s5, 0x60C($sp)
  .L8003AB1C:
    /* 3B71C 8003AB1C 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 3B720 8003AB20 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3B724 8003AB24 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 3B728 8003AB28 8FB20020 */  lw         $s2, 0x20($sp)
    /* 3B72C 8003AB2C 8FB30024 */  lw         $s3, 0x24($sp)
    /* 3B730 8003AB30 8FB40028 */  lw         $s4, 0x28($sp)
    /* 3B734 8003AB34 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 3B738 8003AB38 8FB60030 */  lw         $s6, 0x30($sp)
    /* 3B73C 8003AB3C 8FB70034 */  lw         $s7, 0x34($sp)
    /* 3B740 8003AB40 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 3B744 8003AB44 03E00008 */  jr         $ra
    /* 3B748 8003AB48 27BD05F8 */   addiu     $sp, $sp, 0x5F8
endlabel rzipHuftBuild
    /* 3B74C 8003AB4C 00000000 */  nop
