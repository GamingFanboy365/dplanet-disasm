# DLL 497 (id 0x8120): NWtricky (objects: NWtricky)
# text 0x8F0, rodata 0x40, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   NWtricky_ctor
dll_dtor   NWtricky_dtor
dll_export NWtricky_setup  # 0
dll_export NWtricky_control  # 1
dll_export NWtricky_update  # 2
dll_export NWtricky_print  # 3
dll_export NWtricky_free  # 4
dll_export NWtricky_getModelFlags  # 5
dll_export NWtricky_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import bitTableGet, 0x14
got_import bitTableSet, 0x18
got_import objGetSidekick, 0x1C
got_import gDLL_amsfx, 0x20
got_import D_8008C958, 0x24
got_import objGetPlayer, 0x28
got_import objFindByPlacementId, 0x2C
got_import vec3fDistanceSquared, 0x30
got_import gDLL_subtitles, 0x34
got_import joyGetPressedRaw, 0x38
got_import gDLL_hud, 0x3C
dll_gp_relocs
    .word NWtricky_setup
    .word NWtricky_control
    .word NWtricky_free
    .word NWtricky_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel NWtricky_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWtricky_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWtricky_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a0, 0x20($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ sw     $a2, 0x28($sp)
/* 0040 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0044 */ lw     $t6, 0x20($sp)
/* 0048 */ lw     $t7, 0x0($t7)
/* 004C */ lw     $s0, 0xB8($t6)
/* 0050 */ lw     $t8, 0x0($t7)
/* 0054 */ lw     $t9, 0x94($t8)  # gDLL_gameplay[36]
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ sw     $v0, 0x8($s0)
/* 0068 */ sb     $zero, 0x1($s0)
/* 006C */ sb     $zero, 0x2($s0)
/* 0070 */ lw     $t9, GOT_bitTableGet($gp)
/* 0074 */ addiu  $a0, $zero, 0xD3
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ bnez   $v0, .LA8
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ lw     $t9, GOT_bitTableSet($gp)
/* 008C */ addiu  $a0, $zero, 0x4E3
/* 0090 */ addiu  $a1, $zero, 0xFF
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ b      .LB0
/* 00A4 */ sb     $zero, 0x0($s0)
.LA8:
/* 00A8 */ addiu  $t0, $zero, 0x2
/* 00AC */ sb     $t0, 0x0($s0)
.LB0:
/* 00B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00B4 */ addiu  $a0, $zero, 0x4D4
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ bnez   $v0, .L114
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ lw     $t9, GOT_objGetSidekick($gp)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ beqz   $v0, .L114
/* 00DC */ or     $a0, $v0, $zero
/* 00E0 */ lw     $t1, 0x68($v0)
/* 00E4 */ lw     $a1, 0x20($sp)
/* 00E8 */ lw     $t2, 0x0($t1)
/* 00EC */ lw     $t9, 0x5C($t2)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ addiu  $a0, $zero, 0x4D4
/* 0100 */ addiu  $a1, $zero, 0x1
/* 0104 */ lw     $t9, GOT_bitTableSet($gp)
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lw     $gp, 0x18($sp)
.L114:
/* 0114 */ lw     $t3, GOT_text($gp)
/* 0118 */ lw     $t4, 0x20($sp)
/* 011C */ addiu  $t3, $t3, %lo(NWtricky_seqCallback)
/* 0120 */ sw     $t3, 0xBC($t4)
/* 0124 */ lw     $ra, 0x1C($sp)
/* 0128 */ lw     $s0, 0x14($sp)
/* 012C */ jr     $ra
/* 0130 */ addiu  $sp, $sp, 0x20

# export 1
glabel NWtricky_control
/* 0134 */ lui    $gp, 0x0
/* 0138 */ ori    $gp, $gp, 0x0
/* 013C */ nop
/* 0140 */ addiu  $sp, $sp, -0x50
/* 0144 */ sw     $ra, 0x2C($sp)
/* 0148 */ sw     $gp, 0x28($sp)
/* 014C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0150 */ lw     $v1, 0xB8($a0)
/* 0154 */ jalr   $t9
/* 0158 */ sw     $v1, 0x4C($sp)
/* 015C */ lw     $gp, 0x28($sp)
/* 0160 */ lw     $v1, 0x4C($sp)
/* 0164 */ beqz   $v0, .L528
/* 0168 */ sw     $v0, 0x48($sp)
/* 016C */ lbu    $v0, 0x0($v1)
/* 0170 */ addiu  $at, $zero, 0x1
/* 0174 */ beqz   $v0, .L194
/* 0178 */ nop
/* 017C */ beq    $v0, $at, .L230
/* 0180 */ addiu  $at, $zero, 0x2
/* 0184 */ beq    $v0, $at, .L334
/* 0188 */ nop
/* 018C */ b      .L52C
/* 0190 */ lw     $ra, 0x2C($sp)
.L194:
/* 0194 */ lw     $t9, GOT_bitTableGet($gp)
/* 0198 */ addiu  $a0, $zero, 0xD3
/* 019C */ sw     $v1, 0x4C($sp)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x28($sp)
/* 01AC */ beqz   $v0, .L1F4
/* 01B0 */ lw     $v1, 0x4C($sp)
/* 01B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01B8 */ addiu  $a0, $zero, 0x8
/* 01BC */ addiu  $a1, $zero, 0x1
/* 01C0 */ jalr   $t9
/* 01C4 */ sw     $v1, 0x4C($sp)
/* 01C8 */ lw     $gp, 0x28($sp)
/* 01CC */ addiu  $a0, $zero, 0x4E4
/* 01D0 */ addiu  $a1, $zero, 0x1
/* 01D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $v1, 0x4C($sp)
/* 01E4 */ lw     $gp, 0x28($sp)
/* 01E8 */ addiu  $t6, $zero, 0x2
/* 01EC */ b      .L528
/* 01F0 */ sb     $t6, 0x0($v1)
.L1F4:
/* 01F4 */ lw     $a0, 0x48($sp)
/* 01F8 */ sw     $v1, 0x4C($sp)
/* 01FC */ lw     $t8, 0x68($a0)
/* 0200 */ lw     $t9, 0x0($t8)
/* 0204 */ lw     $t9, 0x64($t9)
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x28($sp)
/* 0214 */ beqz   $v0, .L528
/* 0218 */ lw     $v1, 0x4C($sp)
/* 021C */ mtc1   $zero, $f4
/* 0220 */ addiu  $t0, $zero, 0x1
/* 0224 */ sb     $t0, 0x0($v1)
/* 0228 */ b      .L528
/* 022C */ swc1   $f4, 0x4($v1)
.L230:
/* 0230 */ lw     $t9, GOT_bitTableGet($gp)
/* 0234 */ addiu  $a0, $zero, 0xD3
/* 0238 */ sw     $v1, 0x4C($sp)
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x28($sp)
/* 0248 */ beqz   $v0, .L2C0
/* 024C */ lw     $v1, 0x4C($sp)
/* 0250 */ lw     $a0, 0x48($sp)
/* 0254 */ sw     $v1, 0x4C($sp)
/* 0258 */ or     $a1, $zero, $zero
/* 025C */ lw     $t1, 0x68($a0)
/* 0260 */ or     $a2, $zero, $zero
/* 0264 */ lw     $t2, 0x0($t1)
/* 0268 */ lw     $t9, 0x58($t2)
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x28($sp)
/* 0278 */ lw     $a0, 0x48($sp)
/* 027C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0280 */ lw     $t3, 0x0($t3)
/* 0284 */ lw     $t4, 0x0($t3)
/* 0288 */ lw     $t9, 0x20($t4)  # gDLL_amsfx[7]
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lw     $gp, 0x28($sp)
/* 0298 */ addiu  $a0, $zero, 0x4E3
/* 029C */ or     $a1, $zero, $zero
/* 02A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $v1, 0x4C($sp)
/* 02B0 */ lw     $gp, 0x28($sp)
/* 02B4 */ addiu  $t5, $zero, 0x2
/* 02B8 */ b      .L528
/* 02BC */ sb     $t5, 0x0($v1)
.L2C0:
/* 02C0 */ lui    $at, 0x4416
/* 02C4 */ mtc1   $at, $f2
/* 02C8 */ lw     $at, GOT_D_8008C958($gp)
/* 02CC */ lwc1   $f6, 0x4($v1)
/* 02D0 */ lwc1   $f8, 0x0($at)
/* 02D4 */ add.s  $f10, $f6, $f8
/* 02D8 */ swc1   $f10, 0x4($v1)
/* 02DC */ lwc1   $f0, 0x4($v1)
/* 02E0 */ c.le.s $f2, $f0
/* 02E4 */ nop
/* 02E8 */ bc1fl  .L52C
/* 02EC */ lw     $ra, 0x2C($sp)
/* 02F0 */ sub.s  $f16, $f0, $f2
/* 02F4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 02F8 */ addiu  $a1, $zero, 0x222
/* 02FC */ addiu  $a2, $zero, 0x7F
/* 0300 */ swc1   $f16, 0x4($v1)
/* 0304 */ lw     $t6, 0x0($t6)
/* 0308 */ sw     $zero, 0x18($sp)
/* 030C */ sw     $zero, 0x14($sp)
/* 0310 */ sw     $zero, 0x10($sp)
/* 0314 */ lw     $t7, 0x0($t6)
/* 0318 */ lw     $a0, 0x48($sp)
/* 031C */ or     $a3, $zero, $zero
/* 0320 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ b      .L528
/* 0330 */ lw     $gp, 0x28($sp)
.L334:
/* 0334 */ lw     $at, GOT_D_8008C958($gp)
/* 0338 */ lwc1   $f18, 0x4($v1)
/* 033C */ lwc1   $f4, 0x0($at)
/* 0340 */ lui    $at, 0x44FA
/* 0344 */ mtc1   $at, $f10
/* 0348 */ add.s  $f6, $f18, $f4
/* 034C */ swc1   $f6, 0x4($v1)
/* 0350 */ lwc1   $f8, 0x4($v1)
/* 0354 */ c.le.s $f10, $f8
/* 0358 */ nop
/* 035C */ bc1f   .L4F8
/* 0360 */ nop
/* 0364 */ lw     $t9, GOT_bitTableGet($gp)
/* 0368 */ addiu  $a0, $zero, 0x4E3
/* 036C */ sw     $v1, 0x4C($sp)
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ addiu  $at, $zero, 0xFF
/* 037C */ lw     $gp, 0x28($sp)
/* 0380 */ bne    $v0, $at, .L4F8
/* 0384 */ lw     $v1, 0x4C($sp)
/* 0388 */ mtc1   $zero, $f16
/* 038C */ lw     $t8, 0x8($v1)
/* 0390 */ swc1   $f16, 0x4($v1)
/* 0394 */ lbu    $t0, 0x0($t8)
/* 0398 */ slti   $at, $t0, 0x4
/* 039C */ beqz   $at, .L3C0
/* 03A0 */ nop
/* 03A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 03A8 */ addiu  $a0, $zero, 0x4E3
/* 03AC */ addiu  $a1, $zero, 0x1
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ b      .L4F8
/* 03BC */ lw     $gp, 0x28($sp)
.L3C0:
/* 03C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 03C4 */ addiu  $a0, $zero, 0x111
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ bnez   $v0, .L4F8
/* 03D4 */ lw     $gp, 0x28($sp)
/* 03D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 03DC */ addiu  $a0, $zero, 0x4E4
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ beqz   $v0, .L4F8
/* 03EC */ lw     $gp, 0x28($sp)
/* 03F0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x28($sp)
/* 0400 */ sw     $v0, 0x44($sp)
/* 0404 */ addiu  $a0, $zero, 0x1785
/* 0408 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ lw     $gp, 0x28($sp)
/* 0418 */ lw     $a2, 0x44($sp)
/* 041C */ lw     $t1, 0x4C($v0)
/* 0420 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0424 */ addiu  $a2, $a2, 0x18
/* 0428 */ or     $a1, $a2, $zero
/* 042C */ sw     $a2, 0x34($sp)
/* 0430 */ addiu  $a0, $v0, 0x18
/* 0434 */ jalr   $t9
/* 0438 */ sw     $t1, 0x3C($sp)
/* 043C */ lw     $t2, 0x3C($sp)
/* 0440 */ lw     $gp, 0x28($sp)
/* 0444 */ lw     $a2, 0x34($sp)
/* 0448 */ lbu    $v0, 0x23($t2)
/* 044C */ multu  $v0, $v0
/* 0450 */ mflo   $t3
/* 0454 */ mtc1   $t3, $f18
/* 0458 */ nop
/* 045C */ cvt.s.w $f4, $f18
/* 0460 */ c.le.s $f0, $f4
/* 0464 */ nop
/* 0468 */ bc1f   .L4F8
/* 046C */ nop
/* 0470 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0474 */ lw     $a1, 0x48($sp)
/* 0478 */ or     $a0, $a2, $zero
/* 047C */ jalr   $t9
/* 0480 */ addiu  $a1, $a1, 0x18
/* 0484 */ lw     $gp, 0x28($sp)
/* 0488 */ lw     $at, GOT_ro($gp)
/* 048C */ lwc1   $f6, %lo(ro_30)($at)
/* 0490 */ c.le.s $f0, $f6
/* 0494 */ nop
/* 0498 */ bc1f   .L4F8
/* 049C */ nop
/* 04A0 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 04A4 */ sw     $zero, 0x10($sp)
/* 04A8 */ sw     $zero, 0x14($sp)
/* 04AC */ lw     $t4, 0x0($t4)
/* 04B0 */ sw     $zero, 0x18($sp)
/* 04B4 */ lw     $a0, 0x48($sp)
/* 04B8 */ lw     $t5, 0x0($t4)
/* 04BC */ addiu  $a1, $zero, 0x4BC
/* 04C0 */ addiu  $a2, $zero, 0x7F
/* 04C4 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 04C8 */ or     $a3, $zero, $zero
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $gp, 0x28($sp)
/* 04D8 */ addiu  $a0, $zero, 0xBE
/* 04DC */ lw     $t6, GOT_gDLL_subtitles($gp)
/* 04E0 */ lw     $t6, 0x0($t6)
/* 04E4 */ lw     $t7, 0x0($t6)
/* 04E8 */ lw     $t9, 0x10($t7)  # gDLL_subtitles[3]
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lw     $gp, 0x28($sp)
.L4F8:
/* 04F8 */ lw     $t9, GOT_bitTableGet($gp)
/* 04FC */ addiu  $a0, $zero, 0x25
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ beqz   $v0, .L528
/* 050C */ lw     $gp, 0x28($sp)
/* 0510 */ lw     $t9, GOT_bitTableSet($gp)
/* 0514 */ addiu  $a0, $zero, 0x3F8
/* 0518 */ addiu  $a1, $zero, 0x1
/* 051C */ jalr   $t9
/* 0520 */ nop
/* 0524 */ lw     $gp, 0x28($sp)
.L528:
/* 0528 */ lw     $ra, 0x2C($sp)
.L52C:
/* 052C */ addiu  $sp, $sp, 0x50
/* 0530 */ jr     $ra
/* 0534 */ nop

# export 2
glabel NWtricky_update
/* 0538 */ sw     $a0, 0x0($sp)
/* 053C */ jr     $ra
/* 0540 */ nop

# export 3
glabel NWtricky_print
/* 0544 */ sw     $a0, 0x0($sp)
/* 0548 */ sw     $a1, 0x4($sp)
/* 054C */ sw     $a2, 0x8($sp)
/* 0550 */ sw     $a3, 0xC($sp)
/* 0554 */ jr     $ra
/* 0558 */ nop

# export 4
glabel NWtricky_free
/* 055C */ lui    $gp, 0x0
/* 0560 */ ori    $gp, $gp, 0x0
/* 0564 */ nop
/* 0568 */ addiu  $sp, $sp, -0x20
/* 056C */ sw     $ra, 0x1C($sp)
/* 0570 */ sw     $gp, 0x18($sp)
/* 0574 */ sw     $a0, 0x20($sp)
/* 0578 */ sw     $a1, 0x24($sp)
/* 057C */ lw     $t9, GOT_bitTableGet($gp)
/* 0580 */ addiu  $a0, $zero, 0xD3
/* 0584 */ jalr   $t9
/* 0588 */ nop
/* 058C */ beqz   $v0, .L5DC
/* 0590 */ lw     $gp, 0x18($sp)
/* 0594 */ lw     $t9, GOT_bitTableGet($gp)
/* 0598 */ addiu  $a0, $zero, 0x4E3
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ bnez   $v0, .L5DC
/* 05A8 */ lw     $gp, 0x18($sp)
/* 05AC */ lw     $t9, GOT_bitTableSet($gp)
/* 05B0 */ addiu  $a0, $zero, 0x4E3
/* 05B4 */ addiu  $a1, $zero, 0xFF
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ lw     $gp, 0x18($sp)
/* 05C4 */ addiu  $a0, $zero, 0x4E4
/* 05C8 */ addiu  $a1, $zero, 0x1
/* 05CC */ lw     $t9, GOT_bitTableSet($gp)
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $gp, 0x18($sp)
.L5DC:
/* 05DC */ lw     $ra, 0x1C($sp)
/* 05E0 */ addiu  $sp, $sp, 0x20
/* 05E4 */ jr     $ra
/* 05E8 */ nop

# export 5
glabel NWtricky_getModelFlags
/* 05EC */ sw     $a0, 0x0($sp)
/* 05F0 */ or     $v0, $zero, $zero
/* 05F4 */ jr     $ra
/* 05F8 */ nop

# export 6
glabel NWtricky_getStateSize
/* 05FC */ sw     $a0, 0x0($sp)
/* 0600 */ sw     $a1, 0x4($sp)
/* 0604 */ addiu  $v0, $zero, 0xC
/* 0608 */ jr     $ra
/* 060C */ nop

# Lesson for the sidekick: turns on its commands and waits until C button and A are pressed.
glabel NWtricky_seqCallback
/* 0610 */ lui    $gp, 0x0
/* 0614 */ ori    $gp, $gp, 0x0
/* 0618 */ nop
/* 061C */ addiu  $sp, $sp, -0x28
/* 0620 */ sw     $a3, 0x34($sp)
/* 0624 */ or     $a3, $a2, $zero
/* 0628 */ sw     $ra, 0x1C($sp)
/* 062C */ sw     $gp, 0x18($sp)
/* 0630 */ sw     $s0, 0x14($sp)
/* 0634 */ sw     $a1, 0x2C($sp)
/* 0638 */ sw     $a2, 0x30($sp)
/* 063C */ lw     $t1, 0xB8($a0)
/* 0640 */ or     $s0, $zero, $zero
/* 0644 */ lbu    $t6, 0x1($t1)
/* 0648 */ bnez   $t6, .L8AC
/* 064C */ nop
/* 0650 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0654 */ sw     $a3, 0x30($sp)
/* 0658 */ sw     $t1, 0x24($sp)
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ sw     $v0, 0x20($sp)
/* 0668 */ lw     $t7, 0x68($v0)
/* 066C */ lw     $gp, 0x18($sp)
/* 0670 */ or     $a0, $v0, $zero
/* 0674 */ lw     $t8, 0x0($t7)
/* 0678 */ addiu  $a1, $zero, 0x1
/* 067C */ lw     $t9, 0x3C($t8)
/* 0680 */ jalr   $t9
/* 0684 */ nop
/* 0688 */ lw     $a0, 0x20($sp)
/* 068C */ lw     $gp, 0x18($sp)
/* 0690 */ addiu  $a1, $zero, 0x2
/* 0694 */ lw     $t2, 0x68($a0)
/* 0698 */ lw     $t3, 0x0($t2)
/* 069C */ lw     $t9, 0x3C($t3)
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ lw     $a0, 0x20($sp)
/* 06AC */ lw     $gp, 0x18($sp)
/* 06B0 */ addiu  $a1, $zero, 0x3
/* 06B4 */ lw     $t4, 0x68($a0)
/* 06B8 */ lw     $t5, 0x0($t4)
/* 06BC */ lw     $t9, 0x3C($t5)
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ lw     $a0, 0x20($sp)
/* 06CC */ lw     $gp, 0x18($sp)
/* 06D0 */ addiu  $a1, $zero, 0x4
/* 06D4 */ lw     $t6, 0x68($a0)
/* 06D8 */ lw     $t7, 0x0($t6)
/* 06DC */ lw     $t9, 0x3C($t7)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ lw     $a0, 0x20($sp)
/* 06EC */ lw     $gp, 0x18($sp)
/* 06F0 */ addiu  $a1, $zero, 0x5
/* 06F4 */ lw     $t8, 0x68($a0)
/* 06F8 */ lw     $t2, 0x0($t8)
/* 06FC */ lw     $t9, 0x3C($t2)
/* 0700 */ jalr   $t9
/* 0704 */ nop
/* 0708 */ lw     $a0, 0x20($sp)
/* 070C */ lw     $gp, 0x18($sp)
/* 0710 */ or     $a1, $zero, $zero
/* 0714 */ lw     $t3, 0x68($a0)
/* 0718 */ lw     $t4, 0x0($t3)
/* 071C */ lw     $t9, 0x3C($t4)
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ lw     $t1, 0x24($sp)
/* 072C */ lw     $gp, 0x18($sp)
/* 0730 */ lw     $a3, 0x30($sp)
/* 0734 */ lbu    $v0, 0x2($t1)
/* 0738 */ addiu  $t0, $zero, 0x1
/* 073C */ beql   $v0, $zero, .L760
/* 0740 */ lbu    $a1, 0x98($a3)
/* 0744 */ beq    $v0, $t0, .L7A0
/* 0748 */ addiu  $a0, $zero, 0x2
/* 074C */ beql   $v0, $a0, .L828
/* 0750 */ lbu    $a1, 0x98($a3)
/* 0754 */ b      .L888
/* 0758 */ nop
/* 075C */ lbu    $a1, 0x98($a3)
.L760:
/* 0760 */ or     $v1, $zero, $zero
/* 0764 */ or     $v0, $a3, $zero
/* 0768 */ blez   $a1, .L888
/* 076C */ addiu  $a2, $zero, 0x3
/* 0770 */ addiu  $a0, $zero, 0x1
.L774:
/* 0774 */ lbu    $t5, 0x8E($v0)
/* 0778 */ addiu  $v1, $v1, 0x1
/* 077C */ bnel   $a2, $t5, .L790
/* 0780 */ slt    $at, $v1, $a1
/* 0784 */ sb     $a0, 0x2($t1)
/* 0788 */ lbu    $a1, 0x98($a3)
/* 078C */ slt    $at, $v1, $a1
.L790:
/* 0790 */ bnez   $at, .L774
/* 0794 */ addiu  $v0, $v0, 0x1
/* 0798 */ b      .L888
/* 079C */ nop
.L7A0:
/* 07A0 */ lw     $t9, GOT_joyGetPressedRaw($gp)
/* 07A4 */ or     $a0, $zero, $zero
/* 07A8 */ sw     $a3, 0x30($sp)
/* 07AC */ jalr   $t9
/* 07B0 */ sw     $t1, 0x24($sp)
/* 07B4 */ lw     $a3, 0x30($sp)
/* 07B8 */ lw     $gp, 0x18($sp)
/* 07BC */ addiu  $t0, $zero, 0x1
/* 07C0 */ lbu    $a1, 0x98($a3)
/* 07C4 */ lw     $t1, 0x24($sp)
/* 07C8 */ addiu  $a2, $zero, 0x4
/* 07CC */ blez   $a1, .L804
/* 07D0 */ or     $v0, $a3, $zero
/* 07D4 */ lbu    $v1, 0x8E($v0)
.L7D8:
/* 07D8 */ addiu  $v0, $v0, 0x1
/* 07DC */ bne    $a2, $v1, .L7EC
/* 07E0 */ addiu  $t6, $zero, 0x2
/* 07E4 */ b      .L804
/* 07E8 */ sb     $t6, 0x2($t1)
.L7EC:
/* 07EC */ bne    $t0, $v1, .L7F8
/* 07F0 */ addu   $a0, $a1, $a3
/* 07F4 */ or     $s0, $a2, $zero
.L7F8:
/* 07F8 */ sltu   $at, $v0, $a0
/* 07FC */ bnel   $at, $zero, .L7D8
/* 0800 */ lbu    $v1, 0x8E($v0)
.L804:
/* 0804 */ lw     $t9, GOT_joyGetPressedRaw($gp)
/* 0808 */ or     $a0, $zero, $zero
/* 080C */ jalr   $t9
/* 0810 */ nop
/* 0814 */ andi   $t7, $v0, 0x4
/* 0818 */ or     $s0, $s0, $t7
/* 081C */ b      .L888
/* 0820 */ lw     $gp, 0x18($sp)
/* 0824 */ lbu    $a1, 0x98($a3)
.L828:
/* 0828 */ or     $v0, $a3, $zero
/* 082C */ blez   $a1, .L854
/* 0830 */ addu   $v1, $a1, $a3
/* 0834 */ lbu    $t8, 0x8E($v0)
.L838:
/* 0838 */ addiu  $v0, $v0, 0x1
/* 083C */ sltu   $at, $v0, $v1
/* 0840 */ bne    $a0, $t8, .L84C
/* 0844 */ nop
/* 0848 */ ori    $s0, $zero, 0x8000
.L84C:
/* 084C */ bnel   $at, $zero, .L838
/* 0850 */ lbu    $t8, 0x8E($v0)
.L854:
/* 0854 */ lw     $t9, GOT_joyGetPressedRaw($gp)
/* 0858 */ or     $a0, $zero, $zero
/* 085C */ sw     $t1, 0x24($sp)
/* 0860 */ jalr   $t9
/* 0864 */ nop
/* 0868 */ andi   $t2, $v0, 0x8000
/* 086C */ or     $s0, $s0, $t2
/* 0870 */ andi   $t3, $s0, 0x8000
/* 0874 */ lw     $gp, 0x18($sp)
/* 0878 */ beqz   $t3, .L888
/* 087C */ lw     $t1, 0x24($sp)
/* 0880 */ addiu  $a0, $zero, 0x1
/* 0884 */ sb     $a0, 0x1($t1)
.L888:
/* 0888 */ lw     $t4, GOT_gDLL_hud($gp)
/* 088C */ or     $a0, $s0, $zero
/* 0890 */ lw     $t4, 0x0($t4)
/* 0894 */ lw     $t9, 0x0($t4)
/* 0898 */ lw     $t9, 0x44($t9)  # gDLL_hud[16]
/* 089C */ jalr   $t9
/* 08A0 */ nop
/* 08A4 */ b      .L8CC
/* 08A8 */ lw     $gp, 0x18($sp)
.L8AC:
/* 08AC */ lw     $t5, GOT_gDLL_hud($gp)
/* 08B0 */ addiu  $a0, $zero, -0x1
/* 08B4 */ lw     $t5, 0x0($t5)
/* 08B8 */ lw     $t6, 0x0($t5)
/* 08BC */ lw     $t9, 0x44($t6)  # gDLL_hud[16]
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ lw     $gp, 0x18($sp)
.L8CC:
/* 08CC */ or     $v0, $zero, $zero
/* 08D0 */ lw     $ra, 0x1C($sp)
/* 08D4 */ lw     $s0, 0x14($sp)
/* 08D8 */ addiu  $sp, $sp, 0x28
/* 08DC */ jr     $ra
/* 08E0 */ nop
/* 08E4 */ nop
/* 08E8 */ nop
/* 08EC */ nop

dll_rodata
ro_0:
    .asciz "menu start\n"
    .balign 4
    .asciz "menu cbuttons %d\n"
    .balign 4
    .asciz "menu a button\n"
    .balign 4
ro_30:
    .word 0x461C4000  # 10000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
