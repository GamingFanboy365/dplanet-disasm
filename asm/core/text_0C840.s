.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Load DLLS.tab and DLLSIMPORTTAB.bin, count the DLLs, allocate the 128-entry table of loaded DLLs. */
glabel dllInit
    /* C840 8000BC40 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* C844 8000BC44 AFBF0014 */  sw         $ra, 0x14($sp)
    /* C848 8000BC48 3C04800A */  lui        $a0, %hi(gDllsTab)
    /* C84C 8000BC4C 24847D18 */  addiu      $a0, $a0, %lo(gDllsTab)
    /* C850 8000BC50 0C004986 */  jal        queueLoadFile
    /* C854 8000BC54 24050047 */   addiu     $a1, $zero, 0x47
    /* C858 8000BC58 3C04800A */  lui        $a0, %hi(gDllImportTab)
    /* C85C 8000BC5C 24847D20 */  addiu      $a0, $a0, %lo(gDllImportTab)
    /* C860 8000BC60 0C004986 */  jal        queueLoadFile
    /* C864 8000BC64 24050048 */   addiu     $a1, $zero, 0x48
    /* C868 8000BC68 3C03800A */  lui        $v1, %hi(gDllCount)
    /* C86C 8000BC6C 24637D1C */  addiu      $v1, $v1, %lo(gDllCount)
    /* C870 8000BC70 24020002 */  addiu      $v0, $zero, 0x2
    /* C874 8000BC74 AC620000 */  sw         $v0, 0x0($v1)
    /* C878 8000BC78 3C04800A */  lui        $a0, %hi(gDllsTab)
    /* C87C 8000BC7C 8C847D18 */  lw         $a0, %lo(gDllsTab)($a0)
    /* C880 8000BC80 0002C0C0 */  sll        $t8, $v0, 3
    /* C884 8000BC84 2407FFFF */  addiu      $a3, $zero, -0x1
    /* C888 8000BC88 0098C821 */  addu       $t9, $a0, $t8
    /* C88C 8000BC8C 8F280000 */  lw         $t0, 0x0($t9)
    /* C890 8000BC90 24050004 */  addiu      $a1, $zero, 0x4
    /* C894 8000BC94 00003025 */  or         $a2, $zero, $zero
    /* C898 8000BC98 10E80008 */  beq        $a3, $t0, .L8000BCBC
    /* C89C 8000BC9C 244A0001 */   addiu     $t2, $v0, 0x1
  .L8000BCA0:
    /* C8A0 8000BCA0 000A58C0 */  sll        $t3, $t2, 3
    /* C8A4 8000BCA4 008B6021 */  addu       $t4, $a0, $t3
    /* C8A8 8000BCA8 AC6A0000 */  sw         $t2, 0x0($v1)
    /* C8AC 8000BCAC 8D8D0000 */  lw         $t5, 0x0($t4)
    /* C8B0 8000BCB0 01401025 */  or         $v0, $t2, $zero
    /* C8B4 8000BCB4 54EDFFFA */  bnel       $a3, $t5, .L8000BCA0
    /* C8B8 8000BCB8 244A0001 */   addiu     $t2, $v0, 0x1
  .L8000BCBC:
    /* C8BC 8000BCBC 0C005AAA */  jal        mmAlloc
    /* C8C0 8000BCC0 24040800 */   addiu     $a0, $zero, 0x800
    /* C8C4 8000BCC4 3C04800A */  lui        $a0, %hi(gLoadedDllCount)
    /* C8C8 8000BCC8 3C05800A */  lui        $a1, %hi(gLoadedDlls)
    /* C8CC 8000BCCC 24A57D10 */  addiu      $a1, $a1, %lo(gLoadedDlls)
    /* C8D0 8000BCD0 24847D14 */  addiu      $a0, $a0, %lo(gLoadedDllCount)
    /* C8D4 8000BCD4 24030080 */  addiu      $v1, $zero, 0x80
    /* C8D8 8000BCD8 ACA20000 */  sw         $v0, 0x0($a1)
    /* C8DC 8000BCDC 2407FFFF */  addiu      $a3, $zero, -0x1
    /* C8E0 8000BCE0 1060000A */  beqz       $v1, .L8000BD0C
    /* C8E4 8000BCE4 AC830000 */   sw        $v1, 0x0($a0)
    /* C8E8 8000BCE8 8CB80000 */  lw         $t8, 0x0($a1)
  .L8000BCEC:
    /* C8EC 8000BCEC 246FFFFF */  addiu      $t7, $v1, -0x1
    /* C8F0 8000BCF0 000F4100 */  sll        $t0, $t7, 4
    /* C8F4 8000BCF4 AC8F0000 */  sw         $t7, 0x0($a0)
    /* C8F8 8000BCF8 03084821 */  addu       $t1, $t8, $t0
    /* C8FC 8000BCFC AD270000 */  sw         $a3, 0x0($t1)
    /* C900 8000BD00 8C830000 */  lw         $v1, 0x0($a0)
    /* C904 8000BD04 5460FFF9 */  bnel       $v1, $zero, .L8000BCEC
    /* C908 8000BD08 8CB80000 */   lw        $t8, 0x0($a1)
  .L8000BD0C:
    /* C90C 8000BD0C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* C910 8000BD10 27BD0018 */  addiu      $sp, $sp, 0x18
    /* C914 8000BD14 03E00008 */  jr         $ra
    /* C918 8000BD18 00000000 */   nop
endlabel dllInit

/* Which loaded DLL contains this address? Returns its number, or -1. Used by the crash screen. */
glabel dllFindByAddress
    /* C91C 8000BD1C 00803825 */  or         $a3, $a0, $zero
    /* C920 8000BD20 3C03800A */  lui        $v1, %hi(gLoadedDllCount)
    /* C924 8000BD24 8C637D14 */  lw         $v1, %lo(gLoadedDllCount)($v1)
    /* C928 8000BD28 3C09800A */  lui        $t1, %hi(gLoadedDlls)
    /* C92C 8000BD2C 25297D10 */  addiu      $t1, $t1, %lo(gLoadedDlls)
    /* C930 8000BD30 18600024 */  blez       $v1, .L8000BDC4
    /* C934 8000BD34 00002025 */   or        $a0, $zero, $zero
    /* C938 8000BD38 2408FFFF */  addiu      $t0, $zero, -0x1
    /* C93C 8000BD3C 8D2E0000 */  lw         $t6, 0x0($t1)
  .L8000BD40:
    /* C940 8000BD40 01C41021 */  addu       $v0, $t6, $a0
    /* C944 8000BD44 8C4F0000 */  lw         $t7, 0x0($v0)
    /* C948 8000BD48 550F0004 */  bnel       $t0, $t7, .L8000BD5C
    /* C94C 8000BD4C 8C580008 */   lw        $t8, 0x8($v0)
    /* C950 8000BD50 10000018 */  b          .L8000BDB4
    /* C954 8000BD54 00031100 */   sll       $v0, $v1, 4
    /* C958 8000BD58 8C580008 */  lw         $t8, 0x8($v0)
  .L8000BD5C:
    /* C95C 8000BD5C 2719FFE8 */  addiu      $t9, $t8, -0x18
    /* C960 8000BD60 ACB90000 */  sw         $t9, 0x0($a1)
    /* C964 8000BD64 8D2A0000 */  lw         $t2, 0x0($t1)
    /* C968 8000BD68 01445821 */  addu       $t3, $t2, $a0
    /* C96C 8000BD6C 8D6C000C */  lw         $t4, 0xC($t3)
    /* C970 8000BD70 ACCC0000 */  sw         $t4, 0x0($a2)
    /* C974 8000BD74 8CA30000 */  lw         $v1, 0x0($a1)
    /* C978 8000BD78 00E3082A */  slt        $at, $a3, $v1
    /* C97C 8000BD7C 1420000A */  bnez       $at, .L8000BDA8
    /* C980 8000BD80 0187082A */   slt       $at, $t4, $a3
    /* C984 8000BD84 14200008 */  bnez       $at, .L8000BDA8
    /* C988 8000BD88 00000000 */   nop
    /* C98C 8000BD8C 8C6E0000 */  lw         $t6, 0x0($v1)
    /* C990 8000BD90 006E7821 */  addu       $t7, $v1, $t6
    /* C994 8000BD94 ACAF0000 */  sw         $t7, 0x0($a1)
    /* C998 8000BD98 8D380000 */  lw         $t8, 0x0($t1)
    /* C99C 8000BD9C 0304C821 */  addu       $t9, $t8, $a0
    /* C9A0 8000BDA0 03E00008 */  jr         $ra
    /* C9A4 8000BDA4 8F220000 */   lw        $v0, 0x0($t9)
  .L8000BDA8:
    /* C9A8 8000BDA8 3C03800A */  lui        $v1, %hi(gLoadedDllCount)
    /* C9AC 8000BDAC 8C637D14 */  lw         $v1, %lo(gLoadedDllCount)($v1)
    /* C9B0 8000BDB0 00031100 */  sll        $v0, $v1, 4
  .L8000BDB4:
    /* C9B4 8000BDB4 24840010 */  addiu      $a0, $a0, 0x10
    /* C9B8 8000BDB8 0082082A */  slt        $at, $a0, $v0
    /* C9BC 8000BDBC 5420FFE0 */  bnel       $at, $zero, .L8000BD40
    /* C9C0 8000BDC0 8D2E0000 */   lw        $t6, 0x0($t1)
  .L8000BDC4:
    /* C9C4 8000BDC4 2402FFFF */  addiu      $v0, $zero, -0x1
    /* C9C8 8000BDC8 03E00008 */  jr         $ra
    /* C9CC 8000BDCC 00000000 */   nop
endlabel dllFindByAddress

glabel dllSetLoadedTable
    /* C9D0 8000BDD0 3C01800A */  lui        $at, %hi(gLoadedDllCount)
    /* C9D4 8000BDD4 AC257D14 */  sw         $a1, %lo(gLoadedDllCount)($at)
    /* C9D8 8000BDD8 3C01800A */  lui        $at, %hi(gLoadedDlls)
    /* C9DC 8000BDDC AC247D10 */  sw         $a0, %lo(gLoadedDlls)($at)
    /* C9E0 8000BDE0 03E00008 */  jr         $ra
    /* C9E4 8000BDE4 00000000 */   nop
endlabel dllSetLoadedTable

glabel dllGetLoadedTable
    /* C9E8 8000BDE8 3C0E800A */  lui        $t6, %hi(gLoadedDllCount)
    /* C9EC 8000BDEC 8DCE7D14 */  lw         $t6, %lo(gLoadedDllCount)($t6)
    /* C9F0 8000BDF0 3C02800A */  lui        $v0, %hi(gLoadedDlls)
    /* C9F4 8000BDF4 AC8E0000 */  sw         $t6, 0x0($a0)
    /* C9F8 8000BDF8 8C427D10 */  lw         $v0, %lo(gLoadedDlls)($v0)
    /* C9FC 8000BDFC 03E00008 */  jr         $ra
    /* CA00 8000BE00 00000000 */   nop
endlabel dllGetLoadedTable

/* dllLoad(id, minimum export count): queues a load on the asset thread, then runs the constructor if this is the first reference. */
glabel dllLoad
    /* CA04 8000BE04 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* CA08 8000BE08 AFBF0014 */  sw         $ra, 0x14($sp)
    /* CA0C 8000BE0C AFA40028 */  sw         $a0, 0x28($sp)
    /* CA10 8000BE10 AFA5002C */  sw         $a1, 0x2C($sp)
    /* CA14 8000BE14 3087FFFF */  andi       $a3, $a0, 0xFFFF
    /* CA18 8000BE18 14E00003 */  bnez       $a3, .L8000BE28
    /* CA1C 8000BE1C AFA0001C */   sw        $zero, 0x1C($sp)
    /* CA20 8000BE20 10000011 */  b          .L8000BE68
    /* CA24 8000BE24 00001025 */   or        $v0, $zero, $zero
  .L8000BE28:
    /* CA28 8000BE28 27A4001C */  addiu      $a0, $sp, 0x1C
    /* CA2C 8000BE2C 00E02825 */  or         $a1, $a3, $zero
    /* CA30 8000BE30 0C004A16 */  jal        queueLoadDll
    /* CA34 8000BE34 97A6002E */   lhu       $a2, 0x2E($sp)
    /* CA38 8000BE38 8FAE001C */  lw         $t6, 0x1C($sp)
    /* CA3C 8000BE3C 24010001 */  addiu      $at, $zero, 0x1
    /* CA40 8000BE40 8FB8001C */  lw         $t8, 0x1C($sp)
    /* CA44 8000BE44 8DCFFFFC */  lw         $t7, -0x4($t6)
    /* CA48 8000BE48 55E10007 */  bnel       $t7, $at, .L8000BE68
    /* CA4C 8000BE4C 8FA2001C */   lw        $v0, 0x1C($sp)
    /* CA50 8000BE50 8F040000 */  lw         $a0, 0x0($t8)
    /* CA54 8000BE54 8C99FFF8 */  lw         $t9, -0x8($a0)
    /* CA58 8000BE58 2484FFE8 */  addiu      $a0, $a0, -0x18
    /* CA5C 8000BE5C 0320F809 */  jalr       $t9
    /* CA60 8000BE60 00000000 */   nop
    /* CA64 8000BE64 8FA2001C */  lw         $v0, 0x1C($sp)
  .L8000BE68:
    /* CA68 8000BE68 8FBF0014 */  lw         $ra, 0x14($sp)
    /* CA6C 8000BE6C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* CA70 8000BE70 03E00008 */  jr         $ra
    /* CA74 8000BE74 00000000 */   nop
endlabel dllLoad

/* Turn an id into a DLL number (banks at 0x1000, 0x2000 and 0x8000), reuse a loaded copy or load and relocate a new one. */
glabel dllLoadActual
    /* CA78 8000BE78 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* CA7C 8000BE7C AFBF0014 */  sw         $ra, 0x14($sp)
    /* CA80 8000BE80 AFA40038 */  sw         $a0, 0x38($sp)
    /* CA84 8000BE84 AFA5003C */  sw         $a1, 0x3C($sp)
    /* CA88 8000BE88 AFA60040 */  sw         $a2, 0x40($sp)
    /* CA8C 8000BE8C 3087FFFF */  andi       $a3, $a0, 0xFFFF
    /* CA90 8000BE90 34018000 */  ori        $at, $zero, 0x8000
    /* CA94 8000BE94 00E1082A */  slt        $at, $a3, $at
    /* CA98 8000BE98 1420000A */  bnez       $at, .L8000BEC4
    /* CA9C 8000BE9C 00E01025 */   or        $v0, $a3, $zero
    /* CAA0 8000BEA0 3C0F800A */  lui        $t7, %hi(gDllsTab)
    /* CAA4 8000BEA4 8DEF7D18 */  lw         $t7, %lo(gDllsTab)($t7)
    /* CAA8 8000BEA8 24018000 */  addiu      $at, $zero, -0x8000
    /* CAAC 8000BEAC 00417021 */  addu       $t6, $v0, $at
    /* CAB0 8000BEB0 8DF8000C */  lw         $t8, 0xC($t7)
    /* CAB4 8000BEB4 01D83821 */  addu       $a3, $t6, $t8
    /* CAB8 8000BEB8 30F9FFFF */  andi       $t9, $a3, 0xFFFF
    /* CABC 8000BEBC 10000016 */  b          .L8000BF18
    /* CAC0 8000BEC0 03203825 */   or        $a3, $t9, $zero
  .L8000BEC4:
    /* CAC4 8000BEC4 28412000 */  slti       $at, $v0, 0x2000
    /* CAC8 8000BEC8 14200009 */  bnez       $at, .L8000BEF0
    /* CACC 8000BECC 3C0B800A */   lui       $t3, %hi(gDllsTab)
    /* CAD0 8000BED0 8D6B7D18 */  lw         $t3, %lo(gDllsTab)($t3)
    /* CAD4 8000BED4 244AE000 */  addiu      $t2, $v0, -0x2000
    /* CAD8 8000BED8 8D6C0004 */  lw         $t4, 0x4($t3)
    /* CADC 8000BEDC 014C3821 */  addu       $a3, $t2, $t4
    /* CAE0 8000BEE0 24E70001 */  addiu      $a3, $a3, 0x1
    /* CAE4 8000BEE4 30EDFFFF */  andi       $t5, $a3, 0xFFFF
    /* CAE8 8000BEE8 1000000B */  b          .L8000BF18
    /* CAEC 8000BEEC 01A03825 */   or        $a3, $t5, $zero
  .L8000BEF0:
    /* CAF0 8000BEF0 28411000 */  slti       $at, $v0, 0x1000
    /* CAF4 8000BEF4 14200008 */  bnez       $at, .L8000BF18
    /* CAF8 8000BEF8 3C0F800A */   lui       $t7, %hi(gDllsTab)
    /* CAFC 8000BEFC 8DEF7D18 */  lw         $t7, %lo(gDllsTab)($t7)
    /* CB00 8000BF00 244EF000 */  addiu      $t6, $v0, -0x1000
    /* CB04 8000BF04 8DF80000 */  lw         $t8, 0x0($t7)
    /* CB08 8000BF08 01D83821 */  addu       $a3, $t6, $t8
    /* CB0C 8000BF0C 24E70001 */  addiu      $a3, $a3, 0x1
    /* CB10 8000BF10 30F9FFFF */  andi       $t9, $a3, 0xFFFF
    /* CB14 8000BF14 03203825 */  or         $a3, $t9, $zero
  .L8000BF18:
    /* CB18 8000BF18 3C09800A */  lui        $t1, %hi(gLoadedDllCount)
    /* CB1C 8000BF1C 25297D14 */  addiu      $t1, $t1, %lo(gLoadedDllCount)
    /* CB20 8000BF20 8D250000 */  lw         $a1, 0x0($t1)
    /* CB24 8000BF24 00002025 */  or         $a0, $zero, $zero
    /* CB28 8000BF28 00E01025 */  or         $v0, $a3, $zero
    /* CB2C 8000BF2C 10A00013 */  beqz       $a1, .L8000BF7C
    /* CB30 8000BF30 3C03800A */   lui       $v1, %hi(gLoadedDlls)
    /* CB34 8000BF34 8C637D10 */  lw         $v1, %lo(gLoadedDlls)($v1)
  .L8000BF38:
    /* CB38 8000BF38 8C6A0000 */  lw         $t2, 0x0($v1)
    /* CB3C 8000BF3C 544A000C */  bnel       $v0, $t2, .L8000BF70
    /* CB40 8000BF40 24840001 */   addiu     $a0, $a0, 0x1
    /* CB44 8000BF44 8C6B0004 */  lw         $t3, 0x4($v1)
    /* CB48 8000BF48 3C05800A */  lui        $a1, %hi(gLoadedDlls)
    /* CB4C 8000BF4C 24A57D10 */  addiu      $a1, $a1, %lo(gLoadedDlls)
    /* CB50 8000BF50 256C0001 */  addiu      $t4, $t3, 0x1
    /* CB54 8000BF54 AC6C0004 */  sw         $t4, 0x4($v1)
    /* CB58 8000BF58 8CAE0000 */  lw         $t6, 0x0($a1)
    /* CB5C 8000BF5C 00046900 */  sll        $t5, $a0, 4
    /* CB60 8000BF60 01AE1021 */  addu       $v0, $t5, $t6
    /* CB64 8000BF64 10000050 */  b          .L8000C0A8
    /* CB68 8000BF68 24420008 */   addiu     $v0, $v0, 0x8
    /* CB6C 8000BF6C 24840001 */  addiu      $a0, $a0, 0x1
  .L8000BF70:
    /* CB70 8000BF70 0085082B */  sltu       $at, $a0, $a1
    /* CB74 8000BF74 1420FFF0 */  bnez       $at, .L8000BF38
    /* CB78 8000BF78 24630010 */   addiu     $v1, $v1, 0x10
  .L8000BF7C:
    /* CB7C 8000BF7C 30E4FFFF */  andi       $a0, $a3, 0xFFFF
    /* CB80 8000BF80 27A5002C */  addiu      $a1, $sp, 0x2C
    /* CB84 8000BF84 0C0030F3 */  jal        dllReadImage
    /* CB88 8000BF88 A7A7003A */   sh        $a3, 0x3A($sp)
    /* CB8C 8000BF8C 3C09800A */  lui        $t1, %hi(gLoadedDllCount)
    /* CB90 8000BF90 25297D14 */  addiu      $t1, $t1, %lo(gLoadedDllCount)
    /* CB94 8000BF94 97A7003A */  lhu        $a3, 0x3A($sp)
    /* CB98 8000BF98 14400003 */  bnez       $v0, .L8000BFA8
    /* CB9C 8000BF9C AFA20034 */   sw        $v0, 0x34($sp)
    /* CBA0 8000BFA0 10000041 */  b          .L8000C0A8
    /* CBA4 8000BFA4 00001025 */   or        $v0, $zero, $zero
  .L8000BFA8:
    /* CBA8 8000BFA8 944F000C */  lhu        $t7, 0xC($v0)
    /* CBAC 8000BFAC 97B8003E */  lhu        $t8, 0x3E($sp)
    /* CBB0 8000BFB0 01F8082A */  slt        $at, $t7, $t8
    /* CBB4 8000BFB4 50200006 */  beql       $at, $zero, .L8000BFD0
    /* CBB8 8000BFB8 8D280000 */   lw        $t0, 0x0($t1)
    /* CBBC 8000BFBC 0C005CBA */  jal        mmFree
    /* CBC0 8000BFC0 8FA40034 */   lw        $a0, 0x34($sp)
    /* CBC4 8000BFC4 10000038 */  b          .L8000C0A8
    /* CBC8 8000BFC8 00001025 */   or        $v0, $zero, $zero
    /* CBCC 8000BFCC 8D280000 */  lw         $t0, 0x0($t1)
  .L8000BFD0:
    /* CBD0 8000BFD0 00002025 */  or         $a0, $zero, $zero
    /* CBD4 8000BFD4 3C03800A */  lui        $v1, %hi(gLoadedDlls)
    /* CBD8 8000BFD8 1100000A */  beqz       $t0, .L8000C004
    /* CBDC 8000BFDC 01002825 */   or        $a1, $t0, $zero
    /* CBE0 8000BFE0 8C637D10 */  lw         $v1, %lo(gLoadedDlls)($v1)
    /* CBE4 8000BFE4 2406FFFF */  addiu      $a2, $zero, -0x1
  .L8000BFE8:
    /* CBE8 8000BFE8 8C790000 */  lw         $t9, 0x0($v1)
    /* CBEC 8000BFEC 10D90005 */  beq        $a2, $t9, .L8000C004
    /* CBF0 8000BFF0 00000000 */   nop
    /* CBF4 8000BFF4 24840001 */  addiu      $a0, $a0, 0x1
    /* CBF8 8000BFF8 0085082B */  sltu       $at, $a0, $a1
    /* CBFC 8000BFFC 1420FFFA */  bnez       $at, .L8000BFE8
    /* CC00 8000C000 24630010 */   addiu     $v1, $v1, 0x10
  .L8000C004:
    /* CC04 8000C004 14850008 */  bne        $a0, $a1, .L8000C028
    /* CC08 8000C008 24010080 */   addiu     $at, $zero, 0x80
    /* CC0C 8000C00C 15010005 */  bne        $t0, $at, .L8000C024
    /* CC10 8000C010 250A0001 */   addiu     $t2, $t0, 0x1
    /* CC14 8000C014 0C005CBA */  jal        mmFree
    /* CC18 8000C018 8FA40034 */   lw        $a0, 0x34($sp)
    /* CC1C 8000C01C 10000022 */  b          .L8000C0A8
    /* CC20 8000C020 00001025 */   or        $v0, $zero, $zero
  .L8000C024:
    /* CC24 8000C024 AD2A0000 */  sw         $t2, 0x0($t1)
  .L8000C028:
    /* CC28 8000C028 3C05800A */  lui        $a1, %hi(gLoadedDlls)
    /* CC2C 8000C02C 24A57D10 */  addiu      $a1, $a1, %lo(gLoadedDlls)
    /* CC30 8000C030 8CAB0000 */  lw         $t3, 0x0($a1)
    /* CC34 8000C034 00041900 */  sll        $v1, $a0, 4
    /* CC38 8000C038 244D0018 */  addiu      $t5, $v0, 0x18
    /* CC3C 8000C03C 01636021 */  addu       $t4, $t3, $v1
    /* CC40 8000C040 AD870000 */  sw         $a3, 0x0($t4)
    /* CC44 8000C044 8CAE0000 */  lw         $t6, 0x0($a1)
    /* CC48 8000C048 240C0001 */  addiu      $t4, $zero, 0x1
    /* CC4C 8000C04C 01C37821 */  addu       $t7, $t6, $v1
    /* CC50 8000C050 ADED0008 */  sw         $t5, 0x8($t7)
    /* CC54 8000C054 8CAA0000 */  lw         $t2, 0x0($a1)
    /* CC58 8000C058 8FB8002C */  lw         $t8, 0x2C($sp)
    /* CC5C 8000C05C 00047900 */  sll        $t7, $a0, 4
    /* CC60 8000C060 01435821 */  addu       $t3, $t2, $v1
    /* CC64 8000C064 0058C821 */  addu       $t9, $v0, $t8
    /* CC68 8000C068 AD79000C */  sw         $t9, 0xC($t3)
    /* CC6C 8000C06C 8CAE0000 */  lw         $t6, 0x0($a1)
    /* CC70 8000C070 01C36821 */  addu       $t5, $t6, $v1
    /* CC74 8000C074 ADAC0004 */  sw         $t4, 0x4($t5)
    /* CC78 8000C078 8CB80000 */  lw         $t8, 0x0($a1)
    /* CC7C 8000C07C 8FAA0040 */  lw         $t2, 0x40($sp)
    /* CC80 8000C080 8FA40034 */  lw         $a0, 0x34($sp)
    /* CC84 8000C084 01F83021 */  addu       $a2, $t7, $t8
    /* CC88 8000C088 11400006 */  beqz       $t2, .L8000C0A4
    /* CC8C 8000C08C 24C60008 */   addiu     $a2, $a2, 0x8
    /* CC90 8000C090 AFA60028 */  sw         $a2, 0x28($sp)
    /* CC94 8000C094 8C990010 */  lw         $t9, 0x10($a0)
    /* CC98 8000C098 0320F809 */  jalr       $t9
    /* CC9C 8000C09C 00000000 */   nop
    /* CCA0 8000C0A0 8FA60028 */  lw         $a2, 0x28($sp)
  .L8000C0A4:
    /* CCA4 8000C0A4 00C01025 */  or         $v0, $a2, $zero
  .L8000C0A8:
    /* CCA8 8000C0A8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* CCAC 8000C0AC 27BD0038 */  addiu      $sp, $sp, 0x38
    /* CCB0 8000C0B0 03E00008 */  jr         $ra
    /* CCB4 8000C0B4 00000000 */   nop
endlabel dllLoadActual

/* Register a DLL image that is already in RAM. Nothing in the ROM calls this. */
glabel dllLoadFromMemory
    /* CCB8 8000C0B8 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* CCBC 8000C0BC AFBF001C */  sw         $ra, 0x1C($sp)
    /* CCC0 8000C0C0 AFB00018 */  sw         $s0, 0x18($sp)
    /* CCC4 8000C0C4 AFA40028 */  sw         $a0, 0x28($sp)
    /* CCC8 8000C0C8 AFA5002C */  sw         $a1, 0x2C($sp)
    /* CCCC 8000C0CC AFA60030 */  sw         $a2, 0x30($sp)
    /* CCD0 8000C0D0 AFA70034 */  sw         $a3, 0x34($sp)
    /* CCD4 8000C0D4 3C08800A */  lui        $t0, %hi(gLoadedDllCount)
    /* CCD8 8000C0D8 8D087D14 */  lw         $t0, %lo(gLoadedDllCount)($t0)
    /* CCDC 8000C0DC 00001825 */  or         $v1, $zero, $zero
    /* CCE0 8000C0E0 8FAF0030 */  lw         $t7, 0x30($sp)
    /* CCE4 8000C0E4 1100000C */  beqz       $t0, .L8000C118
    /* CCE8 8000C0E8 8FB80034 */   lw        $t8, 0x34($sp)
    /* CCEC 8000C0EC 3C02800A */  lui        $v0, %hi(gLoadedDlls)
    /* CCF0 8000C0F0 8C427D10 */  lw         $v0, %lo(gLoadedDlls)($v0)
    /* CCF4 8000C0F4 97A4002A */  lhu        $a0, 0x2A($sp)
  .L8000C0F8:
    /* CCF8 8000C0F8 8C4E0000 */  lw         $t6, 0x0($v0)
    /* CCFC 8000C0FC 24630001 */  addiu      $v1, $v1, 0x1
    /* CD00 8000C100 0068082B */  sltu       $at, $v1, $t0
    /* CD04 8000C104 508E0050 */  beql       $a0, $t6, .L8000C248
    /* CD08 8000C108 8FBF001C */   lw        $ra, 0x1C($sp)
    /* CD0C 8000C10C 1420FFFA */  bnez       $at, .L8000C0F8
    /* CD10 8000C110 24420010 */   addiu     $v0, $v0, 0x10
    /* CD14 8000C114 00001825 */  or         $v1, $zero, $zero
  .L8000C118:
    /* CD18 8000C118 01F82021 */  addu       $a0, $t7, $t8
    /* CD1C 8000C11C 24050004 */  addiu      $a1, $zero, 0x4
    /* CD20 8000C120 00003025 */  or         $a2, $zero, $zero
    /* CD24 8000C124 0C005AAA */  jal        mmAlloc
    /* CD28 8000C128 AFA30020 */   sw        $v1, 0x20($sp)
    /* CD2C 8000C12C 00408025 */  or         $s0, $v0, $zero
    /* CD30 8000C130 8FA4002C */  lw         $a0, 0x2C($sp)
    /* CD34 8000C134 00402825 */  or         $a1, $v0, $zero
    /* CD38 8000C138 0C01F140 */  jal        bcopy
    /* CD3C 8000C13C 8FA60030 */   lw        $a2, 0x30($sp)
    /* CD40 8000C140 8FB90034 */  lw         $t9, 0x34($sp)
    /* CD44 8000C144 8FA90030 */  lw         $t1, 0x30($sp)
    /* CD48 8000C148 8FA30020 */  lw         $v1, 0x20($sp)
    /* CD4C 8000C14C 13200005 */  beqz       $t9, .L8000C164
    /* CD50 8000C150 02092021 */   addu      $a0, $s0, $t1
    /* CD54 8000C154 03202825 */  or         $a1, $t9, $zero
    /* CD58 8000C158 0C01F3F8 */  jal        bzero
    /* CD5C 8000C15C AFA30020 */   sw        $v1, 0x20($sp)
    /* CD60 8000C160 8FA30020 */  lw         $v1, 0x20($sp)
  .L8000C164:
    /* CD64 8000C164 02002025 */  or         $a0, $s0, $zero
    /* CD68 8000C168 0C00312A */  jal        dllRelocate
    /* CD6C 8000C16C AFA30020 */   sw        $v1, 0x20($sp)
    /* CD70 8000C170 02002025 */  or         $a0, $s0, $zero
    /* CD74 8000C174 0C01F420 */  jal        osInvalICache
    /* CD78 8000C178 24054000 */   addiu     $a1, $zero, 0x4000
    /* CD7C 8000C17C 02002025 */  or         $a0, $s0, $zero
    /* CD80 8000C180 0C01F440 */  jal        osInvalDCache
    /* CD84 8000C184 24054000 */   addiu     $a1, $zero, 0x4000
    /* CD88 8000C188 3C06800A */  lui        $a2, %hi(gLoadedDllCount)
    /* CD8C 8000C18C 24C67D14 */  addiu      $a2, $a2, %lo(gLoadedDllCount)
    /* CD90 8000C190 8CC50000 */  lw         $a1, 0x0($a2)
    /* CD94 8000C194 8FA30020 */  lw         $v1, 0x20($sp)
    /* CD98 8000C198 3C02800A */  lui        $v0, %hi(gLoadedDlls)
    /* CD9C 8000C19C 10A0000A */  beqz       $a1, .L8000C1C8
    /* CDA0 8000C1A0 00A04025 */   or        $t0, $a1, $zero
    /* CDA4 8000C1A4 8C427D10 */  lw         $v0, %lo(gLoadedDlls)($v0)
    /* CDA8 8000C1A8 2404FFFF */  addiu      $a0, $zero, -0x1
  .L8000C1AC:
    /* CDAC 8000C1AC 8C4A0000 */  lw         $t2, 0x0($v0)
    /* CDB0 8000C1B0 108A0005 */  beq        $a0, $t2, .L8000C1C8
    /* CDB4 8000C1B4 00000000 */   nop
    /* CDB8 8000C1B8 24630001 */  addiu      $v1, $v1, 0x1
    /* CDBC 8000C1BC 0068082B */  sltu       $at, $v1, $t0
    /* CDC0 8000C1C0 1420FFFA */  bnez       $at, .L8000C1AC
    /* CDC4 8000C1C4 24420010 */   addiu     $v0, $v0, 0x10
  .L8000C1C8:
    /* CDC8 8000C1C8 14680004 */  bne        $v1, $t0, .L8000C1DC
    /* CDCC 8000C1CC 24010080 */   addiu     $at, $zero, 0x80
    /* CDD0 8000C1D0 10A1001C */  beq        $a1, $at, .L8000C244
    /* CDD4 8000C1D4 24AB0001 */   addiu     $t3, $a1, 0x1
    /* CDD8 8000C1D8 ACCB0000 */  sw         $t3, 0x0($a2)
  .L8000C1DC:
    /* CDDC 8000C1DC 3C05800A */  lui        $a1, %hi(gLoadedDlls)
    /* CDE0 8000C1E0 24A57D10 */  addiu      $a1, $a1, %lo(gLoadedDlls)
    /* CDE4 8000C1E4 8CAD0000 */  lw         $t5, 0x0($a1)
    /* CDE8 8000C1E8 97AC002A */  lhu        $t4, 0x2A($sp)
    /* CDEC 8000C1EC 00031100 */  sll        $v0, $v1, 4
    /* CDF0 8000C1F0 01A27021 */  addu       $t6, $t5, $v0
    /* CDF4 8000C1F4 ADCC0000 */  sw         $t4, 0x0($t6)
    /* CDF8 8000C1F8 8CB80000 */  lw         $t8, 0x0($a1)
    /* CDFC 8000C1FC 260F0018 */  addiu      $t7, $s0, 0x18
    /* CE00 8000C200 02002025 */  or         $a0, $s0, $zero
    /* CE04 8000C204 03024821 */  addu       $t1, $t8, $v0
    /* CE08 8000C208 AD2F0008 */  sw         $t7, 0x8($t1)
    /* CE0C 8000C20C 8FB90030 */  lw         $t9, 0x30($sp)
    /* CE10 8000C210 8CAC0000 */  lw         $t4, 0x0($a1)
    /* CE14 8000C214 8FAB0034 */  lw         $t3, 0x34($sp)
    /* CE18 8000C218 02195021 */  addu       $t2, $s0, $t9
    /* CE1C 8000C21C 01827021 */  addu       $t6, $t4, $v0
    /* CE20 8000C220 014B6821 */  addu       $t5, $t2, $t3
    /* CE24 8000C224 ADCD000C */  sw         $t5, 0xC($t6)
    /* CE28 8000C228 8CAF0000 */  lw         $t7, 0x0($a1)
    /* CE2C 8000C22C 24180002 */  addiu      $t8, $zero, 0x2
    /* CE30 8000C230 01E24821 */  addu       $t1, $t7, $v0
    /* CE34 8000C234 AD380004 */  sw         $t8, 0x4($t1)
    /* CE38 8000C238 8E190010 */  lw         $t9, 0x10($s0)
    /* CE3C 8000C23C 0320F809 */  jalr       $t9
    /* CE40 8000C240 00000000 */   nop
  .L8000C244:
    /* CE44 8000C244 8FBF001C */  lw         $ra, 0x1C($sp)
  .L8000C248:
    /* CE48 8000C248 8FB00018 */  lw         $s0, 0x18($sp)
    /* CE4C 8000C24C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* CE50 8000C250 03E00008 */  jr         $ra
    /* CE54 8000C254 00000000 */   nop
endlabel dllLoadFromMemory

/* Drop a reference; the last one runs the destructor, fills the image with 0x0007000D (break) words and frees it. */
glabel dllFree
    /* CE58 8000C258 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* CE5C 8000C25C 3C08800A */  lui        $t0, %hi(gLoadedDlls)
    /* CE60 8000C260 25087D10 */  addiu      $t0, $t0, %lo(gLoadedDlls)
    /* CE64 8000C264 AFBF0014 */  sw         $ra, 0x14($sp)
    /* CE68 8000C268 8D060000 */  lw         $a2, 0x0($t0)
    /* CE6C 8000C26C 3C05800A */  lui        $a1, %hi(gLoadedDllCount)
    /* CE70 8000C270 24A57D14 */  addiu      $a1, $a1, %lo(gLoadedDllCount)
    /* CE74 8000C274 00861023 */  subu       $v0, $a0, $a2
    /* CE78 8000C278 2442FFF8 */  addiu      $v0, $v0, -0x8
    /* CE7C 8000C27C 3043FFFF */  andi       $v1, $v0, 0xFFFF
    /* CE80 8000C280 306F000F */  andi       $t7, $v1, 0xF
    /* CE84 8000C284 51E00004 */  beql       $t7, $zero, .L8000C298
    /* CE88 8000C288 8CB90000 */   lw        $t9, 0x0($a1)
    /* CE8C 8000C28C 10000047 */  b          .L8000C3AC
    /* CE90 8000C290 00001025 */   or        $v0, $zero, $zero
    /* CE94 8000C294 8CB90000 */  lw         $t9, 0x0($a1)
  .L8000C298:
    /* CE98 8000C298 00031102 */  srl        $v0, $v1, 4
    /* CE9C 8000C29C 3058FFFF */  andi       $t8, $v0, 0xFFFF
    /* CEA0 8000C2A0 0319082A */  slt        $at, $t8, $t9
    /* CEA4 8000C2A4 14200003 */  bnez       $at, .L8000C2B4
    /* CEA8 8000C2A8 03001025 */   or        $v0, $t8, $zero
    /* CEAC 8000C2AC 1000003F */  b          .L8000C3AC
    /* CEB0 8000C2B0 00001025 */   or        $v0, $zero, $zero
  .L8000C2B4:
    /* CEB4 8000C2B4 00023900 */  sll        $a3, $v0, 4
    /* CEB8 8000C2B8 00C71821 */  addu       $v1, $a2, $a3
    /* CEBC 8000C2BC 8C690004 */  lw         $t1, 0x4($v1)
    /* CEC0 8000C2C0 00001025 */  or         $v0, $zero, $zero
    /* CEC4 8000C2C4 252AFFFF */  addiu      $t2, $t1, -0x1
    /* CEC8 8000C2C8 AC6A0004 */  sw         $t2, 0x4($v1)
    /* CECC 8000C2CC 8D0B0000 */  lw         $t3, 0x0($t0)
    /* CED0 8000C2D0 01671821 */  addu       $v1, $t3, $a3
    /* CED4 8000C2D4 8C6C0004 */  lw         $t4, 0x4($v1)
    /* CED8 8000C2D8 15800034 */  bnez       $t4, .L8000C3AC
    /* CEDC 8000C2DC 00000000 */   nop
    /* CEE0 8000C2E0 8C660008 */  lw         $a2, 0x8($v1)
    /* CEE4 8000C2E4 AFA7001C */  sw         $a3, 0x1C($sp)
    /* CEE8 8000C2E8 24C4FFE8 */  addiu      $a0, $a2, -0x18
    /* CEEC 8000C2EC AFA40034 */  sw         $a0, 0x34($sp)
    /* CEF0 8000C2F0 8C990014 */  lw         $t9, 0x14($a0)
    /* CEF4 8000C2F4 0320F809 */  jalr       $t9
    /* CEF8 8000C2F8 00000000 */   nop
    /* CEFC 8000C2FC 3C08800A */  lui        $t0, %hi(gLoadedDlls)
    /* CF00 8000C300 25087D10 */  addiu      $t0, $t0, %lo(gLoadedDlls)
    /* CF04 8000C304 8FA7001C */  lw         $a3, 0x1C($sp)
    /* CF08 8000C308 8D0D0000 */  lw         $t5, 0x0($t0)
    /* CF0C 8000C30C 8FA60034 */  lw         $a2, 0x34($sp)
    /* CF10 8000C310 01A71821 */  addu       $v1, $t5, $a3
    /* CF14 8000C314 8C620008 */  lw         $v0, 0x8($v1)
    /* CF18 8000C318 8C64000C */  lw         $a0, 0xC($v1)
    /* CF1C 8000C31C 3C030007 */  lui        $v1, (0x7000D >> 16)
    /* CF20 8000C320 3463000D */  ori        $v1, $v1, (0x7000D & 0xFFFF)
    /* CF24 8000C324 0044082B */  sltu       $at, $v0, $a0
    /* CF28 8000C328 10200004 */  beqz       $at, .L8000C33C
  .L8000C32C:
    /* CF2C 8000C32C 24420004 */   addiu     $v0, $v0, 0x4
    /* CF30 8000C330 0044082B */  sltu       $at, $v0, $a0
    /* CF34 8000C334 1420FFFD */  bnez       $at, .L8000C32C
    /* CF38 8000C338 AC43FFFC */   sw        $v1, -0x4($v0)
  .L8000C33C:
    /* CF3C 8000C33C 00C02025 */  or         $a0, $a2, $zero
    /* CF40 8000C340 0C005CBA */  jal        mmFree
    /* CF44 8000C344 AFA7001C */   sw        $a3, 0x1C($sp)
    /* CF48 8000C348 3C08800A */  lui        $t0, %hi(gLoadedDlls)
    /* CF4C 8000C34C 25087D10 */  addiu      $t0, $t0, %lo(gLoadedDlls)
    /* CF50 8000C350 8FA7001C */  lw         $a3, 0x1C($sp)
    /* CF54 8000C354 8D0E0000 */  lw         $t6, 0x0($t0)
    /* CF58 8000C358 2403FFFF */  addiu      $v1, $zero, -0x1
    /* CF5C 8000C35C 3C05800A */  lui        $a1, %hi(gLoadedDllCount)
    /* CF60 8000C360 01C77821 */  addu       $t7, $t6, $a3
    /* CF64 8000C364 24A57D14 */  addiu      $a1, $a1, %lo(gLoadedDllCount)
    /* CF68 8000C368 ADE30000 */  sw         $v1, 0x0($t7)
    /* CF6C 8000C36C 8CA20000 */  lw         $v0, 0x0($a1)
    /* CF70 8000C370 3C06800A */  lui        $a2, %hi(gLoadedDlls)
    /* CF74 8000C374 1040000B */  beqz       $v0, .L8000C3A4
    /* CF78 8000C378 00000000 */   nop
    /* CF7C 8000C37C 8CC67D10 */  lw         $a2, %lo(gLoadedDlls)($a2)
  .L8000C380:
    /* CF80 8000C380 0002C100 */  sll        $t8, $v0, 4
    /* CF84 8000C384 00D84821 */  addu       $t1, $a2, $t8
    /* CF88 8000C388 8D2AFFF0 */  lw         $t2, -0x10($t1)
    /* CF8C 8000C38C 244BFFFF */  addiu      $t3, $v0, -0x1
    /* CF90 8000C390 01601025 */  or         $v0, $t3, $zero
    /* CF94 8000C394 146A0003 */  bne        $v1, $t2, .L8000C3A4
    /* CF98 8000C398 00000000 */   nop
    /* CF9C 8000C39C 1560FFF8 */  bnez       $t3, .L8000C380
    /* CFA0 8000C3A0 ACAB0000 */   sw        $t3, 0x0($a1)
  .L8000C3A4:
    /* CFA4 8000C3A4 10000001 */  b          .L8000C3AC
    /* CFA8 8000C3A8 24020001 */   addiu     $v0, $zero, 0x1
  .L8000C3AC:
    /* CFAC 8000C3AC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* CFB0 8000C3B0 27BD0038 */  addiu      $sp, $sp, 0x38
    /* CFB4 8000C3B4 03E00008 */  jr         $ra
    /* CFB8 8000C3B8 00000000 */   nop
endlabel dllFree

/* Stub behind four entries of DLLSIMPORTTAB.bin whose functions no longer exist. Writes to address 0, i.e. crashes. */
glabel dllMissingImport
    /* CFBC 8000C3BC A0000000 */  sb         $zero, 0x0($zero)
    /* CFC0 8000C3C0 00001025 */  or         $v0, $zero, $zero
    /* CFC4 8000C3C4 03E00008 */  jr         $ra
    /* CFC8 8000C3C8 00000000 */   nop
endlabel dllMissingImport

glabel dllReadImage
    /* CFCC 8000C3CC 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* CFD0 8000C3D0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* CFD4 8000C3D4 AFB00018 */  sw         $s0, 0x18($sp)
    /* CFD8 8000C3D8 AFA40038 */  sw         $a0, 0x38($sp)
    /* CFDC 8000C3DC AFA5003C */  sw         $a1, 0x3C($sp)
    /* CFE0 8000C3E0 3087FFFF */  andi       $a3, $a0, 0xFFFF
    /* CFE4 8000C3E4 3C0F800A */  lui        $t7, %hi(gDllsTab)
    /* CFE8 8000C3E8 8DEF7D18 */  lw         $t7, %lo(gDllsTab)($t7)
    /* CFEC 8000C3EC 24E70001 */  addiu      $a3, $a3, 0x1
    /* CFF0 8000C3F0 30F8FFFF */  andi       $t8, $a3, 0xFFFF
    /* CFF4 8000C3F4 0018C8C0 */  sll        $t9, $t8, 3
    /* CFF8 8000C3F8 01F91021 */  addu       $v0, $t7, $t9
    /* CFFC 8000C3FC 8C430000 */  lw         $v1, 0x0($v0)
    /* D000 8000C400 8C4B0008 */  lw         $t3, 0x8($v0)
    /* D004 8000C404 8C490004 */  lw         $t1, 0x4($v0)
    /* D008 8000C408 24050004 */  addiu      $a1, $zero, 0x4
    /* D00C 8000C40C 01634023 */  subu       $t0, $t3, $v1
    /* D010 8000C410 01095021 */  addu       $t2, $t0, $t1
    /* D014 8000C414 01402025 */  or         $a0, $t2, $zero
    /* D018 8000C418 AFAA0024 */  sw         $t2, 0x24($sp)
    /* D01C 8000C41C AFA8002C */  sw         $t0, 0x2C($sp)
    /* D020 8000C420 00003025 */  or         $a2, $zero, $zero
    /* D024 8000C424 AFA30030 */  sw         $v1, 0x30($sp)
    /* D028 8000C428 0C005AAA */  jal        mmAlloc
    /* D02C 8000C42C AFA90028 */   sw        $t1, 0x28($sp)
    /* D030 8000C430 10400006 */  beqz       $v0, .L8000C44C
    /* D034 8000C434 00408025 */   or        $s0, $v0, $zero
    /* D038 8000C438 24040046 */  addiu      $a0, $zero, 0x46
    /* D03C 8000C43C 00402825 */  or         $a1, $v0, $zero
    /* D040 8000C440 8FA60030 */  lw         $a2, 0x30($sp)
    /* D044 8000C444 0C00DC91 */  jal        romReadFilePart
    /* D048 8000C448 8FA7002C */   lw        $a3, 0x2C($sp)
  .L8000C44C:
    /* D04C 8000C44C 12000010 */  beqz       $s0, .L8000C490
    /* D050 8000C450 8FA50028 */   lw        $a1, 0x28($sp)
    /* D054 8000C454 10A00003 */  beqz       $a1, .L8000C464
    /* D058 8000C458 8FAC002C */   lw        $t4, 0x2C($sp)
    /* D05C 8000C45C 0C01F3F8 */  jal        bzero
    /* D060 8000C460 020C2021 */   addu      $a0, $s0, $t4
  .L8000C464:
    /* D064 8000C464 0C00312A */  jal        dllRelocate
    /* D068 8000C468 02002025 */   or        $a0, $s0, $zero
    /* D06C 8000C46C 02002025 */  or         $a0, $s0, $zero
    /* D070 8000C470 0C01F420 */  jal        osInvalICache
    /* D074 8000C474 24054000 */   addiu     $a1, $zero, 0x4000
    /* D078 8000C478 02002025 */  or         $a0, $s0, $zero
    /* D07C 8000C47C 0C01F440 */  jal        osInvalDCache
    /* D080 8000C480 24054000 */   addiu     $a1, $zero, 0x4000
    /* D084 8000C484 8FAD0024 */  lw         $t5, 0x24($sp)
    /* D088 8000C488 8FAE003C */  lw         $t6, 0x3C($sp)
    /* D08C 8000C48C ADCD0000 */  sw         $t5, 0x0($t6)
  .L8000C490:
    /* D090 8000C490 02001025 */  or         $v0, $s0, $zero
    /* D094 8000C494 8FBF001C */  lw         $ra, 0x1C($sp)
    /* D098 8000C498 8FB00018 */  lw         $s0, 0x18($sp)
    /* D09C 8000C49C 27BD0038 */  addiu      $sp, $sp, 0x38
    /* D0A0 8000C4A0 03E00008 */  jr         $ra
    /* D0A4 8000C4A4 00000000 */   nop
endlabel dllReadImage

/* Fix up exports, GOT, gp setup code and data pointers. See docs/dll_format.md. */
glabel dllRelocate
    /* D0A8 8000C4A8 8C8E0000 */  lw         $t6, 0x0($a0)
    /* D0AC 8000C4AC 8C8F0010 */  lw         $t7, 0x10($a0)
    /* D0B0 8000C4B0 8C990014 */  lw         $t9, 0x14($a0)
    /* D0B4 8000C4B4 9485000C */  lhu        $a1, 0xC($a0)
    /* D0B8 8000C4B8 008E1021 */  addu       $v0, $a0, $t6
    /* D0BC 8000C4BC 01E2C021 */  addu       $t8, $t7, $v0
    /* D0C0 8000C4C0 03226021 */  addu       $t4, $t9, $v0
    /* D0C4 8000C4C4 AC980010 */  sw         $t8, 0x10($a0)
    /* D0C8 8000C4C8 AC8C0014 */  sw         $t4, 0x14($a0)
    /* D0CC 8000C4CC 10A0001C */  beqz       $a1, .L8000C540
    /* D0D0 8000C4D0 2483001C */   addiu     $v1, $a0, 0x1C
    /* D0D4 8000C4D4 30A70003 */  andi       $a3, $a1, 0x3
    /* D0D8 8000C4D8 00073823 */  negu       $a3, $a3
    /* D0DC 8000C4DC 10E00009 */  beqz       $a3, .L8000C504
    /* D0E0 8000C4E0 00E53021 */   addu      $a2, $a3, $a1
  .L8000C4E4:
    /* D0E4 8000C4E4 8C6D0000 */  lw         $t5, 0x0($v1)
    /* D0E8 8000C4E8 24A5FFFF */  addiu      $a1, $a1, -0x1
    /* D0EC 8000C4EC 24630004 */  addiu      $v1, $v1, 0x4
    /* D0F0 8000C4F0 01A27021 */  addu       $t6, $t5, $v0
    /* D0F4 8000C4F4 14C5FFFB */  bne        $a2, $a1, .L8000C4E4
    /* D0F8 8000C4F8 AC6EFFFC */   sw        $t6, -0x4($v1)
    /* D0FC 8000C4FC 50A00011 */  beql       $a1, $zero, .L8000C544
    /* D100 8000C500 8C830008 */   lw        $v1, 0x8($a0)
  .L8000C504:
    /* D104 8000C504 8C6F0000 */  lw         $t7, 0x0($v1)
    /* D108 8000C508 8C790004 */  lw         $t9, 0x4($v1)
    /* D10C 8000C50C 8C6D0008 */  lw         $t5, 0x8($v1)
    /* D110 8000C510 01E2C021 */  addu       $t8, $t7, $v0
    /* D114 8000C514 8C6F000C */  lw         $t7, 0xC($v1)
    /* D118 8000C518 AC780000 */  sw         $t8, 0x0($v1)
    /* D11C 8000C51C 24A5FFFC */  addiu      $a1, $a1, -0x4
    /* D120 8000C520 03226021 */  addu       $t4, $t9, $v0
    /* D124 8000C524 01A27021 */  addu       $t6, $t5, $v0
    /* D128 8000C528 01E2C021 */  addu       $t8, $t7, $v0
    /* D12C 8000C52C AC78000C */  sw         $t8, 0xC($v1)
    /* D130 8000C530 AC6E0008 */  sw         $t6, 0x8($v1)
    /* D134 8000C534 AC6C0004 */  sw         $t4, 0x4($v1)
    /* D138 8000C538 14A0FFF2 */  bnez       $a1, .L8000C504
    /* D13C 8000C53C 24630010 */   addiu     $v1, $v1, 0x10
  .L8000C540:
    /* D140 8000C540 8C830008 */  lw         $v1, 0x8($a0)
  .L8000C544:
    /* D144 8000C544 240AFFFF */  addiu      $t2, $zero, -0x1
    /* D148 8000C548 1143003D */  beq        $t2, $v1, .L8000C640
    /* D14C 8000C54C 00832821 */   addu      $a1, $a0, $v1
    /* D150 8000C550 8CB90000 */  lw         $t9, 0x0($a1)
    /* D154 8000C554 2408FFFE */  addiu      $t0, $zero, -0x2
    /* D158 8000C558 00A03025 */  or         $a2, $a1, $zero
    /* D15C 8000C55C 11190016 */  beq        $t0, $t9, .L8000C5B8
    /* D160 8000C560 3C0B7FFF */   lui       $t3, (0x7FFFFFFF >> 16)
    /* D164 8000C564 3C09800A */  lui        $t1, %hi(gDllImportTab)
    /* D168 8000C568 25297D20 */  addiu      $t1, $t1, %lo(gDllImportTab)
    /* D16C 8000C56C 8CC70000 */  lw         $a3, 0x0($a2)
    /* D170 8000C570 356BFFFF */  ori        $t3, $t3, (0x7FFFFFFF & 0xFFFF)
    /* D174 8000C574 3C038000 */  lui        $v1, (0x80000000 >> 16)
    /* D178 8000C578 00E36024 */  and        $t4, $a3, $v1
  .L8000C57C:
    /* D17C 8000C57C 51800009 */  beql       $t4, $zero, .L8000C5A4
    /* D180 8000C580 00E26021 */   addu      $t4, $a3, $v0
    /* D184 8000C584 8D2D0000 */  lw         $t5, 0x0($t1)
    /* D188 8000C588 00EB7024 */  and        $t6, $a3, $t3
    /* D18C 8000C58C 000E7880 */  sll        $t7, $t6, 2
    /* D190 8000C590 01AFC021 */  addu       $t8, $t5, $t7
    /* D194 8000C594 8F19FFFC */  lw         $t9, -0x4($t8)
    /* D198 8000C598 10000003 */  b          .L8000C5A8
    /* D19C 8000C59C ACD90000 */   sw        $t9, 0x0($a2)
    /* D1A0 8000C5A0 00E26021 */  addu       $t4, $a3, $v0
  .L8000C5A4:
    /* D1A4 8000C5A4 ACCC0000 */  sw         $t4, 0x0($a2)
  .L8000C5A8:
    /* D1A8 8000C5A8 8CC70004 */  lw         $a3, 0x4($a2)
    /* D1AC 8000C5AC 24C60004 */  addiu      $a2, $a2, 0x4
    /* D1B0 8000C5B0 5507FFF2 */  bnel       $t0, $a3, .L8000C57C
    /* D1B4 8000C5B4 00E36024 */   and       $t4, $a3, $v1
  .L8000C5B8:
    /* D1B8 8000C5B8 8CC70004 */  lw         $a3, 0x4($a2)
    /* D1BC 8000C5BC 240BFFFD */  addiu      $t3, $zero, -0x3
    /* D1C0 8000C5C0 24C60004 */  addiu      $a2, $a2, 0x4
    /* D1C4 8000C5C4 1167000F */  beq        $t3, $a3, .L8000C604
    /* D1C8 8000C5C8 00054402 */   srl       $t0, $a1, 16
    /* D1CC 8000C5CC 30A9FFFF */  andi       $t1, $a1, 0xFFFF
    /* D1D0 8000C5D0 00077082 */  srl        $t6, $a3, 2
  .L8000C5D4:
    /* D1D4 8000C5D4 000E6880 */  sll        $t5, $t6, 2
    /* D1D8 8000C5D8 004D1821 */  addu       $v1, $v0, $t5
    /* D1DC 8000C5DC 8C6F0000 */  lw         $t7, 0x0($v1)
    /* D1E0 8000C5E0 8C790004 */  lw         $t9, 0x4($v1)
    /* D1E4 8000C5E4 24C60004 */  addiu      $a2, $a2, 0x4
    /* D1E8 8000C5E8 01E8C025 */  or         $t8, $t7, $t0
    /* D1EC 8000C5EC 03296025 */  or         $t4, $t9, $t1
    /* D1F0 8000C5F0 AC780000 */  sw         $t8, 0x0($v1)
    /* D1F4 8000C5F4 AC6C0004 */  sw         $t4, 0x4($v1)
    /* D1F8 8000C5F8 8CC70000 */  lw         $a3, 0x0($a2)
    /* D1FC 8000C5FC 5567FFF5 */  bnel       $t3, $a3, .L8000C5D4
    /* D200 8000C600 00077082 */   srl       $t6, $a3, 2
  .L8000C604:
    /* D204 8000C604 8CC70004 */  lw         $a3, 0x4($a2)
    /* D208 8000C608 8C8E0004 */  lw         $t6, 0x4($a0)
    /* D20C 8000C60C 24C60004 */  addiu      $a2, $a2, 0x4
    /* D210 8000C610 1147000B */  beq        $t2, $a3, .L8000C640
    /* D214 8000C614 008E1021 */   addu      $v0, $a0, $t6
    /* D218 8000C618 00076882 */  srl        $t5, $a3, 2
  .L8000C61C:
    /* D21C 8000C61C 000D7880 */  sll        $t7, $t5, 2
    /* D220 8000C620 004F1821 */  addu       $v1, $v0, $t7
    /* D224 8000C624 8C780000 */  lw         $t8, 0x0($v1)
    /* D228 8000C628 24C60004 */  addiu      $a2, $a2, 0x4
    /* D22C 8000C62C 0302C821 */  addu       $t9, $t8, $v0
    /* D230 8000C630 AC790000 */  sw         $t9, 0x0($v1)
    /* D234 8000C634 8CC70000 */  lw         $a3, 0x0($a2)
    /* D238 8000C638 5547FFF8 */  bnel       $t2, $a3, .L8000C61C
    /* D23C 8000C63C 00076882 */   srl       $t5, $a3, 2
  .L8000C640:
    /* D240 8000C640 03E00008 */  jr         $ra
    /* D244 8000C644 00000000 */   nop
endlabel dllRelocate

/* walks the loaded DLLs and does nothing with them */
glabel dllEmptyLoop
    /* D248 8000C648 3C03800A */  lui        $v1, %hi(gLoadedDllCount)
    /* D24C 8000C64C 8C637D14 */  lw         $v1, %lo(gLoadedDllCount)($v1)
    /* D250 8000C650 00001025 */  or         $v0, $zero, $zero
    /* D254 8000C654 3C04800A */  lui        $a0, %hi(gLoadedDlls)
    /* D258 8000C658 18600006 */  blez       $v1, .L8000C674
    /* D25C 8000C65C 00032900 */   sll       $a1, $v1, 4
    /* D260 8000C660 8C847D10 */  lw         $a0, %lo(gLoadedDlls)($a0)
  .L8000C664:
    /* D264 8000C664 24420010 */  addiu      $v0, $v0, 0x10
    /* D268 8000C668 0045082A */  slt        $at, $v0, $a1
    /* D26C 8000C66C 1420FFFD */  bnez       $at, .L8000C664
    /* D270 8000C670 24840010 */   addiu     $a0, $a0, 0x10
  .L8000C674:
    /* D274 8000C674 03E00008 */  jr         $ra
    /* D278 8000C678 00000000 */   nop
endlabel dllEmptyLoop
    /* D27C 8000C67C 00000000 */  nop
