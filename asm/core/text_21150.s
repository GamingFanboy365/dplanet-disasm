.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Loads OBJINDEX.bin, OBJECTS.tab and the MAPSETUP files and allocates the object lists. */
glabel objInit
    /* 21150 80020550 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 21154 80020554 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 21158 80020558 240402D0 */  addiu      $a0, $zero, 0x2D0
    /* 2115C 8002055C 2405000E */  addiu      $a1, $zero, 0xE
    /* 21160 80020560 0C005AAA */  jal        mmAlloc
    /* 21164 80020564 00003025 */   or        $a2, $zero, $zero
    /* 21168 80020568 3C01800B */  lui        $at, %hi(D_800B1910)
    /* 2116C 8002056C AC221910 */  sw         $v0, %lo(D_800B1910)($at)
    /* 21170 80020570 24040060 */  addiu      $a0, $zero, 0x60
    /* 21174 80020574 2405000E */  addiu      $a1, $zero, 0xE
    /* 21178 80020578 0C005AAA */  jal        mmAlloc
    /* 2117C 8002057C 00003025 */   or        $a2, $zero, $zero
    /* 21180 80020580 3C01800B */  lui        $at, %hi(D_800B1918)
    /* 21184 80020584 AC221918 */  sw         $v0, %lo(D_800B1918)($at)
    /* 21188 80020588 24040010 */  addiu      $a0, $zero, 0x10
    /* 2118C 8002058C 2405000E */  addiu      $a1, $zero, 0xE
    /* 21190 80020590 0C005AAA */  jal        mmAlloc
    /* 21194 80020594 00003025 */   or        $a2, $zero, $zero
    /* 21198 80020598 3C01800B */  lui        $at, %hi(D_800B18E4)
    /* 2119C 8002059C 3C04800B */  lui        $a0, %hi(D_800B1908)
    /* 211A0 800205A0 AC2218E4 */  sw         $v0, %lo(D_800B18E4)($at)
    /* 211A4 800205A4 24841908 */  addiu      $a0, $a0, %lo(D_800B1908)
    /* 211A8 800205A8 0C004986 */  jal        queueLoadFile
    /* 211AC 800205AC 24050043 */   addiu     $a1, $zero, 0x43
    /* 211B0 800205B0 0C00DCC4 */  jal        romFileSize
    /* 211B4 800205B4 24040043 */   addiu     $a0, $zero, 0x43
    /* 211B8 800205B8 3C04800B */  lui        $a0, %hi(D_800B190C)
    /* 211BC 800205BC 00027043 */  sra        $t6, $v0, 1
    /* 211C0 800205C0 25C3FFFF */  addiu      $v1, $t6, -0x1
    /* 211C4 800205C4 2484190C */  addiu      $a0, $a0, %lo(D_800B190C)
    /* 211C8 800205C8 AC830000 */  sw         $v1, 0x0($a0)
    /* 211CC 800205CC 3C05800B */  lui        $a1, %hi(D_800B1908)
    /* 211D0 800205D0 8CA51908 */  lw         $a1, %lo(D_800B1908)($a1)
    /* 211D4 800205D4 0003C040 */  sll        $t8, $v1, 1
    /* 211D8 800205D8 00B8C821 */  addu       $t9, $a1, $t8
    /* 211DC 800205DC 87290000 */  lh         $t1, 0x0($t9)
    /* 211E0 800205E0 15200008 */  bnez       $t1, .L80020604
    /* 211E4 800205E4 246AFFFF */   addiu     $t2, $v1, -0x1
  .L800205E8:
    /* 211E8 800205E8 000A5840 */  sll        $t3, $t2, 1
    /* 211EC 800205EC 00AB6021 */  addu       $t4, $a1, $t3
    /* 211F0 800205F0 AC8A0000 */  sw         $t2, 0x0($a0)
    /* 211F4 800205F4 858D0000 */  lh         $t5, 0x0($t4)
    /* 211F8 800205F8 01401825 */  or         $v1, $t2, $zero
    /* 211FC 800205FC 51A0FFFA */  beql       $t5, $zero, .L800205E8
    /* 21200 80020600 246AFFFF */   addiu     $t2, $v1, -0x1
  .L80020604:
    /* 21204 80020604 3C04800B */  lui        $a0, %hi(D_800B18EC)
    /* 21208 80020608 248418EC */  addiu      $a0, $a0, %lo(D_800B18EC)
    /* 2120C 8002060C 0C004986 */  jal        queueLoadFile
    /* 21210 80020610 24050041 */   addiu     $a1, $zero, 0x41
    /* 21214 80020614 3C07800B */  lui        $a3, %hi(D_800B18F0)
    /* 21218 80020618 24E718F0 */  addiu      $a3, $a3, %lo(D_800B18F0)
    /* 2121C 8002061C ACE00000 */  sw         $zero, 0x0($a3)
    /* 21220 80020620 3C03800B */  lui        $v1, %hi(D_800B18EC)
    /* 21224 80020624 8C6318EC */  lw         $v1, %lo(D_800B18EC)($v1)
    /* 21228 80020628 00007080 */  sll        $t6, $zero, 2
    /* 2122C 8002062C 2408FFFF */  addiu      $t0, $zero, -0x1
    /* 21230 80020630 006E7821 */  addu       $t7, $v1, $t6
    /* 21234 80020634 8DF80000 */  lw         $t8, 0x0($t7)
    /* 21238 80020638 00001025 */  or         $v0, $zero, $zero
    /* 2123C 8002063C 2405000E */  addiu      $a1, $zero, 0xE
    /* 21240 80020640 11180009 */  beq        $t0, $t8, .L80020668
    /* 21244 80020644 00003025 */   or        $a2, $zero, $zero
    /* 21248 80020648 24590001 */  addiu      $t9, $v0, 0x1
  .L8002064C:
    /* 2124C 8002064C 00194880 */  sll        $t1, $t9, 2
    /* 21250 80020650 00695021 */  addu       $t2, $v1, $t1
    /* 21254 80020654 ACF90000 */  sw         $t9, 0x0($a3)
    /* 21258 80020658 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 2125C 8002065C 03201025 */  or         $v0, $t9, $zero
    /* 21260 80020660 550BFFFA */  bnel       $t0, $t3, .L8002064C
    /* 21264 80020664 24590001 */   addiu     $t9, $v0, 0x1
  .L80020668:
    /* 21268 80020668 244CFFFF */  addiu      $t4, $v0, -0x1
    /* 2126C 8002066C ACEC0000 */  sw         $t4, 0x0($a3)
    /* 21270 80020670 0C005AAA */  jal        mmAlloc
    /* 21274 80020674 000C2080 */   sll       $a0, $t4, 2
    /* 21278 80020678 3C07800B */  lui        $a3, %hi(D_800B18F0)
    /* 2127C 8002067C 3C01800B */  lui        $at, %hi(D_800B1900)
    /* 21280 80020680 AC221900 */  sw         $v0, %lo(D_800B1900)($at)
    /* 21284 80020684 24E718F0 */  addiu      $a3, $a3, %lo(D_800B18F0)
    /* 21288 80020688 8CE40000 */  lw         $a0, 0x0($a3)
    /* 2128C 8002068C 2405000E */  addiu      $a1, $zero, 0xE
    /* 21290 80020690 0C005AAA */  jal        mmAlloc
    /* 21294 80020694 00003025 */   or        $a2, $zero, $zero
    /* 21298 80020698 3C07800B */  lui        $a3, %hi(D_800B18F0)
    /* 2129C 8002069C 24E718F0 */  addiu      $a3, $a3, %lo(D_800B18F0)
    /* 212A0 800206A0 8CEE0000 */  lw         $t6, 0x0($a3)
    /* 212A4 800206A4 3C04800B */  lui        $a0, %hi(D_800B1904)
    /* 212A8 800206A8 24841904 */  addiu      $a0, $a0, %lo(D_800B1904)
    /* 212AC 800206AC AC820000 */  sw         $v0, 0x0($a0)
    /* 212B0 800206B0 19C00009 */  blez       $t6, .L800206D8
    /* 212B4 800206B4 00001825 */   or        $v1, $zero, $zero
    /* 212B8 800206B8 8C8F0000 */  lw         $t7, 0x0($a0)
  .L800206BC:
    /* 212BC 800206BC 01E3C021 */  addu       $t8, $t7, $v1
    /* 212C0 800206C0 A3000000 */  sb         $zero, 0x0($t8)
    /* 212C4 800206C4 8CF90000 */  lw         $t9, 0x0($a3)
    /* 212C8 800206C8 24630001 */  addiu      $v1, $v1, 0x1
    /* 212CC 800206CC 0079082A */  slt        $at, $v1, $t9
    /* 212D0 800206D0 5420FFFA */  bnel       $at, $zero, .L800206BC
    /* 212D4 800206D4 8C8F0000 */   lw        $t7, 0x0($a0)
  .L800206D8:
    /* 212D8 800206D8 3C04800B */  lui        $a0, %hi(D_800B18F4)
    /* 212DC 800206DC 248418F4 */  addiu      $a0, $a0, %lo(D_800B18F4)
    /* 212E0 800206E0 0C004986 */  jal        queueLoadFile
    /* 212E4 800206E4 24050016 */   addiu     $a1, $zero, 0x16
    /* 212E8 800206E8 3C04800B */  lui        $a0, %hi(D_800B18F8)
    /* 212EC 800206EC 248418F8 */  addiu      $a0, $a0, %lo(D_800B18F8)
    /* 212F0 800206F0 0C004986 */  jal        queueLoadFile
    /* 212F4 800206F4 24050017 */   addiu     $a1, $zero, 0x17
    /* 212F8 800206F8 3C03800B */  lui        $v1, %hi(D_800B18FC)
    /* 212FC 800206FC 246318FC */  addiu      $v1, $v1, %lo(D_800B18FC)
    /* 21300 80020700 AC600000 */  sw         $zero, 0x0($v1)
    /* 21304 80020704 3C04800B */  lui        $a0, %hi(D_800B18F8)
    /* 21308 80020708 8C8418F8 */  lw         $a0, %lo(D_800B18F8)($a0)
    /* 2130C 8002070C 00004880 */  sll        $t1, $zero, 2
    /* 21310 80020710 2408FFFF */  addiu      $t0, $zero, -0x1
    /* 21314 80020714 00895021 */  addu       $t2, $a0, $t1
    /* 21318 80020718 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 2131C 8002071C 00001025 */  or         $v0, $zero, $zero
    /* 21320 80020720 2405000E */  addiu      $a1, $zero, 0xE
    /* 21324 80020724 110B0009 */  beq        $t0, $t3, .L8002074C
    /* 21328 80020728 00003025 */   or        $a2, $zero, $zero
    /* 2132C 8002072C 244C0001 */  addiu      $t4, $v0, 0x1
  .L80020730:
    /* 21330 80020730 000C6880 */  sll        $t5, $t4, 2
    /* 21334 80020734 008D7021 */  addu       $t6, $a0, $t5
    /* 21338 80020738 AC6C0000 */  sw         $t4, 0x0($v1)
    /* 2133C 8002073C 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 21340 80020740 01801025 */  or         $v0, $t4, $zero
    /* 21344 80020744 550FFFFA */  bnel       $t0, $t7, .L80020730
    /* 21348 80020748 244C0001 */   addiu     $t4, $v0, 0x1
  .L8002074C:
    /* 2134C 8002074C 0C005AAA */  jal        mmAlloc
    /* 21350 80020750 240402D0 */   addiu     $a0, $zero, 0x2D0
    /* 21354 80020754 3C01800B */  lui        $at, %hi(D_800B1920)
    /* 21358 80020758 0C009740 */  jal        hitInit
    /* 2135C 8002075C AC221920 */   sw        $v0, %lo(D_800B1920)($at)
    /* 21360 80020760 0C00834D */  jal        objClearLists
    /* 21364 80020764 00000000 */   nop
    /* 21368 80020768 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 2136C 8002076C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 21370 80020770 03E00008 */  jr         $ra
    /* 21374 80020774 00000000 */   nop
endlabel objInit

/* The per-frame object loop; source file objects/objects.c. */
glabel objUpdateAll
    /* 21378 80020778 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 2137C 8002077C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 21380 80020780 AFB20020 */  sw         $s2, 0x20($sp)
    /* 21384 80020784 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 21388 80020788 AFB00018 */  sw         $s0, 0x18($sp)
    /* 2138C 8002078C 3C12800B */  lui        $s2, %hi(D_800B192A)
    /* 21390 80020790 0C0163FA */  jal        hitLinesTickRecords
    /* 21394 80020794 8652192A */   lh        $s2, %lo(D_800B192A)($s2)
    /* 21398 80020798 0C008292 */  jal        objTickMorphs
    /* 2139C 8002079C 00000000 */   nop
    /* 213A0 800207A0 3C04800B */  lui        $a0, %hi(D_800B1924)
    /* 213A4 800207A4 0C009B05 */  jal        objListMovers
    /* 213A8 800207A8 8C841924 */   lw        $a0, %lo(D_800B1924)($a0)
    /* 213AC 800207AC 3C10800B */  lui        $s0, %hi(D_800B192C)
    /* 213B0 800207B0 8E10192C */  lw         $s0, %lo(D_800B192C)($s0)
    /* 213B4 800207B4 1200000F */  beqz       $s0, .L800207F4
    /* 213B8 800207B8 02008825 */   or        $s1, $s0, $zero
    /* 213BC 800207BC 820E00AE */  lb         $t6, 0xAE($s0)
    /* 213C0 800207C0 24010064 */  addiu      $at, $zero, 0x64
    /* 213C4 800207C4 15C1000B */  bne        $t6, $at, .L800207F4
    /* 213C8 800207C8 00000000 */   nop
  .L800207CC:
    /* 213CC 800207CC 0C00896D */  jal        objRunControl
    /* 213D0 800207D0 02002025 */   or        $a0, $s0, $zero
    /* 213D4 800207D4 02507821 */  addu       $t7, $s2, $s0
    /* 213D8 800207D8 8DF00000 */  lw         $s0, 0x0($t7)
    /* 213DC 800207DC 12000005 */  beqz       $s0, .L800207F4
    /* 213E0 800207E0 02008825 */   or        $s1, $s0, $zero
    /* 213E4 800207E4 823800AE */  lb         $t8, 0xAE($s1)
    /* 213E8 800207E8 24010064 */  addiu      $at, $zero, 0x64
    /* 213EC 800207EC 1301FFF7 */  beq        $t8, $at, .L800207CC
    /* 213F0 800207F0 00000000 */   nop
  .L800207F4:
    /* 213F4 800207F4 12000014 */  beqz       $s0, .L80020848
    /* 213F8 800207F8 00000000 */   nop
    /* 213FC 800207FC 8E190050 */  lw         $t9, 0x50($s0)
    /* 21400 80020800 8F280044 */  lw         $t0, 0x44($t9)
    /* 21404 80020804 31090040 */  andi       $t1, $t0, 0x40
    /* 21408 80020808 1120000F */  beqz       $t1, .L80020848
    /* 2140C 8002080C 00000000 */   nop
  .L80020810:
    /* 21410 80020810 0C00896D */  jal        objRunControl
    /* 21414 80020814 02002025 */   or        $a0, $s0, $zero
    /* 21418 80020818 0C001096 */  jal        objAddCarrierMatrix
    /* 2141C 8002081C 02002025 */   or        $a0, $s0, $zero
    /* 21420 80020820 A2220035 */  sb         $v0, 0x35($s1)
    /* 21424 80020824 02505021 */  addu       $t2, $s2, $s0
    /* 21428 80020828 8D500000 */  lw         $s0, 0x0($t2)
    /* 2142C 8002082C 12000006 */  beqz       $s0, .L80020848
    /* 21430 80020830 02008825 */   or        $s1, $s0, $zero
    /* 21434 80020834 8E2B0050 */  lw         $t3, 0x50($s1)
    /* 21438 80020838 8D6C0044 */  lw         $t4, 0x44($t3)
    /* 2143C 8002083C 318D0040 */  andi       $t5, $t4, 0x40
    /* 21440 80020840 15A0FFF3 */  bnez       $t5, .L80020810
    /* 21444 80020844 00000000 */   nop
  .L80020848:
    /* 21448 80020848 0C009796 */  jal        objControlMovers
    /* 2144C 8002084C 00000000 */   nop
    /* 21450 80020850 12000015 */  beqz       $s0, .L800208A8
    /* 21454 80020854 24110008 */   addiu     $s1, $zero, 0x8
    /* 21458 80020858 8E020054 */  lw         $v0, 0x54($s0)
  .L8002085C:
    /* 2145C 8002085C 1040000C */  beqz       $v0, .L80020890
    /* 21460 80020860 00000000 */   nop
    /* 21464 80020864 904E005A */  lbu        $t6, 0x5A($v0)
    /* 21468 80020868 162E0005 */  bne        $s1, $t6, .L80020880
    /* 2146C 8002086C 00000000 */   nop
    /* 21470 80020870 844F0058 */  lh         $t7, 0x58($v0)
    /* 21474 80020874 31F80001 */  andi       $t8, $t7, 0x1
    /* 21478 80020878 57000008 */  bnel       $t8, $zero, .L8002089C
    /* 2147C 8002087C 0250C821 */   addu      $t9, $s2, $s0
  .L80020880:
    /* 21480 80020880 0C00896D */  jal        objRunControl
    /* 21484 80020884 02002025 */   or        $a0, $s0, $zero
    /* 21488 80020888 10000004 */  b          .L8002089C
    /* 2148C 8002088C 0250C821 */   addu      $t9, $s2, $s0
  .L80020890:
    /* 21490 80020890 0C00896D */  jal        objRunControl
    /* 21494 80020894 02002025 */   or        $a0, $s0, $zero
    /* 21498 80020898 0250C821 */  addu       $t9, $s2, $s0
  .L8002089C:
    /* 2149C 8002089C 8F300000 */  lw         $s0, 0x0($t9)
    /* 214A0 800208A0 5600FFEE */  bnel       $s0, $zero, .L8002085C
    /* 214A4 800208A4 8E020054 */   lw        $v0, 0x54($s0)
  .L800208A8:
    /* 214A8 800208A8 0C008E45 */  jal        objGetPlayer
    /* 214AC 800208AC 00000000 */   nop
    /* 214B0 800208B0 10400008 */  beqz       $v0, .L800208D4
    /* 214B4 800208B4 00000000 */   nop
    /* 214B8 800208B8 8C4800C8 */  lw         $t0, 0xC8($v0)
    /* 214BC 800208BC 11000005 */  beqz       $t0, .L800208D4
    /* 214C0 800208C0 00000000 */   nop
    /* 214C4 800208C4 8C490030 */  lw         $t1, 0x30($v0)
    /* 214C8 800208C8 AD090030 */  sw         $t1, 0x30($t0)
    /* 214CC 800208CC 0C00896D */  jal        objRunControl
    /* 214D0 800208D0 8C4400C8 */   lw        $a0, 0xC8($v0)
  .L800208D4:
    /* 214D4 800208D4 3C04800B */  lui        $a0, %hi(D_800B1924)
    /* 214D8 800208D8 0C009C7F */  jal        hitDetectAll
    /* 214DC 800208DC 8C841924 */   lw        $a0, %lo(D_800B1924)($a0)
    /* 214E0 800208E0 3C10800B */  lui        $s0, %hi(D_800B192C)
    /* 214E4 800208E4 8E10192C */  lw         $s0, %lo(D_800B192C)($s0)
    /* 214E8 800208E8 12000007 */  beqz       $s0, .L80020908
    /* 214EC 800208EC 00000000 */   nop
  .L800208F0:
    /* 214F0 800208F0 0C0089CB */  jal        objRunUpdate
    /* 214F4 800208F4 02002025 */   or        $a0, $s0, $zero
    /* 214F8 800208F8 02505821 */  addu       $t3, $s2, $s0
    /* 214FC 800208FC 8D700000 */  lw         $s0, 0x0($t3)
    /* 21500 80020900 1600FFFB */  bnez       $s0, .L800208F0
    /* 21504 80020904 00000000 */   nop
  .L80020908:
    /* 21508 80020908 0C008E45 */  jal        objGetPlayer
    /* 2150C 8002090C 00000000 */   nop
    /* 21510 80020910 10400008 */  beqz       $v0, .L80020934
    /* 21514 80020914 00000000 */   nop
    /* 21518 80020918 8C4C00C8 */  lw         $t4, 0xC8($v0)
    /* 2151C 8002091C 11800005 */  beqz       $t4, .L80020934
    /* 21520 80020920 00000000 */   nop
    /* 21524 80020924 8C4D0030 */  lw         $t5, 0x30($v0)
    /* 21528 80020928 AD8D0030 */  sw         $t5, 0x30($t4)
    /* 2152C 8002092C 0C0089CB */  jal        objRunUpdate
    /* 21530 80020930 8C4400C8 */   lw        $a0, 0xC8($v0)
  .L80020934:
    /* 21534 80020934 3C0F8009 */  lui        $t7, %hi(gDLL_waterfx)
    /* 21538 80020938 8DEFC9DC */  lw         $t7, %lo(gDLL_waterfx)($t7)
    /* 2153C 8002093C 3C108009 */  lui        $s0, %hi(D_8008C950)
    /* 21540 80020940 2610C950 */  addiu      $s0, $s0, %lo(D_8008C950)
    /* 21544 80020944 8DF80000 */  lw         $t8, 0x0($t7)
    /* 21548 80020948 92040000 */  lbu        $a0, 0x0($s0)
    /* 2154C 8002094C 8F190004 */  lw         $t9, 0x4($t8)
    /* 21550 80020950 0320F809 */  jalr       $t9
    /* 21554 80020954 00000000 */   nop
    /* 21558 80020958 3C088009 */  lui        $t0, %hi(gDLL_projgfx)
    /* 2155C 8002095C 8D08C9BC */  lw         $t0, %lo(gDLL_projgfx)($t0)
    /* 21560 80020960 92040000 */  lbu        $a0, 0x0($s0)
    /* 21564 80020964 00002825 */  or         $a1, $zero, $zero
    /* 21568 80020968 8D090000 */  lw         $t1, 0x0($t0)
    /* 2156C 8002096C 8D39000C */  lw         $t9, 0xC($t1)
    /* 21570 80020970 0320F809 */  jalr       $t9
    /* 21574 80020974 00000000 */   nop
    /* 21578 80020978 3C0A8009 */  lui        $t2, %hi(gDLL_modgfx)
    /* 2157C 8002097C 8D4AC9B8 */  lw         $t2, %lo(gDLL_modgfx)($t2)
    /* 21580 80020980 00002025 */  or         $a0, $zero, $zero
    /* 21584 80020984 00002825 */  or         $a1, $zero, $zero
    /* 21588 80020988 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 2158C 8002098C 00003025 */  or         $a2, $zero, $zero
    /* 21590 80020990 8D79000C */  lw         $t9, 0xC($t3)
    /* 21594 80020994 0320F809 */  jalr       $t9
    /* 21598 80020998 00000000 */   nop
    /* 2159C 8002099C 3C0C8009 */  lui        $t4, %hi(gDLL_expgfx)
    /* 215A0 800209A0 8D8CC9B4 */  lw         $t4, %lo(gDLL_expgfx)($t4)
    /* 215A4 800209A4 00002025 */  or         $a0, $zero, $zero
    /* 215A8 800209A8 92050000 */  lbu        $a1, 0x0($s0)
    /* 215AC 800209AC 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 215B0 800209B0 00003025 */  or         $a2, $zero, $zero
    /* 215B4 800209B4 00003825 */  or         $a3, $zero, $zero
    /* 215B8 800209B8 8DB9000C */  lw         $t9, 0xC($t5)
    /* 215BC 800209BC 0320F809 */  jalr       $t9
    /* 215C0 800209C0 00000000 */   nop
    /* 215C4 800209C4 0C00ADBB */  jal        hitTimersUpdate
    /* 215C8 800209C8 00000000 */   nop
    /* 215CC 800209CC 3C118009 */  lui        $s1, %hi(gDLL_animseq)
    /* 215D0 800209D0 2631C97C */  addiu      $s1, $s1, %lo(gDLL_animseq)
    /* 215D4 800209D4 8E2E0000 */  lw         $t6, 0x0($s1)
    /* 215D8 800209D8 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 215DC 800209DC 8DF90028 */  lw         $t9, 0x28($t7)
    /* 215E0 800209E0 0320F809 */  jalr       $t9
    /* 215E4 800209E4 00000000 */   nop
    /* 215E8 800209E8 8E380000 */  lw         $t8, 0x0($s1)
    /* 215EC 800209EC 8F080000 */  lw         $t0, 0x0($t8)
    /* 215F0 800209F0 8D190018 */  lw         $t9, 0x18($t0)
    /* 215F4 800209F4 0320F809 */  jalr       $t9
    /* 215F8 800209F8 00000000 */   nop
    /* 215FC 800209FC 3C098009 */  lui        $t1, %hi(gDLL_camcontrol)
    /* 21600 80020A00 8D29C978 */  lw         $t1, %lo(gDLL_camcontrol)($t1)
    /* 21604 80020A04 92040000 */  lbu        $a0, 0x0($s0)
    /* 21608 80020A08 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 2160C 80020A0C 8D590008 */  lw         $t9, 0x8($t2)
    /* 21610 80020A10 0320F809 */  jalr       $t9
    /* 21614 80020A14 00000000 */   nop
    /* 21618 80020A18 3C04800A */  lui        $a0, %hi(D_800994E0)
    /* 2161C 80020A1C 248494E0 */  addiu      $a0, $a0, %lo(D_800994E0)
    /* 21620 80020A20 0C018C4B */  jal        diRecordStep
    /* 21624 80020A24 24050169 */   addiu     $a1, $zero, 0x169
    /* 21628 80020A28 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 2162C 80020A2C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 21630 80020A30 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 21634 80020A34 8FB20020 */  lw         $s2, 0x20($sp)
    /* 21638 80020A38 03E00008 */  jr         $ra
    /* 2163C 80020A3C 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel objUpdateAll

/* nothing but a return */
glabel objEmpty0A40
    /* 21640 80020A40 03E00008 */  jr         $ra
    /* 21644 80020A44 00000000 */   nop
endlabel objEmpty0A40

/* Runs modelTickMorphs for every object and the object it holds. */
glabel objTickMorphs
    /* 21648 80020A48 27BDFFC0 */  addiu      $sp, $sp, -0x40
    /* 2164C 80020A4C AFBF003C */  sw         $ra, 0x3C($sp)
    /* 21650 80020A50 AFBE0038 */  sw         $fp, 0x38($sp)
    /* 21654 80020A54 AFB70034 */  sw         $s7, 0x34($sp)
    /* 21658 80020A58 AFB60030 */  sw         $s6, 0x30($sp)
    /* 2165C 80020A5C AFB5002C */  sw         $s5, 0x2C($sp)
    /* 21660 80020A60 AFB40028 */  sw         $s4, 0x28($sp)
    /* 21664 80020A64 AFB30024 */  sw         $s3, 0x24($sp)
    /* 21668 80020A68 AFB20020 */  sw         $s2, 0x20($sp)
    /* 2166C 80020A6C AFB1001C */  sw         $s1, 0x1C($sp)
    /* 21670 80020A70 AFB00018 */  sw         $s0, 0x18($sp)
    /* 21674 80020A74 3C0E800B */  lui        $t6, %hi(D_800B1924)
    /* 21678 80020A78 8DCE1924 */  lw         $t6, %lo(D_800B1924)($t6)
    /* 2167C 80020A7C 3C1E800B */  lui        $fp, %hi(D_800B1920)
    /* 21680 80020A80 27DE1920 */  addiu      $fp, $fp, %lo(D_800B1920)
    /* 21684 80020A84 19C00040 */  blez       $t6, .L80020B88
    /* 21688 80020A88 0000B825 */   or        $s7, $zero, $zero
    /* 2168C 80020A8C 3C148009 */  lui        $s4, %hi(D_8008C958)
    /* 21690 80020A90 2694C958 */  addiu      $s4, $s4, %lo(D_8008C958)
    /* 21694 80020A94 24160002 */  addiu      $s6, $zero, 0x2
    /* 21698 80020A98 2413FFF7 */  addiu      $s3, $zero, -0x9
    /* 2169C 80020A9C 8FCF0000 */  lw         $t7, 0x0($fp)
  .L80020AA0:
    /* 216A0 80020AA0 0000A825 */  or         $s5, $zero, $zero
    /* 216A4 80020AA4 01F7C021 */  addu       $t8, $t7, $s7
    /* 216A8 80020AA8 8F120000 */  lw         $s2, 0x0($t8)
  .L80020AAC:
    /* 216AC 80020AAC 12A00002 */  beqz       $s5, .L80020AB8
    /* 216B0 80020AB0 00000000 */   nop
    /* 216B4 80020AB4 8E5200C8 */  lw         $s2, 0xC8($s2)
  .L80020AB8:
    /* 216B8 80020AB8 5240002A */  beql       $s2, $zero, .L80020B64
    /* 216BC 80020ABC 26B50001 */   addiu     $s5, $s5, 0x1
    /* 216C0 80020AC0 8E590050 */  lw         $t9, 0x50($s2)
    /* 216C4 80020AC4 00008825 */  or         $s1, $zero, $zero
    /* 216C8 80020AC8 00008025 */  or         $s0, $zero, $zero
    /* 216CC 80020ACC 8328005D */  lb         $t0, 0x5D($t9)
    /* 216D0 80020AD0 59000024 */  blezl      $t0, .L80020B64
    /* 216D4 80020AD4 26B50001 */   addiu     $s5, $s5, 0x1
    /* 216D8 80020AD8 8E49007C */  lw         $t1, 0x7C($s2)
  .L80020ADC:
    /* 216DC 80020ADC 01305021 */  addu       $t2, $t1, $s0
    /* 216E0 80020AE0 8D440000 */  lw         $a0, 0x0($t2)
    /* 216E4 80020AE4 50800018 */  beql       $a0, $zero, .L80020B48
    /* 216E8 80020AE8 8E580050 */   lw        $t8, 0x50($s2)
    /* 216EC 80020AEC 948B0034 */  lhu        $t3, 0x34($a0)
    /* 216F0 80020AF0 8C8D0000 */  lw         $t5, 0x0($a0)
    /* 216F4 80020AF4 01736024 */  and        $t4, $t3, $s3
    /* 216F8 80020AF8 A48C0034 */  sh         $t4, 0x34($a0)
    /* 216FC 80020AFC 8DAE001C */  lw         $t6, 0x1C($t5)
    /* 21700 80020B00 51C00011 */  beql       $t6, $zero, .L80020B48
    /* 21704 80020B04 8E580050 */   lw        $t8, 0x50($s2)
    /* 21708 80020B08 8E4200C0 */  lw         $v0, 0xC0($s2)
    /* 2170C 80020B0C 00001825 */  or         $v1, $zero, $zero
    /* 21710 80020B10 10400003 */  beqz       $v0, .L80020B20
    /* 21714 80020B14 00000000 */   nop
    /* 21718 80020B18 10000001 */  b          .L80020B20
    /* 2171C 80020B1C 8C4300B8 */   lw        $v1, 0xB8($v0)
  .L80020B20:
    /* 21720 80020B20 10400006 */  beqz       $v0, .L80020B3C
    /* 21724 80020B24 00000000 */   nop
    /* 21728 80020B28 50600007 */  beql       $v1, $zero, .L80020B48
    /* 2172C 80020B2C 8E580050 */   lw        $t8, 0x50($s2)
    /* 21730 80020B30 806F0062 */  lb         $t7, 0x62($v1)
    /* 21734 80020B34 55E00004 */  bnel       $t7, $zero, .L80020B48
    /* 21738 80020B38 8E580050 */   lw        $t8, 0x50($s2)
  .L80020B3C:
    /* 2173C 80020B3C 0C006C21 */  jal        modelTickMorphs
    /* 21740 80020B40 8E850000 */   lw        $a1, 0x0($s4)
    /* 21744 80020B44 8E580050 */  lw         $t8, 0x50($s2)
  .L80020B48:
    /* 21748 80020B48 26310001 */  addiu      $s1, $s1, 0x1
    /* 2174C 80020B4C 26100004 */  addiu      $s0, $s0, 0x4
    /* 21750 80020B50 8319005D */  lb         $t9, 0x5D($t8)
    /* 21754 80020B54 0239082A */  slt        $at, $s1, $t9
    /* 21758 80020B58 5420FFE0 */  bnel       $at, $zero, .L80020ADC
    /* 2175C 80020B5C 8E49007C */   lw        $t1, 0x7C($s2)
    /* 21760 80020B60 26B50001 */  addiu      $s5, $s5, 0x1
  .L80020B64:
    /* 21764 80020B64 16B6FFD1 */  bne        $s5, $s6, .L80020AAC
    /* 21768 80020B68 00000000 */   nop
    /* 2176C 80020B6C 3C02800B */  lui        $v0, %hi(D_800B1924)
    /* 21770 80020B70 8C421924 */  lw         $v0, %lo(D_800B1924)($v0)
    /* 21774 80020B74 26F70004 */  addiu      $s7, $s7, 0x4
    /* 21778 80020B78 00021880 */  sll        $v1, $v0, 2
    /* 2177C 80020B7C 02E3082A */  slt        $at, $s7, $v1
    /* 21780 80020B80 5420FFC7 */  bnel       $at, $zero, .L80020AA0
    /* 21784 80020B84 8FCF0000 */   lw        $t7, 0x0($fp)
  .L80020B88:
    /* 21788 80020B88 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 2178C 80020B8C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 21790 80020B90 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 21794 80020B94 8FB20020 */  lw         $s2, 0x20($sp)
    /* 21798 80020B98 8FB30024 */  lw         $s3, 0x24($sp)
    /* 2179C 80020B9C 8FB40028 */  lw         $s4, 0x28($sp)
    /* 217A0 80020BA0 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 217A4 80020BA4 8FB60030 */  lw         $s6, 0x30($sp)
    /* 217A8 80020BA8 8FB70034 */  lw         $s7, 0x34($sp)
    /* 217AC 80020BAC 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 217B0 80020BB0 03E00008 */  jr         $ra
    /* 217B4 80020BB4 27BD0040 */   addiu     $sp, $sp, 0x40
endlabel objTickMorphs

/* Frees the objects that were deleted this frame. */
glabel objFreeQueued
    /* 217B8 80020BB8 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 217BC 80020BBC AFB30020 */  sw         $s3, 0x20($sp)
    /* 217C0 80020BC0 3C13800B */  lui        $s3, %hi(D_800B1914)
    /* 217C4 80020BC4 26731914 */  addiu      $s3, $s3, %lo(D_800B1914)
    /* 217C8 80020BC8 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 217CC 80020BCC AFB2001C */  sw         $s2, 0x1C($sp)
    /* 217D0 80020BD0 AFB10018 */  sw         $s1, 0x18($sp)
    /* 217D4 80020BD4 AFB00014 */  sw         $s0, 0x14($sp)
    /* 217D8 80020BD8 8E6E0000 */  lw         $t6, 0x0($s3)
    /* 217DC 80020BDC 00008825 */  or         $s1, $zero, $zero
    /* 217E0 80020BE0 00008025 */  or         $s0, $zero, $zero
    /* 217E4 80020BE4 19C00010 */  blez       $t6, .L80020C28
    /* 217E8 80020BE8 3C12800B */   lui       $s2, %hi(D_800B1910)
    /* 217EC 80020BEC 26521910 */  addiu      $s2, $s2, %lo(D_800B1910)
    /* 217F0 80020BF0 8E4F0000 */  lw         $t7, 0x0($s2)
  .L80020BF4:
    /* 217F4 80020BF4 00002825 */  or         $a1, $zero, $zero
    /* 217F8 80020BF8 01F0C021 */  addu       $t8, $t7, $s0
    /* 217FC 80020BFC 0C008BE5 */  jal        objRunFree
    /* 21800 80020C00 8F040000 */   lw        $a0, 0x0($t8)
    /* 21804 80020C04 8E590000 */  lw         $t9, 0x0($s2)
    /* 21808 80020C08 26310001 */  addiu      $s1, $s1, 0x1
    /* 2180C 80020C0C 03304021 */  addu       $t0, $t9, $s0
    /* 21810 80020C10 AD000000 */  sw         $zero, 0x0($t0)
    /* 21814 80020C14 8E690000 */  lw         $t1, 0x0($s3)
    /* 21818 80020C18 26100004 */  addiu      $s0, $s0, 0x4
    /* 2181C 80020C1C 0229082A */  slt        $at, $s1, $t1
    /* 21820 80020C20 5420FFF4 */  bnel       $at, $zero, .L80020BF4
    /* 21824 80020C24 8E4F0000 */   lw        $t7, 0x0($s2)
  .L80020C28:
    /* 21828 80020C28 AE600000 */  sw         $zero, 0x0($s3)
    /* 2182C 80020C2C 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 21830 80020C30 8FB00014 */  lw         $s0, 0x14($sp)
    /* 21834 80020C34 8FB10018 */  lw         $s1, 0x18($sp)
    /* 21838 80020C38 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 2183C 80020C3C 8FB30020 */  lw         $s3, 0x20($sp)
    /* 21840 80020C40 03E00008 */  jr         $ra
    /* 21844 80020C44 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel objFreeQueued

/* Deletes every object and resets the lists. */
glabel objFreeAll
    /* 21848 80020C48 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 2184C 80020C4C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 21850 80020C50 AFB20020 */  sw         $s2, 0x20($sp)
    /* 21854 80020C54 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 21858 80020C58 AFB00018 */  sw         $s0, 0x18($sp)
    /* 2185C 80020C5C 0C0082EE */  jal        objFreeQueued
    /* 21860 80020C60 00000000 */   nop
    /* 21864 80020C64 3C12800B */  lui        $s2, %hi(D_800B1924)
    /* 21868 80020C68 3C018009 */  lui        $at, %hi(D_80091660)
    /* 2186C 80020C6C 26521924 */  addiu      $s2, $s2, %lo(D_800B1924)
    /* 21870 80020C70 AC201660 */  sw         $zero, %lo(D_80091660)($at)
    /* 21874 80020C74 8E4E0000 */  lw         $t6, 0x0($s2)
    /* 21878 80020C78 3C11800B */  lui        $s1, %hi(D_800B1920)
    /* 2187C 80020C7C 00008025 */  or         $s0, $zero, $zero
    /* 21880 80020C80 11C0000E */  beqz       $t6, .L80020CBC
    /* 21884 80020C84 26311920 */   addiu     $s1, $s1, %lo(D_800B1920)
    /* 21888 80020C88 8E2F0000 */  lw         $t7, 0x0($s1)
  .L80020C8C:
    /* 2188C 80020C8C 0010C080 */  sll        $t8, $s0, 2
    /* 21890 80020C90 01F8C821 */  addu       $t9, $t7, $t8
    /* 21894 80020C94 0C0088CE */  jal        objFreeObject
    /* 21898 80020C98 8F240000 */   lw        $a0, 0x0($t9)
    /* 2189C 80020C9C 8E420000 */  lw         $v0, 0x0($s2)
    /* 218A0 80020CA0 26100001 */  addiu      $s0, $s0, 0x1
    /* 218A4 80020CA4 0202082A */  slt        $at, $s0, $v0
    /* 218A8 80020CA8 14200002 */  bnez       $at, .L80020CB4
    /* 218AC 80020CAC 00000000 */   nop
    /* 218B0 80020CB0 00008025 */  or         $s0, $zero, $zero
  .L80020CB4:
    /* 218B4 80020CB4 5440FFF5 */  bnel       $v0, $zero, .L80020C8C
    /* 218B8 80020CB8 8E2F0000 */   lw        $t7, 0x0($s1)
  .L80020CBC:
    /* 218BC 80020CBC 0C0082EE */  jal        objFreeQueued
    /* 218C0 80020CC0 00000000 */   nop
    /* 218C4 80020CC4 24080002 */  addiu      $t0, $zero, 0x2
    /* 218C8 80020CC8 3C018009 */  lui        $at, %hi(D_80091660)
    /* 218CC 80020CCC AC281660 */  sw         $t0, %lo(D_80091660)($at)
    /* 218D0 80020CD0 3C01800B */  lui        $at, %hi(D_800B1914)
    /* 218D4 80020CD4 AC201914 */  sw         $zero, %lo(D_800B1914)($at)
    /* 218D8 80020CD8 3C01800B */  lui        $at, %hi(D_800B191C)
    /* 218DC 80020CDC AC20191C */  sw         $zero, %lo(D_800B191C)($at)
    /* 218E0 80020CE0 3C04800B */  lui        $a0, %hi(D_800B1928)
    /* 218E4 80020CE4 AE400000 */  sw         $zero, 0x0($s2)
    /* 218E8 80020CE8 24841928 */  addiu      $a0, $a0, %lo(D_800B1928)
    /* 218EC 80020CEC 0C002E98 */  jal        listInit
    /* 218F0 80020CF0 24050038 */   addiu     $a1, $zero, 0x38
    /* 218F4 80020CF4 0C00834D */  jal        objClearLists
    /* 218F8 80020CF8 00000000 */   nop
    /* 218FC 80020CFC 3C098009 */  lui        $t1, %hi(gDLL_camcontrol)
    /* 21900 80020D00 8D29C978 */  lw         $t1, %lo(gDLL_camcontrol)($t1)
    /* 21904 80020D04 00002025 */  or         $a0, $zero, $zero
    /* 21908 80020D08 00002825 */  or         $a1, $zero, $zero
    /* 2190C 80020D0C 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 21910 80020D10 8D590028 */  lw         $t9, 0x28($t2)
    /* 21914 80020D14 0320F809 */  jalr       $t9
    /* 21918 80020D18 00000000 */   nop
    /* 2191C 80020D1C 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 21920 80020D20 8FB00018 */  lw         $s0, 0x18($sp)
    /* 21924 80020D24 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 21928 80020D28 8FB20020 */  lw         $s2, 0x20($sp)
    /* 2192C 80020D2C 03E00008 */  jr         $ra
    /* 21930 80020D30 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel objFreeAll

/* Sets the object counts to 0. */
glabel objClearLists
    /* 21934 80020D34 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 21938 80020D38 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 2193C 80020D3C 3C01800B */  lui        $at, %hi(D_800B1914)
    /* 21940 80020D40 AC201914 */  sw         $zero, %lo(D_800B1914)($at)
    /* 21944 80020D44 3C01800B */  lui        $at, %hi(D_800B191C)
    /* 21948 80020D48 AC20191C */  sw         $zero, %lo(D_800B191C)($at)
    /* 2194C 80020D4C 3C01800B */  lui        $at, %hi(D_800B1988)
    /* 21950 80020D50 AC201988 */  sw         $zero, %lo(D_800B1988)($at)
    /* 21954 80020D54 3C01800B */  lui        $at, %hi(D_800B1924)
    /* 21958 80020D58 3C04800B */  lui        $a0, %hi(D_800B1928)
    /* 2195C 80020D5C AC201924 */  sw         $zero, %lo(D_800B1924)($at)
    /* 21960 80020D60 24841928 */  addiu      $a0, $a0, %lo(D_800B1928)
    /* 21964 80020D64 0C002E98 */  jal        listInit
    /* 21968 80020D68 24050038 */   addiu     $a1, $zero, 0x38
    /* 2196C 80020D6C 3C01800B */  lui        $at, %hi(D_800B18E0)
    /* 21970 80020D70 0C00C3B0 */  jal        objClearGroups
    /* 21974 80020D74 A42018E0 */   sh        $zero, %lo(D_800B18E0)($at)
    /* 21978 80020D78 0C00977C */  jal        hitClearLines
    /* 2197C 80020D7C 00000000 */   nop
    /* 21980 80020D80 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 21984 80020D84 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 21988 80020D88 03E00008 */  jr         $ra
    /* 2198C 80020D8C 00000000 */   nop
endlabel objClearLists

/* flag that the object list needs sorting; set when objects are created or deleted */
glabel objMarkUnsorted
    /* 21990 80020D90 3C01800B */  lui        $at, %hi(D_800B18E0)
    /* 21994 80020D94 A42018E0 */  sh         $zero, %lo(D_800B18E0)($at)
    /* 21998 80020D98 03E00008 */  jr         $ra
    /* 2199C 80020D9C 00000000 */   nop
endlabel objMarkUnsorted

/* Puts objects with definition flag 1 behind the others in the object list, once. */
glabel objSortForUpdate
    /* 219A0 80020DA0 3C05800B */  lui        $a1, %hi(D_800B1924)
    /* 219A4 80020DA4 24A51924 */  addiu      $a1, $a1, %lo(D_800B1924)
    /* 219A8 80020DA8 8CAE0000 */  lw         $t6, 0x0($a1)
    /* 219AC 80020DAC 3C09800B */  lui        $t1, %hi(D_800B18E0)
    /* 219B0 80020DB0 252918E0 */  addiu      $t1, $t1, %lo(D_800B18E0)
    /* 219B4 80020DB4 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 219B8 80020DB8 85230000 */  lh         $v1, 0x0($t1)
    /* 219BC 80020DBC 50600004 */  beql       $v1, $zero, .L80020DD0
    /* 219C0 80020DC0 8CA20000 */   lw        $v0, 0x0($a1)
    /* 219C4 80020DC4 03E00008 */  jr         $ra
    /* 219C8 80020DC8 00601025 */   or        $v0, $v1, $zero
    /* 219CC 80020DCC 8CA20000 */  lw         $v0, 0x0($a1)
  .L80020DD0:
    /* 219D0 80020DD0 00001825 */  or         $v1, $zero, $zero
    /* 219D4 80020DD4 3C0A800B */  lui        $t2, %hi(D_800B1920)
    /* 219D8 80020DD8 2442FFFF */  addiu      $v0, $v0, -0x1
    /* 219DC 80020DDC 0440003D */  bltz       $v0, .L80020ED4
    /* 219E0 80020DE0 00402025 */   or        $a0, $v0, $zero
    /* 219E4 80020DE4 254A1920 */  addiu      $t2, $t2, %lo(D_800B1920)
    /* 219E8 80020DE8 0083082A */  slt        $at, $a0, $v1
  .L80020DEC:
    /* 219EC 80020DEC 14200013 */  bnez       $at, .L80020E3C
    /* 219F0 80020DF0 00002825 */   or        $a1, $zero, $zero
    /* 219F4 80020DF4 8D4F0000 */  lw         $t7, 0x0($t2)
    /* 219F8 80020DF8 0003C080 */  sll        $t8, $v1, 2
    /* 219FC 80020DFC 01F83021 */  addu       $a2, $t7, $t8
    /* 21A00 80020E00 8CD90000 */  lw         $t9, 0x0($a2)
  .L80020E04:
    /* 21A04 80020E04 8F2B0050 */  lw         $t3, 0x50($t9)
    /* 21A08 80020E08 8D6C0044 */  lw         $t4, 0x44($t3)
    /* 21A0C 80020E0C 318D0001 */  andi       $t5, $t4, 0x1
    /* 21A10 80020E10 51A00005 */  beql       $t5, $zero, .L80020E28
    /* 21A14 80020E14 2405FFFF */   addiu     $a1, $zero, -0x1
    /* 21A18 80020E18 24630001 */  addiu      $v1, $v1, 0x1
    /* 21A1C 80020E1C 10000002 */  b          .L80020E28
    /* 21A20 80020E20 24C60004 */   addiu     $a2, $a2, 0x4
    /* 21A24 80020E24 2405FFFF */  addiu      $a1, $zero, -0x1
  .L80020E28:
    /* 21A28 80020E28 0083082A */  slt        $at, $a0, $v1
    /* 21A2C 80020E2C 14200003 */  bnez       $at, .L80020E3C
    /* 21A30 80020E30 00000000 */   nop
    /* 21A34 80020E34 50A0FFF3 */  beql       $a1, $zero, .L80020E04
    /* 21A38 80020E38 8CD90000 */   lw        $t9, 0x0($a2)
  .L80020E3C:
    /* 21A3C 80020E3C 04400012 */  bltz       $v0, .L80020E88
    /* 21A40 80020E40 00002825 */   or        $a1, $zero, $zero
    /* 21A44 80020E44 8D4E0000 */  lw         $t6, 0x0($t2)
    /* 21A48 80020E48 00027880 */  sll        $t7, $v0, 2
    /* 21A4C 80020E4C 01CF3021 */  addu       $a2, $t6, $t7
    /* 21A50 80020E50 8CD80000 */  lw         $t8, 0x0($a2)
  .L80020E54:
    /* 21A54 80020E54 8F190050 */  lw         $t9, 0x50($t8)
    /* 21A58 80020E58 8F2B0044 */  lw         $t3, 0x44($t9)
    /* 21A5C 80020E5C 316C0001 */  andi       $t4, $t3, 0x1
    /* 21A60 80020E60 55800005 */  bnel       $t4, $zero, .L80020E78
    /* 21A64 80020E64 2405FFFF */   addiu     $a1, $zero, -0x1
    /* 21A68 80020E68 2442FFFF */  addiu      $v0, $v0, -0x1
    /* 21A6C 80020E6C 10000002 */  b          .L80020E78
    /* 21A70 80020E70 24C6FFFC */   addiu     $a2, $a2, -0x4
    /* 21A74 80020E74 2405FFFF */  addiu      $a1, $zero, -0x1
  .L80020E78:
    /* 21A78 80020E78 04420004 */  bltzl      $v0, .L80020E8C
    /* 21A7C 80020E7C 0062082A */   slt       $at, $v1, $v0
    /* 21A80 80020E80 50A0FFF4 */  beql       $a1, $zero, .L80020E54
    /* 21A84 80020E84 8CD80000 */   lw        $t8, 0x0($a2)
  .L80020E88:
    /* 21A88 80020E88 0062082A */  slt        $at, $v1, $v0
  .L80020E8C:
    /* 21A8C 80020E8C 5020000F */  beql       $at, $zero, .L80020ECC
    /* 21A90 80020E90 0043082A */   slt       $at, $v0, $v1
    /* 21A94 80020E94 8D450000 */  lw         $a1, 0x0($t2)
    /* 21A98 80020E98 00023880 */  sll        $a3, $v0, 2
    /* 21A9C 80020E9C 00036880 */  sll        $t5, $v1, 2
    /* 21AA0 80020EA0 00A77021 */  addu       $t6, $a1, $a3
    /* 21AA4 80020EA4 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 21AA8 80020EA8 00AD3021 */  addu       $a2, $a1, $t5
    /* 21AAC 80020EAC 8CC80000 */  lw         $t0, 0x0($a2)
    /* 21AB0 80020EB0 ACCF0000 */  sw         $t7, 0x0($a2)
    /* 21AB4 80020EB4 8D580000 */  lw         $t8, 0x0($t2)
    /* 21AB8 80020EB8 24630001 */  addiu      $v1, $v1, 0x1
    /* 21ABC 80020EBC 2442FFFF */  addiu      $v0, $v0, -0x1
    /* 21AC0 80020EC0 0307C821 */  addu       $t9, $t8, $a3
    /* 21AC4 80020EC4 AF280000 */  sw         $t0, 0x0($t9)
    /* 21AC8 80020EC8 0043082A */  slt        $at, $v0, $v1
  .L80020ECC:
    /* 21ACC 80020ECC 5020FFC7 */  beql       $at, $zero, .L80020DEC
    /* 21AD0 80020ED0 0083082A */   slt       $at, $a0, $v1
  .L80020ED4:
    /* 21AD4 80020ED4 A5230000 */  sh         $v1, 0x0($t1)
    /* 21AD8 80020ED8 00601025 */  or         $v0, $v1, $zero
    /* 21ADC 80020EDC 03E00008 */  jr         $ra
    /* 21AE0 80020EE0 00000000 */   nop
endlabel objSortForUpdate

/* Sorts part of the object list by distance from the camera. */
glabel objSortByDepth
    /* 21AE4 80020EE4 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 21AE8 80020EE8 AFB40024 */  sw         $s4, 0x24($sp)
    /* 21AEC 80020EEC AFB30020 */  sw         $s3, 0x20($sp)
    /* 21AF0 80020EF0 00809825 */  or         $s3, $a0, $zero
    /* 21AF4 80020EF4 00A0A025 */  or         $s4, $a1, $zero
    /* 21AF8 80020EF8 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 21AFC 80020EFC AFB70030 */  sw         $s7, 0x30($sp)
    /* 21B00 80020F00 AFB6002C */  sw         $s6, 0x2C($sp)
    /* 21B04 80020F04 AFB50028 */  sw         $s5, 0x28($sp)
    /* 21B08 80020F08 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 21B0C 80020F0C AFB10018 */  sw         $s1, 0x18($sp)
    /* 21B10 80020F10 AFB00014 */  sw         $s0, 0x14($sp)
    /* 21B14 80020F14 0293082A */  slt        $at, $s4, $s3
    /* 21B18 80020F18 14200065 */  bnez       $at, .L800210B0
    /* 21B1C 80020F1C 0293082A */   slt       $at, $s4, $s3
    /* 21B20 80020F20 14200021 */  bnez       $at, .L80020FA8
    /* 21B24 80020F24 02601025 */   or        $v0, $s3, $zero
    /* 21B28 80020F28 0014B880 */  sll        $s7, $s4, 2
    /* 21B2C 80020F2C 3C12800B */  lui        $s2, %hi(D_800B1920)
    /* 21B30 80020F30 26521920 */  addiu      $s2, $s2, %lo(D_800B1920)
    /* 21B34 80020F34 26F70004 */  addiu      $s7, $s7, 0x4
    /* 21B38 80020F38 00028880 */  sll        $s1, $v0, 2
    /* 21B3C 80020F3C 241603E8 */  addiu      $s6, $zero, 0x3E8
    /* 21B40 80020F40 3C150008 */  lui        $s5, (0x80000 >> 16)
    /* 21B44 80020F44 8E4E0000 */  lw         $t6, 0x0($s2)
  .L80020F48:
    /* 21B48 80020F48 01D17821 */  addu       $t7, $t6, $s1
    /* 21B4C 80020F4C 8DF00000 */  lw         $s0, 0x0($t7)
    /* 21B50 80020F50 8E020050 */  lw         $v0, 0x50($s0)
    /* 21B54 80020F54 8C580044 */  lw         $t8, 0x44($v0)
    /* 21B58 80020F58 0315C824 */  and        $t9, $t8, $s5
    /* 21B5C 80020F5C 5320000A */  beql       $t9, $zero, .L80020F88
    /* 21B60 80020F60 C60C0018 */   lwc1      $f12, 0x18($s0)
    /* 21B64 80020F64 9048009D */  lbu        $t0, 0x9D($v0)
    /* 21B68 80020F68 01160019 */  multu      $t0, $s6
    /* 21B6C 80020F6C 00004812 */  mflo       $t1
    /* 21B70 80020F70 44892000 */  mtc1       $t1, $f4
    /* 21B74 80020F74 00000000 */  nop
    /* 21B78 80020F78 468021A0 */  cvt.s.w    $f6, $f4
    /* 21B7C 80020F7C 10000007 */  b          .L80020F9C
    /* 21B80 80020F80 E60600A4 */   swc1      $f6, 0xA4($s0)
    /* 21B84 80020F84 C60C0018 */  lwc1       $f12, 0x18($s0)
  .L80020F88:
    /* 21B88 80020F88 C60E001C */  lwc1       $f14, 0x1C($s0)
    /* 21B8C 80020F8C 0C000E98 */  jal        camGetDepth
    /* 21B90 80020F90 8E060020 */   lw        $a2, 0x20($s0)
    /* 21B94 80020F94 46000207 */  neg.s      $f8, $f0
    /* 21B98 80020F98 E60800A4 */  swc1       $f8, 0xA4($s0)
  .L80020F9C:
    /* 21B9C 80020F9C 26310004 */  addiu      $s1, $s1, 0x4
    /* 21BA0 80020FA0 56F1FFE9 */  bnel       $s7, $s1, .L80020F48
    /* 21BA4 80020FA4 8E4E0000 */   lw        $t6, 0x0($s2)
  .L80020FA8:
    /* 21BA8 80020FA8 3C12800B */  lui        $s2, %hi(D_800B1920)
    /* 21BAC 80020FAC 26521920 */  addiu      $s2, $s2, %lo(D_800B1920)
    /* 21BB0 80020FB0 0274082A */  slt        $at, $s3, $s4
  .L80020FB4:
    /* 21BB4 80020FB4 24050001 */  addiu      $a1, $zero, 0x1
    /* 21BB8 80020FB8 1020003B */  beqz       $at, .L800210A8
    /* 21BBC 80020FBC 02601025 */   or        $v0, $s3, $zero
    /* 21BC0 80020FC0 02931823 */  subu       $v1, $s4, $s3
    /* 21BC4 80020FC4 306A0001 */  andi       $t2, $v1, 0x1
    /* 21BC8 80020FC8 51400015 */  beql       $t2, $zero, .L80021020
    /* 21BCC 80020FCC 00028880 */   sll       $s1, $v0, 2
    /* 21BD0 80020FD0 8E4B0000 */  lw         $t3, 0x0($s2)
    /* 21BD4 80020FD4 00131880 */  sll        $v1, $s3, 2
    /* 21BD8 80020FD8 26670001 */  addiu      $a3, $s3, 0x1
    /* 21BDC 80020FDC 01631021 */  addu       $v0, $t3, $v1
    /* 21BE0 80020FE0 8C440000 */  lw         $a0, 0x0($v0)
    /* 21BE4 80020FE4 8C460004 */  lw         $a2, 0x4($v0)
    /* 21BE8 80020FE8 C48000A4 */  lwc1       $f0, 0xA4($a0)
    /* 21BEC 80020FEC C4C200A4 */  lwc1       $f2, 0xA4($a2)
    /* 21BF0 80020FF0 4602003C */  c.lt.s     $f0, $f2
    /* 21BF4 80020FF4 00000000 */  nop
    /* 21BF8 80020FF8 45000006 */  bc1f       .L80021014
    /* 21BFC 80020FFC 00000000 */   nop
    /* 21C00 80021000 AC460000 */  sw         $a2, 0x0($v0)
    /* 21C04 80021004 8E4C0000 */  lw         $t4, 0x0($s2)
    /* 21C08 80021008 00002825 */  or         $a1, $zero, $zero
    /* 21C0C 8002100C 01836821 */  addu       $t5, $t4, $v1
    /* 21C10 80021010 ADA40004 */  sw         $a0, 0x4($t5)
  .L80021014:
    /* 21C14 80021014 10F40024 */  beq        $a3, $s4, .L800210A8
    /* 21C18 80021018 00E01025 */   or        $v0, $a3, $zero
    /* 21C1C 8002101C 00028880 */  sll        $s1, $v0, 2
  .L80021020:
    /* 21C20 80021020 00143080 */  sll        $a2, $s4, 2
    /* 21C24 80021024 8E4E0000 */  lw         $t6, 0x0($s2)
  .L80021028:
    /* 21C28 80021028 01D11021 */  addu       $v0, $t6, $s1
    /* 21C2C 8002102C 8C440000 */  lw         $a0, 0x0($v0)
    /* 21C30 80021030 8C430004 */  lw         $v1, 0x4($v0)
    /* 21C34 80021034 C48A00A4 */  lwc1       $f10, 0xA4($a0)
    /* 21C38 80021038 C46000A4 */  lwc1       $f0, 0xA4($v1)
    /* 21C3C 8002103C 4600503C */  c.lt.s     $f10, $f0
    /* 21C40 80021040 00000000 */  nop
    /* 21C44 80021044 4502000B */  bc1fl      .L80021074
    /* 21C48 80021048 8C440008 */   lw        $a0, 0x8($v0)
    /* 21C4C 8002104C AC430000 */  sw         $v1, 0x0($v0)
    /* 21C50 80021050 8E4F0000 */  lw         $t7, 0x0($s2)
    /* 21C54 80021054 00002825 */  or         $a1, $zero, $zero
    /* 21C58 80021058 01F1C021 */  addu       $t8, $t7, $s1
    /* 21C5C 8002105C AF040004 */  sw         $a0, 0x4($t8)
    /* 21C60 80021060 8E590000 */  lw         $t9, 0x0($s2)
    /* 21C64 80021064 03311021 */  addu       $v0, $t9, $s1
    /* 21C68 80021068 8C430004 */  lw         $v1, 0x4($v0)
    /* 21C6C 8002106C C46000A4 */  lwc1       $f0, 0xA4($v1)
    /* 21C70 80021070 8C440008 */  lw         $a0, 0x8($v0)
  .L80021074:
    /* 21C74 80021074 C49000A4 */  lwc1       $f16, 0xA4($a0)
    /* 21C78 80021078 4610003C */  c.lt.s     $f0, $f16
    /* 21C7C 8002107C 00000000 */  nop
    /* 21C80 80021080 45020007 */  bc1fl      .L800210A0
    /* 21C84 80021084 26310008 */   addiu     $s1, $s1, 0x8
    /* 21C88 80021088 AC440004 */  sw         $a0, 0x4($v0)
    /* 21C8C 8002108C 8E480000 */  lw         $t0, 0x0($s2)
    /* 21C90 80021090 00002825 */  or         $a1, $zero, $zero
    /* 21C94 80021094 01114821 */  addu       $t1, $t0, $s1
    /* 21C98 80021098 AD230008 */  sw         $v1, 0x8($t1)
    /* 21C9C 8002109C 26310008 */  addiu      $s1, $s1, 0x8
  .L800210A0:
    /* 21CA0 800210A0 5626FFE1 */  bnel       $s1, $a2, .L80021028
    /* 21CA4 800210A4 8E4E0000 */   lw        $t6, 0x0($s2)
  .L800210A8:
    /* 21CA8 800210A8 50A0FFC2 */  beql       $a1, $zero, .L80020FB4
    /* 21CAC 800210AC 0274082A */   slt       $at, $s3, $s4
  .L800210B0:
    /* 21CB0 800210B0 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 21CB4 800210B4 8FB00014 */  lw         $s0, 0x14($sp)
    /* 21CB8 800210B8 8FB10018 */  lw         $s1, 0x18($sp)
    /* 21CBC 800210BC 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 21CC0 800210C0 8FB30020 */  lw         $s3, 0x20($sp)
    /* 21CC4 800210C4 8FB40024 */  lw         $s4, 0x24($sp)
    /* 21CC8 800210C8 8FB50028 */  lw         $s5, 0x28($sp)
    /* 21CCC 800210CC 8FB6002C */  lw         $s6, 0x2C($sp)
    /* 21CD0 800210D0 8FB70030 */  lw         $s7, 0x30($sp)
    /* 21CD4 800210D4 03E00008 */  jr         $ra
    /* 21CD8 800210D8 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel objSortByDepth

/* Objects that are held take the carrier of their holder; then the holder field is cleared. */
glabel objApplyHeldParents
    /* 21CDC 800210DC 3C03800B */  lui        $v1, %hi(D_800B1924)
    /* 21CE0 800210E0 8C631924 */  lw         $v1, %lo(D_800B1924)($v1)
    /* 21CE4 800210E4 00001025 */  or         $v0, $zero, $zero
    /* 21CE8 800210E8 00002825 */  or         $a1, $zero, $zero
    /* 21CEC 800210EC 18600016 */  blez       $v1, .L80021148
    /* 21CF0 800210F0 3C07800B */   lui       $a3, %hi(D_800B1920)
    /* 21CF4 800210F4 24E71920 */  addiu      $a3, $a3, %lo(D_800B1920)
  .L800210F8:
    /* 21CF8 800210F8 8CEE0000 */  lw         $t6, 0x0($a3)
    /* 21CFC 800210FC 24420001 */  addiu      $v0, $v0, 0x1
    /* 21D00 80021100 01C57821 */  addu       $t7, $t6, $a1
    /* 21D04 80021104 8DE40000 */  lw         $a0, 0x0($t7)
    /* 21D08 80021108 8C8600C0 */  lw         $a2, 0xC0($a0)
    /* 21D0C 8002110C 50C0000C */  beql       $a2, $zero, .L80021140
    /* 21D10 80021110 0043082A */   slt       $at, $v0, $v1
    /* 21D14 80021114 8C980030 */  lw         $t8, 0x30($a0)
    /* 21D18 80021118 3C03800B */  lui        $v1, %hi(D_800B1924)
    /* 21D1C 8002111C 57000006 */  bnel       $t8, $zero, .L80021138
    /* 21D20 80021120 AC8000C0 */   sw        $zero, 0xC0($a0)
    /* 21D24 80021124 8CC60030 */  lw         $a2, 0x30($a2)
    /* 21D28 80021128 50C00003 */  beql       $a2, $zero, .L80021138
    /* 21D2C 8002112C AC8000C0 */   sw        $zero, 0xC0($a0)
    /* 21D30 80021130 AC860030 */  sw         $a2, 0x30($a0)
    /* 21D34 80021134 AC8000C0 */  sw         $zero, 0xC0($a0)
  .L80021138:
    /* 21D38 80021138 8C631924 */  lw         $v1, %lo(D_800B1924)($v1)
    /* 21D3C 8002113C 0043082A */  slt        $at, $v0, $v1
  .L80021140:
    /* 21D40 80021140 1420FFED */  bnez       $at, .L800210F8
    /* 21D44 80021144 24A50004 */   addiu     $a1, $a1, 0x4
  .L80021148:
    /* 21D48 80021148 03E00008 */  jr         $ra
    /* 21D4C 8002114C 00000000 */   nop
endlabel objApplyHeldParents

/* Returns the object list with first and end number. */
glabel objGetList
    /* 21D50 80021150 10800002 */  beqz       $a0, .L8002115C
    /* 21D54 80021154 3C02800B */   lui       $v0, %hi(D_800B1920)
    /* 21D58 80021158 AC800000 */  sw         $zero, 0x0($a0)
  .L8002115C:
    /* 21D5C 8002115C 10A00003 */  beqz       $a1, .L8002116C
    /* 21D60 80021160 3C0E800B */   lui       $t6, %hi(D_800B1924)
    /* 21D64 80021164 8DCE1924 */  lw         $t6, %lo(D_800B1924)($t6)
    /* 21D68 80021168 ACAE0000 */  sw         $t6, 0x0($a1)
  .L8002116C:
    /* 21D6C 8002116C 8C421920 */  lw         $v0, %lo(D_800B1920)($v0)
    /* 21D70 80021170 03E00008 */  jr         $ra
    /* 21D74 80021174 00000000 */   nop
endlabel objGetList

/* DKR 97% (get_object). */
glabel objGet
    /* 21D78 80021178 04800006 */  bltz       $a0, .L80021194
    /* 21D7C 8002117C 3C0E800B */   lui       $t6, %hi(D_800B1924)
    /* 21D80 80021180 8DCE1924 */  lw         $t6, %lo(D_800B1924)($t6)
    /* 21D84 80021184 3C0F800B */  lui        $t7, %hi(D_800B1920)
    /* 21D88 80021188 008E082A */  slt        $at, $a0, $t6
    /* 21D8C 8002118C 14200003 */  bnez       $at, .L8002119C
    /* 21D90 80021190 00000000 */   nop
  .L80021194:
    /* 21D94 80021194 03E00008 */  jr         $ra
    /* 21D98 80021198 00001025 */   or        $v0, $zero, $zero
  .L8002119C:
    /* 21D9C 8002119C 8DEF1920 */  lw         $t7, %lo(D_800B1920)($t7)
    /* 21DA0 800211A0 0004C080 */  sll        $t8, $a0, 2
    /* 21DA4 800211A4 01F8C821 */  addu       $t9, $t7, $t8
    /* 21DA8 800211A8 8F220000 */  lw         $v0, 0x0($t9)
    /* 21DAC 800211AC 03E00008 */  jr         $ra
    /* 21DB0 800211B0 00000000 */   nop
endlabel objGet

/* Finds the object whose placement record has this number. */
glabel objFindByPlacementId
    /* 21DB4 800211B4 00803825 */  or         $a3, $a0, $zero
    /* 21DB8 800211B8 3C03800B */  lui        $v1, %hi(D_800B1924)
    /* 21DBC 800211BC 8C631924 */  lw         $v1, %lo(D_800B1924)($v1)
    /* 21DC0 800211C0 00001025 */  or         $v0, $zero, $zero
    /* 21DC4 800211C4 18600041 */  blez       $v1, .L800212CC
    /* 21DC8 800211C8 30640003 */   andi      $a0, $v1, 0x3
    /* 21DCC 800211CC 10800013 */  beqz       $a0, .L8002121C
    /* 21DD0 800211D0 3C0E800B */   lui       $t6, %hi(D_800B1920)
    /* 21DD4 800211D4 8DCE1920 */  lw         $t6, %lo(D_800B1920)($t6)
    /* 21DD8 800211D8 00007880 */  sll        $t7, $zero, 2
    /* 21DDC 800211DC 00804025 */  or         $t0, $a0, $zero
    /* 21DE0 800211E0 01CF2821 */  addu       $a1, $t6, $t7
  .L800211E4:
    /* 21DE4 800211E4 8CA60000 */  lw         $a2, 0x0($a1)
    /* 21DE8 800211E8 24420001 */  addiu      $v0, $v0, 0x1
    /* 21DEC 800211EC 8CD8004C */  lw         $t8, 0x4C($a2)
    /* 21DF0 800211F0 13000007 */  beqz       $t8, .L80021210
    /* 21DF4 800211F4 00000000 */   nop
    /* 21DF8 800211F8 8CD9004C */  lw         $t9, 0x4C($a2)
    /* 21DFC 800211FC 8F290014 */  lw         $t1, 0x14($t9)
    /* 21E00 80021200 14E90003 */  bne        $a3, $t1, .L80021210
    /* 21E04 80021204 00000000 */   nop
    /* 21E08 80021208 03E00008 */  jr         $ra
    /* 21E0C 8002120C 00C01025 */   or        $v0, $a2, $zero
  .L80021210:
    /* 21E10 80021210 1502FFF4 */  bne        $t0, $v0, .L800211E4
    /* 21E14 80021214 24A50004 */   addiu     $a1, $a1, 0x4
    /* 21E18 80021218 1043002C */  beq        $v0, $v1, .L800212CC
  .L8002121C:
    /* 21E1C 8002121C 3C0A800B */   lui       $t2, %hi(D_800B1920)
    /* 21E20 80021220 8D4A1920 */  lw         $t2, %lo(D_800B1920)($t2)
    /* 21E24 80021224 00025880 */  sll        $t3, $v0, 2
    /* 21E28 80021228 014B2821 */  addu       $a1, $t2, $t3
  .L8002122C:
    /* 21E2C 8002122C 8CA60000 */  lw         $a2, 0x0($a1)
    /* 21E30 80021230 8CCC004C */  lw         $t4, 0x4C($a2)
    /* 21E34 80021234 51800008 */  beql       $t4, $zero, .L80021258
    /* 21E38 80021238 8CA40004 */   lw        $a0, 0x4($a1)
    /* 21E3C 8002123C 8CCD004C */  lw         $t5, 0x4C($a2)
    /* 21E40 80021240 8DAE0014 */  lw         $t6, 0x14($t5)
    /* 21E44 80021244 54EE0004 */  bnel       $a3, $t6, .L80021258
    /* 21E48 80021248 8CA40004 */   lw        $a0, 0x4($a1)
    /* 21E4C 8002124C 03E00008 */  jr         $ra
    /* 21E50 80021250 00C01025 */   or        $v0, $a2, $zero
    /* 21E54 80021254 8CA40004 */  lw         $a0, 0x4($a1)
  .L80021258:
    /* 21E58 80021258 8C86004C */  lw         $a2, 0x4C($a0)
    /* 21E5C 8002125C 50C00007 */  beql       $a2, $zero, .L8002127C
    /* 21E60 80021260 8CA40008 */   lw        $a0, 0x8($a1)
    /* 21E64 80021264 8CCF0014 */  lw         $t7, 0x14($a2)
    /* 21E68 80021268 54EF0004 */  bnel       $a3, $t7, .L8002127C
    /* 21E6C 8002126C 8CA40008 */   lw        $a0, 0x8($a1)
    /* 21E70 80021270 03E00008 */  jr         $ra
    /* 21E74 80021274 00801025 */   or        $v0, $a0, $zero
    /* 21E78 80021278 8CA40008 */  lw         $a0, 0x8($a1)
  .L8002127C:
    /* 21E7C 8002127C 8C86004C */  lw         $a2, 0x4C($a0)
    /* 21E80 80021280 50C00007 */  beql       $a2, $zero, .L800212A0
    /* 21E84 80021284 8CA4000C */   lw        $a0, 0xC($a1)
    /* 21E88 80021288 8CD80014 */  lw         $t8, 0x14($a2)
    /* 21E8C 8002128C 54F80004 */  bnel       $a3, $t8, .L800212A0
    /* 21E90 80021290 8CA4000C */   lw        $a0, 0xC($a1)
    /* 21E94 80021294 03E00008 */  jr         $ra
    /* 21E98 80021298 00801025 */   or        $v0, $a0, $zero
    /* 21E9C 8002129C 8CA4000C */  lw         $a0, 0xC($a1)
  .L800212A0:
    /* 21EA0 800212A0 24420004 */  addiu      $v0, $v0, 0x4
    /* 21EA4 800212A4 8C86004C */  lw         $a2, 0x4C($a0)
    /* 21EA8 800212A8 10C00006 */  beqz       $a2, .L800212C4
    /* 21EAC 800212AC 00000000 */   nop
    /* 21EB0 800212B0 8CD90014 */  lw         $t9, 0x14($a2)
    /* 21EB4 800212B4 14F90003 */  bne        $a3, $t9, .L800212C4
    /* 21EB8 800212B8 00000000 */   nop
    /* 21EBC 800212BC 03E00008 */  jr         $ra
    /* 21EC0 800212C0 00801025 */   or        $v0, $a0, $zero
  .L800212C4:
    /* 21EC4 800212C4 1443FFD9 */  bne        $v0, $v1, .L8002122C
    /* 21EC8 800212C8 24A50010 */   addiu     $a1, $a1, 0x10
  .L800212CC:
    /* 21ECC 800212CC 00001025 */  or         $v0, $zero, $zero
    /* 21ED0 800212D0 03E00008 */  jr         $ra
    /* 21ED4 800212D4 00000000 */   nop
endlabel objFindByPlacementId

/* returns the number of objects */
glabel objGetCount
    /* 21ED8 800212D8 3C02800B */  lui        $v0, %hi(D_800B1924)
    /* 21EDC 800212DC 8C421924 */  lw         $v0, %lo(D_800B1924)($v0)
    /* 21EE0 800212E0 03E00008 */  jr         $ra
    /* 21EE4 800212E4 00000000 */   nop
endlabel objGetCount

/* returns 0; no caller */
glabel objReturnZero
    /* 21EE8 800212E8 00001025 */  or         $v0, $zero, $zero
    /* 21EEC 800212EC 03E00008 */  jr         $ra
    /* 21EF0 800212F0 00000000 */   nop
endlabel objReturnZero

/* the n-th sequence number of an object id, or -1; no caller */
glabel objGetSequence
    /* 21EF4 800212F4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 21EF8 800212F8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 21EFC 800212FC 3C0E800B */  lui        $t6, %hi(D_800B190C)
    /* 21F00 80021300 8DCE190C */  lw         $t6, %lo(D_800B190C)($t6)
    /* 21F04 80021304 2406FFFF */  addiu      $a2, $zero, -0x1
    /* 21F08 80021308 3C0F800B */  lui        $t7, %hi(D_800B1908)
    /* 21F0C 8002130C 01C4082A */  slt        $at, $t6, $a0
    /* 21F10 80021310 10200003 */  beqz       $at, .L80021320
    /* 21F14 80021314 00000000 */   nop
    /* 21F18 80021318 1000001D */  b          .L80021390
    /* 21F1C 8002131C 2402FFFF */   addiu     $v0, $zero, -0x1
  .L80021320:
    /* 21F20 80021320 8DEF1908 */  lw         $t7, %lo(D_800B1908)($t7)
    /* 21F24 80021324 0004C040 */  sll        $t8, $a0, 1
    /* 21F28 80021328 01F8C821 */  addu       $t9, $t7, $t8
    /* 21F2C 8002132C 87240000 */  lh         $a0, 0x0($t9)
    /* 21F30 80021330 AFA60018 */  sw         $a2, 0x18($sp)
    /* 21F34 80021334 AFA50024 */  sw         $a1, 0x24($sp)
    /* 21F38 80021338 0C008AA9 */  jal        objDefLoad
    /* 21F3C 8002133C AFA40020 */   sw        $a0, 0x20($sp)
    /* 21F40 80021340 8FA40020 */  lw         $a0, 0x20($sp)
    /* 21F44 80021344 8FA50024 */  lw         $a1, 0x24($sp)
    /* 21F48 80021348 10400010 */  beqz       $v0, .L8002138C
    /* 21F4C 8002134C 8FA60018 */   lw        $a2, 0x18($sp)
    /* 21F50 80021350 8C43001C */  lw         $v1, 0x1C($v0)
    /* 21F54 80021354 1060000A */  beqz       $v1, .L80021380
    /* 21F58 80021358 00000000 */   nop
    /* 21F5C 8002135C 04A00008 */  bltz       $a1, .L80021380
    /* 21F60 80021360 00000000 */   nop
    /* 21F64 80021364 8448007A */  lh         $t0, 0x7A($v0)
    /* 21F68 80021368 00054840 */  sll        $t1, $a1, 1
    /* 21F6C 8002136C 00695021 */  addu       $t2, $v1, $t1
    /* 21F70 80021370 00A8082A */  slt        $at, $a1, $t0
    /* 21F74 80021374 10200002 */  beqz       $at, .L80021380
    /* 21F78 80021378 00000000 */   nop
    /* 21F7C 8002137C 85460000 */  lh         $a2, 0x0($t2)
  .L80021380:
    /* 21F80 80021380 0C008B1A */  jal        objFreeObjdef
    /* 21F84 80021384 AFA60018 */   sw        $a2, 0x18($sp)
    /* 21F88 80021388 8FA60018 */  lw         $a2, 0x18($sp)
  .L8002138C:
    /* 21F8C 8002138C 00C01025 */  or         $v0, $a2, $zero
  .L80021390:
    /* 21F90 80021390 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 21F94 80021394 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 21F98 80021398 03E00008 */  jr         $ra
    /* 21F9C 8002139C 00000000 */   nop
endlabel objGetSequence

/* Address of table n of TABLES.bin, found through TABLES.tab. */
glabel tablesGet
    /* 21FA0 800213A0 04800005 */  bltz       $a0, .L800213B8
    /* 21FA4 800213A4 3C0E800B */   lui       $t6, %hi(D_800B18FC)
    /* 21FA8 800213A8 8DCE18FC */  lw         $t6, %lo(D_800B18FC)($t6)
    /* 21FAC 800213AC 3C0F800B */  lui        $t7, (0x800B0000 >> 16)
    /* 21FB0 800213B0 008E082A */  slt        $at, $a0, $t6
    /* 21FB4 800213B4 14200003 */  bnez       $at, .L800213C4
  .L800213B8:
    /* 21FB8 800213B8 3C02800B */   lui       $v0, %hi(D_800B18F4)
    /* 21FBC 800213BC 03E00008 */  jr         $ra
    /* 21FC0 800213C0 8C4218F4 */   lw        $v0, %lo(D_800B18F4)($v0)
  .L800213C4:
    /* 21FC4 800213C4 8DEF18F8 */  lw         $t7, 0x18F8($t7)
    /* 21FC8 800213C8 0004C080 */  sll        $t8, $a0, 2
    /* 21FCC 800213CC 3C0A800B */  lui        $t2, %hi(D_800B18F4)
    /* 21FD0 800213D0 01F8C821 */  addu       $t9, $t7, $t8
    /* 21FD4 800213D4 8F280000 */  lw         $t0, 0x0($t9)
    /* 21FD8 800213D8 8D4A18F4 */  lw         $t2, %lo(D_800B18F4)($t2)
    /* 21FDC 800213DC 00084880 */  sll        $t1, $t0, 2
    /* 21FE0 800213E0 012A1021 */  addu       $v0, $t1, $t2
    /* 21FE4 800213E4 03E00008 */  jr         $ra
    /* 21FE8 800213E8 00000000 */   nop
endlabel tablesGet

/* Creates an object from a placement record and runs its set-up. */
glabel objSetupObject
    /* 21FEC 800213EC 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 21FF0 800213F0 AFA50034 */  sw         $a1, 0x34($sp)
    /* 21FF4 800213F4 AFA7003C */  sw         $a3, 0x3C($sp)
    /* 21FF8 800213F8 00C03825 */  or         $a3, $a2, $zero
    /* 21FFC 800213FC 00802825 */  or         $a1, $a0, $zero
    /* 22000 80021400 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 22004 80021404 AFA40030 */  sw         $a0, 0x30($sp)
    /* 22008 80021408 AFA60038 */  sw         $a2, 0x38($sp)
    /* 2200C 8002140C 8FAE003C */  lw         $t6, 0x3C($sp)
    /* 22010 80021410 8FAF0040 */  lw         $t7, 0x40($sp)
    /* 22014 80021414 AFA0002C */  sw         $zero, 0x2C($sp)
    /* 22018 80021418 27A4002C */  addiu      $a0, $sp, 0x2C
    /* 2201C 8002141C 8FA60034 */  lw         $a2, 0x34($sp)
    /* 22020 80021420 AFA00018 */  sw         $zero, 0x18($sp)
    /* 22024 80021424 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 22028 80021428 0C0049D7 */  jal        queueSetupObject
    /* 2202C 8002142C AFAF0014 */   sw        $t7, 0x14($sp)
    /* 22030 80021430 8FA4002C */  lw         $a0, 0x2C($sp)
    /* 22034 80021434 0C0086A1 */  jal        objFinishCreate
    /* 22038 80021438 8FA50034 */   lw        $a1, 0x34($sp)
    /* 2203C 8002143C 8FA2002C */  lw         $v0, 0x2C($sp)
    /* 22040 80021440 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 22044 80021444 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 22048 80021448 03E00008 */  jr         $ra
    /* 2204C 8002144C 00000000 */   nop
endlabel objSetupObject

/* Loads the definition, DLL and models of an object and lays out its memory. */
glabel objSetupObjectActual
    /* 22050 80021450 27BDFEB0 */  addiu      $sp, $sp, -0x150
    /* 22054 80021454 AFB10024 */  sw         $s1, 0x24($sp)
    /* 22058 80021458 AFB00020 */  sw         $s0, 0x20($sp)
    /* 2205C 8002145C 00808025 */  or         $s0, $a0, $zero
    /* 22060 80021460 00A08825 */  or         $s1, $a1, $zero
    /* 22064 80021464 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 22068 80021468 AFB20028 */  sw         $s2, 0x28($sp)
    /* 2206C 8002146C AFA60158 */  sw         $a2, 0x158($sp)
    /* 22070 80021470 AFA7015C */  sw         $a3, 0x15C($sp)
    /* 22074 80021474 86050000 */  lh         $a1, 0x0($s0)
    /* 22078 80021478 00002025 */  or         $a0, $zero, $zero
    /* 2207C 8002147C 0C0187E8 */  jal        diSetPhase
    /* 22080 80021480 AFA50130 */   sw        $a1, 0x130($sp)
    /* 22084 80021484 322E0002 */  andi       $t6, $s1, 0x2
    /* 22088 80021488 11C00004 */  beqz       $t6, .L8002149C
    /* 2208C 8002148C 27A40048 */   addiu     $a0, $sp, 0x48
    /* 22090 80021490 8FAF0130 */  lw         $t7, 0x130($sp)
    /* 22094 80021494 10000012 */  b          .L800214E0
    /* 22098 80021498 AFAF0134 */   sw        $t7, 0x134($sp)
  .L8002149C:
    /* 2209C 8002149C 3C18800B */  lui        $t8, %hi(D_800B190C)
    /* 220A0 800214A0 8F18190C */  lw         $t8, %lo(D_800B190C)($t8)
    /* 220A4 800214A4 8FB90130 */  lw         $t9, 0x130($sp)
    /* 220A8 800214A8 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 220AC 800214AC 3C08800B */  lui        $t0, %hi(D_800B1908)
    /* 220B0 800214B0 0319082A */  slt        $at, $t8, $t9
    /* 220B4 800214B4 10200005 */  beqz       $at, .L800214CC
    /* 220B8 800214B8 8FA90130 */   lw        $t1, 0x130($sp)
    /* 220BC 800214BC 0C0187E8 */  jal        diSetPhase
    /* 220C0 800214C0 00002025 */   or        $a0, $zero, $zero
    /* 220C4 800214C4 10000169 */  b          .L80021A6C
    /* 220C8 800214C8 00001025 */   or        $v0, $zero, $zero
  .L800214CC:
    /* 220CC 800214CC 8D081908 */  lw         $t0, %lo(D_800B1908)($t0)
    /* 220D0 800214D0 00095040 */  sll        $t2, $t1, 1
    /* 220D4 800214D4 010A5821 */  addu       $t3, $t0, $t2
    /* 220D8 800214D8 856C0000 */  lh         $t4, 0x0($t3)
    /* 220DC 800214DC AFAC0134 */  sw         $t4, 0x134($sp)
  .L800214E0:
    /* 220E0 800214E0 0C01F3F8 */  jal        bzero
    /* 220E4 800214E4 240500E4 */   addiu     $a1, $zero, 0xE4
    /* 220E8 800214E8 0C008AA9 */  jal        objDefLoad
    /* 220EC 800214EC 8FA40134 */   lw        $a0, 0x134($sp)
    /* 220F0 800214F0 AFA20098 */  sw         $v0, 0x98($sp)
    /* 220F4 800214F4 10400004 */  beqz       $v0, .L80021508
    /* 220F8 800214F8 00409025 */   or        $s2, $v0, $zero
    /* 220FC 800214FC 2401FFFF */  addiu      $at, $zero, -0x1
    /* 22100 80021500 14410003 */  bne        $v0, $at, .L80021510
    /* 22104 80021504 240D0002 */   addiu     $t5, $zero, 0x2
  .L80021508:
    /* 22108 80021508 10000158 */  b          .L80021A6C
    /* 2210C 8002150C 00001025 */   or        $v0, $zero, $zero
  .L80021510:
    /* 22110 80021510 A7AD004E */  sh         $t5, 0x4E($sp)
    /* 22114 80021514 8C430044 */  lw         $v1, 0x44($v0)
    /* 22118 80021518 240F0082 */  addiu      $t7, $zero, 0x82
    /* 2211C 8002151C 32280004 */  andi       $t0, $s1, 0x4
    /* 22120 80021520 306E0080 */  andi       $t6, $v1, 0x80
    /* 22124 80021524 51C00004 */  beql       $t6, $zero, .L80021538
    /* 22128 80021528 0003C340 */   sll       $t8, $v1, 13
    /* 2212C 8002152C A7AF004E */  sh         $t7, 0x4E($sp)
    /* 22130 80021530 8C430044 */  lw         $v1, 0x44($v0)
    /* 22134 80021534 0003C340 */  sll        $t8, $v1, 13
  .L80021538:
    /* 22138 80021538 07010003 */  bgez       $t8, .L80021548
    /* 2213C 8002153C 97B900F8 */   lhu       $t9, 0xF8($sp)
    /* 22140 80021540 37290080 */  ori        $t1, $t9, 0x80
    /* 22144 80021544 A7A900F8 */  sh         $t1, 0xF8($sp)
  .L80021548:
    /* 22148 80021548 11000004 */  beqz       $t0, .L8002155C
    /* 2214C 8002154C 2418FFFF */   addiu     $t8, $zero, -0x1
    /* 22150 80021550 87AA004E */  lh         $t2, 0x4E($sp)
    /* 22154 80021554 354B2000 */  ori        $t3, $t2, 0x2000
    /* 22158 80021558 A7AB004E */  sh         $t3, 0x4E($sp)
  .L8002155C:
    /* 2215C 8002155C C6040008 */  lwc1       $f4, 0x8($s0)
    /* 22160 80021560 8FAC0134 */  lw         $t4, 0x134($sp)
    /* 22164 80021564 8FAD0130 */  lw         $t5, 0x130($sp)
    /* 22168 80021568 E7A40054 */  swc1       $f4, 0x54($sp)
    /* 2216C 8002156C C606000C */  lwc1       $f6, 0xC($s0)
    /* 22170 80021570 8FAE015C */  lw         $t6, 0x15C($sp)
    /* 22174 80021574 8FAF0158 */  lw         $t7, 0x158($sp)
    /* 22178 80021578 E7A60058 */  swc1       $f6, 0x58($sp)
    /* 2217C 8002157C C6080010 */  lwc1       $f8, 0x10($s0)
    /* 22180 80021580 2419FFFF */  addiu      $t9, $zero, -0x1
    /* 22184 80021584 AFB00094 */  sw         $s0, 0x94($sp)
    /* 22188 80021588 A7B800EA */  sh         $t8, 0xEA($sp)
    /* 2218C 8002158C A7B900FC */  sh         $t9, 0xFC($sp)
    /* 22190 80021590 A7AC0090 */  sh         $t4, 0x90($sp)
    /* 22194 80021594 A7AD008E */  sh         $t5, 0x8E($sp)
    /* 22198 80021598 A7AE00FA */  sh         $t6, 0xFA($sp)
    /* 2219C 8002159C A3AF00F4 */  sb         $t7, 0xF4($sp)
    /* 221A0 800215A0 E7A8005C */  swc1       $f8, 0x5C($sp)
    /* 221A4 800215A4 C44A0004 */  lwc1       $f10, 0x4($v0)
    /* 221A8 800215A8 240900FF */  addiu      $t1, $zero, 0xFF
    /* 221AC 800215AC A3A9007E */  sb         $t1, 0x7E($sp)
    /* 221B0 800215B0 AFA00114 */  sw         $zero, 0x114($sp)
    /* 221B4 800215B4 E7AA0050 */  swc1       $f10, 0x50($sp)
    /* 221B8 800215B8 92080006 */  lbu        $t0, 0x6($s0)
    /* 221BC 800215BC 24050006 */  addiu      $a1, $zero, 0x6
    /* 221C0 800215C0 24060001 */  addiu      $a2, $zero, 0x1
    /* 221C4 800215C4 000850C0 */  sll        $t2, $t0, 3
    /* 221C8 800215C8 448A8000 */  mtc1       $t2, $f16
    /* 221CC 800215CC 00000000 */  nop
    /* 221D0 800215D0 468084A0 */  cvt.s.w    $f18, $f16
    /* 221D4 800215D4 E7B20084 */  swc1       $f18, 0x84($sp)
    /* 221D8 800215D8 920B0007 */  lbu        $t3, 0x7($s0)
    /* 221DC 800215DC AFA000B0 */  sw         $zero, 0xB0($sp)
    /* 221E0 800215E0 000B60C0 */  sll        $t4, $t3, 3
    /* 221E4 800215E4 448C2000 */  mtc1       $t4, $f4
    /* 221E8 800215E8 00000000 */  nop
    /* 221EC 800215EC 468021A0 */  cvt.s.w    $f6, $f4
    /* 221F0 800215F0 E7A60088 */  swc1       $f6, 0x88($sp)
    /* 221F4 800215F4 944D0058 */  lhu        $t5, 0x58($v0)
    /* 221F8 800215F8 11A00004 */  beqz       $t5, .L8002160C
    /* 221FC 800215FC 00000000 */   nop
    /* 22200 80021600 0C002F9E */  jal        dllLoadActual
    /* 22204 80021604 96440058 */   lhu       $a0, 0x58($s2)
    /* 22208 80021608 AFA200B0 */  sw         $v0, 0xB0($sp)
  .L8002160C:
    /* 2220C 8002160C 0C008A0A */  jal        objGetModelFlags
    /* 22210 80021610 27A40048 */   addiu     $a0, $sp, 0x48
    /* 22214 80021614 8E430044 */  lw         $v1, 0x44($s2)
    /* 22218 80021618 27A40048 */  addiu      $a0, $sp, 0x48
    /* 2221C 8002161C 02402825 */  or         $a1, $s2, $zero
    /* 22220 80021620 306E0020 */  andi       $t6, $v1, 0x20
    /* 22224 80021624 11C00004 */  beqz       $t6, .L80021638
    /* 22228 80021628 30680001 */   andi      $t0, $v1, 0x1
    /* 2222C 8002162C 2401FFFE */  addiu      $at, $zero, -0x2
    /* 22230 80021630 10000003 */  b          .L80021640
    /* 22234 80021634 00413024 */   and       $a2, $v0, $at
  .L80021638:
    /* 22238 80021638 34460001 */  ori        $a2, $v0, 0x1
    /* 2223C 8002163C AFA60140 */  sw         $a2, 0x140($sp)
  .L80021640:
    /* 22240 80021640 86580048 */  lh         $t8, 0x48($s2)
    /* 22244 80021644 2401FFFD */  addiu      $at, $zero, -0x3
    /* 22248 80021648 34D90002 */  ori        $t9, $a2, 0x2
    /* 2224C 8002164C 13000003 */  beqz       $t8, .L8002165C
    /* 22250 80021650 00C14824 */   and       $t1, $a2, $at
    /* 22254 80021654 10000002 */  b          .L80021660
    /* 22258 80021658 03203025 */   or        $a2, $t9, $zero
  .L8002165C:
    /* 2225C 8002165C 01203025 */  or         $a2, $t1, $zero
  .L80021660:
    /* 22260 80021660 11000002 */  beqz       $t0, .L8002166C
    /* 22264 80021664 34CA0200 */   ori       $t2, $a2, 0x200
    /* 22268 80021668 01403025 */  or         $a2, $t2, $zero
  .L8002166C:
    /* 2226C 8002166C 0C008730 */  jal        objCalcInstanceSize
    /* 22270 80021670 AFA60140 */   sw        $a2, 0x140($sp)
    /* 22274 80021674 AFA20144 */  sw         $v0, 0x144($sp)
    /* 22278 80021678 00402025 */  or         $a0, $v0, $zero
    /* 2227C 8002167C 2405000E */  addiu      $a1, $zero, 0xE
    /* 22280 80021680 0C005AAA */  jal        mmAlloc
    /* 22284 80021684 00003025 */   or        $a2, $zero, $zero
    /* 22288 80021688 14400005 */  bnez       $v0, .L800216A0
    /* 2228C 8002168C 00408825 */   or        $s1, $v0, $zero
    /* 22290 80021690 0C008B1A */  jal        objFreeObjdef
    /* 22294 80021694 8FA40134 */   lw        $a0, 0x134($sp)
    /* 22298 80021698 100000F4 */  b          .L80021A6C
    /* 2229C 8002169C 00001025 */   or        $v0, $zero, $zero
  .L800216A0:
    /* 222A0 800216A0 27A40048 */  addiu      $a0, $sp, 0x48
    /* 222A4 800216A4 02202825 */  or         $a1, $s1, $zero
    /* 222A8 800216A8 0C01F140 */  jal        bcopy
    /* 222AC 800216AC 240600E4 */   addiu     $a2, $zero, 0xE4
    /* 222B0 800216B0 8FA50144 */  lw         $a1, 0x144($sp)
    /* 222B4 800216B4 263000E4 */  addiu      $s0, $s1, 0xE4
    /* 222B8 800216B8 02002025 */  or         $a0, $s0, $zero
    /* 222BC 800216BC 0C01F3F8 */  jal        bzero
    /* 222C0 800216C0 24A5FF1C */   addiu     $a1, $a1, -0xE4
    /* 222C4 800216C4 824B005D */  lb         $t3, 0x5D($s2)
    /* 222C8 800216C8 8FA60140 */  lw         $a2, 0x140($sp)
    /* 222CC 800216CC 00001025 */  or         $v0, $zero, $zero
    /* 222D0 800216D0 AFAB0148 */  sw         $t3, 0x148($sp)
    /* 222D4 800216D4 AE30007C */  sw         $s0, 0x7C($s1)
    /* 222D8 800216D8 30CC0200 */  andi       $t4, $a2, 0x200
    /* 222DC 800216DC 1580003C */  bnez       $t4, .L800217D0
    /* 222E0 800216E0 A3A00043 */   sb        $zero, 0x43($sp)
    /* 222E4 800216E4 30CD0400 */  andi       $t5, $a2, 0x400
    /* 222E8 800216E8 11A0001C */  beqz       $t5, .L8002175C
    /* 222EC 800216EC 8FAF0148 */   lw        $t7, 0x148($sp)
    /* 222F0 800216F0 000612C3 */  sra        $v0, $a2, 11
    /* 222F4 800216F4 304E000F */  andi       $t6, $v0, 0xF
    /* 222F8 800216F8 01CF082A */  slt        $at, $t6, $t7
    /* 222FC 800216FC 50200035 */  beql       $at, $zero, .L800217D4
    /* 22300 80021700 83AD0043 */   lb        $t5, 0x43($sp)
    /* 22304 80021704 8E580008 */  lw         $t8, 0x8($s2)
    /* 22308 80021708 000E8080 */  sll        $s0, $t6, 2
    /* 2230C 8002170C 00C02825 */  or         $a1, $a2, $zero
    /* 22310 80021710 0310C821 */  addu       $t9, $t8, $s0
    /* 22314 80021714 8F240000 */  lw         $a0, 0x0($t9)
    /* 22318 80021718 0C005F57 */  jal        modelLoadActual
    /* 2231C 8002171C 00042023 */   negu      $a0, $a0
    /* 22320 80021720 8E29007C */  lw         $t1, 0x7C($s1)
    /* 22324 80021724 240C0001 */  addiu      $t4, $zero, 0x1
    /* 22328 80021728 01304021 */  addu       $t0, $t1, $s0
    /* 2232C 8002172C AD020000 */  sw         $v0, 0x0($t0)
    /* 22330 80021730 8E2A007C */  lw         $t2, 0x7C($s1)
    /* 22334 80021734 01505821 */  addu       $t3, $t2, $s0
    /* 22338 80021738 8D630000 */  lw         $v1, 0x0($t3)
    /* 2233C 8002173C 14600003 */  bnez       $v1, .L8002174C
    /* 22340 80021740 00602825 */   or        $a1, $v1, $zero
    /* 22344 80021744 10000022 */  b          .L800217D0
    /* 22348 80021748 A3AC0043 */   sb        $t4, 0x43($sp)
  .L8002174C:
    /* 2234C 8002174C 0C00879D */  jal        objInitJointHits
    /* 22350 80021750 C62C0008 */   lwc1      $f12, 0x8($s1)
    /* 22354 80021754 1000001F */  b          .L800217D4
    /* 22358 80021758 83AD0043 */   lb        $t5, 0x43($sp)
  .L8002175C:
    /* 2235C 8002175C 8FAD0148 */  lw         $t5, 0x148($sp)
    /* 22360 80021760 00028080 */  sll        $s0, $v0, 2
    /* 22364 80021764 19A0001A */  blez       $t5, .L800217D0
    /* 22368 80021768 000D7080 */   sll       $t6, $t5, 2
    /* 2236C 8002176C AFAE0034 */  sw         $t6, 0x34($sp)
    /* 22370 80021770 8E4F0008 */  lw         $t7, 0x8($s2)
  .L80021774:
    /* 22374 80021774 8FA50140 */  lw         $a1, 0x140($sp)
    /* 22378 80021778 01F0C021 */  addu       $t8, $t7, $s0
    /* 2237C 8002177C 8F040000 */  lw         $a0, 0x0($t8)
    /* 22380 80021780 0C005F57 */  jal        modelLoadActual
    /* 22384 80021784 00042023 */   negu      $a0, $a0
    /* 22388 80021788 8E39007C */  lw         $t9, 0x7C($s1)
    /* 2238C 8002178C 240B0001 */  addiu      $t3, $zero, 0x1
    /* 22390 80021790 03304821 */  addu       $t1, $t9, $s0
    /* 22394 80021794 AD220000 */  sw         $v0, 0x0($t1)
    /* 22398 80021798 8E28007C */  lw         $t0, 0x7C($s1)
    /* 2239C 8002179C 01105021 */  addu       $t2, $t0, $s0
    /* 223A0 800217A0 8D430000 */  lw         $v1, 0x0($t2)
    /* 223A4 800217A4 14600003 */  bnez       $v1, .L800217B4
    /* 223A8 800217A8 00602825 */   or        $a1, $v1, $zero
    /* 223AC 800217AC 10000003 */  b          .L800217BC
    /* 223B0 800217B0 A3AB0043 */   sb        $t3, 0x43($sp)
  .L800217B4:
    /* 223B4 800217B4 0C00879D */  jal        objInitJointHits
    /* 223B8 800217B8 C62C0008 */   lwc1      $f12, 0x8($s1)
  .L800217BC:
    /* 223BC 800217BC 8FAC0034 */  lw         $t4, 0x34($sp)
    /* 223C0 800217C0 26100004 */  addiu      $s0, $s0, 0x4
    /* 223C4 800217C4 020C082A */  slt        $at, $s0, $t4
    /* 223C8 800217C8 5420FFEA */  bnel       $at, $zero, .L80021774
    /* 223CC 800217CC 8E4F0008 */   lw        $t7, 0x8($s2)
  .L800217D0:
    /* 223D0 800217D0 83AD0043 */  lb         $t5, 0x43($sp)
  .L800217D4:
    /* 223D4 800217D4 11A00008 */  beqz       $t5, .L800217F8
    /* 223D8 800217D8 02202025 */   or        $a0, $s1, $zero
    /* 223DC 800217DC 8FA50148 */  lw         $a1, 0x148($sp)
    /* 223E0 800217E0 0C008880 */  jal        objFreeModels
    /* 223E4 800217E4 8FA60130 */   lw        $a2, 0x130($sp)
    /* 223E8 800217E8 0C008B1A */  jal        objFreeObjdef
    /* 223EC 800217EC 8FA40134 */   lw        $a0, 0x134($sp)
    /* 223F0 800217F0 1000009E */  b          .L80021A6C
    /* 223F4 800217F4 00001025 */   or        $v0, $zero, $zero
  .L800217F8:
    /* 223F8 800217F8 824F005D */  lb         $t7, 0x5D($s2)
    /* 223FC 800217FC 8E2E007C */  lw         $t6, 0x7C($s1)
    /* 22400 80021800 02202025 */  or         $a0, $s1, $zero
    /* 22404 80021804 000FC080 */  sll        $t8, $t7, 2
    /* 22408 80021808 0C0089EB */  jal        objAllocState
    /* 2240C 8002180C 01D82821 */   addu      $a1, $t6, $t8
    /* 22410 80021810 8FB90140 */  lw         $t9, 0x140($sp)
    /* 22414 80021814 00408025 */  or         $s0, $v0, $zero
    /* 22418 80021818 33290040 */  andi       $t1, $t9, 0x40
    /* 2241C 8002181C 51200007 */  beql       $t1, $zero, .L8002183C
    /* 22420 80021820 8FA80140 */   lw        $t0, 0x140($sp)
    /* 22424 80021824 86240046 */  lh         $a0, 0x46($s1)
    /* 22428 80021828 02202825 */  or         $a1, $s1, $zero
    /* 2242C 8002182C 0C008A1A */  jal        objAllocEvents
    /* 22430 80021830 00403025 */   or        $a2, $v0, $zero
    /* 22434 80021834 00408025 */  or         $s0, $v0, $zero
    /* 22438 80021838 8FA80140 */  lw         $t0, 0x140($sp)
  .L8002183C:
    /* 2243C 8002183C 02203025 */  or         $a2, $s1, $zero
    /* 22440 80021840 02003825 */  or         $a3, $s0, $zero
    /* 22444 80021844 310A0100 */  andi       $t2, $t0, 0x100
    /* 22448 80021848 51400007 */  beql       $t2, $zero, .L80021868
    /* 2244C 8002184C 8FAC0140 */   lw        $t4, 0x140($sp)
    /* 22450 80021850 8E2B007C */  lw         $t3, 0x7C($s1)
    /* 22454 80021854 86240046 */  lh         $a0, 0x46($s1)
    /* 22458 80021858 0C008A63 */  jal        objAllocWeaponData
    /* 2245C 8002185C 8D650000 */   lw        $a1, 0x0($t3)
    /* 22460 80021860 00408025 */  or         $s0, $v0, $zero
    /* 22464 80021864 8FAC0140 */  lw         $t4, 0x140($sp)
  .L80021868:
    /* 22468 80021868 318D0002 */  andi       $t5, $t4, 0x2
    /* 2246C 8002186C 11A00009 */  beqz       $t5, .L80021894
    /* 22470 80021870 00000000 */   nop
    /* 22474 80021874 864F0048 */  lh         $t7, 0x48($s2)
    /* 22478 80021878 02202025 */  or         $a0, $s1, $zero
    /* 2247C 8002187C 02002825 */  or         $a1, $s0, $zero
    /* 22480 80021880 11E00004 */  beqz       $t7, .L80021894
    /* 22484 80021884 00000000 */   nop
    /* 22488 80021888 0C013629 */  jal        shadowAlloc
    /* 2248C 8002188C 00003025 */   or        $a2, $zero, $zero
    /* 22490 80021890 00408025 */  or         $s0, $v0, $zero
  .L80021894:
    /* 22494 80021894 0C008854 */  jal        objCalcRadius
    /* 22498 80021898 02202025 */   or        $a0, $s1, $zero
    /* 2249C 8002189C C6280008 */  lwc1       $f8, 0x8($s1)
    /* 224A0 800218A0 02202025 */  or         $a0, $s1, $zero
    /* 224A4 800218A4 46080282 */  mul.s      $f10, $f0, $f8
    /* 224A8 800218A8 E62A00A8 */  swc1       $f10, 0xA8($s1)
    /* 224AC 800218AC 924E008F */  lbu        $t6, 0x8F($s2)
    /* 224B0 800218B0 51C0000D */  beql       $t6, $zero, .L800218E8
    /* 224B4 800218B4 92490072 */   lbu       $t1, 0x72($s2)
    /* 224B8 800218B8 0C00999F */  jal        objAllocHitState
    /* 224BC 800218BC 02002825 */   or        $a1, $s0, $zero
    /* 224C0 800218C0 82580093 */  lb         $t8, 0x93($s2)
    /* 224C4 800218C4 00408025 */  or         $s0, $v0, $zero
    /* 224C8 800218C8 02202025 */  or         $a0, $s1, $zero
    /* 224CC 800218CC 33190008 */  andi       $t9, $t8, 0x8
    /* 224D0 800218D0 53200005 */  beql       $t9, $zero, .L800218E8
    /* 224D4 800218D4 92490072 */   lbu       $t1, 0x72($s2)
    /* 224D8 800218D8 0C009AF6 */  jal        objMoverInit
    /* 224DC 800218DC 00402825 */   or        $a1, $v0, $zero
    /* 224E0 800218E0 00408025 */  or         $s0, $v0, $zero
    /* 224E4 800218E4 92490072 */  lbu        $t1, 0x72($s2)
  .L800218E8:
    /* 224E8 800218E8 5120000A */  beql       $t1, $zero, .L80021914
    /* 224EC 800218EC 924B0071 */   lbu       $t3, 0x71($s2)
    /* 224F0 800218F0 0C005E79 */  jal        mmAlign4
    /* 224F4 800218F4 02002025 */   or        $a0, $s0, $zero
    /* 224F8 800218F8 AE22006C */  sw         $v0, 0x6C($s1)
    /* 224FC 800218FC 92480072 */  lbu        $t0, 0x72($s2)
    /* 22500 80021900 000850C0 */  sll        $t2, $t0, 3
    /* 22504 80021904 01485021 */  addu       $t2, $t2, $t0
    /* 22508 80021908 000A5040 */  sll        $t2, $t2, 1
    /* 2250C 8002190C 004A8021 */  addu       $s0, $v0, $t2
    /* 22510 80021910 924B0071 */  lbu        $t3, 0x71($s2)
  .L80021914:
    /* 22514 80021914 51600008 */  beql       $t3, $zero, .L80021938
    /* 22518 80021918 9243009B */   lbu       $v1, 0x9B($s2)
    /* 2251C 8002191C 0C005E79 */  jal        mmAlign4
    /* 22520 80021920 02002025 */   or        $a0, $s0, $zero
    /* 22524 80021924 AE220070 */  sw         $v0, 0x70($s1)
    /* 22528 80021928 924C0071 */  lbu        $t4, 0x71($s2)
    /* 2252C 8002192C 000C6900 */  sll        $t5, $t4, 4
    /* 22530 80021930 004D8021 */  addu       $s0, $v0, $t5
    /* 22534 80021934 9243009B */  lbu        $v1, 0x9B($s2)
  .L80021938:
    /* 22538 80021938 5060000A */  beql       $v1, $zero, .L80021964
    /* 2253C 8002193C 924E008F */   lbu       $t6, 0x8F($s2)
    /* 22540 80021940 0C005E79 */  jal        mmAlign4
    /* 22544 80021944 02002025 */   or        $a0, $s0, $zero
    /* 22548 80021948 AE220074 */  sw         $v0, 0x74($s1)
    /* 2254C 8002194C 9243009B */  lbu        $v1, 0x9B($s2)
    /* 22550 80021950 00037880 */  sll        $t7, $v1, 2
    /* 22554 80021954 01E37823 */  subu       $t7, $t7, $v1
    /* 22558 80021958 000F78C0 */  sll        $t7, $t7, 3
    /* 2255C 8002195C 004F8021 */  addu       $s0, $v0, $t7
    /* 22560 80021960 924E008F */  lbu        $t6, 0x8F($s2)
  .L80021964:
    /* 22564 80021964 11C0000F */  beqz       $t6, .L800219A4
    /* 22568 80021968 00000000 */   nop
    /* 2256C 8002196C 92580074 */  lbu        $t8, 0x74($s2)
    /* 22570 80021970 1300000C */  beqz       $t8, .L800219A4
    /* 22574 80021974 00000000 */   nop
    /* 22578 80021978 0C005E79 */  jal        mmAlign4
    /* 2257C 8002197C 02002025 */   or        $a0, $s0, $zero
    /* 22580 80021980 8E39007C */  lw         $t9, 0x7C($s1)
    /* 22584 80021984 86240046 */  lh         $a0, 0x46($s1)
    /* 22588 80021988 8E260054 */  lw         $a2, 0x54($s1)
    /* 2258C 8002198C 8F250000 */  lw         $a1, 0x0($t9)
    /* 22590 80021990 AFB10010 */  sw         $s1, 0x10($sp)
    /* 22594 80021994 0C009A88 */  jal        objAllocHitEvents
    /* 22598 80021998 00403825 */   or        $a3, $v0, $zero
    /* 2259C 8002199C 00408025 */  or         $s0, $v0, $zero
    /* 225A0 800219A0 9243009B */  lbu        $v1, 0x9B($s2)
  .L800219A4:
    /* 225A4 800219A4 5060002F */  beql       $v1, $zero, .L80021A64
    /* 225A8 800219A8 8FAE0160 */   lw        $t6, 0x160($sp)
    /* 225AC 800219AC 0C005E79 */  jal        mmAlign4
    /* 225B0 800219B0 02002025 */   or        $a0, $s0, $zero
    /* 225B4 800219B4 AE220078 */  sw         $v0, 0x78($s1)
    /* 225B8 800219B8 9249009B */  lbu        $t1, 0x9B($s2)
    /* 225BC 800219BC 00001025 */  or         $v0, $zero, $zero
    /* 225C0 800219C0 00002025 */  or         $a0, $zero, $zero
    /* 225C4 800219C4 19200026 */  blez       $t1, .L80021A60
    /* 225C8 800219C8 00001825 */   or        $v1, $zero, $zero
    /* 225CC 800219CC 8E480040 */  lw         $t0, 0x40($s2)
  .L800219D0:
    /* 225D0 800219D0 8E2C0078 */  lw         $t4, 0x78($s1)
    /* 225D4 800219D4 24840001 */  addiu      $a0, $a0, 0x1
    /* 225D8 800219D8 01035021 */  addu       $t2, $t0, $v1
    /* 225DC 800219DC 914B0010 */  lbu        $t3, 0x10($t2)
    /* 225E0 800219E0 01826821 */  addu       $t5, $t4, $v0
    /* 225E4 800219E4 A1AB0004 */  sb         $t3, 0x4($t5)
    /* 225E8 800219E8 8E4F0040 */  lw         $t7, 0x40($s2)
    /* 225EC 800219EC 8E390078 */  lw         $t9, 0x78($s1)
    /* 225F0 800219F0 01E37021 */  addu       $t6, $t7, $v1
    /* 225F4 800219F4 91D8000C */  lbu        $t8, 0xC($t6)
    /* 225F8 800219F8 03224821 */  addu       $t1, $t9, $v0
    /* 225FC 800219FC A1380000 */  sb         $t8, 0x0($t1)
    /* 22600 80021A00 8E480040 */  lw         $t0, 0x40($s2)
    /* 22604 80021A04 8E2B0078 */  lw         $t3, 0x78($s1)
    /* 22608 80021A08 01035021 */  addu       $t2, $t0, $v1
    /* 2260C 80021A0C 914C000F */  lbu        $t4, 0xF($t2)
    /* 22610 80021A10 01626821 */  addu       $t5, $t3, $v0
    /* 22614 80021A14 A1AC0003 */  sb         $t4, 0x3($t5)
    /* 22618 80021A18 8E4F0040 */  lw         $t7, 0x40($s2)
    /* 2261C 80021A1C 8E380078 */  lw         $t8, 0x78($s1)
    /* 22620 80021A20 01E37021 */  addu       $t6, $t7, $v1
    /* 22624 80021A24 91D9000D */  lbu        $t9, 0xD($t6)
    /* 22628 80021A28 03024821 */  addu       $t1, $t8, $v0
    /* 2262C 80021A2C A1390001 */  sb         $t9, 0x1($t1)
    /* 22630 80021A30 8E480040 */  lw         $t0, 0x40($s2)
    /* 22634 80021A34 8E2C0078 */  lw         $t4, 0x78($s1)
    /* 22638 80021A38 01035021 */  addu       $t2, $t0, $v1
    /* 2263C 80021A3C 914B000E */  lbu        $t3, 0xE($t2)
    /* 22640 80021A40 01826821 */  addu       $t5, $t4, $v0
    /* 22644 80021A44 24420005 */  addiu      $v0, $v0, 0x5
    /* 22648 80021A48 A1AB0002 */  sb         $t3, 0x2($t5)
    /* 2264C 80021A4C 924F009B */  lbu        $t7, 0x9B($s2)
    /* 22650 80021A50 24630018 */  addiu      $v1, $v1, 0x18
    /* 22654 80021A54 008F082A */  slt        $at, $a0, $t7
    /* 22658 80021A58 5420FFDD */  bnel       $at, $zero, .L800219D0
    /* 2265C 80021A5C 8E480040 */   lw        $t0, 0x40($s2)
  .L80021A60:
    /* 22660 80021A60 8FAE0160 */  lw         $t6, 0x160($sp)
  .L80021A64:
    /* 22664 80021A64 02201025 */  or         $v0, $s1, $zero
    /* 22668 80021A68 AE2E0030 */  sw         $t6, 0x30($s1)
  .L80021A6C:
    /* 2266C 80021A6C 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 22670 80021A70 8FB00020 */  lw         $s0, 0x20($sp)
    /* 22674 80021A74 8FB10024 */  lw         $s1, 0x24($sp)
    /* 22678 80021A78 8FB20028 */  lw         $s2, 0x28($sp)
    /* 2267C 80021A7C 03E00008 */  jr         $ra
    /* 22680 80021A80 27BD0150 */   addiu     $sp, $sp, 0x150
endlabel objSetupObjectActual

/* Second half of objSetupObject: runs the object's setup and adds it to the lists. */
glabel objFinishCreate
    /* 22684 80021A84 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 22688 80021A88 AFB00028 */  sw         $s0, 0x28($sp)
    /* 2268C 80021A8C 00808025 */  or         $s0, $a0, $zero
    /* 22690 80021A90 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 22694 80021A94 AFA50034 */  sw         $a1, 0x34($sp)
    /* 22698 80021A98 8E020030 */  lw         $v0, 0x30($s0)
    /* 2269C 80021A9C 50400010 */  beql       $v0, $zero, .L80021AE0
    /* 226A0 80021AA0 C600000C */   lwc1      $f0, 0xC($s0)
    /* 226A4 80021AA4 C60C000C */  lwc1       $f12, 0xC($s0)
    /* 226A8 80021AA8 C60E0010 */  lwc1       $f14, 0x10($s0)
    /* 226AC 80021AAC 8E060014 */  lw         $a2, 0x14($s0)
    /* 226B0 80021AB0 260E001C */  addiu      $t6, $s0, 0x1C
    /* 226B4 80021AB4 260F0020 */  addiu      $t7, $s0, 0x20
    /* 226B8 80021AB8 AFAF0014 */  sw         $t7, 0x14($sp)
    /* 226BC 80021ABC AFAE0010 */  sw         $t6, 0x10($sp)
    /* 226C0 80021AC0 AFA20018 */  sw         $v0, 0x18($sp)
    /* 226C4 80021AC4 0C001140 */  jal        carrierToWorld
    /* 226C8 80021AC8 26070018 */   addiu     $a3, $s0, 0x18
    /* 226CC 80021ACC C600000C */  lwc1       $f0, 0xC($s0)
    /* 226D0 80021AD0 C6020010 */  lwc1       $f2, 0x10($s0)
    /* 226D4 80021AD4 10000007 */  b          .L80021AF4
    /* 226D8 80021AD8 C60C0014 */   lwc1      $f12, 0x14($s0)
    /* 226DC 80021ADC C600000C */  lwc1       $f0, 0xC($s0)
  .L80021AE0:
    /* 226E0 80021AE0 C6020010 */  lwc1       $f2, 0x10($s0)
    /* 226E4 80021AE4 C60C0014 */  lwc1       $f12, 0x14($s0)
    /* 226E8 80021AE8 E6000018 */  swc1       $f0, 0x18($s0)
    /* 226EC 80021AEC E602001C */  swc1       $f2, 0x1C($s0)
    /* 226F0 80021AF0 E60C0020 */  swc1       $f12, 0x20($s0)
  .L80021AF4:
    /* 226F4 80021AF4 C6040018 */  lwc1       $f4, 0x18($s0)
    /* 226F8 80021AF8 C606001C */  lwc1       $f6, 0x1C($s0)
    /* 226FC 80021AFC C6080020 */  lwc1       $f8, 0x20($s0)
    /* 22700 80021B00 E6000080 */  swc1       $f0, 0x80($s0)
    /* 22704 80021B04 E6020084 */  swc1       $f2, 0x84($s0)
    /* 22708 80021B08 E60C0088 */  swc1       $f12, 0x88($s0)
    /* 2270C 80021B0C 02002025 */  or         $a0, $s0, $zero
    /* 22710 80021B10 8E05004C */  lw         $a1, 0x4C($s0)
    /* 22714 80021B14 00003025 */  or         $a2, $zero, $zero
    /* 22718 80021B18 E604008C */  swc1       $f4, 0x8C($s0)
    /* 2271C 80021B1C E6060090 */  swc1       $f6, 0x90($s0)
    /* 22720 80021B20 0C008953 */  jal        objRunSetup
    /* 22724 80021B24 E6080094 */   swc1      $f8, 0x94($s0)
    /* 22728 80021B28 8E020054 */  lw         $v0, 0x54($s0)
    /* 2272C 80021B2C 50400013 */  beql       $v0, $zero, .L80021B7C
    /* 22730 80021B30 8E0B0050 */   lw        $t3, 0x50($s0)
    /* 22734 80021B34 C60A000C */  lwc1       $f10, 0xC($s0)
    /* 22738 80021B38 E44A0010 */  swc1       $f10, 0x10($v0)
    /* 2273C 80021B3C 8E180054 */  lw         $t8, 0x54($s0)
    /* 22740 80021B40 C6100010 */  lwc1       $f16, 0x10($s0)
    /* 22744 80021B44 E7100014 */  swc1       $f16, 0x14($t8)
    /* 22748 80021B48 8E190054 */  lw         $t9, 0x54($s0)
    /* 2274C 80021B4C C6120014 */  lwc1       $f18, 0x14($s0)
    /* 22750 80021B50 E7320018 */  swc1       $f18, 0x18($t9)
    /* 22754 80021B54 8E080054 */  lw         $t0, 0x54($s0)
    /* 22758 80021B58 C604000C */  lwc1       $f4, 0xC($s0)
    /* 2275C 80021B5C E5040020 */  swc1       $f4, 0x20($t0)
    /* 22760 80021B60 8E090054 */  lw         $t1, 0x54($s0)
    /* 22764 80021B64 C6060010 */  lwc1       $f6, 0x10($s0)
    /* 22768 80021B68 E5260024 */  swc1       $f6, 0x24($t1)
    /* 2276C 80021B6C 8E0A0054 */  lw         $t2, 0x54($s0)
    /* 22770 80021B70 C6080014 */  lwc1       $f8, 0x14($s0)
    /* 22774 80021B74 E5480028 */  swc1       $f8, 0x28($t2)
    /* 22778 80021B78 8E0B0050 */  lw         $t3, 0x50($s0)
  .L80021B7C:
    /* 2277C 80021B7C 856400A0 */  lh         $a0, 0xA0($t3)
    /* 22780 80021B80 04820004 */  bltzl      $a0, .L80021B94
    /* 22784 80021B84 00002025 */   or        $a0, $zero, $zero
    /* 22788 80021B88 0C0118C8 */  jal        mapOpenForObject
    /* 2278C 80021B8C 02002825 */   or        $a1, $s0, $zero
    /* 22790 80021B90 00002025 */  or         $a0, $zero, $zero
  .L80021B94:
    /* 22794 80021B94 0C0187E8 */  jal        diSetPhase
    /* 22798 80021B98 2405FFFF */   addiu     $a1, $zero, -0x1
    /* 2279C 80021B9C 8E0C0050 */  lw         $t4, 0x50($s0)
    /* 227A0 80021BA0 02002025 */  or         $a0, $s0, $zero
    /* 227A4 80021BA4 8D8D0044 */  lw         $t5, 0x44($t4)
    /* 227A8 80021BA8 31AE0040 */  andi       $t6, $t5, 0x40
    /* 227AC 80021BAC 51C0000D */  beql       $t6, $zero, .L80021BE4
    /* 227B0 80021BB0 821800AE */   lb        $t8, 0xAE($s0)
    /* 227B4 80021BB4 0C00C3BC */  jal        objAddObjectType
    /* 227B8 80021BB8 24050007 */   addiu     $a1, $zero, 0x7
    /* 227BC 80021BBC 820F00AE */  lb         $t7, 0xAE($s0)
    /* 227C0 80021BC0 2401005A */  addiu      $at, $zero, 0x5A
    /* 227C4 80021BC4 02002025 */  or         $a0, $s0, $zero
    /* 227C8 80021BC8 51E1000C */  beql       $t7, $at, .L80021BFC
    /* 227CC 80021BCC 8FB90034 */   lw        $t9, 0x34($sp)
    /* 227D0 80021BD0 0C008E80 */  jal        objSetOrder
    /* 227D4 80021BD4 2405005A */   addiu     $a1, $zero, 0x5A
    /* 227D8 80021BD8 10000008 */  b          .L80021BFC
    /* 227DC 80021BDC 8FB90034 */   lw        $t9, 0x34($sp)
    /* 227E0 80021BE0 821800AE */  lb         $t8, 0xAE($s0)
  .L80021BE4:
    /* 227E4 80021BE4 02002025 */  or         $a0, $s0, $zero
    /* 227E8 80021BE8 57000004 */  bnel       $t8, $zero, .L80021BFC
    /* 227EC 80021BEC 8FB90034 */   lw        $t9, 0x34($sp)
    /* 227F0 80021BF0 0C008E80 */  jal        objSetOrder
    /* 227F4 80021BF4 24050050 */   addiu     $a1, $zero, 0x50
    /* 227F8 80021BF8 8FB90034 */  lw         $t9, 0x34($sp)
  .L80021BFC:
    /* 227FC 80021BFC 3C02800B */  lui        $v0, %hi(D_800B1924)
    /* 22800 80021C00 33280001 */  andi       $t0, $t9, 0x1
    /* 22804 80021C04 51000011 */  beql       $t0, $zero, .L80021C4C
    /* 22808 80021C08 8E020050 */   lw        $v0, 0x50($s0)
    /* 2280C 80021C0C 960900B0 */  lhu        $t1, 0xB0($s0)
    /* 22810 80021C10 24421924 */  addiu      $v0, $v0, %lo(D_800B1924)
    /* 22814 80021C14 3C0B800B */  lui        $t3, %hi(D_800B1920)
    /* 22818 80021C18 352A0010 */  ori        $t2, $t1, 0x10
    /* 2281C 80021C1C A60A00B0 */  sh         $t2, 0xB0($s0)
    /* 22820 80021C20 8C4C0000 */  lw         $t4, 0x0($v0)
    /* 22824 80021C24 8D6B1920 */  lw         $t3, %lo(D_800B1920)($t3)
    /* 22828 80021C28 02002025 */  or         $a0, $s0, $zero
    /* 2282C 80021C2C 000C6880 */  sll        $t5, $t4, 2
    /* 22830 80021C30 016D7021 */  addu       $t6, $t3, $t5
    /* 22834 80021C34 ADD00000 */  sw         $s0, 0x0($t6)
    /* 22838 80021C38 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 2283C 80021C3C 25F80001 */  addiu      $t8, $t7, 0x1
    /* 22840 80021C40 0C0088AB */  jal        objListInsert
    /* 22844 80021C44 AC580000 */   sw        $t8, 0x0($v0)
    /* 22848 80021C48 8E020050 */  lw         $v0, 0x50($s0)
  .L80021C4C:
    /* 2284C 80021C4C 02002025 */  or         $a0, $s0, $zero
    /* 22850 80021C50 8059005E */  lb         $t9, 0x5E($v0)
    /* 22854 80021C54 5B200005 */  blezl      $t9, .L80021C6C
    /* 22858 80021C58 8C430044 */   lw        $v1, 0x44($v0)
    /* 2285C 80021C5C 0C00C3BC */  jal        objAddObjectType
    /* 22860 80021C60 24050009 */   addiu     $a1, $zero, 0x9
    /* 22864 80021C64 8E020050 */  lw         $v0, 0x50($s0)
    /* 22868 80021C68 8C430044 */  lw         $v1, 0x44($v0)
  .L80021C6C:
    /* 2286C 80021C6C 30680001 */  andi       $t0, $v1, 0x1
    /* 22870 80021C70 51000006 */  beql       $t0, $zero, .L80021C8C
    /* 22874 80021C74 306A0010 */   andi      $t2, $v1, 0x10
    /* 22878 80021C78 0C008364 */  jal        objMarkUnsorted
    /* 2287C 80021C7C 00000000 */   nop
    /* 22880 80021C80 8E090050 */  lw         $t1, 0x50($s0)
    /* 22884 80021C84 8D230044 */  lw         $v1, 0x44($t1)
    /* 22888 80021C88 306A0010 */  andi       $t2, $v1, 0x10
  .L80021C8C:
    /* 2288C 80021C8C 11400003 */  beqz       $t2, .L80021C9C
    /* 22890 80021C90 02002025 */   or        $a0, $s0, $zero
    /* 22894 80021C94 0C00C3BC */  jal        objAddObjectType
    /* 22898 80021C98 24050038 */   addiu     $a1, $zero, 0x38
  .L80021C9C:
    /* 2289C 80021C9C 3C04800A */  lui        $a0, %hi(D_80099600)
    /* 228A0 80021CA0 24849600 */  addiu      $a0, $a0, %lo(D_80099600)
    /* 228A4 80021CA4 0C018C4B */  jal        diRecordStep
    /* 228A8 80021CA8 24050477 */   addiu     $a1, $zero, 0x477
    /* 228AC 80021CAC 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 228B0 80021CB0 8FB00028 */  lw         $s0, 0x28($sp)
    /* 228B4 80021CB4 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 228B8 80021CB8 03E00008 */  jr         $ra
    /* 228BC 80021CBC 00000000 */   nop
endlabel objFinishCreate

glabel objCalcInstanceSize
    /* 228C0 80021CC0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 228C4 80021CC4 AFB10018 */  sw         $s1, 0x18($sp)
    /* 228C8 80021CC8 00A08825 */  or         $s1, $a1, $zero
    /* 228CC 80021CCC AFBF001C */  sw         $ra, 0x1C($sp)
    /* 228D0 80021CD0 AFB00014 */  sw         $s0, 0x14($sp)
    /* 228D4 80021CD4 AFA60028 */  sw         $a2, 0x28($sp)
    /* 228D8 80021CD8 8230005D */  lb         $s0, 0x5D($s1)
    /* 228DC 80021CDC 8C820068 */  lw         $v0, 0x68($a0)
    /* 228E0 80021CE0 00107080 */  sll        $t6, $s0, 2
    /* 228E4 80021CE4 10400007 */  beqz       $v0, .L80021D04
    /* 228E8 80021CE8 25D000E4 */   addiu     $s0, $t6, 0xE4
    /* 228EC 80021CEC 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 228F0 80021CF0 02002825 */  or         $a1, $s0, $zero
    /* 228F4 80021CF4 8DF9001C */  lw         $t9, 0x1C($t7)
    /* 228F8 80021CF8 0320F809 */  jalr       $t9
    /* 228FC 80021CFC 00000000 */   nop
    /* 22900 80021D00 02028021 */  addu       $s0, $s0, $v0
  .L80021D04:
    /* 22904 80021D04 8FB80028 */  lw         $t8, 0x28($sp)
    /* 22908 80021D08 33080040 */  andi       $t0, $t8, 0x40
    /* 2290C 80021D0C 51000007 */  beql       $t0, $zero, .L80021D2C
    /* 22910 80021D10 8FA90028 */   lw        $t1, 0x28($sp)
    /* 22914 80021D14 0C005E79 */  jal        mmAlign4
    /* 22918 80021D18 02002025 */   or        $a0, $s0, $zero
    /* 2291C 80021D1C 0C005E71 */  jal        mmAlign8
    /* 22920 80021D20 24440008 */   addiu     $a0, $v0, 0x8
    /* 22924 80021D24 24500050 */  addiu      $s0, $v0, 0x50
    /* 22928 80021D28 8FA90028 */  lw         $t1, 0x28($sp)
  .L80021D2C:
    /* 2292C 80021D2C 312A0100 */  andi       $t2, $t1, 0x100
    /* 22930 80021D30 51400007 */  beql       $t2, $zero, .L80021D50
    /* 22934 80021D34 8FAB0028 */   lw        $t3, 0x28($sp)
    /* 22938 80021D38 0C005E79 */  jal        mmAlign4
    /* 2293C 80021D3C 02002025 */   or        $a0, $s0, $zero
    /* 22940 80021D40 0C005E71 */  jal        mmAlign8
    /* 22944 80021D44 24440008 */   addiu     $a0, $v0, 0x8
    /* 22948 80021D48 24500400 */  addiu      $s0, $v0, 0x400
    /* 2294C 80021D4C 8FAB0028 */  lw         $t3, 0x28($sp)
  .L80021D50:
    /* 22950 80021D50 316C0002 */  andi       $t4, $t3, 0x2
    /* 22954 80021D54 51800008 */  beql       $t4, $zero, .L80021D78
    /* 22958 80021D58 922E008F */   lbu       $t6, 0x8F($s1)
    /* 2295C 80021D5C 862D0048 */  lh         $t5, 0x48($s1)
    /* 22960 80021D60 51A00005 */  beql       $t5, $zero, .L80021D78
    /* 22964 80021D64 922E008F */   lbu       $t6, 0x8F($s1)
    /* 22968 80021D68 0C005E79 */  jal        mmAlign4
    /* 2296C 80021D6C 02002025 */   or        $a0, $s0, $zero
    /* 22970 80021D70 24500044 */  addiu      $s0, $v0, 0x44
    /* 22974 80021D74 922E008F */  lbu        $t6, 0x8F($s1)
  .L80021D78:
    /* 22978 80021D78 51C0000B */  beql       $t6, $zero, .L80021DA8
    /* 2297C 80021D7C 92380072 */   lbu       $t8, 0x72($s1)
    /* 22980 80021D80 0C005E79 */  jal        mmAlign4
    /* 22984 80021D84 02002025 */   or        $a0, $s0, $zero
    /* 22988 80021D88 822F0093 */  lb         $t7, 0x93($s1)
    /* 2298C 80021D8C 244300A4 */  addiu      $v1, $v0, 0xA4
    /* 22990 80021D90 00608025 */  or         $s0, $v1, $zero
    /* 22994 80021D94 31F90008 */  andi       $t9, $t7, 0x8
    /* 22998 80021D98 53200003 */  beql       $t9, $zero, .L80021DA8
    /* 2299C 80021D9C 92380072 */   lbu       $t8, 0x72($s1)
    /* 229A0 80021DA0 24700110 */  addiu      $s0, $v1, 0x110
    /* 229A4 80021DA4 92380072 */  lbu        $t8, 0x72($s1)
  .L80021DA8:
    /* 229A8 80021DA8 53000009 */  beql       $t8, $zero, .L80021DD0
    /* 229AC 80021DAC 922A0071 */   lbu       $t2, 0x71($s1)
    /* 229B0 80021DB0 0C005E79 */  jal        mmAlign4
    /* 229B4 80021DB4 02002025 */   or        $a0, $s0, $zero
    /* 229B8 80021DB8 92280072 */  lbu        $t0, 0x72($s1)
    /* 229BC 80021DBC 000848C0 */  sll        $t1, $t0, 3
    /* 229C0 80021DC0 01284821 */  addu       $t1, $t1, $t0
    /* 229C4 80021DC4 00094840 */  sll        $t1, $t1, 1
    /* 229C8 80021DC8 00498021 */  addu       $s0, $v0, $t1
    /* 229CC 80021DCC 922A0071 */  lbu        $t2, 0x71($s1)
  .L80021DD0:
    /* 229D0 80021DD0 51400007 */  beql       $t2, $zero, .L80021DF0
    /* 229D4 80021DD4 9223009B */   lbu       $v1, 0x9B($s1)
    /* 229D8 80021DD8 0C005E79 */  jal        mmAlign4
    /* 229DC 80021DDC 02002025 */   or        $a0, $s0, $zero
    /* 229E0 80021DE0 922B0071 */  lbu        $t3, 0x71($s1)
    /* 229E4 80021DE4 000B6100 */  sll        $t4, $t3, 4
    /* 229E8 80021DE8 004C8021 */  addu       $s0, $v0, $t4
    /* 229EC 80021DEC 9223009B */  lbu        $v1, 0x9B($s1)
  .L80021DF0:
    /* 229F0 80021DF0 50600009 */  beql       $v1, $zero, .L80021E18
    /* 229F4 80021DF4 922E008F */   lbu       $t6, 0x8F($s1)
    /* 229F8 80021DF8 0C005E79 */  jal        mmAlign4
    /* 229FC 80021DFC 02002025 */   or        $a0, $s0, $zero
    /* 22A00 80021E00 9223009B */  lbu        $v1, 0x9B($s1)
    /* 22A04 80021E04 00036880 */  sll        $t5, $v1, 2
    /* 22A08 80021E08 01A36823 */  subu       $t5, $t5, $v1
    /* 22A0C 80021E0C 000D68C0 */  sll        $t5, $t5, 3
    /* 22A10 80021E10 004D8021 */  addu       $s0, $v0, $t5
    /* 22A14 80021E14 922E008F */  lbu        $t6, 0x8F($s1)
  .L80021E18:
    /* 22A18 80021E18 11C00008 */  beqz       $t6, .L80021E3C
    /* 22A1C 80021E1C 00000000 */   nop
    /* 22A20 80021E20 922F0074 */  lbu        $t7, 0x74($s1)
    /* 22A24 80021E24 11E00005 */  beqz       $t7, .L80021E3C
    /* 22A28 80021E28 00000000 */   nop
    /* 22A2C 80021E2C 0C005E71 */  jal        mmAlign8
    /* 22A30 80021E30 02002025 */   or        $a0, $s0, $zero
    /* 22A34 80021E34 2450012C */  addiu      $s0, $v0, 0x12C
    /* 22A38 80021E38 9223009B */  lbu        $v1, 0x9B($s1)
  .L80021E3C:
    /* 22A3C 80021E3C 50600008 */  beql       $v1, $zero, .L80021E60
    /* 22A40 80021E40 02001025 */   or        $v0, $s0, $zero
    /* 22A44 80021E44 0C005E79 */  jal        mmAlign4
    /* 22A48 80021E48 02002025 */   or        $a0, $s0, $zero
    /* 22A4C 80021E4C 9239009B */  lbu        $t9, 0x9B($s1)
    /* 22A50 80021E50 0019C080 */  sll        $t8, $t9, 2
    /* 22A54 80021E54 0319C021 */  addu       $t8, $t8, $t9
    /* 22A58 80021E58 00588021 */  addu       $s0, $v0, $t8
    /* 22A5C 80021E5C 02001025 */  or         $v0, $s0, $zero
  .L80021E60:
    /* 22A60 80021E60 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 22A64 80021E64 8FB00014 */  lw         $s0, 0x14($sp)
    /* 22A68 80021E68 8FB10018 */  lw         $s1, 0x18($sp)
    /* 22A6C 80021E6C 03E00008 */  jr         $ra
    /* 22A70 80021E70 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel objCalcInstanceSize

/* Fills in the radius and length tables of the joints used for hits. */
glabel objInitJointHits
    /* 22A74 80021E74 27BDFD00 */  addiu      $sp, $sp, -0x300
    /* 22A78 80021E78 F7B60020 */  sdc1       $f22, 0x20($sp)
    /* 22A7C 80021E7C 46006586 */  mov.s      $f22, $f12
    /* 22A80 80021E80 AFBF0064 */  sw         $ra, 0x64($sp)
    /* 22A84 80021E84 AFBE0060 */  sw         $fp, 0x60($sp)
    /* 22A88 80021E88 AFB7005C */  sw         $s7, 0x5C($sp)
    /* 22A8C 80021E8C AFB60058 */  sw         $s6, 0x58($sp)
    /* 22A90 80021E90 AFB50054 */  sw         $s5, 0x54($sp)
    /* 22A94 80021E94 AFB40050 */  sw         $s4, 0x50($sp)
    /* 22A98 80021E98 AFB3004C */  sw         $s3, 0x4C($sp)
    /* 22A9C 80021E9C AFB20048 */  sw         $s2, 0x48($sp)
    /* 22AA0 80021EA0 AFB10044 */  sw         $s1, 0x44($sp)
    /* 22AA4 80021EA4 AFB00040 */  sw         $s0, 0x40($sp)
    /* 22AA8 80021EA8 F7BC0038 */  sdc1       $f28, 0x38($sp)
    /* 22AAC 80021EAC F7BA0030 */  sdc1       $f26, 0x30($sp)
    /* 22AB0 80021EB0 F7B80028 */  sdc1       $f24, 0x28($sp)
    /* 22AB4 80021EB4 F7B40018 */  sdc1       $f20, 0x18($sp)
    /* 22AB8 80021EB8 8CA20000 */  lw         $v0, 0x0($a1)
    /* 22ABC 80021EBC 904E006F */  lbu        $t6, 0x6F($v0)
    /* 22AC0 80021EC0 0040A825 */  or         $s5, $v0, $zero
    /* 22AC4 80021EC4 51C00092 */  beql       $t6, $zero, .L80022110
    /* 22AC8 80021EC8 8FBF0064 */   lw        $ra, 0x64($sp)
    /* 22ACC 80021ECC 8C430050 */  lw         $v1, 0x50($v0)
    /* 22AD0 80021ED0 5060008F */  beql       $v1, $zero, .L80022110
    /* 22AD4 80021ED4 8FBF0064 */   lw        $ra, 0x64($sp)
    /* 22AD8 80021ED8 8CA20014 */  lw         $v0, 0x14($a1)
    /* 22ADC 80021EDC 5040008C */  beql       $v0, $zero, .L80022110
    /* 22AE0 80021EE0 8FBF0064 */   lw        $ra, 0x64($sp)
    /* 22AE4 80021EE4 C4640000 */  lwc1       $f4, 0x0($v1)
    /* 22AE8 80021EE8 8C4F0004 */  lw         $t7, 0x4($v0)
    /* 22AEC 80021EEC 4480A000 */  mtc1       $zero, $f20
    /* 22AF0 80021EF0 46162182 */  mul.s      $f6, $f4, $f22
    /* 22AF4 80021EF4 00408825 */  or         $s1, $v0, $zero
    /* 22AF8 80021EF8 24100004 */  addiu      $s0, $zero, 0x4
    /* 22AFC 80021EFC 24730004 */  addiu      $s3, $v1, 0x4
    /* 22B00 80021F00 24120010 */  addiu      $s2, $zero, 0x10
    /* 22B04 80021F04 27B40098 */  addiu      $s4, $sp, 0x98
    /* 22B08 80021F08 E5E60000 */  swc1       $f6, 0x0($t7)
    /* 22B0C 80021F0C 8C440004 */  lw         $a0, 0x4($v0)
    /* 22B10 80021F10 C4800000 */  lwc1       $f0, 0x0($a0)
    /* 22B14 80021F14 4600A032 */  c.eq.s     $f20, $f0
    /* 22B18 80021F18 00000000 */  nop
    /* 22B1C 80021F1C 45000006 */  bc1f       .L80021F38
    /* 22B20 80021F20 00000000 */   nop
    /* 22B24 80021F24 C4680004 */  lwc1       $f8, 0x4($v1)
    /* 22B28 80021F28 46164282 */  mul.s      $f10, $f8, $f22
    /* 22B2C 80021F2C E48A0000 */  swc1       $f10, 0x0($a0)
    /* 22B30 80021F30 8C580004 */  lw         $t8, 0x4($v0)
    /* 22B34 80021F34 C7000000 */  lwc1       $f0, 0x0($t8)
  .L80021F38:
    /* 22B38 80021F38 46000402 */  mul.s      $f16, $f0, $f0
    /* 22B3C 80021F3C 8E390008 */  lw         $t9, 0x8($s1)
    /* 22B40 80021F40 3C01800A */  lui        $at, %hi(D_800997FC)
    /* 22B44 80021F44 C43C97FC */  lwc1       $f28, %lo(D_800997FC)($at)
    /* 22B48 80021F48 44802000 */  mtc1       $zero, $f4
    /* 22B4C 80021F4C 24160001 */  addiu      $s6, $zero, 0x1
    /* 22B50 80021F50 E7300000 */  swc1       $f16, 0x0($t9)
    /* 22B54 80021F54 8E28000C */  lw         $t0, 0xC($s1)
    /* 22B58 80021F58 E51C0000 */  swc1       $f28, 0x0($t0)
    /* 22B5C 80021F5C 8E290004 */  lw         $t1, 0x4($s1)
    /* 22B60 80021F60 8E2A0010 */  lw         $t2, 0x10($s1)
    /* 22B64 80021F64 C5320000 */  lwc1       $f18, 0x0($t1)
    /* 22B68 80021F68 E5520000 */  swc1       $f18, 0x0($t2)
    /* 22B6C 80021F6C E7A40094 */  swc1       $f4, 0x94($sp)
    /* 22B70 80021F70 8CAB0000 */  lw         $t3, 0x0($a1)
    /* 22B74 80021F74 916C006F */  lbu        $t4, 0x6F($t3)
    /* 22B78 80021F78 29810002 */  slti       $at, $t4, 0x2
    /* 22B7C 80021F7C 14200063 */  bnez       $at, .L8002210C
    /* 22B80 80021F80 3C01C2C8 */   lui       $at, (0xC2C80000 >> 16)
    /* 22B84 80021F84 4481D000 */  mtc1       $at, $f26
    /* 22B88 80021F88 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 22B8C 80021F8C 4481C000 */  mtc1       $at, $f24
    /* 22B90 80021F90 27BE0094 */  addiu      $fp, $sp, 0x94
  .L80021F94:
    /* 22B94 80021F94 C6660000 */  lwc1       $f6, 0x0($s3)
    /* 22B98 80021F98 8E2D0004 */  lw         $t5, 0x4($s1)
    /* 22B9C 80021F9C 46163202 */  mul.s      $f8, $f6, $f22
    /* 22BA0 80021FA0 01B07021 */  addu       $t6, $t5, $s0
    /* 22BA4 80021FA4 E5C80000 */  swc1       $f8, 0x0($t6)
    /* 22BA8 80021FA8 8E2F0004 */  lw         $t7, 0x4($s1)
    /* 22BAC 80021FAC 8E390008 */  lw         $t9, 0x8($s1)
    /* 22BB0 80021FB0 01F0C021 */  addu       $t8, $t7, $s0
    /* 22BB4 80021FB4 C7000000 */  lwc1       $f0, 0x0($t8)
    /* 22BB8 80021FB8 03304021 */  addu       $t0, $t9, $s0
    /* 22BBC 80021FBC 46000282 */  mul.s      $f10, $f0, $f0
    /* 22BC0 80021FC0 E50A0000 */  swc1       $f10, 0x0($t0)
    /* 22BC4 80021FC4 8EA90020 */  lw         $t1, 0x20($s5)
    /* 22BC8 80021FC8 01321021 */  addu       $v0, $t1, $s2
    /* 22BCC 80021FCC C4500004 */  lwc1       $f16, 0x4($v0)
    /* 22BD0 80021FD0 80570000 */  lb         $s7, 0x0($v0)
    /* 22BD4 80021FD4 E7B002EC */  swc1       $f16, 0x2EC($sp)
    /* 22BD8 80021FD8 8EAA0020 */  lw         $t2, 0x20($s5)
    /* 22BDC 80021FDC C7A602EC */  lwc1       $f6, 0x2EC($sp)
    /* 22BE0 80021FE0 01525821 */  addu       $t3, $t2, $s2
    /* 22BE4 80021FE4 C5720008 */  lwc1       $f18, 0x8($t3)
    /* 22BE8 80021FE8 46063202 */  mul.s      $f8, $f6, $f6
    /* 22BEC 80021FEC E7B202F0 */  swc1       $f18, 0x2F0($sp)
    /* 22BF0 80021FF0 8EAC0020 */  lw         $t4, 0x20($s5)
    /* 22BF4 80021FF4 C7AA02F0 */  lwc1       $f10, 0x2F0($sp)
    /* 22BF8 80021FF8 01926821 */  addu       $t5, $t4, $s2
    /* 22BFC 80021FFC C5A4000C */  lwc1       $f4, 0xC($t5)
    /* 22C00 80022000 460A5402 */  mul.s      $f16, $f10, $f10
    /* 22C04 80022004 AFA50304 */  sw         $a1, 0x304($sp)
    /* 22C08 80022008 E7A402F4 */  swc1       $f4, 0x2F4($sp)
    /* 22C0C 8002200C C7A402F4 */  lwc1       $f4, 0x2F4($sp)
    /* 22C10 80022010 46042182 */  mul.s      $f6, $f4, $f4
    /* 22C14 80022014 46104480 */  add.s      $f18, $f8, $f16
    /* 22C18 80022018 0C01F3F4 */  jal        sqrtf
    /* 22C1C 8002201C 46123300 */   add.s     $f12, $f6, $f18
    /* 22C20 80022020 46160282 */  mul.s      $f10, $f0, $f22
    /* 22C24 80022024 8E2E000C */  lw         $t6, 0xC($s1)
    /* 22C28 80022028 8FA50304 */  lw         $a1, 0x304($sp)
    /* 22C2C 8002202C 00176080 */  sll        $t4, $s7, 2
    /* 22C30 80022030 01D07821 */  addu       $t7, $t6, $s0
    /* 22C34 80022034 03CC6821 */  addu       $t5, $fp, $t4
    /* 22C38 80022038 E5EA0000 */  swc1       $f10, 0x0($t7)
    /* 22C3C 8002203C 8E38000C */  lw         $t8, 0xC($s1)
    /* 22C40 80022040 03101021 */  addu       $v0, $t8, $s0
    /* 22C44 80022044 C4420000 */  lwc1       $f2, 0x0($v0)
    /* 22C48 80022048 4602A032 */  c.eq.s     $f20, $f2
    /* 22C4C 8002204C 00000000 */  nop
    /* 22C50 80022050 45020006 */  bc1fl      .L8002206C
    /* 22C54 80022054 8EA80054 */   lw        $t0, 0x54($s5)
    /* 22C58 80022058 E45C0000 */  swc1       $f28, 0x0($v0)
    /* 22C5C 8002205C 8E39000C */  lw         $t9, 0xC($s1)
    /* 22C60 80022060 03301021 */  addu       $v0, $t9, $s0
    /* 22C64 80022064 C4420000 */  lwc1       $f2, 0x0($v0)
    /* 22C68 80022068 8EA80054 */  lw         $t0, 0x54($s5)
  .L8002206C:
    /* 22C6C 8002206C 01104821 */  addu       $t1, $t0, $s0
    /* 22C70 80022070 C5200000 */  lwc1       $f0, 0x0($t1)
    /* 22C74 80022074 4600C03E */  c.le.s     $f24, $f0
    /* 22C78 80022078 00000000 */  nop
    /* 22C7C 8002207C 45020007 */  bc1fl      .L8002209C
    /* 22C80 80022080 C5B00000 */   lwc1      $f16, 0x0($t5)
    /* 22C84 80022084 46001202 */  mul.s      $f8, $f2, $f0
    /* 22C88 80022088 E4480000 */  swc1       $f8, 0x0($v0)
    /* 22C8C 8002208C 8E2A000C */  lw         $t2, 0xC($s1)
    /* 22C90 80022090 01505821 */  addu       $t3, $t2, $s0
    /* 22C94 80022094 C5620000 */  lwc1       $f2, 0x0($t3)
    /* 22C98 80022098 C5B00000 */  lwc1       $f16, 0x0($t5)
  .L8002209C:
    /* 22C9C 8002209C 46101100 */  add.s      $f4, $f2, $f16
    /* 22CA0 800220A0 E6840000 */  swc1       $f4, 0x0($s4)
    /* 22CA4 800220A4 C6660000 */  lwc1       $f6, 0x0($s3)
    /* 22CA8 800220A8 4606A032 */  c.eq.s     $f20, $f6
    /* 22CAC 800220AC 00000000 */  nop
    /* 22CB0 800220B0 45020006 */  bc1fl      .L800220CC
    /* 22CB4 800220B4 8E380004 */   lw        $t8, 0x4($s1)
    /* 22CB8 800220B8 8E2E0010 */  lw         $t6, 0x10($s1)
    /* 22CBC 800220BC 01D07821 */  addu       $t7, $t6, $s0
    /* 22CC0 800220C0 10000009 */  b          .L800220E8
    /* 22CC4 800220C4 E5FA0000 */   swc1      $f26, 0x0($t7)
    /* 22CC8 800220C8 8E380004 */  lw         $t8, 0x4($s1)
  .L800220CC:
    /* 22CCC 800220CC C68A0000 */  lwc1       $f10, 0x0($s4)
    /* 22CD0 800220D0 8E280010 */  lw         $t0, 0x10($s1)
    /* 22CD4 800220D4 0310C821 */  addu       $t9, $t8, $s0
    /* 22CD8 800220D8 C7320000 */  lwc1       $f18, 0x0($t9)
    /* 22CDC 800220DC 01104821 */  addu       $t1, $t0, $s0
    /* 22CE0 800220E0 460A9200 */  add.s      $f8, $f18, $f10
    /* 22CE4 800220E4 E5280000 */  swc1       $f8, 0x0($t1)
  .L800220E8:
    /* 22CE8 800220E8 8CAA0000 */  lw         $t2, 0x0($a1)
    /* 22CEC 800220EC 26D60001 */  addiu      $s6, $s6, 0x1
    /* 22CF0 800220F0 26100004 */  addiu      $s0, $s0, 0x4
    /* 22CF4 800220F4 914B006F */  lbu        $t3, 0x6F($t2)
    /* 22CF8 800220F8 26730004 */  addiu      $s3, $s3, 0x4
    /* 22CFC 800220FC 26520010 */  addiu      $s2, $s2, 0x10
    /* 22D00 80022100 02CB082A */  slt        $at, $s6, $t3
    /* 22D04 80022104 1420FFA3 */  bnez       $at, .L80021F94
    /* 22D08 80022108 26940004 */   addiu     $s4, $s4, 0x4
  .L8002210C:
    /* 22D0C 8002210C 8FBF0064 */  lw         $ra, 0x64($sp)
  .L80022110:
    /* 22D10 80022110 D7B40018 */  ldc1       $f20, 0x18($sp)
    /* 22D14 80022114 D7B60020 */  ldc1       $f22, 0x20($sp)
    /* 22D18 80022118 D7B80028 */  ldc1       $f24, 0x28($sp)
    /* 22D1C 8002211C D7BA0030 */  ldc1       $f26, 0x30($sp)
    /* 22D20 80022120 D7BC0038 */  ldc1       $f28, 0x38($sp)
    /* 22D24 80022124 8FB00040 */  lw         $s0, 0x40($sp)
    /* 22D28 80022128 8FB10044 */  lw         $s1, 0x44($sp)
    /* 22D2C 8002212C 8FB20048 */  lw         $s2, 0x48($sp)
    /* 22D30 80022130 8FB3004C */  lw         $s3, 0x4C($sp)
    /* 22D34 80022134 8FB40050 */  lw         $s4, 0x50($sp)
    /* 22D38 80022138 8FB50054 */  lw         $s5, 0x54($sp)
    /* 22D3C 8002213C 8FB60058 */  lw         $s6, 0x58($sp)
    /* 22D40 80022140 8FB7005C */  lw         $s7, 0x5C($sp)
    /* 22D44 80022144 8FBE0060 */  lw         $fp, 0x60($sp)
    /* 22D48 80022148 03E00008 */  jr         $ra
    /* 22D4C 8002214C 27BD0300 */   addiu     $sp, $sp, 0x300
endlabel objInitJointHits

/* Biggest radius of an object's models. */
glabel objCalcRadius
    /* 22D50 80022150 8C830050 */  lw         $v1, 0x50($a0)
    /* 22D54 80022154 3C014120 */  lui        $at, (0x41200000 >> 16)
    /* 22D58 80022158 44811000 */  mtc1       $at, $f2
    /* 22D5C 8002215C 8065005D */  lb         $a1, 0x5D($v1)
    /* 22D60 80022160 00001025 */  or         $v0, $zero, $zero
    /* 22D64 80022164 18A00013 */  blez       $a1, .L800221B4
    /* 22D68 80022168 00053880 */   sll       $a3, $a1, 2
    /* 22D6C 8002216C 8C86007C */  lw         $a2, 0x7C($a0)
  .L80022170:
    /* 22D70 80022170 8CC40000 */  lw         $a0, 0x0($a2)
    /* 22D74 80022174 24420004 */  addiu      $v0, $v0, 0x4
    /* 22D78 80022178 0047082A */  slt        $at, $v0, $a3
    /* 22D7C 8002217C 1080000B */  beqz       $a0, .L800221AC
    /* 22D80 80022180 00000000 */   nop
    /* 22D84 80022184 8C8E0000 */  lw         $t6, 0x0($a0)
    /* 22D88 80022188 85CF0060 */  lh         $t7, 0x60($t6)
    /* 22D8C 8002218C 448F2000 */  mtc1       $t7, $f4
    /* 22D90 80022190 00000000 */  nop
    /* 22D94 80022194 46802020 */  cvt.s.w    $f0, $f4
    /* 22D98 80022198 4600103C */  c.lt.s     $f2, $f0
    /* 22D9C 8002219C 00000000 */  nop
    /* 22DA0 800221A0 45000002 */  bc1f       .L800221AC
    /* 22DA4 800221A4 00000000 */   nop
    /* 22DA8 800221A8 46000086 */  mov.s      $f2, $f0
  .L800221AC:
    /* 22DAC 800221AC 1420FFF0 */  bnez       $at, .L80022170
    /* 22DB0 800221B0 24C60004 */   addiu     $a2, $a2, 0x4
  .L800221B4:
    /* 22DB4 800221B4 9078009C */  lbu        $t8, 0x9C($v1)
    /* 22DB8 800221B8 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 22DBC 800221BC 44983000 */  mtc1       $t8, $f6
    /* 22DC0 800221C0 07010004 */  bgez       $t8, .L800221D4
    /* 22DC4 800221C4 46803020 */   cvt.s.w   $f0, $f6
    /* 22DC8 800221C8 44814000 */  mtc1       $at, $f8
    /* 22DCC 800221CC 00000000 */  nop
    /* 22DD0 800221D0 46080000 */  add.s      $f0, $f0, $f8
  .L800221D4:
    /* 22DD4 800221D4 4600103C */  c.lt.s     $f2, $f0
    /* 22DD8 800221D8 3C014180 */  lui        $at, (0x41800000 >> 16)
    /* 22DDC 800221DC 45020006 */  bc1fl      .L800221F8
    /* 22DE0 800221E0 46001006 */   mov.s     $f0, $f2
    /* 22DE4 800221E4 44815000 */  mtc1       $at, $f10
    /* 22DE8 800221E8 00000000 */  nop
    /* 22DEC 800221EC 460A0082 */  mul.s      $f2, $f0, $f10
    /* 22DF0 800221F0 00000000 */  nop
    /* 22DF4 800221F4 46001006 */  mov.s      $f0, $f2
  .L800221F8:
    /* 22DF8 800221F8 03E00008 */  jr         $ra
    /* 22DFC 800221FC 00000000 */   nop
endlabel objCalcRadius

/* Frees all model instances of an object. */
glabel objFreeModels
    /* 22E00 80022200 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 22E04 80022204 AFB30020 */  sw         $s3, 0x20($sp)
    /* 22E08 80022208 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 22E0C 8002220C 00A09025 */  or         $s2, $a1, $zero
    /* 22E10 80022210 00809825 */  or         $s3, $a0, $zero
    /* 22E14 80022214 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 22E18 80022218 AFB10018 */  sw         $s1, 0x18($sp)
    /* 22E1C 8002221C AFB00014 */  sw         $s0, 0x14($sp)
    /* 22E20 80022220 AFA60030 */  sw         $a2, 0x30($sp)
    /* 22E24 80022224 1A40000C */  blez       $s2, .L80022258
    /* 22E28 80022228 00008825 */   or        $s1, $zero, $zero
    /* 22E2C 8002222C 00008025 */  or         $s0, $zero, $zero
  .L80022230:
    /* 22E30 80022230 8E6E007C */  lw         $t6, 0x7C($s3)
    /* 22E34 80022234 01D07821 */  addu       $t7, $t6, $s0
    /* 22E38 80022238 8DE20000 */  lw         $v0, 0x0($t7)
    /* 22E3C 8002223C 50400004 */  beql       $v0, $zero, .L80022250
    /* 22E40 80022240 26310001 */   addiu     $s1, $s1, 0x1
    /* 22E44 80022244 0C006280 */  jal        ModFreeModel
    /* 22E48 80022248 00402025 */   or        $a0, $v0, $zero
    /* 22E4C 8002224C 26310001 */  addiu      $s1, $s1, 0x1
  .L80022250:
    /* 22E50 80022250 1632FFF7 */  bne        $s1, $s2, .L80022230
    /* 22E54 80022254 26100004 */   addiu     $s0, $s0, 0x4
  .L80022258:
    /* 22E58 80022258 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 22E5C 8002225C 8FB00014 */  lw         $s0, 0x14($sp)
    /* 22E60 80022260 8FB10018 */  lw         $s1, 0x18($sp)
    /* 22E64 80022264 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 22E68 80022268 8FB30020 */  lw         $s3, 0x20($sp)
    /* 22E6C 8002226C 03E00008 */  jr         $ra
    /* 22E70 80022270 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel objFreeModels

/* Takes an object out of the update list. */
glabel objListRemove
    /* 22E74 80022274 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 22E78 80022278 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 22E7C 8002227C 00802825 */  or         $a1, $a0, $zero
    /* 22E80 80022280 94AE00B0 */  lhu        $t6, 0xB0($a1)
    /* 22E84 80022284 3C04800B */  lui        $a0, %hi(D_800B1928)
    /* 22E88 80022288 31CF0010 */  andi       $t7, $t6, 0x10
    /* 22E8C 8002228C 51E00004 */  beql       $t7, $zero, .L800222A0
    /* 22E90 80022290 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 22E94 80022294 0C002ED7 */  jal        listRemove
    /* 22E98 80022298 24841928 */   addiu     $a0, $a0, %lo(D_800B1928)
    /* 22E9C 8002229C 8FBF0014 */  lw         $ra, 0x14($sp)
  .L800222A0:
    /* 22EA0 800222A0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 22EA4 800222A4 03E00008 */  jr         $ra
    /* 22EA8 800222A8 00000000 */   nop
endlabel objListRemove

/* Puts an object into the update list, ordered by priority. */
glabel objListInsert
    /* 22EAC 800222AC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 22EB0 800222B0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 22EB4 800222B4 00803025 */  or         $a2, $a0, $zero
    /* 22EB8 800222B8 94CE00B0 */  lhu        $t6, 0xB0($a2)
    /* 22EBC 800222BC 3C05800B */  lui        $a1, %hi(D_800B192A)
    /* 22EC0 800222C0 3C02800B */  lui        $v0, %hi(D_800B192C)
    /* 22EC4 800222C4 31CF0010 */  andi       $t7, $t6, 0x10
    /* 22EC8 800222C8 51E00018 */  beql       $t7, $zero, .L8002232C
    /* 22ECC 800222CC 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 22ED0 800222D0 8C42192C */  lw         $v0, %lo(D_800B192C)($v0)
    /* 22ED4 800222D4 84A5192A */  lh         $a1, %lo(D_800B192A)($a1)
    /* 22ED8 800222D8 00003825 */  or         $a3, $zero, $zero
    /* 22EDC 800222DC 1040000E */  beqz       $v0, .L80022318
    /* 22EE0 800222E0 00401825 */   or        $v1, $v0, $zero
    /* 22EE4 800222E4 80C400AE */  lb         $a0, 0xAE($a2)
    /* 22EE8 800222E8 805800AE */  lb         $t8, 0xAE($v0)
    /* 22EEC 800222EC 0098082A */  slt        $at, $a0, $t8
    /* 22EF0 800222F0 10200009 */  beqz       $at, .L80022318
    /* 22EF4 800222F4 00A2C821 */   addu      $t9, $a1, $v0
  .L800222F8:
    /* 22EF8 800222F8 8F220000 */  lw         $v0, 0x0($t9)
    /* 22EFC 800222FC 00603825 */  or         $a3, $v1, $zero
    /* 22F00 80022300 10400005 */  beqz       $v0, .L80022318
    /* 22F04 80022304 00401825 */   or        $v1, $v0, $zero
    /* 22F08 80022308 804800AE */  lb         $t0, 0xAE($v0)
    /* 22F0C 8002230C 0088082A */  slt        $at, $a0, $t0
    /* 22F10 80022310 5420FFF9 */  bnel       $at, $zero, .L800222F8
    /* 22F14 80022314 00A2C821 */   addu      $t9, $a1, $v0
  .L80022318:
    /* 22F18 80022318 3C04800B */  lui        $a0, %hi(D_800B1928)
    /* 22F1C 8002231C 24841928 */  addiu      $a0, $a0, %lo(D_800B1928)
    /* 22F20 80022320 0C002EC2 */  jal        listInsertAfter
    /* 22F24 80022324 00E02825 */   or        $a1, $a3, $zero
    /* 22F28 80022328 8FBF0014 */  lw         $ra, 0x14($sp)
  .L8002232C:
    /* 22F2C 8002232C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 22F30 80022330 03E00008 */  jr         $ra
    /* 22F34 80022334 00000000 */   nop
endlabel objListInsert

/* Takes an object out of the lists and queues it to be freed. */
glabel objFreeObject
    /* 22F38 80022338 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 22F3C 8002233C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 22F40 80022340 00803025 */  or         $a2, $a0, $zero
    /* 22F44 80022344 54C00004 */  bnel       $a2, $zero, .L80022358
    /* 22F48 80022348 94C200B0 */   lhu       $v0, 0xB0($a2)
    /* 22F4C 8002234C 1000007B */  b          .L8002253C
    /* 22F50 80022350 A0000000 */   sb        $zero, 0x0($zero)
    /* 22F54 80022354 94C200B0 */  lhu        $v0, 0xB0($a2)
  .L80022358:
    /* 22F58 80022358 304E0040 */  andi       $t6, $v0, 0x40
    /* 22F5C 8002235C 55C00078 */  bnel       $t6, $zero, .L80022540
    /* 22F60 80022360 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 22F64 80022364 90CF00D9 */  lbu        $t7, 0xD9($a2)
    /* 22F68 80022368 00C02025 */  or         $a0, $a2, $zero
    /* 22F6C 8002236C 51E00006 */  beql       $t7, $zero, .L80022388
    /* 22F70 80022370 30580010 */   andi      $t8, $v0, 0x10
    /* 22F74 80022374 0C00C9CF */  jal        objRemoveContactCallbacks
    /* 22F78 80022378 AFA60018 */   sw        $a2, 0x18($sp)
    /* 22F7C 8002237C 8FA60018 */  lw         $a2, 0x18($sp)
    /* 22F80 80022380 94C200B0 */  lhu        $v0, 0xB0($a2)
    /* 22F84 80022384 30580010 */  andi       $t8, $v0, 0x10
  .L80022388:
    /* 22F88 80022388 13000029 */  beqz       $t8, .L80022430
    /* 22F8C 8002238C 3C07800B */   lui       $a3, %hi(D_800B1924)
    /* 22F90 80022390 24E71924 */  addiu      $a3, $a3, %lo(D_800B1924)
    /* 22F94 80022394 8CE50000 */  lw         $a1, 0x0($a3)
    /* 22F98 80022398 00002025 */  or         $a0, $zero, $zero
    /* 22F9C 8002239C 3C02800B */  lui        $v0, %hi(D_800B1920)
    /* 22FA0 800223A0 18A00009 */  blez       $a1, .L800223C8
    /* 22FA4 800223A4 24A8FFFF */   addiu     $t0, $a1, -0x1
    /* 22FA8 800223A8 8C421920 */  lw         $v0, %lo(D_800B1920)($v0)
  .L800223AC:
    /* 22FAC 800223AC 8C590000 */  lw         $t9, 0x0($v0)
    /* 22FB0 800223B0 50D90006 */  beql       $a2, $t9, .L800223CC
    /* 22FB4 800223B4 0085082A */   slt       $at, $a0, $a1
    /* 22FB8 800223B8 24840001 */  addiu      $a0, $a0, 0x1
    /* 22FBC 800223BC 0085082A */  slt        $at, $a0, $a1
    /* 22FC0 800223C0 1420FFFA */  bnez       $at, .L800223AC
    /* 22FC4 800223C4 24420004 */   addiu     $v0, $v0, 0x4
  .L800223C8:
    /* 22FC8 800223C8 0085082A */  slt        $at, $a0, $a1
  .L800223CC:
    /* 22FCC 800223CC 10200011 */  beqz       $at, .L80022414
    /* 22FD0 800223D0 00801825 */   or        $v1, $a0, $zero
    /* 22FD4 800223D4 0088082A */  slt        $at, $a0, $t0
    /* 22FD8 800223D8 1020000E */  beqz       $at, .L80022414
    /* 22FDC 800223DC ACE80000 */   sw        $t0, 0x0($a3)
    /* 22FE0 800223E0 3C05800B */  lui        $a1, %hi(D_800B1920)
    /* 22FE4 800223E4 24A51920 */  addiu      $a1, $a1, %lo(D_800B1920)
    /* 22FE8 800223E8 00042080 */  sll        $a0, $a0, 2
    /* 22FEC 800223EC 8CAA0000 */  lw         $t2, 0x0($a1)
  .L800223F0:
    /* 22FF0 800223F0 24630001 */  addiu      $v1, $v1, 0x1
    /* 22FF4 800223F4 01441021 */  addu       $v0, $t2, $a0
    /* 22FF8 800223F8 8C4B0004 */  lw         $t3, 0x4($v0)
    /* 22FFC 800223FC 24840004 */  addiu      $a0, $a0, 0x4
    /* 23000 80022400 AC4B0000 */  sw         $t3, 0x0($v0)
    /* 23004 80022404 8CEC0000 */  lw         $t4, 0x0($a3)
    /* 23008 80022408 006C082A */  slt        $at, $v1, $t4
    /* 2300C 8002240C 5420FFF8 */  bnel       $at, $zero, .L800223F0
    /* 23010 80022410 8CAA0000 */   lw        $t2, 0x0($a1)
  .L80022414:
    /* 23014 80022414 00C02025 */  or         $a0, $a2, $zero
    /* 23018 80022418 0C00889D */  jal        objListRemove
    /* 2301C 8002241C AFA60018 */   sw        $a2, 0x18($sp)
    /* 23020 80022420 0C008364 */  jal        objMarkUnsorted
    /* 23024 80022424 00000000 */   nop
    /* 23028 80022428 8FA60018 */  lw         $a2, 0x18($sp)
    /* 2302C 8002242C 94C200B0 */  lhu        $v0, 0xB0($a2)
  .L80022430:
    /* 23030 80022430 90CE00DA */  lbu        $t6, 0xDA($a2)
    /* 23034 80022434 344D0040 */  ori        $t5, $v0, 0x40
    /* 23038 80022438 A4CD00B0 */  sh         $t5, 0xB0($a2)
    /* 2303C 8002243C 11C00019 */  beqz       $t6, .L800224A4
    /* 23040 80022440 3C05800B */   lui       $a1, %hi(D_800B191C)
    /* 23044 80022444 24A5191C */  addiu      $a1, $a1, %lo(D_800B191C)
    /* 23048 80022448 8CA30000 */  lw         $v1, 0x0($a1)
    /* 2304C 8002244C 00002025 */  or         $a0, $zero, $zero
    /* 23050 80022450 3C02800B */  lui        $v0, %hi(D_800B1918)
    /* 23054 80022454 18600009 */  blez       $v1, .L8002247C
    /* 23058 80022458 3C18800B */   lui       $t8, %hi(D_800B1918)
    /* 2305C 8002245C 8C421918 */  lw         $v0, %lo(D_800B1918)($v0)
  .L80022460:
    /* 23060 80022460 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 23064 80022464 10CF0005 */  beq        $a2, $t7, .L8002247C
    /* 23068 80022468 00000000 */   nop
    /* 2306C 8002246C 24840001 */  addiu      $a0, $a0, 0x1
    /* 23070 80022470 0083082A */  slt        $at, $a0, $v1
    /* 23074 80022474 1420FFFA */  bnez       $at, .L80022460
    /* 23078 80022478 24420004 */   addiu     $v0, $v0, 0x4
  .L8002247C:
    /* 2307C 8002247C 54830030 */  bnel       $a0, $v1, .L80022540
    /* 23080 80022480 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 23084 80022484 8F181918 */  lw         $t8, %lo(D_800B1918)($t8)
    /* 23088 80022488 0003C880 */  sll        $t9, $v1, 2
    /* 2308C 8002248C 03194021 */  addu       $t0, $t8, $t9
    /* 23090 80022490 AD060000 */  sw         $a2, 0x0($t0)
    /* 23094 80022494 8CA90000 */  lw         $t1, 0x0($a1)
    /* 23098 80022498 252A0001 */  addiu      $t2, $t1, 0x1
    /* 2309C 8002249C 10000027 */  b          .L8002253C
    /* 230A0 800224A0 ACAA0000 */   sw        $t2, 0x0($a1)
  .L800224A4:
    /* 230A4 800224A4 3C028009 */  lui        $v0, %hi(D_80091660)
    /* 230A8 800224A8 8C421660 */  lw         $v0, %lo(D_80091660)($v0)
    /* 230AC 800224AC 24010002 */  addiu      $at, $zero, 0x2
    /* 230B0 800224B0 1441001F */  bne        $v0, $at, .L80022530
    /* 230B4 800224B4 3C05800B */   lui       $a1, %hi(D_800B1914)
    /* 230B8 800224B8 24A51914 */  addiu      $a1, $a1, %lo(D_800B1914)
    /* 230BC 800224BC 8CA30000 */  lw         $v1, 0x0($a1)
    /* 230C0 800224C0 3C0C800B */  lui        $t4, %hi(D_800B1910)
    /* 230C4 800224C4 1060000C */  beqz       $v1, .L800224F8
    /* 230C8 800224C8 00602025 */   or        $a0, $v1, $zero
    /* 230CC 800224CC 1860000A */  blez       $v1, .L800224F8
    /* 230D0 800224D0 00002025 */   or        $a0, $zero, $zero
    /* 230D4 800224D4 3C02800B */  lui        $v0, %hi(D_800B1910)
    /* 230D8 800224D8 8C421910 */  lw         $v0, %lo(D_800B1910)($v0)
  .L800224DC:
    /* 230DC 800224DC 8C4B0000 */  lw         $t3, 0x0($v0)
    /* 230E0 800224E0 10CB0005 */  beq        $a2, $t3, .L800224F8
    /* 230E4 800224E4 00000000 */   nop
    /* 230E8 800224E8 24840001 */  addiu      $a0, $a0, 0x1
    /* 230EC 800224EC 0083082A */  slt        $at, $a0, $v1
    /* 230F0 800224F0 1420FFFA */  bnez       $at, .L800224DC
    /* 230F4 800224F4 24420004 */   addiu     $v0, $v0, 0x4
  .L800224F8:
    /* 230F8 800224F8 54830011 */  bnel       $a0, $v1, .L80022540
    /* 230FC 800224FC 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 23100 80022500 8D8C1910 */  lw         $t4, %lo(D_800B1910)($t4)
    /* 23104 80022504 00036880 */  sll        $t5, $v1, 2
    /* 23108 80022508 240100B4 */  addiu      $at, $zero, 0xB4
    /* 2310C 8002250C 018D7021 */  addu       $t6, $t4, $t5
    /* 23110 80022510 ADC60000 */  sw         $a2, 0x0($t6)
    /* 23114 80022514 8CAF0000 */  lw         $t7, 0x0($a1)
    /* 23118 80022518 25F80001 */  addiu      $t8, $t7, 0x1
    /* 2311C 8002251C 17010007 */  bne        $t8, $at, .L8002253C
    /* 23120 80022520 ACB80000 */   sw        $t8, 0x0($a1)
    /* 23124 80022524 2719FFFF */  addiu      $t9, $t8, -0x1
    /* 23128 80022528 10000004 */  b          .L8002253C
    /* 2312C 8002252C ACB90000 */   sw        $t9, 0x0($a1)
  .L80022530:
    /* 23130 80022530 00C02025 */  or         $a0, $a2, $zero
    /* 23134 80022534 0C008BE5 */  jal        objRunFree
    /* 23138 80022538 2C450001 */   sltiu     $a1, $v0, 0x1
  .L8002253C:
    /* 2313C 8002253C 8FBF0014 */  lw         $ra, 0x14($sp)
  .L80022540:
    /* 23140 80022540 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 23144 80022544 03E00008 */  jr         $ra
    /* 23148 80022548 00000000 */   nop
endlabel objFreeObject

/* Object DLL export 0. */
glabel objRunSetup
    /* 2314C 8002254C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 23150 80022550 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 23154 80022554 8C8E0050 */  lw         $t6, 0x50($a0)
    /* 23158 80022558 8C820068 */  lw         $v0, 0x68($a0)
    /* 2315C 8002255C 85CF005A */  lh         $t7, 0x5A($t6)
    /* 23160 80022560 10400007 */  beqz       $v0, .L80022580
    /* 23164 80022564 A48F0044 */   sh        $t7, 0x44($a0)
    /* 23168 80022568 AFA40018 */  sw         $a0, 0x18($sp)
    /* 2316C 8002256C 8C580000 */  lw         $t8, 0x0($v0)
    /* 23170 80022570 8F190004 */  lw         $t9, 0x4($t8)
    /* 23174 80022574 0320F809 */  jalr       $t9
    /* 23178 80022578 00000000 */   nop
    /* 2317C 8002257C 8FA40018 */  lw         $a0, 0x18($sp)
  .L80022580:
    /* 23180 80022580 C480000C */  lwc1       $f0, 0xC($a0)
    /* 23184 80022584 C4820010 */  lwc1       $f2, 0x10($a0)
    /* 23188 80022588 C48C0014 */  lwc1       $f12, 0x14($a0)
    /* 2318C 8002258C E4800080 */  swc1       $f0, 0x80($a0)
    /* 23190 80022590 E480008C */  swc1       $f0, 0x8C($a0)
    /* 23194 80022594 E4820084 */  swc1       $f2, 0x84($a0)
    /* 23198 80022598 E4820090 */  swc1       $f2, 0x90($a0)
    /* 2319C 8002259C E48C0088 */  swc1       $f12, 0x88($a0)
    /* 231A0 800225A0 E48C0094 */  swc1       $f12, 0x94($a0)
    /* 231A4 800225A4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 231A8 800225A8 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 231AC 800225AC 03E00008 */  jr         $ra
    /* 231B0 800225B0 00000000 */   nop
endlabel objRunSetup

/* Object DLL export 1, once per frame. */
glabel objRunControl
    /* 231B4 800225B4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 231B8 800225B8 AFB00018 */  sw         $s0, 0x18($sp)
    /* 231BC 800225BC 00808025 */  or         $s0, $a0, $zero
    /* 231C0 800225C0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 231C4 800225C4 960E00B0 */  lhu        $t6, 0xB0($s0)
    /* 231C8 800225C8 31CF0040 */  andi       $t7, $t6, 0x40
    /* 231CC 800225CC 55E00053 */  bnel       $t7, $zero, .L8002271C
    /* 231D0 800225D0 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 231D4 800225D4 8E1800C0 */  lw         $t8, 0xC0($s0)
    /* 231D8 800225D8 24040001 */  addiu      $a0, $zero, 0x1
    /* 231DC 800225DC 13000010 */  beqz       $t8, .L80022620
    /* 231E0 800225E0 00000000 */   nop
    /* 231E4 800225E4 8E0200C8 */  lw         $v0, 0xC8($s0)
    /* 231E8 800225E8 50400007 */  beql       $v0, $zero, .L80022608
    /* 231EC 800225EC 8E030054 */   lw        $v1, 0x54($s0)
    /* 231F0 800225F0 8C590054 */  lw         $t9, 0x54($v0)
    /* 231F4 800225F4 AF200048 */  sw         $zero, 0x48($t9)
    /* 231F8 800225F8 8E0800C8 */  lw         $t0, 0xC8($s0)
    /* 231FC 800225FC 8D090054 */  lw         $t1, 0x54($t0)
    /* 23200 80022600 A1200062 */  sb         $zero, 0x62($t1)
    /* 23204 80022604 8E030054 */  lw         $v1, 0x54($s0)
  .L80022608:
    /* 23208 80022608 50600044 */  beql       $v1, $zero, .L8002271C
    /* 2320C 8002260C 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 23210 80022610 AC600048 */  sw         $zero, 0x48($v1)
    /* 23214 80022614 8E0A0054 */  lw         $t2, 0x54($s0)
    /* 23218 80022618 1000003F */  b          .L80022718
    /* 2321C 8002261C A1400062 */   sb        $zero, 0x62($t2)
  .L80022620:
    /* 23220 80022620 0C0187E8 */  jal        diSetPhase
    /* 23224 80022624 86050046 */   lh        $a1, 0x46($s0)
    /* 23228 80022628 860B0006 */  lh         $t3, 0x6($s0)
    /* 2322C 8002262C 316C0008 */  andi       $t4, $t3, 0x8
    /* 23230 80022630 5580000E */  bnel       $t4, $zero, .L8002266C
    /* 23234 80022634 8E020068 */   lw        $v0, 0x68($s0)
    /* 23238 80022638 C604000C */  lwc1       $f4, 0xC($s0)
    /* 2323C 8002263C C6060010 */  lwc1       $f6, 0x10($s0)
    /* 23240 80022640 C6080014 */  lwc1       $f8, 0x14($s0)
    /* 23244 80022644 C60A0018 */  lwc1       $f10, 0x18($s0)
    /* 23248 80022648 C610001C */  lwc1       $f16, 0x1C($s0)
    /* 2324C 8002264C C6120020 */  lwc1       $f18, 0x20($s0)
    /* 23250 80022650 E6040080 */  swc1       $f4, 0x80($s0)
    /* 23254 80022654 E6060084 */  swc1       $f6, 0x84($s0)
    /* 23258 80022658 E6080088 */  swc1       $f8, 0x88($s0)
    /* 2325C 8002265C E60A008C */  swc1       $f10, 0x8C($s0)
    /* 23260 80022660 E6100090 */  swc1       $f16, 0x90($s0)
    /* 23264 80022664 E6120094 */  swc1       $f18, 0x94($s0)
    /* 23268 80022668 8E020068 */  lw         $v0, 0x68($s0)
  .L8002266C:
    /* 2326C 8002266C 50400010 */  beql       $v0, $zero, .L800226B0
    /* 23270 80022670 8E030054 */   lw        $v1, 0x54($s0)
    /* 23274 80022674 960D00B0 */  lhu        $t5, 0xB0($s0)
    /* 23278 80022678 31AE8000 */  andi       $t6, $t5, 0x8000
    /* 2327C 8002267C 55C0000C */  bnel       $t6, $zero, .L800226B0
    /* 23280 80022680 8E030054 */   lw        $v1, 0x54($s0)
    /* 23284 80022684 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 23288 80022688 02002025 */  or         $a0, $s0, $zero
    /* 2328C 8002268C 8DF90008 */  lw         $t9, 0x8($t7)
    /* 23290 80022690 0320F809 */  jalr       $t9
    /* 23294 80022694 00000000 */   nop
    /* 23298 80022698 02002025 */  or         $a0, $s0, $zero
    /* 2329C 8002269C 26050018 */  addiu      $a1, $s0, 0x18
    /* 232A0 800226A0 2606001C */  addiu      $a2, $s0, 0x1C
    /* 232A4 800226A4 0C001119 */  jal        objGetWorldPosition
    /* 232A8 800226A8 26070020 */   addiu     $a3, $s0, 0x20
    /* 232AC 800226AC 8E030054 */  lw         $v1, 0x54($s0)
  .L800226B0:
    /* 232B0 800226B0 50600010 */  beql       $v1, $zero, .L800226F4
    /* 232B4 800226B4 8E020058 */   lw        $v0, 0x58($s0)
    /* 232B8 800226B8 8E0200C8 */  lw         $v0, 0xC8($s0)
    /* 232BC 800226BC 50400008 */  beql       $v0, $zero, .L800226E0
    /* 232C0 800226C0 AC60004C */   sw        $zero, 0x4C($v1)
    /* 232C4 800226C4 8C580054 */  lw         $t8, 0x54($v0)
    /* 232C8 800226C8 AF000048 */  sw         $zero, 0x48($t8)
    /* 232CC 800226CC 8E0800C8 */  lw         $t0, 0xC8($s0)
    /* 232D0 800226D0 8D090054 */  lw         $t1, 0x54($t0)
    /* 232D4 800226D4 A1200062 */  sb         $zero, 0x62($t1)
    /* 232D8 800226D8 8E030054 */  lw         $v1, 0x54($s0)
    /* 232DC 800226DC AC60004C */  sw         $zero, 0x4C($v1)
  .L800226E0:
    /* 232E0 800226E0 8E0A0054 */  lw         $t2, 0x54($s0)
    /* 232E4 800226E4 AD400048 */  sw         $zero, 0x48($t2)
    /* 232E8 800226E8 8E0B0054 */  lw         $t3, 0x54($s0)
    /* 232EC 800226EC A1600062 */  sb         $zero, 0x62($t3)
    /* 232F0 800226F0 8E020058 */  lw         $v0, 0x58($s0)
  .L800226F4:
    /* 232F4 800226F4 50400003 */  beql       $v0, $zero, .L80022704
    /* 232F8 800226F8 920C00AF */   lbu       $t4, 0xAF($s0)
    /* 232FC 800226FC A040010F */  sb         $zero, 0x10F($v0)
    /* 23300 80022700 920C00AF */  lbu        $t4, 0xAF($s0)
  .L80022704:
    /* 23304 80022704 24040001 */  addiu      $a0, $zero, 0x1
    /* 23308 80022708 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 2330C 8002270C 318DFFF8 */  andi       $t5, $t4, 0xFFF8
    /* 23310 80022710 0C0187E8 */  jal        diSetPhase
    /* 23314 80022714 A20D00AF */   sb        $t5, 0xAF($s0)
  .L80022718:
    /* 23318 80022718 8FBF001C */  lw         $ra, 0x1C($sp)
  .L8002271C:
    /* 2331C 8002271C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 23320 80022720 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 23324 80022724 03E00008 */  jr         $ra
    /* 23328 80022728 00000000 */   nop
endlabel objRunControl

/* Object DLL export 2, once per frame, after every object's control. */
glabel objRunUpdate
    /* 2332C 8002272C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 23330 80022730 AFB00018 */  sw         $s0, 0x18($sp)
    /* 23334 80022734 00808025 */  or         $s0, $a0, $zero
    /* 23338 80022738 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 2333C 8002273C 24040003 */  addiu      $a0, $zero, 0x3
    /* 23340 80022740 0C0187E8 */  jal        diSetPhase
    /* 23344 80022744 86050046 */   lh        $a1, 0x46($s0)
    /* 23348 80022748 8E020068 */  lw         $v0, 0x68($s0)
    /* 2334C 8002274C 50400010 */  beql       $v0, $zero, .L80022790
    /* 23350 80022750 24040003 */   addiu     $a0, $zero, 0x3
    /* 23354 80022754 960E00B0 */  lhu        $t6, 0xB0($s0)
    /* 23358 80022758 31CF2000 */  andi       $t7, $t6, 0x2000
    /* 2335C 8002275C 55E0000C */  bnel       $t7, $zero, .L80022790
    /* 23360 80022760 24040003 */   addiu     $a0, $zero, 0x3
    /* 23364 80022764 8C580000 */  lw         $t8, 0x0($v0)
    /* 23368 80022768 02002025 */  or         $a0, $s0, $zero
    /* 2336C 8002276C 8F19000C */  lw         $t9, 0xC($t8)
    /* 23370 80022770 0320F809 */  jalr       $t9
    /* 23374 80022774 00000000 */   nop
    /* 23378 80022778 02002025 */  or         $a0, $s0, $zero
    /* 2337C 8002277C 26050018 */  addiu      $a1, $s0, 0x18
    /* 23380 80022780 2606001C */  addiu      $a2, $s0, 0x1C
    /* 23384 80022784 0C001119 */  jal        objGetWorldPosition
    /* 23388 80022788 26070020 */   addiu     $a3, $s0, 0x20
    /* 2338C 8002278C 24040003 */  addiu      $a0, $zero, 0x3
  .L80022790:
    /* 23390 80022790 0C0187E8 */  jal        diSetPhase
    /* 23394 80022794 2405FFFF */   addiu     $a1, $zero, -0x1
    /* 23398 80022798 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 2339C 8002279C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 233A0 800227A0 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 233A4 800227A4 03E00008 */  jr         $ra
    /* 233A8 800227A8 00000000 */   nop
endlabel objRunUpdate

/* Object DLL export 6 says how much private state the object needs; it lives at obj+0xB8. */
glabel objAllocState
    /* 233AC 800227AC 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 233B0 800227B0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 233B4 800227B4 AFA40020 */  sw         $a0, 0x20($sp)
    /* 233B8 800227B8 00A02025 */  or         $a0, $a1, $zero
    /* 233BC 800227BC 0C005E79 */  jal        mmAlign4
    /* 233C0 800227C0 AFA0001C */   sw        $zero, 0x1C($sp)
    /* 233C4 800227C4 8FA40020 */  lw         $a0, 0x20($sp)
    /* 233C8 800227C8 8FA3001C */  lw         $v1, 0x1C($sp)
    /* 233CC 800227CC 00402825 */  or         $a1, $v0, $zero
    /* 233D0 800227D0 8C860068 */  lw         $a2, 0x68($a0)
    /* 233D4 800227D4 10C00009 */  beqz       $a2, .L800227FC
    /* 233D8 800227D8 00000000 */   nop
    /* 233DC 800227DC AFA20024 */  sw         $v0, 0x24($sp)
    /* 233E0 800227E0 8CCE0000 */  lw         $t6, 0x0($a2)
    /* 233E4 800227E4 8DD9001C */  lw         $t9, 0x1C($t6)
    /* 233E8 800227E8 0320F809 */  jalr       $t9
    /* 233EC 800227EC 00000000 */   nop
    /* 233F0 800227F0 8FA40020 */  lw         $a0, 0x20($sp)
    /* 233F4 800227F4 8FA50024 */  lw         $a1, 0x24($sp)
    /* 233F8 800227F8 00401825 */  or         $v1, $v0, $zero
  .L800227FC:
    /* 233FC 800227FC 50600005 */  beql       $v1, $zero, .L80022814
    /* 23400 80022800 AC8000B8 */   sw        $zero, 0xB8($a0)
    /* 23404 80022804 AC8500B8 */  sw         $a1, 0xB8($a0)
    /* 23408 80022808 10000002 */  b          .L80022814
    /* 2340C 8002280C 00A32821 */   addu      $a1, $a1, $v1
    /* 23410 80022810 AC8000B8 */  sw         $zero, 0xB8($a0)
  .L80022814:
    /* 23414 80022814 00A01025 */  or         $v0, $a1, $zero
    /* 23418 80022818 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 2341C 8002281C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 23420 80022820 03E00008 */  jr         $ra
    /* 23424 80022824 00000000 */   nop
endlabel objAllocState

/* Object DLL export 5. */
glabel objGetModelFlags
    /* 23428 80022828 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 2342C 8002282C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 23430 80022830 8C820068 */  lw         $v0, 0x68($a0)
    /* 23434 80022834 50400008 */  beql       $v0, $zero, .L80022858
    /* 23438 80022838 00001025 */   or        $v0, $zero, $zero
    /* 2343C 8002283C 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 23440 80022840 8DD90018 */  lw         $t9, 0x18($t6)
    /* 23444 80022844 0320F809 */  jalr       $t9
    /* 23448 80022848 00000000 */   nop
    /* 2344C 8002284C 10000003 */  b          .L8002285C
    /* 23450 80022850 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 23454 80022854 00001025 */  or         $v0, $zero, $zero
  .L80022858:
    /* 23458 80022858 8FBF0014 */  lw         $ra, 0x14($sp)
  .L8002285C:
    /* 2345C 8002285C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 23460 80022860 03E00008 */  jr         $ra
    /* 23464 80022864 00000000 */   nop
endlabel objGetModelFlags

/* Reserves the animation event buffer (at most 0x50 bytes) of an object. */
glabel objAllocEvents
    /* 23468 80022868 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 2346C 8002286C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 23470 80022870 AFA40020 */  sw         $a0, 0x20($sp)
    /* 23474 80022874 AFA50024 */  sw         $a1, 0x24($sp)
    /* 23478 80022878 0C005E79 */  jal        mmAlign4
    /* 2347C 8002287C 00C02025 */   or        $a0, $a2, $zero
    /* 23480 80022880 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 23484 80022884 24440008 */  addiu      $a0, $v0, 0x8
    /* 23488 80022888 0C005E71 */  jal        mmAlign8
    /* 2348C 8002288C ADC20060 */   sw        $v0, 0x60($t6)
    /* 23490 80022890 8FA40024 */  lw         $a0, 0x24($sp)
    /* 23494 80022894 24580050 */  addiu      $t8, $v0, 0x50
    /* 23498 80022898 24190001 */  addiu      $t9, $zero, 0x1
    /* 2349C 8002289C 8C8F0060 */  lw         $t7, 0x60($a0)
    /* 234A0 800228A0 00003825 */  or         $a3, $zero, $zero
    /* 234A4 800228A4 ADE20004 */  sw         $v0, 0x4($t7)
    /* 234A8 800228A8 AFB80028 */  sw         $t8, 0x28($sp)
    /* 234AC 800228AC 8C860060 */  lw         $a2, 0x60($a0)
    /* 234B0 800228B0 AFB90010 */  sw         $t9, 0x10($sp)
    /* 234B4 800228B4 0C008A34 */  jal        objLoadEvents
    /* 234B8 800228B8 8FA50020 */   lw        $a1, 0x20($sp)
    /* 234BC 800228BC 8FA20028 */  lw         $v0, 0x28($sp)
    /* 234C0 800228C0 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 234C4 800228C4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 234C8 800228C8 03E00008 */  jr         $ra
    /* 234CC 800228CC 00000000 */   nop
endlabel objAllocEvents

/* Reads the events of an animation from OBJEVENT.bin (file 0x44). */
glabel objLoadEvents
    /* 234D0 800228D0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 234D4 800228D4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 234D8 800228D8 00C08025 */  or         $s0, $a2, $zero
    /* 234DC 800228DC AFBF001C */  sw         $ra, 0x1C($sp)
    /* 234E0 800228E0 AFA50024 */  sw         $a1, 0x24($sp)
    /* 234E4 800228E4 8C8E0050 */  lw         $t6, 0x50($a0)
    /* 234E8 800228E8 8DC50020 */  lw         $a1, 0x20($t6)
    /* 234EC 800228EC AE000000 */  sw         $zero, 0x0($s0)
    /* 234F0 800228F0 50A00022 */  beql       $a1, $zero, .L8002297C
    /* 234F4 800228F4 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 234F8 800228F8 84AF0000 */  lh         $t7, 0x0($a1)
    /* 234FC 800228FC 2404FFFF */  addiu      $a0, $zero, -0x1
    /* 23500 80022900 00A01025 */  or         $v0, $a1, $zero
    /* 23504 80022904 508F001D */  beql       $a0, $t7, .L8002297C
    /* 23508 80022908 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 2350C 8002290C 84A30000 */  lh         $v1, 0x0($a1)
  .L80022910:
    /* 23510 80022910 54E30016 */  bnel       $a3, $v1, .L8002296C
    /* 23514 80022914 84430006 */   lh        $v1, 0x6($v0)
    /* 23518 80022918 84470004 */  lh         $a3, 0x4($v0)
    /* 2351C 8002291C 84460002 */  lh         $a2, 0x2($v0)
    /* 23520 80022920 24040044 */  addiu      $a0, $zero, 0x44
    /* 23524 80022924 28E10051 */  slti       $at, $a3, 0x51
    /* 23528 80022928 14200003 */  bnez       $at, .L80022938
    /* 2352C 8002292C AE070000 */   sw        $a3, 0x0($s0)
    /* 23530 80022930 24070050 */  addiu      $a3, $zero, 0x50
    /* 23534 80022934 AE070000 */  sw         $a3, 0x0($s0)
  .L80022938:
    /* 23538 80022938 93A80033 */  lbu        $t0, 0x33($sp)
    /* 2353C 8002293C 24050044 */  addiu      $a1, $zero, 0x44
    /* 23540 80022940 15000005 */  bnez       $t0, .L80022958
    /* 23544 80022944 00000000 */   nop
    /* 23548 80022948 0C0049B8 */  jal        queueReadFilePart
    /* 2354C 8002294C 8E040004 */   lw        $a0, 0x4($s0)
    /* 23550 80022950 1000000A */  b          .L8002297C
    /* 23554 80022954 8FBF001C */   lw        $ra, 0x1C($sp)
  .L80022958:
    /* 23558 80022958 0C00DC91 */  jal        romReadFilePart
    /* 2355C 8002295C 8E050004 */   lw        $a1, 0x4($s0)
    /* 23560 80022960 10000006 */  b          .L8002297C
    /* 23564 80022964 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 23568 80022968 84430006 */  lh         $v1, 0x6($v0)
  .L8002296C:
    /* 2356C 8002296C 24420006 */  addiu      $v0, $v0, 0x6
    /* 23570 80022970 1483FFE7 */  bne        $a0, $v1, .L80022910
    /* 23574 80022974 00000000 */   nop
    /* 23578 80022978 8FBF001C */  lw         $ra, 0x1C($sp)
  .L8002297C:
    /* 2357C 8002297C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 23580 80022980 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 23584 80022984 03E00008 */  jr         $ra
    /* 23588 80022988 00000000 */   nop
endlabel objLoadEvents

/* Reserves the weapon data buffer (0x400 bytes) of an object. */
glabel objAllocWeaponData
    /* 2358C 8002298C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 23590 80022990 AFA40018 */  sw         $a0, 0x18($sp)
    /* 23594 80022994 00E02025 */  or         $a0, $a3, $zero
    /* 23598 80022998 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 2359C 8002299C AFA60020 */  sw         $a2, 0x20($sp)
    /* 235A0 800229A0 14A00003 */  bnez       $a1, .L800229B0
    /* 235A4 800229A4 00000000 */   nop
    /* 235A8 800229A8 1000000B */  b          .L800229D8
    /* 235AC 800229AC 00801025 */   or        $v0, $a0, $zero
  .L800229B0:
    /* 235B0 800229B0 0C005E79 */  jal        mmAlign4
    /* 235B4 800229B4 00000000 */   nop
    /* 235B8 800229B8 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 235BC 800229BC 24440008 */  addiu      $a0, $v0, 0x8
    /* 235C0 800229C0 0C005E71 */  jal        mmAlign8
    /* 235C4 800229C4 ADC2005C */   sw        $v0, 0x5C($t6)
    /* 235C8 800229C8 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 235CC 800229CC 8DF8005C */  lw         $t8, 0x5C($t7)
    /* 235D0 800229D0 AF020004 */  sw         $v0, 0x4($t8)
    /* 235D4 800229D4 24420400 */  addiu      $v0, $v0, 0x400
  .L800229D8:
    /* 235D8 800229D8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 235DC 800229DC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 235E0 800229E0 03E00008 */  jr         $ra
    /* 235E4 800229E4 00000000 */   nop
endlabel objAllocWeaponData

/* Reads one entry of WEAPONDATA.bin (file 0x38). */
glabel objLoadWeaponData
    /* 235E8 800229E8 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 235EC 800229EC AFB00018 */  sw         $s0, 0x18($sp)
    /* 235F0 800229F0 00C08025 */  or         $s0, $a2, $zero
    /* 235F4 800229F4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 235F8 800229F8 AFA50024 */  sw         $a1, 0x24($sp)
    /* 235FC 800229FC 8C8E0050 */  lw         $t6, 0x50($a0)
    /* 23600 80022A00 8DC50028 */  lw         $a1, 0x28($t6)
    /* 23604 80022A04 AE000000 */  sw         $zero, 0x0($s0)
    /* 23608 80022A08 50A00022 */  beql       $a1, $zero, .L80022A94
    /* 2360C 80022A0C 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 23610 80022A10 84AF0000 */  lh         $t7, 0x0($a1)
    /* 23614 80022A14 2404FFFF */  addiu      $a0, $zero, -0x1
    /* 23618 80022A18 00A01025 */  or         $v0, $a1, $zero
    /* 2361C 80022A1C 508F001D */  beql       $a0, $t7, .L80022A94
    /* 23620 80022A20 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 23624 80022A24 84A30000 */  lh         $v1, 0x0($a1)
  .L80022A28:
    /* 23628 80022A28 54E30016 */  bnel       $a3, $v1, .L80022A84
    /* 2362C 80022A2C 84430006 */   lh        $v1, 0x6($v0)
    /* 23630 80022A30 84470004 */  lh         $a3, 0x4($v0)
    /* 23634 80022A34 84460002 */  lh         $a2, 0x2($v0)
    /* 23638 80022A38 24040038 */  addiu      $a0, $zero, 0x38
    /* 2363C 80022A3C 28E10401 */  slti       $at, $a3, 0x401
    /* 23640 80022A40 14200003 */  bnez       $at, .L80022A50
    /* 23644 80022A44 AE070000 */   sw        $a3, 0x0($s0)
    /* 23648 80022A48 24070400 */  addiu      $a3, $zero, 0x400
    /* 2364C 80022A4C AE070000 */  sw         $a3, 0x0($s0)
  .L80022A50:
    /* 23650 80022A50 93A80033 */  lbu        $t0, 0x33($sp)
    /* 23654 80022A54 24050038 */  addiu      $a1, $zero, 0x38
    /* 23658 80022A58 11000005 */  beqz       $t0, .L80022A70
    /* 2365C 80022A5C 00000000 */   nop
    /* 23660 80022A60 0C0049B8 */  jal        queueReadFilePart
    /* 23664 80022A64 8E040004 */   lw        $a0, 0x4($s0)
    /* 23668 80022A68 1000000A */  b          .L80022A94
    /* 2366C 80022A6C 8FBF001C */   lw        $ra, 0x1C($sp)
  .L80022A70:
    /* 23670 80022A70 0C00DC91 */  jal        romReadFilePart
    /* 23674 80022A74 8E050004 */   lw        $a1, 0x4($s0)
    /* 23678 80022A78 10000006 */  b          .L80022A94
    /* 2367C 80022A7C 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 23680 80022A80 84430006 */  lh         $v1, 0x6($v0)
  .L80022A84:
    /* 23684 80022A84 24420006 */  addiu      $v0, $v0, 0x6
    /* 23688 80022A88 1483FFE7 */  bne        $a0, $v1, .L80022A28
    /* 2368C 80022A8C 00000000 */   nop
    /* 23690 80022A90 8FBF001C */  lw         $ra, 0x1C($sp)
  .L80022A94:
    /* 23694 80022A94 8FB00018 */  lw         $s0, 0x18($sp)
    /* 23698 80022A98 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 2369C 80022A9C 03E00008 */  jr         $ra
    /* 236A0 80022AA0 00000000 */   nop
endlabel objLoadWeaponData

/* Finds an object definition in the cache or reads it from OBJECTS.bin (file 0x42). */
glabel objDefLoad
    /* 236A4 80022AA4 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 236A8 80022AA8 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 236AC 80022AAC AFB00018 */  sw         $s0, 0x18($sp)
    /* 236B0 80022AB0 AFA40030 */  sw         $a0, 0x30($sp)
    /* 236B4 80022AB4 3C0F800B */  lui        $t7, %hi(D_800B18F0)
    /* 236B8 80022AB8 8DEF18F0 */  lw         $t7, %lo(D_800B18F0)($t7)
    /* 236BC 80022ABC 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 236C0 80022AC0 3C18800B */  lui        $t8, %hi(D_800B1904)
    /* 236C4 80022AC4 8FB90030 */  lw         $t9, 0x30($sp)
    /* 236C8 80022AC8 01CF082A */  slt        $at, $t6, $t7
    /* 236CC 80022ACC 14200003 */  bnez       $at, .L80022ADC
    /* 236D0 80022AD0 00000000 */   nop
    /* 236D4 80022AD4 1000005F */  b          .L80022C54
    /* 236D8 80022AD8 00001025 */   or        $v0, $zero, $zero
  .L80022ADC:
    /* 236DC 80022ADC 8F181904 */  lw         $t8, %lo(D_800B1904)($t8)
    /* 236E0 80022AE0 8FA80030 */  lw         $t0, 0x30($sp)
    /* 236E4 80022AE4 3C0A800B */  lui        $t2, %hi(D_800B1900)
    /* 236E8 80022AE8 03191821 */  addu       $v1, $t8, $t9
    /* 236EC 80022AEC 90640000 */  lbu        $a0, 0x0($v1)
    /* 236F0 80022AF0 3C0F800B */  lui        $t7, %hi(D_800B18EC)
    /* 236F4 80022AF4 00087080 */  sll        $t6, $t0, 2
    /* 236F8 80022AF8 10800008 */  beqz       $a0, .L80022B1C
    /* 236FC 80022AFC 24890001 */   addiu     $t1, $a0, 0x1
    /* 23700 80022B00 A0690000 */  sb         $t1, 0x0($v1)
    /* 23704 80022B04 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 23708 80022B08 8D4A1900 */  lw         $t2, %lo(D_800B1900)($t2)
    /* 2370C 80022B0C 000B6080 */  sll        $t4, $t3, 2
    /* 23710 80022B10 014C6821 */  addu       $t5, $t2, $t4
    /* 23714 80022B14 1000004F */  b          .L80022C54
    /* 23718 80022B18 8DA20000 */   lw        $v0, 0x0($t5)
  .L80022B1C:
    /* 2371C 80022B1C 8DEF18EC */  lw         $t7, %lo(D_800B18EC)($t7)
    /* 23720 80022B20 2405000E */  addiu      $a1, $zero, 0xE
    /* 23724 80022B24 00003025 */  or         $a2, $zero, $zero
    /* 23728 80022B28 01EE1021 */  addu       $v0, $t7, $t6
    /* 2372C 80022B2C 8C430000 */  lw         $v1, 0x0($v0)
    /* 23730 80022B30 8C580004 */  lw         $t8, 0x4($v0)
    /* 23734 80022B34 AFAE0020 */  sw         $t6, 0x20($sp)
    /* 23738 80022B38 AFA30028 */  sw         $v1, 0x28($sp)
    /* 2373C 80022B3C 03032023 */  subu       $a0, $t8, $v1
    /* 23740 80022B40 0C005AAA */  jal        mmAlloc
    /* 23744 80022B44 AFA40024 */   sw        $a0, 0x24($sp)
    /* 23748 80022B48 8FA70024 */  lw         $a3, 0x24($sp)
    /* 2374C 80022B4C 1040003F */  beqz       $v0, .L80022C4C
    /* 23750 80022B50 00408025 */   or        $s0, $v0, $zero
    /* 23754 80022B54 24040042 */  addiu      $a0, $zero, 0x42
    /* 23758 80022B58 00402825 */  or         $a1, $v0, $zero
    /* 2375C 80022B5C 0C00DC91 */  jal        romReadFilePart
    /* 23760 80022B60 8FA60028 */   lw        $a2, 0x28($sp)
    /* 23764 80022B64 8E030020 */  lw         $v1, 0x20($s0)
    /* 23768 80022B68 10600002 */  beqz       $v1, .L80022B74
    /* 2376C 80022B6C 0203C821 */   addu      $t9, $s0, $v1
    /* 23770 80022B70 AE190020 */  sw         $t9, 0x20($s0)
  .L80022B74:
    /* 23774 80022B74 8E020024 */  lw         $v0, 0x24($s0)
    /* 23778 80022B78 10400002 */  beqz       $v0, .L80022B84
    /* 2377C 80022B7C 02024821 */   addu      $t1, $s0, $v0
    /* 23780 80022B80 AE090024 */  sw         $t1, 0x24($s0)
  .L80022B84:
    /* 23784 80022B84 8E020028 */  lw         $v0, 0x28($s0)
    /* 23788 80022B88 10400002 */  beqz       $v0, .L80022B94
    /* 2378C 80022B8C 02025821 */   addu      $t3, $s0, $v0
    /* 23790 80022B90 AE0B0028 */  sw         $t3, 0x28($s0)
  .L80022B94:
    /* 23794 80022B94 8E0A0008 */  lw         $t2, 0x8($s0)
    /* 23798 80022B98 8E0D000C */  lw         $t5, 0xC($s0)
    /* 2379C 80022B9C 8E0F0010 */  lw         $t7, 0x10($s0)
    /* 237A0 80022BA0 8E020018 */  lw         $v0, 0x18($s0)
    /* 237A4 80022BA4 020A6021 */  addu       $t4, $s0, $t2
    /* 237A8 80022BA8 020D7021 */  addu       $t6, $s0, $t5
    /* 237AC 80022BAC 020FC021 */  addu       $t8, $s0, $t7
    /* 237B0 80022BB0 AE0C0008 */  sw         $t4, 0x8($s0)
    /* 237B4 80022BB4 AE0E000C */  sw         $t6, 0xC($s0)
    /* 237B8 80022BB8 10400003 */  beqz       $v0, .L80022BC8
    /* 237BC 80022BBC AE180010 */   sw        $t8, 0x10($s0)
    /* 237C0 80022BC0 0202C821 */  addu       $t9, $s0, $v0
    /* 237C4 80022BC4 AE190018 */  sw         $t9, 0x18($s0)
  .L80022BC8:
    /* 237C8 80022BC8 8E020040 */  lw         $v0, 0x40($s0)
    /* 237CC 80022BCC 10400002 */  beqz       $v0, .L80022BD8
    /* 237D0 80022BD0 02024821 */   addu      $t1, $s0, $v0
    /* 237D4 80022BD4 AE090040 */  sw         $t1, 0x40($s0)
  .L80022BD8:
    /* 237D8 80022BD8 8E02001C */  lw         $v0, 0x1C($s0)
    /* 237DC 80022BDC 10400002 */  beqz       $v0, .L80022BE8
    /* 237E0 80022BE0 02025821 */   addu      $t3, $s0, $v0
    /* 237E4 80022BE4 AE0B001C */  sw         $t3, 0x1C($s0)
  .L80022BE8:
    /* 237E8 80022BE8 8E0A002C */  lw         $t2, 0x2C($s0)
    /* 237EC 80022BEC 86040078 */  lh         $a0, 0x78($s0)
    /* 237F0 80022BF0 AE000030 */  sw         $zero, 0x30($s0)
    /* 237F4 80022BF4 020A6021 */  addu       $t4, $s0, $t2
    /* 237F8 80022BF8 AE0C002C */  sw         $t4, 0x2C($s0)
    /* 237FC 80022BFC 04800006 */  bltz       $a0, .L80022C18
    /* 23800 80022C00 AE000034 */   sw        $zero, 0x34($s0)
    /* 23804 80022C04 0C008B40 */  jal        modLinesLoad
    /* 23808 80022C08 26050076 */   addiu     $a1, $s0, 0x76
    /* 2380C 80022C0C AE020030 */  sw         $v0, 0x30($s0)
    /* 23810 80022C10 0C0165AF */  jal        hitLinesFromObject
    /* 23814 80022C14 02002025 */   or        $a0, $s0, $zero
  .L80022C18:
    /* 23818 80022C18 3C0D800B */  lui        $t5, %hi(D_800B1900)
    /* 2381C 80022C1C 8DAD1900 */  lw         $t5, %lo(D_800B1900)($t5)
    /* 23820 80022C20 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 23824 80022C24 3C19800B */  lui        $t9, %hi(D_800B1904)
    /* 23828 80022C28 24180001 */  addiu      $t8, $zero, 0x1
    /* 2382C 80022C2C 01AE7821 */  addu       $t7, $t5, $t6
    /* 23830 80022C30 ADF00000 */  sw         $s0, 0x0($t7)
    /* 23834 80022C34 8FA90030 */  lw         $t1, 0x30($sp)
    /* 23838 80022C38 8F391904 */  lw         $t9, %lo(D_800B1904)($t9)
    /* 2383C 80022C3C 02001025 */  or         $v0, $s0, $zero
    /* 23840 80022C40 03295821 */  addu       $t3, $t9, $t1
    /* 23844 80022C44 10000003 */  b          .L80022C54
    /* 23848 80022C48 A1780000 */   sb        $t8, 0x0($t3)
  .L80022C4C:
    /* 2384C 80022C4C 10000001 */  b          .L80022C54
    /* 23850 80022C50 00001025 */   or        $v0, $zero, $zero
  .L80022C54:
    /* 23854 80022C54 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 23858 80022C58 8FB00018 */  lw         $s0, 0x18($sp)
    /* 2385C 80022C5C 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 23860 80022C60 03E00008 */  jr         $ra
    /* 23864 80022C64 00000000 */   nop
endlabel objDefLoad

/* Drops a reference to an object definition. */
glabel objFreeObjdef
    /* 23868 80022C68 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 2386C 80022C6C 3C05800B */  lui        $a1, %hi(D_800B1904)
    /* 23870 80022C70 24A51904 */  addiu      $a1, $a1, %lo(D_800B1904)
    /* 23874 80022C74 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 23878 80022C78 8CAE0000 */  lw         $t6, 0x0($a1)
    /* 2387C 80022C7C 01C41021 */  addu       $v0, $t6, $a0
    /* 23880 80022C80 90430000 */  lbu        $v1, 0x0($v0)
    /* 23884 80022C84 1060001A */  beqz       $v1, .L80022CF0
    /* 23888 80022C88 246FFFFF */   addiu     $t7, $v1, -0x1
    /* 2388C 80022C8C A04F0000 */  sb         $t7, 0x0($v0)
    /* 23890 80022C90 8CB80000 */  lw         $t8, 0x0($a1)
    /* 23894 80022C94 3C09800B */  lui        $t1, %hi(D_800B1900)
    /* 23898 80022C98 0304C821 */  addu       $t9, $t8, $a0
    /* 2389C 80022C9C 93280000 */  lbu        $t0, 0x0($t9)
    /* 238A0 80022CA0 55000014 */  bnel       $t0, $zero, .L80022CF4
    /* 238A4 80022CA4 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 238A8 80022CA8 8D291900 */  lw         $t1, %lo(D_800B1900)($t1)
    /* 238AC 80022CAC 00045080 */  sll        $t2, $a0, 2
    /* 238B0 80022CB0 012A5821 */  addu       $t3, $t1, $t2
    /* 238B4 80022CB4 8D660000 */  lw         $a2, 0x0($t3)
    /* 238B8 80022CB8 8CC50030 */  lw         $a1, 0x30($a2)
    /* 238BC 80022CBC 10A00004 */  beqz       $a1, .L80022CD0
    /* 238C0 80022CC0 00A02025 */   or        $a0, $a1, $zero
    /* 238C4 80022CC4 0C005CBA */  jal        mmFree
    /* 238C8 80022CC8 AFA6001C */   sw        $a2, 0x1C($sp)
    /* 238CC 80022CCC 8FA6001C */  lw         $a2, 0x1C($sp)
  .L80022CD0:
    /* 238D0 80022CD0 8CC40034 */  lw         $a0, 0x34($a2)
    /* 238D4 80022CD4 10800004 */  beqz       $a0, .L80022CE8
    /* 238D8 80022CD8 00000000 */   nop
    /* 238DC 80022CDC 0C005CBA */  jal        mmFree
    /* 238E0 80022CE0 AFA6001C */   sw        $a2, 0x1C($sp)
    /* 238E4 80022CE4 8FA6001C */  lw         $a2, 0x1C($sp)
  .L80022CE8:
    /* 238E8 80022CE8 0C005CBA */  jal        mmFree
    /* 238EC 80022CEC 00C02025 */   or        $a0, $a2, $zero
  .L80022CF0:
    /* 238F0 80022CF0 8FBF0014 */  lw         $ra, 0x14($sp)
  .L80022CF4:
    /* 238F4 80022CF4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 238F8 80022CF8 03E00008 */  jr         $ra
    /* 238FC 80022CFC 00000000 */   nop
endlabel objFreeObjdef

/* Reads the lines of a model from MODLINES.bin (files 0x3B, 0x3C), 20 bytes each. */
glabel modLinesLoad
    /* 23900 80022D00 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 23904 80022D04 AFB00018 */  sw         $s0, 0x18($sp)
    /* 23908 80022D08 00808025 */  or         $s0, $a0, $zero
    /* 2390C 80022D0C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 23910 80022D10 AFA5003C */  sw         $a1, 0x3C($sp)
    /* 23914 80022D14 AFA00034 */  sw         $zero, 0x34($sp)
    /* 23918 80022D18 0C00DCC4 */  jal        romFileSize
    /* 2391C 80022D1C 2404003C */   addiu     $a0, $zero, 0x3C
    /* 23920 80022D20 244EFFFC */  addiu      $t6, $v0, -0x4
    /* 23924 80022D24 000E7883 */  sra        $t7, $t6, 2
    /* 23928 80022D28 01F0082A */  slt        $at, $t7, $s0
    /* 2392C 80022D2C 10200003 */  beqz       $at, .L80022D3C
    /* 23930 80022D30 24040010 */   addiu     $a0, $zero, 0x10
    /* 23934 80022D34 10000023 */  b          .L80022DC4
    /* 23938 80022D38 00001025 */   or        $v0, $zero, $zero
  .L80022D3C:
    /* 2393C 80022D3C 2405001A */  addiu      $a1, $zero, 0x1A
    /* 23940 80022D40 0C005AAA */  jal        mmAlloc
    /* 23944 80022D44 00003025 */   or        $a2, $zero, $zero
    /* 23948 80022D48 AFA20028 */  sw         $v0, 0x28($sp)
    /* 2394C 80022D4C 2404003C */  addiu      $a0, $zero, 0x3C
    /* 23950 80022D50 00402825 */  or         $a1, $v0, $zero
    /* 23954 80022D54 00103080 */  sll        $a2, $s0, 2
    /* 23958 80022D58 0C00DC91 */  jal        romReadFilePart
    /* 2395C 80022D5C 24070008 */   addiu     $a3, $zero, 0x8
    /* 23960 80022D60 8FA70028 */  lw         $a3, 0x28($sp)
    /* 23964 80022D64 24050005 */  addiu      $a1, $zero, 0x5
    /* 23968 80022D68 8CE30000 */  lw         $v1, 0x0($a3)
    /* 2396C 80022D6C AFA30020 */  sw         $v1, 0x20($sp)
    /* 23970 80022D70 8CF80004 */  lw         $t8, 0x4($a3)
    /* 23974 80022D74 03038023 */  subu       $s0, $t8, $v1
    /* 23978 80022D78 1A00000A */  blez       $s0, .L80022DA4
    /* 2397C 80022D7C 02002025 */   or        $a0, $s0, $zero
    /* 23980 80022D80 0C005AAA */  jal        mmAlloc
    /* 23984 80022D84 00003025 */   or        $a2, $zero, $zero
    /* 23988 80022D88 AFA20034 */  sw         $v0, 0x34($sp)
    /* 2398C 80022D8C 2404003B */  addiu      $a0, $zero, 0x3B
    /* 23990 80022D90 00402825 */  or         $a1, $v0, $zero
    /* 23994 80022D94 8FA60020 */  lw         $a2, 0x20($sp)
    /* 23998 80022D98 0C00DC91 */  jal        romReadFilePart
    /* 2399C 80022D9C 02003825 */   or        $a3, $s0, $zero
    /* 239A0 80022DA0 8FA70028 */  lw         $a3, 0x28($sp)
  .L80022DA4:
    /* 239A4 80022DA4 0C005CBA */  jal        mmFree
    /* 239A8 80022DA8 00E02025 */   or        $a0, $a3, $zero
    /* 239AC 80022DAC 24010014 */  addiu      $at, $zero, 0x14
    /* 239B0 80022DB0 0201001B */  divu       $zero, $s0, $at
    /* 239B4 80022DB4 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 239B8 80022DB8 0000C812 */  mflo       $t9
    /* 239BC 80022DBC A5190000 */  sh         $t9, 0x0($t0)
    /* 239C0 80022DC0 8FA20034 */  lw         $v0, 0x34($sp)
  .L80022DC4:
    /* 239C4 80022DC4 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 239C8 80022DC8 8FB00018 */  lw         $s0, 0x18($sp)
    /* 239CC 80022DCC 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 239D0 80022DD0 03E00008 */  jr         $ra
    /* 239D4 80022DD4 00000000 */   nop
endlabel modLinesLoad

/* nothing but a return */
glabel objEmpty2DD8
    /* 239D8 80022DD8 AFA40000 */  sw         $a0, 0x0($sp)
    /* 239DC 80022DDC AFA50004 */  sw         $a1, 0x4($sp)
    /* 239E0 80022DE0 AFA60008 */  sw         $a2, 0x8($sp)
    /* 239E4 80022DE4 03E00008 */  jr         $ra
    /* 239E8 80022DE8 00000000 */   nop
endlabel objEmpty2DD8

/* returns how many object ids there are */
glabel objGetIdCount
    /* 239EC 80022DEC 3C02800B */  lui        $v0, %hi(D_800B190C)
    /* 239F0 80022DF0 8C42190C */  lw         $v0, %lo(D_800B190C)($v0)
    /* 239F4 80022DF4 03E00008 */  jr         $ra
    /* 239F8 80022DF8 00000000 */   nop
endlabel objGetIdCount

/* Is there an object behind this id in OBJINDEX.bin? */
glabel objIdExists
    /* 239FC 80022DFC 3C0E800B */  lui        $t6, %hi(D_800B190C)
    /* 23A00 80022E00 8DCE190C */  lw         $t6, %lo(D_800B190C)($t6)
    /* 23A04 80022E04 3C0F800B */  lui        $t7, %hi(D_800B1908)
    /* 23A08 80022E08 01C4082A */  slt        $at, $t6, $a0
    /* 23A0C 80022E0C 10200003 */  beqz       $at, .L80022E1C
    /* 23A10 80022E10 00000000 */   nop
    /* 23A14 80022E14 03E00008 */  jr         $ra
    /* 23A18 80022E18 00001025 */   or        $v0, $zero, $zero
  .L80022E1C:
    /* 23A1C 80022E1C 8DEF1908 */  lw         $t7, %lo(D_800B1908)($t7)
    /* 23A20 80022E20 0004C040 */  sll        $t8, $a0, 1
    /* 23A24 80022E24 01F8C821 */  addu       $t9, $t7, $t8
    /* 23A28 80022E28 87220000 */  lh         $v0, 0x0($t9)
    /* 23A2C 80022E2C 24480001 */  addiu      $t0, $v0, 0x1
    /* 23A30 80022E30 0008102B */  sltu       $v0, $zero, $t0
    /* 23A34 80022E34 03E00008 */  jr         $ra
    /* 23A38 80022E38 00000000 */   nop
endlabel objIdExists

/* field 0xA0 of an id's definition if it has flag 0x40; no caller */
glabel objIdGetFieldA0
    /* 23A3C 80022E3C 3C0E800B */  lui        $t6, %hi(D_800B190C)
    /* 23A40 80022E40 8DCE190C */  lw         $t6, %lo(D_800B190C)($t6)
    /* 23A44 80022E44 3C0F800B */  lui        $t7, %hi(D_800B1908)
    /* 23A48 80022E48 01C4082A */  slt        $at, $t6, $a0
    /* 23A4C 80022E4C 10200003 */  beqz       $at, .L80022E5C
    /* 23A50 80022E50 00000000 */   nop
    /* 23A54 80022E54 03E00008 */  jr         $ra
    /* 23A58 80022E58 00001025 */   or        $v0, $zero, $zero
  .L80022E5C:
    /* 23A5C 80022E5C 8DEF1908 */  lw         $t7, %lo(D_800B1908)($t7)
    /* 23A60 80022E60 0004C040 */  sll        $t8, $a0, 1
    /* 23A64 80022E64 2401FFFF */  addiu      $at, $zero, -0x1
    /* 23A68 80022E68 01F8C821 */  addu       $t9, $t7, $t8
    /* 23A6C 80022E6C 87240000 */  lh         $a0, 0x0($t9)
    /* 23A70 80022E70 3C08800B */  lui        $t0, %hi(D_800B18EC)
    /* 23A74 80022E74 14810003 */  bne        $a0, $at, .L80022E84
    /* 23A78 80022E78 00044880 */   sll       $t1, $a0, 2
    /* 23A7C 80022E7C 03E00008 */  jr         $ra
    /* 23A80 80022E80 00001025 */   or        $v0, $zero, $zero
  .L80022E84:
    /* 23A84 80022E84 8D0818EC */  lw         $t0, %lo(D_800B18EC)($t0)
    /* 23A88 80022E88 3C0C800B */  lui        $t4, %hi(D_800B18E8)
    /* 23A8C 80022E8C 8D8C18E8 */  lw         $t4, %lo(D_800B18E8)($t4)
    /* 23A90 80022E90 01095021 */  addu       $t2, $t0, $t1
    /* 23A94 80022E94 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 23A98 80022E98 2402FFFF */  addiu      $v0, $zero, -0x1
    /* 23A9C 80022E9C 016C1821 */  addu       $v1, $t3, $t4
    /* 23AA0 80022EA0 8C6D0044 */  lw         $t5, 0x44($v1)
    /* 23AA4 80022EA4 31AE0040 */  andi       $t6, $t5, 0x40
    /* 23AA8 80022EA8 11C00003 */  beqz       $t6, .L80022EB8
    /* 23AAC 80022EAC 00000000 */   nop
    /* 23AB0 80022EB0 03E00008 */  jr         $ra
    /* 23AB4 80022EB4 846200A0 */   lh        $v0, 0xA0($v1)
  .L80022EB8:
    /* 23AB8 80022EB8 03E00008 */  jr         $ra
    /* 23ABC 80022EBC 00000000 */   nop
endlabel objIdGetFieldA0

/* reads the kind field of an id's definition from the ROM; no caller */
glabel objIdGetKind
    /* 23AC0 80022EC0 27BDFF28 */  addiu      $sp, $sp, -0xD8
    /* 23AC4 80022EC4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 23AC8 80022EC8 00808025 */  or         $s0, $a0, $zero
    /* 23ACC 80022ECC AFBF001C */  sw         $ra, 0x1C($sp)
    /* 23AD0 80022ED0 3C0E800B */  lui        $t6, %hi(D_800B190C)
    /* 23AD4 80022ED4 8DCE190C */  lw         $t6, %lo(D_800B190C)($t6)
    /* 23AD8 80022ED8 3C0F800B */  lui        $t7, %hi(D_800B1908)
    /* 23ADC 80022EDC 01D0082A */  slt        $at, $t6, $s0
    /* 23AE0 80022EE0 10200003 */  beqz       $at, .L80022EF0
    /* 23AE4 80022EE4 00000000 */   nop
    /* 23AE8 80022EE8 10000025 */  b          .L80022F80
    /* 23AEC 80022EEC 00001025 */   or        $v0, $zero, $zero
  .L80022EF0:
    /* 23AF0 80022EF0 8DEF1908 */  lw         $t7, %lo(D_800B1908)($t7)
    /* 23AF4 80022EF4 0010C040 */  sll        $t8, $s0, 1
    /* 23AF8 80022EF8 2401FFFF */  addiu      $at, $zero, -0x1
    /* 23AFC 80022EFC 01F8C821 */  addu       $t9, $t7, $t8
    /* 23B00 80022F00 87300000 */  lh         $s0, 0x0($t9)
    /* 23B04 80022F04 27A80086 */  addiu      $t0, $sp, 0x86
    /* 23B08 80022F08 27A9002C */  addiu      $t1, $sp, 0x2C
    /* 23B0C 80022F0C 16010003 */  bne        $s0, $at, .L80022F1C
    /* 23B10 80022F10 01091023 */   subu      $v0, $t0, $t1
    /* 23B14 80022F14 1000001A */  b          .L80022F80
    /* 23B18 80022F18 00001025 */   or        $v0, $zero, $zero
  .L80022F1C:
    /* 23B1C 80022F1C 304A0001 */  andi       $t2, $v0, 0x1
    /* 23B20 80022F20 11400005 */  beqz       $t2, .L80022F38
    /* 23B24 80022F24 00001825 */   or        $v1, $zero, $zero
  .L80022F28:
    /* 23B28 80022F28 2442FFFF */  addiu      $v0, $v0, -0x1
    /* 23B2C 80022F2C 304B0001 */  andi       $t3, $v0, 0x1
    /* 23B30 80022F30 1560FFFD */  bnez       $t3, .L80022F28
    /* 23B34 80022F34 24630001 */   addiu     $v1, $v1, 0x1
  .L80022F38:
    /* 23B38 80022F38 3C0C800B */  lui        $t4, %hi(D_800B18EC)
    /* 23B3C 80022F3C 8D8C18EC */  lw         $t4, %lo(D_800B18EC)($t4)
    /* 23B40 80022F40 00106880 */  sll        $t5, $s0, 2
    /* 23B44 80022F44 3C04800B */  lui        $a0, %hi(D_800B18E4)
    /* 23B48 80022F48 018D7021 */  addu       $t6, $t4, $t5
    /* 23B4C 80022F4C 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 23B50 80022F50 AFA30020 */  sw         $v1, 0x20($sp)
    /* 23B54 80022F54 8C8418E4 */  lw         $a0, %lo(D_800B18E4)($a0)
    /* 23B58 80022F58 24050042 */  addiu      $a1, $zero, 0x42
    /* 23B5C 80022F5C 24070008 */  addiu      $a3, $zero, 0x8
    /* 23B60 80022F60 0C0049B8 */  jal        queueReadFilePart
    /* 23B64 80022F64 01E23021 */   addu      $a2, $t7, $v0
    /* 23B68 80022F68 8FA30020 */  lw         $v1, 0x20($sp)
    /* 23B6C 80022F6C 3C18800B */  lui        $t8, %hi(D_800B18E4)
    /* 23B70 80022F70 8F1818E4 */  lw         $t8, %lo(D_800B18E4)($t8)
    /* 23B74 80022F74 0003C840 */  sll        $t9, $v1, 1
    /* 23B78 80022F78 03194021 */  addu       $t0, $t8, $t9
    /* 23B7C 80022F7C 85020000 */  lh         $v0, 0x0($t0)
  .L80022F80:
    /* 23B80 80022F80 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 23B84 80022F84 8FB00018 */  lw         $s0, 0x18($sp)
    /* 23B88 80022F88 27BD00D8 */  addiu      $sp, $sp, 0xD8
    /* 23B8C 80022F8C 03E00008 */  jr         $ra
    /* 23B90 80022F90 00000000 */   nop
endlabel objIdGetKind

/* Object DLL export 4, then drop the DLL. */
glabel objRunFree
    /* 23B94 80022F94 27BDFEF0 */  addiu      $sp, $sp, -0x110
    /* 23B98 80022F98 AFB00020 */  sw         $s0, 0x20($sp)
    /* 23B9C 80022F9C 00808025 */  or         $s0, $a0, $zero
    /* 23BA0 80022FA0 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 23BA4 80022FA4 AFA50114 */  sw         $a1, 0x114($sp)
    /* 23BA8 80022FA8 8E0E0068 */  lw         $t6, 0x68($s0)
    /* 23BAC 80022FAC 11C0000F */  beqz       $t6, .L80022FEC
    /* 23BB0 80022FB0 24040004 */   addiu     $a0, $zero, 0x4
    /* 23BB4 80022FB4 0C0187E8 */  jal        diSetPhase
    /* 23BB8 80022FB8 86050046 */   lh        $a1, 0x46($s0)
    /* 23BBC 80022FBC 8E0F0068 */  lw         $t7, 0x68($s0)
    /* 23BC0 80022FC0 02002025 */  or         $a0, $s0, $zero
    /* 23BC4 80022FC4 8FA50114 */  lw         $a1, 0x114($sp)
    /* 23BC8 80022FC8 8DF80000 */  lw         $t8, 0x0($t7)
    /* 23BCC 80022FCC 8F190014 */  lw         $t9, 0x14($t8)
    /* 23BD0 80022FD0 0320F809 */  jalr       $t9
    /* 23BD4 80022FD4 00000000 */   nop
    /* 23BD8 80022FD8 24040004 */  addiu      $a0, $zero, 0x4
    /* 23BDC 80022FDC 0C0187E8 */  jal        diSetPhase
    /* 23BE0 80022FE0 2405FFFF */   addiu     $a1, $zero, -0x1
    /* 23BE4 80022FE4 0C003096 */  jal        dllFree
    /* 23BE8 80022FE8 8E040068 */   lw        $a0, 0x68($s0)
  .L80022FEC:
    /* 23BEC 80022FEC 3C0A8009 */  lui        $t2, %hi(gDLL_amsfx)
    /* 23BF0 80022FF0 8D4AC9A4 */  lw         $t2, %lo(gDLL_amsfx)($t2)
    /* 23BF4 80022FF4 02002025 */  or         $a0, $s0, $zero
    /* 23BF8 80022FF8 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 23BFC 80022FFC 8D790044 */  lw         $t9, 0x44($t3)
    /* 23C00 80023000 0320F809 */  jalr       $t9
    /* 23C04 80023004 00000000 */   nop
    /* 23C08 80023008 3C0C8009 */  lui        $t4, %hi(gDLL_amseq)
    /* 23C0C 8002300C 8D8CC99C */  lw         $t4, %lo(gDLL_amseq)($t4)
    /* 23C10 80023010 02002025 */  or         $a0, $s0, $zero
    /* 23C14 80023014 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 23C18 80023018 8DB90048 */  lw         $t9, 0x48($t5)
    /* 23C1C 8002301C 0320F809 */  jalr       $t9
    /* 23C20 80023020 00000000 */   nop
    /* 23C24 80023024 3C0E8009 */  lui        $t6, %hi(gDLL_expgfx)
    /* 23C28 80023028 8DCEC9B4 */  lw         $t6, %lo(gDLL_expgfx)($t6)
    /* 23C2C 8002302C 02002025 */  or         $a0, $s0, $zero
    /* 23C30 80023030 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 23C34 80023034 8DF90028 */  lw         $t9, 0x28($t7)
    /* 23C38 80023038 0320F809 */  jalr       $t9
    /* 23C3C 8002303C 00000000 */   nop
    /* 23C40 80023040 8E020050 */  lw         $v0, 0x50($s0)
    /* 23C44 80023044 5040000A */  beql       $v0, $zero, .L80023070
    /* 23C48 80023048 8C4B0044 */   lw        $t3, 0x44($v0)
    /* 23C4C 8002304C 8C580044 */  lw         $t8, 0x44($v0)
    /* 23C50 80023050 02002025 */  or         $a0, $s0, $zero
    /* 23C54 80023054 330A0010 */  andi       $t2, $t8, 0x10
    /* 23C58 80023058 51400005 */  beql       $t2, $zero, .L80023070
    /* 23C5C 8002305C 8C4B0044 */   lw        $t3, 0x44($v0)
    /* 23C60 80023060 0C00C420 */  jal        objFreeObjectType
    /* 23C64 80023064 24050038 */   addiu     $a1, $zero, 0x38
    /* 23C68 80023068 8E020050 */  lw         $v0, 0x50($s0)
    /* 23C6C 8002306C 8C4B0044 */  lw         $t3, 0x44($v0)
  .L80023070:
    /* 23C70 80023070 316C0040 */  andi       $t4, $t3, 0x40
    /* 23C74 80023074 11800033 */  beqz       $t4, .L80023144
    /* 23C78 80023078 02002025 */   or        $a0, $s0, $zero
    /* 23C7C 8002307C 0C00C420 */  jal        objFreeObjectType
    /* 23C80 80023080 24050007 */   addiu     $a1, $zero, 0x7
    /* 23C84 80023084 8FAD0114 */  lw         $t5, 0x114($sp)
    /* 23C88 80023088 3C08800B */  lui        $t0, %hi(D_800B1924)
    /* 23C8C 8002308C 25081924 */  addiu      $t0, $t0, %lo(D_800B1924)
    /* 23C90 80023090 55A0002D */  bnel       $t5, $zero, .L80023148
    /* 23C94 80023094 8FAE0114 */   lw        $t6, 0x114($sp)
    /* 23C98 80023098 8D0E0000 */  lw         $t6, 0x0($t0)
    /* 23C9C 8002309C 00003025 */  or         $a2, $zero, $zero
    /* 23CA0 800230A0 00002825 */  or         $a1, $zero, $zero
    /* 23CA4 800230A4 19C00018 */  blez       $t6, .L80023108
    /* 23CA8 800230A8 00001825 */   or        $v1, $zero, $zero
    /* 23CAC 800230AC 3C07800B */  lui        $a3, %hi(D_800B1920)
    /* 23CB0 800230B0 24E71920 */  addiu      $a3, $a3, %lo(D_800B1920)
    /* 23CB4 800230B4 27A40040 */  addiu      $a0, $sp, 0x40
    /* 23CB8 800230B8 8CEF0000 */  lw         $t7, 0x0($a3)
  .L800230BC:
    /* 23CBC 800230BC 01E3C821 */  addu       $t9, $t7, $v1
    /* 23CC0 800230C0 8F220000 */  lw         $v0, 0x0($t9)
    /* 23CC4 800230C4 8C580030 */  lw         $t8, 0x30($v0)
    /* 23CC8 800230C8 56180009 */  bnel       $s0, $t8, .L800230F0
    /* 23CCC 800230CC 8D0D0000 */   lw        $t5, 0x0($t0)
    /* 23CD0 800230D0 8C4A004C */  lw         $t2, 0x4C($v0)
    /* 23CD4 800230D4 00065880 */  sll        $t3, $a2, 2
    /* 23CD8 800230D8 AC400030 */  sw         $zero, 0x30($v0)
    /* 23CDC 800230DC 11400003 */  beqz       $t2, .L800230EC
    /* 23CE0 800230E0 008B6021 */   addu      $t4, $a0, $t3
    /* 23CE4 800230E4 AD820000 */  sw         $v0, 0x0($t4)
    /* 23CE8 800230E8 24C60001 */  addiu      $a2, $a2, 0x1
  .L800230EC:
    /* 23CEC 800230EC 8D0D0000 */  lw         $t5, 0x0($t0)
  .L800230F0:
    /* 23CF0 800230F0 24A50001 */  addiu      $a1, $a1, 0x1
    /* 23CF4 800230F4 24630004 */  addiu      $v1, $v1, 0x4
    /* 23CF8 800230F8 00AD082A */  slt        $at, $a1, $t5
    /* 23CFC 800230FC 5420FFEF */  bnel       $at, $zero, .L800230BC
    /* 23D00 80023100 8CEF0000 */   lw        $t7, 0x0($a3)
    /* 23D04 80023104 00002825 */  or         $a1, $zero, $zero
  .L80023108:
    /* 23D08 80023108 18C0000C */  blez       $a2, .L8002313C
    /* 23D0C 8002310C 27A20040 */   addiu     $v0, $sp, 0x40
  .L80023110:
    /* 23D10 80023110 8C440000 */  lw         $a0, 0x0($v0)
    /* 23D14 80023114 AFA60030 */  sw         $a2, 0x30($sp)
    /* 23D18 80023118 AFA50034 */  sw         $a1, 0x34($sp)
    /* 23D1C 8002311C 0C0088CE */  jal        objFreeObject
    /* 23D20 80023120 AFA2002C */   sw        $v0, 0x2C($sp)
    /* 23D24 80023124 8FA50034 */  lw         $a1, 0x34($sp)
    /* 23D28 80023128 8FA60030 */  lw         $a2, 0x30($sp)
    /* 23D2C 8002312C 8FA2002C */  lw         $v0, 0x2C($sp)
    /* 23D30 80023130 24A50001 */  addiu      $a1, $a1, 0x1
    /* 23D34 80023134 14A6FFF6 */  bne        $a1, $a2, .L80023110
    /* 23D38 80023138 24420004 */   addiu     $v0, $v0, 0x4
  .L8002313C:
    /* 23D3C 8002313C 0C0117D2 */  jal        mapCloseForObject
    /* 23D40 80023140 92040034 */   lbu       $a0, 0x34($s0)
  .L80023144:
    /* 23D44 80023144 8FAE0114 */  lw         $t6, 0x114($sp)
  .L80023148:
    /* 23D48 80023148 3C07800B */  lui        $a3, %hi(D_800B1920)
    /* 23D4C 8002314C 24E71920 */  addiu      $a3, $a3, %lo(D_800B1920)
    /* 23D50 80023150 15C00018 */  bnez       $t6, .L800231B4
    /* 23D54 80023154 00000000 */   nop
    /* 23D58 80023158 860F0044 */  lh         $t7, 0x44($s0)
    /* 23D5C 8002315C 24090010 */  addiu      $t1, $zero, 0x10
    /* 23D60 80023160 3C04800B */  lui        $a0, %hi(D_800B1924)
    /* 23D64 80023164 152F0013 */  bne        $t1, $t7, .L800231B4
    /* 23D68 80023168 00000000 */   nop
    /* 23D6C 8002316C 8C841924 */  lw         $a0, %lo(D_800B1924)($a0)
    /* 23D70 80023170 00002825 */  or         $a1, $zero, $zero
    /* 23D74 80023174 00001825 */  or         $v1, $zero, $zero
    /* 23D78 80023178 1880000E */  blez       $a0, .L800231B4
    /* 23D7C 8002317C 00000000 */   nop
  .L80023180:
    /* 23D80 80023180 8CF90000 */  lw         $t9, 0x0($a3)
    /* 23D84 80023184 24A50001 */  addiu      $a1, $a1, 0x1
    /* 23D88 80023188 0323C021 */  addu       $t8, $t9, $v1
    /* 23D8C 8002318C 8F020000 */  lw         $v0, 0x0($t8)
    /* 23D90 80023190 8C4A00C0 */  lw         $t2, 0xC0($v0)
    /* 23D94 80023194 560A0005 */  bnel       $s0, $t2, .L800231AC
    /* 23D98 80023198 00A4082A */   slt       $at, $a1, $a0
    /* 23D9C 8002319C AC4000C0 */  sw         $zero, 0xC0($v0)
    /* 23DA0 800231A0 3C04800B */  lui        $a0, %hi(D_800B1924)
    /* 23DA4 800231A4 8C841924 */  lw         $a0, %lo(D_800B1924)($a0)
    /* 23DA8 800231A8 00A4082A */  slt        $at, $a1, $a0
  .L800231AC:
    /* 23DAC 800231AC 1420FFF4 */  bnez       $at, .L80023180
    /* 23DB0 800231B0 24630004 */   addiu     $v1, $v1, 0x4
  .L800231B4:
    /* 23DB4 800231B4 3C04800B */  lui        $a0, %hi(D_800B1924)
    /* 23DB8 800231B8 8C841924 */  lw         $a0, %lo(D_800B1924)($a0)
    /* 23DBC 800231BC 24090010 */  addiu      $t1, $zero, 0x10
    /* 23DC0 800231C0 00004025 */  or         $t0, $zero, $zero
    /* 23DC4 800231C4 18800015 */  blez       $a0, .L8002321C
    /* 23DC8 800231C8 00002825 */   or        $a1, $zero, $zero
    /* 23DCC 800231CC 24060001 */  addiu      $a2, $zero, 0x1
  .L800231D0:
    /* 23DD0 800231D0 8CEB0000 */  lw         $t3, 0x0($a3)
    /* 23DD4 800231D4 25080001 */  addiu      $t0, $t0, 0x1
    /* 23DD8 800231D8 01656021 */  addu       $t4, $t3, $a1
    /* 23DDC 800231DC 8D820000 */  lw         $v0, 0x0($t4)
    /* 23DE0 800231E0 844D0044 */  lh         $t5, 0x44($v0)
    /* 23DE4 800231E4 552D000A */  bnel       $t1, $t5, .L80023210
    /* 23DE8 800231E8 0104082A */   slt       $at, $t0, $a0
    /* 23DEC 800231EC 8C4300B8 */  lw         $v1, 0xB8($v0)
    /* 23DF0 800231F0 8C6E0000 */  lw         $t6, 0x0($v1)
    /* 23DF4 800231F4 560E0006 */  bnel       $s0, $t6, .L80023210
    /* 23DF8 800231F8 0104082A */   slt       $at, $t0, $a0
    /* 23DFC 800231FC AC600000 */  sw         $zero, 0x0($v1)
    /* 23E00 80023200 A066009C */  sb         $a2, 0x9C($v1)
    /* 23E04 80023204 3C04800B */  lui        $a0, %hi(D_800B1924)
    /* 23E08 80023208 8C841924 */  lw         $a0, %lo(D_800B1924)($a0)
    /* 23E0C 8002320C 0104082A */  slt        $at, $t0, $a0
  .L80023210:
    /* 23E10 80023210 1420FFEF */  bnez       $at, .L800231D0
    /* 23E14 80023214 24A50004 */   addiu     $a1, $a1, 0x4
    /* 23E18 80023218 00004025 */  or         $t0, $zero, $zero
  .L8002321C:
    /* 23E1C 8002321C 8E020050 */  lw         $v0, 0x50($s0)
    /* 23E20 80023220 02002025 */  or         $a0, $s0, $zero
    /* 23E24 80023224 24050009 */  addiu      $a1, $zero, 0x9
    /* 23E28 80023228 804F005E */  lb         $t7, 0x5E($v0)
    /* 23E2C 8002322C 59E00006 */  blezl      $t7, .L80023248
    /* 23E30 80023230 90590087 */   lbu       $t9, 0x87($v0)
    /* 23E34 80023234 0C00C420 */  jal        objFreeObjectType
    /* 23E38 80023238 AFA8003C */   sw        $t0, 0x3C($sp)
    /* 23E3C 8002323C 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 23E40 80023240 8E020050 */  lw         $v0, 0x50($s0)
    /* 23E44 80023244 90590087 */  lbu        $t9, 0x87($v0)
  .L80023248:
    /* 23E48 80023248 240A0002 */  addiu      $t2, $zero, 0x2
    /* 23E4C 8002324C 3C0C8009 */  lui        $t4, %hi(gDLL_newlfx)
    /* 23E50 80023250 33380010 */  andi       $t8, $t9, 0x10
    /* 23E54 80023254 53000014 */  beql       $t8, $zero, .L800232A8
    /* 23E58 80023258 8E020064 */   lw        $v0, 0x64($s0)
    /* 23E5C 8002325C A3AA00F6 */  sb         $t2, 0xF6($sp)
    /* 23E60 80023260 A7A000F2 */  sh         $zero, 0xF2($sp)
    /* 23E64 80023264 920B00D6 */  lbu        $t3, 0xD6($s0)
    /* 23E68 80023268 8D8CC9A8 */  lw         $t4, %lo(gDLL_newlfx)($t4)
    /* 23E6C 8002326C A3A000FF */  sb         $zero, 0xFF($sp)
    /* 23E70 80023270 AFA8003C */  sw         $t0, 0x3C($sp)
    /* 23E74 80023274 AFA00014 */  sw         $zero, 0x14($sp)
    /* 23E78 80023278 AFA00010 */  sw         $zero, 0x10($sp)
    /* 23E7C 8002327C A7AB00F4 */  sh         $t3, 0xF4($sp)
    /* 23E80 80023280 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 23E84 80023284 02002025 */  or         $a0, $s0, $zero
    /* 23E88 80023288 02002825 */  or         $a1, $s0, $zero
    /* 23E8C 8002328C 8DB90004 */  lw         $t9, 0x4($t5)
    /* 23E90 80023290 27A600E4 */  addiu      $a2, $sp, 0xE4
    /* 23E94 80023294 00003825 */  or         $a3, $zero, $zero
    /* 23E98 80023298 0320F809 */  jalr       $t9
    /* 23E9C 8002329C 00000000 */   nop
    /* 23EA0 800232A0 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 23EA4 800232A4 8E020064 */  lw         $v0, 0x64($s0)
  .L800232A8:
    /* 23EA8 800232A8 50400019 */  beql       $v0, $zero, .L80023310
    /* 23EAC 800232AC 8E0400CC */   lw        $a0, 0xCC($s0)
    /* 23EB0 800232B0 8E0E0050 */  lw         $t6, 0x50($s0)
    /* 23EB4 800232B4 24010001 */  addiu      $at, $zero, 0x1
    /* 23EB8 800232B8 24040001 */  addiu      $a0, $zero, 0x1
    /* 23EBC 800232BC 85CF0048 */  lh         $t7, 0x48($t6)
    /* 23EC0 800232C0 55E10006 */  bnel       $t7, $at, .L800232DC
    /* 23EC4 800232C4 8C440004 */   lw        $a0, 0x4($v0)
    /* 23EC8 800232C8 0C01365D */  jal        shadowSetChanged
    /* 23ECC 800232CC AFA8003C */   sw        $t0, 0x3C($sp)
    /* 23ED0 800232D0 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 23ED4 800232D4 8E020064 */  lw         $v0, 0x64($s0)
    /* 23ED8 800232D8 8C440004 */  lw         $a0, 0x4($v0)
  .L800232DC:
    /* 23EDC 800232DC 50800006 */  beql       $a0, $zero, .L800232F8
    /* 23EE0 800232E0 8C440008 */   lw        $a0, 0x8($v0)
    /* 23EE4 800232E4 0C00F690 */  jal        texFreeTexture
    /* 23EE8 800232E8 AFA8003C */   sw        $t0, 0x3C($sp)
    /* 23EEC 800232EC 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 23EF0 800232F0 8E020064 */  lw         $v0, 0x64($s0)
    /* 23EF4 800232F4 8C440008 */  lw         $a0, 0x8($v0)
  .L800232F8:
    /* 23EF8 800232F8 50800005 */  beql       $a0, $zero, .L80023310
    /* 23EFC 800232FC 8E0400CC */   lw        $a0, 0xCC($s0)
    /* 23F00 80023300 0C00F690 */  jal        texFreeTexture
    /* 23F04 80023304 AFA8003C */   sw        $t0, 0x3C($sp)
    /* 23F08 80023308 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 23F0C 8002330C 8E0400CC */  lw         $a0, 0xCC($s0)
  .L80023310:
    /* 23F10 80023310 50800006 */  beql       $a0, $zero, .L8002332C
    /* 23F14 80023314 8E180050 */   lw        $t8, 0x50($s0)
    /* 23F18 80023318 0C005CBA */  jal        mmFree
    /* 23F1C 8002331C AFA8003C */   sw        $t0, 0x3C($sp)
    /* 23F20 80023320 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 23F24 80023324 AE0000CC */  sw         $zero, 0xCC($s0)
    /* 23F28 80023328 8E180050 */  lw         $t8, 0x50($s0)
  .L8002332C:
    /* 23F2C 8002332C 00002825 */  or         $a1, $zero, $zero
    /* 23F30 80023330 8303005D */  lb         $v1, 0x5D($t8)
    /* 23F34 80023334 18600010 */  blez       $v1, .L80023378
    /* 23F38 80023338 00000000 */   nop
  .L8002333C:
    /* 23F3C 8002333C 8E0A007C */  lw         $t2, 0x7C($s0)
    /* 23F40 80023340 01455821 */  addu       $t3, $t2, $a1
    /* 23F44 80023344 8D620000 */  lw         $v0, 0x0($t3)
    /* 23F48 80023348 10400008 */  beqz       $v0, .L8002336C
    /* 23F4C 8002334C 00402025 */   or        $a0, $v0, $zero
    /* 23F50 80023350 AFA30038 */  sw         $v1, 0x38($sp)
    /* 23F54 80023354 AFA50028 */  sw         $a1, 0x28($sp)
    /* 23F58 80023358 0C006280 */  jal        ModFreeModel
    /* 23F5C 8002335C AFA8003C */   sw        $t0, 0x3C($sp)
    /* 23F60 80023360 8FA30038 */  lw         $v1, 0x38($sp)
    /* 23F64 80023364 8FA50028 */  lw         $a1, 0x28($sp)
    /* 23F68 80023368 8FA8003C */  lw         $t0, 0x3C($sp)
  .L8002336C:
    /* 23F6C 8002336C 25080001 */  addiu      $t0, $t0, 0x1
    /* 23F70 80023370 1503FFF2 */  bne        $t0, $v1, .L8002333C
    /* 23F74 80023374 24A50004 */   addiu     $a1, $a1, 0x4
  .L80023378:
    /* 23F78 80023378 0C008B1A */  jal        objFreeObjdef
    /* 23F7C 8002337C 86040048 */   lh        $a0, 0x48($s0)
    /* 23F80 80023380 860400B4 */  lh         $a0, 0xB4($s0)
    /* 23F84 80023384 8FAC0114 */  lw         $t4, 0x114($sp)
    /* 23F88 80023388 0482000B */  bltzl      $a0, .L800233B8
    /* 23F8C 8002338C 860F0006 */   lh        $t7, 0x6($s0)
    /* 23F90 80023390 15800008 */  bnez       $t4, .L800233B4
    /* 23F94 80023394 3C0D8009 */   lui       $t5, %hi(gDLL_animseq)
    /* 23F98 80023398 8DADC97C */  lw         $t5, %lo(gDLL_animseq)($t5)
    /* 23F9C 8002339C 8DB90000 */  lw         $t9, 0x0($t5)
    /* 23FA0 800233A0 8F39004C */  lw         $t9, 0x4C($t9)
    /* 23FA4 800233A4 0320F809 */  jalr       $t9
    /* 23FA8 800233A8 00000000 */   nop
    /* 23FAC 800233AC 240EFFFF */  addiu      $t6, $zero, -0x1
    /* 23FB0 800233B0 A60E00B4 */  sh         $t6, 0xB4($s0)
  .L800233B4:
    /* 23FB4 800233B4 860F0006 */  lh         $t7, 0x6($s0)
  .L800233B8:
    /* 23FB8 800233B8 31F82000 */  andi       $t8, $t7, 0x2000
    /* 23FBC 800233BC 13000006 */  beqz       $t8, .L800233D8
    /* 23FC0 800233C0 00000000 */   nop
    /* 23FC4 800233C4 8E04004C */  lw         $a0, 0x4C($s0)
    /* 23FC8 800233C8 10800003 */  beqz       $a0, .L800233D8
    /* 23FCC 800233CC 00000000 */   nop
    /* 23FD0 800233D0 0C005CBA */  jal        mmFree
    /* 23FD4 800233D4 00000000 */   nop
  .L800233D8:
    /* 23FD8 800233D8 0C005CBA */  jal        mmFree
    /* 23FDC 800233DC 02002025 */   or        $a0, $s0, $zero
    /* 23FE0 800233E0 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 23FE4 800233E4 8FB00020 */  lw         $s0, 0x20($sp)
    /* 23FE8 800233E8 27BD0110 */  addiu      $sp, $sp, 0x110
    /* 23FEC 800233EC 03E00008 */  jr         $ra
    /* 23FF0 800233F0 00000000 */   nop
endlabel objRunFree

/* Allocates and fills in an empty placement record for objSetupObject. */
glabel objNewPlacement
    /* 23FF4 800233F4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 23FF8 800233F8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 23FFC 800233FC AFA40020 */  sw         $a0, 0x20($sp)
    /* 24000 80023400 AFA50024 */  sw         $a1, 0x24($sp)
    /* 24004 80023404 8FA40020 */  lw         $a0, 0x20($sp)
    /* 24008 80023408 2405000E */  addiu      $a1, $zero, 0xE
    /* 2400C 8002340C 0C005AAA */  jal        mmAlloc
    /* 24010 80023410 00003025 */   or        $a2, $zero, $zero
    /* 24014 80023414 00402025 */  or         $a0, $v0, $zero
    /* 24018 80023418 8FA50020 */  lw         $a1, 0x20($sp)
    /* 2401C 8002341C 0C01F3F8 */  jal        bzero
    /* 24020 80023420 AFA2001C */   sw        $v0, 0x1C($sp)
    /* 24024 80023424 8FA2001C */  lw         $v0, 0x1C($sp)
    /* 24028 80023428 240EFFFF */  addiu      $t6, $zero, -0x1
    /* 2402C 8002342C 240F0064 */  addiu      $t7, $zero, 0x64
    /* 24030 80023430 24180032 */  addiu      $t8, $zero, 0x32
    /* 24034 80023434 24190008 */  addiu      $t9, $zero, 0x8
    /* 24038 80023438 24080004 */  addiu      $t0, $zero, 0x4
    /* 2403C 8002343C AC4E0014 */  sw         $t6, 0x14($v0)
    /* 24040 80023440 A04F0006 */  sb         $t7, 0x6($v0)
    /* 24044 80023444 A0580007 */  sb         $t8, 0x7($v0)
    /* 24048 80023448 A0590004 */  sb         $t9, 0x4($v0)
    /* 2404C 8002344C A0480005 */  sb         $t0, 0x5($v0)
    /* 24050 80023450 8FA90024 */  lw         $t1, 0x24($sp)
    /* 24054 80023454 A4490000 */  sh         $t1, 0x0($v0)
    /* 24058 80023458 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 2405C 8002345C 03E00008 */  jr         $ra
    /* 24060 80023460 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel objNewPlacement

/* Deletes the player object and creates the other character at the same place. */
glabel objSwitchPlayer
    /* 24064 80023464 27BDFFA8 */  addiu      $sp, $sp, -0x58
    /* 24068 80023468 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 2406C 8002346C AFB00020 */  sw         $s0, 0x20($sp)
    /* 24070 80023470 AFA40058 */  sw         $a0, 0x58($sp)
    /* 24074 80023474 0C008E45 */  jal        objGetPlayer
    /* 24078 80023478 00000000 */   nop
    /* 2407C 8002347C 3C0E8009 */  lui        $t6, %hi(gDLL_gameplay)
    /* 24080 80023480 8DCEC9F4 */  lw         $t6, %lo(gDLL_gameplay)($t6)
    /* 24084 80023484 00408025 */  or         $s0, $v0, $zero
    /* 24088 80023488 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 2408C 8002348C 8DF90074 */  lw         $t9, 0x74($t7)
    /* 24090 80023490 0320F809 */  jalr       $t9
    /* 24094 80023494 00000000 */   nop
    /* 24098 80023498 8FA30058 */  lw         $v1, 0x58($sp)
    /* 2409C 8002349C 3C188009 */  lui        $t8, %hi(gDLL_gameplay)
    /* 240A0 800234A0 5062005D */  beql       $v1, $v0, .L80023618
    /* 240A4 800234A4 8FBF0024 */   lw        $ra, 0x24($sp)
    /* 240A8 800234A8 8F18C9F4 */  lw         $t8, %lo(gDLL_gameplay)($t8)
    /* 240AC 800234AC 306400FF */  andi       $a0, $v1, 0xFF
    /* 240B0 800234B0 8F080000 */  lw         $t0, 0x0($t8)
    /* 240B4 800234B4 8D190078 */  lw         $t9, 0x78($t0)
    /* 240B8 800234B8 0320F809 */  jalr       $t9
    /* 240BC 800234BC 00000000 */   nop
    /* 240C0 800234C0 52000008 */  beql       $s0, $zero, .L800234E4
    /* 240C4 800234C4 44807000 */   mtc1      $zero, $f14
    /* 240C8 800234C8 0C0088CE */  jal        objFreeObject
    /* 240CC 800234CC 02002025 */   or        $a0, $s0, $zero
    /* 240D0 800234D0 C602000C */  lwc1       $f2, 0xC($s0)
    /* 240D4 800234D4 C60C0010 */  lwc1       $f12, 0x10($s0)
    /* 240D8 800234D8 10000005 */  b          .L800234F0
    /* 240DC 800234DC C60E0014 */   lwc1      $f14, 0x14($s0)
    /* 240E0 800234E0 44807000 */  mtc1       $zero, $f14
  .L800234E4:
    /* 240E4 800234E4 00000000 */  nop
    /* 240E8 800234E8 46007086 */  mov.s      $f2, $f14
    /* 240EC 800234EC 46007306 */  mov.s      $f12, $f14
  .L800234F0:
    /* 240F0 800234F0 8FA90058 */  lw         $t1, 0x58($sp)
    /* 240F4 800234F4 00002025 */  or         $a0, $zero, $zero
    /* 240F8 800234F8 27B00038 */  addiu      $s0, $sp, 0x38
    /* 240FC 800234FC 05200029 */  bltz       $t1, .L800235A4
    /* 24100 80023500 24050018 */   addiu     $a1, $zero, 0x18
    /* 24104 80023504 02002025 */  or         $a0, $s0, $zero
    /* 24108 80023508 E7A20034 */  swc1       $f2, 0x34($sp)
    /* 2410C 8002350C E7AC0030 */  swc1       $f12, 0x30($sp)
    /* 24110 80023510 0C01F3F8 */  jal        bzero
    /* 24114 80023514 E7AE002C */   swc1      $f14, 0x2C($sp)
    /* 24118 80023518 8FAF0058 */  lw         $t7, 0x58($sp)
    /* 2411C 8002351C 3C088009 */  lui        $t0, %hi(D_80091664)
    /* 24120 80023520 C7A20034 */  lwc1       $f2, 0x34($sp)
    /* 24124 80023524 000FC040 */  sll        $t8, $t7, 1
    /* 24128 80023528 01184021 */  addu       $t0, $t0, $t8
    /* 2412C 8002352C C7AC0030 */  lwc1       $f12, 0x30($sp)
    /* 24130 80023530 C7AE002C */  lwc1       $f14, 0x2C($sp)
    /* 24134 80023534 85081664 */  lh         $t0, %lo(D_80091664)($t0)
    /* 24138 80023538 240AFFFF */  addiu      $t2, $zero, -0x1
    /* 2413C 8002353C 240B0001 */  addiu      $t3, $zero, 0x1
    /* 24140 80023540 240C0004 */  addiu      $t4, $zero, 0x4
    /* 24144 80023544 240D00FF */  addiu      $t5, $zero, 0xFF
    /* 24148 80023548 240E0064 */  addiu      $t6, $zero, 0x64
    /* 2414C 8002354C 24190018 */  addiu      $t9, $zero, 0x18
    /* 24150 80023550 AFAA004C */  sw         $t2, 0x4C($sp)
    /* 24154 80023554 A3A0003B */  sb         $zero, 0x3B($sp)
    /* 24158 80023558 A3AB003C */  sb         $t3, 0x3C($sp)
    /* 2415C 8002355C A3AC003D */  sb         $t4, 0x3D($sp)
    /* 24160 80023560 A3AD003E */  sb         $t5, 0x3E($sp)
    /* 24164 80023564 A3AE003F */  sb         $t6, 0x3F($sp)
    /* 24168 80023568 A3B9003A */  sb         $t9, 0x3A($sp)
    /* 2416C 8002356C 02002025 */  or         $a0, $s0, $zero
    /* 24170 80023570 24050001 */  addiu      $a1, $zero, 0x1
    /* 24174 80023574 2406FFFF */  addiu      $a2, $zero, -0x1
    /* 24178 80023578 2407FFFF */  addiu      $a3, $zero, -0x1
    /* 2417C 8002357C AFA00010 */  sw         $zero, 0x10($sp)
    /* 24180 80023580 E7A20040 */  swc1       $f2, 0x40($sp)
    /* 24184 80023584 E7AC0044 */  swc1       $f12, 0x44($sp)
    /* 24188 80023588 E7AE0048 */  swc1       $f14, 0x48($sp)
    /* 2418C 8002358C 0C0084FB */  jal        objSetupObject
    /* 24190 80023590 A7A80038 */   sh        $t0, 0x38($sp)
    /* 24194 80023594 C7A20034 */  lwc1       $f2, 0x34($sp)
    /* 24198 80023598 C7AC0030 */  lwc1       $f12, 0x30($sp)
    /* 2419C 8002359C C7AE002C */  lwc1       $f14, 0x2C($sp)
    /* 241A0 800235A0 00402025 */  or         $a0, $v0, $zero
  .L800235A4:
    /* 241A4 800235A4 3C014248 */  lui        $at, (0x42480000 >> 16)
    /* 241A8 800235A8 3C098009 */  lui        $t1, %hi(gDLL_camcontrol)
    /* 241AC 800235AC 44810000 */  mtc1       $at, $f0
    /* 241B0 800235B0 8D29C978 */  lw         $t1, %lo(gDLL_camcontrol)($t1)
    /* 241B4 800235B4 AFA40028 */  sw         $a0, 0x28($sp)
    /* 241B8 800235B8 46001101 */  sub.s      $f4, $f2, $f0
    /* 241BC 800235BC 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 241C0 800235C0 44066000 */  mfc1       $a2, $f12
    /* 241C4 800235C4 46007181 */  sub.s      $f6, $f14, $f0
    /* 241C8 800235C8 8D590004 */  lw         $t9, 0x4($t2)
    /* 241CC 800235CC 44052000 */  mfc1       $a1, $f4
    /* 241D0 800235D0 44073000 */  mfc1       $a3, $f6
    /* 241D4 800235D4 0320F809 */  jalr       $t9
    /* 241D8 800235D8 00000000 */   nop
    /* 241DC 800235DC 3C0B8009 */  lui        $t3, %hi(gDLL_amsfx)
    /* 241E0 800235E0 8D6BC9A4 */  lw         $t3, %lo(gDLL_amsfx)($t3)
    /* 241E4 800235E4 8FA40028 */  lw         $a0, 0x28($sp)
    /* 241E8 800235E8 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 241EC 800235EC 8D990008 */  lw         $t9, 0x8($t4)
    /* 241F0 800235F0 0320F809 */  jalr       $t9
    /* 241F4 800235F4 00000000 */   nop
    /* 241F8 800235F8 3C0D8009 */  lui        $t5, %hi(gDLL_amseq)
    /* 241FC 800235FC 8DADC99C */  lw         $t5, %lo(gDLL_amseq)($t5)
    /* 24200 80023600 8FA40028 */  lw         $a0, 0x28($sp)
    /* 24204 80023604 8DAE0000 */  lw         $t6, 0x0($t5)
    /* 24208 80023608 8DD90010 */  lw         $t9, 0x10($t6)
    /* 2420C 8002360C 0320F809 */  jalr       $t9
    /* 24210 80023610 00000000 */   nop
    /* 24214 80023614 8FBF0024 */  lw         $ra, 0x24($sp)
  .L80023618:
    /* 24218 80023618 8FB00020 */  lw         $s0, 0x20($sp)
    /* 2421C 8002361C 27BD0058 */  addiu      $sp, $sp, 0x58
    /* 24220 80023620 03E00008 */  jr         $ra
    /* 24224 80023624 00000000 */   nop
endlabel objSwitchPlayer

/* After a map change: creates the player at the saved position and sets up the camera. */
glabel objSpawnPlayer
    /* 24228 80023628 27BDFFA0 */  addiu      $sp, $sp, -0x60
    /* 2422C 8002362C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 24230 80023630 0C012009 */  jal        mapGetType
    /* 24234 80023634 00000000 */   nop
    /* 24238 80023638 24010002 */  addiu      $at, $zero, 0x2
    /* 2423C 8002363C 10410003 */  beq        $v0, $at, .L8002364C
    /* 24240 80023640 24010003 */   addiu     $at, $zero, 0x3
    /* 24244 80023644 14410005 */  bne        $v0, $at, .L8002365C
    /* 24248 80023648 3C0E8009 */   lui       $t6, %hi(gDLL_gameplay)
  .L8002364C:
    /* 2424C 8002364C 0C008312 */  jal        objFreeAll
    /* 24250 80023650 00000000 */   nop
    /* 24254 80023654 1000008C */  b          .L80023888
    /* 24258 80023658 8FBF0024 */   lw        $ra, 0x24($sp)
  .L8002365C:
    /* 2425C 8002365C 8DCEC9F4 */  lw         $t6, %lo(gDLL_gameplay)($t6)
    /* 24260 80023660 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 24264 80023664 8DF90074 */  lw         $t9, 0x74($t7)
    /* 24268 80023668 0320F809 */  jalr       $t9
    /* 2426C 8002366C 00000000 */   nop
    /* 24270 80023670 3C188009 */  lui        $t8, %hi(gDLL_gameplay)
    /* 24274 80023674 8F18C9F4 */  lw         $t8, %lo(gDLL_gameplay)($t8)
    /* 24278 80023678 AFA2002C */  sw         $v0, 0x2C($sp)
    /* 2427C 8002367C 8F080000 */  lw         $t0, 0x0($t8)
    /* 24280 80023680 8D190090 */  lw         $t9, 0x90($t0)
    /* 24284 80023684 0320F809 */  jalr       $t9
    /* 24288 80023688 00000000 */   nop
    /* 2428C 8002368C AFA2003C */  sw         $v0, 0x3C($sp)
    /* 24290 80023690 C4440000 */  lwc1       $f4, 0x0($v0)
    /* 24294 80023694 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 24298 80023698 27A40040 */  addiu      $a0, $sp, 0x40
    /* 2429C 8002369C E7A40038 */  swc1       $f4, 0x38($sp)
    /* 242A0 800236A0 C4460004 */  lwc1       $f6, 0x4($v0)
    /* 242A4 800236A4 E7A60034 */  swc1       $f6, 0x34($sp)
    /* 242A8 800236A8 C4480008 */  lwc1       $f8, 0x8($v0)
    /* 242AC 800236AC AFA0005C */  sw         $zero, 0x5C($sp)
    /* 242B0 800236B0 05200023 */  bltz       $t1, .L80023740
    /* 242B4 800236B4 E7A80030 */   swc1      $f8, 0x30($sp)
    /* 242B8 800236B8 0C01F3F8 */  jal        bzero
    /* 242BC 800236BC 24050018 */   addiu     $a1, $zero, 0x18
    /* 242C0 800236C0 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 242C4 800236C4 3C088009 */  lui        $t0, %hi(D_80091664)
    /* 242C8 800236C8 C7AA0038 */  lwc1       $f10, 0x38($sp)
    /* 242CC 800236CC 000FC040 */  sll        $t8, $t7, 1
    /* 242D0 800236D0 01184021 */  addu       $t0, $t0, $t8
    /* 242D4 800236D4 85081664 */  lh         $t0, %lo(D_80091664)($t0)
    /* 242D8 800236D8 C7B00034 */  lwc1       $f16, 0x34($sp)
    /* 242DC 800236DC C7B20030 */  lwc1       $f18, 0x30($sp)
    /* 242E0 800236E0 240AFFFF */  addiu      $t2, $zero, -0x1
    /* 242E4 800236E4 240B0001 */  addiu      $t3, $zero, 0x1
    /* 242E8 800236E8 240C0004 */  addiu      $t4, $zero, 0x4
    /* 242EC 800236EC 240D00FF */  addiu      $t5, $zero, 0xFF
    /* 242F0 800236F0 240E0064 */  addiu      $t6, $zero, 0x64
    /* 242F4 800236F4 24190018 */  addiu      $t9, $zero, 0x18
    /* 242F8 800236F8 AFAA0054 */  sw         $t2, 0x54($sp)
    /* 242FC 800236FC A3A00043 */  sb         $zero, 0x43($sp)
    /* 24300 80023700 A3AB0044 */  sb         $t3, 0x44($sp)
    /* 24304 80023704 A3AC0045 */  sb         $t4, 0x45($sp)
    /* 24308 80023708 A3AD0046 */  sb         $t5, 0x46($sp)
    /* 2430C 8002370C A3AE0047 */  sb         $t6, 0x47($sp)
    /* 24310 80023710 A3B90042 */  sb         $t9, 0x42($sp)
    /* 24314 80023714 27A40040 */  addiu      $a0, $sp, 0x40
    /* 24318 80023718 24050001 */  addiu      $a1, $zero, 0x1
    /* 2431C 8002371C 2406FFFF */  addiu      $a2, $zero, -0x1
    /* 24320 80023720 2407FFFF */  addiu      $a3, $zero, -0x1
    /* 24324 80023724 AFA00010 */  sw         $zero, 0x10($sp)
    /* 24328 80023728 E7AA0048 */  swc1       $f10, 0x48($sp)
    /* 2432C 8002372C A7A80040 */  sh         $t0, 0x40($sp)
    /* 24330 80023730 E7B0004C */  swc1       $f16, 0x4C($sp)
    /* 24334 80023734 0C0084FB */  jal        objSetupObject
    /* 24338 80023738 E7B20050 */   swc1      $f18, 0x50($sp)
    /* 2433C 8002373C AFA2005C */  sw         $v0, 0x5C($sp)
  .L80023740:
    /* 24340 80023740 8FA9003C */  lw         $t1, 0x3C($sp)
    /* 24344 80023744 812A000C */  lb         $t2, 0xC($t1)
    /* 24348 80023748 000A5E00 */  sll        $t3, $t2, 24
    /* 2434C 8002374C 0C005844 */  jal        mathSinF
    /* 24350 80023750 000B2403 */   sra       $a0, $t3, 16
    /* 24354 80023754 3C014270 */  lui        $at, (0x42700000 >> 16)
    /* 24358 80023758 44812000 */  mtc1       $at, $f4
    /* 2435C 8002375C 3C014220 */  lui        $at, (0x42200000 >> 16)
    /* 24360 80023760 C7A80038 */  lwc1       $f8, 0x38($sp)
    /* 24364 80023764 46040182 */  mul.s      $f6, $f0, $f4
    /* 24368 80023768 44819000 */  mtc1       $at, $f18
    /* 2436C 8002376C C7B00034 */  lwc1       $f16, 0x34($sp)
    /* 24370 80023770 3C028009 */  lui        $v0, %hi(D_80091668)
    /* 24374 80023774 8FAD003C */  lw         $t5, 0x3C($sp)
    /* 24378 80023778 46128100 */  add.s      $f4, $f16, $f18
    /* 2437C 8002377C 24421668 */  addiu      $v0, $v0, %lo(D_80091668)
    /* 24380 80023780 46083280 */  add.s      $f10, $f6, $f8
    /* 24384 80023784 E444000C */  swc1       $f4, 0xC($v0)
    /* 24388 80023788 E44A0008 */  swc1       $f10, 0x8($v0)
    /* 2438C 8002378C 81AE000C */  lb         $t6, 0xC($t5)
    /* 24390 80023790 000E7E00 */  sll        $t7, $t6, 24
    /* 24394 80023794 0C005851 */  jal        mathCosF
    /* 24398 80023798 000F2403 */   sra       $a0, $t7, 16
    /* 2439C 8002379C 3C014270 */  lui        $at, (0x42700000 >> 16)
    /* 243A0 800237A0 44813000 */  mtc1       $at, $f6
    /* 243A4 800237A4 C7AA0030 */  lwc1       $f10, 0x30($sp)
    /* 243A8 800237A8 3C028009 */  lui        $v0, %hi(D_80091668)
    /* 243AC 800237AC 46060202 */  mul.s      $f8, $f0, $f6
    /* 243B0 800237B0 24421668 */  addiu      $v0, $v0, %lo(D_80091668)
    /* 243B4 800237B4 3C088009 */  lui        $t0, %hi(gDLL_camcontrol)
    /* 243B8 800237B8 8C450008 */  lw         $a1, 0x8($v0)
    /* 243BC 800237BC 8C46000C */  lw         $a2, 0xC($v0)
    /* 243C0 800237C0 8FA4005C */  lw         $a0, 0x5C($sp)
    /* 243C4 800237C4 460A4400 */  add.s      $f16, $f8, $f10
    /* 243C8 800237C8 E4500010 */  swc1       $f16, 0x10($v0)
    /* 243CC 800237CC 8D08C978 */  lw         $t0, %lo(gDLL_camcontrol)($t0)
    /* 243D0 800237D0 8C470010 */  lw         $a3, 0x10($v0)
    /* 243D4 800237D4 8D190000 */  lw         $t9, 0x0($t0)
    /* 243D8 800237D8 8F390004 */  lw         $t9, 0x4($t9)
    /* 243DC 800237DC 0320F809 */  jalr       $t9
    /* 243E0 800237E0 00000000 */   nop
    /* 243E4 800237E4 3C0A8009 */  lui        $t2, %hi(gDLL_camcontrol)
    /* 243E8 800237E8 8D4AC978 */  lw         $t2, %lo(gDLL_camcontrol)($t2)
    /* 243EC 800237EC 3C028009 */  lui        $v0, %hi(D_80091668)
    /* 243F0 800237F0 24421668 */  addiu      $v0, $v0, %lo(D_80091668)
    /* 243F4 800237F4 240900FF */  addiu      $t1, $zero, 0xFF
    /* 243F8 800237F8 AFA90018 */  sw         $t1, 0x18($sp)
    /* 243FC 800237FC AFA20010 */  sw         $v0, 0x10($sp)
    /* 24400 80023800 AFA00014 */  sw         $zero, 0x14($sp)
    /* 24404 80023804 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 24408 80023808 24040054 */  addiu      $a0, $zero, 0x54
    /* 2440C 8002380C 00002825 */  or         $a1, $zero, $zero
    /* 24410 80023810 8D79001C */  lw         $t9, 0x1C($t3)
    /* 24414 80023814 00003025 */  or         $a2, $zero, $zero
    /* 24418 80023818 24070020 */  addiu      $a3, $zero, 0x20
    /* 2441C 8002381C 0320F809 */  jalr       $t9
    /* 24420 80023820 00000000 */   nop
    /* 24424 80023824 3C0C8009 */  lui        $t4, %hi(gDLL_camcontrol)
    /* 24428 80023828 8D8CC978 */  lw         $t4, %lo(gDLL_camcontrol)($t4)
    /* 2442C 8002382C 24040001 */  addiu      $a0, $zero, 0x1
    /* 24430 80023830 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 24434 80023834 8DB90008 */  lw         $t9, 0x8($t5)
    /* 24438 80023838 0320F809 */  jalr       $t9
    /* 2443C 8002383C 00000000 */   nop
    /* 24440 80023840 3C0E8009 */  lui        $t6, %hi(gDLL_amsfx)
    /* 24444 80023844 8DCEC9A4 */  lw         $t6, %lo(gDLL_amsfx)($t6)
    /* 24448 80023848 8FA4005C */  lw         $a0, 0x5C($sp)
    /* 2444C 8002384C 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 24450 80023850 8DF90008 */  lw         $t9, 0x8($t7)
    /* 24454 80023854 0320F809 */  jalr       $t9
    /* 24458 80023858 00000000 */   nop
    /* 2445C 8002385C 3C188009 */  lui        $t8, %hi(gDLL_amseq)
    /* 24460 80023860 8F18C99C */  lw         $t8, %lo(gDLL_amseq)($t8)
    /* 24464 80023864 8FA4005C */  lw         $a0, 0x5C($sp)
    /* 24468 80023868 8F080000 */  lw         $t0, 0x0($t8)
    /* 2446C 8002386C 8D190010 */  lw         $t9, 0x10($t0)
    /* 24470 80023870 0320F809 */  jalr       $t9
    /* 24474 80023874 00000000 */   nop
    /* 24478 80023878 3C01800B */  lui        $at, %hi(D_800B1988)
    /* 2447C 8002387C 0C01299F */  jal        trackUpdateViewpoints
    /* 24480 80023880 AC201988 */   sw        $zero, %lo(D_800B1988)($at)
    /* 24484 80023884 8FBF0024 */  lw         $ra, 0x24($sp)
  .L80023888:
    /* 24488 80023888 27BD0060 */  addiu      $sp, $sp, 0x60
    /* 2448C 8002388C 03E00008 */  jr         $ra
    /* 24490 80023890 00000000 */   nop
endlabel objSpawnPlayer

/* Creates an object at the place of another from a fixed record with the given object number. */
glabel objCreateSidekick
    /* 24494 80023894 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 24498 80023898 AFA40020 */  sw         $a0, 0x20($sp)
    /* 2449C 8002389C 3C048009 */  lui        $a0, %hi(D_80091688)
    /* 244A0 800238A0 24841688 */  addiu      $a0, $a0, %lo(D_80091688)
    /* 244A4 800238A4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 244A8 800238A8 AFA50024 */  sw         $a1, 0x24($sp)
    /* 244AC 800238AC 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 244B0 800238B0 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 244B4 800238B4 8FB80020 */  lw         $t8, 0x20($sp)
    /* 244B8 800238B8 8DC2004C */  lw         $v0, 0x4C($t6)
    /* 244BC 800238BC A48F0000 */  sh         $t7, 0x0($a0)
    /* 244C0 800238C0 C7040018 */  lwc1       $f4, 0x18($t8)
    /* 244C4 800238C4 8FB90020 */  lw         $t9, 0x20($sp)
    /* 244C8 800238C8 8FA80020 */  lw         $t0, 0x20($sp)
    /* 244CC 800238CC E4840008 */  swc1       $f4, 0x8($a0)
    /* 244D0 800238D0 C726001C */  lwc1       $f6, 0x1C($t9)
    /* 244D4 800238D4 24050001 */  addiu      $a1, $zero, 0x1
    /* 244D8 800238D8 2406FFFF */  addiu      $a2, $zero, -0x1
    /* 244DC 800238DC E486000C */  swc1       $f6, 0xC($a0)
    /* 244E0 800238E0 C5080020 */  lwc1       $f8, 0x20($t0)
    /* 244E4 800238E4 2407FFFF */  addiu      $a3, $zero, -0x1
    /* 244E8 800238E8 E4880010 */  swc1       $f8, 0x10($a0)
    /* 244EC 800238EC 90490018 */  lbu        $t1, 0x18($v0)
    /* 244F0 800238F0 A0890018 */  sb         $t1, 0x18($a0)
    /* 244F4 800238F4 904A0019 */  lbu        $t2, 0x19($v0)
    /* 244F8 800238F8 AFA00010 */  sw         $zero, 0x10($sp)
    /* 244FC 800238FC 0C0084FB */  jal        objSetupObject
    /* 24500 80023900 A08A0019 */   sb        $t2, 0x19($a0)
    /* 24504 80023904 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 24508 80023908 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 2450C 8002390C 03E00008 */  jr         $ra
    /* 24510 80023910 00000000 */   nop
endlabel objCreateSidekick

/* The current player object. */
glabel objGetPlayer
    /* 24514 80023914 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 24518 80023918 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 2451C 8002391C 00002025 */  or         $a0, $zero, $zero
    /* 24520 80023920 0C00C479 */  jal        objGetGroup
    /* 24524 80023924 27A50018 */   addiu     $a1, $sp, 0x18
    /* 24528 80023928 8FA40018 */  lw         $a0, 0x18($sp)
    /* 2452C 8002392C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 24530 80023930 50800004 */  beql       $a0, $zero, .L80023944
    /* 24534 80023934 00001025 */   or        $v0, $zero, $zero
    /* 24538 80023938 10000002 */  b          .L80023944
    /* 2453C 8002393C 8C420000 */   lw        $v0, 0x0($v0)
    /* 24540 80023940 00001025 */  or         $v0, $zero, $zero
  .L80023944:
    /* 24544 80023944 03E00008 */  jr         $ra
    /* 24548 80023948 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel objGetPlayer

/* first object of group 1, which Tricky and Kyte join */
glabel objGetSidekick
    /* 2454C 8002394C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 24550 80023950 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 24554 80023954 24040001 */  addiu      $a0, $zero, 0x1
    /* 24558 80023958 0C00C479 */  jal        objGetGroup
    /* 2455C 8002395C 27A50018 */   addiu     $a1, $sp, 0x18
    /* 24560 80023960 8FA40018 */  lw         $a0, 0x18($sp)
    /* 24564 80023964 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 24568 80023968 50800004 */  beql       $a0, $zero, .L8002397C
    /* 2456C 8002396C 00001025 */   or        $v0, $zero, $zero
    /* 24570 80023970 10000002 */  b          .L8002397C
    /* 24574 80023974 8C420000 */   lw        $v0, 0x0($v0)
    /* 24578 80023978 00001025 */  or         $v0, $zero, $zero
  .L8002397C:
    /* 2457C 8002397C 03E00008 */  jr         $ra
    /* 24580 80023980 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel objGetSidekick

/* sets the map number of an object (+0xAC) to -1 */
glabel objLeaveMap
    /* 24584 80023984 240EFFFF */  addiu      $t6, $zero, -0x1
    /* 24588 80023988 A08E00AC */  sb         $t6, 0xAC($a0)
    /* 2458C 8002398C 03E00008 */  jr         $ra
    /* 24590 80023990 00000000 */   nop
endlabel objLeaveMap

/* Stores the map number at the object's position in 0xAC. */
glabel objUpdateMap
    /* 24594 80023994 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 24598 80023998 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 2459C 8002399C C48C000C */  lwc1       $f12, 0xC($a0)
    /* 245A0 800239A0 C48E0014 */  lwc1       $f14, 0x14($a0)
    /* 245A4 800239A4 0C011204 */  jal        trackGetMapAt
    /* 245A8 800239A8 AFA40018 */   sw        $a0, 0x18($sp)
    /* 245AC 800239AC 8FA40018 */  lw         $a0, 0x18($sp)
    /* 245B0 800239B0 A08200AC */  sb         $v0, 0xAC($a0)
    /* 245B4 800239B4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 245B8 800239B8 03E00008 */  jr         $ra
    /* 245BC 800239BC 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel objUpdateMap

/* Adds a vector to an object's position. */
glabel objMove
    /* 245C0 800239C0 44856000 */  mtc1       $a1, $f12
    /* 245C4 800239C4 44867000 */  mtc1       $a2, $f14
    /* 245C8 800239C8 AFA7000C */  sw         $a3, 0xC($sp)
    /* 245CC 800239CC C484000C */  lwc1       $f4, 0xC($a0)
    /* 245D0 800239D0 C4880010 */  lwc1       $f8, 0x10($a0)
    /* 245D4 800239D4 C4900014 */  lwc1       $f16, 0x14($a0)
    /* 245D8 800239D8 460C2180 */  add.s      $f6, $f4, $f12
    /* 245DC 800239DC 00001025 */  or         $v0, $zero, $zero
    /* 245E0 800239E0 460E4280 */  add.s      $f10, $f8, $f14
    /* 245E4 800239E4 E486000C */  swc1       $f6, 0xC($a0)
    /* 245E8 800239E8 E48A0010 */  swc1       $f10, 0x10($a0)
    /* 245EC 800239EC C7B2000C */  lwc1       $f18, 0xC($sp)
    /* 245F0 800239F0 46128100 */  add.s      $f4, $f16, $f18
    /* 245F4 800239F4 E4840014 */  swc1       $f4, 0x14($a0)
    /* 245F8 800239F8 03E00008 */  jr         $ra
    /* 245FC 800239FC 00000000 */   nop
endlabel objMove

/* sets +0xAE, the key objSortForUpdate sorts by */
glabel objSetOrder
    /* 24600 80023A00 AFA50004 */  sw         $a1, 0x4($sp)
    /* 24604 80023A04 00057600 */  sll        $t6, $a1, 24
    /* 24608 80023A08 000E2E03 */  sra        $a1, $t6, 24
    /* 2460C 80023A0C A08500AE */  sb         $a1, 0xAE($a0)
    /* 24610 80023A10 03E00008 */  jr         $ra
    /* 24614 80023A14 00000000 */   nop
endlabel objSetOrder

/* Asks for another of the object's models. */
glabel objSetModelNo
    /* 24618 80023A18 948E00B0 */  lhu        $t6, 0xB0($a0)
    /* 2461C 80023A1C 809800AD */  lb         $t8, 0xAD($a0)
    /* 24620 80023A20 31CFF0FF */  andi       $t7, $t6, 0xF0FF
    /* 24624 80023A24 10B80012 */  beq        $a1, $t8, .L80023A70
    /* 24628 80023A28 A48F00B0 */   sh        $t7, 0xB0($a0)
    /* 2462C 80023A2C 04A30004 */  bgezl      $a1, .L80023A40
    /* 24630 80023A30 8C990050 */   lw        $t9, 0x50($a0)
    /* 24634 80023A34 10000007 */  b          .L80023A54
    /* 24638 80023A38 00002825 */   or        $a1, $zero, $zero
    /* 2463C 80023A3C 8C990050 */  lw         $t9, 0x50($a0)
  .L80023A40:
    /* 24640 80023A40 8322005D */  lb         $v0, 0x5D($t9)
    /* 24644 80023A44 00A2082A */  slt        $at, $a1, $v0
    /* 24648 80023A48 54200003 */  bnel       $at, $zero, .L80023A58
    /* 2464C 80023A4C 948800B0 */   lhu       $t0, 0xB0($a0)
    /* 24650 80023A50 2445FFFF */  addiu      $a1, $v0, -0x1
  .L80023A54:
    /* 24654 80023A54 948800B0 */  lhu        $t0, 0xB0($a0)
  .L80023A58:
    /* 24658 80023A58 00055A00 */  sll        $t3, $a1, 8
    /* 2465C 80023A5C 316C0700 */  andi       $t4, $t3, 0x700
    /* 24660 80023A60 350A0800 */  ori        $t2, $t0, 0x800
    /* 24664 80023A64 A48A00B0 */  sh         $t2, 0xB0($a0)
    /* 24668 80023A68 014C6825 */  or         $t5, $t2, $t4
    /* 2466C 80023A6C A48D00B0 */  sh         $t5, 0xB0($a0)
  .L80023A70:
    /* 24670 80023A70 03E00008 */  jr         $ra
    /* 24674 80023A74 00000000 */   nop
endlabel objSetModelNo

/* Carries out objSetModelNo before drawing. */
glabel objApplyModelNo
    /* 24678 80023A78 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 2467C 80023A7C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 24680 80023A80 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 24684 80023A84 AFA60020 */  sw         $a2, 0x20($sp)
    /* 24688 80023A88 2408FFFF */  addiu      $t0, $zero, -0x1
    /* 2468C 80023A8C 948300B0 */  lhu        $v1, 0xB0($a0)
    /* 24690 80023A90 8C98007C */  lw         $t8, 0x7C($a0)
    /* 24694 80023A94 00003825 */  or         $a3, $zero, $zero
    /* 24698 80023A98 306E0700 */  andi       $t6, $v1, 0x700
    /* 2469C 80023A9C 000E1A03 */  sra        $v1, $t6, 8
    /* 246A0 80023AA0 0003C880 */  sll        $t9, $v1, 2
    /* 246A4 80023AA4 03194821 */  addu       $t1, $t8, $t9
    /* 246A8 80023AA8 8D220000 */  lw         $v0, 0x0($t1)
    /* 246AC 80023AAC 944A0034 */  lhu        $t2, 0x34($v0)
    /* 246B0 80023AB0 314CFFF0 */  andi       $t4, $t2, 0xFFF0
    /* 246B4 80023AB4 A44C0034 */  sh         $t4, 0x34($v0)
    /* 246B8 80023AB8 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 246BC 80023ABC 95AE0034 */  lhu        $t6, 0x34($t5)
    /* 246C0 80023AC0 31CF0007 */  andi       $t7, $t6, 0x7
    /* 246C4 80023AC4 018FC025 */  or         $t8, $t4, $t7
    /* 246C8 80023AC8 A4580034 */  sh         $t8, 0x34($v0)
    /* 246CC 80023ACC 848500A0 */  lh         $a1, 0xA0($a0)
    /* 246D0 80023AD0 A08300AD */  sb         $v1, 0xAD($a0)
    /* 246D4 80023AD4 A48800A0 */  sh         $t0, 0xA0($a0)
    /* 246D8 80023AD8 A48800A2 */  sh         $t0, 0xA2($a0)
    /* 246DC 80023ADC 8C860098 */  lw         $a2, 0x98($a0)
    /* 246E0 80023AE0 0C008F4C */  jal        objSetAnim
    /* 246E4 80023AE4 AFA40018 */   sw        $a0, 0x18($sp)
    /* 246E8 80023AE8 8FA40018 */  lw         $a0, 0x18($sp)
    /* 246EC 80023AEC 240B0001 */  addiu      $t3, $zero, 0x1
    /* 246F0 80023AF0 8C820054 */  lw         $v0, 0x54($a0)
    /* 246F4 80023AF4 5040000A */  beql       $v0, $zero, .L80023B20
    /* 246F8 80023AF8 948D00B0 */   lhu       $t5, 0xB0($a0)
    /* 246FC 80023AFC 9059005A */  lbu        $t9, 0x5A($v0)
    /* 24700 80023B00 240A0002 */  addiu      $t2, $zero, 0x2
    /* 24704 80023B04 33290010 */  andi       $t1, $t9, 0x10
    /* 24708 80023B08 51200004 */  beql       $t1, $zero, .L80023B1C
    /* 2470C 80023B0C A04B009E */   sb        $t3, 0x9E($v0)
    /* 24710 80023B10 A04A009F */  sb         $t2, 0x9F($v0)
    /* 24714 80023B14 8C820054 */  lw         $v0, 0x54($a0)
    /* 24718 80023B18 A04B009E */  sb         $t3, 0x9E($v0)
  .L80023B1C:
    /* 2471C 80023B1C 948D00B0 */  lhu        $t5, 0xB0($a0)
  .L80023B20:
    /* 24720 80023B20 31AEF0FF */  andi       $t6, $t5, 0xF0FF
    /* 24724 80023B24 A48E00B0 */  sh         $t6, 0xB0($a0)
    /* 24728 80023B28 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 2472C 80023B2C 03E00008 */  jr         $ra
    /* 24730 80023B30 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel objApplyModelNo

/* Adds an object to the list of effect boxes. */
glabel objAddEffectBox
    /* 24734 80023B34 3C03800B */  lui        $v1, %hi(D_800B1930)
    /* 24738 80023B38 24631930 */  addiu      $v1, $v1, %lo(D_800B1930)
    /* 2473C 80023B3C 80620000 */  lb         $v0, 0x0($v1)
    /* 24740 80023B40 3C01800B */  lui        $at, %hi(D_800B1938)
    /* 24744 80023B44 00027080 */  sll        $t6, $v0, 2
    /* 24748 80023B48 002E0821 */  addu       $at, $at, $t6
    /* 2474C 80023B4C AC241938 */  sw         $a0, %lo(D_800B1938)($at)
    /* 24750 80023B50 244F0001 */  addiu      $t7, $v0, 0x1
    /* 24754 80023B54 A06F0000 */  sb         $t7, 0x0($v1)
    /* 24758 80023B58 03E00008 */  jr         $ra
    /* 2475C 80023B5C 00000000 */   nop
endlabel objAddEffectBox

/* Takes an object out of the list of effect boxes. */
glabel objFreeEffectBox
    /* 24760 80023B60 3C06800B */  lui        $a2, %hi(D_800B1930)
    /* 24764 80023B64 24C61930 */  addiu      $a2, $a2, %lo(D_800B1930)
    /* 24768 80023B68 80C30000 */  lb         $v1, 0x0($a2)
    /* 2476C 80023B6C 00001025 */  or         $v0, $zero, $zero
    /* 24770 80023B70 3C0E800B */  lui        $t6, %hi(D_800B1938)
    /* 24774 80023B74 1860000E */  blez       $v1, .L80023BB0
    /* 24778 80023B78 00000000 */   nop
    /* 2477C 80023B7C 8DCE1938 */  lw         $t6, %lo(D_800B1938)($t6)
    /* 24780 80023B80 3C05800B */  lui        $a1, %hi(D_800B1938)
    /* 24784 80023B84 24A51938 */  addiu      $a1, $a1, %lo(D_800B1938)
    /* 24788 80023B88 108E0009 */  beq        $a0, $t6, .L80023BB0
    /* 2478C 80023B8C 00000000 */   nop
    /* 24790 80023B90 24420001 */  addiu      $v0, $v0, 0x1
  .L80023B94:
    /* 24794 80023B94 0043082A */  slt        $at, $v0, $v1
    /* 24798 80023B98 10200005 */  beqz       $at, .L80023BB0
    /* 2479C 80023B9C 00027880 */   sll       $t7, $v0, 2
    /* 247A0 80023BA0 00AFC021 */  addu       $t8, $a1, $t7
    /* 247A4 80023BA4 8F190000 */  lw         $t9, 0x0($t8)
    /* 247A8 80023BA8 5499FFFA */  bnel       $a0, $t9, .L80023B94
    /* 247AC 80023BAC 24420001 */   addiu     $v0, $v0, 0x1
  .L80023BB0:
    /* 247B0 80023BB0 1043000F */  beq        $v0, $v1, .L80023BF0
    /* 247B4 80023BB4 2464FFFF */   addiu     $a0, $v1, -0x1
    /* 247B8 80023BB8 0044082A */  slt        $at, $v0, $a0
    /* 247BC 80023BBC 1020000B */  beqz       $at, .L80023BEC
    /* 247C0 80023BC0 00024080 */   sll       $t0, $v0, 2
    /* 247C4 80023BC4 3C09800B */  lui        $t1, %hi(D_800B1938)
    /* 247C8 80023BC8 25291938 */  addiu      $t1, $t1, %lo(D_800B1938)
    /* 247CC 80023BCC 00045080 */  sll        $t2, $a0, 2
    /* 247D0 80023BD0 01492821 */  addu       $a1, $t2, $t1
    /* 247D4 80023BD4 01091821 */  addu       $v1, $t0, $t1
  .L80023BD8:
    /* 247D8 80023BD8 8C6B0004 */  lw         $t3, 0x4($v1)
    /* 247DC 80023BDC 24630004 */  addiu      $v1, $v1, 0x4
    /* 247E0 80023BE0 0065082B */  sltu       $at, $v1, $a1
    /* 247E4 80023BE4 1420FFFC */  bnez       $at, .L80023BD8
    /* 247E8 80023BE8 AC6BFFFC */   sw        $t3, -0x4($v1)
  .L80023BEC:
    /* 247EC 80023BEC A0C40000 */  sb         $a0, 0x0($a2)
  .L80023BF0:
    /* 247F0 80023BF0 03E00008 */  jr         $ra
    /* 247F4 80023BF4 00000000 */   nop
endlabel objFreeEffectBox

/* Changes size and settings of the current target area of an object. */
glabel objSetTargetArea
    /* 247F8 80023BF8 1080001A */  beqz       $a0, .L80023C64
    /* 247FC 80023BFC 00000000 */   nop
    /* 24800 80023C00 8C820078 */  lw         $v0, 0x78($a0)
    /* 24804 80023C04 10400017 */  beqz       $v0, .L80023C64
    /* 24808 80023C08 00000000 */   nop
    /* 2480C 80023C0C 908E00D4 */  lbu        $t6, 0xD4($a0)
    /* 24810 80023C10 0005C083 */  sra        $t8, $a1, 2
    /* 24814 80023C14 0007C883 */  sra        $t9, $a3, 2
    /* 24818 80023C18 000E7880 */  sll        $t7, $t6, 2
    /* 2481C 80023C1C 01EE7821 */  addu       $t7, $t7, $t6
    /* 24820 80023C20 10A00002 */  beqz       $a1, .L80023C2C
    /* 24824 80023C24 004F1021 */   addu      $v0, $v0, $t7
    /* 24828 80023C28 A0580000 */  sb         $t8, 0x0($v0)
  .L80023C2C:
    /* 2482C 80023C2C 10E00002 */  beqz       $a3, .L80023C38
    /* 24830 80023C30 00064083 */   sra       $t0, $a2, 2
    /* 24834 80023C34 A0590001 */  sb         $t9, 0x1($v0)
  .L80023C38:
    /* 24838 80023C38 50C00003 */  beql       $a2, $zero, .L80023C48
    /* 2483C 80023C3C 93A30013 */   lbu       $v1, 0x13($sp)
    /* 24840 80023C40 A0480002 */  sb         $t0, 0x2($v0)
    /* 24844 80023C44 93A30013 */  lbu        $v1, 0x13($sp)
  .L80023C48:
    /* 24848 80023C48 50600003 */  beql       $v1, $zero, .L80023C58
    /* 2484C 80023C4C 93A30017 */   lbu       $v1, 0x17($sp)
    /* 24850 80023C50 A0430003 */  sb         $v1, 0x3($v0)
    /* 24854 80023C54 93A30017 */  lbu        $v1, 0x17($sp)
  .L80023C58:
    /* 24858 80023C58 10600002 */  beqz       $v1, .L80023C64
    /* 2485C 80023C5C 00000000 */   nop
    /* 24860 80023C60 A0430004 */  sb         $v1, 0x4($v0)
  .L80023C64:
    /* 24864 80023C64 03E00008 */  jr         $ra
    /* 24868 80023C68 00000000 */   nop
endlabel objSetTargetArea

/* Gives the current target area the values of the object definition again. */
glabel objResetTargetArea
    /* 2486C 80023C6C 10800018 */  beqz       $a0, .L80023CD0
    /* 24870 80023C70 00000000 */   nop
    /* 24874 80023C74 8C820078 */  lw         $v0, 0x78($a0)
    /* 24878 80023C78 10400015 */  beqz       $v0, .L80023CD0
    /* 2487C 80023C7C 00000000 */   nop
    /* 24880 80023C80 908500D4 */  lbu        $a1, 0xD4($a0)
    /* 24884 80023C84 8C8E0050 */  lw         $t6, 0x50($a0)
    /* 24888 80023C88 0005C080 */  sll        $t8, $a1, 2
    /* 2488C 80023C8C 8DCF0040 */  lw         $t7, 0x40($t6)
    /* 24890 80023C90 0305C023 */  subu       $t8, $t8, $a1
    /* 24894 80023C94 0018C0C0 */  sll        $t8, $t8, 3
    /* 24898 80023C98 01F81821 */  addu       $v1, $t7, $t8
    /* 2489C 80023C9C 9068000C */  lbu        $t0, 0xC($v1)
    /* 248A0 80023CA0 0005C880 */  sll        $t9, $a1, 2
    /* 248A4 80023CA4 0325C821 */  addu       $t9, $t9, $a1
    /* 248A8 80023CA8 00591021 */  addu       $v0, $v0, $t9
    /* 248AC 80023CAC A0480000 */  sb         $t0, 0x0($v0)
    /* 248B0 80023CB0 9069000D */  lbu        $t1, 0xD($v1)
    /* 248B4 80023CB4 A0490001 */  sb         $t1, 0x1($v0)
    /* 248B8 80023CB8 906A000E */  lbu        $t2, 0xE($v1)
    /* 248BC 80023CBC A04A0002 */  sb         $t2, 0x2($v0)
    /* 248C0 80023CC0 906B000F */  lbu        $t3, 0xF($v1)
    /* 248C4 80023CC4 A04B0003 */  sb         $t3, 0x3($v0)
    /* 248C8 80023CC8 906C0010 */  lbu        $t4, 0x10($v1)
    /* 248CC 80023CCC A04C0004 */  sb         $t4, 0x4($v0)
  .L80023CD0:
    /* 248D0 80023CD0 03E00008 */  jr         $ra
    /* 248D4 80023CD4 00000000 */   nop
endlabel objResetTargetArea

/* chooses which target area of the definition is used (+0xD4) */
glabel objSelectTargetArea
    /* 248D8 80023CD8 AFA50004 */  sw         $a1, 0x4($sp)
    /* 248DC 80023CDC 30AEFFFF */  andi       $t6, $a1, 0xFFFF
    /* 248E0 80023CE0 01C02825 */  or         $a1, $t6, $zero
    /* 248E4 80023CE4 8C8F0050 */  lw         $t7, 0x50($a0)
    /* 248E8 80023CE8 91F8009B */  lbu        $t8, 0x9B($t7)
    /* 248EC 80023CEC 0305082A */  slt        $at, $t8, $a1
    /* 248F0 80023CF0 50200003 */  beql       $at, $zero, .L80023D00
    /* 248F4 80023CF4 A08500D4 */   sb        $a1, 0xD4($a0)
    /* 248F8 80023CF8 00002825 */  or         $a1, $zero, $zero
    /* 248FC 80023CFC A08500D4 */  sb         $a1, 0xD4($a0)
  .L80023D00:
    /* 24900 80023D00 03E00008 */  jr         $ra
    /* 24904 80023D04 00000000 */   nop
endlabel objSelectTargetArea

/* chooses which of four target pictures camcontrol shows (+0xD8) */
glabel objSelectTargetPicture
    /* 24908 80023D08 AFA50004 */  sw         $a1, 0x4($sp)
    /* 2490C 80023D0C 30AEFFFF */  andi       $t6, $a1, 0xFFFF
    /* 24910 80023D10 01C02825 */  or         $a1, $t6, $zero
    /* 24914 80023D14 28A10005 */  slti       $at, $a1, 0x5
    /* 24918 80023D18 54200003 */  bnel       $at, $zero, .L80023D28
    /* 2491C 80023D1C A08500D8 */   sb        $a1, 0xD8($a0)
    /* 24920 80023D20 00002825 */  or         $a1, $zero, $zero
    /* 24924 80023D24 A08500D8 */  sb         $a1, 0xD8($a0)
  .L80023D28:
    /* 24928 80023D28 03E00008 */  jr         $ra
    /* 2492C 80023D2C 00000000 */   nop
endlabel objSelectTargetPicture

/* Starts animation n of an object at a point from 0 to 1. */
glabel objSetAnim
    /* 24930 80023D30 27BDFFB0 */  addiu      $sp, $sp, -0x50
    /* 24934 80023D34 AFB10020 */  sw         $s1, 0x20($sp)
    /* 24938 80023D38 AFB0001C */  sw         $s0, 0x1C($sp)
    /* 2493C 80023D3C AFA7005C */  sw         $a3, 0x5C($sp)
    /* 24940 80023D40 30EE00FF */  andi       $t6, $a3, 0xFF
    /* 24944 80023D44 44866000 */  mtc1       $a2, $f12
    /* 24948 80023D48 01C03825 */  or         $a3, $t6, $zero
    /* 2494C 80023D4C 00A08025 */  or         $s0, $a1, $zero
    /* 24950 80023D50 00808825 */  or         $s1, $a0, $zero
    /* 24954 80023D54 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 24958 80023D58 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 2495C 80023D5C 44812000 */  mtc1       $at, $f4
    /* 24960 80023D60 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 24964 80023D64 460C203C */  c.lt.s     $f4, $f12
    /* 24968 80023D68 00000000 */  nop
    /* 2496C 80023D6C 45020005 */  bc1fl      .L80023D84
    /* 24970 80023D70 44803000 */   mtc1      $zero, $f6
    /* 24974 80023D74 44816000 */  mtc1       $at, $f12
    /* 24978 80023D78 1000000A */  b          .L80023DA4
    /* 2497C 80023D7C 823800AD */   lb        $t8, 0xAD($s1)
    /* 24980 80023D80 44803000 */  mtc1       $zero, $f6
  .L80023D84:
    /* 24984 80023D84 00000000 */  nop
    /* 24988 80023D88 4606603C */  c.lt.s     $f12, $f6
    /* 2498C 80023D8C 00000000 */  nop
    /* 24990 80023D90 45020004 */  bc1fl      .L80023DA4
    /* 24994 80023D94 823800AD */   lb        $t8, 0xAD($s1)
    /* 24998 80023D98 44806000 */  mtc1       $zero, $f12
    /* 2499C 80023D9C 00000000 */  nop
    /* 249A0 80023DA0 823800AD */  lb         $t8, 0xAD($s1)
  .L80023DA4:
    /* 249A4 80023DA4 8E2F007C */  lw         $t7, 0x7C($s1)
    /* 249A8 80023DA8 E62C0098 */  swc1       $f12, 0x98($s1)
    /* 249AC 80023DAC 0018C880 */  sll        $t9, $t8, 2
    /* 249B0 80023DB0 01F94021 */  addu       $t0, $t7, $t9
    /* 249B4 80023DB4 8D050000 */  lw         $a1, 0x0($t0)
    /* 249B8 80023DB8 54A00004 */  bnel       $a1, $zero, .L80023DCC
    /* 249BC 80023DBC 8CA90000 */   lw        $t1, 0x0($a1)
    /* 249C0 80023DC0 100000B9 */  b          .L800240A8
    /* 249C4 80023DC4 00001025 */   or        $v0, $zero, $zero
    /* 249C8 80023DC8 8CA90000 */  lw         $t1, 0x0($a1)
  .L80023DCC:
    /* 249CC 80023DCC AFA90048 */  sw         $t1, 0x48($sp)
    /* 249D0 80023DD0 852B0066 */  lh         $t3, 0x66($t1)
    /* 249D4 80023DD4 55600004 */  bnel       $t3, $zero, .L80023DE8
    /* 249D8 80023DD8 8CA20028 */   lw        $v0, 0x28($a1)
    /* 249DC 80023DDC 100000B2 */  b          .L800240A8
    /* 249E0 80023DE0 00001025 */   or        $v0, $zero, $zero
    /* 249E4 80023DE4 8CA20028 */  lw         $v0, 0x28($a1)
  .L80023DE8:
    /* 249E8 80023DE8 AFA7002C */  sw         $a3, 0x2C($sp)
    /* 249EC 80023DEC 2409FFFF */  addiu      $t1, $zero, -0x1
    /* 249F0 80023DF0 944D0044 */  lhu        $t5, 0x44($v0)
    /* 249F4 80023DF4 C4480004 */  lwc1       $f8, 0x4($v0)
    /* 249F8 80023DF8 C44A0014 */  lwc1       $f10, 0x14($v0)
    /* 249FC 80023DFC C450000C */  lwc1       $f16, 0xC($v0)
    /* 24A00 80023E00 8C4E0034 */  lw         $t6, 0x34($v0)
    /* 24A04 80023E04 80580060 */  lb         $t8, 0x60($v0)
    /* 24A08 80023E08 944F0048 */  lhu        $t7, 0x48($v0)
    /* 24A0C 80023E0C 8C59003C */  lw         $t9, 0x3C($v0)
    /* 24A10 80023E10 8448005A */  lh         $t0, 0x5A($v0)
    /* 24A14 80023E14 A0470063 */  sb         $a3, 0x63($v0)
    /* 24A18 80023E18 A440005A */  sh         $zero, 0x5A($v0)
    /* 24A1C 80023E1C A4490064 */  sh         $t1, 0x64($v0)
    /* 24A20 80023E20 A44D0046 */  sh         $t5, 0x46($v0)
    /* 24A24 80023E24 E4480008 */  swc1       $f8, 0x8($v0)
    /* 24A28 80023E28 E44A0018 */  swc1       $f10, 0x18($v0)
    /* 24A2C 80023E2C E4500010 */  swc1       $f16, 0x10($v0)
    /* 24A30 80023E30 AC4E0038 */  sw         $t6, 0x38($v0)
    /* 24A34 80023E34 A0580061 */  sb         $t8, 0x61($v0)
    /* 24A38 80023E38 A44F004A */  sh         $t7, 0x4A($v0)
    /* 24A3C 80023E3C AC590040 */  sw         $t9, 0x40($v0)
    /* 24A40 80023E40 A448005C */  sh         $t0, 0x5C($v0)
    /* 24A44 80023E44 8E270054 */  lw         $a3, 0x54($s1)
    /* 24A48 80023E48 50E0000E */  beql       $a3, $zero, .L80023E84
    /* 24A4C 80023E4C 8E260060 */   lw        $a2, 0x60($s1)
    /* 24A50 80023E50 8CEA0008 */  lw         $t2, 0x8($a3)
    /* 24A54 80023E54 02202025 */  or         $a0, $s1, $zero
    /* 24A58 80023E58 5140000A */  beql       $t2, $zero, .L80023E84
    /* 24A5C 80023E5C 8E260060 */   lw        $a2, 0x60($s1)
    /* 24A60 80023E60 86260046 */  lh         $a2, 0x46($s1)
    /* 24A64 80023E64 E7AC0058 */  swc1       $f12, 0x58($sp)
    /* 24A68 80023E68 AFA20040 */  sw         $v0, 0x40($sp)
    /* 24A6C 80023E6C AFA00014 */  sw         $zero, 0x14($sp)
    /* 24A70 80023E70 0C009AAE */  jal        objLoadHitEvents
    /* 24A74 80023E74 AFB00010 */   sw        $s0, 0x10($sp)
    /* 24A78 80023E78 8FA20040 */  lw         $v0, 0x40($sp)
    /* 24A7C 80023E7C C7AC0058 */  lwc1       $f12, 0x58($sp)
    /* 24A80 80023E80 8E260060 */  lw         $a2, 0x60($s1)
  .L80023E84:
    /* 24A84 80023E84 02202025 */  or         $a0, $s1, $zero
    /* 24A88 80023E88 50C0000A */  beql       $a2, $zero, .L80023EB4
    /* 24A8C 80023E8C 862B00A0 */   lh        $t3, 0xA0($s1)
    /* 24A90 80023E90 86250046 */  lh         $a1, 0x46($s1)
    /* 24A94 80023E94 E7AC0058 */  swc1       $f12, 0x58($sp)
    /* 24A98 80023E98 AFA20040 */  sw         $v0, 0x40($sp)
    /* 24A9C 80023E9C AFA00010 */  sw         $zero, 0x10($sp)
    /* 24AA0 80023EA0 0C008A34 */  jal        objLoadEvents
    /* 24AA4 80023EA4 02003825 */   or        $a3, $s0, $zero
    /* 24AA8 80023EA8 8FA20040 */  lw         $v0, 0x40($sp)
    /* 24AAC 80023EAC C7AC0058 */  lwc1       $f12, 0x58($sp)
    /* 24AB0 80023EB0 862B00A0 */  lh         $t3, 0xA0($s1)
  .L80023EB4:
    /* 24AB4 80023EB4 A63000A0 */  sh         $s0, 0xA0($s1)
    /* 24AB8 80023EB8 8FAD0048 */  lw         $t5, 0x48($sp)
    /* 24ABC 80023EBC 00107203 */  sra        $t6, $s0, 8
    /* 24AC0 80023EC0 000EC040 */  sll        $t8, $t6, 1
    /* 24AC4 80023EC4 01B87821 */  addu       $t7, $t5, $t8
    /* 24AC8 80023EC8 85F90040 */  lh         $t9, 0x40($t7)
    /* 24ACC 80023ECC 85A30066 */  lh         $v1, 0x66($t5)
    /* 24AD0 80023ED0 020B2026 */  xor        $a0, $s0, $t3
    /* 24AD4 80023ED4 320800FF */  andi       $t0, $s0, 0xFF
    /* 24AD8 80023ED8 0004202B */  sltu       $a0, $zero, $a0
    /* 24ADC 80023EDC 03288021 */  addu       $s0, $t9, $t0
    /* 24AE0 80023EE0 308C00FF */  andi       $t4, $a0, 0xFF
    /* 24AE4 80023EE4 0203082A */  slt        $at, $s0, $v1
    /* 24AE8 80023EE8 14200002 */  bnez       $at, .L80023EF4
    /* 24AEC 80023EEC 01802025 */   or        $a0, $t4, $zero
    /* 24AF0 80023EF0 2470FFFF */  addiu      $s0, $v1, -0x1
  .L80023EF4:
    /* 24AF4 80023EF4 06010002 */  bgez       $s0, .L80023F00
    /* 24AF8 80023EF8 8FA90048 */   lw        $t1, 0x48($sp)
    /* 24AFC 80023EFC 00008025 */  or         $s0, $zero, $zero
  .L80023F00:
    /* 24B00 80023F00 912A0071 */  lbu        $t2, 0x71($t1)
    /* 24B04 80023F04 314B0040 */  andi       $t3, $t2, 0x40
    /* 24B08 80023F08 51600020 */  beql       $t3, $zero, .L80023F8C
    /* 24B0C 80023F0C A4500044 */   sh        $s0, 0x44($v0)
    /* 24B10 80023F10 10800017 */  beqz       $a0, .L80023F70
    /* 24B14 80023F14 00106840 */   sll       $t5, $s0, 1
    /* 24B18 80023F18 804C0062 */  lb         $t4, 0x62($v0)
    /* 24B1C 80023F1C 240E0001 */  addiu      $t6, $zero, 0x1
    /* 24B20 80023F20 00102C00 */  sll        $a1, $s0, 16
    /* 24B24 80023F24 01CCC023 */  subu       $t8, $t6, $t4
    /* 24B28 80023F28 A0580062 */  sb         $t8, 0x62($v0)
    /* 24B2C 80023F2C 804F0062 */  lb         $t7, 0x62($v0)
    /* 24B30 80023F30 00055403 */  sra        $t2, $a1, 16
    /* 24B34 80023F34 01402825 */  or         $a1, $t2, $zero
    /* 24B38 80023F38 A44F0044 */  sh         $t7, 0x44($v0)
    /* 24B3C 80023F3C 8FA70048 */  lw         $a3, 0x48($sp)
    /* 24B40 80023F40 31EBFFFF */  andi       $t3, $t7, 0xFFFF
    /* 24B44 80023F44 000B7080 */  sll        $t6, $t3, 2
    /* 24B48 80023F48 8CE80030 */  lw         $t0, 0x30($a3)
    /* 24B4C 80023F4C 004E6021 */  addu       $t4, $v0, $t6
    /* 24B50 80023F50 8D86001C */  lw         $a2, 0x1C($t4)
    /* 24B54 80023F54 010D4821 */  addu       $t1, $t0, $t5
    /* 24B58 80023F58 85240000 */  lh         $a0, 0x0($t1)
    /* 24B5C 80023F5C E7AC0058 */  swc1       $f12, 0x58($sp)
    /* 24B60 80023F60 0C006446 */  jal        animLoad
    /* 24B64 80023F64 AFA20040 */   sw        $v0, 0x40($sp)
    /* 24B68 80023F68 8FA20040 */  lw         $v0, 0x40($sp)
    /* 24B6C 80023F6C C7AC0058 */  lwc1       $f12, 0x58($sp)
  .L80023F70:
    /* 24B70 80023F70 94580044 */  lhu        $t8, 0x44($v0)
    /* 24B74 80023F74 00187880 */  sll        $t7, $t8, 2
    /* 24B78 80023F78 004F4021 */  addu       $t0, $v0, $t7
    /* 24B7C 80023F7C 8D04001C */  lw         $a0, 0x1C($t0)
    /* 24B80 80023F80 10000008 */  b          .L80023FA4
    /* 24B84 80023F84 24840080 */   addiu     $a0, $a0, 0x80
    /* 24B88 80023F88 A4500044 */  sh         $s0, 0x44($v0)
  .L80023F8C:
    /* 24B8C 80023F8C 8FAD0048 */  lw         $t5, 0x48($sp)
    /* 24B90 80023F90 320AFFFF */  andi       $t2, $s0, 0xFFFF
    /* 24B94 80023F94 000A5880 */  sll        $t3, $t2, 2
    /* 24B98 80023F98 8DA90010 */  lw         $t1, 0x10($t5)
    /* 24B9C 80023F9C 012B7021 */  addu       $t6, $t1, $t3
    /* 24BA0 80023FA0 8DC40000 */  lw         $a0, 0x0($t6)
  .L80023FA4:
    /* 24BA4 80023FA4 24830006 */  addiu      $v1, $a0, 0x6
    /* 24BA8 80023FA8 AC430034 */  sw         $v1, 0x34($v0)
    /* 24BAC 80023FAC 808C0001 */  lb         $t4, 0x1($a0)
    /* 24BB0 80023FB0 319900F0 */  andi       $t9, $t4, 0xF0
    /* 24BB4 80023FB4 A0590060 */  sb         $t9, 0x60($v0)
    /* 24BB8 80023FB8 90780001 */  lbu        $t8, 0x1($v1)
    /* 24BBC 80023FBC 44989000 */  mtc1       $t8, $f18
    /* 24BC0 80023FC0 07010005 */  bgez       $t8, .L80023FD8
    /* 24BC4 80023FC4 46809120 */   cvt.s.w   $f4, $f18
    /* 24BC8 80023FC8 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 24BCC 80023FCC 44813000 */  mtc1       $at, $f6
    /* 24BD0 80023FD0 00000000 */  nop
    /* 24BD4 80023FD4 46062100 */  add.s      $f4, $f4, $f6
  .L80023FD8:
    /* 24BD8 80023FD8 804F0060 */  lb         $t7, 0x60($v0)
    /* 24BDC 80023FDC E4440014 */  swc1       $f4, 0x14($v0)
    /* 24BE0 80023FE0 55E00007 */  bnel       $t7, $zero, .L80024000
    /* 24BE4 80023FE4 80830001 */   lb        $v1, 0x1($a0)
    /* 24BE8 80023FE8 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 24BEC 80023FEC 44815000 */  mtc1       $at, $f10
    /* 24BF0 80023FF0 C4480014 */  lwc1       $f8, 0x14($v0)
    /* 24BF4 80023FF4 460A4401 */  sub.s      $f16, $f8, $f10
    /* 24BF8 80023FF8 E4500014 */  swc1       $f16, 0x14($v0)
    /* 24BFC 80023FFC 80830001 */  lb         $v1, 0x1($a0)
  .L80024000:
    /* 24C00 80024000 8FAD002C */  lw         $t5, 0x2C($sp)
    /* 24C04 80024004 3068000F */  andi       $t0, $v1, 0xF
    /* 24C08 80024008 11000015 */  beqz       $t0, .L80024060
    /* 24C0C 8002400C 01001825 */   or        $v1, $t0, $zero
    /* 24C10 80024010 31AA0010 */  andi       $t2, $t5, 0x10
    /* 24C14 80024014 15400012 */  bnez       $t2, .L80024060
    /* 24C18 80024018 240403FF */   addiu     $a0, $zero, 0x3FF
    /* 24C1C 8002401C 0088001A */  div        $zero, $a0, $t0
    /* 24C20 80024020 C452000C */  lwc1       $f18, 0xC($v0)
    /* 24C24 80024024 00004812 */  mflo       $t1
    /* 24C28 80024028 A449005E */  sh         $t1, 0x5E($v0)
    /* 24C2C 8002402C A4440058 */  sh         $a0, 0x58($v0)
    /* 24C30 80024030 E4520010 */  swc1       $f18, 0x10($v0)
    /* 24C34 80024034 14600002 */  bnez       $v1, .L80024040
    /* 24C38 80024038 00000000 */   nop
    /* 24C3C 8002403C 0007000D */  break      7
  .L80024040:
    /* 24C40 80024040 2401FFFF */  addiu      $at, $zero, -0x1
    /* 24C44 80024044 14610004 */  bne        $v1, $at, .L80024058
    /* 24C48 80024048 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 24C4C 8002404C 14810002 */  bne        $a0, $at, .L80024058
    /* 24C50 80024050 00000000 */   nop
    /* 24C54 80024054 0006000D */  break      6
  .L80024058:
    /* 24C58 80024058 10000003 */  b          .L80024068
    /* 24C5C 8002405C C4440014 */   lwc1      $f4, 0x14($v0)
  .L80024060:
    /* 24C60 80024060 A4400058 */  sh         $zero, 0x58($v0)
    /* 24C64 80024064 C4440014 */  lwc1       $f4, 0x14($v0)
  .L80024068:
    /* 24C68 80024068 44803000 */  mtc1       $zero, $f6
    /* 24C6C 8002406C 460C2202 */  mul.s      $f8, $f4, $f12
    /* 24C70 80024070 E446000C */  swc1       $f6, 0xC($v0)
    /* 24C74 80024074 E4480004 */  swc1       $f8, 0x4($v0)
    /* 24C78 80024078 8E2300C8 */  lw         $v1, 0xC8($s1)
    /* 24C7C 8002407C 5060000A */  beql       $v1, $zero, .L800240A8
    /* 24C80 80024080 00001025 */   or        $v0, $zero, $zero
    /* 24C84 80024084 846B0044 */  lh         $t3, 0x44($v1)
    /* 24C88 80024088 24010030 */  addiu      $at, $zero, 0x30
    /* 24C8C 8002408C 55610006 */  bnel       $t3, $at, .L800240A8
    /* 24C90 80024090 00001025 */   or        $v0, $zero, $zero
    /* 24C94 80024094 8C6200B8 */  lw         $v0, 0xB8($v1)
    /* 24C98 80024098 904E0084 */  lbu        $t6, 0x84($v0)
    /* 24C9C 8002409C 31CCFFFE */  andi       $t4, $t6, 0xFFFE
    /* 24CA0 800240A0 A04C0084 */  sb         $t4, 0x84($v0)
    /* 24CA4 800240A4 00001025 */  or         $v0, $zero, $zero
  .L800240A8:
    /* 24CA8 800240A8 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 24CAC 800240AC 8FB0001C */  lw         $s0, 0x1C($sp)
    /* 24CB0 800240B0 8FB10020 */  lw         $s1, 0x20($sp)
    /* 24CB4 800240B4 03E00008 */  jr         $ra
    /* 24CB8 800240B8 27BD0050 */   addiu     $sp, $sp, 0x50
endlabel objSetAnim

/* Sets how far the current animation has got, limited to 0 to 1. */
glabel objSetAnimProgress
    /* 24CBC 800240BC 3C01800A */  lui        $at, %hi(D_80099830)
    /* 24CC0 800240C0 44856000 */  mtc1       $a1, $f12
    /* 24CC4 800240C4 C4209830 */  lwc1       $f0, %lo(D_80099830)($at)
    /* 24CC8 800240C8 460C003C */  c.lt.s     $f0, $f12
    /* 24CCC 800240CC 00001025 */  or         $v0, $zero, $zero
    /* 24CD0 800240D0 45020004 */  bc1fl      .L800240E4
    /* 24CD4 800240D4 44800000 */   mtc1      $zero, $f0
    /* 24CD8 800240D8 10000008 */  b          .L800240FC
    /* 24CDC 800240DC 46000306 */   mov.s     $f12, $f0
    /* 24CE0 800240E0 44800000 */  mtc1       $zero, $f0
  .L800240E4:
    /* 24CE4 800240E4 00000000 */  nop
    /* 24CE8 800240E8 4600603C */  c.lt.s     $f12, $f0
    /* 24CEC 800240EC 00000000 */  nop
    /* 24CF0 800240F0 45020003 */  bc1fl      .L80024100
    /* 24CF4 800240F4 E48C0098 */   swc1      $f12, 0x98($a0)
    /* 24CF8 800240F8 46000306 */  mov.s      $f12, $f0
  .L800240FC:
    /* 24CFC 800240FC E48C0098 */  swc1       $f12, 0x98($a0)
  .L80024100:
    /* 24D00 80024100 03E00008 */  jr         $ra
    /* 24D04 80024104 00000000 */   nop
endlabel objSetAnimProgress

/* Moves the current animation on by a speed and collects its events. */
glabel objAdvanceAnim
    /* 24D08 80024108 27BDFF68 */  addiu      $sp, $sp, -0x98
    /* 24D0C 8002410C 44866000 */  mtc1       $a2, $f12
    /* 24D10 80024110 00803025 */  or         $a2, $a0, $zero
    /* 24D14 80024114 AFB0001C */  sw         $s0, 0x1C($sp)
    /* 24D18 80024118 F7B80010 */  sdc1       $f24, 0x10($sp)
    /* 24D1C 8002411C F7B60008 */  sdc1       $f22, 0x8($sp)
    /* 24D20 80024120 F7B40000 */  sdc1       $f20, 0x0($sp)
    /* 24D24 80024124 AFA40098 */  sw         $a0, 0x98($sp)
    /* 24D28 80024128 AFA5009C */  sw         $a1, 0x9C($sp)
    /* 24D2C 8002412C 80CF00AD */  lb         $t7, 0xAD($a2)
    /* 24D30 80024130 8CCE007C */  lw         $t6, 0x7C($a2)
    /* 24D34 80024134 00005825 */  or         $t3, $zero, $zero
    /* 24D38 80024138 000FC080 */  sll        $t8, $t7, 2
    /* 24D3C 8002413C 01D8C821 */  addu       $t9, $t6, $t8
    /* 24D40 80024140 8F2A0000 */  lw         $t2, 0x0($t9)
    /* 24D44 80024144 8D4F0000 */  lw         $t7, 0x0($t2)
    /* 24D48 80024148 85EE0066 */  lh         $t6, 0x66($t7)
    /* 24D4C 8002414C 5DC00004 */  bgtzl      $t6, .L80024160
    /* 24D50 80024150 8D480028 */   lw        $t0, 0x28($t2)
    /* 24D54 80024154 100001F3 */  b          .L80024924
    /* 24D58 80024158 00001025 */   or        $v0, $zero, $zero
    /* 24D5C 8002415C 8D480028 */  lw         $t0, 0x28($t2)
  .L80024160:
    /* 24D60 80024160 C7A6009C */  lwc1       $f6, 0x9C($sp)
    /* 24D64 80024164 55000004 */  bnel       $t0, $zero, .L80024178
    /* 24D68 80024168 C5040014 */   lwc1      $f4, 0x14($t0)
    /* 24D6C 8002416C 100001ED */  b          .L80024924
    /* 24D70 80024170 00001025 */   or        $v0, $zero, $zero
    /* 24D74 80024174 C5040014 */  lwc1       $f4, 0x14($t0)
  .L80024178:
    /* 24D78 80024178 85180058 */  lh         $t8, 0x58($t0)
    /* 24D7C 8002417C 46062202 */  mul.s      $f8, $f4, $f6
    /* 24D80 80024180 13000044 */  beqz       $t8, .L80024294
    /* 24D84 80024184 E508000C */   swc1      $f8, 0xC($t0)
    /* 24D88 80024188 81190063 */  lb         $t9, 0x63($t0)
    /* 24D8C 8002418C 332F0008 */  andi       $t7, $t9, 0x8
    /* 24D90 80024190 51E00004 */  beql       $t7, $zero, .L800241A4
    /* 24D94 80024194 C5060010 */   lwc1      $f6, 0x10($t0)
    /* 24D98 80024198 C50A000C */  lwc1       $f10, 0xC($t0)
    /* 24D9C 8002419C E50A0010 */  swc1       $f10, 0x10($t0)
    /* 24DA0 800241A0 C5060010 */  lwc1       $f6, 0x10($t0)
  .L800241A4:
    /* 24DA4 800241A4 C5040008 */  lwc1       $f4, 0x8($t0)
    /* 24DA8 800241A8 810E0061 */  lb         $t6, 0x61($t0)
    /* 24DAC 800241AC 460C3202 */  mul.s      $f8, $f6, $f12
    /* 24DB0 800241B0 C5020018 */  lwc1       $f2, 0x18($t0)
    /* 24DB4 800241B4 46082280 */  add.s      $f10, $f4, $f8
    /* 24DB8 800241B8 11C00011 */  beqz       $t6, .L80024200
    /* 24DBC 800241BC E50A0008 */   swc1      $f10, 0x8($t0)
    /* 24DC0 800241C0 4480C000 */  mtc1       $zero, $f24
    /* 24DC4 800241C4 C5000008 */  lwc1       $f0, 0x8($t0)
    /* 24DC8 800241C8 4618003C */  c.lt.s     $f0, $f24
    /* 24DCC 800241CC 00000000 */  nop
    /* 24DD0 800241D0 45020005 */  bc1fl      .L800241E8
    /* 24DD4 800241D4 4600103E */   c.le.s    $f2, $f0
    /* 24DD8 800241D8 46020180 */  add.s      $f6, $f0, $f2
    /* 24DDC 800241DC E5060008 */  swc1       $f6, 0x8($t0)
    /* 24DE0 800241E0 C5000008 */  lwc1       $f0, 0x8($t0)
    /* 24DE4 800241E4 4600103E */  c.le.s     $f2, $f0
  .L800241E8:
    /* 24DE8 800241E8 00000000 */  nop
    /* 24DEC 800241EC 45020012 */  bc1fl      .L80024238
    /* 24DF0 800241F0 81180063 */   lb        $t8, 0x63($t0)
    /* 24DF4 800241F4 46020101 */  sub.s      $f4, $f0, $f2
    /* 24DF8 800241F8 1000000E */  b          .L80024234
    /* 24DFC 800241FC E5040008 */   swc1      $f4, 0x8($t0)
  .L80024200:
    /* 24E00 80024200 4480C000 */  mtc1       $zero, $f24
    /* 24E04 80024204 C5000008 */  lwc1       $f0, 0x8($t0)
    /* 24E08 80024208 4618003C */  c.lt.s     $f0, $f24
    /* 24E0C 8002420C 00000000 */  nop
    /* 24E10 80024210 45020004 */  bc1fl      .L80024224
    /* 24E14 80024214 4600103C */   c.lt.s    $f2, $f0
    /* 24E18 80024218 E5180008 */  swc1       $f24, 0x8($t0)
    /* 24E1C 8002421C C5000008 */  lwc1       $f0, 0x8($t0)
    /* 24E20 80024220 4600103C */  c.lt.s     $f2, $f0
  .L80024224:
    /* 24E24 80024224 00000000 */  nop
    /* 24E28 80024228 45020003 */  bc1fl      .L80024238
    /* 24E2C 8002422C 81180063 */   lb        $t8, 0x63($t0)
    /* 24E30 80024230 E5020008 */  swc1       $f2, 0x8($t0)
  .L80024234:
    /* 24E34 80024234 81180063 */  lb         $t8, 0x63($t0)
  .L80024238:
    /* 24E38 80024238 33190002 */  andi       $t9, $t8, 0x2
    /* 24E3C 8002423C 5720000E */  bnel       $t9, $zero, .L80024278
    /* 24E40 80024240 85020058 */   lh        $v0, 0x58($t0)
    /* 24E44 80024244 850E005E */  lh         $t6, 0x5E($t0)
    /* 24E48 80024248 850F0058 */  lh         $t7, 0x58($t0)
    /* 24E4C 8002424C 448E3000 */  mtc1       $t6, $f6
    /* 24E50 80024250 448F4000 */  mtc1       $t7, $f8
    /* 24E54 80024254 46803120 */  cvt.s.w    $f4, $f6
    /* 24E58 80024258 468042A0 */  cvt.s.w    $f10, $f8
    /* 24E5C 8002425C 460C2202 */  mul.s      $f8, $f4, $f12
    /* 24E60 80024260 46085181 */  sub.s      $f6, $f10, $f8
    /* 24E64 80024264 4600310D */  trunc.w.s  $f4, $f6
    /* 24E68 80024268 44192000 */  mfc1       $t9, $f4
    /* 24E6C 8002426C 00000000 */  nop
    /* 24E70 80024270 A5190058 */  sh         $t9, 0x58($t0)
    /* 24E74 80024274 85020058 */  lh         $v0, 0x58($t0)
  .L80024278:
    /* 24E78 80024278 04410003 */  bgez       $v0, .L80024288
    /* 24E7C 8002427C 00000000 */   nop
    /* 24E80 80024280 A5000058 */  sh         $zero, 0x58($t0)
    /* 24E84 80024284 85020058 */  lh         $v0, 0x58($t0)
  .L80024288:
    /* 24E88 80024288 54400003 */  bnel       $v0, $zero, .L80024298
    /* 24E8C 8002428C C7AA009C */   lwc1      $f10, 0x9C($sp)
    /* 24E90 80024290 A500005C */  sh         $zero, 0x5C($t0)
  .L80024294:
    /* 24E94 80024294 C7AA009C */  lwc1       $f10, 0x9C($sp)
  .L80024298:
    /* 24E98 80024298 C4D00098 */  lwc1       $f16, 0x98($a2)
    /* 24E9C 8002429C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 24EA0 800242A0 460C5202 */  mul.s      $f8, $f10, $f12
    /* 24EA4 800242A4 E7B00078 */  swc1       $f16, 0x78($sp)
    /* 24EA8 800242A8 44810000 */  mtc1       $at, $f0
    /* 24EAC 800242AC 4480C000 */  mtc1       $zero, $f24
    /* 24EB0 800242B0 46088180 */  add.s      $f6, $f16, $f8
    /* 24EB4 800242B4 E7A8009C */  swc1       $f8, 0x9C($sp)
    /* 24EB8 800242B8 E4C60098 */  swc1       $f6, 0x98($a2)
    /* 24EBC 800242BC C4D00098 */  lwc1       $f16, 0x98($a2)
    /* 24EC0 800242C0 4610003E */  c.le.s     $f0, $f16
    /* 24EC4 800242C4 00000000 */  nop
    /* 24EC8 800242C8 45020015 */  bc1fl      .L80024320
    /* 24ECC 800242CC 4618803C */   c.lt.s    $f16, $f24
    /* 24ED0 800242D0 810F0060 */  lb         $t7, 0x60($t0)
    /* 24ED4 800242D4 51E0000F */  beql       $t7, $zero, .L80024314
    /* 24ED8 800242D8 E4C00098 */   swc1      $f0, 0x98($a2)
    /* 24EDC 800242DC 4610003E */  c.le.s     $f0, $f16
    /* 24EE0 800242E0 00000000 */  nop
    /* 24EE4 800242E4 4500000B */  bc1f       .L80024314
    /* 24EE8 800242E8 00000000 */   nop
    /* 24EEC 800242EC 46008101 */  sub.s      $f4, $f16, $f0
  .L800242F0:
    /* 24EF0 800242F0 E4C40098 */  swc1       $f4, 0x98($a2)
    /* 24EF4 800242F4 C4D00098 */  lwc1       $f16, 0x98($a2)
    /* 24EF8 800242F8 4610003E */  c.le.s     $f0, $f16
    /* 24EFC 800242FC 00000000 */  nop
    /* 24F00 80024300 4503FFFB */  bc1tl      .L800242F0
    /* 24F04 80024304 46008101 */   sub.s     $f4, $f16, $f0
    /* 24F08 80024308 1000001A */  b          .L80024374
    /* 24F0C 8002430C 240B0001 */   addiu     $t3, $zero, 0x1
    /* 24F10 80024310 E4C00098 */  swc1       $f0, 0x98($a2)
  .L80024314:
    /* 24F14 80024314 10000017 */  b          .L80024374
    /* 24F18 80024318 240B0001 */   addiu     $t3, $zero, 0x1
    /* 24F1C 8002431C 4618803C */  c.lt.s     $f16, $f24
  .L80024320:
    /* 24F20 80024320 00000000 */  nop
    /* 24F24 80024324 45000013 */  bc1f       .L80024374
    /* 24F28 80024328 00000000 */   nop
    /* 24F2C 8002432C 810E0060 */  lb         $t6, 0x60($t0)
    /* 24F30 80024330 240B0001 */  addiu      $t3, $zero, 0x1
    /* 24F34 80024334 51C0000F */  beql       $t6, $zero, .L80024374
    /* 24F38 80024338 E4D80098 */   swc1      $f24, 0x98($a2)
    /* 24F3C 8002433C 4618803C */  c.lt.s     $f16, $f24
    /* 24F40 80024340 00000000 */  nop
    /* 24F44 80024344 4500000B */  bc1f       .L80024374
    /* 24F48 80024348 00000000 */   nop
    /* 24F4C 8002434C 46008280 */  add.s      $f10, $f16, $f0
  .L80024350:
    /* 24F50 80024350 E4CA0098 */  swc1       $f10, 0x98($a2)
    /* 24F54 80024354 C4D00098 */  lwc1       $f16, 0x98($a2)
    /* 24F58 80024358 4618803C */  c.lt.s     $f16, $f24
    /* 24F5C 8002435C 00000000 */  nop
    /* 24F60 80024360 4503FFFB */  bc1tl      .L80024350
    /* 24F64 80024364 46008280 */   add.s     $f10, $f16, $f0
    /* 24F68 80024368 10000002 */  b          .L80024374
    /* 24F6C 8002436C 00000000 */   nop
    /* 24F70 80024370 E4D80098 */  swc1       $f24, 0x98($a2)
  .L80024374:
    /* 24F74 80024374 54E00004 */  bnel       $a3, $zero, .L80024388
    /* 24F78 80024378 A0E00012 */   sb        $zero, 0x12($a3)
    /* 24F7C 8002437C 10000169 */  b          .L80024924
    /* 24F80 80024380 01601025 */   or        $v0, $t3, $zero
    /* 24F84 80024384 A0E00012 */  sb         $zero, 0x12($a3)
  .L80024388:
    /* 24F88 80024388 E4F80008 */  swc1       $f24, 0x8($a3)
    /* 24F8C 8002438C E4F80004 */  swc1       $f24, 0x4($a3)
    /* 24F90 80024390 E4F80000 */  swc1       $f24, 0x0($a3)
    /* 24F94 80024394 8CD80060 */  lw         $t8, 0x60($a2)
    /* 24F98 80024398 5300006C */  beql       $t8, $zero, .L8002454C
    /* 24F9C 8002439C 8D4C0000 */   lw        $t4, 0x0($t2)
    /* 24FA0 800243A0 A0E0001B */  sb         $zero, 0x1B($a3)
    /* 24FA4 800243A4 8CD90060 */  lw         $t9, 0x60($a2)
    /* 24FA8 800243A8 3C014400 */  lui        $at, (0x44000000 >> 16)
    /* 24FAC 800243AC 8F250000 */  lw         $a1, 0x0($t9)
    /* 24FB0 800243B0 00057843 */  sra        $t7, $a1, 1
    /* 24FB4 800243B4 11E00064 */  beqz       $t7, .L80024548
    /* 24FB8 800243B8 01E02825 */   or        $a1, $t7, $zero
    /* 24FBC 800243BC 44811000 */  mtc1       $at, $f2
    /* 24FC0 800243C0 C4C80098 */  lwc1       $f8, 0x98($a2)
    /* 24FC4 800243C4 C7AA0078 */  lwc1       $f10, 0x78($sp)
    /* 24FC8 800243C8 00004825 */  or         $t1, $zero, $zero
    /* 24FCC 800243CC 46024182 */  mul.s      $f6, $f8, $f2
    /* 24FD0 800243D0 00000000 */  nop
    /* 24FD4 800243D4 46025202 */  mul.s      $f8, $f10, $f2
    /* 24FD8 800243D8 4600310D */  trunc.w.s  $f4, $f6
    /* 24FDC 800243DC 4600418D */  trunc.w.s  $f6, $f8
    /* 24FE0 800243E0 44042000 */  mfc1       $a0, $f4
    /* 24FE4 800243E4 C7A4009C */  lwc1       $f4, 0x9C($sp)
    /* 24FE8 800243E8 44023000 */  mfc1       $v0, $f6
    /* 24FEC 800243EC 00000000 */  nop
    /* 24FF0 800243F0 0082082A */  slt        $at, $a0, $v0
    /* 24FF4 800243F4 10200002 */  beqz       $at, .L80024400
    /* 24FF8 800243F8 00000000 */   nop
    /* 24FFC 800243FC 24090001 */  addiu      $t1, $zero, 0x1
  .L80024400:
    /* 25000 80024400 4618203C */  c.lt.s     $f4, $f24
    /* 25004 80024404 35390002 */  ori        $t9, $t1, 0x2
    /* 25008 80024408 45000002 */  bc1f       .L80024414
    /* 2500C 8002440C 00000000 */   nop
    /* 25010 80024410 03204825 */  or         $t1, $t9, $zero
  .L80024414:
    /* 25014 80024414 58A0004D */  blezl      $a1, .L8002454C
    /* 25018 80024418 8D4C0000 */   lw        $t4, 0x0($t2)
    /* 2501C 8002441C 80EC001B */  lb         $t4, 0x1B($a3)
    /* 25020 80024420 00006840 */  sll        $t5, $zero, 1
    /* 25024 80024424 00057840 */  sll        $t7, $a1, 1
    /* 25028 80024428 29810008 */  slti       $at, $t4, 0x8
    /* 2502C 8002442C 50200047 */  beql       $at, $zero, .L8002454C
    /* 25030 80024430 8D4C0000 */   lw        $t4, 0x0($t2)
    /* 25034 80024434 AFAF0020 */  sw         $t7, 0x20($sp)
    /* 25038 80024438 8CCE0060 */  lw         $t6, 0x60($a2)
  .L8002443C:
    /* 2503C 8002443C 2401007F */  addiu      $at, $zero, 0x7F
    /* 25040 80024440 8DD80004 */  lw         $t8, 0x4($t6)
    /* 25044 80024444 030DC821 */  addu       $t9, $t8, $t5
    /* 25048 80024448 87230000 */  lh         $v1, 0x0($t9)
    /* 2504C 8002444C 00037A43 */  sra        $t7, $v1, 9
    /* 25050 80024450 31EE007F */  andi       $t6, $t7, 0x7F
    /* 25054 80024454 307001FF */  andi       $s0, $v1, 0x1FF
    /* 25058 80024458 11C10032 */  beq        $t6, $at, .L80024524
    /* 2505C 8002445C 01C01825 */   or        $v1, $t6, $zero
    /* 25060 80024460 15200009 */  bnez       $t1, .L80024488
    /* 25064 80024464 0202082A */   slt       $at, $s0, $v0
    /* 25068 80024468 14200007 */  bnez       $at, .L80024488
    /* 2506C 8002446C 0204082A */   slt       $at, $s0, $a0
    /* 25070 80024470 10200005 */  beqz       $at, .L80024488
    /* 25074 80024474 00ECC021 */   addu      $t8, $a3, $t4
    /* 25078 80024478 A30E0013 */  sb         $t6, 0x13($t8)
    /* 2507C 8002447C 80F9001B */  lb         $t9, 0x1B($a3)
    /* 25080 80024480 272F0001 */  addiu      $t7, $t9, 0x1
    /* 25084 80024484 A0EF001B */  sb         $t7, 0x1B($a3)
  .L80024488:
    /* 25088 80024488 24010001 */  addiu      $at, $zero, 0x1
    /* 2508C 8002448C 1521000B */  bne        $t1, $at, .L800244BC
    /* 25090 80024490 0202082A */   slt       $at, $s0, $v0
    /* 25094 80024494 10200003 */  beqz       $at, .L800244A4
    /* 25098 80024498 0204082A */   slt       $at, $s0, $a0
    /* 2509C 8002449C 50200008 */  beql       $at, $zero, .L800244C0
    /* 250A0 800244A0 24010003 */   addiu     $at, $zero, 0x3
  .L800244A4:
    /* 250A4 800244A4 80EE001B */  lb         $t6, 0x1B($a3)
    /* 250A8 800244A8 00EEC021 */  addu       $t8, $a3, $t6
    /* 250AC 800244AC A3030013 */  sb         $v1, 0x13($t8)
    /* 250B0 800244B0 80F9001B */  lb         $t9, 0x1B($a3)
    /* 250B4 800244B4 272F0001 */  addiu      $t7, $t9, 0x1
    /* 250B8 800244B8 A0EF001B */  sb         $t7, 0x1B($a3)
  .L800244BC:
    /* 250BC 800244BC 24010003 */  addiu      $at, $zero, 0x3
  .L800244C0:
    /* 250C0 800244C0 1521000B */  bne        $t1, $at, .L800244F0
    /* 250C4 800244C4 0090082A */   slt       $at, $a0, $s0
    /* 250C8 800244C8 10200009 */  beqz       $at, .L800244F0
    /* 250CC 800244CC 0050082A */   slt       $at, $v0, $s0
    /* 250D0 800244D0 54200008 */  bnel       $at, $zero, .L800244F4
    /* 250D4 800244D4 24010002 */   addiu     $at, $zero, 0x2
    /* 250D8 800244D8 80EE001B */  lb         $t6, 0x1B($a3)
    /* 250DC 800244DC 00EEC021 */  addu       $t8, $a3, $t6
    /* 250E0 800244E0 A3030013 */  sb         $v1, 0x13($t8)
    /* 250E4 800244E4 80F9001B */  lb         $t9, 0x1B($a3)
    /* 250E8 800244E8 272F0001 */  addiu      $t7, $t9, 0x1
    /* 250EC 800244EC A0EF001B */  sb         $t7, 0x1B($a3)
  .L800244F0:
    /* 250F0 800244F0 24010002 */  addiu      $at, $zero, 0x2
  .L800244F4:
    /* 250F4 800244F4 1521000B */  bne        $t1, $at, .L80024524
    /* 250F8 800244F8 0090082A */   slt       $at, $a0, $s0
    /* 250FC 800244FC 14200003 */  bnez       $at, .L8002450C
    /* 25100 80024500 0050082A */   slt       $at, $v0, $s0
    /* 25104 80024504 54200008 */  bnel       $at, $zero, .L80024528
    /* 25108 80024508 8FAE0020 */   lw        $t6, 0x20($sp)
  .L8002450C:
    /* 2510C 8002450C 80EE001B */  lb         $t6, 0x1B($a3)
    /* 25110 80024510 00EEC021 */  addu       $t8, $a3, $t6
    /* 25114 80024514 A3030013 */  sb         $v1, 0x13($t8)
    /* 25118 80024518 80F9001B */  lb         $t9, 0x1B($a3)
    /* 2511C 8002451C 272F0001 */  addiu      $t7, $t9, 0x1
    /* 25120 80024520 A0EF001B */  sb         $t7, 0x1B($a3)
  .L80024524:
    /* 25124 80024524 8FAE0020 */  lw         $t6, 0x20($sp)
  .L80024528:
    /* 25128 80024528 25AD0002 */  addiu      $t5, $t5, 0x2
    /* 2512C 8002452C 01AE082A */  slt        $at, $t5, $t6
    /* 25130 80024530 50200006 */  beql       $at, $zero, .L8002454C
    /* 25134 80024534 8D4C0000 */   lw        $t4, 0x0($t2)
    /* 25138 80024538 80EC001B */  lb         $t4, 0x1B($a3)
    /* 2513C 8002453C 29810008 */  slti       $at, $t4, 0x8
    /* 25140 80024540 5420FFBE */  bnel       $at, $zero, .L8002443C
    /* 25144 80024544 8CCE0060 */   lw        $t6, 0x60($a2)
  .L80024548:
    /* 25148 80024548 8D4C0000 */  lw         $t4, 0x0($t2)
  .L8002454C:
    /* 2514C 8002454C 91980071 */  lbu        $t8, 0x71($t4)
    /* 25150 80024550 33190040 */  andi       $t9, $t8, 0x40
    /* 25154 80024554 53200008 */  beql       $t9, $zero, .L80024578
    /* 25158 80024558 950F0044 */   lhu       $t7, 0x44($t0)
    /* 2515C 8002455C 950F0044 */  lhu        $t7, 0x44($t0)
    /* 25160 80024560 000F7080 */  sll        $t6, $t7, 2
    /* 25164 80024564 010EC021 */  addu       $t8, $t0, $t6
    /* 25168 80024568 8F0D001C */  lw         $t5, 0x1C($t8)
    /* 2516C 8002456C 10000006 */  b          .L80024588
    /* 25170 80024570 25AD0080 */   addiu     $t5, $t5, 0x80
    /* 25174 80024574 950F0044 */  lhu        $t7, 0x44($t0)
  .L80024578:
    /* 25178 80024578 8D990010 */  lw         $t9, 0x10($t4)
    /* 2517C 8002457C 000F7080 */  sll        $t6, $t7, 2
    /* 25180 80024580 032EC021 */  addu       $t8, $t9, $t6
    /* 25184 80024584 8F0D0000 */  lw         $t5, 0x0($t8)
  .L80024588:
    /* 25188 80024588 85AF0004 */  lh         $t7, 0x4($t5)
    /* 2518C 8002458C 24190001 */  addiu      $t9, $zero, 0x1
    /* 25190 80024590 51E000E3 */  beql       $t7, $zero, .L80024920
    /* 25194 80024594 A0E00012 */   sb        $zero, 0x12($a3)
    /* 25198 80024598 A0F90012 */  sb         $t9, 0x12($a3)
    /* 2519C 8002459C 85AE0004 */  lh         $t6, 0x4($t5)
    /* 251A0 800245A0 C4C80008 */  lwc1       $f8, 0x8($a2)
    /* 251A4 800245A4 00008025 */  or         $s0, $zero, $zero
    /* 251A8 800245A8 01AE1021 */  addu       $v0, $t5, $t6
    /* 251AC 800245AC C44A0000 */  lwc1       $f10, 0x0($v0)
    /* 251B0 800245B0 24420006 */  addiu      $v0, $v0, 0x6
    /* 251B4 800245B4 00001825 */  or         $v1, $zero, $zero
    /* 251B8 800245B8 46085182 */  mul.s      $f6, $f10, $f8
    /* 251BC 800245BC C7AA0078 */  lwc1       $f10, 0x78($sp)
    /* 251C0 800245C0 E7A6005C */  swc1       $f6, 0x5C($sp)
    /* 251C4 800245C4 8445FFFE */  lh         $a1, -0x2($v0)
    /* 251C8 800245C8 24A5FFFF */  addiu      $a1, $a1, -0x1
    /* 251CC 800245CC 44852000 */  mtc1       $a1, $f4
    /* 251D0 800245D0 00000000 */  nop
    /* 251D4 800245D4 468020A0 */  cvt.s.w    $f2, $f4
    /* 251D8 800245D8 460A1302 */  mul.s      $f12, $f2, $f10
    /* 251DC 800245DC 4600620D */  trunc.w.s  $f8, $f12
    /* 251E0 800245E0 44094000 */  mfc1       $t1, $f8
    /* 251E4 800245E4 00000000 */  nop
    /* 251E8 800245E8 44893000 */  mtc1       $t1, $f6
    /* 251EC 800245EC 00000000 */  nop
    /* 251F0 800245F0 46803120 */  cvt.s.w    $f4, $f6
    /* 251F4 800245F4 46046281 */  sub.s      $f10, $f12, $f4
    /* 251F8 800245F8 E7AA0074 */  swc1       $f10, 0x74($sp)
    /* 251FC 800245FC C4C80098 */  lwc1       $f8, 0x98($a2)
    /* 25200 80024600 46024182 */  mul.s      $f6, $f8, $f2
    /* 25204 80024604 E7A60070 */  swc1       $f6, 0x70($sp)
    /* 25208 80024608 C7A40070 */  lwc1       $f4, 0x70($sp)
    /* 2520C 8002460C 4600228D */  trunc.w.s  $f10, $f4
    /* 25210 80024610 44045000 */  mfc1       $a0, $f10
    /* 25214 80024614 00000000 */  nop
    /* 25218 80024618 44844000 */  mtc1       $a0, $f8
    /* 2521C 8002461C 00000000 */  nop
    /* 25220 80024620 468041A0 */  cvt.s.w    $f6, $f8
    /* 25224 80024624 46062281 */  sub.s      $f10, $f4, $f6
    /* 25228 80024628 E7AA0070 */  swc1       $f10, 0x70($sp)
    /* 2522C 8002462C 850E005A */  lh         $t6, 0x5A($t0)
    /* 25230 80024630 11C0001A */  beqz       $t6, .L8002469C
    /* 25234 80024634 AFAE0024 */   sw        $t6, 0x24($sp)
    /* 25238 80024638 448E4000 */  mtc1       $t6, $f8
    /* 2523C 8002463C 3C01800A */  lui        $at, %hi(D_80099834)
    /* 25240 80024640 C4269834 */  lwc1       $f6, %lo(D_80099834)($at)
    /* 25244 80024644 46804120 */  cvt.s.w    $f4, $f8
    /* 25248 80024648 8D4C0000 */  lw         $t4, 0x0($t2)
    /* 2524C 8002464C 91980071 */  lbu        $t8, 0x71($t4)
    /* 25250 80024650 46062503 */  div.s      $f20, $f4, $f6
    /* 25254 80024654 330F0040 */  andi       $t7, $t8, 0x40
    /* 25258 80024658 11E00007 */  beqz       $t7, .L80024678
    /* 2525C 8002465C 46140581 */   sub.s     $f22, $f0, $f20
    /* 25260 80024660 95190048 */  lhu        $t9, 0x48($t0)
    /* 25264 80024664 00197080 */  sll        $t6, $t9, 2
    /* 25268 80024668 010EC021 */  addu       $t8, $t0, $t6
    /* 2526C 8002466C 8F0D0024 */  lw         $t5, 0x24($t8)
    /* 25270 80024670 10000006 */  b          .L8002468C
    /* 25274 80024674 25AD0080 */   addiu     $t5, $t5, 0x80
  .L80024678:
    /* 25278 80024678 95190048 */  lhu        $t9, 0x48($t0)
    /* 2527C 8002467C 8D8F0010 */  lw         $t7, 0x10($t4)
    /* 25280 80024680 00197080 */  sll        $t6, $t9, 2
    /* 25284 80024684 01EEC021 */  addu       $t8, $t7, $t6
    /* 25288 80024688 8F0D0000 */  lw         $t5, 0x0($t8)
  .L8002468C:
    /* 2528C 8002468C 85B90004 */  lh         $t9, 0x4($t5)
    /* 25290 80024690 01B98021 */  addu       $s0, $t5, $t9
    /* 25294 80024694 10000003 */  b          .L800246A4
    /* 25298 80024698 26100006 */   addiu     $s0, $s0, 0x6
  .L8002469C:
    /* 2529C 8002469C 4600C506 */  mov.s      $f20, $f24
    /* 252A0 800246A0 46000586 */  mov.s      $f22, $f0
  .L800246A4:
    /* 252A4 800246A4 844F0000 */  lh         $t7, 0x0($v0)
  .L800246A8:
    /* 252A8 800246A8 00044040 */  sll        $t0, $a0, 1
    /* 252AC 800246AC 24AC0001 */  addiu      $t4, $a1, 0x1
    /* 252B0 800246B0 11E00089 */  beqz       $t7, .L800248D8
    /* 252B4 800246B4 28610003 */   slti      $at, $v1, 0x3
    /* 252B8 800246B8 000C7040 */  sll        $t6, $t4, 1
    /* 252BC 800246BC 24420002 */  addiu      $v0, $v0, 0x2
    /* 252C0 800246C0 01C06025 */  or         $t4, $t6, $zero
    /* 252C4 800246C4 C4D00098 */  lwc1       $f16, 0x98($a2)
    /* 252C8 800246C8 12000002 */  beqz       $s0, .L800246D4
    /* 252CC 800246CC 00095040 */   sll       $t2, $t1, 1
    /* 252D0 800246D0 26100002 */  addiu      $s0, $s0, 0x2
  .L800246D4:
    /* 252D4 800246D4 004A6821 */  addu       $t5, $v0, $t2
    /* 252D8 800246D8 85B80000 */  lh         $t8, 0x0($t5)
    /* 252DC 800246DC 020AC821 */  addu       $t9, $s0, $t2
    /* 252E0 800246E0 28610003 */  slti       $at, $v1, 0x3
    /* 252E4 800246E4 44985000 */  mtc1       $t8, $f10
    /* 252E8 800246E8 020AC021 */  addu       $t8, $s0, $t2
    /* 252EC 800246EC 46805220 */  cvt.s.w    $f8, $f10
    /* 252F0 800246F0 46164002 */  mul.s      $f0, $f8, $f22
    /* 252F4 800246F4 52000008 */  beql       $s0, $zero, .L80024718
    /* 252F8 800246F8 85AE0002 */   lh        $t6, 0x2($t5)
    /* 252FC 800246FC 872F0000 */  lh         $t7, 0x0($t9)
    /* 25300 80024700 448F2000 */  mtc1       $t7, $f4
    /* 25304 80024704 00000000 */  nop
    /* 25308 80024708 468021A0 */  cvt.s.w    $f6, $f4
    /* 2530C 8002470C 46143282 */  mul.s      $f10, $f6, $f20
    /* 25310 80024710 460A0000 */  add.s      $f0, $f0, $f10
    /* 25314 80024714 85AE0002 */  lh         $t6, 0x2($t5)
  .L80024718:
    /* 25318 80024718 00485021 */  addu       $t2, $v0, $t0
    /* 2531C 8002471C 448E4000 */  mtc1       $t6, $f8
    /* 25320 80024720 02087021 */  addu       $t6, $s0, $t0
    /* 25324 80024724 46804120 */  cvt.s.w    $f4, $f8
    /* 25328 80024728 46162082 */  mul.s      $f2, $f4, $f22
    /* 2532C 8002472C 52000008 */  beql       $s0, $zero, .L80024750
    /* 25330 80024730 46001101 */   sub.s     $f4, $f2, $f0
    /* 25334 80024734 87190002 */  lh         $t9, 0x2($t8)
    /* 25338 80024738 44993000 */  mtc1       $t9, $f6
    /* 2533C 8002473C 00000000 */  nop
    /* 25340 80024740 468032A0 */  cvt.s.w    $f10, $f6
    /* 25344 80024744 46145202 */  mul.s      $f8, $f10, $f20
    /* 25348 80024748 46081080 */  add.s      $f2, $f2, $f8
    /* 2534C 8002474C 46001101 */  sub.s      $f4, $f2, $f0
  .L80024750:
    /* 25350 80024750 854F0000 */  lh         $t7, 0x0($t2)
    /* 25354 80024754 C7A60074 */  lwc1       $f6, 0x74($sp)
    /* 25358 80024758 448F4000 */  mtc1       $t7, $f8
    /* 2535C 8002475C 46062282 */  mul.s      $f10, $f4, $f6
    /* 25360 80024760 02087821 */  addu       $t7, $s0, $t0
    /* 25364 80024764 46804120 */  cvt.s.w    $f4, $f8
    /* 25368 80024768 46005480 */  add.s      $f18, $f10, $f0
    /* 2536C 8002476C 46162002 */  mul.s      $f0, $f4, $f22
    /* 25370 80024770 52000008 */  beql       $s0, $zero, .L80024794
    /* 25374 80024774 85590002 */   lh        $t9, 0x2($t2)
    /* 25378 80024778 85D80000 */  lh         $t8, 0x0($t6)
    /* 2537C 8002477C 44983000 */  mtc1       $t8, $f6
    /* 25380 80024780 00000000 */  nop
    /* 25384 80024784 468032A0 */  cvt.s.w    $f10, $f6
    /* 25388 80024788 46145202 */  mul.s      $f8, $f10, $f20
    /* 2538C 8002478C 46080000 */  add.s      $f0, $f0, $f8
    /* 25390 80024790 85590002 */  lh         $t9, 0x2($t2)
  .L80024794:
    /* 25394 80024794 44992000 */  mtc1       $t9, $f4
    /* 25398 80024798 00000000 */  nop
    /* 2539C 8002479C 468021A0 */  cvt.s.w    $f6, $f4
    /* 253A0 800247A0 46163082 */  mul.s      $f2, $f6, $f22
    /* 253A4 800247A4 52000008 */  beql       $s0, $zero, .L800247C8
    /* 253A8 800247A8 46001181 */   sub.s     $f6, $f2, $f0
    /* 253AC 800247AC 85EE0002 */  lh         $t6, 0x2($t7)
    /* 253B0 800247B0 448E5000 */  mtc1       $t6, $f10
    /* 253B4 800247B4 00000000 */  nop
    /* 253B8 800247B8 46805220 */  cvt.s.w    $f8, $f10
    /* 253BC 800247BC 46144102 */  mul.s      $f4, $f8, $f20
    /* 253C0 800247C0 46041080 */  add.s      $f2, $f2, $f4
    /* 253C4 800247C4 46001181 */  sub.s      $f6, $f2, $f0
  .L800247C8:
    /* 253C8 800247C8 C7AA0070 */  lwc1       $f10, 0x70($sp)
    /* 253CC 800247CC C7A4009C */  lwc1       $f4, 0x9C($sp)
    /* 253D0 800247D0 460A3202 */  mul.s      $f8, $f6, $f10
    /* 253D4 800247D4 4604C03C */  c.lt.s     $f24, $f4
    /* 253D8 800247D8 C7A60078 */  lwc1       $f6, 0x78($sp)
    /* 253DC 800247DC C7A40078 */  lwc1       $f4, 0x78($sp)
    /* 253E0 800247E0 46004380 */  add.s      $f14, $f8, $f0
    /* 253E4 800247E4 45000015 */  bc1f       .L8002483C
    /* 253E8 800247E8 46007306 */   mov.s     $f12, $f14
    /* 253EC 800247EC 4606803C */  c.lt.s     $f16, $f6
    /* 253F0 800247F0 00054040 */  sll        $t0, $a1, 1
    /* 253F4 800247F4 0048C021 */  addu       $t8, $v0, $t0
    /* 253F8 800247F8 45000023 */  bc1f       .L80024888
    /* 253FC 800247FC 00000000 */   nop
    /* 25400 80024800 87190000 */  lh         $t9, 0x0($t8)
    /* 25404 80024804 02087821 */  addu       $t7, $s0, $t0
    /* 25408 80024808 44995000 */  mtc1       $t9, $f10
    /* 2540C 8002480C 00000000 */  nop
    /* 25410 80024810 46805220 */  cvt.s.w    $f8, $f10
    /* 25414 80024814 46164102 */  mul.s      $f4, $f8, $f22
    /* 25418 80024818 1200001B */  beqz       $s0, .L80024888
    /* 2541C 8002481C 46047300 */   add.s     $f12, $f14, $f4
    /* 25420 80024820 85EE0000 */  lh         $t6, 0x0($t7)
    /* 25424 80024824 448E3000 */  mtc1       $t6, $f6
    /* 25428 80024828 00000000 */  nop
    /* 2542C 8002482C 468032A0 */  cvt.s.w    $f10, $f6
    /* 25430 80024830 46145202 */  mul.s      $f8, $f10, $f20
    /* 25434 80024834 10000014 */  b          .L80024888
    /* 25438 80024838 46086300 */   add.s     $f12, $f12, $f8
  .L8002483C:
    /* 2543C 8002483C 4610203C */  c.lt.s     $f4, $f16
    /* 25440 80024840 00054040 */  sll        $t0, $a1, 1
    /* 25444 80024844 0048C021 */  addu       $t8, $v0, $t0
    /* 25448 80024848 4500000F */  bc1f       .L80024888
    /* 2544C 8002484C 00000000 */   nop
    /* 25450 80024850 87190000 */  lh         $t9, 0x0($t8)
    /* 25454 80024854 02087821 */  addu       $t7, $s0, $t0
    /* 25458 80024858 44993000 */  mtc1       $t9, $f6
    /* 2545C 8002485C 00000000 */  nop
    /* 25460 80024860 468032A0 */  cvt.s.w    $f10, $f6
    /* 25464 80024864 46165202 */  mul.s      $f8, $f10, $f22
    /* 25468 80024868 12000007 */  beqz       $s0, .L80024888
    /* 2546C 8002486C 46087301 */   sub.s     $f12, $f14, $f8
    /* 25470 80024870 85EE0000 */  lh         $t6, 0x0($t7)
    /* 25474 80024874 448E2000 */  mtc1       $t6, $f4
    /* 25478 80024878 00000000 */  nop
    /* 2547C 8002487C 468021A0 */  cvt.s.w    $f6, $f4
    /* 25480 80024880 46143282 */  mul.s      $f10, $f6, $f20
    /* 25484 80024884 460A6300 */  add.s      $f12, $f12, $f10
  .L80024888:
    /* 25488 80024888 50200009 */  beql       $at, $zero, .L800248B0
    /* 2548C 8002488C 46126281 */   sub.s     $f10, $f12, $f18
    /* 25490 80024890 46126201 */  sub.s      $f8, $f12, $f18
    /* 25494 80024894 C7A4005C */  lwc1       $f4, 0x5C($sp)
    /* 25498 80024898 0003C080 */  sll        $t8, $v1, 2
    /* 2549C 8002489C 00F8C821 */  addu       $t9, $a3, $t8
    /* 254A0 800248A0 46044182 */  mul.s      $f6, $f8, $f4
    /* 254A4 800248A4 10000008 */  b          .L800248C8
    /* 254A8 800248A8 E7260000 */   swc1      $f6, 0x0($t9)
    /* 254AC 800248AC 46126281 */  sub.s      $f10, $f12, $f18
  .L800248B0:
    /* 254B0 800248B0 0003C040 */  sll        $t8, $v1, 1
    /* 254B4 800248B4 00F8C821 */  addu       $t9, $a3, $t8
    /* 254B8 800248B8 4600520D */  trunc.w.s  $f8, $f10
    /* 254BC 800248BC 440E4000 */  mfc1       $t6, $f8
    /* 254C0 800248C0 00000000 */  nop
    /* 254C4 800248C4 A72E0006 */  sh         $t6, 0x6($t9)
  .L800248C8:
    /* 254C8 800248C8 1200000E */  beqz       $s0, .L80024904
    /* 254CC 800248CC 004C1021 */   addu      $v0, $v0, $t4
    /* 254D0 800248D0 1000000C */  b          .L80024904
    /* 254D4 800248D4 020C8021 */   addu      $s0, $s0, $t4
  .L800248D8:
    /* 254D8 800248D8 12000002 */  beqz       $s0, .L800248E4
    /* 254DC 800248DC 24420002 */   addiu     $v0, $v0, 0x2
    /* 254E0 800248E0 26100002 */  addiu      $s0, $s0, 0x2
  .L800248E4:
    /* 254E4 800248E4 10200005 */  beqz       $at, .L800248FC
    /* 254E8 800248E8 00037040 */   sll       $t6, $v1, 1
    /* 254EC 800248EC 00037880 */  sll        $t7, $v1, 2
    /* 254F0 800248F0 00EFC021 */  addu       $t8, $a3, $t7
    /* 254F4 800248F4 10000003 */  b          .L80024904
    /* 254F8 800248F8 E7180000 */   swc1      $f24, 0x0($t8)
  .L800248FC:
    /* 254FC 800248FC 00EEC821 */  addu       $t9, $a3, $t6
    /* 25500 80024900 A7200006 */  sh         $zero, 0x6($t9)
  .L80024904:
    /* 25504 80024904 24630001 */  addiu      $v1, $v1, 0x1
    /* 25508 80024908 24010006 */  addiu      $at, $zero, 0x6
    /* 2550C 8002490C 5461FF66 */  bnel       $v1, $at, .L800246A8
    /* 25510 80024910 844F0000 */   lh        $t7, 0x0($v0)
    /* 25514 80024914 10000003 */  b          .L80024924
    /* 25518 80024918 01601025 */   or        $v0, $t3, $zero
    /* 2551C 8002491C A0E00012 */  sb         $zero, 0x12($a3)
  .L80024920:
    /* 25520 80024920 01601025 */  or         $v0, $t3, $zero
  .L80024924:
    /* 25524 80024924 D7B40000 */  ldc1       $f20, 0x0($sp)
    /* 25528 80024928 D7B60008 */  ldc1       $f22, 0x8($sp)
    /* 2552C 8002492C D7B80010 */  ldc1       $f24, 0x10($sp)
    /* 25530 80024930 8FB0001C */  lw         $s0, 0x1C($sp)
    /* 25534 80024934 03E00008 */  jr         $ra
    /* 25538 80024938 27BD0098 */   addiu     $sp, $sp, 0x98
endlabel objAdvanceAnim

/* Animation speed that fits a walking speed: reads the root movement stored in the current animation. */
glabel objCalcAnimSpeed
    /* 2553C 8002493C 27BDFF88 */  addiu      $sp, $sp, -0x78
    /* 25540 80024940 F7B60010 */  sdc1       $f22, 0x10($sp)
    /* 25544 80024944 F7B40008 */  sdc1       $f20, 0x8($sp)
    /* 25548 80024948 AFA5007C */  sw         $a1, 0x7C($sp)
    /* 2554C 8002494C AFA60080 */  sw         $a2, 0x80($sp)
    /* 25550 80024950 808F00AD */  lb         $t7, 0xAD($a0)
    /* 25554 80024954 8C8E007C */  lw         $t6, 0x7C($a0)
    /* 25558 80024958 000FC080 */  sll        $t8, $t7, 2
    /* 2555C 8002495C 01D8C821 */  addu       $t9, $t6, $t8
    /* 25560 80024960 8F220000 */  lw         $v0, 0x0($t9)
    /* 25564 80024964 8C430000 */  lw         $v1, 0x0($v0)
    /* 25568 80024968 846A0066 */  lh         $t2, 0x66($v1)
    /* 2556C 8002496C 5D400004 */  bgtzl      $t2, .L80024980
    /* 25570 80024970 8C8B0050 */   lw        $t3, 0x50($a0)
    /* 25574 80024974 100000FB */  b          .L80024D64
    /* 25578 80024978 00001025 */   or        $v0, $zero, $zero
    /* 2557C 8002497C 8C8B0050 */  lw         $t3, 0x50($a0)
  .L80024980:
    /* 25580 80024980 C4820008 */  lwc1       $f2, 0x8($a0)
    /* 25584 80024984 C7A6007C */  lwc1       $f6, 0x7C($sp)
    /* 25588 80024988 C5640004 */  lwc1       $f4, 0x4($t3)
    /* 2558C 8002498C 8C450028 */  lw         $a1, 0x28($v0)
    /* 25590 80024990 00003025 */  or         $a2, $zero, $zero
    /* 25594 80024994 46041003 */  div.s      $f0, $f2, $f4
    /* 25598 80024998 00004825 */  or         $t1, $zero, $zero
    /* 2559C 8002499C 46003202 */  mul.s      $f8, $f6, $f0
    /* 255A0 800249A0 E7A8007C */  swc1       $f8, 0x7C($sp)
    /* 255A4 800249A4 84A7005A */  lh         $a3, 0x5A($a1)
    /* 255A8 800249A8 50E00032 */  beql       $a3, $zero, .L80024A74
    /* 255AC 800249AC 90780071 */   lbu       $t8, 0x71($v1)
    /* 255B0 800249B0 44875000 */  mtc1       $a3, $f10
    /* 255B4 800249B4 3C01800A */  lui        $at, %hi(D_80099838)
    /* 255B8 800249B8 C4269838 */  lwc1       $f6, %lo(D_80099838)($at)
    /* 255BC 800249BC 46805120 */  cvt.s.w    $f4, $f10
    /* 255C0 800249C0 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 255C4 800249C4 44815000 */  mtc1       $at, $f10
    /* 255C8 800249C8 46062203 */  div.s      $f8, $f4, $f6
    /* 255CC 800249CC 46085101 */  sub.s      $f4, $f10, $f8
    /* 255D0 800249D0 E7A80020 */  swc1       $f8, 0x20($sp)
    /* 255D4 800249D4 E7A4001C */  swc1       $f4, 0x1C($sp)
    /* 255D8 800249D8 906C0071 */  lbu        $t4, 0x71($v1)
    /* 255DC 800249DC 318D0040 */  andi       $t5, $t4, 0x40
    /* 255E0 800249E0 51A00008 */  beql       $t5, $zero, .L80024A04
    /* 255E4 800249E4 94AA0048 */   lhu       $t2, 0x48($a1)
    /* 255E8 800249E8 94AF0048 */  lhu        $t7, 0x48($a1)
    /* 255EC 800249EC 000F7080 */  sll        $t6, $t7, 2
    /* 255F0 800249F0 00AEC021 */  addu       $t8, $a1, $t6
    /* 255F4 800249F4 8F020024 */  lw         $v0, 0x24($t8)
    /* 255F8 800249F8 10000006 */  b          .L80024A14
    /* 255FC 800249FC 24420080 */   addiu     $v0, $v0, 0x80
    /* 25600 80024A00 94AA0048 */  lhu        $t2, 0x48($a1)
  .L80024A04:
    /* 25604 80024A04 8C790010 */  lw         $t9, 0x10($v1)
    /* 25608 80024A08 000A5880 */  sll        $t3, $t2, 2
    /* 2560C 80024A0C 032B6021 */  addu       $t4, $t9, $t3
    /* 25610 80024A10 8D820000 */  lw         $v0, 0x0($t4)
  .L80024A14:
    /* 25614 80024A14 84470004 */  lh         $a3, 0x4($v0)
    /* 25618 80024A18 50E00016 */  beql       $a3, $zero, .L80024A74
    /* 2561C 80024A1C 90780071 */   lbu       $t8, 0x71($v1)
    /* 25620 80024A20 00473021 */  addu       $a2, $v0, $a3
    /* 25624 80024A24 C4C60000 */  lwc1       $f6, 0x0($a2)
    /* 25628 80024A28 24C60006 */  addiu      $a2, $a2, 0x6
    /* 2562C 80024A2C 46023282 */  mul.s      $f10, $f6, $f2
    /* 25630 80024A30 E7AA0034 */  swc1       $f10, 0x34($sp)
    /* 25634 80024A34 84CD0000 */  lh         $t5, 0x0($a2)
    /* 25638 80024A38 15A0000A */  bnez       $t5, .L80024A64
    /* 2563C 80024A3C 00000000 */   nop
    /* 25640 80024A40 84CF0002 */  lh         $t7, 0x2($a2)
    /* 25644 80024A44 24C60002 */  addiu      $a2, $a2, 0x2
    /* 25648 80024A48 15E00006 */  bnez       $t7, .L80024A64
    /* 2564C 80024A4C 00000000 */   nop
    /* 25650 80024A50 84CE0002 */  lh         $t6, 0x2($a2)
    /* 25654 80024A54 24C60002 */  addiu      $a2, $a2, 0x2
    /* 25658 80024A58 15C00002 */  bnez       $t6, .L80024A64
    /* 2565C 80024A5C 00000000 */   nop
    /* 25660 80024A60 00003025 */  or         $a2, $zero, $zero
  .L80024A64:
    /* 25664 80024A64 50C00003 */  beql       $a2, $zero, .L80024A74
    /* 25668 80024A68 90780071 */   lbu       $t8, 0x71($v1)
    /* 2566C 80024A6C 24C60002 */  addiu      $a2, $a2, 0x2
    /* 25670 80024A70 90780071 */  lbu        $t8, 0x71($v1)
  .L80024A74:
    /* 25674 80024A74 330A0040 */  andi       $t2, $t8, 0x40
    /* 25678 80024A78 51400008 */  beql       $t2, $zero, .L80024A9C
    /* 2567C 80024A7C 94AF0044 */   lhu       $t7, 0x44($a1)
    /* 25680 80024A80 94B90044 */  lhu        $t9, 0x44($a1)
    /* 25684 80024A84 00195880 */  sll        $t3, $t9, 2
    /* 25688 80024A88 00AB6021 */  addu       $t4, $a1, $t3
    /* 2568C 80024A8C 8D82001C */  lw         $v0, 0x1C($t4)
    /* 25690 80024A90 10000006 */  b          .L80024AAC
    /* 25694 80024A94 24420080 */   addiu     $v0, $v0, 0x80
    /* 25698 80024A98 94AF0044 */  lhu        $t7, 0x44($a1)
  .L80024A9C:
    /* 2569C 80024A9C 8C6D0010 */  lw         $t5, 0x10($v1)
    /* 256A0 80024AA0 000F7080 */  sll        $t6, $t7, 2
    /* 256A4 80024AA4 01AEC021 */  addu       $t8, $t5, $t6
    /* 256A8 80024AA8 8F020000 */  lw         $v0, 0x0($t8)
  .L80024AAC:
    /* 256AC 80024AAC 84470004 */  lh         $a3, 0x4($v0)
    /* 256B0 80024AB0 10E000AB */  beqz       $a3, .L80024D60
    /* 256B4 80024AB4 00471821 */   addu      $v1, $v0, $a3
    /* 256B8 80024AB8 C4680000 */  lwc1       $f8, 0x0($v1)
    /* 256BC 80024ABC 84680006 */  lh         $t0, 0x6($v1)
    /* 256C0 80024AC0 84650004 */  lh         $a1, 0x4($v1)
    /* 256C4 80024AC4 46024402 */  mul.s      $f16, $f8, $f2
    /* 256C8 80024AC8 24630006 */  addiu      $v1, $v1, 0x6
    /* 256CC 80024ACC 11000003 */  beqz       $t0, .L80024ADC
    /* 256D0 80024AD0 24A5FFFF */   addiu     $a1, $a1, -0x1
    /* 256D4 80024AD4 10000003 */  b          .L80024AE4
    /* 256D8 80024AD8 24090001 */   addiu     $t1, $zero, 0x1
  .L80024ADC:
    /* 256DC 80024ADC 24630002 */  addiu      $v1, $v1, 0x2
    /* 256E0 80024AE0 84680000 */  lh         $t0, 0x0($v1)
  .L80024AE4:
    /* 256E4 80024AE4 15200005 */  bnez       $t1, .L80024AFC
    /* 256E8 80024AE8 00051040 */   sll       $v0, $a1, 1
    /* 256EC 80024AEC 15000003 */  bnez       $t0, .L80024AFC
    /* 256F0 80024AF0 00000000 */   nop
    /* 256F4 80024AF4 24630002 */  addiu      $v1, $v1, 0x2
    /* 256F8 80024AF8 84680000 */  lh         $t0, 0x0($v1)
  .L80024AFC:
    /* 256FC 80024AFC 11000098 */  beqz       $t0, .L80024D60
    /* 25700 80024B00 24630002 */   addiu     $v1, $v1, 0x2
    /* 25704 80024B04 00625021 */  addu       $t2, $v1, $v0
    /* 25708 80024B08 85470000 */  lh         $a3, 0x0($t2)
    /* 2570C 80024B0C 04E10002 */  bgez       $a3, .L80024B18
    /* 25710 80024B10 00000000 */   nop
    /* 25714 80024B14 46008407 */  neg.s      $f16, $f16
  .L80024B18:
    /* 25718 80024B18 54E00004 */  bnel       $a3, $zero, .L80024B2C
    /* 2571C 80024B1C 44852000 */   mtc1      $a1, $f4
    /* 25720 80024B20 10000090 */  b          .L80024D64
    /* 25724 80024B24 00001025 */   or        $v0, $zero, $zero
    /* 25728 80024B28 44852000 */  mtc1       $a1, $f4
  .L80024B2C:
    /* 2572C 80024B2C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 25730 80024B30 44813000 */  mtc1       $at, $f6
    /* 25734 80024B34 46802020 */  cvt.s.w    $f0, $f4
    /* 25738 80024B38 00C25821 */  addu       $t3, $a2, $v0
    /* 2573C 80024B3C 46003483 */  div.s      $f18, $f6, $f0
    /* 25740 80024B40 E7B2003C */  swc1       $f18, 0x3C($sp)
    /* 25744 80024B44 C48A0098 */  lwc1       $f10, 0x98($a0)
    /* 25748 80024B48 46005082 */  mul.s      $f2, $f10, $f0
    /* 2574C 80024B4C 4600120D */  trunc.w.s  $f8, $f2
    /* 25750 80024B50 44074000 */  mfc1       $a3, $f8
    /* 25754 80024B54 00000000 */  nop
    /* 25758 80024B58 44872000 */  mtc1       $a3, $f4
    /* 2575C 80024B5C 00071040 */  sll        $v0, $a3, 1
    /* 25760 80024B60 00622021 */  addu       $a0, $v1, $v0
    /* 25764 80024B64 468021A0 */  cvt.s.w    $f6, $f4
    /* 25768 80024B68 10C00025 */  beqz       $a2, .L80024C00
    /* 2576C 80024B6C 46061081 */   sub.s     $f2, $f2, $f6
    /* 25770 80024B70 856C0000 */  lh         $t4, 0x0($t3)
    /* 25774 80024B74 C7AA0034 */  lwc1       $f10, 0x34($sp)
    /* 25778 80024B78 05830004 */  bgezl      $t4, .L80024B8C
    /* 2577C 80024B7C 848F0000 */   lh        $t7, 0x0($a0)
    /* 25780 80024B80 46005207 */  neg.s      $f8, $f10
    /* 25784 80024B84 E7A80034 */  swc1       $f8, 0x34($sp)
    /* 25788 80024B88 848F0000 */  lh         $t7, 0x0($a0)
  .L80024B8C:
    /* 2578C 80024B8C C7AA001C */  lwc1       $f10, 0x1C($sp)
    /* 25790 80024B90 00C24021 */  addu       $t0, $a2, $v0
    /* 25794 80024B94 448F2000 */  mtc1       $t7, $f4
    /* 25798 80024B98 850D0000 */  lh         $t5, 0x0($t0)
    /* 2579C 80024B9C 848E0002 */  lh         $t6, 0x2($a0)
    /* 257A0 80024BA0 468021A0 */  cvt.s.w    $f6, $f4
    /* 257A4 80024BA4 448D2000 */  mtc1       $t5, $f4
    /* 257A8 80024BA8 85180002 */  lh         $t8, 0x2($t0)
    /* 257AC 80024BAC E7A20050 */  swc1       $f2, 0x50($sp)
    /* 257B0 80024BB0 460A3202 */  mul.s      $f8, $f6, $f10
    /* 257B4 80024BB4 468021A0 */  cvt.s.w    $f6, $f4
    /* 257B8 80024BB8 46104302 */  mul.s      $f12, $f8, $f16
    /* 257BC 80024BBC C7A80020 */  lwc1       $f8, 0x20($sp)
    /* 257C0 80024BC0 46083102 */  mul.s      $f4, $f6, $f8
    /* 257C4 80024BC4 C7A60034 */  lwc1       $f6, 0x34($sp)
    /* 257C8 80024BC8 46062102 */  mul.s      $f4, $f4, $f6
    /* 257CC 80024BCC 46046300 */  add.s      $f12, $f12, $f4
    /* 257D0 80024BD0 448E2000 */  mtc1       $t6, $f4
    /* 257D4 80024BD4 00000000 */  nop
    /* 257D8 80024BD8 46802120 */  cvt.s.w    $f4, $f4
    /* 257DC 80024BDC 460A2102 */  mul.s      $f4, $f4, $f10
    /* 257E0 80024BE0 44985000 */  mtc1       $t8, $f10
    /* 257E4 80024BE4 46102002 */  mul.s      $f0, $f4, $f16
    /* 257E8 80024BE8 46805120 */  cvt.s.w    $f4, $f10
    /* 257EC 80024BEC 46082282 */  mul.s      $f10, $f4, $f8
    /* 257F0 80024BF0 00000000 */  nop
    /* 257F4 80024BF4 46065102 */  mul.s      $f4, $f10, $f6
    /* 257F8 80024BF8 1000000E */  b          .L80024C34
    /* 257FC 80024BFC 46040000 */   add.s     $f0, $f0, $f4
  .L80024C00:
    /* 25800 80024C00 00071040 */  sll        $v0, $a3, 1
    /* 25804 80024C04 00622021 */  addu       $a0, $v1, $v0
    /* 25808 80024C08 848A0000 */  lh         $t2, 0x0($a0)
    /* 2580C 80024C0C 84990002 */  lh         $t9, 0x2($a0)
    /* 25810 80024C10 E7A20050 */  swc1       $f2, 0x50($sp)
    /* 25814 80024C14 448A4000 */  mtc1       $t2, $f8
    /* 25818 80024C18 44993000 */  mtc1       $t9, $f6
    /* 2581C 80024C1C 468042A0 */  cvt.s.w    $f10, $f8
    /* 25820 80024C20 46803120 */  cvt.s.w    $f4, $f6
    /* 25824 80024C24 46105302 */  mul.s      $f12, $f10, $f16
    /* 25828 80024C28 00000000 */  nop
    /* 2582C 80024C2C 46102002 */  mul.s      $f0, $f4, $f16
    /* 25830 80024C30 00000000 */  nop
  .L80024C34:
    /* 25834 80024C34 460C0201 */  sub.s      $f8, $f0, $f12
    /* 25838 80024C38 C7B40050 */  lwc1       $f20, 0x50($sp)
    /* 2583C 80024C3C C7A4007C */  lwc1       $f4, 0x7C($sp)
    /* 25840 80024C40 00004825 */  or         $t1, $zero, $zero
    /* 25844 80024C44 46144282 */  mul.s      $f10, $f8, $f20
    /* 25848 80024C48 8FAA0080 */  lw         $t2, 0x80($sp)
    /* 2584C 80024C4C 46149202 */  mul.s      $f8, $f18, $f20
    /* 25850 80024C50 460C5180 */  add.s      $f6, $f10, $f12
    /* 25854 80024C54 46089081 */  sub.s      $f2, $f18, $f8
    /* 25858 80024C58 46043380 */  add.s      $f14, $f6, $f4
    /* 2585C 80024C5C 4600703C */  c.lt.s     $f14, $f0
  .L80024C60:
    /* 25860 80024C60 00000000 */  nop
    /* 25864 80024C64 4502000A */  bc1fl      .L80024C90
    /* 25868 80024C68 24E70001 */   addiu     $a3, $a3, 0x1
    /* 2586C 80024C6C 460E0281 */  sub.s      $f10, $f0, $f14
    /* 25870 80024C70 C7A6003C */  lwc1       $f6, 0x3C($sp)
    /* 25874 80024C74 24090001 */  addiu      $t1, $zero, 0x1
    /* 25878 80024C78 460C0201 */  sub.s      $f8, $f0, $f12
    /* 2587C 80024C7C 46065102 */  mul.s      $f4, $f10, $f6
    /* 25880 80024C80 46082283 */  div.s      $f10, $f4, $f8
    /* 25884 80024C84 1000002F */  b          .L80024D44
    /* 25888 80024C88 460A1081 */   sub.s     $f2, $f2, $f10
    /* 2588C 80024C8C 24E70001 */  addiu      $a3, $a3, 0x1
  .L80024C90:
    /* 25890 80024C90 00E5082A */  slt        $at, $a3, $a1
    /* 25894 80024C94 24420002 */  addiu      $v0, $v0, 0x2
    /* 25898 80024C98 14200004 */  bnez       $at, .L80024CAC
    /* 2589C 80024C9C 24840002 */   addiu     $a0, $a0, 0x2
    /* 258A0 80024CA0 00003825 */  or         $a3, $zero, $zero
    /* 258A4 80024CA4 00001025 */  or         $v0, $zero, $zero
    /* 258A8 80024CA8 00602025 */  or         $a0, $v1, $zero
  .L80024CAC:
    /* 258AC 80024CAC 10C0001B */  beqz       $a2, .L80024D1C
    /* 258B0 80024CB0 46000306 */   mov.s     $f12, $f0
    /* 258B4 80024CB4 848B0002 */  lh         $t3, 0x2($a0)
    /* 258B8 80024CB8 848C0000 */  lh         $t4, 0x0($a0)
    /* 258BC 80024CBC 00C24021 */  addu       $t0, $a2, $v0
    /* 258C0 80024CC0 448B3000 */  mtc1       $t3, $f6
    /* 258C4 80024CC4 448C4000 */  mtc1       $t4, $f8
    /* 258C8 80024CC8 850F0002 */  lh         $t7, 0x2($t0)
    /* 258CC 80024CCC 46803120 */  cvt.s.w    $f4, $f6
    /* 258D0 80024CD0 850D0000 */  lh         $t5, 0x0($t0)
    /* 258D4 80024CD4 468042A0 */  cvt.s.w    $f10, $f8
    /* 258D8 80024CD8 448F4000 */  mtc1       $t7, $f8
    /* 258DC 80024CDC 460A2181 */  sub.s      $f6, $f4, $f10
    /* 258E0 80024CE0 448D5000 */  mtc1       $t5, $f10
    /* 258E4 80024CE4 46804120 */  cvt.s.w    $f4, $f8
    /* 258E8 80024CE8 46103502 */  mul.s      $f20, $f6, $f16
    /* 258EC 80024CEC 468051A0 */  cvt.s.w    $f6, $f10
    /* 258F0 80024CF0 C7AA0034 */  lwc1       $f10, 0x34($sp)
    /* 258F4 80024CF4 46062201 */  sub.s      $f8, $f4, $f6
    /* 258F8 80024CF8 C7A4001C */  lwc1       $f4, 0x1C($sp)
    /* 258FC 80024CFC 460A4582 */  mul.s      $f22, $f8, $f10
    /* 25900 80024D00 C7A80020 */  lwc1       $f8, 0x20($sp)
    /* 25904 80024D04 4604A182 */  mul.s      $f6, $f20, $f4
    /* 25908 80024D08 00000000 */  nop
    /* 2590C 80024D0C 4608B282 */  mul.s      $f10, $f22, $f8
    /* 25910 80024D10 460A3100 */  add.s      $f4, $f6, $f10
    /* 25914 80024D14 1000000A */  b          .L80024D40
    /* 25918 80024D18 46040000 */   add.s     $f0, $f0, $f4
  .L80024D1C:
    /* 2591C 80024D1C 848E0002 */  lh         $t6, 0x2($a0)
    /* 25920 80024D20 84980000 */  lh         $t8, 0x0($a0)
    /* 25924 80024D24 448E4000 */  mtc1       $t6, $f8
    /* 25928 80024D28 44985000 */  mtc1       $t8, $f10
    /* 2592C 80024D2C 468041A0 */  cvt.s.w    $f6, $f8
    /* 25930 80024D30 46805120 */  cvt.s.w    $f4, $f10
    /* 25934 80024D34 46043201 */  sub.s      $f8, $f6, $f4
    /* 25938 80024D38 46104282 */  mul.s      $f10, $f8, $f16
    /* 2593C 80024D3C 460A0000 */  add.s      $f0, $f0, $f10
  .L80024D40:
    /* 25940 80024D40 46121080 */  add.s      $f2, $f2, $f18
  .L80024D44:
    /* 25944 80024D44 5120FFC6 */  beql       $t1, $zero, .L80024C60
    /* 25948 80024D48 4600703C */   c.lt.s    $f14, $f0
    /* 2594C 80024D4C 11400002 */  beqz       $t2, .L80024D58
    /* 25950 80024D50 00000000 */   nop
    /* 25954 80024D54 E5420000 */  swc1       $f2, 0x0($t2)
  .L80024D58:
    /* 25958 80024D58 10000002 */  b          .L80024D64
    /* 2595C 80024D5C 24020001 */   addiu     $v0, $zero, 0x1
  .L80024D60:
    /* 25960 80024D60 00001025 */  or         $v0, $zero, $zero
  .L80024D64:
    /* 25964 80024D64 D7B40008 */  ldc1       $f20, 0x8($sp)
    /* 25968 80024D68 D7B60010 */  ldc1       $f22, 0x10($sp)
    /* 2596C 80024D6C 03E00008 */  jr         $ra
    /* 25970 80024D70 27BD0078 */   addiu     $sp, $sp, 0x78
endlabel objCalcAnimSpeed

/* Sets the blend speed of the main animation to 1023 divided by a number of frames. */
glabel objSetBlendTime
    /* 25974 80024D74 808F00AD */  lb         $t7, 0xAD($a0)
    /* 25978 80024D78 8C8E007C */  lw         $t6, 0x7C($a0)
    /* 2597C 80024D7C 240803FF */  addiu      $t0, $zero, 0x3FF
    /* 25980 80024D80 000FC080 */  sll        $t8, $t7, 2
    /* 25984 80024D84 01D8C821 */  addu       $t9, $t6, $t8
    /* 25988 80024D88 8F220000 */  lw         $v0, 0x0($t9)
    /* 2598C 80024D8C 1040000E */  beqz       $v0, .L80024DC8
    /* 25990 80024D90 00000000 */   nop
    /* 25994 80024D94 0105001A */  div        $zero, $t0, $a1
    /* 25998 80024D98 8C430028 */  lw         $v1, 0x28($v0)
    /* 2599C 80024D9C 00004812 */  mflo       $t1
    /* 259A0 80024DA0 14A00002 */  bnez       $a1, .L80024DAC
    /* 259A4 80024DA4 00000000 */   nop
    /* 259A8 80024DA8 0007000D */  break      7
  .L80024DAC:
    /* 259AC 80024DAC 2401FFFF */  addiu      $at, $zero, -0x1
    /* 259B0 80024DB0 14A10004 */  bne        $a1, $at, .L80024DC4
    /* 259B4 80024DB4 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 259B8 80024DB8 15010002 */  bne        $t0, $at, .L80024DC4
    /* 259BC 80024DBC 00000000 */   nop
    /* 259C0 80024DC0 0006000D */  break      6
  .L80024DC4:
    /* 259C4 80024DC4 A469005E */  sh         $t1, 0x5E($v1)
  .L80024DC8:
    /* 259C8 80024DC8 03E00008 */  jr         $ra
    /* 259CC 80024DCC 00000000 */   nop
endlabel objSetBlendTime

/* weight of the second pose of an animation state */
glabel objSetBlendWeight
    /* 259D0 80024DD0 AFA60008 */  sw         $a2, 0x8($sp)
    /* 259D4 80024DD4 00067400 */  sll        $t6, $a2, 16
    /* 259D8 80024DD8 AFA7000C */  sw         $a3, 0xC($sp)
    /* 259DC 80024DDC 0007C400 */  sll        $t8, $a3, 16
    /* 259E0 80024DE0 00183C03 */  sra        $a3, $t8, 16
    /* 259E4 80024DE4 000E3403 */  sra        $a2, $t6, 16
    /* 259E8 80024DE8 808900AD */  lb         $t1, 0xAD($a0)
    /* 259EC 80024DEC 8C88007C */  lw         $t0, 0x7C($a0)
    /* 259F0 80024DF0 00066040 */  sll        $t4, $a2, 1
    /* 259F4 80024DF4 00095080 */  sll        $t2, $t1, 2
    /* 259F8 80024DF8 010A5821 */  addu       $t3, $t0, $t2
    /* 259FC 80024DFC 8D620000 */  lw         $v0, 0x0($t3)
    /* 25A00 80024E00 10400008 */  beqz       $v0, .L80024E24
    /* 25A04 80024E04 00000000 */   nop
    /* 25A08 80024E08 50A00004 */  beql       $a1, $zero, .L80024E1C
    /* 25A0C 80024E0C 8C430028 */   lw        $v1, 0x28($v0)
    /* 25A10 80024E10 10000002 */  b          .L80024E1C
    /* 25A14 80024E14 8C43002C */   lw        $v1, 0x2C($v0)
    /* 25A18 80024E18 8C430028 */  lw         $v1, 0x28($v0)
  .L80024E1C:
    /* 25A1C 80024E1C 006C6821 */  addu       $t5, $v1, $t4
    /* 25A20 80024E20 A5A70058 */  sh         $a3, 0x58($t5)
  .L80024E24:
    /* 25A24 80024E24 03E00008 */  jr         $ra
    /* 25A28 80024E28 00000000 */   nop
endlabel objSetBlendWeight

/* weight of the second pose of an animation state */
glabel objGetBlendWeight
    /* 25A2C 80024E2C 808F00AD */  lb         $t7, 0xAD($a0)
    /* 25A30 80024E30 8C8E007C */  lw         $t6, 0x7C($a0)
    /* 25A34 80024E34 000FC080 */  sll        $t8, $t7, 2
    /* 25A38 80024E38 01D8C821 */  addu       $t9, $t6, $t8
    /* 25A3C 80024E3C 8F230000 */  lw         $v1, 0x0($t9)
    /* 25A40 80024E40 8C650028 */  lw         $a1, 0x28($v1)
    /* 25A44 80024E44 84A20058 */  lh         $v0, 0x58($a1)
    /* 25A48 80024E48 03E00008 */  jr         $ra
    /* 25A4C 80024E4C 00000000 */   nop
endlabel objGetBlendWeight

/* objSetAnim for the second animation layer of a model. */
glabel objSetSecondAnim
    /* 25A50 80024E50 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 25A54 80024E54 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 25A58 80024E58 AFB00018 */  sw         $s0, 0x18($sp)
    /* 25A5C 80024E5C 44866000 */  mtc1       $a2, $f12
    /* 25A60 80024E60 44810000 */  mtc1       $at, $f0
    /* 25A64 80024E64 30E600FF */  andi       $a2, $a3, 0xFF
    /* 25A68 80024E68 00A08025 */  or         $s0, $a1, $zero
    /* 25A6C 80024E6C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 25A70 80024E70 AFA7003C */  sw         $a3, 0x3C($sp)
    /* 25A74 80024E74 460C003C */  c.lt.s     $f0, $f12
    /* 25A78 80024E78 00000000 */  nop
    /* 25A7C 80024E7C 45020004 */  bc1fl      .L80024E90
    /* 25A80 80024E80 44802000 */   mtc1      $zero, $f4
    /* 25A84 80024E84 10000009 */  b          .L80024EAC
    /* 25A88 80024E88 46000306 */   mov.s     $f12, $f0
    /* 25A8C 80024E8C 44802000 */  mtc1       $zero, $f4
  .L80024E90:
    /* 25A90 80024E90 00000000 */  nop
    /* 25A94 80024E94 4604603C */  c.lt.s     $f12, $f4
    /* 25A98 80024E98 00000000 */  nop
    /* 25A9C 80024E9C 45020004 */  bc1fl      .L80024EB0
    /* 25AA0 80024EA0 808F00AD */   lb        $t7, 0xAD($a0)
    /* 25AA4 80024EA4 44806000 */  mtc1       $zero, $f12
    /* 25AA8 80024EA8 00000000 */  nop
  .L80024EAC:
    /* 25AAC 80024EAC 808F00AD */  lb         $t7, 0xAD($a0)
  .L80024EB0:
    /* 25AB0 80024EB0 8C8E007C */  lw         $t6, 0x7C($a0)
    /* 25AB4 80024EB4 E48C009C */  swc1       $f12, 0x9C($a0)
    /* 25AB8 80024EB8 000FC080 */  sll        $t8, $t7, 2
    /* 25ABC 80024EBC 01D8C821 */  addu       $t9, $t6, $t8
    /* 25AC0 80024EC0 8F220000 */  lw         $v0, 0x0($t9)
    /* 25AC4 80024EC4 8C470000 */  lw         $a3, 0x0($v0)
    /* 25AC8 80024EC8 84E80066 */  lh         $t0, 0x66($a3)
    /* 25ACC 80024ECC 55000004 */  bnel       $t0, $zero, .L80024EE0
    /* 25AD0 80024ED0 8C43002C */   lw        $v1, 0x2C($v0)
    /* 25AD4 80024ED4 10000082 */  b          .L800250E0
    /* 25AD8 80024ED8 00001025 */   or        $v0, $zero, $zero
    /* 25ADC 80024EDC 8C43002C */  lw         $v1, 0x2C($v0)
  .L80024EE0:
    /* 25AE0 80024EE0 240EFFFF */  addiu      $t6, $zero, -0x1
    /* 25AE4 80024EE4 00104203 */  sra        $t0, $s0, 8
    /* 25AE8 80024EE8 94690044 */  lhu        $t1, 0x44($v1)
    /* 25AEC 80024EEC C4660004 */  lwc1       $f6, 0x4($v1)
    /* 25AF0 80024EF0 C4680014 */  lwc1       $f8, 0x14($v1)
    /* 25AF4 80024EF4 C46A000C */  lwc1       $f10, 0xC($v1)
    /* 25AF8 80024EF8 8C6A0034 */  lw         $t2, 0x34($v1)
    /* 25AFC 80024EFC 806B0060 */  lb         $t3, 0x60($v1)
    /* 25B00 80024F00 946C0048 */  lhu        $t4, 0x48($v1)
    /* 25B04 80024F04 8C6D003C */  lw         $t5, 0x3C($v1)
    /* 25B08 80024F08 846F005A */  lh         $t7, 0x5A($v1)
    /* 25B0C 80024F0C A0660063 */  sb         $a2, 0x63($v1)
    /* 25B10 80024F10 A460005A */  sh         $zero, 0x5A($v1)
    /* 25B14 80024F14 A46E0064 */  sh         $t6, 0x64($v1)
    /* 25B18 80024F18 A4690046 */  sh         $t1, 0x46($v1)
    /* 25B1C 80024F1C E4660008 */  swc1       $f6, 0x8($v1)
    /* 25B20 80024F20 E4680018 */  swc1       $f8, 0x18($v1)
    /* 25B24 80024F24 E46A0010 */  swc1       $f10, 0x10($v1)
    /* 25B28 80024F28 AC6A0038 */  sw         $t2, 0x38($v1)
    /* 25B2C 80024F2C A06B0061 */  sb         $t3, 0x61($v1)
    /* 25B30 80024F30 A46C004A */  sh         $t4, 0x4A($v1)
    /* 25B34 80024F34 AC6D0040 */  sw         $t5, 0x40($v1)
    /* 25B38 80024F38 A46F005C */  sh         $t7, 0x5C($v1)
    /* 25B3C 80024F3C 849800A2 */  lh         $t8, 0xA2($a0)
    /* 25B40 80024F40 00084840 */  sll        $t1, $t0, 1
    /* 25B44 80024F44 A49000A2 */  sh         $s0, 0xA2($a0)
    /* 25B48 80024F48 00E95021 */  addu       $t2, $a3, $t1
    /* 25B4C 80024F4C 854B0040 */  lh         $t3, 0x40($t2)
    /* 25B50 80024F50 84E20066 */  lh         $v0, 0x66($a3)
    /* 25B54 80024F54 02182826 */  xor        $a1, $s0, $t8
    /* 25B58 80024F58 320C00FF */  andi       $t4, $s0, 0xFF
    /* 25B5C 80024F5C 0005282B */  sltu       $a1, $zero, $a1
    /* 25B60 80024F60 016C8021 */  addu       $s0, $t3, $t4
    /* 25B64 80024F64 30B900FF */  andi       $t9, $a1, 0xFF
    /* 25B68 80024F68 0202082A */  slt        $at, $s0, $v0
    /* 25B6C 80024F6C 14200002 */  bnez       $at, .L80024F78
    /* 25B70 80024F70 03202825 */   or        $a1, $t9, $zero
    /* 25B74 80024F74 2450FFFF */  addiu      $s0, $v0, -0x1
  .L80024F78:
    /* 25B78 80024F78 06030003 */  bgezl      $s0, .L80024F88
    /* 25B7C 80024F7C 90ED0071 */   lbu       $t5, 0x71($a3)
    /* 25B80 80024F80 00008025 */  or         $s0, $zero, $zero
    /* 25B84 80024F84 90ED0071 */  lbu        $t5, 0x71($a3)
  .L80024F88:
    /* 25B88 80024F88 31AF0040 */  andi       $t7, $t5, 0x40
    /* 25B8C 80024F8C 51E00021 */  beql       $t7, $zero, .L80025014
    /* 25B90 80024F90 A4700044 */   sh        $s0, 0x44($v1)
    /* 25B94 80024F94 10A00018 */  beqz       $a1, .L80024FF8
    /* 25B98 80024F98 24180001 */   addiu     $t8, $zero, 0x1
    /* 25B9C 80024F9C 806E0062 */  lb         $t6, 0x62($v1)
    /* 25BA0 80024FA0 00105040 */  sll        $t2, $s0, 1
    /* 25BA4 80024FA4 00102C00 */  sll        $a1, $s0, 16
    /* 25BA8 80024FA8 030EC823 */  subu       $t9, $t8, $t6
    /* 25BAC 80024FAC A0790062 */  sb         $t9, 0x62($v1)
    /* 25BB0 80024FB0 80680062 */  lb         $t0, 0x62($v1)
    /* 25BB4 80024FB4 00056403 */  sra        $t4, $a1, 16
    /* 25BB8 80024FB8 01802825 */  or         $a1, $t4, $zero
    /* 25BBC 80024FBC A4680044 */  sh         $t0, 0x44($v1)
    /* 25BC0 80024FC0 8CE90030 */  lw         $t1, 0x30($a3)
    /* 25BC4 80024FC4 310DFFFF */  andi       $t5, $t0, 0xFFFF
    /* 25BC8 80024FC8 000D7880 */  sll        $t7, $t5, 2
    /* 25BCC 80024FCC 006FC021 */  addu       $t8, $v1, $t7
    /* 25BD0 80024FD0 012A5821 */  addu       $t3, $t1, $t2
    /* 25BD4 80024FD4 85640000 */  lh         $a0, 0x0($t3)
    /* 25BD8 80024FD8 8F06001C */  lw         $a2, 0x1C($t8)
    /* 25BDC 80024FDC E7AC0038 */  swc1       $f12, 0x38($sp)
    /* 25BE0 80024FE0 0C006446 */  jal        animLoad
    /* 25BE4 80024FE4 AFA30020 */   sw        $v1, 0x20($sp)
    /* 25BE8 80024FE8 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 25BEC 80024FEC 44810000 */  mtc1       $at, $f0
    /* 25BF0 80024FF0 8FA30020 */  lw         $v1, 0x20($sp)
    /* 25BF4 80024FF4 C7AC0038 */  lwc1       $f12, 0x38($sp)
  .L80024FF8:
    /* 25BF8 80024FF8 946E0044 */  lhu        $t6, 0x44($v1)
    /* 25BFC 80024FFC 000EC880 */  sll        $t9, $t6, 2
    /* 25C00 80025000 00794021 */  addu       $t0, $v1, $t9
    /* 25C04 80025004 8D04001C */  lw         $a0, 0x1C($t0)
    /* 25C08 80025008 10000007 */  b          .L80025028
    /* 25C0C 8002500C 24840080 */   addiu     $a0, $a0, 0x80
    /* 25C10 80025010 A4700044 */  sh         $s0, 0x44($v1)
  .L80025014:
    /* 25C14 80025014 8CE90010 */  lw         $t1, 0x10($a3)
    /* 25C18 80025018 320AFFFF */  andi       $t2, $s0, 0xFFFF
    /* 25C1C 8002501C 000A5880 */  sll        $t3, $t2, 2
    /* 25C20 80025020 012B6021 */  addu       $t4, $t1, $t3
    /* 25C24 80025024 8D840000 */  lw         $a0, 0x0($t4)
  .L80025028:
    /* 25C28 80025028 24820006 */  addiu      $v0, $a0, 0x6
    /* 25C2C 8002502C AC620034 */  sw         $v0, 0x34($v1)
    /* 25C30 80025030 808D0001 */  lb         $t5, 0x1($a0)
    /* 25C34 80025034 31AF00F0 */  andi       $t7, $t5, 0xF0
    /* 25C38 80025038 A06F0060 */  sb         $t7, 0x60($v1)
    /* 25C3C 8002503C 90580001 */  lbu        $t8, 0x1($v0)
    /* 25C40 80025040 44988000 */  mtc1       $t8, $f16
    /* 25C44 80025044 07010005 */  bgez       $t8, .L8002505C
    /* 25C48 80025048 468084A0 */   cvt.s.w   $f18, $f16
    /* 25C4C 8002504C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 25C50 80025050 44812000 */  mtc1       $at, $f4
    /* 25C54 80025054 00000000 */  nop
    /* 25C58 80025058 46049480 */  add.s      $f18, $f18, $f4
  .L8002505C:
    /* 25C5C 8002505C 806E0060 */  lb         $t6, 0x60($v1)
    /* 25C60 80025060 E4720014 */  swc1       $f18, 0x14($v1)
    /* 25C64 80025064 55C00005 */  bnel       $t6, $zero, .L8002507C
    /* 25C68 80025068 80820001 */   lb        $v0, 0x1($a0)
    /* 25C6C 8002506C C4660014 */  lwc1       $f6, 0x14($v1)
    /* 25C70 80025070 46003201 */  sub.s      $f8, $f6, $f0
    /* 25C74 80025074 E4680014 */  swc1       $f8, 0x14($v1)
    /* 25C78 80025078 80820001 */  lb         $v0, 0x1($a0)
  .L8002507C:
    /* 25C7C 8002507C 240403FF */  addiu      $a0, $zero, 0x3FF
    /* 25C80 80025080 3059000F */  andi       $t9, $v0, 0xF
    /* 25C84 80025084 13200010 */  beqz       $t9, .L800250C8
    /* 25C88 80025088 03201025 */   or        $v0, $t9, $zero
    /* 25C8C 8002508C 0099001A */  div        $zero, $a0, $t9
    /* 25C90 80025090 C46A000C */  lwc1       $f10, 0xC($v1)
    /* 25C94 80025094 00004012 */  mflo       $t0
    /* 25C98 80025098 A468005E */  sh         $t0, 0x5E($v1)
    /* 25C9C 8002509C A4640058 */  sh         $a0, 0x58($v1)
    /* 25CA0 800250A0 E46A0010 */  swc1       $f10, 0x10($v1)
    /* 25CA4 800250A4 14400002 */  bnez       $v0, .L800250B0
    /* 25CA8 800250A8 00000000 */   nop
    /* 25CAC 800250AC 0007000D */  break      7
  .L800250B0:
    /* 25CB0 800250B0 2401FFFF */  addiu      $at, $zero, -0x1
    /* 25CB4 800250B4 14410004 */  bne        $v0, $at, .L800250C8
    /* 25CB8 800250B8 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 25CBC 800250BC 14810002 */  bne        $a0, $at, .L800250C8
    /* 25CC0 800250C0 00000000 */   nop
    /* 25CC4 800250C4 0006000D */  break      6
  .L800250C8:
    /* 25CC8 800250C8 C4640014 */  lwc1       $f4, 0x14($v1)
    /* 25CCC 800250CC 44808000 */  mtc1       $zero, $f16
    /* 25CD0 800250D0 00001025 */  or         $v0, $zero, $zero
    /* 25CD4 800250D4 460C2482 */  mul.s      $f18, $f4, $f12
    /* 25CD8 800250D8 E470000C */  swc1       $f16, 0xC($v1)
    /* 25CDC 800250DC E4720004 */  swc1       $f18, 0x4($v1)
  .L800250E0:
    /* 25CE0 800250E0 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 25CE4 800250E4 8FB00018 */  lw         $s0, 0x18($sp)
    /* 25CE8 800250E8 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 25CEC 800250EC 03E00008 */  jr         $ra
    /* 25CF0 800250F0 00000000 */   nop
endlabel objSetSecondAnim

/* position in the second animation (+0x9C), kept between 0 and 0.999; no caller */
glabel objSetSecondAnimProgress
    /* 25CF4 800250F4 3C01800A */  lui        $at, %hi(D_8009983C)
    /* 25CF8 800250F8 44856000 */  mtc1       $a1, $f12
    /* 25CFC 800250FC C420983C */  lwc1       $f0, %lo(D_8009983C)($at)
    /* 25D00 80025100 460C003C */  c.lt.s     $f0, $f12
    /* 25D04 80025104 00001025 */  or         $v0, $zero, $zero
    /* 25D08 80025108 45020004 */  bc1fl      .L8002511C
    /* 25D0C 8002510C 44800000 */   mtc1      $zero, $f0
    /* 25D10 80025110 10000008 */  b          .L80025134
    /* 25D14 80025114 46000306 */   mov.s     $f12, $f0
    /* 25D18 80025118 44800000 */  mtc1       $zero, $f0
  .L8002511C:
    /* 25D1C 8002511C 00000000 */  nop
    /* 25D20 80025120 4600603C */  c.lt.s     $f12, $f0
    /* 25D24 80025124 00000000 */  nop
    /* 25D28 80025128 45020003 */  bc1fl      .L80025138
    /* 25D2C 8002512C E48C009C */   swc1      $f12, 0x9C($a0)
    /* 25D30 80025130 46000306 */  mov.s      $f12, $f0
  .L80025134:
    /* 25D34 80025134 E48C009C */  swc1       $f12, 0x9C($a0)
  .L80025138:
    /* 25D38 80025138 03E00008 */  jr         $ra
    /* 25D3C 8002513C 00000000 */   nop
endlabel objSetSecondAnimProgress

/* objAdvanceAnim for the second animation layer. */
glabel objAdvanceSecondAnim
    /* 25D40 80025140 44856000 */  mtc1       $a1, $f12
    /* 25D44 80025144 44867000 */  mtc1       $a2, $f14
    /* 25D48 80025148 00000000 */  nop
    /* 25D4C 8002514C 808F00AD */  lb         $t7, 0xAD($a0)
    /* 25D50 80025150 8C8E007C */  lw         $t6, 0x7C($a0)
    /* 25D54 80025154 00001825 */  or         $v1, $zero, $zero
    /* 25D58 80025158 000FC080 */  sll        $t8, $t7, 2
    /* 25D5C 8002515C 01D8C821 */  addu       $t9, $t6, $t8
    /* 25D60 80025160 8F220000 */  lw         $v0, 0x0($t9)
    /* 25D64 80025164 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 25D68 80025168 85EE0066 */  lh         $t6, 0x66($t7)
    /* 25D6C 8002516C 5DC00004 */  bgtzl      $t6, .L80025180
    /* 25D70 80025170 8C45002C */   lw        $a1, 0x2C($v0)
    /* 25D74 80025174 03E00008 */  jr         $ra
    /* 25D78 80025178 00001025 */   or        $v0, $zero, $zero
    /* 25D7C 8002517C 8C45002C */  lw         $a1, 0x2C($v0)
  .L80025180:
    /* 25D80 80025180 C4A40014 */  lwc1       $f4, 0x14($a1)
    /* 25D84 80025184 84B80058 */  lh         $t8, 0x58($a1)
    /* 25D88 80025188 460C2182 */  mul.s      $f6, $f4, $f12
    /* 25D8C 8002518C E4A6000C */  swc1       $f6, 0xC($a1)
    /* 25D90 80025190 460E6302 */  mul.s      $f12, $f12, $f14
    /* 25D94 80025194 53000045 */  beql       $t8, $zero, .L800252AC
    /* 25D98 80025198 C482009C */   lwc1      $f2, 0x9C($a0)
    /* 25D9C 8002519C 80B90063 */  lb         $t9, 0x63($a1)
    /* 25DA0 800251A0 332F0008 */  andi       $t7, $t9, 0x8
    /* 25DA4 800251A4 51E00004 */  beql       $t7, $zero, .L800251B8
    /* 25DA8 800251A8 C4A40010 */   lwc1      $f4, 0x10($a1)
    /* 25DAC 800251AC C4A8000C */  lwc1       $f8, 0xC($a1)
    /* 25DB0 800251B0 E4A80010 */  swc1       $f8, 0x10($a1)
    /* 25DB4 800251B4 C4A40010 */  lwc1       $f4, 0x10($a1)
  .L800251B8:
    /* 25DB8 800251B8 C4AA0008 */  lwc1       $f10, 0x8($a1)
    /* 25DBC 800251BC 80AE0061 */  lb         $t6, 0x61($a1)
    /* 25DC0 800251C0 460E2182 */  mul.s      $f6, $f4, $f14
    /* 25DC4 800251C4 C4A20018 */  lwc1       $f2, 0x18($a1)
    /* 25DC8 800251C8 46065200 */  add.s      $f8, $f10, $f6
    /* 25DCC 800251CC 11C00011 */  beqz       $t6, .L80025214
    /* 25DD0 800251D0 E4A80008 */   swc1      $f8, 0x8($a1)
    /* 25DD4 800251D4 44808000 */  mtc1       $zero, $f16
    /* 25DD8 800251D8 C4A00008 */  lwc1       $f0, 0x8($a1)
    /* 25DDC 800251DC 4610003C */  c.lt.s     $f0, $f16
    /* 25DE0 800251E0 00000000 */  nop
    /* 25DE4 800251E4 45020005 */  bc1fl      .L800251FC
    /* 25DE8 800251E8 4600103E */   c.le.s    $f2, $f0
    /* 25DEC 800251EC 46020100 */  add.s      $f4, $f0, $f2
    /* 25DF0 800251F0 E4A40008 */  swc1       $f4, 0x8($a1)
    /* 25DF4 800251F4 C4A00008 */  lwc1       $f0, 0x8($a1)
    /* 25DF8 800251F8 4600103E */  c.le.s     $f2, $f0
  .L800251FC:
    /* 25DFC 800251FC 00000000 */  nop
    /* 25E00 80025200 45020012 */  bc1fl      .L8002524C
    /* 25E04 80025204 80B80063 */   lb        $t8, 0x63($a1)
    /* 25E08 80025208 46020281 */  sub.s      $f10, $f0, $f2
    /* 25E0C 8002520C 1000000E */  b          .L80025248
    /* 25E10 80025210 E4AA0008 */   swc1      $f10, 0x8($a1)
  .L80025214:
    /* 25E14 80025214 44808000 */  mtc1       $zero, $f16
    /* 25E18 80025218 C4A00008 */  lwc1       $f0, 0x8($a1)
    /* 25E1C 8002521C 4610003C */  c.lt.s     $f0, $f16
    /* 25E20 80025220 00000000 */  nop
    /* 25E24 80025224 45020004 */  bc1fl      .L80025238
    /* 25E28 80025228 4600103C */   c.lt.s    $f2, $f0
    /* 25E2C 8002522C E4B00008 */  swc1       $f16, 0x8($a1)
    /* 25E30 80025230 C4A00008 */  lwc1       $f0, 0x8($a1)
    /* 25E34 80025234 4600103C */  c.lt.s     $f2, $f0
  .L80025238:
    /* 25E38 80025238 00000000 */  nop
    /* 25E3C 8002523C 45020003 */  bc1fl      .L8002524C
    /* 25E40 80025240 80B80063 */   lb        $t8, 0x63($a1)
    /* 25E44 80025244 E4A20008 */  swc1       $f2, 0x8($a1)
  .L80025248:
    /* 25E48 80025248 80B80063 */  lb         $t8, 0x63($a1)
  .L8002524C:
    /* 25E4C 8002524C 33190002 */  andi       $t9, $t8, 0x2
    /* 25E50 80025250 5720000E */  bnel       $t9, $zero, .L8002528C
    /* 25E54 80025254 84A20058 */   lh        $v0, 0x58($a1)
    /* 25E58 80025258 84AE005E */  lh         $t6, 0x5E($a1)
    /* 25E5C 8002525C 84AF0058 */  lh         $t7, 0x58($a1)
    /* 25E60 80025260 448E2000 */  mtc1       $t6, $f4
    /* 25E64 80025264 448F3000 */  mtc1       $t7, $f6
    /* 25E68 80025268 468022A0 */  cvt.s.w    $f10, $f4
    /* 25E6C 8002526C 46803220 */  cvt.s.w    $f8, $f6
    /* 25E70 80025270 460E5182 */  mul.s      $f6, $f10, $f14
    /* 25E74 80025274 46064101 */  sub.s      $f4, $f8, $f6
    /* 25E78 80025278 4600228D */  trunc.w.s  $f10, $f4
    /* 25E7C 8002527C 44195000 */  mfc1       $t9, $f10
    /* 25E80 80025280 00000000 */  nop
    /* 25E84 80025284 A4B90058 */  sh         $t9, 0x58($a1)
    /* 25E88 80025288 84A20058 */  lh         $v0, 0x58($a1)
  .L8002528C:
    /* 25E8C 8002528C 04410003 */  bgez       $v0, .L8002529C
    /* 25E90 80025290 00000000 */   nop
    /* 25E94 80025294 A4A00058 */  sh         $zero, 0x58($a1)
    /* 25E98 80025298 84A20058 */  lh         $v0, 0x58($a1)
  .L8002529C:
    /* 25E9C 8002529C 54400003 */  bnel       $v0, $zero, .L800252AC
    /* 25EA0 800252A0 C482009C */   lwc1      $f2, 0x9C($a0)
    /* 25EA4 800252A4 A4A0005C */  sh         $zero, 0x5C($a1)
    /* 25EA8 800252A8 C482009C */  lwc1       $f2, 0x9C($a0)
  .L800252AC:
    /* 25EAC 800252AC 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 25EB0 800252B0 44819000 */  mtc1       $at, $f18
    /* 25EB4 800252B4 460C1200 */  add.s      $f8, $f2, $f12
    /* 25EB8 800252B8 46001006 */  mov.s      $f0, $f2
    /* 25EBC 800252BC 44808000 */  mtc1       $zero, $f16
    /* 25EC0 800252C0 E488009C */  swc1       $f8, 0x9C($a0)
    /* 25EC4 800252C4 C482009C */  lwc1       $f2, 0x9C($a0)
    /* 25EC8 800252C8 4602903E */  c.le.s     $f18, $f2
    /* 25ECC 800252CC 00000000 */  nop
    /* 25ED0 800252D0 45020015 */  bc1fl      .L80025328
    /* 25ED4 800252D4 4610103C */   c.lt.s    $f2, $f16
    /* 25ED8 800252D8 80AF0060 */  lb         $t7, 0x60($a1)
    /* 25EDC 800252DC 51E0000F */  beql       $t7, $zero, .L8002531C
    /* 25EE0 800252E0 E492009C */   swc1      $f18, 0x9C($a0)
    /* 25EE4 800252E4 4602903E */  c.le.s     $f18, $f2
    /* 25EE8 800252E8 00000000 */  nop
    /* 25EEC 800252EC 4500000B */  bc1f       .L8002531C
    /* 25EF0 800252F0 00000000 */   nop
    /* 25EF4 800252F4 46121181 */  sub.s      $f6, $f2, $f18
  .L800252F8:
    /* 25EF8 800252F8 E486009C */  swc1       $f6, 0x9C($a0)
    /* 25EFC 800252FC C482009C */  lwc1       $f2, 0x9C($a0)
    /* 25F00 80025300 4602903E */  c.le.s     $f18, $f2
    /* 25F04 80025304 00000000 */  nop
    /* 25F08 80025308 4503FFFB */  bc1tl      .L800252F8
    /* 25F0C 8002530C 46121181 */   sub.s     $f6, $f2, $f18
    /* 25F10 80025310 1000001A */  b          .L8002537C
    /* 25F14 80025314 24030001 */   addiu     $v1, $zero, 0x1
    /* 25F18 80025318 E492009C */  swc1       $f18, 0x9C($a0)
  .L8002531C:
    /* 25F1C 8002531C 10000017 */  b          .L8002537C
    /* 25F20 80025320 24030001 */   addiu     $v1, $zero, 0x1
    /* 25F24 80025324 4610103C */  c.lt.s     $f2, $f16
  .L80025328:
    /* 25F28 80025328 00000000 */  nop
    /* 25F2C 8002532C 45000013 */  bc1f       .L8002537C
    /* 25F30 80025330 00000000 */   nop
    /* 25F34 80025334 80AE0060 */  lb         $t6, 0x60($a1)
    /* 25F38 80025338 24030001 */  addiu      $v1, $zero, 0x1
    /* 25F3C 8002533C 51C0000F */  beql       $t6, $zero, .L8002537C
    /* 25F40 80025340 E490009C */   swc1      $f16, 0x9C($a0)
    /* 25F44 80025344 4610103C */  c.lt.s     $f2, $f16
    /* 25F48 80025348 00000000 */  nop
    /* 25F4C 8002534C 4500000B */  bc1f       .L8002537C
    /* 25F50 80025350 00000000 */   nop
    /* 25F54 80025354 46121100 */  add.s      $f4, $f2, $f18
  .L80025358:
    /* 25F58 80025358 E484009C */  swc1       $f4, 0x9C($a0)
    /* 25F5C 8002535C C482009C */  lwc1       $f2, 0x9C($a0)
    /* 25F60 80025360 4610103C */  c.lt.s     $f2, $f16
    /* 25F64 80025364 00000000 */  nop
    /* 25F68 80025368 4503FFFB */  bc1tl      .L80025358
    /* 25F6C 8002536C 46121100 */   add.s     $f4, $f2, $f18
    /* 25F70 80025370 10000002 */  b          .L8002537C
    /* 25F74 80025374 00000000 */   nop
    /* 25F78 80025378 E490009C */  swc1       $f16, 0x9C($a0)
  .L8002537C:
    /* 25F7C 8002537C 54E00004 */  bnel       $a3, $zero, .L80025390
    /* 25F80 80025380 A0E00012 */   sb        $zero, 0x12($a3)
    /* 25F84 80025384 03E00008 */  jr         $ra
    /* 25F88 80025388 00601025 */   or        $v0, $v1, $zero
    /* 25F8C 8002538C A0E00012 */  sb         $zero, 0x12($a3)
  .L80025390:
    /* 25F90 80025390 8C980060 */  lw         $t8, 0x60($a0)
    /* 25F94 80025394 53000068 */  beql       $t8, $zero, .L80025538
    /* 25F98 80025398 00601025 */   or        $v0, $v1, $zero
    /* 25F9C 8002539C A0E0001B */  sb         $zero, 0x1B($a3)
    /* 25FA0 800253A0 8C990060 */  lw         $t9, 0x60($a0)
    /* 25FA4 800253A4 3C014400 */  lui        $at, (0x44000000 >> 16)
    /* 25FA8 800253A8 8F220000 */  lw         $v0, 0x0($t9)
    /* 25FAC 800253AC 00027843 */  sra        $t7, $v0, 1
    /* 25FB0 800253B0 11E00060 */  beqz       $t7, .L80025534
    /* 25FB4 800253B4 01E01025 */   or        $v0, $t7, $zero
    /* 25FB8 800253B8 44811000 */  mtc1       $at, $f2
    /* 25FBC 800253BC C48A009C */  lwc1       $f10, 0x9C($a0)
    /* 25FC0 800253C0 00004025 */  or         $t0, $zero, $zero
    /* 25FC4 800253C4 46025202 */  mul.s      $f8, $f10, $f2
    /* 25FC8 800253C8 00000000 */  nop
    /* 25FCC 800253CC 46020102 */  mul.s      $f4, $f0, $f2
    /* 25FD0 800253D0 4600418D */  trunc.w.s  $f6, $f8
    /* 25FD4 800253D4 4600228D */  trunc.w.s  $f10, $f4
    /* 25FD8 800253D8 44063000 */  mfc1       $a2, $f6
    /* 25FDC 800253DC 44055000 */  mfc1       $a1, $f10
    /* 25FE0 800253E0 00000000 */  nop
    /* 25FE4 800253E4 00C5082A */  slt        $at, $a2, $a1
    /* 25FE8 800253E8 10200002 */  beqz       $at, .L800253F4
    /* 25FEC 800253EC 00000000 */   nop
    /* 25FF0 800253F0 24080001 */  addiu      $t0, $zero, 0x1
  .L800253F4:
    /* 25FF4 800253F4 4610603C */  c.lt.s     $f12, $f16
    /* 25FF8 800253F8 35190002 */  ori        $t9, $t0, 0x2
    /* 25FFC 800253FC 45000002 */  bc1f       .L80025408
    /* 26000 80025400 00000000 */   nop
    /* 26004 80025404 03204025 */  or         $t0, $t9, $zero
  .L80025408:
    /* 26008 80025408 5840004B */  blezl      $v0, .L80025538
    /* 2600C 8002540C 00601025 */   or        $v0, $v1, $zero
    /* 26010 80025410 80EA001B */  lb         $t2, 0x1B($a3)
    /* 26014 80025414 00005840 */  sll        $t3, $zero, 1
    /* 26018 80025418 00026840 */  sll        $t5, $v0, 1
    /* 2601C 8002541C 29410008 */  slti       $at, $t2, 0x8
    /* 26020 80025420 50200045 */  beql       $at, $zero, .L80025538
    /* 26024 80025424 00601025 */   or        $v0, $v1, $zero
    /* 26028 80025428 8C8F0060 */  lw         $t7, 0x60($a0)
  .L8002542C:
    /* 2602C 8002542C 2401007F */  addiu      $at, $zero, 0x7F
    /* 26030 80025430 8DEE0004 */  lw         $t6, 0x4($t7)
    /* 26034 80025434 01CBC021 */  addu       $t8, $t6, $t3
    /* 26038 80025438 87090000 */  lh         $t1, 0x0($t8)
    /* 2603C 8002543C 256B0002 */  addiu      $t3, $t3, 0x2
    /* 26040 80025440 0009CA43 */  sra        $t9, $t1, 9
    /* 26044 80025444 332F007F */  andi       $t7, $t9, 0x7F
    /* 26048 80025448 312C01FF */  andi       $t4, $t1, 0x1FF
    /* 2604C 8002544C 11E10032 */  beq        $t7, $at, .L80025518
    /* 26050 80025450 01E04825 */   or        $t1, $t7, $zero
    /* 26054 80025454 15000009 */  bnez       $t0, .L8002547C
    /* 26058 80025458 0185082A */   slt       $at, $t4, $a1
    /* 2605C 8002545C 14200007 */  bnez       $at, .L8002547C
    /* 26060 80025460 0186082A */   slt       $at, $t4, $a2
    /* 26064 80025464 10200005 */  beqz       $at, .L8002547C
    /* 26068 80025468 00EA7021 */   addu      $t6, $a3, $t2
    /* 2606C 8002546C A1CF0013 */  sb         $t7, 0x13($t6)
    /* 26070 80025470 80F8001B */  lb         $t8, 0x1B($a3)
    /* 26074 80025474 27190001 */  addiu      $t9, $t8, 0x1
    /* 26078 80025478 A0F9001B */  sb         $t9, 0x1B($a3)
  .L8002547C:
    /* 2607C 8002547C 24010001 */  addiu      $at, $zero, 0x1
    /* 26080 80025480 1501000B */  bne        $t0, $at, .L800254B0
    /* 26084 80025484 0185082A */   slt       $at, $t4, $a1
    /* 26088 80025488 10200003 */  beqz       $at, .L80025498
    /* 2608C 8002548C 0186082A */   slt       $at, $t4, $a2
    /* 26090 80025490 50200008 */  beql       $at, $zero, .L800254B4
    /* 26094 80025494 24010003 */   addiu     $at, $zero, 0x3
  .L80025498:
    /* 26098 80025498 80EF001B */  lb         $t7, 0x1B($a3)
    /* 2609C 8002549C 00EF7021 */  addu       $t6, $a3, $t7
    /* 260A0 800254A0 A1C90013 */  sb         $t1, 0x13($t6)
    /* 260A4 800254A4 80F8001B */  lb         $t8, 0x1B($a3)
    /* 260A8 800254A8 27190001 */  addiu      $t9, $t8, 0x1
    /* 260AC 800254AC A0F9001B */  sb         $t9, 0x1B($a3)
  .L800254B0:
    /* 260B0 800254B0 24010003 */  addiu      $at, $zero, 0x3
  .L800254B4:
    /* 260B4 800254B4 1501000B */  bne        $t0, $at, .L800254E4
    /* 260B8 800254B8 00CC082A */   slt       $at, $a2, $t4
    /* 260BC 800254BC 10200009 */  beqz       $at, .L800254E4
    /* 260C0 800254C0 00AC082A */   slt       $at, $a1, $t4
    /* 260C4 800254C4 54200008 */  bnel       $at, $zero, .L800254E8
    /* 260C8 800254C8 24010002 */   addiu     $at, $zero, 0x2
    /* 260CC 800254CC 80EF001B */  lb         $t7, 0x1B($a3)
    /* 260D0 800254D0 00EF7021 */  addu       $t6, $a3, $t7
    /* 260D4 800254D4 A1C90013 */  sb         $t1, 0x13($t6)
    /* 260D8 800254D8 80F8001B */  lb         $t8, 0x1B($a3)
    /* 260DC 800254DC 27190001 */  addiu      $t9, $t8, 0x1
    /* 260E0 800254E0 A0F9001B */  sb         $t9, 0x1B($a3)
  .L800254E4:
    /* 260E4 800254E4 24010002 */  addiu      $at, $zero, 0x2
  .L800254E8:
    /* 260E8 800254E8 1501000B */  bne        $t0, $at, .L80025518
    /* 260EC 800254EC 00CC082A */   slt       $at, $a2, $t4
    /* 260F0 800254F0 14200003 */  bnez       $at, .L80025500
    /* 260F4 800254F4 00AC082A */   slt       $at, $a1, $t4
    /* 260F8 800254F8 54200008 */  bnel       $at, $zero, .L8002551C
    /* 260FC 800254FC 016D082A */   slt       $at, $t3, $t5
  .L80025500:
    /* 26100 80025500 80EF001B */  lb         $t7, 0x1B($a3)
    /* 26104 80025504 00EF7021 */  addu       $t6, $a3, $t7
    /* 26108 80025508 A1C90013 */  sb         $t1, 0x13($t6)
    /* 2610C 8002550C 80F8001B */  lb         $t8, 0x1B($a3)
    /* 26110 80025510 27190001 */  addiu      $t9, $t8, 0x1
    /* 26114 80025514 A0F9001B */  sb         $t9, 0x1B($a3)
  .L80025518:
    /* 26118 80025518 016D082A */  slt        $at, $t3, $t5
  .L8002551C:
    /* 2611C 8002551C 50200006 */  beql       $at, $zero, .L80025538
    /* 26120 80025520 00601025 */   or        $v0, $v1, $zero
    /* 26124 80025524 80EA001B */  lb         $t2, 0x1B($a3)
    /* 26128 80025528 29410008 */  slti       $at, $t2, 0x8
    /* 2612C 8002552C 5420FFBF */  bnel       $at, $zero, .L8002542C
    /* 26130 80025530 8C8F0060 */   lw        $t7, 0x60($a0)
  .L80025534:
    /* 26134 80025534 00601025 */  or         $v0, $v1, $zero
  .L80025538:
    /* 26138 80025538 03E00008 */  jr         $ra
    /* 2613C 8002553C 00000000 */   nop
endlabel objAdvanceSecondAnim

/* Sets the second animation on the main layer of an object. */
glabel objSetBlendAnim
    /* 26140 80025540 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 26144 80025544 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 26148 80025548 AFA50024 */  sw         $a1, 0x24($sp)
    /* 2614C 8002554C AFA60028 */  sw         $a2, 0x28($sp)
    /* 26150 80025550 808F00AD */  lb         $t7, 0xAD($a0)
    /* 26154 80025554 8C8E007C */  lw         $t6, 0x7C($a0)
    /* 26158 80025558 8FA60024 */  lw         $a2, 0x24($sp)
    /* 2615C 8002555C 000FC080 */  sll        $t8, $t7, 2
    /* 26160 80025560 01D8C821 */  addu       $t9, $t6, $t8
    /* 26164 80025564 8F220000 */  lw         $v0, 0x0($t9)
    /* 26168 80025568 87A7002A */  lh         $a3, 0x2A($sp)
    /* 2616C 8002556C 8C480000 */  lw         $t0, 0x0($v0)
    /* 26170 80025570 AFA80018 */  sw         $t0, 0x18($sp)
    /* 26174 80025574 850A0066 */  lh         $t2, 0x66($t0)
    /* 26178 80025578 01002025 */  or         $a0, $t0, $zero
    /* 2617C 8002557C 51400004 */  beql       $t2, $zero, .L80025590
    /* 26180 80025580 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 26184 80025584 0C00957E */  jal        modelSetBlendAnim
    /* 26188 80025588 8C450028 */   lw        $a1, 0x28($v0)
    /* 2618C 8002558C 8FBF0014 */  lw         $ra, 0x14($sp)
  .L80025590:
    /* 26190 80025590 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 26194 80025594 03E00008 */  jr         $ra
    /* 26198 80025598 00000000 */   nop
endlabel objSetBlendAnim

/* Sets the second animation on the second layer of an object. */
glabel objSetBlendAnimLayer2
    /* 2619C 8002559C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 261A0 800255A0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 261A4 800255A4 AFA50024 */  sw         $a1, 0x24($sp)
    /* 261A8 800255A8 AFA60028 */  sw         $a2, 0x28($sp)
    /* 261AC 800255AC 808F00AD */  lb         $t7, 0xAD($a0)
    /* 261B0 800255B0 8C8E007C */  lw         $t6, 0x7C($a0)
    /* 261B4 800255B4 8FA60024 */  lw         $a2, 0x24($sp)
    /* 261B8 800255B8 000FC080 */  sll        $t8, $t7, 2
    /* 261BC 800255BC 01D8C821 */  addu       $t9, $t6, $t8
    /* 261C0 800255C0 8F220000 */  lw         $v0, 0x0($t9)
    /* 261C4 800255C4 87A7002A */  lh         $a3, 0x2A($sp)
    /* 261C8 800255C8 8C480000 */  lw         $t0, 0x0($v0)
    /* 261CC 800255CC AFA80018 */  sw         $t0, 0x18($sp)
    /* 261D0 800255D0 850A0066 */  lh         $t2, 0x66($t0)
    /* 261D4 800255D4 01002025 */  or         $a0, $t0, $zero
    /* 261D8 800255D8 51400004 */  beql       $t2, $zero, .L800255EC
    /* 261DC 800255DC 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 261E0 800255E0 0C00957E */  jal        modelSetBlendAnim
    /* 261E4 800255E4 8C45002C */   lw        $a1, 0x2C($v0)
    /* 261E8 800255E8 8FBF0014 */  lw         $ra, 0x14($sp)
  .L800255EC:
    /* 261EC 800255EC 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 261F0 800255F0 03E00008 */  jr         $ra
    /* 261F4 800255F4 00000000 */   nop
endlabel objSetBlendAnimLayer2

/* Puts another animation into the blend slot of an animation state, with a weight. */
glabel modelSetBlendAnim
    /* 261F8 800255F8 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 261FC 800255FC AFB20020 */  sw         $s2, 0x20($sp)
    /* 26200 80025600 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 26204 80025604 AFB00018 */  sw         $s0, 0x18($sp)
    /* 26208 80025608 00C08025 */  or         $s0, $a2, $zero
    /* 2620C 8002560C 00A08825 */  or         $s1, $a1, $zero
    /* 26210 80025610 00809025 */  or         $s2, $a0, $zero
    /* 26214 80025614 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 26218 80025618 AFA70034 */  sw         $a3, 0x34($sp)
    /* 2621C 8002561C 00107203 */  sra        $t6, $s0, 8
    /* 26220 80025620 000E7840 */  sll        $t7, $t6, 1
    /* 26224 80025624 024FC021 */  addu       $t8, $s2, $t7
    /* 26228 80025628 87190040 */  lh         $t9, 0x40($t8)
    /* 2622C 8002562C 86420066 */  lh         $v0, 0x66($s2)
    /* 26230 80025630 320800FF */  andi       $t0, $s0, 0xFF
    /* 26234 80025634 03288021 */  addu       $s0, $t9, $t0
    /* 26238 80025638 0202082A */  slt        $at, $s0, $v0
    /* 2623C 8002563C 14200002 */  bnez       $at, .L80025648
    /* 26240 80025640 00000000 */   nop
    /* 26244 80025644 2450FFFF */  addiu      $s0, $v0, -0x1
  .L80025648:
    /* 26248 80025648 06030003 */  bgezl      $s0, .L80025658
    /* 2624C 8002564C 92490071 */   lbu       $t1, 0x71($s2)
    /* 26250 80025650 00008025 */  or         $s0, $zero, $zero
    /* 26254 80025654 92490071 */  lbu        $t1, 0x71($s2)
  .L80025658:
    /* 26258 80025658 312A0040 */  andi       $t2, $t1, 0x40
    /* 2625C 8002565C 5140001D */  beql       $t2, $zero, .L800256D4
    /* 26260 80025660 A6300048 */   sh        $s0, 0x48($s1)
    /* 26264 80025664 862B0064 */  lh         $t3, 0x64($s1)
    /* 26268 80025668 240C0001 */  addiu      $t4, $zero, 0x1
    /* 2626C 8002566C 00107840 */  sll        $t7, $s0, 1
    /* 26270 80025670 120B0011 */  beq        $s0, $t3, .L800256B8
    /* 26274 80025674 00102C00 */   sll       $a1, $s0, 16
    /* 26278 80025678 82220062 */  lb         $v0, 0x62($s1)
    /* 2627C 8002567C 0005CC03 */  sra        $t9, $a1, 16
    /* 26280 80025680 03202825 */  or         $a1, $t9, $zero
    /* 26284 80025684 01826823 */  subu       $t5, $t4, $v0
    /* 26288 80025688 A62D004A */  sh         $t5, 0x4A($s1)
    /* 2628C 8002568C A6220048 */  sh         $v0, 0x48($s1)
    /* 26290 80025690 8E4E0030 */  lw         $t6, 0x30($s2)
    /* 26294 80025694 3048FFFF */  andi       $t0, $v0, 0xFFFF
    /* 26298 80025698 00084880 */  sll        $t1, $t0, 2
    /* 2629C 8002569C 02295021 */  addu       $t2, $s1, $t1
    /* 262A0 800256A0 01CFC021 */  addu       $t8, $t6, $t7
    /* 262A4 800256A4 87040000 */  lh         $a0, 0x0($t8)
    /* 262A8 800256A8 8D460024 */  lw         $a2, 0x24($t2)
    /* 262AC 800256AC 0C006446 */  jal        animLoad
    /* 262B0 800256B0 02403825 */   or        $a3, $s2, $zero
    /* 262B4 800256B4 A6300064 */  sh         $s0, 0x64($s1)
  .L800256B8:
    /* 262B8 800256B8 962B0048 */  lhu        $t3, 0x48($s1)
    /* 262BC 800256BC 000B6080 */  sll        $t4, $t3, 2
    /* 262C0 800256C0 022C6821 */  addu       $t5, $s1, $t4
    /* 262C4 800256C4 8DA20024 */  lw         $v0, 0x24($t5)
    /* 262C8 800256C8 10000007 */  b          .L800256E8
    /* 262CC 800256CC 24420080 */   addiu     $v0, $v0, 0x80
    /* 262D0 800256D0 A6300048 */  sh         $s0, 0x48($s1)
  .L800256D4:
    /* 262D4 800256D4 8E4E0010 */  lw         $t6, 0x10($s2)
    /* 262D8 800256D8 320FFFFF */  andi       $t7, $s0, 0xFFFF
    /* 262DC 800256DC 000FC080 */  sll        $t8, $t7, 2
    /* 262E0 800256E0 01D8C821 */  addu       $t9, $t6, $t8
    /* 262E4 800256E4 8F220000 */  lw         $v0, 0x0($t9)
  .L800256E8:
    /* 262E8 800256E8 24480006 */  addiu      $t0, $v0, 0x6
    /* 262EC 800256EC AE28003C */  sw         $t0, 0x3C($s1)
    /* 262F0 800256F0 80430001 */  lb         $v1, 0x1($v0)
    /* 262F4 800256F4 822A0060 */  lb         $t2, 0x60($s1)
    /* 262F8 800256F8 306900F0 */  andi       $t1, $v1, 0xF0
    /* 262FC 800256FC 112A0003 */  beq        $t1, $t2, .L8002570C
    /* 26300 80025700 01201825 */   or        $v1, $t1, $zero
    /* 26304 80025704 10000018 */  b          .L80025768
    /* 26308 80025708 A620005A */   sh        $zero, 0x5A($s1)
  .L8002570C:
    /* 2630C 8002570C 8E2B003C */  lw         $t3, 0x3C($s1)
    /* 26310 80025710 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 26314 80025714 87AD0036 */  lh         $t5, 0x36($sp)
    /* 26318 80025718 916C0001 */  lbu        $t4, 0x1($t3)
    /* 2631C 8002571C 448C2000 */  mtc1       $t4, $f4
    /* 26320 80025720 05810004 */  bgez       $t4, .L80025734
    /* 26324 80025724 46802020 */   cvt.s.w   $f0, $f4
    /* 26328 80025728 44813000 */  mtc1       $at, $f6
    /* 2632C 8002572C 00000000 */  nop
    /* 26330 80025730 46060000 */  add.s      $f0, $f0, $f6
  .L80025734:
    /* 26334 80025734 14600004 */  bnez       $v1, .L80025748
    /* 26338 80025738 3C013F80 */   lui       $at, (0x3F800000 >> 16)
    /* 2633C 8002573C 44814000 */  mtc1       $at, $f8
    /* 26340 80025740 00000000 */  nop
    /* 26344 80025744 46080001 */  sub.s      $f0, $f0, $f8
  .L80025748:
    /* 26348 80025748 C62A0014 */  lwc1       $f10, 0x14($s1)
    /* 2634C 8002574C 460A0032 */  c.eq.s     $f0, $f10
    /* 26350 80025750 00000000 */  nop
    /* 26354 80025754 45030004 */  bc1tl      .L80025768
    /* 26358 80025758 A62D005A */   sh        $t5, 0x5A($s1)
    /* 2635C 8002575C 10000002 */  b          .L80025768
    /* 26360 80025760 A620005A */   sh        $zero, 0x5A($s1)
    /* 26364 80025764 A62D005A */  sh         $t5, 0x5A($s1)
  .L80025768:
    /* 26368 80025768 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 2636C 8002576C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 26370 80025770 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 26374 80025774 8FB20020 */  lw         $s2, 0x20($sp)
    /* 26378 80025778 03E00008 */  jr         $ra
    /* 2637C 8002577C 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel modelSetBlendAnim

/* Goes through the events of an animation step: sounds, footsteps, particles, footprints. */
glabel objHandleAnimEvents
    /* 26380 80025780 27BDFF68 */  addiu      $sp, $sp, -0x98
    /* 26384 80025784 AFB40040 */  sw         $s4, 0x40($sp)
    /* 26388 80025788 AFB20038 */  sw         $s2, 0x38($sp)
    /* 2638C 8002578C AFB10034 */  sw         $s1, 0x34($sp)
    /* 26390 80025790 44856000 */  mtc1       $a1, $f12
    /* 26394 80025794 00C08825 */  or         $s1, $a2, $zero
    /* 26398 80025798 30F2FFFF */  andi       $s2, $a3, 0xFFFF
    /* 2639C 8002579C 0080A025 */  or         $s4, $a0, $zero
    /* 263A0 800257A0 AFBF004C */  sw         $ra, 0x4C($sp)
    /* 263A4 800257A4 AFB60048 */  sw         $s6, 0x48($sp)
    /* 263A8 800257A8 AFB50044 */  sw         $s5, 0x44($sp)
    /* 263AC 800257AC AFB3003C */  sw         $s3, 0x3C($sp)
    /* 263B0 800257B0 AFB00030 */  sw         $s0, 0x30($sp)
    /* 263B4 800257B4 F7B40028 */  sdc1       $f20, 0x28($sp)
    /* 263B8 800257B8 AFA700A4 */  sw         $a3, 0xA4($sp)
    /* 263BC 800257BC AFA00094 */  sw         $zero, 0x94($sp)
    /* 263C0 800257C0 86820044 */  lh         $v0, 0x44($s4)
    /* 263C4 800257C4 24010001 */  addiu      $at, $zero, 0x1
    /* 263C8 800257C8 27AE0094 */  addiu      $t6, $sp, 0x94
    /* 263CC 800257CC 10410005 */  beq        $v0, $at, .L800257E4
    /* 263D0 800257D0 24010002 */   addiu     $at, $zero, 0x2
    /* 263D4 800257D4 5041001D */  beql       $v0, $at, .L8002584C
    /* 263D8 800257D8 8E8C0068 */   lw        $t4, 0x68($s4)
    /* 263DC 800257DC 10000133 */  b          .L80025CAC
    /* 263E0 800257E0 8FBF004C */   lw        $ra, 0x4C($sp)
  .L800257E4:
    /* 263E4 800257E4 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 263E8 800257E8 8E8F0068 */  lw         $t7, 0x68($s4)
    /* 263EC 800257EC 44056000 */  mfc1       $a1, $f12
    /* 263F0 800257F0 02802025 */  or         $a0, $s4, $zero
    /* 263F4 800257F4 8DF80000 */  lw         $t8, 0x0($t7)
    /* 263F8 800257F8 27A60080 */  addiu      $a2, $sp, 0x80
    /* 263FC 800257FC 27A7007E */  addiu      $a3, $sp, 0x7E
    /* 26400 80025800 8F1900E0 */  lw         $t9, 0xE0($t8)
    /* 26404 80025804 0320F809 */  jalr       $t9
    /* 26408 80025808 00000000 */   nop
    /* 2640C 8002580C 8E880068 */  lw         $t0, 0x68($s4)
    /* 26410 80025810 02802025 */  or         $a0, $s4, $zero
    /* 26414 80025814 8D090000 */  lw         $t1, 0x0($t0)
    /* 26418 80025818 8D3900E8 */  lw         $t9, 0xE8($t1)
    /* 2641C 8002581C 0320F809 */  jalr       $t9
    /* 26420 80025820 00000000 */   nop
    /* 26424 80025824 AFA20078 */  sw         $v0, 0x78($sp)
    /* 26428 80025828 8E8A0068 */  lw         $t2, 0x68($s4)
    /* 2642C 8002582C 02802025 */  or         $a0, $s4, $zero
    /* 26430 80025830 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 26434 80025834 8D7900E4 */  lw         $t9, 0xE4($t3)
    /* 26438 80025838 0320F809 */  jalr       $t9
    /* 2643C 8002583C 00000000 */   nop
    /* 26440 80025840 10000018 */  b          .L800258A4
    /* 26444 80025844 E7A00084 */   swc1      $f0, 0x84($sp)
    /* 26448 80025848 8E8C0068 */  lw         $t4, 0x68($s4)
  .L8002584C:
    /* 2644C 8002584C 02802025 */  or         $a0, $s4, $zero
    /* 26450 80025850 27A50080 */  addiu      $a1, $sp, 0x80
    /* 26454 80025854 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 26458 80025858 27A6007E */  addiu      $a2, $sp, 0x7E
    /* 2645C 8002585C 27A70094 */  addiu      $a3, $sp, 0x94
    /* 26460 80025860 8DB9002C */  lw         $t9, 0x2C($t5)
    /* 26464 80025864 0320F809 */  jalr       $t9
    /* 26468 80025868 00000000 */   nop
    /* 2646C 8002586C 8E8E0068 */  lw         $t6, 0x68($s4)
    /* 26470 80025870 02802025 */  or         $a0, $s4, $zero
    /* 26474 80025874 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 26478 80025878 8DF90034 */  lw         $t9, 0x34($t7)
    /* 2647C 8002587C 0320F809 */  jalr       $t9
    /* 26480 80025880 00000000 */   nop
    /* 26484 80025884 AFA20078 */  sw         $v0, 0x78($sp)
    /* 26488 80025888 8E980068 */  lw         $t8, 0x68($s4)
    /* 2648C 8002588C 02802025 */  or         $a0, $s4, $zero
    /* 26490 80025890 8F080000 */  lw         $t0, 0x0($t8)
    /* 26494 80025894 8D190030 */  lw         $t9, 0x30($t0)
    /* 26498 80025898 0320F809 */  jalr       $t9
    /* 2649C 8002589C 00000000 */   nop
    /* 264A0 800258A0 E7A00084 */  swc1       $f0, 0x84($sp)
  .L800258A4:
    /* 264A4 800258A4 8223001B */  lb         $v1, 0x1B($s1)
    /* 264A8 800258A8 00008025 */  or         $s0, $zero, $zero
    /* 264AC 800258AC 0000A825 */  or         $s5, $zero, $zero
    /* 264B0 800258B0 1860002C */  blez       $v1, .L80025964
    /* 264B4 800258B4 3C138009 */   lui       $s3, %hi(gDLL_amsfx)
    /* 264B8 800258B8 2673C9A4 */  addiu      $s3, $s3, %lo(gDLL_amsfx)
  .L800258BC:
    /* 264BC 800258BC 02354821 */  addu       $t1, $s1, $s5
    /* 264C0 800258C0 912A0013 */  lbu        $t2, 0x13($t1)
    /* 264C4 800258C4 2D410005 */  sltiu      $at, $t2, 0x5
    /* 264C8 800258C8 10200021 */  beqz       $at, .L80025950
    /* 264CC 800258CC 000A5080 */   sll       $t2, $t2, 2
    /* 264D0 800258D0 3C01800A */  lui        $at, %hi(jtbl_80099840)
    /* 264D4 800258D4 002A0821 */  addu       $at, $at, $t2
    /* 264D8 800258D8 8C2A9840 */  lw         $t2, %lo(jtbl_80099840)($at)
    /* 264DC 800258DC 01400008 */  jr         $t2
    /* 264E0 800258E0 00000000 */   nop
  jlabel .L800258E4
    /* 264E4 800258E4 5240001B */  beql       $s2, $zero, .L80025954
    /* 264E8 800258E8 26B50001 */   addiu     $s5, $s5, 0x1
    /* 264EC 800258EC 8E6B0000 */  lw         $t3, 0x0($s3)
    /* 264F0 800258F0 AFA00010 */  sw         $zero, 0x10($sp)
    /* 264F4 800258F4 AFA00014 */  sw         $zero, 0x14($sp)
    /* 264F8 800258F8 AFA00018 */  sw         $zero, 0x18($sp)
    /* 264FC 800258FC 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 26500 80025900 02802025 */  or         $a0, $s4, $zero
    /* 26504 80025904 3245FFFF */  andi       $a1, $s2, 0xFFFF
    /* 26508 80025908 8D99000C */  lw         $t9, 0xC($t4)
    /* 2650C 8002590C 2406007F */  addiu      $a2, $zero, 0x7F
    /* 26510 80025910 00003825 */  or         $a3, $zero, $zero
    /* 26514 80025914 0320F809 */  jalr       $t9
    /* 26518 80025918 00000000 */   nop
    /* 2651C 8002591C 1000000C */  b          .L80025950
    /* 26520 80025920 8223001B */   lb        $v1, 0x1B($s1)
  jlabel .L80025924
    /* 26524 80025924 360D0001 */  ori        $t5, $s0, 0x1
    /* 26528 80025928 10000009 */  b          .L80025950
    /* 2652C 8002592C 31B000FF */   andi      $s0, $t5, 0xFF
  jlabel .L80025930
    /* 26530 80025930 360F0002 */  ori        $t7, $s0, 0x2
    /* 26534 80025934 10000006 */  b          .L80025950
    /* 26538 80025938 31F000FF */   andi      $s0, $t7, 0xFF
  jlabel .L8002593C
    /* 2653C 8002593C 36080004 */  ori        $t0, $s0, 0x4
    /* 26540 80025940 10000003 */  b          .L80025950
    /* 26544 80025944 311000FF */   andi      $s0, $t0, 0xFF
  jlabel .L80025948
    /* 26548 80025948 360A0008 */  ori        $t2, $s0, 0x8
    /* 2654C 8002594C 315000FF */  andi       $s0, $t2, 0xFF
  .L80025950:
    /* 26550 80025950 26B50001 */  addiu      $s5, $s5, 0x1
  .L80025954:
    /* 26554 80025954 32AC00FF */  andi       $t4, $s5, 0xFF
    /* 26558 80025958 0183082A */  slt        $at, $t4, $v1
    /* 2655C 8002595C 1420FFD7 */  bnez       $at, .L800258BC
    /* 26560 80025960 0180A825 */   or        $s5, $t4, $zero
  .L80025964:
    /* 26564 80025964 3C138009 */  lui        $s3, %hi(gDLL_amsfx)
    /* 26568 80025968 120000CF */  beqz       $s0, .L80025CA8
    /* 2656C 8002596C 2673C9A4 */   addiu     $s3, $s3, %lo(gDLL_amsfx)
    /* 26570 80025970 8FB90094 */  lw         $t9, 0x94($sp)
    /* 26574 80025974 8FA70078 */  lw         $a3, 0x78($sp)
    /* 26578 80025978 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 2657C 8002597C 532000CB */  beql       $t9, $zero, .L80025CAC
    /* 26580 80025980 8FBF004C */   lw        $ra, 0x4C($sp)
    /* 26584 80025984 4480A000 */  mtc1       $zero, $f20
    /* 26588 80025988 44812000 */  mtc1       $at, $f4
    /* 2658C 8002598C A7A00060 */  sh         $zero, 0x60($sp)
    /* 26590 80025990 A7A00064 */  sh         $zero, 0x64($sp)
    /* 26594 80025994 A7A00062 */  sh         $zero, 0x62($sp)
    /* 26598 80025998 E7B4006C */  swc1       $f20, 0x6C($sp)
    /* 2659C 8002599C E7B40070 */  swc1       $f20, 0x70($sp)
    /* 265A0 800259A0 E7B40074 */  swc1       $f20, 0x74($sp)
    /* 265A4 800259A4 10E00005 */  beqz       $a3, .L800259BC
    /* 265A8 800259A8 E7A40068 */   swc1      $f4, 0x68($sp)
    /* 265AC 800259AC 80ED025C */  lb         $t5, 0x25C($a3)
    /* 265B0 800259B0 31AE0010 */  andi       $t6, $t5, 0x10
    /* 265B4 800259B4 55C00006 */  bnel       $t6, $zero, .L800259D0
    /* 265B8 800259B8 90F500B8 */   lbu       $s5, 0xB8($a3)
  .L800259BC:
    /* 265BC 800259BC 8CEF0000 */  lw         $t7, 0x0($a3)
    /* 265C0 800259C0 000FC240 */  sll        $t8, $t7, 9
    /* 265C4 800259C4 070200B9 */  bltzl      $t8, .L80025CAC
    /* 265C8 800259C8 8FBF004C */   lw        $ra, 0x4C($sp)
    /* 265CC 800259CC 90F500B8 */  lbu        $s5, 0xB8($a3)
  .L800259D0:
    /* 265D0 800259D0 C7A80084 */  lwc1       $f8, 0x84($sp)
    /* 265D4 800259D4 3C088009 */  lui        $t0, %hi(gDLL_waterfx)
    /* 265D8 800259D8 2AA10021 */  slti       $at, $s5, 0x21
    /* 265DC 800259DC 10200004 */  beqz       $at, .L800259F0
    /* 265E0 800259E0 3C018009 */   lui       $at, %hi(D_800916B0)
    /* 265E4 800259E4 00350821 */  addu       $at, $at, $s5
    /* 265E8 800259E8 10000002 */  b          .L800259F4
    /* 265EC 800259EC 903516B0 */   lbu       $s5, %lo(D_800916B0)($at)
  .L800259F0:
    /* 265F0 800259F0 0000A825 */  or         $s5, $zero, $zero
  .L800259F4:
    /* 265F4 800259F4 C4E601B0 */  lwc1       $f6, 0x1B0($a3)
    /* 265F8 800259F8 4606A032 */  c.eq.s     $f20, $f6
    /* 265FC 800259FC 00000000 */  nop
    /* 26600 80025A00 4503000D */  bc1tl      .L80025A38
    /* 26604 80025A04 8FAA0080 */   lw        $t2, 0x80($sp)
    /* 26608 80025A08 8D08C9DC */  lw         $t0, %lo(gDLL_waterfx)($t0)
    /* 2660C 80025A0C E7A80010 */  swc1       $f8, 0x10($sp)
    /* 26610 80025A10 02802025 */  or         $a0, $s4, $zero
    /* 26614 80025A14 8D090000 */  lw         $t1, 0x0($t0)
    /* 26618 80025A18 3205FFFF */  andi       $a1, $s0, 0xFFFF
    /* 2661C 80025A1C 8FA60094 */  lw         $a2, 0x94($sp)
    /* 26620 80025A20 8D390008 */  lw         $t9, 0x8($t1)
    /* 26624 80025A24 0320F809 */  jalr       $t9
    /* 26628 80025A28 00000000 */   nop
    /* 2662C 80025A2C 24150005 */  addiu      $s5, $zero, 0x5
    /* 26630 80025A30 8FA70078 */  lw         $a3, 0x78($sp)
    /* 26634 80025A34 8FAA0080 */  lw         $t2, 0x80($sp)
  .L80025A38:
    /* 26638 80025A38 320B0005 */  andi       $t3, $s0, 0x5
    /* 2663C 80025A3C 51400032 */  beql       $t2, $zero, .L80025B08
    /* 26640 80025A40 8FAB0094 */   lw        $t3, 0x94($sp)
    /* 26644 80025A44 11600016 */  beqz       $t3, .L80025AA0
    /* 26648 80025A48 0200B025 */   or        $s6, $s0, $zero
    /* 2664C 80025A4C 00002025 */  or         $a0, $zero, $zero
    /* 26650 80025A50 0C005571 */  jal        mathRnd
    /* 26654 80025A54 24050001 */   addiu     $a1, $zero, 0x1
    /* 26658 80025A58 8FAC0080 */  lw         $t4, 0x80($sp)
    /* 2665C 80025A5C 00027080 */  sll        $t6, $v0, 2
    /* 26660 80025A60 001540C0 */  sll        $t0, $s5, 3
    /* 26664 80025A64 018E7821 */  addu       $t7, $t4, $t6
    /* 26668 80025A68 01E84821 */  addu       $t1, $t7, $t0
    /* 2666C 80025A6C 95250000 */  lhu        $a1, 0x0($t1)
    /* 26670 80025A70 8E790000 */  lw         $t9, 0x0($s3)
    /* 26674 80025A74 AFA00018 */  sw         $zero, 0x18($sp)
    /* 26678 80025A78 AFA00014 */  sw         $zero, 0x14($sp)
    /* 2667C 80025A7C AFA00010 */  sw         $zero, 0x10($sp)
    /* 26680 80025A80 8F2A0000 */  lw         $t2, 0x0($t9)
    /* 26684 80025A84 02802025 */  or         $a0, $s4, $zero
    /* 26688 80025A88 93A6007E */  lbu        $a2, 0x7E($sp)
    /* 2668C 80025A8C 8D59000C */  lw         $t9, 0xC($t2)
    /* 26690 80025A90 00003825 */  or         $a3, $zero, $zero
    /* 26694 80025A94 0320F809 */  jalr       $t9
    /* 26698 80025A98 00000000 */   nop
    /* 2669C 80025A9C 8FA70078 */  lw         $a3, 0x78($sp)
  .L80025AA0:
    /* 266A0 80025AA0 32CB000A */  andi       $t3, $s6, 0xA
    /* 266A4 80025AA4 11600017 */  beqz       $t3, .L80025B04
    /* 266A8 80025AA8 00002025 */   or        $a0, $zero, $zero
    /* 266AC 80025AAC 02A08825 */  or         $s1, $s5, $zero
    /* 266B0 80025AB0 001168C0 */  sll        $t5, $s1, 3
    /* 266B4 80025AB4 01A08825 */  or         $s1, $t5, $zero
    /* 266B8 80025AB8 0C005571 */  jal        mathRnd
    /* 266BC 80025ABC 24050001 */   addiu     $a1, $zero, 0x1
    /* 266C0 80025AC0 8FAC0080 */  lw         $t4, 0x80($sp)
    /* 266C4 80025AC4 0002C080 */  sll        $t8, $v0, 2
    /* 266C8 80025AC8 8E690000 */  lw         $t1, 0x0($s3)
    /* 266CC 80025ACC 01987821 */  addu       $t7, $t4, $t8
    /* 266D0 80025AD0 01F14021 */  addu       $t0, $t7, $s1
    /* 266D4 80025AD4 95050002 */  lhu        $a1, 0x2($t0)
    /* 266D8 80025AD8 AFA00018 */  sw         $zero, 0x18($sp)
    /* 266DC 80025ADC AFA00014 */  sw         $zero, 0x14($sp)
    /* 266E0 80025AE0 AFA00010 */  sw         $zero, 0x10($sp)
    /* 266E4 80025AE4 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 266E8 80025AE8 02802025 */  or         $a0, $s4, $zero
    /* 266EC 80025AEC 93A6007E */  lbu        $a2, 0x7E($sp)
    /* 266F0 80025AF0 8D59000C */  lw         $t9, 0xC($t2)
    /* 266F4 80025AF4 00003825 */  or         $a3, $zero, $zero
    /* 266F8 80025AF8 0320F809 */  jalr       $t9
    /* 266FC 80025AFC 00000000 */   nop
    /* 26700 80025B00 8FA70078 */  lw         $a3, 0x78($sp)
  .L80025B04:
    /* 26704 80025B04 8FAB0094 */  lw         $t3, 0x94($sp)
  .L80025B08:
    /* 26708 80025B08 24010005 */  addiu      $at, $zero, 0x5
    /* 2670C 80025B0C 51600067 */  beql       $t3, $zero, .L80025CAC
    /* 26710 80025B10 8FBF004C */   lw        $ra, 0x4C($sp)
    /* 26714 80025B14 52A10065 */  beql       $s5, $at, .L80025CAC
    /* 26718 80025B18 8FBF004C */   lw        $ra, 0x4C($sp)
    /* 2671C 80025B1C 12000062 */  beqz       $s0, .L80025CA8
    /* 26720 80025B20 0000A825 */   or        $s5, $zero, $zero
    /* 26724 80025B24 3C138009 */  lui        $s3, %hi(gDLL_partfx)
    /* 26728 80025B28 3C120001 */  lui        $s2, (0x10001 >> 16)
    /* 2672C 80025B2C 36520001 */  ori        $s2, $s2, (0x10001 & 0xFFFF)
    /* 26730 80025B30 2673C9C4 */  addiu      $s3, $s3, %lo(gDLL_partfx)
    /* 26734 80025B34 27B10060 */  addiu      $s1, $sp, 0x60
  .L80025B38:
    /* 26738 80025B38 320D0001 */  andi       $t5, $s0, 0x1
    /* 2673C 80025B3C 11A00052 */  beqz       $t5, .L80025C88
    /* 26740 80025B40 0200B025 */   or        $s6, $s0, $zero
    /* 26744 80025B44 8FAE0094 */  lw         $t6, 0x94($sp)
    /* 26748 80025B48 00156080 */  sll        $t4, $s5, 2
    /* 2674C 80025B4C 01956023 */  subu       $t4, $t4, $s5
    /* 26750 80025B50 000C6080 */  sll        $t4, $t4, 2
    /* 26754 80025B54 01CC1021 */  addu       $v0, $t6, $t4
    /* 26758 80025B58 C44A0000 */  lwc1       $f10, 0x0($v0)
    /* 2675C 80025B5C E7B4008C */  swc1       $f20, 0x8C($sp)
    /* 26760 80025B60 24010001 */  addiu      $at, $zero, 0x1
    /* 26764 80025B64 E7AA0088 */  swc1       $f10, 0x88($sp)
    /* 26768 80025B68 C4500008 */  lwc1       $f16, 0x8($v0)
    /* 2676C 80025B6C E7B00090 */  swc1       $f16, 0x90($sp)
    /* 26770 80025B70 86980044 */  lh         $t8, 0x44($s4)
    /* 26774 80025B74 57010045 */  bnel       $t8, $at, .L80025C8C
    /* 26778 80025B78 00168042 */   srl       $s0, $s6, 1
    /* 2677C 80025B7C 80E200B8 */  lb         $v0, 0xB8($a3)
    /* 26780 80025B80 24010012 */  addiu      $at, $zero, 0x12
    /* 26784 80025B84 C7B20088 */  lwc1       $f18, 0x88($sp)
    /* 26788 80025B88 1441001C */  bne        $v0, $at, .L80025BFC
    /* 2678C 80025B8C 24040002 */   addiu     $a0, $zero, 0x2
    /* 26790 80025B90 C7A40090 */  lwc1       $f4, 0x90($sp)
    /* 26794 80025B94 E7B2006C */  swc1       $f18, 0x6C($sp)
    /* 26798 80025B98 E7B40070 */  swc1       $f20, 0x70($sp)
    /* 2679C 80025B9C 24050004 */  addiu      $a1, $zero, 0x4
    /* 267A0 80025BA0 0C005571 */  jal        mathRnd
    /* 267A4 80025BA4 E7A40074 */   swc1      $f4, 0x74($sp)
    /* 267A8 80025BA8 304F00FF */  andi       $t7, $v0, 0xFF
    /* 267AC 80025BAC 11E00036 */  beqz       $t7, .L80025C88
    /* 267B0 80025BB0 305000FF */   andi      $s0, $v0, 0xFF
  .L80025BB4:
    /* 267B4 80025BB4 8E690000 */  lw         $t1, 0x0($s3)
    /* 267B8 80025BB8 2408FFFF */  addiu      $t0, $zero, -0x1
    /* 267BC 80025BBC AFA80010 */  sw         $t0, 0x10($sp)
    /* 267C0 80025BC0 AFA00014 */  sw         $zero, 0x14($sp)
    /* 267C4 80025BC4 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 267C8 80025BC8 02802025 */  or         $a0, $s4, $zero
    /* 267CC 80025BCC 24050259 */  addiu      $a1, $zero, 0x259
    /* 267D0 80025BD0 8D590008 */  lw         $t9, 0x8($t2)
    /* 267D4 80025BD4 02203025 */  or         $a2, $s1, $zero
    /* 267D8 80025BD8 02403825 */  or         $a3, $s2, $zero
    /* 267DC 80025BDC 0320F809 */  jalr       $t9
    /* 267E0 80025BE0 00000000 */   nop
    /* 267E4 80025BE4 2610FFFF */  addiu      $s0, $s0, -0x1
    /* 267E8 80025BE8 320B00FF */  andi       $t3, $s0, 0xFF
    /* 267EC 80025BEC 1560FFF1 */  bnez       $t3, .L80025BB4
    /* 267F0 80025BF0 01608025 */   or        $s0, $t3, $zero
    /* 267F4 80025BF4 10000025 */  b          .L80025C8C
    /* 267F8 80025BF8 00168042 */   srl       $s0, $s6, 1
  .L80025BFC:
    /* 267FC 80025BFC 24010003 */  addiu      $at, $zero, 0x3
    /* 26800 80025C00 14410021 */  bne        $v0, $at, .L80025C88
    /* 26804 80025C04 C7A60088 */   lwc1      $f6, 0x88($sp)
    /* 26808 80025C08 3C01800A */  lui        $at, %hi(D_80099854)
    /* 2680C 80025C0C C7A80090 */  lwc1       $f8, 0x90($sp)
    /* 26810 80025C10 C42A9854 */  lwc1       $f10, %lo(D_80099854)($at)
    /* 26814 80025C14 E7A6006C */  swc1       $f6, 0x6C($sp)
    /* 26818 80025C18 E7B40070 */  swc1       $f20, 0x70($sp)
    /* 2681C 80025C1C 24040002 */  addiu      $a0, $zero, 0x2
    /* 26820 80025C20 24050004 */  addiu      $a1, $zero, 0x4
    /* 26824 80025C24 E7A80074 */  swc1       $f8, 0x74($sp)
    /* 26828 80025C28 0C005571 */  jal        mathRnd
    /* 2682C 80025C2C E7AA0068 */   swc1      $f10, 0x68($sp)
    /* 26830 80025C30 304D00FF */  andi       $t5, $v0, 0xFF
    /* 26834 80025C34 11A00014 */  beqz       $t5, .L80025C88
    /* 26838 80025C38 305000FF */   andi      $s0, $v0, 0xFF
  .L80025C3C:
    /* 2683C 80025C3C 00002025 */  or         $a0, $zero, $zero
    /* 26840 80025C40 0C005571 */  jal        mathRnd
    /* 26844 80025C44 24050001 */   addiu     $a1, $zero, 0x1
    /* 26848 80025C48 8E6C0000 */  lw         $t4, 0x0($s3)
    /* 2684C 80025C4C 240EFFFF */  addiu      $t6, $zero, -0x1
    /* 26850 80025C50 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 26854 80025C54 AFA00014 */  sw         $zero, 0x14($sp)
    /* 26858 80025C58 8D980000 */  lw         $t8, 0x0($t4)
    /* 2685C 80025C5C 02802025 */  or         $a0, $s4, $zero
    /* 26860 80025C60 244501F9 */  addiu      $a1, $v0, 0x1F9
    /* 26864 80025C64 8F190008 */  lw         $t9, 0x8($t8)
    /* 26868 80025C68 02203025 */  or         $a2, $s1, $zero
    /* 2686C 80025C6C 02403825 */  or         $a3, $s2, $zero
    /* 26870 80025C70 0320F809 */  jalr       $t9
    /* 26874 80025C74 00000000 */   nop
    /* 26878 80025C78 2610FFFF */  addiu      $s0, $s0, -0x1
    /* 2687C 80025C7C 320F00FF */  andi       $t7, $s0, 0xFF
    /* 26880 80025C80 15E0FFEE */  bnez       $t7, .L80025C3C
    /* 26884 80025C84 01E08025 */   or        $s0, $t7, $zero
  .L80025C88:
    /* 26888 80025C88 00168042 */  srl        $s0, $s6, 1
  .L80025C8C:
    /* 2688C 80025C8C 26B50001 */  addiu      $s5, $s5, 0x1
    /* 26890 80025C90 320800FF */  andi       $t0, $s0, 0xFF
    /* 26894 80025C94 32A900FF */  andi       $t1, $s5, 0xFF
    /* 26898 80025C98 8FA70078 */  lw         $a3, 0x78($sp)
    /* 2689C 80025C9C 01008025 */  or         $s0, $t0, $zero
    /* 268A0 80025CA0 1500FFA5 */  bnez       $t0, .L80025B38
    /* 268A4 80025CA4 0120A825 */   or        $s5, $t1, $zero
  .L80025CA8:
    /* 268A8 80025CA8 8FBF004C */  lw         $ra, 0x4C($sp)
  .L80025CAC:
    /* 268AC 80025CAC D7B40028 */  ldc1       $f20, 0x28($sp)
    /* 268B0 80025CB0 8FB00030 */  lw         $s0, 0x30($sp)
    /* 268B4 80025CB4 8FB10034 */  lw         $s1, 0x34($sp)
    /* 268B8 80025CB8 8FB20038 */  lw         $s2, 0x38($sp)
    /* 268BC 80025CBC 8FB3003C */  lw         $s3, 0x3C($sp)
    /* 268C0 80025CC0 8FB40040 */  lw         $s4, 0x40($sp)
    /* 268C4 80025CC4 8FB50044 */  lw         $s5, 0x44($sp)
    /* 268C8 80025CC8 8FB60048 */  lw         $s6, 0x48($sp)
    /* 268CC 80025CCC 03E00008 */  jr         $ra
    /* 268D0 80025CD0 27BD0098 */   addiu     $sp, $sp, 0x98
endlabel objHandleAnimEvents

/* sound group of the ground type below, table D_800916B0 */
glabel objGetSurfaceSound
    /* 268D4 80025CD4 28810021 */  slti       $at, $a0, 0x21
    /* 268D8 80025CD8 14200003 */  bnez       $at, .L80025CE8
    /* 268DC 80025CDC 3C028009 */   lui       $v0, %hi(D_800916B0)
    /* 268E0 80025CE0 03E00008 */  jr         $ra
    /* 268E4 80025CE4 00001025 */   or        $v0, $zero, $zero
  .L80025CE8:
    /* 268E8 80025CE8 00441021 */  addu       $v0, $v0, $a0
    /* 268EC 80025CEC 904216B0 */  lbu        $v0, %lo(D_800916B0)($v0)
    /* 268F0 80025CF0 03E00008 */  jr         $ra
    /* 268F4 80025CF4 00000000 */   nop
endlabel objGetSurfaceSound
    /* 268F8 80025CF8 00000000 */  nop
    /* 268FC 80025CFC 00000000 */  nop
