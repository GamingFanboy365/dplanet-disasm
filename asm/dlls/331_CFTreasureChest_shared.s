# DLL 331 (id 0x807A): CFTreasureChest_shared (objects: CFTreasureChest, CFBigTreasureCh, CFCrate, NWbigrock, VFP_PowerBolt, DFP_PowerBolt, DFP_blockwall, DFP_dish ... (39))
# text 0x2030, rodata 0x240, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CFTreasureChest_shared_ctor
dll_dtor   CFTreasureChest_shared_dtor
dll_export CFTreasureChest_shared_setup  # 0
dll_export CFTreasureChest_shared_control  # 1
dll_export CFTreasureChest_shared_update  # 2
dll_export CFTreasureChest_shared_print  # 3
dll_export CFTreasureChest_shared_free  # 4
dll_export CFTreasureChest_shared_getModelFlags  # 5
dll_export CFTreasureChest_shared_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_800155C4, 0x14
got_import func_80023914, 0x18
got_import func_80003800, 0x1C
got_import D_8008C958, 0x20
got_import D_8008C9C4, 0x24
got_import func_8001621C, 0x28
got_import func_80060B20, 0x2C
got_import func_8003168C, 0x30
got_import func_80022338, 0x34
got_import D_8008C97C, 0x38
got_import D_8008C950, 0x3C
got_import dllLoad, 0x40
got_import dllFree, 0x44
got_import func_80014670, 0x48
got_import func_80025F40, 0x4C
got_import D_8008C9A4, 0x50
got_import func_80003B70, 0x54
got_import func_80026940, 0x58
got_import sqrtf, 0x5C
got_import func_80000450, 0x60
got_import func_80035000, 0x64
got_import D_8008C9B4, 0x68
dll_gp_relocs
    .word CFTreasureChest_shared_setup
    .word CFTreasureChest_shared_control
    .word CFTreasureChest_shared_func_1D34
    .word CFTreasureChest_shared_print
    .word CFTreasureChest_shared_free
dll_data_relocs
dll_got_end

dll_text

glabel CFTreasureChest_shared_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFTreasureChest_shared_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFTreasureChest_shared_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ lui    $at, 0x3F80
/* 002C */ sw     $a2, 0x38($sp)
/* 0030 */ mtc1   $at, $f2
/* 0034 */ or     $a2, $a0, $zero
/* 0038 */ sw     $ra, 0x1C($sp)
/* 003C */ sw     $gp, 0x18($sp)
/* 0040 */ sw     $a0, 0x30($sp)
/* 0044 */ lh     $v0, 0x0($a1)
/* 0048 */ lw     $v1, 0xB8($a2)
/* 004C */ slti   $at, $v0, 0x1D8
/* 0050 */ bnez   $at, .L110
/* 0054 */ swc1   $f2, 0x2C($v1)
/* 0058 */ slti   $at, $v0, 0x296
/* 005C */ bnez   $at, .L94
/* 0060 */ addiu  $at, $zero, 0x2B7
/* 0064 */ beq    $v0, $at, .L52C
/* 0068 */ addiu  $at, $zero, 0x2BB
/* 006C */ beq    $v0, $at, .L1B8
/* 0070 */ addiu  $at, $zero, 0x2BC
/* 0074 */ beq    $v0, $at, .L390
/* 0078 */ addiu  $at, $zero, 0x492
/* 007C */ beq    $v0, $at, .L1DC
/* 0080 */ addiu  $at, $zero, 0x4BF
/* 0084 */ beql   $v0, $at, .L4D8
/* 0088 */ lb     $t1, 0x18($a1)
/* 008C */ b      .L7C0
/* 0090 */ lw     $ra, 0x1C($sp)
.L94:
/* 0094 */ slti   $at, $v0, 0x217
/* 0098 */ bnez   $at, .LEC
/* 009C */ slti   $at, $v0, 0x23C
/* 00A0 */ bnez   $at, .LD0
/* 00A4 */ addiu  $t6, $v0, -0x271
/* 00A8 */ sltiu  $at, $t6, 0x25
/* 00AC */ beqz   $at, .L7BC
/* 00B0 */ or     $a3, $v0, $zero
/* 00B4 */ lw     $at, GOT_ro($gp)
/* 00B8 */ sll    $t6, $t6, 2
/* 00BC */ addu   $at, $at, $t6
/* 00C0 */ lw     $t6, %lo(jtbl_B8)($at)
/* 00C4 */ addu   $t6, $t6, $gp
/* 00C8 */ jr     $t6
/* 00CC */ nop
.LD0:
/* 00D0 */ addiu  $at, $zero, 0x221
/* 00D4 */ beq    $v0, $at, .L390
/* 00D8 */ addiu  $at, $zero, 0x23B
/* 00DC */ beql   $v0, $at, .L1E0
/* 00E0 */ lb     $t4, 0x18($a1)
/* 00E4 */ b      .L7C0
/* 00E8 */ lw     $ra, 0x1C($sp)
.LEC:
/* 00EC */ addiu  $at, $zero, 0x1E6
/* 00F0 */ beq    $v0, $at, .L1DC
/* 00F4 */ addiu  $at, $zero, 0x201
/* 00F8 */ beq    $v0, $at, .L1DC
/* 00FC */ addiu  $at, $zero, 0x216
/* 0100 */ beql   $v0, $at, .L37C
/* 0104 */ lb     $t6, 0x18($a1)
/* 0108 */ b      .L7C0
/* 010C */ lw     $ra, 0x1C($sp)
.L110:
/* 0110 */ slti   $at, $v0, 0xB0
/* 0114 */ bnez   $at, .L158
/* 0118 */ addiu  $at, $zero, 0xD7
/* 011C */ beq    $v0, $at, .L698
/* 0120 */ addiu  $at, $zero, 0x10D
/* 0124 */ beq    $v0, $at, .L760
/* 0128 */ addiu  $at, $zero, 0x125
/* 012C */ beq    $v0, $at, .L6F0
/* 0130 */ addiu  $a0, $zero, 0x3E8
/* 0134 */ addiu  $at, $zero, 0x1D0
/* 0138 */ beq    $v0, $at, .L1DC
/* 013C */ addiu  $at, $zero, 0x1D1
/* 0140 */ beq    $v0, $at, .L1DC
/* 0144 */ addiu  $at, $zero, 0x1D7
/* 0148 */ beql   $v0, $at, .L1E0
/* 014C */ lb     $t4, 0x18($a1)
/* 0150 */ b      .L7C0
/* 0154 */ lw     $ra, 0x1C($sp)
.L158:
/* 0158 */ addiu  $at, $zero, 0x81
/* 015C */ beq    $v0, $at, .L194
/* 0160 */ addiu  $at, $zero, 0x85
/* 0164 */ beq    $v0, $at, .L56C
/* 0168 */ addiu  $at, $zero, 0x86
/* 016C */ beq    $v0, $at, .L5B0
/* 0170 */ addiu  $at, $zero, 0x8E
/* 0174 */ beq    $v0, $at, .L5F0
/* 0178 */ addiu  $at, $zero, 0xAB
/* 017C */ beq    $v0, $at, .L794
/* 0180 */ addiu  $at, $zero, 0xAF
/* 0184 */ beql   $v0, $at, .L7A8
/* 0188 */ lw     $t4, 0x50($a2)
/* 018C */ b      .L7C0
/* 0190 */ lw     $ra, 0x1C($sp)
.L194:
/* 0194 */ lh     $t7, 0x1A($a1)
/* 0198 */ lw     $t9, GOT_text($gp)
/* 019C */ sh     $t7, 0x2($a2)
/* 01A0 */ lh     $t8, 0x1C($a1)
/* 01A4 */ addiu  $t9, $t9, %lo(CFTreasureChest_shared_func_1D34)
/* 01A8 */ swc1   $f2, 0x8($a2)
/* 01AC */ sw     $t9, 0xBC($a2)
/* 01B0 */ b      .L7BC
/* 01B4 */ sh     $t8, 0x4($a2)
.L1B8:
/* 01B8 */ lb     $t0, 0x18($a1)
/* 01BC */ sll    $t1, $t0, 8
/* 01C0 */ sh     $t1, 0x0($a2)
/* 01C4 */ lh     $t2, 0x1A($a1)
/* 01C8 */ sh     $t2, 0x2($a2)
/* 01CC */ lh     $t3, 0x1C($a1)
/* 01D0 */ swc1   $f2, 0x8($a2)
/* 01D4 */ b      .L7BC
/* 01D8 */ sh     $t3, 0x4($a2)
.L1DC:
/* 01DC */ lb     $t4, 0x18($a1)
.L1E0:
/* 01E0 */ sll    $t5, $t4, 8
/* 01E4 */ b      .L7BC
/* 01E8 */ sh     $t5, 0x0($a2)
.L1EC:
/* 01EC */ lb     $t6, 0x18($a1)
/* 01F0 */ mtc1   $zero, $f0
/* 01F4 */ addiu  $t1, $zero, 0x1F4
/* 01F8 */ sll    $t7, $t6, 8
/* 01FC */ sh     $t7, 0x0($a2)
/* 0200 */ lh     $t8, 0x1A($a1)
/* 0204 */ addiu  $t2, $zero, 0x1
/* 0208 */ addiu  $at, $zero, 0x295
/* 020C */ sh     $t8, 0x2($a2)
/* 0210 */ lh     $t9, 0x1E($a1)
/* 0214 */ sh     $t9, 0x38($v1)
/* 0218 */ lh     $t0, 0x20($a1)
/* 021C */ swc1   $f0, 0x10($v1)
/* 0220 */ sh     $t0, 0x3A($v1)
/* 0224 */ lwc1   $f4, 0x8($a1)
/* 0228 */ swc1   $f4, 0x4($v1)
/* 022C */ lwc1   $f6, 0xC($a1)
/* 0230 */ swc1   $f6, 0x8($v1)
/* 0234 */ lwc1   $f8, 0x10($a1)
/* 0238 */ sh     $t1, 0x3C($v1)
/* 023C */ sh     $t2, 0x36($v1)
/* 0240 */ bne    $a3, $at, .L294
/* 0244 */ swc1   $f8, 0xC($v1)
/* 0248 */ lw     $t9, GOT_func_800147EC($gp)
/* 024C */ addiu  $a0, $zero, 0x322
/* 0250 */ sw     $a2, 0x30($sp)
/* 0254 */ jalr   $t9
/* 0258 */ sw     $a3, 0x20($sp)
/* 025C */ lw     $gp, 0x18($sp)
/* 0260 */ lw     $a2, 0x30($sp)
/* 0264 */ beqz   $v0, .L294
/* 0268 */ lw     $a3, 0x20($sp)
/* 026C */ lw     $at, GOT_ro($gp)
/* 0270 */ lwc1   $f10, %lo(ro_14C)($at)
/* 0274 */ lw     $at, GOT_ro($gp)
/* 0278 */ swc1   $f10, 0xC($a2)
/* 027C */ lwc1   $f16, %lo(ro_150)($at)
/* 0280 */ lw     $at, GOT_ro($gp)
/* 0284 */ swc1   $f16, 0x10($a2)
/* 0288 */ lwc1   $f18, %lo(ro_154)($at)
/* 028C */ b      .L2E4
/* 0290 */ swc1   $f18, 0x14($a2)
.L294:
/* 0294 */ addiu  $at, $zero, 0x295
/* 0298 */ bne    $a3, $at, .L2E4
/* 029C */ nop
/* 02A0 */ lw     $t9, GOT_func_800147EC($gp)
/* 02A4 */ addiu  $a0, $zero, 0x369
/* 02A8 */ sw     $a2, 0x30($sp)
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ lw     $gp, 0x18($sp)
/* 02B8 */ beqz   $v0, .L2E4
/* 02BC */ lw     $a2, 0x30($sp)
/* 02C0 */ lw     $at, GOT_ro($gp)
/* 02C4 */ lwc1   $f4, %lo(ro_158)($at)
/* 02C8 */ lw     $at, GOT_ro($gp)
/* 02CC */ swc1   $f4, 0xC($a2)
/* 02D0 */ lwc1   $f6, %lo(ro_15C)($at)
/* 02D4 */ lw     $at, GOT_ro($gp)
/* 02D8 */ swc1   $f6, 0x10($a2)
/* 02DC */ lwc1   $f8, %lo(ro_160)($at)
/* 02E0 */ swc1   $f8, 0x14($a2)
.L2E4:
/* 02E4 */ lw     $t3, GOT_text($gp)
/* 02E8 */ addiu  $t3, $t3, %lo(CFTreasureChest_shared_func_1D34)
/* 02EC */ b      .L7BC
/* 02F0 */ sw     $t3, 0xBC($a2)
.L2F4:
/* 02F4 */ lb     $t4, 0x18($a1)
/* 02F8 */ sll    $t5, $t4, 8
/* 02FC */ sh     $t5, 0x0($a2)
/* 0300 */ lh     $t6, 0x1A($a1)
/* 0304 */ mtc1   $t6, $f10
/* 0308 */ nop
/* 030C */ cvt.s.w $f16, $f10
/* 0310 */ b      .L7BC
/* 0314 */ swc1   $f16, 0x2C($v1)
.L318:
/* 0318 */ lb     $t7, 0x18($a1)
/* 031C */ addiu  $t0, $zero, 0x2
/* 0320 */ sll    $t8, $t7, 8
/* 0324 */ sh     $t8, 0x0($a2)
/* 0328 */ lh     $t9, 0x1A($a1)
/* 032C */ sb     $t0, 0x41($v1)
/* 0330 */ mtc1   $t9, $f18
/* 0334 */ nop
/* 0338 */ cvt.s.w $f4, $f18
/* 033C */ b      .L7BC
/* 0340 */ swc1   $f4, 0x2C($v1)
.L344:
/* 0344 */ lb     $t1, 0x18($a1)
/* 0348 */ addiu  $t4, $zero, 0x2
/* 034C */ sll    $t2, $t1, 8
/* 0350 */ sh     $t2, 0x0($a2)
/* 0354 */ lh     $t3, 0x1A($a1)
/* 0358 */ sb     $t4, 0x41($v1)
/* 035C */ mtc1   $t3, $f6
/* 0360 */ nop
/* 0364 */ cvt.s.w $f8, $f6
/* 0368 */ swc1   $f8, 0x2C($v1)
/* 036C */ lh     $t5, 0x1E($a1)
/* 0370 */ b      .L7BC
/* 0374 */ sh     $t5, 0x38($v1)
/* 0378 */ lb     $t6, 0x18($a1)
.L37C:
/* 037C */ sll    $t7, $t6, 8
/* 0380 */ sh     $t7, 0x0($a2)
/* 0384 */ lh     $t8, 0x1A($a1)
/* 0388 */ b      .L7BC
/* 038C */ sh     $t8, 0x2($a2)
.L390:
/* 0390 */ lw     $t9, GOT_func_800155C4($gp)
/* 0394 */ addiu  $a0, $zero, 0x64
/* 0398 */ addiu  $a1, $zero, 0x190
/* 039C */ sw     $v1, 0x28($sp)
/* 03A0 */ jalr   $t9
/* 03A4 */ sw     $a2, 0x30($sp)
/* 03A8 */ mtc1   $v0, $f10
/* 03AC */ lw     $v1, 0x28($sp)
/* 03B0 */ lw     $gp, 0x18($sp)
/* 03B4 */ cvt.s.w $f16, $f10
/* 03B8 */ addiu  $a0, $zero, 0x64
/* 03BC */ addiu  $a1, $zero, 0x190
/* 03C0 */ swc1   $f16, 0x18($v1)
/* 03C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ mtc1   $v0, $f18
/* 03D4 */ lw     $v1, 0x28($sp)
/* 03D8 */ lw     $gp, 0x18($sp)
/* 03DC */ cvt.s.w $f4, $f18
/* 03E0 */ or     $a0, $zero, $zero
/* 03E4 */ addiu  $a1, $zero, 0x64
/* 03E8 */ swc1   $f4, 0x14($v1)
/* 03EC */ lw     $t9, GOT_func_800155C4($gp)
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x18($sp)
/* 03FC */ mtc1   $v0, $f6
/* 0400 */ lw     $a2, 0x30($sp)
/* 0404 */ lw     $at, GOT_ro($gp)
/* 0408 */ cvt.s.w $f8, $f6
/* 040C */ or     $a0, $zero, $zero
/* 0410 */ lwc1   $f10, %lo(ro_164)($at)
/* 0414 */ addiu  $a1, $zero, 0x64
/* 0418 */ mul.s  $f16, $f8, $f10
/* 041C */ swc1   $f16, 0x24($a2)
/* 0420 */ lw     $t9, GOT_func_800155C4($gp)
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x18($sp)
/* 0430 */ mtc1   $v0, $f18
/* 0434 */ lw     $a2, 0x30($sp)
/* 0438 */ lw     $at, GOT_ro($gp)
/* 043C */ cvt.s.w $f4, $f18
/* 0440 */ or     $a0, $zero, $zero
/* 0444 */ lwc1   $f6, %lo(ro_168)($at)
/* 0448 */ addiu  $a1, $zero, 0xA
/* 044C */ mul.s  $f8, $f4, $f6
/* 0450 */ swc1   $f8, 0x2C($a2)
/* 0454 */ lw     $t9, GOT_func_800155C4($gp)
/* 0458 */ jalr   $t9
/* 045C */ nop
/* 0460 */ lw     $gp, 0x18($sp)
/* 0464 */ mtc1   $v0, $f16
/* 0468 */ lw     $a2, 0x30($sp)
/* 046C */ lw     $at, GOT_ro($gp)
/* 0470 */ cvt.s.w $f18, $f16
/* 0474 */ lwc1   $f16, 0x8($a2)
/* 0478 */ lwc1   $f10, %lo(ro_16C)($at)
/* 047C */ lw     $at, GOT_ro($gp)
/* 0480 */ lw     $v1, 0x28($sp)
/* 0484 */ addiu  $t9, $zero, 0xC8
/* 0488 */ mul.s  $f4, $f10, $f18
/* 048C */ lwc1   $f6, %lo(ro_170)($at)
/* 0490 */ mtc1   $zero, $f18
/* 0494 */ addiu  $t0, $zero, 0x2
/* 0498 */ or     $a0, $zero, $zero
/* 049C */ addiu  $a1, $zero, 0x1
/* 04A0 */ add.s  $f8, $f6, $f4
/* 04A4 */ mul.s  $f10, $f16, $f8
/* 04A8 */ swc1   $f10, 0x8($a2)
/* 04AC */ sh     $t9, 0x36($v1)
/* 04B0 */ sb     $t0, 0x3E($v1)
/* 04B4 */ swc1   $f18, 0x2C($v1)
/* 04B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 04BC */ jalr   $t9
/* 04C0 */ nop
/* 04C4 */ lw     $a2, 0x30($sp)
/* 04C8 */ lw     $gp, 0x18($sp)
/* 04CC */ b      .L7BC
/* 04D0 */ sb     $v0, 0xAD($a2)
/* 04D4 */ lb     $t1, 0x18($a1)
.L4D8:
/* 04D8 */ sll    $t2, $t1, 8
/* 04DC */ sh     $t2, 0x0($a2)
/* 04E0 */ lb     $t3, 0x19($a1)
/* 04E4 */ sb     $t3, 0xAD($a2)
/* 04E8 */ lh     $t4, 0x20($a1)
/* 04EC */ sh     $t4, 0x38($v1)
/* 04F0 */ lw     $t9, GOT_func_800147EC($gp)
/* 04F4 */ lh     $a0, 0x38($v1)
/* 04F8 */ sw     $a2, 0x30($sp)
/* 04FC */ jalr   $t9
/* 0500 */ sw     $a1, 0x34($sp)
/* 0504 */ lw     $gp, 0x18($sp)
/* 0508 */ lw     $a1, 0x34($sp)
/* 050C */ beqz   $v0, .L7BC
/* 0510 */ lw     $a2, 0x30($sp)
/* 0514 */ lui    $at, 0x41F0
/* 0518 */ mtc1   $at, $f4
/* 051C */ lwc1   $f6, 0xC($a1)
/* 0520 */ add.s  $f16, $f6, $f4
/* 0524 */ b      .L7BC
/* 0528 */ swc1   $f16, 0x10($a2)
.L52C:
/* 052C */ lb     $t5, 0x18($a1)
/* 0530 */ lw     $t9, GOT_text($gp)
/* 0534 */ sll    $t6, $t5, 8
/* 0538 */ sh     $t6, 0x0($a2)
/* 053C */ lh     $t7, 0x1A($a1)
/* 0540 */ addiu  $t9, $t9, %lo(CFTreasureChest_shared_func_1D34)
/* 0544 */ sh     $t7, 0x2($a2)
/* 0548 */ lh     $t8, 0x1C($a1)
/* 054C */ swc1   $f2, 0x8($a2)
/* 0550 */ sw     $t9, 0xBC($a2)
/* 0554 */ sh     $t8, 0x4($a2)
/* 0558 */ lh     $t0, 0x20($a1)
/* 055C */ sh     $t0, 0x3A($v1)
/* 0560 */ lh     $t1, 0x1E($a1)
/* 0564 */ b      .L7BC
/* 0568 */ sh     $t1, 0x38($v1)
.L56C:
/* 056C */ lb     $t2, 0x18($a1)
/* 0570 */ lw     $at, GOT_ro($gp)
/* 0574 */ lw     $t7, GOT_text($gp)
/* 0578 */ sll    $t3, $t2, 8
/* 057C */ sh     $t3, 0x0($a2)
/* 0580 */ lh     $t4, 0x1A($a1)
/* 0584 */ addiu  $t6, $zero, 0x64
/* 0588 */ addiu  $t7, $t7, %lo(CFTreasureChest_shared_func_1D34)
/* 058C */ sh     $t4, 0x2($a2)
/* 0590 */ lh     $t5, 0x1C($a1)
/* 0594 */ sh     $t5, 0x4($a2)
/* 0598 */ lwc1   $f8, %lo(ro_174)($at)
/* 059C */ sw     $t6, 0xDC($a2)
/* 05A0 */ sw     $zero, 0xE0($a2)
/* 05A4 */ sw     $t7, 0xBC($a2)
/* 05A8 */ b      .L7BC
/* 05AC */ swc1   $f8, 0x8($a2)
.L5B0:
/* 05B0 */ lb     $t8, 0x18($a1)
/* 05B4 */ lw     $t2, GOT_text($gp)
/* 05B8 */ lui    $at, 0x3F00
/* 05BC */ sll    $t9, $t8, 8
/* 05C0 */ sh     $t9, 0x0($a2)
/* 05C4 */ lh     $t0, 0x1A($a1)
/* 05C8 */ mtc1   $at, $f12
/* 05CC */ addiu  $t2, $t2, %lo(CFTreasureChest_shared_func_1D34)
/* 05D0 */ sh     $t0, 0x2($a2)
/* 05D4 */ lh     $t1, 0x1C($a1)
/* 05D8 */ sw     $zero, 0xDC($a2)
/* 05DC */ sw     $zero, 0xE0($a2)
/* 05E0 */ sw     $t2, 0xBC($a2)
/* 05E4 */ swc1   $f12, 0x8($a2)
/* 05E8 */ b      .L7BC
/* 05EC */ sh     $t1, 0x4($a2)
.L5F0:
/* 05F0 */ sh     $zero, 0x0($a2)
/* 05F4 */ sh     $zero, 0x2($a2)
/* 05F8 */ lh     $v0, 0x1C($a1)
/* 05FC */ mtc1   $zero, $f0
/* 0600 */ slti   $at, $v0, 0x3E8
/* 0604 */ bnez   $at, .L62C
/* 0608 */ nop
/* 060C */ mtc1   $v0, $f10
/* 0610 */ lui    $at, 0x447A
/* 0614 */ mtc1   $at, $f6
/* 0618 */ cvt.s.w $f18, $f10
/* 061C */ div.s  $f4, $f18, $f6
/* 0620 */ div.s  $f16, $f2, $f4
/* 0624 */ b      .L638
/* 0628 */ swc1   $f16, 0x8($a2)
.L62C:
/* 062C */ lw     $at, GOT_ro($gp)
/* 0630 */ lwc1   $f8, %lo(ro_178)($at)
/* 0634 */ swc1   $f8, 0x8($a2)
.L638:
/* 0638 */ sb     $zero, 0x3E($v1)
/* 063C */ lwc1   $f10, 0x8($a1)
/* 0640 */ lui    $at, 0x3F00
/* 0644 */ mtc1   $at, $f12
/* 0648 */ swc1   $f10, 0x4($v1)
/* 064C */ lwc1   $f18, 0xC($a1)
/* 0650 */ lui    $at, 0x447A
/* 0654 */ mtc1   $at, $f4
/* 0658 */ swc1   $f18, 0x8($v1)
/* 065C */ lwc1   $f6, 0x10($a1)
/* 0660 */ lui    $at, 0x43C8
/* 0664 */ mtc1   $at, $f16
/* 0668 */ lw     $t3, GOT_text($gp)
/* 066C */ swc1   $f0, 0x18($v1)
/* 0670 */ swc1   $f0, 0x14($v1)
/* 0674 */ swc1   $f12, 0x24($v1)
/* 0678 */ swc1   $f12, 0x1C($v1)
/* 067C */ swc1   $f4, 0x28($v1)
/* 0680 */ swc1   $f6, 0xC($v1)
/* 0684 */ swc1   $f16, 0x20($v1)
/* 0688 */ addiu  $t3, $t3, %lo(CFTreasureChest_shared_func_1D34)
/* 068C */ sh     $zero, 0x4($a2)
/* 0690 */ b      .L7BC
/* 0694 */ sw     $t3, 0xBC($a2)
.L698:
/* 0698 */ lb     $t4, 0x18($a1)
/* 069C */ swc1   $f2, 0x8($a2)
/* 06A0 */ mtc1   $zero, $f0
/* 06A4 */ sll    $t5, $t4, 8
/* 06A8 */ sh     $t5, 0x0($a2)
/* 06AC */ sb     $zero, 0x3E($v1)
/* 06B0 */ lwc1   $f8, 0x8($a1)
/* 06B4 */ lw     $t6, GOT_text($gp)
/* 06B8 */ swc1   $f8, 0x4($v1)
/* 06BC */ lwc1   $f10, 0xC($a1)
/* 06C0 */ addiu  $t6, $t6, %lo(CFTreasureChest_shared_func_1D34)
/* 06C4 */ swc1   $f10, 0x8($v1)
/* 06C8 */ lwc1   $f18, 0x10($a1)
/* 06CC */ swc1   $f0, 0x18($v1)
/* 06D0 */ swc1   $f0, 0x14($v1)
/* 06D4 */ swc1   $f0, 0x28($v1)
/* 06D8 */ swc1   $f0, 0x20($v1)
/* 06DC */ swc1   $f0, 0x24($v1)
/* 06E0 */ swc1   $f0, 0x1C($v1)
/* 06E4 */ swc1   $f18, 0xC($v1)
/* 06E8 */ b      .L7BC
/* 06EC */ sw     $t6, 0xBC($a2)
.L6F0:
/* 06F0 */ lui    $at, 0x3F00
/* 06F4 */ mtc1   $at, $f12
/* 06F8 */ lui    $at, 0x4416
/* 06FC */ mtc1   $at, $f6
/* 0700 */ sh     $zero, 0x0($a2)
/* 0704 */ sh     $zero, 0x2($a2)
/* 0708 */ sh     $zero, 0x4($a2)
/* 070C */ swc1   $f2, 0x8($a2)
/* 0710 */ sw     $zero, 0xDC($a2)
/* 0714 */ sw     $zero, 0xE0($a2)
/* 0718 */ sh     $zero, 0x32($v1)
/* 071C */ swc1   $f12, 0x1C($v1)
/* 0720 */ swc1   $f6, 0x24($v1)
/* 0724 */ lw     $t9, GOT_func_800155C4($gp)
/* 0728 */ sw     $a2, 0x30($sp)
/* 072C */ sw     $v1, 0x28($sp)
/* 0730 */ jalr   $t9
/* 0734 */ addiu  $a1, $zero, 0x1388
/* 0738 */ lw     $gp, 0x18($sp)
/* 073C */ lw     $v1, 0x28($sp)
/* 0740 */ lw     $a2, 0x30($sp)
/* 0744 */ lw     $t8, GOT_text($gp)
/* 0748 */ addiu  $t7, $zero, 0x1
/* 074C */ sh     $v0, 0x34($v1)
/* 0750 */ sb     $t7, 0x3F($v1)
/* 0754 */ addiu  $t8, $t8, %lo(CFTreasureChest_shared_func_1D34)
/* 0758 */ b      .L7BC
/* 075C */ sw     $t8, 0xBC($a2)
.L760:
/* 0760 */ sw     $zero, 0x54($a2)
/* 0764 */ lh     $t9, 0x1A($a1)
/* 0768 */ bnel   $t9, $zero, .L788
/* 076C */ lh     $t3, 0x1C($a1)
/* 0770 */ lw     $t0, GOT_data($gp)
/* 0774 */ addiu  $t1, $zero, 0x4
/* 0778 */ sb     $t1, 0x40($v1)
/* 077C */ addiu  $t0, $t0, %lo(data_4)
/* 0780 */ sw     $t0, 0x44($v1)
/* 0784 */ lh     $t3, 0x1C($a1)
.L788:
/* 0788 */ sh     $t3, 0x48($v1)
/* 078C */ b      .L7BC
/* 0790 */ sh     $t3, 0x3C($v1)
.L794:
/* 0794 */ lui    $at, 0x41F0
/* 0798 */ mtc1   $at, $f4
/* 079C */ b      .L7BC
/* 07A0 */ swc1   $f4, 0x18($v1)
/* 07A4 */ lw     $t4, 0x50($a2)
.L7A8:
/* 07A8 */ lui    $at, 0x4220
/* 07AC */ mtc1   $at, $f8
/* 07B0 */ lwc1   $f16, 0x4($t4)
/* 07B4 */ mul.s  $f10, $f16, $f8
/* 07B8 */ swc1   $f10, 0x8($a2)
.L7BC:
/* 07BC */ lw     $ra, 0x1C($sp)
.L7C0:
/* 07C0 */ addiu  $sp, $sp, 0x30
/* 07C4 */ jr     $ra
/* 07C8 */ nop

# export 1
glabel CFTreasureChest_shared_control
/* 07CC */ lui    $gp, 0x0
/* 07D0 */ ori    $gp, $gp, 0x0
/* 07D4 */ nop
/* 07D8 */ addiu  $sp, $sp, -0x58
/* 07DC */ sw     $s0, 0x24($sp)
/* 07E0 */ or     $s0, $a0, $zero
/* 07E4 */ sw     $ra, 0x2C($sp)
/* 07E8 */ sw     $gp, 0x28($sp)
/* 07EC */ lw     $t9, GOT_func_80023914($gp)
/* 07F0 */ jalr   $t9
/* 07F4 */ nop
/* 07F8 */ lw     $gp, 0x28($sp)
/* 07FC */ sw     $v0, 0x50($sp)
/* 0800 */ lw     $t0, 0xB8($s0)
/* 0804 */ lw     $t9, GOT_func_80003800($gp)
/* 0808 */ sw     $t0, 0x38($sp)
/* 080C */ jalr   $t9
/* 0810 */ nop
/* 0814 */ lh     $v1, 0x46($s0)
/* 0818 */ lw     $gp, 0x28($sp)
/* 081C */ lw     $t0, 0x38($sp)
/* 0820 */ slti   $at, $v1, 0x126
/* 0824 */ or     $a1, $v0, $zero
/* 0828 */ bnez   $at, .L8D0
/* 082C */ lw     $a0, 0x4C($s0)
/* 0830 */ slti   $at, $v1, 0x2BD
/* 0834 */ bnez   $at, .L864
/* 0838 */ addiu  $at, $zero, 0x409
/* 083C */ beq    $v1, $at, .LC00
/* 0840 */ addiu  $at, $zero, 0x4BF
/* 0844 */ beq    $v1, $at, .LBAC
/* 0848 */ addiu  $at, $zero, 0x4FA
/* 084C */ beq    $v1, $at, .L91C
/* 0850 */ addiu  $at, $zero, 0x549
/* 0854 */ beq    $v1, $at, .LA64
/* 0858 */ nop
/* 085C */ b      .L1D18
/* 0860 */ lw     $ra, 0x2C($sp)
.L864:
/* 0864 */ slti   $at, $v1, 0x296
/* 0868 */ bnez   $at, .L888
/* 086C */ addiu  $at, $zero, 0x2B7
/* 0870 */ beq    $v1, $at, .LD40
/* 0874 */ addiu  $at, $zero, 0x2BC
/* 0878 */ beql   $v1, $at, .L1320
/* 087C */ lw     $t2, 0x54($s0)
/* 0880 */ b      .L1D18
/* 0884 */ lw     $ra, 0x2C($sp)
.L888:
/* 0888 */ slti   $at, $v1, 0x222
/* 088C */ bnez   $at, .L8BC
/* 0890 */ addiu  $t6, $v1, -0x271
/* 0894 */ sltiu  $at, $t6, 0x25
/* 0898 */ beql   $at, $zero, .L1D18
/* 089C */ lw     $ra, 0x2C($sp)
/* 08A0 */ lw     $at, GOT_ro($gp)
/* 08A4 */ sll    $t6, $t6, 2
/* 08A8 */ addu   $at, $at, $t6
/* 08AC */ lw     $t6, %lo(jtbl_17C)($at)
/* 08B0 */ addu   $t6, $t6, $gp
/* 08B4 */ jr     $t6
/* 08B8 */ nop
.L8BC:
/* 08BC */ addiu  $at, $zero, 0x221
/* 08C0 */ beql   $v1, $at, .L1320
/* 08C4 */ lw     $t2, 0x54($s0)
/* 08C8 */ b      .L1D18
/* 08CC */ lw     $ra, 0x2C($sp)
.L8D0:
/* 08D0 */ addiu  $at, $zero, 0x81
/* 08D4 */ beq    $v1, $at, .L1D14
/* 08D8 */ addiu  $at, $zero, 0x85
/* 08DC */ beq    $v1, $at, .L1780
/* 08E0 */ addiu  $at, $zero, 0x86
/* 08E4 */ beq    $v1, $at, .L195C
/* 08E8 */ addiu  $at, $zero, 0x8E
/* 08EC */ beq    $v1, $at, .L16BC
/* 08F0 */ addiu  $at, $zero, 0xAB
/* 08F4 */ beq    $v1, $at, .LC88
/* 08F8 */ addiu  $at, $zero, 0xAE
/* 08FC */ beq    $v1, $at, .LC2C
/* 0900 */ addiu  $at, $zero, 0x10D
/* 0904 */ beq    $v1, $at, .L1B40
/* 0908 */ addiu  $at, $zero, 0x125
/* 090C */ beql   $v1, $at, .L1BF8
/* 0910 */ lh     $t1, 0x4($a1)
/* 0914 */ b      .L1D18
/* 0918 */ lw     $ra, 0x2C($sp)
.L91C:
/* 091C */ lw     $v1, GOT_D_8008C958($gp)
/* 0920 */ lw     $t7, 0xE0($s0)
/* 0924 */ lwc1   $f8, 0x24($s0)
/* 0928 */ lwc1   $f4, 0x0($v1)
/* 092C */ lwc1   $f18, 0xC($s0)
/* 0930 */ lw     $t5, GOT_D_8008C9C4($gp)
/* 0934 */ trunc.w.s $f6, $f4
/* 0938 */ addiu  $t4, $zero, -0x1
/* 093C */ lui    $a3, 0x1
/* 0940 */ ori    $a3, $a3, 0x1
/* 0944 */ mfc1   $t9, $f6
/* 0948 */ lwc1   $f6, 0x28($s0)
/* 094C */ or     $a0, $s0, $zero
/* 0950 */ sll    $t1, $t9, 16
/* 0954 */ sra    $t2, $t1, 16
/* 0958 */ subu   $t3, $t7, $t2
/* 095C */ sw     $t3, 0xE0($s0)
/* 0960 */ lwc1   $f10, 0x0($v1)
/* 0964 */ addiu  $a1, $zero, 0x5F3
/* 0968 */ or     $a2, $zero, $zero
/* 096C */ mul.s  $f16, $f8, $f10
/* 0970 */ add.s  $f4, $f18, $f16
/* 0974 */ lwc1   $f18, 0x10($s0)
/* 0978 */ swc1   $f4, 0xC($s0)
/* 097C */ lwc1   $f8, 0x0($v1)
/* 0980 */ lwc1   $f4, 0x2C($s0)
/* 0984 */ mul.s  $f10, $f6, $f8
/* 0988 */ add.s  $f16, $f18, $f10
/* 098C */ lwc1   $f18, 0x14($s0)
/* 0990 */ swc1   $f16, 0x10($s0)
/* 0994 */ lwc1   $f6, 0x0($v1)
/* 0998 */ mul.s  $f8, $f4, $f6
/* 099C */ add.s  $f10, $f18, $f8
/* 09A0 */ swc1   $f10, 0x14($s0)
/* 09A4 */ lw     $t5, 0x0($t5)
/* 09A8 */ sw     $zero, 0x14($sp)
/* 09AC */ sw     $t4, 0x10($sp)
/* 09B0 */ lw     $t6, 0x0($t5)
/* 09B4 */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 09B8 */ jalr   $t9
/* 09BC */ nop
/* 09C0 */ lw     $gp, 0x28($sp)
/* 09C4 */ lw     $a1, 0x50($sp)
/* 09C8 */ addiu  $a0, $s0, 0x18
/* 09CC */ lw     $t9, GOT_func_8001621C($gp)
/* 09D0 */ addiu  $a1, $a1, 0x18
/* 09D4 */ jalr   $t9
/* 09D8 */ nop
/* 09DC */ lui    $at, 0x41F0
/* 09E0 */ mtc1   $at, $f16
/* 09E4 */ lw     $gp, 0x28($sp)
/* 09E8 */ c.lt.s $f0, $f16
/* 09EC */ nop
/* 09F0 */ bc1fl  .LA44
/* 09F4 */ lw     $t8, 0xE0($s0)
/* 09F8 */ lw     $t9, GOT_func_80060B20($gp)
/* 09FC */ lw     $a0, GOT_ro($gp)
/* 0A00 */ jalr   $t9
/* 0A04 */ addiu  $a0, $a0, %lo(ro_0)
/* 0A08 */ lw     $gp, 0x28($sp)
/* 0A0C */ lui    $a1, 0x6
/* 0A10 */ ori    $a1, $a1, 0x4
/* 0A14 */ lw     $t9, GOT_func_8003168C($gp)
/* 0A18 */ lw     $a0, 0x50($sp)
/* 0A1C */ or     $a2, $s0, $zero
/* 0A20 */ jalr   $t9
/* 0A24 */ addiu  $a3, $zero, 0x1
/* 0A28 */ lw     $gp, 0x28($sp)
/* 0A2C */ or     $a0, $s0, $zero
/* 0A30 */ lw     $t9, GOT_func_80022338($gp)
/* 0A34 */ jalr   $t9
/* 0A38 */ nop
/* 0A3C */ lw     $gp, 0x28($sp)
/* 0A40 */ lw     $t8, 0xE0($s0)
.LA44:
/* 0A44 */ bgtzl  $t8, .L1D18
/* 0A48 */ lw     $ra, 0x2C($sp)
/* 0A4C */ lw     $t9, GOT_func_80022338($gp)
/* 0A50 */ or     $a0, $s0, $zero
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ b      .L1D14
/* 0A60 */ lw     $gp, 0x28($sp)
.LA64:
/* 0A64 */ lw     $v1, GOT_D_8008C958($gp)
/* 0A68 */ lw     $t1, 0xE0($s0)
/* 0A6C */ lwc1   $f18, 0x24($s0)
/* 0A70 */ lwc1   $f4, 0x0($v1)
/* 0A74 */ lwc1   $f16, 0xC($s0)
/* 0A78 */ lw     $t9, GOT_D_8008C9C4($gp)
/* 0A7C */ trunc.w.s $f6, $f4
/* 0A80 */ addiu  $t6, $zero, -0x1
/* 0A84 */ lui    $a3, 0x1
/* 0A88 */ ori    $a3, $a3, 0x1
/* 0A8C */ mfc1   $t2, $f6
/* 0A90 */ lwc1   $f6, 0x28($s0)
/* 0A94 */ or     $a0, $s0, $zero
/* 0A98 */ sll    $t3, $t2, 16
/* 0A9C */ sra    $t4, $t3, 16
/* 0AA0 */ subu   $t5, $t1, $t4
/* 0AA4 */ sw     $t5, 0xE0($s0)
/* 0AA8 */ lwc1   $f8, 0x0($v1)
/* 0AAC */ addiu  $a1, $zero, 0x39D
/* 0AB0 */ or     $a2, $zero, $zero
/* 0AB4 */ mul.s  $f10, $f18, $f8
/* 0AB8 */ add.s  $f4, $f16, $f10
/* 0ABC */ lwc1   $f16, 0x10($s0)
/* 0AC0 */ swc1   $f4, 0xC($s0)
/* 0AC4 */ lwc1   $f18, 0x0($v1)
/* 0AC8 */ lwc1   $f4, 0x2C($s0)
/* 0ACC */ mul.s  $f8, $f6, $f18
/* 0AD0 */ add.s  $f10, $f16, $f8
/* 0AD4 */ lwc1   $f16, 0x14($s0)
/* 0AD8 */ swc1   $f10, 0x10($s0)
/* 0ADC */ lwc1   $f6, 0x0($v1)
/* 0AE0 */ mul.s  $f18, $f4, $f6
/* 0AE4 */ add.s  $f8, $f16, $f18
/* 0AE8 */ swc1   $f8, 0x14($s0)
/* 0AEC */ lw     $t9, 0x0($t9)
/* 0AF0 */ sw     $zero, 0x14($sp)
/* 0AF4 */ sw     $t6, 0x10($sp)
/* 0AF8 */ lw     $t8, 0x0($t9)
/* 0AFC */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 0B00 */ jalr   $t9
/* 0B04 */ nop
/* 0B08 */ lw     $gp, 0x28($sp)
/* 0B0C */ lw     $a1, 0x50($sp)
/* 0B10 */ addiu  $a0, $s0, 0x18
/* 0B14 */ lw     $t9, GOT_func_8001621C($gp)
/* 0B18 */ addiu  $a1, $a1, 0x18
/* 0B1C */ jalr   $t9
/* 0B20 */ nop
/* 0B24 */ lui    $at, 0x41F0
/* 0B28 */ mtc1   $at, $f10
/* 0B2C */ lw     $gp, 0x28($sp)
/* 0B30 */ c.lt.s $f0, $f10
/* 0B34 */ nop
/* 0B38 */ bc1fl  .LB8C
/* 0B3C */ lw     $t7, 0xE0($s0)
/* 0B40 */ lw     $t9, GOT_func_80060B20($gp)
/* 0B44 */ lw     $a0, GOT_ro($gp)
/* 0B48 */ jalr   $t9
/* 0B4C */ addiu  $a0, $a0, %lo(ro_10)
/* 0B50 */ lw     $gp, 0x28($sp)
/* 0B54 */ lui    $a1, 0x6
/* 0B58 */ ori    $a1, $a1, 0x4
/* 0B5C */ lw     $t9, GOT_func_8003168C($gp)
/* 0B60 */ lw     $a0, 0x50($sp)
/* 0B64 */ or     $a2, $s0, $zero
/* 0B68 */ jalr   $t9
/* 0B6C */ addiu  $a3, $zero, 0x1
/* 0B70 */ lw     $gp, 0x28($sp)
/* 0B74 */ or     $a0, $s0, $zero
/* 0B78 */ lw     $t9, GOT_func_80022338($gp)
/* 0B7C */ jalr   $t9
/* 0B80 */ nop
/* 0B84 */ lw     $gp, 0x28($sp)
/* 0B88 */ lw     $t7, 0xE0($s0)
.LB8C:
/* 0B8C */ bgtzl  $t7, .L1D18
/* 0B90 */ lw     $ra, 0x2C($sp)
/* 0B94 */ lw     $t9, GOT_func_80022338($gp)
/* 0B98 */ or     $a0, $s0, $zero
/* 0B9C */ jalr   $t9
/* 0BA0 */ nop
/* 0BA4 */ b      .L1D14
/* 0BA8 */ lw     $gp, 0x28($sp)
.LBAC:
/* 0BAC */ lui    $at, 0x41F0
/* 0BB0 */ mtc1   $at, $f16
/* 0BB4 */ lwc1   $f6, 0xC($a0)
/* 0BB8 */ lwc1   $f4, 0x10($s0)
/* 0BBC */ add.s  $f18, $f6, $f16
/* 0BC0 */ c.lt.s $f4, $f18
/* 0BC4 */ nop
/* 0BC8 */ bc1fl  .L1D18
/* 0BCC */ lw     $ra, 0x2C($sp)
/* 0BD0 */ lw     $t9, GOT_func_800147EC($gp)
/* 0BD4 */ lh     $a0, 0x38($t0)
/* 0BD8 */ jalr   $t9
/* 0BDC */ nop
/* 0BE0 */ beqz   $v0, .L1D14
/* 0BE4 */ lw     $gp, 0x28($sp)
/* 0BE8 */ lw     $v1, GOT_D_8008C958($gp)
/* 0BEC */ lwc1   $f8, 0x10($s0)
/* 0BF0 */ lwc1   $f10, 0x0($v1)
/* 0BF4 */ add.s  $f6, $f8, $f10
/* 0BF8 */ b      .L1D14
/* 0BFC */ swc1   $f6, 0x10($s0)
.LC00:
/* 0C00 */ lw     $t2, GOT_D_8008C97C($gp)
/* 0C04 */ or     $a0, $zero, $zero
/* 0C08 */ or     $a1, $s0, $zero
/* 0C0C */ lw     $t2, 0x0($t2)
/* 0C10 */ addiu  $a2, $zero, -0x1
/* 0C14 */ lw     $t3, 0x0($t2)
/* 0C18 */ lw     $t9, 0x48($t3)  # D_8008C97C[17]
/* 0C1C */ jalr   $t9
/* 0C20 */ nop
/* 0C24 */ b      .L1D14
/* 0C28 */ lw     $gp, 0x28($sp)
.LC2C:
/* 0C2C */ lw     $t1, 0xDC($s0)
/* 0C30 */ lw     $v0, 0x58($s0)
/* 0C34 */ bnez   $t1, .L1D14
/* 0C38 */ addiu  $t4, $v0, 0x100
/* 0C3C */ beql   $t4, $zero, .L1D18
/* 0C40 */ lw     $ra, 0x2C($sp)
/* 0C44 */ lh     $t5, 0x146($v0)
/* 0C48 */ addiu  $at, $zero, 0x2B
/* 0C4C */ bnel   $t5, $at, .L1D18
/* 0C50 */ lw     $ra, 0x2C($sp)
/* 0C54 */ lw     $t6, GOT_D_8008C97C($gp)
/* 0C58 */ or     $a0, $zero, $zero
/* 0C5C */ or     $a1, $s0, $zero
/* 0C60 */ lw     $t6, 0x0($t6)
/* 0C64 */ addiu  $a2, $zero, -0x1
/* 0C68 */ lw     $t8, 0x0($t6)
/* 0C6C */ lw     $t9, 0x48($t8)  # D_8008C97C[17]
/* 0C70 */ jalr   $t9
/* 0C74 */ nop
/* 0C78 */ lw     $gp, 0x28($sp)
/* 0C7C */ addiu  $t7, $zero, 0x1
/* 0C80 */ b      .L1D14
/* 0C84 */ sw     $t7, 0xDC($s0)
.LC88:
/* 0C88 */ lw     $t2, GOT_D_8008C950($gp)
/* 0C8C */ lwc1   $f16, 0x18($t0)
/* 0C90 */ lui    $at, 0x4F80
/* 0C94 */ lbu    $t2, 0x0($t2)
/* 0C98 */ mtc1   $t2, $f4
/* 0C9C */ bgez   $t2, .LCB0
/* 0CA0 */ cvt.s.w $f18, $f4
/* 0CA4 */ mtc1   $at, $f8
/* 0CA8 */ nop
/* 0CAC */ add.s  $f18, $f18, $f8
.LCB0:
/* 0CB0 */ sub.s  $f10, $f16, $f18
/* 0CB4 */ mtc1   $zero, $f4
/* 0CB8 */ swc1   $f10, 0x18($t0)
/* 0CBC */ lwc1   $f6, 0x18($t0)
/* 0CC0 */ c.lt.s $f6, $f4
/* 0CC4 */ nop
/* 0CC8 */ bc1fl  .L1D18
/* 0CCC */ lw     $ra, 0x2C($sp)
/* 0CD0 */ lw     $t9, GOT_dllLoad($gp)
/* 0CD4 */ addiu  $a0, $zero, 0x1003
/* 0CD8 */ addiu  $a1, $zero, 0x1
/* 0CDC */ jalr   $t9
/* 0CE0 */ sw     $t0, 0x38($sp)
/* 0CE4 */ addiu  $t3, $zero, -0x1
/* 0CE8 */ sw     $v0, 0x34($sp)
/* 0CEC */ sw     $t3, 0x10($sp)
/* 0CF0 */ sw     $zero, 0x14($sp)
/* 0CF4 */ lw     $t1, 0x0($v0)
/* 0CF8 */ lw     $gp, 0x28($sp)
/* 0CFC */ or     $a0, $s0, $zero
/* 0D00 */ lw     $t9, 0x4($t1)
/* 0D04 */ or     $a1, $zero, $zero
/* 0D08 */ or     $a2, $zero, $zero
/* 0D0C */ jalr   $t9
/* 0D10 */ addiu  $a3, $zero, 0x1
/* 0D14 */ lw     $gp, 0x28($sp)
/* 0D18 */ lw     $a0, 0x34($sp)
/* 0D1C */ lw     $t9, GOT_dllFree($gp)
/* 0D20 */ jalr   $t9
/* 0D24 */ nop
/* 0D28 */ lui    $at, 0x41F0
/* 0D2C */ lw     $t0, 0x38($sp)
/* 0D30 */ mtc1   $at, $f8
/* 0D34 */ lw     $gp, 0x28($sp)
/* 0D38 */ b      .L1D14
/* 0D3C */ swc1   $f8, 0x18($t0)
.LD40:
/* 0D40 */ lw     $t9, GOT_func_800147EC($gp)
/* 0D44 */ lh     $a0, 0x38($t0)
/* 0D48 */ jalr   $t9
/* 0D4C */ nop
/* 0D50 */ bnez   $v0, .L1D14
/* 0D54 */ lw     $gp, 0x28($sp)
/* 0D58 */ lw     $t4, GOT_D_8008C97C($gp)
/* 0D5C */ or     $a0, $zero, $zero
/* 0D60 */ or     $a1, $s0, $zero
/* 0D64 */ lw     $t4, 0x0($t4)
/* 0D68 */ addiu  $a2, $zero, -0x1
/* 0D6C */ lw     $t5, 0x0($t4)
/* 0D70 */ lw     $t9, 0x48($t5)  # D_8008C97C[17]
/* 0D74 */ jalr   $t9
/* 0D78 */ nop
/* 0D7C */ b      .L1D14
/* 0D80 */ lw     $gp, 0x28($sp)
.LD84:
/* 0D84 */ lw     $t9, GOT_func_8001621C($gp)
/* 0D88 */ lw     $a1, 0x50($sp)
/* 0D8C */ addiu  $a0, $s0, 0x18
/* 0D90 */ sw     $t0, 0x38($sp)
/* 0D94 */ jalr   $t9
/* 0D98 */ addiu  $a1, $a1, 0x18
/* 0D9C */ lw     $t0, 0x38($sp)
/* 0DA0 */ lw     $gp, 0x28($sp)
/* 0DA4 */ lwc1   $f16, 0x2C($t0)
/* 0DA8 */ c.lt.s $f0, $f16
/* 0DAC */ nop
/* 0DB0 */ bc1fl  .L1D18
/* 0DB4 */ lw     $ra, 0x2C($sp)
/* 0DB8 */ lw     $t9, GOT_func_80060B20($gp)
/* 0DBC */ lw     $a0, GOT_ro($gp)
/* 0DC0 */ jalr   $t9
/* 0DC4 */ addiu  $a0, $a0, %lo(ro_20)
/* 0DC8 */ lw     $gp, 0x28($sp)
/* 0DCC */ lw     $t9, GOT_func_80060B20($gp)
/* 0DD0 */ lw     $a0, GOT_ro($gp)
/* 0DD4 */ jalr   $t9
/* 0DD8 */ addiu  $a0, $a0, %lo(ro_34)
/* 0DDC */ b      .L1D14
/* 0DE0 */ lw     $gp, 0x28($sp)
.LDE4:
/* 0DE4 */ lh     $a0, 0x38($t0)
/* 0DE8 */ addiu  $at, $zero, -0x1
/* 0DEC */ beql   $a0, $at, .L1D18
/* 0DF0 */ lw     $ra, 0x2C($sp)
/* 0DF4 */ lw     $t9, GOT_func_800147EC($gp)
/* 0DF8 */ jalr   $t9
/* 0DFC */ nop
/* 0E00 */ beqz   $v0, .L1D14
/* 0E04 */ lw     $gp, 0x28($sp)
/* 0E08 */ lh     $v0, 0x2($s0)
/* 0E0C */ bgtz   $v0, .LE1C
/* 0E10 */ addiu  $t6, $v0, 0x32
/* 0E14 */ b      .L1D14
/* 0E18 */ sh     $t6, 0x2($s0)
.LE1C:
/* 0E1C */ b      .L1D14
/* 0E20 */ sh     $zero, 0x2($s0)
.LE24:
/* 0E24 */ lh     $a0, 0x38($t0)
/* 0E28 */ addiu  $at, $zero, -0x1
/* 0E2C */ beql   $a0, $at, .L1100
/* 0E30 */ lh     $v0, 0x3C($t0)
/* 0E34 */ lw     $t9, GOT_func_800147EC($gp)
/* 0E38 */ sw     $t0, 0x38($sp)
/* 0E3C */ jalr   $t9
/* 0E40 */ nop
/* 0E44 */ lw     $gp, 0x28($sp)
/* 0E48 */ beqz   $v0, .L10FC
/* 0E4C */ lw     $t0, 0x38($sp)
/* 0E50 */ lui    $at, 0x3F80
/* 0E54 */ mtc1   $at, $f14
/* 0E58 */ lwc1   $f18, 0x10($t0)
/* 0E5C */ c.le.s $f18, $f14
/* 0E60 */ nop
/* 0E64 */ bc1fl  .L1100
/* 0E68 */ lh     $v0, 0x3C($t0)
/* 0E6C */ lh     $t8, 0x3C($t0)
/* 0E70 */ bnel   $t8, $zero, .L1100
/* 0E74 */ lh     $v0, 0x3C($t0)
/* 0E78 */ lh     $a0, 0x3A($t0)
/* 0E7C */ addiu  $a2, $zero, -0x1
/* 0E80 */ beql   $a2, $a0, .LECC
/* 0E84 */ lh     $v0, 0x36($t0)
/* 0E88 */ lw     $t9, GOT_func_800147EC($gp)
/* 0E8C */ sw     $t0, 0x38($sp)
/* 0E90 */ jalr   $t9
/* 0E94 */ nop
/* 0E98 */ lw     $gp, 0x28($sp)
/* 0E9C */ beqz   $v0, .LEC8
/* 0EA0 */ lw     $t0, 0x38($sp)
/* 0EA4 */ addiu  $t7, $zero, 0x190
/* 0EA8 */ sh     $t7, 0x3C($t0)
/* 0EAC */ lw     $t9, GOT_func_80014670($gp)
/* 0EB0 */ lh     $a0, 0x3A($t0)
/* 0EB4 */ sw     $t0, 0x38($sp)
/* 0EB8 */ jalr   $t9
/* 0EBC */ or     $a1, $zero, $zero
/* 0EC0 */ lw     $gp, 0x28($sp)
/* 0EC4 */ lw     $t0, 0x38($sp)
.LEC8:
/* 0EC8 */ lh     $v0, 0x36($t0)
.LECC:
/* 0ECC */ lui    $at, 0x3F80
/* 0ED0 */ mtc1   $at, $f14
/* 0ED4 */ mtc1   $v0, $f6
/* 0ED8 */ lw     $at, GOT_ro($gp)
/* 0EDC */ lw     $v1, GOT_D_8008C958($gp)
/* 0EE0 */ cvt.s.w $f4, $f6
/* 0EE4 */ lwc1   $f10, %lo(ro_210)($at)
/* 0EE8 */ lwc1   $f16, 0x0($v1)
/* 0EEC */ lwc1   $f6, 0x10($t0)
/* 0EF0 */ addiu  $a2, $zero, -0x1
/* 0EF4 */ mul.s  $f8, $f10, $f4
/* 0EF8 */ nop
/* 0EFC */ mul.s  $f18, $f8, $f16
/* 0F00 */ add.s  $f10, $f6, $f18
/* 0F04 */ swc1   $f10, 0x10($t0)
/* 0F08 */ lwc1   $f0, 0x10($t0)
/* 0F0C */ c.lt.s $f14, $f0
/* 0F10 */ nop
/* 0F14 */ bc1f   .LF60
/* 0F18 */ nop
/* 0F1C */ multu  $v0, $a2
/* 0F20 */ addiu  $t3, $zero, 0x190
/* 0F24 */ swc1   $f14, 0x10($t0)
/* 0F28 */ sh     $t3, 0x3C($t0)
/* 0F2C */ addiu  $a0, $zero, 0x322
/* 0F30 */ addiu  $a1, $zero, 0x1
/* 0F34 */ mflo   $t2
/* 0F38 */ sh     $t2, 0x36($t0)
/* 0F3C */ lw     $t9, GOT_func_80014670($gp)
/* 0F40 */ sw     $t0, 0x38($sp)
/* 0F44 */ jalr   $t9
/* 0F48 */ nop
/* 0F4C */ lui    $at, 0x3F80
/* 0F50 */ mtc1   $at, $f14
/* 0F54 */ lw     $gp, 0x28($sp)
/* 0F58 */ b      .LFB8
/* 0F5C */ lw     $t0, 0x38($sp)
.LF60:
/* 0F60 */ mtc1   $zero, $f12
/* 0F64 */ nop
/* 0F68 */ c.lt.s $f0, $f12
/* 0F6C */ nop
/* 0F70 */ bc1fl  .LFBC
/* 0F74 */ lh     $a0, 0x38($t0)
/* 0F78 */ multu  $v0, $a2
/* 0F7C */ addiu  $t4, $zero, 0x190
/* 0F80 */ swc1   $f12, 0x10($t0)
/* 0F84 */ sh     $t4, 0x3C($t0)
/* 0F88 */ addiu  $a0, $zero, 0x322
/* 0F8C */ or     $a1, $zero, $zero
/* 0F90 */ mflo   $t1
/* 0F94 */ sh     $t1, 0x36($t0)
/* 0F98 */ lw     $t9, GOT_func_80014670($gp)
/* 0F9C */ sw     $t0, 0x38($sp)
/* 0FA0 */ jalr   $t9
/* 0FA4 */ nop
/* 0FA8 */ lui    $at, 0x3F80
/* 0FAC */ mtc1   $at, $f14
/* 0FB0 */ lw     $gp, 0x28($sp)
/* 0FB4 */ lw     $t0, 0x38($sp)
.LFB8:
/* 0FB8 */ lh     $a0, 0x38($t0)
.LFBC:
/* 0FBC */ addiu  $at, $zero, 0x319
/* 0FC0 */ bnel   $a0, $at, .L1050
/* 0FC4 */ addiu  $at, $zero, 0x363
/* 0FC8 */ lw     $at, GOT_ro($gp)
/* 0FCC */ lwc1   $f0, 0x4($t0)
/* 0FD0 */ lwc1   $f4, 0x10($t0)
/* 0FD4 */ lwc1   $f8, %lo(ro_214)($at)
/* 0FD8 */ lw     $at, GOT_ro($gp)
/* 0FDC */ sub.s  $f16, $f8, $f0
/* 0FE0 */ mul.s  $f6, $f4, $f16
/* 0FE4 */ add.s  $f18, $f0, $f6
/* 0FE8 */ swc1   $f18, 0xC($s0)
/* 0FEC */ lwc1   $f2, 0x8($t0)
/* 0FF0 */ lwc1   $f8, %lo(ro_218)($at)
/* 0FF4 */ lwc1   $f10, 0x10($t0)
/* 0FF8 */ lw     $at, GOT_ro($gp)
/* 0FFC */ sub.s  $f4, $f8, $f2
/* 1000 */ mul.s  $f16, $f10, $f4
/* 1004 */ add.s  $f6, $f2, $f16
/* 1008 */ swc1   $f6, 0x10($s0)
/* 100C */ lwc1   $f12, 0xC($t0)
/* 1010 */ lwc1   $f8, %lo(ro_21C)($at)
/* 1014 */ lwc1   $f18, 0x10($t0)
/* 1018 */ lui    $at, 0x4600
/* 101C */ sub.s  $f10, $f8, $f12
/* 1020 */ mul.s  $f4, $f18, $f10
/* 1024 */ mtc1   $at, $f18
/* 1028 */ add.s  $f16, $f12, $f4
/* 102C */ swc1   $f16, 0x14($s0)
/* 1030 */ lwc1   $f6, 0x10($t0)
/* 1034 */ sub.s  $f8, $f14, $f6
/* 1038 */ mul.s  $f10, $f8, $f18
/* 103C */ trunc.w.s $f4, $f10
/* 1040 */ mfc1   $t9, $f4
/* 1044 */ b      .L10DC
/* 1048 */ sh     $t9, 0x0($s0)
/* 104C */ addiu  $at, $zero, 0x363
.L1050:
/* 1050 */ bnel   $a0, $at, .L10E0
/* 1054 */ lw     $v0, 0x50($sp)
/* 1058 */ lw     $at, GOT_ro($gp)
/* 105C */ lwc1   $f0, 0x4($t0)
/* 1060 */ lwc1   $f16, 0x10($t0)
/* 1064 */ lwc1   $f6, %lo(ro_220)($at)
/* 1068 */ lw     $at, GOT_ro($gp)
/* 106C */ sub.s  $f8, $f6, $f0
/* 1070 */ mul.s  $f18, $f16, $f8
/* 1074 */ add.s  $f10, $f0, $f18
/* 1078 */ swc1   $f10, 0xC($s0)
/* 107C */ lwc1   $f2, 0x8($t0)
/* 1080 */ lwc1   $f6, %lo(ro_224)($at)
/* 1084 */ lwc1   $f4, 0x10($t0)
/* 1088 */ lw     $at, GOT_ro($gp)
/* 108C */ sub.s  $f16, $f6, $f2
/* 1090 */ mul.s  $f8, $f4, $f16
/* 1094 */ add.s  $f18, $f2, $f8
/* 1098 */ swc1   $f18, 0x10($s0)
/* 109C */ lwc1   $f12, 0xC($t0)
/* 10A0 */ lwc1   $f6, %lo(ro_228)($at)
/* 10A4 */ lwc1   $f10, 0x10($t0)
/* 10A8 */ lui    $at, 0x4600
/* 10AC */ sub.s  $f4, $f6, $f12
/* 10B0 */ mul.s  $f16, $f10, $f4
/* 10B4 */ mtc1   $at, $f10
/* 10B8 */ add.s  $f8, $f12, $f16
/* 10BC */ swc1   $f8, 0x14($s0)
/* 10C0 */ lwc1   $f18, 0x10($t0)
/* 10C4 */ sub.s  $f6, $f14, $f18
/* 10C8 */ mul.s  $f4, $f6, $f10
/* 10CC */ trunc.w.s $f16, $f4
/* 10D0 */ mfc1   $t8, $f16
/* 10D4 */ nop
/* 10D8 */ sh     $t8, 0x0($s0)
.L10DC:
/* 10DC */ lw     $v0, 0x50($sp)
.L10E0:
/* 10E0 */ lwc1   $f8, 0xC($s0)
/* 10E4 */ swc1   $f8, 0xC($v0)
/* 10E8 */ lwc1   $f18, 0x10($s0)
/* 10EC */ swc1   $f18, 0x10($v0)
/* 10F0 */ lwc1   $f6, 0x14($s0)
/* 10F4 */ b      .L1D14
/* 10F8 */ swc1   $f6, 0x14($v0)
.L10FC:
/* 10FC */ lh     $v0, 0x3C($t0)
.L1100:
/* 1100 */ blezl  $v0, .L1D18
/* 1104 */ lw     $ra, 0x2C($sp)
/* 1108 */ lw     $t7, GOT_D_8008C950($gp)
/* 110C */ lbu    $t7, 0x0($t7)
/* 1110 */ subu   $t2, $v0, $t7
/* 1114 */ sh     $t2, 0x3C($t0)
/* 1118 */ lh     $t3, 0x3C($t0)
/* 111C */ bgtzl  $t3, .L1D18
/* 1120 */ lw     $ra, 0x2C($sp)
/* 1124 */ sh     $zero, 0x3C($t0)
/* 1128 */ lw     $t9, GOT_func_800147EC($gp)
/* 112C */ addiu  $a0, $zero, 0x322
/* 1130 */ jalr   $t9
/* 1134 */ nop
/* 1138 */ beqz   $v0, .L115C
/* 113C */ lw     $gp, 0x28($sp)
/* 1140 */ lw     $t9, GOT_func_80014670($gp)
/* 1144 */ addiu  $a0, $zero, 0x322
/* 1148 */ or     $a1, $zero, $zero
/* 114C */ jalr   $t9
/* 1150 */ nop
/* 1154 */ b      .L1D14
/* 1158 */ lw     $gp, 0x28($sp)
.L115C:
/* 115C */ lw     $t9, GOT_func_800147EC($gp)
/* 1160 */ addiu  $a0, $zero, 0x369
/* 1164 */ jalr   $t9
/* 1168 */ nop
/* 116C */ beqz   $v0, .L1D14
/* 1170 */ lw     $gp, 0x28($sp)
/* 1174 */ lw     $t9, GOT_func_80014670($gp)
/* 1178 */ addiu  $a0, $zero, 0x369
/* 117C */ or     $a1, $zero, $zero
/* 1180 */ jalr   $t9
/* 1184 */ nop
/* 1188 */ b      .L1D14
/* 118C */ lw     $gp, 0x28($sp)
.L1190:
/* 1190 */ lw     $t9, GOT_func_80025F40($gp)
/* 1194 */ or     $a0, $s0, $zero
/* 1198 */ or     $a1, $zero, $zero
/* 119C */ or     $a2, $zero, $zero
/* 11A0 */ or     $a3, $zero, $zero
/* 11A4 */ jalr   $t9
/* 11A8 */ sw     $t0, 0x38($sp)
/* 11AC */ lw     $gp, 0x28($sp)
/* 11B0 */ beqz   $v0, .L11EC
/* 11B4 */ lw     $t0, 0x38($sp)
/* 11B8 */ lb     $t1, 0x41($t0)
/* 11BC */ addiu  $t4, $t1, -0x1
/* 11C0 */ sb     $t4, 0x41($t0)
/* 11C4 */ lb     $t5, 0x41($t0)
/* 11C8 */ bgez   $t5, .L11EC
/* 11CC */ nop
/* 11D0 */ lw     $t9, GOT_func_80022338($gp)
/* 11D4 */ or     $a0, $s0, $zero
/* 11D8 */ sw     $t0, 0x38($sp)
/* 11DC */ jalr   $t9
/* 11E0 */ nop
/* 11E4 */ lw     $gp, 0x28($sp)
/* 11E8 */ lw     $t0, 0x38($sp)
.L11EC:
/* 11EC */ lw     $t9, GOT_func_8001621C($gp)
/* 11F0 */ lw     $a1, 0x50($sp)
/* 11F4 */ addiu  $a0, $s0, 0x18
/* 11F8 */ sw     $t0, 0x38($sp)
/* 11FC */ jalr   $t9
/* 1200 */ addiu  $a1, $a1, 0x18
/* 1204 */ lw     $t0, 0x38($sp)
/* 1208 */ lw     $gp, 0x28($sp)
/* 120C */ lwc1   $f10, 0x2C($t0)
/* 1210 */ c.lt.s $f0, $f10
/* 1214 */ nop
/* 1218 */ bc1fl  .L1D18
/* 121C */ lw     $ra, 0x2C($sp)
/* 1220 */ lw     $t9, GOT_func_80060B20($gp)
/* 1224 */ lw     $a0, GOT_ro($gp)
/* 1228 */ jalr   $t9
/* 122C */ addiu  $a0, $a0, %lo(ro_60)
/* 1230 */ lw     $gp, 0x28($sp)
/* 1234 */ lw     $t9, GOT_func_80060B20($gp)
/* 1238 */ lw     $a0, GOT_ro($gp)
/* 123C */ jalr   $t9
/* 1240 */ addiu  $a0, $a0, %lo(ro_70)
/* 1244 */ b      .L1D14
/* 1248 */ lw     $gp, 0x28($sp)
.L124C:
/* 124C */ lw     $t9, GOT_func_80025F40($gp)
/* 1250 */ or     $a0, $s0, $zero
/* 1254 */ or     $a1, $zero, $zero
/* 1258 */ or     $a2, $zero, $zero
/* 125C */ or     $a3, $zero, $zero
/* 1260 */ jalr   $t9
/* 1264 */ sw     $t0, 0x38($sp)
/* 1268 */ lw     $gp, 0x28($sp)
/* 126C */ beqz   $v0, .L12BC
/* 1270 */ lw     $t0, 0x38($sp)
/* 1274 */ lb     $t9, 0x41($t0)
/* 1278 */ addiu  $t6, $t9, -0x1
/* 127C */ sb     $t6, 0x41($t0)
/* 1280 */ lb     $t8, 0x41($t0)
/* 1284 */ bgez   $t8, .L12BC
/* 1288 */ nop
/* 128C */ lw     $t9, GOT_func_80014670($gp)
/* 1290 */ lh     $a0, 0x38($t0)
/* 1294 */ sw     $t0, 0x38($sp)
/* 1298 */ jalr   $t9
/* 129C */ addiu  $a1, $zero, 0x1
/* 12A0 */ lw     $gp, 0x28($sp)
/* 12A4 */ or     $a0, $s0, $zero
/* 12A8 */ lw     $t9, GOT_func_80022338($gp)
/* 12AC */ jalr   $t9
/* 12B0 */ nop
/* 12B4 */ lw     $gp, 0x28($sp)
/* 12B8 */ lw     $t0, 0x38($sp)
.L12BC:
/* 12BC */ lw     $t9, GOT_func_8001621C($gp)
/* 12C0 */ lw     $a1, 0x50($sp)
/* 12C4 */ addiu  $a0, $s0, 0x18
/* 12C8 */ sw     $t0, 0x38($sp)
/* 12CC */ jalr   $t9
/* 12D0 */ addiu  $a1, $a1, 0x18
/* 12D4 */ lw     $t0, 0x38($sp)
/* 12D8 */ lw     $gp, 0x28($sp)
/* 12DC */ lwc1   $f4, 0x2C($t0)
/* 12E0 */ c.lt.s $f0, $f4
/* 12E4 */ nop
/* 12E8 */ bc1fl  .L1D18
/* 12EC */ lw     $ra, 0x2C($sp)
/* 12F0 */ lw     $t9, GOT_func_80060B20($gp)
/* 12F4 */ lw     $a0, GOT_ro($gp)
/* 12F8 */ jalr   $t9
/* 12FC */ addiu  $a0, $a0, %lo(ro_8C)
/* 1300 */ lw     $gp, 0x28($sp)
/* 1304 */ lw     $t9, GOT_func_80060B20($gp)
/* 1308 */ lw     $a0, GOT_ro($gp)
/* 130C */ jalr   $t9
/* 1310 */ addiu  $a0, $a0, %lo(ro_9C)
/* 1314 */ b      .L1D14
/* 1318 */ lw     $gp, 0x28($sp)
/* 131C */ lw     $t2, 0x54($s0)
.L1320:
/* 1320 */ addiu  $t7, $zero, 0xD
/* 1324 */ addiu  $t3, $zero, 0x2
/* 1328 */ sb     $t7, 0x5D($t2)
/* 132C */ lw     $t1, 0x54($s0)
/* 1330 */ addiu  $t4, $zero, 0xA
/* 1334 */ lui    $at, 0x4120
/* 1338 */ sb     $t3, 0x5E($t1)
/* 133C */ lw     $t5, 0x54($s0)
/* 1340 */ mtc1   $at, $f16
/* 1344 */ addiu  $t6, $zero, 0x1E
/* 1348 */ sh     $t4, 0x52($t5)
/* 134C */ lw     $t9, 0x54($s0)
/* 1350 */ addiu  $a0, $zero, 0x1D9
/* 1354 */ swc1   $f16, 0xC($t9)
/* 1358 */ lw     $t8, 0x54($s0)
/* 135C */ sh     $t6, 0x50($t8)
/* 1360 */ lw     $v0, 0x54($s0)
/* 1364 */ lh     $t7, 0x58($v0)
/* 1368 */ ori    $t2, $t7, 0x1
/* 136C */ sh     $t2, 0x58($v0)
/* 1370 */ lw     $t9, GOT_func_800147EC($gp)
/* 1374 */ sw     $t0, 0x38($sp)
/* 1378 */ jalr   $t9
/* 137C */ nop
/* 1380 */ lw     $gp, 0x28($sp)
/* 1384 */ beqz   $v0, .L139C
/* 1388 */ lw     $t0, 0x38($sp)
/* 138C */ lw     $v0, 0x54($s0)
/* 1390 */ lh     $t3, 0x58($v0)
/* 1394 */ andi   $t1, $t3, 0xFFFE
/* 1398 */ sh     $t1, 0x58($v0)
.L139C:
/* 139C */ lbu    $v1, 0x3E($t0)
/* 13A0 */ addiu  $at, $zero, 0x2
/* 13A4 */ bne    $v1, $at, .L13FC
/* 13A8 */ nop
/* 13AC */ lw     $t4, GOT_D_8008C9A4($gp)
/* 13B0 */ sw     $zero, 0x10($sp)
/* 13B4 */ sw     $zero, 0x14($sp)
/* 13B8 */ lw     $t4, 0x0($t4)
/* 13BC */ sw     $zero, 0x18($sp)
/* 13C0 */ sw     $t0, 0x38($sp)
/* 13C4 */ lw     $t5, 0x0($t4)
/* 13C8 */ or     $a0, $s0, $zero
/* 13CC */ addiu  $a1, $zero, 0x35A
/* 13D0 */ lw     $t9, 0xC($t5)  # D_8008C9A4[2]
/* 13D4 */ addiu  $a2, $zero, 0x43
/* 13D8 */ or     $a3, $zero, $zero
/* 13DC */ jalr   $t9
/* 13E0 */ nop
/* 13E4 */ lw     $t0, 0x38($sp)
/* 13E8 */ lw     $gp, 0x28($sp)
/* 13EC */ lbu    $t6, 0x3E($t0)
/* 13F0 */ addiu  $t8, $t6, -0x1
/* 13F4 */ andi   $v1, $t8, 0xFF
/* 13F8 */ sb     $t8, 0x3E($t0)
.L13FC:
/* 13FC */ beqz   $v1, .L14E8
/* 1400 */ nop
/* 1404 */ lwc1   $f18, 0x10($s0)
/* 1408 */ lwc1   $f6, 0x28($s0)
/* 140C */ lw     $t7, 0x50($sp)
/* 1410 */ lui    $at, 0x4000
/* 1414 */ add.s  $f10, $f18, $f6
/* 1418 */ lwc1   $f8, 0x10($t7)
/* 141C */ c.le.s $f10, $f8
/* 1420 */ nop
/* 1424 */ bc1f   .L14E8
/* 1428 */ nop
/* 142C */ mtc1   $at, $f12
/* 1430 */ lw     $at, GOT_ro($gp)
/* 1434 */ sb     $zero, 0x3E($t0)
/* 1438 */ lwc1   $f4, 0x28($s0)
/* 143C */ lwc1   $f16, %lo(ro_22C)($at)
/* 1440 */ lui    $at, 0x3F00
/* 1444 */ lwc1   $f10, 0x8($s0)
/* 1448 */ mul.s  $f18, $f4, $f16
/* 144C */ mtc1   $at, $f4
/* 1450 */ lwc1   $f0, 0x24($s0)
/* 1454 */ lwc1   $f2, 0x2C($s0)
/* 1458 */ mul.s  $f16, $f10, $f4
/* 145C */ add.s  $f6, $f0, $f0
/* 1460 */ lw     $t2, GOT_D_8008C9A4($gp)
/* 1464 */ swc1   $f18, 0x28($s0)
/* 1468 */ or     $a0, $zero, $zero
/* 146C */ add.s  $f8, $f2, $f2
/* 1470 */ swc1   $f6, 0x24($s0)
/* 1474 */ swc1   $f16, 0x8($s0)
/* 1478 */ addiu  $a1, $zero, 0x35B
/* 147C */ swc1   $f8, 0x2C($s0)
/* 1480 */ lwc1   $f18, 0x18($t0)
/* 1484 */ lwc1   $f8, 0x14($t0)
/* 1488 */ addiu  $a2, $zero, 0x43
/* 148C */ mul.s  $f6, $f18, $f12
/* 1490 */ or     $a3, $zero, $zero
/* 1494 */ mul.s  $f10, $f8, $f12
/* 1498 */ swc1   $f6, 0x18($t0)
/* 149C */ swc1   $f10, 0x14($t0)
/* 14A0 */ lw     $t2, 0x0($t2)
/* 14A4 */ sw     $t0, 0x38($sp)
/* 14A8 */ sw     $zero, 0x18($sp)
/* 14AC */ sw     $zero, 0x14($sp)
/* 14B0 */ sw     $zero, 0x10($sp)
/* 14B4 */ lw     $t3, 0x0($t2)
/* 14B8 */ lw     $t9, 0xC($t3)  # D_8008C9A4[2]
/* 14BC */ jalr   $t9
/* 14C0 */ nop
/* 14C4 */ lw     $gp, 0x28($sp)
/* 14C8 */ lui    $at, 0x3F00
/* 14CC */ mtc1   $at, $f12
/* 14D0 */ lw     $t9, GOT_func_80003B70($gp)
/* 14D4 */ jalr   $t9
/* 14D8 */ nop
/* 14DC */ lw     $t0, 0x38($sp)
/* 14E0 */ lw     $gp, 0x28($sp)
/* 14E4 */ lbu    $v1, 0x3E($t0)
.L14E8:
/* 14E8 */ bnez   $v1, .L1560
/* 14EC */ nop
/* 14F0 */ lw     $at, GOT_ro($gp)
/* 14F4 */ lwc1   $f2, 0x2C($t0)
/* 14F8 */ lwc1   $f4, %lo(ro_230)($at)
/* 14FC */ c.le.s $f2, $f4
/* 1500 */ nop
/* 1504 */ bc1f   .L1560
/* 1508 */ nop
/* 150C */ lw     $v1, GOT_D_8008C958($gp)
/* 1510 */ lui    $at, 0x4120
/* 1514 */ mtc1   $at, $f8
/* 1518 */ lwc1   $f0, 0x0($v1)
/* 151C */ or     $a0, $s0, $zero
/* 1520 */ add.s  $f16, $f0, $f0
/* 1524 */ add.s  $f18, $f2, $f16
/* 1528 */ swc1   $f18, 0x2C($t0)
/* 152C */ lwc1   $f6, 0x2C($t0)
/* 1530 */ lw     $t9, GOT_func_80026940($gp)
/* 1534 */ sw     $t0, 0x38($sp)
/* 1538 */ div.s  $f10, $f6, $f8
/* 153C */ trunc.w.s $f4, $f10
/* 1540 */ mfc1   $t5, $f4
/* 1544 */ nop
/* 1548 */ addiu  $a1, $t5, 0x14
/* 154C */ sll    $t6, $a1, 16
/* 1550 */ jalr   $t9
/* 1554 */ sra    $a1, $t6, 16
/* 1558 */ lw     $gp, 0x28($sp)
/* 155C */ lw     $t0, 0x38($sp)
.L1560:
/* 1560 */ lw     $v1, GOT_D_8008C958($gp)
/* 1564 */ lw     $at, GOT_ro($gp)
/* 1568 */ lh     $t7, 0x4($s0)
/* 156C */ lwc1   $f18, 0x0($v1)
/* 1570 */ lwc1   $f16, %lo(ro_234)($at)
/* 1574 */ lwc1   $f8, 0x28($s0)
/* 1578 */ mtc1   $t7, $f4
/* 157C */ mul.s  $f6, $f16, $f18
/* 1580 */ lh     $t9, 0x2($s0)
/* 1584 */ lw     $t6, GOT_D_8008C950($gp)
/* 1588 */ cvt.s.w $f16, $f4
/* 158C */ add.s  $f10, $f8, $f6
/* 1590 */ swc1   $f10, 0x28($s0)
/* 1594 */ lwc1   $f18, 0x18($t0)
/* 1598 */ mtc1   $t9, $f10
/* 159C */ add.s  $f8, $f16, $f18
/* 15A0 */ cvt.s.w $f4, $f10
/* 15A4 */ lwc1   $f10, 0x28($s0)
/* 15A8 */ trunc.w.s $f6, $f8
/* 15AC */ mfc1   $t3, $f6
/* 15B0 */ lwc1   $f6, 0x10($s0)
/* 15B4 */ sh     $t3, 0x4($s0)
/* 15B8 */ lwc1   $f16, 0x14($t0)
/* 15BC */ add.s  $f18, $f4, $f16
/* 15C0 */ lwc1   $f16, 0xC($s0)
/* 15C4 */ add.s  $f4, $f6, $f10
/* 15C8 */ lwc1   $f10, 0x2C($s0)
/* 15CC */ lwc1   $f6, 0x14($s0)
/* 15D0 */ trunc.w.s $f8, $f18
/* 15D4 */ lwc1   $f18, 0x24($s0)
/* 15D8 */ swc1   $f4, 0x10($s0)
/* 15DC */ add.s  $f4, $f6, $f10
/* 15E0 */ mfc1   $t4, $f8
/* 15E4 */ add.s  $f8, $f16, $f18
/* 15E8 */ swc1   $f4, 0x14($s0)
/* 15EC */ lwc1   $f16, 0x10($s0)
/* 15F0 */ sh     $t4, 0x2($s0)
/* 15F4 */ swc1   $f8, 0xC($s0)
/* 15F8 */ lwc1   $f18, 0xC($s0)
/* 15FC */ lwc1   $f8, 0x14($s0)
/* 1600 */ swc1   $f16, 0x1C($s0)
/* 1604 */ swc1   $f18, 0x18($s0)
/* 1608 */ swc1   $f8, 0x20($s0)
/* 160C */ lh     $t5, 0x36($t0)
/* 1610 */ lbu    $t6, 0x0($t6)
/* 1614 */ subu   $t8, $t5, $t6
/* 1618 */ sh     $t8, 0x36($t0)
/* 161C */ lw     $t7, 0x50($sp)
/* 1620 */ lwc1   $f10, 0x10($s0)
/* 1624 */ lwc1   $f6, 0x10($t7)
/* 1628 */ c.lt.s $f6, $f10
/* 162C */ nop
/* 1630 */ bc1fl  .L169C
/* 1634 */ lh     $t1, 0x36($t0)
/* 1638 */ lw     $t9, GOT_func_800155C4($gp)
/* 163C */ or     $a0, $zero, $zero
/* 1640 */ addiu  $a1, $zero, 0x2
/* 1644 */ jalr   $t9
/* 1648 */ sw     $t0, 0x38($sp)
/* 164C */ lw     $gp, 0x28($sp)
/* 1650 */ bnez   $v0, .L1698
/* 1654 */ lw     $t0, 0x38($sp)
/* 1658 */ lw     $t3, GOT_D_8008C9C4($gp)
/* 165C */ addiu  $t2, $zero, -0x1
/* 1660 */ sw     $t2, 0x10($sp)
/* 1664 */ lw     $t3, 0x0($t3)
/* 1668 */ sw     $zero, 0x14($sp)
/* 166C */ sw     $t0, 0x38($sp)
/* 1670 */ lw     $t9, 0x0($t3)
/* 1674 */ lui    $a3, 0x1
/* 1678 */ ori    $a3, $a3, 0x1
/* 167C */ lw     $t9, 0x8($t9)  # D_8008C9C4[1]
/* 1680 */ or     $a0, $s0, $zero
/* 1684 */ addiu  $a1, $zero, 0x27F
/* 1688 */ jalr   $t9
/* 168C */ or     $a2, $zero, $zero
/* 1690 */ lw     $gp, 0x28($sp)
/* 1694 */ lw     $t0, 0x38($sp)
.L1698:
/* 1698 */ lh     $t1, 0x36($t0)
.L169C:
/* 169C */ bgtzl  $t1, .L1D18
/* 16A0 */ lw     $ra, 0x2C($sp)
/* 16A4 */ lw     $t9, GOT_func_80022338($gp)
/* 16A8 */ or     $a0, $s0, $zero
/* 16AC */ jalr   $t9
/* 16B0 */ nop
/* 16B4 */ b      .L1D14
/* 16B8 */ lw     $gp, 0x28($sp)
.L16BC:
/* 16BC */ lui    $at, 0x4040
/* 16C0 */ mtc1   $at, $f14
/* 16C4 */ lwc1   $f2, 0x1C($t0)
/* 16C8 */ lwc1   $f4, 0x14($t0)
/* 16CC */ lui    $at, 0x4334
/* 16D0 */ mul.s  $f16, $f2, $f14
/* 16D4 */ mtc1   $at, $f8
/* 16D8 */ lui    $at, 0xC334
/* 16DC */ add.s  $f18, $f4, $f16
/* 16E0 */ swc1   $f18, 0x14($t0)
/* 16E4 */ lwc1   $f0, 0x14($t0)
/* 16E8 */ c.lt.s $f8, $f0
/* 16EC */ nop
/* 16F0 */ bc1tl  .L1714
/* 16F4 */ mtc1   $zero, $f12
/* 16F8 */ mtc1   $at, $f6
/* 16FC */ nop
/* 1700 */ c.lt.s $f0, $f6
/* 1704 */ nop
/* 1708 */ bc1fl  .L1724
/* 170C */ lui    $at, 0x42B4
/* 1710 */ mtc1   $zero, $f12
.L1714:
/* 1714 */ nop
/* 1718 */ sub.s  $f10, $f12, $f2
/* 171C */ swc1   $f10, 0x1C($t0)
/* 1720 */ lui    $at, 0x42B4
.L1724:
/* 1724 */ mtc1   $at, $f4
/* 1728 */ lwc1   $f0, 0x18($t0)
/* 172C */ mtc1   $zero, $f12
/* 1730 */ lui    $at, 0xC2B4
/* 1734 */ c.lt.s $f4, $f0
/* 1738 */ nop
/* 173C */ bc1tl  .L1760
/* 1740 */ lwc1   $f18, 0x24($t0)
/* 1744 */ mtc1   $at, $f16
/* 1748 */ nop
/* 174C */ c.lt.s $f0, $f16
/* 1750 */ nop
/* 1754 */ bc1fl  .L1770
/* 1758 */ lwc1   $f6, 0x24($t0)
/* 175C */ lwc1   $f18, 0x24($t0)
.L1760:
/* 1760 */ lwc1   $f0, 0x18($t0)
/* 1764 */ sub.s  $f8, $f12, $f18
/* 1768 */ swc1   $f8, 0x24($t0)
/* 176C */ lwc1   $f6, 0x24($t0)
.L1770:
/* 1770 */ mul.s  $f10, $f6, $f14
/* 1774 */ add.s  $f4, $f0, $f10
/* 1778 */ b      .L1D14
/* 177C */ swc1   $f4, 0x18($t0)
.L1780:
/* 1780 */ lw     $t9, GOT_func_80023914($gp)
/* 1784 */ jalr   $t9
/* 1788 */ nop
/* 178C */ beqz   $v0, .L1D14
/* 1790 */ lw     $gp, 0x28($sp)
/* 1794 */ lwc1   $f16, 0x18($v0)
/* 1798 */ lwc1   $f18, 0x18($s0)
/* 179C */ lwc1   $f8, 0x20($v0)
/* 17A0 */ lwc1   $f6, 0x20($s0)
/* 17A4 */ sub.s  $f0, $f16, $f18
/* 17A8 */ lw     $t9, GOT_sqrtf($gp)
/* 17AC */ sub.s  $f2, $f8, $f6
/* 17B0 */ mul.s  $f10, $f0, $f0
/* 17B4 */ nop
/* 17B8 */ mul.s  $f4, $f2, $f2
/* 17BC */ jalr   $t9
/* 17C0 */ add.s  $f12, $f10, $f4
/* 17C4 */ lui    $at, 0x43C8
/* 17C8 */ mtc1   $at, $f16
/* 17CC */ lw     $gp, 0x28($sp)
/* 17D0 */ lui    $at, 0x4348
/* 17D4 */ c.lt.s $f0, $f16
/* 17D8 */ nop
/* 17DC */ bc1fl  .L1894
/* 17E0 */ mtc1   $at, $f18
/* 17E4 */ lw     $t4, 0xDC($s0)
/* 17E8 */ addiu  $v1, $zero, 0x1
/* 17EC */ bgtzl  $t4, .L1894
/* 17F0 */ mtc1   $at, $f18
/* 17F4 */ lw     $t9, GOT_dllLoad($gp)
/* 17F8 */ addiu  $a0, $zero, 0x1008
/* 17FC */ addiu  $a1, $zero, 0x1
/* 1800 */ jalr   $t9
/* 1804 */ sw     $v1, 0x54($sp)
/* 1808 */ lw     $gp, 0x28($sp)
/* 180C */ lw     $v1, 0x54($sp)
/* 1810 */ sw     $v0, 0x34($sp)
/* 1814 */ lw     $t6, 0x34($sp)
.L1818:
/* 1818 */ addiu  $t5, $zero, -0x1
/* 181C */ sw     $t5, 0x10($sp)
/* 1820 */ sw     $zero, 0x14($sp)
/* 1824 */ sw     $v1, 0x54($sp)
/* 1828 */ lw     $t8, 0x0($t6)
/* 182C */ or     $a0, $s0, $zero
/* 1830 */ or     $a1, $zero, $zero
/* 1834 */ lw     $t9, 0x4($t8)
/* 1838 */ or     $a2, $zero, $zero
/* 183C */ addiu  $a3, $zero, 0x1
/* 1840 */ jalr   $t9
/* 1844 */ nop
/* 1848 */ lw     $v1, 0x54($sp)
/* 184C */ lw     $gp, 0x28($sp)
/* 1850 */ addiu  $v1, $v1, -0x1
/* 1854 */ bnel   $v1, $zero, .L1818
/* 1858 */ lw     $t6, 0x34($sp)
/* 185C */ lw     $t9, GOT_dllFree($gp)
/* 1860 */ lw     $a0, 0x34($sp)
/* 1864 */ jalr   $t9
/* 1868 */ nop
/* 186C */ lw     $gp, 0x28($sp)
/* 1870 */ addiu  $a0, $zero, 0x64
/* 1874 */ addiu  $a1, $zero, 0xC8
/* 1878 */ lw     $t9, GOT_func_800155C4($gp)
/* 187C */ jalr   $t9
/* 1880 */ nop
/* 1884 */ lw     $gp, 0x28($sp)
/* 1888 */ b      .L18B4
/* 188C */ sw     $v0, 0xDC($s0)
/* 1890 */ mtc1   $at, $f18
.L1894:
/* 1894 */ nop
/* 1898 */ c.lt.s $f0, $f18
/* 189C */ nop
/* 18A0 */ bc1f   .L18B4
/* 18A4 */ nop
/* 18A8 */ lw     $t7, 0xDC($s0)
/* 18AC */ addiu  $t2, $t7, -0x1
/* 18B0 */ sw     $t2, 0xDC($s0)
.L18B4:
/* 18B4 */ lw     $t3, GOT_data($gp)
/* 18B8 */ lw     $t3, %lo(data_0)($t3)
/* 18BC */ beqz   $t3, .L1944
/* 18C0 */ nop
/* 18C4 */ lw     $t1, 0xE0($s0)
/* 18C8 */ addiu  $t4, $zero, 0x1
/* 18CC */ bnez   $t1, .L1944
/* 18D0 */ nop
/* 18D4 */ sw     $t4, 0xE0($s0)
/* 18D8 */ lw     $t9, GOT_dllLoad($gp)
/* 18DC */ addiu  $a0, $zero, 0x200A
/* 18E0 */ addiu  $a1, $zero, 0x1
/* 18E4 */ jalr   $t9
/* 18E8 */ nop
/* 18EC */ addiu  $t5, $zero, -0x1
/* 18F0 */ addiu  $t6, $zero, 0xA
/* 18F4 */ sw     $v0, 0x30($sp)
/* 18F8 */ sw     $t6, 0x14($sp)
/* 18FC */ sw     $t5, 0x10($sp)
/* 1900 */ sw     $zero, 0x18($sp)
/* 1904 */ lw     $t8, 0x0($v0)
/* 1908 */ lw     $gp, 0x28($sp)
/* 190C */ or     $a0, $s0, $zero
/* 1910 */ lw     $t9, 0x4($t8)
/* 1914 */ or     $a1, $zero, $zero
/* 1918 */ or     $a2, $zero, $zero
/* 191C */ jalr   $t9
/* 1920 */ addiu  $a3, $zero, 0x1
/* 1924 */ lw     $a0, 0x30($sp)
/* 1928 */ lw     $gp, 0x28($sp)
/* 192C */ beqz   $a0, .L1944
/* 1930 */ nop
/* 1934 */ lw     $t9, GOT_dllFree($gp)
/* 1938 */ jalr   $t9
/* 193C */ nop
/* 1940 */ lw     $gp, 0x28($sp)
.L1944:
/* 1944 */ lw     $t7, GOT_data($gp)
/* 1948 */ lw     $t7, %lo(data_0)($t7)
/* 194C */ bnel   $t7, $zero, .L1D18
/* 1950 */ lw     $ra, 0x2C($sp)
/* 1954 */ b      .L1D14
/* 1958 */ sw     $zero, 0xE0($s0)
.L195C:
/* 195C */ lw     $t9, GOT_func_80023914($gp)
/* 1960 */ jalr   $t9
/* 1964 */ nop
/* 1968 */ beqz   $v0, .L1D14
/* 196C */ lw     $gp, 0x28($sp)
/* 1970 */ lwc1   $f8, 0x18($v0)
/* 1974 */ lwc1   $f6, 0x18($s0)
/* 1978 */ lwc1   $f10, 0x20($v0)
/* 197C */ lwc1   $f4, 0x20($s0)
/* 1980 */ sub.s  $f0, $f8, $f6
/* 1984 */ lw     $t9, GOT_sqrtf($gp)
/* 1988 */ sub.s  $f2, $f10, $f4
/* 198C */ mul.s  $f16, $f0, $f0
/* 1990 */ nop
/* 1994 */ mul.s  $f18, $f2, $f2
/* 1998 */ jalr   $t9
/* 199C */ add.s  $f12, $f16, $f18
/* 19A0 */ lw     $v0, 0xDC($s0)
/* 19A4 */ lw     $gp, 0x28($sp)
/* 19A8 */ lui    $at, 0x4120
/* 19AC */ beql   $v0, $zero, .L1A58
/* 19B0 */ mtc1   $at, $f8
/* 19B4 */ lw     $t2, GOT_D_8008C950($gp)
/* 19B8 */ lbu    $t2, 0x0($t2)
/* 19BC */ subu   $t3, $v0, $t2
/* 19C0 */ bgtz   $t3, .L1A4C
/* 19C4 */ sw     $t3, 0xDC($s0)
/* 19C8 */ lw     $t9, GOT_dllLoad($gp)
/* 19CC */ addiu  $a0, $zero, 0x2009
/* 19D0 */ addiu  $a1, $zero, 0x1
/* 19D4 */ jalr   $t9
/* 19D8 */ nop
/* 19DC */ addiu  $t4, $zero, -0x1
/* 19E0 */ addiu  $t5, $zero, 0x9
/* 19E4 */ sw     $v0, 0x30($sp)
/* 19E8 */ sw     $t5, 0x14($sp)
/* 19EC */ sw     $t4, 0x10($sp)
/* 19F0 */ sw     $zero, 0x18($sp)
/* 19F4 */ lw     $t6, 0x0($v0)
/* 19F8 */ lw     $gp, 0x28($sp)
/* 19FC */ or     $a1, $zero, $zero
/* 1A00 */ lw     $t9, 0x4($t6)
/* 1A04 */ lw     $a0, GOT_data($gp)
/* 1A08 */ or     $a2, $zero, $zero
/* 1A0C */ addiu  $a3, $zero, 0x1
/* 1A10 */ jalr   $t9
/* 1A14 */ lw     $a0, %lo(data_0)($a0)
/* 1A18 */ lw     $a0, 0x30($sp)
/* 1A1C */ lw     $gp, 0x28($sp)
/* 1A20 */ beqz   $a0, .L1A38
/* 1A24 */ nop
/* 1A28 */ lw     $t9, GOT_dllFree($gp)
/* 1A2C */ jalr   $t9
/* 1A30 */ nop
/* 1A34 */ lw     $gp, 0x28($sp)
.L1A38:
/* 1A38 */ lw     $at, GOT_data($gp)
/* 1A3C */ addiu  $t8, $zero, 0x64
/* 1A40 */ sw     $zero, %lo(data_0)($at)
/* 1A44 */ sw     $zero, 0xDC($s0)
/* 1A48 */ sw     $t8, 0xE0($s0)
.L1A4C:
/* 1A4C */ b      .L1B2C
/* 1A50 */ lw     $v1, 0xE0($s0)
/* 1A54 */ mtc1   $at, $f8
.L1A58:
/* 1A58 */ lui    $at, 0x4220
/* 1A5C */ c.le.s $f0, $f8
/* 1A60 */ nop
/* 1A64 */ bc1fl  .L1ADC
/* 1A68 */ mtc1   $at, $f6
/* 1A6C */ lw     $t7, GOT_data($gp)
/* 1A70 */ lw     $t7, %lo(data_0)($t7)
/* 1A74 */ bnel   $t7, $zero, .L1ADC
/* 1A78 */ mtc1   $at, $f6
/* 1A7C */ lw     $t2, 0xE0($s0)
/* 1A80 */ bnel   $t2, $zero, .L1ADC
/* 1A84 */ mtc1   $at, $f6
/* 1A88 */ lw     $t3, GOT_D_8008C9A4($gp)
/* 1A8C */ sw     $zero, 0x10($sp)
/* 1A90 */ sw     $zero, 0x14($sp)
/* 1A94 */ lw     $t3, 0x0($t3)
/* 1A98 */ sw     $zero, 0x18($sp)
/* 1A9C */ or     $a0, $s0, $zero
/* 1AA0 */ lw     $t1, 0x0($t3)
/* 1AA4 */ addiu  $a1, $zero, 0x1D2
/* 1AA8 */ addiu  $a2, $zero, 0x7F
/* 1AAC */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 1AB0 */ or     $a3, $zero, $zero
/* 1AB4 */ jalr   $t9
/* 1AB8 */ nop
/* 1ABC */ lw     $gp, 0x28($sp)
/* 1AC0 */ addiu  $t4, $zero, 0x46
/* 1AC4 */ lw     $at, GOT_data($gp)
/* 1AC8 */ sw     $s0, %lo(data_0)($at)
/* 1ACC */ lw     $v1, 0xE0($s0)
/* 1AD0 */ b      .L1B2C
/* 1AD4 */ sw     $t4, 0xDC($s0)
/* 1AD8 */ mtc1   $at, $f6
.L1ADC:
/* 1ADC */ lw     $v1, 0xE0($s0)
/* 1AE0 */ c.lt.s $f0, $f6
/* 1AE4 */ nop
/* 1AE8 */ bc1fl  .L1B30
/* 1AEC */ addiu  $t8, $v1, -0x1
/* 1AF0 */ bnel   $v1, $zero, .L1B30
/* 1AF4 */ addiu  $t8, $v1, -0x1
/* 1AF8 */ bnel   $v0, $zero, .L1B30
/* 1AFC */ addiu  $t8, $v1, -0x1
/* 1B00 */ lw     $t5, GOT_D_8008C97C($gp)
/* 1B04 */ or     $a0, $zero, $zero
/* 1B08 */ or     $a1, $s0, $zero
/* 1B0C */ lw     $t5, 0x0($t5)
/* 1B10 */ addiu  $a2, $zero, -0x1
/* 1B14 */ lw     $t6, 0x0($t5)
/* 1B18 */ lw     $t9, 0x48($t6)  # D_8008C97C[17]
/* 1B1C */ jalr   $t9
/* 1B20 */ nop
/* 1B24 */ lw     $gp, 0x28($sp)
/* 1B28 */ lw     $v1, 0xE0($s0)
.L1B2C:
/* 1B2C */ addiu  $t8, $v1, -0x1
.L1B30:
/* 1B30 */ bgtz   $t8, .L1D14
/* 1B34 */ sw     $t8, 0xE0($s0)
/* 1B38 */ b      .L1D14
/* 1B3C */ sw     $zero, 0xE0($s0)
.L1B40:
/* 1B40 */ lw     $t3, GOT_D_8008C950($gp)
/* 1B44 */ lh     $t2, 0x3C($t0)
/* 1B48 */ lbu    $t3, 0x0($t3)
/* 1B4C */ subu   $t1, $t2, $t3
/* 1B50 */ sh     $t1, 0x3C($t0)
/* 1B54 */ lh     $t4, 0x3C($t0)
/* 1B58 */ bgezl  $t4, .L1D18
/* 1B5C */ lw     $ra, 0x2C($sp)
/* 1B60 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B64 */ lbu    $a1, 0x40($t0)
/* 1B68 */ sw     $t0, 0x38($sp)
/* 1B6C */ jalr   $t9
/* 1B70 */ or     $a0, $zero, $zero
/* 1B74 */ lw     $t0, 0x38($sp)
/* 1B78 */ lw     $gp, 0x28($sp)
/* 1B7C */ sll    $t6, $v0, 1
/* 1B80 */ lw     $t5, 0x44($t0)
/* 1B84 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 1B88 */ or     $a0, $s0, $zero
/* 1B8C */ addu   $t9, $t5, $t6
/* 1B90 */ lhu    $a1, 0x0($t9)
/* 1B94 */ lw     $t8, 0x0($t8)
/* 1B98 */ sw     $zero, 0x18($sp)
/* 1B9C */ sw     $zero, 0x14($sp)
/* 1BA0 */ sw     $zero, 0x10($sp)
/* 1BA4 */ lw     $t7, 0x0($t8)
/* 1BA8 */ addiu  $a2, $zero, 0x7F
/* 1BAC */ or     $a3, $zero, $zero
/* 1BB0 */ lw     $t9, 0xC($t7)  # D_8008C9A4[2]
/* 1BB4 */ jalr   $t9
/* 1BB8 */ nop
/* 1BBC */ lw     $t0, 0x38($sp)
/* 1BC0 */ lw     $gp, 0x28($sp)
/* 1BC4 */ or     $a0, $zero, $zero
/* 1BC8 */ lhu    $a1, 0x48($t0)
/* 1BCC */ sh     $a1, 0x3C($t0)
/* 1BD0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1BD4 */ jalr   $t9
/* 1BD8 */ nop
/* 1BDC */ lw     $t0, 0x38($sp)
/* 1BE0 */ lw     $gp, 0x28($sp)
/* 1BE4 */ lh     $t2, 0x3C($t0)
/* 1BE8 */ addu   $t3, $t2, $v0
/* 1BEC */ b      .L1D14
/* 1BF0 */ sh     $t3, 0x3C($t0)
/* 1BF4 */ lh     $t1, 0x4($a1)
.L1BF8:
/* 1BF8 */ lui    $at, 0x3FF8
/* 1BFC */ mtc1   $at, $f17
/* 1C00 */ negu   $t4, $t1
/* 1C04 */ mtc1   $t4, $f10
/* 1C08 */ mtc1   $zero, $f16
/* 1C0C */ cvt.d.w $f4, $f10
/* 1C10 */ mul.d  $f18, $f4, $f16
/* 1C14 */ trunc.w.d $f8, $f18
/* 1C18 */ mfc1   $t6, $f8
/* 1C1C */ nop
/* 1C20 */ sh     $t6, 0x4($s0)
/* 1C24 */ lw     $t9, GOT_func_80023914($gp)
/* 1C28 */ sw     $t0, 0x38($sp)
/* 1C2C */ jalr   $t9
/* 1C30 */ nop
/* 1C34 */ lwc1   $f6, 0x18($v0)
/* 1C38 */ lwc1   $f10, 0x18($s0)
/* 1C3C */ lwc1   $f4, 0x20($v0)
/* 1C40 */ lwc1   $f16, 0x20($s0)
/* 1C44 */ sub.s  $f0, $f6, $f10
/* 1C48 */ lwc1   $f18, 0x1C($v0)
/* 1C4C */ lwc1   $f8, 0x1C($s0)
/* 1C50 */ sub.s  $f2, $f4, $f16
/* 1C54 */ mul.s  $f6, $f0, $f0
/* 1C58 */ lw     $gp, 0x28($sp)
/* 1C5C */ sub.s  $f14, $f18, $f8
/* 1C60 */ mul.s  $f10, $f2, $f2
/* 1C64 */ lw     $t9, GOT_sqrtf($gp)
/* 1C68 */ mul.s  $f16, $f14, $f14
/* 1C6C */ add.s  $f4, $f6, $f10
/* 1C70 */ jalr   $t9
/* 1C74 */ add.s  $f12, $f4, $f16
/* 1C78 */ lui    $at, 0x4296
/* 1C7C */ mtc1   $at, $f2
/* 1C80 */ lw     $gp, 0x28($sp)
/* 1C84 */ lw     $t0, 0x38($sp)
/* 1C88 */ c.lt.s $f0, $f2
/* 1C8C */ nop
/* 1C90 */ bc1fl  .L1CD4
/* 1C94 */ c.lt.s $f2, $f0
/* 1C98 */ lbu    $t8, 0x3F($t0)
/* 1C9C */ addiu  $at, $zero, 0x1
/* 1CA0 */ or     $a0, $s0, $zero
/* 1CA4 */ bne    $t8, $at, .L1CD0
/* 1CA8 */ or     $a1, $s0, $zero
/* 1CAC */ sb     $zero, 0x3F($t0)
/* 1CB0 */ lw     $t9, GOT_func_80000450($gp)
/* 1CB4 */ sw     $zero, 0x14($sp)
/* 1CB8 */ sw     $zero, 0x10($sp)
/* 1CBC */ addiu  $a2, $zero, 0x5C
/* 1CC0 */ jalr   $t9
/* 1CC4 */ or     $a3, $zero, $zero
/* 1CC8 */ b      .L1D14
/* 1CCC */ lw     $gp, 0x28($sp)
.L1CD0:
/* 1CD0 */ c.lt.s $f2, $f0
.L1CD4:
/* 1CD4 */ nop
/* 1CD8 */ bc1fl  .L1D18
/* 1CDC */ lw     $ra, 0x2C($sp)
/* 1CE0 */ lbu    $t7, 0x3F($t0)
/* 1CE4 */ or     $a0, $s0, $zero
/* 1CE8 */ or     $a1, $s0, $zero
/* 1CEC */ bnez   $t7, .L1D14
/* 1CF0 */ addiu  $a2, $zero, 0x5D
/* 1CF4 */ addiu  $t9, $zero, 0x1
/* 1CF8 */ sb     $t9, 0x3F($t0)
/* 1CFC */ lw     $t9, GOT_func_80000450($gp)
/* 1D00 */ sw     $zero, 0x14($sp)
/* 1D04 */ sw     $zero, 0x10($sp)
/* 1D08 */ jalr   $t9
/* 1D0C */ or     $a3, $zero, $zero
/* 1D10 */ lw     $gp, 0x28($sp)
.L1D14:
/* 1D14 */ lw     $ra, 0x2C($sp)
.L1D18:
/* 1D18 */ lw     $s0, 0x24($sp)
/* 1D1C */ addiu  $sp, $sp, 0x58
/* 1D20 */ jr     $ra
/* 1D24 */ nop

# export 2
glabel CFTreasureChest_shared_update
/* 1D28 */ sw     $a0, 0x0($sp)
/* 1D2C */ jr     $ra
/* 1D30 */ nop

glabel CFTreasureChest_shared_func_1D34
/* 1D34 */ lui    $gp, 0x0
/* 1D38 */ ori    $gp, $gp, 0x0
/* 1D3C */ nop
/* 1D40 */ addiu  $sp, $sp, -0x40
/* 1D44 */ sw     $s5, 0x34($sp)
/* 1D48 */ sw     $s4, 0x30($sp)
/* 1D4C */ or     $s4, $a2, $zero
/* 1D50 */ or     $s5, $a0, $zero
/* 1D54 */ sw     $ra, 0x3C($sp)
/* 1D58 */ sw     $gp, 0x38($sp)
/* 1D5C */ sw     $s3, 0x2C($sp)
/* 1D60 */ sw     $s2, 0x28($sp)
/* 1D64 */ sw     $s1, 0x24($sp)
/* 1D68 */ sw     $s0, 0x20($sp)
/* 1D6C */ sw     $a1, 0x44($sp)
/* 1D70 */ sw     $a3, 0x4C($sp)
/* 1D74 */ lw     $v1, 0xB8($s5)
/* 1D78 */ addiu  $t6, $zero, -0x1
/* 1D7C */ sb     $zero, 0x62($s4)
/* 1D80 */ sh     $t6, 0x7A($s4)
/* 1D84 */ lh     $v0, 0x46($s5)
/* 1D88 */ slti   $at, $v0, 0xAC
/* 1D8C */ bnez   $at, .L1DBC
/* 1D90 */ addiu  $at, $zero, 0xAE
/* 1D94 */ beq    $v0, $at, .L1F04
/* 1D98 */ addiu  $at, $zero, 0x10D
/* 1D9C */ beq    $v0, $at, .L1F04
/* 1DA0 */ addiu  $at, $zero, 0x2B7
/* 1DA4 */ beq    $v0, $at, .L1E6C
/* 1DA8 */ addiu  $at, $zero, 0x409
/* 1DAC */ beql   $v0, $at, .L1F08
/* 1DB0 */ or     $v0, $zero, $zero
/* 1DB4 */ b      .L1F08
/* 1DB8 */ or     $v0, $zero, $zero
.L1DBC:
/* 1DBC */ addiu  $at, $zero, 0x81
/* 1DC0 */ beq    $v0, $at, .L1DF0
/* 1DC4 */ addiu  $at, $zero, 0x85
/* 1DC8 */ beq    $v0, $at, .L1F04
/* 1DCC */ addiu  $at, $zero, 0x86
/* 1DD0 */ beq    $v0, $at, .L1F04
/* 1DD4 */ addiu  $at, $zero, 0x8E
/* 1DD8 */ beq    $v0, $at, .L1F04
/* 1DDC */ addiu  $at, $zero, 0xAB
/* 1DE0 */ beql   $v0, $at, .L1F08
/* 1DE4 */ or     $v0, $zero, $zero
/* 1DE8 */ b      .L1F08
/* 1DEC */ or     $v0, $zero, $zero
.L1DF0:
/* 1DF0 */ lbu    $t7, 0x98($s4)
/* 1DF4 */ or     $s1, $zero, $zero
/* 1DF8 */ or     $s0, $s4, $zero
/* 1DFC */ blez   $t7, .L1F04
/* 1E00 */ addiu  $s2, $zero, 0x1
/* 1E04 */ lw     $s3, GOT_D_8008C9C4($gp)
/* 1E08 */ lbu    $t8, 0x8E($s0)
.L1E0C:
/* 1E0C */ bnel   $s2, $t8, .L1E4C
/* 1E10 */ sb     $zero, 0x8E($s0)
/* 1E14 */ lw     $t0, 0x0($s3)
/* 1E18 */ addiu  $t9, $zero, -0x1
/* 1E1C */ sw     $t9, 0x10($sp)
/* 1E20 */ sw     $zero, 0x14($sp)
/* 1E24 */ lw     $t1, 0x0($t0)
/* 1E28 */ or     $a0, $s5, $zero
/* 1E2C */ addiu  $a1, $zero, 0x44
/* 1E30 */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 1E34 */ or     $a2, $zero, $zero
/* 1E38 */ addiu  $a3, $zero, 0x2
/* 1E3C */ jalr   $t9
/* 1E40 */ nop
/* 1E44 */ lw     $gp, 0x38($sp)
/* 1E48 */ sb     $zero, 0x8E($s0)
.L1E4C:
/* 1E4C */ lbu    $t2, 0x98($s4)
/* 1E50 */ addiu  $s1, $s1, 0x1
/* 1E54 */ addiu  $s0, $s0, 0x1
/* 1E58 */ slt    $at, $s1, $t2
/* 1E5C */ bnel   $at, $zero, .L1E0C
/* 1E60 */ lbu    $t8, 0x8E($s0)
/* 1E64 */ b      .L1F08
/* 1E68 */ or     $v0, $zero, $zero
.L1E6C:
/* 1E6C */ lw     $t9, GOT_func_800147EC($gp)
/* 1E70 */ lh     $a0, 0x3A($v1)
/* 1E74 */ jalr   $t9
/* 1E78 */ nop
/* 1E7C */ beqz   $v0, .L1E90
/* 1E80 */ lw     $gp, 0x38($sp)
/* 1E84 */ lbu    $t3, 0x9D($s4)
/* 1E88 */ ori    $t4, $t3, 0x4
/* 1E8C */ sb     $t4, 0x9D($s4)
.L1E90:
/* 1E90 */ lbu    $t5, 0x98($s4)
/* 1E94 */ or     $s1, $zero, $zero
/* 1E98 */ or     $s0, $s4, $zero
/* 1E9C */ blez   $t5, .L1F04
/* 1EA0 */ addiu  $s2, $zero, 0x1
/* 1EA4 */ lw     $s3, GOT_D_8008C9C4($gp)
/* 1EA8 */ lbu    $t6, 0x8E($s0)
.L1EAC:
/* 1EAC */ addiu  $t7, $zero, -0x1
/* 1EB0 */ bnel   $s2, $t6, .L1EEC
/* 1EB4 */ sb     $zero, 0x8E($s0)
/* 1EB8 */ lw     $t8, 0x0($s3)
/* 1EBC */ sw     $t7, 0x10($sp)
/* 1EC0 */ sw     $zero, 0x14($sp)
/* 1EC4 */ lw     $t0, 0x0($t8)
/* 1EC8 */ or     $a0, $s5, $zero
/* 1ECC */ addiu  $a1, $zero, 0x44
/* 1ED0 */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 1ED4 */ or     $a2, $zero, $zero
/* 1ED8 */ addiu  $a3, $zero, 0x2
/* 1EDC */ jalr   $t9
/* 1EE0 */ nop
/* 1EE4 */ lw     $gp, 0x38($sp)
/* 1EE8 */ sb     $zero, 0x8E($s0)
.L1EEC:
/* 1EEC */ lbu    $t1, 0x98($s4)
/* 1EF0 */ addiu  $s1, $s1, 0x1
/* 1EF4 */ addiu  $s0, $s0, 0x1
/* 1EF8 */ slt    $at, $s1, $t1
/* 1EFC */ bnel   $at, $zero, .L1EAC
/* 1F00 */ lbu    $t6, 0x8E($s0)
.L1F04:
/* 1F04 */ or     $v0, $zero, $zero
.L1F08:
/* 1F08 */ lw     $ra, 0x3C($sp)
/* 1F0C */ lw     $s0, 0x20($sp)
/* 1F10 */ lw     $s1, 0x24($sp)
/* 1F14 */ lw     $s2, 0x28($sp)
/* 1F18 */ lw     $s3, 0x2C($sp)
/* 1F1C */ lw     $s4, 0x30($sp)
/* 1F20 */ lw     $s5, 0x34($sp)
/* 1F24 */ jr     $ra
/* 1F28 */ addiu  $sp, $sp, 0x40

# export 3
glabel CFTreasureChest_shared_print
/* 1F2C */ lui    $gp, 0x0
/* 1F30 */ ori    $gp, $gp, 0x0
/* 1F34 */ nop
/* 1F38 */ addiu  $sp, $sp, -0x28
/* 1F3C */ sw     $ra, 0x24($sp)
/* 1F40 */ sw     $gp, 0x20($sp)
/* 1F44 */ lb     $t6, 0x3F($sp)
/* 1F48 */ beql   $t6, $zero, .L1FAC
/* 1F4C */ lw     $ra, 0x24($sp)
/* 1F50 */ lh     $v0, 0x46($a0)
/* 1F54 */ addiu  $at, $zero, 0x4FA
/* 1F58 */ lb     $t7, 0x3F($sp)
/* 1F5C */ beql   $v0, $at, .L1FAC
/* 1F60 */ lw     $ra, 0x24($sp)
/* 1F64 */ beqz   $t7, .L1FA8
/* 1F68 */ addiu  $at, $zero, 0x549
/* 1F6C */ beq    $v0, $at, .L1FA8
/* 1F70 */ lb     $t8, 0x3F($sp)
/* 1F74 */ beqz   $t8, .L1FA8
/* 1F78 */ addiu  $at, $zero, 0x1B8
/* 1F7C */ beql   $v0, $at, .L1FAC
/* 1F80 */ lw     $ra, 0x24($sp)
/* 1F84 */ lw     $t9, 0x38($sp)
/* 1F88 */ lui    $at, 0x3F80
/* 1F8C */ mtc1   $at, $f4
/* 1F90 */ sw     $t9, 0x10($sp)
/* 1F94 */ lw     $t9, GOT_func_80035000($gp)
/* 1F98 */ swc1   $f4, 0x14($sp)
/* 1F9C */ jalr   $t9
/* 1FA0 */ nop
/* 1FA4 */ lw     $gp, 0x20($sp)
.L1FA8:
/* 1FA8 */ lw     $ra, 0x24($sp)
.L1FAC:
/* 1FAC */ addiu  $sp, $sp, 0x28
/* 1FB0 */ jr     $ra
/* 1FB4 */ nop

# export 4
glabel CFTreasureChest_shared_free
/* 1FB8 */ lui    $gp, 0x0
/* 1FBC */ ori    $gp, $gp, 0x0
/* 1FC0 */ nop
/* 1FC4 */ addiu  $sp, $sp, -0x20
/* 1FC8 */ sw     $ra, 0x1C($sp)
/* 1FCC */ sw     $gp, 0x18($sp)
/* 1FD0 */ sw     $a1, 0x24($sp)
/* 1FD4 */ lw     $t6, GOT_D_8008C9B4($gp)
/* 1FD8 */ lw     $t6, 0x0($t6)
/* 1FDC */ lw     $t7, 0x0($t6)
/* 1FE0 */ lw     $t9, 0x18($t7)  # D_8008C9B4[5]
/* 1FE4 */ jalr   $t9
/* 1FE8 */ nop
/* 1FEC */ lw     $gp, 0x18($sp)
/* 1FF0 */ lw     $ra, 0x1C($sp)
/* 1FF4 */ addiu  $sp, $sp, 0x20
/* 1FF8 */ jr     $ra
/* 1FFC */ nop

# export 5
glabel CFTreasureChest_shared_getModelFlags
/* 2000 */ sw     $a0, 0x0($sp)
/* 2004 */ addiu  $v0, $zero, 0x1
/* 2008 */ jr     $ra
/* 200C */ nop

# export 6
glabel CFTreasureChest_shared_getStateSize
/* 2010 */ sw     $a0, 0x0($sp)
/* 2014 */ sw     $a1, 0x4($sp)
/* 2018 */ addiu  $v0, $zero, 0x4C
/* 201C */ jr     $ra
/* 2020 */ nop
/* 2024 */ nop
/* 2028 */ nop
/* 202C */ nop

dll_rodata
ro_0:
    .asciz "\tHit Krystal\n"
    .balign 4
ro_10:
    .asciz "\tHit Krystal\n"
    .balign 4
ro_20:
    .asciz "\tMoonSeed Mound\n"
    .balign 4
ro_34:
    .asciz "\tThe Player Guesses that a Seed goes here!\n"
    .balign 4
ro_60:
    .asciz "\tNoPass Vine\n"
    .balign 4
ro_70:
    .asciz "\tThe Player Burns it away!\n"
    .balign 4
ro_8C:
    .asciz "\tNoPass Vine\n"
    .balign 4
ro_9C:
    .asciz "\tThe Player Burns it away!\n"
    .balign 4
jtbl_B8:
    .gpword .L2F4
    .gpword .L7BC
    .gpword .L318
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L344
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L7BC
    .gpword .L1EC
    .gpword .L1EC
    .gpword .L1EC
ro_14C:
    .word 0x4704E600  # 34022f
ro_150:
    .word 0x43E48000  # 457f
ro_154:
    .word 0x46AFF600  # 22523f
ro_158:
    .word 0x4704E600  # 34022f
ro_15C:
    .word 0x43E48000  # 457f
ro_160:
    .word 0x46AFF600  # 22523f
ro_164:
    .word 0x3D23D70A  # 0.04f
ro_168:
    .word 0x3D23D70A  # 0.04f
ro_16C:
    .word 0x3C23D70A  # 0.01f
ro_170:
    .word 0x3E99999A  # 0.3f
ro_174:
    .word 0x3D4CCCCD  # 0.05f
ro_178:
    .word 0x3E4CCCCD  # 0.2f
jtbl_17C:
    .gpword .LD84
    .gpword .L1D14
    .gpword .L1190
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L124C
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .L1D14
    .gpword .LDE4
    .gpword .LDE4
    .gpword .LE24
ro_210:
    .word 0x3A83126F  # 0.001f
ro_214:
    .word 0x46675C00  # 14807f
ro_218:
    .word 0x43E48000  # 457f
ro_21C:
    .word 0x454E9000  # 3305f
ro_220:
    .word 0x46647400  # 14621f
ro_224:
    .word 0x43E48000  # 457f
ro_228:
    .word 0x45195000  # 2453f
ro_22C:
    .word 0xBECCCCCD  # -0.4f
ro_230:
    .word 0x471C4000  # 40000f
ro_234:
    .word 0xBE19999A  # -0.15f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x01570158
    .word 0x015A015B
    .word 0x00000000
