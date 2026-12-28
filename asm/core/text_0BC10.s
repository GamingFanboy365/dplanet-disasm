.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Sets up a stack in a given buffer. */
glabel stackInit
    /* BC10 8000B010 AC85000C */  sw         $a1, 0xC($a0)
    /* BC14 8000B014 A4800000 */  sh         $zero, 0x0($a0)
    /* BC18 8000B018 A4860002 */  sh         $a2, 0x2($a0)
    /* BC1C 8000B01C A4870004 */  sh         $a3, 0x4($a0)
    /* BC20 8000B020 A4800008 */  sh         $zero, 0x8($a0)
    /* BC24 8000B024 00801025 */  or         $v0, $a0, $zero
    /* BC28 8000B028 03E00008 */  jr         $ra
    /* BC2C 8000B02C 00000000 */   nop
endlabel stackInit

/* Allocates a last in, first out stack. */
glabel stackAlloc
    /* BC30 8000B030 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* BC34 8000B034 AFBF0014 */  sw         $ra, 0x14($sp)
    /* BC38 8000B038 AFA40018 */  sw         $a0, 0x18($sp)
    /* BC3C 8000B03C AFA5001C */  sw         $a1, 0x1C($sp)
    /* BC40 8000B040 8FAE001C */  lw         $t6, 0x1C($sp)
    /* BC44 8000B044 8FAF0018 */  lw         $t7, 0x18($sp)
    /* BC48 8000B048 2405001A */  addiu      $a1, $zero, 0x1A
    /* BC4C 8000B04C 00003025 */  or         $a2, $zero, $zero
    /* BC50 8000B050 01CF0019 */  multu      $t6, $t7
    /* BC54 8000B054 00002012 */  mflo       $a0
    /* BC58 8000B058 24840010 */  addiu      $a0, $a0, 0x10
    /* BC5C 8000B05C 0C005AAA */  jal        mmAlloc
    /* BC60 8000B060 00000000 */   nop
    /* BC64 8000B064 24580010 */  addiu      $t8, $v0, 0x10
    /* BC68 8000B068 AC58000C */  sw         $t8, 0xC($v0)
    /* BC6C 8000B06C A4400000 */  sh         $zero, 0x0($v0)
    /* BC70 8000B070 8FB90018 */  lw         $t9, 0x18($sp)
    /* BC74 8000B074 A4590002 */  sh         $t9, 0x2($v0)
    /* BC78 8000B078 8FA8001C */  lw         $t0, 0x1C($sp)
    /* BC7C 8000B07C A4400008 */  sh         $zero, 0x8($v0)
    /* BC80 8000B080 A4480004 */  sh         $t0, 0x4($v0)
    /* BC84 8000B084 8FBF0014 */  lw         $ra, 0x14($sp)
    /* BC88 8000B088 03E00008 */  jr         $ra
    /* BC8C 8000B08C 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel stackAlloc

/* frees the stack */
glabel stackFree
    /* BC90 8000B090 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* BC94 8000B094 AFBF0014 */  sw         $ra, 0x14($sp)
    /* BC98 8000B098 0C005CBA */  jal        mmFree
    /* BC9C 8000B09C 00000000 */   nop
    /* BCA0 8000B0A0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* BCA4 8000B0A4 27BD0018 */  addiu      $sp, $sp, 0x18
    /* BCA8 8000B0A8 03E00008 */  jr         $ra
    /* BCAC 8000B0AC 00000000 */   nop
endlabel stackFree

/* Copies an item to the top of a stack. */
glabel stackPush
    /* BCB0 8000B0B0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* BCB4 8000B0B4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* BCB8 8000B0B8 AFA5001C */  sw         $a1, 0x1C($sp)
    /* BCBC 8000B0BC 00803825 */  or         $a3, $a0, $zero
    /* BCC0 8000B0C0 84E60004 */  lh         $a2, 0x4($a3)
    /* BCC4 8000B0C4 84EF0008 */  lh         $t7, 0x8($a3)
    /* BCC8 8000B0C8 8CEE000C */  lw         $t6, 0xC($a3)
    /* BCCC 8000B0CC AFA70018 */  sw         $a3, 0x18($sp)
    /* BCD0 8000B0D0 01E60019 */  multu      $t7, $a2
    /* BCD4 8000B0D4 8FA4001C */  lw         $a0, 0x1C($sp)
    /* BCD8 8000B0D8 0000C012 */  mflo       $t8
    /* BCDC 8000B0DC 01D82821 */  addu       $a1, $t6, $t8
    /* BCE0 8000B0E0 0C01F140 */  jal        bcopy
    /* BCE4 8000B0E4 00000000 */   nop
    /* BCE8 8000B0E8 8FA70018 */  lw         $a3, 0x18($sp)
    /* BCEC 8000B0EC 84F90008 */  lh         $t9, 0x8($a3)
    /* BCF0 8000B0F0 84E90002 */  lh         $t1, 0x2($a3)
    /* BCF4 8000B0F4 27280001 */  addiu      $t0, $t9, 0x1
    /* BCF8 8000B0F8 A4E80008 */  sh         $t0, 0x8($a3)
    /* BCFC 8000B0FC 84EA0008 */  lh         $t2, 0x8($a3)
    /* BD00 8000B100 552A0003 */  bnel       $t1, $t2, .L8000B110
    /* BD04 8000B104 84EB0000 */   lh        $t3, 0x0($a3)
    /* BD08 8000B108 A4E00008 */  sh         $zero, 0x8($a3)
    /* BD0C 8000B10C 84EB0000 */  lh         $t3, 0x0($a3)
  .L8000B110:
    /* BD10 8000B110 256C0001 */  addiu      $t4, $t3, 0x1
    /* BD14 8000B114 A4EC0000 */  sh         $t4, 0x0($a3)
    /* BD18 8000B118 8FBF0014 */  lw         $ra, 0x14($sp)
    /* BD1C 8000B11C 03E00008 */  jr         $ra
    /* BD20 8000B120 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel stackPush

/* Copies out and removes the top item of a stack. */
glabel stackPop
    /* BD24 8000B124 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* BD28 8000B128 AFBF0014 */  sw         $ra, 0x14($sp)
    /* BD2C 8000B12C 00803825 */  or         $a3, $a0, $zero
    /* BD30 8000B130 84EE0008 */  lh         $t6, 0x8($a3)
    /* BD34 8000B134 25CFFFFF */  addiu      $t7, $t6, -0x1
    /* BD38 8000B138 A4EF0008 */  sh         $t7, 0x8($a3)
    /* BD3C 8000B13C 84E20008 */  lh         $v0, 0x8($a3)
    /* BD40 8000B140 04430006 */  bgezl      $v0, .L8000B15C
    /* BD44 8000B144 84E60004 */   lh        $a2, 0x4($a3)
    /* BD48 8000B148 84F80002 */  lh         $t8, 0x2($a3)
    /* BD4C 8000B14C 2719FFFF */  addiu      $t9, $t8, -0x1
    /* BD50 8000B150 A4F90008 */  sh         $t9, 0x8($a3)
    /* BD54 8000B154 84E20008 */  lh         $v0, 0x8($a3)
    /* BD58 8000B158 84E60004 */  lh         $a2, 0x4($a3)
  .L8000B15C:
    /* BD5C 8000B15C 8CE8000C */  lw         $t0, 0xC($a3)
    /* BD60 8000B160 AFA70018 */  sw         $a3, 0x18($sp)
    /* BD64 8000B164 00460019 */  multu      $v0, $a2
    /* BD68 8000B168 00004812 */  mflo       $t1
    /* BD6C 8000B16C 01092021 */  addu       $a0, $t0, $t1
    /* BD70 8000B170 0C01F140 */  jal        bcopy
    /* BD74 8000B174 00000000 */   nop
    /* BD78 8000B178 8FA70018 */  lw         $a3, 0x18($sp)
    /* BD7C 8000B17C 84EA0000 */  lh         $t2, 0x0($a3)
    /* BD80 8000B180 254BFFFF */  addiu      $t3, $t2, -0x1
    /* BD84 8000B184 A4EB0000 */  sh         $t3, 0x0($a3)
    /* BD88 8000B188 8FBF0014 */  lw         $ra, 0x14($sp)
    /* BD8C 8000B18C 03E00008 */  jr         $ra
    /* BD90 8000B190 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel stackPop

/* Removes an item from the middle and closes the gap. */
glabel stackRemoveAt
    /* BD94 8000B194 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* BD98 8000B198 AFB40028 */  sw         $s4, 0x28($sp)
    /* BD9C 8000B19C 0080A025 */  or         $s4, $a0, $zero
    /* BDA0 8000B1A0 AFBF002C */  sw         $ra, 0x2C($sp)
    /* BDA4 8000B1A4 AFB30024 */  sw         $s3, 0x24($sp)
    /* BDA8 8000B1A8 AFB20020 */  sw         $s2, 0x20($sp)
    /* BDAC 8000B1AC AFB1001C */  sw         $s1, 0x1C($sp)
    /* BDB0 8000B1B0 AFB00018 */  sw         $s0, 0x18($sp)
    /* BDB4 8000B1B4 86830000 */  lh         $v1, 0x0($s4)
    /* BDB8 8000B1B8 86900004 */  lh         $s0, 0x4($s4)
    /* BDBC 8000B1BC 24AF0001 */  addiu      $t7, $a1, 0x1
    /* BDC0 8000B1C0 8E82000C */  lw         $v0, 0xC($s4)
    /* BDC4 8000B1C4 00700019 */  multu      $v1, $s0
    /* BDC8 8000B1C8 00007012 */  mflo       $t6
    /* BDCC 8000B1CC 004E9821 */  addu       $s3, $v0, $t6
    /* BDD0 8000B1D0 00000000 */  nop
    /* BDD4 8000B1D4 01F00019 */  multu      $t7, $s0
    /* BDD8 8000B1D8 0000C012 */  mflo       $t8
    /* BDDC 8000B1DC 00588821 */  addu       $s1, $v0, $t8
    /* BDE0 8000B1E0 0233082B */  sltu       $at, $s1, $s3
    /* BDE4 8000B1E4 1020000B */  beqz       $at, .L8000B214
    /* BDE8 8000B1E8 02309023 */   subu      $s2, $s1, $s0
  .L8000B1EC:
    /* BDEC 8000B1EC 02202025 */  or         $a0, $s1, $zero
    /* BDF0 8000B1F0 02402825 */  or         $a1, $s2, $zero
    /* BDF4 8000B1F4 0C01F140 */  jal        bcopy
    /* BDF8 8000B1F8 02003025 */   or        $a2, $s0, $zero
    /* BDFC 8000B1FC 86900004 */  lh         $s0, 0x4($s4)
    /* BE00 8000B200 02308821 */  addu       $s1, $s1, $s0
    /* BE04 8000B204 0233082B */  sltu       $at, $s1, $s3
    /* BE08 8000B208 1420FFF8 */  bnez       $at, .L8000B1EC
    /* BE0C 8000B20C 02509021 */   addu      $s2, $s2, $s0
    /* BE10 8000B210 86830000 */  lh         $v1, 0x0($s4)
  .L8000B214:
    /* BE14 8000B214 2479FFFF */  addiu      $t9, $v1, -0x1
    /* BE18 8000B218 A6990000 */  sh         $t9, 0x0($s4)
    /* BE1C 8000B21C 8FBF002C */  lw         $ra, 0x2C($sp)
    /* BE20 8000B220 8FB00018 */  lw         $s0, 0x18($sp)
    /* BE24 8000B224 8FB1001C */  lw         $s1, 0x1C($sp)
    /* BE28 8000B228 8FB20020 */  lw         $s2, 0x20($sp)
    /* BE2C 8000B22C 8FB30024 */  lw         $s3, 0x24($sp)
    /* BE30 8000B230 8FB40028 */  lw         $s4, 0x28($sp)
    /* BE34 8000B234 03E00008 */  jr         $ra
    /* BE38 8000B238 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel stackRemoveAt

/* sets the stack's iterator to its start */
glabel stackIterStart
    /* BE3C 8000B23C A4800006 */  sh         $zero, 0x6($a0)
    /* BE40 8000B240 03E00008 */  jr         $ra
    /* BE44 8000B244 00000000 */   nop
endlabel stackIterStart

/* tells whether the iterator has passed the last entry */
glabel stackIterAtEnd
    /* BE48 8000B248 848E0008 */  lh         $t6, 0x8($a0)
    /* BE4C 8000B24C 848F0006 */  lh         $t7, 0x6($a0)
    /* BE50 8000B250 01CF1026 */  xor        $v0, $t6, $t7
    /* BE54 8000B254 2C420001 */  sltiu      $v0, $v0, 0x1
    /* BE58 8000B258 03E00008 */  jr         $ra
    /* BE5C 8000B25C 00000000 */   nop
endlabel stackIterAtEnd

/* returns the entry under the iterator and moves it on */
glabel stackIterNext
    /* BE60 8000B260 84820006 */  lh         $v0, 0x6($a0)
    /* BE64 8000B264 848F0004 */  lh         $t7, 0x4($a0)
    /* BE68 8000B268 8C8E000C */  lw         $t6, 0xC($a0)
    /* BE6C 8000B26C 24590001 */  addiu      $t9, $v0, 0x1
    /* BE70 8000B270 004F0019 */  multu      $v0, $t7
    /* BE74 8000B274 A4990006 */  sh         $t9, 0x6($a0)
    /* BE78 8000B278 84890006 */  lh         $t1, 0x6($a0)
    /* BE7C 8000B27C 84880002 */  lh         $t0, 0x2($a0)
    /* BE80 8000B280 0000C012 */  mflo       $t8
    /* BE84 8000B284 01D81821 */  addu       $v1, $t6, $t8
    /* BE88 8000B288 15090002 */  bne        $t0, $t1, .L8000B294
    /* BE8C 8000B28C 00601025 */   or        $v0, $v1, $zero
    /* BE90 8000B290 A4800006 */  sh         $zero, 0x6($a0)
  .L8000B294:
    /* BE94 8000B294 03E00008 */  jr         $ra
    /* BE98 8000B298 00000000 */   nop
endlabel stackIterNext

/* count equals capacity */
glabel stackIsFull
    /* BE9C 8000B29C 848F0000 */  lh         $t7, 0x0($a0)
    /* BEA0 8000B2A0 848E0002 */  lh         $t6, 0x2($a0)
    /* BEA4 8000B2A4 25F80001 */  addiu      $t8, $t7, 0x1
    /* BEA8 8000B2A8 01D81026 */  xor        $v0, $t6, $t8
    /* BEAC 8000B2AC 2C420001 */  sltiu      $v0, $v0, 0x1
    /* BEB0 8000B2B0 03E00008 */  jr         $ra
    /* BEB4 8000B2B4 00000000 */   nop
endlabel stackIsFull

/* count is 0 */
glabel stackIsEmpty
    /* BEB8 8000B2B8 84820000 */  lh         $v0, 0x0($a0)
    /* BEBC 8000B2BC 2C4E0001 */  sltiu      $t6, $v0, 0x1
    /* BEC0 8000B2C0 01C01025 */  or         $v0, $t6, $zero
    /* BEC4 8000B2C4 03E00008 */  jr         $ra
    /* BEC8 8000B2C8 00000000 */   nop
endlabel stackIsEmpty
    /* BECC 8000B2CC 00000000 */  nop
