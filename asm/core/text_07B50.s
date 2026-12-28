.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Loads VOXMAP.tab and VOXOBJ.tab (files 0x1C and 0x39) and clears the cache of six voxel maps. */
glabel voxInit
    /* 7B50 80006F50 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7B54 80006F54 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7B58 80006F58 3C04800A */  lui        $a0, %hi(D_800A7C70)
    /* 7B5C 80006F5C 24847C70 */  addiu      $a0, $a0, %lo(D_800A7C70)
    /* 7B60 80006F60 0C004986 */  jal        queueLoadFile
    /* 7B64 80006F64 2405001C */   addiu     $a1, $zero, 0x1C
    /* 7B68 80006F68 3C04800A */  lui        $a0, %hi(D_800A7C74)
    /* 7B6C 80006F6C 24847C74 */  addiu      $a0, $a0, %lo(D_800A7C74)
    /* 7B70 80006F70 0C004986 */  jal        queueLoadFile
    /* 7B74 80006F74 24050039 */   addiu     $a1, $zero, 0x39
    /* 7B78 80006F78 3C04800A */  lui        $a0, %hi(D_800A7C74)
    /* 7B7C 80006F7C 8C847C74 */  lw         $a0, %lo(D_800A7C74)($a0)
    /* 7B80 80006F80 2403FFFF */  addiu      $v1, $zero, -0x1
    /* 7B84 80006F84 00005025 */  or         $t2, $zero, $zero
    /* 7B88 80006F88 8C8E0000 */  lw         $t6, 0x0($a0)
    /* 7B8C 80006F8C 3C01800A */  lui        $at, %hi(D_800A7D0C)
    /* 7B90 80006F90 24050010 */  addiu      $a1, $zero, 0x10
    /* 7B94 80006F94 106E0007 */  beq        $v1, $t6, .L80006FB4
    /* 7B98 80006F98 00003025 */   or        $a2, $zero, $zero
    /* 7B9C 80006F9C 00801025 */  or         $v0, $a0, $zero
    /* 7BA0 80006FA0 8C4F0004 */  lw         $t7, 0x4($v0)
  .L80006FA4:
    /* 7BA4 80006FA4 254A0001 */  addiu      $t2, $t2, 0x1
    /* 7BA8 80006FA8 24420004 */  addiu      $v0, $v0, 0x4
    /* 7BAC 80006FAC 546FFFFD */  bnel       $v1, $t7, .L80006FA4
    /* 7BB0 80006FB0 8C4F0004 */   lw        $t7, 0x4($v0)
  .L80006FB4:
    /* 7BB4 80006FB4 254AFFFF */  addiu      $t2, $t2, -0x1
    /* 7BB8 80006FB8 AC2A7D0C */  sw         $t2, %lo(D_800A7D0C)($at)
    /* 7BBC 80006FBC 0C005AAA */  jal        mmAlloc
    /* 7BC0 80006FC0 24040280 */   addiu     $a0, $zero, 0x280
    /* 7BC4 80006FC4 3C0B800A */  lui        $t3, %hi(D_800A7C78)
    /* 7BC8 80006FC8 256B7C78 */  addiu      $t3, $t3, %lo(D_800A7C78)
    /* 7BCC 80006FCC AD620000 */  sw         $v0, 0x0($t3)
    /* 7BD0 80006FD0 3C01800A */  lui        $at, %hi(D_800A7C80)
    /* 7BD4 80006FD4 AC207C80 */  sw         $zero, %lo(D_800A7C80)($at)
    /* 7BD8 80006FD8 3C01800A */  lui        $at, %hi(D_800A7CB8)
    /* 7BDC 80006FDC 2418FFFE */  addiu      $t8, $zero, -0x2
    /* 7BE0 80006FE0 AC387CB8 */  sw         $t8, %lo(D_800A7CB8)($at)
    /* 7BE4 80006FE4 3C01800A */  lui        $at, %hi(D_800A7CD0)
    /* 7BE8 80006FE8 3C094000 */  lui        $t1, (0x40000000 >> 16)
    /* 7BEC 80006FEC AC297CD0 */  sw         $t1, %lo(D_800A7CD0)($at)
    /* 7BF0 80006FF0 3C01800A */  lui        $at, %hi(D_800A7CE8)
    /* 7BF4 80006FF4 A0207CE8 */  sb         $zero, %lo(D_800A7CE8)($at)
    /* 7BF8 80006FF8 3C01800A */  lui        $at, %hi(D_800A7CF0)
    /* 7BFC 80006FFC A4207CF0 */  sh         $zero, %lo(D_800A7CF0)($at)
    /* 7C00 80007000 A4207CF2 */  sh         $zero, %lo(D_800A7CF2)($at)
    /* 7C04 80007004 3C01800A */  lui        $at, %hi(D_800A7C84)
    /* 7C08 80007008 AC207C84 */  sw         $zero, %lo(D_800A7C84)($at)
    /* 7C0C 8000700C 3C01800A */  lui        $at, %hi(D_800A7CBC)
    /* 7C10 80007010 2419FFFE */  addiu      $t9, $zero, -0x2
    /* 7C14 80007014 AC397CBC */  sw         $t9, %lo(D_800A7CBC)($at)
    /* 7C18 80007018 3C01800A */  lui        $at, %hi(D_800A7CD4)
    /* 7C1C 8000701C AC297CD4 */  sw         $t1, %lo(D_800A7CD4)($at)
    /* 7C20 80007020 3C01800A */  lui        $at, %hi(D_800A7CE9)
    /* 7C24 80007024 A0207CE9 */  sb         $zero, %lo(D_800A7CE9)($at)
    /* 7C28 80007028 3C01800A */  lui        $at, %hi(D_800A7CF4)
    /* 7C2C 8000702C A4207CF4 */  sh         $zero, %lo(D_800A7CF4)($at)
    /* 7C30 80007030 A4207CF6 */  sh         $zero, %lo(D_800A7CF6)($at)
    /* 7C34 80007034 240A0002 */  addiu      $t2, $zero, 0x2
    /* 7C38 80007038 3C18800A */  lui        $t8, %hi(D_800A7CF0)
    /* 7C3C 8000703C 000A1880 */  sll        $v1, $t2, 2
    /* 7C40 80007040 27187CF0 */  addiu      $t8, $t8, %lo(D_800A7CF0)
    /* 7C44 80007044 00781021 */  addu       $v0, $v1, $t8
    /* 7C48 80007048 3C0C800A */  lui        $t4, %hi(D_800A7C80)
    /* 7C4C 8000704C 3C0D800A */  lui        $t5, %hi(D_800A7CB8)
    /* 7C50 80007050 3C0E800A */  lui        $t6, %hi(D_800A7CD0)
    /* 7C54 80007054 3C0F800A */  lui        $t7, %hi(D_800A7CE8)
    /* 7C58 80007058 258C7C80 */  addiu      $t4, $t4, %lo(D_800A7C80)
    /* 7C5C 8000705C 25AD7CB8 */  addiu      $t5, $t5, %lo(D_800A7CB8)
    /* 7C60 80007060 25CE7CD0 */  addiu      $t6, $t6, %lo(D_800A7CD0)
    /* 7C64 80007064 25EF7CE8 */  addiu      $t7, $t7, %lo(D_800A7CE8)
    /* 7C68 80007068 2408FFFE */  addiu      $t0, $zero, -0x2
    /* 7C6C 8000706C 006C2021 */  addu       $a0, $v1, $t4
    /* 7C70 80007070 006D2821 */  addu       $a1, $v1, $t5
    /* 7C74 80007074 006E3021 */  addu       $a2, $v1, $t6
    /* 7C78 80007078 014F3821 */  addu       $a3, $t2, $t7
    /* 7C7C 8000707C AC800000 */  sw         $zero, 0x0($a0)
    /* 7C80 80007080 ACA80000 */  sw         $t0, 0x0($a1)
    /* 7C84 80007084 ACC90000 */  sw         $t1, 0x0($a2)
    /* 7C88 80007088 A0E00000 */  sb         $zero, 0x0($a3)
    /* 7C8C 8000708C A4400000 */  sh         $zero, 0x0($v0)
    /* 7C90 80007090 A4400002 */  sh         $zero, 0x2($v0)
    /* 7C94 80007094 A0E00001 */  sb         $zero, 0x1($a3)
    /* 7C98 80007098 A0E00002 */  sb         $zero, 0x2($a3)
    /* 7C9C 8000709C A0E00003 */  sb         $zero, 0x3($a3)
    /* 7CA0 800070A0 ACC90004 */  sw         $t1, 0x4($a2)
    /* 7CA4 800070A4 ACC90008 */  sw         $t1, 0x8($a2)
    /* 7CA8 800070A8 ACC9000C */  sw         $t1, 0xC($a2)
    /* 7CAC 800070AC ACA80004 */  sw         $t0, 0x4($a1)
    /* 7CB0 800070B0 ACA80008 */  sw         $t0, 0x8($a1)
    /* 7CB4 800070B4 ACA8000C */  sw         $t0, 0xC($a1)
    /* 7CB8 800070B8 AC800004 */  sw         $zero, 0x4($a0)
    /* 7CBC 800070BC AC800008 */  sw         $zero, 0x8($a0)
    /* 7CC0 800070C0 AC80000C */  sw         $zero, 0xC($a0)
    /* 7CC4 800070C4 A4400004 */  sh         $zero, 0x4($v0)
    /* 7CC8 800070C8 A4400006 */  sh         $zero, 0x6($v0)
    /* 7CCC 800070CC A4400008 */  sh         $zero, 0x8($v0)
    /* 7CD0 800070D0 A440000A */  sh         $zero, 0xA($v0)
    /* 7CD4 800070D4 A440000C */  sh         $zero, 0xC($v0)
    /* 7CD8 800070D8 A440000E */  sh         $zero, 0xE($v0)
    /* 7CDC 800070DC 8D790000 */  lw         $t9, 0x0($t3)
    /* 7CE0 800070E0 3C01800A */  lui        $at, %hi(D_800A7C98)
    /* 7CE4 800070E4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7CE8 800070E8 AC397C98 */  sw         $t9, %lo(D_800A7C98)($at)
    /* 7CEC 800070EC 3C01800A */  lui        $at, %hi(D_800A7D08)
    /* 7CF0 800070F0 AC207D08 */  sw         $zero, %lo(D_800A7D08)($at)
    /* 7CF4 800070F4 03E00008 */  jr         $ra
    /* 7CF8 800070F8 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel voxInit

/* Frees the voxel maps, both tables and the scratch buffer. */
glabel voxFree
    /* 7CFC 800070FC 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7D00 80007100 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7D04 80007104 AFB10018 */  sw         $s1, 0x18($sp)
    /* 7D08 80007108 AFB00014 */  sw         $s0, 0x14($sp)
    /* 7D0C 8000710C 3C10800A */  lui        $s0, %hi(D_800A7C80)
    /* 7D10 80007110 3C11800A */  lui        $s1, %hi(D_800A7C98)
    /* 7D14 80007114 26317C98 */  addiu      $s1, $s1, %lo(D_800A7C98)
    /* 7D18 80007118 26107C80 */  addiu      $s0, $s0, %lo(D_800A7C80)
    /* 7D1C 8000711C 8E040000 */  lw         $a0, 0x0($s0)
  .L80007120:
    /* 7D20 80007120 50800005 */  beql       $a0, $zero, .L80007138
    /* 7D24 80007124 26100004 */   addiu     $s0, $s0, 0x4
    /* 7D28 80007128 0C005CBA */  jal        mmFree
    /* 7D2C 8000712C 00000000 */   nop
    /* 7D30 80007130 AE000000 */  sw         $zero, 0x0($s0)
    /* 7D34 80007134 26100004 */  addiu      $s0, $s0, 0x4
  .L80007138:
    /* 7D38 80007138 5611FFF9 */  bnel       $s0, $s1, .L80007120
    /* 7D3C 8000713C 8E040000 */   lw        $a0, 0x0($s0)
    /* 7D40 80007140 3C04800A */  lui        $a0, %hi(D_800A7C70)
    /* 7D44 80007144 0C005CBA */  jal        mmFree
    /* 7D48 80007148 8C847C70 */   lw        $a0, %lo(D_800A7C70)($a0)
    /* 7D4C 8000714C 3C04800A */  lui        $a0, %hi(D_800A7C74)
    /* 7D50 80007150 0C005CBA */  jal        mmFree
    /* 7D54 80007154 8C847C74 */   lw        $a0, %lo(D_800A7C74)($a0)
    /* 7D58 80007158 3C04800A */  lui        $a0, %hi(D_800A7C78)
    /* 7D5C 8000715C 0C005CBA */  jal        mmFree
    /* 7D60 80007160 8C847C78 */   lw        $a0, %lo(D_800A7C78)($a0)
    /* 7D64 80007164 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7D68 80007168 8FB00014 */  lw         $s0, 0x14($sp)
    /* 7D6C 8000716C 8FB10018 */  lw         $s1, 0x18($sp)
    /* 7D70 80007170 03E00008 */  jr         $ra
    /* 7D74 80007174 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel voxFree

/* Once per frame: adds one to the age of each of the six cached voxel maps. */
glabel voxAgeCache
    /* 7D78 80007178 3C02800A */  lui        $v0, %hi(D_800A7CD0)
    /* 7D7C 8000717C 8C427CD0 */  lw         $v0, %lo(D_800A7CD0)($v0)
    /* 7D80 80007180 3C053FFF */  lui        $a1, (0x3FFFFFFF >> 16)
    /* 7D84 80007184 34A5FFFF */  ori        $a1, $a1, (0x3FFFFFFF & 0xFFFF)
    /* 7D88 80007188 0045082A */  slt        $at, $v0, $a1
    /* 7D8C 8000718C 10200004 */  beqz       $at, .L800071A0
    /* 7D90 80007190 3C0F800A */   lui       $t7, %hi(D_800A7CD0)
    /* 7D94 80007194 24420001 */  addiu      $v0, $v0, 0x1
    /* 7D98 80007198 3C01800A */  lui        $at, %hi(D_800A7CD0)
    /* 7D9C 8000719C AC227CD0 */  sw         $v0, %lo(D_800A7CD0)($at)
  .L800071A0:
    /* 7DA0 800071A0 3C02800A */  lui        $v0, %hi(D_800A7CD4)
    /* 7DA4 800071A4 8C427CD4 */  lw         $v0, %lo(D_800A7CD4)($v0)
    /* 7DA8 800071A8 25EF7CD0 */  addiu      $t7, $t7, %lo(D_800A7CD0)
    /* 7DAC 800071AC 0045082A */  slt        $at, $v0, $a1
    /* 7DB0 800071B0 10200003 */  beqz       $at, .L800071C0
    /* 7DB4 800071B4 24420001 */   addiu     $v0, $v0, 0x1
    /* 7DB8 800071B8 3C01800A */  lui        $at, %hi(D_800A7CD4)
    /* 7DBC 800071BC AC227CD4 */  sw         $v0, %lo(D_800A7CD4)($at)
  .L800071C0:
    /* 7DC0 800071C0 24020002 */  addiu      $v0, $zero, 0x2
    /* 7DC4 800071C4 00027080 */  sll        $t6, $v0, 2
    /* 7DC8 800071C8 01CF1821 */  addu       $v1, $t6, $t7
    /* 7DCC 800071CC 8C640000 */  lw         $a0, 0x0($v1)
    /* 7DD0 800071D0 0085082A */  slt        $at, $a0, $a1
    /* 7DD4 800071D4 10200002 */  beqz       $at, .L800071E0
    /* 7DD8 800071D8 24980001 */   addiu     $t8, $a0, 0x1
    /* 7DDC 800071DC AC780000 */  sw         $t8, 0x0($v1)
  .L800071E0:
    /* 7DE0 800071E0 8C620004 */  lw         $v0, 0x4($v1)
    /* 7DE4 800071E4 0045082A */  slt        $at, $v0, $a1
    /* 7DE8 800071E8 10200002 */  beqz       $at, .L800071F4
    /* 7DEC 800071EC 24590001 */   addiu     $t9, $v0, 0x1
    /* 7DF0 800071F0 AC790004 */  sw         $t9, 0x4($v1)
  .L800071F4:
    /* 7DF4 800071F4 8C620008 */  lw         $v0, 0x8($v1)
    /* 7DF8 800071F8 0045082A */  slt        $at, $v0, $a1
    /* 7DFC 800071FC 10200002 */  beqz       $at, .L80007208
    /* 7E00 80007200 24480001 */   addiu     $t0, $v0, 0x1
    /* 7E04 80007204 AC680008 */  sw         $t0, 0x8($v1)
  .L80007208:
    /* 7E08 80007208 8C62000C */  lw         $v0, 0xC($v1)
    /* 7E0C 8000720C 0045082A */  slt        $at, $v0, $a1
    /* 7E10 80007210 10200002 */  beqz       $at, .L8000721C
    /* 7E14 80007214 24490001 */   addiu     $t1, $v0, 0x1
    /* 7E18 80007218 AC69000C */  sw         $t1, 0xC($v1)
  .L8000721C:
    /* 7E1C 8000721C 03E00008 */  jr         $ra
    /* 7E20 80007220 00000000 */   nop
endlabel voxAgeCache

/* Locks the oldest cached voxel map and returns its buffer. */
glabel voxBorrowSlot
    /* 7E24 80007224 3C0E800A */  lui        $t6, %hi(D_800A7CE8)
    /* 7E28 80007228 91CE7CE8 */  lbu        $t6, %lo(D_800A7CE8)($t6)
    /* 7E2C 8000722C 2402FFFF */  addiu      $v0, $zero, -0x1
    /* 7E30 80007230 2403FFFF */  addiu      $v1, $zero, -0x1
    /* 7E34 80007234 15C00007 */  bnez       $t6, .L80007254
    /* 7E38 80007238 3C0F800A */   lui       $t7, %hi(D_800A7CE9)
    /* 7E3C 8000723C 3C04800A */  lui        $a0, %hi(D_800A7CD0)
    /* 7E40 80007240 8C847CD0 */  lw         $a0, %lo(D_800A7CD0)($a0)
    /* 7E44 80007244 04800003 */  bltz       $a0, .L80007254
    /* 7E48 80007248 00000000 */   nop
    /* 7E4C 8000724C 00001825 */  or         $v1, $zero, $zero
    /* 7E50 80007250 00801025 */  or         $v0, $a0, $zero
  .L80007254:
    /* 7E54 80007254 91EF7CE9 */  lbu        $t7, %lo(D_800A7CE9)($t7)
    /* 7E58 80007258 3C07800A */  lui        $a3, %hi(D_800A7CE8)
    /* 7E5C 8000725C 24E77CE8 */  addiu      $a3, $a3, %lo(D_800A7CE8)
    /* 7E60 80007260 15E00007 */  bnez       $t7, .L80007280
    /* 7E64 80007264 3C04800A */   lui       $a0, %hi(D_800A7CD4)
    /* 7E68 80007268 8C847CD4 */  lw         $a0, %lo(D_800A7CD4)($a0)
    /* 7E6C 8000726C 0044082A */  slt        $at, $v0, $a0
    /* 7E70 80007270 50200004 */  beql       $at, $zero, .L80007284
    /* 7E74 80007274 24040002 */   addiu     $a0, $zero, 0x2
    /* 7E78 80007278 24030001 */  addiu      $v1, $zero, 0x1
    /* 7E7C 8000727C 00801025 */  or         $v0, $a0, $zero
  .L80007280:
    /* 7E80 80007280 24040002 */  addiu      $a0, $zero, 0x2
  .L80007284:
    /* 7E84 80007284 00E42821 */  addu       $a1, $a3, $a0
    /* 7E88 80007288 90B80000 */  lbu        $t8, 0x0($a1)
    /* 7E8C 8000728C 3C08800A */  lui        $t0, %hi(D_800A7CD0)
    /* 7E90 80007290 25087CD0 */  addiu      $t0, $t0, %lo(D_800A7CD0)
    /* 7E94 80007294 17000008 */  bnez       $t8, .L800072B8
    /* 7E98 80007298 0004C880 */   sll       $t9, $a0, 2
    /* 7E9C 8000729C 01194821 */  addu       $t1, $t0, $t9
    /* 7EA0 800072A0 8D260000 */  lw         $a2, 0x0($t1)
    /* 7EA4 800072A4 0046082A */  slt        $at, $v0, $a2
    /* 7EA8 800072A8 50200004 */  beql       $at, $zero, .L800072BC
    /* 7EAC 800072AC 90AA0001 */   lbu       $t2, 0x1($a1)
    /* 7EB0 800072B0 00801825 */  or         $v1, $a0, $zero
    /* 7EB4 800072B4 00C01025 */  or         $v0, $a2, $zero
  .L800072B8:
    /* 7EB8 800072B8 90AA0001 */  lbu        $t2, 0x1($a1)
  .L800072BC:
    /* 7EBC 800072BC 3C08800A */  lui        $t0, %hi(D_800A7CD0)
    /* 7EC0 800072C0 00045880 */  sll        $t3, $a0, 2
    /* 7EC4 800072C4 15400008 */  bnez       $t2, .L800072E8
    /* 7EC8 800072C8 25087CD0 */   addiu     $t0, $t0, %lo(D_800A7CD0)
    /* 7ECC 800072CC 010B6021 */  addu       $t4, $t0, $t3
    /* 7ED0 800072D0 8D860004 */  lw         $a2, 0x4($t4)
    /* 7ED4 800072D4 0046082A */  slt        $at, $v0, $a2
    /* 7ED8 800072D8 50200004 */  beql       $at, $zero, .L800072EC
    /* 7EDC 800072DC 90AD0002 */   lbu       $t5, 0x2($a1)
    /* 7EE0 800072E0 24830001 */  addiu      $v1, $a0, 0x1
    /* 7EE4 800072E4 00C01025 */  or         $v0, $a2, $zero
  .L800072E8:
    /* 7EE8 800072E8 90AD0002 */  lbu        $t5, 0x2($a1)
  .L800072EC:
    /* 7EEC 800072EC 00047080 */  sll        $t6, $a0, 2
    /* 7EF0 800072F0 010E7821 */  addu       $t7, $t0, $t6
    /* 7EF4 800072F4 15A00007 */  bnez       $t5, .L80007314
    /* 7EF8 800072F8 0004C880 */   sll       $t9, $a0, 2
    /* 7EFC 800072FC 8DE60008 */  lw         $a2, 0x8($t7)
    /* 7F00 80007300 0046082A */  slt        $at, $v0, $a2
    /* 7F04 80007304 50200004 */  beql       $at, $zero, .L80007318
    /* 7F08 80007308 90B80003 */   lbu       $t8, 0x3($a1)
    /* 7F0C 8000730C 24830002 */  addiu      $v1, $a0, 0x2
    /* 7F10 80007310 00C01025 */  or         $v0, $a2, $zero
  .L80007314:
    /* 7F14 80007314 90B80003 */  lbu        $t8, 0x3($a1)
  .L80007318:
    /* 7F18 80007318 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 7F1C 8000731C 01194821 */  addu       $t1, $t0, $t9
    /* 7F20 80007320 17000006 */  bnez       $t8, .L8000733C
    /* 7F24 80007324 3C0B4000 */   lui       $t3, (0x40000000 >> 16)
    /* 7F28 80007328 8D2A000C */  lw         $t2, 0xC($t1)
    /* 7F2C 8000732C 004A082A */  slt        $at, $v0, $t2
    /* 7F30 80007330 10200002 */  beqz       $at, .L8000733C
    /* 7F34 80007334 00000000 */   nop
    /* 7F38 80007338 24830003 */  addiu      $v1, $a0, 0x3
  .L8000733C:
    /* 7F3C 8000733C 1065000D */  beq        $v1, $a1, .L80007374
    /* 7F40 80007340 00032080 */   sll       $a0, $v1, 2
    /* 7F44 80007344 01046021 */  addu       $t4, $t0, $a0
    /* 7F48 80007348 3C01800A */  lui        $at, %hi(D_800A7CB8)
    /* 7F4C 8000734C AD8B0000 */  sw         $t3, 0x0($t4)
    /* 7F50 80007350 00240821 */  addu       $at, $at, $a0
    /* 7F54 80007354 AC257CB8 */  sw         $a1, %lo(D_800A7CB8)($at)
    /* 7F58 80007358 240D0001 */  addiu      $t5, $zero, 0x1
    /* 7F5C 8000735C 00E37021 */  addu       $t6, $a3, $v1
    /* 7F60 80007360 3C02800A */  lui        $v0, %hi(D_800A7C80)
    /* 7F64 80007364 A1CD0000 */  sb         $t5, 0x0($t6)
    /* 7F68 80007368 00441021 */  addu       $v0, $v0, $a0
    /* 7F6C 8000736C 03E00008 */  jr         $ra
    /* 7F70 80007370 8C427C80 */   lw        $v0, %lo(D_800A7C80)($v0)
  .L80007374:
    /* 7F74 80007374 00001025 */  or         $v0, $zero, $zero
    /* 7F78 80007378 03E00008 */  jr         $ra
    /* 7F7C 8000737C 00000000 */   nop
endlabel voxBorrowSlot

/* Unlocks the buffer that voxBorrowSlot returned. */
glabel voxReturnSlot
    /* 7F80 80007380 3C05800A */  lui        $a1, %hi(D_800A7CE8)
    /* 7F84 80007384 3C03800A */  lui        $v1, %hi(D_800A7C80)
    /* 7F88 80007388 24637C80 */  addiu      $v1, $v1, %lo(D_800A7C80)
    /* 7F8C 8000738C 24A57CE8 */  addiu      $a1, $a1, %lo(D_800A7CE8)
    /* 7F90 80007390 00001025 */  or         $v0, $zero, $zero
    /* 7F94 80007394 00027080 */  sll        $t6, $v0, 2
  .L80007398:
    /* 7F98 80007398 006E7821 */  addu       $t7, $v1, $t6
    /* 7F9C 8000739C 8DF80000 */  lw         $t8, 0x0($t7)
    /* 7FA0 800073A0 00A2C821 */  addu       $t9, $a1, $v0
    /* 7FA4 800073A4 54980004 */  bnel       $a0, $t8, .L800073B8
    /* 7FA8 800073A8 24420001 */   addiu     $v0, $v0, 0x1
    /* 7FAC 800073AC A3200000 */  sb         $zero, 0x0($t9)
    /* 7FB0 800073B0 24020006 */  addiu      $v0, $zero, 0x6
    /* 7FB4 800073B4 24420001 */  addiu      $v0, $v0, 0x1
  .L800073B8:
    /* 7FB8 800073B8 28410006 */  slti       $at, $v0, 0x6
    /* 7FBC 800073BC 5420FFF6 */  bnel       $at, $zero, .L80007398
    /* 7FC0 800073C0 00027080 */   sll       $t6, $v0, 2
    /* 7FC4 800073C4 03E00008 */  jr         $ra
    /* 7FC8 800073C8 00000000 */   nop
endlabel voxReturnSlot

/* Frees a cache slot and loads another voxel map into it. */
glabel voxLoadIntoSlot
    /* 7FCC 800073CC 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7FD0 800073D0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7FD4 800073D4 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7FD8 800073D8 AFA60028 */  sw         $a2, 0x28($sp)
    /* 7FDC 800073DC AFA7002C */  sw         $a3, 0x2C($sp)
    /* 7FE0 800073E0 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 7FE4 800073E4 3C0E800A */  lui        $t6, %hi(D_800A7C70)
    /* 7FE8 800073E8 8DCE7C70 */  lw         $t6, %lo(D_800A7C70)($t6)
    /* 7FEC 800073EC 000FC080 */  sll        $t8, $t7, 2
    /* 7FF0 800073F0 3C0B800A */  lui        $t3, %hi(D_800A7C80)
    /* 7FF4 800073F4 01D81021 */  addu       $v0, $t6, $t8
    /* 7FF8 800073F8 8C590004 */  lw         $t9, 0x4($v0)
    /* 7FFC 800073FC 8C480000 */  lw         $t0, 0x0($v0)
    /* 8000 80007400 256B7C80 */  addiu      $t3, $t3, %lo(D_800A7C80)
    /* 8004 80007404 00055080 */  sll        $t2, $a1, 2
    /* 8008 80007408 17280003 */  bne        $t9, $t0, .L80007418
    /* 800C 8000740C 014B1821 */   addu      $v1, $t2, $t3
    /* 8010 80007410 10000011 */  b          .L80007458
    /* 8014 80007414 00001025 */   or        $v0, $zero, $zero
  .L80007418:
    /* 8018 80007418 8C640000 */  lw         $a0, 0x0($v1)
    /* 801C 8000741C 50800007 */  beql       $a0, $zero, .L8000743C
    /* 8020 80007420 8FA40020 */   lw        $a0, 0x20($sp)
    /* 8024 80007424 AFA3001C */  sw         $v1, 0x1C($sp)
    /* 8028 80007428 0C005CBA */  jal        mmFree
    /* 802C 8000742C AFA50024 */   sw        $a1, 0x24($sp)
    /* 8030 80007430 8FA3001C */  lw         $v1, 0x1C($sp)
    /* 8034 80007434 8FA50024 */  lw         $a1, 0x24($sp)
    /* 8038 80007438 8FA40020 */  lw         $a0, 0x20($sp)
  .L8000743C:
    /* 803C 8000743C 8FA60028 */  lw         $a2, 0x28($sp)
    /* 8040 80007440 8FA7002C */  lw         $a3, 0x2C($sp)
    /* 8044 80007444 0C001D1A */  jal        voxLoadMap
    /* 8048 80007448 AFA3001C */   sw        $v1, 0x1C($sp)
    /* 804C 8000744C 8FA3001C */  lw         $v1, 0x1C($sp)
    /* 8050 80007450 AC620000 */  sw         $v0, 0x0($v1)
    /* 8054 80007454 24020001 */  addiu      $v0, $zero, 0x1
  .L80007458:
    /* 8058 80007458 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 805C 8000745C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 8060 80007460 03E00008 */  jr         $ra
    /* 8064 80007464 00000000 */   nop
endlabel voxLoadIntoSlot

/* Loads and unpacks one map from VOXMAP.bin (file 0x1D) and makes its offsets into pointers. */
glabel voxLoadMap
    /* 8068 80007468 27BDFFC0 */  addiu      $sp, $sp, -0x40
    /* 806C 8000746C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 8070 80007470 AFB00018 */  sw         $s0, 0x18($sp)
    /* 8074 80007474 AFA50044 */  sw         $a1, 0x44($sp)
    /* 8078 80007478 AFA60048 */  sw         $a2, 0x48($sp)
    /* 807C 8000747C AFA7004C */  sw         $a3, 0x4C($sp)
    /* 8080 80007480 3C0E800A */  lui        $t6, %hi(D_800A7C70)
    /* 8084 80007484 8DCE7C70 */  lw         $t6, %lo(D_800A7C70)($t6)
    /* 8088 80007488 00047880 */  sll        $t7, $a0, 2
    /* 808C 8000748C 2404001D */  addiu      $a0, $zero, 0x1D
    /* 8090 80007490 01CF1021 */  addu       $v0, $t6, $t7
    /* 8094 80007494 8C450000 */  lw         $a1, 0x0($v0)
    /* 8098 80007498 8C580004 */  lw         $t8, 0x4($v0)
    /* 809C 8000749C 24060001 */  addiu      $a2, $zero, 0x1
    /* 80A0 800074A0 00A01825 */  or         $v1, $a1, $zero
    /* 80A4 800074A4 03053823 */  subu       $a3, $t8, $a1
    /* 80A8 800074A8 54E00004 */  bnel       $a3, $zero, .L800074BC
    /* 80AC 800074AC AFA30034 */   sw        $v1, 0x34($sp)
    /* 80B0 800074B0 1000003A */  b          .L8000759C
    /* 80B4 800074B4 00001025 */   or        $v0, $zero, $zero
    /* 80B8 800074B8 AFA30034 */  sw         $v1, 0x34($sp)
  .L800074BC:
    /* 80BC 800074BC 0C00E913 */  jal        rzipReadFileSize
    /* 80C0 800074C0 AFA7003C */   sw        $a3, 0x3C($sp)
    /* 80C4 800074C4 28415001 */  slti       $at, $v0, 0x5001
    /* 80C8 800074C8 8FA7003C */  lw         $a3, 0x3C($sp)
    /* 80CC 800074CC 14200003 */  bnez       $at, .L800074DC
    /* 80D0 800074D0 00401825 */   or        $v1, $v0, $zero
    /* 80D4 800074D4 10000031 */  b          .L8000759C
    /* 80D8 800074D8 00001025 */   or        $v0, $zero, $zero
  .L800074DC:
    /* 80DC 800074DC 24640080 */  addiu      $a0, $v1, 0x80
    /* 80E0 800074E0 AFA40024 */  sw         $a0, 0x24($sp)
    /* 80E4 800074E4 24050010 */  addiu      $a1, $zero, 0x10
    /* 80E8 800074E8 00003025 */  or         $a2, $zero, $zero
    /* 80EC 800074EC AFA30038 */  sw         $v1, 0x38($sp)
    /* 80F0 800074F0 0C005AAA */  jal        mmAlloc
    /* 80F4 800074F4 AFA7003C */   sw        $a3, 0x3C($sp)
    /* 80F8 800074F8 8FB90038 */  lw         $t9, 0x38($sp)
    /* 80FC 800074FC 8FA7003C */  lw         $a3, 0x3C($sp)
    /* 8100 80007500 00408025 */  or         $s0, $v0, $zero
    /* 8104 80007504 00594021 */  addu       $t0, $v0, $t9
    /* 8108 80007508 01071823 */  subu       $v1, $t0, $a3
    /* 810C 8000750C 24630080 */  addiu      $v1, $v1, 0x80
    /* 8110 80007510 04610004 */  bgez       $v1, .L80007524
    /* 8114 80007514 3069000F */   andi      $t1, $v1, 0xF
    /* 8118 80007518 11200002 */  beqz       $t1, .L80007524
    /* 811C 8000751C 00000000 */   nop
    /* 8120 80007520 2529FFF0 */  addiu      $t1, $t1, -0x10
  .L80007524:
    /* 8124 80007524 00692823 */  subu       $a1, $v1, $t1
    /* 8128 80007528 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 812C 8000752C 2404001D */  addiu      $a0, $zero, 0x1D
    /* 8130 80007530 0C00DC91 */  jal        romReadFilePart
    /* 8134 80007534 8FA60034 */   lw        $a2, 0x34($sp)
    /* 8138 80007538 8FA4002C */  lw         $a0, 0x2C($sp)
    /* 813C 8000753C 02002825 */  or         $a1, $s0, $zero
    /* 8140 80007540 0C00E92D */  jal        rzipUncompress
    /* 8144 80007544 8FA60024 */   lw        $a2, 0x24($sp)
    /* 8148 80007548 02002025 */  or         $a0, $s0, $zero
    /* 814C 8000754C 8FA50038 */  lw         $a1, 0x38($sp)
    /* 8150 80007550 0C005AED */  jal        mmRealloc
    /* 8154 80007554 00003025 */   or        $a2, $zero, $zero
    /* 8158 80007558 00408025 */  or         $s0, $v0, $zero
    /* 815C 8000755C 00002025 */  or         $a0, $zero, $zero
    /* 8160 80007560 00401825 */  or         $v1, $v0, $zero
    /* 8164 80007564 24050002 */  addiu      $a1, $zero, 0x2
  .L80007568:
    /* 8168 80007568 8C6A001C */  lw         $t2, 0x1C($v1)
    /* 816C 8000756C 8C6C0024 */  lw         $t4, 0x24($v1)
    /* 8170 80007570 8C6E0014 */  lw         $t6, 0x14($v1)
    /* 8174 80007574 24840001 */  addiu      $a0, $a0, 0x1
    /* 8178 80007578 01425821 */  addu       $t3, $t2, $v0
    /* 817C 8000757C 01826821 */  addu       $t5, $t4, $v0
    /* 8180 80007580 01C27821 */  addu       $t7, $t6, $v0
    /* 8184 80007584 AC6B001C */  sw         $t3, 0x1C($v1)
    /* 8188 80007588 AC6D0024 */  sw         $t5, 0x24($v1)
    /* 818C 8000758C AC6F0014 */  sw         $t7, 0x14($v1)
    /* 8190 80007590 1485FFF5 */  bne        $a0, $a1, .L80007568
    /* 8194 80007594 24630004 */   addiu     $v1, $v1, 0x4
    /* 8198 80007598 02001025 */  or         $v0, $s0, $zero
  .L8000759C:
    /* 819C 8000759C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 81A0 800075A0 8FB00018 */  lw         $s0, 0x18($sp)
    /* 81A4 800075A4 27BD0040 */  addiu      $sp, $sp, 0x40
    /* 81A8 800075A8 03E00008 */  jr         $ra
    /* 81AC 800075AC 00000000 */   nop
endlabel voxLoadMap

/* Queues an asynchronous load (type 6) of a VOXOBJ map into a cache slot. */
glabel voxQueueObjectMap
    /* 81B0 800075B0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 81B4 800075B4 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 81B8 800075B8 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 81BC 800075BC 00803825 */  or         $a3, $a0, $zero
    /* 81C0 800075C0 04E00007 */  bltz       $a3, .L800075E0
    /* 81C4 800075C4 3C0E800A */   lui       $t6, %hi(D_800A7D0C)
    /* 81C8 800075C8 8DCE7D0C */  lw         $t6, %lo(D_800A7D0C)($t6)
    /* 81CC 800075CC 2404003C */  addiu      $a0, $zero, 0x3C
    /* 81D0 800075D0 24050006 */  addiu      $a1, $zero, 0x6
    /* 81D4 800075D4 00EE082A */  slt        $at, $a3, $t6
    /* 81D8 800075D8 14200003 */  bnez       $at, .L800075E8
    /* 81DC 800075DC 8FAF002C */   lw        $t7, 0x2C($sp)
  .L800075E0:
    /* 81E0 800075E0 1000000B */  b          .L80007610
    /* 81E4 800075E4 00001025 */   or        $v0, $zero, $zero
  .L800075E8:
    /* 81E8 800075E8 3C19800A */  lui        $t9, %hi(D_800A7C80)
    /* 81EC 800075EC 27397C80 */  addiu      $t9, $t9, %lo(D_800A7C80)
    /* 81F0 800075F0 000FC080 */  sll        $t8, $t7, 2
    /* 81F4 800075F4 03193021 */  addu       $a2, $t8, $t9
    /* 81F8 800075F8 AFA00010 */  sw         $zero, 0x10($sp)
    /* 81FC 800075FC AFA00014 */  sw         $zero, 0x14($sp)
    /* 8200 80007600 AFA00018 */  sw         $zero, 0x18($sp)
    /* 8204 80007604 0C004961 */  jal        assetQueueAsync
    /* 8208 80007608 AFA0001C */   sw        $zero, 0x1C($sp)
    /* 820C 8000760C 24020001 */  addiu      $v0, $zero, 0x1
  .L80007610:
    /* 8210 80007610 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 8214 80007614 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 8218 80007618 03E00008 */  jr         $ra
    /* 821C 8000761C 00000000 */   nop
endlabel voxQueueObjectMap

/* Same as voxLoadMap for VOXOBJ.bin (file 0x3A). */
glabel voxLoadObjectMap
    /* 8220 80007620 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 8224 80007624 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 8228 80007628 AFB10018 */  sw         $s1, 0x18($sp)
    /* 822C 8000762C AFB00014 */  sw         $s0, 0x14($sp)
    /* 8230 80007630 AFA5003C */  sw         $a1, 0x3C($sp)
    /* 8234 80007634 04800006 */  bltz       $a0, .L80007650
    /* 8238 80007638 3C0E800A */   lui       $t6, %hi(D_800A7D0C)
    /* 823C 8000763C 8DCE7D0C */  lw         $t6, %lo(D_800A7D0C)($t6)
    /* 8240 80007640 3C0F800A */  lui        $t7, %hi(D_800A7C74)
    /* 8244 80007644 008E082A */  slt        $at, $a0, $t6
    /* 8248 80007648 14200003 */  bnez       $at, .L80007658
    /* 824C 8000764C 00000000 */   nop
  .L80007650:
    /* 8250 80007650 10000044 */  b          .L80007764
    /* 8254 80007654 00001025 */   or        $v0, $zero, $zero
  .L80007658:
    /* 8258 80007658 8DEF7C74 */  lw         $t7, %lo(D_800A7C74)($t7)
    /* 825C 8000765C 0004C080 */  sll        $t8, $a0, 2
    /* 8260 80007660 2404003A */  addiu      $a0, $zero, 0x3A
    /* 8264 80007664 01F81021 */  addu       $v0, $t7, $t8
    /* 8268 80007668 8C450000 */  lw         $a1, 0x0($v0)
    /* 826C 8000766C 8C590004 */  lw         $t9, 0x4($v0)
    /* 8270 80007670 24060001 */  addiu      $a2, $zero, 0x1
    /* 8274 80007674 00A01825 */  or         $v1, $a1, $zero
    /* 8278 80007678 03253823 */  subu       $a3, $t9, $a1
    /* 827C 8000767C 54E00004 */  bnel       $a3, $zero, .L80007690
    /* 8280 80007680 AFA3002C */   sw        $v1, 0x2C($sp)
    /* 8284 80007684 10000037 */  b          .L80007764
    /* 8288 80007688 00001025 */   or        $v0, $zero, $zero
    /* 828C 8000768C AFA3002C */  sw         $v1, 0x2C($sp)
  .L80007690:
    /* 8290 80007690 0C00E913 */  jal        rzipReadFileSize
    /* 8294 80007694 AFA70034 */   sw        $a3, 0x34($sp)
    /* 8298 80007698 28415001 */  slti       $at, $v0, 0x5001
    /* 829C 8000769C 8FA70034 */  lw         $a3, 0x34($sp)
    /* 82A0 800076A0 14200003 */  bnez       $at, .L800076B0
    /* 82A4 800076A4 00408025 */   or        $s0, $v0, $zero
    /* 82A8 800076A8 1000002E */  b          .L80007764
    /* 82AC 800076AC 00001025 */   or        $v0, $zero, $zero
  .L800076B0:
    /* 82B0 800076B0 26040080 */  addiu      $a0, $s0, 0x80
    /* 82B4 800076B4 24050010 */  addiu      $a1, $zero, 0x10
    /* 82B8 800076B8 00003025 */  or         $a2, $zero, $zero
    /* 82BC 800076BC 0C005AAA */  jal        mmAlloc
    /* 82C0 800076C0 AFA70034 */   sw        $a3, 0x34($sp)
    /* 82C4 800076C4 8FA70034 */  lw         $a3, 0x34($sp)
    /* 82C8 800076C8 00504021 */  addu       $t0, $v0, $s0
    /* 82CC 800076CC 00408825 */  or         $s1, $v0, $zero
    /* 82D0 800076D0 01071823 */  subu       $v1, $t0, $a3
    /* 82D4 800076D4 24630080 */  addiu      $v1, $v1, 0x80
    /* 82D8 800076D8 04610004 */  bgez       $v1, .L800076EC
    /* 82DC 800076DC 3069000F */   andi      $t1, $v1, 0xF
    /* 82E0 800076E0 11200002 */  beqz       $t1, .L800076EC
    /* 82E4 800076E4 00000000 */   nop
    /* 82E8 800076E8 2529FFF0 */  addiu      $t1, $t1, -0x10
  .L800076EC:
    /* 82EC 800076EC 00692823 */  subu       $a1, $v1, $t1
    /* 82F0 800076F0 AFA50024 */  sw         $a1, 0x24($sp)
    /* 82F4 800076F4 2404003A */  addiu      $a0, $zero, 0x3A
    /* 82F8 800076F8 0C00DC91 */  jal        romReadFilePart
    /* 82FC 800076FC 8FA6002C */   lw        $a2, 0x2C($sp)
    /* 8300 80007700 8FA40024 */  lw         $a0, 0x24($sp)
    /* 8304 80007704 02202825 */  or         $a1, $s1, $zero
    /* 8308 80007708 0C00E92D */  jal        rzipUncompress
    /* 830C 8000770C 02003025 */   or        $a2, $s0, $zero
    /* 8310 80007710 02202025 */  or         $a0, $s1, $zero
    /* 8314 80007714 02002825 */  or         $a1, $s0, $zero
    /* 8318 80007718 0C005AED */  jal        mmRealloc
    /* 831C 8000771C 00003025 */   or        $a2, $zero, $zero
    /* 8320 80007720 00408825 */  or         $s1, $v0, $zero
    /* 8324 80007724 00002025 */  or         $a0, $zero, $zero
    /* 8328 80007728 00401825 */  or         $v1, $v0, $zero
    /* 832C 8000772C 24050002 */  addiu      $a1, $zero, 0x2
  .L80007730:
    /* 8330 80007730 8C6A001C */  lw         $t2, 0x1C($v1)
    /* 8334 80007734 8C6C0024 */  lw         $t4, 0x24($v1)
    /* 8338 80007738 8C6E0014 */  lw         $t6, 0x14($v1)
    /* 833C 8000773C 24840001 */  addiu      $a0, $a0, 0x1
    /* 8340 80007740 01425821 */  addu       $t3, $t2, $v0
    /* 8344 80007744 01826821 */  addu       $t5, $t4, $v0
    /* 8348 80007748 01C27821 */  addu       $t7, $t6, $v0
    /* 834C 8000774C AC6B001C */  sw         $t3, 0x1C($v1)
    /* 8350 80007750 AC6D0024 */  sw         $t5, 0x24($v1)
    /* 8354 80007754 AC6F0014 */  sw         $t7, 0x14($v1)
    /* 8358 80007758 1485FFF5 */  bne        $a0, $a1, .L80007730
    /* 835C 8000775C 24630004 */   addiu     $v1, $v1, 0x4
    /* 8360 80007760 02201025 */  or         $v0, $s1, $zero
  .L80007764:
    /* 8364 80007764 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 8368 80007768 8FB00014 */  lw         $s0, 0x14($sp)
    /* 836C 8000776C 8FB10018 */  lw         $s1, 0x18($sp)
    /* 8370 80007770 03E00008 */  jr         $ra
    /* 8374 80007774 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel voxLoadObjectMap

/* Finds or loads the voxel map around a position; the result is a small record with its origin and pointer. */
glabel voxFindMap
    /* 8378 80007778 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 837C 8000777C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 8380 80007780 AFB10018 */  sw         $s1, 0x18($sp)
    /* 8384 80007784 AFB00014 */  sw         $s0, 0x14($sp)
    /* 8388 80007788 3C0E800A */  lui        $t6, %hi(D_800A7D08)
    /* 838C 8000778C 8DCE7D08 */  lw         $t6, %lo(D_800A7D08)($t6)
    /* 8390 80007790 51C00006 */  beql       $t6, $zero, .L800077AC
    /* 8394 80007794 848F0000 */   lh        $t7, 0x0($a0)
    /* 8398 80007798 0C001E96 */  jal        voxFindObjectMap
    /* 839C 8000779C 00000000 */   nop
    /* 83A0 800077A0 100000A9 */  b          .L80007A48
    /* 83A4 800077A4 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 83A8 800077A8 848F0000 */  lh         $t7, 0x0($a0)
  .L800077AC:
    /* 83AC 800077AC 2403000A */  addiu      $v1, $zero, 0xA
    /* 83B0 800077B0 848C0004 */  lh         $t4, 0x4($a0)
    /* 83B4 800077B4 01E30019 */  multu      $t7, $v1
    /* 83B8 800077B8 3C198009 */  lui        $t9, %hi(D_80092A60)
    /* 83BC 800077BC 8F392A60 */  lw         $t9, %lo(D_80092A60)($t9)
    /* 83C0 800077C0 3C0E8009 */  lui        $t6, %hi(D_80092A64)
    /* 83C4 800077C4 8DCE2A64 */  lw         $t6, %lo(D_80092A64)($t6)
    /* 83C8 800077C8 3C014420 */  lui        $at, (0x44200000 >> 16)
    /* 83CC 800077CC 44814000 */  mtc1       $at, $f8
    /* 83D0 800077D0 0000C012 */  mflo       $t8
    /* 83D4 800077D4 03191023 */  subu       $v0, $t8, $t9
    /* 83D8 800077D8 24420005 */  addiu      $v0, $v0, 0x5
    /* 83DC 800077DC 01830019 */  multu      $t4, $v1
    /* 83E0 800077E0 44822000 */  mtc1       $v0, $f4
    /* 83E4 800077E4 00000000 */  nop
    /* 83E8 800077E8 468021A0 */  cvt.s.w    $f6, $f4
    /* 83EC 800077EC 00006812 */  mflo       $t5
    /* 83F0 800077F0 01AE8823 */  subu       $s1, $t5, $t6
    /* 83F4 800077F4 26310005 */  addiu      $s1, $s1, 0x5
    /* 83F8 800077F8 0C00591F */  jal        mathFloor
    /* 83FC 800077FC 46083303 */   div.s     $f12, $f6, $f8
    /* 8400 80007800 44915000 */  mtc1       $s1, $f10
    /* 8404 80007804 3C014420 */  lui        $at, (0x44200000 >> 16)
    /* 8408 80007808 44819000 */  mtc1       $at, $f18
    /* 840C 8000780C 46805420 */  cvt.s.w    $f16, $f10
    /* 8410 80007810 00408025 */  or         $s0, $v0, $zero
    /* 8414 80007814 0C00591F */  jal        mathFloor
    /* 8418 80007818 46128303 */   div.s     $f12, $f16, $f18
    /* 841C 8000781C 24030280 */  addiu      $v1, $zero, 0x280
    /* 8420 80007820 02030019 */  multu      $s0, $v1
    /* 8424 80007824 3C188009 */  lui        $t8, %hi(D_80092A60)
    /* 8428 80007828 8F182A60 */  lw         $t8, %lo(D_80092A60)($t8)
    /* 842C 8000782C 2407000A */  addiu      $a3, $zero, 0xA
    /* 8430 80007830 3C0A800A */  lui        $t2, %hi(D_800A7CA0)
    /* 8434 80007834 254A7CA0 */  addiu      $t2, $t2, %lo(D_800A7CA0)
    /* 8438 80007838 3C0D8009 */  lui        $t5, %hi(D_80092A64)
    /* 843C 8000783C AFA20040 */  sw         $v0, 0x40($sp)
    /* 8440 80007840 2411FFFF */  addiu      $s1, $zero, -0x1
    /* 8444 80007844 02002025 */  or         $a0, $s0, $zero
    /* 8448 80007848 00007812 */  mflo       $t7
    /* 844C 8000784C 01F8C821 */  addu       $t9, $t7, $t8
    /* 8450 80007850 AD590000 */  sw         $t9, 0x0($t2)
    /* 8454 80007854 00430019 */  multu      $v0, $v1
    /* 8458 80007858 8DAD2A64 */  lw         $t5, %lo(D_80092A64)($t5)
    /* 845C 8000785C 03207825 */  or         $t7, $t9, $zero
    /* 8460 80007860 00402825 */  or         $a1, $v0, $zero
    /* 8464 80007864 00003025 */  or         $a2, $zero, $zero
    /* 8468 80007868 00006012 */  mflo       $t4
    /* 846C 8000786C 018D7021 */  addu       $t6, $t4, $t5
    /* 8470 80007870 AD4E0004 */  sw         $t6, 0x4($t2)
    /* 8474 80007874 0327001A */  div        $zero, $t9, $a3
    /* 8478 80007878 8D590004 */  lw         $t9, 0x4($t2)
    /* 847C 8000787C 0000C012 */  mflo       $t8
    /* 8480 80007880 AD580008 */  sw         $t8, 0x8($t2)
    /* 8484 80007884 14E00002 */  bnez       $a3, .L80007890
    /* 8488 80007888 00000000 */   nop
    /* 848C 8000788C 0007000D */  break      7
  .L80007890:
    /* 8490 80007890 2401FFFF */  addiu      $at, $zero, -0x1
    /* 8494 80007894 14E10004 */  bne        $a3, $at, .L800078A8
    /* 8498 80007898 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 849C 8000789C 15E10002 */  bne        $t7, $at, .L800078A8
    /* 84A0 800078A0 00000000 */   nop
    /* 84A4 800078A4 0006000D */  break      6
  .L800078A8:
    /* 84A8 800078A8 0327001A */  div        $zero, $t9, $a3
    /* 84AC 800078AC 00006012 */  mflo       $t4
    /* 84B0 800078B0 AD4C000C */  sw         $t4, 0xC($t2)
    /* 84B4 800078B4 14E00002 */  bnez       $a3, .L800078C0
    /* 84B8 800078B8 00000000 */   nop
    /* 84BC 800078BC 0007000D */  break      7
  .L800078C0:
    /* 84C0 800078C0 2401FFFF */  addiu      $at, $zero, -0x1
    /* 84C4 800078C4 14E10004 */  bne        $a3, $at, .L800078D8
    /* 84C8 800078C8 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 84CC 800078CC 17210002 */  bne        $t9, $at, .L800078D8
    /* 84D0 800078D0 00000000 */   nop
    /* 84D4 800078D4 0006000D */  break      6
  .L800078D8:
    /* 84D8 800078D8 0C0112C6 */  jal        trackGetBlock
    /* 84DC 800078DC 00000000 */   nop
    /* 84E0 800078E0 3C0A800A */  lui        $t2, %hi(D_800A7CA0)
    /* 84E4 800078E4 10400008 */  beqz       $v0, .L80007908
    /* 84E8 800078E8 254A7CA0 */   addiu     $t2, $t2, %lo(D_800A7CA0)
    /* 84EC 800078EC 02002025 */  or         $a0, $s0, $zero
    /* 84F0 800078F0 0C0119A6 */  jal        trackGetCell
    /* 84F4 800078F4 8FA50040 */   lw        $a1, 0x40($sp)
    /* 84F8 800078F8 3C0A800A */  lui        $t2, %hi(D_800A7CA0)
    /* 84FC 800078FC 84510006 */  lh         $s1, 0x6($v0)
    /* 8500 80007900 254A7CA0 */  addiu      $t2, $t2, %lo(D_800A7CA0)
    /* 8504 80007904 AFA20024 */  sw         $v0, 0x24($sp)
  .L80007908:
    /* 8508 80007908 2403FFFF */  addiu      $v1, $zero, -0x1
    /* 850C 8000790C 1223004B */  beq        $s1, $v1, .L80007A3C
    /* 8510 80007910 8FAB0024 */   lw        $t3, 0x24($sp)
    /* 8514 80007914 3C09800A */  lui        $t1, %hi(D_800A7CB8)
    /* 8518 80007918 00001025 */  or         $v0, $zero, $zero
    /* 851C 8000791C 00608025 */  or         $s0, $v1, $zero
    /* 8520 80007920 25297CB8 */  addiu      $t1, $t1, %lo(D_800A7CB8)
    /* 8524 80007924 00026880 */  sll        $t5, $v0, 2
  .L80007928:
    /* 8528 80007928 012D7021 */  addu       $t6, $t1, $t5
    /* 852C 8000792C 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 8530 80007930 562F0004 */  bnel       $s1, $t7, .L80007944
    /* 8534 80007934 24420001 */   addiu     $v0, $v0, 0x1
    /* 8538 80007938 00408025 */  or         $s0, $v0, $zero
    /* 853C 8000793C 24020006 */  addiu      $v0, $zero, 0x6
    /* 8540 80007940 24420001 */  addiu      $v0, $v0, 0x1
  .L80007944:
    /* 8544 80007944 28410006 */  slti       $at, $v0, 0x6
    /* 8548 80007948 5420FFF7 */  bnel       $at, $zero, .L80007928
    /* 854C 8000794C 00026880 */   sll       $t5, $v0, 2
    /* 8550 80007950 1203000A */  beq        $s0, $v1, .L8000797C
    /* 8554 80007954 3C08800A */   lui       $t0, %hi(D_800A7CD0)
    /* 8558 80007958 25087CD0 */  addiu      $t0, $t0, %lo(D_800A7CD0)
    /* 855C 8000795C 00101080 */  sll        $v0, $s0, 2
    /* 8560 80007960 0102C021 */  addu       $t8, $t0, $v0
    /* 8564 80007964 3C19800A */  lui        $t9, %hi(D_800A7C80)
    /* 8568 80007968 AF000000 */  sw         $zero, 0x0($t8)
    /* 856C 8000796C 0322C821 */  addu       $t9, $t9, $v0
    /* 8570 80007970 8F397C80 */  lw         $t9, %lo(D_800A7C80)($t9)
    /* 8574 80007974 10000032 */  b          .L80007A40
    /* 8578 80007978 AD590010 */   sw        $t9, 0x10($t2)
  .L8000797C:
    /* 857C 8000797C 3C03800A */  lui        $v1, %hi(D_800A7CE8)
    /* 8580 80007980 3C08800A */  lui        $t0, %hi(D_800A7CD0)
    /* 8584 80007984 2410FFFF */  addiu      $s0, $zero, -0x1
    /* 8588 80007988 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 858C 8000798C 00001025 */  or         $v0, $zero, $zero
    /* 8590 80007990 25087CD0 */  addiu      $t0, $t0, %lo(D_800A7CD0)
    /* 8594 80007994 24637CE8 */  addiu      $v1, $v1, %lo(D_800A7CE8)
    /* 8598 80007998 24060006 */  addiu      $a2, $zero, 0x6
  .L8000799C:
    /* 859C 8000799C 906C0000 */  lbu        $t4, 0x0($v1)
    /* 85A0 800079A0 00026880 */  sll        $t5, $v0, 2
    /* 85A4 800079A4 010D7021 */  addu       $t6, $t0, $t5
    /* 85A8 800079A8 55800008 */  bnel       $t4, $zero, .L800079CC
    /* 85AC 800079AC 24420001 */   addiu     $v0, $v0, 0x1
    /* 85B0 800079B0 8DC40000 */  lw         $a0, 0x0($t6)
    /* 85B4 800079B4 00A4082A */  slt        $at, $a1, $a0
    /* 85B8 800079B8 50200004 */  beql       $at, $zero, .L800079CC
    /* 85BC 800079BC 24420001 */   addiu     $v0, $v0, 0x1
    /* 85C0 800079C0 00408025 */  or         $s0, $v0, $zero
    /* 85C4 800079C4 00802825 */  or         $a1, $a0, $zero
    /* 85C8 800079C8 24420001 */  addiu      $v0, $v0, 0x1
  .L800079CC:
    /* 85CC 800079CC 1446FFF3 */  bne        $v0, $a2, .L8000799C
    /* 85D0 800079D0 24630001 */   addiu     $v1, $v1, 0x1
    /* 85D4 800079D4 02202025 */  or         $a0, $s1, $zero
    /* 85D8 800079D8 02002825 */  or         $a1, $s0, $zero
    /* 85DC 800079DC 81660009 */  lb         $a2, 0x9($t3)
    /* 85E0 800079E0 0C001CF3 */  jal        voxLoadIntoSlot
    /* 85E4 800079E4 81670008 */   lb        $a3, 0x8($t3)
    /* 85E8 800079E8 3C08800A */  lui        $t0, %hi(D_800A7CD0)
    /* 85EC 800079EC 3C09800A */  lui        $t1, %hi(D_800A7CB8)
    /* 85F0 800079F0 3C0A800A */  lui        $t2, %hi(D_800A7CA0)
    /* 85F4 800079F4 254A7CA0 */  addiu      $t2, $t2, %lo(D_800A7CA0)
    /* 85F8 800079F8 25297CB8 */  addiu      $t1, $t1, %lo(D_800A7CB8)
    /* 85FC 800079FC 1040000D */  beqz       $v0, .L80007A34
    /* 8600 80007A00 25087CD0 */   addiu     $t0, $t0, %lo(D_800A7CD0)
    /* 8604 80007A04 00101080 */  sll        $v0, $s0, 2
    /* 8608 80007A08 01227821 */  addu       $t7, $t1, $v0
    /* 860C 80007A0C ADF10000 */  sw         $s1, 0x0($t7)
    /* 8610 80007A10 0102C021 */  addu       $t8, $t0, $v0
    /* 8614 80007A14 AF000000 */  sw         $zero, 0x0($t8)
    /* 8618 80007A18 3C19800A */  lui        $t9, %hi(D_800A7CF0)
    /* 861C 80007A1C 8D4C0008 */  lw         $t4, 0x8($t2)
    /* 8620 80007A20 8D4D000C */  lw         $t5, 0xC($t2)
    /* 8624 80007A24 27397CF0 */  addiu      $t9, $t9, %lo(D_800A7CF0)
    /* 8628 80007A28 00591821 */  addu       $v1, $v0, $t9
    /* 862C 80007A2C A46C0000 */  sh         $t4, 0x0($v1)
    /* 8630 80007A30 A46D0002 */  sh         $t5, 0x2($v1)
  .L80007A34:
    /* 8634 80007A34 10000002 */  b          .L80007A40
    /* 8638 80007A38 AD400010 */   sw        $zero, 0x10($t2)
  .L80007A3C:
    /* 863C 80007A3C AD400010 */  sw         $zero, 0x10($t2)
  .L80007A40:
    /* 8640 80007A40 01401025 */  or         $v0, $t2, $zero
    /* 8644 80007A44 8FBF001C */  lw         $ra, 0x1C($sp)
  .L80007A48:
    /* 8648 80007A48 8FB00014 */  lw         $s0, 0x14($sp)
    /* 864C 80007A4C 8FB10018 */  lw         $s1, 0x18($sp)
    /* 8650 80007A50 03E00008 */  jr         $ra
    /* 8654 80007A54 27BD0048 */   addiu     $sp, $sp, 0x48
endlabel voxFindMap

/* voxFindMap for the case that a carrying object is set: uses the VOXOBJ maps. */
glabel voxFindObjectMap
    /* 8658 80007A58 27BDFFC0 */  addiu      $sp, $sp, -0x40
    /* 865C 80007A5C 3C0A800A */  lui        $t2, %hi(D_800A7CA0)
    /* 8660 80007A60 254A7CA0 */  addiu      $t2, $t2, %lo(D_800A7CA0)
    /* 8664 80007A64 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 8668 80007A68 AFB00018 */  sw         $s0, 0x18($sp)
    /* 866C 80007A6C 2405000A */  addiu      $a1, $zero, 0xA
    /* 8670 80007A70 24060280 */  addiu      $a2, $zero, 0x280
    /* 8674 80007A74 240BFFFF */  addiu      $t3, $zero, -0x1
    /* 8678 80007A78 3C0E800A */  lui        $t6, %hi(D_800A7D08)
    /* 867C 80007A7C 8DCE7D08 */  lw         $t6, %lo(D_800A7D08)($t6)
    /* 8680 80007A80 848F0000 */  lh         $t7, 0x0($a0)
    /* 8684 80007A84 84990004 */  lh         $t9, 0x4($a0)
    /* 8688 80007A88 8DC30050 */  lw         $v1, 0x50($t6)
    /* 868C 80007A8C 80620080 */  lb         $v0, 0x80($v1)
    /* 8690 80007A90 806C0082 */  lb         $t4, 0x82($v1)
    /* 8694 80007A94 01E23823 */  subu       $a3, $t7, $v0
    /* 8698 80007A98 04E10003 */  bgez       $a3, .L80007AA8
    /* 869C 80007A9C 0007C183 */   sra       $t8, $a3, 6
    /* 86A0 80007AA0 24E1003F */  addiu      $at, $a3, 0x3F
    /* 86A4 80007AA4 0001C183 */  sra        $t8, $at, 6
  .L80007AA8:
    /* 86A8 80007AA8 03003825 */  or         $a3, $t8, $zero
    /* 86AC 80007AAC 00E60019 */  multu      $a3, $a2
    /* 86B0 80007AB0 032C4023 */  subu       $t0, $t9, $t4
    /* 86B4 80007AB4 05010003 */  bgez       $t0, .L80007AC4
    /* 86B8 80007AB8 00086983 */   sra       $t5, $t0, 6
    /* 86BC 80007ABC 2501003F */  addiu      $at, $t0, 0x3F
    /* 86C0 80007AC0 00016983 */  sra        $t5, $at, 6
  .L80007AC4:
    /* 86C4 80007AC4 01A04025 */  or         $t0, $t5, $zero
    /* 86C8 80007AC8 00007012 */  mflo       $t6
    /* 86CC 80007ACC 00000000 */  nop
    /* 86D0 80007AD0 00000000 */  nop
    /* 86D4 80007AD4 00450019 */  multu      $v0, $a1
    /* 86D8 80007AD8 01401025 */  or         $v0, $t2, $zero
    /* 86DC 80007ADC 00007812 */  mflo       $t7
    /* 86E0 80007AE0 01CFC021 */  addu       $t8, $t6, $t7
    /* 86E4 80007AE4 AD580000 */  sw         $t8, 0x0($t2)
    /* 86E8 80007AE8 01A60019 */  multu      $t5, $a2
    /* 86EC 80007AEC 806C0082 */  lb         $t4, 0x82($v1)
    /* 86F0 80007AF0 03007825 */  or         $t7, $t8, $zero
    /* 86F4 80007AF4 0000C812 */  mflo       $t9
    /* 86F8 80007AF8 00000000 */  nop
    /* 86FC 80007AFC 00000000 */  nop
    /* 8700 80007B00 01850019 */  multu      $t4, $a1
    /* 8704 80007B04 00006812 */  mflo       $t5
    /* 8708 80007B08 032D7021 */  addu       $t6, $t9, $t5
    /* 870C 80007B0C AD4E0004 */  sw         $t6, 0x4($t2)
    /* 8710 80007B10 0305001A */  div        $zero, $t8, $a1
    /* 8714 80007B14 0000C012 */  mflo       $t8
    /* 8718 80007B18 8D4C0004 */  lw         $t4, 0x4($t2)
    /* 871C 80007B1C 14A00002 */  bnez       $a1, .L80007B28
    /* 8720 80007B20 00000000 */   nop
    /* 8724 80007B24 0007000D */  break      7
  .L80007B28:
    /* 8728 80007B28 2401FFFF */  addiu      $at, $zero, -0x1
    /* 872C 80007B2C 14A10004 */  bne        $a1, $at, .L80007B40
    /* 8730 80007B30 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 8734 80007B34 15E10002 */  bne        $t7, $at, .L80007B40
    /* 8738 80007B38 00000000 */   nop
    /* 873C 80007B3C 0006000D */  break      6
  .L80007B40:
    /* 8740 80007B40 0185001A */  div        $zero, $t4, $a1
    /* 8744 80007B44 0000C812 */  mflo       $t9
    /* 8748 80007B48 AD580008 */  sw         $t8, 0x8($t2)
    /* 874C 80007B4C AD59000C */  sw         $t9, 0xC($t2)
    /* 8750 80007B50 8070007E */  lb         $s0, 0x7E($v1)
    /* 8754 80007B54 14A00002 */  bnez       $a1, .L80007B60
    /* 8758 80007B58 00000000 */   nop
    /* 875C 80007B5C 0007000D */  break      7
  .L80007B60:
    /* 8760 80007B60 2401FFFF */  addiu      $at, $zero, -0x1
    /* 8764 80007B64 14A10004 */  bne        $a1, $at, .L80007B78
    /* 8768 80007B68 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 876C 80007B6C 15810002 */  bne        $t4, $at, .L80007B78
    /* 8770 80007B70 00000000 */   nop
    /* 8774 80007B74 0006000D */  break      6
  .L80007B78:
    /* 8778 80007B78 560B0004 */  bnel       $s0, $t3, .L80007B8C
    /* 877C 80007B7C 906D007F */   lbu       $t5, 0x7F($v1)
    /* 8780 80007B80 10000049 */  b          .L80007CA8
    /* 8784 80007B84 AD400010 */   sw        $zero, 0x10($t2)
    /* 8788 80007B88 906D007F */  lbu        $t5, 0x7F($v1)
  .L80007B8C:
    /* 878C 80007B8C 3C03800A */  lui        $v1, %hi(D_800A7CD0)
    /* 8790 80007B90 00001025 */  or         $v0, $zero, $zero
    /* 8794 80007B94 31AE000F */  andi       $t6, $t5, 0xF
    /* 8798 80007B98 010E0019 */  multu      $t0, $t6
    /* 879C 80007B9C 3C08800A */  lui        $t0, %hi(D_800A7CB8)
    /* 87A0 80007BA0 01603025 */  or         $a2, $t3, $zero
    /* 87A4 80007BA4 25087CB8 */  addiu      $t0, $t0, %lo(D_800A7CB8)
    /* 87A8 80007BA8 3C0E800A */  lui        $t6, %hi(D_800A7C80)
    /* 87AC 80007BAC 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 87B0 80007BB0 24637CD0 */  addiu      $v1, $v1, %lo(D_800A7CD0)
    /* 87B4 80007BB4 00007812 */  mflo       $t7
    /* 87B8 80007BB8 020FC021 */  addu       $t8, $s0, $t7
    /* 87BC 80007BBC 03078021 */  addu       $s0, $t8, $a3
    /* 87C0 80007BC0 26097530 */  addiu      $t1, $s0, 0x7530
    /* 87C4 80007BC4 00026080 */  sll        $t4, $v0, 2
  .L80007BC8:
    /* 87C8 80007BC8 010CC821 */  addu       $t9, $t0, $t4
    /* 87CC 80007BCC 8F2D0000 */  lw         $t5, 0x0($t9)
    /* 87D0 80007BD0 552D0004 */  bnel       $t1, $t5, .L80007BE4
    /* 87D4 80007BD4 24420001 */   addiu     $v0, $v0, 0x1
    /* 87D8 80007BD8 00403025 */  or         $a2, $v0, $zero
    /* 87DC 80007BDC 24020006 */  addiu      $v0, $zero, 0x6
    /* 87E0 80007BE0 24420001 */  addiu      $v0, $v0, 0x1
  .L80007BE4:
    /* 87E4 80007BE4 28410006 */  slti       $at, $v0, 0x6
    /* 87E8 80007BE8 5420FFF7 */  bnel       $at, $zero, .L80007BC8
    /* 87EC 80007BEC 00026080 */   sll       $t4, $v0, 2
    /* 87F0 80007BF0 10CB0009 */  beq        $a2, $t3, .L80007C18
    /* 87F4 80007BF4 00001025 */   or        $v0, $zero, $zero
    /* 87F8 80007BF8 00061080 */  sll        $v0, $a2, 2
    /* 87FC 80007BFC 3C01800A */  lui        $at, %hi(D_800A7CD0)
    /* 8800 80007C00 01C27021 */  addu       $t6, $t6, $v0
    /* 8804 80007C04 8DCE7C80 */  lw         $t6, %lo(D_800A7C80)($t6)
    /* 8808 80007C08 00220821 */  addu       $at, $at, $v0
    /* 880C 80007C0C AC207CD0 */  sw         $zero, %lo(D_800A7CD0)($at)
    /* 8810 80007C10 10000024 */  b          .L80007CA4
    /* 8814 80007C14 AD4E0010 */   sw        $t6, 0x10($t2)
  .L80007C18:
    /* 8818 80007C18 2406FFFF */  addiu      $a2, $zero, -0x1
    /* 881C 80007C1C 24070006 */  addiu      $a3, $zero, 0x6
  .L80007C20:
    /* 8820 80007C20 8C640000 */  lw         $a0, 0x0($v1)
    /* 8824 80007C24 00A4082A */  slt        $at, $a1, $a0
    /* 8828 80007C28 50200004 */  beql       $at, $zero, .L80007C3C
    /* 882C 80007C2C 24420001 */   addiu     $v0, $v0, 0x1
    /* 8830 80007C30 00403025 */  or         $a2, $v0, $zero
    /* 8834 80007C34 00802825 */  or         $a1, $a0, $zero
    /* 8838 80007C38 24420001 */  addiu      $v0, $v0, 0x1
  .L80007C3C:
    /* 883C 80007C3C 1447FFF8 */  bne        $v0, $a3, .L80007C20
    /* 8840 80007C40 24630004 */   addiu     $v1, $v1, 0x4
    /* 8844 80007C44 02002025 */  or         $a0, $s0, $zero
    /* 8848 80007C48 00C02825 */  or         $a1, $a2, $zero
    /* 884C 80007C4C AFA60024 */  sw         $a2, 0x24($sp)
    /* 8850 80007C50 0C001D6C */  jal        voxQueueObjectMap
    /* 8854 80007C54 AFA90020 */   sw        $t1, 0x20($sp)
    /* 8858 80007C58 3C08800A */  lui        $t0, %hi(D_800A7CB8)
    /* 885C 80007C5C 3C0A800A */  lui        $t2, %hi(D_800A7CA0)
    /* 8860 80007C60 254A7CA0 */  addiu      $t2, $t2, %lo(D_800A7CA0)
    /* 8864 80007C64 25087CB8 */  addiu      $t0, $t0, %lo(D_800A7CB8)
    /* 8868 80007C68 8FA60024 */  lw         $a2, 0x24($sp)
    /* 886C 80007C6C 1040000C */  beqz       $v0, .L80007CA0
    /* 8870 80007C70 8FA90020 */   lw        $t1, 0x20($sp)
    /* 8874 80007C74 00061080 */  sll        $v0, $a2, 2
    /* 8878 80007C78 01027821 */  addu       $t7, $t0, $v0
    /* 887C 80007C7C 3C18800A */  lui        $t8, %hi(D_800A7C80)
    /* 8880 80007C80 ADE90000 */  sw         $t1, 0x0($t7)
    /* 8884 80007C84 3C01800A */  lui        $at, %hi(D_800A7CD0)
    /* 8888 80007C88 0302C021 */  addu       $t8, $t8, $v0
    /* 888C 80007C8C 8F187C80 */  lw         $t8, %lo(D_800A7C80)($t8)
    /* 8890 80007C90 00220821 */  addu       $at, $at, $v0
    /* 8894 80007C94 AC207CD0 */  sw         $zero, %lo(D_800A7CD0)($at)
    /* 8898 80007C98 10000002 */  b          .L80007CA4
    /* 889C 80007C9C AD580010 */   sw        $t8, 0x10($t2)
  .L80007CA0:
    /* 88A0 80007CA0 AD400010 */  sw         $zero, 0x10($t2)
  .L80007CA4:
    /* 88A4 80007CA4 01401025 */  or         $v0, $t2, $zero
  .L80007CA8:
    /* 88A8 80007CA8 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 88AC 80007CAC 8FB00018 */  lw         $s0, 0x18($sp)
    /* 88B0 80007CB0 27BD0040 */  addiu      $sp, $sp, 0x40
    /* 88B4 80007CB4 03E00008 */  jr         $ra
    /* 88B8 80007CB8 00000000 */   nop
endlabel voxFindObjectMap

/* returns the address of D_800A7CA0, place of the current vox map */
glabel voxGetMapPlace
    /* 88BC 80007CBC 3C02800A */  lui        $v0, %hi(D_800A7CA0)
    /* 88C0 80007CC0 24427CA0 */  addiu      $v0, $v0, %lo(D_800A7CA0)
    /* 88C4 80007CC4 03E00008 */  jr         $ra
    /* 88C8 80007CC8 00000000 */   nop
endlabel voxGetMapPlace

/* Unpacked size of an animation of file 0x1D by its table offset. */
glabel animGetFileSize
    /* 88CC 80007CCC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 88D0 80007CD0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 88D4 80007CD4 00803825 */  or         $a3, $a0, $zero
    /* 88D8 80007CD8 3C0E800A */  lui        $t6, %hi(D_800A7C70)
    /* 88DC 80007CDC 8DCE7C70 */  lw         $t6, %lo(D_800A7C70)($t6)
    /* 88E0 80007CE0 00077880 */  sll        $t7, $a3, 2
    /* 88E4 80007CE4 2404001D */  addiu      $a0, $zero, 0x1D
    /* 88E8 80007CE8 01CFC021 */  addu       $t8, $t6, $t7
    /* 88EC 80007CEC 8F050000 */  lw         $a1, 0x0($t8)
    /* 88F0 80007CF0 0C00E913 */  jal        rzipReadFileSize
    /* 88F4 80007CF4 24060001 */   addiu     $a2, $zero, 0x1
    /* 88F8 80007CF8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 88FC 80007CFC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 8900 80007D00 03E00008 */  jr         $ra
    /* 8904 80007D04 00000000 */   nop
endlabel animGetFileSize

/* Finds the data of one cell by counting the set bits before it. */
glabel voxGetCellData
    /* 8908 80007D08 AFA50004 */  sw         $a1, 0x4($sp)
    /* 890C 80007D0C AFA60008 */  sw         $a2, 0x8($sp)
    /* 8910 80007D10 8FAE0014 */  lw         $t6, 0x14($sp)
    /* 8914 80007D14 8FA20010 */  lw         $v0, 0x10($sp)
    /* 8918 80007D18 8FAA0008 */  lw         $t2, 0x8($sp)
    /* 891C 80007D1C 000E78C3 */  sra        $t7, $t6, 3
    /* 8920 80007D20 11E0000F */  beqz       $t7, .L80007D60
    /* 8924 80007D24 00027040 */   sll       $t6, $v0, 1
    /* 8928 80007D28 8FA20010 */  lw         $v0, 0x10($sp)
    /* 892C 80007D2C 8FAD0008 */  lw         $t5, 0x8($sp)
    /* 8930 80007D30 0002C040 */  sll        $t8, $v0, 1
    /* 8934 80007D34 0302C821 */  addu       $t9, $t8, $v0
    /* 8938 80007D38 03244021 */  addu       $t0, $t9, $a0
    /* 893C 80007D3C 91030001 */  lbu        $v1, 0x1($t0)
    /* 8940 80007D40 910A0002 */  lbu        $t2, 0x2($t0)
    /* 8944 80007D44 00023140 */  sll        $a2, $v0, 5
    /* 8948 80007D48 34CC0010 */  ori        $t4, $a2, 0x10
    /* 894C 80007D4C 00034902 */  srl        $t1, $v1, 4
    /* 8950 80007D50 000A5900 */  sll        $t3, $t2, 4
    /* 8954 80007D54 012B1825 */  or         $v1, $t1, $t3
    /* 8958 80007D58 1000000A */  b          .L80007D84
    /* 895C 80007D5C 018D2821 */   addu      $a1, $t4, $t5
  .L80007D60:
    /* 8960 80007D60 01C27821 */  addu       $t7, $t6, $v0
    /* 8964 80007D64 008F4021 */  addu       $t0, $a0, $t7
    /* 8968 80007D68 91180001 */  lbu        $t8, 0x1($t0)
    /* 896C 80007D6C 91030000 */  lbu        $v1, 0x0($t0)
    /* 8970 80007D70 00023140 */  sll        $a2, $v0, 5
    /* 8974 80007D74 3319000F */  andi       $t9, $t8, 0xF
    /* 8978 80007D78 00194A00 */  sll        $t1, $t9, 8
    /* 897C 80007D7C 00CA2821 */  addu       $a1, $a2, $t2
    /* 8980 80007D80 00691825 */  or         $v1, $v1, $t1
  .L80007D84:
    /* 8984 80007D84 8FAB0014 */  lw         $t3, 0x14($sp)
    /* 8988 80007D88 8FB80008 */  lw         $t8, 0x8($sp)
    /* 898C 80007D8C 000768C3 */  sra        $t5, $a3, 3
    /* 8990 80007D90 000B6040 */  sll        $t4, $t3, 1
    /* 8994 80007D94 018D7021 */  addu       $t6, $t4, $t5
    /* 8998 80007D98 00CE7825 */  or         $t7, $a2, $t6
    /* 899C 80007D9C 01F81021 */  addu       $v0, $t7, $t8
    /* 89A0 80007DA0 00A2082B */  sltu       $at, $a1, $v0
    /* 89A4 80007DA4 1020000D */  beqz       $at, .L80007DDC
    /* 89A8 80007DA8 30EA0007 */   andi      $t2, $a3, 0x7
    /* 89AC 80007DAC 90A40000 */  lbu        $a0, 0x0($a1)
  .L80007DB0:
    /* 89B0 80007DB0 24A50001 */  addiu      $a1, $a1, 0x1
    /* 89B4 80007DB4 00A2082B */  sltu       $at, $a1, $v0
    /* 89B8 80007DB8 10800006 */  beqz       $a0, .L80007DD4
  .L80007DBC:
    /* 89BC 80007DBC 2499FFFF */   addiu     $t9, $a0, -0x1
    /* 89C0 80007DC0 00992024 */  and        $a0, $a0, $t9
    /* 89C4 80007DC4 308900FF */  andi       $t1, $a0, 0xFF
    /* 89C8 80007DC8 01202025 */  or         $a0, $t1, $zero
    /* 89CC 80007DCC 1520FFFB */  bnez       $t1, .L80007DBC
    /* 89D0 80007DD0 24630001 */   addiu     $v1, $v1, 0x1
  .L80007DD4:
    /* 89D4 80007DD4 5420FFF6 */  bnel       $at, $zero, .L80007DB0
    /* 89D8 80007DD8 90A40000 */   lbu       $a0, 0x0($a1)
  .L80007DDC:
    /* 89DC 80007DDC 90A40000 */  lbu        $a0, 0x0($a1)
    /* 89E0 80007DE0 240B0008 */  addiu      $t3, $zero, 0x8
    /* 89E4 80007DE4 016A6023 */  subu       $t4, $t3, $t2
    /* 89E8 80007DE8 240D00FF */  addiu      $t5, $zero, 0xFF
    /* 89EC 80007DEC 018D7806 */  srlv       $t7, $t5, $t4
    /* 89F0 80007DF0 008F2024 */  and        $a0, $a0, $t7
    /* 89F4 80007DF4 309800FF */  andi       $t8, $a0, 0xFF
    /* 89F8 80007DF8 13000007 */  beqz       $t8, .L80007E18
    /* 89FC 80007DFC 03002025 */   or        $a0, $t8, $zero
  .L80007E00:
    /* 8A00 80007E00 2499FFFF */  addiu      $t9, $a0, -0x1
    /* 8A04 80007E04 00992024 */  and        $a0, $a0, $t9
    /* 8A08 80007E08 308900FF */  andi       $t1, $a0, 0xFF
    /* 8A0C 80007E0C 01202025 */  or         $a0, $t1, $zero
    /* 8A10 80007E10 1520FFFB */  bnez       $t1, .L80007E00
    /* 8A14 80007E14 24630001 */   addiu     $v1, $v1, 0x1
  .L80007E18:
    /* 8A18 80007E18 8FAA0004 */  lw         $t2, 0x4($sp)
    /* 8A1C 80007E1C 00035880 */  sll        $t3, $v1, 2
    /* 8A20 80007E20 016A1021 */  addu       $v0, $t3, $t2
    /* 8A24 80007E24 03E00008 */  jr         $ra
    /* 8A28 80007E28 00000000 */   nop
endlabel voxGetCellData

/* Voxel cell to world position: times 10 plus 5. */
glabel voxCellToWorld
    /* 8A2C 80007E2C 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 8A30 80007E30 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 8A34 80007E34 2402000A */  addiu      $v0, $zero, 0xA
    /* 8A38 80007E38 84AE0000 */  lh         $t6, 0x0($a1)
    /* 8A3C 80007E3C 3C03800A */  lui        $v1, %hi(D_800A7D08)
    /* 8A40 80007E40 00803825 */  or         $a3, $a0, $zero
    /* 8A44 80007E44 01C20019 */  multu      $t6, $v0
    /* 8A48 80007E48 248E0008 */  addiu      $t6, $a0, 0x8
    /* 8A4C 80007E4C 248D0004 */  addiu      $t5, $a0, 0x4
    /* 8A50 80007E50 00007812 */  mflo       $t7
    /* 8A54 80007E54 25F80005 */  addiu      $t8, $t7, 0x5
    /* 8A58 80007E58 44982000 */  mtc1       $t8, $f4
    /* 8A5C 80007E5C 00000000 */  nop
    /* 8A60 80007E60 468021A0 */  cvt.s.w    $f6, $f4
    /* 8A64 80007E64 E4860000 */  swc1       $f6, 0x0($a0)
    /* 8A68 80007E68 84B90002 */  lh         $t9, 0x2($a1)
    /* 8A6C 80007E6C 03220019 */  multu      $t9, $v0
    /* 8A70 80007E70 00004012 */  mflo       $t0
    /* 8A74 80007E74 25090005 */  addiu      $t1, $t0, 0x5
    /* 8A78 80007E78 44894000 */  mtc1       $t1, $f8
    /* 8A7C 80007E7C 00000000 */  nop
    /* 8A80 80007E80 468042A0 */  cvt.s.w    $f10, $f8
    /* 8A84 80007E84 E48A0004 */  swc1       $f10, 0x4($a0)
    /* 8A88 80007E88 84AA0004 */  lh         $t2, 0x4($a1)
    /* 8A8C 80007E8C 01420019 */  multu      $t2, $v0
    /* 8A90 80007E90 00005812 */  mflo       $t3
    /* 8A94 80007E94 256C0005 */  addiu      $t4, $t3, 0x5
    /* 8A98 80007E98 448C8000 */  mtc1       $t4, $f16
    /* 8A9C 80007E9C 00000000 */  nop
    /* 8AA0 80007EA0 468084A0 */  cvt.s.w    $f18, $f16
    /* 8AA4 80007EA4 E4920008 */  swc1       $f18, 0x8($a0)
    /* 8AA8 80007EA8 8C637D08 */  lw         $v1, %lo(D_800A7D08)($v1)
    /* 8AAC 80007EAC 50600009 */  beql       $v1, $zero, .L80007ED4
    /* 8AB0 80007EB0 8FBF0024 */   lw        $ra, 0x24($sp)
    /* 8AB4 80007EB4 C48C0000 */  lwc1       $f12, 0x0($a0)
    /* 8AB8 80007EB8 C48E0004 */  lwc1       $f14, 0x4($a0)
    /* 8ABC 80007EBC 8C860008 */  lw         $a2, 0x8($a0)
    /* 8AC0 80007EC0 AFA30018 */  sw         $v1, 0x18($sp)
    /* 8AC4 80007EC4 AFAE0014 */  sw         $t6, 0x14($sp)
    /* 8AC8 80007EC8 0C001140 */  jal        carrierToWorld
    /* 8ACC 80007ECC AFAD0010 */   sw        $t5, 0x10($sp)
    /* 8AD0 80007ED0 8FBF0024 */  lw         $ra, 0x24($sp)
  .L80007ED4:
    /* 8AD4 80007ED4 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 8AD8 80007ED8 03E00008 */  jr         $ra
    /* 8ADC 80007EDC 00000000 */   nop
endlabel voxCellToWorld

/* World position to voxel cell: divided by 10, rounded down. */
glabel voxWorldToCell
    /* 8AE0 80007EE0 27BDFFB0 */  addiu      $sp, $sp, -0x50
    /* 8AE4 80007EE4 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 8AE8 80007EE8 AFA50054 */  sw         $a1, 0x54($sp)
    /* 8AEC 80007EEC C4840000 */  lwc1       $f4, 0x0($a0)
    /* 8AF0 80007EF0 3C02800A */  lui        $v0, %hi(D_800A7D08)
    /* 8AF4 80007EF4 8C427D08 */  lw         $v0, %lo(D_800A7D08)($v0)
    /* 8AF8 80007EF8 E7A4004C */  swc1       $f4, 0x4C($sp)
    /* 8AFC 80007EFC C4860004 */  lwc1       $f6, 0x4($a0)
    /* 8B00 80007F00 C7AC004C */  lwc1       $f12, 0x4C($sp)
    /* 8B04 80007F04 27A7004C */  addiu      $a3, $sp, 0x4C
    /* 8B08 80007F08 E7A60048 */  swc1       $f6, 0x48($sp)
    /* 8B0C 80007F0C C4880008 */  lwc1       $f8, 0x8($a0)
    /* 8B10 80007F10 C7AE0048 */  lwc1       $f14, 0x48($sp)
    /* 8B14 80007F14 10400009 */  beqz       $v0, .L80007F3C
    /* 8B18 80007F18 E7A80044 */   swc1      $f8, 0x44($sp)
    /* 8B1C 80007F1C C7A20044 */  lwc1       $f2, 0x44($sp)
    /* 8B20 80007F20 27AE0048 */  addiu      $t6, $sp, 0x48
    /* 8B24 80007F24 27AF0044 */  addiu      $t7, $sp, 0x44
    /* 8B28 80007F28 44061000 */  mfc1       $a2, $f2
    /* 8B2C 80007F2C AFAF0014 */  sw         $t7, 0x14($sp)
    /* 8B30 80007F30 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 8B34 80007F34 0C001162 */  jal        carrierFromWorld
    /* 8B38 80007F38 AFA20018 */   sw        $v0, 0x18($sp)
  .L80007F3C:
    /* 8B3C 80007F3C C7A20044 */  lwc1       $f2, 0x44($sp)
    /* 8B40 80007F40 C7AC004C */  lwc1       $f12, 0x4C($sp)
    /* 8B44 80007F44 C7AE0048 */  lwc1       $f14, 0x48($sp)
    /* 8B48 80007F48 44800000 */  mtc1       $zero, $f0
    /* 8B4C 80007F4C 4600148D */  trunc.w.s  $f18, $f2
    /* 8B50 80007F50 8FAA0054 */  lw         $t2, 0x54($sp)
    /* 8B54 80007F54 4600628D */  trunc.w.s  $f10, $f12
    /* 8B58 80007F58 44079000 */  mfc1       $a3, $f18
    /* 8B5C 80007F5C 4600740D */  trunc.w.s  $f16, $f14
    /* 8B60 80007F60 44025000 */  mfc1       $v0, $f10
    /* 8B64 80007F64 00E03025 */  or         $a2, $a3, $zero
    /* 8B68 80007F68 4600603C */  c.lt.s     $f12, $f0
    /* 8B6C 80007F6C 44038000 */  mfc1       $v1, $f16
    /* 8B70 80007F70 00402025 */  or         $a0, $v0, $zero
    /* 8B74 80007F74 45000002 */  bc1f       .L80007F80
    /* 8B78 80007F78 00602825 */   or        $a1, $v1, $zero
    /* 8B7C 80007F7C 2444FFF6 */  addiu      $a0, $v0, -0xA
  .L80007F80:
    /* 8B80 80007F80 4600703C */  c.lt.s     $f14, $f0
    /* 8B84 80007F84 2402000A */  addiu      $v0, $zero, 0xA
    /* 8B88 80007F88 45020003 */  bc1fl      .L80007F98
    /* 8B8C 80007F8C 4600103C */   c.lt.s    $f2, $f0
    /* 8B90 80007F90 2465FFF6 */  addiu      $a1, $v1, -0xA
    /* 8B94 80007F94 4600103C */  c.lt.s     $f2, $f0
  .L80007F98:
    /* 8B98 80007F98 00000000 */  nop
    /* 8B9C 80007F9C 45000002 */  bc1f       .L80007FA8
    /* 8BA0 80007FA0 00000000 */   nop
    /* 8BA4 80007FA4 24E6FFF6 */  addiu      $a2, $a3, -0xA
  .L80007FA8:
    /* 8BA8 80007FA8 0082001A */  div        $zero, $a0, $v0
    /* 8BAC 80007FAC 00004812 */  mflo       $t1
    /* 8BB0 80007FB0 A5490000 */  sh         $t1, 0x0($t2)
    /* 8BB4 80007FB4 14400002 */  bnez       $v0, .L80007FC0
    /* 8BB8 80007FB8 00000000 */   nop
    /* 8BBC 80007FBC 0007000D */  break      7
  .L80007FC0:
    /* 8BC0 80007FC0 2401FFFF */  addiu      $at, $zero, -0x1
    /* 8BC4 80007FC4 14410004 */  bne        $v0, $at, .L80007FD8
    /* 8BC8 80007FC8 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 8BCC 80007FCC 14810002 */  bne        $a0, $at, .L80007FD8
    /* 8BD0 80007FD0 00000000 */   nop
    /* 8BD4 80007FD4 0006000D */  break      6
  .L80007FD8:
    /* 8BD8 80007FD8 00A2001A */  div        $zero, $a1, $v0
    /* 8BDC 80007FDC 00005812 */  mflo       $t3
    /* 8BE0 80007FE0 A54B0002 */  sh         $t3, 0x2($t2)
    /* 8BE4 80007FE4 14400002 */  bnez       $v0, .L80007FF0
    /* 8BE8 80007FE8 00000000 */   nop
    /* 8BEC 80007FEC 0007000D */  break      7
  .L80007FF0:
    /* 8BF0 80007FF0 2401FFFF */  addiu      $at, $zero, -0x1
    /* 8BF4 80007FF4 14410004 */  bne        $v0, $at, .L80008008
    /* 8BF8 80007FF8 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 8BFC 80007FFC 14A10002 */  bne        $a1, $at, .L80008008
    /* 8C00 80008000 00000000 */   nop
    /* 8C04 80008004 0006000D */  break      6
  .L80008008:
    /* 8C08 80008008 00C2001A */  div        $zero, $a2, $v0
    /* 8C0C 8000800C 00006012 */  mflo       $t4
    /* 8C10 80008010 A54C0004 */  sh         $t4, 0x4($t2)
    /* 8C14 80008014 14400002 */  bnez       $v0, .L80008020
    /* 8C18 80008018 00000000 */   nop
    /* 8C1C 8000801C 0007000D */  break      7
  .L80008020:
    /* 8C20 80008020 2401FFFF */  addiu      $at, $zero, -0x1
    /* 8C24 80008024 14410004 */  bne        $v0, $at, .L80008038
    /* 8C28 80008028 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 8C2C 8000802C 14C10002 */  bne        $a2, $at, .L80008038
    /* 8C30 80008030 00000000 */   nop
    /* 8C34 80008034 0006000D */  break      6
  .L80008038:
    /* 8C38 80008038 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 8C3C 8000803C 27BD0050 */  addiu      $sp, $sp, 0x50
    /* 8C40 80008040 03E00008 */  jr         $ra
    /* 8C44 80008044 00000000 */   nop
endlabel voxWorldToCell

/* Steps through the cells between two points and stops at the first solid one. */
glabel voxLineOfSight
    /* 8C48 80008048 27BDFF28 */  addiu      $sp, $sp, -0xD8
    /* 8C4C 8000804C AFB10024 */  sw         $s1, 0x24($sp)
    /* 8C50 80008050 AFB00020 */  sw         $s0, 0x20($sp)
    /* 8C54 80008054 27B00080 */  addiu      $s0, $sp, 0x80
    /* 8C58 80008058 00A08825 */  or         $s1, $a1, $zero
    /* 8C5C 8000805C AFBF0044 */  sw         $ra, 0x44($sp)
    /* 8C60 80008060 AFBE0040 */  sw         $fp, 0x40($sp)
    /* 8C64 80008064 AFB7003C */  sw         $s7, 0x3C($sp)
    /* 8C68 80008068 AFB60038 */  sw         $s6, 0x38($sp)
    /* 8C6C 8000806C AFB50034 */  sw         $s5, 0x34($sp)
    /* 8C70 80008070 AFB40030 */  sw         $s4, 0x30($sp)
    /* 8C74 80008074 AFB3002C */  sw         $s3, 0x2C($sp)
    /* 8C78 80008078 AFB20028 */  sw         $s2, 0x28($sp)
    /* 8C7C 8000807C AFA600E0 */  sw         $a2, 0xE0($sp)
    /* 8C80 80008080 AFA700E4 */  sw         $a3, 0xE4($sp)
    /* 8C84 80008084 88810000 */  lwl        $at, 0x0($a0)
    /* 8C88 80008088 98810003 */  lwr        $at, 0x3($a0)
    /* 8C8C 8000808C 24090001 */  addiu      $t1, $zero, 0x1
    /* 8C90 80008090 AE010000 */  sw         $at, 0x0($s0)
    /* 8C94 80008094 94810004 */  lhu        $at, 0x4($a0)
    /* 8C98 80008098 02002025 */  or         $a0, $s0, $zero
    /* 8C9C 8000809C A6010004 */  sh         $at, 0x4($s0)
    /* 8CA0 800080A0 87AB0080 */  lh         $t3, 0x80($sp)
    /* 8CA4 800080A4 86390000 */  lh         $t9, 0x0($s1)
    /* 8CA8 800080A8 87AD0082 */  lh         $t5, 0x82($sp)
    /* 8CAC 800080AC 87AE0084 */  lh         $t6, 0x84($sp)
    /* 8CB0 800080B0 032B4023 */  subu       $t0, $t9, $t3
    /* 8CB4 800080B4 05030004 */  bgezl      $t0, .L800080C8
    /* 8CB8 800080B8 862C0002 */   lh        $t4, 0x2($s1)
    /* 8CBC 800080BC 2409FFFF */  addiu      $t1, $zero, -0x1
    /* 8CC0 800080C0 00084023 */  negu       $t0, $t0
    /* 8CC4 800080C4 862C0002 */  lh         $t4, 0x2($s1)
  .L800080C8:
    /* 8CC8 800080C8 24050001 */  addiu      $a1, $zero, 0x1
    /* 8CCC 800080CC 018D1023 */  subu       $v0, $t4, $t5
    /* 8CD0 800080D0 04430004 */  bgezl      $v0, .L800080E4
    /* 8CD4 800080D4 862F0004 */   lh        $t7, 0x4($s1)
    /* 8CD8 800080D8 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 8CDC 800080DC 00021023 */  negu       $v0, $v0
    /* 8CE0 800080E0 862F0004 */  lh         $t7, 0x4($s1)
  .L800080E4:
    /* 8CE4 800080E4 24060001 */  addiu      $a2, $zero, 0x1
    /* 8CE8 800080E8 0048B823 */  subu       $s7, $v0, $t0
    /* 8CEC 800080EC 01EE1823 */  subu       $v1, $t7, $t6
    /* 8CF0 800080F0 04630004 */  bgezl      $v1, .L80008104
    /* 8CF4 800080F4 00689023 */   subu      $s2, $v1, $t0
    /* 8CF8 800080F8 2406FFFF */  addiu      $a2, $zero, -0x1
    /* 8CFC 800080FC 00031823 */  negu       $v1, $v1
    /* 8D00 80008100 00689023 */  subu       $s2, $v1, $t0
  .L80008104:
    /* 8D04 80008104 00439823 */  subu       $s3, $v0, $v1
    /* 8D08 80008108 AFA200AC */  sw         $v0, 0xAC($sp)
    /* 8D0C 8000810C AFA300A8 */  sw         $v1, 0xA8($sp)
    /* 8D10 80008110 AFA500D0 */  sw         $a1, 0xD0($sp)
    /* 8D14 80008114 AFA600CC */  sw         $a2, 0xCC($sp)
    /* 8D18 80008118 AFA800B0 */  sw         $t0, 0xB0($sp)
    /* 8D1C 8000811C AFA900D4 */  sw         $t1, 0xD4($sp)
    /* 8D20 80008120 0C001DDE */  jal        voxFindMap
    /* 8D24 80008124 AFB100DC */   sw        $s1, 0xDC($sp)
    /* 8D28 80008128 3C0A800A */  lui        $t2, %hi(D_800A7CA0)
    /* 8D2C 8000812C 254A7CA0 */  addiu      $t2, $t2, %lo(D_800A7CA0)
    /* 8D30 80008130 8D590008 */  lw         $t9, 0x8($t2)
    /* 8D34 80008134 87B80080 */  lh         $t8, 0x80($sp)
    /* 8D38 80008138 8D4D000C */  lw         $t5, 0xC($t2)
    /* 8D3C 8000813C 87AC0084 */  lh         $t4, 0x84($sp)
    /* 8D40 80008140 0319A823 */  subu       $s5, $t8, $t9
    /* 8D44 80008144 27B80080 */  addiu      $t8, $sp, 0x80
    /* 8D48 80008148 8F010000 */  lw         $at, 0x0($t8)
    /* 8D4C 8000814C 27AE0078 */  addiu      $t6, $sp, 0x78
    /* 8D50 80008150 018D8823 */  subu       $s1, $t4, $t5
    /* 8D54 80008154 ADC10000 */  sw         $at, 0x0($t6)
    /* 8D58 80008158 97010004 */  lhu        $at, 0x4($t8)
    /* 8D5C 8000815C 32AB003F */  andi       $t3, $s5, 0x3F
    /* 8D60 80008160 322F003F */  andi       $t7, $s1, 0x3F
    /* 8D64 80008164 A5C10004 */  sh         $at, 0x4($t6)
    /* 8D68 80008168 0160A825 */  or         $s5, $t3, $zero
    /* 8D6C 8000816C 01E08825 */  or         $s1, $t7, $zero
    /* 8D70 80008170 8FAF00B0 */  lw         $t7, 0xB0($sp)
    /* 8D74 80008174 8FAB00AC */  lw         $t3, 0xAC($sp)
    /* 8D78 80008178 8FAE00A8 */  lw         $t6, 0xA8($sp)
    /* 8D7C 8000817C 240D0001 */  addiu      $t5, $zero, 0x1
    /* 8D80 80008180 01EBC821 */  addu       $t9, $t7, $t3
    /* 8D84 80008184 032E2021 */  addu       $a0, $t9, $t6
    /* 8D88 80008188 2498FFFF */  addiu      $t8, $a0, -0x1
    /* 8D8C 8000818C 0000A025 */  or         $s4, $zero, $zero
    /* 8D90 80008190 A3AD0067 */  sb         $t5, 0x67($sp)
    /* 8D94 80008194 108000CC */  beqz       $a0, .L800084C8
    /* 8D98 80008198 AFB800A4 */   sw        $t8, 0xA4($sp)
    /* 8D9C 8000819C 8FBE009C */  lw         $fp, 0x9C($sp)
    /* 8DA0 800081A0 8FB60088 */  lw         $s6, 0x88($sp)
  .L800081A4:
    /* 8DA4 800081A4 93AC00EB */  lbu        $t4, 0xEB($sp)
    /* 8DA8 800081A8 93AD0067 */  lbu        $t5, 0x67($sp)
    /* 8DAC 800081AC 51800006 */  beql       $t4, $zero, .L800081C8
    /* 8DB0 800081B0 8D430010 */   lw        $v1, 0x10($t2)
    /* 8DB4 800081B4 51A00004 */  beql       $t5, $zero, .L800081C8
    /* 8DB8 800081B8 8D430010 */   lw        $v1, 0x10($t2)
    /* 8DBC 800081BC 10000050 */  b          .L80008300
    /* 8DC0 800081C0 A3A00067 */   sb        $zero, 0x67($sp)
    /* 8DC4 800081C4 8D430010 */  lw         $v1, 0x10($t2)
  .L800081C8:
    /* 8DC8 800081C8 00114883 */  sra        $t1, $s1, 2
    /* 8DCC 800081CC 00097840 */  sll        $t7, $t1, 1
    /* 8DD0 800081D0 1060004B */  beqz       $v1, .L80008300
    /* 8DD4 800081D4 00153883 */   sra       $a3, $s5, 2
    /* 8DD8 800081D8 000758C3 */  sra        $t3, $a3, 3
    /* 8DDC 800081DC 01EB2821 */  addu       $a1, $t7, $t3
    /* 8DE0 800081E0 14740005 */  bne        $v1, $s4, .L800081F8
    /* 8DE4 800081E4 30E80007 */   andi      $t0, $a3, 0x7
    /* 8DE8 800081E8 87B90082 */  lh         $t9, 0x82($sp)
    /* 8DEC 800081EC 87AE007A */  lh         $t6, 0x7A($sp)
    /* 8DF0 800081F0 532E0016 */  beql       $t9, $t6, .L8000824C
    /* 8DF4 800081F4 8C660024 */   lw        $a2, 0x24($v1)
  .L800081F8:
    /* 8DF8 800081F8 8C620004 */  lw         $v0, 0x4($v1)
    /* 8DFC 800081FC 87B80082 */  lh         $t8, 0x82($sp)
    /* 8E00 80008200 24160001 */  addiu      $s6, $zero, 0x1
    /* 8E04 80008204 87AC0082 */  lh         $t4, 0x82($sp)
    /* 8E08 80008208 0302082A */  slt        $at, $t8, $v0
    /* 8E0C 8000820C 10200004 */  beqz       $at, .L80008220
    /* 8E10 80008210 0060A025 */   or        $s4, $v1, $zero
    /* 8E14 80008214 0000F025 */  or         $fp, $zero, $zero
    /* 8E18 80008218 1000000B */  b          .L80008248
    /* 8E1C 8000821C A7B8007A */   sh        $t8, 0x7A($sp)
  .L80008220:
    /* 8E20 80008220 8C64000C */  lw         $a0, 0xC($v1)
    /* 8E24 80008224 87AD0082 */  lh         $t5, 0x82($sp)
    /* 8E28 80008228 0184082A */  slt        $at, $t4, $a0
    /* 8E2C 8000822C 14200005 */  bnez       $at, .L80008244
    /* 8E30 80008230 01A2F023 */   subu      $fp, $t5, $v0
    /* 8E34 80008234 0082F023 */  subu       $fp, $a0, $v0
    /* 8E38 80008238 27DEFFFF */  addiu      $fp, $fp, -0x1
    /* 8E3C 8000823C 10000002 */  b          .L80008248
    /* 8E40 80008240 A7AC007A */   sh        $t4, 0x7A($sp)
  .L80008244:
    /* 8E44 80008244 A7AD007A */  sh         $t5, 0x7A($sp)
  .L80008248:
    /* 8E48 80008248 8C660024 */  lw         $a2, 0x24($v1)
  .L8000824C:
    /* 8E4C 8000824C 001E7940 */  sll        $t7, $fp, 5
    /* 8E50 80008250 01E55825 */  or         $t3, $t7, $a1
    /* 8E54 80008254 00CBC821 */  addu       $t9, $a2, $t3
    /* 8E58 80008258 93220000 */  lbu        $v0, 0x0($t9)
    /* 8E5C 8000825C 32300003 */  andi       $s0, $s1, 0x3
    /* 8E60 80008260 01027007 */  srav       $t6, $v0, $t0
    /* 8E64 80008264 31D80001 */  andi       $t8, $t6, 0x1
    /* 8E68 80008268 13000025 */  beqz       $t8, .L80008300
    /* 8E6C 8000826C 32A80003 */   andi      $t0, $s5, 0x3
    /* 8E70 80008270 00086040 */  sll        $t4, $t0, 1
    /* 8E74 80008274 12C0000C */  beqz       $s6, .L800082A8
    /* 8E78 80008278 01804025 */   or        $t0, $t4, $zero
    /* 8E7C 8000827C 8C64001C */  lw         $a0, 0x1C($v1)
    /* 8E80 80008280 8C650014 */  lw         $a1, 0x14($v1)
    /* 8E84 80008284 AFAC004C */  sw         $t4, 0x4C($sp)
    /* 8E88 80008288 AFA90014 */  sw         $t1, 0x14($sp)
    /* 8E8C 8000828C AFBE0010 */  sw         $fp, 0x10($sp)
    /* 8E90 80008290 0C001F42 */  jal        voxGetCellData
    /* 8E94 80008294 0000B025 */   or        $s6, $zero, $zero
    /* 8E98 80008298 3C0A800A */  lui        $t2, %hi(D_800A7CA0)
    /* 8E9C 8000829C 254A7CA0 */  addiu      $t2, $t2, %lo(D_800A7CA0)
    /* 8EA0 800082A0 8FA8004C */  lw         $t0, 0x4C($sp)
    /* 8EA4 800082A4 AFA20068 */  sw         $v0, 0x68($sp)
  .L800082A8:
    /* 8EA8 800082A8 8FAD0068 */  lw         $t5, 0x68($sp)
    /* 8EAC 800082AC 020D7821 */  addu       $t7, $s0, $t5
    /* 8EB0 800082B0 91E20000 */  lbu        $v0, 0x0($t7)
    /* 8EB4 800082B4 01025807 */  srav       $t3, $v0, $t0
    /* 8EB8 800082B8 31790003 */  andi       $t9, $t3, 0x3
    /* 8EBC 800082BC 13200010 */  beqz       $t9, .L80008300
    /* 8EC0 800082C0 00000000 */   nop
    /* 8EC4 800082C4 8FA300E4 */  lw         $v1, 0xE4($sp)
    /* 8EC8 800082C8 27AE0078 */  addiu      $t6, $sp, 0x78
    /* 8ECC 800082CC 50600003 */  beql       $v1, $zero, .L800082DC
    /* 8ED0 800082D0 8FA200E0 */   lw        $v0, 0xE0($sp)
    /* 8ED4 800082D4 A0790000 */  sb         $t9, 0x0($v1)
    /* 8ED8 800082D8 8FA200E0 */  lw         $v0, 0xE0($sp)
  .L800082DC:
    /* 8EDC 800082DC 10400006 */  beqz       $v0, .L800082F8
    /* 8EE0 800082E0 00000000 */   nop
    /* 8EE4 800082E4 8DC10000 */  lw         $at, 0x0($t6)
    /* 8EE8 800082E8 A8410000 */  swl        $at, 0x0($v0)
    /* 8EEC 800082EC B8410003 */  swr        $at, 0x3($v0)
    /* 8EF0 800082F0 95C10004 */  lhu        $at, 0x4($t6)
    /* 8EF4 800082F4 A4410004 */  sh         $at, 0x4($v0)
  .L800082F8:
    /* 8EF8 800082F8 1000007E */  b          .L800084F4
    /* 8EFC 800082FC 00001025 */   or        $v0, $zero, $zero
  .L80008300:
    /* 8F00 80008300 06E10041 */  bgez       $s7, .L80008408
    /* 8F04 80008304 8FA200B0 */   lw        $v0, 0xB0($sp)
    /* 8F08 80008308 8FA200AC */  lw         $v0, 0xAC($sp)
    /* 8F0C 8000830C 87AF0080 */  lh         $t7, 0x80($sp)
    /* 8F10 80008310 00118083 */  sra        $s0, $s1, 2
    /* 8F14 80008314 00026840 */  sll        $t5, $v0, 1
    /* 8F18 80008318 0641001E */  bgez       $s2, .L80008394
    /* 8F1C 8000831C 01A01025 */   or        $v0, $t5, $zero
    /* 8F20 80008320 8FAB00D4 */  lw         $t3, 0xD4($sp)
    /* 8F24 80008324 8D4C0008 */  lw         $t4, 0x8($t2)
    /* 8F28 80008328 02EDB821 */  addu       $s7, $s7, $t5
    /* 8F2C 8000832C 01EBC821 */  addu       $t9, $t7, $t3
    /* 8F30 80008330 8FB800A8 */  lw         $t8, 0xA8($sp)
    /* 8F34 80008334 A7AF0078 */  sh         $t7, 0x78($sp)
    /* 8F38 80008338 00196C00 */  sll        $t5, $t9, 16
    /* 8F3C 8000833C 000D7C03 */  sra        $t7, $t5, 16
    /* 8F40 80008340 01EC1823 */  subu       $v1, $t7, $t4
    /* 8F44 80008344 00035983 */  sra        $t3, $v1, 6
    /* 8F48 80008348 00187040 */  sll        $t6, $t8, 1
    /* 8F4C 8000834C 024E9021 */  addu       $s2, $s2, $t6
    /* 8F50 80008350 A7B90080 */  sh         $t9, 0x80($sp)
    /* 8F54 80008354 11600009 */  beqz       $t3, .L8000837C
    /* 8F58 80008358 00158083 */   sra       $s0, $s5, 2
    /* 8F5C 8000835C 27A40080 */  addiu      $a0, $sp, 0x80
    /* 8F60 80008360 0C001DDE */  jal        voxFindMap
    /* 8F64 80008364 0000A025 */   or        $s4, $zero, $zero
    /* 8F68 80008368 3C0A800A */  lui        $t2, %hi(D_800A7CA0)
    /* 8F6C 8000836C 254A7CA0 */  addiu      $t2, $t2, %lo(D_800A7CA0)
    /* 8F70 80008370 8D4E0008 */  lw         $t6, 0x8($t2)
    /* 8F74 80008374 87B80080 */  lh         $t8, 0x80($sp)
    /* 8F78 80008378 030E1823 */  subu       $v1, $t8, $t6
  .L8000837C:
    /* 8F7C 8000837C 3075003F */  andi       $s5, $v1, 0x3F
    /* 8F80 80008380 0015C883 */  sra        $t9, $s5, 2
    /* 8F84 80008384 5219004B */  beql       $s0, $t9, .L800084B4
    /* 8F88 80008388 8FB800A4 */   lw        $t8, 0xA4($sp)
    /* 8F8C 8000838C 10000048 */  b          .L800084B0
    /* 8F90 80008390 24160001 */   addiu     $s6, $zero, 0x1
  .L80008394:
    /* 8F94 80008394 87AD0084 */  lh         $t5, 0x84($sp)
    /* 8F98 80008398 8FAF00CC */  lw         $t7, 0xCC($sp)
    /* 8F9C 8000839C 8D4E000C */  lw         $t6, 0xC($t2)
    /* 8FA0 800083A0 8FAB00B0 */  lw         $t3, 0xB0($sp)
    /* 8FA4 800083A4 01AF6021 */  addu       $t4, $t5, $t7
    /* 8FA8 800083A8 000CCC00 */  sll        $t9, $t4, 16
    /* 8FAC 800083AC A7AD007C */  sh         $t5, 0x7C($sp)
    /* 8FB0 800083B0 00196C03 */  sra        $t5, $t9, 16
    /* 8FB4 800083B4 01AE1823 */  subu       $v1, $t5, $t6
    /* 8FB8 800083B8 00037983 */  sra        $t7, $v1, 6
    /* 8FBC 800083BC 000BC040 */  sll        $t8, $t3, 1
    /* 8FC0 800083C0 02589023 */  subu       $s2, $s2, $t8
    /* 8FC4 800083C4 A7AC0084 */  sh         $t4, 0x84($sp)
    /* 8FC8 800083C8 11E00009 */  beqz       $t7, .L800083F0
    /* 8FCC 800083CC 02629821 */   addu      $s3, $s3, $v0
    /* 8FD0 800083D0 27A40080 */  addiu      $a0, $sp, 0x80
    /* 8FD4 800083D4 0C001DDE */  jal        voxFindMap
    /* 8FD8 800083D8 0000A025 */   or        $s4, $zero, $zero
    /* 8FDC 800083DC 3C0A800A */  lui        $t2, %hi(D_800A7CA0)
    /* 8FE0 800083E0 254A7CA0 */  addiu      $t2, $t2, %lo(D_800A7CA0)
    /* 8FE4 800083E4 8D58000C */  lw         $t8, 0xC($t2)
    /* 8FE8 800083E8 87AB0084 */  lh         $t3, 0x84($sp)
    /* 8FEC 800083EC 01781823 */  subu       $v1, $t3, $t8
  .L800083F0:
    /* 8FF0 800083F0 3071003F */  andi       $s1, $v1, 0x3F
    /* 8FF4 800083F4 00116083 */  sra        $t4, $s1, 2
    /* 8FF8 800083F8 520C002E */  beql       $s0, $t4, .L800084B4
    /* 8FFC 800083FC 8FB800A4 */   lw        $t8, 0xA4($sp)
    /* 9000 80008400 1000002B */  b          .L800084B0
    /* 9004 80008404 24160001 */   addiu     $s6, $zero, 0x1
  .L80008408:
    /* 9008 80008408 0002C840 */  sll        $t9, $v0, 1
    /* 900C 8000840C 0661001F */  bgez       $s3, .L8000848C
    /* 9010 80008410 03201025 */   or        $v0, $t9, $zero
    /* 9014 80008414 87AD0084 */  lh         $t5, 0x84($sp)
    /* 9018 80008418 8FAE00CC */  lw         $t6, 0xCC($sp)
    /* 901C 8000841C 8D4C000C */  lw         $t4, 0xC($t2)
    /* 9020 80008420 02599023 */  subu       $s2, $s2, $t9
    /* 9024 80008424 01AE7821 */  addu       $t7, $t5, $t6
    /* 9028 80008428 8FAB00AC */  lw         $t3, 0xAC($sp)
    /* 902C 8000842C 000FCC00 */  sll        $t9, $t7, 16
    /* 9030 80008430 A7AD007C */  sh         $t5, 0x7C($sp)
    /* 9034 80008434 00196C03 */  sra        $t5, $t9, 16
    /* 9038 80008438 01AC1823 */  subu       $v1, $t5, $t4
    /* 903C 8000843C 00037183 */  sra        $t6, $v1, 6
    /* 9040 80008440 000BC040 */  sll        $t8, $t3, 1
    /* 9044 80008444 02789821 */  addu       $s3, $s3, $t8
    /* 9048 80008448 A7AF0084 */  sh         $t7, 0x84($sp)
    /* 904C 8000844C 11C00009 */  beqz       $t6, .L80008474
    /* 9050 80008450 00118083 */   sra       $s0, $s1, 2
    /* 9054 80008454 27A40080 */  addiu      $a0, $sp, 0x80
    /* 9058 80008458 0C001DDE */  jal        voxFindMap
    /* 905C 8000845C 0000A025 */   or        $s4, $zero, $zero
    /* 9060 80008460 3C0A800A */  lui        $t2, %hi(D_800A7CA0)
    /* 9064 80008464 254A7CA0 */  addiu      $t2, $t2, %lo(D_800A7CA0)
    /* 9068 80008468 8D58000C */  lw         $t8, 0xC($t2)
    /* 906C 8000846C 87AB0084 */  lh         $t3, 0x84($sp)
    /* 9070 80008470 01781823 */  subu       $v1, $t3, $t8
  .L80008474:
    /* 9074 80008474 3071003F */  andi       $s1, $v1, 0x3F
    /* 9078 80008478 00117883 */  sra        $t7, $s1, 2
    /* 907C 8000847C 520F000D */  beql       $s0, $t7, .L800084B4
    /* 9080 80008480 8FB800A4 */   lw        $t8, 0xA4($sp)
    /* 9084 80008484 1000000A */  b          .L800084B0
    /* 9088 80008488 24160001 */   addiu     $s6, $zero, 0x1
  .L8000848C:
    /* 908C 8000848C 87B90082 */  lh         $t9, 0x82($sp)
    /* 9090 80008490 8FAD00D0 */  lw         $t5, 0xD0($sp)
    /* 9094 80008494 8FAE00A8 */  lw         $t6, 0xA8($sp)
    /* 9098 80008498 02E2B823 */  subu       $s7, $s7, $v0
    /* 909C 8000849C 032D6021 */  addu       $t4, $t9, $t5
    /* 90A0 800084A0 000E5840 */  sll        $t3, $t6, 1
    /* 90A4 800084A4 026B9823 */  subu       $s3, $s3, $t3
    /* 90A8 800084A8 A7AC0082 */  sh         $t4, 0x82($sp)
    /* 90AC 800084AC A7B9007A */  sh         $t9, 0x7A($sp)
  .L800084B0:
    /* 90B0 800084B0 8FB800A4 */  lw         $t8, 0xA4($sp)
  .L800084B4:
    /* 90B4 800084B4 270FFFFF */  addiu      $t7, $t8, -0x1
    /* 90B8 800084B8 1700FF3A */  bnez       $t8, .L800081A4
    /* 90BC 800084BC AFAF00A4 */   sw        $t7, 0xA4($sp)
    /* 90C0 800084C0 AFBE009C */  sw         $fp, 0x9C($sp)
    /* 90C4 800084C4 AFB60088 */  sw         $s6, 0x88($sp)
  .L800084C8:
    /* 90C8 800084C8 8FA200E0 */  lw         $v0, 0xE0($sp)
    /* 90CC 800084CC 8FB900DC */  lw         $t9, 0xDC($sp)
    /* 90D0 800084D0 50400008 */  beql       $v0, $zero, .L800084F4
    /* 90D4 800084D4 24020001 */   addiu     $v0, $zero, 0x1
    /* 90D8 800084D8 8B210000 */  lwl        $at, 0x0($t9)
    /* 90DC 800084DC 9B210003 */  lwr        $at, 0x3($t9)
    /* 90E0 800084E0 A8410000 */  swl        $at, 0x0($v0)
    /* 90E4 800084E4 B8410003 */  swr        $at, 0x3($v0)
    /* 90E8 800084E8 97210004 */  lhu        $at, 0x4($t9)
    /* 90EC 800084EC A4410004 */  sh         $at, 0x4($v0)
    /* 90F0 800084F0 24020001 */  addiu      $v0, $zero, 0x1
  .L800084F4:
    /* 90F4 800084F4 8FBF0044 */  lw         $ra, 0x44($sp)
    /* 90F8 800084F8 8FB00020 */  lw         $s0, 0x20($sp)
    /* 90FC 800084FC 8FB10024 */  lw         $s1, 0x24($sp)
    /* 9100 80008500 8FB20028 */  lw         $s2, 0x28($sp)
    /* 9104 80008504 8FB3002C */  lw         $s3, 0x2C($sp)
    /* 9108 80008508 8FB40030 */  lw         $s4, 0x30($sp)
    /* 910C 8000850C 8FB50034 */  lw         $s5, 0x34($sp)
    /* 9110 80008510 8FB60038 */  lw         $s6, 0x38($sp)
    /* 9114 80008514 8FB7003C */  lw         $s7, 0x3C($sp)
    /* 9118 80008518 8FBE0040 */  lw         $fp, 0x40($sp)
    /* 911C 8000851C 03E00008 */  jr         $ra
    /* 9120 80008520 27BD00D8 */   addiu     $sp, $sp, 0xD8
endlabel voxLineOfSight

/* Bresenham circle around a point; finds where another point lies on it. */
glabel voxMakeCircle
    /* 9124 80008524 27BDFEA0 */  addiu      $sp, $sp, -0x160
    /* 9128 80008528 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 912C 8000852C AFBE0038 */  sw         $fp, 0x38($sp)
    /* 9130 80008530 AFB70034 */  sw         $s7, 0x34($sp)
    /* 9134 80008534 AFB60030 */  sw         $s6, 0x30($sp)
    /* 9138 80008538 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 913C 8000853C AFB40028 */  sw         $s4, 0x28($sp)
    /* 9140 80008540 AFB30024 */  sw         $s3, 0x24($sp)
    /* 9144 80008544 AFB20020 */  sw         $s2, 0x20($sp)
    /* 9148 80008548 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 914C 8000854C AFB00018 */  sw         $s0, 0x18($sp)
    /* 9150 80008550 AFA40160 */  sw         $a0, 0x160($sp)
    /* 9154 80008554 AFA50164 */  sw         $a1, 0x164($sp)
    /* 9158 80008558 AFA60168 */  sw         $a2, 0x168($sp)
    /* 915C 8000855C AFA7016C */  sw         $a3, 0x16C($sp)
    /* 9160 80008560 8FAE0160 */  lw         $t6, 0x160($sp)
    /* 9164 80008564 8FB80164 */  lw         $t8, 0x164($sp)
    /* 9168 80008568 85CF0000 */  lh         $t7, 0x0($t6)
    /* 916C 8000856C 87190000 */  lh         $t9, 0x0($t8)
    /* 9170 80008570 01F91023 */  subu       $v0, $t7, $t9
    /* 9174 80008574 00420019 */  multu      $v0, $v0
    /* 9178 80008578 85CF0004 */  lh         $t7, 0x4($t6)
    /* 917C 8000857C 87190004 */  lh         $t9, 0x4($t8)
    /* 9180 80008580 01F91823 */  subu       $v1, $t7, $t9
    /* 9184 80008584 00007012 */  mflo       $t6
    /* 9188 80008588 00000000 */  nop
    /* 918C 8000858C 00000000 */  nop
    /* 9190 80008590 00630019 */  multu      $v1, $v1
    /* 9194 80008594 0000C012 */  mflo       $t8
    /* 9198 80008598 01D87821 */  addu       $t7, $t6, $t8
    /* 919C 8000859C 448F2000 */  mtc1       $t7, $f4
    /* 91A0 800085A0 0C01F3F4 */  jal        sqrtf
    /* 91A4 800085A4 46802320 */   cvt.s.w   $f12, $f4
    /* 91A8 800085A8 4600018D */  trunc.w.s  $f6, $f0
    /* 91AC 800085AC 3C013F00 */  lui        $at, (0x3F000000 >> 16)
    /* 91B0 800085B0 44818000 */  mtc1       $at, $f16
    /* 91B4 800085B4 00003825 */  or         $a3, $zero, $zero
    /* 91B8 800085B8 44033000 */  mfc1       $v1, $f6
    /* 91BC 800085BC 46100481 */  sub.s      $f18, $f0, $f16
    /* 91C0 800085C0 240E0001 */  addiu      $t6, $zero, 0x1
    /* 91C4 800085C4 44834000 */  mtc1       $v1, $f8
    /* 91C8 800085C8 24050003 */  addiu      $a1, $zero, 0x3
    /* 91CC 800085CC 00005825 */  or         $t3, $zero, $zero
    /* 91D0 800085D0 468042A0 */  cvt.s.w    $f10, $f8
    /* 91D4 800085D4 27A6008C */  addiu      $a2, $sp, 0x8C
    /* 91D8 800085D8 27A900DC */  addiu      $t1, $sp, 0xDC
    /* 91DC 800085DC 00601025 */  or         $v0, $v1, $zero
    /* 91E0 800085E0 4612503C */  c.lt.s     $f10, $f18
    /* 91E4 800085E4 00000000 */  nop
    /* 91E8 800085E8 45020003 */  bc1fl      .L800085F8
    /* 91EC 800085EC 00020823 */   negu      $at, $v0
    /* 91F0 800085F0 24620001 */  addiu      $v0, $v1, 0x1
    /* 91F4 800085F4 00020823 */  negu       $at, $v0
  .L800085F8:
    /* 91F8 800085F8 00012040 */  sll        $a0, $at, 1
    /* 91FC 800085FC 24840005 */  addiu      $a0, $a0, 0x5
    /* 9200 80008600 00404025 */  or         $t0, $v0, $zero
    /* 9204 80008604 01C21823 */  subu       $v1, $t6, $v0
    /* 9208 80008608 AFA000DC */  sw         $zero, 0xDC($sp)
    /* 920C 8000860C 18400018 */  blez       $v0, .L80008670
    /* 9210 80008610 AFA2008C */   sw        $v0, 0x8C($sp)
  .L80008614:
    /* 9214 80008614 18600005 */  blez       $v1, .L8000862C
    /* 9218 80008618 256A0001 */   addiu     $t2, $t3, 0x1
    /* 921C 8000861C 00641821 */  addu       $v1, $v1, $a0
    /* 9220 80008620 24840004 */  addiu      $a0, $a0, 0x4
    /* 9224 80008624 10000003 */  b          .L80008634
    /* 9228 80008628 2508FFFF */   addiu     $t0, $t0, -0x1
  .L8000862C:
    /* 922C 8000862C 00651821 */  addu       $v1, $v1, $a1
    /* 9230 80008630 24840002 */  addiu      $a0, $a0, 0x2
  .L80008634:
    /* 9234 80008634 000AC080 */  sll        $t8, $t2, 2
    /* 9238 80008638 01387821 */  addu       $t7, $t1, $t8
    /* 923C 8000863C 24E70001 */  addiu      $a3, $a3, 0x1
    /* 9240 80008640 ADE70000 */  sw         $a3, 0x0($t7)
    /* 9244 80008644 29410014 */  slti       $at, $t2, 0x14
    /* 9248 80008648 24A50002 */  addiu      $a1, $a1, 0x2
    /* 924C 8000864C ACC80004 */  sw         $t0, 0x4($a2)
    /* 9250 80008650 01405825 */  or         $t3, $t2, $zero
    /* 9254 80008654 14200003 */  bnez       $at, .L80008664
    /* 9258 80008658 24C60004 */   addiu     $a2, $a2, 0x4
    /* 925C 8000865C 100000B7 */  b          .L8000893C
    /* 9260 80008660 00001025 */   or        $v0, $zero, $zero
  .L80008664:
    /* 9264 80008664 00E8082A */  slt        $at, $a3, $t0
    /* 9268 80008668 1420FFEA */  bnez       $at, .L80008614
    /* 926C 8000866C 00000000 */   nop
  .L80008670:
    /* 9270 80008670 00004825 */  or         $t1, $zero, $zero
    /* 9274 80008674 05600056 */  bltz       $t3, .L800087D0
    /* 9278 80008678 AFAB0138 */   sw        $t3, 0x138($sp)
    /* 927C 8000867C 3C14800A */  lui        $s4, %hi(D_800A7C98)
    /* 9280 80008680 26947C98 */  addiu      $s4, $s4, %lo(D_800A7C98)
    /* 9284 80008684 256A0001 */  addiu      $t2, $t3, 0x1
    /* 9288 80008688 000B3040 */  sll        $a2, $t3, 1
    /* 928C 8000868C 00006025 */  or         $t4, $zero, $zero
    /* 9290 80008690 27AD00DC */  addiu      $t5, $sp, 0xDC
    /* 9294 80008694 27BF008C */  addiu      $ra, $sp, 0x8C
    /* 9298 80008698 AFAB0138 */  sw         $t3, 0x138($sp)
  .L8000869C:
    /* 929C 8000869C 8FB90160 */  lw         $t9, 0x160($sp)
    /* 92A0 800086A0 8DA70000 */  lw         $a3, 0x0($t5)
    /* 92A4 800086A4 8FE80000 */  lw         $t0, 0x0($ra)
    /* 92A8 800086A8 87220000 */  lh         $v0, 0x0($t9)
    /* 92AC 800086AC 87230004 */  lh         $v1, 0x4($t9)
    /* 92B0 800086B0 00C95823 */  subu       $t3, $a2, $t1
    /* 92B4 800086B4 0047A821 */  addu       $s5, $v0, $a3
    /* 92B8 800086B8 00678823 */  subu       $s1, $v1, $a3
    /* 92BC 800086BC 0011C400 */  sll        $t8, $s1, 16
    /* 92C0 800086C0 03008825 */  or         $s1, $t8, $zero
    /* 92C4 800086C4 00678021 */  addu       $s0, $v1, $a3
    /* 92C8 800086C8 00689021 */  addu       $s2, $v1, $t0
    /* 92CC 800086CC 8E980000 */  lw         $t8, 0x0($s4)
    /* 92D0 800086D0 00127C00 */  sll        $t7, $s2, 16
    /* 92D4 800086D4 00107400 */  sll        $t6, $s0, 16
    /* 92D8 800086D8 0047B023 */  subu       $s6, $v0, $a3
    /* 92DC 800086DC 0048B821 */  addu       $s7, $v0, $t0
    /* 92E0 800086E0 0048F023 */  subu       $fp, $v0, $t0
    /* 92E4 800086E4 01C08025 */  or         $s0, $t6, $zero
    /* 92E8 800086E8 32A2FFFF */  andi       $v0, $s5, 0xFFFF
    /* 92EC 800086EC 01E09025 */  or         $s2, $t7, $zero
    /* 92F0 800086F0 004F7025 */  or         $t6, $v0, $t7
    /* 92F4 800086F4 030C7821 */  addu       $t7, $t8, $t4
    /* 92F8 800086F8 ADEE0000 */  sw         $t6, 0x0($t7)
    /* 92FC 800086FC 00689823 */  subu       $s3, $v1, $t0
    /* 9300 80008700 8E980000 */  lw         $t8, 0x0($s4)
    /* 9304 80008704 0013CC00 */  sll        $t9, $s3, 16
    /* 9308 80008708 03209825 */  or         $s3, $t9, $zero
    /* 930C 8000870C 32E3FFFF */  andi       $v1, $s7, 0xFFFF
    /* 9310 80008710 000B7080 */  sll        $t6, $t3, 2
    /* 9314 80008714 0070C825 */  or         $t9, $v1, $s0
    /* 9318 80008718 030E7821 */  addu       $t7, $t8, $t6
    /* 931C 8000871C ADF90000 */  sw         $t9, 0x0($t7)
    /* 9320 80008720 8E8E0000 */  lw         $t6, 0x0($s4)
    /* 9324 80008724 01262021 */  addu       $a0, $t1, $a2
    /* 9328 80008728 0004C880 */  sll        $t9, $a0, 2
    /* 932C 8000872C 0071C025 */  or         $t8, $v1, $s1
    /* 9330 80008730 01D97821 */  addu       $t7, $t6, $t9
    /* 9334 80008734 ADF80000 */  sw         $t8, 0x0($t7)
    /* 9338 80008738 8E990000 */  lw         $t9, 0x0($s4)
    /* 933C 8000873C 01662821 */  addu       $a1, $t3, $a2
    /* 9340 80008740 0005C080 */  sll        $t8, $a1, 2
    /* 9344 80008744 00537025 */  or         $t6, $v0, $s3
    /* 9348 80008748 03387821 */  addu       $t7, $t9, $t8
    /* 934C 8000874C ADEE0000 */  sw         $t6, 0x0($t7)
    /* 9350 80008750 8E980000 */  lw         $t8, 0x0($s4)
    /* 9354 80008754 00862021 */  addu       $a0, $a0, $a2
    /* 9358 80008758 00047080 */  sll        $t6, $a0, 2
    /* 935C 8000875C 32C2FFFF */  andi       $v0, $s6, 0xFFFF
    /* 9360 80008760 0053C825 */  or         $t9, $v0, $s3
    /* 9364 80008764 030E7821 */  addu       $t7, $t8, $t6
    /* 9368 80008768 ADF90000 */  sw         $t9, 0x0($t7)
    /* 936C 8000876C 8E8E0000 */  lw         $t6, 0x0($s4)
    /* 9370 80008770 00A62821 */  addu       $a1, $a1, $a2
    /* 9374 80008774 0005C880 */  sll        $t9, $a1, 2
    /* 9378 80008778 33C3FFFF */  andi       $v1, $fp, 0xFFFF
    /* 937C 8000877C 0071C025 */  or         $t8, $v1, $s1
    /* 9380 80008780 01D97821 */  addu       $t7, $t6, $t9
    /* 9384 80008784 ADF80000 */  sw         $t8, 0x0($t7)
    /* 9388 80008788 8E990000 */  lw         $t9, 0x0($s4)
    /* 938C 8000878C 00862021 */  addu       $a0, $a0, $a2
    /* 9390 80008790 0004C080 */  sll        $t8, $a0, 2
    /* 9394 80008794 00707025 */  or         $t6, $v1, $s0
    /* 9398 80008798 03387821 */  addu       $t7, $t9, $t8
    /* 939C 8000879C ADEE0000 */  sw         $t6, 0x0($t7)
    /* 93A0 800087A0 8E980000 */  lw         $t8, 0x0($s4)
    /* 93A4 800087A4 00A62821 */  addu       $a1, $a1, $a2
    /* 93A8 800087A8 00057080 */  sll        $t6, $a1, 2
    /* 93AC 800087AC 0052C825 */  or         $t9, $v0, $s2
    /* 93B0 800087B0 25290001 */  addiu      $t1, $t1, 0x1
    /* 93B4 800087B4 030E7821 */  addu       $t7, $t8, $t6
    /* 93B8 800087B8 ADF90000 */  sw         $t9, 0x0($t7)
    /* 93BC 800087BC 258C0004 */  addiu      $t4, $t4, 0x4
    /* 93C0 800087C0 25AD0004 */  addiu      $t5, $t5, 0x4
    /* 93C4 800087C4 1549FFB5 */  bne        $t2, $t1, .L8000869C
    /* 93C8 800087C8 27FF0004 */   addiu     $ra, $ra, 0x4
    /* 93CC 800087CC 00004825 */  or         $t1, $zero, $zero
  .L800087D0:
    /* 93D0 800087D0 8FAE0138 */  lw         $t6, 0x138($sp)
    /* 93D4 800087D4 8FA20164 */  lw         $v0, 0x164($sp)
    /* 93D8 800087D8 8FA80168 */  lw         $t0, 0x168($sp)
    /* 93DC 800087DC 8FA4016C */  lw         $a0, 0x16C($sp)
    /* 93E0 800087E0 8FA50170 */  lw         $a1, 0x170($sp)
    /* 93E4 800087E4 000EC8C0 */  sll        $t9, $t6, 3
    /* 93E8 800087E8 2407FFFE */  addiu      $a3, $zero, -0x2
    /* 93EC 800087EC AD190000 */  sw         $t9, 0x0($t0)
    /* 93F0 800087F0 AC870000 */  sw         $a3, 0x0($a0)
    /* 93F4 800087F4 ACA70000 */  sw         $a3, 0x0($a1)
    /* 93F8 800087F8 844C0000 */  lh         $t4, 0x0($v0)
    /* 93FC 800087FC 844B0004 */  lh         $t3, 0x4($v0)
    /* 9400 80008800 8D030000 */  lw         $v1, 0x0($t0)
    /* 9404 80008804 3C14800A */  lui        $s4, %hi(D_800A7C98)
    /* 9408 80008808 318FFFFF */  andi       $t7, $t4, 0xFFFF
    /* 940C 8000880C 000BC400 */  sll        $t8, $t3, 16
    /* 9410 80008810 26947C98 */  addiu      $s4, $s4, %lo(D_800A7C98)
    /* 9414 80008814 030F3025 */  or         $a2, $t8, $t7
    /* 9418 80008818 1860000D */  blez       $v1, .L80008850
    /* 941C 8000881C 01E06025 */   or        $t4, $t7, $zero
    /* 9420 80008820 8E820000 */  lw         $v0, 0x0($s4)
    /* 9424 80008824 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 9428 80008828 10CE0009 */  beq        $a2, $t6, .L80008850
    /* 942C 8000882C 00000000 */   nop
    /* 9430 80008830 25290001 */  addiu      $t1, $t1, 0x1
  .L80008834:
    /* 9434 80008834 0123082A */  slt        $at, $t1, $v1
    /* 9438 80008838 10200005 */  beqz       $at, .L80008850
    /* 943C 8000883C 0009C880 */   sll       $t9, $t1, 2
    /* 9440 80008840 00597821 */  addu       $t7, $v0, $t9
    /* 9444 80008844 8DF80000 */  lw         $t8, 0x0($t7)
    /* 9448 80008848 54D8FFFA */  bnel       $a2, $t8, .L80008834
    /* 944C 8000884C 25290001 */   addiu     $t1, $t1, 0x1
  .L80008850:
    /* 9450 80008850 1523002B */  bne        $t1, $v1, .L80008900
    /* 9454 80008854 252EFFFF */   addiu     $t6, $t1, -0x1
    /* 9458 80008858 256EFFFF */  addiu      $t6, $t3, -0x1
    /* 945C 8000885C 256F0001 */  addiu      $t7, $t3, 0x1
    /* 9460 80008860 000ECC00 */  sll        $t9, $t6, 16
    /* 9464 80008864 000FC400 */  sll        $t8, $t7, 16
    /* 9468 80008868 032C3025 */  or         $a2, $t9, $t4
    /* 946C 8000886C 030C5025 */  or         $t2, $t8, $t4
    /* 9470 80008870 18600021 */  blez       $v1, .L800088F8
    /* 9474 80008874 00004825 */   or        $t1, $zero, $zero
    /* 9478 80008878 8C8E0000 */  lw         $t6, 0x0($a0)
    /* 947C 8000887C 14EE001E */  bne        $a3, $t6, .L800088F8
    /* 9480 80008880 00000000 */   nop
    /* 9484 80008884 8CB90000 */  lw         $t9, 0x0($a1)
    /* 9488 80008888 00006080 */  sll        $t4, $zero, 2
    /* 948C 8000888C 14F9001A */  bne        $a3, $t9, .L800088F8
    /* 9490 80008890 00000000 */   nop
    /* 9494 80008894 8E8F0000 */  lw         $t7, 0x0($s4)
  .L80008898:
    /* 9498 80008898 252E0001 */  addiu      $t6, $t1, 0x1
    /* 949C 8000889C 01ECC021 */  addu       $t8, $t7, $t4
    /* 94A0 800088A0 8F020000 */  lw         $v0, 0x0($t8)
    /* 94A4 800088A4 14C20005 */  bne        $a2, $v0, .L800088BC
    /* 94A8 800088A8 00000000 */   nop
    /* 94AC 800088AC AC890000 */  sw         $t1, 0x0($a0)
    /* 94B0 800088B0 ACAE0000 */  sw         $t6, 0x0($a1)
    /* 94B4 800088B4 10000006 */  b          .L800088D0
    /* 94B8 800088B8 8D030000 */   lw        $v1, 0x0($t0)
  .L800088BC:
    /* 94BC 800088BC 15420004 */  bne        $t2, $v0, .L800088D0
    /* 94C0 800088C0 2539FFFF */   addiu     $t9, $t1, -0x1
    /* 94C4 800088C4 AC990000 */  sw         $t9, 0x0($a0)
    /* 94C8 800088C8 ACA90000 */  sw         $t1, 0x0($a1)
    /* 94CC 800088CC 8D030000 */  lw         $v1, 0x0($t0)
  .L800088D0:
    /* 94D0 800088D0 25290001 */  addiu      $t1, $t1, 0x1
    /* 94D4 800088D4 0123082A */  slt        $at, $t1, $v1
    /* 94D8 800088D8 10200007 */  beqz       $at, .L800088F8
    /* 94DC 800088DC 258C0004 */   addiu     $t4, $t4, 0x4
    /* 94E0 800088E0 8C8F0000 */  lw         $t7, 0x0($a0)
    /* 94E4 800088E4 14EF0004 */  bne        $a3, $t7, .L800088F8
    /* 94E8 800088E8 00000000 */   nop
    /* 94EC 800088EC 8CB80000 */  lw         $t8, 0x0($a1)
    /* 94F0 800088F0 50F8FFE9 */  beql       $a3, $t8, .L80008898
    /* 94F4 800088F4 8E8F0000 */   lw        $t7, 0x0($s4)
  .L800088F8:
    /* 94F8 800088F8 10000006 */  b          .L80008914
    /* 94FC 800088FC 8C820000 */   lw        $v0, 0x0($a0)
  .L80008900:
    /* 9500 80008900 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 9504 80008904 25390001 */  addiu      $t9, $t1, 0x1
    /* 9508 80008908 ACB90000 */  sw         $t9, 0x0($a1)
    /* 950C 8000890C 8C820000 */  lw         $v0, 0x0($a0)
    /* 9510 80008910 8D030000 */  lw         $v1, 0x0($t0)
  .L80008914:
    /* 9514 80008914 04410003 */  bgez       $v0, .L80008924
    /* 9518 80008918 00437821 */   addu      $t7, $v0, $v1
    /* 951C 8000891C AC8F0000 */  sw         $t7, 0x0($a0)
    /* 9520 80008920 8D030000 */  lw         $v1, 0x0($t0)
  .L80008924:
    /* 9524 80008924 8CA20000 */  lw         $v0, 0x0($a1)
    /* 9528 80008928 0043082A */  slt        $at, $v0, $v1
    /* 952C 8000892C 14200002 */  bnez       $at, .L80008938
    /* 9530 80008930 0043C023 */   subu      $t8, $v0, $v1
    /* 9534 80008934 ACB80000 */  sw         $t8, 0x0($a1)
  .L80008938:
    /* 9538 80008938 8E820000 */  lw         $v0, 0x0($s4)
  .L8000893C:
    /* 953C 8000893C 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 9540 80008940 8FB00018 */  lw         $s0, 0x18($sp)
    /* 9544 80008944 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 9548 80008948 8FB20020 */  lw         $s2, 0x20($sp)
    /* 954C 8000894C 8FB30024 */  lw         $s3, 0x24($sp)
    /* 9550 80008950 8FB40028 */  lw         $s4, 0x28($sp)
    /* 9554 80008954 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 9558 80008958 8FB60030 */  lw         $s6, 0x30($sp)
    /* 955C 8000895C 8FB70034 */  lw         $s7, 0x34($sp)
    /* 9560 80008960 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 9564 80008964 03E00008 */  jr         $ra
    /* 9568 80008968 27BD0160 */   addiu     $sp, $sp, 0x160
endlabel voxMakeCircle

/* Walks round that circle both ways until a cell sees the target; returns the direction. */
glabel voxCircleSearch
    /* 956C 8000896C 27BDFF78 */  addiu      $sp, $sp, -0x88
    /* 9570 80008970 AFBE0040 */  sw         $fp, 0x40($sp)
    /* 9574 80008974 AFB60038 */  sw         $s6, 0x38($sp)
    /* 9578 80008978 AFB10024 */  sw         $s1, 0x24($sp)
    /* 957C 8000897C 00A08825 */  or         $s1, $a1, $zero
    /* 9580 80008980 0080B025 */  or         $s6, $a0, $zero
    /* 9584 80008984 00C0F025 */  or         $fp, $a2, $zero
    /* 9588 80008988 AFBF0044 */  sw         $ra, 0x44($sp)
    /* 958C 8000898C AFB7003C */  sw         $s7, 0x3C($sp)
    /* 9590 80008990 AFB50034 */  sw         $s5, 0x34($sp)
    /* 9594 80008994 AFB40030 */  sw         $s4, 0x30($sp)
    /* 9598 80008998 AFB3002C */  sw         $s3, 0x2C($sp)
    /* 959C 8000899C AFB20028 */  sw         $s2, 0x28($sp)
    /* 95A0 800089A0 AFB00020 */  sw         $s0, 0x20($sp)
    /* 95A4 800089A4 27AE007C */  addiu      $t6, $sp, 0x7C
    /* 95A8 800089A8 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 95AC 800089AC 02C02025 */  or         $a0, $s6, $zero
    /* 95B0 800089B0 02202825 */  or         $a1, $s1, $zero
    /* 95B4 800089B4 27A6006C */  addiu      $a2, $sp, 0x6C
    /* 95B8 800089B8 0C002149 */  jal        voxMakeCircle
    /* 95BC 800089BC 27A70080 */   addiu     $a3, $sp, 0x80
    /* 95C0 800089C0 14400003 */  bnez       $v0, .L800089D0
    /* 95C4 800089C4 0040B825 */   or        $s7, $v0, $zero
    /* 95C8 800089C8 1000007A */  b          .L80008BB4
    /* 95CC 800089CC 00001025 */   or        $v0, $zero, $zero
  .L800089D0:
    /* 95D0 800089D0 8FAF006C */  lw         $t7, 0x6C($sp)
    /* 95D4 800089D4 8FB9007C */  lw         $t9, 0x7C($sp)
    /* 95D8 800089D8 000FC043 */  sra        $t8, $t7, 1
    /* 95DC 800089DC 03191021 */  addu       $v0, $t8, $t9
    /* 95E0 800089E0 004F082A */  slt        $at, $v0, $t7
    /* 95E4 800089E4 14200003 */  bnez       $at, .L800089F4
    /* 95E8 800089E8 AFA20078 */   sw        $v0, 0x78($sp)
    /* 95EC 800089EC 004F4023 */  subu       $t0, $v0, $t7
    /* 95F0 800089F0 AFA80078 */  sw         $t0, 0x78($sp)
  .L800089F4:
    /* 95F4 800089F4 8A210000 */  lwl        $at, 0x0($s1)
    /* 95F8 800089F8 9A210003 */  lwr        $at, 0x3($s1)
    /* 95FC 800089FC 00008025 */  or         $s0, $zero, $zero
    /* 9600 80008A00 0000A825 */  or         $s5, $zero, $zero
    /* 9604 80008A04 ABC10000 */  swl        $at, 0x0($fp)
    /* 9608 80008A08 BBC10003 */  swr        $at, 0x3($fp)
    /* 960C 80008A0C 96210004 */  lhu        $at, 0x4($s1)
    /* 9610 80008A10 00009025 */  or         $s2, $zero, $zero
    /* 9614 80008A14 00009825 */  or         $s3, $zero, $zero
    /* 9618 80008A18 A7C10004 */  sh         $at, 0x4($fp)
    /* 961C 80008A1C 862C0002 */  lh         $t4, 0x2($s1)
    /* 9620 80008A20 27B1005C */  addiu      $s1, $sp, 0x5C
    /* 9624 80008A24 27B40054 */  addiu      $s4, $sp, 0x54
    /* 9628 80008A28 A7AC005E */  sh         $t4, 0x5E($sp)
    /* 962C 80008A2C 8FAD007C */  lw         $t5, 0x7C($sp)
  .L80008A30:
    /* 9630 80008A30 02202025 */  or         $a0, $s1, $zero
    /* 9634 80008A34 02C02825 */  or         $a1, $s6, $zero
    /* 9638 80008A38 000D7080 */  sll        $t6, $t5, 2
    /* 963C 80008A3C 02EE1021 */  addu       $v0, $s7, $t6
    /* 9640 80008A40 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 9644 80008A44 02803025 */  or         $a2, $s4, $zero
    /* 9648 80008A48 00003825 */  or         $a3, $zero, $zero
    /* 964C 80008A4C A7AF005C */  sh         $t7, 0x5C($sp)
    /* 9650 80008A50 8C480000 */  lw         $t0, 0x0($v0)
    /* 9654 80008A54 00085403 */  sra        $t2, $t0, 16
    /* 9658 80008A58 1640000D */  bnez       $s2, .L80008A90
    /* 965C 80008A5C A7AA0060 */   sh        $t2, 0x60($sp)
    /* 9660 80008A60 0C002012 */  jal        voxLineOfSight
    /* 9664 80008A64 AFA00010 */   sw        $zero, 0x10($sp)
    /* 9668 80008A68 5040000A */  beql       $v0, $zero, .L80008A94
    /* 966C 80008A6C 8FAC007C */   lw        $t4, 0x7C($sp)
    /* 9670 80008A70 8E210000 */  lw         $at, 0x0($s1)
    /* 9674 80008A74 2415FFFF */  addiu      $s5, $zero, -0x1
    /* 9678 80008A78 24100001 */  addiu      $s0, $zero, 0x1
    /* 967C 80008A7C ABC10000 */  swl        $at, 0x0($fp)
    /* 9680 80008A80 BBC10003 */  swr        $at, 0x3($fp)
    /* 9684 80008A84 96210004 */  lhu        $at, 0x4($s1)
    /* 9688 80008A88 1000001A */  b          .L80008AF4
    /* 968C 80008A8C A7C10004 */   sh        $at, 0x4($fp)
  .L80008A90:
    /* 9690 80008A90 8FAC007C */  lw         $t4, 0x7C($sp)
  .L80008A94:
    /* 9694 80008A94 8FAD0078 */  lw         $t5, 0x78($sp)
    /* 9698 80008A98 8FB9006C */  lw         $t9, 0x6C($sp)
    /* 969C 80008A9C 258E0001 */  addiu      $t6, $t4, 0x1
    /* 96A0 80008AA0 158D0003 */  bne        $t4, $t5, .L80008AB0
    /* 96A4 80008AA4 AFAE007C */   sw        $t6, 0x7C($sp)
    /* 96A8 80008AA8 10000006 */  b          .L80008AC4
    /* 96AC 80008AAC 24100001 */   addiu     $s0, $zero, 0x1
  .L80008AB0:
    /* 96B0 80008AB0 8FB8007C */  lw         $t8, 0x7C($sp)
    /* 96B4 80008AB4 0319082A */  slt        $at, $t8, $t9
    /* 96B8 80008AB8 54200003 */  bnel       $at, $zero, .L80008AC8
    /* 96BC 80008ABC 87AF0054 */   lh        $t7, 0x54($sp)
    /* 96C0 80008AC0 AFA0007C */  sw         $zero, 0x7C($sp)
  .L80008AC4:
    /* 96C4 80008AC4 87AF0054 */  lh         $t7, 0x54($sp)
  .L80008AC8:
    /* 96C8 80008AC8 87A8005C */  lh         $t0, 0x5C($sp)
    /* 96CC 80008ACC 87AA0056 */  lh         $t2, 0x56($sp)
    /* 96D0 80008AD0 87A9005E */  lh         $t1, 0x5E($sp)
    /* 96D4 80008AD4 15E80007 */  bne        $t7, $t0, .L80008AF4
    /* 96D8 80008AD8 00000000 */   nop
    /* 96DC 80008ADC 15490005 */  bne        $t2, $t1, .L80008AF4
    /* 96E0 80008AE0 87AB0058 */   lh        $t3, 0x58($sp)
    /* 96E4 80008AE4 87AD0060 */  lh         $t5, 0x60($sp)
    /* 96E8 80008AE8 156D0002 */  bne        $t3, $t5, .L80008AF4
    /* 96EC 80008AEC 00000000 */   nop
    /* 96F0 80008AF0 24120001 */  addiu      $s2, $zero, 0x1
  .L80008AF4:
    /* 96F4 80008AF4 1600002C */  bnez       $s0, .L80008BA8
    /* 96F8 80008AF8 8FAC0080 */   lw        $t4, 0x80($sp)
    /* 96FC 80008AFC 000C7080 */  sll        $t6, $t4, 2
    /* 9700 80008B00 02EE1021 */  addu       $v0, $s7, $t6
    /* 9704 80008B04 8C4F0000 */  lw         $t7, 0x0($v0)
    /* 9708 80008B08 02202025 */  or         $a0, $s1, $zero
    /* 970C 80008B0C 02C02825 */  or         $a1, $s6, $zero
    /* 9710 80008B10 A7AF005C */  sh         $t7, 0x5C($sp)
    /* 9714 80008B14 8C480000 */  lw         $t0, 0x0($v0)
    /* 9718 80008B18 02803025 */  or         $a2, $s4, $zero
    /* 971C 80008B1C 00003825 */  or         $a3, $zero, $zero
    /* 9720 80008B20 00085403 */  sra        $t2, $t0, 16
    /* 9724 80008B24 1660000D */  bnez       $s3, .L80008B5C
    /* 9728 80008B28 A7AA0060 */   sh        $t2, 0x60($sp)
    /* 972C 80008B2C 0C002012 */  jal        voxLineOfSight
    /* 9730 80008B30 AFA00010 */   sw        $zero, 0x10($sp)
    /* 9734 80008B34 5040000A */  beql       $v0, $zero, .L80008B60
    /* 9738 80008B38 8FAD0080 */   lw        $t5, 0x80($sp)
    /* 973C 80008B3C 8E210000 */  lw         $at, 0x0($s1)
    /* 9740 80008B40 24100001 */  addiu      $s0, $zero, 0x1
    /* 9744 80008B44 24150001 */  addiu      $s5, $zero, 0x1
    /* 9748 80008B48 ABC10000 */  swl        $at, 0x0($fp)
    /* 974C 80008B4C BBC10003 */  swr        $at, 0x3($fp)
    /* 9750 80008B50 96210004 */  lhu        $at, 0x4($s1)
    /* 9754 80008B54 10000014 */  b          .L80008BA8
    /* 9758 80008B58 A7C10004 */   sh        $at, 0x4($fp)
  .L80008B5C:
    /* 975C 80008B5C 8FAD0080 */  lw         $t5, 0x80($sp)
  .L80008B60:
    /* 9760 80008B60 8FAE006C */  lw         $t6, 0x6C($sp)
    /* 9764 80008B64 25ACFFFF */  addiu      $t4, $t5, -0x1
    /* 9768 80008B68 05810003 */  bgez       $t4, .L80008B78
    /* 976C 80008B6C AFAC0080 */   sw        $t4, 0x80($sp)
    /* 9770 80008B70 25D8FFFF */  addiu      $t8, $t6, -0x1
    /* 9774 80008B74 AFB80080 */  sw         $t8, 0x80($sp)
  .L80008B78:
    /* 9778 80008B78 87B90054 */  lh         $t9, 0x54($sp)
    /* 977C 80008B7C 87AF005C */  lh         $t7, 0x5C($sp)
    /* 9780 80008B80 87A80056 */  lh         $t0, 0x56($sp)
    /* 9784 80008B84 87AA005E */  lh         $t2, 0x5E($sp)
    /* 9788 80008B88 172F0007 */  bne        $t9, $t7, .L80008BA8
    /* 978C 80008B8C 00000000 */   nop
    /* 9790 80008B90 150A0005 */  bne        $t0, $t2, .L80008BA8
    /* 9794 80008B94 87A90058 */   lh        $t1, 0x58($sp)
    /* 9798 80008B98 87AB0060 */  lh         $t3, 0x60($sp)
    /* 979C 80008B9C 152B0002 */  bne        $t1, $t3, .L80008BA8
    /* 97A0 80008BA0 00000000 */   nop
    /* 97A4 80008BA4 24130001 */  addiu      $s3, $zero, 0x1
  .L80008BA8:
    /* 97A8 80008BA8 5200FFA1 */  beql       $s0, $zero, .L80008A30
    /* 97AC 80008BAC 8FAD007C */   lw        $t5, 0x7C($sp)
    /* 97B0 80008BB0 02A01025 */  or         $v0, $s5, $zero
  .L80008BB4:
    /* 97B4 80008BB4 8FBF0044 */  lw         $ra, 0x44($sp)
    /* 97B8 80008BB8 8FB00020 */  lw         $s0, 0x20($sp)
    /* 97BC 80008BBC 8FB10024 */  lw         $s1, 0x24($sp)
    /* 97C0 80008BC0 8FB20028 */  lw         $s2, 0x28($sp)
    /* 97C4 80008BC4 8FB3002C */  lw         $s3, 0x2C($sp)
    /* 97C8 80008BC8 8FB40030 */  lw         $s4, 0x30($sp)
    /* 97CC 80008BCC 8FB50034 */  lw         $s5, 0x34($sp)
    /* 97D0 80008BD0 8FB60038 */  lw         $s6, 0x38($sp)
    /* 97D4 80008BD4 8FB7003C */  lw         $s7, 0x3C($sp)
    /* 97D8 80008BD8 8FBE0040 */  lw         $fp, 0x40($sp)
    /* 97DC 80008BDC 03E00008 */  jr         $ra
    /* 97E0 80008BE0 27BD0088 */   addiu     $sp, $sp, 0x88
endlabel voxCircleSearch

/* Samples a curve and tests every piece with voxLineOfSight. */
glabel voxCurveBlocked
    /* 97E4 80008BE4 27BDFE80 */  addiu      $sp, $sp, -0x180
    /* 97E8 80008BE8 AFBE0048 */  sw         $fp, 0x48($sp)
    /* 97EC 80008BEC AFB70044 */  sw         $s7, 0x44($sp)
    /* 97F0 80008BF0 00A0B825 */  or         $s7, $a1, $zero
    /* 97F4 80008BF4 0080F025 */  or         $fp, $a0, $zero
    /* 97F8 80008BF8 AFBF004C */  sw         $ra, 0x4C($sp)
    /* 97FC 80008BFC AFB60040 */  sw         $s6, 0x40($sp)
    /* 9800 80008C00 AFB5003C */  sw         $s5, 0x3C($sp)
    /* 9804 80008C04 AFB40038 */  sw         $s4, 0x38($sp)
    /* 9808 80008C08 AFB30034 */  sw         $s3, 0x34($sp)
    /* 980C 80008C0C AFB20030 */  sw         $s2, 0x30($sp)
    /* 9810 80008C10 AFB1002C */  sw         $s1, 0x2C($sp)
    /* 9814 80008C14 AFB00028 */  sw         $s0, 0x28($sp)
    /* 9818 80008C18 8FC20094 */  lw         $v0, 0x94($fp)
    /* 981C 80008C1C 3C0E8000 */  lui        $t6, %hi(curveEvalHermite)
    /* 9820 80008C20 25CE4C5C */  addiu      $t6, $t6, %lo(curveEvalHermite)
    /* 9824 80008C24 11C20005 */  beq        $t6, $v0, .L80008C3C
    /* 9828 80008C28 24080001 */   addiu     $t0, $zero, 0x1
    /* 982C 80008C2C 3C0F8000 */  lui        $t7, %hi(curveEvalBezier)
    /* 9830 80008C30 25EF4D70 */  addiu      $t7, $t7, %lo(curveEvalBezier)
    /* 9834 80008C34 55E20003 */  bnel       $t7, $v0, .L80008C44
    /* 9838 80008C38 8FD80090 */   lw        $t8, 0x90($fp)
  .L80008C3C:
    /* 983C 80008C3C 24080004 */  addiu      $t0, $zero, 0x4
    /* 9840 80008C40 8FD80090 */  lw         $t8, 0x90($fp)
  .L80008C44:
    /* 9844 80008C44 27B60068 */  addiu      $s6, $sp, 0x68
    /* 9848 80008C48 27B50070 */  addiu      $s5, $sp, 0x70
    /* 984C 80008C4C 2719FFFC */  addiu      $t9, $t8, -0x4
    /* 9850 80008C50 07200042 */  bltz       $t9, .L80008D5C
    /* 9854 80008C54 27B4005C */   addiu     $s4, $sp, 0x5C
    /* 9858 80008C58 AFA0017C */  sw         $zero, 0x17C($sp)
    /* 985C 80008C5C AFA80174 */  sw         $t0, 0x174($sp)
    /* 9860 80008C60 8FC90084 */  lw         $t1, 0x84($fp)
  .L80008C64:
    /* 9864 80008C64 8FCA0088 */  lw         $t2, 0x88($fp)
    /* 9868 80008C68 8FCB008C */  lw         $t3, 0x8C($fp)
    /* 986C 80008C6C 8FA3017C */  lw         $v1, 0x17C($sp)
    /* 9870 80008C70 27AC00CC */  addiu      $t4, $sp, 0xCC
    /* 9874 80008C74 27AD0078 */  addiu      $t5, $sp, 0x78
    /* 9878 80008C78 AFAD0014 */  sw         $t5, 0x14($sp)
    /* 987C 80008C7C AFAC0010 */  sw         $t4, 0x10($sp)
    /* 9880 80008C80 AFB70018 */  sw         $s7, 0x18($sp)
    /* 9884 80008C84 8FCE0098 */  lw         $t6, 0x98($fp)
    /* 9888 80008C88 00031080 */  sll        $v0, $v1, 2
    /* 988C 80008C8C 27A70120 */  addiu      $a3, $sp, 0x120
    /* 9890 80008C90 00009825 */  or         $s3, $zero, $zero
    /* 9894 80008C94 01222021 */  addu       $a0, $t1, $v0
    /* 9898 80008C98 01422821 */  addu       $a1, $t2, $v0
    /* 989C 80008C9C 01623021 */  addu       $a2, $t3, $v0
    /* 98A0 80008CA0 0C001663 */  jal        curveSample3
    /* 98A4 80008CA4 AFAE001C */   sw        $t6, 0x1C($sp)
    /* 98A8 80008CA8 1AE00023 */  blez       $s7, .L80008D38
    /* 98AC 80008CAC 27B00120 */   addiu     $s0, $sp, 0x120
    /* 98B0 80008CB0 27B100CC */  addiu      $s1, $sp, 0xCC
    /* 98B4 80008CB4 27B20078 */  addiu      $s2, $sp, 0x78
  .L80008CB8:
    /* 98B8 80008CB8 C6040000 */  lwc1       $f4, 0x0($s0)
    /* 98BC 80008CBC 02802025 */  or         $a0, $s4, $zero
    /* 98C0 80008CC0 02A02825 */  or         $a1, $s5, $zero
    /* 98C4 80008CC4 E7A4005C */  swc1       $f4, 0x5C($sp)
    /* 98C8 80008CC8 C6260000 */  lwc1       $f6, 0x0($s1)
    /* 98CC 80008CCC E7A60060 */  swc1       $f6, 0x60($sp)
    /* 98D0 80008CD0 C6480000 */  lwc1       $f8, 0x0($s2)
    /* 98D4 80008CD4 0C001FB8 */  jal        voxWorldToCell
    /* 98D8 80008CD8 E7A80064 */   swc1      $f8, 0x64($sp)
    /* 98DC 80008CDC C60A0004 */  lwc1       $f10, 0x4($s0)
    /* 98E0 80008CE0 02802025 */  or         $a0, $s4, $zero
    /* 98E4 80008CE4 02C02825 */  or         $a1, $s6, $zero
    /* 98E8 80008CE8 E7AA005C */  swc1       $f10, 0x5C($sp)
    /* 98EC 80008CEC C6300004 */  lwc1       $f16, 0x4($s1)
    /* 98F0 80008CF0 E7B00060 */  swc1       $f16, 0x60($sp)
    /* 98F4 80008CF4 C6520004 */  lwc1       $f18, 0x4($s2)
    /* 98F8 80008CF8 0C001FB8 */  jal        voxWorldToCell
    /* 98FC 80008CFC E7B20064 */   swc1      $f18, 0x64($sp)
    /* 9900 80008D00 02A02025 */  or         $a0, $s5, $zero
    /* 9904 80008D04 02C02825 */  or         $a1, $s6, $zero
    /* 9908 80008D08 00003025 */  or         $a2, $zero, $zero
    /* 990C 80008D0C 00003825 */  or         $a3, $zero, $zero
    /* 9910 80008D10 0C002012 */  jal        voxLineOfSight
    /* 9914 80008D14 AFA00010 */   sw        $zero, 0x10($sp)
    /* 9918 80008D18 14400003 */  bnez       $v0, .L80008D28
    /* 991C 80008D1C 26730001 */   addiu     $s3, $s3, 0x1
    /* 9920 80008D20 1000000F */  b          .L80008D60
    /* 9924 80008D24 24020001 */   addiu     $v0, $zero, 0x1
  .L80008D28:
    /* 9928 80008D28 26100004 */  addiu      $s0, $s0, 0x4
    /* 992C 80008D2C 26310004 */  addiu      $s1, $s1, 0x4
    /* 9930 80008D30 1677FFE1 */  bne        $s3, $s7, .L80008CB8
    /* 9934 80008D34 26520004 */   addiu     $s2, $s2, 0x4
  .L80008D38:
    /* 9938 80008D38 8FA2017C */  lw         $v0, 0x17C($sp)
    /* 993C 80008D3C 8FAF0174 */  lw         $t7, 0x174($sp)
    /* 9940 80008D40 004F1021 */  addu       $v0, $v0, $t7
    /* 9944 80008D44 AFA2017C */  sw         $v0, 0x17C($sp)
    /* 9948 80008D48 8FD80090 */  lw         $t8, 0x90($fp)
    /* 994C 80008D4C 2719FFFC */  addiu      $t9, $t8, -0x4
    /* 9950 80008D50 0322082A */  slt        $at, $t9, $v0
    /* 9954 80008D54 5020FFC3 */  beql       $at, $zero, .L80008C64
    /* 9958 80008D58 8FC90084 */   lw        $t1, 0x84($fp)
  .L80008D5C:
    /* 995C 80008D5C 00001025 */  or         $v0, $zero, $zero
  .L80008D60:
    /* 9960 80008D60 8FBF004C */  lw         $ra, 0x4C($sp)
    /* 9964 80008D64 8FB00028 */  lw         $s0, 0x28($sp)
    /* 9968 80008D68 8FB1002C */  lw         $s1, 0x2C($sp)
    /* 996C 80008D6C 8FB20030 */  lw         $s2, 0x30($sp)
    /* 9970 80008D70 8FB30034 */  lw         $s3, 0x34($sp)
    /* 9974 80008D74 8FB40038 */  lw         $s4, 0x38($sp)
    /* 9978 80008D78 8FB5003C */  lw         $s5, 0x3C($sp)
    /* 997C 80008D7C 8FB60040 */  lw         $s6, 0x40($sp)
    /* 9980 80008D80 8FB70044 */  lw         $s7, 0x44($sp)
    /* 9984 80008D84 8FBE0048 */  lw         $fp, 0x48($sp)
    /* 9988 80008D88 03E00008 */  jr         $ra
    /* 998C 80008D8C 27BD0180 */   addiu     $sp, $sp, 0x180
endlabel voxCurveBlocked

/* sets the object whose own vox map is used (D_800A7D08), none when its definition has -1 */
glabel voxSetObject
    /* 9990 80008D90 3C02800A */  lui        $v0, %hi(D_800A7D08)
    /* 9994 80008D94 24427D08 */  addiu      $v0, $v0, %lo(D_800A7D08)
    /* 9998 80008D98 10800007 */  beqz       $a0, .L80008DB8
    /* 999C 80008D9C AC440000 */   sw        $a0, 0x0($v0)
    /* 99A0 80008DA0 8C8E0050 */  lw         $t6, 0x50($a0)
    /* 99A4 80008DA4 2401FFFF */  addiu      $at, $zero, -0x1
    /* 99A8 80008DA8 81CF007E */  lb         $t7, 0x7E($t6)
    /* 99AC 80008DAC 15E10002 */  bne        $t7, $at, .L80008DB8
    /* 99B0 80008DB0 00000000 */   nop
    /* 99B4 80008DB4 AC400000 */  sw         $zero, 0x0($v0)
  .L80008DB8:
    /* 99B8 80008DB8 03E00008 */  jr         $ra
    /* 99BC 80008DBC 00000000 */   nop
endlabel voxSetObject

/* Allocates the node list, priority queue and way points of a path search. */
glabel voxPathAlloc
    /* 99C0 80008DC0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 99C4 80008DC4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 99C8 80008DC8 00803825 */  or         $a3, $a0, $zero
    /* 99CC 80008DCC 24040E88 */  addiu      $a0, $zero, 0xE88
    /* 99D0 80008DD0 24050010 */  addiu      $a1, $zero, 0x10
    /* 99D4 80008DD4 00003025 */  or         $a2, $zero, $zero
    /* 99D8 80008DD8 0C005AAA */  jal        mmAlloc
    /* 99DC 80008DDC AFA70018 */   sw        $a3, 0x18($sp)
    /* 99E0 80008DE0 8FA70018 */  lw         $a3, 0x18($sp)
    /* 99E4 80008DE4 24430AF0 */  addiu      $v1, $v0, 0xAF0
    /* 99E8 80008DE8 246E0320 */  addiu      $t6, $v1, 0x320
    /* 99EC 80008DEC ACE20000 */  sw         $v0, 0x0($a3)
    /* 99F0 80008DF0 ACE30004 */  sw         $v1, 0x4($a3)
    /* 99F4 80008DF4 ACEE0008 */  sw         $t6, 0x8($a3)
    /* 99F8 80008DF8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 99FC 80008DFC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 9A00 80008E00 03E00008 */  jr         $ra
    /* 9A04 80008E04 00000000 */   nop
endlabel voxPathAlloc

/* frees the memory of a vox path search */
glabel voxPathFree
    /* 9A08 80008E08 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 9A0C 80008E0C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 9A10 80008E10 00803025 */  or         $a2, $a0, $zero
    /* 9A14 80008E14 8CC50000 */  lw         $a1, 0x0($a2)
    /* 9A18 80008E18 10A00005 */  beqz       $a1, .L80008E30
    /* 9A1C 80008E1C 00A02025 */   or        $a0, $a1, $zero
    /* 9A20 80008E20 0C005CBA */  jal        mmFree
    /* 9A24 80008E24 AFA60018 */   sw        $a2, 0x18($sp)
    /* 9A28 80008E28 8FA60018 */  lw         $a2, 0x18($sp)
    /* 9A2C 80008E2C ACC00000 */  sw         $zero, 0x0($a2)
  .L80008E30:
    /* 9A30 80008E30 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 9A34 80008E34 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 9A38 80008E38 03E00008 */  jr         $ra
    /* 9A3C 80008E3C 00000000 */   nop
endlabel voxPathFree

/* Starts an A* search between two positions; returns 1 if the straight line is free. */
glabel voxPathStart
    /* 9A40 80008E40 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 9A44 80008E44 AFB00018 */  sw         $s0, 0x18($sp)
    /* 9A48 80008E48 00808025 */  or         $s0, $a0, $zero
    /* 9A4C 80008E4C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 9A50 80008E50 AFA5003C */  sw         $a1, 0x3C($sp)
    /* 9A54 80008E54 AFA60040 */  sw         $a2, 0x40($sp)
    /* 9A58 80008E58 0C002994 */  jal        voxPathClear
    /* 9A5C 80008E5C 02002025 */   or        $a0, $s0, $zero
    /* 9A60 80008E60 26050012 */  addiu      $a1, $s0, 0x12
    /* 9A64 80008E64 AFA50028 */  sw         $a1, 0x28($sp)
    /* 9A68 80008E68 0C001FB8 */  jal        voxWorldToCell
    /* 9A6C 80008E6C 8FA4003C */   lw        $a0, 0x3C($sp)
    /* 9A70 80008E70 2605000C */  addiu      $a1, $s0, 0xC
    /* 9A74 80008E74 AFA50024 */  sw         $a1, 0x24($sp)
    /* 9A78 80008E78 0C001FB8 */  jal        voxWorldToCell
    /* 9A7C 80008E7C 8FA40040 */   lw        $a0, 0x40($sp)
    /* 9A80 80008E80 860E0012 */  lh         $t6, 0x12($s0)
    /* 9A84 80008E84 86180016 */  lh         $t8, 0x16($s0)
    /* 9A88 80008E88 8608000C */  lh         $t0, 0xC($s0)
    /* 9A8C 80008E8C 860A0010 */  lh         $t2, 0x10($s0)
    /* 9A90 80008E90 8FA50024 */  lw         $a1, 0x24($sp)
    /* 9A94 80008E94 31CFFFFE */  andi       $t7, $t6, 0xFFFE
    /* 9A98 80008E98 3319FFFE */  andi       $t9, $t8, 0xFFFE
    /* 9A9C 80008E9C 3109FFFE */  andi       $t1, $t0, 0xFFFE
    /* 9AA0 80008EA0 314BFFFE */  andi       $t3, $t2, 0xFFFE
    /* 9AA4 80008EA4 A60F0012 */  sh         $t7, 0x12($s0)
    /* 9AA8 80008EA8 A6190016 */  sh         $t9, 0x16($s0)
    /* 9AAC 80008EAC A609000C */  sh         $t1, 0xC($s0)
    /* 9AB0 80008EB0 A60B0010 */  sh         $t3, 0x10($s0)
    /* 9AB4 80008EB4 8FA40028 */  lw         $a0, 0x28($sp)
    /* 9AB8 80008EB8 0C002674 */  jal        voxWalkLine
    /* 9ABC 80008EBC 27A6002C */   addiu     $a2, $sp, 0x2C
    /* 9AC0 80008EC0 10400003 */  beqz       $v0, .L80008ED0
    /* 9AC4 80008EC4 240C2710 */   addiu     $t4, $zero, 0x2710
    /* 9AC8 80008EC8 10000015 */  b          .L80008F20
    /* 9ACC 80008ECC 24020001 */   addiu     $v0, $zero, 0x1
  .L80008ED0:
    /* 9AD0 80008ED0 A60C0024 */  sh         $t4, 0x24($s0)
    /* 9AD4 80008ED4 02002025 */  or         $a0, $s0, $zero
    /* 9AD8 80008ED8 27A5002C */  addiu      $a1, $sp, 0x2C
    /* 9ADC 80008EDC 00003025 */  or         $a2, $zero, $zero
    /* 9AE0 80008EE0 0C002A6B */  jal        voxPathAddNode
    /* 9AE4 80008EE4 240700FF */   addiu     $a3, $zero, 0xFF
    /* 9AE8 80008EE8 8606001C */  lh         $a2, 0x1C($s0)
    /* 9AEC 80008EEC 944E0006 */  lhu        $t6, 0x6($v0)
    /* 9AF0 80008EF0 944F0008 */  lhu        $t7, 0x8($v0)
    /* 9AF4 80008EF4 24C6FFFF */  addiu      $a2, $a2, -0x1
    /* 9AF8 80008EF8 30CDFFFF */  andi       $t5, $a2, 0xFFFF
    /* 9AFC 80008EFC 01CF3821 */  addu       $a3, $t6, $t7
    /* 9B00 80008F00 30F8FFFF */  andi       $t8, $a3, 0xFFFF
    /* 9B04 80008F04 03003825 */  or         $a3, $t8, $zero
    /* 9B08 80008F08 01A03025 */  or         $a2, $t5, $zero
    /* 9B0C 80008F0C 8E040004 */  lw         $a0, 0x4($s0)
    /* 9B10 80008F10 0C002A03 */  jal        voxQueueInsert
    /* 9B14 80008F14 2605001E */   addiu     $a1, $s0, 0x1E
    /* 9B18 80008F18 A6000020 */  sh         $zero, 0x20($s0)
    /* 9B1C 80008F1C 00001025 */  or         $v0, $zero, $zero
  .L80008F20:
    /* 9B20 80008F20 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 9B24 80008F24 8FB00018 */  lw         $s0, 0x18($sp)
    /* 9B28 80008F28 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 9B2C 80008F2C 03E00008 */  jr         $ra
    /* 9B30 80008F30 00000000 */   nop
endlabel voxPathStart

/* Expands up to n nodes; 1 = goal reached, -1 = no way. */
glabel voxPathStep
    /* 9B34 80008F34 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 9B38 80008F38 AFB20020 */  sw         $s2, 0x20($sp)
    /* 9B3C 80008F3C AFB00018 */  sw         $s0, 0x18($sp)
    /* 9B40 80008F40 00808025 */  or         $s0, $a0, $zero
    /* 9B44 80008F44 00A09025 */  or         $s2, $a1, $zero
    /* 9B48 80008F48 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 9B4C 80008F4C AFB60030 */  sw         $s6, 0x30($sp)
    /* 9B50 80008F50 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 9B54 80008F54 AFB40028 */  sw         $s4, 0x28($sp)
    /* 9B58 80008F58 AFB30024 */  sw         $s3, 0x24($sp)
    /* 9B5C 80008F5C AFB1001C */  sw         $s1, 0x1C($sp)
    /* 9B60 80008F60 00008825 */  or         $s1, $zero, $zero
    /* 9B64 80008F64 12400024 */  beqz       $s2, .L80008FF8
    /* 9B68 80008F68 00009825 */   or        $s3, $zero, $zero
    /* 9B6C 80008F6C 2614001E */  addiu      $s4, $s0, 0x1E
    /* 9B70 80008F70 24160001 */  addiu      $s6, $zero, 0x1
    /* 9B74 80008F74 2415000E */  addiu      $s5, $zero, 0xE
    /* 9B78 80008F78 8E040004 */  lw         $a0, 0x4($s0)
  .L80008F7C:
    /* 9B7C 80008F7C 0C002A4D */  jal        voxQueuePop
    /* 9B80 80008F80 02802825 */   or        $a1, $s4, $zero
    /* 9B84 80008F84 04400016 */  bltz       $v0, .L80008FE0
    /* 9B88 80008F88 00403025 */   or        $a2, $v0, $zero
    /* 9B8C 80008F8C 00550019 */  multu      $v0, $s5
    /* 9B90 80008F90 8E0E0000 */  lw         $t6, 0x0($s0)
    /* 9B94 80008F94 AE020018 */  sw         $v0, 0x18($s0)
    /* 9B98 80008F98 8618000C */  lh         $t8, 0xC($s0)
    /* 9B9C 80008F9C 02002025 */  or         $a0, $s0, $zero
    /* 9BA0 80008FA0 00007812 */  mflo       $t7
    /* 9BA4 80008FA4 01CF2821 */  addu       $a1, $t6, $t7
    /* 9BA8 80008FA8 84B90000 */  lh         $t9, 0x0($a1)
    /* 9BAC 80008FAC 17190008 */  bne        $t8, $t9, .L80008FD0
    /* 9BB0 80008FB0 00000000 */   nop
    /* 9BB4 80008FB4 86080010 */  lh         $t0, 0x10($s0)
    /* 9BB8 80008FB8 84A90004 */  lh         $t1, 0x4($a1)
    /* 9BBC 80008FBC 15090004 */  bne        $t0, $t1, .L80008FD0
    /* 9BC0 80008FC0 00000000 */   nop
    /* 9BC4 80008FC4 24110001 */  addiu      $s1, $zero, 0x1
    /* 9BC8 80008FC8 10000007 */  b          .L80008FE8
    /* 9BCC 80008FCC 24130001 */   addiu     $s3, $zero, 0x1
  .L80008FD0:
    /* 9BD0 80008FD0 0C0027D7 */  jal        voxPathExpandNode
    /* 9BD4 80008FD4 A0B6000C */   sb        $s6, 0xC($a1)
    /* 9BD8 80008FD8 10000003 */  b          .L80008FE8
    /* 9BDC 80008FDC 00000000 */   nop
  .L80008FE0:
    /* 9BE0 80008FE0 24110001 */  addiu      $s1, $zero, 0x1
    /* 9BE4 80008FE4 2413FFFF */  addiu      $s3, $zero, -0x1
  .L80008FE8:
    /* 9BE8 80008FE8 16200003 */  bnez       $s1, .L80008FF8
    /* 9BEC 80008FEC 2652FFFF */   addiu     $s2, $s2, -0x1
    /* 9BF0 80008FF0 5640FFE2 */  bnel       $s2, $zero, .L80008F7C
    /* 9BF4 80008FF4 8E040004 */   lw        $a0, 0x4($s0)
  .L80008FF8:
    /* 9BF8 80008FF8 02601025 */  or         $v0, $s3, $zero
    /* 9BFC 80008FFC 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 9C00 80009000 8FB00018 */  lw         $s0, 0x18($sp)
    /* 9C04 80009004 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 9C08 80009008 8FB20020 */  lw         $s2, 0x20($sp)
    /* 9C0C 8000900C 8FB30024 */  lw         $s3, 0x24($sp)
    /* 9C10 80009010 8FB40028 */  lw         $s4, 0x28($sp)
    /* 9C14 80009014 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 9C18 80009018 8FB60030 */  lw         $s6, 0x30($sp)
    /* 9C1C 8000901C 03E00008 */  jr         $ra
    /* 9C20 80009020 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel voxPathStep

/* Runs a search over several frames and hands out the next target position. */
glabel voxPathUpdate
    /* 9C24 80009024 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 9C28 80009028 AFB00018 */  sw         $s0, 0x18($sp)
    /* 9C2C 8000902C 00A08025 */  or         $s0, $a1, $zero
    /* 9C30 80009030 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 9C34 80009034 00803825 */  or         $a3, $a0, $zero
    /* 9C38 80009038 90E30024 */  lbu        $v1, 0x24($a3)
    /* 9C3C 8000903C 00004025 */  or         $t0, $zero, $zero
    /* 9C40 80009040 AFA00028 */  sw         $zero, 0x28($sp)
    /* 9C44 80009044 14600016 */  bnez       $v1, .L800090A0
    /* 9C48 80009048 02002025 */   or        $a0, $s0, $zero
    /* 9C4C 8000904C 00E02825 */  or         $a1, $a3, $zero
    /* 9C50 80009050 24E6000C */  addiu      $a2, $a3, 0xC
    /* 9C54 80009054 AFA3002C */  sw         $v1, 0x2C($sp)
    /* 9C58 80009058 AFA70030 */  sw         $a3, 0x30($sp)
    /* 9C5C 8000905C 0C002390 */  jal        voxPathStart
    /* 9C60 80009060 AFA00024 */   sw        $zero, 0x24($sp)
    /* 9C64 80009064 8FA3002C */  lw         $v1, 0x2C($sp)
    /* 9C68 80009068 8FA70030 */  lw         $a3, 0x30($sp)
    /* 9C6C 8000906C 1040000B */  beqz       $v0, .L8000909C
    /* 9C70 80009070 8FA80024 */   lw        $t0, 0x24($sp)
    /* 9C74 80009074 C4E4000C */  lwc1       $f4, 0xC($a3)
    /* 9C78 80009078 C4E60010 */  lwc1       $f6, 0x10($a3)
    /* 9C7C 8000907C C4E80014 */  lwc1       $f8, 0x14($a3)
    /* 9C80 80009080 240E0001 */  addiu      $t6, $zero, 0x1
    /* 9C84 80009084 E4E40018 */  swc1       $f4, 0x18($a3)
    /* 9C88 80009088 E4E6001C */  swc1       $f6, 0x1C($a3)
    /* 9C8C 8000908C E4E80020 */  swc1       $f8, 0x20($a3)
    /* 9C90 80009090 AFAE0028 */  sw         $t6, 0x28($sp)
    /* 9C94 80009094 10000002 */  b          .L800090A0
    /* 9C98 80009098 24080001 */   addiu     $t0, $zero, 0x1
  .L8000909C:
    /* 9C9C 8000909C 24030001 */  addiu      $v1, $zero, 0x1
  .L800090A0:
    /* 9CA0 800090A0 10600056 */  beqz       $v1, .L800091FC
    /* 9CA4 800090A4 240F0001 */   addiu     $t7, $zero, 0x1
    /* 9CA8 800090A8 AFAF0028 */  sw         $t7, 0x28($sp)
    /* 9CAC 800090AC 90E50027 */  lbu        $a1, 0x27($a3)
    /* 9CB0 800090B0 AFA80024 */  sw         $t0, 0x24($sp)
    /* 9CB4 800090B4 AFA70030 */  sw         $a3, 0x30($sp)
    /* 9CB8 800090B8 AFA3002C */  sw         $v1, 0x2C($sp)
    /* 9CBC 800090BC 0C0023CD */  jal        voxPathStep
    /* 9CC0 800090C0 02002025 */   or        $a0, $s0, $zero
    /* 9CC4 800090C4 2401FFFF */  addiu      $at, $zero, -0x1
    /* 9CC8 800090C8 8FA3002C */  lw         $v1, 0x2C($sp)
    /* 9CCC 800090CC 8FA70030 */  lw         $a3, 0x30($sp)
    /* 9CD0 800090D0 10410042 */  beq        $v0, $at, .L800091DC
    /* 9CD4 800090D4 8FA80024 */   lw        $t0, 0x24($sp)
    /* 9CD8 800090D8 10400005 */  beqz       $v0, .L800090F0
    /* 9CDC 800090DC 24010001 */   addiu     $at, $zero, 0x1
    /* 9CE0 800090E0 10410023 */  beq        $v0, $at, .L80009170
    /* 9CE4 800090E4 02002025 */   or        $a0, $s0, $zero
    /* 9CE8 800090E8 10000045 */  b          .L80009200
    /* 9CEC 800090EC A0E30024 */   sb        $v1, 0x24($a3)
  .L800090F0:
    /* 9CF0 800090F0 90F80026 */  lbu        $t8, 0x26($a3)
    /* 9CF4 800090F4 02002025 */  or         $a0, $s0, $zero
    /* 9CF8 800090F8 24050001 */  addiu      $a1, $zero, 0x1
    /* 9CFC 800090FC 0078102A */  slt        $v0, $v1, $t8
    /* 9D00 80009100 1440003E */  bnez       $v0, .L800091FC
    /* 9D04 80009104 24630001 */   addiu     $v1, $v1, 0x1
    /* 9D08 80009108 AFA0002C */  sw         $zero, 0x2C($sp)
    /* 9D0C 8000910C AFA70030 */  sw         $a3, 0x30($sp)
    /* 9D10 80009110 0C002487 */  jal        voxPathBuild
    /* 9D14 80009114 AFA80024 */   sw        $t0, 0x24($sp)
    /* 9D18 80009118 8FA3002C */  lw         $v1, 0x2C($sp)
    /* 9D1C 8000911C 8FA70030 */  lw         $a3, 0x30($sp)
    /* 9D20 80009120 1040000B */  beqz       $v0, .L80009150
    /* 9D24 80009124 8FA80024 */   lw        $t0, 0x24($sp)
    /* 9D28 80009128 8E190008 */  lw         $t9, 0x8($s0)
    /* 9D2C 8000912C C72A0000 */  lwc1       $f10, 0x0($t9)
    /* 9D30 80009130 E4EA0018 */  swc1       $f10, 0x18($a3)
    /* 9D34 80009134 8E090008 */  lw         $t1, 0x8($s0)
    /* 9D38 80009138 C5300004 */  lwc1       $f16, 0x4($t1)
    /* 9D3C 8000913C E4F0001C */  swc1       $f16, 0x1C($a3)
    /* 9D40 80009140 8E0A0008 */  lw         $t2, 0x8($s0)
    /* 9D44 80009144 C5520008 */  lwc1       $f18, 0x8($t2)
    /* 9D48 80009148 1000002C */  b          .L800091FC
    /* 9D4C 8000914C E4F20020 */   swc1      $f18, 0x20($a3)
  .L80009150:
    /* 9D50 80009150 C4E4000C */  lwc1       $f4, 0xC($a3)
    /* 9D54 80009154 C4E60010 */  lwc1       $f6, 0x10($a3)
    /* 9D58 80009158 C4E80014 */  lwc1       $f8, 0x14($a3)
    /* 9D5C 8000915C 24080001 */  addiu      $t0, $zero, 0x1
    /* 9D60 80009160 E4E40018 */  swc1       $f4, 0x18($a3)
    /* 9D64 80009164 E4E6001C */  swc1       $f6, 0x1C($a3)
    /* 9D68 80009168 10000024 */  b          .L800091FC
    /* 9D6C 8000916C E4E80020 */   swc1      $f8, 0x20($a3)
  .L80009170:
    /* 9D70 80009170 24050001 */  addiu      $a1, $zero, 0x1
    /* 9D74 80009174 AFA0002C */  sw         $zero, 0x2C($sp)
    /* 9D78 80009178 AFA70030 */  sw         $a3, 0x30($sp)
    /* 9D7C 8000917C 0C002487 */  jal        voxPathBuild
    /* 9D80 80009180 AFA80024 */   sw        $t0, 0x24($sp)
    /* 9D84 80009184 8FA3002C */  lw         $v1, 0x2C($sp)
    /* 9D88 80009188 8FA70030 */  lw         $a3, 0x30($sp)
    /* 9D8C 8000918C 1040000B */  beqz       $v0, .L800091BC
    /* 9D90 80009190 8FA80024 */   lw        $t0, 0x24($sp)
    /* 9D94 80009194 8E0B0008 */  lw         $t3, 0x8($s0)
    /* 9D98 80009198 C56A0000 */  lwc1       $f10, 0x0($t3)
    /* 9D9C 8000919C E4EA0018 */  swc1       $f10, 0x18($a3)
    /* 9DA0 800091A0 8E0C0008 */  lw         $t4, 0x8($s0)
    /* 9DA4 800091A4 C5900004 */  lwc1       $f16, 0x4($t4)
    /* 9DA8 800091A8 E4F0001C */  swc1       $f16, 0x1C($a3)
    /* 9DAC 800091AC 8E0D0008 */  lw         $t5, 0x8($s0)
    /* 9DB0 800091B0 C5B20008 */  lwc1       $f18, 0x8($t5)
    /* 9DB4 800091B4 10000011 */  b          .L800091FC
    /* 9DB8 800091B8 E4F20020 */   swc1      $f18, 0x20($a3)
  .L800091BC:
    /* 9DBC 800091BC C4E4000C */  lwc1       $f4, 0xC($a3)
    /* 9DC0 800091C0 C4E60010 */  lwc1       $f6, 0x10($a3)
    /* 9DC4 800091C4 C4E80014 */  lwc1       $f8, 0x14($a3)
    /* 9DC8 800091C8 24080001 */  addiu      $t0, $zero, 0x1
    /* 9DCC 800091CC E4E40018 */  swc1       $f4, 0x18($a3)
    /* 9DD0 800091D0 E4E6001C */  swc1       $f6, 0x1C($a3)
    /* 9DD4 800091D4 10000009 */  b          .L800091FC
    /* 9DD8 800091D8 E4E80020 */   swc1      $f8, 0x20($a3)
  .L800091DC:
    /* 9DDC 800091DC C4EA0000 */  lwc1       $f10, 0x0($a3)
    /* 9DE0 800091E0 C4F00004 */  lwc1       $f16, 0x4($a3)
    /* 9DE4 800091E4 C4F20008 */  lwc1       $f18, 0x8($a3)
    /* 9DE8 800091E8 00001825 */  or         $v1, $zero, $zero
    /* 9DEC 800091EC 24080001 */  addiu      $t0, $zero, 0x1
    /* 9DF0 800091F0 E4EA0018 */  swc1       $f10, 0x18($a3)
    /* 9DF4 800091F4 E4F0001C */  swc1       $f16, 0x1C($a3)
    /* 9DF8 800091F8 E4F20020 */  swc1       $f18, 0x20($a3)
  .L800091FC:
    /* 9DFC 800091FC A0E30024 */  sb         $v1, 0x24($a3)
  .L80009200:
    /* 9E00 80009200 A0E80025 */  sb         $t0, 0x25($a3)
    /* 9E04 80009204 8FA20028 */  lw         $v0, 0x28($sp)
    /* 9E08 80009208 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 9E0C 8000920C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 9E10 80009210 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 9E14 80009214 03E00008 */  jr         $ra
    /* 9E18 80009218 00000000 */   nop
endlabel voxPathUpdate

/* Follows the parent links back and stores the way points, leaving out those with a free line between them. */
glabel voxPathBuild
    /* 9E1C 8000921C 27BDFF80 */  addiu      $sp, $sp, -0x80
    /* 9E20 80009220 AFB40028 */  sw         $s4, 0x28($sp)
    /* 9E24 80009224 0080A025 */  or         $s4, $a0, $zero
    /* 9E28 80009228 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 9E2C 8000922C AFBE0038 */  sw         $fp, 0x38($sp)
    /* 9E30 80009230 AFB70034 */  sw         $s7, 0x34($sp)
    /* 9E34 80009234 AFB60030 */  sw         $s6, 0x30($sp)
    /* 9E38 80009238 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 9E3C 8000923C AFB30024 */  sw         $s3, 0x24($sp)
    /* 9E40 80009240 AFB20020 */  sw         $s2, 0x20($sp)
    /* 9E44 80009244 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 9E48 80009248 AFB00018 */  sw         $s0, 0x18($sp)
    /* 9E4C 8000924C AFA50084 */  sw         $a1, 0x84($sp)
    /* 9E50 80009250 8FAE0084 */  lw         $t6, 0x84($sp)
    /* 9E54 80009254 240F000A */  addiu      $t7, $zero, 0xA
    /* 9E58 80009258 2416000E */  addiu      $s6, $zero, 0xE
    /* 9E5C 8000925C 05C30003 */  bgezl      $t6, .L8000926C
    /* 9E60 80009260 8E850018 */   lw        $a1, 0x18($s4)
    /* 9E64 80009264 AFAF0084 */  sw         $t7, 0x84($sp)
    /* 9E68 80009268 8E850018 */  lw         $a1, 0x18($s4)
  .L8000926C:
    /* 9E6C 8000926C 8E980000 */  lw         $t8, 0x0($s4)
    /* 9E70 80009270 241700FF */  addiu      $s7, $zero, 0xFF
    /* 9E74 80009274 0005C8C0 */  sll        $t9, $a1, 3
    /* 9E78 80009278 0325C823 */  subu       $t9, $t9, $a1
    /* 9E7C 8000927C 0019C840 */  sll        $t9, $t9, 1
    /* 9E80 80009280 03199021 */  addu       $s2, $t8, $t9
    /* 9E84 80009284 9243000A */  lbu        $v1, 0xA($s2)
    /* 9E88 80009288 240800FF */  addiu      $t0, $zero, 0xFF
    /* 9E8C 8000928C A248000B */  sb         $t0, 0xB($s2)
    /* 9E90 80009290 12E3000A */  beq        $s7, $v1, .L800092BC
    /* 9E94 80009294 00602025 */   or        $a0, $v1, $zero
  .L80009298:
    /* 9E98 80009298 00760019 */  multu      $v1, $s6
    /* 9E9C 8000929C 8E890000 */  lw         $t1, 0x0($s4)
    /* 9EA0 800092A0 00005012 */  mflo       $t2
    /* 9EA4 800092A4 012A9021 */  addu       $s2, $t1, $t2
    /* 9EA8 800092A8 9243000A */  lbu        $v1, 0xA($s2)
    /* 9EAC 800092AC A245000B */  sb         $a1, 0xB($s2)
    /* 9EB0 800092B0 00802825 */  or         $a1, $a0, $zero
    /* 9EB4 800092B4 16E3FFF8 */  bne        $s7, $v1, .L80009298
    /* 9EB8 800092B8 00602025 */   or        $a0, $v1, $zero
  .L800092BC:
    /* 9EBC 800092BC 868B0012 */  lh         $t3, 0x12($s4)
    /* 9EC0 800092C0 2416000E */  addiu      $s6, $zero, 0xE
    /* 9EC4 800092C4 8FB80084 */  lw         $t8, 0x84($sp)
    /* 9EC8 800092C8 A7AB004C */  sh         $t3, 0x4C($sp)
    /* 9ECC 800092CC 868C0014 */  lh         $t4, 0x14($s4)
    /* 9ED0 800092D0 A7AC004E */  sh         $t4, 0x4E($sp)
    /* 9ED4 800092D4 868D0016 */  lh         $t5, 0x16($s4)
    /* 9ED8 800092D8 A3A50057 */  sb         $a1, 0x57($sp)
    /* 9EDC 800092DC A7AD0050 */  sh         $t5, 0x50($sp)
    /* 9EE0 800092E0 9242000B */  lbu        $v0, 0xB($s2)
    /* 9EE4 800092E4 16E20003 */  bne        $s7, $v0, .L800092F4
    /* 9EE8 800092E8 00000000 */   nop
    /* 9EEC 800092EC 10000006 */  b          .L80009308
    /* 9EF0 800092F0 00008825 */   or        $s1, $zero, $zero
  .L800092F4:
    /* 9EF4 800092F4 00560019 */  multu      $v0, $s6
    /* 9EF8 800092F8 8E8E0000 */  lw         $t6, 0x0($s4)
    /* 9EFC 800092FC 00007812 */  mflo       $t7
    /* 9F00 80009300 01CF8821 */  addu       $s1, $t6, $t7
    /* 9F04 80009304 00000000 */  nop
  .L80009308:
    /* 9F08 80009308 0240A825 */  or         $s5, $s2, $zero
    /* 9F0C 8000930C 27B2004C */  addiu      $s2, $sp, 0x4C
    /* 9F10 80009310 1B000048 */  blez       $t8, .L80009434
    /* 9F14 80009314 00009825 */   or        $s3, $zero, $zero
    /* 9F18 80009318 12200046 */  beqz       $s1, .L80009434
    /* 9F1C 8000931C 27BE0068 */   addiu     $fp, $sp, 0x68
    /* 9F20 80009320 86390000 */  lh         $t9, 0x0($s1)
  .L80009324:
    /* 9F24 80009324 86480000 */  lh         $t0, 0x0($s2)
    /* 9F28 80009328 02202025 */  or         $a0, $s1, $zero
    /* 9F2C 8000932C 02402825 */  or         $a1, $s2, $zero
    /* 9F30 80009330 17280005 */  bne        $t9, $t0, .L80009348
    /* 9F34 80009334 00000000 */   nop
    /* 9F38 80009338 86290004 */  lh         $t1, 0x4($s1)
    /* 9F3C 8000933C 864A0004 */  lh         $t2, 0x4($s2)
    /* 9F40 80009340 512A002D */  beql       $t1, $t2, .L800093F8
    /* 9F44 80009344 9222000B */   lbu       $v0, 0xB($s1)
  .L80009348:
    /* 9F48 80009348 0C002674 */  jal        voxWalkLine
    /* 9F4C 8000934C 00003025 */   or        $a2, $zero, $zero
    /* 9F50 80009350 14400028 */  bnez       $v0, .L800093F4
    /* 9F54 80009354 03C02025 */   or        $a0, $fp, $zero
    /* 9F58 80009358 00138080 */  sll        $s0, $s3, 2
    /* 9F5C 8000935C 02138023 */  subu       $s0, $s0, $s3
    /* 9F60 80009360 00108080 */  sll        $s0, $s0, 2
    /* 9F64 80009364 0C001F8B */  jal        voxCellToWorld
    /* 9F68 80009368 02A02825 */   or        $a1, $s5, $zero
    /* 9F6C 8000936C C7A40068 */  lwc1       $f4, 0x68($sp)
    /* 9F70 80009370 8E8E0008 */  lw         $t6, 0x8($s4)
    /* 9F74 80009374 26730001 */  addiu      $s3, $s3, 0x1
    /* 9F78 80009378 4600218D */  trunc.w.s  $f6, $f4
    /* 9F7C 8000937C 01D07821 */  addu       $t7, $t6, $s0
    /* 9F80 80009380 02209025 */  or         $s2, $s1, $zero
    /* 9F84 80009384 440C3000 */  mfc1       $t4, $f6
    /* 9F88 80009388 00000000 */  nop
    /* 9F8C 8000938C 258D0005 */  addiu      $t5, $t4, 0x5
    /* 9F90 80009390 448D4000 */  mtc1       $t5, $f8
    /* 9F94 80009394 00000000 */  nop
    /* 9F98 80009398 468042A0 */  cvt.s.w    $f10, $f8
    /* 9F9C 8000939C E5EA0000 */  swc1       $f10, 0x0($t7)
    /* 9FA0 800093A0 C7B0006C */  lwc1       $f16, 0x6C($sp)
    /* 9FA4 800093A4 8E880008 */  lw         $t0, 0x8($s4)
    /* 9FA8 800093A8 4600848D */  trunc.w.s  $f18, $f16
    /* 9FAC 800093AC 01104821 */  addu       $t1, $t0, $s0
    /* 9FB0 800093B0 44199000 */  mfc1       $t9, $f18
    /* 9FB4 800093B4 00000000 */  nop
    /* 9FB8 800093B8 44992000 */  mtc1       $t9, $f4
    /* 9FBC 800093BC 00000000 */  nop
    /* 9FC0 800093C0 468021A0 */  cvt.s.w    $f6, $f4
    /* 9FC4 800093C4 E5260004 */  swc1       $f6, 0x4($t1)
    /* 9FC8 800093C8 C7A80070 */  lwc1       $f8, 0x70($sp)
    /* 9FCC 800093CC 8E8D0008 */  lw         $t5, 0x8($s4)
    /* 9FD0 800093D0 4600428D */  trunc.w.s  $f10, $f8
    /* 9FD4 800093D4 01B07021 */  addu       $t6, $t5, $s0
    /* 9FD8 800093D8 440B5000 */  mfc1       $t3, $f10
    /* 9FDC 800093DC 00000000 */  nop
    /* 9FE0 800093E0 256C0005 */  addiu      $t4, $t3, 0x5
    /* 9FE4 800093E4 448C8000 */  mtc1       $t4, $f16
    /* 9FE8 800093E8 00000000 */  nop
    /* 9FEC 800093EC 468084A0 */  cvt.s.w    $f18, $f16
    /* 9FF0 800093F0 E5D20008 */  swc1       $f18, 0x8($t6)
  .L800093F4:
    /* 9FF4 800093F4 9222000B */  lbu        $v0, 0xB($s1)
  .L800093F8:
    /* 9FF8 800093F8 8FB90084 */  lw         $t9, 0x84($sp)
    /* 9FFC 800093FC 0220A825 */  or         $s5, $s1, $zero
    /* A000 80009400 16E20003 */  bne        $s7, $v0, .L80009410
    /* A004 80009404 0279082A */   slt       $at, $s3, $t9
    /* A008 80009408 10000006 */  b          .L80009424
    /* A00C 8000940C 00008825 */   or        $s1, $zero, $zero
  .L80009410:
    /* A010 80009410 00560019 */  multu      $v0, $s6
    /* A014 80009414 8E8F0000 */  lw         $t7, 0x0($s4)
    /* A018 80009418 0000C012 */  mflo       $t8
    /* A01C 8000941C 01F88821 */  addu       $s1, $t7, $t8
    /* A020 80009420 00000000 */  nop
  .L80009424:
    /* A024 80009424 50200004 */  beql       $at, $zero, .L80009438
    /* A028 80009428 8FA80084 */   lw        $t0, 0x84($sp)
    /* A02C 8000942C 5620FFBD */  bnel       $s1, $zero, .L80009324
    /* A030 80009430 86390000 */   lh        $t9, 0x0($s1)
  .L80009434:
    /* A034 80009434 8FA80084 */  lw         $t0, 0x84($sp)
  .L80009438:
    /* A038 80009438 27BE0068 */  addiu      $fp, $sp, 0x68
    /* A03C 8000943C 03C02025 */  or         $a0, $fp, $zero
    /* A040 80009440 0268082A */  slt        $at, $s3, $t0
    /* A044 80009444 10200029 */  beqz       $at, .L800094EC
    /* A048 80009448 02A02825 */   or        $a1, $s5, $zero
    /* A04C 8000944C 00138080 */  sll        $s0, $s3, 2
    /* A050 80009450 02138023 */  subu       $s0, $s0, $s3
    /* A054 80009454 0C001F8B */  jal        voxCellToWorld
    /* A058 80009458 00108080 */   sll       $s0, $s0, 2
    /* A05C 8000945C C7A40068 */  lwc1       $f4, 0x68($sp)
    /* A060 80009460 8E8C0008 */  lw         $t4, 0x8($s4)
    /* A064 80009464 26730001 */  addiu      $s3, $s3, 0x1
    /* A068 80009468 4600218D */  trunc.w.s  $f6, $f4
    /* A06C 8000946C 01906821 */  addu       $t5, $t4, $s0
    /* A070 80009470 2A61000A */  slti       $at, $s3, 0xA
    /* A074 80009474 440A3000 */  mfc1       $t2, $f6
    /* A078 80009478 00000000 */  nop
    /* A07C 8000947C 254B0005 */  addiu      $t3, $t2, 0x5
    /* A080 80009480 448B4000 */  mtc1       $t3, $f8
    /* A084 80009484 00000000 */  nop
    /* A088 80009488 468042A0 */  cvt.s.w    $f10, $f8
    /* A08C 8000948C E5AA0000 */  swc1       $f10, 0x0($t5)
    /* A090 80009490 C7B0006C */  lwc1       $f16, 0x6C($sp)
    /* A094 80009494 8E980008 */  lw         $t8, 0x8($s4)
    /* A098 80009498 4600848D */  trunc.w.s  $f18, $f16
    /* A09C 8000949C 0310C821 */  addu       $t9, $t8, $s0
    /* A0A0 800094A0 440F9000 */  mfc1       $t7, $f18
    /* A0A4 800094A4 00000000 */  nop
    /* A0A8 800094A8 448F2000 */  mtc1       $t7, $f4
    /* A0AC 800094AC 00000000 */  nop
    /* A0B0 800094B0 468021A0 */  cvt.s.w    $f6, $f4
    /* A0B4 800094B4 E7260004 */  swc1       $f6, 0x4($t9)
    /* A0B8 800094B8 C7A80070 */  lwc1       $f8, 0x70($sp)
    /* A0BC 800094BC 8E8B0008 */  lw         $t3, 0x8($s4)
    /* A0C0 800094C0 4600428D */  trunc.w.s  $f10, $f8
    /* A0C4 800094C4 01706021 */  addu       $t4, $t3, $s0
    /* A0C8 800094C8 44095000 */  mfc1       $t1, $f10
    /* A0CC 800094CC 00000000 */  nop
    /* A0D0 800094D0 252A0005 */  addiu      $t2, $t1, 0x5
    /* A0D4 800094D4 448A8000 */  mtc1       $t2, $f16
    /* A0D8 800094D8 00000000 */  nop
    /* A0DC 800094DC 468084A0 */  cvt.s.w    $f18, $f16
    /* A0E0 800094E0 14200002 */  bnez       $at, .L800094EC
    /* A0E4 800094E4 E5920008 */   swc1      $f18, 0x8($t4)
    /* A0E8 800094E8 2413000A */  addiu      $s3, $zero, 0xA
  .L800094EC:
    /* A0EC 800094EC A6930020 */  sh         $s3, 0x20($s4)
    /* A0F0 800094F0 A6800022 */  sh         $zero, 0x22($s4)
    /* A0F4 800094F4 02601025 */  or         $v0, $s3, $zero
    /* A0F8 800094F8 8FBF003C */  lw         $ra, 0x3C($sp)
    /* A0FC 800094FC 8FB00018 */  lw         $s0, 0x18($sp)
    /* A100 80009500 8FB1001C */  lw         $s1, 0x1C($sp)
    /* A104 80009504 8FB20020 */  lw         $s2, 0x20($sp)
    /* A108 80009508 8FB30024 */  lw         $s3, 0x24($sp)
    /* A10C 8000950C 8FB40028 */  lw         $s4, 0x28($sp)
    /* A110 80009510 8FB5002C */  lw         $s5, 0x2C($sp)
    /* A114 80009514 8FB60030 */  lw         $s6, 0x30($sp)
    /* A118 80009518 8FB70034 */  lw         $s7, 0x34($sp)
    /* A11C 8000951C 8FBE0038 */  lw         $fp, 0x38($sp)
    /* A120 80009520 03E00008 */  jr         $ra
    /* A124 80009524 27BD0080 */   addiu     $sp, $sp, 0x80
endlabel voxPathBuild

/* Copies the next way point into the target position. */
glabel voxPathNextPoint
    /* A128 80009528 84830022 */  lh         $v1, 0x22($a0)
    /* A12C 8000952C 848E0020 */  lh         $t6, 0x20($a0)
    /* A130 80009530 2406000C */  addiu      $a2, $zero, 0xC
    /* A134 80009534 00001025 */  or         $v0, $zero, $zero
    /* A138 80009538 006E082A */  slt        $at, $v1, $t6
    /* A13C 8000953C 1020001A */  beqz       $at, .L800095A8
    /* A140 80009540 00000000 */   nop
    /* A144 80009544 00660019 */  multu      $v1, $a2
    /* A148 80009548 8C8F0008 */  lw         $t7, 0x8($a0)
    /* A14C 8000954C 24020001 */  addiu      $v0, $zero, 0x1
    /* A150 80009550 0000C012 */  mflo       $t8
    /* A154 80009554 01F8C821 */  addu       $t9, $t7, $t8
    /* A158 80009558 C7240000 */  lwc1       $f4, 0x0($t9)
    /* A15C 8000955C E4A40018 */  swc1       $f4, 0x18($a1)
    /* A160 80009560 84890022 */  lh         $t1, 0x22($a0)
    /* A164 80009564 8C880008 */  lw         $t0, 0x8($a0)
    /* A168 80009568 01260019 */  multu      $t1, $a2
    /* A16C 8000956C 00005012 */  mflo       $t2
    /* A170 80009570 010A5821 */  addu       $t3, $t0, $t2
    /* A174 80009574 C5660004 */  lwc1       $f6, 0x4($t3)
    /* A178 80009578 E4A6001C */  swc1       $f6, 0x1C($a1)
    /* A17C 8000957C 848D0022 */  lh         $t5, 0x22($a0)
    /* A180 80009580 8C8C0008 */  lw         $t4, 0x8($a0)
    /* A184 80009584 01A60019 */  multu      $t5, $a2
    /* A188 80009588 00007012 */  mflo       $t6
    /* A18C 8000958C 018E7821 */  addu       $t7, $t4, $t6
    /* A190 80009590 C5E80008 */  lwc1       $f8, 0x8($t7)
    /* A194 80009594 E4A80020 */  swc1       $f8, 0x20($a1)
    /* A198 80009598 84980022 */  lh         $t8, 0x22($a0)
    /* A19C 8000959C 27190001 */  addiu      $t9, $t8, 0x1
    /* A1A0 800095A0 03E00008 */  jr         $ra
    /* A1A4 800095A4 A4990022 */   sh        $t9, 0x22($a0)
  .L800095A8:
    /* A1A8 800095A8 03E00008 */  jr         $ra
    /* A1AC 800095AC 00000000 */   nop
endlabel voxPathNextPoint

/* Draws the way points as red translucent quads. */
glabel voxPathDraw
    /* A1B0 800095B0 27BDFF80 */  addiu      $sp, $sp, -0x80
    /* A1B4 800095B4 AFB10034 */  sw         $s1, 0x34($sp)
    /* A1B8 800095B8 00E08825 */  or         $s1, $a3, $zero
    /* A1BC 800095BC AFBF0054 */  sw         $ra, 0x54($sp)
    /* A1C0 800095C0 AFBE0050 */  sw         $fp, 0x50($sp)
    /* A1C4 800095C4 AFB7004C */  sw         $s7, 0x4C($sp)
    /* A1C8 800095C8 AFB60048 */  sw         $s6, 0x48($sp)
    /* A1CC 800095CC AFB50044 */  sw         $s5, 0x44($sp)
    /* A1D0 800095D0 AFB40040 */  sw         $s4, 0x40($sp)
    /* A1D4 800095D4 AFB3003C */  sw         $s3, 0x3C($sp)
    /* A1D8 800095D8 AFB20038 */  sw         $s2, 0x38($sp)
    /* A1DC 800095DC AFB00030 */  sw         $s0, 0x30($sp)
    /* A1E0 800095E0 F7B40028 */  sdc1       $f20, 0x28($sp)
    /* A1E4 800095E4 AFA40080 */  sw         $a0, 0x80($sp)
    /* A1E8 800095E8 AFA50084 */  sw         $a1, 0x84($sp)
    /* A1EC 800095EC AFA60088 */  sw         $a2, 0x88($sp)
    /* A1F0 800095F0 8FAE0084 */  lw         $t6, 0x84($sp)
    /* A1F4 800095F4 8FAF0088 */  lw         $t7, 0x88($sp)
    /* A1F8 800095F8 8FB80080 */  lw         $t8, 0x80($sp)
    /* A1FC 800095FC 8DD00000 */  lw         $s0, 0x0($t6)
    /* A200 80009600 8DF30000 */  lw         $s3, 0x0($t7)
    /* A204 80009604 8F190000 */  lw         $t9, 0x0($t8)
    /* A208 80009608 24080001 */  addiu      $t0, $zero, 0x1
    /* A20C 8000960C AFA80018 */  sw         $t0, 0x18($sp)
    /* A210 80009610 AFA00014 */  sw         $zero, 0x14($sp)
    /* A214 80009614 AFA00010 */  sw         $zero, 0x10($sp)
    /* A218 80009618 27A4006C */  addiu      $a0, $sp, 0x6C
    /* A21C 8000961C 00002825 */  or         $a1, $zero, $zero
    /* A220 80009620 00003025 */  or         $a2, $zero, $zero
    /* A224 80009624 24070003 */  addiu      $a3, $zero, 0x3
    /* A228 80009628 0C00F863 */  jal        texSetup
    /* A22C 8000962C AFB9006C */   sw        $t9, 0x6C($sp)
    /* A230 80009630 240900FF */  addiu      $t1, $zero, 0xFF
    /* A234 80009634 AFA90010 */  sw         $t1, 0x10($sp)
    /* A238 80009638 27A4006C */  addiu      $a0, $sp, 0x6C
    /* A23C 8000963C 240500FF */  addiu      $a1, $zero, 0xFF
    /* A240 80009640 240600FF */  addiu      $a2, $zero, 0xFF
    /* A244 80009644 0C0104CA */  jal        dlSetPrimColour
    /* A248 80009648 240700FF */   addiu     $a3, $zero, 0xFF
    /* A24C 8000964C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* A250 80009650 44812000 */  mtc1       $at, $f4
    /* A254 80009654 27A4006C */  addiu      $a0, $sp, 0x6C
    /* A258 80009658 02202825 */  or         $a1, $s1, $zero
    /* A25C 8000965C 00003025 */  or         $a2, $zero, $zero
    /* A260 80009660 00003825 */  or         $a3, $zero, $zero
    /* A264 80009664 AFA00010 */  sw         $zero, 0x10($sp)
    /* A268 80009668 0C000C5A */  jal        camPushBlockMatrix
    /* A26C 8000966C E7A40014 */   swc1      $f4, 0x14($sp)
    /* A270 80009670 8FB10090 */  lw         $s1, 0x90($sp)
    /* A274 80009674 241E0001 */  addiu      $fp, $zero, 0x1
    /* A278 80009678 0000A025 */  or         $s4, $zero, $zero
    /* A27C 8000967C 862A0020 */  lh         $t2, 0x20($s1)
    /* A280 80009680 2415000C */  addiu      $s5, $zero, 0xC
    /* A284 80009684 3C0140A0 */  lui        $at, (0x40A00000 >> 16)
    /* A288 80009688 254BFFFF */  addiu      $t3, $t2, -0x1
    /* A28C 8000968C 196000BC */  blez       $t3, .L80009980
    /* A290 80009690 3C178009 */   lui       $s7, %hi(D_80092A64)
    /* A294 80009694 3C168009 */  lui        $s6, %hi(D_80092A60)
    /* A298 80009698 4481A000 */  mtc1       $at, $f20
    /* A29C 8000969C 26D62A60 */  addiu      $s6, $s6, %lo(D_80092A60)
    /* A2A0 800096A0 26F72A64 */  addiu      $s7, $s7, %lo(D_80092A64)
    /* A2A4 800096A4 241200FF */  addiu      $s2, $zero, 0xFF
    /* A2A8 800096A8 8FAC006C */  lw         $t4, 0x6C($sp)
  .L800096AC:
    /* A2AC 800096AC 3C0E0100 */  lui        $t6, (0x1004008 >> 16)
    /* A2B0 800096B0 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* A2B4 800096B4 258D0008 */  addiu      $t5, $t4, 0x8
    /* A2B8 800096B8 AFAD006C */  sw         $t5, 0x6C($sp)
    /* A2BC 800096BC 02017821 */  addu       $t7, $s0, $at
    /* A2C0 800096C0 35CE4008 */  ori        $t6, $t6, (0x1004008 & 0xFFFF)
    /* A2C4 800096C4 AD8E0000 */  sw         $t6, 0x0($t4)
    /* A2C8 800096C8 AD8F0004 */  sw         $t7, 0x4($t4)
    /* A2CC 800096CC 27A4006C */  addiu      $a0, $sp, 0x6C
    /* A2D0 800096D0 02602825 */  or         $a1, $s3, $zero
    /* A2D4 800096D4 0C01063A */  jal        dlTriangles
    /* A2D8 800096D8 24060002 */   addiu     $a2, $zero, 0x2
    /* A2DC 800096DC 8EC80000 */  lw         $t0, 0x0($s6)
    /* A2E0 800096E0 8E380008 */  lw         $t8, 0x8($s1)
    /* A2E4 800096E4 24030040 */  addiu      $v1, $zero, 0x40
    /* A2E8 800096E8 44884000 */  mtc1       $t0, $f8
    /* A2EC 800096EC 0314C821 */  addu       $t9, $t8, $s4
    /* A2F0 800096F0 C7260000 */  lwc1       $f6, 0x0($t9)
    /* A2F4 800096F4 468042A0 */  cvt.s.w    $f10, $f8
    /* A2F8 800096F8 24040002 */  addiu      $a0, $zero, 0x2
    /* A2FC 800096FC 24050001 */  addiu      $a1, $zero, 0x1
    /* A300 80009700 03C01025 */  or         $v0, $fp, $zero
    /* A304 80009704 27DE0001 */  addiu      $fp, $fp, 0x1
    /* A308 80009708 26100040 */  addiu      $s0, $s0, 0x40
    /* A30C 8000970C 460A3401 */  sub.s      $f16, $f6, $f10
    /* A310 80009710 26730020 */  addiu      $s3, $s3, 0x20
    /* A314 80009714 4600848D */  trunc.w.s  $f18, $f16
    /* A318 80009718 440A9000 */  mfc1       $t2, $f18
    /* A31C 8000971C 00000000 */  nop
    /* A320 80009720 A60AFFC0 */  sh         $t2, -0x40($s0)
    /* A324 80009724 8E2B0008 */  lw         $t3, 0x8($s1)
    /* A328 80009728 01746021 */  addu       $t4, $t3, $s4
    /* A32C 8000972C C5840004 */  lwc1       $f4, 0x4($t4)
    /* A330 80009730 46142200 */  add.s      $f8, $f4, $f20
    /* A334 80009734 4600418D */  trunc.w.s  $f6, $f8
    /* A338 80009738 440E3000 */  mfc1       $t6, $f6
    /* A33C 8000973C 00000000 */  nop
    /* A340 80009740 A60EFFC2 */  sh         $t6, -0x3E($s0)
    /* A344 80009744 8EF90000 */  lw         $t9, 0x0($s7)
    /* A348 80009748 8E2F0008 */  lw         $t7, 0x8($s1)
    /* A34C 8000974C 44998000 */  mtc1       $t9, $f16
    /* A350 80009750 01F4C021 */  addu       $t8, $t7, $s4
    /* A354 80009754 C70A0008 */  lwc1       $f10, 0x8($t8)
    /* A358 80009758 468084A0 */  cvt.s.w    $f18, $f16
    /* A35C 8000975C A212FFCF */  sb         $s2, -0x31($s0)
    /* A360 80009760 A200FFCE */  sb         $zero, -0x32($s0)
    /* A364 80009764 A200FFCD */  sb         $zero, -0x33($s0)
    /* A368 80009768 A212FFCC */  sb         $s2, -0x34($s0)
    /* A36C 8000976C A600FFC6 */  sh         $zero, -0x3A($s0)
    /* A370 80009770 46125101 */  sub.s      $f4, $f10, $f18
    /* A374 80009774 A600FFCA */  sh         $zero, -0x36($s0)
    /* A378 80009778 A600FFC8 */  sh         $zero, -0x38($s0)
    /* A37C 8000977C 4600220D */  trunc.w.s  $f8, $f4
    /* A380 80009780 44094000 */  mfc1       $t1, $f8
    /* A384 80009784 00000000 */  nop
    /* A388 80009788 A609FFC4 */  sh         $t1, -0x3C($s0)
    /* A38C 8000978C 8ECC0000 */  lw         $t4, 0x0($s6)
    /* A390 80009790 8E2A0008 */  lw         $t2, 0x8($s1)
    /* A394 80009794 448C8000 */  mtc1       $t4, $f16
    /* A398 80009798 01545821 */  addu       $t3, $t2, $s4
    /* A39C 8000979C C5660000 */  lwc1       $f6, 0x0($t3)
    /* A3A0 800097A0 468082A0 */  cvt.s.w    $f10, $f16
    /* A3A4 800097A4 460A3481 */  sub.s      $f18, $f6, $f10
    /* A3A8 800097A8 4600910D */  trunc.w.s  $f4, $f18
    /* A3AC 800097AC 440E2000 */  mfc1       $t6, $f4
    /* A3B0 800097B0 00000000 */  nop
    /* A3B4 800097B4 A60EFFD0 */  sh         $t6, -0x30($s0)
    /* A3B8 800097B8 8E2F0008 */  lw         $t7, 0x8($s1)
    /* A3BC 800097BC 01F4C021 */  addu       $t8, $t7, $s4
    /* A3C0 800097C0 C7080004 */  lwc1       $f8, 0x4($t8)
    /* A3C4 800097C4 4600440D */  trunc.w.s  $f16, $f8
    /* A3C8 800097C8 44088000 */  mfc1       $t0, $f16
    /* A3CC 800097CC 00000000 */  nop
    /* A3D0 800097D0 A608FFD2 */  sh         $t0, -0x2E($s0)
    /* A3D4 800097D4 8EEB0000 */  lw         $t3, 0x0($s7)
    /* A3D8 800097D8 8E290008 */  lw         $t1, 0x8($s1)
    /* A3DC 800097DC 448B5000 */  mtc1       $t3, $f10
    /* A3E0 800097E0 01345021 */  addu       $t2, $t1, $s4
    /* A3E4 800097E4 C5460008 */  lwc1       $f6, 0x8($t2)
    /* A3E8 800097E8 468054A0 */  cvt.s.w    $f18, $f10
    /* A3EC 800097EC A212FFDF */  sb         $s2, -0x21($s0)
    /* A3F0 800097F0 A200FFDE */  sb         $zero, -0x22($s0)
    /* A3F4 800097F4 A200FFDD */  sb         $zero, -0x23($s0)
    /* A3F8 800097F8 A212FFDC */  sb         $s2, -0x24($s0)
    /* A3FC 800097FC A600FFD6 */  sh         $zero, -0x2A($s0)
    /* A400 80009800 46123101 */  sub.s      $f4, $f6, $f18
    /* A404 80009804 A600FFDA */  sh         $zero, -0x26($s0)
    /* A408 80009808 A600FFD8 */  sh         $zero, -0x28($s0)
    /* A40C 8000980C 2694000C */  addiu      $s4, $s4, 0xC
    /* A410 80009810 4600220D */  trunc.w.s  $f8, $f4
    /* A414 80009814 440D4000 */  mfc1       $t5, $f8
    /* A418 80009818 00000000 */  nop
    /* A41C 8000981C A60DFFD4 */  sh         $t5, -0x2C($s0)
    /* A420 80009820 8ED80000 */  lw         $t8, 0x0($s6)
    /* A424 80009824 8E2E0008 */  lw         $t6, 0x8($s1)
    /* A428 80009828 44985000 */  mtc1       $t8, $f10
    /* A42C 8000982C 01D57821 */  addu       $t7, $t6, $s5
    /* A430 80009830 C5F00000 */  lwc1       $f16, 0x0($t7)
    /* A434 80009834 468051A0 */  cvt.s.w    $f6, $f10
    /* A438 80009838 46068481 */  sub.s      $f18, $f16, $f6
    /* A43C 8000983C 4600910D */  trunc.w.s  $f4, $f18
    /* A440 80009840 44082000 */  mfc1       $t0, $f4
    /* A444 80009844 00000000 */  nop
    /* A448 80009848 A608FFE0 */  sh         $t0, -0x20($s0)
    /* A44C 8000984C 8E290008 */  lw         $t1, 0x8($s1)
    /* A450 80009850 01355021 */  addu       $t2, $t1, $s5
    /* A454 80009854 C5480004 */  lwc1       $f8, 0x4($t2)
    /* A458 80009858 46144280 */  add.s      $f10, $f8, $f20
    /* A45C 8000985C 4600540D */  trunc.w.s  $f16, $f10
    /* A460 80009860 440C8000 */  mfc1       $t4, $f16
    /* A464 80009864 00000000 */  nop
    /* A468 80009868 A60CFFE2 */  sh         $t4, -0x1E($s0)
    /* A46C 8000986C 8EEF0000 */  lw         $t7, 0x0($s7)
    /* A470 80009870 8E2D0008 */  lw         $t5, 0x8($s1)
    /* A474 80009874 448F9000 */  mtc1       $t7, $f18
    /* A478 80009878 01B57021 */  addu       $t6, $t5, $s5
    /* A47C 8000987C C5C60008 */  lwc1       $f6, 0x8($t6)
    /* A480 80009880 46809120 */  cvt.s.w    $f4, $f18
    /* A484 80009884 A212FFEF */  sb         $s2, -0x11($s0)
    /* A488 80009888 A200FFEE */  sb         $zero, -0x12($s0)
    /* A48C 8000988C A200FFED */  sb         $zero, -0x13($s0)
    /* A490 80009890 A212FFEC */  sb         $s2, -0x14($s0)
    /* A494 80009894 A600FFE6 */  sh         $zero, -0x1A($s0)
    /* A498 80009898 46043201 */  sub.s      $f8, $f6, $f4
    /* A49C 8000989C A600FFEA */  sh         $zero, -0x16($s0)
    /* A4A0 800098A0 A600FFE8 */  sh         $zero, -0x18($s0)
    /* A4A4 800098A4 4600428D */  trunc.w.s  $f10, $f8
    /* A4A8 800098A8 44195000 */  mfc1       $t9, $f10
    /* A4AC 800098AC 00000000 */  nop
    /* A4B0 800098B0 A619FFE4 */  sh         $t9, -0x1C($s0)
    /* A4B4 800098B4 8ECA0000 */  lw         $t2, 0x0($s6)
    /* A4B8 800098B8 8E280008 */  lw         $t0, 0x8($s1)
    /* A4BC 800098BC 448A9000 */  mtc1       $t2, $f18
    /* A4C0 800098C0 01154821 */  addu       $t1, $t0, $s5
    /* A4C4 800098C4 C5300000 */  lwc1       $f16, 0x0($t1)
    /* A4C8 800098C8 468091A0 */  cvt.s.w    $f6, $f18
    /* A4CC 800098CC 46068101 */  sub.s      $f4, $f16, $f6
    /* A4D0 800098D0 4600220D */  trunc.w.s  $f8, $f4
    /* A4D4 800098D4 440C4000 */  mfc1       $t4, $f8
    /* A4D8 800098D8 00000000 */  nop
    /* A4DC 800098DC A60CFFF0 */  sh         $t4, -0x10($s0)
    /* A4E0 800098E0 8E2D0008 */  lw         $t5, 0x8($s1)
    /* A4E4 800098E4 240C0003 */  addiu      $t4, $zero, 0x3
    /* A4E8 800098E8 01B57021 */  addu       $t6, $t5, $s5
    /* A4EC 800098EC C5CA0004 */  lwc1       $f10, 0x4($t6)
    /* A4F0 800098F0 4600548D */  trunc.w.s  $f18, $f10
    /* A4F4 800098F4 44189000 */  mfc1       $t8, $f18
    /* A4F8 800098F8 00000000 */  nop
    /* A4FC 800098FC A618FFF2 */  sh         $t8, -0xE($s0)
    /* A500 80009900 8EE90000 */  lw         $t1, 0x0($s7)
    /* A504 80009904 8E390008 */  lw         $t9, 0x8($s1)
    /* A508 80009908 44893000 */  mtc1       $t1, $f6
    /* A50C 8000990C 03354021 */  addu       $t0, $t9, $s5
    /* A510 80009910 C5100008 */  lwc1       $f16, 0x8($t0)
    /* A514 80009914 46803120 */  cvt.s.w    $f4, $f6
    /* A518 80009918 A212FFFF */  sb         $s2, -0x1($s0)
    /* A51C 8000991C A200FFFE */  sb         $zero, -0x2($s0)
    /* A520 80009920 A200FFFD */  sb         $zero, -0x3($s0)
    /* A524 80009924 A212FFFC */  sb         $s2, -0x4($s0)
    /* A528 80009928 A600FFF6 */  sh         $zero, -0xA($s0)
    /* A52C 8000992C 46048201 */  sub.s      $f8, $f16, $f4
    /* A530 80009930 A600FFFA */  sh         $zero, -0x6($s0)
    /* A534 80009934 A600FFF8 */  sh         $zero, -0x8($s0)
    /* A538 80009938 26B5000C */  addiu      $s5, $s5, 0xC
    /* A53C 8000993C 4600428D */  trunc.w.s  $f10, $f8
    /* A540 80009940 440B5000 */  mfc1       $t3, $f10
    /* A544 80009944 00000000 */  nop
    /* A548 80009948 A60BFFF4 */  sh         $t3, -0xC($s0)
    /* A54C 8000994C A263FFE0 */  sb         $v1, -0x20($s3)
    /* A550 80009950 A260FFE3 */  sb         $zero, -0x1D($s3)
    /* A554 80009954 A265FFE2 */  sb         $a1, -0x1E($s3)
    /* A558 80009958 A264FFE1 */  sb         $a0, -0x1F($s3)
    /* A55C 8000995C A263FFF0 */  sb         $v1, -0x10($s3)
    /* A560 80009960 A265FFF3 */  sb         $a1, -0xD($s3)
    /* A564 80009964 A264FFF2 */  sb         $a0, -0xE($s3)
    /* A568 80009968 A26CFFF1 */  sb         $t4, -0xF($s3)
    /* A56C 8000996C 862D0020 */  lh         $t5, 0x20($s1)
    /* A570 80009970 25AEFFFF */  addiu      $t6, $t5, -0x1
    /* A574 80009974 004E082A */  slt        $at, $v0, $t6
    /* A578 80009978 5420FF4C */  bnel       $at, $zero, .L800096AC
    /* A57C 8000997C 8FAC006C */   lw        $t4, 0x6C($sp)
  .L80009980:
    /* A580 80009980 8FAF0084 */  lw         $t7, 0x84($sp)
    /* A584 80009984 ADF00000 */  sw         $s0, 0x0($t7)
    /* A588 80009988 8FB80088 */  lw         $t8, 0x88($sp)
    /* A58C 8000998C AF130000 */  sw         $s3, 0x0($t8)
    /* A590 80009990 8FA80080 */  lw         $t0, 0x80($sp)
    /* A594 80009994 8FB9006C */  lw         $t9, 0x6C($sp)
    /* A598 80009998 AD190000 */  sw         $t9, 0x0($t0)
    /* A59C 8000999C 8FBF0054 */  lw         $ra, 0x54($sp)
    /* A5A0 800099A0 D7B40028 */  ldc1       $f20, 0x28($sp)
    /* A5A4 800099A4 8FB00030 */  lw         $s0, 0x30($sp)
    /* A5A8 800099A8 8FB10034 */  lw         $s1, 0x34($sp)
    /* A5AC 800099AC 8FB20038 */  lw         $s2, 0x38($sp)
    /* A5B0 800099B0 8FB3003C */  lw         $s3, 0x3C($sp)
    /* A5B4 800099B4 8FB40040 */  lw         $s4, 0x40($sp)
    /* A5B8 800099B8 8FB50044 */  lw         $s5, 0x44($sp)
    /* A5BC 800099BC 8FB60048 */  lw         $s6, 0x48($sp)
    /* A5C0 800099C0 8FB7004C */  lw         $s7, 0x4C($sp)
    /* A5C4 800099C4 8FBE0050 */  lw         $fp, 0x50($sp)
    /* A5C8 800099C8 03E00008 */  jr         $ra
    /* A5CC 800099CC 27BD0080 */   addiu     $sp, $sp, 0x80
endlabel voxPathDraw

/* Steps along a line of cells and tests that it can be walked, with height changes. */
glabel voxWalkLine
    /* A5D0 800099D0 27BDFEF8 */  addiu      $sp, $sp, -0x108
    /* A5D4 800099D4 AFB10024 */  sw         $s1, 0x24($sp)
    /* A5D8 800099D8 AFB00020 */  sw         $s0, 0x20($sp)
    /* A5DC 800099DC 27B0009C */  addiu      $s0, $sp, 0x9C
    /* A5E0 800099E0 00A08825 */  or         $s1, $a1, $zero
    /* A5E4 800099E4 AFBF0044 */  sw         $ra, 0x44($sp)
    /* A5E8 800099E8 AFBE0040 */  sw         $fp, 0x40($sp)
    /* A5EC 800099EC AFB7003C */  sw         $s7, 0x3C($sp)
    /* A5F0 800099F0 AFB60038 */  sw         $s6, 0x38($sp)
    /* A5F4 800099F4 AFB50034 */  sw         $s5, 0x34($sp)
    /* A5F8 800099F8 AFB40030 */  sw         $s4, 0x30($sp)
    /* A5FC 800099FC AFB3002C */  sw         $s3, 0x2C($sp)
    /* A600 80009A00 AFB20028 */  sw         $s2, 0x28($sp)
    /* A604 80009A04 AFA60110 */  sw         $a2, 0x110($sp)
    /* A608 80009A08 88810000 */  lwl        $at, 0x0($a0)
    /* A60C 80009A0C 98810003 */  lwr        $at, 0x3($a0)
    /* A610 80009A10 24070002 */  addiu      $a3, $zero, 0x2
    /* A614 80009A14 AE010000 */  sw         $at, 0x0($s0)
    /* A618 80009A18 94810004 */  lhu        $at, 0x4($a0)
    /* A61C 80009A1C 02002025 */  or         $a0, $s0, $zero
    /* A620 80009A20 A6010004 */  sh         $at, 0x4($s0)
    /* A624 80009A24 87A9009C */  lh         $t1, 0x9C($sp)
    /* A628 80009A28 86390000 */  lh         $t9, 0x0($s1)
    /* A62C 80009A2C 87AB00A0 */  lh         $t3, 0xA0($sp)
    /* A630 80009A30 03291823 */  subu       $v1, $t9, $t1
    /* A634 80009A34 04630004 */  bgezl      $v1, .L80009A48
    /* A638 80009A38 862A0004 */   lh        $t2, 0x4($s1)
    /* A63C 80009A3C 2407FFFE */  addiu      $a3, $zero, -0x2
    /* A640 80009A40 00031823 */  negu       $v1, $v1
    /* A644 80009A44 862A0004 */  lh         $t2, 0x4($s1)
  .L80009A48:
    /* A648 80009A48 24050002 */  addiu      $a1, $zero, 0x2
    /* A64C 80009A4C 00036043 */  sra        $t4, $v1, 1
    /* A650 80009A50 014B1023 */  subu       $v0, $t2, $t3
    /* A654 80009A54 04430004 */  bgezl      $v0, .L80009A68
    /* A658 80009A58 00026843 */   sra       $t5, $v0, 1
    /* A65C 80009A5C 2405FFFE */  addiu      $a1, $zero, -0x2
    /* A660 80009A60 00021023 */  negu       $v0, $v0
    /* A664 80009A64 00026843 */  sra        $t5, $v0, 1
  .L80009A68:
    /* A668 80009A68 01AC7823 */  subu       $t7, $t5, $t4
    /* A66C 80009A6C AFAF00E0 */  sw         $t7, 0xE0($sp)
    /* A670 80009A70 AFAD00D8 */  sw         $t5, 0xD8($sp)
    /* A674 80009A74 AFAC00DC */  sw         $t4, 0xDC($sp)
    /* A678 80009A78 AFA50100 */  sw         $a1, 0x100($sp)
    /* A67C 80009A7C AFA70104 */  sw         $a3, 0x104($sp)
    /* A680 80009A80 0C001DDE */  jal        voxFindMap
    /* A684 80009A84 AFB1010C */   sw        $s1, 0x10C($sp)
    /* A688 80009A88 3C06800A */  lui        $a2, %hi(D_800A7CA0)
    /* A68C 80009A8C 24C67CA0 */  addiu      $a2, $a2, %lo(D_800A7CA0)
    /* A690 80009A90 8CD80008 */  lw         $t8, 0x8($a2)
    /* A694 80009A94 87AE009C */  lh         $t6, 0x9C($sp)
    /* A698 80009A98 8CCB000C */  lw         $t3, 0xC($a2)
    /* A69C 80009A9C 87AA00A0 */  lh         $t2, 0xA0($sp)
    /* A6A0 80009AA0 01D8C823 */  subu       $t9, $t6, $t8
    /* A6A4 80009AA4 3329003F */  andi       $t1, $t9, 0x3F
    /* A6A8 80009AA8 31240003 */  andi       $a0, $t1, 0x3
    /* A6AC 80009AAC 00047840 */  sll        $t7, $a0, 1
    /* A6B0 80009AB0 014B6023 */  subu       $t4, $t2, $t3
    /* A6B4 80009AB4 318D003F */  andi       $t5, $t4, 0x3F
    /* A6B8 80009AB8 25EE0002 */  addiu      $t6, $t7, 0x2
    /* A6BC 80009ABC AFA900C0 */  sw         $t1, 0xC0($sp)
    /* A6C0 80009AC0 AFAD00B8 */  sw         $t5, 0xB8($sp)
    /* A6C4 80009AC4 AFAE00D0 */  sw         $t6, 0xD0($sp)
    /* A6C8 80009AC8 27B9009C */  addiu      $t9, $sp, 0x9C
    /* A6CC 80009ACC 8F210000 */  lw         $at, 0x0($t9)
    /* A6D0 80009AD0 27B80094 */  addiu      $t8, $sp, 0x94
    /* A6D4 80009AD4 01E02025 */  or         $a0, $t7, $zero
    /* A6D8 80009AD8 AF010000 */  sw         $at, 0x0($t8)
    /* A6DC 80009ADC 97210004 */  lhu        $at, 0x4($t9)
    /* A6E0 80009AE0 241E0002 */  addiu      $fp, $zero, 0x2
    /* A6E4 80009AE4 27B7007C */  addiu      $s7, $sp, 0x7C
    /* A6E8 80009AE8 A7010004 */  sh         $at, 0x4($t8)
    /* A6EC 80009AEC 8FA900D8 */  lw         $t1, 0xD8($sp)
    /* A6F0 80009AF0 8FAD00DC */  lw         $t5, 0xDC($sp)
    /* A6F4 80009AF4 AFA400CC */  sw         $a0, 0xCC($sp)
    /* A6F8 80009AF8 01A92821 */  addu       $a1, $t5, $t1
    /* A6FC 80009AFC 24AFFFFF */  addiu      $t7, $a1, -0x1
    /* A700 80009B00 10A000FF */  beqz       $a1, .L80009F00
    /* A704 80009B04 AFAF00D4 */   sw        $t7, 0xD4($sp)
  .L80009B08:
    /* A708 80009B08 8CD20010 */  lw         $s2, 0x10($a2)
    /* A70C 80009B0C 8FAE00B8 */  lw         $t6, 0xB8($sp)
    /* A710 80009B10 27B0007C */  addiu      $s0, $sp, 0x7C
    /* A714 80009B14 124000BB */  beqz       $s2, .L80009E04
    /* A718 80009B18 31C20003 */   andi      $v0, $t6, 0x3
    /* A71C 80009B1C 8FB300C0 */  lw         $s3, 0xC0($sp)
    /* A720 80009B20 000EA083 */  sra        $s4, $t6, 2
    /* A724 80009B24 244B0001 */  addiu      $t3, $v0, 0x1
    /* A728 80009B28 00135083 */  sra        $t2, $s3, 2
    /* A72C 80009B2C 000AC8C3 */  sra        $t9, $t2, 3
    /* A730 80009B30 0014C040 */  sll        $t8, $s4, 1
    /* A734 80009B34 AFAB00C8 */  sw         $t3, 0xC8($sp)
    /* A738 80009B38 00003025 */  or         $a2, $zero, $zero
    /* A73C 80009B3C 0319B021 */  addu       $s6, $t8, $t9
    /* A740 80009B40 01409825 */  or         $s3, $t2, $zero
    /* A744 80009B44 31550007 */  andi       $s5, $t2, 0x7
    /* A748 80009B48 24110001 */  addiu      $s1, $zero, 0x1
    /* A74C 80009B4C AFA200C4 */  sw         $v0, 0xC4($sp)
  .L80009B50:
    /* A750 80009B50 87AC009E */  lh         $t4, 0x9E($sp)
    /* A754 80009B54 8E430004 */  lw         $v1, 0x4($s2)
    /* A758 80009B58 02603825 */  or         $a3, $s3, $zero
    /* A75C 80009B5C 01862021 */  addu       $a0, $t4, $a2
    /* A760 80009B60 2482FFFF */  addiu      $v0, $a0, -0x1
    /* A764 80009B64 0043082A */  slt        $at, $v0, $v1
    /* A768 80009B68 50200004 */  beql       $at, $zero, .L80009B7C
    /* A76C 80009B6C 8E45000C */   lw        $a1, 0xC($s2)
    /* A770 80009B70 10000009 */  b          .L80009B98
    /* A774 80009B74 00001025 */   or        $v0, $zero, $zero
    /* A778 80009B78 8E45000C */  lw         $a1, 0xC($s2)
  .L80009B7C:
    /* A77C 80009B7C 0045082A */  slt        $at, $v0, $a1
    /* A780 80009B80 14200004 */  bnez       $at, .L80009B94
    /* A784 80009B84 00831023 */   subu      $v0, $a0, $v1
    /* A788 80009B88 00A31023 */  subu       $v0, $a1, $v1
    /* A78C 80009B8C 10000002 */  b          .L80009B98
    /* A790 80009B90 2442FFFF */   addiu     $v0, $v0, -0x1
  .L80009B94:
    /* A794 80009B94 2442FFFF */  addiu      $v0, $v0, -0x1
  .L80009B98:
    /* A798 80009B98 8E460024 */  lw         $a2, 0x24($s2)
    /* A79C 80009B9C 00026940 */  sll        $t5, $v0, 5
    /* A7A0 80009BA0 01B64825 */  or         $t1, $t5, $s6
    /* A7A4 80009BA4 00C97821 */  addu       $t7, $a2, $t1
    /* A7A8 80009BA8 91E40000 */  lbu        $a0, 0x0($t7)
    /* A7AC 80009BAC 02A45807 */  srav       $t3, $a0, $s5
    /* A7B0 80009BB0 316A0001 */  andi       $t2, $t3, 0x1
    /* A7B4 80009BB4 5140001E */  beql       $t2, $zero, .L80009C30
    /* A7B8 80009BB8 A2000000 */   sb        $zero, 0x0($s0)
    /* A7BC 80009BBC 8E44001C */  lw         $a0, 0x1C($s2)
    /* A7C0 80009BC0 8E450014 */  lw         $a1, 0x14($s2)
    /* A7C4 80009BC4 AFB40014 */  sw         $s4, 0x14($sp)
    /* A7C8 80009BC8 0C001F42 */  jal        voxGetCellData
    /* A7CC 80009BCC AFA20010 */   sw        $v0, 0x10($sp)
    /* A7D0 80009BD0 8FAE00C4 */  lw         $t6, 0xC4($sp)
    /* A7D4 80009BD4 8FB900CC */  lw         $t9, 0xCC($sp)
    /* A7D8 80009BD8 01C2C021 */  addu       $t8, $t6, $v0
    /* A7DC 80009BDC 93040000 */  lbu        $a0, 0x0($t8)
    /* A7E0 80009BE0 03246007 */  srav       $t4, $a0, $t9
    /* A7E4 80009BE4 318D0003 */  andi       $t5, $t4, 0x3
    /* A7E8 80009BE8 A20D0000 */  sb         $t5, 0x0($s0)
    /* A7EC 80009BEC 8FA900D0 */  lw         $t1, 0xD0($sp)
    /* A7F0 80009BF0 01247807 */  srav       $t7, $a0, $t1
    /* A7F4 80009BF4 31EB0003 */  andi       $t3, $t7, 0x3
    /* A7F8 80009BF8 A20B0001 */  sb         $t3, 0x1($s0)
    /* A7FC 80009BFC 8FAA00C8 */  lw         $t2, 0xC8($sp)
    /* A800 80009C00 8FB800CC */  lw         $t8, 0xCC($sp)
    /* A804 80009C04 01427021 */  addu       $t6, $t2, $v0
    /* A808 80009C08 91C40000 */  lbu        $a0, 0x0($t6)
    /* A80C 80009C0C 0304C807 */  srav       $t9, $a0, $t8
    /* A810 80009C10 332C0003 */  andi       $t4, $t9, 0x3
    /* A814 80009C14 A20C0002 */  sb         $t4, 0x2($s0)
    /* A818 80009C18 8FAD00D0 */  lw         $t5, 0xD0($sp)
    /* A81C 80009C1C 01A44807 */  srav       $t1, $a0, $t5
    /* A820 80009C20 312F0003 */  andi       $t7, $t1, 0x3
    /* A824 80009C24 10000005 */  b          .L80009C3C
    /* A828 80009C28 A20F0003 */   sb        $t7, 0x3($s0)
    /* A82C 80009C2C A2000000 */  sb         $zero, 0x0($s0)
  .L80009C30:
    /* A830 80009C30 A2000001 */  sb         $zero, 0x1($s0)
    /* A834 80009C34 A2000002 */  sb         $zero, 0x2($s0)
    /* A838 80009C38 A2000003 */  sb         $zero, 0x3($s0)
  .L80009C3C:
    /* A83C 80009C3C 02203025 */  or         $a2, $s1, $zero
    /* A840 80009C40 28C10003 */  slti       $at, $a2, 0x3
    /* A844 80009C44 26310001 */  addiu      $s1, $s1, 0x1
    /* A848 80009C48 1420FFC1 */  bnez       $at, .L80009B50
    /* A84C 80009C4C 26100004 */   addiu     $s0, $s0, 0x4
    /* A850 80009C50 24060001 */  addiu      $a2, $zero, 0x1
    /* A854 80009C54 00065880 */  sll        $t3, $a2, 2
  .L80009C58:
    /* A858 80009C58 02EB8021 */  addu       $s0, $s7, $t3
    /* A85C 80009C5C 920A0000 */  lbu        $t2, 0x0($s0)
    /* A860 80009C60 00003825 */  or         $a3, $zero, $zero
    /* A864 80009C64 00C04025 */  or         $t0, $a2, $zero
    /* A868 80009C68 314E0002 */  andi       $t6, $t2, 0x2
    /* A86C 80009C6C 15C0000D */  bnez       $t6, .L80009CA4
    /* A870 80009C70 00065880 */   sll       $t3, $a2, 2
    /* A874 80009C74 92180001 */  lbu        $t8, 0x1($s0)
    /* A878 80009C78 33190002 */  andi       $t9, $t8, 0x2
    /* A87C 80009C7C 5720000A */  bnel       $t9, $zero, .L80009CA8
    /* A880 80009C80 24070001 */   addiu     $a3, $zero, 0x1
    /* A884 80009C84 920C0002 */  lbu        $t4, 0x2($s0)
    /* A888 80009C88 318D0002 */  andi       $t5, $t4, 0x2
    /* A88C 80009C8C 55A00006 */  bnel       $t5, $zero, .L80009CA8
    /* A890 80009C90 24070001 */   addiu     $a3, $zero, 0x1
    /* A894 80009C94 92090003 */  lbu        $t1, 0x3($s0)
    /* A898 80009C98 312F0002 */  andi       $t7, $t1, 0x2
    /* A89C 80009C9C 11E00002 */  beqz       $t7, .L80009CA8
    /* A8A0 80009CA0 00000000 */   nop
  .L80009CA4:
    /* A8A4 80009CA4 24070001 */  addiu      $a3, $zero, 0x1
  .L80009CA8:
    /* A8A8 80009CA8 14E00013 */  bnez       $a3, .L80009CF8
    /* A8AC 80009CAC 02EB1021 */   addu      $v0, $s7, $t3
    /* A8B0 80009CB0 904A0004 */  lbu        $t2, 0x4($v0)
    /* A8B4 80009CB4 24420004 */  addiu      $v0, $v0, 0x4
    /* A8B8 80009CB8 314E0002 */  andi       $t6, $t2, 0x2
    /* A8BC 80009CBC 55C0000E */  bnel       $t6, $zero, .L80009CF8
    /* A8C0 80009CC0 24070001 */   addiu     $a3, $zero, 0x1
    /* A8C4 80009CC4 90580001 */  lbu        $t8, 0x1($v0)
    /* A8C8 80009CC8 33190002 */  andi       $t9, $t8, 0x2
    /* A8CC 80009CCC 5720000A */  bnel       $t9, $zero, .L80009CF8
    /* A8D0 80009CD0 24070001 */   addiu     $a3, $zero, 0x1
    /* A8D4 80009CD4 904C0002 */  lbu        $t4, 0x2($v0)
    /* A8D8 80009CD8 318D0002 */  andi       $t5, $t4, 0x2
    /* A8DC 80009CDC 55A00006 */  bnel       $t5, $zero, .L80009CF8
    /* A8E0 80009CE0 24070001 */   addiu     $a3, $zero, 0x1
    /* A8E4 80009CE4 90490003 */  lbu        $t1, 0x3($v0)
    /* A8E8 80009CE8 312F0002 */  andi       $t7, $t1, 0x2
    /* A8EC 80009CEC 11E00002 */  beqz       $t7, .L80009CF8
    /* A8F0 80009CF0 00000000 */   nop
    /* A8F4 80009CF4 24070001 */  addiu      $a3, $zero, 0x1
  .L80009CF8:
    /* A8F8 80009CF8 14E0002D */  bnez       $a3, .L80009DB0
    /* A8FC 80009CFC 24D10001 */   addiu     $s1, $a2, 0x1
    /* A900 80009D00 00065880 */  sll        $t3, $a2, 2
    /* A904 80009D04 00115080 */  sll        $t2, $s1, 2
    /* A908 80009D08 02EA1821 */  addu       $v1, $s7, $t2
    /* A90C 80009D0C 02EB1021 */  addu       $v0, $s7, $t3
    /* A910 80009D10 90450000 */  lbu        $a1, 0x0($v0)
    /* A914 80009D14 90640000 */  lbu        $a0, 0x0($v1)
    /* A918 80009D18 904E0001 */  lbu        $t6, 0x1($v0)
    /* A91C 80009D1C 90780001 */  lbu        $t8, 0x1($v1)
    /* A920 80009D20 90590002 */  lbu        $t9, 0x2($v0)
    /* A924 80009D24 906C0002 */  lbu        $t4, 0x2($v1)
    /* A928 80009D28 904D0003 */  lbu        $t5, 0x3($v0)
    /* A92C 80009D2C 90690003 */  lbu        $t1, 0x3($v1)
    /* A930 80009D30 00AE2821 */  addu       $a1, $a1, $t6
    /* A934 80009D34 00982021 */  addu       $a0, $a0, $t8
    /* A938 80009D38 00B92821 */  addu       $a1, $a1, $t9
    /* A93C 80009D3C 008C2021 */  addu       $a0, $a0, $t4
    /* A940 80009D40 00AD2821 */  addu       $a1, $a1, $t5
    /* A944 80009D44 163E0005 */  bne        $s1, $fp, .L80009D5C
    /* A948 80009D48 00892021 */   addu      $a0, $a0, $t1
    /* A94C 80009D4C 54800004 */  bnel       $a0, $zero, .L80009D60
    /* A950 80009D50 24010001 */   addiu     $at, $zero, 0x1
    /* A954 80009D54 10000016 */  b          .L80009DB0
    /* A958 80009D58 24070001 */   addiu     $a3, $zero, 0x1
  .L80009D5C:
    /* A95C 80009D5C 24010001 */  addiu      $at, $zero, 0x1
  .L80009D60:
    /* A960 80009D60 16210007 */  bne        $s1, $at, .L80009D80
    /* A964 80009D64 00A4082A */   slt       $at, $a1, $a0
    /* A968 80009D68 14200003 */  bnez       $at, .L80009D78
    /* A96C 80009D6C 00000000 */   nop
    /* A970 80009D70 10000009 */  b          .L80009D98
    /* A974 80009D74 24C8FFFF */   addiu     $t0, $a2, -0x1
  .L80009D78:
    /* A978 80009D78 10000007 */  b          .L80009D98
    /* A97C 80009D7C 00802825 */   or        $a1, $a0, $zero
  .L80009D80:
    /* A980 80009D80 0085082A */  slt        $at, $a0, $a1
    /* A984 80009D84 50200004 */  beql       $at, $zero, .L80009D98
    /* A988 80009D88 00802825 */   or        $a1, $a0, $zero
    /* A98C 80009D8C 10000002 */  b          .L80009D98
    /* A990 80009D90 24C8FFFF */   addiu     $t0, $a2, -0x1
    /* A994 80009D94 00802825 */  or         $a1, $a0, $zero
  .L80009D98:
    /* A998 80009D98 28A10002 */  slti       $at, $a1, 0x2
    /* A99C 80009D9C 50200004 */  beql       $at, $zero, .L80009DB0
    /* A9A0 80009DA0 00003025 */   or        $a2, $zero, $zero
    /* A9A4 80009DA4 10000002 */  b          .L80009DB0
    /* A9A8 80009DA8 24070001 */   addiu     $a3, $zero, 0x1
    /* A9AC 80009DAC 00003025 */  or         $a2, $zero, $zero
  .L80009DB0:
    /* A9B0 80009DB0 24C6FFFF */  addiu      $a2, $a2, -0x1
    /* A9B4 80009DB4 04C3FFA8 */  bgezl      $a2, .L80009C58
    /* A9B8 80009DB8 00065880 */   sll       $t3, $a2, 2
    /* A9BC 80009DBC 10E0000C */  beqz       $a3, .L80009DF0
    /* A9C0 80009DC0 87AE009E */   lh        $t6, 0x9E($sp)
    /* A9C4 80009DC4 8FA20110 */  lw         $v0, 0x110($sp)
    /* A9C8 80009DC8 27AF0094 */  addiu      $t7, $sp, 0x94
    /* A9CC 80009DCC 10400006 */  beqz       $v0, .L80009DE8
    /* A9D0 80009DD0 00000000 */   nop
    /* A9D4 80009DD4 8DE10000 */  lw         $at, 0x0($t7)
    /* A9D8 80009DD8 A8410000 */  swl        $at, 0x0($v0)
    /* A9DC 80009DDC B8410003 */  swr        $at, 0x3($v0)
    /* A9E0 80009DE0 95E10004 */  lhu        $at, 0x4($t7)
    /* A9E4 80009DE4 A4410004 */  sh         $at, 0x4($v0)
  .L80009DE8:
    /* A9E8 80009DE8 10000050 */  b          .L80009F2C
    /* A9EC 80009DEC 00001025 */   or        $v0, $zero, $zero
  .L80009DF0:
    /* A9F0 80009DF0 01C86021 */  addu       $t4, $t6, $t0
    /* A9F4 80009DF4 3C06800A */  lui        $a2, %hi(D_800A7CA0)
    /* A9F8 80009DF8 A7AC009E */  sh         $t4, 0x9E($sp)
    /* A9FC 80009DFC 24C67CA0 */  addiu      $a2, $a2, %lo(D_800A7CA0)
    /* AA00 80009E00 A7AC0096 */  sh         $t4, 0x96($sp)
  .L80009E04:
    /* AA04 80009E04 8FAD00E0 */  lw         $t5, 0xE0($sp)
    /* AA08 80009E08 87A9009C */  lh         $t1, 0x9C($sp)
    /* AA0C 80009E0C 87B900A0 */  lh         $t9, 0xA0($sp)
    /* AA10 80009E10 05A3001F */  bgezl      $t5, .L80009E90
    /* AA14 80009E14 8FAB0100 */   lw        $t3, 0x100($sp)
    /* AA18 80009E18 8FAB0104 */  lw         $t3, 0x104($sp)
    /* AA1C 80009E1C 8FAA00D8 */  lw         $t2, 0xD8($sp)
    /* AA20 80009E20 8CD90008 */  lw         $t9, 0x8($a2)
    /* AA24 80009E24 012B7821 */  addu       $t7, $t1, $t3
    /* AA28 80009E28 A7A90094 */  sh         $t1, 0x94($sp)
    /* AA2C 80009E2C 000F6400 */  sll        $t4, $t7, 16
    /* AA30 80009E30 000C4C03 */  sra        $t1, $t4, 16
    /* AA34 80009E34 000A7040 */  sll        $t6, $t2, 1
    /* AA38 80009E38 01395823 */  subu       $t3, $t1, $t9
    /* AA3C 80009E3C 01AEC021 */  addu       $t8, $t5, $t6
    /* AA40 80009E40 000B5183 */  sra        $t2, $t3, 6
    /* AA44 80009E44 AFB800E0 */  sw         $t8, 0xE0($sp)
    /* AA48 80009E48 11400005 */  beqz       $t2, .L80009E60
    /* AA4C 80009E4C A7AF009C */   sh        $t7, 0x9C($sp)
    /* AA50 80009E50 0C001DDE */  jal        voxFindMap
    /* AA54 80009E54 27A4009C */   addiu     $a0, $sp, 0x9C
    /* AA58 80009E58 3C06800A */  lui        $a2, %hi(D_800A7CA0)
    /* AA5C 80009E5C 24C67CA0 */  addiu      $a2, $a2, %lo(D_800A7CA0)
  .L80009E60:
    /* AA60 80009E60 87AD009C */  lh         $t5, 0x9C($sp)
    /* AA64 80009E64 8CCE000C */  lw         $t6, 0xC($a2)
    /* AA68 80009E68 01AEC023 */  subu       $t8, $t5, $t6
    /* AA6C 80009E6C 330F003F */  andi       $t7, $t8, 0x3F
    /* AA70 80009E70 31E40003 */  andi       $a0, $t7, 0x3
    /* AA74 80009E74 00046040 */  sll        $t4, $a0, 1
    /* AA78 80009E78 25890002 */  addiu      $t1, $t4, 0x2
    /* AA7C 80009E7C AFAF00C0 */  sw         $t7, 0xC0($sp)
    /* AA80 80009E80 AFA900D0 */  sw         $t1, 0xD0($sp)
    /* AA84 80009E84 1000001A */  b          .L80009EF0
    /* AA88 80009E88 AFAC00CC */   sw        $t4, 0xCC($sp)
    /* AA8C 80009E8C 8FAB0100 */  lw         $t3, 0x100($sp)
  .L80009E90:
    /* AA90 80009E90 8FAE00DC */  lw         $t6, 0xDC($sp)
    /* AA94 80009E94 8CCC000C */  lw         $t4, 0xC($a2)
    /* AA98 80009E98 032B5021 */  addu       $t2, $t9, $t3
    /* AA9C 80009E9C 8FAD00E0 */  lw         $t5, 0xE0($sp)
    /* AAA0 80009EA0 A7B90098 */  sh         $t9, 0x98($sp)
    /* AAA4 80009EA4 000A4C00 */  sll        $t1, $t2, 16
    /* AAA8 80009EA8 0009CC03 */  sra        $t9, $t1, 16
    /* AAAC 80009EAC 000EC040 */  sll        $t8, $t6, 1
    /* AAB0 80009EB0 032C1823 */  subu       $v1, $t9, $t4
    /* AAB4 80009EB4 00035983 */  sra        $t3, $v1, 6
    /* AAB8 80009EB8 01B87823 */  subu       $t7, $t5, $t8
    /* AABC 80009EBC AFAF00E0 */  sw         $t7, 0xE0($sp)
    /* AAC0 80009EC0 11600009 */  beqz       $t3, .L80009EE8
    /* AAC4 80009EC4 A7AA00A0 */   sh        $t2, 0xA0($sp)
    /* AAC8 80009EC8 0C001DDE */  jal        voxFindMap
    /* AACC 80009ECC 27A4009C */   addiu     $a0, $sp, 0x9C
    /* AAD0 80009ED0 3C0D800A */  lui        $t5, %hi(D_800A7CAC)
    /* AAD4 80009ED4 8DAD7CAC */  lw         $t5, %lo(D_800A7CAC)($t5)
    /* AAD8 80009ED8 87AE00A0 */  lh         $t6, 0xA0($sp)
    /* AADC 80009EDC 3C06800A */  lui        $a2, %hi(D_800A7CA0)
    /* AAE0 80009EE0 24C67CA0 */  addiu      $a2, $a2, %lo(D_800A7CA0)
    /* AAE4 80009EE4 01CD1823 */  subu       $v1, $t6, $t5
  .L80009EE8:
    /* AAE8 80009EE8 3078003F */  andi       $t8, $v1, 0x3F
    /* AAEC 80009EEC AFB800B8 */  sw         $t8, 0xB8($sp)
  .L80009EF0:
    /* AAF0 80009EF0 8FAF00D4 */  lw         $t7, 0xD4($sp)
    /* AAF4 80009EF4 25EAFFFF */  addiu      $t2, $t7, -0x1
    /* AAF8 80009EF8 15E0FF03 */  bnez       $t7, .L80009B08
    /* AAFC 80009EFC AFAA00D4 */   sw        $t2, 0xD4($sp)
  .L80009F00:
    /* AB00 80009F00 8FA20110 */  lw         $v0, 0x110($sp)
    /* AB04 80009F04 8FA9010C */  lw         $t1, 0x10C($sp)
    /* AB08 80009F08 50400008 */  beql       $v0, $zero, .L80009F2C
    /* AB0C 80009F0C 24020001 */   addiu     $v0, $zero, 0x1
    /* AB10 80009F10 89210000 */  lwl        $at, 0x0($t1)
    /* AB14 80009F14 99210003 */  lwr        $at, 0x3($t1)
    /* AB18 80009F18 A8410000 */  swl        $at, 0x0($v0)
    /* AB1C 80009F1C B8410003 */  swr        $at, 0x3($v0)
    /* AB20 80009F20 95210004 */  lhu        $at, 0x4($t1)
    /* AB24 80009F24 A4410004 */  sh         $at, 0x4($v0)
    /* AB28 80009F28 24020001 */  addiu      $v0, $zero, 0x1
  .L80009F2C:
    /* AB2C 80009F2C 8FBF0044 */  lw         $ra, 0x44($sp)
    /* AB30 80009F30 8FB00020 */  lw         $s0, 0x20($sp)
    /* AB34 80009F34 8FB10024 */  lw         $s1, 0x24($sp)
    /* AB38 80009F38 8FB20028 */  lw         $s2, 0x28($sp)
    /* AB3C 80009F3C 8FB3002C */  lw         $s3, 0x2C($sp)
    /* AB40 80009F40 8FB40030 */  lw         $s4, 0x30($sp)
    /* AB44 80009F44 8FB50034 */  lw         $s5, 0x34($sp)
    /* AB48 80009F48 8FB60038 */  lw         $s6, 0x38($sp)
    /* AB4C 80009F4C 8FB7003C */  lw         $s7, 0x3C($sp)
    /* AB50 80009F50 8FBE0040 */  lw         $fp, 0x40($sp)
    /* AB54 80009F54 03E00008 */  jr         $ra
    /* AB58 80009F58 27BD0108 */   addiu     $sp, $sp, 0x108
endlabel voxWalkLine

/* Tries the four neighbours of a node. */
glabel voxPathExpandNode
    /* AB5C 80009F5C 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* AB60 80009F60 AFB0001C */  sw         $s0, 0x1C($sp)
    /* AB64 80009F64 00A08025 */  or         $s0, $a1, $zero
    /* AB68 80009F68 AFBF0024 */  sw         $ra, 0x24($sp)
    /* AB6C 80009F6C AFB10020 */  sw         $s1, 0x20($sp)
    /* AB70 80009F70 AFA40038 */  sw         $a0, 0x38($sp)
    /* AB74 80009F74 AFA60040 */  sw         $a2, 0x40($sp)
    /* AB78 80009F78 860F0000 */  lh         $t7, 0x0($s0)
    /* AB7C 80009F7C 96110008 */  lhu        $s1, 0x8($s0)
    /* AB80 80009F80 27AA0030 */  addiu      $t2, $sp, 0x30
    /* AB84 80009F84 A7AF0030 */  sh         $t7, 0x30($sp)
    /* AB88 80009F88 86180002 */  lh         $t8, 0x2($s0)
    /* AB8C 80009F8C 87A80030 */  lh         $t0, 0x30($sp)
    /* AB90 80009F90 26310001 */  addiu      $s1, $s1, 0x1
    /* AB94 80009F94 A7B80032 */  sh         $t8, 0x32($sp)
    /* AB98 80009F98 86190004 */  lh         $t9, 0x4($s0)
    /* AB9C 80009F9C 322EFFFF */  andi       $t6, $s1, 0xFFFF
    /* ABA0 80009FA0 25090002 */  addiu      $t1, $t0, 0x2
    /* ABA4 80009FA4 01C08825 */  or         $s1, $t6, $zero
    /* ABA8 80009FA8 A7A90030 */  sh         $t1, 0x30($sp)
    /* ABAC 80009FAC 31C7FFFF */  andi       $a3, $t6, 0xFFFF
    /* ABB0 80009FB0 AFAA0010 */  sw         $t2, 0x10($sp)
    /* ABB4 80009FB4 8FA40038 */  lw         $a0, 0x38($sp)
    /* ABB8 80009FB8 02002825 */  or         $a1, $s0, $zero
    /* ABBC 80009FBC 8FA60040 */  lw         $a2, 0x40($sp)
    /* ABC0 80009FC0 0C00281E */  jal        voxPathTryNeighbour
    /* ABC4 80009FC4 A7B90034 */   sh        $t9, 0x34($sp)
    /* ABC8 80009FC8 87AB0030 */  lh         $t3, 0x30($sp)
    /* ABCC 80009FCC 27AE0030 */  addiu      $t6, $sp, 0x30
    /* ABD0 80009FD0 8FA40038 */  lw         $a0, 0x38($sp)
    /* ABD4 80009FD4 256CFFFC */  addiu      $t4, $t3, -0x4
    /* ABD8 80009FD8 A7AC0030 */  sh         $t4, 0x30($sp)
    /* ABDC 80009FDC 860D0002 */  lh         $t5, 0x2($s0)
    /* ABE0 80009FE0 AFAE0010 */  sw         $t6, 0x10($sp)
    /* ABE4 80009FE4 02002825 */  or         $a1, $s0, $zero
    /* ABE8 80009FE8 8FA60040 */  lw         $a2, 0x40($sp)
    /* ABEC 80009FEC 3227FFFF */  andi       $a3, $s1, 0xFFFF
    /* ABF0 80009FF0 0C00281E */  jal        voxPathTryNeighbour
    /* ABF4 80009FF4 A7AD0032 */   sh        $t5, 0x32($sp)
    /* ABF8 80009FF8 87AF0030 */  lh         $t7, 0x30($sp)
    /* ABFC 80009FFC 87B90034 */  lh         $t9, 0x34($sp)
    /* AC00 8000A000 27AA0030 */  addiu      $t2, $sp, 0x30
    /* AC04 8000A004 25F80002 */  addiu      $t8, $t7, 0x2
    /* AC08 8000A008 27280002 */  addiu      $t0, $t9, 0x2
    /* AC0C 8000A00C A7B80030 */  sh         $t8, 0x30($sp)
    /* AC10 8000A010 A7A80034 */  sh         $t0, 0x34($sp)
    /* AC14 8000A014 86090002 */  lh         $t1, 0x2($s0)
    /* AC18 8000A018 AFAA0010 */  sw         $t2, 0x10($sp)
    /* AC1C 8000A01C 8FA40038 */  lw         $a0, 0x38($sp)
    /* AC20 8000A020 02002825 */  or         $a1, $s0, $zero
    /* AC24 8000A024 8FA60040 */  lw         $a2, 0x40($sp)
    /* AC28 8000A028 3227FFFF */  andi       $a3, $s1, 0xFFFF
    /* AC2C 8000A02C 0C00281E */  jal        voxPathTryNeighbour
    /* AC30 8000A030 A7A90032 */   sh        $t1, 0x32($sp)
    /* AC34 8000A034 87AB0034 */  lh         $t3, 0x34($sp)
    /* AC38 8000A038 27AE0030 */  addiu      $t6, $sp, 0x30
    /* AC3C 8000A03C 8FA40038 */  lw         $a0, 0x38($sp)
    /* AC40 8000A040 256CFFFC */  addiu      $t4, $t3, -0x4
    /* AC44 8000A044 A7AC0034 */  sh         $t4, 0x34($sp)
    /* AC48 8000A048 860D0002 */  lh         $t5, 0x2($s0)
    /* AC4C 8000A04C AFAE0010 */  sw         $t6, 0x10($sp)
    /* AC50 8000A050 02002825 */  or         $a1, $s0, $zero
    /* AC54 8000A054 8FA60040 */  lw         $a2, 0x40($sp)
    /* AC58 8000A058 3227FFFF */  andi       $a3, $s1, 0xFFFF
    /* AC5C 8000A05C 0C00281E */  jal        voxPathTryNeighbour
    /* AC60 8000A060 A7AD0032 */   sh        $t5, 0x32($sp)
    /* AC64 8000A064 8FBF0024 */  lw         $ra, 0x24($sp)
    /* AC68 8000A068 8FB0001C */  lw         $s0, 0x1C($sp)
    /* AC6C 8000A06C 8FB10020 */  lw         $s1, 0x20($sp)
    /* AC70 8000A070 03E00008 */  jr         $ra
    /* AC74 8000A074 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel voxPathExpandNode

/* Tests one neighbour cell, then adds it to the search or lowers its cost. */
glabel voxPathTryNeighbour
    /* AC78 8000A078 27BDFF58 */  addiu      $sp, $sp, -0xA8
    /* AC7C 8000A07C AFBF001C */  sw         $ra, 0x1C($sp)
    /* AC80 8000A080 AFA400A8 */  sw         $a0, 0xA8($sp)
    /* AC84 8000A084 AFA500AC */  sw         $a1, 0xAC($sp)
    /* AC88 8000A088 AFA600B0 */  sw         $a2, 0xB0($sp)
    /* AC8C 8000A08C AFA700B4 */  sw         $a3, 0xB4($sp)
    /* AC90 8000A090 8FAE00B8 */  lw         $t6, 0xB8($sp)
    /* AC94 8000A094 8FAF00A8 */  lw         $t7, 0xA8($sp)
    /* AC98 8000A098 85C20000 */  lh         $v0, 0x0($t6)
    /* AC9C 8000A09C 85F8000C */  lh         $t8, 0xC($t7)
    /* ACA0 8000A0A0 17020014 */  bne        $t8, $v0, .L8000A0F4
    /* ACA4 8000A0A4 00000000 */   nop
    /* ACA8 8000A0A8 85F90010 */  lh         $t9, 0x10($t7)
    /* ACAC 8000A0AC 85D80004 */  lh         $t8, 0x4($t6)
    /* ACB0 8000A0B0 01E02025 */  or         $a0, $t7, $zero
    /* ACB4 8000A0B4 01C02825 */  or         $a1, $t6, $zero
    /* ACB8 8000A0B8 1738000E */  bne        $t9, $t8, .L8000A0F4
    /* ACBC 8000A0BC 00000000 */   nop
    /* ACC0 8000A0C0 85F9001C */  lh         $t9, 0x1C($t7)
    /* ACC4 8000A0C4 97A600B6 */  lhu        $a2, 0xB6($sp)
    /* ACC8 8000A0C8 97A700B2 */  lhu        $a3, 0xB2($sp)
    /* ACCC 8000A0CC 0C002A6B */  jal        voxPathAddNode
    /* ACD0 8000A0D0 AFB90078 */   sw        $t9, 0x78($sp)
    /* ACD4 8000A0D4 8FA300A8 */  lw         $v1, 0xA8($sp)
    /* ACD8 8000A0D8 97A6007A */  lhu        $a2, 0x7A($sp)
    /* ACDC 8000A0DC 24070001 */  addiu      $a3, $zero, 0x1
    /* ACE0 8000A0E0 8C640004 */  lw         $a0, 0x4($v1)
    /* ACE4 8000A0E4 0C002A03 */  jal        voxQueueInsert
    /* ACE8 8000A0E8 2465001E */   addiu     $a1, $v1, 0x1E
    /* ACEC 8000A0EC 8FB800B8 */  lw         $t8, 0xB8($sp)
    /* ACF0 8000A0F0 87020000 */  lh         $v0, 0x0($t8)
  .L8000A0F4:
    /* ACF4 8000A0F4 3C05800A */  lui        $a1, %hi(D_800A7CA0)
    /* ACF8 8000A0F8 24A57CA0 */  addiu      $a1, $a1, %lo(D_800A7CA0)
    /* ACFC 8000A0FC 8CB90008 */  lw         $t9, 0x8($a1)
    /* AD00 8000A100 8FAF00B8 */  lw         $t7, 0xB8($sp)
    /* AD04 8000A104 8CB8000C */  lw         $t8, 0xC($a1)
    /* AD08 8000A108 00591823 */  subu       $v1, $v0, $t9
    /* AD0C 8000A10C 85EE0004 */  lh         $t6, 0x4($t7)
    /* AD10 8000A110 0003C983 */  sra        $t9, $v1, 6
    /* AD14 8000A114 17200004 */  bnez       $t9, .L8000A128
    /* AD18 8000A118 01D82023 */   subu      $a0, $t6, $t8
    /* AD1C 8000A11C 00047983 */  sra        $t7, $a0, 6
    /* AD20 8000A120 51E0000D */  beql       $t7, $zero, .L8000A158
    /* AD24 8000A124 8CAA0010 */   lw        $t2, 0x10($a1)
  .L8000A128:
    /* AD28 8000A128 0C001DDE */  jal        voxFindMap
    /* AD2C 8000A12C 8FA400B8 */   lw        $a0, 0xB8($sp)
    /* AD30 8000A130 8FAE00B8 */  lw         $t6, 0xB8($sp)
    /* AD34 8000A134 3C05800A */  lui        $a1, %hi(D_800A7CA0)
    /* AD38 8000A138 24A57CA0 */  addiu      $a1, $a1, %lo(D_800A7CA0)
    /* AD3C 8000A13C 8CB90008 */  lw         $t9, 0x8($a1)
    /* AD40 8000A140 85D80000 */  lh         $t8, 0x0($t6)
    /* AD44 8000A144 85CF0004 */  lh         $t7, 0x4($t6)
    /* AD48 8000A148 03191823 */  subu       $v1, $t8, $t9
    /* AD4C 8000A14C 8CB8000C */  lw         $t8, 0xC($a1)
    /* AD50 8000A150 01F82023 */  subu       $a0, $t7, $t8
    /* AD54 8000A154 8CAA0010 */  lw         $t2, 0x10($a1)
  .L8000A158:
    /* AD58 8000A158 3079003F */  andi       $t9, $v1, 0x3F
    /* AD5C 8000A15C 308E003F */  andi       $t6, $a0, 0x3F
    /* AD60 8000A160 03201825 */  or         $v1, $t9, $zero
    /* AD64 8000A164 11400132 */  beqz       $t2, .L8000A630
    /* AD68 8000A168 01C02025 */   or        $a0, $t6, $zero
    /* AD6C 8000A16C 33220003 */  andi       $v0, $t9, 0x3
    /* AD70 8000A170 0002C040 */  sll        $t8, $v0, 1
    /* AD74 8000A174 27190002 */  addiu      $t9, $t8, 0x2
    /* AD78 8000A178 03001025 */  or         $v0, $t8, $zero
    /* AD7C 8000A17C AFB90088 */  sw         $t9, 0x88($sp)
    /* AD80 8000A180 0004C083 */  sra        $t8, $a0, 2
    /* AD84 8000A184 0003C883 */  sra        $t9, $v1, 2
    /* AD88 8000A188 31C50003 */  andi       $a1, $t6, 0x3
    /* AD8C 8000A18C AFB8002C */  sw         $t8, 0x2C($sp)
    /* AD90 8000A190 00187840 */  sll        $t7, $t8, 1
    /* AD94 8000A194 24AE0001 */  addiu      $t6, $a1, 0x1
    /* AD98 8000A198 0019C0C3 */  sra        $t8, $t9, 3
    /* AD9C 8000A19C AFAE0080 */  sw         $t6, 0x80($sp)
    /* ADA0 8000A1A0 00004825 */  or         $t1, $zero, $zero
    /* ADA4 8000A1A4 01F86021 */  addu       $t4, $t7, $t8
    /* ADA8 8000A1A8 AFA5007C */  sw         $a1, 0x7C($sp)
    /* ADAC 8000A1AC AFB90030 */  sw         $t9, 0x30($sp)
    /* ADB0 8000A1B0 332B0007 */  andi       $t3, $t9, 0x7
    /* ADB4 8000A1B4 AFA20084 */  sw         $v0, 0x84($sp)
    /* ADB8 8000A1B8 27A8003C */  addiu      $t0, $sp, 0x3C
  .L8000A1BC:
    /* ADBC 8000A1BC 8FAE00B8 */  lw         $t6, 0xB8($sp)
    /* ADC0 8000A1C0 8D430004 */  lw         $v1, 0x4($t2)
    /* ADC4 8000A1C4 8FA70030 */  lw         $a3, 0x30($sp)
    /* ADC8 8000A1C8 85D90002 */  lh         $t9, 0x2($t6)
    /* ADCC 8000A1CC 03291021 */  addu       $v0, $t9, $t1
    /* ADD0 8000A1D0 2442FFFF */  addiu      $v0, $v0, -0x1
    /* ADD4 8000A1D4 0043082A */  slt        $at, $v0, $v1
    /* ADD8 8000A1D8 50200004 */  beql       $at, $zero, .L8000A1EC
    /* ADDC 8000A1DC 8D44000C */   lw        $a0, 0xC($t2)
    /* ADE0 8000A1E0 10000008 */  b          .L8000A204
    /* ADE4 8000A1E4 00001025 */   or        $v0, $zero, $zero
    /* ADE8 8000A1E8 8D44000C */  lw         $a0, 0xC($t2)
  .L8000A1EC:
    /* ADEC 8000A1EC 0044082A */  slt        $at, $v0, $a0
    /* ADF0 8000A1F0 14200004 */  bnez       $at, .L8000A204
    /* ADF4 8000A1F4 00431023 */   subu      $v0, $v0, $v1
    /* ADF8 8000A1F8 00831023 */  subu       $v0, $a0, $v1
    /* ADFC 8000A1FC 10000001 */  b          .L8000A204
    /* AE00 8000A200 2442FFFF */   addiu     $v0, $v0, -0x1
  .L8000A204:
    /* AE04 8000A204 8D460024 */  lw         $a2, 0x24($t2)
    /* AE08 8000A208 00027940 */  sll        $t7, $v0, 5
    /* AE0C 8000A20C 01ECC025 */  or         $t8, $t7, $t4
    /* AE10 8000A210 00D87021 */  addu       $t6, $a2, $t8
    /* AE14 8000A214 91C40000 */  lbu        $a0, 0x0($t6)
    /* AE18 8000A218 0164C807 */  srav       $t9, $a0, $t3
    /* AE1C 8000A21C 332F0001 */  andi       $t7, $t9, 0x1
    /* AE20 8000A220 51E00029 */  beql       $t7, $zero, .L8000A2C8
    /* AE24 8000A224 A1000000 */   sb        $zero, 0x0($t0)
    /* AE28 8000A228 8D44001C */  lw         $a0, 0x1C($t2)
    /* AE2C 8000A22C 8D450014 */  lw         $a1, 0x14($t2)
    /* AE30 8000A230 8FB8002C */  lw         $t8, 0x2C($sp)
    /* AE34 8000A234 AFAC0020 */  sw         $t4, 0x20($sp)
    /* AE38 8000A238 AFAB0028 */  sw         $t3, 0x28($sp)
    /* AE3C 8000A23C AFAA0054 */  sw         $t2, 0x54($sp)
    /* AE40 8000A240 AFA9006C */  sw         $t1, 0x6C($sp)
    /* AE44 8000A244 AFA80024 */  sw         $t0, 0x24($sp)
    /* AE48 8000A248 AFA20010 */  sw         $v0, 0x10($sp)
    /* AE4C 8000A24C 0C001F42 */  jal        voxGetCellData
    /* AE50 8000A250 AFB80014 */   sw        $t8, 0x14($sp)
    /* AE54 8000A254 8FAE007C */  lw         $t6, 0x7C($sp)
    /* AE58 8000A258 8FAF0084 */  lw         $t7, 0x84($sp)
    /* AE5C 8000A25C 8FA80024 */  lw         $t0, 0x24($sp)
    /* AE60 8000A260 01C2C821 */  addu       $t9, $t6, $v0
    /* AE64 8000A264 93240000 */  lbu        $a0, 0x0($t9)
    /* AE68 8000A268 8FA9006C */  lw         $t1, 0x6C($sp)
    /* AE6C 8000A26C 8FAA0054 */  lw         $t2, 0x54($sp)
    /* AE70 8000A270 01E4C007 */  srav       $t8, $a0, $t7
    /* AE74 8000A274 8FAB0028 */  lw         $t3, 0x28($sp)
    /* AE78 8000A278 8FAC0020 */  lw         $t4, 0x20($sp)
    /* AE7C 8000A27C 330E0003 */  andi       $t6, $t8, 0x3
    /* AE80 8000A280 A10E0000 */  sb         $t6, 0x0($t0)
    /* AE84 8000A284 8FB90088 */  lw         $t9, 0x88($sp)
    /* AE88 8000A288 03247807 */  srav       $t7, $a0, $t9
    /* AE8C 8000A28C 31F80003 */  andi       $t8, $t7, 0x3
    /* AE90 8000A290 A1180001 */  sb         $t8, 0x1($t0)
    /* AE94 8000A294 8FAE0080 */  lw         $t6, 0x80($sp)
    /* AE98 8000A298 8FAF0084 */  lw         $t7, 0x84($sp)
    /* AE9C 8000A29C 01C2C821 */  addu       $t9, $t6, $v0
    /* AEA0 8000A2A0 93240000 */  lbu        $a0, 0x0($t9)
    /* AEA4 8000A2A4 01E4C007 */  srav       $t8, $a0, $t7
    /* AEA8 8000A2A8 330E0003 */  andi       $t6, $t8, 0x3
    /* AEAC 8000A2AC A10E0002 */  sb         $t6, 0x2($t0)
    /* AEB0 8000A2B0 8FB90088 */  lw         $t9, 0x88($sp)
    /* AEB4 8000A2B4 03247807 */  srav       $t7, $a0, $t9
    /* AEB8 8000A2B8 31F80003 */  andi       $t8, $t7, 0x3
    /* AEBC 8000A2BC 10000005 */  b          .L8000A2D4
    /* AEC0 8000A2C0 A1180003 */   sb        $t8, 0x3($t0)
    /* AEC4 8000A2C4 A1000000 */  sb         $zero, 0x0($t0)
  .L8000A2C8:
    /* AEC8 8000A2C8 A1000001 */  sb         $zero, 0x1($t0)
    /* AECC 8000A2CC A1000002 */  sb         $zero, 0x2($t0)
    /* AED0 8000A2D0 A1000003 */  sb         $zero, 0x3($t0)
  .L8000A2D4:
    /* AED4 8000A2D4 25290001 */  addiu      $t1, $t1, 0x1
    /* AED8 8000A2D8 29210003 */  slti       $at, $t1, 0x3
    /* AEDC 8000A2DC 1420FFB7 */  bnez       $at, .L8000A1BC
    /* AEE0 8000A2E0 25080004 */   addiu     $t0, $t0, 0x4
    /* AEE4 8000A2E4 8FAE00A8 */  lw         $t6, 0xA8($sp)
    /* AEE8 8000A2E8 93AF0040 */  lbu        $t7, 0x40($sp)
    /* AEEC 8000A2EC 24090001 */  addiu      $t1, $zero, 0x1
    /* AEF0 8000A2F0 91D90026 */  lbu        $t9, 0x26($t6)
    /* AEF4 8000A2F4 8FAA0098 */  lw         $t2, 0x98($sp)
    /* AEF8 8000A2F8 27AD0040 */  addiu      $t5, $sp, 0x40
    /* AEFC 8000A2FC 13200010 */  beqz       $t9, .L8000A340
    /* AF00 8000A300 31F80002 */   andi      $t8, $t7, 0x2
    /* AF04 8000A304 1700000A */  bnez       $t8, .L8000A330
    /* AF08 8000A308 2409FFFF */   addiu     $t1, $zero, -0x1
    /* AF0C 8000A30C 93AE0041 */  lbu        $t6, 0x41($sp)
    /* AF10 8000A310 93AF0042 */  lbu        $t7, 0x42($sp)
    /* AF14 8000A314 31D90002 */  andi       $t9, $t6, 0x2
    /* AF18 8000A318 17200005 */  bnez       $t9, .L8000A330
    /* AF1C 8000A31C 31F80002 */   andi      $t8, $t7, 0x2
    /* AF20 8000A320 17000003 */  bnez       $t8, .L8000A330
    /* AF24 8000A324 93AE0043 */   lbu       $t6, 0x43($sp)
    /* AF28 8000A328 31D90002 */  andi       $t9, $t6, 0x2
    /* AF2C 8000A32C 13200002 */  beqz       $t9, .L8000A338
  .L8000A330:
    /* AF30 8000A330 240A0001 */   addiu     $t2, $zero, 0x1
    /* AF34 8000A334 AFAA0098 */  sw         $t2, 0x98($sp)
  .L8000A338:
    /* AF38 8000A338 10000001 */  b          .L8000A340
    /* AF3C 8000A33C 8FAA0098 */   lw        $t2, 0x98($sp)
  .L8000A340:
    /* AF40 8000A340 0520005D */  bltz       $t1, .L8000A4B8
    /* AF44 8000A344 27AC0044 */   addiu     $t4, $sp, 0x44
    /* AF48 8000A348 27A7003C */  addiu      $a3, $sp, 0x3C
    /* AF4C 8000A34C 00097880 */  sll        $t7, $t1, 2
  .L8000A350:
    /* AF50 8000A350 00EF4021 */  addu       $t0, $a3, $t7
    /* AF54 8000A354 91180000 */  lbu        $t8, 0x0($t0)
    /* AF58 8000A358 25260001 */  addiu      $a2, $t1, 0x1
    /* AF5C 8000A35C 00005025 */  or         $t2, $zero, $zero
    /* AF60 8000A360 330E0002 */  andi       $t6, $t8, 0x2
    /* AF64 8000A364 15C0000D */  bnez       $t6, .L8000A39C
    /* AF68 8000A368 01205825 */   or        $t3, $t1, $zero
    /* AF6C 8000A36C 91190001 */  lbu        $t9, 0x1($t0)
    /* AF70 8000A370 332F0002 */  andi       $t7, $t9, 0x2
    /* AF74 8000A374 55E0000A */  bnel       $t7, $zero, .L8000A3A0
    /* AF78 8000A378 240A0001 */   addiu     $t2, $zero, 0x1
    /* AF7C 8000A37C 91180002 */  lbu        $t8, 0x2($t0)
    /* AF80 8000A380 330E0002 */  andi       $t6, $t8, 0x2
    /* AF84 8000A384 55C00006 */  bnel       $t6, $zero, .L8000A3A0
    /* AF88 8000A388 240A0001 */   addiu     $t2, $zero, 0x1
    /* AF8C 8000A38C 91190003 */  lbu        $t9, 0x3($t0)
    /* AF90 8000A390 332F0002 */  andi       $t7, $t9, 0x2
    /* AF94 8000A394 11E00003 */  beqz       $t7, .L8000A3A4
    /* AF98 8000A398 00000000 */   nop
  .L8000A39C:
    /* AF9C 8000A39C 240A0001 */  addiu      $t2, $zero, 0x1
  .L8000A3A0:
    /* AFA0 8000A3A0 00004825 */  or         $t1, $zero, $zero
  .L8000A3A4:
    /* AFA4 8000A3A4 15400014 */  bnez       $t2, .L8000A3F8
    /* AFA8 8000A3A8 0006C080 */   sll       $t8, $a2, 2
    /* AFAC 8000A3AC 00F81021 */  addu       $v0, $a3, $t8
    /* AFB0 8000A3B0 904E0000 */  lbu        $t6, 0x0($v0)
    /* AFB4 8000A3B4 31D90002 */  andi       $t9, $t6, 0x2
    /* AFB8 8000A3B8 5720000E */  bnel       $t9, $zero, .L8000A3F4
    /* AFBC 8000A3BC 240A0001 */   addiu     $t2, $zero, 0x1
    /* AFC0 8000A3C0 904F0001 */  lbu        $t7, 0x1($v0)
    /* AFC4 8000A3C4 31F80002 */  andi       $t8, $t7, 0x2
    /* AFC8 8000A3C8 5700000A */  bnel       $t8, $zero, .L8000A3F4
    /* AFCC 8000A3CC 240A0001 */   addiu     $t2, $zero, 0x1
    /* AFD0 8000A3D0 904E0002 */  lbu        $t6, 0x2($v0)
    /* AFD4 8000A3D4 31D90002 */  andi       $t9, $t6, 0x2
    /* AFD8 8000A3D8 57200006 */  bnel       $t9, $zero, .L8000A3F4
    /* AFDC 8000A3DC 240A0001 */   addiu     $t2, $zero, 0x1
    /* AFE0 8000A3E0 904F0003 */  lbu        $t7, 0x3($v0)
    /* AFE4 8000A3E4 31F80002 */  andi       $t8, $t7, 0x2
    /* AFE8 8000A3E8 13000003 */  beqz       $t8, .L8000A3F8
    /* AFEC 8000A3EC 00000000 */   nop
    /* AFF0 8000A3F0 240A0001 */  addiu      $t2, $zero, 0x1
  .L8000A3F4:
    /* AFF4 8000A3F4 00004825 */  or         $t1, $zero, $zero
  .L8000A3F8:
    /* AFF8 8000A3F8 1540002B */  bnez       $t2, .L8000A4A8
    /* AFFC 8000A3FC 00097080 */   sll       $t6, $t1, 2
    /* B000 8000A400 0006C880 */  sll        $t9, $a2, 2
    /* B004 8000A404 00EE1821 */  addu       $v1, $a3, $t6
    /* B008 8000A408 00F91021 */  addu       $v0, $a3, $t9
    /* B00C 8000A40C 90650000 */  lbu        $a1, 0x0($v1)
    /* B010 8000A410 90440000 */  lbu        $a0, 0x0($v0)
    /* B014 8000A414 90580001 */  lbu        $t8, 0x1($v0)
    /* B018 8000A418 906F0001 */  lbu        $t7, 0x1($v1)
    /* B01C 8000A41C 90590002 */  lbu        $t9, 0x2($v0)
    /* B020 8000A420 906E0002 */  lbu        $t6, 0x2($v1)
    /* B024 8000A424 00982021 */  addu       $a0, $a0, $t8
    /* B028 8000A428 00AF2821 */  addu       $a1, $a1, $t7
    /* B02C 8000A42C 906F0003 */  lbu        $t7, 0x3($v1)
    /* B030 8000A430 90580003 */  lbu        $t8, 0x3($v0)
    /* B034 8000A434 00992021 */  addu       $a0, $a0, $t9
    /* B038 8000A438 00AE2821 */  addu       $a1, $a1, $t6
    /* B03C 8000A43C 00AF2821 */  addu       $a1, $a1, $t7
    /* B040 8000A440 144C0005 */  bne        $v0, $t4, .L8000A458
    /* B044 8000A444 00982021 */   addu      $a0, $a0, $t8
    /* B048 8000A448 14800003 */  bnez       $a0, .L8000A458
    /* B04C 8000A44C 00000000 */   nop
    /* B050 8000A450 10000015 */  b          .L8000A4A8
    /* B054 8000A454 240A0001 */   addiu     $t2, $zero, 0x1
  .L8000A458:
    /* B058 8000A458 144D0008 */  bne        $v0, $t5, .L8000A47C
    /* B05C 8000A45C 0085082A */   slt       $at, $a0, $a1
    /* B060 8000A460 00A4082A */  slt        $at, $a1, $a0
    /* B064 8000A464 14200003 */  bnez       $at, .L8000A474
    /* B068 8000A468 00000000 */   nop
    /* B06C 8000A46C 10000008 */  b          .L8000A490
    /* B070 8000A470 256BFFFF */   addiu     $t3, $t3, -0x1
  .L8000A474:
    /* B074 8000A474 10000006 */  b          .L8000A490
    /* B078 8000A478 00802825 */   or        $a1, $a0, $zero
  .L8000A47C:
    /* B07C 8000A47C 50200004 */  beql       $at, $zero, .L8000A490
    /* B080 8000A480 00802825 */   or        $a1, $a0, $zero
    /* B084 8000A484 10000002 */  b          .L8000A490
    /* B088 8000A488 256BFFFF */   addiu     $t3, $t3, -0x1
    /* B08C 8000A48C 00802825 */  or         $a1, $a0, $zero
  .L8000A490:
    /* B090 8000A490 28A10002 */  slti       $at, $a1, 0x2
    /* B094 8000A494 50200004 */  beql       $at, $zero, .L8000A4A8
    /* B098 8000A498 00004825 */   or        $t1, $zero, $zero
    /* B09C 8000A49C 10000002 */  b          .L8000A4A8
    /* B0A0 8000A4A0 240A0001 */   addiu     $t2, $zero, 0x1
    /* B0A4 8000A4A4 00004825 */  or         $t1, $zero, $zero
  .L8000A4A8:
    /* B0A8 8000A4A8 2529FFFF */  addiu      $t1, $t1, -0x1
    /* B0AC 8000A4AC 0523FFA8 */  bgezl      $t1, .L8000A350
    /* B0B0 8000A4B0 00097880 */   sll       $t7, $t1, 2
    /* B0B4 8000A4B4 AFAB0070 */  sw         $t3, 0x70($sp)
  .L8000A4B8:
    /* B0B8 8000A4B8 1540005D */  bnez       $t2, .L8000A630
    /* B0BC 8000A4BC 8FAB0070 */   lw        $t3, 0x70($sp)
    /* B0C0 8000A4C0 8FAE00B8 */  lw         $t6, 0xB8($sp)
    /* B0C4 8000A4C4 27A7009C */  addiu      $a3, $sp, 0x9C
    /* B0C8 8000A4C8 85D90002 */  lh         $t9, 0x2($t6)
    /* B0CC 8000A4CC 85C50000 */  lh         $a1, 0x0($t6)
    /* B0D0 8000A4D0 85C60004 */  lh         $a2, 0x4($t6)
    /* B0D4 8000A4D4 032B7821 */  addu       $t7, $t9, $t3
    /* B0D8 8000A4D8 A5CF0002 */  sh         $t7, 0x2($t6)
    /* B0DC 8000A4DC 0C002AC6 */  jal        voxPathFindNode
    /* B0E0 8000A4E0 8FA400A8 */   lw        $a0, 0xA8($sp)
    /* B0E4 8000A4E4 0440001D */  bltz       $v0, .L8000A55C
    /* B0E8 8000A4E8 00404025 */   or        $t0, $v0, $zero
    /* B0EC 8000A4EC 8FB8009C */  lw         $t8, 0x9C($sp)
    /* B0F0 8000A4F0 000270C0 */  sll        $t6, $v0, 3
    /* B0F4 8000A4F4 01C27023 */  subu       $t6, $t6, $v0
    /* B0F8 8000A4F8 17000018 */  bnez       $t8, .L8000A55C
    /* B0FC 8000A4FC 8FB900A8 */   lw        $t9, 0xA8($sp)
    /* B100 8000A500 8F2F0000 */  lw         $t7, 0x0($t9)
    /* B104 8000A504 000E7040 */  sll        $t6, $t6, 1
    /* B108 8000A508 97B800B6 */  lhu        $t8, 0xB6($sp)
    /* B10C 8000A50C 01EE1821 */  addu       $v1, $t7, $t6
    /* B110 8000A510 94790008 */  lhu        $t9, 0x8($v1)
    /* B114 8000A514 8FAF00B0 */  lw         $t7, 0xB0($sp)
    /* B118 8000A518 0319082A */  slt        $at, $t8, $t9
    /* B11C 8000A51C 50200045 */  beql       $at, $zero, .L8000A634
    /* B120 8000A520 8FBF001C */   lw        $ra, 0x1C($sp)
    /* B124 8000A524 A06F000A */  sb         $t7, 0xA($v1)
    /* B128 8000A528 97AF00B6 */  lhu        $t7, 0xB6($sp)
    /* B12C 8000A52C 94790006 */  lhu        $t9, 0x6($v1)
    /* B130 8000A530 3106FFFF */  andi       $a2, $t0, 0xFFFF
    /* B134 8000A534 A46F0008 */  sh         $t7, 0x8($v1)
    /* B138 8000A538 8FB800A8 */  lw         $t8, 0xA8($sp)
    /* B13C 8000A53C 032F3821 */  addu       $a3, $t9, $t7
    /* B140 8000A540 30EEFFFF */  andi       $t6, $a3, 0xFFFF
    /* B144 8000A544 01C03825 */  or         $a3, $t6, $zero
    /* B148 8000A548 8F040004 */  lw         $a0, 0x4($t8)
    /* B14C 8000A54C 0C002A21 */  jal        voxQueueChange
    /* B150 8000A550 8705001E */   lh        $a1, 0x1E($t8)
    /* B154 8000A554 10000037 */  b          .L8000A634
    /* B158 8000A558 8FBF001C */   lw        $ra, 0x1C($sp)
  .L8000A55C:
    /* B15C 8000A55C 04410034 */  bgez       $v0, .L8000A630
    /* B160 8000A560 8FA400A8 */   lw        $a0, 0xA8($sp)
    /* B164 8000A564 8499001C */  lh         $t9, 0x1C($a0)
    /* B168 8000A568 8FA500B8 */  lw         $a1, 0xB8($sp)
    /* B16C 8000A56C 97A600B6 */  lhu        $a2, 0xB6($sp)
    /* B170 8000A570 97A700B2 */  lhu        $a3, 0xB2($sp)
    /* B174 8000A574 0C002A6B */  jal        voxPathAddNode
    /* B178 8000A578 AFB90078 */   sw        $t9, 0x78($sp)
    /* B17C 8000A57C 1040002C */  beqz       $v0, .L8000A630
    /* B180 8000A580 00401825 */   or        $v1, $v0, $zero
    /* B184 8000A584 8FAF00A8 */  lw         $t7, 0xA8($sp)
    /* B188 8000A588 94440006 */  lhu        $a0, 0x6($v0)
    /* B18C 8000A58C 85E50024 */  lh         $a1, 0x24($t7)
    /* B190 8000A590 8FAF00A8 */  lw         $t7, 0xA8($sp)
    /* B194 8000A594 00A4082A */  slt        $at, $a1, $a0
    /* B198 8000A598 10200017 */  beqz       $at, .L8000A5F8
    /* B19C 8000A59C 25F9001E */   addiu     $t9, $t7, 0x1E
    /* B1A0 8000A5A0 8FA400B8 */  lw         $a0, 0xB8($sp)
    /* B1A4 8000A5A4 0C002990 */  jal        voxPathCellAllowed
    /* B1A8 8000A5A8 AFA20050 */   sw        $v0, 0x50($sp)
    /* B1AC 8000A5AC 14400006 */  bnez       $v0, .L8000A5C8
    /* B1B0 8000A5B0 8FA30050 */   lw        $v1, 0x50($sp)
    /* B1B4 8000A5B4 8FAE00A8 */  lw         $t6, 0xA8($sp)
    /* B1B8 8000A5B8 85D9001C */  lh         $t9, 0x1C($t6)
    /* B1BC 8000A5BC 2738FFFF */  addiu      $t8, $t9, -0x1
    /* B1C0 8000A5C0 1000001B */  b          .L8000A630
    /* B1C4 8000A5C4 A5D8001C */   sh        $t8, 0x1C($t6)
  .L8000A5C8:
    /* B1C8 8000A5C8 94790006 */  lhu        $t9, 0x6($v1)
    /* B1CC 8000A5CC 94780008 */  lhu        $t8, 0x8($v1)
    /* B1D0 8000A5D0 8FAF00A8 */  lw         $t7, 0xA8($sp)
    /* B1D4 8000A5D4 97A6007A */  lhu        $a2, 0x7A($sp)
    /* B1D8 8000A5D8 03383821 */  addu       $a3, $t9, $t8
    /* B1DC 8000A5DC 30EEFFFF */  andi       $t6, $a3, 0xFFFF
    /* B1E0 8000A5E0 01C03825 */  or         $a3, $t6, $zero
    /* B1E4 8000A5E4 8DE40004 */  lw         $a0, 0x4($t7)
    /* B1E8 8000A5E8 0C002A03 */  jal        voxQueueInsert
    /* B1EC 8000A5EC 25E5001E */   addiu     $a1, $t7, 0x1E
    /* B1F0 8000A5F0 10000010 */  b          .L8000A634
    /* B1F4 8000A5F4 8FBF001C */   lw        $ra, 0x1C($sp)
  .L8000A5F8:
    /* B1F8 8000A5F8 0085082A */  slt        $at, $a0, $a1
    /* B1FC 8000A5FC 10200002 */  beqz       $at, .L8000A608
    /* B200 8000A600 AFB90038 */   sw        $t9, 0x38($sp)
    /* B204 8000A604 A5E40024 */  sh         $a0, 0x24($t7)
  .L8000A608:
    /* B208 8000A608 946E0006 */  lhu        $t6, 0x6($v1)
    /* B20C 8000A60C 94790008 */  lhu        $t9, 0x8($v1)
    /* B210 8000A610 8FB800A8 */  lw         $t8, 0xA8($sp)
    /* B214 8000A614 8FA50038 */  lw         $a1, 0x38($sp)
    /* B218 8000A618 01D93821 */  addu       $a3, $t6, $t9
    /* B21C 8000A61C 30EFFFFF */  andi       $t7, $a3, 0xFFFF
    /* B220 8000A620 01E03825 */  or         $a3, $t7, $zero
    /* B224 8000A624 97A6007A */  lhu        $a2, 0x7A($sp)
    /* B228 8000A628 0C002A03 */  jal        voxQueueInsert
    /* B22C 8000A62C 8F040004 */   lw        $a0, 0x4($t8)
  .L8000A630:
    /* B230 8000A630 8FBF001C */  lw         $ra, 0x1C($sp)
  .L8000A634:
    /* B234 8000A634 27BD00A8 */  addiu      $sp, $sp, 0xA8
    /* B238 8000A638 03E00008 */  jr         $ra
    /* B23C 8000A63C 00000000 */   nop
endlabel voxPathTryNeighbour

/* always 1; asked by voxPathTryNeighbour for each cell */
glabel voxPathCellAllowed
    /* B240 8000A640 AFA40000 */  sw         $a0, 0x0($sp)
    /* B244 8000A644 24020001 */  addiu      $v0, $zero, 0x1
    /* B248 8000A648 03E00008 */  jr         $ra
    /* B24C 8000A64C 00000000 */   nop
endlabel voxPathCellAllowed

/* Empties the node list and the queue. */
glabel voxPathClear
    /* B250 8000A650 A480001E */  sh         $zero, 0x1E($a0)
    /* B254 8000A654 A480001C */  sh         $zero, 0x1C($a0)
    /* B258 8000A658 00001825 */  or         $v1, $zero, $zero
    /* B25C 8000A65C 00002825 */  or         $a1, $zero, $zero
    /* B260 8000A660 24020AF0 */  addiu      $v0, $zero, 0xAF0
  .L8000A664:
    /* B264 8000A664 8C8E0004 */  lw         $t6, 0x4($a0)
    /* B268 8000A668 01C37821 */  addu       $t7, $t6, $v1
    /* B26C 8000A66C A5E00000 */  sh         $zero, 0x0($t7)
    /* B270 8000A670 8C980000 */  lw         $t8, 0x0($a0)
    /* B274 8000A674 0305C821 */  addu       $t9, $t8, $a1
    /* B278 8000A678 A320000C */  sb         $zero, 0xC($t9)
    /* B27C 8000A67C 8C880004 */  lw         $t0, 0x4($a0)
    /* B280 8000A680 01034821 */  addu       $t1, $t0, $v1
    /* B284 8000A684 A5200004 */  sh         $zero, 0x4($t1)
    /* B288 8000A688 8C8A0000 */  lw         $t2, 0x0($a0)
    /* B28C 8000A68C 01455821 */  addu       $t3, $t2, $a1
    /* B290 8000A690 A160001A */  sb         $zero, 0x1A($t3)
    /* B294 8000A694 8C8C0004 */  lw         $t4, 0x4($a0)
    /* B298 8000A698 01836821 */  addu       $t5, $t4, $v1
    /* B29C 8000A69C A5A00008 */  sh         $zero, 0x8($t5)
    /* B2A0 8000A6A0 8C8E0000 */  lw         $t6, 0x0($a0)
    /* B2A4 8000A6A4 01C57821 */  addu       $t7, $t6, $a1
    /* B2A8 8000A6A8 A1E00028 */  sb         $zero, 0x28($t7)
    /* B2AC 8000A6AC 8C980004 */  lw         $t8, 0x4($a0)
    /* B2B0 8000A6B0 0303C821 */  addu       $t9, $t8, $v1
    /* B2B4 8000A6B4 A720000C */  sh         $zero, 0xC($t9)
    /* B2B8 8000A6B8 8C880000 */  lw         $t0, 0x0($a0)
    /* B2BC 8000A6BC 24630010 */  addiu      $v1, $v1, 0x10
    /* B2C0 8000A6C0 01054821 */  addu       $t1, $t0, $a1
    /* B2C4 8000A6C4 24A50038 */  addiu      $a1, $a1, 0x38
    /* B2C8 8000A6C8 14A2FFE6 */  bne        $a1, $v0, .L8000A664
    /* B2CC 8000A6CC A1200036 */   sb        $zero, 0x36($t1)
    /* B2D0 8000A6D0 03E00008 */  jr         $ra
    /* B2D4 8000A6D4 00000000 */   nop
endlabel voxPathClear

/* Moves an entry of the priority queue up. */
glabel voxQueueSiftUp
    /* B2D8 8000A6D8 00057080 */  sll        $t6, $a1, 2
    /* B2DC 8000A6DC 008E1821 */  addu       $v1, $a0, $t6
    /* B2E0 8000A6E0 00054043 */  sra        $t0, $a1, 1
    /* B2E4 8000A6E4 94620000 */  lhu        $v0, 0x0($v1)
    /* B2E8 8000A6E8 94660002 */  lhu        $a2, 0x2($v1)
    /* B2EC 8000A6EC 340FFFFF */  ori        $t7, $zero, 0xFFFF
    /* B2F0 8000A6F0 0008C080 */  sll        $t8, $t0, 2
    /* B2F4 8000A6F4 A48F0000 */  sh         $t7, 0x0($a0)
    /* B2F8 8000A6F8 0098C821 */  addu       $t9, $a0, $t8
    /* B2FC 8000A6FC 972A0000 */  lhu        $t2, 0x0($t9)
    /* B300 8000A700 01003825 */  or         $a3, $t0, $zero
    /* B304 8000A704 00085880 */  sll        $t3, $t0, 2
    /* B308 8000A708 004A082A */  slt        $at, $v0, $t2
    /* B30C 8000A70C 14200013 */  bnez       $at, .L8000A75C
    /* B310 8000A710 00404825 */   or        $t1, $v0, $zero
    /* B314 8000A714 008B4021 */  addu       $t0, $a0, $t3
    /* B318 8000A718 950D0002 */  lhu        $t5, 0x2($t0)
  .L8000A71C:
    /* B31C 8000A71C 00056080 */  sll        $t4, $a1, 2
    /* B320 8000A720 008C1821 */  addu       $v1, $a0, $t4
    /* B324 8000A724 A46D0002 */  sh         $t5, 0x2($v1)
    /* B328 8000A728 950E0000 */  lhu        $t6, 0x0($t0)
    /* B32C 8000A72C 00077843 */  sra        $t7, $a3, 1
    /* B330 8000A730 000FC080 */  sll        $t8, $t7, 2
    /* B334 8000A734 00984021 */  addu       $t0, $a0, $t8
    /* B338 8000A738 A46E0000 */  sh         $t6, 0x0($v1)
    /* B33C 8000A73C 95190000 */  lhu        $t9, 0x0($t0)
    /* B340 8000A740 00E02825 */  or         $a1, $a3, $zero
    /* B344 8000A744 01E03825 */  or         $a3, $t7, $zero
    /* B348 8000A748 0139082A */  slt        $at, $t1, $t9
    /* B34C 8000A74C 5020FFF3 */  beql       $at, $zero, .L8000A71C
    /* B350 8000A750 950D0002 */   lhu       $t5, 0x2($t0)
    /* B354 8000A754 00055080 */  sll        $t2, $a1, 2
    /* B358 8000A758 008A1821 */  addu       $v1, $a0, $t2
  .L8000A75C:
    /* B35C 8000A75C A4620000 */  sh         $v0, 0x0($v1)
    /* B360 8000A760 A4660002 */  sh         $a2, 0x2($v1)
    /* B364 8000A764 03E00008 */  jr         $ra
    /* B368 8000A768 00000000 */   nop
endlabel voxQueueSiftUp

/* Moves an entry of the priority queue down. */
glabel voxQueueSiftDown
    /* B36C 8000A76C 00067080 */  sll        $t6, $a2, 2
    /* B370 8000A770 00054043 */  sra        $t0, $a1, 1
    /* B374 8000A774 008E1821 */  addu       $v1, $a0, $t6
    /* B378 8000A778 0106082A */  slt        $at, $t0, $a2
    /* B37C 8000A77C 94620000 */  lhu        $v0, 0x0($v1)
    /* B380 8000A780 1420001E */  bnez       $at, .L8000A7FC
    /* B384 8000A784 94670002 */   lhu       $a3, 0x2($v1)
    /* B388 8000A788 00406025 */  or         $t4, $v0, $zero
  .L8000A78C:
    /* B38C 8000A78C 00C65021 */  addu       $t2, $a2, $a2
    /* B390 8000A790 0145082A */  slt        $at, $t2, $a1
    /* B394 8000A794 00067880 */  sll        $t7, $a2, 2
    /* B398 8000A798 01404825 */  or         $t1, $t2, $zero
    /* B39C 8000A79C 10200009 */  beqz       $at, .L8000A7C4
    /* B3A0 8000A7A0 008F1821 */   addu      $v1, $a0, $t7
    /* B3A4 8000A7A4 000AC080 */  sll        $t8, $t2, 2
    /* B3A8 8000A7A8 00983021 */  addu       $a2, $a0, $t8
    /* B3AC 8000A7AC 94D90000 */  lhu        $t9, 0x0($a2)
    /* B3B0 8000A7B0 94CD0004 */  lhu        $t5, 0x4($a2)
    /* B3B4 8000A7B4 032D082A */  slt        $at, $t9, $t5
    /* B3B8 8000A7B8 50200003 */  beql       $at, $zero, .L8000A7C8
    /* B3BC 8000A7BC 00097080 */   sll       $t6, $t1, 2
    /* B3C0 8000A7C0 25490001 */  addiu      $t1, $t2, 0x1
  .L8000A7C4:
    /* B3C4 8000A7C4 00097080 */  sll        $t6, $t1, 2
  .L8000A7C8:
    /* B3C8 8000A7C8 008E5021 */  addu       $t2, $a0, $t6
    /* B3CC 8000A7CC 954B0000 */  lhu        $t3, 0x0($t2)
    /* B3D0 8000A7D0 01203025 */  or         $a2, $t1, $zero
    /* B3D4 8000A7D4 018B082A */  slt        $at, $t4, $t3
    /* B3D8 8000A7D8 50200009 */  beql       $at, $zero, .L8000A800
    /* B3DC 8000A7DC A4620000 */   sh        $v0, 0x0($v1)
    /* B3E0 8000A7E0 A46B0000 */  sh         $t3, 0x0($v1)
    /* B3E4 8000A7E4 954F0002 */  lhu        $t7, 0x2($t2)
    /* B3E8 8000A7E8 0109082A */  slt        $at, $t0, $t1
    /* B3EC 8000A7EC 1020FFE7 */  beqz       $at, .L8000A78C
    /* B3F0 8000A7F0 A46F0002 */   sh        $t7, 0x2($v1)
    /* B3F4 8000A7F4 0009C080 */  sll        $t8, $t1, 2
    /* B3F8 8000A7F8 00981821 */  addu       $v1, $a0, $t8
  .L8000A7FC:
    /* B3FC 8000A7FC A4620000 */  sh         $v0, 0x0($v1)
  .L8000A800:
    /* B400 8000A800 A4670002 */  sh         $a3, 0x2($v1)
    /* B404 8000A804 03E00008 */  jr         $ra
    /* B408 8000A808 00000000 */   nop
endlabel voxQueueSiftDown

/* Adds a node with its cost to the priority queue. */
glabel voxQueueInsert
    /* B40C 8000A80C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* B410 8000A810 AFB00018 */  sw         $s0, 0x18($sp)
    /* B414 8000A814 AFA60028 */  sw         $a2, 0x28($sp)
    /* B418 8000A818 AFA7002C */  sw         $a3, 0x2C($sp)
    /* B41C 8000A81C 30CEFFFF */  andi       $t6, $a2, 0xFFFF
    /* B420 8000A820 30EFFFFF */  andi       $t7, $a3, 0xFFFF
    /* B424 8000A824 01E03825 */  or         $a3, $t7, $zero
    /* B428 8000A828 01C03025 */  or         $a2, $t6, $zero
    /* B42C 8000A82C 00A08025 */  or         $s0, $a1, $zero
    /* B430 8000A830 AFBF001C */  sw         $ra, 0x1C($sp)
    /* B434 8000A834 86180000 */  lh         $t8, 0x0($s0)
    /* B438 8000A838 340BFFFF */  ori        $t3, $zero, 0xFFFF
    /* B43C 8000A83C 01676023 */  subu       $t4, $t3, $a3
    /* B440 8000A840 27190001 */  addiu      $t9, $t8, 0x1
    /* B444 8000A844 A6190000 */  sh         $t9, 0x0($s0)
    /* B448 8000A848 86080000 */  lh         $t0, 0x0($s0)
    /* B44C 8000A84C 00084880 */  sll        $t1, $t0, 2
    /* B450 8000A850 00895021 */  addu       $t2, $a0, $t1
    /* B454 8000A854 A5460002 */  sh         $a2, 0x2($t2)
    /* B458 8000A858 860D0000 */  lh         $t5, 0x0($s0)
    /* B45C 8000A85C 000D7080 */  sll        $t6, $t5, 2
    /* B460 8000A860 008E7821 */  addu       $t7, $a0, $t6
    /* B464 8000A864 A5EC0000 */  sh         $t4, 0x0($t7)
    /* B468 8000A868 0C0029B6 */  jal        voxQueueSiftUp
    /* B46C 8000A86C 86050000 */   lh        $a1, 0x0($s0)
    /* B470 8000A870 8FBF001C */  lw         $ra, 0x1C($sp)
    /* B474 8000A874 8FB00018 */  lw         $s0, 0x18($sp)
    /* B478 8000A878 27BD0020 */  addiu      $sp, $sp, 0x20
    /* B47C 8000A87C 03E00008 */  jr         $ra
    /* B480 8000A880 00000000 */   nop
endlabel voxQueueInsert

/* Changes the cost of a node that is already queued. */
glabel voxQueueChange
    /* B484 8000A884 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* B488 8000A888 AFA60028 */  sw         $a2, 0x28($sp)
    /* B48C 8000A88C AFA7002C */  sw         $a3, 0x2C($sp)
    /* B490 8000A890 30CEFFFF */  andi       $t6, $a2, 0xFFFF
    /* B494 8000A894 30EFFFFF */  andi       $t7, $a3, 0xFFFF
    /* B498 8000A898 01E03825 */  or         $a3, $t7, $zero
    /* B49C 8000A89C 01C03025 */  or         $a2, $t6, $zero
    /* B4A0 8000A8A0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* B4A4 8000A8A4 04A0000D */  bltz       $a1, .L8000A8DC
    /* B4A8 8000A8A8 00001025 */   or        $v0, $zero, $zero
    /* B4AC 8000A8AC 00C01825 */  or         $v1, $a2, $zero
    /* B4B0 8000A8B0 0002C080 */  sll        $t8, $v0, 2
  .L8000A8B4:
    /* B4B4 8000A8B4 0098C821 */  addu       $t9, $a0, $t8
    /* B4B8 8000A8B8 97280002 */  lhu        $t0, 0x2($t9)
    /* B4BC 8000A8BC 54680004 */  bnel       $v1, $t0, .L8000A8D0
    /* B4C0 8000A8C0 24420001 */   addiu     $v0, $v0, 0x1
    /* B4C4 8000A8C4 AFA2001C */  sw         $v0, 0x1C($sp)
    /* B4C8 8000A8C8 24A20001 */  addiu      $v0, $a1, 0x1
    /* B4CC 8000A8CC 24420001 */  addiu      $v0, $v0, 0x1
  .L8000A8D0:
    /* B4D0 8000A8D0 00A2082A */  slt        $at, $a1, $v0
    /* B4D4 8000A8D4 5020FFF7 */  beql       $at, $zero, .L8000A8B4
    /* B4D8 8000A8D8 0002C080 */   sll       $t8, $v0, 2
  .L8000A8DC:
    /* B4DC 8000A8DC 8FA9001C */  lw         $t1, 0x1C($sp)
    /* B4E0 8000A8E0 00E03025 */  or         $a2, $a3, $zero
    /* B4E4 8000A8E4 00095080 */  sll        $t2, $t1, 2
    /* B4E8 8000A8E8 008A1021 */  addu       $v0, $a0, $t2
    /* B4EC 8000A8EC 94430000 */  lhu        $v1, 0x0($v0)
    /* B4F0 8000A8F0 A4470000 */  sh         $a3, 0x0($v0)
    /* B4F4 8000A8F4 00E3082A */  slt        $at, $a3, $v1
    /* B4F8 8000A8F8 50200006 */  beql       $at, $zero, .L8000A914
    /* B4FC 8000A8FC 0066082A */   slt       $at, $v1, $a2
    /* B500 8000A900 0C0029DB */  jal        voxQueueSiftDown
    /* B504 8000A904 8FA6001C */   lw        $a2, 0x1C($sp)
    /* B508 8000A908 10000007 */  b          .L8000A928
    /* B50C 8000A90C 8FBF0014 */   lw        $ra, 0x14($sp)
    /* B510 8000A910 0066082A */  slt        $at, $v1, $a2
  .L8000A914:
    /* B514 8000A914 50200004 */  beql       $at, $zero, .L8000A928
    /* B518 8000A918 8FBF0014 */   lw        $ra, 0x14($sp)
    /* B51C 8000A91C 0C0029B6 */  jal        voxQueueSiftUp
    /* B520 8000A920 8FA5001C */   lw        $a1, 0x1C($sp)
    /* B524 8000A924 8FBF0014 */  lw         $ra, 0x14($sp)
  .L8000A928:
    /* B528 8000A928 27BD0020 */  addiu      $sp, $sp, 0x20
    /* B52C 8000A92C 03E00008 */  jr         $ra
    /* B530 8000A930 00000000 */   nop
endlabel voxQueueChange

/* Takes the cheapest node off the queue; -1 if empty. */
glabel voxQueuePop
    /* B534 8000A934 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* B538 8000A938 AFBF0014 */  sw         $ra, 0x14($sp)
    /* B53C 8000A93C 00A03825 */  or         $a3, $a1, $zero
    /* B540 8000A940 84E20000 */  lh         $v0, 0x0($a3)
    /* B544 8000A944 54400004 */  bnel       $v0, $zero, .L8000A958
    /* B548 8000A948 948E0006 */   lhu       $t6, 0x6($a0)
    /* B54C 8000A94C 10000013 */  b          .L8000A99C
    /* B550 8000A950 2402FFFF */   addiu     $v0, $zero, -0x1
    /* B554 8000A954 948E0006 */  lhu        $t6, 0x6($a0)
  .L8000A958:
    /* B558 8000A958 00027880 */  sll        $t7, $v0, 2
    /* B55C 8000A95C 008FC021 */  addu       $t8, $a0, $t7
    /* B560 8000A960 A7AE001E */  sh         $t6, 0x1E($sp)
    /* B564 8000A964 97190000 */  lhu        $t9, 0x0($t8)
    /* B568 8000A968 24060001 */  addiu      $a2, $zero, 0x1
    /* B56C 8000A96C A4990004 */  sh         $t9, 0x4($a0)
    /* B570 8000A970 84E80000 */  lh         $t0, 0x0($a3)
    /* B574 8000A974 00084880 */  sll        $t1, $t0, 2
    /* B578 8000A978 00895021 */  addu       $t2, $a0, $t1
    /* B57C 8000A97C 954B0002 */  lhu        $t3, 0x2($t2)
    /* B580 8000A980 A48B0006 */  sh         $t3, 0x6($a0)
    /* B584 8000A984 84EC0000 */  lh         $t4, 0x0($a3)
    /* B588 8000A988 258DFFFF */  addiu      $t5, $t4, -0x1
    /* B58C 8000A98C A4ED0000 */  sh         $t5, 0x0($a3)
    /* B590 8000A990 0C0029DB */  jal        voxQueueSiftDown
    /* B594 8000A994 84E50000 */   lh        $a1, 0x0($a3)
    /* B598 8000A998 97A2001E */  lhu        $v0, 0x1E($sp)
  .L8000A99C:
    /* B59C 8000A99C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* B5A0 8000A9A0 27BD0020 */  addiu      $sp, $sp, 0x20
    /* B5A4 8000A9A4 03E00008 */  jr         $ra
    /* B5A8 8000A9A8 00000000 */   nop
endlabel voxQueuePop

/* Appends a node (at most 200) and works out its distance to the goal. */
glabel voxPathAddNode
    /* B5AC 8000A9AC 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* B5B0 8000A9B0 AFB00018 */  sw         $s0, 0x18($sp)
    /* B5B4 8000A9B4 AFA60030 */  sw         $a2, 0x30($sp)
    /* B5B8 8000A9B8 AFA70034 */  sw         $a3, 0x34($sp)
    /* B5BC 8000A9BC 30CEFFFF */  andi       $t6, $a2, 0xFFFF
    /* B5C0 8000A9C0 30EFFFFF */  andi       $t7, $a3, 0xFFFF
    /* B5C4 8000A9C4 01E03825 */  or         $a3, $t7, $zero
    /* B5C8 8000A9C8 01C03025 */  or         $a2, $t6, $zero
    /* B5CC 8000A9CC 00808025 */  or         $s0, $a0, $zero
    /* B5D0 8000A9D0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* B5D4 8000A9D4 8608001C */  lh         $t0, 0x1C($s0)
    /* B5D8 8000A9D8 240100C8 */  addiu      $at, $zero, 0xC8
    /* B5DC 8000A9DC 15010003 */  bne        $t0, $at, .L8000A9EC
    /* B5E0 8000A9E0 0008C0C0 */   sll       $t8, $t0, 3
    /* B5E4 8000A9E4 10000047 */  b          .L8000AB04
    /* B5E8 8000A9E8 00001025 */   or        $v0, $zero, $zero
  .L8000A9EC:
    /* B5EC 8000A9EC 25090001 */  addiu      $t1, $t0, 0x1
    /* B5F0 8000A9F0 8E190000 */  lw         $t9, 0x0($s0)
    /* B5F4 8000A9F4 A609001C */  sh         $t1, 0x1C($s0)
    /* B5F8 8000A9F8 84AA0000 */  lh         $t2, 0x0($a1)
    /* B5FC 8000A9FC 0308C023 */  subu       $t8, $t8, $t0
    /* B600 8000AA00 0018C040 */  sll        $t8, $t8, 1
    /* B604 8000AA04 03191821 */  addu       $v1, $t8, $t9
    /* B608 8000AA08 A46A0000 */  sh         $t2, 0x0($v1)
    /* B60C 8000AA0C 84AB0002 */  lh         $t3, 0x2($a1)
    /* B610 8000AA10 846D0000 */  lh         $t5, 0x0($v1)
    /* B614 8000AA14 A46B0002 */  sh         $t3, 0x2($v1)
    /* B618 8000AA18 84AC0004 */  lh         $t4, 0x4($a1)
    /* B61C 8000AA1C A4660008 */  sh         $a2, 0x8($v1)
    /* B620 8000AA20 A067000A */  sb         $a3, 0xA($v1)
    /* B624 8000AA24 A46C0004 */  sh         $t4, 0x4($v1)
    /* B628 8000AA28 860E000C */  lh         $t6, 0xC($s0)
    /* B62C 8000AA2C 86180010 */  lh         $t8, 0x10($s0)
    /* B630 8000AA30 846F0004 */  lh         $t7, 0x4($v1)
    /* B634 8000AA34 01AE1023 */  subu       $v0, $t5, $t6
    /* B638 8000AA38 00420019 */  multu      $v0, $v0
    /* B63C 8000AA3C 01F82023 */  subu       $a0, $t7, $t8
    /* B640 8000AA40 AFA30024 */  sw         $v1, 0x24($sp)
    /* B644 8000AA44 0000C812 */  mflo       $t9
    /* B648 8000AA48 00000000 */  nop
    /* B64C 8000AA4C 00000000 */  nop
    /* B650 8000AA50 00840019 */  multu      $a0, $a0
    /* B654 8000AA54 00004812 */  mflo       $t1
    /* B658 8000AA58 03295021 */  addu       $t2, $t9, $t1
    /* B65C 8000AA5C 448A2000 */  mtc1       $t2, $f4
    /* B660 8000AA60 0C01F3F4 */  jal        sqrtf
    /* B664 8000AA64 46802320 */   cvt.s.w   $f12, $f4
    /* B668 8000AA68 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* B66C 8000AA6C 44813000 */  mtc1       $at, $f6
    /* B670 8000AA70 240C0001 */  addiu      $t4, $zero, 0x1
    /* B674 8000AA74 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* B678 8000AA78 46060202 */  mul.s      $f8, $f0, $f6
    /* B67C 8000AA7C 8FA30024 */  lw         $v1, 0x24($sp)
    /* B680 8000AA80 444BF800 */  cfc1       $t3, $31
    /* B684 8000AA84 44CCF800 */  ctc1       $t4, $31
    /* B688 8000AA88 00000000 */  nop
    /* B68C 8000AA8C 460042A4 */  cvt.w.s    $f10, $f8
    /* B690 8000AA90 444CF800 */  cfc1       $t4, $31
    /* B694 8000AA94 00000000 */  nop
    /* B698 8000AA98 318C0078 */  andi       $t4, $t4, 0x78
    /* B69C 8000AA9C 51800013 */  beql       $t4, $zero, .L8000AAEC
    /* B6A0 8000AAA0 440C5000 */   mfc1      $t4, $f10
    /* B6A4 8000AAA4 44815000 */  mtc1       $at, $f10
    /* B6A8 8000AAA8 240C0001 */  addiu      $t4, $zero, 0x1
    /* B6AC 8000AAAC 460A4281 */  sub.s      $f10, $f8, $f10
    /* B6B0 8000AAB0 44CCF800 */  ctc1       $t4, $31
    /* B6B4 8000AAB4 00000000 */  nop
    /* B6B8 8000AAB8 460052A4 */  cvt.w.s    $f10, $f10
    /* B6BC 8000AABC 444CF800 */  cfc1       $t4, $31
    /* B6C0 8000AAC0 00000000 */  nop
    /* B6C4 8000AAC4 318C0078 */  andi       $t4, $t4, 0x78
    /* B6C8 8000AAC8 15800005 */  bnez       $t4, .L8000AAE0
    /* B6CC 8000AACC 00000000 */   nop
    /* B6D0 8000AAD0 440C5000 */  mfc1       $t4, $f10
    /* B6D4 8000AAD4 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* B6D8 8000AAD8 10000007 */  b          .L8000AAF8
    /* B6DC 8000AADC 01816025 */   or        $t4, $t4, $at
  .L8000AAE0:
    /* B6E0 8000AAE0 10000005 */  b          .L8000AAF8
    /* B6E4 8000AAE4 240CFFFF */   addiu     $t4, $zero, -0x1
    /* B6E8 8000AAE8 440C5000 */  mfc1       $t4, $f10
  .L8000AAEC:
    /* B6EC 8000AAEC 00000000 */  nop
    /* B6F0 8000AAF0 0580FFFB */  bltz       $t4, .L8000AAE0
    /* B6F4 8000AAF4 00000000 */   nop
  .L8000AAF8:
    /* B6F8 8000AAF8 44CBF800 */  ctc1       $t3, $31
    /* B6FC 8000AAFC A46C0006 */  sh         $t4, 0x6($v1)
    /* B700 8000AB00 00601025 */  or         $v0, $v1, $zero
  .L8000AB04:
    /* B704 8000AB04 8FBF001C */  lw         $ra, 0x1C($sp)
    /* B708 8000AB08 8FB00018 */  lw         $s0, 0x18($sp)
    /* B70C 8000AB0C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* B710 8000AB10 03E00008 */  jr         $ra
    /* B714 8000AB14 00000000 */   nop
endlabel voxPathAddNode

/* Finds the node at a cell; -1 if there is none. */
glabel voxPathFindNode
    /* B718 8000AB18 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* B71C 8000AB1C AFB00004 */  sw         $s0, 0x4($sp)
    /* B720 8000AB20 00A08025 */  or         $s0, $a1, $zero
    /* B724 8000AB24 8482001C */  lh         $v0, 0x1C($a0)
    /* B728 8000AB28 00001825 */  or         $v1, $zero, $zero
    /* B72C 8000AB2C 58400012 */  blezl      $v0, .L8000AB78
    /* B730 8000AB30 2402FFFF */   addiu     $v0, $zero, -0x1
    /* B734 8000AB34 8C850000 */  lw         $a1, 0x0($a0)
  .L8000AB38:
    /* B738 8000AB38 84AE0000 */  lh         $t6, 0x0($a1)
    /* B73C 8000AB3C 00A02025 */  or         $a0, $a1, $zero
    /* B740 8000AB40 560E0009 */  bnel       $s0, $t6, .L8000AB68
    /* B744 8000AB44 24630001 */   addiu     $v1, $v1, 0x1
    /* B748 8000AB48 848F0004 */  lh         $t7, 0x4($a0)
    /* B74C 8000AB4C 54CF0006 */  bnel       $a2, $t7, .L8000AB68
    /* B750 8000AB50 24630001 */   addiu     $v1, $v1, 0x1
    /* B754 8000AB54 9098000C */  lbu        $t8, 0xC($a0)
    /* B758 8000AB58 00601025 */  or         $v0, $v1, $zero
    /* B75C 8000AB5C 10000006 */  b          .L8000AB78
    /* B760 8000AB60 ACF80000 */   sw        $t8, 0x0($a3)
    /* B764 8000AB64 24630001 */  addiu      $v1, $v1, 0x1
  .L8000AB68:
    /* B768 8000AB68 0062082A */  slt        $at, $v1, $v0
    /* B76C 8000AB6C 1420FFF2 */  bnez       $at, .L8000AB38
    /* B770 8000AB70 24A5000E */   addiu     $a1, $a1, 0xE
    /* B774 8000AB74 2402FFFF */  addiu      $v0, $zero, -0x1
  .L8000AB78:
    /* B778 8000AB78 8FB00004 */  lw         $s0, 0x4($sp)
    /* B77C 8000AB7C 03E00008 */  jr         $ra
    /* B780 8000AB80 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel voxPathFindNode

/* Is an object within an angle of another's heading and in its line of sight? Also gives the squared distance. */
glabel voxSeeInAngle
    /* B784 8000AB84 27BDFFB0 */  addiu      $sp, $sp, -0x50
    /* B788 8000AB88 AFB00020 */  sw         $s0, 0x20($sp)
    /* B78C 8000AB8C 00808025 */  or         $s0, $a0, $zero
    /* B790 8000AB90 AFBF0024 */  sw         $ra, 0x24($sp)
    /* B794 8000AB94 AFA60058 */  sw         $a2, 0x58($sp)
    /* B798 8000AB98 AFA7005C */  sw         $a3, 0x5C($sp)
    /* B79C 8000AB9C C4A80010 */  lwc1       $f8, 0x10($a1)
    /* B7A0 8000ABA0 C60A0010 */  lwc1       $f10, 0x10($s0)
    /* B7A4 8000ABA4 C4A4000C */  lwc1       $f4, 0xC($a1)
    /* B7A8 8000ABA8 C606000C */  lwc1       $f6, 0xC($s0)
    /* B7AC 8000ABAC 460A4401 */  sub.s      $f16, $f8, $f10
    /* B7B0 8000ABB0 46062001 */  sub.s      $f0, $f4, $f6
    /* B7B4 8000ABB4 E7B00038 */  swc1       $f16, 0x38($sp)
    /* B7B8 8000ABB8 C6040014 */  lwc1       $f4, 0x14($s0)
    /* B7BC 8000ABBC C4B20014 */  lwc1       $f18, 0x14($a1)
    /* B7C0 8000ABC0 E7A0003C */  swc1       $f0, 0x3C($sp)
    /* B7C4 8000ABC4 AFA00028 */  sw         $zero, 0x28($sp)
    /* B7C8 8000ABC8 46049081 */  sub.s      $f2, $f18, $f4
    /* B7CC 8000ABCC AFA50054 */  sw         $a1, 0x54($sp)
    /* B7D0 8000ABD0 46000307 */  neg.s      $f12, $f0
    /* B7D4 8000ABD4 46001387 */  neg.s      $f14, $f2
    /* B7D8 8000ABD8 0C005838 */  jal        arctan2f
    /* B7DC 8000ABDC E7A20034 */   swc1      $f2, 0x34($sp)
    /* B7E0 8000ABE0 860E0000 */  lh         $t6, 0x0($s0)
    /* B7E4 8000ABE4 304FFFFF */  andi       $t7, $v0, 0xFFFF
    /* B7E8 8000ABE8 34018001 */  ori        $at, $zero, 0x8001
    /* B7EC 8000ABEC 01CF1823 */  subu       $v1, $t6, $t7
    /* B7F0 8000ABF0 0061082A */  slt        $at, $v1, $at
    /* B7F4 8000ABF4 87A4005E */  lh         $a0, 0x5E($sp)
    /* B7F8 8000ABF8 14200004 */  bnez       $at, .L8000AC0C
    /* B7FC 8000ABFC 8FA80028 */   lw        $t0, 0x28($sp)
    /* B800 8000AC00 3C01FFFF */  lui        $at, (0xFFFF0001 >> 16)
    /* B804 8000AC04 34210001 */  ori        $at, $at, (0xFFFF0001 & 0xFFFF)
    /* B808 8000AC08 00611821 */  addu       $v1, $v1, $at
  .L8000AC0C:
    /* B80C 8000AC0C 28618000 */  slti       $at, $v1, -0x8000
    /* B810 8000AC10 10200003 */  beqz       $at, .L8000AC20
    /* B814 8000AC14 0004C023 */   negu      $t8, $a0
    /* B818 8000AC18 3401FFFF */  ori        $at, $zero, 0xFFFF
    /* B81C 8000AC1C 00611821 */  addu       $v1, $v1, $at
  .L8000AC20:
    /* B820 8000AC20 0303082A */  slt        $at, $t8, $v1
    /* B824 8000AC24 10200025 */  beqz       $at, .L8000ACBC
    /* B828 8000AC28 0064082A */   slt       $at, $v1, $a0
    /* B82C 8000AC2C 10200023 */  beqz       $at, .L8000ACBC
    /* B830 8000AC30 93B90063 */   lbu       $t9, 0x63($sp)
    /* B834 8000AC34 13200016 */  beqz       $t9, .L8000AC90
    /* B838 8000AC38 24080001 */   addiu     $t0, $zero, 0x1
    /* B83C 8000AC3C 2604000C */  addiu      $a0, $s0, 0xC
    /* B840 8000AC40 0C001FB8 */  jal        voxWorldToCell
    /* B844 8000AC44 27A50048 */   addiu     $a1, $sp, 0x48
    /* B848 8000AC48 8FA40054 */  lw         $a0, 0x54($sp)
    /* B84C 8000AC4C 27B00040 */  addiu      $s0, $sp, 0x40
    /* B850 8000AC50 02002825 */  or         $a1, $s0, $zero
    /* B854 8000AC54 0C001FB8 */  jal        voxWorldToCell
    /* B858 8000AC58 2484000C */   addiu     $a0, $a0, 0xC
    /* B85C 8000AC5C 87A9004A */  lh         $t1, 0x4A($sp)
    /* B860 8000AC60 87AB0042 */  lh         $t3, 0x42($sp)
    /* B864 8000AC64 27A40048 */  addiu      $a0, $sp, 0x48
    /* B868 8000AC68 252A0002 */  addiu      $t2, $t1, 0x2
    /* B86C 8000AC6C 256C0002 */  addiu      $t4, $t3, 0x2
    /* B870 8000AC70 A7AA004A */  sh         $t2, 0x4A($sp)
    /* B874 8000AC74 A7AC0042 */  sh         $t4, 0x42($sp)
    /* B878 8000AC78 02002825 */  or         $a1, $s0, $zero
    /* B87C 8000AC7C 00003025 */  or         $a2, $zero, $zero
    /* B880 8000AC80 00003825 */  or         $a3, $zero, $zero
    /* B884 8000AC84 0C002012 */  jal        voxLineOfSight
    /* B888 8000AC88 AFA00010 */   sw        $zero, 0x10($sp)
    /* B88C 8000AC8C 00404025 */  or         $t0, $v0, $zero
  .L8000AC90:
    /* B890 8000AC90 1100000A */  beqz       $t0, .L8000ACBC
    /* B894 8000AC94 C7A0003C */   lwc1      $f0, 0x3C($sp)
    /* B898 8000AC98 46000182 */  mul.s      $f6, $f0, $f0
    /* B89C 8000AC9C C7AC0038 */  lwc1       $f12, 0x38($sp)
    /* B8A0 8000ACA0 C7A20034 */  lwc1       $f2, 0x34($sp)
    /* B8A4 8000ACA4 8FAD0058 */  lw         $t5, 0x58($sp)
    /* B8A8 8000ACA8 460C6202 */  mul.s      $f8, $f12, $f12
    /* B8AC 8000ACAC 46083280 */  add.s      $f10, $f6, $f8
    /* B8B0 8000ACB0 46021402 */  mul.s      $f16, $f2, $f2
    /* B8B4 8000ACB4 46105480 */  add.s      $f18, $f10, $f16
    /* B8B8 8000ACB8 E5B20000 */  swc1       $f18, 0x0($t5)
  .L8000ACBC:
    /* B8BC 8000ACBC 01001025 */  or         $v0, $t0, $zero
    /* B8C0 8000ACC0 8FBF0024 */  lw         $ra, 0x24($sp)
    /* B8C4 8000ACC4 8FB00020 */  lw         $s0, 0x20($sp)
    /* B8C8 8000ACC8 27BD0050 */  addiu      $sp, $sp, 0x50
    /* B8CC 8000ACCC 03E00008 */  jr         $ra
    /* B8D0 8000ACD0 00000000 */   nop
endlabel voxSeeInAngle

/* Is an object within a distance and in the line of sight of another? */
glabel voxSeeInRange
    /* B8D4 8000ACD4 27BDFFA8 */  addiu      $sp, $sp, -0x58
    /* B8D8 8000ACD8 AFB00020 */  sw         $s0, 0x20($sp)
    /* B8DC 8000ACDC AFA70064 */  sw         $a3, 0x64($sp)
    /* B8E0 8000ACE0 00803825 */  or         $a3, $a0, $zero
    /* B8E4 8000ACE4 00A08025 */  or         $s0, $a1, $zero
    /* B8E8 8000ACE8 AFBF0024 */  sw         $ra, 0x24($sp)
    /* B8EC 8000ACEC AFA40058 */  sw         $a0, 0x58($sp)
    /* B8F0 8000ACF0 AFA60060 */  sw         $a2, 0x60($sp)
    /* B8F4 8000ACF4 8FAE0060 */  lw         $t6, 0x60($sp)
    /* B8F8 8000ACF8 C604000C */  lwc1       $f4, 0xC($s0)
    /* B8FC 8000ACFC C4E6000C */  lwc1       $f6, 0xC($a3)
    /* B900 8000AD00 C5CE0000 */  lwc1       $f14, 0x0($t6)
    /* B904 8000AD04 C6080010 */  lwc1       $f8, 0x10($s0)
    /* B908 8000AD08 C4EA0010 */  lwc1       $f10, 0x10($a3)
    /* B90C 8000AD0C 46062001 */  sub.s      $f0, $f4, $f6
    /* B910 8000AD10 460E7402 */  mul.s      $f16, $f14, $f14
    /* B914 8000AD14 C4E60014 */  lwc1       $f6, 0x14($a3)
    /* B918 8000AD18 460A4081 */  sub.s      $f2, $f8, $f10
    /* B91C 8000AD1C 46000202 */  mul.s      $f8, $f0, $f0
    /* B920 8000AD20 C6040014 */  lwc1       $f4, 0x14($s0)
    /* B924 8000AD24 00001825 */  or         $v1, $zero, $zero
    /* B928 8000AD28 46021282 */  mul.s      $f10, $f2, $f2
    /* B92C 8000AD2C 02002025 */  or         $a0, $s0, $zero
    /* B930 8000AD30 46062301 */  sub.s      $f12, $f4, $f6
    /* B934 8000AD34 460C6182 */  mul.s      $f6, $f12, $f12
    /* B938 8000AD38 460A4100 */  add.s      $f4, $f8, $f10
    /* B93C 8000AD3C 46062480 */  add.s      $f18, $f4, $f6
    /* B940 8000AD40 4610903C */  c.lt.s     $f18, $f16
    /* B944 8000AD44 00000000 */  nop
    /* B948 8000AD48 45020024 */  bc1fl      .L8000ADDC
    /* B94C 8000AD4C 00601025 */   or        $v0, $v1, $zero
    /* B950 8000AD50 AFA00030 */  sw         $zero, 0x30($sp)
    /* B954 8000AD54 AFA70058 */  sw         $a3, 0x58($sp)
    /* B958 8000AD58 0C0115AB */  jal        objCalcOpacity
    /* B95C 8000AD5C E7B2002C */   swc1      $f18, 0x2C($sp)
    /* B960 8000AD60 8FA30030 */  lw         $v1, 0x30($sp)
    /* B964 8000AD64 1040001C */  beqz       $v0, .L8000ADD8
    /* B968 8000AD68 8FA70058 */   lw        $a3, 0x58($sp)
    /* B96C 8000AD6C 93AF006B */  lbu        $t7, 0x6B($sp)
    /* B970 8000AD70 24030001 */  addiu      $v1, $zero, 0x1
    /* B974 8000AD74 24E4000C */  addiu      $a0, $a3, 0xC
    /* B978 8000AD78 11E00013 */  beqz       $t7, .L8000ADC8
    /* B97C 8000AD7C 00000000 */   nop
    /* B980 8000AD80 0C001FB8 */  jal        voxWorldToCell
    /* B984 8000AD84 27A50050 */   addiu     $a1, $sp, 0x50
    /* B988 8000AD88 2604000C */  addiu      $a0, $s0, 0xC
    /* B98C 8000AD8C 0C001FB8 */  jal        voxWorldToCell
    /* B990 8000AD90 27A50048 */   addiu     $a1, $sp, 0x48
    /* B994 8000AD94 87B80052 */  lh         $t8, 0x52($sp)
    /* B998 8000AD98 87A8004A */  lh         $t0, 0x4A($sp)
    /* B99C 8000AD9C 27A40050 */  addiu      $a0, $sp, 0x50
    /* B9A0 8000ADA0 27190002 */  addiu      $t9, $t8, 0x2
    /* B9A4 8000ADA4 25090002 */  addiu      $t1, $t0, 0x2
    /* B9A8 8000ADA8 A7B90052 */  sh         $t9, 0x52($sp)
    /* B9AC 8000ADAC A7A9004A */  sh         $t1, 0x4A($sp)
    /* B9B0 8000ADB0 27A50048 */  addiu      $a1, $sp, 0x48
    /* B9B4 8000ADB4 00003025 */  or         $a2, $zero, $zero
    /* B9B8 8000ADB8 00003825 */  or         $a3, $zero, $zero
    /* B9BC 8000ADBC 0C002012 */  jal        voxLineOfSight
    /* B9C0 8000ADC0 AFA00010 */   sw        $zero, 0x10($sp)
    /* B9C4 8000ADC4 00401825 */  or         $v1, $v0, $zero
  .L8000ADC8:
    /* B9C8 8000ADC8 10600003 */  beqz       $v1, .L8000ADD8
    /* B9CC 8000ADCC C7A8002C */   lwc1      $f8, 0x2C($sp)
    /* B9D0 8000ADD0 8FAA0060 */  lw         $t2, 0x60($sp)
    /* B9D4 8000ADD4 E5480000 */  swc1       $f8, 0x0($t2)
  .L8000ADD8:
    /* B9D8 8000ADD8 00601025 */  or         $v0, $v1, $zero
  .L8000ADDC:
    /* B9DC 8000ADDC 8FBF0024 */  lw         $ra, 0x24($sp)
    /* B9E0 8000ADE0 8FB00020 */  lw         $s0, 0x20($sp)
    /* B9E4 8000ADE4 27BD0058 */  addiu      $sp, $sp, 0x58
    /* B9E8 8000ADE8 03E00008 */  jr         $ra
    /* B9EC 8000ADEC 00000000 */   nop
endlabel voxSeeInRange

/* Sets up a queue in a given buffer. */
glabel queueInit
    /* B9F0 8000ADF0 AC85000C */  sw         $a1, 0xC($a0)
    /* B9F4 8000ADF4 A4800000 */  sh         $zero, 0x0($a0)
    /* B9F8 8000ADF8 A4860002 */  sh         $a2, 0x2($a0)
    /* B9FC 8000ADFC A4870004 */  sh         $a3, 0x4($a0)
    /* BA00 8000AE00 A4800008 */  sh         $zero, 0x8($a0)
    /* BA04 8000AE04 A480000A */  sh         $zero, 0xA($a0)
    /* BA08 8000AE08 00801025 */  or         $v0, $a0, $zero
    /* BA0C 8000AE0C 03E00008 */  jr         $ra
    /* BA10 8000AE10 00000000 */   nop
endlabel queueInit

/* Allocates a first in, first out queue. */
glabel queueAlloc
    /* BA14 8000AE14 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* BA18 8000AE18 AFBF0014 */  sw         $ra, 0x14($sp)
    /* BA1C 8000AE1C AFA40018 */  sw         $a0, 0x18($sp)
    /* BA20 8000AE20 AFA5001C */  sw         $a1, 0x1C($sp)
    /* BA24 8000AE24 8FAE001C */  lw         $t6, 0x1C($sp)
    /* BA28 8000AE28 8FAF0018 */  lw         $t7, 0x18($sp)
    /* BA2C 8000AE2C 2405001A */  addiu      $a1, $zero, 0x1A
    /* BA30 8000AE30 00003025 */  or         $a2, $zero, $zero
    /* BA34 8000AE34 01CF0019 */  multu      $t6, $t7
    /* BA38 8000AE38 00002012 */  mflo       $a0
    /* BA3C 8000AE3C 24840010 */  addiu      $a0, $a0, 0x10
    /* BA40 8000AE40 0C005AAA */  jal        mmAlloc
    /* BA44 8000AE44 00000000 */   nop
    /* BA48 8000AE48 24580010 */  addiu      $t8, $v0, 0x10
    /* BA4C 8000AE4C AC58000C */  sw         $t8, 0xC($v0)
    /* BA50 8000AE50 A4400000 */  sh         $zero, 0x0($v0)
    /* BA54 8000AE54 8FB90018 */  lw         $t9, 0x18($sp)
    /* BA58 8000AE58 A4590002 */  sh         $t9, 0x2($v0)
    /* BA5C 8000AE5C 8FA8001C */  lw         $t0, 0x1C($sp)
    /* BA60 8000AE60 A4400008 */  sh         $zero, 0x8($v0)
    /* BA64 8000AE64 A440000A */  sh         $zero, 0xA($v0)
    /* BA68 8000AE68 A4480004 */  sh         $t0, 0x4($v0)
    /* BA6C 8000AE6C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* BA70 8000AE70 03E00008 */  jr         $ra
    /* BA74 8000AE74 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel queueAlloc

/* frees the queue */
glabel queueFree
    /* BA78 8000AE78 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* BA7C 8000AE7C AFBF0014 */  sw         $ra, 0x14($sp)
    /* BA80 8000AE80 0C005CBA */  jal        mmFree
    /* BA84 8000AE84 00000000 */   nop
    /* BA88 8000AE88 8FBF0014 */  lw         $ra, 0x14($sp)
    /* BA8C 8000AE8C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* BA90 8000AE90 03E00008 */  jr         $ra
    /* BA94 8000AE94 00000000 */   nop
endlabel queueFree

/* Copies an item to the end of a queue. */
glabel queuePush
    /* BA98 8000AE98 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* BA9C 8000AE9C AFBF0014 */  sw         $ra, 0x14($sp)
    /* BAA0 8000AEA0 AFA5001C */  sw         $a1, 0x1C($sp)
    /* BAA4 8000AEA4 00803825 */  or         $a3, $a0, $zero
    /* BAA8 8000AEA8 84E60004 */  lh         $a2, 0x4($a3)
    /* BAAC 8000AEAC 84EF0008 */  lh         $t7, 0x8($a3)
    /* BAB0 8000AEB0 8CEE000C */  lw         $t6, 0xC($a3)
    /* BAB4 8000AEB4 AFA70018 */  sw         $a3, 0x18($sp)
    /* BAB8 8000AEB8 01E60019 */  multu      $t7, $a2
    /* BABC 8000AEBC 8FA4001C */  lw         $a0, 0x1C($sp)
    /* BAC0 8000AEC0 0000C012 */  mflo       $t8
    /* BAC4 8000AEC4 01D82821 */  addu       $a1, $t6, $t8
    /* BAC8 8000AEC8 0C01F140 */  jal        bcopy
    /* BACC 8000AECC 00000000 */   nop
    /* BAD0 8000AED0 8FA70018 */  lw         $a3, 0x18($sp)
    /* BAD4 8000AED4 84F90008 */  lh         $t9, 0x8($a3)
    /* BAD8 8000AED8 84E90002 */  lh         $t1, 0x2($a3)
    /* BADC 8000AEDC 27280001 */  addiu      $t0, $t9, 0x1
    /* BAE0 8000AEE0 A4E80008 */  sh         $t0, 0x8($a3)
    /* BAE4 8000AEE4 84EA0008 */  lh         $t2, 0x8($a3)
    /* BAE8 8000AEE8 552A0003 */  bnel       $t1, $t2, .L8000AEF8
    /* BAEC 8000AEEC 84EB0000 */   lh        $t3, 0x0($a3)
    /* BAF0 8000AEF0 A4E00008 */  sh         $zero, 0x8($a3)
    /* BAF4 8000AEF4 84EB0000 */  lh         $t3, 0x0($a3)
  .L8000AEF8:
    /* BAF8 8000AEF8 256C0001 */  addiu      $t4, $t3, 0x1
    /* BAFC 8000AEFC A4EC0000 */  sh         $t4, 0x0($a3)
    /* BB00 8000AF00 8FBF0014 */  lw         $ra, 0x14($sp)
    /* BB04 8000AF04 03E00008 */  jr         $ra
    /* BB08 8000AF08 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel queuePush

/* Copies out and removes the first item of a queue. */
glabel queuePop
    /* BB0C 8000AF0C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* BB10 8000AF10 AFBF0014 */  sw         $ra, 0x14($sp)
    /* BB14 8000AF14 00803825 */  or         $a3, $a0, $zero
    /* BB18 8000AF18 84E60004 */  lh         $a2, 0x4($a3)
    /* BB1C 8000AF1C 84EF000A */  lh         $t7, 0xA($a3)
    /* BB20 8000AF20 8CEE000C */  lw         $t6, 0xC($a3)
    /* BB24 8000AF24 AFA70018 */  sw         $a3, 0x18($sp)
    /* BB28 8000AF28 01E60019 */  multu      $t7, $a2
    /* BB2C 8000AF2C 0000C012 */  mflo       $t8
    /* BB30 8000AF30 01D82021 */  addu       $a0, $t6, $t8
    /* BB34 8000AF34 0C01F140 */  jal        bcopy
    /* BB38 8000AF38 00000000 */   nop
    /* BB3C 8000AF3C 8FA70018 */  lw         $a3, 0x18($sp)
    /* BB40 8000AF40 84F9000A */  lh         $t9, 0xA($a3)
    /* BB44 8000AF44 84E90002 */  lh         $t1, 0x2($a3)
    /* BB48 8000AF48 27280001 */  addiu      $t0, $t9, 0x1
    /* BB4C 8000AF4C A4E8000A */  sh         $t0, 0xA($a3)
    /* BB50 8000AF50 84EA000A */  lh         $t2, 0xA($a3)
    /* BB54 8000AF54 552A0003 */  bnel       $t1, $t2, .L8000AF64
    /* BB58 8000AF58 84EB0000 */   lh        $t3, 0x0($a3)
    /* BB5C 8000AF5C A4E0000A */  sh         $zero, 0xA($a3)
    /* BB60 8000AF60 84EB0000 */  lh         $t3, 0x0($a3)
  .L8000AF64:
    /* BB64 8000AF64 256CFFFF */  addiu      $t4, $t3, -0x1
    /* BB68 8000AF68 A4EC0000 */  sh         $t4, 0x0($a3)
    /* BB6C 8000AF6C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* BB70 8000AF70 03E00008 */  jr         $ra
    /* BB74 8000AF74 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel queuePop

/* iterator = read position of the queue */
glabel queueIterStart
    /* BB78 8000AF78 848E000A */  lh         $t6, 0xA($a0)
    /* BB7C 8000AF7C A48E0006 */  sh         $t6, 0x6($a0)
    /* BB80 8000AF80 03E00008 */  jr         $ra
    /* BB84 8000AF84 00000000 */   nop
endlabel queueIterStart

/* compares the iterator with the end of the queue */
glabel queueIterAtEnd
    /* BB88 8000AF88 848E0008 */  lh         $t6, 0x8($a0)
    /* BB8C 8000AF8C 848F0006 */  lh         $t7, 0x6($a0)
    /* BB90 8000AF90 01CF1026 */  xor        $v0, $t6, $t7
    /* BB94 8000AF94 2C420001 */  sltiu      $v0, $v0, 0x1
    /* BB98 8000AF98 03E00008 */  jr         $ra
    /* BB9C 8000AF9C 00000000 */   nop
endlabel queueIterAtEnd

/* Next entry of a ring buffer. */
glabel poolTakeNext
    /* BBA0 8000AFA0 84820006 */  lh         $v0, 0x6($a0)
    /* BBA4 8000AFA4 848F0004 */  lh         $t7, 0x4($a0)
    /* BBA8 8000AFA8 8C8E000C */  lw         $t6, 0xC($a0)
    /* BBAC 8000AFAC 24590001 */  addiu      $t9, $v0, 0x1
    /* BBB0 8000AFB0 004F0019 */  multu      $v0, $t7
    /* BBB4 8000AFB4 A4990006 */  sh         $t9, 0x6($a0)
    /* BBB8 8000AFB8 84890006 */  lh         $t1, 0x6($a0)
    /* BBBC 8000AFBC 84880002 */  lh         $t0, 0x2($a0)
    /* BBC0 8000AFC0 0000C012 */  mflo       $t8
    /* BBC4 8000AFC4 01D81821 */  addu       $v1, $t6, $t8
    /* BBC8 8000AFC8 15090002 */  bne        $t0, $t1, .L8000AFD4
    /* BBCC 8000AFCC 00601025 */   or        $v0, $v1, $zero
    /* BBD0 8000AFD0 A4800006 */  sh         $zero, 0x6($a0)
  .L8000AFD4:
    /* BBD4 8000AFD4 03E00008 */  jr         $ra
    /* BBD8 8000AFD8 00000000 */   nop
endlabel poolTakeNext

/* count equals capacity */
glabel queueIsFull
    /* BBDC 8000AFDC 848F0000 */  lh         $t7, 0x0($a0)
    /* BBE0 8000AFE0 848E0002 */  lh         $t6, 0x2($a0)
    /* BBE4 8000AFE4 25F80001 */  addiu      $t8, $t7, 0x1
    /* BBE8 8000AFE8 01D81026 */  xor        $v0, $t6, $t8
    /* BBEC 8000AFEC 2C420001 */  sltiu      $v0, $v0, 0x1
    /* BBF0 8000AFF0 03E00008 */  jr         $ra
    /* BBF4 8000AFF4 00000000 */   nop
endlabel queueIsFull

/* count is 0 */
glabel queueIsEmpty
    /* BBF8 8000AFF8 84820000 */  lh         $v0, 0x0($a0)
    /* BBFC 8000AFFC 2C4E0001 */  sltiu      $t6, $v0, 0x1
    /* BC00 8000B000 01C01025 */  or         $v0, $t6, $zero
    /* BC04 8000B004 03E00008 */  jr         $ra
    /* BC08 8000B008 00000000 */   nop
endlabel queueIsEmpty
    /* BC0C 8000B00C 00000000 */  nop
