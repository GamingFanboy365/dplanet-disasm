.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra: puts an instruction to move a register of the RSP into its memory. */
glabel __rmonRspMoveWord
    /* 88480 80087880 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 88484 80087884 AFA40020 */  sw         $a0, 0x20($sp)
    /* 88488 80087888 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 8848C 8008788C AFA50024 */  sw         $a1, 0x24($sp)
    /* 88490 80087890 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 88494 80087894 000E7E80 */  sll        $t7, $t6, 26
    /* 88498 80087898 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 8849C 8008789C 000FC683 */  sra        $t8, $t7, 26
    /* 884A0 800878A0 83A9001C */  lb         $t1, 0x1C($sp)
    /* 884A4 800878A4 0018C880 */  sll        $t9, $t8, 2
    /* 884A8 800878A8 83B8001D */  lb         $t8, 0x1D($sp)
    /* 884AC 800878AC 000C6EC0 */  sll        $t5, $t4, 27
    /* 884B0 800878B0 332800FC */  andi       $t0, $t9, 0xFC
    /* 884B4 800878B4 000D76C3 */  sra        $t6, $t5, 27
    /* 884B8 800878B8 312AFF03 */  andi       $t2, $t1, 0xFF03
    /* 884BC 800878BC 31CF001F */  andi       $t7, $t6, 0x1F
    /* 884C0 800878C0 3319FFE0 */  andi       $t9, $t8, 0xFFE0
    /* 884C4 800878C4 010A5825 */  or         $t3, $t0, $t2
    /* 884C8 800878C8 01F94825 */  or         $t1, $t7, $t9
    /* 884CC 800878CC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 884D0 800878D0 A3AB001C */  sb         $t3, 0x1C($sp)
    /* 884D4 800878D4 A3A9001D */  sb         $t1, 0x1D($sp)
    /* 884D8 800878D8 3C040400 */  lui        $a0, (0x4001000 >> 16)
    /* 884DC 800878DC 34841000 */  ori        $a0, $a0, (0x4001000 & 0xFFFF)
    /* 884E0 800878E0 0C0218DC */  jal        __rmonWriteWordTo
    /* 884E4 800878E4 8FA5001C */   lw        $a1, 0x1C($sp)
    /* 884E8 800878E8 3C040408 */  lui        $a0, (0x4080000 >> 16)
    /* 884EC 800878EC 0C0218DC */  jal        __rmonWriteWordTo
    /* 884F0 800878F0 00002825 */   or        $a1, $zero, $zero
    /* 884F4 800878F4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 884F8 800878F8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 884FC 800878FC 03E00008 */  jr         $ra
    /* 88500 80087900 00000000 */   nop
endlabel __rmonRspMoveWord

/* libultra: puts an instruction to move a vector register of the RSP into its memory. */
glabel __rmonRspMoveQuad
    /* 88504 80087904 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 88508 80087908 AFA40020 */  sw         $a0, 0x20($sp)
    /* 8850C 8008790C 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 88510 80087910 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 88514 80087914 83A9001C */  lb         $t1, 0x1C($sp)
    /* 88518 80087918 000E7E80 */  sll        $t7, $t6, 26
    /* 8851C 8008791C 000FC683 */  sra        $t8, $t7, 26
    /* 88520 80087920 AFA50024 */  sw         $a1, 0x24($sp)
    /* 88524 80087924 0018C880 */  sll        $t9, $t8, 2
    /* 88528 80087928 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 8852C 8008792C 332800FC */  andi       $t0, $t9, 0xFC
    /* 88530 80087930 312AFF03 */  andi       $t2, $t1, 0xFF03
    /* 88534 80087934 010A5825 */  or         $t3, $t0, $t2
    /* 88538 80087938 83B8001D */  lb         $t8, 0x1D($sp)
    /* 8853C 8008793C 83A8001E */  lb         $t0, 0x1E($sp)
    /* 88540 80087940 000C6EC0 */  sll        $t5, $t4, 27
    /* 88544 80087944 000D76C3 */  sra        $t6, $t5, 27
    /* 88548 80087948 A3AB001C */  sb         $t3, 0x1C($sp)
    /* 8854C 8008794C 31CF001F */  andi       $t7, $t6, 0x1F
    /* 88550 80087950 3319FFE0 */  andi       $t9, $t8, 0xFFE0
    /* 88554 80087954 310AFF07 */  andi       $t2, $t0, 0xFF07
    /* 88558 80087958 01F94825 */  or         $t1, $t7, $t9
    /* 8855C 8008795C 354B0020 */  ori        $t3, $t2, 0x20
    /* 88560 80087960 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 88564 80087964 A3A9001D */  sb         $t1, 0x1D($sp)
    /* 88568 80087968 A3AB001E */  sb         $t3, 0x1E($sp)
    /* 8856C 8008796C 3C040400 */  lui        $a0, (0x4001000 >> 16)
    /* 88570 80087970 34841000 */  ori        $a0, $a0, (0x4001000 & 0xFFFF)
    /* 88574 80087974 0C0218DC */  jal        __rmonWriteWordTo
    /* 88578 80087978 8FA5001C */   lw        $a1, 0x1C($sp)
    /* 8857C 8008797C 3C040408 */  lui        $a0, (0x4080000 >> 16)
    /* 88580 80087980 0C0218DC */  jal        __rmonWriteWordTo
    /* 88584 80087984 00002825 */   or        $a1, $zero, $zero
    /* 88588 80087988 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 8858C 8008798C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 88590 80087990 03E00008 */  jr         $ra
    /* 88594 80087994 00000000 */   nop
endlabel __rmonRspMoveQuad

/* libultra: saves the RSP memory words and program counter that the register access uses. */
glabel __rmonSaveRspState
    /* 88598 80087998 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 8859C 8008799C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 885A0 800879A0 AFA40018 */  sw         $a0, 0x18($sp)
    /* 885A4 800879A4 0C0218EE */  jal        __rmonReadWordAt
    /* 885A8 800879A8 3C040408 */   lui       $a0, (0x4080000 >> 16)
    /* 885AC 800879AC 3C01800D */  lui        $at, %hi(D_800D3DC0)
    /* 885B0 800879B0 3C040400 */  lui        $a0, (0x4001000 >> 16)
    /* 885B4 800879B4 AC223DC0 */  sw         $v0, %lo(D_800D3DC0)($at)
    /* 885B8 800879B8 0C0218EE */  jal        __rmonReadWordAt
    /* 885BC 800879BC 34841000 */   ori       $a0, $a0, (0x4001000 & 0xFFFF)
    /* 885C0 800879C0 3C01800D */  lui        $at, %hi(D_800D3DC4)
    /* 885C4 800879C4 AC223DC4 */  sw         $v0, %lo(D_800D3DC4)($at)
    /* 885C8 800879C8 0C0218EE */  jal        __rmonReadWordAt
    /* 885CC 800879CC 3C040400 */   lui       $a0, (0x4000000 >> 16)
    /* 885D0 800879D0 3C0E800D */  lui        $t6, %hi(D_800D3DC8)
    /* 885D4 800879D4 25CE3DC8 */  addiu      $t6, $t6, %lo(D_800D3DC8)
    /* 885D8 800879D8 ADC20000 */  sw         $v0, 0x0($t6)
    /* 885DC 800879DC 8FAF0018 */  lw         $t7, 0x18($sp)
    /* 885E0 800879E0 11E00013 */  beqz       $t7, .L80087A30
    /* 885E4 800879E4 00000000 */   nop
    /* 885E8 800879E8 3C040400 */  lui        $a0, (0x4000004 >> 16)
    /* 885EC 800879EC 0C0218EE */  jal        __rmonReadWordAt
    /* 885F0 800879F0 34840004 */   ori       $a0, $a0, (0x4000004 & 0xFFFF)
    /* 885F4 800879F4 3C18800D */  lui        $t8, %hi(D_800D3DC8)
    /* 885F8 800879F8 27183DC8 */  addiu      $t8, $t8, %lo(D_800D3DC8)
    /* 885FC 800879FC 3C040400 */  lui        $a0, (0x4000008 >> 16)
    /* 88600 80087A00 AF020004 */  sw         $v0, 0x4($t8)
    /* 88604 80087A04 0C0218EE */  jal        __rmonReadWordAt
    /* 88608 80087A08 34840008 */   ori       $a0, $a0, (0x4000008 & 0xFFFF)
    /* 8860C 80087A0C 3C19800D */  lui        $t9, %hi(D_800D3DC8)
    /* 88610 80087A10 27393DC8 */  addiu      $t9, $t9, %lo(D_800D3DC8)
    /* 88614 80087A14 3C040400 */  lui        $a0, (0x400000C >> 16)
    /* 88618 80087A18 AF220008 */  sw         $v0, 0x8($t9)
    /* 8861C 80087A1C 0C0218EE */  jal        __rmonReadWordAt
    /* 88620 80087A20 3484000C */   ori       $a0, $a0, (0x400000C & 0xFFFF)
    /* 88624 80087A24 3C08800D */  lui        $t0, %hi(D_800D3DC8)
    /* 88628 80087A28 25083DC8 */  addiu      $t0, $t0, %lo(D_800D3DC8)
    /* 8862C 80087A2C AD02000C */  sw         $v0, 0xC($t0)
  .L80087A30:
    /* 88630 80087A30 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 88634 80087A34 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 88638 80087A38 03E00008 */  jr         $ra
    /* 8863C 80087A3C 00000000 */   nop
endlabel __rmonSaveRspState

/* libultra: puts the saved RSP words and program counter back. */
glabel __rmonRestoreRspState
    /* 88640 80087A40 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 88644 80087A44 3C0E800D */  lui        $t6, %hi(D_800D3DC8)
    /* 88648 80087A48 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 8864C 80087A4C AFA40018 */  sw         $a0, 0x18($sp)
    /* 88650 80087A50 25CE3DC8 */  addiu      $t6, $t6, %lo(D_800D3DC8)
    /* 88654 80087A54 8DC50000 */  lw         $a1, 0x0($t6)
    /* 88658 80087A58 0C0218DC */  jal        __rmonWriteWordTo
    /* 8865C 80087A5C 3C040400 */   lui       $a0, (0x4000000 >> 16)
    /* 88660 80087A60 8FAF0018 */  lw         $t7, 0x18($sp)
    /* 88664 80087A64 11E00013 */  beqz       $t7, .L80087AB4
    /* 88668 80087A68 00000000 */   nop
    /* 8866C 80087A6C 3C18800D */  lui        $t8, %hi(D_800D3DC8)
    /* 88670 80087A70 27183DC8 */  addiu      $t8, $t8, %lo(D_800D3DC8)
    /* 88674 80087A74 3C040400 */  lui        $a0, (0x4000004 >> 16)
    /* 88678 80087A78 34840004 */  ori        $a0, $a0, (0x4000004 & 0xFFFF)
    /* 8867C 80087A7C 0C0218DC */  jal        __rmonWriteWordTo
    /* 88680 80087A80 8F050004 */   lw        $a1, 0x4($t8)
    /* 88684 80087A84 3C19800D */  lui        $t9, %hi(D_800D3DC8)
    /* 88688 80087A88 27393DC8 */  addiu      $t9, $t9, %lo(D_800D3DC8)
    /* 8868C 80087A8C 3C040400 */  lui        $a0, (0x4000008 >> 16)
    /* 88690 80087A90 34840008 */  ori        $a0, $a0, (0x4000008 & 0xFFFF)
    /* 88694 80087A94 0C0218DC */  jal        __rmonWriteWordTo
    /* 88698 80087A98 8F250008 */   lw        $a1, 0x8($t9)
    /* 8869C 80087A9C 3C08800D */  lui        $t0, %hi(D_800D3DC8)
    /* 886A0 80087AA0 25083DC8 */  addiu      $t0, $t0, %lo(D_800D3DC8)
    /* 886A4 80087AA4 3C040400 */  lui        $a0, (0x400000C >> 16)
    /* 886A8 80087AA8 3484000C */  ori        $a0, $a0, (0x400000C & 0xFFFF)
    /* 886AC 80087AAC 0C0218DC */  jal        __rmonWriteWordTo
    /* 886B0 80087AB0 8D050008 */   lw        $a1, 0x8($t0)
  .L80087AB4:
    /* 886B4 80087AB4 3C040400 */  lui        $a0, (0x4001000 >> 16)
    /* 886B8 80087AB8 3C05800D */  lui        $a1, %hi(D_800D3DC4)
    /* 886BC 80087ABC 8CA53DC4 */  lw         $a1, %lo(D_800D3DC4)($a1)
    /* 886C0 80087AC0 0C0218DC */  jal        __rmonWriteWordTo
    /* 886C4 80087AC4 34841000 */   ori       $a0, $a0, (0x4001000 & 0xFFFF)
    /* 886C8 80087AC8 3C05800D */  lui        $a1, %hi(D_800D3DC0)
    /* 886CC 80087ACC 8CA53DC0 */  lw         $a1, %lo(D_800D3DC0)($a1)
    /* 886D0 80087AD0 0C0218DC */  jal        __rmonWriteWordTo
    /* 886D4 80087AD4 3C040408 */   lui       $a0, (0x4080000 >> 16)
    /* 886D8 80087AD8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 886DC 80087ADC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 886E0 80087AE0 03E00008 */  jr         $ra
    /* 886E4 80087AE4 00000000 */   nop
endlabel __rmonRestoreRspState

/* libultra: debugger request, read the main registers. */
glabel __rmonGetGRegisters
    /* 886E8 80087AE8 27BDFF28 */  addiu      $sp, $sp, -0xD8
    /* 886EC 80087AEC AFA400D8 */  sw         $a0, 0xD8($sp)
    /* 886F0 80087AF0 AFB00014 */  sw         $s0, 0x14($sp)
    /* 886F4 80087AF4 8FB000D8 */  lw         $s0, 0xD8($sp)
    /* 886F8 80087AF8 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 886FC 80087AFC AFB10018 */  sw         $s1, 0x18($sp)
    /* 88700 80087B00 8E0E000C */  lw         $t6, 0xC($s0)
    /* 88704 80087B04 AFAE003C */  sw         $t6, 0x3C($sp)
    /* 88708 80087B08 920F0004 */  lbu        $t7, 0x4($s0)
    /* 8870C 80087B0C A7A00036 */  sh         $zero, 0x36($sp)
    /* 88710 80087B10 A3AF0034 */  sb         $t7, 0x34($sp)
    /* 88714 80087B14 92180009 */  lbu        $t8, 0x9($s0)
    /* 88718 80087B18 1700003E */  bnez       $t8, .L80087C14
    /* 8871C 80087B1C 00000000 */   nop
    /* 88720 80087B20 0C021B3F */  jal        __rmonGetTCB
    /* 88724 80087B24 8E04000C */   lw        $a0, 0xC($s0)
    /* 88728 80087B28 AFA2002C */  sw         $v0, 0x2C($sp)
    /* 8872C 80087B2C 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 88730 80087B30 17200003 */  bnez       $t9, .L80087B40
    /* 88734 80087B34 00000000 */   nop
    /* 88738 80087B38 1000003D */  b          .L80087C30
    /* 8873C 80087B3C 2402FFFE */   addiu     $v0, $zero, -0x2
  .L80087B40:
    /* 88740 80087B40 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 88744 80087B44 24110001 */  addiu      $s1, $zero, 0x1
    /* 88748 80087B48 2A21001A */  slti       $at, $s1, 0x1A
    /* 8874C 80087B4C 25090020 */  addiu      $t1, $t0, 0x20
    /* 88750 80087B50 1020000E */  beqz       $at, .L80087B8C
    /* 88754 80087B54 AFA90028 */   sw        $t1, 0x28($sp)
  .L80087B58:
    /* 88758 80087B58 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 8875C 80087B5C 00117080 */  sll        $t6, $s1, 2
    /* 88760 80087B60 03AE7821 */  addu       $t7, $sp, $t6
    /* 88764 80087B64 8D4D0004 */  lw         $t5, 0x4($t2)
    /* 88768 80087B68 8D4C0000 */  lw         $t4, 0x0($t2)
    /* 8876C 80087B6C 26310001 */  addiu      $s1, $s1, 0x1
    /* 88770 80087B70 01A05825 */  or         $t3, $t5, $zero
    /* 88774 80087B74 ADEB0040 */  sw         $t3, 0x40($t7)
    /* 88778 80087B78 8FB80028 */  lw         $t8, 0x28($sp)
    /* 8877C 80087B7C 2A21001A */  slti       $at, $s1, 0x1A
    /* 88780 80087B80 27190008 */  addiu      $t9, $t8, 0x8
    /* 88784 80087B84 1420FFF4 */  bnez       $at, .L80087B58
    /* 88788 80087B88 AFB90028 */   sw        $t9, 0x28($sp)
  .L80087B8C:
    /* 8878C 80087B8C 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 88790 80087B90 2411001C */  addiu      $s1, $zero, 0x1C
    /* 88794 80087B94 2A210022 */  slti       $at, $s1, 0x22
    /* 88798 80087B98 250900E8 */  addiu      $t1, $t0, 0xE8
    /* 8879C 80087B9C 1020000E */  beqz       $at, .L80087BD8
    /* 887A0 80087BA0 AFA90028 */   sw        $t1, 0x28($sp)
  .L80087BA4:
    /* 887A4 80087BA4 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 887A8 80087BA8 00117080 */  sll        $t6, $s1, 2
    /* 887AC 80087BAC 03AE7821 */  addu       $t7, $sp, $t6
    /* 887B0 80087BB0 8D4D0004 */  lw         $t5, 0x4($t2)
    /* 887B4 80087BB4 8D4C0000 */  lw         $t4, 0x0($t2)
    /* 887B8 80087BB8 26310001 */  addiu      $s1, $s1, 0x1
    /* 887BC 80087BBC 01A05825 */  or         $t3, $t5, $zero
    /* 887C0 80087BC0 ADEB0040 */  sw         $t3, 0x40($t7)
    /* 887C4 80087BC4 8FB80028 */  lw         $t8, 0x28($sp)
    /* 887C8 80087BC8 2A210022 */  slti       $at, $s1, 0x22
    /* 887CC 80087BCC 27190008 */  addiu      $t9, $t8, 0x8
    /* 887D0 80087BD0 1420FFF4 */  bnez       $at, .L80087BA4
    /* 887D4 80087BD4 AFB90028 */   sw        $t9, 0x28($sp)
  .L80087BD8:
    /* 887D8 80087BD8 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 887DC 80087BDC 27AA0030 */  addiu      $t2, $sp, 0x30
    /* 887E0 80087BE0 27AB0030 */  addiu      $t3, $sp, 0x30
    /* 887E4 80087BE4 8D090120 */  lw         $t1, 0x120($t0)
    /* 887E8 80087BE8 27B80030 */  addiu      $t8, $sp, 0x30
    /* 887EC 80087BEC 27B90030 */  addiu      $t9, $sp, 0x30
    /* 887F0 80087BF0 AD490098 */  sw         $t1, 0x98($t2)
    /* 887F4 80087BF4 8FAC002C */  lw         $t4, 0x2C($sp)
    /* 887F8 80087BF8 8D8D011C */  lw         $t5, 0x11C($t4)
    /* 887FC 80087BFC AD6D009C */  sw         $t5, 0x9C($t3)
    /* 88800 80087C00 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 88804 80087C04 8DCF0118 */  lw         $t7, 0x118($t6)
    /* 88808 80087C08 AF0F00A0 */  sw         $t7, 0xA0($t8)
    /* 8880C 80087C0C 10000003 */  b          .L80087C1C
    /* 88810 80087C10 AF200010 */   sw        $zero, 0x10($t9)
  .L80087C14:
    /* 88814 80087C14 10000006 */  b          .L80087C30
    /* 88818 80087C18 2402FFFE */   addiu     $v0, $zero, -0x2
  .L80087C1C:
    /* 8881C 80087C1C 27A40030 */  addiu      $a0, $sp, 0x30
    /* 88820 80087C20 240500A4 */  addiu      $a1, $zero, 0xA4
    /* 88824 80087C24 0C0223FE */  jal        __rmonSendReply
    /* 88828 80087C28 24060001 */   addiu     $a2, $zero, 0x1
    /* 8882C 80087C2C 00001025 */  or         $v0, $zero, $zero
  .L80087C30:
    /* 88830 80087C30 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 88834 80087C34 8FB00014 */  lw         $s0, 0x14($sp)
    /* 88838 80087C38 8FB10018 */  lw         $s1, 0x18($sp)
    /* 8883C 80087C3C 03E00008 */  jr         $ra
    /* 88840 80087C40 27BD00D8 */   addiu     $sp, $sp, 0xD8
endlabel __rmonGetGRegisters

/* libultra: debugger request, write the main registers. */
glabel __rmonSetGRegisters
    /* 88844 80087C44 27BDFFC0 */  addiu      $sp, $sp, -0x40
    /* 88848 80087C48 AFA40040 */  sw         $a0, 0x40($sp)
    /* 8884C 80087C4C AFB00014 */  sw         $s0, 0x14($sp)
    /* 88850 80087C50 8FB00040 */  lw         $s0, 0x40($sp)
    /* 88854 80087C54 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 88858 80087C58 AFB10018 */  sw         $s1, 0x18($sp)
    /* 8885C 80087C5C 920E0009 */  lbu        $t6, 0x9($s0)
    /* 88860 80087C60 15C0003B */  bnez       $t6, .L80087D50
    /* 88864 80087C64 00000000 */   nop
    /* 88868 80087C68 0C021B3F */  jal        __rmonGetTCB
    /* 8886C 80087C6C 8E04000C */   lw        $a0, 0xC($s0)
    /* 88870 80087C70 AFA20028 */  sw         $v0, 0x28($sp)
    /* 88874 80087C74 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 88878 80087C78 15E00003 */  bnez       $t7, .L80087C88
    /* 8887C 80087C7C 00000000 */   nop
    /* 88880 80087C80 1000003F */  b          .L80087D80
    /* 88884 80087C84 2402FFFE */   addiu     $v0, $zero, -0x2
  .L80087C88:
    /* 88888 80087C88 8FB80028 */  lw         $t8, 0x28($sp)
    /* 8888C 80087C8C 24110001 */  addiu      $s1, $zero, 0x1
    /* 88890 80087C90 2A21001A */  slti       $at, $s1, 0x1A
    /* 88894 80087C94 27190020 */  addiu      $t9, $t8, 0x20
    /* 88898 80087C98 1020000F */  beqz       $at, .L80087CD8
    /* 8889C 80087C9C AFB90024 */   sw        $t9, 0x24($sp)
  .L80087CA0:
    /* 888A0 80087CA0 00114080 */  sll        $t0, $s1, 2
    /* 888A4 80087CA4 02084821 */  addu       $t1, $s0, $t0
    /* 888A8 80087CA8 8D2A0010 */  lw         $t2, 0x10($t1)
    /* 888AC 80087CAC 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 888B0 80087CB0 26310001 */  addiu      $s1, $s1, 0x1
    /* 888B4 80087CB4 01406825 */  or         $t5, $t2, $zero
    /* 888B8 80087CB8 000A67C3 */  sra        $t4, $t2, 31
    /* 888BC 80087CBC AD6C0000 */  sw         $t4, 0x0($t3)
    /* 888C0 80087CC0 AD6D0004 */  sw         $t5, 0x4($t3)
    /* 888C4 80087CC4 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 888C8 80087CC8 2A21001A */  slti       $at, $s1, 0x1A
    /* 888CC 80087CCC 25CF0008 */  addiu      $t7, $t6, 0x8
    /* 888D0 80087CD0 1420FFF3 */  bnez       $at, .L80087CA0
    /* 888D4 80087CD4 AFAF0024 */   sw        $t7, 0x24($sp)
  .L80087CD8:
    /* 888D8 80087CD8 8FB80028 */  lw         $t8, 0x28($sp)
    /* 888DC 80087CDC 2411001C */  addiu      $s1, $zero, 0x1C
    /* 888E0 80087CE0 2A210022 */  slti       $at, $s1, 0x22
    /* 888E4 80087CE4 271900E8 */  addiu      $t9, $t8, 0xE8
    /* 888E8 80087CE8 1020000F */  beqz       $at, .L80087D28
    /* 888EC 80087CEC AFB90024 */   sw        $t9, 0x24($sp)
  .L80087CF0:
    /* 888F0 80087CF0 00114080 */  sll        $t0, $s1, 2
    /* 888F4 80087CF4 02084821 */  addu       $t1, $s0, $t0
    /* 888F8 80087CF8 8D2A0010 */  lw         $t2, 0x10($t1)
    /* 888FC 80087CFC 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 88900 80087D00 26310001 */  addiu      $s1, $s1, 0x1
    /* 88904 80087D04 01406825 */  or         $t5, $t2, $zero
    /* 88908 80087D08 000A67C3 */  sra        $t4, $t2, 31
    /* 8890C 80087D0C AD6C0000 */  sw         $t4, 0x0($t3)
    /* 88910 80087D10 AD6D0004 */  sw         $t5, 0x4($t3)
    /* 88914 80087D14 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 88918 80087D18 2A210022 */  slti       $at, $s1, 0x22
    /* 8891C 80087D1C 25CF0008 */  addiu      $t7, $t6, 0x8
    /* 88920 80087D20 1420FFF3 */  bnez       $at, .L80087CF0
    /* 88924 80087D24 AFAF0024 */   sw        $t7, 0x24($sp)
  .L80087D28:
    /* 88928 80087D28 8E180098 */  lw         $t8, 0x98($s0)
    /* 8892C 80087D2C 8FB90028 */  lw         $t9, 0x28($sp)
    /* 88930 80087D30 AF380120 */  sw         $t8, 0x120($t9)
    /* 88934 80087D34 8FA90028 */  lw         $t1, 0x28($sp)
    /* 88938 80087D38 8E08009C */  lw         $t0, 0x9C($s0)
    /* 8893C 80087D3C AD28011C */  sw         $t0, 0x11C($t1)
    /* 88940 80087D40 8FAC0028 */  lw         $t4, 0x28($sp)
    /* 88944 80087D44 8E0A00A0 */  lw         $t2, 0xA0($s0)
    /* 88948 80087D48 10000003 */  b          .L80087D58
    /* 8894C 80087D4C AD8A0118 */   sw        $t2, 0x118($t4)
  .L80087D50:
    /* 88950 80087D50 1000000B */  b          .L80087D80
    /* 88954 80087D54 2402FFFE */   addiu     $v0, $zero, -0x2
  .L80087D58:
    /* 88958 80087D58 8E0D000C */  lw         $t5, 0xC($s0)
    /* 8895C 80087D5C 27A4002C */  addiu      $a0, $sp, 0x2C
    /* 88960 80087D60 24050010 */  addiu      $a1, $zero, 0x10
    /* 88964 80087D64 AFAD0038 */  sw         $t5, 0x38($sp)
    /* 88968 80087D68 920B0004 */  lbu        $t3, 0x4($s0)
    /* 8896C 80087D6C A7A00032 */  sh         $zero, 0x32($sp)
    /* 88970 80087D70 24060001 */  addiu      $a2, $zero, 0x1
    /* 88974 80087D74 0C0223FE */  jal        __rmonSendReply
    /* 88978 80087D78 A3AB0030 */   sb        $t3, 0x30($sp)
    /* 8897C 80087D7C 00001025 */  or         $v0, $zero, $zero
  .L80087D80:
    /* 88980 80087D80 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 88984 80087D84 8FB00014 */  lw         $s0, 0x14($sp)
    /* 88988 80087D88 8FB10018 */  lw         $s1, 0x18($sp)
    /* 8898C 80087D8C 03E00008 */  jr         $ra
    /* 88990 80087D90 27BD0040 */   addiu     $sp, $sp, 0x40
endlabel __rmonSetGRegisters

/* libultra: debugger request, read the float registers. */
glabel __rmonGetFRegisters
    /* 88994 80087D94 27BDFF38 */  addiu      $sp, $sp, -0xC8
    /* 88998 80087D98 AFA400C8 */  sw         $a0, 0xC8($sp)
    /* 8899C 80087D9C 8FAE00C8 */  lw         $t6, 0xC8($sp)
    /* 889A0 80087DA0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 889A4 80087DA4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 889A8 80087DA8 91CF0009 */  lbu        $t7, 0x9($t6)
    /* 889AC 80087DAC 01C08025 */  or         $s0, $t6, $zero
    /* 889B0 80087DB0 11E00003 */  beqz       $t7, .L80087DC0
    /* 889B4 80087DB4 00000000 */   nop
    /* 889B8 80087DB8 1000001F */  b          .L80087E38
    /* 889BC 80087DBC 2402FFFE */   addiu     $v0, $zero, -0x2
  .L80087DC0:
    /* 889C0 80087DC0 44802000 */  mtc1       $zero, $f4
    /* 889C4 80087DC4 00000000 */  nop
    /* 889C8 80087DC8 E7A40020 */  swc1       $f4, 0x20($sp)
    /* 889CC 80087DCC 0C021B3F */  jal        __rmonGetTCB
    /* 889D0 80087DD0 8E04000C */   lw        $a0, 0xC($s0)
    /* 889D4 80087DD4 AFA20024 */  sw         $v0, 0x24($sp)
    /* 889D8 80087DD8 8FB80024 */  lw         $t8, 0x24($sp)
    /* 889DC 80087DDC 17000003 */  bnez       $t8, .L80087DEC
    /* 889E0 80087DE0 00000000 */   nop
    /* 889E4 80087DE4 10000014 */  b          .L80087E38
    /* 889E8 80087DE8 2402FFFE */   addiu     $v0, $zero, -0x2
  .L80087DEC:
    /* 889EC 80087DEC 8FA50024 */  lw         $a1, 0x24($sp)
    /* 889F0 80087DF0 27A40028 */  addiu      $a0, $sp, 0x28
    /* 889F4 80087DF4 24840010 */  addiu      $a0, $a0, 0x10
    /* 889F8 80087DF8 24060020 */  addiu      $a2, $zero, 0x20
    /* 889FC 80087DFC 0C021910 */  jal        __rmonMemcpy
    /* 88A00 80087E00 24A50130 */   addiu     $a1, $a1, 0x130
    /* 88A04 80087E04 8FB90024 */  lw         $t9, 0x24($sp)
    /* 88A08 80087E08 27A40028 */  addiu      $a0, $sp, 0x28
    /* 88A0C 80087E0C 24050098 */  addiu      $a1, $zero, 0x98
    /* 88A10 80087E10 8F28012C */  lw         $t0, 0x12C($t9)
    /* 88A14 80087E14 24060001 */  addiu      $a2, $zero, 0x1
    /* 88A18 80087E18 AFA800B8 */  sw         $t0, 0xB8($sp)
    /* 88A1C 80087E1C 92090004 */  lbu        $t1, 0x4($s0)
    /* 88A20 80087E20 A7A0002E */  sh         $zero, 0x2E($sp)
    /* 88A24 80087E24 A3A9002C */  sb         $t1, 0x2C($sp)
    /* 88A28 80087E28 8E0A000C */  lw         $t2, 0xC($s0)
    /* 88A2C 80087E2C 0C0223FE */  jal        __rmonSendReply
    /* 88A30 80087E30 AFAA0034 */   sw        $t2, 0x34($sp)
    /* 88A34 80087E34 00001025 */  or         $v0, $zero, $zero
  .L80087E38:
    /* 88A38 80087E38 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 88A3C 80087E3C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 88A40 80087E40 27BD00C8 */  addiu      $sp, $sp, 0xC8
    /* 88A44 80087E44 03E00008 */  jr         $ra
    /* 88A48 80087E48 00000000 */   nop
endlabel __rmonGetFRegisters

/* libultra: debugger request, write the float registers. */
glabel __rmonSetFRegisters
    /* 88A4C 80087E4C 27BDFFC0 */  addiu      $sp, $sp, -0x40
    /* 88A50 80087E50 AFA40040 */  sw         $a0, 0x40($sp)
    /* 88A54 80087E54 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 88A58 80087E58 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 88A5C 80087E5C AFB00018 */  sw         $s0, 0x18($sp)
    /* 88A60 80087E60 91CF0009 */  lbu        $t7, 0x9($t6)
    /* 88A64 80087E64 01C08025 */  or         $s0, $t6, $zero
    /* 88A68 80087E68 11E00003 */  beqz       $t7, .L80087E78
    /* 88A6C 80087E6C 00000000 */   nop
    /* 88A70 80087E70 1000001E */  b          .L80087EEC
    /* 88A74 80087E74 2402FFFE */   addiu     $v0, $zero, -0x2
  .L80087E78:
    /* 88A78 80087E78 44802000 */  mtc1       $zero, $f4
    /* 88A7C 80087E7C 00000000 */  nop
    /* 88A80 80087E80 E7A40024 */  swc1       $f4, 0x24($sp)
    /* 88A84 80087E84 0C021B3F */  jal        __rmonGetTCB
    /* 88A88 80087E88 8E04000C */   lw        $a0, 0xC($s0)
    /* 88A8C 80087E8C AFA20028 */  sw         $v0, 0x28($sp)
    /* 88A90 80087E90 8FB80028 */  lw         $t8, 0x28($sp)
    /* 88A94 80087E94 17000003 */  bnez       $t8, .L80087EA4
    /* 88A98 80087E98 00000000 */   nop
    /* 88A9C 80087E9C 10000013 */  b          .L80087EEC
    /* 88AA0 80087EA0 2402FFFE */   addiu     $v0, $zero, -0x2
  .L80087EA4:
    /* 88AA4 80087EA4 8FA40028 */  lw         $a0, 0x28($sp)
    /* 88AA8 80087EA8 26050010 */  addiu      $a1, $s0, 0x10
    /* 88AAC 80087EAC 24060020 */  addiu      $a2, $zero, 0x20
    /* 88AB0 80087EB0 0C021910 */  jal        __rmonMemcpy
    /* 88AB4 80087EB4 24840130 */   addiu     $a0, $a0, 0x130
    /* 88AB8 80087EB8 8E190090 */  lw         $t9, 0x90($s0)
    /* 88ABC 80087EBC 8FA80028 */  lw         $t0, 0x28($sp)
    /* 88AC0 80087EC0 27A4002C */  addiu      $a0, $sp, 0x2C
    /* 88AC4 80087EC4 24050010 */  addiu      $a1, $zero, 0x10
    /* 88AC8 80087EC8 AD19012C */  sw         $t9, 0x12C($t0)
    /* 88ACC 80087ECC 8E09000C */  lw         $t1, 0xC($s0)
    /* 88AD0 80087ED0 24060001 */  addiu      $a2, $zero, 0x1
    /* 88AD4 80087ED4 AFA90038 */  sw         $t1, 0x38($sp)
    /* 88AD8 80087ED8 920A0004 */  lbu        $t2, 0x4($s0)
    /* 88ADC 80087EDC A7A00032 */  sh         $zero, 0x32($sp)
    /* 88AE0 80087EE0 0C0223FE */  jal        __rmonSendReply
    /* 88AE4 80087EE4 A3AA0030 */   sb        $t2, 0x30($sp)
    /* 88AE8 80087EE8 00001025 */  or         $v0, $zero, $zero
  .L80087EEC:
    /* 88AEC 80087EEC 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 88AF0 80087EF0 8FB00018 */  lw         $s0, 0x18($sp)
    /* 88AF4 80087EF4 27BD0040 */  addiu      $sp, $sp, 0x40
    /* 88AF8 80087EF8 03E00008 */  jr         $ra
    /* 88AFC 80087EFC 00000000 */   nop
endlabel __rmonSetFRegisters

/* libultra: reads one register of the RSP. */
glabel __rmonGetRspRegister
    /* 88B00 80087F00 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 88B04 80087F04 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 88B08 80087F08 0C0225AC */  jal        __rmonRCPrunning
    /* 88B0C 80087F0C AFA40020 */   sw        $a0, 0x20($sp)
    /* 88B10 80087F10 10400003 */  beqz       $v0, .L80087F20
    /* 88B14 80087F14 00000000 */   nop
    /* 88B18 80087F18 1000000E */  b          .L80087F54
    /* 88B1C 80087F1C 00001025 */   or        $v0, $zero, $zero
  .L80087F20:
    /* 88B20 80087F20 0C021E66 */  jal        __rmonSaveRspState
    /* 88B24 80087F24 00002025 */   or        $a0, $zero, $zero
    /* 88B28 80087F28 2404002B */  addiu      $a0, $zero, 0x2B
    /* 88B2C 80087F2C 0C021E20 */  jal        __rmonRspMoveWord
    /* 88B30 80087F30 8FA50020 */   lw        $a1, 0x20($sp)
    /* 88B34 80087F34 0C0225C6 */  jal        __rmonStepRCP
    /* 88B38 80087F38 00000000 */   nop
    /* 88B3C 80087F3C 0C0218EE */  jal        __rmonReadWordAt
    /* 88B40 80087F40 3C040400 */   lui       $a0, (0x4000000 >> 16)
    /* 88B44 80087F44 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 88B48 80087F48 0C021E90 */  jal        __rmonRestoreRspState
    /* 88B4C 80087F4C 00002025 */   or        $a0, $zero, $zero
    /* 88B50 80087F50 8FA2001C */  lw         $v0, 0x1C($sp)
  .L80087F54:
    /* 88B54 80087F54 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 88B58 80087F58 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 88B5C 80087F5C 03E00008 */  jr         $ra
    /* 88B60 80087F60 00000000 */   nop
endlabel __rmonGetRspRegister

/* libultra: debugger request, read the RSP registers. */
glabel __rmonGetSRegs
    /* 88B64 80087F64 27BDFF28 */  addiu      $sp, $sp, -0xD8
    /* 88B68 80087F68 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 88B6C 80087F6C AFA400D8 */  sw         $a0, 0xD8($sp)
    /* 88B70 80087F70 AFB00014 */  sw         $s0, 0x14($sp)
    /* 88B74 80087F74 AFB10018 */  sw         $s1, 0x18($sp)
    /* 88B78 80087F78 0C0225AC */  jal        __rmonRCPrunning
    /* 88B7C 80087F7C 8FB000D8 */   lw        $s0, 0xD8($sp)
    /* 88B80 80087F80 10400003 */  beqz       $v0, .L80087F90
    /* 88B84 80087F84 00000000 */   nop
    /* 88B88 80087F88 10000049 */  b          .L800880B0
    /* 88B8C 80087F8C 2402FFFC */   addiu     $v0, $zero, -0x4
  .L80087F90:
    /* 88B90 80087F90 8E0E000C */  lw         $t6, 0xC($s0)
    /* 88B94 80087F94 00002025 */  or         $a0, $zero, $zero
    /* 88B98 80087F98 AFAE0030 */  sw         $t6, 0x30($sp)
    /* 88B9C 80087F9C 920F0004 */  lbu        $t7, 0x4($s0)
    /* 88BA0 80087FA0 A7A0002A */  sh         $zero, 0x2A($sp)
    /* 88BA4 80087FA4 0C021E66 */  jal        __rmonSaveRspState
    /* 88BA8 80087FA8 A3AF0028 */   sb        $t7, 0x28($sp)
    /* 88BAC 80087FAC 00008825 */  or         $s1, $zero, $zero
    /* 88BB0 80087FB0 2A210020 */  slti       $at, $s1, 0x20
    /* 88BB4 80087FB4 1020000E */  beqz       $at, .L80087FF0
    /* 88BB8 80087FB8 00000000 */   nop
  .L80087FBC:
    /* 88BBC 80087FBC 2404002B */  addiu      $a0, $zero, 0x2B
    /* 88BC0 80087FC0 0C021E20 */  jal        __rmonRspMoveWord
    /* 88BC4 80087FC4 02202825 */   or        $a1, $s1, $zero
    /* 88BC8 80087FC8 0C0225C6 */  jal        __rmonStepRCP
    /* 88BCC 80087FCC 00000000 */   nop
    /* 88BD0 80087FD0 0C0218EE */  jal        __rmonReadWordAt
    /* 88BD4 80087FD4 3C040400 */   lui       $a0, (0x4000000 >> 16)
    /* 88BD8 80087FD8 0011C080 */  sll        $t8, $s1, 2
    /* 88BDC 80087FDC 26310001 */  addiu      $s1, $s1, 0x1
    /* 88BE0 80087FE0 2A210020 */  slti       $at, $s1, 0x20
    /* 88BE4 80087FE4 03B8C821 */  addu       $t9, $sp, $t8
    /* 88BE8 80087FE8 1420FFF4 */  bnez       $at, .L80087FBC
    /* 88BEC 80087FEC AF220034 */   sw        $v0, 0x34($t9)
  .L80087FF0:
    /* 88BF0 80087FF0 0C021E90 */  jal        __rmonRestoreRspState
    /* 88BF4 80087FF4 00002025 */   or        $a0, $zero, $zero
    /* 88BF8 80087FF8 3C040404 */  lui        $a0, (0x4040004 >> 16)
    /* 88BFC 80087FFC 0C0218EE */  jal        __rmonReadWordAt
    /* 88C00 80088000 34840004 */   ori       $a0, $a0, (0x4040004 & 0xFFFF)
    /* 88C04 80088004 27A80024 */  addiu      $t0, $sp, 0x24
    /* 88C08 80088008 AD020090 */  sw         $v0, 0x90($t0)
    /* 88C0C 8008800C 0C0218EE */  jal        __rmonReadWordAt
    /* 88C10 80088010 3C040404 */   lui       $a0, (0x4040000 >> 16)
    /* 88C14 80088014 27A90024 */  addiu      $t1, $sp, 0x24
    /* 88C18 80088018 3C040404 */  lui        $a0, (0x4040008 >> 16)
    /* 88C1C 8008801C AD220094 */  sw         $v0, 0x94($t1)
    /* 88C20 80088020 0C0218EE */  jal        __rmonReadWordAt
    /* 88C24 80088024 34840008 */   ori       $a0, $a0, (0x4040008 & 0xFFFF)
    /* 88C28 80088028 27AA0024 */  addiu      $t2, $sp, 0x24
    /* 88C2C 8008802C AD420098 */  sw         $v0, 0x98($t2)
    /* 88C30 80088030 0C0218EE */  jal        __rmonReadWordAt
    /* 88C34 80088034 3C040408 */   lui       $a0, (0x4080000 >> 16)
    /* 88C38 80088038 3C010400 */  lui        $at, (0x4001000 >> 16)
    /* 88C3C 8008803C 34211000 */  ori        $at, $at, (0x4001000 & 0xFFFF)
    /* 88C40 80088040 00415821 */  addu       $t3, $v0, $at
    /* 88C44 80088044 27AC0024 */  addiu      $t4, $sp, 0x24
    /* 88C48 80088048 3C040404 */  lui        $a0, (0x404000C >> 16)
    /* 88C4C 8008804C AD8B009C */  sw         $t3, 0x9C($t4)
    /* 88C50 80088050 0C0218EE */  jal        __rmonReadWordAt
    /* 88C54 80088054 3484000C */   ori       $a0, $a0, (0x404000C & 0xFFFF)
    /* 88C58 80088058 27AD0024 */  addiu      $t5, $sp, 0x24
    /* 88C5C 8008805C 3C040404 */  lui        $a0, (0x4040010 >> 16)
    /* 88C60 80088060 ADA200A0 */  sw         $v0, 0xA0($t5)
    /* 88C64 80088064 0C0218EE */  jal        __rmonReadWordAt
    /* 88C68 80088068 34840010 */   ori       $a0, $a0, (0x4040010 & 0xFFFF)
    /* 88C6C 8008806C 27AE0024 */  addiu      $t6, $sp, 0x24
    /* 88C70 80088070 3C040404 */  lui        $a0, (0x4040014 >> 16)
    /* 88C74 80088074 ADC200A4 */  sw         $v0, 0xA4($t6)
    /* 88C78 80088078 0C0218EE */  jal        __rmonReadWordAt
    /* 88C7C 8008807C 34840014 */   ori       $a0, $a0, (0x4040014 & 0xFFFF)
    /* 88C80 80088080 27AF0024 */  addiu      $t7, $sp, 0x24
    /* 88C84 80088084 3C040404 */  lui        $a0, (0x4040018 >> 16)
    /* 88C88 80088088 ADE200A8 */  sw         $v0, 0xA8($t7)
    /* 88C8C 8008808C 0C0218EE */  jal        __rmonReadWordAt
    /* 88C90 80088090 34840018 */   ori       $a0, $a0, (0x4040018 & 0xFFFF)
    /* 88C94 80088094 27B80024 */  addiu      $t8, $sp, 0x24
    /* 88C98 80088098 AF0200AC */  sw         $v0, 0xAC($t8)
    /* 88C9C 8008809C 27A40024 */  addiu      $a0, $sp, 0x24
    /* 88CA0 800880A0 240500B0 */  addiu      $a1, $zero, 0xB0
    /* 88CA4 800880A4 0C0223FE */  jal        __rmonSendReply
    /* 88CA8 800880A8 24060001 */   addiu     $a2, $zero, 0x1
    /* 88CAC 800880AC 00001025 */  or         $v0, $zero, $zero
  .L800880B0:
    /* 88CB0 800880B0 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 88CB4 800880B4 8FB00014 */  lw         $s0, 0x14($sp)
    /* 88CB8 800880B8 8FB10018 */  lw         $s1, 0x18($sp)
    /* 88CBC 800880BC 03E00008 */  jr         $ra
    /* 88CC0 800880C0 27BD00D8 */   addiu     $sp, $sp, 0xD8
endlabel __rmonGetSRegs

/* libultra: debugger request, write the RSP registers. */
glabel __rmonSetSRegs
    /* 88CC4 800880C4 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 88CC8 800880C8 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 88CCC 800880CC AFA40038 */  sw         $a0, 0x38($sp)
    /* 88CD0 800880D0 AFB00014 */  sw         $s0, 0x14($sp)
    /* 88CD4 800880D4 AFB10018 */  sw         $s1, 0x18($sp)
    /* 88CD8 800880D8 0C0225AC */  jal        __rmonRCPrunning
    /* 88CDC 800880DC 8FB00038 */   lw        $s0, 0x38($sp)
    /* 88CE0 800880E0 10400003 */  beqz       $v0, .L800880F0
    /* 88CE4 800880E4 00000000 */   nop
    /* 88CE8 800880E8 10000035 */  b          .L800881C0
    /* 88CEC 800880EC 2402FFFC */   addiu     $v0, $zero, -0x4
  .L800880F0:
    /* 88CF0 800880F0 0C021E66 */  jal        __rmonSaveRspState
    /* 88CF4 800880F4 00002025 */   or        $a0, $zero, $zero
    /* 88CF8 800880F8 00008825 */  or         $s1, $zero, $zero
    /* 88CFC 800880FC 2A210020 */  slti       $at, $s1, 0x20
    /* 88D00 80088100 1020000F */  beqz       $at, .L80088140
    /* 88D04 80088104 00000000 */   nop
  .L80088108:
    /* 88D08 80088108 00117080 */  sll        $t6, $s1, 2
    /* 88D0C 8008810C 020E7821 */  addu       $t7, $s0, $t6
    /* 88D10 80088110 8DE50010 */  lw         $a1, 0x10($t7)
    /* 88D14 80088114 0C0218DC */  jal        __rmonWriteWordTo
    /* 88D18 80088118 3C040400 */   lui       $a0, (0x4000000 >> 16)
    /* 88D1C 8008811C 24040023 */  addiu      $a0, $zero, 0x23
    /* 88D20 80088120 0C021E20 */  jal        __rmonRspMoveWord
    /* 88D24 80088124 02202825 */   or        $a1, $s1, $zero
    /* 88D28 80088128 0C0225C6 */  jal        __rmonStepRCP
    /* 88D2C 8008812C 00000000 */   nop
    /* 88D30 80088130 26310001 */  addiu      $s1, $s1, 0x1
    /* 88D34 80088134 2A210020 */  slti       $at, $s1, 0x20
    /* 88D38 80088138 1420FFF3 */  bnez       $at, .L80088108
    /* 88D3C 8008813C 00000000 */   nop
  .L80088140:
    /* 88D40 80088140 0C021E90 */  jal        __rmonRestoreRspState
    /* 88D44 80088144 00002025 */   or        $a0, $zero, $zero
    /* 88D48 80088148 3C040404 */  lui        $a0, (0x4040004 >> 16)
    /* 88D4C 8008814C 34840004 */  ori        $a0, $a0, (0x4040004 & 0xFFFF)
    /* 88D50 80088150 0C0218DC */  jal        __rmonWriteWordTo
    /* 88D54 80088154 8E050090 */   lw        $a1, 0x90($s0)
    /* 88D58 80088158 3C040404 */  lui        $a0, (0x4040000 >> 16)
    /* 88D5C 8008815C 0C0218DC */  jal        __rmonWriteWordTo
    /* 88D60 80088160 8E050094 */   lw        $a1, 0x94($s0)
    /* 88D64 80088164 8E05009C */  lw         $a1, 0x9C($s0)
    /* 88D68 80088168 3C040408 */  lui        $a0, (0x4080000 >> 16)
    /* 88D6C 8008816C 30B80FFF */  andi       $t8, $a1, 0xFFF
    /* 88D70 80088170 0C0218DC */  jal        __rmonWriteWordTo
    /* 88D74 80088174 03002825 */   or        $a1, $t8, $zero
    /* 88D78 80088178 3C040404 */  lui        $a0, (0x404000C >> 16)
    /* 88D7C 8008817C 3484000C */  ori        $a0, $a0, (0x404000C & 0xFFFF)
    /* 88D80 80088180 0C0218DC */  jal        __rmonWriteWordTo
    /* 88D84 80088184 8E0500A0 */   lw        $a1, 0xA0($s0)
    /* 88D88 80088188 3C040404 */  lui        $a0, (0x4040010 >> 16)
    /* 88D8C 8008818C 34840010 */  ori        $a0, $a0, (0x4040010 & 0xFFFF)
    /* 88D90 80088190 0C0218DC */  jal        __rmonWriteWordTo
    /* 88D94 80088194 8E0500A4 */   lw        $a1, 0xA4($s0)
    /* 88D98 80088198 8E19000C */  lw         $t9, 0xC($s0)
    /* 88D9C 8008819C 27A40024 */  addiu      $a0, $sp, 0x24
    /* 88DA0 800881A0 24050010 */  addiu      $a1, $zero, 0x10
    /* 88DA4 800881A4 AFB90030 */  sw         $t9, 0x30($sp)
    /* 88DA8 800881A8 92080004 */  lbu        $t0, 0x4($s0)
    /* 88DAC 800881AC A7A0002A */  sh         $zero, 0x2A($sp)
    /* 88DB0 800881B0 24060001 */  addiu      $a2, $zero, 0x1
    /* 88DB4 800881B4 0C0223FE */  jal        __rmonSendReply
    /* 88DB8 800881B8 A3A80028 */   sb        $t0, 0x28($sp)
    /* 88DBC 800881BC 00001025 */  or         $v0, $zero, $zero
  .L800881C0:
    /* 88DC0 800881C0 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 88DC4 800881C4 8FB00014 */  lw         $s0, 0x14($sp)
    /* 88DC8 800881C8 8FB10018 */  lw         $s1, 0x18($sp)
    /* 88DCC 800881CC 03E00008 */  jr         $ra
    /* 88DD0 800881D0 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel __rmonSetSRegs

/* libultra: debugger request, read the RSP vector registers. */
glabel __rmonGetVRegs
    /* 88DD4 800881D4 27BDFDB0 */  addiu      $sp, $sp, -0x250
    /* 88DD8 800881D8 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 88DDC 800881DC AFA40250 */  sw         $a0, 0x250($sp)
    /* 88DE0 800881E0 AFB00018 */  sw         $s0, 0x18($sp)
    /* 88DE4 800881E4 AFB20020 */  sw         $s2, 0x20($sp)
    /* 88DE8 800881E8 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 88DEC 800881EC 0C0225AC */  jal        __rmonRCPrunning
    /* 88DF0 800881F0 8FB00250 */   lw        $s0, 0x250($sp)
    /* 88DF4 800881F4 10400003 */  beqz       $v0, .L80088204
    /* 88DF8 800881F8 00000000 */   nop
    /* 88DFC 800881FC 10000035 */  b          .L800882D4
    /* 88E00 80088200 2402FFFC */   addiu     $v0, $zero, -0x4
  .L80088204:
    /* 88E04 80088204 8E0E000C */  lw         $t6, 0xC($s0)
    /* 88E08 80088208 24180210 */  addiu      $t8, $zero, 0x210
    /* 88E0C 8008820C 24190210 */  addiu      $t9, $zero, 0x210
    /* 88E10 80088210 AFAE003C */  sw         $t6, 0x3C($sp)
    /* 88E14 80088214 920F0004 */  lbu        $t7, 0x4($s0)
    /* 88E18 80088218 27A80244 */  addiu      $t0, $sp, 0x244
    /* 88E1C 8008821C A7A00036 */  sh         $zero, 0x36($sp)
    /* 88E20 80088220 AFB80030 */  sw         $t8, 0x30($sp)
    /* 88E24 80088224 AFB90244 */  sw         $t9, 0x244($sp)
    /* 88E28 80088228 AFA8024C */  sw         $t0, 0x24C($sp)
    /* 88E2C 8008822C AFA00248 */  sw         $zero, 0x248($sp)
    /* 88E30 80088230 A3AF0034 */  sb         $t7, 0x34($sp)
  .L80088234:
    /* 88E34 80088234 8FAA0248 */  lw         $t2, 0x248($sp)
    /* 88E38 80088238 8FA9024C */  lw         $t1, 0x24C($sp)
    /* 88E3C 8008823C 240B0004 */  addiu      $t3, $zero, 0x4
    /* 88E40 80088240 24060008 */  addiu      $a2, $zero, 0x8
    /* 88E44 80088244 016A2823 */  subu       $a1, $t3, $t2
    /* 88E48 80088248 0C0209B0 */  jal        __osRdbSend
    /* 88E4C 8008824C 012A2021 */   addu      $a0, $t1, $t2
    /* 88E50 80088250 8FAC0248 */  lw         $t4, 0x248($sp)
    /* 88E54 80088254 00409025 */  or         $s2, $v0, $zero
    /* 88E58 80088258 01926821 */  addu       $t5, $t4, $s2
    /* 88E5C 8008825C AFAD0248 */  sw         $t5, 0x248($sp)
    /* 88E60 80088260 8FAE0248 */  lw         $t6, 0x248($sp)
    /* 88E64 80088264 29C10004 */  slti       $at, $t6, 0x4
    /* 88E68 80088268 1420FFF2 */  bnez       $at, .L80088234
    /* 88E6C 8008826C 00000000 */   nop
    /* 88E70 80088270 27A40030 */  addiu      $a0, $sp, 0x30
    /* 88E74 80088274 24050010 */  addiu      $a1, $zero, 0x10
    /* 88E78 80088278 0C0223D8 */  jal        __rmonSendHeaderData
    /* 88E7C 8008827C 24060001 */   addiu     $a2, $zero, 0x1
    /* 88E80 80088280 0C021E66 */  jal        __rmonSaveRspState
    /* 88E84 80088284 24040001 */   addiu     $a0, $zero, 0x1
    /* 88E88 80088288 00008825 */  or         $s1, $zero, $zero
    /* 88E8C 8008828C 2A210020 */  slti       $at, $s1, 0x20
    /* 88E90 80088290 1020000D */  beqz       $at, .L800882C8
    /* 88E94 80088294 00000000 */   nop
  .L80088298:
    /* 88E98 80088298 2404003A */  addiu      $a0, $zero, 0x3A
    /* 88E9C 8008829C 0C021E41 */  jal        __rmonRspMoveQuad
    /* 88EA0 800882A0 02202825 */   or        $a1, $s1, $zero
    /* 88EA4 800882A4 0C0225C6 */  jal        __rmonStepRCP
    /* 88EA8 800882A8 00000000 */   nop
    /* 88EAC 800882AC 3C040400 */  lui        $a0, (0x4000000 >> 16)
    /* 88EB0 800882B0 0C022428 */  jal        __rmonSendData
    /* 88EB4 800882B4 24050010 */   addiu     $a1, $zero, 0x10
    /* 88EB8 800882B8 26310001 */  addiu      $s1, $s1, 0x1
    /* 88EBC 800882BC 2A210020 */  slti       $at, $s1, 0x20
    /* 88EC0 800882C0 1420FFF5 */  bnez       $at, .L80088298
    /* 88EC4 800882C4 00000000 */   nop
  .L800882C8:
    /* 88EC8 800882C8 0C021E90 */  jal        __rmonRestoreRspState
    /* 88ECC 800882CC 24040001 */   addiu     $a0, $zero, 0x1
    /* 88ED0 800882D0 00001025 */  or         $v0, $zero, $zero
  .L800882D4:
    /* 88ED4 800882D4 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 88ED8 800882D8 8FB00018 */  lw         $s0, 0x18($sp)
    /* 88EDC 800882DC 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 88EE0 800882E0 8FB20020 */  lw         $s2, 0x20($sp)
    /* 88EE4 800882E4 03E00008 */  jr         $ra
    /* 88EE8 800882E8 27BD0250 */   addiu     $sp, $sp, 0x250
endlabel __rmonGetVRegs

/* libultra: debugger request, write the RSP vector registers. */
glabel __rmonSetVRegs
    /* 88EEC 800882EC 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 88EF0 800882F0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 88EF4 800882F4 AFA40038 */  sw         $a0, 0x38($sp)
    /* 88EF8 800882F8 AFB00014 */  sw         $s0, 0x14($sp)
    /* 88EFC 800882FC AFB10018 */  sw         $s1, 0x18($sp)
    /* 88F00 80088300 0C0225AC */  jal        __rmonRCPrunning
    /* 88F04 80088304 8FB00038 */   lw        $s0, 0x38($sp)
    /* 88F08 80088308 10400003 */  beqz       $v0, .L80088318
    /* 88F0C 8008830C 00000000 */   nop
    /* 88F10 80088310 10000022 */  b          .L8008839C
    /* 88F14 80088314 2402FFFC */   addiu     $v0, $zero, -0x4
  .L80088318:
    /* 88F18 80088318 0C021E66 */  jal        __rmonSaveRspState
    /* 88F1C 8008831C 24040001 */   addiu     $a0, $zero, 0x1
    /* 88F20 80088320 00008825 */  or         $s1, $zero, $zero
    /* 88F24 80088324 2A210020 */  slti       $at, $s1, 0x20
    /* 88F28 80088328 10200010 */  beqz       $at, .L8008836C
    /* 88F2C 8008832C 00000000 */   nop
  .L80088330:
    /* 88F30 80088330 00117080 */  sll        $t6, $s1, 2
    /* 88F34 80088334 020E2821 */  addu       $a1, $s0, $t6
    /* 88F38 80088338 24A50010 */  addiu      $a1, $a1, 0x10
    /* 88F3C 8008833C 3C040400 */  lui        $a0, (0x4000000 >> 16)
    /* 88F40 80088340 0C021910 */  jal        __rmonMemcpy
    /* 88F44 80088344 24060004 */   addiu     $a2, $zero, 0x4
    /* 88F48 80088348 24040032 */  addiu      $a0, $zero, 0x32
    /* 88F4C 8008834C 0C021E41 */  jal        __rmonRspMoveQuad
    /* 88F50 80088350 02202825 */   or        $a1, $s1, $zero
    /* 88F54 80088354 0C0225C6 */  jal        __rmonStepRCP
    /* 88F58 80088358 00000000 */   nop
    /* 88F5C 8008835C 26310001 */  addiu      $s1, $s1, 0x1
    /* 88F60 80088360 2A210020 */  slti       $at, $s1, 0x20
    /* 88F64 80088364 1420FFF2 */  bnez       $at, .L80088330
    /* 88F68 80088368 00000000 */   nop
  .L8008836C:
    /* 88F6C 8008836C 0C021E90 */  jal        __rmonRestoreRspState
    /* 88F70 80088370 24040001 */   addiu     $a0, $zero, 0x1
    /* 88F74 80088374 8E0F000C */  lw         $t7, 0xC($s0)
    /* 88F78 80088378 27A40024 */  addiu      $a0, $sp, 0x24
    /* 88F7C 8008837C 24050010 */  addiu      $a1, $zero, 0x10
    /* 88F80 80088380 AFAF0030 */  sw         $t7, 0x30($sp)
    /* 88F84 80088384 92180004 */  lbu        $t8, 0x4($s0)
    /* 88F88 80088388 A7A0002A */  sh         $zero, 0x2A($sp)
    /* 88F8C 8008838C 24060001 */  addiu      $a2, $zero, 0x1
    /* 88F90 80088390 0C0223FE */  jal        __rmonSendReply
    /* 88F94 80088394 A3B80028 */   sb        $t8, 0x28($sp)
    /* 88F98 80088398 00001025 */  or         $v0, $zero, $zero
  .L8008839C:
    /* 88F9C 8008839C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 88FA0 800883A0 8FB00014 */  lw         $s0, 0x14($sp)
    /* 88FA4 800883A4 8FB10018 */  lw         $s1, 0x18($sp)
    /* 88FA8 800883A8 03E00008 */  jr         $ra
    /* 88FAC 800883AC 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel __rmonSetVRegs

/* libultra: value of a register of a thread or of the RSP. */
glabel __rmonGetRegisterValue
    /* 88FB0 800883B0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 88FB4 800883B4 AFA40020 */  sw         $a0, 0x20($sp)
    /* 88FB8 800883B8 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 88FBC 800883BC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 88FC0 800883C0 AFA50024 */  sw         $a1, 0x24($sp)
    /* 88FC4 800883C4 15C00025 */  bnez       $t6, .L8008845C
    /* 88FC8 800883C8 AFA60028 */   sw        $a2, 0x28($sp)
    /* 88FCC 800883CC 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 88FD0 800883D0 19E00006 */  blez       $t7, .L800883EC
    /* 88FD4 800883D4 29E1001A */   slti      $at, $t7, 0x1A
    /* 88FD8 800883D8 10200004 */  beqz       $at, .L800883EC
    /* 88FDC 800883DC 00000000 */   nop
    /* 88FE0 800883E0 25F8FFFF */  addiu      $t8, $t7, -0x1
    /* 88FE4 800883E4 1000000C */  b          .L80088418
    /* 88FE8 800883E8 AFB80028 */   sw        $t8, 0x28($sp)
  .L800883EC:
    /* 88FEC 800883EC 8FB90028 */  lw         $t9, 0x28($sp)
    /* 88FF0 800883F0 2B21001C */  slti       $at, $t9, 0x1C
    /* 88FF4 800883F4 14200006 */  bnez       $at, .L80088410
    /* 88FF8 800883F8 2B210020 */   slti      $at, $t9, 0x20
    /* 88FFC 800883FC 10200004 */  beqz       $at, .L80088410
    /* 89000 80088400 00000000 */   nop
    /* 89004 80088404 2728FFFD */  addiu      $t0, $t9, -0x3
    /* 89008 80088408 10000003 */  b          .L80088418
    /* 8900C 8008840C AFA80028 */   sw        $t0, 0x28($sp)
  .L80088410:
    /* 89010 80088410 10000014 */  b          .L80088464
    /* 89014 80088414 00001025 */   or        $v0, $zero, $zero
  .L80088418:
    /* 89018 80088418 0C021B3F */  jal        __rmonGetTCB
    /* 8901C 8008841C 8FA40024 */   lw        $a0, 0x24($sp)
    /* 89020 80088420 AFA20018 */  sw         $v0, 0x18($sp)
    /* 89024 80088424 8FA90018 */  lw         $t1, 0x18($sp)
    /* 89028 80088428 15200003 */  bnez       $t1, .L80088438
    /* 8902C 8008842C 00000000 */   nop
    /* 89030 80088430 1000000C */  b          .L80088464
    /* 89034 80088434 00001025 */   or        $v0, $zero, $zero
  .L80088438:
    /* 89038 80088438 8FAA0018 */  lw         $t2, 0x18($sp)
    /* 8903C 8008843C 8FAC0028 */  lw         $t4, 0x28($sp)
    /* 89040 80088440 254B0020 */  addiu      $t3, $t2, 0x20
    /* 89044 80088444 000C6880 */  sll        $t5, $t4, 2
    /* 89048 80088448 AFAB001C */  sw         $t3, 0x1C($sp)
    /* 8904C 8008844C 016D7021 */  addu       $t6, $t3, $t5
    /* 89050 80088450 AFAE001C */  sw         $t6, 0x1C($sp)
    /* 89054 80088454 10000003 */  b          .L80088464
    /* 89058 80088458 8DC20000 */   lw        $v0, 0x0($t6)
  .L8008845C:
    /* 8905C 8008845C 0C021FC0 */  jal        __rmonGetRspRegister
    /* 89060 80088460 8FA40028 */   lw        $a0, 0x28($sp)
  .L80088464:
    /* 89064 80088464 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 89068 80088468 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 8906C 8008846C 03E00008 */  jr         $ra
    /* 89070 80088470 00000000 */   nop
endlabel __rmonGetRegisterValue
    /* 89074 80088474 00000000 */  nop
    /* 89078 80088478 00000000 */  nop
    /* 8907C 8008847C 00000000 */  nop
