.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* DKR 77% (load_fonts). */
glabel fontLoadAll
    /* D280 8000C680 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* D284 8000C684 AFBF0014 */  sw         $ra, 0x14($sp)
    /* D288 8000C688 0C0175B2 */  jal        viGetSize
    /* D28C 8000C68C 00000000 */   nop
    /* D290 8000C690 3C04800A */  lui        $a0, %hi(D_800A7D34)
    /* D294 8000C694 3049FFFF */  andi       $t1, $v0, 0xFFFF
    /* D298 8000C698 00025403 */  sra        $t2, $v0, 16
    /* D29C 8000C69C 24847D34 */  addiu      $a0, $a0, %lo(D_800A7D34)
    /* D2A0 8000C6A0 AFAA0018 */  sw         $t2, 0x18($sp)
    /* D2A4 8000C6A4 AFA9001C */  sw         $t1, 0x1C($sp)
    /* D2A8 8000C6A8 0C004986 */  jal        queueLoadFile
    /* D2AC 8000C6AC 24050010 */   addiu     $a1, $zero, 0x10
    /* D2B0 8000C6B0 3C04800A */  lui        $a0, %hi(D_800A7D34)
    /* D2B4 8000C6B4 24847D34 */  addiu      $a0, $a0, %lo(D_800A7D34)
    /* D2B8 8000C6B8 8C820000 */  lw         $v0, 0x0($a0)
    /* D2BC 8000C6BC 3C03800A */  lui        $v1, %hi(D_800A7D30)
    /* D2C0 8000C6C0 24637D30 */  addiu      $v1, $v1, %lo(D_800A7D30)
    /* D2C4 8000C6C4 8C4E0000 */  lw         $t6, 0x0($v0)
    /* D2C8 8000C6C8 244F0004 */  addiu      $t7, $v0, 0x4
    /* D2CC 8000C6CC 8FA9001C */  lw         $t1, 0x1C($sp)
    /* D2D0 8000C6D0 8FAA0018 */  lw         $t2, 0x18($sp)
    /* D2D4 8000C6D4 AC8F0000 */  sw         $t7, 0x0($a0)
    /* D2D8 8000C6D8 00002825 */  or         $a1, $zero, $zero
    /* D2DC 8000C6DC 19C0000B */  blez       $t6, .L8000C70C
    /* D2E0 8000C6E0 AC6E0000 */   sw        $t6, 0x0($v1)
    /* D2E4 8000C6E4 00001025 */  or         $v0, $zero, $zero
    /* D2E8 8000C6E8 8C990000 */  lw         $t9, 0x0($a0)
  .L8000C6EC:
    /* D2EC 8000C6EC 24A50001 */  addiu      $a1, $a1, 0x1
    /* D2F0 8000C6F0 03225821 */  addu       $t3, $t9, $v0
    /* D2F4 8000C6F4 A1600028 */  sb         $zero, 0x28($t3)
    /* D2F8 8000C6F8 8C6C0000 */  lw         $t4, 0x0($v1)
    /* D2FC 8000C6FC 244208C0 */  addiu      $v0, $v0, 0x8C0
    /* D300 8000C700 00AC082A */  slt        $at, $a1, $t4
    /* D304 8000C704 5420FFF9 */  bnel       $at, $zero, .L8000C6EC
    /* D308 8000C708 8C990000 */   lw        $t9, 0x0($a0)
  .L8000C70C:
    /* D30C 8000C70C 3C05FFFF */  lui        $a1, (0xFFFF00FF >> 16)
    /* D310 8000C710 34A500FF */  ori        $a1, $a1, (0xFFFF00FF & 0xFFFF)
    /* D314 8000C714 24040B60 */  addiu      $a0, $zero, 0xB60
    /* D318 8000C718 00003025 */  or         $a2, $zero, $zero
    /* D31C 8000C71C AFA9001C */  sw         $t1, 0x1C($sp)
    /* D320 8000C720 0C005AAA */  jal        mmAlloc
    /* D324 8000C724 AFAA0018 */   sw        $t2, 0x18($sp)
    /* D328 8000C728 8FA9001C */  lw         $t1, 0x1C($sp)
    /* D32C 8000C72C 8FAA0018 */  lw         $t2, 0x18($sp)
    /* D330 8000C730 3C06800A */  lui        $a2, %hi(D_800A7D38)
    /* D334 8000C734 24C67D38 */  addiu      $a2, $a2, %lo(D_800A7D38)
    /* D338 8000C738 3C03800A */  lui        $v1, %hi(D_800A7D3C)
    /* D33C 8000C73C 244E0160 */  addiu      $t6, $v0, 0x160
    /* D340 8000C740 24637D3C */  addiu      $v1, $v1, %lo(D_800A7D3C)
    /* D344 8000C744 ACC20000 */  sw         $v0, 0x0($a2)
    /* D348 8000C748 AC6E0000 */  sw         $t6, 0x0($v1)
    /* D34C 8000C74C 24024000 */  addiu      $v0, $zero, 0x4000
    /* D350 8000C750 00002825 */  or         $a1, $zero, $zero
    /* D354 8000C754 240400FF */  addiu      $a0, $zero, 0xFF
    /* D358 8000C758 2527FFFF */  addiu      $a3, $t1, -0x1
    /* D35C 8000C75C 2548FFFF */  addiu      $t0, $t2, -0x1
  .L8000C760:
    /* D360 8000C760 8CCF0000 */  lw         $t7, 0x0($a2)
    /* D364 8000C764 01E5C021 */  addu       $t8, $t7, $a1
    /* D368 8000C768 A7000000 */  sh         $zero, 0x0($t8)
    /* D36C 8000C76C 8CD90000 */  lw         $t9, 0x0($a2)
    /* D370 8000C770 03255821 */  addu       $t3, $t9, $a1
    /* D374 8000C774 A5600002 */  sh         $zero, 0x2($t3)
    /* D378 8000C778 8CCC0000 */  lw         $t4, 0x0($a2)
    /* D37C 8000C77C 01856821 */  addu       $t5, $t4, $a1
    /* D380 8000C780 A5A00004 */  sh         $zero, 0x4($t5)
    /* D384 8000C784 8CCE0000 */  lw         $t6, 0x0($a2)
    /* D388 8000C788 01C57821 */  addu       $t7, $t6, $a1
    /* D38C 8000C78C A5E00006 */  sh         $zero, 0x6($t7)
    /* D390 8000C790 8CD80000 */  lw         $t8, 0x0($a2)
    /* D394 8000C794 0305C821 */  addu       $t9, $t8, $a1
    /* D398 8000C798 A7270008 */  sh         $a3, 0x8($t9)
    /* D39C 8000C79C 8CCB0000 */  lw         $t3, 0x0($a2)
    /* D3A0 8000C7A0 01656021 */  addu       $t4, $t3, $a1
    /* D3A4 8000C7A4 A588000A */  sh         $t0, 0xA($t4)
    /* D3A8 8000C7A8 8CCD0000 */  lw         $t5, 0x0($a2)
    /* D3AC 8000C7AC 01A57021 */  addu       $t6, $t5, $a1
    /* D3B0 8000C7B0 A5C9000C */  sh         $t1, 0xC($t6)
    /* D3B4 8000C7B4 8CCF0000 */  lw         $t7, 0x0($a2)
    /* D3B8 8000C7B8 01E5C021 */  addu       $t8, $t7, $a1
    /* D3BC 8000C7BC A70A000E */  sh         $t2, 0xE($t8)
    /* D3C0 8000C7C0 8CD90000 */  lw         $t9, 0x0($a2)
    /* D3C4 8000C7C4 03255821 */  addu       $t3, $t9, $a1
    /* D3C8 8000C7C8 A1640010 */  sb         $a0, 0x10($t3)
    /* D3CC 8000C7CC 8CCC0000 */  lw         $t4, 0x0($a2)
    /* D3D0 8000C7D0 01856821 */  addu       $t5, $t4, $a1
    /* D3D4 8000C7D4 A1A40011 */  sb         $a0, 0x11($t5)
    /* D3D8 8000C7D8 8CCE0000 */  lw         $t6, 0x0($a2)
    /* D3DC 8000C7DC 01C57821 */  addu       $t7, $t6, $a1
    /* D3E0 8000C7E0 A1E40012 */  sb         $a0, 0x12($t7)
    /* D3E4 8000C7E4 8CD80000 */  lw         $t8, 0x0($a2)
    /* D3E8 8000C7E8 0305C821 */  addu       $t9, $t8, $a1
    /* D3EC 8000C7EC A3200013 */  sb         $zero, 0x13($t9)
    /* D3F0 8000C7F0 8CCB0000 */  lw         $t3, 0x0($a2)
    /* D3F4 8000C7F4 01656021 */  addu       $t4, $t3, $a1
    /* D3F8 8000C7F8 A1840014 */  sb         $a0, 0x14($t4)
    /* D3FC 8000C7FC 8CCD0000 */  lw         $t5, 0x0($a2)
    /* D400 8000C800 01A57021 */  addu       $t6, $t5, $a1
    /* D404 8000C804 A1C40015 */  sb         $a0, 0x15($t6)
    /* D408 8000C808 8CCF0000 */  lw         $t7, 0x0($a2)
    /* D40C 8000C80C 01E5C021 */  addu       $t8, $t7, $a1
    /* D410 8000C810 A3040016 */  sb         $a0, 0x16($t8)
    /* D414 8000C814 8CD90000 */  lw         $t9, 0x0($a2)
    /* D418 8000C818 03255821 */  addu       $t3, $t9, $a1
    /* D41C 8000C81C A1600017 */  sb         $zero, 0x17($t3)
    /* D420 8000C820 8CCC0000 */  lw         $t4, 0x0($a2)
    /* D424 8000C824 01856821 */  addu       $t5, $t4, $a1
    /* D428 8000C828 A1A40018 */  sb         $a0, 0x18($t5)
    /* D42C 8000C82C 8CCE0000 */  lw         $t6, 0x0($a2)
    /* D430 8000C830 01C57821 */  addu       $t7, $t6, $a1
    /* D434 8000C834 A1E40019 */  sb         $a0, 0x19($t7)
    /* D438 8000C838 8CD80000 */  lw         $t8, 0x0($a2)
    /* D43C 8000C83C 0305C821 */  addu       $t9, $t8, $a1
    /* D440 8000C840 A324001A */  sb         $a0, 0x1A($t9)
    /* D444 8000C844 8CCB0000 */  lw         $t3, 0x0($a2)
    /* D448 8000C848 01656021 */  addu       $t4, $t3, $a1
    /* D44C 8000C84C A180001B */  sb         $zero, 0x1B($t4)
    /* D450 8000C850 8CCD0000 */  lw         $t5, 0x0($a2)
    /* D454 8000C854 01A57021 */  addu       $t6, $t5, $a1
    /* D458 8000C858 A1C4001C */  sb         $a0, 0x1C($t6)
    /* D45C 8000C85C 8CCF0000 */  lw         $t7, 0x0($a2)
    /* D460 8000C860 01E5C021 */  addu       $t8, $t7, $a1
    /* D464 8000C864 10A00005 */  beqz       $a1, .L8000C87C
    /* D468 8000C868 A304001D */   sb        $a0, 0x1D($t8)
    /* D46C 8000C86C 8CD90000 */  lw         $t9, 0x0($a2)
    /* D470 8000C870 03255821 */  addu       $t3, $t9, $a1
    /* D474 8000C874 10000004 */  b          .L8000C888
    /* D478 8000C878 A562001E */   sh        $v0, 0x1E($t3)
  .L8000C87C:
    /* D47C 8000C87C 8CCC0000 */  lw         $t4, 0x0($a2)
    /* D480 8000C880 01856821 */  addu       $t5, $t4, $a1
    /* D484 8000C884 A5A0001E */  sh         $zero, 0x1E($t5)
  .L8000C888:
    /* D488 8000C888 8CCE0000 */  lw         $t6, 0x0($a2)
    /* D48C 8000C88C 01C57821 */  addu       $t7, $t6, $a1
    /* D490 8000C890 A5E00024 */  sh         $zero, 0x24($t7)
    /* D494 8000C894 8CD80000 */  lw         $t8, 0x0($a2)
    /* D498 8000C898 0305C821 */  addu       $t9, $t8, $a1
    /* D49C 8000C89C A7200026 */  sh         $zero, 0x26($t9)
    /* D4A0 8000C8A0 8CCB0000 */  lw         $t3, 0x0($a2)
    /* D4A4 8000C8A4 01656021 */  addu       $t4, $t3, $a1
    /* D4A8 8000C8A8 24A5002C */  addiu      $a1, $a1, 0x2C
    /* D4AC 8000C8AC 28A10160 */  slti       $at, $a1, 0x160
    /* D4B0 8000C8B0 1420FFAB */  bnez       $at, .L8000C760
    /* D4B4 8000C8B4 AD800028 */   sw        $zero, 0x28($t4)
    /* D4B8 8000C8B8 00001025 */  or         $v0, $zero, $zero
    /* D4BC 8000C8BC 24050A00 */  addiu      $a1, $zero, 0xA00
  .L8000C8C0:
    /* D4C0 8000C8C0 8C6D0000 */  lw         $t5, 0x0($v1)
    /* D4C4 8000C8C4 01A27021 */  addu       $t6, $t5, $v0
    /* D4C8 8000C8C8 A1C40001 */  sb         $a0, 0x1($t6)
    /* D4CC 8000C8CC 8C6F0000 */  lw         $t7, 0x0($v1)
    /* D4D0 8000C8D0 01E2C021 */  addu       $t8, $t7, $v0
    /* D4D4 8000C8D4 AF000004 */  sw         $zero, 0x4($t8)
    /* D4D8 8000C8D8 8C790000 */  lw         $t9, 0x0($v1)
    /* D4DC 8000C8DC 03225821 */  addu       $t3, $t9, $v0
    /* D4E0 8000C8E0 A1640010 */  sb         $a0, 0x10($t3)
    /* D4E4 8000C8E4 8C6C0000 */  lw         $t4, 0x0($v1)
    /* D4E8 8000C8E8 01826821 */  addu       $t5, $t4, $v0
    /* D4EC 8000C8EC A1A40011 */  sb         $a0, 0x11($t5)
    /* D4F0 8000C8F0 8C6E0000 */  lw         $t6, 0x0($v1)
    /* D4F4 8000C8F4 01C27821 */  addu       $t7, $t6, $v0
    /* D4F8 8000C8F8 A1E40012 */  sb         $a0, 0x12($t7)
    /* D4FC 8000C8FC 8C780000 */  lw         $t8, 0x0($v1)
    /* D500 8000C900 0302C821 */  addu       $t9, $t8, $v0
    /* D504 8000C904 A3200013 */  sb         $zero, 0x13($t9)
    /* D508 8000C908 8C6B0000 */  lw         $t3, 0x0($v1)
    /* D50C 8000C90C 01626021 */  addu       $t4, $t3, $v0
    /* D510 8000C910 A1840014 */  sb         $a0, 0x14($t4)
    /* D514 8000C914 8C6D0000 */  lw         $t5, 0x0($v1)
    /* D518 8000C918 01A27021 */  addu       $t6, $t5, $v0
    /* D51C 8000C91C A1C40015 */  sb         $a0, 0x15($t6)
    /* D520 8000C920 8C6F0000 */  lw         $t7, 0x0($v1)
    /* D524 8000C924 01E2C021 */  addu       $t8, $t7, $v0
    /* D528 8000C928 A3040016 */  sb         $a0, 0x16($t8)
    /* D52C 8000C92C 8C790000 */  lw         $t9, 0x0($v1)
    /* D530 8000C930 03225821 */  addu       $t3, $t9, $v0
    /* D534 8000C934 A1600017 */  sb         $zero, 0x17($t3)
    /* D538 8000C938 8C6C0000 */  lw         $t4, 0x0($v1)
    /* D53C 8000C93C 01826821 */  addu       $t5, $t4, $v0
    /* D540 8000C940 ADA00024 */  sw         $zero, 0x24($t5)
    /* D544 8000C944 8C6E0000 */  lw         $t6, 0x0($v1)
    /* D548 8000C948 01C27821 */  addu       $t7, $t6, $v0
    /* D54C 8000C94C A1E40029 */  sb         $a0, 0x29($t7)
    /* D550 8000C950 8C780000 */  lw         $t8, 0x0($v1)
    /* D554 8000C954 0302C821 */  addu       $t9, $t8, $v0
    /* D558 8000C958 AF20002C */  sw         $zero, 0x2C($t9)
    /* D55C 8000C95C 8C6B0000 */  lw         $t3, 0x0($v1)
    /* D560 8000C960 01626021 */  addu       $t4, $t3, $v0
    /* D564 8000C964 A1840038 */  sb         $a0, 0x38($t4)
    /* D568 8000C968 8C6D0000 */  lw         $t5, 0x0($v1)
    /* D56C 8000C96C 01A27021 */  addu       $t6, $t5, $v0
    /* D570 8000C970 A1C40039 */  sb         $a0, 0x39($t6)
    /* D574 8000C974 8C6F0000 */  lw         $t7, 0x0($v1)
    /* D578 8000C978 01E2C021 */  addu       $t8, $t7, $v0
    /* D57C 8000C97C A304003A */  sb         $a0, 0x3A($t8)
    /* D580 8000C980 8C790000 */  lw         $t9, 0x0($v1)
    /* D584 8000C984 03225821 */  addu       $t3, $t9, $v0
    /* D588 8000C988 A160003B */  sb         $zero, 0x3B($t3)
    /* D58C 8000C98C 8C6C0000 */  lw         $t4, 0x0($v1)
    /* D590 8000C990 01826821 */  addu       $t5, $t4, $v0
    /* D594 8000C994 A1A4003C */  sb         $a0, 0x3C($t5)
    /* D598 8000C998 8C6E0000 */  lw         $t6, 0x0($v1)
    /* D59C 8000C99C 01C27821 */  addu       $t7, $t6, $v0
    /* D5A0 8000C9A0 A1E4003D */  sb         $a0, 0x3D($t7)
    /* D5A4 8000C9A4 8C780000 */  lw         $t8, 0x0($v1)
    /* D5A8 8000C9A8 0302C821 */  addu       $t9, $t8, $v0
    /* D5AC 8000C9AC A324003E */  sb         $a0, 0x3E($t9)
    /* D5B0 8000C9B0 8C6B0000 */  lw         $t3, 0x0($v1)
    /* D5B4 8000C9B4 01626021 */  addu       $t4, $t3, $v0
    /* D5B8 8000C9B8 A180003F */  sb         $zero, 0x3F($t4)
    /* D5BC 8000C9BC 8C6D0000 */  lw         $t5, 0x0($v1)
    /* D5C0 8000C9C0 01A27021 */  addu       $t6, $t5, $v0
    /* D5C4 8000C9C4 ADC0004C */  sw         $zero, 0x4C($t6)
    /* D5C8 8000C9C8 8C6F0000 */  lw         $t7, 0x0($v1)
    /* D5CC 8000C9CC 01E2C021 */  addu       $t8, $t7, $v0
    /* D5D0 8000C9D0 A3040051 */  sb         $a0, 0x51($t8)
    /* D5D4 8000C9D4 8C790000 */  lw         $t9, 0x0($v1)
    /* D5D8 8000C9D8 03225821 */  addu       $t3, $t9, $v0
    /* D5DC 8000C9DC AD600054 */  sw         $zero, 0x54($t3)
    /* D5E0 8000C9E0 8C6C0000 */  lw         $t4, 0x0($v1)
    /* D5E4 8000C9E4 01826821 */  addu       $t5, $t4, $v0
    /* D5E8 8000C9E8 A1A40060 */  sb         $a0, 0x60($t5)
    /* D5EC 8000C9EC 8C6E0000 */  lw         $t6, 0x0($v1)
    /* D5F0 8000C9F0 01C27821 */  addu       $t7, $t6, $v0
    /* D5F4 8000C9F4 A1E40061 */  sb         $a0, 0x61($t7)
    /* D5F8 8000C9F8 8C780000 */  lw         $t8, 0x0($v1)
    /* D5FC 8000C9FC 0302C821 */  addu       $t9, $t8, $v0
    /* D600 8000CA00 A3240062 */  sb         $a0, 0x62($t9)
    /* D604 8000CA04 8C6B0000 */  lw         $t3, 0x0($v1)
    /* D608 8000CA08 01626021 */  addu       $t4, $t3, $v0
    /* D60C 8000CA0C A1800063 */  sb         $zero, 0x63($t4)
    /* D610 8000CA10 8C6D0000 */  lw         $t5, 0x0($v1)
    /* D614 8000CA14 01A27021 */  addu       $t6, $t5, $v0
    /* D618 8000CA18 A1C40064 */  sb         $a0, 0x64($t6)
    /* D61C 8000CA1C 8C6F0000 */  lw         $t7, 0x0($v1)
    /* D620 8000CA20 01E2C021 */  addu       $t8, $t7, $v0
    /* D624 8000CA24 A3040065 */  sb         $a0, 0x65($t8)
    /* D628 8000CA28 8C790000 */  lw         $t9, 0x0($v1)
    /* D62C 8000CA2C 03225821 */  addu       $t3, $t9, $v0
    /* D630 8000CA30 A1640066 */  sb         $a0, 0x66($t3)
    /* D634 8000CA34 8C6C0000 */  lw         $t4, 0x0($v1)
    /* D638 8000CA38 01826821 */  addu       $t5, $t4, $v0
    /* D63C 8000CA3C A1A00067 */  sb         $zero, 0x67($t5)
    /* D640 8000CA40 8C6E0000 */  lw         $t6, 0x0($v1)
    /* D644 8000CA44 01C27821 */  addu       $t7, $t6, $v0
    /* D648 8000CA48 ADE00074 */  sw         $zero, 0x74($t7)
    /* D64C 8000CA4C 8C780000 */  lw         $t8, 0x0($v1)
    /* D650 8000CA50 0302C821 */  addu       $t9, $t8, $v0
    /* D654 8000CA54 A3240079 */  sb         $a0, 0x79($t9)
    /* D658 8000CA58 8C6B0000 */  lw         $t3, 0x0($v1)
    /* D65C 8000CA5C 01626021 */  addu       $t4, $t3, $v0
    /* D660 8000CA60 AD80007C */  sw         $zero, 0x7C($t4)
    /* D664 8000CA64 8C6D0000 */  lw         $t5, 0x0($v1)
    /* D668 8000CA68 01A27021 */  addu       $t6, $t5, $v0
    /* D66C 8000CA6C A1C40088 */  sb         $a0, 0x88($t6)
    /* D670 8000CA70 8C6F0000 */  lw         $t7, 0x0($v1)
    /* D674 8000CA74 01E2C021 */  addu       $t8, $t7, $v0
    /* D678 8000CA78 A3040089 */  sb         $a0, 0x89($t8)
    /* D67C 8000CA7C 8C790000 */  lw         $t9, 0x0($v1)
    /* D680 8000CA80 03225821 */  addu       $t3, $t9, $v0
    /* D684 8000CA84 A164008A */  sb         $a0, 0x8A($t3)
    /* D688 8000CA88 8C6C0000 */  lw         $t4, 0x0($v1)
    /* D68C 8000CA8C 01826821 */  addu       $t5, $t4, $v0
    /* D690 8000CA90 A1A0008B */  sb         $zero, 0x8B($t5)
    /* D694 8000CA94 8C6E0000 */  lw         $t6, 0x0($v1)
    /* D698 8000CA98 01C27821 */  addu       $t7, $t6, $v0
    /* D69C 8000CA9C A1E4008C */  sb         $a0, 0x8C($t7)
    /* D6A0 8000CAA0 8C780000 */  lw         $t8, 0x0($v1)
    /* D6A4 8000CAA4 0302C821 */  addu       $t9, $t8, $v0
    /* D6A8 8000CAA8 A324008D */  sb         $a0, 0x8D($t9)
    /* D6AC 8000CAAC 8C6B0000 */  lw         $t3, 0x0($v1)
    /* D6B0 8000CAB0 01626021 */  addu       $t4, $t3, $v0
    /* D6B4 8000CAB4 A184008E */  sb         $a0, 0x8E($t4)
    /* D6B8 8000CAB8 8C6D0000 */  lw         $t5, 0x0($v1)
    /* D6BC 8000CABC 01A27021 */  addu       $t6, $t5, $v0
    /* D6C0 8000CAC0 A1C0008F */  sb         $zero, 0x8F($t6)
    /* D6C4 8000CAC4 8C6F0000 */  lw         $t7, 0x0($v1)
    /* D6C8 8000CAC8 01E2C021 */  addu       $t8, $t7, $v0
    /* D6CC 8000CACC 244200A0 */  addiu      $v0, $v0, 0xA0
    /* D6D0 8000CAD0 1445FF7B */  bne        $v0, $a1, .L8000C8C0
    /* D6D4 8000CAD4 AF00009C */   sw        $zero, 0x9C($t8)
    /* D6D8 8000CAD8 3C01800A */  lui        $at, %hi(D_800A7D40)
    /* D6DC 8000CADC AC207D40 */  sw         $zero, %lo(D_800A7D40)($at)
    /* D6E0 8000CAE0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* D6E4 8000CAE4 27BD0028 */  addiu      $sp, $sp, 0x28
    /* D6E8 8000CAE8 03E00008 */  jr         $ra
    /* D6EC 8000CAEC 00000000 */   nop
endlabel fontLoadAll

/* when set every letter advances one pixel less */
glabel fontSetTight
    /* D6F0 8000CAF0 3C01800A */  lui        $at, %hi(D_800A7D40)
    /* D6F4 8000CAF4 AC247D40 */  sw         $a0, %lo(D_800A7D40)($at)
    /* D6F8 8000CAF8 03E00008 */  jr         $ra
    /* D6FC 8000CAFC 00000000 */   nop
endlabel fontSetTight

/* Adds a reference to a font; the first one loads its textures. The partner of fontUnload. */
glabel fontLoad
    /* D700 8000CB00 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* D704 8000CB04 AFBF0024 */  sw         $ra, 0x24($sp)
    /* D708 8000CB08 AFB30020 */  sw         $s3, 0x20($sp)
    /* D70C 8000CB0C AFB2001C */  sw         $s2, 0x1C($sp)
    /* D710 8000CB10 AFB10018 */  sw         $s1, 0x18($sp)
    /* D714 8000CB14 AFB00014 */  sw         $s0, 0x14($sp)
    /* D718 8000CB18 3C0E800A */  lui        $t6, %hi(D_800A7D30)
    /* D71C 8000CB1C 8DCE7D30 */  lw         $t6, %lo(D_800A7D30)($t6)
    /* D720 8000CB20 000478C0 */  sll        $t7, $a0, 3
    /* D724 8000CB24 01E47821 */  addu       $t7, $t7, $a0
    /* D728 8000CB28 008E082A */  slt        $at, $a0, $t6
    /* D72C 8000CB2C 1020001F */  beqz       $at, .L8000CBAC
    /* D730 8000CB30 000F7880 */   sll       $t7, $t7, 2
    /* D734 8000CB34 3C18800A */  lui        $t8, %hi(D_800A7D34)
    /* D738 8000CB38 8F187D34 */  lw         $t8, %lo(D_800A7D34)($t8)
    /* D73C 8000CB3C 01E47823 */  subu       $t7, $t7, $a0
    /* D740 8000CB40 000F7980 */  sll        $t7, $t7, 6
    /* D744 8000CB44 01F81821 */  addu       $v1, $t7, $t8
    /* D748 8000CB48 90790028 */  lbu        $t9, 0x28($v1)
    /* D74C 8000CB4C 24010001 */  addiu      $at, $zero, 0x1
    /* D750 8000CB50 27280001 */  addiu      $t0, $t9, 0x1
    /* D754 8000CB54 310900FF */  andi       $t1, $t0, 0xFF
    /* D758 8000CB58 15210014 */  bne        $t1, $at, .L8000CBAC
    /* D75C 8000CB5C A0680028 */   sb        $t0, 0x28($v1)
    /* D760 8000CB60 846A0040 */  lh         $t2, 0x40($v1)
    /* D764 8000CB64 2413FFFF */  addiu      $s3, $zero, -0x1
    /* D768 8000CB68 00008040 */  sll        $s0, $zero, 1
    /* D76C 8000CB6C 126A000F */  beq        $s3, $t2, .L8000CBAC
    /* D770 8000CB70 00708821 */   addu      $s1, $v1, $s0
    /* D774 8000CB74 00005880 */  sll        $t3, $zero, 2
    /* D778 8000CB78 006B9021 */  addu       $s2, $v1, $t3
    /* D77C 8000CB7C 86220040 */  lh         $v0, 0x40($s1)
  .L8000CB80:
    /* D780 8000CB80 0C00F35F */  jal        texLoad
    /* D784 8000CB84 00022023 */   negu      $a0, $v0
    /* D788 8000CB88 26100002 */  addiu      $s0, $s0, 0x2
    /* D78C 8000CB8C 2A010080 */  slti       $at, $s0, 0x80
    /* D790 8000CB90 AE4200C0 */  sw         $v0, 0xC0($s2)
    /* D794 8000CB94 26310002 */  addiu      $s1, $s1, 0x2
    /* D798 8000CB98 10200004 */  beqz       $at, .L8000CBAC
    /* D79C 8000CB9C 26520004 */   addiu     $s2, $s2, 0x4
    /* D7A0 8000CBA0 86220040 */  lh         $v0, 0x40($s1)
    /* D7A4 8000CBA4 1662FFF6 */  bne        $s3, $v0, .L8000CB80
    /* D7A8 8000CBA8 00000000 */   nop
  .L8000CBAC:
    /* D7AC 8000CBAC 8FBF0024 */  lw         $ra, 0x24($sp)
    /* D7B0 8000CBB0 8FB00014 */  lw         $s0, 0x14($sp)
    /* D7B4 8000CBB4 8FB10018 */  lw         $s1, 0x18($sp)
    /* D7B8 8000CBB8 8FB2001C */  lw         $s2, 0x1C($sp)
    /* D7BC 8000CBBC 8FB30020 */  lw         $s3, 0x20($sp)
    /* D7C0 8000CBC0 03E00008 */  jr         $ra
    /* D7C4 8000CBC4 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel fontLoad

/* DKR 68%. */
glabel fontUnload
    /* D7C8 8000CBC8 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* D7CC 8000CBCC AFBF0024 */  sw         $ra, 0x24($sp)
    /* D7D0 8000CBD0 AFB30020 */  sw         $s3, 0x20($sp)
    /* D7D4 8000CBD4 AFB2001C */  sw         $s2, 0x1C($sp)
    /* D7D8 8000CBD8 AFB10018 */  sw         $s1, 0x18($sp)
    /* D7DC 8000CBDC AFB00014 */  sw         $s0, 0x14($sp)
    /* D7E0 8000CBE0 3C0E800A */  lui        $t6, %hi(D_800A7D30)
    /* D7E4 8000CBE4 8DCE7D30 */  lw         $t6, %lo(D_800A7D30)($t6)
    /* D7E8 8000CBE8 000478C0 */  sll        $t7, $a0, 3
    /* D7EC 8000CBEC 01E47821 */  addu       $t7, $t7, $a0
    /* D7F0 8000CBF0 008E082A */  slt        $at, $a0, $t6
    /* D7F4 8000CBF4 1020001E */  beqz       $at, .L8000CC70
    /* D7F8 8000CBF8 000F7880 */   sll       $t7, $t7, 2
    /* D7FC 8000CBFC 3C18800A */  lui        $t8, %hi(D_800A7D34)
    /* D800 8000CC00 8F187D34 */  lw         $t8, %lo(D_800A7D34)($t8)
    /* D804 8000CC04 01E47823 */  subu       $t7, $t7, $a0
    /* D808 8000CC08 000F7980 */  sll        $t7, $t7, 6
    /* D80C 8000CC0C 01F89021 */  addu       $s2, $t7, $t8
    /* D810 8000CC10 92420028 */  lbu        $v0, 0x28($s2)
    /* D814 8000CC14 18400016 */  blez       $v0, .L8000CC70
    /* D818 8000CC18 2459FFFF */   addiu     $t9, $v0, -0x1
    /* D81C 8000CC1C 332800FF */  andi       $t0, $t9, 0xFF
    /* D820 8000CC20 15000013 */  bnez       $t0, .L8000CC70
    /* D824 8000CC24 A2590028 */   sb        $t9, 0x28($s2)
    /* D828 8000CC28 86490040 */  lh         $t1, 0x40($s2)
    /* D82C 8000CC2C 2413FFFF */  addiu      $s3, $zero, -0x1
    /* D830 8000CC30 00008825 */  or         $s1, $zero, $zero
    /* D834 8000CC34 1269000E */  beq        $s3, $t1, .L8000CC70
    /* D838 8000CC38 00005080 */   sll       $t2, $zero, 2
    /* D83C 8000CC3C 024A8021 */  addu       $s0, $s2, $t2
  .L8000CC40:
    /* D840 8000CC40 0C00F690 */  jal        texFreeTexture
    /* D844 8000CC44 8E0400C0 */   lw        $a0, 0xC0($s0)
    /* D848 8000CC48 26310001 */  addiu      $s1, $s1, 0x1
    /* D84C 8000CC4C 2A210040 */  slti       $at, $s1, 0x40
    /* D850 8000CC50 AE0000C0 */  sw         $zero, 0xC0($s0)
    /* D854 8000CC54 10200006 */  beqz       $at, .L8000CC70
    /* D858 8000CC58 26100004 */   addiu     $s0, $s0, 0x4
    /* D85C 8000CC5C 00115840 */  sll        $t3, $s1, 1
    /* D860 8000CC60 024B6021 */  addu       $t4, $s2, $t3
    /* D864 8000CC64 858D0040 */  lh         $t5, 0x40($t4)
    /* D868 8000CC68 166DFFF5 */  bne        $s3, $t5, .L8000CC40
    /* D86C 8000CC6C 00000000 */   nop
  .L8000CC70:
    /* D870 8000CC70 8FBF0024 */  lw         $ra, 0x24($sp)
    /* D874 8000CC74 8FB00014 */  lw         $s0, 0x14($sp)
    /* D878 8000CC78 8FB10018 */  lw         $s1, 0x18($sp)
    /* D87C 8000CC7C 8FB2001C */  lw         $s2, 0x1C($sp)
    /* D880 8000CC80 8FB30020 */  lw         $s3, 0x20($sp)
    /* D884 8000CC84 03E00008 */  jr         $ra
    /* D888 8000CC88 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel fontUnload

/* Sets the cursor of a text window; -0x8000 means the middle. */
glabel fontSetWindowCursor
    /* D88C 8000CC8C AFA7000C */  sw         $a3, 0xC($sp)
    /* D890 8000CC90 04800018 */  bltz       $a0, .L8000CCF4
    /* D894 8000CC94 28810008 */   slti      $at, $a0, 0x8
    /* D898 8000CC98 10200016 */  beqz       $at, .L8000CCF4
    /* D89C 8000CC9C 24038000 */   addiu     $v1, $zero, -0x8000
    /* D8A0 8000CCA0 00047080 */  sll        $t6, $a0, 2
    /* D8A4 8000CCA4 01C47023 */  subu       $t6, $t6, $a0
    /* D8A8 8000CCA8 000E7080 */  sll        $t6, $t6, 2
    /* D8AC 8000CCAC 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* D8B0 8000CCB0 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* D8B4 8000CCB4 01C47023 */  subu       $t6, $t6, $a0
    /* D8B8 8000CCB8 000E7080 */  sll        $t6, $t6, 2
    /* D8BC 8000CCBC 14A30005 */  bne        $a1, $v1, .L8000CCD4
    /* D8C0 8000CCC0 01CF1021 */   addu      $v0, $t6, $t7
    /* D8C4 8000CCC4 8458000C */  lh         $t8, 0xC($v0)
    /* D8C8 8000CCC8 0018C843 */  sra        $t9, $t8, 1
    /* D8CC 8000CCCC 10000002 */  b          .L8000CCD8
    /* D8D0 8000CCD0 A4590000 */   sh        $t9, 0x0($v0)
  .L8000CCD4:
    /* D8D4 8000CCD4 A4450000 */  sh         $a1, 0x0($v0)
  .L8000CCD8:
    /* D8D8 8000CCD8 54C30006 */  bnel       $a2, $v1, .L8000CCF4
    /* D8DC 8000CCDC A4460002 */   sh        $a2, 0x2($v0)
    /* D8E0 8000CCE0 8448000E */  lh         $t0, 0xE($v0)
    /* D8E4 8000CCE4 00084843 */  sra        $t1, $t0, 1
    /* D8E8 8000CCE8 03E00008 */  jr         $ra
    /* D8EC 8000CCEC A4490002 */   sh        $t1, 0x2($v0)
    /* D8F0 8000CCF0 A4460002 */  sh         $a2, 0x2($v0)
  .L8000CCF4:
    /* D8F4 8000CCF4 03E00008 */  jr         $ra
    /* D8F8 8000CCF8 00000000 */   nop
endlabel fontSetWindowCursor

/* DKR 63%. */
glabel fontDrawText
    /* D8FC 8000CCFC 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* D900 8000CD00 AFBF001C */  sw         $ra, 0x1C($sp)
    /* D904 8000CD04 AFA50024 */  sw         $a1, 0x24($sp)
    /* D908 8000CD08 8FAE0024 */  lw         $t6, 0x24($sp)
    /* D90C 8000CD0C 05C0000E */  bltz       $t6, .L8000CD48
    /* D910 8000CD10 29C10008 */   slti      $at, $t6, 0x8
    /* D914 8000CD14 1020000C */  beqz       $at, .L8000CD48
    /* D918 8000CD18 000E7880 */   sll       $t7, $t6, 2
    /* D91C 8000CD1C 01EE7823 */  subu       $t7, $t7, $t6
    /* D920 8000CD20 000F7880 */  sll        $t7, $t7, 2
    /* D924 8000CD24 3C18800A */  lui        $t8, %hi(D_800A7D38)
    /* D928 8000CD28 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* D92C 8000CD2C 8F187D38 */  lw         $t8, %lo(D_800A7D38)($t8)
    /* D930 8000CD30 44812000 */  mtc1       $at, $f4
    /* D934 8000CD34 01EE7823 */  subu       $t7, $t7, $t6
    /* D938 8000CD38 000F7880 */  sll        $t7, $t7, 2
    /* D93C 8000CD3C 01F82821 */  addu       $a1, $t7, $t8
    /* D940 8000CD40 0C003383 */  jal        fontDrawString
    /* D944 8000CD44 E7A40010 */   swc1      $f4, 0x10($sp)
  .L8000CD48:
    /* D948 8000CD48 8FBF001C */  lw         $ra, 0x1C($sp)
    /* D94C 8000CD4C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* D950 8000CD50 03E00008 */  jr         $ra
    /* D954 8000CD54 00000000 */   nop
endlabel fontDrawText

/* DKR 62%. */
glabel fontDrawTextAt
    /* D958 8000CD58 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* D95C 8000CD5C AFBF001C */  sw         $ra, 0x1C($sp)
    /* D960 8000CD60 AFA50024 */  sw         $a1, 0x24($sp)
    /* D964 8000CD64 8FAE0024 */  lw         $t6, 0x24($sp)
    /* D968 8000CD68 05C00024 */  bltz       $t6, .L8000CDFC
    /* D96C 8000CD6C 29C10008 */   slti      $at, $t6, 0x8
    /* D970 8000CD70 10200022 */  beqz       $at, .L8000CDFC
    /* D974 8000CD74 24028000 */   addiu     $v0, $zero, -0x8000
    /* D978 8000CD78 000E7880 */  sll        $t7, $t6, 2
    /* D97C 8000CD7C 01EE7823 */  subu       $t7, $t7, $t6
    /* D980 8000CD80 000F7880 */  sll        $t7, $t7, 2
    /* D984 8000CD84 3C18800A */  lui        $t8, %hi(D_800A7D38)
    /* D988 8000CD88 8F187D38 */  lw         $t8, %lo(D_800A7D38)($t8)
    /* D98C 8000CD8C 01EE7823 */  subu       $t7, $t7, $t6
    /* D990 8000CD90 000F7880 */  sll        $t7, $t7, 2
    /* D994 8000CD94 14C20005 */  bne        $a2, $v0, .L8000CDAC
    /* D998 8000CD98 01F82821 */   addu      $a1, $t7, $t8
    /* D99C 8000CD9C 84B9000C */  lh         $t9, 0xC($a1)
    /* D9A0 8000CDA0 00194043 */  sra        $t0, $t9, 1
    /* D9A4 8000CDA4 10000002 */  b          .L8000CDB0
    /* D9A8 8000CDA8 A4A80000 */   sh        $t0, 0x0($a1)
  .L8000CDAC:
    /* D9AC 8000CDAC A4A60000 */  sh         $a2, 0x0($a1)
  .L8000CDB0:
    /* D9B0 8000CDB0 14E20005 */  bne        $a3, $v0, .L8000CDC8
    /* D9B4 8000CDB4 3C013F80 */   lui       $at, (0x3F800000 >> 16)
    /* D9B8 8000CDB8 84A9000E */  lh         $t1, 0xE($a1)
    /* D9BC 8000CDBC 00095043 */  sra        $t2, $t1, 1
    /* D9C0 8000CDC0 10000002 */  b          .L8000CDCC
    /* D9C4 8000CDC4 A4AA0002 */   sh        $t2, 0x2($a1)
  .L8000CDC8:
    /* D9C8 8000CDC8 A4A70002 */  sh         $a3, 0x2($a1)
  .L8000CDCC:
    /* D9CC 8000CDCC 8FA70034 */  lw         $a3, 0x34($sp)
    /* D9D0 8000CDD0 8FA60030 */  lw         $a2, 0x30($sp)
    /* D9D4 8000CDD4 10E00007 */  beqz       $a3, .L8000CDF4
    /* D9D8 8000CDD8 00000000 */   nop
    /* D9DC 8000CDDC 44812000 */  mtc1       $at, $f4
    /* D9E0 8000CDE0 8FA60030 */  lw         $a2, 0x30($sp)
    /* D9E4 8000CDE4 0C003383 */  jal        fontDrawString
    /* D9E8 8000CDE8 E7A40010 */   swc1      $f4, 0x10($sp)
    /* D9EC 8000CDEC 10000004 */  b          .L8000CE00
    /* D9F0 8000CDF0 8FBF001C */   lw        $ra, 0x1C($sp)
  .L8000CDF4:
    /* D9F4 8000CDF4 0C00375D */  jal        fontDrawStringWrapped
    /* D9F8 8000CDF8 3C073F80 */   lui       $a3, (0x3F800000 >> 16)
  .L8000CDFC:
    /* D9FC 8000CDFC 8FBF001C */  lw         $ra, 0x1C($sp)
  .L8000CE00:
    /* DA00 8000CE00 27BD0020 */  addiu      $sp, $sp, 0x20
    /* DA04 8000CE04 03E00008 */  jr         $ra
    /* DA08 8000CE08 00000000 */   nop
endlabel fontDrawTextAt

/* Draws a string with clipping, alignment flags and background box. */
glabel fontDrawString
    /* DA0C 8000CE0C 27BDFF20 */  addiu      $sp, $sp, -0xE0
    /* DA10 8000CE10 AFB70040 */  sw         $s7, 0x40($sp)
    /* DA14 8000CE14 AFB30030 */  sw         $s3, 0x30($sp)
    /* DA18 8000CE18 AFB2002C */  sw         $s2, 0x2C($sp)
    /* DA1C 8000CE1C 00A09025 */  or         $s2, $a1, $zero
    /* DA20 8000CE20 00809825 */  or         $s3, $a0, $zero
    /* DA24 8000CE24 241700FF */  addiu      $s7, $zero, 0xFF
    /* DA28 8000CE28 AFBF0044 */  sw         $ra, 0x44($sp)
    /* DA2C 8000CE2C AFB6003C */  sw         $s6, 0x3C($sp)
    /* DA30 8000CE30 AFB50038 */  sw         $s5, 0x38($sp)
    /* DA34 8000CE34 AFB40034 */  sw         $s4, 0x34($sp)
    /* DA38 8000CE38 AFB10028 */  sw         $s1, 0x28($sp)
    /* DA3C 8000CE3C AFB00024 */  sw         $s0, 0x24($sp)
    /* DA40 8000CE40 AFA600E8 */  sw         $a2, 0xE8($sp)
    /* DA44 8000CE44 AFA700EC */  sw         $a3, 0xEC($sp)
    /* DA48 8000CE48 9243001D */  lbu        $v1, 0x1D($s2)
    /* DA4C 8000CE4C 2416FFFF */  addiu      $s6, $zero, -0x1
    /* DA50 8000CE50 2415FFFF */  addiu      $s5, $zero, -0x1
    /* DA54 8000CE54 12E30291 */  beq        $s7, $v1, .L8000D89C
    /* DA58 8000CE58 8FAE00E8 */   lw        $t6, 0xE8($sp)
    /* DA5C 8000CE5C 11C0028F */  beqz       $t6, .L8000D89C
    /* DA60 8000CE60 000378C0 */   sll       $t7, $v1, 3
    /* DA64 8000CE64 01E37821 */  addu       $t7, $t7, $v1
    /* DA68 8000CE68 3C18800A */  lui        $t8, %hi(D_800A7D34)
    /* DA6C 8000CE6C 8F187D34 */  lw         $t8, %lo(D_800A7D34)($t8)
    /* DA70 8000CE70 000F7880 */  sll        $t7, $t7, 2
    /* DA74 8000CE74 01E37823 */  subu       $t7, $t7, $v1
    /* DA78 8000CE78 000F7980 */  sll        $t7, $t7, 6
    /* DA7C 8000CE7C 86500000 */  lh         $s0, 0x0($s2)
    /* DA80 8000CE80 86540002 */  lh         $s4, 0x2($s2)
    /* DA84 8000CE84 01F88821 */  addu       $s1, $t7, $t8
    /* DA88 8000CE88 8E620000 */  lw         $v0, 0x0($s3)
    /* DA8C 8000CE8C 3C0E0020 */  lui        $t6, (0x200004 >> 16)
    /* DA90 8000CE90 35CE0004 */  ori        $t6, $t6, (0x200004 & 0xFFFF)
    /* DA94 8000CE94 3C19D900 */  lui        $t9, (0xD9000000 >> 16)
    /* DA98 8000CE98 AC590000 */  sw         $t9, 0x0($v0)
    /* DA9C 8000CE9C AC4E0004 */  sw         $t6, 0x4($v0)
    /* DAA0 8000CEA0 0C010484 */  jal        dlSetGeometryMode
    /* DAA4 8000CEA4 02602025 */   or        $a0, $s3, $zero
    /* DAA8 8000CEA8 8E620000 */  lw         $v0, 0x0($s3)
    /* DAAC 8000CEAC 3C0FEF00 */  lui        $t7, (0xEF000C00 >> 16)
    /* DAB0 8000CEB0 3C180050 */  lui        $t8, (0x504240 >> 16)
    /* DAB4 8000CEB4 37184240 */  ori        $t8, $t8, (0x504240 & 0xFFFF)
    /* DAB8 8000CEB8 35EF0C00 */  ori        $t7, $t7, (0xEF000C00 & 0xFFFF)
    /* DABC 8000CEBC AC4F0000 */  sw         $t7, 0x0($v0)
    /* DAC0 8000CEC0 AC580004 */  sw         $t8, 0x4($v0)
    /* DAC4 8000CEC4 0C010446 */  jal        dlSetOtherMode
    /* DAC8 8000CEC8 02602025 */   or        $a0, $s3, $zero
    /* DACC 8000CECC 3C19800A */  lui        $t9, %hi(D_800A7D38)
    /* DAD0 8000CED0 8F397D38 */  lw         $t9, %lo(D_800A7D38)($t9)
    /* DAD4 8000CED4 52590041 */  beql       $s2, $t9, .L8000CFDC
    /* DAD8 8000CED8 8FAE00EC */   lw        $t6, 0xEC($sp)
    /* DADC 8000CEDC 8643000A */  lh         $v1, 0xA($s2)
    /* DAE0 8000CEE0 86450006 */  lh         $a1, 0x6($s2)
    /* DAE4 8000CEE4 3C014080 */  lui        $at, (0x40800000 >> 16)
    /* DAE8 8000CEE8 44810000 */  mtc1       $at, $f0
    /* DAEC 8000CEEC 00657023 */  subu       $t6, $v1, $a1
    /* DAF0 8000CEF0 25CF0001 */  addiu      $t7, $t6, 0x1
    /* DAF4 8000CEF4 448F2000 */  mtc1       $t7, $f4
    /* DAF8 8000CEF8 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* DAFC 8000CEFC 44814000 */  mtc1       $at, $f8
    /* DB00 8000CF00 468021A0 */  cvt.s.w    $f6, $f4
    /* DB04 8000CF04 C7B000F0 */  lwc1       $f16, 0xF0($sp)
    /* DB08 8000CF08 00A33021 */  addu       $a2, $a1, $v1
    /* DB0C 8000CF0C 0006C843 */  sra        $t9, $a2, 1
    /* DB10 8000CF10 03203025 */  or         $a2, $t9, $zero
    /* DB14 8000CF14 46083283 */  div.s      $f10, $f6, $f8
    /* DB18 8000CF18 46105482 */  mul.s      $f18, $f10, $f16
    /* DB1C 8000CF1C 4600910D */  trunc.w.s  $f4, $f18
    /* DB20 8000CF20 44042000 */  mfc1       $a0, $f4
    /* DB24 8000CF24 00000000 */  nop
    /* DB28 8000CF28 8E620000 */  lw         $v0, 0x0($s3)
    /* DB2C 8000CF2C 3C01ED00 */  lui        $at, (0xED000000 >> 16)
    /* DB30 8000CF30 244E0008 */  addiu      $t6, $v0, 0x8
    /* DB34 8000CF34 AE6E0000 */  sw         $t6, 0x0($s3)
    /* DB38 8000CF38 864F0004 */  lh         $t7, 0x4($s2)
    /* DB3C 8000CF3C 448F3000 */  mtc1       $t7, $f6
    /* DB40 8000CF40 00000000 */  nop
    /* DB44 8000CF44 46803220 */  cvt.s.w    $f8, $f6
    /* DB48 8000CF48 46004282 */  mul.s      $f10, $f8, $f0
    /* DB4C 8000CF4C 4600540D */  trunc.w.s  $f16, $f10
    /* DB50 8000CF50 44198000 */  mfc1       $t9, $f16
    /* DB54 8000CF54 00000000 */  nop
    /* DB58 8000CF58 332E0FFF */  andi       $t6, $t9, 0xFFF
    /* DB5C 8000CF5C 00C4C823 */  subu       $t9, $a2, $a0
    /* DB60 8000CF60 44999000 */  mtc1       $t9, $f18
    /* DB64 8000CF64 000E7B00 */  sll        $t7, $t6, 12
    /* DB68 8000CF68 01E1C025 */  or         $t8, $t7, $at
    /* DB6C 8000CF6C 46809120 */  cvt.s.w    $f4, $f18
    /* DB70 8000CF70 46002182 */  mul.s      $f6, $f4, $f0
    /* DB74 8000CF74 4600320D */  trunc.w.s  $f8, $f6
    /* DB78 8000CF78 440F4000 */  mfc1       $t7, $f8
    /* DB7C 8000CF7C 00000000 */  nop
    /* DB80 8000CF80 31F90FFF */  andi       $t9, $t7, 0xFFF
    /* DB84 8000CF84 03197025 */  or         $t6, $t8, $t9
    /* DB88 8000CF88 AC4E0000 */  sw         $t6, 0x0($v0)
    /* DB8C 8000CF8C 864F0008 */  lh         $t7, 0x8($s2)
    /* DB90 8000CF90 00C4C021 */  addu       $t8, $a2, $a0
    /* DB94 8000CF94 44983000 */  mtc1       $t8, $f6
    /* DB98 8000CF98 448F5000 */  mtc1       $t7, $f10
    /* DB9C 8000CF9C 46803220 */  cvt.s.w    $f8, $f6
    /* DBA0 8000CFA0 46805420 */  cvt.s.w    $f16, $f10
    /* DBA4 8000CFA4 46008482 */  mul.s      $f18, $f16, $f0
    /* DBA8 8000CFA8 4600910D */  trunc.w.s  $f4, $f18
    /* DBAC 8000CFAC 46004282 */  mul.s      $f10, $f8, $f0
    /* DBB0 8000CFB0 44192000 */  mfc1       $t9, $f4
    /* DBB4 8000CFB4 00000000 */  nop
    /* DBB8 8000CFB8 332E0FFF */  andi       $t6, $t9, 0xFFF
    /* DBBC 8000CFBC 4600540D */  trunc.w.s  $f16, $f10
    /* DBC0 8000CFC0 000E7B00 */  sll        $t7, $t6, 12
    /* DBC4 8000CFC4 440E8000 */  mfc1       $t6, $f16
    /* DBC8 8000CFC8 00000000 */  nop
    /* DBCC 8000CFCC 31D80FFF */  andi       $t8, $t6, 0xFFF
    /* DBD0 8000CFD0 01F8C825 */  or         $t9, $t7, $t8
    /* DBD4 8000CFD4 AC590004 */  sw         $t9, 0x4($v0)
    /* DBD8 8000CFD8 8FAE00EC */  lw         $t6, 0xEC($sp)
  .L8000CFDC:
    /* DBDC 8000CFDC 31CF0004 */  andi       $t7, $t6, 0x4
    /* DBE0 8000CFE0 11E00008 */  beqz       $t7, .L8000D004
    /* DBE4 8000CFE4 02402025 */   or        $a0, $s2, $zero
    /* DBE8 8000CFE8 8FA500E8 */  lw         $a1, 0xE8($sp)
    /* DBEC 8000CFEC 02003025 */  or         $a2, $s0, $zero
    /* DBF0 8000CFF0 0C003648 */  jal        fontMeasureText
    /* DBF4 8000CFF4 9247001D */   lbu       $a3, 0x1D($s2)
    /* DBF8 8000CFF8 0002C043 */  sra        $t8, $v0, 1
    /* DBFC 8000CFFC 0040B025 */  or         $s6, $v0, $zero
    /* DC00 8000D000 02188023 */  subu       $s0, $s0, $t8
  .L8000D004:
    /* DC04 8000D004 8FB900EC */  lw         $t9, 0xEC($sp)
    /* DC08 8000D008 8FB800EC */  lw         $t8, 0xEC($sp)
    /* DC0C 8000D00C 332E0002 */  andi       $t6, $t9, 0x2
    /* DC10 8000D010 11C00004 */  beqz       $t6, .L8000D024
    /* DC14 8000D014 33190008 */   andi      $t9, $t8, 0x8
    /* DC18 8000D018 962F0022 */  lhu        $t7, 0x22($s1)
    /* DC1C 8000D01C 028FA023 */  subu       $s4, $s4, $t7
    /* DC20 8000D020 26940001 */  addiu      $s4, $s4, 0x1
  .L8000D024:
    /* DC24 8000D024 13200004 */  beqz       $t9, .L8000D038
    /* DC28 8000D028 02602025 */   or        $a0, $s3, $zero
    /* DC2C 8000D02C 962E0022 */  lhu        $t6, 0x22($s1)
    /* DC30 8000D030 000E7843 */  sra        $t7, $t6, 1
    /* DC34 8000D034 028FA023 */  subu       $s4, $s4, $t7
  .L8000D038:
    /* DC38 8000D038 9242001B */  lbu        $v0, 0x1B($s2)
    /* DC3C 8000D03C 50400045 */  beql       $v0, $zero, .L8000D154
    /* DC40 8000D040 924F001C */   lbu       $t7, 0x1C($s2)
    /* DC44 8000D044 92450018 */  lbu        $a1, 0x18($s2)
    /* DC48 8000D048 92460019 */  lbu        $a2, 0x19($s2)
    /* DC4C 8000D04C 9247001A */  lbu        $a3, 0x1A($s2)
    /* DC50 8000D050 0C010520 */  jal        dlSetEnvColour
    /* DC54 8000D054 AFA20010 */   sw        $v0, 0x10($sp)
    /* DC58 8000D058 2401FFFF */  addiu      $at, $zero, -0x1
    /* DC5C 8000D05C 16C10006 */  bne        $s6, $at, .L8000D078
    /* DC60 8000D060 02402025 */   or        $a0, $s2, $zero
    /* DC64 8000D064 8FA500E8 */  lw         $a1, 0xE8($sp)
    /* DC68 8000D068 02003025 */  or         $a2, $s0, $zero
    /* DC6C 8000D06C 0C003648 */  jal        fontMeasureText
    /* DC70 8000D070 9247001D */   lbu       $a3, 0x1D($s2)
    /* DC74 8000D074 0040B025 */  or         $s6, $v0, $zero
  .L8000D078:
    /* DC78 8000D078 96380022 */  lhu        $t8, 0x22($s1)
    /* DC7C 8000D07C 3C19FCFF */  lui        $t9, (0xFCFFFFFF >> 16)
    /* DC80 8000D080 3739FFFF */  ori        $t9, $t9, (0xFCFFFFFF & 0xFFFF)
    /* DC84 8000D084 03144021 */  addu       $t0, $t8, $s4
    /* DC88 8000D088 2508FFFF */  addiu      $t0, $t0, -0x1
    /* DC8C 8000D08C 8E620000 */  lw         $v0, 0x0($s3)
    /* DC90 8000D090 3C0EFFFE */  lui        $t6, (0xFFFEFB7D >> 16)
    /* DC94 8000D094 35CEFB7D */  ori        $t6, $t6, (0xFFFEFB7D & 0xFFFF)
    /* DC98 8000D098 AC4E0004 */  sw         $t6, 0x4($v0)
    /* DC9C 8000D09C AC590000 */  sw         $t9, 0x0($v0)
    /* DCA0 8000D0A0 02602025 */  or         $a0, $s3, $zero
    /* DCA4 8000D0A4 0C010410 */  jal        dlSetCombine
    /* DCA8 8000D0A8 AFA800C4 */   sw        $t0, 0xC4($sp)
    /* DCAC 8000D0AC 8E620000 */  lw         $v0, 0x0($s3)
    /* DCB0 8000D0B0 3C0FEF00 */  lui        $t7, (0xEF000C00 >> 16)
    /* DCB4 8000D0B4 3C180050 */  lui        $t8, (0x504240 >> 16)
    /* DCB8 8000D0B8 37184240 */  ori        $t8, $t8, (0x504240 & 0xFFFF)
    /* DCBC 8000D0BC 35EF0C00 */  ori        $t7, $t7, (0xEF000C00 & 0xFFFF)
    /* DCC0 8000D0C0 AC4F0000 */  sw         $t7, 0x0($v0)
    /* DCC4 8000D0C4 AC580004 */  sw         $t8, 0x4($v0)
    /* DCC8 8000D0C8 0C010446 */  jal        dlSetOtherMode
    /* DCCC 8000D0CC 02602025 */   or        $a0, $s3, $zero
    /* DCD0 8000D0D0 8FA800C4 */  lw         $t0, 0xC4($sp)
    /* DCD4 8000D0D4 8E620000 */  lw         $v0, 0x0($s3)
    /* DCD8 8000D0D8 02167821 */  addu       $t7, $s0, $s6
    /* DCDC 8000D0DC 3C01F600 */  lui        $at, (0xF6000000 >> 16)
    /* DCE0 8000D0E0 24590008 */  addiu      $t9, $v0, 0x8
    /* DCE4 8000D0E4 AE790000 */  sw         $t9, 0x0($s3)
    /* DCE8 8000D0E8 864E0004 */  lh         $t6, 0x4($s2)
    /* DCEC 8000D0EC 01CFC021 */  addu       $t8, $t6, $t7
    /* DCF0 8000D0F0 2719FFFF */  addiu      $t9, $t8, -0x1
    /* DCF4 8000D0F4 332E03FF */  andi       $t6, $t9, 0x3FF
    /* DCF8 8000D0F8 86590006 */  lh         $t9, 0x6($s2)
    /* DCFC 8000D0FC 000E7B80 */  sll        $t7, $t6, 14
    /* DD00 8000D100 01E1C025 */  or         $t8, $t7, $at
    /* DD04 8000D104 01197021 */  addu       $t6, $t0, $t9
    /* DD08 8000D108 31CF03FF */  andi       $t7, $t6, 0x3FF
    /* DD0C 8000D10C 000FC880 */  sll        $t9, $t7, 2
    /* DD10 8000D110 03197025 */  or         $t6, $t8, $t9
    /* DD14 8000D114 AC4E0000 */  sw         $t6, 0x0($v0)
    /* DD18 8000D118 864F0004 */  lh         $t7, 0x4($s2)
    /* DD1C 8000D11C 01F0C021 */  addu       $t8, $t7, $s0
    /* DD20 8000D120 864F0006 */  lh         $t7, 0x6($s2)
    /* DD24 8000D124 331903FF */  andi       $t9, $t8, 0x3FF
    /* DD28 8000D128 00197380 */  sll        $t6, $t9, 14
    /* DD2C 8000D12C 028FC021 */  addu       $t8, $s4, $t7
    /* DD30 8000D130 331903FF */  andi       $t9, $t8, 0x3FF
    /* DD34 8000D134 00197880 */  sll        $t7, $t9, 2
    /* DD38 8000D138 01CFC025 */  or         $t8, $t6, $t7
    /* DD3C 8000D13C AC580004 */  sw         $t8, 0x4($v0)
    /* DD40 8000D140 3C0E8009 */  lui        $t6, %hi(D_80092A90)
    /* DD44 8000D144 8DCE2A90 */  lw         $t6, %lo(D_80092A90)($t6)
    /* DD48 8000D148 24190001 */  addiu      $t9, $zero, 0x1
    /* DD4C 8000D14C A1D90028 */  sb         $t9, 0x28($t6)
    /* DD50 8000D150 924F001C */  lbu        $t7, 0x1C($s2)
  .L8000D154:
    /* DD54 8000D154 02602025 */  or         $a0, $s3, $zero
    /* DD58 8000D158 240500FF */  addiu      $a1, $zero, 0xFF
    /* DD5C 8000D15C 240600FF */  addiu      $a2, $zero, 0xFF
    /* DD60 8000D160 240700FF */  addiu      $a3, $zero, 0xFF
    /* DD64 8000D164 0C0104CA */  jal        dlSetPrimColour
    /* DD68 8000D168 AFAF0010 */   sw        $t7, 0x10($sp)
    /* DD6C 8000D16C 92580017 */  lbu        $t8, 0x17($s2)
    /* DD70 8000D170 92450014 */  lbu        $a1, 0x14($s2)
    /* DD74 8000D174 92460015 */  lbu        $a2, 0x15($s2)
    /* DD78 8000D178 92470016 */  lbu        $a3, 0x16($s2)
    /* DD7C 8000D17C 02602025 */  or         $a0, $s3, $zero
    /* DD80 8000D180 0C010520 */  jal        dlSetEnvColour
    /* DD84 8000D184 AFB80010 */   sw        $t8, 0x10($sp)
    /* DD88 8000D188 8E620000 */  lw         $v0, 0x0($s3)
    /* DD8C 8000D18C 3C19FC56 */  lui        $t9, (0xFC5616AC >> 16)
    /* DD90 8000D190 3C0E112C */  lui        $t6, (0x112CFE7F >> 16)
    /* DD94 8000D194 35CEFE7F */  ori        $t6, $t6, (0x112CFE7F & 0xFFFF)
    /* DD98 8000D198 373916AC */  ori        $t9, $t9, (0xFC5616AC & 0xFFFF)
    /* DD9C 8000D19C AC590000 */  sw         $t9, 0x0($v0)
    /* DDA0 8000D1A0 AC4E0004 */  sw         $t6, 0x4($v0)
    /* DDA4 8000D1A4 0C010410 */  jal        dlSetCombine
    /* DDA8 8000D1A8 02602025 */   or        $a0, $s3, $zero
    /* DDAC 8000D1AC 8E620000 */  lw         $v0, 0x0($s3)
    /* DDB0 8000D1B0 3C0FEF00 */  lui        $t7, (0xEF000C00 >> 16)
    /* DDB4 8000D1B4 3C180050 */  lui        $t8, (0x504240 >> 16)
    /* DDB8 8000D1B8 37184240 */  ori        $t8, $t8, (0x504240 & 0xFFFF)
    /* DDBC 8000D1BC 35EF0C00 */  ori        $t7, $t7, (0xEF000C00 & 0xFFFF)
    /* DDC0 8000D1C0 AC4F0000 */  sw         $t7, 0x0($v0)
    /* DDC4 8000D1C4 AC580004 */  sw         $t8, 0x4($v0)
    /* DDC8 8000D1C8 0C010446 */  jal        dlSetOtherMode
    /* DDCC 8000D1CC 02602025 */   or        $a0, $s3, $zero
    /* DDD0 8000D1D0 86590024 */  lh         $t9, 0x24($s2)
    /* DDD4 8000D1D4 8FB800EC */  lw         $t8, 0xEC($sp)
    /* DDD8 8000D1D8 864E0026 */  lh         $t6, 0x26($s2)
    /* DDDC 8000D1DC 02198021 */  addu       $s0, $s0, $t9
    /* DDE0 8000D1E0 00107A00 */  sll        $t7, $s0, 8
    /* DDE4 8000D1E4 33190001 */  andi       $t9, $t8, 0x1
    /* DDE8 8000D1E8 0000F825 */  or         $ra, $zero, $zero
    /* DDEC 8000D1EC 01E08025 */  or         $s0, $t7, $zero
    /* DDF0 8000D1F0 132000D0 */  beqz       $t9, .L8000D534
    /* DDF4 8000D1F4 028EA021 */   addu      $s4, $s4, $t6
    /* DDF8 8000D1F8 8FA400E8 */  lw         $a0, 0xE8($sp)
    /* DDFC 8000D1FC 8FAC00BC */  lw         $t4, 0xBC($sp)
    /* DE00 8000D200 8FAB00C0 */  lw         $t3, 0xC0($sp)
    /* DE04 8000D204 90820000 */  lbu        $v0, 0x0($a0)
    /* DE08 8000D208 50400012 */  beql       $v0, $zero, .L8000D254
    /* DE0C 8000D20C 27FFFFFF */   addiu     $ra, $ra, -0x1
    /* DE10 8000D210 52E20010 */  beql       $s7, $v0, .L8000D254
    /* DE14 8000D214 27FFFFFF */   addiu     $ra, $ra, -0x1
    /* DE18 8000D218 8643000A */  lh         $v1, 0xA($s2)
    /* DE1C 8000D21C 009F6821 */  addu       $t5, $a0, $ra
    /* DE20 8000D220 0074082A */  slt        $at, $v1, $s4
    /* DE24 8000D224 5420000B */  bnel       $at, $zero, .L8000D254
    /* DE28 8000D228 27FFFFFF */   addiu     $ra, $ra, -0x1
    /* DE2C 8000D22C 91A20001 */  lbu        $v0, 0x1($t5)
  .L8000D230:
    /* DE30 8000D230 27FF0001 */  addiu      $ra, $ra, 0x1
    /* DE34 8000D234 25AD0001 */  addiu      $t5, $t5, 0x1
    /* DE38 8000D238 10400005 */  beqz       $v0, .L8000D250
    /* DE3C 8000D23C 0074082A */   slt       $at, $v1, $s4
    /* DE40 8000D240 52E20004 */  beql       $s7, $v0, .L8000D254
    /* DE44 8000D244 27FFFFFF */   addiu     $ra, $ra, -0x1
    /* DE48 8000D248 5020FFF9 */  beql       $at, $zero, .L8000D230
    /* DE4C 8000D24C 91A20001 */   lbu       $v0, 0x1($t5)
  .L8000D250:
    /* DE50 8000D250 27FFFFFF */  addiu      $ra, $ra, -0x1
  .L8000D254:
    /* DE54 8000D254 07E00184 */  bltz       $ra, .L8000D868
    /* DE58 8000D258 009F6821 */   addu      $t5, $a0, $ra
  .L8000D25C:
    /* DE5C 8000D25C 91A30000 */  lbu        $v1, 0x0($t5)
    /* DE60 8000D260 00003025 */  or         $a2, $zero, $zero
    /* DE64 8000D264 00004825 */  or         $t1, $zero, $zero
    /* DE68 8000D268 28610021 */  slti       $at, $v1, 0x21
    /* DE6C 8000D26C 10200032 */  beqz       $at, .L8000D338
    /* DE70 8000D270 00602025 */   or        $a0, $v1, $zero
    /* DE74 8000D274 246EFFF7 */  addiu      $t6, $v1, -0x9
    /* DE78 8000D278 2DC10018 */  sltiu      $at, $t6, 0x18
    /* DE7C 8000D27C 1020002A */  beqz       $at, .L8000D328
    /* DE80 8000D280 000E7080 */   sll       $t6, $t6, 2
    /* DE84 8000D284 3C01800A */  lui        $at, %hi(jtbl_80098F2C)
    /* DE88 8000D288 002E0821 */  addu       $at, $at, $t6
    /* DE8C 8000D28C 8C2E8F2C */  lw         $t6, %lo(jtbl_80098F2C)($at)
    /* DE90 8000D290 01C00008 */  jr         $t6
    /* DE94 8000D294 00000000 */   nop
  jlabel .L8000D298
    /* DE98 8000D298 962F0024 */  lhu        $t7, 0x24($s1)
    /* DE9C 8000D29C 000FC200 */  sll        $t8, $t7, 8
    /* DEA0 8000D2A0 1000004D */  b          .L8000D3D8
    /* DEA4 8000D2A4 02188023 */   subu      $s0, $s0, $t8
  jlabel .L8000D2A8
    /* DEA8 8000D2A8 86500024 */  lh         $s0, 0x24($s2)
    /* DEAC 8000D2AC 962E0022 */  lhu        $t6, 0x22($s1)
    /* DEB0 8000D2B0 0010CA00 */  sll        $t9, $s0, 8
    /* DEB4 8000D2B4 03208025 */  or         $s0, $t9, $zero
    /* DEB8 8000D2B8 10000047 */  b          .L8000D3D8
    /* DEBC 8000D2BC 028EA021 */   addu      $s4, $s4, $t6
  jlabel .L8000D2C0
    /* DEC0 8000D2C0 864F0024 */  lh         $t7, 0x24($s2)
    /* DEC4 8000D2C4 96220026 */  lhu        $v0, 0x26($s1)
    /* DEC8 8000D2C8 020FC023 */  subu       $t8, $s0, $t7
    /* DECC 8000D2CC 0302001A */  div        $zero, $t8, $v0
    /* DED0 8000D2D0 0000C810 */  mfhi       $t9
    /* DED4 8000D2D4 00597023 */  subu       $t6, $v0, $t9
    /* DED8 8000D2D8 000E7A00 */  sll        $t7, $t6, 8
    /* DEDC 8000D2DC 14400002 */  bnez       $v0, .L8000D2E8
    /* DEE0 8000D2E0 00000000 */   nop
    /* DEE4 8000D2E4 0007000D */  break      7
  .L8000D2E8:
    /* DEE8 8000D2E8 2401FFFF */  addiu      $at, $zero, -0x1
    /* DEEC 8000D2EC 14410004 */  bne        $v0, $at, .L8000D300
    /* DEF0 8000D2F0 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* DEF4 8000D2F4 17010002 */  bne        $t8, $at, .L8000D300
    /* DEF8 8000D2F8 00000000 */   nop
    /* DEFC 8000D2FC 0006000D */  break      6
  .L8000D300:
    /* DF00 8000D300 020F8023 */  subu       $s0, $s0, $t7
    /* DF04 8000D304 10000035 */  b          .L8000D3DC
    /* DF08 8000D308 00097A00 */   sll       $t7, $t1, 8
  jlabel .L8000D30C
    /* DF0C 8000D30C 96380022 */  lhu        $t8, 0x22($s1)
    /* DF10 8000D310 10000031 */  b          .L8000D3D8
    /* DF14 8000D314 0298A021 */   addu      $s4, $s4, $t8
  jlabel .L8000D318
    /* DF18 8000D318 86500024 */  lh         $s0, 0x24($s2)
    /* DF1C 8000D31C 0010CA00 */  sll        $t9, $s0, 8
    /* DF20 8000D320 1000002D */  b          .L8000D3D8
    /* DF24 8000D324 03208025 */   or        $s0, $t9, $zero
  jlabel .L8000D328
    /* DF28 8000D328 962E0024 */  lhu        $t6, 0x24($s1)
    /* DF2C 8000D32C 000E7A00 */  sll        $t7, $t6, 8
    /* DF30 8000D330 10000029 */  b          .L8000D3D8
    /* DF34 8000D334 020F8023 */   subu      $s0, $s0, $t7
  .L8000D338:
    /* DF38 8000D338 2483FFE0 */  addiu      $v1, $a0, -0x20
    /* DF3C 8000D33C 307800FF */  andi       $t8, $v1, 0xFF
    /* DF40 8000D340 0018C8C0 */  sll        $t9, $t8, 3
    /* DF44 8000D344 02391021 */  addu       $v0, $s1, $t9
    /* DF48 8000D348 904801C0 */  lbu        $t0, 0x1C0($v0)
    /* DF4C 8000D34C 52E80023 */  beql       $s7, $t0, .L8000D3DC
    /* DF50 8000D350 00097A00 */   sll       $t7, $t1, 8
    /* DF54 8000D354 12A80011 */  beq        $s5, $t0, .L8000D39C
    /* DF58 8000D358 00087080 */   sll       $t6, $t0, 2
    /* DF5C 8000D35C 022E7821 */  addu       $t7, $s1, $t6
    /* DF60 8000D360 8DE500C0 */  lw         $a1, 0xC0($t7)
    /* DF64 8000D364 AFBF00DC */  sw         $ra, 0xDC($sp)
    /* DF68 8000D368 0100A825 */  or         $s5, $t0, $zero
    /* DF6C 8000D36C AFAD004C */  sw         $t5, 0x4C($sp)
    /* DF70 8000D370 AFA20050 */  sw         $v0, 0x50($sp)
    /* DF74 8000D374 AFA00018 */  sw         $zero, 0x18($sp)
    /* DF78 8000D378 AFA00014 */  sw         $zero, 0x14($sp)
    /* DF7C 8000D37C AFA00010 */  sw         $zero, 0x10($sp)
    /* DF80 8000D380 02602025 */  or         $a0, $s3, $zero
    /* DF84 8000D384 00003025 */  or         $a2, $zero, $zero
    /* DF88 8000D388 0C00F863 */  jal        texSetup
    /* DF8C 8000D38C 00003825 */   or        $a3, $zero, $zero
    /* DF90 8000D390 8FA20050 */  lw         $v0, 0x50($sp)
    /* DF94 8000D394 8FAD004C */  lw         $t5, 0x4C($sp)
    /* DF98 8000D398 8FBF00DC */  lw         $ra, 0xDC($sp)
  .L8000D39C:
    /* DF9C 8000D39C 805801C2 */  lb         $t8, 0x1C2($v0)
    /* DFA0 8000D3A0 24060001 */  addiu      $a2, $zero, 0x1
    /* DFA4 8000D3A4 AFB800B0 */  sw         $t8, 0xB0($sp)
    /* DFA8 8000D3A8 805901C3 */  lb         $t9, 0x1C3($v0)
    /* DFAC 8000D3AC AFB900AC */  sw         $t9, 0xAC($sp)
    /* DFB0 8000D3B0 904E01C7 */  lbu        $t6, 0x1C7($v0)
    /* DFB4 8000D3B4 904B01C4 */  lbu        $t3, 0x1C4($v0)
    /* DFB8 8000D3B8 904C01C5 */  lbu        $t4, 0x1C5($v0)
    /* DFBC 8000D3BC 905601C6 */  lbu        $s6, 0x1C6($v0)
    /* DFC0 8000D3C0 AFAE00A4 */  sw         $t6, 0xA4($sp)
    /* DFC4 8000D3C4 96230020 */  lhu        $v1, 0x20($s1)
    /* DFC8 8000D3C8 14600003 */  bnez       $v1, .L8000D3D8
    /* DFCC 8000D3CC 00604825 */   or        $t1, $v1, $zero
    /* DFD0 8000D3D0 10000001 */  b          .L8000D3D8
    /* DFD4 8000D3D4 904901C1 */   lbu       $t1, 0x1C1($v0)
  .L8000D3D8:
    /* DFD8 8000D3D8 00097A00 */  sll        $t7, $t1, 8
  .L8000D3DC:
    /* DFDC 8000D3DC 10C00048 */  beqz       $a2, .L8000D500
    /* DFE0 8000D3E0 020F8023 */   subu      $s0, $s0, $t7
    /* DFE4 8000D3E4 86580004 */  lh         $t8, 0x4($s2)
    /* DFE8 8000D3E8 8FB900B0 */  lw         $t9, 0xB0($sp)
    /* DFEC 8000D3EC 3C01E400 */  lui        $at, (0xE4000000 >> 16)
    /* DFF0 8000D3F0 03197021 */  addu       $t6, $t8, $t9
    /* DFF4 8000D3F4 000E7880 */  sll        $t7, $t6, 2
    /* DFF8 8000D3F8 0010C183 */  sra        $t8, $s0, 6
    /* DFFC 8000D3FC 86590006 */  lh         $t9, 0x6($s2)
    /* E000 8000D400 030F2821 */  addu       $a1, $t8, $t7
    /* E004 8000D404 8FB800AC */  lw         $t8, 0xAC($sp)
    /* E008 8000D408 03347021 */  addu       $t6, $t9, $s4
    /* E00C 8000D40C 0016C880 */  sll        $t9, $s6, 2
    /* E010 8000D410 01D83021 */  addu       $a2, $t6, $t8
    /* E014 8000D414 8FAE00A4 */  lw         $t6, 0xA4($sp)
    /* E018 8000D418 00067880 */  sll        $t7, $a2, 2
    /* E01C 8000D41C 01E03025 */  or         $a2, $t7, $zero
    /* E020 8000D420 000EC080 */  sll        $t8, $t6, 2
    /* E024 8000D424 03251021 */  addu       $v0, $t9, $a1
    /* E028 8000D428 030F1821 */  addu       $v1, $t8, $t7
    /* E02C 8000D42C 000B7940 */  sll        $t7, $t3, 5
    /* E030 8000D430 000CC940 */  sll        $t9, $t4, 5
    /* E034 8000D434 00405025 */  or         $t2, $v0, $zero
    /* E038 8000D438 00604025 */  or         $t0, $v1, $zero
    /* E03C 8000D43C 01E05825 */  or         $t3, $t7, $zero
    /* E040 8000D440 04A10006 */  bgez       $a1, .L8000D45C
    /* E044 8000D444 03206025 */   or        $t4, $t9, $zero
    /* E048 8000D448 18400004 */  blez       $v0, .L8000D45C
    /* E04C 8000D44C 00057023 */   negu      $t6, $a1
    /* E050 8000D450 000EC0C0 */  sll        $t8, $t6, 3
    /* E054 8000D454 01F85821 */  addu       $t3, $t7, $t8
    /* E058 8000D458 00002825 */  or         $a1, $zero, $zero
  .L8000D45C:
    /* E05C 8000D45C 04C10006 */  bgez       $a2, .L8000D478
    /* E060 8000D460 31580FFF */   andi      $t8, $t2, 0xFFF
    /* E064 8000D464 18600004 */  blez       $v1, .L8000D478
    /* E068 8000D468 00067823 */   negu      $t7, $a2
    /* E06C 8000D46C 000FC8C0 */  sll        $t9, $t7, 3
    /* E070 8000D470 01996021 */  addu       $t4, $t4, $t9
    /* E074 8000D474 00003025 */  or         $a2, $zero, $zero
  .L8000D478:
    /* E078 8000D478 8E620000 */  lw         $v0, 0x0($s3)
    /* E07C 8000D47C 00187B00 */  sll        $t7, $t8, 12
    /* E080 8000D480 01E1C825 */  or         $t9, $t7, $at
    /* E084 8000D484 244E0008 */  addiu      $t6, $v0, 0x8
    /* E088 8000D488 AE6E0000 */  sw         $t6, 0x0($s3)
    /* E08C 8000D48C 310E0FFF */  andi       $t6, $t0, 0xFFF
    /* E090 8000D490 032EC025 */  or         $t8, $t9, $t6
    /* E094 8000D494 30AF0FFF */  andi       $t7, $a1, 0xFFF
    /* E098 8000D498 000FCB00 */  sll        $t9, $t7, 12
    /* E09C 8000D49C 30CE0FFF */  andi       $t6, $a2, 0xFFF
    /* E0A0 8000D4A0 AC580000 */  sw         $t8, 0x0($v0)
    /* E0A4 8000D4A4 032EC025 */  or         $t8, $t9, $t6
    /* E0A8 8000D4A8 AC580004 */  sw         $t8, 0x4($v0)
    /* E0AC 8000D4AC 8E620000 */  lw         $v0, 0x0($s3)
    /* E0B0 8000D4B0 3C19E100 */  lui        $t9, (0xE1000000 >> 16)
    /* E0B4 8000D4B4 000BC400 */  sll        $t8, $t3, 16
    /* E0B8 8000D4B8 244F0008 */  addiu      $t7, $v0, 0x8
    /* E0BC 8000D4BC AE6F0000 */  sw         $t7, 0x0($s3)
    /* E0C0 8000D4C0 318FFFFF */  andi       $t7, $t4, 0xFFFF
    /* E0C4 8000D4C4 AC590000 */  sw         $t9, 0x0($v0)
    /* E0C8 8000D4C8 030FC825 */  or         $t9, $t8, $t7
    /* E0CC 8000D4CC AC590004 */  sw         $t9, 0x4($v0)
    /* E0D0 8000D4D0 8E670000 */  lw         $a3, 0x0($s3)
    /* E0D4 8000D4D4 3C0F0400 */  lui        $t7, (0x4000400 >> 16)
    /* E0D8 8000D4D8 35EF0400 */  ori        $t7, $t7, (0x4000400 & 0xFFFF)
    /* E0DC 8000D4DC 24EE0008 */  addiu      $t6, $a3, 0x8
    /* E0E0 8000D4E0 AE6E0000 */  sw         $t6, 0x0($s3)
    /* E0E4 8000D4E4 3C18F100 */  lui        $t8, (0xF1000000 >> 16)
    /* E0E8 8000D4E8 ACF80000 */  sw         $t8, 0x0($a3)
    /* E0EC 8000D4EC ACEF0004 */  sw         $t7, 0x4($a3)
    /* E0F0 8000D4F0 3C0E8009 */  lui        $t6, %hi(D_80092A90)
    /* E0F4 8000D4F4 8DCE2A90 */  lw         $t6, %lo(D_80092A90)($t6)
    /* E0F8 8000D4F8 24190001 */  addiu      $t9, $zero, 0x1
    /* E0FC 8000D4FC A1D90028 */  sb         $t9, 0x28($t6)
  .L8000D500:
    /* E100 8000D500 3C01437F */  lui        $at, (0x437F0000 >> 16)
    /* E104 8000D504 44812000 */  mtc1       $at, $f4
    /* E108 8000D508 C6520020 */  lwc1       $f18, 0x20($s2)
    /* E10C 8000D50C 27FFFFFF */  addiu      $ra, $ra, -0x1
    /* E110 8000D510 25ADFFFF */  addiu      $t5, $t5, -0x1
    /* E114 8000D514 46049182 */  mul.s      $f6, $f18, $f4
    /* E118 8000D518 4600320D */  trunc.w.s  $f8, $f6
    /* E11C 8000D51C 44034000 */  mfc1       $v1, $f8
    /* E120 8000D520 07E1FF4E */  bgez       $ra, .L8000D25C
    /* E124 8000D524 02038023 */   subu      $s0, $s0, $v1
    /* E128 8000D528 AFAC00BC */  sw         $t4, 0xBC($sp)
    /* E12C 8000D52C 100000CE */  b          .L8000D868
    /* E130 8000D530 AFAB00C0 */   sw        $t3, 0xC0($sp)
  .L8000D534:
    /* E134 8000D534 8FAF00E8 */  lw         $t7, 0xE8($sp)
    /* E138 8000D538 91E20000 */  lbu        $v0, 0x0($t7)
    /* E13C 8000D53C 504000CB */  beql       $v0, $zero, .L8000D86C
    /* E140 8000D540 864E0024 */   lh        $t6, 0x24($s2)
    /* E144 8000D544 52E200C9 */  beql       $s7, $v0, .L8000D86C
    /* E148 8000D548 864E0024 */   lh        $t6, 0x24($s2)
    /* E14C 8000D54C 8659000A */  lh         $t9, 0xA($s2)
    /* E150 8000D550 01FF6821 */  addu       $t5, $t7, $ra
    /* E154 8000D554 8FAC00BC */  lw         $t4, 0xBC($sp)
    /* E158 8000D558 0334082A */  slt        $at, $t9, $s4
    /* E15C 8000D55C 142000C2 */  bnez       $at, .L8000D868
    /* E160 8000D560 8FAB00C0 */   lw        $t3, 0xC0($sp)
    /* E164 8000D564 91A50000 */  lbu        $a1, 0x0($t5)
    /* E168 8000D568 30A300FF */  andi       $v1, $a1, 0xFF
  .L8000D56C:
    /* E16C 8000D56C 28610021 */  slti       $at, $v1, 0x21
    /* E170 8000D570 00003025 */  or         $a2, $zero, $zero
    /* E174 8000D574 00004825 */  or         $t1, $zero, $zero
    /* E178 8000D578 10200032 */  beqz       $at, .L8000D644
    /* E17C 8000D57C 00602025 */   or        $a0, $v1, $zero
    /* E180 8000D580 246EFFF7 */  addiu      $t6, $v1, -0x9
    /* E184 8000D584 2DC10018 */  sltiu      $at, $t6, 0x18
    /* E188 8000D588 1020002A */  beqz       $at, .L8000D634
    /* E18C 8000D58C 000E7080 */   sll       $t6, $t6, 2
    /* E190 8000D590 3C01800A */  lui        $at, %hi(jtbl_80098F8C)
    /* E194 8000D594 002E0821 */  addu       $at, $at, $t6
    /* E198 8000D598 8C2E8F8C */  lw         $t6, %lo(jtbl_80098F8C)($at)
    /* E19C 8000D59C 01C00008 */  jr         $t6
    /* E1A0 8000D5A0 00000000 */   nop
  jlabel .L8000D5A4
    /* E1A4 8000D5A4 96380024 */  lhu        $t8, 0x24($s1)
    /* E1A8 8000D5A8 0018CA00 */  sll        $t9, $t8, 8
    /* E1AC 8000D5AC 1000004B */  b          .L8000D6DC
    /* E1B0 8000D5B0 02198021 */   addu      $s0, $s0, $t9
  jlabel .L8000D5B4
    /* E1B4 8000D5B4 86500024 */  lh         $s0, 0x24($s2)
    /* E1B8 8000D5B8 962E0022 */  lhu        $t6, 0x22($s1)
    /* E1BC 8000D5BC 00107A00 */  sll        $t7, $s0, 8
    /* E1C0 8000D5C0 01E08025 */  or         $s0, $t7, $zero
    /* E1C4 8000D5C4 10000045 */  b          .L8000D6DC
    /* E1C8 8000D5C8 028EA021 */   addu      $s4, $s4, $t6
  jlabel .L8000D5CC
    /* E1CC 8000D5CC 86580024 */  lh         $t8, 0x24($s2)
    /* E1D0 8000D5D0 96220026 */  lhu        $v0, 0x26($s1)
    /* E1D4 8000D5D4 0218C823 */  subu       $t9, $s0, $t8
    /* E1D8 8000D5D8 0322001A */  div        $zero, $t9, $v0
    /* E1DC 8000D5DC 00007810 */  mfhi       $t7
    /* E1E0 8000D5E0 004F7023 */  subu       $t6, $v0, $t7
    /* E1E4 8000D5E4 000EC200 */  sll        $t8, $t6, 8
    /* E1E8 8000D5E8 14400002 */  bnez       $v0, .L8000D5F4
    /* E1EC 8000D5EC 00000000 */   nop
    /* E1F0 8000D5F0 0007000D */  break      7
  .L8000D5F4:
    /* E1F4 8000D5F4 2401FFFF */  addiu      $at, $zero, -0x1
    /* E1F8 8000D5F8 14410004 */  bne        $v0, $at, .L8000D60C
    /* E1FC 8000D5FC 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* E200 8000D600 17210002 */  bne        $t9, $at, .L8000D60C
    /* E204 8000D604 00000000 */   nop
    /* E208 8000D608 0006000D */  break      6
  .L8000D60C:
    /* E20C 8000D60C 02188021 */  addu       $s0, $s0, $t8
    /* E210 8000D610 10000032 */  b          .L8000D6DC
    /* E214 8000D614 00000000 */   nop
  jlabel .L8000D618
    /* E218 8000D618 96390022 */  lhu        $t9, 0x22($s1)
    /* E21C 8000D61C 1000002F */  b          .L8000D6DC
    /* E220 8000D620 0299A021 */   addu      $s4, $s4, $t9
  jlabel .L8000D624
    /* E224 8000D624 86500024 */  lh         $s0, 0x24($s2)
    /* E228 8000D628 00107A00 */  sll        $t7, $s0, 8
    /* E22C 8000D62C 1000002B */  b          .L8000D6DC
    /* E230 8000D630 01E08025 */   or        $s0, $t7, $zero
  jlabel .L8000D634
    /* E234 8000D634 962E0024 */  lhu        $t6, 0x24($s1)
    /* E238 8000D638 000EC200 */  sll        $t8, $t6, 8
    /* E23C 8000D63C 10000027 */  b          .L8000D6DC
    /* E240 8000D640 02188021 */   addu      $s0, $s0, $t8
  .L8000D644:
    /* E244 8000D644 2483FFE0 */  addiu      $v1, $a0, -0x20
    /* E248 8000D648 307900FF */  andi       $t9, $v1, 0xFF
    /* E24C 8000D64C 001978C0 */  sll        $t7, $t9, 3
    /* E250 8000D650 022F1021 */  addu       $v0, $s1, $t7
    /* E254 8000D654 904801C0 */  lbu        $t0, 0x1C0($v0)
    /* E258 8000D658 12E80020 */  beq        $s7, $t0, .L8000D6DC
    /* E25C 8000D65C 00000000 */   nop
    /* E260 8000D660 12A8000F */  beq        $s5, $t0, .L8000D6A0
    /* E264 8000D664 00087080 */   sll       $t6, $t0, 2
    /* E268 8000D668 022EC021 */  addu       $t8, $s1, $t6
    /* E26C 8000D66C 8F0500C0 */  lw         $a1, 0xC0($t8)
    /* E270 8000D670 0100A825 */  or         $s5, $t0, $zero
    /* E274 8000D674 AFAD004C */  sw         $t5, 0x4C($sp)
    /* E278 8000D678 AFA20050 */  sw         $v0, 0x50($sp)
    /* E27C 8000D67C AFA00018 */  sw         $zero, 0x18($sp)
    /* E280 8000D680 AFA00014 */  sw         $zero, 0x14($sp)
    /* E284 8000D684 AFA00010 */  sw         $zero, 0x10($sp)
    /* E288 8000D688 02602025 */  or         $a0, $s3, $zero
    /* E28C 8000D68C 00003025 */  or         $a2, $zero, $zero
    /* E290 8000D690 0C00F863 */  jal        texSetup
    /* E294 8000D694 00003825 */   or        $a3, $zero, $zero
    /* E298 8000D698 8FA20050 */  lw         $v0, 0x50($sp)
    /* E29C 8000D69C 8FAD004C */  lw         $t5, 0x4C($sp)
  .L8000D6A0:
    /* E2A0 8000D6A0 805901C2 */  lb         $t9, 0x1C2($v0)
    /* E2A4 8000D6A4 24060001 */  addiu      $a2, $zero, 0x1
    /* E2A8 8000D6A8 AFB900B0 */  sw         $t9, 0xB0($sp)
    /* E2AC 8000D6AC 804F01C3 */  lb         $t7, 0x1C3($v0)
    /* E2B0 8000D6B0 AFAF00AC */  sw         $t7, 0xAC($sp)
    /* E2B4 8000D6B4 904E01C7 */  lbu        $t6, 0x1C7($v0)
    /* E2B8 8000D6B8 904B01C4 */  lbu        $t3, 0x1C4($v0)
    /* E2BC 8000D6BC 904C01C5 */  lbu        $t4, 0x1C5($v0)
    /* E2C0 8000D6C0 905601C6 */  lbu        $s6, 0x1C6($v0)
    /* E2C4 8000D6C4 AFAE00A4 */  sw         $t6, 0xA4($sp)
    /* E2C8 8000D6C8 96230020 */  lhu        $v1, 0x20($s1)
    /* E2CC 8000D6CC 14600003 */  bnez       $v1, .L8000D6DC
    /* E2D0 8000D6D0 00604825 */   or        $t1, $v1, $zero
    /* E2D4 8000D6D4 10000001 */  b          .L8000D6DC
    /* E2D8 8000D6D8 904901C1 */   lbu       $t1, 0x1C1($v0)
  .L8000D6DC:
    /* E2DC 8000D6DC 10C00048 */  beqz       $a2, .L8000D800
    /* E2E0 8000D6E0 25AD0001 */   addiu     $t5, $t5, 0x1
    /* E2E4 8000D6E4 86580004 */  lh         $t8, 0x4($s2)
    /* E2E8 8000D6E8 8FB900B0 */  lw         $t9, 0xB0($sp)
    /* E2EC 8000D6EC 3C01E400 */  lui        $at, (0xE4000000 >> 16)
    /* E2F0 8000D6F0 03197821 */  addu       $t7, $t8, $t9
    /* E2F4 8000D6F4 000F7080 */  sll        $t6, $t7, 2
    /* E2F8 8000D6F8 0010C183 */  sra        $t8, $s0, 6
    /* E2FC 8000D6FC 86590006 */  lh         $t9, 0x6($s2)
    /* E300 8000D700 030E2821 */  addu       $a1, $t8, $t6
    /* E304 8000D704 8FB800AC */  lw         $t8, 0xAC($sp)
    /* E308 8000D708 03347821 */  addu       $t7, $t9, $s4
    /* E30C 8000D70C 0016C880 */  sll        $t9, $s6, 2
    /* E310 8000D710 01F83021 */  addu       $a2, $t7, $t8
    /* E314 8000D714 8FAF00A4 */  lw         $t7, 0xA4($sp)
    /* E318 8000D718 00067080 */  sll        $t6, $a2, 2
    /* E31C 8000D71C 01C03025 */  or         $a2, $t6, $zero
    /* E320 8000D720 000FC080 */  sll        $t8, $t7, 2
    /* E324 8000D724 03251021 */  addu       $v0, $t9, $a1
    /* E328 8000D728 030E1821 */  addu       $v1, $t8, $t6
    /* E32C 8000D72C 000B7140 */  sll        $t6, $t3, 5
    /* E330 8000D730 000CC940 */  sll        $t9, $t4, 5
    /* E334 8000D734 00405025 */  or         $t2, $v0, $zero
    /* E338 8000D738 00604025 */  or         $t0, $v1, $zero
    /* E33C 8000D73C 01C05825 */  or         $t3, $t6, $zero
    /* E340 8000D740 04A10006 */  bgez       $a1, .L8000D75C
    /* E344 8000D744 03206025 */   or        $t4, $t9, $zero
    /* E348 8000D748 18400004 */  blez       $v0, .L8000D75C
    /* E34C 8000D74C 00057823 */   negu      $t7, $a1
    /* E350 8000D750 000FC0C0 */  sll        $t8, $t7, 3
    /* E354 8000D754 01D85821 */  addu       $t3, $t6, $t8
    /* E358 8000D758 00002825 */  or         $a1, $zero, $zero
  .L8000D75C:
    /* E35C 8000D75C 04C10006 */  bgez       $a2, .L8000D778
    /* E360 8000D760 31580FFF */   andi      $t8, $t2, 0xFFF
    /* E364 8000D764 18600004 */  blez       $v1, .L8000D778
    /* E368 8000D768 00067023 */   negu      $t6, $a2
    /* E36C 8000D76C 000EC8C0 */  sll        $t9, $t6, 3
    /* E370 8000D770 01996021 */  addu       $t4, $t4, $t9
    /* E374 8000D774 00003025 */  or         $a2, $zero, $zero
  .L8000D778:
    /* E378 8000D778 8E620000 */  lw         $v0, 0x0($s3)
    /* E37C 8000D77C 00187300 */  sll        $t6, $t8, 12
    /* E380 8000D780 01C1C825 */  or         $t9, $t6, $at
    /* E384 8000D784 244F0008 */  addiu      $t7, $v0, 0x8
    /* E388 8000D788 AE6F0000 */  sw         $t7, 0x0($s3)
    /* E38C 8000D78C 310F0FFF */  andi       $t7, $t0, 0xFFF
    /* E390 8000D790 032FC025 */  or         $t8, $t9, $t7
    /* E394 8000D794 30AE0FFF */  andi       $t6, $a1, 0xFFF
    /* E398 8000D798 000ECB00 */  sll        $t9, $t6, 12
    /* E39C 8000D79C 30CF0FFF */  andi       $t7, $a2, 0xFFF
    /* E3A0 8000D7A0 AC580000 */  sw         $t8, 0x0($v0)
    /* E3A4 8000D7A4 032FC025 */  or         $t8, $t9, $t7
    /* E3A8 8000D7A8 AC580004 */  sw         $t8, 0x4($v0)
    /* E3AC 8000D7AC 8E620000 */  lw         $v0, 0x0($s3)
    /* E3B0 8000D7B0 3C19E100 */  lui        $t9, (0xE1000000 >> 16)
    /* E3B4 8000D7B4 000BC400 */  sll        $t8, $t3, 16
    /* E3B8 8000D7B8 244E0008 */  addiu      $t6, $v0, 0x8
    /* E3BC 8000D7BC AE6E0000 */  sw         $t6, 0x0($s3)
    /* E3C0 8000D7C0 318EFFFF */  andi       $t6, $t4, 0xFFFF
    /* E3C4 8000D7C4 AC590000 */  sw         $t9, 0x0($v0)
    /* E3C8 8000D7C8 030EC825 */  or         $t9, $t8, $t6
    /* E3CC 8000D7CC AC590004 */  sw         $t9, 0x4($v0)
    /* E3D0 8000D7D0 8E670000 */  lw         $a3, 0x0($s3)
    /* E3D4 8000D7D4 3C0E0400 */  lui        $t6, (0x4000400 >> 16)
    /* E3D8 8000D7D8 35CE0400 */  ori        $t6, $t6, (0x4000400 & 0xFFFF)
    /* E3DC 8000D7DC 24EF0008 */  addiu      $t7, $a3, 0x8
    /* E3E0 8000D7E0 AE6F0000 */  sw         $t7, 0x0($s3)
    /* E3E4 8000D7E4 3C18F100 */  lui        $t8, (0xF1000000 >> 16)
    /* E3E8 8000D7E8 ACF80000 */  sw         $t8, 0x0($a3)
    /* E3EC 8000D7EC ACEE0004 */  sw         $t6, 0x4($a3)
    /* E3F0 8000D7F0 3C0F8009 */  lui        $t7, %hi(D_80092A90)
    /* E3F4 8000D7F4 8DEF2A90 */  lw         $t7, %lo(D_80092A90)($t7)
    /* E3F8 8000D7F8 24190001 */  addiu      $t9, $zero, 0x1
    /* E3FC 8000D7FC A1F90028 */  sb         $t9, 0x28($t7)
  .L8000D800:
    /* E400 8000D800 3C01437F */  lui        $at, (0x437F0000 >> 16)
    /* E404 8000D804 44818000 */  mtc1       $at, $f16
    /* E408 8000D808 C64A0020 */  lwc1       $f10, 0x20($s2)
    /* E40C 8000D80C 3C0E800A */  lui        $t6, %hi(D_800A7D40)
    /* E410 8000D810 8DCE7D40 */  lw         $t6, %lo(D_800A7D40)($t6)
    /* E414 8000D814 46105482 */  mul.s      $f18, $f10, $f16
    /* E418 8000D818 4600910D */  trunc.w.s  $f4, $f18
    /* E41C 8000D81C 44032000 */  mfc1       $v1, $f4
    /* E420 8000D820 51C00005 */  beql       $t6, $zero, .L8000D838
    /* E424 8000D824 91A50000 */   lbu       $a1, 0x0($t5)
    /* E428 8000D828 51200003 */  beql       $t1, $zero, .L8000D838
    /* E42C 8000D82C 91A50000 */   lbu       $a1, 0x0($t5)
    /* E430 8000D830 2529FFFF */  addiu      $t1, $t1, -0x1
    /* E434 8000D834 91A50000 */  lbu        $a1, 0x0($t5)
  .L8000D838:
    /* E438 8000D838 0009CA00 */  sll        $t9, $t1, 8
    /* E43C 8000D83C 02198021 */  addu       $s0, $s0, $t9
    /* E440 8000D840 10A00009 */  beqz       $a1, .L8000D868
    /* E444 8000D844 02038021 */   addu      $s0, $s0, $v1
    /* E448 8000D848 52E50008 */  beql       $s7, $a1, .L8000D86C
    /* E44C 8000D84C 864E0024 */   lh        $t6, 0x24($s2)
    /* E450 8000D850 864F000A */  lh         $t7, 0xA($s2)
    /* E454 8000D854 01F4082A */  slt        $at, $t7, $s4
    /* E458 8000D858 5020FF44 */  beql       $at, $zero, .L8000D56C
    /* E45C 8000D85C 30A300FF */   andi      $v1, $a1, 0xFF
    /* E460 8000D860 AFAC00BC */  sw         $t4, 0xBC($sp)
    /* E464 8000D864 AFAB00C0 */  sw         $t3, 0xC0($sp)
  .L8000D868:
    /* E468 8000D868 864E0024 */  lh         $t6, 0x24($s2)
  .L8000D86C:
    /* E46C 8000D86C 864F0026 */  lh         $t7, 0x26($s2)
    /* E470 8000D870 0010C203 */  sra        $t8, $s0, 8
    /* E474 8000D874 030EC823 */  subu       $t9, $t8, $t6
    /* E478 8000D878 028FC023 */  subu       $t8, $s4, $t7
    /* E47C 8000D87C A6590000 */  sh         $t9, 0x0($s2)
    /* E480 8000D880 A6580002 */  sh         $t8, 0x2($s2)
    /* E484 8000D884 3C0E800A */  lui        $t6, %hi(D_800A7D38)
    /* E488 8000D888 8DCE7D38 */  lw         $t6, %lo(D_800A7D38)($t6)
    /* E48C 8000D88C 524E0004 */  beql       $s2, $t6, .L8000D8A0
    /* E490 8000D890 8FBF0044 */   lw        $ra, 0x44($sp)
    /* E494 8000D894 0C000924 */  jal        camSetScissor
    /* E498 8000D898 02602025 */   or        $a0, $s3, $zero
  .L8000D89C:
    /* E49C 8000D89C 8FBF0044 */  lw         $ra, 0x44($sp)
  .L8000D8A0:
    /* E4A0 8000D8A0 8FB00024 */  lw         $s0, 0x24($sp)
    /* E4A4 8000D8A4 8FB10028 */  lw         $s1, 0x28($sp)
    /* E4A8 8000D8A8 8FB2002C */  lw         $s2, 0x2C($sp)
    /* E4AC 8000D8AC 8FB30030 */  lw         $s3, 0x30($sp)
    /* E4B0 8000D8B0 8FB40034 */  lw         $s4, 0x34($sp)
    /* E4B4 8000D8B4 8FB50038 */  lw         $s5, 0x38($sp)
    /* E4B8 8000D8B8 8FB6003C */  lw         $s6, 0x3C($sp)
    /* E4BC 8000D8BC 8FB70040 */  lw         $s7, 0x40($sp)
    /* E4C0 8000D8C0 03E00008 */  jr         $ra
    /* E4C4 8000D8C4 27BD00E0 */   addiu     $sp, $sp, 0xE0
endlabel fontDrawString

/* Width of a string in a window's font. */
glabel fontGetTextWidth
    /* E4C8 8000D8C8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* E4CC 8000D8CC 3C03800A */  lui        $v1, %hi(D_800A7D38)
    /* E4D0 8000D8D0 24637D38 */  addiu      $v1, $v1, %lo(D_800A7D38)
    /* E4D4 8000D8D4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* E4D8 8000D8D8 AFA40018 */  sw         $a0, 0x18($sp)
    /* E4DC 8000D8DC 8FA20018 */  lw         $v0, 0x18($sp)
    /* E4E0 8000D8E0 8C6F0000 */  lw         $t7, 0x0($v1)
    /* E4E4 8000D8E4 44802000 */  mtc1       $zero, $f4
    /* E4E8 8000D8E8 00027080 */  sll        $t6, $v0, 2
    /* E4EC 8000D8EC 01C27023 */  subu       $t6, $t6, $v0
    /* E4F0 8000D8F0 000E7080 */  sll        $t6, $t6, 2
    /* E4F4 8000D8F4 01C27023 */  subu       $t6, $t6, $v0
    /* E4F8 8000D8F8 000E7080 */  sll        $t6, $t6, 2
    /* E4FC 8000D8FC 01EEC021 */  addu       $t8, $t7, $t6
    /* E500 8000D900 E7040020 */  swc1       $f4, 0x20($t8)
    /* E504 8000D904 8C790000 */  lw         $t9, 0x0($v1)
    /* E508 8000D908 0C003648 */  jal        fontMeasureText
    /* E50C 8000D90C 01D92021 */   addu      $a0, $t6, $t9
    /* E510 8000D910 8FBF0014 */  lw         $ra, 0x14($sp)
    /* E514 8000D914 27BD0018 */  addiu      $sp, $sp, 0x18
    /* E518 8000D918 03E00008 */  jr         $ra
    /* E51C 8000D91C 00000000 */   nop
endlabel fontGetTextWidth

/* Adds up the character widths of a string. */
glabel fontMeasureText
    /* E520 8000D920 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* E524 8000D924 AFB00004 */  sw         $s0, 0x4($sp)
    /* E528 8000D928 14A00003 */  bnez       $a1, .L8000D938
    /* E52C 8000D92C 00001025 */   or        $v0, $zero, $zero
    /* E530 8000D930 10000059 */  b          .L8000DA98
    /* E534 8000D934 00001025 */   or        $v0, $zero, $zero
  .L8000D938:
    /* E538 8000D938 04E10004 */  bgez       $a3, .L8000D94C
    /* E53C 8000D93C 3C18800A */   lui       $t8, %hi(D_800A7D34)
    /* E540 8000D940 3C0E800A */  lui        $t6, %hi(D_800A7D38)
    /* E544 8000D944 8DCE7D38 */  lw         $t6, %lo(D_800A7D38)($t6)
    /* E548 8000D948 91C7001D */  lbu        $a3, 0x1D($t6)
  .L8000D94C:
    /* E54C 8000D94C 000778C0 */  sll        $t7, $a3, 3
    /* E550 8000D950 01E77821 */  addu       $t7, $t7, $a3
    /* E554 8000D954 90B90000 */  lbu        $t9, 0x0($a1)
    /* E558 8000D958 000F7880 */  sll        $t7, $t7, 2
    /* E55C 8000D95C 8F187D34 */  lw         $t8, %lo(D_800A7D34)($t8)
    /* E560 8000D960 01E77823 */  subu       $t7, $t7, $a3
    /* E564 8000D964 000F7980 */  sll        $t7, $t7, 6
    /* E568 8000D968 00C04025 */  or         $t0, $a2, $zero
    /* E56C 8000D96C 1320003D */  beqz       $t9, .L8000DA64
    /* E570 8000D970 01F81821 */   addu      $v1, $t7, $t8
    /* E574 8000D974 240D00FF */  addiu      $t5, $zero, 0xFF
    /* E578 8000D978 332E00FF */  andi       $t6, $t9, 0xFF
    /* E57C 8000D97C 11AE0039 */  beq        $t5, $t6, .L8000DA64
    /* E580 8000D980 00A03821 */   addu      $a3, $a1, $zero
    /* E584 8000D984 3C0C800A */  lui        $t4, %hi(D_800A7D40)
    /* E588 8000D988 8D8C7D40 */  lw         $t4, %lo(D_800A7D40)($t4)
    /* E58C 8000D98C 332A00FF */  andi       $t2, $t9, 0xFF
    /* E590 8000D990 24100009 */  addiu      $s0, $zero, 0x9
    /* E594 8000D994 314900FF */  andi       $t1, $t2, 0xFF
  .L8000D998:
    /* E598 8000D998 29210021 */  slti       $at, $t1, 0x21
    /* E59C 8000D99C 01002825 */  or         $a1, $t0, $zero
    /* E5A0 8000D9A0 10200016 */  beqz       $at, .L8000D9FC
    /* E5A4 8000D9A4 01205825 */   or        $t3, $t1, $zero
    /* E5A8 8000D9A8 56090012 */  bnel       $s0, $t1, .L8000D9F4
    /* E5AC 8000D9AC 94790024 */   lhu       $t9, 0x24($v1)
    /* E5B0 8000D9B0 94690026 */  lhu        $t1, 0x26($v1)
    /* E5B4 8000D9B4 0109001A */  div        $zero, $t0, $t1
    /* E5B8 8000D9B8 0000C010 */  mfhi       $t8
    /* E5BC 8000D9BC 01097821 */  addu       $t7, $t0, $t1
    /* E5C0 8000D9C0 15200002 */  bnez       $t1, .L8000D9CC
    /* E5C4 8000D9C4 00000000 */   nop
    /* E5C8 8000D9C8 0007000D */  break      7
  .L8000D9CC:
    /* E5CC 8000D9CC 2401FFFF */  addiu      $at, $zero, -0x1
    /* E5D0 8000D9D0 15210004 */  bne        $t1, $at, .L8000D9E4
    /* E5D4 8000D9D4 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* E5D8 8000D9D8 15010002 */  bne        $t0, $at, .L8000D9E4
    /* E5DC 8000D9DC 00000000 */   nop
    /* E5E0 8000D9E0 0006000D */  break      6
  .L8000D9E4:
    /* E5E4 8000D9E4 01F84023 */  subu       $t0, $t7, $t8
    /* E5E8 8000D9E8 10000013 */  b          .L8000DA38
    /* E5EC 8000D9EC 00000000 */   nop
    /* E5F0 8000D9F0 94790024 */  lhu        $t9, 0x24($v1)
  .L8000D9F4:
    /* E5F4 8000D9F4 10000010 */  b          .L8000DA38
    /* E5F8 8000D9F8 01194021 */   addu      $t0, $t0, $t9
  .L8000D9FC:
    /* E5FC 8000D9FC 2569FFE0 */  addiu      $t1, $t3, -0x20
    /* E600 8000DA00 312E00FF */  andi       $t6, $t1, 0xFF
    /* E604 8000DA04 000E78C0 */  sll        $t7, $t6, 3
    /* E608 8000DA08 006F5021 */  addu       $t2, $v1, $t7
    /* E60C 8000DA0C 915801C0 */  lbu        $t8, 0x1C0($t2)
    /* E610 8000DA10 24420001 */  addiu      $v0, $v0, 0x1
    /* E614 8000DA14 11B80008 */  beq        $t5, $t8, .L8000DA38
    /* E618 8000DA18 00000000 */   nop
    /* E61C 8000DA1C 94690020 */  lhu        $t1, 0x20($v1)
    /* E620 8000DA20 55200005 */  bnel       $t1, $zero, .L8000DA38
    /* E624 8000DA24 01094021 */   addu      $t0, $t0, $t1
    /* E628 8000DA28 915901C1 */  lbu        $t9, 0x1C1($t2)
    /* E62C 8000DA2C 10000002 */  b          .L8000DA38
    /* E630 8000DA30 01194021 */   addu      $t0, $t0, $t9
    /* E634 8000DA34 01094021 */  addu       $t0, $t0, $t1
  .L8000DA38:
    /* E638 8000DA38 51800005 */  beql       $t4, $zero, .L8000DA50
    /* E63C 8000DA3C 90EA0001 */   lbu       $t2, 0x1($a3)
    /* E640 8000DA40 51050003 */  beql       $t0, $a1, .L8000DA50
    /* E644 8000DA44 90EA0001 */   lbu       $t2, 0x1($a3)
    /* E648 8000DA48 2508FFFF */  addiu      $t0, $t0, -0x1
    /* E64C 8000DA4C 90EA0001 */  lbu        $t2, 0x1($a3)
  .L8000DA50:
    /* E650 8000DA50 24E70001 */  addiu      $a3, $a3, 0x1
    /* E654 8000DA54 11400003 */  beqz       $t2, .L8000DA64
    /* E658 8000DA58 00000000 */   nop
    /* E65C 8000DA5C 55AAFFCE */  bnel       $t5, $t2, .L8000D998
    /* E660 8000DA60 314900FF */   andi      $t1, $t2, 0xFF
  .L8000DA64:
    /* E664 8000DA64 5040000C */  beql       $v0, $zero, .L8000DA98
    /* E668 8000DA68 01061023 */   subu      $v0, $t0, $a2
    /* E66C 8000DA6C 44823000 */  mtc1       $v0, $f6
    /* E670 8000DA70 C4840020 */  lwc1       $f4, 0x20($a0)
    /* E674 8000DA74 44888000 */  mtc1       $t0, $f16
    /* E678 8000DA78 46803220 */  cvt.s.w    $f8, $f6
    /* E67C 8000DA7C 468084A0 */  cvt.s.w    $f18, $f16
    /* E680 8000DA80 46082282 */  mul.s      $f10, $f4, $f8
    /* E684 8000DA84 460A9180 */  add.s      $f6, $f18, $f10
    /* E688 8000DA88 4600310D */  trunc.w.s  $f4, $f6
    /* E68C 8000DA8C 44082000 */  mfc1       $t0, $f4
    /* E690 8000DA90 00000000 */  nop
    /* E694 8000DA94 01061023 */  subu       $v0, $t0, $a2
  .L8000DA98:
    /* E698 8000DA98 8FB00004 */  lw         $s0, 0x4($sp)
    /* E69C 8000DA9C 03E00008 */  jr         $ra
    /* E6A0 8000DAA0 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel fontMeasureText

/* DKR 77% (set_current_dialogue_box_coords). */
glabel fontSetWindowCoords
    /* E6A4 8000DAA4 18800028 */  blez       $a0, .L8000DB48
    /* E6A8 8000DAA8 28810008 */   slti      $at, $a0, 0x8
    /* E6AC 8000DAAC 10200026 */  beqz       $at, .L8000DB48
    /* E6B0 8000DAB0 00047080 */   sll       $t6, $a0, 2
    /* E6B4 8000DAB4 01C47023 */  subu       $t6, $t6, $a0
    /* E6B8 8000DAB8 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* E6BC 8000DABC 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* E6C0 8000DAC0 000E7080 */  sll        $t6, $t6, 2
    /* E6C4 8000DAC4 01C47023 */  subu       $t6, $t6, $a0
    /* E6C8 8000DAC8 000E7080 */  sll        $t6, $t6, 2
    /* E6CC 8000DACC 00A7082A */  slt        $at, $a1, $a3
    /* E6D0 8000DAD0 01CF1021 */  addu       $v0, $t6, $t7
    /* E6D4 8000DAD4 A4400000 */  sh         $zero, 0x0($v0)
    /* E6D8 8000DAD8 10200004 */  beqz       $at, .L8000DAEC
    /* E6DC 8000DADC A4400002 */   sh        $zero, 0x2($v0)
    /* E6E0 8000DAE0 A4450004 */  sh         $a1, 0x4($v0)
    /* E6E4 8000DAE4 10000003 */  b          .L8000DAF4
    /* E6E8 8000DAE8 A4470008 */   sh        $a3, 0x8($v0)
  .L8000DAEC:
    /* E6EC 8000DAEC A4450008 */  sh         $a1, 0x8($v0)
    /* E6F0 8000DAF0 A4470004 */  sh         $a3, 0x4($v0)
  .L8000DAF4:
    /* E6F4 8000DAF4 8FA30010 */  lw         $v1, 0x10($sp)
    /* E6F8 8000DAF8 44802000 */  mtc1       $zero, $f4
    /* E6FC 8000DAFC 00C3082A */  slt        $at, $a2, $v1
    /* E700 8000DB00 50200005 */  beql       $at, $zero, .L8000DB18
    /* E704 8000DB04 A446000A */   sh        $a2, 0xA($v0)
    /* E708 8000DB08 A4460006 */  sh         $a2, 0x6($v0)
    /* E70C 8000DB0C 10000003 */  b          .L8000DB1C
    /* E710 8000DB10 A443000A */   sh        $v1, 0xA($v0)
    /* E714 8000DB14 A446000A */  sh         $a2, 0xA($v0)
  .L8000DB18:
    /* E718 8000DB18 A4430006 */  sh         $v1, 0x6($v0)
  .L8000DB1C:
    /* E71C 8000DB1C 84580008 */  lh         $t8, 0x8($v0)
    /* E720 8000DB20 84590004 */  lh         $t9, 0x4($v0)
    /* E724 8000DB24 844A000A */  lh         $t2, 0xA($v0)
    /* E728 8000DB28 844B0006 */  lh         $t3, 0x6($v0)
    /* E72C 8000DB2C 03194023 */  subu       $t0, $t8, $t9
    /* E730 8000DB30 25090001 */  addiu      $t1, $t0, 0x1
    /* E734 8000DB34 014B6023 */  subu       $t4, $t2, $t3
    /* E738 8000DB38 258D0001 */  addiu      $t5, $t4, 0x1
    /* E73C 8000DB3C A449000C */  sh         $t1, 0xC($v0)
    /* E740 8000DB40 A44D000E */  sh         $t5, 0xE($v0)
    /* E744 8000DB44 E4440020 */  swc1       $f4, 0x20($v0)
  .L8000DB48:
    /* E748 8000DB48 03E00008 */  jr         $ra
    /* E74C 8000DB4C 00000000 */   nop
endlabel fontSetWindowCoords

/* Sets the font of a text window. */
glabel fontSetWindowFont
    /* E750 8000DB50 0480001C */  bltz       $a0, .L8000DBC4
    /* E754 8000DB54 28810008 */   slti      $at, $a0, 0x8
    /* E758 8000DB58 1020001A */  beqz       $at, .L8000DBC4
    /* E75C 8000DB5C 00047080 */   sll       $t6, $a0, 2
    /* E760 8000DB60 3C18800A */  lui        $t8, %hi(D_800A7D30)
    /* E764 8000DB64 8F187D30 */  lw         $t8, %lo(D_800A7D30)($t8)
    /* E768 8000DB68 01C47023 */  subu       $t6, $t6, $a0
    /* E76C 8000DB6C 000E7080 */  sll        $t6, $t6, 2
    /* E770 8000DB70 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* E774 8000DB74 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* E778 8000DB78 01C47023 */  subu       $t6, $t6, $a0
    /* E77C 8000DB7C 000E7080 */  sll        $t6, $t6, 2
    /* E780 8000DB80 00B8082A */  slt        $at, $a1, $t8
    /* E784 8000DB84 1020000F */  beqz       $at, .L8000DBC4
    /* E788 8000DB88 01CF1021 */   addu      $v0, $t6, $t7
    /* E78C 8000DB8C 000540C0 */  sll        $t0, $a1, 3
    /* E790 8000DB90 A045001D */  sb         $a1, 0x1D($v0)
    /* E794 8000DB94 01054021 */  addu       $t0, $t0, $a1
    /* E798 8000DB98 3C19800A */  lui        $t9, %hi(D_800A7D34)
    /* E79C 8000DB9C 8F397D34 */  lw         $t9, %lo(D_800A7D34)($t9)
    /* E7A0 8000DBA0 00084080 */  sll        $t0, $t0, 2
    /* E7A4 8000DBA4 01054023 */  subu       $t0, $t0, $a1
    /* E7A8 8000DBA8 00084180 */  sll        $t0, $t0, 6
    /* E7AC 8000DBAC 03284821 */  addu       $t1, $t9, $t0
    /* E7B0 8000DBB0 912A0028 */  lbu        $t2, 0x28($t1)
    /* E7B4 8000DBB4 15400003 */  bnez       $t2, .L8000DBC4
    /* E7B8 8000DBB8 00000000 */   nop
    /* E7BC 8000DBBC 03E00008 */  jr         $ra
    /* E7C0 8000DBC0 00000000 */   nop
  .L8000DBC4:
    /* E7C4 8000DBC4 03E00008 */  jr         $ra
    /* E7C8 8000DBC8 00000000 */   nop
endlabel fontSetWindowFont

/* extra space between letters of a text window (+0x20); used by the credits */
glabel fontSetWindowSpacing
    /* E7CC 8000DBCC 44856000 */  mtc1       $a1, $f12
    /* E7D0 8000DBD0 28810008 */  slti       $at, $a0, 0x8
    /* E7D4 8000DBD4 0480000B */  bltz       $a0, .L8000DC04
    /* E7D8 8000DBD8 00000000 */   nop
    /* E7DC 8000DBDC 10200009 */  beqz       $at, .L8000DC04
    /* E7E0 8000DBE0 00047080 */   sll       $t6, $a0, 2
    /* E7E4 8000DBE4 01C47023 */  subu       $t6, $t6, $a0
    /* E7E8 8000DBE8 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* E7EC 8000DBEC 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* E7F0 8000DBF0 000E7080 */  sll        $t6, $t6, 2
    /* E7F4 8000DBF4 01C47023 */  subu       $t6, $t6, $a0
    /* E7F8 8000DBF8 000E7080 */  sll        $t6, $t6, 2
    /* E7FC 8000DBFC 01CF1021 */  addu       $v0, $t6, $t7
    /* E800 8000DC00 E44C0020 */  swc1       $f12, 0x20($v0)
  .L8000DC04:
    /* E804 8000DC04 03E00008 */  jr         $ra
    /* E808 8000DC08 00000000 */   nop
endlabel fontSetWindowSpacing

/* Colour of the box behind a text window. */
glabel fontSetWindowBoxColour
    /* E80C 8000DC0C 1880000F */  blez       $a0, .L8000DC4C
    /* E810 8000DC10 28810008 */   slti      $at, $a0, 0x8
    /* E814 8000DC14 1020000D */  beqz       $at, .L8000DC4C
    /* E818 8000DC18 00047080 */   sll       $t6, $a0, 2
    /* E81C 8000DC1C 01C47023 */  subu       $t6, $t6, $a0
    /* E820 8000DC20 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* E824 8000DC24 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* E828 8000DC28 000E7080 */  sll        $t6, $t6, 2
    /* E82C 8000DC2C 01C47023 */  subu       $t6, $t6, $a0
    /* E830 8000DC30 000E7080 */  sll        $t6, $t6, 2
    /* E834 8000DC34 01CF1021 */  addu       $v0, $t6, $t7
    /* E838 8000DC38 A0450010 */  sb         $a1, 0x10($v0)
    /* E83C 8000DC3C A0460011 */  sb         $a2, 0x11($v0)
    /* E840 8000DC40 A0470012 */  sb         $a3, 0x12($v0)
    /* E844 8000DC44 8FB80010 */  lw         $t8, 0x10($sp)
    /* E848 8000DC48 A0580013 */  sb         $t8, 0x13($v0)
  .L8000DC4C:
    /* E84C 8000DC4C 03E00008 */  jr         $ra
    /* E850 8000DC50 00000000 */   nop
endlabel fontSetWindowBoxColour

/* DKR 79%. */
glabel fontSetWindowTextColour
    /* E854 8000DC54 18800011 */  blez       $a0, .L8000DC9C
    /* E858 8000DC58 28810008 */   slti      $at, $a0, 0x8
    /* E85C 8000DC5C 1020000F */  beqz       $at, .L8000DC9C
    /* E860 8000DC60 00047080 */   sll       $t6, $a0, 2
    /* E864 8000DC64 01C47023 */  subu       $t6, $t6, $a0
    /* E868 8000DC68 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* E86C 8000DC6C 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* E870 8000DC70 000E7080 */  sll        $t6, $t6, 2
    /* E874 8000DC74 01C47023 */  subu       $t6, $t6, $a0
    /* E878 8000DC78 000E7080 */  sll        $t6, $t6, 2
    /* E87C 8000DC7C 01CF1021 */  addu       $v0, $t6, $t7
    /* E880 8000DC80 A0450014 */  sb         $a1, 0x14($v0)
    /* E884 8000DC84 A0460015 */  sb         $a2, 0x15($v0)
    /* E888 8000DC88 A0470016 */  sb         $a3, 0x16($v0)
    /* E88C 8000DC8C 8FB80010 */  lw         $t8, 0x10($sp)
    /* E890 8000DC90 A0580017 */  sb         $t8, 0x17($v0)
    /* E894 8000DC94 8FB90014 */  lw         $t9, 0x14($sp)
    /* E898 8000DC98 A059001C */  sb         $t9, 0x1C($v0)
  .L8000DC9C:
    /* E89C 8000DC9C 03E00008 */  jr         $ra
    /* E8A0 8000DCA0 00000000 */   nop
endlabel fontSetWindowTextColour

/* Colour of the bar drawn behind each line of text. */
glabel fontSetWindowLineColour
    /* E8A4 8000DCA4 1880000F */  blez       $a0, .L8000DCE4
    /* E8A8 8000DCA8 28810008 */   slti      $at, $a0, 0x8
    /* E8AC 8000DCAC 1020000D */  beqz       $at, .L8000DCE4
    /* E8B0 8000DCB0 00047080 */   sll       $t6, $a0, 2
    /* E8B4 8000DCB4 01C47023 */  subu       $t6, $t6, $a0
    /* E8B8 8000DCB8 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* E8BC 8000DCBC 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* E8C0 8000DCC0 000E7080 */  sll        $t6, $t6, 2
    /* E8C4 8000DCC4 01C47023 */  subu       $t6, $t6, $a0
    /* E8C8 8000DCC8 000E7080 */  sll        $t6, $t6, 2
    /* E8CC 8000DCCC 01CF1021 */  addu       $v0, $t6, $t7
    /* E8D0 8000DCD0 A0450018 */  sb         $a1, 0x18($v0)
    /* E8D4 8000DCD4 A0460019 */  sb         $a2, 0x19($v0)
    /* E8D8 8000DCD8 A047001A */  sb         $a3, 0x1A($v0)
    /* E8DC 8000DCDC 8FB80010 */  lw         $t8, 0x10($sp)
    /* E8E0 8000DCE0 A058001B */  sb         $t8, 0x1B($v0)
  .L8000DCE4:
    /* E8E4 8000DCE4 03E00008 */  jr         $ra
    /* E8E8 8000DCE8 00000000 */   nop
endlabel fontSetWindowLineColour

/* Adds to the scroll offset of a window. */
glabel fontScrollWindow
    /* E8EC 8000DCEC 18800010 */  blez       $a0, .L8000DD30
    /* E8F0 8000DCF0 28810008 */   slti      $at, $a0, 0x8
    /* E8F4 8000DCF4 1020000E */  beqz       $at, .L8000DD30
    /* E8F8 8000DCF8 00047080 */   sll       $t6, $a0, 2
    /* E8FC 8000DCFC 01C47023 */  subu       $t6, $t6, $a0
    /* E900 8000DD00 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* E904 8000DD04 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* E908 8000DD08 000E7080 */  sll        $t6, $t6, 2
    /* E90C 8000DD0C 01C47023 */  subu       $t6, $t6, $a0
    /* E910 8000DD10 000E7080 */  sll        $t6, $t6, 2
    /* E914 8000DD14 01CF1021 */  addu       $v0, $t6, $t7
    /* E918 8000DD18 84580024 */  lh         $t8, 0x24($v0)
    /* E91C 8000DD1C 84480026 */  lh         $t0, 0x26($v0)
    /* E920 8000DD20 0305C821 */  addu       $t9, $t8, $a1
    /* E924 8000DD24 01064821 */  addu       $t1, $t0, $a2
    /* E928 8000DD28 A4590024 */  sh         $t9, 0x24($v0)
    /* E92C 8000DD2C A4490026 */  sh         $t1, 0x26($v0)
  .L8000DD30:
    /* E930 8000DD30 03E00008 */  jr         $ra
    /* E934 8000DD34 00000000 */   nop
endlabel fontScrollWindow

/* Sets the scroll offset of a window to 0. */
glabel fontResetWindowScroll
    /* E938 8000DD38 1880000C */  blez       $a0, .L8000DD6C
    /* E93C 8000DD3C 28810008 */   slti      $at, $a0, 0x8
    /* E940 8000DD40 1020000A */  beqz       $at, .L8000DD6C
    /* E944 8000DD44 00047080 */   sll       $t6, $a0, 2
    /* E948 8000DD48 01C47023 */  subu       $t6, $t6, $a0
    /* E94C 8000DD4C 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* E950 8000DD50 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* E954 8000DD54 000E7080 */  sll        $t6, $t6, 2
    /* E958 8000DD58 01C47023 */  subu       $t6, $t6, $a0
    /* E95C 8000DD5C 000E7080 */  sll        $t6, $t6, 2
    /* E960 8000DD60 01CF1021 */  addu       $v0, $t6, $t7
    /* E964 8000DD64 A4400024 */  sh         $zero, 0x24($v0)
    /* E968 8000DD68 A4400026 */  sh         $zero, 0x26($v0)
  .L8000DD6C:
    /* E96C 8000DD6C 03E00008 */  jr         $ra
    /* E970 8000DD70 00000000 */   nop
endlabel fontResetWindowScroll

/* Draws a string and starts a new line at the edge of the window. */
glabel fontDrawStringWrapped
    /* E974 8000DD74 27BDFEB0 */  addiu      $sp, $sp, -0x150
    /* E978 8000DD78 AFBF004C */  sw         $ra, 0x4C($sp)
    /* E97C 8000DD7C AFBE0048 */  sw         $fp, 0x48($sp)
    /* E980 8000DD80 AFB70044 */  sw         $s7, 0x44($sp)
    /* E984 8000DD84 AFB60040 */  sw         $s6, 0x40($sp)
    /* E988 8000DD88 AFB5003C */  sw         $s5, 0x3C($sp)
    /* E98C 8000DD8C AFB40038 */  sw         $s4, 0x38($sp)
    /* E990 8000DD90 AFB30034 */  sw         $s3, 0x34($sp)
    /* E994 8000DD94 AFB20030 */  sw         $s2, 0x30($sp)
    /* E998 8000DD98 AFB1002C */  sw         $s1, 0x2C($sp)
    /* E99C 8000DD9C AFB00028 */  sw         $s0, 0x28($sp)
    /* E9A0 8000DDA0 AFA60158 */  sw         $a2, 0x158($sp)
    /* E9A4 8000DDA4 AFA7015C */  sw         $a3, 0x15C($sp)
    /* E9A8 8000DDA8 8FAF0158 */  lw         $t7, 0x158($sp)
    /* E9AC 8000DDAC 240E00FF */  addiu      $t6, $zero, 0xFF
    /* E9B0 8000DDB0 A3AE008A */  sb         $t6, 0x8A($sp)
    /* E9B4 8000DDB4 51E00190 */  beql       $t7, $zero, .L8000E3F8
    /* E9B8 8000DDB8 8FBF004C */   lw        $ra, 0x4C($sp)
    /* E9BC 8000DDBC 90A3001D */  lbu        $v1, 0x1D($a1)
    /* E9C0 8000DDC0 240100FF */  addiu      $at, $zero, 0xFF
    /* E9C4 8000DDC4 3C19800A */  lui        $t9, %hi(D_800A7D34)
    /* E9C8 8000DDC8 1061018A */  beq        $v1, $at, .L8000E3F4
    /* E9CC 8000DDCC 0003C0C0 */   sll       $t8, $v1, 3
    /* E9D0 8000DDD0 0303C021 */  addu       $t8, $t8, $v1
    /* E9D4 8000DDD4 8F397D34 */  lw         $t9, %lo(D_800A7D34)($t9)
    /* E9D8 8000DDD8 0018C080 */  sll        $t8, $t8, 2
    /* E9DC 8000DDDC 0303C023 */  subu       $t8, $t8, $v1
    /* E9E0 8000DDE0 0018C180 */  sll        $t8, $t8, 6
    /* E9E4 8000DDE4 84B70000 */  lh         $s7, 0x0($a1)
    /* E9E8 8000DDE8 84BE0002 */  lh         $fp, 0x2($a1)
    /* E9EC 8000DDEC 0319A021 */  addu       $s4, $t8, $t9
    /* E9F0 8000DDF0 8C820000 */  lw         $v0, 0x0($a0)
    /* E9F4 8000DDF4 3C0F0020 */  lui        $t7, (0x200004 >> 16)
    /* E9F8 8000DDF8 35EF0004 */  ori        $t7, $t7, (0x200004 & 0xFFFF)
    /* E9FC 8000DDFC 3C0ED900 */  lui        $t6, (0xD9000000 >> 16)
    /* EA00 8000DE00 AC4E0000 */  sw         $t6, 0x0($v0)
    /* EA04 8000DE04 AC4F0004 */  sw         $t7, 0x4($v0)
    /* EA08 8000DE08 AFA40150 */  sw         $a0, 0x150($sp)
    /* EA0C 8000DE0C 0C010484 */  jal        dlSetGeometryMode
    /* EA10 8000DE10 AFA50154 */   sw        $a1, 0x154($sp)
    /* EA14 8000DE14 3C18800A */  lui        $t8, %hi(D_800A7D38)
    /* EA18 8000DE18 8FAD0154 */  lw         $t5, 0x154($sp)
    /* EA1C 8000DE1C 8F187D38 */  lw         $t8, %lo(D_800A7D38)($t8)
    /* EA20 8000DE20 8FBF0158 */  lw         $ra, 0x158($sp)
    /* EA24 8000DE24 240700FF */  addiu      $a3, $zero, 0xFF
    /* EA28 8000DE28 51B80042 */  beql       $t5, $t8, .L8000DF34
    /* EA2C 8000DE2C 91B9001C */   lbu       $t9, 0x1C($t5)
    /* EA30 8000DE30 85A4000A */  lh         $a0, 0xA($t5)
    /* EA34 8000DE34 85A50006 */  lh         $a1, 0x6($t5)
    /* EA38 8000DE38 3C014080 */  lui        $at, (0x40800000 >> 16)
    /* EA3C 8000DE3C 44810000 */  mtc1       $at, $f0
    /* EA40 8000DE40 0085C823 */  subu       $t9, $a0, $a1
    /* EA44 8000DE44 272E0001 */  addiu      $t6, $t9, 0x1
    /* EA48 8000DE48 448E2000 */  mtc1       $t6, $f4
    /* EA4C 8000DE4C 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* EA50 8000DE50 44814000 */  mtc1       $at, $f8
    /* EA54 8000DE54 468021A0 */  cvt.s.w    $f6, $f4
    /* EA58 8000DE58 C7B0015C */  lwc1       $f16, 0x15C($sp)
    /* EA5C 8000DE5C 00A43021 */  addu       $a2, $a1, $a0
    /* EA60 8000DE60 0006C043 */  sra        $t8, $a2, 1
    /* EA64 8000DE64 8FB00150 */  lw         $s0, 0x150($sp)
    /* EA68 8000DE68 03003025 */  or         $a2, $t8, $zero
    /* EA6C 8000DE6C 46083283 */  div.s      $f10, $f6, $f8
    /* EA70 8000DE70 46105482 */  mul.s      $f18, $f10, $f16
    /* EA74 8000DE74 4600910D */  trunc.w.s  $f4, $f18
    /* EA78 8000DE78 44032000 */  mfc1       $v1, $f4
    /* EA7C 8000DE7C 00000000 */  nop
    /* EA80 8000DE80 8E020000 */  lw         $v0, 0x0($s0)
    /* EA84 8000DE84 3C01ED00 */  lui        $at, (0xED000000 >> 16)
    /* EA88 8000DE88 24590008 */  addiu      $t9, $v0, 0x8
    /* EA8C 8000DE8C AE190000 */  sw         $t9, 0x0($s0)
    /* EA90 8000DE90 85AE0004 */  lh         $t6, 0x4($t5)
    /* EA94 8000DE94 448E3000 */  mtc1       $t6, $f6
    /* EA98 8000DE98 00000000 */  nop
    /* EA9C 8000DE9C 46803220 */  cvt.s.w    $f8, $f6
    /* EAA0 8000DEA0 46004282 */  mul.s      $f10, $f8, $f0
    /* EAA4 8000DEA4 4600540D */  trunc.w.s  $f16, $f10
    /* EAA8 8000DEA8 44188000 */  mfc1       $t8, $f16
    /* EAAC 8000DEAC 00000000 */  nop
    /* EAB0 8000DEB0 33190FFF */  andi       $t9, $t8, 0xFFF
    /* EAB4 8000DEB4 00C3C023 */  subu       $t8, $a2, $v1
    /* EAB8 8000DEB8 44989000 */  mtc1       $t8, $f18
    /* EABC 8000DEBC 00197300 */  sll        $t6, $t9, 12
    /* EAC0 8000DEC0 01C17825 */  or         $t7, $t6, $at
    /* EAC4 8000DEC4 46809120 */  cvt.s.w    $f4, $f18
    /* EAC8 8000DEC8 46002182 */  mul.s      $f6, $f4, $f0
    /* EACC 8000DECC 4600320D */  trunc.w.s  $f8, $f6
    /* EAD0 8000DED0 440E4000 */  mfc1       $t6, $f8
    /* EAD4 8000DED4 00000000 */  nop
    /* EAD8 8000DED8 31D80FFF */  andi       $t8, $t6, 0xFFF
    /* EADC 8000DEDC 01F8C825 */  or         $t9, $t7, $t8
    /* EAE0 8000DEE0 AC590000 */  sw         $t9, 0x0($v0)
    /* EAE4 8000DEE4 85AE0008 */  lh         $t6, 0x8($t5)
    /* EAE8 8000DEE8 00C37821 */  addu       $t7, $a2, $v1
    /* EAEC 8000DEEC 448F3000 */  mtc1       $t7, $f6
    /* EAF0 8000DEF0 448E5000 */  mtc1       $t6, $f10
    /* EAF4 8000DEF4 46803220 */  cvt.s.w    $f8, $f6
    /* EAF8 8000DEF8 46805420 */  cvt.s.w    $f16, $f10
    /* EAFC 8000DEFC 46008482 */  mul.s      $f18, $f16, $f0
    /* EB00 8000DF00 4600910D */  trunc.w.s  $f4, $f18
    /* EB04 8000DF04 46004282 */  mul.s      $f10, $f8, $f0
    /* EB08 8000DF08 44182000 */  mfc1       $t8, $f4
    /* EB0C 8000DF0C 00000000 */  nop
    /* EB10 8000DF10 33190FFF */  andi       $t9, $t8, 0xFFF
    /* EB14 8000DF14 4600540D */  trunc.w.s  $f16, $f10
    /* EB18 8000DF18 00197300 */  sll        $t6, $t9, 12
    /* EB1C 8000DF1C 44198000 */  mfc1       $t9, $f16
    /* EB20 8000DF20 00000000 */  nop
    /* EB24 8000DF24 332F0FFF */  andi       $t7, $t9, 0xFFF
    /* EB28 8000DF28 01CFC025 */  or         $t8, $t6, $t7
    /* EB2C 8000DF2C AC580004 */  sw         $t8, 0x4($v0)
    /* EB30 8000DF30 91B9001C */  lbu        $t9, 0x1C($t5)
  .L8000DF34:
    /* EB34 8000DF34 8FB00150 */  lw         $s0, 0x150($sp)
    /* EB38 8000DF38 AFBF0158 */  sw         $ra, 0x158($sp)
    /* EB3C 8000DF3C 240500FF */  addiu      $a1, $zero, 0xFF
    /* EB40 8000DF40 240600FF */  addiu      $a2, $zero, 0xFF
    /* EB44 8000DF44 AFB90010 */  sw         $t9, 0x10($sp)
    /* EB48 8000DF48 0C0104CA */  jal        dlSetPrimColour
    /* EB4C 8000DF4C 02002025 */   or        $a0, $s0, $zero
    /* EB50 8000DF50 8FAD0154 */  lw         $t5, 0x154($sp)
    /* EB54 8000DF54 8FA40150 */  lw         $a0, 0x150($sp)
    /* EB58 8000DF58 91AE0017 */  lbu        $t6, 0x17($t5)
    /* EB5C 8000DF5C 91A50014 */  lbu        $a1, 0x14($t5)
    /* EB60 8000DF60 91A60015 */  lbu        $a2, 0x15($t5)
    /* EB64 8000DF64 91A70016 */  lbu        $a3, 0x16($t5)
    /* EB68 8000DF68 0C010520 */  jal        dlSetEnvColour
    /* EB6C 8000DF6C AFAE0010 */   sw        $t6, 0x10($sp)
    /* EB70 8000DF70 8FA40150 */  lw         $a0, 0x150($sp)
    /* EB74 8000DF74 8C820000 */  lw         $v0, 0x0($a0)
    /* EB78 8000DF78 3C0FFC56 */  lui        $t7, (0xFC5616AC >> 16)
    /* EB7C 8000DF7C 3C18112C */  lui        $t8, (0x112CFE7F >> 16)
    /* EB80 8000DF80 3718FE7F */  ori        $t8, $t8, (0x112CFE7F & 0xFFFF)
    /* EB84 8000DF84 35EF16AC */  ori        $t7, $t7, (0xFC5616AC & 0xFFFF)
    /* EB88 8000DF88 AC4F0000 */  sw         $t7, 0x0($v0)
    /* EB8C 8000DF8C AC580004 */  sw         $t8, 0x4($v0)
    /* EB90 8000DF90 0C010410 */  jal        dlSetCombine
    /* EB94 8000DF94 00000000 */   nop
    /* EB98 8000DF98 8FA40150 */  lw         $a0, 0x150($sp)
    /* EB9C 8000DF9C 8C820000 */  lw         $v0, 0x0($a0)
    /* EBA0 8000DFA0 3C19EF00 */  lui        $t9, (0xEF000C00 >> 16)
    /* EBA4 8000DFA4 3C0E0050 */  lui        $t6, (0x504240 >> 16)
    /* EBA8 8000DFA8 35CE4240 */  ori        $t6, $t6, (0x504240 & 0xFFFF)
    /* EBAC 8000DFAC 37390C00 */  ori        $t9, $t9, (0xEF000C00 & 0xFFFF)
    /* EBB0 8000DFB0 AC590000 */  sw         $t9, 0x0($v0)
    /* EBB4 8000DFB4 AC4E0004 */  sw         $t6, 0x4($v0)
    /* EBB8 8000DFB8 0C010446 */  jal        dlSetOtherMode
    /* EBBC 8000DFBC 00000000 */   nop
    /* EBC0 8000DFC0 8FAD0154 */  lw         $t5, 0x154($sp)
    /* EBC4 8000DFC4 8FBF0158 */  lw         $ra, 0x158($sp)
    /* EBC8 8000DFC8 93B5008B */  lbu        $s5, 0x8B($sp)
    /* EBCC 8000DFCC 85A5000C */  lh         $a1, 0xC($t5)
  .L8000DFD0:
    /* EBD0 8000DFD0 85A40026 */  lh         $a0, 0x26($t5)
    /* EBD4 8000DFD4 85A7000E */  lh         $a3, 0xE($t5)
    /* EBD8 8000DFD8 02E5082A */  slt        $at, $s7, $a1
    /* EBDC 8000DFDC 14200007 */  bnez       $at, .L8000DFFC
    /* EBE0 8000DFE0 00001825 */   or        $v1, $zero, $zero
    /* EBE4 8000DFE4 968F0022 */  lhu        $t7, 0x22($s4)
    /* EBE8 8000DFE8 85B70000 */  lh         $s7, 0x0($t5)
    /* EBEC 8000DFEC 24030001 */  addiu      $v1, $zero, 0x1
    /* EBF0 8000DFF0 03CFF021 */  addu       $fp, $fp, $t7
    /* EBF4 8000DFF4 10000002 */  b          .L8000E000
    /* EBF8 8000DFF8 009E1021 */   addu      $v0, $a0, $fp
  .L8000DFFC:
    /* EBFC 8000DFFC 009E1021 */  addu       $v0, $a0, $fp
  .L8000E000:
    /* EC00 8000E000 0047082A */  slt        $at, $v0, $a3
    /* EC04 8000E004 14200003 */  bnez       $at, .L8000E014
    /* EC08 8000E008 00003025 */   or        $a2, $zero, $zero
    /* EC0C 8000E00C 10000002 */  b          .L8000E018
    /* EC10 8000E010 2406FFFF */   addiu     $a2, $zero, -0x1
  .L8000E014:
    /* EC14 8000E014 AFA0014C */  sw         $zero, 0x14C($sp)
  .L8000E018:
    /* EC18 8000E018 14C00042 */  bnez       $a2, .L8000E124
    /* EC1C 8000E01C 00000000 */   nop
    /* EC20 8000E020 93F50000 */  lbu        $s5, 0x0($ra)
  .L8000E024:
    /* EC24 8000E024 2AA10021 */  slti       $at, $s5, 0x21
    /* EC28 8000E028 14200003 */  bnez       $at, .L8000E038
    /* EC2C 8000E02C 02A01025 */   or        $v0, $s5, $zero
    /* EC30 8000E030 28410080 */  slti       $at, $v0, 0x80
    /* EC34 8000E034 14200038 */  bnez       $at, .L8000E118
  .L8000E038:
    /* EC38 8000E038 2C41000E */   sltiu     $at, $v0, 0xE
    /* EC3C 8000E03C 10200024 */  beqz       $at, .L8000E0D0
    /* EC40 8000E040 0002C080 */   sll       $t8, $v0, 2
    /* EC44 8000E044 3C01800A */  lui        $at, %hi(jtbl_80098FEC)
    /* EC48 8000E048 00380821 */  addu       $at, $at, $t8
    /* EC4C 8000E04C 8C388FEC */  lw         $t8, %lo(jtbl_80098FEC)($at)
    /* EC50 8000E050 03000008 */  jr         $t8
    /* EC54 8000E054 00000000 */   nop
  jlabel .L8000E058
    /* EC58 8000E058 10000021 */  b          .L8000E0E0
    /* EC5C 8000E05C 2406FFFF */   addiu     $a2, $zero, -0x1
  jlabel .L8000E060
    /* EC60 8000E060 96820026 */  lhu        $v0, 0x26($s4)
    /* EC64 8000E064 02E2001A */  div        $zero, $s7, $v0
    /* EC68 8000E068 00007010 */  mfhi       $t6
    /* EC6C 8000E06C 02E2C821 */  addu       $t9, $s7, $v0
    /* EC70 8000E070 14400002 */  bnez       $v0, .L8000E07C
    /* EC74 8000E074 00000000 */   nop
    /* EC78 8000E078 0007000D */  break      7
  .L8000E07C:
    /* EC7C 8000E07C 2401FFFF */  addiu      $at, $zero, -0x1
    /* EC80 8000E080 14410004 */  bne        $v0, $at, .L8000E094
    /* EC84 8000E084 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* EC88 8000E088 16E10002 */  bne        $s7, $at, .L8000E094
    /* EC8C 8000E08C 00000000 */   nop
    /* EC90 8000E090 0006000D */  break      6
  .L8000E094:
    /* EC94 8000E094 032EB823 */  subu       $s7, $t9, $t6
    /* EC98 8000E098 10000012 */  b          .L8000E0E4
    /* EC9C 8000E09C 02E5082A */   slt       $at, $s7, $a1
  jlabel .L8000E0A0
    /* ECA0 8000E0A0 968F0022 */  lhu        $t7, 0x22($s4)
    /* ECA4 8000E0A4 00001825 */  or         $v1, $zero, $zero
    /* ECA8 8000E0A8 85B70000 */  lh         $s7, 0x0($t5)
    /* ECAC 8000E0AC 1000000C */  b          .L8000E0E0
    /* ECB0 8000E0B0 03CFF021 */   addu      $fp, $fp, $t7
  jlabel .L8000E0B4
    /* ECB4 8000E0B4 96980022 */  lhu        $t8, 0x22($s4)
    /* ECB8 8000E0B8 00001825 */  or         $v1, $zero, $zero
    /* ECBC 8000E0BC 10000008 */  b          .L8000E0E0
    /* ECC0 8000E0C0 03D8F021 */   addu      $fp, $fp, $t8
  jlabel .L8000E0C4
    /* ECC4 8000E0C4 00001825 */  or         $v1, $zero, $zero
    /* ECC8 8000E0C8 10000005 */  b          .L8000E0E0
    /* ECCC 8000E0CC 85B70000 */   lh        $s7, 0x0($t5)
  jlabel .L8000E0D0
    /* ECD0 8000E0D0 54600004 */  bnel       $v1, $zero, .L8000E0E4
    /* ECD4 8000E0D4 02E5082A */   slt       $at, $s7, $a1
    /* ECD8 8000E0D8 96990024 */  lhu        $t9, 0x24($s4)
    /* ECDC 8000E0DC 02F9B821 */  addu       $s7, $s7, $t9
  .L8000E0E0:
    /* ECE0 8000E0E0 02E5082A */  slt        $at, $s7, $a1
  .L8000E0E4:
    /* ECE4 8000E0E4 54200006 */  bnel       $at, $zero, .L8000E100
    /* ECE8 8000E0E8 009E7821 */   addu      $t7, $a0, $fp
    /* ECEC 8000E0EC 968E0022 */  lhu        $t6, 0x22($s4)
    /* ECF0 8000E0F0 85B70000 */  lh         $s7, 0x0($t5)
    /* ECF4 8000E0F4 24030001 */  addiu      $v1, $zero, 0x1
    /* ECF8 8000E0F8 03CEF021 */  addu       $fp, $fp, $t6
    /* ECFC 8000E0FC 009E7821 */  addu       $t7, $a0, $fp
  .L8000E100:
    /* ED00 8000E100 01E7082A */  slt        $at, $t7, $a3
    /* ED04 8000E104 14200002 */  bnez       $at, .L8000E110
    /* ED08 8000E108 00000000 */   nop
    /* ED0C 8000E10C 2406FFFF */  addiu      $a2, $zero, -0x1
  .L8000E110:
    /* ED10 8000E110 10000002 */  b          .L8000E11C
    /* ED14 8000E114 27FF0001 */   addiu     $ra, $ra, 0x1
  .L8000E118:
    /* ED18 8000E118 24060001 */  addiu      $a2, $zero, 0x1
  .L8000E11C:
    /* ED1C 8000E11C 50C0FFC1 */  beql       $a2, $zero, .L8000E024
    /* ED20 8000E120 93F50000 */   lbu       $s5, 0x0($ra)
  .L8000E124:
    /* ED24 8000E124 18C000A8 */  blez       $a2, .L8000E3C8
    /* ED28 8000E128 00002025 */   or        $a0, $zero, $zero
    /* ED2C 8000E12C 0000B025 */  or         $s6, $zero, $zero
    /* ED30 8000E130 02A01025 */  or         $v0, $s5, $zero
    /* ED34 8000E134 27A5008C */  addiu      $a1, $sp, 0x8C
    /* ED38 8000E138 240700FF */  addiu      $a3, $zero, 0xFF
    /* ED3C 8000E13C A0B50000 */  sb         $s5, 0x0($a1)
  .L8000E140:
    /* ED40 8000E140 2455FFE0 */  addiu      $s5, $v0, -0x20
    /* ED44 8000E144 32B800FF */  andi       $t8, $s5, 0xFF
    /* ED48 8000E148 0018C8C0 */  sll        $t9, $t8, 3
    /* ED4C 8000E14C 02998021 */  addu       $s0, $s4, $t9
    /* ED50 8000E150 920E01C0 */  lbu        $t6, 0x1C0($s0)
    /* ED54 8000E154 26D60001 */  addiu      $s6, $s6, 0x1
    /* ED58 8000E158 24A50001 */  addiu      $a1, $a1, 0x1
    /* ED5C 8000E15C 10EE0009 */  beq        $a3, $t6, .L8000E184
    /* ED60 8000E160 27FF0001 */   addiu     $ra, $ra, 0x1
    /* ED64 8000E164 96830020 */  lhu        $v1, 0x20($s4)
    /* ED68 8000E168 50600004 */  beql       $v1, $zero, .L8000E17C
    /* ED6C 8000E16C 920F01C1 */   lbu       $t7, 0x1C1($s0)
    /* ED70 8000E170 10000006 */  b          .L8000E18C
    /* ED74 8000E174 00832021 */   addu      $a0, $a0, $v1
    /* ED78 8000E178 920F01C1 */  lbu        $t7, 0x1C1($s0)
  .L8000E17C:
    /* ED7C 8000E17C 10000003 */  b          .L8000E18C
    /* ED80 8000E180 008F2021 */   addu      $a0, $a0, $t7
  .L8000E184:
    /* ED84 8000E184 96980024 */  lhu        $t8, 0x24($s4)
    /* ED88 8000E188 00982021 */  addu       $a0, $a0, $t8
  .L8000E18C:
    /* ED8C 8000E18C 2AC10080 */  slti       $at, $s6, 0x80
    /* ED90 8000E190 10200007 */  beqz       $at, .L8000E1B0
    /* ED94 8000E194 93F50000 */   lbu       $s5, 0x0($ra)
    /* ED98 8000E198 2AA10021 */  slti       $at, $s5, 0x21
    /* ED9C 8000E19C 14200004 */  bnez       $at, .L8000E1B0
    /* EDA0 8000E1A0 02A01025 */   or        $v0, $s5, $zero
    /* EDA4 8000E1A4 28410100 */  slti       $at, $v0, 0x100
    /* EDA8 8000E1A8 5420FFE5 */  bnel       $at, $zero, .L8000E140
    /* EDAC 8000E1AC A0B50000 */   sb        $s5, 0x0($a1)
  .L8000E1B0:
    /* EDB0 8000E1B0 85AE000C */  lh         $t6, 0xC($t5)
    /* EDB4 8000E1B4 02E4C821 */  addu       $t9, $s7, $a0
    /* EDB8 8000E1B8 032E082A */  slt        $at, $t9, $t6
    /* EDBC 8000E1BC 54200007 */  bnel       $at, $zero, .L8000E1DC
    /* EDC0 8000E1C0 85B80026 */   lh        $t8, 0x26($t5)
    /* EDC4 8000E1C4 52E00005 */  beql       $s7, $zero, .L8000E1DC
    /* EDC8 8000E1C8 85B80026 */   lh        $t8, 0x26($t5)
    /* EDCC 8000E1CC 968F0022 */  lhu        $t7, 0x22($s4)
    /* EDD0 8000E1D0 85B70000 */  lh         $s7, 0x0($t5)
    /* EDD4 8000E1D4 03CFF021 */  addu       $fp, $fp, $t7
    /* EDD8 8000E1D8 85B80026 */  lh         $t8, 0x26($t5)
  .L8000E1DC:
    /* EDDC 8000E1DC 85B9000E */  lh         $t9, 0xE($t5)
    /* EDE0 8000E1E0 031E1021 */  addu       $v0, $t8, $fp
    /* EDE4 8000E1E4 0059082A */  slt        $at, $v0, $t9
    /* EDE8 8000E1E8 50200077 */  beql       $at, $zero, .L8000E3C8
    /* EDEC 8000E1EC 2406FFFF */   addiu     $a2, $zero, -0x1
    /* EDF0 8000E1F0 AFA6014C */  sw         $a2, 0x14C($sp)
    /* EDF4 8000E1F4 85AE0024 */  lh         $t6, 0x24($t5)
    /* EDF8 8000E1F8 968F0022 */  lhu        $t7, 0x22($s4)
    /* EDFC 8000E1FC 01D78821 */  addu       $s1, $t6, $s7
    /* EE00 8000E200 01E2C021 */  addu       $t8, $t7, $v0
    /* EE04 8000E204 1B00006D */  blez       $t8, .L8000E3BC
    /* EE08 8000E208 02E4B821 */   addu      $s7, $s7, $a0
    /* EE0C 8000E20C 1AC0006B */  blez       $s6, .L8000E3BC
    /* EE10 8000E210 00009025 */   or        $s2, $zero, $zero
    /* EE14 8000E214 27B3008C */  addiu      $s3, $sp, 0x8C
    /* EE18 8000E218 AFA2011C */  sw         $v0, 0x11C($sp)
  .L8000E21C:
    /* EE1C 8000E21C 92750000 */  lbu        $s5, 0x0($s3)
    /* EE20 8000E220 240100FF */  addiu      $at, $zero, 0xFF
    /* EE24 8000E224 26B5FFE0 */  addiu      $s5, $s5, -0x20
    /* EE28 8000E228 32B900FF */  andi       $t9, $s5, 0xFF
    /* EE2C 8000E22C 001970C0 */  sll        $t6, $t9, 3
    /* EE30 8000E230 028E8021 */  addu       $s0, $s4, $t6
    /* EE34 8000E234 920201C0 */  lbu        $v0, 0x1C0($s0)
    /* EE38 8000E238 0320A825 */  or         $s5, $t9, $zero
    /* EE3C 8000E23C 5041005B */  beql       $v0, $at, .L8000E3AC
    /* EE40 8000E240 96990024 */   lhu       $t9, 0x24($s4)
    /* EE44 8000E244 93AF008A */  lbu        $t7, 0x8A($sp)
    /* EE48 8000E248 304300FF */  andi       $v1, $v0, 0xFF
    /* EE4C 8000E24C 0003C080 */  sll        $t8, $v1, 2
    /* EE50 8000E250 11E2000D */  beq        $t7, $v0, .L8000E288
    /* EE54 8000E254 0298C821 */   addu      $t9, $s4, $t8
    /* EE58 8000E258 8F2500C0 */  lw         $a1, 0xC0($t9)
    /* EE5C 8000E25C AFBF0158 */  sw         $ra, 0x158($sp)
    /* EE60 8000E260 A3A3008A */  sb         $v1, 0x8A($sp)
    /* EE64 8000E264 AFA00018 */  sw         $zero, 0x18($sp)
    /* EE68 8000E268 AFA00014 */  sw         $zero, 0x14($sp)
    /* EE6C 8000E26C AFA00010 */  sw         $zero, 0x10($sp)
    /* EE70 8000E270 8FA40150 */  lw         $a0, 0x150($sp)
    /* EE74 8000E274 00003025 */  or         $a2, $zero, $zero
    /* EE78 8000E278 0C00F863 */  jal        texSetup
    /* EE7C 8000E27C 00003825 */   or        $a3, $zero, $zero
    /* EE80 8000E280 8FAD0154 */  lw         $t5, 0x154($sp)
    /* EE84 8000E284 8FBF0158 */  lw         $ra, 0x158($sp)
  .L8000E288:
    /* EE88 8000E288 820E01C2 */  lb         $t6, 0x1C2($s0)
    /* EE8C 8000E28C 85AF0004 */  lh         $t7, 0x4($t5)
    /* EE90 8000E290 920B01C4 */  lbu        $t3, 0x1C4($s0)
    /* EE94 8000E294 920C01C5 */  lbu        $t4, 0x1C5($s0)
    /* EE98 8000E298 01CFC021 */  addu       $t8, $t6, $t7
    /* EE9C 8000E29C 03113021 */  addu       $a2, $t8, $s1
    /* EEA0 8000E2A0 85AF0006 */  lh         $t7, 0x6($t5)
    /* EEA4 8000E2A4 820E01C3 */  lb         $t6, 0x1C3($s0)
    /* EEA8 8000E2A8 0006C880 */  sll        $t9, $a2, 2
    /* EEAC 8000E2AC 03203025 */  or         $a2, $t9, $zero
    /* EEB0 8000E2B0 8FB9011C */  lw         $t9, 0x11C($sp)
    /* EEB4 8000E2B4 01CFC021 */  addu       $t8, $t6, $t7
    /* EEB8 8000E2B8 920F01C6 */  lbu        $t7, 0x1C6($s0)
    /* EEBC 8000E2BC 03193821 */  addu       $a3, $t8, $t9
    /* EEC0 8000E2C0 921901C7 */  lbu        $t9, 0x1C7($s0)
    /* EEC4 8000E2C4 000FC080 */  sll        $t8, $t7, 2
    /* EEC8 8000E2C8 00077080 */  sll        $t6, $a3, 2
    /* EECC 8000E2CC 01C03825 */  or         $a3, $t6, $zero
    /* EED0 8000E2D0 03064821 */  addu       $t1, $t8, $a2
    /* EED4 8000E2D4 000B7940 */  sll        $t7, $t3, 5
    /* EED8 8000E2D8 000CC140 */  sll        $t8, $t4, 5
    /* EEDC 8000E2DC 00197080 */  sll        $t6, $t9, 2
    /* EEE0 8000E2E0 8FA30150 */  lw         $v1, 0x150($sp)
    /* EEE4 8000E2E4 01C75021 */  addu       $t2, $t6, $a3
    /* EEE8 8000E2E8 01E05825 */  or         $t3, $t7, $zero
    /* EEEC 8000E2EC 03006025 */  or         $t4, $t8, $zero
    /* EEF0 8000E2F0 8C680000 */  lw         $t0, 0x0($v1)
    /* EEF4 8000E2F4 312E0FFF */  andi       $t6, $t1, 0xFFF
    /* EEF8 8000E2F8 000E7B00 */  sll        $t7, $t6, 12
    /* EEFC 8000E2FC 25190008 */  addiu      $t9, $t0, 0x8
    /* EF00 8000E300 AC790000 */  sw         $t9, 0x0($v1)
    /* EF04 8000E304 3C01E400 */  lui        $at, (0xE4000000 >> 16)
    /* EF08 8000E308 01E1C025 */  or         $t8, $t7, $at
    /* EF0C 8000E30C 31590FFF */  andi       $t9, $t2, 0xFFF
    /* EF10 8000E310 03197025 */  or         $t6, $t8, $t9
    /* EF14 8000E314 30CF0FFF */  andi       $t7, $a2, 0xFFF
    /* EF18 8000E318 000FC300 */  sll        $t8, $t7, 12
    /* EF1C 8000E31C 30F90FFF */  andi       $t9, $a3, 0xFFF
    /* EF20 8000E320 AD0E0000 */  sw         $t6, 0x0($t0)
    /* EF24 8000E324 03197025 */  or         $t6, $t8, $t9
    /* EF28 8000E328 AD0E0004 */  sw         $t6, 0x4($t0)
    /* EF2C 8000E32C 8FAF0150 */  lw         $t7, 0x150($sp)
    /* EF30 8000E330 3C19E100 */  lui        $t9, (0xE1000000 >> 16)
    /* EF34 8000E334 8DE20000 */  lw         $v0, 0x0($t7)
    /* EF38 8000E338 24580008 */  addiu      $t8, $v0, 0x8
    /* EF3C 8000E33C ADF80000 */  sw         $t8, 0x0($t7)
    /* EF40 8000E340 000BC400 */  sll        $t8, $t3, 16
    /* EF44 8000E344 318FFFFF */  andi       $t7, $t4, 0xFFFF
    /* EF48 8000E348 AC590000 */  sw         $t9, 0x0($v0)
    /* EF4C 8000E34C 030FC825 */  or         $t9, $t8, $t7
    /* EF50 8000E350 AC590004 */  sw         $t9, 0x4($v0)
    /* EF54 8000E354 8FAE0150 */  lw         $t6, 0x150($sp)
    /* EF58 8000E358 8DC20000 */  lw         $v0, 0x0($t6)
    /* EF5C 8000E35C 3C190400 */  lui        $t9, (0x4000400 >> 16)
    /* EF60 8000E360 37390400 */  ori        $t9, $t9, (0x4000400 & 0xFFFF)
    /* EF64 8000E364 24580008 */  addiu      $t8, $v0, 0x8
    /* EF68 8000E368 ADD80000 */  sw         $t8, 0x0($t6)
    /* EF6C 8000E36C 3C0FF100 */  lui        $t7, (0xF1000000 >> 16)
    /* EF70 8000E370 AC4F0000 */  sw         $t7, 0x0($v0)
    /* EF74 8000E374 AC590004 */  sw         $t9, 0x4($v0)
    /* EF78 8000E378 3C0E8009 */  lui        $t6, %hi(D_80092A90)
    /* EF7C 8000E37C 8DCE2A90 */  lw         $t6, %lo(D_80092A90)($t6)
    /* EF80 8000E380 24180001 */  addiu      $t8, $zero, 0x1
    /* EF84 8000E384 A1D80028 */  sb         $t8, 0x28($t6)
    /* EF88 8000E388 96830020 */  lhu        $v1, 0x20($s4)
    /* EF8C 8000E38C 14600004 */  bnez       $v1, .L8000E3A0
    /* EF90 8000E390 00000000 */   nop
    /* EF94 8000E394 920F01C1 */  lbu        $t7, 0x1C1($s0)
    /* EF98 8000E398 10000005 */  b          .L8000E3B0
    /* EF9C 8000E39C 022F8821 */   addu      $s1, $s1, $t7
  .L8000E3A0:
    /* EFA0 8000E3A0 10000003 */  b          .L8000E3B0
    /* EFA4 8000E3A4 02238821 */   addu      $s1, $s1, $v1
    /* EFA8 8000E3A8 96990024 */  lhu        $t9, 0x24($s4)
  .L8000E3AC:
    /* EFAC 8000E3AC 02398821 */  addu       $s1, $s1, $t9
  .L8000E3B0:
    /* EFB0 8000E3B0 26520001 */  addiu      $s2, $s2, 0x1
    /* EFB4 8000E3B4 1656FF99 */  bne        $s2, $s6, .L8000E21C
    /* EFB8 8000E3B8 26730001 */   addiu     $s3, $s3, 0x1
  .L8000E3BC:
    /* EFBC 8000E3BC 10000002 */  b          .L8000E3C8
    /* EFC0 8000E3C0 8FA6014C */   lw        $a2, 0x14C($sp)
    /* EFC4 8000E3C4 2406FFFF */  addiu      $a2, $zero, -0x1
  .L8000E3C8:
    /* EFC8 8000E3C8 04C3FF01 */  bgezl      $a2, .L8000DFD0
    /* EFCC 8000E3CC 85A5000C */   lh        $a1, 0xC($t5)
    /* EFD0 8000E3D0 A3B5008B */  sb         $s5, 0x8B($sp)
    /* EFD4 8000E3D4 A5B70000 */  sh         $s7, 0x0($t5)
    /* EFD8 8000E3D8 A5BE0002 */  sh         $fp, 0x2($t5)
    /* EFDC 8000E3DC 3C18800A */  lui        $t8, %hi(D_800A7D38)
    /* EFE0 8000E3E0 8F187D38 */  lw         $t8, %lo(D_800A7D38)($t8)
    /* EFE4 8000E3E4 51B80004 */  beql       $t5, $t8, .L8000E3F8
    /* EFE8 8000E3E8 8FBF004C */   lw        $ra, 0x4C($sp)
    /* EFEC 8000E3EC 0C000924 */  jal        camSetScissor
    /* EFF0 8000E3F0 8FA40150 */   lw        $a0, 0x150($sp)
  .L8000E3F4:
    /* EFF4 8000E3F4 8FBF004C */  lw         $ra, 0x4C($sp)
  .L8000E3F8:
    /* EFF8 8000E3F8 8FB00028 */  lw         $s0, 0x28($sp)
    /* EFFC 8000E3FC 8FB1002C */  lw         $s1, 0x2C($sp)
    /* F000 8000E400 8FB20030 */  lw         $s2, 0x30($sp)
    /* F004 8000E404 8FB30034 */  lw         $s3, 0x34($sp)
    /* F008 8000E408 8FB40038 */  lw         $s4, 0x38($sp)
    /* F00C 8000E40C 8FB5003C */  lw         $s5, 0x3C($sp)
    /* F010 8000E410 8FB60040 */  lw         $s6, 0x40($sp)
    /* F014 8000E414 8FB70044 */  lw         $s7, 0x44($sp)
    /* F018 8000E418 8FBE0048 */  lw         $fp, 0x48($sp)
    /* F01C 8000E41C 03E00008 */  jr         $ra
    /* F020 8000E420 27BD0150 */   addiu     $sp, $sp, 0x150
endlabel fontDrawStringWrapped

/* fontAddText at the window's cursor. */
glabel fontAddTextAtCursor
    /* F024 8000E424 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* F028 8000E428 AFBF001C */  sw         $ra, 0x1C($sp)
    /* F02C 8000E42C AFA50024 */  sw         $a1, 0x24($sp)
    /* F030 8000E430 AFA60028 */  sw         $a2, 0x28($sp)
    /* F034 8000E434 AFA7002C */  sw         $a3, 0x2C($sp)
    /* F038 8000E438 04800003 */  bltz       $a0, .L8000E448
    /* F03C 8000E43C 28810008 */   slti      $at, $a0, 0x8
    /* F040 8000E440 14200003 */  bnez       $at, .L8000E450
    /* F044 8000E444 3C0E800A */   lui       $t6, %hi(D_800A7D38)
  .L8000E448:
    /* F048 8000E448 10000010 */  b          .L8000E48C
    /* F04C 8000E44C 00001025 */   or        $v0, $zero, $zero
  .L8000E450:
    /* F050 8000E450 00047880 */  sll        $t7, $a0, 2
    /* F054 8000E454 01E47823 */  subu       $t7, $t7, $a0
    /* F058 8000E458 8DCE7D38 */  lw         $t6, %lo(D_800A7D38)($t6)
    /* F05C 8000E45C 000F7880 */  sll        $t7, $t7, 2
    /* F060 8000E460 01E47823 */  subu       $t7, $t7, $a0
    /* F064 8000E464 000F7880 */  sll        $t7, $t7, 2
    /* F068 8000E468 01CF1021 */  addu       $v0, $t6, $t7
    /* F06C 8000E46C 8FB80028 */  lw         $t8, 0x28($sp)
    /* F070 8000E470 8FB9002C */  lw         $t9, 0x2C($sp)
    /* F074 8000E474 84450000 */  lh         $a1, 0x0($v0)
    /* F078 8000E478 84460002 */  lh         $a2, 0x2($v0)
    /* F07C 8000E47C 8FA70024 */  lw         $a3, 0x24($sp)
    /* F080 8000E480 AFB80010 */  sw         $t8, 0x10($sp)
    /* F084 8000E484 0C003927 */  jal        fontAddText
    /* F088 8000E488 AFB90014 */   sw        $t9, 0x14($sp)
  .L8000E48C:
    /* F08C 8000E48C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* F090 8000E490 27BD0020 */  addiu      $sp, $sp, 0x20
    /* F094 8000E494 03E00008 */  jr         $ra
    /* F098 8000E498 00000000 */   nop
endlabel fontAddTextAtCursor

/* Adds a string to the list of texts a window draws. */
glabel fontAddText
    /* F09C 8000E49C 27BDFEB8 */  addiu      $sp, $sp, -0x148
    /* F0A0 8000E4A0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* F0A4 8000E4A4 AFB10018 */  sw         $s1, 0x18($sp)
    /* F0A8 8000E4A8 AFB00014 */  sw         $s0, 0x14($sp)
    /* F0AC 8000E4AC AFA40148 */  sw         $a0, 0x148($sp)
    /* F0B0 8000E4B0 AFA5014C */  sw         $a1, 0x14C($sp)
    /* F0B4 8000E4B4 AFA60150 */  sw         $a2, 0x150($sp)
    /* F0B8 8000E4B8 AFA70154 */  sw         $a3, 0x154($sp)
    /* F0BC 8000E4BC 8FAE0154 */  lw         $t6, 0x154($sp)
    /* F0C0 8000E4C0 8FAF0148 */  lw         $t7, 0x148($sp)
    /* F0C4 8000E4C4 15C00003 */  bnez       $t6, .L8000E4D4
    /* F0C8 8000E4C8 00000000 */   nop
    /* F0CC 8000E4CC 1000009D */  b          .L8000E744
    /* F0D0 8000E4D0 00001025 */   or        $v0, $zero, $zero
  .L8000E4D4:
    /* F0D4 8000E4D4 05E00003 */  bltz       $t7, .L8000E4E4
    /* F0D8 8000E4D8 29E10008 */   slti      $at, $t7, 0x8
    /* F0DC 8000E4DC 14200003 */  bnez       $at, .L8000E4EC
    /* F0E0 8000E4E0 8FB10158 */   lw        $s1, 0x158($sp)
  .L8000E4E4:
    /* F0E4 8000E4E4 10000097 */  b          .L8000E744
    /* F0E8 8000E4E8 00001025 */   or        $v0, $zero, $zero
  .L8000E4EC:
    /* F0EC 8000E4EC 06200004 */  bltz       $s1, .L8000E500
    /* F0F0 8000E4F0 00004025 */   or        $t0, $zero, $zero
    /* F0F4 8000E4F4 2A2100FF */  slti       $at, $s1, 0xFF
    /* F0F8 8000E4F8 14200002 */  bnez       $at, .L8000E504
    /* F0FC 8000E4FC 00000000 */   nop
  .L8000E500:
    /* F100 8000E500 00008825 */  or         $s1, $zero, $zero
  .L8000E504:
    /* F104 8000E504 3C04800A */  lui        $a0, %hi(D_800A7D3C)
    /* F108 8000E508 8C847D3C */  lw         $a0, %lo(D_800A7D3C)($a0)
    /* F10C 8000E50C 00001025 */  or         $v0, $zero, $zero
    /* F110 8000E510 00021140 */  sll        $v0, $v0, 5
    /* F114 8000E514 240500FF */  addiu      $a1, $zero, 0xFF
    /* F118 8000E518 00821821 */  addu       $v1, $a0, $v0
    /* F11C 8000E51C 90780001 */  lbu        $t8, 0x1($v1)
  .L8000E520:
    /* F120 8000E520 54B80003 */  bnel       $a1, $t8, .L8000E530
    /* F124 8000E524 24420028 */   addiu     $v0, $v0, 0x28
    /* F128 8000E528 00444021 */  addu       $t0, $v0, $a0
    /* F12C 8000E52C 24420028 */  addiu      $v0, $v0, 0x28
  .L8000E530:
    /* F130 8000E530 28410A00 */  slti       $at, $v0, 0xA00
    /* F134 8000E534 10200003 */  beqz       $at, .L8000E544
    /* F138 8000E538 24630028 */   addiu     $v1, $v1, 0x28
    /* F13C 8000E53C 5100FFF8 */  beql       $t0, $zero, .L8000E520
    /* F140 8000E540 90780001 */   lbu       $t8, 0x1($v1)
  .L8000E544:
    /* F144 8000E544 1100007E */  beqz       $t0, .L8000E740
    /* F148 8000E548 240500FF */   addiu     $a1, $zero, 0xFF
    /* F14C 8000E54C 8FB90148 */  lw         $t9, 0x148($sp)
    /* F150 8000E550 8FAB014C */  lw         $t3, 0x14C($sp)
    /* F154 8000E554 3C0A800A */  lui        $t2, %hi(D_800A7D38)
    /* F158 8000E558 00194880 */  sll        $t1, $t9, 2
    /* F15C 8000E55C 01394823 */  subu       $t1, $t1, $t9
    /* F160 8000E560 00094880 */  sll        $t1, $t1, 2
    /* F164 8000E564 8D4A7D38 */  lw         $t2, %lo(D_800A7D38)($t2)
    /* F168 8000E568 01394823 */  subu       $t1, $t1, $t9
    /* F16C 8000E56C 24028000 */  addiu      $v0, $zero, -0x8000
    /* F170 8000E570 00094880 */  sll        $t1, $t1, 2
    /* F174 8000E574 15620004 */  bne        $t3, $v0, .L8000E588
    /* F178 8000E578 012A8021 */   addu      $s0, $t1, $t2
    /* F17C 8000E57C 860C000C */  lh         $t4, 0xC($s0)
    /* F180 8000E580 000C6843 */  sra        $t5, $t4, 1
    /* F184 8000E584 AFAD014C */  sw         $t5, 0x14C($sp)
  .L8000E588:
    /* F188 8000E588 8FAE0150 */  lw         $t6, 0x150($sp)
    /* F18C 8000E58C 3C09800A */  lui        $t1, %hi(D_800A7D34)
    /* F190 8000E590 55C20005 */  bnel       $t6, $v0, .L8000E5A8
    /* F194 8000E594 9202001D */   lbu       $v0, 0x1D($s0)
    /* F198 8000E598 860F000E */  lh         $t7, 0xE($s0)
    /* F19C 8000E59C 000FC043 */  sra        $t8, $t7, 1
    /* F1A0 8000E5A0 AFB80150 */  sw         $t8, 0x150($sp)
    /* F1A4 8000E5A4 9202001D */  lbu        $v0, 0x1D($s0)
  .L8000E5A8:
    /* F1A8 8000E5A8 8FA7015C */  lw         $a3, 0x15C($sp)
    /* F1AC 8000E5AC 10A2002A */  beq        $a1, $v0, .L8000E658
    /* F1B0 8000E5B0 0002C8C0 */   sll       $t9, $v0, 3
    /* F1B4 8000E5B4 0322C821 */  addu       $t9, $t9, $v0
    /* F1B8 8000E5B8 0019C880 */  sll        $t9, $t9, 2
    /* F1BC 8000E5BC 8D297D34 */  lw         $t1, %lo(D_800A7D34)($t1)
    /* F1C0 8000E5C0 0322C823 */  subu       $t9, $t9, $v0
    /* F1C4 8000E5C4 0019C980 */  sll        $t9, $t9, 6
    /* F1C8 8000E5C8 30EA0004 */  andi       $t2, $a3, 0x4
    /* F1CC 8000E5CC 11400013 */  beqz       $t2, .L8000E61C
    /* F1D0 8000E5D0 03291821 */   addu      $v1, $t9, $t1
    /* F1D4 8000E5D4 8FA40154 */  lw         $a0, 0x154($sp)
    /* F1D8 8000E5D8 27A50040 */  addiu      $a1, $sp, 0x40
    /* F1DC 8000E5DC 02203025 */  or         $a2, $s1, $zero
    /* F1E0 8000E5E0 AFA3002C */  sw         $v1, 0x2C($sp)
    /* F1E4 8000E5E4 0C003CBA */  jal        fontInsertNumber
    /* F1E8 8000E5E8 AFA8003C */   sw        $t0, 0x3C($sp)
    /* F1EC 8000E5EC 02002025 */  or         $a0, $s0, $zero
    /* F1F0 8000E5F0 27A50040 */  addiu      $a1, $sp, 0x40
    /* F1F4 8000E5F4 8FA6014C */  lw         $a2, 0x14C($sp)
    /* F1F8 8000E5F8 0C003648 */  jal        fontMeasureText
    /* F1FC 8000E5FC 9207001D */   lbu       $a3, 0x1D($s0)
    /* F200 8000E600 8FAB014C */  lw         $t3, 0x14C($sp)
    /* F204 8000E604 00026043 */  sra        $t4, $v0, 1
    /* F208 8000E608 8FA3002C */  lw         $v1, 0x2C($sp)
    /* F20C 8000E60C 016C6823 */  subu       $t5, $t3, $t4
    /* F210 8000E610 8FA8003C */  lw         $t0, 0x3C($sp)
    /* F214 8000E614 AFAD014C */  sw         $t5, 0x14C($sp)
    /* F218 8000E618 8FA7015C */  lw         $a3, 0x15C($sp)
  .L8000E61C:
    /* F21C 8000E61C 30EE0002 */  andi       $t6, $a3, 0x2
    /* F220 8000E620 11C00006 */  beqz       $t6, .L8000E63C
    /* F224 8000E624 30EA0008 */   andi      $t2, $a3, 0x8
    /* F228 8000E628 8FAF0150 */  lw         $t7, 0x150($sp)
    /* F22C 8000E62C 94780022 */  lhu        $t8, 0x22($v1)
    /* F230 8000E630 01F8C823 */  subu       $t9, $t7, $t8
    /* F234 8000E634 27290001 */  addiu      $t1, $t9, 0x1
    /* F238 8000E638 AFA90150 */  sw         $t1, 0x150($sp)
  .L8000E63C:
    /* F23C 8000E63C 51400007 */  beql       $t2, $zero, .L8000E65C
    /* F240 8000E640 8E040028 */   lw        $a0, 0x28($s0)
    /* F244 8000E644 946C0022 */  lhu        $t4, 0x22($v1)
    /* F248 8000E648 8FAB0150 */  lw         $t3, 0x150($sp)
    /* F24C 8000E64C 000C6843 */  sra        $t5, $t4, 1
    /* F250 8000E650 016D7023 */  subu       $t6, $t3, $t5
    /* F254 8000E654 AFAE0150 */  sw         $t6, 0x150($sp)
  .L8000E658:
    /* F258 8000E658 8E040028 */  lw         $a0, 0x28($s0)
  .L8000E65C:
    /* F25C 8000E65C 8FA7015C */  lw         $a3, 0x15C($sp)
    /* F260 8000E660 26030028 */  addiu      $v1, $s0, 0x28
    /* F264 8000E664 14800004 */  bnez       $a0, .L8000E678
    /* F268 8000E668 00000000 */   nop
    /* F26C 8000E66C AE080028 */  sw         $t0, 0x28($s0)
    /* F270 8000E670 10000011 */  b          .L8000E6B8
    /* F274 8000E674 AD000024 */   sw        $zero, 0x24($t0)
  .L8000E678:
    /* F278 8000E678 1080000D */  beqz       $a0, .L8000E6B0
    /* F27C 8000E67C 00801025 */   or        $v0, $a0, $zero
    /* F280 8000E680 908F0001 */  lbu        $t7, 0x1($a0)
    /* F284 8000E684 022F082A */  slt        $at, $s1, $t7
    /* F288 8000E688 5020000A */  beql       $at, $zero, .L8000E6B4
    /* F28C 8000E68C AC680000 */   sw        $t0, 0x0($v1)
    /* F290 8000E690 24430024 */  addiu      $v1, $v0, 0x24
  .L8000E694:
    /* F294 8000E694 8C420024 */  lw         $v0, 0x24($v0)
    /* F298 8000E698 50400006 */  beql       $v0, $zero, .L8000E6B4
    /* F29C 8000E69C AC680000 */   sw        $t0, 0x0($v1)
    /* F2A0 8000E6A0 90580001 */  lbu        $t8, 0x1($v0)
    /* F2A4 8000E6A4 0238082A */  slt        $at, $s1, $t8
    /* F2A8 8000E6A8 5420FFFA */  bnel       $at, $zero, .L8000E694
    /* F2AC 8000E6AC 24430024 */   addiu     $v1, $v0, 0x24
  .L8000E6B0:
    /* F2B0 8000E6B0 AC680000 */  sw         $t0, 0x0($v1)
  .L8000E6B4:
    /* F2B4 8000E6B4 AD020024 */  sw         $v0, 0x24($t0)
  .L8000E6B8:
    /* F2B8 8000E6B8 A1110001 */  sb         $s1, 0x1($t0)
    /* F2BC 8000E6BC 8FB90154 */  lw         $t9, 0x154($sp)
    /* F2C0 8000E6C0 AD190004 */  sw         $t9, 0x4($t0)
    /* F2C4 8000E6C4 8FA9014C */  lw         $t1, 0x14C($sp)
    /* F2C8 8000E6C8 A5090008 */  sh         $t1, 0x8($t0)
    /* F2CC 8000E6CC 8FAA0150 */  lw         $t2, 0x150($sp)
    /* F2D0 8000E6D0 A500000C */  sh         $zero, 0xC($t0)
    /* F2D4 8000E6D4 A500000E */  sh         $zero, 0xE($t0)
    /* F2D8 8000E6D8 A50A000A */  sh         $t2, 0xA($t0)
    /* F2DC 8000E6DC 920C0014 */  lbu        $t4, 0x14($s0)
    /* F2E0 8000E6E0 A10C0010 */  sb         $t4, 0x10($t0)
    /* F2E4 8000E6E4 920B0015 */  lbu        $t3, 0x15($s0)
    /* F2E8 8000E6E8 A10B0011 */  sb         $t3, 0x11($t0)
    /* F2EC 8000E6EC 920D0016 */  lbu        $t5, 0x16($s0)
    /* F2F0 8000E6F0 A10D0012 */  sb         $t5, 0x12($t0)
    /* F2F4 8000E6F4 920E0017 */  lbu        $t6, 0x17($s0)
    /* F2F8 8000E6F8 A10E0013 */  sb         $t6, 0x13($t0)
    /* F2FC 8000E6FC 920F0018 */  lbu        $t7, 0x18($s0)
    /* F300 8000E700 A10F0014 */  sb         $t7, 0x14($t0)
    /* F304 8000E704 92180019 */  lbu        $t8, 0x19($s0)
    /* F308 8000E708 A1180015 */  sb         $t8, 0x15($t0)
    /* F30C 8000E70C 9219001A */  lbu        $t9, 0x1A($s0)
    /* F310 8000E710 A1190016 */  sb         $t9, 0x16($t0)
    /* F314 8000E714 9209001B */  lbu        $t1, 0x1B($s0)
    /* F318 8000E718 A1090017 */  sb         $t1, 0x17($t0)
    /* F31C 8000E71C 920A001C */  lbu        $t2, 0x1C($s0)
    /* F320 8000E720 A10A0018 */  sb         $t2, 0x18($t0)
    /* F324 8000E724 920C001D */  lbu        $t4, 0x1D($s0)
    /* F328 8000E728 A10C0019 */  sb         $t4, 0x19($t0)
    /* F32C 8000E72C 960B001E */  lhu        $t3, 0x1E($s0)
    /* F330 8000E730 A507001C */  sh         $a3, 0x1C($t0)
    /* F334 8000E734 A50B001A */  sh         $t3, 0x1A($t0)
    /* F338 8000E738 C6040020 */  lwc1       $f4, 0x20($s0)
    /* F33C 8000E73C E5040020 */  swc1       $f4, 0x20($t0)
  .L8000E740:
    /* F340 8000E740 01001025 */  or         $v0, $t0, $zero
  .L8000E744:
    /* F344 8000E744 8FBF001C */  lw         $ra, 0x1C($sp)
    /* F348 8000E748 8FB00014 */  lw         $s0, 0x14($sp)
    /* F34C 8000E74C 8FB10018 */  lw         $s1, 0x18($sp)
    /* F350 8000E750 03E00008 */  jr         $ra
    /* F354 8000E754 27BD0148 */   addiu     $sp, $sp, 0x148
endlabel fontAddText

/* Takes one string out of a window. */
glabel fontRemoveText
    /* F358 8000E758 00A03025 */  or         $a2, $a1, $zero
    /* F35C 8000E75C 0480001C */  bltz       $a0, .L8000E7D0
    /* F360 8000E760 28810008 */   slti      $at, $a0, 0x8
    /* F364 8000E764 1020001A */  beqz       $at, .L8000E7D0
    /* F368 8000E768 00047080 */   sll       $t6, $a0, 2
    /* F36C 8000E76C 01C47023 */  subu       $t6, $t6, $a0
    /* F370 8000E770 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* F374 8000E774 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* F378 8000E778 000E7080 */  sll        $t6, $t6, 2
    /* F37C 8000E77C 01C47023 */  subu       $t6, $t6, $a0
    /* F380 8000E780 000E7080 */  sll        $t6, $t6, 2
    /* F384 8000E784 01CF1021 */  addu       $v0, $t6, $t7
    /* F388 8000E788 8C450028 */  lw         $a1, 0x28($v0)
    /* F38C 8000E78C 24430028 */  addiu      $v1, $v0, 0x28
    /* F390 8000E790 10A00009 */  beqz       $a1, .L8000E7B8
    /* F394 8000E794 00000000 */   nop
    /* F398 8000E798 10A60007 */  beq        $a1, $a2, .L8000E7B8
    /* F39C 8000E79C 00000000 */   nop
    /* F3A0 8000E7A0 24A30024 */  addiu      $v1, $a1, 0x24
  .L8000E7A4:
    /* F3A4 8000E7A4 8CA50024 */  lw         $a1, 0x24($a1)
    /* F3A8 8000E7A8 10A00003 */  beqz       $a1, .L8000E7B8
    /* F3AC 8000E7AC 00000000 */   nop
    /* F3B0 8000E7B0 54A6FFFC */  bnel       $a1, $a2, .L8000E7A4
    /* F3B4 8000E7B4 24A30024 */   addiu     $v1, $a1, 0x24
  .L8000E7B8:
    /* F3B8 8000E7B8 10A00005 */  beqz       $a1, .L8000E7D0
    /* F3BC 8000E7BC 00000000 */   nop
    /* F3C0 8000E7C0 8CB80024 */  lw         $t8, 0x24($a1)
    /* F3C4 8000E7C4 241900FF */  addiu      $t9, $zero, 0xFF
    /* F3C8 8000E7C8 AC780000 */  sw         $t8, 0x0($v1)
    /* F3CC 8000E7CC A0D90001 */  sb         $t9, 0x1($a2)
  .L8000E7D0:
    /* F3D0 8000E7D0 03E00008 */  jr         $ra
    /* F3D4 8000E7D4 00000000 */   nop
endlabel fontRemoveText

/* Takes all strings out of a window. */
glabel fontClearWindow
    /* F3D8 8000E7D8 04800015 */  bltz       $a0, .L8000E830
    /* F3DC 8000E7DC 28810008 */   slti      $at, $a0, 0x8
    /* F3E0 8000E7E0 10200013 */  beqz       $at, .L8000E830
    /* F3E4 8000E7E4 00047080 */   sll       $t6, $a0, 2
    /* F3E8 8000E7E8 01C47023 */  subu       $t6, $t6, $a0
    /* F3EC 8000E7EC 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* F3F0 8000E7F0 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* F3F4 8000E7F4 000E7080 */  sll        $t6, $t6, 2
    /* F3F8 8000E7F8 01C47023 */  subu       $t6, $t6, $a0
    /* F3FC 8000E7FC 000E7080 */  sll        $t6, $t6, 2
    /* F400 8000E800 01CF1021 */  addu       $v0, $t6, $t7
    /* F404 8000E804 8C430028 */  lw         $v1, 0x28($v0)
    /* F408 8000E808 10600009 */  beqz       $v1, .L8000E830
    /* F40C 8000E80C 00000000 */   nop
    /* F410 8000E810 10600006 */  beqz       $v1, .L8000E82C
    /* F414 8000E814 00602025 */   or        $a0, $v1, $zero
    /* F418 8000E818 240300FF */  addiu      $v1, $zero, 0xFF
    /* F41C 8000E81C A0830001 */  sb         $v1, 0x1($a0)
  .L8000E820:
    /* F420 8000E820 8C840024 */  lw         $a0, 0x24($a0)
    /* F424 8000E824 5480FFFE */  bnel       $a0, $zero, .L8000E820
    /* F428 8000E828 A0830001 */   sb        $v1, 0x1($a0)
  .L8000E82C:
    /* F42C 8000E82C AC400028 */  sw         $zero, 0x28($v0)
  .L8000E830:
    /* F430 8000E830 03E00008 */  jr         $ra
    /* F434 8000E834 00000000 */   nop
endlabel fontClearWindow

/* DKR 70%. */
glabel fontAlignText
    /* F438 8000E838 AFA60008 */  sw         $a2, 0x8($sp)
    /* F43C 8000E83C 04800044 */  bltz       $a0, .L8000E950
    /* F440 8000E840 28810008 */   slti      $at, $a0, 0x8
    /* F444 8000E844 10200042 */  beqz       $at, .L8000E950
    /* F448 8000E848 00047080 */   sll       $t6, $a0, 2
    /* F44C 8000E84C 01C47023 */  subu       $t6, $t6, $a0
    /* F450 8000E850 000E7080 */  sll        $t6, $t6, 2
    /* F454 8000E854 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* F458 8000E858 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* F45C 8000E85C 01C47023 */  subu       $t6, $t6, $a0
    /* F460 8000E860 000E7080 */  sll        $t6, $t6, 2
    /* F464 8000E864 10A0003A */  beqz       $a1, .L8000E950
    /* F468 8000E868 01CF1021 */   addu      $v0, $t6, $t7
    /* F46C 8000E86C 90A30019 */  lbu        $v1, 0x19($a1)
    /* F470 8000E870 240100FF */  addiu      $at, $zero, 0xFF
    /* F474 8000E874 8FA60010 */  lw         $a2, 0x10($sp)
    /* F478 8000E878 10610035 */  beq        $v1, $at, .L8000E950
    /* F47C 8000E87C 0003C0C0 */   sll       $t8, $v1, 3
    /* F480 8000E880 0303C021 */  addu       $t8, $t8, $v1
    /* F484 8000E884 0018C080 */  sll        $t8, $t8, 2
    /* F488 8000E888 3C19800A */  lui        $t9, %hi(D_800A7D34)
    /* F48C 8000E88C 8F397D34 */  lw         $t9, %lo(D_800A7D34)($t9)
    /* F490 8000E890 0303C023 */  subu       $t8, $t8, $v1
    /* F494 8000E894 0018C180 */  sll        $t8, $t8, 6
    /* F498 8000E898 24010004 */  addiu      $at, $zero, 0x4
    /* F49C 8000E89C 10C1002A */  beq        $a2, $at, .L8000E948
    /* F4A0 8000E8A0 03192021 */   addu      $a0, $t8, $t9
    /* F4A4 8000E8A4 24010001 */  addiu      $at, $zero, 0x1
    /* F4A8 8000E8A8 10C10006 */  beq        $a2, $at, .L8000E8C4
    /* F4AC 8000E8AC 8FAD0008 */   lw        $t5, 0x8($sp)
    /* F4B0 8000E8B0 24010002 */  addiu      $at, $zero, 0x2
    /* F4B4 8000E8B4 50C10009 */  beql       $a2, $at, .L8000E8DC
    /* F4B8 8000E8B8 94830022 */   lhu       $v1, 0x22($a0)
    /* F4BC 8000E8BC 1000001C */  b          .L8000E930
    /* F4C0 8000E8C0 84AC000C */   lh        $t4, 0xC($a1)
  .L8000E8C4:
    /* F4C4 8000E8C4 94880022 */  lhu        $t0, 0x22($a0)
    /* F4C8 8000E8C8 00E80019 */  multu      $a3, $t0
    /* F4CC 8000E8CC 00003812 */  mflo       $a3
    /* F4D0 8000E8D0 10000017 */  b          .L8000E930
    /* F4D4 8000E8D4 84AC000C */   lh        $t4, 0xC($a1)
    /* F4D8 8000E8D8 94830022 */  lhu        $v1, 0x22($a0)
  .L8000E8DC:
    /* F4DC 8000E8DC 8449000E */  lh         $t1, 0xE($v0)
    /* F4E0 8000E8E0 0123001A */  div        $zero, $t1, $v1
    /* F4E4 8000E8E4 00005012 */  mflo       $t2
    /* F4E8 8000E8E8 14600002 */  bnez       $v1, .L8000E8F4
    /* F4EC 8000E8EC 00000000 */   nop
    /* F4F0 8000E8F0 0007000D */  break      7
  .L8000E8F4:
    /* F4F4 8000E8F4 2401FFFF */  addiu      $at, $zero, -0x1
    /* F4F8 8000E8F8 14610004 */  bne        $v1, $at, .L8000E90C
    /* F4FC 8000E8FC 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* F500 8000E900 15210002 */  bne        $t1, $at, .L8000E90C
    /* F504 8000E904 00000000 */   nop
    /* F508 8000E908 0006000D */  break      6
  .L8000E90C:
    /* F50C 8000E90C 00EA0019 */  multu      $a3, $t2
    /* F510 8000E910 00005812 */  mflo       $t3
    /* F514 8000E914 00000000 */  nop
    /* F518 8000E918 00000000 */  nop
    /* F51C 8000E91C 01630019 */  multu      $t3, $v1
    /* F520 8000E920 00003812 */  mflo       $a3
    /* F524 8000E924 00000000 */  nop
    /* F528 8000E928 00000000 */  nop
    /* F52C 8000E92C 84AC000C */  lh         $t4, 0xC($a1)
  .L8000E930:
    /* F530 8000E930 84AF000E */  lh         $t7, 0xE($a1)
    /* F534 8000E934 018D7021 */  addu       $t6, $t4, $t5
    /* F538 8000E938 01E7C021 */  addu       $t8, $t7, $a3
    /* F53C 8000E93C A4AE000C */  sh         $t6, 0xC($a1)
    /* F540 8000E940 03E00008 */  jr         $ra
    /* F544 8000E944 A4B8000E */   sh        $t8, 0xE($a1)
  .L8000E948:
    /* F548 8000E948 A4A0000C */  sh         $zero, 0xC($a1)
    /* F54C 8000E94C A4A0000E */  sh         $zero, 0xE($a1)
  .L8000E950:
    /* F550 8000E950 03E00008 */  jr         $ra
    /* F554 8000E954 00000000 */   nop
endlabel fontAlignText

/* Sets the visible flag, which fontDrawAllWindows tests. */
glabel fontShowWindow
    /* F558 8000E958 0480000D */  bltz       $a0, .L8000E990
    /* F55C 8000E95C 28810008 */   slti      $at, $a0, 0x8
    /* F560 8000E960 1020000B */  beqz       $at, .L8000E990
    /* F564 8000E964 3C0E800A */   lui       $t6, %hi(D_800A7D38)
    /* F568 8000E968 00047880 */  sll        $t7, $a0, 2
    /* F56C 8000E96C 01E47823 */  subu       $t7, $t7, $a0
    /* F570 8000E970 8DCE7D38 */  lw         $t6, %lo(D_800A7D38)($t6)
    /* F574 8000E974 000F7880 */  sll        $t7, $t7, 2
    /* F578 8000E978 01E47823 */  subu       $t7, $t7, $a0
    /* F57C 8000E97C 000F7880 */  sll        $t7, $t7, 2
    /* F580 8000E980 01CF1021 */  addu       $v0, $t6, $t7
    /* F584 8000E984 9458001E */  lhu        $t8, 0x1E($v0)
    /* F588 8000E988 37198000 */  ori        $t9, $t8, 0x8000
    /* F58C 8000E98C A459001E */  sh         $t9, 0x1E($v0)
  .L8000E990:
    /* F590 8000E990 03E00008 */  jr         $ra
    /* F594 8000E994 00000000 */   nop
endlabel fontShowWindow

/* Clears the visible flag. */
glabel fontHideWindow
    /* F598 8000E998 0480000D */  bltz       $a0, .L8000E9D0
    /* F59C 8000E99C 28810008 */   slti      $at, $a0, 0x8
    /* F5A0 8000E9A0 1020000B */  beqz       $at, .L8000E9D0
    /* F5A4 8000E9A4 3C0E800A */   lui       $t6, %hi(D_800A7D38)
    /* F5A8 8000E9A8 00047880 */  sll        $t7, $a0, 2
    /* F5AC 8000E9AC 01E47823 */  subu       $t7, $t7, $a0
    /* F5B0 8000E9B0 8DCE7D38 */  lw         $t6, %lo(D_800A7D38)($t6)
    /* F5B4 8000E9B4 000F7880 */  sll        $t7, $t7, 2
    /* F5B8 8000E9B8 01E47823 */  subu       $t7, $t7, $a0
    /* F5BC 8000E9BC 000F7880 */  sll        $t7, $t7, 2
    /* F5C0 8000E9C0 01CF1021 */  addu       $v0, $t6, $t7
    /* F5C4 8000E9C4 9458001E */  lhu        $t8, 0x1E($v0)
    /* F5C8 8000E9C8 33197FFF */  andi       $t9, $t8, 0x7FFF
    /* F5CC 8000E9CC A459001E */  sh         $t9, 0x1E($v0)
  .L8000E9D0:
    /* F5D0 8000E9D0 03E00008 */  jr         $ra
    /* F5D4 8000E9D4 00000000 */   nop
endlabel fontHideWindow

/* returns field 0x22 of a font, its line height */
glabel fontGetLineHeight
    /* F5D8 8000E9D8 000478C0 */  sll        $t7, $a0, 3
    /* F5DC 8000E9DC 01E47821 */  addu       $t7, $t7, $a0
    /* F5E0 8000E9E0 3C0E800A */  lui        $t6, %hi(D_800A7D34)
    /* F5E4 8000E9E4 8DCE7D34 */  lw         $t6, %lo(D_800A7D34)($t6)
    /* F5E8 8000E9E8 000F7880 */  sll        $t7, $t7, 2
    /* F5EC 8000E9EC 01E47823 */  subu       $t7, $t7, $a0
    /* F5F0 8000E9F0 000F7980 */  sll        $t7, $t7, 6
    /* F5F4 8000E9F4 01CFC021 */  addu       $t8, $t6, $t7
    /* F5F8 8000E9F8 97020022 */  lhu        $v0, 0x22($t8)
    /* F5FC 8000E9FC 03E00008 */  jr         $ra
    /* F600 8000EA00 00000000 */   nop
endlabel fontGetLineHeight

/* sets flag 1 of a text window: texts drawn with fontDrawStringWrapped */
glabel fontSetWindowWrap
    /* F604 8000EA04 0480000D */  bltz       $a0, .L8000EA3C
    /* F608 8000EA08 28810008 */   slti      $at, $a0, 0x8
    /* F60C 8000EA0C 1020000B */  beqz       $at, .L8000EA3C
    /* F610 8000EA10 3C0E800A */   lui       $t6, %hi(D_800A7D38)
    /* F614 8000EA14 00047880 */  sll        $t7, $a0, 2
    /* F618 8000EA18 01E47823 */  subu       $t7, $t7, $a0
    /* F61C 8000EA1C 8DCE7D38 */  lw         $t6, %lo(D_800A7D38)($t6)
    /* F620 8000EA20 000F7880 */  sll        $t7, $t7, 2
    /* F624 8000EA24 01E47823 */  subu       $t7, $t7, $a0
    /* F628 8000EA28 000F7880 */  sll        $t7, $t7, 2
    /* F62C 8000EA2C 01CF1021 */  addu       $v0, $t6, $t7
    /* F630 8000EA30 9458001E */  lhu        $t8, 0x1E($v0)
    /* F634 8000EA34 37190001 */  ori        $t9, $t8, 0x1
    /* F638 8000EA38 A459001E */  sh         $t9, 0x1E($v0)
  .L8000EA3C:
    /* F63C 8000EA3C 03E00008 */  jr         $ra
    /* F640 8000EA40 00000000 */   nop
endlabel fontSetWindowWrap

/* clears flag 1 (wrapping) of a text window */
glabel fontClearWindowWrap
    /* F644 8000EA44 0480000D */  bltz       $a0, .L8000EA7C
    /* F648 8000EA48 28810008 */   slti      $at, $a0, 0x8
    /* F64C 8000EA4C 1020000B */  beqz       $at, .L8000EA7C
    /* F650 8000EA50 3C0E800A */   lui       $t6, %hi(D_800A7D38)
    /* F654 8000EA54 00047880 */  sll        $t7, $a0, 2
    /* F658 8000EA58 01E47823 */  subu       $t7, $t7, $a0
    /* F65C 8000EA5C 8DCE7D38 */  lw         $t6, %lo(D_800A7D38)($t6)
    /* F660 8000EA60 000F7880 */  sll        $t7, $t7, 2
    /* F664 8000EA64 01E47823 */  subu       $t7, $t7, $a0
    /* F668 8000EA68 000F7880 */  sll        $t7, $t7, 2
    /* F66C 8000EA6C 01CF1021 */  addu       $v0, $t6, $t7
    /* F670 8000EA70 9458001E */  lhu        $t8, 0x1E($v0)
    /* F674 8000EA74 3319FFFE */  andi       $t9, $t8, 0xFFFE
    /* F678 8000EA78 A459001E */  sh         $t9, 0x1E($v0)
  .L8000EA7C:
    /* F67C 8000EA7C 03E00008 */  jr         $ra
    /* F680 8000EA80 00000000 */   nop
endlabel fontClearWindowWrap

/* sets flag 0x4000 of a text window */
glabel fontSetWindowFlag4000
    /* F684 8000EA84 0480000D */  bltz       $a0, .L8000EABC
    /* F688 8000EA88 28810008 */   slti      $at, $a0, 0x8
    /* F68C 8000EA8C 1020000B */  beqz       $at, .L8000EABC
    /* F690 8000EA90 3C0E800A */   lui       $t6, %hi(D_800A7D38)
    /* F694 8000EA94 00047880 */  sll        $t7, $a0, 2
    /* F698 8000EA98 01E47823 */  subu       $t7, $t7, $a0
    /* F69C 8000EA9C 8DCE7D38 */  lw         $t6, %lo(D_800A7D38)($t6)
    /* F6A0 8000EAA0 000F7880 */  sll        $t7, $t7, 2
    /* F6A4 8000EAA4 01E47823 */  subu       $t7, $t7, $a0
    /* F6A8 8000EAA8 000F7880 */  sll        $t7, $t7, 2
    /* F6AC 8000EAAC 01CF1021 */  addu       $v0, $t6, $t7
    /* F6B0 8000EAB0 9458001E */  lhu        $t8, 0x1E($v0)
    /* F6B4 8000EAB4 37194000 */  ori        $t9, $t8, 0x4000
    /* F6B8 8000EAB8 A459001E */  sh         $t9, 0x1E($v0)
  .L8000EABC:
    /* F6BC 8000EABC 03E00008 */  jr         $ra
    /* F6C0 8000EAC0 00000000 */   nop
endlabel fontSetWindowFlag4000

/* clears flag 0x4000 of a text window */
glabel fontClearWindowFlag4000
    /* F6C4 8000EAC4 0480000D */  bltz       $a0, .L8000EAFC
    /* F6C8 8000EAC8 28810008 */   slti      $at, $a0, 0x8
    /* F6CC 8000EACC 1020000B */  beqz       $at, .L8000EAFC
    /* F6D0 8000EAD0 3C0E800A */   lui       $t6, %hi(D_800A7D38)
    /* F6D4 8000EAD4 00047880 */  sll        $t7, $a0, 2
    /* F6D8 8000EAD8 01E47823 */  subu       $t7, $t7, $a0
    /* F6DC 8000EADC 8DCE7D38 */  lw         $t6, %lo(D_800A7D38)($t6)
    /* F6E0 8000EAE0 000F7880 */  sll        $t7, $t7, 2
    /* F6E4 8000EAE4 01E47823 */  subu       $t7, $t7, $a0
    /* F6E8 8000EAE8 000F7880 */  sll        $t7, $t7, 2
    /* F6EC 8000EAEC 01CF1021 */  addu       $v0, $t6, $t7
    /* F6F0 8000EAF0 9458001E */  lhu        $t8, 0x1E($v0)
    /* F6F4 8000EAF4 3319BFFF */  andi       $t9, $t8, 0xBFFF
    /* F6F8 8000EAF8 A459001E */  sh         $t9, 0x1E($v0)
  .L8000EAFC:
    /* F6FC 8000EAFC 03E00008 */  jr         $ra
    /* F700 8000EB00 00000000 */   nop
endlabel fontClearWindowFlag4000

/* Draws every visible text window. */
glabel fontDrawAllWindows
    /* F704 8000EB04 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* F708 8000EB08 AFB40028 */  sw         $s4, 0x28($sp)
    /* F70C 8000EB0C AFB30024 */  sw         $s3, 0x24($sp)
    /* F710 8000EB10 AFB20020 */  sw         $s2, 0x20($sp)
    /* F714 8000EB14 00809025 */  or         $s2, $a0, $zero
    /* F718 8000EB18 00A09825 */  or         $s3, $a1, $zero
    /* F71C 8000EB1C 00C0A025 */  or         $s4, $a2, $zero
    /* F720 8000EB20 AFBF0034 */  sw         $ra, 0x34($sp)
    /* F724 8000EB24 AFB60030 */  sw         $s6, 0x30($sp)
    /* F728 8000EB28 AFB5002C */  sw         $s5, 0x2C($sp)
    /* F72C 8000EB2C AFB1001C */  sw         $s1, 0x1C($sp)
    /* F730 8000EB30 AFB00018 */  sw         $s0, 0x18($sp)
    /* F734 8000EB34 3C15800A */  lui        $s5, %hi(D_800A7D38)
    /* F738 8000EB38 26B57D38 */  addiu      $s5, $s5, %lo(D_800A7D38)
    /* F73C 8000EB3C 24100001 */  addiu      $s0, $zero, 0x1
    /* F740 8000EB40 2411002C */  addiu      $s1, $zero, 0x2C
    /* F744 8000EB44 24160008 */  addiu      $s6, $zero, 0x8
  .L8000EB48:
    /* F748 8000EB48 8EAE0000 */  lw         $t6, 0x0($s5)
    /* F74C 8000EB4C 01D17821 */  addu       $t7, $t6, $s1
    /* F750 8000EB50 95E2001E */  lhu        $v0, 0x1E($t7)
    /* F754 8000EB54 30588000 */  andi       $t8, $v0, 0x8000
    /* F758 8000EB58 1300000E */  beqz       $t8, .L8000EB94
    /* F75C 8000EB5C 30594000 */   andi      $t9, $v0, 0x4000
    /* F760 8000EB60 13200008 */  beqz       $t9, .L8000EB84
    /* F764 8000EB64 02402025 */   or        $a0, $s2, $zero
    /* F768 8000EB68 02402025 */  or         $a0, $s2, $zero
    /* F76C 8000EB6C 02602825 */  or         $a1, $s3, $zero
    /* F770 8000EB70 02803025 */  or         $a2, $s4, $zero
    /* F774 8000EB74 0C003BC6 */  jal        fontDrawWindow
    /* F778 8000EB78 02003825 */   or        $a3, $s0, $zero
    /* F77C 8000EB7C 10000006 */  b          .L8000EB98
    /* F780 8000EB80 26100001 */   addiu     $s0, $s0, 0x1
  .L8000EB84:
    /* F784 8000EB84 00002825 */  or         $a1, $zero, $zero
    /* F788 8000EB88 00003025 */  or         $a2, $zero, $zero
    /* F78C 8000EB8C 0C003BC6 */  jal        fontDrawWindow
    /* F790 8000EB90 02003825 */   or        $a3, $s0, $zero
  .L8000EB94:
    /* F794 8000EB94 26100001 */  addiu      $s0, $s0, 0x1
  .L8000EB98:
    /* F798 8000EB98 1616FFEB */  bne        $s0, $s6, .L8000EB48
    /* F79C 8000EB9C 2631002C */   addiu     $s1, $s1, 0x2C
    /* F7A0 8000EBA0 8FBF0034 */  lw         $ra, 0x34($sp)
    /* F7A4 8000EBA4 8FB00018 */  lw         $s0, 0x18($sp)
    /* F7A8 8000EBA8 8FB1001C */  lw         $s1, 0x1C($sp)
    /* F7AC 8000EBAC 8FB20020 */  lw         $s2, 0x20($sp)
    /* F7B0 8000EBB0 8FB30024 */  lw         $s3, 0x24($sp)
    /* F7B4 8000EBB4 8FB40028 */  lw         $s4, 0x28($sp)
    /* F7B8 8000EBB8 8FB5002C */  lw         $s5, 0x2C($sp)
    /* F7BC 8000EBBC 8FB60030 */  lw         $s6, 0x30($sp)
    /* F7C0 8000EBC0 03E00008 */  jr         $ra
    /* F7C4 8000EBC4 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel fontDrawAllWindows

/* DKR 69% (s32_to_string). */
glabel fontIntToString
    /* F7C8 8000EBC8 04A10005 */  bgez       $a1, .L8000EBE0
    /* F7CC 8000EBCC 8C820000 */   lw        $v0, 0x0($a0)
    /* F7D0 8000EBD0 240E002D */  addiu      $t6, $zero, 0x2D
    /* F7D4 8000EBD4 A04E0000 */  sb         $t6, 0x0($v0)
    /* F7D8 8000EBD8 24420001 */  addiu      $v0, $v0, 0x1
    /* F7DC 8000EBDC 00052823 */  negu       $a1, $a1
  .L8000EBE0:
    /* F7E0 8000EBE0 3C078009 */  lui        $a3, %hi(D_8008C7E0)
    /* F7E4 8000EBE4 8CE7C7E0 */  lw         $a3, %lo(D_8008C7E0)($a3)
    /* F7E8 8000EBE8 00001825 */  or         $v1, $zero, $zero
    /* F7EC 8000EBEC 24060001 */  addiu      $a2, $zero, 0x1
    /* F7F0 8000EBF0 00A7082A */  slt        $at, $a1, $a3
    /* F7F4 8000EBF4 14200014 */  bnez       $at, .L8000EC48
    /* F7F8 8000EBF8 24090030 */   addiu     $t1, $zero, 0x30
    /* F7FC 8000EBFC 00A7001A */  div        $zero, $a1, $a3
    /* F800 8000EC00 00005812 */  mflo       $t3
    /* F804 8000EC04 25690030 */  addiu      $t1, $t3, 0x30
    /* F808 8000EC08 313800FF */  andi       $t8, $t1, 0xFF
    /* F80C 8000EC0C 01670019 */  multu      $t3, $a3
    /* F810 8000EC10 03004825 */  or         $t1, $t8, $zero
    /* F814 8000EC14 14E00002 */  bnez       $a3, .L8000EC20
    /* F818 8000EC18 00000000 */   nop
    /* F81C 8000EC1C 0007000D */  break      7
  .L8000EC20:
    /* F820 8000EC20 2401FFFF */  addiu      $at, $zero, -0x1
    /* F824 8000EC24 14E10004 */  bne        $a3, $at, .L8000EC38
    /* F828 8000EC28 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* F82C 8000EC2C 14A10002 */  bne        $a1, $at, .L8000EC38
    /* F830 8000EC30 00000000 */   nop
    /* F834 8000EC34 0006000D */  break      6
  .L8000EC38:
    /* F838 8000EC38 00007812 */  mflo       $t7
    /* F83C 8000EC3C 00AF2823 */  subu       $a1, $a1, $t7
    /* F840 8000EC40 01605025 */  or         $t2, $t3, $zero
    /* F844 8000EC44 24030001 */  addiu      $v1, $zero, 0x1
  .L8000EC48:
    /* F848 8000EC48 10600003 */  beqz       $v1, .L8000EC58
    /* F84C 8000EC4C 0006C880 */   sll       $t9, $a2, 2
    /* F850 8000EC50 A0490000 */  sb         $t1, 0x0($v0)
    /* F854 8000EC54 24420001 */  addiu      $v0, $v0, 0x1
  .L8000EC58:
    /* F858 8000EC58 3C0D8009 */  lui        $t5, %hi(D_8008C7E0)
    /* F85C 8000EC5C 25ADC7E0 */  addiu      $t5, $t5, %lo(D_8008C7E0)
    /* F860 8000EC60 3C0C8009 */  lui        $t4, %hi(D_8008C804)
    /* F864 8000EC64 258CC804 */  addiu      $t4, $t4, %lo(D_8008C804)
    /* F868 8000EC68 032D4021 */  addu       $t0, $t9, $t5
    /* F86C 8000EC6C 8D060000 */  lw         $a2, 0x0($t0)
  .L8000EC70:
    /* F870 8000EC70 24090030 */  addiu      $t1, $zero, 0x30
    /* F874 8000EC74 00A6082A */  slt        $at, $a1, $a2
    /* F878 8000EC78 14200015 */  bnez       $at, .L8000ECD0
    /* F87C 8000EC7C 00C03825 */   or        $a3, $a2, $zero
    /* F880 8000EC80 00A6001A */  div        $zero, $a1, $a2
    /* F884 8000EC84 00003812 */  mflo       $a3
    /* F888 8000EC88 24E90030 */  addiu      $t1, $a3, 0x30
    /* F88C 8000EC8C 14C00002 */  bnez       $a2, .L8000EC98
    /* F890 8000EC90 00000000 */   nop
    /* F894 8000EC94 0007000D */  break      7
  .L8000EC98:
    /* F898 8000EC98 2401FFFF */  addiu      $at, $zero, -0x1
    /* F89C 8000EC9C 14C10004 */  bne        $a2, $at, .L8000ECB0
    /* F8A0 8000ECA0 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* F8A4 8000ECA4 14A10002 */  bne        $a1, $at, .L8000ECB0
    /* F8A8 8000ECA8 00000000 */   nop
    /* F8AC 8000ECAC 0006000D */  break      6
  .L8000ECB0:
    /* F8B0 8000ECB0 00E60019 */  multu      $a3, $a2
    /* F8B4 8000ECB4 312F00FF */  andi       $t7, $t1, 0xFF
    /* F8B8 8000ECB8 00E05025 */  or         $t2, $a3, $zero
    /* F8BC 8000ECBC 01E04825 */  or         $t1, $t7, $zero
    /* F8C0 8000ECC0 24030001 */  addiu      $v1, $zero, 0x1
    /* F8C4 8000ECC4 00007012 */  mflo       $t6
    /* F8C8 8000ECC8 00AE2823 */  subu       $a1, $a1, $t6
    /* F8CC 8000ECCC 00000000 */  nop
  .L8000ECD0:
    /* F8D0 8000ECD0 50600004 */  beql       $v1, $zero, .L8000ECE4
    /* F8D4 8000ECD4 8D070004 */   lw        $a3, 0x4($t0)
    /* F8D8 8000ECD8 A0490000 */  sb         $t1, 0x0($v0)
    /* F8DC 8000ECDC 24420001 */  addiu      $v0, $v0, 0x1
    /* F8E0 8000ECE0 8D070004 */  lw         $a3, 0x4($t0)
  .L8000ECE4:
    /* F8E4 8000ECE4 24090030 */  addiu      $t1, $zero, 0x30
    /* F8E8 8000ECE8 00A7082A */  slt        $at, $a1, $a3
    /* F8EC 8000ECEC 14200014 */  bnez       $at, .L8000ED40
    /* F8F0 8000ECF0 00000000 */   nop
    /* F8F4 8000ECF4 00A7001A */  div        $zero, $a1, $a3
    /* F8F8 8000ECF8 00005812 */  mflo       $t3
    /* F8FC 8000ECFC 25690030 */  addiu      $t1, $t3, 0x30
    /* F900 8000ED00 313900FF */  andi       $t9, $t1, 0xFF
    /* F904 8000ED04 01670019 */  multu      $t3, $a3
    /* F908 8000ED08 03204825 */  or         $t1, $t9, $zero
    /* F90C 8000ED0C 14E00002 */  bnez       $a3, .L8000ED18
    /* F910 8000ED10 00000000 */   nop
    /* F914 8000ED14 0007000D */  break      7
  .L8000ED18:
    /* F918 8000ED18 2401FFFF */  addiu      $at, $zero, -0x1
    /* F91C 8000ED1C 14E10004 */  bne        $a3, $at, .L8000ED30
    /* F920 8000ED20 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* F924 8000ED24 14A10002 */  bne        $a1, $at, .L8000ED30
    /* F928 8000ED28 00000000 */   nop
    /* F92C 8000ED2C 0006000D */  break      6
  .L8000ED30:
    /* F930 8000ED30 0000C012 */  mflo       $t8
    /* F934 8000ED34 00B82823 */  subu       $a1, $a1, $t8
    /* F938 8000ED38 01605025 */  or         $t2, $t3, $zero
    /* F93C 8000ED3C 24030001 */  addiu      $v1, $zero, 0x1
  .L8000ED40:
    /* F940 8000ED40 50600004 */  beql       $v1, $zero, .L8000ED54
    /* F944 8000ED44 8D070008 */   lw        $a3, 0x8($t0)
    /* F948 8000ED48 A0490000 */  sb         $t1, 0x0($v0)
    /* F94C 8000ED4C 24420001 */  addiu      $v0, $v0, 0x1
    /* F950 8000ED50 8D070008 */  lw         $a3, 0x8($t0)
  .L8000ED54:
    /* F954 8000ED54 24090030 */  addiu      $t1, $zero, 0x30
    /* F958 8000ED58 00A7082A */  slt        $at, $a1, $a3
    /* F95C 8000ED5C 14200014 */  bnez       $at, .L8000EDB0
    /* F960 8000ED60 00000000 */   nop
    /* F964 8000ED64 00A7001A */  div        $zero, $a1, $a3
    /* F968 8000ED68 00005812 */  mflo       $t3
    /* F96C 8000ED6C 25690030 */  addiu      $t1, $t3, 0x30
    /* F970 8000ED70 312E00FF */  andi       $t6, $t1, 0xFF
    /* F974 8000ED74 01670019 */  multu      $t3, $a3
    /* F978 8000ED78 01C04825 */  or         $t1, $t6, $zero
    /* F97C 8000ED7C 14E00002 */  bnez       $a3, .L8000ED88
    /* F980 8000ED80 00000000 */   nop
    /* F984 8000ED84 0007000D */  break      7
  .L8000ED88:
    /* F988 8000ED88 2401FFFF */  addiu      $at, $zero, -0x1
    /* F98C 8000ED8C 14E10004 */  bne        $a3, $at, .L8000EDA0
    /* F990 8000ED90 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* F994 8000ED94 14A10002 */  bne        $a1, $at, .L8000EDA0
    /* F998 8000ED98 00000000 */   nop
    /* F99C 8000ED9C 0006000D */  break      6
  .L8000EDA0:
    /* F9A0 8000EDA0 00006812 */  mflo       $t5
    /* F9A4 8000EDA4 00AD2823 */  subu       $a1, $a1, $t5
    /* F9A8 8000EDA8 01605025 */  or         $t2, $t3, $zero
    /* F9AC 8000EDAC 24030001 */  addiu      $v1, $zero, 0x1
  .L8000EDB0:
    /* F9B0 8000EDB0 50600004 */  beql       $v1, $zero, .L8000EDC4
    /* F9B4 8000EDB4 8D07000C */   lw        $a3, 0xC($t0)
    /* F9B8 8000EDB8 A0490000 */  sb         $t1, 0x0($v0)
    /* F9BC 8000EDBC 24420001 */  addiu      $v0, $v0, 0x1
    /* F9C0 8000EDC0 8D07000C */  lw         $a3, 0xC($t0)
  .L8000EDC4:
    /* F9C4 8000EDC4 25080010 */  addiu      $t0, $t0, 0x10
    /* F9C8 8000EDC8 24090030 */  addiu      $t1, $zero, 0x30
    /* F9CC 8000EDCC 00A7082A */  slt        $at, $a1, $a3
    /* F9D0 8000EDD0 14200014 */  bnez       $at, .L8000EE24
    /* F9D4 8000EDD4 00000000 */   nop
    /* F9D8 8000EDD8 00A7001A */  div        $zero, $a1, $a3
    /* F9DC 8000EDDC 00005812 */  mflo       $t3
    /* F9E0 8000EDE0 25690030 */  addiu      $t1, $t3, 0x30
    /* F9E4 8000EDE4 313800FF */  andi       $t8, $t1, 0xFF
    /* F9E8 8000EDE8 01670019 */  multu      $t3, $a3
    /* F9EC 8000EDEC 03004825 */  or         $t1, $t8, $zero
    /* F9F0 8000EDF0 14E00002 */  bnez       $a3, .L8000EDFC
    /* F9F4 8000EDF4 00000000 */   nop
    /* F9F8 8000EDF8 0007000D */  break      7
  .L8000EDFC:
    /* F9FC 8000EDFC 2401FFFF */  addiu      $at, $zero, -0x1
    /* FA00 8000EE00 14E10004 */  bne        $a3, $at, .L8000EE14
    /* FA04 8000EE04 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* FA08 8000EE08 14A10002 */  bne        $a1, $at, .L8000EE14
    /* FA0C 8000EE0C 00000000 */   nop
    /* FA10 8000EE10 0006000D */  break      6
  .L8000EE14:
    /* FA14 8000EE14 00007812 */  mflo       $t7
    /* FA18 8000EE18 00AF2823 */  subu       $a1, $a1, $t7
    /* FA1C 8000EE1C 01605025 */  or         $t2, $t3, $zero
    /* FA20 8000EE20 24030001 */  addiu      $v1, $zero, 0x1
  .L8000EE24:
    /* FA24 8000EE24 10600003 */  beqz       $v1, .L8000EE34
    /* FA28 8000EE28 00000000 */   nop
    /* FA2C 8000EE2C A0490000 */  sb         $t1, 0x0($v0)
    /* FA30 8000EE30 24420001 */  addiu      $v0, $v0, 0x1
  .L8000EE34:
    /* FA34 8000EE34 550CFF8E */  bnel       $t0, $t4, .L8000EC70
    /* FA38 8000EE38 8D060000 */   lw        $a2, 0x0($t0)
    /* FA3C 8000EE3C 24B90030 */  addiu      $t9, $a1, 0x30
    /* FA40 8000EE40 A0590000 */  sb         $t9, 0x0($v0)
    /* FA44 8000EE44 24420001 */  addiu      $v0, $v0, 0x1
    /* FA48 8000EE48 AC820000 */  sw         $v0, 0x0($a0)
    /* FA4C 8000EE4C 03E00008 */  jr         $ra
    /* FA50 8000EE50 00000000 */   nop
endlabel fontIntToString

/* DKR 77% (render_fill_rectangle). */
glabel fontFillRect
    /* FA54 8000EE54 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* FA58 8000EE58 AFBF0014 */  sw         $ra, 0x14($sp)
    /* FA5C 8000EE5C AFA40018 */  sw         $a0, 0x18($sp)
    /* FA60 8000EE60 AFA70024 */  sw         $a3, 0x24($sp)
    /* FA64 8000EE64 AFA5001C */  sw         $a1, 0x1C($sp)
    /* FA68 8000EE68 0C0175B2 */  jal        viGetSize
    /* FA6C 8000EE6C AFA60020 */   sw        $a2, 0x20($sp)
    /* FA70 8000EE70 8FA70024 */  lw         $a3, 0x24($sp)
    /* FA74 8000EE74 8FA5001C */  lw         $a1, 0x1C($sp)
    /* FA78 8000EE78 8FA60020 */  lw         $a2, 0x20($sp)
    /* FA7C 8000EE7C 04E00022 */  bltz       $a3, .L8000EF08
    /* FA80 8000EE80 8FA80018 */   lw        $t0, 0x18($sp)
    /* FA84 8000EE84 304EFFFF */  andi       $t6, $v0, 0xFFFF
    /* FA88 8000EE88 00AE082B */  sltu       $at, $a1, $t6
    /* FA8C 8000EE8C 1020001E */  beqz       $at, .L8000EF08
    /* FA90 8000EE90 8FA40028 */   lw        $a0, 0x28($sp)
    /* FA94 8000EE94 0480001C */  bltz       $a0, .L8000EF08
    /* FA98 8000EE98 00027C02 */   srl       $t7, $v0, 16
    /* FA9C 8000EE9C 00CF082B */  sltu       $at, $a2, $t7
    /* FAA0 8000EEA0 10200019 */  beqz       $at, .L8000EF08
    /* FAA4 8000EEA4 30F903FF */   andi      $t9, $a3, 0x3FF
    /* FAA8 8000EEA8 04A10002 */  bgez       $a1, .L8000EEB4
    /* FAAC 8000EEAC 00194B80 */   sll       $t1, $t9, 14
    /* FAB0 8000EEB0 00002825 */  or         $a1, $zero, $zero
  .L8000EEB4:
    /* FAB4 8000EEB4 04C10002 */  bgez       $a2, .L8000EEC0
    /* FAB8 8000EEB8 3C01F600 */   lui       $at, (0xF6000000 >> 16)
    /* FABC 8000EEBC 00003025 */  or         $a2, $zero, $zero
  .L8000EEC0:
    /* FAC0 8000EEC0 8D030000 */  lw         $v1, 0x0($t0)
    /* FAC4 8000EEC4 01215025 */  or         $t2, $t1, $at
    /* FAC8 8000EEC8 308B03FF */  andi       $t3, $a0, 0x3FF
    /* FACC 8000EECC 24780008 */  addiu      $t8, $v1, 0x8
    /* FAD0 8000EED0 AD180000 */  sw         $t8, 0x0($t0)
    /* FAD4 8000EED4 30D803FF */  andi       $t8, $a2, 0x3FF
    /* FAD8 8000EED8 30AE03FF */  andi       $t6, $a1, 0x3FF
    /* FADC 8000EEDC 000E7B80 */  sll        $t7, $t6, 14
    /* FAE0 8000EEE0 0018C880 */  sll        $t9, $t8, 2
    /* FAE4 8000EEE4 000B6080 */  sll        $t4, $t3, 2
    /* FAE8 8000EEE8 014C6825 */  or         $t5, $t2, $t4
    /* FAEC 8000EEEC 01F94825 */  or         $t1, $t7, $t9
    /* FAF0 8000EEF0 AC690004 */  sw         $t1, 0x4($v1)
    /* FAF4 8000EEF4 AC6D0000 */  sw         $t5, 0x0($v1)
    /* FAF8 8000EEF8 3C0A8009 */  lui        $t2, %hi(D_80092A90)
    /* FAFC 8000EEFC 8D4A2A90 */  lw         $t2, %lo(D_80092A90)($t2)
    /* FB00 8000EF00 240B0001 */  addiu      $t3, $zero, 0x1
    /* FB04 8000EF04 A14B0028 */  sb         $t3, 0x28($t2)
  .L8000EF08:
    /* FB08 8000EF08 8FBF0014 */  lw         $ra, 0x14($sp)
    /* FB0C 8000EF0C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* FB10 8000EF10 03E00008 */  jr         $ra
    /* FB14 8000EF14 00000000 */   nop
endlabel fontFillRect

/* Draws the frame, background and texts of one window. */
glabel fontDrawWindow
    /* FB18 8000EF18 27BDFE88 */  addiu      $sp, $sp, -0x178
    /* FB1C 8000EF1C AFB30030 */  sw         $s3, 0x30($sp)
    /* FB20 8000EF20 00809825 */  or         $s3, $a0, $zero
    /* FB24 8000EF24 AFBF0034 */  sw         $ra, 0x34($sp)
    /* FB28 8000EF28 AFB2002C */  sw         $s2, 0x2C($sp)
    /* FB2C 8000EF2C AFB10028 */  sw         $s1, 0x28($sp)
    /* FB30 8000EF30 AFB00024 */  sw         $s0, 0x24($sp)
    /* FB34 8000EF34 F7B40018 */  sdc1       $f20, 0x18($sp)
    /* FB38 8000EF38 AFA5017C */  sw         $a1, 0x17C($sp)
    /* FB3C 8000EF3C AFA60180 */  sw         $a2, 0x180($sp)
    /* FB40 8000EF40 04E000E1 */  bltz       $a3, .L8000F2C8
    /* FB44 8000EF44 28E10008 */   slti      $at, $a3, 0x8
    /* FB48 8000EF48 102000DF */  beqz       $at, .L8000F2C8
    /* FB4C 8000EF4C 00077080 */   sll       $t6, $a3, 2
    /* FB50 8000EF50 01C77023 */  subu       $t6, $t6, $a3
    /* FB54 8000EF54 3C0F800A */  lui        $t7, %hi(D_800A7D38)
    /* FB58 8000EF58 8DEF7D38 */  lw         $t7, %lo(D_800A7D38)($t7)
    /* FB5C 8000EF5C 000E7080 */  sll        $t6, $t6, 2
    /* FB60 8000EF60 01C77023 */  subu       $t6, $t6, $a3
    /* FB64 8000EF64 000E7080 */  sll        $t6, $t6, 2
    /* FB68 8000EF68 01CF8821 */  addu       $s1, $t6, $t7
    /* FB6C 8000EF6C 92380013 */  lbu        $t8, 0x13($s1)
    /* FB70 8000EF70 3C19D900 */  lui        $t9, (0xD9000000 >> 16)
    /* FB74 8000EF74 53000098 */  beql       $t8, $zero, .L8000F1D8
    /* FB78 8000EF78 8E300028 */   lw        $s0, 0x28($s1)
    /* FB7C 8000EF7C 8E620000 */  lw         $v0, 0x0($s3)
    /* FB80 8000EF80 3C090020 */  lui        $t1, (0x200004 >> 16)
    /* FB84 8000EF84 35290004 */  ori        $t1, $t1, (0x200004 & 0xFFFF)
    /* FB88 8000EF88 AC490004 */  sw         $t1, 0x4($v0)
    /* FB8C 8000EF8C AC590000 */  sw         $t9, 0x0($v0)
    /* FB90 8000EF90 0C010484 */  jal        dlSetGeometryMode
    /* FB94 8000EF94 02602025 */   or        $a0, $s3, $zero
    /* FB98 8000EF98 8E620000 */  lw         $v0, 0x0($s3)
    /* FB9C 8000EF9C 3C0AFCFF */  lui        $t2, (0xFCFFFFFF >> 16)
    /* FBA0 8000EFA0 3C0BFFFE */  lui        $t3, (0xFFFEFB7D >> 16)
    /* FBA4 8000EFA4 356BFB7D */  ori        $t3, $t3, (0xFFFEFB7D & 0xFFFF)
    /* FBA8 8000EFA8 354AFFFF */  ori        $t2, $t2, (0xFCFFFFFF & 0xFFFF)
    /* FBAC 8000EFAC AC4A0000 */  sw         $t2, 0x0($v0)
    /* FBB0 8000EFB0 AC4B0004 */  sw         $t3, 0x4($v0)
    /* FBB4 8000EFB4 0C010410 */  jal        dlSetCombine
    /* FBB8 8000EFB8 02602025 */   or        $a0, $s3, $zero
    /* FBBC 8000EFBC 8E620000 */  lw         $v0, 0x0($s3)
    /* FBC0 8000EFC0 3C0CEF00 */  lui        $t4, (0xEF000C00 >> 16)
    /* FBC4 8000EFC4 3C0D0050 */  lui        $t5, (0x504240 >> 16)
    /* FBC8 8000EFC8 35AD4240 */  ori        $t5, $t5, (0x504240 & 0xFFFF)
    /* FBCC 8000EFCC 358C0C00 */  ori        $t4, $t4, (0xEF000C00 & 0xFFFF)
    /* FBD0 8000EFD0 AC4C0000 */  sw         $t4, 0x0($v0)
    /* FBD4 8000EFD4 AC4D0004 */  sw         $t5, 0x4($v0)
    /* FBD8 8000EFD8 0C010446 */  jal        dlSetOtherMode
    /* FBDC 8000EFDC 02602025 */   or        $a0, $s3, $zero
    /* FBE0 8000EFE0 02602025 */  or         $a0, $s3, $zero
    /* FBE4 8000EFE4 00002825 */  or         $a1, $zero, $zero
    /* FBE8 8000EFE8 00003025 */  or         $a2, $zero, $zero
    /* FBEC 8000EFEC 00003825 */  or         $a3, $zero, $zero
    /* FBF0 8000EFF0 0C010520 */  jal        dlSetEnvColour
    /* FBF4 8000EFF4 AFA00010 */   sw        $zero, 0x10($sp)
    /* FBF8 8000EFF8 86220008 */  lh         $v0, 0x8($s1)
    /* FBFC 8000EFFC 86280004 */  lh         $t0, 0x4($s1)
    /* FC00 8000F000 02602025 */  or         $a0, $s3, $zero
    /* FC04 8000F004 00487023 */  subu       $t6, $v0, $t0
    /* FC08 8000F008 29C1000A */  slti       $at, $t6, 0xA
    /* FC0C 8000F00C 14200009 */  bnez       $at, .L8000F034
    /* FC10 8000F010 2505FFFE */   addiu     $a1, $t0, -0x2
    /* FC14 8000F014 8623000A */  lh         $v1, 0xA($s1)
    /* FC18 8000F018 86300006 */  lh         $s0, 0x6($s1)
    /* FC1C 8000F01C 25070002 */  addiu      $a3, $t0, 0x2
    /* FC20 8000F020 2469FFFE */  addiu      $t1, $v1, -0x2
    /* FC24 8000F024 00707823 */  subu       $t7, $v1, $s0
    /* FC28 8000F028 29E1000A */  slti       $at, $t7, 0xA
    /* FC2C 8000F02C 1020000A */  beqz       $at, .L8000F058
    /* FC30 8000F030 26060002 */   addiu     $a2, $s0, 0x2
  .L8000F034:
    /* FC34 8000F034 8638000A */  lh         $t8, 0xA($s1)
    /* FC38 8000F038 86260006 */  lh         $a2, 0x6($s1)
    /* FC3C 8000F03C 24470002 */  addiu      $a3, $v0, 0x2
    /* FC40 8000F040 27190002 */  addiu      $t9, $t8, 0x2
    /* FC44 8000F044 AFB90010 */  sw         $t9, 0x10($sp)
    /* FC48 8000F048 0C003B95 */  jal        fontFillRect
    /* FC4C 8000F04C 24C6FFFE */   addiu     $a2, $a2, -0x2
    /* FC50 8000F050 10000024 */  b          .L8000F0E4
    /* FC54 8000F054 922E0013 */   lbu       $t6, 0x13($s1)
  .L8000F058:
    /* FC58 8000F058 02602025 */  or         $a0, $s3, $zero
    /* FC5C 8000F05C 2505FFFE */  addiu      $a1, $t0, -0x2
    /* FC60 8000F060 0C003B95 */  jal        fontFillRect
    /* FC64 8000F064 AFA90010 */   sw        $t1, 0x10($sp)
    /* FC68 8000F068 86300006 */  lh         $s0, 0x6($s1)
    /* FC6C 8000F06C 86250004 */  lh         $a1, 0x4($s1)
    /* FC70 8000F070 86270008 */  lh         $a3, 0x8($s1)
    /* FC74 8000F074 260A0002 */  addiu      $t2, $s0, 0x2
    /* FC78 8000F078 AFAA0010 */  sw         $t2, 0x10($sp)
    /* FC7C 8000F07C 02602025 */  or         $a0, $s3, $zero
    /* FC80 8000F080 2606FFFE */  addiu      $a2, $s0, -0x2
    /* FC84 8000F084 24A5FFFE */  addiu      $a1, $a1, -0x2
    /* FC88 8000F088 0C003B95 */  jal        fontFillRect
    /* FC8C 8000F08C 24E70002 */   addiu     $a3, $a3, 0x2
    /* FC90 8000F090 862B000A */  lh         $t3, 0xA($s1)
    /* FC94 8000F094 86220008 */  lh         $v0, 0x8($s1)
    /* FC98 8000F098 86260006 */  lh         $a2, 0x6($s1)
    /* FC9C 8000F09C 256CFFFE */  addiu      $t4, $t3, -0x2
    /* FCA0 8000F0A0 AFAC0010 */  sw         $t4, 0x10($sp)
    /* FCA4 8000F0A4 02602025 */  or         $a0, $s3, $zero
    /* FCA8 8000F0A8 2445FFFE */  addiu      $a1, $v0, -0x2
    /* FCAC 8000F0AC 24470002 */  addiu      $a3, $v0, 0x2
    /* FCB0 8000F0B0 0C003B95 */  jal        fontFillRect
    /* FCB4 8000F0B4 24C60002 */   addiu     $a2, $a2, 0x2
    /* FCB8 8000F0B8 8623000A */  lh         $v1, 0xA($s1)
    /* FCBC 8000F0BC 86250004 */  lh         $a1, 0x4($s1)
    /* FCC0 8000F0C0 86270008 */  lh         $a3, 0x8($s1)
    /* FCC4 8000F0C4 246D0002 */  addiu      $t5, $v1, 0x2
    /* FCC8 8000F0C8 AFAD0010 */  sw         $t5, 0x10($sp)
    /* FCCC 8000F0CC 02602025 */  or         $a0, $s3, $zero
    /* FCD0 8000F0D0 2466FFFE */  addiu      $a2, $v1, -0x2
    /* FCD4 8000F0D4 24A5FFFE */  addiu      $a1, $a1, -0x2
    /* FCD8 8000F0D8 0C003B95 */  jal        fontFillRect
    /* FCDC 8000F0DC 24E70002 */   addiu     $a3, $a3, 0x2
    /* FCE0 8000F0E0 922E0013 */  lbu        $t6, 0x13($s1)
  .L8000F0E4:
    /* FCE4 8000F0E4 92250010 */  lbu        $a1, 0x10($s1)
    /* FCE8 8000F0E8 92260011 */  lbu        $a2, 0x11($s1)
    /* FCEC 8000F0EC 92270012 */  lbu        $a3, 0x12($s1)
    /* FCF0 8000F0F0 02602025 */  or         $a0, $s3, $zero
    /* FCF4 8000F0F4 0C010520 */  jal        dlSetEnvColour
    /* FCF8 8000F0F8 AFAE0010 */   sw        $t6, 0x10($sp)
    /* FCFC 8000F0FC 862F000A */  lh         $t7, 0xA($s1)
    /* FD00 8000F100 86380006 */  lh         $t8, 0x6($s1)
    /* FD04 8000F104 00009025 */  or         $s2, $zero, $zero
    /* FD08 8000F108 0C017598 */  jal        viGetMode
    /* FD0C 8000F10C 01F88023 */   subu      $s0, $t7, $t8
    /* FD10 8000F110 24010003 */  addiu      $at, $zero, 0x3
    /* FD14 8000F114 14410007 */  bne        $v0, $at, .L8000F134
    /* FD18 8000F118 3C0E8009 */   lui       $t6, %hi(D_8008C804)
    /* FD1C 8000F11C 86390004 */  lh         $t9, 0x4($s1)
    /* FD20 8000F120 862A0008 */  lh         $t2, 0x8($s1)
    /* FD24 8000F124 27290060 */  addiu      $t1, $t9, 0x60
    /* FD28 8000F128 254B0060 */  addiu      $t3, $t2, 0x60
    /* FD2C 8000F12C A6290004 */  sh         $t1, 0x4($s1)
    /* FD30 8000F130 A62B0008 */  sh         $t3, 0x8($s1)
  .L8000F134:
    /* FD34 8000F134 2A010009 */  slti       $at, $s0, 0x9
    /* FD38 8000F138 10200005 */  beqz       $at, .L8000F150
    /* FD3C 8000F13C 25CEC804 */   addiu     $t6, $t6, %lo(D_8008C804)
    /* FD40 8000F140 00106080 */  sll        $t4, $s0, 2
    /* FD44 8000F144 01906021 */  addu       $t4, $t4, $s0
    /* FD48 8000F148 240D002D */  addiu      $t5, $zero, 0x2D
    /* FD4C 8000F14C 01AC9023 */  subu       $s2, $t5, $t4
  .L8000F150:
    /* FD50 8000F150 024E8021 */  addu       $s0, $s2, $t6
    /* FD54 8000F154 82020000 */  lb         $v0, 0x0($s0)
    /* FD58 8000F158 0442001F */  bltzl      $v0, .L8000F1D8
    /* FD5C 8000F15C 8E300028 */   lw        $s0, 0x28($s1)
    /* FD60 8000F160 82180001 */  lb         $t8, 0x1($s0)
  .L8000F164:
    /* FD64 8000F164 862F0004 */  lh         $t7, 0x4($s1)
    /* FD68 8000F168 02602025 */  or         $a0, $s3, $zero
    /* FD6C 8000F16C 13000005 */  beqz       $t8, .L8000F184
    /* FD70 8000F170 004F2821 */   addu      $a1, $v0, $t7
    /* FD74 8000F174 82190002 */  lb         $t9, 0x2($s0)
    /* FD78 8000F178 8629000A */  lh         $t1, 0xA($s1)
    /* FD7C 8000F17C 10000004 */  b          .L8000F190
    /* FD80 8000F180 03293021 */   addu      $a2, $t9, $t1
  .L8000F184:
    /* FD84 8000F184 820A0002 */  lb         $t2, 0x2($s0)
    /* FD88 8000F188 862B0006 */  lh         $t3, 0x6($s1)
    /* FD8C 8000F18C 014B3021 */  addu       $a2, $t2, $t3
  .L8000F190:
    /* FD90 8000F190 820C0003 */  lb         $t4, 0x3($s0)
    /* FD94 8000F194 862D0008 */  lh         $t5, 0x8($s1)
    /* FD98 8000F198 11800005 */  beqz       $t4, .L8000F1B0
    /* FD9C 8000F19C 01A23823 */   subu      $a3, $t5, $v0
    /* FDA0 8000F1A0 820E0004 */  lb         $t6, 0x4($s0)
    /* FDA4 8000F1A4 862F000A */  lh         $t7, 0xA($s1)
    /* FDA8 8000F1A8 10000004 */  b          .L8000F1BC
    /* FDAC 8000F1AC 01CF1021 */   addu      $v0, $t6, $t7
  .L8000F1B0:
    /* FDB0 8000F1B0 82180004 */  lb         $t8, 0x4($s0)
    /* FDB4 8000F1B4 86390006 */  lh         $t9, 0x6($s1)
    /* FDB8 8000F1B8 03191021 */  addu       $v0, $t8, $t9
  .L8000F1BC:
    /* FDBC 8000F1BC 0C003B95 */  jal        fontFillRect
    /* FDC0 8000F1C0 AFA20010 */   sw        $v0, 0x10($sp)
    /* FDC4 8000F1C4 82020005 */  lb         $v0, 0x5($s0)
    /* FDC8 8000F1C8 26100005 */  addiu      $s0, $s0, 0x5
    /* FDCC 8000F1CC 0443FFE5 */  bgezl      $v0, .L8000F164
    /* FDD0 8000F1D0 82180001 */   lb        $t8, 0x1($s0)
    /* FDD4 8000F1D4 8E300028 */  lw         $s0, 0x28($s1)
  .L8000F1D8:
    /* FDD8 8000F1D8 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* FDDC 8000F1DC 5200003B */  beql       $s0, $zero, .L8000F2CC
    /* FDE0 8000F1E0 8FBF0034 */   lw        $ra, 0x34($sp)
    /* FDE4 8000F1E4 4481A000 */  mtc1       $at, $f20
    /* FDE8 8000F1E8 27B20060 */  addiu      $s2, $sp, 0x60
    /* FDEC 8000F1EC 86090008 */  lh         $t1, 0x8($s0)
  .L8000F1F0:
    /* FDF0 8000F1F0 860A000C */  lh         $t2, 0xC($s0)
    /* FDF4 8000F1F4 02402825 */  or         $a1, $s2, $zero
    /* FDF8 8000F1F8 012A5821 */  addu       $t3, $t1, $t2
    /* FDFC 8000F1FC A62B0000 */  sh         $t3, 0x0($s1)
    /* FE00 8000F200 860C000E */  lh         $t4, 0xE($s0)
    /* FE04 8000F204 860D000A */  lh         $t5, 0xA($s0)
    /* FE08 8000F208 01AC7021 */  addu       $t6, $t5, $t4
    /* FE0C 8000F20C A62E0002 */  sh         $t6, 0x2($s1)
    /* FE10 8000F210 920F0010 */  lbu        $t7, 0x10($s0)
    /* FE14 8000F214 A22F0014 */  sb         $t7, 0x14($s1)
    /* FE18 8000F218 92180011 */  lbu        $t8, 0x11($s0)
    /* FE1C 8000F21C A2380015 */  sb         $t8, 0x15($s1)
    /* FE20 8000F220 92190012 */  lbu        $t9, 0x12($s0)
    /* FE24 8000F224 A2390016 */  sb         $t9, 0x16($s1)
    /* FE28 8000F228 92090013 */  lbu        $t1, 0x13($s0)
    /* FE2C 8000F22C A2290017 */  sb         $t1, 0x17($s1)
    /* FE30 8000F230 920A0014 */  lbu        $t2, 0x14($s0)
    /* FE34 8000F234 A22A0018 */  sb         $t2, 0x18($s1)
    /* FE38 8000F238 920B0015 */  lbu        $t3, 0x15($s0)
    /* FE3C 8000F23C A22B0019 */  sb         $t3, 0x19($s1)
    /* FE40 8000F240 920D0016 */  lbu        $t5, 0x16($s0)
    /* FE44 8000F244 A22D001A */  sb         $t5, 0x1A($s1)
    /* FE48 8000F248 920C0017 */  lbu        $t4, 0x17($s0)
    /* FE4C 8000F24C A22C001B */  sb         $t4, 0x1B($s1)
    /* FE50 8000F250 920E0018 */  lbu        $t6, 0x18($s0)
    /* FE54 8000F254 A22E001C */  sb         $t6, 0x1C($s1)
    /* FE58 8000F258 920F0019 */  lbu        $t7, 0x19($s0)
    /* FE5C 8000F25C A22F001D */  sb         $t7, 0x1D($s1)
    /* FE60 8000F260 C6040020 */  lwc1       $f4, 0x20($s0)
    /* FE64 8000F264 E6240020 */  swc1       $f4, 0x20($s1)
    /* FE68 8000F268 92060001 */  lbu        $a2, 0x1($s0)
    /* FE6C 8000F26C 0C003CBA */  jal        fontInsertNumber
    /* FE70 8000F270 8E040004 */   lw        $a0, 0x4($s0)
    /* FE74 8000F274 9618001A */  lhu        $t8, 0x1A($s0)
    /* FE78 8000F278 02403025 */  or         $a2, $s2, $zero
    /* FE7C 8000F27C 02602025 */  or         $a0, $s3, $zero
    /* FE80 8000F280 33190001 */  andi       $t9, $t8, 0x1
    /* FE84 8000F284 13200007 */  beqz       $t9, .L8000F2A4
    /* FE88 8000F288 02202825 */   or        $a1, $s1, $zero
    /* FE8C 8000F28C 4407A000 */  mfc1       $a3, $f20
    /* FE90 8000F290 02602025 */  or         $a0, $s3, $zero
    /* FE94 8000F294 0C00375D */  jal        fontDrawStringWrapped
    /* FE98 8000F298 02202825 */   or        $a1, $s1, $zero
    /* FE9C 8000F29C 10000008 */  b          .L8000F2C0
    /* FEA0 8000F2A0 8E100024 */   lw        $s0, 0x24($s0)
  .L8000F2A4:
    /* FEA4 8000F2A4 9607001C */  lhu        $a3, 0x1C($s0)
    /* FEA8 8000F2A8 E7B40010 */  swc1       $f20, 0x10($sp)
    /* FEAC 8000F2AC 02403025 */  or         $a2, $s2, $zero
    /* FEB0 8000F2B0 30E90001 */  andi       $t1, $a3, 0x1
    /* FEB4 8000F2B4 0C003383 */  jal        fontDrawString
    /* FEB8 8000F2B8 01203825 */   or        $a3, $t1, $zero
    /* FEBC 8000F2BC 8E100024 */  lw         $s0, 0x24($s0)
  .L8000F2C0:
    /* FEC0 8000F2C0 5600FFCB */  bnel       $s0, $zero, .L8000F1F0
    /* FEC4 8000F2C4 86090008 */   lh        $t1, 0x8($s0)
  .L8000F2C8:
    /* FEC8 8000F2C8 8FBF0034 */  lw         $ra, 0x34($sp)
  .L8000F2CC:
    /* FECC 8000F2CC D7B40018 */  ldc1       $f20, 0x18($sp)
    /* FED0 8000F2D0 8FB00024 */  lw         $s0, 0x24($sp)
    /* FED4 8000F2D4 8FB10028 */  lw         $s1, 0x28($sp)
    /* FED8 8000F2D8 8FB2002C */  lw         $s2, 0x2C($sp)
    /* FEDC 8000F2DC 8FB30030 */  lw         $s3, 0x30($sp)
    /* FEE0 8000F2E0 03E00008 */  jr         $ra
    /* FEE4 8000F2E4 27BD0178 */   addiu     $sp, $sp, 0x178
endlabel fontDrawWindow

/* Copies a string and replaces each "~" with a number. */
glabel fontInsertNumber
    /* FEE8 8000F2E8 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* FEEC 8000F2EC AFB30020 */  sw         $s3, 0x20($sp)
    /* FEF0 8000F2F0 AFB00014 */  sw         $s0, 0x14($sp)
    /* FEF4 8000F2F4 00808025 */  or         $s0, $a0, $zero
    /* FEF8 8000F2F8 00C09825 */  or         $s3, $a2, $zero
    /* FEFC 8000F2FC AFBF0024 */  sw         $ra, 0x24($sp)
    /* FF00 8000F300 AFB2001C */  sw         $s2, 0x1C($sp)
    /* FF04 8000F304 AFB10018 */  sw         $s1, 0x18($sp)
    /* FF08 8000F308 AFA5002C */  sw         $a1, 0x2C($sp)
    /* FF0C 8000F30C 92020000 */  lbu        $v0, 0x0($s0)
    /* FF10 8000F310 27B2002C */  addiu      $s2, $sp, 0x2C
    /* FF14 8000F314 2411007E */  addiu      $s1, $zero, 0x7E
    /* FF18 8000F318 50400011 */  beql       $v0, $zero, .L8000F360
    /* FF1C 8000F31C 8FB9002C */   lw        $t9, 0x2C($sp)
  .L8000F320:
    /* FF20 8000F320 16220006 */  bne        $s1, $v0, .L8000F33C
    /* FF24 8000F324 8FAE002C */   lw        $t6, 0x2C($sp)
    /* FF28 8000F328 02402025 */  or         $a0, $s2, $zero
    /* FF2C 8000F32C 0C003AF2 */  jal        fontIntToString
    /* FF30 8000F330 02602825 */   or        $a1, $s3, $zero
    /* FF34 8000F334 10000006 */  b          .L8000F350
    /* FF38 8000F338 26100001 */   addiu     $s0, $s0, 0x1
  .L8000F33C:
    /* FF3C 8000F33C A1C20000 */  sb         $v0, 0x0($t6)
    /* FF40 8000F340 8FAF002C */  lw         $t7, 0x2C($sp)
    /* FF44 8000F344 26100001 */  addiu      $s0, $s0, 0x1
    /* FF48 8000F348 25F80001 */  addiu      $t8, $t7, 0x1
    /* FF4C 8000F34C AFB8002C */  sw         $t8, 0x2C($sp)
  .L8000F350:
    /* FF50 8000F350 92020000 */  lbu        $v0, 0x0($s0)
    /* FF54 8000F354 1440FFF2 */  bnez       $v0, .L8000F320
    /* FF58 8000F358 00000000 */   nop
    /* FF5C 8000F35C 8FB9002C */  lw         $t9, 0x2C($sp)
  .L8000F360:
    /* FF60 8000F360 A3200000 */  sb         $zero, 0x0($t9)
    /* FF64 8000F364 8FBF0024 */  lw         $ra, 0x24($sp)
    /* FF68 8000F368 8FB00014 */  lw         $s0, 0x14($sp)
    /* FF6C 8000F36C 8FB10018 */  lw         $s1, 0x18($sp)
    /* FF70 8000F370 8FB2001C */  lw         $s2, 0x1C($sp)
    /* FF74 8000F374 8FB30020 */  lw         $s3, 0x20($sp)
    /* FF78 8000F378 03E00008 */  jr         $ra
    /* FF7C 8000F37C 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel fontInsertNumber

/* Clears the menu variables; called by gameInit. */
glabel menuInit
    /* FF80 8000F380 44800000 */  mtc1       $zero, $f0
    /* FF84 8000F384 3C01800A */  lui        $at, %hi(D_800A7D54)
    /* FF88 8000F388 AC207D54 */  sw         $zero, %lo(D_800A7D54)($at)
    /* FF8C 8000F38C 3C01800A */  lui        $at, %hi(D_800A7D58)
    /* FF90 8000F390 AC207D58 */  sw         $zero, %lo(D_800A7D58)($at)
    /* FF94 8000F394 3C01800A */  lui        $at, %hi(D_800A7D5C)
    /* FF98 8000F398 AC207D5C */  sw         $zero, %lo(D_800A7D5C)($at)
    /* FF9C 8000F39C 3C01800A */  lui        $at, %hi(D_800A7D60)
    /* FFA0 8000F3A0 240EFFFF */  addiu      $t6, $zero, -0x1
    /* FFA4 8000F3A4 AC2E7D60 */  sw         $t6, %lo(D_800A7D60)($at)
    /* FFA8 8000F3A8 3C01800A */  lui        $at, %hi(D_800A7D64)
    /* FFAC 8000F3AC AC207D64 */  sw         $zero, %lo(D_800A7D64)($at)
    /* FFB0 8000F3B0 3C01800A */  lui        $at, %hi(D_800A7D80)
    /* FFB4 8000F3B4 AC207D80 */  sw         $zero, %lo(D_800A7D80)($at)
    /* FFB8 8000F3B8 3C01800A */  lui        $at, %hi(D_800A7D88)
    /* FFBC 8000F3BC AC207D88 */  sw         $zero, %lo(D_800A7D88)($at)
    /* FFC0 8000F3C0 3C01800A */  lui        $at, %hi(D_800A7D84)
    /* FFC4 8000F3C4 AC207D84 */  sw         $zero, %lo(D_800A7D84)($at)
    /* FFC8 8000F3C8 3C01800A */  lui        $at, %hi(D_800A7D94)
    /* FFCC 8000F3CC A0207D94 */  sb         $zero, %lo(D_800A7D94)($at)
    /* FFD0 8000F3D0 3C01800A */  lui        $at, %hi(D_800A7D78)
    /* FFD4 8000F3D4 240F0001 */  addiu      $t7, $zero, 0x1
    /* FFD8 8000F3D8 A02F7D78 */  sb         $t7, %lo(D_800A7D78)($at)
    /* FFDC 8000F3DC 3C01800A */  lui        $at, %hi(D_800A7D79)
    /* FFE0 8000F3E0 A0207D79 */  sb         $zero, %lo(D_800A7D79)($at)
    /* FFE4 8000F3E4 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* FFE8 8000F3E8 E4207D70 */  swc1       $f0, %lo(D_800A7D70)($at)
    /* FFEC 8000F3EC 3C01800A */  lui        $at, %hi(D_800A7D74)
    /* FFF0 8000F3F0 E4207D74 */  swc1       $f0, %lo(D_800A7D74)($at)
    /* FFF4 8000F3F4 3C01800A */  lui        $at, %hi(D_800A7D7C)
    /* FFF8 8000F3F8 AC207D7C */  sw         $zero, %lo(D_800A7D7C)($at)
    /* FFFC 8000F3FC 03E00008 */  jr         $ra
    /* 10000 8000F400 00000000 */   nop
endlabel menuInit

/* Remembers the number of the next menu, and changes at once if none is open. */
glabel menuRequest
    /* 10004 8000F404 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 10008 8000F408 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1000C 8000F40C 3C0E800A */  lui        $t6, %hi(D_800A7D84)
    /* 10010 8000F410 8DCE7D84 */  lw         $t6, %lo(D_800A7D84)($t6)
    /* 10014 8000F414 3C18800A */  lui        $t8, %hi(D_800A7D54)
    /* 10018 8000F418 508E0009 */  beql       $a0, $t6, .L8000F440
    /* 1001C 8000F41C 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 10020 8000F420 8F187D54 */  lw         $t8, %lo(D_800A7D54)($t8)
    /* 10024 8000F424 248F0001 */  addiu      $t7, $a0, 0x1
    /* 10028 8000F428 3C01800A */  lui        $at, %hi(D_800A7D80)
    /* 1002C 8000F42C 17000003 */  bnez       $t8, .L8000F43C
    /* 10030 8000F430 AC2F7D80 */   sw        $t7, %lo(D_800A7D80)($at)
    /* 10034 8000F434 0C003D1F */  jal        menuChange
    /* 10038 8000F438 00000000 */   nop
  .L8000F43C:
    /* 1003C 8000F43C 8FBF0014 */  lw         $ra, 0x14($sp)
  .L8000F440:
    /* 10040 8000F440 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 10044 8000F444 03E00008 */  jr         $ra
    /* 10048 8000F448 00000000 */   nop
endlabel menuRequest

/* returns the number of the current menu */
glabel menuGetCurrent
    /* 1004C 8000F44C 3C02800A */  lui        $v0, %hi(D_800A7D84)
    /* 10050 8000F450 8C427D84 */  lw         $v0, %lo(D_800A7D84)($v0)
    /* 10054 8000F454 03E00008 */  jr         $ra
    /* 10058 8000F458 00000000 */   nop
endlabel menuGetCurrent

/* returns the handle of the loaded menu DLL */
glabel menuGetDll
    /* 1005C 8000F45C 3C02800A */  lui        $v0, %hi(D_800A7D54)
    /* 10060 8000F460 8C427D54 */  lw         $v0, %lo(D_800A7D54)($v0)
    /* 10064 8000F464 03E00008 */  jr         $ra
    /* 10068 8000F468 00000000 */   nop
endlabel menuGetDll

/* returns the number of the menu before this one */
glabel menuGetPrevious
    /* 1006C 8000F46C 3C02800A */  lui        $v0, %hi(D_800A7D88)
    /* 10070 8000F470 8C427D88 */  lw         $v0, %lo(D_800A7D88)($v0)
    /* 10074 8000F474 03E00008 */  jr         $ra
    /* 10078 8000F478 00000000 */   nop
endlabel menuGetPrevious

/* Frees the current menu DLL and loads the requested one. */
glabel menuChange
    /* 1007C 8000F47C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 10080 8000F480 3C03800A */  lui        $v1, %hi(D_800A7D80)
    /* 10084 8000F484 24637D80 */  addiu      $v1, $v1, %lo(D_800A7D80)
    /* 10088 8000F488 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1008C 8000F48C 8C620000 */  lw         $v0, 0x0($v1)
    /* 10090 8000F490 24010002 */  addiu      $at, $zero, 0x2
    /* 10094 8000F494 10400033 */  beqz       $v0, .L8000F564
    /* 10098 8000F498 244EFFFF */   addiu     $t6, $v0, -0x1
    /* 1009C 8000F49C 15C10003 */  bne        $t6, $at, .L8000F4AC
    /* 100A0 8000F4A0 AC6E0000 */   sw        $t6, 0x0($v1)
    /* 100A4 8000F4A4 3C01800A */  lui        $at, %hi(D_800A7D50)
    /* 100A8 8000F4A8 AC207D50 */  sw         $zero, %lo(D_800A7D50)($at)
  .L8000F4AC:
    /* 100AC 8000F4AC 3C02800A */  lui        $v0, %hi(D_800A7D84)
    /* 100B0 8000F4B0 8C427D84 */  lw         $v0, %lo(D_800A7D84)($v0)
    /* 100B4 8000F4B4 14400007 */  bnez       $v0, .L8000F4D4
    /* 100B8 8000F4B8 00000000 */   nop
    /* 100BC 8000F4BC 0C0039F6 */  jal        fontClearWindow
    /* 100C0 8000F4C0 24040001 */   addiu     $a0, $zero, 0x1
    /* 100C4 8000F4C4 3C03800A */  lui        $v1, %hi(D_800A7D80)
    /* 100C8 8000F4C8 3C02800A */  lui        $v0, %hi(D_800A7D84)
    /* 100CC 8000F4CC 8C427D84 */  lw         $v0, %lo(D_800A7D84)($v0)
    /* 100D0 8000F4D0 24637D80 */  addiu      $v1, $v1, %lo(D_800A7D80)
  .L8000F4D4:
    /* 100D4 8000F4D4 3C06800A */  lui        $a2, %hi(D_800A7D54)
    /* 100D8 8000F4D8 3C01800A */  lui        $at, %hi(D_800A7D88)
    /* 100DC 8000F4DC 24C67D54 */  addiu      $a2, $a2, %lo(D_800A7D54)
    /* 100E0 8000F4E0 AC227D88 */  sw         $v0, %lo(D_800A7D88)($at)
    /* 100E4 8000F4E4 8CC40000 */  lw         $a0, 0x0($a2)
    /* 100E8 8000F4E8 50800009 */  beql       $a0, $zero, .L8000F510
    /* 100EC 8000F4EC 8C780000 */   lw        $t8, 0x0($v1)
    /* 100F0 8000F4F0 0C003096 */  jal        dllFree
    /* 100F4 8000F4F4 00000000 */   nop
    /* 100F8 8000F4F8 3C06800A */  lui        $a2, %hi(D_800A7D54)
    /* 100FC 8000F4FC 24C67D54 */  addiu      $a2, $a2, %lo(D_800A7D54)
    /* 10100 8000F500 3C03800A */  lui        $v1, %hi(D_800A7D80)
    /* 10104 8000F504 24637D80 */  addiu      $v1, $v1, %lo(D_800A7D80)
    /* 10108 8000F508 ACC00000 */  sw         $zero, 0x0($a2)
    /* 1010C 8000F50C 8C780000 */  lw         $t8, 0x0($v1)
  .L8000F510:
    /* 10110 8000F510 3C028009 */  lui        $v0, %hi(D_8008C840)
    /* 10114 8000F514 2401FFFF */  addiu      $at, $zero, -0x1
    /* 10118 8000F518 0018C880 */  sll        $t9, $t8, 2
    /* 1011C 8000F51C 00591021 */  addu       $v0, $v0, $t9
    /* 10120 8000F520 8C42C840 */  lw         $v0, %lo(D_8008C840)($v0)
    /* 10124 8000F524 10410009 */  beq        $v0, $at, .L8000F54C
    /* 10128 8000F528 3044FFFF */   andi      $a0, $v0, 0xFFFF
    /* 1012C 8000F52C 0C002F81 */  jal        dllLoad
    /* 10130 8000F530 24050001 */   addiu     $a1, $zero, 0x1
    /* 10134 8000F534 3C06800A */  lui        $a2, %hi(D_800A7D54)
    /* 10138 8000F538 24C67D54 */  addiu      $a2, $a2, %lo(D_800A7D54)
    /* 1013C 8000F53C 3C03800A */  lui        $v1, %hi(D_800A7D80)
    /* 10140 8000F540 24637D80 */  addiu      $v1, $v1, %lo(D_800A7D80)
    /* 10144 8000F544 10000003 */  b          .L8000F554
    /* 10148 8000F548 ACC20000 */   sw        $v0, 0x0($a2)
  .L8000F54C:
    /* 1014C 8000F54C ACC00000 */  sw         $zero, 0x0($a2)
    /* 10150 8000F550 AC600000 */  sw         $zero, 0x0($v1)
  .L8000F554:
    /* 10154 8000F554 8C680000 */  lw         $t0, 0x0($v1)
    /* 10158 8000F558 3C01800A */  lui        $at, %hi(D_800A7D84)
    /* 1015C 8000F55C AC287D84 */  sw         $t0, %lo(D_800A7D84)($at)
    /* 10160 8000F560 AC600000 */  sw         $zero, 0x0($v1)
  .L8000F564:
    /* 10164 8000F564 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 10168 8000F568 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 1016C 8000F56C 03E00008 */  jr         $ra
    /* 10170 8000F570 00000000 */   nop
endlabel menuChange

/* Runs export 0 of the current menu DLL, then changes menus if asked. */
glabel menuControl
    /* 10174 8000F574 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 10178 8000F578 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1017C 8000F57C 0C004022 */  jal        menuClearBounds
    /* 10180 8000F580 AFA0001C */   sw        $zero, 0x1C($sp)
    /* 10184 8000F584 3C02800A */  lui        $v0, %hi(D_800A7D54)
    /* 10188 8000F588 8C427D54 */  lw         $v0, %lo(D_800A7D54)($v0)
    /* 1018C 8000F58C 10400006 */  beqz       $v0, .L8000F5A8
    /* 10190 8000F590 00000000 */   nop
    /* 10194 8000F594 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 10198 8000F598 8DD90004 */  lw         $t9, 0x4($t6)
    /* 1019C 8000F59C 0320F809 */  jalr       $t9
    /* 101A0 8000F5A0 00000000 */   nop
    /* 101A4 8000F5A4 AFA2001C */  sw         $v0, 0x1C($sp)
  .L8000F5A8:
    /* 101A8 8000F5A8 0C003D1F */  jal        menuChange
    /* 101AC 8000F5AC 00000000 */   nop
    /* 101B0 8000F5B0 8FA2001C */  lw         $v0, 0x1C($sp)
    /* 101B4 8000F5B4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 101B8 8000F5B8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 101BC 8000F5BC 03E00008 */  jr         $ra
    /* 101C0 8000F5C0 00000000 */   nop
endlabel menuControl

/* Runs export 1 of the current menu DLL. */
glabel menuUpdate
    /* 101C4 8000F5C4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 101C8 8000F5C8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 101CC 8000F5CC 3C02800A */  lui        $v0, %hi(D_800A7D54)
    /* 101D0 8000F5D0 8C427D54 */  lw         $v0, %lo(D_800A7D54)($v0)
    /* 101D4 8000F5D4 10400005 */  beqz       $v0, .L8000F5EC
    /* 101D8 8000F5D8 00000000 */   nop
    /* 101DC 8000F5DC 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 101E0 8000F5E0 8DD90008 */  lw         $t9, 0x8($t6)
    /* 101E4 8000F5E4 0320F809 */  jalr       $t9
    /* 101E8 8000F5E8 00000000 */   nop
  .L8000F5EC:
    /* 101EC 8000F5EC 0C003D1F */  jal        menuChange
    /* 101F0 8000F5F0 00000000 */   nop
    /* 101F4 8000F5F4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 101F8 8000F5F8 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 101FC 8000F5FC 03E00008 */  jr         $ra
    /* 10200 8000F600 00000000 */   nop
endlabel menuUpdate

/* Runs export 2 of the current menu DLL. */
glabel menuDraw
    /* 10204 8000F604 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 10208 8000F608 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1020C 8000F60C AFA70024 */  sw         $a3, 0x24($sp)
    /* 10210 8000F610 3C02800A */  lui        $v0, %hi(D_800A7D54)
    /* 10214 8000F614 8C427D54 */  lw         $v0, %lo(D_800A7D54)($v0)
    /* 10218 8000F618 50400006 */  beql       $v0, $zero, .L8000F634
    /* 1021C 8000F61C 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 10220 8000F620 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 10224 8000F624 8DD9000C */  lw         $t9, 0xC($t6)
    /* 10228 8000F628 0320F809 */  jalr       $t9
    /* 1022C 8000F62C 00000000 */   nop
    /* 10230 8000F630 8FBF0014 */  lw         $ra, 0x14($sp)
  .L8000F634:
    /* 10234 8000F634 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 10238 8000F638 03E00008 */  jr         $ra
    /* 1023C 8000F63C 00000000 */   nop
endlabel menuDraw

/* nothing but a return */
glabel menuEmptyF640
    /* 10240 8000F640 AFA40000 */  sw         $a0, 0x0($sp)
    /* 10244 8000F644 03E00008 */  jr         $ra
    /* 10248 8000F648 00000000 */   nop
endlabel menuEmptyF640

/* Starts the clock on the screen: flags (1 = counts down) and seconds. */
glabel timerStart
    /* 1024C 8000F64C AFA40000 */  sw         $a0, 0x0($sp)
    /* 10250 8000F650 00047600 */  sll        $t6, $a0, 24
    /* 10254 8000F654 000E2603 */  sra        $a0, $t6, 24
    /* 10258 8000F658 0005C100 */  sll        $t8, $a1, 4
    /* 1025C 8000F65C 0305C023 */  subu       $t8, $t8, $a1
    /* 10260 8000F660 3C01800A */  lui        $at, %hi(D_800A7D79)
    /* 10264 8000F664 30990001 */  andi       $t9, $a0, 0x1
    /* 10268 8000F668 00182880 */  sll        $a1, $t8, 2
    /* 1026C 8000F66C 13200006 */  beqz       $t9, .L8000F688
    /* 10270 8000F670 A0247D79 */   sb        $a0, %lo(D_800A7D79)($at)
    /* 10274 8000F674 44852000 */  mtc1       $a1, $f4
    /* 10278 8000F678 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 1027C 8000F67C 46802020 */  cvt.s.w    $f0, $f4
    /* 10280 8000F680 10000006 */  b          .L8000F69C
    /* 10284 8000F684 E4207D70 */   swc1      $f0, %lo(D_800A7D70)($at)
  .L8000F688:
    /* 10288 8000F688 44803000 */  mtc1       $zero, $f6
    /* 1028C 8000F68C 44854000 */  mtc1       $a1, $f8
    /* 10290 8000F690 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 10294 8000F694 E4267D70 */  swc1       $f6, %lo(D_800A7D70)($at)
    /* 10298 8000F698 46804020 */  cvt.s.w    $f0, $f8
  .L8000F69C:
    /* 1029C 8000F69C 3C01800A */  lui        $at, %hi(D_800A7D74)
    /* 102A0 8000F6A0 E4207D74 */  swc1       $f0, %lo(D_800A7D74)($at)
    /* 102A4 8000F6A4 3C01800A */  lui        $at, %hi(D_800A7D6C)
    /* 102A8 8000F6A8 24080001 */  addiu      $t0, $zero, 0x1
    /* 102AC 8000F6AC AC287D6C */  sw         $t0, %lo(D_800A7D6C)($at)
    /* 102B0 8000F6B0 3C01800A */  lui        $at, %hi(D_800A7D78)
    /* 102B4 8000F6B4 A0207D78 */  sb         $zero, %lo(D_800A7D78)($at)
    /* 102B8 8000F6B8 3C01800A */  lui        $at, %hi(D_800A7D94)
    /* 102BC 8000F6BC 30890003 */  andi       $t1, $a0, 0x3
    /* 102C0 8000F6C0 A0297D94 */  sb         $t1, %lo(D_800A7D94)($at)
    /* 102C4 8000F6C4 03E00008 */  jr         $ra
    /* 102C8 8000F6C8 00000000 */   nop
endlabel timerStart

/* Ticking sound of the clock; pitch and volume follow the time left. */
glabel timerPlaySound
    /* 102CC 8000F6CC 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 102D0 8000F6D0 3C02800A */  lui        $v0, %hi(D_800A7D6C)
    /* 102D4 8000F6D4 24427D6C */  addiu      $v0, $v0, %lo(D_800A7D6C)
    /* 102D8 8000F6D8 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 102DC 8000F6DC AFB00028 */  sw         $s0, 0x28($sp)
    /* 102E0 8000F6E0 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 102E4 8000F6E4 3C03800A */  lui        $v1, %hi(D_800A7D79)
    /* 102E8 8000F6E8 51C000B8 */  beql       $t6, $zero, .L8000F9CC
    /* 102EC 8000F6EC 8FBF002C */   lw        $ra, 0x2C($sp)
    /* 102F0 8000F6F0 AC400000 */  sw         $zero, 0x0($v0)
    /* 102F4 8000F6F4 80637D79 */  lb         $v1, %lo(D_800A7D79)($v1)
    /* 102F8 8000F6F8 3C10800A */  lui        $s0, %hi(D_800A7D7C)
    /* 102FC 8000F6FC 26107D7C */  addiu      $s0, $s0, %lo(D_800A7D7C)
    /* 10300 8000F700 306F0004 */  andi       $t7, $v1, 0x4
    /* 10304 8000F704 51E0001E */  beql       $t7, $zero, .L8000F780
    /* 10308 8000F708 AE000000 */   sw        $zero, 0x0($s0)
    /* 1030C 8000F70C 3C10800A */  lui        $s0, %hi(D_800A7D7C)
    /* 10310 8000F710 26107D7C */  addiu      $s0, $s0, %lo(D_800A7D7C)
    /* 10314 8000F714 8E040000 */  lw         $a0, 0x0($s0)
    /* 10318 8000F718 3C188009 */  lui        $t8, %hi(gDLL_amsfx)
    /* 1031C 8000F71C 10800006 */  beqz       $a0, .L8000F738
    /* 10320 8000F720 00000000 */   nop
    /* 10324 8000F724 8F18C9A4 */  lw         $t8, %lo(gDLL_amsfx)($t8)
    /* 10328 8000F728 8F190000 */  lw         $t9, 0x0($t8)
    /* 1032C 8000F72C 8F39001C */  lw         $t9, 0x1C($t9)
    /* 10330 8000F730 0320F809 */  jalr       $t9
    /* 10334 8000F734 00000000 */   nop
  .L8000F738:
    /* 10338 8000F738 3C088009 */  lui        $t0, %hi(gDLL_amsfx)
    /* 1033C 8000F73C 8D08C9A4 */  lw         $t0, %lo(gDLL_amsfx)($t0)
    /* 10340 8000F740 AFA00010 */  sw         $zero, 0x10($sp)
    /* 10344 8000F744 AFA00014 */  sw         $zero, 0x14($sp)
    /* 10348 8000F748 AFA00018 */  sw         $zero, 0x18($sp)
    /* 1034C 8000F74C 8D090000 */  lw         $t1, 0x0($t0)
    /* 10350 8000F750 00002025 */  or         $a0, $zero, $zero
    /* 10354 8000F754 24050775 */  addiu      $a1, $zero, 0x775
    /* 10358 8000F758 8D39000C */  lw         $t9, 0xC($t1)
    /* 1035C 8000F75C 2406007F */  addiu      $a2, $zero, 0x7F
    /* 10360 8000F760 00003825 */  or         $a3, $zero, $zero
    /* 10364 8000F764 0320F809 */  jalr       $t9
    /* 10368 8000F768 00000000 */   nop
    /* 1036C 8000F76C AE020000 */  sw         $v0, 0x0($s0)
    /* 10370 8000F770 3C03800A */  lui        $v1, %hi(D_800A7D79)
    /* 10374 8000F774 10000002 */  b          .L8000F780
    /* 10378 8000F778 80637D79 */   lb        $v1, %lo(D_800A7D79)($v1)
    /* 1037C 8000F77C AE000000 */  sw         $zero, 0x0($s0)
  .L8000F780:
    /* 10380 8000F780 306A0001 */  andi       $t2, $v1, 0x1
    /* 10384 8000F784 1140004A */  beqz       $t2, .L8000F8B0
    /* 10388 8000F788 3C01800A */   lui       $at, %hi(D_800A7D70)
    /* 1038C 8000F78C 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 10390 8000F790 C4247D70 */  lwc1       $f4, %lo(D_800A7D70)($at)
    /* 10394 8000F794 3C01800A */  lui        $at, %hi(D_800A7D74)
    /* 10398 8000F798 C4267D74 */  lwc1       $f6, %lo(D_800A7D74)($at)
    /* 1039C 8000F79C 3C01800A */  lui        $at, %hi(D_8009903C)
    /* 103A0 8000F7A0 C42A903C */  lwc1       $f10, %lo(D_8009903C)($at)
    /* 103A4 8000F7A4 46062203 */  div.s      $f8, $f4, $f6
    /* 103A8 8000F7A8 3C0B8009 */  lui        $t3, %hi(gDLL_amsfx)
    /* 103AC 8000F7AC 8D6BC9A4 */  lw         $t3, %lo(gDLL_amsfx)($t3)
    /* 103B0 8000F7B0 3C01800A */  lui        $at, %hi(D_80099040)
    /* 103B4 8000F7B4 C4329040 */  lwc1       $f18, %lo(D_80099040)($at)
    /* 103B8 8000F7B8 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 103BC 8000F7BC 8E040000 */  lw         $a0, 0x0($s0)
    /* 103C0 8000F7C0 8D990018 */  lw         $t9, 0x18($t4)
    /* 103C4 8000F7C4 460A4402 */  mul.s      $f16, $f8, $f10
    /* 103C8 8000F7C8 46109101 */  sub.s      $f4, $f18, $f16
    /* 103CC 8000F7CC 44052000 */  mfc1       $a1, $f4
    /* 103D0 8000F7D0 0320F809 */  jalr       $t9
    /* 103D4 8000F7D4 00000000 */   nop
    /* 103D8 8000F7D8 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 103DC 8000F7DC C4267D70 */  lwc1       $f6, %lo(D_800A7D70)($at)
    /* 103E0 8000F7E0 3C01800A */  lui        $at, %hi(D_800A7D74)
    /* 103E4 8000F7E4 C4287D74 */  lwc1       $f8, %lo(D_800A7D74)($at)
    /* 103E8 8000F7E8 3C0142A0 */  lui        $at, (0x42A00000 >> 16)
    /* 103EC 8000F7EC 44819000 */  mtc1       $at, $f18
    /* 103F0 8000F7F0 46083283 */  div.s      $f10, $f6, $f8
    /* 103F4 8000F7F4 240E0001 */  addiu      $t6, $zero, 0x1
    /* 103F8 8000F7F8 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 103FC 8000F7FC 8E040000 */  lw         $a0, 0x0($s0)
    /* 10400 8000F800 3C098009 */  lui        $t1, %hi(gDLL_amsfx)
    /* 10404 8000F804 46125402 */  mul.s      $f16, $f10, $f18
    /* 10408 8000F808 444DF800 */  cfc1       $t5, $31
    /* 1040C 8000F80C 44CEF800 */  ctc1       $t6, $31
    /* 10410 8000F810 00000000 */  nop
    /* 10414 8000F814 46008124 */  cvt.w.s    $f4, $f16
    /* 10418 8000F818 444EF800 */  cfc1       $t6, $31
    /* 1041C 8000F81C 00000000 */  nop
    /* 10420 8000F820 31CE0078 */  andi       $t6, $t6, 0x78
    /* 10424 8000F824 51C00013 */  beql       $t6, $zero, .L8000F874
    /* 10428 8000F828 440E2000 */   mfc1      $t6, $f4
    /* 1042C 8000F82C 44812000 */  mtc1       $at, $f4
    /* 10430 8000F830 240E0001 */  addiu      $t6, $zero, 0x1
    /* 10434 8000F834 46048101 */  sub.s      $f4, $f16, $f4
    /* 10438 8000F838 44CEF800 */  ctc1       $t6, $31
    /* 1043C 8000F83C 00000000 */  nop
    /* 10440 8000F840 46002124 */  cvt.w.s    $f4, $f4
    /* 10444 8000F844 444EF800 */  cfc1       $t6, $31
    /* 10448 8000F848 00000000 */  nop
    /* 1044C 8000F84C 31CE0078 */  andi       $t6, $t6, 0x78
    /* 10450 8000F850 15C00005 */  bnez       $t6, .L8000F868
    /* 10454 8000F854 00000000 */   nop
    /* 10458 8000F858 440E2000 */  mfc1       $t6, $f4
    /* 1045C 8000F85C 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 10460 8000F860 10000007 */  b          .L8000F880
    /* 10464 8000F864 01C17025 */   or        $t6, $t6, $at
  .L8000F868:
    /* 10468 8000F868 10000005 */  b          .L8000F880
    /* 1046C 8000F86C 240EFFFF */   addiu     $t6, $zero, -0x1
    /* 10470 8000F870 440E2000 */  mfc1       $t6, $f4
  .L8000F874:
    /* 10474 8000F874 00000000 */  nop
    /* 10478 8000F878 05C0FFFB */  bltz       $t6, .L8000F868
    /* 1047C 8000F87C 00000000 */   nop
  .L8000F880:
    /* 10480 8000F880 8D29C9A4 */  lw         $t1, %lo(gDLL_amsfx)($t1)
    /* 10484 8000F884 2418007F */  addiu      $t8, $zero, 0x7F
    /* 10488 8000F888 030E2823 */  subu       $a1, $t8, $t6
    /* 1048C 8000F88C 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 10490 8000F890 30A800FF */  andi       $t0, $a1, 0xFF
    /* 10494 8000F894 44CDF800 */  ctc1       $t5, $31
    /* 10498 8000F898 8D590014 */  lw         $t9, 0x14($t2)
    /* 1049C 8000F89C 01002825 */  or         $a1, $t0, $zero
    /* 104A0 8000F8A0 0320F809 */  jalr       $t9
    /* 104A4 8000F8A4 00000000 */   nop
    /* 104A8 8000F8A8 10000048 */  b          .L8000F9CC
    /* 104AC 8000F8AC 8FBF002C */   lw        $ra, 0x2C($sp)
  .L8000F8B0:
    /* 104B0 8000F8B0 C4267D70 */  lwc1       $f6, %lo(D_800A7D70)($at)
    /* 104B4 8000F8B4 3C01800A */  lui        $at, %hi(D_800A7D74)
    /* 104B8 8000F8B8 C4287D74 */  lwc1       $f8, %lo(D_800A7D74)($at)
    /* 104BC 8000F8BC 3C01800A */  lui        $at, %hi(D_80099044)
    /* 104C0 8000F8C0 C4329044 */  lwc1       $f18, %lo(D_80099044)($at)
    /* 104C4 8000F8C4 46083283 */  div.s      $f10, $f6, $f8
    /* 104C8 8000F8C8 3C0B8009 */  lui        $t3, %hi(gDLL_amsfx)
    /* 104CC 8000F8CC 8D6BC9A4 */  lw         $t3, %lo(gDLL_amsfx)($t3)
    /* 104D0 8000F8D0 3C01800A */  lui        $at, %hi(D_80099048)
    /* 104D4 8000F8D4 C4249048 */  lwc1       $f4, %lo(D_80099048)($at)
    /* 104D8 8000F8D8 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 104DC 8000F8DC 8E040000 */  lw         $a0, 0x0($s0)
    /* 104E0 8000F8E0 8D990018 */  lw         $t9, 0x18($t4)
    /* 104E4 8000F8E4 46125402 */  mul.s      $f16, $f10, $f18
    /* 104E8 8000F8E8 46048180 */  add.s      $f6, $f16, $f4
    /* 104EC 8000F8EC 44053000 */  mfc1       $a1, $f6
    /* 104F0 8000F8F0 0320F809 */  jalr       $t9
    /* 104F4 8000F8F4 00000000 */   nop
    /* 104F8 8000F8F8 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 104FC 8000F8FC C4287D70 */  lwc1       $f8, %lo(D_800A7D70)($at)
    /* 10500 8000F900 3C01800A */  lui        $at, %hi(D_800A7D74)
    /* 10504 8000F904 C42A7D74 */  lwc1       $f10, %lo(D_800A7D74)($at)
    /* 10508 8000F908 3C0142A0 */  lui        $at, (0x42A00000 >> 16)
    /* 1050C 8000F90C 44818000 */  mtc1       $at, $f16
    /* 10510 8000F910 460A4483 */  div.s      $f18, $f8, $f10
    /* 10514 8000F914 24050001 */  addiu      $a1, $zero, 0x1
    /* 10518 8000F918 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1051C 8000F91C 8E040000 */  lw         $a0, 0x0($s0)
    /* 10520 8000F920 3C0F8009 */  lui        $t7, %hi(gDLL_amsfx)
    /* 10524 8000F924 46109102 */  mul.s      $f4, $f18, $f16
    /* 10528 8000F928 444DF800 */  cfc1       $t5, $31
    /* 1052C 8000F92C 44C5F800 */  ctc1       $a1, $31
    /* 10530 8000F930 00000000 */  nop
    /* 10534 8000F934 460021A4 */  cvt.w.s    $f6, $f4
    /* 10538 8000F938 4445F800 */  cfc1       $a1, $31
    /* 1053C 8000F93C 00000000 */  nop
    /* 10540 8000F940 30A50078 */  andi       $a1, $a1, 0x78
    /* 10544 8000F944 50A00013 */  beql       $a1, $zero, .L8000F994
    /* 10548 8000F948 44053000 */   mfc1      $a1, $f6
    /* 1054C 8000F94C 44813000 */  mtc1       $at, $f6
    /* 10550 8000F950 24050001 */  addiu      $a1, $zero, 0x1
    /* 10554 8000F954 46062181 */  sub.s      $f6, $f4, $f6
    /* 10558 8000F958 44C5F800 */  ctc1       $a1, $31
    /* 1055C 8000F95C 00000000 */  nop
    /* 10560 8000F960 460031A4 */  cvt.w.s    $f6, $f6
    /* 10564 8000F964 4445F800 */  cfc1       $a1, $31
    /* 10568 8000F968 00000000 */  nop
    /* 1056C 8000F96C 30A50078 */  andi       $a1, $a1, 0x78
    /* 10570 8000F970 14A00005 */  bnez       $a1, .L8000F988
    /* 10574 8000F974 00000000 */   nop
    /* 10578 8000F978 44053000 */  mfc1       $a1, $f6
    /* 1057C 8000F97C 3C018000 */  lui        $at, %hi(D_8000002F)
    /* 10580 8000F980 10000007 */  b          .L8000F9A0
    /* 10584 8000F984 00A12825 */   or        $a1, $a1, $at
  .L8000F988:
    /* 10588 8000F988 10000005 */  b          .L8000F9A0
    /* 1058C 8000F98C 2405FFFF */   addiu     $a1, $zero, -0x1
    /* 10590 8000F990 44053000 */  mfc1       $a1, $f6
  .L8000F994:
    /* 10594 8000F994 00000000 */  nop
    /* 10598 8000F998 04A0FFFB */  bltz       $a1, .L8000F988
    /* 1059C 8000F99C 00000000 */   nop
  .L8000F9A0:
    /* 105A0 8000F9A0 8DEFC9A4 */  lw         $t7, %lo(gDLL_amsfx)($t7)
    /* 105A4 8000F9A4 00A07025 */  or         $t6, $a1, $zero
    /* 105A8 8000F9A8 25C5002F */  addiu      $a1, $t6, %lo(D_8000002F)
    /* 105AC 8000F9AC 8DE80000 */  lw         $t0, 0x0($t7)
    /* 105B0 8000F9B0 30B800FF */  andi       $t8, $a1, 0xFF
    /* 105B4 8000F9B4 44CDF800 */  ctc1       $t5, $31
    /* 105B8 8000F9B8 8D190014 */  lw         $t9, 0x14($t0)
    /* 105BC 8000F9BC 03002825 */  or         $a1, $t8, $zero
    /* 105C0 8000F9C0 0320F809 */  jalr       $t9
    /* 105C4 8000F9C4 00000000 */   nop
    /* 105C8 8000F9C8 8FBF002C */  lw         $ra, 0x2C($sp)
  .L8000F9CC:
    /* 105CC 8000F9CC 8FB00028 */  lw         $s0, 0x28($sp)
    /* 105D0 8000F9D0 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 105D4 8000F9D4 03E00008 */  jr         $ra
    /* 105D8 8000F9D8 00000000 */   nop
endlabel timerPlaySound

/* Stops the ticking sound of the clock. */
glabel timerStopSound
    /* 105DC 8000F9DC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 105E0 8000F9E0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 105E4 8000F9E4 3C04800A */  lui        $a0, %hi(D_800A7D7C)
    /* 105E8 8000F9E8 8C847D7C */  lw         $a0, %lo(D_800A7D7C)($a0)
    /* 105EC 8000F9EC 240E0001 */  addiu      $t6, $zero, 0x1
    /* 105F0 8000F9F0 3C01800A */  lui        $at, %hi(D_800A7D6C)
    /* 105F4 8000F9F4 10800009 */  beqz       $a0, .L8000FA1C
    /* 105F8 8000F9F8 AC2E7D6C */   sw        $t6, %lo(D_800A7D6C)($at)
    /* 105FC 8000F9FC 3C0F8009 */  lui        $t7, %hi(gDLL_amsfx)
    /* 10600 8000FA00 8DEFC9A4 */  lw         $t7, %lo(gDLL_amsfx)($t7)
    /* 10604 8000FA04 8DF80000 */  lw         $t8, 0x0($t7)
    /* 10608 8000FA08 8F19001C */  lw         $t9, 0x1C($t8)
    /* 1060C 8000FA0C 0320F809 */  jalr       $t9
    /* 10610 8000FA10 00000000 */   nop
    /* 10614 8000FA14 3C01800A */  lui        $at, %hi(D_800A7D7C)
    /* 10618 8000FA18 AC207D7C */  sw         $zero, %lo(D_800A7D7C)($at)
  .L8000FA1C:
    /* 1061C 8000FA1C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 10620 8000FA20 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 10624 8000FA24 03E00008 */  jr         $ra
    /* 10628 8000FA28 00000000 */   nop
endlabel timerStopSound

/* Ends the clock and plays an end sound if asked. */
glabel timerStop
    /* 1062C 8000FA2C 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 10630 8000FA30 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 10634 8000FA34 3C0E800A */  lui        $t6, %hi(D_800A7D79)
    /* 10638 8000FA38 81CE7D79 */  lb         $t6, %lo(D_800A7D79)($t6)
    /* 1063C 8000FA3C 3C01800A */  lui        $at, %hi(D_800A7D94)
    /* 10640 8000FA40 A0207D94 */  sb         $zero, %lo(D_800A7D94)($at)
    /* 10644 8000FA44 31CF0008 */  andi       $t7, $t6, 0x8
    /* 10648 8000FA48 11E0000D */  beqz       $t7, .L8000FA80
    /* 1064C 8000FA4C 3C188009 */   lui       $t8, %hi(gDLL_amsfx)
    /* 10650 8000FA50 8F18C9A4 */  lw         $t8, %lo(gDLL_amsfx)($t8)
    /* 10654 8000FA54 AFA00010 */  sw         $zero, 0x10($sp)
    /* 10658 8000FA58 AFA00014 */  sw         $zero, 0x14($sp)
    /* 1065C 8000FA5C AFA00018 */  sw         $zero, 0x18($sp)
    /* 10660 8000FA60 8F190000 */  lw         $t9, 0x0($t8)
    /* 10664 8000FA64 00002025 */  or         $a0, $zero, $zero
    /* 10668 8000FA68 24050242 */  addiu      $a1, $zero, 0x242
    /* 1066C 8000FA6C 8F39000C */  lw         $t9, 0xC($t9)
    /* 10670 8000FA70 2406007F */  addiu      $a2, $zero, 0x7F
    /* 10674 8000FA74 00003825 */  or         $a3, $zero, $zero
    /* 10678 8000FA78 0320F809 */  jalr       $t9
    /* 1067C 8000FA7C 00000000 */   nop
  .L8000FA80:
    /* 10680 8000FA80 3C04800A */  lui        $a0, %hi(D_800A7D7C)
    /* 10684 8000FA84 8C847D7C */  lw         $a0, %lo(D_800A7D7C)($a0)
    /* 10688 8000FA88 3C088009 */  lui        $t0, %hi(gDLL_amsfx)
    /* 1068C 8000FA8C 10800008 */  beqz       $a0, .L8000FAB0
    /* 10690 8000FA90 00000000 */   nop
    /* 10694 8000FA94 8D08C9A4 */  lw         $t0, %lo(gDLL_amsfx)($t0)
    /* 10698 8000FA98 8D090000 */  lw         $t1, 0x0($t0)
    /* 1069C 8000FA9C 8D39001C */  lw         $t9, 0x1C($t1)
    /* 106A0 8000FAA0 0320F809 */  jalr       $t9
    /* 106A4 8000FAA4 00000000 */   nop
    /* 106A8 8000FAA8 3C01800A */  lui        $at, %hi(D_800A7D7C)
    /* 106AC 8000FAAC AC207D7C */  sw         $zero, %lo(D_800A7D7C)($at)
  .L8000FAB0:
    /* 106B0 8000FAB0 3C01800A */  lui        $at, %hi(D_800A7D79)
    /* 106B4 8000FAB4 A0207D79 */  sb         $zero, %lo(D_800A7D79)($at)
    /* 106B8 8000FAB8 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 106BC 8000FABC 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 106C0 8000FAC0 03E00008 */  jr         $ra
    /* 106C4 8000FAC4 00000000 */   nop
endlabel timerStop

/* Ends the clock without the end sound. */
glabel timerCancel
    /* 106C8 8000FAC8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 106CC 8000FACC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 106D0 8000FAD0 3C04800A */  lui        $a0, %hi(D_800A7D7C)
    /* 106D4 8000FAD4 8C847D7C */  lw         $a0, %lo(D_800A7D7C)($a0)
    /* 106D8 8000FAD8 3C01800A */  lui        $at, %hi(D_800A7D94)
    /* 106DC 8000FADC A0207D94 */  sb         $zero, %lo(D_800A7D94)($at)
    /* 106E0 8000FAE0 10800008 */  beqz       $a0, .L8000FB04
    /* 106E4 8000FAE4 3C0E8009 */   lui       $t6, %hi(gDLL_amsfx)
    /* 106E8 8000FAE8 8DCEC9A4 */  lw         $t6, %lo(gDLL_amsfx)($t6)
    /* 106EC 8000FAEC 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 106F0 8000FAF0 8DF9001C */  lw         $t9, 0x1C($t7)
    /* 106F4 8000FAF4 0320F809 */  jalr       $t9
    /* 106F8 8000FAF8 00000000 */   nop
    /* 106FC 8000FAFC 3C01800A */  lui        $at, %hi(D_800A7D7C)
    /* 10700 8000FB00 AC207D7C */  sw         $zero, %lo(D_800A7D7C)($at)
  .L8000FB04:
    /* 10704 8000FB04 3C01800A */  lui        $at, %hi(D_800A7D79)
    /* 10708 8000FB08 A0207D79 */  sb         $zero, %lo(D_800A7D79)($at)
    /* 1070C 8000FB0C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 10710 8000FB10 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 10714 8000FB14 03E00008 */  jr         $ra
    /* 10718 8000FB18 00000000 */   nop
endlabel timerCancel

/* The flag that the clock sets at its end. */
glabel timerIsFinished
    /* 1071C 8000FB1C 3C02800A */  lui        $v0, %hi(D_800A7D78)
    /* 10720 8000FB20 80427D78 */  lb         $v0, %lo(D_800A7D78)($v0)
    /* 10724 8000FB24 03E00008 */  jr         $ra
    /* 10728 8000FB28 00000000 */   nop
endlabel timerIsFinished

/* Uses "%d" and ".%02d". */
glabel fontFormatNumber
    /* 1072C 8000FB2C 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 10730 8000FB30 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 10734 8000FB34 AFA40038 */  sw         $a0, 0x38($sp)
    /* 10738 8000FB38 3C0E800A */  lui        $t6, %hi(D_800A7D6C)
    /* 1073C 8000FB3C 8DCE7D6C */  lw         $t6, %lo(D_800A7D6C)($t6)
    /* 10740 8000FB40 3C018009 */  lui        $at, %hi(D_8008C958)
    /* 10744 8000FB44 C422C958 */  lwc1       $f2, %lo(D_8008C958)($at)
    /* 10748 8000FB48 55C00006 */  bnel       $t6, $zero, .L8000FB64
    /* 1074C 8000FB4C 44801000 */   mtc1      $zero, $f2
    /* 10750 8000FB50 0C005107 */  jal        mainGetPauseState
    /* 10754 8000FB54 E7A2002C */   swc1      $f2, 0x2C($sp)
    /* 10758 8000FB58 10400003 */  beqz       $v0, .L8000FB68
    /* 1075C 8000FB5C C7A2002C */   lwc1      $f2, 0x2C($sp)
    /* 10760 8000FB60 44801000 */  mtc1       $zero, $f2
  .L8000FB64:
    /* 10764 8000FB64 00000000 */  nop
  .L8000FB68:
    /* 10768 8000FB68 3C0F800A */  lui        $t7, %hi(D_800A7D94)
    /* 1076C 8000FB6C 81EF7D94 */  lb         $t7, %lo(D_800A7D94)($t7)
    /* 10770 8000FB70 44800000 */  mtc1       $zero, $f0
    /* 10774 8000FB74 24010001 */  addiu      $at, $zero, 0x1
    /* 10778 8000FB78 15E1000C */  bne        $t7, $at, .L8000FBAC
    /* 1077C 8000FB7C 00001025 */   or        $v0, $zero, $zero
    /* 10780 8000FB80 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 10784 8000FB84 C4247D70 */  lwc1       $f4, %lo(D_800A7D70)($at)
    /* 10788 8000FB88 46022181 */  sub.s      $f6, $f4, $f2
    /* 1078C 8000FB8C 4600303E */  c.le.s     $f6, $f0
    /* 10790 8000FB90 E4267D70 */  swc1       $f6, %lo(D_800A7D70)($at)
    /* 10794 8000FB94 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 10798 8000FB98 45000011 */  bc1f       .L8000FBE0
    /* 1079C 8000FB9C 00000000 */   nop
    /* 107A0 8000FBA0 24020001 */  addiu      $v0, $zero, 0x1
    /* 107A4 8000FBA4 1000000E */  b          .L8000FBE0
    /* 107A8 8000FBA8 E4207D70 */   swc1      $f0, %lo(D_800A7D70)($at)
  .L8000FBAC:
    /* 107AC 8000FBAC 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 107B0 8000FBB0 C4287D70 */  lwc1       $f8, %lo(D_800A7D70)($at)
    /* 107B4 8000FBB4 46024280 */  add.s      $f10, $f8, $f2
    /* 107B8 8000FBB8 E42A7D70 */  swc1       $f10, %lo(D_800A7D70)($at)
    /* 107BC 8000FBBC 3C01800A */  lui        $at, %hi(D_800A7D74)
    /* 107C0 8000FBC0 C4207D74 */  lwc1       $f0, %lo(D_800A7D74)($at)
    /* 107C4 8000FBC4 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 107C8 8000FBC8 460A003C */  c.lt.s     $f0, $f10
    /* 107CC 8000FBCC 00000000 */  nop
    /* 107D0 8000FBD0 45000003 */  bc1f       .L8000FBE0
    /* 107D4 8000FBD4 00000000 */   nop
    /* 107D8 8000FBD8 24020001 */  addiu      $v0, $zero, 0x1
    /* 107DC 8000FBDC E4207D70 */  swc1       $f0, %lo(D_800A7D70)($at)
  .L8000FBE0:
    /* 107E0 8000FBE0 10400025 */  beqz       $v0, .L8000FC78
    /* 107E4 8000FBE4 3C18800A */   lui       $t8, %hi(D_800A7D79)
    /* 107E8 8000FBE8 83187D79 */  lb         $t8, %lo(D_800A7D79)($t8)
    /* 107EC 8000FBEC 3C088009 */  lui        $t0, %hi(gDLL_amsfx)
    /* 107F0 8000FBF0 33190008 */  andi       $t9, $t8, 0x8
    /* 107F4 8000FBF4 1320000D */  beqz       $t9, .L8000FC2C
    /* 107F8 8000FBF8 00000000 */   nop
    /* 107FC 8000FBFC 8D08C9A4 */  lw         $t0, %lo(gDLL_amsfx)($t0)
    /* 10800 8000FC00 AFA00010 */  sw         $zero, 0x10($sp)
    /* 10804 8000FC04 AFA00014 */  sw         $zero, 0x14($sp)
    /* 10808 8000FC08 AFA00018 */  sw         $zero, 0x18($sp)
    /* 1080C 8000FC0C 8D090000 */  lw         $t1, 0x0($t0)
    /* 10810 8000FC10 00002025 */  or         $a0, $zero, $zero
    /* 10814 8000FC14 24050242 */  addiu      $a1, $zero, 0x242
    /* 10818 8000FC18 8D39000C */  lw         $t9, 0xC($t1)
    /* 1081C 8000FC1C 2406007F */  addiu      $a2, $zero, 0x7F
    /* 10820 8000FC20 00003825 */  or         $a3, $zero, $zero
    /* 10824 8000FC24 0320F809 */  jalr       $t9
    /* 10828 8000FC28 00000000 */   nop
  .L8000FC2C:
    /* 1082C 8000FC2C 3C04800A */  lui        $a0, %hi(D_800A7D7C)
    /* 10830 8000FC30 8C847D7C */  lw         $a0, %lo(D_800A7D7C)($a0)
    /* 10834 8000FC34 3C0A8009 */  lui        $t2, %hi(gDLL_amsfx)
    /* 10838 8000FC38 10800008 */  beqz       $a0, .L8000FC5C
    /* 1083C 8000FC3C 00000000 */   nop
    /* 10840 8000FC40 8D4AC9A4 */  lw         $t2, %lo(gDLL_amsfx)($t2)
    /* 10844 8000FC44 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 10848 8000FC48 8D79001C */  lw         $t9, 0x1C($t3)
    /* 1084C 8000FC4C 0320F809 */  jalr       $t9
    /* 10850 8000FC50 00000000 */   nop
    /* 10854 8000FC54 3C01800A */  lui        $at, %hi(D_800A7D7C)
    /* 10858 8000FC58 AC207D7C */  sw         $zero, %lo(D_800A7D7C)($at)
  .L8000FC5C:
    /* 1085C 8000FC5C 3C01800A */  lui        $at, %hi(D_800A7D94)
    /* 10860 8000FC60 A0207D94 */  sb         $zero, %lo(D_800A7D94)($at)
    /* 10864 8000FC64 3C01800A */  lui        $at, %hi(D_800A7D78)
    /* 10868 8000FC68 240C0001 */  addiu      $t4, $zero, 0x1
    /* 1086C 8000FC6C A02C7D78 */  sb         $t4, %lo(D_800A7D78)($at)
    /* 10870 8000FC70 3C01800A */  lui        $at, %hi(D_800A7D79)
    /* 10874 8000FC74 A0207D79 */  sb         $zero, %lo(D_800A7D79)($at)
  .L8000FC78:
    /* 10878 8000FC78 3C04800A */  lui        $a0, %hi(D_800A7D7C)
    /* 1087C 8000FC7C 8C847D7C */  lw         $a0, %lo(D_800A7D7C)($a0)
    /* 10880 8000FC80 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 10884 8000FC84 3C0D800A */  lui        $t5, %hi(D_800A7D79)
    /* 10888 8000FC88 1080008F */  beqz       $a0, .L8000FEC8
    /* 1088C 8000FC8C 00000000 */   nop
    /* 10890 8000FC90 81AD7D79 */  lb         $t5, %lo(D_800A7D79)($t5)
    /* 10894 8000FC94 C4227D70 */  lwc1       $f2, %lo(D_800A7D70)($at)
    /* 10898 8000FC98 3C01800A */  lui        $at, %hi(D_800A7D74)
    /* 1089C 8000FC9C 31AE0001 */  andi       $t6, $t5, 0x1
    /* 108A0 8000FCA0 11C00046 */  beqz       $t6, .L8000FDBC
    /* 108A4 8000FCA4 C4207D74 */   lwc1      $f0, %lo(D_800A7D74)($at)
    /* 108A8 8000FCA8 46001403 */  div.s      $f16, $f2, $f0
    /* 108AC 8000FCAC 3C01800A */  lui        $at, %hi(D_8009904C)
    /* 108B0 8000FCB0 C432904C */  lwc1       $f18, %lo(D_8009904C)($at)
    /* 108B4 8000FCB4 3C0F8009 */  lui        $t7, %hi(gDLL_amsfx)
    /* 108B8 8000FCB8 8DEFC9A4 */  lw         $t7, %lo(gDLL_amsfx)($t7)
    /* 108BC 8000FCBC 3C01800A */  lui        $at, %hi(D_80099050)
    /* 108C0 8000FCC0 C4269050 */  lwc1       $f6, %lo(D_80099050)($at)
    /* 108C4 8000FCC4 8DF80000 */  lw         $t8, 0x0($t7)
    /* 108C8 8000FCC8 8F190018 */  lw         $t9, 0x18($t8)
    /* 108CC 8000FCCC 46128102 */  mul.s      $f4, $f16, $f18
    /* 108D0 8000FCD0 46043201 */  sub.s      $f8, $f6, $f4
    /* 108D4 8000FCD4 44054000 */  mfc1       $a1, $f8
    /* 108D8 8000FCD8 0320F809 */  jalr       $t9
    /* 108DC 8000FCDC 00000000 */   nop
    /* 108E0 8000FCE0 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 108E4 8000FCE4 C42A7D70 */  lwc1       $f10, %lo(D_800A7D70)($at)
    /* 108E8 8000FCE8 3C01800A */  lui        $at, %hi(D_800A7D74)
    /* 108EC 8000FCEC C4307D74 */  lwc1       $f16, %lo(D_800A7D74)($at)
    /* 108F0 8000FCF0 3C0142A0 */  lui        $at, (0x42A00000 >> 16)
    /* 108F4 8000FCF4 44813000 */  mtc1       $at, $f6
    /* 108F8 8000FCF8 46105483 */  div.s      $f18, $f10, $f16
    /* 108FC 8000FCFC 24090001 */  addiu      $t1, $zero, 0x1
    /* 10900 8000FD00 3C04800A */  lui        $a0, %hi(D_800A7D7C)
    /* 10904 8000FD04 8C847D7C */  lw         $a0, %lo(D_800A7D7C)($a0)
    /* 10908 8000FD08 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1090C 8000FD0C 3C0D8009 */  lui        $t5, %hi(gDLL_amsfx)
    /* 10910 8000FD10 46069102 */  mul.s      $f4, $f18, $f6
    /* 10914 8000FD14 4448F800 */  cfc1       $t0, $31
    /* 10918 8000FD18 44C9F800 */  ctc1       $t1, $31
    /* 1091C 8000FD1C 00000000 */  nop
    /* 10920 8000FD20 46002224 */  cvt.w.s    $f8, $f4
    /* 10924 8000FD24 4449F800 */  cfc1       $t1, $31
    /* 10928 8000FD28 00000000 */  nop
    /* 1092C 8000FD2C 31290078 */  andi       $t1, $t1, 0x78
    /* 10930 8000FD30 51200013 */  beql       $t1, $zero, .L8000FD80
    /* 10934 8000FD34 44094000 */   mfc1      $t1, $f8
    /* 10938 8000FD38 44814000 */  mtc1       $at, $f8
    /* 1093C 8000FD3C 24090001 */  addiu      $t1, $zero, 0x1
    /* 10940 8000FD40 46082201 */  sub.s      $f8, $f4, $f8
    /* 10944 8000FD44 44C9F800 */  ctc1       $t1, $31
    /* 10948 8000FD48 00000000 */  nop
    /* 1094C 8000FD4C 46004224 */  cvt.w.s    $f8, $f8
    /* 10950 8000FD50 4449F800 */  cfc1       $t1, $31
    /* 10954 8000FD54 00000000 */  nop
    /* 10958 8000FD58 31290078 */  andi       $t1, $t1, 0x78
    /* 1095C 8000FD5C 15200005 */  bnez       $t1, .L8000FD74
    /* 10960 8000FD60 00000000 */   nop
    /* 10964 8000FD64 44094000 */  mfc1       $t1, $f8
    /* 10968 8000FD68 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1096C 8000FD6C 10000007 */  b          .L8000FD8C
    /* 10970 8000FD70 01214825 */   or        $t1, $t1, $at
  .L8000FD74:
    /* 10974 8000FD74 10000005 */  b          .L8000FD8C
    /* 10978 8000FD78 2409FFFF */   addiu     $t1, $zero, -0x1
    /* 1097C 8000FD7C 44094000 */  mfc1       $t1, $f8
  .L8000FD80:
    /* 10980 8000FD80 00000000 */  nop
    /* 10984 8000FD84 0520FFFB */  bltz       $t1, .L8000FD74
    /* 10988 8000FD88 00000000 */   nop
  .L8000FD8C:
    /* 1098C 8000FD8C 8DADC9A4 */  lw         $t5, %lo(gDLL_amsfx)($t5)
    /* 10990 8000FD90 240B007F */  addiu      $t3, $zero, 0x7F
    /* 10994 8000FD94 01692823 */  subu       $a1, $t3, $t1
    /* 10998 8000FD98 8DAE0000 */  lw         $t6, 0x0($t5)
    /* 1099C 8000FD9C 30AC00FF */  andi       $t4, $a1, 0xFF
    /* 109A0 8000FDA0 44C8F800 */  ctc1       $t0, $31
    /* 109A4 8000FDA4 8DD90014 */  lw         $t9, 0x14($t6)
    /* 109A8 8000FDA8 01802825 */  or         $a1, $t4, $zero
    /* 109AC 8000FDAC 0320F809 */  jalr       $t9
    /* 109B0 8000FDB0 00000000 */   nop
    /* 109B4 8000FDB4 10000044 */  b          .L8000FEC8
    /* 109B8 8000FDB8 00000000 */   nop
  .L8000FDBC:
    /* 109BC 8000FDBC 46001283 */  div.s      $f10, $f2, $f0
    /* 109C0 8000FDC0 3C01800A */  lui        $at, %hi(D_80099054)
    /* 109C4 8000FDC4 C4309054 */  lwc1       $f16, %lo(D_80099054)($at)
    /* 109C8 8000FDC8 3C0F8009 */  lui        $t7, %hi(gDLL_amsfx)
    /* 109CC 8000FDCC 8DEFC9A4 */  lw         $t7, %lo(gDLL_amsfx)($t7)
    /* 109D0 8000FDD0 3C01800A */  lui        $at, %hi(D_80099058)
    /* 109D4 8000FDD4 C4269058 */  lwc1       $f6, %lo(D_80099058)($at)
    /* 109D8 8000FDD8 8DF80000 */  lw         $t8, 0x0($t7)
    /* 109DC 8000FDDC 8F190018 */  lw         $t9, 0x18($t8)
    /* 109E0 8000FDE0 46105482 */  mul.s      $f18, $f10, $f16
    /* 109E4 8000FDE4 46069100 */  add.s      $f4, $f18, $f6
    /* 109E8 8000FDE8 44052000 */  mfc1       $a1, $f4
    /* 109EC 8000FDEC 0320F809 */  jalr       $t9
    /* 109F0 8000FDF0 00000000 */   nop
    /* 109F4 8000FDF4 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 109F8 8000FDF8 C4287D70 */  lwc1       $f8, %lo(D_800A7D70)($at)
    /* 109FC 8000FDFC 3C01800A */  lui        $at, %hi(D_800A7D74)
    /* 10A00 8000FE00 C42A7D74 */  lwc1       $f10, %lo(D_800A7D74)($at)
    /* 10A04 8000FE04 3C0142A0 */  lui        $at, (0x42A00000 >> 16)
    /* 10A08 8000FE08 44819000 */  mtc1       $at, $f18
    /* 10A0C 8000FE0C 460A4403 */  div.s      $f16, $f8, $f10
    /* 10A10 8000FE10 24050001 */  addiu      $a1, $zero, 0x1
    /* 10A14 8000FE14 3C04800A */  lui        $a0, %hi(D_800A7D7C)
    /* 10A18 8000FE18 8C847D7C */  lw         $a0, %lo(D_800A7D7C)($a0)
    /* 10A1C 8000FE1C 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 10A20 8000FE20 3C0A8009 */  lui        $t2, %hi(gDLL_amsfx)
    /* 10A24 8000FE24 46128182 */  mul.s      $f6, $f16, $f18
    /* 10A28 8000FE28 4448F800 */  cfc1       $t0, $31
    /* 10A2C 8000FE2C 44C5F800 */  ctc1       $a1, $31
    /* 10A30 8000FE30 00000000 */  nop
    /* 10A34 8000FE34 46003124 */  cvt.w.s    $f4, $f6
    /* 10A38 8000FE38 4445F800 */  cfc1       $a1, $31
    /* 10A3C 8000FE3C 00000000 */  nop
    /* 10A40 8000FE40 30A50078 */  andi       $a1, $a1, 0x78
    /* 10A44 8000FE44 50A00013 */  beql       $a1, $zero, .L8000FE94
    /* 10A48 8000FE48 44052000 */   mfc1      $a1, $f4
    /* 10A4C 8000FE4C 44812000 */  mtc1       $at, $f4
    /* 10A50 8000FE50 24050001 */  addiu      $a1, $zero, 0x1
    /* 10A54 8000FE54 46043101 */  sub.s      $f4, $f6, $f4
    /* 10A58 8000FE58 44C5F800 */  ctc1       $a1, $31
    /* 10A5C 8000FE5C 00000000 */  nop
    /* 10A60 8000FE60 46002124 */  cvt.w.s    $f4, $f4
    /* 10A64 8000FE64 4445F800 */  cfc1       $a1, $31
    /* 10A68 8000FE68 00000000 */  nop
    /* 10A6C 8000FE6C 30A50078 */  andi       $a1, $a1, 0x78
    /* 10A70 8000FE70 14A00005 */  bnez       $a1, .L8000FE88
    /* 10A74 8000FE74 00000000 */   nop
    /* 10A78 8000FE78 44052000 */  mfc1       $a1, $f4
    /* 10A7C 8000FE7C 3C018000 */  lui        $at, %hi(D_8000002F)
    /* 10A80 8000FE80 10000007 */  b          .L8000FEA0
    /* 10A84 8000FE84 00A12825 */   or        $a1, $a1, $at
  .L8000FE88:
    /* 10A88 8000FE88 10000005 */  b          .L8000FEA0
    /* 10A8C 8000FE8C 2405FFFF */   addiu     $a1, $zero, -0x1
    /* 10A90 8000FE90 44052000 */  mfc1       $a1, $f4
  .L8000FE94:
    /* 10A94 8000FE94 00000000 */  nop
    /* 10A98 8000FE98 04A0FFFB */  bltz       $a1, .L8000FE88
    /* 10A9C 8000FE9C 00000000 */   nop
  .L8000FEA0:
    /* 10AA0 8000FEA0 8D4AC9A4 */  lw         $t2, %lo(gDLL_amsfx)($t2)
    /* 10AA4 8000FEA4 00A04825 */  or         $t1, $a1, $zero
    /* 10AA8 8000FEA8 2525002F */  addiu      $a1, $t1, %lo(D_8000002F)
    /* 10AAC 8000FEAC 8D4C0000 */  lw         $t4, 0x0($t2)
    /* 10AB0 8000FEB0 30AB00FF */  andi       $t3, $a1, 0xFF
    /* 10AB4 8000FEB4 44C8F800 */  ctc1       $t0, $31
    /* 10AB8 8000FEB8 8D990014 */  lw         $t9, 0x14($t4)
    /* 10ABC 8000FEBC 01602825 */  or         $a1, $t3, $zero
    /* 10AC0 8000FEC0 0320F809 */  jalr       $t9
    /* 10AC4 8000FEC4 00000000 */   nop
  .L8000FEC8:
    /* 10AC8 8000FEC8 3C0D800A */  lui        $t5, %hi(D_800A7D79)
    /* 10ACC 8000FECC 81AD7D79 */  lb         $t5, %lo(D_800A7D79)($t5)
    /* 10AD0 8000FED0 24040002 */  addiu      $a0, $zero, 0x2
    /* 10AD4 8000FED4 24050082 */  addiu      $a1, $zero, 0x82
    /* 10AD8 8000FED8 31AE0010 */  andi       $t6, $t5, 0x10
    /* 10ADC 8000FEDC 11C00046 */  beqz       $t6, .L8000FFF8
    /* 10AE0 8000FEE0 24060019 */   addiu     $a2, $zero, 0x19
    /* 10AE4 8000FEE4 240F0032 */  addiu      $t7, $zero, 0x32
    /* 10AE8 8000FEE8 AFAF0010 */  sw         $t7, 0x10($sp)
    /* 10AEC 8000FEEC 0C0036A9 */  jal        fontSetWindowCoords
    /* 10AF0 8000FEF0 240700BE */   addiu     $a3, $zero, 0xBE
    /* 10AF4 8000FEF4 24040002 */  addiu      $a0, $zero, 0x2
    /* 10AF8 8000FEF8 0C0036D4 */  jal        fontSetWindowFont
    /* 10AFC 8000FEFC 24050001 */   addiu     $a1, $zero, 0x1
    /* 10B00 8000FF00 24180080 */  addiu      $t8, $zero, 0x80
    /* 10B04 8000FF04 AFB80010 */  sw         $t8, 0x10($sp)
    /* 10B08 8000FF08 24040002 */  addiu      $a0, $zero, 0x2
    /* 10B0C 8000FF0C 00002825 */  or         $a1, $zero, $zero
    /* 10B10 8000FF10 00003025 */  or         $a2, $zero, $zero
    /* 10B14 8000FF14 0C003703 */  jal        fontSetWindowBoxColour
    /* 10B18 8000FF18 00003825 */   or        $a3, $zero, $zero
    /* 10B1C 8000FF1C 0C0039F6 */  jal        fontClearWindow
    /* 10B20 8000FF20 24040002 */   addiu     $a0, $zero, 0x2
    /* 10B24 8000FF24 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 10B28 8000FF28 C4287D70 */  lwc1       $f8, %lo(D_800A7D70)($at)
    /* 10B2C 8000FF2C 2401003C */  addiu      $at, $zero, 0x3C
    /* 10B30 8000FF30 3C04800A */  lui        $a0, %hi(D_800A7D98)
    /* 10B34 8000FF34 4600428D */  trunc.w.s  $f10, $f8
    /* 10B38 8000FF38 3C05800A */  lui        $a1, %hi(D_80099030)
    /* 10B3C 8000FF3C 24A59030 */  addiu      $a1, $a1, %lo(D_80099030)
    /* 10B40 8000FF40 24847D98 */  addiu      $a0, $a0, %lo(D_800A7D98)
    /* 10B44 8000FF44 44065000 */  mfc1       $a2, $f10
    /* 10B48 8000FF48 00000000 */  nop
    /* 10B4C 8000FF4C 00C1001A */  div        $zero, $a2, $at
    /* 10B50 8000FF50 00003012 */  mflo       $a2
    /* 10B54 8000FF54 0C017DB7 */  jal        sprintf
    /* 10B58 8000FF58 00000000 */   nop
    /* 10B5C 8000FF5C 3C07800A */  lui        $a3, %hi(D_800A7D98)
    /* 10B60 8000FF60 240B0001 */  addiu      $t3, $zero, 0x1
    /* 10B64 8000FF64 240A0001 */  addiu      $t2, $zero, 0x1
    /* 10B68 8000FF68 AFAA0014 */  sw         $t2, 0x14($sp)
    /* 10B6C 8000FF6C AFAB0010 */  sw         $t3, 0x10($sp)
    /* 10B70 8000FF70 24E77D98 */  addiu      $a3, $a3, %lo(D_800A7D98)
    /* 10B74 8000FF74 24040002 */  addiu      $a0, $zero, 0x2
    /* 10B78 8000FF78 24050014 */  addiu      $a1, $zero, 0x14
    /* 10B7C 8000FF7C 0C003927 */  jal        fontAddText
    /* 10B80 8000FF80 2406000A */   addiu     $a2, $zero, 0xA
    /* 10B84 8000FF84 3C01800A */  lui        $at, %hi(D_800A7D70)
    /* 10B88 8000FF88 C4307D70 */  lwc1       $f16, %lo(D_800A7D70)($at)
    /* 10B8C 8000FF8C 2401003C */  addiu      $at, $zero, 0x3C
    /* 10B90 8000FF90 3C04800A */  lui        $a0, %hi(D_800A7DA0)
    /* 10B94 8000FF94 4600848D */  trunc.w.s  $f18, $f16
    /* 10B98 8000FF98 3C05800A */  lui        $a1, %hi(D_80099034)
    /* 10B9C 8000FF9C 24A59034 */  addiu      $a1, $a1, %lo(D_80099034)
    /* 10BA0 8000FFA0 24847DA0 */  addiu      $a0, $a0, %lo(D_800A7DA0)
    /* 10BA4 8000FFA4 44069000 */  mfc1       $a2, $f18
    /* 10BA8 8000FFA8 00000000 */  nop
    /* 10BAC 8000FFAC 00C1001A */  div        $zero, $a2, $at
    /* 10BB0 8000FFB0 00003010 */  mfhi       $a2
    /* 10BB4 8000FFB4 0C017DB7 */  jal        sprintf
    /* 10BB8 8000FFB8 00000000 */   nop
    /* 10BBC 8000FFBC 3C07800A */  lui        $a3, %hi(D_800A7DA0)
    /* 10BC0 8000FFC0 240D0001 */  addiu      $t5, $zero, 0x1
    /* 10BC4 8000FFC4 240E0001 */  addiu      $t6, $zero, 0x1
    /* 10BC8 8000FFC8 AFAE0014 */  sw         $t6, 0x14($sp)
    /* 10BCC 8000FFCC AFAD0010 */  sw         $t5, 0x10($sp)
    /* 10BD0 8000FFD0 24E77DA0 */  addiu      $a3, $a3, %lo(D_800A7DA0)
    /* 10BD4 8000FFD4 24040002 */  addiu      $a0, $zero, 0x2
    /* 10BD8 8000FFD8 2405002D */  addiu      $a1, $zero, 0x2D
    /* 10BDC 8000FFDC 0C003927 */  jal        fontAddText
    /* 10BE0 8000FFE0 2406000A */   addiu     $a2, $zero, 0xA
    /* 10BE4 8000FFE4 8FA40038 */  lw         $a0, 0x38($sp)
    /* 10BE8 8000FFE8 00002825 */  or         $a1, $zero, $zero
    /* 10BEC 8000FFEC 00003025 */  or         $a2, $zero, $zero
    /* 10BF0 8000FFF0 0C003BC6 */  jal        fontDrawWindow
    /* 10BF4 8000FFF4 24070002 */   addiu     $a3, $zero, 0x2
  .L8000FFF8:
    /* 10BF8 8000FFF8 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 10BFC 8000FFFC 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 10C00 80010000 03E00008 */  jr         $ra
    /* 10C04 80010004 00000000 */   nop
endlabel fontFormatNumber

/* returns D_8008C888; no caller, so the value of menuSetFieldC888 is never used */
glabel menuGetFieldC888
    /* 10C08 80010008 3C028009 */  lui        $v0, %hi(D_8008C888)
    /* 10C0C 8001000C 8C42C888 */  lw         $v0, %lo(D_8008C888)($v0)
    /* 10C10 80010010 03E00008 */  jr         $ra
    /* 10C14 80010014 00000000 */   nop
endlabel menuGetFieldC888

/* the logo screen (DLL 61) stores 0, the old PRESS START screen (DLL 68) 2; never read */
glabel menuSetFieldC888
    /* 10C18 80010018 3C018009 */  lui        $at, %hi(D_8008C888)
    /* 10C1C 8001001C AC24C888 */  sw         $a0, %lo(D_8008C888)($at)
    /* 10C20 80010020 03E00008 */  jr         $ra
    /* 10C24 80010024 00000000 */   nop
endlabel menuSetFieldC888

/* flag asked by menu_gameover before it offers to continue */
glabel menuGetCanContinue
    /* 10C28 80010028 3C028009 */  lui        $v0, %hi(D_8008C88C)
    /* 10C2C 8001002C 8042C88C */  lb         $v0, %lo(D_8008C88C)($v0)
    /* 10C30 80010030 03E00008 */  jr         $ra
    /* 10C34 80010034 00000000 */   nop
endlabel menuGetCanContinue

/* sets the flag that lets menu_gameover offer to continue */
glabel menuSetCanContinue
    /* 10C38 80010038 3C018009 */  lui        $at, %hi(D_8008C88C)
    /* 10C3C 8001003C A024C88C */  sb         $a0, %lo(D_8008C88C)($at)
    /* 10C40 80010040 03E00008 */  jr         $ra
    /* 10C44 80010044 00000000 */   nop
endlabel menuSetCanContinue

/* asked by trackDrawStart, which then uses a 16:9 aspect */
glabel menuIsWidescreen
    /* 10C48 80010048 3C028009 */  lui        $v0, %hi(D_8008C890)
    /* 10C4C 8001004C 8C42C890 */  lw         $v0, %lo(D_8008C890)($v0)
    /* 10C50 80010050 03E00008 */  jr         $ra
    /* 10C54 80010054 00000000 */   nop
endlabel menuIsWidescreen

/* sets the widescreen flag; no caller */
glabel menuSetWidescreen
    /* 10C58 80010058 3C018009 */  lui        $at, %hi(D_8008C890)
    /* 10C5C 8001005C AC24C890 */  sw         $a0, %lo(D_8008C890)($at)
    /* 10C60 80010060 03E00008 */  jr         $ra
    /* 10C64 80010064 00000000 */   nop
endlabel menuSetWidescreen

/* stores the number of the save slot in use */
glabel menuSetSaveSlot
    /* 10C68 80010068 3C01800A */  lui        $at, %hi(D_800A7D68)
    /* 10C6C 8001006C A0247D68 */  sb         $a0, %lo(D_800A7D68)($at)
    /* 10C70 80010070 03E00008 */  jr         $ra
    /* 10C74 80010074 00000000 */   nop
endlabel menuSetSaveSlot

/* returns the number of the save slot in use */
glabel menuGetSaveSlot
    /* 10C78 80010078 3C02800A */  lui        $v0, %hi(D_800A7D68)
    /* 10C7C 8001007C 90427D68 */  lbu        $v0, %lo(D_800A7D68)($v0)
    /* 10C80 80010080 03E00008 */  jr         $ra
    /* 10C84 80010084 00000000 */   nop
endlabel menuGetSaveSlot

/* Resets the rectangle that menus draw into. */
glabel menuClearBounds
    /* 10C88 80010088 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 10C8C 8001008C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 10C90 80010090 0C0175B2 */  jal        viGetSize
    /* 10C94 80010094 00000000 */   nop
    /* 10C98 80010098 3C01800A */  lui        $at, %hi(D_800A7D8C)
    /* 10C9C 8001009C A4227D8C */  sh         $v0, %lo(D_800A7D8C)($at)
    /* 10CA0 800100A0 3C01800A */  lui        $at, %hi(D_800A7D8E)
    /* 10CA4 800100A4 A4207D8E */  sh         $zero, %lo(D_800A7D8E)($at)
    /* 10CA8 800100A8 3C01800A */  lui        $at, %hi(D_800A7D90)
    /* 10CAC 800100AC 00027C02 */  srl        $t7, $v0, 16
    /* 10CB0 800100B0 A42F7D90 */  sh         $t7, %lo(D_800A7D90)($at)
    /* 10CB4 800100B4 3C01800A */  lui        $at, %hi(D_800A7D92)
    /* 10CB8 800100B8 A4207D92 */  sh         $zero, %lo(D_800A7D92)($at)
    /* 10CBC 800100BC 3C01800A */  lui        $at, %hi(D_800A7D69)
    /* 10CC0 800100C0 A0207D69 */  sb         $zero, %lo(D_800A7D69)($at)
    /* 10CC4 800100C4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 10CC8 800100C8 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 10CCC 800100CC 03E00008 */  jr         $ra
    /* 10CD0 800100D0 00000000 */   nop
endlabel menuClearBounds

/* Enlarges that rectangle. */
glabel menuGrowBounds
    /* 10CD4 800100D4 3C02800A */  lui        $v0, %hi(D_800A7D8C)
    /* 10CD8 800100D8 24427D8C */  addiu      $v0, $v0, %lo(D_800A7D8C)
    /* 10CDC 800100DC 844E0000 */  lh         $t6, 0x0($v0)
    /* 10CE0 800100E0 24080001 */  addiu      $t0, $zero, 0x1
    /* 10CE4 800100E4 008E082A */  slt        $at, $a0, $t6
    /* 10CE8 800100E8 10200002 */  beqz       $at, .L800100F4
    /* 10CEC 800100EC 00000000 */   nop
    /* 10CF0 800100F0 A4440000 */  sh         $a0, 0x0($v0)
  .L800100F4:
    /* 10CF4 800100F4 3C02800A */  lui        $v0, %hi(D_800A7D8E)
    /* 10CF8 800100F8 24427D8E */  addiu      $v0, $v0, %lo(D_800A7D8E)
    /* 10CFC 800100FC 844F0000 */  lh         $t7, 0x0($v0)
    /* 10D00 80010100 01E5082A */  slt        $at, $t7, $a1
    /* 10D04 80010104 10200002 */  beqz       $at, .L80010110
    /* 10D08 80010108 00000000 */   nop
    /* 10D0C 8001010C A4450000 */  sh         $a1, 0x0($v0)
  .L80010110:
    /* 10D10 80010110 3C02800A */  lui        $v0, %hi(D_800A7D90)
    /* 10D14 80010114 24427D90 */  addiu      $v0, $v0, %lo(D_800A7D90)
    /* 10D18 80010118 84580000 */  lh         $t8, 0x0($v0)
    /* 10D1C 8001011C 00D8082A */  slt        $at, $a2, $t8
    /* 10D20 80010120 10200002 */  beqz       $at, .L8001012C
    /* 10D24 80010124 00000000 */   nop
    /* 10D28 80010128 A4460000 */  sh         $a2, 0x0($v0)
  .L8001012C:
    /* 10D2C 8001012C 3C02800A */  lui        $v0, %hi(D_800A7D92)
    /* 10D30 80010130 24427D92 */  addiu      $v0, $v0, %lo(D_800A7D92)
    /* 10D34 80010134 84590000 */  lh         $t9, 0x0($v0)
    /* 10D38 80010138 0327082A */  slt        $at, $t9, $a3
    /* 10D3C 8001013C 10200002 */  beqz       $at, .L80010148
    /* 10D40 80010140 00000000 */   nop
    /* 10D44 80010144 A4470000 */  sh         $a3, 0x0($v0)
  .L80010148:
    /* 10D48 80010148 3C01800A */  lui        $at, %hi(D_800A7D69)
    /* 10D4C 8001014C A0287D69 */  sb         $t0, %lo(D_800A7D69)($at)
    /* 10D50 80010150 03E00008 */  jr         $ra
    /* 10D54 80010154 00000000 */   nop
endlabel menuGrowBounds

/* Returns that rectangle, or the full screen if none is set. */
glabel menuGetBounds
    /* 10D58 80010158 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 10D5C 8001015C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 10D60 80010160 3C0E800A */  lui        $t6, %hi(D_800A7D69)
    /* 10D64 80010164 91CE7D69 */  lbu        $t6, %lo(D_800A7D69)($t6)
    /* 10D68 80010168 3C0F800A */  lui        $t7, %hi(D_800A7D8C)
    /* 10D6C 8001016C 51C0000E */  beql       $t6, $zero, .L800101A8
    /* 10D70 80010170 AFA40018 */   sw        $a0, 0x18($sp)
    /* 10D74 80010174 85EF7D8C */  lh         $t7, %lo(D_800A7D8C)($t7)
    /* 10D78 80010178 3C18800A */  lui        $t8, %hi(D_800A7D8E)
    /* 10D7C 8001017C 3C19800A */  lui        $t9, %hi(D_800A7D90)
    /* 10D80 80010180 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 10D84 80010184 87187D8E */  lh         $t8, %lo(D_800A7D8E)($t8)
    /* 10D88 80010188 3C08800A */  lui        $t0, %hi(D_800A7D92)
    /* 10D8C 8001018C ACB80000 */  sw         $t8, 0x0($a1)
    /* 10D90 80010190 87397D90 */  lh         $t9, %lo(D_800A7D90)($t9)
    /* 10D94 80010194 ACD90000 */  sw         $t9, 0x0($a2)
    /* 10D98 80010198 85087D92 */  lh         $t0, %lo(D_800A7D92)($t0)
    /* 10D9C 8001019C 10000010 */  b          .L800101E0
    /* 10DA0 800101A0 ACE80000 */   sw        $t0, 0x0($a3)
    /* 10DA4 800101A4 AFA40018 */  sw         $a0, 0x18($sp)
  .L800101A8:
    /* 10DA8 800101A8 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 10DAC 800101AC AFA60020 */  sw         $a2, 0x20($sp)
    /* 10DB0 800101B0 0C0175B2 */  jal        viGetSize
    /* 10DB4 800101B4 AFA70024 */   sw        $a3, 0x24($sp)
    /* 10DB8 800101B8 8FA40018 */  lw         $a0, 0x18($sp)
    /* 10DBC 800101BC 8FA5001C */  lw         $a1, 0x1C($sp)
    /* 10DC0 800101C0 8FA60020 */  lw         $a2, 0x20($sp)
    /* 10DC4 800101C4 8FA70024 */  lw         $a3, 0x24($sp)
    /* 10DC8 800101C8 3049FFFF */  andi       $t1, $v0, 0xFFFF
    /* 10DCC 800101CC AC800000 */  sw         $zero, 0x0($a0)
    /* 10DD0 800101D0 ACA90000 */  sw         $t1, 0x0($a1)
    /* 10DD4 800101D4 00025402 */  srl        $t2, $v0, 16
    /* 10DD8 800101D8 ACC00000 */  sw         $zero, 0x0($a2)
    /* 10DDC 800101DC ACEA0000 */  sw         $t2, 0x0($a3)
  .L800101E0:
    /* 10DE0 800101E0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 10DE4 800101E4 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 10DE8 800101E8 03E00008 */  jr         $ra
    /* 10DEC 800101EC 00000000 */   nop
endlabel menuGetBounds

/* returns the message queue of the pad thread */
glabel joyGetMesgQueue
    /* 10DF0 800101F0 3C02800A */  lui        $v0, %hi(D_800A7F00)
    /* 10DF4 800101F4 24427F00 */  addiu      $v0, $v0, %lo(D_800A7F00)
    /* 10DF8 800101F8 03E00008 */  jr         $ra
    /* 10DFC 800101FC 00000000 */   nop
endlabel joyGetMesgQueue

/* viSwap sends message 10 to the pad thread */
glabel joySendFrameDone
    /* 10E00 80010200 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 10E04 80010204 3C05800B */  lui        $a1, %hi(D_800A8618)
    /* 10E08 80010208 24A58618 */  addiu      $a1, $a1, %lo(D_800A8618)
    /* 10E0C 8001020C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 10E10 80010210 240E000A */  addiu      $t6, $zero, 0xA
    /* 10E14 80010214 3C04800A */  lui        $a0, %hi(D_800A7F18)
    /* 10E18 80010218 A4AE0000 */  sh         $t6, 0x0($a1)
    /* 10E1C 8001021C 24847F18 */  addiu      $a0, $a0, %lo(D_800A7F18)
    /* 10E20 80010220 0C01F46C */  jal        osSendMesg
    /* 10E24 80010224 00003025 */   or        $a2, $zero, $zero
    /* 10E28 80010228 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 10E2C 8001022C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 10E30 80010230 03E00008 */  jr         $ra
    /* 10E34 80010234 00000000 */   nop
endlabel joySendFrameDone

/* Sends the quit message to the controller thread and waits for the reply. */
glabel joyStopThread
    /* 10E38 80010238 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 10E3C 8001023C 3C05800B */  lui        $a1, %hi(D_800A8618)
    /* 10E40 80010240 24A58618 */  addiu      $a1, $a1, %lo(D_800A8618)
    /* 10E44 80010244 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 10E48 80010248 240E000A */  addiu      $t6, $zero, 0xA
    /* 10E4C 8001024C 3C04800A */  lui        $a0, %hi(D_800A7F18)
    /* 10E50 80010250 A4AE0000 */  sh         $t6, 0x0($a1)
    /* 10E54 80010254 24847F18 */  addiu      $a0, $a0, %lo(D_800A7F18)
    /* 10E58 80010258 0C01F46C */  jal        osSendMesg
    /* 10E5C 8001025C 00003025 */   or        $a2, $zero, $zero
    /* 10E60 80010260 3C04800A */  lui        $a0, %hi(D_800A7F30)
    /* 10E64 80010264 24847F30 */  addiu      $a0, $a0, %lo(D_800A7F30)
    /* 10E68 80010268 00002825 */  or         $a1, $zero, $zero
    /* 10E6C 8001026C 0C01F4C0 */  jal        osRecvMesg
    /* 10E70 80010270 24060001 */   addiu     $a2, $zero, 0x1
    /* 10E74 80010274 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 10E78 80010278 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 10E7C 8001027C 03E00008 */  jr         $ra
    /* 10E80 80010280 00000000 */   nop
endlabel joyStopThread

/* osContInit and first read; finds the connected controllers. */
glabel joyInitPads
    /* 10E84 80010284 27BDFFA8 */  addiu      $sp, $sp, -0x58
    /* 10E88 80010288 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 10E8C 8001028C AFB00018 */  sw         $s0, 0x18($sp)
    /* 10E90 80010290 3C04800A */  lui        $a0, %hi(D_800A7F00)
    /* 10E94 80010294 3C05800A */  lui        $a1, %hi(D_800A7F48)
    /* 10E98 80010298 24A57F48 */  addiu      $a1, $a1, %lo(D_800A7F48)
    /* 10E9C 8001029C 24847F00 */  addiu      $a0, $a0, %lo(D_800A7F00)
    /* 10EA0 800102A0 0C01F510 */  jal        osCreateMesgQueue
    /* 10EA4 800102A4 24060002 */   addiu     $a2, $zero, 0x2
    /* 10EA8 800102A8 3C05800A */  lui        $a1, %hi(D_800A7F00)
    /* 10EAC 800102AC 3C06800A */  lui        $a2, %hi(D_800A7F74)
    /* 10EB0 800102B0 8CC67F74 */  lw         $a2, %lo(D_800A7F74)($a2)
    /* 10EB4 800102B4 24A57F00 */  addiu      $a1, $a1, %lo(D_800A7F00)
    /* 10EB8 800102B8 0C01F51C */  jal        osSetEventMesg
    /* 10EBC 800102BC 24040005 */   addiu     $a0, $zero, 0x5
    /* 10EC0 800102C0 3C10800A */  lui        $s0, %hi(D_800A7F78)
    /* 10EC4 800102C4 26107F78 */  addiu      $s0, $s0, %lo(D_800A7F78)
    /* 10EC8 800102C8 3C04800A */  lui        $a0, %hi(D_800A7F00)
    /* 10ECC 800102CC 24847F00 */  addiu      $a0, $a0, %lo(D_800A7F00)
    /* 10ED0 800102D0 02003025 */  or         $a2, $s0, $zero
    /* 10ED4 800102D4 0C01F54C */  jal        osContInit
    /* 10ED8 800102D8 27A5004F */   addiu     $a1, $sp, 0x4F
    /* 10EDC 800102DC 3C04800A */  lui        $a0, %hi(D_800A7F00)
    /* 10EE0 800102E0 0C01F61C */  jal        osContStartReadData
    /* 10EE4 800102E4 24847F00 */   addiu     $a0, $a0, %lo(D_800A7F00)
    /* 10EE8 800102E8 0C0042D0 */  jal        joyResetPlayers
    /* 10EEC 800102EC 00000000 */   nop
    /* 10EF0 800102F0 3C018009 */  lui        $at, %hi(D_8008C8A0)
    /* 10EF4 800102F4 3C04800A */  lui        $a0, %hi(D_800A7F88)
    /* 10EF8 800102F8 AC20C8A0 */  sw         $zero, %lo(D_8008C8A0)($at)
    /* 10EFC 800102FC 24847F88 */  addiu      $a0, $a0, %lo(D_800A7F88)
    /* 10F00 80010300 0C01F3F8 */  jal        bzero
    /* 10F04 80010304 24050018 */   addiu     $a1, $zero, 0x18
    /* 10F08 80010308 240E0005 */  addiu      $t6, $zero, 0x5
    /* 10F0C 8001030C 3C01800B */  lui        $at, %hi(D_800A8638)
    /* 10F10 80010310 3C03800A */  lui        $v1, %hi(D_800A7FB8)
    /* 10F14 80010314 3C07800A */  lui        $a3, %hi(D_800A7FB4)
    /* 10F18 80010318 3C04800A */  lui        $a0, %hi(D_800A7FC0)
    /* 10F1C 8001031C 3C08800A */  lui        $t0, %hi(D_800A7FBC)
    /* 10F20 80010320 3C05800A */  lui        $a1, %hi(D_800A7FC8)
    /* 10F24 80010324 3C09800A */  lui        $t1, %hi(D_800A7FC4)
    /* 10F28 80010328 3C0A800A */  lui        $t2, %hi(D_800A7FA0)
    /* 10F2C 8001032C 3C0B800A */  lui        $t3, %hi(D_800A7FA8)
    /* 10F30 80010330 A02E8638 */  sb         $t6, %lo(D_800A8638)($at)
    /* 10F34 80010334 240DFFFF */  addiu      $t5, $zero, -0x1
    /* 10F38 80010338 256B7FA8 */  addiu      $t3, $t3, %lo(D_800A7FA8)
    /* 10F3C 8001033C 254A7FA0 */  addiu      $t2, $t2, %lo(D_800A7FA0)
    /* 10F40 80010340 25297FC4 */  addiu      $t1, $t1, %lo(D_800A7FC4)
    /* 10F44 80010344 24A57FC8 */  addiu      $a1, $a1, %lo(D_800A7FC8)
    /* 10F48 80010348 25087FBC */  addiu      $t0, $t0, %lo(D_800A7FBC)
    /* 10F4C 8001034C 24847FC0 */  addiu      $a0, $a0, %lo(D_800A7FC0)
    /* 10F50 80010350 24E77FB4 */  addiu      $a3, $a3, %lo(D_800A7FB4)
    /* 10F54 80010354 24637FB8 */  addiu      $v1, $v1, %lo(D_800A7FB8)
    /* 10F58 80010358 00001025 */  or         $v0, $zero, $zero
    /* 10F5C 8001035C 93AC004F */  lbu        $t4, 0x4F($sp)
    /* 10F60 80010360 241F0004 */  addiu      $ra, $zero, 0x4
  .L80010364:
    /* 10F64 80010364 A0600000 */  sb         $zero, 0x0($v1)
    /* 10F68 80010368 806F0000 */  lb         $t7, 0x0($v1)
    /* 10F6C 8001036C A0800000 */  sb         $zero, 0x0($a0)
    /* 10F70 80010370 80980000 */  lb         $t8, 0x0($a0)
    /* 10F74 80010374 A0A00000 */  sb         $zero, 0x0($a1)
    /* 10F78 80010378 240E0001 */  addiu      $t6, $zero, 0x1
    /* 10F7C 8001037C A0EF0000 */  sb         $t7, 0x0($a3)
    /* 10F80 80010380 80B90000 */  lb         $t9, 0x0($a1)
    /* 10F84 80010384 004E7804 */  sllv       $t7, $t6, $v0
    /* 10F88 80010388 A1180000 */  sb         $t8, 0x0($t0)
    /* 10F8C 8001038C 018FC024 */  and        $t8, $t4, $t7
    /* 10F90 80010390 A5400000 */  sh         $zero, 0x0($t2)
    /* 10F94 80010394 A5600000 */  sh         $zero, 0x0($t3)
    /* 10F98 80010398 13000008 */  beqz       $t8, .L800103BC
    /* 10F9C 8001039C A1390000 */   sb        $t9, 0x0($t1)
    /* 10FA0 800103A0 0002C880 */  sll        $t9, $v0, 2
    /* 10FA4 800103A4 02197021 */  addu       $t6, $s0, $t9
    /* 10FA8 800103A8 91CF0003 */  lbu        $t7, 0x3($t6)
    /* 10FAC 800103AC 31F80008 */  andi       $t8, $t7, 0x8
    /* 10FB0 800103B0 57000003 */  bnel       $t8, $zero, .L800103C0
    /* 10FB4 800103B4 A0600001 */   sb        $zero, 0x1($v1)
    /* 10FB8 800103B8 00406825 */  or         $t5, $v0, $zero
  .L800103BC:
    /* 10FBC 800103BC A0600001 */  sb         $zero, 0x1($v1)
  .L800103C0:
    /* 10FC0 800103C0 80790001 */  lb         $t9, 0x1($v1)
    /* 10FC4 800103C4 A0800001 */  sb         $zero, 0x1($a0)
    /* 10FC8 800103C8 808E0001 */  lb         $t6, 0x1($a0)
    /* 10FCC 800103CC A0A00001 */  sb         $zero, 0x1($a1)
    /* 10FD0 800103D0 24460001 */  addiu      $a2, $v0, 0x1
    /* 10FD4 800103D4 24180001 */  addiu      $t8, $zero, 0x1
    /* 10FD8 800103D8 A0F90001 */  sb         $t9, 0x1($a3)
    /* 10FDC 800103DC 80AF0001 */  lb         $t7, 0x1($a1)
    /* 10FE0 800103E0 00D8C804 */  sllv       $t9, $t8, $a2
    /* 10FE4 800103E4 A10E0001 */  sb         $t6, 0x1($t0)
    /* 10FE8 800103E8 01997024 */  and        $t6, $t4, $t9
    /* 10FEC 800103EC A5400002 */  sh         $zero, 0x2($t2)
    /* 10FF0 800103F0 A5600002 */  sh         $zero, 0x2($t3)
    /* 10FF4 800103F4 11C00008 */  beqz       $t6, .L80010418
    /* 10FF8 800103F8 A12F0001 */   sb        $t7, 0x1($t1)
    /* 10FFC 800103FC 00027880 */  sll        $t7, $v0, 2
    /* 11000 80010400 020FC021 */  addu       $t8, $s0, $t7
    /* 11004 80010404 93190007 */  lbu        $t9, 0x7($t8)
    /* 11008 80010408 332E0008 */  andi       $t6, $t9, 0x8
    /* 1100C 8001040C 55C00003 */  bnel       $t6, $zero, .L8001041C
    /* 11010 80010410 24420002 */   addiu     $v0, $v0, 0x2
    /* 11014 80010414 00C06825 */  or         $t5, $a2, $zero
  .L80010418:
    /* 11018 80010418 24420002 */  addiu      $v0, $v0, 0x2
  .L8001041C:
    /* 1101C 8001041C 24630002 */  addiu      $v1, $v1, 0x2
    /* 11020 80010420 24E70002 */  addiu      $a3, $a3, 0x2
    /* 11024 80010424 24840002 */  addiu      $a0, $a0, 0x2
    /* 11028 80010428 25080002 */  addiu      $t0, $t0, 0x2
    /* 1102C 8001042C 24A50002 */  addiu      $a1, $a1, 0x2
    /* 11030 80010430 25290002 */  addiu      $t1, $t1, 0x2
    /* 11034 80010434 254A0004 */  addiu      $t2, $t2, 0x4
    /* 11038 80010438 145FFFCA */  bne        $v0, $ra, .L80010364
    /* 1103C 8001043C 256B0004 */   addiu     $t3, $t3, 0x4
    /* 11040 80010440 2401FFFF */  addiu      $at, $zero, -0x1
    /* 11044 80010444 15A10004 */  bne        $t5, $at, .L80010458
    /* 11048 80010448 01A01025 */   or        $v0, $t5, $zero
    /* 1104C 8001044C 240F0001 */  addiu      $t7, $zero, 0x1
    /* 11050 80010450 3C018009 */  lui        $at, %hi(D_8008C8A0)
    /* 11054 80010454 AC2FC8A0 */  sw         $t7, %lo(D_8008C8A0)($at)
  .L80010458:
    /* 11058 80010458 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 1105C 8001045C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 11060 80010460 27BD0058 */  addiu      $sp, $sp, 0x58
    /* 11064 80010464 03E00008 */  jr         $ra
    /* 11068 80010468 00000000 */   nop
endlabel joyInitPads

/* DKR 79% (the thread set-up of bgload_init). */
glabel joyInit
    /* 1106C 8001046C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 11070 80010470 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 11074 80010474 AFA40020 */  sw         $a0, 0x20($sp)
    /* 11078 80010478 3C04800A */  lui        $a0, %hi(D_800A7F18)
    /* 1107C 8001047C 3C05800A */  lui        $a1, %hi(D_800A7F50)
    /* 11080 80010480 24A57F50 */  addiu      $a1, $a1, %lo(D_800A7F50)
    /* 11084 80010484 24847F18 */  addiu      $a0, $a0, %lo(D_800A7F18)
    /* 11088 80010488 0C01F510 */  jal        osCreateMesgQueue
    /* 1108C 8001048C 24060008 */   addiu     $a2, $zero, 0x8
    /* 11090 80010490 3C05800B */  lui        $a1, %hi(D_800A8608)
    /* 11094 80010494 3C06800A */  lui        $a2, %hi(D_800A7F18)
    /* 11098 80010498 24C67F18 */  addiu      $a2, $a2, %lo(D_800A7F18)
    /* 1109C 8001049C 24A58608 */  addiu      $a1, $a1, %lo(D_800A8608)
    /* 110A0 800104A0 8FA40020 */  lw         $a0, 0x20($sp)
    /* 110A4 800104A4 0C00EDB8 */  jal        osScAddClient
    /* 110A8 800104A8 24070002 */   addiu     $a3, $zero, 0x2
    /* 110AC 800104AC 3C04800A */  lui        $a0, %hi(D_800A7F30)
    /* 110B0 800104B0 3C05800A */  lui        $a1, %hi(D_800A7F70)
    /* 110B4 800104B4 24A57F70 */  addiu      $a1, $a1, %lo(D_800A7F70)
    /* 110B8 800104B8 24847F30 */  addiu      $a0, $a0, %lo(D_800A7F30)
    /* 110BC 800104BC 0C01F510 */  jal        osCreateMesgQueue
    /* 110C0 800104C0 24060001 */   addiu     $a2, $zero, 0x1
    /* 110C4 800104C4 3C0E800B */  lui        $t6, %hi(D_800A8600)
    /* 110C8 800104C8 25CE8600 */  addiu      $t6, $t6, %lo(D_800A8600)
    /* 110CC 800104CC 3C04800A */  lui        $a0, %hi(D_800A7FD0)
    /* 110D0 800104D0 3C068001 */  lui        $a2, %hi(joyThreadMain)
    /* 110D4 800104D4 240F000C */  addiu      $t7, $zero, 0xC
    /* 110D8 800104D8 AFAF0014 */  sw         $t7, 0x14($sp)
    /* 110DC 800104DC 24C60510 */  addiu      $a2, $a2, %lo(joyThreadMain)
    /* 110E0 800104E0 24847FD0 */  addiu      $a0, $a0, %lo(D_800A7FD0)
    /* 110E4 800104E4 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 110E8 800104E8 24050062 */  addiu      $a1, $zero, 0x62
    /* 110EC 800104EC 0C017A64 */  jal        osCreateThread
    /* 110F0 800104F0 00003825 */   or        $a3, $zero, $zero
    /* 110F4 800104F4 3C04800A */  lui        $a0, %hi(D_800A7FD0)
    /* 110F8 800104F8 0C01F350 */  jal        osStartThread
    /* 110FC 800104FC 24847FD0 */   addiu     $a0, $a0, %lo(D_800A7FD0)
    /* 11100 80010500 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 11104 80010504 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 11108 80010508 03E00008 */  jr         $ra
    /* 1110C 8001050C 00000000 */   nop
endlabel joyInit

/* Controller thread: reads the pads into a double buffer and works out pressed and released buttons. */
glabel joyThreadMain
    /* 11110 80010510 27BDFF70 */  addiu      $sp, $sp, -0x90
    /* 11114 80010514 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 11118 80010518 AFBE0038 */  sw         $fp, 0x38($sp)
    /* 1111C 8001051C AFB70034 */  sw         $s7, 0x34($sp)
    /* 11120 80010520 AFB60030 */  sw         $s6, 0x30($sp)
    /* 11124 80010524 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 11128 80010528 AFB40028 */  sw         $s4, 0x28($sp)
    /* 1112C 8001052C AFB30024 */  sw         $s3, 0x24($sp)
    /* 11130 80010530 AFB20020 */  sw         $s2, 0x20($sp)
    /* 11134 80010534 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 11138 80010538 AFB00018 */  sw         $s0, 0x18($sp)
    /* 1113C 8001053C AFA40090 */  sw         $a0, 0x90($sp)
    /* 11140 80010540 3C0E800A */  lui        $t6, %hi(D_800A7DC0)
    /* 11144 80010544 3C01800A */  lui        $at, %hi(D_800A7DB8)
    /* 11148 80010548 3C0F800A */  lui        $t7, %hi(D_800A7E60)
    /* 1114C 8001054C 25CE7DC0 */  addiu      $t6, $t6, %lo(D_800A7DC0)
    /* 11150 80010550 25EF7E60 */  addiu      $t7, $t7, %lo(D_800A7E60)
    /* 11154 80010554 AC2E7DB8 */  sw         $t6, %lo(D_800A7DB8)($at)
    /* 11158 80010558 AC2F7DBC */  sw         $t7, %lo(D_800A7DBC)($at)
    /* 1115C 8001055C 3C01800A */  lui        $at, %hi(D_800A7DB2)
    /* 11160 80010560 A0207DB2 */  sb         $zero, %lo(D_800A7DB2)($at)
    /* 11164 80010564 A0207DB3 */  sb         $zero, %lo(D_800A7DB3)($at)
    /* 11168 80010568 3C01800A */  lui        $at, %hi(D_800A7DB0)
    /* 1116C 8001056C 3C1E8009 */  lui        $fp, %hi(D_8008C8A0)
    /* 11170 80010570 3C15800A */  lui        $s5, %hi(D_800A7FB8)
    /* 11174 80010574 3C14800A */  lui        $s4, %hi(D_800A7FB4)
    /* 11178 80010578 3C138009 */  lui        $s3, %hi(D_8008C8A4)
    /* 1117C 8001057C 3C12800A */  lui        $s2, %hi(D_800A7FC0)
    /* 11180 80010580 3C11800A */  lui        $s1, %hi(D_800A7FBC)
    /* 11184 80010584 AFA00084 */  sw         $zero, 0x84($sp)
    /* 11188 80010588 A0207DB0 */  sb         $zero, %lo(D_800A7DB0)($at)
    /* 1118C 8001058C 26317FBC */  addiu      $s1, $s1, %lo(D_800A7FBC)
    /* 11190 80010590 26527FC0 */  addiu      $s2, $s2, %lo(D_800A7FC0)
    /* 11194 80010594 2673C8A4 */  addiu      $s3, $s3, %lo(D_8008C8A4)
    /* 11198 80010598 26947FB4 */  addiu      $s4, $s4, %lo(D_800A7FB4)
    /* 1119C 8001059C 26B57FB8 */  addiu      $s5, $s5, %lo(D_800A7FB8)
    /* 111A0 800105A0 27DEC8A0 */  addiu      $fp, $fp, %lo(D_8008C8A0)
    /* 111A4 800105A4 24170001 */  addiu      $s7, $zero, 0x1
  .L800105A8:
    /* 111A8 800105A8 3C04800A */  lui        $a0, %hi(D_800A7F18)
    /* 111AC 800105AC 24847F18 */  addiu      $a0, $a0, %lo(D_800A7F18)
    /* 111B0 800105B0 27A50084 */  addiu      $a1, $sp, 0x84
    /* 111B4 800105B4 0C01F4C0 */  jal        osRecvMesg
    /* 111B8 800105B8 02E03025 */   or        $a2, $s7, $zero
    /* 111BC 800105BC 8FB80084 */  lw         $t8, 0x84($sp)
    /* 111C0 800105C0 3C06800A */  lui        $a2, %hi(D_800A7DB8)
    /* 111C4 800105C4 2401000A */  addiu      $at, $zero, 0xA
    /* 111C8 800105C8 87030000 */  lh         $v1, 0x0($t8)
    /* 111CC 800105CC 24C67DB8 */  addiu      $a2, $a2, %lo(D_800A7DB8)
    /* 111D0 800105D0 3C02800A */  lui        $v0, %hi(D_800A7DB0)
    /* 111D4 800105D4 10770005 */  beq        $v1, $s7, .L800105EC
    /* 111D8 800105D8 24180001 */   addiu     $t8, $zero, 0x1
    /* 111DC 800105DC 10610148 */  beq        $v1, $at, .L80010B00
    /* 111E0 800105E0 00000000 */   nop
    /* 111E4 800105E4 10000146 */  b          .L80010B00
    /* 111E8 800105E8 00000000 */   nop
  .L800105EC:
    /* 111EC 800105EC 90427DB0 */  lbu        $v0, %lo(D_800A7DB0)($v0)
    /* 111F0 800105F0 3C19800A */  lui        $t9, %hi(D_800A7DB2)
    /* 111F4 800105F4 27397DB2 */  addiu      $t9, $t9, %lo(D_800A7DB2)
    /* 111F8 800105F8 00592021 */  addu       $a0, $v0, $t9
    /* 111FC 800105FC 90830000 */  lbu        $v1, 0x0($a0)
    /* 11200 80010600 AFA20064 */  sw         $v0, 0x64($sp)
    /* 11204 80010604 00403825 */  or         $a3, $v0, $zero
    /* 11208 80010608 28610004 */  slti       $at, $v1, 0x4
    /* 1120C 8001060C 10200057 */  beqz       $at, .L8001076C
    /* 11210 80010610 38420001 */   xori      $v0, $v0, 0x1
    /* 11214 80010614 00027080 */  sll        $t6, $v0, 2
    /* 11218 80010618 00CE7821 */  addu       $t7, $a2, $t6
    /* 1121C 8001061C 0059C021 */  addu       $t8, $v0, $t9
    /* 11220 80010620 930E0000 */  lbu        $t6, 0x0($t8)
    /* 11224 80010624 8DF60000 */  lw         $s6, 0x0($t7)
    /* 11228 80010628 0007C880 */  sll        $t9, $a3, 2
    /* 1122C 8001062C 000E7880 */  sll        $t7, $t6, 2
    /* 11230 80010630 00D9C021 */  addu       $t8, $a2, $t9
    /* 11234 80010634 01EE7821 */  addu       $t7, $t7, $t6
    /* 11238 80010638 8F1F0000 */  lw         $ra, 0x0($t8)
    /* 1123C 8001063C 00037080 */  sll        $t6, $v1, 2
    /* 11240 80010640 01C37021 */  addu       $t6, $t6, $v1
    /* 11244 80010644 000E70C0 */  sll        $t6, $t6, 3
    /* 11248 80010648 000F78C0 */  sll        $t7, $t7, 3
    /* 1124C 8001064C 01DF8021 */  addu       $s0, $t6, $ra
    /* 11250 80010650 2605FFD8 */  addiu      $a1, $s0, -0x28
    /* 11254 80010654 01F6B021 */  addu       $s6, $t7, $s6
    /* 11258 80010658 246F0001 */  addiu      $t7, $v1, 0x1
    /* 1125C 8001065C 00BF082B */  sltu       $at, $a1, $ra
    /* 11260 80010660 26D6FFD8 */  addiu      $s6, $s6, -0x28
    /* 11264 80010664 14200002 */  bnez       $at, .L80010670
    /* 11268 80010668 A08F0000 */   sb        $t7, 0x0($a0)
    /* 1126C 8001066C 00A0B025 */  or         $s6, $a1, $zero
  .L80010670:
    /* 11270 80010670 3C04800A */  lui        $a0, %hi(D_800A7F00)
    /* 11274 80010674 24847F00 */  addiu      $a0, $a0, %lo(D_800A7F00)
    /* 11278 80010678 00002825 */  or         $a1, $zero, $zero
    /* 1127C 8001067C 0C01F4C0 */  jal        osRecvMesg
    /* 11280 80010680 00003025 */   or        $a2, $zero, $zero
    /* 11284 80010684 14400008 */  bnez       $v0, .L800106A8
    /* 11288 80010688 02C02025 */   or        $a0, $s6, $zero
    /* 1128C 8001068C 0C01F63D */  jal        osContGetReadData
    /* 11290 80010690 02002025 */   or        $a0, $s0, $zero
    /* 11294 80010694 3C04800A */  lui        $a0, %hi(D_800A7F00)
    /* 11298 80010698 0C01F61C */  jal        osContStartReadData
    /* 1129C 8001069C 24847F00 */   addiu     $a0, $a0, %lo(D_800A7F00)
    /* 112A0 800106A0 10000005 */  b          .L800106B8
    /* 112A4 800106A4 00005825 */   or        $t3, $zero, $zero
  .L800106A8:
    /* 112A8 800106A8 02002825 */  or         $a1, $s0, $zero
    /* 112AC 800106AC 0C01F140 */  jal        bcopy
    /* 112B0 800106B0 24060028 */   addiu     $a2, $zero, 0x28
    /* 112B4 800106B4 00005825 */  or         $t3, $zero, $zero
  .L800106B8:
    /* 112B8 800106B8 02001025 */  or         $v0, $s0, $zero
    /* 112BC 800106BC 02002825 */  or         $a1, $s0, $zero
    /* 112C0 800106C0 02C03025 */  or         $a2, $s6, $zero
  .L800106C4:
    /* 112C4 800106C4 8FD90000 */  lw         $t9, 0x0($fp)
    /* 112C8 800106C8 256B0002 */  addiu      $t3, $t3, 0x2
    /* 112CC 800106CC 24010004 */  addiu      $at, $zero, 0x4
    /* 112D0 800106D0 53200003 */  beql       $t9, $zero, .L800106E0
    /* 112D4 800106D4 94430000 */   lhu       $v1, 0x0($v0)
    /* 112D8 800106D8 A4400000 */  sh         $zero, 0x0($v0)
    /* 112DC 800106DC 94430000 */  lhu        $v1, 0x0($v0)
  .L800106E0:
    /* 112E0 800106E0 94D80000 */  lhu        $t8, 0x0($a2)
    /* 112E4 800106E4 96790000 */  lhu        $t9, 0x0($s3)
    /* 112E8 800106E8 00787026 */  xor        $t6, $v1, $t8
    /* 112EC 800106EC 006E7824 */  and        $t7, $v1, $t6
    /* 112F0 800106F0 01F9C024 */  and        $t8, $t7, $t9
    /* 112F4 800106F4 A4B80018 */  sh         $t8, 0x18($a1)
    /* 112F8 800106F8 944E0000 */  lhu        $t6, 0x0($v0)
    /* 112FC 800106FC 94C40000 */  lhu        $a0, 0x0($a2)
    /* 11300 80010700 96780000 */  lhu        $t8, 0x0($s3)
    /* 11304 80010704 01C47826 */  xor        $t7, $t6, $a0
    /* 11308 80010708 008FC824 */  and        $t9, $a0, $t7
    /* 1130C 8001070C 03387024 */  and        $t6, $t9, $t8
    /* 11310 80010710 A4AE0020 */  sh         $t6, 0x20($a1)
    /* 11314 80010714 8FCF0000 */  lw         $t7, 0x0($fp)
    /* 11318 80010718 51E00003 */  beql       $t7, $zero, .L80010728
    /* 1131C 8001071C 94430006 */   lhu       $v1, 0x6($v0)
    /* 11320 80010720 A4400006 */  sh         $zero, 0x6($v0)
    /* 11324 80010724 94430006 */  lhu        $v1, 0x6($v0)
  .L80010728:
    /* 11328 80010728 94D90006 */  lhu        $t9, 0x6($a2)
    /* 1132C 8001072C 966F0000 */  lhu        $t7, 0x0($s3)
    /* 11330 80010730 2442000C */  addiu      $v0, $v0, 0xC
    /* 11334 80010734 0079C026 */  xor        $t8, $v1, $t9
    /* 11338 80010738 00787024 */  and        $t6, $v1, $t8
    /* 1133C 8001073C 01CFC824 */  and        $t9, $t6, $t7
    /* 11340 80010740 A4B9001A */  sh         $t9, 0x1A($a1)
    /* 11344 80010744 9458FFFA */  lhu        $t8, -0x6($v0)
    /* 11348 80010748 94C40006 */  lhu        $a0, 0x6($a2)
    /* 1134C 8001074C 96790000 */  lhu        $t9, 0x0($s3)
    /* 11350 80010750 24A50004 */  addiu      $a1, $a1, 0x4
    /* 11354 80010754 03047026 */  xor        $t6, $t8, $a0
    /* 11358 80010758 008E7824 */  and        $t7, $a0, $t6
    /* 1135C 8001075C 01F9C024 */  and        $t8, $t7, $t9
    /* 11360 80010760 A4B8001E */  sh         $t8, 0x1E($a1)
    /* 11364 80010764 1561FFD7 */  bne        $t3, $at, .L800106C4
    /* 11368 80010768 24C6000C */   addiu     $a2, $a2, 0xC
  .L8001076C:
    /* 1136C 8001076C 3C0E800A */  lui        $t6, %hi(D_800A7DB0 + 0x1)
    /* 11370 80010770 91CE7DB1 */  lbu        $t6, %lo(D_800A7DB0 + 0x1)($t6)
    /* 11374 80010774 11C0FF8C */  beqz       $t6, .L800105A8
    /* 11378 80010778 00000000 */   nop
    /* 1137C 8001077C 3C04800A */  lui        $a0, %hi(D_800A7F88)
    /* 11380 80010780 24847F88 */  addiu      $a0, $a0, %lo(D_800A7F88)
    /* 11384 80010784 0C01F3F8 */  jal        bzero
    /* 11388 80010788 24050018 */   addiu     $a1, $zero, 0x18
    /* 1138C 8001078C 3C02800A */  lui        $v0, %hi(D_800A7DB0)
    /* 11390 80010790 90427DB0 */  lbu        $v0, %lo(D_800A7DB0)($v0)
    /* 11394 80010794 3C0C800A */  lui        $t4, %hi(D_800A7DB2)
    /* 11398 80010798 3C1F800A */  lui        $ra, %hi(D_800A7DB8)
    /* 1139C 8001079C 00027880 */  sll        $t7, $v0, 2
    /* 113A0 800107A0 03EFF821 */  addu       $ra, $ra, $t7
    /* 113A4 800107A4 3C09800A */  lui        $t1, %hi(D_800A7FA0)
    /* 113A8 800107A8 3C0A800A */  lui        $t2, %hi(D_800A7FA8)
    /* 113AC 800107AC 01826021 */  addu       $t4, $t4, $v0
    /* 113B0 800107B0 918C7DB2 */  lbu        $t4, %lo(D_800A7DB2)($t4)
    /* 113B4 800107B4 254A7FA8 */  addiu      $t2, $t2, %lo(D_800A7FA8)
    /* 113B8 800107B8 25297FA0 */  addiu      $t1, $t1, %lo(D_800A7FA0)
    /* 113BC 800107BC 8FFF7DB8 */  lw         $ra, %lo(D_800A7DB8)($ra)
    /* 113C0 800107C0 00005825 */  or         $t3, $zero, $zero
    /* 113C4 800107C4 00006825 */  or         $t5, $zero, $zero
    /* 113C8 800107C8 AFA20064 */  sw         $v0, 0x64($sp)
    /* 113CC 800107CC 0040B025 */  or         $s6, $v0, $zero
  .L800107D0:
    /* 113D0 800107D0 00003025 */  or         $a2, $zero, $zero
    /* 113D4 800107D4 00003825 */  or         $a3, $zero, $zero
    /* 113D8 800107D8 A5200000 */  sh         $zero, 0x0($t1)
    /* 113DC 800107DC A5400000 */  sh         $zero, 0x0($t2)
    /* 113E0 800107E0 03E08025 */  or         $s0, $ra, $zero
    /* 113E4 800107E4 1980001D */  blez       $t4, .L8001085C
    /* 113E8 800107E8 00001825 */   or        $v1, $zero, $zero
    /* 113EC 800107EC 000B4080 */  sll        $t0, $t3, 2
    /* 113F0 800107F0 010B4023 */  subu       $t0, $t0, $t3
    /* 113F4 800107F4 3C19800A */  lui        $t9, %hi(D_800A7F88)
    /* 113F8 800107F8 27397F88 */  addiu      $t9, $t9, %lo(D_800A7F88)
    /* 113FC 800107FC 00084040 */  sll        $t0, $t0, 1
    /* 11400 80010800 01192021 */  addu       $a0, $t0, $t9
  .L80010804:
    /* 11404 80010804 020D2821 */  addu       $a1, $s0, $t5
    /* 11408 80010808 94AE0018 */  lhu        $t6, 0x18($a1)
    /* 1140C 8001080C 95380000 */  lhu        $t8, 0x0($t1)
    /* 11410 80010810 95590000 */  lhu        $t9, 0x0($t2)
    /* 11414 80010814 02081021 */  addu       $v0, $s0, $t0
    /* 11418 80010818 030E7825 */  or         $t7, $t8, $t6
    /* 1141C 8001081C A52F0000 */  sh         $t7, 0x0($t1)
    /* 11420 80010820 94B80020 */  lhu        $t8, 0x20($a1)
    /* 11424 80010824 948F0000 */  lhu        $t7, 0x0($a0)
    /* 11428 80010828 24630001 */  addiu      $v1, $v1, 0x1
    /* 1142C 8001082C 03387025 */  or         $t6, $t9, $t8
    /* 11430 80010830 A54E0000 */  sh         $t6, 0x0($t2)
    /* 11434 80010834 94590000 */  lhu        $t9, 0x0($v0)
    /* 11438 80010838 006C082A */  slt        $at, $v1, $t4
    /* 1143C 8001083C 26100028 */  addiu      $s0, $s0, 0x28
    /* 11440 80010840 01F9C025 */  or         $t8, $t7, $t9
    /* 11444 80010844 A4980000 */  sh         $t8, 0x0($a0)
    /* 11448 80010848 804E0002 */  lb         $t6, 0x2($v0)
    /* 1144C 8001084C 804F0003 */  lb         $t7, 0x3($v0)
    /* 11450 80010850 00CE3021 */  addu       $a2, $a2, $t6
    /* 11454 80010854 1420FFEB */  bnez       $at, .L80010804
    /* 11458 80010858 00EF3821 */   addu      $a3, $a3, $t7
  .L8001085C:
    /* 1145C 8001085C 00CC001A */  div        $zero, $a2, $t4
    /* 11460 80010860 00007012 */  mflo       $t6
    /* 11464 80010864 000BC880 */  sll        $t9, $t3, 2
    /* 11468 80010868 032BC823 */  subu       $t9, $t9, $t3
    /* 1146C 8001086C 00EC001A */  div        $zero, $a3, $t4
    /* 11470 80010870 3C18800A */  lui        $t8, %hi(D_800A7F88)
    /* 11474 80010874 27187F88 */  addiu      $t8, $t8, %lo(D_800A7F88)
    /* 11478 80010878 0019C840 */  sll        $t9, $t9, 1
    /* 1147C 8001087C 03382021 */  addu       $a0, $t9, $t8
    /* 11480 80010880 15800002 */  bnez       $t4, .L8001088C
    /* 11484 80010884 00000000 */   nop
    /* 11488 80010888 0007000D */  break      7
  .L8001088C:
    /* 1148C 8001088C 2401FFFF */  addiu      $at, $zero, -0x1
    /* 11490 80010890 15810004 */  bne        $t4, $at, .L800108A4
    /* 11494 80010894 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 11498 80010898 14C10002 */  bne        $a2, $at, .L800108A4
    /* 1149C 8001089C 00000000 */   nop
    /* 114A0 800108A0 0006000D */  break      6
  .L800108A4:
    /* 114A4 800108A4 A08E0002 */  sb         $t6, 0x2($a0)
    /* 114A8 800108A8 15800002 */  bnez       $t4, .L800108B4
    /* 114AC 800108AC 00000000 */   nop
    /* 114B0 800108B0 0007000D */  break      7
  .L800108B4:
    /* 114B4 800108B4 2401FFFF */  addiu      $at, $zero, -0x1
    /* 114B8 800108B8 15810004 */  bne        $t4, $at, .L800108CC
    /* 114BC 800108BC 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 114C0 800108C0 14E10002 */  bne        $a3, $at, .L800108CC
    /* 114C4 800108C4 00000000 */   nop
    /* 114C8 800108C8 0006000D */  break      6
  .L800108CC:
    /* 114CC 800108CC 80880002 */  lb         $t0, 0x2($a0)
    /* 114D0 800108D0 3C19800A */  lui        $t9, %hi(D_800A7FC4)
    /* 114D4 800108D4 3C18800A */  lui        $t8, %hi(D_800A7FC8)
    /* 114D8 800108D8 00007812 */  mflo       $t7
    /* 114DC 800108DC 27397FC4 */  addiu      $t9, $t9, %lo(D_800A7FC4)
    /* 114E0 800108E0 27187FC8 */  addiu      $t8, $t8, %lo(D_800A7FC8)
    /* 114E4 800108E4 A08F0003 */  sb         $t7, 0x3($a0)
    /* 114E8 800108E8 01791021 */  addu       $v0, $t3, $t9
    /* 114EC 800108EC 01781821 */  addu       $v1, $t3, $t8
    /* 114F0 800108F0 2901FFDD */  slti       $at, $t0, -0x23
    /* 114F4 800108F4 80850003 */  lb         $a1, 0x3($a0)
    /* 114F8 800108F8 A0400000 */  sb         $zero, 0x0($v0)
    /* 114FC 800108FC 1020000A */  beqz       $at, .L80010928
    /* 11500 80010900 A0600000 */   sb        $zero, 0x0($v1)
    /* 11504 80010904 028B7021 */  addu       $t6, $s4, $t3
    /* 11508 80010908 81CF0000 */  lb         $t7, 0x0($t6)
    /* 1150C 8001090C 2419FFFF */  addiu      $t9, $zero, -0x1
    /* 11510 80010910 022BC021 */  addu       $t8, $s1, $t3
    /* 11514 80010914 29E1FFDD */  slti       $at, $t7, -0x23
    /* 11518 80010918 54200004 */  bnel       $at, $zero, .L8001092C
    /* 1151C 8001091C 29010024 */   slti      $at, $t0, 0x24
    /* 11520 80010920 A0590000 */  sb         $t9, 0x0($v0)
    /* 11524 80010924 A3000000 */  sb         $zero, 0x0($t8)
  .L80010928:
    /* 11528 80010928 29010024 */  slti       $at, $t0, 0x24
  .L8001092C:
    /* 1152C 8001092C 14200008 */  bnez       $at, .L80010950
    /* 11530 80010930 028B7021 */   addu      $t6, $s4, $t3
    /* 11534 80010934 81CF0000 */  lb         $t7, 0x0($t6)
    /* 11538 80010938 022BC821 */  addu       $t9, $s1, $t3
    /* 1153C 8001093C 29E10024 */  slti       $at, $t7, 0x24
    /* 11540 80010940 50200004 */  beql       $at, $zero, .L80010954
    /* 11544 80010944 28A1FFDD */   slti      $at, $a1, -0x23
    /* 11548 80010948 A0570000 */  sb         $s7, 0x0($v0)
    /* 1154C 8001094C A3200000 */  sb         $zero, 0x0($t9)
  .L80010950:
    /* 11550 80010950 28A1FFDD */  slti       $at, $a1, -0x23
  .L80010954:
    /* 11554 80010954 10200009 */  beqz       $at, .L8001097C
    /* 11558 80010958 02ABC021 */   addu      $t8, $s5, $t3
    /* 1155C 8001095C 830E0000 */  lb         $t6, 0x0($t8)
    /* 11560 80010960 024BC821 */  addu       $t9, $s2, $t3
    /* 11564 80010964 29C1FFDD */  slti       $at, $t6, -0x23
    /* 11568 80010968 54200005 */  bnel       $at, $zero, .L80010980
    /* 1156C 8001096C 28A10024 */   slti      $at, $a1, 0x24
    /* 11570 80010970 240FFFFF */  addiu      $t7, $zero, -0x1
    /* 11574 80010974 A06F0000 */  sb         $t7, 0x0($v1)
    /* 11578 80010978 A3200000 */  sb         $zero, 0x0($t9)
  .L8001097C:
    /* 1157C 8001097C 28A10024 */  slti       $at, $a1, 0x24
  .L80010980:
    /* 11580 80010980 14200008 */  bnez       $at, .L800109A4
    /* 11584 80010984 02ABC021 */   addu      $t8, $s5, $t3
    /* 11588 80010988 830E0000 */  lb         $t6, 0x0($t8)
    /* 1158C 8001098C 29C10024 */  slti       $at, $t6, 0x24
    /* 11590 80010990 50200005 */  beql       $at, $zero, .L800109A8
    /* 11594 80010994 02AB1821 */   addu      $v1, $s5, $t3
    /* 11598 80010998 024B7821 */  addu       $t7, $s2, $t3
    /* 1159C 8001099C A0770000 */  sb         $s7, 0x0($v1)
    /* 115A0 800109A0 A1E00000 */  sb         $zero, 0x0($t7)
  .L800109A4:
    /* 115A4 800109A4 02AB1821 */  addu       $v1, $s5, $t3
  .L800109A8:
    /* 115A8 800109A8 A0650000 */  sb         $a1, 0x0($v1)
    /* 115AC 800109AC 80620000 */  lb         $v0, 0x0($v1)
    /* 115B0 800109B0 2841FFDD */  slti       $at, $v0, -0x23
    /* 115B4 800109B4 50200009 */  beql       $at, $zero, .L800109DC
    /* 115B8 800109B8 28410024 */   slti      $at, $v0, 0x24
    /* 115BC 800109BC 024B1021 */  addu       $v0, $s2, $t3
    /* 115C0 800109C0 80590000 */  lb         $t9, 0x0($v0)
    /* 115C4 800109C4 3C04800B */  lui        $a0, %hi(D_800A8638)
    /* 115C8 800109C8 27380001 */  addiu      $t8, $t9, 0x1
    /* 115CC 800109CC A0580000 */  sb         $t8, 0x0($v0)
    /* 115D0 800109D0 1000000E */  b          .L80010A0C
    /* 115D4 800109D4 80848638 */   lb        $a0, %lo(D_800A8638)($a0)
    /* 115D8 800109D8 28410024 */  slti       $at, $v0, 0x24
  .L800109DC:
    /* 115DC 800109DC 14200008 */  bnez       $at, .L80010A00
    /* 115E0 800109E0 024B1021 */   addu      $v0, $s2, $t3
    /* 115E4 800109E4 024B1021 */  addu       $v0, $s2, $t3
    /* 115E8 800109E8 804E0000 */  lb         $t6, 0x0($v0)
    /* 115EC 800109EC 3C04800B */  lui        $a0, %hi(D_800A8638)
    /* 115F0 800109F0 25CF0001 */  addiu      $t7, $t6, 0x1
    /* 115F4 800109F4 A04F0000 */  sb         $t7, 0x0($v0)
    /* 115F8 800109F8 10000004 */  b          .L80010A0C
    /* 115FC 800109FC 80848638 */   lb        $a0, %lo(D_800A8638)($a0)
  .L80010A00:
    /* 11600 80010A00 A0400000 */  sb         $zero, 0x0($v0)
    /* 11604 80010A04 3C04800B */  lui        $a0, %hi(D_800A8638)
    /* 11608 80010A08 80848638 */  lb         $a0, %lo(D_800A8638)($a0)
  .L80010A0C:
    /* 1160C 80010A0C 80590000 */  lb         $t9, 0x0($v0)
    /* 11610 80010A10 0099082A */  slt        $at, $a0, $t9
    /* 11614 80010A14 50200004 */  beql       $at, $zero, .L80010A28
    /* 11618 80010A18 028B1821 */   addu      $v1, $s4, $t3
    /* 1161C 80010A1C A0600000 */  sb         $zero, 0x0($v1)
    /* 11620 80010A20 A0400000 */  sb         $zero, 0x0($v0)
    /* 11624 80010A24 028B1821 */  addu       $v1, $s4, $t3
  .L80010A28:
    /* 11628 80010A28 A0680000 */  sb         $t0, 0x0($v1)
    /* 1162C 80010A2C 80620000 */  lb         $v0, 0x0($v1)
    /* 11630 80010A30 2841FFDD */  slti       $at, $v0, -0x23
    /* 11634 80010A34 50200007 */  beql       $at, $zero, .L80010A54
    /* 11638 80010A38 28410024 */   slti      $at, $v0, 0x24
    /* 1163C 80010A3C 022B1021 */  addu       $v0, $s1, $t3
    /* 11640 80010A40 80580000 */  lb         $t8, 0x0($v0)
    /* 11644 80010A44 270E0001 */  addiu      $t6, $t8, 0x1
    /* 11648 80010A48 1000000A */  b          .L80010A74
    /* 1164C 80010A4C A04E0000 */   sb        $t6, 0x0($v0)
    /* 11650 80010A50 28410024 */  slti       $at, $v0, 0x24
  .L80010A54:
    /* 11654 80010A54 14200006 */  bnez       $at, .L80010A70
    /* 11658 80010A58 022B1021 */   addu      $v0, $s1, $t3
    /* 1165C 80010A5C 022B1021 */  addu       $v0, $s1, $t3
    /* 11660 80010A60 804F0000 */  lb         $t7, 0x0($v0)
    /* 11664 80010A64 25F90001 */  addiu      $t9, $t7, 0x1
    /* 11668 80010A68 10000002 */  b          .L80010A74
    /* 1166C 80010A6C A0590000 */   sb        $t9, 0x0($v0)
  .L80010A70:
    /* 11670 80010A70 A0400000 */  sb         $zero, 0x0($v0)
  .L80010A74:
    /* 11674 80010A74 80580000 */  lb         $t8, 0x0($v0)
    /* 11678 80010A78 256B0001 */  addiu      $t3, $t3, 0x1
    /* 1167C 80010A7C 25290002 */  addiu      $t1, $t1, 0x2
    /* 11680 80010A80 0098082A */  slt        $at, $a0, $t8
    /* 11684 80010A84 10200003 */  beqz       $at, .L80010A94
    /* 11688 80010A88 340EFFFF */   ori       $t6, $zero, 0xFFFF
    /* 1168C 80010A8C A0600000 */  sb         $zero, 0x0($v1)
    /* 11690 80010A90 A0400000 */  sb         $zero, 0x0($v0)
  .L80010A94:
    /* 11694 80010A94 3C018009 */  lui        $at, %hi(D_8008C8A8)
    /* 11698 80010A98 002D0821 */  addu       $at, $at, $t5
    /* 1169C 80010A9C A42EC8A8 */  sh         $t6, %lo(D_8008C8A8)($at)
    /* 116A0 80010AA0 24010004 */  addiu      $at, $zero, 0x4
    /* 116A4 80010AA4 25AD0002 */  addiu      $t5, $t5, 0x2
    /* 116A8 80010AA8 1561FF49 */  bne        $t3, $at, .L800107D0
    /* 116AC 80010AAC 254A0002 */   addiu     $t2, $t2, 0x2
    /* 116B0 80010AB0 3C018009 */  lui        $at, %hi(D_8008C8B0)
    /* 116B4 80010AB4 A020C8B0 */  sb         $zero, %lo(D_8008C8B0)($at)
    /* 116B8 80010AB8 3C01800A */  lui        $at, %hi(D_800A7DB0 + 0x1)
    /* 116BC 80010ABC 3C10800A */  lui        $s0, %hi(D_800A7DB0)
    /* 116C0 80010AC0 A0207DB1 */  sb         $zero, %lo(D_800A7DB0 + 0x1)($at)
    /* 116C4 80010AC4 3ACF0001 */  xori       $t7, $s6, 0x1
    /* 116C8 80010AC8 26107DB0 */  addiu      $s0, $s0, %lo(D_800A7DB0)
    /* 116CC 80010ACC 31F900FF */  andi       $t9, $t7, 0xFF
    /* 116D0 80010AD0 3C01800A */  lui        $at, %hi(D_800A7DB2)
    /* 116D4 80010AD4 A20F0000 */  sb         $t7, 0x0($s0)
    /* 116D8 80010AD8 00390821 */  addu       $at, $at, $t9
    /* 116DC 80010ADC 3C04800A */  lui        $a0, %hi(D_800A7F30)
    /* 116E0 80010AE0 3C05800B */  lui        $a1, %hi(D_800A8618)
    /* 116E4 80010AE4 A0207DB2 */  sb         $zero, %lo(D_800A7DB2)($at)
    /* 116E8 80010AE8 24A58618 */  addiu      $a1, $a1, %lo(D_800A8618)
    /* 116EC 80010AEC 24847F30 */  addiu      $a0, $a0, %lo(D_800A7F30)
    /* 116F0 80010AF0 0C01F46C */  jal        osSendMesg
    /* 116F4 80010AF4 00003025 */   or        $a2, $zero, $zero
    /* 116F8 80010AF8 1000FEAB */  b          .L800105A8
    /* 116FC 80010AFC 00000000 */   nop
  .L80010B00:
    /* 11700 80010B00 3C01800A */  lui        $at, %hi(D_800A7DB0 + 0x1)
    /* 11704 80010B04 1000FEA8 */  b          .L800105A8
    /* 11708 80010B08 A0387DB1 */   sb        $t8, %lo(D_800A7DB0 + 0x1)($at)
    /* 1170C 80010B0C 00000000 */  nop
    /* 11710 80010B10 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 11714 80010B14 8FB00018 */  lw         $s0, 0x18($sp)
    /* 11718 80010B18 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 1171C 80010B1C 8FB20020 */  lw         $s2, 0x20($sp)
    /* 11720 80010B20 8FB30024 */  lw         $s3, 0x24($sp)
    /* 11724 80010B24 8FB40028 */  lw         $s4, 0x28($sp)
    /* 11728 80010B28 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 1172C 80010B2C 8FB60030 */  lw         $s6, 0x30($sp)
    /* 11730 80010B30 8FB70034 */  lw         $s7, 0x34($sp)
    /* 11734 80010B34 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 11738 80010B38 03E00008 */  jr         $ra
    /* 1173C 80010B3C 27BD0090 */   addiu     $sp, $sp, 0x90
endlabel joyThreadMain

/* players 0-3 read pads 0-3 again */
glabel joyResetPlayers
    /* 11740 80010B40 3C01800A */  lui        $at, %hi(D_800A7FB3)
    /* 11744 80010B44 240E0001 */  addiu      $t6, $zero, 0x1
    /* 11748 80010B48 240F0002 */  addiu      $t7, $zero, 0x2
    /* 1174C 80010B4C 24180003 */  addiu      $t8, $zero, 0x3
    /* 11750 80010B50 A0387FB3 */  sb         $t8, %lo(D_800A7FB3)($at)
    /* 11754 80010B54 A02F7FB2 */  sb         $t7, %lo(D_800A7FB2)($at)
    /* 11758 80010B58 A02E7FB1 */  sb         $t6, %lo(D_800A7FB1)($at)
    /* 1175C 80010B5C A0207FB0 */  sb         $zero, %lo(D_800A7FB0)($at)
    /* 11760 80010B60 03E00008 */  jr         $ra
    /* 11764 80010B64 00000000 */   nop
endlabel joyResetPlayers

/* DKR 78% (charselect_assign_players). */
glabel joyAssignPlayers
    /* 11768 80010B68 3C06800A */  lui        $a2, %hi(D_800A7FB0)
    /* 1176C 80010B6C 00001025 */  or         $v0, $zero, $zero
    /* 11770 80010B70 24C67FB0 */  addiu      $a2, $a2, %lo(D_800A7FB0)
    /* 11774 80010B74 00001825 */  or         $v1, $zero, $zero
    /* 11778 80010B78 00802825 */  or         $a1, $a0, $zero
  .L80010B7C:
    /* 1177C 80010B7C 80AE0000 */  lb         $t6, 0x0($a1)
    /* 11780 80010B80 00C27821 */  addu       $t7, $a2, $v0
    /* 11784 80010B84 51C00004 */  beql       $t6, $zero, .L80010B98
    /* 11788 80010B88 24630001 */   addiu     $v1, $v1, 0x1
    /* 1178C 80010B8C A1E30000 */  sb         $v1, 0x0($t7)
    /* 11790 80010B90 24420001 */  addiu      $v0, $v0, 0x1
    /* 11794 80010B94 24630001 */  addiu      $v1, $v1, 0x1
  .L80010B98:
    /* 11798 80010B98 28610004 */  slti       $at, $v1, 0x4
    /* 1179C 80010B9C 1420FFF7 */  bnez       $at, .L80010B7C
    /* 117A0 80010BA0 24A50001 */   addiu     $a1, $a1, 0x1
    /* 117A4 80010BA4 80980000 */  lb         $t8, 0x0($a0)
    /* 117A8 80010BA8 24090001 */  addiu      $t1, $zero, 0x1
    /* 117AC 80010BAC 00801825 */  or         $v1, $a0, $zero
    /* 117B0 80010BB0 17000003 */  bnez       $t8, .L80010BC0
    /* 117B4 80010BB4 00C2C821 */   addu      $t9, $a2, $v0
    /* 117B8 80010BB8 A3200000 */  sb         $zero, 0x0($t9)
    /* 117BC 80010BBC 24420001 */  addiu      $v0, $v0, 0x1
  .L80010BC0:
    /* 117C0 80010BC0 80680001 */  lb         $t0, 0x1($v1)
    /* 117C4 80010BC4 00C25021 */  addu       $t2, $a2, $v0
    /* 117C8 80010BC8 240C0002 */  addiu      $t4, $zero, 0x2
    /* 117CC 80010BCC 15000003 */  bnez       $t0, .L80010BDC
    /* 117D0 80010BD0 240F0003 */   addiu     $t7, $zero, 0x3
    /* 117D4 80010BD4 A1490000 */  sb         $t1, 0x0($t2)
    /* 117D8 80010BD8 24420001 */  addiu      $v0, $v0, 0x1
  .L80010BDC:
    /* 117DC 80010BDC 806B0002 */  lb         $t3, 0x2($v1)
    /* 117E0 80010BE0 00C26821 */  addu       $t5, $a2, $v0
    /* 117E4 80010BE4 55600004 */  bnel       $t3, $zero, .L80010BF8
    /* 117E8 80010BE8 806E0003 */   lb        $t6, 0x3($v1)
    /* 117EC 80010BEC A1AC0000 */  sb         $t4, 0x0($t5)
    /* 117F0 80010BF0 24420001 */  addiu      $v0, $v0, 0x1
    /* 117F4 80010BF4 806E0003 */  lb         $t6, 0x3($v1)
  .L80010BF8:
    /* 117F8 80010BF8 00C2C021 */  addu       $t8, $a2, $v0
    /* 117FC 80010BFC 15C00002 */  bnez       $t6, .L80010C08
    /* 11800 80010C00 00000000 */   nop
    /* 11804 80010C04 A30F0000 */  sb         $t7, 0x0($t8)
  .L80010C08:
    /* 11808 80010C08 03E00008 */  jr         $ra
    /* 1180C 80010C0C 00000000 */   nop
endlabel joyAssignPlayers

/* DKR 100% (input_player_id). */
glabel joyGetPlayerId
    /* 11810 80010C10 3C02800A */  lui        $v0, %hi(D_800A7FB0)
    /* 11814 80010C14 00441021 */  addu       $v0, $v0, $a0
    /* 11818 80010C18 90427FB0 */  lbu        $v0, %lo(D_800A7FB0)($v0)
    /* 1181C 80010C1C 03E00008 */  jr         $ra
    /* 11820 80010C20 00000000 */   nop
endlabel joyGetPlayerId

/* swaps the pads of the first two players */
glabel joySwapPlayers
    /* 11824 80010C24 3C03800A */  lui        $v1, %hi(D_800A7FB0)
    /* 11828 80010C28 24637FB0 */  addiu      $v1, $v1, %lo(D_800A7FB0)
    /* 1182C 80010C2C 90620000 */  lbu        $v0, 0x0($v1)
    /* 11830 80010C30 906E0001 */  lbu        $t6, 0x1($v1)
    /* 11834 80010C34 A0620001 */  sb         $v0, 0x1($v1)
    /* 11838 80010C38 A06E0000 */  sb         $t6, 0x0($v1)
    /* 1183C 80010C3C 03E00008 */  jr         $ra
    /* 11840 80010C40 00000000 */   nop
endlabel joySwapPlayers

/* Buttons held down on a player's controller. */
glabel joyGetButtons
    /* 11844 80010C44 18800003 */  blez       $a0, .L80010C54
    /* 11848 80010C48 00047040 */   sll       $t6, $a0, 1
    /* 1184C 80010C4C 03E00008 */  jr         $ra
    /* 11850 80010C50 00001025 */   or        $v0, $zero, $zero
  .L80010C54:
    /* 11854 80010C54 3C18800A */  lui        $t8, %hi(D_800A7FB0)
    /* 11858 80010C58 0304C021 */  addu       $t8, $t8, $a0
    /* 1185C 80010C5C 93187FB0 */  lbu        $t8, %lo(D_800A7FB0)($t8)
    /* 11860 80010C60 3C0F8009 */  lui        $t7, %hi(D_8008C8A8)
    /* 11864 80010C64 3C08800A */  lui        $t0, %hi(D_800A7F88)
    /* 11868 80010C68 0018C880 */  sll        $t9, $t8, 2
    /* 1186C 80010C6C 0338C823 */  subu       $t9, $t9, $t8
    /* 11870 80010C70 0019C840 */  sll        $t9, $t9, 1
    /* 11874 80010C74 01194021 */  addu       $t0, $t0, $t9
    /* 11878 80010C78 01EE7821 */  addu       $t7, $t7, $t6
    /* 1187C 80010C7C 95EFC8A8 */  lhu        $t7, %lo(D_8008C8A8)($t7)
    /* 11880 80010C80 95087F88 */  lhu        $t0, %lo(D_800A7F88)($t0)
    /* 11884 80010C84 01E81024 */  and        $v0, $t7, $t0
    /* 11888 80010C88 3049FFFF */  andi       $t1, $v0, 0xFFFF
    /* 1188C 80010C8C 01201025 */  or         $v0, $t1, $zero
    /* 11890 80010C90 03E00008 */  jr         $ra
    /* 11894 80010C94 00000000 */   nop
endlabel joyGetButtons

/* joyGetButtons for one sample of the double buffer. */
glabel joyGetButtonsAt
    /* 11898 80010C98 18800003 */  blez       $a0, .L80010CA8
    /* 1189C 80010C9C 3C06800A */   lui       $a2, %hi(D_800A7DB8)
    /* 118A0 80010CA0 03E00008 */  jr         $ra
    /* 118A4 80010CA4 00001025 */   or        $v0, $zero, $zero
  .L80010CA8:
    /* 118A8 80010CA8 04A10007 */  bgez       $a1, .L80010CC8
    /* 118AC 80010CAC 00044040 */   sll       $t0, $a0, 1
    /* 118B0 80010CB0 3C03800A */  lui        $v1, %hi(D_800A7DB0)
    /* 118B4 80010CB4 90637DB0 */  lbu        $v1, %lo(D_800A7DB0)($v1)
    /* 118B8 80010CB8 00002825 */  or         $a1, $zero, $zero
    /* 118BC 80010CBC 386E0001 */  xori       $t6, $v1, 0x1
    /* 118C0 80010CC0 1000000C */  b          .L80010CF4
    /* 118C4 80010CC4 01C01825 */   or        $v1, $t6, $zero
  .L80010CC8:
    /* 118C8 80010CC8 3C03800A */  lui        $v1, %hi(D_800A7DB0)
    /* 118CC 80010CCC 90637DB0 */  lbu        $v1, %lo(D_800A7DB0)($v1)
    /* 118D0 80010CD0 3C02800A */  lui        $v0, %hi(D_800A7DB2)
    /* 118D4 80010CD4 386F0001 */  xori       $t7, $v1, 0x1
    /* 118D8 80010CD8 004F1021 */  addu       $v0, $v0, $t7
    /* 118DC 80010CDC 90427DB2 */  lbu        $v0, %lo(D_800A7DB2)($v0)
    /* 118E0 80010CE0 01E01825 */  or         $v1, $t7, $zero
    /* 118E4 80010CE4 00A2082A */  slt        $at, $a1, $v0
    /* 118E8 80010CE8 14200002 */  bnez       $at, .L80010CF4
    /* 118EC 80010CEC 00000000 */   nop
    /* 118F0 80010CF0 2445FFFF */  addiu      $a1, $v0, -0x1
  .L80010CF4:
    /* 118F4 80010CF4 3C0A800A */  lui        $t2, %hi(D_800A7FB0)
    /* 118F8 80010CF8 01445021 */  addu       $t2, $t2, $a0
    /* 118FC 80010CFC 914A7FB0 */  lbu        $t2, %lo(D_800A7FB0)($t2)
    /* 11900 80010D00 0003C080 */  sll        $t8, $v1, 2
    /* 11904 80010D04 00D83021 */  addu       $a2, $a2, $t8
    /* 11908 80010D08 8CC67DB8 */  lw         $a2, %lo(D_800A7DB8)($a2)
    /* 1190C 80010D0C 0005C880 */  sll        $t9, $a1, 2
    /* 11910 80010D10 0325C821 */  addu       $t9, $t9, $a1
    /* 11914 80010D14 000A5880 */  sll        $t3, $t2, 2
    /* 11918 80010D18 0019C8C0 */  sll        $t9, $t9, 3
    /* 1191C 80010D1C 016A5823 */  subu       $t3, $t3, $t2
    /* 11920 80010D20 000B5840 */  sll        $t3, $t3, 1
    /* 11924 80010D24 3C098009 */  lui        $t1, %hi(D_8008C8A8)
    /* 11928 80010D28 03263021 */  addu       $a2, $t9, $a2
    /* 1192C 80010D2C 00CB6021 */  addu       $t4, $a2, $t3
    /* 11930 80010D30 01284821 */  addu       $t1, $t1, $t0
    /* 11934 80010D34 9529C8A8 */  lhu        $t1, %lo(D_8008C8A8)($t1)
    /* 11938 80010D38 958D0000 */  lhu        $t5, 0x0($t4)
    /* 1193C 80010D3C 012D1024 */  and        $v0, $t1, $t5
    /* 11940 80010D40 304EFFFF */  andi       $t6, $v0, 0xFFFF
    /* 11944 80010D44 01C01025 */  or         $v0, $t6, $zero
    /* 11948 80010D48 03E00008 */  jr         $ra
    /* 1194C 80010D4C 00000000 */   nop
endlabel joyGetButtonsAt

/* Buttons that went down this frame. */
glabel joyGetPressed
    /* 11950 80010D50 18800003 */  blez       $a0, .L80010D60
    /* 11954 80010D54 00047040 */   sll       $t6, $a0, 1
    /* 11958 80010D58 03E00008 */  jr         $ra
    /* 1195C 80010D5C 00001025 */   or        $v0, $zero, $zero
  .L80010D60:
    /* 11960 80010D60 3C18800A */  lui        $t8, %hi(D_800A7FB0)
    /* 11964 80010D64 0304C021 */  addu       $t8, $t8, $a0
    /* 11968 80010D68 93187FB0 */  lbu        $t8, %lo(D_800A7FB0)($t8)
    /* 1196C 80010D6C 3C0F8009 */  lui        $t7, %hi(D_8008C8A8)
    /* 11970 80010D70 3C08800A */  lui        $t0, %hi(D_800A7FA0)
    /* 11974 80010D74 0018C840 */  sll        $t9, $t8, 1
    /* 11978 80010D78 01194021 */  addu       $t0, $t0, $t9
    /* 1197C 80010D7C 01EE7821 */  addu       $t7, $t7, $t6
    /* 11980 80010D80 95EFC8A8 */  lhu        $t7, %lo(D_8008C8A8)($t7)
    /* 11984 80010D84 95087FA0 */  lhu        $t0, %lo(D_800A7FA0)($t0)
    /* 11988 80010D88 01E81024 */  and        $v0, $t7, $t0
    /* 1198C 80010D8C 3049FFFF */  andi       $t1, $v0, 0xFFFF
    /* 11990 80010D90 01201025 */  or         $v0, $t1, $zero
    /* 11994 80010D94 03E00008 */  jr         $ra
    /* 11998 80010D98 00000000 */   nop
endlabel joyGetPressed

/* new button presses without applying the button mask */
glabel joyGetPressedRaw
    /* 1199C 80010D9C 18800003 */  blez       $a0, .L80010DAC
    /* 119A0 80010DA0 3C0E800A */   lui       $t6, %hi(D_800A7FB0)
    /* 119A4 80010DA4 03E00008 */  jr         $ra
    /* 119A8 80010DA8 00001025 */   or        $v0, $zero, $zero
  .L80010DAC:
    /* 119AC 80010DAC 01C47021 */  addu       $t6, $t6, $a0
    /* 119B0 80010DB0 91CE7FB0 */  lbu        $t6, %lo(D_800A7FB0)($t6)
    /* 119B4 80010DB4 3C02800A */  lui        $v0, %hi(D_800A7FA0)
    /* 119B8 80010DB8 000E7840 */  sll        $t7, $t6, 1
    /* 119BC 80010DBC 004F1021 */  addu       $v0, $v0, $t7
    /* 119C0 80010DC0 94427FA0 */  lhu        $v0, %lo(D_800A7FA0)($v0)
    /* 119C4 80010DC4 03E00008 */  jr         $ra
    /* 119C8 80010DC8 00000000 */   nop
endlabel joyGetPressedRaw

/* joyGetPressed for one sample of the double buffer. */
glabel joyGetPressedAt
    /* 119CC 80010DCC 18800003 */  blez       $a0, .L80010DDC
    /* 119D0 80010DD0 3C06800A */   lui       $a2, %hi(D_800A7DB8)
    /* 119D4 80010DD4 03E00008 */  jr         $ra
    /* 119D8 80010DD8 00001025 */   or        $v0, $zero, $zero
  .L80010DDC:
    /* 119DC 80010DDC 04A10007 */  bgez       $a1, .L80010DFC
    /* 119E0 80010DE0 00044040 */   sll       $t0, $a0, 1
    /* 119E4 80010DE4 3C03800A */  lui        $v1, %hi(D_800A7DB0)
    /* 119E8 80010DE8 90637DB0 */  lbu        $v1, %lo(D_800A7DB0)($v1)
    /* 119EC 80010DEC 00002825 */  or         $a1, $zero, $zero
    /* 119F0 80010DF0 386E0001 */  xori       $t6, $v1, 0x1
    /* 119F4 80010DF4 1000000C */  b          .L80010E28
    /* 119F8 80010DF8 01C01825 */   or        $v1, $t6, $zero
  .L80010DFC:
    /* 119FC 80010DFC 3C03800A */  lui        $v1, %hi(D_800A7DB0)
    /* 11A00 80010E00 90637DB0 */  lbu        $v1, %lo(D_800A7DB0)($v1)
    /* 11A04 80010E04 3C02800A */  lui        $v0, %hi(D_800A7DB2)
    /* 11A08 80010E08 386F0001 */  xori       $t7, $v1, 0x1
    /* 11A0C 80010E0C 004F1021 */  addu       $v0, $v0, $t7
    /* 11A10 80010E10 90427DB2 */  lbu        $v0, %lo(D_800A7DB2)($v0)
    /* 11A14 80010E14 01E01825 */  or         $v1, $t7, $zero
    /* 11A18 80010E18 00A2082A */  slt        $at, $a1, $v0
    /* 11A1C 80010E1C 54200003 */  bnel       $at, $zero, .L80010E2C
    /* 11A20 80010E20 0003C080 */   sll       $t8, $v1, 2
    /* 11A24 80010E24 2445FFFF */  addiu      $a1, $v0, -0x1
  .L80010E28:
    /* 11A28 80010E28 0003C080 */  sll        $t8, $v1, 2
  .L80010E2C:
    /* 11A2C 80010E2C 3C0A800A */  lui        $t2, %hi(D_800A7FB0)
    /* 11A30 80010E30 00D83021 */  addu       $a2, $a2, $t8
    /* 11A34 80010E34 01445021 */  addu       $t2, $t2, $a0
    /* 11A38 80010E38 8CC67DB8 */  lw         $a2, %lo(D_800A7DB8)($a2)
    /* 11A3C 80010E3C 914A7FB0 */  lbu        $t2, %lo(D_800A7FB0)($t2)
    /* 11A40 80010E40 0005C880 */  sll        $t9, $a1, 2
    /* 11A44 80010E44 0325C821 */  addu       $t9, $t9, $a1
    /* 11A48 80010E48 0019C8C0 */  sll        $t9, $t9, 3
    /* 11A4C 80010E4C 3C098009 */  lui        $t1, %hi(D_8008C8A8)
    /* 11A50 80010E50 03263021 */  addu       $a2, $t9, $a2
    /* 11A54 80010E54 000A5840 */  sll        $t3, $t2, 1
    /* 11A58 80010E58 00CB6021 */  addu       $t4, $a2, $t3
    /* 11A5C 80010E5C 01284821 */  addu       $t1, $t1, $t0
    /* 11A60 80010E60 9529C8A8 */  lhu        $t1, %lo(D_8008C8A8)($t1)
    /* 11A64 80010E64 958D0018 */  lhu        $t5, 0x18($t4)
    /* 11A68 80010E68 012D1024 */  and        $v0, $t1, $t5
    /* 11A6C 80010E6C 304EFFFF */  andi       $t6, $v0, 0xFFFF
    /* 11A70 80010E70 01C01025 */  or         $v0, $t6, $zero
    /* 11A74 80010E74 03E00008 */  jr         $ra
    /* 11A78 80010E78 00000000 */   nop
endlabel joyGetPressedAt

/* Buttons that were let go this frame. */
glabel joyGetReleased
    /* 11A7C 80010E7C 18800003 */  blez       $a0, .L80010E8C
    /* 11A80 80010E80 00047040 */   sll       $t6, $a0, 1
    /* 11A84 80010E84 03E00008 */  jr         $ra
    /* 11A88 80010E88 00001025 */   or        $v0, $zero, $zero
  .L80010E8C:
    /* 11A8C 80010E8C 3C18800A */  lui        $t8, %hi(D_800A7FB0)
    /* 11A90 80010E90 0304C021 */  addu       $t8, $t8, $a0
    /* 11A94 80010E94 93187FB0 */  lbu        $t8, %lo(D_800A7FB0)($t8)
    /* 11A98 80010E98 3C0F8009 */  lui        $t7, %hi(D_8008C8A8)
    /* 11A9C 80010E9C 3C08800A */  lui        $t0, %hi(D_800A7FA8)
    /* 11AA0 80010EA0 0018C840 */  sll        $t9, $t8, 1
    /* 11AA4 80010EA4 01194021 */  addu       $t0, $t0, $t9
    /* 11AA8 80010EA8 01EE7821 */  addu       $t7, $t7, $t6
    /* 11AAC 80010EAC 95EFC8A8 */  lhu        $t7, %lo(D_8008C8A8)($t7)
    /* 11AB0 80010EB0 95087FA8 */  lhu        $t0, %lo(D_800A7FA8)($t0)
    /* 11AB4 80010EB4 01E81024 */  and        $v0, $t7, $t0
    /* 11AB8 80010EB8 3049FFFF */  andi       $t1, $v0, 0xFFFF
    /* 11ABC 80010EBC 01201025 */  or         $v0, $t1, $zero
    /* 11AC0 80010EC0 03E00008 */  jr         $ra
    /* 11AC4 80010EC4 00000000 */   nop
endlabel joyGetReleased

/* joyGetReleased for one sample of the double buffer. */
glabel joyGetReleasedAt
    /* 11AC8 80010EC8 18800003 */  blez       $a0, .L80010ED8
    /* 11ACC 80010ECC 3C06800A */   lui       $a2, %hi(D_800A7DB8)
    /* 11AD0 80010ED0 03E00008 */  jr         $ra
    /* 11AD4 80010ED4 00001025 */   or        $v0, $zero, $zero
  .L80010ED8:
    /* 11AD8 80010ED8 04A10007 */  bgez       $a1, .L80010EF8
    /* 11ADC 80010EDC 00044040 */   sll       $t0, $a0, 1
    /* 11AE0 80010EE0 3C03800A */  lui        $v1, %hi(D_800A7DB0)
    /* 11AE4 80010EE4 90637DB0 */  lbu        $v1, %lo(D_800A7DB0)($v1)
    /* 11AE8 80010EE8 00002825 */  or         $a1, $zero, $zero
    /* 11AEC 80010EEC 386E0001 */  xori       $t6, $v1, 0x1
    /* 11AF0 80010EF0 1000000C */  b          .L80010F24
    /* 11AF4 80010EF4 01C01825 */   or        $v1, $t6, $zero
  .L80010EF8:
    /* 11AF8 80010EF8 3C03800A */  lui        $v1, %hi(D_800A7DB0)
    /* 11AFC 80010EFC 90637DB0 */  lbu        $v1, %lo(D_800A7DB0)($v1)
    /* 11B00 80010F00 3C02800A */  lui        $v0, %hi(D_800A7DB2)
    /* 11B04 80010F04 386F0001 */  xori       $t7, $v1, 0x1
    /* 11B08 80010F08 004F1021 */  addu       $v0, $v0, $t7
    /* 11B0C 80010F0C 90427DB2 */  lbu        $v0, %lo(D_800A7DB2)($v0)
    /* 11B10 80010F10 01E01825 */  or         $v1, $t7, $zero
    /* 11B14 80010F14 00A2082A */  slt        $at, $a1, $v0
    /* 11B18 80010F18 54200003 */  bnel       $at, $zero, .L80010F28
    /* 11B1C 80010F1C 0003C080 */   sll       $t8, $v1, 2
    /* 11B20 80010F20 2445FFFF */  addiu      $a1, $v0, -0x1
  .L80010F24:
    /* 11B24 80010F24 0003C080 */  sll        $t8, $v1, 2
  .L80010F28:
    /* 11B28 80010F28 3C0A800A */  lui        $t2, %hi(D_800A7FB0)
    /* 11B2C 80010F2C 00D83021 */  addu       $a2, $a2, $t8
    /* 11B30 80010F30 01445021 */  addu       $t2, $t2, $a0
    /* 11B34 80010F34 8CC67DB8 */  lw         $a2, %lo(D_800A7DB8)($a2)
    /* 11B38 80010F38 914A7FB0 */  lbu        $t2, %lo(D_800A7FB0)($t2)
    /* 11B3C 80010F3C 0005C880 */  sll        $t9, $a1, 2
    /* 11B40 80010F40 0325C821 */  addu       $t9, $t9, $a1
    /* 11B44 80010F44 0019C8C0 */  sll        $t9, $t9, 3
    /* 11B48 80010F48 3C098009 */  lui        $t1, %hi(D_8008C8A8)
    /* 11B4C 80010F4C 03263021 */  addu       $a2, $t9, $a2
    /* 11B50 80010F50 000A5840 */  sll        $t3, $t2, 1
    /* 11B54 80010F54 00CB6021 */  addu       $t4, $a2, $t3
    /* 11B58 80010F58 01284821 */  addu       $t1, $t1, $t0
    /* 11B5C 80010F5C 9529C8A8 */  lhu        $t1, %lo(D_8008C8A8)($t1)
    /* 11B60 80010F60 958D0020 */  lhu        $t5, 0x20($t4)
    /* 11B64 80010F64 012D1024 */  and        $v0, $t1, $t5
    /* 11B68 80010F68 304EFFFF */  andi       $t6, $v0, 0xFFFF
    /* 11B6C 80010F6C 01C01025 */  or         $v0, $t6, $zero
    /* 11B70 80010F70 03E00008 */  jr         $ra
    /* 11B74 80010F74 00000000 */   nop
endlabel joyGetReleasedAt

/* DKR 63%. */
glabel joyClampStickX
    /* 11B78 80010F78 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 11B7C 80010F7C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 11B80 80010F80 00802825 */  or         $a1, $a0, $zero
    /* 11B84 80010F84 18A00003 */  blez       $a1, .L80010F94
    /* 11B88 80010F88 3C0E800A */   lui       $t6, %hi(D_800A7FB0)
    /* 11B8C 80010F8C 1000000A */  b          .L80010FB8
    /* 11B90 80010F90 00001025 */   or        $v0, $zero, $zero
  .L80010F94:
    /* 11B94 80010F94 01C57021 */  addu       $t6, $t6, $a1
    /* 11B98 80010F98 91CE7FB0 */  lbu        $t6, %lo(D_800A7FB0)($t6)
    /* 11B9C 80010F9C 3C04800A */  lui        $a0, %hi(D_800A7F8A)
    /* 11BA0 80010FA0 000E7880 */  sll        $t7, $t6, 2
    /* 11BA4 80010FA4 01EE7823 */  subu       $t7, $t7, $t6
    /* 11BA8 80010FA8 000F7840 */  sll        $t7, $t7, 1
    /* 11BAC 80010FAC 008F2021 */  addu       $a0, $a0, $t7
    /* 11BB0 80010FB0 0C00446F */  jal        joyDeadZone
    /* 11BB4 80010FB4 80847F8A */   lb        $a0, %lo(D_800A7F8A)($a0)
  .L80010FB8:
    /* 11BB8 80010FB8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 11BBC 80010FBC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 11BC0 80010FC0 03E00008 */  jr         $ra
    /* 11BC4 80010FC4 00000000 */   nop
endlabel joyClampStickX

/* Stick X of one sample of the double buffer. */
glabel joyGetStickXAt
    /* 11BC8 80010FC8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 11BCC 80010FCC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 11BD0 80010FD0 00803025 */  or         $a2, $a0, $zero
    /* 11BD4 80010FD4 18C00003 */  blez       $a2, .L80010FE4
    /* 11BD8 80010FD8 3C08800A */   lui       $t0, %hi(D_800A7FB0)
    /* 11BDC 80010FDC 10000023 */  b          .L8001106C
    /* 11BE0 80010FE0 00001025 */   or        $v0, $zero, $zero
  .L80010FE4:
    /* 11BE4 80010FE4 04A10007 */  bgez       $a1, .L80011004
    /* 11BE8 80010FE8 01064021 */   addu      $t0, $t0, $a2
    /* 11BEC 80010FEC 3C03800A */  lui        $v1, %hi(D_800A7DB0)
    /* 11BF0 80010FF0 90637DB0 */  lbu        $v1, %lo(D_800A7DB0)($v1)
    /* 11BF4 80010FF4 00002825 */  or         $a1, $zero, $zero
    /* 11BF8 80010FF8 386E0001 */  xori       $t6, $v1, 0x1
    /* 11BFC 80010FFC 1000000C */  b          .L80011030
    /* 11C00 80011000 01C01825 */   or        $v1, $t6, $zero
  .L80011004:
    /* 11C04 80011004 3C03800A */  lui        $v1, %hi(D_800A7DB0)
    /* 11C08 80011008 90637DB0 */  lbu        $v1, %lo(D_800A7DB0)($v1)
    /* 11C0C 8001100C 3C02800A */  lui        $v0, %hi(D_800A7DB2)
    /* 11C10 80011010 386F0001 */  xori       $t7, $v1, 0x1
    /* 11C14 80011014 004F1021 */  addu       $v0, $v0, $t7
    /* 11C18 80011018 90427DB2 */  lbu        $v0, %lo(D_800A7DB2)($v0)
    /* 11C1C 8001101C 01E01825 */  or         $v1, $t7, $zero
    /* 11C20 80011020 00A2082A */  slt        $at, $a1, $v0
    /* 11C24 80011024 14200002 */  bnez       $at, .L80011030
    /* 11C28 80011028 00000000 */   nop
    /* 11C2C 8001102C 2445FFFF */  addiu      $a1, $v0, -0x1
  .L80011030:
    /* 11C30 80011030 91087FB0 */  lbu        $t0, %lo(D_800A7FB0)($t0)
    /* 11C34 80011034 0003C080 */  sll        $t8, $v1, 2
    /* 11C38 80011038 3C02800A */  lui        $v0, %hi(D_800A7DB8)
    /* 11C3C 8001103C 00581021 */  addu       $v0, $v0, $t8
    /* 11C40 80011040 8C427DB8 */  lw         $v0, %lo(D_800A7DB8)($v0)
    /* 11C44 80011044 0005C880 */  sll        $t9, $a1, 2
    /* 11C48 80011048 0325C821 */  addu       $t9, $t9, $a1
    /* 11C4C 8001104C 00084880 */  sll        $t1, $t0, 2
    /* 11C50 80011050 0019C8C0 */  sll        $t9, $t9, 3
    /* 11C54 80011054 01284823 */  subu       $t1, $t1, $t0
    /* 11C58 80011058 00094840 */  sll        $t1, $t1, 1
    /* 11C5C 8001105C 03221021 */  addu       $v0, $t9, $v0
    /* 11C60 80011060 00495021 */  addu       $t2, $v0, $t1
    /* 11C64 80011064 0C00446F */  jal        joyDeadZone
    /* 11C68 80011068 81440002 */   lb        $a0, 0x2($t2)
  .L8001106C:
    /* 11C6C 8001106C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 11C70 80011070 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 11C74 80011074 03E00008 */  jr         $ra
    /* 11C78 80011078 00000000 */   nop
endlabel joyGetStickXAt

/* DKR 63%. */
glabel joyClampStickY
    /* 11C7C 8001107C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 11C80 80011080 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 11C84 80011084 00802825 */  or         $a1, $a0, $zero
    /* 11C88 80011088 18A00003 */  blez       $a1, .L80011098
    /* 11C8C 8001108C 3C0E800A */   lui       $t6, %hi(D_800A7FB0)
    /* 11C90 80011090 1000000A */  b          .L800110BC
    /* 11C94 80011094 00001025 */   or        $v0, $zero, $zero
  .L80011098:
    /* 11C98 80011098 01C57021 */  addu       $t6, $t6, $a1
    /* 11C9C 8001109C 91CE7FB0 */  lbu        $t6, %lo(D_800A7FB0)($t6)
    /* 11CA0 800110A0 3C04800A */  lui        $a0, %hi(D_800A7F8B)
    /* 11CA4 800110A4 000E7880 */  sll        $t7, $t6, 2
    /* 11CA8 800110A8 01EE7823 */  subu       $t7, $t7, $t6
    /* 11CAC 800110AC 000F7840 */  sll        $t7, $t7, 1
    /* 11CB0 800110B0 008F2021 */  addu       $a0, $a0, $t7
    /* 11CB4 800110B4 0C00446F */  jal        joyDeadZone
    /* 11CB8 800110B8 80847F8B */   lb        $a0, %lo(D_800A7F8B)($a0)
  .L800110BC:
    /* 11CBC 800110BC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 11CC0 800110C0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 11CC4 800110C4 03E00008 */  jr         $ra
    /* 11CC8 800110C8 00000000 */   nop
endlabel joyClampStickY

/* Stick Y of one sample of the double buffer. */
glabel joyGetStickYAt
    /* 11CCC 800110CC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 11CD0 800110D0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 11CD4 800110D4 00803025 */  or         $a2, $a0, $zero
    /* 11CD8 800110D8 18C00003 */  blez       $a2, .L800110E8
    /* 11CDC 800110DC 3C08800A */   lui       $t0, %hi(D_800A7FB0)
    /* 11CE0 800110E0 10000023 */  b          .L80011170
    /* 11CE4 800110E4 00001025 */   or        $v0, $zero, $zero
  .L800110E8:
    /* 11CE8 800110E8 04A10007 */  bgez       $a1, .L80011108
    /* 11CEC 800110EC 01064021 */   addu      $t0, $t0, $a2
    /* 11CF0 800110F0 3C03800A */  lui        $v1, %hi(D_800A7DB0)
    /* 11CF4 800110F4 90637DB0 */  lbu        $v1, %lo(D_800A7DB0)($v1)
    /* 11CF8 800110F8 00002825 */  or         $a1, $zero, $zero
    /* 11CFC 800110FC 386E0001 */  xori       $t6, $v1, 0x1
    /* 11D00 80011100 1000000C */  b          .L80011134
    /* 11D04 80011104 01C01825 */   or        $v1, $t6, $zero
  .L80011108:
    /* 11D08 80011108 3C03800A */  lui        $v1, %hi(D_800A7DB0)
    /* 11D0C 8001110C 90637DB0 */  lbu        $v1, %lo(D_800A7DB0)($v1)
    /* 11D10 80011110 3C02800A */  lui        $v0, %hi(D_800A7DB2)
    /* 11D14 80011114 386F0001 */  xori       $t7, $v1, 0x1
    /* 11D18 80011118 004F1021 */  addu       $v0, $v0, $t7
    /* 11D1C 8001111C 90427DB2 */  lbu        $v0, %lo(D_800A7DB2)($v0)
    /* 11D20 80011120 01E01825 */  or         $v1, $t7, $zero
    /* 11D24 80011124 00A2082A */  slt        $at, $a1, $v0
    /* 11D28 80011128 14200002 */  bnez       $at, .L80011134
    /* 11D2C 8001112C 00000000 */   nop
    /* 11D30 80011130 2445FFFF */  addiu      $a1, $v0, -0x1
  .L80011134:
    /* 11D34 80011134 91087FB0 */  lbu        $t0, %lo(D_800A7FB0)($t0)
    /* 11D38 80011138 0003C080 */  sll        $t8, $v1, 2
    /* 11D3C 8001113C 3C02800A */  lui        $v0, %hi(D_800A7DB8)
    /* 11D40 80011140 00581021 */  addu       $v0, $v0, $t8
    /* 11D44 80011144 8C427DB8 */  lw         $v0, %lo(D_800A7DB8)($v0)
    /* 11D48 80011148 0005C880 */  sll        $t9, $a1, 2
    /* 11D4C 8001114C 0325C821 */  addu       $t9, $t9, $a1
    /* 11D50 80011150 00084880 */  sll        $t1, $t0, 2
    /* 11D54 80011154 0019C8C0 */  sll        $t9, $t9, 3
    /* 11D58 80011158 01284823 */  subu       $t1, $t1, $t0
    /* 11D5C 8001115C 00094840 */  sll        $t1, $t1, 1
    /* 11D60 80011160 03221021 */  addu       $v0, $t9, $v0
    /* 11D64 80011164 00495021 */  addu       $t2, $v0, $t1
    /* 11D68 80011168 0C00446F */  jal        joyDeadZone
    /* 11D6C 8001116C 81440003 */   lb        $a0, 0x3($t2)
  .L80011170:
    /* 11D70 80011170 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 11D74 80011174 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 11D78 80011178 03E00008 */  jr         $ra
    /* 11D7C 8001117C 00000000 */   nop
endlabel joyGetStickYAt

/* Stick as menu steps (-1, 0, 1). */
glabel joyGetStickSteps
    /* 11D80 80011180 3C0E800A */  lui        $t6, %hi(D_800A7FB0)
    /* 11D84 80011184 25CE7FB0 */  addiu      $t6, $t6, %lo(D_800A7FB0)
    /* 11D88 80011188 008E1021 */  addu       $v0, $a0, $t6
    /* 11D8C 8001118C 904F0000 */  lbu        $t7, 0x0($v0)
    /* 11D90 80011190 3C18800A */  lui        $t8, %hi(D_800A7FC4)
    /* 11D94 80011194 3C08800A */  lui        $t0, %hi(D_800A7FC8)
    /* 11D98 80011198 030FC021 */  addu       $t8, $t8, $t7
    /* 11D9C 8001119C 83187FC4 */  lb         $t8, %lo(D_800A7FC4)($t8)
    /* 11DA0 800111A0 A0B80000 */  sb         $t8, 0x0($a1)
    /* 11DA4 800111A4 90590000 */  lbu        $t9, 0x0($v0)
    /* 11DA8 800111A8 01194021 */  addu       $t0, $t0, $t9
    /* 11DAC 800111AC 81087FC8 */  lb         $t0, %lo(D_800A7FC8)($t0)
    /* 11DB0 800111B0 A0C80000 */  sb         $t0, 0x0($a2)
    /* 11DB4 800111B4 03E00008 */  jr         $ra
    /* 11DB8 800111B8 00000000 */   nop
endlabel joyGetStickSteps

/* Takes 8 off the stick value and limits it to 70. */
glabel joyDeadZone
    /* 11DBC 800111BC AFA40000 */  sw         $a0, 0x0($sp)
    /* 11DC0 800111C0 00047600 */  sll        $t6, $a0, 24
    /* 11DC4 800111C4 000E2603 */  sra        $a0, $t6, 24
    /* 11DC8 800111C8 3C188009 */  lui        $t8, %hi(D_8008C8B0)
    /* 11DCC 800111CC 9318C8B0 */  lbu        $t8, %lo(D_8008C8B0)($t8)
    /* 11DD0 800111D0 28810008 */  slti       $at, $a0, 0x8
    /* 11DD4 800111D4 13000003 */  beqz       $t8, .L800111E4
    /* 11DD8 800111D8 00000000 */   nop
    /* 11DDC 800111DC 03E00008 */  jr         $ra
    /* 11DE0 800111E0 00001025 */   or        $v0, $zero, $zero
  .L800111E4:
    /* 11DE4 800111E4 10200005 */  beqz       $at, .L800111FC
    /* 11DE8 800111E8 2881FFF9 */   slti      $at, $a0, -0x7
    /* 11DEC 800111EC 14200003 */  bnez       $at, .L800111FC
    /* 11DF0 800111F0 00000000 */   nop
    /* 11DF4 800111F4 03E00008 */  jr         $ra
    /* 11DF8 800111F8 00001025 */   or        $v0, $zero, $zero
  .L800111FC:
    /* 11DFC 800111FC 5880000A */  blezl      $a0, .L80011228
    /* 11E00 80011200 24840008 */   addiu     $a0, $a0, 0x8
    /* 11E04 80011204 2484FFF8 */  addiu      $a0, $a0, -0x8
    /* 11E08 80011208 0004CE00 */  sll        $t9, $a0, 24
    /* 11E0C 8001120C 00192603 */  sra        $a0, $t9, 24
    /* 11E10 80011210 28810047 */  slti       $at, $a0, 0x47
    /* 11E14 80011214 5420000B */  bnel       $at, $zero, .L80011244
    /* 11E18 80011218 00801025 */   or        $v0, $a0, $zero
    /* 11E1C 8001121C 10000008 */  b          .L80011240
    /* 11E20 80011220 24040046 */   addiu     $a0, $zero, 0x46
    /* 11E24 80011224 24840008 */  addiu      $a0, $a0, 0x8
  .L80011228:
    /* 11E28 80011228 00044E00 */  sll        $t1, $a0, 24
    /* 11E2C 8001122C 00092603 */  sra        $a0, $t1, 24
    /* 11E30 80011230 2881FFBA */  slti       $at, $a0, -0x46
    /* 11E34 80011234 50200003 */  beql       $at, $zero, .L80011244
    /* 11E38 80011238 00801025 */   or        $v0, $a0, $zero
    /* 11E3C 8001123C 2404FFBA */  addiu      $a0, $zero, -0x46
  .L80011240:
    /* 11E40 80011240 00801025 */  or         $v0, $a0, $zero
  .L80011244:
    /* 11E44 80011244 03E00008 */  jr         $ra
    /* 11E48 80011248 00000000 */   nop
endlabel joyDeadZone

/* clears the press and release masks for good; no caller */
glabel joyBlockPresses
    /* 11E4C 8001124C 3C018009 */  lui        $at, %hi(D_8008C8A4)
    /* 11E50 80011250 A420C8A4 */  sh         $zero, %lo(D_8008C8A4)($at)
    /* 11E54 80011254 03E00008 */  jr         $ra
    /* 11E58 80011258 00000000 */   nop
endlabel joyBlockPresses

/* Buttons in the mask no longer count as pressed for this frame. */
glabel joyMaskButtons
    /* 11E5C 8001125C AFA50004 */  sw         $a1, 0x4($sp)
    /* 11E60 80011260 30AEFFFF */  andi       $t6, $a1, 0xFFFF
    /* 11E64 80011264 01C02825 */  or         $a1, $t6, $zero
    /* 11E68 80011268 3C188009 */  lui        $t8, %hi(D_8008C8A8)
    /* 11E6C 8001126C 2718C8A8 */  addiu      $t8, $t8, %lo(D_8008C8A8)
    /* 11E70 80011270 00047840 */  sll        $t7, $a0, 1
    /* 11E74 80011274 01F81021 */  addu       $v0, $t7, $t8
    /* 11E78 80011278 94590000 */  lhu        $t9, 0x0($v0)
    /* 11E7C 8001127C 00A04027 */  not        $t0, $a1
    /* 11E80 80011280 03284824 */  and        $t1, $t9, $t0
    /* 11E84 80011284 A4490000 */  sh         $t1, 0x0($v0)
    /* 11E88 80011288 03E00008 */  jr         $ra
    /* 11E8C 8001128C 00000000 */   nop
endlabel joyMaskButtons

/* stick reads as centred until the next pad frame */
glabel joyIgnoreStick
    /* 11E90 80011290 AFA40000 */  sw         $a0, 0x0($sp)
    /* 11E94 80011294 240E0001 */  addiu      $t6, $zero, 0x1
    /* 11E98 80011298 3C018009 */  lui        $at, %hi(D_8008C8B0)
    /* 11E9C 8001129C A02EC8B0 */  sb         $t6, %lo(D_8008C8B0)($at)
    /* 11EA0 800112A0 03E00008 */  jr         $ra
    /* 11EA4 800112A4 00000000 */   nop
endlabel joyIgnoreStick

/* frames before a held stick counts again */
glabel joySetStickRepeat
    /* 11EA8 800112A8 AFA40000 */  sw         $a0, 0x0($sp)
    /* 11EAC 800112AC 00047600 */  sll        $t6, $a0, 24
    /* 11EB0 800112B0 000E2603 */  sra        $a0, $t6, 24
    /* 11EB4 800112B4 3C01800B */  lui        $at, %hi(D_800A8638)
    /* 11EB8 800112B8 A0248638 */  sb         $a0, %lo(D_800A8638)($at)
    /* 11EBC 800112BC 03E00008 */  jr         $ra
    /* 11EC0 800112C0 00000000 */   nop
endlabel joySetStickRepeat

/* puts the stick repeat back to 5 frames */
glabel joyResetStickRepeat
    /* 11EC4 800112C4 240E0005 */  addiu      $t6, $zero, 0x5
    /* 11EC8 800112C8 3C01800B */  lui        $at, %hi(D_800A8638)
    /* 11ECC 800112CC A02E8638 */  sb         $t6, %lo(D_800A8638)($at)
    /* 11ED0 800112D0 03E00008 */  jr         $ra
    /* 11ED4 800112D4 00000000 */   nop
endlabel joyResetStickRepeat

/* always 1 */
glabel joyReturnOne
    /* 11ED8 800112D8 24020001 */  addiu      $v0, $zero, 0x1
    /* 11EDC 800112DC 03E00008 */  jr         $ra
    /* 11EE0 800112E0 00000000 */   nop
endlabel joyReturnOne
    /* 11EE4 800112E4 00000000 */  nop
    /* 11EE8 800112E8 00000000 */  nop
    /* 11EEC 800112EC 00000000 */  nop
