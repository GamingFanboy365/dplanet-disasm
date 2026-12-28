.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osViSwapContext
    /* 806E0 8007FAE0 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 806E4 8007FAE4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 806E8 8007FAE8 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 806EC 8007FAEC 3C108009 */  lui        $s0, %hi(__osViNext)
    /* 806F0 8007FAF0 3C0EA440 */  lui        $t6, %hi(VI_CURRENT_REG)
    /* 806F4 8007FAF4 8E107EC4 */  lw         $s0, %lo(__osViNext)($s0)
    /* 806F8 8007FAF8 8DCF0010 */  lw         $t7, %lo(VI_CURRENT_REG)($t6)
    /* 806FC 8007FAFC 8E050008 */  lw         $a1, 0x8($s0)
    /* 80700 8007FB00 31F80001 */  andi       $t8, $t7, 0x1
    /* 80704 8007FB04 AFB8002C */  sw         $t8, 0x2C($sp)
    /* 80708 8007FB08 8E040004 */  lw         $a0, 0x4($s0)
    /* 8070C 8007FB0C 0C01F7A0 */  jal        osVirtualToPhysical
    /* 80710 8007FB10 AFA50044 */   sw        $a1, 0x44($sp)
    /* 80714 8007FB14 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 80718 8007FB18 8FA50044 */  lw         $a1, 0x44($sp)
    /* 8071C 8007FB1C 960A0000 */  lhu        $t2, 0x0($s0)
    /* 80720 8007FB20 00194080 */  sll        $t0, $t9, 2
    /* 80724 8007FB24 01194021 */  addu       $t0, $t0, $t9
    /* 80728 8007FB28 00084080 */  sll        $t0, $t0, 2
    /* 8072C 8007FB2C 00A83021 */  addu       $a2, $a1, $t0
    /* 80730 8007FB30 8CC90028 */  lw         $t1, 0x28($a2)
    /* 80734 8007FB34 314B0002 */  andi       $t3, $t2, 0x2
    /* 80738 8007FB38 11600008 */  beqz       $t3, .L8007FB5C
    /* 8073C 8007FB3C 01222021 */   addu      $a0, $t1, $v0
    /* 80740 8007FB40 8CAD0020 */  lw         $t5, 0x20($a1)
    /* 80744 8007FB44 8E0C0020 */  lw         $t4, 0x20($s0)
    /* 80748 8007FB48 2401F000 */  addiu      $at, $zero, -0x1000
    /* 8074C 8007FB4C 01A17024 */  and        $t6, $t5, $at
    /* 80750 8007FB50 018E7825 */  or         $t7, $t4, $t6
    /* 80754 8007FB54 10000003 */  b          .L8007FB64
    /* 80758 8007FB58 AE0F0020 */   sw        $t7, 0x20($s0)
  .L8007FB5C:
    /* 8075C 8007FB5C 8CB80020 */  lw         $t8, 0x20($a1)
    /* 80760 8007FB60 AE180020 */  sw         $t8, 0x20($s0)
  .L8007FB64:
    /* 80764 8007FB64 96190000 */  lhu        $t9, 0x0($s0)
    /* 80768 8007FB68 33280004 */  andi       $t0, $t9, 0x4
    /* 8076C 8007FB6C 51000035 */  beql       $t0, $zero, .L8007FC44
    /* 80770 8007FB70 8CCE002C */   lw        $t6, 0x2C($a2)
    /* 80774 8007FB74 8CC3002C */  lw         $v1, 0x2C($a2)
    /* 80778 8007FB78 C6040024 */  lwc1       $f4, 0x24($s0)
    /* 8077C 8007FB7C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 80780 8007FB80 30690FFF */  andi       $t1, $v1, 0xFFF
    /* 80784 8007FB84 44893000 */  mtc1       $t1, $f6
    /* 80788 8007FB88 05210004 */  bgez       $t1, .L8007FB9C
    /* 8078C 8007FB8C 46803220 */   cvt.s.w   $f8, $f6
    /* 80790 8007FB90 44815000 */  mtc1       $at, $f10
    /* 80794 8007FB94 00000000 */  nop
    /* 80798 8007FB98 460A4200 */  add.s      $f8, $f8, $f10
  .L8007FB9C:
    /* 8079C 8007FB9C 46082402 */  mul.s      $f16, $f4, $f8
    /* 807A0 8007FBA0 24020001 */  addiu      $v0, $zero, 0x1
    /* 807A4 8007FBA4 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 807A8 8007FBA8 444AF800 */  cfc1       $t2, $31
    /* 807AC 8007FBAC 44C2F800 */  ctc1       $v0, $31
    /* 807B0 8007FBB0 00000000 */  nop
    /* 807B4 8007FBB4 460084A4 */  cvt.w.s    $f18, $f16
    /* 807B8 8007FBB8 4442F800 */  cfc1       $v0, $31
    /* 807BC 8007FBBC 00000000 */  nop
    /* 807C0 8007FBC0 30420078 */  andi       $v0, $v0, 0x78
    /* 807C4 8007FBC4 50400013 */  beql       $v0, $zero, .L8007FC14
    /* 807C8 8007FBC8 44029000 */   mfc1      $v0, $f18
    /* 807CC 8007FBCC 44819000 */  mtc1       $at, $f18
    /* 807D0 8007FBD0 24020001 */  addiu      $v0, $zero, 0x1
    /* 807D4 8007FBD4 46128481 */  sub.s      $f18, $f16, $f18
    /* 807D8 8007FBD8 44C2F800 */  ctc1       $v0, $31
    /* 807DC 8007FBDC 00000000 */  nop
    /* 807E0 8007FBE0 460094A4 */  cvt.w.s    $f18, $f18
    /* 807E4 8007FBE4 4442F800 */  cfc1       $v0, $31
    /* 807E8 8007FBE8 00000000 */  nop
    /* 807EC 8007FBEC 30420078 */  andi       $v0, $v0, 0x78
    /* 807F0 8007FBF0 14400005 */  bnez       $v0, .L8007FC08
    /* 807F4 8007FBF4 00000000 */   nop
    /* 807F8 8007FBF8 44029000 */  mfc1       $v0, $f18
    /* 807FC 8007FBFC 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 80800 8007FC00 10000007 */  b          .L8007FC20
    /* 80804 8007FC04 00411025 */   or        $v0, $v0, $at
  .L8007FC08:
    /* 80808 8007FC08 10000005 */  b          .L8007FC20
    /* 8080C 8007FC0C 2402FFFF */   addiu     $v0, $zero, -0x1
    /* 80810 8007FC10 44029000 */  mfc1       $v0, $f18
  .L8007FC14:
    /* 80814 8007FC14 00000000 */  nop
    /* 80818 8007FC18 0440FFFB */  bltz       $v0, .L8007FC08
    /* 8081C 8007FC1C 00000000 */   nop
  .L8007FC20:
    /* 80820 8007FC20 AE02002C */  sw         $v0, 0x2C($s0)
    /* 80824 8007FC24 8CCB002C */  lw         $t3, 0x2C($a2)
    /* 80828 8007FC28 2401F000 */  addiu      $at, $zero, -0x1000
    /* 8082C 8007FC2C 44CAF800 */  ctc1       $t2, $31
    /* 80830 8007FC30 01616824 */  and        $t5, $t3, $at
    /* 80834 8007FC34 004D6025 */  or         $t4, $v0, $t5
    /* 80838 8007FC38 10000003 */  b          .L8007FC48
    /* 8083C 8007FC3C AE0C002C */   sw        $t4, 0x2C($s0)
    /* 80840 8007FC40 8CCE002C */  lw         $t6, 0x2C($a2)
  .L8007FC44:
    /* 80844 8007FC44 AE0E002C */  sw         $t6, 0x2C($s0)
  .L8007FC48:
    /* 80848 8007FC48 3C028009 */  lui        $v0, %hi(D_800930D0)
    /* 8084C 8007FC4C 8C4230D0 */  lw         $v0, %lo(D_800930D0)($v0)
    /* 80850 8007FC50 8CCF0030 */  lw         $t7, 0x30($a2)
    /* 80854 8007FC54 0002C400 */  sll        $t8, $v0, 16
    /* 80858 8007FC58 01F8C823 */  subu       $t9, $t7, $t8
    /* 8085C 8007FC5C 03224021 */  addu       $t0, $t9, $v0
    /* 80860 8007FC60 AFA80034 */  sw         $t0, 0x34($sp)
    /* 80864 8007FC64 96030000 */  lhu        $v1, 0x0($s0)
    /* 80868 8007FC68 8CA7001C */  lw         $a3, 0x1C($a1)
    /* 8086C 8007FC6C 30690020 */  andi       $t1, $v1, 0x20
    /* 80870 8007FC70 11200002 */  beqz       $t1, .L8007FC7C
    /* 80874 8007FC74 306A0040 */   andi      $t2, $v1, 0x40
    /* 80878 8007FC78 00003825 */  or         $a3, $zero, $zero
  .L8007FC7C:
    /* 8087C 8007FC7C 5140000D */  beql       $t2, $zero, .L8007FCB4
    /* 80880 8007FC80 306B0080 */   andi      $t3, $v1, 0x80
    /* 80884 8007FC84 AE00002C */  sw         $zero, 0x2C($s0)
    /* 80888 8007FC88 8E040004 */  lw         $a0, 0x4($s0)
    /* 8088C 8007FC8C AFA70038 */  sw         $a3, 0x38($sp)
    /* 80890 8007FC90 AFA60024 */  sw         $a2, 0x24($sp)
    /* 80894 8007FC94 0C01F7A0 */  jal        osVirtualToPhysical
    /* 80898 8007FC98 AFA50044 */   sw        $a1, 0x44($sp)
    /* 8089C 8007FC9C 8FA50044 */  lw         $a1, 0x44($sp)
    /* 808A0 8007FCA0 8FA60024 */  lw         $a2, 0x24($sp)
    /* 808A4 8007FCA4 8FA70038 */  lw         $a3, 0x38($sp)
    /* 808A8 8007FCA8 00402025 */  or         $a0, $v0, $zero
    /* 808AC 8007FCAC 96030000 */  lhu        $v1, 0x0($s0)
    /* 808B0 8007FCB0 306B0080 */  andi       $t3, $v1, 0x80
  .L8007FCB4:
    /* 808B4 8007FCB4 51600010 */  beql       $t3, $zero, .L8007FCF8
    /* 808B8 8007FCB8 3C0FA440 */   lui       $t7, %hi(VI_DRAM_ADDR_REG)
    /* 808BC 8007FCBC 960D0028 */  lhu        $t5, 0x28($s0)
    /* 808C0 8007FCC0 3C0103FF */  lui        $at, (0x3FF0000 >> 16)
    /* 808C4 8007FCC4 8E040004 */  lw         $a0, 0x4($s0)
    /* 808C8 8007FCC8 000D6400 */  sll        $t4, $t5, 16
    /* 808CC 8007FCCC 01817024 */  and        $t6, $t4, $at
    /* 808D0 8007FCD0 AE0E002C */  sw         $t6, 0x2C($s0)
    /* 808D4 8007FCD4 AFA70038 */  sw         $a3, 0x38($sp)
    /* 808D8 8007FCD8 AFA60024 */  sw         $a2, 0x24($sp)
    /* 808DC 8007FCDC 0C01F7A0 */  jal        osVirtualToPhysical
    /* 808E0 8007FCE0 AFA50044 */   sw        $a1, 0x44($sp)
    /* 808E4 8007FCE4 8FA50044 */  lw         $a1, 0x44($sp)
    /* 808E8 8007FCE8 8FA60024 */  lw         $a2, 0x24($sp)
    /* 808EC 8007FCEC 8FA70038 */  lw         $a3, 0x38($sp)
    /* 808F0 8007FCF0 00402025 */  or         $a0, $v0, $zero
    /* 808F4 8007FCF4 3C0FA440 */  lui        $t7, %hi(VI_DRAM_ADDR_REG)
  .L8007FCF8:
    /* 808F8 8007FCF8 ADE40004 */  sw         $a0, %lo(VI_DRAM_ADDR_REG)($t7)
    /* 808FC 8007FCFC 8CB80008 */  lw         $t8, 0x8($a1)
    /* 80900 8007FD00 3C19A440 */  lui        $t9, %hi(VI_WIDTH_REG)
    /* 80904 8007FD04 3C09A440 */  lui        $t1, %hi(VI_BURST_REG)
    /* 80908 8007FD08 AF380008 */  sw         $t8, %lo(VI_WIDTH_REG)($t9)
    /* 8090C 8007FD0C 8CA8000C */  lw         $t0, 0xC($a1)
    /* 80910 8007FD10 3C0BA440 */  lui        $t3, %hi(VI_V_SYNC_REG)
    /* 80914 8007FD14 3C0CA440 */  lui        $t4, %hi(VI_H_SYNC_REG)
    /* 80918 8007FD18 AD280014 */  sw         $t0, %lo(VI_BURST_REG)($t1)
    /* 8091C 8007FD1C 8CAA0010 */  lw         $t2, 0x10($a1)
    /* 80920 8007FD20 3C18A440 */  lui        $t8, %hi(VI_H_START_REG)
    /* 80924 8007FD24 3C08A440 */  lui        $t0, %hi(VI_V_START_REG)
    /* 80928 8007FD28 AD6A0018 */  sw         $t2, %lo(VI_V_SYNC_REG)($t3)
    /* 8092C 8007FD2C 8CAD0014 */  lw         $t5, 0x14($a1)
    /* 80930 8007FD30 3C0AA440 */  lui        $t2, %hi(VI_V_BURST_REG)
    /* 80934 8007FD34 3C028009 */  lui        $v0, %hi(__osViCurr)
    /* 80938 8007FD38 AD8D001C */  sw         $t5, %lo(VI_H_SYNC_REG)($t4)
    /* 8093C 8007FD3C 8CAE0018 */  lw         $t6, 0x18($a1)
    /* 80940 8007FD40 3C0DA440 */  lui        $t5, %hi(VI_INTR_REG)
    /* 80944 8007FD44 24427EC0 */  addiu      $v0, $v0, %lo(__osViCurr)
    /* 80948 8007FD48 ADEE0020 */  sw         $t6, %lo(VI_LEAP_REG)($t7)
    /* 8094C 8007FD4C AF070024 */  sw         $a3, %lo(VI_H_START_REG)($t8)
    /* 80950 8007FD50 8FB90034 */  lw         $t9, 0x34($sp)
    /* 80954 8007FD54 3C0EA440 */  lui        $t6, %hi(VI_X_SCALE_REG)
    /* 80958 8007FD58 3C038009 */  lui        $v1, %hi(__osViNext)
    /* 8095C 8007FD5C AD190028 */  sw         $t9, %lo(VI_V_START_REG)($t0)
    /* 80960 8007FD60 8CC90034 */  lw         $t1, 0x34($a2)
    /* 80964 8007FD64 24637EC4 */  addiu      $v1, $v1, %lo(__osViNext)
    /* 80968 8007FD68 AD49002C */  sw         $t1, %lo(VI_V_BURST_REG)($t2)
    /* 8096C 8007FD6C 8CCB0038 */  lw         $t3, 0x38($a2)
    /* 80970 8007FD70 ADAB000C */  sw         $t3, %lo(VI_INTR_REG)($t5)
    /* 80974 8007FD74 8E0C0020 */  lw         $t4, 0x20($s0)
    /* 80978 8007FD78 02005825 */  or         $t3, $s0, $zero
    /* 8097C 8007FD7C ADCC0030 */  sw         $t4, %lo(VI_X_SCALE_REG)($t6)
    /* 80980 8007FD80 8E0F002C */  lw         $t7, 0x2C($s0)
    /* 80984 8007FD84 260C0030 */  addiu      $t4, $s0, 0x30
    /* 80988 8007FD88 AF0F0034 */  sw         $t7, %lo(VI_Y_SCALE_REG)($t8)
    /* 8098C 8007FD8C 8E19000C */  lw         $t9, 0xC($s0)
    /* 80990 8007FD90 AD190000 */  sw         $t9, %lo(VI_STATUS_REG)($t0)
    /* 80994 8007FD94 8C4A0000 */  lw         $t2, 0x0($v0)
    /* 80998 8007FD98 AC500000 */  sw         $s0, 0x0($v0)
    /* 8099C 8007FD9C AC6A0000 */  sw         $t2, 0x0($v1)
  .L8007FDA0:
    /* 809A0 8007FDA0 8D610000 */  lw         $at, 0x0($t3)
    /* 809A4 8007FDA4 256B000C */  addiu      $t3, $t3, 0xC
    /* 809A8 8007FDA8 254A000C */  addiu      $t2, $t2, 0xC
    /* 809AC 8007FDAC AD41FFF4 */  sw         $at, -0xC($t2)
    /* 809B0 8007FDB0 8D61FFF8 */  lw         $at, -0x8($t3)
    /* 809B4 8007FDB4 AD41FFF8 */  sw         $at, -0x8($t2)
    /* 809B8 8007FDB8 8D61FFFC */  lw         $at, -0x4($t3)
    /* 809BC 8007FDBC 156CFFF8 */  bne        $t3, $t4, .L8007FDA0
    /* 809C0 8007FDC0 AD41FFFC */   sw        $at, -0x4($t2)
    /* 809C4 8007FDC4 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 809C8 8007FDC8 8FB00018 */  lw         $s0, 0x18($sp)
    /* 809CC 8007FDCC 27BD0048 */  addiu      $sp, $sp, 0x48
    /* 809D0 8007FDD0 03E00008 */  jr         $ra
    /* 809D4 8007FDD4 00000000 */   nop
endlabel __osViSwapContext
    /* 809D8 8007FDD8 00000000 */  nop
    /* 809DC 8007FDDC 00000000 */  nop
