.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Block cache over a ROM file; its (removed) debug print is "acacheInit %d,%d,%d %dbytes". */
glabel acacheInit
    /* 1740 80000B40 27BDFFB0 */  addiu      $sp, $sp, -0x50
    /* 1744 80000B44 AFB00018 */  sw         $s0, 0x18($sp)
    /* 1748 80000B48 30D000FF */  andi       $s0, $a2, 0xFF
    /* 174C 80000B4C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 1750 80000B50 AFA40050 */  sw         $a0, 0x50($sp)
    /* 1754 80000B54 AFA50054 */  sw         $a1, 0x54($sp)
    /* 1758 80000B58 AFA60058 */  sw         $a2, 0x58($sp)
    /* 175C 80000B5C AFA7005C */  sw         $a3, 0x5C($sp)
    /* 1760 80000B60 0C005E69 */  jal        mmAlign16
    /* 1764 80000B64 2404001C */   addiu     $a0, $zero, 0x1C
    /* 1768 80000B68 93AE0057 */  lbu        $t6, 0x57($sp)
    /* 176C 80000B6C 93A9005F */  lbu        $t1, 0x5F($sp)
    /* 1770 80000B70 3C057F7F */  lui        $a1, (0x7F7F7FFF >> 16)
    /* 1774 80000B74 01D00019 */  multu      $t6, $s0
    /* 1778 80000B78 0009C840 */  sll        $t9, $t1, 1
    /* 177C 80000B7C 00096880 */  sll        $t5, $t1, 2
    /* 1780 80000B80 34A57FFF */  ori        $a1, $a1, (0x7F7F7FFF & 0xFFFF)
    /* 1784 80000B84 00003025 */  or         $a2, $zero, $zero
    /* 1788 80000B88 AFA20034 */  sw         $v0, 0x34($sp)
    /* 178C 80000B8C AFB00028 */  sw         $s0, 0x28($sp)
    /* 1790 80000B90 AFA90024 */  sw         $t1, 0x24($sp)
    /* 1794 80000B94 00007812 */  mflo       $t7
    /* 1798 80000B98 004F5021 */  addu       $t2, $v0, $t7
    /* 179C 80000B9C AFAA0038 */  sw         $t2, 0x38($sp)
    /* 17A0 80000BA0 01300019 */  multu      $t1, $s0
    /* 17A4 80000BA4 0000C012 */  mflo       $t8
    /* 17A8 80000BA8 01585821 */  addu       $t3, $t2, $t8
    /* 17AC 80000BAC 01796021 */  addu       $t4, $t3, $t9
    /* 17B0 80000BB0 018D2021 */  addu       $a0, $t4, $t5
    /* 17B4 80000BB4 AFA40044 */  sw         $a0, 0x44($sp)
    /* 17B8 80000BB8 AFAC0040 */  sw         $t4, 0x40($sp)
    /* 17BC 80000BBC 0C005AAA */  jal        mmAlloc
    /* 17C0 80000BC0 AFAB003C */   sw        $t3, 0x3C($sp)
    /* 17C4 80000BC4 8FA80028 */  lw         $t0, 0x28($sp)
    /* 17C8 80000BC8 8FA90024 */  lw         $t1, 0x24($sp)
    /* 17CC 80000BCC 10400052 */  beqz       $v0, .L80000D18
    /* 17D0 80000BD0 00405025 */   or        $t2, $v0, $zero
    /* 17D4 80000BD4 93AE0053 */  lbu        $t6, 0x53($sp)
    /* 17D8 80000BD8 00003825 */  or         $a3, $zero, $zero
    /* 17DC 80000BDC 31260003 */  andi       $a2, $t1, 0x3
    /* 17E0 80000BE0 A04E0000 */  sb         $t6, 0x0($v0)
    /* 17E4 80000BE4 93AF0057 */  lbu        $t7, 0x57($sp)
    /* 17E8 80000BE8 A0500002 */  sb         $s0, 0x2($v0)
    /* 17EC 80000BEC A04F0001 */  sb         $t7, 0x1($v0)
    /* 17F0 80000BF0 93B8005F */  lbu        $t8, 0x5F($sp)
    /* 17F4 80000BF4 A0580003 */  sb         $t8, 0x3($v0)
    /* 17F8 80000BF8 8FB90060 */  lw         $t9, 0x60($sp)
    /* 17FC 80000BFC AC590018 */  sw         $t9, 0x18($v0)
    /* 1800 80000C00 8FAD0034 */  lw         $t5, 0x34($sp)
    /* 1804 80000C04 01A27021 */  addu       $t6, $t5, $v0
    /* 1808 80000C08 AC4E0008 */  sw         $t6, 0x8($v0)
    /* 180C 80000C0C 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 1810 80000C10 01E2C021 */  addu       $t8, $t7, $v0
    /* 1814 80000C14 AC58000C */  sw         $t8, 0xC($v0)
    /* 1818 80000C18 8FB9003C */  lw         $t9, 0x3C($sp)
    /* 181C 80000C1C 2418FFFF */  addiu      $t8, $zero, -0x1
    /* 1820 80000C20 8C44000C */  lw         $a0, 0xC($v0)
    /* 1824 80000C24 03226821 */  addu       $t5, $t9, $v0
    /* 1828 80000C28 AC4D0010 */  sw         $t5, 0x10($v0)
    /* 182C 80000C2C 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 1830 80000C30 0308C823 */  subu       $t9, $t8, $t0
    /* 1834 80000C34 A4590006 */  sh         $t9, 0x6($v0)
    /* 1838 80000C38 01C27821 */  addu       $t7, $t6, $v0
    /* 183C 80000C3C AC4F0014 */  sw         $t7, 0x14($v0)
    /* 1840 80000C40 19200035 */  blez       $t1, .L80000D18
    /* 1844 80000C44 A0400004 */   sb        $zero, 0x4($v0)
    /* 1848 80000C48 10C00010 */  beqz       $a2, .L80000C8C
    /* 184C 80000C4C 00C04025 */   or        $t0, $a2, $zero
    /* 1850 80000C50 00002840 */  sll        $a1, $zero, 1
    /* 1854 80000C54 00001880 */  sll        $v1, $zero, 2
    /* 1858 80000C58 2406FFFF */  addiu      $a2, $zero, -0x1
  .L80000C5C:
    /* 185C 80000C5C 8C4D0010 */  lw         $t5, 0x10($v0)
    /* 1860 80000C60 24E70001 */  addiu      $a3, $a3, 0x1
    /* 1864 80000C64 01A57021 */  addu       $t6, $t5, $a1
    /* 1868 80000C68 A5C60000 */  sh         $a2, 0x0($t6)
    /* 186C 80000C6C 8C4F0014 */  lw         $t7, 0x14($v0)
    /* 1870 80000C70 24A50002 */  addiu      $a1, $a1, 0x2
    /* 1874 80000C74 01E3C021 */  addu       $t8, $t7, $v1
    /* 1878 80000C78 AF040000 */  sw         $a0, 0x0($t8)
    /* 187C 80000C7C 00902021 */  addu       $a0, $a0, $s0
    /* 1880 80000C80 1507FFF6 */  bne        $t0, $a3, .L80000C5C
    /* 1884 80000C84 24630004 */   addiu     $v1, $v1, 0x4
    /* 1888 80000C88 10E90023 */  beq        $a3, $t1, .L80000D18
  .L80000C8C:
    /* 188C 80000C8C 2406FFFF */   addiu     $a2, $zero, -0x1
    /* 1890 80000C90 00072840 */  sll        $a1, $a3, 1
    /* 1894 80000C94 00071880 */  sll        $v1, $a3, 2
    /* 1898 80000C98 00094080 */  sll        $t0, $t1, 2
  .L80000C9C:
    /* 189C 80000C9C 8C590010 */  lw         $t9, 0x10($v0)
    /* 18A0 80000CA0 03256821 */  addu       $t5, $t9, $a1
    /* 18A4 80000CA4 A5A60000 */  sh         $a2, 0x0($t5)
    /* 18A8 80000CA8 8C4E0014 */  lw         $t6, 0x14($v0)
    /* 18AC 80000CAC 01C37821 */  addu       $t7, $t6, $v1
    /* 18B0 80000CB0 ADE40000 */  sw         $a0, 0x0($t7)
    /* 18B4 80000CB4 8C580010 */  lw         $t8, 0x10($v0)
    /* 18B8 80000CB8 00902021 */  addu       $a0, $a0, $s0
    /* 18BC 80000CBC 0305C821 */  addu       $t9, $t8, $a1
    /* 18C0 80000CC0 A7260002 */  sh         $a2, 0x2($t9)
    /* 18C4 80000CC4 8C4D0014 */  lw         $t5, 0x14($v0)
    /* 18C8 80000CC8 01A37021 */  addu       $t6, $t5, $v1
    /* 18CC 80000CCC ADC40004 */  sw         $a0, 0x4($t6)
    /* 18D0 80000CD0 8C4F0010 */  lw         $t7, 0x10($v0)
    /* 18D4 80000CD4 00902021 */  addu       $a0, $a0, $s0
    /* 18D8 80000CD8 01E5C021 */  addu       $t8, $t7, $a1
    /* 18DC 80000CDC A7060004 */  sh         $a2, 0x4($t8)
    /* 18E0 80000CE0 8C590014 */  lw         $t9, 0x14($v0)
    /* 18E4 80000CE4 03236821 */  addu       $t5, $t9, $v1
    /* 18E8 80000CE8 ADA40008 */  sw         $a0, 0x8($t5)
    /* 18EC 80000CEC 8C4E0010 */  lw         $t6, 0x10($v0)
    /* 18F0 80000CF0 00902021 */  addu       $a0, $a0, $s0
    /* 18F4 80000CF4 01C57821 */  addu       $t7, $t6, $a1
    /* 18F8 80000CF8 A5E60006 */  sh         $a2, 0x6($t7)
    /* 18FC 80000CFC 8C580014 */  lw         $t8, 0x14($v0)
    /* 1900 80000D00 24A50008 */  addiu      $a1, $a1, 0x8
    /* 1904 80000D04 0303C821 */  addu       $t9, $t8, $v1
    /* 1908 80000D08 AF24000C */  sw         $a0, 0xC($t9)
    /* 190C 80000D0C 24630010 */  addiu      $v1, $v1, 0x10
    /* 1910 80000D10 1468FFE2 */  bne        $v1, $t0, .L80000C9C
    /* 1914 80000D14 00902021 */   addu      $a0, $a0, $s0
  .L80000D18:
    /* 1918 80000D18 01401025 */  or         $v0, $t2, $zero
    /* 191C 80000D1C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 1920 80000D20 8FB00018 */  lw         $s0, 0x18($sp)
    /* 1924 80000D24 27BD0050 */  addiu      $sp, $sp, 0x50
    /* 1928 80000D28 03E00008 */  jr         $ra
    /* 192C 80000D2C 00000000 */   nop
endlabel acacheInit

/* Frees the cache made by acacheInit. */
glabel acacheFree
    /* 1930 80000D30 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 1934 80000D34 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1938 80000D38 0C005CBA */  jal        mmFree
    /* 193C 80000D3C 00000000 */   nop
    /* 1940 80000D40 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 1944 80000D44 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 1948 80000D48 03E00008 */  jr         $ra
    /* 194C 80000D4C 00000000 */   nop
endlabel acacheFree

/* Marks every slot of the cache empty; string "flush". */
glabel acacheFlush
    /* 1950 80000D50 908E0002 */  lbu        $t6, 0x2($a0)
    /* 1954 80000D54 90990003 */  lbu        $t9, 0x3($a0)
    /* 1958 80000D58 240FFFFF */  addiu      $t7, $zero, -0x1
    /* 195C 80000D5C 01EEC023 */  subu       $t8, $t7, $t6
    /* 1960 80000D60 A4980006 */  sh         $t8, 0x6($a0)
    /* 1964 80000D64 A0800004 */  sb         $zero, 0x4($a0)
    /* 1968 80000D68 1B20000C */  blez       $t9, .L80000D9C
    /* 196C 80000D6C 00001025 */   or        $v0, $zero, $zero
    /* 1970 80000D70 00001825 */  or         $v1, $zero, $zero
    /* 1974 80000D74 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 1978 80000D78 8C880010 */  lw         $t0, 0x10($a0)
  .L80000D7C:
    /* 197C 80000D7C 24420001 */  addiu      $v0, $v0, 0x1
    /* 1980 80000D80 01034821 */  addu       $t1, $t0, $v1
    /* 1984 80000D84 A5250000 */  sh         $a1, 0x0($t1)
    /* 1988 80000D88 908A0003 */  lbu        $t2, 0x3($a0)
    /* 198C 80000D8C 24630002 */  addiu      $v1, $v1, 0x2
    /* 1990 80000D90 004A082A */  slt        $at, $v0, $t2
    /* 1994 80000D94 5420FFF9 */  bnel       $at, $zero, .L80000D7C
    /* 1998 80000D98 8C880010 */   lw        $t0, 0x10($a0)
  .L80000D9C:
    /* 199C 80000D9C 03E00008 */  jr         $ra
    /* 19A0 80000DA0 00000000 */   nop
endlabel acacheFlush

/* Looks up a record in the cache, else loads a window of the file; strings "fetch %d", "in cache %d", "in load %d". */
glabel acacheFetch
    /* 19A4 80000DA4 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 19A8 80000DA8 AFB50028 */  sw         $s5, 0x28($sp)
    /* 19AC 80000DAC AFB40024 */  sw         $s4, 0x24($sp)
    /* 19B0 80000DB0 0080A025 */  or         $s4, $a0, $zero
    /* 19B4 80000DB4 00A0A825 */  or         $s5, $a1, $zero
    /* 19B8 80000DB8 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 19BC 80000DBC AFB30020 */  sw         $s3, 0x20($sp)
    /* 19C0 80000DC0 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 19C4 80000DC4 AFB10018 */  sw         $s1, 0x18($sp)
    /* 19C8 80000DC8 AFB00014 */  sw         $s0, 0x14($sp)
    /* 19CC 80000DCC AFA00034 */  sw         $zero, 0x34($sp)
    /* 19D0 80000DD0 828E0004 */  lb         $t6, 0x4($s4)
    /* 19D4 80000DD4 25CFFFFF */  addiu      $t7, $t6, -0x1
    /* 19D8 80000DD8 A28F0004 */  sb         $t7, 0x4($s4)
    /* 19DC 80000DDC 82880004 */  lb         $t0, 0x4($s4)
    /* 19E0 80000DE0 05030006 */  bgezl      $t0, .L80000DFC
    /* 19E4 80000DE4 92870003 */   lbu       $a3, 0x3($s4)
    /* 19E8 80000DE8 92980003 */  lbu        $t8, 0x3($s4)
    /* 19EC 80000DEC 2719FFFF */  addiu      $t9, $t8, -0x1
    /* 19F0 80000DF0 A2990004 */  sb         $t9, 0x4($s4)
    /* 19F4 80000DF4 82880004 */  lb         $t0, 0x4($s4)
    /* 19F8 80000DF8 92870003 */  lbu        $a3, 0x3($s4)
  .L80000DFC:
    /* 19FC 80000DFC 00009025 */  or         $s2, $zero, $zero
    /* 1A00 80000E00 58E00010 */  blezl      $a3, .L80000E44
    /* 1A04 80000E04 8FAE0034 */   lw        $t6, 0x34($sp)
    /* 1A08 80000E08 8E820010 */  lw         $v0, 0x10($s4)
  .L80000E0C:
    /* 1A0C 80000E0C 84490000 */  lh         $t1, 0x0($v0)
    /* 1A10 80000E10 56A90008 */  bnel       $s5, $t1, .L80000E34
    /* 1A14 80000E14 26520001 */   addiu     $s2, $s2, 0x1
    /* 1A18 80000E18 8E8A0014 */  lw         $t2, 0x14($s4)
    /* 1A1C 80000E1C 00125880 */  sll        $t3, $s2, 2
    /* 1A20 80000E20 014B6021 */  addu       $t4, $t2, $t3
    /* 1A24 80000E24 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 1A28 80000E28 10000005 */  b          .L80000E40
    /* 1A2C 80000E2C AFAD0034 */   sw        $t5, 0x34($sp)
    /* 1A30 80000E30 26520001 */  addiu      $s2, $s2, 0x1
  .L80000E34:
    /* 1A34 80000E34 0247082A */  slt        $at, $s2, $a3
    /* 1A38 80000E38 1420FFF4 */  bnez       $at, .L80000E0C
    /* 1A3C 80000E3C 24420002 */   addiu     $v0, $v0, 0x2
  .L80000E40:
    /* 1A40 80000E40 8FAE0034 */  lw         $t6, 0x34($sp)
  .L80000E44:
    /* 1A44 80000E44 02408025 */  or         $s0, $s2, $zero
    /* 1A48 80000E48 51C0001F */  beql       $t6, $zero, .L80000EC8
    /* 1A4C 80000E4C 8E8E0014 */   lw        $t6, 0x14($s4)
    /* 1A50 80000E50 1248001A */  beq        $s2, $t0, .L80000EBC
    /* 1A54 80000E54 26430001 */   addiu     $v1, $s2, 0x1
    /* 1A58 80000E58 8E860010 */  lw         $a2, 0x10($s4)
  .L80000E5C:
    /* 1A5C 80000E5C 00102040 */  sll        $a0, $s0, 1
    /* 1A60 80000E60 14670002 */  bne        $v1, $a3, .L80000E6C
    /* 1A64 80000E64 00102880 */   sll       $a1, $s0, 2
    /* 1A68 80000E68 00001825 */  or         $v1, $zero, $zero
  .L80000E6C:
    /* 1A6C 80000E6C 00037840 */  sll        $t7, $v1, 1
    /* 1A70 80000E70 00CFC021 */  addu       $t8, $a2, $t7
    /* 1A74 80000E74 87190000 */  lh         $t9, 0x0($t8)
    /* 1A78 80000E78 00C44821 */  addu       $t1, $a2, $a0
    /* 1A7C 80000E7C 00035080 */  sll        $t2, $v1, 2
    /* 1A80 80000E80 A5390000 */  sh         $t9, 0x0($t1)
    /* 1A84 80000E84 8E820014 */  lw         $v0, 0x14($s4)
    /* 1A88 80000E88 26100001 */  addiu      $s0, $s0, 0x1
    /* 1A8C 80000E8C 24630001 */  addiu      $v1, $v1, 0x1
    /* 1A90 80000E90 004A5821 */  addu       $t3, $v0, $t2
    /* 1A94 80000E94 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 1A98 80000E98 00456821 */  addu       $t5, $v0, $a1
    /* 1A9C 80000E9C ADAC0000 */  sw         $t4, 0x0($t5)
    /* 1AA0 80000EA0 92870003 */  lbu        $a3, 0x3($s4)
    /* 1AA4 80000EA4 56070003 */  bnel       $s0, $a3, .L80000EB4
    /* 1AA8 80000EA8 82880004 */   lb        $t0, 0x4($s4)
    /* 1AAC 80000EAC 00008025 */  or         $s0, $zero, $zero
    /* 1AB0 80000EB0 82880004 */  lb         $t0, 0x4($s4)
  .L80000EB4:
    /* 1AB4 80000EB4 5608FFE9 */  bnel       $s0, $t0, .L80000E5C
    /* 1AB8 80000EB8 8E860010 */   lw        $a2, 0x10($s4)
  .L80000EBC:
    /* 1ABC 80000EBC 1000004D */  b          .L80000FF4
    /* 1AC0 80000EC0 8E860010 */   lw        $a2, 0x10($s4)
    /* 1AC4 80000EC4 8E8E0014 */  lw         $t6, 0x14($s4)
  .L80000EC8:
    /* 1AC8 80000EC8 00087880 */  sll        $t7, $t0, 2
    /* 1ACC 80000ECC 01CFC021 */  addu       $t8, $t6, $t7
    /* 1AD0 80000ED0 8F190000 */  lw         $t9, 0x0($t8)
    /* 1AD4 80000ED4 AFB90034 */  sw         $t9, 0x34($sp)
    /* 1AD8 80000ED8 86890006 */  lh         $t1, 0x6($s4)
    /* 1ADC 80000EDC 02A99023 */  subu       $s2, $s5, $t1
    /* 1AE0 80000EE0 06420006 */  bltzl      $s2, .L80000EFC
    /* 1AE4 80000EE4 928B0001 */   lbu       $t3, 0x1($s4)
    /* 1AE8 80000EE8 928A0001 */  lbu        $t2, 0x1($s4)
    /* 1AEC 80000EEC 024A082A */  slt        $at, $s2, $t2
    /* 1AF0 80000EF0 54200036 */  bnel       $at, $zero, .L80000FCC
    /* 1AF4 80000EF4 92910002 */   lbu       $s1, 0x2($s4)
    /* 1AF8 80000EF8 928B0001 */  lbu        $t3, 0x1($s4)
  .L80000EFC:
    /* 1AFC 80000EFC 000B6043 */  sra        $t4, $t3, 1
    /* 1B00 80000F00 02AC9023 */  subu       $s2, $s5, $t4
    /* 1B04 80000F04 06430003 */  bgezl      $s2, .L80000F14
    /* 1B08 80000F08 8E8D0018 */   lw        $t5, 0x18($s4)
    /* 1B0C 80000F0C 00009025 */  or         $s2, $zero, $zero
    /* 1B10 80000F10 8E8D0018 */  lw         $t5, 0x18($s4)
  .L80000F14:
    /* 1B14 80000F14 A6920006 */  sh         $s2, 0x6($s4)
    /* 1B18 80000F18 51A0001E */  beql       $t5, $zero, .L80000F94
    /* 1B1C 80000F1C 92910002 */   lbu       $s1, 0x2($s4)
    /* 1B20 80000F20 928E0001 */  lbu        $t6, 0x1($s4)
    /* 1B24 80000F24 00008025 */  or         $s0, $zero, $zero
    /* 1B28 80000F28 59C00026 */  blezl      $t6, .L80000FC4
    /* 1B2C 80000F2C 868B0006 */   lh        $t3, 0x6($s4)
    /* 1B30 80000F30 8E990018 */  lw         $t9, 0x18($s4)
  .L80000F34:
    /* 1B34 80000F34 3244FFFF */  andi       $a0, $s2, 0xFFFF
    /* 1B38 80000F38 0320F809 */  jalr       $t9
    /* 1B3C 80000F3C 00000000 */   nop
    /* 1B40 80000F40 92910002 */  lbu        $s1, 0x2($s4)
    /* 1B44 80000F44 8E8F0008 */  lw         $t7, 0x8($s4)
    /* 1B48 80000F48 00409825 */  or         $s3, $v0, $zero
    /* 1B4C 80000F4C 02110019 */  multu      $s0, $s1
    /* 1B50 80000F50 00402025 */  or         $a0, $v0, $zero
    /* 1B54 80000F54 02203025 */  or         $a2, $s1, $zero
    /* 1B58 80000F58 0000C012 */  mflo       $t8
    /* 1B5C 80000F5C 01F82821 */  addu       $a1, $t7, $t8
    /* 1B60 80000F60 0C01F140 */  jal        bcopy
    /* 1B64 80000F64 00000000 */   nop
    /* 1B68 80000F68 0C005CBA */  jal        mmFree
    /* 1B6C 80000F6C 02602025 */   or        $a0, $s3, $zero
    /* 1B70 80000F70 92890001 */  lbu        $t1, 0x1($s4)
    /* 1B74 80000F74 26100001 */  addiu      $s0, $s0, 0x1
    /* 1B78 80000F78 26520001 */  addiu      $s2, $s2, 0x1
    /* 1B7C 80000F7C 0209082A */  slt        $at, $s0, $t1
    /* 1B80 80000F80 5420FFEC */  bnel       $at, $zero, .L80000F34
    /* 1B84 80000F84 8E990018 */   lw        $t9, 0x18($s4)
    /* 1B88 80000F88 1000000E */  b          .L80000FC4
    /* 1B8C 80000F8C 868B0006 */   lh        $t3, 0x6($s4)
    /* 1B90 80000F90 92910002 */  lbu        $s1, 0x2($s4)
  .L80000F94:
    /* 1B94 80000F94 928A0001 */  lbu        $t2, 0x1($s4)
    /* 1B98 80000F98 8E840008 */  lw         $a0, 0x8($s4)
    /* 1B9C 80000F9C 02320019 */  multu      $s1, $s2
    /* 1BA0 80000FA0 92850000 */  lbu        $a1, 0x0($s4)
    /* 1BA4 80000FA4 00003012 */  mflo       $a2
    /* 1BA8 80000FA8 00000000 */  nop
    /* 1BAC 80000FAC 00000000 */  nop
    /* 1BB0 80000FB0 01510019 */  multu      $t2, $s1
    /* 1BB4 80000FB4 00003812 */  mflo       $a3
    /* 1BB8 80000FB8 0C0049B8 */  jal        queueReadFilePart
    /* 1BBC 80000FBC 00000000 */   nop
    /* 1BC0 80000FC0 868B0006 */  lh         $t3, 0x6($s4)
  .L80000FC4:
    /* 1BC4 80000FC4 02AB9023 */  subu       $s2, $s5, $t3
    /* 1BC8 80000FC8 92910002 */  lbu        $s1, 0x2($s4)
  .L80000FCC:
    /* 1BCC 80000FCC 8E8C0008 */  lw         $t4, 0x8($s4)
    /* 1BD0 80000FD0 8FA50034 */  lw         $a1, 0x34($sp)
    /* 1BD4 80000FD4 02510019 */  multu      $s2, $s1
    /* 1BD8 80000FD8 02203025 */  or         $a2, $s1, $zero
    /* 1BDC 80000FDC 00006812 */  mflo       $t5
    /* 1BE0 80000FE0 018D2021 */  addu       $a0, $t4, $t5
    /* 1BE4 80000FE4 0C01F140 */  jal        bcopy
    /* 1BE8 80000FE8 00000000 */   nop
    /* 1BEC 80000FEC 82880004 */  lb         $t0, 0x4($s4)
    /* 1BF0 80000FF0 8E860010 */  lw         $a2, 0x10($s4)
  .L80000FF4:
    /* 1BF4 80000FF4 00087040 */  sll        $t6, $t0, 1
    /* 1BF8 80000FF8 00CEC821 */  addu       $t9, $a2, $t6
    /* 1BFC 80000FFC A7350000 */  sh         $s5, 0x0($t9)
    /* 1C00 80001000 82890004 */  lb         $t1, 0x4($s4)
    /* 1C04 80001004 8E980014 */  lw         $t8, 0x14($s4)
    /* 1C08 80001008 8FAF0034 */  lw         $t7, 0x34($sp)
    /* 1C0C 8000100C 00095080 */  sll        $t2, $t1, 2
    /* 1C10 80001010 030A5821 */  addu       $t3, $t8, $t2
    /* 1C14 80001014 AD6F0000 */  sw         $t7, 0x0($t3)
    /* 1C18 80001018 8FA20034 */  lw         $v0, 0x34($sp)
    /* 1C1C 8000101C 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 1C20 80001020 8FB00014 */  lw         $s0, 0x14($sp)
    /* 1C24 80001024 8FB10018 */  lw         $s1, 0x18($sp)
    /* 1C28 80001028 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 1C2C 8000102C 8FB30020 */  lw         $s3, 0x20($sp)
    /* 1C30 80001030 8FB40024 */  lw         $s4, 0x24($sp)
    /* 1C34 80001034 8FB50028 */  lw         $s5, 0x28($sp)
    /* 1C38 80001038 03E00008 */  jr         $ra
    /* 1C3C 8000103C 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel acacheFetch

/* Create and start the main thread. DKR 100%. */
glabel mainproc
    /* 1C40 80001040 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 1C44 80001044 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 1C48 80001048 0C01F204 */  jal        osInitialize
    /* 1C4C 8000104C 00000000 */   nop
    /* 1C50 80001050 3C0E800A */  lui        $t6, %hi(D_800A3E70)
    /* 1C54 80001054 25CE3E70 */  addiu      $t6, $t6, %lo(D_800A3E70)
    /* 1C58 80001058 3C04800A */  lui        $a0, %hi(D_800A5DC0)
    /* 1C5C 8000105C 3C068000 */  lui        $a2, %hi(thread1Main)
    /* 1C60 80001060 24C61098 */  addiu      $a2, $a2, %lo(thread1Main)
    /* 1C64 80001064 24845DC0 */  addiu      $a0, $a0, %lo(D_800A5DC0)
    /* 1C68 80001068 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 1C6C 8000106C 24050001 */  addiu      $a1, $zero, 0x1
    /* 1C70 80001070 00003825 */  or         $a3, $zero, $zero
    /* 1C74 80001074 0C017A64 */  jal        osCreateThread
    /* 1C78 80001078 AFA00014 */   sw        $zero, 0x14($sp)
    /* 1C7C 8000107C 3C04800A */  lui        $a0, %hi(D_800A5DC0)
    /* 1C80 80001080 0C01F350 */  jal        osStartThread
    /* 1C84 80001084 24845DC0 */   addiu     $a0, $a0, %lo(D_800A5DC0)
    /* 1C88 80001088 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 1C8C 8000108C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 1C90 80001090 03E00008 */  jr         $ra
    /* 1C94 80001094 00000000 */   nop
endlabel mainproc

/* DKR 97%. */
glabel thread1Main
    /* 1C98 80001098 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 1C9C 8000109C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 1CA0 800010A0 AFA40020 */  sw         $a0, 0x20($sp)
    /* 1CA4 800010A4 3C0E800A */  lui        $t6, %hi(D_800A5DB8)
    /* 1CA8 800010A8 25CE5DB8 */  addiu      $t6, $t6, %lo(D_800A5DB8)
    /* 1CAC 800010AC 3C04800A */  lui        $a0, %hi(D_800A5FF0)
    /* 1CB0 800010B0 3C068001 */  lui        $a2, %hi(mainLoop)
    /* 1CB4 800010B4 240F000A */  addiu      $t7, $zero, 0xA
    /* 1CB8 800010B8 AFAF0014 */  sw         $t7, 0x14($sp)
    /* 1CBC 800010BC 24C63170 */  addiu      $a2, $a2, %lo(mainLoop)
    /* 1CC0 800010C0 24845FF0 */  addiu      $a0, $a0, %lo(D_800A5FF0)
    /* 1CC4 800010C4 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 1CC8 800010C8 24050003 */  addiu      $a1, $zero, 0x3
    /* 1CCC 800010CC 0C017A64 */  jal        osCreateThread
    /* 1CD0 800010D0 00003825 */   or        $a3, $zero, $zero
    /* 1CD4 800010D4 3C02800A */  lui        $v0, %hi(D_800A3DB8)
    /* 1CD8 800010D8 24423DB8 */  addiu      $v0, $v0, %lo(D_800A3DB8)
    /* 1CDC 800010DC 24180000 */  addiu      $t8, $zero, 0x0
    /* 1CE0 800010E0 24190000 */  addiu      $t9, $zero, 0x0
    /* 1CE4 800010E4 24080000 */  addiu      $t0, $zero, 0x0
    /* 1CE8 800010E8 24090000 */  addiu      $t1, $zero, 0x0
    /* 1CEC 800010EC 3C04800A */  lui        $a0, %hi(D_800A5FF0)
    /* 1CF0 800010F0 AC592004 */  sw         $t9, 0x2004($v0)
    /* 1CF4 800010F4 AC582000 */  sw         $t8, 0x2000($v0)
    /* 1CF8 800010F8 AC490004 */  sw         $t1, 0x4($v0)
    /* 1CFC 800010FC AC480000 */  sw         $t0, 0x0($v0)
    /* 1D00 80001100 0C01F350 */  jal        osStartThread
    /* 1D04 80001104 24845FF0 */   addiu     $a0, $a0, %lo(D_800A5FF0)
    /* 1D08 80001108 00002025 */  or         $a0, $zero, $zero
    /* 1D0C 8000110C 0C01F3A4 */  jal        osSetThreadPri
    /* 1D10 80001110 00002825 */   or        $a1, $zero, $zero
  .L80001114:
    /* 1D14 80001114 1000FFFF */  b          .L80001114
    /* 1D18 80001118 00000000 */   nop
    /* 1D1C 8000111C 00000000 */  nop
    /* 1D20 80001120 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 1D24 80001124 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 1D28 80001128 03E00008 */  jr         $ra
    /* 1D2C 8000112C 00000000 */   nop
endlabel thread1Main

/* Adds one to two 64-bit counters. */
glabel mainCountFrame
    /* 1D30 80001130 3C02800A */  lui        $v0, %hi(D_800A3DB8)
    /* 1D34 80001134 24423DB8 */  addiu      $v0, $v0, %lo(D_800A3DB8)
    /* 1D38 80001138 8C4F2004 */  lw         $t7, 0x2004($v0)
    /* 1D3C 8000113C 8C4E2000 */  lw         $t6, 0x2000($v0)
    /* 1D40 80001140 8C490004 */  lw         $t1, 0x4($v0)
    /* 1D44 80001144 25F90001 */  addiu      $t9, $t7, 0x1
    /* 1D48 80001148 8C480000 */  lw         $t0, 0x0($v0)
    /* 1D4C 8000114C 2F210001 */  sltiu      $at, $t9, 0x1
    /* 1D50 80001150 01C1C021 */  addu       $t8, $t6, $at
    /* 1D54 80001154 252B0001 */  addiu      $t3, $t1, 0x1
    /* 1D58 80001158 2D610001 */  sltiu      $at, $t3, 0x1
    /* 1D5C 8000115C 01015021 */  addu       $t2, $t0, $at
    /* 1D60 80001160 AC582000 */  sw         $t8, 0x2000($v0)
    /* 1D64 80001164 AC592004 */  sw         $t9, 0x2004($v0)
    /* 1D68 80001168 AC4A0000 */  sw         $t2, 0x0($v0)
    /* 1D6C 8000116C AC4B0004 */  sw         $t3, 0x4($v0)
    /* 1D70 80001170 03E00008 */  jr         $ra
    /* 1D74 80001174 00000000 */   nop
endlabel mainCountFrame

/* Adds up all bytes of a list of address ranges; the first call stores the sum, later calls compare. */
glabel checksumRanges
    /* 1D78 80001178 AFA40000 */  sw         $a0, 0x0($sp)
    /* 1D7C 8000117C 8CA40008 */  lw         $a0, 0x8($a1)
    /* 1D80 80001180 00001025 */  or         $v0, $zero, $zero
    /* 1D84 80001184 24A60008 */  addiu      $a2, $a1, 0x8
    /* 1D88 80001188 1080000E */  beqz       $a0, .L800011C4
    /* 1D8C 8000118C 240F0002 */   addiu     $t7, $zero, 0x2
    /* 1D90 80001190 8CC30004 */  lw         $v1, 0x4($a2)
  .L80001194:
    /* 1D94 80001194 0083082B */  sltu       $at, $a0, $v1
    /* 1D98 80001198 50200007 */  beql       $at, $zero, .L800011B8
    /* 1D9C 8000119C 8CC40008 */   lw        $a0, 0x8($a2)
  .L800011A0:
    /* 1DA0 800011A0 908E0000 */  lbu        $t6, 0x0($a0)
    /* 1DA4 800011A4 24840001 */  addiu      $a0, $a0, 0x1
    /* 1DA8 800011A8 0083082B */  sltu       $at, $a0, $v1
    /* 1DAC 800011AC 1420FFFC */  bnez       $at, .L800011A0
    /* 1DB0 800011B0 004E1021 */   addu      $v0, $v0, $t6
    /* 1DB4 800011B4 8CC40008 */  lw         $a0, 0x8($a2)
  .L800011B8:
    /* 1DB8 800011B8 24C60008 */  addiu      $a2, $a2, 0x8
    /* 1DBC 800011BC 5480FFF5 */  bnel       $a0, $zero, .L80001194
    /* 1DC0 800011C0 8CC30004 */   lw        $v1, 0x4($a2)
  .L800011C4:
    /* 1DC4 800011C4 8CA30000 */  lw         $v1, 0x0($a1)
    /* 1DC8 800011C8 24010001 */  addiu      $at, $zero, 0x1
    /* 1DCC 800011CC 54610005 */  bnel       $v1, $at, .L800011E4
    /* 1DD0 800011D0 24010002 */   addiu     $at, $zero, 0x2
    /* 1DD4 800011D4 ACAF0000 */  sw         $t7, 0x0($a1)
    /* 1DD8 800011D8 03E00008 */  jr         $ra
    /* 1DDC 800011DC ACA20004 */   sw        $v0, 0x4($a1)
    /* 1DE0 800011E0 24010002 */  addiu      $at, $zero, 0x2
  .L800011E4:
    /* 1DE4 800011E4 14610001 */  bne        $v1, $at, .L800011EC
    /* 1DE8 800011E8 00000000 */   nop
  .L800011EC:
    /* 1DEC 800011EC 03E00008 */  jr         $ra
    /* 1DF0 800011F0 00000000 */   nop
endlabel checksumRanges

/* sets the state to 1 (record) and calls checksumRanges */
glabel checksumRangesRecord
    /* 1DF4 800011F4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 1DF8 800011F8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1DFC 800011FC 240E0001 */  addiu      $t6, $zero, 0x1
    /* 1E00 80001200 0C00045E */  jal        checksumRanges
    /* 1E04 80001204 ACAE0000 */   sw        $t6, 0x0($a1)
    /* 1E08 80001208 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 1E0C 8000120C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 1E10 80001210 03E00008 */  jr         $ra
    /* 1E14 80001214 00000000 */   nop
endlabel checksumRangesRecord
    /* 1E18 80001218 00000000 */  nop
    /* 1E1C 8000121C 00000000 */  nop
