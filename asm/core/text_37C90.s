.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Load the file table (FST) from the ROM. DKR 73% (pi_init). */
glabel fsInit
    /* 37C90 80037090 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 37C94 80037094 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 37C98 80037098 3C04800B */  lui        $a0, %hi(D_800B2EA8)
    /* 37C9C 8003709C 3C05800B */  lui        $a1, %hi(D_800B2E68)
    /* 37CA0 800370A0 24A52E68 */  addiu      $a1, $a1, %lo(D_800B2E68)
    /* 37CA4 800370A4 24842EA8 */  addiu      $a0, $a0, %lo(D_800B2EA8)
    /* 37CA8 800370A8 0C01F510 */  jal        osCreateMesgQueue
    /* 37CAC 800370AC 24060010 */   addiu     $a2, $zero, 0x10
    /* 37CB0 800370B0 3C04800B */  lui        $a0, %hi(D_800B2E50)
    /* 37CB4 800370B4 3C05800B */  lui        $a1, %hi(D_800B2E48)
    /* 37CB8 800370B8 24A52E48 */  addiu      $a1, $a1, %lo(D_800B2E48)
    /* 37CBC 800370BC 24842E50 */  addiu      $a0, $a0, %lo(D_800B2E50)
    /* 37CC0 800370C0 0C01F510 */  jal        osCreateMesgQueue
    /* 37CC4 800370C4 24060001 */   addiu     $a2, $zero, 0x1
    /* 37CC8 800370C8 3C05800B */  lui        $a1, %hi(D_800B2EA8)
    /* 37CCC 800370CC 3C06800B */  lui        $a2, %hi(D_800B2E68)
    /* 37CD0 800370D0 24C62E68 */  addiu      $a2, $a2, %lo(D_800B2E68)
    /* 37CD4 800370D4 24A52EA8 */  addiu      $a1, $a1, %lo(D_800B2EA8)
    /* 37CD8 800370D8 24040096 */  addiu      $a0, $zero, 0x96
    /* 37CDC 800370DC 0C01F93C */  jal        osCreatePiManager
    /* 37CE0 800370E0 24070010 */   addiu     $a3, $zero, 0x10
    /* 37CE4 800370E4 3C0E000A */  lui        $t6, %hi(D_A4AA0)
    /* 37CE8 800370E8 3C0F000A */  lui        $t7, %hi(D_A4970)
    /* 37CEC 800370EC 25EF4970 */  addiu      $t7, $t7, %lo(D_A4970)
    /* 37CF0 800370F0 25CE4AA0 */  addiu      $t6, $t6, %lo(D_A4AA0)
    /* 37CF4 800370F4 01CF3823 */  subu       $a3, $t6, $t7
    /* 37CF8 800370F8 3C057F7F */  lui        $a1, (0x7F7F7FFF >> 16)
    /* 37CFC 800370FC 34A57FFF */  ori        $a1, $a1, (0x7F7F7FFF & 0xFFFF)
    /* 37D00 80037100 00E02025 */  or         $a0, $a3, $zero
    /* 37D04 80037104 AFA70018 */  sw         $a3, 0x18($sp)
    /* 37D08 80037108 0C005AAA */  jal        mmAlloc
    /* 37D0C 8003710C 00003025 */   or        $a2, $zero, $zero
    /* 37D10 80037110 3C03800B */  lui        $v1, %hi(D_800B2EC0)
    /* 37D14 80037114 24632EC0 */  addiu      $v1, $v1, %lo(D_800B2EC0)
    /* 37D18 80037118 3C04000A */  lui        $a0, %hi(D_A4970)
    /* 37D1C 8003711C AC620000 */  sw         $v0, 0x0($v1)
    /* 37D20 80037120 8FA60018 */  lw         $a2, 0x18($sp)
    /* 37D24 80037124 24844970 */  addiu      $a0, $a0, %lo(D_A4970)
    /* 37D28 80037128 0C00DCD3 */  jal        fsReadRom
    /* 37D2C 8003712C 00402825 */   or        $a1, $v0, $zero
    /* 37D30 80037130 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 37D34 80037134 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 37D38 80037138 03E00008 */  jr         $ra
    /* 37D3C 8003713C 00000000 */   nop
endlabel fsInit

/* Allocates memory for a whole file and reads it from the cartridge. */
glabel romLoadFile
    /* 37D40 80037140 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 37D44 80037144 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 37D48 80037148 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 37D4C 8003714C 00803825 */  or         $a3, $a0, $zero
    /* 37D50 80037150 3C03800B */  lui        $v1, %hi(D_800B2EC0)
    /* 37D54 80037154 8C632EC0 */  lw         $v1, %lo(D_800B2EC0)($v1)
    /* 37D58 80037158 3C057F7F */  lui        $a1, (0x7F7F7FFF >> 16)
    /* 37D5C 8003715C 34A57FFF */  ori        $a1, $a1, (0x7F7F7FFF & 0xFFFF)
    /* 37D60 80037160 8C6E0000 */  lw         $t6, 0x0($v1)
    /* 37D64 80037164 01C7082B */  sltu       $at, $t6, $a3
    /* 37D68 80037168 10200003 */  beqz       $at, .L80037178
    /* 37D6C 8003716C 24E70001 */   addiu     $a3, $a3, 0x1
    /* 37D70 80037170 10000016 */  b          .L800371CC
    /* 37D74 80037174 00001025 */   or        $v0, $zero, $zero
  .L80037178:
    /* 37D78 80037178 00077880 */  sll        $t7, $a3, 2
    /* 37D7C 8003717C 01E31021 */  addu       $v0, $t7, $v1
    /* 37D80 80037180 8C480000 */  lw         $t0, 0x0($v0)
    /* 37D84 80037184 8C580004 */  lw         $t8, 0x4($v0)
    /* 37D88 80037188 00003025 */  or         $a2, $zero, $zero
    /* 37D8C 8003718C AFA80018 */  sw         $t0, 0x18($sp)
    /* 37D90 80037190 03082023 */  subu       $a0, $t8, $t0
    /* 37D94 80037194 0C005AAA */  jal        mmAlloc
    /* 37D98 80037198 AFA4001C */   sw        $a0, 0x1C($sp)
    /* 37D9C 8003719C 8FA80018 */  lw         $t0, 0x18($sp)
    /* 37DA0 800371A0 14400003 */  bnez       $v0, .L800371B0
    /* 37DA4 800371A4 00402825 */   or        $a1, $v0, $zero
    /* 37DA8 800371A8 10000008 */  b          .L800371CC
    /* 37DAC 800371AC 00001025 */   or        $v0, $zero, $zero
  .L800371B0:
    /* 37DB0 800371B0 3C19000A */  lui        $t9, %hi(D_A4AA0)
    /* 37DB4 800371B4 27394AA0 */  addiu      $t9, $t9, %lo(D_A4AA0)
    /* 37DB8 800371B8 01192021 */  addu       $a0, $t0, $t9
    /* 37DBC 800371BC 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 37DC0 800371C0 0C00DCD3 */  jal        fsReadRom
    /* 37DC4 800371C4 AFA50020 */   sw        $a1, 0x20($sp)
    /* 37DC8 800371C8 8FA20020 */  lw         $v0, 0x20($sp)
  .L800371CC:
    /* 37DCC 800371CC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 37DD0 800371D0 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 37DD4 800371D4 03E00008 */  jr         $ra
    /* 37DD8 800371D8 00000000 */   nop
endlabel romLoadFile

/* Reads a whole file from the cartridge to a given address. */
glabel romLoadFileTo
    /* 37DDC 800371DC 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 37DE0 800371E0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 37DE4 800371E4 00803825 */  or         $a3, $a0, $zero
    /* 37DE8 800371E8 3C08800B */  lui        $t0, %hi(D_800B2EC0)
    /* 37DEC 800371EC 8D082EC0 */  lw         $t0, %lo(D_800B2EC0)($t0)
    /* 37DF0 800371F0 3C19000A */  lui        $t9, %hi(D_A4AA0)
    /* 37DF4 800371F4 8D0E0000 */  lw         $t6, 0x0($t0)
    /* 37DF8 800371F8 01C7082B */  sltu       $at, $t6, $a3
    /* 37DFC 800371FC 10200003 */  beqz       $at, .L8003720C
    /* 37E00 80037200 24E70001 */   addiu     $a3, $a3, 0x1
    /* 37E04 80037204 1000000B */  b          .L80037234
    /* 37E08 80037208 00001025 */   or        $v0, $zero, $zero
  .L8003720C:
    /* 37E0C 8003720C 00077880 */  sll        $t7, $a3, 2
    /* 37E10 80037210 01E81021 */  addu       $v0, $t7, $t0
    /* 37E14 80037214 8C430000 */  lw         $v1, 0x0($v0)
    /* 37E18 80037218 8C580004 */  lw         $t8, 0x4($v0)
    /* 37E1C 8003721C 27394AA0 */  addiu      $t9, $t9, %lo(D_A4AA0)
    /* 37E20 80037220 00792021 */  addu       $a0, $v1, $t9
    /* 37E24 80037224 03033023 */  subu       $a2, $t8, $v1
    /* 37E28 80037228 0C00DCD3 */  jal        fsReadRom
    /* 37E2C 8003722C AFA60018 */   sw        $a2, 0x18($sp)
    /* 37E30 80037230 8FA20018 */  lw         $v0, 0x18($sp)
  .L80037234:
    /* 37E34 80037234 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 37E38 80037238 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 37E3C 8003723C 03E00008 */  jr         $ra
    /* 37E40 80037240 00000000 */   nop
endlabel romLoadFileTo

/* romReadFilePart(file id, dest, offset, size) */
glabel romReadFilePart
    /* 37E44 80037244 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 37E48 80037248 AFB00018 */  sw         $s0, 0x18($sp)
    /* 37E4C 8003724C 00808025 */  or         $s0, $a0, $zero
    /* 37E50 80037250 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 37E54 80037254 AFA60028 */  sw         $a2, 0x28($sp)
    /* 37E58 80037258 10E0000A */  beqz       $a3, .L80037284
    /* 37E5C 8003725C 3C08800B */   lui       $t0, %hi(D_800B2EC0)
    /* 37E60 80037260 8D082EC0 */  lw         $t0, %lo(D_800B2EC0)($t0)
    /* 37E64 80037264 3C09000A */  lui        $t1, %hi(D_A4AA0)
    /* 37E68 80037268 8FB90028 */  lw         $t9, 0x28($sp)
    /* 37E6C 8003726C 8D0E0000 */  lw         $t6, 0x0($t0)
    /* 37E70 80037270 25294AA0 */  addiu      $t1, $t1, %lo(D_A4AA0)
    /* 37E74 80037274 00E03025 */  or         $a2, $a3, $zero
    /* 37E78 80037278 01D0082B */  sltu       $at, $t6, $s0
    /* 37E7C 8003727C 10200003 */  beqz       $at, .L8003728C
    /* 37E80 80037280 26100001 */   addiu     $s0, $s0, 0x1
  .L80037284:
    /* 37E84 80037284 1000000B */  b          .L800372B4
    /* 37E88 80037288 00001025 */   or        $v0, $zero, $zero
  .L8003728C:
    /* 37E8C 8003728C 00107880 */  sll        $t7, $s0, 2
    /* 37E90 80037290 01E81021 */  addu       $v0, $t7, $t0
    /* 37E94 80037294 8C580000 */  lw         $t8, 0x0($v0)
    /* 37E98 80037298 3C01800B */  lui        $at, %hi(D_800B2EC4)
    /* 37E9C 8003729C AC302EC4 */  sw         $s0, %lo(D_800B2EC4)($at)
    /* 37EA0 800372A0 03191821 */  addu       $v1, $t8, $t9
    /* 37EA4 800372A4 00692021 */  addu       $a0, $v1, $t1
    /* 37EA8 800372A8 0C00DCD3 */  jal        fsReadRom
    /* 37EAC 800372AC AFA7002C */   sw        $a3, 0x2C($sp)
    /* 37EB0 800372B0 8FA2002C */  lw         $v0, 0x2C($sp)
  .L800372B4:
    /* 37EB4 800372B4 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 37EB8 800372B8 8FB00018 */  lw         $s0, 0x18($sp)
    /* 37EBC 800372BC 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 37EC0 800372C0 03E00008 */  jr         $ra
    /* 37EC4 800372C4 00000000 */   nop
endlabel romReadFilePart

/* ROM address of a file plus an offset. */
glabel romFileAddress
    /* 37EC8 800372C8 00A03825 */  or         $a3, $a1, $zero
    /* 37ECC 800372CC 3C03800B */  lui        $v1, %hi(D_800B2EC0)
    /* 37ED0 800372D0 8C632EC0 */  lw         $v1, %lo(D_800B2EC0)($v1)
    /* 37ED4 800372D4 8C6E0000 */  lw         $t6, 0x0($v1)
    /* 37ED8 800372D8 01C4082B */  sltu       $at, $t6, $a0
    /* 37EDC 800372DC 10200003 */  beqz       $at, .L800372EC
    /* 37EE0 800372E0 24840001 */   addiu     $a0, $a0, 0x1
    /* 37EE4 800372E4 03E00008 */  jr         $ra
    /* 37EE8 800372E8 00001025 */   or        $v0, $zero, $zero
  .L800372EC:
    /* 37EEC 800372EC 00047880 */  sll        $t7, $a0, 2
    /* 37EF0 800372F0 01E32821 */  addu       $a1, $t7, $v1
    /* 37EF4 800372F4 8CB80000 */  lw         $t8, 0x0($a1)
    /* 37EF8 800372F8 3C19000A */  lui        $t9, %hi(D_A4AA0)
    /* 37EFC 800372FC 27394AA0 */  addiu      $t9, $t9, %lo(D_A4AA0)
    /* 37F00 80037300 03073021 */  addu       $a2, $t8, $a3
    /* 37F04 80037304 00D91021 */  addu       $v0, $a2, $t9
    /* 37F08 80037308 03E00008 */  jr         $ra
    /* 37F0C 8003730C 00000000 */   nop
endlabel romFileAddress

/* Size of a file. */
glabel romFileSize
    /* 37F10 80037310 3C03800B */  lui        $v1, %hi(D_800B2EC0)
    /* 37F14 80037314 8C632EC0 */  lw         $v1, %lo(D_800B2EC0)($v1)
    /* 37F18 80037318 8C6E0000 */  lw         $t6, 0x0($v1)
    /* 37F1C 8003731C 01C4082B */  sltu       $at, $t6, $a0
    /* 37F20 80037320 10200003 */  beqz       $at, .L80037330
    /* 37F24 80037324 24840001 */   addiu     $a0, $a0, 0x1
    /* 37F28 80037328 03E00008 */  jr         $ra
    /* 37F2C 8003732C 00001025 */   or        $v0, $zero, $zero
  .L80037330:
    /* 37F30 80037330 00047880 */  sll        $t7, $a0, 2
    /* 37F34 80037334 01E32821 */  addu       $a1, $t7, $v1
    /* 37F38 80037338 8CB80004 */  lw         $t8, 0x4($a1)
    /* 37F3C 8003733C 8CB90000 */  lw         $t9, 0x0($a1)
    /* 37F40 80037340 03191023 */  subu       $v0, $t8, $t9
    /* 37F44 80037344 03E00008 */  jr         $ra
    /* 37F48 80037348 00000000 */   nop
endlabel romFileSize

/* PI transfer in 20 KB pieces. DKR 84% (dmacopy_v1). */
glabel fsReadRom
    /* 37F4C 8003734C 27BDFFA8 */  addiu      $sp, $sp, -0x58
    /* 37F50 80037350 AFB30034 */  sw         $s3, 0x34($sp)
    /* 37F54 80037354 AFB20030 */  sw         $s2, 0x30($sp)
    /* 37F58 80037358 AFB1002C */  sw         $s1, 0x2C($sp)
    /* 37F5C 8003735C 00C08825 */  or         $s1, $a2, $zero
    /* 37F60 80037360 00A09025 */  or         $s2, $a1, $zero
    /* 37F64 80037364 00809825 */  or         $s3, $a0, $zero
    /* 37F68 80037368 AFBF0044 */  sw         $ra, 0x44($sp)
    /* 37F6C 8003736C AFB60040 */  sw         $s6, 0x40($sp)
    /* 37F70 80037370 AFB5003C */  sw         $s5, 0x3C($sp)
    /* 37F74 80037374 AFB40038 */  sw         $s4, 0x38($sp)
    /* 37F78 80037378 AFB00028 */  sw         $s0, 0x28($sp)
    /* 37F7C 8003737C 02402025 */  or         $a0, $s2, $zero
    /* 37F80 80037380 0C01F440 */  jal        osInvalDCache
    /* 37F84 80037384 02202825 */   or        $a1, $s1, $zero
    /* 37F88 80037388 1A200019 */  blez       $s1, .L800373F0
    /* 37F8C 8003738C 24105000 */   addiu     $s0, $zero, 0x5000
    /* 37F90 80037390 3C15800B */  lui        $s5, %hi(D_800B2E30)
    /* 37F94 80037394 3C14800B */  lui        $s4, %hi(D_800B2E50)
    /* 37F98 80037398 26942E50 */  addiu      $s4, $s4, %lo(D_800B2E50)
    /* 37F9C 8003739C 26B52E30 */  addiu      $s5, $s5, %lo(D_800B2E30)
    /* 37FA0 800373A0 27B60054 */  addiu      $s6, $sp, 0x54
  .L800373A4:
    /* 37FA4 800373A4 0230082A */  slt        $at, $s1, $s0
    /* 37FA8 800373A8 10200002 */  beqz       $at, .L800373B4
    /* 37FAC 800373AC 02A02025 */   or        $a0, $s5, $zero
    /* 37FB0 800373B0 02208025 */  or         $s0, $s1, $zero
  .L800373B4:
    /* 37FB4 800373B4 00002825 */  or         $a1, $zero, $zero
    /* 37FB8 800373B8 00003025 */  or         $a2, $zero, $zero
    /* 37FBC 800373BC 02603825 */  or         $a3, $s3, $zero
    /* 37FC0 800373C0 AFB20010 */  sw         $s2, 0x10($sp)
    /* 37FC4 800373C4 AFB00014 */  sw         $s0, 0x14($sp)
    /* 37FC8 800373C8 0C01F7F8 */  jal        osEPiStartDma
    /* 37FCC 800373CC AFB40018 */   sw        $s4, 0x18($sp)
    /* 37FD0 800373D0 02802025 */  or         $a0, $s4, $zero
    /* 37FD4 800373D4 02C02825 */  or         $a1, $s6, $zero
    /* 37FD8 800373D8 0C01F4C0 */  jal        osRecvMesg
    /* 37FDC 800373DC 24060001 */   addiu     $a2, $zero, 0x1
    /* 37FE0 800373E0 02308823 */  subu       $s1, $s1, $s0
    /* 37FE4 800373E4 02709821 */  addu       $s3, $s3, $s0
    /* 37FE8 800373E8 1E20FFEE */  bgtz       $s1, .L800373A4
    /* 37FEC 800373EC 02509021 */   addu      $s2, $s2, $s0
  .L800373F0:
    /* 37FF0 800373F0 8FBF0044 */  lw         $ra, 0x44($sp)
    /* 37FF4 800373F4 8FB00028 */  lw         $s0, 0x28($sp)
    /* 37FF8 800373F8 8FB1002C */  lw         $s1, 0x2C($sp)
    /* 37FFC 800373FC 8FB20030 */  lw         $s2, 0x30($sp)
    /* 38000 80037400 8FB30034 */  lw         $s3, 0x34($sp)
    /* 38004 80037404 8FB40038 */  lw         $s4, 0x38($sp)
    /* 38008 80037408 8FB5003C */  lw         $s5, 0x3C($sp)
    /* 3800C 8003740C 8FB60040 */  lw         $s6, 0x40($sp)
    /* 38010 80037410 03E00008 */  jr         $ra
    /* 38014 80037414 27BD0058 */   addiu     $sp, $sp, 0x58
endlabel fsReadRom
    /* 38018 80037418 00000000 */  nop
    /* 3801C 8003741C 00000000 */  nop
