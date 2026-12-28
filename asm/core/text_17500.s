.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Set up the heaps. Its loop that should fill free RAM with -1 never runs, because it compares an address with a size. The layout depends on whether the 8 MB Expansion Pak is present. */
glabel mmInit
    /* 17500 80016900 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 17504 80016904 3C058000 */  lui        $a1, %hi(osMemSize)
    /* 17508 80016908 24A50318 */  addiu      $a1, $a1, %lo(osMemSize)
    /* 1750C 8001690C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 17510 80016910 8CA30000 */  lw         $v1, 0x0($a1)
    /* 17514 80016914 3C07800D */  lui        $a3, %hi(D_800D4370)
    /* 17518 80016918 24E74370 */  addiu      $a3, $a3, %lo(D_800D4370)
    /* 1751C 8001691C 00E3082B */  sltu       $at, $a3, $v1
    /* 17520 80016920 10200008 */  beqz       $at, .L80016944
    /* 17524 80016924 00E01025 */   or        $v0, $a3, $zero
    /* 17528 80016928 2404FFFF */  addiu      $a0, $zero, -0x1
    /* 1752C 8001692C AC440000 */  sw         $a0, 0x0($v0)
  .L80016930:
    /* 17530 80016930 8CA30000 */  lw         $v1, 0x0($a1)
    /* 17534 80016934 24420004 */  addiu      $v0, $v0, 0x4
    /* 17538 80016938 0043082B */  sltu       $at, $v0, $v1
    /* 1753C 8001693C 5420FFFC */  bnel       $at, $zero, .L80016930
    /* 17540 80016940 AC440000 */   sw        $a0, 0x0($v0)
  .L80016944:
    /* 17544 80016944 3C01800B */  lui        $at, %hi(D_800B0A70)
    /* 17548 80016948 A0200A70 */  sb         $zero, %lo(D_800B0A70)($at)
    /* 1754C 8001694C 3C010080 */  lui        $at, (0x800000 >> 16)
    /* 17550 80016950 10610009 */  beq        $v1, $at, .L80016978
    /* 17554 80016954 3C048042 */   lui       $a0, (0x8042C000 >> 16)
    /* 17558 80016958 3C0E802D */  lui        $t6, (0x802D4000 >> 16)
    /* 1755C 8001695C 35CE4000 */  ori        $t6, $t6, (0x802D4000 & 0xFFFF)
    /* 17560 80016960 01C72823 */  subu       $a1, $t6, $a3
    /* 17564 80016964 00E02025 */  or         $a0, $a3, $zero
    /* 17568 80016968 0C005A78 */  jal        mmInitPool
    /* 1756C 8001696C 240604B0 */   addiu     $a2, $zero, 0x4B0
    /* 17570 80016970 10000013 */  b          .L800169C0
    /* 17574 80016974 00000000 */   nop
  .L80016978:
    /* 17578 80016978 3C05003D */  lui        $a1, (0x3D4000 >> 16)
    /* 1757C 8001697C 34A54000 */  ori        $a1, $a1, (0x3D4000 & 0xFFFF)
    /* 17580 80016980 3484C000 */  ori        $a0, $a0, (0x8042C000 & 0xFFFF)
    /* 17584 80016984 24060190 */  addiu      $a2, $zero, 0x190
    /* 17588 80016988 0C005A78 */  jal        mmInitPool
    /* 1758C 8001698C AFA7001C */   sw        $a3, 0x1C($sp)
    /* 17590 80016990 3C048024 */  lui        $a0, (0x80245000 >> 16)
    /* 17594 80016994 3C05001E */  lui        $a1, (0x1E7000 >> 16)
    /* 17598 80016998 34A57000 */  ori        $a1, $a1, (0x1E7000 & 0xFFFF)
    /* 1759C 8001699C 34845000 */  ori        $a0, $a0, (0x80245000 & 0xFFFF)
    /* 175A0 800169A0 0C005A78 */  jal        mmInitPool
    /* 175A4 800169A4 24060320 */   addiu     $a2, $zero, 0x320
    /* 175A8 800169A8 8FA4001C */  lw         $a0, 0x1C($sp)
    /* 175AC 800169AC 3C0F8011 */  lui        $t7, (0x80119000 >> 16)
    /* 175B0 800169B0 35EF9000 */  ori        $t7, $t7, (0x80119000 & 0xFFFF)
    /* 175B4 800169B4 240604B0 */  addiu      $a2, $zero, 0x4B0
    /* 175B8 800169B8 0C005A78 */  jal        mmInitPool
    /* 175BC 800169BC 01E42823 */   subu      $a1, $t7, $a0
  .L800169C0:
    /* 175C0 800169C0 0C005C95 */  jal        mmFreeTimer
    /* 175C4 800169C4 24040002 */   addiu     $a0, $zero, 0x2
    /* 175C8 800169C8 3C01800B */  lui        $at, %hi(D_800B1798)
    /* 175CC 800169CC A4201798 */  sh         $zero, %lo(D_800B1798)($at)
    /* 175D0 800169D0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 175D4 800169D4 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 175D8 800169D8 03E00008 */  jr         $ra
    /* 175DC 800169DC 00000000 */   nop
endlabel mmInit

/* Sets up a heap with its slot table; DKR mempool_init. */
glabel mmInitPool
    /* 175E0 800169E0 3C0A800B */  lui        $t2, %hi(D_800B0A70)
    /* 175E4 800169E4 254A0A70 */  addiu      $t2, $t2, %lo(D_800B0A70)
    /* 175E8 800169E8 240B0014 */  addiu      $t3, $zero, 0x14
    /* 175EC 800169EC 91430000 */  lbu        $v1, 0x0($t2)
    /* 175F0 800169F0 3C18800B */  lui        $t8, %hi(D_800B09D0)
    /* 175F4 800169F4 271809D0 */  addiu      $t8, $t8, %lo(D_800B09D0)
    /* 175F8 800169F8 006B0019 */  multu      $v1, $t3
    /* 175FC 800169FC 246E0001 */  addiu      $t6, $v1, 0x1
    /* 17600 80016A00 A14E0000 */  sb         $t6, 0x0($t2)
    /* 17604 80016A04 00804025 */  or         $t0, $a0, $zero
    /* 17608 80016A08 00004825 */  or         $t1, $zero, $zero
    /* 1760C 80016A0C 00007812 */  mflo       $t7
    /* 17610 80016A10 01F83821 */  addu       $a3, $t7, $t8
    /* 17614 80016A14 ACE60000 */  sw         $a2, 0x0($a3)
    /* 17618 80016A18 ACE00004 */  sw         $zero, 0x4($a3)
    /* 1761C 80016A1C ACE40008 */  sw         $a0, 0x8($a3)
    /* 17620 80016A20 ACE5000C */  sw         $a1, 0xC($a3)
    /* 17624 80016A24 18C00008 */  blez       $a2, .L80016A48
    /* 17628 80016A28 ACE00010 */   sw        $zero, 0x10($a3)
    /* 1762C 80016A2C A509000E */  sh         $t1, 0xE($t0)
  .L80016A30:
    /* 17630 80016A30 8CF90000 */  lw         $t9, 0x0($a3)
    /* 17634 80016A34 25290001 */  addiu      $t1, $t1, 0x1
    /* 17638 80016A38 25080014 */  addiu      $t0, $t0, 0x14
    /* 1763C 80016A3C 0139082A */  slt        $at, $t1, $t9
    /* 17640 80016A40 5420FFFB */  bnel       $at, $zero, .L80016A30
    /* 17644 80016A44 A509000E */   sh        $t1, 0xE($t0)
  .L80016A48:
    /* 17648 80016A48 00CB0019 */  multu      $a2, $t3
    /* 1764C 80016A4C 8CE80008 */  lw         $t0, 0x8($a3)
    /* 17650 80016A50 2401FFF0 */  addiu      $at, $zero, -0x10
    /* 17654 80016A54 00001812 */  mflo       $v1
    /* 17658 80016A58 00832021 */  addu       $a0, $a0, $v1
    /* 1765C 80016A5C 308C000F */  andi       $t4, $a0, 0xF
    /* 17660 80016A60 11800005 */  beqz       $t4, .L80016A78
    /* 17664 80016A64 00A37823 */   subu      $t7, $a1, $v1
    /* 17668 80016A68 00816824 */  and        $t5, $a0, $at
    /* 1766C 80016A6C 25AE0010 */  addiu      $t6, $t5, 0x10
    /* 17670 80016A70 10000002 */  b          .L80016A7C
    /* 17674 80016A74 AD0E0000 */   sw        $t6, 0x0($t0)
  .L80016A78:
    /* 17678 80016A78 AD040000 */  sw         $a0, 0x0($t0)
  .L80016A7C:
    /* 1767C 80016A7C 2404FFFF */  addiu      $a0, $zero, -0x1
    /* 17680 80016A80 AD0F0004 */  sw         $t7, 0x4($t0)
    /* 17684 80016A84 A5000008 */  sh         $zero, 0x8($t0)
    /* 17688 80016A88 A504000A */  sh         $a0, 0xA($t0)
    /* 1768C 80016A8C A504000C */  sh         $a0, 0xC($t0)
    /* 17690 80016A90 8CF80004 */  lw         $t8, 0x4($a3)
    /* 17694 80016A94 8CE20008 */  lw         $v0, 0x8($a3)
    /* 17698 80016A98 27190001 */  addiu      $t9, $t8, 0x1
    /* 1769C 80016A9C ACF90004 */  sw         $t9, 0x4($a3)
    /* 176A0 80016AA0 03E00008 */  jr         $ra
    /* 176A4 80016AA4 00000000 */   nop
endlabel mmInitPool

/* mmAlloc(size, tag, name) */
glabel mmAlloc
    /* 176A8 80016AA8 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 176AC 80016AAC AFB00018 */  sw         $s0, 0x18($sp)
    /* 176B0 80016AB0 00808025 */  or         $s0, $a0, $zero
    /* 176B4 80016AB4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 176B8 80016AB8 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 176BC 80016ABC 00C03825 */  or         $a3, $a2, $zero
    /* 176C0 80016AC0 16000005 */  bnez       $s0, .L80016AD8
    /* 176C4 80016AC4 2A011194 */   slti      $at, $s0, 0x1194
    /* 176C8 80016AC8 0C018CA8 */  jal        getStackPointer
    /* 176CC 80016ACC 00000000 */   nop
    /* 176D0 80016AD0 10000033 */  b          .L80016BA0
    /* 176D4 80016AD4 00001025 */   or        $v0, $zero, $zero
  .L80016AD8:
    /* 176D8 80016AD8 10200004 */  beqz       $at, .L80016AEC
    /* 176DC 80016ADC 3C0E8000 */   lui       $t6, %hi(osMemSize)
    /* 176E0 80016AE0 8DCE0318 */  lw         $t6, %lo(osMemSize)($t6)
    /* 176E4 80016AE4 3C010080 */  lui        $at, (0x800000 >> 16)
    /* 176E8 80016AE8 11C10010 */  beq        $t6, $at, .L80016B2C
  .L80016AEC:
    /* 176EC 80016AEC 00002025 */   or        $a0, $zero, $zero
    /* 176F0 80016AF0 02002825 */  or         $a1, $s0, $zero
    /* 176F4 80016AF4 8FA6002C */  lw         $a2, 0x2C($sp)
    /* 176F8 80016AF8 0C005BB8 */  jal        mmAllocFromPool
    /* 176FC 80016AFC AFA70030 */   sw        $a3, 0x30($sp)
    /* 17700 80016B00 14400021 */  bnez       $v0, .L80016B88
    /* 17704 80016B04 00401825 */   or        $v1, $v0, $zero
    /* 17708 80016B08 0C018CA8 */  jal        getStackPointer
    /* 1770C 80016B0C 00000000 */   nop
    /* 17710 80016B10 24040001 */  addiu      $a0, $zero, 0x1
    /* 17714 80016B14 02002825 */  or         $a1, $s0, $zero
    /* 17718 80016B18 8FA6002C */  lw         $a2, 0x2C($sp)
    /* 1771C 80016B1C 0C005BB8 */  jal        mmAllocFromPool
    /* 17720 80016B20 8FA70030 */   lw        $a3, 0x30($sp)
    /* 17724 80016B24 10000018 */  b          .L80016B88
    /* 17728 80016B28 00401825 */   or        $v1, $v0, $zero
  .L80016B2C:
    /* 1772C 80016B2C 2A010400 */  slti       $at, $s0, 0x400
    /* 17730 80016B30 14200011 */  bnez       $at, .L80016B78
    /* 17734 80016B34 24040002 */   addiu     $a0, $zero, 0x2
    /* 17738 80016B38 24040001 */  addiu      $a0, $zero, 0x1
    /* 1773C 80016B3C 02002825 */  or         $a1, $s0, $zero
    /* 17740 80016B40 8FA6002C */  lw         $a2, 0x2C($sp)
    /* 17744 80016B44 0C005BB8 */  jal        mmAllocFromPool
    /* 17748 80016B48 AFA70030 */   sw        $a3, 0x30($sp)
    /* 1774C 80016B4C 1440000E */  bnez       $v0, .L80016B88
    /* 17750 80016B50 00401825 */   or        $v1, $v0, $zero
    /* 17754 80016B54 0C018CA8 */  jal        getStackPointer
    /* 17758 80016B58 00000000 */   nop
    /* 1775C 80016B5C 24040002 */  addiu      $a0, $zero, 0x2
    /* 17760 80016B60 02002825 */  or         $a1, $s0, $zero
    /* 17764 80016B64 8FA6002C */  lw         $a2, 0x2C($sp)
    /* 17768 80016B68 0C005BB8 */  jal        mmAllocFromPool
    /* 1776C 80016B6C 8FA70030 */   lw        $a3, 0x30($sp)
    /* 17770 80016B70 10000005 */  b          .L80016B88
    /* 17774 80016B74 00401825 */   or        $v1, $v0, $zero
  .L80016B78:
    /* 17778 80016B78 02002825 */  or         $a1, $s0, $zero
    /* 1777C 80016B7C 0C005BB8 */  jal        mmAllocFromPool
    /* 17780 80016B80 8FA6002C */   lw        $a2, 0x2C($sp)
    /* 17784 80016B84 00401825 */  or         $v1, $v0, $zero
  .L80016B88:
    /* 17788 80016B88 54400005 */  bnel       $v0, $zero, .L80016BA0
    /* 1778C 80016B8C 00601025 */   or        $v0, $v1, $zero
    /* 17790 80016B90 0C018CA8 */  jal        getStackPointer
    /* 17794 80016B94 AFA30024 */   sw        $v1, 0x24($sp)
    /* 17798 80016B98 8FA30024 */  lw         $v1, 0x24($sp)
    /* 1779C 80016B9C 00601025 */  or         $v0, $v1, $zero
  .L80016BA0:
    /* 177A0 80016BA0 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 177A4 80016BA4 8FB00018 */  lw         $s0, 0x18($sp)
    /* 177A8 80016BA8 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 177AC 80016BAC 03E00008 */  jr         $ra
    /* 177B0 80016BB0 00000000 */   nop
endlabel mmAlloc

/* Shrinks or grows a block in place if the next one is free, else moves it. */
glabel mmRealloc
    /* 177B4 80016BB4 27BDFF98 */  addiu      $sp, $sp, -0x68
    /* 177B8 80016BB8 AFB20030 */  sw         $s2, 0x30($sp)
    /* 177BC 80016BBC AFB1002C */  sw         $s1, 0x2C($sp)
    /* 177C0 80016BC0 00A08825 */  or         $s1, $a1, $zero
    /* 177C4 80016BC4 00809025 */  or         $s2, $a0, $zero
    /* 177C8 80016BC8 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 177CC 80016BCC AFB00028 */  sw         $s0, 0x28($sp)
    /* 177D0 80016BD0 AFA60070 */  sw         $a2, 0x70($sp)
    /* 177D4 80016BD4 1E200005 */  bgtz       $s1, .L80016BEC
    /* 177D8 80016BD8 322E000F */   andi      $t6, $s1, 0xF
    /* 177DC 80016BDC 0C018CA8 */  jal        getStackPointer
    /* 177E0 80016BE0 00000000 */   nop
    /* 177E4 80016BE4 1000009A */  b          .L80016E50
    /* 177E8 80016BE8 00001025 */   or        $v0, $zero, $zero
  .L80016BEC:
    /* 177EC 80016BEC 11C00004 */  beqz       $t6, .L80016C00
    /* 177F0 80016BF0 02402025 */   or        $a0, $s2, $zero
    /* 177F4 80016BF4 2401FFF0 */  addiu      $at, $zero, -0x10
    /* 177F8 80016BF8 02217824 */  and        $t7, $s1, $at
    /* 177FC 80016BFC 25F10010 */  addiu      $s1, $t7, 0x10
  .L80016C00:
    /* 17800 80016C00 0C005D84 */  jal        mmFindPool
    /* 17804 80016C04 26310008 */   addiu     $s1, $s1, 0x8
    /* 17808 80016C08 240CFFFF */  addiu      $t4, $zero, -0x1
    /* 1780C 80016C0C 8FAD0070 */  lw         $t5, 0x70($sp)
    /* 17810 80016C10 144C0003 */  bne        $v0, $t4, .L80016C20
    /* 17814 80016C14 AFA20058 */   sw        $v0, 0x58($sp)
    /* 17818 80016C18 1000008D */  b          .L80016E50
    /* 1781C 80016C1C 00001025 */   or        $v0, $zero, $zero
  .L80016C20:
    /* 17820 80016C20 240A0014 */  addiu      $t2, $zero, 0x14
    /* 17824 80016C24 004A0019 */  multu      $v0, $t2
    /* 17828 80016C28 3C19800B */  lui        $t9, %hi(D_800B09D0)
    /* 1782C 80016C2C 273909D0 */  addiu      $t9, $t9, %lo(D_800B09D0)
    /* 17830 80016C30 00008025 */  or         $s0, $zero, $zero
    /* 17834 80016C34 0000C012 */  mflo       $t8
    /* 17838 80016C38 03191821 */  addu       $v1, $t8, $t9
    /* 1783C 80016C3C 8C690008 */  lw         $t1, 0x8($v1)
  .L80016C40:
    /* 17840 80016C40 020A0019 */  multu      $s0, $t2
    /* 17844 80016C44 00007012 */  mflo       $t6
    /* 17848 80016C48 01C95821 */  addu       $t3, $t6, $t1
    /* 1784C 80016C4C 8D6F0000 */  lw         $t7, 0x0($t3)
    /* 17850 80016C50 124F0008 */  beq        $s2, $t7, .L80016C74
    /* 17854 80016C54 00000000 */   nop
    /* 17858 80016C58 8570000C */  lh         $s0, 0xC($t3)
    /* 1785C 80016C5C 160CFFF8 */  bne        $s0, $t4, .L80016C40
    /* 17860 80016C60 00000000 */   nop
    /* 17864 80016C64 0010C080 */  sll        $t8, $s0, 2
    /* 17868 80016C68 0310C021 */  addu       $t8, $t8, $s0
    /* 1786C 80016C6C 0018C080 */  sll        $t8, $t8, 2
    /* 17870 80016C70 03095821 */  addu       $t3, $t8, $t1
  .L80016C74:
    /* 17874 80016C74 520C0008 */  beql       $s0, $t4, .L80016C98
    /* 17878 80016C78 8D660004 */   lw        $a2, 0x4($t3)
    /* 1787C 80016C7C 8C790010 */  lw         $t9, 0x10($v1)
    /* 17880 80016C80 8D6E0004 */  lw         $t6, 0x4($t3)
    /* 17884 80016C84 032E7823 */  subu       $t7, $t9, $t6
    /* 17888 80016C88 AC6F0010 */  sw         $t7, 0x10($v1)
    /* 1788C 80016C8C 01F1C821 */  addu       $t9, $t7, $s1
    /* 17890 80016C90 AC790010 */  sw         $t9, 0x10($v1)
    /* 17894 80016C94 8D660004 */  lw         $a2, 0x4($t3)
  .L80016C98:
    /* 17898 80016C98 0226082A */  slt        $at, $s1, $a2
    /* 1789C 80016C9C 50200014 */  beql       $at, $zero, .L80016CF0
    /* 178A0 80016CA0 00D1082A */   slt       $at, $a2, $s1
    /* 178A4 80016CA4 8C6E0004 */  lw         $t6, 0x4($v1)
    /* 178A8 80016CA8 8C780000 */  lw         $t8, 0x0($v1)
    /* 178AC 80016CAC 8FA40058 */  lw         $a0, 0x58($sp)
    /* 178B0 80016CB0 25CF0001 */  addiu      $t7, $t6, 0x1
    /* 178B4 80016CB4 15F80003 */  bne        $t7, $t8, .L80016CC4
    /* 178B8 80016CB8 02002825 */   or        $a1, $s0, $zero
    /* 178BC 80016CBC 10000064 */  b          .L80016E50
    /* 178C0 80016CC0 00001025 */   or        $v0, $zero, $zero
  .L80016CC4:
    /* 178C4 80016CC4 AFA00010 */  sw         $zero, 0x10($sp)
    /* 178C8 80016CC8 8D790010 */  lw         $t9, 0x10($t3)
    /* 178CC 80016CCC AFAB003C */  sw         $t3, 0x3C($sp)
    /* 178D0 80016CD0 AFAD0018 */  sw         $t5, 0x18($sp)
    /* 178D4 80016CD4 02203025 */  or         $a2, $s1, $zero
    /* 178D8 80016CD8 24070001 */  addiu      $a3, $zero, 0x1
    /* 178DC 80016CDC 0C005DED */  jal        mmSplitSlot
    /* 178E0 80016CE0 AFB90014 */   sw        $t9, 0x14($sp)
    /* 178E4 80016CE4 10000051 */  b          .L80016E2C
    /* 178E8 80016CE8 8FAB003C */   lw        $t3, 0x3C($sp)
    /* 178EC 80016CEC 00D1082A */  slt        $at, $a2, $s1
  .L80016CF0:
    /* 178F0 80016CF0 5020004F */  beql       $at, $zero, .L80016E30
    /* 178F4 80016CF4 8D630000 */   lw        $v1, 0x0($t3)
    /* 178F8 80016CF8 8563000C */  lh         $v1, 0xC($t3)
    /* 178FC 80016CFC 00C02025 */  or         $a0, $a2, $zero
    /* 17900 80016D00 00004025 */  or         $t0, $zero, $zero
    /* 17904 80016D04 106C0010 */  beq        $v1, $t4, .L80016D48
    /* 17908 80016D08 00602825 */   or        $a1, $v1, $zero
  .L80016D0C:
    /* 1790C 80016D0C 00AA0019 */  multu      $a1, $t2
    /* 17910 80016D10 00007012 */  mflo       $t6
    /* 17914 80016D14 01C91021 */  addu       $v0, $t6, $t1
    /* 17918 80016D18 844F0008 */  lh         $t7, 0x8($v0)
    /* 1791C 80016D1C 55E0000B */  bnel       $t7, $zero, .L80016D4C
    /* 17920 80016D20 0091082A */   slt       $at, $a0, $s1
    /* 17924 80016D24 8C580004 */  lw         $t8, 0x4($v0)
    /* 17928 80016D28 00804025 */  or         $t0, $a0, $zero
    /* 1792C 80016D2C 00982021 */  addu       $a0, $a0, $t8
    /* 17930 80016D30 0091082A */  slt        $at, $a0, $s1
    /* 17934 80016D34 50200005 */  beql       $at, $zero, .L80016D4C
    /* 17938 80016D38 0091082A */   slt       $at, $a0, $s1
    /* 1793C 80016D3C 8445000C */  lh         $a1, 0xC($v0)
    /* 17940 80016D40 14ACFFF2 */  bne        $a1, $t4, .L80016D0C
    /* 17944 80016D44 00000000 */   nop
  .L80016D48:
    /* 17948 80016D48 0091082A */  slt        $at, $a0, $s1
  .L80016D4C:
    /* 1794C 80016D4C 50200004 */  beql       $at, $zero, .L80016D60
    /* 17950 80016D50 0224082A */   slt       $at, $s1, $a0
    /* 17954 80016D54 1000003E */  b          .L80016E50
    /* 17958 80016D58 00001025 */   or        $v0, $zero, $zero
    /* 1795C 80016D5C 0224082A */  slt        $at, $s1, $a0
  .L80016D60:
    /* 17960 80016D60 10200010 */  beqz       $at, .L80016DA4
    /* 17964 80016D64 8FA40058 */   lw        $a0, 0x58($sp)
    /* 17968 80016D68 AFA00010 */  sw         $zero, 0x10($sp)
    /* 1796C 80016D6C 8D790010 */  lw         $t9, 0x10($t3)
    /* 17970 80016D70 AFAB003C */  sw         $t3, 0x3C($sp)
    /* 17974 80016D74 AFA90064 */  sw         $t1, 0x64($sp)
    /* 17978 80016D78 AFAD0018 */  sw         $t5, 0x18($sp)
    /* 1797C 80016D7C 02283023 */  subu       $a2, $s1, $t0
    /* 17980 80016D80 24070001 */  addiu      $a3, $zero, 0x1
    /* 17984 80016D84 0C005DED */  jal        mmSplitSlot
    /* 17988 80016D88 AFB90014 */   sw        $t9, 0x14($sp)
    /* 1798C 80016D8C 8FAB003C */  lw         $t3, 0x3C($sp)
    /* 17990 80016D90 8FA90064 */  lw         $t1, 0x64($sp)
    /* 17994 80016D94 240A0014 */  addiu      $t2, $zero, 0x14
    /* 17998 80016D98 240CFFFF */  addiu      $t4, $zero, -0x1
    /* 1799C 80016D9C 8563000C */  lh         $v1, 0xC($t3)
    /* 179A0 80016DA0 8D660004 */  lw         $a2, 0x4($t3)
  .L80016DA4:
    /* 179A4 80016DA4 00D1082A */  slt        $at, $a2, $s1
    /* 179A8 80016DA8 00602825 */  or         $a1, $v1, $zero
    /* 179AC 80016DAC 1020001E */  beqz       $at, .L80016E28
    /* 179B0 80016DB0 00C02025 */   or        $a0, $a2, $zero
    /* 179B4 80016DB4 8FAE0058 */  lw         $t6, 0x58($sp)
    /* 179B8 80016DB8 3C18800B */  lui        $t8, %hi(D_800B09D0)
    /* 179BC 80016DBC 271809D0 */  addiu      $t8, $t8, %lo(D_800B09D0)
    /* 179C0 80016DC0 000E7880 */  sll        $t7, $t6, 2
    /* 179C4 80016DC4 01EE7821 */  addu       $t7, $t7, $t6
    /* 179C8 80016DC8 000F7880 */  sll        $t7, $t7, 2
    /* 179CC 80016DCC 01F81821 */  addu       $v1, $t7, $t8
  .L80016DD0:
    /* 179D0 80016DD0 00AA0019 */  multu      $a1, $t2
    /* 179D4 80016DD4 0000C812 */  mflo       $t9
    /* 179D8 80016DD8 01391021 */  addu       $v0, $t1, $t9
    /* 179DC 80016DDC 8448000C */  lh         $t0, 0xC($v0)
    /* 179E0 80016DE0 8C4E0004 */  lw         $t6, 0x4($v0)
    /* 179E4 80016DE4 A568000C */  sh         $t0, 0xC($t3)
    /* 179E8 80016DE8 110C0005 */  beq        $t0, $t4, .L80016E00
    /* 179EC 80016DEC 008E2021 */   addu      $a0, $a0, $t6
    /* 179F0 80016DF0 010A0019 */  multu      $t0, $t2
    /* 179F4 80016DF4 00007812 */  mflo       $t7
    /* 179F8 80016DF8 012FC021 */  addu       $t8, $t1, $t7
    /* 179FC 80016DFC A710000A */  sh         $s0, 0xA($t8)
  .L80016E00:
    /* 17A00 80016E00 8C790004 */  lw         $t9, 0x4($v1)
    /* 17A04 80016E04 0091082A */  slt        $at, $a0, $s1
    /* 17A08 80016E08 272EFFFF */  addiu      $t6, $t9, -0x1
    /* 17A0C 80016E0C 01CA0019 */  multu      $t6, $t2
    /* 17A10 80016E10 AC6E0004 */  sw         $t6, 0x4($v1)
    /* 17A14 80016E14 0000C012 */  mflo       $t8
    /* 17A18 80016E18 0138C821 */  addu       $t9, $t1, $t8
    /* 17A1C 80016E1C A725000E */  sh         $a1, 0xE($t9)
    /* 17A20 80016E20 1420FFEB */  bnez       $at, .L80016DD0
    /* 17A24 80016E24 01002825 */   or        $a1, $t0, $zero
  .L80016E28:
    /* 17A28 80016E28 AD710004 */  sw         $s1, 0x4($t3)
  .L80016E2C:
    /* 17A2C 80016E2C 8D630000 */  lw         $v1, 0x0($t3)
  .L80016E30:
    /* 17A30 80016E30 262EFFF8 */  addiu      $t6, $s1, -0x8
    /* 17A34 80016E34 000E7883 */  sra        $t7, $t6, 2
    /* 17A38 80016E38 000FC080 */  sll        $t8, $t7, 2
    /* 17A3C 80016E3C 2404FFFF */  addiu      $a0, $zero, -0x1
    /* 17A40 80016E40 00781821 */  addu       $v1, $v1, $t8
    /* 17A44 80016E44 AC640000 */  sw         $a0, 0x0($v1)
    /* 17A48 80016E48 AC640004 */  sw         $a0, 0x4($v1)
    /* 17A4C 80016E4C 02401025 */  or         $v0, $s2, $zero
  .L80016E50:
    /* 17A50 80016E50 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 17A54 80016E54 8FB00028 */  lw         $s0, 0x28($sp)
    /* 17A58 80016E58 8FB1002C */  lw         $s1, 0x2C($sp)
    /* 17A5C 80016E5C 8FB20030 */  lw         $s2, 0x30($sp)
    /* 17A60 80016E60 03E00008 */  jr         $ra
    /* 17A64 80016E64 27BD0068 */   addiu     $sp, $sp, 0x68
endlabel mmRealloc

/* Size of an allocated block, or -1. */
glabel mmGetSize
    /* 17A68 80016E68 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 17A6C 80016E6C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 17A70 80016E70 00802825 */  or         $a1, $a0, $zero
    /* 17A74 80016E74 00A02025 */  or         $a0, $a1, $zero
    /* 17A78 80016E78 0C005D84 */  jal        mmFindPool
    /* 17A7C 80016E7C AFA50018 */   sw        $a1, 0x18($sp)
    /* 17A80 80016E80 24070014 */  addiu      $a3, $zero, 0x14
    /* 17A84 80016E84 00470019 */  multu      $v0, $a3
    /* 17A88 80016E88 3C06800B */  lui        $a2, %hi(D_800B09D8)
    /* 17A8C 80016E8C 8FA50018 */  lw         $a1, 0x18($sp)
    /* 17A90 80016E90 00001825 */  or         $v1, $zero, $zero
    /* 17A94 80016E94 2402FFFF */  addiu      $v0, $zero, -0x1
    /* 17A98 80016E98 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 17A9C 80016E9C 00007012 */  mflo       $t6
    /* 17AA0 80016EA0 00CE3021 */  addu       $a2, $a2, $t6
    /* 17AA4 80016EA4 8CC609D8 */  lw         $a2, %lo(D_800B09D8)($a2)
  .L80016EA8:
    /* 17AA8 80016EA8 00670019 */  multu      $v1, $a3
    /* 17AAC 80016EAC 00007812 */  mflo       $t7
    /* 17AB0 80016EB0 01E62021 */  addu       $a0, $t7, $a2
    /* 17AB4 80016EB4 8C980000 */  lw         $t8, 0x0($a0)
    /* 17AB8 80016EB8 54B80004 */  bnel       $a1, $t8, .L80016ECC
    /* 17ABC 80016EBC 8483000C */   lh        $v1, 0xC($a0)
    /* 17AC0 80016EC0 10000005 */  b          .L80016ED8
    /* 17AC4 80016EC4 8C820004 */   lw        $v0, 0x4($a0)
    /* 17AC8 80016EC8 8483000C */  lh         $v1, 0xC($a0)
  .L80016ECC:
    /* 17ACC 80016ECC 1462FFF6 */  bne        $v1, $v0, .L80016EA8
    /* 17AD0 80016ED0 00000000 */   nop
    /* 17AD4 80016ED4 2402FFFF */  addiu      $v0, $zero, -0x1
  .L80016ED8:
    /* 17AD8 80016ED8 03E00008 */  jr         $ra
    /* 17ADC 80016EDC 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel mmGetSize

/* Takes the smallest free slot that is big enough from one heap and writes two guard words after it. */
glabel mmAllocFromPool
    /* 17AE0 80016EE0 27BDFFB0 */  addiu      $sp, $sp, -0x50
    /* 17AE4 80016EE4 AFB00024 */  sw         $s0, 0x24($sp)
    /* 17AE8 80016EE8 00A08025 */  or         $s0, $a1, $zero
    /* 17AEC 80016EEC AFBF002C */  sw         $ra, 0x2C($sp)
    /* 17AF0 80016EF0 AFB10028 */  sw         $s1, 0x28($sp)
    /* 17AF4 80016EF4 AFA40050 */  sw         $a0, 0x50($sp)
    /* 17AF8 80016EF8 AFA60058 */  sw         $a2, 0x58($sp)
    /* 17AFC 80016EFC AFA7005C */  sw         $a3, 0x5C($sp)
    /* 17B00 80016F00 0C00539C */  jal        interruptsDisable
    /* 17B04 80016F04 AFA00034 */   sw        $zero, 0x34($sp)
    /* 17B08 80016F08 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 17B0C 80016F0C 240A0014 */  addiu      $t2, $zero, 0x14
    /* 17B10 80016F10 3C18800B */  lui        $t8, %hi(D_800B09D0)
    /* 17B14 80016F14 01CA0019 */  multu      $t6, $t2
    /* 17B18 80016F18 271809D0 */  addiu      $t8, $t8, %lo(D_800B09D0)
    /* 17B1C 80016F1C 3C057FFF */  lui        $a1, (0x7FFFFFFF >> 16)
    /* 17B20 80016F20 8FA80034 */  lw         $t0, 0x34($sp)
    /* 17B24 80016F24 AFA20038 */  sw         $v0, 0x38($sp)
    /* 17B28 80016F28 2411FFFF */  addiu      $s1, $zero, -0x1
    /* 17B2C 80016F2C 34A5FFFF */  ori        $a1, $a1, (0x7FFFFFFF & 0xFFFF)
    /* 17B30 80016F30 00002025 */  or         $a0, $zero, $zero
    /* 17B34 80016F34 2407FFFF */  addiu      $a3, $zero, -0x1
    /* 17B38 80016F38 00007812 */  mflo       $t7
    /* 17B3C 80016F3C 01F85821 */  addu       $t3, $t7, $t8
    /* 17B40 80016F40 8D790010 */  lw         $t9, 0x10($t3)
    /* 17B44 80016F44 8D6D0004 */  lw         $t5, 0x4($t3)
    /* 17B48 80016F48 8D6F0000 */  lw         $t7, 0x0($t3)
    /* 17B4C 80016F4C 03306021 */  addu       $t4, $t9, $s0
    /* 17B50 80016F50 25AE0001 */  addiu      $t6, $t5, 0x1
    /* 17B54 80016F54 15CF0005 */  bne        $t6, $t7, .L80016F6C
    /* 17B58 80016F58 AD6C0010 */   sw        $t4, 0x10($t3)
    /* 17B5C 80016F5C 0C0053A7 */  jal        interruptsEnable
    /* 17B60 80016F60 00402025 */   or        $a0, $v0, $zero
    /* 17B64 80016F64 10000040 */  b          .L80017068
    /* 17B68 80016F68 00001025 */   or        $v0, $zero, $zero
  .L80016F6C:
    /* 17B6C 80016F6C 3218000F */  andi       $t8, $s0, 0xF
    /* 17B70 80016F70 13000003 */  beqz       $t8, .L80016F80
    /* 17B74 80016F74 2401FFF0 */   addiu     $at, $zero, -0x10
    /* 17B78 80016F78 0201C824 */  and        $t9, $s0, $at
    /* 17B7C 80016F7C 27300010 */  addiu      $s0, $t9, 0x10
  .L80016F80:
    /* 17B80 80016F80 26100008 */  addiu      $s0, $s0, 0x8
    /* 17B84 80016F84 8D690008 */  lw         $t1, 0x8($t3)
  .L80016F88:
    /* 17B88 80016F88 008A0019 */  multu      $a0, $t2
    /* 17B8C 80016F8C 00006012 */  mflo       $t4
    /* 17B90 80016F90 01891821 */  addu       $v1, $t4, $t1
    /* 17B94 80016F94 846D0008 */  lh         $t5, 0x8($v1)
    /* 17B98 80016F98 00603025 */  or         $a2, $v1, $zero
    /* 17B9C 80016F9C 55A0000F */  bnel       $t5, $zero, .L80016FDC
    /* 17BA0 80016FA0 84C4000C */   lh        $a0, 0xC($a2)
    /* 17BA4 80016FA4 8C620004 */  lw         $v0, 0x4($v1)
    /* 17BA8 80016FA8 0050082A */  slt        $at, $v0, $s0
    /* 17BAC 80016FAC 14200006 */  bnez       $at, .L80016FC8
    /* 17BB0 80016FB0 0045082A */   slt       $at, $v0, $a1
    /* 17BB4 80016FB4 50200009 */  beql       $at, $zero, .L80016FDC
    /* 17BB8 80016FB8 84C4000C */   lh        $a0, 0xC($a2)
    /* 17BBC 80016FBC 00402825 */  or         $a1, $v0, $zero
    /* 17BC0 80016FC0 10000005 */  b          .L80016FD8
    /* 17BC4 80016FC4 00808825 */   or        $s1, $a0, $zero
  .L80016FC8:
    /* 17BC8 80016FC8 0102082A */  slt        $at, $t0, $v0
    /* 17BCC 80016FCC 50200003 */  beql       $at, $zero, .L80016FDC
    /* 17BD0 80016FD0 84C4000C */   lh        $a0, 0xC($a2)
    /* 17BD4 80016FD4 00404025 */  or         $t0, $v0, $zero
  .L80016FD8:
    /* 17BD8 80016FD8 84C4000C */  lh         $a0, 0xC($a2)
  .L80016FDC:
    /* 17BDC 80016FDC 1487FFEA */  bne        $a0, $a3, .L80016F88
    /* 17BE0 80016FE0 00000000 */   nop
    /* 17BE4 80016FE4 1227001D */  beq        $s1, $a3, .L8001705C
    /* 17BE8 80016FE8 3C0E800B */   lui       $t6, %hi(D_800B09F8)
    /* 17BEC 80016FEC 8FAE0058 */  lw         $t6, 0x58($sp)
    /* 17BF0 80016FF0 8FAF005C */  lw         $t7, 0x5C($sp)
    /* 17BF4 80016FF4 8FA40050 */  lw         $a0, 0x50($sp)
    /* 17BF8 80016FF8 02202825 */  or         $a1, $s1, $zero
    /* 17BFC 80016FFC 02003025 */  or         $a2, $s0, $zero
    /* 17C00 80017000 24070001 */  addiu      $a3, $zero, 0x1
    /* 17C04 80017004 AFA00010 */  sw         $zero, 0x10($sp)
    /* 17C08 80017008 AFA9003C */  sw         $t1, 0x3C($sp)
    /* 17C0C 8001700C AFAE0014 */  sw         $t6, 0x14($sp)
    /* 17C10 80017010 0C005DED */  jal        mmSplitSlot
    /* 17C14 80017014 AFAF0018 */   sw        $t7, 0x18($sp)
    /* 17C18 80017018 0C0053A7 */  jal        interruptsEnable
    /* 17C1C 8001701C 8FA40038 */   lw        $a0, 0x38($sp)
    /* 17C20 80017020 240A0014 */  addiu      $t2, $zero, 0x14
    /* 17C24 80017024 022A0019 */  multu      $s1, $t2
    /* 17C28 80017028 8FA9003C */  lw         $t1, 0x3C($sp)
    /* 17C2C 8001702C 2619FFF8 */  addiu      $t9, $s0, -0x8
    /* 17C30 80017030 00196083 */  sra        $t4, $t9, 2
    /* 17C34 80017034 000C6880 */  sll        $t5, $t4, 2
    /* 17C38 80017038 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 17C3C 8001703C 0000C012 */  mflo       $t8
    /* 17C40 80017040 03092021 */  addu       $a0, $t8, $t1
    /* 17C44 80017044 8C830000 */  lw         $v1, 0x0($a0)
    /* 17C48 80017048 006D1821 */  addu       $v1, $v1, $t5
    /* 17C4C 8001704C AC650000 */  sw         $a1, 0x0($v1)
    /* 17C50 80017050 AC650004 */  sw         $a1, 0x4($v1)
    /* 17C54 80017054 10000004 */  b          .L80017068
    /* 17C58 80017058 8C820000 */   lw        $v0, 0x0($a0)
  .L8001705C:
    /* 17C5C 8001705C 25CE09F8 */  addiu      $t6, $t6, %lo(D_800B09F8)
    /* 17C60 80017060 156E0001 */  bne        $t3, $t6, .L80017068
    /* 17C64 80017064 00001025 */   or        $v0, $zero, $zero
  .L80017068:
    /* 17C68 80017068 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 17C6C 8001706C 8FB00024 */  lw         $s0, 0x24($sp)
    /* 17C70 80017070 8FB10028 */  lw         $s1, 0x28($sp)
    /* 17C74 80017074 03E00008 */  jr         $ra
    /* 17C78 80017078 27BD0050 */   addiu     $sp, $sp, 0x50
endlabel mmAllocFromPool

/* Allocates a block at a given address if that space is free. */
glabel mmAllocAt
    /* 17C7C 8001707C 27BDFFB0 */  addiu      $sp, $sp, -0x50
    /* 17C80 80017080 AFB20030 */  sw         $s2, 0x30($sp)
    /* 17C84 80017084 AFB1002C */  sw         $s1, 0x2C($sp)
    /* 17C88 80017088 00A08825 */  or         $s1, $a1, $zero
    /* 17C8C 8001708C 00809025 */  or         $s2, $a0, $zero
    /* 17C90 80017090 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 17C94 80017094 AFB00028 */  sw         $s0, 0x28($sp)
    /* 17C98 80017098 AFA60058 */  sw         $a2, 0x58($sp)
    /* 17C9C 8001709C AFA7005C */  sw         $a3, 0x5C($sp)
    /* 17CA0 800170A0 0C00539C */  jal        interruptsDisable
    /* 17CA4 800170A4 00000000 */   nop
    /* 17CA8 800170A8 AFA20040 */  sw         $v0, 0x40($sp)
    /* 17CAC 800170AC 3C02800B */  lui        $v0, %hi(D_800B09D0)
    /* 17CB0 800170B0 244209D0 */  addiu      $v0, $v0, %lo(D_800B09D0)
    /* 17CB4 800170B4 8C4E0004 */  lw         $t6, 0x4($v0)
    /* 17CB8 800170B8 8C580000 */  lw         $t8, 0x0($v0)
    /* 17CBC 800170BC 3259000F */  andi       $t9, $s2, 0xF
    /* 17CC0 800170C0 25CF0001 */  addiu      $t7, $t6, 0x1
    /* 17CC4 800170C4 15F80005 */  bne        $t7, $t8, .L800170DC
    /* 17CC8 800170C8 00008025 */   or        $s0, $zero, $zero
    /* 17CCC 800170CC 0C0053A7 */  jal        interruptsEnable
    /* 17CD0 800170D0 8FA40040 */   lw        $a0, 0x40($sp)
    /* 17CD4 800170D4 10000059 */  b          .L8001723C
    /* 17CD8 800170D8 00001025 */   or        $v0, $zero, $zero
  .L800170DC:
    /* 17CDC 800170DC 13200004 */  beqz       $t9, .L800170F0
    /* 17CE0 800170E0 24080014 */   addiu     $t0, $zero, 0x14
    /* 17CE4 800170E4 2401FFF0 */  addiu      $at, $zero, -0x10
    /* 17CE8 800170E8 02415024 */  and        $t2, $s2, $at
    /* 17CEC 800170EC 25520010 */  addiu      $s2, $t2, 0x10
  .L800170F0:
    /* 17CF0 800170F0 26520008 */  addiu      $s2, $s2, 0x8
    /* 17CF4 800170F4 8C490008 */  lw         $t1, 0x8($v0)
    /* 17CF8 800170F8 2406FFFF */  addiu      $a2, $zero, -0x1
  .L800170FC:
    /* 17CFC 800170FC 02080019 */  multu      $s0, $t0
    /* 17D00 80017100 00005812 */  mflo       $t3
    /* 17D04 80017104 01691821 */  addu       $v1, $t3, $t1
    /* 17D08 80017108 846C0008 */  lh         $t4, 0x8($v1)
    /* 17D0C 8001710C 00602825 */  or         $a1, $v1, $zero
    /* 17D10 80017110 55800045 */  bnel       $t4, $zero, .L80017228
    /* 17D14 80017114 84B0000C */   lh        $s0, 0xC($a1)
    /* 17D18 80017118 8C640000 */  lw         $a0, 0x0($v1)
    /* 17D1C 8001711C 0224082B */  sltu       $at, $s1, $a0
    /* 17D20 80017120 14200040 */  bnez       $at, .L80017224
    /* 17D24 80017124 00801025 */   or        $v0, $a0, $zero
    /* 17D28 80017128 8C6D0004 */  lw         $t5, 0x4($v1)
    /* 17D2C 8001712C 02327821 */  addu       $t7, $s1, $s2
    /* 17D30 80017130 008D7021 */  addu       $t6, $a0, $t5
    /* 17D34 80017134 01CF082B */  sltu       $at, $t6, $t7
    /* 17D38 80017138 5420003B */  bnel       $at, $zero, .L80017228
    /* 17D3C 8001713C 84B0000C */   lh        $s0, 0xC($a1)
    /* 17D40 80017140 16240011 */  bne        $s1, $a0, .L80017188
    /* 17D44 80017144 02002825 */   or        $a1, $s0, $zero
    /* 17D48 80017148 8FB80058 */  lw         $t8, 0x58($sp)
    /* 17D4C 8001714C 8FB9005C */  lw         $t9, 0x5C($sp)
    /* 17D50 80017150 00002025 */  or         $a0, $zero, $zero
    /* 17D54 80017154 02002825 */  or         $a1, $s0, $zero
    /* 17D58 80017158 02403025 */  or         $a2, $s2, $zero
    /* 17D5C 8001715C 24070001 */  addiu      $a3, $zero, 0x1
    /* 17D60 80017160 AFA00010 */  sw         $zero, 0x10($sp)
    /* 17D64 80017164 AFA30038 */  sw         $v1, 0x38($sp)
    /* 17D68 80017168 AFB80014 */  sw         $t8, 0x14($sp)
    /* 17D6C 8001716C 0C005DED */  jal        mmSplitSlot
    /* 17D70 80017170 AFB90018 */   sw        $t9, 0x18($sp)
    /* 17D74 80017174 0C0053A7 */  jal        interruptsEnable
    /* 17D78 80017178 8FA40040 */   lw        $a0, 0x40($sp)
    /* 17D7C 8001717C 8FA30038 */  lw         $v1, 0x38($sp)
    /* 17D80 80017180 1000002E */  b          .L8001723C
    /* 17D84 80017184 8C620000 */   lw        $v0, 0x0($v1)
  .L80017188:
    /* 17D88 80017188 8FAB0058 */  lw         $t3, 0x58($sp)
    /* 17D8C 8001718C 8FAC005C */  lw         $t4, 0x5C($sp)
    /* 17D90 80017190 240A0001 */  addiu      $t2, $zero, 0x1
    /* 17D94 80017194 AFAA0010 */  sw         $t2, 0x10($sp)
    /* 17D98 80017198 00002025 */  or         $a0, $zero, $zero
    /* 17D9C 8001719C 02223023 */  subu       $a2, $s1, $v0
    /* 17DA0 800171A0 00003825 */  or         $a3, $zero, $zero
    /* 17DA4 800171A4 AFA90044 */  sw         $t1, 0x44($sp)
    /* 17DA8 800171A8 AFAB0014 */  sw         $t3, 0x14($sp)
    /* 17DAC 800171AC 0C005DED */  jal        mmSplitSlot
    /* 17DB0 800171B0 AFAC0018 */   sw        $t4, 0x18($sp)
    /* 17DB4 800171B4 8FAD0058 */  lw         $t5, 0x58($sp)
    /* 17DB8 800171B8 8FAE005C */  lw         $t6, 0x5C($sp)
    /* 17DBC 800171BC 00408025 */  or         $s0, $v0, $zero
    /* 17DC0 800171C0 00002025 */  or         $a0, $zero, $zero
    /* 17DC4 800171C4 00402825 */  or         $a1, $v0, $zero
    /* 17DC8 800171C8 02403025 */  or         $a2, $s2, $zero
    /* 17DCC 800171CC 24070001 */  addiu      $a3, $zero, 0x1
    /* 17DD0 800171D0 AFA00010 */  sw         $zero, 0x10($sp)
    /* 17DD4 800171D4 AFAD0014 */  sw         $t5, 0x14($sp)
    /* 17DD8 800171D8 0C005DED */  jal        mmSplitSlot
    /* 17DDC 800171DC AFAE0018 */   sw        $t6, 0x18($sp)
    /* 17DE0 800171E0 0C0053A7 */  jal        interruptsEnable
    /* 17DE4 800171E4 8FA40040 */   lw        $a0, 0x40($sp)
    /* 17DE8 800171E8 24080014 */  addiu      $t0, $zero, 0x14
    /* 17DEC 800171EC 02080019 */  multu      $s0, $t0
    /* 17DF0 800171F0 8FA90044 */  lw         $t1, 0x44($sp)
    /* 17DF4 800171F4 2658FFF8 */  addiu      $t8, $s2, -0x8
    /* 17DF8 800171F8 0018C883 */  sra        $t9, $t8, 2
    /* 17DFC 800171FC 00195080 */  sll        $t2, $t9, 2
    /* 17E00 80017200 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 17E04 80017204 00007812 */  mflo       $t7
    /* 17E08 80017208 01E91821 */  addu       $v1, $t7, $t1
    /* 17E0C 8001720C 8C640000 */  lw         $a0, 0x0($v1)
    /* 17E10 80017210 008A2021 */  addu       $a0, $a0, $t2
    /* 17E14 80017214 AC850000 */  sw         $a1, 0x0($a0)
    /* 17E18 80017218 AC850004 */  sw         $a1, 0x4($a0)
    /* 17E1C 8001721C 10000007 */  b          .L8001723C
    /* 17E20 80017220 8C620000 */   lw        $v0, 0x0($v1)
  .L80017224:
    /* 17E24 80017224 84B0000C */  lh         $s0, 0xC($a1)
  .L80017228:
    /* 17E28 80017228 1606FFB4 */  bne        $s0, $a2, .L800170FC
    /* 17E2C 8001722C 00000000 */   nop
    /* 17E30 80017230 0C0053A7 */  jal        interruptsEnable
    /* 17E34 80017234 8FA40040 */   lw        $a0, 0x40($sp)
    /* 17E38 80017238 00001025 */  or         $v0, $zero, $zero
  .L8001723C:
    /* 17E3C 8001723C 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 17E40 80017240 8FB00028 */  lw         $s0, 0x28($sp)
    /* 17E44 80017244 8FB1002C */  lw         $s1, 0x2C($sp)
    /* 17E48 80017248 8FB20030 */  lw         $s2, 0x30($sp)
    /* 17E4C 8001724C 03E00008 */  jr         $ra
    /* 17E50 80017250 27BD0050 */   addiu     $sp, $sp, 0x50
endlabel mmAllocAt

/* DKR 60% (mempool_free_timer). */
glabel mmFreeTimer
    /* 17E54 80017254 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 17E58 80017258 AFB00018 */  sw         $s0, 0x18($sp)
    /* 17E5C 8001725C 00808025 */  or         $s0, $a0, $zero
    /* 17E60 80017260 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 17E64 80017264 AFB20020 */  sw         $s2, 0x20($sp)
    /* 17E68 80017268 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 17E6C 8001726C 0C00539C */  jal        interruptsDisable
    /* 17E70 80017270 00000000 */   nop
    /* 17E74 80017274 3C01800B */  lui        $at, %hi(D_800B179C)
    /* 17E78 80017278 AFA2002C */  sw         $v0, 0x2C($sp)
    /* 17E7C 8001727C 16000012 */  bnez       $s0, .L800172C8
    /* 17E80 80017280 AC30179C */   sw        $s0, %lo(D_800B179C)($at)
    /* 17E84 80017284 3C11800B */  lui        $s1, %hi(D_800B1798)
    /* 17E88 80017288 26311798 */  addiu      $s1, $s1, %lo(D_800B1798)
    /* 17E8C 8001728C 86300000 */  lh         $s0, 0x0($s1)
    /* 17E90 80017290 3C12800B */  lui        $s2, %hi(D_800B0A78)
    /* 17E94 80017294 26520A78 */  addiu      $s2, $s2, %lo(D_800B0A78)
    /* 17E98 80017298 1A00000B */  blez       $s0, .L800172C8
    /* 17E9C 8001729C 2602FFFF */   addiu     $v0, $s0, -0x1
  .L800172A0:
    /* 17EA0 800172A0 00027400 */  sll        $t6, $v0, 16
    /* 17EA4 800172A4 000E7C03 */  sra        $t7, $t6, 16
    /* 17EA8 800172A8 000FC0C0 */  sll        $t8, $t7, 3
    /* 17EAC 800172AC 0258C821 */  addu       $t9, $s2, $t8
    /* 17EB0 800172B0 8F240000 */  lw         $a0, 0x0($t9)
    /* 17EB4 800172B4 0C005D4F */  jal        mmFreeNow
    /* 17EB8 800172B8 A62F0000 */   sh        $t7, 0x0($s1)
    /* 17EBC 800172BC 86300000 */  lh         $s0, 0x0($s1)
    /* 17EC0 800172C0 5E00FFF7 */  bgtzl      $s0, .L800172A0
    /* 17EC4 800172C4 2602FFFF */   addiu     $v0, $s0, -0x1
  .L800172C8:
    /* 17EC8 800172C8 0C0053A7 */  jal        interruptsEnable
    /* 17ECC 800172CC 8FA4002C */   lw        $a0, 0x2C($sp)
    /* 17ED0 800172D0 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 17ED4 800172D4 8FB00018 */  lw         $s0, 0x18($sp)
    /* 17ED8 800172D8 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 17EDC 800172DC 8FB20020 */  lw         $s2, 0x20($sp)
    /* 17EE0 800172E0 03E00008 */  jr         $ra
    /* 17EE4 800172E4 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel mmFreeTimer

glabel mmFree
    /* 17EE8 800172E8 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 17EEC 800172EC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 17EF0 800172F0 AFA40020 */  sw         $a0, 0x20($sp)
    /* 17EF4 800172F4 0C00539C */  jal        interruptsDisable
    /* 17EF8 800172F8 00000000 */   nop
    /* 17EFC 800172FC 3C0E800B */  lui        $t6, %hi(D_800B179C)
    /* 17F00 80017300 8DCE179C */  lw         $t6, %lo(D_800B179C)($t6)
    /* 17F04 80017304 8FA40020 */  lw         $a0, 0x20($sp)
    /* 17F08 80017308 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 17F0C 8001730C 15C00005 */  bnez       $t6, .L80017324
    /* 17F10 80017310 00000000 */   nop
    /* 17F14 80017314 0C005D4F */  jal        mmFreeNow
    /* 17F18 80017318 00000000 */   nop
    /* 17F1C 8001731C 10000003 */  b          .L8001732C
    /* 17F20 80017320 00000000 */   nop
  .L80017324:
    /* 17F24 80017324 0C005D75 */  jal        mmFreeQueue
    /* 17F28 80017328 00000000 */   nop
  .L8001732C:
    /* 17F2C 8001732C 0C0053A7 */  jal        interruptsEnable
    /* 17F30 80017330 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 17F34 80017334 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 17F38 80017338 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 17F3C 8001733C 03E00008 */  jr         $ra
    /* 17F40 80017340 00000000 */   nop
endlabel mmFree

/* Once per frame: frees blocks whose delay is over and adds up the memory in use. */
glabel mmTick
    /* 17F44 80017344 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 17F48 80017348 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 17F4C 8001734C AFB20020 */  sw         $s2, 0x20($sp)
    /* 17F50 80017350 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 17F54 80017354 AFB00018 */  sw         $s0, 0x18($sp)
    /* 17F58 80017358 0C00539C */  jal        interruptsDisable
    /* 17F5C 8001735C 00000000 */   nop
    /* 17F60 80017360 3C11800B */  lui        $s1, %hi(D_800B1798)
    /* 17F64 80017364 26311798 */  addiu      $s1, $s1, %lo(D_800B1798)
    /* 17F68 80017368 86230000 */  lh         $v1, 0x0($s1)
    /* 17F6C 8001736C 3C10800B */  lui        $s0, %hi(D_800B0A78)
    /* 17F70 80017370 AFA20028 */  sw         $v0, 0x28($sp)
    /* 17F74 80017374 18600021 */  blez       $v1, .L800173FC
    /* 17F78 80017378 26100A78 */   addiu     $s0, $s0, %lo(D_800B0A78)
    /* 17F7C 8001737C 3C12800B */  lui        $s2, %hi(D_800B0A78)
    /* 17F80 80017380 26520A78 */  addiu      $s2, $s2, %lo(D_800B0A78)
    /* 17F84 80017384 920E0004 */  lbu        $t6, 0x4($s0)
  .L80017388:
    /* 17F88 80017388 25CFFFFF */  addiu      $t7, $t6, -0x1
    /* 17F8C 8001738C 31F800FF */  andi       $t8, $t7, 0xFF
    /* 17F90 80017390 17000012 */  bnez       $t8, .L800173DC
    /* 17F94 80017394 A20F0004 */   sb        $t7, 0x4($s0)
    /* 17F98 80017398 0C005D4F */  jal        mmFreeNow
    /* 17F9C 8001739C 8E040000 */   lw        $a0, 0x0($s0)
    /* 17FA0 800173A0 86230000 */  lh         $v1, 0x0($s1)
    /* 17FA4 800173A4 3C0F800B */  lui        $t7, %hi(D_800B0A78)
    /* 17FA8 800173A8 25EF0A78 */  addiu      $t7, $t7, %lo(D_800B0A78)
    /* 17FAC 800173AC 0003C8C0 */  sll        $t9, $v1, 3
    /* 17FB0 800173B0 02591021 */  addu       $v0, $s2, $t9
    /* 17FB4 800173B4 8C4BFFF8 */  lw         $t3, -0x8($v0)
    /* 17FB8 800173B8 246DFFFF */  addiu      $t5, $v1, -0x1
    /* 17FBC 800173BC A62D0000 */  sh         $t5, 0x0($s1)
    /* 17FC0 800173C0 86230000 */  lh         $v1, 0x0($s1)
    /* 17FC4 800173C4 AE0B0000 */  sw         $t3, 0x0($s0)
    /* 17FC8 800173C8 904CFFFC */  lbu        $t4, -0x4($v0)
    /* 17FCC 800173CC 000370C0 */  sll        $t6, $v1, 3
    /* 17FD0 800173D0 01CF2021 */  addu       $a0, $t6, $t7
    /* 17FD4 800173D4 10000006 */  b          .L800173F0
    /* 17FD8 800173D8 A20C0004 */   sb        $t4, 0x4($s0)
  .L800173DC:
    /* 17FDC 800173DC 3C19800B */  lui        $t9, %hi(D_800B0A78)
    /* 17FE0 800173E0 27390A78 */  addiu      $t9, $t9, %lo(D_800B0A78)
    /* 17FE4 800173E4 0003C0C0 */  sll        $t8, $v1, 3
    /* 17FE8 800173E8 03192021 */  addu       $a0, $t8, $t9
    /* 17FEC 800173EC 26100008 */  addiu      $s0, $s0, 0x8
  .L800173F0:
    /* 17FF0 800173F0 0204082B */  sltu       $at, $s0, $a0
    /* 17FF4 800173F4 5420FFE4 */  bnel       $at, $zero, .L80017388
    /* 17FF8 800173F8 920E0004 */   lbu       $t6, 0x4($s0)
  .L800173FC:
    /* 17FFC 800173FC 0C0053A7 */  jal        interruptsEnable
    /* 18000 80017400 8FA40028 */   lw        $a0, 0x28($sp)
    /* 18004 80017404 3C0A800B */  lui        $t2, %hi(D_800B09D0)
    /* 18008 80017408 254A09D0 */  addiu      $t2, $t2, %lo(D_800B09D0)
    /* 1800C 8001740C 8D480008 */  lw         $t0, 0x8($t2)
    /* 18010 80017410 3C058009 */  lui        $a1, %hi(D_8008EAA0)
    /* 18014 80017414 3C068009 */  lui        $a2, %hi(D_8008EAA4)
    /* 18018 80017418 3C098009 */  lui        $t1, %hi(D_8008EAA8)
    /* 1801C 8001741C 2529EAA8 */  addiu      $t1, $t1, %lo(D_8008EAA8)
    /* 18020 80017420 24C6EAA4 */  addiu      $a2, $a2, %lo(D_8008EAA4)
    /* 18024 80017424 24A5EAA0 */  addiu      $a1, $a1, %lo(D_8008EAA0)
    /* 18028 80017428 ACA00000 */  sw         $zero, 0x0($a1)
    /* 1802C 8001742C AD200000 */  sw         $zero, 0x0($t1)
    /* 18030 80017430 ACC00000 */  sw         $zero, 0x0($a2)
    /* 18034 80017434 24070014 */  addiu      $a3, $zero, 0x14
    /* 18038 80017438 2404FFFF */  addiu      $a0, $zero, -0x1
    /* 1803C 8001743C 01001825 */  or         $v1, $t0, $zero
    /* 18040 80017440 846B0008 */  lh         $t3, 0x8($v1)
  .L80017444:
    /* 18044 80017444 51600006 */  beql       $t3, $zero, .L80017460
    /* 18048 80017448 8462000C */   lh        $v0, 0xC($v1)
    /* 1804C 8001744C 8CAC0000 */  lw         $t4, 0x0($a1)
    /* 18050 80017450 8C6D0004 */  lw         $t5, 0x4($v1)
    /* 18054 80017454 018D7021 */  addu       $t6, $t4, $t5
    /* 18058 80017458 ACAE0000 */  sw         $t6, 0x0($a1)
    /* 1805C 8001745C 8462000C */  lh         $v0, 0xC($v1)
  .L80017460:
    /* 18060 80017460 10440005 */  beq        $v0, $a0, .L80017478
    /* 18064 80017464 00000000 */   nop
    /* 18068 80017468 00470019 */  multu      $v0, $a3
    /* 1806C 8001746C 00007812 */  mflo       $t7
    /* 18070 80017470 010F1821 */  addu       $v1, $t0, $t7
    /* 18074 80017474 00000000 */  nop
  .L80017478:
    /* 18078 80017478 5444FFF2 */  bnel       $v0, $a0, .L80017444
    /* 1807C 8001747C 846B0008 */   lh        $t3, 0x8($v1)
    /* 18080 80017480 3C18800B */  lui        $t8, %hi(D_800B0A70)
    /* 18084 80017484 93180A70 */  lbu        $t8, %lo(D_800B0A70)($t8)
    /* 18088 80017488 2B010002 */  slti       $at, $t8, 0x2
    /* 1808C 8001748C 54200026 */  bnel       $at, $zero, .L80017528
    /* 18090 80017490 8FBF0024 */   lw        $ra, 0x24($sp)
    /* 18094 80017494 8D45001C */  lw         $a1, 0x1C($t2)
    /* 18098 80017498 00A01825 */  or         $v1, $a1, $zero
    /* 1809C 8001749C 84790008 */  lh         $t9, 0x8($v1)
  .L800174A0:
    /* 180A0 800174A0 53200006 */  beql       $t9, $zero, .L800174BC
    /* 180A4 800174A4 8462000C */   lh        $v0, 0xC($v1)
    /* 180A8 800174A8 8CCB0000 */  lw         $t3, 0x0($a2)
    /* 180AC 800174AC 8C6C0004 */  lw         $t4, 0x4($v1)
    /* 180B0 800174B0 016C6821 */  addu       $t5, $t3, $t4
    /* 180B4 800174B4 ACCD0000 */  sw         $t5, 0x0($a2)
    /* 180B8 800174B8 8462000C */  lh         $v0, 0xC($v1)
  .L800174BC:
    /* 180BC 800174BC 10440005 */  beq        $v0, $a0, .L800174D4
    /* 180C0 800174C0 00000000 */   nop
    /* 180C4 800174C4 00470019 */  multu      $v0, $a3
    /* 180C8 800174C8 00007012 */  mflo       $t6
    /* 180CC 800174CC 00AE1821 */  addu       $v1, $a1, $t6
    /* 180D0 800174D0 00000000 */  nop
  .L800174D4:
    /* 180D4 800174D4 5444FFF2 */  bnel       $v0, $a0, .L800174A0
    /* 180D8 800174D8 84790008 */   lh        $t9, 0x8($v1)
    /* 180DC 800174DC 8D450030 */  lw         $a1, 0x30($t2)
    /* 180E0 800174E0 00A01825 */  or         $v1, $a1, $zero
    /* 180E4 800174E4 846F0008 */  lh         $t7, 0x8($v1)
  .L800174E8:
    /* 180E8 800174E8 51E00006 */  beql       $t7, $zero, .L80017504
    /* 180EC 800174EC 8462000C */   lh        $v0, 0xC($v1)
    /* 180F0 800174F0 8D380000 */  lw         $t8, 0x0($t1)
    /* 180F4 800174F4 8C790004 */  lw         $t9, 0x4($v1)
    /* 180F8 800174F8 03195821 */  addu       $t3, $t8, $t9
    /* 180FC 800174FC AD2B0000 */  sw         $t3, 0x0($t1)
    /* 18100 80017500 8462000C */  lh         $v0, 0xC($v1)
  .L80017504:
    /* 18104 80017504 10440005 */  beq        $v0, $a0, .L8001751C
    /* 18108 80017508 00000000 */   nop
    /* 1810C 8001750C 00470019 */  multu      $v0, $a3
    /* 18110 80017510 00006012 */  mflo       $t4
    /* 18114 80017514 00AC1821 */  addu       $v1, $a1, $t4
    /* 18118 80017518 00000000 */  nop
  .L8001751C:
    /* 1811C 8001751C 5444FFF2 */  bnel       $v0, $a0, .L800174E8
    /* 18120 80017520 846F0008 */   lh        $t7, 0x8($v1)
    /* 18124 80017524 8FBF0024 */  lw         $ra, 0x24($sp)
  .L80017528:
    /* 18128 80017528 8FB00018 */  lw         $s0, 0x18($sp)
    /* 1812C 8001752C 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 18130 80017530 8FB20020 */  lw         $s2, 0x20($sp)
    /* 18134 80017534 03E00008 */  jr         $ra
    /* 18138 80017538 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel mmTick

/* Finds the slot of an address and frees it. */
glabel mmFreeNow
    /* 1813C 8001753C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 18140 80017540 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 18144 80017544 0C005D84 */  jal        mmFindPool
    /* 18148 80017548 AFA40020 */   sw        $a0, 0x20($sp)
    /* 1814C 8001754C 2406FFFF */  addiu      $a2, $zero, -0x1
    /* 18150 80017550 8FA40020 */  lw         $a0, 0x20($sp)
    /* 18154 80017554 1046001B */  beq        $v0, $a2, .L800175C4
    /* 18158 80017558 AFA20018 */   sw        $v0, 0x18($sp)
    /* 1815C 8001755C 24070014 */  addiu      $a3, $zero, 0x14
    /* 18160 80017560 00470019 */  multu      $v0, $a3
    /* 18164 80017564 3C03800B */  lui        $v1, %hi(D_800B09D8)
    /* 18168 80017568 00002825 */  or         $a1, $zero, $zero
    /* 1816C 8001756C 00007012 */  mflo       $t6
    /* 18170 80017570 006E1821 */  addu       $v1, $v1, $t6
    /* 18174 80017574 8C6309D8 */  lw         $v1, %lo(D_800B09D8)($v1)
  .L80017578:
    /* 18178 80017578 00A70019 */  multu      $a1, $a3
    /* 1817C 8001757C 00007812 */  mflo       $t7
    /* 18180 80017580 01E31021 */  addu       $v0, $t7, $v1
    /* 18184 80017584 8C580000 */  lw         $t8, 0x0($v0)
    /* 18188 80017588 5498000C */  bnel       $a0, $t8, .L800175BC
    /* 1818C 8001758C 8445000C */   lh        $a1, 0xC($v0)
    /* 18190 80017590 84430008 */  lh         $v1, 0x8($v0)
    /* 18194 80017594 24010001 */  addiu      $at, $zero, 0x1
    /* 18198 80017598 10610003 */  beq        $v1, $at, .L800175A8
    /* 1819C 8001759C 24010004 */   addiu     $at, $zero, 0x4
    /* 181A0 800175A0 54610009 */  bnel       $v1, $at, .L800175C8
    /* 181A4 800175A4 8FBF0014 */   lw        $ra, 0x14($sp)
  .L800175A8:
    /* 181A8 800175A8 0C005D9D */  jal        mmFreeSlot
    /* 181AC 800175AC 8FA40018 */   lw        $a0, 0x18($sp)
    /* 181B0 800175B0 10000005 */  b          .L800175C8
    /* 181B4 800175B4 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 181B8 800175B8 8445000C */  lh         $a1, 0xC($v0)
  .L800175BC:
    /* 181BC 800175BC 14A6FFEE */  bne        $a1, $a2, .L80017578
    /* 181C0 800175C0 00000000 */   nop
  .L800175C4:
    /* 181C4 800175C4 8FBF0014 */  lw         $ra, 0x14($sp)
  .L800175C8:
    /* 181C8 800175C8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 181CC 800175CC 03E00008 */  jr         $ra
    /* 181D0 800175D0 00000000 */   nop
endlabel mmFreeNow

/* DKR 79% (mempool_free_queue). */
glabel mmFreeQueue
    /* 181D4 800175D4 3C05800B */  lui        $a1, %hi(D_800B1798)
    /* 181D8 800175D8 24A51798 */  addiu      $a1, $a1, %lo(D_800B1798)
    /* 181DC 800175DC 84A20000 */  lh         $v0, 0x0($a1)
    /* 181E0 800175E0 3C0F800B */  lui        $t7, %hi(D_800B0A78)
    /* 181E4 800175E4 25EF0A78 */  addiu      $t7, $t7, %lo(D_800B0A78)
    /* 181E8 800175E8 000270C0 */  sll        $t6, $v0, 3
    /* 181EC 800175EC 01CF1821 */  addu       $v1, $t6, $t7
    /* 181F0 800175F0 AC640000 */  sw         $a0, 0x0($v1)
    /* 181F4 800175F4 3C18800B */  lui        $t8, %hi(D_800B179C)
    /* 181F8 800175F8 8F18179C */  lw         $t8, %lo(D_800B179C)($t8)
    /* 181FC 800175FC 24590001 */  addiu      $t9, $v0, 0x1
    /* 18200 80017600 A4B90000 */  sh         $t9, 0x0($a1)
    /* 18204 80017604 A0780004 */  sb         $t8, 0x4($v1)
    /* 18208 80017608 03E00008 */  jr         $ra
    /* 1820C 8001760C 00000000 */   nop
endlabel mmFreeQueue

/* Which heap holds this address? */
glabel mmFindPool
    /* 18210 80017610 00803025 */  or         $a2, $a0, $zero
    /* 18214 80017614 3C02800B */  lui        $v0, %hi(D_800B0A70)
    /* 18218 80017618 90420A70 */  lbu        $v0, %lo(D_800B0A70)($v0)
    /* 1821C 8001761C 3C04800B */  lui        $a0, %hi(D_800B09D0)
    /* 18220 80017620 248409D0 */  addiu      $a0, $a0, %lo(D_800B09D0)
    /* 18224 80017624 18400010 */  blez       $v0, .L80017668
    /* 18228 80017628 00001825 */   or        $v1, $zero, $zero
  .L8001762C:
    /* 1822C 8001762C 8C850008 */  lw         $a1, 0x8($a0)
    /* 18230 80017630 00A6082B */  sltu       $at, $a1, $a2
    /* 18234 80017634 50200009 */  beql       $at, $zero, .L8001765C
    /* 18238 80017638 24630001 */   addiu     $v1, $v1, 0x1
    /* 1823C 8001763C 8C8E000C */  lw         $t6, 0xC($a0)
    /* 18240 80017640 01C57821 */  addu       $t7, $t6, $a1
    /* 18244 80017644 00CF082B */  sltu       $at, $a2, $t7
    /* 18248 80017648 50200004 */  beql       $at, $zero, .L8001765C
    /* 1824C 8001764C 24630001 */   addiu     $v1, $v1, 0x1
    /* 18250 80017650 03E00008 */  jr         $ra
    /* 18254 80017654 00601025 */   or        $v0, $v1, $zero
    /* 18258 80017658 24630001 */  addiu      $v1, $v1, 0x1
  .L8001765C:
    /* 1825C 8001765C 0062082A */  slt        $at, $v1, $v0
    /* 18260 80017660 1420FFF2 */  bnez       $at, .L8001762C
    /* 18264 80017664 24840014 */   addiu     $a0, $a0, 0x14
  .L80017668:
    /* 18268 80017668 2402FFFF */  addiu      $v0, $zero, -0x1
    /* 1826C 8001766C 03E00008 */  jr         $ra
    /* 18270 80017670 00000000 */   nop
endlabel mmFindPool

/* Marks a slot free and joins it with free neighbours. */
glabel mmFreeSlot
    /* 18274 80017674 240B0014 */  addiu      $t3, $zero, 0x14
    /* 18278 80017678 008B0019 */  multu      $a0, $t3
    /* 1827C 8001767C 3C0F800B */  lui        $t7, %hi(D_800B09D0)
    /* 18280 80017680 25EF09D0 */  addiu      $t7, $t7, %lo(D_800B09D0)
    /* 18284 80017684 240CFFFF */  addiu      $t4, $zero, -0x1
    /* 18288 80017688 00007012 */  mflo       $t6
    /* 1828C 8001768C 01CF1821 */  addu       $v1, $t6, $t7
    /* 18290 80017690 8C620008 */  lw         $v0, 0x8($v1)
    /* 18294 80017694 00AB0019 */  multu      $a1, $t3
    /* 18298 80017698 0000C012 */  mflo       $t8
    /* 1829C 8001769C 03023821 */  addu       $a3, $t8, $v0
    /* 182A0 800176A0 A4E00008 */  sh         $zero, 0x8($a3)
    /* 182A4 800176A4 8CEA0004 */  lw         $t2, 0x4($a3)
    /* 182A8 800176A8 8C6F0010 */  lw         $t7, 0x10($v1)
    /* 182AC 800176AC 84E6000C */  lh         $a2, 0xC($a3)
    /* 182B0 800176B0 84E8000A */  lh         $t0, 0xA($a3)
    /* 182B4 800176B4 01EAC023 */  subu       $t8, $t7, $t2
    /* 182B8 800176B8 10CC0019 */  beq        $a2, $t4, .L80017720
    /* 182BC 800176BC AC780010 */   sw        $t8, 0x10($v1)
    /* 182C0 800176C0 00CB0019 */  multu      $a2, $t3
    /* 182C4 800176C4 0000C812 */  mflo       $t9
    /* 182C8 800176C8 03222021 */  addu       $a0, $t9, $v0
    /* 182CC 800176CC 848D0008 */  lh         $t5, 0x8($a0)
    /* 182D0 800176D0 15A00013 */  bnez       $t5, .L80017720
    /* 182D4 800176D4 00000000 */   nop
    /* 182D8 800176D8 8CEE0004 */  lw         $t6, 0x4($a3)
    /* 182DC 800176DC 8C8F0004 */  lw         $t7, 0x4($a0)
    /* 182E0 800176E0 01CFC021 */  addu       $t8, $t6, $t7
    /* 182E4 800176E4 ACF80004 */  sw         $t8, 0x4($a3)
    /* 182E8 800176E8 8489000C */  lh         $t1, 0xC($a0)
    /* 182EC 800176EC 112C0005 */  beq        $t1, $t4, .L80017704
    /* 182F0 800176F0 A4E9000C */   sh        $t1, 0xC($a3)
    /* 182F4 800176F4 012B0019 */  multu      $t1, $t3
    /* 182F8 800176F8 0000C812 */  mflo       $t9
    /* 182FC 800176FC 00596821 */  addu       $t5, $v0, $t9
    /* 18300 80017700 A5A5000A */  sh         $a1, 0xA($t5)
  .L80017704:
    /* 18304 80017704 8C6E0004 */  lw         $t6, 0x4($v1)
    /* 18308 80017708 25CFFFFF */  addiu      $t7, $t6, -0x1
    /* 1830C 8001770C 01EB0019 */  multu      $t7, $t3
    /* 18310 80017710 AC6F0004 */  sw         $t7, 0x4($v1)
    /* 18314 80017714 0000C812 */  mflo       $t9
    /* 18318 80017718 00596821 */  addu       $t5, $v0, $t9
    /* 1831C 8001771C A5A6000E */  sh         $a2, 0xE($t5)
  .L80017720:
    /* 18320 80017720 110C0019 */  beq        $t0, $t4, .L80017788
    /* 18324 80017724 00000000 */   nop
    /* 18328 80017728 010B0019 */  multu      $t0, $t3
    /* 1832C 8001772C 00007012 */  mflo       $t6
    /* 18330 80017730 01C22021 */  addu       $a0, $t6, $v0
    /* 18334 80017734 848F0008 */  lh         $t7, 0x8($a0)
    /* 18338 80017738 15E00013 */  bnez       $t7, .L80017788
    /* 1833C 8001773C 00000000 */   nop
    /* 18340 80017740 8C980004 */  lw         $t8, 0x4($a0)
    /* 18344 80017744 8CF90004 */  lw         $t9, 0x4($a3)
    /* 18348 80017748 03196821 */  addu       $t5, $t8, $t9
    /* 1834C 8001774C AC8D0004 */  sw         $t5, 0x4($a0)
    /* 18350 80017750 84E9000C */  lh         $t1, 0xC($a3)
    /* 18354 80017754 112C0005 */  beq        $t1, $t4, .L8001776C
    /* 18358 80017758 A489000C */   sh        $t1, 0xC($a0)
    /* 1835C 8001775C 012B0019 */  multu      $t1, $t3
    /* 18360 80017760 00007012 */  mflo       $t6
    /* 18364 80017764 004E7821 */  addu       $t7, $v0, $t6
    /* 18368 80017768 A5E8000A */  sh         $t0, 0xA($t7)
  .L8001776C:
    /* 1836C 8001776C 8C780004 */  lw         $t8, 0x4($v1)
    /* 18370 80017770 2719FFFF */  addiu      $t9, $t8, -0x1
    /* 18374 80017774 032B0019 */  multu      $t9, $t3
    /* 18378 80017778 AC790004 */  sw         $t9, 0x4($v1)
    /* 1837C 8001777C 00007012 */  mflo       $t6
    /* 18380 80017780 004E7821 */  addu       $t7, $v0, $t6
    /* 18384 80017784 A5E5000E */  sh         $a1, 0xE($t7)
  .L80017788:
    /* 18388 80017788 03E00008 */  jr         $ra
    /* 1838C 8001778C 00000000 */   nop
endlabel mmFreeSlot

/* first word of a heap's 20-byte record at D_800B09D8; no caller */
glabel mmGetPoolField0
    /* 18390 80017790 AFA50004 */  sw         $a1, 0x4($sp)
    /* 18394 80017794 00047080 */  sll        $t6, $a0, 2
    /* 18398 80017798 01C47021 */  addu       $t6, $t6, $a0
    /* 1839C 8001779C 000E7080 */  sll        $t6, $t6, 2
    /* 183A0 800177A0 3C02800B */  lui        $v0, %hi(D_800B09D8)
    /* 183A4 800177A4 004E1021 */  addu       $v0, $v0, $t6
    /* 183A8 800177A8 8C4209D8 */  lw         $v0, %lo(D_800B09D8)($v0)
    /* 183AC 800177AC 03E00008 */  jr         $ra
    /* 183B0 800177B0 00000000 */   nop
endlabel mmGetPoolField0

/* Gives the first part of a slot to a new owner and makes a slot from the rest. */
glabel mmSplitSlot
    /* 183B4 800177B4 240B0014 */  addiu      $t3, $zero, 0x14
    /* 183B8 800177B8 008B0019 */  multu      $a0, $t3
    /* 183BC 800177BC 3C0F800B */  lui        $t7, %hi(D_800B09D0)
    /* 183C0 800177C0 25EF09D0 */  addiu      $t7, $t7, %lo(D_800B09D0)
    /* 183C4 800177C4 00007012 */  mflo       $t6
    /* 183C8 800177C8 01CF1821 */  addu       $v1, $t6, $t7
    /* 183CC 800177CC 8C620008 */  lw         $v0, 0x8($v1)
    /* 183D0 800177D0 00AB0019 */  multu      $a1, $t3
    /* 183D4 800177D4 0000C012 */  mflo       $t8
    /* 183D8 800177D8 00584021 */  addu       $t0, $v0, $t8
    /* 183DC 800177DC 8D090004 */  lw         $t1, 0x4($t0)
    /* 183E0 800177E0 A5070008 */  sh         $a3, 0x8($t0)
    /* 183E4 800177E4 AD060004 */  sw         $a2, 0x4($t0)
    /* 183E8 800177E8 8FB90014 */  lw         $t9, 0x14($sp)
    /* 183EC 800177EC 00C9082A */  slt        $at, $a2, $t1
    /* 183F0 800177F0 10200033 */  beqz       $at, .L800178C0
    /* 183F4 800177F4 AD190010 */   sw        $t9, 0x10($t0)
    /* 183F8 800177F8 8504000C */  lh         $a0, 0xC($t0)
    /* 183FC 800177FC 240CFFFF */  addiu      $t4, $zero, -0x1
    /* 18400 80017800 508C0014 */  beql       $a0, $t4, .L80017854
    /* 18404 80017804 8C6A0004 */   lw        $t2, 0x4($v1)
    /* 18408 80017808 008B0019 */  multu      $a0, $t3
    /* 1840C 8001780C 8FAF0010 */  lw         $t7, 0x10($sp)
    /* 18410 80017810 00006812 */  mflo       $t5
    /* 18414 80017814 01A23821 */  addu       $a3, $t5, $v0
    /* 18418 80017818 84EE0008 */  lh         $t6, 0x8($a3)
    /* 1841C 8001781C 55C0000D */  bnel       $t6, $zero, .L80017854
    /* 18420 80017820 8C6A0004 */   lw        $t2, 0x4($v1)
    /* 18424 80017824 55E0000B */  bnel       $t7, $zero, .L80017854
    /* 18428 80017828 8C6A0004 */   lw        $t2, 0x4($v1)
    /* 1842C 8001782C 8CED0004 */  lw         $t5, 0x4($a3)
    /* 18430 80017830 8D180000 */  lw         $t8, 0x0($t0)
    /* 18434 80017834 00801025 */  or         $v0, $a0, $zero
    /* 18438 80017838 01A97021 */  addu       $t6, $t5, $t1
    /* 1843C 8001783C 01C67823 */  subu       $t7, $t6, $a2
    /* 18440 80017840 0306C821 */  addu       $t9, $t8, $a2
    /* 18444 80017844 ACF90000 */  sw         $t9, 0x0($a3)
    /* 18448 80017848 03E00008 */  jr         $ra
    /* 1844C 8001784C ACEF0004 */   sw        $t7, 0x4($a3)
    /* 18450 80017850 8C6A0004 */  lw         $t2, 0x4($v1)
  .L80017854:
    /* 18454 80017854 014B0019 */  multu      $t2, $t3
    /* 18458 80017858 254D0001 */  addiu      $t5, $t2, 0x1
    /* 1845C 8001785C 0000C012 */  mflo       $t8
    /* 18460 80017860 0302C821 */  addu       $t9, $t8, $v0
    /* 18464 80017864 8724000E */  lh         $a0, 0xE($t9)
    /* 18468 80017868 AC6D0004 */  sw         $t5, 0x4($v1)
    /* 1846C 8001786C 8D0F0000 */  lw         $t7, 0x0($t0)
    /* 18470 80017870 008B0019 */  multu      $a0, $t3
    /* 18474 80017874 0126C823 */  subu       $t9, $t1, $a2
    /* 18478 80017878 01E6C021 */  addu       $t8, $t7, $a2
    /* 1847C 8001787C 00007012 */  mflo       $t6
    /* 18480 80017880 004E3821 */  addu       $a3, $v0, $t6
    /* 18484 80017884 ACF80000 */  sw         $t8, 0x0($a3)
    /* 18488 80017888 ACF90004 */  sw         $t9, 0x4($a3)
    /* 1848C 8001788C 8FAD0010 */  lw         $t5, 0x10($sp)
    /* 18490 80017890 A4ED0008 */  sh         $t5, 0x8($a3)
    /* 18494 80017894 8509000C */  lh         $t1, 0xC($t0)
    /* 18498 80017898 A4E5000A */  sh         $a1, 0xA($a3)
    /* 1849C 8001789C A4E9000C */  sh         $t1, 0xC($a3)
    /* 184A0 800178A0 112C0005 */  beq        $t1, $t4, .L800178B8
    /* 184A4 800178A4 A504000C */   sh        $a0, 0xC($t0)
    /* 184A8 800178A8 012B0019 */  multu      $t1, $t3
    /* 184AC 800178AC 00007012 */  mflo       $t6
    /* 184B0 800178B0 004E7821 */  addu       $t7, $v0, $t6
    /* 184B4 800178B4 A5E4000A */  sh         $a0, 0xA($t7)
  .L800178B8:
    /* 184B8 800178B8 03E00008 */  jr         $ra
    /* 184BC 800178BC 00801025 */   or        $v0, $a0, $zero
  .L800178C0:
    /* 184C0 800178C0 00A01025 */  or         $v0, $a1, $zero
    /* 184C4 800178C4 03E00008 */  jr         $ra
    /* 184C8 800178C8 00000000 */   nop
endlabel mmSplitSlot

/* Same as mmSplitSlot, but takes the end of the slot. */
glabel mmSplitSlotTop
    /* 184CC 800178CC 240C0014 */  addiu      $t4, $zero, 0x14
    /* 184D0 800178D0 008C0019 */  multu      $a0, $t4
    /* 184D4 800178D4 3C0F800B */  lui        $t7, %hi(D_800B09D0)
    /* 184D8 800178D8 25EF09D0 */  addiu      $t7, $t7, %lo(D_800B09D0)
    /* 184DC 800178DC 00007012 */  mflo       $t6
    /* 184E0 800178E0 01CF1821 */  addu       $v1, $t6, $t7
    /* 184E4 800178E4 8C620008 */  lw         $v0, 0x8($v1)
    /* 184E8 800178E8 00AC0019 */  multu      $a1, $t4
    /* 184EC 800178EC 0000C012 */  mflo       $t8
    /* 184F0 800178F0 00584021 */  addu       $t0, $v0, $t8
    /* 184F4 800178F4 8D090004 */  lw         $t1, 0x4($t0)
    /* 184F8 800178F8 A5070008 */  sh         $a3, 0x8($t0)
    /* 184FC 800178FC AD060004 */  sw         $a2, 0x4($t0)
    /* 18500 80017900 8FB90014 */  lw         $t9, 0x14($sp)
    /* 18504 80017904 00C9082A */  slt        $at, $a2, $t1
    /* 18508 80017908 10200023 */  beqz       $at, .L80017998
    /* 1850C 8001790C AD190010 */   sw        $t9, 0x10($t0)
    /* 18510 80017910 8C6A0004 */  lw         $t2, 0x4($v1)
    /* 18514 80017914 8FB80010 */  lw         $t8, 0x10($sp)
    /* 18518 80017918 0126C823 */  subu       $t9, $t1, $a2
    /* 1851C 8001791C 014C0019 */  multu      $t2, $t4
    /* 18520 80017920 254F0001 */  addiu      $t7, $t2, 0x1
    /* 18524 80017924 2401FFFF */  addiu      $at, $zero, -0x1
    /* 18528 80017928 00006812 */  mflo       $t5
    /* 1852C 8001792C 01A27021 */  addu       $t6, $t5, $v0
    /* 18530 80017930 85C4000E */  lh         $a0, 0xE($t6)
    /* 18534 80017934 AC6F0004 */  sw         $t7, 0x4($v1)
    /* 18538 80017938 AD190004 */  sw         $t9, 0x4($t0)
    /* 1853C 8001793C 008C0019 */  multu      $a0, $t4
    /* 18540 80017940 A5180008 */  sh         $t8, 0x8($t0)
    /* 18544 80017944 00006812 */  mflo       $t5
    /* 18548 80017948 004D5821 */  addu       $t3, $v0, $t5
    /* 1854C 8001794C A5670008 */  sh         $a3, 0x8($t3)
    /* 18550 80017950 8D0E0000 */  lw         $t6, 0x0($t0)
    /* 18554 80017954 AD660004 */  sw         $a2, 0x4($t3)
    /* 18558 80017958 01C97821 */  addu       $t7, $t6, $t1
    /* 1855C 8001795C 01E6C023 */  subu       $t8, $t7, $a2
    /* 18560 80017960 AD780000 */  sw         $t8, 0x0($t3)
    /* 18564 80017964 8FB90014 */  lw         $t9, 0x14($sp)
    /* 18568 80017968 AD790010 */  sw         $t9, 0x10($t3)
    /* 1856C 8001796C 8509000C */  lh         $t1, 0xC($t0)
    /* 18570 80017970 A565000A */  sh         $a1, 0xA($t3)
    /* 18574 80017974 A569000C */  sh         $t1, 0xC($t3)
    /* 18578 80017978 11210005 */  beq        $t1, $at, .L80017990
    /* 1857C 8001797C A504000C */   sh        $a0, 0xC($t0)
    /* 18580 80017980 012C0019 */  multu      $t1, $t4
    /* 18584 80017984 00006812 */  mflo       $t5
    /* 18588 80017988 004D7021 */  addu       $t6, $v0, $t5
    /* 1858C 8001798C A5C4000A */  sh         $a0, 0xA($t6)
  .L80017990:
    /* 18590 80017990 03E00008 */  jr         $ra
    /* 18594 80017994 00801025 */   or        $v0, $a0, $zero
  .L80017998:
    /* 18598 80017998 00A01025 */  or         $v0, $a1, $zero
    /* 1859C 8001799C 03E00008 */  jr         $ra
    /* 185A0 800179A0 00000000 */   nop
endlabel mmSplitSlotTop

/* rounds an address up to 16 */
glabel mmAlign16
    /* 185A4 800179A4 3083000F */  andi       $v1, $a0, 0xF
    /* 185A8 800179A8 58600004 */  blezl      $v1, .L800179BC
    /* 185AC 800179AC 00801025 */   or        $v0, $a0, $zero
    /* 185B0 800179B0 00832023 */  subu       $a0, $a0, $v1
    /* 185B4 800179B4 24840010 */  addiu      $a0, $a0, 0x10
    /* 185B8 800179B8 00801025 */  or         $v0, $a0, $zero
  .L800179BC:
    /* 185BC 800179BC 03E00008 */  jr         $ra
    /* 185C0 800179C0 00000000 */   nop
endlabel mmAlign16

glabel mmAlign8
    /* 185C4 800179C4 30830007 */  andi       $v1, $a0, 0x7
    /* 185C8 800179C8 58600004 */  blezl      $v1, .L800179DC
    /* 185CC 800179CC 00801025 */   or        $v0, $a0, $zero
    /* 185D0 800179D0 00832023 */  subu       $a0, $a0, $v1
    /* 185D4 800179D4 24840008 */  addiu      $a0, $a0, 0x8
    /* 185D8 800179D8 00801025 */  or         $v0, $a0, $zero
  .L800179DC:
    /* 185DC 800179DC 03E00008 */  jr         $ra
    /* 185E0 800179E0 00000000 */   nop
endlabel mmAlign8

glabel mmAlign4
    /* 185E4 800179E4 30830003 */  andi       $v1, $a0, 0x3
    /* 185E8 800179E8 58600004 */  blezl      $v1, .L800179FC
    /* 185EC 800179EC 00801025 */   or        $v0, $a0, $zero
    /* 185F0 800179F0 00832023 */  subu       $a0, $a0, $v1
    /* 185F4 800179F4 24840004 */  addiu      $a0, $a0, 0x4
    /* 185F8 800179F8 00801025 */  or         $v0, $a0, $zero
  .L800179FC:
    /* 185FC 800179FC 03E00008 */  jr         $ra
    /* 18600 80017A00 00000000 */   nop
endlabel mmAlign4

/* rounds an address up to 2 */
glabel mmAlign2
    /* 18604 80017A04 30830001 */  andi       $v1, $a0, 0x1
    /* 18608 80017A08 58600004 */  blezl      $v1, .L80017A1C
    /* 1860C 80017A0C 00801025 */   or        $v0, $a0, $zero
    /* 18610 80017A10 00832023 */  subu       $a0, $a0, $v1
    /* 18614 80017A14 24840002 */  addiu      $a0, $a0, 0x2
    /* 18618 80017A18 00801025 */  or         $v0, $a0, $zero
  .L80017A1C:
    /* 1861C 80017A1C 03E00008 */  jr         $ra
    /* 18620 80017A20 00000000 */   nop
endlabel mmAlign2

/* Prints " mem %dk/%dk ... slot %d/%d ...". */
glabel mmPrintStats
    /* 18624 80017A24 27BDFFC0 */  addiu      $sp, $sp, -0x40
    /* 18628 80017A28 3C02800B */  lui        $v0, %hi(D_800B09D0)
    /* 1862C 80017A2C 244209D0 */  addiu      $v0, $v0, %lo(D_800B09D0)
    /* 18630 80017A30 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 18634 80017A34 AFA40040 */  sw         $a0, 0x40($sp)
    /* 18638 80017A38 3C058009 */  lui        $a1, %hi(D_8008EAA0)
    /* 1863C 80017A3C 8CA5EAA0 */  lw         $a1, %lo(D_8008EAA0)($a1)
    /* 18640 80017A40 8C46000C */  lw         $a2, 0xC($v0)
    /* 18644 80017A44 3C078009 */  lui        $a3, %hi(D_8008EAA4)
    /* 18648 80017A48 8CE7EAA4 */  lw         $a3, %lo(D_8008EAA4)($a3)
    /* 1864C 80017A4C 8C590020 */  lw         $t9, 0x20($v0)
    /* 18650 80017A50 3C098009 */  lui        $t1, %hi(D_8008EAA8)
    /* 18654 80017A54 8D29EAA8 */  lw         $t1, %lo(D_8008EAA8)($t1)
    /* 18658 80017A58 8C4B0034 */  lw         $t3, 0x34($v0)
    /* 1865C 80017A5C 8C4D0004 */  lw         $t5, 0x4($v0)
    /* 18660 80017A60 3C04800A */  lui        $a0, %hi(D_800991E0)
    /* 18664 80017A64 248491E0 */  addiu      $a0, $a0, %lo(D_800991E0)
    /* 18668 80017A68 04A10003 */  bgez       $a1, .L80017A78
    /* 1866C 80017A6C 00057283 */   sra       $t6, $a1, 10
    /* 18670 80017A70 24A103FF */  addiu      $at, $a1, 0x3FF
    /* 18674 80017A74 00017283 */  sra        $t6, $at, 10
  .L80017A78:
    /* 18678 80017A78 01C02825 */  or         $a1, $t6, $zero
    /* 1867C 80017A7C 04C10003 */  bgez       $a2, .L80017A8C
    /* 18680 80017A80 00067A83 */   sra       $t7, $a2, 10
    /* 18684 80017A84 24C103FF */  addiu      $at, $a2, 0x3FF
    /* 18688 80017A88 00017A83 */  sra        $t7, $at, 10
  .L80017A8C:
    /* 1868C 80017A8C 01E03025 */  or         $a2, $t7, $zero
    /* 18690 80017A90 04E10003 */  bgez       $a3, .L80017AA0
    /* 18694 80017A94 0007C283 */   sra       $t8, $a3, 10
    /* 18698 80017A98 24E103FF */  addiu      $at, $a3, 0x3FF
    /* 1869C 80017A9C 0001C283 */  sra        $t8, $at, 10
  .L80017AA0:
    /* 186A0 80017AA0 03003825 */  or         $a3, $t8, $zero
    /* 186A4 80017AA4 07210003 */  bgez       $t9, .L80017AB4
    /* 186A8 80017AA8 00194283 */   sra       $t0, $t9, 10
    /* 186AC 80017AAC 272103FF */  addiu      $at, $t9, 0x3FF
    /* 186B0 80017AB0 00014283 */  sra        $t0, $at, 10
  .L80017AB4:
    /* 186B4 80017AB4 AFA80010 */  sw         $t0, 0x10($sp)
    /* 186B8 80017AB8 05210003 */  bgez       $t1, .L80017AC8
    /* 186BC 80017ABC 00095283 */   sra       $t2, $t1, 10
    /* 186C0 80017AC0 252103FF */  addiu      $at, $t1, 0x3FF
    /* 186C4 80017AC4 00015283 */  sra        $t2, $at, 10
  .L80017AC8:
    /* 186C8 80017AC8 8C480028 */  lw         $t0, 0x28($v0)
    /* 186CC 80017ACC 8C59002C */  lw         $t9, 0x2C($v0)
    /* 186D0 80017AD0 8C580014 */  lw         $t8, 0x14($v0)
    /* 186D4 80017AD4 8C4F0018 */  lw         $t7, 0x18($v0)
    /* 186D8 80017AD8 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 186DC 80017ADC AFAA0014 */  sw         $t2, 0x14($sp)
    /* 186E0 80017AE0 05610003 */  bgez       $t3, .L80017AF0
    /* 186E4 80017AE4 000B6283 */   sra       $t4, $t3, 10
    /* 186E8 80017AE8 256103FF */  addiu      $at, $t3, 0x3FF
    /* 186EC 80017AEC 00016283 */  sra        $t4, $at, 10
  .L80017AF0:
    /* 186F0 80017AF0 AFAC0018 */  sw         $t4, 0x18($sp)
    /* 186F4 80017AF4 AFAD001C */  sw         $t5, 0x1C($sp)
    /* 186F8 80017AF8 AFA80030 */  sw         $t0, 0x30($sp)
    /* 186FC 80017AFC AFB9002C */  sw         $t9, 0x2C($sp)
    /* 18700 80017B00 AFB80028 */  sw         $t8, 0x28($sp)
    /* 18704 80017B04 AFAF0024 */  sw         $t7, 0x24($sp)
    /* 18708 80017B08 0C0182C8 */  jal        diPrintf
    /* 1870C 80017B0C AFAE0020 */   sw        $t6, 0x20($sp)
    /* 18710 80017B10 3C098009 */  lui        $t1, %hi(D_8008EAA0)
    /* 18714 80017B14 3C0A8009 */  lui        $t2, %hi(D_8008EAA4)
    /* 18718 80017B18 8D4AEAA4 */  lw         $t2, %lo(D_8008EAA4)($t2)
    /* 1871C 80017B1C 8D29EAA0 */  lw         $t1, %lo(D_8008EAA0)($t1)
    /* 18720 80017B20 3C0C8009 */  lui        $t4, %hi(D_8008EAA8)
    /* 18724 80017B24 8D8CEAA8 */  lw         $t4, %lo(D_8008EAA8)($t4)
    /* 18728 80017B28 012A5821 */  addu       $t3, $t1, $t2
    /* 1872C 80017B2C 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 18730 80017B30 016C1021 */  addu       $v0, $t3, $t4
    /* 18734 80017B34 03E00008 */  jr         $ra
    /* 18738 80017B38 27BD0040 */   addiu     $sp, $sp, 0x40
endlabel mmPrintStats

/* Allocates "mm:audioheap". */
glabel mmAudioHeapInit
    /* 1873C 80017B3C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 18740 80017B40 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 18744 80017B44 AFA40020 */  sw         $a0, 0x20($sp)
    /* 18748 80017B48 AFA50024 */  sw         $a1, 0x24($sp)
    /* 1874C 80017B4C 00C03825 */  or         $a3, $a2, $zero
    /* 18750 80017B50 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 18754 80017B54 2401FFF0 */  addiu      $at, $zero, -0x10
    /* 18758 80017B58 3C06800A */  lui        $a2, %hi(D_80099218)
    /* 1875C 80017B5C 00EE0019 */  multu      $a3, $t6
    /* 18760 80017B60 24C69218 */  addiu      $a2, $a2, %lo(D_80099218)
    /* 18764 80017B64 2405000B */  addiu      $a1, $zero, 0xB
    /* 18768 80017B68 00003812 */  mflo       $a3
    /* 1876C 80017B6C 24E7000F */  addiu      $a3, $a3, 0xF
    /* 18770 80017B70 00E17824 */  and        $t7, $a3, $at
    /* 18774 80017B74 25E40010 */  addiu      $a0, $t7, 0x10
    /* 18778 80017B78 0C005AAA */  jal        mmAlloc
    /* 1877C 80017B7C AFA40028 */   sw        $a0, 0x28($sp)
    /* 18780 80017B80 8FA50028 */  lw         $a1, 0x28($sp)
    /* 18784 80017B84 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 18788 80017B88 0C01F3F8 */  jal        bzero
    /* 1878C 80017B8C 00402025 */   or        $a0, $v0, $zero
    /* 18790 80017B90 0C005E69 */  jal        mmAlign16
    /* 18794 80017B94 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 18798 80017B98 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 1879C 80017B9C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 187A0 80017BA0 03E00008 */  jr         $ra
    /* 187A4 80017BA4 00000000 */   nop
endlabel mmAudioHeapInit

/* Allocates "mm:audioheap". */
glabel mmAudioHeapReset
    /* 187A8 80017BA8 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 187AC 80017BAC AFB00018 */  sw         $s0, 0x18($sp)
    /* 187B0 80017BB0 8FB00038 */  lw         $s0, 0x38($sp)
    /* 187B4 80017BB4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 187B8 80017BB8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 187BC 80017BBC AFA5002C */  sw         $a1, 0x2C($sp)
    /* 187C0 80017BC0 AFA60030 */  sw         $a2, 0x30($sp)
    /* 187C4 80017BC4 02070019 */  multu      $s0, $a3
    /* 187C8 80017BC8 2401FFF0 */  addiu      $at, $zero, -0x10
    /* 187CC 80017BCC 3C06800A */  lui        $a2, %hi(D_80099228)
    /* 187D0 80017BD0 24C69228 */  addiu      $a2, $a2, %lo(D_80099228)
    /* 187D4 80017BD4 2405000B */  addiu      $a1, $zero, 0xB
    /* 187D8 80017BD8 00008012 */  mflo       $s0
    /* 187DC 80017BDC 2610000F */  addiu      $s0, $s0, 0xF
    /* 187E0 80017BE0 02017024 */  and        $t6, $s0, $at
    /* 187E4 80017BE4 25D00010 */  addiu      $s0, $t6, 0x10
    /* 187E8 80017BE8 0C005AAA */  jal        mmAlloc
    /* 187EC 80017BEC 02002025 */   or        $a0, $s0, $zero
    /* 187F0 80017BF0 AFA20024 */  sw         $v0, 0x24($sp)
    /* 187F4 80017BF4 00402025 */  or         $a0, $v0, $zero
    /* 187F8 80017BF8 0C01F3F8 */  jal        bzero
    /* 187FC 80017BFC 02002825 */   or        $a1, $s0, $zero
    /* 18800 80017C00 0C005E69 */  jal        mmAlign16
    /* 18804 80017C04 8FA40024 */   lw        $a0, 0x24($sp)
    /* 18808 80017C08 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 1880C 80017C0C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 18810 80017C10 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 18814 80017C14 03E00008 */  jr         $ra
    /* 18818 80017C18 00000000 */   nop
endlabel mmAudioHeapReset
    /* 1881C 80017C1C 00000000 */  nop
