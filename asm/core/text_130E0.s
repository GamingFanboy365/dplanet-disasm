.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Create the queues and the thread that loads files in the background. */
glabel assetThreadInit
    /* 130E0 800124E0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 130E4 800124E4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 130E8 800124E8 3C01800B */  lui        $at, %hi(D_800AE29C)
    /* 130EC 800124EC 3C04800B */  lui        $a0, %hi(D_800ACBB8)
    /* 130F0 800124F0 3C05800B */  lui        $a1, %hi(D_800ACBD0)
    /* 130F4 800124F4 A020E29C */  sb         $zero, %lo(D_800AE29C)($at)
    /* 130F8 800124F8 24A5CBD0 */  addiu      $a1, $a1, %lo(D_800ACBD0)
    /* 130FC 800124FC 2484CBB8 */  addiu      $a0, $a0, %lo(D_800ACBB8)
    /* 13100 80012500 24060064 */  addiu      $a2, $zero, 0x64
    /* 13104 80012504 0C002B7C */  jal        queueInit
    /* 13108 80012508 2407001C */   addiu     $a3, $zero, 0x1C
    /* 1310C 8001250C 3C01800B */  lui        $at, %hi(D_800ACBC8)
    /* 13110 80012510 3C04800B */  lui        $a0, %hi(D_800AE1C0)
    /* 13114 80012514 3C05800B */  lui        $a1, %hi(D_800AE1D8)
    /* 13118 80012518 AC22CBC8 */  sw         $v0, %lo(D_800ACBC8)($at)
    /* 1311C 8001251C 24A5E1D8 */  addiu      $a1, $a1, %lo(D_800AE1D8)
    /* 13120 80012520 2484E1C0 */  addiu      $a0, $a0, %lo(D_800AE1C0)
    /* 13124 80012524 24060005 */  addiu      $a2, $zero, 0x5
    /* 13128 80012528 0C002C04 */  jal        stackInit
    /* 1312C 8001252C 24070014 */   addiu     $a3, $zero, 0x14
    /* 13130 80012530 3C0E800B */  lui        $t6, %hi(D_800AC910)
    /* 13134 80012534 3C01800B */  lui        $at, %hi(D_800AE1D0)
    /* 13138 80012538 25CEC910 */  addiu      $t6, $t6, %lo(D_800AC910)
    /* 1313C 8001253C 3C04800B */  lui        $a0, %hi(D_800AC918)
    /* 13140 80012540 3C068001 */  lui        $a2, %hi(assetThreadMain)
    /* 13144 80012544 240F000B */  addiu      $t7, $zero, 0xB
    /* 13148 80012548 AC22E1D0 */  sw         $v0, %lo(D_800AE1D0)($at)
    /* 1314C 8001254C AFAF0014 */  sw         $t7, 0x14($sp)
    /* 13150 80012550 24C62D94 */  addiu      $a2, $a2, %lo(assetThreadMain)
    /* 13154 80012554 2484C918 */  addiu      $a0, $a0, %lo(D_800AC918)
    /* 13158 80012558 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 1315C 8001255C 24050063 */  addiu      $a1, $zero, 0x63
    /* 13160 80012560 0C017A64 */  jal        osCreateThread
    /* 13164 80012564 00003825 */   or        $a3, $zero, $zero
    /* 13168 80012568 3C04800B */  lui        $a0, %hi(D_800AC918)
    /* 1316C 8001256C 0C01F350 */  jal        osStartThread
    /* 13170 80012570 2484C918 */   addiu     $a0, $a0, %lo(D_800AC918)
    /* 13174 80012574 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 13178 80012578 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 1317C 8001257C 03E00008 */  jr         $ra
    /* 13180 80012580 00000000 */   nop
endlabel assetThreadInit

/* Puts a load on the queue of the asset thread without waiting for it. */
glabel assetQueueAsync
    /* 13184 80012584 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 13188 80012588 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1318C 8001258C AFA40038 */  sw         $a0, 0x38($sp)
    /* 13190 80012590 AFA5003C */  sw         $a1, 0x3C($sp)
    /* 13194 80012594 AFA60040 */  sw         $a2, 0x40($sp)
    /* 13198 80012598 AFA70044 */  sw         $a3, 0x44($sp)
    /* 1319C 8001259C 0C00539C */  jal        interruptsDisable
    /* 131A0 800125A0 00000000 */   nop
    /* 131A4 800125A4 3C04800B */  lui        $a0, %hi(D_800ACBC8)
    /* 131A8 800125A8 AFA20018 */  sw         $v0, 0x18($sp)
    /* 131AC 800125AC 0C002BF7 */  jal        queueIsFull
    /* 131B0 800125B0 8C84CBC8 */   lw        $a0, %lo(D_800ACBC8)($a0)
    /* 131B4 800125B4 14400012 */  bnez       $v0, .L80012600
    /* 131B8 800125B8 93AE003F */   lbu       $t6, 0x3F($sp)
    /* 131BC 800125BC 8FAF0040 */  lw         $t7, 0x40($sp)
    /* 131C0 800125C0 8FB80044 */  lw         $t8, 0x44($sp)
    /* 131C4 800125C4 8FB90048 */  lw         $t9, 0x48($sp)
    /* 131C8 800125C8 8FA8004C */  lw         $t0, 0x4C($sp)
    /* 131CC 800125CC 8FA90050 */  lw         $t1, 0x50($sp)
    /* 131D0 800125D0 8FAA0054 */  lw         $t2, 0x54($sp)
    /* 131D4 800125D4 3C04800B */  lui        $a0, %hi(D_800ACBC8)
    /* 131D8 800125D8 A3AE001C */  sb         $t6, 0x1C($sp)
    /* 131DC 800125DC 8C84CBC8 */  lw         $a0, %lo(D_800ACBC8)($a0)
    /* 131E0 800125E0 27A5001C */  addiu      $a1, $sp, 0x1C
    /* 131E4 800125E4 AFAF0020 */  sw         $t7, 0x20($sp)
    /* 131E8 800125E8 AFB80024 */  sw         $t8, 0x24($sp)
    /* 131EC 800125EC AFB90028 */  sw         $t9, 0x28($sp)
    /* 131F0 800125F0 AFA8002C */  sw         $t0, 0x2C($sp)
    /* 131F4 800125F4 AFA90030 */  sw         $t1, 0x30($sp)
    /* 131F8 800125F8 0C002BA6 */  jal        queuePush
    /* 131FC 800125FC AFAA0034 */   sw        $t2, 0x34($sp)
  .L80012600:
    /* 13200 80012600 0C0053A7 */  jal        interruptsEnable
    /* 13204 80012604 8FA40018 */   lw        $a0, 0x18($sp)
    /* 13208 80012608 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 1320C 8001260C 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 13210 80012610 03E00008 */  jr         $ra
    /* 13214 80012614 00000000 */   nop
endlabel assetQueueAsync

/* queueLoadFile(void **out, file id): load a whole ROM file through the asset thread. */
glabel queueLoadFile
    /* 13218 80012618 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 1321C 8001261C 00A03825 */  or         $a3, $a1, $zero
    /* 13220 80012620 3C05800B */  lui        $a1, %hi(D_800AE270)
    /* 13224 80012624 24A5E270 */  addiu      $a1, $a1, %lo(D_800AE270)
    /* 13228 80012628 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1322C 8001262C AFA40018 */  sw         $a0, 0x18($sp)
    /* 13230 80012630 8FAF0018 */  lw         $t7, 0x18($sp)
    /* 13234 80012634 240E0001 */  addiu      $t6, $zero, 0x1
    /* 13238 80012638 3C04800B */  lui        $a0, %hi(D_800ACB48)
    /* 1323C 8001263C A0AE0000 */  sb         $t6, 0x0($a1)
    /* 13240 80012640 A0A00001 */  sb         $zero, 0x1($a1)
    /* 13244 80012644 ACA70004 */  sw         $a3, 0x4($a1)
    /* 13248 80012648 2484CB48 */  addiu      $a0, $a0, %lo(D_800ACB48)
    /* 1324C 8001264C 00003025 */  or         $a2, $zero, $zero
    /* 13250 80012650 0C01F46C */  jal        osSendMesg
    /* 13254 80012654 ACAF0008 */   sw        $t7, 0x8($a1)
    /* 13258 80012658 3C04800B */  lui        $a0, %hi(D_800ACB98)
    /* 1325C 8001265C 2484CB98 */  addiu      $a0, $a0, %lo(D_800ACB98)
    /* 13260 80012660 00002825 */  or         $a1, $zero, $zero
    /* 13264 80012664 0C01F4C0 */  jal        osRecvMesg
    /* 13268 80012668 24060001 */   addiu     $a2, $zero, 0x1
    /* 1326C 8001266C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 13270 80012670 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 13274 80012674 03E00008 */  jr         $ra
    /* 13278 80012678 00000000 */   nop
endlabel queueLoadFile

/* Loads a whole file to a given address through the asset thread. */
glabel queueLoadFileTo
    /* 1327C 8001267C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 13280 80012680 00A03825 */  or         $a3, $a1, $zero
    /* 13284 80012684 3C05800B */  lui        $a1, %hi(D_800AE270)
    /* 13288 80012688 24A5E270 */  addiu      $a1, $a1, %lo(D_800AE270)
    /* 1328C 8001268C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 13290 80012690 AFA40018 */  sw         $a0, 0x18($sp)
    /* 13294 80012694 24020001 */  addiu      $v0, $zero, 0x1
    /* 13298 80012698 8FAE0018 */  lw         $t6, 0x18($sp)
    /* 1329C 8001269C 3C04800B */  lui        $a0, %hi(D_800ACB48)
    /* 132A0 800126A0 A0A20000 */  sb         $v0, 0x0($a1)
    /* 132A4 800126A4 A0A20001 */  sb         $v0, 0x1($a1)
    /* 132A8 800126A8 ACA70004 */  sw         $a3, 0x4($a1)
    /* 132AC 800126AC 2484CB48 */  addiu      $a0, $a0, %lo(D_800ACB48)
    /* 132B0 800126B0 00003025 */  or         $a2, $zero, $zero
    /* 132B4 800126B4 0C01F46C */  jal        osSendMesg
    /* 132B8 800126B8 ACAE0008 */   sw        $t6, 0x8($a1)
    /* 132BC 800126BC 3C04800B */  lui        $a0, %hi(D_800ACB98)
    /* 132C0 800126C0 2484CB98 */  addiu      $a0, $a0, %lo(D_800ACB98)
    /* 132C4 800126C4 00002825 */  or         $a1, $zero, $zero
    /* 132C8 800126C8 0C01F4C0 */  jal        osRecvMesg
    /* 132CC 800126CC 24060001 */   addiu     $a2, $zero, 0x1
    /* 132D0 800126D0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 132D4 800126D4 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 132D8 800126D8 03E00008 */  jr         $ra
    /* 132DC 800126DC 00000000 */   nop
endlabel queueLoadFileTo

/* Reads part of a file through the asset thread. */
glabel queueReadFilePart
    /* 132E0 800126E0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 132E4 800126E4 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 132E8 800126E8 3C05800B */  lui        $a1, %hi(D_800AE270)
    /* 132EC 800126EC 24A5E270 */  addiu      $a1, $a1, %lo(D_800AE270)
    /* 132F0 800126F0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 132F4 800126F4 AFA40018 */  sw         $a0, 0x18($sp)
    /* 132F8 800126F8 AFA60020 */  sw         $a2, 0x20($sp)
    /* 132FC 800126FC 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 13300 80012700 8FB90018 */  lw         $t9, 0x18($sp)
    /* 13304 80012704 8FA80020 */  lw         $t0, 0x20($sp)
    /* 13308 80012708 240E0001 */  addiu      $t6, $zero, 0x1
    /* 1330C 8001270C 240F0002 */  addiu      $t7, $zero, 0x2
    /* 13310 80012710 3C04800B */  lui        $a0, %hi(D_800ACB48)
    /* 13314 80012714 A0AE0000 */  sb         $t6, 0x0($a1)
    /* 13318 80012718 A0AF0001 */  sb         $t7, 0x1($a1)
    /* 1331C 8001271C ACA7000C */  sw         $a3, 0xC($a1)
    /* 13320 80012720 2484CB48 */  addiu      $a0, $a0, %lo(D_800ACB48)
    /* 13324 80012724 00003025 */  or         $a2, $zero, $zero
    /* 13328 80012728 ACB80004 */  sw         $t8, 0x4($a1)
    /* 1332C 8001272C ACB90008 */  sw         $t9, 0x8($a1)
    /* 13330 80012730 0C01F46C */  jal        osSendMesg
    /* 13334 80012734 ACA80010 */   sw        $t0, 0x10($a1)
    /* 13338 80012738 3C04800B */  lui        $a0, %hi(D_800ACB98)
    /* 1333C 8001273C 2484CB98 */  addiu      $a0, $a0, %lo(D_800ACB98)
    /* 13340 80012740 00002825 */  or         $a1, $zero, $zero
    /* 13344 80012744 0C01F4C0 */  jal        osRecvMesg
    /* 13348 80012748 24060001 */   addiu     $a2, $zero, 0x1
    /* 1334C 8001274C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 13350 80012750 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 13354 80012754 03E00008 */  jr         $ra
    /* 13358 80012758 00000000 */   nop
endlabel queueReadFilePart

/* Creates an object on the asset thread. */
glabel queueSetupObject
    /* 1335C 8001275C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 13360 80012760 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 13364 80012764 3C05800B */  lui        $a1, %hi(D_800AE270)
    /* 13368 80012768 24A5E270 */  addiu      $a1, $a1, %lo(D_800AE270)
    /* 1336C 8001276C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 13370 80012770 AFA40018 */  sw         $a0, 0x18($sp)
    /* 13374 80012774 AFA60020 */  sw         $a2, 0x20($sp)
    /* 13378 80012778 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 1337C 8001277C 8FB90020 */  lw         $t9, 0x20($sp)
    /* 13380 80012780 8FA80028 */  lw         $t0, 0x28($sp)
    /* 13384 80012784 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 13388 80012788 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 1338C 8001278C 8FAB0018 */  lw         $t3, 0x18($sp)
    /* 13390 80012790 240E0001 */  addiu      $t6, $zero, 0x1
    /* 13394 80012794 240F0004 */  addiu      $t7, $zero, 0x4
    /* 13398 80012798 3C04800B */  lui        $a0, %hi(D_800ACB48)
    /* 1339C 8001279C A0AE0000 */  sb         $t6, 0x0($a1)
    /* 133A0 800127A0 A0AF0001 */  sb         $t7, 0x1($a1)
    /* 133A4 800127A4 ACA70024 */  sw         $a3, 0x24($a1)
    /* 133A8 800127A8 2484CB48 */  addiu      $a0, $a0, %lo(D_800ACB48)
    /* 133AC 800127AC 00003025 */  or         $a2, $zero, $zero
    /* 133B0 800127B0 ACB80018 */  sw         $t8, 0x18($a1)
    /* 133B4 800127B4 ACB9001C */  sw         $t9, 0x1C($a1)
    /* 133B8 800127B8 ACA80020 */  sw         $t0, 0x20($a1)
    /* 133BC 800127BC ACA90014 */  sw         $t1, 0x14($a1)
    /* 133C0 800127C0 ACAA0028 */  sw         $t2, 0x28($a1)
    /* 133C4 800127C4 0C01F46C */  jal        osSendMesg
    /* 133C8 800127C8 ACAB0008 */   sw        $t3, 0x8($a1)
    /* 133CC 800127CC 3C04800B */  lui        $a0, %hi(D_800ACB98)
    /* 133D0 800127D0 2484CB98 */  addiu      $a0, $a0, %lo(D_800ACB98)
    /* 133D4 800127D4 00002825 */  or         $a1, $zero, $zero
    /* 133D8 800127D8 0C01F4C0 */  jal        osRecvMesg
    /* 133DC 800127DC 24060001 */   addiu     $a2, $zero, 0x1
    /* 133E0 800127E0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 133E4 800127E4 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 133E8 800127E8 03E00008 */  jr         $ra
    /* 133EC 800127EC 00000000 */   nop
endlabel queueSetupObject

/* Loads a texture on the asset thread. */
glabel queueLoadTexture
    /* 133F0 800127F0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 133F4 800127F4 00A03825 */  or         $a3, $a1, $zero
    /* 133F8 800127F8 3C05800B */  lui        $a1, %hi(D_800AE270)
    /* 133FC 800127FC 24A5E270 */  addiu      $a1, $a1, %lo(D_800AE270)
    /* 13400 80012800 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 13404 80012804 AFA40018 */  sw         $a0, 0x18($sp)
    /* 13408 80012808 8FB80018 */  lw         $t8, 0x18($sp)
    /* 1340C 8001280C 240E0001 */  addiu      $t6, $zero, 0x1
    /* 13410 80012810 240F0003 */  addiu      $t7, $zero, 0x3
    /* 13414 80012814 3C04800B */  lui        $a0, %hi(D_800ACB48)
    /* 13418 80012818 A0AE0000 */  sb         $t6, 0x0($a1)
    /* 1341C 8001281C A0AF0001 */  sb         $t7, 0x1($a1)
    /* 13420 80012820 ACA70004 */  sw         $a3, 0x4($a1)
    /* 13424 80012824 2484CB48 */  addiu      $a0, $a0, %lo(D_800ACB48)
    /* 13428 80012828 00003025 */  or         $a2, $zero, $zero
    /* 1342C 8001282C 0C01F46C */  jal        osSendMesg
    /* 13430 80012830 ACB80008 */   sw        $t8, 0x8($a1)
    /* 13434 80012834 3C04800B */  lui        $a0, %hi(D_800ACB98)
    /* 13438 80012838 2484CB98 */  addiu      $a0, $a0, %lo(D_800ACB98)
    /* 1343C 8001283C 00002825 */  or         $a1, $zero, $zero
    /* 13440 80012840 0C01F4C0 */  jal        osRecvMesg
    /* 13444 80012844 24060001 */   addiu     $a2, $zero, 0x1
    /* 13448 80012848 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 1344C 8001284C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 13450 80012850 03E00008 */  jr         $ra
    /* 13454 80012854 00000000 */   nop
endlabel queueLoadTexture

/* Loads a DLL on the asset thread. */
glabel queueLoadDll
    /* 13458 80012858 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 1345C 8001285C 00A03825 */  or         $a3, $a1, $zero
    /* 13460 80012860 3C05800B */  lui        $a1, %hi(D_800AE270)
    /* 13464 80012864 24A5E270 */  addiu      $a1, $a1, %lo(D_800AE270)
    /* 13468 80012868 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1346C 8001286C AFA40018 */  sw         $a0, 0x18($sp)
    /* 13470 80012870 AFA60020 */  sw         $a2, 0x20($sp)
    /* 13474 80012874 8FB80018 */  lw         $t8, 0x18($sp)
    /* 13478 80012878 8FB90020 */  lw         $t9, 0x20($sp)
    /* 1347C 8001287C 240E0001 */  addiu      $t6, $zero, 0x1
    /* 13480 80012880 240F0005 */  addiu      $t7, $zero, 0x5
    /* 13484 80012884 3C04800B */  lui        $a0, %hi(D_800ACB48)
    /* 13488 80012888 A0AE0000 */  sb         $t6, 0x0($a1)
    /* 1348C 8001288C A0AF0001 */  sb         $t7, 0x1($a1)
    /* 13490 80012890 ACA70004 */  sw         $a3, 0x4($a1)
    /* 13494 80012894 2484CB48 */  addiu      $a0, $a0, %lo(D_800ACB48)
    /* 13498 80012898 00003025 */  or         $a2, $zero, $zero
    /* 1349C 8001289C ACB80008 */  sw         $t8, 0x8($a1)
    /* 134A0 800128A0 0C01F46C */  jal        osSendMesg
    /* 134A4 800128A4 ACB9000C */   sw        $t9, 0xC($a1)
    /* 134A8 800128A8 3C04800B */  lui        $a0, %hi(D_800ACB98)
    /* 134AC 800128AC 2484CB98 */  addiu      $a0, $a0, %lo(D_800ACB98)
    /* 134B0 800128B0 00002825 */  or         $a1, $zero, $zero
    /* 134B4 800128B4 0C01F4C0 */  jal        osRecvMesg
    /* 134B8 800128B8 24060001 */   addiu     $a2, $zero, 0x1
    /* 134BC 800128BC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 134C0 800128C0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 134C4 800128C4 03E00008 */  jr         $ra
    /* 134C8 800128C8 00000000 */   nop
endlabel queueLoadDll

/* Loads a model on the asset thread. */
glabel queueLoadModel
    /* 134CC 800128CC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 134D0 800128D0 00A03825 */  or         $a3, $a1, $zero
    /* 134D4 800128D4 3C05800B */  lui        $a1, %hi(D_800AE270)
    /* 134D8 800128D8 24A5E270 */  addiu      $a1, $a1, %lo(D_800AE270)
    /* 134DC 800128DC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 134E0 800128E0 AFA40018 */  sw         $a0, 0x18($sp)
    /* 134E4 800128E4 AFA60020 */  sw         $a2, 0x20($sp)
    /* 134E8 800128E8 8FB80018 */  lw         $t8, 0x18($sp)
    /* 134EC 800128EC 8FB90020 */  lw         $t9, 0x20($sp)
    /* 134F0 800128F0 240E0001 */  addiu      $t6, $zero, 0x1
    /* 134F4 800128F4 240F0006 */  addiu      $t7, $zero, 0x6
    /* 134F8 800128F8 3C04800B */  lui        $a0, %hi(D_800ACB48)
    /* 134FC 800128FC A0AE0000 */  sb         $t6, 0x0($a1)
    /* 13500 80012900 A0AF0001 */  sb         $t7, 0x1($a1)
    /* 13504 80012904 ACA70004 */  sw         $a3, 0x4($a1)
    /* 13508 80012908 2484CB48 */  addiu      $a0, $a0, %lo(D_800ACB48)
    /* 1350C 8001290C 00003025 */  or         $a2, $zero, $zero
    /* 13510 80012910 ACB80008 */  sw         $t8, 0x8($a1)
    /* 13514 80012914 0C01F46C */  jal        osSendMesg
    /* 13518 80012918 ACB9000C */   sw        $t9, 0xC($a1)
    /* 1351C 8001291C 3C04800B */  lui        $a0, %hi(D_800ACB98)
    /* 13520 80012920 2484CB98 */  addiu      $a0, $a0, %lo(D_800ACB98)
    /* 13524 80012924 00002825 */  or         $a1, $zero, $zero
    /* 13528 80012928 0C01F4C0 */  jal        osRecvMesg
    /* 1352C 8001292C 24060001 */   addiu     $a2, $zero, 0x1
    /* 13530 80012930 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 13534 80012934 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 13538 80012938 03E00008 */  jr         $ra
    /* 1353C 8001293C 00000000 */   nop
endlabel queueLoadModel

/* Loads an animation on the asset thread. */
glabel queueLoadAnim
    /* 13540 80012940 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 13544 80012944 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 13548 80012948 3C05800B */  lui        $a1, %hi(D_800AE270)
    /* 1354C 8001294C 24A5E270 */  addiu      $a1, $a1, %lo(D_800AE270)
    /* 13550 80012950 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 13554 80012954 AFA40018 */  sw         $a0, 0x18($sp)
    /* 13558 80012958 AFA60020 */  sw         $a2, 0x20($sp)
    /* 1355C 8001295C 87B8001E */  lh         $t8, 0x1E($sp)
    /* 13560 80012960 8FB90018 */  lw         $t9, 0x18($sp)
    /* 13564 80012964 87A80022 */  lh         $t0, 0x22($sp)
    /* 13568 80012968 8FA90028 */  lw         $t1, 0x28($sp)
    /* 1356C 8001296C 240E0001 */  addiu      $t6, $zero, 0x1
    /* 13570 80012970 240F0007 */  addiu      $t7, $zero, 0x7
    /* 13574 80012974 3C04800B */  lui        $a0, %hi(D_800ACB48)
    /* 13578 80012978 A0AE0000 */  sb         $t6, 0x0($a1)
    /* 1357C 8001297C A0AF0001 */  sb         $t7, 0x1($a1)
    /* 13580 80012980 ACA70020 */  sw         $a3, 0x20($a1)
    /* 13584 80012984 2484CB48 */  addiu      $a0, $a0, %lo(D_800ACB48)
    /* 13588 80012988 00003025 */  or         $a2, $zero, $zero
    /* 1358C 8001298C ACB80004 */  sw         $t8, 0x4($a1)
    /* 13590 80012990 ACB90008 */  sw         $t9, 0x8($a1)
    /* 13594 80012994 ACA8000C */  sw         $t0, 0xC($a1)
    /* 13598 80012998 0C01F46C */  jal        osSendMesg
    /* 1359C 8001299C ACA90024 */   sw        $t1, 0x24($a1)
    /* 135A0 800129A0 3C04800B */  lui        $a0, %hi(D_800ACB98)
    /* 135A4 800129A4 2484CB98 */  addiu      $a0, $a0, %lo(D_800ACB98)
    /* 135A8 800129A8 00002825 */  or         $a1, $zero, $zero
    /* 135AC 800129AC 0C01F4C0 */  jal        osRecvMesg
    /* 135B0 800129B0 24060001 */   addiu     $a2, $zero, 0x1
    /* 135B4 800129B4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 135B8 800129B8 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 135BC 800129BC 03E00008 */  jr         $ra
    /* 135C0 800129C0 00000000 */   nop
endlabel queueLoadAnim

/* flag: mapUpdateObjects creates objects through the asset queue */
glabel assetGetAsyncObjects
    /* 135C4 800129C4 3C02800B */  lui        $v0, %hi(D_800AE29C)
    /* 135C8 800129C8 9042E29C */  lbu        $v0, %lo(D_800AE29C)($v0)
    /* 135CC 800129CC 03E00008 */  jr         $ra
    /* 135D0 800129D0 00000000 */   nop
endlabel assetGetAsyncObjects

/* sets the flag for creating objects through the asset queue; no caller */
glabel assetSetAsyncObjects
    /* 135D4 800129D4 3C01800B */  lui        $at, %hi(D_800AE29C)
    /* 135D8 800129D8 A024E29C */  sb         $a0, %lo(D_800AE29C)($at)
    /* 135DC 800129DC 03E00008 */  jr         $ra
    /* 135E0 800129E0 00000000 */   nop
endlabel assetSetAsyncObjects

/* Collects finished loads and wakes the asset thread if work is waiting. */
glabel assetTick
    /* 135E4 800129E4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 135E8 800129E8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 135EC 800129EC 0C00539C */  jal        interruptsDisable
    /* 135F0 800129F0 00000000 */   nop
    /* 135F4 800129F4 0C004A93 */  jal        assetCollectFinished
    /* 135F8 800129F8 AFA20018 */   sw        $v0, 0x18($sp)
    /* 135FC 800129FC 3C0E800B */  lui        $t6, %hi(D_800ACBC8)
    /* 13600 80012A00 8DCECBC8 */  lw         $t6, %lo(D_800ACBC8)($t6)
    /* 13604 80012A04 3C04800B */  lui        $a0, %hi(D_800ACB48)
    /* 13608 80012A08 2484CB48 */  addiu      $a0, $a0, %lo(D_800ACB48)
    /* 1360C 80012A0C 85C20000 */  lh         $v0, 0x0($t6)
    /* 13610 80012A10 10400008 */  beqz       $v0, .L80012A34
    /* 13614 80012A14 00000000 */   nop
    /* 13618 80012A18 8C8F0008 */  lw         $t7, 0x8($a0)
    /* 1361C 80012A1C 3C05800B */  lui        $a1, %hi(D_800AE240)
    /* 13620 80012A20 24A5E240 */  addiu      $a1, $a1, %lo(D_800AE240)
    /* 13624 80012A24 15E00003 */  bnez       $t7, .L80012A34
    /* 13628 80012A28 00003025 */   or        $a2, $zero, $zero
    /* 1362C 80012A2C 0C01F46C */  jal        osSendMesg
    /* 13630 80012A30 A0A00000 */   sb        $zero, 0x0($a1)
  .L80012A34:
    /* 13634 80012A34 0C0053A7 */  jal        interruptsEnable
    /* 13638 80012A38 8FA40018 */   lw        $a0, 0x18($sp)
    /* 1363C 80012A3C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 13640 80012A40 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 13644 80012A44 03E00008 */  jr         $ra
    /* 13648 80012A48 00000000 */   nop
endlabel assetTick

/* Hands the results of finished loads to whoever asked for them. */
glabel assetCollectFinished
    /* 1364C 80012A4C 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 13650 80012A50 AFB00014 */  sw         $s0, 0x14($sp)
    /* 13654 80012A54 3C10800B */  lui        $s0, %hi(D_800ACB68)
    /* 13658 80012A58 2610CB68 */  addiu      $s0, $s0, %lo(D_800ACB68)
    /* 1365C 80012A5C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 13660 80012A60 AFB10018 */  sw         $s1, 0x18($sp)
    /* 13664 80012A64 02002025 */  or         $a0, $s0, $zero
    /* 13668 80012A68 00002825 */  or         $a1, $zero, $zero
    /* 1366C 80012A6C 0C01F4C0 */  jal        osRecvMesg
    /* 13670 80012A70 00003025 */   or        $a2, $zero, $zero
    /* 13674 80012A74 2411FFFF */  addiu      $s1, $zero, -0x1
    /* 13678 80012A78 10510006 */  beq        $v0, $s1, .L80012A94
    /* 1367C 80012A7C 02002025 */   or        $a0, $s0, $zero
  .L80012A80:
    /* 13680 80012A80 00002825 */  or         $a1, $zero, $zero
    /* 13684 80012A84 0C01F4C0 */  jal        osRecvMesg
    /* 13688 80012A88 00003025 */   or        $a2, $zero, $zero
    /* 1368C 80012A8C 5451FFFC */  bnel       $v0, $s1, .L80012A80
    /* 13690 80012A90 02002025 */   or        $a0, $s0, $zero
  .L80012A94:
    /* 13694 80012A94 3C11800B */  lui        $s1, %hi(D_800AE1D0)
    /* 13698 80012A98 2631E1D0 */  addiu      $s1, $s1, %lo(D_800AE1D0)
    /* 1369C 80012A9C 8E240000 */  lw         $a0, 0x0($s1)
    /* 136A0 80012AA0 27B00024 */  addiu      $s0, $sp, 0x24
    /* 136A4 80012AA4 848E0000 */  lh         $t6, 0x0($a0)
    /* 136A8 80012AA8 51C00026 */  beql       $t6, $zero, .L80012B44
    /* 136AC 80012AAC 8FBF001C */   lw        $ra, 0x1C($sp)
  .L80012AB0:
    /* 136B0 80012AB0 0C002C49 */  jal        stackPop
    /* 136B4 80012AB4 02002825 */   or        $a1, $s0, $zero
    /* 136B8 80012AB8 93AF0024 */  lbu        $t7, 0x24($sp)
    /* 136BC 80012ABC 2DE10007 */  sltiu      $at, $t7, 0x7
    /* 136C0 80012AC0 1020001B */  beqz       $at, .L80012B30
    /* 136C4 80012AC4 000F7880 */   sll       $t7, $t7, 2
    /* 136C8 80012AC8 3C01800A */  lui        $at, %hi(jtbl_800990B8)
    /* 136CC 80012ACC 002F0821 */  addu       $at, $at, $t7
    /* 136D0 80012AD0 8C2F90B8 */  lw         $t7, %lo(jtbl_800990B8)($at)
    /* 136D4 80012AD4 01E00008 */  jr         $t7
    /* 136D8 80012AD8 00000000 */   nop
  jlabel .L80012ADC
    /* 136DC 80012ADC 8FA40028 */  lw         $a0, 0x28($sp)
    /* 136E0 80012AE0 0C0086A1 */  jal        objFinishCreate
    /* 136E4 80012AE4 8FA5002C */   lw        $a1, 0x2C($sp)
    /* 136E8 80012AE8 10000012 */  b          .L80012B34
    /* 136EC 80012AEC 8E240000 */   lw        $a0, 0x0($s1)
  jlabel .L80012AF0
    /* 136F0 80012AF0 8FB80028 */  lw         $t8, 0x28($sp)
    /* 136F4 80012AF4 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 136F8 80012AF8 5300000E */  beql       $t8, $zero, .L80012B34
    /* 136FC 80012AFC 8E240000 */   lw        $a0, 0x0($s1)
    /* 13700 80012B00 1000000B */  b          .L80012B30
    /* 13704 80012B04 AF190000 */   sw        $t9, 0x0($t8)
  jlabel .L80012B08
    /* 13708 80012B08 8FA40028 */  lw         $a0, 0x28($sp)
    /* 1370C 80012B0C 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 13710 80012B10 8FA60030 */  lw         $a2, 0x30($sp)
    /* 13714 80012B14 0C012409 */  jal        blockAdd
    /* 13718 80012B18 8FA70034 */   lw        $a3, 0x34($sp)
    /* 1371C 80012B1C 10000005 */  b          .L80012B34
    /* 13720 80012B20 8E240000 */   lw        $a0, 0x0($s1)
  jlabel .L80012B24
    /* 13724 80012B24 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 13728 80012B28 8FA90028 */  lw         $t1, 0x28($sp)
    /* 1372C 80012B2C AD280000 */  sw         $t0, 0x0($t1)
  jlabel .L80012B30
    /* 13730 80012B30 8E240000 */  lw         $a0, 0x0($s1)
  .L80012B34:
    /* 13734 80012B34 848A0000 */  lh         $t2, 0x0($a0)
    /* 13738 80012B38 1540FFDD */  bnez       $t2, .L80012AB0
    /* 1373C 80012B3C 00000000 */   nop
    /* 13740 80012B40 8FBF001C */  lw         $ra, 0x1C($sp)
  .L80012B44:
    /* 13744 80012B44 8FB00014 */  lw         $s0, 0x14($sp)
    /* 13748 80012B48 8FB10018 */  lw         $s1, 0x18($sp)
    /* 1374C 80012B4C 03E00008 */  jr         $ra
    /* 13750 80012B50 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel assetCollectFinished

/* Removes waiting loads of one type from the queue. */
glabel assetCancelQueued
    /* 13754 80012B54 27BDFFA8 */  addiu      $sp, $sp, -0x58
    /* 13758 80012B58 AFB50028 */  sw         $s5, 0x28($sp)
    /* 1375C 80012B5C AFB30020 */  sw         $s3, 0x20($sp)
    /* 13760 80012B60 00809825 */  or         $s3, $a0, $zero
    /* 13764 80012B64 00A0A825 */  or         $s5, $a1, $zero
    /* 13768 80012B68 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 1376C 80012B6C AFB40024 */  sw         $s4, 0x24($sp)
    /* 13770 80012B70 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 13774 80012B74 AFB10018 */  sw         $s1, 0x18($sp)
    /* 13778 80012B78 AFB00014 */  sw         $s0, 0x14($sp)
    /* 1377C 80012B7C 0C00539C */  jal        interruptsDisable
    /* 13780 80012B80 00000000 */   nop
    /* 13784 80012B84 0C004A93 */  jal        assetCollectFinished
    /* 13788 80012B88 AFA20038 */   sw        $v0, 0x38($sp)
    /* 1378C 80012B8C 3C12800B */  lui        $s2, %hi(D_800AD6C0)
    /* 13790 80012B90 2652D6C0 */  addiu      $s2, $s2, %lo(D_800AD6C0)
    /* 13794 80012B94 3C05800B */  lui        $a1, %hi(D_800AD6D0)
    /* 13798 80012B98 24A5D6D0 */  addiu      $a1, $a1, %lo(D_800AD6D0)
    /* 1379C 80012B9C 02402025 */  or         $a0, $s2, $zero
    /* 137A0 80012BA0 24060064 */  addiu      $a2, $zero, 0x64
    /* 137A4 80012BA4 0C002B7C */  jal        queueInit
    /* 137A8 80012BA8 2407001C */   addiu     $a3, $zero, 0x1C
    /* 137AC 80012BAC 3C11800B */  lui        $s1, %hi(D_800ACBC8)
    /* 137B0 80012BB0 2631CBC8 */  addiu      $s1, $s1, %lo(D_800ACBC8)
    /* 137B4 80012BB4 0C002BFE */  jal        queueIsEmpty
    /* 137B8 80012BB8 8E240000 */   lw        $a0, 0x0($s1)
    /* 137BC 80012BBC 14400019 */  bnez       $v0, .L80012C24
    /* 137C0 80012BC0 24140004 */   addiu     $s4, $zero, 0x4
    /* 137C4 80012BC4 27B0003C */  addiu      $s0, $sp, 0x3C
    /* 137C8 80012BC8 8E240000 */  lw         $a0, 0x0($s1)
  .L80012BCC:
    /* 137CC 80012BCC 0C002BC3 */  jal        queuePop
    /* 137D0 80012BD0 02002825 */   or        $a1, $s0, $zero
    /* 137D4 80012BD4 93AE003C */  lbu        $t6, 0x3C($sp)
    /* 137D8 80012BD8 02402025 */  or         $a0, $s2, $zero
    /* 137DC 80012BDC 126E0005 */  beq        $s3, $t6, .L80012BF4
    /* 137E0 80012BE0 00000000 */   nop
    /* 137E4 80012BE4 0C002BA6 */  jal        queuePush
    /* 137E8 80012BE8 02002825 */   or        $a1, $s0, $zero
    /* 137EC 80012BEC 10000009 */  b          .L80012C14
    /* 137F0 80012BF0 00000000 */   nop
  .L80012BF4:
    /* 137F4 80012BF4 16740007 */  bne        $s3, $s4, .L80012C14
    /* 137F8 80012BF8 8FA20044 */   lw        $v0, 0x44($sp)
    /* 137FC 80012BFC 8C4F0014 */  lw         $t7, 0x14($v0)
    /* 13800 80012C00 02402025 */  or         $a0, $s2, $zero
    /* 13804 80012C04 12AF0003 */  beq        $s5, $t7, .L80012C14
    /* 13808 80012C08 00000000 */   nop
    /* 1380C 80012C0C 0C002BA6 */  jal        queuePush
    /* 13810 80012C10 02002825 */   or        $a1, $s0, $zero
  .L80012C14:
    /* 13814 80012C14 0C002BFE */  jal        queueIsEmpty
    /* 13818 80012C18 8E240000 */   lw        $a0, 0x0($s1)
    /* 1381C 80012C1C 5040FFEB */  beql       $v0, $zero, .L80012BCC
    /* 13820 80012C20 8E240000 */   lw        $a0, 0x0($s1)
  .L80012C24:
    /* 13824 80012C24 3C18800B */  lui        $t8, %hi(D_800AD6C0)
    /* 13828 80012C28 8718D6C0 */  lh         $t8, %lo(D_800AD6C0)($t8)
    /* 1382C 80012C2C 8E390000 */  lw         $t9, 0x0($s1)
    /* 13830 80012C30 3C08800B */  lui        $t0, %hi(D_800AD6C8)
    /* 13834 80012C34 3C0A800B */  lui        $t2, %hi(D_800AD6CA)
    /* 13838 80012C38 A7380000 */  sh         $t8, 0x0($t9)
    /* 1383C 80012C3C 8E290000 */  lw         $t1, 0x0($s1)
    /* 13840 80012C40 8508D6C8 */  lh         $t0, %lo(D_800AD6C8)($t0)
    /* 13844 80012C44 3C0C800B */  lui        $t4, %hi(D_800AD6C6)
    /* 13848 80012C48 3C06800B */  lui        $a2, %hi(D_800AD6C2)
    /* 1384C 80012C4C A5280008 */  sh         $t0, 0x8($t1)
    /* 13850 80012C50 8E2B0000 */  lw         $t3, 0x0($s1)
    /* 13854 80012C54 854AD6CA */  lh         $t2, %lo(D_800AD6CA)($t2)
    /* 13858 80012C58 3C04800B */  lui        $a0, %hi(D_800AD6CC)
    /* 1385C 80012C5C A56A000A */  sh         $t2, 0xA($t3)
    /* 13860 80012C60 8E2D0000 */  lw         $t5, 0x0($s1)
    /* 13864 80012C64 858CD6C6 */  lh         $t4, %lo(D_800AD6C6)($t4)
    /* 13868 80012C68 A5AC0006 */  sh         $t4, 0x6($t5)
    /* 1386C 80012C6C 84C6D6C2 */  lh         $a2, %lo(D_800AD6C2)($a2)
    /* 13870 80012C70 8E2E0000 */  lw         $t6, 0x0($s1)
    /* 13874 80012C74 8C84D6CC */  lw         $a0, %lo(D_800AD6CC)($a0)
    /* 13878 80012C78 000678C0 */  sll        $t7, $a2, 3
    /* 1387C 80012C7C 01E67823 */  subu       $t7, $t7, $a2
    /* 13880 80012C80 000F3080 */  sll        $a2, $t7, 2
    /* 13884 80012C84 0C01F140 */  jal        bcopy
    /* 13888 80012C88 8DC5000C */   lw        $a1, 0xC($t6)
    /* 1388C 80012C8C 3C18800B */  lui        $t8, %hi(D_800AE29D)
    /* 13890 80012C90 9318E29D */  lbu        $t8, %lo(D_800AE29D)($t8)
    /* 13894 80012C94 3C19800B */  lui        $t9, %hi(D_800AE29E)
    /* 13898 80012C98 1300000F */  beqz       $t8, .L80012CD8
    /* 1389C 80012C9C 00000000 */   nop
    /* 138A0 80012CA0 9339E29E */  lbu        $t9, %lo(D_800AE29E)($t9)
    /* 138A4 80012CA4 1679000C */  bne        $s3, $t9, .L80012CD8
    /* 138A8 80012CA8 00000000 */   nop
    /* 138AC 80012CAC 0C0053A7 */  jal        interruptsEnable
    /* 138B0 80012CB0 8FA40038 */   lw        $a0, 0x38($sp)
    /* 138B4 80012CB4 3C04800B */  lui        $a0, %hi(D_800ACB68)
    /* 138B8 80012CB8 2484CB68 */  addiu      $a0, $a0, %lo(D_800ACB68)
    /* 138BC 80012CBC 00002825 */  or         $a1, $zero, $zero
    /* 138C0 80012CC0 0C01F4C0 */  jal        osRecvMesg
    /* 138C4 80012CC4 24060001 */   addiu     $a2, $zero, 0x1
    /* 138C8 80012CC8 0C00539C */  jal        interruptsDisable
    /* 138CC 80012CCC 00000000 */   nop
    /* 138D0 80012CD0 0C004A93 */  jal        assetCollectFinished
    /* 138D4 80012CD4 AFA20038 */   sw        $v0, 0x38($sp)
  .L80012CD8:
    /* 138D8 80012CD8 0C0053A7 */  jal        interruptsEnable
    /* 138DC 80012CDC 8FA40038 */   lw        $a0, 0x38($sp)
    /* 138E0 80012CE0 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 138E4 80012CE4 8FB00014 */  lw         $s0, 0x14($sp)
    /* 138E8 80012CE8 8FB10018 */  lw         $s1, 0x18($sp)
    /* 138EC 80012CEC 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 138F0 80012CF0 8FB30020 */  lw         $s3, 0x20($sp)
    /* 138F4 80012CF4 8FB40024 */  lw         $s4, 0x24($sp)
    /* 138F8 80012CF8 8FB50028 */  lw         $s5, 0x28($sp)
    /* 138FC 80012CFC 03E00008 */  jr         $ra
    /* 13900 80012D00 27BD0058 */   addiu     $sp, $sp, 0x58
endlabel assetCancelQueued

/* Puts a finished load on the result stack. */
glabel assetPushFinished
    /* 13904 80012D04 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 13908 80012D08 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1390C 80012D0C AFA40038 */  sw         $a0, 0x38($sp)
    /* 13910 80012D10 AFA5003C */  sw         $a1, 0x3C($sp)
    /* 13914 80012D14 AFA60040 */  sw         $a2, 0x40($sp)
    /* 13918 80012D18 AFA70044 */  sw         $a3, 0x44($sp)
    /* 1391C 80012D1C 0C00539C */  jal        interruptsDisable
    /* 13920 80012D20 00000000 */   nop
    /* 13924 80012D24 3C04800B */  lui        $a0, %hi(D_800AE1D0)
    /* 13928 80012D28 8C84E1D0 */  lw         $a0, %lo(D_800AE1D0)($a0)
    /* 1392C 80012D2C 00403025 */  or         $a2, $v0, $zero
    /* 13930 80012D30 8FB90038 */  lw         $t9, 0x38($sp)
    /* 13934 80012D34 848F0000 */  lh         $t7, 0x0($a0)
    /* 13938 80012D38 848E0002 */  lh         $t6, 0x2($a0)
    /* 1393C 80012D3C 27A50020 */  addiu      $a1, $sp, 0x20
    /* 13940 80012D40 25F80001 */  addiu      $t8, $t7, 0x1
    /* 13944 80012D44 11D8000D */  beq        $t6, $t8, .L80012D7C
    /* 13948 80012D48 00000000 */   nop
    /* 1394C 80012D4C 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 13950 80012D50 8FA90040 */  lw         $t1, 0x40($sp)
    /* 13954 80012D54 8FAA0044 */  lw         $t2, 0x44($sp)
    /* 13958 80012D58 8FAB0048 */  lw         $t3, 0x48($sp)
    /* 1395C 80012D5C A3B90020 */  sb         $t9, 0x20($sp)
    /* 13960 80012D60 AFA20034 */  sw         $v0, 0x34($sp)
    /* 13964 80012D64 AFA80024 */  sw         $t0, 0x24($sp)
    /* 13968 80012D68 AFA90028 */  sw         $t1, 0x28($sp)
    /* 1396C 80012D6C AFAA002C */  sw         $t2, 0x2C($sp)
    /* 13970 80012D70 0C002C2C */  jal        stackPush
    /* 13974 80012D74 AFAB0030 */   sw        $t3, 0x30($sp)
    /* 13978 80012D78 8FA60034 */  lw         $a2, 0x34($sp)
  .L80012D7C:
    /* 1397C 80012D7C 0C0053A7 */  jal        interruptsEnable
    /* 13980 80012D80 00C02025 */   or        $a0, $a2, $zero
    /* 13984 80012D84 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 13988 80012D88 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 1398C 80012D8C 03E00008 */  jr         $ra
    /* 13990 80012D90 00000000 */   nop
endlabel assetPushFinished

glabel assetThreadMain
    /* 13994 80012D94 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 13998 80012D98 AFB30020 */  sw         $s3, 0x20($sp)
    /* 1399C 80012D9C AFB2001C */  sw         $s2, 0x1C($sp)
    /* 139A0 80012DA0 3C12800B */  lui        $s2, %hi(D_800AE29D)
    /* 139A4 80012DA4 3C13800B */  lui        $s3, %hi(D_800ACB48)
    /* 139A8 80012DA8 2673CB48 */  addiu      $s3, $s3, %lo(D_800ACB48)
    /* 139AC 80012DAC 2652E29D */  addiu      $s2, $s2, %lo(D_800AE29D)
    /* 139B0 80012DB0 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 139B4 80012DB4 AFB10018 */  sw         $s1, 0x18($sp)
    /* 139B8 80012DB8 AFB00014 */  sw         $s0, 0x14($sp)
    /* 139BC 80012DBC AFA40038 */  sw         $a0, 0x38($sp)
    /* 139C0 80012DC0 A2400000 */  sb         $zero, 0x0($s2)
    /* 139C4 80012DC4 3C01800B */  lui        $at, %hi(D_800AE29E)
    /* 139C8 80012DC8 3C05800B */  lui        $a1, %hi(D_800ACB60)
    /* 139CC 80012DCC A020E29E */  sb         $zero, %lo(D_800AE29E)($at)
    /* 139D0 80012DD0 24A5CB60 */  addiu      $a1, $a1, %lo(D_800ACB60)
    /* 139D4 80012DD4 02602025 */  or         $a0, $s3, $zero
    /* 139D8 80012DD8 0C01F510 */  jal        osCreateMesgQueue
    /* 139DC 80012DDC 24060001 */   addiu     $a2, $zero, 0x1
    /* 139E0 80012DE0 3C04800B */  lui        $a0, %hi(D_800ACB68)
    /* 139E4 80012DE4 3C05800B */  lui        $a1, %hi(D_800ACB80)
    /* 139E8 80012DE8 24A5CB80 */  addiu      $a1, $a1, %lo(D_800ACB80)
    /* 139EC 80012DEC 2484CB68 */  addiu      $a0, $a0, %lo(D_800ACB68)
    /* 139F0 80012DF0 0C01F510 */  jal        osCreateMesgQueue
    /* 139F4 80012DF4 24060005 */   addiu     $a2, $zero, 0x5
    /* 139F8 80012DF8 3C04800B */  lui        $a0, %hi(D_800ACB98)
    /* 139FC 80012DFC 3C05800B */  lui        $a1, %hi(D_800ACBB0)
    /* 13A00 80012E00 24A5CBB0 */  addiu      $a1, $a1, %lo(D_800ACBB0)
    /* 13A04 80012E04 2484CB98 */  addiu      $a0, $a0, %lo(D_800ACB98)
    /* 13A08 80012E08 0C01F510 */  jal        osCreateMesgQueue
    /* 13A0C 80012E0C 24060001 */   addiu     $a2, $zero, 0x1
    /* 13A10 80012E10 24110001 */  addiu      $s1, $zero, 0x1
    /* 13A14 80012E14 27B00034 */  addiu      $s0, $sp, 0x34
    /* 13A18 80012E18 02602025 */  or         $a0, $s3, $zero
  .L80012E1C:
    /* 13A1C 80012E1C 02002825 */  or         $a1, $s0, $zero
    /* 13A20 80012E20 0C01F4C0 */  jal        osRecvMesg
    /* 13A24 80012E24 02203025 */   or        $a2, $s1, $zero
    /* 13A28 80012E28 8FA40034 */  lw         $a0, 0x34($sp)
    /* 13A2C 80012E2C 90830000 */  lbu        $v1, 0x0($a0)
    /* 13A30 80012E30 10600005 */  beqz       $v1, .L80012E48
    /* 13A34 80012E34 00000000 */   nop
    /* 13A38 80012E38 10710007 */  beq        $v1, $s1, .L80012E58
    /* 13A3C 80012E3C 00000000 */   nop
    /* 13A40 80012E40 10000005 */  b          .L80012E58
    /* 13A44 80012E44 00000000 */   nop
  .L80012E48:
    /* 13A48 80012E48 0C004BA7 */  jal        assetRunAsync
    /* 13A4C 80012E4C 00000000 */   nop
    /* 13A50 80012E50 10000003 */  b          .L80012E60
    /* 13A54 80012E54 00000000 */   nop
  .L80012E58:
    /* 13A58 80012E58 0C004C0C */  jal        assetRunSync
    /* 13A5C 80012E5C 00000000 */   nop
  .L80012E60:
    /* 13A60 80012E60 0C00539C */  jal        interruptsDisable
    /* 13A64 80012E64 00000000 */   nop
    /* 13A68 80012E68 A2400000 */  sb         $zero, 0x0($s2)
    /* 13A6C 80012E6C 0C0053A7 */  jal        interruptsEnable
    /* 13A70 80012E70 00402025 */   or        $a0, $v0, $zero
    /* 13A74 80012E74 1000FFE9 */  b          .L80012E1C
    /* 13A78 80012E78 02602025 */   or        $a0, $s3, $zero
    /* 13A7C 80012E7C 00000000 */  nop
    /* 13A80 80012E80 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 13A84 80012E84 8FB00014 */  lw         $s0, 0x14($sp)
    /* 13A88 80012E88 8FB10018 */  lw         $s1, 0x18($sp)
    /* 13A8C 80012E8C 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 13A90 80012E90 8FB30020 */  lw         $s3, 0x20($sp)
    /* 13A94 80012E94 03E00008 */  jr         $ra
    /* 13A98 80012E98 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel assetThreadMain

/* Asset thread: does the next queued load. */
glabel assetRunAsync
    /* 13A9C 80012E9C 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 13AA0 80012EA0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 13AA4 80012EA4 0C00539C */  jal        interruptsDisable
    /* 13AA8 80012EA8 00000000 */   nop
    /* 13AAC 80012EAC 3C04800B */  lui        $a0, %hi(D_800ACBC8)
    /* 13AB0 80012EB0 AFA20028 */  sw         $v0, 0x28($sp)
    /* 13AB4 80012EB4 0C002BFE */  jal        queueIsEmpty
    /* 13AB8 80012EB8 8C84CBC8 */   lw        $a0, %lo(D_800ACBC8)($a0)
    /* 13ABC 80012EBC 14400056 */  bnez       $v0, .L80013018
    /* 13AC0 80012EC0 3C04800B */   lui       $a0, %hi(D_800ACBC8)
    /* 13AC4 80012EC4 8C84CBC8 */  lw         $a0, %lo(D_800ACBC8)($a0)
    /* 13AC8 80012EC8 0C002BC3 */  jal        queuePop
    /* 13ACC 80012ECC 27A5002C */   addiu     $a1, $sp, 0x2C
    /* 13AD0 80012ED0 240E0001 */  addiu      $t6, $zero, 0x1
    /* 13AD4 80012ED4 3C01800B */  lui        $at, %hi(D_800AE29D)
    /* 13AD8 80012ED8 93AF002C */  lbu        $t7, 0x2C($sp)
    /* 13ADC 80012EDC A02EE29D */  sb         $t6, %lo(D_800AE29D)($at)
    /* 13AE0 80012EE0 3C01800B */  lui        $at, %hi(D_800AE29E)
    /* 13AE4 80012EE4 8FA40028 */  lw         $a0, 0x28($sp)
    /* 13AE8 80012EE8 0C0053A7 */  jal        interruptsEnable
    /* 13AEC 80012EEC A02FE29E */   sb        $t7, %lo(D_800AE29E)($at)
    /* 13AF0 80012EF0 93B8002C */  lbu        $t8, 0x2C($sp)
    /* 13AF4 80012EF4 2F010007 */  sltiu      $at, $t8, 0x7
    /* 13AF8 80012EF8 10200040 */  beqz       $at, .L80012FFC
    /* 13AFC 80012EFC 0018C080 */   sll       $t8, $t8, 2
    /* 13B00 80012F00 3C01800A */  lui        $at, %hi(jtbl_800990D4)
    /* 13B04 80012F04 00380821 */  addu       $at, $at, $t8
    /* 13B08 80012F08 8C3890D4 */  lw         $t8, %lo(jtbl_800990D4)($at)
    /* 13B0C 80012F0C 03000008 */  jr         $t8
    /* 13B10 80012F10 00000000 */   nop
  jlabel .L80012F14
    /* 13B14 80012F14 8FB90040 */  lw         $t9, 0x40($sp)
    /* 13B18 80012F18 8FA80044 */  lw         $t0, 0x44($sp)
    /* 13B1C 80012F1C 8FA40034 */  lw         $a0, 0x34($sp)
    /* 13B20 80012F20 24050001 */  addiu      $a1, $zero, 0x1
    /* 13B24 80012F24 8FA60038 */  lw         $a2, 0x38($sp)
    /* 13B28 80012F28 8FA7003C */  lw         $a3, 0x3C($sp)
    /* 13B2C 80012F2C AFB90010 */  sw         $t9, 0x10($sp)
    /* 13B30 80012F30 0C008514 */  jal        objSetupObjectActual
    /* 13B34 80012F34 AFA80014 */   sw        $t0, 0x14($sp)
    /* 13B38 80012F38 24040005 */  addiu      $a0, $zero, 0x5
    /* 13B3C 80012F3C 00402825 */  or         $a1, $v0, $zero
    /* 13B40 80012F40 24060001 */  addiu      $a2, $zero, 0x1
    /* 13B44 80012F44 00003825 */  or         $a3, $zero, $zero
    /* 13B48 80012F48 0C004B41 */  jal        assetPushFinished
    /* 13B4C 80012F4C AFA00010 */   sw        $zero, 0x10($sp)
    /* 13B50 80012F50 1000002A */  b          .L80012FFC
    /* 13B54 80012F54 00000000 */   nop
  jlabel .L80012F58
    /* 13B58 80012F58 8FA40034 */  lw         $a0, 0x34($sp)
    /* 13B5C 80012F5C 0C00F36A */  jal        texLoadActual
    /* 13B60 80012F60 00002825 */   or        $a1, $zero, $zero
    /* 13B64 80012F64 8FA50030 */  lw         $a1, 0x30($sp)
    /* 13B68 80012F68 00403025 */  or         $a2, $v0, $zero
    /* 13B6C 80012F6C 24040003 */  addiu      $a0, $zero, 0x3
    /* 13B70 80012F70 10A00022 */  beqz       $a1, .L80012FFC
    /* 13B74 80012F74 00003825 */   or        $a3, $zero, $zero
    /* 13B78 80012F78 0C004B41 */  jal        assetPushFinished
    /* 13B7C 80012F7C AFA00010 */   sw        $zero, 0x10($sp)
    /* 13B80 80012F80 1000001E */  b          .L80012FFC
    /* 13B84 80012F84 00000000 */   nop
  jlabel .L80012F88
    /* 13B88 80012F88 8FA40034 */  lw         $a0, 0x34($sp)
    /* 13B8C 80012F8C 8FA50038 */  lw         $a1, 0x38($sp)
    /* 13B90 80012F90 8FA6003C */  lw         $a2, 0x3C($sp)
    /* 13B94 80012F94 0C0121C9 */  jal        blockLoad
    /* 13B98 80012F98 24070001 */   addiu     $a3, $zero, 0x1
    /* 13B9C 80012F9C 10000017 */  b          .L80012FFC
    /* 13BA0 80012FA0 00000000 */   nop
  jlabel .L80012FA4
    /* 13BA4 80012FA4 8FA40034 */  lw         $a0, 0x34($sp)
    /* 13BA8 80012FA8 8FA50038 */  lw         $a1, 0x38($sp)
    /* 13BAC 80012FAC 8FA6003C */  lw         $a2, 0x3C($sp)
    /* 13BB0 80012FB0 0C001D1A */  jal        voxLoadMap
    /* 13BB4 80012FB4 8FA70040 */   lw        $a3, 0x40($sp)
    /* 13BB8 80012FB8 8FA50030 */  lw         $a1, 0x30($sp)
    /* 13BBC 80012FBC 00002025 */  or         $a0, $zero, $zero
    /* 13BC0 80012FC0 00403025 */  or         $a2, $v0, $zero
    /* 13BC4 80012FC4 00003825 */  or         $a3, $zero, $zero
    /* 13BC8 80012FC8 0C004B41 */  jal        assetPushFinished
    /* 13BCC 80012FCC AFA00010 */   sw        $zero, 0x10($sp)
    /* 13BD0 80012FD0 1000000A */  b          .L80012FFC
    /* 13BD4 80012FD4 00000000 */   nop
  jlabel .L80012FD8
    /* 13BD8 80012FD8 8FA40034 */  lw         $a0, 0x34($sp)
    /* 13BDC 80012FDC 0C001D88 */  jal        voxLoadObjectMap
    /* 13BE0 80012FE0 8FA50038 */   lw        $a1, 0x38($sp)
    /* 13BE4 80012FE4 8FA50030 */  lw         $a1, 0x30($sp)
    /* 13BE8 80012FE8 24040006 */  addiu      $a0, $zero, 0x6
    /* 13BEC 80012FEC 00403025 */  or         $a2, $v0, $zero
    /* 13BF0 80012FF0 00003825 */  or         $a3, $zero, $zero
    /* 13BF4 80012FF4 0C004B41 */  jal        assetPushFinished
    /* 13BF8 80012FF8 AFA00010 */   sw        $zero, 0x10($sp)
  jlabel .L80012FFC
    /* 13BFC 80012FFC 3C04800B */  lui        $a0, %hi(D_800ACB68)
    /* 13C00 80013000 2484CB68 */  addiu      $a0, $a0, %lo(D_800ACB68)
    /* 13C04 80013004 00002825 */  or         $a1, $zero, $zero
    /* 13C08 80013008 0C01F46C */  jal        osSendMesg
    /* 13C0C 8001300C 00003025 */   or        $a2, $zero, $zero
    /* 13C10 80013010 10000004 */  b          .L80013024
    /* 13C14 80013014 8FBF001C */   lw        $ra, 0x1C($sp)
  .L80013018:
    /* 13C18 80013018 0C0053A7 */  jal        interruptsEnable
    /* 13C1C 8001301C 8FA40028 */   lw        $a0, 0x28($sp)
    /* 13C20 80013020 8FBF001C */  lw         $ra, 0x1C($sp)
  .L80013024:
    /* 13C24 80013024 27BD0048 */  addiu      $sp, $sp, 0x48
    /* 13C28 80013028 03E00008 */  jr         $ra
    /* 13C2C 8001302C 00000000 */   nop
endlabel assetRunAsync

/* Asset thread: does the load another thread is waiting for (file, part, texture, object, DLL, model, animation). */
glabel assetRunSync
    /* 13C30 80013030 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 13C34 80013034 AFB00020 */  sw         $s0, 0x20($sp)
    /* 13C38 80013038 00808025 */  or         $s0, $a0, $zero
    /* 13C3C 8001303C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 13C40 80013040 920E0001 */  lbu        $t6, 0x1($s0)
    /* 13C44 80013044 2DC10008 */  sltiu      $at, $t6, 0x8
    /* 13C48 80013048 1020003E */  beqz       $at, .L80013144
    /* 13C4C 8001304C 000E7080 */   sll       $t6, $t6, 2
    /* 13C50 80013050 3C01800A */  lui        $at, %hi(jtbl_800990F0)
    /* 13C54 80013054 002E0821 */  addu       $at, $at, $t6
    /* 13C58 80013058 8C2E90F0 */  lw         $t6, %lo(jtbl_800990F0)($at)
    /* 13C5C 8001305C 01C00008 */  jr         $t6
    /* 13C60 80013060 00000000 */   nop
  jlabel .L80013064
    /* 13C64 80013064 8E040004 */  lw         $a0, 0x4($s0)
    /* 13C68 80013068 0C00DC50 */  jal        romLoadFile
    /* 13C6C 8001306C 00002825 */   or        $a1, $zero, $zero
    /* 13C70 80013070 8E0F0008 */  lw         $t7, 0x8($s0)
    /* 13C74 80013074 10000033 */  b          .L80013144
    /* 13C78 80013078 ADE20000 */   sw        $v0, 0x0($t7)
  jlabel .L8001307C
    /* 13C7C 8001307C 8E040004 */  lw         $a0, 0x4($s0)
    /* 13C80 80013080 0C00DC77 */  jal        romLoadFileTo
    /* 13C84 80013084 8E050008 */   lw        $a1, 0x8($s0)
    /* 13C88 80013088 1000002E */  b          .L80013144
    /* 13C8C 8001308C 00000000 */   nop
  jlabel .L80013090
    /* 13C90 80013090 8E040004 */  lw         $a0, 0x4($s0)
    /* 13C94 80013094 8E050008 */  lw         $a1, 0x8($s0)
    /* 13C98 80013098 8E060010 */  lw         $a2, 0x10($s0)
    /* 13C9C 8001309C 0C00DC91 */  jal        romReadFilePart
    /* 13CA0 800130A0 8E07000C */   lw        $a3, 0xC($s0)
    /* 13CA4 800130A4 10000027 */  b          .L80013144
    /* 13CA8 800130A8 00000000 */   nop
  jlabel .L800130AC
    /* 13CAC 800130AC 8E180014 */  lw         $t8, 0x14($s0)
    /* 13CB0 800130B0 8E040018 */  lw         $a0, 0x18($s0)
    /* 13CB4 800130B4 8E05001C */  lw         $a1, 0x1C($s0)
    /* 13CB8 800130B8 8E060024 */  lw         $a2, 0x24($s0)
    /* 13CBC 800130BC 8E070020 */  lw         $a3, 0x20($s0)
    /* 13CC0 800130C0 AFB80010 */  sw         $t8, 0x10($sp)
    /* 13CC4 800130C4 8E190028 */  lw         $t9, 0x28($s0)
    /* 13CC8 800130C8 0C008514 */  jal        objSetupObjectActual
    /* 13CCC 800130CC AFB90014 */   sw        $t9, 0x14($sp)
    /* 13CD0 800130D0 8E080008 */  lw         $t0, 0x8($s0)
    /* 13CD4 800130D4 1000001B */  b          .L80013144
    /* 13CD8 800130D8 AD020000 */   sw        $v0, 0x0($t0)
  jlabel .L800130DC
    /* 13CDC 800130DC 8E040004 */  lw         $a0, 0x4($s0)
    /* 13CE0 800130E0 0C00F36A */  jal        texLoadActual
    /* 13CE4 800130E4 00002825 */   or        $a1, $zero, $zero
    /* 13CE8 800130E8 8E090008 */  lw         $t1, 0x8($s0)
    /* 13CEC 800130EC 10000015 */  b          .L80013144
    /* 13CF0 800130F0 AD220000 */   sw        $v0, 0x0($t1)
  jlabel .L800130F4
    /* 13CF4 800130F4 96040006 */  lhu        $a0, 0x6($s0)
    /* 13CF8 800130F8 9605000E */  lhu        $a1, 0xE($s0)
    /* 13CFC 800130FC 0C002F9E */  jal        dllLoadActual
    /* 13D00 80013100 00003025 */   or        $a2, $zero, $zero
    /* 13D04 80013104 8E0A0008 */  lw         $t2, 0x8($s0)
    /* 13D08 80013108 1000000E */  b          .L80013144
    /* 13D0C 8001310C AD420000 */   sw        $v0, 0x0($t2)
  jlabel .L80013110
    /* 13D10 80013110 8E040004 */  lw         $a0, 0x4($s0)
    /* 13D14 80013114 0C005F57 */  jal        modelLoadActual
    /* 13D18 80013118 8E05000C */   lw        $a1, 0xC($s0)
    /* 13D1C 8001311C 8E0B0008 */  lw         $t3, 0x8($s0)
    /* 13D20 80013120 10000008 */  b          .L80013144
    /* 13D24 80013124 AD620000 */   sw        $v0, 0x0($t3)
  jlabel .L80013128
    /* 13D28 80013128 86040006 */  lh         $a0, 0x6($s0)
    /* 13D2C 8001312C 8605000E */  lh         $a1, 0xE($s0)
    /* 13D30 80013130 8E060020 */  lw         $a2, 0x20($s0)
    /* 13D34 80013134 0C006459 */  jal        modLoadAnimActual
    /* 13D38 80013138 8E070024 */   lw        $a3, 0x24($s0)
    /* 13D3C 8001313C 8E0C0008 */  lw         $t4, 0x8($s0)
    /* 13D40 80013140 AD820000 */  sw         $v0, 0x0($t4)
  .L80013144:
    /* 13D44 80013144 3C04800B */  lui        $a0, %hi(D_800ACB98)
    /* 13D48 80013148 2484CB98 */  addiu      $a0, $a0, %lo(D_800ACB98)
    /* 13D4C 8001314C 00002825 */  or         $a1, $zero, $zero
    /* 13D50 80013150 0C01F46C */  jal        osSendMesg
    /* 13D54 80013154 00003025 */   or        $a2, $zero, $zero
    /* 13D58 80013158 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 13D5C 8001315C 8FB00020 */  lw         $s0, 0x20($sp)
    /* 13D60 80013160 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 13D64 80013164 03E00008 */  jr         $ra
    /* 13D68 80013168 00000000 */   nop
endlabel assetRunSync
    /* 13D6C 8001316C 00000000 */  nop
