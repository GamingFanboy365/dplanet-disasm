.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra flash: sets the bus timing of the save chip handle. */
glabel osFlashReInit
    /* 5F660 8005EA60 308400FF */  andi       $a0, $a0, 0xFF
    /* 5F664 8005EA64 30A500FF */  andi       $a1, $a1, 0xFF
    /* 5F668 8005EA68 30C600FF */  andi       $a2, $a2, 0xFF
    /* 5F66C 8005EA6C 30E700FF */  andi       $a3, $a3, 0xFF
    /* 5F670 8005EA70 8FAE0010 */  lw         $t6, 0x10($sp)
    /* 5F674 8005EA74 3C01A000 */  lui        $at, (0xA0000000 >> 16)
    /* 5F678 8005EA78 01C17825 */  or         $t7, $t6, $at
    /* 5F67C 8005EA7C 3C01800C */  lui        $at, %hi(D_800BE15C)
    /* 5F680 8005EA80 AC2FE15C */  sw         $t7, %lo(D_800BE15C)($at)
    /* 5F684 8005EA84 3C18800C */  lui        $t8, %hi(D_800BE154)
    /* 5F688 8005EA88 9318E154 */  lbu        $t8, %lo(D_800BE154)($t8)
    /* 5F68C 8005EA8C 00000000 */  nop
    /* 5F690 8005EA90 27190001 */  addiu      $t9, $t8, 0x1
    /* 5F694 8005EA94 3C01800C */  lui        $at, %hi(D_800BE154)
    /* 5F698 8005EA98 A039E154 */  sb         $t9, %lo(D_800BE154)($at)
    /* 5F69C 8005EA9C 3C01800C */  lui        $at, %hi(D_800BE155)
    /* 5F6A0 8005EAA0 A024E155 */  sb         $a0, %lo(D_800BE155)($at)
    /* 5F6A4 8005EAA4 3C01800C */  lui        $at, %hi(D_800BE158)
    /* 5F6A8 8005EAA8 A025E158 */  sb         $a1, %lo(D_800BE158)($at)
    /* 5F6AC 8005EAAC 3C01800C */  lui        $at, %hi(D_800BE156)
    /* 5F6B0 8005EAB0 A026E156 */  sb         $a2, %lo(D_800BE156)($at)
    /* 5F6B4 8005EAB4 3C01800C */  lui        $at, %hi(D_800BE157)
    /* 5F6B8 8005EAB8 A027E157 */  sb         $a3, %lo(D_800BE157)($at)
    /* 5F6BC 8005EABC 24080001 */  addiu      $t0, $zero, 0x1
    /* 5F6C0 8005EAC0 3C01800C */  lui        $at, %hi(D_800BE159)
    /* 5F6C4 8005EAC4 A028E159 */  sb         $t0, %lo(D_800BE159)($at)
    /* 5F6C8 8005EAC8 3C02800C */  lui        $v0, %hi(D_800BE150)
    /* 5F6CC 8005EACC 2442E150 */  addiu      $v0, $v0, %lo(D_800BE150)
    /* 5F6D0 8005EAD0 03E00008 */  jr         $ra
    /* 5F6D4 8005EAD4 00000000 */   nop
    /* 5F6D8 8005EAD8 03E00008 */  jr         $ra
    /* 5F6DC 8005EADC 00000000 */   nop
    /* 5F6E0 8005EAE0 03E00008 */  jr         $ra
    /* 5F6E4 8005EAE4 00000000 */   nop
endlabel osFlashReInit

/* libultra flash: makes the handle at 0xA8000000 and reads the chip type. */
glabel osFlashInit
    /* 5F6E8 8005EAE8 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 5F6EC 8005EAEC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5F6F0 8005EAF0 3C04800C */  lui        $a0, %hi(D_800BE138)
    /* 5F6F4 8005EAF4 2484E138 */  addiu      $a0, $a0, %lo(D_800BE138)
    /* 5F6F8 8005EAF8 3C05800C */  lui        $a1, %hi(D_800BE1C4)
    /* 5F6FC 8005EAFC 24A5E1C4 */  addiu      $a1, $a1, %lo(D_800BE1C4)
    /* 5F700 8005EB00 24060001 */  addiu      $a2, $zero, 0x1
    /* 5F704 8005EB04 0C01F510 */  jal        osCreateMesgQueue
    /* 5F708 8005EB08 00000000 */   nop
    /* 5F70C 8005EB0C 3C0E800C */  lui        $t6, %hi(D_800BE15C)
    /* 5F710 8005EB10 8DCEE15C */  lw         $t6, %lo(D_800BE15C)($t6)
    /* 5F714 8005EB14 3C01A800 */  lui        $at, (0xA8000000 >> 16)
    /* 5F718 8005EB18 15C10005 */  bne        $t6, $at, .L8005EB30
    /* 5F71C 8005EB1C 00000000 */   nop
    /* 5F720 8005EB20 3C02800C */  lui        $v0, %hi(D_800BE150)
    /* 5F724 8005EB24 2442E150 */  addiu      $v0, $v0, %lo(D_800BE150)
    /* 5F728 8005EB28 10000040 */  b          .L8005EC2C
    /* 5F72C 8005EB2C 00000000 */   nop
  .L8005EB30:
    /* 5F730 8005EB30 240F0008 */  addiu      $t7, $zero, 0x8
    /* 5F734 8005EB34 3C01800C */  lui        $at, %hi(D_800BE154)
    /* 5F738 8005EB38 A02FE154 */  sb         $t7, %lo(D_800BE154)($at)
    /* 5F73C 8005EB3C 3C18A800 */  lui        $t8, (0xA8000000 >> 16)
    /* 5F740 8005EB40 3C01800C */  lui        $at, %hi(D_800BE15C)
    /* 5F744 8005EB44 AC38E15C */  sw         $t8, %lo(D_800BE15C)($at)
    /* 5F748 8005EB48 24190005 */  addiu      $t9, $zero, 0x5
    /* 5F74C 8005EB4C 3C01800C */  lui        $at, %hi(D_800BE155)
    /* 5F750 8005EB50 A039E155 */  sb         $t9, %lo(D_800BE155)($at)
    /* 5F754 8005EB54 2408000C */  addiu      $t0, $zero, 0xC
    /* 5F758 8005EB58 3C01800C */  lui        $at, %hi(D_800BE158)
    /* 5F75C 8005EB5C A028E158 */  sb         $t0, %lo(D_800BE158)($at)
    /* 5F760 8005EB60 2409000F */  addiu      $t1, $zero, 0xF
    /* 5F764 8005EB64 3C01800C */  lui        $at, %hi(D_800BE156)
    /* 5F768 8005EB68 A029E156 */  sb         $t1, %lo(D_800BE156)($at)
    /* 5F76C 8005EB6C 240A0002 */  addiu      $t2, $zero, 0x2
    /* 5F770 8005EB70 3C01800C */  lui        $at, %hi(D_800BE157)
    /* 5F774 8005EB74 A02AE157 */  sb         $t2, %lo(D_800BE157)($at)
    /* 5F778 8005EB78 240B0001 */  addiu      $t3, $zero, 0x1
    /* 5F77C 8005EB7C 3C01800C */  lui        $at, %hi(D_800BE159)
    /* 5F780 8005EB80 A02BE159 */  sb         $t3, %lo(D_800BE159)($at)
    /* 5F784 8005EB84 3C01800C */  lui        $at, %hi(D_800BE160)
    /* 5F788 8005EB88 AC20E160 */  sw         $zero, %lo(D_800BE160)($at)
    /* 5F78C 8005EB8C 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5F790 8005EB90 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5F794 8005EB94 24840014 */  addiu      $a0, $a0, 0x14
    /* 5F798 8005EB98 24050060 */  addiu      $a1, $zero, 0x60
    /* 5F79C 8005EB9C 0C01F3F8 */  jal        bzero
    /* 5F7A0 8005EBA0 00000000 */   nop
    /* 5F7A4 8005EBA4 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5F7A8 8005EBA8 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5F7AC 8005EBAC 0C020380 */  jal        osEPiLinkHandle
    /* 5F7B0 8005EBB0 00000000 */   nop
    /* 5F7B4 8005EBB4 27A4001C */  addiu      $a0, $sp, 0x1C
    /* 5F7B8 8005EBB8 27A50018 */  addiu      $a1, $sp, 0x18
    /* 5F7BC 8005EBBC 0C017B42 */  jal        osFlashReadId
    /* 5F7C0 8005EBC0 00000000 */   nop
    /* 5F7C4 8005EBC4 8FAC0018 */  lw         $t4, 0x18($sp)
    /* 5F7C8 8005EBC8 3C0100C2 */  lui        $at, (0xC2001E >> 16)
    /* 5F7CC 8005EBCC 3421001E */  ori        $at, $at, (0xC2001E & 0xFFFF)
    /* 5F7D0 8005EBD0 11810008 */  beq        $t4, $at, .L8005EBF4
    /* 5F7D4 8005EBD4 00000000 */   nop
    /* 5F7D8 8005EBD8 3C0100C2 */  lui        $at, (0xC20001 >> 16)
    /* 5F7DC 8005EBDC 34210001 */  ori        $at, $at, (0xC20001 & 0xFFFF)
    /* 5F7E0 8005EBE0 11810004 */  beq        $t4, $at, .L8005EBF4
    /* 5F7E4 8005EBE4 00000000 */   nop
    /* 5F7E8 8005EBE8 3C0100C2 */  lui        $at, (0xC20000 >> 16)
    /* 5F7EC 8005EBEC 15810006 */  bne        $t4, $at, .L8005EC08
    /* 5F7F0 8005EBF0 00000000 */   nop
  .L8005EBF4:
    /* 5F7F4 8005EBF4 240D0040 */  addiu      $t5, $zero, 0x40
    /* 5F7F8 8005EBF8 3C01800C */  lui        $at, %hi(D_800BE1C8)
    /* 5F7FC 8005EBFC AC2DE1C8 */  sw         $t5, %lo(D_800BE1C8)($at)
    /* 5F800 8005EC00 10000004 */  b          .L8005EC14
    /* 5F804 8005EC04 00000000 */   nop
  .L8005EC08:
    /* 5F808 8005EC08 240E0080 */  addiu      $t6, $zero, 0x80
    /* 5F80C 8005EC0C 3C01800C */  lui        $at, %hi(D_800BE1C8)
    /* 5F810 8005EC10 AC2EE1C8 */  sw         $t6, %lo(D_800BE1C8)($at)
  .L8005EC14:
    /* 5F814 8005EC14 3C02800C */  lui        $v0, %hi(D_800BE150)
    /* 5F818 8005EC18 2442E150 */  addiu      $v0, $v0, %lo(D_800BE150)
    /* 5F81C 8005EC1C 10000003 */  b          .L8005EC2C
    /* 5F820 8005EC20 00000000 */   nop
    /* 5F824 8005EC24 10000001 */  b          .L8005EC2C
    /* 5F828 8005EC28 00000000 */   nop
  .L8005EC2C:
    /* 5F82C 8005EC2C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5F830 8005EC30 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 5F834 8005EC34 03E00008 */  jr         $ra
    /* 5F838 8005EC38 00000000 */   nop
endlabel osFlashInit

/* libultra flash: command 0xD2, reads the status byte. */
glabel osFlashReadStatus
    /* 5F83C 8005EC3C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 5F840 8005EC40 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5F844 8005EC44 AFA40020 */  sw         $a0, 0x20($sp)
    /* 5F848 8005EC48 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5F84C 8005EC4C 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5F850 8005EC50 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5F854 8005EC54 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5F858 8005EC58 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 5F85C 8005EC5C 00A17025 */  or         $t6, $a1, $at
    /* 5F860 8005EC60 01C02825 */  or         $a1, $t6, $zero
    /* 5F864 8005EC64 3C06D200 */  lui        $a2, (0xD2000000 >> 16)
    /* 5F868 8005EC68 0C020394 */  jal        osEPiWriteIo
    /* 5F86C 8005EC6C 00000000 */   nop
    /* 5F870 8005EC70 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5F874 8005EC74 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5F878 8005EC78 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5F87C 8005EC7C 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5F880 8005EC80 27A6001C */  addiu      $a2, $sp, 0x1C
    /* 5F884 8005EC84 0C0203A8 */  jal        osEPiReadIo
    /* 5F888 8005EC88 00000000 */   nop
    /* 5F88C 8005EC8C 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5F890 8005EC90 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5F894 8005EC94 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5F898 8005EC98 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5F89C 8005EC9C 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 5F8A0 8005ECA0 00A17825 */  or         $t7, $a1, $at
    /* 5F8A4 8005ECA4 01E02825 */  or         $a1, $t7, $zero
    /* 5F8A8 8005ECA8 3C06D200 */  lui        $a2, (0xD2000000 >> 16)
    /* 5F8AC 8005ECAC 0C020394 */  jal        osEPiWriteIo
    /* 5F8B0 8005ECB0 00000000 */   nop
    /* 5F8B4 8005ECB4 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5F8B8 8005ECB8 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5F8BC 8005ECBC 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5F8C0 8005ECC0 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5F8C4 8005ECC4 27A6001C */  addiu      $a2, $sp, 0x1C
    /* 5F8C8 8005ECC8 0C0203A8 */  jal        osEPiReadIo
    /* 5F8CC 8005ECCC 00000000 */   nop
    /* 5F8D0 8005ECD0 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 5F8D4 8005ECD4 00000000 */  nop
    /* 5F8D8 8005ECD8 331900FF */  andi       $t9, $t8, 0xFF
    /* 5F8DC 8005ECDC 8FA80020 */  lw         $t0, 0x20($sp)
    /* 5F8E0 8005ECE0 00000000 */  nop
    /* 5F8E4 8005ECE4 A1190000 */  sb         $t9, 0x0($t0)
    /* 5F8E8 8005ECE8 10000003 */  b          .L8005ECF8
    /* 5F8EC 8005ECEC 00000000 */   nop
    /* 5F8F0 8005ECF0 10000001 */  b          .L8005ECF8
    /* 5F8F4 8005ECF4 00000000 */   nop
  .L8005ECF8:
    /* 5F8F8 8005ECF8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5F8FC 8005ECFC 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 5F900 8005ED00 03E00008 */  jr         $ra
    /* 5F904 8005ED04 00000000 */   nop
endlabel osFlashReadStatus

/* libultra flash: command 0xE1, reads the 8 byte chip id. */
glabel osFlashReadId
    /* 5F908 8005ED08 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 5F90C 8005ED0C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5F910 8005ED10 AFA40020 */  sw         $a0, 0x20($sp)
    /* 5F914 8005ED14 AFA50024 */  sw         $a1, 0x24($sp)
    /* 5F918 8005ED18 27A4001F */  addiu      $a0, $sp, 0x1F
    /* 5F91C 8005ED1C 0C017B0F */  jal        osFlashReadStatus
    /* 5F920 8005ED20 00000000 */   nop
    /* 5F924 8005ED24 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5F928 8005ED28 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5F92C 8005ED2C 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5F930 8005ED30 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5F934 8005ED34 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 5F938 8005ED38 00A17025 */  or         $t6, $a1, $at
    /* 5F93C 8005ED3C 01C02825 */  or         $a1, $t6, $zero
    /* 5F940 8005ED40 3C06E100 */  lui        $a2, (0xE1000000 >> 16)
    /* 5F944 8005ED44 0C020394 */  jal        osEPiWriteIo
    /* 5F948 8005ED48 00000000 */   nop
    /* 5F94C 8005ED4C 3C01800C */  lui        $at, %hi(D_800BE122)
    /* 5F950 8005ED50 A020E122 */  sb         $zero, %lo(D_800BE122)($at)
    /* 5F954 8005ED54 3C0F800C */  lui        $t7, %hi(D_800BE138)
    /* 5F958 8005ED58 25EFE138 */  addiu      $t7, $t7, %lo(D_800BE138)
    /* 5F95C 8005ED5C 3C01800C */  lui        $at, %hi(D_800BE124)
    /* 5F960 8005ED60 AC2FE124 */  sw         $t7, %lo(D_800BE124)($at)
    /* 5F964 8005ED64 3C18800C */  lui        $t8, %hi(D_800BE110)
    /* 5F968 8005ED68 2718E110 */  addiu      $t8, $t8, %lo(D_800BE110)
    /* 5F96C 8005ED6C 3C01800C */  lui        $at, %hi(D_800BE128)
    /* 5F970 8005ED70 AC38E128 */  sw         $t8, %lo(D_800BE128)($at)
    /* 5F974 8005ED74 3C01800C */  lui        $at, %hi(D_800BE12C)
    /* 5F978 8005ED78 AC20E12C */  sw         $zero, %lo(D_800BE12C)($at)
    /* 5F97C 8005ED7C 24190008 */  addiu      $t9, $zero, 0x8
    /* 5F980 8005ED80 3C01800C */  lui        $at, %hi(D_800BE130)
    /* 5F984 8005ED84 AC39E130 */  sw         $t9, %lo(D_800BE130)($at)
    /* 5F988 8005ED88 3C04800C */  lui        $a0, %hi(D_800BE110)
    /* 5F98C 8005ED8C 2484E110 */  addiu      $a0, $a0, %lo(D_800BE110)
    /* 5F990 8005ED90 24050010 */  addiu      $a1, $zero, 0x10
    /* 5F994 8005ED94 0C0203BC */  jal        osWritebackDCache
    /* 5F998 8005ED98 00000000 */   nop
    /* 5F99C 8005ED9C 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5F9A0 8005EDA0 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5F9A4 8005EDA4 3C05800C */  lui        $a1, %hi(D_800BE120)
    /* 5F9A8 8005EDA8 24A5E120 */  addiu      $a1, $a1, %lo(D_800BE120)
    /* 5F9AC 8005EDAC 00003025 */  or         $a2, $zero, $zero
    /* 5F9B0 8005EDB0 0C0203DC */  jal        osEPiStartDma
    /* 5F9B4 8005EDB4 00000000 */   nop
    /* 5F9B8 8005EDB8 3C04800C */  lui        $a0, %hi(D_800BE138)
    /* 5F9BC 8005EDBC 2484E138 */  addiu      $a0, $a0, %lo(D_800BE138)
    /* 5F9C0 8005EDC0 00002825 */  or         $a1, $zero, $zero
    /* 5F9C4 8005EDC4 24060001 */  addiu      $a2, $zero, 0x1
    /* 5F9C8 8005EDC8 0C01F4C0 */  jal        osRecvMesg
    /* 5F9CC 8005EDCC 00000000 */   nop
    /* 5F9D0 8005EDD0 3C08800C */  lui        $t0, %hi(D_800BE110)
    /* 5F9D4 8005EDD4 2508E110 */  addiu      $t0, $t0, %lo(D_800BE110)
    /* 5F9D8 8005EDD8 8D090000 */  lw         $t1, 0x0($t0)
    /* 5F9DC 8005EDDC 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 5F9E0 8005EDE0 00000000 */  nop
    /* 5F9E4 8005EDE4 AD490000 */  sw         $t1, 0x0($t2)
    /* 5F9E8 8005EDE8 3C0B800C */  lui        $t3, %hi(D_800BE110)
    /* 5F9EC 8005EDEC 256BE110 */  addiu      $t3, $t3, %lo(D_800BE110)
    /* 5F9F0 8005EDF0 8D6C0004 */  lw         $t4, 0x4($t3)
    /* 5F9F4 8005EDF4 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 5F9F8 8005EDF8 00000000 */  nop
    /* 5F9FC 8005EDFC ADAC0000 */  sw         $t4, 0x0($t5)
    /* 5FA00 8005EE00 10000003 */  b          .L8005EE10
    /* 5FA04 8005EE04 00000000 */   nop
    /* 5FA08 8005EE08 10000001 */  b          .L8005EE10
    /* 5FA0C 8005EE0C 00000000 */   nop
  .L8005EE10:
    /* 5FA10 8005EE10 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5FA14 8005EE14 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 5FA18 8005EE18 03E00008 */  jr         $ra
    /* 5FA1C 8005EE1C 00000000 */   nop
endlabel osFlashReadId

/* libultra flash: command 0xD2, writes 0 to the status. */
glabel osFlashClearStatus
    /* 5FA20 8005EE20 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 5FA24 8005EE24 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5FA28 8005EE28 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FA2C 8005EE2C 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FA30 8005EE30 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FA34 8005EE34 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FA38 8005EE38 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 5FA3C 8005EE3C 00A17025 */  or         $t6, $a1, $at
    /* 5FA40 8005EE40 01C02825 */  or         $a1, $t6, $zero
    /* 5FA44 8005EE44 3C06D200 */  lui        $a2, (0xD2000000 >> 16)
    /* 5FA48 8005EE48 0C020394 */  jal        osEPiWriteIo
    /* 5FA4C 8005EE4C 00000000 */   nop
    /* 5FA50 8005EE50 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FA54 8005EE54 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FA58 8005EE58 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FA5C 8005EE5C 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FA60 8005EE60 00003025 */  or         $a2, $zero, $zero
    /* 5FA64 8005EE64 0C020394 */  jal        osEPiWriteIo
    /* 5FA68 8005EE68 00000000 */   nop
    /* 5FA6C 8005EE6C 10000003 */  b          .L8005EE7C
    /* 5FA70 8005EE70 00000000 */   nop
    /* 5FA74 8005EE74 10000001 */  b          .L8005EE7C
    /* 5FA78 8005EE78 00000000 */   nop
  .L8005EE7C:
    /* 5FA7C 8005EE7C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5FA80 8005EE80 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 5FA84 8005EE84 03E00008 */  jr         $ra
    /* 5FA88 8005EE88 00000000 */   nop
endlabel osFlashClearStatus

/* libultra flash: commands 0x3C and 0x78, erases the chip. */
glabel osFlashAllErase
    /* 5FA8C 8005EE8C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 5FA90 8005EE90 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5FA94 8005EE94 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FA98 8005EE98 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FA9C 8005EE9C 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FAA0 8005EEA0 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FAA4 8005EEA4 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 5FAA8 8005EEA8 00A17025 */  or         $t6, $a1, $at
    /* 5FAAC 8005EEAC 01C02825 */  or         $a1, $t6, $zero
    /* 5FAB0 8005EEB0 3C063C00 */  lui        $a2, (0x3C000000 >> 16)
    /* 5FAB4 8005EEB4 0C020394 */  jal        osEPiWriteIo
    /* 5FAB8 8005EEB8 00000000 */   nop
    /* 5FABC 8005EEBC 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FAC0 8005EEC0 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FAC4 8005EEC4 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FAC8 8005EEC8 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FACC 8005EECC 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 5FAD0 8005EED0 00A17825 */  or         $t7, $a1, $at
    /* 5FAD4 8005EED4 01E02825 */  or         $a1, $t7, $zero
    /* 5FAD8 8005EED8 3C067800 */  lui        $a2, (0x78000000 >> 16)
    /* 5FADC 8005EEDC 0C020394 */  jal        osEPiWriteIo
    /* 5FAE0 8005EEE0 00000000 */   nop
  .L8005EEE4:
    /* 5FAE4 8005EEE4 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FAE8 8005EEE8 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FAEC 8005EEEC 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FAF0 8005EEF0 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FAF4 8005EEF4 27A6001C */  addiu      $a2, $sp, 0x1C
    /* 5FAF8 8005EEF8 0C0203A8 */  jal        osEPiReadIo
    /* 5FAFC 8005EEFC 00000000 */   nop
    /* 5FB00 8005EF00 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 5FB04 8005EF04 00000000 */  nop
    /* 5FB08 8005EF08 33190002 */  andi       $t9, $t8, 0x2
    /* 5FB0C 8005EF0C 24010002 */  addiu      $at, $zero, 0x2
    /* 5FB10 8005EF10 1321FFF4 */  beq        $t9, $at, .L8005EEE4
    /* 5FB14 8005EF14 00000000 */   nop
    /* 5FB18 8005EF18 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FB1C 8005EF1C 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FB20 8005EF20 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FB24 8005EF24 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FB28 8005EF28 27A6001C */  addiu      $a2, $sp, 0x1C
    /* 5FB2C 8005EF2C 0C0203A8 */  jal        osEPiReadIo
    /* 5FB30 8005EF30 00000000 */   nop
    /* 5FB34 8005EF34 0C017B88 */  jal        osFlashClearStatus
    /* 5FB38 8005EF38 00000000 */   nop
    /* 5FB3C 8005EF3C 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 5FB40 8005EF40 00000000 */  nop
    /* 5FB44 8005EF44 310900FF */  andi       $t1, $t0, 0xFF
    /* 5FB48 8005EF48 24010008 */  addiu      $at, $zero, 0x8
    /* 5FB4C 8005EF4C 11210008 */  beq        $t1, $at, .L8005EF70
    /* 5FB50 8005EF50 00000000 */   nop
    /* 5FB54 8005EF54 24010048 */  addiu      $at, $zero, 0x48
    /* 5FB58 8005EF58 11210005 */  beq        $t1, $at, .L8005EF70
    /* 5FB5C 8005EF5C 00000000 */   nop
    /* 5FB60 8005EF60 310A0008 */  andi       $t2, $t0, 0x8
    /* 5FB64 8005EF64 24010008 */  addiu      $at, $zero, 0x8
    /* 5FB68 8005EF68 15410006 */  bne        $t2, $at, .L8005EF84
    /* 5FB6C 8005EF6C 00000000 */   nop
  .L8005EF70:
    /* 5FB70 8005EF70 00001025 */  or         $v0, $zero, $zero
    /* 5FB74 8005EF74 10000008 */  b          .L8005EF98
    /* 5FB78 8005EF78 00000000 */   nop
    /* 5FB7C 8005EF7C 10000004 */  b          .L8005EF90
    /* 5FB80 8005EF80 00000000 */   nop
  .L8005EF84:
    /* 5FB84 8005EF84 2402FFFF */  addiu      $v0, $zero, -0x1
    /* 5FB88 8005EF88 10000003 */  b          .L8005EF98
    /* 5FB8C 8005EF8C 00000000 */   nop
  .L8005EF90:
    /* 5FB90 8005EF90 10000001 */  b          .L8005EF98
    /* 5FB94 8005EF94 00000000 */   nop
  .L8005EF98:
    /* 5FB98 8005EF98 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5FB9C 8005EF9C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 5FBA0 8005EFA0 03E00008 */  jr         $ra
    /* 5FBA4 8005EFA4 00000000 */   nop
endlabel osFlashAllErase

/* libultra flash: commands 0x4B and 0x78, erases a sector. */
glabel osFlashSectorErase
    /* 5FBA8 8005EFA8 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 5FBAC 8005EFAC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5FBB0 8005EFB0 AFA40020 */  sw         $a0, 0x20($sp)
    /* 5FBB4 8005EFB4 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FBB8 8005EFB8 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FBBC 8005EFBC 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FBC0 8005EFC0 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FBC4 8005EFC4 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 5FBC8 8005EFC8 00A17025 */  or         $t6, $a1, $at
    /* 5FBCC 8005EFCC 01C02825 */  or         $a1, $t6, $zero
    /* 5FBD0 8005EFD0 8FA60020 */  lw         $a2, 0x20($sp)
    /* 5FBD4 8005EFD4 3C014B00 */  lui        $at, (0x4B000000 >> 16)
    /* 5FBD8 8005EFD8 00C17825 */  or         $t7, $a2, $at
    /* 5FBDC 8005EFDC 01E03025 */  or         $a2, $t7, $zero
    /* 5FBE0 8005EFE0 0C020394 */  jal        osEPiWriteIo
    /* 5FBE4 8005EFE4 00000000 */   nop
    /* 5FBE8 8005EFE8 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FBEC 8005EFEC 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FBF0 8005EFF0 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FBF4 8005EFF4 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FBF8 8005EFF8 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 5FBFC 8005EFFC 00A1C025 */  or         $t8, $a1, $at
    /* 5FC00 8005F000 03002825 */  or         $a1, $t8, $zero
    /* 5FC04 8005F004 3C067800 */  lui        $a2, (0x78000000 >> 16)
    /* 5FC08 8005F008 0C020394 */  jal        osEPiWriteIo
    /* 5FC0C 8005F00C 00000000 */   nop
  .L8005F010:
    /* 5FC10 8005F010 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FC14 8005F014 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FC18 8005F018 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FC1C 8005F01C 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FC20 8005F020 27A6001C */  addiu      $a2, $sp, 0x1C
    /* 5FC24 8005F024 0C0203A8 */  jal        osEPiReadIo
    /* 5FC28 8005F028 00000000 */   nop
    /* 5FC2C 8005F02C 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 5FC30 8005F030 00000000 */  nop
    /* 5FC34 8005F034 33280002 */  andi       $t0, $t9, 0x2
    /* 5FC38 8005F038 24010002 */  addiu      $at, $zero, 0x2
    /* 5FC3C 8005F03C 1101FFF4 */  beq        $t0, $at, .L8005F010
    /* 5FC40 8005F040 00000000 */   nop
    /* 5FC44 8005F044 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FC48 8005F048 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FC4C 8005F04C 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FC50 8005F050 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FC54 8005F054 27A6001C */  addiu      $a2, $sp, 0x1C
    /* 5FC58 8005F058 0C0203A8 */  jal        osEPiReadIo
    /* 5FC5C 8005F05C 00000000 */   nop
    /* 5FC60 8005F060 0C017B88 */  jal        osFlashClearStatus
    /* 5FC64 8005F064 00000000 */   nop
    /* 5FC68 8005F068 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 5FC6C 8005F06C 00000000 */  nop
    /* 5FC70 8005F070 312A00FF */  andi       $t2, $t1, 0xFF
    /* 5FC74 8005F074 24010008 */  addiu      $at, $zero, 0x8
    /* 5FC78 8005F078 11410008 */  beq        $t2, $at, .L8005F09C
    /* 5FC7C 8005F07C 00000000 */   nop
    /* 5FC80 8005F080 24010048 */  addiu      $at, $zero, 0x48
    /* 5FC84 8005F084 11410005 */  beq        $t2, $at, .L8005F09C
    /* 5FC88 8005F088 00000000 */   nop
    /* 5FC8C 8005F08C 312B0008 */  andi       $t3, $t1, 0x8
    /* 5FC90 8005F090 24010008 */  addiu      $at, $zero, 0x8
    /* 5FC94 8005F094 15610006 */  bne        $t3, $at, .L8005F0B0
    /* 5FC98 8005F098 00000000 */   nop
  .L8005F09C:
    /* 5FC9C 8005F09C 00001025 */  or         $v0, $zero, $zero
    /* 5FCA0 8005F0A0 10000008 */  b          .L8005F0C4
    /* 5FCA4 8005F0A4 00000000 */   nop
    /* 5FCA8 8005F0A8 10000004 */  b          .L8005F0BC
    /* 5FCAC 8005F0AC 00000000 */   nop
  .L8005F0B0:
    /* 5FCB0 8005F0B0 2402FFFF */  addiu      $v0, $zero, -0x1
    /* 5FCB4 8005F0B4 10000003 */  b          .L8005F0C4
    /* 5FCB8 8005F0B8 00000000 */   nop
  .L8005F0BC:
    /* 5FCBC 8005F0BC 10000001 */  b          .L8005F0C4
    /* 5FCC0 8005F0C0 00000000 */   nop
  .L8005F0C4:
    /* 5FCC4 8005F0C4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5FCC8 8005F0C8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 5FCCC 8005F0CC 03E00008 */  jr         $ra
    /* 5FCD0 8005F0D0 00000000 */   nop
endlabel osFlashSectorErase

/* libultra flash: command 0xB4, sends 128 bytes to the chip. */
glabel osFlashWriteBuffer
    /* 5FCD4 8005F0D4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 5FCD8 8005F0D8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5FCDC 8005F0DC AFA40020 */  sw         $a0, 0x20($sp)
    /* 5FCE0 8005F0E0 AFA50024 */  sw         $a1, 0x24($sp)
    /* 5FCE4 8005F0E4 AFA60028 */  sw         $a2, 0x28($sp)
    /* 5FCE8 8005F0E8 AFA7002C */  sw         $a3, 0x2C($sp)
    /* 5FCEC 8005F0EC 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FCF0 8005F0F0 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FCF4 8005F0F4 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FCF8 8005F0F8 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FCFC 8005F0FC 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 5FD00 8005F100 00A17025 */  or         $t6, $a1, $at
    /* 5FD04 8005F104 01C02825 */  or         $a1, $t6, $zero
    /* 5FD08 8005F108 3C06B400 */  lui        $a2, (0xB4000000 >> 16)
    /* 5FD0C 8005F10C 0C020394 */  jal        osEPiWriteIo
    /* 5FD10 8005F110 00000000 */   nop
    /* 5FD14 8005F114 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 5FD18 8005F118 8FB80020 */  lw         $t8, 0x20($sp)
    /* 5FD1C 8005F11C 00000000 */  nop
    /* 5FD20 8005F120 A30F0002 */  sb         $t7, 0x2($t8)
    /* 5FD24 8005F124 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 5FD28 8005F128 8FA80020 */  lw         $t0, 0x20($sp)
    /* 5FD2C 8005F12C 00000000 */  nop
    /* 5FD30 8005F130 AD190004 */  sw         $t9, 0x4($t0)
    /* 5FD34 8005F134 8FA90028 */  lw         $t1, 0x28($sp)
    /* 5FD38 8005F138 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 5FD3C 8005F13C 00000000 */  nop
    /* 5FD40 8005F140 AD490008 */  sw         $t1, 0x8($t2)
    /* 5FD44 8005F144 8FAB0020 */  lw         $t3, 0x20($sp)
    /* 5FD48 8005F148 00000000 */  nop
    /* 5FD4C 8005F14C AD60000C */  sw         $zero, 0xC($t3)
    /* 5FD50 8005F150 240C0080 */  addiu      $t4, $zero, 0x80
    /* 5FD54 8005F154 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 5FD58 8005F158 00000000 */  nop
    /* 5FD5C 8005F15C ADAC0010 */  sw         $t4, 0x10($t5)
    /* 5FD60 8005F160 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FD64 8005F164 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FD68 8005F168 8FA50020 */  lw         $a1, 0x20($sp)
    /* 5FD6C 8005F16C 24060001 */  addiu      $a2, $zero, 0x1
    /* 5FD70 8005F170 0C0203DC */  jal        osEPiStartDma
    /* 5FD74 8005F174 00000000 */   nop
    /* 5FD78 8005F178 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 5FD7C 8005F17C 8FA2001C */  lw         $v0, 0x1C($sp)
    /* 5FD80 8005F180 10000003 */  b          .L8005F190
    /* 5FD84 8005F184 00000000 */   nop
    /* 5FD88 8005F188 10000001 */  b          .L8005F190
    /* 5FD8C 8005F18C 00000000 */   nop
  .L8005F190:
    /* 5FD90 8005F190 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5FD94 8005F194 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 5FD98 8005F198 03E00008 */  jr         $ra
    /* 5FD9C 8005F19C 00000000 */   nop
endlabel osFlashWriteBuffer

/* libultra flash: command 0xA5, writes the buffer to a page. */
glabel osFlashWriteArray
    /* 5FDA0 8005F1A0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 5FDA4 8005F1A4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5FDA8 8005F1A8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 5FDAC 8005F1AC 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FDB0 8005F1B0 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FDB4 8005F1B4 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FDB8 8005F1B8 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FDBC 8005F1BC 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 5FDC0 8005F1C0 00A17025 */  or         $t6, $a1, $at
    /* 5FDC4 8005F1C4 01C02825 */  or         $a1, $t6, $zero
    /* 5FDC8 8005F1C8 8FA60020 */  lw         $a2, 0x20($sp)
    /* 5FDCC 8005F1CC 3C01A500 */  lui        $at, (0xA5000000 >> 16)
    /* 5FDD0 8005F1D0 00C17825 */  or         $t7, $a2, $at
    /* 5FDD4 8005F1D4 01E03025 */  or         $a2, $t7, $zero
    /* 5FDD8 8005F1D8 0C020394 */  jal        osEPiWriteIo
    /* 5FDDC 8005F1DC 00000000 */   nop
  .L8005F1E0:
    /* 5FDE0 8005F1E0 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FDE4 8005F1E4 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FDE8 8005F1E8 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FDEC 8005F1EC 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FDF0 8005F1F0 27A6001C */  addiu      $a2, $sp, 0x1C
    /* 5FDF4 8005F1F4 0C0203A8 */  jal        osEPiReadIo
    /* 5FDF8 8005F1F8 00000000 */   nop
    /* 5FDFC 8005F1FC 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 5FE00 8005F200 00000000 */  nop
    /* 5FE04 8005F204 33190001 */  andi       $t9, $t8, 0x1
    /* 5FE08 8005F208 24010001 */  addiu      $at, $zero, 0x1
    /* 5FE0C 8005F20C 1321FFF4 */  beq        $t9, $at, .L8005F1E0
    /* 5FE10 8005F210 00000000 */   nop
    /* 5FE14 8005F214 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FE18 8005F218 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FE1C 8005F21C 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FE20 8005F220 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FE24 8005F224 27A6001C */  addiu      $a2, $sp, 0x1C
    /* 5FE28 8005F228 0C0203A8 */  jal        osEPiReadIo
    /* 5FE2C 8005F22C 00000000 */   nop
    /* 5FE30 8005F230 0C017B88 */  jal        osFlashClearStatus
    /* 5FE34 8005F234 00000000 */   nop
    /* 5FE38 8005F238 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 5FE3C 8005F23C 00000000 */  nop
    /* 5FE40 8005F240 310900FF */  andi       $t1, $t0, 0xFF
    /* 5FE44 8005F244 24010004 */  addiu      $at, $zero, 0x4
    /* 5FE48 8005F248 11210008 */  beq        $t1, $at, .L8005F26C
    /* 5FE4C 8005F24C 00000000 */   nop
    /* 5FE50 8005F250 24010044 */  addiu      $at, $zero, 0x44
    /* 5FE54 8005F254 11210005 */  beq        $t1, $at, .L8005F26C
    /* 5FE58 8005F258 00000000 */   nop
    /* 5FE5C 8005F25C 310A0004 */  andi       $t2, $t0, 0x4
    /* 5FE60 8005F260 24010004 */  addiu      $at, $zero, 0x4
    /* 5FE64 8005F264 15410006 */  bne        $t2, $at, .L8005F280
    /* 5FE68 8005F268 00000000 */   nop
  .L8005F26C:
    /* 5FE6C 8005F26C 00001025 */  or         $v0, $zero, $zero
    /* 5FE70 8005F270 10000008 */  b          .L8005F294
    /* 5FE74 8005F274 00000000 */   nop
    /* 5FE78 8005F278 10000004 */  b          .L8005F28C
    /* 5FE7C 8005F27C 00000000 */   nop
  .L8005F280:
    /* 5FE80 8005F280 2402FFFF */  addiu      $v0, $zero, -0x1
    /* 5FE84 8005F284 10000003 */  b          .L8005F294
    /* 5FE88 8005F288 00000000 */   nop
  .L8005F28C:
    /* 5FE8C 8005F28C 10000001 */  b          .L8005F294
    /* 5FE90 8005F290 00000000 */   nop
  .L8005F294:
    /* 5FE94 8005F294 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5FE98 8005F298 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 5FE9C 8005F29C 03E00008 */  jr         $ra
    /* 5FEA0 8005F2A0 00000000 */   nop
endlabel osFlashWriteArray

/* libultra flash: command 0xF0, reads pages. */
glabel osFlashReadArray
    /* 5FEA4 8005F2A4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 5FEA8 8005F2A8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5FEAC 8005F2AC AFA40020 */  sw         $a0, 0x20($sp)
    /* 5FEB0 8005F2B0 AFA50024 */  sw         $a1, 0x24($sp)
    /* 5FEB4 8005F2B4 AFA60028 */  sw         $a2, 0x28($sp)
    /* 5FEB8 8005F2B8 AFA7002C */  sw         $a3, 0x2C($sp)
    /* 5FEBC 8005F2BC 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FEC0 8005F2C0 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FEC4 8005F2C4 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FEC8 8005F2C8 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FECC 8005F2CC 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 5FED0 8005F2D0 00A17025 */  or         $t6, $a1, $at
    /* 5FED4 8005F2D4 01C02825 */  or         $a1, $t6, $zero
    /* 5FED8 8005F2D8 3C06F000 */  lui        $a2, (0xF0000000 >> 16)
    /* 5FEDC 8005F2DC 0C020394 */  jal        osEPiWriteIo
    /* 5FEE0 8005F2E0 00000000 */   nop
    /* 5FEE4 8005F2E4 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FEE8 8005F2E8 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FEEC 8005F2EC 3C05800C */  lui        $a1, %hi(D_800BE15C)
    /* 5FEF0 8005F2F0 8CA5E15C */  lw         $a1, %lo(D_800BE15C)($a1)
    /* 5FEF4 8005F2F4 27A60018 */  addiu      $a2, $sp, 0x18
    /* 5FEF8 8005F2F8 0C0203A8 */  jal        osEPiReadIo
    /* 5FEFC 8005F2FC 00000000 */   nop
    /* 5FF00 8005F300 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 5FF04 8005F304 8FB80020 */  lw         $t8, 0x20($sp)
    /* 5FF08 8005F308 00000000 */  nop
    /* 5FF0C 8005F30C A30F0002 */  sb         $t7, 0x2($t8)
    /* 5FF10 8005F310 8FB90034 */  lw         $t9, 0x34($sp)
    /* 5FF14 8005F314 8FA80020 */  lw         $t0, 0x20($sp)
    /* 5FF18 8005F318 00000000 */  nop
    /* 5FF1C 8005F31C AD190004 */  sw         $t9, 0x4($t0)
    /* 5FF20 8005F320 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 5FF24 8005F324 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 5FF28 8005F328 00000000 */  nop
    /* 5FF2C 8005F32C AD490008 */  sw         $t1, 0x8($t2)
    /* 5FF30 8005F330 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 5FF34 8005F334 3C0C800C */  lui        $t4, %hi(D_800BE1C8)
    /* 5FF38 8005F338 8D8CE1C8 */  lw         $t4, %lo(D_800BE1C8)($t4)
    /* 5FF3C 8005F33C 00000000 */  nop
    /* 5FF40 8005F340 016C0019 */  multu      $t3, $t4
    /* 5FF44 8005F344 00006812 */  mflo       $t5
    /* 5FF48 8005F348 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 5FF4C 8005F34C 00000000 */  nop
    /* 5FF50 8005F350 ADCD000C */  sw         $t5, 0xC($t6)
    /* 5FF54 8005F354 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 5FF58 8005F358 00000000 */  nop
    /* 5FF5C 8005F35C 000FC1C0 */  sll        $t8, $t7, 7
    /* 5FF60 8005F360 8FB90020 */  lw         $t9, 0x20($sp)
    /* 5FF64 8005F364 00000000 */  nop
    /* 5FF68 8005F368 AF380010 */  sw         $t8, 0x10($t9)
    /* 5FF6C 8005F36C 3C04800C */  lui        $a0, %hi(D_800BE150)
    /* 5FF70 8005F370 2484E150 */  addiu      $a0, $a0, %lo(D_800BE150)
    /* 5FF74 8005F374 8FA50020 */  lw         $a1, 0x20($sp)
    /* 5FF78 8005F378 00003025 */  or         $a2, $zero, $zero
    /* 5FF7C 8005F37C 0C0203DC */  jal        osEPiStartDma
    /* 5FF80 8005F380 00000000 */   nop
    /* 5FF84 8005F384 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 5FF88 8005F388 8FA2001C */  lw         $v0, 0x1C($sp)
    /* 5FF8C 8005F38C 10000003 */  b          .L8005F39C
    /* 5FF90 8005F390 00000000 */   nop
    /* 5FF94 8005F394 10000001 */  b          .L8005F39C
    /* 5FF98 8005F398 00000000 */   nop
  .L8005F39C:
    /* 5FF9C 8005F39C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5FFA0 8005F3A0 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 5FFA4 8005F3A4 03E00008 */  jr         $ra
    /* 5FFA8 8005F3A8 00000000 */   nop
endlabel osFlashReadArray
    /* 5FFAC 8005F3AC 00000000 */  nop
