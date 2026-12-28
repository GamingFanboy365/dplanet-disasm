.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osDequeueThread
    /* 80C50 80080050 00803025 */  or         $a2, $a0, $zero
    /* 80C54 80080054 8CC70000 */  lw         $a3, 0x0($a2)
    /* 80C58 80080058 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 80C5C 8008005C 10E0000A */  beqz       $a3, .L80080088
    /* 80C60 80080060 00000000 */   nop
  .L80080064:
    /* 80C64 80080064 14E50004 */  bne        $a3, $a1, .L80080078
    /* 80C68 80080068 00000000 */   nop
    /* 80C6C 8008006C 8CAE0000 */  lw         $t6, 0x0($a1)
    /* 80C70 80080070 10000005 */  b          .L80080088
    /* 80C74 80080074 ACCE0000 */   sw        $t6, 0x0($a2)
  .L80080078:
    /* 80C78 80080078 00E03025 */  or         $a2, $a3, $zero
    /* 80C7C 8008007C 8CC70000 */  lw         $a3, 0x0($a2)
    /* 80C80 80080080 14E0FFF8 */  bnez       $a3, .L80080064
    /* 80C84 80080084 00000000 */   nop
  .L80080088:
    /* 80C88 80080088 03E00008 */  jr         $ra
    /* 80C8C 8008008C 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __osDequeueThread

/* Handwritten function */

glabel __osExceptionPreamble
    /* 80C90 80080090 3C1A8008 */  lui        $k0, %hi(.L80080164) /* handwritten instruction */
    /* 80C94 80080094 275A0164 */  addiu      $k0, $k0, %lo(.L80080164) /* handwritten instruction */
    /* 80C98 80080098 03400008 */  jr         $k0
    /* 80C9C 8008009C 00000000 */   nop
  alabel D_800800A0
    /* 80CA0 800800A0 AFBAFFF0 */  sw         $k0, -0x10($sp) /* handwritten instruction */
    /* 80CA4 800800A4 10000003 */  b          .L800800B4
    /* 80CA8 800800A8 3C1A8008 */   lui       $k0, %hi(D_800800C0) /* handwritten instruction */
    /* 80CAC 800800AC 00000000 */  nop
    /* 80CB0 800800B0 00000000 */  nop
  .L800800B4:
    /* 80CB4 800800B4 275A00C0 */  addiu      $k0, $k0, %lo(D_800800C0) /* handwritten instruction */
    /* 80CB8 800800B8 03400008 */  jr         $k0
    /* 80CBC 800800BC 00000000 */   nop
  alabel D_800800C0
    /* 80CC0 800800C0 401A6800 */  mfc0       $k0, $13 /* handwritten instruction */
    /* 80CC4 800800C4 335A007C */  andi       $k0, $k0, 0x7C /* handwritten instruction */
    /* 80CC8 800800C8 17400008 */  bnez       $k0, .L800800EC /* handwritten instruction */
    /* 80CCC 800800CC 001AD082 */   srl       $k0, $k0, 2
    /* 80CD0 800800D0 401A6800 */  mfc0       $k0, $13 /* handwritten instruction */
    /* 80CD4 800800D4 00000000 */  nop
    /* 80CD8 800800D8 335A4000 */  andi       $k0, $k0, 0x4000 /* handwritten instruction */
    /* 80CDC 800800DC 13400021 */  beqz       $k0, .L80080164 /* handwritten instruction */
    /* 80CE0 800800E0 00000000 */   nop
    /* 80CE4 800800E4 08020042 */  j          func_80080108
    /* 80CE8 800800E8 00000000 */   nop
  .L800800EC:
    /* 80CEC 800800EC AFBBFFF8 */  sw         $k1, -0x8($sp) /* handwritten instruction */
    /* 80CF0 800800F0 3C1B800A */  lui        $k1, %hi(D_800A2824) /* handwritten instruction */
    /* 80CF4 800800F4 277B2824 */  addiu      $k1, $k1, %lo(D_800A2824) /* handwritten instruction */
    /* 80CF8 800800F8 037AD820 */  add        $k1, $k1, $k0 /* handwritten instruction */
    /* 80CFC 800800FC 937A0000 */  lbu        $k0, 0x0($k1) /* handwritten instruction */
    /* 80D00 80080100 13400018 */  beqz       $k0, .L80080164 /* handwritten instruction */
    /* 80D04 80080104 00000000 */   nop
  alabel func_80080108
    /* 80D08 80080108 3C1AA460 */  lui        $k0, %hi(PI_STATUS_REG) /* handwritten instruction */
    /* 80D0C 8008010C 8F5A0010 */  lw         $k0, %lo(PI_STATUS_REG)($k0) /* handwritten instruction */
    /* 80D10 80080110 00000000 */  nop
    /* 80D14 80080114 335A0003 */  andi       $k0, $k0, 0x3 /* handwritten instruction */
    /* 80D18 80080118 1740FFFB */  bnez       $k0, func_80080108 /* handwritten instruction */
    /* 80D1C 8008011C 00000000 */   nop
    /* 80D20 80080120 3C1ABFF1 */  lui        $k0, %hi(D_BFF08004) /* handwritten instruction */
    /* 80D24 80080124 8F5A8004 */  lw         $k0, %lo(D_BFF08004)($k0) /* handwritten instruction */
    /* 80D28 80080128 00000000 */  nop
    /* 80D2C 8008012C 335A0008 */  andi       $k0, $k0, 0x8 /* handwritten instruction */
    /* 80D30 80080130 17400005 */  bnez       $k0, .L80080148 /* handwritten instruction */
    /* 80D34 80080134 3C1ABFF0 */   lui       $k0, (0xBFF00014 >> 16) /* handwritten instruction */
    /* 80D38 80080138 375A0014 */  ori        $k0, $k0, (0xBFF00014 & 0xFFFF) /* handwritten instruction */
    /* 80D3C 8008013C 8FBBFFF8 */  lw         $k1, -0x8($sp) /* handwritten instruction */
    /* 80D40 80080140 03400008 */  jr         $k0
    /* 80D44 80080144 27BDFFA0 */   addiu     $sp, $sp, -0x60
  .L80080148:
    /* 80D48 80080148 401A7000 */  mfc0       $k0, $14 /* handwritten instruction */
    /* 80D4C 8008014C 3C1BBFF1 */  lui        $k1, %hi(D_BFF08000) /* handwritten instruction */
    /* 80D50 80080150 AF7A8000 */  sw         $k0, %lo(D_BFF08000)($k1) /* handwritten instruction */
    /* 80D54 80080154 8FBBFFF8 */  lw         $k1, -0x8($sp) /* handwritten instruction */
    /* 80D58 80080158 8FBAFFF0 */  lw         $k0, -0x10($sp) /* handwritten instruction */
    /* 80D5C 8008015C 42000018 */  eret /* handwritten instruction */
    /* 80D60 80080160 00000000 */  nop
  .L80080164:
    /* 80D64 80080164 3C1A800D */  lui        $k0, %hi(D_800CEF60) /* handwritten instruction */
    /* 80D68 80080168 275AEF60 */  addiu      $k0, $k0, %lo(D_800CEF60) /* handwritten instruction */
    /* 80D6C 8008016C FF410020 */  sd         $at, 0x20($k0) /* handwritten instruction */
    /* 80D70 80080170 401B6000 */  mfc0       $k1, $12 /* handwritten instruction */
    /* 80D74 80080174 AF5B0118 */  sw         $k1, 0x118($k0) /* handwritten instruction */
    /* 80D78 80080178 2401FFFC */  addiu      $at, $zero, -0x4
    /* 80D7C 8008017C 0361D824 */  and        $k1, $k1, $at
    /* 80D80 80080180 409B6000 */  mtc0       $k1, $12 /* handwritten instruction */
    /* 80D84 80080184 FF480058 */  sd         $t0, 0x58($k0) /* handwritten instruction */
    /* 80D88 80080188 FF490060 */  sd         $t1, 0x60($k0) /* handwritten instruction */
    /* 80D8C 8008018C FF4A0068 */  sd         $t2, 0x68($k0) /* handwritten instruction */
    /* 80D90 80080190 AF400018 */  sw         $zero, 0x18($k0) /* handwritten instruction */
    /* 80D94 80080194 40086800 */  mfc0       $t0, $13 /* handwritten instruction */
    /* 80D98 80080198 3C0A800D */  lui        $t2, %hi(D_800CD320)
    /* 80D9C 8008019C 8D4AD320 */  lw         $t2, %lo(D_800CD320)($t2)
    /* 80DA0 800801A0 154000D9 */  bnez       $t2, .L80080508
    /* 80DA4 800801A4 00000000 */   nop
    /* 80DA8 800801A8 3109007C */  andi       $t1, $t0, 0x7C
    /* 80DAC 800801AC 240A0000 */  addiu      $t2, $zero, 0x0
    /* 80DB0 800801B0 152A00D5 */  bne        $t1, $t2, .L80080508
    /* 80DB4 800801B4 00000000 */   nop
    /* 80DB8 800801B8 03684824 */  and        $t1, $k1, $t0
    /* 80DBC 800801BC 312A4000 */  andi       $t2, $t1, 0x4000
    /* 80DC0 800801C0 1140009E */  beqz       $t2, .L8008043C
    /* 80DC4 800801C4 00000000 */   nop
    /* 80DC8 800801C8 3C09C000 */  lui        $t1, %hi(D_C0000008)
    /* 80DCC 800801CC 25290008 */  addiu      $t1, $t1, %lo(D_C0000008)
    /* 80DD0 800801D0 AD200000 */  sw         $zero, 0x0($t1)
  .L800801D4:
    /* 80DD4 800801D4 40086800 */  mfc0       $t0, $13 /* handwritten instruction */
    /* 80DD8 800801D8 31084000 */  andi       $t0, $t0, 0x4000
    /* 80DDC 800801DC 1408FFFD */  bne        $zero, $t0, .L800801D4
    /* 80DE0 800801E0 00000000 */   nop
    /* 80DE4 800801E4 3C0AC000 */  lui        $t2, (0xC0000000 >> 16)
    /* 80DE8 800801E8 8D480000 */  lw         $t0, (0xC0000000 & 0xFFFF)($t2)
    /* 80DEC 800801EC 254A0000 */  addiu      $t2, $t2, %lo(D_C0000000)
    /* 80DF0 800801F0 240A0010 */  addiu      $t2, $zero, 0x10
    /* 80DF4 800801F4 00084E82 */  srl        $t1, $t0, 26
    /* 80DF8 800801F8 3129003F */  andi       $t1, $t1, 0x3F
    /* 80DFC 800801FC 112A0041 */  beq        $t1, $t2, .L80080304
    /* 80E00 80080200 00000000 */   nop
    /* 80E04 80080204 240A000E */  addiu      $t2, $zero, 0xE
    /* 80E08 80080208 112A0063 */  beq        $t1, $t2, .L80080398
    /* 80E0C 8008020C 00000000 */   nop
    /* 80E10 80080210 240A0014 */  addiu      $t2, $zero, 0x14
    /* 80E14 80080214 112A0022 */  beq        $t1, $t2, .L800802A0
    /* 80E18 80080218 00000000 */   nop
    /* 80E1C 8008021C 240A000F */  addiu      $t2, $zero, 0xF
    /* 80E20 80080220 112A0022 */  beq        $t1, $t2, .L800802AC
    /* 80E24 80080224 00000000 */   nop
    /* 80E28 80080228 240A0011 */  addiu      $t2, $zero, 0x11
    /* 80E2C 8008022C 112A0025 */  beq        $t1, $t2, .L800802C4
    /* 80E30 80080230 00000000 */   nop
    /* 80E34 80080234 240A000D */  addiu      $t2, $zero, 0xD
    /* 80E38 80080238 112A0026 */  beq        $t1, $t2, .L800802D4
    /* 80E3C 8008023C 00000000 */   nop
    /* 80E40 80080240 240A0012 */  addiu      $t2, $zero, 0x12
    /* 80E44 80080244 112A0027 */  beq        $t1, $t2, .L800802E4
    /* 80E48 80080248 00000000 */   nop
    /* 80E4C 8008024C 240A0013 */  addiu      $t2, $zero, 0x13
    /* 80E50 80080250 112A0028 */  beq        $t1, $t2, .L800802F4
    /* 80E54 80080254 00000000 */   nop
    /* 80E58 80080258 240A0015 */  addiu      $t2, $zero, 0x15
    /* 80E5C 8008025C 112A0003 */  beq        $t1, $t2, .L8008026C
    /* 80E60 80080260 00000000 */   nop
    /* 80E64 80080264 1000009D */  b          .L800804DC
    /* 80E68 80080268 00000000 */   nop
  .L8008026C:
    /* 80E6C 8008026C 00084C02 */  srl        $t1, $t0, 16
    /* 80E70 80080270 240A0001 */  addiu      $t2, $zero, 0x1
    /* 80E74 80080274 312900FF */  andi       $t1, $t1, 0xFF
    /* 80E78 80080278 112A0005 */  beq        $t1, $t2, .L80080290
    /* 80E7C 8008027C 00000000 */   nop
    /* 80E80 80080280 240A00A8 */  addiu      $t2, $zero, 0xA8
    /* 80E84 80080284 3C018009 */  lui        $at, %hi(D_80097F1C)
    /* 80E88 80080288 1000009F */  b          .L80080508
    /* 80E8C 8008028C AC2A7F1C */   sw        $t2, %lo(D_80097F1C)($at)
  .L80080290:
    /* 80E90 80080290 240A00B0 */  addiu      $t2, $zero, 0xB0
    /* 80E94 80080294 3C018009 */  lui        $at, %hi(D_80097F1C)
    /* 80E98 80080298 1000009B */  b          .L80080508
    /* 80E9C 8008029C AC2A7F1C */   sw        $t2, %lo(D_80097F1C)($at)
  .L800802A0:
    /* 80EA0 800802A0 3C018009 */  lui        $at, %hi(D_80097F20)
    /* 80EA4 800802A4 10000098 */  b          .L80080508
    /* 80EA8 800802A8 AC287F20 */   sw        $t0, %lo(D_80097F20)($at)
  .L800802AC:
    /* 80EAC 800802AC 3C0A00FF */  lui        $t2, (0xFFFFFF >> 16)
    /* 80EB0 800802B0 354AFFFF */  ori        $t2, $t2, (0xFFFFFF & 0xFFFF)
    /* 80EB4 800802B4 010A4824 */  and        $t1, $t0, $t2
    /* 80EB8 800802B8 3C018009 */  lui        $at, %hi(D_80097F18)
    /* 80EBC 800802BC 10000087 */  b          .L800804DC
    /* 80EC0 800802C0 AC297F18 */   sw        $t1, %lo(D_80097F18)($at)
  .L800802C4:
    /* 80EC4 800802C4 240A0088 */  addiu      $t2, $zero, 0x88
    /* 80EC8 800802C8 3C018009 */  lui        $at, %hi(D_80097F1C)
    /* 80ECC 800802CC 1000008E */  b          .L80080508
    /* 80ED0 800802D0 AC2A7F1C */   sw        $t2, %lo(D_80097F1C)($at)
  .L800802D4:
    /* 80ED4 800802D4 240A0080 */  addiu      $t2, $zero, 0x80
    /* 80ED8 800802D8 3C018009 */  lui        $at, %hi(D_80097F1C)
    /* 80EDC 800802DC 1000008A */  b          .L80080508
    /* 80EE0 800802E0 AC2A7F1C */   sw        $t2, %lo(D_80097F1C)($at)
  .L800802E4:
    /* 80EE4 800802E4 240A0090 */  addiu      $t2, $zero, 0x90
    /* 80EE8 800802E8 3C018009 */  lui        $at, %hi(D_80097F1C)
    /* 80EEC 800802EC 10000086 */  b          .L80080508
    /* 80EF0 800802F0 AC2A7F1C */   sw        $t2, %lo(D_80097F1C)($at)
  .L800802F4:
    /* 80EF4 800802F4 240A0098 */  addiu      $t2, $zero, 0x98
    /* 80EF8 800802F8 3C018009 */  lui        $at, %hi(D_80097F1C)
    /* 80EFC 800802FC 10000082 */  b          .L80080508
    /* 80F00 80080300 AC2A7F1C */   sw        $t2, %lo(D_80097F1C)($at)
  .L80080304:
    /* 80F04 80080304 00084E02 */  srl        $t1, $t0, 24
    /* 80F08 80080308 31290003 */  andi       $t1, $t1, 0x3
    /* 80F0C 8008030C 10090073 */  beq        $zero, $t1, .L800804DC
    /* 80F10 80080310 00000000 */   nop
    /* 80F14 80080314 3C0A800D */  lui        $t2, %hi(D_800CEF30)
    /* 80F18 80080318 8D4AEF30 */  lw         $t2, %lo(D_800CEF30)($t2)
    /* 80F1C 8008031C 3C01800D */  lui        $at, %hi(D_800CEF30)
    /* 80F20 80080320 01495023 */  subu       $t2, $t2, $t1
    /* 80F24 80080324 AC2AEF30 */  sw         $t2, %lo(D_800CEF30)($at)
    /* 80F28 80080328 FF4B0070 */  sd         $t3, 0x70($k0) /* handwritten instruction */
    /* 80F2C 8008032C 3C0B800D */  lui        $t3, %hi(D_800CEF2C)
    /* 80F30 80080330 8D6BEF2C */  lw         $t3, %lo(D_800CEF2C)($t3)
    /* 80F34 80080334 00085402 */  srl        $t2, $t0, 16
    /* 80F38 80080338 314A00FF */  andi       $t2, $t2, 0xFF
    /* 80F3C 8008033C 2129FFFF */  addi       $t1, $t1, -0x1 /* handwritten instruction */
    /* 80F40 80080340 A16A0000 */  sb         $t2, 0x0($t3)
    /* 80F44 80080344 1009000A */  beq        $zero, $t1, .L80080370
    /* 80F48 80080348 216B0001 */   addi      $t3, $t3, 0x1 /* handwritten instruction */
    /* 80F4C 8008034C 00085202 */  srl        $t2, $t0, 8
    /* 80F50 80080350 314A00FF */  andi       $t2, $t2, 0xFF
    /* 80F54 80080354 2129FFFF */  addi       $t1, $t1, -0x1 /* handwritten instruction */
    /* 80F58 80080358 A16A0000 */  sb         $t2, 0x0($t3)
    /* 80F5C 8008035C 10090004 */  beq        $zero, $t1, .L80080370
    /* 80F60 80080360 216B0001 */   addi      $t3, $t3, 0x1 /* handwritten instruction */
    /* 80F64 80080364 310800FF */  andi       $t0, $t0, 0xFF
    /* 80F68 80080368 A1680000 */  sb         $t0, 0x0($t3)
    /* 80F6C 8008036C 216B0001 */  addi       $t3, $t3, 0x1 /* handwritten instruction */
  .L80080370:
    /* 80F70 80080370 3C0A800D */  lui        $t2, %hi(D_800CEF30)
    /* 80F74 80080374 8D4AEF30 */  lw         $t2, %lo(D_800CEF30)($t2)
    /* 80F78 80080378 3C01800D */  lui        $at, %hi(D_800CEF2C)
    /* 80F7C 8008037C AC2BEF2C */  sw         $t3, %lo(D_800CEF2C)($at)
    /* 80F80 80080380 140A0056 */  bne        $zero, $t2, .L800804DC
    /* 80F84 80080384 DF4B0070 */   ld        $t3, 0x70($k0) /* handwritten instruction */
    /* 80F88 80080388 240A0078 */  addiu      $t2, $zero, 0x78
    /* 80F8C 8008038C 3C018009 */  lui        $at, %hi(D_80097F1C)
    /* 80F90 80080390 1000005D */  b          .L80080508
    /* 80F94 80080394 AC2A7F1C */   sw        $t2, %lo(D_80097F1C)($at)
  .L80080398:
    /* 80F98 80080398 00084E02 */  srl        $t1, $t0, 24
    /* 80F9C 8008039C 31290003 */  andi       $t1, $t1, 0x3
    /* 80FA0 800803A0 1009004E */  beq        $zero, $t1, .L800804DC
    /* 80FA4 800803A4 00000000 */   nop
    /* 80FA8 800803A8 3C0A8009 */  lui        $t2, %hi(D_80097F18)
    /* 80FAC 800803AC 8D4A7F18 */  lw         $t2, %lo(D_80097F18)($t2)
    /* 80FB0 800803B0 3C018009 */  lui        $at, %hi(D_80097F18)
    /* 80FB4 800803B4 01495023 */  subu       $t2, $t2, $t1
    /* 80FB8 800803B8 AC2A7F18 */  sw         $t2, %lo(D_80097F18)($at)
    /* 80FBC 800803BC FF4B0070 */  sd         $t3, 0x70($k0) /* handwritten instruction */
    /* 80FC0 800803C0 3C0B800D */  lui        $t3, %hi(D_800CF13C)
    /* 80FC4 800803C4 8D6BF13C */  lw         $t3, %lo(D_800CF13C)($t3)
    /* 80FC8 800803C8 140B0003 */  bne        $zero, $t3, .L800803D8
    /* 80FCC 800803CC 00000000 */   nop
    /* 80FD0 800803D0 10000042 */  b          .L800804DC
    /* 80FD4 800803D4 DF4B0070 */   ld        $t3, 0x70($k0) /* handwritten instruction */
  .L800803D8:
    /* 80FD8 800803D8 00085402 */  srl        $t2, $t0, 16
    /* 80FDC 800803DC 314A00FF */  andi       $t2, $t2, 0xFF
    /* 80FE0 800803E0 2129FFFF */  addi       $t1, $t1, -0x1 /* handwritten instruction */
    /* 80FE4 800803E4 A16A0000 */  sb         $t2, 0x0($t3)
    /* 80FE8 800803E8 1009000A */  beq        $zero, $t1, .L80080414
    /* 80FEC 800803EC 216B0001 */   addi      $t3, $t3, 0x1 /* handwritten instruction */
    /* 80FF0 800803F0 00085202 */  srl        $t2, $t0, 8
    /* 80FF4 800803F4 314A00FF */  andi       $t2, $t2, 0xFF
    /* 80FF8 800803F8 2129FFFF */  addi       $t1, $t1, -0x1 /* handwritten instruction */
    /* 80FFC 800803FC A16A0000 */  sb         $t2, 0x0($t3)
    /* 81000 80080400 10090004 */  beq        $zero, $t1, .L80080414
    /* 81004 80080404 216B0001 */   addi      $t3, $t3, 0x1 /* handwritten instruction */
    /* 81008 80080408 310800FF */  andi       $t0, $t0, 0xFF
    /* 8100C 8008040C A1680000 */  sb         $t0, 0x0($t3)
    /* 81010 80080410 216B0001 */  addi       $t3, $t3, 0x1 /* handwritten instruction */
  .L80080414:
    /* 81014 80080414 3C0A8009 */  lui        $t2, %hi(D_80097F18)
    /* 81018 80080418 8D4A7F18 */  lw         $t2, %lo(D_80097F18)($t2)
    /* 8101C 8008041C 3C01800D */  lui        $at, %hi(D_800CF13C)
    /* 81020 80080420 AC2BF13C */  sw         $t3, %lo(D_800CF13C)($at)
    /* 81024 80080424 140A002D */  bne        $zero, $t2, .L800804DC
    /* 81028 80080428 DF4B0070 */   ld        $t3, 0x70($k0) /* handwritten instruction */
    /* 8102C 8008042C 240A00A0 */  addiu      $t2, $zero, 0xA0
    /* 81030 80080430 3C018009 */  lui        $at, %hi(D_80097F1C)
    /* 81034 80080434 10000034 */  b          .L80080508
    /* 81038 80080438 AC2A7F1C */   sw        $t2, %lo(D_80097F1C)($at)
  .L8008043C:
    /* 8103C 8008043C 312A2000 */  andi       $t2, $t1, 0x2000
    /* 81040 80080440 11400031 */  beqz       $t2, .L80080508
    /* 81044 80080444 00000000 */   nop
    /* 81048 80080448 3C09C000 */  lui        $t1, (0xC000000C >> 16)
    /* 8104C 8008044C AD20000C */  sw         $zero, (0xC000000C & 0xFFFF)($t1)
    /* 81050 80080450 3C0A800D */  lui        $t2, %hi(D_800CF948)
    /* 81054 80080454 8D4AF948 */  lw         $t2, %lo(D_800CF948)($t2)
    /* 81058 80080458 2529000C */  addiu      $t1, $t1, %lo(D_C000000C)
    /* 8105C 8008045C 15400005 */  bnez       $t2, .L80080474
    /* 81060 80080460 00000000 */   nop
    /* 81064 80080464 240A0001 */  addiu      $t2, $zero, 0x1
    /* 81068 80080468 3C018009 */  lui        $at, %hi(D_80097F80)
    /* 8106C 8008046C 1000001B */  b          .L800804DC
    /* 81070 80080470 AC2A7F80 */   sw        $t2, %lo(D_80097F80)($at)
  .L80080474:
    /* 81074 80080474 3C09800D */  lui        $t1, %hi(D_800CF950)
    /* 81078 80080478 8D29F950 */  lw         $t1, %lo(D_800CF950)($t1)
    /* 8107C 8008047C 3C08800D */  lui        $t0, %hi(D_800CF940)
    /* 81080 80080480 8D08F940 */  lw         $t0, %lo(D_800CF940)($t0)
    /* 81084 80080484 214AFFFF */  addi       $t2, $t2, -0x1 /* handwritten instruction */
    /* 81088 80080488 3C01800D */  lui        $at, %hi(D_800CF948)
    /* 8108C 8008048C AC2AF948 */  sw         $t2, %lo(D_800CF948)($at)
    /* 81090 80080490 00095080 */  sll        $t2, $t1, 2
    /* 81094 80080494 01484020 */  add        $t0, $t2, $t0 /* handwritten instruction */
    /* 81098 80080498 8D0A0000 */  lw         $t2, 0x0($t0)
    /* 8109C 8008049C 3C08800D */  lui        $t0, %hi(D_800CF944)
    /* 810A0 800804A0 8D08F944 */  lw         $t0, %lo(D_800CF944)($t0)
    /* 810A4 800804A4 21290001 */  addi       $t1, $t1, 0x1 /* handwritten instruction */
    /* 810A8 800804A8 01094022 */  sub        $t0, $t0, $t1 /* handwritten instruction */
    /* 810AC 800804AC 1D000002 */  bgtz       $t0, .L800804B8
    /* 810B0 800804B0 00000000 */   nop
    /* 810B4 800804B4 24090000 */  addiu      $t1, $zero, 0x0
  .L800804B8:
    /* 810B8 800804B8 3C01800D */  lui        $at, %hi(D_800CF950)
    /* 810BC 800804BC AC29F950 */  sw         $t1, %lo(D_800CF950)($at)
  .L800804C0:
    /* 810C0 800804C0 40086800 */  mfc0       $t0, $13 /* handwritten instruction */
    /* 810C4 800804C4 31082000 */  andi       $t0, $t0, 0x2000
    /* 810C8 800804C8 1408FFFD */  bne        $zero, $t0, .L800804C0
    /* 810CC 800804CC 00000000 */   nop
    /* 810D0 800804D0 3C08C000 */  lui        $t0, %hi(D_C0000000)
    /* 810D4 800804D4 25080000 */  addiu      $t0, $t0, %lo(D_C0000000)
    /* 810D8 800804D8 AD0A0000 */  sw         $t2, 0x0($t0)
  .L800804DC:
    /* 810DC 800804DC DF480058 */  ld         $t0, 0x58($k0) /* handwritten instruction */
    /* 810E0 800804E0 DF490060 */  ld         $t1, 0x60($k0) /* handwritten instruction */
    /* 810E4 800804E4 DF4A0068 */  ld         $t2, 0x68($k0) /* handwritten instruction */
    /* 810E8 800804E8 DF410020 */  ld         $at, 0x20($k0) /* handwritten instruction */
    /* 810EC 800804EC 8F5B0118 */  lw         $k1, 0x118($k0) /* handwritten instruction */
    /* 810F0 800804F0 409B6000 */  mtc0       $k1, $12 /* handwritten instruction */
    /* 810F4 800804F4 00000000 */  nop
    /* 810F8 800804F8 00000000 */  nop
    /* 810FC 800804FC 00000000 */  nop
    /* 81100 80080500 00000000 */  nop
    /* 81104 80080504 42000018 */  eret /* handwritten instruction */
  .L80080508:
    /* 81108 80080508 03404025 */  or         $t0, $k0, $zero
    /* 8110C 8008050C 3C1A8009 */  lui        $k0, %hi(D_80097EE0) /* handwritten instruction */
    /* 81110 80080510 8F5A7EE0 */  lw         $k0, %lo(D_80097EE0)($k0) /* handwritten instruction */
    /* 81114 80080514 DD090020 */  ld         $t1, 0x20($t0)
    /* 81118 80080518 FF490020 */  sd         $t1, 0x20($k0) /* handwritten instruction */
    /* 8111C 8008051C DD090118 */  ld         $t1, 0x118($t0)
    /* 81120 80080520 FF490118 */  sd         $t1, 0x118($k0) /* handwritten instruction */
    /* 81124 80080524 DD090058 */  ld         $t1, 0x58($t0)
    /* 81128 80080528 FF490058 */  sd         $t1, 0x58($k0) /* handwritten instruction */
    /* 8112C 8008052C DD090060 */  ld         $t1, 0x60($t0)
    /* 81130 80080530 FF490060 */  sd         $t1, 0x60($k0) /* handwritten instruction */
    /* 81134 80080534 DD090068 */  ld         $t1, 0x68($t0)
    /* 81138 80080538 FF490068 */  sd         $t1, 0x68($k0) /* handwritten instruction */
    /* 8113C 8008053C 8F5B0118 */  lw         $k1, 0x118($k0) /* handwritten instruction */
    /* 81140 80080540 00004012 */  mflo       $t0
    /* 81144 80080544 FF480108 */  sd         $t0, 0x108($k0) /* handwritten instruction */
    /* 81148 80080548 00004010 */  mfhi       $t0
    /* 8114C 8008054C 3369FF00 */  andi       $t1, $k1, 0xFF00 /* handwritten instruction */
    /* 81150 80080550 FF420028 */  sd         $v0, 0x28($k0) /* handwritten instruction */
    /* 81154 80080554 FF430030 */  sd         $v1, 0x30($k0) /* handwritten instruction */
    /* 81158 80080558 FF440038 */  sd         $a0, 0x38($k0) /* handwritten instruction */
    /* 8115C 8008055C FF450040 */  sd         $a1, 0x40($k0) /* handwritten instruction */
    /* 81160 80080560 FF460048 */  sd         $a2, 0x48($k0) /* handwritten instruction */
    /* 81164 80080564 FF470050 */  sd         $a3, 0x50($k0) /* handwritten instruction */
    /* 81168 80080568 FF4B0070 */  sd         $t3, 0x70($k0) /* handwritten instruction */
    /* 8116C 8008056C FF4C0078 */  sd         $t4, 0x78($k0) /* handwritten instruction */
    /* 81170 80080570 FF4D0080 */  sd         $t5, 0x80($k0) /* handwritten instruction */
    /* 81174 80080574 FF4E0088 */  sd         $t6, 0x88($k0) /* handwritten instruction */
    /* 81178 80080578 FF4F0090 */  sd         $t7, 0x90($k0) /* handwritten instruction */
    /* 8117C 8008057C FF500098 */  sd         $s0, 0x98($k0) /* handwritten instruction */
    /* 81180 80080580 FF5100A0 */  sd         $s1, 0xA0($k0) /* handwritten instruction */
    /* 81184 80080584 FF5200A8 */  sd         $s2, 0xA8($k0) /* handwritten instruction */
    /* 81188 80080588 FF5300B0 */  sd         $s3, 0xB0($k0) /* handwritten instruction */
    /* 8118C 8008058C FF5400B8 */  sd         $s4, 0xB8($k0) /* handwritten instruction */
    /* 81190 80080590 FF5500C0 */  sd         $s5, 0xC0($k0) /* handwritten instruction */
    /* 81194 80080594 FF5600C8 */  sd         $s6, 0xC8($k0) /* handwritten instruction */
    /* 81198 80080598 FF5700D0 */  sd         $s7, 0xD0($k0) /* handwritten instruction */
    /* 8119C 8008059C FF5800D8 */  sd         $t8, 0xD8($k0) /* handwritten instruction */
    /* 811A0 800805A0 FF5900E0 */  sd         $t9, 0xE0($k0) /* handwritten instruction */
    /* 811A4 800805A4 FF5C00E8 */  sd         $gp, 0xE8($k0) /* handwritten instruction */
    /* 811A8 800805A8 FF5D00F0 */  sd         $sp, 0xF0($k0) /* handwritten instruction */
    /* 811AC 800805AC FF5E00F8 */  sd         $fp, 0xF8($k0) /* handwritten instruction */
    /* 811B0 800805B0 FF5F0100 */  sd         $ra, 0x100($k0) /* handwritten instruction */
    /* 811B4 800805B4 11200011 */  beqz       $t1, .L800805FC
    /* 811B8 800805B8 FF480110 */   sd        $t0, 0x110($k0) /* handwritten instruction */
    /* 811BC 800805BC 3C088009 */  lui        $t0, %hi(D_80096C50)
    /* 811C0 800805C0 25086C50 */  addiu      $t0, $t0, %lo(D_80096C50)
    /* 811C4 800805C4 8D080000 */  lw         $t0, 0x0($t0)
    /* 811C8 800805C8 2401FFFF */  addiu      $at, $zero, -0x1
    /* 811CC 800805CC 01015026 */  xor        $t2, $t0, $at
    /* 811D0 800805D0 3C01FFFF */  lui        $at, (0xFFFF00FF >> 16)
    /* 811D4 800805D4 314AFF00 */  andi       $t2, $t2, 0xFF00
    /* 811D8 800805D8 342100FF */  ori        $at, $at, (0xFFFF00FF & 0xFFFF)
    /* 811DC 800805DC 012A6025 */  or         $t4, $t1, $t2
    /* 811E0 800805E0 03615824 */  and        $t3, $k1, $at
    /* 811E4 800805E4 3108FF00 */  andi       $t0, $t0, 0xFF00
    /* 811E8 800805E8 016C5825 */  or         $t3, $t3, $t4
    /* 811EC 800805EC 01284824 */  and        $t1, $t1, $t0
    /* 811F0 800805F0 0361D824 */  and        $k1, $k1, $at
    /* 811F4 800805F4 AF4B0118 */  sw         $t3, 0x118($k0) /* handwritten instruction */
    /* 811F8 800805F8 0369D825 */  or         $k1, $k1, $t1
  .L800805FC:
    /* 811FC 800805FC 3C09A430 */  lui        $t1, %hi(MI_INTR_MASK_REG)
    /* 81200 80080600 8D29000C */  lw         $t1, %lo(MI_INTR_MASK_REG)($t1)
    /* 81204 80080604 1120000B */  beqz       $t1, .L80080634
    /* 81208 80080608 00000000 */   nop
    /* 8120C 8008060C 3C088009 */  lui        $t0, %hi(D_80096C50)
    /* 81210 80080610 25086C50 */  addiu      $t0, $t0, %lo(D_80096C50)
    /* 81214 80080614 8D080000 */  lw         $t0, 0x0($t0)
    /* 81218 80080618 8F4C0128 */  lw         $t4, 0x128($k0) /* handwritten instruction */
    /* 8121C 8008061C 2401FFFF */  addiu      $at, $zero, -0x1
    /* 81220 80080620 00084402 */  srl        $t0, $t0, 16
    /* 81224 80080624 01014026 */  xor        $t0, $t0, $at
    /* 81228 80080628 3108003F */  andi       $t0, $t0, 0x3F
    /* 8122C 8008062C 010C4024 */  and        $t0, $t0, $t4
    /* 81230 80080630 01284825 */  or         $t1, $t1, $t0
  .L80080634:
    /* 81234 80080634 AF490128 */  sw         $t1, 0x128($k0) /* handwritten instruction */
    /* 81238 80080638 40087000 */  mfc0       $t0, $14 /* handwritten instruction */
    /* 8123C 8008063C AF48011C */  sw         $t0, 0x11C($k0) /* handwritten instruction */
    /* 81240 80080640 8F480018 */  lw         $t0, 0x18($k0) /* handwritten instruction */
    /* 81244 80080644 11000014 */  beqz       $t0, .L80080698
    /* 81248 80080648 00000000 */   nop
    /* 8124C 8008064C 4448F800 */  cfc1       $t0, $31
    /* 81250 80080650 00000000 */  nop
    /* 81254 80080654 AF48012C */  sw         $t0, 0x12C($k0) /* handwritten instruction */
    /* 81258 80080658 F7400130 */  sdc1       $f0, 0x130($k0)
    /* 8125C 8008065C F7420138 */  sdc1       $f2, 0x138($k0)
    /* 81260 80080660 F7440140 */  sdc1       $f4, 0x140($k0)
    /* 81264 80080664 F7460148 */  sdc1       $f6, 0x148($k0)
    /* 81268 80080668 F7480150 */  sdc1       $f8, 0x150($k0)
    /* 8126C 8008066C F74A0158 */  sdc1       $f10, 0x158($k0)
    /* 81270 80080670 F74C0160 */  sdc1       $f12, 0x160($k0)
    /* 81274 80080674 F74E0168 */  sdc1       $f14, 0x168($k0)
    /* 81278 80080678 F7500170 */  sdc1       $f16, 0x170($k0)
    /* 8127C 8008067C F7520178 */  sdc1       $f18, 0x178($k0)
    /* 81280 80080680 F7540180 */  sdc1       $f20, 0x180($k0)
    /* 81284 80080684 F7560188 */  sdc1       $f22, 0x188($k0)
    /* 81288 80080688 F7580190 */  sdc1       $f24, 0x190($k0)
    /* 8128C 8008068C F75A0198 */  sdc1       $f26, 0x198($k0)
    /* 81290 80080690 F75C01A0 */  sdc1       $f28, 0x1A0($k0)
    /* 81294 80080694 F75E01A8 */  sdc1       $f30, 0x1A8($k0)
  .L80080698:
    /* 81298 80080698 40086800 */  mfc0       $t0, $13 /* handwritten instruction */
    /* 8129C 8008069C AF480120 */  sw         $t0, 0x120($k0) /* handwritten instruction */
    /* 812A0 800806A0 24090002 */  addiu      $t1, $zero, 0x2
    /* 812A4 800806A4 A7490010 */  sh         $t1, 0x10($k0) /* handwritten instruction */
    /* 812A8 800806A8 3C048009 */  lui        $a0, %hi(D_80097F20)
    /* 812AC 800806AC 8C847F20 */  lw         $a0, %lo(D_80097F20)($a0)
    /* 812B0 800806B0 10800005 */  beqz       $a0, .L800806C8
    /* 812B4 800806B4 3C018009 */   lui       $at, %hi(D_80097F20)
    /* 812B8 800806B8 0C020B36 */  jal        kdebugserver
    /* 812BC 800806BC AC207F20 */   sw        $zero, %lo(D_80097F20)($at)
    /* 812C0 800806C0 10000174 */  b          .L80080C94
    /* 812C4 800806C4 00000000 */   nop
  .L800806C8:
    /* 812C8 800806C8 3C048009 */  lui        $a0, %hi(D_80097F1C)
    /* 812CC 800806CC 8C847F1C */  lw         $a0, %lo(D_80097F1C)($a0)
    /* 812D0 800806D0 10800004 */  beqz       $a0, .L800806E4
    /* 812D4 800806D4 3C018009 */   lui       $at, %hi(D_80097F1C)
    /* 812D8 800806D8 0C02028D */  jal        func_80080A34
    /* 812DC 800806DC AC207F1C */   sw        $zero, %lo(D_80097F1C)($at)
    /* 812E0 800806E0 8F480120 */  lw         $t0, 0x120($k0) /* handwritten instruction */
  .L800806E4:
    /* 812E4 800806E4 3109007C */  andi       $t1, $t0, 0x7C
    /* 812E8 800806E8 240A0024 */  addiu      $t2, $zero, 0x24
    /* 812EC 800806EC 112A00AC */  beq        $t1, $t2, .L800809A0
    /* 812F0 800806F0 00000000 */   nop
    /* 812F4 800806F4 240A002C */  addiu      $t2, $zero, 0x2C
    /* 812F8 800806F8 112A00FB */  beq        $t1, $t2, .L80080AE8
    /* 812FC 800806FC 00000000 */   nop
    /* 81300 80080700 240A0000 */  addiu      $t2, $zero, 0x0
    /* 81304 80080704 152A00BF */  bne        $t1, $t2, .L80080A04
    /* 81308 80080708 00000000 */   nop
    /* 8130C 8008070C 03688024 */  and        $s0, $k1, $t0
  .L80080710:
    /* 81310 80080710 3209FF00 */  andi       $t1, $s0, 0xFF00
    /* 81314 80080714 00095302 */  srl        $t2, $t1, 12
    /* 81318 80080718 15400003 */  bnez       $t2, .L80080728
    /* 8131C 8008071C 00000000 */   nop
    /* 81320 80080720 00095202 */  srl        $t2, $t1, 8
    /* 81324 80080724 214A0010 */  addi       $t2, $t2, 0x10 /* handwritten instruction */
  .L80080728:
    /* 81328 80080728 3C01800A */  lui        $at, %hi(D_800A27E0)
    /* 8132C 8008072C 002A0821 */  addu       $at, $at, $t2
    /* 81330 80080730 902A27E0 */  lbu        $t2, %lo(D_800A27E0)($at)
    /* 81334 80080734 3C01800A */  lui        $at, %hi(jtbl_800A2800)
    /* 81338 80080738 002A0821 */  addu       $at, $at, $t2
    /* 8133C 8008073C 8C2A2800 */  lw         $t2, %lo(jtbl_800A2800)($at)
    /* 81340 80080740 01400008 */  jr         $t2
    /* 81344 80080744 00000000 */   nop
  jlabel .L80080748
    /* 81348 80080748 2401DFFF */  addiu      $at, $zero, -0x2001
    /* 8134C 8008074C 1000FFF0 */  b          .L80080710
    /* 81350 80080750 02018024 */   and       $s0, $s0, $at
  jlabel .L80080754
    /* 81354 80080754 2401BFFF */  addiu      $at, $zero, -0x4001
    /* 81358 80080758 1000FFED */  b          .L80080710
    /* 8135C 8008075C 02018024 */   and       $s0, $s0, $at
  jlabel .L80080760
    /* 81360 80080760 40095800 */  mfc0       $t1, $11 /* handwritten instruction */
    /* 81364 80080764 40895800 */  mtc0       $t1, $11 /* handwritten instruction */
    /* 81368 80080768 0C02028D */  jal        func_80080A34
    /* 8136C 8008076C 24040018 */   addiu     $a0, $zero, 0x18
    /* 81370 80080770 3C01FFFF */  lui        $at, (0xFFFF7FFF >> 16)
    /* 81374 80080774 34217FFF */  ori        $at, $at, (0xFFFF7FFF & 0xFFFF)
    /* 81378 80080778 1000FFE5 */  b          .L80080710
    /* 8137C 8008077C 02018024 */   and       $s0, $s0, $at
  jlabel .L80080780
    /* 81380 80080780 3C098009 */  lui        $t1, %hi(D_80097EF0)
    /* 81384 80080784 25297EF0 */  addiu      $t1, $t1, %lo(D_80097EF0)
    /* 81388 80080788 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 8138C 8008078C 2401F7FF */  addiu      $at, $zero, -0x801
    /* 81390 80080790 02018024 */  and        $s0, $s0, $at
    /* 81394 80080794 11400007 */  beqz       $t2, .L800807B4
    /* 81398 80080798 21290008 */   addi      $t1, $t1, 0x8 /* handwritten instruction */
    /* 8139C 8008079C 0140F809 */  jalr       $t2
    /* 813A0 800807A0 8D3D0004 */   lw        $sp, 0x4($t1)
    /* 813A4 800807A4 10400003 */  beqz       $v0, .L800807B4
    /* 813A8 800807A8 00000000 */   nop
    /* 813AC 800807AC 10000082 */  b          .L800809B8
    /* 813B0 800807B0 00000000 */   nop
  .L800807B4:
    /* 813B4 800807B4 0C02028D */  jal        func_80080A34
    /* 813B8 800807B8 24040010 */   addiu     $a0, $zero, 0x10
    /* 813BC 800807BC 1000FFD4 */  b          .L80080710
    /* 813C0 800807C0 00000000 */   nop
  jlabel .L800807C4
    /* 813C4 800807C4 3C088009 */  lui        $t0, %hi(D_80096C50)
    /* 813C8 800807C8 25086C50 */  addiu      $t0, $t0, %lo(D_80096C50)
    /* 813CC 800807CC 8D080000 */  lw         $t0, 0x0($t0)
    /* 813D0 800807D0 3C11A430 */  lui        $s1, %hi(MI_INTR_REG)
    /* 813D4 800807D4 8E310008 */  lw         $s1, %lo(MI_INTR_REG)($s1)
    /* 813D8 800807D8 00084402 */  srl        $t0, $t0, 16
    /* 813DC 800807DC 02288824 */  and        $s1, $s1, $t0
    /* 813E0 800807E0 32290001 */  andi       $t1, $s1, 0x1
    /* 813E4 800807E4 11200013 */  beqz       $t1, .L80080834
    /* 813E8 800807E8 00000000 */   nop
    /* 813EC 800807EC 3C0CA404 */  lui        $t4, %hi(SP_STATUS_REG)
    /* 813F0 800807F0 8D8C0010 */  lw         $t4, %lo(SP_STATUS_REG)($t4)
    /* 813F4 800807F4 34098008 */  ori        $t1, $zero, 0x8008
    /* 813F8 800807F8 3C01A404 */  lui        $at, %hi(SP_STATUS_REG)
    /* 813FC 800807FC 318C0300 */  andi       $t4, $t4, 0x300
    /* 81400 80080800 3231003E */  andi       $s1, $s1, 0x3E
    /* 81404 80080804 11800007 */  beqz       $t4, .L80080824
    /* 81408 80080808 AC290010 */   sw        $t1, %lo(SP_STATUS_REG)($at)
    /* 8140C 8008080C 0C02028D */  jal        func_80080A34
    /* 81410 80080810 24040020 */   addiu     $a0, $zero, 0x20
    /* 81414 80080814 12200038 */  beqz       $s1, .L800808F8
    /* 81418 80080818 00000000 */   nop
    /* 8141C 8008081C 10000005 */  b          .L80080834
    /* 81420 80080820 00000000 */   nop
  .L80080824:
    /* 81424 80080824 0C02028D */  jal        func_80080A34
    /* 81428 80080828 24040058 */   addiu     $a0, $zero, 0x58
    /* 8142C 8008082C 12200032 */  beqz       $s1, .L800808F8
    /* 81430 80080830 00000000 */   nop
  .L80080834:
    /* 81434 80080834 32290008 */  andi       $t1, $s1, 0x8
    /* 81438 80080838 11200007 */  beqz       $t1, .L80080858
    /* 8143C 8008083C 3C01A440 */   lui       $at, %hi(VI_CURRENT_REG)
    /* 81440 80080840 32310037 */  andi       $s1, $s1, 0x37
    /* 81444 80080844 AC200010 */  sw         $zero, %lo(VI_CURRENT_REG)($at)
    /* 81448 80080848 0C02028D */  jal        func_80080A34
    /* 8144C 8008084C 24040038 */   addiu     $a0, $zero, 0x38
    /* 81450 80080850 12200029 */  beqz       $s1, .L800808F8
    /* 81454 80080854 00000000 */   nop
  .L80080858:
    /* 81458 80080858 32290004 */  andi       $t1, $s1, 0x4
    /* 8145C 8008085C 11200009 */  beqz       $t1, .L80080884
    /* 81460 80080860 00000000 */   nop
    /* 81464 80080864 24090001 */  addiu      $t1, $zero, 0x1
    /* 81468 80080868 3C01A450 */  lui        $at, %hi(AI_STATUS_REG)
    /* 8146C 8008086C 3231003B */  andi       $s1, $s1, 0x3B
    /* 81470 80080870 AC29000C */  sw         $t1, %lo(AI_STATUS_REG)($at)
    /* 81474 80080874 0C02028D */  jal        func_80080A34
    /* 81478 80080878 24040030 */   addiu     $a0, $zero, 0x30
    /* 8147C 8008087C 1220001E */  beqz       $s1, .L800808F8
    /* 81480 80080880 00000000 */   nop
  .L80080884:
    /* 81484 80080884 32290002 */  andi       $t1, $s1, 0x2
    /* 81488 80080888 11200007 */  beqz       $t1, .L800808A8
    /* 8148C 8008088C 3C01A480 */   lui       $at, %hi(SI_STATUS_REG)
    /* 81490 80080890 3231003D */  andi       $s1, $s1, 0x3D
    /* 81494 80080894 AC200018 */  sw         $zero, %lo(SI_STATUS_REG)($at)
    /* 81498 80080898 0C02028D */  jal        func_80080A34
    /* 8149C 8008089C 24040028 */   addiu     $a0, $zero, 0x28
    /* 814A0 800808A0 12200015 */  beqz       $s1, .L800808F8
    /* 814A4 800808A4 00000000 */   nop
  .L800808A8:
    /* 814A8 800808A8 32290010 */  andi       $t1, $s1, 0x10
    /* 814AC 800808AC 11200009 */  beqz       $t1, .L800808D4
    /* 814B0 800808B0 00000000 */   nop
    /* 814B4 800808B4 24090002 */  addiu      $t1, $zero, 0x2
    /* 814B8 800808B8 3C01A460 */  lui        $at, %hi(PI_STATUS_REG)
    /* 814BC 800808BC 3231002F */  andi       $s1, $s1, 0x2F
    /* 814C0 800808C0 AC290010 */  sw         $t1, %lo(PI_STATUS_REG)($at)
    /* 814C4 800808C4 0C02028D */  jal        func_80080A34
    /* 814C8 800808C8 24040040 */   addiu     $a0, $zero, 0x40
    /* 814CC 800808CC 1220000A */  beqz       $s1, .L800808F8
    /* 814D0 800808D0 00000000 */   nop
  .L800808D4:
    /* 814D4 800808D4 32290020 */  andi       $t1, $s1, 0x20
    /* 814D8 800808D8 11200007 */  beqz       $t1, .L800808F8
    /* 814DC 800808DC 00000000 */   nop
    /* 814E0 800808E0 24090800 */  addiu      $t1, $zero, 0x800
    /* 814E4 800808E4 3C01A430 */  lui        $at, %hi(MI_MODE_REG)
    /* 814E8 800808E8 3231001F */  andi       $s1, $s1, 0x1F
    /* 814EC 800808EC AC290000 */  sw         $t1, %lo(MI_MODE_REG)($at)
    /* 814F0 800808F0 0C02028D */  jal        func_80080A34
    /* 814F4 800808F4 24040048 */   addiu     $a0, $zero, 0x48
  .L800808F8:
    /* 814F8 800808F8 2401FBFF */  addiu      $at, $zero, -0x401
    /* 814FC 800808FC 1000FF84 */  b          .L80080710
    /* 81500 80080900 02018024 */   and       $s0, $s0, $at
  jlabel .L80080904
    /* 81504 80080904 8F5B0118 */  lw         $k1, 0x118($k0) /* handwritten instruction */
    /* 81508 80080908 2401EFFF */  addiu      $at, $zero, -0x1001
    /* 8150C 8008090C 3C098009 */  lui        $t1, %hi(D_80096C4C)
    /* 81510 80080910 0361D824 */  and        $k1, $k1, $at
    /* 81514 80080914 AF5B0118 */  sw         $k1, 0x118($k0) /* handwritten instruction */
    /* 81518 80080918 25296C4C */  addiu      $t1, $t1, %lo(D_80096C4C)
    /* 8151C 8008091C 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 81520 80080920 11400003 */  beqz       $t2, .L80080930
    /* 81524 80080924 2401EFFF */   addiu     $at, $zero, -0x1001
    /* 81528 80080928 10000023 */  b          .L800809B8
    /* 8152C 8008092C 02018024 */   and       $s0, $s0, $at
  .L80080930:
    /* 81530 80080930 240A0001 */  addiu      $t2, $zero, 0x1
    /* 81534 80080934 AD2A0000 */  sw         $t2, 0x0($t1)
    /* 81538 80080938 0C02028D */  jal        func_80080A34
    /* 8153C 8008093C 24040070 */   addiu     $a0, $zero, 0x70
    /* 81540 80080940 3C0A8009 */  lui        $t2, %hi(D_80097ED8)
    /* 81544 80080944 8D4A7ED8 */  lw         $t2, %lo(D_80097ED8)($t2)
    /* 81548 80080948 2401EFFF */  addiu      $at, $zero, -0x1001
    /* 8154C 8008094C 02018024 */  and        $s0, $s0, $at
    /* 81550 80080950 8D5B0118 */  lw         $k1, 0x118($t2) /* handwritten instruction */
    /* 81554 80080954 0361D824 */  and        $k1, $k1, $at
    /* 81558 80080958 10000017 */  b          .L800809B8
    /* 8155C 8008095C AD5B0118 */   sw        $k1, 0x118($t2) /* handwritten instruction */
  jlabel .L80080960
    /* 81560 80080960 2401FDFF */  addiu      $at, $zero, -0x201
    /* 81564 80080964 01014024 */  and        $t0, $t0, $at
    /* 81568 80080968 40886800 */  mtc0       $t0, $13 /* handwritten instruction */
    /* 8156C 8008096C 0C02028D */  jal        func_80080A34
    /* 81570 80080970 24040008 */   addiu     $a0, $zero, 0x8
    /* 81574 80080974 2401FDFF */  addiu      $at, $zero, -0x201
    /* 81578 80080978 1000FF65 */  b          .L80080710
    /* 8157C 8008097C 02018024 */   and       $s0, $s0, $at
  jlabel .L80080980
    /* 81580 80080980 2401FEFF */  addiu      $at, $zero, -0x101
    /* 81584 80080984 01014024 */  and        $t0, $t0, $at
    /* 81588 80080988 40886800 */  mtc0       $t0, $13 /* handwritten instruction */
    /* 8158C 8008098C 0C02028D */  jal        func_80080A34
    /* 81590 80080990 24040000 */   addiu     $a0, $zero, 0x0
    /* 81594 80080994 2401FEFF */  addiu      $at, $zero, -0x101
    /* 81598 80080998 1000FF5D */  b          .L80080710
    /* 8159C 8008099C 02018024 */   and       $s0, $s0, $at
  .L800809A0:
    /* 815A0 800809A0 24090001 */  addiu      $t1, $zero, 0x1
    /* 815A4 800809A4 A7490012 */  sh         $t1, 0x12($k0) /* handwritten instruction */
    /* 815A8 800809A8 0C02028D */  jal        func_80080A34
    /* 815AC 800809AC 24040050 */   addiu     $a0, $zero, 0x50
    /* 815B0 800809B0 10000001 */  b          .L800809B8
    /* 815B4 800809B4 00000000 */   nop
  jlabel .L800809B8
    /* 815B8 800809B8 3C0A8009 */  lui        $t2, %hi(D_80097ED8)
    /* 815BC 800809BC 8D4A7ED8 */  lw         $t2, %lo(D_80097ED8)($t2)
    /* 815C0 800809C0 8F490004 */  lw         $t1, 0x4($k0) /* handwritten instruction */
    /* 815C4 800809C4 8D4B0004 */  lw         $t3, 0x4($t2)
    /* 815C8 800809C8 012B082A */  slt        $at, $t1, $t3
    /* 815CC 800809CC 10200007 */  beqz       $at, .L800809EC
    /* 815D0 800809D0 00000000 */   nop
    /* 815D4 800809D4 3C048009 */  lui        $a0, %hi(D_80097ED8)
    /* 815D8 800809D8 03402825 */  or         $a1, $k0, $zero
    /* 815DC 800809DC 0C020307 */  jal        __osEnqueueThread
    /* 815E0 800809E0 24847ED8 */   addiu     $a0, $a0, %lo(D_80097ED8)
    /* 815E4 800809E4 0802031D */  j          __osDispatchThread
    /* 815E8 800809E8 00000000 */   nop
  .L800809EC:
    /* 815EC 800809EC 3C098009 */  lui        $t1, %hi(D_80097ED8)
    /* 815F0 800809F0 25297ED8 */  addiu      $t1, $t1, %lo(D_80097ED8)
    /* 815F4 800809F4 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 815F8 800809F8 AF4A0000 */  sw         $t2, 0x0($k0) /* handwritten instruction */
    /* 815FC 800809FC 0802031D */  j          __osDispatchThread
    /* 81600 80080A00 AD3A0000 */   sw        $k0, 0x0($t1) /* handwritten instruction */
  .L80080A04:
    /* 81604 80080A04 3C018009 */  lui        $at, %hi(D_80097EE4)
    /* 81608 80080A08 AC3A7EE4 */  sw         $k0, %lo(D_80097EE4)($at) /* handwritten instruction */
    /* 8160C 80080A0C 24090001 */  addiu      $t1, $zero, 0x1
    /* 81610 80080A10 A7490010 */  sh         $t1, 0x10($k0) /* handwritten instruction */
    /* 81614 80080A14 24090002 */  addiu      $t1, $zero, 0x2
    /* 81618 80080A18 A7490012 */  sh         $t1, 0x12($k0) /* handwritten instruction */
    /* 8161C 80080A1C 400A4000 */  mfc0       $t2, $8 /* handwritten instruction */
    /* 81620 80080A20 AF4A0124 */  sw         $t2, 0x124($k0) /* handwritten instruction */
    /* 81624 80080A24 0C02028D */  jal        func_80080A34
    /* 81628 80080A28 24040060 */   addiu     $a0, $zero, 0x60
    /* 8162C 80080A2C 0802031D */  j          __osDispatchThread
    /* 81630 80080A30 00000000 */   nop
endlabel __osExceptionPreamble

/* Handwritten function */

glabel func_80080A34
    /* 81634 80080A34 3C0A800D */  lui        $t2, %hi(D_800CD330)
    /* 81638 80080A38 254AD330 */  addiu      $t2, $t2, %lo(D_800CD330)
    /* 8163C 80080A3C 01445021 */  addu       $t2, $t2, $a0
    /* 81640 80080A40 8D490000 */  lw         $t1, 0x0($t2)
    /* 81644 80080A44 03E09025 */  or         $s2, $ra, $zero
    /* 81648 80080A48 11200025 */  beqz       $t1, .L80080AE0
    /* 8164C 80080A4C 00000000 */   nop
    /* 81650 80080A50 8D2B0008 */  lw         $t3, 0x8($t1)
    /* 81654 80080A54 8D2C0010 */  lw         $t4, 0x10($t1)
    /* 81658 80080A58 016C082A */  slt        $at, $t3, $t4
    /* 8165C 80080A5C 10200020 */  beqz       $at, .L80080AE0
    /* 81660 80080A60 00000000 */   nop
    /* 81664 80080A64 8D2D000C */  lw         $t5, 0xC($t1)
    /* 81668 80080A68 01AB6821 */  addu       $t5, $t5, $t3
    /* 8166C 80080A6C 01AC001A */  div        $zero, $t5, $t4
    /* 81670 80080A70 15800002 */  bnez       $t4, .L80080A7C
    /* 81674 80080A74 00000000 */   nop
    /* 81678 80080A78 0007000D */  break      7
  .L80080A7C:
    /* 8167C 80080A7C 2401FFFF */  addiu      $at, $zero, -0x1
    /* 81680 80080A80 15810004 */  bne        $t4, $at, .L80080A94
    /* 81684 80080A84 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 81688 80080A88 15A10002 */  bne        $t5, $at, .L80080A94
    /* 8168C 80080A8C 00000000 */   nop
    /* 81690 80080A90 0006000D */  break      6
  .L80080A94:
    /* 81694 80080A94 8D2C0014 */  lw         $t4, 0x14($t1)
    /* 81698 80080A98 00006810 */  mfhi       $t5
    /* 8169C 80080A9C 000D6880 */  sll        $t5, $t5, 2
    /* 816A0 80080AA0 018D6021 */  addu       $t4, $t4, $t5
    /* 816A4 80080AA4 8D4D0004 */  lw         $t5, 0x4($t2)
    /* 816A8 80080AA8 256A0001 */  addiu      $t2, $t3, 0x1
    /* 816AC 80080AAC AD8D0000 */  sw         $t5, 0x0($t4)
    /* 816B0 80080AB0 AD2A0008 */  sw         $t2, 0x8($t1)
    /* 816B4 80080AB4 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 816B8 80080AB8 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 816BC 80080ABC 11600008 */  beqz       $t3, .L80080AE0
    /* 816C0 80080AC0 00000000 */   nop
    /* 816C4 80080AC4 0C020319 */  jal        __osPopThread
    /* 816C8 80080AC8 01202025 */   or        $a0, $t1, $zero
    /* 816CC 80080ACC 00405025 */  or         $t2, $v0, $zero
    /* 816D0 80080AD0 3C048009 */  lui        $a0, %hi(D_80097ED8)
    /* 816D4 80080AD4 01402825 */  or         $a1, $t2, $zero
    /* 816D8 80080AD8 0C020307 */  jal        __osEnqueueThread
    /* 816DC 80080ADC 24847ED8 */   addiu     $a0, $a0, %lo(D_80097ED8)
  .L80080AE0:
    /* 816E0 80080AE0 02400008 */  jr         $s2
    /* 816E4 80080AE4 00000000 */   nop
  .L80080AE8:
    /* 816E8 80080AE8 3C013000 */  lui        $at, (0x30000000 >> 16)
    /* 816EC 80080AEC 01014824 */  and        $t1, $t0, $at
    /* 816F0 80080AF0 00094F02 */  srl        $t1, $t1, 28
    /* 816F4 80080AF4 240A0001 */  addiu      $t2, $zero, 0x1
    /* 816F8 80080AF8 152AFFC2 */  bne        $t1, $t2, .L80080A04
    /* 816FC 80080AFC 00000000 */   nop
    /* 81700 80080B00 8F5B0118 */  lw         $k1, 0x118($k0) /* handwritten instruction */
    /* 81704 80080B04 3C012000 */  lui        $at, (0x20000000 >> 16)
    /* 81708 80080B08 24090001 */  addiu      $t1, $zero, 0x1
    /* 8170C 80080B0C 0361D825 */  or         $k1, $k1, $at
    /* 81710 80080B10 AF490018 */  sw         $t1, 0x18($k0) /* handwritten instruction */
    /* 81714 80080B14 1000FFB5 */  b          .L800809EC
    /* 81718 80080B18 AF5B0118 */   sw        $k1, 0x118($k0) /* handwritten instruction */
endlabel func_80080A34

/* Handwritten function */

glabel __osEnqueueAndYield
    /* 8171C 80080B1C 3C058009 */  lui        $a1, %hi(D_80097EE0)
    /* 81720 80080B20 8CA57EE0 */  lw         $a1, %lo(D_80097EE0)($a1)
    /* 81724 80080B24 40086000 */  mfc0       $t0, $12 /* handwritten instruction */
    /* 81728 80080B28 8CBB0018 */  lw         $k1, 0x18($a1) /* handwritten instruction */
    /* 8172C 80080B2C 35080002 */  ori        $t0, $t0, 0x2
    /* 81730 80080B30 ACA80118 */  sw         $t0, 0x118($a1)
    /* 81734 80080B34 FCB00098 */  sd         $s0, 0x98($a1)
    /* 81738 80080B38 FCB100A0 */  sd         $s1, 0xA0($a1)
    /* 8173C 80080B3C FCB200A8 */  sd         $s2, 0xA8($a1)
    /* 81740 80080B40 FCB300B0 */  sd         $s3, 0xB0($a1)
    /* 81744 80080B44 FCB400B8 */  sd         $s4, 0xB8($a1)
    /* 81748 80080B48 FCB500C0 */  sd         $s5, 0xC0($a1)
    /* 8174C 80080B4C FCB600C8 */  sd         $s6, 0xC8($a1)
    /* 81750 80080B50 FCB700D0 */  sd         $s7, 0xD0($a1)
    /* 81754 80080B54 FCBC00E8 */  sd         $gp, 0xE8($a1)
    /* 81758 80080B58 FCBD00F0 */  sd         $sp, 0xF0($a1)
    /* 8175C 80080B5C FCBE00F8 */  sd         $fp, 0xF8($a1)
    /* 81760 80080B60 FCBF0100 */  sd         $ra, 0x100($a1)
    /* 81764 80080B64 13600009 */  beqz       $k1, .L80080B8C /* handwritten instruction */
    /* 81768 80080B68 ACBF011C */   sw        $ra, 0x11C($a1)
    /* 8176C 80080B6C 445BF800 */  cfc1       $k1, $31
    /* 81770 80080B70 F4B40180 */  sdc1       $f20, 0x180($a1)
    /* 81774 80080B74 F4B60188 */  sdc1       $f22, 0x188($a1)
    /* 81778 80080B78 F4B80190 */  sdc1       $f24, 0x190($a1)
    /* 8177C 80080B7C F4BA0198 */  sdc1       $f26, 0x198($a1)
    /* 81780 80080B80 F4BC01A0 */  sdc1       $f28, 0x1A0($a1)
    /* 81784 80080B84 F4BE01A8 */  sdc1       $f30, 0x1A8($a1)
    /* 81788 80080B88 ACBB012C */  sw         $k1, 0x12C($a1) /* handwritten instruction */
  .L80080B8C:
    /* 8178C 80080B8C 8CBB0118 */  lw         $k1, 0x118($a1) /* handwritten instruction */
    /* 81790 80080B90 3369FF00 */  andi       $t1, $k1, 0xFF00 /* handwritten instruction */
    /* 81794 80080B94 1120000D */  beqz       $t1, .L80080BCC
    /* 81798 80080B98 00000000 */   nop
    /* 8179C 80080B9C 3C088009 */  lui        $t0, %hi(D_80096C50)
    /* 817A0 80080BA0 25086C50 */  addiu      $t0, $t0, %lo(D_80096C50)
    /* 817A4 80080BA4 8D080000 */  lw         $t0, 0x0($t0)
    /* 817A8 80080BA8 2401FFFF */  addiu      $at, $zero, -0x1
    /* 817AC 80080BAC 01014026 */  xor        $t0, $t0, $at
    /* 817B0 80080BB0 3C01FFFF */  lui        $at, (0xFFFF00FF >> 16)
    /* 817B4 80080BB4 3108FF00 */  andi       $t0, $t0, 0xFF00
    /* 817B8 80080BB8 342100FF */  ori        $at, $at, (0xFFFF00FF & 0xFFFF)
    /* 817BC 80080BBC 01284825 */  or         $t1, $t1, $t0
    /* 817C0 80080BC0 0361D824 */  and        $k1, $k1, $at
    /* 817C4 80080BC4 0369D825 */  or         $k1, $k1, $t1
    /* 817C8 80080BC8 ACBB0118 */  sw         $k1, 0x118($a1) /* handwritten instruction */
  .L80080BCC:
    /* 817CC 80080BCC 3C1BA430 */  lui        $k1, %hi(MI_INTR_MASK_REG) /* handwritten instruction */
    /* 817D0 80080BD0 8F7B000C */  lw         $k1, %lo(MI_INTR_MASK_REG)($k1) /* handwritten instruction */
    /* 817D4 80080BD4 1360000B */  beqz       $k1, .L80080C04 /* handwritten instruction */
    /* 817D8 80080BD8 00000000 */   nop
    /* 817DC 80080BDC 3C1A8009 */  lui        $k0, %hi(D_80096C50) /* handwritten instruction */
    /* 817E0 80080BE0 275A6C50 */  addiu      $k0, $k0, %lo(D_80096C50) /* handwritten instruction */
    /* 817E4 80080BE4 8F5A0000 */  lw         $k0, 0x0($k0) /* handwritten instruction */
    /* 817E8 80080BE8 8CA80128 */  lw         $t0, 0x128($a1)
    /* 817EC 80080BEC 2401FFFF */  addiu      $at, $zero, -0x1
    /* 817F0 80080BF0 001AD402 */  srl        $k0, $k0, 16
    /* 817F4 80080BF4 0341D026 */  xor        $k0, $k0, $at
    /* 817F8 80080BF8 335A003F */  andi       $k0, $k0, 0x3F /* handwritten instruction */
    /* 817FC 80080BFC 0348D024 */  and        $k0, $k0, $t0
    /* 81800 80080C00 037AD825 */  or         $k1, $k1, $k0
  .L80080C04:
    /* 81804 80080C04 10800003 */  beqz       $a0, .L80080C14
    /* 81808 80080C08 ACBB0128 */   sw        $k1, 0x128($a1) /* handwritten instruction */
    /* 8180C 80080C0C 0C020307 */  jal        __osEnqueueThread
    /* 81810 80080C10 00000000 */   nop
  .L80080C14:
    /* 81814 80080C14 0802031D */  j          __osDispatchThread
    /* 81818 80080C18 00000000 */   nop
endlabel __osEnqueueAndYield

glabel __osEnqueueThread
    /* 8181C 80080C1C 8C980000 */  lw         $t8, 0x0($a0)
    /* 81820 80080C20 8CAF0004 */  lw         $t7, 0x4($a1)
    /* 81824 80080C24 0080C825 */  or         $t9, $a0, $zero
    /* 81828 80080C28 8F0E0004 */  lw         $t6, 0x4($t8)
    /* 8182C 80080C2C 01CF082A */  slt        $at, $t6, $t7
    /* 81830 80080C30 14200007 */  bnez       $at, .L80080C50
    /* 81834 80080C34 00000000 */   nop
  .L80080C38:
    /* 81838 80080C38 0300C825 */  or         $t9, $t8, $zero
    /* 8183C 80080C3C 8F180000 */  lw         $t8, 0x0($t8)
    /* 81840 80080C40 8F0E0004 */  lw         $t6, 0x4($t8)
    /* 81844 80080C44 01CF082A */  slt        $at, $t6, $t7
    /* 81848 80080C48 1020FFFB */  beqz       $at, .L80080C38
    /* 8184C 80080C4C 00000000 */   nop
  .L80080C50:
    /* 81850 80080C50 8F380000 */  lw         $t8, 0x0($t9)
    /* 81854 80080C54 ACB80000 */  sw         $t8, 0x0($a1)
    /* 81858 80080C58 AF250000 */  sw         $a1, 0x0($t9)
    /* 8185C 80080C5C 03E00008 */  jr         $ra
    /* 81860 80080C60 ACA40008 */   sw        $a0, 0x8($a1)
endlabel __osEnqueueThread

glabel __osPopThread
    /* 81864 80080C64 8C820000 */  lw         $v0, 0x0($a0)
    /* 81868 80080C68 8C590000 */  lw         $t9, 0x0($v0)
    /* 8186C 80080C6C 03E00008 */  jr         $ra
    /* 81870 80080C70 AC990000 */   sw        $t9, 0x0($a0)
endlabel __osPopThread

/* Handwritten function */

glabel __osDispatchThread
    /* 81874 80080C74 3C048009 */  lui        $a0, %hi(D_80097ED8)
    /* 81878 80080C78 0C020319 */  jal        __osPopThread
    /* 8187C 80080C7C 24847ED8 */   addiu     $a0, $a0, %lo(D_80097ED8)
    /* 81880 80080C80 3C018009 */  lui        $at, %hi(D_80097EE0)
    /* 81884 80080C84 AC227EE0 */  sw         $v0, %lo(D_80097EE0)($at)
    /* 81888 80080C88 24080004 */  addiu      $t0, $zero, 0x4
    /* 8188C 80080C8C A4480010 */  sh         $t0, 0x10($v0)
    /* 81890 80080C90 0040D025 */  or         $k0, $v0, $zero
  .L80080C94:
    /* 81894 80080C94 3C088009 */  lui        $t0, %hi(D_80096C50)
    /* 81898 80080C98 8F5B0118 */  lw         $k1, 0x118($k0) /* handwritten instruction */
    /* 8189C 80080C9C 25086C50 */  addiu      $t0, $t0, %lo(D_80096C50)
    /* 818A0 80080CA0 8D080000 */  lw         $t0, 0x0($t0)
    /* 818A4 80080CA4 3C01FFFF */  lui        $at, (0xFFFF00FF >> 16)
    /* 818A8 80080CA8 3369FF00 */  andi       $t1, $k1, 0xFF00 /* handwritten instruction */
    /* 818AC 80080CAC 342100FF */  ori        $at, $at, (0xFFFF00FF & 0xFFFF)
    /* 818B0 80080CB0 3108FF00 */  andi       $t0, $t0, 0xFF00
    /* 818B4 80080CB4 01284824 */  and        $t1, $t1, $t0
    /* 818B8 80080CB8 0361D824 */  and        $k1, $k1, $at
    /* 818BC 80080CBC 0369D825 */  or         $k1, $k1, $t1
    /* 818C0 80080CC0 409B6000 */  mtc0       $k1, $12 /* handwritten instruction */
    /* 818C4 80080CC4 DF5B0108 */  ld         $k1, 0x108($k0) /* handwritten instruction */
    /* 818C8 80080CC8 DF410020 */  ld         $at, 0x20($k0) /* handwritten instruction */
    /* 818CC 80080CCC DF420028 */  ld         $v0, 0x28($k0) /* handwritten instruction */
    /* 818D0 80080CD0 03600013 */  mtlo       $k1
    /* 818D4 80080CD4 DF5B0110 */  ld         $k1, 0x110($k0) /* handwritten instruction */
    /* 818D8 80080CD8 DF430030 */  ld         $v1, 0x30($k0) /* handwritten instruction */
    /* 818DC 80080CDC DF440038 */  ld         $a0, 0x38($k0) /* handwritten instruction */
    /* 818E0 80080CE0 DF450040 */  ld         $a1, 0x40($k0) /* handwritten instruction */
    /* 818E4 80080CE4 DF460048 */  ld         $a2, 0x48($k0) /* handwritten instruction */
    /* 818E8 80080CE8 DF470050 */  ld         $a3, 0x50($k0) /* handwritten instruction */
    /* 818EC 80080CEC DF480058 */  ld         $t0, 0x58($k0) /* handwritten instruction */
    /* 818F0 80080CF0 DF490060 */  ld         $t1, 0x60($k0) /* handwritten instruction */
    /* 818F4 80080CF4 DF4A0068 */  ld         $t2, 0x68($k0) /* handwritten instruction */
    /* 818F8 80080CF8 DF4B0070 */  ld         $t3, 0x70($k0) /* handwritten instruction */
    /* 818FC 80080CFC DF4C0078 */  ld         $t4, 0x78($k0) /* handwritten instruction */
    /* 81900 80080D00 DF4D0080 */  ld         $t5, 0x80($k0) /* handwritten instruction */
    /* 81904 80080D04 DF4E0088 */  ld         $t6, 0x88($k0) /* handwritten instruction */
    /* 81908 80080D08 DF4F0090 */  ld         $t7, 0x90($k0) /* handwritten instruction */
    /* 8190C 80080D0C DF500098 */  ld         $s0, 0x98($k0) /* handwritten instruction */
    /* 81910 80080D10 DF5100A0 */  ld         $s1, 0xA0($k0) /* handwritten instruction */
    /* 81914 80080D14 DF5200A8 */  ld         $s2, 0xA8($k0) /* handwritten instruction */
    /* 81918 80080D18 DF5300B0 */  ld         $s3, 0xB0($k0) /* handwritten instruction */
    /* 8191C 80080D1C DF5400B8 */  ld         $s4, 0xB8($k0) /* handwritten instruction */
    /* 81920 80080D20 DF5500C0 */  ld         $s5, 0xC0($k0) /* handwritten instruction */
    /* 81924 80080D24 DF5600C8 */  ld         $s6, 0xC8($k0) /* handwritten instruction */
    /* 81928 80080D28 DF5700D0 */  ld         $s7, 0xD0($k0) /* handwritten instruction */
    /* 8192C 80080D2C DF5800D8 */  ld         $t8, 0xD8($k0) /* handwritten instruction */
    /* 81930 80080D30 DF5900E0 */  ld         $t9, 0xE0($k0) /* handwritten instruction */
    /* 81934 80080D34 DF5C00E8 */  ld         $gp, 0xE8($k0) /* handwritten instruction */
    /* 81938 80080D38 03600011 */  mthi       $k1
    /* 8193C 80080D3C DF5D00F0 */  ld         $sp, 0xF0($k0) /* handwritten instruction */
    /* 81940 80080D40 DF5E00F8 */  ld         $fp, 0xF8($k0) /* handwritten instruction */
    /* 81944 80080D44 DF5F0100 */  ld         $ra, 0x100($k0) /* handwritten instruction */
    /* 81948 80080D48 8F5B011C */  lw         $k1, 0x11C($k0) /* handwritten instruction */
    /* 8194C 80080D4C 409B7000 */  mtc0       $k1, $14 /* handwritten instruction */
    /* 81950 80080D50 8F5B0018 */  lw         $k1, 0x18($k0) /* handwritten instruction */
    /* 81954 80080D54 13600013 */  beqz       $k1, .L80080DA4 /* handwritten instruction */
    /* 81958 80080D58 00000000 */   nop
    /* 8195C 80080D5C 8F5B012C */  lw         $k1, 0x12C($k0) /* handwritten instruction */
    /* 81960 80080D60 44DBF800 */  ctc1       $k1, $31
    /* 81964 80080D64 D7400130 */  ldc1       $f0, 0x130($k0)
    /* 81968 80080D68 D7420138 */  ldc1       $f2, 0x138($k0)
    /* 8196C 80080D6C D7440140 */  ldc1       $f4, 0x140($k0)
    /* 81970 80080D70 D7460148 */  ldc1       $f6, 0x148($k0)
    /* 81974 80080D74 D7480150 */  ldc1       $f8, 0x150($k0)
    /* 81978 80080D78 D74A0158 */  ldc1       $f10, 0x158($k0)
    /* 8197C 80080D7C D74C0160 */  ldc1       $f12, 0x160($k0)
    /* 81980 80080D80 D74E0168 */  ldc1       $f14, 0x168($k0)
    /* 81984 80080D84 D7500170 */  ldc1       $f16, 0x170($k0)
    /* 81988 80080D88 D7520178 */  ldc1       $f18, 0x178($k0)
    /* 8198C 80080D8C D7540180 */  ldc1       $f20, 0x180($k0)
    /* 81990 80080D90 D7560188 */  ldc1       $f22, 0x188($k0)
    /* 81994 80080D94 D7580190 */  ldc1       $f24, 0x190($k0)
    /* 81998 80080D98 D75A0198 */  ldc1       $f26, 0x198($k0)
    /* 8199C 80080D9C D75C01A0 */  ldc1       $f28, 0x1A0($k0)
    /* 819A0 80080DA0 D75E01A8 */  ldc1       $f30, 0x1A8($k0)
  .L80080DA4:
    /* 819A4 80080DA4 8F5B0128 */  lw         $k1, 0x128($k0) /* handwritten instruction */
    /* 819A8 80080DA8 3C1A8009 */  lui        $k0, %hi(D_80096C50) /* handwritten instruction */
    /* 819AC 80080DAC 275A6C50 */  addiu      $k0, $k0, %lo(D_80096C50) /* handwritten instruction */
    /* 819B0 80080DB0 8F5A0000 */  lw         $k0, 0x0($k0) /* handwritten instruction */
    /* 819B4 80080DB4 001AD402 */  srl        $k0, $k0, 16
    /* 819B8 80080DB8 037AD824 */  and        $k1, $k1, $k0
    /* 819BC 80080DBC 001BD840 */  sll        $k1, $k1, 1
    /* 819C0 80080DC0 3C1A800A */  lui        $k0, %hi(D_800A2760) /* handwritten instruction */
    /* 819C4 80080DC4 275A2760 */  addiu      $k0, $k0, %lo(D_800A2760) /* handwritten instruction */
    /* 819C8 80080DC8 037AD821 */  addu       $k1, $k1, $k0
    /* 819CC 80080DCC 977B0000 */  lhu        $k1, 0x0($k1) /* handwritten instruction */
    /* 819D0 80080DD0 3C1AA430 */  lui        $k0, %hi(MI_INTR_MASK_REG) /* handwritten instruction */
    /* 819D4 80080DD4 275A000C */  addiu      $k0, $k0, %lo(MI_INTR_MASK_REG) /* handwritten instruction */
    /* 819D8 80080DD8 AF5B0000 */  sw         $k1, 0x0($k0) /* handwritten instruction */
    /* 819DC 80080DDC 00000000 */  nop
    /* 819E0 80080DE0 00000000 */  nop
    /* 819E4 80080DE4 00000000 */  nop
    /* 819E8 80080DE8 00000000 */  nop
    /* 819EC 80080DEC 42000018 */  eret /* handwritten instruction */
  alabel D_80080DF0
    /* 819F0 80080DF0 0C020C1C */  jal        osDestroyThread
    /* 819F4 80080DF4 00002025 */   or        $a0, $zero, $zero
endlabel __osDispatchThread
    /* 819F8 80080DF8 00000000 */  nop
    /* 819FC 80080DFC 00000000 */  nop
