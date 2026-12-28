.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* DKR 78%. */
glabel osCreateScheduler
    /* 3C1B0 8003B5B0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 3C1B4 8003B5B4 AFB10020 */  sw         $s1, 0x20($sp)
    /* 3C1B8 8003B5B8 AFB0001C */  sw         $s0, 0x1C($sp)
    /* 3C1BC 8003B5BC 00808025 */  or         $s0, $a0, $zero
    /* 3C1C0 8003B5C0 30F100FF */  andi       $s1, $a3, 0xFF
    /* 3C1C4 8003B5C4 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 3C1C8 8003B5C8 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 3C1CC 8003B5CC AFA60030 */  sw         $a2, 0x30($sp)
    /* 3C1D0 8003B5D0 AFA70034 */  sw         $a3, 0x34($sp)
    /* 3C1D4 8003B5D4 240E0001 */  addiu      $t6, $zero, 0x1
    /* 3C1D8 8003B5D8 240F0004 */  addiu      $t7, $zero, 0x4
    /* 3C1DC 8003B5DC AE0002F4 */  sw         $zero, 0x2F4($s0)
    /* 3C1E0 8003B5E0 AE0002F8 */  sw         $zero, 0x2F8($s0)
    /* 3C1E4 8003B5E4 AE0002E0 */  sw         $zero, 0x2E0($s0)
    /* 3C1E8 8003B5E8 AE0002E4 */  sw         $zero, 0x2E4($s0)
    /* 3C1EC 8003B5EC AE0002E8 */  sw         $zero, 0x2E8($s0)
    /* 3C1F0 8003B5F0 AE0002EC */  sw         $zero, 0x2EC($s0)
    /* 3C1F4 8003B5F4 AE0002F0 */  sw         $zero, 0x2F0($s0)
    /* 3C1F8 8003B5F8 AE000300 */  sw         $zero, 0x300($s0)
    /* 3C1FC 8003B5FC AE0002FC */  sw         $zero, 0x2FC($s0)
    /* 3C200 8003B600 A60E0000 */  sh         $t6, 0x0($s0)
    /* 3C204 8003B604 A60F0020 */  sh         $t7, 0x20($s0)
    /* 3C208 8003B608 0C017880 */  jal        osCreateViManager
    /* 3C20C 8003B60C 240400FE */   addiu     $a0, $zero, 0xFE
    /* 3C210 8003B610 0011C080 */  sll        $t8, $s1, 2
    /* 3C214 8003B614 0311C021 */  addu       $t8, $t8, $s1
    /* 3C218 8003B618 3C198009 */  lui        $t9, %hi(D_80096CD0)
    /* 3C21C 8003B61C 27396CD0 */  addiu      $t9, $t9, %lo(D_80096CD0)
    /* 3C220 8003B620 0018C100 */  sll        $t8, $t8, 4
    /* 3C224 8003B624 0C01FA18 */  jal        osViSetMode
    /* 3C228 8003B628 03192021 */   addu      $a0, $t8, $t9
    /* 3C22C 8003B62C 0C01F9E4 */  jal        osViBlack
    /* 3C230 8003B630 24040001 */   addiu     $a0, $zero, 0x1
    /* 3C234 8003B634 26110040 */  addiu      $s1, $s0, 0x40
    /* 3C238 8003B638 02202025 */  or         $a0, $s1, $zero
    /* 3C23C 8003B63C 26050058 */  addiu      $a1, $s0, 0x58
    /* 3C240 8003B640 0C01F510 */  jal        osCreateMesgQueue
    /* 3C244 8003B644 24060008 */   addiu     $a2, $zero, 0x8
    /* 3C248 8003B648 26040078 */  addiu      $a0, $s0, 0x78
    /* 3C24C 8003B64C 26050090 */  addiu      $a1, $s0, 0x90
    /* 3C250 8003B650 0C01F510 */  jal        osCreateMesgQueue
    /* 3C254 8003B654 24060008 */   addiu     $a2, $zero, 0x8
    /* 3C258 8003B658 24040004 */  addiu      $a0, $zero, 0x4
    /* 3C25C 8003B65C 02202825 */  or         $a1, $s1, $zero
    /* 3C260 8003B660 0C01F51C */  jal        osSetEventMesg
    /* 3C264 8003B664 2406029B */   addiu     $a2, $zero, 0x29B
    /* 3C268 8003B668 24040009 */  addiu      $a0, $zero, 0x9
    /* 3C26C 8003B66C 02202825 */  or         $a1, $s1, $zero
    /* 3C270 8003B670 0C01F51C */  jal        osSetEventMesg
    /* 3C274 8003B674 2406029C */   addiu     $a2, $zero, 0x29C
    /* 3C278 8003B678 2404000E */  addiu      $a0, $zero, 0xE
    /* 3C27C 8003B67C 02202825 */  or         $a1, $s1, $zero
    /* 3C280 8003B680 0C01F51C */  jal        osSetEventMesg
    /* 3C284 8003B684 2406029D */   addiu     $a2, $zero, 0x29D
    /* 3C288 8003B688 02202025 */  or         $a0, $s1, $zero
    /* 3C28C 8003B68C 2405029A */  addiu      $a1, $zero, 0x29A
    /* 3C290 8003B690 0C01FA34 */  jal        osViSetEvent
    /* 3C294 8003B694 93A6003B */   lbu       $a2, 0x3B($sp)
    /* 3C298 8003B698 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 3C29C 8003B69C 8FA90030 */  lw         $t1, 0x30($sp)
    /* 3C2A0 8003B6A0 261100B0 */  addiu      $s1, $s0, 0xB0
    /* 3C2A4 8003B6A4 3C068004 */  lui        $a2, %hi(__scMain)
    /* 3C2A8 8003B6A8 24C6B820 */  addiu      $a2, $a2, %lo(__scMain)
    /* 3C2AC 8003B6AC 02202025 */  or         $a0, $s1, $zero
    /* 3C2B0 8003B6B0 24050005 */  addiu      $a1, $zero, 0x5
    /* 3C2B4 8003B6B4 02003825 */  or         $a3, $s0, $zero
    /* 3C2B8 8003B6B8 AFA80010 */  sw         $t0, 0x10($sp)
    /* 3C2BC 8003B6BC 0C017A64 */  jal        osCreateThread
    /* 3C2C0 8003B6C0 AFA90014 */   sw        $t1, 0x14($sp)
    /* 3C2C4 8003B6C4 0C01F350 */  jal        osStartThread
    /* 3C2C8 8003B6C8 02202025 */   or        $a0, $s1, $zero
    /* 3C2CC 8003B6CC 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 3C2D0 8003B6D0 8FB0001C */  lw         $s0, 0x1C($sp)
    /* 3C2D4 8003B6D4 8FB10020 */  lw         $s1, 0x20($sp)
    /* 3C2D8 8003B6D8 03E00008 */  jr         $ra
    /* 3C2DC 8003B6DC 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel osCreateScheduler

/* DKR 91%. */
glabel osScAddClient
    /* 3C2E0 8003B6E0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3C2E4 8003B6E4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3C2E8 8003B6E8 AFA40018 */  sw         $a0, 0x18($sp)
    /* 3C2EC 8003B6EC AFA60020 */  sw         $a2, 0x20($sp)
    /* 3C2F0 8003B6F0 AFA70024 */  sw         $a3, 0x24($sp)
    /* 3C2F4 8003B6F4 24040001 */  addiu      $a0, $zero, 0x1
    /* 3C2F8 8003B6F8 0C01FA50 */  jal        osSetIntMask
    /* 3C2FC 8003B6FC AFA5001C */   sw        $a1, 0x1C($sp)
    /* 3C300 8003B700 8FA5001C */  lw         $a1, 0x1C($sp)
    /* 3C304 8003B704 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 3C308 8003B708 8FA30018 */  lw         $v1, 0x18($sp)
    /* 3C30C 8003B70C 00402025 */  or         $a0, $v0, $zero
    /* 3C310 8003B710 ACAE0008 */  sw         $t6, 0x8($a1)
    /* 3C314 8003B714 8C6F02E0 */  lw         $t7, 0x2E0($v1)
    /* 3C318 8003B718 ACAF0004 */  sw         $t7, 0x4($a1)
    /* 3C31C 8003B71C 93B80027 */  lbu        $t8, 0x27($sp)
    /* 3C320 8003B720 A0B80000 */  sb         $t8, 0x0($a1)
    /* 3C324 8003B724 0C01FA50 */  jal        osSetIntMask
    /* 3C328 8003B728 AC6502E0 */   sw        $a1, 0x2E0($v1)
    /* 3C32C 8003B72C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3C330 8003B730 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 3C334 8003B734 03E00008 */  jr         $ra
    /* 3C338 8003B738 00000000 */   nop
endlabel osScAddClient

/* DKR 70%. */
glabel osScRemoveClient
    /* 3C33C 8003B73C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3C340 8003B740 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3C344 8003B744 AFA40020 */  sw         $a0, 0x20($sp)
    /* 3C348 8003B748 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 3C34C 8003B74C 24040001 */  addiu      $a0, $zero, 0x1
    /* 3C350 8003B750 8DC302E0 */  lw         $v1, 0x2E0($t6)
    /* 3C354 8003B754 AFA00018 */  sw         $zero, 0x18($sp)
    /* 3C358 8003B758 AFA50024 */  sw         $a1, 0x24($sp)
    /* 3C35C 8003B75C 0C01FA50 */  jal        osSetIntMask
    /* 3C360 8003B760 AFA3001C */   sw        $v1, 0x1C($sp)
    /* 3C364 8003B764 8FA3001C */  lw         $v1, 0x1C($sp)
    /* 3C368 8003B768 8FA50024 */  lw         $a1, 0x24($sp)
    /* 3C36C 8003B76C 8FA60018 */  lw         $a2, 0x18($sp)
    /* 3C370 8003B770 1060000F */  beqz       $v1, .L8003B7B0
    /* 3C374 8003B774 00402025 */   or        $a0, $v0, $zero
  .L8003B778:
    /* 3C378 8003B778 5465000A */  bnel       $v1, $a1, .L8003B7A4
    /* 3C37C 8003B77C 00603025 */   or        $a2, $v1, $zero
    /* 3C380 8003B780 10C00004 */  beqz       $a2, .L8003B794
    /* 3C384 8003B784 8FB90020 */   lw        $t9, 0x20($sp)
    /* 3C388 8003B788 8CAF0004 */  lw         $t7, 0x4($a1)
    /* 3C38C 8003B78C 10000008 */  b          .L8003B7B0
    /* 3C390 8003B790 ACCF0004 */   sw        $t7, 0x4($a2)
  .L8003B794:
    /* 3C394 8003B794 8CB80004 */  lw         $t8, 0x4($a1)
    /* 3C398 8003B798 10000005 */  b          .L8003B7B0
    /* 3C39C 8003B79C AF3802E0 */   sw        $t8, 0x2E0($t9)
    /* 3C3A0 8003B7A0 00603025 */  or         $a2, $v1, $zero
  .L8003B7A4:
    /* 3C3A4 8003B7A4 8C630004 */  lw         $v1, 0x4($v1)
    /* 3C3A8 8003B7A8 1460FFF3 */  bnez       $v1, .L8003B778
    /* 3C3AC 8003B7AC 00000000 */   nop
  .L8003B7B0:
    /* 3C3B0 8003B7B0 0C01FA50 */  jal        osSetIntMask
    /* 3C3B4 8003B7B4 00000000 */   nop
    /* 3C3B8 8003B7B8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3C3BC 8003B7BC 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3C3C0 8003B7C0 03E00008 */  jr         $ra
    /* 3C3C4 8003B7C4 00000000 */   nop
endlabel osScRemoveClient

/* scheduler queue 0x78, to which amHandleFrame sends its tasks */
glabel osScGetAudioQueue
    /* 3C3C8 8003B7C8 24820078 */  addiu      $v0, $a0, 0x78
    /* 3C3CC 8003B7CC 03E00008 */  jr         $ra
    /* 3C3D0 8003B7D0 00000000 */   nop
endlabel osScGetAudioQueue

/* scheduler queue 0x40 for retrace and RCP events; kept by rcpInitGfxTask */
glabel osScGetInterruptQueue
    /* 3C3D4 8003B7D4 24820040 */  addiu      $v0, $a0, 0x40
    /* 3C3D8 8003B7D8 03E00008 */  jr         $ra
    /* 3C3DC 8003B7DC 00000000 */   nop
endlabel osScGetInterruptQueue

/* three times measured by the scheduler, multiplied by 1.15; no caller */
glabel osScGetLoads
    /* 3C3E0 8003B7E0 3C01800A */  lui        $at, %hi(D_8009A340)
    /* 3C3E4 8003B7E4 C420A340 */  lwc1       $f0, %lo(D_8009A340)($at)
    /* 3C3E8 8003B7E8 3C018009 */  lui        $at, %hi(D_800918E0)
    /* 3C3EC 8003B7EC C42418E0 */  lwc1       $f4, %lo(D_800918E0)($at)
    /* 3C3F0 8003B7F0 3C018009 */  lui        $at, %hi(D_800918E8)
    /* 3C3F4 8003B7F4 46002182 */  mul.s      $f6, $f4, $f0
    /* 3C3F8 8003B7F8 E4860000 */  swc1       $f6, 0x0($a0)
    /* 3C3FC 8003B7FC C42818E8 */  lwc1       $f8, %lo(D_800918E8)($at)
    /* 3C400 8003B800 3C018009 */  lui        $at, %hi(D_800918EC)
    /* 3C404 8003B804 46004282 */  mul.s      $f10, $f8, $f0
    /* 3C408 8003B808 E4AA0000 */  swc1       $f10, 0x0($a1)
    /* 3C40C 8003B80C C43018EC */  lwc1       $f16, %lo(D_800918EC)($at)
    /* 3C410 8003B810 46008482 */  mul.s      $f18, $f16, $f0
    /* 3C414 8003B814 E4D20000 */  swc1       $f18, 0x0($a2)
    /* 3C418 8003B818 03E00008 */  jr         $ra
    /* 3C41C 8003B81C 00000000 */   nop
endlabel osScGetLoads

/* DKR 74%. */
glabel __scMain
    /* 3C420 8003B820 27BDFF98 */  addiu      $sp, $sp, -0x68
    /* 3C424 8003B824 AFB20020 */  sw         $s2, 0x20($sp)
    /* 3C428 8003B828 00809025 */  or         $s2, $a0, $zero
    /* 3C42C 8003B82C AFBF003C */  sw         $ra, 0x3C($sp)
    /* 3C430 8003B830 AFBE0038 */  sw         $fp, 0x38($sp)
    /* 3C434 8003B834 AFB70034 */  sw         $s7, 0x34($sp)
    /* 3C438 8003B838 AFB60030 */  sw         $s6, 0x30($sp)
    /* 3C43C 8003B83C AFB5002C */  sw         $s5, 0x2C($sp)
    /* 3C440 8003B840 AFB40028 */  sw         $s4, 0x28($sp)
    /* 3C444 8003B844 AFB30024 */  sw         $s3, 0x24($sp)
    /* 3C448 8003B848 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 3C44C 8003B84C AFB00018 */  sw         $s0, 0x18($sp)
    /* 3C450 8003B850 AFA00064 */  sw         $zero, 0x64($sp)
    /* 3C454 8003B854 AFA00054 */  sw         $zero, 0x54($sp)
    /* 3C458 8003B858 AFA00050 */  sw         $zero, 0x50($sp)
    /* 3C45C 8003B85C 26530040 */  addiu      $s3, $s2, 0x40
    /* 3C460 8003B860 241E029C */  addiu      $fp, $zero, 0x29C
    /* 3C464 8003B864 2417029B */  addiu      $s7, $zero, 0x29B
    /* 3C468 8003B868 2416029A */  addiu      $s6, $zero, 0x29A
    /* 3C46C 8003B86C 24150063 */  addiu      $s5, $zero, 0x63
    /* 3C470 8003B870 27B40064 */  addiu      $s4, $sp, 0x64
  .L8003B874:
    /* 3C474 8003B874 02602025 */  or         $a0, $s3, $zero
  .L8003B878:
    /* 3C478 8003B878 02802825 */  or         $a1, $s4, $zero
    /* 3C47C 8003B87C 0C01F4C0 */  jal        osRecvMesg
    /* 3C480 8003B880 24060001 */   addiu     $a2, $zero, 0x1
    /* 3C484 8003B884 8FAE0064 */  lw         $t6, 0x64($sp)
    /* 3C488 8003B888 11D50017 */  beq        $t6, $s5, .L8003B8E8
    /* 3C48C 8003B88C 00000000 */   nop
    /* 3C490 8003B890 11D60009 */  beq        $t6, $s6, .L8003B8B8
    /* 3C494 8003B894 00000000 */   nop
    /* 3C498 8003B898 11D7000B */  beq        $t6, $s7, .L8003B8C8
    /* 3C49C 8003B89C 00000000 */   nop
    /* 3C4A0 8003B8A0 11DE000D */  beq        $t6, $fp, .L8003B8D8
    /* 3C4A4 8003B8A4 2401029D */   addiu     $at, $zero, 0x29D
    /* 3C4A8 8003B8A8 11C10013 */  beq        $t6, $at, .L8003B8F8
    /* 3C4AC 8003B8AC 02402025 */   or        $a0, $s2, $zero
    /* 3C4B0 8003B8B0 1000001E */  b          .L8003B92C
    /* 3C4B4 8003B8B4 00000000 */   nop
  .L8003B8B8:
    /* 3C4B8 8003B8B8 0C00EF83 */  jal        __scHandleRetrace
    /* 3C4BC 8003B8BC 02402025 */   or        $a0, $s2, $zero
    /* 3C4C0 8003B8C0 1000FFED */  b          .L8003B878
    /* 3C4C4 8003B8C4 02602025 */   or        $a0, $s3, $zero
  .L8003B8C8:
    /* 3C4C8 8003B8C8 0C00F13A */  jal        __scHandleRSP
    /* 3C4CC 8003B8CC 02402025 */   or        $a0, $s2, $zero
    /* 3C4D0 8003B8D0 1000FFE9 */  b          .L8003B878
    /* 3C4D4 8003B8D4 02602025 */   or        $a0, $s3, $zero
  .L8003B8D8:
    /* 3C4D8 8003B8D8 0C00F1BF */  jal        __scHandleRDP
    /* 3C4DC 8003B8DC 02402025 */   or        $a0, $s2, $zero
    /* 3C4E0 8003B8E0 1000FFE5 */  b          .L8003B878
    /* 3C4E4 8003B8E4 02602025 */   or        $a0, $s3, $zero
  .L8003B8E8:
    /* 3C4E8 8003B8E8 0C00EE70 */  jal        __scSchedule
    /* 3C4EC 8003B8EC 02402025 */   or        $a0, $s2, $zero
    /* 3C4F0 8003B8F0 1000FFE1 */  b          .L8003B878
    /* 3C4F4 8003B8F4 02602025 */   or        $a0, $s3, $zero
  .L8003B8F8:
    /* 3C4F8 8003B8F8 8E5002E0 */  lw         $s0, 0x2E0($s2)
    /* 3C4FC 8003B8FC 26510020 */  addiu      $s1, $s2, 0x20
    /* 3C500 8003B900 5200FFDD */  beql       $s0, $zero, .L8003B878
    /* 3C504 8003B904 02602025 */   or        $a0, $s3, $zero
    /* 3C508 8003B908 8E040008 */  lw         $a0, 0x8($s0)
  .L8003B90C:
    /* 3C50C 8003B90C 02202825 */  or         $a1, $s1, $zero
    /* 3C510 8003B910 0C01F46C */  jal        osSendMesg
    /* 3C514 8003B914 00003025 */   or        $a2, $zero, $zero
    /* 3C518 8003B918 8E100004 */  lw         $s0, 0x4($s0)
    /* 3C51C 8003B91C 5600FFFB */  bnel       $s0, $zero, .L8003B90C
    /* 3C520 8003B920 8E040008 */   lw        $a0, 0x8($s0)
    /* 3C524 8003B924 1000FFD4 */  b          .L8003B878
    /* 3C528 8003B928 02602025 */   or        $a0, $s3, $zero
  .L8003B92C:
    /* 3C52C 8003B92C 0C00F237 */  jal        __scAppendList
    /* 3C530 8003B930 8FA50064 */   lw        $a1, 0x64($sp)
    /* 3C534 8003B934 8E4F02F4 */  lw         $t7, 0x2F4($s2)
    /* 3C538 8003B938 8E4802F8 */  lw         $t0, 0x2F8($s2)
    /* 3C53C 8003B93C 02402025 */  or         $a0, $s2, $zero
    /* 3C540 8003B940 2DF80001 */  sltiu      $t8, $t7, 0x1
    /* 3C544 8003B944 0018C840 */  sll        $t9, $t8, 1
    /* 3C548 8003B948 2D090001 */  sltiu      $t1, $t0, 0x1
    /* 3C54C 8003B94C 03298025 */  or         $s0, $t9, $t1
    /* 3C550 8003B950 02003825 */  or         $a3, $s0, $zero
    /* 3C554 8003B954 27A50054 */  addiu      $a1, $sp, 0x54
    /* 3C558 8003B958 0C00F297 */  jal        __scChooseTasks
    /* 3C55C 8003B95C 27A60050 */   addiu     $a2, $sp, 0x50
    /* 3C560 8003B960 1050FFC4 */  beq        $v0, $s0, .L8003B874
    /* 3C564 8003B964 02402025 */   or        $a0, $s2, $zero
    /* 3C568 8003B968 8FA50054 */  lw         $a1, 0x54($sp)
    /* 3C56C 8003B96C 0C00F250 */  jal        __scExec
    /* 3C570 8003B970 8FA60050 */   lw        $a2, 0x50($sp)
    /* 3C574 8003B974 1000FFC0 */  b          .L8003B878
    /* 3C578 8003B978 02602025 */   or        $a0, $s3, $zero
    /* 3C57C 8003B97C 00000000 */  nop
    /* 3C580 8003B980 00000000 */  nop
    /* 3C584 8003B984 00000000 */  nop
    /* 3C588 8003B988 00000000 */  nop
    /* 3C58C 8003B98C 00000000 */  nop
    /* 3C590 8003B990 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 3C594 8003B994 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3C598 8003B998 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 3C59C 8003B99C 8FB20020 */  lw         $s2, 0x20($sp)
    /* 3C5A0 8003B9A0 8FB30024 */  lw         $s3, 0x24($sp)
    /* 3C5A4 8003B9A4 8FB40028 */  lw         $s4, 0x28($sp)
    /* 3C5A8 8003B9A8 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 3C5AC 8003B9AC 8FB60030 */  lw         $s6, 0x30($sp)
    /* 3C5B0 8003B9B0 8FB70034 */  lw         $s7, 0x34($sp)
    /* 3C5B4 8003B9B4 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 3C5B8 8003B9B8 03E00008 */  jr         $ra
    /* 3C5BC 8003B9BC 27BD0068 */   addiu     $sp, $sp, 0x68
endlabel __scMain

/* DKR 68%. */
glabel __scSchedule
    /* 3C5C0 8003B9C0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 3C5C4 8003B9C4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3C5C8 8003B9C8 AFA00020 */  sw         $zero, 0x20($sp)
    /* 3C5CC 8003B9CC AFA0001C */  sw         $zero, 0x1C($sp)
    /* 3C5D0 8003B9D0 8C8E02E4 */  lw         $t6, 0x2E4($a0)
    /* 3C5D4 8003B9D4 240F0001 */  addiu      $t7, $zero, 0x1
    /* 3C5D8 8003B9D8 27A50020 */  addiu      $a1, $sp, 0x20
    /* 3C5DC 8003B9DC 11C00002 */  beqz       $t6, .L8003B9E8
    /* 3C5E0 8003B9E0 27A6001C */   addiu     $a2, $sp, 0x1C
    /* 3C5E4 8003B9E4 AC8F0304 */  sw         $t7, 0x304($a0)
  .L8003B9E8:
    /* 3C5E8 8003B9E8 8C980304 */  lw         $t8, 0x304($a0)
    /* 3C5EC 8003B9EC 53000009 */  beql       $t8, $zero, .L8003BA14
    /* 3C5F0 8003B9F0 8C8802F4 */   lw        $t0, 0x2F4($a0)
    /* 3C5F4 8003B9F4 8C9902F4 */  lw         $t9, 0x2F4($a0)
    /* 3C5F8 8003B9F8 53200006 */  beql       $t9, $zero, .L8003BA14
    /* 3C5FC 8003B9FC 8C8802F4 */   lw        $t0, 0x2F4($a0)
    /* 3C600 8003BA00 0C00F284 */  jal        __scYield
    /* 3C604 8003BA04 00000000 */   nop
    /* 3C608 8003BA08 10000012 */  b          .L8003BA54
    /* 3C60C 8003BA0C 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 3C610 8003BA10 8C8802F4 */  lw         $t0, 0x2F4($a0)
  .L8003BA14:
    /* 3C614 8003BA14 8C8B02F8 */  lw         $t3, 0x2F8($a0)
    /* 3C618 8003BA18 AFA40028 */  sw         $a0, 0x28($sp)
    /* 3C61C 8003BA1C 2D090001 */  sltiu      $t1, $t0, 0x1
    /* 3C620 8003BA20 00095040 */  sll        $t2, $t1, 1
    /* 3C624 8003BA24 2D6C0001 */  sltiu      $t4, $t3, 0x1
    /* 3C628 8003BA28 014C3825 */  or         $a3, $t2, $t4
    /* 3C62C 8003BA2C 0C00F297 */  jal        __scChooseTasks
    /* 3C630 8003BA30 AFA70024 */   sw        $a3, 0x24($sp)
    /* 3C634 8003BA34 8FA70024 */  lw         $a3, 0x24($sp)
    /* 3C638 8003BA38 8FA40028 */  lw         $a0, 0x28($sp)
    /* 3C63C 8003BA3C 8FA50020 */  lw         $a1, 0x20($sp)
    /* 3C640 8003BA40 50470004 */  beql       $v0, $a3, .L8003BA54
    /* 3C644 8003BA44 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 3C648 8003BA48 0C00F250 */  jal        __scExec
    /* 3C64C 8003BA4C 8FA6001C */   lw        $a2, 0x1C($sp)
    /* 3C650 8003BA50 8FBF0014 */  lw         $ra, 0x14($sp)
  .L8003BA54:
    /* 3C654 8003BA54 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 3C658 8003BA58 03E00008 */  jr         $ra
    /* 3C65C 8003BA5C 00000000 */   nop
endlabel __scSchedule

/* Task number to "(Audio task)", "(Game task)", "(DI task)", "(DI benchmark test)". */
glabel osScGetTaskType
    /* 3C660 8003BA60 24010001 */  addiu      $at, $zero, 0x1
    /* 3C664 8003BA64 1081000C */  beq        $a0, $at, .L8003BA98
    /* 3C668 8003BA68 3C02800A */   lui       $v0, %hi(D_8009A020)
    /* 3C66C 8003BA6C 24010002 */  addiu      $at, $zero, 0x2
    /* 3C670 8003BA70 1081000B */  beq        $a0, $at, .L8003BAA0
    /* 3C674 8003BA74 3C02800A */   lui       $v0, %hi(D_8009A030)
    /* 3C678 8003BA78 24010003 */  addiu      $at, $zero, 0x3
    /* 3C67C 8003BA7C 1081000A */  beq        $a0, $at, .L8003BAA8
    /* 3C680 8003BA80 3C02800A */   lui       $v0, %hi(D_8009A03C)
    /* 3C684 8003BA84 24010004 */  addiu      $at, $zero, 0x4
    /* 3C688 8003BA88 10810009 */  beq        $a0, $at, .L8003BAB0
    /* 3C68C 8003BA8C 3C02800A */   lui       $v0, %hi(D_8009A048)
    /* 3C690 8003BA90 10000009 */  b          .L8003BAB8
    /* 3C694 8003BA94 3C02800A */   lui       $v0, %hi(D_8009A060)
  .L8003BA98:
    /* 3C698 8003BA98 03E00008 */  jr         $ra
    /* 3C69C 8003BA9C 2442A020 */   addiu     $v0, $v0, %lo(D_8009A020)
  .L8003BAA0:
    /* 3C6A0 8003BAA0 03E00008 */  jr         $ra
    /* 3C6A4 8003BAA4 2442A030 */   addiu     $v0, $v0, %lo(D_8009A030)
  .L8003BAA8:
    /* 3C6A8 8003BAA8 03E00008 */  jr         $ra
    /* 3C6AC 8003BAAC 2442A03C */   addiu     $v0, $v0, %lo(D_8009A03C)
  .L8003BAB0:
    /* 3C6B0 8003BAB0 03E00008 */  jr         $ra
    /* 3C6B4 8003BAB4 2442A048 */   addiu     $v0, $v0, %lo(D_8009A048)
  .L8003BAB8:
    /* 3C6B8 8003BAB8 2442A060 */  addiu      $v0, $v0, %lo(D_8009A060)
    /* 3C6BC 8003BABC 03E00008 */  jr         $ra
    /* 3C6C0 8003BAC0 00000000 */   nop
endlabel osScGetTaskType

/* nothing but a return */
glabel __scEmptyBAC4
    /* 3C6C4 8003BAC4 AFA40000 */  sw         $a0, 0x0($sp)
    /* 3C6C8 8003BAC8 03E00008 */  jr         $ra
    /* 3C6CC 8003BACC 00000000 */   nop
endlabel __scEmptyBAC4

/* Runs the graphics task again, cut off at different places, to find the command that hangs. */
glabel diTraceGfxTask
    /* 3C6D0 8003BAD0 27BDFF10 */  addiu      $sp, $sp, -0xF0
    /* 3C6D4 8003BAD4 AFBF0054 */  sw         $ra, 0x54($sp)
    /* 3C6D8 8003BAD8 AFBE0050 */  sw         $fp, 0x50($sp)
    /* 3C6DC 8003BADC AFB7004C */  sw         $s7, 0x4C($sp)
    /* 3C6E0 8003BAE0 AFB60048 */  sw         $s6, 0x48($sp)
    /* 3C6E4 8003BAE4 AFB50044 */  sw         $s5, 0x44($sp)
    /* 3C6E8 8003BAE8 AFB40040 */  sw         $s4, 0x40($sp)
    /* 3C6EC 8003BAEC AFB3003C */  sw         $s3, 0x3C($sp)
    /* 3C6F0 8003BAF0 AFB20038 */  sw         $s2, 0x38($sp)
    /* 3C6F4 8003BAF4 AFB10034 */  sw         $s1, 0x34($sp)
    /* 3C6F8 8003BAF8 AFB00030 */  sw         $s0, 0x30($sp)
    /* 3C6FC 8003BAFC AFA400F0 */  sw         $a0, 0xF0($sp)
    /* 3C700 8003BB00 AFA500F4 */  sw         $a1, 0xF4($sp)
    /* 3C704 8003BB04 AFA600F8 */  sw         $a2, 0xF8($sp)
    /* 3C708 8003BB08 AFA700FC */  sw         $a3, 0xFC($sp)
    /* 3C70C 8003BB0C AFA000CC */  sw         $zero, 0xCC($sp)
    /* 3C710 8003BB10 0C004713 */  jal        amStopThread
    /* 3C714 8003BB14 AFA00084 */   sw        $zero, 0x84($sp)
    /* 3C718 8003BB18 8FAE00F0 */  lw         $t6, 0xF0($sp)
    /* 3C71C 8003BB1C 27B600B4 */  addiu      $s6, $sp, 0xB4
    /* 3C720 8003BB20 02C02025 */  or         $a0, $s6, $zero
    /* 3C724 8003BB24 8DC202F4 */  lw         $v0, 0x2F4($t6)
    /* 3C728 8003BB28 27A500D0 */  addiu      $a1, $sp, 0xD0
    /* 3C72C 8003BB2C 24060008 */  addiu      $a2, $zero, 0x8
    /* 3C730 8003BB30 8C5E0044 */  lw         $fp, 0x44($v0)
    /* 3C734 8003BB34 8C580040 */  lw         $t8, 0x40($v0)
    /* 3C738 8003BB38 24420010 */  addiu      $v0, $v0, 0x10
    /* 3C73C 8003BB3C 001E7842 */  srl        $t7, $fp, 1
    /* 3C740 8003BB40 000FC8C0 */  sll        $t9, $t7, 3
    /* 3C744 8003BB44 01E0F025 */  or         $fp, $t7, $zero
    /* 3C748 8003BB48 0C01F510 */  jal        osCreateMesgQueue
    /* 3C74C 8003BB4C 0319B821 */   addu      $s7, $t8, $t9
    /* 3C750 8003BB50 24040004 */  addiu      $a0, $zero, 0x4
    /* 3C754 8003BB54 02C02825 */  or         $a1, $s6, $zero
    /* 3C758 8003BB58 0C01F51C */  jal        osSetEventMesg
    /* 3C75C 8003BB5C 2406029B */   addiu     $a2, $zero, 0x29B
    /* 3C760 8003BB60 24040009 */  addiu      $a0, $zero, 0x9
    /* 3C764 8003BB64 02C02825 */  or         $a1, $s6, $zero
    /* 3C768 8003BB68 0C01F51C */  jal        osSetEventMesg
    /* 3C76C 8003BB6C 2406029C */   addiu     $a2, $zero, 0x29C
    /* 3C770 8003BB70 02C02025 */  or         $a0, $s6, $zero
    /* 3C774 8003BB74 2405029A */  addiu      $a1, $zero, 0x29A
    /* 3C778 8003BB78 0C01FA34 */  jal        osViSetEvent
    /* 3C77C 8003BB7C 24060001 */   addiu     $a2, $zero, 0x1
    /* 3C780 8003BB80 2415029C */  addiu      $s5, $zero, 0x29C
    /* 3C784 8003BB84 2414029B */  addiu      $s4, $zero, 0x29B
    /* 3C788 8003BB88 2413029A */  addiu      $s3, $zero, 0x29A
    /* 3C78C 8003BB8C 27B200CC */  addiu      $s2, $sp, 0xCC
    /* 3C790 8003BB90 3C0400AA */  lui        $a0, (0xAAAA82 >> 16)
  .L8003BB94:
    /* 3C794 8003BB94 3484AA82 */  ori        $a0, $a0, (0xAAAA82 & 0xFFFF)
    /* 3C798 8003BB98 00008825 */  or         $s1, $zero, $zero
    /* 3C79C 8003BB9C 0C01FA78 */  jal        __osSpSetStatus
    /* 3C7A0 8003BBA0 00008025 */   or        $s0, $zero, $zero
    /* 3C7A4 8003BBA4 0C01FA7C */  jal        osDpSetStatus
    /* 3C7A8 8003BBA8 240401D6 */   addiu     $a0, $zero, 0x1D6
    /* 3C7AC 8003BBAC 8EE80000 */  lw         $t0, 0x0($s7)
    /* 3C7B0 8003BBB0 8EE90004 */  lw         $t1, 0x4($s7)
    /* 3C7B4 8003BBB4 3C0CE900 */  lui        $t4, (0xE9000000 >> 16)
    /* 3C7B8 8003BBB8 AFA800A8 */  sw         $t0, 0xA8($sp)
    /* 3C7BC 8003BBBC AFA900AC */  sw         $t1, 0xAC($sp)
    /* 3C7C0 8003BBC0 8EEB000C */  lw         $t3, 0xC($s7)
    /* 3C7C4 8003BBC4 8EEA0008 */  lw         $t2, 0x8($s7)
    /* 3C7C8 8003BBC8 3C0DDF00 */  lui        $t5, (0xDF000000 >> 16)
    /* 3C7CC 8003BBCC AFAB00A4 */  sw         $t3, 0xA4($sp)
    /* 3C7D0 8003BBD0 AFAA00A0 */  sw         $t2, 0xA0($sp)
    /* 3C7D4 8003BBD4 AEEC0000 */  sw         $t4, 0x0($s7)
    /* 3C7D8 8003BBD8 AEE00004 */  sw         $zero, 0x4($s7)
    /* 3C7DC 8003BBDC AEED0008 */  sw         $t5, 0x8($s7)
    /* 3C7E0 8003BBE0 AEE0000C */  sw         $zero, 0xC($s7)
    /* 3C7E4 8003BBE4 0C01F7EC */  jal        osWritebackDCacheAll
    /* 3C7E8 8003BBE8 00000000 */   nop
    /* 3C7EC 8003BBEC 8FAE00F0 */  lw         $t6, 0xF0($sp)
    /* 3C7F0 8003BBF0 8DC402F4 */  lw         $a0, 0x2F4($t6)
    /* 3C7F4 8003BBF4 0C01FAC7 */  jal        osSpTaskLoad
    /* 3C7F8 8003BBF8 24840010 */   addiu     $a0, $a0, 0x10
    /* 3C7FC 8003BBFC 8FAF00F0 */  lw         $t7, 0xF0($sp)
    /* 3C800 8003BC00 8DE402F4 */  lw         $a0, 0x2F4($t7)
    /* 3C804 8003BC04 0C01FB2B */  jal        osSpTaskStartGo
    /* 3C808 8003BC08 24840010 */   addiu     $a0, $a0, 0x10
    /* 3C80C 8003BC0C 02C02025 */  or         $a0, $s6, $zero
  .L8003BC10:
    /* 3C810 8003BC10 02402825 */  or         $a1, $s2, $zero
    /* 3C814 8003BC14 0C01F4C0 */  jal        osRecvMesg
    /* 3C818 8003BC18 24060001 */   addiu     $a2, $zero, 0x1
    /* 3C81C 8003BC1C 8FB800CC */  lw         $t8, 0xCC($sp)
    /* 3C820 8003BC20 13130007 */  beq        $t8, $s3, .L8003BC40
    /* 3C824 8003BC24 00000000 */   nop
    /* 3C828 8003BC28 53140009 */  beql       $t8, $s4, .L8003BC50
    /* 3C82C 8003BC2C 2A01000A */   slti      $at, $s0, 0xA
    /* 3C830 8003BC30 53150006 */  beql       $t8, $s5, .L8003BC4C
    /* 3C834 8003BC34 24110001 */   addiu     $s1, $zero, 0x1
    /* 3C838 8003BC38 10000005 */  b          .L8003BC50
    /* 3C83C 8003BC3C 2A01000A */   slti      $at, $s0, 0xA
  .L8003BC40:
    /* 3C840 8003BC40 10000002 */  b          .L8003BC4C
    /* 3C844 8003BC44 26100001 */   addiu     $s0, $s0, 0x1
    /* 3C848 8003BC48 24110001 */  addiu      $s1, $zero, 0x1
  .L8003BC4C:
    /* 3C84C 8003BC4C 2A01000A */  slti       $at, $s0, 0xA
  .L8003BC50:
    /* 3C850 8003BC50 50200004 */  beql       $at, $zero, .L8003BC64
    /* 3C854 8003BC54 8FA800A8 */   lw        $t0, 0xA8($sp)
    /* 3C858 8003BC58 5220FFED */  beql       $s1, $zero, .L8003BC10
    /* 3C85C 8003BC5C 02C02025 */   or        $a0, $s6, $zero
    /* 3C860 8003BC60 8FA800A8 */  lw         $t0, 0xA8($sp)
  .L8003BC64:
    /* 3C864 8003BC64 8FA900AC */  lw         $t1, 0xAC($sp)
    /* 3C868 8003BC68 2BC10002 */  slti       $at, $fp, 0x2
    /* 3C86C 8003BC6C AEE80000 */  sw         $t0, 0x0($s7)
    /* 3C870 8003BC70 AEE90004 */  sw         $t1, 0x4($s7)
    /* 3C874 8003BC74 8FAB00A4 */  lw         $t3, 0xA4($sp)
    /* 3C878 8003BC78 8FAA00A0 */  lw         $t2, 0xA0($sp)
    /* 3C87C 8003BC7C 33CC0001 */  andi       $t4, $fp, 0x1
    /* 3C880 8003BC80 AEEB000C */  sw         $t3, 0xC($s7)
    /* 3C884 8003BC84 10200003 */  beqz       $at, .L8003BC94
    /* 3C888 8003BC88 AEEA0008 */   sw        $t2, 0x8($s7)
    /* 3C88C 8003BC8C 24190001 */  addiu      $t9, $zero, 0x1
    /* 3C890 8003BC90 AFB90084 */  sw         $t9, 0x84($sp)
  .L8003BC94:
    /* 3C894 8003BC94 11800007 */  beqz       $t4, .L8003BCB4
    /* 3C898 8003BC98 8FA80084 */   lw        $t0, 0x84($sp)
    /* 3C89C 8003BC9C 07C10003 */  bgez       $fp, .L8003BCAC
    /* 3C8A0 8003BCA0 001E6843 */   sra       $t5, $fp, 1
    /* 3C8A4 8003BCA4 27C10001 */  addiu      $at, $fp, 0x1
    /* 3C8A8 8003BCA8 00016843 */  sra        $t5, $at, 1
  .L8003BCAC:
    /* 3C8AC 8003BCAC 10000006 */  b          .L8003BCC8
    /* 3C8B0 8003BCB0 25BE0001 */   addiu     $fp, $t5, 0x1
  .L8003BCB4:
    /* 3C8B4 8003BCB4 07C10003 */  bgez       $fp, .L8003BCC4
    /* 3C8B8 8003BCB8 001E7043 */   sra       $t6, $fp, 1
    /* 3C8BC 8003BCBC 27C10001 */  addiu      $at, $fp, 0x1
    /* 3C8C0 8003BCC0 00017043 */  sra        $t6, $at, 1
  .L8003BCC4:
    /* 3C8C4 8003BCC4 01C0F025 */  or         $fp, $t6, $zero
  .L8003BCC8:
    /* 3C8C8 8003BCC8 12200004 */  beqz       $s1, .L8003BCDC
    /* 3C8CC 8003BCCC 001EC0C0 */   sll       $t8, $fp, 3
    /* 3C8D0 8003BCD0 001E78C0 */  sll        $t7, $fp, 3
    /* 3C8D4 8003BCD4 10000002 */  b          .L8003BCE0
    /* 3C8D8 8003BCD8 02EFB821 */   addu      $s7, $s7, $t7
  .L8003BCDC:
    /* 3C8DC 8003BCDC 02F8B823 */  subu       $s7, $s7, $t8
  .L8003BCE0:
    /* 3C8E0 8003BCE0 5100FFAC */  beql       $t0, $zero, .L8003BB94
    /* 3C8E4 8003BCE4 3C0400AA */   lui       $a0, (0xAAAA82 >> 16)
    /* 3C8E8 8003BCE8 8FB000F0 */  lw         $s0, 0xF0($sp)
    /* 3C8EC 8003BCEC 24040004 */  addiu      $a0, $zero, 0x4
    /* 3C8F0 8003BCF0 2406029B */  addiu      $a2, $zero, 0x29B
    /* 3C8F4 8003BCF4 26100040 */  addiu      $s0, $s0, 0x40
    /* 3C8F8 8003BCF8 0C01F51C */  jal        osSetEventMesg
    /* 3C8FC 8003BCFC 02002825 */   or        $a1, $s0, $zero
    /* 3C900 8003BD00 24040009 */  addiu      $a0, $zero, 0x9
    /* 3C904 8003BD04 02002825 */  or         $a1, $s0, $zero
    /* 3C908 8003BD08 0C01F51C */  jal        osSetEventMesg
    /* 3C90C 8003BD0C 2406029C */   addiu     $a2, $zero, 0x29C
    /* 3C910 8003BD10 02002025 */  or         $a0, $s0, $zero
    /* 3C914 8003BD14 2405029A */  addiu      $a1, $zero, 0x29A
    /* 3C918 8003BD18 0C01FA34 */  jal        osViSetEvent
    /* 3C91C 8003BD1C 24060001 */   addiu     $a2, $zero, 0x1
    /* 3C920 8003BD20 1220002D */  beqz       $s1, .L8003BDD8
    /* 3C924 8003BD24 8FB00100 */   lw        $s0, 0x100($sp)
    /* 3C928 8003BD28 AE000000 */  sw         $zero, 0x0($s0)
    /* 3C92C 8003BD2C 8FA900F4 */  lw         $t1, 0xF4($sp)
    /* 3C930 8003BD30 27AA0090 */  addiu      $t2, $sp, 0x90
    /* 3C934 8003BD34 27AB006C */  addiu      $t3, $sp, 0x6C
    /* 3C938 8003BD38 AD200000 */  sw         $zero, 0x0($t1)
    /* 3C93C 8003BD3C 27B9008C */  addiu      $t9, $sp, 0x8C
    /* 3C940 8003BD40 27AC0074 */  addiu      $t4, $sp, 0x74
    /* 3C944 8003BD44 27AD0094 */  addiu      $t5, $sp, 0x94
    /* 3C948 8003BD48 AFAD0020 */  sw         $t5, 0x20($sp)
    /* 3C94C 8003BD4C AFAC001C */  sw         $t4, 0x1C($sp)
    /* 3C950 8003BD50 AFB90018 */  sw         $t9, 0x18($sp)
    /* 3C954 8003BD54 AFAB0014 */  sw         $t3, 0x14($sp)
    /* 3C958 8003BD58 AFAA0010 */  sw         $t2, 0x10($sp)
    /* 3C95C 8003BD5C 02E02025 */  or         $a0, $s7, $zero
    /* 3C960 8003BD60 27A50068 */  addiu      $a1, $sp, 0x68
    /* 3C964 8003BD64 27A60088 */  addiu      $a2, $sp, 0x88
    /* 3C968 8003BD68 0C018D6D */  jal        dlFindMark
    /* 3C96C 8003BD6C 27A70070 */   addiu     $a3, $sp, 0x70
    /* 3C970 8003BD70 8FAE008C */  lw         $t6, 0x8C($sp)
    /* 3C974 8003BD74 8FAF0088 */  lw         $t7, 0x88($sp)
    /* 3C978 8003BD78 8FB80088 */  lw         $t8, 0x88($sp)
    /* 3C97C 8003BD7C 15C00003 */  bnez       $t6, .L8003BD8C
    /* 3C980 8003BD80 00000000 */   nop
    /* 3C984 8003BD84 51E00015 */  beql       $t7, $zero, .L8003BDDC
    /* 3C988 8003BD88 02E01025 */   or        $v0, $s7, $zero
  .L8003BD8C:
    /* 3C98C 8003BD8C 13000008 */  beqz       $t8, .L8003BDB0
    /* 3C990 8003BD90 8FA800F4 */   lw        $t0, 0xF4($sp)
    /* 3C994 8003BD94 AD180000 */  sw         $t8, 0x0($t0)
    /* 3C998 8003BD98 8FAA00F8 */  lw         $t2, 0xF8($sp)
    /* 3C99C 8003BD9C 8FA90070 */  lw         $t1, 0x70($sp)
    /* 3C9A0 8003BDA0 AD490000 */  sw         $t1, 0x0($t2)
    /* 3C9A4 8003BDA4 8FB900FC */  lw         $t9, 0xFC($sp)
    /* 3C9A8 8003BDA8 8FAB0090 */  lw         $t3, 0x90($sp)
    /* 3C9AC 8003BDAC AF2B0000 */  sw         $t3, 0x0($t9)
  .L8003BDB0:
    /* 3C9B0 8003BDB0 8FAC008C */  lw         $t4, 0x8C($sp)
    /* 3C9B4 8003BDB4 51800009 */  beql       $t4, $zero, .L8003BDDC
    /* 3C9B8 8003BDB8 02E01025 */   or        $v0, $s7, $zero
    /* 3C9BC 8003BDBC AE0C0000 */  sw         $t4, 0x0($s0)
    /* 3C9C0 8003BDC0 8FAE0104 */  lw         $t6, 0x104($sp)
    /* 3C9C4 8003BDC4 8FAD0074 */  lw         $t5, 0x74($sp)
    /* 3C9C8 8003BDC8 ADCD0000 */  sw         $t5, 0x0($t6)
    /* 3C9CC 8003BDCC 8FB80108 */  lw         $t8, 0x108($sp)
    /* 3C9D0 8003BDD0 8FAF0094 */  lw         $t7, 0x94($sp)
    /* 3C9D4 8003BDD4 AF0F0000 */  sw         $t7, 0x0($t8)
  .L8003BDD8:
    /* 3C9D8 8003BDD8 02E01025 */  or         $v0, $s7, $zero
  .L8003BDDC:
    /* 3C9DC 8003BDDC 8FBF0054 */  lw         $ra, 0x54($sp)
    /* 3C9E0 8003BDE0 8FB00030 */  lw         $s0, 0x30($sp)
    /* 3C9E4 8003BDE4 8FB10034 */  lw         $s1, 0x34($sp)
    /* 3C9E8 8003BDE8 8FB20038 */  lw         $s2, 0x38($sp)
    /* 3C9EC 8003BDEC 8FB3003C */  lw         $s3, 0x3C($sp)
    /* 3C9F0 8003BDF0 8FB40040 */  lw         $s4, 0x40($sp)
    /* 3C9F4 8003BDF4 8FB50044 */  lw         $s5, 0x44($sp)
    /* 3C9F8 8003BDF8 8FB60048 */  lw         $s6, 0x48($sp)
    /* 3C9FC 8003BDFC 8FB7004C */  lw         $s7, 0x4C($sp)
    /* 3CA00 8003BE00 8FBE0050 */  lw         $fp, 0x50($sp)
    /* 3CA04 8003BE04 03E00008 */  jr         $ra
    /* 3CA08 8003BE08 27BD00F0 */   addiu     $sp, $sp, 0xF0
endlabel diTraceGfxTask

/* Also detects a hung RSP/RDP and prints "SP CRASHED" / "DP CRASHED" with the last traced source line. */
glabel __scHandleRetrace
    /* 3CA0C 8003BE0C 27BDFF28 */  addiu      $sp, $sp, -0xD8
    /* 3CA10 8003BE10 AFB10028 */  sw         $s1, 0x28($sp)
    /* 3CA14 8003BE14 00808825 */  or         $s1, $a0, $zero
    /* 3CA18 8003BE18 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 3CA1C 8003BE1C AFB00024 */  sw         $s0, 0x24($sp)
    /* 3CA20 8003BE20 AFA000D4 */  sw         $zero, 0xD4($sp)
    /* 3CA24 8003BE24 AFA000C8 */  sw         $zero, 0xC8($sp)
    /* 3CA28 8003BE28 AFA000C4 */  sw         $zero, 0xC4($sp)
    /* 3CA2C 8003BE2C A3A000C2 */  sb         $zero, 0xC2($sp)
    /* 3CA30 8003BE30 8E2E02F4 */  lw         $t6, 0x2F4($s1)
    /* 3CA34 8003BE34 3C038009 */  lui        $v1, %hi(D_800918F4)
    /* 3CA38 8003BE38 00008025 */  or         $s0, $zero, $zero
    /* 3CA3C 8003BE3C 11C00004 */  beqz       $t6, .L8003BE50
    /* 3CA40 8003BE40 246318F4 */   addiu     $v1, $v1, %lo(D_800918F4)
    /* 3CA44 8003BE44 8C6F0000 */  lw         $t7, 0x0($v1)
    /* 3CA48 8003BE48 25F80001 */  addiu      $t8, $t7, 0x1
    /* 3CA4C 8003BE4C AC780000 */  sw         $t8, 0x0($v1)
  .L8003BE50:
    /* 3CA50 8003BE50 8E3902F8 */  lw         $t9, 0x2F8($s1)
    /* 3CA54 8003BE54 3C038009 */  lui        $v1, %hi(D_800918F4)
    /* 3CA58 8003BE58 246318F4 */  addiu      $v1, $v1, %lo(D_800918F4)
    /* 3CA5C 8003BE5C 13200005 */  beqz       $t9, .L8003BE74
    /* 3CA60 8003BE60 3C088009 */   lui       $t0, %hi(D_800918F8)
    /* 3CA64 8003BE64 8D0818F8 */  lw         $t0, %lo(D_800918F8)($t0)
    /* 3CA68 8003BE68 3C018009 */  lui        $at, %hi(D_800918F8)
    /* 3CA6C 8003BE6C 25090001 */  addiu      $t1, $t0, 0x1
    /* 3CA70 8003BE70 AC2918F8 */  sw         $t1, %lo(D_800918F8)($at)
  .L8003BE74:
    /* 3CA74 8003BE74 8C6A0000 */  lw         $t2, 0x0($v1)
    /* 3CA78 8003BE78 AFA000BC */  sw         $zero, 0xBC($sp)
    /* 3CA7C 8003BE7C AFA000B8 */  sw         $zero, 0xB8($sp)
    /* 3CA80 8003BE80 2941000B */  slti       $at, $t2, 0xB
    /* 3CA84 8003BE84 14200025 */  bnez       $at, .L8003BF1C
    /* 3CA88 8003BE88 8E2202F4 */   lw        $v0, 0x2F4($s1)
    /* 3CA8C 8003BE8C 10400023 */  beqz       $v0, .L8003BF1C
    /* 3CA90 8003BE90 3C0B800B */   lui       $t3, %hi(D_800B4980)
    /* 3CA94 8003BE94 8D6B4980 */  lw         $t3, %lo(D_800B4980)($t3)
    /* 3CA98 8003BE98 5160001A */  beql       $t3, $zero, .L8003BF04
    /* 3CA9C 8003BE9C 3C0400AA */   lui       $a0, (0xAAAA82 >> 16)
    /* 3CAA0 8003BEA0 0C00EE98 */  jal        osScGetTaskType
    /* 3CAA4 8003BEA4 8C44006C */   lw        $a0, 0x6C($v0)
    /* 3CAA8 8003BEA8 0C00EEB1 */  jal        __scEmptyBAC4
    /* 3CAAC 8003BEAC 8E2402F4 */   lw        $a0, 0x2F4($s1)
    /* 3CAB0 8003BEB0 8E2C02F4 */  lw         $t4, 0x2F4($s1)
    /* 3CAB4 8003BEB4 24010001 */  addiu      $at, $zero, 0x1
    /* 3CAB8 8003BEB8 02202025 */  or         $a0, $s1, $zero
    /* 3CABC 8003BEBC 8D8D0010 */  lw         $t5, 0x10($t4)
    /* 3CAC0 8003BEC0 27A500A4 */  addiu      $a1, $sp, 0xA4
    /* 3CAC4 8003BEC4 27A60094 */  addiu      $a2, $sp, 0x94
    /* 3CAC8 8003BEC8 15A10009 */  bne        $t5, $at, .L8003BEF0
    /* 3CACC 8003BECC 27A700B4 */   addiu     $a3, $sp, 0xB4
    /* 3CAD0 8003BED0 27AE00A0 */  addiu      $t6, $sp, 0xA0
    /* 3CAD4 8003BED4 27AF0090 */  addiu      $t7, $sp, 0x90
    /* 3CAD8 8003BED8 27B800B0 */  addiu      $t8, $sp, 0xB0
    /* 3CADC 8003BEDC AFB80018 */  sw         $t8, 0x18($sp)
    /* 3CAE0 8003BEE0 AFAF0014 */  sw         $t7, 0x14($sp)
    /* 3CAE4 8003BEE4 0C00EEB4 */  jal        diTraceGfxTask
    /* 3CAE8 8003BEE8 AFAE0010 */   sw        $t6, 0x10($sp)
    /* 3CAEC 8003BEEC AFA200BC */  sw         $v0, 0xBC($sp)
  .L8003BEF0:
    /* 3CAF0 8003BEF0 3C01800B */  lui        $at, %hi(D_800B4980)
    /* 3CAF4 8003BEF4 3C038009 */  lui        $v1, %hi(D_800918F4)
    /* 3CAF8 8003BEF8 246318F4 */  addiu      $v1, $v1, %lo(D_800918F4)
    /* 3CAFC 8003BEFC AC204980 */  sw         $zero, %lo(D_800B4980)($at)
    /* 3CB00 8003BF00 3C0400AA */  lui        $a0, (0xAAAA82 >> 16)
  .L8003BF04:
    /* 3CB04 8003BF04 AC600000 */  sw         $zero, 0x0($v1)
    /* 3CB08 8003BF08 24100001 */  addiu      $s0, $zero, 0x1
    /* 3CB0C 8003BF0C 0C01FA78 */  jal        __osSpSetStatus
    /* 3CB10 8003BF10 3484AA82 */   ori       $a0, $a0, (0xAAAA82 & 0xFFFF)
    /* 3CB14 8003BF14 10000005 */  b          .L8003BF2C
    /* 3CB18 8003BF18 00000000 */   nop
  .L8003BF1C:
    /* 3CB1C 8003BF1C 10400003 */  beqz       $v0, .L8003BF2C
    /* 3CB20 8003BF20 24190001 */   addiu     $t9, $zero, 0x1
    /* 3CB24 8003BF24 3C01800B */  lui        $at, %hi(D_800B4980)
    /* 3CB28 8003BF28 AC394980 */  sw         $t9, %lo(D_800B4980)($at)
  .L8003BF2C:
    /* 3CB2C 8003BF2C 3C088009 */  lui        $t0, %hi(D_800918F8)
    /* 3CB30 8003BF30 8D0818F8 */  lw         $t0, %lo(D_800918F8)($t0)
    /* 3CB34 8003BF34 8E2202F8 */  lw         $v0, 0x2F8($s1)
    /* 3CB38 8003BF38 2901000B */  slti       $at, $t0, 0xB
    /* 3CB3C 8003BF3C 14200031 */  bnez       $at, .L8003C004
    /* 3CB40 8003BF40 00000000 */   nop
    /* 3CB44 8003BF44 1040002F */  beqz       $v0, .L8003C004
    /* 3CB48 8003BF48 00000000 */   nop
    /* 3CB4C 8003BF4C 8C490068 */  lw         $t1, 0x68($v0)
    /* 3CB50 8003BF50 3C058009 */  lui        $a1, %hi(D_800918D8)
    /* 3CB54 8003BF54 24A518D8 */  addiu      $a1, $a1, %lo(D_800918D8)
    /* 3CB58 8003BF58 15200003 */  bnez       $t1, .L8003BF68
    /* 3CB5C 8003BF5C 24060001 */   addiu     $a2, $zero, 0x1
    /* 3CB60 8003BF60 0C01F46C */  jal        osSendMesg
    /* 3CB64 8003BF64 8C440050 */   lw        $a0, 0x50($v0)
  .L8003BF68:
    /* 3CB68 8003BF68 3C0A800B */  lui        $t2, %hi(D_800B4984)
    /* 3CB6C 8003BF6C 8D4A4984 */  lw         $t2, %lo(D_800B4984)($t2)
    /* 3CB70 8003BF70 51400019 */  beql       $t2, $zero, .L8003BFD8
    /* 3CB74 8003BF74 24190001 */   addiu     $t9, $zero, 0x1
    /* 3CB78 8003BF78 8E2B02F8 */  lw         $t3, 0x2F8($s1)
    /* 3CB7C 8003BF7C 0C00EE98 */  jal        osScGetTaskType
    /* 3CB80 8003BF80 8D64006C */   lw        $a0, 0x6C($t3)
    /* 3CB84 8003BF84 0C00EEB1 */  jal        __scEmptyBAC4
    /* 3CB88 8003BF88 8E2402F8 */   lw        $a0, 0x2F8($s1)
    /* 3CB8C 8003BF8C 8E2C02F8 */  lw         $t4, 0x2F8($s1)
    /* 3CB90 8003BF90 24010001 */  addiu      $at, $zero, 0x1
    /* 3CB94 8003BF94 02202025 */  or         $a0, $s1, $zero
    /* 3CB98 8003BF98 8D8D0010 */  lw         $t5, 0x10($t4)
    /* 3CB9C 8003BF9C 27A5009C */  addiu      $a1, $sp, 0x9C
    /* 3CBA0 8003BFA0 27A6008C */  addiu      $a2, $sp, 0x8C
    /* 3CBA4 8003BFA4 15A10009 */  bne        $t5, $at, .L8003BFCC
    /* 3CBA8 8003BFA8 27A700AC */   addiu     $a3, $sp, 0xAC
    /* 3CBAC 8003BFAC 27AE0098 */  addiu      $t6, $sp, 0x98
    /* 3CBB0 8003BFB0 27AF0088 */  addiu      $t7, $sp, 0x88
    /* 3CBB4 8003BFB4 27B800A8 */  addiu      $t8, $sp, 0xA8
    /* 3CBB8 8003BFB8 AFB80018 */  sw         $t8, 0x18($sp)
    /* 3CBBC 8003BFBC AFAF0014 */  sw         $t7, 0x14($sp)
    /* 3CBC0 8003BFC0 0C00EEB4 */  jal        diTraceGfxTask
    /* 3CBC4 8003BFC4 AFAE0010 */   sw        $t6, 0x10($sp)
    /* 3CBC8 8003BFC8 AFA200B8 */  sw         $v0, 0xB8($sp)
  .L8003BFCC:
    /* 3CBCC 8003BFCC 3C01800B */  lui        $at, %hi(D_800B4984)
    /* 3CBD0 8003BFD0 AC204984 */  sw         $zero, %lo(D_800B4984)($at)
    /* 3CBD4 8003BFD4 24190001 */  addiu      $t9, $zero, 0x1
  .L8003BFD8:
    /* 3CBD8 8003BFD8 A3B900C2 */  sb         $t9, 0xC2($sp)
    /* 3CBDC 8003BFDC AE200300 */  sw         $zero, 0x300($s1)
    /* 3CBE0 8003BFE0 3C018009 */  lui        $at, %hi(D_800918F8)
    /* 3CBE4 8003BFE4 3C0400AA */  lui        $a0, (0xAAAA82 >> 16)
    /* 3CBE8 8003BFE8 AC2018F8 */  sw         $zero, %lo(D_800918F8)($at)
    /* 3CBEC 8003BFEC 0C01FA78 */  jal        __osSpSetStatus
    /* 3CBF0 8003BFF0 3484AA82 */   ori       $a0, $a0, (0xAAAA82 & 0xFFFF)
    /* 3CBF4 8003BFF4 0C01FA7C */  jal        osDpSetStatus
    /* 3CBF8 8003BFF8 240401D6 */   addiu     $a0, $zero, 0x1D6
    /* 3CBFC 8003BFFC 10000006 */  b          .L8003C018
    /* 3CC00 8003C000 8FA900BC */   lw        $t1, 0xBC($sp)
  .L8003C004:
    /* 3CC04 8003C004 10400003 */  beqz       $v0, .L8003C014
    /* 3CC08 8003C008 24080001 */   addiu     $t0, $zero, 0x1
    /* 3CC0C 8003C00C 3C01800B */  lui        $at, %hi(D_800B4984)
    /* 3CC10 8003C010 AC284984 */  sw         $t0, %lo(D_800B4984)($at)
  .L8003C014:
    /* 3CC14 8003C014 8FA900BC */  lw         $t1, 0xBC($sp)
  .L8003C018:
    /* 3CC18 8003C018 8FAA00B8 */  lw         $t2, 0xB8($sp)
    /* 3CC1C 8003C01C 27A50068 */  addiu      $a1, $sp, 0x68
    /* 3CC20 8003C020 15200003 */  bnez       $t1, .L8003C030
    /* 3CC24 8003C024 24060008 */   addiu     $a2, $zero, 0x8
    /* 3CC28 8003C028 114000B5 */  beqz       $t2, .L8003C300
    /* 3CC2C 8003C02C 26240078 */   addiu     $a0, $s1, 0x78
  .L8003C030:
    /* 3CC30 8003C030 27B00050 */  addiu      $s0, $sp, 0x50
    /* 3CC34 8003C034 0C01F510 */  jal        osCreateMesgQueue
    /* 3CC38 8003C038 02002025 */   or        $a0, $s0, $zero
    /* 3CC3C 8003C03C 24040004 */  addiu      $a0, $zero, 0x4
    /* 3CC40 8003C040 02002825 */  or         $a1, $s0, $zero
    /* 3CC44 8003C044 0C01F51C */  jal        osSetEventMesg
    /* 3CC48 8003C048 2406029B */   addiu     $a2, $zero, 0x29B
    /* 3CC4C 8003C04C 24040009 */  addiu      $a0, $zero, 0x9
    /* 3CC50 8003C050 02002825 */  or         $a1, $s0, $zero
    /* 3CC54 8003C054 0C01F51C */  jal        osSetEventMesg
    /* 3CC58 8003C058 2406029C */   addiu     $a2, $zero, 0x29C
    /* 3CC5C 8003C05C 02002025 */  or         $a0, $s0, $zero
    /* 3CC60 8003C060 2405029A */  addiu      $a1, $zero, 0x29A
    /* 3CC64 8003C064 0C01FA34 */  jal        osViSetEvent
    /* 3CC68 8003C068 24060001 */   addiu     $a2, $zero, 0x1
    /* 3CC6C 8003C06C 8E2202F4 */  lw         $v0, 0x2F4($s1)
    /* 3CC70 8003C070 00002825 */  or         $a1, $zero, $zero
    /* 3CC74 8003C074 50400004 */  beql       $v0, $zero, .L8003C088
    /* 3CC78 8003C078 8E2B02F8 */   lw        $t3, 0x2F8($s1)
    /* 3CC7C 8003C07C 10000003 */  b          .L8003C08C
    /* 3CC80 8003C080 AFA2004C */   sw        $v0, 0x4C($sp)
    /* 3CC84 8003C084 8E2B02F8 */  lw         $t3, 0x2F8($s1)
  .L8003C088:
    /* 3CC88 8003C088 AFAB004C */  sw         $t3, 0x4C($sp)
  .L8003C08C:
    /* 3CC8C 8003C08C 8FAC004C */  lw         $t4, 0x4C($sp)
    /* 3CC90 8003C090 27B10048 */  addiu      $s1, $sp, 0x48
    /* 3CC94 8003C094 02202025 */  or         $a0, $s1, $zero
    /* 3CC98 8003C098 8D8D0040 */  lw         $t5, 0x40($t4)
    /* 3CC9C 8003C09C 00003025 */  or         $a2, $zero, $zero
    /* 3CCA0 8003C0A0 0C00F314 */  jal        dlSetSegment
    /* 3CCA4 8003C0A4 AFAD0048 */   sw        $t5, 0x48($sp)
    /* 3CCA8 8003C0A8 3C06800C */  lui        $a2, %hi(D_800BCCAC)
    /* 3CCAC 8003C0AC 8CC6CCAC */  lw         $a2, %lo(D_800BCCAC)($a2)
    /* 3CCB0 8003C0B0 02202025 */  or         $a0, $s1, $zero
    /* 3CCB4 8003C0B4 0C00F314 */  jal        dlSetSegment
    /* 3CCB8 8003C0B8 24050001 */   addiu     $a1, $zero, 0x1
    /* 3CCBC 8003C0BC 3C06800C */  lui        $a2, %hi(D_800BCCB4)
    /* 3CCC0 8003C0C0 8CC6CCB4 */  lw         $a2, %lo(D_800BCCB4)($a2)
    /* 3CCC4 8003C0C4 02202025 */  or         $a0, $s1, $zero
    /* 3CCC8 8003C0C8 0C00F314 */  jal        dlSetSegment
    /* 3CCCC 8003C0CC 24050002 */   addiu     $a1, $zero, 0x2
    /* 3CCD0 8003C0D0 3C06800C */  lui        $a2, %hi(D_800BCCA8)
    /* 3CCD4 8003C0D4 8CC6CCA8 */  lw         $a2, %lo(D_800BCCA8)($a2)
    /* 3CCD8 8003C0D8 02202025 */  or         $a0, $s1, $zero
    /* 3CCDC 8003C0DC 24050004 */  addiu      $a1, $zero, 0x4
    /* 3CCE0 8003C0E0 0C00F314 */  jal        dlSetSegment
    /* 3CCE4 8003C0E4 24C6FB00 */   addiu     $a2, $a2, -0x500
    /* 3CCE8 8003C0E8 00002025 */  or         $a0, $zero, $zero
    /* 3CCEC 8003C0EC 00002825 */  or         $a1, $zero, $zero
    /* 3CCF0 8003C0F0 00003025 */  or         $a2, $zero, $zero
    /* 3CCF4 8003C0F4 0C0183AE */  jal        diPrintfSetBackground
    /* 3CCF8 8003C0F8 24070080 */   addiu     $a3, $zero, 0x80
    /* 3CCFC 8003C0FC 8FAE00BC */  lw         $t6, 0xBC($sp)
    /* 3CD00 8003C100 11C00023 */  beqz       $t6, .L8003C190
    /* 3CD04 8003C104 2404001E */   addiu     $a0, $zero, 0x1E
    /* 3CD08 8003C108 0C0183F4 */  jal        diPrintfSetPosition
    /* 3CD0C 8003C10C 2405001E */   addiu     $a1, $zero, 0x1E
    /* 3CD10 8003C110 3C04800A */  lui        $a0, %hi(D_8009A280)
    /* 3CD14 8003C114 2484A280 */  addiu      $a0, $a0, %lo(D_8009A280)
    /* 3CD18 8003C118 0C0182C8 */  jal        diPrintf
    /* 3CD1C 8003C11C 8FA500BC */   lw        $a1, 0xBC($sp)
    /* 3CD20 8003C120 8FA500A4 */  lw         $a1, 0xA4($sp)
    /* 3CD24 8003C124 8FAF00A0 */  lw         $t7, 0xA0($sp)
    /* 3CD28 8003C128 14A00003 */  bnez       $a1, .L8003C138
    /* 3CD2C 8003C12C 00000000 */   nop
    /* 3CD30 8003C130 51E00018 */  beql       $t7, $zero, .L8003C194
    /* 3CD34 8003C134 8FB900B8 */   lw        $t9, 0xB8($sp)
  .L8003C138:
    /* 3CD38 8003C138 10A00009 */  beqz       $a1, .L8003C160
    /* 3CD3C 8003C13C 2404001E */   addiu     $a0, $zero, 0x1E
    /* 3CD40 8003C140 0C0183F4 */  jal        diPrintfSetPosition
    /* 3CD44 8003C144 24050028 */   addiu     $a1, $zero, 0x28
    /* 3CD48 8003C148 3C04800A */  lui        $a0, %hi(D_8009A294)
    /* 3CD4C 8003C14C 8FA500A4 */  lw         $a1, 0xA4($sp)
    /* 3CD50 8003C150 2484A294 */  addiu      $a0, $a0, %lo(D_8009A294)
    /* 3CD54 8003C154 8FA60094 */  lw         $a2, 0x94($sp)
    /* 3CD58 8003C158 0C0182C8 */  jal        diPrintf
    /* 3CD5C 8003C15C 8FA700B4 */   lw        $a3, 0xB4($sp)
  .L8003C160:
    /* 3CD60 8003C160 8FB800A0 */  lw         $t8, 0xA0($sp)
    /* 3CD64 8003C164 2404001E */  addiu      $a0, $zero, 0x1E
    /* 3CD68 8003C168 5300000A */  beql       $t8, $zero, .L8003C194
    /* 3CD6C 8003C16C 8FB900B8 */   lw        $t9, 0xB8($sp)
    /* 3CD70 8003C170 0C0183F4 */  jal        diPrintfSetPosition
    /* 3CD74 8003C174 24050032 */   addiu     $a1, $zero, 0x32
    /* 3CD78 8003C178 3C04800A */  lui        $a0, %hi(D_8009A2B0)
    /* 3CD7C 8003C17C 2484A2B0 */  addiu      $a0, $a0, %lo(D_8009A2B0)
    /* 3CD80 8003C180 8FA500A0 */  lw         $a1, 0xA0($sp)
    /* 3CD84 8003C184 8FA60090 */  lw         $a2, 0x90($sp)
    /* 3CD88 8003C188 0C0182C8 */  jal        diPrintf
    /* 3CD8C 8003C18C 8FA700B0 */   lw        $a3, 0xB0($sp)
  .L8003C190:
    /* 3CD90 8003C190 8FB900B8 */  lw         $t9, 0xB8($sp)
  .L8003C194:
    /* 3CD94 8003C194 13200023 */  beqz       $t9, .L8003C224
    /* 3CD98 8003C198 2404001E */   addiu     $a0, $zero, 0x1E
    /* 3CD9C 8003C19C 0C0183F4 */  jal        diPrintfSetPosition
    /* 3CDA0 8003C1A0 24050046 */   addiu     $a1, $zero, 0x46
    /* 3CDA4 8003C1A4 3C04800A */  lui        $a0, %hi(D_8009A2CC)
    /* 3CDA8 8003C1A8 2484A2CC */  addiu      $a0, $a0, %lo(D_8009A2CC)
    /* 3CDAC 8003C1AC 0C0182C8 */  jal        diPrintf
    /* 3CDB0 8003C1B0 8FA500B8 */   lw        $a1, 0xB8($sp)
    /* 3CDB4 8003C1B4 8FA500A4 */  lw         $a1, 0xA4($sp)
    /* 3CDB8 8003C1B8 8FA800A0 */  lw         $t0, 0xA0($sp)
    /* 3CDBC 8003C1BC 14A00003 */  bnez       $a1, .L8003C1CC
    /* 3CDC0 8003C1C0 00000000 */   nop
    /* 3CDC4 8003C1C4 51000018 */  beql       $t0, $zero, .L8003C228
    /* 3CDC8 8003C1C8 A3A000C2 */   sb        $zero, 0xC2($sp)
  .L8003C1CC:
    /* 3CDCC 8003C1CC 10A00009 */  beqz       $a1, .L8003C1F4
    /* 3CDD0 8003C1D0 2404001E */   addiu     $a0, $zero, 0x1E
    /* 3CDD4 8003C1D4 0C0183F4 */  jal        diPrintfSetPosition
    /* 3CDD8 8003C1D8 24050050 */   addiu     $a1, $zero, 0x50
    /* 3CDDC 8003C1DC 3C04800A */  lui        $a0, %hi(D_8009A2E0)
    /* 3CDE0 8003C1E0 8FA500A4 */  lw         $a1, 0xA4($sp)
    /* 3CDE4 8003C1E4 2484A2E0 */  addiu      $a0, $a0, %lo(D_8009A2E0)
    /* 3CDE8 8003C1E8 8FA60094 */  lw         $a2, 0x94($sp)
    /* 3CDEC 8003C1EC 0C0182C8 */  jal        diPrintf
    /* 3CDF0 8003C1F0 8FA700B4 */   lw        $a3, 0xB4($sp)
  .L8003C1F4:
    /* 3CDF4 8003C1F4 8FA900A0 */  lw         $t1, 0xA0($sp)
    /* 3CDF8 8003C1F8 2404001E */  addiu      $a0, $zero, 0x1E
    /* 3CDFC 8003C1FC 5120000A */  beql       $t1, $zero, .L8003C228
    /* 3CE00 8003C200 A3A000C2 */   sb        $zero, 0xC2($sp)
    /* 3CE04 8003C204 0C0183F4 */  jal        diPrintfSetPosition
    /* 3CE08 8003C208 2405005A */   addiu     $a1, $zero, 0x5A
    /* 3CE0C 8003C20C 3C04800A */  lui        $a0, %hi(D_8009A2FC)
    /* 3CE10 8003C210 2484A2FC */  addiu      $a0, $a0, %lo(D_8009A2FC)
    /* 3CE14 8003C214 8FA500A0 */  lw         $a1, 0xA0($sp)
    /* 3CE18 8003C218 8FA60090 */  lw         $a2, 0x90($sp)
    /* 3CE1C 8003C21C 0C0182C8 */  jal        diPrintf
    /* 3CE20 8003C220 8FA700B0 */   lw        $a3, 0xB0($sp)
  .L8003C224:
    /* 3CE24 8003C224 A3A000C2 */  sb         $zero, 0xC2($sp)
  .L8003C228:
    /* 3CE28 8003C228 240A0001 */  addiu      $t2, $zero, 0x1
    /* 3CE2C 8003C22C A3AA00C2 */  sb         $t2, 0xC2($sp)
    /* 3CE30 8003C230 2404001E */  addiu      $a0, $zero, 0x1E
    /* 3CE34 8003C234 2405006E */  addiu      $a1, $zero, 0x6E
    /* 3CE38 8003C238 AFA000BC */  sw         $zero, 0xBC($sp)
    /* 3CE3C 8003C23C AFA000B8 */  sw         $zero, 0xB8($sp)
    /* 3CE40 8003C240 0C0183F4 */  jal        diPrintfSetPosition
    /* 3CE44 8003C244 24100001 */   addiu     $s0, $zero, 0x1
    /* 3CE48 8003C248 3C04800A */  lui        $a0, %hi(D_8009A318)
    /* 3CE4C 8003C24C 3C058009 */  lui        $a1, %hi(D_8008C8F0)
    /* 3CE50 8003C250 3C068009 */  lui        $a2, %hi(D_8008C8F4)
    /* 3CE54 8003C254 3C078009 */  lui        $a3, %hi(D_8008C8F8)
    /* 3CE58 8003C258 8CE7C8F8 */  lw         $a3, %lo(D_8008C8F8)($a3)
    /* 3CE5C 8003C25C 8CC6C8F4 */  lw         $a2, %lo(D_8008C8F4)($a2)
    /* 3CE60 8003C260 8CA5C8F0 */  lw         $a1, %lo(D_8008C8F0)($a1)
    /* 3CE64 8003C264 0C0182C8 */  jal        diPrintf
    /* 3CE68 8003C268 2484A318 */   addiu     $a0, $a0, %lo(D_8009A318)
    /* 3CE6C 8003C26C 2404001E */  addiu      $a0, $zero, 0x1E
    /* 3CE70 8003C270 0C0183F4 */  jal        diPrintfSetPosition
    /* 3CE74 8003C274 24050078 */   addiu     $a1, $zero, 0x78
    /* 3CE78 8003C278 3C04800A */  lui        $a0, %hi(D_8009A334)
    /* 3CE7C 8003C27C 3C058009 */  lui        $a1, %hi(D_8008C8FC)
    /* 3CE80 8003C280 24A5C8FC */  addiu      $a1, $a1, %lo(D_8008C8FC)
    /* 3CE84 8003C284 0C0182C8 */  jal        diPrintf
    /* 3CE88 8003C288 2484A334 */   addiu     $a0, $a0, %lo(D_8009A334)
    /* 3CE8C 8003C28C 0C0182E5 */  jal        diPrintfFlush
    /* 3CE90 8003C290 02202025 */   or        $a0, $s1, $zero
    /* 3CE94 8003C294 3C0400AA */  lui        $a0, (0xAAAA82 >> 16)
    /* 3CE98 8003C298 0C01FA78 */  jal        __osSpSetStatus
    /* 3CE9C 8003C29C 3484AA82 */   ori       $a0, $a0, (0xAAAA82 & 0xFFFF)
    /* 3CEA0 8003C2A0 0C01FA7C */  jal        osDpSetStatus
    /* 3CEA4 8003C2A4 240401D6 */   addiu     $a0, $zero, 0x1D6
    /* 3CEA8 8003C2A8 8FAB0048 */  lw         $t3, 0x48($sp)
    /* 3CEAC 8003C2AC 3C0DE900 */  lui        $t5, (0xE9000000 >> 16)
    /* 3CEB0 8003C2B0 3C18DF00 */  lui        $t8, (0xDF000000 >> 16)
    /* 3CEB4 8003C2B4 256C0008 */  addiu      $t4, $t3, 0x8
    /* 3CEB8 8003C2B8 AFAC0048 */  sw         $t4, 0x48($sp)
    /* 3CEBC 8003C2BC AD600004 */  sw         $zero, 0x4($t3)
    /* 3CEC0 8003C2C0 AD6D0000 */  sw         $t5, 0x0($t3)
    /* 3CEC4 8003C2C4 8FAE0048 */  lw         $t6, 0x48($sp)
    /* 3CEC8 8003C2C8 25CF0008 */  addiu      $t7, $t6, 0x8
    /* 3CECC 8003C2CC AFAF0048 */  sw         $t7, 0x48($sp)
    /* 3CED0 8003C2D0 ADC00004 */  sw         $zero, 0x4($t6)
    /* 3CED4 8003C2D4 ADD80000 */  sw         $t8, 0x0($t6)
    /* 3CED8 8003C2D8 0C01F7EC */  jal        osWritebackDCacheAll
    /* 3CEDC 8003C2DC 00000000 */   nop
    /* 3CEE0 8003C2E0 8FB0004C */  lw         $s0, 0x4C($sp)
    /* 3CEE4 8003C2E4 26100010 */  addiu      $s0, $s0, 0x10
    /* 3CEE8 8003C2E8 0C01FAC7 */  jal        osSpTaskLoad
    /* 3CEEC 8003C2EC 02002025 */   or        $a0, $s0, $zero
    /* 3CEF0 8003C2F0 0C01FB2B */  jal        osSpTaskStartGo
    /* 3CEF4 8003C2F4 02002025 */   or        $a0, $s0, $zero
  .L8003C2F8:
    /* 3CEF8 8003C2F8 1000FFFF */  b          .L8003C2F8
    /* 3CEFC 8003C2FC 00000000 */   nop
  .L8003C300:
    /* 3CF00 8003C300 12000002 */  beqz       $s0, .L8003C30C
    /* 3CF04 8003C304 27A500D4 */   addiu     $a1, $sp, 0xD4
    /* 3CF08 8003C308 AE2002F4 */  sw         $zero, 0x2F4($s1)
  .L8003C30C:
    /* 3CF0C 8003C30C 93B900C2 */  lbu        $t9, 0xC2($sp)
    /* 3CF10 8003C310 00003025 */  or         $a2, $zero, $zero
    /* 3CF14 8003C314 13200002 */  beqz       $t9, .L8003C320
    /* 3CF18 8003C318 00000000 */   nop
    /* 3CF1C 8003C31C AE2002F8 */  sw         $zero, 0x2F8($s1)
  .L8003C320:
    /* 3CF20 8003C320 0C01F4C0 */  jal        osRecvMesg
    /* 3CF24 8003C324 AFA40038 */   sw        $a0, 0x38($sp)
    /* 3CF28 8003C328 2410FFFF */  addiu      $s0, $zero, -0x1
    /* 3CF2C 8003C32C 10500009 */  beq        $v0, $s0, .L8003C354
    /* 3CF30 8003C330 02202025 */   or        $a0, $s1, $zero
  .L8003C334:
    /* 3CF34 8003C334 0C00F237 */  jal        __scAppendList
    /* 3CF38 8003C338 8FA500D4 */   lw        $a1, 0xD4($sp)
    /* 3CF3C 8003C33C 8FA40038 */  lw         $a0, 0x38($sp)
    /* 3CF40 8003C340 27A500D4 */  addiu      $a1, $sp, 0xD4
    /* 3CF44 8003C344 0C01F4C0 */  jal        osRecvMesg
    /* 3CF48 8003C348 00003025 */   or        $a2, $zero, $zero
    /* 3CF4C 8003C34C 5450FFF9 */  bnel       $v0, $s0, .L8003C334
    /* 3CF50 8003C350 02202025 */   or        $a0, $s1, $zero
  .L8003C354:
    /* 3CF54 8003C354 8E2802F4 */  lw         $t0, 0x2F4($s1)
    /* 3CF58 8003C358 8E2B02F8 */  lw         $t3, 0x2F8($s1)
    /* 3CF5C 8003C35C 02202025 */  or         $a0, $s1, $zero
    /* 3CF60 8003C360 2D090001 */  sltiu      $t1, $t0, 0x1
    /* 3CF64 8003C364 00095040 */  sll        $t2, $t1, 1
    /* 3CF68 8003C368 2D6C0001 */  sltiu      $t4, $t3, 0x1
    /* 3CF6C 8003C36C 014C8025 */  or         $s0, $t2, $t4
    /* 3CF70 8003C370 02003825 */  or         $a3, $s0, $zero
    /* 3CF74 8003C374 27A500C8 */  addiu      $a1, $sp, 0xC8
    /* 3CF78 8003C378 0C00F297 */  jal        __scChooseTasks
    /* 3CF7C 8003C37C 27A600C4 */   addiu     $a2, $sp, 0xC4
    /* 3CF80 8003C380 10500004 */  beq        $v0, $s0, .L8003C394
    /* 3CF84 8003C384 02202025 */   or        $a0, $s1, $zero
    /* 3CF88 8003C388 8FA500C8 */  lw         $a1, 0xC8($sp)
    /* 3CF8C 8003C38C 0C00F250 */  jal        __scExec
    /* 3CF90 8003C390 8FA600C4 */   lw        $a2, 0xC4($sp)
  .L8003C394:
    /* 3CF94 8003C394 3C0F8009 */  lui        $t7, %hi(D_80091904)
    /* 3CF98 8003C398 8DEF1904 */  lw         $t7, %lo(D_80091904)($t7)
    /* 3CF9C 8003C39C 3C0E8009 */  lui        $t6, %hi(D_80091900)
    /* 3CFA0 8003C3A0 8DCE1900 */  lw         $t6, %lo(D_80091900)($t6)
    /* 3CFA4 8003C3A4 25F90001 */  addiu      $t9, $t7, 0x1
    /* 3CFA8 8003C3A8 2F210001 */  sltiu      $at, $t9, 0x1
    /* 3CFAC 8003C3AC 01C1C021 */  addu       $t8, $t6, $at
    /* 3CFB0 8003C3B0 3C018009 */  lui        $at, %hi(D_80091900)
    /* 3CFB4 8003C3B4 3C028009 */  lui        $v0, %hi(D_800918F0)
    /* 3CFB8 8003C3B8 244218F0 */  addiu      $v0, $v0, %lo(D_800918F0)
    /* 3CFBC 8003C3BC AC381900 */  sw         $t8, %lo(D_80091900)($at)
    /* 3CFC0 8003C3C0 AC391904 */  sw         $t9, %lo(D_80091904)($at)
    /* 3CFC4 8003C3C4 8C4D0000 */  lw         $t5, 0x0($v0)
    /* 3CFC8 8003C3C8 25A80001 */  addiu      $t0, $t5, 0x1
    /* 3CFCC 8003C3CC AC480000 */  sw         $t0, 0x0($v0)
    /* 3CFD0 8003C3D0 8E290300 */  lw         $t1, 0x300($s1)
    /* 3CFD4 8003C3D4 8E2302FC */  lw         $v1, 0x2FC($s1)
    /* 3CFD8 8003C3D8 252B0001 */  addiu      $t3, $t1, 0x1
    /* 3CFDC 8003C3DC 10600019 */  beqz       $v1, .L8003C444
    /* 3CFE0 8003C3E0 AE2B0300 */   sw        $t3, 0x300($s1)
    /* 3CFE4 8003C3E4 2D610002 */  sltiu      $at, $t3, 0x2
    /* 3CFE8 8003C3E8 54200017 */  bnel       $at, $zero, .L8003C448
    /* 3CFEC 8003C3EC 8E3002E0 */   lw        $s0, 0x2E0($s1)
    /* 3CFF0 8003C3F0 8C640050 */  lw         $a0, 0x50($v1)
    /* 3CFF4 8003C3F4 00601025 */  or         $v0, $v1, $zero
    /* 3CFF8 8003C3F8 50800011 */  beql       $a0, $zero, .L8003C440
    /* 3CFFC 8003C3FC AE200300 */   sw        $zero, 0x300($s1)
    /* 3D000 8003C400 8C6C0068 */  lw         $t4, 0x68($v1)
    /* 3D004 8003C404 24060001 */  addiu      $a2, $zero, 0x1
    /* 3D008 8003C408 15800006 */  bnez       $t4, .L8003C424
    /* 3D00C 8003C40C 00000000 */   nop
    /* 3D010 8003C410 8C6E0054 */  lw         $t6, 0x54($v1)
    /* 3D014 8003C414 3C058009 */  lui        $a1, %hi(D_800918D0)
    /* 3D018 8003C418 24A518D0 */  addiu      $a1, $a1, %lo(D_800918D0)
    /* 3D01C 8003C41C 11C00005 */  beqz       $t6, .L8003C434
    /* 3D020 8003C420 00000000 */   nop
  .L8003C424:
    /* 3D024 8003C424 0C01F46C */  jal        osSendMesg
    /* 3D028 8003C428 8C450054 */   lw        $a1, 0x54($v0)
    /* 3D02C 8003C42C 10000004 */  b          .L8003C440
    /* 3D030 8003C430 AE200300 */   sw        $zero, 0x300($s1)
  .L8003C434:
    /* 3D034 8003C434 0C01F46C */  jal        osSendMesg
    /* 3D038 8003C438 24060001 */   addiu     $a2, $zero, 0x1
    /* 3D03C 8003C43C AE200300 */  sw         $zero, 0x300($s1)
  .L8003C440:
    /* 3D040 8003C440 AE2002FC */  sw         $zero, 0x2FC($s1)
  .L8003C444:
    /* 3D044 8003C444 8E3002E0 */  lw         $s0, 0x2E0($s1)
  .L8003C448:
    /* 3D048 8003C448 52000023 */  beql       $s0, $zero, .L8003C4D8
    /* 3D04C 8003C44C 8FBF002C */   lw        $ra, 0x2C($sp)
    /* 3D050 8003C450 92020000 */  lbu        $v0, 0x0($s0)
  .L8003C454:
    /* 3D054 8003C454 24010001 */  addiu      $at, $zero, 0x1
    /* 3D058 8003C458 3C048009 */  lui        $a0, %hi(D_80091900)
    /* 3D05C 8003C45C 14410014 */  bne        $v0, $at, .L8003C4B0
    /* 3D060 8003C460 3C058009 */   lui       $a1, %hi(D_80091904)
    /* 3D064 8003C464 8C841900 */  lw         $a0, %lo(D_80091900)($a0)
    /* 3D068 8003C468 8CA51904 */  lw         $a1, %lo(D_80091904)($a1)
    /* 3D06C 8003C46C 24060000 */  addiu      $a2, $zero, 0x0
    /* 3D070 8003C470 0C01FB47 */  jal        __ull_rem
    /* 3D074 8003C474 24070002 */   addiu     $a3, $zero, 0x2
    /* 3D078 8003C478 54400014 */  bnel       $v0, $zero, .L8003C4CC
    /* 3D07C 8003C47C 8E100004 */   lw        $s0, 0x4($s0)
    /* 3D080 8003C480 14600011 */  bnez       $v1, .L8003C4C8
    /* 3D084 8003C484 02202825 */   or        $a1, $s1, $zero
    /* 3D088 8003C488 8E040008 */  lw         $a0, 0x8($s0)
    /* 3D08C 8003C48C 0C01F46C */  jal        osSendMesg
    /* 3D090 8003C490 00003025 */   or        $a2, $zero, $zero
    /* 3D094 8003C494 8E2F02E4 */  lw         $t7, 0x2E4($s1)
    /* 3D098 8003C498 51E0000C */  beql       $t7, $zero, .L8003C4CC
    /* 3D09C 8003C49C 8E100004 */   lw        $s0, 0x4($s0)
    /* 3D0A0 8003C4A0 0C00EE70 */  jal        __scSchedule
    /* 3D0A4 8003C4A4 02202025 */   or        $a0, $s1, $zero
    /* 3D0A8 8003C4A8 10000008 */  b          .L8003C4CC
    /* 3D0AC 8003C4AC 8E100004 */   lw        $s0, 0x4($s0)
  .L8003C4B0:
    /* 3D0B0 8003C4B0 24010002 */  addiu      $at, $zero, 0x2
    /* 3D0B4 8003C4B4 14410004 */  bne        $v0, $at, .L8003C4C8
    /* 3D0B8 8003C4B8 02202825 */   or        $a1, $s1, $zero
    /* 3D0BC 8003C4BC 8E040008 */  lw         $a0, 0x8($s0)
    /* 3D0C0 8003C4C0 0C01F46C */  jal        osSendMesg
    /* 3D0C4 8003C4C4 00003025 */   or        $a2, $zero, $zero
  .L8003C4C8:
    /* 3D0C8 8003C4C8 8E100004 */  lw         $s0, 0x4($s0)
  .L8003C4CC:
    /* 3D0CC 8003C4CC 5600FFE1 */  bnel       $s0, $zero, .L8003C454
    /* 3D0D0 8003C4D0 92020000 */   lbu       $v0, 0x0($s0)
    /* 3D0D4 8003C4D4 8FBF002C */  lw         $ra, 0x2C($sp)
  .L8003C4D8:
    /* 3D0D8 8003C4D8 8FB00024 */  lw         $s0, 0x24($sp)
    /* 3D0DC 8003C4DC 8FB10028 */  lw         $s1, 0x28($sp)
    /* 3D0E0 8003C4E0 03E00008 */  jr         $ra
    /* 3D0E4 8003C4E4 27BD00D8 */   addiu     $sp, $sp, 0xD8
endlabel __scHandleRetrace

/* DKR 64%. */
glabel __scHandleRSP
    /* 3D0E8 8003C4E8 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 3D0EC 8003C4EC AFB00018 */  sw         $s0, 0x18($sp)
    /* 3D0F0 8003C4F0 00808025 */  or         $s0, $a0, $zero
    /* 3D0F4 8003C4F4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3D0F8 8003C4F8 AFA00030 */  sw         $zero, 0x30($sp)
    /* 3D0FC 8003C4FC AFA0002C */  sw         $zero, 0x2C($sp)
    /* 3D100 8003C500 8E0502F4 */  lw         $a1, 0x2F4($s0)
    /* 3D104 8003C504 AE0002F4 */  sw         $zero, 0x2F4($s0)
    /* 3D108 8003C508 24010002 */  addiu      $at, $zero, 0x2
    /* 3D10C 8003C50C 8CAE0010 */  lw         $t6, 0x10($a1)
    /* 3D110 8003C510 55C10039 */  bnel       $t6, $at, .L8003C5F8
    /* 3D114 8003C514 8CA20004 */   lw        $v0, 0x4($a1)
    /* 3D118 8003C518 0C01FBEC */  jal        osGetCount
    /* 3D11C 8003C51C AFA50034 */   sw        $a1, 0x34($sp)
    /* 3D120 8003C520 3C03800B */  lui        $v1, %hi(D_800B4994)
    /* 3D124 8003C524 24634994 */  addiu      $v1, $v1, %lo(D_800B4994)
    /* 3D128 8003C528 AC620000 */  sw         $v0, 0x0($v1)
    /* 3D12C 8003C52C 3C18800B */  lui        $t8, %hi(D_800B4990)
    /* 3D130 8003C530 8F184990 */  lw         $t8, %lo(D_800B4990)($t8)
    /* 3D134 8003C534 3C048009 */  lui        $a0, %hi(D_800918EC)
    /* 3D138 8003C538 3C068009 */  lui        $a2, %hi(D_800918E4)
    /* 3D13C 8003C53C 0058C823 */  subu       $t9, $v0, $t8
    /* 3D140 8003C540 44992000 */  mtc1       $t9, $f4
    /* 3D144 8003C544 3C078009 */  lui        $a3, %hi(D_800918E0)
    /* 3D148 8003C548 24E718E0 */  addiu      $a3, $a3, %lo(D_800918E0)
    /* 3D14C 8003C54C 24C618E4 */  addiu      $a2, $a2, %lo(D_800918E4)
    /* 3D150 8003C550 248418EC */  addiu      $a0, $a0, %lo(D_800918EC)
    /* 3D154 8003C554 8FA50034 */  lw         $a1, 0x34($sp)
    /* 3D158 8003C558 07210005 */  bgez       $t9, .L8003C570
    /* 3D15C 8003C55C 468021A0 */   cvt.s.w   $f6, $f4
    /* 3D160 8003C560 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 3D164 8003C564 44814000 */  mtc1       $at, $f8
    /* 3D168 8003C568 00000000 */  nop
    /* 3D16C 8003C56C 46083180 */  add.s      $f6, $f6, $f8
  .L8003C570:
    /* 3D170 8003C570 3C014270 */  lui        $at, (0x42700000 >> 16)
    /* 3D174 8003C574 44815000 */  mtc1       $at, $f10
    /* 3D178 8003C578 3C01800A */  lui        $at, %hi(D_8009A344)
    /* 3D17C 8003C57C C432A344 */  lwc1       $f18, %lo(D_8009A344)($at)
    /* 3D180 8003C580 460A3402 */  mul.s      $f16, $f6, $f10
    /* 3D184 8003C584 C4EA0000 */  lwc1       $f10, 0x0($a3)
    /* 3D188 8003C588 C4C80000 */  lwc1       $f8, 0x0($a2)
    /* 3D18C 8003C58C 3C028009 */  lui        $v0, %hi(D_800918F0)
    /* 3D190 8003C590 46128103 */  div.s      $f4, $f16, $f18
    /* 3D194 8003C594 E4840000 */  swc1       $f4, 0x0($a0)
    /* 3D198 8003C598 C4800000 */  lwc1       $f0, 0x0($a0)
    /* 3D19C 8003C59C 4600503C */  c.lt.s     $f10, $f0
    /* 3D1A0 8003C5A0 46004180 */  add.s      $f6, $f8, $f0
    /* 3D1A4 8003C5A4 45000002 */  bc1f       .L8003C5B0
    /* 3D1A8 8003C5A8 E4C60000 */   swc1      $f6, 0x0($a2)
    /* 3D1AC 8003C5AC E4E00000 */  swc1       $f0, 0x0($a3)
  .L8003C5B0:
    /* 3D1B0 8003C5B0 8C4218F0 */  lw         $v0, %lo(D_800918F0)($v0)
    /* 3D1B4 8003C5B4 240103E8 */  addiu      $at, $zero, 0x3E8
    /* 3D1B8 8003C5B8 0041001A */  div        $zero, $v0, $at
    /* 3D1BC 8003C5BC 00004010 */  mfhi       $t0
    /* 3D1C0 8003C5C0 24010001 */  addiu      $at, $zero, 0x1
    /* 3D1C4 8003C5C4 11010002 */  beq        $t0, $at, .L8003C5D0
    /* 3D1C8 8003C5C8 24010002 */   addiu     $at, $zero, 0x2
    /* 3D1CC 8003C5CC 15010009 */  bne        $t0, $at, .L8003C5F4
  .L8003C5D0:
    /* 3D1D0 8003C5D0 3C0143FA */   lui       $at, (0x43FA0000 >> 16)
    /* 3D1D4 8003C5D4 44819000 */  mtc1       $at, $f18
    /* 3D1D8 8003C5D8 C4D00000 */  lwc1       $f16, 0x0($a2)
    /* 3D1DC 8003C5DC 44800000 */  mtc1       $zero, $f0
    /* 3D1E0 8003C5E0 3C018009 */  lui        $at, %hi(D_800918E8)
    /* 3D1E4 8003C5E4 46128103 */  div.s      $f4, $f16, $f18
    /* 3D1E8 8003C5E8 E42418E8 */  swc1       $f4, %lo(D_800918E8)($at)
    /* 3D1EC 8003C5EC E4C00000 */  swc1       $f0, 0x0($a2)
    /* 3D1F0 8003C5F0 E4E00000 */  swc1       $f0, 0x0($a3)
  .L8003C5F4:
    /* 3D1F4 8003C5F4 8CA20004 */  lw         $v0, 0x4($a1)
  .L8003C5F8:
    /* 3D1F8 8003C5F8 2401FFFD */  addiu      $at, $zero, -0x3
    /* 3D1FC 8003C5FC 02002025 */  or         $a0, $s0, $zero
    /* 3D200 8003C600 30490010 */  andi       $t1, $v0, 0x10
    /* 3D204 8003C604 11200024 */  beqz       $t1, .L8003C698
    /* 3D208 8003C608 00415824 */   and       $t3, $v0, $at
    /* 3D20C 8003C60C 24A40010 */  addiu      $a0, $a1, 0x10
    /* 3D210 8003C610 0C01FBF0 */  jal        osSpTaskYielded
    /* 3D214 8003C614 AFA50034 */   sw        $a1, 0x34($sp)
    /* 3D218 8003C618 10400014 */  beqz       $v0, .L8003C66C
    /* 3D21C 8003C61C 8FA50034 */   lw        $a1, 0x34($sp)
    /* 3D220 8003C620 8CAA0004 */  lw         $t2, 0x4($a1)
    /* 3D224 8003C624 8CAC0008 */  lw         $t4, 0x8($a1)
    /* 3D228 8003C628 24010003 */  addiu      $at, $zero, 0x3
    /* 3D22C 8003C62C 354B0020 */  ori        $t3, $t2, 0x20
    /* 3D230 8003C630 318D0007 */  andi       $t5, $t4, 0x7
    /* 3D234 8003C634 15A10011 */  bne        $t5, $at, .L8003C67C
    /* 3D238 8003C638 ACAB0004 */   sw        $t3, 0x4($a1)
    /* 3D23C 8003C63C 8E0E02E8 */  lw         $t6, 0x2E8($s0)
    /* 3D240 8003C640 ACAE0000 */  sw         $t6, 0x0($a1)
    /* 3D244 8003C644 8E0F02F0 */  lw         $t7, 0x2F0($s0)
    /* 3D248 8003C648 AE0502E8 */  sw         $a1, 0x2E8($s0)
    /* 3D24C 8003C64C 55E00003 */  bnel       $t7, $zero, .L8003C65C
    /* 3D250 8003C650 8CB80060 */   lw        $t8, 0x60($a1)
    /* 3D254 8003C654 AE0502F0 */  sw         $a1, 0x2F0($s0)
    /* 3D258 8003C658 8CB80060 */  lw         $t8, 0x60($a1)
  .L8003C65C:
    /* 3D25C 8003C65C 53000008 */  beql       $t8, $zero, .L8003C680
    /* 3D260 8003C660 8CA90008 */   lw        $t1, 0x8($a1)
    /* 3D264 8003C664 10000006 */  b          .L8003C680
    /* 3D268 8003C668 8CA90008 */   lw        $t1, 0x8($a1)
  .L8003C66C:
    /* 3D26C 8003C66C 8CB90004 */  lw         $t9, 0x4($a1)
    /* 3D270 8003C670 2401FFFD */  addiu      $at, $zero, -0x3
    /* 3D274 8003C674 03214024 */  and        $t0, $t9, $at
    /* 3D278 8003C678 ACA80004 */  sw         $t0, 0x4($a1)
  .L8003C67C:
    /* 3D27C 8003C67C 8CA90008 */  lw         $t1, 0x8($a1)
  .L8003C680:
    /* 3D280 8003C680 24010003 */  addiu      $at, $zero, 0x3
    /* 3D284 8003C684 312A0007 */  andi       $t2, $t1, 0x7
    /* 3D288 8003C688 51410006 */  beql       $t2, $at, .L8003C6A4
    /* 3D28C 8003C68C 8E0C02F4 */   lw        $t4, 0x2F4($s0)
    /* 3D290 8003C690 10000004 */  b          .L8003C6A4
    /* 3D294 8003C694 8E0C02F4 */   lw        $t4, 0x2F4($s0)
  .L8003C698:
    /* 3D298 8003C698 0C00F1F7 */  jal        __scTaskComplete
    /* 3D29C 8003C69C ACAB0004 */   sw        $t3, 0x4($a1)
    /* 3D2A0 8003C6A0 8E0C02F4 */  lw         $t4, 0x2F4($s0)
  .L8003C6A4:
    /* 3D2A4 8003C6A4 8E0F02F8 */  lw         $t7, 0x2F8($s0)
    /* 3D2A8 8003C6A8 02002025 */  or         $a0, $s0, $zero
    /* 3D2AC 8003C6AC 2D8D0001 */  sltiu      $t5, $t4, 0x1
    /* 3D2B0 8003C6B0 000D7040 */  sll        $t6, $t5, 1
    /* 3D2B4 8003C6B4 2DF80001 */  sltiu      $t8, $t7, 0x1
    /* 3D2B8 8003C6B8 01D83825 */  or         $a3, $t6, $t8
    /* 3D2BC 8003C6BC AFA70028 */  sw         $a3, 0x28($sp)
    /* 3D2C0 8003C6C0 27A50030 */  addiu      $a1, $sp, 0x30
    /* 3D2C4 8003C6C4 0C00F297 */  jal        __scChooseTasks
    /* 3D2C8 8003C6C8 27A6002C */   addiu     $a2, $sp, 0x2C
    /* 3D2CC 8003C6CC 8FA70028 */  lw         $a3, 0x28($sp)
    /* 3D2D0 8003C6D0 02002025 */  or         $a0, $s0, $zero
    /* 3D2D4 8003C6D4 8FA50030 */  lw         $a1, 0x30($sp)
    /* 3D2D8 8003C6D8 50470004 */  beql       $v0, $a3, .L8003C6EC
    /* 3D2DC 8003C6DC 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 3D2E0 8003C6E0 0C00F250 */  jal        __scExec
    /* 3D2E4 8003C6E4 8FA6002C */   lw        $a2, 0x2C($sp)
    /* 3D2E8 8003C6E8 8FBF001C */  lw         $ra, 0x1C($sp)
  .L8003C6EC:
    /* 3D2EC 8003C6EC 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3D2F0 8003C6F0 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 3D2F4 8003C6F4 03E00008 */  jr         $ra
    /* 3D2F8 8003C6F8 00000000 */   nop
endlabel __scHandleRSP

/* DKR 81%. */
glabel __scHandleRDP
    /* 3D2FC 8003C6FC 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 3D300 8003C700 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3D304 8003C704 AFA00020 */  sw         $zero, 0x20($sp)
    /* 3D308 8003C708 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 3D30C 8003C70C 8C8502F8 */  lw         $a1, 0x2F8($a0)
    /* 3D310 8003C710 AC8002F8 */  sw         $zero, 0x2F8($a0)
    /* 3D314 8003C714 2401FFFE */  addiu      $at, $zero, -0x2
    /* 3D318 8003C718 8CAE0004 */  lw         $t6, 0x4($a1)
    /* 3D31C 8003C71C 01C17824 */  and        $t7, $t6, $at
    /* 3D320 8003C720 ACAF0004 */  sw         $t7, 0x4($a1)
    /* 3D324 8003C724 0C00F1F7 */  jal        __scTaskComplete
    /* 3D328 8003C728 AFA40028 */   sw        $a0, 0x28($sp)
    /* 3D32C 8003C72C 8FA40028 */  lw         $a0, 0x28($sp)
    /* 3D330 8003C730 27A50020 */  addiu      $a1, $sp, 0x20
    /* 3D334 8003C734 27A6001C */  addiu      $a2, $sp, 0x1C
    /* 3D338 8003C738 8C9802F4 */  lw         $t8, 0x2F4($a0)
    /* 3D33C 8003C73C 8C8902F8 */  lw         $t1, 0x2F8($a0)
    /* 3D340 8003C740 2F190001 */  sltiu      $t9, $t8, 0x1
    /* 3D344 8003C744 00194040 */  sll        $t0, $t9, 1
    /* 3D348 8003C748 2D2A0001 */  sltiu      $t2, $t1, 0x1
    /* 3D34C 8003C74C 010A3825 */  or         $a3, $t0, $t2
    /* 3D350 8003C750 0C00F297 */  jal        __scChooseTasks
    /* 3D354 8003C754 AFA70018 */   sw        $a3, 0x18($sp)
    /* 3D358 8003C758 8FA70018 */  lw         $a3, 0x18($sp)
    /* 3D35C 8003C75C 8FA40028 */  lw         $a0, 0x28($sp)
    /* 3D360 8003C760 8FA50020 */  lw         $a1, 0x20($sp)
    /* 3D364 8003C764 50470004 */  beql       $v0, $a3, .L8003C778
    /* 3D368 8003C768 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 3D36C 8003C76C 0C00F250 */  jal        __scExec
    /* 3D370 8003C770 8FA6001C */   lw        $a2, 0x1C($sp)
    /* 3D374 8003C774 8FBF0014 */  lw         $ra, 0x14($sp)
  .L8003C778:
    /* 3D378 8003C778 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 3D37C 8003C77C 03E00008 */  jr         $ra
    /* 3D380 8003C780 00000000 */   nop
endlabel __scHandleRDP

/* DKR 67%. */
glabel __scTaskReady
    /* 3D384 8003C784 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3D388 8003C788 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3D38C 8003C78C AFA40020 */  sw         $a0, 0x20($sp)
    /* 3D390 8003C790 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 3D394 8003C794 00001025 */  or         $v0, $zero, $zero
    /* 3D398 8003C798 11C0000C */  beqz       $t6, .L8003C7CC
    /* 3D39C 8003C79C 00000000 */   nop
    /* 3D3A0 8003C7A0 0C01FC10 */  jal        osViGetCurrentFramebuffer
    /* 3D3A4 8003C7A4 00000000 */   nop
    /* 3D3A8 8003C7A8 0C01FC20 */  jal        osViGetNextFramebuffer
    /* 3D3AC 8003C7AC AFA2001C */   sw        $v0, 0x1C($sp)
    /* 3D3B0 8003C7B0 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 3D3B4 8003C7B4 104F0003 */  beq        $v0, $t7, .L8003C7C4
    /* 3D3B8 8003C7B8 00000000 */   nop
    /* 3D3BC 8003C7BC 10000003 */  b          .L8003C7CC
    /* 3D3C0 8003C7C0 00001025 */   or        $v0, $zero, $zero
  .L8003C7C4:
    /* 3D3C4 8003C7C4 10000001 */  b          .L8003C7CC
    /* 3D3C8 8003C7C8 8FA20020 */   lw        $v0, 0x20($sp)
  .L8003C7CC:
    /* 3D3CC 8003C7CC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3D3D0 8003C7D0 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3D3D4 8003C7D4 03E00008 */  jr         $ra
    /* 3D3D8 8003C7D8 00000000 */   nop
endlabel __scTaskReady

/* DKR 67%. */
glabel __scTaskComplete
    /* 3D3DC 8003C7DC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3D3E0 8003C7E0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3D3E4 8003C7E4 AFA40018 */  sw         $a0, 0x18($sp)
    /* 3D3E8 8003C7E8 00A03825 */  or         $a3, $a1, $zero
    /* 3D3EC 8003C7EC 8CEE0004 */  lw         $t6, 0x4($a3)
    /* 3D3F0 8003C7F0 00001025 */  or         $v0, $zero, $zero
    /* 3D3F4 8003C7F4 31CF0003 */  andi       $t7, $t6, 0x3
    /* 3D3F8 8003C7F8 15E00034 */  bnez       $t7, .L8003C8CC
    /* 3D3FC 8003C7FC 00000000 */   nop
    /* 3D400 8003C800 8CE40050 */  lw         $a0, 0x50($a3)
    /* 3D404 8003C804 1080002F */  beqz       $a0, .L8003C8C4
    /* 3D408 8003C808 00000000 */   nop
    /* 3D40C 8003C80C 8CF80008 */  lw         $t8, 0x8($a3)
    /* 3D410 8003C810 8FA80018 */  lw         $t0, 0x18($sp)
    /* 3D414 8003C814 33190020 */  andi       $t9, $t8, 0x20
    /* 3D418 8003C818 5320001C */  beql       $t9, $zero, .L8003C88C
    /* 3D41C 8003C81C 8CED0068 */   lw        $t5, 0x68($a3)
    /* 3D420 8003C820 8D090300 */  lw         $t1, 0x300($t0)
    /* 3D424 8003C824 24020001 */  addiu      $v0, $zero, 0x1
    /* 3D428 8003C828 2D210002 */  sltiu      $at, $t1, 0x2
    /* 3D42C 8003C82C 50200004 */  beql       $at, $zero, .L8003C840
    /* 3D430 8003C830 8CEA0068 */   lw        $t2, 0x68($a3)
    /* 3D434 8003C834 10000025 */  b          .L8003C8CC
    /* 3D438 8003C838 AD0702FC */   sw        $a3, 0x2FC($t0)
    /* 3D43C 8003C83C 8CEA0068 */  lw         $t2, 0x68($a3)
  .L8003C840:
    /* 3D440 8003C840 24060001 */  addiu      $a2, $zero, 0x1
    /* 3D444 8003C844 15400006 */  bnez       $t2, .L8003C860
    /* 3D448 8003C848 00000000 */   nop
    /* 3D44C 8003C84C 8CEB0054 */  lw         $t3, 0x54($a3)
    /* 3D450 8003C850 3C058009 */  lui        $a1, %hi(D_800918D0)
    /* 3D454 8003C854 24A518D0 */  addiu      $a1, $a1, %lo(D_800918D0)
    /* 3D458 8003C858 11600005 */  beqz       $t3, .L8003C870
    /* 3D45C 8003C85C 00000000 */   nop
  .L8003C860:
    /* 3D460 8003C860 0C01F46C */  jal        osSendMesg
    /* 3D464 8003C864 8CE50054 */   lw        $a1, 0x54($a3)
    /* 3D468 8003C868 10000004 */  b          .L8003C87C
    /* 3D46C 8003C86C 8FAC0018 */   lw        $t4, 0x18($sp)
  .L8003C870:
    /* 3D470 8003C870 0C01F46C */  jal        osSendMesg
    /* 3D474 8003C874 24060001 */   addiu     $a2, $zero, 0x1
    /* 3D478 8003C878 8FAC0018 */  lw         $t4, 0x18($sp)
  .L8003C87C:
    /* 3D47C 8003C87C 24020001 */  addiu      $v0, $zero, 0x1
    /* 3D480 8003C880 10000012 */  b          .L8003C8CC
    /* 3D484 8003C884 AD800300 */   sw        $zero, 0x300($t4)
    /* 3D488 8003C888 8CED0068 */  lw         $t5, 0x68($a3)
  .L8003C88C:
    /* 3D48C 8003C88C 24060001 */  addiu      $a2, $zero, 0x1
    /* 3D490 8003C890 15A00006 */  bnez       $t5, .L8003C8AC
    /* 3D494 8003C894 00000000 */   nop
    /* 3D498 8003C898 8CEE0054 */  lw         $t6, 0x54($a3)
    /* 3D49C 8003C89C 3C058009 */  lui        $a1, %hi(D_800918D0)
    /* 3D4A0 8003C8A0 24A518D0 */  addiu      $a1, $a1, %lo(D_800918D0)
    /* 3D4A4 8003C8A4 11C00005 */  beqz       $t6, .L8003C8BC
    /* 3D4A8 8003C8A8 00000000 */   nop
  .L8003C8AC:
    /* 3D4AC 8003C8AC 0C01F46C */  jal        osSendMesg
    /* 3D4B0 8003C8B0 8CE50054 */   lw        $a1, 0x54($a3)
    /* 3D4B4 8003C8B4 10000005 */  b          .L8003C8CC
    /* 3D4B8 8003C8B8 24020001 */   addiu     $v0, $zero, 0x1
  .L8003C8BC:
    /* 3D4BC 8003C8BC 0C01F46C */  jal        osSendMesg
    /* 3D4C0 8003C8C0 24060001 */   addiu     $a2, $zero, 0x1
  .L8003C8C4:
    /* 3D4C4 8003C8C4 10000001 */  b          .L8003C8CC
    /* 3D4C8 8003C8C8 24020001 */   addiu     $v0, $zero, 0x1
  .L8003C8CC:
    /* 3D4CC 8003C8CC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3D4D0 8003C8D0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 3D4D4 8003C8D4 03E00008 */  jr         $ra
    /* 3D4D8 8003C8D8 00000000 */   nop
endlabel __scTaskComplete

/* DKR 64%. */
glabel __scAppendList
    /* 3D4DC 8003C8DC 8CA20010 */  lw         $v0, 0x10($a1)
    /* 3D4E0 8003C8E0 24010002 */  addiu      $at, $zero, 0x2
    /* 3D4E4 8003C8E4 5441000A */  bnel       $v0, $at, .L8003C910
    /* 3D4E8 8003C8E8 8C8202F0 */   lw        $v0, 0x2F0($a0)
    /* 3D4EC 8003C8EC 8C8202EC */  lw         $v0, 0x2EC($a0)
    /* 3D4F0 8003C8F0 50400004 */  beql       $v0, $zero, .L8003C904
    /* 3D4F4 8003C8F4 AC8502E4 */   sw        $a1, 0x2E4($a0)
    /* 3D4F8 8003C8F8 10000002 */  b          .L8003C904
    /* 3D4FC 8003C8FC AC450000 */   sw        $a1, 0x0($v0)
    /* 3D500 8003C900 AC8502E4 */  sw         $a1, 0x2E4($a0)
  .L8003C904:
    /* 3D504 8003C904 10000008 */  b          .L8003C928
    /* 3D508 8003C908 AC8502EC */   sw        $a1, 0x2EC($a0)
    /* 3D50C 8003C90C 8C8202F0 */  lw         $v0, 0x2F0($a0)
  .L8003C910:
    /* 3D510 8003C910 50400004 */  beql       $v0, $zero, .L8003C924
    /* 3D514 8003C914 AC8502E8 */   sw        $a1, 0x2E8($a0)
    /* 3D518 8003C918 10000002 */  b          .L8003C924
    /* 3D51C 8003C91C AC450000 */   sw        $a1, 0x0($v0)
    /* 3D520 8003C920 AC8502E8 */  sw         $a1, 0x2E8($a0)
  .L8003C924:
    /* 3D524 8003C924 AC8502F0 */  sw         $a1, 0x2F0($a0)
  .L8003C928:
    /* 3D528 8003C928 8CAE0008 */  lw         $t6, 0x8($a1)
    /* 3D52C 8003C92C ACA00000 */  sw         $zero, 0x0($a1)
    /* 3D530 8003C930 31CF0003 */  andi       $t7, $t6, 0x3
    /* 3D534 8003C934 ACAF0004 */  sw         $t7, 0x4($a1)
    /* 3D538 8003C938 03E00008 */  jr         $ra
    /* 3D53C 8003C93C 00000000 */   nop
endlabel __scAppendList

/* DKR 79%. */
glabel __scExec
    /* 3D540 8003C940 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 3D544 8003C944 AFB10018 */  sw         $s1, 0x18($sp)
    /* 3D548 8003C948 AFB00014 */  sw         $s0, 0x14($sp)
    /* 3D54C 8003C94C 00A08025 */  or         $s0, $a1, $zero
    /* 3D550 8003C950 00C08825 */  or         $s1, $a2, $zero
    /* 3D554 8003C954 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3D558 8003C958 AFA40028 */  sw         $a0, 0x28($sp)
    /* 3D55C 8003C95C 1200001C */  beqz       $s0, .L8003C9D0
    /* 3D560 8003C960 00000000 */   nop
    /* 3D564 8003C964 8E0E0010 */  lw         $t6, 0x10($s0)
    /* 3D568 8003C968 24010002 */  addiu      $at, $zero, 0x2
    /* 3D56C 8003C96C 55C10008 */  bnel       $t6, $at, .L8003C990
    /* 3D570 8003C970 8E0F0004 */   lw        $t7, 0x4($s0)
    /* 3D574 8003C974 0C01F7EC */  jal        osWritebackDCacheAll
    /* 3D578 8003C978 00000000 */   nop
    /* 3D57C 8003C97C 0C01FBEC */  jal        osGetCount
    /* 3D580 8003C980 00000000 */   nop
    /* 3D584 8003C984 3C01800B */  lui        $at, %hi(D_800B4990)
    /* 3D588 8003C988 AC224990 */  sw         $v0, %lo(D_800B4990)($at)
    /* 3D58C 8003C98C 8E0F0004 */  lw         $t7, 0x4($s0)
  .L8003C990:
    /* 3D590 8003C990 2401FFCF */  addiu      $at, $zero, -0x31
    /* 3D594 8003C994 26040010 */  addiu      $a0, $s0, 0x10
    /* 3D598 8003C998 01E1C024 */  and        $t8, $t7, $at
    /* 3D59C 8003C99C AE180004 */  sw         $t8, 0x4($s0)
    /* 3D5A0 8003C9A0 0C01FAC7 */  jal        osSpTaskLoad
    /* 3D5A4 8003C9A4 AFA40024 */   sw        $a0, 0x24($sp)
    /* 3D5A8 8003C9A8 0C01FB2B */  jal        osSpTaskStartGo
    /* 3D5AC 8003C9AC 8FA40024 */   lw        $a0, 0x24($sp)
    /* 3D5B0 8003C9B0 3C018009 */  lui        $at, %hi(D_800918F4)
    /* 3D5B4 8003C9B4 AC2018F4 */  sw         $zero, %lo(D_800918F4)($at)
    /* 3D5B8 8003C9B8 8FB90028 */  lw         $t9, 0x28($sp)
    /* 3D5BC 8003C9BC 3C018009 */  lui        $at, %hi(D_800918F8)
    /* 3D5C0 8003C9C0 AC2018F8 */  sw         $zero, %lo(D_800918F8)($at)
    /* 3D5C4 8003C9C4 16110002 */  bne        $s0, $s1, .L8003C9D0
    /* 3D5C8 8003C9C8 AF3002F4 */   sw        $s0, 0x2F4($t9)
    /* 3D5CC 8003C9CC AF3102F8 */  sw         $s1, 0x2F8($t9)
  .L8003C9D0:
    /* 3D5D0 8003C9D0 5220000B */  beql       $s1, $zero, .L8003CA00
    /* 3D5D4 8003C9D4 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 3D5D8 8003C9D8 52300009 */  beql       $s1, $s0, .L8003CA00
    /* 3D5DC 8003C9DC 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 3D5E0 8003C9E0 8E28003C */  lw         $t0, 0x3C($s1)
    /* 3D5E4 8003C9E4 8E240038 */  lw         $a0, 0x38($s1)
    /* 3D5E8 8003C9E8 8D060000 */  lw         $a2, 0x0($t0)
    /* 3D5EC 8003C9EC 0C01FC30 */  jal        osDpSetNextBuffer
    /* 3D5F0 8003C9F0 8D070004 */   lw        $a3, 0x4($t0)
    /* 3D5F4 8003C9F4 8FA90028 */  lw         $t1, 0x28($sp)
    /* 3D5F8 8003C9F8 AD3102F8 */  sw         $s1, 0x2F8($t1)
    /* 3D5FC 8003C9FC 8FBF001C */  lw         $ra, 0x1C($sp)
  .L8003CA00:
    /* 3D600 8003CA00 8FB00014 */  lw         $s0, 0x14($sp)
    /* 3D604 8003CA04 8FB10018 */  lw         $s1, 0x18($sp)
    /* 3D608 8003CA08 03E00008 */  jr         $ra
    /* 3D60C 8003CA0C 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel __scExec

/* DKR 89%. */
glabel __scYield
    /* 3D610 8003CA10 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3D614 8003CA14 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3D618 8003CA18 8C8202F4 */  lw         $v0, 0x2F4($a0)
    /* 3D61C 8003CA1C 24010001 */  addiu      $at, $zero, 0x1
    /* 3D620 8003CA20 8C4E0010 */  lw         $t6, 0x10($v0)
    /* 3D624 8003CA24 55C1000A */  bnel       $t6, $at, .L8003CA50
    /* 3D628 8003CA28 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 3D62C 8003CA2C 8C4F0004 */  lw         $t7, 0x4($v0)
    /* 3D630 8003CA30 35F80010 */  ori        $t8, $t7, 0x10
    /* 3D634 8003CA34 0C01FC5C */  jal        osGetTime
    /* 3D638 8003CA38 AC580004 */   sw        $t8, 0x4($v0)
    /* 3D63C 8003CA3C 3C01800B */  lui        $at, %hi(D_800B4988)
    /* 3D640 8003CA40 AC224988 */  sw         $v0, %lo(D_800B4988)($at)
    /* 3D644 8003CA44 0C01FC80 */  jal        osSpTaskYield
    /* 3D648 8003CA48 AC23498C */   sw        $v1, %lo(D_800B498C)($at)
    /* 3D64C 8003CA4C 8FBF0014 */  lw         $ra, 0x14($sp)
  .L8003CA50:
    /* 3D650 8003CA50 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 3D654 8003CA54 03E00008 */  jr         $ra
    /* 3D658 8003CA58 00000000 */   nop
endlabel __scYield

/* DKR 70%. */
glabel __scChooseTasks
    /* 3D65C 8003CA5C 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 3D660 8003CA60 AFB10018 */  sw         $s1, 0x18($sp)
    /* 3D664 8003CA64 00808825 */  or         $s1, $a0, $zero
    /* 3D668 8003CA68 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3D66C 8003CA6C AFB00014 */  sw         $s0, 0x14($sp)
    /* 3D670 8003CA70 2408FFFD */  addiu      $t0, $zero, -0x3
  .L8003CA74:
    /* 3D674 8003CA74 8E2E0304 */  lw         $t6, 0x304($s1)
    /* 3D678 8003CA78 00E01825 */  or         $v1, $a3, $zero
    /* 3D67C 8003CA7C 8E3002E8 */  lw         $s0, 0x2E8($s1)
    /* 3D680 8003CA80 11C00016 */  beqz       $t6, .L8003CADC
    /* 3D684 8003CA84 8E2202E4 */   lw        $v0, 0x2E4($s1)
    /* 3D688 8003CA88 30EF0002 */  andi       $t7, $a3, 0x2
    /* 3D68C 8003CA8C 51E00014 */  beql       $t7, $zero, .L8003CAE0
    /* 3D690 8003CA90 02002025 */   or        $a0, $s0, $zero
    /* 3D694 8003CA94 52000009 */  beql       $s0, $zero, .L8003CABC
    /* 3D698 8003CA98 ACA20000 */   sw        $v0, 0x0($a1)
    /* 3D69C 8003CA9C 8E180008 */  lw         $t8, 0x8($s0)
    /* 3D6A0 8003CAA0 00E81824 */  and        $v1, $a3, $t0
    /* 3D6A4 8003CAA4 33190010 */  andi       $t9, $t8, 0x10
    /* 3D6A8 8003CAA8 53200004 */  beql       $t9, $zero, .L8003CABC
    /* 3D6AC 8003CAAC ACA20000 */   sw        $v0, 0x0($a1)
    /* 3D6B0 8003CAB0 1000005A */  b          .L8003CC1C
    /* 3D6B4 8003CAB4 ACB00000 */   sw        $s0, 0x0($a1)
    /* 3D6B8 8003CAB8 ACA20000 */  sw         $v0, 0x0($a1)
  .L8003CABC:
    /* 3D6BC 8003CABC 8E2A02E4 */  lw         $t2, 0x2E4($s1)
    /* 3D6C0 8003CAC0 AE200304 */  sw         $zero, 0x304($s1)
    /* 3D6C4 8003CAC4 00E81824 */  and        $v1, $a3, $t0
    /* 3D6C8 8003CAC8 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 3D6CC 8003CACC 15600053 */  bnez       $t3, .L8003CC1C
    /* 3D6D0 8003CAD0 AE2B02E4 */   sw        $t3, 0x2E4($s1)
    /* 3D6D4 8003CAD4 10000051 */  b          .L8003CC1C
    /* 3D6D8 8003CAD8 AE2002EC */   sw        $zero, 0x2EC($s1)
  .L8003CADC:
    /* 3D6DC 8003CADC 02002025 */  or         $a0, $s0, $zero
  .L8003CAE0:
    /* 3D6E0 8003CAE0 AFA30024 */  sw         $v1, 0x24($sp)
    /* 3D6E4 8003CAE4 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 3D6E8 8003CAE8 AFA60030 */  sw         $a2, 0x30($sp)
    /* 3D6EC 8003CAEC 0C00F1E1 */  jal        __scTaskReady
    /* 3D6F0 8003CAF0 AFA70034 */   sw        $a3, 0x34($sp)
    /* 3D6F4 8003CAF4 8FA30024 */  lw         $v1, 0x24($sp)
    /* 3D6F8 8003CAF8 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 3D6FC 8003CAFC 8FA60030 */  lw         $a2, 0x30($sp)
    /* 3D700 8003CB00 8FA70034 */  lw         $a3, 0x34($sp)
    /* 3D704 8003CB04 2408FFFD */  addiu      $t0, $zero, -0x3
    /* 3D708 8003CB08 10400044 */  beqz       $v0, .L8003CC1C
    /* 3D70C 8003CB0C 2409FFFE */   addiu     $t1, $zero, -0x2
    /* 3D710 8003CB10 8E0D0008 */  lw         $t5, 0x8($s0)
    /* 3D714 8003CB14 31AE0007 */  andi       $t6, $t5, 0x7
    /* 3D718 8003CB18 25CFFFFF */  addiu      $t7, $t6, -0x1
    /* 3D71C 8003CB1C 2DE10007 */  sltiu      $at, $t7, 0x7
    /* 3D720 8003CB20 1020003E */  beqz       $at, .L8003CC1C
    /* 3D724 8003CB24 000F7880 */   sll       $t7, $t7, 2
    /* 3D728 8003CB28 3C01800A */  lui        $at, %hi(jtbl_8009A348)
    /* 3D72C 8003CB2C 002F0821 */  addu       $at, $at, $t7
    /* 3D730 8003CB30 8C2FA348 */  lw         $t7, %lo(jtbl_8009A348)($at)
    /* 3D734 8003CB34 01E00008 */  jr         $t7
    /* 3D738 8003CB38 00000000 */   nop
  jlabel .L8003CB3C
    /* 3D73C 8003CB3C 8E180004 */  lw         $t8, 0x4($s0)
    /* 3D740 8003CB40 30EA0002 */  andi       $t2, $a3, 0x2
    /* 3D744 8003CB44 24010003 */  addiu      $at, $zero, 0x3
    /* 3D748 8003CB48 33190020 */  andi       $t9, $t8, 0x20
    /* 3D74C 8003CB4C 13200011 */  beqz       $t9, .L8003CB94
    /* 3D750 8003CB50 00000000 */   nop
    /* 3D754 8003CB54 11400031 */  beqz       $t2, .L8003CC1C
    /* 3D758 8003CB58 00000000 */   nop
    /* 3D75C 8003CB5C ACB00000 */  sw         $s0, 0x0($a1)
    /* 3D760 8003CB60 8E0B0004 */  lw         $t3, 0x4($s0)
    /* 3D764 8003CB64 00E81824 */  and        $v1, $a3, $t0
    /* 3D768 8003CB68 316C0001 */  andi       $t4, $t3, 0x1
    /* 3D76C 8003CB6C 51800004 */  beql       $t4, $zero, .L8003CB80
    /* 3D770 8003CB70 8E2D02E8 */   lw        $t5, 0x2E8($s1)
    /* 3D774 8003CB74 ACD00000 */  sw         $s0, 0x0($a2)
    /* 3D778 8003CB78 00691824 */  and        $v1, $v1, $t1
    /* 3D77C 8003CB7C 8E2D02E8 */  lw         $t5, 0x2E8($s1)
  .L8003CB80:
    /* 3D780 8003CB80 8DAE0000 */  lw         $t6, 0x0($t5)
    /* 3D784 8003CB84 15C00025 */  bnez       $t6, .L8003CC1C
    /* 3D788 8003CB88 AE2E02E8 */   sw        $t6, 0x2E8($s1)
    /* 3D78C 8003CB8C 10000023 */  b          .L8003CC1C
    /* 3D790 8003CB90 AE2002F0 */   sw        $zero, 0x2F0($s1)
  .L8003CB94:
    /* 3D794 8003CB94 14E10021 */  bne        $a3, $at, .L8003CC1C
    /* 3D798 8003CB98 00000000 */   nop
    /* 3D79C 8003CB9C ACD00000 */  sw         $s0, 0x0($a2)
    /* 3D7A0 8003CBA0 ACB00000 */  sw         $s0, 0x0($a1)
    /* 3D7A4 8003CBA4 8E3802E8 */  lw         $t8, 0x2E8($s1)
    /* 3D7A8 8003CBA8 2401FFFC */  addiu      $at, $zero, -0x4
    /* 3D7AC 8003CBAC 00E11824 */  and        $v1, $a3, $at
    /* 3D7B0 8003CBB0 8F190000 */  lw         $t9, 0x0($t8)
    /* 3D7B4 8003CBB4 17200019 */  bnez       $t9, .L8003CC1C
    /* 3D7B8 8003CBB8 AE3902E8 */   sw        $t9, 0x2E8($s1)
    /* 3D7BC 8003CBBC 10000017 */  b          .L8003CC1C
    /* 3D7C0 8003CBC0 AE2002F0 */   sw        $zero, 0x2F0($s1)
  jlabel .L8003CBC4
    /* 3D7C4 8003CBC4 8E020004 */  lw         $v0, 0x4($s0)
    /* 3D7C8 8003CBC8 30EC0002 */  andi       $t4, $a3, 0x2
    /* 3D7CC 8003CBCC 304B0002 */  andi       $t3, $v0, 0x2
    /* 3D7D0 8003CBD0 51600007 */  beql       $t3, $zero, .L8003CBF0
    /* 3D7D4 8003CBD4 304D0001 */   andi      $t5, $v0, 0x1
    /* 3D7D8 8003CBD8 51800005 */  beql       $t4, $zero, .L8003CBF0
    /* 3D7DC 8003CBDC 304D0001 */   andi      $t5, $v0, 0x1
    /* 3D7E0 8003CBE0 ACB00000 */  sw         $s0, 0x0($a1)
    /* 3D7E4 8003CBE4 8E020004 */  lw         $v0, 0x4($s0)
    /* 3D7E8 8003CBE8 00E81824 */  and        $v1, $a3, $t0
    /* 3D7EC 8003CBEC 304D0001 */  andi       $t5, $v0, 0x1
  .L8003CBF0:
    /* 3D7F0 8003CBF0 11A0000A */  beqz       $t5, .L8003CC1C
    /* 3D7F4 8003CBF4 306E0001 */   andi      $t6, $v1, 0x1
    /* 3D7F8 8003CBF8 11C00008 */  beqz       $t6, .L8003CC1C
    /* 3D7FC 8003CBFC 00000000 */   nop
    /* 3D800 8003CC00 ACD00000 */  sw         $s0, 0x0($a2)
    /* 3D804 8003CC04 8E2F02E8 */  lw         $t7, 0x2E8($s1)
    /* 3D808 8003CC08 00691824 */  and        $v1, $v1, $t1
    /* 3D80C 8003CC0C 8DF80000 */  lw         $t8, 0x0($t7)
    /* 3D810 8003CC10 17000002 */  bnez       $t8, .L8003CC1C
    /* 3D814 8003CC14 AE3802E8 */   sw        $t8, 0x2E8($s1)
    /* 3D818 8003CC18 AE2002F0 */  sw         $zero, 0x2F0($s1)
  jlabel .L8003CC1C
    /* 3D81C 8003CC1C 50670004 */  beql       $v1, $a3, .L8003CC30
    /* 3D820 8003CC20 00601025 */   or        $v0, $v1, $zero
    /* 3D824 8003CC24 1000FF93 */  b          .L8003CA74
    /* 3D828 8003CC28 00603825 */   or        $a3, $v1, $zero
    /* 3D82C 8003CC2C 00601025 */  or         $v0, $v1, $zero
  .L8003CC30:
    /* 3D830 8003CC30 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 3D834 8003CC34 8FB00014 */  lw         $s0, 0x14($sp)
    /* 3D838 8003CC38 8FB10018 */  lw         $s1, 0x18($sp)
    /* 3D83C 8003CC3C 03E00008 */  jr         $ra
    /* 3D840 8003CC40 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel __scChooseTasks
    /* 3D844 8003CC44 00000000 */  nop
    /* 3D848 8003CC48 00000000 */  nop
    /* 3D84C 8003CC4C 00000000 */  nop
