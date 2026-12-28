# DLL 359 (id 0x8096): seqexplode (plays a sequence by a bit and explodes (effects 0x100A-0x100C); no object definition uses this DLL)
# text 0x650, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   seqexplode_ctor
dll_dtor   seqexplode_dtor
dll_export seqexplode_setup  # 0
dll_export seqexplode_control  # 1
dll_export seqexplode_update  # 2
dll_export seqexplode_print  # 3
dll_export seqexplode_free  # 4
dll_export seqexplode_getModelFlags  # 5
dll_export seqexplode_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import D_8008C950, 0x18
got_import gDLL_animseq, 0x1C
got_import bitTableSet, 0x20
got_import objDrawModel, 0x24
got_import objFreeObjectType, 0x28
got_import gDLL_modgfx, 0x2C
got_import dllLoad, 0x30
got_import dllFree, 0x34
dll_gp_relocs
    .word seqexplode_setup
    .word seqexplode_control
    .word seqexplode_print
    .word seqexplode_free
    .word seqexplode_seqCallback
    .word seqexplode_explode
dll_data_relocs
dll_got_end

dll_text

glabel seqexplode_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel seqexplode_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel seqexplode_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0040 */ lw     $v0, 0xB8($a0)
/* 0044 */ sw     $a2, 0x2C($sp)
/* 0048 */ sw     $a0, 0x28($sp)
/* 004C */ addiu  $a1, $zero, 0x1F
/* 0050 */ jalr   $t9
/* 0054 */ sw     $v0, 0x24($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $a0, 0x28($sp)
/* 0060 */ lw     $a2, 0x2C($sp)
/* 0064 */ lw     $t6, GOT_text($gp)
/* 0068 */ lw     $v0, 0x24($sp)
/* 006C */ addiu  $t6, $t6, %lo(seqexplode_seqCallback)
/* 0070 */ sw     $t6, 0xBC($a0)
/* 0074 */ lbu    $t7, 0x18($a2)
/* 0078 */ sll    $t8, $t7, 8
/* 007C */ sh     $t8, 0x4($a0)
/* 0080 */ lbu    $t9, 0x19($a2)
/* 0084 */ sll    $t0, $t9, 8
/* 0088 */ sh     $t0, 0x2($a0)
/* 008C */ lbu    $t1, 0x1A($a2)
/* 0090 */ sll    $t2, $t1, 8
/* 0094 */ sh     $t2, 0x0($a0)
/* 0098 */ sb     $zero, 0x0($v0)
/* 009C */ lbu    $t3, 0x36($a0)
/* 00A0 */ sll    $t4, $t3, 1
/* 00A4 */ sh     $t4, 0x4($v0)
/* 00A8 */ lw     $ra, 0x1C($sp)
/* 00AC */ jr     $ra
/* 00B0 */ addiu  $sp, $sp, 0x28

# export 1
glabel seqexplode_control
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x28
/* 00C4 */ sw     $ra, 0x1C($sp)
/* 00C8 */ sw     $gp, 0x18($sp)
/* 00CC */ sw     $a0, 0x28($sp)
/* 00D0 */ lw     $t6, 0x28($sp)
/* 00D4 */ addiu  $at, $zero, 0x1
/* 00D8 */ lw     $a3, 0xB8($t6)
/* 00DC */ lw     $v1, 0x4C($t6)
/* 00E0 */ lbu    $v0, 0x0($a3)
/* 00E4 */ beql   $v0, $zero, .L114
/* 00E8 */ lh     $a0, 0x22($v1)
/* 00EC */ beq    $v0, $at, .L1E4
/* 00F0 */ lw     $t3, 0x28($sp)
/* 00F4 */ addiu  $a0, $zero, 0x2
/* 00F8 */ beq    $v0, $a0, .L320
/* 00FC */ addiu  $at, $zero, 0x3
/* 0100 */ beql   $v0, $at, .L348
/* 0104 */ lw     $ra, 0x1C($sp)
/* 0108 */ b      .L348
/* 010C */ lw     $ra, 0x1C($sp)
/* 0110 */ lh     $a0, 0x22($v1)
.L114:
/* 0114 */ addiu  $at, $zero, -0x1
/* 0118 */ beql   $a0, $at, .L148
/* 011C */ addiu  $t7, $zero, 0x1
/* 0120 */ lw     $t9, GOT_bitTableGet($gp)
/* 0124 */ sw     $v1, 0x24($sp)
/* 0128 */ sw     $a3, 0x20($sp)
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ lw     $gp, 0x18($sp)
/* 0138 */ lw     $v1, 0x24($sp)
/* 013C */ beqz   $v0, .L344
/* 0140 */ lw     $a3, 0x20($sp)
/* 0144 */ addiu  $t7, $zero, 0x1
.L148:
/* 0148 */ sb     $t7, 0x0($a3)
/* 014C */ lh     $a0, 0x24($v1)
/* 0150 */ addiu  $at, $zero, -0x1
/* 0154 */ beql   $a0, $at, .L348
/* 0158 */ lw     $ra, 0x1C($sp)
/* 015C */ lw     $t9, GOT_bitTableGet($gp)
/* 0160 */ sw     $v1, 0x24($sp)
/* 0164 */ sw     $a3, 0x20($sp)
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ lw     $gp, 0x18($sp)
/* 0174 */ lw     $v1, 0x24($sp)
/* 0178 */ beqz   $v0, .L344
/* 017C */ lw     $a3, 0x20($sp)
/* 0180 */ lb     $v0, 0x20($v1)
/* 0184 */ addiu  $a0, $zero, 0x2
/* 0188 */ beqz   $v0, .L1A8
/* 018C */ nop
/* 0190 */ beq    $v0, $a0, .L1C8
/* 0194 */ addiu  $at, $zero, 0x3
/* 0198 */ beql   $v0, $at, .L348
/* 019C */ lw     $ra, 0x1C($sp)
/* 01A0 */ b      .L348
/* 01A4 */ lw     $ra, 0x1C($sp)
.L1A8:
/* 01A8 */ lw     $t9, GOT_text($gp)
/* 01AC */ addiu  $t8, $zero, 0x2
/* 01B0 */ sb     $t8, 0x0($a3)
/* 01B4 */ addiu  $t9, $t9, %lo(seqexplode_explode)
/* 01B8 */ jalr   $t9
/* 01BC */ lw     $a0, 0x28($sp)
/* 01C0 */ b      .L344
/* 01C4 */ lw     $gp, 0x18($sp)
.L1C8:
/* 01C8 */ lw     $t9, 0x28($sp)
/* 01CC */ addiu  $t2, $zero, 0x3
/* 01D0 */ lh     $t0, 0x6($t9)
/* 01D4 */ ori    $t1, $t0, 0x4000
/* 01D8 */ sh     $t1, 0x6($t9)
/* 01DC */ b      .L344
/* 01E0 */ sb     $t2, 0x0($a3)
.L1E4:
/* 01E4 */ lw     $t4, 0xDC($t3)
/* 01E8 */ beql   $t4, $zero, .L348
/* 01EC */ lw     $ra, 0x1C($sp)
/* 01F0 */ lw     $t6, GOT_D_8008C950($gp)
/* 01F4 */ lhu    $t5, 0x2($a3)
/* 01F8 */ lbu    $t6, 0x0($t6)
/* 01FC */ addu   $t7, $t5, $t6
/* 0200 */ sh     $t7, 0x2($a3)
/* 0204 */ lhu    $t8, 0x28($v1)
/* 0208 */ andi   $t0, $t7, 0xFFFF
/* 020C */ slt    $at, $t8, $t0
/* 0210 */ beql   $at, $zero, .L318
/* 0214 */ lw     $t7, 0x28($sp)
/* 0218 */ lb     $v0, 0x20($v1)
/* 021C */ addiu  $a0, $zero, 0x2
/* 0220 */ beql   $v0, $zero, .L244
/* 0224 */ lb     $a0, 0x21($v1)
/* 0228 */ beq    $v0, $a0, .L2A8
/* 022C */ addiu  $at, $zero, 0x3
/* 0230 */ beq    $v0, $at, .L310
/* 0234 */ addiu  $t6, $zero, 0x3
/* 0238 */ b      .L314
/* 023C */ sb     $t6, 0x0($a3)
/* 0240 */ lb     $a0, 0x21($v1)
.L244:
/* 0244 */ addiu  $at, $zero, -0x1
/* 0248 */ beq    $a0, $at, .L280
/* 024C */ nop
/* 0250 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0254 */ sw     $a3, 0x20($sp)
/* 0258 */ lw     $a1, 0x28($sp)
/* 025C */ lw     $t1, 0x0($t1)
/* 0260 */ addiu  $a2, $zero, -0x1
/* 0264 */ lw     $t9, 0x0($t1)
/* 0268 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x18($sp)
/* 0278 */ b      .L29C
/* 027C */ lw     $a3, 0x20($sp)
.L280:
/* 0280 */ lw     $t9, GOT_bitTableSet($gp)
/* 0284 */ lh     $a0, 0x24($v1)
/* 0288 */ sw     $a3, 0x20($sp)
/* 028C */ jalr   $t9
/* 0290 */ addiu  $a1, $zero, 0x1
/* 0294 */ lw     $gp, 0x18($sp)
/* 0298 */ lw     $a3, 0x20($sp)
.L29C:
/* 029C */ addiu  $t2, $zero, 0x3
/* 02A0 */ b      .L314
/* 02A4 */ sb     $t2, 0x0($a3)
.L2A8:
/* 02A8 */ lb     $a0, 0x21($v1)
/* 02AC */ addiu  $at, $zero, -0x1
/* 02B0 */ beq    $a0, $at, .L2E8
/* 02B4 */ nop
/* 02B8 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 02BC */ sw     $a3, 0x20($sp)
/* 02C0 */ lw     $a1, 0x28($sp)
/* 02C4 */ lw     $t3, 0x0($t3)
/* 02C8 */ addiu  $a2, $zero, -0x1
/* 02CC */ lw     $t4, 0x0($t3)
/* 02D0 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lw     $gp, 0x18($sp)
/* 02E0 */ b      .L304
/* 02E4 */ lw     $a3, 0x20($sp)
.L2E8:
/* 02E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 02EC */ lh     $a0, 0x24($v1)
/* 02F0 */ sw     $a3, 0x20($sp)
/* 02F4 */ jalr   $t9
/* 02F8 */ addiu  $a1, $zero, 0x1
/* 02FC */ lw     $gp, 0x18($sp)
/* 0300 */ lw     $a3, 0x20($sp)
.L304:
/* 0304 */ addiu  $t5, $zero, 0x3
/* 0308 */ b      .L314
/* 030C */ sb     $t5, 0x0($a3)
.L310:
/* 0310 */ sb     $t6, 0x0($a3)
.L314:
/* 0314 */ lw     $t7, 0x28($sp)
.L318:
/* 0318 */ b      .L344
/* 031C */ sw     $zero, 0xDC($t7)
.L320:
/* 0320 */ lb     $v0, 0x20($v1)
/* 0324 */ beql   $v0, $zero, .L348
/* 0328 */ lw     $ra, 0x1C($sp)
/* 032C */ beq    $v0, $a0, .L344
/* 0330 */ addiu  $at, $zero, 0x3
/* 0334 */ beql   $v0, $at, .L348
/* 0338 */ lw     $ra, 0x1C($sp)
/* 033C */ b      .L348
/* 0340 */ lw     $ra, 0x1C($sp)
.L344:
/* 0344 */ lw     $ra, 0x1C($sp)
.L348:
/* 0348 */ addiu  $sp, $sp, 0x28
/* 034C */ jr     $ra
/* 0350 */ nop

# export 2
glabel seqexplode_update
/* 0354 */ sw     $a0, 0x0($sp)
/* 0358 */ jr     $ra
/* 035C */ nop

# export 3
glabel seqexplode_print
/* 0360 */ lui    $gp, 0x0
/* 0364 */ ori    $gp, $gp, 0x0
/* 0368 */ nop
/* 036C */ addiu  $sp, $sp, -0x28
/* 0370 */ sw     $ra, 0x24($sp)
/* 0374 */ sw     $gp, 0x20($sp)
/* 0378 */ lb     $t6, 0x3F($sp)
/* 037C */ lw     $t7, 0x38($sp)
/* 0380 */ lui    $at, 0x3F80
/* 0384 */ beql   $t6, $zero, .L3A8
/* 0388 */ lw     $ra, 0x24($sp)
/* 038C */ lw     $t9, GOT_objDrawModel($gp)
/* 0390 */ mtc1   $at, $f18
/* 0394 */ sw     $t7, 0x10($sp)
/* 0398 */ jalr   $t9
/* 039C */ swc1   $f18, 0x14($sp)
/* 03A0 */ lw     $gp, 0x20($sp)
/* 03A4 */ lw     $ra, 0x24($sp)
.L3A8:
/* 03A8 */ addiu  $sp, $sp, 0x28
/* 03AC */ jr     $ra
/* 03B0 */ nop

# export 4
glabel seqexplode_free
/* 03B4 */ lui    $gp, 0x0
/* 03B8 */ ori    $gp, $gp, 0x0
/* 03BC */ nop
/* 03C0 */ addiu  $sp, $sp, -0x20
/* 03C4 */ sw     $ra, 0x1C($sp)
/* 03C8 */ sw     $gp, 0x18($sp)
/* 03CC */ sw     $a0, 0x20($sp)
/* 03D0 */ sw     $a1, 0x24($sp)
/* 03D4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 03D8 */ lw     $a0, 0x20($sp)
/* 03DC */ addiu  $a1, $zero, 0x1F
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x18($sp)
/* 03EC */ lw     $a0, 0x20($sp)
/* 03F0 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 03F4 */ lw     $t6, 0x0($t6)
/* 03F8 */ lw     $t7, 0x0($t6)
/* 03FC */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lw     $gp, 0x18($sp)
/* 040C */ lw     $ra, 0x1C($sp)
/* 0410 */ addiu  $sp, $sp, 0x20
/* 0414 */ jr     $ra
/* 0418 */ nop

# export 5
glabel seqexplode_getModelFlags
/* 041C */ sw     $a0, 0x0($sp)
/* 0420 */ or     $v0, $zero, $zero
/* 0424 */ jr     $ra
/* 0428 */ nop

# export 6
glabel seqexplode_getStateSize
/* 042C */ sw     $a0, 0x0($sp)
/* 0430 */ sw     $a1, 0x4($sp)
/* 0434 */ addiu  $v0, $zero, 0x6
/* 0438 */ jr     $ra
/* 043C */ nop

# command 1 sets its bit and blows up, command 2 only sets the bit
glabel seqexplode_seqCallback
/* 0440 */ lui    $gp, 0x0
/* 0444 */ ori    $gp, $gp, 0x0
/* 0448 */ nop
/* 044C */ addiu  $sp, $sp, -0x20
/* 0450 */ sw     $a3, 0x2C($sp)
/* 0454 */ or     $a3, $a0, $zero
/* 0458 */ sw     $ra, 0x1C($sp)
/* 045C */ sw     $gp, 0x18($sp)
/* 0460 */ sw     $a0, 0x20($sp)
/* 0464 */ sw     $a1, 0x24($sp)
/* 0468 */ sw     $a2, 0x28($sp)
/* 046C */ lw     $t6, 0x28($sp)
/* 0470 */ addiu  $at, $zero, 0x1
/* 0474 */ lw     $v0, 0x4C($a3)
/* 0478 */ lbu    $v1, 0x8D($t6)
/* 047C */ bnel   $v1, $at, .L4D0
/* 0480 */ addiu  $at, $zero, 0x2
/* 0484 */ lh     $a0, 0x24($v0)
/* 0488 */ addiu  $at, $zero, -0x1
/* 048C */ beq    $a0, $at, .L4B0
/* 0490 */ nop
/* 0494 */ lw     $t9, GOT_bitTableSet($gp)
/* 0498 */ addiu  $a1, $zero, 0x1
/* 049C */ sw     $a3, 0x20($sp)
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $gp, 0x18($sp)
/* 04AC */ lw     $a3, 0x20($sp)
.L4B0:
/* 04B0 */ lw     $t9, GOT_text($gp)
/* 04B4 */ or     $a0, $a3, $zero
/* 04B8 */ addiu  $t9, $t9, %lo(seqexplode_explode)
/* 04BC */ jalr   $t9
/* 04C0 */ nop
/* 04C4 */ b      .L4FC
/* 04C8 */ lw     $gp, 0x18($sp)
/* 04CC */ addiu  $at, $zero, 0x2
.L4D0:
/* 04D0 */ bnel   $v1, $at, .L500
/* 04D4 */ lw     $t7, 0x28($sp)
/* 04D8 */ lh     $a0, 0x24($v0)
/* 04DC */ addiu  $at, $zero, -0x1
/* 04E0 */ beql   $a0, $at, .L500
/* 04E4 */ lw     $t7, 0x28($sp)
/* 04E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 04EC */ addiu  $a1, $zero, 0x1
/* 04F0 */ jalr   $t9
/* 04F4 */ nop
/* 04F8 */ lw     $gp, 0x18($sp)
.L4FC:
/* 04FC */ lw     $t7, 0x28($sp)
.L500:
/* 0500 */ or     $v0, $zero, $zero
/* 0504 */ sb     $zero, 0x8D($t7)
/* 0508 */ lw     $ra, 0x1C($sp)
/* 050C */ jr     $ra
/* 0510 */ addiu  $sp, $sp, 0x20

# starts the three effects 0x100C, 0x100B and 0x100A
glabel seqexplode_explode
/* 0514 */ lui    $gp, 0x0
/* 0518 */ ori    $gp, $gp, 0x0
/* 051C */ nop
/* 0520 */ addiu  $sp, $sp, -0x30
/* 0524 */ sw     $ra, 0x24($sp)
/* 0528 */ sw     $gp, 0x20($sp)
/* 052C */ sw     $a0, 0x30($sp)
/* 0530 */ lw     $t9, GOT_dllLoad($gp)
/* 0534 */ addiu  $a0, $zero, 0x100C
/* 0538 */ addiu  $a1, $zero, 0x1
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ addiu  $t6, $zero, -0x1
/* 0548 */ sw     $v0, 0x2C($sp)
/* 054C */ sw     $t6, 0x10($sp)
/* 0550 */ sw     $zero, 0x14($sp)
/* 0554 */ lw     $t7, 0x0($v0)
/* 0558 */ lui    $a3, 0x1
/* 055C */ lw     $gp, 0x20($sp)
/* 0560 */ lw     $t9, 0x4($t7)
/* 0564 */ ori    $a3, $a3, 0x4
/* 0568 */ lw     $a0, 0x30($sp)
/* 056C */ or     $a1, $zero, $zero
/* 0570 */ jalr   $t9
/* 0574 */ or     $a2, $zero, $zero
/* 0578 */ lw     $gp, 0x20($sp)
/* 057C */ lw     $a0, 0x2C($sp)
/* 0580 */ lw     $t9, GOT_dllFree($gp)
/* 0584 */ jalr   $t9
/* 0588 */ nop
/* 058C */ lw     $gp, 0x20($sp)
/* 0590 */ addiu  $a0, $zero, 0x100B
/* 0594 */ addiu  $a1, $zero, 0x1
/* 0598 */ lw     $t9, GOT_dllLoad($gp)
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ addiu  $t8, $zero, -0x1
/* 05A8 */ sw     $v0, 0x2C($sp)
/* 05AC */ sw     $t8, 0x10($sp)
/* 05B0 */ sw     $zero, 0x14($sp)
/* 05B4 */ lw     $t0, 0x0($v0)
/* 05B8 */ lui    $a3, 0x1
/* 05BC */ lw     $gp, 0x20($sp)
/* 05C0 */ lw     $t9, 0x4($t0)
/* 05C4 */ ori    $a3, $a3, 0x4
/* 05C8 */ lw     $a0, 0x30($sp)
/* 05CC */ or     $a1, $zero, $zero
/* 05D0 */ jalr   $t9
/* 05D4 */ or     $a2, $zero, $zero
/* 05D8 */ lw     $gp, 0x20($sp)
/* 05DC */ lw     $a0, 0x2C($sp)
/* 05E0 */ lw     $t9, GOT_dllFree($gp)
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x20($sp)
/* 05F0 */ addiu  $a0, $zero, 0x100A
/* 05F4 */ addiu  $a1, $zero, 0x1
/* 05F8 */ lw     $t9, GOT_dllLoad($gp)
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ addiu  $t1, $zero, -0x1
/* 0608 */ sw     $t1, 0x10($sp)
/* 060C */ sw     $zero, 0x14($sp)
/* 0610 */ lw     $t2, 0x0($v0)
/* 0614 */ lui    $a3, 0x1
/* 0618 */ lw     $gp, 0x20($sp)
/* 061C */ lw     $t9, 0x4($t2)
/* 0620 */ ori    $a3, $a3, 0x4
/* 0624 */ lw     $a0, 0x30($sp)
/* 0628 */ or     $a1, $zero, $zero
/* 062C */ jalr   $t9
/* 0630 */ or     $a2, $zero, $zero
/* 0634 */ lw     $gp, 0x20($sp)
/* 0638 */ lw     $ra, 0x24($sp)
/* 063C */ addiu  $sp, $sp, 0x30
/* 0640 */ jr     $ra
/* 0644 */ nop
/* 0648 */ nop
/* 064C */ nop
