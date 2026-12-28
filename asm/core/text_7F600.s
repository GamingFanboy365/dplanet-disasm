.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel _VirtualToPhysicalTask
    /* 7F600 8007EA00 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7F604 8007EA04 3C0E800D */  lui        $t6, %hi(D_800CEE50)
    /* 7F608 8007EA08 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7F60C 8007EA0C AFA40020 */  sw         $a0, 0x20($sp)
    /* 7F610 8007EA10 25CEEE50 */  addiu      $t6, $t6, %lo(D_800CEE50)
    /* 7F614 8007EA14 AFAE001C */  sw         $t6, 0x1C($sp)
    /* 7F618 8007EA18 01C02825 */  or         $a1, $t6, $zero
    /* 7F61C 8007EA1C 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7F620 8007EA20 0C01F140 */  jal        bcopy
    /* 7F624 8007EA24 24060040 */   addiu     $a2, $zero, 0x40
    /* 7F628 8007EA28 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 7F62C 8007EA2C 8DF80010 */  lw         $t8, 0x10($t7)
    /* 7F630 8007EA30 13000005 */  beqz       $t8, .L8007EA48
    /* 7F634 8007EA34 00000000 */   nop
    /* 7F638 8007EA38 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7F63C 8007EA3C 03002025 */   or        $a0, $t8, $zero
    /* 7F640 8007EA40 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 7F644 8007EA44 AF220010 */  sw         $v0, 0x10($t9)
  .L8007EA48:
    /* 7F648 8007EA48 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 7F64C 8007EA4C 8D090018 */  lw         $t1, 0x18($t0)
    /* 7F650 8007EA50 11200005 */  beqz       $t1, .L8007EA68
    /* 7F654 8007EA54 00000000 */   nop
    /* 7F658 8007EA58 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7F65C 8007EA5C 01202025 */   or        $a0, $t1, $zero
    /* 7F660 8007EA60 8FAA001C */  lw         $t2, 0x1C($sp)
    /* 7F664 8007EA64 AD420018 */  sw         $v0, 0x18($t2)
  .L8007EA68:
    /* 7F668 8007EA68 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 7F66C 8007EA6C 8D6C0020 */  lw         $t4, 0x20($t3)
    /* 7F670 8007EA70 11800005 */  beqz       $t4, .L8007EA88
    /* 7F674 8007EA74 00000000 */   nop
    /* 7F678 8007EA78 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7F67C 8007EA7C 01802025 */   or        $a0, $t4, $zero
    /* 7F680 8007EA80 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 7F684 8007EA84 ADA20020 */  sw         $v0, 0x20($t5)
  .L8007EA88:
    /* 7F688 8007EA88 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 7F68C 8007EA8C 8DCF0028 */  lw         $t7, 0x28($t6)
    /* 7F690 8007EA90 11E00005 */  beqz       $t7, .L8007EAA8
    /* 7F694 8007EA94 00000000 */   nop
    /* 7F698 8007EA98 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7F69C 8007EA9C 01E02025 */   or        $a0, $t7, $zero
    /* 7F6A0 8007EAA0 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 7F6A4 8007EAA4 AF020028 */  sw         $v0, 0x28($t8)
  .L8007EAA8:
    /* 7F6A8 8007EAA8 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 7F6AC 8007EAAC 8F28002C */  lw         $t0, 0x2C($t9)
    /* 7F6B0 8007EAB0 11000005 */  beqz       $t0, .L8007EAC8
    /* 7F6B4 8007EAB4 00000000 */   nop
    /* 7F6B8 8007EAB8 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7F6BC 8007EABC 01002025 */   or        $a0, $t0, $zero
    /* 7F6C0 8007EAC0 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 7F6C4 8007EAC4 AD22002C */  sw         $v0, 0x2C($t1)
  .L8007EAC8:
    /* 7F6C8 8007EAC8 8FAA001C */  lw         $t2, 0x1C($sp)
    /* 7F6CC 8007EACC 8D4B0030 */  lw         $t3, 0x30($t2)
    /* 7F6D0 8007EAD0 11600005 */  beqz       $t3, .L8007EAE8
    /* 7F6D4 8007EAD4 00000000 */   nop
    /* 7F6D8 8007EAD8 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7F6DC 8007EADC 01602025 */   or        $a0, $t3, $zero
    /* 7F6E0 8007EAE0 8FAC001C */  lw         $t4, 0x1C($sp)
    /* 7F6E4 8007EAE4 AD820030 */  sw         $v0, 0x30($t4)
  .L8007EAE8:
    /* 7F6E8 8007EAE8 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 7F6EC 8007EAEC 8DAE0038 */  lw         $t6, 0x38($t5)
    /* 7F6F0 8007EAF0 11C00005 */  beqz       $t6, .L8007EB08
    /* 7F6F4 8007EAF4 00000000 */   nop
    /* 7F6F8 8007EAF8 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7F6FC 8007EAFC 01C02025 */   or        $a0, $t6, $zero
    /* 7F700 8007EB00 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 7F704 8007EB04 ADE20038 */  sw         $v0, 0x38($t7)
  .L8007EB08:
    /* 7F708 8007EB08 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7F70C 8007EB0C 8FA2001C */  lw         $v0, 0x1C($sp)
    /* 7F710 8007EB10 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7F714 8007EB14 03E00008 */  jr         $ra
    /* 7F718 8007EB18 00000000 */   nop
endlabel _VirtualToPhysicalTask

glabel osSpTaskLoad
    /* 7F71C 8007EB1C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7F720 8007EB20 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7F724 8007EB24 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7F728 8007EB28 0C01FA80 */  jal        _VirtualToPhysicalTask
    /* 7F72C 8007EB2C 8FA40020 */   lw        $a0, 0x20($sp)
    /* 7F730 8007EB30 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7F734 8007EB34 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 7F738 8007EB38 8DCF0004 */  lw         $t7, 0x4($t6)
    /* 7F73C 8007EB3C 31F80001 */  andi       $t8, $t7, 0x1
    /* 7F740 8007EB40 13000017 */  beqz       $t8, .L8007EBA0
    /* 7F744 8007EB44 00000000 */   nop
    /* 7F748 8007EB48 8DD90038 */  lw         $t9, 0x38($t6)
    /* 7F74C 8007EB4C 2401FFFE */  addiu      $at, $zero, -0x2
    /* 7F750 8007EB50 ADD90018 */  sw         $t9, 0x18($t6)
    /* 7F754 8007EB54 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 7F758 8007EB58 8D09003C */  lw         $t1, 0x3C($t0)
    /* 7F75C 8007EB5C AD09001C */  sw         $t1, 0x1C($t0)
    /* 7F760 8007EB60 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 7F764 8007EB64 8D4B0004 */  lw         $t3, 0x4($t2)
    /* 7F768 8007EB68 01616024 */  and        $t4, $t3, $at
    /* 7F76C 8007EB6C AD4C0004 */  sw         $t4, 0x4($t2)
    /* 7F770 8007EB70 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 7F774 8007EB74 8DAF0004 */  lw         $t7, 0x4($t5)
    /* 7F778 8007EB78 31F80004 */  andi       $t8, $t7, 0x4
    /* 7F77C 8007EB7C 13000008 */  beqz       $t8, .L8007EBA0
    /* 7F780 8007EB80 00000000 */   nop
    /* 7F784 8007EB84 8FB90020 */  lw         $t9, 0x20($sp)
    /* 7F788 8007EB88 3C01A000 */  lui        $at, %hi(D_A0000000)
    /* 7F78C 8007EB8C 8F2E0038 */  lw         $t6, 0x38($t9)
    /* 7F790 8007EB90 25C90BFC */  addiu      $t1, $t6, 0xBFC
    /* 7F794 8007EB94 01214025 */  or         $t0, $t1, $at
    /* 7F798 8007EB98 8D0B0000 */  lw         $t3, %lo(D_A0000000)($t0)
    /* 7F79C 8007EB9C ADAB0010 */  sw         $t3, 0x10($t5)
  .L8007EBA0:
    /* 7F7A0 8007EBA0 8FA4001C */  lw         $a0, 0x1C($sp)
    /* 7F7A4 8007EBA4 0C0203BC */  jal        osWritebackDCache
    /* 7F7A8 8007EBA8 24050040 */   addiu     $a1, $zero, 0x40
    /* 7F7AC 8007EBAC 0C01FA78 */  jal        __osSpSetStatus
    /* 7F7B0 8007EBB0 24042B00 */   addiu     $a0, $zero, 0x2B00
    /* 7F7B4 8007EBB4 3C040400 */  lui        $a0, (0x4001000 >> 16)
    /* 7F7B8 8007EBB8 0C020A60 */  jal        __osSpSetPc
    /* 7F7BC 8007EBBC 34841000 */   ori       $a0, $a0, (0x4001000 & 0xFFFF)
    /* 7F7C0 8007EBC0 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7F7C4 8007EBC4 14410007 */  bne        $v0, $at, .L8007EBE4
    /* 7F7C8 8007EBC8 00000000 */   nop
  .L8007EBCC:
    /* 7F7CC 8007EBCC 3C040400 */  lui        $a0, (0x4001000 >> 16)
    /* 7F7D0 8007EBD0 0C020A60 */  jal        __osSpSetPc
    /* 7F7D4 8007EBD4 34841000 */   ori       $a0, $a0, (0x4001000 & 0xFFFF)
    /* 7F7D8 8007EBD8 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7F7DC 8007EBDC 1041FFFB */  beq        $v0, $at, .L8007EBCC
    /* 7F7E0 8007EBE0 00000000 */   nop
  .L8007EBE4:
    /* 7F7E4 8007EBE4 3C050400 */  lui        $a1, (0x4000FC0 >> 16)
    /* 7F7E8 8007EBE8 34A50FC0 */  ori        $a1, $a1, (0x4000FC0 & 0xFFFF)
    /* 7F7EC 8007EBEC 24040001 */  addiu      $a0, $zero, 0x1
    /* 7F7F0 8007EBF0 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 7F7F4 8007EBF4 0C020A70 */  jal        __osSpRawStartDma
    /* 7F7F8 8007EBF8 24070040 */   addiu     $a3, $zero, 0x40
    /* 7F7FC 8007EBFC 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7F800 8007EC00 1441000A */  bne        $v0, $at, .L8007EC2C
    /* 7F804 8007EC04 00000000 */   nop
  .L8007EC08:
    /* 7F808 8007EC08 3C050400 */  lui        $a1, (0x4000FC0 >> 16)
    /* 7F80C 8007EC0C 34A50FC0 */  ori        $a1, $a1, (0x4000FC0 & 0xFFFF)
    /* 7F810 8007EC10 24040001 */  addiu      $a0, $zero, 0x1
    /* 7F814 8007EC14 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 7F818 8007EC18 0C020A70 */  jal        __osSpRawStartDma
    /* 7F81C 8007EC1C 24070040 */   addiu     $a3, $zero, 0x40
    /* 7F820 8007EC20 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7F824 8007EC24 1041FFF8 */  beq        $v0, $at, .L8007EC08
    /* 7F828 8007EC28 00000000 */   nop
  .L8007EC2C:
    /* 7F82C 8007EC2C 0C020A94 */  jal        __osSpDeviceBusy
    /* 7F830 8007EC30 00000000 */   nop
    /* 7F834 8007EC34 10400005 */  beqz       $v0, .L8007EC4C
    /* 7F838 8007EC38 00000000 */   nop
  .L8007EC3C:
    /* 7F83C 8007EC3C 0C020A94 */  jal        __osSpDeviceBusy
    /* 7F840 8007EC40 00000000 */   nop
    /* 7F844 8007EC44 1440FFFD */  bnez       $v0, .L8007EC3C
    /* 7F848 8007EC48 00000000 */   nop
  .L8007EC4C:
    /* 7F84C 8007EC4C 8FAC001C */  lw         $t4, 0x1C($sp)
    /* 7F850 8007EC50 3C050400 */  lui        $a1, (0x4001000 >> 16)
    /* 7F854 8007EC54 34A51000 */  ori        $a1, $a1, (0x4001000 & 0xFFFF)
    /* 7F858 8007EC58 24040001 */  addiu      $a0, $zero, 0x1
    /* 7F85C 8007EC5C 8D860008 */  lw         $a2, 0x8($t4)
    /* 7F860 8007EC60 0C020A70 */  jal        __osSpRawStartDma
    /* 7F864 8007EC64 8D87000C */   lw        $a3, 0xC($t4)
    /* 7F868 8007EC68 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7F86C 8007EC6C 1441000B */  bne        $v0, $at, .L8007EC9C
    /* 7F870 8007EC70 00000000 */   nop
  .L8007EC74:
    /* 7F874 8007EC74 8FAA001C */  lw         $t2, 0x1C($sp)
    /* 7F878 8007EC78 3C050400 */  lui        $a1, (0x4001000 >> 16)
    /* 7F87C 8007EC7C 34A51000 */  ori        $a1, $a1, (0x4001000 & 0xFFFF)
    /* 7F880 8007EC80 24040001 */  addiu      $a0, $zero, 0x1
    /* 7F884 8007EC84 8D460008 */  lw         $a2, 0x8($t2)
    /* 7F888 8007EC88 0C020A70 */  jal        __osSpRawStartDma
    /* 7F88C 8007EC8C 8D47000C */   lw        $a3, 0xC($t2)
    /* 7F890 8007EC90 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7F894 8007EC94 1041FFF7 */  beq        $v0, $at, .L8007EC74
    /* 7F898 8007EC98 00000000 */   nop
  .L8007EC9C:
    /* 7F89C 8007EC9C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7F8A0 8007ECA0 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7F8A4 8007ECA4 03E00008 */  jr         $ra
    /* 7F8A8 8007ECA8 00000000 */   nop
endlabel osSpTaskLoad

glabel osSpTaskStartGo
    /* 7F8AC 8007ECAC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7F8B0 8007ECB0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7F8B4 8007ECB4 0C020A94 */  jal        __osSpDeviceBusy
    /* 7F8B8 8007ECB8 AFA40018 */   sw        $a0, 0x18($sp)
    /* 7F8BC 8007ECBC 10400005 */  beqz       $v0, .L8007ECD4
    /* 7F8C0 8007ECC0 00000000 */   nop
  .L8007ECC4:
    /* 7F8C4 8007ECC4 0C020A94 */  jal        __osSpDeviceBusy
    /* 7F8C8 8007ECC8 00000000 */   nop
    /* 7F8CC 8007ECCC 1440FFFD */  bnez       $v0, .L8007ECC4
    /* 7F8D0 8007ECD0 00000000 */   nop
  .L8007ECD4:
    /* 7F8D4 8007ECD4 0C01FA78 */  jal        __osSpSetStatus
    /* 7F8D8 8007ECD8 24040125 */   addiu     $a0, $zero, 0x125
    /* 7F8DC 8007ECDC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7F8E0 8007ECE0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 7F8E4 8007ECE4 03E00008 */  jr         $ra
    /* 7F8E8 8007ECE8 00000000 */   nop
endlabel osSpTaskStartGo
    /* 7F8EC 8007ECEC 00000000 */  nop
