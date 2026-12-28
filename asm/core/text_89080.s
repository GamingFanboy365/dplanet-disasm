.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra: puts temporary break instructions (0x40D) at one or two addresses. */
glabel __rmonSetSingleStep
    /* 89080 80088480 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 89084 80088484 AFA40018 */  sw         $a0, 0x18($sp)
    /* 89088 80088488 8FAE0018 */  lw         $t6, 0x18($sp)
    /* 8908C 8008848C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 89090 80088490 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 89094 80088494 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 89098 80088498 3C18800D */  lui        $t8, %hi(D_800D3DE0)
    /* 8909C 8008849C 27183DE0 */  addiu      $t8, $t8, %lo(D_800D3DE0)
    /* 890A0 800884A0 AF0F0004 */  sw         $t7, 0x4($t8)
    /* 890A4 800884A4 8FA80018 */  lw         $t0, 0x18($sp)
    /* 890A8 800884A8 2419040D */  addiu      $t9, $zero, 0x40D
    /* 890AC 800884AC 24050004 */  addiu      $a1, $zero, 0x4
    /* 890B0 800884B0 AD190000 */  sw         $t9, 0x0($t0)
    /* 890B4 800884B4 0C0203BC */  jal        osWritebackDCache
    /* 890B8 800884B8 8FA40018 */   lw        $a0, 0x18($sp)
    /* 890BC 800884BC 8FA40018 */  lw         $a0, 0x18($sp)
    /* 890C0 800884C0 0C01F420 */  jal        osInvalICache
    /* 890C4 800884C4 24050004 */   addiu     $a1, $zero, 0x4
    /* 890C8 800884C8 8FA90018 */  lw         $t1, 0x18($sp)
    /* 890CC 800884CC 3C0A800D */  lui        $t2, %hi(D_800D3DE0)
    /* 890D0 800884D0 254A3DE0 */  addiu      $t2, $t2, %lo(D_800D3DE0)
    /* 890D4 800884D4 AD490000 */  sw         $t1, 0x0($t2)
    /* 890D8 800884D8 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 890DC 800884DC 1160000F */  beqz       $t3, .L8008851C
    /* 890E0 800884E0 00000000 */   nop
    /* 890E4 800884E4 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 890E8 800884E8 3C01800D */  lui        $at, %hi(D_800D3E64)
    /* 890EC 800884EC 240D040D */  addiu      $t5, $zero, 0x40D
    /* 890F0 800884F0 AC2C3E64 */  sw         $t4, %lo(D_800D3E64)($at)
    /* 890F4 800884F4 AD6D0000 */  sw         $t5, 0x0($t3)
    /* 890F8 800884F8 8FA4001C */  lw         $a0, 0x1C($sp)
    /* 890FC 800884FC 0C0203BC */  jal        osWritebackDCache
    /* 89100 80088500 24050004 */   addiu     $a1, $zero, 0x4
    /* 89104 80088504 8FA4001C */  lw         $a0, 0x1C($sp)
    /* 89108 80088508 0C01F420 */  jal        osInvalICache
    /* 8910C 8008850C 24050004 */   addiu     $a1, $zero, 0x4
    /* 89110 80088510 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 89114 80088514 3C01800D */  lui        $at, %hi(D_800D3E60)
    /* 89118 80088518 AC2E3E60 */  sw         $t6, %lo(D_800D3E60)($at)
  .L8008851C:
    /* 8911C 8008851C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 89120 80088520 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 89124 80088524 03E00008 */  jr         $ra
    /* 89128 80088528 00000000 */   nop
endlabel __rmonSetSingleStep

/* libultra: takes the temporary break instructions away. */
glabel __rmonClearSingleStep
    /* 8912C 8008852C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 89130 80088530 3C0E800D */  lui        $t6, %hi(D_800D3DE0)
    /* 89134 80088534 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 89138 80088538 25CE3DE0 */  addiu      $t6, $t6, %lo(D_800D3DE0)
    /* 8913C 8008853C 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 89140 80088540 11E00018 */  beqz       $t7, .L800885A4
    /* 89144 80088544 00000000 */   nop
    /* 89148 80088548 8DF80000 */  lw         $t8, 0x0($t7)
    /* 8914C 8008854C 3C01FC00 */  lui        $at, (0xFC00003F >> 16)
    /* 89150 80088550 3421003F */  ori        $at, $at, (0xFC00003F & 0xFFFF)
    /* 89154 80088554 0301C824 */  and        $t9, $t8, $at
    /* 89158 80088558 2401000D */  addiu      $at, $zero, 0xD
    /* 8915C 8008855C 1721000E */  bne        $t9, $at, .L80088598
    /* 89160 80088560 AFB8001C */   sw        $t8, 0x1C($sp)
    /* 89164 80088564 8DC80004 */  lw         $t0, 0x4($t6)
    /* 89168 80088568 8DC90000 */  lw         $t1, 0x0($t6)
    /* 8916C 8008856C 3C0A800D */  lui        $t2, %hi(D_800D3DE0)
    /* 89170 80088570 254A3DE0 */  addiu      $t2, $t2, %lo(D_800D3DE0)
    /* 89174 80088574 AD280000 */  sw         $t0, 0x0($t1)
    /* 89178 80088578 8D440000 */  lw         $a0, 0x0($t2)
    /* 8917C 8008857C 0C0203BC */  jal        osWritebackDCache
    /* 89180 80088580 24050004 */   addiu     $a1, $zero, 0x4
    /* 89184 80088584 3C0B800D */  lui        $t3, %hi(D_800D3DE0)
    /* 89188 80088588 256B3DE0 */  addiu      $t3, $t3, %lo(D_800D3DE0)
    /* 8918C 8008858C 8D640000 */  lw         $a0, 0x0($t3)
    /* 89190 80088590 0C01F420 */  jal        osInvalICache
    /* 89194 80088594 24050004 */   addiu     $a1, $zero, 0x4
  .L80088598:
    /* 89198 80088598 3C0C800D */  lui        $t4, %hi(D_800D3DE0)
    /* 8919C 8008859C 258C3DE0 */  addiu      $t4, $t4, %lo(D_800D3DE0)
    /* 891A0 800885A0 AD800000 */  sw         $zero, 0x0($t4)
  .L800885A4:
    /* 891A4 800885A4 3C0D800D */  lui        $t5, %hi(D_800D3E60)
    /* 891A8 800885A8 8DAD3E60 */  lw         $t5, %lo(D_800D3E60)($t5)
    /* 891AC 800885AC 11A00015 */  beqz       $t5, .L80088604
    /* 891B0 800885B0 00000000 */   nop
    /* 891B4 800885B4 8DAF0000 */  lw         $t7, 0x0($t5)
    /* 891B8 800885B8 3C01FC00 */  lui        $at, (0xFC00003F >> 16)
    /* 891BC 800885BC 3421003F */  ori        $at, $at, (0xFC00003F & 0xFFFF)
    /* 891C0 800885C0 01E1C024 */  and        $t8, $t7, $at
    /* 891C4 800885C4 2401000D */  addiu      $at, $zero, 0xD
    /* 891C8 800885C8 1701000C */  bne        $t8, $at, .L800885FC
    /* 891CC 800885CC AFAF001C */   sw        $t7, 0x1C($sp)
    /* 891D0 800885D0 3C19800D */  lui        $t9, %hi(D_800D3E64)
    /* 891D4 800885D4 8F393E64 */  lw         $t9, %lo(D_800D3E64)($t9)
    /* 891D8 800885D8 3C04800D */  lui        $a0, %hi(D_800D3E60)
    /* 891DC 800885DC 24050004 */  addiu      $a1, $zero, 0x4
    /* 891E0 800885E0 ADB90000 */  sw         $t9, 0x0($t5)
    /* 891E4 800885E4 0C0203BC */  jal        osWritebackDCache
    /* 891E8 800885E8 8C843E60 */   lw        $a0, %lo(D_800D3E60)($a0)
    /* 891EC 800885EC 3C04800D */  lui        $a0, %hi(D_800D3E60)
    /* 891F0 800885F0 8C843E60 */  lw         $a0, %lo(D_800D3E60)($a0)
    /* 891F4 800885F4 0C01F420 */  jal        osInvalICache
    /* 891F8 800885F8 24050004 */   addiu     $a1, $zero, 0x4
  .L800885FC:
    /* 891FC 800885FC 3C01800D */  lui        $at, %hi(D_800D3E60)
    /* 89200 80088600 AC203E60 */  sw         $zero, %lo(D_800D3E60)($at)
  .L80088604:
    /* 89204 80088604 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 89208 80088608 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 8920C 8008860C 03E00008 */  jr         $ra
    /* 89210 80088610 00000000 */   nop
endlabel __rmonClearSingleStep

/* libultra: debugger request, set a break point in one of 16 places. */
glabel __rmonSetBreak
    /* 89214 80088614 27BDFFB0 */  addiu      $sp, $sp, -0x50
    /* 89218 80088618 AFA40050 */  sw         $a0, 0x50($sp)
    /* 8921C 8008861C 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 89220 80088620 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 89224 80088624 AFB30020 */  sw         $s3, 0x20($sp)
    /* 89228 80088628 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 8922C 8008862C AFB10018 */  sw         $s1, 0x18($sp)
    /* 89230 80088630 AFB00014 */  sw         $s0, 0x14($sp)
    /* 89234 80088634 91CF0009 */  lbu        $t7, 0x9($t6)
    /* 89238 80088638 24010001 */  addiu      $at, $zero, 0x1
    /* 8923C 8008863C 01C08025 */  or         $s0, $t6, $zero
    /* 89240 80088640 15E10007 */  bne        $t7, $at, .L80088660
    /* 89244 80088644 00000000 */   nop
    /* 89248 80088648 3C18800D */  lui        $t8, %hi(D_800D3E68)
    /* 8924C 8008864C 27183E68 */  addiu      $t8, $t8, %lo(D_800D3E68)
    /* 89250 80088650 03008825 */  or         $s1, $t8, $zero
    /* 89254 80088654 27120008 */  addiu      $s2, $t8, 0x8
    /* 89258 80088658 10000006 */  b          .L80088674
    /* 8925C 8008865C 27130080 */   addiu     $s3, $t8, 0x80
  .L80088660:
    /* 89260 80088660 3C19800D */  lui        $t9, %hi(D_800D3DE0)
    /* 89264 80088664 27393DE0 */  addiu      $t9, $t9, %lo(D_800D3DE0)
    /* 89268 80088668 03208825 */  or         $s1, $t9, $zero
    /* 8926C 8008866C 27320008 */  addiu      $s2, $t9, 0x8
    /* 89270 80088670 27330080 */  addiu      $s3, $t9, 0x80
  .L80088674:
    /* 89274 80088674 0253082B */  sltu       $at, $s2, $s3
    /* 89278 80088678 1020000C */  beqz       $at, .L800886AC
    /* 8927C 8008867C 00000000 */   nop
  .L80088680:
    /* 89280 80088680 8E480000 */  lw         $t0, 0x0($s2)
    /* 89284 80088684 11000009 */  beqz       $t0, .L800886AC
    /* 89288 80088688 00000000 */   nop
    /* 8928C 8008868C 8E490000 */  lw         $t1, 0x0($s2)
    /* 89290 80088690 8E0A0010 */  lw         $t2, 0x10($s0)
    /* 89294 80088694 112A0005 */  beq        $t1, $t2, .L800886AC
    /* 89298 80088698 00000000 */   nop
    /* 8929C 8008869C 26520008 */  addiu      $s2, $s2, 0x8
    /* 892A0 800886A0 0253082B */  sltu       $at, $s2, $s3
    /* 892A4 800886A4 1420FFF6 */  bnez       $at, .L80088680
    /* 892A8 800886A8 00000000 */   nop
  .L800886AC:
    /* 892AC 800886AC 16530003 */  bne        $s2, $s3, .L800886BC
    /* 892B0 800886B0 00000000 */   nop
    /* 892B4 800886B4 10000040 */  b          .L800887B8
    /* 892B8 800886B8 2402FFF6 */   addiu     $v0, $zero, -0xA
  .L800886BC:
    /* 892BC 800886BC 8E4B0000 */  lw         $t3, 0x0($s2)
    /* 892C0 800886C0 1560002E */  bnez       $t3, .L8008877C
    /* 892C4 800886C4 00000000 */   nop
    /* 892C8 800886C8 8FAC0050 */  lw         $t4, 0x50($sp)
    /* 892CC 800886CC 24010001 */  addiu      $at, $zero, 0x1
    /* 892D0 800886D0 918D0009 */  lbu        $t5, 0x9($t4)
    /* 892D4 800886D4 15A10014 */  bne        $t5, $at, .L80088728
    /* 892D8 800886D8 00000000 */   nop
    /* 892DC 800886DC 0C0218EE */  jal        __rmonReadWordAt
    /* 892E0 800886E0 8E040010 */   lw        $a0, 0x10($s0)
    /* 892E4 800886E4 02512823 */  subu       $a1, $s2, $s1
    /* 892E8 800886E8 000570C3 */  sra        $t6, $a1, 3
    /* 892EC 800886EC 01C02825 */  or         $a1, $t6, $zero
    /* 892F0 800886F0 3C01000F */  lui        $at, (0xFFFFF >> 16)
    /* 892F4 800886F4 3421FFFF */  ori        $at, $at, (0xFFFFF & 0xFFFF)
    /* 892F8 800886F8 24A50010 */  addiu      $a1, $a1, 0x10
    /* 892FC 800886FC 00A17824 */  and        $t7, $a1, $at
    /* 89300 80088700 01E02825 */  or         $a1, $t7, $zero
    /* 89304 80088704 0005C180 */  sll        $t8, $a1, 6
    /* 89308 80088708 03002825 */  or         $a1, $t8, $zero
    /* 8930C 8008870C AE420004 */  sw         $v0, 0x4($s2)
    /* 89310 80088710 34B9000D */  ori        $t9, $a1, 0xD
    /* 89314 80088714 03202825 */  or         $a1, $t9, $zero
    /* 89318 80088718 0C0218DC */  jal        __rmonWriteWordTo
    /* 8931C 8008871C 8E040010 */   lw        $a0, 0x10($s0)
    /* 89320 80088720 10000014 */  b          .L80088774
    /* 89324 80088724 00000000 */   nop
  .L80088728:
    /* 89328 80088728 8E080010 */  lw         $t0, 0x10($s0)
    /* 8932C 8008872C 02515023 */  subu       $t2, $s2, $s1
    /* 89330 80088730 000A58C3 */  sra        $t3, $t2, 3
    /* 89334 80088734 8D090000 */  lw         $t1, 0x0($t0)
    /* 89338 80088738 3C01000F */  lui        $at, (0xFFFFF >> 16)
    /* 8933C 8008873C 3421FFFF */  ori        $at, $at, (0xFFFFF & 0xFFFF)
    /* 89340 80088740 256C0010 */  addiu      $t4, $t3, 0x10
    /* 89344 80088744 AE490004 */  sw         $t1, 0x4($s2)
    /* 89348 80088748 8E180010 */  lw         $t8, 0x10($s0)
    /* 8934C 8008874C 01816824 */  and        $t5, $t4, $at
    /* 89350 80088750 000D7180 */  sll        $t6, $t5, 6
    /* 89354 80088754 35CF000D */  ori        $t7, $t6, 0xD
    /* 89358 80088758 AF0F0000 */  sw         $t7, 0x0($t8)
    /* 8935C 8008875C 8E040010 */  lw         $a0, 0x10($s0)
    /* 89360 80088760 0C0203BC */  jal        osWritebackDCache
    /* 89364 80088764 24050004 */   addiu     $a1, $zero, 0x4
    /* 89368 80088768 8E040010 */  lw         $a0, 0x10($s0)
    /* 8936C 8008876C 0C01F420 */  jal        osInvalICache
    /* 89370 80088770 24050004 */   addiu     $a1, $zero, 0x4
  .L80088774:
    /* 89374 80088774 8E190010 */  lw         $t9, 0x10($s0)
    /* 89378 80088778 AE590000 */  sw         $t9, 0x0($s2)
  .L8008877C:
    /* 8937C 8008877C 92080004 */  lbu        $t0, 0x4($s0)
    /* 89380 80088780 A7A0002E */  sh         $zero, 0x2E($sp)
    /* 89384 80088784 02515023 */  subu       $t2, $s2, $s1
    /* 89388 80088788 A3A8002C */  sb         $t0, 0x2C($sp)
    /* 8938C 8008878C 8E09000C */  lw         $t1, 0xC($s0)
    /* 89390 80088790 000A58C3 */  sra        $t3, $t2, 3
    /* 89394 80088794 AFAB0038 */  sw         $t3, 0x38($sp)
    /* 89398 80088798 AFA90034 */  sw         $t1, 0x34($sp)
    /* 8939C 8008879C 8E4C0004 */  lw         $t4, 0x4($s2)
    /* 893A0 800887A0 27A40028 */  addiu      $a0, $sp, 0x28
    /* 893A4 800887A4 24050018 */  addiu      $a1, $zero, 0x18
    /* 893A8 800887A8 24060001 */  addiu      $a2, $zero, 0x1
    /* 893AC 800887AC 0C0223FE */  jal        __rmonSendReply
    /* 893B0 800887B0 AFAC003C */   sw        $t4, 0x3C($sp)
    /* 893B4 800887B4 00001025 */  or         $v0, $zero, $zero
  .L800887B8:
    /* 893B8 800887B8 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 893BC 800887BC 8FB00014 */  lw         $s0, 0x14($sp)
    /* 893C0 800887C0 8FB10018 */  lw         $s1, 0x18($sp)
    /* 893C4 800887C4 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 893C8 800887C8 8FB30020 */  lw         $s3, 0x20($sp)
    /* 893CC 800887CC 03E00008 */  jr         $ra
    /* 893D0 800887D0 27BD0050 */   addiu     $sp, $sp, 0x50
endlabel __rmonSetBreak

/* returns -1; beside __rmonSetBreak and __rmonClearBreak */
glabel __rmonNotSupported2
    /* 893D4 800887D4 AFA40000 */  sw         $a0, 0x0($sp)
    /* 893D8 800887D8 03E00008 */  jr         $ra
    /* 893DC 800887DC 2402FFFF */   addiu     $v0, $zero, -0x1
endlabel __rmonNotSupported2

/* libultra: debugger request, remove a break point. */
glabel __rmonClearBreak
    /* 893E0 800887E0 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 893E4 800887E4 AFA40048 */  sw         $a0, 0x48($sp)
    /* 893E8 800887E8 AFB00014 */  sw         $s0, 0x14($sp)
    /* 893EC 800887EC 8FB00048 */  lw         $s0, 0x48($sp)
    /* 893F0 800887F0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 893F4 800887F4 AFB10018 */  sw         $s1, 0x18($sp)
    /* 893F8 800887F8 8E0E0010 */  lw         $t6, 0x10($s0)
    /* 893FC 800887FC 29C10010 */  slti       $at, $t6, 0x10
    /* 89400 80088800 14200003 */  bnez       $at, .L80088810
    /* 89404 80088804 00000000 */   nop
    /* 89408 80088808 10000047 */  b          .L80088928
    /* 8940C 8008880C 2402FFFE */   addiu     $v0, $zero, -0x2
  .L80088810:
    /* 89410 80088810 8FAF0048 */  lw         $t7, 0x48($sp)
    /* 89414 80088814 24010001 */  addiu      $at, $zero, 0x1
    /* 89418 80088818 91F80009 */  lbu        $t8, 0x9($t7)
    /* 8941C 8008881C 1701001A */  bne        $t8, $at, .L80088888
    /* 89420 80088820 00000000 */   nop
    /* 89424 80088824 8E190010 */  lw         $t9, 0x10($s0)
    /* 89428 80088828 3C09800D */  lui        $t1, %hi(D_800D3E68)
    /* 8942C 8008882C 25293E68 */  addiu      $t1, $t1, %lo(D_800D3E68)
    /* 89430 80088830 001940C0 */  sll        $t0, $t9, 3
    /* 89434 80088834 01098821 */  addu       $s1, $t0, $t1
    /* 89438 80088838 8E2A0000 */  lw         $t2, 0x0($s1)
    /* 8943C 8008883C 15400003 */  bnez       $t2, .L8008884C
    /* 89440 80088840 00000000 */   nop
    /* 89444 80088844 10000038 */  b          .L80088928
    /* 89448 80088848 2402FFFE */   addiu     $v0, $zero, -0x2
  .L8008884C:
    /* 8944C 8008884C 0C0218EE */  jal        __rmonReadWordAt
    /* 89450 80088850 8E240000 */   lw        $a0, 0x0($s1)
    /* 89454 80088854 AFA20024 */  sw         $v0, 0x24($sp)
    /* 89458 80088858 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 8945C 8008885C 3C01FC00 */  lui        $at, (0xFC00003F >> 16)
    /* 89460 80088860 3421003F */  ori        $at, $at, (0xFC00003F & 0xFFFF)
    /* 89464 80088864 01616024 */  and        $t4, $t3, $at
    /* 89468 80088868 2401000D */  addiu      $at, $zero, 0xD
    /* 8946C 8008886C 15810021 */  bne        $t4, $at, .L800888F4
    /* 89470 80088870 00000000 */   nop
    /* 89474 80088874 8E240000 */  lw         $a0, 0x0($s1)
    /* 89478 80088878 0C0218DC */  jal        __rmonWriteWordTo
    /* 8947C 8008887C 8E250004 */   lw        $a1, 0x4($s1)
    /* 89480 80088880 1000001C */  b          .L800888F4
    /* 89484 80088884 00000000 */   nop
  .L80088888:
    /* 89488 80088888 8E0D0010 */  lw         $t5, 0x10($s0)
    /* 8948C 8008888C 3C0F800D */  lui        $t7, %hi(D_800D3DE0)
    /* 89490 80088890 25EF3DE0 */  addiu      $t7, $t7, %lo(D_800D3DE0)
    /* 89494 80088894 000D70C0 */  sll        $t6, $t5, 3
    /* 89498 80088898 01CF8821 */  addu       $s1, $t6, $t7
    /* 8949C 8008889C 8E380000 */  lw         $t8, 0x0($s1)
    /* 894A0 800888A0 17000003 */  bnez       $t8, .L800888B0
    /* 894A4 800888A4 00000000 */   nop
    /* 894A8 800888A8 1000001F */  b          .L80088928
    /* 894AC 800888AC 2402FFFE */   addiu     $v0, $zero, -0x2
  .L800888B0:
    /* 894B0 800888B0 8E390000 */  lw         $t9, 0x0($s1)
    /* 894B4 800888B4 3C01FC00 */  lui        $at, (0xFC00003F >> 16)
    /* 894B8 800888B8 3421003F */  ori        $at, $at, (0xFC00003F & 0xFFFF)
    /* 894BC 800888BC 8F280000 */  lw         $t0, 0x0($t9)
    /* 894C0 800888C0 01014824 */  and        $t1, $t0, $at
    /* 894C4 800888C4 2401000D */  addiu      $at, $zero, 0xD
    /* 894C8 800888C8 1521000A */  bne        $t1, $at, .L800888F4
    /* 894CC 800888CC AFA80024 */   sw        $t0, 0x24($sp)
    /* 894D0 800888D0 8E2A0004 */  lw         $t2, 0x4($s1)
    /* 894D4 800888D4 8E2B0000 */  lw         $t3, 0x0($s1)
    /* 894D8 800888D8 24050004 */  addiu      $a1, $zero, 0x4
    /* 894DC 800888DC AD6A0000 */  sw         $t2, 0x0($t3)
    /* 894E0 800888E0 0C0203BC */  jal        osWritebackDCache
    /* 894E4 800888E4 8E240000 */   lw        $a0, 0x0($s1)
    /* 894E8 800888E8 8E240000 */  lw         $a0, 0x0($s1)
    /* 894EC 800888EC 0C01F420 */  jal        osInvalICache
    /* 894F0 800888F0 24050004 */   addiu     $a1, $zero, 0x4
  .L800888F4:
    /* 894F4 800888F4 AE200000 */  sw         $zero, 0x0($s1)
    /* 894F8 800888F8 920C0004 */  lbu        $t4, 0x4($s0)
    /* 894FC 800888FC A7A0002E */  sh         $zero, 0x2E($sp)
    /* 89500 80088900 27A40028 */  addiu      $a0, $sp, 0x28
    /* 89504 80088904 A3AC002C */  sb         $t4, 0x2C($sp)
    /* 89508 80088908 8E0D000C */  lw         $t5, 0xC($s0)
    /* 8950C 8008890C 24050018 */  addiu      $a1, $zero, 0x18
    /* 89510 80088910 24060001 */  addiu      $a2, $zero, 0x1
    /* 89514 80088914 AFAD0034 */  sw         $t5, 0x34($sp)
    /* 89518 80088918 8E0E0010 */  lw         $t6, 0x10($s0)
    /* 8951C 8008891C 0C0223FE */  jal        __rmonSendReply
    /* 89520 80088920 AFAE0038 */   sw        $t6, 0x38($sp)
    /* 89524 80088924 00001025 */  or         $v0, $zero, $zero
  .L80088928:
    /* 89528 80088928 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 8952C 8008892C 8FB00014 */  lw         $s0, 0x14($sp)
    /* 89530 80088930 8FB10018 */  lw         $s1, 0x18($sp)
    /* 89534 80088934 03E00008 */  jr         $ra
    /* 89538 80088938 27BD0048 */   addiu     $sp, $sp, 0x48
endlabel __rmonClearBreak

/* libultra: address where a branch or jump instruction goes. */
glabel __rmonGetBranchTarget
    /* 8953C 8008893C 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 89540 80088940 AFA40028 */  sw         $a0, 0x28($sp)
    /* 89544 80088944 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 89548 80088948 24010001 */  addiu      $at, $zero, 0x1
    /* 8954C 8008894C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 89550 80088950 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 89554 80088954 AFA60030 */  sw         $a2, 0x30($sp)
    /* 89558 80088958 15C10005 */  bne        $t6, $at, .L80088970
    /* 8955C 8008895C AFB00018 */   sw        $s0, 0x18($sp)
    /* 89560 80088960 0C0218EE */  jal        __rmonReadWordAt
    /* 89564 80088964 8FA40030 */   lw        $a0, 0x30($sp)
    /* 89568 80088968 10000004 */  b          .L8008897C
    /* 8956C 8008896C AFA20024 */   sw        $v0, 0x24($sp)
  .L80088970:
    /* 89570 80088970 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 89574 80088974 8DF80000 */  lw         $t8, 0x0($t7)
    /* 89578 80088978 AFB80024 */  sw         $t8, 0x24($sp)
  .L8008897C:
    /* 8957C 8008897C 8FB90024 */  lw         $t9, 0x24($sp)
    /* 89580 80088980 00194683 */  sra        $t0, $t9, 26
    /* 89584 80088984 3109003F */  andi       $t1, $t0, 0x3F
    /* 89588 80088988 2D210018 */  sltiu      $at, $t1, 0x18
    /* 8958C 8008898C 1020006F */  beqz       $at, .L80088B4C
    /* 89590 80088990 00000000 */   nop
    /* 89594 80088994 00094880 */  sll        $t1, $t1, 2
    /* 89598 80088998 3C01800A */  lui        $at, %hi(jtbl_800A2D10)
    /* 8959C 8008899C 00290821 */  addu       $at, $at, $t1
    /* 895A0 800889A0 8C292D10 */  lw         $t1, %lo(jtbl_800A2D10)($at)
    /* 895A4 800889A4 01200008 */  jr         $t1
    /* 895A8 800889A8 00000000 */   nop
  jlabel .L800889AC
    /* 895AC 800889AC 8FAA0024 */  lw         $t2, 0x24($sp)
    /* 895B0 800889B0 000A5943 */  sra        $t3, $t2, 5
    /* 895B4 800889B4 316C7FFF */  andi       $t4, $t3, 0x7FFF
    /* 895B8 800889B8 1580000D */  bnez       $t4, .L800889F0
    /* 895BC 800889BC 00000000 */   nop
    /* 895C0 800889C0 314D003F */  andi       $t5, $t2, 0x3F
    /* 895C4 800889C4 24010008 */  addiu      $at, $zero, 0x8
    /* 895C8 800889C8 15A10009 */  bne        $t5, $at, .L800889F0
    /* 895CC 800889CC 00000000 */   nop
    /* 895D0 800889D0 000A3543 */  sra        $a2, $t2, 21
    /* 895D4 800889D4 30CE001F */  andi       $t6, $a2, 0x1F
    /* 895D8 800889D8 01C03025 */  or         $a2, $t6, $zero
    /* 895DC 800889DC 8FA40028 */  lw         $a0, 0x28($sp)
    /* 895E0 800889E0 0C0220EC */  jal        __rmonGetRegisterValue
    /* 895E4 800889E4 8FA5002C */   lw        $a1, 0x2C($sp)
    /* 895E8 800889E8 10000059 */  b          .L80088B50
    /* 895EC 800889EC 00000000 */   nop
  .L800889F0:
    /* 895F0 800889F0 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 895F4 800889F4 000FC403 */  sra        $t8, $t7, 16
    /* 895F8 800889F8 3319001F */  andi       $t9, $t8, 0x1F
    /* 895FC 800889FC 17200053 */  bnez       $t9, .L80088B4C
    /* 89600 80088A00 00000000 */   nop
    /* 89604 80088A04 31E807FF */  andi       $t0, $t7, 0x7FF
    /* 89608 80088A08 24010009 */  addiu      $at, $zero, 0x9
    /* 8960C 80088A0C 1501004F */  bne        $t0, $at, .L80088B4C
    /* 89610 80088A10 00000000 */   nop
    /* 89614 80088A14 000F3543 */  sra        $a2, $t7, 21
    /* 89618 80088A18 30C9001F */  andi       $t1, $a2, 0x1F
    /* 8961C 80088A1C 01203025 */  or         $a2, $t1, $zero
    /* 89620 80088A20 8FA40028 */  lw         $a0, 0x28($sp)
    /* 89624 80088A24 0C0220EC */  jal        __rmonGetRegisterValue
    /* 89628 80088A28 8FA5002C */   lw        $a1, 0x2C($sp)
    /* 8962C 80088A2C 10000048 */  b          .L80088B50
    /* 89630 80088A30 00000000 */   nop
  jlabel .L80088A34
    /* 89634 80088A34 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 89638 80088A38 000B6403 */  sra        $t4, $t3, 16
    /* 8963C 80088A3C 318D001F */  andi       $t5, $t4, 0x1F
    /* 89640 80088A40 2DA10014 */  sltiu      $at, $t5, 0x14
    /* 89644 80088A44 10200041 */  beqz       $at, .L80088B4C
    /* 89648 80088A48 00000000 */   nop
    /* 8964C 80088A4C 000D6880 */  sll        $t5, $t5, 2
    /* 89650 80088A50 3C01800A */  lui        $at, %hi(jtbl_800A2D70)
    /* 89654 80088A54 002D0821 */  addu       $at, $at, $t5
    /* 89658 80088A58 8C2D2D70 */  lw         $t5, %lo(jtbl_800A2D70)($at)
    /* 8965C 80088A5C 01A00008 */  jr         $t5
    /* 89660 80088A60 00000000 */   nop
  jlabel .L80088A64
    /* 89664 80088A64 8FAA0024 */  lw         $t2, 0x24($sp)
    /* 89668 80088A68 8FB90030 */  lw         $t9, 0x30($sp)
    /* 8966C 80088A6C 000A7400 */  sll        $t6, $t2, 16
    /* 89670 80088A70 000EC383 */  sra        $t8, $t6, 14
    /* 89674 80088A74 03191021 */  addu       $v0, $t8, $t9
    /* 89678 80088A78 10000035 */  b          .L80088B50
    /* 8967C 80088A7C 24420004 */   addiu     $v0, $v0, 0x4
  jlabel .L80088A80
    /* 89680 80088A80 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 89684 80088A84 8FA80024 */  lw         $t0, 0x24($sp)
    /* 89688 80088A88 256C0004 */  addiu      $t4, $t3, 0x4
    /* 8968C 80088A8C 000C6F03 */  sra        $t5, $t4, 28
    /* 89690 80088A90 00087980 */  sll        $t7, $t0, 6
    /* 89694 80088A94 000F4902 */  srl        $t1, $t7, 4
    /* 89698 80088A98 000D5700 */  sll        $t2, $t5, 28
    /* 8969C 80088A9C 1000002C */  b          .L80088B50
    /* 896A0 80088AA0 012A1021 */   addu      $v0, $t1, $t2
  jlabel .L80088AA4
    /* 896A4 80088AA4 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 896A8 80088AA8 8FA80030 */  lw         $t0, 0x30($sp)
    /* 896AC 80088AAC 000EC400 */  sll        $t8, $t6, 16
    /* 896B0 80088AB0 0018CB83 */  sra        $t9, $t8, 14
    /* 896B4 80088AB4 03281021 */  addu       $v0, $t9, $t0
    /* 896B8 80088AB8 10000025 */  b          .L80088B50
    /* 896BC 80088ABC 24420004 */   addiu     $v0, $v0, 0x4
  jlabel .L80088AC0
    /* 896C0 80088AC0 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 896C4 80088AC4 000F5C03 */  sra        $t3, $t7, 16
    /* 896C8 80088AC8 316C001F */  andi       $t4, $t3, 0x1F
    /* 896CC 80088ACC 1580001F */  bnez       $t4, .L80088B4C
    /* 896D0 80088AD0 00000000 */   nop
    /* 896D4 80088AD4 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 896D8 80088AD8 000F6C00 */  sll        $t5, $t7, 16
    /* 896DC 80088ADC 000D4B83 */  sra        $t1, $t5, 14
    /* 896E0 80088AE0 012A1021 */  addu       $v0, $t1, $t2
    /* 896E4 80088AE4 1000001A */  b          .L80088B50
    /* 896E8 80088AE8 24420004 */   addiu     $v0, $v0, 0x4
  jlabel .L80088AEC
    /* 896EC 80088AEC 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 896F0 80088AF0 24010008 */  addiu      $at, $zero, 0x8
    /* 896F4 80088AF4 000EC543 */  sra        $t8, $t6, 21
    /* 896F8 80088AF8 3319001F */  andi       $t9, $t8, 0x1F
    /* 896FC 80088AFC 17210013 */  bne        $t9, $at, .L80088B4C
    /* 89700 80088B00 00000000 */   nop
    /* 89704 80088B04 000E8403 */  sra        $s0, $t6, 16
    /* 89708 80088B08 3208001F */  andi       $t0, $s0, 0x1F
    /* 8970C 80088B0C 01008025 */  or         $s0, $t0, $zero
    /* 89710 80088B10 12000007 */  beqz       $s0, .L80088B30
    /* 89714 80088B14 24010001 */   addiu     $at, $zero, 0x1
    /* 89718 80088B18 12010005 */  beq        $s0, $at, .L80088B30
    /* 8971C 80088B1C 24010002 */   addiu     $at, $zero, 0x2
    /* 89720 80088B20 12010003 */  beq        $s0, $at, .L80088B30
    /* 89724 80088B24 24010003 */   addiu     $at, $zero, 0x3
    /* 89728 80088B28 16010008 */  bne        $s0, $at, .L80088B4C
    /* 8972C 80088B2C 00000000 */   nop
  .L80088B30:
    /* 89730 80088B30 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 89734 80088B34 8FAD0030 */  lw         $t5, 0x30($sp)
    /* 89738 80088B38 000B6400 */  sll        $t4, $t3, 16
    /* 8973C 80088B3C 000C7B83 */  sra        $t7, $t4, 14
    /* 89740 80088B40 01ED1021 */  addu       $v0, $t7, $t5
    /* 89744 80088B44 10000002 */  b          .L80088B50
    /* 89748 80088B48 24420004 */   addiu     $v0, $v0, 0x4
  jlabel .L80088B4C
    /* 8974C 80088B4C 2402FFFF */  addiu      $v0, $zero, -0x1
  .L80088B50:
    /* 89750 80088B50 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 89754 80088B54 8FB00018 */  lw         $s0, 0x18($sp)
    /* 89758 80088B58 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 8975C 80088B5C 03E00008 */  jr         $ra
    /* 89760 80088B60 00000000 */   nop
endlabel __rmonGetBranchTarget

/* libultra: is the instruction j, jal, jr or jalr? */
glabel __rmonIsJump
    /* 89764 80088B64 00042E82 */  srl        $a1, $a0, 26
    /* 89768 80088B68 30AE003F */  andi       $t6, $a1, 0x3F
    /* 8976C 80088B6C 01C02825 */  or         $a1, $t6, $zero
    /* 89770 80088B70 10A00008 */  beqz       $a1, .L80088B94
    /* 89774 80088B74 27BDFFF8 */   addiu     $sp, $sp, -0x8
    /* 89778 80088B78 24010002 */  addiu      $at, $zero, 0x2
    /* 8977C 80088B7C 10A10019 */  beq        $a1, $at, .L80088BE4
    /* 89780 80088B80 24010003 */   addiu     $at, $zero, 0x3
    /* 89784 80088B84 10A10017 */  beq        $a1, $at, .L80088BE4
    /* 89788 80088B88 00000000 */   nop
    /* 8978C 80088B8C 10000017 */  b          .L80088BEC
    /* 89790 80088B90 00000000 */   nop
  .L80088B94:
    /* 89794 80088B94 00047942 */  srl        $t7, $a0, 5
    /* 89798 80088B98 31F87FFF */  andi       $t8, $t7, 0x7FFF
    /* 8979C 80088B9C 17000007 */  bnez       $t8, .L80088BBC
    /* 897A0 80088BA0 00000000 */   nop
    /* 897A4 80088BA4 3099003F */  andi       $t9, $a0, 0x3F
    /* 897A8 80088BA8 24010008 */  addiu      $at, $zero, 0x8
    /* 897AC 80088BAC 17210003 */  bne        $t9, $at, .L80088BBC
    /* 897B0 80088BB0 00000000 */   nop
    /* 897B4 80088BB4 1000000E */  b          .L80088BF0
    /* 897B8 80088BB8 24020001 */   addiu     $v0, $zero, 0x1
  .L80088BBC:
    /* 897BC 80088BBC 00044402 */  srl        $t0, $a0, 16
    /* 897C0 80088BC0 3109001F */  andi       $t1, $t0, 0x1F
    /* 897C4 80088BC4 15200009 */  bnez       $t1, .L80088BEC
    /* 897C8 80088BC8 00000000 */   nop
    /* 897CC 80088BCC 308A07FF */  andi       $t2, $a0, 0x7FF
    /* 897D0 80088BD0 24010009 */  addiu      $at, $zero, 0x9
    /* 897D4 80088BD4 15410005 */  bne        $t2, $at, .L80088BEC
    /* 897D8 80088BD8 00000000 */   nop
    /* 897DC 80088BDC 10000004 */  b          .L80088BF0
    /* 897E0 80088BE0 24020001 */   addiu     $v0, $zero, 0x1
  .L80088BE4:
    /* 897E4 80088BE4 10000002 */  b          .L80088BF0
    /* 897E8 80088BE8 24020001 */   addiu     $v0, $zero, 0x1
  .L80088BEC:
    /* 897EC 80088BEC 00001025 */  or         $v0, $zero, $zero
  .L80088BF0:
    /* 897F0 80088BF0 03E00008 */  jr         $ra
    /* 897F4 80088BF4 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __rmonIsJump

/* libultra: sets the breaks for one step of a thread. */
glabel __rmonSetNextStep
    /* 897F8 80088BF8 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 897FC 80088BFC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 89800 80088C00 AFA40020 */  sw         $a0, 0x20($sp)
    /* 89804 80088C04 AFA50024 */  sw         $a1, 0x24($sp)
    /* 89808 80088C08 8FA60024 */  lw         $a2, 0x24($sp)
    /* 8980C 80088C0C 8FA50020 */  lw         $a1, 0x20($sp)
    /* 89810 80088C10 0C02224F */  jal        __rmonGetBranchTarget
    /* 89814 80088C14 00002025 */   or        $a0, $zero, $zero
    /* 89818 80088C18 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 8981C 80088C1C 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 89820 80088C20 31CF0003 */  andi       $t7, $t6, 0x3
    /* 89824 80088C24 11E00007 */  beqz       $t7, .L80088C44
    /* 89828 80088C28 00000000 */   nop
    /* 8982C 80088C2C 8FA40024 */  lw         $a0, 0x24($sp)
    /* 89830 80088C30 00002825 */  or         $a1, $zero, $zero
    /* 89834 80088C34 0C022120 */  jal        __rmonSetSingleStep
    /* 89838 80088C38 24840004 */   addiu     $a0, $a0, 0x4
    /* 8983C 80088C3C 1000001A */  b          .L80088CA8
    /* 89840 80088C40 00000000 */   nop
  .L80088C44:
    /* 89844 80088C44 8FB80024 */  lw         $t8, 0x24($sp)
    /* 89848 80088C48 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 8984C 80088C4C 17190003 */  bne        $t8, $t9, .L80088C5C
    /* 89850 80088C50 00000000 */   nop
    /* 89854 80088C54 10000015 */  b          .L80088CAC
    /* 89858 80088C58 00001025 */   or        $v0, $zero, $zero
  .L80088C5C:
    /* 8985C 80088C5C 8FA80024 */  lw         $t0, 0x24($sp)
    /* 89860 80088C60 0C0222D9 */  jal        __rmonIsJump
    /* 89864 80088C64 8D040000 */   lw        $a0, 0x0($t0)
    /* 89868 80088C68 14400006 */  bnez       $v0, .L80088C84
    /* 8986C 80088C6C 00000000 */   nop
    /* 89870 80088C70 8FA90024 */  lw         $t1, 0x24($sp)
    /* 89874 80088C74 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 89878 80088C78 252A0008 */  addiu      $t2, $t1, 0x8
    /* 8987C 80088C7C 154B0006 */  bne        $t2, $t3, .L80088C98
    /* 89880 80088C80 00000000 */   nop
  .L80088C84:
    /* 89884 80088C84 8FA4001C */  lw         $a0, 0x1C($sp)
    /* 89888 80088C88 0C022120 */  jal        __rmonSetSingleStep
    /* 8988C 80088C8C 00002825 */   or        $a1, $zero, $zero
    /* 89890 80088C90 10000005 */  b          .L80088CA8
    /* 89894 80088C94 00000000 */   nop
  .L80088C98:
    /* 89898 80088C98 8FA50024 */  lw         $a1, 0x24($sp)
    /* 8989C 80088C9C 8FA4001C */  lw         $a0, 0x1C($sp)
    /* 898A0 80088CA0 0C022120 */  jal        __rmonSetSingleStep
    /* 898A4 80088CA4 24A50008 */   addiu     $a1, $a1, 0x8
  .L80088CA8:
    /* 898A8 80088CA8 24020001 */  addiu      $v0, $zero, 0x1
  .L80088CAC:
    /* 898AC 80088CAC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 898B0 80088CB0 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 898B4 80088CB4 03E00008 */  jr         $ra
    /* 898B8 80088CB8 00000000 */   nop
endlabel __rmonSetNextStep

/* libultra: fills in the reason of a stop. */
glabel __rmonGetExceptionStatus
    /* 898BC 80088CBC 240E0001 */  addiu      $t6, $zero, 0x1
    /* 898C0 80088CC0 240F0002 */  addiu      $t7, $zero, 0x2
    /* 898C4 80088CC4 24180002 */  addiu      $t8, $zero, 0x2
    /* 898C8 80088CC8 24190004 */  addiu      $t9, $zero, 0x4
    /* 898CC 80088CCC 24080004 */  addiu      $t0, $zero, 0x4
    /* 898D0 80088CD0 2409004C */  addiu      $t1, $zero, 0x4C
    /* 898D4 80088CD4 AC8E000C */  sw         $t6, 0xC($a0)
    /* 898D8 80088CD8 A48F0010 */  sh         $t7, 0x10($a0)
    /* 898DC 80088CDC A4800012 */  sh         $zero, 0x12($a0)
    /* 898E0 80088CE0 AC800030 */  sw         $zero, 0x30($a0)
    /* 898E4 80088CE4 A4980024 */  sh         $t8, 0x24($a0)
    /* 898E8 80088CE8 A4990026 */  sh         $t9, 0x26($a0)
    /* 898EC 80088CEC A0880004 */  sb         $t0, 0x4($a0)
    /* 898F0 80088CF0 A4800006 */  sh         $zero, 0x6($a0)
    /* 898F4 80088CF4 03E00008 */  jr         $ra
    /* 898F8 80088CF8 AC890000 */   sw        $t1, 0x0($a0)
endlabel __rmonGetExceptionStatus

/* libultra: tells the debugger that a thread stopped at a break. */
glabel __rmonSendBreakMessage
    /* 898FC 80088CFC 27BDFF90 */  addiu      $sp, $sp, -0x70
    /* 89900 80088D00 AFA40070 */  sw         $a0, 0x70($sp)
    /* 89904 80088D04 8FAE0070 */  lw         $t6, 0x70($sp)
    /* 89908 80088D08 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 8990C 80088D0C AFA50074 */  sw         $a1, 0x74($sp)
    /* 89910 80088D10 11C00003 */  beqz       $t6, .L80088D20
    /* 89914 80088D14 AFB00018 */   sw        $s0, 0x18($sp)
    /* 89918 80088D18 10000002 */  b          .L80088D24
    /* 8991C 80088D1C 01C08025 */   or        $s0, $t6, $zero
  .L80088D20:
    /* 89920 80088D20 241003EB */  addiu      $s0, $zero, 0x3EB
  .L80088D24:
    /* 89924 80088D24 00002025 */  or         $a0, $zero, $zero
    /* 89928 80088D28 02002825 */  or         $a1, $s0, $zero
    /* 8992C 80088D2C 0C021BEE */  jal        rmonGetThreadStatus
    /* 89930 80088D30 27A60024 */   addiu     $a2, $sp, 0x24
    /* 89934 80088D34 0C02232F */  jal        __rmonGetExceptionStatus
    /* 89938 80088D38 27A40024 */   addiu     $a0, $sp, 0x24
    /* 8993C 80088D3C 8FAF0074 */  lw         $t7, 0x74($sp)
    /* 89940 80088D40 2401000F */  addiu      $at, $zero, 0xF
    /* 89944 80088D44 15E10005 */  bne        $t7, $at, .L80088D5C
    /* 89948 80088D48 00000000 */   nop
    /* 8994C 80088D4C 24180001 */  addiu      $t8, $zero, 0x1
    /* 89950 80088D50 24190002 */  addiu      $t9, $zero, 0x2
    /* 89954 80088D54 A7B80048 */  sh         $t8, 0x48($sp)
    /* 89958 80088D58 A7B9004A */  sh         $t9, 0x4A($sp)
  .L80088D5C:
    /* 8995C 80088D5C 8FA80074 */  lw         $t0, 0x74($sp)
    /* 89960 80088D60 29010010 */  slti       $at, $t0, 0x10
    /* 89964 80088D64 10200003 */  beqz       $at, .L80088D74
    /* 89968 80088D68 00000000 */   nop
    /* 8996C 80088D6C 10000004 */  b          .L80088D80
    /* 89970 80088D70 AFA00074 */   sw        $zero, 0x74($sp)
  .L80088D74:
    /* 89974 80088D74 8FA90074 */  lw         $t1, 0x74($sp)
    /* 89978 80088D78 252AFFF0 */  addiu      $t2, $t1, -0x10
    /* 8997C 80088D7C AFAA0074 */  sw         $t2, 0x74($sp)
  .L80088D80:
    /* 89980 80088D80 8FAB0074 */  lw         $t3, 0x74($sp)
    /* 89984 80088D84 11600003 */  beqz       $t3, .L80088D94
    /* 89988 80088D88 00000000 */   nop
    /* 8998C 80088D8C 240C000D */  addiu      $t4, $zero, 0xD
    /* 89990 80088D90 AFAC0040 */  sw         $t4, 0x40($sp)
  .L80088D94:
    /* 89994 80088D94 27A40024 */  addiu      $a0, $sp, 0x24
    /* 89998 80088D98 2405004C */  addiu      $a1, $zero, 0x4C
    /* 8999C 80088D9C 0C0223FE */  jal        __rmonSendReply
    /* 899A0 80088DA0 24060002 */   addiu     $a2, $zero, 0x2
    /* 899A4 80088DA4 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 899A8 80088DA8 8FB00018 */  lw         $s0, 0x18($sp)
    /* 899AC 80088DAC 27BD0070 */  addiu      $sp, $sp, 0x70
    /* 899B0 80088DB0 03E00008 */  jr         $ra
    /* 899B4 80088DB4 00000000 */   nop
endlabel __rmonSendBreakMessage

/* libultra: break event: remove step breaks, stop threads, report. */
glabel __rmonHandleBreak
    /* 899B8 80088DB8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 899BC 80088DBC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 899C0 80088DC0 0C02214B */  jal        __rmonClearSingleStep
    /* 899C4 80088DC4 00000000 */   nop
    /* 899C8 80088DC8 0C021B5F */  jal        __rmonStopUserThreads
    /* 899CC 80088DCC 00002025 */   or        $a0, $zero, $zero
    /* 899D0 80088DD0 0C0223A0 */  jal        __rmonReportStopped
    /* 899D4 80088DD4 00000000 */   nop
    /* 899D8 80088DD8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 899DC 80088DDC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 899E0 80088DE0 03E00008 */  jr         $ra
    /* 899E4 80088DE4 00000000 */   nop
endlabel __rmonHandleBreak

/* libultra: RSP break event: step back and report. */
glabel __rmonHandleRspBreak
    /* 899E8 80088DE8 27BDFF90 */  addiu      $sp, $sp, -0x70
    /* 899EC 80088DEC AFBF001C */  sw         $ra, 0x1C($sp)
    /* 899F0 80088DF0 AFB00018 */  sw         $s0, 0x18($sp)
    /* 899F4 80088DF4 0C0218EE */  jal        __rmonReadWordAt
    /* 899F8 80088DF8 3C040408 */   lui       $a0, (0x4080000 >> 16)
    /* 899FC 80088DFC 00408025 */  or         $s0, $v0, $zero
    /* 89A00 80088E00 2605FFFC */  addiu      $a1, $s0, -0x4
    /* 89A04 80088E04 0C0218DC */  jal        __rmonWriteWordTo
    /* 89A08 80088E08 3C040408 */   lui       $a0, (0x4080000 >> 16)
    /* 89A0C 80088E0C 24040001 */  addiu      $a0, $zero, 0x1
    /* 89A10 80088E10 240503E8 */  addiu      $a1, $zero, 0x3E8
    /* 89A14 80088E14 0C021BEE */  jal        rmonGetThreadStatus
    /* 89A18 80088E18 27A60024 */   addiu     $a2, $sp, 0x24
    /* 89A1C 80088E1C 0C02232F */  jal        __rmonGetExceptionStatus
    /* 89A20 80088E20 27A40024 */   addiu     $a0, $sp, 0x24
    /* 89A24 80088E24 27A40024 */  addiu      $a0, $sp, 0x24
    /* 89A28 80088E28 2405004C */  addiu      $a1, $zero, 0x4C
    /* 89A2C 80088E2C 0C0223FE */  jal        __rmonSendReply
    /* 89A30 80088E30 24060002 */   addiu     $a2, $zero, 0x2
    /* 89A34 80088E34 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 89A38 80088E38 240E0001 */  addiu      $t6, $zero, 0x1
    /* 89A3C 80088E3C 3C01800D */  lui        $at, %hi(D_800D3EE8)
    /* 89A40 80088E40 8FB00018 */  lw         $s0, 0x18($sp)
    /* 89A44 80088E44 A02E3EE8 */  sb         $t6, %lo(D_800D3EE8)($at)
    /* 89A48 80088E48 03E00008 */  jr         $ra
    /* 89A4C 80088E4C 27BD0070 */   addiu     $sp, $sp, 0x70
endlabel __rmonHandleRspBreak

/* libultra: fault event: mask, stop threads, report. */
glabel __rmonHandleFault
    /* 89A50 80088E50 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 89A54 80088E54 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 89A58 80088E58 0C021B20 */  jal        __rmonMaskIdleThreadInts
    /* 89A5C 80088E5C 00000000 */   nop
    /* 89A60 80088E60 0C021B5F */  jal        __rmonStopUserThreads
    /* 89A64 80088E64 00002025 */   or        $a0, $zero, $zero
    /* 89A68 80088E68 0C0223A0 */  jal        __rmonReportStopped
    /* 89A6C 80088E6C 00000000 */   nop
    /* 89A70 80088E70 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 89A74 80088E74 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 89A78 80088E78 03E00008 */  jr         $ra
    /* 89A7C 80088E7C 00000000 */   nop
endlabel __rmonHandleFault

/* libultra: goes through all threads and reports break and fault flags. */
glabel __rmonReportStopped
    /* 89A80 80088E80 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 89A84 80088E84 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 89A88 80088E88 0C01FA14 */  jal        __osGetActiveQueue
    /* 89A8C 80088E8C AFB00018 */   sw        $s0, 0x18($sp)
    /* 89A90 80088E90 00408025 */  or         $s0, $v0, $zero
    /* 89A94 80088E94 8E0E0004 */  lw         $t6, 0x4($s0)
    /* 89A98 80088E98 2401FFFF */  addiu      $at, $zero, -0x1
    /* 89A9C 80088E9C 11C1002A */  beq        $t6, $at, .L80088F48
    /* 89AA0 80088EA0 00000000 */   nop
  .L80088EA4:
    /* 89AA4 80088EA4 8E0F0004 */  lw         $t7, 0x4($s0)
    /* 89AA8 80088EA8 19E00022 */  blez       $t7, .L80088F34
    /* 89AAC 80088EAC 00000000 */   nop
    /* 89AB0 80088EB0 8E180004 */  lw         $t8, 0x4($s0)
    /* 89AB4 80088EB4 2B010080 */  slti       $at, $t8, 0x80
    /* 89AB8 80088EB8 1020001E */  beqz       $at, .L80088F34
    /* 89ABC 80088EBC 00000000 */   nop
    /* 89AC0 80088EC0 96190012 */  lhu        $t9, 0x12($s0)
    /* 89AC4 80088EC4 33280001 */  andi       $t0, $t9, 0x1
    /* 89AC8 80088EC8 11000011 */  beqz       $t0, .L80088F10
    /* 89ACC 80088ECC 00000000 */   nop
    /* 89AD0 80088ED0 8E09011C */  lw         $t1, 0x11C($s0)
    /* 89AD4 80088ED4 3C01FC00 */  lui        $at, (0xFC00003F >> 16)
    /* 89AD8 80088ED8 3421003F */  ori        $at, $at, (0xFC00003F & 0xFFFF)
    /* 89ADC 80088EDC 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 89AE0 80088EE0 01415824 */  and        $t3, $t2, $at
    /* 89AE4 80088EE4 2401000D */  addiu      $at, $zero, 0xD
    /* 89AE8 80088EE8 15610006 */  bne        $t3, $at, .L80088F04
    /* 89AEC 80088EEC AFAA0020 */   sw        $t2, 0x20($sp)
    /* 89AF0 80088EF0 8E040014 */  lw         $a0, 0x14($s0)
    /* 89AF4 80088EF4 0C02233F */  jal        __rmonSendBreakMessage
    /* 89AF8 80088EF8 000A2983 */   sra       $a1, $t2, 6
    /* 89AFC 80088EFC 10000004 */  b          .L80088F10
    /* 89B00 80088F00 00000000 */   nop
  .L80088F04:
    /* 89B04 80088F04 8E040014 */  lw         $a0, 0x14($s0)
    /* 89B08 80088F08 0C02233F */  jal        __rmonSendBreakMessage
    /* 89B0C 80088F0C 00002825 */   or        $a1, $zero, $zero
  .L80088F10:
    /* 89B10 80088F10 960C0012 */  lhu        $t4, 0x12($s0)
    /* 89B14 80088F14 318D0002 */  andi       $t5, $t4, 0x2
    /* 89B18 80088F18 11A00006 */  beqz       $t5, .L80088F34
    /* 89B1C 80088F1C 00000000 */   nop
    /* 89B20 80088F20 0C020B78 */  jal        __rmonSendFault
    /* 89B24 80088F24 02002025 */   or        $a0, $s0, $zero
    /* 89B28 80088F28 8E040014 */  lw         $a0, 0x14($s0)
    /* 89B2C 80088F2C 0C02233F */  jal        __rmonSendBreakMessage
    /* 89B30 80088F30 2405000F */   addiu     $a1, $zero, 0xF
  .L80088F34:
    /* 89B34 80088F34 8E10000C */  lw         $s0, 0xC($s0)
    /* 89B38 80088F38 2401FFFF */  addiu      $at, $zero, -0x1
    /* 89B3C 80088F3C 8E0E0004 */  lw         $t6, 0x4($s0)
    /* 89B40 80088F40 15C1FFD8 */  bne        $t6, $at, .L80088EA4
    /* 89B44 80088F44 00000000 */   nop
  .L80088F48:
    /* 89B48 80088F48 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 89B4C 80088F4C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 89B50 80088F50 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 89B54 80088F54 03E00008 */  jr         $ra
    /* 89B58 80088F58 00000000 */   nop
endlabel __rmonReportStopped
    /* 89B5C 80088F5C 00000000 */  nop
