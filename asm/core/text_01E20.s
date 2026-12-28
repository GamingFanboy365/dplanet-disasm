.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Sets up the cameras again; sets D_8008C520 if the word at 0xB0000578 of the cartridge is not 0x8965. */
glabel camReset
    /* 1E20 80001220 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 1E24 80001224 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 1E28 80001228 AFB20030 */  sw         $s2, 0x30($sp)
    /* 1E2C 8000122C AFB1002C */  sw         $s1, 0x2C($sp)
    /* 1E30 80001230 AFB00028 */  sw         $s0, 0x28($sp)
    /* 1E34 80001234 3C11800A */  lui        $s1, %hi(D_800A66FC)
    /* 1E38 80001238 263166FC */  addiu      $s1, $s1, %lo(D_800A66FC)
    /* 1E3C 8000123C 00008025 */  or         $s0, $zero, $zero
    /* 1E40 80001240 2412000C */  addiu      $s2, $zero, 0xC
    /* 1E44 80001244 240E00B4 */  addiu      $t6, $zero, 0xB4
  .L80001248:
    /* 1E48 80001248 AE300000 */  sw         $s0, 0x0($s1)
    /* 1E4C 8000124C AFAE0014 */  sw         $t6, 0x14($sp)
    /* 1E50 80001250 240400C8 */  addiu      $a0, $zero, 0xC8
    /* 1E54 80001254 240500C8 */  addiu      $a1, $zero, 0xC8
    /* 1E58 80001258 240600C8 */  addiu      $a2, $zero, 0xC8
    /* 1E5C 8000125C 00003825 */  or         $a3, $zero, $zero
    /* 1E60 80001260 0C000645 */  jal        camSetPlace
    /* 1E64 80001264 AFA00010 */   sw        $zero, 0x10($sp)
    /* 1E68 80001268 26100001 */  addiu      $s0, $s0, 0x1
    /* 1E6C 8000126C 5612FFF6 */  bnel       $s0, $s2, .L80001248
    /* 1E70 80001270 240E00B4 */   addiu     $t6, $zero, 0xB4
    /* 1E74 80001274 3C01800A */  lui        $at, %hi(D_800A6728)
    /* 1E78 80001278 A0206728 */  sb         $zero, %lo(D_800A6728)($at)
    /* 1E7C 8000127C 3C01800A */  lui        $at, %hi(D_800A6729)
    /* 1E80 80001280 A0206729 */  sb         $zero, %lo(D_800A6729)($at)
    /* 1E84 80001284 AE200000 */  sw         $zero, 0x0($s1)
    /* 1E88 80001288 3C01800A */  lui        $at, %hi(D_800A66F8)
    /* 1E8C 8000128C AC2066F8 */  sw         $zero, %lo(D_800A66F8)($at)
    /* 1E90 80001290 3C01800A */  lui        $at, %hi(D_800A6A54)
    /* 1E94 80001294 AC206A54 */  sw         $zero, %lo(D_800A6A54)($at)
    /* 1E98 80001298 3C01800A */  lui        $at, %hi(D_800A6A50)
    /* 1E9C 8000129C AC206A50 */  sw         $zero, %lo(D_800A6A50)($at)
    /* 1EA0 800012A0 3C01800A */  lui        $at, %hi(D_800A7C20)
    /* 1EA4 800012A4 A0207C20 */  sb         $zero, %lo(D_800A7C20)($at)
    /* 1EA8 800012A8 3C01800A */  lui        $at, %hi(D_8009837C)
    /* 1EAC 800012AC C424837C */  lwc1       $f4, %lo(D_8009837C)($at)
    /* 1EB0 800012B0 3C088009 */  lui        $t0, %hi(D_8008C514)
    /* 1EB4 800012B4 2508C514 */  addiu      $t0, $t0, %lo(D_8008C514)
    /* 1EB8 800012B8 3C048009 */  lui        $a0, %hi(D_8008C520)
    /* 1EBC 800012BC 3C018009 */  lui        $at, %hi(D_8008C518)
    /* 1EC0 800012C0 E5040000 */  swc1       $f4, 0x0($t0)
    /* 1EC4 800012C4 2484C520 */  addiu      $a0, $a0, %lo(D_8008C520)
    /* 1EC8 800012C8 3C03A460 */  lui        $v1, %hi(PI_STATUS_REG)
    /* 1ECC 800012CC A420C518 */  sh         $zero, %lo(D_8008C518)($at)
    /* 1ED0 800012D0 34630010 */  ori        $v1, $v1, %lo(PI_STATUS_REG)
    /* 1ED4 800012D4 A0800000 */  sb         $zero, 0x0($a0)
    /* 1ED8 800012D8 8C620000 */  lw         $v0, 0x0($v1)
    /* 1EDC 800012DC 3C10800A */  lui        $s0, %hi(D_800A6AE8)
    /* 1EE0 800012E0 3C19B000 */  lui        $t9, %hi(D_B0000578)
    /* 1EE4 800012E4 304F0003 */  andi       $t7, $v0, 0x3
    /* 1EE8 800012E8 11E00005 */  beqz       $t7, .L80001300
    /* 1EEC 800012EC 26106AE8 */   addiu     $s0, $s0, %lo(D_800A6AE8)
    /* 1EF0 800012F0 8C620000 */  lw         $v0, 0x0($v1)
  .L800012F4:
    /* 1EF4 800012F4 30580003 */  andi       $t8, $v0, 0x3
    /* 1EF8 800012F8 5700FFFE */  bnel       $t8, $zero, .L800012F4
    /* 1EFC 800012FC 8C620000 */   lw        $v0, 0x0($v1)
  .L80001300:
    /* 1F00 80001300 8F290578 */  lw         $t1, %lo(D_B0000578)($t9)
    /* 1F04 80001304 34018965 */  ori        $at, $zero, 0x8965
    /* 1F08 80001308 3C02800A */  lui        $v0, %hi(D_800A6724)
    /* 1F0C 8000130C 312AFFFF */  andi       $t2, $t1, 0xFFFF
    /* 1F10 80001310 11410003 */  beq        $t2, $at, .L80001320
    /* 1F14 80001314 24426724 */   addiu     $v0, $v0, %lo(D_800A6724)
    /* 1F18 80001318 240B0001 */  addiu      $t3, $zero, 0x1
    /* 1F1C 8000131C A08B0000 */  sb         $t3, 0x0($a0)
  .L80001320:
    /* 1F20 80001320 3C01800A */  lui        $at, %hi(D_80098380)
    /* 1F24 80001324 C4268380 */  lwc1       $f6, %lo(D_80098380)($at)
    /* 1F28 80001328 3C014270 */  lui        $at, (0x42700000 >> 16)
    /* 1F2C 8000132C 44814000 */  mtc1       $at, $f8
    /* 1F30 80001330 3C03800A */  lui        $v1, %hi(D_800A6720)
    /* 1F34 80001334 24636720 */  addiu      $v1, $v1, %lo(D_800A6720)
    /* 1F38 80001338 3C018009 */  lui        $at, %hi(D_8008C510)
    /* 1F3C 8000133C E4460000 */  swc1       $f6, 0x0($v0)
    /* 1F40 80001340 E4680000 */  swc1       $f8, 0x0($v1)
    /* 1F44 80001344 C42AC510 */  lwc1       $f10, %lo(D_8008C510)($at)
    /* 1F48 80001348 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 1F4C 8000134C 44819000 */  mtc1       $at, $f18
    /* 1F50 80001350 C5100000 */  lwc1       $f16, 0x0($t0)
    /* 1F54 80001354 3C05800A */  lui        $a1, %hi(D_800A6A58)
    /* 1F58 80001358 24A56A58 */  addiu      $a1, $a1, %lo(D_800A6A58)
    /* 1F5C 8000135C 8C660000 */  lw         $a2, 0x0($v1)
    /* 1F60 80001360 8C470000 */  lw         $a3, 0x0($v0)
    /* 1F64 80001364 02002025 */  or         $a0, $s0, $zero
    /* 1F68 80001368 E7AA0010 */  swc1       $f10, 0x10($sp)
    /* 1F6C 8000136C E7B00014 */  swc1       $f16, 0x14($sp)
    /* 1F70 80001370 0C017954 */  jal        mtxfPerspective
    /* 1F74 80001374 E7B20018 */   swc1      $f18, 0x18($sp)
    /* 1F78 80001378 3C05800A */  lui        $a1, %hi(D_800A6BA8)
    /* 1F7C 8000137C 24A56BA8 */  addiu      $a1, $a1, %lo(D_800A6BA8)
    /* 1F80 80001380 0C0054A6 */  jal        mtxfToMtx
    /* 1F84 80001384 02002025 */   or        $a0, $s0, $zero
    /* 1F88 80001388 C6040000 */  lwc1       $f4, 0x0($s0)
    /* 1F8C 8000138C 3C018009 */  lui        $at, %hi(D_8008C52C)
    /* 1F90 80001390 8FB00028 */  lw         $s0, 0x28($sp)
    /* 1F94 80001394 E424C52C */  swc1       $f4, %lo(D_8008C52C)($at)
    /* 1F98 80001398 3C018009 */  lui        $at, %hi(D_8008C524)
    /* 1F9C 8000139C A420C524 */  sh         $zero, %lo(D_8008C524)($at)
    /* 1FA0 800013A0 3C018009 */  lui        $at, %hi(D_8008C528)
    /* 1FA4 800013A4 A420C528 */  sh         $zero, %lo(D_8008C528)($at)
    /* 1FA8 800013A8 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 1FAC 800013AC 8FB1002C */  lw         $s1, 0x2C($sp)
    /* 1FB0 800013B0 8FB20030 */  lw         $s2, 0x30($sp)
    /* 1FB4 800013B4 03E00008 */  jr         $ra
    /* 1FB8 800013B8 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel camReset

/* Sets the flag that adds the shake height to the view. */
glabel camEnableShakeOffset
    /* 1FBC 800013BC 240E0001 */  addiu      $t6, $zero, 0x1
    /* 1FC0 800013C0 3C01800A */  lui        $at, %hi(D_800A6A54)
    /* 1FC4 800013C4 AC2E6A54 */  sw         $t6, %lo(D_800A6A54)($at)
    /* 1FC8 800013C8 03E00008 */  jr         $ra
    /* 1FCC 800013CC 00000000 */   nop
endlabel camEnableShakeOffset

/* clears the flag that camShakeOffsetIsOn returns */
glabel camDisableShakeOffset
    /* 1FD0 800013D0 3C01800A */  lui        $at, %hi(D_800A6A54)
    /* 1FD4 800013D4 AC206A54 */  sw         $zero, %lo(D_800A6A54)($at)
    /* 1FD8 800013D8 03E00008 */  jr         $ra
    /* 1FDC 800013DC 00000000 */   nop
endlabel camDisableShakeOffset

/* returns the flag cleared by camDisableShakeOffset */
glabel camShakeOffsetIsOn
    /* 1FE0 800013E0 3C02800A */  lui        $v0, %hi(D_800A6A54)
    /* 1FE4 800013E4 8C426A54 */  lw         $v0, %lo(D_800A6A54)($v0)
    /* 1FE8 800013E8 03E00008 */  jr         $ra
    /* 1FEC 800013EC 00000000 */   nop
endlabel camShakeOffsetIsOn

/* returns the field of view that camSetFov stores */
glabel camGetFov
    /* 1FF0 800013F0 3C01800A */  lui        $at, %hi(D_800A6720)
    /* 1FF4 800013F4 C4206720 */  lwc1       $f0, %lo(D_800A6720)($at)
    /* 1FF8 800013F8 03E00008 */  jr         $ra
    /* 1FFC 800013FC 00000000 */   nop
endlabel camGetFov

/* Sets the field of view, 40 to 90 degrees. */
glabel camSetFov
    /* 2000 80001400 3C0142B4 */  lui        $at, (0x42B40000 >> 16)
    /* 2004 80001404 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 2008 80001408 44810000 */  mtc1       $at, $f0
    /* 200C 8000140C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 2010 80001410 460C003C */  c.lt.s     $f0, $f12
    /* 2014 80001414 3C02800A */  lui        $v0, %hi(D_800A6720)
    /* 2018 80001418 3C04800A */  lui        $a0, %hi(D_800A6AE8)
    /* 201C 8000141C 24426720 */  addiu      $v0, $v0, %lo(D_800A6720)
    /* 2020 80001420 45000003 */  bc1f       .L80001430
    /* 2024 80001424 24846AE8 */   addiu     $a0, $a0, %lo(D_800A6AE8)
    /* 2028 80001428 10000009 */  b          .L80001450
    /* 202C 8000142C 46000306 */   mov.s     $f12, $f0
  .L80001430:
    /* 2030 80001430 3C014220 */  lui        $at, (0x42200000 >> 16)
    /* 2034 80001434 44810000 */  mtc1       $at, $f0
    /* 2038 80001438 00000000 */  nop
    /* 203C 8000143C 4600603C */  c.lt.s     $f12, $f0
    /* 2040 80001440 00000000 */  nop
    /* 2044 80001444 45020003 */  bc1fl      .L80001454
    /* 2048 80001448 E44C0000 */   swc1      $f12, 0x0($v0)
    /* 204C 8000144C 46000306 */  mov.s      $f12, $f0
  .L80001450:
    /* 2050 80001450 E44C0000 */  swc1       $f12, 0x0($v0)
  .L80001454:
    /* 2054 80001454 3C018009 */  lui        $at, %hi(D_8008C510)
    /* 2058 80001458 C424C510 */  lwc1       $f4, %lo(D_8008C510)($at)
    /* 205C 8000145C 3C018009 */  lui        $at, %hi(D_8008C514)
    /* 2060 80001460 C426C514 */  lwc1       $f6, %lo(D_8008C514)($at)
    /* 2064 80001464 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 2068 80001468 44814000 */  mtc1       $at, $f8
    /* 206C 8000146C 3C05800A */  lui        $a1, %hi(D_800A6A58)
    /* 2070 80001470 3C07800A */  lui        $a3, %hi(D_800A6724)
    /* 2074 80001474 8CE76724 */  lw         $a3, %lo(D_800A6724)($a3)
    /* 2078 80001478 24A56A58 */  addiu      $a1, $a1, %lo(D_800A6A58)
    /* 207C 8000147C 8C460000 */  lw         $a2, 0x0($v0)
    /* 2080 80001480 E7A40010 */  swc1       $f4, 0x10($sp)
    /* 2084 80001484 E7A60014 */  swc1       $f6, 0x14($sp)
    /* 2088 80001488 0C017954 */  jal        mtxfPerspective
    /* 208C 8000148C E7A80018 */   swc1      $f8, 0x18($sp)
    /* 2090 80001490 3C04800A */  lui        $a0, %hi(D_800A6AE8)
    /* 2094 80001494 3C05800A */  lui        $a1, %hi(D_800A6BA8)
    /* 2098 80001498 24A56BA8 */  addiu      $a1, $a1, %lo(D_800A6BA8)
    /* 209C 8000149C 0C0054A6 */  jal        mtxfToMtx
    /* 20A0 800014A0 24846AE8 */   addiu     $a0, $a0, %lo(D_800A6AE8)
    /* 20A4 800014A4 3C01800A */  lui        $at, %hi(D_800A6AE8)
    /* 20A8 800014A8 C42A6AE8 */  lwc1       $f10, %lo(D_800A6AE8)($at)
    /* 20AC 800014AC 3C018009 */  lui        $at, %hi(D_8008C52C)
    /* 20B0 800014B0 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 20B4 800014B4 E42AC52C */  swc1       $f10, %lo(D_8008C52C)($at)
    /* 20B8 800014B8 03E00008 */  jr         $ra
    /* 20BC 800014BC 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel camSetFov

/* Sets a flat projection from left, right, bottom and top. */
glabel camSetOrtho
    /* 20C0 800014C0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 20C4 800014C4 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 20C8 800014C8 AFA60030 */  sw         $a2, 0x30($sp)
    /* 20CC 800014CC AFA70034 */  sw         $a3, 0x34($sp)
    /* 20D0 800014D0 3C0143C8 */  lui        $at, (0x43C80000 >> 16)
    /* 20D4 800014D4 44814000 */  mtc1       $at, $f8
    /* 20D8 800014D8 3C0141A0 */  lui        $at, (0x41A00000 >> 16)
    /* 20DC 800014DC 44815000 */  mtc1       $at, $f10
    /* 20E0 800014E0 C7A40034 */  lwc1       $f4, 0x34($sp)
    /* 20E4 800014E4 44803000 */  mtc1       $zero, $f6
    /* 20E8 800014E8 3C04800A */  lui        $a0, %hi(D_800A6AE8)
    /* 20EC 800014EC 44056000 */  mfc1       $a1, $f12
    /* 20F0 800014F0 44067000 */  mfc1       $a2, $f14
    /* 20F4 800014F4 24846AE8 */  addiu      $a0, $a0, %lo(D_800A6AE8)
    /* 20F8 800014F8 8FA70030 */  lw         $a3, 0x30($sp)
    /* 20FC 800014FC E7A80018 */  swc1       $f8, 0x18($sp)
    /* 2100 80001500 E7A40010 */  swc1       $f4, 0x10($sp)
    /* 2104 80001504 E7AA001C */  swc1       $f10, 0x1C($sp)
    /* 2108 80001508 0C0179F4 */  jal        mtxfOrtho
    /* 210C 8000150C E7A60014 */   swc1      $f6, 0x14($sp)
    /* 2110 80001510 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 2114 80001514 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 2118 80001518 03E00008 */  jr         $ra
    /* 211C 8000151C 00000000 */   nop
endlabel camSetOrtho

/* Sets the aspect ratio of the picture. */
glabel camSetAspect
    /* 2120 80001520 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 2124 80001524 3C02800A */  lui        $v0, %hi(D_800A6724)
    /* 2128 80001528 24426724 */  addiu      $v0, $v0, %lo(D_800A6724)
    /* 212C 8000152C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 2130 80001530 E44C0000 */  swc1       $f12, 0x0($v0)
    /* 2134 80001534 3C018009 */  lui        $at, %hi(D_8008C510)
    /* 2138 80001538 C424C510 */  lwc1       $f4, %lo(D_8008C510)($at)
    /* 213C 8000153C 3C018009 */  lui        $at, %hi(D_8008C514)
    /* 2140 80001540 C426C514 */  lwc1       $f6, %lo(D_8008C514)($at)
    /* 2144 80001544 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 2148 80001548 44814000 */  mtc1       $at, $f8
    /* 214C 8000154C 3C04800A */  lui        $a0, %hi(D_800A6AE8)
    /* 2150 80001550 3C05800A */  lui        $a1, %hi(D_800A6A58)
    /* 2154 80001554 3C06800A */  lui        $a2, %hi(D_800A6720)
    /* 2158 80001558 8CC66720 */  lw         $a2, %lo(D_800A6720)($a2)
    /* 215C 8000155C 24A56A58 */  addiu      $a1, $a1, %lo(D_800A6A58)
    /* 2160 80001560 24846AE8 */  addiu      $a0, $a0, %lo(D_800A6AE8)
    /* 2164 80001564 8C470000 */  lw         $a3, 0x0($v0)
    /* 2168 80001568 E7A40010 */  swc1       $f4, 0x10($sp)
    /* 216C 8000156C E7A60014 */  swc1       $f6, 0x14($sp)
    /* 2170 80001570 0C017954 */  jal        mtxfPerspective
    /* 2174 80001574 E7A80018 */   swc1      $f8, 0x18($sp)
    /* 2178 80001578 3C04800A */  lui        $a0, %hi(D_800A6AE8)
    /* 217C 8000157C 3C05800A */  lui        $a1, %hi(D_800A6BA8)
    /* 2180 80001580 24846AE8 */  addiu      $a0, $a0, %lo(D_800A6AE8)
    /* 2184 80001584 0C0054A6 */  jal        mtxfToMtx
    /* 2188 80001588 24A56BA8 */   addiu     $a1, $a1, %lo(D_800A6BA8)
    /* 218C 8000158C 3C04800A */  lui        $a0, %hi(D_800A6AE8)
    /* 2190 80001590 24846AE8 */  addiu      $a0, $a0, %lo(D_800A6AE8)
    /* 2194 80001594 C48A0000 */  lwc1       $f10, 0x0($a0)
    /* 2198 80001598 3C018009 */  lui        $at, %hi(D_8008C52C)
    /* 219C 8000159C E42AC52C */  swc1       $f10, %lo(D_8008C52C)($at)
    /* 21A0 800015A0 3C013F00 */  lui        $at, (0x3F000000 >> 16)
    /* 21A4 800015A4 44819000 */  mtc1       $at, $f18
    /* 21A8 800015A8 C490000C */  lwc1       $f16, 0xC($a0)
    /* 21AC 800015AC 46128102 */  mul.s      $f4, $f16, $f18
    /* 21B0 800015B0 E484000C */  swc1       $f4, 0xC($a0)
    /* 21B4 800015B4 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 21B8 800015B8 03E00008 */  jr         $ra
    /* 21BC 800015BC 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel camSetAspect

/* Sets the near plane. */
glabel camSetNear
    /* 21C0 800015C0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 21C4 800015C4 3C028009 */  lui        $v0, %hi(D_8008C510)
    /* 21C8 800015C8 2442C510 */  addiu      $v0, $v0, %lo(D_8008C510)
    /* 21CC 800015CC AFBF0024 */  sw         $ra, 0x24($sp)
    /* 21D0 800015D0 E44C0000 */  swc1       $f12, 0x0($v0)
    /* 21D4 800015D4 3C018009 */  lui        $at, %hi(D_8008C514)
    /* 21D8 800015D8 C426C514 */  lwc1       $f6, %lo(D_8008C514)($at)
    /* 21DC 800015DC 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 21E0 800015E0 44814000 */  mtc1       $at, $f8
    /* 21E4 800015E4 C4440000 */  lwc1       $f4, 0x0($v0)
    /* 21E8 800015E8 3C04800A */  lui        $a0, %hi(D_800A6AE8)
    /* 21EC 800015EC 3C05800A */  lui        $a1, %hi(D_800A6A58)
    /* 21F0 800015F0 3C06800A */  lui        $a2, %hi(D_800A6720)
    /* 21F4 800015F4 3C07800A */  lui        $a3, %hi(D_800A6724)
    /* 21F8 800015F8 8CE76724 */  lw         $a3, %lo(D_800A6724)($a3)
    /* 21FC 800015FC 8CC66720 */  lw         $a2, %lo(D_800A6720)($a2)
    /* 2200 80001600 24A56A58 */  addiu      $a1, $a1, %lo(D_800A6A58)
    /* 2204 80001604 24846AE8 */  addiu      $a0, $a0, %lo(D_800A6AE8)
    /* 2208 80001608 E7A60014 */  swc1       $f6, 0x14($sp)
    /* 220C 8000160C E7A40010 */  swc1       $f4, 0x10($sp)
    /* 2210 80001610 0C017954 */  jal        mtxfPerspective
    /* 2214 80001614 E7A80018 */   swc1      $f8, 0x18($sp)
    /* 2218 80001618 3C04800A */  lui        $a0, %hi(D_800A6AE8)
    /* 221C 8000161C 3C05800A */  lui        $a1, %hi(D_800A6BA8)
    /* 2220 80001620 24846AE8 */  addiu      $a0, $a0, %lo(D_800A6AE8)
    /* 2224 80001624 0C0054A6 */  jal        mtxfToMtx
    /* 2228 80001628 24A56BA8 */   addiu     $a1, $a1, %lo(D_800A6BA8)
    /* 222C 8000162C 3C04800A */  lui        $a0, %hi(D_800A6AE8)
    /* 2230 80001630 24846AE8 */  addiu      $a0, $a0, %lo(D_800A6AE8)
    /* 2234 80001634 C48A0000 */  lwc1       $f10, 0x0($a0)
    /* 2238 80001638 3C018009 */  lui        $at, %hi(D_8008C52C)
    /* 223C 8000163C E42AC52C */  swc1       $f10, %lo(D_8008C52C)($at)
    /* 2240 80001640 3C013F00 */  lui        $at, (0x3F000000 >> 16)
    /* 2244 80001644 44819000 */  mtc1       $at, $f18
    /* 2248 80001648 C490000C */  lwc1       $f16, 0xC($a0)
    /* 224C 8000164C 46128102 */  mul.s      $f4, $f16, $f18
    /* 2250 80001650 E484000C */  swc1       $f4, 0xC($a0)
    /* 2254 80001654 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 2258 80001658 03E00008 */  jr         $ra
    /* 225C 8000165C 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel camSetNear

/* Sets the far plane, at once or over some frames. */
glabel camSetFar
    /* 2260 80001660 10A0000D */  beqz       $a1, .L80001698
    /* 2264 80001664 3C028009 */   lui       $v0, %hi(D_8008C51C)
    /* 2268 80001668 2442C51C */  addiu      $v0, $v0, %lo(D_8008C51C)
    /* 226C 8000166C A4450000 */  sh         $a1, 0x0($v0)
    /* 2270 80001670 844E0000 */  lh         $t6, 0x0($v0)
    /* 2274 80001674 3C018009 */  lui        $at, %hi(D_8008C518)
    /* 2278 80001678 A42EC518 */  sh         $t6, %lo(D_8008C518)($at)
    /* 227C 8000167C 3C018009 */  lui        $at, %hi(D_8008C514)
    /* 2280 80001680 C424C514 */  lwc1       $f4, %lo(D_8008C514)($at)
    /* 2284 80001684 3C01800A */  lui        $at, %hi(D_800A6270)
    /* 2288 80001688 E4246270 */  swc1       $f4, %lo(D_800A6270)($at)
    /* 228C 8000168C 3C01800A */  lui        $at, %hi(D_800A6274)
    /* 2290 80001690 03E00008 */  jr         $ra
    /* 2294 80001694 E42C6274 */   swc1      $f12, %lo(D_800A6274)($at)
  .L80001698:
    /* 2298 80001698 3C018009 */  lui        $at, %hi(D_8008C514)
    /* 229C 8000169C E42CC514 */  swc1       $f12, %lo(D_8008C514)($at)
    /* 22A0 800016A0 03E00008 */  jr         $ra
    /* 22A4 800016A4 00000000 */   nop
endlabel camSetFar

/* returns the far plane distance */
glabel camGetFar
    /* 22A8 800016A8 3C018009 */  lui        $at, %hi(D_8008C514)
    /* 22AC 800016AC C420C514 */  lwc1       $f0, %lo(D_8008C514)($at)
    /* 22B0 800016B0 03E00008 */  jr         $ra
    /* 22B4 800016B4 00000000 */   nop
endlabel camGetFar

/* Near plane back to 4. */
glabel camSetNearDefault
    /* 22B8 800016B8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 22BC 800016BC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 22C0 800016C0 3C014080 */  lui        $at, (0x40800000 >> 16)
    /* 22C4 800016C4 44816000 */  mtc1       $at, $f12
    /* 22C8 800016C8 0C000570 */  jal        camSetNear
    /* 22CC 800016CC 00000000 */   nop
    /* 22D0 800016D0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 22D4 800016D4 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 22D8 800016D8 03E00008 */  jr         $ra
    /* 22DC 800016DC 00000000 */   nop
endlabel camSetNearDefault

/* Far plane back to 10000. */
glabel camSetFarDefault
    /* 22E0 800016E0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 22E4 800016E4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 22E8 800016E8 3C01800A */  lui        $at, %hi(D_80098384)
    /* 22EC 800016EC C42C8384 */  lwc1       $f12, %lo(D_80098384)($at)
    /* 22F0 800016F0 0C000598 */  jal        camSetFar
    /* 22F4 800016F4 2405003C */   addiu     $a1, $zero, 0x3C
    /* 22F8 800016F8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 22FC 800016FC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 2300 80001700 03E00008 */  jr         $ra
    /* 2304 80001704 00000000 */   nop
endlabel camSetFarDefault

/* DKR 89% (cam_reset_fov). */
glabel camSetFovDefault
    /* 2308 80001708 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 230C 8000170C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 2310 80001710 3C018009 */  lui        $at, %hi(D_8008C510)
    /* 2314 80001714 C424C510 */  lwc1       $f4, %lo(D_8008C510)($at)
    /* 2318 80001718 3C018009 */  lui        $at, %hi(D_8008C514)
    /* 231C 8000171C C426C514 */  lwc1       $f6, %lo(D_8008C514)($at)
    /* 2320 80001720 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 2324 80001724 44814000 */  mtc1       $at, $f8
    /* 2328 80001728 3C04800A */  lui        $a0, %hi(D_800A6AE8)
    /* 232C 8000172C 3C05800A */  lui        $a1, %hi(D_800A6A58)
    /* 2330 80001730 3C073FAA */  lui        $a3, (0x3FAAAAAB >> 16)
    /* 2334 80001734 34E7AAAB */  ori        $a3, $a3, (0x3FAAAAAB & 0xFFFF)
    /* 2338 80001738 24A56A58 */  addiu      $a1, $a1, %lo(D_800A6A58)
    /* 233C 8000173C 24846AE8 */  addiu      $a0, $a0, %lo(D_800A6AE8)
    /* 2340 80001740 3C064270 */  lui        $a2, (0x42700000 >> 16)
    /* 2344 80001744 E7A40010 */  swc1       $f4, 0x10($sp)
    /* 2348 80001748 E7A60014 */  swc1       $f6, 0x14($sp)
    /* 234C 8000174C 0C017954 */  jal        mtxfPerspective
    /* 2350 80001750 E7A80018 */   swc1      $f8, 0x18($sp)
    /* 2354 80001754 3C04800A */  lui        $a0, %hi(D_800A6AE8)
    /* 2358 80001758 3C05800A */  lui        $a1, %hi(D_800A6BA8)
    /* 235C 8000175C 24A56BA8 */  addiu      $a1, $a1, %lo(D_800A6BA8)
    /* 2360 80001760 0C0054A6 */  jal        mtxfToMtx
    /* 2364 80001764 24846AE8 */   addiu     $a0, $a0, %lo(D_800A6AE8)
    /* 2368 80001768 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 236C 8000176C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 2370 80001770 03E00008 */  jr         $ra
    /* 2374 80001774 00000000 */   nop
endlabel camSetFovDefault

/* returns the matrix of the object the camera rides on times view-projection (D_800A6C68) */
glabel camGetCarrierMatrix
    /* 2378 80001778 3C02800A */  lui        $v0, %hi(D_800A6C68)
    /* 237C 8000177C 24426C68 */  addiu      $v0, $v0, %lo(D_800A6C68)
    /* 2380 80001780 03E00008 */  jr         $ra
    /* 2384 80001784 00000000 */   nop
endlabel camGetCarrierMatrix

/* returns the screen layout number */
glabel camGetLayout
    /* 2388 80001788 3C02800A */  lui        $v0, %hi(D_800A66F8)
    /* 238C 8000178C 8C4266F8 */  lw         $v0, %lo(D_800A66F8)($v0)
    /* 2390 80001790 03E00008 */  jr         $ra
    /* 2394 80001794 00000000 */   nop
endlabel camGetLayout

/* returns the number of the active camera */
glabel camGetActiveNo
    /* 2398 80001798 3C02800A */  lui        $v0, %hi(D_800A66FC)
    /* 239C 8000179C 8C4266FC */  lw         $v0, %lo(D_800A66FC)($v0)
    /* 23A0 800017A0 03E00008 */  jr         $ra
    /* 23A4 800017A4 00000000 */   nop
endlabel camGetActiveNo

/* DKR 77% (camera_init_tracks_menu). */
glabel camInit
    /* 23A8 800017A8 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 23AC 800017AC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 23B0 800017B0 AFA40030 */  sw         $a0, 0x30($sp)
    /* 23B4 800017B4 AFA50034 */  sw         $a1, 0x34($sp)
    /* 23B8 800017B8 0C000697 */  jal        camSetLayout
    /* 23BC 800017BC 00002025 */   or        $a0, $zero, $zero
    /* 23C0 800017C0 0C0006C6 */  jal        camSetActive
    /* 23C4 800017C4 00002025 */   or        $a0, $zero, $zero
    /* 23C8 800017C8 0C000E00 */  jal        camGetView
    /* 23CC 800017CC 00000000 */   nop
    /* 23D0 800017D0 844E0000 */  lh         $t6, 0x0($v0)
    /* 23D4 800017D4 44800000 */  mtc1       $zero, $f0
    /* 23D8 800017D8 24088000 */  addiu      $t0, $zero, -0x8000
    /* 23DC 800017DC A7AE002A */  sh         $t6, 0x2A($sp)
    /* 23E0 800017E0 844F0002 */  lh         $t7, 0x2($v0)
    /* 23E4 800017E4 A7AF0028 */  sh         $t7, 0x28($sp)
    /* 23E8 800017E8 84580004 */  lh         $t8, 0x4($v0)
    /* 23EC 800017EC A7B80026 */  sh         $t8, 0x26($sp)
    /* 23F0 800017F0 C444000C */  lwc1       $f4, 0xC($v0)
    /* 23F4 800017F4 E7A40020 */  swc1       $f4, 0x20($sp)
    /* 23F8 800017F8 C4460010 */  lwc1       $f6, 0x10($v0)
    /* 23FC 800017FC E7A6001C */  swc1       $f6, 0x1C($sp)
    /* 2400 80001800 C4480014 */  lwc1       $f8, 0x14($v0)
    /* 2404 80001804 E7A80018 */  swc1       $f8, 0x18($sp)
    /* 2408 80001808 8459005A */  lh         $t9, 0x5A($v0)
    /* 240C 8000180C A7B90024 */  sh         $t9, 0x24($sp)
    /* 2410 80001810 A4400004 */  sh         $zero, 0x4($v0)
    /* 2414 80001814 A4400002 */  sh         $zero, 0x2($v0)
    /* 2418 80001818 A4480000 */  sh         $t0, 0x0($v0)
    /* 241C 8000181C A440005A */  sh         $zero, 0x5A($v0)
    /* 2420 80001820 E440000C */  swc1       $f0, 0xC($v0)
    /* 2424 80001824 E4400010 */  swc1       $f0, 0x10($v0)
    /* 2428 80001828 E4400014 */  swc1       $f0, 0x14($v0)
    /* 242C 8000182C AFA2002C */  sw         $v0, 0x2C($sp)
    /* 2430 80001830 8FA50034 */  lw         $a1, 0x34($sp)
    /* 2434 80001834 0C000868 */  jal        camApply
    /* 2438 80001838 8FA40030 */   lw        $a0, 0x30($sp)
    /* 243C 8000183C 8FA3002C */  lw         $v1, 0x2C($sp)
    /* 2440 80001840 87A90024 */  lh         $t1, 0x24($sp)
    /* 2444 80001844 A469005A */  sh         $t1, 0x5A($v1)
    /* 2448 80001848 87AA002A */  lh         $t2, 0x2A($sp)
    /* 244C 8000184C A46A0000 */  sh         $t2, 0x0($v1)
    /* 2450 80001850 87AB0028 */  lh         $t3, 0x28($sp)
    /* 2454 80001854 A46B0002 */  sh         $t3, 0x2($v1)
    /* 2458 80001858 87AC0026 */  lh         $t4, 0x26($sp)
    /* 245C 8000185C A46C0004 */  sh         $t4, 0x4($v1)
    /* 2460 80001860 C7AA0020 */  lwc1       $f10, 0x20($sp)
    /* 2464 80001864 E46A000C */  swc1       $f10, 0xC($v1)
    /* 2468 80001868 C7B0001C */  lwc1       $f16, 0x1C($sp)
    /* 246C 8000186C E4700010 */  swc1       $f16, 0x10($v1)
    /* 2470 80001870 C7B20018 */  lwc1       $f18, 0x18($sp)
    /* 2474 80001874 E4720014 */  swc1       $f18, 0x14($v1)
    /* 2478 80001878 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 247C 8000187C 03E00008 */  jr         $ra
    /* 2480 80001880 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel camInit

/* DKR 68% (get_distance_to_active_camera). */
glabel camDistanceToActive
    /* 2484 80001884 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 2488 80001888 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 248C 8000188C E7AC0018 */  swc1       $f12, 0x18($sp)
    /* 2490 80001890 E7AE001C */  swc1       $f14, 0x1C($sp)
    /* 2494 80001894 AFA60020 */  sw         $a2, 0x20($sp)
    /* 2498 80001898 3C0E800A */  lui        $t6, %hi(D_800A6729)
    /* 249C 8000189C 81CE6729 */  lb         $t6, %lo(D_800A6729)($t6)
    /* 24A0 800018A0 3C03800A */  lui        $v1, %hi(D_800A66FC)
    /* 24A4 800018A4 8C6366FC */  lw         $v1, %lo(D_800A66FC)($v1)
    /* 24A8 800018A8 11C00002 */  beqz       $t6, .L800018B4
    /* 24AC 800018AC 3C18800A */   lui       $t8, %hi(D_800A6278)
    /* 24B0 800018B0 24630004 */  addiu      $v1, $v1, 0x4
  .L800018B4:
    /* 24B4 800018B4 00037880 */  sll        $t7, $v1, 2
    /* 24B8 800018B8 01E37823 */  subu       $t7, $t7, $v1
    /* 24BC 800018BC 000F7940 */  sll        $t7, $t7, 5
    /* 24C0 800018C0 27186278 */  addiu      $t8, $t8, %lo(D_800A6278)
    /* 24C4 800018C4 01F81021 */  addu       $v0, $t7, $t8
    /* 24C8 800018C8 C44A000C */  lwc1       $f10, 0xC($v0)
    /* 24CC 800018CC C7A80018 */  lwc1       $f8, 0x18($sp)
    /* 24D0 800018D0 C4460014 */  lwc1       $f6, 0x14($v0)
    /* 24D4 800018D4 C4520010 */  lwc1       $f18, 0x10($v0)
    /* 24D8 800018D8 460A4081 */  sub.s      $f2, $f8, $f10
    /* 24DC 800018DC C7A40020 */  lwc1       $f4, 0x20($sp)
    /* 24E0 800018E0 C7B0001C */  lwc1       $f16, 0x1C($sp)
    /* 24E4 800018E4 46062001 */  sub.s      $f0, $f4, $f6
    /* 24E8 800018E8 46021102 */  mul.s      $f4, $f2, $f2
    /* 24EC 800018EC 46128381 */  sub.s      $f14, $f16, $f18
    /* 24F0 800018F0 460E7182 */  mul.s      $f6, $f14, $f14
    /* 24F4 800018F4 46062200 */  add.s      $f8, $f4, $f6
    /* 24F8 800018F8 46000282 */  mul.s      $f10, $f0, $f0
    /* 24FC 800018FC 0C01F3F4 */  jal        sqrtf
    /* 2500 80001900 46085300 */   add.s     $f12, $f10, $f8
    /* 2504 80001904 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 2508 80001908 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 250C 8000190C 03E00008 */  jr         $ra
    /* 2510 80001910 00000000 */   nop
endlabel camDistanceToActive

/* Start position and angles of a camera. */
glabel camSetPlace
    /* 2514 80001914 44800000 */  mtc1       $zero, $f0
    /* 2518 80001918 240300B6 */  addiu      $v1, $zero, 0xB6
    /* 251C 8000191C 00E30019 */  multu      $a3, $v1
    /* 2520 80001920 8FA80010 */  lw         $t0, 0x10($sp)
    /* 2524 80001924 3C0E800A */  lui        $t6, %hi(D_800A66FC)
    /* 2528 80001928 8DCE66FC */  lw         $t6, %lo(D_800A66FC)($t6)
    /* 252C 8000192C 8FAA0014 */  lw         $t2, 0x14($sp)
    /* 2530 80001930 3C18800A */  lui        $t8, %hi(D_800A6278)
    /* 2534 80001934 000E7880 */  sll        $t7, $t6, 2
    /* 2538 80001938 01EE7823 */  subu       $t7, $t7, $t6
    /* 253C 8000193C 000F7940 */  sll        $t7, $t7, 5
    /* 2540 80001940 27186278 */  addiu      $t8, $t8, %lo(D_800A6278)
    /* 2544 80001944 0000C812 */  mflo       $t9
    /* 2548 80001948 01F81021 */  addu       $v0, $t7, $t8
    /* 254C 8000194C 44842000 */  mtc1       $a0, $f4
    /* 2550 80001950 01030019 */  multu      $t0, $v1
    /* 2554 80001954 44854000 */  mtc1       $a1, $f8
    /* 2558 80001958 44868000 */  mtc1       $a2, $f16
    /* 255C 8000195C 468021A0 */  cvt.s.w    $f6, $f4
    /* 2560 80001960 3C014270 */  lui        $at, (0x42700000 >> 16)
    /* 2564 80001964 44812000 */  mtc1       $at, $f4
    /* 2568 80001968 A4590004 */  sh         $t9, 0x4($v0)
    /* 256C 8000196C E4400020 */  swc1       $f0, 0x20($v0)
    /* 2570 80001970 468042A0 */  cvt.s.w    $f10, $f8
    /* 2574 80001974 E446000C */  swc1       $f6, 0xC($v0)
    /* 2578 80001978 00004812 */  mflo       $t1
    /* 257C 8000197C A4490002 */  sh         $t1, 0x2($v0)
    /* 2580 80001980 E4400024 */  swc1       $f0, 0x24($v0)
    /* 2584 80001984 01430019 */  multu      $t2, $v1
    /* 2588 80001988 468084A0 */  cvt.s.w    $f18, $f16
    /* 258C 8000198C E44A0010 */  swc1       $f10, 0x10($v0)
    /* 2590 80001990 E4400028 */  swc1       $f0, 0x28($v0)
    /* 2594 80001994 E440002C */  swc1       $f0, 0x2C($v0)
    /* 2598 80001998 AC400040 */  sw         $zero, 0x40($v0)
    /* 259C 8000199C A440005A */  sh         $zero, 0x5A($v0)
    /* 25A0 800019A0 E4520014 */  swc1       $f18, 0x14($v0)
    /* 25A4 800019A4 E4440018 */  swc1       $f4, 0x18($v0)
    /* 25A8 800019A8 00005812 */  mflo       $t3
    /* 25AC 800019AC A44B0000 */  sh         $t3, 0x0($v0)
    /* 25B0 800019B0 00000000 */  nop
    /* 25B4 800019B4 03E00008 */  jr         $ra
    /* 25B8 800019B8 00000000 */   nop
endlabel camSetPlace

/* Position and angles for the second set of cameras (4 to 7) that a scene uses. */
glabel camSetOverride
    /* 25BC 800019BC 44856000 */  mtc1       $a1, $f12
    /* 25C0 800019C0 44867000 */  mtc1       $a2, $f14
    /* 25C4 800019C4 AFA7000C */  sw         $a3, 0xC($sp)
    /* 25C8 800019C8 24840004 */  addiu      $a0, $a0, 0x4
    /* 25CC 800019CC 00047080 */  sll        $t6, $a0, 2
    /* 25D0 800019D0 01C47023 */  subu       $t6, $t6, $a0
    /* 25D4 800019D4 3C0F800A */  lui        $t7, %hi(D_800A6278)
    /* 25D8 800019D8 25EF6278 */  addiu      $t7, $t7, %lo(D_800A6278)
    /* 25DC 800019DC 000E7140 */  sll        $t6, $t6, 5
    /* 25E0 800019E0 01CF1021 */  addu       $v0, $t6, $t7
    /* 25E4 800019E4 C7A4000C */  lwc1       $f4, 0xC($sp)
    /* 25E8 800019E8 87B80012 */  lh         $t8, 0x12($sp)
    /* 25EC 800019EC 87B90016 */  lh         $t9, 0x16($sp)
    /* 25F0 800019F0 87A8001A */  lh         $t0, 0x1A($sp)
    /* 25F4 800019F4 28810008 */  slti       $at, $a0, 0x8
    /* 25F8 800019F8 A440005A */  sh         $zero, 0x5A($v0)
    /* 25FC 800019FC E44C000C */  swc1       $f12, 0xC($v0)
    /* 2600 80001A00 E44E0010 */  swc1       $f14, 0x10($v0)
    /* 2604 80001A04 E4440014 */  swc1       $f4, 0x14($v0)
    /* 2608 80001A08 A4580000 */  sh         $t8, 0x0($v0)
    /* 260C 80001A0C A4590002 */  sh         $t9, 0x2($v0)
    /* 2610 80001A10 10200004 */  beqz       $at, .L80001A24
    /* 2614 80001A14 A4480004 */   sh        $t0, 0x4($v0)
    /* 2618 80001A18 24090001 */  addiu      $t1, $zero, 0x1
    /* 261C 80001A1C 3C01800A */  lui        $at, %hi(D_800A6728)
    /* 2620 80001A20 A0296728 */  sb         $t1, %lo(D_800A6728)($at)
  .L80001A24:
    /* 2624 80001A24 03E00008 */  jr         $ra
    /* 2628 80001A28 00000000 */   nop
endlabel camSetOverride

/* returns the flag of the camera override */
glabel camOverrideIsOn
    /* 262C 80001A2C 3C02800A */  lui        $v0, %hi(D_800A6729)
    /* 2630 80001A30 80426729 */  lb         $v0, %lo(D_800A6729)($v0)
    /* 2634 80001A34 03E00008 */  jr         $ra
    /* 2638 80001A38 00000000 */   nop
endlabel camOverrideIsOn

/* Takes over the request of camSetOverride for this frame. */
glabel camUpdateOverride
    /* 263C 80001A3C 3C02800A */  lui        $v0, %hi(D_800A6728)
    /* 2640 80001A40 24426728 */  addiu      $v0, $v0, %lo(D_800A6728)
    /* 2644 80001A44 804E0000 */  lb         $t6, 0x0($v0)
    /* 2648 80001A48 3C01800A */  lui        $at, %hi(D_800A6729)
    /* 264C 80001A4C A02E6729 */  sb         $t6, %lo(D_800A6729)($at)
    /* 2650 80001A50 A0400000 */  sb         $zero, 0x0($v0)
    /* 2654 80001A54 03E00008 */  jr         $ra
    /* 2658 80001A58 00000000 */   nop
endlabel camUpdateOverride

/* DKR 80%. */
glabel camSetLayout
    /* 265C 80001A5C 04800006 */  bltz       $a0, .L80001A78
    /* 2660 80001A60 28810004 */   slti      $at, $a0, 0x4
    /* 2664 80001A64 10200004 */  beqz       $at, .L80001A78
    /* 2668 80001A68 3C03800A */   lui       $v1, %hi(D_800A66F8)
    /* 266C 80001A6C 246366F8 */  addiu      $v1, $v1, %lo(D_800A66F8)
    /* 2670 80001A70 10000004 */  b          .L80001A84
    /* 2674 80001A74 AC640000 */   sw        $a0, 0x0($v1)
  .L80001A78:
    /* 2678 80001A78 3C03800A */  lui        $v1, %hi(D_800A66F8)
    /* 267C 80001A7C 246366F8 */  addiu      $v1, $v1, %lo(D_800A66F8)
    /* 2680 80001A80 AC600000 */  sw         $zero, 0x0($v1)
  .L80001A84:
    /* 2684 80001A84 8C620000 */  lw         $v0, 0x0($v1)
    /* 2688 80001A88 240E0001 */  addiu      $t6, $zero, 0x1
    /* 268C 80001A8C 3C01800A */  lui        $at, %hi(D_800A6700)
    /* 2690 80001A90 1040000C */  beqz       $v0, .L80001AC4
    /* 2694 80001A94 3C03800A */   lui       $v1, %hi(D_800A6700)
    /* 2698 80001A98 24010001 */  addiu      $at, $zero, 0x1
    /* 269C 80001A9C 1041000B */  beq        $v0, $at, .L80001ACC
    /* 26A0 80001AA0 240F0002 */   addiu     $t7, $zero, 0x2
    /* 26A4 80001AA4 24010002 */  addiu      $at, $zero, 0x2
    /* 26A8 80001AA8 1041000B */  beq        $v0, $at, .L80001AD8
    /* 26AC 80001AAC 24180003 */   addiu     $t8, $zero, 0x3
    /* 26B0 80001AB0 24010003 */  addiu      $at, $zero, 0x3
    /* 26B4 80001AB4 1041000B */  beq        $v0, $at, .L80001AE4
    /* 26B8 80001AB8 24190004 */   addiu     $t9, $zero, 0x4
    /* 26BC 80001ABC 1000000B */  b          .L80001AEC
    /* 26C0 80001AC0 00000000 */   nop
  .L80001AC4:
    /* 26C4 80001AC4 10000009 */  b          .L80001AEC
    /* 26C8 80001AC8 AC2E6700 */   sw        $t6, %lo(D_800A6700)($at)
  .L80001ACC:
    /* 26CC 80001ACC 3C01800A */  lui        $at, %hi(D_800A6700)
    /* 26D0 80001AD0 10000006 */  b          .L80001AEC
    /* 26D4 80001AD4 AC2F6700 */   sw        $t7, %lo(D_800A6700)($at)
  .L80001AD8:
    /* 26D8 80001AD8 3C01800A */  lui        $at, %hi(D_800A6700)
    /* 26DC 80001ADC 10000003 */  b          .L80001AEC
    /* 26E0 80001AE0 AC386700 */   sw        $t8, %lo(D_800A6700)($at)
  .L80001AE4:
    /* 26E4 80001AE4 3C01800A */  lui        $at, %hi(D_800A6700)
    /* 26E8 80001AE8 AC396700 */  sw         $t9, %lo(D_800A6700)($at)
  .L80001AEC:
    /* 26EC 80001AEC 3C02800A */  lui        $v0, %hi(D_800A66FC)
    /* 26F0 80001AF0 244266FC */  addiu      $v0, $v0, %lo(D_800A66FC)
    /* 26F4 80001AF4 8C480000 */  lw         $t0, 0x0($v0)
    /* 26F8 80001AF8 8C636700 */  lw         $v1, %lo(D_800A6700)($v1)
    /* 26FC 80001AFC 0103082A */  slt        $at, $t0, $v1
    /* 2700 80001B00 54200003 */  bnel       $at, $zero, .L80001B10
    /* 2704 80001B04 00601025 */   or        $v0, $v1, $zero
    /* 2708 80001B08 AC400000 */  sw         $zero, 0x0($v0)
    /* 270C 80001B0C 00601025 */  or         $v0, $v1, $zero
  .L80001B10:
    /* 2710 80001B10 03E00008 */  jr         $ra
    /* 2714 80001B14 00000000 */   nop
endlabel camSetLayout

/* DKR 100% (set_active_camera). */
glabel camSetActive
    /* 2718 80001B18 04800005 */  bltz       $a0, .L80001B30
    /* 271C 80001B1C 28810004 */   slti      $at, $a0, 0x4
    /* 2720 80001B20 10200003 */  beqz       $at, .L80001B30
    /* 2724 80001B24 3C01800A */   lui       $at, %hi(D_800A66FC)
    /* 2728 80001B28 03E00008 */  jr         $ra
    /* 272C 80001B2C AC2466FC */   sw        $a0, %lo(D_800A66FC)($at)
  .L80001B30:
    /* 2730 80001B30 3C01800A */  lui        $at, %hi(D_800A66FC)
    /* 2734 80001B34 AC2066FC */  sw         $zero, %lo(D_800A66FC)($at)
    /* 2738 80001B38 03E00008 */  jr         $ra
    /* 273C 80001B3C 00000000 */   nop
endlabel camSetActive

/* Turns the asked screen areas into viewports. */
glabel camUpdateUserViews
    /* 2740 80001B40 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 2744 80001B44 3C048009 */  lui        $a0, %hi(D_8008C600)
    /* 2748 80001B48 2484C600 */  addiu      $a0, $a0, %lo(D_8008C600)
    /* 274C 80001B4C AFB00004 */  sw         $s0, 0x4($sp)
    /* 2750 80001B50 8C8E0000 */  lw         $t6, 0x0($a0)
    /* 2754 80001B54 240F0001 */  addiu      $t7, $zero, 0x1
    /* 2758 80001B58 3C038009 */  lui        $v1, %hi(D_8008C530)
    /* 275C 80001B5C 3C0D8009 */  lui        $t5, %hi(D_8008C618)
    /* 2760 80001B60 01EEC023 */  subu       $t8, $t7, $t6
    /* 2764 80001B64 AC980000 */  sw         $t8, 0x0($a0)
    /* 2768 80001B68 25ADC618 */  addiu      $t5, $t5, %lo(D_8008C618)
    /* 276C 80001B6C 2463C530 */  addiu      $v1, $v1, %lo(D_8008C530)
    /* 2770 80001B70 00001025 */  or         $v0, $zero, $zero
    /* 2774 80001B74 24100004 */  addiu      $s0, $zero, 0x4
    /* 2778 80001B78 240CFFF9 */  addiu      $t4, $zero, -0x7
    /* 277C 80001B7C 240BFFFE */  addiu      $t3, $zero, -0x2
  .L80001B80:
    /* 2780 80001B80 8C640030 */  lw         $a0, 0x30($v1)
    /* 2784 80001B84 30990004 */  andi       $t9, $a0, 0x4
    /* 2788 80001B88 13200005 */  beqz       $t9, .L80001BA0
    /* 278C 80001B8C 308E0002 */   andi      $t6, $a0, 0x2
    /* 2790 80001B90 008B7824 */  and        $t7, $a0, $t3
    /* 2794 80001B94 AC6F0030 */  sw         $t7, 0x30($v1)
    /* 2798 80001B98 10000005 */  b          .L80001BB0
    /* 279C 80001B9C 01E02025 */   or        $a0, $t7, $zero
  .L80001BA0:
    /* 27A0 80001BA0 11C00003 */  beqz       $t6, .L80001BB0
    /* 27A4 80001BA4 34980001 */   ori       $t8, $a0, 0x1
    /* 27A8 80001BA8 AC780030 */  sw         $t8, 0x30($v1)
    /* 27AC 80001BAC 03002025 */  or         $a0, $t8, $zero
  .L80001BB0:
    /* 27B0 80001BB0 008CC824 */  and        $t9, $a0, $t4
    /* 27B4 80001BB4 332F0001 */  andi       $t7, $t9, 0x1
    /* 27B8 80001BB8 AC790030 */  sw         $t9, 0x30($v1)
    /* 27BC 80001BBC 11E00042 */  beqz       $t7, .L80001CC8
    /* 27C0 80001BC0 03202025 */   or        $a0, $t9, $zero
    /* 27C4 80001BC4 3C0E8009 */  lui        $t6, %hi(D_8008C600)
    /* 27C8 80001BC8 8DCEC600 */  lw         $t6, %lo(D_8008C600)($t6)
    /* 27CC 80001BCC 33390008 */  andi       $t9, $t9, 0x8
    /* 27D0 80001BD0 000EC080 */  sll        $t8, $t6, 2
    /* 27D4 80001BD4 030EC021 */  addu       $t8, $t8, $t6
    /* 27D8 80001BD8 00584821 */  addu       $t1, $v0, $t8
    /* 27DC 80001BDC 17200009 */  bnez       $t9, .L80001C04
    /* 27E0 80001BE0 2529000A */   addiu     $t1, $t1, 0xA
    /* 27E4 80001BE4 8C660000 */  lw         $a2, 0x0($v1)
    /* 27E8 80001BE8 8C6E0008 */  lw         $t6, 0x8($v1)
    /* 27EC 80001BEC 00067880 */  sll        $t7, $a2, 2
    /* 27F0 80001BF0 01C6C023 */  subu       $t8, $t6, $a2
    /* 27F4 80001BF4 27190001 */  addiu      $t9, $t8, 0x1
    /* 27F8 80001BF8 00197040 */  sll        $t6, $t9, 1
    /* 27FC 80001BFC 10000004 */  b          .L80001C10
    /* 2800 80001C00 01EE2821 */   addu      $a1, $t7, $t6
  .L80001C04:
    /* 2804 80001C04 8C650010 */  lw         $a1, 0x10($v1)
    /* 2808 80001C08 0005C080 */  sll        $t8, $a1, 2
    /* 280C 80001C0C 03002825 */  or         $a1, $t8, $zero
  .L80001C10:
    /* 2810 80001C10 30990010 */  andi       $t9, $a0, 0x10
    /* 2814 80001C14 5720000A */  bnel       $t9, $zero, .L80001C40
    /* 2818 80001C18 8C660014 */   lw        $a2, 0x14($v1)
    /* 281C 80001C1C 8C670004 */  lw         $a3, 0x4($v1)
    /* 2820 80001C20 8C6E000C */  lw         $t6, 0xC($v1)
    /* 2824 80001C24 00077880 */  sll        $t7, $a3, 2
    /* 2828 80001C28 01C7C023 */  subu       $t8, $t6, $a3
    /* 282C 80001C2C 27190001 */  addiu      $t9, $t8, 0x1
    /* 2830 80001C30 00197040 */  sll        $t6, $t9, 1
    /* 2834 80001C34 10000004 */  b          .L80001C48
    /* 2838 80001C38 01EE3021 */   addu      $a2, $t7, $t6
    /* 283C 80001C3C 8C660014 */  lw         $a2, 0x14($v1)
  .L80001C40:
    /* 2840 80001C40 0006C080 */  sll        $t8, $a2, 2
    /* 2844 80001C44 03003025 */  or         $a2, $t8, $zero
  .L80001C48:
    /* 2848 80001C48 30990020 */  andi       $t9, $a0, 0x20
    /* 284C 80001C4C 57200009 */  bnel       $t9, $zero, .L80001C74
    /* 2850 80001C50 8C670018 */   lw        $a3, 0x18($v1)
    /* 2854 80001C54 8C6F0008 */  lw         $t7, 0x8($v1)
    /* 2858 80001C58 8C6E0000 */  lw         $t6, 0x0($v1)
    /* 285C 80001C5C 01EE3823 */  subu       $a3, $t7, $t6
    /* 2860 80001C60 24E70001 */  addiu      $a3, $a3, 0x1
    /* 2864 80001C64 0007C040 */  sll        $t8, $a3, 1
    /* 2868 80001C68 10000004 */  b          .L80001C7C
    /* 286C 80001C6C 03003825 */   or        $a3, $t8, $zero
    /* 2870 80001C70 8C670018 */  lw         $a3, 0x18($v1)
  .L80001C74:
    /* 2874 80001C74 0007C840 */  sll        $t9, $a3, 1
    /* 2878 80001C78 03203825 */  or         $a3, $t9, $zero
  .L80001C7C:
    /* 287C 80001C7C 308F0040 */  andi       $t7, $a0, 0x40
    /* 2880 80001C80 55E00009 */  bnel       $t7, $zero, .L80001CA8
    /* 2884 80001C84 8C64001C */   lw        $a0, 0x1C($v1)
    /* 2888 80001C88 8C6E000C */  lw         $t6, 0xC($v1)
    /* 288C 80001C8C 8C780004 */  lw         $t8, 0x4($v1)
    /* 2890 80001C90 01D82023 */  subu       $a0, $t6, $t8
    /* 2894 80001C94 24840001 */  addiu      $a0, $a0, 0x1
    /* 2898 80001C98 0004C840 */  sll        $t9, $a0, 1
    /* 289C 80001C9C 10000004 */  b          .L80001CB0
    /* 28A0 80001CA0 03202025 */   or        $a0, $t9, $zero
    /* 28A4 80001CA4 8C64001C */  lw         $a0, 0x1C($v1)
  .L80001CA8:
    /* 28A8 80001CA8 00047840 */  sll        $t7, $a0, 1
    /* 28AC 80001CAC 01E02025 */  or         $a0, $t7, $zero
  .L80001CB0:
    /* 28B0 80001CB0 00097100 */  sll        $t6, $t1, 4
    /* 28B4 80001CB4 01AE5021 */  addu       $t2, $t5, $t6
    /* 28B8 80001CB8 A5450008 */  sh         $a1, 0x8($t2)
    /* 28BC 80001CBC A546000A */  sh         $a2, 0xA($t2)
    /* 28C0 80001CC0 A5470000 */  sh         $a3, 0x0($t2)
    /* 28C4 80001CC4 A5440002 */  sh         $a0, 0x2($t2)
  .L80001CC8:
    /* 28C8 80001CC8 24420001 */  addiu      $v0, $v0, 0x1
    /* 28CC 80001CCC 1450FFAC */  bne        $v0, $s0, .L80001B80
    /* 28D0 80001CD0 24630034 */   addiu     $v1, $v1, 0x34
    /* 28D4 80001CD4 8FB00004 */  lw         $s0, 0x4($sp)
    /* 28D8 80001CD8 03E00008 */  jr         $ra
    /* 28DC 80001CDC 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel camUpdateUserViews

/* DKR 87%. */
glabel camEnableUserView
    /* 28E0 80001CE0 10A0000D */  beqz       $a1, .L80001D18
    /* 28E4 80001CE4 00044080 */   sll       $t0, $a0, 2
    /* 28E8 80001CE8 00047080 */  sll        $t6, $a0, 2
    /* 28EC 80001CEC 01C47023 */  subu       $t6, $t6, $a0
    /* 28F0 80001CF0 000E7080 */  sll        $t6, $t6, 2
    /* 28F4 80001CF4 01C47021 */  addu       $t6, $t6, $a0
    /* 28F8 80001CF8 3C0F8009 */  lui        $t7, %hi(D_8008C530)
    /* 28FC 80001CFC 25EFC530 */  addiu      $t7, $t7, %lo(D_8008C530)
    /* 2900 80001D00 000E7080 */  sll        $t6, $t6, 2
    /* 2904 80001D04 01CF1021 */  addu       $v0, $t6, $t7
    /* 2908 80001D08 8C580030 */  lw         $t8, 0x30($v0)
    /* 290C 80001D0C 37190001 */  ori        $t9, $t8, 0x1
    /* 2910 80001D10 1000000B */  b          .L80001D40
    /* 2914 80001D14 AC590030 */   sw        $t9, 0x30($v0)
  .L80001D18:
    /* 2918 80001D18 01044023 */  subu       $t0, $t0, $a0
    /* 291C 80001D1C 00084080 */  sll        $t0, $t0, 2
    /* 2920 80001D20 01044021 */  addu       $t0, $t0, $a0
    /* 2924 80001D24 3C098009 */  lui        $t1, %hi(D_8008C530)
    /* 2928 80001D28 2529C530 */  addiu      $t1, $t1, %lo(D_8008C530)
    /* 292C 80001D2C 00084080 */  sll        $t0, $t0, 2
    /* 2930 80001D30 01091021 */  addu       $v0, $t0, $t1
    /* 2934 80001D34 8C4A0030 */  lw         $t2, 0x30($v0)
    /* 2938 80001D38 354B0002 */  ori        $t3, $t2, 0x2
    /* 293C 80001D3C AC4B0030 */  sw         $t3, 0x30($v0)
  .L80001D40:
    /* 2940 80001D40 8C4C0030 */  lw         $t4, 0x30($v0)
    /* 2944 80001D44 2401FFFB */  addiu      $at, $zero, -0x5
    /* 2948 80001D48 01816824 */  and        $t5, $t4, $at
    /* 294C 80001D4C AC4D0030 */  sw         $t5, 0x30($v0)
    /* 2950 80001D50 03E00008 */  jr         $ra
    /* 2954 80001D54 00000000 */   nop
endlabel camEnableUserView

/* DKR 92%. */
glabel camDisableUserView
    /* 2958 80001D58 10A0000E */  beqz       $a1, .L80001D94
    /* 295C 80001D5C 00044080 */   sll       $t0, $a0, 2
    /* 2960 80001D60 00047080 */  sll        $t6, $a0, 2
    /* 2964 80001D64 01C47023 */  subu       $t6, $t6, $a0
    /* 2968 80001D68 000E7080 */  sll        $t6, $t6, 2
    /* 296C 80001D6C 01C47021 */  addu       $t6, $t6, $a0
    /* 2970 80001D70 3C0F8009 */  lui        $t7, %hi(D_8008C530)
    /* 2974 80001D74 25EFC530 */  addiu      $t7, $t7, %lo(D_8008C530)
    /* 2978 80001D78 000E7080 */  sll        $t6, $t6, 2
    /* 297C 80001D7C 01CF1021 */  addu       $v0, $t6, $t7
    /* 2980 80001D80 8C580030 */  lw         $t8, 0x30($v0)
    /* 2984 80001D84 2401FFFE */  addiu      $at, $zero, -0x2
    /* 2988 80001D88 0301C824 */  and        $t9, $t8, $at
    /* 298C 80001D8C 1000000B */  b          .L80001DBC
    /* 2990 80001D90 AC590030 */   sw        $t9, 0x30($v0)
  .L80001D94:
    /* 2994 80001D94 01044023 */  subu       $t0, $t0, $a0
    /* 2998 80001D98 00084080 */  sll        $t0, $t0, 2
    /* 299C 80001D9C 01044021 */  addu       $t0, $t0, $a0
    /* 29A0 80001DA0 3C098009 */  lui        $t1, %hi(D_8008C530)
    /* 29A4 80001DA4 2529C530 */  addiu      $t1, $t1, %lo(D_8008C530)
    /* 29A8 80001DA8 00084080 */  sll        $t0, $t0, 2
    /* 29AC 80001DAC 01091021 */  addu       $v0, $t0, $t1
    /* 29B0 80001DB0 8C4A0030 */  lw         $t2, 0x30($v0)
    /* 29B4 80001DB4 354B0004 */  ori        $t3, $t2, 0x4
    /* 29B8 80001DB8 AC4B0030 */  sw         $t3, 0x30($v0)
  .L80001DBC:
    /* 29BC 80001DBC 8C4C0030 */  lw         $t4, 0x30($v0)
    /* 29C0 80001DC0 2401FFFD */  addiu      $at, $zero, -0x3
    /* 29C4 80001DC4 01816824 */  and        $t5, $t4, $at
    /* 29C8 80001DC8 AC4D0030 */  sw         $t5, 0x30($v0)
    /* 29CC 80001DCC 03E00008 */  jr         $ra
    /* 29D0 80001DD0 00000000 */   nop
endlabel camDisableUserView

/* Bit 0 of the flags of one of the views. */
glabel camViewIsOn
    /* 29D4 80001DD4 00047080 */  sll        $t6, $a0, 2
    /* 29D8 80001DD8 01C47023 */  subu       $t6, $t6, $a0
    /* 29DC 80001DDC 000E7080 */  sll        $t6, $t6, 2
    /* 29E0 80001DE0 01C47021 */  addu       $t6, $t6, $a0
    /* 29E4 80001DE4 000E7080 */  sll        $t6, $t6, 2
    /* 29E8 80001DE8 3C028009 */  lui        $v0, %hi(D_8008C560)
    /* 29EC 80001DEC 004E1021 */  addu       $v0, $v0, $t6
    /* 29F0 80001DF0 8C42C560 */  lw         $v0, %lo(D_8008C560)($v0)
    /* 29F4 80001DF4 304F0001 */  andi       $t7, $v0, 0x1
    /* 29F8 80001DF8 01E01025 */  or         $v0, $t7, $zero
    /* 29FC 80001DFC 03E00008 */  jr         $ra
    /* 2A00 80001E00 00000000 */   nop
endlabel camViewIsOn

/* DKR 92% (viewport_menu_set). */
glabel camSetUserView
    /* 2A04 80001E04 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 2A08 80001E08 AFB00018 */  sw         $s0, 0x18($sp)
    /* 2A0C 80001E0C 00C08025 */  or         $s0, $a2, $zero
    /* 2A10 80001E10 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 2A14 80001E14 AFA40020 */  sw         $a0, 0x20($sp)
    /* 2A18 80001E18 AFA50024 */  sw         $a1, 0x24($sp)
    /* 2A1C 80001E1C 0C0175B2 */  jal        viGetSize
    /* 2A20 80001E20 AFA7002C */   sw        $a3, 0x2C($sp)
    /* 2A24 80001E24 8FA50024 */  lw         $a1, 0x24($sp)
    /* 2A28 80001E28 8FA7002C */  lw         $a3, 0x2C($sp)
    /* 2A2C 80001E2C 8FA80020 */  lw         $t0, 0x20($sp)
    /* 2A30 80001E30 8FA60030 */  lw         $a2, 0x30($sp)
    /* 2A34 80001E34 00E5082A */  slt        $at, $a3, $a1
    /* 2A38 80001E38 10200004 */  beqz       $at, .L80001E4C
    /* 2A3C 80001E3C 3044FFFF */   andi      $a0, $v0, 0xFFFF
    /* 2A40 80001E40 00A01825 */  or         $v1, $a1, $zero
    /* 2A44 80001E44 00E02825 */  or         $a1, $a3, $zero
    /* 2A48 80001E48 00603825 */  or         $a3, $v1, $zero
  .L80001E4C:
    /* 2A4C 80001E4C 00D0082A */  slt        $at, $a2, $s0
    /* 2A50 80001E50 10200003 */  beqz       $at, .L80001E60
    /* 2A54 80001E54 02001825 */   or        $v1, $s0, $zero
    /* 2A58 80001E58 00C08025 */  or         $s0, $a2, $zero
    /* 2A5C 80001E5C 00603025 */  or         $a2, $v1, $zero
  .L80001E60:
    /* 2A60 80001E60 00A4082A */  slt        $at, $a1, $a0
    /* 2A64 80001E64 10200008 */  beqz       $at, .L80001E88
    /* 2A68 80001E68 00087880 */   sll       $t7, $t0, 2
    /* 2A6C 80001E6C 04E00006 */  bltz       $a3, .L80001E88
    /* 2A70 80001E70 00021C03 */   sra       $v1, $v0, 16
    /* 2A74 80001E74 306EFFFF */  andi       $t6, $v1, 0xFFFF
    /* 2A78 80001E78 020E082A */  slt        $at, $s0, $t6
    /* 2A7C 80001E7C 10200002 */  beqz       $at, .L80001E88
    /* 2A80 80001E80 01C01825 */   or        $v1, $t6, $zero
    /* 2A84 80001E84 04C1000C */  bgez       $a2, .L80001EB8
  .L80001E88:
    /* 2A88 80001E88 01E87823 */   subu      $t7, $t7, $t0
    /* 2A8C 80001E8C 000F7880 */  sll        $t7, $t7, 2
    /* 2A90 80001E90 01E87821 */  addu       $t7, $t7, $t0
    /* 2A94 80001E94 3C188009 */  lui        $t8, %hi(D_8008C530)
    /* 2A98 80001E98 2718C530 */  addiu      $t8, $t8, %lo(D_8008C530)
    /* 2A9C 80001E9C 000F7880 */  sll        $t7, $t7, 2
    /* 2AA0 80001EA0 01F81021 */  addu       $v0, $t7, $t8
    /* 2AA4 80001EA4 AC400020 */  sw         $zero, 0x20($v0)
    /* 2AA8 80001EA8 AC400024 */  sw         $zero, 0x24($v0)
    /* 2AAC 80001EAC AC400028 */  sw         $zero, 0x28($v0)
    /* 2AB0 80001EB0 10000026 */  b          .L80001F4C
    /* 2AB4 80001EB4 AC40002C */   sw        $zero, 0x2C($v0)
  .L80001EB8:
    /* 2AB8 80001EB8 04A1000B */  bgez       $a1, .L80001EE8
    /* 2ABC 80001EBC 00E4082A */   slt       $at, $a3, $a0
    /* 2AC0 80001EC0 0008C880 */  sll        $t9, $t0, 2
    /* 2AC4 80001EC4 0328C823 */  subu       $t9, $t9, $t0
    /* 2AC8 80001EC8 0019C880 */  sll        $t9, $t9, 2
    /* 2ACC 80001ECC 0328C821 */  addu       $t9, $t9, $t0
    /* 2AD0 80001ED0 3C098009 */  lui        $t1, %hi(D_8008C530)
    /* 2AD4 80001ED4 2529C530 */  addiu      $t1, $t1, %lo(D_8008C530)
    /* 2AD8 80001ED8 0019C880 */  sll        $t9, $t9, 2
    /* 2ADC 80001EDC 03291021 */  addu       $v0, $t9, $t1
    /* 2AE0 80001EE0 1000000A */  b          .L80001F0C
    /* 2AE4 80001EE4 AC400020 */   sw        $zero, 0x20($v0)
  .L80001EE8:
    /* 2AE8 80001EE8 00085080 */  sll        $t2, $t0, 2
    /* 2AEC 80001EEC 01485023 */  subu       $t2, $t2, $t0
    /* 2AF0 80001EF0 000A5080 */  sll        $t2, $t2, 2
    /* 2AF4 80001EF4 01485021 */  addu       $t2, $t2, $t0
    /* 2AF8 80001EF8 3C0B8009 */  lui        $t3, %hi(D_8008C530)
    /* 2AFC 80001EFC 256BC530 */  addiu      $t3, $t3, %lo(D_8008C530)
    /* 2B00 80001F00 000A5080 */  sll        $t2, $t2, 2
    /* 2B04 80001F04 014B1021 */  addu       $v0, $t2, $t3
    /* 2B08 80001F08 AC450020 */  sw         $a1, 0x20($v0)
  .L80001F0C:
    /* 2B0C 80001F0C 06030004 */  bgezl      $s0, .L80001F20
    /* 2B10 80001F10 AC500024 */   sw        $s0, 0x24($v0)
    /* 2B14 80001F14 10000002 */  b          .L80001F20
    /* 2B18 80001F18 AC400024 */   sw        $zero, 0x24($v0)
    /* 2B1C 80001F1C AC500024 */  sw         $s0, 0x24($v0)
  .L80001F20:
    /* 2B20 80001F20 14200003 */  bnez       $at, .L80001F30
    /* 2B24 80001F24 248CFFFF */   addiu     $t4, $a0, -0x1
    /* 2B28 80001F28 10000002 */  b          .L80001F34
    /* 2B2C 80001F2C AC4C0028 */   sw        $t4, 0x28($v0)
  .L80001F30:
    /* 2B30 80001F30 AC470028 */  sw         $a3, 0x28($v0)
  .L80001F34:
    /* 2B34 80001F34 00C3082A */  slt        $at, $a2, $v1
    /* 2B38 80001F38 14200003 */  bnez       $at, .L80001F48
    /* 2B3C 80001F3C 246DFFFF */   addiu     $t5, $v1, -0x1
    /* 2B40 80001F40 10000002 */  b          .L80001F4C
    /* 2B44 80001F44 AC4D002C */   sw        $t5, 0x2C($v0)
  .L80001F48:
    /* 2B48 80001F48 AC46002C */  sw         $a2, 0x2C($v0)
  .L80001F4C:
    /* 2B4C 80001F4C AC450000 */  sw         $a1, 0x0($v0)
    /* 2B50 80001F50 AC470008 */  sw         $a3, 0x8($v0)
    /* 2B54 80001F54 AC500004 */  sw         $s0, 0x4($v0)
    /* 2B58 80001F58 AC46000C */  sw         $a2, 0xC($v0)
    /* 2B5C 80001F5C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 2B60 80001F60 8FB00018 */  lw         $s0, 0x18($sp)
    /* 2B64 80001F64 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 2B68 80001F68 03E00008 */  jr         $ra
    /* 2B6C 80001F6C 00000000 */   nop
endlabel camSetUserView

/* DKR 90%. */
glabel camSetViewportProperties
    /* 2B70 80001F70 34088000 */  ori        $t0, $zero, 0x8000
    /* 2B74 80001F74 10A8000E */  beq        $a1, $t0, .L80001FB0
    /* 2B78 80001F78 00044880 */   sll       $t1, $a0, 2
    /* 2B7C 80001F7C 00047080 */  sll        $t6, $a0, 2
    /* 2B80 80001F80 01C47023 */  subu       $t6, $t6, $a0
    /* 2B84 80001F84 000E7080 */  sll        $t6, $t6, 2
    /* 2B88 80001F88 01C47021 */  addu       $t6, $t6, $a0
    /* 2B8C 80001F8C 3C0F8009 */  lui        $t7, %hi(D_8008C530)
    /* 2B90 80001F90 25EFC530 */  addiu      $t7, $t7, %lo(D_8008C530)
    /* 2B94 80001F94 000E7080 */  sll        $t6, $t6, 2
    /* 2B98 80001F98 01CF1021 */  addu       $v0, $t6, $t7
    /* 2B9C 80001F9C 8C580030 */  lw         $t8, 0x30($v0)
    /* 2BA0 80001FA0 AC450010 */  sw         $a1, 0x10($v0)
    /* 2BA4 80001FA4 37190008 */  ori        $t9, $t8, 0x8
    /* 2BA8 80001FA8 1000000C */  b          .L80001FDC
    /* 2BAC 80001FAC AC590030 */   sw        $t9, 0x30($v0)
  .L80001FB0:
    /* 2BB0 80001FB0 01244823 */  subu       $t1, $t1, $a0
    /* 2BB4 80001FB4 00094880 */  sll        $t1, $t1, 2
    /* 2BB8 80001FB8 01244821 */  addu       $t1, $t1, $a0
    /* 2BBC 80001FBC 3C0A8009 */  lui        $t2, %hi(D_8008C530)
    /* 2BC0 80001FC0 254AC530 */  addiu      $t2, $t2, %lo(D_8008C530)
    /* 2BC4 80001FC4 00094880 */  sll        $t1, $t1, 2
    /* 2BC8 80001FC8 012A1021 */  addu       $v0, $t1, $t2
    /* 2BCC 80001FCC 8C4B0030 */  lw         $t3, 0x30($v0)
    /* 2BD0 80001FD0 2401FFF7 */  addiu      $at, $zero, -0x9
    /* 2BD4 80001FD4 01616024 */  and        $t4, $t3, $at
    /* 2BD8 80001FD8 AC4C0030 */  sw         $t4, 0x30($v0)
  .L80001FDC:
    /* 2BDC 80001FDC 50C80007 */  beql       $a2, $t0, .L80001FFC
    /* 2BE0 80001FE0 8C4F0030 */   lw        $t7, 0x30($v0)
    /* 2BE4 80001FE4 8C4D0030 */  lw         $t5, 0x30($v0)
    /* 2BE8 80001FE8 AC460010 */  sw         $a2, 0x10($v0)
    /* 2BEC 80001FEC 35AE0010 */  ori        $t6, $t5, 0x10
    /* 2BF0 80001FF0 10000005 */  b          .L80002008
    /* 2BF4 80001FF4 AC4E0030 */   sw        $t6, 0x30($v0)
    /* 2BF8 80001FF8 8C4F0030 */  lw         $t7, 0x30($v0)
  .L80001FFC:
    /* 2BFC 80001FFC 2401FFEF */  addiu      $at, $zero, -0x11
    /* 2C00 80002000 01E1C024 */  and        $t8, $t7, $at
    /* 2C04 80002004 AC580030 */  sw         $t8, 0x30($v0)
  .L80002008:
    /* 2C08 80002008 50E80007 */  beql       $a3, $t0, .L80002028
    /* 2C0C 8000200C 8C4A0030 */   lw        $t2, 0x30($v0)
    /* 2C10 80002010 8C590030 */  lw         $t9, 0x30($v0)
    /* 2C14 80002014 AC470018 */  sw         $a3, 0x18($v0)
    /* 2C18 80002018 37290020 */  ori        $t1, $t9, 0x20
    /* 2C1C 8000201C 10000005 */  b          .L80002034
    /* 2C20 80002020 AC490030 */   sw        $t1, 0x30($v0)
    /* 2C24 80002024 8C4A0030 */  lw         $t2, 0x30($v0)
  .L80002028:
    /* 2C28 80002028 2401FFDF */  addiu      $at, $zero, -0x21
    /* 2C2C 8000202C 01415824 */  and        $t3, $t2, $at
    /* 2C30 80002030 AC4B0030 */  sw         $t3, 0x30($v0)
  .L80002034:
    /* 2C34 80002034 8FA30010 */  lw         $v1, 0x10($sp)
    /* 2C38 80002038 50680007 */  beql       $v1, $t0, .L80002058
    /* 2C3C 8000203C 8C4E0030 */   lw        $t6, 0x30($v0)
    /* 2C40 80002040 8C4C0030 */  lw         $t4, 0x30($v0)
    /* 2C44 80002044 AC43001C */  sw         $v1, 0x1C($v0)
    /* 2C48 80002048 358D0040 */  ori        $t5, $t4, 0x40
    /* 2C4C 8000204C 03E00008 */  jr         $ra
    /* 2C50 80002050 AC4D0030 */   sw        $t5, 0x30($v0)
    /* 2C54 80002054 8C4E0030 */  lw         $t6, 0x30($v0)
  .L80002058:
    /* 2C58 80002058 2401FFBF */  addiu      $at, $zero, -0x41
    /* 2C5C 8000205C 01C17824 */  and        $t7, $t6, $at
    /* 2C60 80002060 AC4F0030 */  sw         $t7, 0x30($v0)
    /* 2C64 80002064 03E00008 */  jr         $ra
    /* 2C68 80002068 00000000 */   nop
endlabel camSetViewportProperties

/* DKR 95% (copy_viewport_background_size_to_coords). */
glabel camGetViewportBounds
    /* 2C6C 8000206C 00047080 */  sll        $t6, $a0, 2
    /* 2C70 80002070 01C47023 */  subu       $t6, $t6, $a0
    /* 2C74 80002074 000E7080 */  sll        $t6, $t6, 2
    /* 2C78 80002078 01C47021 */  addu       $t6, $t6, $a0
    /* 2C7C 8000207C 3C0F8009 */  lui        $t7, %hi(D_8008C530)
    /* 2C80 80002080 25EFC530 */  addiu      $t7, $t7, %lo(D_8008C530)
    /* 2C84 80002084 000E7080 */  sll        $t6, $t6, 2
    /* 2C88 80002088 01CF1021 */  addu       $v0, $t6, $t7
    /* 2C8C 8000208C 8C580020 */  lw         $t8, 0x20($v0)
    /* 2C90 80002090 ACB80000 */  sw         $t8, 0x0($a1)
    /* 2C94 80002094 8C590028 */  lw         $t9, 0x28($v0)
    /* 2C98 80002098 ACF90000 */  sw         $t9, 0x0($a3)
    /* 2C9C 8000209C 8C480024 */  lw         $t0, 0x24($v0)
    /* 2CA0 800020A0 ACC80000 */  sw         $t0, 0x0($a2)
    /* 2CA4 800020A4 8FAA0010 */  lw         $t2, 0x10($sp)
    /* 2CA8 800020A8 8C49002C */  lw         $t1, 0x2C($v0)
    /* 2CAC 800020AC 24020001 */  addiu      $v0, $zero, 0x1
    /* 2CB0 800020B0 AD490000 */  sw         $t1, 0x0($t2)
    /* 2CB4 800020B4 8CAB0000 */  lw         $t3, 0x0($a1)
    /* 2CB8 800020B8 8CED0000 */  lw         $t5, 0x0($a3)
    /* 2CBC 800020BC 8CCF0000 */  lw         $t7, 0x0($a2)
    /* 2CC0 800020C0 012B6025 */  or         $t4, $t1, $t3
    /* 2CC4 800020C4 018D7025 */  or         $t6, $t4, $t5
    /* 2CC8 800020C8 01CFC025 */  or         $t8, $t6, $t7
    /* 2CCC 800020CC 17000003 */  bnez       $t8, .L800020DC
    /* 2CD0 800020D0 00000000 */   nop
    /* 2CD4 800020D4 03E00008 */  jr         $ra
    /* 2CD8 800020D8 00001025 */   or        $v0, $zero, $zero
  .L800020DC:
    /* 2CDC 800020DC 03E00008 */  jr         $ra
    /* 2CE0 800020E0 00000000 */   nop
endlabel camGetViewportBounds

/* DKR 87% (copy_viewport_frame_size_to_coords). */
glabel camGetViewportSize
    /* 2CE4 800020E4 00047080 */  sll        $t6, $a0, 2
    /* 2CE8 800020E8 01C47023 */  subu       $t6, $t6, $a0
    /* 2CEC 800020EC 000E7080 */  sll        $t6, $t6, 2
    /* 2CF0 800020F0 01C47021 */  addu       $t6, $t6, $a0
    /* 2CF4 800020F4 3C0F8009 */  lui        $t7, %hi(D_8008C530)
    /* 2CF8 800020F8 25EFC530 */  addiu      $t7, $t7, %lo(D_8008C530)
    /* 2CFC 800020FC 000E7080 */  sll        $t6, $t6, 2
    /* 2D00 80002100 01CF1021 */  addu       $v0, $t6, $t7
    /* 2D04 80002104 8C580000 */  lw         $t8, 0x0($v0)
    /* 2D08 80002108 ACB80000 */  sw         $t8, 0x0($a1)
    /* 2D0C 8000210C 8C590004 */  lw         $t9, 0x4($v0)
    /* 2D10 80002110 ACD90000 */  sw         $t9, 0x0($a2)
    /* 2D14 80002114 8C480008 */  lw         $t0, 0x8($v0)
    /* 2D18 80002118 ACE80000 */  sw         $t0, 0x0($a3)
    /* 2D1C 8000211C 8FAA0010 */  lw         $t2, 0x10($sp)
    /* 2D20 80002120 8C49000C */  lw         $t1, 0xC($v0)
    /* 2D24 80002124 AD490000 */  sw         $t1, 0x0($t2)
    /* 2D28 80002128 03E00008 */  jr         $ra
    /* 2D2C 8000212C 00000000 */   nop
endlabel camGetViewportSize

/* Visible area of the screen without the black bars. */
glabel camGetViewArea
    /* 2D30 80002130 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 2D34 80002134 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 2D38 80002138 AFA40018 */  sw         $a0, 0x18($sp)
    /* 2D3C 8000213C AFA5001C */  sw         $a1, 0x1C($sp)
    /* 2D40 80002140 AFA60020 */  sw         $a2, 0x20($sp)
    /* 2D44 80002144 AFA70024 */  sw         $a3, 0x24($sp)
    /* 2D48 80002148 0C0175B2 */  jal        viGetSize
    /* 2D4C 8000214C 00000000 */   nop
    /* 2D50 80002150 8FAE0018 */  lw         $t6, 0x18($sp)
    /* 2D54 80002154 3C038009 */  lui        $v1, %hi(D_8008C524)
    /* 2D58 80002158 304FFFFF */  andi       $t7, $v0, 0xFFFF
    /* 2D5C 8000215C ADC00000 */  sw         $zero, 0x0($t6)
    /* 2D60 80002160 8FB80020 */  lw         $t8, 0x20($sp)
    /* 2D64 80002164 2463C524 */  addiu      $v1, $v1, %lo(D_8008C524)
    /* 2D68 80002168 00025402 */  srl        $t2, $v0, 16
    /* 2D6C 8000216C AF0F0000 */  sw         $t7, 0x0($t8)
    /* 2D70 80002170 84790000 */  lh         $t9, 0x0($v1)
    /* 2D74 80002174 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 2D78 80002178 27280006 */  addiu      $t0, $t9, 0x6
    /* 2D7C 8000217C AD280000 */  sw         $t0, 0x0($t1)
    /* 2D80 80002180 846B0000 */  lh         $t3, 0x0($v1)
    /* 2D84 80002184 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 2D88 80002188 014B6023 */  subu       $t4, $t2, $t3
    /* 2D8C 8000218C 258DFFFA */  addiu      $t5, $t4, -0x6
    /* 2D90 80002190 ADCD0000 */  sw         $t5, 0x0($t6)
    /* 2D94 80002194 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 2D98 80002198 03E00008 */  jr         $ra
    /* 2D9C 8000219C 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel camGetViewArea

/* Viewport, clipping area and matrices of the active camera. */
glabel camApply
    /* 2DA0 800021A0 27BDFFA8 */  addiu      $sp, $sp, -0x58
    /* 2DA4 800021A4 3C0C800A */  lui        $t4, %hi(D_800A66FC)
    /* 2DA8 800021A8 258C66FC */  addiu      $t4, $t4, %lo(D_800A66FC)
    /* 2DAC 800021AC AFBF001C */  sw         $ra, 0x1C($sp)
    /* 2DB0 800021B0 AFA40058 */  sw         $a0, 0x58($sp)
    /* 2DB4 800021B4 AFA5005C */  sw         $a1, 0x5C($sp)
    /* 2DB8 800021B8 8D820000 */  lw         $v0, 0x0($t4)
    /* 2DBC 800021BC AFA2002C */  sw         $v0, 0x2C($sp)
    /* 2DC0 800021C0 0C0175B2 */  jal        viGetSize
    /* 2DC4 800021C4 AFA20028 */   sw        $v0, 0x28($sp)
    /* 2DC8 800021C8 8FA90028 */  lw         $t1, 0x28($sp)
    /* 2DCC 800021CC 240B0034 */  addiu      $t3, $zero, 0x34
    /* 2DD0 800021D0 3C0A8009 */  lui        $t2, %hi(D_8008C530)
    /* 2DD4 800021D4 012B0019 */  multu      $t1, $t3
    /* 2DD8 800021D8 254AC530 */  addiu      $t2, $t2, %lo(D_8008C530)
    /* 2DDC 800021DC 3C0C800A */  lui        $t4, %hi(D_800A66FC)
    /* 2DE0 800021E0 3047FFFF */  andi       $a3, $v0, 0xFFFF
    /* 2DE4 800021E4 258C66FC */  addiu      $t4, $t4, %lo(D_800A66FC)
    /* 2DE8 800021E8 3C014080 */  lui        $at, (0x40800000 >> 16)
    /* 2DEC 800021EC 3C03800A */  lui        $v1, %hi(D_800A66F8)
    /* 2DF0 800021F0 00072042 */  srl        $a0, $a3, 1
    /* 2DF4 800021F4 00022C02 */  srl        $a1, $v0, 16
    /* 2DF8 800021F8 00007012 */  mflo       $t6
    /* 2DFC 800021FC 014E7821 */  addu       $t7, $t2, $t6
    /* 2E00 80002200 8DF80030 */  lw         $t8, 0x30($t7)
    /* 2E04 80002204 33190001 */  andi       $t9, $t8, 0x1
    /* 2E08 80002208 1320004B */  beqz       $t9, .L80002338
    /* 2E0C 8000220C 00000000 */   nop
    /* 2E10 80002210 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 2E14 80002214 44810000 */  mtc1       $at, $f0
    /* 2E18 80002218 8FA40058 */  lw         $a0, 0x58($sp)
    /* 2E1C 8000221C AD890000 */  sw         $t1, 0x0($t4)
    /* 2E20 80002220 AFAD0024 */  sw         $t5, 0x24($sp)
    /* 2E24 80002224 8C880000 */  lw         $t0, 0x0($a0)
    /* 2E28 80002228 3C01ED00 */  lui        $at, (0xED000000 >> 16)
    /* 2E2C 8000222C 00002825 */  or         $a1, $zero, $zero
    /* 2E30 80002230 250E0008 */  addiu      $t6, $t0, 0x8
    /* 2E34 80002234 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 2E38 80002238 8D8F0000 */  lw         $t7, 0x0($t4)
    /* 2E3C 8000223C 00003025 */  or         $a2, $zero, $zero
    /* 2E40 80002240 00003825 */  or         $a3, $zero, $zero
    /* 2E44 80002244 01EB0019 */  multu      $t7, $t3
    /* 2E48 80002248 0000C012 */  mflo       $t8
    /* 2E4C 8000224C 01581021 */  addu       $v0, $t2, $t8
    /* 2E50 80002250 8C590024 */  lw         $t9, 0x24($v0)
    /* 2E54 80002254 44992000 */  mtc1       $t9, $f4
    /* 2E58 80002258 8C590020 */  lw         $t9, 0x20($v0)
    /* 2E5C 8000225C 468021A0 */  cvt.s.w    $f6, $f4
    /* 2E60 80002260 44998000 */  mtc1       $t9, $f16
    /* 2E64 80002264 00000000 */  nop
    /* 2E68 80002268 468084A0 */  cvt.s.w    $f18, $f16
    /* 2E6C 8000226C 46003202 */  mul.s      $f8, $f6, $f0
    /* 2E70 80002270 4600428D */  trunc.w.s  $f10, $f8
    /* 2E74 80002274 46009102 */  mul.s      $f4, $f18, $f0
    /* 2E78 80002278 440E5000 */  mfc1       $t6, $f10
    /* 2E7C 8000227C 00000000 */  nop
    /* 2E80 80002280 31CF0FFF */  andi       $t7, $t6, 0xFFF
    /* 2E84 80002284 4600218D */  trunc.w.s  $f6, $f4
    /* 2E88 80002288 01E1C025 */  or         $t8, $t7, $at
    /* 2E8C 8000228C 440E3000 */  mfc1       $t6, $f6
    /* 2E90 80002290 00000000 */  nop
    /* 2E94 80002294 31CF0FFF */  andi       $t7, $t6, 0xFFF
    /* 2E98 80002298 000FCB00 */  sll        $t9, $t7, 12
    /* 2E9C 8000229C 03196825 */  or         $t5, $t8, $t9
    /* 2EA0 800022A0 AD0D0000 */  sw         $t5, 0x0($t0)
    /* 2EA4 800022A4 8D8E0000 */  lw         $t6, 0x0($t4)
    /* 2EA8 800022A8 01CB0019 */  multu      $t6, $t3
    /* 2EAC 800022AC 00007812 */  mflo       $t7
    /* 2EB0 800022B0 014F1021 */  addu       $v0, $t2, $t7
    /* 2EB4 800022B4 8C58002C */  lw         $t8, 0x2C($v0)
    /* 2EB8 800022B8 8C4F0028 */  lw         $t7, 0x28($v0)
    /* 2EBC 800022BC 44984000 */  mtc1       $t8, $f8
    /* 2EC0 800022C0 448F2000 */  mtc1       $t7, $f4
    /* 2EC4 800022C4 468042A0 */  cvt.s.w    $f10, $f8
    /* 2EC8 800022C8 468021A0 */  cvt.s.w    $f6, $f4
    /* 2ECC 800022CC 46005402 */  mul.s      $f16, $f10, $f0
    /* 2ED0 800022D0 00000000 */  nop
    /* 2ED4 800022D4 46003202 */  mul.s      $f8, $f6, $f0
    /* 2ED8 800022D8 4600848D */  trunc.w.s  $f18, $f16
    /* 2EDC 800022DC 4600428D */  trunc.w.s  $f10, $f8
    /* 2EE0 800022E0 440D9000 */  mfc1       $t5, $f18
    /* 2EE4 800022E4 44195000 */  mfc1       $t9, $f10
    /* 2EE8 800022E8 31AE0FFF */  andi       $t6, $t5, 0xFFF
    /* 2EEC 800022EC 332D0FFF */  andi       $t5, $t9, 0xFFF
    /* 2EF0 800022F0 000D7B00 */  sll        $t7, $t5, 12
    /* 2EF4 800022F4 01CFC025 */  or         $t8, $t6, $t7
    /* 2EF8 800022F8 AD180004 */  sw         $t8, 0x4($t0)
    /* 2EFC 800022FC 0C000B03 */  jal        camSetViewport
    /* 2F00 80002300 AFA00010 */   sw        $zero, 0x10($sp)
    /* 2F04 80002304 8FA5005C */  lw         $a1, 0x5C($sp)
    /* 2F08 80002308 8FB90024 */  lw         $t9, 0x24($sp)
    /* 2F0C 8000230C 3C0C800A */  lui        $t4, %hi(D_800A66FC)
    /* 2F10 80002310 258C66FC */  addiu      $t4, $t4, %lo(D_800A66FC)
    /* 2F14 80002314 10A00005 */  beqz       $a1, .L8000232C
    /* 2F18 80002318 AD990000 */   sw        $t9, 0x0($t4)
    /* 2F1C 8000231C 0C0009B2 */  jal        camSetMatrices
    /* 2F20 80002320 8FA40058 */   lw        $a0, 0x58($sp)
    /* 2F24 80002324 3C0C800A */  lui        $t4, %hi(D_800A66FC)
    /* 2F28 80002328 258C66FC */  addiu      $t4, $t4, %lo(D_800A66FC)
  .L8000232C:
    /* 2F2C 8000232C 8FAD002C */  lw         $t5, 0x2C($sp)
    /* 2F30 80002330 10000053 */  b          .L80002480
    /* 2F34 80002334 AD8D0000 */   sw        $t5, 0x0($t4)
  .L80002338:
    /* 2F38 80002338 8C6366F8 */  lw         $v1, %lo(D_800A66F8)($v1)
    /* 2F3C 8000233C 240A0002 */  addiu      $t2, $zero, 0x2
    /* 2F40 80002340 3C098000 */  lui        $t1, %hi(osTvType)
    /* 2F44 80002344 146A0002 */  bne        $v1, $t2, .L80002350
    /* 2F48 80002348 00000000 */   nop
    /* 2F4C 8000234C 24030003 */  addiu      $v1, $zero, 0x3
  .L80002350:
    /* 2F50 80002350 8D290300 */  lw         $t1, %lo(osTvType)($t1)
    /* 2F54 80002354 00054042 */  srl        $t0, $a1, 1
    /* 2F58 80002358 AFA40044 */  sw         $a0, 0x44($sp)
    /* 2F5C 8000235C 15200002 */  bnez       $t1, .L80002368
    /* 2F60 80002360 01003025 */   or        $a2, $t0, $zero
    /* 2F64 80002364 24060091 */  addiu      $a2, $zero, 0x91
  .L80002368:
    /* 2F68 80002368 1060000A */  beqz       $v1, .L80002394
    /* 2F6C 8000236C 24010001 */   addiu     $at, $zero, 0x1
    /* 2F70 80002370 50610010 */  beql       $v1, $at, .L800023B4
    /* 2F74 80002374 8D830000 */   lw        $v1, 0x0($t4)
    /* 2F78 80002378 106A001A */  beq        $v1, $t2, .L800023E4
    /* 2F7C 8000237C 24010003 */   addiu     $at, $zero, 0x3
    /* 2F80 80002380 10610022 */  beq        $v1, $at, .L8000240C
    /* 2F84 80002384 0006C842 */   srl       $t9, $a2, 1
    /* 2F88 80002388 8FA7003C */  lw         $a3, 0x3C($sp)
    /* 2F8C 8000238C 1000002B */  b          .L8000243C
    /* 2F90 80002390 8FA30040 */   lw        $v1, 0x40($sp)
  .L80002394:
    /* 2F94 80002394 00C01825 */  or         $v1, $a2, $zero
    /* 2F98 80002398 15200002 */  bnez       $t1, .L800023A4
    /* 2F9C 8000239C 00805025 */   or        $t2, $a0, $zero
    /* 2FA0 800023A0 24C3FFEE */  addiu      $v1, $a2, -0x12
  .L800023A4:
    /* 2FA4 800023A4 AFAA003C */  sw         $t2, 0x3C($sp)
    /* 2FA8 800023A8 10000024 */  b          .L8000243C
    /* 2FAC 800023AC 01403825 */   or        $a3, $t2, $zero
    /* 2FB0 800023B0 8D830000 */  lw         $v1, 0x0($t4)
  .L800023B4:
    /* 2FB4 800023B4 00805025 */  or         $t2, $a0, $zero
    /* 2FB8 800023B8 00057082 */  srl        $t6, $a1, 2
    /* 2FBC 800023BC 14600006 */  bnez       $v1, .L800023D8
    /* 2FC0 800023C0 01403825 */   or        $a3, $t2, $zero
    /* 2FC4 800023C4 00051082 */  srl        $v0, $a1, 2
    /* 2FC8 800023C8 15200004 */  bnez       $t1, .L800023DC
    /* 2FCC 800023CC 00401825 */   or        $v1, $v0, $zero
    /* 2FD0 800023D0 10000002 */  b          .L800023DC
    /* 2FD4 800023D4 2443FFF4 */   addiu     $v1, $v0, -0xC
  .L800023D8:
    /* 2FD8 800023D8 010E1821 */  addu       $v1, $t0, $t6
  .L800023DC:
    /* 2FDC 800023DC 10000017 */  b          .L8000243C
    /* 2FE0 800023E0 AFAA003C */   sw        $t2, 0x3C($sp)
  .L800023E4:
    /* 2FE4 800023E4 8D8F0000 */  lw         $t7, 0x0($t4)
    /* 2FE8 800023E8 0007C082 */  srl        $t8, $a3, 2
    /* 2FEC 800023EC 00C01825 */  or         $v1, $a2, $zero
    /* 2FF0 800023F0 15E00003 */  bnez       $t7, .L80002400
    /* 2FF4 800023F4 00985021 */   addu      $t2, $a0, $t8
    /* 2FF8 800023F8 10000001 */  b          .L80002400
    /* 2FFC 800023FC 00075082 */   srl       $t2, $a3, 2
  .L80002400:
    /* 3000 80002400 AFAA003C */  sw         $t2, 0x3C($sp)
    /* 3004 80002404 1000000D */  b          .L8000243C
    /* 3008 80002408 01403825 */   or        $a3, $t2, $zero
  .L8000240C:
    /* 300C 8000240C 00043842 */  srl        $a3, $a0, 1
    /* 3010 80002410 03203025 */  or         $a2, $t9, $zero
    /* 3014 80002414 AFA70044 */  sw         $a3, 0x44($sp)
    /* 3018 80002418 15200008 */  bnez       $t1, .L8000243C
    /* 301C 8000241C 03201825 */   or        $v1, $t9, $zero
    /* 3020 80002420 8D8E0000 */  lw         $t6, 0x0($t4)
    /* 3024 80002424 24C3FFFA */  addiu      $v1, $a2, -0x6
    /* 3028 80002428 29C10002 */  slti       $at, $t6, 0x2
    /* 302C 8000242C 10200003 */  beqz       $at, .L8000243C
    /* 3030 80002430 00000000 */   nop
    /* 3034 80002434 10000001 */  b          .L8000243C
    /* 3038 80002438 2723FFEC */   addiu     $v1, $t9, -0x14
  .L8000243C:
    /* 303C 8000243C 15200002 */  bnez       $t1, .L80002448
    /* 3040 80002440 8FA40058 */   lw        $a0, 0x58($sp)
    /* 3044 80002444 24E7FFFC */  addiu      $a3, $a3, -0x4
  .L80002448:
    /* 3048 80002448 8FA50044 */  lw         $a1, 0x44($sp)
    /* 304C 8000244C 0C000B03 */  jal        camSetViewport
    /* 3050 80002450 AFA30010 */   sw        $v1, 0x10($sp)
    /* 3054 80002454 8FA5005C */  lw         $a1, 0x5C($sp)
    /* 3058 80002458 10A00003 */  beqz       $a1, .L80002468
    /* 305C 8000245C 00000000 */   nop
    /* 3060 80002460 0C0009B2 */  jal        camSetMatrices
    /* 3064 80002464 8FA40058 */   lw        $a0, 0x58($sp)
  .L80002468:
    /* 3068 80002468 0C000924 */  jal        camSetScissor
    /* 306C 8000246C 8FA40058 */   lw        $a0, 0x58($sp)
    /* 3070 80002470 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 3074 80002474 3C0C800A */  lui        $t4, %hi(D_800A66FC)
    /* 3078 80002478 258C66FC */  addiu      $t4, $t4, %lo(D_800A66FC)
    /* 307C 8000247C AD8F0000 */  sw         $t7, 0x0($t4)
  .L80002480:
    /* 3080 80002480 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 3084 80002484 27BD0058 */  addiu      $sp, $sp, 0x58
    /* 3088 80002488 03E00008 */  jr         $ra
    /* 308C 8000248C 00000000 */   nop
endlabel camApply

/* Clipping area of the active camera, for one to four views. */
glabel camSetScissor
    /* 3090 80002490 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3094 80002494 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3098 80002498 AFA40018 */  sw         $a0, 0x18($sp)
    /* 309C 8000249C 0C0175B2 */  jal        viGetSize
    /* 30A0 800024A0 00000000 */   nop
    /* 30A4 800024A4 3C03800A */  lui        $v1, %hi(D_800A66F8)
    /* 30A8 800024A8 8C6366F8 */  lw         $v1, %lo(D_800A66F8)($v1)
    /* 30AC 800024AC 3C014080 */  lui        $at, (0x40800000 >> 16)
    /* 30B0 800024B0 44810000 */  mtc1       $at, $f0
    /* 30B4 800024B4 10600052 */  beqz       $v1, .L80002600
    /* 30B8 800024B8 8FAD0018 */   lw        $t5, 0x18($sp)
    /* 30BC 800024BC 240A0002 */  addiu      $t2, $zero, 0x2
    /* 30C0 800024C0 146A0002 */  bne        $v1, $t2, .L800024CC
    /* 30C4 800024C4 240B0001 */   addiu     $t3, $zero, 0x1
    /* 30C8 800024C8 24030003 */  addiu      $v1, $zero, 0x3
  .L800024CC:
    /* 30CC 800024CC 00022403 */  sra        $a0, $v0, 16
    /* 30D0 800024D0 3087FFFF */  andi       $a3, $a0, 0xFFFF
    /* 30D4 800024D4 3045FFFF */  andi       $a1, $v0, 0xFFFF
    /* 30D8 800024D8 00004025 */  or         $t0, $zero, $zero
    /* 30DC 800024DC 00004825 */  or         $t1, $zero, $zero
    /* 30E0 800024E0 00A03025 */  or         $a2, $a1, $zero
    /* 30E4 800024E4 106B0008 */  beq        $v1, $t3, .L80002508
    /* 30E8 800024E8 00E02025 */   or        $a0, $a3, $zero
    /* 30EC 800024EC 106A0012 */  beq        $v1, $t2, .L80002538
    /* 30F0 800024F0 3C0F800A */   lui       $t7, %hi(D_800A66FC)
    /* 30F4 800024F4 240C0003 */  addiu      $t4, $zero, 0x3
    /* 30F8 800024F8 106C001A */  beq        $v1, $t4, .L80002564
    /* 30FC 800024FC 3C02800A */   lui       $v0, %hi(D_800A66FC)
    /* 3100 80002500 10000048 */  b          .L80002624
    /* 3104 80002504 00000000 */   nop
  .L80002508:
    /* 3108 80002508 3C0F800A */  lui        $t7, %hi(D_800A66FC)
    /* 310C 8000250C 8DEF66FC */  lw         $t7, %lo(D_800A66FC)($t7)
    /* 3110 80002510 000411C3 */  sra        $v0, $a0, 7
    /* 3114 80002514 00823823 */  subu       $a3, $a0, $v0
    /* 3118 80002518 15E00005 */  bnez       $t7, .L80002530
    /* 311C 8000251C 00047043 */   sra       $t6, $a0, 1
    /* 3120 80002520 0004C043 */  sra        $t8, $a0, 1
    /* 3124 80002524 0004C9C3 */  sra        $t9, $a0, 7
    /* 3128 80002528 1000003E */  b          .L80002624
    /* 312C 8000252C 03193823 */   subu      $a3, $t8, $t9
  .L80002530:
    /* 3130 80002530 1000003C */  b          .L80002624
    /* 3134 80002534 01C24821 */   addu      $t1, $t6, $v0
  .L80002538:
    /* 3138 80002538 8DEF66FC */  lw         $t7, %lo(D_800A66FC)($t7)
    /* 313C 8000253C 00051A03 */  sra        $v1, $a1, 8
    /* 3140 80002540 00A33023 */  subu       $a2, $a1, $v1
    /* 3144 80002544 15E00005 */  bnez       $t7, .L8000255C
    /* 3148 80002548 00057043 */   sra       $t6, $a1, 1
    /* 314C 8000254C 0005C043 */  sra        $t8, $a1, 1
    /* 3150 80002550 0005CA03 */  sra        $t9, $a1, 8
    /* 3154 80002554 10000033 */  b          .L80002624
    /* 3158 80002558 03193023 */   subu      $a2, $t8, $t9
  .L8000255C:
    /* 315C 8000255C 10000031 */  b          .L80002624
    /* 3160 80002560 01C34021 */   addu      $t0, $t6, $v1
  .L80002564:
    /* 3164 80002564 8C4266FC */  lw         $v0, %lo(D_800A66FC)($v0)
    /* 3168 80002568 00057843 */  sra        $t7, $a1, 1
    /* 316C 8000256C 0005C203 */  sra        $t8, $a1, 8
    /* 3170 80002570 10400009 */  beqz       $v0, .L80002598
    /* 3174 80002574 0004C843 */   sra       $t9, $a0, 1
    /* 3178 80002578 104B000B */  beq        $v0, $t3, .L800025A8
    /* 317C 8000257C 00051A03 */   sra       $v1, $a1, 8
    /* 3180 80002580 104A0010 */  beq        $v0, $t2, .L800025C4
    /* 3184 80002584 00047043 */   sra       $t6, $a0, 1
    /* 3188 80002588 104C0015 */  beq        $v0, $t4, .L800025E0
    /* 318C 8000258C 00051A03 */   sra       $v1, $a1, 8
    /* 3190 80002590 10000024 */  b          .L80002624
    /* 3194 80002594 00000000 */   nop
  .L80002598:
    /* 3198 80002598 000471C3 */  sra        $t6, $a0, 7
    /* 319C 8000259C 032E3823 */  subu       $a3, $t9, $t6
    /* 31A0 800025A0 10000020 */  b          .L80002624
    /* 31A4 800025A4 01F83023 */   subu      $a2, $t7, $t8
  .L800025A8:
    /* 31A8 800025A8 00057843 */  sra        $t7, $a1, 1
    /* 31AC 800025AC 0004C043 */  sra        $t8, $a0, 1
    /* 31B0 800025B0 0004C9C3 */  sra        $t9, $a0, 7
    /* 31B4 800025B4 01E34021 */  addu       $t0, $t7, $v1
    /* 31B8 800025B8 00A33023 */  subu       $a2, $a1, $v1
    /* 31BC 800025BC 10000019 */  b          .L80002624
    /* 31C0 800025C0 03193823 */   subu      $a3, $t8, $t9
  .L800025C4:
    /* 31C4 800025C4 000411C3 */  sra        $v0, $a0, 7
    /* 31C8 800025C8 00057843 */  sra        $t7, $a1, 1
    /* 31CC 800025CC 0005C203 */  sra        $t8, $a1, 8
    /* 31D0 800025D0 01C24821 */  addu       $t1, $t6, $v0
    /* 31D4 800025D4 01F83023 */  subu       $a2, $t7, $t8
    /* 31D8 800025D8 10000012 */  b          .L80002624
    /* 31DC 800025DC 00823823 */   subu      $a3, $a0, $v0
  .L800025E0:
    /* 31E0 800025E0 0005C843 */  sra        $t9, $a1, 1
    /* 31E4 800025E4 000411C3 */  sra        $v0, $a0, 7
    /* 31E8 800025E8 00047043 */  sra        $t6, $a0, 1
    /* 31EC 800025EC 01C24821 */  addu       $t1, $t6, $v0
    /* 31F0 800025F0 03234021 */  addu       $t0, $t9, $v1
    /* 31F4 800025F4 00823823 */  subu       $a3, $a0, $v0
    /* 31F8 800025F8 1000000A */  b          .L80002624
    /* 31FC 800025FC 00A33023 */   subu      $a2, $a1, $v1
  .L80002600:
    /* 3200 80002600 3C038009 */  lui        $v1, %hi(D_8008C524)
    /* 3204 80002604 8463C524 */  lh         $v1, %lo(D_8008C524)($v1)
    /* 3208 80002608 00027C03 */  sra        $t7, $v0, 16
    /* 320C 8000260C 31F8FFFF */  andi       $t8, $t7, 0xFFFF
    /* 3210 80002610 03033823 */  subu       $a3, $t8, $v1
    /* 3214 80002614 00004025 */  or         $t0, $zero, $zero
    /* 3218 80002618 3046FFFF */  andi       $a2, $v0, 0xFFFF
    /* 321C 8000261C 24E7FFFA */  addiu      $a3, $a3, -0x6
    /* 3220 80002620 24690006 */  addiu      $t1, $v1, 0x6
  .L80002624:
    /* 3224 80002624 44882000 */  mtc1       $t0, $f4
    /* 3228 80002628 44898000 */  mtc1       $t1, $f16
    /* 322C 8000262C 8DA30000 */  lw         $v1, 0x0($t5)
    /* 3230 80002630 468021A0 */  cvt.s.w    $f6, $f4
    /* 3234 80002634 3C01ED00 */  lui        $at, (0xED000000 >> 16)
    /* 3238 80002638 24790008 */  addiu      $t9, $v1, 0x8
    /* 323C 8000263C ADB90000 */  sw         $t9, 0x0($t5)
    /* 3240 80002640 468084A0 */  cvt.s.w    $f18, $f16
    /* 3244 80002644 46003202 */  mul.s      $f8, $f6, $f0
    /* 3248 80002648 4600428D */  trunc.w.s  $f10, $f8
    /* 324C 8000264C 46009102 */  mul.s      $f4, $f18, $f0
    /* 3250 80002650 44864000 */  mtc1       $a2, $f8
    /* 3254 80002654 440F5000 */  mfc1       $t7, $f10
    /* 3258 80002658 468042A0 */  cvt.s.w    $f10, $f8
    /* 325C 8000265C 31F80FFF */  andi       $t8, $t7, 0xFFF
    /* 3260 80002660 0018CB00 */  sll        $t9, $t8, 12
    /* 3264 80002664 03217025 */  or         $t6, $t9, $at
    /* 3268 80002668 4600218D */  trunc.w.s  $f6, $f4
    /* 326C 8000266C 44872000 */  mtc1       $a3, $f4
    /* 3270 80002670 46005402 */  mul.s      $f16, $f10, $f0
    /* 3274 80002674 44183000 */  mfc1       $t8, $f6
    /* 3278 80002678 00000000 */  nop
    /* 327C 8000267C 33190FFF */  andi       $t9, $t8, 0xFFF
    /* 3280 80002680 468021A0 */  cvt.s.w    $f6, $f4
    /* 3284 80002684 01D97825 */  or         $t7, $t6, $t9
    /* 3288 80002688 AC6F0000 */  sw         $t7, 0x0($v1)
    /* 328C 8000268C 4600848D */  trunc.w.s  $f18, $f16
    /* 3290 80002690 46003202 */  mul.s      $f8, $f6, $f0
    /* 3294 80002694 440E9000 */  mfc1       $t6, $f18
    /* 3298 80002698 00000000 */  nop
    /* 329C 8000269C 31D90FFF */  andi       $t9, $t6, 0xFFF
    /* 32A0 800026A0 4600428D */  trunc.w.s  $f10, $f8
    /* 32A4 800026A4 00197B00 */  sll        $t7, $t9, 12
    /* 32A8 800026A8 440E5000 */  mfc1       $t6, $f10
    /* 32AC 800026AC 00000000 */  nop
    /* 32B0 800026B0 31D90FFF */  andi       $t9, $t6, 0xFFF
    /* 32B4 800026B4 01F9C025 */  or         $t8, $t7, $t9
    /* 32B8 800026B8 AC780004 */  sw         $t8, 0x4($v1)
    /* 32BC 800026BC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 32C0 800026C0 03E00008 */  jr         $ra
    /* 32C4 800026C4 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel camSetScissor

/* View and projection matrix of the active camera. */
glabel camSetMatrices
    /* 32C8 800026C8 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 32CC 800026CC 3C08800A */  lui        $t0, %hi(D_800A66FC)
    /* 32D0 800026D0 250866FC */  addiu      $t0, $t0, %lo(D_800A66FC)
    /* 32D4 800026D4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 32D8 800026D8 AFB00018 */  sw         $s0, 0x18($sp)
    /* 32DC 800026DC AFA50034 */  sw         $a1, 0x34($sp)
    /* 32E0 800026E0 00803825 */  or         $a3, $a0, $zero
    /* 32E4 800026E4 8CE30000 */  lw         $v1, 0x0($a3)
    /* 32E8 800026E8 3C0FDB0E */  lui        $t7, (0xDB0E0000 >> 16)
    /* 32EC 800026EC 3C18800A */  lui        $t8, %hi(D_800A6A58)
    /* 32F0 800026F0 246E0008 */  addiu      $t6, $v1, 0x8
    /* 32F4 800026F4 ACEE0000 */  sw         $t6, 0x0($a3)
    /* 32F8 800026F8 AC6F0000 */  sw         $t7, 0x0($v1)
    /* 32FC 800026FC 97186A58 */  lhu        $t8, %lo(D_800A6A58)($t8)
    /* 3300 80002700 3C19800A */  lui        $t9, %hi(D_800A6729)
    /* 3304 80002704 3C0B800A */  lui        $t3, %hi(D_800A6278)
    /* 3308 80002708 AC780004 */  sw         $t8, 0x4($v1)
    /* 330C 8000270C 83396729 */  lb         $t9, %lo(D_800A6729)($t9)
    /* 3310 80002710 8D060000 */  lw         $a2, 0x0($t0)
    /* 3314 80002714 256B6278 */  addiu      $t3, $t3, %lo(D_800A6278)
    /* 3318 80002718 13200004 */  beqz       $t9, .L8000272C
    /* 331C 8000271C AFA6002C */   sw        $a2, 0x2C($sp)
    /* 3320 80002720 24C90004 */  addiu      $t1, $a2, 0x4
    /* 3324 80002724 AD090000 */  sw         $t1, 0x0($t0)
    /* 3328 80002728 01203025 */  or         $a2, $t1, $zero
  .L8000272C:
    /* 332C 8000272C 00065080 */  sll        $t2, $a2, 2
    /* 3330 80002730 01465023 */  subu       $t2, $t2, $a2
    /* 3334 80002734 000A5140 */  sll        $t2, $t2, 5
    /* 3338 80002738 014B8021 */  addu       $s0, $t2, $t3
    /* 333C 8000273C 02002025 */  or         $a0, $s0, $zero
    /* 3340 80002740 0C001235 */  jal        camCalcWorldPlace
    /* 3344 80002744 AFA70030 */   sw        $a3, 0x30($sp)
    /* 3348 80002748 3C0C800A */  lui        $t4, %hi(D_800A66FC)
    /* 334C 8000274C 8D8C66FC */  lw         $t4, %lo(D_800A66FC)($t4)
    /* 3350 80002750 24010004 */  addiu      $at, $zero, 0x4
    /* 3354 80002754 15810005 */  bne        $t4, $at, .L8000276C
    /* 3358 80002758 00000000 */   nop
    /* 335C 8000275C C60C0044 */  lwc1       $f12, 0x44($s0)
    /* 3360 80002760 C60E0048 */  lwc1       $f14, 0x48($s0)
    /* 3364 80002764 0C011AD6 */  jal        trackSetCentre
    /* 3368 80002768 8E06004C */   lw        $a2, 0x4C($s0)
  .L8000276C:
    /* 336C 8000276C 3C01800A */  lui        $at, %hi(D_80098388)
    /* 3370 80002770 C42C8388 */  lwc1       $f12, %lo(D_80098388)($at)
    /* 3374 80002774 3C018009 */  lui        $at, %hi(D_80092A70)
    /* 3378 80002778 C4262A70 */  lwc1       $f6, %lo(D_80092A70)($at)
    /* 337C 8000277C C6040044 */  lwc1       $f4, 0x44($s0)
    /* 3380 80002780 3C018009 */  lui        $at, %hi(D_80092A74)
    /* 3384 80002784 C42A2A74 */  lwc1       $f10, %lo(D_80092A74)($at)
    /* 3388 80002788 46062001 */  sub.s      $f0, $f4, $f6
    /* 338C 8000278C C608004C */  lwc1       $f8, 0x4C($s0)
    /* 3390 80002790 C6100048 */  lwc1       $f16, 0x48($s0)
    /* 3394 80002794 3C01800A */  lui        $at, %hi(D_8009838C)
    /* 3398 80002798 4600603C */  c.lt.s     $f12, $f0
    /* 339C 8000279C 460A4081 */  sub.s      $f2, $f8, $f10
    /* 33A0 800027A0 45030084 */  bc1tl      .L800029B4
    /* 33A4 800027A4 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 33A8 800027A8 C42E838C */  lwc1       $f14, %lo(D_8009838C)($at)
    /* 33AC 800027AC 460E003C */  c.lt.s     $f0, $f14
    /* 33B0 800027B0 00000000 */  nop
    /* 33B4 800027B4 4503007F */  bc1tl      .L800029B4
    /* 33B8 800027B8 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 33BC 800027BC 4602603C */  c.lt.s     $f12, $f2
    /* 33C0 800027C0 00000000 */  nop
    /* 33C4 800027C4 4503007B */  bc1tl      .L800029B4
    /* 33C8 800027C8 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 33CC 800027CC 460E103C */  c.lt.s     $f2, $f14
    /* 33D0 800027D0 3C07800A */  lui        $a3, %hi(D_800A6708)
    /* 33D4 800027D4 3C04800A */  lui        $a0, %hi(D_800A6B28)
    /* 33D8 800027D8 24E76708 */  addiu      $a3, $a3, %lo(D_800A6708)
    /* 33DC 800027DC 45010074 */  bc1t       .L800029B0
    /* 33E0 800027E0 24846B28 */   addiu     $a0, $a0, %lo(D_800A6B28)
    /* 33E4 800027E4 860D0050 */  lh         $t5, 0x50($s0)
    /* 33E8 800027E8 34018000 */  ori        $at, $zero, 0x8000
    /* 33EC 800027EC 46000487 */  neg.s      $f18, $f0
    /* 33F0 800027F0 01A17021 */  addu       $t6, $t5, $at
    /* 33F4 800027F4 A4EE0000 */  sh         $t6, 0x0($a3)
    /* 33F8 800027F8 8618005A */  lh         $t8, 0x5A($s0)
    /* 33FC 800027FC 860F0052 */  lh         $t7, 0x52($s0)
    /* 3400 80002800 46008107 */  neg.s      $f4, $f16
    /* 3404 80002804 3C0A800A */  lui        $t2, %hi(D_800A6A54)
    /* 3408 80002808 01F8C821 */  addu       $t9, $t7, $t8
    /* 340C 8000280C A4F90002 */  sh         $t9, 0x2($a3)
    /* 3410 80002810 86090054 */  lh         $t1, 0x54($s0)
    /* 3414 80002814 E4F2000C */  swc1       $f18, 0xC($a3)
    /* 3418 80002818 E4E40010 */  swc1       $f4, 0x10($a3)
    /* 341C 8000281C A4E90004 */  sh         $t1, 0x4($a3)
    /* 3420 80002820 8D4A6A54 */  lw         $t2, %lo(D_800A6A54)($t2)
    /* 3424 80002824 46001487 */  neg.s      $f18, $f2
    /* 3428 80002828 00E02825 */  or         $a1, $a3, $zero
    /* 342C 8000282C 51400006 */  beql       $t2, $zero, .L80002848
    /* 3430 80002830 E4F20014 */   swc1      $f18, 0x14($a3)
    /* 3434 80002834 C4E60010 */  lwc1       $f6, 0x10($a3)
    /* 3438 80002838 C608002C */  lwc1       $f8, 0x2C($s0)
    /* 343C 8000283C 46083281 */  sub.s      $f10, $f6, $f8
    /* 3440 80002840 E4EA0010 */  swc1       $f10, 0x10($a3)
    /* 3444 80002844 E4F20014 */  swc1       $f18, 0x14($a3)
  .L80002848:
    /* 3448 80002848 E7A00028 */  swc1       $f0, 0x28($sp)
    /* 344C 8000284C E7A20020 */  swc1       $f2, 0x20($sp)
    /* 3450 80002850 0C00563F */  jal        mtxfFromInverseTransform
    /* 3454 80002854 E7B00024 */   swc1      $f16, 0x24($sp)
    /* 3458 80002858 3C04800A */  lui        $a0, %hi(D_800A6B28)
    /* 345C 8000285C 3C05800A */  lui        $a1, %hi(D_800A6AE8)
    /* 3460 80002860 3C06800A */  lui        $a2, %hi(D_800A6AA0)
    /* 3464 80002864 24C66AA0 */  addiu      $a2, $a2, %lo(D_800A6AA0)
    /* 3468 80002868 24A56AE8 */  addiu      $a1, $a1, %lo(D_800A6AE8)
    /* 346C 8000286C 0C0053FB */  jal        mtxfMul
    /* 3470 80002870 24846B28 */   addiu     $a0, $a0, %lo(D_800A6B28)
    /* 3474 80002874 8FAB0034 */  lw         $t3, 0x34($sp)
    /* 3478 80002878 3C04800A */  lui        $a0, %hi(D_800A6AA0)
    /* 347C 8000287C 24846AA0 */  addiu      $a0, $a0, %lo(D_800A6AA0)
    /* 3480 80002880 0C0054A6 */  jal        mtxfToMtx
    /* 3484 80002884 8D650000 */   lw        $a1, 0x0($t3)
    /* 3488 80002888 8FA40034 */  lw         $a0, 0x34($sp)
    /* 348C 8000288C 3C07800A */  lui        $a3, %hi(D_800A6708)
    /* 3490 80002890 3C01800A */  lui        $at, %hi(D_800A6AE0)
    /* 3494 80002894 8C8C0000 */  lw         $t4, 0x0($a0)
    /* 3498 80002898 24E76708 */  addiu      $a3, $a3, %lo(D_800A6708)
    /* 349C 8000289C 8FA50030 */  lw         $a1, 0x30($sp)
    /* 34A0 800028A0 C7A00028 */  lwc1       $f0, 0x28($sp)
    /* 34A4 800028A4 C7A20020 */  lwc1       $f2, 0x20($sp)
    /* 34A8 800028A8 AC2C6AE0 */  sw         $t4, %lo(D_800A6AE0)($at)
    /* 34AC 800028AC 8CA30000 */  lw         $v1, 0x0($a1)
    /* 34B0 800028B0 3C0EDA38 */  lui        $t6, (0xDA380007 >> 16)
    /* 34B4 800028B4 35CE0007 */  ori        $t6, $t6, (0xDA380007 & 0xFFFF)
    /* 34B8 800028B8 246D0008 */  addiu      $t5, $v1, 0x8
    /* 34BC 800028BC ACAD0000 */  sw         $t5, 0x0($a1)
    /* 34C0 800028C0 AC6E0000 */  sw         $t6, 0x0($v1)
    /* 34C4 800028C4 8C8F0000 */  lw         $t7, 0x0($a0)
    /* 34C8 800028C8 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 34CC 800028CC 240B8000 */  addiu      $t3, $zero, -0x8000
    /* 34D0 800028D0 01E1C021 */  addu       $t8, $t7, $at
    /* 34D4 800028D4 AC780004 */  sw         $t8, 0x4($v1)
    /* 34D8 800028D8 8C990000 */  lw         $t9, 0x0($a0)
    /* 34DC 800028DC 00E02825 */  or         $a1, $a3, $zero
    /* 34E0 800028E0 27290040 */  addiu      $t1, $t9, 0x40
    /* 34E4 800028E4 AC890000 */  sw         $t1, 0x0($a0)
    /* 34E8 800028E8 860A0050 */  lh         $t2, 0x50($s0)
    /* 34EC 800028EC 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 34F0 800028F0 44812000 */  mtc1       $at, $f4
    /* 34F4 800028F4 016A6023 */  subu       $t4, $t3, $t2
    /* 34F8 800028F8 A4EC0000 */  sh         $t4, 0x0($a3)
    /* 34FC 800028FC 860E005A */  lh         $t6, 0x5A($s0)
    /* 3500 80002900 860D0052 */  lh         $t5, 0x52($s0)
    /* 3504 80002904 C7A60024 */  lwc1       $f6, 0x24($sp)
    /* 3508 80002908 3C0B800A */  lui        $t3, %hi(D_800A6A54)
    /* 350C 8000290C 01AE7821 */  addu       $t7, $t5, $t6
    /* 3510 80002910 000FC023 */  negu       $t8, $t7
    /* 3514 80002914 A4F80002 */  sh         $t8, 0x2($a3)
    /* 3518 80002918 86190054 */  lh         $t9, 0x54($s0)
    /* 351C 8000291C E4E0000C */  swc1       $f0, 0xC($a3)
    /* 3520 80002920 E4E40008 */  swc1       $f4, 0x8($a3)
    /* 3524 80002924 00194823 */  negu       $t1, $t9
    /* 3528 80002928 A4E90004 */  sh         $t1, 0x4($a3)
    /* 352C 8000292C E4E60010 */  swc1       $f6, 0x10($a3)
    /* 3530 80002930 8D6B6A54 */  lw         $t3, %lo(D_800A6A54)($t3)
    /* 3534 80002934 11600005 */  beqz       $t3, .L8000294C
    /* 3538 80002938 00000000 */   nop
    /* 353C 8000293C C4E80010 */  lwc1       $f8, 0x10($a3)
    /* 3540 80002940 C60A002C */  lwc1       $f10, 0x2C($s0)
    /* 3544 80002944 460A4480 */  add.s      $f18, $f8, $f10
    /* 3548 80002948 E4F20010 */  swc1       $f18, 0x10($a3)
  .L8000294C:
    /* 354C 8000294C 3C10800A */  lui        $s0, %hi(D_800A6B68)
    /* 3550 80002950 26106B68 */  addiu      $s0, $s0, %lo(D_800A6B68)
    /* 3554 80002954 E4E20014 */  swc1       $f2, 0x14($a3)
    /* 3558 80002958 0C0055AE */  jal        mtxfFromTransform
    /* 355C 8000295C 02002025 */   or        $a0, $s0, $zero
    /* 3560 80002960 3C05800A */  lui        $a1, %hi(D_800A6BE8)
    /* 3564 80002964 24A56BE8 */  addiu      $a1, $a1, %lo(D_800A6BE8)
    /* 3568 80002968 0C0054A6 */  jal        mtxfToMtx
    /* 356C 8000296C 02002025 */   or        $a0, $s0, $zero
    /* 3570 80002970 8FAA002C */  lw         $t2, 0x2C($sp)
    /* 3574 80002974 3C01800A */  lui        $at, %hi(D_800A66FC)
    /* 3578 80002978 3C02800A */  lui        $v0, %hi(D_800A7BB0)
    /* 357C 8000297C AC2A66FC */  sw         $t2, %lo(D_800A66FC)($at)
    /* 3580 80002980 3C01800A */  lui        $at, %hi(D_800A7BA8)
    /* 3584 80002984 3C03800A */  lui        $v1, %hi(D_800A7C20)
    /* 3588 80002988 24637C20 */  addiu      $v1, $v1, %lo(D_800A7C20)
    /* 358C 8000298C AC207BA8 */  sw         $zero, %lo(D_800A7BA8)($at)
    /* 3590 80002990 AC207BAC */  sw         $zero, %lo(D_800A7BAC)($at)
    /* 3594 80002994 24427BB0 */  addiu      $v0, $v0, %lo(D_800A7BB0)
  .L80002998:
    /* 3598 80002998 24420010 */  addiu      $v0, $v0, 0x10
    /* 359C 8000299C AC40FFF0 */  sw         $zero, -0x10($v0)
    /* 35A0 800029A0 AC40FFF4 */  sw         $zero, -0xC($v0)
    /* 35A4 800029A4 AC40FFF8 */  sw         $zero, -0x8($v0)
    /* 35A8 800029A8 1443FFFB */  bne        $v0, $v1, .L80002998
    /* 35AC 800029AC AC40FFFC */   sw        $zero, -0x4($v0)
  .L800029B0:
    /* 35B0 800029B0 8FBF001C */  lw         $ra, 0x1C($sp)
  .L800029B4:
    /* 35B4 800029B4 8FB00018 */  lw         $s0, 0x18($sp)
    /* 35B8 800029B8 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 35BC 800029BC 03E00008 */  jr         $ra
    /* 35C0 800029C0 00000000 */   nop
endlabel camSetMatrices

/* writes element [1][1] of the fixed matrix D_8008C788; no caller */
glabel camSetScreenYScale
    /* 35C4 800029C4 3C018009 */  lui        $at, %hi(D_8008C79C)
    /* 35C8 800029C8 E42CC79C */  swc1       $f12, %lo(D_8008C79C)($at)
    /* 35CC 800029CC 03E00008 */  jr         $ra
    /* 35D0 800029D0 00000000 */   nop
endlabel camSetScreenYScale

/* viewport over the whole screen and the fixed matrix D_8008C788; no caller */
glabel camSetScreenMatrices
    /* 35D4 800029D4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 35D8 800029D8 AFB00018 */  sw         $s0, 0x18($sp)
    /* 35DC 800029DC 00A08025 */  or         $s0, $a1, $zero
    /* 35E0 800029E0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 35E4 800029E4 AFA40020 */  sw         $a0, 0x20($sp)
    /* 35E8 800029E8 0C0175B2 */  jal        viGetSize
    /* 35EC 800029EC 00000000 */   nop
    /* 35F0 800029F0 3C0C800A */  lui        $t4, %hi(D_800A66FC)
    /* 35F4 800029F4 258C66FC */  addiu      $t4, $t4, %lo(D_800A66FC)
    /* 35F8 800029F8 8D8E0000 */  lw         $t6, 0x0($t4)
    /* 35FC 800029FC 3C0B8009 */  lui        $t3, %hi(D_8008C618)
    /* 3600 80002A00 256BC618 */  addiu      $t3, $t3, %lo(D_8008C618)
    /* 3604 80002A04 000E7900 */  sll        $t7, $t6, 4
    /* 3608 80002A08 016F2821 */  addu       $a1, $t3, $t7
    /* 360C 80002A0C 0002C040 */  sll        $t8, $v0, 1
    /* 3610 80002A10 0002CC02 */  srl        $t9, $v0, 16
    /* 3614 80002A14 00196840 */  sll        $t5, $t9, 1
    /* 3618 80002A18 8FA90020 */  lw         $t1, 0x20($sp)
    /* 361C 80002A1C A4B80050 */  sh         $t8, 0x50($a1)
    /* 3620 80002A20 A4B80052 */  sh         $t8, 0x52($a1)
    /* 3624 80002A24 A4B80058 */  sh         $t8, 0x58($a1)
    /* 3628 80002A28 A4AD005A */  sh         $t5, 0x5A($a1)
    /* 362C 80002A2C 8D280000 */  lw         $t0, 0x0($t1)
    /* 3630 80002A30 3C0FDC08 */  lui        $t7, (0xDC080008 >> 16)
    /* 3634 80002A34 35EF0008 */  ori        $t7, $t7, (0xDC080008 & 0xFFFF)
    /* 3638 80002A38 250E0008 */  addiu      $t6, $t0, 0x8
    /* 363C 80002A3C AD2E0000 */  sw         $t6, 0x0($t1)
    /* 3640 80002A40 AD0F0000 */  sw         $t7, 0x0($t0)
    /* 3644 80002A44 8D980000 */  lw         $t8, 0x0($t4)
    /* 3648 80002A48 3C018000 */  lui        $at, (0x80000050 >> 16)
    /* 364C 80002A4C 34210050 */  ori        $at, $at, (0x80000050 & 0xFFFF)
    /* 3650 80002A50 0018C900 */  sll        $t9, $t8, 4
    /* 3654 80002A54 01796821 */  addu       $t5, $t3, $t9
    /* 3658 80002A58 01A17021 */  addu       $t6, $t5, $at
    /* 365C 80002A5C AD0E0004 */  sw         $t6, 0x4($t0)
    /* 3660 80002A60 3C04800A */  lui        $a0, %hi(D_800A6AA0)
    /* 3664 80002A64 3C038009 */  lui        $v1, %hi(D_8008C788)
    /* 3668 80002A68 3C028009 */  lui        $v0, %hi(D_8008C7C8)
    /* 366C 80002A6C 2442C7C8 */  addiu      $v0, $v0, %lo(D_8008C7C8)
    /* 3670 80002A70 2463C788 */  addiu      $v1, $v1, %lo(D_8008C788)
    /* 3674 80002A74 24846AA0 */  addiu      $a0, $a0, %lo(D_800A6AA0)
  .L80002A78:
    /* 3678 80002A78 C4640000 */  lwc1       $f4, 0x0($v1)
    /* 367C 80002A7C 24630004 */  addiu      $v1, $v1, 0x4
    /* 3680 80002A80 0062082B */  sltu       $at, $v1, $v0
    /* 3684 80002A84 24840004 */  addiu      $a0, $a0, 0x4
    /* 3688 80002A88 1420FFFB */  bnez       $at, .L80002A78
    /* 368C 80002A8C E484FFFC */   swc1      $f4, -0x4($a0)
    /* 3690 80002A90 3C04800A */  lui        $a0, %hi(D_800A6AA0)
    /* 3694 80002A94 24846AA0 */  addiu      $a0, $a0, %lo(D_800A6AA0)
    /* 3698 80002A98 0C0054A6 */  jal        mtxfToMtx
    /* 369C 80002A9C 8E050000 */   lw        $a1, 0x0($s0)
    /* 36A0 80002AA0 8E0F0000 */  lw         $t7, 0x0($s0)
    /* 36A4 80002AA4 3C01800A */  lui        $at, %hi(D_800A6AE0)
    /* 36A8 80002AA8 8FA90020 */  lw         $t1, 0x20($sp)
    /* 36AC 80002AAC AC2F6AE0 */  sw         $t7, %lo(D_800A6AE0)($at)
    /* 36B0 80002AB0 8D280000 */  lw         $t0, 0x0($t1)
    /* 36B4 80002AB4 3C19DA38 */  lui        $t9, (0xDA380007 >> 16)
    /* 36B8 80002AB8 37390007 */  ori        $t9, $t9, (0xDA380007 & 0xFFFF)
    /* 36BC 80002ABC 25180008 */  addiu      $t8, $t0, 0x8
    /* 36C0 80002AC0 AD380000 */  sw         $t8, 0x0($t1)
    /* 36C4 80002AC4 AD190000 */  sw         $t9, 0x0($t0)
    /* 36C8 80002AC8 8E0D0000 */  lw         $t5, 0x0($s0)
    /* 36CC 80002ACC 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 36D0 80002AD0 3C02800A */  lui        $v0, %hi(D_800A7BB0)
    /* 36D4 80002AD4 01A17021 */  addu       $t6, $t5, $at
    /* 36D8 80002AD8 AD0E0004 */  sw         $t6, 0x4($t0)
    /* 36DC 80002ADC 8E0F0000 */  lw         $t7, 0x0($s0)
    /* 36E0 80002AE0 3C01800A */  lui        $at, %hi(D_800A7BA8)
    /* 36E4 80002AE4 24427BB0 */  addiu      $v0, $v0, %lo(D_800A7BB0)
    /* 36E8 80002AE8 25F80040 */  addiu      $t8, $t7, 0x40
    /* 36EC 80002AEC AE180000 */  sw         $t8, 0x0($s0)
    /* 36F0 80002AF0 3C03800A */  lui        $v1, %hi(D_800A7C20)
    /* 36F4 80002AF4 24637C20 */  addiu      $v1, $v1, %lo(D_800A7C20)
    /* 36F8 80002AF8 AC207BA8 */  sw         $zero, %lo(D_800A7BA8)($at)
    /* 36FC 80002AFC AC207BAC */  sw         $zero, %lo(D_800A7BAC)($at)
  .L80002B00:
    /* 3700 80002B00 24420010 */  addiu      $v0, $v0, 0x10
    /* 3704 80002B04 AC40FFF0 */  sw         $zero, -0x10($v0)
    /* 3708 80002B08 AC40FFF4 */  sw         $zero, -0xC($v0)
    /* 370C 80002B0C AC40FFF8 */  sw         $zero, -0x8($v0)
    /* 3710 80002B10 1443FFFB */  bne        $v0, $v1, .L80002B00
    /* 3714 80002B14 AC40FFFC */   sw        $zero, -0x4($v0)
    /* 3718 80002B18 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 371C 80002B1C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3720 80002B20 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3724 80002B24 03E00008 */  jr         $ra
    /* 3728 80002B28 00000000 */   nop
endlabel camSetScreenMatrices

/* Matrices of a fixed camera, for menus. */
glabel camSetFixedMatrices
    /* 372C 80002B2C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3730 80002B30 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3734 80002B34 00A08025 */  or         $s0, $a1, $zero
    /* 3738 80002B38 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 373C 80002B3C AFA40020 */  sw         $a0, 0x20($sp)
    /* 3740 80002B40 3C04800A */  lui        $a0, %hi(D_800A6C28)
    /* 3744 80002B44 3C058009 */  lui        $a1, %hi(D_8008C758)
    /* 3748 80002B48 24A5C758 */  addiu      $a1, $a1, %lo(D_8008C758)
    /* 374C 80002B4C 0C00563F */  jal        mtxfFromInverseTransform
    /* 3750 80002B50 24846C28 */   addiu     $a0, $a0, %lo(D_800A6C28)
    /* 3754 80002B54 3C04800A */  lui        $a0, %hi(D_800A6C28)
    /* 3758 80002B58 3C05800A */  lui        $a1, %hi(D_800A6AE8)
    /* 375C 80002B5C 3C06800A */  lui        $a2, %hi(D_800A6AA0)
    /* 3760 80002B60 24C66AA0 */  addiu      $a2, $a2, %lo(D_800A6AA0)
    /* 3764 80002B64 24A56AE8 */  addiu      $a1, $a1, %lo(D_800A6AE8)
    /* 3768 80002B68 0C0053FB */  jal        mtxfMul
    /* 376C 80002B6C 24846C28 */   addiu     $a0, $a0, %lo(D_800A6C28)
    /* 3770 80002B70 3C04800A */  lui        $a0, %hi(D_800A6AA0)
    /* 3774 80002B74 24846AA0 */  addiu      $a0, $a0, %lo(D_800A6AA0)
    /* 3778 80002B78 0C0054A6 */  jal        mtxfToMtx
    /* 377C 80002B7C 8E050000 */   lw        $a1, 0x0($s0)
    /* 3780 80002B80 8E0E0000 */  lw         $t6, 0x0($s0)
    /* 3784 80002B84 3C01800A */  lui        $at, %hi(D_800A6AE0)
    /* 3788 80002B88 8FA40020 */  lw         $a0, 0x20($sp)
    /* 378C 80002B8C AC2E6AE0 */  sw         $t6, %lo(D_800A6AE0)($at)
    /* 3790 80002B90 8C830000 */  lw         $v1, 0x0($a0)
    /* 3794 80002B94 3C18DA38 */  lui        $t8, (0xDA380007 >> 16)
    /* 3798 80002B98 37180007 */  ori        $t8, $t8, (0xDA380007 & 0xFFFF)
    /* 379C 80002B9C 246F0008 */  addiu      $t7, $v1, 0x8
    /* 37A0 80002BA0 AC8F0000 */  sw         $t7, 0x0($a0)
    /* 37A4 80002BA4 AC780000 */  sw         $t8, 0x0($v1)
    /* 37A8 80002BA8 8E190000 */  lw         $t9, 0x0($s0)
    /* 37AC 80002BAC 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 37B0 80002BB0 3C02800A */  lui        $v0, %hi(D_800A7BB0)
    /* 37B4 80002BB4 03214021 */  addu       $t0, $t9, $at
    /* 37B8 80002BB8 AC680004 */  sw         $t0, 0x4($v1)
    /* 37BC 80002BBC 8E090000 */  lw         $t1, 0x0($s0)
    /* 37C0 80002BC0 3C01800A */  lui        $at, %hi(D_800A7BA8)
    /* 37C4 80002BC4 24427BB0 */  addiu      $v0, $v0, %lo(D_800A7BB0)
    /* 37C8 80002BC8 252A0040 */  addiu      $t2, $t1, 0x40
    /* 37CC 80002BCC AE0A0000 */  sw         $t2, 0x0($s0)
    /* 37D0 80002BD0 3C03800A */  lui        $v1, %hi(D_800A7C20)
    /* 37D4 80002BD4 24637C20 */  addiu      $v1, $v1, %lo(D_800A7C20)
    /* 37D8 80002BD8 AC207BA8 */  sw         $zero, %lo(D_800A7BA8)($at)
    /* 37DC 80002BDC AC207BAC */  sw         $zero, %lo(D_800A7BAC)($at)
  .L80002BE0:
    /* 37E0 80002BE0 24420010 */  addiu      $v0, $v0, 0x10
    /* 37E4 80002BE4 AC40FFF0 */  sw         $zero, -0x10($v0)
    /* 37E8 80002BE8 AC40FFF4 */  sw         $zero, -0xC($v0)
    /* 37EC 80002BEC AC40FFF8 */  sw         $zero, -0x8($v0)
    /* 37F0 80002BF0 1443FFFB */  bne        $v0, $v1, .L80002BE0
    /* 37F4 80002BF4 AC40FFFC */   sw        $zero, -0x4($v0)
    /* 37F8 80002BF8 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 37FC 80002BFC 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3800 80002C00 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3804 80002C04 03E00008 */  jr         $ra
    /* 3808 80002C08 00000000 */   nop
endlabel camSetFixedMatrices

/* Viewport command of the active camera. */
glabel camSetViewport
    /* 380C 80002C0C AFA40000 */  sw         $a0, 0x0($sp)
    /* 3810 80002C10 3C09800A */  lui        $t1, %hi(D_800A66FC)
    /* 3814 80002C14 252966FC */  addiu      $t1, $t1, %lo(D_800A66FC)
    /* 3818 80002C18 8D220000 */  lw         $v0, 0x0($t1)
    /* 381C 80002C1C 3C0F8009 */  lui        $t7, %hi(D_8008C560)
    /* 3820 80002C20 3C0A8009 */  lui        $t2, %hi(D_8008C618)
    /* 3824 80002C24 00027080 */  sll        $t6, $v0, 2
    /* 3828 80002C28 01C27023 */  subu       $t6, $t6, $v0
    /* 382C 80002C2C 000E7080 */  sll        $t6, $t6, 2
    /* 3830 80002C30 01C27021 */  addu       $t6, $t6, $v0
    /* 3834 80002C34 000E7080 */  sll        $t6, $t6, 2
    /* 3838 80002C38 01EE7821 */  addu       $t7, $t7, $t6
    /* 383C 80002C3C 8DEFC560 */  lw         $t7, %lo(D_8008C560)($t7)
    /* 3840 80002C40 254AC618 */  addiu      $t2, $t2, %lo(D_8008C618)
    /* 3844 80002C44 0002C900 */  sll        $t9, $v0, 4
    /* 3848 80002C48 31F80001 */  andi       $t8, $t7, 0x1
    /* 384C 80002C4C 17000019 */  bnez       $t8, .L80002CB4
    /* 3850 80002C50 01591821 */   addu      $v1, $t2, $t9
    /* 3854 80002C54 8FAC0010 */  lw         $t4, 0x10($sp)
    /* 3858 80002C58 00075880 */  sll        $t3, $a3, 2
    /* 385C 80002C5C 00057080 */  sll        $t6, $a1, 2
    /* 3860 80002C60 00067880 */  sll        $t7, $a2, 2
    /* 3864 80002C64 000C6880 */  sll        $t5, $t4, 2
    /* 3868 80002C68 A46B0008 */  sh         $t3, 0x8($v1)
    /* 386C 80002C6C A46D000A */  sh         $t5, 0xA($v1)
    /* 3870 80002C70 A46E0000 */  sh         $t6, 0x0($v1)
    /* 3874 80002C74 A46F0002 */  sh         $t7, 0x2($v1)
    /* 3878 80002C78 8FB80000 */  lw         $t8, 0x0($sp)
    /* 387C 80002C7C 3C0BDC08 */  lui        $t3, (0xDC080008 >> 16)
    /* 3880 80002C80 356B0008 */  ori        $t3, $t3, (0xDC080008 & 0xFFFF)
    /* 3884 80002C84 8F080000 */  lw         $t0, 0x0($t8)
    /* 3888 80002C88 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 388C 80002C8C 25190008 */  addiu      $t9, $t0, 0x8
    /* 3890 80002C90 AF190000 */  sw         $t9, 0x0($t8)
    /* 3894 80002C94 AD0B0000 */  sw         $t3, 0x0($t0)
    /* 3898 80002C98 8D2C0000 */  lw         $t4, 0x0($t1)
    /* 389C 80002C9C 000C6900 */  sll        $t5, $t4, 4
    /* 38A0 80002CA0 014D7021 */  addu       $t6, $t2, $t5
    /* 38A4 80002CA4 01C17821 */  addu       $t7, $t6, $at
    /* 38A8 80002CA8 AD0F0004 */  sw         $t7, 0x4($t0)
    /* 38AC 80002CAC 03E00008 */  jr         $ra
    /* 38B0 80002CB0 00000000 */   nop
  .L80002CB4:
    /* 38B4 80002CB4 3C0A8009 */  lui        $t2, %hi(D_8008C618)
    /* 38B8 80002CB8 254AC618 */  addiu      $t2, $t2, %lo(D_8008C618)
    /* 38BC 80002CBC 8FB90000 */  lw         $t9, 0x0($sp)
    /* 38C0 80002CC0 3C0BDC08 */  lui        $t3, (0xDC080008 >> 16)
    /* 38C4 80002CC4 356B0008 */  ori        $t3, $t3, (0xDC080008 & 0xFFFF)
    /* 38C8 80002CC8 8F280000 */  lw         $t0, 0x0($t9)
    /* 38CC 80002CCC 3C0F8009 */  lui        $t7, %hi(D_8008C600)
    /* 38D0 80002CD0 3C018000 */  lui        $at, (0x800000A0 >> 16)
    /* 38D4 80002CD4 25180008 */  addiu      $t8, $t0, 0x8
    /* 38D8 80002CD8 AF380000 */  sw         $t8, 0x0($t9)
    /* 38DC 80002CDC AD0B0000 */  sw         $t3, 0x0($t0)
    /* 38E0 80002CE0 8DEFC600 */  lw         $t7, %lo(D_8008C600)($t7)
    /* 38E4 80002CE4 8D2C0000 */  lw         $t4, 0x0($t1)
    /* 38E8 80002CE8 342100A0 */  ori        $at, $at, (0x800000A0 & 0xFFFF)
    /* 38EC 80002CEC 000FC080 */  sll        $t8, $t7, 2
    /* 38F0 80002CF0 030FC021 */  addu       $t8, $t8, $t7
    /* 38F4 80002CF4 000C6900 */  sll        $t5, $t4, 4
    /* 38F8 80002CF8 014D7021 */  addu       $t6, $t2, $t5
    /* 38FC 80002CFC 0018C900 */  sll        $t9, $t8, 4
    /* 3900 80002D00 01D95821 */  addu       $t3, $t6, $t9
    /* 3904 80002D04 01616021 */  addu       $t4, $t3, $at
    /* 3908 80002D08 AD0C0004 */  sw         $t4, 0x4($t0)
    /* 390C 80002D0C 03E00008 */  jr         $ra
    /* 3910 80002D10 00000000 */   nop
endlabel camSetViewport

/* World position to projected coordinates (-1 to 1). */
glabel camProject
    /* 3914 80002D14 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 3918 80002D18 3C04800A */  lui        $a0, %hi(D_800A6AA0)
    /* 391C 80002D1C 24846AA0 */  addiu      $a0, $a0, %lo(D_800A6AA0)
    /* 3920 80002D20 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 3924 80002D24 AFA60038 */  sw         $a2, 0x38($sp)
    /* 3928 80002D28 AFA7003C */  sw         $a3, 0x3C($sp)
    /* 392C 80002D2C C484000C */  lwc1       $f4, 0xC($a0)
    /* 3930 80002D30 C488001C */  lwc1       $f8, 0x1C($a0)
    /* 3934 80002D34 C7B20038 */  lwc1       $f18, 0x38($sp)
    /* 3938 80002D38 46046182 */  mul.s      $f6, $f12, $f4
    /* 393C 80002D3C C484002C */  lwc1       $f4, 0x2C($a0)
    /* 3940 80002D40 8FAE003C */  lw         $t6, 0x3C($sp)
    /* 3944 80002D44 46087282 */  mul.s      $f10, $f14, $f8
    /* 3948 80002D48 8FAF0040 */  lw         $t7, 0x40($sp)
    /* 394C 80002D4C 8FB80044 */  lw         $t8, 0x44($sp)
    /* 3950 80002D50 46049202 */  mul.s      $f8, $f18, $f4
    /* 3954 80002D54 44056000 */  mfc1       $a1, $f12
    /* 3958 80002D58 44067000 */  mfc1       $a2, $f14
    /* 395C 80002D5C 44079000 */  mfc1       $a3, $f18
    /* 3960 80002D60 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 3964 80002D64 460A3400 */  add.s      $f16, $f6, $f10
    /* 3968 80002D68 C48A003C */  lwc1       $f10, 0x3C($a0)
    /* 396C 80002D6C AFAF0014 */  sw         $t7, 0x14($sp)
    /* 3970 80002D70 AFB80018 */  sw         $t8, 0x18($sp)
    /* 3974 80002D74 46088180 */  add.s      $f6, $f16, $f8
    /* 3978 80002D78 46065000 */  add.s      $f0, $f10, $f6
    /* 397C 80002D7C 0C0053B4 */  jal        mtxfTransformPoint
    /* 3980 80002D80 E7A0002C */   swc1      $f0, 0x2C($sp)
    /* 3984 80002D84 C7A0002C */  lwc1       $f0, 0x2C($sp)
    /* 3988 80002D88 44802000 */  mtc1       $zero, $f4
    /* 398C 80002D8C 8FA2003C */  lw         $v0, 0x3C($sp)
    /* 3990 80002D90 8FA30040 */  lw         $v1, 0x40($sp)
    /* 3994 80002D94 46040032 */  c.eq.s     $f0, $f4
    /* 3998 80002D98 8FA40044 */  lw         $a0, 0x44($sp)
    /* 399C 80002D9C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 39A0 80002DA0 4503000D */  bc1tl      .L80002DD8
    /* 39A4 80002DA4 8FBF0024 */   lw        $ra, 0x24($sp)
    /* 39A8 80002DA8 44818000 */  mtc1       $at, $f16
    /* 39AC 80002DAC C4480000 */  lwc1       $f8, 0x0($v0)
    /* 39B0 80002DB0 46008003 */  div.s      $f0, $f16, $f0
    /* 39B4 80002DB4 46004282 */  mul.s      $f10, $f8, $f0
    /* 39B8 80002DB8 E44A0000 */  swc1       $f10, 0x0($v0)
    /* 39BC 80002DBC C4660000 */  lwc1       $f6, 0x0($v1)
    /* 39C0 80002DC0 46003482 */  mul.s      $f18, $f6, $f0
    /* 39C4 80002DC4 E4720000 */  swc1       $f18, 0x0($v1)
    /* 39C8 80002DC8 C4840000 */  lwc1       $f4, 0x0($a0)
    /* 39CC 80002DCC 46002402 */  mul.s      $f16, $f4, $f0
    /* 39D0 80002DD0 E4900000 */  swc1       $f16, 0x0($a0)
    /* 39D4 80002DD4 8FBF0024 */  lw         $ra, 0x24($sp)
  .L80002DD8:
    /* 39D8 80002DD8 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 39DC 80002DDC 03E00008 */  jr         $ra
    /* 39E0 80002DE0 00000000 */   nop
endlabel camProject

/* Projected coordinates back to world position. */
glabel camUnproject
    /* 39E4 80002DE4 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 39E8 80002DE8 3C02800A */  lui        $v0, %hi(D_800A6AA0)
    /* 39EC 80002DEC 24426AA0 */  addiu      $v0, $v0, %lo(D_800A6AA0)
    /* 39F0 80002DF0 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 39F4 80002DF4 AFA60030 */  sw         $a2, 0x30($sp)
    /* 39F8 80002DF8 AFA70034 */  sw         $a3, 0x34($sp)
    /* 39FC 80002DFC C444000C */  lwc1       $f4, 0xC($v0)
    /* 3A00 80002E00 C448001C */  lwc1       $f8, 0x1C($v0)
    /* 3A04 80002E04 C7B20030 */  lwc1       $f18, 0x30($sp)
    /* 3A08 80002E08 46046182 */  mul.s      $f6, $f12, $f4
    /* 3A0C 80002E0C C444002C */  lwc1       $f4, 0x2C($v0)
    /* 3A10 80002E10 3C04800A */  lui        $a0, %hi(D_800A6B68)
    /* 3A14 80002E14 46087282 */  mul.s      $f10, $f14, $f8
    /* 3A18 80002E18 24846B68 */  addiu      $a0, $a0, %lo(D_800A6B68)
    /* 3A1C 80002E1C 46049202 */  mul.s      $f8, $f18, $f4
    /* 3A20 80002E20 44802000 */  mtc1       $zero, $f4
    /* 3A24 80002E24 460A3400 */  add.s      $f16, $f6, $f10
    /* 3A28 80002E28 C44A003C */  lwc1       $f10, 0x3C($v0)
    /* 3A2C 80002E2C 46088180 */  add.s      $f6, $f16, $f8
    /* 3A30 80002E30 46065000 */  add.s      $f0, $f10, $f6
    /* 3A34 80002E34 46040032 */  c.eq.s     $f0, $f4
    /* 3A38 80002E38 00000000 */  nop
    /* 3A3C 80002E3C 45030008 */  bc1tl      .L80002E60
    /* 3A40 80002E40 8FAE0034 */   lw        $t6, 0x34($sp)
    /* 3A44 80002E44 46006302 */  mul.s      $f12, $f12, $f0
    /* 3A48 80002E48 00000000 */  nop
    /* 3A4C 80002E4C 46007382 */  mul.s      $f14, $f14, $f0
    /* 3A50 80002E50 00000000 */  nop
    /* 3A54 80002E54 46009402 */  mul.s      $f16, $f18, $f0
    /* 3A58 80002E58 E7B00030 */  swc1       $f16, 0x30($sp)
    /* 3A5C 80002E5C 8FAE0034 */  lw         $t6, 0x34($sp)
  .L80002E60:
    /* 3A60 80002E60 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 3A64 80002E64 8FB8003C */  lw         $t8, 0x3C($sp)
    /* 3A68 80002E68 44056000 */  mfc1       $a1, $f12
    /* 3A6C 80002E6C 44067000 */  mfc1       $a2, $f14
    /* 3A70 80002E70 8FA70030 */  lw         $a3, 0x30($sp)
    /* 3A74 80002E74 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 3A78 80002E78 AFAF0014 */  sw         $t7, 0x14($sp)
    /* 3A7C 80002E7C 0C0053B4 */  jal        mtxfTransformPoint
    /* 3A80 80002E80 AFB80018 */   sw        $t8, 0x18($sp)
    /* 3A84 80002E84 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 3A88 80002E88 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 3A8C 80002E8C 03E00008 */  jr         $ra
    /* 3A90 80002E90 00000000 */   nop
endlabel camUnproject

/* Projected coordinates to screen pixels. */
glabel camToScreen
    /* 3A94 80002E94 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 3A98 80002E98 F7B40008 */  sdc1       $f20, 0x8($sp)
    /* 3A9C 80002E9C 4486A000 */  mtc1       $a2, $f20
    /* 3AA0 80002EA0 3C038009 */  lui        $v1, %hi(D_8008C618)
    /* 3AA4 80002EA4 10E0000F */  beqz       $a3, .L80002EE4
    /* 3AA8 80002EA8 2463C618 */   addiu     $v1, $v1, %lo(D_8008C618)
    /* 3AAC 80002EAC 846E0000 */  lh         $t6, 0x0($v1)
    /* 3AB0 80002EB0 84780008 */  lh         $t8, 0x8($v1)
    /* 3AB4 80002EB4 000E7883 */  sra        $t7, $t6, 2
    /* 3AB8 80002EB8 448F2000 */  mtc1       $t7, $f4
    /* 3ABC 80002EBC 0018C883 */  sra        $t9, $t8, 2
    /* 3AC0 80002EC0 44994000 */  mtc1       $t9, $f8
    /* 3AC4 80002EC4 468021A0 */  cvt.s.w    $f6, $f4
    /* 3AC8 80002EC8 468042A0 */  cvt.s.w    $f10, $f8
    /* 3ACC 80002ECC 46066302 */  mul.s      $f12, $f12, $f6
    /* 3AD0 80002ED0 460A6300 */  add.s      $f12, $f12, $f10
    /* 3AD4 80002ED4 4600640D */  trunc.w.s  $f16, $f12
    /* 3AD8 80002ED8 44098000 */  mfc1       $t1, $f16
    /* 3ADC 80002EDC 00000000 */  nop
    /* 3AE0 80002EE0 ACE90000 */  sw         $t1, 0x0($a3)
  .L80002EE4:
    /* 3AE4 80002EE4 8FA20020 */  lw         $v0, 0x20($sp)
    /* 3AE8 80002EE8 3C038009 */  lui        $v1, %hi(D_8008C618)
    /* 3AEC 80002EEC 2463C618 */  addiu      $v1, $v1, %lo(D_8008C618)
    /* 3AF0 80002EF0 50400012 */  beql       $v0, $zero, .L80002F3C
    /* 3AF4 80002EF4 8FA20024 */   lw        $v0, 0x24($sp)
    /* 3AF8 80002EF8 846A0002 */  lh         $t2, 0x2($v1)
    /* 3AFC 80002EFC 846C000A */  lh         $t4, 0xA($v1)
    /* 3B00 80002F00 241800F0 */  addiu      $t8, $zero, 0xF0
    /* 3B04 80002F04 000A5883 */  sra        $t3, $t2, 2
    /* 3B08 80002F08 448B9000 */  mtc1       $t3, $f18
    /* 3B0C 80002F0C 000C6883 */  sra        $t5, $t4, 2
    /* 3B10 80002F10 448D3000 */  mtc1       $t5, $f6
    /* 3B14 80002F14 46809120 */  cvt.s.w    $f4, $f18
    /* 3B18 80002F18 46803220 */  cvt.s.w    $f8, $f6
    /* 3B1C 80002F1C 46047382 */  mul.s      $f14, $f14, $f4
    /* 3B20 80002F20 46087380 */  add.s      $f14, $f14, $f8
    /* 3B24 80002F24 4600728D */  trunc.w.s  $f10, $f14
    /* 3B28 80002F28 440F5000 */  mfc1       $t7, $f10
    /* 3B2C 80002F2C 00000000 */  nop
    /* 3B30 80002F30 030FC823 */  subu       $t9, $t8, $t7
    /* 3B34 80002F34 AC590000 */  sw         $t9, 0x0($v0)
    /* 3B38 80002F38 8FA20024 */  lw         $v0, 0x24($sp)
  .L80002F3C:
    /* 3B3C 80002F3C 50400010 */  beql       $v0, $zero, .L80002F80
    /* 3B40 80002F40 D7B40008 */   ldc1      $f20, 0x8($sp)
    /* 3B44 80002F44 84680004 */  lh         $t0, 0x4($v1)
    /* 3B48 80002F48 846A000C */  lh         $t2, 0xC($v1)
    /* 3B4C 80002F4C 00084940 */  sll        $t1, $t0, 5
    /* 3B50 80002F50 44898000 */  mtc1       $t1, $f16
    /* 3B54 80002F54 000A5940 */  sll        $t3, $t2, 5
    /* 3B58 80002F58 448B2000 */  mtc1       $t3, $f4
    /* 3B5C 80002F5C 468084A0 */  cvt.s.w    $f18, $f16
    /* 3B60 80002F60 468021A0 */  cvt.s.w    $f6, $f4
    /* 3B64 80002F64 4612A502 */  mul.s      $f20, $f20, $f18
    /* 3B68 80002F68 4606A500 */  add.s      $f20, $f20, $f6
    /* 3B6C 80002F6C 4600A20D */  trunc.w.s  $f8, $f20
    /* 3B70 80002F70 440D4000 */  mfc1       $t5, $f8
    /* 3B74 80002F74 00000000 */  nop
    /* 3B78 80002F78 AC4D0000 */  sw         $t5, 0x0($v0)
    /* 3B7C 80002F7C D7B40008 */  ldc1       $f20, 0x8($sp)
  .L80002F80:
    /* 3B80 80002F80 03E00008 */  jr         $ra
    /* 3B84 80002F84 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel camToScreen

/* Screen pixels to projected coordinates. */
glabel camFromScreen
    /* 3B88 80002F88 3C028009 */  lui        $v0, %hi(D_8008C618)
    /* 3B8C 80002F8C 2442C618 */  addiu      $v0, $v0, %lo(D_8008C618)
    /* 3B90 80002F90 844E0008 */  lh         $t6, 0x8($v0)
    /* 3B94 80002F94 84580000 */  lh         $t8, 0x0($v0)
    /* 3B98 80002F98 240800F0 */  addiu      $t0, $zero, 0xF0
    /* 3B9C 80002F9C 000E7883 */  sra        $t7, $t6, 2
    /* 3BA0 80002FA0 008F2023 */  subu       $a0, $a0, $t7
    /* 3BA4 80002FA4 0018C883 */  sra        $t9, $t8, 2
    /* 3BA8 80002FA8 44994000 */  mtc1       $t9, $f8
    /* 3BAC 80002FAC 44842000 */  mtc1       $a0, $f4
    /* 3BB0 80002FB0 01052823 */  subu       $a1, $t0, $a1
    /* 3BB4 80002FB4 468042A0 */  cvt.s.w    $f10, $f8
    /* 3BB8 80002FB8 468021A0 */  cvt.s.w    $f6, $f4
    /* 3BBC 80002FBC 460A3403 */  div.s      $f16, $f6, $f10
    /* 3BC0 80002FC0 E4F00000 */  swc1       $f16, 0x0($a3)
    /* 3BC4 80002FC4 8449000A */  lh         $t1, 0xA($v0)
    /* 3BC8 80002FC8 844B0002 */  lh         $t3, 0x2($v0)
    /* 3BCC 80002FCC 8FAD0010 */  lw         $t5, 0x10($sp)
    /* 3BD0 80002FD0 00095083 */  sra        $t2, $t1, 2
    /* 3BD4 80002FD4 00AA2823 */  subu       $a1, $a1, $t2
    /* 3BD8 80002FD8 000B6083 */  sra        $t4, $t3, 2
    /* 3BDC 80002FDC 448C4000 */  mtc1       $t4, $f8
    /* 3BE0 80002FE0 44859000 */  mtc1       $a1, $f18
    /* 3BE4 80002FE4 468041A0 */  cvt.s.w    $f6, $f8
    /* 3BE8 80002FE8 46809120 */  cvt.s.w    $f4, $f18
    /* 3BEC 80002FEC 46062283 */  div.s      $f10, $f4, $f6
    /* 3BF0 80002FF0 E5AA0000 */  swc1       $f10, 0x0($t5)
    /* 3BF4 80002FF4 844E000C */  lh         $t6, 0xC($v0)
    /* 3BF8 80002FF8 84580004 */  lh         $t8, 0x4($v0)
    /* 3BFC 80002FFC 8FA80014 */  lw         $t0, 0x14($sp)
    /* 3C00 80003000 000E7940 */  sll        $t7, $t6, 5
    /* 3C04 80003004 00CF3023 */  subu       $a2, $a2, $t7
    /* 3C08 80003008 0018C940 */  sll        $t9, $t8, 5
    /* 3C0C 8000300C 44994000 */  mtc1       $t9, $f8
    /* 3C10 80003010 44868000 */  mtc1       $a2, $f16
    /* 3C14 80003014 46804120 */  cvt.s.w    $f4, $f8
    /* 3C18 80003018 468084A0 */  cvt.s.w    $f18, $f16
    /* 3C1C 8000301C 46049183 */  div.s      $f6, $f18, $f4
    /* 3C20 80003020 E5060000 */  swc1       $f6, 0x0($t0)
    /* 3C24 80003024 03E00008 */  jr         $ra
    /* 3C28 80003028 00000000 */   nop
endlabel camFromScreen

/* DKR 69%. */
glabel camResetViewport
    /* 3C2C 8000302C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3C30 80003030 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3C34 80003034 240E0004 */  addiu      $t6, $zero, 0x4
    /* 3C38 80003038 3C01800A */  lui        $at, %hi(D_800A66FC)
    /* 3C3C 8000303C AC2E66FC */  sw         $t6, %lo(D_800A66FC)($at)
    /* 3C40 80003040 0C0175B2 */  jal        viGetSize
    /* 3C44 80003044 AFA40020 */   sw        $a0, 0x20($sp)
    /* 3C48 80003048 3C0F800A */  lui        $t7, %hi(D_800A66FC)
    /* 3C4C 8000304C 8DEF66FC */  lw         $t7, %lo(D_800A66FC)($t7)
    /* 3C50 80003050 3C198009 */  lui        $t9, %hi(D_8008C560)
    /* 3C54 80003054 8FA40020 */  lw         $a0, 0x20($sp)
    /* 3C58 80003058 000FC080 */  sll        $t8, $t7, 2
    /* 3C5C 8000305C 030FC023 */  subu       $t8, $t8, $t7
    /* 3C60 80003060 0018C080 */  sll        $t8, $t8, 2
    /* 3C64 80003064 030FC021 */  addu       $t8, $t8, $t7
    /* 3C68 80003068 0018C080 */  sll        $t8, $t8, 2
    /* 3C6C 8000306C 0338C821 */  addu       $t9, $t9, $t8
    /* 3C70 80003070 8F39C560 */  lw         $t9, %lo(D_8008C560)($t9)
    /* 3C74 80003074 00024402 */  srl        $t0, $v0, 16
    /* 3C78 80003078 3049FFFF */  andi       $t1, $v0, 0xFFFF
    /* 3C7C 8000307C 332A0001 */  andi       $t2, $t9, 0x1
    /* 3C80 80003080 1540002B */  bnez       $t2, .L80003130
    /* 3C84 80003084 3C014080 */   lui       $at, (0x40800000 >> 16)
    /* 3C88 80003088 44810000 */  mtc1       $at, $f0
    /* 3C8C 8000308C 3C0CED00 */  lui        $t4, (0xED000000 >> 16)
    /* 3C90 80003090 8C820000 */  lw         $v0, 0x0($a0)
    /* 3C94 80003094 252DFFFF */  addiu      $t5, $t1, -0x1
    /* 3C98 80003098 448D2000 */  mtc1       $t5, $f4
    /* 3C9C 8000309C 244B0008 */  addiu      $t3, $v0, 0x8
    /* 3CA0 800030A0 AC8B0000 */  sw         $t3, 0x0($a0)
    /* 3CA4 800030A4 AC4C0000 */  sw         $t4, 0x0($v0)
    /* 3CA8 800030A8 05A10005 */  bgez       $t5, .L800030C0
    /* 3CAC 800030AC 468021A0 */   cvt.s.w   $f6, $f4
    /* 3CB0 800030B0 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 3CB4 800030B4 44814000 */  mtc1       $at, $f8
    /* 3CB8 800030B8 00000000 */  nop
    /* 3CBC 800030BC 46083180 */  add.s      $f6, $f6, $f8
  .L800030C0:
    /* 3CC0 800030C0 46003282 */  mul.s      $f10, $f6, $f0
    /* 3CC4 800030C4 250AFFFF */  addiu      $t2, $t0, -0x1
    /* 3CC8 800030C8 448A9000 */  mtc1       $t2, $f18
    /* 3CCC 800030CC 00092842 */  srl        $a1, $t1, 1
    /* 3CD0 800030D0 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 3CD4 800030D4 00A03825 */  or         $a3, $a1, $zero
    /* 3CD8 800030D8 00083042 */  srl        $a2, $t0, 1
    /* 3CDC 800030DC 4600540D */  trunc.w.s  $f16, $f10
    /* 3CE0 800030E0 46809120 */  cvt.s.w    $f4, $f18
    /* 3CE4 800030E4 440F8000 */  mfc1       $t7, $f16
    /* 3CE8 800030E8 00000000 */  nop
    /* 3CEC 800030EC 31F80FFF */  andi       $t8, $t7, 0xFFF
    /* 3CF0 800030F0 05410004 */  bgez       $t2, .L80003104
    /* 3CF4 800030F4 0018CB00 */   sll       $t9, $t8, 12
    /* 3CF8 800030F8 44814000 */  mtc1       $at, $f8
    /* 3CFC 800030FC 00000000 */  nop
    /* 3D00 80003100 46082100 */  add.s      $f4, $f4, $f8
  .L80003104:
    /* 3D04 80003104 46002182 */  mul.s      $f6, $f4, $f0
    /* 3D08 80003108 4600328D */  trunc.w.s  $f10, $f6
    /* 3D0C 8000310C 440C5000 */  mfc1       $t4, $f10
    /* 3D10 80003110 00000000 */  nop
    /* 3D14 80003114 318D0FFF */  andi       $t5, $t4, 0xFFF
    /* 3D18 80003118 032D7025 */  or         $t6, $t9, $t5
    /* 3D1C 8000311C AC4E0004 */  sw         $t6, 0x4($v0)
    /* 3D20 80003120 0C000B03 */  jal        camSetViewport
    /* 3D24 80003124 AFA60010 */   sw        $a2, 0x10($sp)
    /* 3D28 80003128 10000009 */  b          .L80003150
    /* 3D2C 8000312C 00000000 */   nop
  .L80003130:
    /* 3D30 80003130 0C000924 */  jal        camSetScissor
    /* 3D34 80003134 AFA40020 */   sw        $a0, 0x20($sp)
    /* 3D38 80003138 8FA40020 */  lw         $a0, 0x20($sp)
    /* 3D3C 8000313C 00002825 */  or         $a1, $zero, $zero
    /* 3D40 80003140 00003025 */  or         $a2, $zero, $zero
    /* 3D44 80003144 00003825 */  or         $a3, $zero, $zero
    /* 3D48 80003148 0C000B03 */  jal        camSetViewport
    /* 3D4C 8000314C AFA00010 */   sw        $zero, 0x10($sp)
  .L80003150:
    /* 3D50 80003150 3C01800A */  lui        $at, %hi(D_800A66FC)
    /* 3D54 80003154 AC2066FC */  sw         $zero, %lo(D_800A66FC)($at)
    /* 3D58 80003158 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 3D5C 8000315C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3D60 80003160 03E00008 */  jr         $ra
    /* 3D64 80003164 00000000 */   nop
endlabel camResetViewport

/* Matrix of a map block (640 units a step) as display list command. */
glabel camPushBlockMatrix
    /* 3D68 80003168 27BDFFA0 */  addiu      $sp, $sp, -0x60
    /* 3D6C 8000316C 3C014420 */  lui        $at, (0x44200000 >> 16)
    /* 3D70 80003170 44810000 */  mtc1       $at, $f0
    /* 3D74 80003174 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3D78 80003178 AFA40060 */  sw         $a0, 0x60($sp)
    /* 3D7C 8000317C AFA50064 */  sw         $a1, 0x64($sp)
    /* 3D80 80003180 AFA60068 */  sw         $a2, 0x68($sp)
    /* 3D84 80003184 AFA7006C */  sw         $a3, 0x6C($sp)
    /* 3D88 80003188 8FAE0068 */  lw         $t6, 0x68($sp)
    /* 3D8C 8000318C 8FB80070 */  lw         $t8, 0x70($sp)
    /* 3D90 80003190 8FAF006C */  lw         $t7, 0x6C($sp)
    /* 3D94 80003194 448E2000 */  mtc1       $t6, $f4
    /* 3D98 80003198 44988000 */  mtc1       $t8, $f16
    /* 3D9C 8000319C 448F5000 */  mtc1       $t7, $f10
    /* 3DA0 800031A0 468021A0 */  cvt.s.w    $f6, $f4
    /* 3DA4 800031A4 3C04800A */  lui        $a0, %hi(D_800A6A60)
    /* 3DA8 800031A8 24846A60 */  addiu      $a0, $a0, %lo(D_800A6A60)
    /* 3DAC 800031AC 468084A0 */  cvt.s.w    $f18, $f16
    /* 3DB0 800031B0 46003202 */  mul.s      $f8, $f6, $f0
    /* 3DB4 800031B4 00000000 */  nop
    /* 3DB8 800031B8 46009102 */  mul.s      $f4, $f18, $f0
    /* 3DBC 800031BC 44054000 */  mfc1       $a1, $f8
    /* 3DC0 800031C0 468052A0 */  cvt.s.w    $f10, $f10
    /* 3DC4 800031C4 44072000 */  mfc1       $a3, $f4
    /* 3DC8 800031C8 44065000 */  mfc1       $a2, $f10
    /* 3DCC 800031CC 0C0057DF */  jal        mtxfFromTranslation
    /* 3DD0 800031D0 00000000 */   nop
    /* 3DD4 800031D4 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 3DD8 800031D8 C7A00074 */  lwc1       $f0, 0x74($sp)
    /* 3DDC 800031DC 44813000 */  mtc1       $at, $f6
    /* 3DE0 800031E0 00000000 */  nop
    /* 3DE4 800031E4 46060032 */  c.eq.s     $f0, $f6
    /* 3DE8 800031E8 00000000 */  nop
    /* 3DEC 800031EC 4503000C */  bc1tl      .L80003220
    /* 3DF0 800031F0 8FB90064 */   lw        $t9, 0x64($sp)
    /* 3DF4 800031F4 44050000 */  mfc1       $a1, $f0
    /* 3DF8 800031F8 44060000 */  mfc1       $a2, $f0
    /* 3DFC 800031FC 44070000 */  mfc1       $a3, $f0
    /* 3E00 80003200 0C0057F2 */  jal        mtxfFromScale
    /* 3E04 80003204 27A40020 */   addiu     $a0, $sp, 0x20
    /* 3E08 80003208 3C05800A */  lui        $a1, %hi(D_800A6A60)
    /* 3E0C 8000320C 24A56A60 */  addiu      $a1, $a1, %lo(D_800A6A60)
    /* 3E10 80003210 00A03025 */  or         $a2, $a1, $zero
    /* 3E14 80003214 0C0053FB */  jal        mtxfMul
    /* 3E18 80003218 27A40020 */   addiu     $a0, $sp, 0x20
    /* 3E1C 8000321C 8FB90064 */  lw         $t9, 0x64($sp)
  .L80003220:
    /* 3E20 80003220 3C04800A */  lui        $a0, %hi(D_800A6A60)
    /* 3E24 80003224 24846A60 */  addiu      $a0, $a0, %lo(D_800A6A60)
    /* 3E28 80003228 0C0054CC */  jal        mtxfToMtxAffine
    /* 3E2C 8000322C 8F250000 */   lw        $a1, 0x0($t9)
    /* 3E30 80003230 8FA40064 */  lw         $a0, 0x64($sp)
    /* 3E34 80003234 8FA50060 */  lw         $a1, 0x60($sp)
    /* 3E38 80003238 8CA30000 */  lw         $v1, 0x0($a1)
    /* 3E3C 8000323C 3C09DA38 */  lui        $t1, (0xDA380003 >> 16)
    /* 3E40 80003240 35290003 */  ori        $t1, $t1, (0xDA380003 & 0xFFFF)
    /* 3E44 80003244 24680008 */  addiu      $t0, $v1, 0x8
    /* 3E48 80003248 ACA80000 */  sw         $t0, 0x0($a1)
    /* 3E4C 8000324C AC690000 */  sw         $t1, 0x0($v1)
    /* 3E50 80003250 8C8A0000 */  lw         $t2, 0x0($a0)
    /* 3E54 80003254 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 3E58 80003258 01415821 */  addu       $t3, $t2, $at
    /* 3E5C 8000325C AC6B0004 */  sw         $t3, 0x4($v1)
    /* 3E60 80003260 8C8C0000 */  lw         $t4, 0x0($a0)
    /* 3E64 80003264 258D0040 */  addiu      $t5, $t4, 0x40
    /* 3E68 80003268 AC8D0000 */  sw         $t5, 0x0($a0)
    /* 3E6C 8000326C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3E70 80003270 03E00008 */  jr         $ra
    /* 3E74 80003274 27BD0060 */   addiu     $sp, $sp, 0x60
endlabel camPushBlockMatrix

/* always 1; asked by objDrawPlain */
glabel camReturnOne
    /* 3E78 80003278 AFA40000 */  sw         $a0, 0x0($sp)
    /* 3E7C 8000327C AFA50004 */  sw         $a1, 0x4($sp)
    /* 3E80 80003280 AFA60008 */  sw         $a2, 0x8($sp)
    /* 3E84 80003284 AFA7000C */  sw         $a3, 0xC($sp)
    /* 3E88 80003288 24020001 */  addiu      $v0, $zero, 0x1
    /* 3E8C 8000328C 03E00008 */  jr         $ra
    /* 3E90 80003290 00000000 */   nop
endlabel camReturnOne

/* nothing but a return */
glabel camEmpty3294
    /* 3E94 80003294 AFA40000 */  sw         $a0, 0x0($sp)
    /* 3E98 80003298 AFA50004 */  sw         $a1, 0x4($sp)
    /* 3E9C 8000329C AFA60008 */  sw         $a2, 0x8($sp)
    /* 3EA0 800032A0 AFA7000C */  sw         $a3, 0xC($sp)
    /* 3EA4 800032A4 03E00008 */  jr         $ra
    /* 3EA8 800032A8 00000000 */   nop
endlabel camEmpty3294

/* nothing but a return */
glabel camEmpty32AC
    /* 3EAC 800032AC AFA40000 */  sw         $a0, 0x0($sp)
    /* 3EB0 800032B0 AFA50004 */  sw         $a1, 0x4($sp)
    /* 3EB4 800032B4 AFA60008 */  sw         $a2, 0x8($sp)
    /* 3EB8 800032B8 AFA7000C */  sw         $a3, 0xC($sp)
    /* 3EBC 800032BC 03E00008 */  jr         $ra
    /* 3EC0 800032C0 00000000 */   nop
endlabel camEmpty32AC

/* Matrix of a position, angles and scale as display list command. */
glabel camPushTransform
    /* 3EC4 800032C4 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 3EC8 800032C8 AFB10018 */  sw         $s1, 0x18($sp)
    /* 3ECC 800032CC AFB00014 */  sw         $s0, 0x14($sp)
    /* 3ED0 800032D0 44876000 */  mtc1       $a3, $f12
    /* 3ED4 800032D4 8FA7003C */  lw         $a3, 0x3C($sp)
    /* 3ED8 800032D8 00C08025 */  or         $s0, $a2, $zero
    /* 3EDC 800032DC 00808825 */  or         $s1, $a0, $zero
    /* 3EE0 800032E0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3EE4 800032E4 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 3EE8 800032E8 14E00004 */  bnez       $a3, .L800032FC
    /* 3EEC 800032EC 3C01800A */   lui       $at, %hi(D_80098390)
    /* 3EF0 800032F0 3C04800A */  lui        $a0, %hi(D_800A6A60)
    /* 3EF4 800032F4 10000002 */  b          .L80003300
    /* 3EF8 800032F8 24846A60 */   addiu     $a0, $a0, %lo(D_800A6A60)
  .L800032FC:
    /* 3EFC 800032FC 00E02025 */  or         $a0, $a3, $zero
  .L80003300:
    /* 3F00 80003300 C4228390 */  lwc1       $f2, %lo(D_80098390)($at)
    /* 3F04 80003304 3C018009 */  lui        $at, %hi(D_80092A70)
    /* 3F08 80003308 C4262A70 */  lwc1       $f6, %lo(D_80092A70)($at)
    /* 3F0C 8000330C C604000C */  lwc1       $f4, 0xC($s0)
    /* 3F10 80003310 3C018009 */  lui        $at, %hi(D_80092A74)
    /* 3F14 80003314 C60A0014 */  lwc1       $f10, 0x14($s0)
    /* 3F18 80003318 46062201 */  sub.s      $f8, $f4, $f6
    /* 3F1C 8000331C E608000C */  swc1       $f8, 0xC($s0)
    /* 3F20 80003320 C600000C */  lwc1       $f0, 0xC($s0)
    /* 3F24 80003324 C4302A74 */  lwc1       $f16, %lo(D_80092A74)($at)
    /* 3F28 80003328 3C01800A */  lui        $at, %hi(D_80098394)
    /* 3F2C 8000332C 4600103C */  c.lt.s     $f2, $f0
    /* 3F30 80003330 46105481 */  sub.s      $f18, $f10, $f16
    /* 3F34 80003334 4501000F */  bc1t       .L80003374
    /* 3F38 80003338 E6120014 */   swc1      $f18, 0x14($s0)
    /* 3F3C 8000333C C42E8394 */  lwc1       $f14, %lo(D_80098394)($at)
    /* 3F40 80003340 460E003C */  c.lt.s     $f0, $f14
    /* 3F44 80003344 00000000 */  nop
    /* 3F48 80003348 4501000A */  bc1t       .L80003374
    /* 3F4C 8000334C 00000000 */   nop
    /* 3F50 80003350 C6000014 */  lwc1       $f0, 0x14($s0)
    /* 3F54 80003354 4600103C */  c.lt.s     $f2, $f0
    /* 3F58 80003358 00000000 */  nop
    /* 3F5C 8000335C 45010005 */  bc1t       .L80003374
    /* 3F60 80003360 00000000 */   nop
    /* 3F64 80003364 460E003C */  c.lt.s     $f0, $f14
    /* 3F68 80003368 02002825 */  or         $a1, $s0, $zero
    /* 3F6C 8000336C 45020018 */  bc1fl      .L800033D0
    /* 3F70 80003370 AFA40024 */   sw        $a0, 0x24($sp)
  .L80003374:
    /* 3F74 80003374 0C0057EF */  jal        mtxGetIdentity
    /* 3F78 80003378 00000000 */   nop
    /* 3F7C 8000337C 8E230000 */  lw         $v1, 0x0($s1)
    /* 3F80 80003380 3C0FDA38 */  lui        $t7, (0xDA380003 >> 16)
    /* 3F84 80003384 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 3F88 80003388 246E0008 */  addiu      $t6, $v1, 0x8
    /* 3F8C 8000338C AE2E0000 */  sw         $t6, 0x0($s1)
    /* 3F90 80003390 0041C021 */  addu       $t8, $v0, $at
    /* 3F94 80003394 35EF0003 */  ori        $t7, $t7, (0xDA380003 & 0xFFFF)
    /* 3F98 80003398 AC6F0000 */  sw         $t7, 0x0($v1)
    /* 3F9C 8000339C AC780004 */  sw         $t8, 0x4($v1)
    /* 3FA0 800033A0 3C018009 */  lui        $at, %hi(D_80092A70)
    /* 3FA4 800033A4 C4262A70 */  lwc1       $f6, %lo(D_80092A70)($at)
    /* 3FA8 800033A8 C604000C */  lwc1       $f4, 0xC($s0)
    /* 3FAC 800033AC 3C018009 */  lui        $at, %hi(D_80092A74)
    /* 3FB0 800033B0 C60A0014 */  lwc1       $f10, 0x14($s0)
    /* 3FB4 800033B4 46062200 */  add.s      $f8, $f4, $f6
    /* 3FB8 800033B8 E608000C */  swc1       $f8, 0xC($s0)
    /* 3FBC 800033BC C4302A74 */  lwc1       $f16, %lo(D_80092A74)($at)
    /* 3FC0 800033C0 46105480 */  add.s      $f18, $f10, $f16
    /* 3FC4 800033C4 1000003C */  b          .L800034B8
    /* 3FC8 800033C8 E6120014 */   swc1      $f18, 0x14($s0)
    /* 3FCC 800033CC AFA40024 */  sw         $a0, 0x24($sp)
  .L800033D0:
    /* 3FD0 800033D0 0C0055AE */  jal        mtxfFromTransform
    /* 3FD4 800033D4 E7AC0034 */   swc1      $f12, 0x34($sp)
    /* 3FD8 800033D8 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 3FDC 800033DC C7AC0034 */  lwc1       $f12, 0x34($sp)
    /* 3FE0 800033E0 44812000 */  mtc1       $at, $f4
    /* 3FE4 800033E4 8FA40024 */  lw         $a0, 0x24($sp)
    /* 3FE8 800033E8 8FA7003C */  lw         $a3, 0x3C($sp)
    /* 3FEC 800033EC 46046032 */  c.eq.s     $f12, $f4
    /* 3FF0 800033F0 00000000 */  nop
    /* 3FF4 800033F4 45010006 */  bc1t       .L80003410
    /* 3FF8 800033F8 00000000 */   nop
    /* 3FFC 800033FC 44056000 */  mfc1       $a1, $f12
    /* 4000 80003400 0C005623 */  jal        mtxfScaleY
    /* 4004 80003404 AFA40024 */   sw        $a0, 0x24($sp)
    /* 4008 80003408 8FA40024 */  lw         $a0, 0x24($sp)
    /* 400C 8000340C 8FA7003C */  lw         $a3, 0x3C($sp)
  .L80003410:
    /* 4010 80003410 14E00014 */  bnez       $a3, .L80003464
    /* 4014 80003414 3C0FDA38 */   lui       $t7, (0xDA380003 >> 16)
    /* 4018 80003418 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 401C 8000341C 0C0054CC */  jal        mtxfToMtxAffine
    /* 4020 80003420 8F250000 */   lw        $a1, 0x0($t9)
    /* 4024 80003424 8FA4002C */  lw         $a0, 0x2C($sp)
    /* 4028 80003428 8E230000 */  lw         $v1, 0x0($s1)
    /* 402C 8000342C 3C09DA38 */  lui        $t1, (0xDA380003 >> 16)
    /* 4030 80003430 35290003 */  ori        $t1, $t1, (0xDA380003 & 0xFFFF)
    /* 4034 80003434 24680008 */  addiu      $t0, $v1, 0x8
    /* 4038 80003438 AE280000 */  sw         $t0, 0x0($s1)
    /* 403C 8000343C AC690000 */  sw         $t1, 0x0($v1)
    /* 4040 80003440 8C8A0000 */  lw         $t2, 0x0($a0)
    /* 4044 80003444 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 4048 80003448 01415821 */  addu       $t3, $t2, $at
    /* 404C 8000344C AC6B0004 */  sw         $t3, 0x4($v1)
    /* 4050 80003450 8C8C0000 */  lw         $t4, 0x0($a0)
    /* 4054 80003454 258D0040 */  addiu      $t5, $t4, 0x40
    /* 4058 80003458 AC8D0000 */  sw         $t5, 0x0($a0)
    /* 405C 8000345C 1000000C */  b          .L80003490
    /* 4060 80003460 00000000 */   nop
  .L80003464:
    /* 4064 80003464 8E230000 */  lw         $v1, 0x0($s1)
    /* 4068 80003468 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 406C 8000346C 00E1C021 */  addu       $t8, $a3, $at
    /* 4070 80003470 246E0008 */  addiu      $t6, $v1, 0x8
    /* 4074 80003474 AE2E0000 */  sw         $t6, 0x0($s1)
    /* 4078 80003478 35EF0003 */  ori        $t7, $t7, (0xDA380003 & 0xFFFF)
    /* 407C 8000347C AC6F0000 */  sw         $t7, 0x0($v1)
    /* 4080 80003480 AC780004 */  sw         $t8, 0x4($v1)
    /* 4084 80003484 00E02025 */  or         $a0, $a3, $zero
    /* 4088 80003488 0C000F22 */  jal        mtxfQueue
    /* 408C 8000348C 24050001 */   addiu     $a1, $zero, 0x1
  .L80003490:
    /* 4090 80003490 3C018009 */  lui        $at, %hi(D_80092A70)
    /* 4094 80003494 C4282A70 */  lwc1       $f8, %lo(D_80092A70)($at)
    /* 4098 80003498 C606000C */  lwc1       $f6, 0xC($s0)
    /* 409C 8000349C 3C018009 */  lui        $at, %hi(D_80092A74)
    /* 40A0 800034A0 C6100014 */  lwc1       $f16, 0x14($s0)
    /* 40A4 800034A4 46083280 */  add.s      $f10, $f6, $f8
    /* 40A8 800034A8 E60A000C */  swc1       $f10, 0xC($s0)
    /* 40AC 800034AC C4322A74 */  lwc1       $f18, %lo(D_80092A74)($at)
    /* 40B0 800034B0 46128100 */  add.s      $f4, $f16, $f18
    /* 40B4 800034B4 E6040014 */  swc1       $f4, 0x14($s0)
  .L800034B8:
    /* 40B8 800034B8 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 40BC 800034BC 8FB00014 */  lw         $s0, 0x14($sp)
    /* 40C0 800034C0 8FB10018 */  lw         $s1, 0x18($sp)
    /* 40C4 800034C4 03E00008 */  jr         $ra
    /* 40C8 800034C8 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel camPushTransform

/* Moves the active camera and looks up its map block. */
glabel camMoveBy
    /* 40CC 800034CC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 40D0 800034D0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 40D4 800034D4 E7AC0018 */  swc1       $f12, 0x18($sp)
    /* 40D8 800034D8 E7AE001C */  swc1       $f14, 0x1C($sp)
    /* 40DC 800034DC AFA60020 */  sw         $a2, 0x20($sp)
    /* 40E0 800034E0 3C0E800A */  lui        $t6, %hi(D_800A66FC)
    /* 40E4 800034E4 8DCE66FC */  lw         $t6, %lo(D_800A66FC)($t6)
    /* 40E8 800034E8 3C18800A */  lui        $t8, %hi(D_800A6278)
    /* 40EC 800034EC 27186278 */  addiu      $t8, $t8, %lo(D_800A6278)
    /* 40F0 800034F0 000E7880 */  sll        $t7, $t6, 2
    /* 40F4 800034F4 01EE7823 */  subu       $t7, $t7, $t6
    /* 40F8 800034F8 000F7940 */  sll        $t7, $t7, 5
    /* 40FC 800034FC 01F81021 */  addu       $v0, $t7, $t8
    /* 4100 80003500 C444000C */  lwc1       $f4, 0xC($v0)
    /* 4104 80003504 C7A60018 */  lwc1       $f6, 0x18($sp)
    /* 4108 80003508 C44A0010 */  lwc1       $f10, 0x10($v0)
    /* 410C 8000350C C7B0001C */  lwc1       $f16, 0x1C($sp)
    /* 4110 80003510 46062200 */  add.s      $f8, $f4, $f6
    /* 4114 80003514 C7A60020 */  lwc1       $f6, 0x20($sp)
    /* 4118 80003518 C4440014 */  lwc1       $f4, 0x14($v0)
    /* 411C 8000351C 46105480 */  add.s      $f18, $f10, $f16
    /* 4120 80003520 E448000C */  swc1       $f8, 0xC($v0)
    /* 4124 80003524 C44C000C */  lwc1       $f12, 0xC($v0)
    /* 4128 80003528 46062200 */  add.s      $f8, $f4, $f6
    /* 412C 8000352C E4520010 */  swc1       $f18, 0x10($v0)
    /* 4130 80003530 C44E0010 */  lwc1       $f14, 0x10($v0)
    /* 4134 80003534 E4480014 */  swc1       $f8, 0x14($v0)
    /* 4138 80003538 0C011153 */  jal        trackFindBlock
    /* 413C 8000353C 8C460014 */   lw        $a2, 0x14($v0)
    /* 4140 80003540 3C19800A */  lui        $t9, %hi(D_800A66FC)
    /* 4144 80003544 8F3966FC */  lw         $t9, %lo(D_800A66FC)($t9)
    /* 4148 80003548 3C01800A */  lui        $at, %hi(D_800A62CE)
    /* 414C 8000354C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 4150 80003550 00194080 */  sll        $t0, $t9, 2
    /* 4154 80003554 01194023 */  subu       $t0, $t0, $t9
    /* 4158 80003558 00084140 */  sll        $t0, $t0, 5
    /* 415C 8000355C 00280821 */  addu       $at, $at, $t0
    /* 4160 80003560 A42262CE */  sh         $v0, %lo(D_800A62CE)($at)
    /* 4164 80003564 03E00008 */  jr         $ra
    /* 4168 80003568 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel camMoveBy

/* DKR 83%. */
glabel camMoveDir
    /* 416C 8000356C 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 4170 80003570 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 4174 80003574 AFB10018 */  sw         $s1, 0x18($sp)
    /* 4178 80003578 3C11800A */  lui        $s1, %hi(D_800A6278)
    /* 417C 8000357C 3C12800A */  lui        $s2, %hi(D_800A66FC)
    /* 4180 80003580 AFB30020 */  sw         $s3, 0x20($sp)
    /* 4184 80003584 24130060 */  addiu      $s3, $zero, 0x60
    /* 4188 80003588 265266FC */  addiu      $s2, $s2, %lo(D_800A66FC)
    /* 418C 8000358C 26316278 */  addiu      $s1, $s1, %lo(D_800A6278)
    /* 4190 80003590 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 4194 80003594 AFB00014 */  sw         $s0, 0x14($sp)
    /* 4198 80003598 E7AC0028 */  swc1       $f12, 0x28($sp)
    /* 419C 8000359C E7AE002C */  swc1       $f14, 0x2C($sp)
    /* 41A0 800035A0 AFA60030 */  sw         $a2, 0x30($sp)
    /* 41A4 800035A4 8E4E0000 */  lw         $t6, 0x0($s2)
    /* 41A8 800035A8 01D30019 */  multu      $t6, $s3
    /* 41AC 800035AC 00007812 */  mflo       $t7
    /* 41B0 800035B0 022FC021 */  addu       $t8, $s1, $t7
    /* 41B4 800035B4 0C005851 */  jal        sinCosF_B
    /* 41B8 800035B8 87040000 */   lh        $a0, 0x0($t8)
    /* 41BC 800035BC 8E590000 */  lw         $t9, 0x0($s2)
    /* 41C0 800035C0 C7A60028 */  lwc1       $f6, 0x28($sp)
    /* 41C4 800035C4 03330019 */  multu      $t9, $s3
    /* 41C8 800035C8 46003202 */  mul.s      $f8, $f6, $f0
    /* 41CC 800035CC 00004012 */  mflo       $t0
    /* 41D0 800035D0 02288021 */  addu       $s0, $s1, $t0
    /* 41D4 800035D4 C604000C */  lwc1       $f4, 0xC($s0)
    /* 41D8 800035D8 86040000 */  lh         $a0, 0x0($s0)
    /* 41DC 800035DC 46082281 */  sub.s      $f10, $f4, $f8
    /* 41E0 800035E0 0C005844 */  jal        sinCosF_A
    /* 41E4 800035E4 E60A000C */   swc1      $f10, 0xC($s0)
    /* 41E8 800035E8 8E490000 */  lw         $t1, 0x0($s2)
    /* 41EC 800035EC C7B20028 */  lwc1       $f18, 0x28($sp)
    /* 41F0 800035F0 01330019 */  multu      $t1, $s3
    /* 41F4 800035F4 46009182 */  mul.s      $f6, $f18, $f0
    /* 41F8 800035F8 00005012 */  mflo       $t2
    /* 41FC 800035FC 022A8021 */  addu       $s0, $s1, $t2
    /* 4200 80003600 C6100014 */  lwc1       $f16, 0x14($s0)
    /* 4204 80003604 86040000 */  lh         $a0, 0x0($s0)
    /* 4208 80003608 46068101 */  sub.s      $f4, $f16, $f6
    /* 420C 8000360C 0C005844 */  jal        sinCosF_A
    /* 4210 80003610 E6040014 */   swc1      $f4, 0x14($s0)
    /* 4214 80003614 8E4B0000 */  lw         $t3, 0x0($s2)
    /* 4218 80003618 C7AA0030 */  lwc1       $f10, 0x30($sp)
    /* 421C 8000361C 01730019 */  multu      $t3, $s3
    /* 4220 80003620 46005482 */  mul.s      $f18, $f10, $f0
    /* 4224 80003624 00006012 */  mflo       $t4
    /* 4228 80003628 022C8021 */  addu       $s0, $s1, $t4
    /* 422C 8000362C C608000C */  lwc1       $f8, 0xC($s0)
    /* 4230 80003630 86040000 */  lh         $a0, 0x0($s0)
    /* 4234 80003634 46124401 */  sub.s      $f16, $f8, $f18
    /* 4238 80003638 0C005851 */  jal        sinCosF_B
    /* 423C 8000363C E610000C */   swc1      $f16, 0xC($s0)
    /* 4240 80003640 8E4D0000 */  lw         $t5, 0x0($s2)
    /* 4244 80003644 C7A40030 */  lwc1       $f4, 0x30($sp)
    /* 4248 80003648 01B30019 */  multu      $t5, $s3
    /* 424C 8000364C 46002282 */  mul.s      $f10, $f4, $f0
    /* 4250 80003650 00007012 */  mflo       $t6
    /* 4254 80003654 022E8021 */  addu       $s0, $s1, $t6
    /* 4258 80003658 C6060014 */  lwc1       $f6, 0x14($s0)
    /* 425C 8000365C C60C000C */  lwc1       $f12, 0xC($s0)
    /* 4260 80003660 C60E0010 */  lwc1       $f14, 0x10($s0)
    /* 4264 80003664 460A3200 */  add.s      $f8, $f6, $f10
    /* 4268 80003668 E6080014 */  swc1       $f8, 0x14($s0)
    /* 426C 8000366C 0C011153 */  jal        trackFindBlock
    /* 4270 80003670 8E060014 */   lw        $a2, 0x14($s0)
    /* 4274 80003674 8E4F0000 */  lw         $t7, 0x0($s2)
    /* 4278 80003678 01F30019 */  multu      $t7, $s3
    /* 427C 8000367C 0000C012 */  mflo       $t8
    /* 4280 80003680 0238C821 */  addu       $t9, $s1, $t8
    /* 4284 80003684 A7220056 */  sh         $v0, 0x56($t9)
    /* 4288 80003688 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 428C 8000368C 8FB00014 */  lw         $s0, 0x14($sp)
    /* 4290 80003690 8FB10018 */  lw         $s1, 0x18($sp)
    /* 4294 80003694 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 4298 80003698 8FB30020 */  lw         $s3, 0x20($sp)
    /* 429C 8000369C 03E00008 */  jr         $ra
    /* 42A0 800036A0 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel camMoveDir

/* Unit vector from a point to the active camera. */
glabel camGetDirectionFrom
    /* 42A4 800036A4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 42A8 800036A8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 42AC 800036AC E7AC0018 */  swc1       $f12, 0x18($sp)
    /* 42B0 800036B0 AFA60020 */  sw         $a2, 0x20($sp)
    /* 42B4 800036B4 8FA40028 */  lw         $a0, 0x28($sp)
    /* 42B8 800036B8 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 42BC 800036BC 3C0E800A */  lui        $t6, %hi(D_800A66FC)
    /* 42C0 800036C0 8DCE66FC */  lw         $t6, %lo(D_800A66FC)($t6)
    /* 42C4 800036C4 3C18800A */  lui        $t8, %hi(D_800A6278)
    /* 42C8 800036C8 27186278 */  addiu      $t8, $t8, %lo(D_800A6278)
    /* 42CC 800036CC 000E7880 */  sll        $t7, $t6, 2
    /* 42D0 800036D0 01EE7823 */  subu       $t7, $t7, $t6
    /* 42D4 800036D4 000F7940 */  sll        $t7, $t7, 5
    /* 42D8 800036D8 01F81021 */  addu       $v0, $t7, $t8
    /* 42DC 800036DC C444000C */  lwc1       $f4, 0xC($v0)
    /* 42E0 800036E0 C7A60018 */  lwc1       $f6, 0x18($sp)
    /* 42E4 800036E4 46062201 */  sub.s      $f8, $f4, $f6
    /* 42E8 800036E8 E4E80000 */  swc1       $f8, 0x0($a3)
    /* 42EC 800036EC C44A0010 */  lwc1       $f10, 0x10($v0)
    /* 42F0 800036F0 460E5481 */  sub.s      $f18, $f10, $f14
    /* 42F4 800036F4 E4920000 */  swc1       $f18, 0x0($a0)
    /* 42F8 800036F8 C7A60020 */  lwc1       $f6, 0x20($sp)
    /* 42FC 800036FC C4440014 */  lwc1       $f4, 0x14($v0)
    /* 4300 80003700 46062201 */  sub.s      $f8, $f4, $f6
    /* 4304 80003704 E4A80000 */  swc1       $f8, 0x0($a1)
    /* 4308 80003708 C4E20000 */  lwc1       $f2, 0x0($a3)
    /* 430C 8000370C C4900000 */  lwc1       $f16, 0x0($a0)
    /* 4310 80003710 C4A00000 */  lwc1       $f0, 0x0($a1)
    /* 4314 80003714 46021282 */  mul.s      $f10, $f2, $f2
    /* 4318 80003718 AFA70024 */  sw         $a3, 0x24($sp)
    /* 431C 8000371C 46108482 */  mul.s      $f18, $f16, $f16
    /* 4320 80003720 46125100 */  add.s      $f4, $f10, $f18
    /* 4324 80003724 46000182 */  mul.s      $f6, $f0, $f0
    /* 4328 80003728 0C01F3F4 */  jal        sqrtf
    /* 432C 8000372C 46043300 */   add.s     $f12, $f6, $f4
    /* 4330 80003730 44804000 */  mtc1       $zero, $f8
    /* 4334 80003734 8FA40028 */  lw         $a0, 0x28($sp)
    /* 4338 80003738 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 433C 8000373C 46080032 */  c.eq.s     $f0, $f8
    /* 4340 80003740 8FA70024 */  lw         $a3, 0x24($sp)
    /* 4344 80003744 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 4348 80003748 4503000D */  bc1tl      .L80003780
    /* 434C 8000374C 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 4350 80003750 44815000 */  mtc1       $at, $f10
    /* 4354 80003754 C4F20000 */  lwc1       $f18, 0x0($a3)
    /* 4358 80003758 46005083 */  div.s      $f2, $f10, $f0
    /* 435C 8000375C 46029182 */  mul.s      $f6, $f18, $f2
    /* 4360 80003760 E4E60000 */  swc1       $f6, 0x0($a3)
    /* 4364 80003764 C4840000 */  lwc1       $f4, 0x0($a0)
    /* 4368 80003768 46022202 */  mul.s      $f8, $f4, $f2
    /* 436C 8000376C E4880000 */  swc1       $f8, 0x0($a0)
    /* 4370 80003770 C4AA0000 */  lwc1       $f10, 0x0($a1)
    /* 4374 80003774 46025482 */  mul.s      $f18, $f10, $f2
    /* 4378 80003778 E4B20000 */  swc1       $f18, 0x0($a1)
    /* 437C 8000377C 8FBF0014 */  lw         $ra, 0x14($sp)
  .L80003780:
    /* 4380 80003780 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 4384 80003784 03E00008 */  jr         $ra
    /* 4388 80003788 00000000 */   nop
endlabel camGetDirectionFrom

/* DKR 78%. */
glabel camRotate
    /* 438C 8000378C 3C0E800A */  lui        $t6, %hi(D_800A66FC)
    /* 4390 80003790 8DCE66FC */  lw         $t6, %lo(D_800A66FC)($t6)
    /* 4394 80003794 3C18800A */  lui        $t8, %hi(D_800A6278)
    /* 4398 80003798 27186278 */  addiu      $t8, $t8, %lo(D_800A6278)
    /* 439C 8000379C 000E7880 */  sll        $t7, $t6, 2
    /* 43A0 800037A0 01EE7823 */  subu       $t7, $t7, $t6
    /* 43A4 800037A4 000F7940 */  sll        $t7, $t7, 5
    /* 43A8 800037A8 01F81021 */  addu       $v0, $t7, $t8
    /* 43AC 800037AC 84590000 */  lh         $t9, 0x0($v0)
    /* 43B0 800037B0 84490002 */  lh         $t1, 0x2($v0)
    /* 43B4 800037B4 844B0004 */  lh         $t3, 0x4($v0)
    /* 43B8 800037B8 03244021 */  addu       $t0, $t9, $a0
    /* 43BC 800037BC 01255021 */  addu       $t2, $t1, $a1
    /* 43C0 800037C0 01666021 */  addu       $t4, $t3, $a2
    /* 43C4 800037C4 A4480000 */  sh         $t0, 0x0($v0)
    /* 43C8 800037C8 A44A0002 */  sh         $t2, 0x2($v0)
    /* 43CC 800037CC A44C0004 */  sh         $t4, 0x4($v0)
    /* 43D0 800037D0 03E00008 */  jr         $ra
    /* 43D4 800037D4 00000000 */   nop
endlabel camRotate

/* The active camera. */
glabel camGetActive
    /* 43D8 800037D8 3C0E800A */  lui        $t6, %hi(D_800A66FC)
    /* 43DC 800037DC 8DCE66FC */  lw         $t6, %lo(D_800A66FC)($t6)
    /* 43E0 800037E0 3C18800A */  lui        $t8, %hi(D_800A6278)
    /* 43E4 800037E4 27186278 */  addiu      $t8, $t8, %lo(D_800A6278)
    /* 43E8 800037E8 000E7880 */  sll        $t7, $t6, 2
    /* 43EC 800037EC 01EE7823 */  subu       $t7, $t7, $t6
    /* 43F0 800037F0 000F7940 */  sll        $t7, $t7, 5
    /* 43F4 800037F4 01F81021 */  addu       $v0, $t7, $t8
    /* 43F8 800037F8 03E00008 */  jr         $ra
    /* 43FC 800037FC 00000000 */   nop
endlabel camGetActive

/* The camera that is shown: active one, or the one a scene has put in its place. */
glabel camGetView
    /* 4400 80003800 3C0E800A */  lui        $t6, %hi(D_800A6729)
    /* 4404 80003804 81CE6729 */  lb         $t6, %lo(D_800A6729)($t6)
    /* 4408 80003808 3C0F800A */  lui        $t7, %hi(D_800A66FC)
    /* 440C 8000380C 3C09800A */  lui        $t1, %hi(D_800A66FC)
    /* 4410 80003810 11C0000A */  beqz       $t6, .L8000383C
    /* 4414 80003814 00000000 */   nop
    /* 4418 80003818 8DEF66FC */  lw         $t7, %lo(D_800A66FC)($t7)
    /* 441C 8000381C 3C08800A */  lui        $t0, %hi(D_800A6278)
    /* 4420 80003820 25086278 */  addiu      $t0, $t0, %lo(D_800A6278)
    /* 4424 80003824 000FC080 */  sll        $t8, $t7, 2
    /* 4428 80003828 030FC023 */  subu       $t8, $t8, $t7
    /* 442C 8000382C 0018C140 */  sll        $t8, $t8, 5
    /* 4430 80003830 27190180 */  addiu      $t9, $t8, 0x180
    /* 4434 80003834 03E00008 */  jr         $ra
    /* 4438 80003838 03281021 */   addu      $v0, $t9, $t0
  .L8000383C:
    /* 443C 8000383C 8D2966FC */  lw         $t1, %lo(D_800A66FC)($t1)
    /* 4440 80003840 3C0B800A */  lui        $t3, %hi(D_800A6278)
    /* 4444 80003844 256B6278 */  addiu      $t3, $t3, %lo(D_800A6278)
    /* 4448 80003848 00095080 */  sll        $t2, $t1, 2
    /* 444C 8000384C 01495023 */  subu       $t2, $t2, $t1
    /* 4450 80003850 000A5140 */  sll        $t2, $t2, 5
    /* 4454 80003854 014B1021 */  addu       $v0, $t2, $t3
    /* 4458 80003858 03E00008 */  jr         $ra
    /* 445C 8000385C 00000000 */   nop
endlabel camGetView

/* Camera for sound: entry 4 while the second camera set is used. */
glabel camGetForSound
    /* 4460 80003860 3C0E800A */  lui        $t6, %hi(D_800A6729)
    /* 4464 80003864 81CE6729 */  lb         $t6, %lo(D_800A6729)($t6)
    /* 4468 80003868 3C02800A */  lui        $v0, %hi(D_800A6278)
    /* 446C 8000386C 24426278 */  addiu      $v0, $v0, %lo(D_800A6278)
    /* 4470 80003870 11C00004 */  beqz       $t6, .L80003884
    /* 4474 80003874 00000000 */   nop
    /* 4478 80003878 3C02800A */  lui        $v0, %hi(D_800A63F8)
    /* 447C 8000387C 03E00008 */  jr         $ra
    /* 4480 80003880 244263F8 */   addiu     $v0, $v0, %lo(D_800A63F8)
  .L80003884:
    /* 4484 80003884 03E00008 */  jr         $ra
    /* 4488 80003888 00000000 */   nop
endlabel camGetForSound

/* returns the camera-to-world matrix */
glabel camGetWorldMatrix
    /* 448C 8000388C 3C02800A */  lui        $v0, %hi(D_800A6B68)
    /* 4490 80003890 24426B68 */  addiu      $v0, $v0, %lo(D_800A6B68)
    /* 4494 80003894 03E00008 */  jr         $ra
    /* 4498 80003898 00000000 */   nop
endlabel camGetWorldMatrix

/* returns the view matrix times the projection */
glabel camGetViewProjection
    /* 449C 8000389C 3C02800A */  lui        $v0, %hi(D_800A6AA0)
    /* 44A0 800038A0 24426AA0 */  addiu      $v0, $v0, %lo(D_800A6AA0)
    /* 44A4 800038A4 03E00008 */  jr         $ra
    /* 44A8 800038A8 00000000 */   nop
endlabel camGetViewProjection

/* returns the projection matrix (floats) */
glabel camGetProjection
    /* 44AC 800038AC 3C02800A */  lui        $v0, %hi(D_800A6AE8)
    /* 44B0 800038B0 24426AE8 */  addiu      $v0, $v0, %lo(D_800A6AE8)
    /* 44B4 800038B4 03E00008 */  jr         $ra
    /* 44B8 800038B8 00000000 */   nop
endlabel camGetProjection

/* returns the projection matrix in fixed point */
glabel camGetProjectionMtx
    /* 44BC 800038BC 3C02800A */  lui        $v0, %hi(D_800A6BA8)
    /* 44C0 800038C0 24426BA8 */  addiu      $v0, $v0, %lo(D_800A6BA8)
    /* 44C4 800038C4 03E00008 */  jr         $ra
    /* 44C8 800038C8 00000000 */   nop
endlabel camGetProjectionMtx

/* returns the world-to-camera matrix */
glabel camGetViewMatrix
    /* 44CC 800038CC 3C02800A */  lui        $v0, %hi(D_800A6B28)
    /* 44D0 800038D0 24426B28 */  addiu      $v0, $v0, %lo(D_800A6B28)
    /* 44D4 800038D4 03E00008 */  jr         $ra
    /* 44D8 800038D8 00000000 */   nop
endlabel camGetViewMatrix

/* Pixel position of a point; 0 if it is behind the camera. */
glabel camGetPointOnScreen
    /* 44DC 800038DC 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 44E0 800038E0 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 44E4 800038E4 E7AC0030 */  swc1       $f12, 0x30($sp)
    /* 44E8 800038E8 E7AE0034 */  swc1       $f14, 0x34($sp)
    /* 44EC 800038EC AFA60038 */  sw         $a2, 0x38($sp)
    /* 44F0 800038F0 AFA7003C */  sw         $a3, 0x3C($sp)
    /* 44F4 800038F4 93AE0047 */  lbu        $t6, 0x47($sp)
    /* 44F8 800038F8 3C04800A */  lui        $a0, %hi(D_800A6B28)
    /* 44FC 800038FC 00001825 */  or         $v1, $zero, $zero
    /* 4500 80003900 11C0000D */  beqz       $t6, .L80003938
    /* 4504 80003904 24846B28 */   addiu     $a0, $a0, %lo(D_800A6B28)
    /* 4508 80003908 27AF0030 */  addiu      $t7, $sp, 0x30
    /* 450C 8000390C 27B80034 */  addiu      $t8, $sp, 0x34
    /* 4510 80003910 27B90038 */  addiu      $t9, $sp, 0x38
    /* 4514 80003914 AFB90018 */  sw         $t9, 0x18($sp)
    /* 4518 80003918 AFB80014 */  sw         $t8, 0x14($sp)
    /* 451C 8000391C AFAF0010 */  sw         $t7, 0x10($sp)
    /* 4520 80003920 8FA50030 */  lw         $a1, 0x30($sp)
    /* 4524 80003924 8FA60034 */  lw         $a2, 0x34($sp)
    /* 4528 80003928 8FA70038 */  lw         $a3, 0x38($sp)
    /* 452C 8000392C 0C0053B4 */  jal        mtxfTransformPoint
    /* 4530 80003930 AFA0002C */   sw        $zero, 0x2C($sp)
    /* 4534 80003934 8FA3002C */  lw         $v1, 0x2C($sp)
  .L80003938:
    /* 4538 80003938 3C02800A */  lui        $v0, %hi(D_800A6AE8)
    /* 453C 8000393C 24426AE8 */  addiu      $v0, $v0, %lo(D_800A6AE8)
    /* 4540 80003940 C4440000 */  lwc1       $f4, 0x0($v0)
    /* 4544 80003944 C7A60030 */  lwc1       $f6, 0x30($sp)
    /* 4548 80003948 C4480014 */  lwc1       $f8, 0x14($v0)
    /* 454C 8000394C C7AA0034 */  lwc1       $f10, 0x34($sp)
    /* 4550 80003950 46062382 */  mul.s      $f14, $f4, $f6
    /* 4554 80003954 C7A40038 */  lwc1       $f4, 0x38($sp)
    /* 4558 80003958 C452002C */  lwc1       $f18, 0x2C($v0)
    /* 455C 8000395C 460A4402 */  mul.s      $f16, $f8, $f10
    /* 4560 80003960 3C01C000 */  lui        $at, (0xC0000000 >> 16)
    /* 4564 80003964 44813000 */  mtc1       $at, $f6
    /* 4568 80003968 46049002 */  mul.s      $f0, $f18, $f4
    /* 456C 8000396C 46000007 */  neg.s      $f0, $f0
    /* 4570 80003970 4606003C */  c.lt.s     $f0, $f6
    /* 4574 80003974 00000000 */  nop
    /* 4578 80003978 45020035 */  bc1fl      .L80003A50
    /* 457C 8000397C 00601025 */   or        $v0, $v1, $zero
    /* 4580 80003980 3C03800A */  lui        $v1, %hi(D_800A66FC)
    /* 4584 80003984 8C6366FC */  lw         $v1, %lo(D_800A66FC)($v1)
    /* 4588 80003988 3C0B8009 */  lui        $t3, %hi(D_8008C560)
    /* 458C 8000398C 3C098009 */  lui        $t1, %hi(D_8008C618)
    /* 4590 80003990 00035080 */  sll        $t2, $v1, 2
    /* 4594 80003994 01435023 */  subu       $t2, $t2, $v1
    /* 4598 80003998 000A5080 */  sll        $t2, $t2, 2
    /* 459C 8000399C 01435021 */  addu       $t2, $t2, $v1
    /* 45A0 800039A0 000A5080 */  sll        $t2, $t2, 2
    /* 45A4 800039A4 016A5821 */  addu       $t3, $t3, $t2
    /* 45A8 800039A8 8D6BC560 */  lw         $t3, %lo(D_8008C560)($t3)
    /* 45AC 800039AC 2529C618 */  addiu      $t1, $t1, %lo(D_8008C618)
    /* 45B0 800039B0 00034100 */  sll        $t0, $v1, 4
    /* 45B4 800039B4 316C0001 */  andi       $t4, $t3, 0x1
    /* 45B8 800039B8 11800008 */  beqz       $t4, .L800039DC
    /* 45BC 800039BC 01091021 */   addu      $v0, $t0, $t1
    /* 45C0 800039C0 3C0D8009 */  lui        $t5, %hi(D_8008C600)
    /* 45C4 800039C4 8DADC600 */  lw         $t5, %lo(D_8008C600)($t5)
    /* 45C8 800039C8 000D7080 */  sll        $t6, $t5, 2
    /* 45CC 800039CC 01CD7021 */  addu       $t6, $t6, $t5
    /* 45D0 800039D0 25CF000A */  addiu      $t7, $t6, 0xA
    /* 45D4 800039D4 000FC100 */  sll        $t8, $t7, 4
    /* 45D8 800039D8 00581021 */  addu       $v0, $v0, $t8
  .L800039DC:
    /* 45DC 800039DC 84590000 */  lh         $t9, 0x0($v0)
    /* 45E0 800039E0 844B0008 */  lh         $t3, 0x8($v0)
    /* 45E4 800039E4 84490002 */  lh         $t1, 0x2($v0)
    /* 45E8 800039E8 00194083 */  sra        $t0, $t9, 2
    /* 45EC 800039EC 44884000 */  mtc1       $t0, $f8
    /* 45F0 800039F0 000B6083 */  sra        $t4, $t3, 2
    /* 45F4 800039F4 448C9000 */  mtc1       $t4, $f18
    /* 45F8 800039F8 468040A0 */  cvt.s.w    $f2, $f8
    /* 45FC 800039FC 00095083 */  sra        $t2, $t1, 2
    /* 4600 80003A00 448A5000 */  mtc1       $t2, $f10
    /* 4604 80003A04 8FAD003C */  lw         $t5, 0x3C($sp)
    /* 4608 80003A08 24030001 */  addiu      $v1, $zero, 0x1
    /* 460C 80003A0C 46809120 */  cvt.s.w    $f4, $f18
    /* 4610 80003A10 46027182 */  mul.s      $f6, $f14, $f2
    /* 4614 80003A14 46805320 */  cvt.s.w    $f12, $f10
    /* 4618 80003A18 46003203 */  div.s      $f8, $f6, $f0
    /* 461C 80003A1C 46082281 */  sub.s      $f10, $f4, $f8
    /* 4620 80003A20 460C8102 */  mul.s      $f4, $f16, $f12
    /* 4624 80003A24 E5AA0000 */  swc1       $f10, 0x0($t5)
    /* 4628 80003A28 844E000A */  lh         $t6, 0xA($v0)
    /* 462C 80003A2C 8FB80040 */  lw         $t8, 0x40($sp)
    /* 4630 80003A30 46002203 */  div.s      $f8, $f4, $f0
    /* 4634 80003A34 000E7883 */  sra        $t7, $t6, 2
    /* 4638 80003A38 448F9000 */  mtc1       $t7, $f18
    /* 463C 80003A3C 00000000 */  nop
    /* 4640 80003A40 468091A0 */  cvt.s.w    $f6, $f18
    /* 4644 80003A44 46083280 */  add.s      $f10, $f6, $f8
    /* 4648 80003A48 E70A0000 */  swc1       $f10, 0x0($t8)
    /* 464C 80003A4C 00601025 */  or         $v0, $v1, $zero
  .L80003A50:
    /* 4650 80003A50 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 4654 80003A54 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 4658 80003A58 03E00008 */  jr         $ra
    /* 465C 80003A5C 00000000 */   nop
endlabel camGetPointOnScreen

/* Distance of a point along the view direction. */
glabel camGetDepth
    /* 4660 80003A60 3C02800A */  lui        $v0, %hi(D_800A6B28)
    /* 4664 80003A64 24426B28 */  addiu      $v0, $v0, %lo(D_800A6B28)
    /* 4668 80003A68 AFA60008 */  sw         $a2, 0x8($sp)
    /* 466C 80003A6C C4440008 */  lwc1       $f4, 0x8($v0)
    /* 4670 80003A70 C4480018 */  lwc1       $f8, 0x18($v0)
    /* 4674 80003A74 C7B20008 */  lwc1       $f18, 0x8($sp)
    /* 4678 80003A78 46046182 */  mul.s      $f6, $f12, $f4
    /* 467C 80003A7C C4440028 */  lwc1       $f4, 0x28($v0)
    /* 4680 80003A80 46087282 */  mul.s      $f10, $f14, $f8
    /* 4684 80003A84 460A3400 */  add.s      $f16, $f6, $f10
    /* 4688 80003A88 46049202 */  mul.s      $f8, $f18, $f4
    /* 468C 80003A8C C44A0038 */  lwc1       $f10, 0x38($v0)
    /* 4690 80003A90 46088180 */  add.s      $f6, $f16, $f8
    /* 4694 80003A94 46065000 */  add.s      $f0, $f10, $f6
    /* 4698 80003A98 03E00008 */  jr         $ra
    /* 469C 80003A9C 00000000 */   nop
endlabel camGetDepth

/* Shakes the cameras within a distance of a point. */
glabel camShakeNear
    /* 46A0 80003AA0 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 46A4 80003AA4 F7BA0028 */  sdc1       $f26, 0x28($sp)
    /* 46A8 80003AA8 F7B40010 */  sdc1       $f20, 0x10($sp)
    /* 46AC 80003AAC F7B80020 */  sdc1       $f24, 0x20($sp)
    /* 46B0 80003AB0 F7B60018 */  sdc1       $f22, 0x18($sp)
    /* 46B4 80003AB4 4487A000 */  mtc1       $a3, $f20
    /* 46B8 80003AB8 4486D000 */  mtc1       $a2, $f26
    /* 46BC 80003ABC 46006586 */  mov.s      $f22, $f12
    /* 46C0 80003AC0 46007606 */  mov.s      $f24, $f14
    /* 46C4 80003AC4 AFBF0044 */  sw         $ra, 0x44($sp)
    /* 46C8 80003AC8 AFB10040 */  sw         $s1, 0x40($sp)
    /* 46CC 80003ACC AFB0003C */  sw         $s0, 0x3C($sp)
    /* 46D0 80003AD0 F7BC0030 */  sdc1       $f28, 0x30($sp)
    /* 46D4 80003AD4 3C10800A */  lui        $s0, %hi(D_800A6278)
    /* 46D8 80003AD8 3C11800A */  lui        $s1, %hi(D_800A6578)
    /* 46DC 80003ADC 26316578 */  addiu      $s1, $s1, %lo(D_800A6578)
    /* 46E0 80003AE0 26106278 */  addiu      $s0, $s0, %lo(D_800A6278)
    /* 46E4 80003AE4 C7BC0058 */  lwc1       $f28, 0x58($sp)
    /* 46E8 80003AE8 C604000C */  lwc1       $f4, 0xC($s0)
  .L80003AEC:
    /* 46EC 80003AEC C6060010 */  lwc1       $f6, 0x10($s0)
    /* 46F0 80003AF0 C6080014 */  lwc1       $f8, 0x14($s0)
    /* 46F4 80003AF4 4604B001 */  sub.s      $f0, $f22, $f4
    /* 46F8 80003AF8 4606C081 */  sub.s      $f2, $f24, $f6
    /* 46FC 80003AFC 46000282 */  mul.s      $f10, $f0, $f0
    /* 4700 80003B00 4608D381 */  sub.s      $f14, $f26, $f8
    /* 4704 80003B04 46021402 */  mul.s      $f16, $f2, $f2
    /* 4708 80003B08 46105480 */  add.s      $f18, $f10, $f16
    /* 470C 80003B0C 460E7102 */  mul.s      $f4, $f14, $f14
    /* 4710 80003B10 0C01F3F4 */  jal        sqrtf
    /* 4714 80003B14 46049300 */   add.s     $f12, $f18, $f4
    /* 4718 80003B18 4614003C */  c.lt.s     $f0, $f20
    /* 471C 80003B1C 00000000 */  nop
    /* 4720 80003B20 45020007 */  bc1fl      .L80003B40
    /* 4724 80003B24 26100060 */   addiu     $s0, $s0, 0x60
    /* 4728 80003B28 4600A181 */  sub.s      $f6, $f20, $f0
    /* 472C 80003B2C A200005D */  sb         $zero, 0x5D($s0)
    /* 4730 80003B30 461C3202 */  mul.s      $f8, $f6, $f28
    /* 4734 80003B34 46144283 */  div.s      $f10, $f8, $f20
    /* 4738 80003B38 E60A002C */  swc1       $f10, 0x2C($s0)
    /* 473C 80003B3C 26100060 */  addiu      $s0, $s0, 0x60
  .L80003B40:
    /* 4740 80003B40 5611FFEA */  bnel       $s0, $s1, .L80003AEC
    /* 4744 80003B44 C604000C */   lwc1      $f4, 0xC($s0)
    /* 4748 80003B48 8FBF0044 */  lw         $ra, 0x44($sp)
    /* 474C 80003B4C D7B40010 */  ldc1       $f20, 0x10($sp)
    /* 4750 80003B50 D7B60018 */  ldc1       $f22, 0x18($sp)
    /* 4754 80003B54 D7B80020 */  ldc1       $f24, 0x20($sp)
    /* 4758 80003B58 D7BA0028 */  ldc1       $f26, 0x28($sp)
    /* 475C 80003B5C D7BC0030 */  ldc1       $f28, 0x30($sp)
    /* 4760 80003B60 8FB0003C */  lw         $s0, 0x3C($sp)
    /* 4764 80003B64 8FB10040 */  lw         $s1, 0x40($sp)
    /* 4768 80003B68 03E00008 */  jr         $ra
    /* 476C 80003B6C 27BD0048 */   addiu     $sp, $sp, 0x48
endlabel camShakeNear

/* Sets the shake height of all cameras. */
glabel camSetShake
    /* 4770 80003B70 3C03800A */  lui        $v1, %hi(D_800A6278)
    /* 4774 80003B74 3C02800A */  lui        $v0, %hi(D_800A66F8)
    /* 4778 80003B78 244266F8 */  addiu      $v0, $v0, %lo(D_800A66F8)
    /* 477C 80003B7C 24636278 */  addiu      $v1, $v1, %lo(D_800A6278)
  .L80003B80:
    /* 4780 80003B80 24630180 */  addiu      $v1, $v1, 0x180
    /* 4784 80003B84 E46CFF0C */  swc1       $f12, -0xF4($v1)
    /* 4788 80003B88 A060FF3D */  sb         $zero, -0xC3($v1)
    /* 478C 80003B8C E46CFF6C */  swc1       $f12, -0x94($v1)
    /* 4790 80003B90 A060FF9D */  sb         $zero, -0x63($v1)
    /* 4794 80003B94 E46CFFCC */  swc1       $f12, -0x34($v1)
    /* 4798 80003B98 A060FFFD */  sb         $zero, -0x3($v1)
    /* 479C 80003B9C E46CFEAC */  swc1       $f12, -0x154($v1)
    /* 47A0 80003BA0 1462FFF7 */  bne        $v1, $v0, .L80003B80
    /* 47A4 80003BA4 A060FEDD */   sb        $zero, -0x123($v1)
    /* 47A8 80003BA8 03E00008 */  jr         $ra
    /* 47AC 80003BAC 00000000 */   nop
endlabel camSetShake

/* Starts a shake with height, speed and fading. */
glabel camStartShake
    /* 47B0 80003BB0 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 47B4 80003BB4 F7B40008 */  sdc1       $f20, 0x8($sp)
    /* 47B8 80003BB8 4486A000 */  mtc1       $a2, $f20
    /* 47BC 80003BBC 3C03800A */  lui        $v1, %hi(D_800A6278)
    /* 47C0 80003BC0 3C04800A */  lui        $a0, %hi(D_800A66F8)
    /* 47C4 80003BC4 44800000 */  mtc1       $zero, $f0
    /* 47C8 80003BC8 248466F8 */  addiu      $a0, $a0, %lo(D_800A66F8)
    /* 47CC 80003BCC 24636278 */  addiu      $v1, $v1, %lo(D_800A6278)
    /* 47D0 80003BD0 24020001 */  addiu      $v0, $zero, 0x1
  .L80003BD4:
    /* 47D4 80003BD4 24630180 */  addiu      $v1, $v1, 0x180
    /* 47D8 80003BD8 E46CFF0C */  swc1       $f12, -0xF4($v1)
    /* 47DC 80003BDC E46CFF10 */  swc1       $f12, -0xF0($v1)
    /* 47E0 80003BE0 E46EFF14 */  swc1       $f14, -0xEC($v1)
    /* 47E4 80003BE4 E460FF18 */  swc1       $f0, -0xE8($v1)
    /* 47E8 80003BE8 E474FF1C */  swc1       $f20, -0xE4($v1)
    /* 47EC 80003BEC A062FF3D */  sb         $v0, -0xC3($v1)
    /* 47F0 80003BF0 E46CFF6C */  swc1       $f12, -0x94($v1)
    /* 47F4 80003BF4 E46CFF70 */  swc1       $f12, -0x90($v1)
    /* 47F8 80003BF8 E46EFF74 */  swc1       $f14, -0x8C($v1)
    /* 47FC 80003BFC E460FF78 */  swc1       $f0, -0x88($v1)
    /* 4800 80003C00 E474FF7C */  swc1       $f20, -0x84($v1)
    /* 4804 80003C04 A062FF9D */  sb         $v0, -0x63($v1)
    /* 4808 80003C08 E46CFFCC */  swc1       $f12, -0x34($v1)
    /* 480C 80003C0C E46CFFD0 */  swc1       $f12, -0x30($v1)
    /* 4810 80003C10 E46EFFD4 */  swc1       $f14, -0x2C($v1)
    /* 4814 80003C14 E460FFD8 */  swc1       $f0, -0x28($v1)
    /* 4818 80003C18 E474FFDC */  swc1       $f20, -0x24($v1)
    /* 481C 80003C1C A062FFFD */  sb         $v0, -0x3($v1)
    /* 4820 80003C20 E46CFEAC */  swc1       $f12, -0x154($v1)
    /* 4824 80003C24 E46CFEB0 */  swc1       $f12, -0x150($v1)
    /* 4828 80003C28 E46EFEB4 */  swc1       $f14, -0x14C($v1)
    /* 482C 80003C2C E460FEB8 */  swc1       $f0, -0x148($v1)
    /* 4830 80003C30 E474FEBC */  swc1       $f20, -0x144($v1)
    /* 4834 80003C34 1464FFE7 */  bne        $v1, $a0, .L80003BD4
    /* 4838 80003C38 A062FEDD */   sb        $v0, -0x123($v1)
    /* 483C 80003C3C D7B40008 */  ldc1       $f20, 0x8($sp)
    /* 4840 80003C40 03E00008 */  jr         $ra
    /* 4844 80003C44 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel camStartShake

/* counts to 4 and does nothing */
glabel camEmptyLoop3C48
    /* 4848 80003C48 AFA40000 */  sw         $a0, 0x0($sp)
    /* 484C 80003C4C 00001025 */  or         $v0, $zero, $zero
    /* 4850 80003C50 24030010 */  addiu      $v1, $zero, 0x10
    /* 4854 80003C54 24420004 */  addiu      $v0, $v0, 0x4
  .L80003C58:
    /* 4858 80003C58 5443FFFF */  bnel       $v0, $v1, .L80003C58
    /* 485C 80003C5C 24420004 */   addiu     $v0, $v0, 0x4
    /* 4860 80003C60 03E00008 */  jr         $ra
    /* 4864 80003C64 00000000 */   nop
endlabel camEmptyLoop3C48

/* counts to 4 and does nothing */
glabel camEmptyLoop3C68
    /* 4868 80003C68 AFA40000 */  sw         $a0, 0x0($sp)
    /* 486C 80003C6C 00001025 */  or         $v0, $zero, $zero
    /* 4870 80003C70 24030010 */  addiu      $v1, $zero, 0x10
    /* 4874 80003C74 24420004 */  addiu      $v0, $v0, 0x4
  .L80003C78:
    /* 4878 80003C78 5443FFFF */  bnel       $v0, $v1, .L80003C78
    /* 487C 80003C7C 24420004 */   addiu     $v0, $v0, 0x4
    /* 4880 80003C80 03E00008 */  jr         $ra
    /* 4884 80003C84 00000000 */   nop
endlabel camEmptyLoop3C68

/* Puts a matrix into the list that is converted at the end of the frame. */
glabel mtxfQueue
    /* 4888 80003C88 3C06800A */  lui        $a2, %hi(D_800A6A50)
    /* 488C 80003C8C 24C66A50 */  addiu      $a2, $a2, %lo(D_800A6A50)
    /* 4890 80003C90 8CC20000 */  lw         $v0, 0x0($a2)
    /* 4894 80003C94 3C0F800A */  lui        $t7, %hi(D_800A6730)
    /* 4898 80003C98 25EF6730 */  addiu      $t7, $t7, %lo(D_800A6730)
    /* 489C 80003C9C 000270C0 */  sll        $t6, $v0, 3
    /* 48A0 80003CA0 01CF1821 */  addu       $v1, $t6, $t7
    /* 48A4 80003CA4 24580001 */  addiu      $t8, $v0, 0x1
    /* 48A8 80003CA8 AC640000 */  sw         $a0, 0x0($v1)
    /* 48AC 80003CAC ACD80000 */  sw         $t8, 0x0($a2)
    /* 48B0 80003CB0 A4650004 */  sh         $a1, 0x4($v1)
    /* 48B4 80003CB4 03E00008 */  jr         $ra
    /* 48B8 80003CB8 00000000 */   nop
endlabel mtxfQueue

/* Per frame: far plane, conversion of queued matrices and camera shake. */
glabel camUpdate
    /* 48BC 80003CBC 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 48C0 80003CC0 3C038009 */  lui        $v1, %hi(D_8008C518)
    /* 48C4 80003CC4 2463C518 */  addiu      $v1, $v1, %lo(D_8008C518)
    /* 48C8 80003CC8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 48CC 80003CCC 3C0E8009 */  lui        $t6, %hi(D_8008C528)
    /* 48D0 80003CD0 85CEC528 */  lh         $t6, %lo(D_8008C528)($t6)
    /* 48D4 80003CD4 3C018009 */  lui        $at, %hi(D_8008C524)
    /* 48D8 80003CD8 3C0F8009 */  lui        $t7, %hi(D_8008C950)
    /* 48DC 80003CDC A42EC524 */  sh         $t6, %lo(D_8008C524)($at)
    /* 48E0 80003CE0 84620000 */  lh         $v0, 0x0($v1)
    /* 48E4 80003CE4 3C198009 */  lui        $t9, %hi(D_8008C51C)
    /* 48E8 80003CE8 3C04800A */  lui        $a0, %hi(D_800A6730)
    /* 48EC 80003CEC 10400018 */  beqz       $v0, .L80003D50
    /* 48F0 80003CF0 3C09800A */   lui       $t1, %hi(D_800A6A50)
    /* 48F4 80003CF4 91EFC950 */  lbu        $t7, %lo(D_8008C950)($t7)
    /* 48F8 80003CF8 004FC023 */  subu       $t8, $v0, $t7
    /* 48FC 80003CFC A4780000 */  sh         $t8, 0x0($v1)
    /* 4900 80003D00 84620000 */  lh         $v0, 0x0($v1)
    /* 4904 80003D04 04410003 */  bgez       $v0, .L80003D14
    /* 4908 80003D08 00000000 */   nop
    /* 490C 80003D0C A4600000 */  sh         $zero, 0x0($v1)
    /* 4910 80003D10 84620000 */  lh         $v0, 0x0($v1)
  .L80003D14:
    /* 4914 80003D14 8739C51C */  lh         $t9, %lo(D_8008C51C)($t9)
    /* 4918 80003D18 44822000 */  mtc1       $v0, $f4
    /* 491C 80003D1C 3C01800A */  lui        $at, %hi(D_800A6274)
    /* 4920 80003D20 44994000 */  mtc1       $t9, $f8
    /* 4924 80003D24 468021A0 */  cvt.s.w    $f6, $f4
    /* 4928 80003D28 C4206274 */  lwc1       $f0, %lo(D_800A6274)($at)
    /* 492C 80003D2C 3C01800A */  lui        $at, %hi(D_800A6270)
    /* 4930 80003D30 C4306270 */  lwc1       $f16, %lo(D_800A6270)($at)
    /* 4934 80003D34 3C018009 */  lui        $at, %hi(D_8008C514)
    /* 4938 80003D38 468042A0 */  cvt.s.w    $f10, $f8
    /* 493C 80003D3C 46008481 */  sub.s      $f18, $f16, $f0
    /* 4940 80003D40 460A3083 */  div.s      $f2, $f6, $f10
    /* 4944 80003D44 46029102 */  mul.s      $f4, $f18, $f2
    /* 4948 80003D48 46002200 */  add.s      $f8, $f4, $f0
    /* 494C 80003D4C E428C514 */  swc1       $f8, %lo(D_8008C514)($at)
  .L80003D50:
    /* 4950 80003D50 8D296A50 */  lw         $t1, %lo(D_800A6A50)($t1)
    /* 4954 80003D54 24846730 */  addiu      $a0, $a0, %lo(D_800A6730)
    /* 4958 80003D58 2408FFFF */  addiu      $t0, $zero, -0x1
    /* 495C 80003D5C 000950C0 */  sll        $t2, $t1, 3
    /* 4960 80003D60 008A5821 */  addu       $t3, $a0, $t2
    /* 4964 80003D64 0C007235 */  jal        mtxfListToMtx
    /* 4968 80003D68 A5680004 */   sh        $t0, 0x4($t3)
    /* 496C 80003D6C 3C0C800A */  lui        $t4, %hi(D_800A6729)
    /* 4970 80003D70 818C6729 */  lb         $t4, %lo(D_800A6729)($t4)
    /* 4974 80003D74 3C01800A */  lui        $at, %hi(D_800A6A50)
    /* 4978 80003D78 AC206A50 */  sw         $zero, %lo(D_800A6A50)($at)
    /* 497C 80003D7C 3C01800A */  lui        $at, %hi(D_800A7C20)
    /* 4980 80003D80 11800006 */  beqz       $t4, .L80003D9C
    /* 4984 80003D84 A0207C20 */   sb        $zero, %lo(D_800A7C20)($at)
    /* 4988 80003D88 3C04800A */  lui        $a0, %hi(D_800A66FC)
    /* 498C 80003D8C 248466FC */  addiu      $a0, $a0, %lo(D_800A66FC)
    /* 4990 80003D90 8C8D0000 */  lw         $t5, 0x0($a0)
    /* 4994 80003D94 25AE0004 */  addiu      $t6, $t5, 0x4
    /* 4998 80003D98 AC8E0000 */  sw         $t6, 0x0($a0)
  .L80003D9C:
    /* 499C 80003D9C 3C04800A */  lui        $a0, %hi(D_800A66FC)
    /* 49A0 80003DA0 248466FC */  addiu      $a0, $a0, %lo(D_800A66FC)
    /* 49A4 80003DA4 8C8F0000 */  lw         $t7, 0x0($a0)
    /* 49A8 80003DA8 3C19800A */  lui        $t9, %hi(D_800A6278)
    /* 49AC 80003DAC 27396278 */  addiu      $t9, $t9, %lo(D_800A6278)
    /* 49B0 80003DB0 000FC080 */  sll        $t8, $t7, 2
    /* 49B4 80003DB4 030FC023 */  subu       $t8, $t8, $t7
    /* 49B8 80003DB8 0018C140 */  sll        $t8, $t8, 5
    /* 49BC 80003DBC 03191821 */  addu       $v1, $t8, $t9
    /* 49C0 80003DC0 8062005D */  lb         $v0, 0x5D($v1)
    /* 49C4 80003DC4 24010001 */  addiu      $at, $zero, 0x1
    /* 49C8 80003DC8 14400013 */  bnez       $v0, .L80003E18
    /* 49CC 80003DCC 00000000 */   nop
    /* 49D0 80003DD0 8069005C */  lb         $t1, 0x5C($v1)
    /* 49D4 80003DD4 3C01800A */  lui        $at, %hi(D_80098398)
    /* 49D8 80003DD8 252AFFFF */  addiu      $t2, $t1, -0x1
    /* 49DC 80003DDC A06A005C */  sb         $t2, 0x5C($v1)
    /* 49E0 80003DE0 8062005C */  lb         $v0, 0x5C($v1)
    /* 49E4 80003DE4 04430046 */  bgezl      $v0, .L80003F00
    /* 49E8 80003DE8 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 49EC 80003DEC C4208398 */  lwc1       $f0, %lo(D_80098398)($at)
  .L80003DF0:
    /* 49F0 80003DF0 C466002C */  lwc1       $f6, 0x2C($v1)
    /* 49F4 80003DF4 24480001 */  addiu      $t0, $v0, 0x1
    /* 49F8 80003DF8 A068005C */  sb         $t0, 0x5C($v1)
    /* 49FC 80003DFC 46003287 */  neg.s      $f10, $f6
    /* 4A00 80003E00 8062005C */  lb         $v0, 0x5C($v1)
    /* 4A04 80003E04 46005402 */  mul.s      $f16, $f10, $f0
    /* 4A08 80003E08 0440FFF9 */  bltz       $v0, .L80003DF0
    /* 4A0C 80003E0C E470002C */   swc1      $f16, 0x2C($v1)
    /* 4A10 80003E10 1000003B */  b          .L80003F00
    /* 4A14 80003E14 8FBF0014 */   lw        $ra, 0x14($sp)
  .L80003E18:
    /* 4A18 80003E18 54410039 */  bnel       $v0, $at, .L80003F00
    /* 4A1C 80003E1C 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 4A20 80003E20 C472003C */  lwc1       $f18, 0x3C($v1)
    /* 4A24 80003E24 C4680038 */  lwc1       $f8, 0x38($v1)
    /* 4A28 80003E28 AFA3001C */  sw         $v1, 0x1C($sp)
    /* 4A2C 80003E2C 46009107 */  neg.s      $f4, $f18
    /* 4A30 80003E30 24050014 */  addiu      $a1, $zero, 0x14
    /* 4A34 80003E34 46082302 */  mul.s      $f12, $f4, $f8
    /* 4A38 80003E38 0C000FC3 */  jal        mathExp
    /* 4A3C 80003E3C 00000000 */   nop
    /* 4A40 80003E40 8FA3001C */  lw         $v1, 0x1C($sp)
    /* 4A44 80003E44 E7A00018 */  swc1       $f0, 0x18($sp)
    /* 4A48 80003E48 3C01800A */  lui        $at, %hi(D_8009839C)
    /* 4A4C 80003E4C C42A839C */  lwc1       $f10, %lo(D_8009839C)($at)
    /* 4A50 80003E50 C4660034 */  lwc1       $f6, 0x34($v1)
    /* 4A54 80003E54 C4720038 */  lwc1       $f18, 0x38($v1)
    /* 4A58 80003E58 460A3402 */  mul.s      $f16, $f6, $f10
    /* 4A5C 80003E5C 00000000 */  nop
    /* 4A60 80003E60 46128102 */  mul.s      $f4, $f16, $f18
    /* 4A64 80003E64 4600220D */  trunc.w.s  $f8, $f4
    /* 4A68 80003E68 44044000 */  mfc1       $a0, $f8
    /* 4A6C 80003E6C 00000000 */  nop
    /* 4A70 80003E70 00046400 */  sll        $t4, $a0, 16
    /* 4A74 80003E74 0C005851 */  jal        sinCosF_B
    /* 4A78 80003E78 000C2403 */   sra       $a0, $t4, 16
    /* 4A7C 80003E7C 8FA3001C */  lw         $v1, 0x1C($sp)
    /* 4A80 80003E80 C7AA0018 */  lwc1       $f10, 0x18($sp)
    /* 4A84 80003E84 3C01800A */  lui        $at, %hi(D_800983A0)
    /* 4A88 80003E88 C4660030 */  lwc1       $f6, 0x30($v1)
    /* 4A8C 80003E8C 460A3402 */  mul.s      $f16, $f6, $f10
    /* 4A90 80003E90 00000000 */  nop
    /* 4A94 80003E94 46100082 */  mul.s      $f2, $f0, $f16
    /* 4A98 80003E98 E462002C */  swc1       $f2, 0x2C($v1)
    /* 4A9C 80003E9C C43283A0 */  lwc1       $f18, %lo(D_800983A0)($at)
    /* 4AA0 80003EA0 3C01800A */  lui        $at, %hi(D_800983A4)
    /* 4AA4 80003EA4 4612103C */  c.lt.s     $f2, $f18
    /* 4AA8 80003EA8 00000000 */  nop
    /* 4AAC 80003EAC 4500000B */  bc1f       .L80003EDC
    /* 4AB0 80003EB0 00000000 */   nop
    /* 4AB4 80003EB4 C42483A4 */  lwc1       $f4, %lo(D_800983A4)($at)
    /* 4AB8 80003EB8 C468002C */  lwc1       $f8, 0x2C($v1)
    /* 4ABC 80003EBC 4608203C */  c.lt.s     $f4, $f8
    /* 4AC0 80003EC0 00000000 */  nop
    /* 4AC4 80003EC4 45000005 */  bc1f       .L80003EDC
    /* 4AC8 80003EC8 00000000 */   nop
    /* 4ACC 80003ECC 44803000 */  mtc1       $zero, $f6
    /* 4AD0 80003ED0 240EFFFF */  addiu      $t6, $zero, -0x1
    /* 4AD4 80003ED4 A06E005D */  sb         $t6, 0x5D($v1)
    /* 4AD8 80003ED8 E466002C */  swc1       $f6, 0x2C($v1)
  .L80003EDC:
    /* 4ADC 80003EDC 3C018009 */  lui        $at, %hi(D_8008C958)
    /* 4AE0 80003EE0 C42AC958 */  lwc1       $f10, %lo(D_8008C958)($at)
    /* 4AE4 80003EE4 3C014270 */  lui        $at, (0x42700000 >> 16)
    /* 4AE8 80003EE8 44818000 */  mtc1       $at, $f16
    /* 4AEC 80003EEC C4640038 */  lwc1       $f4, 0x38($v1)
    /* 4AF0 80003EF0 46105483 */  div.s      $f18, $f10, $f16
    /* 4AF4 80003EF4 46122200 */  add.s      $f8, $f4, $f18
    /* 4AF8 80003EF8 E4680038 */  swc1       $f8, 0x38($v1)
    /* 4AFC 80003EFC 8FBF0014 */  lw         $ra, 0x14($sp)
  .L80003F00:
    /* 4B00 80003F00 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 4B04 80003F04 03E00008 */  jr         $ra
    /* 4B08 80003F08 00000000 */   nop
endlabel camUpdate

/* Exponential function by its series, with n terms. */
glabel mathExp
    /* 4B0C 80003F0C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 4B10 80003F10 44819000 */  mtc1       $at, $f18
    /* 4B14 80003F14 46006386 */  mov.s      $f14, $f12
    /* 4B18 80003F18 46009086 */  mov.s      $f2, $f18
    /* 4B1C 80003F1C 46009006 */  mov.s      $f0, $f18
    /* 4B20 80003F20 10A0003D */  beqz       $a1, .L80004018
    /* 4B24 80003F24 46009406 */   mov.s     $f16, $f18
    /* 4B28 80003F28 30A30003 */  andi       $v1, $a1, 0x3
    /* 4B2C 80003F2C 00031823 */  negu       $v1, $v1
    /* 4B30 80003F30 1060000A */  beqz       $v1, .L80003F5C
    /* 4B34 80003F34 00651021 */   addu      $v0, $v1, $a1
  .L80003F38:
    /* 4B38 80003F38 46107103 */  div.s      $f4, $f14, $f16
    /* 4B3C 80003F3C 24A5FFFF */  addiu      $a1, $a1, -0x1
    /* 4B40 80003F40 46120000 */  add.s      $f0, $f0, $f18
    /* 4B44 80003F44 460C7382 */  mul.s      $f14, $f14, $f12
    /* 4B48 80003F48 00000000 */  nop
    /* 4B4C 80003F4C 46008402 */  mul.s      $f16, $f16, $f0
    /* 4B50 80003F50 1445FFF9 */  bne        $v0, $a1, .L80003F38
    /* 4B54 80003F54 46041080 */   add.s     $f2, $f2, $f4
    /* 4B58 80003F58 10A0002F */  beqz       $a1, .L80004018
  .L80003F5C:
    /* 4B5C 80003F5C 24A5FFFC */   addiu     $a1, $a1, -0x4
    /* 4B60 80003F60 10A00018 */  beqz       $a1, .L80003FC4
    /* 4B64 80003F64 46120000 */   add.s     $f0, $f0, $f18
  .L80003F68:
    /* 4B68 80003F68 46107283 */  div.s      $f10, $f14, $f16
    /* 4B6C 80003F6C 24A5FFFC */  addiu      $a1, $a1, -0x4
    /* 4B70 80003F70 460C7382 */  mul.s      $f14, $f14, $f12
    /* 4B74 80003F74 00000000 */  nop
    /* 4B78 80003F78 46008402 */  mul.s      $f16, $f16, $f0
    /* 4B7C 80003F7C 46120000 */  add.s      $f0, $f0, $f18
    /* 4B80 80003F80 46107203 */  div.s      $f8, $f14, $f16
    /* 4B84 80003F84 460C7382 */  mul.s      $f14, $f14, $f12
    /* 4B88 80003F88 460A1080 */  add.s      $f2, $f2, $f10
    /* 4B8C 80003F8C 46008402 */  mul.s      $f16, $f16, $f0
    /* 4B90 80003F90 46120000 */  add.s      $f0, $f0, $f18
    /* 4B94 80003F94 46107283 */  div.s      $f10, $f14, $f16
    /* 4B98 80003F98 460C7382 */  mul.s      $f14, $f14, $f12
    /* 4B9C 80003F9C 46081080 */  add.s      $f2, $f2, $f8
    /* 4BA0 80003FA0 46008402 */  mul.s      $f16, $f16, $f0
    /* 4BA4 80003FA4 46120000 */  add.s      $f0, $f0, $f18
    /* 4BA8 80003FA8 46107203 */  div.s      $f8, $f14, $f16
    /* 4BAC 80003FAC 460C7382 */  mul.s      $f14, $f14, $f12
    /* 4BB0 80003FB0 460A1080 */  add.s      $f2, $f2, $f10
    /* 4BB4 80003FB4 46008402 */  mul.s      $f16, $f16, $f0
    /* 4BB8 80003FB8 46120000 */  add.s      $f0, $f0, $f18
    /* 4BBC 80003FBC 14A0FFEA */  bnez       $a1, .L80003F68
    /* 4BC0 80003FC0 46081080 */   add.s     $f2, $f2, $f8
  .L80003FC4:
    /* 4BC4 80003FC4 46107283 */  div.s      $f10, $f14, $f16
    /* 4BC8 80003FC8 460C7382 */  mul.s      $f14, $f14, $f12
    /* 4BCC 80003FCC 00000000 */  nop
    /* 4BD0 80003FD0 46008402 */  mul.s      $f16, $f16, $f0
    /* 4BD4 80003FD4 46120000 */  add.s      $f0, $f0, $f18
    /* 4BD8 80003FD8 46107203 */  div.s      $f8, $f14, $f16
    /* 4BDC 80003FDC 460C7382 */  mul.s      $f14, $f14, $f12
    /* 4BE0 80003FE0 460A1080 */  add.s      $f2, $f2, $f10
    /* 4BE4 80003FE4 46008402 */  mul.s      $f16, $f16, $f0
    /* 4BE8 80003FE8 46120000 */  add.s      $f0, $f0, $f18
    /* 4BEC 80003FEC 46107283 */  div.s      $f10, $f14, $f16
    /* 4BF0 80003FF0 460C7382 */  mul.s      $f14, $f14, $f12
    /* 4BF4 80003FF4 46081080 */  add.s      $f2, $f2, $f8
    /* 4BF8 80003FF8 46008402 */  mul.s      $f16, $f16, $f0
    /* 4BFC 80003FFC 46120000 */  add.s      $f0, $f0, $f18
    /* 4C00 80004000 46107203 */  div.s      $f8, $f14, $f16
    /* 4C04 80004004 460A1080 */  add.s      $f2, $f2, $f10
    /* 4C08 80004008 460C7382 */  mul.s      $f14, $f14, $f12
    /* 4C0C 8000400C 00000000 */  nop
    /* 4C10 80004010 46008402 */  mul.s      $f16, $f16, $f0
    /* 4C14 80004014 46081080 */  add.s      $f2, $f2, $f8
  .L80004018:
    /* 4C18 80004018 46001006 */  mov.s      $f0, $f2
    /* 4C1C 8000401C 03E00008 */  jr         $ra
    /* 4C20 80004020 00000000 */   nop
endlabel mathExp

/* Matrix of a carrier object as display list command. */
glabel camPushCarrierMatrix
    /* 4C24 80004024 27BDFF68 */  addiu      $sp, $sp, -0x98
    /* 4C28 80004028 AFB00024 */  sw         $s0, 0x24($sp)
    /* 4C2C 8000402C 00C08025 */  or         $s0, $a2, $zero
    /* 4C30 80004030 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 4C34 80004034 AFB50038 */  sw         $s5, 0x38($sp)
    /* 4C38 80004038 AFB40034 */  sw         $s4, 0x34($sp)
    /* 4C3C 8000403C AFB30030 */  sw         $s3, 0x30($sp)
    /* 4C40 80004040 AFB2002C */  sw         $s2, 0x2C($sp)
    /* 4C44 80004044 AFB10028 */  sw         $s1, 0x28($sp)
    /* 4C48 80004048 F7B60018 */  sdc1       $f22, 0x18($sp)
    /* 4C4C 8000404C F7B40010 */  sdc1       $f20, 0x10($sp)
    /* 4C50 80004050 AFA40098 */  sw         $a0, 0x98($sp)
    /* 4C54 80004054 AFA5009C */  sw         $a1, 0x9C($sp)
    /* 4C58 80004058 AFB00050 */  sw         $s0, 0x50($sp)
    /* 4C5C 8000405C 820E0035 */  lb         $t6, 0x35($s0)
    /* 4C60 80004060 3C18800A */  lui        $t8, %hi(D_800A7BA8)
    /* 4C64 80004064 000E7880 */  sll        $t7, $t6, 2
    /* 4C68 80004068 030FC021 */  addu       $t8, $t8, $t7
    /* 4C6C 8000406C 8F187BA8 */  lw         $t8, %lo(D_800A7BA8)($t8)
    /* 4C70 80004070 57000052 */  bnel       $t8, $zero, .L800041BC
    /* 4C74 80004074 8FA80098 */   lw        $t0, 0x98($sp)
    /* 4C78 80004078 12000038 */  beqz       $s0, .L8000415C
    /* 4C7C 8000407C 0000A825 */   or        $s5, $zero, $zero
    /* 4C80 80004080 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 4C84 80004084 3C138009 */  lui        $s3, %hi(D_80092A74)
    /* 4C88 80004088 3C128009 */  lui        $s2, %hi(D_80092A70)
    /* 4C8C 8000408C 3C11800A */  lui        $s1, %hi(D_800A6A60)
    /* 4C90 80004090 4481B000 */  mtc1       $at, $f22
    /* 4C94 80004094 26316A60 */  addiu      $s1, $s1, %lo(D_800A6A60)
    /* 4C98 80004098 26522A70 */  addiu      $s2, $s2, %lo(D_80092A70)
    /* 4C9C 8000409C 26732A74 */  addiu      $s3, $s3, %lo(D_80092A74)
    /* 4CA0 800040A0 27B40054 */  addiu      $s4, $sp, 0x54
  .L800040A4:
    /* 4CA4 800040A4 8E190030 */  lw         $t9, 0x30($s0)
    /* 4CA8 800040A8 0015102B */  sltu       $v0, $zero, $s5
    /* 4CAC 800040AC 02002825 */  or         $a1, $s0, $zero
    /* 4CB0 800040B0 17200009 */  bnez       $t9, .L800040D8
    /* 4CB4 800040B4 02802025 */   or        $a0, $s4, $zero
    /* 4CB8 800040B8 C604000C */  lwc1       $f4, 0xC($s0)
    /* 4CBC 800040BC C6460000 */  lwc1       $f6, 0x0($s2)
    /* 4CC0 800040C0 C60A0014 */  lwc1       $f10, 0x14($s0)
    /* 4CC4 800040C4 46062201 */  sub.s      $f8, $f4, $f6
    /* 4CC8 800040C8 E608000C */  swc1       $f8, 0xC($s0)
    /* 4CCC 800040CC C6700000 */  lwc1       $f16, 0x0($s3)
    /* 4CD0 800040D0 46105481 */  sub.s      $f18, $f10, $f16
    /* 4CD4 800040D4 E6120014 */  swc1       $f18, 0x14($s0)
  .L800040D8:
    /* 4CD8 800040D8 960800B0 */  lhu        $t0, 0xB0($s0)
    /* 4CDC 800040DC C6140008 */  lwc1       $f20, 0x8($s0)
    /* 4CE0 800040E0 31090008 */  andi       $t1, $t0, 0x8
    /* 4CE4 800040E4 15200002 */  bnez       $t1, .L800040F0
    /* 4CE8 800040E8 00000000 */   nop
    /* 4CEC 800040EC E6160008 */  swc1       $f22, 0x8($s0)
  .L800040F0:
    /* 4CF0 800040F0 14400005 */  bnez       $v0, .L80004108
    /* 4CF4 800040F4 24150001 */   addiu     $s5, $zero, 0x1
    /* 4CF8 800040F8 0C0055AE */  jal        mtxfFromTransform
    /* 4CFC 800040FC 02202025 */   or        $a0, $s1, $zero
    /* 4D00 80004100 10000008 */  b          .L80004124
    /* 4D04 80004104 8E020030 */   lw        $v0, 0x30($s0)
  .L80004108:
    /* 4D08 80004108 0C0055AE */  jal        mtxfFromTransform
    /* 4D0C 8000410C 02002825 */   or        $a1, $s0, $zero
    /* 4D10 80004110 02202025 */  or         $a0, $s1, $zero
    /* 4D14 80004114 02802825 */  or         $a1, $s4, $zero
    /* 4D18 80004118 0C005439 */  jal        mtxfMulAffine
    /* 4D1C 8000411C 02203025 */   or        $a2, $s1, $zero
    /* 4D20 80004120 8E020030 */  lw         $v0, 0x30($s0)
  .L80004124:
    /* 4D24 80004124 E6140008 */  swc1       $f20, 0x8($s0)
    /* 4D28 80004128 1440000A */  bnez       $v0, .L80004154
    /* 4D2C 8000412C 00000000 */   nop
    /* 4D30 80004130 C604000C */  lwc1       $f4, 0xC($s0)
    /* 4D34 80004134 C6460000 */  lwc1       $f6, 0x0($s2)
    /* 4D38 80004138 C60A0014 */  lwc1       $f10, 0x14($s0)
    /* 4D3C 8000413C 8E020030 */  lw         $v0, 0x30($s0)
    /* 4D40 80004140 46062200 */  add.s      $f8, $f4, $f6
    /* 4D44 80004144 E608000C */  swc1       $f8, 0xC($s0)
    /* 4D48 80004148 C6700000 */  lwc1       $f16, 0x0($s3)
    /* 4D4C 8000414C 46105480 */  add.s      $f18, $f10, $f16
    /* 4D50 80004150 E6120014 */  swc1       $f18, 0x14($s0)
  .L80004154:
    /* 4D54 80004154 1440FFD3 */  bnez       $v0, .L800040A4
    /* 4D58 80004158 00408025 */   or        $s0, $v0, $zero
  .L8000415C:
    /* 4D5C 8000415C 3C10800A */  lui        $s0, %hi(D_800A6C68)
    /* 4D60 80004160 26106C68 */  addiu      $s0, $s0, %lo(D_800A6C68)
    /* 4D64 80004164 3C11800A */  lui        $s1, %hi(D_800A6A60)
    /* 4D68 80004168 3C05800A */  lui        $a1, %hi(D_800A6AA0)
    /* 4D6C 8000416C 26246A60 */  addiu      $a0, $s1, %lo(D_800A6A60)
    /* 4D70 80004170 24A56AA0 */  addiu      $a1, $a1, %lo(D_800A6AA0)
    /* 4D74 80004174 0C0053FB */  jal        mtxfMul
    /* 4D78 80004178 02003025 */   or        $a2, $s0, $zero
    /* 4D7C 8000417C 8FAA009C */  lw         $t2, 0x9C($sp)
    /* 4D80 80004180 02002025 */  or         $a0, $s0, $zero
    /* 4D84 80004184 0C0054A6 */  jal        mtxfToMtx
    /* 4D88 80004188 8D450000 */   lw        $a1, 0x0($t2)
    /* 4D8C 8000418C 8FAD0050 */  lw         $t5, 0x50($sp)
    /* 4D90 80004190 8FAB009C */  lw         $t3, 0x9C($sp)
    /* 4D94 80004194 3C01800A */  lui        $at, %hi(D_800A7BA8)
    /* 4D98 80004198 81AE0035 */  lb         $t6, 0x35($t5)
    /* 4D9C 8000419C 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 4DA0 800041A0 000E7880 */  sll        $t7, $t6, 2
    /* 4DA4 800041A4 002F0821 */  addu       $at, $at, $t7
    /* 4DA8 800041A8 AC2C7BA8 */  sw         $t4, %lo(D_800A7BA8)($at)
    /* 4DAC 800041AC 8D780000 */  lw         $t8, 0x0($t3)
    /* 4DB0 800041B0 27190040 */  addiu      $t9, $t8, 0x40
    /* 4DB4 800041B4 AD790000 */  sw         $t9, 0x0($t3)
    /* 4DB8 800041B8 8FA80098 */  lw         $t0, 0x98($sp)
  .L800041BC:
    /* 4DBC 800041BC 3C0ADA38 */  lui        $t2, (0xDA380007 >> 16)
    /* 4DC0 800041C0 354A0007 */  ori        $t2, $t2, (0xDA380007 & 0xFFFF)
    /* 4DC4 800041C4 8D030000 */  lw         $v1, 0x0($t0)
    /* 4DC8 800041C8 3C0F800A */  lui        $t7, %hi(D_800A7BA8)
    /* 4DCC 800041CC 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 4DD0 800041D0 24690008 */  addiu      $t1, $v1, 0x8
    /* 4DD4 800041D4 AD090000 */  sw         $t1, 0x0($t0)
    /* 4DD8 800041D8 AC6A0000 */  sw         $t2, 0x0($v1)
    /* 4DDC 800041DC 8FAD0050 */  lw         $t5, 0x50($sp)
    /* 4DE0 800041E0 81AE0035 */  lb         $t6, 0x35($t5)
    /* 4DE4 800041E4 000E6080 */  sll        $t4, $t6, 2
    /* 4DE8 800041E8 01EC7821 */  addu       $t7, $t7, $t4
    /* 4DEC 800041EC 8DEF7BA8 */  lw         $t7, %lo(D_800A7BA8)($t7)
    /* 4DF0 800041F0 01E1C021 */  addu       $t8, $t7, $at
    /* 4DF4 800041F4 AC780004 */  sw         $t8, 0x4($v1)
    /* 4DF8 800041F8 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 4DFC 800041FC D7B40010 */  ldc1       $f20, 0x10($sp)
    /* 4E00 80004200 D7B60018 */  ldc1       $f22, 0x18($sp)
    /* 4E04 80004204 8FB00024 */  lw         $s0, 0x24($sp)
    /* 4E08 80004208 8FB10028 */  lw         $s1, 0x28($sp)
    /* 4E0C 8000420C 8FB2002C */  lw         $s2, 0x2C($sp)
    /* 4E10 80004210 8FB30030 */  lw         $s3, 0x30($sp)
    /* 4E14 80004214 8FB40034 */  lw         $s4, 0x34($sp)
    /* 4E18 80004218 8FB50038 */  lw         $s5, 0x38($sp)
    /* 4E1C 8000421C 03E00008 */  jr         $ra
    /* 4E20 80004220 27BD0098 */   addiu     $sp, $sp, 0x98
endlabel camPushCarrierMatrix

/* Loads the camera matrix again. */
glabel camRestoreMatrix
    /* 4E24 80004224 8C830000 */  lw         $v1, 0x0($a0)
    /* 4E28 80004228 3C0FDA38 */  lui        $t7, (0xDA380007 >> 16)
    /* 4E2C 8000422C 35EF0007 */  ori        $t7, $t7, (0xDA380007 & 0xFFFF)
    /* 4E30 80004230 246E0008 */  addiu      $t6, $v1, 0x8
    /* 4E34 80004234 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 4E38 80004238 3C18800A */  lui        $t8, %hi(D_800A6AE0)
    /* 4E3C 8000423C AC6F0000 */  sw         $t7, 0x0($v1)
    /* 4E40 80004240 8F186AE0 */  lw         $t8, %lo(D_800A6AE0)($t8)
    /* 4E44 80004244 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 4E48 80004248 0301C821 */  addu       $t9, $t8, $at
    /* 4E4C 8000424C AC790004 */  sw         $t9, 0x4($v1)
    /* 4E50 80004250 03E00008 */  jr         $ra
    /* 4E54 80004254 00000000 */   nop
endlabel camRestoreMatrix

/* Gives a carrier the next matrix slot and works its matrices out. */
glabel objAddCarrierMatrix
    /* 4E58 80004258 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 4E5C 8000425C 3C02800A */  lui        $v0, %hi(D_800A7C20)
    /* 4E60 80004260 24427C20 */  addiu      $v0, $v0, %lo(D_800A7C20)
    /* 4E64 80004264 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 4E68 80004268 0C0010B2 */  jal        objCalcCarrierMatrices
    /* 4E6C 8000426C 80450000 */   lb        $a1, 0x0($v0)
    /* 4E70 80004270 3C02800A */  lui        $v0, %hi(D_800A7C20)
    /* 4E74 80004274 24427C20 */  addiu      $v0, $v0, %lo(D_800A7C20)
    /* 4E78 80004278 80430000 */  lb         $v1, 0x0($v0)
    /* 4E7C 8000427C 3C01800A */  lui        $at, %hi(D_800A7BA8)
    /* 4E80 80004280 00037080 */  sll        $t6, $v1, 2
    /* 4E84 80004284 002E0821 */  addu       $at, $at, $t6
    /* 4E88 80004288 AC207BA8 */  sw         $zero, %lo(D_800A7BA8)($at)
    /* 4E8C 8000428C 246F0001 */  addiu      $t7, $v1, 0x1
    /* 4E90 80004290 A04F0000 */  sb         $t7, 0x0($v0)
    /* 4E94 80004294 80430000 */  lb         $v1, 0x0($v0)
    /* 4E98 80004298 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 4E9C 8000429C 2462FFFF */  addiu      $v0, $v1, -0x1
    /* 4EA0 800042A0 03E00008 */  jr         $ra
    /* 4EA4 800042A4 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel objAddCarrierMatrix

/* Works the matrices of one carrier out again. */
glabel objUpdateCarrierMatrix
    /* 4EA8 800042A8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 4EAC 800042AC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 4EB0 800042B0 0C0010B2 */  jal        objCalcCarrierMatrices
    /* 4EB4 800042B4 80850035 */   lb        $a1, 0x35($a0)
    /* 4EB8 800042B8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 4EBC 800042BC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 4EC0 800042C0 03E00008 */  jr         $ra
    /* 4EC4 800042C4 00000000 */   nop
endlabel objUpdateCarrierMatrix

/* Matrix from a carrier's space to the world and its inverse. */
glabel objCalcCarrierMatrices
    /* 4EC8 800042C8 27BDFF80 */  addiu      $sp, $sp, -0x80
    /* 4ECC 800042CC AFB00024 */  sw         $s0, 0x24($sp)
    /* 4ED0 800042D0 00808025 */  or         $s0, $a0, $zero
    /* 4ED4 800042D4 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 4ED8 800042D8 AFB50038 */  sw         $s5, 0x38($sp)
    /* 4EDC 800042DC AFB40034 */  sw         $s4, 0x34($sp)
    /* 4EE0 800042E0 AFB30030 */  sw         $s3, 0x30($sp)
    /* 4EE4 800042E4 AFB2002C */  sw         $s2, 0x2C($sp)
    /* 4EE8 800042E8 AFB10028 */  sw         $s1, 0x28($sp)
    /* 4EEC 800042EC F7B60018 */  sdc1       $f22, 0x18($sp)
    /* 4EF0 800042F0 F7B40010 */  sdc1       $f20, 0x10($sp)
    /* 4EF4 800042F4 AFA50084 */  sw         $a1, 0x84($sp)
    /* 4EF8 800042F8 0000A025 */  or         $s4, $zero, $zero
    /* 4EFC 800042FC 12000026 */  beqz       $s0, .L80004398
    /* 4F00 80004300 00008825 */   or        $s1, $zero, $zero
    /* 4F04 80004304 8FAF0084 */  lw         $t7, 0x84($sp)
    /* 4F08 80004308 3C19800A */  lui        $t9, %hi(D_800A6CA8)
    /* 4F0C 8000430C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 4F10 80004310 27396CA8 */  addiu      $t9, $t9, %lo(D_800A6CA8)
    /* 4F14 80004314 3C13800A */  lui        $s3, %hi(D_800A6C28)
    /* 4F18 80004318 000FC180 */  sll        $t8, $t7, 6
    /* 4F1C 8000431C 4481B000 */  mtc1       $at, $f22
    /* 4F20 80004320 03199021 */  addu       $s2, $t8, $t9
    /* 4F24 80004324 26736C28 */  addiu      $s3, $s3, %lo(D_800A6C28)
    /* 4F28 80004328 27B50048 */  addiu      $s5, $sp, 0x48
    /* 4F2C 8000432C 00114080 */  sll        $t0, $s1, 2
  .L80004330:
    /* 4F30 80004330 02A84821 */  addu       $t1, $s5, $t0
    /* 4F34 80004334 AD300000 */  sw         $s0, 0x0($t1)
    /* 4F38 80004338 26310001 */  addiu      $s1, $s1, 0x1
    /* 4F3C 8000433C 00115600 */  sll        $t2, $s1, 24
    /* 4F40 80004340 C6140008 */  lwc1       $f20, 0x8($s0)
    /* 4F44 80004344 0014102B */  sltu       $v0, $zero, $s4
    /* 4F48 80004348 000A8E03 */  sra        $s1, $t2, 24
    /* 4F4C 8000434C E6160008 */  swc1       $f22, 0x8($s0)
    /* 4F50 80004350 14400006 */  bnez       $v0, .L8000436C
    /* 4F54 80004354 24140001 */   addiu     $s4, $zero, 0x1
    /* 4F58 80004358 02402025 */  or         $a0, $s2, $zero
    /* 4F5C 8000435C 0C0055AE */  jal        mtxfFromTransform
    /* 4F60 80004360 02002825 */   or        $a1, $s0, $zero
    /* 4F64 80004364 10000009 */  b          .L8000438C
    /* 4F68 80004368 E6140008 */   swc1      $f20, 0x8($s0)
  .L8000436C:
    /* 4F6C 8000436C 02602025 */  or         $a0, $s3, $zero
    /* 4F70 80004370 0C0055AE */  jal        mtxfFromTransform
    /* 4F74 80004374 02002825 */   or        $a1, $s0, $zero
    /* 4F78 80004378 02402025 */  or         $a0, $s2, $zero
    /* 4F7C 8000437C 02602825 */  or         $a1, $s3, $zero
    /* 4F80 80004380 0C0053FB */  jal        mtxfMul
    /* 4F84 80004384 02403025 */   or        $a2, $s2, $zero
    /* 4F88 80004388 E6140008 */  swc1       $f20, 0x8($s0)
  .L8000438C:
    /* 4F8C 8000438C 8E100030 */  lw         $s0, 0x30($s0)
    /* 4F90 80004390 5600FFE7 */  bnel       $s0, $zero, .L80004330
    /* 4F94 80004394 00114080 */   sll       $t0, $s1, 2
  .L80004398:
    /* 4F98 80004398 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 4F9C 8000439C 4481B000 */  mtc1       $at, $f22
    /* 4FA0 800043A0 1A200025 */  blez       $s1, .L80004438
    /* 4FA4 800043A4 27B50048 */   addiu     $s5, $sp, 0x48
    /* 4FA8 800043A8 8FAD0084 */  lw         $t5, 0x84($sp)
    /* 4FAC 800043AC 3C0F800A */  lui        $t7, %hi(D_800A7428)
    /* 4FB0 800043B0 25EF7428 */  addiu      $t7, $t7, %lo(D_800A7428)
    /* 4FB4 800043B4 000D7180 */  sll        $t6, $t5, 6
    /* 4FB8 800043B8 01CF9021 */  addu       $s2, $t6, $t7
    /* 4FBC 800043BC 27B4005C */  addiu      $s4, $sp, 0x5C
    /* 4FC0 800043C0 2631FFFF */  addiu      $s1, $s1, -0x1
  .L800043C4:
    /* 4FC4 800043C4 0011C600 */  sll        $t8, $s1, 24
    /* 4FC8 800043C8 00188E03 */  sra        $s1, $t8, 24
    /* 4FCC 800043CC 00114080 */  sll        $t0, $s1, 2
    /* 4FD0 800043D0 02A84821 */  addu       $t1, $s5, $t0
    /* 4FD4 800043D4 8D300000 */  lw         $s0, 0x0($t1)
    /* 4FD8 800043D8 02402025 */  or         $a0, $s2, $zero
    /* 4FDC 800043DC 02802825 */  or         $a1, $s4, $zero
    /* 4FE0 800043E0 C604000C */  lwc1       $f4, 0xC($s0)
    /* 4FE4 800043E4 46002187 */  neg.s      $f6, $f4
    /* 4FE8 800043E8 E7A60068 */  swc1       $f6, 0x68($sp)
    /* 4FEC 800043EC C6080010 */  lwc1       $f8, 0x10($s0)
    /* 4FF0 800043F0 46004287 */  neg.s      $f10, $f8
    /* 4FF4 800043F4 E7AA006C */  swc1       $f10, 0x6C($sp)
    /* 4FF8 800043F8 C6100014 */  lwc1       $f16, 0x14($s0)
    /* 4FFC 800043FC E7B60064 */  swc1       $f22, 0x64($sp)
    /* 5000 80004400 46008487 */  neg.s      $f18, $f16
    /* 5004 80004404 E7B20070 */  swc1       $f18, 0x70($sp)
    /* 5008 80004408 860A0000 */  lh         $t2, 0x0($s0)
    /* 500C 8000440C 000A5823 */  negu       $t3, $t2
    /* 5010 80004410 A7AB005C */  sh         $t3, 0x5C($sp)
    /* 5014 80004414 860C0002 */  lh         $t4, 0x2($s0)
    /* 5018 80004418 000C6823 */  negu       $t5, $t4
    /* 501C 8000441C A7AD005E */  sh         $t5, 0x5E($sp)
    /* 5020 80004420 860E0004 */  lh         $t6, 0x4($s0)
    /* 5024 80004424 000E7823 */  negu       $t7, $t6
    /* 5028 80004428 0C00563F */  jal        mtxfFromInverseTransform
    /* 502C 8000442C A7AF0060 */   sh        $t7, 0x60($sp)
    /* 5030 80004430 5E20FFE4 */  bgtzl      $s1, .L800043C4
    /* 5034 80004434 2631FFFF */   addiu     $s1, $s1, -0x1
  .L80004438:
    /* 5038 80004438 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 503C 8000443C D7B40010 */  ldc1       $f20, 0x10($sp)
    /* 5040 80004440 D7B60018 */  ldc1       $f22, 0x18($sp)
    /* 5044 80004444 8FB00024 */  lw         $s0, 0x24($sp)
    /* 5048 80004448 8FB10028 */  lw         $s1, 0x28($sp)
    /* 504C 8000444C 8FB2002C */  lw         $s2, 0x2C($sp)
    /* 5050 80004450 8FB30030 */  lw         $s3, 0x30($sp)
    /* 5054 80004454 8FB40034 */  lw         $s4, 0x34($sp)
    /* 5058 80004458 8FB50038 */  lw         $s5, 0x38($sp)
    /* 505C 8000445C 03E00008 */  jr         $ra
    /* 5060 80004460 27BD0080 */   addiu     $sp, $sp, 0x80
endlabel objCalcCarrierMatrices

/* World position of an object, also on a carrier. */
glabel objGetWorldPosition
    /* 5064 80004464 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 5068 80004468 AFB00028 */  sw         $s0, 0x28($sp)
    /* 506C 8000446C 00808025 */  or         $s0, $a0, $zero
    /* 5070 80004470 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 5074 80004474 AFA50034 */  sw         $a1, 0x34($sp)
    /* 5078 80004478 AFA60038 */  sw         $a2, 0x38($sp)
    /* 507C 8000447C AFA7003C */  sw         $a3, 0x3C($sp)
    /* 5080 80004480 8E030030 */  lw         $v1, 0x30($s0)
    /* 5084 80004484 3C0A800A */  lui        $t2, %hi(D_800A6CA8)
    /* 5088 80004488 254A6CA8 */  addiu      $t2, $t2, %lo(D_800A6CA8)
    /* 508C 8000448C 1460000B */  bnez       $v1, .L800044BC
    /* 5090 80004490 8FAB0034 */   lw        $t3, 0x34($sp)
    /* 5094 80004494 C604000C */  lwc1       $f4, 0xC($s0)
    /* 5098 80004498 8FAE0034 */  lw         $t6, 0x34($sp)
    /* 509C 8000449C E5C40000 */  swc1       $f4, 0x0($t6)
    /* 50A0 800044A0 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 50A4 800044A4 C6060010 */  lwc1       $f6, 0x10($s0)
    /* 50A8 800044A8 E5E60000 */  swc1       $f6, 0x0($t7)
    /* 50AC 800044AC 8FB8003C */  lw         $t8, 0x3C($sp)
    /* 50B0 800044B0 C6080014 */  lwc1       $f8, 0x14($s0)
    /* 50B4 800044B4 1000000D */  b          .L800044EC
    /* 50B8 800044B8 E7080000 */   swc1      $f8, 0x0($t8)
  .L800044BC:
    /* 50BC 800044BC 80680035 */  lb         $t0, 0x35($v1)
    /* 50C0 800044C0 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 50C4 800044C4 8FAD003C */  lw         $t5, 0x3C($sp)
    /* 50C8 800044C8 8E05000C */  lw         $a1, 0xC($s0)
    /* 50CC 800044CC 8E060010 */  lw         $a2, 0x10($s0)
    /* 50D0 800044D0 8E070014 */  lw         $a3, 0x14($s0)
    /* 50D4 800044D4 00084980 */  sll        $t1, $t0, 6
    /* 50D8 800044D8 012A2021 */  addu       $a0, $t1, $t2
    /* 50DC 800044DC AFAB0010 */  sw         $t3, 0x10($sp)
    /* 50E0 800044E0 AFAC0014 */  sw         $t4, 0x14($sp)
    /* 50E4 800044E4 0C0053B4 */  jal        mtxfTransformPoint
    /* 50E8 800044E8 AFAD0018 */   sw        $t5, 0x18($sp)
  .L800044EC:
    /* 50EC 800044EC 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 50F0 800044F0 8FB00028 */  lw         $s0, 0x28($sp)
    /* 50F4 800044F4 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 50F8 800044F8 03E00008 */  jr         $ra
    /* 50FC 800044FC 00000000 */   nop
endlabel objGetWorldPosition

/* Position in a carrier's space to world position. */
glabel carrierToWorld
    /* 5100 80004500 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 5104 80004504 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 5108 80004508 AFA60030 */  sw         $a2, 0x30($sp)
    /* 510C 8000450C AFA70034 */  sw         $a3, 0x34($sp)
    /* 5110 80004510 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 5114 80004514 3C08800A */  lui        $t0, %hi(D_800A6CA8)
    /* 5118 80004518 25086CA8 */  addiu      $t0, $t0, %lo(D_800A6CA8)
    /* 511C 8000451C 11C00010 */  beqz       $t6, .L80004560
    /* 5120 80004520 8FAC0034 */   lw        $t4, 0x34($sp)
    /* 5124 80004524 81D80035 */  lb         $t8, 0x35($t6)
    /* 5128 80004528 8FA90034 */  lw         $t1, 0x34($sp)
    /* 512C 8000452C 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 5130 80004530 8FAB003C */  lw         $t3, 0x3C($sp)
    /* 5134 80004534 44056000 */  mfc1       $a1, $f12
    /* 5138 80004538 44067000 */  mfc1       $a2, $f14
    /* 513C 8000453C 0018C980 */  sll        $t9, $t8, 6
    /* 5140 80004540 03282021 */  addu       $a0, $t9, $t0
    /* 5144 80004544 8FA70030 */  lw         $a3, 0x30($sp)
    /* 5148 80004548 AFA90010 */  sw         $t1, 0x10($sp)
    /* 514C 8000454C AFAA0014 */  sw         $t2, 0x14($sp)
    /* 5150 80004550 0C0053B4 */  jal        mtxfTransformPoint
    /* 5154 80004554 AFAB0018 */   sw        $t3, 0x18($sp)
    /* 5158 80004558 10000008 */  b          .L8000457C
    /* 515C 8000455C 8FBF0024 */   lw        $ra, 0x24($sp)
  .L80004560:
    /* 5160 80004560 E58C0000 */  swc1       $f12, 0x0($t4)
    /* 5164 80004564 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 5168 80004568 E5AE0000 */  swc1       $f14, 0x0($t5)
    /* 516C 8000456C 8FAE003C */  lw         $t6, 0x3C($sp)
    /* 5170 80004570 C7A40030 */  lwc1       $f4, 0x30($sp)
    /* 5174 80004574 E5C40000 */  swc1       $f4, 0x0($t6)
    /* 5178 80004578 8FBF0024 */  lw         $ra, 0x24($sp)
  .L8000457C:
    /* 517C 8000457C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 5180 80004580 03E00008 */  jr         $ra
    /* 5184 80004584 00000000 */   nop
endlabel carrierToWorld

/* World position to position in a carrier's space. */
glabel carrierFromWorld
    /* 5188 80004588 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 518C 8000458C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 5190 80004590 AFA60030 */  sw         $a2, 0x30($sp)
    /* 5194 80004594 AFA70034 */  sw         $a3, 0x34($sp)
    /* 5198 80004598 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 519C 8000459C 3C08800A */  lui        $t0, %hi(D_800A7428)
    /* 51A0 800045A0 25087428 */  addiu      $t0, $t0, %lo(D_800A7428)
    /* 51A4 800045A4 11C00010 */  beqz       $t6, .L800045E8
    /* 51A8 800045A8 8FAC0034 */   lw        $t4, 0x34($sp)
    /* 51AC 800045AC 81D80035 */  lb         $t8, 0x35($t6)
    /* 51B0 800045B0 8FA90034 */  lw         $t1, 0x34($sp)
    /* 51B4 800045B4 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 51B8 800045B8 8FAB003C */  lw         $t3, 0x3C($sp)
    /* 51BC 800045BC 44056000 */  mfc1       $a1, $f12
    /* 51C0 800045C0 44067000 */  mfc1       $a2, $f14
    /* 51C4 800045C4 0018C980 */  sll        $t9, $t8, 6
    /* 51C8 800045C8 03282021 */  addu       $a0, $t9, $t0
    /* 51CC 800045CC 8FA70030 */  lw         $a3, 0x30($sp)
    /* 51D0 800045D0 AFA90010 */  sw         $t1, 0x10($sp)
    /* 51D4 800045D4 AFAA0014 */  sw         $t2, 0x14($sp)
    /* 51D8 800045D8 0C0053B4 */  jal        mtxfTransformPoint
    /* 51DC 800045DC AFAB0018 */   sw        $t3, 0x18($sp)
    /* 51E0 800045E0 10000008 */  b          .L80004604
    /* 51E4 800045E4 8FBF0024 */   lw        $ra, 0x24($sp)
  .L800045E8:
    /* 51E8 800045E8 E58C0000 */  swc1       $f12, 0x0($t4)
    /* 51EC 800045EC 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 51F0 800045F0 E5AE0000 */  swc1       $f14, 0x0($t5)
    /* 51F4 800045F4 8FAE003C */  lw         $t6, 0x3C($sp)
    /* 51F8 800045F8 C7A40030 */  lwc1       $f4, 0x30($sp)
    /* 51FC 800045FC E5C40000 */  swc1       $f4, 0x0($t6)
    /* 5200 80004600 8FBF0024 */  lw         $ra, 0x24($sp)
  .L80004604:
    /* 5204 80004604 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 5208 80004608 03E00008 */  jr         $ra
    /* 520C 8000460C 00000000 */   nop
endlabel carrierFromWorld

/* World direction to direction in a carrier's space. */
glabel carrierFromWorldDir
    /* 5210 80004610 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 5214 80004614 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5218 80004618 AFA60030 */  sw         $a2, 0x30($sp)
    /* 521C 8000461C AFA70034 */  sw         $a3, 0x34($sp)
    /* 5220 80004620 27A5001C */  addiu      $a1, $sp, 0x1C
    /* 5224 80004624 C7A40030 */  lwc1       $f4, 0x30($sp)
    /* 5228 80004628 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 522C 8000462C E7AC001C */  swc1       $f12, 0x1C($sp)
    /* 5230 80004630 E7AE0020 */  swc1       $f14, 0x20($sp)
    /* 5234 80004634 E7A40024 */  swc1       $f4, 0x24($sp)
    /* 5238 80004638 81D80035 */  lb         $t8, 0x35($t6)
    /* 523C 8000463C 3C08800A */  lui        $t0, %hi(D_800A7428)
    /* 5240 80004640 25087428 */  addiu      $t0, $t0, %lo(D_800A7428)
    /* 5244 80004644 0018C980 */  sll        $t9, $t8, 6
    /* 5248 80004648 03282021 */  addu       $a0, $t9, $t0
    /* 524C 8000464C 0C0053DC */  jal        mtxfTransformDir
    /* 5250 80004650 00A03025 */   or        $a2, $a1, $zero
    /* 5254 80004654 C7A6001C */  lwc1       $f6, 0x1C($sp)
    /* 5258 80004658 8FA90034 */  lw         $t1, 0x34($sp)
    /* 525C 8000465C E5260000 */  swc1       $f6, 0x0($t1)
    /* 5260 80004660 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 5264 80004664 C7A80020 */  lwc1       $f8, 0x20($sp)
    /* 5268 80004668 E5480000 */  swc1       $f8, 0x0($t2)
    /* 526C 8000466C 8FAB003C */  lw         $t3, 0x3C($sp)
    /* 5270 80004670 C7AA0024 */  lwc1       $f10, 0x24($sp)
    /* 5274 80004674 E56A0000 */  swc1       $f10, 0x0($t3)
    /* 5278 80004678 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 527C 8000467C 03E00008 */  jr         $ra
    /* 5280 80004680 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel carrierFromWorldDir

/* Direction in a carrier's space to world direction. */
glabel carrierToWorldDir
    /* 5284 80004684 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 5288 80004688 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 528C 8000468C AFA60030 */  sw         $a2, 0x30($sp)
    /* 5290 80004690 AFA70034 */  sw         $a3, 0x34($sp)
    /* 5294 80004694 27A5001C */  addiu      $a1, $sp, 0x1C
    /* 5298 80004698 C7A40030 */  lwc1       $f4, 0x30($sp)
    /* 529C 8000469C 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 52A0 800046A0 E7AC001C */  swc1       $f12, 0x1C($sp)
    /* 52A4 800046A4 E7AE0020 */  swc1       $f14, 0x20($sp)
    /* 52A8 800046A8 E7A40024 */  swc1       $f4, 0x24($sp)
    /* 52AC 800046AC 81D80035 */  lb         $t8, 0x35($t6)
    /* 52B0 800046B0 3C08800A */  lui        $t0, %hi(D_800A6CA8)
    /* 52B4 800046B4 25086CA8 */  addiu      $t0, $t0, %lo(D_800A6CA8)
    /* 52B8 800046B8 0018C980 */  sll        $t9, $t8, 6
    /* 52BC 800046BC 03282021 */  addu       $a0, $t9, $t0
    /* 52C0 800046C0 0C0053DC */  jal        mtxfTransformDir
    /* 52C4 800046C4 00A03025 */   or        $a2, $a1, $zero
    /* 52C8 800046C8 C7A6001C */  lwc1       $f6, 0x1C($sp)
    /* 52CC 800046CC 8FA90034 */  lw         $t1, 0x34($sp)
    /* 52D0 800046D0 E5260000 */  swc1       $f6, 0x0($t1)
    /* 52D4 800046D4 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 52D8 800046D8 C7A80020 */  lwc1       $f8, 0x20($sp)
    /* 52DC 800046DC E5480000 */  swc1       $f8, 0x0($t2)
    /* 52E0 800046E0 8FAB003C */  lw         $t3, 0x3C($sp)
    /* 52E4 800046E4 C7AA0024 */  lwc1       $f10, 0x24($sp)
    /* 52E8 800046E8 E56A0000 */  swc1       $f10, 0x0($t3)
    /* 52EC 800046EC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 52F0 800046F0 03E00008 */  jr         $ra
    /* 52F4 800046F4 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel carrierToWorldDir

/* Position and angles in a carrier's space to world. */
glabel carrierToWorldTransform
    /* 52F8 800046F8 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 52FC 800046FC AFB10028 */  sw         $s1, 0x28($sp)
    /* 5300 80004700 AFB00024 */  sw         $s0, 0x24($sp)
    /* 5304 80004704 00A08025 */  or         $s0, $a1, $zero
    /* 5308 80004708 00808825 */  or         $s1, $a0, $zero
    /* 530C 8000470C AFBF002C */  sw         $ra, 0x2C($sp)
    /* 5310 80004710 AFA60038 */  sw         $a2, 0x38($sp)
    /* 5314 80004714 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 5318 80004718 3C0C800A */  lui        $t4, %hi(D_800A6CA8)
    /* 531C 8000471C 258C6CA8 */  addiu      $t4, $t4, %lo(D_800A6CA8)
    /* 5320 80004720 15C0000E */  bnez       $t6, .L8000475C
    /* 5324 80004724 8FA80038 */   lw        $t0, 0x38($sp)
    /* 5328 80004728 C624000C */  lwc1       $f4, 0xC($s1)
    /* 532C 8000472C E604000C */  swc1       $f4, 0xC($s0)
    /* 5330 80004730 C6260010 */  lwc1       $f6, 0x10($s1)
    /* 5334 80004734 E6060010 */  swc1       $f6, 0x10($s0)
    /* 5338 80004738 C6280014 */  lwc1       $f8, 0x14($s1)
    /* 533C 8000473C E6080014 */  swc1       $f8, 0x14($s0)
    /* 5340 80004740 862F0000 */  lh         $t7, 0x0($s1)
    /* 5344 80004744 A60F0000 */  sh         $t7, 0x0($s0)
    /* 5348 80004748 86380002 */  lh         $t8, 0x2($s1)
    /* 534C 8000474C A6180002 */  sh         $t8, 0x2($s0)
    /* 5350 80004750 86390004 */  lh         $t9, 0x4($s1)
    /* 5354 80004754 10000017 */  b          .L800047B4
    /* 5358 80004758 A6190004 */   sh        $t9, 0x4($s0)
  .L8000475C:
    /* 535C 8000475C 810A0035 */  lb         $t2, 0x35($t0)
    /* 5360 80004760 8E25000C */  lw         $a1, 0xC($s1)
    /* 5364 80004764 8E260010 */  lw         $a2, 0x10($s1)
    /* 5368 80004768 8E270014 */  lw         $a3, 0x14($s1)
    /* 536C 8000476C 260D000C */  addiu      $t5, $s0, 0xC
    /* 5370 80004770 260E0010 */  addiu      $t6, $s0, 0x10
    /* 5374 80004774 260F0014 */  addiu      $t7, $s0, 0x14
    /* 5378 80004778 000A5980 */  sll        $t3, $t2, 6
    /* 537C 8000477C 016C2021 */  addu       $a0, $t3, $t4
    /* 5380 80004780 AFAF0018 */  sw         $t7, 0x18($sp)
    /* 5384 80004784 AFAE0014 */  sw         $t6, 0x14($sp)
    /* 5388 80004788 0C0053B4 */  jal        mtxfTransformPoint
    /* 538C 8000478C AFAD0010 */   sw        $t5, 0x10($sp)
    /* 5390 80004790 8FB80038 */  lw         $t8, 0x38($sp)
    /* 5394 80004794 86280000 */  lh         $t0, 0x0($s1)
    /* 5398 80004798 87190000 */  lh         $t9, 0x0($t8)
    /* 539C 8000479C 03284821 */  addu       $t1, $t9, $t0
    /* 53A0 800047A0 A6090000 */  sh         $t1, 0x0($s0)
    /* 53A4 800047A4 862A0002 */  lh         $t2, 0x2($s1)
    /* 53A8 800047A8 A60A0002 */  sh         $t2, 0x2($s0)
    /* 53AC 800047AC 862B0004 */  lh         $t3, 0x4($s1)
    /* 53B0 800047B0 A60B0004 */  sh         $t3, 0x4($s0)
  .L800047B4:
    /* 53B4 800047B4 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 53B8 800047B8 8FB00024 */  lw         $s0, 0x24($sp)
    /* 53BC 800047BC 8FB10028 */  lw         $s1, 0x28($sp)
    /* 53C0 800047C0 03E00008 */  jr         $ra
    /* 53C4 800047C4 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel carrierToWorldTransform

/* Position and angles of one transform in the space of another. */
glabel transformRelativeTo
    /* 53C8 800047C8 27BDFF68 */  addiu      $sp, $sp, -0x98
    /* 53CC 800047CC AFB20030 */  sw         $s2, 0x30($sp)
    /* 53D0 800047D0 AFB1002C */  sw         $s1, 0x2C($sp)
    /* 53D4 800047D4 AFB00028 */  sw         $s0, 0x28($sp)
    /* 53D8 800047D8 00A08025 */  or         $s0, $a1, $zero
    /* 53DC 800047DC 00808825 */  or         $s1, $a0, $zero
    /* 53E0 800047E0 00C09025 */  or         $s2, $a2, $zero
    /* 53E4 800047E4 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 53E8 800047E8 C604000C */  lwc1       $f4, 0xC($s0)
    /* 53EC 800047EC 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 53F0 800047F0 27A40058 */  addiu      $a0, $sp, 0x58
    /* 53F4 800047F4 46002187 */  neg.s      $f6, $f4
    /* 53F8 800047F8 44812000 */  mtc1       $at, $f4
    /* 53FC 800047FC E7A6004C */  swc1       $f6, 0x4C($sp)
    /* 5400 80004800 C6080010 */  lwc1       $f8, 0x10($s0)
    /* 5404 80004804 27A50040 */  addiu      $a1, $sp, 0x40
    /* 5408 80004808 46004287 */  neg.s      $f10, $f8
    /* 540C 8000480C E7AA0050 */  swc1       $f10, 0x50($sp)
    /* 5410 80004810 C6100014 */  lwc1       $f16, 0x14($s0)
    /* 5414 80004814 E7A40048 */  swc1       $f4, 0x48($sp)
    /* 5418 80004818 46008487 */  neg.s      $f18, $f16
    /* 541C 8000481C E7B20054 */  swc1       $f18, 0x54($sp)
    /* 5420 80004820 860E0000 */  lh         $t6, 0x0($s0)
    /* 5424 80004824 000E7823 */  negu       $t7, $t6
    /* 5428 80004828 A7AF0040 */  sh         $t7, 0x40($sp)
    /* 542C 8000482C 86180002 */  lh         $t8, 0x2($s0)
    /* 5430 80004830 0018C823 */  negu       $t9, $t8
    /* 5434 80004834 A7B90042 */  sh         $t9, 0x42($sp)
    /* 5438 80004838 86080004 */  lh         $t0, 0x4($s0)
    /* 543C 8000483C 00084823 */  negu       $t1, $t0
    /* 5440 80004840 0C00563F */  jal        mtxfFromInverseTransform
    /* 5444 80004844 A7A90044 */   sh        $t1, 0x44($sp)
    /* 5448 80004848 8E25000C */  lw         $a1, 0xC($s1)
    /* 544C 8000484C 8E260010 */  lw         $a2, 0x10($s1)
    /* 5450 80004850 8E270014 */  lw         $a3, 0x14($s1)
    /* 5454 80004854 264A000C */  addiu      $t2, $s2, 0xC
    /* 5458 80004858 264B0010 */  addiu      $t3, $s2, 0x10
    /* 545C 8000485C 264C0014 */  addiu      $t4, $s2, 0x14
    /* 5460 80004860 AFAC0018 */  sw         $t4, 0x18($sp)
    /* 5464 80004864 AFAB0014 */  sw         $t3, 0x14($sp)
    /* 5468 80004868 AFAA0010 */  sw         $t2, 0x10($sp)
    /* 546C 8000486C 0C0053B4 */  jal        mtxfTransformPoint
    /* 5470 80004870 27A40058 */   addiu     $a0, $sp, 0x58
    /* 5474 80004874 862D0000 */  lh         $t5, 0x0($s1)
    /* 5478 80004878 860E0000 */  lh         $t6, 0x0($s0)
    /* 547C 8000487C 34018001 */  ori        $at, $zero, 0x8001
    /* 5480 80004880 01AE1023 */  subu       $v0, $t5, $t6
    /* 5484 80004884 0041082A */  slt        $at, $v0, $at
    /* 5488 80004888 14200003 */  bnez       $at, .L80004898
    /* 548C 8000488C 3C01FFFF */   lui       $at, (0xFFFF0001 >> 16)
    /* 5490 80004890 34210001 */  ori        $at, $at, (0xFFFF0001 & 0xFFFF)
    /* 5494 80004894 00411021 */  addu       $v0, $v0, $at
  .L80004898:
    /* 5498 80004898 28418000 */  slti       $at, $v0, -0x8000
    /* 549C 8000489C 10200002 */  beqz       $at, .L800048A8
    /* 54A0 800048A0 3401FFFF */   ori       $at, $zero, 0xFFFF
    /* 54A4 800048A4 00411021 */  addu       $v0, $v0, $at
  .L800048A8:
    /* 54A8 800048A8 A6420000 */  sh         $v0, 0x0($s2)
    /* 54AC 800048AC 862F0002 */  lh         $t7, 0x2($s1)
    /* 54B0 800048B0 A64F0002 */  sh         $t7, 0x2($s2)
    /* 54B4 800048B4 86380004 */  lh         $t8, 0x4($s1)
    /* 54B8 800048B8 A6580004 */  sh         $t8, 0x4($s2)
    /* 54BC 800048BC 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 54C0 800048C0 8FB00028 */  lw         $s0, 0x28($sp)
    /* 54C4 800048C4 8FB1002C */  lw         $s1, 0x2C($sp)
    /* 54C8 800048C8 8FB20030 */  lw         $s2, 0x30($sp)
    /* 54CC 800048CC 03E00008 */  jr         $ra
    /* 54D0 800048D0 27BD0098 */   addiu     $sp, $sp, 0x98
endlabel transformRelativeTo

/* World position and angles of a camera, also on a carrier. */
glabel camCalcWorldPlace
    /* 54D4 800048D4 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 54D8 800048D8 AFB00028 */  sw         $s0, 0x28($sp)
    /* 54DC 800048DC 00808025 */  or         $s0, $a0, $zero
    /* 54E0 800048E0 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 54E4 800048E4 8E020040 */  lw         $v0, 0x40($s0)
    /* 54E8 800048E8 3C0A800A */  lui        $t2, %hi(D_800A6CA8)
    /* 54EC 800048EC 254A6CA8 */  addiu      $t2, $t2, %lo(D_800A6CA8)
    /* 54F0 800048F0 1440000E */  bnez       $v0, .L8000492C
    /* 54F4 800048F4 260B0044 */   addiu     $t3, $s0, 0x44
    /* 54F8 800048F8 C604000C */  lwc1       $f4, 0xC($s0)
    /* 54FC 800048FC C6060010 */  lwc1       $f6, 0x10($s0)
    /* 5500 80004900 C6080014 */  lwc1       $f8, 0x14($s0)
    /* 5504 80004904 860E0000 */  lh         $t6, 0x0($s0)
    /* 5508 80004908 860F0002 */  lh         $t7, 0x2($s0)
    /* 550C 8000490C 86180004 */  lh         $t8, 0x4($s0)
    /* 5510 80004910 E6040044 */  swc1       $f4, 0x44($s0)
    /* 5514 80004914 E6060048 */  swc1       $f6, 0x48($s0)
    /* 5518 80004918 E608004C */  swc1       $f8, 0x4C($s0)
    /* 551C 8000491C A60E0050 */  sh         $t6, 0x50($s0)
    /* 5520 80004920 A60F0052 */  sh         $t7, 0x52($s0)
    /* 5524 80004924 1000001A */  b          .L80004990
    /* 5528 80004928 A6180054 */   sh        $t8, 0x54($s0)
  .L8000492C:
    /* 552C 8000492C C600000C */  lwc1       $f0, 0xC($s0)
    /* 5530 80004930 C6020010 */  lwc1       $f2, 0x10($s0)
    /* 5534 80004934 C60C0014 */  lwc1       $f12, 0x14($s0)
    /* 5538 80004938 80480035 */  lb         $t0, 0x35($v0)
    /* 553C 8000493C 260C0048 */  addiu      $t4, $s0, 0x48
    /* 5540 80004940 260D004C */  addiu      $t5, $s0, 0x4C
    /* 5544 80004944 44050000 */  mfc1       $a1, $f0
    /* 5548 80004948 44061000 */  mfc1       $a2, $f2
    /* 554C 8000494C 44076000 */  mfc1       $a3, $f12
    /* 5550 80004950 00084980 */  sll        $t1, $t0, 6
    /* 5554 80004954 012A2021 */  addu       $a0, $t1, $t2
    /* 5558 80004958 AFAD0018 */  sw         $t5, 0x18($sp)
    /* 555C 8000495C AFAC0014 */  sw         $t4, 0x14($sp)
    /* 5560 80004960 AFA20034 */  sw         $v0, 0x34($sp)
    /* 5564 80004964 0C0053B4 */  jal        mtxfTransformPoint
    /* 5568 80004968 AFAB0010 */   sw        $t3, 0x10($sp)
    /* 556C 8000496C 8FA30034 */  lw         $v1, 0x34($sp)
    /* 5570 80004970 860E0000 */  lh         $t6, 0x0($s0)
    /* 5574 80004974 86190002 */  lh         $t9, 0x2($s0)
    /* 5578 80004978 846F0000 */  lh         $t7, 0x0($v1)
    /* 557C 8000497C 86080004 */  lh         $t0, 0x4($s0)
    /* 5580 80004980 A6190052 */  sh         $t9, 0x52($s0)
    /* 5584 80004984 01CFC023 */  subu       $t8, $t6, $t7
    /* 5588 80004988 A6180050 */  sh         $t8, 0x50($s0)
    /* 558C 8000498C A6080054 */  sh         $t0, 0x54($s0)
  .L80004990:
    /* 5590 80004990 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 5594 80004994 8FB00028 */  lw         $s0, 0x28($sp)
    /* 5598 80004998 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 559C 8000499C 03E00008 */  jr         $ra
    /* 55A0 800049A0 00000000 */   nop
endlabel camCalcWorldPlace

/* carrierToWorld by matrix slot number. */
glabel carrierSlotToWorld
    /* 55A4 800049A4 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 55A8 800049A8 AFB10028 */  sw         $s1, 0x28($sp)
    /* 55AC 800049AC AFB00024 */  sw         $s0, 0x24($sp)
    /* 55B0 800049B0 00A08025 */  or         $s0, $a1, $zero
    /* 55B4 800049B4 00808825 */  or         $s1, $a0, $zero
    /* 55B8 800049B8 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 55BC 800049BC AFA60038 */  sw         $a2, 0x38($sp)
    /* 55C0 800049C0 83AE003B */  lb         $t6, 0x3B($sp)
    /* 55C4 800049C4 83B8003B */  lb         $t8, 0x3B($sp)
    /* 55C8 800049C8 3C08800A */  lui        $t0, %hi(D_800A6CA8)
    /* 55CC 800049CC 05C10008 */  bgez       $t6, .L800049F0
    /* 55D0 800049D0 0018C980 */   sll       $t9, $t8, 6
    /* 55D4 800049D4 C6240000 */  lwc1       $f4, 0x0($s1)
    /* 55D8 800049D8 E6040000 */  swc1       $f4, 0x0($s0)
    /* 55DC 800049DC C6260004 */  lwc1       $f6, 0x4($s1)
    /* 55E0 800049E0 E6060004 */  swc1       $f6, 0x4($s0)
    /* 55E4 800049E4 C6280008 */  lwc1       $f8, 0x8($s1)
    /* 55E8 800049E8 1000000C */  b          .L80004A1C
    /* 55EC 800049EC E6080008 */   swc1      $f8, 0x8($s0)
  .L800049F0:
    /* 55F0 800049F0 8E250000 */  lw         $a1, 0x0($s1)
    /* 55F4 800049F4 8E260004 */  lw         $a2, 0x4($s1)
    /* 55F8 800049F8 8E270008 */  lw         $a3, 0x8($s1)
    /* 55FC 800049FC 25086CA8 */  addiu      $t0, $t0, %lo(D_800A6CA8)
    /* 5600 80004A00 26090004 */  addiu      $t1, $s0, 0x4
    /* 5604 80004A04 260A0008 */  addiu      $t2, $s0, 0x8
    /* 5608 80004A08 AFAA0018 */  sw         $t2, 0x18($sp)
    /* 560C 80004A0C AFA90014 */  sw         $t1, 0x14($sp)
    /* 5610 80004A10 03282021 */  addu       $a0, $t9, $t0
    /* 5614 80004A14 0C0053B4 */  jal        mtxfTransformPoint
    /* 5618 80004A18 AFB00010 */   sw        $s0, 0x10($sp)
  .L80004A1C:
    /* 561C 80004A1C 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 5620 80004A20 8FB00024 */  lw         $s0, 0x24($sp)
    /* 5624 80004A24 8FB10028 */  lw         $s1, 0x28($sp)
    /* 5628 80004A28 03E00008 */  jr         $ra
    /* 562C 80004A2C 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel carrierSlotToWorld

/* Height of the black bars at top and bottom. */
glabel camSetBarHeight
    /* 5630 80004A30 AFA40000 */  sw         $a0, 0x0($sp)
    /* 5634 80004A34 00047400 */  sll        $t6, $a0, 16
    /* 5638 80004A38 000E2403 */  sra        $a0, $t6, 16
    /* 563C 80004A3C 3C018009 */  lui        $at, %hi(D_8008C528)
    /* 5640 80004A40 A424C528 */  sh         $a0, %lo(D_8008C528)($at)
    /* 5644 80004A44 03E00008 */  jr         $ra
    /* 5648 80004A48 00000000 */   nop
endlabel camSetBarHeight

/* Height of the black bars at top and bottom. */
glabel camGetBarHeight
    /* 564C 80004A4C 3C028009 */  lui        $v0, %hi(D_8008C528)
    /* 5650 80004A50 8442C528 */  lh         $v0, %lo(D_8008C528)($v0)
    /* 5654 80004A54 03E00008 */  jr         $ra
    /* 5658 80004A58 00000000 */   nop
endlabel camGetBarHeight
    /* 565C 80004A5C 00000000 */  nop
