.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* DKR 92%. */
glabel strcpy
    /* 5FFE0 8005F3E0 90A20000 */  lbu        $v0, 0x0($a1)
    /* 5FFE4 8005F3E4 00801825 */  or         $v1, $a0, $zero
    /* 5FFE8 8005F3E8 24840001 */  addiu      $a0, $a0, 0x1
    /* 5FFEC 8005F3EC 24A50001 */  addiu      $a1, $a1, 0x1
    /* 5FFF0 8005F3F0 10400006 */  beqz       $v0, .L8005F40C
    /* 5FFF4 8005F3F4 A082FFFF */   sb        $v0, -0x1($a0)
  .L8005F3F8:
    /* 5FFF8 8005F3F8 90A20000 */  lbu        $v0, 0x0($a1)
    /* 5FFFC 8005F3FC 24840001 */  addiu      $a0, $a0, 0x1
    /* 60000 8005F400 24A50001 */  addiu      $a1, $a1, 0x1
    /* 60004 8005F404 1440FFFC */  bnez       $v0, .L8005F3F8
    /* 60008 8005F408 A082FFFF */   sb        $v0, -0x1($a0)
  .L8005F40C:
    /* 6000C 8005F40C 00601025 */  or         $v0, $v1, $zero
    /* 60010 8005F410 03E00008 */  jr         $ra
    /* 60014 8005F414 00000000 */   nop
endlabel strcpy

/* DKR 75%. */
glabel strcat
    /* 60018 8005F418 908E0000 */  lbu        $t6, 0x0($a0)
    /* 6001C 8005F41C 00801825 */  or         $v1, $a0, $zero
    /* 60020 8005F420 51C00006 */  beql       $t6, $zero, .L8005F43C
    /* 60024 8005F424 90A20000 */   lbu       $v0, 0x0($a1)
    /* 60028 8005F428 908F0001 */  lbu        $t7, 0x1($a0)
  .L8005F42C:
    /* 6002C 8005F42C 24840001 */  addiu      $a0, $a0, 0x1
    /* 60030 8005F430 55E0FFFE */  bnel       $t7, $zero, .L8005F42C
    /* 60034 8005F434 908F0001 */   lbu       $t7, 0x1($a0)
    /* 60038 8005F438 90A20000 */  lbu        $v0, 0x0($a1)
  .L8005F43C:
    /* 6003C 8005F43C 24840001 */  addiu      $a0, $a0, 0x1
    /* 60040 8005F440 24A50001 */  addiu      $a1, $a1, 0x1
    /* 60044 8005F444 10400006 */  beqz       $v0, .L8005F460
    /* 60048 8005F448 A082FFFF */   sb        $v0, -0x1($a0)
  .L8005F44C:
    /* 6004C 8005F44C 90A20000 */  lbu        $v0, 0x0($a1)
    /* 60050 8005F450 24840001 */  addiu      $a0, $a0, 0x1
    /* 60054 8005F454 24A50001 */  addiu      $a1, $a1, 0x1
    /* 60058 8005F458 1440FFFC */  bnez       $v0, .L8005F44C
    /* 6005C 8005F45C A082FFFF */   sb        $v0, -0x1($a0)
  .L8005F460:
    /* 60060 8005F460 00601025 */  or         $v0, $v1, $zero
    /* 60064 8005F464 03E00008 */  jr         $ra
    /* 60068 8005F468 00000000 */   nop
endlabel strcat

/* DKR 77%. */
glabel strcasecmp
    /* 6006C 8005F46C 90820000 */  lbu        $v0, 0x0($a0)
    /* 60070 8005F470 54400004 */  bnel       $v0, $zero, .L8005F484
    /* 60074 8005F474 304600FF */   andi      $a2, $v0, 0xFF
    /* 60078 8005F478 90AE0000 */  lbu        $t6, 0x0($a1)
    /* 6007C 8005F47C 11C00023 */  beqz       $t6, .L8005F50C
    /* 60080 8005F480 304600FF */   andi      $a2, $v0, 0xFF
  .L8005F484:
    /* 60084 8005F484 28C10061 */  slti       $at, $a2, 0x61
    /* 60088 8005F488 00C03825 */  or         $a3, $a2, $zero
    /* 6008C 8005F48C 14200005 */  bnez       $at, .L8005F4A4
    /* 60090 8005F490 90A30000 */   lbu       $v1, 0x0($a1)
    /* 60094 8005F494 28C1007B */  slti       $at, $a2, 0x7B
    /* 60098 8005F498 10200002 */  beqz       $at, .L8005F4A4
    /* 6009C 8005F49C 24C6FFE0 */   addiu     $a2, $a2, -0x20
    /* 600A0 8005F4A0 30C700FF */  andi       $a3, $a2, 0xFF
  .L8005F4A4:
    /* 600A4 8005F4A4 306200FF */  andi       $v0, $v1, 0xFF
    /* 600A8 8005F4A8 28410061 */  slti       $at, $v0, 0x61
    /* 600AC 8005F4AC 14200005 */  bnez       $at, .L8005F4C4
    /* 600B0 8005F4B0 00403025 */   or        $a2, $v0, $zero
    /* 600B4 8005F4B4 2841007B */  slti       $at, $v0, 0x7B
    /* 600B8 8005F4B8 10200002 */  beqz       $at, .L8005F4C4
    /* 600BC 8005F4BC 2442FFE0 */   addiu     $v0, $v0, -0x20
    /* 600C0 8005F4C0 304600FF */  andi       $a2, $v0, 0xFF
  .L8005F4C4:
    /* 600C4 8005F4C4 00E6082A */  slt        $at, $a3, $a2
    /* 600C8 8005F4C8 50200004 */  beql       $at, $zero, .L8005F4DC
    /* 600CC 8005F4CC 00C7082A */   slt       $at, $a2, $a3
    /* 600D0 8005F4D0 03E00008 */  jr         $ra
    /* 600D4 8005F4D4 2402FFFF */   addiu     $v0, $zero, -0x1
    /* 600D8 8005F4D8 00C7082A */  slt        $at, $a2, $a3
  .L8005F4DC:
    /* 600DC 8005F4DC 50200004 */  beql       $at, $zero, .L8005F4F0
    /* 600E0 8005F4E0 90820001 */   lbu       $v0, 0x1($a0)
    /* 600E4 8005F4E4 03E00008 */  jr         $ra
    /* 600E8 8005F4E8 24020001 */   addiu     $v0, $zero, 0x1
    /* 600EC 8005F4EC 90820001 */  lbu        $v0, 0x1($a0)
  .L8005F4F0:
    /* 600F0 8005F4F0 24840001 */  addiu      $a0, $a0, 0x1
    /* 600F4 8005F4F4 24A50001 */  addiu      $a1, $a1, 0x1
    /* 600F8 8005F4F8 5440FFE2 */  bnel       $v0, $zero, .L8005F484
    /* 600FC 8005F4FC 304600FF */   andi      $a2, $v0, 0xFF
    /* 60100 8005F500 90B90000 */  lbu        $t9, 0x0($a1)
    /* 60104 8005F504 5720FFDF */  bnel       $t9, $zero, .L8005F484
    /* 60108 8005F508 304600FF */   andi      $a2, $v0, 0xFF
  .L8005F50C:
    /* 6010C 8005F50C 00001025 */  or         $v0, $zero, $zero
    /* 60110 8005F510 03E00008 */  jr         $ra
    /* 60114 8005F514 00000000 */   nop
endlabel strcasecmp

/* DKR 68%. */
glabel strncasecmp
    /* 60118 8005F518 90820000 */  lbu        $v0, 0x0($a0)
    /* 6011C 8005F51C 14400004 */  bnez       $v0, .L8005F530
    /* 60120 8005F520 00000000 */   nop
    /* 60124 8005F524 90AE0000 */  lbu        $t6, 0x0($a1)
    /* 60128 8005F528 51C00028 */  beql       $t6, $zero, .L8005F5CC
    /* 6012C 8005F52C 00001025 */   or        $v0, $zero, $zero
  .L8005F530:
    /* 60130 8005F530 10C00025 */  beqz       $a2, .L8005F5C8
    /* 60134 8005F534 304700FF */   andi      $a3, $v0, 0xFF
  .L8005F538:
    /* 60138 8005F538 28E10061 */  slti       $at, $a3, 0x61
    /* 6013C 8005F53C 00E04025 */  or         $t0, $a3, $zero
    /* 60140 8005F540 14200005 */  bnez       $at, .L8005F558
    /* 60144 8005F544 90A30000 */   lbu       $v1, 0x0($a1)
    /* 60148 8005F548 28E1007B */  slti       $at, $a3, 0x7B
    /* 6014C 8005F54C 10200002 */  beqz       $at, .L8005F558
    /* 60150 8005F550 24E7FFE0 */   addiu     $a3, $a3, -0x20
    /* 60154 8005F554 30E800FF */  andi       $t0, $a3, 0xFF
  .L8005F558:
    /* 60158 8005F558 306200FF */  andi       $v0, $v1, 0xFF
    /* 6015C 8005F55C 28410061 */  slti       $at, $v0, 0x61
    /* 60160 8005F560 14200005 */  bnez       $at, .L8005F578
    /* 60164 8005F564 00403825 */   or        $a3, $v0, $zero
    /* 60168 8005F568 2841007B */  slti       $at, $v0, 0x7B
    /* 6016C 8005F56C 10200002 */  beqz       $at, .L8005F578
    /* 60170 8005F570 2442FFE0 */   addiu     $v0, $v0, -0x20
    /* 60174 8005F574 304700FF */  andi       $a3, $v0, 0xFF
  .L8005F578:
    /* 60178 8005F578 0107082A */  slt        $at, $t0, $a3
    /* 6017C 8005F57C 50200004 */  beql       $at, $zero, .L8005F590
    /* 60180 8005F580 00E8082A */   slt       $at, $a3, $t0
    /* 60184 8005F584 03E00008 */  jr         $ra
    /* 60188 8005F588 2402FFFF */   addiu     $v0, $zero, -0x1
    /* 6018C 8005F58C 00E8082A */  slt        $at, $a3, $t0
  .L8005F590:
    /* 60190 8005F590 50200004 */  beql       $at, $zero, .L8005F5A4
    /* 60194 8005F594 90820001 */   lbu       $v0, 0x1($a0)
    /* 60198 8005F598 03E00008 */  jr         $ra
    /* 6019C 8005F59C 24020001 */   addiu     $v0, $zero, 0x1
    /* 601A0 8005F5A0 90820001 */  lbu        $v0, 0x1($a0)
  .L8005F5A4:
    /* 601A4 8005F5A4 24840001 */  addiu      $a0, $a0, 0x1
    /* 601A8 8005F5A8 24A50001 */  addiu      $a1, $a1, 0x1
    /* 601AC 8005F5AC 14400004 */  bnez       $v0, .L8005F5C0
    /* 601B0 8005F5B0 24C6FFFF */   addiu     $a2, $a2, -0x1
    /* 601B4 8005F5B4 90B90000 */  lbu        $t9, 0x0($a1)
    /* 601B8 8005F5B8 53200004 */  beql       $t9, $zero, .L8005F5CC
    /* 601BC 8005F5BC 00001025 */   or        $v0, $zero, $zero
  .L8005F5C0:
    /* 601C0 8005F5C0 54C0FFDD */  bnel       $a2, $zero, .L8005F538
    /* 601C4 8005F5C4 304700FF */   andi      $a3, $v0, 0xFF
  .L8005F5C8:
    /* 601C8 8005F5C8 00001025 */  or         $v0, $zero, $zero
  .L8005F5CC:
    /* 601CC 8005F5CC 03E00008 */  jr         $ra
    /* 601D0 8005F5D0 00000000 */   nop
endlabel strncasecmp

/* DKR 92%. */
glabel memset
    /* 601D4 8005F5D4 2CC30001 */  sltiu      $v1, $a2, 0x1
    /* 601D8 8005F5D8 38630001 */  xori       $v1, $v1, 0x1
    /* 601DC 8005F5DC 00801025 */  or         $v0, $a0, $zero
    /* 601E0 8005F5E0 10600007 */  beqz       $v1, .L8005F600
    /* 601E4 8005F5E4 24C6FFFF */   addiu     $a2, $a2, -0x1
  .L8005F5E8:
    /* 601E8 8005F5E8 2CC30001 */  sltiu      $v1, $a2, 0x1
    /* 601EC 8005F5EC 38630001 */  xori       $v1, $v1, 0x1
    /* 601F0 8005F5F0 24C6FFFF */  addiu      $a2, $a2, -0x1
    /* 601F4 8005F5F4 A0450000 */  sb         $a1, 0x0($v0)
    /* 601F8 8005F5F8 1460FFFB */  bnez       $v1, .L8005F5E8
    /* 601FC 8005F5FC 24420001 */   addiu     $v0, $v0, 0x1
  .L8005F600:
    /* 60200 8005F600 00801025 */  or         $v0, $a0, $zero
    /* 60204 8005F604 03E00008 */  jr         $ra
    /* 60208 8005F608 00000000 */   nop
endlabel memset

/* DKR 69%. */
glabel _itoa
    /* 6020C 8005F60C 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 60210 8005F610 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 60214 8005F614 AFB10018 */  sw         $s1, 0x18($sp)
    /* 60218 8005F618 AFB00014 */  sw         $s0, 0x14($sp)
    /* 6021C 8005F61C AFA40038 */  sw         $a0, 0x38($sp)
    /* 60220 8005F620 AFA5003C */  sw         $a1, 0x3C($sp)
    /* 60224 8005F624 8FAE0048 */  lw         $t6, 0x48($sp)
    /* 60228 8005F628 00C08025 */  or         $s0, $a2, $zero
    /* 6022C 8005F62C 8FB80038 */  lw         $t8, 0x38($sp)
    /* 60230 8005F630 11C00004 */  beqz       $t6, .L8005F644
    /* 60234 8005F634 8FB9003C */   lw        $t9, 0x3C($sp)
    /* 60238 8005F638 3C11800A */  lui        $s1, %hi(D_8009AE18)
    /* 6023C 8005F63C 10000003 */  b          .L8005F64C
    /* 60240 8005F640 2631AE18 */   addiu     $s1, $s1, %lo(D_8009AE18)
  .L8005F644:
    /* 60244 8005F644 3C11800A */  lui        $s1, %hi(D_8009ADF0)
    /* 60248 8005F648 2631ADF0 */  addiu      $s1, $s1, %lo(D_8009ADF0)
  .L8005F64C:
    /* 6024C 8005F64C 17000003 */  bnez       $t8, .L8005F65C
    /* 60250 8005F650 24080000 */   addiu     $t0, $zero, 0x0
    /* 60254 8005F654 53200018 */  beql       $t9, $zero, .L8005F6B8
    /* 60258 8005F658 02001025 */   or        $v0, $s0, $zero
  .L8005F65C:
    /* 6025C 8005F65C AFA80020 */  sw         $t0, 0x20($sp)
    /* 60260 8005F660 AFA70024 */  sw         $a3, 0x24($sp)
  .L8005F664:
    /* 60264 8005F664 2610FFFF */  addiu      $s0, $s0, -0x1
  .L8005F668:
    /* 60268 8005F668 8FA40038 */  lw         $a0, 0x38($sp)
    /* 6026C 8005F66C 8FA5003C */  lw         $a1, 0x3C($sp)
    /* 60270 8005F670 8FA60020 */  lw         $a2, 0x20($sp)
    /* 60274 8005F674 0C01FB47 */  jal        __ull_rem
    /* 60278 8005F678 8FA70024 */   lw        $a3, 0x24($sp)
    /* 6027C 8005F67C 00715021 */  addu       $t2, $v1, $s1
    /* 60280 8005F680 914B0000 */  lbu        $t3, 0x0($t2)
    /* 60284 8005F684 A20B0000 */  sb         $t3, 0x0($s0)
    /* 60288 8005F688 8FA70024 */  lw         $a3, 0x24($sp)
    /* 6028C 8005F68C 8FA60020 */  lw         $a2, 0x20($sp)
    /* 60290 8005F690 8FA5003C */  lw         $a1, 0x3C($sp)
    /* 60294 8005F694 0C01FB56 */  jal        __ull_div
    /* 60298 8005F698 8FA40038 */   lw        $a0, 0x38($sp)
    /* 6029C 8005F69C AFA20038 */  sw         $v0, 0x38($sp)
    /* 602A0 8005F6A0 AFA3003C */  sw         $v1, 0x3C($sp)
    /* 602A4 8005F6A4 1440FFEF */  bnez       $v0, .L8005F664
    /* 602A8 8005F6A8 00606825 */   or        $t5, $v1, $zero
    /* 602AC 8005F6AC 55A0FFEE */  bnel       $t5, $zero, .L8005F668
    /* 602B0 8005F6B0 2610FFFF */   addiu     $s0, $s0, -0x1
    /* 602B4 8005F6B4 02001025 */  or         $v0, $s0, $zero
  .L8005F6B8:
    /* 602B8 8005F6B8 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 602BC 8005F6BC 8FB00014 */  lw         $s0, 0x14($sp)
    /* 602C0 8005F6C0 8FB10018 */  lw         $s1, 0x18($sp)
    /* 602C4 8005F6C4 03E00008 */  jr         $ra
    /* 602C8 8005F6C8 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel _itoa

/* numbers get control code 0x84 (fixed letter width) in front */
glabel vsprintfSetFixedWidth
    /* 602CC 8005F6CC 3C018009 */  lui        $at, %hi(D_800930E0)
    /* 602D0 8005F6D0 AC2430E0 */  sw         $a0, %lo(D_800930E0)($at)
    /* 602D4 8005F6D4 03E00008 */  jr         $ra
    /* 602D8 8005F6D8 00000000 */   nop
endlabel vsprintfSetFixedWidth

/* vsprintf with its arguments from the stack */
glabel sprintf
    /* 602DC 8005F6DC 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 602E0 8005F6E0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 602E4 8005F6E4 AFA50024 */  sw         $a1, 0x24($sp)
    /* 602E8 8005F6E8 AFA60028 */  sw         $a2, 0x28($sp)
    /* 602EC 8005F6EC AFA7002C */  sw         $a3, 0x2C($sp)
    /* 602F0 8005F6F0 8FA50024 */  lw         $a1, 0x24($sp)
    /* 602F4 8005F6F4 0C017DC3 */  jal        vsprintf
    /* 602F8 8005F6F8 27A60028 */   addiu     $a2, $sp, 0x28
    /* 602FC 8005F6FC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 60300 8005F700 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 60304 8005F704 03E00008 */  jr         $ra
    /* 60308 8005F708 00000000 */   nop
endlabel sprintf

/* Formatted text with all conversions; used by sprintf and diPrintf. */
glabel vsprintf
    /* 6030C 8005F70C 27BDFE70 */  addiu      $sp, $sp, -0x190
    /* 60310 8005F710 AFB20030 */  sw         $s2, 0x30($sp)
    /* 60314 8005F714 AFB00028 */  sw         $s0, 0x28($sp)
    /* 60318 8005F718 00808025 */  or         $s0, $a0, $zero
    /* 6031C 8005F71C 00C09025 */  or         $s2, $a2, $zero
    /* 60320 8005F720 AFBF004C */  sw         $ra, 0x4C($sp)
    /* 60324 8005F724 AFBE0048 */  sw         $fp, 0x48($sp)
    /* 60328 8005F728 AFB70044 */  sw         $s7, 0x44($sp)
    /* 6032C 8005F72C AFB60040 */  sw         $s6, 0x40($sp)
    /* 60330 8005F730 AFB5003C */  sw         $s5, 0x3C($sp)
    /* 60334 8005F734 AFB40038 */  sw         $s4, 0x38($sp)
    /* 60338 8005F738 AFB30034 */  sw         $s3, 0x34($sp)
    /* 6033C 8005F73C AFB1002C */  sw         $s1, 0x2C($sp)
    /* 60340 8005F740 F7B40020 */  sdc1       $f20, 0x20($sp)
    /* 60344 8005F744 90AE0000 */  lbu        $t6, 0x0($a1)
    /* 60348 8005F748 00004825 */  or         $t1, $zero, $zero
    /* 6034C 8005F74C 00A05825 */  or         $t3, $a1, $zero
    /* 60350 8005F750 11C004BC */  beqz       $t6, .L80060A44
    /* 60354 8005F754 3C013F80 */   lui       $at, (0x3F800000 >> 16)
    /* 60358 8005F758 90A30000 */  lbu        $v1, 0x0($a1)
    /* 6035C 8005F75C 4481A000 */  mtc1       $at, $f20
    /* 60360 8005F760 3C014120 */  lui        $at, (0x41200000 >> 16)
    /* 60364 8005F764 44819000 */  mtc1       $at, $f18
    /* 60368 8005F768 C7B000C4 */  lwc1       $f16, 0xC4($sp)
    /* 6036C 8005F76C 8FB300B4 */  lw         $s3, 0xB4($sp)
    /* 60370 8005F770 240D0020 */  addiu      $t5, $zero, 0x20
    /* 60374 8005F774 24040025 */  addiu      $a0, $zero, 0x25
    /* 60378 8005F778 00601025 */  or         $v0, $v1, $zero
  .L8005F77C:
    /* 6037C 8005F77C 50820011 */  beql       $a0, $v0, .L8005F7C4
    /* 60380 8005F780 91630001 */   lbu       $v1, 0x1($t3)
    /* 60384 8005F784 108204AB */  beq        $a0, $v0, .L80060A34
    /* 60388 8005F788 00000000 */   nop
    /* 6038C 8005F78C 104004A9 */  beqz       $v0, .L80060A34
    /* 60390 8005F790 00000000 */   nop
    /* 60394 8005F794 A2030000 */  sb         $v1, 0x0($s0)
  .L8005F798:
    /* 60398 8005F798 91630001 */  lbu        $v1, 0x1($t3)
    /* 6039C 8005F79C 25290001 */  addiu      $t1, $t1, 0x1
    /* 603A0 8005F7A0 26100001 */  addiu      $s0, $s0, 0x1
    /* 603A4 8005F7A4 256B0001 */  addiu      $t3, $t3, 0x1
    /* 603A8 8005F7A8 108304A2 */  beq        $a0, $v1, .L80060A34
    /* 603AC 8005F7AC 00601025 */   or        $v0, $v1, $zero
    /* 603B0 8005F7B0 5440FFF9 */  bnel       $v0, $zero, .L8005F798
    /* 603B4 8005F7B4 A2030000 */   sb        $v1, 0x0($s0)
    /* 603B8 8005F7B8 1000049E */  b          .L80060A34
    /* 603BC 8005F7BC 00000000 */   nop
    /* 603C0 8005F7C0 91630001 */  lbu        $v1, 0x1($t3)
  .L8005F7C4:
    /* 603C4 8005F7C4 256B0001 */  addiu      $t3, $t3, 0x1
    /* 603C8 8005F7C8 0000F025 */  or         $fp, $zero, $zero
    /* 603CC 8005F7CC 14830009 */  bne        $a0, $v1, .L8005F7F4
    /* 603D0 8005F7D0 00601025 */   or        $v0, $v1, $zero
    /* 603D4 8005F7D4 240F0025 */  addiu      $t7, $zero, 0x25
    /* 603D8 8005F7D8 A20F0000 */  sb         $t7, 0x0($s0)
    /* 603DC 8005F7DC 91630001 */  lbu        $v1, 0x1($t3)
    /* 603E0 8005F7E0 256B0001 */  addiu      $t3, $t3, 0x1
    /* 603E4 8005F7E4 25290001 */  addiu      $t1, $t1, 0x1
    /* 603E8 8005F7E8 26100001 */  addiu      $s0, $s0, 0x1
    /* 603EC 8005F7EC 10000491 */  b          .L80060A34
    /* 603F0 8005F7F0 00601025 */   or        $v0, $v1, $zero
  .L8005F7F4:
    /* 603F4 8005F7F4 24010020 */  addiu      $at, $zero, 0x20
    /* 603F8 8005F7F8 0000B825 */  or         $s7, $zero, $zero
    /* 603FC 8005F7FC 0000A825 */  or         $s5, $zero, $zero
    /* 60400 8005F800 0000B025 */  or         $s6, $zero, $zero
    /* 60404 8005F804 31AC00FF */  andi       $t4, $t5, 0xFF
    /* 60408 8005F808 00004025 */  or         $t0, $zero, $zero
    /* 6040C 8005F80C 240AFFFF */  addiu      $t2, $zero, -0x1
    /* 60410 8005F810 00002025 */  or         $a0, $zero, $zero
    /* 60414 8005F814 00002825 */  or         $a1, $zero, $zero
    /* 60418 8005F818 10410009 */  beq        $v0, $at, .L8005F840
    /* 6041C 8005F81C 00003025 */   or        $a2, $zero, $zero
    /* 60420 8005F820 2401002B */  addiu      $at, $zero, 0x2B
    /* 60424 8005F824 10410006 */  beq        $v0, $at, .L8005F840
    /* 60428 8005F828 2401002D */   addiu     $at, $zero, 0x2D
    /* 6042C 8005F82C 10410004 */  beq        $v0, $at, .L8005F840
    /* 60430 8005F830 24010023 */   addiu     $at, $zero, 0x23
    /* 60434 8005F834 10410002 */  beq        $v0, $at, .L8005F840
    /* 60438 8005F838 24010030 */   addiu     $at, $zero, 0x30
    /* 6043C 8005F83C 14410023 */  bne        $v0, $at, .L8005F8CC
  .L8005F840:
    /* 60440 8005F840 2458FFE0 */   addiu     $t8, $v0, -0x20
  .L8005F844:
    /* 60444 8005F844 2F010011 */  sltiu      $at, $t8, 0x11
    /* 60448 8005F848 10200010 */  beqz       $at, .L8005F88C
    /* 6044C 8005F84C 256B0001 */   addiu     $t3, $t3, 0x1
    /* 60450 8005F850 0018C080 */  sll        $t8, $t8, 2
    /* 60454 8005F854 3C01800A */  lui        $at, %hi(jtbl_8009AE9C)
    /* 60458 8005F858 00380821 */  addu       $at, $at, $t8
    /* 6045C 8005F85C 8C38AE9C */  lw         $t8, %lo(jtbl_8009AE9C)($at)
    /* 60460 8005F860 03000008 */  jr         $t8
    /* 60464 8005F864 00000000 */   nop
  jlabel .L8005F868
    /* 60468 8005F868 10000008 */  b          .L8005F88C
    /* 6046C 8005F86C 24160001 */   addiu     $s6, $zero, 0x1
  jlabel .L8005F870
    /* 60470 8005F870 10000006 */  b          .L8005F88C
    /* 60474 8005F874 24150001 */   addiu     $s5, $zero, 0x1
  jlabel .L8005F878
    /* 60478 8005F878 10000004 */  b          .L8005F88C
    /* 6047C 8005F87C 24170001 */   addiu     $s7, $zero, 0x1
  jlabel .L8005F880
    /* 60480 8005F880 10000002 */  b          .L8005F88C
    /* 60484 8005F884 241E0001 */   addiu     $fp, $zero, 0x1
  jlabel .L8005F888
    /* 60488 8005F888 240C0030 */  addiu      $t4, $zero, 0x30
  jlabel .L8005F88C
    /* 6048C 8005F88C 91630000 */  lbu        $v1, 0x0($t3)
    /* 60490 8005F890 24010020 */  addiu      $at, $zero, 0x20
    /* 60494 8005F894 1061FFEA */  beq        $v1, $at, .L8005F840
    /* 60498 8005F898 00601025 */   or        $v0, $v1, $zero
    /* 6049C 8005F89C 2401002B */  addiu      $at, $zero, 0x2B
    /* 604A0 8005F8A0 5061FFE8 */  beql       $v1, $at, .L8005F844
    /* 604A4 8005F8A4 2458FFE0 */   addiu     $t8, $v0, -0x20
    /* 604A8 8005F8A8 2401002D */  addiu      $at, $zero, 0x2D
    /* 604AC 8005F8AC 5061FFE5 */  beql       $v1, $at, .L8005F844
    /* 604B0 8005F8B0 2458FFE0 */   addiu     $t8, $v0, -0x20
    /* 604B4 8005F8B4 24010023 */  addiu      $at, $zero, 0x23
    /* 604B8 8005F8B8 5061FFE2 */  beql       $v1, $at, .L8005F844
    /* 604BC 8005F8BC 2458FFE0 */   addiu     $t8, $v0, -0x20
    /* 604C0 8005F8C0 24010030 */  addiu      $at, $zero, 0x30
    /* 604C4 8005F8C4 5061FFDF */  beql       $v1, $at, .L8005F844
    /* 604C8 8005F8C8 2458FFE0 */   addiu     $t8, $v0, -0x20
  .L8005F8CC:
    /* 604CC 8005F8CC 12E00002 */  beqz       $s7, .L8005F8D8
    /* 604D0 8005F8D0 2401002A */   addiu     $at, $zero, 0x2A
    /* 604D4 8005F8D4 31AC00FF */  andi       $t4, $t5, 0xFF
  .L8005F8D8:
    /* 604D8 8005F8D8 5441000F */  bnel       $v0, $at, .L8005F918
    /* 604DC 8005F8DC 28410030 */   slti      $at, $v0, 0x30
    /* 604E0 8005F8E0 26520003 */  addiu      $s2, $s2, 0x3
    /* 604E4 8005F8E4 2401FFFC */  addiu      $at, $zero, -0x4
    /* 604E8 8005F8E8 0241C824 */  and        $t9, $s2, $at
    /* 604EC 8005F8EC 27320004 */  addiu      $s2, $t9, 0x4
    /* 604F0 8005F8F0 8E48FFFC */  lw         $t0, -0x4($s2)
    /* 604F4 8005F8F4 05030004 */  bgezl      $t0, .L8005F908
    /* 604F8 8005F8F8 91630001 */   lbu       $v1, 0x1($t3)
    /* 604FC 8005F8FC 00084023 */  negu       $t0, $t0
    /* 60500 8005F900 24170001 */  addiu      $s7, $zero, 0x1
    /* 60504 8005F904 91630001 */  lbu        $v1, 0x1($t3)
  .L8005F908:
    /* 60508 8005F908 256B0001 */  addiu      $t3, $t3, 0x1
    /* 6050C 8005F90C 10000013 */  b          .L8005F95C
    /* 60510 8005F910 00601025 */   or        $v0, $v1, $zero
    /* 60514 8005F914 28410030 */  slti       $at, $v0, 0x30
  .L8005F918:
    /* 60518 8005F918 14200010 */  bnez       $at, .L8005F95C
    /* 6051C 8005F91C 2841003A */   slti      $at, $v0, 0x3A
    /* 60520 8005F920 5020000F */  beql       $at, $zero, .L8005F960
    /* 60524 8005F924 2401002E */   addiu     $at, $zero, 0x2E
    /* 60528 8005F928 91630001 */  lbu        $v1, 0x1($t3)
  .L8005F92C:
    /* 6052C 8005F92C 00087080 */  sll        $t6, $t0, 2
    /* 60530 8005F930 01C87021 */  addu       $t6, $t6, $t0
    /* 60534 8005F934 000E7040 */  sll        $t6, $t6, 1
    /* 60538 8005F938 01C24021 */  addu       $t0, $t6, $v0
    /* 6053C 8005F93C 28610030 */  slti       $at, $v1, 0x30
    /* 60540 8005F940 2508FFD0 */  addiu      $t0, $t0, -0x30
    /* 60544 8005F944 256B0001 */  addiu      $t3, $t3, 0x1
    /* 60548 8005F948 14200004 */  bnez       $at, .L8005F95C
    /* 6054C 8005F94C 00601025 */   or        $v0, $v1, $zero
    /* 60550 8005F950 2841003A */  slti       $at, $v0, 0x3A
    /* 60554 8005F954 5420FFF5 */  bnel       $at, $zero, .L8005F92C
    /* 60558 8005F958 91630001 */   lbu       $v1, 0x1($t3)
  .L8005F95C:
    /* 6055C 8005F95C 2401002E */  addiu      $at, $zero, 0x2E
  .L8005F960:
    /* 60560 8005F960 5441002A */  bnel       $v0, $at, .L8005FA0C
    /* 60564 8005F964 24010068 */   addiu     $at, $zero, 0x68
    /* 60568 8005F968 91630001 */  lbu        $v1, 0x1($t3)
    /* 6056C 8005F96C 2401002A */  addiu      $at, $zero, 0x2A
    /* 60570 8005F970 256B0001 */  addiu      $t3, $t3, 0x1
    /* 60574 8005F974 1461000D */  bne        $v1, $at, .L8005F9AC
    /* 60578 8005F978 00601025 */   or        $v0, $v1, $zero
    /* 6057C 8005F97C 26520003 */  addiu      $s2, $s2, 0x3
    /* 60580 8005F980 2401FFFC */  addiu      $at, $zero, -0x4
    /* 60584 8005F984 02417824 */  and        $t7, $s2, $at
    /* 60588 8005F988 25F20004 */  addiu      $s2, $t7, 0x4
    /* 6058C 8005F98C 8E4AFFFC */  lw         $t2, -0x4($s2)
    /* 60590 8005F990 05430003 */  bgezl      $t2, .L8005F9A0
    /* 60594 8005F994 91630001 */   lbu       $v1, 0x1($t3)
    /* 60598 8005F998 240AFFFF */  addiu      $t2, $zero, -0x1
    /* 6059C 8005F99C 91630001 */  lbu        $v1, 0x1($t3)
  .L8005F9A0:
    /* 605A0 8005F9A0 256B0001 */  addiu      $t3, $t3, 0x1
    /* 605A4 8005F9A4 10000018 */  b          .L8005FA08
    /* 605A8 8005F9A8 00601025 */   or        $v0, $v1, $zero
  .L8005F9AC:
    /* 605AC 8005F9AC 28410030 */  slti       $at, $v0, 0x30
    /* 605B0 8005F9B0 14200015 */  bnez       $at, .L8005FA08
    /* 605B4 8005F9B4 2841003A */   slti      $at, $v0, 0x3A
    /* 605B8 8005F9B8 10200013 */  beqz       $at, .L8005FA08
    /* 605BC 8005F9BC 28410030 */   slti      $at, $v0, 0x30
    /* 605C0 8005F9C0 14200011 */  bnez       $at, .L8005FA08
    /* 605C4 8005F9C4 00005025 */   or        $t2, $zero, $zero
    /* 605C8 8005F9C8 2841003A */  slti       $at, $v0, 0x3A
    /* 605CC 8005F9CC 5020000F */  beql       $at, $zero, .L8005FA0C
    /* 605D0 8005F9D0 24010068 */   addiu     $at, $zero, 0x68
    /* 605D4 8005F9D4 91630001 */  lbu        $v1, 0x1($t3)
  .L8005F9D8:
    /* 605D8 8005F9D8 000AC080 */  sll        $t8, $t2, 2
    /* 605DC 8005F9DC 030AC021 */  addu       $t8, $t8, $t2
    /* 605E0 8005F9E0 0018C040 */  sll        $t8, $t8, 1
    /* 605E4 8005F9E4 03025021 */  addu       $t2, $t8, $v0
    /* 605E8 8005F9E8 28610030 */  slti       $at, $v1, 0x30
    /* 605EC 8005F9EC 254AFFD0 */  addiu      $t2, $t2, -0x30
    /* 605F0 8005F9F0 256B0001 */  addiu      $t3, $t3, 0x1
    /* 605F4 8005F9F4 14200004 */  bnez       $at, .L8005FA08
    /* 605F8 8005F9F8 00601025 */   or        $v0, $v1, $zero
    /* 605FC 8005F9FC 2841003A */  slti       $at, $v0, 0x3A
    /* 60600 8005FA00 5420FFF5 */  bnel       $at, $zero, .L8005F9D8
    /* 60604 8005FA04 91630001 */   lbu       $v1, 0x1($t3)
  .L8005FA08:
    /* 60608 8005FA08 24010068 */  addiu      $at, $zero, 0x68
  .L8005FA0C:
    /* 6060C 8005FA0C 10410008 */  beq        $v0, $at, .L8005FA30
    /* 60610 8005FA10 2401006C */   addiu     $at, $zero, 0x6C
    /* 60614 8005FA14 10410006 */  beq        $v0, $at, .L8005FA30
    /* 60618 8005FA18 2401004C */   addiu     $at, $zero, 0x4C
    /* 6061C 8005FA1C 10410004 */  beq        $v0, $at, .L8005FA30
    /* 60620 8005FA20 2401005A */   addiu     $at, $zero, 0x5A
    /* 60624 8005FA24 10410002 */  beq        $v0, $at, .L8005FA30
    /* 60628 8005FA28 24010071 */   addiu     $at, $zero, 0x71
    /* 6062C 8005FA2C 14410027 */  bne        $v0, $at, .L8005FACC
  .L8005FA30:
    /* 60630 8005FA30 2459FFB4 */   addiu     $t9, $v0, -0x4C
  .L8005FA34:
    /* 60634 8005FA34 2F210026 */  sltiu      $at, $t9, 0x26
    /* 60638 8005FA38 10200014 */  beqz       $at, .L8005FA8C
    /* 6063C 8005FA3C 256B0001 */   addiu     $t3, $t3, 0x1
    /* 60640 8005FA40 0019C880 */  sll        $t9, $t9, 2
    /* 60644 8005FA44 3C01800A */  lui        $at, %hi(jtbl_8009AEE0)
    /* 60648 8005FA48 00390821 */  addu       $at, $at, $t9
    /* 6064C 8005FA4C 8C39AEE0 */  lw         $t9, %lo(jtbl_8009AEE0)($at)
    /* 60650 8005FA50 03200008 */  jr         $t9
    /* 60654 8005FA54 00000000 */   nop
  jlabel .L8005FA58
    /* 60658 8005FA58 1000000C */  b          .L8005FA8C
    /* 6065C 8005FA5C 24060001 */   addiu     $a2, $zero, 0x1
  jlabel .L8005FA60
    /* 60660 8005FA60 10A00003 */  beqz       $a1, .L8005FA70
    /* 60664 8005FA64 00000000 */   nop
    /* 60668 8005FA68 10000008 */  b          .L8005FA8C
    /* 6066C 8005FA6C 24040001 */   addiu     $a0, $zero, 0x1
  .L8005FA70:
    /* 60670 8005FA70 10000006 */  b          .L8005FA8C
    /* 60674 8005FA74 24050001 */   addiu     $a1, $zero, 0x1
  jlabel .L8005FA78
    /* 60678 8005FA78 10000004 */  b          .L8005FA8C
    /* 6067C 8005FA7C 24040001 */   addiu     $a0, $zero, 0x1
  jlabel .L8005FA80
    /* 60680 8005FA80 10000002 */  b          .L8005FA8C
    /* 60684 8005FA84 24050001 */   addiu     $a1, $zero, 0x1
  jlabel .L8005FA88
    /* 60688 8005FA88 24040001 */  addiu      $a0, $zero, 0x1
  jlabel .L8005FA8C
    /* 6068C 8005FA8C 91630000 */  lbu        $v1, 0x0($t3)
    /* 60690 8005FA90 24010068 */  addiu      $at, $zero, 0x68
    /* 60694 8005FA94 1061FFE6 */  beq        $v1, $at, .L8005FA30
    /* 60698 8005FA98 00601025 */   or        $v0, $v1, $zero
    /* 6069C 8005FA9C 2401006C */  addiu      $at, $zero, 0x6C
    /* 606A0 8005FAA0 5061FFE4 */  beql       $v1, $at, .L8005FA34
    /* 606A4 8005FAA4 2459FFB4 */   addiu     $t9, $v0, -0x4C
    /* 606A8 8005FAA8 2401004C */  addiu      $at, $zero, 0x4C
    /* 606AC 8005FAAC 5061FFE1 */  beql       $v1, $at, .L8005FA34
    /* 606B0 8005FAB0 2459FFB4 */   addiu     $t9, $v0, -0x4C
    /* 606B4 8005FAB4 2401005A */  addiu      $at, $zero, 0x5A
    /* 606B8 8005FAB8 5061FFDE */  beql       $v1, $at, .L8005FA34
    /* 606BC 8005FABC 2459FFB4 */   addiu     $t9, $v0, -0x4C
    /* 606C0 8005FAC0 24010071 */  addiu      $at, $zero, 0x71
    /* 606C4 8005FAC4 5061FFDB */  beql       $v1, $at, .L8005FA34
    /* 606C8 8005FAC8 2459FFB4 */   addiu     $t9, $v0, -0x4C
  .L8005FACC:
    /* 606CC 8005FACC 307400FF */  andi       $s4, $v1, 0xFF
    /* 606D0 8005FAD0 268EFFBB */  addiu      $t6, $s4, -0x45
    /* 606D4 8005FAD4 2DC10034 */  sltiu      $at, $t6, 0x34
    /* 606D8 8005FAD8 256B0001 */  addiu      $t3, $t3, 0x1
    /* 606DC 8005FADC 102003CB */  beqz       $at, .L80060A0C
    /* 606E0 8005FAE0 A3B40172 */   sb        $s4, 0x172($sp)
    /* 606E4 8005FAE4 000E7080 */  sll        $t6, $t6, 2
    /* 606E8 8005FAE8 3C01800A */  lui        $at, %hi(jtbl_8009AF78)
    /* 606EC 8005FAEC 002E0821 */  addu       $at, $at, $t6
    /* 606F0 8005FAF0 8C2EAF78 */  lw         $t6, %lo(jtbl_8009AF78)($at)
    /* 606F4 8005FAF4 01C00008 */  jr         $t6
    /* 606F8 8005FAF8 00000000 */   nop
  jlabel .L8005FAFC
    /* 606FC 8005FAFC 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 60700 8005FB00 2407000A */  addiu      $a3, $zero, 0xA
    /* 60704 8005FB04 8C6330E0 */  lw         $v1, %lo(D_800930E0)($v1)
    /* 60708 8005FB08 1080000A */  beqz       $a0, .L8005FB34
    /* 6070C 8005FB0C 27BF0153 */   addiu     $ra, $sp, 0x153
    /* 60710 8005FB10 26520007 */  addiu      $s2, $s2, 0x7
    /* 60714 8005FB14 2401FFF8 */  addiu      $at, $zero, -0x8
    /* 60718 8005FB18 02417824 */  and        $t7, $s2, $at
    /* 6071C 8005FB1C 25F20008 */  addiu      $s2, $t7, 0x8
    /* 60720 8005FB20 8E58FFF8 */  lw         $t8, -0x8($s2)
    /* 60724 8005FB24 8E59FFFC */  lw         $t9, -0x4($s2)
    /* 60728 8005FB28 AFB80158 */  sw         $t8, 0x158($sp)
    /* 6072C 8005FB2C 1000001D */  b          .L8005FBA4
    /* 60730 8005FB30 AFB9015C */   sw        $t9, 0x15C($sp)
  .L8005FB34:
    /* 60734 8005FB34 10A00009 */  beqz       $a1, .L8005FB5C
    /* 60738 8005FB38 2401FFFC */   addiu     $at, $zero, -0x4
    /* 6073C 8005FB3C 26520003 */  addiu      $s2, $s2, 0x3
    /* 60740 8005FB40 02417024 */  and        $t6, $s2, $at
    /* 60744 8005FB44 25D20004 */  addiu      $s2, $t6, 0x4
    /* 60748 8005FB48 8E4FFFFC */  lw         $t7, -0x4($s2)
    /* 6074C 8005FB4C 000FC7C3 */  sra        $t8, $t7, 31
    /* 60750 8005FB50 AFB80158 */  sw         $t8, 0x158($sp)
    /* 60754 8005FB54 10000013 */  b          .L8005FBA4
    /* 60758 8005FB58 AFAF015C */   sw        $t7, 0x15C($sp)
  .L8005FB5C:
    /* 6075C 8005FB5C 14C0000A */  bnez       $a2, .L8005FB88
    /* 60760 8005FB60 2401FFFC */   addiu     $at, $zero, -0x4
    /* 60764 8005FB64 26520003 */  addiu      $s2, $s2, 0x3
    /* 60768 8005FB68 2401FFFC */  addiu      $at, $zero, -0x4
    /* 6076C 8005FB6C 02417024 */  and        $t6, $s2, $at
    /* 60770 8005FB70 25D20004 */  addiu      $s2, $t6, 0x4
    /* 60774 8005FB74 8E4FFFFC */  lw         $t7, -0x4($s2)
    /* 60778 8005FB78 000FC7C3 */  sra        $t8, $t7, 31
    /* 6077C 8005FB7C AFB80158 */  sw         $t8, 0x158($sp)
    /* 60780 8005FB80 10000008 */  b          .L8005FBA4
    /* 60784 8005FB84 AFAF015C */   sw        $t7, 0x15C($sp)
  .L8005FB88:
    /* 60788 8005FB88 26520003 */  addiu      $s2, $s2, 0x3
    /* 6078C 8005FB8C 02417024 */  and        $t6, $s2, $at
    /* 60790 8005FB90 25D20004 */  addiu      $s2, $t6, 0x4
    /* 60794 8005FB94 864FFFFE */  lh         $t7, -0x2($s2)
    /* 60798 8005FB98 000FC7C3 */  sra        $t8, $t7, 31
    /* 6079C 8005FB9C AFB80158 */  sw         $t8, 0x158($sp)
    /* 607A0 8005FBA0 AFAF015C */  sw         $t7, 0x15C($sp)
  .L8005FBA4:
    /* 607A4 8005FBA4 8FAE0158 */  lw         $t6, 0x158($sp)
    /* 607A8 8005FBA8 8FAF015C */  lw         $t7, 0x15C($sp)
    /* 607AC 8005FBAC 29C20000 */  slti       $v0, $t6, 0x0
    /* 607B0 8005FBB0 1C400004 */  bgtz       $v0, .L8005FBC4
    /* 607B4 8005FBB4 2DE10001 */   sltiu     $at, $t7, 0x1
    /* 607B8 8005FBB8 5DC00003 */  bgtzl      $t6, .L8005FBC8
    /* 607BC 8005FBBC 305800FF */   andi      $t8, $v0, 0xFF
    /* 607C0 8005FBC0 2DE20000 */  sltiu      $v0, $t7, 0x0
  .L8005FBC4:
    /* 607C4 8005FBC4 305800FF */  andi       $t8, $v0, 0xFF
  .L8005FBC8:
    /* 607C8 8005FBC8 13000007 */  beqz       $t8, .L8005FBE8
    /* 607CC 8005FBCC 305100FF */   andi      $s1, $v0, 0xFF
    /* 607D0 8005FBD0 01C0C027 */  not        $t8, $t6
    /* 607D4 8005FBD4 0301C021 */  addu       $t8, $t8, $at
    /* 607D8 8005FBD8 000FC823 */  negu       $t9, $t7
    /* 607DC 8005FBDC AFB90164 */  sw         $t9, 0x164($sp)
    /* 607E0 8005FBE0 1000004B */  b          .L8005FD10
    /* 607E4 8005FBE4 AFB80160 */   sw        $t8, 0x160($sp)
  .L8005FBE8:
    /* 607E8 8005FBE8 8FAE0158 */  lw         $t6, 0x158($sp)
    /* 607EC 8005FBEC 8FAF015C */  lw         $t7, 0x15C($sp)
    /* 607F0 8005FBF0 AFAE0160 */  sw         $t6, 0x160($sp)
    /* 607F4 8005FBF4 10000046 */  b          .L8005FD10
    /* 607F8 8005FBF8 AFAF0164 */   sw        $t7, 0x164($sp)
  jlabel .L8005FBFC
    /* 607FC 8005FBFC 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 60800 8005FC00 2407000A */  addiu      $a3, $zero, 0xA
    /* 60804 8005FC04 8C6330E0 */  lw         $v1, %lo(D_800930E0)($v1)
    /* 60808 8005FC08 0000A825 */  or         $s5, $zero, $zero
    /* 6080C 8005FC0C 0000B025 */  or         $s6, $zero, $zero
    /* 60810 8005FC10 00008825 */  or         $s1, $zero, $zero
    /* 60814 8005FC14 10000018 */  b          .L8005FC78
    /* 60818 8005FC18 27BF0153 */   addiu     $ra, $sp, 0x153
  jlabel .L8005FC1C
    /* 6081C 8005FC1C 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 60820 8005FC20 24070008 */  addiu      $a3, $zero, 0x8
    /* 60824 8005FC24 8C6330E0 */  lw         $v1, %lo(D_800930E0)($v1)
    /* 60828 8005FC28 0000A825 */  or         $s5, $zero, $zero
    /* 6082C 8005FC2C 0000B025 */  or         $s6, $zero, $zero
    /* 60830 8005FC30 00008825 */  or         $s1, $zero, $zero
    /* 60834 8005FC34 10000010 */  b          .L8005FC78
    /* 60838 8005FC38 27BF0153 */   addiu     $ra, $sp, 0x153
  jlabel .L8005FC3C
    /* 6083C 8005FC3C 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 60840 8005FC40 24070010 */  addiu      $a3, $zero, 0x10
    /* 60844 8005FC44 8C6330E0 */  lw         $v1, %lo(D_800930E0)($v1)
    /* 60848 8005FC48 0000A825 */  or         $s5, $zero, $zero
    /* 6084C 8005FC4C 0000B025 */  or         $s6, $zero, $zero
    /* 60850 8005FC50 00008825 */  or         $s1, $zero, $zero
    /* 60854 8005FC54 10000008 */  b          .L8005FC78
    /* 60858 8005FC58 27BF0153 */   addiu     $ra, $sp, 0x153
  jlabel .L8005FC5C
    /* 6085C 8005FC5C 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 60860 8005FC60 24070010 */  addiu      $a3, $zero, 0x10
    /* 60864 8005FC64 8C6330E0 */  lw         $v1, %lo(D_800930E0)($v1)
    /* 60868 8005FC68 0000A825 */  or         $s5, $zero, $zero
    /* 6086C 8005FC6C 0000B025 */  or         $s6, $zero, $zero
    /* 60870 8005FC70 00008825 */  or         $s1, $zero, $zero
    /* 60874 8005FC74 27BF0153 */  addiu      $ra, $sp, 0x153
  .L8005FC78:
    /* 60878 8005FC78 10800009 */  beqz       $a0, .L8005FCA0
    /* 6087C 8005FC7C 2401FFF8 */   addiu     $at, $zero, -0x8
    /* 60880 8005FC80 26520007 */  addiu      $s2, $s2, 0x7
    /* 60884 8005FC84 0241C024 */  and        $t8, $s2, $at
    /* 60888 8005FC88 27120008 */  addiu      $s2, $t8, 0x8
    /* 6088C 8005FC8C 8E4EFFF8 */  lw         $t6, -0x8($s2)
    /* 60890 8005FC90 8E4FFFFC */  lw         $t7, -0x4($s2)
    /* 60894 8005FC94 AFAE0160 */  sw         $t6, 0x160($sp)
    /* 60898 8005FC98 1000001D */  b          .L8005FD10
    /* 6089C 8005FC9C AFAF0164 */   sw        $t7, 0x164($sp)
  .L8005FCA0:
    /* 608A0 8005FCA0 10A00009 */  beqz       $a1, .L8005FCC8
    /* 608A4 8005FCA4 2401FFFC */   addiu     $at, $zero, -0x4
    /* 608A8 8005FCA8 26520003 */  addiu      $s2, $s2, 0x3
    /* 608AC 8005FCAC 0241C824 */  and        $t9, $s2, $at
    /* 608B0 8005FCB0 27320004 */  addiu      $s2, $t9, 0x4
    /* 608B4 8005FCB4 8E58FFFC */  lw         $t8, -0x4($s2)
    /* 608B8 8005FCB8 240E0000 */  addiu      $t6, $zero, 0x0
    /* 608BC 8005FCBC AFAE0160 */  sw         $t6, 0x160($sp)
    /* 608C0 8005FCC0 10000013 */  b          .L8005FD10
    /* 608C4 8005FCC4 AFB80164 */   sw        $t8, 0x164($sp)
  .L8005FCC8:
    /* 608C8 8005FCC8 14C0000A */  bnez       $a2, .L8005FCF4
    /* 608CC 8005FCCC 2401FFFC */   addiu     $at, $zero, -0x4
    /* 608D0 8005FCD0 26520003 */  addiu      $s2, $s2, 0x3
    /* 608D4 8005FCD4 2401FFFC */  addiu      $at, $zero, -0x4
    /* 608D8 8005FCD8 0241C824 */  and        $t9, $s2, $at
    /* 608DC 8005FCDC 27320004 */  addiu      $s2, $t9, 0x4
    /* 608E0 8005FCE0 8E58FFFC */  lw         $t8, -0x4($s2)
    /* 608E4 8005FCE4 240E0000 */  addiu      $t6, $zero, 0x0
    /* 608E8 8005FCE8 AFAE0160 */  sw         $t6, 0x160($sp)
    /* 608EC 8005FCEC 10000008 */  b          .L8005FD10
    /* 608F0 8005FCF0 AFB80164 */   sw        $t8, 0x164($sp)
  .L8005FCF4:
    /* 608F4 8005FCF4 26520003 */  addiu      $s2, $s2, 0x3
    /* 608F8 8005FCF8 0241C824 */  and        $t9, $s2, $at
    /* 608FC 8005FCFC 27320004 */  addiu      $s2, $t9, 0x4
    /* 60900 8005FD00 9658FFFE */  lhu        $t8, -0x2($s2)
    /* 60904 8005FD04 240E0000 */  addiu      $t6, $zero, 0x0
    /* 60908 8005FD08 AFAE0160 */  sw         $t6, 0x160($sp)
    /* 6090C 8005FD0C AFB80164 */  sw         $t8, 0x164($sp)
  .L8005FD10:
    /* 60910 8005FD10 10600005 */  beqz       $v1, .L8005FD28
    /* 60914 8005FD14 2401FFFF */   addiu     $at, $zero, -0x1
    /* 60918 8005FD18 24190084 */  addiu      $t9, $zero, 0x84
    /* 6091C 8005FD1C A2190000 */  sb         $t9, 0x0($s0)
    /* 60920 8005FD20 25290001 */  addiu      $t1, $t1, 0x1
    /* 60924 8005FD24 26100001 */  addiu      $s0, $s0, 0x1
  .L8005FD28:
    /* 60928 8005FD28 05400002 */  bltz       $t2, .L8005FD34
    /* 6092C 8005FD2C 8FA40160 */   lw        $a0, 0x160($sp)
    /* 60930 8005FD30 31AC00FF */  andi       $t4, $t5, 0xFF
  .L8005FD34:
    /* 60934 8005FD34 15410002 */  bne        $t2, $at, .L8005FD40
    /* 60938 8005FD38 8FA50164 */   lw        $a1, 0x164($sp)
    /* 6093C 8005FD3C 240A0001 */  addiu      $t2, $zero, 0x1
  .L8005FD40:
    /* 60940 8005FD40 3A980058 */  xori       $t8, $s4, 0x58
    /* 60944 8005FD44 2F180001 */  sltiu      $t8, $t8, 0x1
    /* 60948 8005FD48 AFBF00D0 */  sw         $ra, 0xD0($sp)
    /* 6094C 8005FD4C AFB80010 */  sw         $t8, 0x10($sp)
    /* 60950 8005FD50 27A60154 */  addiu      $a2, $sp, 0x154
    /* 60954 8005FD54 AFA7016C */  sw         $a3, 0x16C($sp)
    /* 60958 8005FD58 AFA80178 */  sw         $t0, 0x178($sp)
    /* 6095C 8005FD5C AFA90184 */  sw         $t1, 0x184($sp)
    /* 60960 8005FD60 AFAA0174 */  sw         $t2, 0x174($sp)
    /* 60964 8005FD64 AFAB018C */  sw         $t3, 0x18C($sp)
    /* 60968 8005FD68 A3AC017C */  sb         $t4, 0x17C($sp)
    /* 6096C 8005FD6C 0C017D83 */  jal        _itoa
    /* 60970 8005FD70 E7B000C4 */   swc1      $f16, 0xC4($sp)
    /* 60974 8005FD74 27AE0153 */  addiu      $t6, $sp, 0x153
    /* 60978 8005FD78 8FA80178 */  lw         $t0, 0x178($sp)
    /* 6097C 8005FD7C 8FAA0174 */  lw         $t2, 0x174($sp)
    /* 60980 8005FD80 3C014120 */  lui        $at, (0x41200000 >> 16)
    /* 60984 8005FD84 01C21823 */  subu       $v1, $t6, $v0
    /* 60988 8005FD88 44819000 */  mtc1       $at, $f18
    /* 6098C 8005FD8C 2445FFFF */  addiu      $a1, $v0, -0x1
    /* 60990 8005FD90 24630001 */  addiu      $v1, $v1, 0x1
    /* 60994 8005FD94 001E302B */  sltu       $a2, $zero, $fp
    /* 60998 8005FD98 00A02025 */  or         $a0, $a1, $zero
    /* 6099C 8005FD9C 8FA7016C */  lw         $a3, 0x16C($sp)
    /* 609A0 8005FDA0 8FA90184 */  lw         $t1, 0x184($sp)
    /* 609A4 8005FDA4 8FAB018C */  lw         $t3, 0x18C($sp)
    /* 609A8 8005FDA8 93AC017C */  lbu        $t4, 0x17C($sp)
    /* 609AC 8005FDAC 240D0020 */  addiu      $t5, $zero, 0x20
    /* 609B0 8005FDB0 8FBF00D0 */  lw         $ra, 0xD0($sp)
    /* 609B4 8005FDB4 C7B000C4 */  lwc1       $f16, 0xC4($sp)
    /* 609B8 8005FDB8 01034023 */  subu       $t0, $t0, $v1
    /* 609BC 8005FDBC 10C00009 */  beqz       $a2, .L8005FDE4
    /* 609C0 8005FDC0 01435023 */   subu      $t2, $t2, $v1
    /* 609C4 8005FDC4 24010008 */  addiu      $at, $zero, 0x8
    /* 609C8 8005FDC8 54E10007 */  bnel       $a3, $at, .L8005FDE8
    /* 609CC 8005FDCC 000AA02A */   slt       $s4, $zero, $t2
    /* 609D0 8005FDD0 1D400004 */  bgtz       $t2, .L8005FDE4
    /* 609D4 8005FDD4 240F0030 */   addiu     $t7, $zero, 0x30
    /* 609D8 8005FDD8 A0AF0000 */  sb         $t7, 0x0($a1)
    /* 609DC 8005FDDC 24A4FFFF */  addiu      $a0, $a1, -0x1
    /* 609E0 8005FDE0 2508FFFF */  addiu      $t0, $t0, -0x1
  .L8005FDE4:
    /* 609E4 8005FDE4 000AA02A */  slt        $s4, $zero, $t2
  .L8005FDE8:
    /* 609E8 8005FDE8 1280000A */  beqz       $s4, .L8005FE14
    /* 609EC 8005FDEC 24010010 */   addiu     $at, $zero, 0x10
    /* 609F0 8005FDF0 010A4023 */  subu       $t0, $t0, $t2
    /* 609F4 8005FDF4 12800007 */  beqz       $s4, .L8005FE14
    /* 609F8 8005FDF8 254AFFFF */   addiu     $t2, $t2, -0x1
    /* 609FC 8005FDFC 24020030 */  addiu      $v0, $zero, 0x30
  .L8005FE00:
    /* 60A00 8005FE00 000A182A */  slt        $v1, $zero, $t2
    /* 60A04 8005FE04 254AFFFF */  addiu      $t2, $t2, -0x1
    /* 60A08 8005FE08 A0820000 */  sb         $v0, 0x0($a0)
    /* 60A0C 8005FE0C 1460FFFC */  bnez       $v1, .L8005FE00
    /* 60A10 8005FE10 2484FFFF */   addiu     $a0, $a0, -0x1
  .L8005FE14:
    /* 60A14 8005FE14 10C00004 */  beqz       $a2, .L8005FE28
    /* 60A18 8005FE18 24840001 */   addiu     $a0, $a0, 0x1
    /* 60A1C 8005FE1C 14E10002 */  bne        $a3, $at, .L8005FE28
    /* 60A20 8005FE20 00000000 */   nop
    /* 60A24 8005FE24 2508FFFE */  addiu      $t0, $t0, -0x2
  .L8005FE28:
    /* 60A28 8005FE28 16200005 */  bnez       $s1, .L8005FE40
    /* 60A2C 8005FE2C 24010020 */   addiu     $at, $zero, 0x20
    /* 60A30 8005FE30 56A00004 */  bnel       $s5, $zero, .L8005FE44
    /* 60A34 8005FE34 2508FFFF */   addiu     $t0, $t0, -0x1
    /* 60A38 8005FE38 12C00002 */  beqz       $s6, .L8005FE44
    /* 60A3C 8005FE3C 00000000 */   nop
  .L8005FE40:
    /* 60A40 8005FE40 2508FFFF */  addiu      $t0, $t0, -0x1
  .L8005FE44:
    /* 60A44 8005FE44 16E0000B */  bnez       $s7, .L8005FE74
    /* 60A48 8005FE48 2419002D */   addiu     $t9, $zero, 0x2D
    /* 60A4C 8005FE4C 15810009 */  bne        $t4, $at, .L8005FE74
    /* 60A50 8005FE50 0008182A */   slt       $v1, $zero, $t0
    /* 60A54 8005FE54 10600007 */  beqz       $v1, .L8005FE74
    /* 60A58 8005FE58 2508FFFF */   addiu     $t0, $t0, -0x1
  .L8005FE5C:
    /* 60A5C 8005FE5C 0008182A */  slt        $v1, $zero, $t0
    /* 60A60 8005FE60 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 60A64 8005FE64 25290001 */  addiu      $t1, $t1, 0x1
    /* 60A68 8005FE68 A20D0000 */  sb         $t5, 0x0($s0)
    /* 60A6C 8005FE6C 1460FFFB */  bnez       $v1, .L8005FE5C
    /* 60A70 8005FE70 26100001 */   addiu     $s0, $s0, 0x1
  .L8005FE74:
    /* 60A74 8005FE74 12200005 */  beqz       $s1, .L8005FE8C
    /* 60A78 8005FE78 24010010 */   addiu     $at, $zero, 0x10
    /* 60A7C 8005FE7C 25290001 */  addiu      $t1, $t1, 0x1
    /* 60A80 8005FE80 A2190000 */  sb         $t9, 0x0($s0)
    /* 60A84 8005FE84 1000000C */  b          .L8005FEB8
    /* 60A88 8005FE88 26100001 */   addiu     $s0, $s0, 0x1
  .L8005FE8C:
    /* 60A8C 8005FE8C 12A00005 */  beqz       $s5, .L8005FEA4
    /* 60A90 8005FE90 2418002B */   addiu     $t8, $zero, 0x2B
    /* 60A94 8005FE94 25290001 */  addiu      $t1, $t1, 0x1
    /* 60A98 8005FE98 A2180000 */  sb         $t8, 0x0($s0)
    /* 60A9C 8005FE9C 10000006 */  b          .L8005FEB8
    /* 60AA0 8005FEA0 26100001 */   addiu     $s0, $s0, 0x1
  .L8005FEA4:
    /* 60AA4 8005FEA4 12C00004 */  beqz       $s6, .L8005FEB8
    /* 60AA8 8005FEA8 00000000 */   nop
    /* 60AAC 8005FEAC 25290001 */  addiu      $t1, $t1, 0x1
    /* 60AB0 8005FEB0 A20D0000 */  sb         $t5, 0x0($s0)
    /* 60AB4 8005FEB4 26100001 */  addiu      $s0, $s0, 0x1
  .L8005FEB8:
    /* 60AB8 8005FEB8 10C00008 */  beqz       $a2, .L8005FEDC
    /* 60ABC 8005FEBC 27B80153 */   addiu     $t8, $sp, 0x153
    /* 60AC0 8005FEC0 14E10006 */  bne        $a3, $at, .L8005FEDC
    /* 60AC4 8005FEC4 240E0030 */   addiu     $t6, $zero, 0x30
    /* 60AC8 8005FEC8 A20E0000 */  sb         $t6, 0x0($s0)
    /* 60ACC 8005FECC 93AF0172 */  lbu        $t7, 0x172($sp)
    /* 60AD0 8005FED0 25290002 */  addiu      $t1, $t1, 0x2
    /* 60AD4 8005FED4 26100002 */  addiu      $s0, $s0, 0x2
    /* 60AD8 8005FED8 A20FFFFF */  sb         $t7, -0x1($s0)
  .L8005FEDC:
    /* 60ADC 8005FEDC 16E0000C */  bnez       $s7, .L8005FF10
    /* 60AE0 8005FEE0 24010030 */   addiu     $at, $zero, 0x30
    /* 60AE4 8005FEE4 1581000A */  bne        $t4, $at, .L8005FF10
    /* 60AE8 8005FEE8 0008182A */   slt       $v1, $zero, $t0
    /* 60AEC 8005FEEC 10600008 */  beqz       $v1, .L8005FF10
    /* 60AF0 8005FEF0 2508FFFF */   addiu     $t0, $t0, -0x1
  .L8005FEF4:
    /* 60AF4 8005FEF4 24190030 */  addiu      $t9, $zero, 0x30
    /* 60AF8 8005FEF8 0008182A */  slt        $v1, $zero, $t0
    /* 60AFC 8005FEFC 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 60B00 8005FF00 A2190000 */  sb         $t9, 0x0($s0)
    /* 60B04 8005FF04 25290001 */  addiu      $t1, $t1, 0x1
    /* 60B08 8005FF08 1460FFFA */  bnez       $v1, .L8005FEF4
    /* 60B0C 8005FF0C 26100001 */   addiu     $s0, $s0, 0x1
  .L8005FF10:
    /* 60B10 8005FF10 0304082B */  sltu       $at, $t8, $a0
    /* 60B14 8005FF14 14200008 */  bnez       $at, .L8005FF38
    /* 60B18 8005FF18 0008182A */   slt       $v1, $zero, $t0
  .L8005FF1C:
    /* 60B1C 8005FF1C 908E0000 */  lbu        $t6, 0x0($a0)
    /* 60B20 8005FF20 24840001 */  addiu      $a0, $a0, 0x1
    /* 60B24 8005FF24 03E4082B */  sltu       $at, $ra, $a0
    /* 60B28 8005FF28 25290001 */  addiu      $t1, $t1, 0x1
    /* 60B2C 8005FF2C 26100001 */  addiu      $s0, $s0, 0x1
    /* 60B30 8005FF30 1020FFFA */  beqz       $at, .L8005FF1C
    /* 60B34 8005FF34 A20EFFFF */   sb        $t6, -0x1($s0)
  .L8005FF38:
    /* 60B38 8005FF38 12E00009 */  beqz       $s7, .L8005FF60
    /* 60B3C 8005FF3C 00000000 */   nop
    /* 60B40 8005FF40 10600007 */  beqz       $v1, .L8005FF60
    /* 60B44 8005FF44 2508FFFF */   addiu     $t0, $t0, -0x1
  .L8005FF48:
    /* 60B48 8005FF48 0008182A */  slt        $v1, $zero, $t0
    /* 60B4C 8005FF4C 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 60B50 8005FF50 25290001 */  addiu      $t1, $t1, 0x1
    /* 60B54 8005FF54 A20D0000 */  sb         $t5, 0x0($s0)
    /* 60B58 8005FF58 1460FFFB */  bnez       $v1, .L8005FF48
    /* 60B5C 8005FF5C 26100001 */   addiu     $s0, $s0, 0x1
  .L8005FF60:
    /* 60B60 8005FF60 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 60B64 8005FF64 100002AB */  b          .L80060A14
    /* 60B68 8005FF68 8C6330E0 */   lw        $v1, %lo(D_800930E0)($v1)
  jlabel .L8005FF6C
    /* 60B6C 8005FF6C 3C0F8009 */  lui        $t7, %hi(D_800930E0)
    /* 60B70 8005FF70 8DEF30E0 */  lw         $t7, %lo(D_800930E0)($t7)
    /* 60B74 8005FF74 00003825 */  or         $a3, $zero, $zero
    /* 60B78 8005FF78 24190084 */  addiu      $t9, $zero, 0x84
    /* 60B7C 8005FF7C 11E00004 */  beqz       $t7, .L8005FF90
    /* 60B80 8005FF80 2401FFFC */   addiu     $at, $zero, -0x4
    /* 60B84 8005FF84 25290001 */  addiu      $t1, $t1, 0x1
    /* 60B88 8005FF88 A2190000 */  sb         $t9, 0x0($s0)
    /* 60B8C 8005FF8C 26100001 */  addiu      $s0, $s0, 0x1
  .L8005FF90:
    /* 60B90 8005FF90 05410002 */  bgez       $t2, .L8005FF9C
    /* 60B94 8005FF94 00000000 */   nop
    /* 60B98 8005FF98 240A0006 */  addiu      $t2, $zero, 0x6
  .L8005FF9C:
    /* 60B9C 8005FF9C 10C00008 */  beqz       $a2, .L8005FFC0
    /* 60BA0 8005FFA0 31440003 */   andi      $a0, $t2, 0x3
    /* 60BA4 8005FFA4 26520003 */  addiu      $s2, $s2, 0x3
    /* 60BA8 8005FFA8 2401FFFC */  addiu      $at, $zero, -0x4
    /* 60BAC 8005FFAC 0241C024 */  and        $t8, $s2, $at
    /* 60BB0 8005FFB0 27120004 */  addiu      $s2, $t8, 0x4
    /* 60BB4 8005FFB4 C644FFFC */  lwc1       $f4, -0x4($s2)
    /* 60BB8 8005FFB8 10000006 */  b          .L8005FFD4
    /* 60BBC 8005FFBC E7A400BC */   swc1      $f4, 0xBC($sp)
  .L8005FFC0:
    /* 60BC0 8005FFC0 26520003 */  addiu      $s2, $s2, 0x3
    /* 60BC4 8005FFC4 02417024 */  and        $t6, $s2, $at
    /* 60BC8 8005FFC8 25D20004 */  addiu      $s2, $t6, 0x4
    /* 60BCC 8005FFCC C646FFFC */  lwc1       $f6, -0x4($s2)
    /* 60BD0 8005FFD0 E7A600BC */  swc1       $f6, 0xBC($sp)
  .L8005FFD4:
    /* 60BD4 8005FFD4 83AF00BC */  lb         $t7, 0xBC($sp)
    /* 60BD8 8005FFD8 44803000 */  mtc1       $zero, $f6
    /* 60BDC 8005FFDC C7A800BC */  lwc1       $f8, 0xBC($sp)
    /* 60BE0 8005FFE0 05E10004 */  bgez       $t7, .L8005FFF4
    /* 60BE4 8005FFE4 3C013F00 */   lui       $at, (0x3F000000 >> 16)
    /* 60BE8 8005FFE8 46004287 */  neg.s      $f10, $f8
    /* 60BEC 8005FFEC 24070001 */  addiu      $a3, $zero, 0x1
    /* 60BF0 8005FFF0 E7AA00BC */  swc1       $f10, 0xBC($sp)
  .L8005FFF4:
    /* 60BF4 8005FFF4 C7A400BC */  lwc1       $f4, 0xBC($sp)
    /* 60BF8 8005FFF8 C7A800BC */  lwc1       $f8, 0xBC($sp)
    /* 60BFC 8005FFFC 00042023 */  negu       $a0, $a0
    /* 60C00 80060000 46062032 */  c.eq.s     $f4, $f6
    /* 60C04 80060004 C7A400BC */  lwc1       $f4, 0xBC($sp)
    /* 60C08 80060008 45020005 */  bc1fl      .L80060020
    /* 60C0C 8006000C 4614403C */   c.lt.s    $f8, $f20
    /* 60C10 80060010 00009825 */  or         $s3, $zero, $zero
    /* 60C14 80060014 10000011 */  b          .L8006005C
    /* 60C18 80060018 4600A406 */   mov.s     $f16, $f20
    /* 60C1C 8006001C 4614403C */  c.lt.s     $f8, $f20
  .L80060020:
    /* 60C20 80060020 00000000 */  nop
    /* 60C24 80060024 4502000E */  bc1fl      .L80060060
    /* 60C28 80060028 4604A03E */   c.le.s    $f20, $f4
    /* 60C2C 8006002C 4614403C */  c.lt.s     $f8, $f20
    /* 60C30 80060030 00009825 */  or         $s3, $zero, $zero
    /* 60C34 80060034 4600A406 */  mov.s      $f16, $f20
    /* 60C38 80060038 45020009 */  bc1fl      .L80060060
    /* 60C3C 8006003C 4604A03E */   c.le.s    $f20, $f4
    /* 60C40 80060040 46128403 */  div.s      $f16, $f16, $f18
  .L80060044:
    /* 60C44 80060044 C7AA00BC */  lwc1       $f10, 0xBC($sp)
    /* 60C48 80060048 2673FFFF */  addiu      $s3, $s3, -0x1
    /* 60C4C 8006004C 4610503C */  c.lt.s     $f10, $f16
    /* 60C50 80060050 00000000 */  nop
    /* 60C54 80060054 4503FFFB */  bc1tl      .L80060044
    /* 60C58 80060058 46128403 */   div.s     $f16, $f16, $f18
  .L8006005C:
    /* 60C5C 8006005C 4604A03E */  c.le.s     $f20, $f4
  .L80060060:
    /* 60C60 80060060 44814000 */  mtc1       $at, $f8
    /* 60C64 80060064 000AA02A */  slt        $s4, $zero, $t2
    /* 60C68 80060068 4500000F */  bc1f       .L800600A8
    /* 60C6C 8006006C 00000000 */   nop
    /* 60C70 80060070 4604903E */  c.le.s     $f18, $f4
    /* 60C74 80060074 00009825 */  or         $s3, $zero, $zero
    /* 60C78 80060078 4600A406 */  mov.s      $f16, $f20
    /* 60C7C 8006007C 46009006 */  mov.s      $f0, $f18
    /* 60C80 80060080 45000009 */  bc1f       .L800600A8
    /* 60C84 80060084 00000000 */   nop
    /* 60C88 80060088 46000406 */  mov.s      $f16, $f0
  .L8006008C:
    /* 60C8C 8006008C 46120002 */  mul.s      $f0, $f0, $f18
    /* 60C90 80060090 C7A600BC */  lwc1       $f6, 0xBC($sp)
    /* 60C94 80060094 26730001 */  addiu      $s3, $s3, 0x1
    /* 60C98 80060098 4606003E */  c.le.s     $f0, $f6
    /* 60C9C 8006009C 00000000 */  nop
    /* 60CA0 800600A0 4503FFFA */  bc1tl      .L8006008C
    /* 60CA4 800600A4 46000406 */   mov.s     $f16, $f0
  .L800600A8:
    /* 60CA8 800600A8 46088002 */  mul.s      $f0, $f16, $f8
    /* 60CAC 800600AC 12800013 */  beqz       $s4, .L800600FC
    /* 60CB0 800600B0 01401025 */   or        $v0, $t2, $zero
    /* 60CB4 800600B4 10800005 */  beqz       $a0, .L800600CC
    /* 60CB8 800600B8 008A1821 */   addu      $v1, $a0, $t2
  .L800600BC:
    /* 60CBC 800600BC 2442FFFF */  addiu      $v0, $v0, -0x1
    /* 60CC0 800600C0 1462FFFE */  bne        $v1, $v0, .L800600BC
    /* 60CC4 800600C4 46120003 */   div.s     $f0, $f0, $f18
    /* 60CC8 800600C8 1040000C */  beqz       $v0, .L800600FC
  .L800600CC:
    /* 60CCC 800600CC 2442FFFC */   addiu     $v0, $v0, -0x4
    /* 60CD0 800600D0 10400007 */  beqz       $v0, .L800600F0
    /* 60CD4 800600D4 46120003 */   div.s     $f0, $f0, $f18
  .L800600D8:
    /* 60CD8 800600D8 46120003 */  div.s      $f0, $f0, $f18
    /* 60CDC 800600DC 2442FFFC */  addiu      $v0, $v0, -0x4
    /* 60CE0 800600E0 46120003 */  div.s      $f0, $f0, $f18
    /* 60CE4 800600E4 46120003 */  div.s      $f0, $f0, $f18
    /* 60CE8 800600E8 1440FFFB */  bnez       $v0, .L800600D8
    /* 60CEC 800600EC 46120003 */   div.s     $f0, $f0, $f18
  .L800600F0:
    /* 60CF0 800600F0 46120003 */  div.s      $f0, $f0, $f18
    /* 60CF4 800600F4 46120003 */  div.s      $f0, $f0, $f18
    /* 60CF8 800600F8 46120003 */  div.s      $f0, $f0, $f18
  .L800600FC:
    /* 60CFC 800600FC 46128082 */  mul.s      $f2, $f16, $f18
    /* 60D00 80060100 C7AA00BC */  lwc1       $f10, 0xBC($sp)
    /* 60D04 80060104 0007102B */  sltu       $v0, $zero, $a3
    /* 60D08 80060108 00402825 */  or         $a1, $v0, $zero
    /* 60D0C 8006010C 24010020 */  addiu      $at, $zero, 0x20
    /* 60D10 80060110 46005100 */  add.s      $f4, $f10, $f0
    /* 60D14 80060114 240E002D */  addiu      $t6, $zero, 0x2D
    /* 60D18 80060118 4604103E */  c.le.s     $f2, $f4
    /* 60D1C 8006011C E7A400BC */  swc1       $f4, 0xBC($sp)
    /* 60D20 80060120 45020004 */  bc1fl      .L80060134
    /* 60D24 80060124 2A660064 */   slti      $a2, $s3, 0x64
    /* 60D28 80060128 46001406 */  mov.s      $f16, $f2
    /* 60D2C 8006012C 26730001 */  addiu      $s3, $s3, 0x1
    /* 60D30 80060130 2A660064 */  slti       $a2, $s3, 0x64
  .L80060134:
    /* 60D34 80060134 14400005 */  bnez       $v0, .L8006014C
    /* 60D38 80060138 38C60001 */   xori      $a2, $a2, 0x1
    /* 60D3C 8006013C 0015282B */  sltu       $a1, $zero, $s5
    /* 60D40 80060140 14A00002 */  bnez       $a1, .L8006014C
    /* 60D44 80060144 00000000 */   nop
    /* 60D48 80060148 0016282B */  sltu       $a1, $zero, $s6
  .L8006014C:
    /* 60D4C 8006014C 16800002 */  bnez       $s4, .L80060158
    /* 60D50 80060150 02801825 */   or        $v1, $s4, $zero
    /* 60D54 80060154 001E182B */  sltu       $v1, $zero, $fp
  .L80060158:
    /* 60D58 80060158 0065C821 */  addu       $t9, $v1, $a1
    /* 60D5C 8006015C 032AC021 */  addu       $t8, $t9, $t2
    /* 60D60 80060160 03062021 */  addu       $a0, $t8, $a2
    /* 60D64 80060164 16E0000B */  bnez       $s7, .L80060194
    /* 60D68 80060168 24840005 */   addiu     $a0, $a0, 0x5
    /* 60D6C 8006016C 15810009 */  bne        $t4, $at, .L80060194
    /* 60D70 80060170 0088182A */   slt       $v1, $a0, $t0
    /* 60D74 80060174 10600007 */  beqz       $v1, .L80060194
    /* 60D78 80060178 2508FFFF */   addiu     $t0, $t0, -0x1
  .L8006017C:
    /* 60D7C 8006017C 0088182A */  slt        $v1, $a0, $t0
    /* 60D80 80060180 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 60D84 80060184 25290001 */  addiu      $t1, $t1, 0x1
    /* 60D88 80060188 A20C0000 */  sb         $t4, 0x0($s0)
    /* 60D8C 8006018C 1460FFFB */  bnez       $v1, .L8006017C
    /* 60D90 80060190 26100001 */   addiu     $s0, $s0, 0x1
  .L80060194:
    /* 60D94 80060194 10400005 */  beqz       $v0, .L800601AC
    /* 60D98 80060198 24010030 */   addiu     $at, $zero, 0x30
    /* 60D9C 8006019C 25290001 */  addiu      $t1, $t1, 0x1
    /* 60DA0 800601A0 A20E0000 */  sb         $t6, 0x0($s0)
    /* 60DA4 800601A4 1000000C */  b          .L800601D8
    /* 60DA8 800601A8 26100001 */   addiu     $s0, $s0, 0x1
  .L800601AC:
    /* 60DAC 800601AC 12A00005 */  beqz       $s5, .L800601C4
    /* 60DB0 800601B0 240F002B */   addiu     $t7, $zero, 0x2B
    /* 60DB4 800601B4 25290001 */  addiu      $t1, $t1, 0x1
    /* 60DB8 800601B8 A20F0000 */  sb         $t7, 0x0($s0)
    /* 60DBC 800601BC 10000006 */  b          .L800601D8
    /* 60DC0 800601C0 26100001 */   addiu     $s0, $s0, 0x1
  .L800601C4:
    /* 60DC4 800601C4 12C00004 */  beqz       $s6, .L800601D8
    /* 60DC8 800601C8 00000000 */   nop
    /* 60DCC 800601CC 25290001 */  addiu      $t1, $t1, 0x1
    /* 60DD0 800601D0 A20D0000 */  sb         $t5, 0x0($s0)
    /* 60DD4 800601D4 26100001 */  addiu      $s0, $s0, 0x1
  .L800601D8:
    /* 60DD8 800601D8 16E0000B */  bnez       $s7, .L80060208
    /* 60DDC 800601DC 2419002E */   addiu     $t9, $zero, 0x2E
    /* 60DE0 800601E0 15810009 */  bne        $t4, $at, .L80060208
    /* 60DE4 800601E4 0088182A */   slt       $v1, $a0, $t0
    /* 60DE8 800601E8 10600007 */  beqz       $v1, .L80060208
    /* 60DEC 800601EC 2508FFFF */   addiu     $t0, $t0, -0x1
  .L800601F0:
    /* 60DF0 800601F0 0088182A */  slt        $v1, $a0, $t0
    /* 60DF4 800601F4 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 60DF8 800601F8 25290001 */  addiu      $t1, $t1, 0x1
    /* 60DFC 800601FC A20C0000 */  sb         $t4, 0x0($s0)
    /* 60E00 80060200 1460FFFB */  bnez       $v1, .L800601F0
    /* 60E04 80060204 26100001 */   addiu     $s0, $s0, 0x1
  .L80060208:
    /* 60E08 80060208 C7A600BC */  lwc1       $f6, 0xBC($sp)
    /* 60E0C 8006020C 24020030 */  addiu      $v0, $zero, 0x30
    /* 60E10 80060210 25290001 */  addiu      $t1, $t1, 0x1
    /* 60E14 80060214 4606803E */  c.le.s     $f16, $f6
    /* 60E18 80060218 2401000A */  addiu      $at, $zero, 0xA
    /* 60E1C 8006021C 240E002D */  addiu      $t6, $zero, 0x2D
    /* 60E20 80060220 45020009 */  bc1fl      .L80060248
    /* 60E24 80060224 A2020000 */   sb        $v0, 0x0($s0)
    /* 60E28 80060228 C7A800BC */  lwc1       $f8, 0xBC($sp)
  .L8006022C:
    /* 60E2C 8006022C 24420001 */  addiu      $v0, $v0, 0x1
    /* 60E30 80060230 46104281 */  sub.s      $f10, $f8, $f16
    /* 60E34 80060234 460A803E */  c.le.s     $f16, $f10
    /* 60E38 80060238 E7AA00BC */  swc1       $f10, 0xBC($sp)
    /* 60E3C 8006023C 4503FFFB */  bc1tl      .L8006022C
    /* 60E40 80060240 C7A800BC */   lwc1      $f8, 0xBC($sp)
    /* 60E44 80060244 A2020000 */  sb         $v0, 0x0($s0)
  .L80060248:
    /* 60E48 80060248 26100001 */  addiu      $s0, $s0, 0x1
    /* 60E4C 8006024C 16800003 */  bnez       $s4, .L8006025C
    /* 60E50 80060250 46128403 */   div.s     $f16, $f16, $f18
    /* 60E54 80060254 13C00004 */  beqz       $fp, .L80060268
    /* 60E58 80060258 00000000 */   nop
  .L8006025C:
    /* 60E5C 8006025C 25290001 */  addiu      $t1, $t1, 0x1
    /* 60E60 80060260 A2190000 */  sb         $t9, 0x0($s0)
    /* 60E64 80060264 26100001 */  addiu      $s0, $s0, 0x1
  .L80060268:
    /* 60E68 80060268 52800014 */  beql       $s4, $zero, .L800602BC
    /* 60E6C 8006026C 93B80172 */   lbu       $t8, 0x172($sp)
  .L80060270:
    /* 60E70 80060270 C7A400BC */  lwc1       $f4, 0xBC($sp)
    /* 60E74 80060274 24020030 */  addiu      $v0, $zero, 0x30
    /* 60E78 80060278 25290001 */  addiu      $t1, $t1, 0x1
    /* 60E7C 8006027C 4604803E */  c.le.s     $f16, $f4
    /* 60E80 80060280 254AFFFF */  addiu      $t2, $t2, -0x1
    /* 60E84 80060284 45020009 */  bc1fl      .L800602AC
    /* 60E88 80060288 A2020000 */   sb        $v0, 0x0($s0)
    /* 60E8C 8006028C C7A600BC */  lwc1       $f6, 0xBC($sp)
  .L80060290:
    /* 60E90 80060290 24420001 */  addiu      $v0, $v0, 0x1
    /* 60E94 80060294 46103201 */  sub.s      $f8, $f6, $f16
    /* 60E98 80060298 4608803E */  c.le.s     $f16, $f8
    /* 60E9C 8006029C E7A800BC */  swc1       $f8, 0xBC($sp)
    /* 60EA0 800602A0 4503FFFB */  bc1tl      .L80060290
    /* 60EA4 800602A4 C7A600BC */   lwc1      $f6, 0xBC($sp)
    /* 60EA8 800602A8 A2020000 */  sb         $v0, 0x0($s0)
  .L800602AC:
    /* 60EAC 800602AC 26100001 */  addiu      $s0, $s0, 0x1
    /* 60EB0 800602B0 1D40FFEF */  bgtz       $t2, .L80060270
    /* 60EB4 800602B4 46128403 */   div.s     $f16, $f16, $f18
    /* 60EB8 800602B8 93B80172 */  lbu        $t8, 0x172($sp)
  .L800602BC:
    /* 60EBC 800602BC 25290001 */  addiu      $t1, $t1, 0x1
    /* 60EC0 800602C0 26100001 */  addiu      $s0, $s0, 0x1
    /* 60EC4 800602C4 06610011 */  bgez       $s3, .L8006030C
    /* 60EC8 800602C8 A218FFFF */   sb        $t8, -0x1($s0)
    /* 60ECC 800602CC 00139823 */  negu       $s3, $s3
    /* 60ED0 800602D0 2401000A */  addiu      $at, $zero, 0xA
    /* 60ED4 800602D4 0261001A */  div        $zero, $s3, $at
    /* 60ED8 800602D8 00001812 */  mflo       $v1
    /* 60EDC 800602DC 2A660064 */  slti       $a2, $s3, 0x64
    /* 60EE0 800602E0 38C60001 */  xori       $a2, $a2, 0x1
    /* 60EE4 800602E4 0061001A */  div        $zero, $v1, $at
    /* 60EE8 800602E8 00007810 */  mfhi       $t7
    /* 60EEC 800602EC 25E30030 */  addiu      $v1, $t7, 0x30
    /* 60EF0 800602F0 25290001 */  addiu      $t1, $t1, 0x1
    /* 60EF4 800602F4 0261001A */  div        $zero, $s3, $at
    /* 60EF8 800602F8 00002810 */  mfhi       $a1
    /* 60EFC 800602FC 24A50030 */  addiu      $a1, $a1, 0x30
    /* 60F00 80060300 A20E0000 */  sb         $t6, 0x0($s0)
    /* 60F04 80060304 1000000D */  b          .L8006033C
    /* 60F08 80060308 26100001 */   addiu     $s0, $s0, 0x1
  .L8006030C:
    /* 60F0C 8006030C 0261001A */  div        $zero, $s3, $at
    /* 60F10 80060310 00001812 */  mflo       $v1
    /* 60F14 80060314 2418002B */  addiu      $t8, $zero, 0x2B
    /* 60F18 80060318 A2180000 */  sb         $t8, 0x0($s0)
    /* 60F1C 8006031C 0061001A */  div        $zero, $v1, $at
    /* 60F20 80060320 0000C810 */  mfhi       $t9
    /* 60F24 80060324 27230030 */  addiu      $v1, $t9, 0x30
    /* 60F28 80060328 25290001 */  addiu      $t1, $t1, 0x1
    /* 60F2C 8006032C 0261001A */  div        $zero, $s3, $at
    /* 60F30 80060330 00002810 */  mfhi       $a1
    /* 60F34 80060334 24A50030 */  addiu      $a1, $a1, 0x30
    /* 60F38 80060338 26100001 */  addiu      $s0, $s0, 0x1
  .L8006033C:
    /* 60F3C 8006033C 10C00007 */  beqz       $a2, .L8006035C
    /* 60F40 80060340 24010064 */   addiu     $at, $zero, 0x64
    /* 60F44 80060344 0261001A */  div        $zero, $s3, $at
    /* 60F48 80060348 00001012 */  mflo       $v0
    /* 60F4C 8006034C 24420030 */  addiu      $v0, $v0, 0x30
    /* 60F50 80060350 A2020000 */  sb         $v0, 0x0($s0)
    /* 60F54 80060354 25290001 */  addiu      $t1, $t1, 0x1
    /* 60F58 80060358 26100001 */  addiu      $s0, $s0, 0x1
  .L8006035C:
    /* 60F5C 8006035C A2030000 */  sb         $v1, 0x0($s0)
    /* 60F60 80060360 25290002 */  addiu      $t1, $t1, 0x2
    /* 60F64 80060364 A2050001 */  sb         $a1, 0x1($s0)
    /* 60F68 80060368 12E0000A */  beqz       $s7, .L80060394
    /* 60F6C 8006036C 26100002 */   addiu     $s0, $s0, 0x2
    /* 60F70 80060370 0088182A */  slt        $v1, $a0, $t0
    /* 60F74 80060374 10600007 */  beqz       $v1, .L80060394
    /* 60F78 80060378 2508FFFF */   addiu     $t0, $t0, -0x1
  .L8006037C:
    /* 60F7C 8006037C 0088182A */  slt        $v1, $a0, $t0
    /* 60F80 80060380 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 60F84 80060384 25290001 */  addiu      $t1, $t1, 0x1
    /* 60F88 80060388 A20D0000 */  sb         $t5, 0x0($s0)
    /* 60F8C 8006038C 1460FFFB */  bnez       $v1, .L8006037C
    /* 60F90 80060390 26100001 */   addiu     $s0, $s0, 0x1
  .L80060394:
    /* 60F94 80060394 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 60F98 80060398 1000019E */  b          .L80060A14
    /* 60F9C 8006039C 8C6330E0 */   lw        $v1, %lo(D_800930E0)($v1)
  jlabel .L800603A0
    /* 60FA0 800603A0 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 60FA4 800603A4 1000019B */  b          .L80060A14
    /* 60FA8 800603A8 8C6330E0 */   lw        $v1, %lo(D_800930E0)($v1)
  jlabel .L800603AC
    /* 60FAC 800603AC 3C0E8009 */  lui        $t6, %hi(D_800930E0)
    /* 60FB0 800603B0 8DCE30E0 */  lw         $t6, %lo(D_800930E0)($t6)
    /* 60FB4 800603B4 4600A306 */  mov.s      $f12, $f20
    /* 60FB8 800603B8 00003825 */  or         $a3, $zero, $zero
    /* 60FBC 800603BC 11C00005 */  beqz       $t6, .L800603D4
    /* 60FC0 800603C0 46009386 */   mov.s     $f14, $f18
    /* 60FC4 800603C4 240F0084 */  addiu      $t7, $zero, 0x84
    /* 60FC8 800603C8 A20F0000 */  sb         $t7, 0x0($s0)
    /* 60FCC 800603CC 25290001 */  addiu      $t1, $t1, 0x1
    /* 60FD0 800603D0 26100001 */  addiu      $s0, $s0, 0x1
  .L800603D4:
    /* 60FD4 800603D4 05430003 */  bgezl      $t2, .L800603E4
    /* 60FD8 800603D8 000AA02A */   slt       $s4, $zero, $t2
    /* 60FDC 800603DC 240A0003 */  addiu      $t2, $zero, 0x3
    /* 60FE0 800603E0 000AA02A */  slt        $s4, $zero, $t2
  .L800603E4:
    /* 60FE4 800603E4 12800014 */  beqz       $s4, .L80060438
    /* 60FE8 800603E8 00001025 */   or        $v0, $zero, $zero
    /* 60FEC 800603EC 31440003 */  andi       $a0, $t2, 0x3
    /* 60FF0 800603F0 10800005 */  beqz       $a0, .L80060408
    /* 60FF4 800603F4 00801825 */   or        $v1, $a0, $zero
  .L800603F8:
    /* 60FF8 800603F8 24420001 */  addiu      $v0, $v0, 0x1
    /* 60FFC 800603FC 1462FFFE */  bne        $v1, $v0, .L800603F8
    /* 61000 80060400 46126303 */   div.s     $f12, $f12, $f18
    /* 61004 80060404 104A000C */  beq        $v0, $t2, .L80060438
  .L80060408:
    /* 61008 80060408 24420004 */   addiu     $v0, $v0, 0x4
    /* 6100C 8006040C 104A0007 */  beq        $v0, $t2, .L8006042C
    /* 61010 80060410 46126303 */   div.s     $f12, $f12, $f18
  .L80060414:
    /* 61014 80060414 46126303 */  div.s      $f12, $f12, $f18
    /* 61018 80060418 24420004 */  addiu      $v0, $v0, 0x4
    /* 6101C 8006041C 46126303 */  div.s      $f12, $f12, $f18
    /* 61020 80060420 46126303 */  div.s      $f12, $f12, $f18
    /* 61024 80060424 144AFFFB */  bne        $v0, $t2, .L80060414
    /* 61028 80060428 46126303 */   div.s     $f12, $f12, $f18
  .L8006042C:
    /* 6102C 8006042C 46126303 */  div.s      $f12, $f12, $f18
    /* 61030 80060430 46126303 */  div.s      $f12, $f12, $f18
    /* 61034 80060434 46126303 */  div.s      $f12, $f12, $f18
  .L80060438:
    /* 61038 80060438 44805000 */  mtc1       $zero, $f10
    /* 6103C 8006043C 10C00008 */  beqz       $a2, .L80060460
    /* 61040 80060440 2401FFFC */   addiu     $at, $zero, -0x4
    /* 61044 80060444 26520003 */  addiu      $s2, $s2, 0x3
    /* 61048 80060448 2401FFFC */  addiu      $at, $zero, -0x4
    /* 6104C 8006044C 0241C824 */  and        $t9, $s2, $at
    /* 61050 80060450 27320004 */  addiu      $s2, $t9, 0x4
    /* 61054 80060454 8E42FFFC */  lw         $v0, -0x4($s2)
    /* 61058 80060458 10000017 */  b          .L800604B8
    /* 6105C 8006045C C4400000 */   lwc1      $f0, 0x0($v0)
  .L80060460:
    /* 61060 80060460 26520003 */  addiu      $s2, $s2, 0x3
    /* 61064 80060464 0241C024 */  and        $t8, $s2, $at
    /* 61068 80060468 27120004 */  addiu      $s2, $t8, 0x4
    /* 6106C 8006046C 8E42FFFC */  lw         $v0, -0x4($s2)
    /* 61070 80060470 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 61074 80060474 240E002A */  addiu      $t6, $zero, 0x2A
    /* 61078 80060478 0041082B */  sltu       $at, $v0, $at
    /* 6107C 8006047C 14200005 */  bnez       $at, .L80060494
    /* 61080 80060480 240F0045 */   addiu     $t7, $zero, 0x45
    /* 61084 80060484 3C018080 */  lui        $at, (0x80800001 >> 16)
    /* 61088 80060488 34210001 */  ori        $at, $at, (0x80800001 & 0xFFFF)
    /* 6108C 8006048C 0041082B */  sltu       $at, $v0, $at
    /* 61090 80060490 14200008 */  bnez       $at, .L800604B4
  .L80060494:
    /* 61094 80060494 2419002A */   addiu     $t9, $zero, 0x2A
    /* 61098 80060498 44800000 */  mtc1       $zero, $f0
    /* 6109C 8006049C A20E0000 */  sb         $t6, 0x0($s0)
    /* 610A0 800604A0 A20F0001 */  sb         $t7, 0x1($s0)
    /* 610A4 800604A4 A2190002 */  sb         $t9, 0x2($s0)
    /* 610A8 800604A8 25290003 */  addiu      $t1, $t1, 0x3
    /* 610AC 800604AC 10000002 */  b          .L800604B8
    /* 610B0 800604B0 26100003 */   addiu     $s0, $s0, 0x3
  .L800604B4:
    /* 610B4 800604B4 C4400000 */  lwc1       $f0, 0x0($v0)
  .L800604B8:
    /* 610B8 800604B8 3C013F00 */  lui        $at, (0x3F000000 >> 16)
    /* 610BC 800604BC 460A003C */  c.lt.s     $f0, $f10
    /* 610C0 800604C0 44812000 */  mtc1       $at, $f4
    /* 610C4 800604C4 24010020 */  addiu      $at, $zero, 0x20
    /* 610C8 800604C8 240F002D */  addiu      $t7, $zero, 0x2D
    /* 610CC 800604CC 46046182 */  mul.s      $f6, $f12, $f4
    /* 610D0 800604D0 45020004 */  bc1fl      .L800604E4
    /* 610D4 800604D4 46060000 */   add.s     $f0, $f0, $f6
    /* 610D8 800604D8 24070001 */  addiu      $a3, $zero, 0x1
    /* 610DC 800604DC 46000007 */  neg.s      $f0, $f0
    /* 610E0 800604E0 46060000 */  add.s      $f0, $f0, $f6
  .L800604E4:
    /* 610E4 800604E4 24020001 */  addiu      $v0, $zero, 0x1
    /* 610E8 800604E8 4600A086 */  mov.s      $f2, $f20
    /* 610EC 800604EC 0007302B */  sltu       $a2, $zero, $a3
    /* 610F0 800604F0 4600903E */  c.le.s     $f18, $f0
    /* 610F4 800604F4 00000000 */  nop
    /* 610F8 800604F8 45000008 */  bc1f       .L8006051C
    /* 610FC 800604FC 00000000 */   nop
    /* 61100 80060500 46007086 */  mov.s      $f2, $f14
  .L80060504:
    /* 61104 80060504 46127382 */  mul.s      $f14, $f14, $f18
    /* 61108 80060508 24420001 */  addiu      $v0, $v0, 0x1
    /* 6110C 8006050C 4600703E */  c.le.s     $f14, $f0
    /* 61110 80060510 00000000 */  nop
    /* 61114 80060514 4503FFFB */  bc1tl      .L80060504
    /* 61118 80060518 46007086 */   mov.s     $f2, $f14
  .L8006051C:
    /* 6111C 8006051C 14C00005 */  bnez       $a2, .L80060534
    /* 61120 80060520 00C02825 */   or        $a1, $a2, $zero
    /* 61124 80060524 0015282B */  sltu       $a1, $zero, $s5
    /* 61128 80060528 14A00002 */  bnez       $a1, .L80060534
    /* 6112C 8006052C 00000000 */   nop
    /* 61130 80060530 0016282B */  sltu       $a1, $zero, $s6
  .L80060534:
    /* 61134 80060534 16800002 */  bnez       $s4, .L80060540
    /* 61138 80060538 02801825 */   or        $v1, $s4, $zero
    /* 6113C 8006053C 001E182B */  sltu       $v1, $zero, $fp
  .L80060540:
    /* 61140 80060540 0065C021 */  addu       $t8, $v1, $a1
    /* 61144 80060544 03027021 */  addu       $t6, $t8, $v0
    /* 61148 80060548 16E0000B */  bnez       $s7, .L80060578
    /* 6114C 8006054C 01CA2021 */   addu      $a0, $t6, $t2
    /* 61150 80060550 15810009 */  bne        $t4, $at, .L80060578
    /* 61154 80060554 0088182A */   slt       $v1, $a0, $t0
    /* 61158 80060558 10600007 */  beqz       $v1, .L80060578
    /* 6115C 8006055C 2508FFFF */   addiu     $t0, $t0, -0x1
  .L80060560:
    /* 61160 80060560 0088182A */  slt        $v1, $a0, $t0
    /* 61164 80060564 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 61168 80060568 25290001 */  addiu      $t1, $t1, 0x1
    /* 6116C 8006056C A20C0000 */  sb         $t4, 0x0($s0)
    /* 61170 80060570 1460FFFB */  bnez       $v1, .L80060560
    /* 61174 80060574 26100001 */   addiu     $s0, $s0, 0x1
  .L80060578:
    /* 61178 80060578 10C00005 */  beqz       $a2, .L80060590
    /* 6117C 8006057C 24010030 */   addiu     $at, $zero, 0x30
    /* 61180 80060580 25290001 */  addiu      $t1, $t1, 0x1
    /* 61184 80060584 A20F0000 */  sb         $t7, 0x0($s0)
    /* 61188 80060588 1000000C */  b          .L800605BC
    /* 6118C 8006058C 26100001 */   addiu     $s0, $s0, 0x1
  .L80060590:
    /* 61190 80060590 12A00005 */  beqz       $s5, .L800605A8
    /* 61194 80060594 2419002B */   addiu     $t9, $zero, 0x2B
    /* 61198 80060598 25290001 */  addiu      $t1, $t1, 0x1
    /* 6119C 8006059C A2190000 */  sb         $t9, 0x0($s0)
    /* 611A0 800605A0 10000006 */  b          .L800605BC
    /* 611A4 800605A4 26100001 */   addiu     $s0, $s0, 0x1
  .L800605A8:
    /* 611A8 800605A8 12C00004 */  beqz       $s6, .L800605BC
    /* 611AC 800605AC 00000000 */   nop
    /* 611B0 800605B0 25290001 */  addiu      $t1, $t1, 0x1
    /* 611B4 800605B4 A20D0000 */  sb         $t5, 0x0($s0)
    /* 611B8 800605B8 26100001 */  addiu      $s0, $s0, 0x1
  .L800605BC:
    /* 611BC 800605BC 16E0000B */  bnez       $s7, .L800605EC
    /* 611C0 800605C0 2418002E */   addiu     $t8, $zero, 0x2E
    /* 611C4 800605C4 15810009 */  bne        $t4, $at, .L800605EC
    /* 611C8 800605C8 0088182A */   slt       $v1, $a0, $t0
    /* 611CC 800605CC 10600007 */  beqz       $v1, .L800605EC
    /* 611D0 800605D0 2508FFFF */   addiu     $t0, $t0, -0x1
  .L800605D4:
    /* 611D4 800605D4 0088182A */  slt        $v1, $a0, $t0
    /* 611D8 800605D8 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 611DC 800605DC 25290001 */  addiu      $t1, $t1, 0x1
    /* 611E0 800605E0 A20C0000 */  sb         $t4, 0x0($s0)
    /* 611E4 800605E4 1460FFFB */  bnez       $v1, .L800605D4
    /* 611E8 800605E8 26100001 */   addiu     $s0, $s0, 0x1
  .L800605EC:
    /* 611EC 800605EC 4600103E */  c.le.s     $f2, $f0
  .L800605F0:
    /* 611F0 800605F0 24020030 */  addiu      $v0, $zero, 0x30
    /* 611F4 800605F4 45020008 */  bc1fl      .L80060618
    /* 611F8 800605F8 46121083 */   div.s     $f2, $f2, $f18
    /* 611FC 800605FC 46020001 */  sub.s      $f0, $f0, $f2
  .L80060600:
    /* 61200 80060600 24420001 */  addiu      $v0, $v0, 0x1
    /* 61204 80060604 4600103E */  c.le.s     $f2, $f0
    /* 61208 80060608 00000000 */  nop
    /* 6120C 8006060C 4503FFFC */  bc1tl      .L80060600
    /* 61210 80060610 46020001 */   sub.s     $f0, $f0, $f2
    /* 61214 80060614 46121083 */  div.s      $f2, $f2, $f18
  .L80060618:
    /* 61218 80060618 25290001 */  addiu      $t1, $t1, 0x1
    /* 6121C 8006061C A2020000 */  sb         $v0, 0x0($s0)
    /* 61220 80060620 26100001 */  addiu      $s0, $s0, 0x1
    /* 61224 80060624 4602A03E */  c.le.s     $f20, $f2
    /* 61228 80060628 00000000 */  nop
    /* 6122C 8006062C 4503FFF0 */  bc1tl      .L800605F0
    /* 61230 80060630 4600103E */   c.le.s    $f2, $f0
    /* 61234 80060634 16800003 */  bnez       $s4, .L80060644
    /* 61238 80060638 0088182A */   slt       $v1, $a0, $t0
    /* 6123C 8006063C 13C00004 */  beqz       $fp, .L80060650
    /* 61240 80060640 00000000 */   nop
  .L80060644:
    /* 61244 80060644 25290001 */  addiu      $t1, $t1, 0x1
    /* 61248 80060648 A2180000 */  sb         $t8, 0x0($s0)
    /* 6124C 8006064C 26100001 */  addiu      $s0, $s0, 0x1
  .L80060650:
    /* 61250 80060650 12800011 */  beqz       $s4, .L80060698
    /* 61254 80060654 00000000 */   nop
  .L80060658:
    /* 61258 80060658 4600103E */  c.le.s     $f2, $f0
    /* 6125C 8006065C 24020030 */  addiu      $v0, $zero, 0x30
    /* 61260 80060660 25290001 */  addiu      $t1, $t1, 0x1
    /* 61264 80060664 254AFFFF */  addiu      $t2, $t2, -0x1
    /* 61268 80060668 45020008 */  bc1fl      .L8006068C
    /* 6126C 8006066C A2020000 */   sb        $v0, 0x0($s0)
    /* 61270 80060670 46020001 */  sub.s      $f0, $f0, $f2
  .L80060674:
    /* 61274 80060674 24420001 */  addiu      $v0, $v0, 0x1
    /* 61278 80060678 4600103E */  c.le.s     $f2, $f0
    /* 6127C 8006067C 00000000 */  nop
    /* 61280 80060680 4503FFFC */  bc1tl      .L80060674
    /* 61284 80060684 46020001 */   sub.s     $f0, $f0, $f2
    /* 61288 80060688 A2020000 */  sb         $v0, 0x0($s0)
  .L8006068C:
    /* 6128C 8006068C 26100001 */  addiu      $s0, $s0, 0x1
    /* 61290 80060690 1D40FFF1 */  bgtz       $t2, .L80060658
    /* 61294 80060694 46121083 */   div.s     $f2, $f2, $f18
  .L80060698:
    /* 61298 80060698 12E00009 */  beqz       $s7, .L800606C0
    /* 6129C 8006069C 00000000 */   nop
    /* 612A0 800606A0 10600007 */  beqz       $v1, .L800606C0
    /* 612A4 800606A4 2508FFFF */   addiu     $t0, $t0, -0x1
  .L800606A8:
    /* 612A8 800606A8 0088182A */  slt        $v1, $a0, $t0
    /* 612AC 800606AC 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 612B0 800606B0 25290001 */  addiu      $t1, $t1, 0x1
    /* 612B4 800606B4 A20D0000 */  sb         $t5, 0x0($s0)
    /* 612B8 800606B8 1460FFFB */  bnez       $v1, .L800606A8
    /* 612BC 800606BC 26100001 */   addiu     $s0, $s0, 0x1
  .L800606C0:
    /* 612C0 800606C0 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 612C4 800606C4 100000D3 */  b          .L80060A14
    /* 612C8 800606C8 8C6330E0 */   lw        $v1, %lo(D_800930E0)($v1)
  jlabel .L800606CC
    /* 612CC 800606CC 26520003 */  addiu      $s2, $s2, 0x3
    /* 612D0 800606D0 2401FFFC */  addiu      $at, $zero, -0x4
    /* 612D4 800606D4 02417024 */  and        $t6, $s2, $at
    /* 612D8 800606D8 25D20004 */  addiu      $s2, $t6, 0x4
    /* 612DC 800606DC 8E4FFFFC */  lw         $t7, -0x4($s2)
    /* 612E0 800606E0 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 612E4 800606E4 000FC7C3 */  sra        $t8, $t7, 31
    /* 612E8 800606E8 AFB80160 */  sw         $t8, 0x160($sp)
    /* 612EC 800606EC 16E00009 */  bnez       $s7, .L80060714
    /* 612F0 800606F0 AFAF0164 */   sw        $t7, 0x164($sp)
    /* 612F4 800606F4 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 612F8 800606F8 59000007 */  blezl      $t0, .L80060718
    /* 612FC 800606FC 8FAF0164 */   lw        $t7, 0x164($sp)
  .L80060700:
    /* 61300 80060700 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 61304 80060704 25290001 */  addiu      $t1, $t1, 0x1
    /* 61308 80060708 A20C0000 */  sb         $t4, 0x0($s0)
    /* 6130C 8006070C 1D00FFFC */  bgtz       $t0, .L80060700
    /* 61310 80060710 26100001 */   addiu     $s0, $s0, 0x1
  .L80060714:
    /* 61314 80060714 8FAF0164 */  lw         $t7, 0x164($sp)
  .L80060718:
    /* 61318 80060718 25290001 */  addiu      $t1, $t1, 0x1
    /* 6131C 8006071C 26100001 */  addiu      $s0, $s0, 0x1
    /* 61320 80060720 12E00008 */  beqz       $s7, .L80060744
    /* 61324 80060724 A20FFFFF */   sb        $t7, -0x1($s0)
    /* 61328 80060728 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 6132C 8006072C 19000005 */  blez       $t0, .L80060744
  .L80060730:
    /* 61330 80060730 2508FFFF */   addiu     $t0, $t0, -0x1
    /* 61334 80060734 25290001 */  addiu      $t1, $t1, 0x1
    /* 61338 80060738 A20D0000 */  sb         $t5, 0x0($s0)
    /* 6133C 8006073C 1D00FFFC */  bgtz       $t0, .L80060730
    /* 61340 80060740 26100001 */   addiu     $s0, $s0, 0x1
  .L80060744:
    /* 61344 80060744 100000B3 */  b          .L80060A14
    /* 61348 80060748 8C6330E0 */   lw        $v1, %lo(D_800930E0)($v1)
  jlabel .L8006074C
    /* 6134C 8006074C 26520003 */  addiu      $s2, $s2, 0x3
    /* 61350 80060750 2401FFFC */  addiu      $at, $zero, -0x4
    /* 61354 80060754 0241C824 */  and        $t9, $s2, $at
    /* 61358 80060758 27320004 */  addiu      $s2, $t9, 0x4
    /* 6135C 8006075C 8E45FFFC */  lw         $a1, -0x4($s2)
    /* 61360 80060760 2401FFFF */  addiu      $at, $zero, -0x1
    /* 61364 80060764 14A0000C */  bnez       $a1, .L80060798
    /* 61368 80060768 00A02025 */   or        $a0, $a1, $zero
    /* 6136C 8006076C 11410004 */  beq        $t2, $at, .L80060780
    /* 61370 80060770 3C05800A */   lui       $a1, %hi(D_8009AE44)
    /* 61374 80060774 29410006 */  slti       $at, $t2, 0x6
    /* 61378 80060778 14200004 */  bnez       $at, .L8006078C
    /* 6137C 8006077C 00002025 */   or        $a0, $zero, $zero
  .L80060780:
    /* 61380 80060780 24A5AE44 */  addiu      $a1, $a1, %lo(D_8009AE44)
    /* 61384 80060784 10000015 */  b          .L800607DC
    /* 61388 80060788 24040006 */   addiu     $a0, $zero, 0x6
  .L8006078C:
    /* 6138C 8006078C 3C05800A */  lui        $a1, %hi(D_8009AE40)
    /* 61390 80060790 10000012 */  b          .L800607DC
    /* 61394 80060794 24A5AE40 */   addiu     $a1, $a1, %lo(D_8009AE40)
  .L80060798:
    /* 61398 80060798 AFA50154 */  sw         $a1, 0x154($sp)
    /* 6139C 8006079C AFA80178 */  sw         $t0, 0x178($sp)
    /* 613A0 800607A0 AFA90184 */  sw         $t1, 0x184($sp)
    /* 613A4 800607A4 AFAA0174 */  sw         $t2, 0x174($sp)
    /* 613A8 800607A8 AFAB018C */  sw         $t3, 0x18C($sp)
    /* 613AC 800607AC 0C02041F */  jal        strlen
    /* 613B0 800607B0 E7B000C4 */   swc1      $f16, 0xC4($sp)
    /* 613B4 800607B4 3C014120 */  lui        $at, (0x41200000 >> 16)
    /* 613B8 800607B8 44819000 */  mtc1       $at, $f18
    /* 613BC 800607BC 8FA50154 */  lw         $a1, 0x154($sp)
    /* 613C0 800607C0 8FA80178 */  lw         $t0, 0x178($sp)
    /* 613C4 800607C4 8FA90184 */  lw         $t1, 0x184($sp)
    /* 613C8 800607C8 8FAA0174 */  lw         $t2, 0x174($sp)
    /* 613CC 800607CC 8FAB018C */  lw         $t3, 0x18C($sp)
    /* 613D0 800607D0 240D0020 */  addiu      $t5, $zero, 0x20
    /* 613D4 800607D4 C7B000C4 */  lwc1       $f16, 0xC4($sp)
    /* 613D8 800607D8 00402025 */  or         $a0, $v0, $zero
  .L800607DC:
    /* 613DC 800607DC 2401FFFF */  addiu      $at, $zero, -0x1
    /* 613E0 800607E0 11410004 */  beq        $t2, $at, .L800607F4
    /* 613E4 800607E4 0144082B */   sltu      $at, $t2, $a0
    /* 613E8 800607E8 10200002 */  beqz       $at, .L800607F4
    /* 613EC 800607EC 00000000 */   nop
    /* 613F0 800607F0 01402025 */  or         $a0, $t2, $zero
  .L800607F4:
    /* 613F4 800607F4 16E0000A */  bnez       $s7, .L80060820
    /* 613F8 800607F8 01044023 */   subu      $t0, $t0, $a0
    /* 613FC 800607FC 0008182A */  slt        $v1, $zero, $t0
    /* 61400 80060800 10600007 */  beqz       $v1, .L80060820
    /* 61404 80060804 2508FFFF */   addiu     $t0, $t0, -0x1
  .L80060808:
    /* 61408 80060808 0008182A */  slt        $v1, $zero, $t0
    /* 6140C 8006080C 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 61410 80060810 25290001 */  addiu      $t1, $t1, 0x1
    /* 61414 80060814 A20D0000 */  sb         $t5, 0x0($s0)
    /* 61418 80060818 1460FFFB */  bnez       $v1, .L80060808
    /* 6141C 8006081C 26100001 */   addiu     $s0, $s0, 0x1
  .L80060820:
    /* 61420 80060820 2C830001 */  sltiu      $v1, $a0, 0x1
    /* 61424 80060824 38630001 */  xori       $v1, $v1, 0x1
    /* 61428 80060828 1060000A */  beqz       $v1, .L80060854
    /* 6142C 8006082C 2484FFFF */   addiu     $a0, $a0, -0x1
  .L80060830:
    /* 61430 80060830 90AE0000 */  lbu        $t6, 0x0($a1)
    /* 61434 80060834 2C830001 */  sltiu      $v1, $a0, 0x1
    /* 61438 80060838 38630001 */  xori       $v1, $v1, 0x1
    /* 6143C 8006083C 2484FFFF */  addiu      $a0, $a0, -0x1
    /* 61440 80060840 25290001 */  addiu      $t1, $t1, 0x1
    /* 61444 80060844 26100001 */  addiu      $s0, $s0, 0x1
    /* 61448 80060848 24A50001 */  addiu      $a1, $a1, 0x1
    /* 6144C 8006084C 1460FFF8 */  bnez       $v1, .L80060830
    /* 61450 80060850 A20EFFFF */   sb        $t6, -0x1($s0)
  .L80060854:
    /* 61454 80060854 12E00009 */  beqz       $s7, .L8006087C
    /* 61458 80060858 0008182A */   slt       $v1, $zero, $t0
    /* 6145C 8006085C 10600007 */  beqz       $v1, .L8006087C
    /* 61460 80060860 2508FFFF */   addiu     $t0, $t0, -0x1
  .L80060864:
    /* 61464 80060864 0008182A */  slt        $v1, $zero, $t0
    /* 61468 80060868 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 6146C 8006086C 25290001 */  addiu      $t1, $t1, 0x1
    /* 61470 80060870 A20D0000 */  sb         $t5, 0x0($s0)
    /* 61474 80060874 1460FFFB */  bnez       $v1, .L80060864
    /* 61478 80060878 26100001 */   addiu     $s0, $s0, 0x1
  .L8006087C:
    /* 6147C 8006087C 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 61480 80060880 10000064 */  b          .L80060A14
    /* 61484 80060884 8C6330E0 */   lw        $v1, %lo(D_800930E0)($v1)
  jlabel .L80060888
    /* 61488 80060888 26520003 */  addiu      $s2, $s2, 0x3
    /* 6148C 8006088C 2401FFFC */  addiu      $at, $zero, -0x4
    /* 61490 80060890 02417824 */  and        $t7, $s2, $at
    /* 61494 80060894 25F20004 */  addiu      $s2, $t7, 0x4
    /* 61498 80060898 8E42FFFC */  lw         $v0, -0x4($s2)
    /* 6149C 8006089C 3C04800A */  lui        $a0, %hi(D_8009AE4C)
    /* 614A0 800608A0 2484AE4C */  addiu      $a0, $a0, %lo(D_8009AE4C)
    /* 614A4 800608A4 1040000E */  beqz       $v0, .L800608E0
    /* 614A8 800608A8 3C19800A */   lui       $t9, %hi(D_8009AE4C)
    /* 614AC 800608AC 24180078 */  addiu      $t8, $zero, 0x78
    /* 614B0 800608B0 240E0000 */  addiu      $t6, $zero, 0x0
    /* 614B4 800608B4 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 614B8 800608B8 24070010 */  addiu      $a3, $zero, 0x10
    /* 614BC 800608BC A3B80172 */  sb         $t8, 0x172($sp)
    /* 614C0 800608C0 241E0001 */  addiu      $fp, $zero, 0x1
    /* 614C4 800608C4 AFAE0160 */  sw         $t6, 0x160($sp)
    /* 614C8 800608C8 AFA20164 */  sw         $v0, 0x164($sp)
    /* 614CC 800608CC 00008825 */  or         $s1, $zero, $zero
    /* 614D0 800608D0 8C6330E0 */  lw         $v1, %lo(D_800930E0)($v1)
    /* 614D4 800608D4 24140078 */  addiu      $s4, $zero, 0x78
    /* 614D8 800608D8 1000FD0D */  b          .L8005FD10
    /* 614DC 800608DC 27BF0153 */   addiu     $ra, $sp, 0x153
  .L800608E0:
    /* 614E0 800608E0 16E0000A */  bnez       $s7, .L8006090C
    /* 614E4 800608E4 2508FFFB */   addiu     $t0, $t0, -0x5
    /* 614E8 800608E8 0008182A */  slt        $v1, $zero, $t0
    /* 614EC 800608EC 10600007 */  beqz       $v1, .L8006090C
    /* 614F0 800608F0 2508FFFF */   addiu     $t0, $t0, -0x1
  .L800608F4:
    /* 614F4 800608F4 0008182A */  slt        $v1, $zero, $t0
    /* 614F8 800608F8 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 614FC 800608FC 25290001 */  addiu      $t1, $t1, 0x1
    /* 61500 80060900 A20D0000 */  sb         $t5, 0x0($s0)
    /* 61504 80060904 1460FFFB */  bnez       $v1, .L800608F4
    /* 61508 80060908 26100001 */   addiu     $s0, $s0, 0x1
  .L8006090C:
    /* 6150C 8006090C 9339AE4C */  lbu        $t9, %lo(D_8009AE4C)($t9)
    /* 61510 80060910 3C18800A */  lui        $t8, %hi(D_8009AE4C)
    /* 61514 80060914 2718AE4C */  addiu      $t8, $t8, %lo(D_8009AE4C)
    /* 61518 80060918 13200008 */  beqz       $t9, .L8006093C
    /* 6151C 8006091C 0008182A */   slt       $v1, $zero, $t0
    /* 61520 80060920 93020000 */  lbu        $v0, 0x0($t8)
  .L80060924:
    /* 61524 80060924 A2020000 */  sb         $v0, 0x0($s0)
    /* 61528 80060928 90820001 */  lbu        $v0, 0x1($a0)
    /* 6152C 8006092C 25290001 */  addiu      $t1, $t1, 0x1
    /* 61530 80060930 26100001 */  addiu      $s0, $s0, 0x1
    /* 61534 80060934 1440FFFB */  bnez       $v0, .L80060924
    /* 61538 80060938 24840001 */   addiu     $a0, $a0, 0x1
  .L8006093C:
    /* 6153C 8006093C 12E00009 */  beqz       $s7, .L80060964
    /* 61540 80060940 00000000 */   nop
    /* 61544 80060944 10600007 */  beqz       $v1, .L80060964
    /* 61548 80060948 2508FFFF */   addiu     $t0, $t0, -0x1
  .L8006094C:
    /* 6154C 8006094C 0008182A */  slt        $v1, $zero, $t0
    /* 61550 80060950 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 61554 80060954 25290001 */  addiu      $t1, $t1, 0x1
    /* 61558 80060958 A20D0000 */  sb         $t5, 0x0($s0)
    /* 6155C 8006095C 1460FFFB */  bnez       $v1, .L8006094C
    /* 61560 80060960 26100001 */   addiu     $s0, $s0, 0x1
  .L80060964:
    /* 61564 80060964 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 61568 80060968 8C6330E0 */  lw         $v1, %lo(D_800930E0)($v1)
    /* 6156C 8006096C 10000029 */  b          .L80060A14
    /* 61570 80060970 00000000 */   nop
  jlabel .L80060974
    /* 61574 80060974 1080000B */  beqz       $a0, .L800609A4
    /* 61578 80060978 3C038009 */   lui       $v1, %hi(D_800930E0)
    /* 6157C 8006097C 26520003 */  addiu      $s2, $s2, 0x3
    /* 61580 80060980 2401FFFC */  addiu      $at, $zero, -0x4
    /* 61584 80060984 02417024 */  and        $t6, $s2, $at
    /* 61588 80060988 25D20004 */  addiu      $s2, $t6, 0x4
    /* 6158C 8006098C 8E42FFFC */  lw         $v0, -0x4($s2)
    /* 61590 80060990 0009C7C3 */  sra        $t8, $t1, 31
    /* 61594 80060994 AC580000 */  sw         $t8, 0x0($v0)
    /* 61598 80060998 AC490004 */  sw         $t1, 0x4($v0)
    /* 6159C 8006099C 10000019 */  b          .L80060A04
    /* 615A0 800609A0 00000000 */   nop
  .L800609A4:
    /* 615A4 800609A4 10A00008 */  beqz       $a1, .L800609C8
    /* 615A8 800609A8 2401FFFC */   addiu     $at, $zero, -0x4
    /* 615AC 800609AC 26520003 */  addiu      $s2, $s2, 0x3
    /* 615B0 800609B0 02417824 */  and        $t7, $s2, $at
    /* 615B4 800609B4 25F20004 */  addiu      $s2, $t7, 0x4
    /* 615B8 800609B8 8E42FFFC */  lw         $v0, -0x4($s2)
    /* 615BC 800609BC AC490000 */  sw         $t1, 0x0($v0)
    /* 615C0 800609C0 10000010 */  b          .L80060A04
    /* 615C4 800609C4 00000000 */   nop
  .L800609C8:
    /* 615C8 800609C8 14C00009 */  bnez       $a2, .L800609F0
    /* 615CC 800609CC 2401FFFC */   addiu     $at, $zero, -0x4
    /* 615D0 800609D0 26520003 */  addiu      $s2, $s2, 0x3
    /* 615D4 800609D4 2401FFFC */  addiu      $at, $zero, -0x4
    /* 615D8 800609D8 02417024 */  and        $t6, $s2, $at
    /* 615DC 800609DC 25D20004 */  addiu      $s2, $t6, 0x4
    /* 615E0 800609E0 8E42FFFC */  lw         $v0, -0x4($s2)
    /* 615E4 800609E4 AC490000 */  sw         $t1, 0x0($v0)
    /* 615E8 800609E8 10000006 */  b          .L80060A04
    /* 615EC 800609EC 00000000 */   nop
  .L800609F0:
    /* 615F0 800609F0 26520003 */  addiu      $s2, $s2, 0x3
    /* 615F4 800609F4 0241C024 */  and        $t8, $s2, $at
    /* 615F8 800609F8 27120004 */  addiu      $s2, $t8, 0x4
    /* 615FC 800609FC 8E42FFFC */  lw         $v0, -0x4($s2)
    /* 61600 80060A00 A4490000 */  sh         $t1, 0x0($v0)
  .L80060A04:
    /* 61604 80060A04 10000003 */  b          .L80060A14
    /* 61608 80060A08 8C6330E0 */   lw        $v1, %lo(D_800930E0)($v1)
  jlabel .L80060A0C
    /* 6160C 80060A0C 3C038009 */  lui        $v1, %hi(D_800930E0)
    /* 61610 80060A10 8C6330E0 */  lw         $v1, %lo(D_800930E0)($v1)
  .L80060A14:
    /* 61614 80060A14 10600004 */  beqz       $v1, .L80060A28
    /* 61618 80060A18 24190083 */   addiu     $t9, $zero, 0x83
    /* 6161C 80060A1C 25290001 */  addiu      $t1, $t1, 0x1
    /* 61620 80060A20 A2190000 */  sb         $t9, 0x0($s0)
    /* 61624 80060A24 26100001 */  addiu      $s0, $s0, 0x1
  .L80060A28:
    /* 61628 80060A28 91630000 */  lbu        $v1, 0x0($t3)
    /* 6162C 80060A2C 24040025 */  addiu      $a0, $zero, 0x25
    /* 61630 80060A30 00601025 */  or         $v0, $v1, $zero
  .L80060A34:
    /* 61634 80060A34 1440FB51 */  bnez       $v0, .L8005F77C
    /* 61638 80060A38 00000000 */   nop
    /* 6163C 80060A3C E7B000C4 */  swc1       $f16, 0xC4($sp)
    /* 61640 80060A40 AFB300B4 */  sw         $s3, 0xB4($sp)
  .L80060A44:
    /* 61644 80060A44 A2000000 */  sb         $zero, 0x0($s0)
    /* 61648 80060A48 01201025 */  or         $v0, $t1, $zero
    /* 6164C 80060A4C 8FBF004C */  lw         $ra, 0x4C($sp)
    /* 61650 80060A50 D7B40020 */  ldc1       $f20, 0x20($sp)
    /* 61654 80060A54 8FB00028 */  lw         $s0, 0x28($sp)
    /* 61658 80060A58 8FB1002C */  lw         $s1, 0x2C($sp)
    /* 6165C 80060A5C 8FB20030 */  lw         $s2, 0x30($sp)
    /* 61660 80060A60 8FB30034 */  lw         $s3, 0x34($sp)
    /* 61664 80060A64 8FB40038 */  lw         $s4, 0x38($sp)
    /* 61668 80060A68 8FB5003C */  lw         $s5, 0x3C($sp)
    /* 6166C 80060A6C 8FB60040 */  lw         $s6, 0x40($sp)
    /* 61670 80060A70 8FB70044 */  lw         $s7, 0x44($sp)
    /* 61674 80060A74 8FBE0048 */  lw         $fp, 0x48($sp)
    /* 61678 80060A78 03E00008 */  jr         $ra
    /* 6167C 80060A7C 27BD0190 */   addiu     $sp, $sp, 0x190
endlabel vsprintf

/* Loads the three font textures (0, 1, 2) of diPrintf. */
glabel diPrintfInit
    /* 61680 80060A80 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 61684 80060A84 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 61688 80060A88 0C0175B2 */  jal        viGetSize
    /* 6168C 80060A8C 00000000 */   nop
    /* 61690 80060A90 304EFFFF */  andi       $t6, $v0, 0xFFFF
    /* 61694 80060A94 2DC10141 */  sltiu      $at, $t6, 0x141
    /* 61698 80060A98 14200004 */  bnez       $at, .L80060AAC
    /* 6169C 80060A9C 0002C402 */   srl       $t8, $v0, 16
    /* 616A0 80060AA0 240F0001 */  addiu      $t7, $zero, 0x1
    /* 616A4 80060AA4 3C018009 */  lui        $at, %hi(D_800931AC)
    /* 616A8 80060AA8 A02F31AC */  sb         $t7, %lo(D_800931AC)($at)
  .L80060AAC:
    /* 616AC 80060AAC 2F0100F1 */  sltiu      $at, $t8, 0xF1
    /* 616B0 80060AB0 14200004 */  bnez       $at, .L80060AC4
    /* 616B4 80060AB4 00002025 */   or        $a0, $zero, $zero
    /* 616B8 80060AB8 24190001 */  addiu      $t9, $zero, 0x1
    /* 616BC 80060ABC 3C018009 */  lui        $at, %hi(D_800931B0)
    /* 616C0 80060AC0 A03931B0 */  sb         $t9, %lo(D_800931B0)($at)
  .L80060AC4:
    /* 616C4 80060AC4 3C018009 */  lui        $at, %hi(D_800931B4)
    /* 616C8 80060AC8 A02031B4 */  sb         $zero, %lo(D_800931B4)($at)
    /* 616CC 80060ACC 3C018009 */  lui        $at, %hi(D_800931B8)
    /* 616D0 80060AD0 0C00F35F */  jal        texLoad
    /* 616D4 80060AD4 A02031B8 */   sb        $zero, %lo(D_800931B8)($at)
    /* 616D8 80060AD8 3C01800C */  lui        $at, %hi(D_800BEAD0)
    /* 616DC 80060ADC AC22EAD0 */  sw         $v0, %lo(D_800BEAD0)($at)
    /* 616E0 80060AE0 0C00F35F */  jal        texLoad
    /* 616E4 80060AE4 24040001 */   addiu     $a0, $zero, 0x1
    /* 616E8 80060AE8 3C01800C */  lui        $at, %hi(D_800BEAD4)
    /* 616EC 80060AEC AC22EAD4 */  sw         $v0, %lo(D_800BEAD4)($at)
    /* 616F0 80060AF0 0C00F35F */  jal        texLoad
    /* 616F4 80060AF4 24040002 */   addiu     $a0, $zero, 0x2
    /* 616F8 80060AF8 3C01800C */  lui        $at, %hi(D_800BEAD8)
    /* 616FC 80060AFC AC22EAD8 */  sw         $v0, %lo(D_800BEAD8)($at)
    /* 61700 80060B00 3C08800C */  lui        $t0, %hi(D_800BE1D0)
    /* 61704 80060B04 2508E1D0 */  addiu      $t0, $t0, %lo(D_800BE1D0)
    /* 61708 80060B08 3C018009 */  lui        $at, %hi(D_800930E8)
    /* 6170C 80060B0C AC2830E8 */  sw         $t0, %lo(D_800930E8)($at)
    /* 61710 80060B10 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 61714 80060B14 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 61718 80060B18 03E00008 */  jr         $ra
    /* 6171C 80060B1C 00000000 */   nop
endlabel diPrintfInit

/* debug text output, emptied: returns 0; still called from 73 places */
glabel diPrintf
    /* 61720 80060B20 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 61724 80060B24 AFA40008 */  sw         $a0, 0x8($sp)
    /* 61728 80060B28 AFA5000C */  sw         $a1, 0xC($sp)
    /* 6172C 80060B2C AFA60010 */  sw         $a2, 0x10($sp)
    /* 61730 80060B30 AFA70014 */  sw         $a3, 0x14($sp)
    /* 61734 80060B34 00001025 */  or         $v0, $zero, $zero
    /* 61738 80060B38 03E00008 */  jr         $ra
    /* 6173C 80060B3C 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel diPrintf

/* nothing but a return */
glabel diPrintfEmpty0B40
    /* 61740 80060B40 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 61744 80060B44 AFA40008 */  sw         $a0, 0x8($sp)
    /* 61748 80060B48 AFA5000C */  sw         $a1, 0xC($sp)
    /* 6174C 80060B4C AFA60010 */  sw         $a2, 0x10($sp)
    /* 61750 80060B50 AFA70014 */  sw         $a3, 0x14($sp)
    /* 61754 80060B54 03E00008 */  jr         $ra
    /* 61758 80060B58 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel diPrintfEmpty0B40

/* nothing but a return */
glabel diPrintfEmpty0B5C
    /* 6175C 80060B5C 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 61760 80060B60 AFA40008 */  sw         $a0, 0x8($sp)
    /* 61764 80060B64 AFA5000C */  sw         $a1, 0xC($sp)
    /* 61768 80060B68 AFA60010 */  sw         $a2, 0x10($sp)
    /* 6176C 80060B6C AFA70014 */  sw         $a3, 0x14($sp)
    /* 61770 80060B70 03E00008 */  jr         $ra
    /* 61774 80060B74 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel diPrintfEmpty0B5C

/* nothing but a return */
glabel diPrintfEmpty0B78
    /* 61778 80060B78 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 6177C 80060B7C AFA40008 */  sw         $a0, 0x8($sp)
    /* 61780 80060B80 AFA5000C */  sw         $a1, 0xC($sp)
    /* 61784 80060B84 AFA60010 */  sw         $a2, 0x10($sp)
    /* 61788 80060B88 AFA70014 */  sw         $a3, 0x14($sp)
    /* 6178C 80060B8C 03E00008 */  jr         $ra
    /* 61790 80060B90 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel diPrintfEmpty0B78

/* Draws all texts that diPrintf collected. */
glabel diPrintfFlush
    /* 61794 80060B94 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 61798 80060B98 AFB3002C */  sw         $s3, 0x2C($sp)
    /* 6179C 80060B9C 00809825 */  or         $s3, $a0, $zero
    /* 617A0 80060BA0 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 617A4 80060BA4 AFB40030 */  sw         $s4, 0x30($sp)
    /* 617A8 80060BA8 AFB20028 */  sw         $s2, 0x28($sp)
    /* 617AC 80060BAC AFB10024 */  sw         $s1, 0x24($sp)
    /* 617B0 80060BB0 AFB00020 */  sw         $s0, 0x20($sp)
    /* 617B4 80060BB4 0C0175B2 */  jal        viGetSize
    /* 617B8 80060BB8 00000000 */   nop
    /* 617BC 80060BBC 3C05800C */  lui        $a1, %hi(D_800BEB02)
    /* 617C0 80060BC0 3C06800C */  lui        $a2, %hi(D_800BEB00)
    /* 617C4 80060BC4 3C014080 */  lui        $at, (0x40800000 >> 16)
    /* 617C8 80060BC8 24C6EB00 */  addiu      $a2, $a2, %lo(D_800BEB00)
    /* 617CC 80060BCC 24A5EB02 */  addiu      $a1, $a1, %lo(D_800BEB02)
    /* 617D0 80060BD0 00027402 */  srl        $t6, $v0, 16
    /* 617D4 80060BD4 44810000 */  mtc1       $at, $f0
    /* 617D8 80060BD8 A4AE0000 */  sh         $t6, 0x0($a1)
    /* 617DC 80060BDC A4C20000 */  sh         $v0, 0x0($a2)
    /* 617E0 80060BE0 8E630000 */  lw         $v1, 0x0($s3)
    /* 617E4 80060BE4 3C19ED00 */  lui        $t9, (0xED000000 >> 16)
    /* 617E8 80060BE8 24780008 */  addiu      $t8, $v1, 0x8
    /* 617EC 80060BEC AE780000 */  sw         $t8, 0x0($s3)
    /* 617F0 80060BF0 AC790000 */  sw         $t9, 0x0($v1)
    /* 617F4 80060BF4 94C80000 */  lhu        $t0, 0x0($a2)
    /* 617F8 80060BF8 44882000 */  mtc1       $t0, $f4
    /* 617FC 80060BFC 05010005 */  bgez       $t0, .L80060C14
    /* 61800 80060C00 468021A0 */   cvt.s.w   $f6, $f4
    /* 61804 80060C04 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 61808 80060C08 44814000 */  mtc1       $at, $f8
    /* 6180C 80060C0C 00000000 */  nop
    /* 61810 80060C10 46083180 */  add.s      $f6, $f6, $f8
  .L80060C14:
    /* 61814 80060C14 46003282 */  mul.s      $f10, $f6, $f0
    /* 61818 80060C18 94AD0000 */  lhu        $t5, 0x0($a1)
    /* 6181C 80060C1C 448D9000 */  mtc1       $t5, $f18
    /* 61820 80060C20 4600540D */  trunc.w.s  $f16, $f10
    /* 61824 80060C24 46809120 */  cvt.s.w    $f4, $f18
    /* 61828 80060C28 440A8000 */  mfc1       $t2, $f16
    /* 6182C 80060C2C 00000000 */  nop
    /* 61830 80060C30 314B0FFF */  andi       $t3, $t2, 0xFFF
    /* 61834 80060C34 05A10005 */  bgez       $t5, .L80060C4C
    /* 61838 80060C38 000B6300 */   sll       $t4, $t3, 12
    /* 6183C 80060C3C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 61840 80060C40 44814000 */  mtc1       $at, $f8
    /* 61844 80060C44 00000000 */  nop
    /* 61848 80060C48 46082100 */  add.s      $f4, $f4, $f8
  .L80060C4C:
    /* 6184C 80060C4C 46002182 */  mul.s      $f6, $f4, $f0
    /* 61850 80060C50 4600328D */  trunc.w.s  $f10, $f6
    /* 61854 80060C54 440F5000 */  mfc1       $t7, $f10
    /* 61858 80060C58 00000000 */  nop
    /* 6185C 80060C5C 31F80FFF */  andi       $t8, $t7, 0xFFF
    /* 61860 80060C60 0198C825 */  or         $t9, $t4, $t8
    /* 61864 80060C64 AC790004 */  sw         $t9, 0x4($v1)
    /* 61868 80060C68 0C018792 */  jal        diPrintfBounds
    /* 6186C 80060C6C 00000000 */   nop
    /* 61870 80060C70 3C048009 */  lui        $a0, %hi(D_800931C0)
    /* 61874 80060C74 248431C0 */  addiu      $a0, $a0, %lo(D_800931C0)
    /* 61878 80060C78 8E650000 */  lw         $a1, 0x0($s3)
    /* 6187C 80060C7C 0C01F140 */  jal        bcopy
    /* 61880 80060C80 24060030 */   addiu     $a2, $zero, 0x30
    /* 61884 80060C84 8E680000 */  lw         $t0, 0x0($s3)
    /* 61888 80060C88 25090030 */  addiu      $t1, $t0, 0x30
    /* 6188C 80060C8C 0C0103F4 */  jal        dlResetTexture
    /* 61890 80060C90 AE690000 */   sw        $t1, 0x0($s3)
    /* 61894 80060C94 0C00F6D7 */  jal        texResetState
    /* 61898 80060C98 00000000 */   nop
    /* 6189C 80060C9C 3C10800C */  lui        $s0, %hi(D_800BE1D0)
    /* 618A0 80060CA0 0C0187B6 */  jal        diPrintfHome
    /* 618A4 80060CA4 2610E1D0 */   addiu     $s0, $s0, %lo(D_800BE1D0)
    /* 618A8 80060CA8 3C14800C */  lui        $s4, %hi(D_800BEAFC)
    /* 618AC 80060CAC 2694EAFC */  addiu      $s4, $s4, %lo(D_800BEAFC)
    /* 618B0 80060CB0 240AFFFF */  addiu      $t2, $zero, -0x1
    /* 618B4 80060CB4 AE8A0000 */  sw         $t2, 0x0($s4)
    /* 618B8 80060CB8 3C07800C */  lui        $a3, %hi(D_800BEADC)
    /* 618BC 80060CBC 94E7EADC */  lhu        $a3, %lo(D_800BEADC)($a3)
    /* 618C0 80060CC0 3C01800C */  lui        $at, %hi(D_800BEAE4)
    /* 618C4 80060CC4 AC20EAE4 */  sw         $zero, %lo(D_800BEAE4)($at)
    /* 618C8 80060CC8 3C02800C */  lui        $v0, %hi(D_800BEADE)
    /* 618CC 80060CCC 9442EADE */  lhu        $v0, %lo(D_800BEADE)($v0)
    /* 618D0 80060CD0 3C01800C */  lui        $at, %hi(D_800BEAE0)
    /* 618D4 80060CD4 A427EAE0 */  sh         $a3, %lo(D_800BEAE0)($at)
    /* 618D8 80060CD8 3C128009 */  lui        $s2, %hi(D_800930E8)
    /* 618DC 80060CDC 3C01800C */  lui        $at, %hi(D_800BEAE0 + 0x2)
    /* 618E0 80060CE0 265230E8 */  addiu      $s2, $s2, %lo(D_800930E8)
    /* 618E4 80060CE4 A422EAE2 */  sh         $v0, %lo(D_800BEAE0 + 0x2)($at)
    /* 618E8 80060CE8 8E4D0000 */  lw         $t5, 0x0($s2)
    /* 618EC 80060CEC 3C0B800C */  lui        $t3, %hi(D_800BE1D0)
    /* 618F0 80060CF0 256BE1D0 */  addiu      $t3, $t3, %lo(D_800BE1D0)
    /* 618F4 80060CF4 116D0010 */  beq        $t3, $t5, .L80060D38
    /* 618F8 80060CF8 3C11800C */   lui       $s1, %hi(D_800BEAE8)
    /* 618FC 80060CFC 2631EAE8 */  addiu      $s1, $s1, %lo(D_800BEAE8)
    /* 61900 80060D00 AE200000 */  sw         $zero, 0x0($s1)
  .L80060D04:
    /* 61904 80060D04 02602025 */  or         $a0, $s3, $zero
    /* 61908 80060D08 0C018484 */  jal        diPrintfDrawText
    /* 6190C 80060D0C 02002825 */   or        $a1, $s0, $zero
    /* 61910 80060D10 8E4E0000 */  lw         $t6, 0x0($s2)
    /* 61914 80060D14 02028021 */  addu       $s0, $s0, $v0
    /* 61918 80060D18 560EFFFA */  bnel       $s0, $t6, .L80060D04
    /* 6191C 80060D1C AE200000 */   sw        $zero, 0x0($s1)
    /* 61920 80060D20 3C10800C */  lui        $s0, %hi(D_800BE1D0)
    /* 61924 80060D24 3C07800C */  lui        $a3, %hi(D_800BEADC)
    /* 61928 80060D28 3C02800C */  lui        $v0, %hi(D_800BEADE)
    /* 6192C 80060D2C 9442EADE */  lhu        $v0, %lo(D_800BEADE)($v0)
    /* 61930 80060D30 94E7EADC */  lhu        $a3, %lo(D_800BEADC)($a3)
    /* 61934 80060D34 2610E1D0 */  addiu      $s0, $s0, %lo(D_800BE1D0)
  .L80060D38:
    /* 61938 80060D38 3C11800C */  lui        $s1, %hi(D_800BEAE8)
    /* 6193C 80060D3C 3C05800C */  lui        $a1, %hi(D_800BEAE0)
    /* 61940 80060D40 3C06800C */  lui        $a2, %hi(D_800BEAE0 + 0x2)
    /* 61944 80060D44 244F000A */  addiu      $t7, $v0, 0xA
    /* 61948 80060D48 2631EAE8 */  addiu      $s1, $s1, %lo(D_800BEAE8)
    /* 6194C 80060D4C AFAF0010 */  sw         $t7, 0x10($sp)
    /* 61950 80060D50 94C6EAE2 */  lhu        $a2, %lo(D_800BEAE0 + 0x2)($a2)
    /* 61954 80060D54 94A5EAE0 */  lhu        $a1, %lo(D_800BEAE0)($a1)
    /* 61958 80060D58 0C0185C0 */  jal        diPrintfDrawBackground
    /* 6195C 80060D5C 02602025 */   or        $a0, $s3, $zero
    /* 61960 80060D60 0C0187B6 */  jal        diPrintfHome
    /* 61964 80060D64 00000000 */   nop
    /* 61968 80060D68 240CFFFF */  addiu      $t4, $zero, -0x1
    /* 6196C 80060D6C AE8C0000 */  sw         $t4, 0x0($s4)
    /* 61970 80060D70 3C01800C */  lui        $at, %hi(D_800BEAE4)
    /* 61974 80060D74 AC20EAE4 */  sw         $zero, %lo(D_800BEAE4)($at)
    /* 61978 80060D78 8E590000 */  lw         $t9, 0x0($s2)
    /* 6197C 80060D7C 3C18800C */  lui        $t8, %hi(D_800BE1D0)
    /* 61980 80060D80 2718E1D0 */  addiu      $t8, $t8, %lo(D_800BE1D0)
    /* 61984 80060D84 13190009 */  beq        $t8, $t9, .L80060DAC
    /* 61988 80060D88 24140001 */   addiu     $s4, $zero, 0x1
    /* 6198C 80060D8C AE340000 */  sw         $s4, 0x0($s1)
  .L80060D90:
    /* 61990 80060D90 02602025 */  or         $a0, $s3, $zero
    /* 61994 80060D94 0C018484 */  jal        diPrintfDrawText
    /* 61998 80060D98 02002825 */   or        $a1, $s0, $zero
    /* 6199C 80060D9C 8E480000 */  lw         $t0, 0x0($s2)
    /* 619A0 80060DA0 02028021 */  addu       $s0, $s0, $v0
    /* 619A4 80060DA4 5608FFFA */  bnel       $s0, $t0, .L80060D90
    /* 619A8 80060DA8 AE340000 */   sw        $s4, 0x0($s1)
  .L80060DAC:
    /* 619AC 80060DAC 3C09800C */  lui        $t1, %hi(D_800BE1D0)
    /* 619B0 80060DB0 2529E1D0 */  addiu      $t1, $t1, %lo(D_800BE1D0)
    /* 619B4 80060DB4 0C0103F4 */  jal        dlResetTexture
    /* 619B8 80060DB8 AE490000 */   sw        $t1, 0x0($s2)
    /* 619BC 80060DBC 0C00F6D7 */  jal        texResetState
    /* 619C0 80060DC0 00000000 */   nop
    /* 619C4 80060DC4 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 619C8 80060DC8 8FB00020 */  lw         $s0, 0x20($sp)
    /* 619CC 80060DCC 8FB10024 */  lw         $s1, 0x24($sp)
    /* 619D0 80060DD0 8FB20028 */  lw         $s2, 0x28($sp)
    /* 619D4 80060DD4 8FB3002C */  lw         $s3, 0x2C($sp)
    /* 619D8 80060DD8 8FB40030 */  lw         $s4, 0x30($sp)
    /* 619DC 80060DDC 03E00008 */  jr         $ra
    /* 619E0 80060DE0 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel diPrintfFlush

/* empties the debug text buffer */
glabel diPrintfClear
    /* 619E4 80060DE4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 619E8 80060DE8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 619EC 80060DEC 3C0E800C */  lui        $t6, %hi(D_800BE1D0)
    /* 619F0 80060DF0 25CEE1D0 */  addiu      $t6, $t6, %lo(D_800BE1D0)
    /* 619F4 80060DF4 3C018009 */  lui        $at, %hi(D_800930E8)
    /* 619F8 80060DF8 0C0187B6 */  jal        diPrintfHome
    /* 619FC 80060DFC AC2E30E8 */   sw        $t6, %lo(D_800930E8)($at)
    /* 61A00 80060E00 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 61A04 80060E04 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 61A08 80060E08 03E00008 */  jr         $ra
    /* 61A0C 80060E0C 00000000 */   nop
endlabel diPrintfClear

/* DKR 67%. */
glabel diPrintfSetColour
    /* 61A10 80060E10 AFA40000 */  sw         $a0, 0x0($sp)
    /* 61A14 80060E14 308E00FF */  andi       $t6, $a0, 0xFF
    /* 61A18 80060E18 AFA50004 */  sw         $a1, 0x4($sp)
    /* 61A1C 80060E1C 30AF00FF */  andi       $t7, $a1, 0xFF
    /* 61A20 80060E20 AFA60008 */  sw         $a2, 0x8($sp)
    /* 61A24 80060E24 30D800FF */  andi       $t8, $a2, 0xFF
    /* 61A28 80060E28 AFA7000C */  sw         $a3, 0xC($sp)
    /* 61A2C 80060E2C 30F900FF */  andi       $t9, $a3, 0xFF
    /* 61A30 80060E30 3C028009 */  lui        $v0, %hi(D_800930E8)
    /* 61A34 80060E34 244230E8 */  addiu      $v0, $v0, %lo(D_800930E8)
    /* 61A38 80060E38 03203825 */  or         $a3, $t9, $zero
    /* 61A3C 80060E3C 03003025 */  or         $a2, $t8, $zero
    /* 61A40 80060E40 01E02825 */  or         $a1, $t7, $zero
    /* 61A44 80060E44 01C02025 */  or         $a0, $t6, $zero
    /* 61A48 80060E48 8C490000 */  lw         $t1, 0x0($v0)
    /* 61A4C 80060E4C 24080081 */  addiu      $t0, $zero, 0x81
    /* 61A50 80060E50 A1280000 */  sb         $t0, 0x0($t1)
    /* 61A54 80060E54 8C4A0000 */  lw         $t2, 0x0($v0)
    /* 61A58 80060E58 254B0001 */  addiu      $t3, $t2, 0x1
    /* 61A5C 80060E5C AC4B0000 */  sw         $t3, 0x0($v0)
    /* 61A60 80060E60 A1640000 */  sb         $a0, 0x0($t3)
    /* 61A64 80060E64 8C4D0000 */  lw         $t5, 0x0($v0)
    /* 61A68 80060E68 25AE0001 */  addiu      $t6, $t5, 0x1
    /* 61A6C 80060E6C AC4E0000 */  sw         $t6, 0x0($v0)
    /* 61A70 80060E70 A1C50000 */  sb         $a1, 0x0($t6)
    /* 61A74 80060E74 8C580000 */  lw         $t8, 0x0($v0)
    /* 61A78 80060E78 27190001 */  addiu      $t9, $t8, 0x1
    /* 61A7C 80060E7C AC590000 */  sw         $t9, 0x0($v0)
    /* 61A80 80060E80 A3260000 */  sb         $a2, 0x0($t9)
    /* 61A84 80060E84 8C490000 */  lw         $t1, 0x0($v0)
    /* 61A88 80060E88 252A0001 */  addiu      $t2, $t1, 0x1
    /* 61A8C 80060E8C AC4A0000 */  sw         $t2, 0x0($v0)
    /* 61A90 80060E90 A1470000 */  sb         $a3, 0x0($t2)
    /* 61A94 80060E94 8C4C0000 */  lw         $t4, 0x0($v0)
    /* 61A98 80060E98 258D0001 */  addiu      $t5, $t4, 0x1
    /* 61A9C 80060E9C AC4D0000 */  sw         $t5, 0x0($v0)
    /* 61AA0 80060EA0 A1A00000 */  sb         $zero, 0x0($t5)
    /* 61AA4 80060EA4 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 61AA8 80060EA8 25F80001 */  addiu      $t8, $t7, 0x1
    /* 61AAC 80060EAC AC580000 */  sw         $t8, 0x0($v0)
    /* 61AB0 80060EB0 03E00008 */  jr         $ra
    /* 61AB4 80060EB4 00000000 */   nop
endlabel diPrintfSetColour

/* DKR 67%. */
glabel diPrintfSetBackground
    /* 61AB8 80060EB8 AFA40000 */  sw         $a0, 0x0($sp)
    /* 61ABC 80060EBC 308E00FF */  andi       $t6, $a0, 0xFF
    /* 61AC0 80060EC0 AFA50004 */  sw         $a1, 0x4($sp)
    /* 61AC4 80060EC4 30AF00FF */  andi       $t7, $a1, 0xFF
    /* 61AC8 80060EC8 AFA60008 */  sw         $a2, 0x8($sp)
    /* 61ACC 80060ECC 30D800FF */  andi       $t8, $a2, 0xFF
    /* 61AD0 80060ED0 AFA7000C */  sw         $a3, 0xC($sp)
    /* 61AD4 80060ED4 30F900FF */  andi       $t9, $a3, 0xFF
    /* 61AD8 80060ED8 3C028009 */  lui        $v0, %hi(D_800930E8)
    /* 61ADC 80060EDC 244230E8 */  addiu      $v0, $v0, %lo(D_800930E8)
    /* 61AE0 80060EE0 03203825 */  or         $a3, $t9, $zero
    /* 61AE4 80060EE4 03003025 */  or         $a2, $t8, $zero
    /* 61AE8 80060EE8 01E02825 */  or         $a1, $t7, $zero
    /* 61AEC 80060EEC 01C02025 */  or         $a0, $t6, $zero
    /* 61AF0 80060EF0 8C490000 */  lw         $t1, 0x0($v0)
    /* 61AF4 80060EF4 24080085 */  addiu      $t0, $zero, 0x85
    /* 61AF8 80060EF8 A1280000 */  sb         $t0, 0x0($t1)
    /* 61AFC 80060EFC 8C4A0000 */  lw         $t2, 0x0($v0)
    /* 61B00 80060F00 254B0001 */  addiu      $t3, $t2, 0x1
    /* 61B04 80060F04 AC4B0000 */  sw         $t3, 0x0($v0)
    /* 61B08 80060F08 A1640000 */  sb         $a0, 0x0($t3)
    /* 61B0C 80060F0C 8C4D0000 */  lw         $t5, 0x0($v0)
    /* 61B10 80060F10 25AE0001 */  addiu      $t6, $t5, 0x1
    /* 61B14 80060F14 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 61B18 80060F18 A1C50000 */  sb         $a1, 0x0($t6)
    /* 61B1C 80060F1C 8C580000 */  lw         $t8, 0x0($v0)
    /* 61B20 80060F20 27190001 */  addiu      $t9, $t8, 0x1
    /* 61B24 80060F24 AC590000 */  sw         $t9, 0x0($v0)
    /* 61B28 80060F28 A3260000 */  sb         $a2, 0x0($t9)
    /* 61B2C 80060F2C 8C490000 */  lw         $t1, 0x0($v0)
    /* 61B30 80060F30 252A0001 */  addiu      $t2, $t1, 0x1
    /* 61B34 80060F34 AC4A0000 */  sw         $t2, 0x0($v0)
    /* 61B38 80060F38 A1470000 */  sb         $a3, 0x0($t2)
    /* 61B3C 80060F3C 8C4C0000 */  lw         $t4, 0x0($v0)
    /* 61B40 80060F40 258D0001 */  addiu      $t5, $t4, 0x1
    /* 61B44 80060F44 AC4D0000 */  sw         $t5, 0x0($v0)
    /* 61B48 80060F48 A1A00000 */  sb         $zero, 0x0($t5)
    /* 61B4C 80060F4C 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 61B50 80060F50 25F80001 */  addiu      $t8, $t7, 0x1
    /* 61B54 80060F54 AC580000 */  sw         $t8, 0x0($v0)
    /* 61B58 80060F58 03E00008 */  jr         $ra
    /* 61B5C 80060F5C 00000000 */   nop
endlabel diPrintfSetBackground

/* Control code 0x87: two shifts for the size of the letters. */
glabel diPrintfSetLetterSize
    /* 61B60 80060F60 AFA40000 */  sw         $a0, 0x0($sp)
    /* 61B64 80060F64 308E00FF */  andi       $t6, $a0, 0xFF
    /* 61B68 80060F68 AFA50004 */  sw         $a1, 0x4($sp)
    /* 61B6C 80060F6C 30AF00FF */  andi       $t7, $a1, 0xFF
    /* 61B70 80060F70 3C028009 */  lui        $v0, %hi(D_800930E8)
    /* 61B74 80060F74 244230E8 */  addiu      $v0, $v0, %lo(D_800930E8)
    /* 61B78 80060F78 01E02825 */  or         $a1, $t7, $zero
    /* 61B7C 80060F7C 01C02025 */  or         $a0, $t6, $zero
    /* 61B80 80060F80 8C590000 */  lw         $t9, 0x0($v0)
    /* 61B84 80060F84 24180087 */  addiu      $t8, $zero, 0x87
    /* 61B88 80060F88 A3380000 */  sb         $t8, 0x0($t9)
    /* 61B8C 80060F8C 8C480000 */  lw         $t0, 0x0($v0)
    /* 61B90 80060F90 25090001 */  addiu      $t1, $t0, 0x1
    /* 61B94 80060F94 AC490000 */  sw         $t1, 0x0($v0)
    /* 61B98 80060F98 A1240000 */  sb         $a0, 0x0($t1)
    /* 61B9C 80060F9C 8C4B0000 */  lw         $t3, 0x0($v0)
    /* 61BA0 80060FA0 256C0001 */  addiu      $t4, $t3, 0x1
    /* 61BA4 80060FA4 AC4C0000 */  sw         $t4, 0x0($v0)
    /* 61BA8 80060FA8 A1850000 */  sb         $a1, 0x0($t4)
    /* 61BAC 80060FAC 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 61BB0 80060FB0 25CF0001 */  addiu      $t7, $t6, 0x1
    /* 61BB4 80060FB4 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 61BB8 80060FB8 A1E00000 */  sb         $zero, 0x0($t7)
    /* 61BBC 80060FBC 8C590000 */  lw         $t9, 0x0($v0)
    /* 61BC0 80060FC0 27280001 */  addiu      $t0, $t9, 0x1
    /* 61BC4 80060FC4 AC480000 */  sw         $t0, 0x0($v0)
    /* 61BC8 80060FC8 03E00008 */  jr         $ra
    /* 61BCC 80060FCC 00000000 */   nop
endlabel diPrintfSetLetterSize

/* DKR 75%. */
glabel diPrintfSetPosition
    /* 61BD0 80060FD0 AFA40000 */  sw         $a0, 0x0($sp)
    /* 61BD4 80060FD4 308EFFFF */  andi       $t6, $a0, 0xFFFF
    /* 61BD8 80060FD8 AFA50004 */  sw         $a1, 0x4($sp)
    /* 61BDC 80060FDC 30AFFFFF */  andi       $t7, $a1, 0xFFFF
    /* 61BE0 80060FE0 3C068009 */  lui        $a2, %hi(D_800930E8)
    /* 61BE4 80060FE4 24C630E8 */  addiu      $a2, $a2, %lo(D_800930E8)
    /* 61BE8 80060FE8 01E02825 */  or         $a1, $t7, $zero
    /* 61BEC 80060FEC 01C02025 */  or         $a0, $t6, $zero
    /* 61BF0 80060FF0 8CD90000 */  lw         $t9, 0x0($a2)
    /* 61BF4 80060FF4 24180082 */  addiu      $t8, $zero, 0x82
    /* 61BF8 80060FF8 00047A03 */  sra        $t7, $a0, 8
    /* 61BFC 80060FFC A3380000 */  sb         $t8, 0x0($t9)
    /* 61C00 80061000 8CC80000 */  lw         $t0, 0x0($a2)
    /* 61C04 80061004 00057203 */  sra        $t6, $a1, 8
    /* 61C08 80061008 25090001 */  addiu      $t1, $t0, 0x1
    /* 61C0C 8006100C ACC90000 */  sw         $t1, 0x0($a2)
    /* 61C10 80061010 A1240000 */  sb         $a0, 0x0($t1)
    /* 61C14 80061014 8CCC0000 */  lw         $t4, 0x0($a2)
    /* 61C18 80061018 258D0001 */  addiu      $t5, $t4, 0x1
    /* 61C1C 8006101C ACCD0000 */  sw         $t5, 0x0($a2)
    /* 61C20 80061020 A1AF0000 */  sb         $t7, 0x0($t5)
    /* 61C24 80061024 8CD90000 */  lw         $t9, 0x0($a2)
    /* 61C28 80061028 27280001 */  addiu      $t0, $t9, 0x1
    /* 61C2C 8006102C ACC80000 */  sw         $t0, 0x0($a2)
    /* 61C30 80061030 A1050000 */  sb         $a1, 0x0($t0)
    /* 61C34 80061034 8CCB0000 */  lw         $t3, 0x0($a2)
    /* 61C38 80061038 256C0001 */  addiu      $t4, $t3, 0x1
    /* 61C3C 8006103C ACCC0000 */  sw         $t4, 0x0($a2)
    /* 61C40 80061040 A18E0000 */  sb         $t6, 0x0($t4)
    /* 61C44 80061044 8CD80000 */  lw         $t8, 0x0($a2)
    /* 61C48 80061048 27190001 */  addiu      $t9, $t8, 0x1
    /* 61C4C 8006104C ACD90000 */  sw         $t9, 0x0($a2)
    /* 61C50 80061050 A3200000 */  sb         $zero, 0x0($t9)
    /* 61C54 80061054 8CC90000 */  lw         $t1, 0x0($a2)
    /* 61C58 80061058 252A0001 */  addiu      $t2, $t1, 0x1
    /* 61C5C 8006105C ACCA0000 */  sw         $t2, 0x0($a2)
    /* 61C60 80061060 03E00008 */  jr         $ra
    /* 61C64 80061064 00000000 */   nop
endlabel diPrintfSetPosition

/* writes control code 0x86, the width diPrintfDrawText uses for tabs */
glabel diPrintfSetTabWidth
    /* 61C68 80061068 AFA40000 */  sw         $a0, 0x0($sp)
    /* 61C6C 8006106C 308EFFFF */  andi       $t6, $a0, 0xFFFF
    /* 61C70 80061070 3C038009 */  lui        $v1, %hi(D_800930E8)
    /* 61C74 80061074 246330E8 */  addiu      $v1, $v1, %lo(D_800930E8)
    /* 61C78 80061078 01C02025 */  or         $a0, $t6, $zero
    /* 61C7C 8006107C 8C780000 */  lw         $t8, 0x0($v1)
    /* 61C80 80061080 240F0086 */  addiu      $t7, $zero, 0x86
    /* 61C84 80061084 00047203 */  sra        $t6, $a0, 8
    /* 61C88 80061088 A30F0000 */  sb         $t7, 0x0($t8)
    /* 61C8C 8006108C 8C790000 */  lw         $t9, 0x0($v1)
    /* 61C90 80061090 27280001 */  addiu      $t0, $t9, 0x1
    /* 61C94 80061094 AC680000 */  sw         $t0, 0x0($v1)
    /* 61C98 80061098 A1040000 */  sb         $a0, 0x0($t0)
    /* 61C9C 8006109C 8C6B0000 */  lw         $t3, 0x0($v1)
    /* 61CA0 800610A0 256C0001 */  addiu      $t4, $t3, 0x1
    /* 61CA4 800610A4 AC6C0000 */  sw         $t4, 0x0($v1)
    /* 61CA8 800610A8 A18E0000 */  sb         $t6, 0x0($t4)
    /* 61CAC 800610AC 8C780000 */  lw         $t8, 0x0($v1)
    /* 61CB0 800610B0 27190001 */  addiu      $t9, $t8, 0x1
    /* 61CB4 800610B4 AC790000 */  sw         $t9, 0x0($v1)
    /* 61CB8 800610B8 A3200000 */  sb         $zero, 0x0($t9)
    /* 61CBC 800610BC 8C690000 */  lw         $t1, 0x0($v1)
    /* 61CC0 800610C0 252A0001 */  addiu      $t2, $t1, 0x1
    /* 61CC4 800610C4 AC6A0000 */  sw         $t2, 0x0($v1)
    /* 61CC8 800610C8 03E00008 */  jr         $ra
    /* 61CCC 800610CC 00000000 */   nop
endlabel diPrintfSetTabWidth

/* DKR 81%. */
glabel diPrintfTextWidth
    /* 61CD0 800610D0 27BDFEC8 */  addiu      $sp, $sp, -0x138
    /* 61CD4 800610D4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 61CD8 800610D8 AFA40138 */  sw         $a0, 0x138($sp)
    /* 61CDC 800610DC AFA5013C */  sw         $a1, 0x13C($sp)
    /* 61CE0 800610E0 AFA60140 */  sw         $a2, 0x140($sp)
    /* 61CE4 800610E4 AFA70144 */  sw         $a3, 0x144($sp)
    /* 61CE8 800610E8 24040001 */  addiu      $a0, $zero, 0x1
    /* 61CEC 800610EC 0C017DB3 */  jal        vsprintfSetFixedWidth
    /* 61CF0 800610F0 AFA0012C */   sw        $zero, 0x12C($sp)
    /* 61CF4 800610F4 27A4002C */  addiu      $a0, $sp, 0x2C
    /* 61CF8 800610F8 8FA50138 */  lw         $a1, 0x138($sp)
    /* 61CFC 800610FC 0C017DC3 */  jal        vsprintf
    /* 61D00 80061100 27A6013C */   addiu     $a2, $sp, 0x13C
    /* 61D04 80061104 0C017DB3 */  jal        vsprintfSetFixedWidth
    /* 61D08 80061108 00002025 */   or        $a0, $zero, $zero
    /* 61D0C 8006110C 93AF002C */  lbu        $t7, 0x2C($sp)
    /* 61D10 80061110 27AE002C */  addiu      $t6, $sp, 0x2C
    /* 61D14 80061114 8FA7012C */  lw         $a3, 0x12C($sp)
    /* 61D18 80061118 11E00038 */  beqz       $t7, .L800611FC
    /* 61D1C 8006111C 01C01825 */   or        $v1, $t6, $zero
    /* 61D20 80061120 91C50000 */  lbu        $a1, 0x0($t6)
    /* 61D24 80061124 3C0A8009 */  lui        $t2, %hi(D_800930EC)
    /* 61D28 80061128 3C06800C */  lui        $a2, %hi(D_800BEAFC)
    /* 61D2C 8006112C 24C6EAFC */  addiu      $a2, $a2, %lo(D_800BEAFC)
    /* 61D30 80061130 254A30EC */  addiu      $t2, $t2, %lo(D_800930EC)
    /* 61D34 80061134 240C0002 */  addiu      $t4, $zero, 0x2
    /* 61D38 80061138 240B0001 */  addiu      $t3, $zero, 0x1
    /* 61D3C 8006113C 24090020 */  addiu      $t1, $zero, 0x20
    /* 61D40 80061140 2408000A */  addiu      $t0, $zero, 0xA
    /* 61D44 80061144 00A01025 */  or         $v0, $a1, $zero
  .L80061148:
    /* 61D48 80061148 50480029 */  beql       $v0, $t0, .L800611F0
    /* 61D4C 8006114C 90650001 */   lbu       $a1, 0x1($v1)
    /* 61D50 80061150 14490003 */  bne        $v0, $t1, .L80061160
    /* 61D54 80061154 28410040 */   slti      $at, $v0, 0x40
    /* 61D58 80061158 10000024 */  b          .L800611EC
    /* 61D5C 8006115C 24E70006 */   addiu     $a3, $a3, 0x6
  .L80061160:
    /* 61D60 80061160 50200008 */  beql       $at, $zero, .L80061184
    /* 61D64 80061164 28410060 */   slti      $at, $v0, 0x60
    /* 61D68 80061168 ACC00000 */  sw         $zero, 0x0($a2)
    /* 61D6C 8006116C 90780000 */  lbu        $t8, 0x0($v1)
    /* 61D70 80061170 2719FFDF */  addiu      $t9, $t8, -0x21
    /* 61D74 80061174 A0790000 */  sb         $t9, 0x0($v1)
    /* 61D78 80061178 10000012 */  b          .L800611C4
    /* 61D7C 8006117C 332500FF */   andi      $a1, $t9, 0xFF
    /* 61D80 80061180 28410060 */  slti       $at, $v0, 0x60
  .L80061184:
    /* 61D84 80061184 50200008 */  beql       $at, $zero, .L800611A8
    /* 61D88 80061188 28410080 */   slti      $at, $v0, 0x80
    /* 61D8C 8006118C ACCB0000 */  sw         $t3, 0x0($a2)
    /* 61D90 80061190 906D0000 */  lbu        $t5, 0x0($v1)
    /* 61D94 80061194 25AFFFC0 */  addiu      $t7, $t5, -0x40
    /* 61D98 80061198 A06F0000 */  sb         $t7, 0x0($v1)
    /* 61D9C 8006119C 10000009 */  b          .L800611C4
    /* 61DA0 800611A0 31E500FF */   andi      $a1, $t7, 0xFF
    /* 61DA4 800611A4 28410080 */  slti       $at, $v0, 0x80
  .L800611A8:
    /* 61DA8 800611A8 50200007 */  beql       $at, $zero, .L800611C8
    /* 61DAC 800611AC 8CD90000 */   lw        $t9, 0x0($a2)
    /* 61DB0 800611B0 ACCC0000 */  sw         $t4, 0x0($a2)
    /* 61DB4 800611B4 906E0000 */  lbu        $t6, 0x0($v1)
    /* 61DB8 800611B8 25D8FFA0 */  addiu      $t8, $t6, -0x60
    /* 61DBC 800611BC A0780000 */  sb         $t8, 0x0($v1)
    /* 61DC0 800611C0 330500FF */  andi       $a1, $t8, 0xFF
  .L800611C4:
    /* 61DC4 800611C4 8CD90000 */  lw         $t9, 0x0($a2)
  .L800611C8:
    /* 61DC8 800611C8 00057040 */  sll        $t6, $a1, 1
    /* 61DCC 800611CC 00196980 */  sll        $t5, $t9, 6
    /* 61DD0 800611D0 014D7821 */  addu       $t7, $t2, $t5
    /* 61DD4 800611D4 01EE1021 */  addu       $v0, $t7, $t6
    /* 61DD8 800611D8 90580001 */  lbu        $t8, 0x1($v0)
    /* 61DDC 800611DC 90440000 */  lbu        $a0, 0x0($v0)
    /* 61DE0 800611E0 00F8C821 */  addu       $t9, $a3, $t8
    /* 61DE4 800611E4 03243823 */  subu       $a3, $t9, $a0
    /* 61DE8 800611E8 24E70001 */  addiu      $a3, $a3, 0x1
  .L800611EC:
    /* 61DEC 800611EC 90650001 */  lbu        $a1, 0x1($v1)
  .L800611F0:
    /* 61DF0 800611F0 24630001 */  addiu      $v1, $v1, 0x1
    /* 61DF4 800611F4 14A0FFD4 */  bnez       $a1, .L80061148
    /* 61DF8 800611F8 00A01025 */   or        $v0, $a1, $zero
  .L800611FC:
    /* 61DFC 800611FC 00E01025 */  or         $v0, $a3, $zero
    /* 61E00 80061200 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 61E04 80061204 27BD0138 */  addiu      $sp, $sp, 0x138
    /* 61E08 80061208 03E00008 */  jr         $ra
    /* 61E0C 8006120C 00000000 */   nop
endlabel diPrintfTextWidth

/* Goes through one collected text and its control codes. */
glabel diPrintfDrawText
    /* 61E10 80061210 27BDFFB0 */  addiu      $sp, $sp, -0x50
    /* 61E14 80061214 AFB3002C */  sw         $s3, 0x2C($sp)
    /* 61E18 80061218 AFB00020 */  sw         $s0, 0x20($sp)
    /* 61E1C 8006121C 00A08025 */  or         $s0, $a1, $zero
    /* 61E20 80061220 00809825 */  or         $s3, $a0, $zero
    /* 61E24 80061224 AFBF0044 */  sw         $ra, 0x44($sp)
    /* 61E28 80061228 AFBE0040 */  sw         $fp, 0x40($sp)
    /* 61E2C 8006122C AFB7003C */  sw         $s7, 0x3C($sp)
    /* 61E30 80061230 AFB60038 */  sw         $s6, 0x38($sp)
    /* 61E34 80061234 AFB50034 */  sw         $s5, 0x34($sp)
    /* 61E38 80061238 AFB40030 */  sw         $s4, 0x30($sp)
    /* 61E3C 8006123C AFB20028 */  sw         $s2, 0x28($sp)
    /* 61E40 80061240 AFB10024 */  sw         $s1, 0x24($sp)
    /* 61E44 80061244 AFB0004C */  sw         $s0, 0x4C($sp)
    /* 61E48 80061248 92110000 */  lbu        $s1, 0x0($s0)
    /* 61E4C 8006124C 3C1E800C */  lui        $fp, %hi(D_800BEAE8)
    /* 61E50 80061250 27DEEAE8 */  addiu      $fp, $fp, %lo(D_800BEAE8)
    /* 61E54 80061254 1220011C */  beqz       $s1, .L800616C8
    /* 61E58 80061258 26100001 */   addiu     $s0, $s0, 0x1
    /* 61E5C 8006125C 3C17800C */  lui        $s7, %hi(D_800BEAE0 + 0x2)
    /* 61E60 80061260 3C16800C */  lui        $s6, %hi(D_800BEAE0)
    /* 61E64 80061264 3C14800C */  lui        $s4, %hi(D_800BEADE)
    /* 61E68 80061268 3C12800C */  lui        $s2, %hi(D_800BEADC)
    /* 61E6C 8006126C 2652EADC */  addiu      $s2, $s2, %lo(D_800BEADC)
    /* 61E70 80061270 2694EADE */  addiu      $s4, $s4, %lo(D_800BEADE)
    /* 61E74 80061274 26D6EAE0 */  addiu      $s6, $s6, %lo(D_800BEAE0)
    /* 61E78 80061278 26F7EAE2 */  addiu      $s7, $s7, %lo(D_800BEAE0 + 0x2)
    /* 61E7C 8006127C 2A21000B */  slti       $at, $s1, 0xB
  .L80061280:
    /* 61E80 80061280 14200012 */  bnez       $at, .L800612CC
    /* 61E84 80061284 0000A825 */   or        $s5, $zero, $zero
    /* 61E88 80061288 2A210021 */  slti       $at, $s1, 0x21
    /* 61E8C 8006128C 5420000B */  bnel       $at, $zero, .L800612BC
    /* 61E90 80061290 24010020 */   addiu     $at, $zero, 0x20
    /* 61E94 80061294 262EFF7F */  addiu      $t6, $s1, -0x81
    /* 61E98 80061298 2DC10007 */  sltiu      $at, $t6, 0x7
    /* 61E9C 8006129C 102000E0 */  beqz       $at, .L80061620
    /* 61EA0 800612A0 000E7080 */   sll       $t6, $t6, 2
    /* 61EA4 800612A4 3C01800A */  lui        $at, %hi(jtbl_8009B048)
    /* 61EA8 800612A8 002E0821 */  addu       $at, $at, $t6
    /* 61EAC 800612AC 8C2EB048 */  lw         $t6, %lo(jtbl_8009B048)($at)
    /* 61EB0 800612B0 01C00008 */  jr         $t6
    /* 61EB4 800612B4 00000000 */   nop
    /* 61EB8 800612B8 24010020 */  addiu      $at, $zero, 0x20
  .L800612BC:
    /* 61EBC 800612BC 122100A2 */  beq        $s1, $at, .L80061548
    /* 61EC0 800612C0 00000000 */   nop
    /* 61EC4 800612C4 100000D7 */  b          .L80061624
    /* 61EC8 800612C8 02602025 */   or        $a0, $s3, $zero
  .L800612CC:
    /* 61ECC 800612CC 24010009 */  addiu      $at, $zero, 0x9
    /* 61ED0 800612D0 122100BC */  beq        $s1, $at, .L800615C4
    /* 61ED4 800612D4 3C028009 */   lui       $v0, %hi(D_800930E4)
    /* 61ED8 800612D8 2401000A */  addiu      $at, $zero, 0xA
    /* 61EDC 800612DC 522100A3 */  beql       $s1, $at, .L8006156C
    /* 61EE0 800612E0 8FD80000 */   lw        $t8, 0x0($fp)
    /* 61EE4 800612E4 100000CF */  b          .L80061624
    /* 61EE8 800612E8 02602025 */   or        $a0, $s3, $zero
  jlabel .L800612EC
    /* 61EEC 800612EC 3C05800C */  lui        $a1, %hi(D_800BEB00)
    /* 61EF0 800612F0 94A5EB00 */  lhu        $a1, %lo(D_800BEB00)($a1)
    /* 61EF4 800612F4 3C01800C */  lui        $at, %hi(D_800BEAE4)
    /* 61EF8 800612F8 AC20EAE4 */  sw         $zero, %lo(D_800BEAE4)($at)
    /* 61EFC 800612FC 96440000 */  lhu        $a0, 0x0($s2)
    /* 61F00 80061300 00001825 */  or         $v1, $zero, $zero
    /* 61F04 80061304 100000D0 */  b          .L80061648
    /* 61F08 80061308 24A5FFF0 */   addiu     $a1, $a1, -0x10
  jlabel .L8006130C
    /* 61F0C 8006130C 3C05800C */  lui        $a1, %hi(D_800BEB00)
    /* 61F10 80061310 94A5EB00 */  lhu        $a1, %lo(D_800BEB00)($a1)
    /* 61F14 80061314 240F0001 */  addiu      $t7, $zero, 0x1
    /* 61F18 80061318 3C01800C */  lui        $at, %hi(D_800BEAE4)
    /* 61F1C 8006131C AC2FEAE4 */  sw         $t7, %lo(D_800BEAE4)($at)
    /* 61F20 80061320 96440000 */  lhu        $a0, 0x0($s2)
    /* 61F24 80061324 24030001 */  addiu      $v1, $zero, 0x1
    /* 61F28 80061328 100000C7 */  b          .L80061648
    /* 61F2C 8006132C 24A5FFF0 */   addiu     $a1, $a1, -0x10
  jlabel .L80061330
    /* 61F30 80061330 8FD80000 */  lw         $t8, 0x0($fp)
    /* 61F34 80061334 92050000 */  lbu        $a1, 0x0($s0)
    /* 61F38 80061338 92060001 */  lbu        $a2, 0x1($s0)
    /* 61F3C 8006133C 92070002 */  lbu        $a3, 0x2($s0)
    /* 61F40 80061340 92020003 */  lbu        $v0, 0x3($s0)
    /* 61F44 80061344 13000004 */  beqz       $t8, .L80061358
    /* 61F48 80061348 26100004 */   addiu     $s0, $s0, 0x4
    /* 61F4C 8006134C 02602025 */  or         $a0, $s3, $zero
    /* 61F50 80061350 0C010520 */  jal        dlSetEnvColour
    /* 61F54 80061354 AFA20010 */   sw        $v0, 0x10($sp)
  .L80061358:
    /* 61F58 80061358 3C05800C */  lui        $a1, %hi(D_800BEB00)
    /* 61F5C 8006135C 94A5EB00 */  lhu        $a1, %lo(D_800BEB00)($a1)
    /* 61F60 80061360 3C03800C */  lui        $v1, %hi(D_800BEAE4)
    /* 61F64 80061364 8C63EAE4 */  lw         $v1, %lo(D_800BEAE4)($v1)
    /* 61F68 80061368 96440000 */  lhu        $a0, 0x0($s2)
    /* 61F6C 8006136C 100000B6 */  b          .L80061648
    /* 61F70 80061370 24A5FFF0 */   addiu     $a1, $a1, -0x10
  jlabel .L80061374
    /* 61F74 80061374 92190000 */  lbu        $t9, 0x0($s0)
    /* 61F78 80061378 3C028009 */  lui        $v0, %hi(D_800931B4)
    /* 61F7C 8006137C 244231B4 */  addiu      $v0, $v0, %lo(D_800931B4)
    /* 61F80 80061380 A0590000 */  sb         $t9, 0x0($v0)
    /* 61F84 80061384 92080001 */  lbu        $t0, 0x1($s0)
    /* 61F88 80061388 3C038009 */  lui        $v1, %hi(D_800931B8)
    /* 61F8C 8006138C 246331B8 */  addiu      $v1, $v1, %lo(D_800931B8)
    /* 61F90 80061390 332900FF */  andi       $t1, $t9, 0xFF
    /* 61F94 80061394 26100002 */  addiu      $s0, $s0, 0x2
    /* 61F98 80061398 15200004 */  bnez       $t1, .L800613AC
    /* 61F9C 8006139C A0680000 */   sb        $t0, 0x0($v1)
    /* 61FA0 800613A0 310A00FF */  andi       $t2, $t0, 0xFF
    /* 61FA4 800613A4 1140000C */  beqz       $t2, .L800613D8
    /* 61FA8 800613A8 3C0DEF00 */   lui       $t5, (0xEF002C00 >> 16)
  .L800613AC:
    /* 61FAC 800613AC 8E620000 */  lw         $v0, 0x0($s3)
    /* 61FB0 800613B0 3C0BEF00 */  lui        $t3, (0xEF000C01 >> 16)
    /* 61FB4 800613B4 3C0C0050 */  lui        $t4, (0x504240 >> 16)
    /* 61FB8 800613B8 358C4240 */  ori        $t4, $t4, (0x504240 & 0xFFFF)
    /* 61FBC 800613BC 356B0C01 */  ori        $t3, $t3, (0xEF000C01 & 0xFFFF)
    /* 61FC0 800613C0 AC4B0000 */  sw         $t3, 0x0($v0)
    /* 61FC4 800613C4 AC4C0004 */  sw         $t4, 0x4($v0)
    /* 61FC8 800613C8 0C010446 */  jal        dlSetOtherMode
    /* 61FCC 800613CC 02602025 */   or        $a0, $s3, $zero
    /* 61FD0 800613D0 10000009 */  b          .L800613F8
    /* 61FD4 800613D4 00000000 */   nop
  .L800613D8:
    /* 61FD8 800613D8 8E620000 */  lw         $v0, 0x0($s3)
    /* 61FDC 800613DC 3C0E0050 */  lui        $t6, (0x504240 >> 16)
    /* 61FE0 800613E0 35CE4240 */  ori        $t6, $t6, (0x504240 & 0xFFFF)
    /* 61FE4 800613E4 35AD2C00 */  ori        $t5, $t5, (0xEF002C00 & 0xFFFF)
    /* 61FE8 800613E8 AC4D0000 */  sw         $t5, 0x0($v0)
    /* 61FEC 800613EC AC4E0004 */  sw         $t6, 0x4($v0)
    /* 61FF0 800613F0 0C010446 */  jal        dlSetOtherMode
    /* 61FF4 800613F4 02602025 */   or        $a0, $s3, $zero
  .L800613F8:
    /* 61FF8 800613F8 3C05800C */  lui        $a1, %hi(D_800BEB00)
    /* 61FFC 800613FC 94A5EB00 */  lhu        $a1, %lo(D_800BEB00)($a1)
    /* 62000 80061400 3C03800C */  lui        $v1, %hi(D_800BEAE4)
    /* 62004 80061404 8C63EAE4 */  lw         $v1, %lo(D_800BEAE4)($v1)
    /* 62008 80061408 96440000 */  lhu        $a0, 0x0($s2)
    /* 6200C 8006140C 1000008E */  b          .L80061648
    /* 62010 80061410 24A5FFF0 */   addiu     $a1, $a1, -0x10
  jlabel .L80061414
    /* 62014 80061414 8FCF0000 */  lw         $t7, 0x0($fp)
    /* 62018 80061418 92050000 */  lbu        $a1, 0x0($s0)
    /* 6201C 8006141C 92060001 */  lbu        $a2, 0x1($s0)
    /* 62020 80061420 92070002 */  lbu        $a3, 0x2($s0)
    /* 62024 80061424 92020003 */  lbu        $v0, 0x3($s0)
    /* 62028 80061428 15E0000C */  bnez       $t7, .L8006145C
    /* 6202C 8006142C 26100004 */   addiu     $s0, $s0, 0x4
    /* 62030 80061430 3C01800C */  lui        $at, %hi(D_800BEB04)
    /* 62034 80061434 A025EB04 */  sb         $a1, %lo(D_800BEB04)($at)
    /* 62038 80061438 3C01800C */  lui        $at, %hi(D_800BEB05)
    /* 6203C 8006143C A026EB05 */  sb         $a2, %lo(D_800BEB05)($at)
    /* 62040 80061440 3C01800C */  lui        $at, %hi(D_800BEB06)
    /* 62044 80061444 A027EB06 */  sb         $a3, %lo(D_800BEB06)($at)
    /* 62048 80061448 3C01800C */  lui        $at, %hi(D_800BEB07)
    /* 6204C 8006144C A022EB07 */  sb         $v0, %lo(D_800BEB07)($at)
    /* 62050 80061450 02602025 */  or         $a0, $s3, $zero
    /* 62054 80061454 0C0104CA */  jal        dlSetPrimColour
    /* 62058 80061458 AFA20010 */   sw        $v0, 0x10($sp)
  .L8006145C:
    /* 6205C 8006145C 3C05800C */  lui        $a1, %hi(D_800BEB00)
    /* 62060 80061460 94A5EB00 */  lhu        $a1, %lo(D_800BEB00)($a1)
    /* 62064 80061464 3C03800C */  lui        $v1, %hi(D_800BEAE4)
    /* 62068 80061468 8C63EAE4 */  lw         $v1, %lo(D_800BEAE4)($v1)
    /* 6206C 8006146C 96440000 */  lhu        $a0, 0x0($s2)
    /* 62070 80061470 10000075 */  b          .L80061648
    /* 62074 80061474 24A5FFF0 */   addiu     $a1, $a1, -0x10
  jlabel .L80061478
    /* 62078 80061478 8FD80000 */  lw         $t8, 0x0($fp)
    /* 6207C 8006147C 02602025 */  or         $a0, $s3, $zero
    /* 62080 80061480 57000009 */  bnel       $t8, $zero, .L800614A8
    /* 62084 80061484 92090000 */   lbu       $t1, 0x0($s0)
    /* 62088 80061488 96990000 */  lhu        $t9, 0x0($s4)
    /* 6208C 8006148C 96C50000 */  lhu        $a1, 0x0($s6)
    /* 62090 80061490 96E60000 */  lhu        $a2, 0x0($s7)
    /* 62094 80061494 2728000A */  addiu      $t0, $t9, 0xA
    /* 62098 80061498 AFA80010 */  sw         $t0, 0x10($sp)
    /* 6209C 8006149C 0C0185C0 */  jal        diPrintfDrawBackground
    /* 620A0 800614A0 96470000 */   lhu       $a3, 0x0($s2)
    /* 620A4 800614A4 92090000 */  lbu        $t1, 0x0($s0)
  .L800614A8:
    /* 620A8 800614A8 3C05800C */  lui        $a1, %hi(D_800BEB00)
    /* 620AC 800614AC 3C03800C */  lui        $v1, %hi(D_800BEAE4)
    /* 620B0 800614B0 A6490000 */  sh         $t1, 0x0($s2)
    /* 620B4 800614B4 920B0001 */  lbu        $t3, 0x1($s0)
    /* 620B8 800614B8 312AFFFF */  andi       $t2, $t1, 0xFFFF
    /* 620BC 800614BC 26100004 */  addiu      $s0, $s0, 0x4
    /* 620C0 800614C0 000B6200 */  sll        $t4, $t3, 8
    /* 620C4 800614C4 014C6825 */  or         $t5, $t2, $t4
    /* 620C8 800614C8 A64D0000 */  sh         $t5, 0x0($s2)
    /* 620CC 800614CC 920EFFFE */  lbu        $t6, -0x2($s0)
    /* 620D0 800614D0 31A4FFFF */  andi       $a0, $t5, 0xFFFF
    /* 620D4 800614D4 A68E0000 */  sh         $t6, 0x0($s4)
    /* 620D8 800614D8 9218FFFF */  lbu        $t8, -0x1($s0)
    /* 620DC 800614DC 31CFFFFF */  andi       $t7, $t6, 0xFFFF
    /* 620E0 800614E0 A6C40000 */  sh         $a0, 0x0($s6)
    /* 620E4 800614E4 0018CA00 */  sll        $t9, $t8, 8
    /* 620E8 800614E8 01F94025 */  or         $t0, $t7, $t9
    /* 620EC 800614EC A6880000 */  sh         $t0, 0x0($s4)
    /* 620F0 800614F0 A6E80000 */  sh         $t0, 0x0($s7)
    /* 620F4 800614F4 94A5EB00 */  lhu        $a1, %lo(D_800BEB00)($a1)
    /* 620F8 800614F8 8C63EAE4 */  lw         $v1, %lo(D_800BEAE4)($v1)
    /* 620FC 800614FC 10000052 */  b          .L80061648
    /* 62100 80061500 24A5FFF0 */   addiu     $a1, $a1, -0x10
  jlabel .L80061504
    /* 62104 80061504 920B0000 */  lbu        $t3, 0x0($s0)
    /* 62108 80061508 3C028009 */  lui        $v0, %hi(D_800930E4)
    /* 6210C 8006150C 244230E4 */  addiu      $v0, $v0, %lo(D_800930E4)
    /* 62110 80061510 A44B0000 */  sh         $t3, 0x0($v0)
    /* 62114 80061514 920C0001 */  lbu        $t4, 0x1($s0)
    /* 62118 80061518 316AFFFF */  andi       $t2, $t3, 0xFFFF
    /* 6211C 8006151C 3C05800C */  lui        $a1, %hi(D_800BEB00)
    /* 62120 80061520 000C6A00 */  sll        $t5, $t4, 8
    /* 62124 80061524 014D7025 */  or         $t6, $t2, $t5
    /* 62128 80061528 A44E0000 */  sh         $t6, 0x0($v0)
    /* 6212C 8006152C 94A5EB00 */  lhu        $a1, %lo(D_800BEB00)($a1)
    /* 62130 80061530 3C03800C */  lui        $v1, %hi(D_800BEAE4)
    /* 62134 80061534 26100002 */  addiu      $s0, $s0, 0x2
    /* 62138 80061538 8C63EAE4 */  lw         $v1, %lo(D_800BEAE4)($v1)
    /* 6213C 8006153C 96440000 */  lhu        $a0, 0x0($s2)
    /* 62140 80061540 10000041 */  b          .L80061648
    /* 62144 80061544 24A5FFF0 */   addiu     $a1, $a1, -0x10
  .L80061548:
    /* 62148 80061548 3C05800C */  lui        $a1, %hi(D_800BEB00)
    /* 6214C 8006154C 94A5EB00 */  lhu        $a1, %lo(D_800BEB00)($a1)
    /* 62150 80061550 3C03800C */  lui        $v1, %hi(D_800BEAE4)
    /* 62154 80061554 24150006 */  addiu      $s5, $zero, 0x6
    /* 62158 80061558 8C63EAE4 */  lw         $v1, %lo(D_800BEAE4)($v1)
    /* 6215C 8006155C 96440000 */  lhu        $a0, 0x0($s2)
    /* 62160 80061560 10000039 */  b          .L80061648
    /* 62164 80061564 24A5FFF0 */   addiu     $a1, $a1, -0x10
    /* 62168 80061568 8FD80000 */  lw         $t8, 0x0($fp)
  .L8006156C:
    /* 6216C 8006156C 02602025 */  or         $a0, $s3, $zero
    /* 62170 80061570 17000008 */  bnez       $t8, .L80061594
    /* 62174 80061574 00000000 */   nop
    /* 62178 80061578 968F0000 */  lhu        $t7, 0x0($s4)
    /* 6217C 8006157C 96C50000 */  lhu        $a1, 0x0($s6)
    /* 62180 80061580 96E60000 */  lhu        $a2, 0x0($s7)
    /* 62184 80061584 25F9000A */  addiu      $t9, $t7, 0xA
    /* 62188 80061588 AFB90010 */  sw         $t9, 0x10($sp)
    /* 6218C 8006158C 0C0185C0 */  jal        diPrintfDrawBackground
    /* 62190 80061590 96470000 */   lhu       $a3, 0x0($s2)
  .L80061594:
    /* 62194 80061594 0C0187C0 */  jal        diPrintfNewLine
    /* 62198 80061598 00000000 */   nop
    /* 6219C 8006159C 96440000 */  lhu        $a0, 0x0($s2)
    /* 621A0 800615A0 96880000 */  lhu        $t0, 0x0($s4)
    /* 621A4 800615A4 3C05800C */  lui        $a1, %hi(D_800BEB00)
    /* 621A8 800615A8 A6C40000 */  sh         $a0, 0x0($s6)
    /* 621AC 800615AC A6E80000 */  sh         $t0, 0x0($s7)
    /* 621B0 800615B0 94A5EB00 */  lhu        $a1, %lo(D_800BEB00)($a1)
    /* 621B4 800615B4 3C03800C */  lui        $v1, %hi(D_800BEAE4)
    /* 621B8 800615B8 8C63EAE4 */  lw         $v1, %lo(D_800BEAE4)($v1)
    /* 621BC 800615BC 10000022 */  b          .L80061648
    /* 621C0 800615C0 24A5FFF0 */   addiu     $a1, $a1, -0x10
  .L800615C4:
    /* 621C4 800615C4 96440000 */  lhu        $a0, 0x0($s2)
    /* 621C8 800615C8 944230E4 */  lhu        $v0, %lo(D_800930E4)($v0)
    /* 621CC 800615CC 3C05800C */  lui        $a1, %hi(D_800BEB00)
    /* 621D0 800615D0 94A5EB00 */  lhu        $a1, %lo(D_800BEB00)($a1)
    /* 621D4 800615D4 0082001A */  div        $zero, $a0, $v0
    /* 621D8 800615D8 00003010 */  mfhi       $a2
    /* 621DC 800615DC 3C03800C */  lui        $v1, %hi(D_800BEAE4)
    /* 621E0 800615E0 14400002 */  bnez       $v0, .L800615EC
    /* 621E4 800615E4 00000000 */   nop
    /* 621E8 800615E8 0007000D */  break      7
  .L800615EC:
    /* 621EC 800615EC 2401FFFF */  addiu      $at, $zero, -0x1
    /* 621F0 800615F0 14410004 */  bne        $v0, $at, .L80061604
    /* 621F4 800615F4 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 621F8 800615F8 14810002 */  bne        $a0, $at, .L80061604
    /* 621FC 800615FC 00000000 */   nop
    /* 62200 80061600 0006000D */  break      6
  .L80061604:
    /* 62204 80061604 8C63EAE4 */  lw         $v1, %lo(D_800BEAE4)($v1)
    /* 62208 80061608 14C00003 */  bnez       $a2, .L80061618
    /* 6220C 8006160C 24A5FFF0 */   addiu     $a1, $a1, -0x10
    /* 62210 80061610 1000000D */  b          .L80061648
    /* 62214 80061614 0040A825 */   or        $s5, $v0, $zero
  .L80061618:
    /* 62218 80061618 1000000B */  b          .L80061648
    /* 6221C 8006161C 0046A823 */   subu      $s5, $v0, $a2
  .L80061620:
    /* 62220 80061620 02602025 */  or         $a0, $s3, $zero
  .L80061624:
    /* 62224 80061624 0C01863D */  jal        diPrintfDrawChar
    /* 62228 80061628 02202825 */   or        $a1, $s1, $zero
    /* 6222C 8006162C 3C05800C */  lui        $a1, %hi(D_800BEB00)
    /* 62230 80061630 94A5EB00 */  lhu        $a1, %lo(D_800BEB00)($a1)
    /* 62234 80061634 3C03800C */  lui        $v1, %hi(D_800BEAE4)
    /* 62238 80061638 8C63EAE4 */  lw         $v1, %lo(D_800BEAE4)($v1)
    /* 6223C 8006163C 0040A825 */  or         $s5, $v0, $zero
    /* 62240 80061640 96440000 */  lhu        $a0, 0x0($s2)
    /* 62244 80061644 24A5FFF0 */  addiu      $a1, $a1, -0x10
  .L80061648:
    /* 62248 80061648 10600006 */  beqz       $v1, .L80061664
    /* 6224C 8006164C 2A210020 */   slti      $at, $s1, 0x20
    /* 62250 80061650 14200004 */  bnez       $at, .L80061664
    /* 62254 80061654 2A210080 */   slti      $at, $s1, 0x80
    /* 62258 80061658 50200003 */  beql       $at, $zero, .L80061668
    /* 6225C 8006165C 00954821 */   addu      $t1, $a0, $s5
    /* 62260 80061660 24150007 */  addiu      $s5, $zero, 0x7
  .L80061664:
    /* 62264 80061664 00954821 */  addu       $t1, $a0, $s5
  .L80061668:
    /* 62268 80061668 3127FFFF */  andi       $a3, $t1, 0xFFFF
    /* 6226C 8006166C 00A7082A */  slt        $at, $a1, $a3
    /* 62270 80061670 10200011 */  beqz       $at, .L800616B8
    /* 62274 80061674 A6490000 */   sh        $t1, 0x0($s2)
    /* 62278 80061678 8FCB0000 */  lw         $t3, 0x0($fp)
    /* 6227C 8006167C 02602025 */  or         $a0, $s3, $zero
    /* 62280 80061680 15600007 */  bnez       $t3, .L800616A0
    /* 62284 80061684 00000000 */   nop
    /* 62288 80061688 968C0000 */  lhu        $t4, 0x0($s4)
    /* 6228C 8006168C 96C50000 */  lhu        $a1, 0x0($s6)
    /* 62290 80061690 96E60000 */  lhu        $a2, 0x0($s7)
    /* 62294 80061694 258A000A */  addiu      $t2, $t4, 0xA
    /* 62298 80061698 0C0185C0 */  jal        diPrintfDrawBackground
    /* 6229C 8006169C AFAA0010 */   sw        $t2, 0x10($sp)
  .L800616A0:
    /* 622A0 800616A0 0C0187C0 */  jal        diPrintfNewLine
    /* 622A4 800616A4 00000000 */   nop
    /* 622A8 800616A8 964D0000 */  lhu        $t5, 0x0($s2)
    /* 622AC 800616AC 968E0000 */  lhu        $t6, 0x0($s4)
    /* 622B0 800616B0 A6CD0000 */  sh         $t5, 0x0($s6)
    /* 622B4 800616B4 A6EE0000 */  sh         $t6, 0x0($s7)
  .L800616B8:
    /* 622B8 800616B8 92110000 */  lbu        $s1, 0x0($s0)
    /* 622BC 800616BC 26100001 */  addiu      $s0, $s0, 0x1
    /* 622C0 800616C0 5620FEEF */  bnel       $s1, $zero, .L80061280
    /* 622C4 800616C4 2A21000B */   slti      $at, $s1, 0xB
  .L800616C8:
    /* 622C8 800616C8 8FB8004C */  lw         $t8, 0x4C($sp)
    /* 622CC 800616CC 8FB10024 */  lw         $s1, 0x24($sp)
    /* 622D0 800616D0 8FB20028 */  lw         $s2, 0x28($sp)
    /* 622D4 800616D4 02181023 */  subu       $v0, $s0, $t8
    /* 622D8 800616D8 8FBF0044 */  lw         $ra, 0x44($sp)
    /* 622DC 800616DC 8FB00020 */  lw         $s0, 0x20($sp)
    /* 622E0 800616E0 8FB3002C */  lw         $s3, 0x2C($sp)
    /* 622E4 800616E4 8FB40030 */  lw         $s4, 0x30($sp)
    /* 622E8 800616E8 8FB50034 */  lw         $s5, 0x34($sp)
    /* 622EC 800616EC 8FB60038 */  lw         $s6, 0x38($sp)
    /* 622F0 800616F0 8FB7003C */  lw         $s7, 0x3C($sp)
    /* 622F4 800616F4 8FBE0040 */  lw         $fp, 0x40($sp)
    /* 622F8 800616F8 03E00008 */  jr         $ra
    /* 622FC 800616FC 27BD0050 */   addiu     $sp, $sp, 0x50
endlabel diPrintfDrawText

/* Draws the box behind a text. */
glabel diPrintfDrawBackground
    /* 62300 80061700 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 62304 80061704 AFB30028 */  sw         $s3, 0x28($sp)
    /* 62308 80061708 AFB20024 */  sw         $s2, 0x24($sp)
    /* 6230C 8006170C AFB10020 */  sw         $s1, 0x20($sp)
    /* 62310 80061710 AFB0001C */  sw         $s0, 0x1C($sp)
    /* 62314 80061714 00A08025 */  or         $s0, $a1, $zero
    /* 62318 80061718 00808825 */  or         $s1, $a0, $zero
    /* 6231C 8006171C 00E09025 */  or         $s2, $a3, $zero
    /* 62320 80061720 00C09825 */  or         $s3, $a2, $zero
    /* 62324 80061724 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 62328 80061728 8FAF0040 */  lw         $t7, 0x40($sp)
    /* 6232C 8006172C 02127026 */  xor        $t6, $s0, $s2
    /* 62330 80061730 2DCE0001 */  sltiu      $t6, $t6, 0x1
    /* 62334 80061734 026FC026 */  xor        $t8, $s3, $t7
    /* 62338 80061738 2F180001 */  sltiu      $t8, $t8, 0x1
    /* 6233C 8006173C 01D8C825 */  or         $t9, $t6, $t8
    /* 62340 80061740 17200065 */  bnez       $t9, .L800618D8
    /* 62344 80061744 2E010002 */   sltiu     $at, $s0, 0x2
    /* 62348 80061748 14200002 */  bnez       $at, .L80061754
    /* 6234C 8006174C 26520002 */   addiu     $s2, $s2, 0x2
    /* 62350 80061750 2610FFFE */  addiu      $s0, $s0, -0x2
  .L80061754:
    /* 62354 80061754 3C088009 */  lui        $t0, %hi(D_800931AC)
    /* 62358 80061758 3C098009 */  lui        $t1, %hi(D_800931B4)
    /* 6235C 8006175C 3C0A8009 */  lui        $t2, %hi(D_800931B0)
    /* 62360 80061760 3C0B8009 */  lui        $t3, %hi(D_800931B8)
    /* 62364 80061764 912931B4 */  lbu        $t1, %lo(D_800931B4)($t1)
    /* 62368 80061768 910831AC */  lbu        $t0, %lo(D_800931AC)($t0)
    /* 6236C 8006176C 916B31B8 */  lbu        $t3, %lo(D_800931B8)($t3)
    /* 62370 80061770 914A31B0 */  lbu        $t2, %lo(D_800931B0)($t2)
    /* 62374 80061774 8FAC0040 */  lw         $t4, 0x40($sp)
    /* 62378 80061778 01091021 */  addu       $v0, $t0, $t1
    /* 6237C 8006177C 014B1821 */  addu       $v1, $t2, $t3
    /* 62380 80061780 006C6804 */  sllv       $t5, $t4, $v1
    /* 62384 80061784 00508004 */  sllv       $s0, $s0, $v0
    /* 62388 80061788 00529004 */  sllv       $s2, $s2, $v0
    /* 6238C 8006178C 00739804 */  sllv       $s3, $s3, $v1
    /* 62390 80061790 AFAD0040 */  sw         $t5, 0x40($sp)
    /* 62394 80061794 8E250000 */  lw         $a1, 0x0($s1)
    /* 62398 80061798 3C0FFCFF */  lui        $t7, (0xFCFFFFFF >> 16)
    /* 6239C 8006179C 3C0EFFFD */  lui        $t6, (0xFFFDF6FB >> 16)
    /* 623A0 800617A0 35CEF6FB */  ori        $t6, $t6, (0xFFFDF6FB & 0xFFFF)
    /* 623A4 800617A4 35EFFFFF */  ori        $t7, $t7, (0xFCFFFFFF & 0xFFFF)
    /* 623A8 800617A8 ACAF0000 */  sw         $t7, 0x0($a1)
    /* 623AC 800617AC ACAE0004 */  sw         $t6, 0x4($a1)
    /* 623B0 800617B0 0C010410 */  jal        dlSetCombine
    /* 623B4 800617B4 02202025 */   or        $a0, $s1, $zero
    /* 623B8 800617B8 3C188009 */  lui        $t8, %hi(D_800931B4)
    /* 623BC 800617BC 931831B4 */  lbu        $t8, %lo(D_800931B4)($t8)
    /* 623C0 800617C0 3C198009 */  lui        $t9, %hi(D_800931B8)
    /* 623C4 800617C4 02202025 */  or         $a0, $s1, $zero
    /* 623C8 800617C8 17000003 */  bnez       $t8, .L800617D8
    /* 623CC 800617CC 00002825 */   or        $a1, $zero, $zero
    /* 623D0 800617D0 933931B8 */  lbu        $t9, %lo(D_800931B8)($t9)
    /* 623D4 800617D4 1320002A */  beqz       $t9, .L80061880
  .L800617D8:
    /* 623D8 800617D8 240800FF */   addiu     $t0, $zero, 0xFF
    /* 623DC 800617DC AFA80010 */  sw         $t0, 0x10($sp)
    /* 623E0 800617E0 00003025 */  or         $a2, $zero, $zero
    /* 623E4 800617E4 0C0104CA */  jal        dlSetPrimColour
    /* 623E8 800617E8 00003825 */   or        $a3, $zero, $zero
    /* 623EC 800617EC 8E220000 */  lw         $v0, 0x0($s1)
    /* 623F0 800617F0 264A0004 */  addiu      $t2, $s2, 0x4
    /* 623F4 800617F4 314B03FF */  andi       $t3, $t2, 0x3FF
    /* 623F8 800617F8 24490008 */  addiu      $t1, $v0, 0x8
    /* 623FC 800617FC AE290000 */  sw         $t1, 0x0($s1)
    /* 62400 80061800 8FAF0040 */  lw         $t7, 0x40($sp)
    /* 62404 80061804 000B6380 */  sll        $t4, $t3, 14
    /* 62408 80061808 3C01F600 */  lui        $at, (0xF6000000 >> 16)
    /* 6240C 8006180C 01816825 */  or         $t5, $t4, $at
    /* 62410 80061810 25EE0004 */  addiu      $t6, $t7, 0x4
    /* 62414 80061814 31D803FF */  andi       $t8, $t6, 0x3FF
    /* 62418 80061818 266CFFFC */  addiu      $t4, $s3, -0x4
    /* 6241C 8006181C 2609FFFC */  addiu      $t1, $s0, -0x4
    /* 62420 80061820 312A03FF */  andi       $t2, $t1, 0x3FF
    /* 62424 80061824 318F03FF */  andi       $t7, $t4, 0x3FF
    /* 62428 80061828 0018C880 */  sll        $t9, $t8, 2
    /* 6242C 8006182C 000F7080 */  sll        $t6, $t7, 2
    /* 62430 80061830 000A5B80 */  sll        $t3, $t2, 14
    /* 62434 80061834 016EC025 */  or         $t8, $t3, $t6
    /* 62438 80061838 01B94025 */  or         $t0, $t5, $t9
    /* 6243C 8006183C AC480000 */  sw         $t0, 0x0($v0)
    /* 62440 80061840 AC580004 */  sw         $t8, 0x4($v0)
    /* 62444 80061844 3C198009 */  lui        $t9, %hi(D_80092A90)
    /* 62448 80061848 8F392A90 */  lw         $t9, %lo(D_80092A90)($t9)
    /* 6244C 8006184C 240D0001 */  addiu      $t5, $zero, 0x1
    /* 62450 80061850 3C08800C */  lui        $t0, %hi(D_800BEB07)
    /* 62454 80061854 A32D0028 */  sb         $t5, 0x28($t9)
    /* 62458 80061858 9108EB07 */  lbu        $t0, %lo(D_800BEB07)($t0)
    /* 6245C 8006185C 3C05800C */  lui        $a1, %hi(D_800BEB04)
    /* 62460 80061860 3C06800C */  lui        $a2, %hi(D_800BEB05)
    /* 62464 80061864 3C07800C */  lui        $a3, %hi(D_800BEB06)
    /* 62468 80061868 90E7EB06 */  lbu        $a3, %lo(D_800BEB06)($a3)
    /* 6246C 8006186C 90C6EB05 */  lbu        $a2, %lo(D_800BEB05)($a2)
    /* 62470 80061870 90A5EB04 */  lbu        $a1, %lo(D_800BEB04)($a1)
    /* 62474 80061874 02202025 */  or         $a0, $s1, $zero
    /* 62478 80061878 0C0104CA */  jal        dlSetPrimColour
    /* 6247C 8006187C AFA80010 */   sw        $t0, 0x10($sp)
  .L80061880:
    /* 62480 80061880 8E220000 */  lw         $v0, 0x0($s1)
    /* 62484 80061884 324A03FF */  andi       $t2, $s2, 0x3FF
    /* 62488 80061888 000A6380 */  sll        $t4, $t2, 14
    /* 6248C 8006188C 24490008 */  addiu      $t1, $v0, 0x8
    /* 62490 80061890 AE290000 */  sw         $t1, 0x0($s1)
    /* 62494 80061894 8FAB0040 */  lw         $t3, 0x40($sp)
    /* 62498 80061898 3C01F600 */  lui        $at, (0xF6000000 >> 16)
    /* 6249C 8006189C 01817825 */  or         $t7, $t4, $at
    /* 624A0 800618A0 326903FF */  andi       $t1, $s3, 0x3FF
    /* 624A4 800618A4 321903FF */  andi       $t9, $s0, 0x3FF
    /* 624A8 800618A8 316E03FF */  andi       $t6, $t3, 0x3FF
    /* 624AC 800618AC 000EC080 */  sll        $t8, $t6, 2
    /* 624B0 800618B0 00194380 */  sll        $t0, $t9, 14
    /* 624B4 800618B4 00095080 */  sll        $t2, $t1, 2
    /* 624B8 800618B8 010A6025 */  or         $t4, $t0, $t2
    /* 624BC 800618BC 01F86825 */  or         $t5, $t7, $t8
    /* 624C0 800618C0 AC4D0000 */  sw         $t5, 0x0($v0)
    /* 624C4 800618C4 AC4C0004 */  sw         $t4, 0x4($v0)
    /* 624C8 800618C8 3C0E8009 */  lui        $t6, %hi(D_80092A90)
    /* 624CC 800618CC 8DCE2A90 */  lw         $t6, %lo(D_80092A90)($t6)
    /* 624D0 800618D0 240B0001 */  addiu      $t3, $zero, 0x1
    /* 624D4 800618D4 A1CB0028 */  sb         $t3, 0x28($t6)
  .L800618D8:
    /* 624D8 800618D8 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 624DC 800618DC 8FB0001C */  lw         $s0, 0x1C($sp)
    /* 624E0 800618E0 8FB10020 */  lw         $s1, 0x20($sp)
    /* 624E4 800618E4 8FB20024 */  lw         $s2, 0x24($sp)
    /* 624E8 800618E8 8FB30028 */  lw         $s3, 0x28($sp)
    /* 624EC 800618EC 03E00008 */  jr         $ra
    /* 624F0 800618F0 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel diPrintfDrawBackground

/* Draws one letter of diPrintf and returns its width. */
glabel diPrintfDrawChar
    /* 624F4 800618F4 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 624F8 800618F8 AFB00018 */  sw         $s0, 0x18($sp)
    /* 624FC 800618FC 00A08025 */  or         $s0, $a1, $zero
    /* 62500 80061900 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 62504 80061904 2A010040 */  slti       $at, $s0, 0x40
    /* 62508 80061908 10200044 */  beqz       $at, .L80061A1C
    /* 6250C 8006190C 3C08800C */   lui       $t0, %hi(D_800BEAFC)
    /* 62510 80061910 2508EAFC */  addiu      $t0, $t0, %lo(D_800BEAFC)
    /* 62514 80061914 8D0E0000 */  lw         $t6, 0x0($t0)
    /* 62518 80061918 3C0F800C */  lui        $t7, %hi(D_800BEAE8)
    /* 6251C 8006191C 11C0003D */  beqz       $t6, .L80061A14
    /* 62520 80061920 00000000 */   nop
    /* 62524 80061924 8DEFEAE8 */  lw         $t7, %lo(D_800BEAE8)($t7)
    /* 62528 80061928 51E0003A */  beql       $t7, $zero, .L80061A14
    /* 6252C 8006192C AD000000 */   sw        $zero, 0x0($t0)
    /* 62530 80061930 8C820000 */  lw         $v0, 0x0($a0)
    /* 62534 80061934 3C19FD70 */  lui        $t9, (0xFD700000 >> 16)
    /* 62538 80061938 3C0E800C */  lui        $t6, %hi(D_800BEAD0)
    /* 6253C 8006193C 24580008 */  addiu      $t8, $v0, 0x8
    /* 62540 80061940 AC980000 */  sw         $t8, 0x0($a0)
    /* 62544 80061944 AC590000 */  sw         $t9, 0x0($v0)
    /* 62548 80061948 8DCEEAD0 */  lw         $t6, %lo(D_800BEAD0)($t6)
    /* 6254C 8006194C 3C018000 */  lui        $at, (0x80000020 >> 16)
    /* 62550 80061950 34210020 */  ori        $at, $at, (0x80000020 & 0xFFFF)
    /* 62554 80061954 01C17821 */  addu       $t7, $t6, $at
    /* 62558 80061958 AC4F0004 */  sw         $t7, 0x4($v0)
    /* 6255C 8006195C 8C820000 */  lw         $v0, 0x0($a0)
    /* 62560 80061960 3C0E0708 */  lui        $t6, (0x7080200 >> 16)
    /* 62564 80061964 35CE0200 */  ori        $t6, $t6, (0x7080200 & 0xFFFF)
    /* 62568 80061968 24580008 */  addiu      $t8, $v0, 0x8
    /* 6256C 8006196C AC980000 */  sw         $t8, 0x0($a0)
    /* 62570 80061970 3C19F570 */  lui        $t9, (0xF5700000 >> 16)
    /* 62574 80061974 AC590000 */  sw         $t9, 0x0($v0)
    /* 62578 80061978 AC4E0004 */  sw         $t6, 0x4($v0)
    /* 6257C 8006197C 8C820000 */  lw         $v0, 0x0($a0)
    /* 62580 80061980 3C18E600 */  lui        $t8, (0xE6000000 >> 16)
    /* 62584 80061984 3C0EF300 */  lui        $t6, (0xF3000000 >> 16)
    /* 62588 80061988 244F0008 */  addiu      $t7, $v0, 0x8
    /* 6258C 8006198C AC8F0000 */  sw         $t7, 0x0($a0)
    /* 62590 80061990 AC400004 */  sw         $zero, 0x4($v0)
    /* 62594 80061994 AC580000 */  sw         $t8, 0x0($v0)
    /* 62598 80061998 8C820000 */  lw         $v0, 0x0($a0)
    /* 6259C 8006199C 3C0F0741 */  lui        $t7, (0x741F000 >> 16)
    /* 625A0 800619A0 35EFF000 */  ori        $t7, $t7, (0x741F000 & 0xFFFF)
    /* 625A4 800619A4 24590008 */  addiu      $t9, $v0, 0x8
    /* 625A8 800619A8 AC990000 */  sw         $t9, 0x0($a0)
    /* 625AC 800619AC AC4F0004 */  sw         $t7, 0x4($v0)
    /* 625B0 800619B0 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 625B4 800619B4 8C820000 */  lw         $v0, 0x0($a0)
    /* 625B8 800619B8 3C19E700 */  lui        $t9, (0xE7000000 >> 16)
    /* 625BC 800619BC 3C0FF568 */  lui        $t7, (0xF5683000 >> 16)
    /* 625C0 800619C0 24580008 */  addiu      $t8, $v0, 0x8
    /* 625C4 800619C4 AC980000 */  sw         $t8, 0x0($a0)
    /* 625C8 800619C8 AC400004 */  sw         $zero, 0x4($v0)
    /* 625CC 800619CC AC590000 */  sw         $t9, 0x0($v0)
    /* 625D0 800619D0 8C820000 */  lw         $v0, 0x0($a0)
    /* 625D4 800619D4 3C180008 */  lui        $t8, (0x80200 >> 16)
    /* 625D8 800619D8 37180200 */  ori        $t8, $t8, (0x80200 & 0xFFFF)
    /* 625DC 800619DC 244E0008 */  addiu      $t6, $v0, 0x8
    /* 625E0 800619E0 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 625E4 800619E4 35EF3000 */  ori        $t7, $t7, (0xF5683000 & 0xFFFF)
    /* 625E8 800619E8 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 625EC 800619EC AC580004 */  sw         $t8, 0x4($v0)
    /* 625F0 800619F0 8C820000 */  lw         $v0, 0x0($a0)
    /* 625F4 800619F4 3C0F002F */  lui        $t7, (0x2FC028 >> 16)
    /* 625F8 800619F8 35EFC028 */  ori        $t7, $t7, (0x2FC028 & 0xFFFF)
    /* 625FC 800619FC 24590008 */  addiu      $t9, $v0, 0x8
    /* 62600 80061A00 AC990000 */  sw         $t9, 0x0($a0)
    /* 62604 80061A04 3C0EF200 */  lui        $t6, (0xF2000000 >> 16)
    /* 62608 80061A08 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 6260C 80061A0C AC4F0004 */  sw         $t7, 0x4($v0)
    /* 62610 80061A10 AD000000 */  sw         $zero, 0x0($t0)
  .L80061A14:
    /* 62614 80061A14 1000008E */  b          .L80061C50
    /* 62618 80061A18 2610FFDF */   addiu     $s0, $s0, -0x21
  .L80061A1C:
    /* 6261C 80061A1C 2A010060 */  slti       $at, $s0, 0x60
    /* 62620 80061A20 10200046 */  beqz       $at, .L80061B3C
    /* 62624 80061A24 3C08800C */   lui       $t0, %hi(D_800BEAFC)
    /* 62628 80061A28 2508EAFC */  addiu      $t0, $t0, %lo(D_800BEAFC)
    /* 6262C 80061A2C 8D180000 */  lw         $t8, 0x0($t0)
    /* 62630 80061A30 24010001 */  addiu      $at, $zero, 0x1
    /* 62634 80061A34 3C19800C */  lui        $t9, %hi(D_800BEAE8)
    /* 62638 80061A38 1301003E */  beq        $t8, $at, .L80061B34
    /* 6263C 80061A3C 00000000 */   nop
    /* 62640 80061A40 8F39EAE8 */  lw         $t9, %lo(D_800BEAE8)($t9)
    /* 62644 80061A44 5320003A */  beql       $t9, $zero, .L80061B30
    /* 62648 80061A48 240E0001 */   addiu     $t6, $zero, 0x1
    /* 6264C 80061A4C 8C820000 */  lw         $v0, 0x0($a0)
    /* 62650 80061A50 3C0FFD70 */  lui        $t7, (0xFD700000 >> 16)
    /* 62654 80061A54 3C18800C */  lui        $t8, %hi(D_800BEAD4)
    /* 62658 80061A58 244E0008 */  addiu      $t6, $v0, 0x8
    /* 6265C 80061A5C AC8E0000 */  sw         $t6, 0x0($a0)
    /* 62660 80061A60 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 62664 80061A64 8F18EAD4 */  lw         $t8, %lo(D_800BEAD4)($t8)
    /* 62668 80061A68 3C018000 */  lui        $at, (0x80000020 >> 16)
    /* 6266C 80061A6C 34210020 */  ori        $at, $at, (0x80000020 & 0xFFFF)
    /* 62670 80061A70 0301C821 */  addu       $t9, $t8, $at
    /* 62674 80061A74 AC590004 */  sw         $t9, 0x4($v0)
    /* 62678 80061A78 8C820000 */  lw         $v0, 0x0($a0)
    /* 6267C 80061A7C 3C180708 */  lui        $t8, (0x7080200 >> 16)
    /* 62680 80061A80 37180200 */  ori        $t8, $t8, (0x7080200 & 0xFFFF)
    /* 62684 80061A84 244E0008 */  addiu      $t6, $v0, 0x8
    /* 62688 80061A88 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 6268C 80061A8C 3C0FF570 */  lui        $t7, (0xF5700000 >> 16)
    /* 62690 80061A90 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 62694 80061A94 AC580004 */  sw         $t8, 0x4($v0)
    /* 62698 80061A98 8C820000 */  lw         $v0, 0x0($a0)
    /* 6269C 80061A9C 3C0EE600 */  lui        $t6, (0xE6000000 >> 16)
    /* 626A0 80061AA0 3C18F300 */  lui        $t8, (0xF3000000 >> 16)
    /* 626A4 80061AA4 24590008 */  addiu      $t9, $v0, 0x8
    /* 626A8 80061AA8 AC990000 */  sw         $t9, 0x0($a0)
    /* 626AC 80061AAC AC400004 */  sw         $zero, 0x4($v0)
    /* 626B0 80061AB0 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 626B4 80061AB4 8C820000 */  lw         $v0, 0x0($a0)
    /* 626B8 80061AB8 3C190755 */  lui        $t9, (0x7553000 >> 16)
    /* 626BC 80061ABC 37393000 */  ori        $t9, $t9, (0x7553000 & 0xFFFF)
    /* 626C0 80061AC0 244F0008 */  addiu      $t7, $v0, 0x8
    /* 626C4 80061AC4 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 626C8 80061AC8 AC590004 */  sw         $t9, 0x4($v0)
    /* 626CC 80061ACC AC580000 */  sw         $t8, 0x0($v0)
    /* 626D0 80061AD0 8C820000 */  lw         $v0, 0x0($a0)
    /* 626D4 80061AD4 3C0FE700 */  lui        $t7, (0xE7000000 >> 16)
    /* 626D8 80061AD8 3C19F568 */  lui        $t9, (0xF5683E00 >> 16)
    /* 626DC 80061ADC 244E0008 */  addiu      $t6, $v0, 0x8
    /* 626E0 80061AE0 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 626E4 80061AE4 AC400004 */  sw         $zero, 0x4($v0)
    /* 626E8 80061AE8 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 626EC 80061AEC 8C820000 */  lw         $v0, 0x0($a0)
    /* 626F0 80061AF0 3C0E0008 */  lui        $t6, (0x80200 >> 16)
    /* 626F4 80061AF4 35CE0200 */  ori        $t6, $t6, (0x80200 & 0xFFFF)
    /* 626F8 80061AF8 24580008 */  addiu      $t8, $v0, 0x8
    /* 626FC 80061AFC AC980000 */  sw         $t8, 0x0($a0)
    /* 62700 80061B00 37393E00 */  ori        $t9, $t9, (0xF5683E00 & 0xFFFF)
    /* 62704 80061B04 AC590000 */  sw         $t9, 0x0($v0)
    /* 62708 80061B08 AC4E0004 */  sw         $t6, 0x4($v0)
    /* 6270C 80061B0C 8C820000 */  lw         $v0, 0x0($a0)
    /* 62710 80061B10 3C19003D */  lui        $t9, (0x3DC028 >> 16)
    /* 62714 80061B14 3739C028 */  ori        $t9, $t9, (0x3DC028 & 0xFFFF)
    /* 62718 80061B18 244F0008 */  addiu      $t7, $v0, 0x8
    /* 6271C 80061B1C AC8F0000 */  sw         $t7, 0x0($a0)
    /* 62720 80061B20 3C18F200 */  lui        $t8, (0xF2000000 >> 16)
    /* 62724 80061B24 AC580000 */  sw         $t8, 0x0($v0)
    /* 62728 80061B28 AC590004 */  sw         $t9, 0x4($v0)
    /* 6272C 80061B2C 240E0001 */  addiu      $t6, $zero, 0x1
  .L80061B30:
    /* 62730 80061B30 AD0E0000 */  sw         $t6, 0x0($t0)
  .L80061B34:
    /* 62734 80061B34 10000046 */  b          .L80061C50
    /* 62738 80061B38 2610FFC0 */   addiu     $s0, $s0, -0x40
  .L80061B3C:
    /* 6273C 80061B3C 2A010080 */  slti       $at, $s0, 0x80
    /* 62740 80061B40 10200043 */  beqz       $at, .L80061C50
    /* 62744 80061B44 3C08800C */   lui       $t0, %hi(D_800BEAFC)
    /* 62748 80061B48 2508EAFC */  addiu      $t0, $t0, %lo(D_800BEAFC)
    /* 6274C 80061B4C 8D0F0000 */  lw         $t7, 0x0($t0)
    /* 62750 80061B50 24090002 */  addiu      $t1, $zero, 0x2
    /* 62754 80061B54 3C18800C */  lui        $t8, %hi(D_800BEAE8)
    /* 62758 80061B58 112F003D */  beq        $t1, $t7, .L80061C50
    /* 6275C 80061B5C 2610FFA0 */   addiu     $s0, $s0, -0x60
    /* 62760 80061B60 8F18EAE8 */  lw         $t8, %lo(D_800BEAE8)($t8)
    /* 62764 80061B64 5300003A */  beql       $t8, $zero, .L80061C50
    /* 62768 80061B68 AD090000 */   sw        $t1, 0x0($t0)
    /* 6276C 80061B6C 8C820000 */  lw         $v0, 0x0($a0)
    /* 62770 80061B70 3C0EFD70 */  lui        $t6, (0xFD700000 >> 16)
    /* 62774 80061B74 3C0F800C */  lui        $t7, %hi(D_800BEAD8)
    /* 62778 80061B78 24590008 */  addiu      $t9, $v0, 0x8
    /* 6277C 80061B7C AC990000 */  sw         $t9, 0x0($a0)
    /* 62780 80061B80 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 62784 80061B84 8DEFEAD8 */  lw         $t7, %lo(D_800BEAD8)($t7)
    /* 62788 80061B88 3C018000 */  lui        $at, (0x80000020 >> 16)
    /* 6278C 80061B8C 34210020 */  ori        $at, $at, (0x80000020 & 0xFFFF)
    /* 62790 80061B90 01E1C021 */  addu       $t8, $t7, $at
    /* 62794 80061B94 AC580004 */  sw         $t8, 0x4($v0)
    /* 62798 80061B98 8C820000 */  lw         $v0, 0x0($a0)
    /* 6279C 80061B9C 3C0F0708 */  lui        $t7, (0x7080200 >> 16)
    /* 627A0 80061BA0 35EF0200 */  ori        $t7, $t7, (0x7080200 & 0xFFFF)
    /* 627A4 80061BA4 24590008 */  addiu      $t9, $v0, 0x8
    /* 627A8 80061BA8 AC990000 */  sw         $t9, 0x0($a0)
    /* 627AC 80061BAC 3C0EF570 */  lui        $t6, (0xF5700000 >> 16)
    /* 627B0 80061BB0 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 627B4 80061BB4 AC4F0004 */  sw         $t7, 0x4($v0)
    /* 627B8 80061BB8 8C820000 */  lw         $v0, 0x0($a0)
    /* 627BC 80061BBC 3C19E600 */  lui        $t9, (0xE6000000 >> 16)
    /* 627C0 80061BC0 3C0FF300 */  lui        $t7, (0xF3000000 >> 16)
    /* 627C4 80061BC4 24580008 */  addiu      $t8, $v0, 0x8
    /* 627C8 80061BC8 AC980000 */  sw         $t8, 0x0($a0)
    /* 627CC 80061BCC AC400004 */  sw         $zero, 0x4($v0)
    /* 627D0 80061BD0 AC590000 */  sw         $t9, 0x0($v0)
    /* 627D4 80061BD4 8C820000 */  lw         $v0, 0x0($a0)
    /* 627D8 80061BD8 3C180741 */  lui        $t8, (0x741F000 >> 16)
    /* 627DC 80061BDC 3718F000 */  ori        $t8, $t8, (0x741F000 & 0xFFFF)
    /* 627E0 80061BE0 244E0008 */  addiu      $t6, $v0, 0x8
    /* 627E4 80061BE4 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 627E8 80061BE8 AC580004 */  sw         $t8, 0x4($v0)
    /* 627EC 80061BEC AC4F0000 */  sw         $t7, 0x0($v0)
    /* 627F0 80061BF0 8C820000 */  lw         $v0, 0x0($a0)
    /* 627F4 80061BF4 3C0EE700 */  lui        $t6, (0xE7000000 >> 16)
    /* 627F8 80061BF8 3C18F568 */  lui        $t8, (0xF5683000 >> 16)
    /* 627FC 80061BFC 24590008 */  addiu      $t9, $v0, 0x8
    /* 62800 80061C00 AC990000 */  sw         $t9, 0x0($a0)
    /* 62804 80061C04 AC400004 */  sw         $zero, 0x4($v0)
    /* 62808 80061C08 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 6280C 80061C0C 8C820000 */  lw         $v0, 0x0($a0)
    /* 62810 80061C10 3C190008 */  lui        $t9, (0x80200 >> 16)
    /* 62814 80061C14 37390200 */  ori        $t9, $t9, (0x80200 & 0xFFFF)
    /* 62818 80061C18 244F0008 */  addiu      $t7, $v0, 0x8
    /* 6281C 80061C1C AC8F0000 */  sw         $t7, 0x0($a0)
    /* 62820 80061C20 37183000 */  ori        $t8, $t8, (0xF5683000 & 0xFFFF)
    /* 62824 80061C24 AC580000 */  sw         $t8, 0x0($v0)
    /* 62828 80061C28 AC590004 */  sw         $t9, 0x4($v0)
    /* 6282C 80061C2C 8C820000 */  lw         $v0, 0x0($a0)
    /* 62830 80061C30 3C18002F */  lui        $t8, (0x2FC028 >> 16)
    /* 62834 80061C34 3718C028 */  ori        $t8, $t8, (0x2FC028 & 0xFFFF)
    /* 62838 80061C38 244E0008 */  addiu      $t6, $v0, 0x8
    /* 6283C 80061C3C AC8E0000 */  sw         $t6, 0x0($a0)
    /* 62840 80061C40 3C0FF200 */  lui        $t7, (0xF2000000 >> 16)
    /* 62844 80061C44 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 62848 80061C48 AC580004 */  sw         $t8, 0x4($v0)
    /* 6284C 80061C4C AD090000 */  sw         $t1, 0x0($t0)
  .L80061C50:
    /* 62850 80061C50 3C08800C */  lui        $t0, %hi(D_800BEAFC)
    /* 62854 80061C54 2508EAFC */  addiu      $t0, $t0, %lo(D_800BEAFC)
    /* 62858 80061C58 8D190000 */  lw         $t9, 0x0($t0)
    /* 6285C 80061C5C 00107840 */  sll        $t7, $s0, 1
    /* 62860 80061C60 00197180 */  sll        $t6, $t9, 6
    /* 62864 80061C64 3C198009 */  lui        $t9, %hi(D_800930EC)
    /* 62868 80061C68 273930EC */  addiu      $t9, $t9, %lo(D_800930EC)
    /* 6286C 80061C6C 01CFC021 */  addu       $t8, $t6, $t7
    /* 62870 80061C70 03191021 */  addu       $v0, $t8, $t9
    /* 62874 80061C74 90460000 */  lbu        $a2, 0x0($v0)
    /* 62878 80061C78 904E0001 */  lbu        $t6, 0x1($v0)
    /* 6287C 80061C7C 3C0F800C */  lui        $t7, %hi(D_800BEAE8)
    /* 62880 80061C80 8DEFEAE8 */  lw         $t7, %lo(D_800BEAE8)($t7)
    /* 62884 80061C84 01C63823 */  subu       $a3, $t6, $a2
    /* 62888 80061C88 24E70001 */  addiu      $a3, $a3, 0x1
    /* 6288C 80061C8C 11E00068 */  beqz       $t7, .L80061E30
    /* 62890 80061C90 3C108009 */   lui       $s0, %hi(D_800931AC)
    /* 62894 80061C94 261031AC */  addiu      $s0, $s0, %lo(D_800931AC)
    /* 62898 80061C98 3C198009 */  lui        $t9, %hi(D_800931B4)
    /* 6289C 80061C9C 933931B4 */  lbu        $t9, %lo(D_800931B4)($t9)
    /* 628A0 80061CA0 92180000 */  lbu        $t8, 0x0($s0)
    /* 628A4 80061CA4 3C0F800C */  lui        $t7, %hi(D_800BEADC)
    /* 628A8 80061CA8 95EFEADC */  lhu        $t7, %lo(D_800BEADC)($t7)
    /* 628AC 80061CAC 03197021 */  addu       $t6, $t8, $t9
    /* 628B0 80061CB0 3C198009 */  lui        $t9, %hi(D_800931B8)
    /* 628B4 80061CB4 3C188009 */  lui        $t8, %hi(D_800931B0)
    /* 628B8 80061CB8 931831B0 */  lbu        $t8, %lo(D_800931B0)($t8)
    /* 628BC 80061CBC 933931B8 */  lbu        $t9, %lo(D_800931B8)($t9)
    /* 628C0 80061CC0 01CF4004 */  sllv       $t0, $t7, $t6
    /* 628C4 80061CC4 3C0E800C */  lui        $t6, %hi(D_800BEADE)
    /* 628C8 80061CC8 95CEEADE */  lhu        $t6, %lo(D_800BEADE)($t6)
    /* 628CC 80061CCC 03197821 */  addu       $t7, $t8, $t9
    /* 628D0 80061CD0 3C18FCFF */  lui        $t8, (0xFCFFFFFF >> 16)
    /* 628D4 80061CD4 01EE4804 */  sllv       $t1, $t6, $t7
    /* 628D8 80061CD8 8C820000 */  lw         $v0, 0x0($a0)
    /* 628DC 80061CDC 3C19FFFE */  lui        $t9, (0xFFFEF379 >> 16)
    /* 628E0 80061CE0 3739F379 */  ori        $t9, $t9, (0xFFFEF379 & 0xFFFF)
    /* 628E4 80061CE4 3718FFFF */  ori        $t8, $t8, (0xFCFFFFFF & 0xFFFF)
    /* 628E8 80061CE8 AC580000 */  sw         $t8, 0x0($v0)
    /* 628EC 80061CEC AC590004 */  sw         $t9, 0x4($v0)
    /* 628F0 80061CF0 AFA40030 */  sw         $a0, 0x30($sp)
    /* 628F4 80061CF4 AFA6002C */  sw         $a2, 0x2C($sp)
    /* 628F8 80061CF8 AFA70020 */  sw         $a3, 0x20($sp)
    /* 628FC 80061CFC AFA80028 */  sw         $t0, 0x28($sp)
    /* 62900 80061D00 0C010410 */  jal        dlSetCombine
    /* 62904 80061D04 AFA90024 */   sw        $t1, 0x24($sp)
    /* 62908 80061D08 3C0B8009 */  lui        $t3, %hi(D_800931B4)
    /* 6290C 80061D0C 3C0C8009 */  lui        $t4, %hi(D_800931B0)
    /* 62910 80061D10 3C0D8009 */  lui        $t5, %hi(D_800931B8)
    /* 62914 80061D14 25AD31B8 */  addiu      $t5, $t5, %lo(D_800931B8)
    /* 62918 80061D18 258C31B0 */  addiu      $t4, $t4, %lo(D_800931B0)
    /* 6291C 80061D1C 256B31B4 */  addiu      $t3, $t3, %lo(D_800931B4)
    /* 62920 80061D20 8FA40030 */  lw         $a0, 0x30($sp)
    /* 62924 80061D24 8FA6002C */  lw         $a2, 0x2C($sp)
    /* 62928 80061D28 8FA70020 */  lw         $a3, 0x20($sp)
    /* 6292C 80061D2C 8FA80028 */  lw         $t0, 0x28($sp)
    /* 62930 80061D30 8FA90024 */  lw         $t1, 0x24($sp)
    /* 62934 80061D34 8C820000 */  lw         $v0, 0x0($a0)
    /* 62938 80061D38 3C01E400 */  lui        $at, (0xE4000000 >> 16)
    /* 6293C 80061D3C 244E0008 */  addiu      $t6, $v0, 0x8
    /* 62940 80061D40 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 62944 80061D44 91780000 */  lbu        $t8, 0x0($t3)
    /* 62948 80061D48 920F0000 */  lbu        $t7, 0x0($s0)
    /* 6294C 80061D4C 01F8C821 */  addu       $t9, $t7, $t8
    /* 62950 80061D50 03277004 */  sllv       $t6, $a3, $t9
    /* 62954 80061D54 01C87821 */  addu       $t7, $t6, $t0
    /* 62958 80061D58 000FC080 */  sll        $t8, $t7, 2
    /* 6295C 80061D5C 33190FFF */  andi       $t9, $t8, 0xFFF
    /* 62960 80061D60 00197300 */  sll        $t6, $t9, 12
    /* 62964 80061D64 91B90000 */  lbu        $t9, 0x0($t5)
    /* 62968 80061D68 91980000 */  lbu        $t8, 0x0($t4)
    /* 6296C 80061D6C 01C17825 */  or         $t7, $t6, $at
    /* 62970 80061D70 03197021 */  addu       $t6, $t8, $t9
    /* 62974 80061D74 2418000A */  addiu      $t8, $zero, 0xA
    /* 62978 80061D78 01D8C804 */  sllv       $t9, $t8, $t6
    /* 6297C 80061D7C 0139C021 */  addu       $t8, $t1, $t9
    /* 62980 80061D80 00187080 */  sll        $t6, $t8, 2
    /* 62984 80061D84 31D90FFF */  andi       $t9, $t6, 0xFFF
    /* 62988 80061D88 01F9C025 */  or         $t8, $t7, $t9
    /* 6298C 80061D8C 00087080 */  sll        $t6, $t0, 2
    /* 62990 80061D90 31CF0FFF */  andi       $t7, $t6, 0xFFF
    /* 62994 80061D94 AC580000 */  sw         $t8, 0x0($v0)
    /* 62998 80061D98 0009C080 */  sll        $t8, $t1, 2
    /* 6299C 80061D9C 330E0FFF */  andi       $t6, $t8, 0xFFF
    /* 629A0 80061DA0 000FCB00 */  sll        $t9, $t7, 12
    /* 629A4 80061DA4 032E7825 */  or         $t7, $t9, $t6
    /* 629A8 80061DA8 AC4F0004 */  sw         $t7, 0x4($v0)
    /* 629AC 80061DAC 8C820000 */  lw         $v0, 0x0($a0)
    /* 629B0 80061DB0 3C19E100 */  lui        $t9, (0xE1000000 >> 16)
    /* 629B4 80061DB4 24580008 */  addiu      $t8, $v0, 0x8
    /* 629B8 80061DB8 AC980000 */  sw         $t8, 0x0($a0)
    /* 629BC 80061DBC 0006C540 */  sll        $t8, $a2, 21
    /* 629C0 80061DC0 AC580004 */  sw         $t8, 0x4($v0)
    /* 629C4 80061DC4 AC590000 */  sw         $t9, 0x0($v0)
    /* 629C8 80061DC8 8C8A0000 */  lw         $t2, 0x0($a0)
    /* 629CC 80061DCC 3C0EF100 */  lui        $t6, (0xF1000000 >> 16)
    /* 629D0 80061DD0 2402000A */  addiu      $v0, $zero, 0xA
    /* 629D4 80061DD4 25590008 */  addiu      $t9, $t2, 0x8
    /* 629D8 80061DD8 AC990000 */  sw         $t9, 0x0($a0)
    /* 629DC 80061DDC AD4E0000 */  sw         $t6, 0x0($t2)
    /* 629E0 80061DE0 920F0000 */  lbu        $t7, 0x0($s0)
    /* 629E4 80061DE4 91790000 */  lbu        $t9, 0x0($t3)
    /* 629E8 80061DE8 004FC023 */  subu       $t8, $v0, $t7
    /* 629EC 80061DEC 240F0001 */  addiu      $t7, $zero, 0x1
    /* 629F0 80061DF0 03197023 */  subu       $t6, $t8, $t9
    /* 629F4 80061DF4 01CFC804 */  sllv       $t9, $t7, $t6
    /* 629F8 80061DF8 918E0000 */  lbu        $t6, 0x0($t4)
    /* 629FC 80061DFC 00197C00 */  sll        $t7, $t9, 16
    /* 62A00 80061E00 91B90000 */  lbu        $t9, 0x0($t5)
    /* 62A04 80061E04 004EC023 */  subu       $t8, $v0, $t6
    /* 62A08 80061E08 03197023 */  subu       $t6, $t8, $t9
    /* 62A0C 80061E0C 24180001 */  addiu      $t8, $zero, 0x1
    /* 62A10 80061E10 01D8C804 */  sllv       $t9, $t8, $t6
    /* 62A14 80061E14 3338FFFF */  andi       $t8, $t9, 0xFFFF
    /* 62A18 80061E18 01F87025 */  or         $t6, $t7, $t8
    /* 62A1C 80061E1C AD4E0004 */  sw         $t6, 0x4($t2)
    /* 62A20 80061E20 3C0F8009 */  lui        $t7, %hi(D_80092A90)
    /* 62A24 80061E24 8DEF2A90 */  lw         $t7, %lo(D_80092A90)($t7)
    /* 62A28 80061E28 24190001 */  addiu      $t9, $zero, 0x1
    /* 62A2C 80061E2C A1F90028 */  sb         $t9, 0x28($t7)
  .L80061E30:
    /* 62A30 80061E30 00E01025 */  or         $v0, $a3, $zero
    /* 62A34 80061E34 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 62A38 80061E38 8FB00018 */  lw         $s0, 0x18($sp)
    /* 62A3C 80061E3C 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 62A40 80061E40 03E00008 */  jr         $ra
    /* 62A44 80061E44 00000000 */   nop
endlabel diPrintfDrawChar

/* DKR 89%. */
glabel diPrintfBounds
    /* 62A48 80061E48 3C02800C */  lui        $v0, %hi(D_800BEB00)
    /* 62A4C 80061E4C 9442EB00 */  lhu        $v0, %lo(D_800BEB00)($v0)
    /* 62A50 80061E50 240E0010 */  addiu      $t6, $zero, 0x10
    /* 62A54 80061E54 24180020 */  addiu      $t8, $zero, 0x20
    /* 62A58 80061E58 28410141 */  slti       $at, $v0, 0x141
    /* 62A5C 80061E5C 10200007 */  beqz       $at, .L80061E7C
    /* 62A60 80061E60 2459FFE0 */   addiu     $t9, $v0, -0x20
    /* 62A64 80061E64 3C01800C */  lui        $at, %hi(D_800BEAEC)
    /* 62A68 80061E68 AC2EEAEC */  sw         $t6, %lo(D_800BEAEC)($at)
    /* 62A6C 80061E6C 3C01800C */  lui        $at, %hi(D_800BEAF0)
    /* 62A70 80061E70 244FFFF0 */  addiu      $t7, $v0, -0x10
    /* 62A74 80061E74 10000005 */  b          .L80061E8C
    /* 62A78 80061E78 AC2FEAF0 */   sw        $t7, %lo(D_800BEAF0)($at)
  .L80061E7C:
    /* 62A7C 80061E7C 3C01800C */  lui        $at, %hi(D_800BEAEC)
    /* 62A80 80061E80 AC38EAEC */  sw         $t8, %lo(D_800BEAEC)($at)
    /* 62A84 80061E84 3C01800C */  lui        $at, %hi(D_800BEAF0)
    /* 62A88 80061E88 AC39EAF0 */  sw         $t9, %lo(D_800BEAF0)($at)
  .L80061E8C:
    /* 62A8C 80061E8C 3C02800C */  lui        $v0, %hi(D_800BEB02)
    /* 62A90 80061E90 9442EB02 */  lhu        $v0, %lo(D_800BEB02)($v0)
    /* 62A94 80061E94 24080010 */  addiu      $t0, $zero, 0x10
    /* 62A98 80061E98 240A0020 */  addiu      $t2, $zero, 0x20
    /* 62A9C 80061E9C 284100F1 */  slti       $at, $v0, 0xF1
    /* 62AA0 80061EA0 10200007 */  beqz       $at, .L80061EC0
    /* 62AA4 80061EA4 244BFFE0 */   addiu     $t3, $v0, -0x20
    /* 62AA8 80061EA8 3C01800C */  lui        $at, %hi(D_800BEAF4)
    /* 62AAC 80061EAC AC28EAF4 */  sw         $t0, %lo(D_800BEAF4)($at)
    /* 62AB0 80061EB0 3C01800C */  lui        $at, %hi(D_800BEAF8)
    /* 62AB4 80061EB4 2449FFF0 */  addiu      $t1, $v0, -0x10
    /* 62AB8 80061EB8 03E00008 */  jr         $ra
    /* 62ABC 80061EBC AC29EAF8 */   sw        $t1, %lo(D_800BEAF8)($at)
  .L80061EC0:
    /* 62AC0 80061EC0 3C01800C */  lui        $at, %hi(D_800BEAF4)
    /* 62AC4 80061EC4 AC2AEAF4 */  sw         $t2, %lo(D_800BEAF4)($at)
    /* 62AC8 80061EC8 3C01800C */  lui        $at, %hi(D_800BEAF8)
    /* 62ACC 80061ECC AC2BEAF8 */  sw         $t3, %lo(D_800BEAF8)($at)
    /* 62AD0 80061ED0 03E00008 */  jr         $ra
    /* 62AD4 80061ED4 00000000 */   nop
endlabel diPrintfBounds

/* text position back to the top left */
glabel diPrintfHome
    /* 62AD8 80061ED8 3C0E800C */  lui        $t6, %hi(D_800BEAEC)
    /* 62ADC 80061EDC 8DCEEAEC */  lw         $t6, %lo(D_800BEAEC)($t6)
    /* 62AE0 80061EE0 3C0F800C */  lui        $t7, %hi(D_800BEAF4)
    /* 62AE4 80061EE4 8DEFEAF4 */  lw         $t7, %lo(D_800BEAF4)($t7)
    /* 62AE8 80061EE8 3C01800C */  lui        $at, %hi(D_800BEADC)
    /* 62AEC 80061EEC A42EEADC */  sh         $t6, %lo(D_800BEADC)($at)
    /* 62AF0 80061EF0 3C01800C */  lui        $at, %hi(D_800BEADE)
    /* 62AF4 80061EF4 A42FEADE */  sh         $t7, %lo(D_800BEADE)($at)
    /* 62AF8 80061EF8 03E00008 */  jr         $ra
    /* 62AFC 80061EFC 00000000 */   nop
endlabel diPrintfHome

/* text position to the start of the next line */
glabel diPrintfNewLine
    /* 62B00 80061F00 3C02800C */  lui        $v0, %hi(D_800BEADE)
    /* 62B04 80061F04 2442EADE */  addiu      $v0, $v0, %lo(D_800BEADE)
    /* 62B08 80061F08 3C0E800C */  lui        $t6, %hi(D_800BEAEC)
    /* 62B0C 80061F0C 8DCEEAEC */  lw         $t6, %lo(D_800BEAEC)($t6)
    /* 62B10 80061F10 3C01800C */  lui        $at, %hi(D_800BEADC)
    /* 62B14 80061F14 A42EEADC */  sh         $t6, %lo(D_800BEADC)($at)
    /* 62B18 80061F18 944F0000 */  lhu        $t7, 0x0($v0)
    /* 62B1C 80061F1C 25F8000B */  addiu      $t8, $t7, 0xB
    /* 62B20 80061F20 A4580000 */  sh         $t8, 0x0($v0)
    /* 62B24 80061F24 03E00008 */  jr         $ra
    /* 62B28 80061F28 00000000 */   nop
endlabel diPrintfNewLine
    /* 62B2C 80061F2C 00000000 */  nop
