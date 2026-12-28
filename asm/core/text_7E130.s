.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osContInit
    /* 7E130 8007D530 27BDFF90 */  addiu      $sp, $sp, -0x70
    /* 7E134 8007D534 3C0E8009 */  lui        $t6, %hi(D_80096C70)
    /* 7E138 8007D538 8DCE6C70 */  lw         $t6, %lo(D_80096C70)($t6)
    /* 7E13C 8007D53C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 7E140 8007D540 AFA40070 */  sw         $a0, 0x70($sp)
    /* 7E144 8007D544 AFA50074 */  sw         $a1, 0x74($sp)
    /* 7E148 8007D548 AFA60078 */  sw         $a2, 0x78($sp)
    /* 7E14C 8007D54C 11C00003 */  beqz       $t6, .L8007D55C
    /* 7E150 8007D550 AFA00068 */   sw        $zero, 0x68($sp)
    /* 7E154 8007D554 1000004E */  b          .L8007D690
    /* 7E158 8007D558 00001025 */   or        $v0, $zero, $zero
  .L8007D55C:
    /* 7E15C 8007D55C 240F0001 */  addiu      $t7, $zero, 0x1
    /* 7E160 8007D560 3C018009 */  lui        $at, %hi(D_80096C70)
    /* 7E164 8007D564 0C01FC5C */  jal        osGetTime
    /* 7E168 8007D568 AC2F6C70 */   sw        $t7, %lo(D_80096C70)($at)
    /* 7E16C 8007D56C AFA20060 */  sw         $v0, 0x60($sp)
    /* 7E170 8007D570 8FB80060 */  lw         $t8, 0x60($sp)
    /* 7E174 8007D574 AFA30064 */  sw         $v1, 0x64($sp)
    /* 7E178 8007D578 8FB90064 */  lw         $t9, 0x64($sp)
    /* 7E17C 8007D57C 17000020 */  bnez       $t8, .L8007D600
    /* 7E180 8007D580 3C010165 */   lui       $at, (0x165A0BC >> 16)
    /* 7E184 8007D584 3421A0BC */  ori        $at, $at, (0x165A0BC & 0xFFFF)
    /* 7E188 8007D588 0321082B */  sltu       $at, $t9, $at
    /* 7E18C 8007D58C 1020001C */  beqz       $at, .L8007D600
    /* 7E190 8007D590 00000000 */   nop
    /* 7E194 8007D594 27A40028 */  addiu      $a0, $sp, 0x28
    /* 7E198 8007D598 27A5006C */  addiu      $a1, $sp, 0x6C
    /* 7E19C 8007D59C 0C01F510 */  jal        osCreateMesgQueue
    /* 7E1A0 8007D5A0 24060001 */   addiu     $a2, $zero, 0x1
    /* 7E1A4 8007D5A4 8FA80060 */  lw         $t0, 0x60($sp)
    /* 7E1A8 8007D5A8 8FA90064 */  lw         $t1, 0x64($sp)
    /* 7E1AC 8007D5AC 3C0B0165 */  lui        $t3, (0x165A0BC >> 16)
    /* 7E1B0 8007D5B0 356BA0BC */  ori        $t3, $t3, (0x165A0BC & 0xFFFF)
    /* 7E1B4 8007D5B4 240A0000 */  addiu      $t2, $zero, 0x0
    /* 7E1B8 8007D5B8 240C0000 */  addiu      $t4, $zero, 0x0
    /* 7E1BC 8007D5BC 240D0000 */  addiu      $t5, $zero, 0x0
    /* 7E1C0 8007D5C0 27AE0028 */  addiu      $t6, $sp, 0x28
    /* 7E1C4 8007D5C4 27AF006C */  addiu      $t7, $sp, 0x6C
    /* 7E1C8 8007D5C8 01483023 */  subu       $a2, $t2, $t0
    /* 7E1CC 8007D5CC 0169082B */  sltu       $at, $t3, $t1
    /* 7E1D0 8007D5D0 00C13023 */  subu       $a2, $a2, $at
    /* 7E1D4 8007D5D4 AFAF001C */  sw         $t7, 0x1C($sp)
    /* 7E1D8 8007D5D8 AFAE0018 */  sw         $t6, 0x18($sp)
    /* 7E1DC 8007D5DC AFAD0014 */  sw         $t5, 0x14($sp)
    /* 7E1E0 8007D5E0 AFAC0010 */  sw         $t4, 0x10($sp)
    /* 7E1E4 8007D5E4 27A40040 */  addiu      $a0, $sp, 0x40
    /* 7E1E8 8007D5E8 0C0205F4 */  jal        osSetTimer
    /* 7E1EC 8007D5EC 01693823 */   subu      $a3, $t3, $t1
    /* 7E1F0 8007D5F0 27A40028 */  addiu      $a0, $sp, 0x28
    /* 7E1F4 8007D5F4 27A5006C */  addiu      $a1, $sp, 0x6C
    /* 7E1F8 8007D5F8 0C01F4C0 */  jal        osRecvMesg
    /* 7E1FC 8007D5FC 24060001 */   addiu     $a2, $zero, 0x1
  .L8007D600:
    /* 7E200 8007D600 24180004 */  addiu      $t8, $zero, 0x4
    /* 7E204 8007D604 3C01800D */  lui        $at, %hi(D_800CD431)
    /* 7E208 8007D608 A038D431 */  sb         $t8, %lo(D_800CD431)($at)
    /* 7E20C 8007D60C 0C01F5DC */  jal        __osPackRequestData
    /* 7E210 8007D610 00002025 */   or        $a0, $zero, $zero
    /* 7E214 8007D614 3C05800D */  lui        $a1, %hi(D_800CD3F0)
    /* 7E218 8007D618 24A5D3F0 */  addiu      $a1, $a1, %lo(D_800CD3F0)
    /* 7E21C 8007D61C 0C01F6C4 */  jal        __osSiRawStartDma
    /* 7E220 8007D620 24040001 */   addiu     $a0, $zero, 0x1
    /* 7E224 8007D624 AFA20068 */  sw         $v0, 0x68($sp)
    /* 7E228 8007D628 8FA40070 */  lw         $a0, 0x70($sp)
    /* 7E22C 8007D62C 27A5006C */  addiu      $a1, $sp, 0x6C
    /* 7E230 8007D630 0C01F4C0 */  jal        osRecvMesg
    /* 7E234 8007D634 24060001 */   addiu     $a2, $zero, 0x1
    /* 7E238 8007D638 3C05800D */  lui        $a1, %hi(D_800CD3F0)
    /* 7E23C 8007D63C 24A5D3F0 */  addiu      $a1, $a1, %lo(D_800CD3F0)
    /* 7E240 8007D640 0C01F6C4 */  jal        __osSiRawStartDma
    /* 7E244 8007D644 00002025 */   or        $a0, $zero, $zero
    /* 7E248 8007D648 AFA20068 */  sw         $v0, 0x68($sp)
    /* 7E24C 8007D64C 8FA40070 */  lw         $a0, 0x70($sp)
    /* 7E250 8007D650 27A5006C */  addiu      $a1, $sp, 0x6C
    /* 7E254 8007D654 0C01F4C0 */  jal        osRecvMesg
    /* 7E258 8007D658 24060001 */   addiu     $a2, $zero, 0x1
    /* 7E25C 8007D65C 8FA40074 */  lw         $a0, 0x74($sp)
    /* 7E260 8007D660 0C01F5A8 */  jal        __osContGetInitData
    /* 7E264 8007D664 8FA50078 */   lw        $a1, 0x78($sp)
    /* 7E268 8007D668 3C01800D */  lui        $at, %hi(D_800CD430)
    /* 7E26C 8007D66C 0C01F694 */  jal        __osSiCreateAccessQueue
    /* 7E270 8007D670 A020D430 */   sb        $zero, %lo(D_800CD430)($at)
    /* 7E274 8007D674 3C04800D */  lui        $a0, %hi(D_800CD458)
    /* 7E278 8007D678 3C05800D */  lui        $a1, %hi(D_800CD470)
    /* 7E27C 8007D67C 24A5D470 */  addiu      $a1, $a1, %lo(D_800CD470)
    /* 7E280 8007D680 2484D458 */  addiu      $a0, $a0, %lo(D_800CD458)
    /* 7E284 8007D684 0C01F510 */  jal        osCreateMesgQueue
    /* 7E288 8007D688 24060001 */   addiu     $a2, $zero, 0x1
    /* 7E28C 8007D68C 8FA20068 */  lw         $v0, 0x68($sp)
  .L8007D690:
    /* 7E290 8007D690 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 7E294 8007D694 27BD0070 */  addiu      $sp, $sp, 0x70
    /* 7E298 8007D698 03E00008 */  jr         $ra
    /* 7E29C 8007D69C 00000000 */   nop
endlabel osContInit

glabel __osContGetInitData
    /* 7E2A0 8007D6A0 3C0F800D */  lui        $t7, %hi(D_800CD431)
    /* 7E2A4 8007D6A4 91EFD431 */  lbu        $t7, %lo(D_800CD431)($t7)
    /* 7E2A8 8007D6A8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7E2AC 8007D6AC 3C0E800D */  lui        $t6, %hi(D_800CD3F0)
    /* 7E2B0 8007D6B0 25CED3F0 */  addiu      $t6, $t6, %lo(D_800CD3F0)
    /* 7E2B4 8007D6B4 A3A00007 */  sb         $zero, 0x7($sp)
    /* 7E2B8 8007D6B8 AFAE0014 */  sw         $t6, 0x14($sp)
    /* 7E2BC 8007D6BC 19E00028 */  blez       $t7, .L8007D760
    /* 7E2C0 8007D6C0 AFA00008 */   sw        $zero, 0x8($sp)
  .L8007D6C4:
    /* 7E2C4 8007D6C4 8FB90014 */  lw         $t9, 0x14($sp)
    /* 7E2C8 8007D6C8 27B8000C */  addiu      $t8, $sp, 0xC
    /* 7E2CC 8007D6CC 8B210000 */  lwl        $at, 0x0($t9)
    /* 7E2D0 8007D6D0 9B210003 */  lwr        $at, 0x3($t9)
    /* 7E2D4 8007D6D4 AF010000 */  sw         $at, 0x0($t8)
    /* 7E2D8 8007D6D8 8B290004 */  lwl        $t1, 0x4($t9)
    /* 7E2DC 8007D6DC 9B290007 */  lwr        $t1, 0x7($t9)
    /* 7E2E0 8007D6E0 AF090004 */  sw         $t1, 0x4($t8)
    /* 7E2E4 8007D6E4 93AA000E */  lbu        $t2, 0xE($sp)
    /* 7E2E8 8007D6E8 314B00C0 */  andi       $t3, $t2, 0xC0
    /* 7E2EC 8007D6EC 000B6103 */  sra        $t4, $t3, 4
    /* 7E2F0 8007D6F0 A0AC0003 */  sb         $t4, 0x3($a1)
    /* 7E2F4 8007D6F4 90AD0003 */  lbu        $t5, 0x3($a1)
    /* 7E2F8 8007D6F8 15A0000E */  bnez       $t5, .L8007D734
    /* 7E2FC 8007D6FC 00000000 */   nop
    /* 7E300 8007D700 93AE0011 */  lbu        $t6, 0x11($sp)
    /* 7E304 8007D704 93A80010 */  lbu        $t0, 0x10($sp)
    /* 7E308 8007D708 240B0001 */  addiu      $t3, $zero, 0x1
    /* 7E30C 8007D70C 000E7A00 */  sll        $t7, $t6, 8
    /* 7E310 8007D710 01E8C025 */  or         $t8, $t7, $t0
    /* 7E314 8007D714 A4B80000 */  sh         $t8, 0x0($a1)
    /* 7E318 8007D718 93B90012 */  lbu        $t9, 0x12($sp)
    /* 7E31C 8007D71C A0B90002 */  sb         $t9, 0x2($a1)
    /* 7E320 8007D720 8FAA0008 */  lw         $t2, 0x8($sp)
    /* 7E324 8007D724 93A90007 */  lbu        $t1, 0x7($sp)
    /* 7E328 8007D728 014B6004 */  sllv       $t4, $t3, $t2
    /* 7E32C 8007D72C 012C6825 */  or         $t5, $t1, $t4
    /* 7E330 8007D730 A3AD0007 */  sb         $t5, 0x7($sp)
  .L8007D734:
    /* 7E334 8007D734 8FAE0008 */  lw         $t6, 0x8($sp)
    /* 7E338 8007D738 3C19800D */  lui        $t9, %hi(D_800CD431)
    /* 7E33C 8007D73C 9339D431 */  lbu        $t9, %lo(D_800CD431)($t9)
    /* 7E340 8007D740 8FA80014 */  lw         $t0, 0x14($sp)
    /* 7E344 8007D744 25CF0001 */  addiu      $t7, $t6, 0x1
    /* 7E348 8007D748 01F9082A */  slt        $at, $t7, $t9
    /* 7E34C 8007D74C 25180008 */  addiu      $t8, $t0, 0x8
    /* 7E350 8007D750 AFB80014 */  sw         $t8, 0x14($sp)
    /* 7E354 8007D754 AFAF0008 */  sw         $t7, 0x8($sp)
    /* 7E358 8007D758 1420FFDA */  bnez       $at, .L8007D6C4
    /* 7E35C 8007D75C 24A50004 */   addiu     $a1, $a1, 0x4
  .L8007D760:
    /* 7E360 8007D760 93AB0007 */  lbu        $t3, 0x7($sp)
    /* 7E364 8007D764 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 7E368 8007D768 03E00008 */  jr         $ra
    /* 7E36C 8007D76C A08B0000 */   sb        $t3, 0x0($a0)
endlabel __osContGetInitData

glabel __osPackRequestData
    /* 7E370 8007D770 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 7E374 8007D774 308400FF */  andi       $a0, $a0, 0xFF
    /* 7E378 8007D778 AFA00000 */  sw         $zero, 0x0($sp)
  .L8007D77C:
    /* 7E37C 8007D77C 8FAE0000 */  lw         $t6, 0x0($sp)
    /* 7E380 8007D780 8FB80000 */  lw         $t8, 0x0($sp)
    /* 7E384 8007D784 3C01800D */  lui        $at, %hi(D_800CD3F0)
    /* 7E388 8007D788 000E7880 */  sll        $t7, $t6, 2
    /* 7E38C 8007D78C 002F0821 */  addu       $at, $at, $t7
    /* 7E390 8007D790 AC20D3F0 */  sw         $zero, %lo(D_800CD3F0)($at)
    /* 7E394 8007D794 27190001 */  addiu      $t9, $t8, 0x1
    /* 7E398 8007D798 2B21000F */  slti       $at, $t9, 0xF
    /* 7E39C 8007D79C 1420FFF7 */  bnez       $at, .L8007D77C
    /* 7E3A0 8007D7A0 AFB90000 */   sw        $t9, 0x0($sp)
    /* 7E3A4 8007D7A4 3C19800D */  lui        $t9, %hi(D_800CD431)
    /* 7E3A8 8007D7A8 9339D431 */  lbu        $t9, %lo(D_800CD431)($t9)
    /* 7E3AC 8007D7AC 3C09800D */  lui        $t1, %hi(D_800CD3F0)
    /* 7E3B0 8007D7B0 24080001 */  addiu      $t0, $zero, 0x1
    /* 7E3B4 8007D7B4 3C01800D */  lui        $at, %hi(D_800CD42C)
    /* 7E3B8 8007D7B8 2529D3F0 */  addiu      $t1, $t1, %lo(D_800CD3F0)
    /* 7E3BC 8007D7BC 240A00FF */  addiu      $t2, $zero, 0xFF
    /* 7E3C0 8007D7C0 240B0001 */  addiu      $t3, $zero, 0x1
    /* 7E3C4 8007D7C4 240C0003 */  addiu      $t4, $zero, 0x3
    /* 7E3C8 8007D7C8 240D00FF */  addiu      $t5, $zero, 0xFF
    /* 7E3CC 8007D7CC 240E00FF */  addiu      $t6, $zero, 0xFF
    /* 7E3D0 8007D7D0 240F00FF */  addiu      $t7, $zero, 0xFF
    /* 7E3D4 8007D7D4 241800FF */  addiu      $t8, $zero, 0xFF
    /* 7E3D8 8007D7D8 AC28D42C */  sw         $t0, %lo(D_800CD42C)($at)
    /* 7E3DC 8007D7DC AFA9000C */  sw         $t1, 0xC($sp)
    /* 7E3E0 8007D7E0 A3AA0004 */  sb         $t2, 0x4($sp)
    /* 7E3E4 8007D7E4 A3AB0005 */  sb         $t3, 0x5($sp)
    /* 7E3E8 8007D7E8 A3AC0006 */  sb         $t4, 0x6($sp)
    /* 7E3EC 8007D7EC A3A40007 */  sb         $a0, 0x7($sp)
    /* 7E3F0 8007D7F0 A3AD0008 */  sb         $t5, 0x8($sp)
    /* 7E3F4 8007D7F4 A3AE0009 */  sb         $t6, 0x9($sp)
    /* 7E3F8 8007D7F8 A3AF000A */  sb         $t7, 0xA($sp)
    /* 7E3FC 8007D7FC A3B8000B */  sb         $t8, 0xB($sp)
    /* 7E400 8007D800 1B200013 */  blez       $t9, .L8007D850
    /* 7E404 8007D804 AFA00000 */   sw        $zero, 0x0($sp)
  .L8007D808:
    /* 7E408 8007D808 27A90004 */  addiu      $t1, $sp, 0x4
    /* 7E40C 8007D80C 8D210000 */  lw         $at, 0x0($t1)
    /* 7E410 8007D810 8FA8000C */  lw         $t0, 0xC($sp)
    /* 7E414 8007D814 3C18800D */  lui        $t8, %hi(D_800CD431)
    /* 7E418 8007D818 A9010000 */  swl        $at, 0x0($t0)
    /* 7E41C 8007D81C B9010003 */  swr        $at, 0x3($t0)
    /* 7E420 8007D820 8D2B0004 */  lw         $t3, 0x4($t1)
    /* 7E424 8007D824 A90B0004 */  swl        $t3, 0x4($t0)
    /* 7E428 8007D828 B90B0007 */  swr        $t3, 0x7($t0)
    /* 7E42C 8007D82C 8FAE0000 */  lw         $t6, 0x0($sp)
    /* 7E430 8007D830 9318D431 */  lbu        $t8, %lo(D_800CD431)($t8)
    /* 7E434 8007D834 8FAC000C */  lw         $t4, 0xC($sp)
    /* 7E438 8007D838 25CF0001 */  addiu      $t7, $t6, 0x1
    /* 7E43C 8007D83C 01F8082A */  slt        $at, $t7, $t8
    /* 7E440 8007D840 258D0008 */  addiu      $t5, $t4, 0x8
    /* 7E444 8007D844 AFAF0000 */  sw         $t7, 0x0($sp)
    /* 7E448 8007D848 1420FFEF */  bnez       $at, .L8007D808
    /* 7E44C 8007D84C AFAD000C */   sw        $t5, 0xC($sp)
  .L8007D850:
    /* 7E450 8007D850 8FAA000C */  lw         $t2, 0xC($sp)
    /* 7E454 8007D854 241900FE */  addiu      $t9, $zero, 0xFE
    /* 7E458 8007D858 27BD0010 */  addiu      $sp, $sp, 0x10
    /* 7E45C 8007D85C 03E00008 */  jr         $ra
    /* 7E460 8007D860 A1590000 */   sb        $t9, 0x0($t2)
endlabel __osPackRequestData
    /* 7E464 8007D864 00000000 */  nop
    /* 7E468 8007D868 00000000 */  nop
    /* 7E46C 8007D86C 00000000 */  nop
