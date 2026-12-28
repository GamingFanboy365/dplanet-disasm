# DLL 612 (id 0x8193): WMinroom (objects: WMinroom, WMsun, WL_Crystal)
# text 0x1F20, rodata 0x60, data 0x30, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WMinroom_ctor
dll_dtor   WMinroom_dtor
dll_export WMinroom_setup  # 0
dll_export WMinroom_control  # 1
dll_export WMinroom_update  # 2
dll_export WMinroom_print  # 3
dll_export WMinroom_free  # 4
dll_export WMinroom_getModelFlags  # 5
dll_export WMinroom_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C9F4, 0x10
got_import func_800147EC, 0x14
got_import func_80014670, 0x18
got_import dllLoad, 0x1C
got_import func_800155C4, 0x20
got_import mmAlloc, 0x24
got_import func_80022338, 0x28
got_import func_800348A0, 0x2C
got_import D_8008C958, 0x30
got_import D_8008C950, 0x34
got_import func_80003B70, 0x38
got_import D_8008C9C4, 0x3C
got_import D_8008C9A4, 0x40
got_import func_80000860, 0x44
got_import func_800412E4, 0x48
got_import func_80035000, 0x4C
got_import func_800412A4, 0x50
got_import dllFree, 0x54
got_import mmFree, 0x58
got_import func_80003800, 0x5C
got_import func_80015DAC, 0x60
got_import sqrtf, 0x64
got_import func_80016110, 0x68
got_import func_8001EAA4, 0x6C
dll_gp_relocs
    .word WMinroom_setup
    .word WMinroom_control
    .word WMinroom_print
    .word WMinroom_free
    .word WMinroom_func_17B8
dll_data_relocs
dll_got_end

dll_text

glabel WMinroom_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WMinroom_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WMinroom_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s4, 0x24($sp)
/* 002C */ or     $s4, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s3, 0x20($sp)
/* 003C */ sw     $s2, 0x1C($sp)
/* 0040 */ sw     $s1, 0x18($sp)
/* 0044 */ sw     $s0, 0x14($sp)
/* 0048 */ sw     $a1, 0x34($sp)
/* 004C */ sw     $a2, 0x38($sp)
/* 0050 */ lw     $t6, GOT_D_8008C9F4($gp)
/* 0054 */ lw     $s2, 0xB8($s4)
/* 0058 */ lb     $a0, 0xAC($s4)
/* 005C */ lw     $t6, 0x0($t6)
/* 0060 */ lw     $t7, 0x0($t6)
/* 0064 */ lw     $t9, 0x40($t7)  # D_8008C9F4[15]
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ addiu  $at, $zero, 0x3
/* 0074 */ bne    $v0, $at, .LAC
/* 0078 */ lw     $gp, 0x28($sp)
/* 007C */ lw     $t9, GOT_func_800147EC($gp)
/* 0080 */ addiu  $a0, $zero, 0x21B
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ bnez   $v0, .LAC
/* 0090 */ lw     $gp, 0x28($sp)
/* 0094 */ lw     $t9, GOT_func_80014670($gp)
/* 0098 */ addiu  $a0, $zero, 0x21B
/* 009C */ addiu  $a1, $zero, 0x1
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x28($sp)
.LAC:
/* 00AC */ addiu  $t8, $zero, 0x1
/* 00B0 */ sw     $zero, 0x8($s2)
/* 00B4 */ sw     $zero, 0xC($s2)
/* 00B8 */ sb     $t8, 0x11($s2)
/* 00BC */ lh     $v0, 0x46($s4)
/* 00C0 */ addiu  $at, $zero, 0x262
/* 00C4 */ bnel   $v0, $at, .L124
/* 00C8 */ addiu  $at, $zero, 0x2BD
/* 00CC */ lw     $v0, 0x34($sp)
/* 00D0 */ addiu  $t2, $zero, 0x64
/* 00D4 */ lb     $t0, 0x18($v0)
/* 00D8 */ sll    $t1, $t0, 8
/* 00DC */ sh     $t1, 0x0($s4)
/* 00E0 */ sh     $t2, 0x2($s2)
/* 00E4 */ lh     $v1, 0x1C($v0)
/* 00E8 */ slti   $at, $v1, 0x3E8
/* 00EC */ bnel   $at, $zero, .L114
/* 00F0 */ lui    $at, 0x3F80
/* 00F4 */ mtc1   $v1, $f4
/* 00F8 */ lui    $at, 0x447A
/* 00FC */ mtc1   $at, $f8
/* 0100 */ cvt.s.w $f6, $f4
/* 0104 */ div.s  $f10, $f6, $f8
/* 0108 */ b      .L45C
/* 010C */ swc1   $f10, 0x8($s4)
/* 0110 */ lui    $at, 0x3F80
.L114:
/* 0114 */ mtc1   $at, $f16
/* 0118 */ b      .L45C
/* 011C */ swc1   $f16, 0x8($s4)
/* 0120 */ addiu  $at, $zero, 0x2BD
.L124:
/* 0124 */ bnel   $v0, $at, .L2E0
/* 0128 */ addiu  $at, $zero, 0x2C2
/* 012C */ lw     $at, GOT_bss($gp)
/* 0130 */ addiu  $v0, $zero, 0x320
/* 0134 */ lw     $a0, 0x34($sp)
/* 0138 */ sh     $v0, %lo(bss_0)($at)
/* 013C */ lw     $at, GOT_bss($gp)
/* 0140 */ sh     $v0, %lo(bss_2)($at)
/* 0144 */ lw     $at, GOT_bss($gp)
/* 0148 */ sh     $v0, %lo(bss_4)($at)
/* 014C */ lw     $at, GOT_bss($gp)
/* 0150 */ sh     $v0, %lo(bss_6)($at)
/* 0154 */ lw     $at, GOT_bss($gp)
/* 0158 */ sh     $v0, %lo(bss_8)($at)
/* 015C */ lb     $t3, 0x18($a0)
/* 0160 */ lui    $at, 0x3F80
/* 0164 */ sll    $t4, $t3, 8
/* 0168 */ sh     $t4, 0x0($s4)
/* 016C */ lh     $v1, 0x1C($a0)
/* 0170 */ bltzl  $v1, .L198
/* 0174 */ mtc1   $at, $f10
/* 0178 */ mtc1   $v1, $f18
/* 017C */ lui    $at, 0x447A
/* 0180 */ mtc1   $at, $f6
/* 0184 */ cvt.s.w $f4, $f18
/* 0188 */ div.s  $f8, $f4, $f6
/* 018C */ b      .L1A0
/* 0190 */ swc1   $f8, 0x8($s4)
/* 0194 */ mtc1   $at, $f10
.L198:
/* 0198 */ nop
/* 019C */ swc1   $f10, 0x8($s4)
.L1A0:
/* 01A0 */ lb     $t5, 0x19($a0)
/* 01A4 */ addiu  $at, $zero, 0x1
/* 01A8 */ sb     $t5, 0xAD($s4)
/* 01AC */ lb     $v0, 0xAD($s4)
/* 01B0 */ bnez   $v0, .L230
/* 01B4 */ nop
/* 01B8 */ lw     $t9, GOT_dllLoad($gp)
/* 01BC */ addiu  $a0, $zero, 0x2012
/* 01C0 */ addiu  $a1, $zero, 0x1
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x28($sp)
/* 01D0 */ sw     $v0, 0xC($s2)
/* 01D4 */ addiu  $a0, $zero, 0x12C
/* 01D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 01DC */ addiu  $a1, $zero, 0x258
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x28($sp)
/* 01EC */ sh     $v0, 0x2($s2)
/* 01F0 */ addiu  $a0, $zero, 0x12C
/* 01F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 01F8 */ addiu  $a1, $zero, 0x258
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $gp, 0x28($sp)
/* 0208 */ sh     $v0, 0x4($s2)
/* 020C */ addiu  $a0, $zero, 0x1036
/* 0210 */ lw     $t9, GOT_dllLoad($gp)
/* 0214 */ addiu  $a1, $zero, 0x1
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x28($sp)
/* 0224 */ lw     $at, GOT_data($gp)
/* 0228 */ b      .L2D4
/* 022C */ sw     $v0, %lo(data_0)($at)
.L230:
/* 0230 */ bnel   $v0, $at, .L278
/* 0234 */ addiu  $at, $zero, 0x2
/* 0238 */ lw     $t9, GOT_func_800155C4($gp)
/* 023C */ addiu  $a0, $zero, 0x1F4
/* 0240 */ addiu  $a1, $zero, 0x320
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x28($sp)
/* 0250 */ sh     $v0, 0x2($s2)
/* 0254 */ addiu  $a0, $zero, 0x1F4
/* 0258 */ lw     $t9, GOT_func_800155C4($gp)
/* 025C */ addiu  $a1, $zero, 0x320
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x28($sp)
/* 026C */ b      .L2D4
/* 0270 */ sh     $v0, 0x4($s2)
/* 0274 */ addiu  $at, $zero, 0x2
.L278:
/* 0278 */ bne    $v0, $at, .L2D4
/* 027C */ nop
/* 0280 */ lw     $t9, GOT_dllLoad($gp)
/* 0284 */ addiu  $a0, $zero, 0x2012
/* 0288 */ addiu  $a1, $zero, 0x1
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lw     $gp, 0x28($sp)
/* 0298 */ sw     $v0, 0xC($s2)
/* 029C */ addiu  $a0, $zero, 0x2BC
/* 02A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 02A4 */ addiu  $a1, $zero, 0x3E8
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x28($sp)
/* 02B4 */ sh     $v0, 0x2($s2)
/* 02B8 */ addiu  $a0, $zero, 0x2BC
/* 02BC */ lw     $t9, GOT_func_800155C4($gp)
/* 02C0 */ addiu  $a1, $zero, 0x3E8
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x28($sp)
/* 02D0 */ sh     $v0, 0x4($s2)
.L2D4:
/* 02D4 */ b      .L45C
/* 02D8 */ sb     $zero, 0x36($s4)
/* 02DC */ addiu  $at, $zero, 0x2C2
.L2E0:
/* 02E0 */ bnel   $v0, $at, .L460
/* 02E4 */ lw     $ra, 0x2C($sp)
/* 02E8 */ lb     $t7, 0xAD($s4)
/* 02EC */ lw     $t6, 0x7C($s4)
/* 02F0 */ addiu  $a0, $zero, 0xA0
/* 02F4 */ sll    $t9, $t7, 2
/* 02F8 */ addu   $t8, $t6, $t9
/* 02FC */ lw     $t9, GOT_mmAlloc($gp)
/* 0300 */ lw     $s3, 0x0($t8)
/* 0304 */ addiu  $a1, $zero, 0xE
/* 0308 */ jalr   $t9
/* 030C */ or     $a2, $zero, $zero
/* 0310 */ lw     $gp, 0x28($sp)
/* 0314 */ sw     $v0, 0x8($s2)
/* 0318 */ addiu  $s0, $zero, 0x14
.L31C:
/* 031C */ lw     $t2, 0x0($s3)
/* 0320 */ lw     $t9, GOT_func_800155C4($gp)
/* 0324 */ addiu  $s0, $s0, -0x1
/* 0328 */ lh     $a1, 0x62($t2)
/* 032C */ sll    $t0, $s0, 16
/* 0330 */ sra    $s0, $t0, 16
/* 0334 */ or     $a0, $zero, $zero
/* 0338 */ jalr   $t9
/* 033C */ addiu  $a1, $a1, -0x1
/* 0340 */ lw     $t3, 0x8($s2)
/* 0344 */ sll    $s1, $s0, 1
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ addu   $t4, $t3, $s1
/* 0350 */ sh     $v0, 0x0($t4)
/* 0354 */ lw     $t5, 0x8($s2)
/* 0358 */ addiu  $a0, $zero, 0xA
/* 035C */ addiu  $a1, $zero, 0x14
/* 0360 */ addu   $t7, $t5, $s1
/* 0364 */ sh     $zero, 0x28($t7)
/* 0368 */ lw     $t9, GOT_func_800155C4($gp)
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $t6, 0x8($s2)
/* 0378 */ lw     $gp, 0x28($sp)
/* 037C */ addiu  $a0, $zero, 0x50
/* 0380 */ addu   $t9, $t6, $s1
/* 0384 */ sh     $v0, 0x50($t9)
/* 0388 */ lw     $t9, GOT_func_800155C4($gp)
/* 038C */ addiu  $a1, $zero, 0xFF
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $t8, 0x8($s2)
/* 039C */ lw     $gp, 0x28($sp)
/* 03A0 */ addu   $t0, $t8, $s1
/* 03A4 */ bnez   $s0, .L31C
/* 03A8 */ sh     $v0, 0x78($t0)
/* 03AC */ lb     $t2, 0xAD($s4)
/* 03B0 */ lw     $t1, 0x7C($s4)
/* 03B4 */ addiu  $v0, $zero, 0x55
/* 03B8 */ sll    $t3, $t2, 2
/* 03BC */ addu   $t4, $t1, $t3
/* 03C0 */ lw     $s3, 0x0($t4)
/* 03C4 */ lw     $t5, 0x0($s3)
/* 03C8 */ lw     $v1, 0x4($s3)
/* 03CC */ lh     $s0, 0x62($t5)
/* 03D0 */ beql   $s0, $zero, .L400
/* 03D4 */ addiu  $v0, $zero, 0x55
.L3D8:
/* 03D8 */ addiu  $s0, $s0, -0x1
/* 03DC */ sll    $t7, $s0, 16
/* 03E0 */ sra    $s0, $t7, 16
/* 03E4 */ sll    $t9, $s0, 4
/* 03E8 */ addu   $t8, $v1, $t9
/* 03EC */ bnez   $s0, .L3D8
/* 03F0 */ sb     $v0, 0xF($t8)
/* 03F4 */ lw     $t0, 0x0($s3)
/* 03F8 */ lh     $s0, 0x62($t0)
/* 03FC */ addiu  $v0, $zero, 0x55
.L400:
/* 0400 */ beqz   $s0, .L424
/* 0404 */ lw     $v1, 0x8($s3)
.L408:
/* 0408 */ addiu  $s0, $s0, -0x1
/* 040C */ sll    $t2, $s0, 16
/* 0410 */ sra    $s0, $t2, 16
/* 0414 */ sll    $t3, $s0, 4
/* 0418 */ addu   $t4, $v1, $t3
/* 041C */ bnez   $s0, .L408
/* 0420 */ sb     $v0, 0xF($t4)
.L424:
/* 0424 */ sb     $zero, 0x36($s4)
/* 0428 */ lw     $t5, 0x34($sp)
/* 042C */ lh     $v1, 0x1C($t5)
/* 0430 */ beql   $v1, $zero, .L460
/* 0434 */ lw     $ra, 0x2C($sp)
/* 0438 */ mtc1   $v1, $f16
/* 043C */ lui    $at, 0x447A
/* 0440 */ mtc1   $at, $f4
/* 0444 */ cvt.s.w $f18, $f16
/* 0448 */ lui    $at, 0x3F80
/* 044C */ mtc1   $at, $f8
/* 0450 */ div.s  $f6, $f18, $f4
/* 0454 */ div.s  $f10, $f8, $f6
/* 0458 */ swc1   $f10, 0x8($s4)
.L45C:
/* 045C */ lw     $ra, 0x2C($sp)
.L460:
/* 0460 */ lw     $s0, 0x14($sp)
/* 0464 */ lw     $s1, 0x18($sp)
/* 0468 */ lw     $s2, 0x1C($sp)
/* 046C */ lw     $s3, 0x20($sp)
/* 0470 */ lw     $s4, 0x24($sp)
/* 0474 */ jr     $ra
/* 0478 */ addiu  $sp, $sp, 0x30

# export 1
glabel WMinroom_control
/* 047C */ lui    $gp, 0x0
/* 0480 */ ori    $gp, $gp, 0x0
/* 0484 */ nop
/* 0488 */ addiu  $sp, $sp, -0x70
/* 048C */ sw     $s1, 0x2C($sp)
/* 0490 */ or     $s1, $a0, $zero
/* 0494 */ sw     $ra, 0x34($sp)
/* 0498 */ sw     $gp, 0x30($sp)
/* 049C */ sw     $s0, 0x28($sp)
/* 04A0 */ lw     $t6, 0xB8($s1)
/* 04A4 */ mtc1   $zero, $f4
/* 04A8 */ addiu  $t7, $zero, 0x1
/* 04AC */ sh     $t7, 0x64($sp)
/* 04B0 */ sw     $t6, 0x6C($sp)
/* 04B4 */ swc1   $f4, 0x5C($sp)
/* 04B8 */ lh     $v0, 0x46($s1)
/* 04BC */ addiu  $at, $zero, 0x262
/* 04C0 */ or     $s0, $zero, $zero
/* 04C4 */ bnel   $v0, $at, .L7A4
/* 04C8 */ addiu  $at, $zero, 0x2C2
/* 04CC */ lw     $t9, GOT_func_800147EC($gp)
/* 04D0 */ addiu  $a0, $zero, 0x38F
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ beqz   $v0, .L4F8
/* 04E0 */ lw     $gp, 0x30($sp)
/* 04E4 */ lw     $t9, GOT_func_80022338($gp)
/* 04E8 */ or     $a0, $s1, $zero
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lw     $gp, 0x30($sp)
.L4F8:
/* 04F8 */ lw     $t9, GOT_func_800348A0($gp)
/* 04FC */ or     $a0, $s1, $zero
/* 0500 */ addiu  $a1, $zero, 0x1
/* 0504 */ jalr   $t9
/* 0508 */ or     $a2, $zero, $zero
/* 050C */ beqz   $v0, .L534
/* 0510 */ lw     $gp, 0x30($sp)
/* 0514 */ lh     $t8, 0xA($v0)
/* 0518 */ addiu  $t9, $t8, -0x10
/* 051C */ sh     $t9, 0xA($v0)
/* 0520 */ lh     $t0, 0xA($v0)
/* 0524 */ slti   $at, $t0, -0x3E0
/* 0528 */ beqz   $at, .L534
/* 052C */ nop
/* 0530 */ sh     $zero, 0xA($v0)
.L534:
/* 0534 */ lw     $t9, GOT_func_800147EC($gp)
/* 0538 */ addiu  $a0, $zero, 0x21B
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ beqz   $v0, .L550
/* 0548 */ lw     $gp, 0x30($sp)
/* 054C */ addiu  $s0, $zero, 0x64
.L550:
/* 0550 */ lw     $t9, GOT_func_800147EC($gp)
/* 0554 */ addiu  $a0, $zero, 0x21C
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ beqz   $v0, .L56C
/* 0564 */ lw     $gp, 0x30($sp)
/* 0568 */ addiu  $s0, $zero, 0xC8
.L56C:
/* 056C */ lw     $t9, GOT_func_800147EC($gp)
/* 0570 */ addiu  $a0, $zero, 0x21D
/* 0574 */ jalr   $t9
/* 0578 */ nop
/* 057C */ beqz   $v0, .L588
/* 0580 */ lw     $gp, 0x30($sp)
/* 0584 */ addiu  $s0, $zero, 0x190
.L588:
/* 0588 */ lw     $t9, GOT_func_800147EC($gp)
/* 058C */ addiu  $a0, $zero, 0x21F
/* 0590 */ jalr   $t9
/* 0594 */ nop
/* 0598 */ beqz   $v0, .L5A4
/* 059C */ lw     $gp, 0x30($sp)
/* 05A0 */ addiu  $s0, $zero, 0x320
.L5A4:
/* 05A4 */ lw     $t9, GOT_func_800147EC($gp)
/* 05A8 */ addiu  $a0, $zero, 0x221
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ beqz   $v0, .L5C0
/* 05B8 */ lw     $gp, 0x30($sp)
/* 05BC */ addiu  $s0, $zero, 0x640
.L5C0:
/* 05C0 */ lw     $t9, GOT_func_800147EC($gp)
/* 05C4 */ addiu  $a0, $zero, 0x222
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ beqz   $v0, .L5F0
/* 05D4 */ lw     $gp, 0x30($sp)
/* 05D8 */ lw     $at, GOT_ro($gp)
/* 05DC */ addiu  $t1, $zero, 0x3
/* 05E0 */ sh     $t1, 0x64($sp)
/* 05E4 */ lwc1   $f0, %lo(ro_0)($at)
/* 05E8 */ addiu  $s0, $zero, 0x1900
/* 05EC */ swc1   $f0, 0x5C($sp)
.L5F0:
/* 05F0 */ lw     $t2, 0x6C($sp)
/* 05F4 */ lwc1   $f0, 0x5C($sp)
/* 05F8 */ lh     $v0, 0x2($t2)
/* 05FC */ slt    $at, $v0, $s0
/* 0600 */ beqz   $at, .L664
/* 0604 */ nop
/* 0608 */ lw     $t3, GOT_D_8008C950($gp)
/* 060C */ lh     $t4, 0x64($sp)
/* 0610 */ lw     $v1, GOT_D_8008C958($gp)
/* 0614 */ lbu    $t3, 0x0($t3)
/* 0618 */ lui    $at, 0x4248
/* 061C */ multu  $t3, $t4
/* 0620 */ mflo   $t5
/* 0624 */ addu   $t6, $v0, $t5
/* 0628 */ sh     $t6, 0x2($t2)
/* 062C */ lwc1   $f8, 0x0($v1)
/* 0630 */ lwc1   $f6, 0x8($s1)
/* 0634 */ mul.s  $f10, $f0, $f8
/* 0638 */ mtc1   $at, $f8
/* 063C */ sub.s  $f16, $f6, $f10
/* 0640 */ lwc1   $f10, 0x10($s1)
/* 0644 */ swc1   $f16, 0x8($s1)
/* 0648 */ lwc1   $f18, 0x0($v1)
/* 064C */ mul.s  $f4, $f0, $f18
/* 0650 */ nop
/* 0654 */ mul.s  $f6, $f4, $f8
/* 0658 */ add.s  $f16, $f10, $f6
/* 065C */ b      .L6CC
/* 0660 */ swc1   $f16, 0x10($s1)
.L664:
/* 0664 */ lw     $t9, GOT_func_800147EC($gp)
/* 0668 */ addiu  $a0, $zero, 0x222
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ beqz   $v0, .L6CC
/* 0678 */ lw     $gp, 0x30($sp)
/* 067C */ lw     $t9, GOT_func_800147EC($gp)
/* 0680 */ addiu  $a0, $zero, 0x38D
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ bnez   $v0, .L6CC
/* 0690 */ lw     $gp, 0x30($sp)
/* 0694 */ lw     $t9, GOT_func_80014670($gp)
/* 0698 */ addiu  $a0, $zero, 0x38D
/* 069C */ addiu  $a1, $zero, 0x1
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ lw     $gp, 0x30($sp)
/* 06AC */ addiu  $a0, $zero, 0x370
/* 06B0 */ or     $a1, $zero, $zero
/* 06B4 */ lw     $t9, GOT_func_80014670($gp)
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ lw     $t7, 0x6C($sp)
/* 06C4 */ lw     $gp, 0x30($sp)
/* 06C8 */ sb     $zero, 0x11($t7)
.L6CC:
/* 06CC */ lw     $t9, GOT_func_800147EC($gp)
/* 06D0 */ addiu  $a0, $zero, 0x38D
/* 06D4 */ jalr   $t9
/* 06D8 */ nop
/* 06DC */ bnez   $v0, .L768
/* 06E0 */ lw     $gp, 0x30($sp)
/* 06E4 */ lw     $v0, 0x6C($sp)
/* 06E8 */ lh     $t8, 0x2($v0)
/* 06EC */ slti   $at, $t8, 0x961
/* 06F0 */ bnel   $at, $zero, .L76C
/* 06F4 */ lw     $v0, 0x6C($sp)
/* 06F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 06FC */ or     $a0, $zero, $zero
/* 0700 */ addiu  $a1, $zero, 0x64
/* 0704 */ jalr   $t9
/* 0708 */ nop
/* 070C */ bnez   $v0, .L768
/* 0710 */ lw     $gp, 0x30($sp)
/* 0714 */ lw     $t9, 0x6C($sp)
/* 0718 */ lui    $at, 0x4516
/* 071C */ mtc1   $at, $f8
/* 0720 */ lh     $t0, 0x2($t9)
/* 0724 */ lw     $at, GOT_ro($gp)
/* 0728 */ lw     $t9, GOT_func_80003B70($gp)
/* 072C */ addiu  $t1, $t0, -0x960
/* 0730 */ mtc1   $t1, $f18
/* 0734 */ lwc1   $f6, %lo(ro_4)($at)
/* 0738 */ cvt.s.w $f4, $f18
/* 073C */ div.s  $f10, $f4, $f8
/* 0740 */ mul.s  $f12, $f10, $f6
/* 0744 */ jalr   $t9
/* 0748 */ nop
/* 074C */ lw     $gp, 0x30($sp)
/* 0750 */ addiu  $a0, $zero, 0x370
/* 0754 */ addiu  $a1, $zero, 0x1
/* 0758 */ lw     $t9, GOT_func_80014670($gp)
/* 075C */ jalr   $t9
/* 0760 */ nop
/* 0764 */ lw     $gp, 0x30($sp)
.L768:
/* 0768 */ lw     $v0, 0x6C($sp)
.L76C:
/* 076C */ lh     $t3, 0x0($s1)
/* 0770 */ lh     $t4, 0x2($v0)
/* 0774 */ addu   $t5, $t3, $t4
/* 0778 */ sh     $t5, 0x0($s1)
/* 077C */ lbu    $t6, 0x11($v0)
/* 0780 */ bnel   $t6, $zero, .L15F4
/* 0784 */ lw     $ra, 0x34($sp)
/* 0788 */ lw     $t9, GOT_func_80022338($gp)
/* 078C */ or     $a0, $s1, $zero
/* 0790 */ jalr   $t9
/* 0794 */ nop
/* 0798 */ b      .L15F0
/* 079C */ lw     $gp, 0x30($sp)
/* 07A0 */ addiu  $at, $zero, 0x2C2
.L7A4:
/* 07A4 */ bne    $v0, $at, .L848
/* 07A8 */ nop
/* 07AC */ lw     $t9, GOT_func_800147EC($gp)
/* 07B0 */ addiu  $a0, $zero, 0x38F
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ beqz   $v0, .L15F0
/* 07C0 */ lw     $gp, 0x30($sp)
/* 07C4 */ lbu    $v0, 0x36($s1)
/* 07C8 */ slti   $at, $v0, 0xFA
/* 07CC */ beql   $at, $zero, .L7E8
/* 07D0 */ lh     $a3, 0x42($sp)
/* 07D4 */ lw     $t2, GOT_D_8008C950($gp)
/* 07D8 */ lbu    $t2, 0x0($t2)
/* 07DC */ addu   $t8, $v0, $t2
/* 07E0 */ sh     $t8, 0x42($sp)
/* 07E4 */ lh     $a3, 0x42($sp)
.L7E8:
/* 07E8 */ slti   $at, $a3, 0xFB
/* 07EC */ bnel   $at, $zero, .L7FC
/* 07F0 */ sb     $a3, 0x36($s1)
/* 07F4 */ addiu  $a3, $zero, 0xFA
/* 07F8 */ sb     $a3, 0x36($s1)
.L7FC:
/* 07FC */ lw     $t9, GOT_func_800348A0($gp)
/* 0800 */ or     $a0, $s1, $zero
/* 0804 */ or     $a1, $zero, $zero
/* 0808 */ jalr   $t9
/* 080C */ or     $a2, $zero, $zero
/* 0810 */ beqz   $v0, .L15F0
/* 0814 */ lw     $gp, 0x30($sp)
/* 0818 */ lw     $t0, GOT_D_8008C950($gp)
/* 081C */ lh     $t9, 0x8($v0)
/* 0820 */ lbu    $t0, 0x0($t0)
/* 0824 */ sll    $t1, $t0, 3
/* 0828 */ subu   $t3, $t9, $t1
/* 082C */ sh     $t3, 0x8($v0)
/* 0830 */ lh     $t4, 0x8($v0)
/* 0834 */ slti   $at, $t4, -0x3E0
/* 0838 */ beql   $at, $zero, .L15F4
/* 083C */ lw     $ra, 0x34($sp)
/* 0840 */ b      .L15F0
/* 0844 */ sh     $zero, 0x8($v0)
.L848:
/* 0848 */ lw     $t9, GOT_func_800147EC($gp)
/* 084C */ addiu  $a0, $zero, 0x38F
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ beqz   $v0, .LB48
/* 085C */ lw     $gp, 0x30($sp)
/* 0860 */ lb     $v1, 0xAD($s1)
/* 0864 */ bnel   $v1, $zero, .L8B8
/* 0868 */ addiu  $at, $zero, 0x1
/* 086C */ lbu    $v0, 0x36($s1)
/* 0870 */ addiu  $at, $zero, 0xFF
/* 0874 */ beq    $v0, $at, .L8B4
/* 0878 */ slti   $at, $v0, 0xFF
/* 087C */ beql   $at, $zero, .L898
/* 0880 */ lh     $a3, 0x42($sp)
/* 0884 */ lw     $t5, GOT_D_8008C950($gp)
/* 0888 */ lbu    $t5, 0x0($t5)
/* 088C */ addu   $t2, $v0, $t5
/* 0890 */ sh     $t2, 0x42($sp)
/* 0894 */ lh     $a3, 0x42($sp)
.L898:
/* 0898 */ slti   $at, $a3, 0x100
/* 089C */ bnel   $at, $zero, .L8AC
/* 08A0 */ sb     $a3, 0x36($s1)
/* 08A4 */ addiu  $a3, $zero, 0xFF
/* 08A8 */ sb     $a3, 0x36($s1)
.L8AC:
/* 08AC */ b      .L958
/* 08B0 */ lb     $v1, 0xAD($s1)
.L8B4:
/* 08B4 */ addiu  $at, $zero, 0x1
.L8B8:
/* 08B8 */ bnel   $v1, $at, .L90C
/* 08BC */ addiu  $at, $zero, 0x2
/* 08C0 */ lbu    $v0, 0x36($s1)
/* 08C4 */ addiu  $at, $zero, 0x55
/* 08C8 */ beq    $v0, $at, .L908
/* 08CC */ slti   $at, $v0, 0x55
/* 08D0 */ beql   $at, $zero, .L8EC
/* 08D4 */ lh     $a3, 0x42($sp)
/* 08D8 */ lw     $t7, GOT_D_8008C950($gp)
/* 08DC */ lbu    $t7, 0x0($t7)
/* 08E0 */ addu   $t0, $v0, $t7
/* 08E4 */ sh     $t0, 0x42($sp)
/* 08E8 */ lh     $a3, 0x42($sp)
.L8EC:
/* 08EC */ slti   $at, $a3, 0x56
/* 08F0 */ bnel   $at, $zero, .L900
/* 08F4 */ sb     $a3, 0x36($s1)
/* 08F8 */ addiu  $a3, $zero, 0x55
/* 08FC */ sb     $a3, 0x36($s1)
.L900:
/* 0900 */ b      .L958
/* 0904 */ lb     $v1, 0xAD($s1)
.L908:
/* 0908 */ addiu  $at, $zero, 0x2
.L90C:
/* 090C */ bne    $v1, $at, .L958
/* 0910 */ nop
/* 0914 */ lbu    $v0, 0x36($s1)
/* 0918 */ addiu  $at, $zero, 0x19
/* 091C */ beq    $v0, $at, .L958
/* 0920 */ slti   $at, $v0, 0x19
/* 0924 */ beql   $at, $zero, .L940
/* 0928 */ lh     $a3, 0x42($sp)
/* 092C */ lw     $t9, GOT_D_8008C950($gp)
/* 0930 */ lbu    $t9, 0x0($t9)
/* 0934 */ addu   $t3, $v0, $t9
/* 0938 */ sh     $t3, 0x42($sp)
/* 093C */ lh     $a3, 0x42($sp)
.L940:
/* 0940 */ slti   $at, $a3, 0x1A
/* 0944 */ bnel   $at, $zero, .L954
/* 0948 */ sb     $a3, 0x36($s1)
/* 094C */ addiu  $a3, $zero, 0x19
/* 0950 */ sb     $a3, 0x36($s1)
.L954:
/* 0954 */ lb     $v1, 0xAD($s1)
.L958:
/* 0958 */ bnel   $v1, $zero, .L15F4
/* 095C */ lw     $ra, 0x34($sp)
/* 0960 */ lw     $t5, GOT_D_8008C9C4($gp)
/* 0964 */ addiu  $t4, $zero, -0x1
/* 0968 */ sw     $t4, 0x10($sp)
/* 096C */ lw     $t5, 0x0($t5)
/* 0970 */ sw     $zero, 0x14($sp)
/* 0974 */ or     $a0, $s1, $zero
/* 0978 */ lw     $t6, 0x0($t5)
/* 097C */ addiu  $a1, $zero, 0x1A9
/* 0980 */ or     $a2, $zero, $zero
/* 0984 */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 0988 */ lui    $a3, 0x1
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lw     $gp, 0x30($sp)
/* 0998 */ addiu  $t2, $zero, -0x1
/* 099C */ sw     $t2, 0x10($sp)
/* 09A0 */ lw     $t7, GOT_D_8008C9C4($gp)
/* 09A4 */ sw     $zero, 0x14($sp)
/* 09A8 */ or     $a0, $s1, $zero
/* 09AC */ lw     $t7, 0x0($t7)
/* 09B0 */ addiu  $a1, $zero, 0x1A9
/* 09B4 */ or     $a2, $zero, $zero
/* 09B8 */ lw     $t8, 0x0($t7)
/* 09BC */ lui    $a3, 0x1
/* 09C0 */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 09C4 */ jalr   $t9
/* 09C8 */ nop
/* 09CC */ lw     $gp, 0x30($sp)
/* 09D0 */ or     $a0, $zero, $zero
/* 09D4 */ addiu  $a1, $zero, 0x4
/* 09D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 09DC */ jalr   $t9
/* 09E0 */ nop
/* 09E4 */ bnez   $v0, .LA24
/* 09E8 */ lw     $gp, 0x30($sp)
/* 09EC */ lw     $t1, GOT_data($gp)
/* 09F0 */ addiu  $t0, $zero, -0x1
/* 09F4 */ sw     $t0, 0x10($sp)
/* 09F8 */ lw     $t1, %lo(data_0)($t1)
/* 09FC */ sw     $zero, 0x14($sp)
/* 0A00 */ or     $a0, $s1, $zero
/* 0A04 */ lw     $t3, 0x0($t1)
/* 0A08 */ or     $a1, $zero, $zero
/* 0A0C */ or     $a2, $zero, $zero
/* 0A10 */ lw     $t9, 0x4($t3)
/* 0A14 */ addiu  $a3, $zero, 0x1
/* 0A18 */ jalr   $t9
/* 0A1C */ nop
/* 0A20 */ lw     $gp, 0x30($sp)
.LA24:
/* 0A24 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A28 */ or     $a0, $zero, $zero
/* 0A2C */ addiu  $a1, $zero, 0x96
/* 0A30 */ jalr   $t9
/* 0A34 */ nop
/* 0A38 */ bnez   $v0, .LB2C
/* 0A3C */ lw     $gp, 0x30($sp)
/* 0A40 */ mtc1   $zero, $f0
/* 0A44 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A48 */ lui    $at, 0x3F80
/* 0A4C */ mtc1   $at, $f16
/* 0A50 */ addiu  $s0, $zero, 0x32
/* 0A54 */ or     $a0, $zero, $zero
/* 0A58 */ ori    $a1, $zero, 0xFFFF
/* 0A5C */ swc1   $f0, 0x50($sp)
/* 0A60 */ swc1   $f0, 0x54($sp)
/* 0A64 */ swc1   $f0, 0x58($sp)
/* 0A68 */ jalr   $t9
/* 0A6C */ swc1   $f16, 0x4C($sp)
/* 0A70 */ lw     $gp, 0x30($sp)
/* 0A74 */ sh     $v0, 0x48($sp)
/* 0A78 */ or     $a0, $zero, $zero
/* 0A7C */ lw     $t9, GOT_func_800155C4($gp)
/* 0A80 */ ori    $a1, $zero, 0xFFFF
/* 0A84 */ jalr   $t9
/* 0A88 */ nop
/* 0A8C */ lw     $gp, 0x30($sp)
/* 0A90 */ sh     $v0, 0x46($sp)
/* 0A94 */ or     $a0, $zero, $zero
/* 0A98 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A9C */ ori    $a1, $zero, 0xFFFF
/* 0AA0 */ jalr   $t9
/* 0AA4 */ nop
/* 0AA8 */ lw     $gp, 0x30($sp)
/* 0AAC */ sh     $v0, 0x44($sp)
/* 0AB0 */ sw     $zero, 0x10($sp)
/* 0AB4 */ lw     $t4, GOT_D_8008C9A4($gp)
/* 0AB8 */ sw     $zero, 0x14($sp)
/* 0ABC */ sw     $zero, 0x18($sp)
/* 0AC0 */ lw     $t4, 0x0($t4)
/* 0AC4 */ or     $a0, $zero, $zero
/* 0AC8 */ addiu  $a1, $zero, 0x487
/* 0ACC */ lw     $t5, 0x0($t4)
/* 0AD0 */ addiu  $a2, $zero, 0x43
/* 0AD4 */ or     $a3, $zero, $zero
/* 0AD8 */ lw     $t9, 0xC($t5)  # D_8008C9A4[2]
/* 0ADC */ jalr   $t9
/* 0AE0 */ nop
/* 0AE4 */ lw     $gp, 0x30($sp)
.LAE8:
/* 0AE8 */ lw     $t8, GOT_D_8008C9C4($gp)
/* 0AEC */ addiu  $t7, $zero, -0x1
/* 0AF0 */ sw     $t7, 0x10($sp)
/* 0AF4 */ lw     $t8, 0x0($t8)
/* 0AF8 */ sw     $zero, 0x14($sp)
/* 0AFC */ addiu  $s0, $s0, -0x1
/* 0B00 */ lw     $t0, 0x0($t8)
/* 0B04 */ sll    $t6, $s0, 16
/* 0B08 */ sra    $s0, $t6, 16
/* 0B0C */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 0B10 */ or     $a0, $s1, $zero
/* 0B14 */ addiu  $a1, $zero, 0x1AA
/* 0B18 */ addiu  $a2, $sp, 0x44
/* 0B1C */ jalr   $t9
/* 0B20 */ lui    $a3, 0x1
/* 0B24 */ bnez   $s0, .LAE8
/* 0B28 */ lw     $gp, 0x30($sp)
.LB2C:
/* 0B2C */ lw     $t9, GOT_text($gp)
/* 0B30 */ or     $a0, $s1, $zero
/* 0B34 */ addiu  $t9, $t9, %lo(WMinroom_func_17B8)
/* 0B38 */ jalr   $t9
/* 0B3C */ nop
/* 0B40 */ b      .L15F0
/* 0B44 */ lw     $gp, 0x30($sp)
.LB48:
/* 0B48 */ lw     $t3, 0x6C($sp)
/* 0B4C */ lh     $t1, 0x4($s1)
/* 0B50 */ lh     $t6, 0x0($s1)
/* 0B54 */ lh     $t4, 0x4($t3)
/* 0B58 */ addiu  $a0, $zero, 0x38D
/* 0B5C */ addu   $t5, $t1, $t4
/* 0B60 */ sh     $t5, 0x4($s1)
/* 0B64 */ lw     $t2, 0x6C($sp)
/* 0B68 */ lh     $t7, 0x2($t2)
/* 0B6C */ addu   $t8, $t6, $t7
/* 0B70 */ sh     $t8, 0x0($s1)
/* 0B74 */ lw     $t9, GOT_func_800147EC($gp)
/* 0B78 */ jalr   $t9
/* 0B7C */ nop
/* 0B80 */ beqz   $v0, .L15F0
/* 0B84 */ lw     $gp, 0x30($sp)
/* 0B88 */ lb     $t0, 0xAD($s1)
/* 0B8C */ bnel   $t0, $zero, .L134C
/* 0B90 */ lb     $t6, 0xAD($s1)
/* 0B94 */ lw     $t9, GOT_bss($gp)
/* 0B98 */ lh     $t9, %lo(bss_6)($t9)
/* 0B9C */ bnez   $t9, .LDD8
/* 0BA0 */ nop
/* 0BA4 */ lw     $v1, GOT_bss($gp)
/* 0BA8 */ addiu  $v1, $v1, %lo(bss_8)
/* 0BAC */ lh     $t3, 0x0($v1)
/* 0BB0 */ slti   $at, $t3, 0x259
/* 0BB4 */ bnez   $at, .LBEC
/* 0BB8 */ nop
/* 0BBC */ lw     $t9, GOT_func_800155C4($gp)
/* 0BC0 */ or     $a0, $zero, $zero
/* 0BC4 */ addiu  $a1, $zero, 0xA
/* 0BC8 */ jalr   $t9
/* 0BCC */ nop
/* 0BD0 */ bnez   $v0, .LBEC
/* 0BD4 */ lw     $gp, 0x30($sp)
/* 0BD8 */ lw     $t9, GOT_func_80003B70($gp)
/* 0BDC */ lw     $at, GOT_ro($gp)
/* 0BE0 */ jalr   $t9
/* 0BE4 */ lwc1   $f12, %lo(ro_8)($at)
/* 0BE8 */ lw     $gp, 0x30($sp)
.LBEC:
/* 0BEC */ lw     $v1, GOT_bss($gp)
/* 0BF0 */ addiu  $v1, $v1, %lo(bss_8)
/* 0BF4 */ lh     $t1, 0x0($v1)
/* 0BF8 */ slti   $at, $t1, 0x2BC
/* 0BFC */ beqz   $at, .LC60
/* 0C00 */ nop
/* 0C04 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C08 */ or     $a0, $zero, $zero
/* 0C0C */ addiu  $a1, $zero, 0x5
/* 0C10 */ jalr   $t9
/* 0C14 */ nop
/* 0C18 */ bnez   $v0, .LC60
/* 0C1C */ lw     $gp, 0x30($sp)
/* 0C20 */ lw     $t2, 0x6C($sp)
/* 0C24 */ addiu  $t4, $zero, -0x1
/* 0C28 */ addiu  $t5, $zero, 0x12
/* 0C2C */ sw     $t5, 0x14($sp)
/* 0C30 */ sw     $t4, 0x10($sp)
/* 0C34 */ sw     $zero, 0x18($sp)
/* 0C38 */ lw     $t6, 0xC($t2)
/* 0C3C */ or     $a0, $s1, $zero
/* 0C40 */ or     $a1, $zero, $zero
/* 0C44 */ lw     $t7, 0x0($t6)
/* 0C48 */ or     $a2, $zero, $zero
/* 0C4C */ lui    $a3, 0x1
/* 0C50 */ lw     $t9, 0x4($t7)
/* 0C54 */ jalr   $t9
/* 0C58 */ nop
/* 0C5C */ lw     $gp, 0x30($sp)
.LC60:
/* 0C60 */ lw     $v1, GOT_bss($gp)
/* 0C64 */ addiu  $v1, $v1, %lo(bss_8)
/* 0C68 */ lh     $v0, 0x0($v1)
/* 0C6C */ blez   $v0, .LDD8
/* 0C70 */ nop
/* 0C74 */ lw     $t8, GOT_D_8008C950($gp)
/* 0C78 */ lbu    $t8, 0x0($t8)
/* 0C7C */ subu   $t0, $v0, $t8
/* 0C80 */ sh     $t0, 0x0($v1)
/* 0C84 */ lh     $t3, 0x0($v1)
/* 0C88 */ slti   $at, $t3, 0xC8
/* 0C8C */ beqz   $at, .LD14
/* 0C90 */ nop
/* 0C94 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C98 */ or     $a0, $zero, $zero
/* 0C9C */ addiu  $a1, $zero, 0x1
/* 0CA0 */ jalr   $t9
/* 0CA4 */ nop
/* 0CA8 */ bnez   $v0, .LD14
/* 0CAC */ lw     $gp, 0x30($sp)
/* 0CB0 */ lw     $t1, GOT_bss($gp)
/* 0CB4 */ lui    $at, 0x4348
/* 0CB8 */ mtc1   $at, $f8
/* 0CBC */ lh     $t1, %lo(bss_8)($t1)
/* 0CC0 */ lw     $at, GOT_ro($gp)
/* 0CC4 */ lw     $t5, GOT_D_8008C9C4($gp)
/* 0CC8 */ mtc1   $t1, $f18
/* 0CCC */ lwc1   $f6, %lo(ro_C)($at)
/* 0CD0 */ lw     $t5, 0x0($t5)
/* 0CD4 */ cvt.s.w $f4, $f18
/* 0CD8 */ addiu  $t4, $zero, -0x1
/* 0CDC */ sw     $t4, 0x10($sp)
/* 0CE0 */ sw     $zero, 0x14($sp)
/* 0CE4 */ or     $a0, $s1, $zero
/* 0CE8 */ addiu  $a1, $zero, 0x1B1
/* 0CEC */ div.s  $f10, $f4, $f8
/* 0CF0 */ addiu  $a2, $sp, 0x44
/* 0CF4 */ lui    $a3, 0x1
/* 0CF8 */ add.s  $f16, $f10, $f6
/* 0CFC */ swc1   $f16, 0x50($sp)
/* 0D00 */ lw     $t2, 0x0($t5)
/* 0D04 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 0D08 */ jalr   $t9
/* 0D0C */ nop
/* 0D10 */ lw     $gp, 0x30($sp)
.LD14:
/* 0D14 */ lw     $v1, GOT_bss($gp)
/* 0D18 */ addiu  $s0, $zero, 0xC8
/* 0D1C */ addiu  $v1, $v1, %lo(bss_8)
/* 0D20 */ lh     $t6, 0x0($v1)
/* 0D24 */ bgtz   $t6, .LDD8
/* 0D28 */ nop
/* 0D2C */ sh     $zero, 0x0($v1)
.LD30:
/* 0D30 */ lw     $t3, GOT_D_8008C9C4($gp)
/* 0D34 */ addiu  $t0, $zero, -0x1
/* 0D38 */ sw     $t0, 0x10($sp)
/* 0D3C */ lw     $t3, 0x0($t3)
/* 0D40 */ sw     $zero, 0x14($sp)
/* 0D44 */ addiu  $s0, $s0, -0x1
/* 0D48 */ lw     $t1, 0x0($t3)
/* 0D4C */ sll    $t7, $s0, 16
/* 0D50 */ sra    $s0, $t7, 16
/* 0D54 */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 0D58 */ or     $a0, $s1, $zero
/* 0D5C */ addiu  $a1, $zero, 0x1B2
/* 0D60 */ or     $a2, $zero, $zero
/* 0D64 */ jalr   $t9
/* 0D68 */ lui    $a3, 0x1
/* 0D6C */ bnez   $s0, .LD30
/* 0D70 */ lw     $gp, 0x30($sp)
/* 0D74 */ lw     $t9, GOT_func_80014670($gp)
/* 0D78 */ addiu  $a0, $zero, 0x38D
/* 0D7C */ or     $a1, $zero, $zero
/* 0D80 */ jalr   $t9
/* 0D84 */ nop
/* 0D88 */ lw     $gp, 0x30($sp)
/* 0D8C */ addiu  $a0, $zero, 0x38F
/* 0D90 */ addiu  $a1, $zero, 0x1
/* 0D94 */ lw     $t9, GOT_func_80014670($gp)
/* 0D98 */ jalr   $t9
/* 0D9C */ nop
/* 0DA0 */ lw     $gp, 0x30($sp)
/* 0DA4 */ or     $a0, $s1, $zero
/* 0DA8 */ or     $a1, $s1, $zero
/* 0DAC */ lw     $t9, GOT_func_80000860($gp)
/* 0DB0 */ addiu  $a2, $zero, 0x31
/* 0DB4 */ or     $a3, $zero, $zero
/* 0DB8 */ jalr   $t9
/* 0DBC */ nop
/* 0DC0 */ lw     $gp, 0x30($sp)
/* 0DC4 */ lw     $t9, GOT_func_80003B70($gp)
/* 0DC8 */ lw     $at, GOT_ro($gp)
/* 0DCC */ jalr   $t9
/* 0DD0 */ lwc1   $f12, %lo(ro_10)($at)
/* 0DD4 */ lw     $gp, 0x30($sp)
.LDD8:
/* 0DD8 */ lw     $t4, GOT_bss($gp)
/* 0DDC */ addiu  $t5, $zero, -0x1
/* 0DE0 */ lh     $t4, %lo(bss_0)($t4)
/* 0DE4 */ bnez   $t4, .L112C
/* 0DE8 */ nop
/* 0DEC */ lw     $a1, GOT_bss($gp)
/* 0DF0 */ addiu  $at, $zero, 0xC8
/* 0DF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DF8 */ lh     $a1, %lo(bss_2)($a1)
/* 0DFC */ or     $a0, $zero, $zero
/* 0E00 */ addiu  $a1, $a1, 0x2
/* 0E04 */ div    $zero, $a1, $at
/* 0E08 */ mflo   $a1
/* 0E0C */ jalr   $t9
/* 0E10 */ nop
/* 0E14 */ bnez   $v0, .LE54
/* 0E18 */ lw     $gp, 0x30($sp)
/* 0E1C */ lw     $t6, GOT_D_8008C9C4($gp)
/* 0E20 */ addiu  $t2, $zero, -0x1
/* 0E24 */ sw     $t2, 0x10($sp)
/* 0E28 */ lw     $t6, 0x0($t6)
/* 0E2C */ sw     $zero, 0x14($sp)
/* 0E30 */ or     $a0, $s1, $zero
/* 0E34 */ lw     $t7, 0x0($t6)
/* 0E38 */ addiu  $a1, $zero, 0x1AE
/* 0E3C */ addiu  $a2, $sp, 0x44
/* 0E40 */ lw     $t9, 0x8($t7)  # D_8008C9C4[1]
/* 0E44 */ lui    $a3, 0x1
/* 0E48 */ jalr   $t9
/* 0E4C */ nop
/* 0E50 */ lw     $gp, 0x30($sp)
.LE54:
/* 0E54 */ lw     $t8, GOT_bss($gp)
/* 0E58 */ addiu  $s0, $zero, 0x46
/* 0E5C */ lw     $t9, GOT_func_800155C4($gp)
/* 0E60 */ lh     $t8, %lo(bss_2)($t8)
/* 0E64 */ or     $a0, $zero, $zero
/* 0E68 */ div    $zero, $t8, $s0
/* 0E6C */ mflo   $a1
/* 0E70 */ bnez   $s0, .LE7C
/* 0E74 */ nop
/* 0E78 */ break  7
.LE7C:
/* 0E7C */ addiu  $at, $zero, -0x1
/* 0E80 */ bne    $s0, $at, .LE94
/* 0E84 */ lui    $at, 0x8000
/* 0E88 */ bne    $t8, $at, .LE94
/* 0E8C */ nop
/* 0E90 */ break  6
.LE94:
/* 0E94 */ jalr   $t9
/* 0E98 */ nop
/* 0E9C */ bnez   $v0, .LEDC
/* 0EA0 */ lw     $gp, 0x30($sp)
/* 0EA4 */ lw     $t3, GOT_D_8008C9C4($gp)
/* 0EA8 */ addiu  $t0, $zero, -0x1
/* 0EAC */ sw     $t0, 0x10($sp)
/* 0EB0 */ lw     $t3, 0x0($t3)
/* 0EB4 */ sw     $zero, 0x14($sp)
/* 0EB8 */ or     $a0, $s1, $zero
/* 0EBC */ lw     $t1, 0x0($t3)
/* 0EC0 */ addiu  $a1, $zero, 0x1AB
/* 0EC4 */ addiu  $a2, $sp, 0x44
/* 0EC8 */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 0ECC */ lui    $a3, 0x1
/* 0ED0 */ jalr   $t9
/* 0ED4 */ nop
/* 0ED8 */ lw     $gp, 0x30($sp)
.LEDC:
/* 0EDC */ lw     $t4, GOT_bss($gp)
/* 0EE0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EE4 */ or     $a0, $zero, $zero
/* 0EE8 */ lh     $t4, %lo(bss_2)($t4)
/* 0EEC */ div    $zero, $t4, $s0
/* 0EF0 */ mflo   $a1
/* 0EF4 */ bnez   $s0, .LF00
/* 0EF8 */ nop
/* 0EFC */ break  7
.LF00:
/* 0F00 */ addiu  $at, $zero, -0x1
/* 0F04 */ bne    $s0, $at, .LF18
/* 0F08 */ lui    $at, 0x8000
/* 0F0C */ bne    $t4, $at, .LF18
/* 0F10 */ nop
/* 0F14 */ break  6
.LF18:
/* 0F18 */ jalr   $t9
/* 0F1C */ nop
/* 0F20 */ bnez   $v0, .LF60
/* 0F24 */ lw     $gp, 0x30($sp)
/* 0F28 */ lw     $t2, GOT_D_8008C9C4($gp)
/* 0F2C */ addiu  $t5, $zero, -0x1
/* 0F30 */ sw     $t5, 0x10($sp)
/* 0F34 */ lw     $t2, 0x0($t2)
/* 0F38 */ sw     $zero, 0x14($sp)
/* 0F3C */ or     $a0, $s1, $zero
/* 0F40 */ lw     $t6, 0x0($t2)
/* 0F44 */ addiu  $a1, $zero, 0x1AB
/* 0F48 */ addiu  $a2, $sp, 0x44
/* 0F4C */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 0F50 */ lui    $a3, 0x1
/* 0F54 */ jalr   $t9
/* 0F58 */ nop
/* 0F5C */ lw     $gp, 0x30($sp)
.LF60:
/* 0F60 */ lw     $t7, GOT_bss($gp)
/* 0F64 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F68 */ or     $a0, $zero, $zero
/* 0F6C */ lh     $t7, %lo(bss_2)($t7)
/* 0F70 */ div    $zero, $t7, $s0
/* 0F74 */ mflo   $a1
/* 0F78 */ bnez   $s0, .LF84
/* 0F7C */ nop
/* 0F80 */ break  7
.LF84:
/* 0F84 */ addiu  $at, $zero, -0x1
/* 0F88 */ bne    $s0, $at, .LF9C
/* 0F8C */ lui    $at, 0x8000
/* 0F90 */ bne    $t7, $at, .LF9C
/* 0F94 */ nop
/* 0F98 */ break  6
.LF9C:
/* 0F9C */ jalr   $t9
/* 0FA0 */ nop
/* 0FA4 */ bnez   $v0, .LFE4
/* 0FA8 */ lw     $gp, 0x30($sp)
/* 0FAC */ lw     $t0, GOT_D_8008C9C4($gp)
/* 0FB0 */ addiu  $t8, $zero, -0x1
/* 0FB4 */ sw     $t8, 0x10($sp)
/* 0FB8 */ lw     $t0, 0x0($t0)
/* 0FBC */ sw     $zero, 0x14($sp)
/* 0FC0 */ or     $a0, $s1, $zero
/* 0FC4 */ lw     $t3, 0x0($t0)
/* 0FC8 */ addiu  $a1, $zero, 0x1AB
/* 0FCC */ addiu  $a2, $sp, 0x44
/* 0FD0 */ lw     $t9, 0x8($t3)  # D_8008C9C4[1]
/* 0FD4 */ lui    $a3, 0x1
/* 0FD8 */ jalr   $t9
/* 0FDC */ nop
/* 0FE0 */ lw     $gp, 0x30($sp)
.LFE4:
/* 0FE4 */ lw     $t1, GOT_bss($gp)
/* 0FE8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FEC */ or     $a0, $zero, $zero
/* 0FF0 */ lh     $t1, %lo(bss_2)($t1)
/* 0FF4 */ div    $zero, $t1, $s0
/* 0FF8 */ mflo   $a1
/* 0FFC */ bnez   $s0, .L1008
/* 1000 */ nop
/* 1004 */ break  7
.L1008:
/* 1008 */ addiu  $at, $zero, -0x1
/* 100C */ bne    $s0, $at, .L1020
/* 1010 */ lui    $at, 0x8000
/* 1014 */ bne    $t1, $at, .L1020
/* 1018 */ nop
/* 101C */ break  6
.L1020:
/* 1020 */ jalr   $t9
/* 1024 */ nop
/* 1028 */ bnez   $v0, .L1068
/* 102C */ lw     $gp, 0x30($sp)
/* 1030 */ lw     $t5, GOT_D_8008C9C4($gp)
/* 1034 */ addiu  $t4, $zero, -0x1
/* 1038 */ sw     $t4, 0x10($sp)
/* 103C */ lw     $t5, 0x0($t5)
/* 1040 */ sw     $zero, 0x14($sp)
/* 1044 */ or     $a0, $s1, $zero
/* 1048 */ lw     $t2, 0x0($t5)
/* 104C */ addiu  $a1, $zero, 0x1AB
/* 1050 */ addiu  $a2, $sp, 0x44
/* 1054 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 1058 */ lui    $a3, 0x1
/* 105C */ jalr   $t9
/* 1060 */ nop
/* 1064 */ lw     $gp, 0x30($sp)
.L1068:
/* 1068 */ lw     $t6, GOT_bss($gp)
/* 106C */ lw     $t9, GOT_func_800155C4($gp)
/* 1070 */ or     $a0, $zero, $zero
/* 1074 */ lh     $t6, %lo(bss_2)($t6)
/* 1078 */ div    $zero, $t6, $s0
/* 107C */ mflo   $a1
/* 1080 */ bnez   $s0, .L108C
/* 1084 */ nop
/* 1088 */ break  7
.L108C:
/* 108C */ addiu  $at, $zero, -0x1
/* 1090 */ bne    $s0, $at, .L10A4
/* 1094 */ lui    $at, 0x8000
/* 1098 */ bne    $t6, $at, .L10A4
/* 109C */ nop
/* 10A0 */ break  6
.L10A4:
/* 10A4 */ jalr   $t9
/* 10A8 */ nop
/* 10AC */ bnez   $v0, .L10EC
/* 10B0 */ lw     $gp, 0x30($sp)
/* 10B4 */ lw     $t8, GOT_D_8008C9C4($gp)
/* 10B8 */ addiu  $t7, $zero, -0x1
/* 10BC */ sw     $t7, 0x10($sp)
/* 10C0 */ lw     $t8, 0x0($t8)
/* 10C4 */ sw     $zero, 0x14($sp)
/* 10C8 */ or     $a0, $s1, $zero
/* 10CC */ lw     $t0, 0x0($t8)
/* 10D0 */ addiu  $a1, $zero, 0x1AB
/* 10D4 */ addiu  $a2, $sp, 0x44
/* 10D8 */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 10DC */ lui    $a3, 0x1
/* 10E0 */ jalr   $t9
/* 10E4 */ nop
/* 10E8 */ lw     $gp, 0x30($sp)
.L10EC:
/* 10EC */ lw     $v0, GOT_bss($gp)
/* 10F0 */ lh     $v0, %lo(bss_2)($v0)
/* 10F4 */ blezl  $v0, .L134C
/* 10F8 */ lb     $t6, 0xAD($s1)
/* 10FC */ lw     $t3, GOT_D_8008C950($gp)
/* 1100 */ lw     $at, GOT_bss($gp)
/* 1104 */ lw     $t4, GOT_bss($gp)
/* 1108 */ lbu    $t3, 0x0($t3)
/* 110C */ subu   $t1, $v0, $t3
/* 1110 */ sh     $t1, %lo(bss_2)($at)
/* 1114 */ lh     $t4, %lo(bss_2)($t4)
/* 1118 */ bgezl  $t4, .L134C
/* 111C */ lb     $t6, 0xAD($s1)
/* 1120 */ lw     $at, GOT_bss($gp)
/* 1124 */ b      .L1348
/* 1128 */ sh     $zero, %lo(bss_2)($at)
.L112C:
/* 112C */ lw     $at, GOT_ro($gp)
/* 1130 */ lw     $t2, GOT_D_8008C9C4($gp)
/* 1134 */ sw     $t5, 0x10($sp)
/* 1138 */ lwc1   $f18, %lo(ro_14)($at)
/* 113C */ lw     $t2, 0x0($t2)
/* 1140 */ sw     $zero, 0x14($sp)
/* 1144 */ swc1   $f18, 0x50($sp)
/* 1148 */ lw     $t6, 0x0($t2)
/* 114C */ or     $a0, $s1, $zero
/* 1150 */ addiu  $a1, $zero, 0x1B0
/* 1154 */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 1158 */ addiu  $a2, $sp, 0x44
/* 115C */ lui    $a3, 0x1
/* 1160 */ jalr   $t9
/* 1164 */ nop
/* 1168 */ lw     $gp, 0x30($sp)
/* 116C */ lw     $v1, GOT_bss($gp)
/* 1170 */ addiu  $v1, $v1, %lo(bss_0)
/* 1174 */ lh     $t7, 0x0($v1)
/* 1178 */ slti   $at, $t7, 0x33
/* 117C */ bnez   $at, .L1208
/* 1180 */ nop
/* 1184 */ lw     $t9, GOT_func_800155C4($gp)
/* 1188 */ or     $a0, $zero, $zero
/* 118C */ addiu  $a1, $zero, 0x1
/* 1190 */ jalr   $t9
/* 1194 */ nop
/* 1198 */ bnez   $v0, .L1208
/* 119C */ lw     $gp, 0x30($sp)
/* 11A0 */ lw     $t8, GOT_bss($gp)
/* 11A4 */ lw     $at, GOT_ro($gp)
/* 11A8 */ lw     $t1, GOT_D_8008C9C4($gp)
/* 11AC */ lh     $t8, %lo(bss_0)($t8)
/* 11B0 */ lwc1   $f10, %lo(ro_18)($at)
/* 11B4 */ lw     $at, GOT_ro($gp)
/* 11B8 */ addiu  $t0, $t8, -0x32
/* 11BC */ mtc1   $t0, $f4
/* 11C0 */ lwc1   $f16, %lo(ro_1C)($at)
/* 11C4 */ lw     $t1, 0x0($t1)
/* 11C8 */ cvt.s.w $f8, $f4
/* 11CC */ addiu  $t3, $zero, -0x1
/* 11D0 */ sw     $t3, 0x10($sp)
/* 11D4 */ sw     $zero, 0x14($sp)
/* 11D8 */ or     $a0, $s1, $zero
/* 11DC */ addiu  $a1, $zero, 0x1B0
/* 11E0 */ div.s  $f6, $f8, $f10
/* 11E4 */ addiu  $a2, $sp, 0x44
/* 11E8 */ lui    $a3, 0x1
/* 11EC */ add.s  $f18, $f6, $f16
/* 11F0 */ swc1   $f18, 0x50($sp)
/* 11F4 */ lw     $t4, 0x0($t1)
/* 11F8 */ lw     $t9, 0x8($t4)  # D_8008C9C4[1]
/* 11FC */ jalr   $t9
/* 1200 */ nop
/* 1204 */ lw     $gp, 0x30($sp)
.L1208:
/* 1208 */ lw     $v1, GOT_bss($gp)
/* 120C */ addiu  $v1, $v1, %lo(bss_0)
/* 1210 */ lh     $v0, 0x0($v1)
/* 1214 */ slti   $at, $v0, 0x2BC
/* 1218 */ beqz   $at, .L12B4
/* 121C */ addiu  $at, $zero, 0x3C
/* 1220 */ div    $zero, $v0, $at
/* 1224 */ mflo   $s0
/* 1228 */ sll    $t5, $s0, 16
/* 122C */ sra    $s0, $t5, 16
/* 1230 */ beqz   $s0, .L12B4
/* 1234 */ nop
.L1238:
/* 1238 */ lw     $v1, GOT_bss($gp)
/* 123C */ lui    $at, 0x4396
/* 1240 */ mtc1   $at, $f10
/* 1244 */ addiu  $v1, $v1, %lo(bss_0)
/* 1248 */ lh     $t8, 0x0($v1)
/* 124C */ lw     $t3, GOT_D_8008C9C4($gp)
/* 1250 */ addiu  $t0, $zero, -0x1
/* 1254 */ mtc1   $t8, $f4
/* 1258 */ lw     $t3, 0x0($t3)
/* 125C */ sw     $t0, 0x10($sp)
/* 1260 */ cvt.s.w $f8, $f4
/* 1264 */ sw     $zero, 0x14($sp)
/* 1268 */ addiu  $s0, $s0, -0x1
/* 126C */ sll    $t6, $s0, 16
/* 1270 */ sra    $s0, $t6, 16
/* 1274 */ or     $a0, $s1, $zero
/* 1278 */ div.s  $f6, $f8, $f10
/* 127C */ addiu  $a1, $zero, 0x1AF
/* 1280 */ addiu  $a2, $sp, 0x44
/* 1284 */ lui    $a3, 0x1
/* 1288 */ swc1   $f6, 0x50($sp)
/* 128C */ lw     $t1, 0x0($t3)
/* 1290 */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 1294 */ jalr   $t9
/* 1298 */ nop
/* 129C */ bnez   $s0, .L1238
/* 12A0 */ lw     $gp, 0x30($sp)
/* 12A4 */ lw     $v0, GOT_bss($gp)
/* 12A8 */ lw     $v1, GOT_bss($gp)
/* 12AC */ lh     $v0, %lo(bss_0)($v0)
/* 12B0 */ addiu  $v1, $v1, %lo(bss_0)
.L12B4:
/* 12B4 */ blez   $v0, .L1318
/* 12B8 */ nop
/* 12BC */ lw     $t4, GOT_D_8008C950($gp)
/* 12C0 */ or     $a0, $s1, $zero
/* 12C4 */ lbu    $t4, 0x0($t4)
/* 12C8 */ subu   $t5, $v0, $t4
/* 12CC */ sh     $t5, 0x0($v1)
/* 12D0 */ lh     $t2, 0x0($v1)
/* 12D4 */ bgtz   $t2, .L1318
/* 12D8 */ nop
/* 12DC */ sh     $zero, 0x0($v1)
/* 12E0 */ lw     $t9, GOT_func_80000860($gp)
/* 12E4 */ or     $a1, $s1, $zero
/* 12E8 */ addiu  $a2, $zero, 0x30
/* 12EC */ jalr   $t9
/* 12F0 */ or     $a3, $zero, $zero
/* 12F4 */ lw     $gp, 0x30($sp)
/* 12F8 */ or     $a0, $s1, $zero
/* 12FC */ or     $a1, $s1, $zero
/* 1300 */ lw     $t9, GOT_func_80000860($gp)
/* 1304 */ addiu  $a2, $zero, 0x34
/* 1308 */ or     $a3, $zero, $zero
/* 130C */ jalr   $t9
/* 1310 */ nop
/* 1314 */ lw     $gp, 0x30($sp)
.L1318:
/* 1318 */ lw     $t9, GOT_func_800155C4($gp)
/* 131C */ or     $a0, $zero, $zero
/* 1320 */ addiu  $a1, $zero, 0x8
/* 1324 */ jalr   $t9
/* 1328 */ nop
/* 132C */ bnez   $v0, .L1348
/* 1330 */ lw     $gp, 0x30($sp)
/* 1334 */ lw     $t9, GOT_func_80003B70($gp)
/* 1338 */ lw     $at, GOT_ro($gp)
/* 133C */ jalr   $t9
/* 1340 */ lwc1   $f12, %lo(ro_20)($at)
/* 1344 */ lw     $gp, 0x30($sp)
.L1348:
/* 1348 */ lb     $t6, 0xAD($s1)
.L134C:
/* 134C */ addiu  $at, $zero, 0x1
/* 1350 */ bnel   $t6, $at, .L14C0
/* 1354 */ lb     $t2, 0xAD($s1)
/* 1358 */ lw     $t7, GOT_bss($gp)
/* 135C */ lh     $t7, %lo(bss_2)($t7)
/* 1360 */ bnel   $t7, $zero, .L14C0
/* 1364 */ lb     $t2, 0xAD($s1)
/* 1368 */ lw     $s0, GOT_bss($gp)
/* 136C */ addiu  $at, $zero, 0x3C
/* 1370 */ lw     $t9, GOT_func_800155C4($gp)
/* 1374 */ addiu  $s0, $s0, %lo(bss_4)
/* 1378 */ lh     $a1, 0x0($s0)
/* 137C */ or     $a0, $zero, $zero
/* 1380 */ div    $zero, $a1, $at
/* 1384 */ mflo   $a1
/* 1388 */ jalr   $t9
/* 138C */ nop
/* 1390 */ bnez   $v0, .L13D0
/* 1394 */ lw     $gp, 0x30($sp)
/* 1398 */ lw     $t3, GOT_D_8008C9C4($gp)
/* 139C */ addiu  $t0, $zero, -0x1
/* 13A0 */ sw     $t0, 0x10($sp)
/* 13A4 */ lw     $t3, 0x0($t3)
/* 13A8 */ sw     $zero, 0x14($sp)
/* 13AC */ or     $a0, $s1, $zero
/* 13B0 */ lw     $t1, 0x0($t3)
/* 13B4 */ addiu  $a1, $zero, 0x1AC
/* 13B8 */ or     $a2, $zero, $zero
/* 13BC */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 13C0 */ lui    $a3, 0x1
/* 13C4 */ jalr   $t9
/* 13C8 */ nop
/* 13CC */ lw     $gp, 0x30($sp)
.L13D0:
/* 13D0 */ lh     $a1, 0x0($s0)
/* 13D4 */ addiu  $at, $zero, 0x3C
/* 13D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 13DC */ div    $zero, $a1, $at
/* 13E0 */ mflo   $a1
/* 13E4 */ or     $a0, $zero, $zero
/* 13E8 */ jalr   $t9
/* 13EC */ nop
/* 13F0 */ bnez   $v0, .L1430
/* 13F4 */ lw     $gp, 0x30($sp)
/* 13F8 */ lw     $t2, GOT_D_8008C9C4($gp)
/* 13FC */ addiu  $t5, $zero, -0x1
/* 1400 */ sw     $t5, 0x10($sp)
/* 1404 */ lw     $t2, 0x0($t2)
/* 1408 */ sw     $zero, 0x14($sp)
/* 140C */ or     $a0, $s1, $zero
/* 1410 */ lw     $t6, 0x0($t2)
/* 1414 */ addiu  $a1, $zero, 0x1AC
/* 1418 */ or     $a2, $zero, $zero
/* 141C */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 1420 */ lui    $a3, 0x1
/* 1424 */ jalr   $t9
/* 1428 */ nop
/* 142C */ lw     $gp, 0x30($sp)
.L1430:
/* 1430 */ lh     $a1, 0x0($s0)
/* 1434 */ addiu  $at, $zero, 0x3C
/* 1438 */ lw     $t9, GOT_func_800155C4($gp)
/* 143C */ div    $zero, $a1, $at
/* 1440 */ mflo   $a1
/* 1444 */ or     $a0, $zero, $zero
/* 1448 */ jalr   $t9
/* 144C */ nop
/* 1450 */ bnez   $v0, .L1490
/* 1454 */ lw     $gp, 0x30($sp)
/* 1458 */ lw     $t0, GOT_D_8008C9C4($gp)
/* 145C */ addiu  $t8, $zero, -0x1
/* 1460 */ sw     $t8, 0x10($sp)
/* 1464 */ lw     $t0, 0x0($t0)
/* 1468 */ sw     $zero, 0x14($sp)
/* 146C */ or     $a0, $s1, $zero
/* 1470 */ lw     $t3, 0x0($t0)
/* 1474 */ addiu  $a1, $zero, 0x1AC
/* 1478 */ or     $a2, $zero, $zero
/* 147C */ lw     $t9, 0x8($t3)  # D_8008C9C4[1]
/* 1480 */ lui    $a3, 0x1
/* 1484 */ jalr   $t9
/* 1488 */ nop
/* 148C */ lw     $gp, 0x30($sp)
.L1490:
/* 1490 */ lh     $v0, 0x0($s0)
/* 1494 */ blezl  $v0, .L14C0
/* 1498 */ lb     $t2, 0xAD($s1)
/* 149C */ lw     $t1, GOT_D_8008C950($gp)
/* 14A0 */ lbu    $t1, 0x0($t1)
/* 14A4 */ subu   $t4, $v0, $t1
/* 14A8 */ sh     $t4, 0x0($s0)
/* 14AC */ lh     $t5, 0x0($s0)
/* 14B0 */ bgezl  $t5, .L14C0
/* 14B4 */ lb     $t2, 0xAD($s1)
/* 14B8 */ sh     $zero, 0x0($s0)
/* 14BC */ lb     $t2, 0xAD($s1)
.L14C0:
/* 14C0 */ lw     $s0, GOT_bss($gp)
/* 14C4 */ addiu  $at, $zero, 0x2
/* 14C8 */ bne    $t2, $at, .L15F0
/* 14CC */ addiu  $s0, $s0, %lo(bss_4)
/* 14D0 */ lw     $t6, GOT_bss($gp)
/* 14D4 */ lh     $t6, %lo(bss_2)($t6)
/* 14D8 */ bgtzl  $t6, .L15F4
/* 14DC */ lw     $ra, 0x34($sp)
/* 14E0 */ lh     $t7, 0x0($s0)
/* 14E4 */ bgtzl  $t7, .L15F4
/* 14E8 */ lw     $ra, 0x34($sp)
/* 14EC */ lw     $a1, GOT_bss($gp)
/* 14F0 */ addiu  $at, $zero, 0x3C
/* 14F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 14F8 */ lh     $a1, %lo(bss_6)($a1)
/* 14FC */ or     $a0, $zero, $zero
/* 1500 */ div    $zero, $a1, $at
/* 1504 */ mflo   $a1
/* 1508 */ jalr   $t9
/* 150C */ nop
/* 1510 */ bnez   $v0, .L1550
/* 1514 */ lw     $gp, 0x30($sp)
/* 1518 */ lw     $t3, GOT_D_8008C9C4($gp)
/* 151C */ addiu  $t0, $zero, -0x1
/* 1520 */ sw     $t0, 0x10($sp)
/* 1524 */ lw     $t3, 0x0($t3)
/* 1528 */ sw     $zero, 0x14($sp)
/* 152C */ or     $a0, $s1, $zero
/* 1530 */ lw     $t9, 0x0($t3)
/* 1534 */ addiu  $a1, $zero, 0x1AD
/* 1538 */ or     $a2, $zero, $zero
/* 153C */ lw     $t9, 0x8($t9)  # D_8008C9C4[1]
/* 1540 */ lui    $a3, 0x1
/* 1544 */ jalr   $t9
/* 1548 */ nop
/* 154C */ lw     $gp, 0x30($sp)
.L1550:
/* 1550 */ lw     $a1, GOT_bss($gp)
/* 1554 */ addiu  $at, $zero, 0x3C
/* 1558 */ lw     $t9, GOT_func_800155C4($gp)
/* 155C */ lh     $a1, %lo(bss_6)($a1)
/* 1560 */ or     $a0, $zero, $zero
/* 1564 */ div    $zero, $a1, $at
/* 1568 */ mflo   $a1
/* 156C */ jalr   $t9
/* 1570 */ nop
/* 1574 */ bnez   $v0, .L15B4
/* 1578 */ lw     $gp, 0x30($sp)
/* 157C */ lw     $t5, GOT_D_8008C9C4($gp)
/* 1580 */ addiu  $t4, $zero, -0x1
/* 1584 */ sw     $t4, 0x10($sp)
/* 1588 */ lw     $t5, 0x0($t5)
/* 158C */ sw     $zero, 0x14($sp)
/* 1590 */ or     $a0, $s1, $zero
/* 1594 */ lw     $t2, 0x0($t5)
/* 1598 */ addiu  $a1, $zero, 0x1AD
/* 159C */ or     $a2, $zero, $zero
/* 15A0 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 15A4 */ lui    $a3, 0x1
/* 15A8 */ jalr   $t9
/* 15AC */ nop
/* 15B0 */ lw     $gp, 0x30($sp)
.L15B4:
/* 15B4 */ lw     $v0, GOT_bss($gp)
/* 15B8 */ lh     $v0, %lo(bss_6)($v0)
/* 15BC */ blezl  $v0, .L15F4
/* 15C0 */ lw     $ra, 0x34($sp)
/* 15C4 */ lw     $t6, GOT_D_8008C950($gp)
/* 15C8 */ lw     $at, GOT_bss($gp)
/* 15CC */ lw     $t8, GOT_bss($gp)
/* 15D0 */ lbu    $t6, 0x0($t6)
/* 15D4 */ subu   $t7, $v0, $t6
/* 15D8 */ sh     $t7, %lo(bss_6)($at)
/* 15DC */ lh     $t8, %lo(bss_6)($t8)
/* 15E0 */ bgtzl  $t8, .L15F4
/* 15E4 */ lw     $ra, 0x34($sp)
/* 15E8 */ lw     $at, GOT_bss($gp)
/* 15EC */ sh     $zero, %lo(bss_6)($at)
.L15F0:
/* 15F0 */ lw     $ra, 0x34($sp)
.L15F4:
/* 15F4 */ lw     $s0, 0x28($sp)
/* 15F8 */ lw     $s1, 0x2C($sp)
/* 15FC */ jr     $ra
/* 1600 */ addiu  $sp, $sp, 0x70

# export 2
glabel WMinroom_update
/* 1604 */ sw     $a0, 0x0($sp)
/* 1608 */ jr     $ra
/* 160C */ nop

# export 3
glabel WMinroom_print
/* 1610 */ lui    $gp, 0x0
/* 1614 */ ori    $gp, $gp, 0x0
/* 1618 */ nop
/* 161C */ addiu  $sp, $sp, -0x28
/* 1620 */ sw     $ra, 0x24($sp)
/* 1624 */ sw     $gp, 0x20($sp)
/* 1628 */ sw     $a0, 0x28($sp)
/* 162C */ sw     $a1, 0x2C($sp)
/* 1630 */ sw     $a2, 0x30($sp)
/* 1634 */ sw     $a3, 0x34($sp)
/* 1638 */ lb     $t7, 0x3F($sp)
/* 163C */ lw     $t6, 0x28($sp)
/* 1640 */ beqz   $t7, .L16B4
/* 1644 */ lw     $v0, 0xB8($t6)
/* 1648 */ lbu    $t8, 0x11($v0)
/* 164C */ beql   $t8, $zero, .L16B8
/* 1650 */ lw     $ra, 0x24($sp)
/* 1654 */ lw     $t9, GOT_func_800412E4($gp)
/* 1658 */ lw     $a0, 0x2C($sp)
/* 165C */ lui    $a1, 0x1
/* 1660 */ jalr   $t9
/* 1664 */ nop
/* 1668 */ lw     $t9, 0x38($sp)
/* 166C */ lw     $gp, 0x20($sp)
/* 1670 */ lui    $at, 0x3F80
/* 1674 */ sw     $t9, 0x10($sp)
/* 1678 */ lw     $t9, GOT_func_80035000($gp)
/* 167C */ mtc1   $at, $f4
/* 1680 */ lw     $a0, 0x28($sp)
/* 1684 */ lw     $a1, 0x2C($sp)
/* 1688 */ lw     $a2, 0x30($sp)
/* 168C */ lw     $a3, 0x34($sp)
/* 1690 */ jalr   $t9
/* 1694 */ swc1   $f4, 0x14($sp)
/* 1698 */ lw     $gp, 0x20($sp)
/* 169C */ lw     $a0, 0x2C($sp)
/* 16A0 */ lui    $a1, 0x1
/* 16A4 */ lw     $t9, GOT_func_800412A4($gp)
/* 16A8 */ jalr   $t9
/* 16AC */ nop
/* 16B0 */ lw     $gp, 0x20($sp)
.L16B4:
/* 16B4 */ lw     $ra, 0x24($sp)
.L16B8:
/* 16B8 */ addiu  $sp, $sp, 0x28
/* 16BC */ jr     $ra
/* 16C0 */ nop

# export 4
glabel WMinroom_free
/* 16C4 */ lui    $gp, 0x0
/* 16C8 */ ori    $gp, $gp, 0x0
/* 16CC */ nop
/* 16D0 */ addiu  $sp, $sp, -0x28
/* 16D4 */ sw     $ra, 0x1C($sp)
/* 16D8 */ sw     $gp, 0x18($sp)
/* 16DC */ sw     $a1, 0x2C($sp)
/* 16E0 */ lw     $a1, GOT_data($gp)
/* 16E4 */ lw     $v0, 0xB8($a0)
/* 16E8 */ lw     $a1, %lo(data_0)($a1)
/* 16EC */ beql   $a1, $zero, .L1738
/* 16F0 */ lw     $a0, 0x8($v0)
/* 16F4 */ lh     $t6, 0x46($a0)
/* 16F8 */ addiu  $at, $zero, 0x2BD
/* 16FC */ bnel   $t6, $at, .L1738
/* 1700 */ lw     $a0, 0x8($v0)
/* 1704 */ lb     $t7, 0xAD($a0)
/* 1708 */ bnel   $t7, $zero, .L1738
/* 170C */ lw     $a0, 0x8($v0)
/* 1710 */ lw     $t9, GOT_dllFree($gp)
/* 1714 */ or     $a0, $a1, $zero
/* 1718 */ sw     $v0, 0x24($sp)
/* 171C */ jalr   $t9
/* 1720 */ nop
/* 1724 */ lw     $gp, 0x18($sp)
/* 1728 */ lw     $v0, 0x24($sp)
/* 172C */ lw     $at, GOT_data($gp)
/* 1730 */ sw     $zero, %lo(data_0)($at)
/* 1734 */ lw     $a0, 0x8($v0)
.L1738:
/* 1738 */ beql   $a0, $zero, .L175C
/* 173C */ lw     $a0, 0xC($v0)
/* 1740 */ lw     $t9, GOT_mmFree($gp)
/* 1744 */ sw     $v0, 0x24($sp)
/* 1748 */ jalr   $t9
/* 174C */ nop
/* 1750 */ lw     $gp, 0x18($sp)
/* 1754 */ lw     $v0, 0x24($sp)
/* 1758 */ lw     $a0, 0xC($v0)
.L175C:
/* 175C */ sw     $zero, 0x8($v0)
/* 1760 */ beql   $a0, $zero, .L1784
/* 1764 */ sw     $zero, 0xC($v0)
/* 1768 */ lw     $t9, GOT_dllFree($gp)
/* 176C */ sw     $v0, 0x24($sp)
/* 1770 */ jalr   $t9
/* 1774 */ nop
/* 1778 */ lw     $gp, 0x18($sp)
/* 177C */ lw     $v0, 0x24($sp)
/* 1780 */ sw     $zero, 0xC($v0)
.L1784:
/* 1784 */ lw     $ra, 0x1C($sp)
/* 1788 */ addiu  $sp, $sp, 0x28
/* 178C */ jr     $ra
/* 1790 */ nop

# export 5
glabel WMinroom_getModelFlags
/* 1794 */ sw     $a0, 0x0($sp)
/* 1798 */ or     $v0, $zero, $zero
/* 179C */ jr     $ra
/* 17A0 */ nop

# export 6
glabel WMinroom_getStateSize
/* 17A4 */ sw     $a0, 0x0($sp)
/* 17A8 */ sw     $a1, 0x4($sp)
/* 17AC */ addiu  $v0, $zero, 0x14
/* 17B0 */ jr     $ra
/* 17B4 */ nop

glabel WMinroom_func_17B8
/* 17B8 */ lui    $gp, 0x0
/* 17BC */ ori    $gp, $gp, 0x0
/* 17C0 */ nop
/* 17C4 */ addiu  $sp, $sp, -0x90
/* 17C8 */ mtc1   $zero, $f0
/* 17CC */ sw     $ra, 0x24($sp)
/* 17D0 */ sw     $gp, 0x20($sp)
/* 17D4 */ lw     $t7, GOT_data($gp)
/* 17D8 */ addiu  $t6, $sp, 0x84
/* 17DC */ lw     $t2, GOT_data($gp)
/* 17E0 */ addiu  $t7, $t7, %lo(data_4)
/* 17E4 */ lw     $at, 0x0($t7)
/* 17E8 */ lw     $t0, 0x4($t7)
/* 17EC */ addiu  $t2, $t2, %lo(data_10)
/* 17F0 */ sw     $at, 0x0($t6)
/* 17F4 */ lw     $at, 0x8($t7)
/* 17F8 */ sw     $t0, 0x4($t6)
/* 17FC */ addiu  $t1, $sp, 0x78
/* 1800 */ sw     $at, 0x8($t6)
/* 1804 */ lw     $at, 0x0($t2)
/* 1808 */ lw     $t5, 0x4($t2)
/* 180C */ sw     $at, 0x0($t1)
/* 1810 */ lw     $at, 0x8($t2)
/* 1814 */ sw     $t5, 0x4($t1)
/* 1818 */ sw     $at, 0x8($t1)
/* 181C */ lh     $t9, 0x0($a0)
/* 1820 */ lui    $at, 0x3F80
/* 1824 */ mtc1   $at, $f4
/* 1828 */ addiu  $t8, $t9, 0x190
/* 182C */ sh     $t8, 0x0($a0)
/* 1830 */ lw     $t9, GOT_func_80003800($gp)
/* 1834 */ swc1   $f0, 0x4C($sp)
/* 1838 */ swc1   $f0, 0x48($sp)
/* 183C */ swc1   $f0, 0x44($sp)
/* 1840 */ sh     $zero, 0x3A($sp)
/* 1844 */ sh     $zero, 0x3C($sp)
/* 1848 */ swc1   $f4, 0x40($sp)
/* 184C */ lh     $t6, 0x0($a0)
/* 1850 */ sw     $a0, 0x90($sp)
/* 1854 */ jalr   $t9
/* 1858 */ sh     $t6, 0x38($sp)
/* 185C */ beqz   $v0, .L1F04
/* 1860 */ lw     $gp, 0x20($sp)
/* 1864 */ lh     $t7, 0x0($v0)
/* 1868 */ lw     $t9, GOT_func_80015DAC($gp)
/* 186C */ ori    $t0, $zero, 0x8000
/* 1870 */ subu   $t4, $t0, $t7
/* 1874 */ sh     $t4, 0x38($sp)
/* 1878 */ sw     $v0, 0x34($sp)
/* 187C */ addiu  $a0, $sp, 0x38
/* 1880 */ jalr   $t9
/* 1884 */ addiu  $a1, $sp, 0x78
/* 1888 */ lw     $v0, 0x90($sp)
/* 188C */ lw     $v1, 0x34($sp)
/* 1890 */ lw     $gp, 0x20($sp)
/* 1894 */ lwc1   $f6, 0xC($v0)
/* 1898 */ lwc1   $f8, 0xC($v1)
/* 189C */ lw     $t9, GOT_sqrtf($gp)
/* 18A0 */ sub.s  $f10, $f6, $f8
/* 18A4 */ swc1   $f10, 0x6C($sp)
/* 18A8 */ lwc1   $f4, 0x10($v0)
/* 18AC */ lwc1   $f6, 0x10($v1)
/* 18B0 */ sub.s  $f8, $f4, $f6
/* 18B4 */ swc1   $f8, 0x70($sp)
/* 18B8 */ lwc1   $f10, 0x14($v0)
/* 18BC */ lwc1   $f4, 0x14($v1)
/* 18C0 */ lwc1   $f8, 0x6C($sp)
/* 18C4 */ sub.s  $f6, $f10, $f4
/* 18C8 */ mul.s  $f10, $f8, $f8
/* 18CC */ lwc1   $f4, 0x70($sp)
/* 18D0 */ swc1   $f6, 0x74($sp)
/* 18D4 */ mul.s  $f6, $f4, $f4
/* 18D8 */ lwc1   $f4, 0x74($sp)
/* 18DC */ add.s  $f8, $f10, $f6
/* 18E0 */ mul.s  $f10, $f4, $f4
/* 18E4 */ jalr   $t9
/* 18E8 */ add.s  $f12, $f10, $f8
/* 18EC */ mtc1   $zero, $f6
/* 18F0 */ lw     $gp, 0x20($sp)
/* 18F4 */ lw     $v1, 0x34($sp)
/* 18F8 */ c.eq.s $f0, $f6
/* 18FC */ lwc1   $f18, 0x70($sp)
/* 1900 */ lwc1   $f4, 0x6C($sp)
/* 1904 */ bc1tl  .L192C
/* 1908 */ lwc1   $f14, 0x78($sp)
/* 190C */ lwc1   $f8, 0x74($sp)
/* 1910 */ div.s  $f10, $f4, $f0
/* 1914 */ div.s  $f18, $f18, $f0
/* 1918 */ swc1   $f10, 0x6C($sp)
/* 191C */ div.s  $f6, $f8, $f0
/* 1920 */ swc1   $f18, 0x70($sp)
/* 1924 */ swc1   $f6, 0x74($sp)
/* 1928 */ lwc1   $f14, 0x78($sp)
.L192C:
/* 192C */ lwc1   $f4, 0x6C($sp)
/* 1930 */ lwc1   $f16, 0x7C($sp)
/* 1934 */ lwc1   $f18, 0x70($sp)
/* 1938 */ mul.s  $f10, $f4, $f14
/* 193C */ lwc1   $f0, 0x80($sp)
/* 1940 */ mul.s  $f8, $f18, $f16
/* 1944 */ add.s  $f6, $f10, $f8
/* 1948 */ lwc1   $f10, 0x74($sp)
/* 194C */ mul.s  $f8, $f0, $f10
/* 1950 */ add.s  $f8, $f8, $f6
/* 1954 */ mul.s  $f6, $f10, $f10
/* 1958 */ swc1   $f8, 0x64($sp)
/* 195C */ mul.s  $f8, $f4, $f4
/* 1960 */ nop
/* 1964 */ mul.s  $f10, $f18, $f18
/* 1968 */ add.s  $f4, $f8, $f10
/* 196C */ mul.s  $f8, $f14, $f14
/* 1970 */ nop
/* 1974 */ mul.s  $f10, $f16, $f16
/* 1978 */ add.s  $f12, $f6, $f4
/* 197C */ mul.s  $f4, $f0, $f0
/* 1980 */ add.s  $f6, $f8, $f10
/* 1984 */ mtc1   $zero, $f8
/* 1988 */ add.s  $f2, $f4, $f6
/* 198C */ mul.s  $f12, $f12, $f2
/* 1990 */ c.eq.s $f12, $f8
/* 1994 */ nop
/* 1998 */ bc1t   .L19BC
/* 199C */ nop
/* 19A0 */ lw     $t9, GOT_sqrtf($gp)
/* 19A4 */ sw     $v1, 0x34($sp)
/* 19A8 */ jalr   $t9
/* 19AC */ nop
/* 19B0 */ lw     $gp, 0x20($sp)
/* 19B4 */ lw     $v1, 0x34($sp)
/* 19B8 */ mov.s  $f2, $f0
.L19BC:
/* 19BC */ mtc1   $zero, $f10
/* 19C0 */ lwc1   $f4, 0x64($sp)
/* 19C4 */ c.eq.s $f2, $f10
/* 19C8 */ mtc1   $zero, $f10
/* 19CC */ bc1tl  .L19E4
/* 19D0 */ mtc1   $zero, $f8
/* 19D4 */ div.s  $f6, $f4, $f2
/* 19D8 */ b      .L19EC
/* 19DC */ swc1   $f6, 0x54($sp)
/* 19E0 */ mtc1   $zero, $f8
.L19E4:
/* 19E4 */ nop
/* 19E8 */ swc1   $f8, 0x54($sp)
.L19EC:
/* 19EC */ lwc1   $f4, 0x54($sp)
/* 19F0 */ lw     $v0, 0x90($sp)
/* 19F4 */ c.lt.s $f10, $f4
/* 19F8 */ nop
/* 19FC */ bc1f   .L1EAC
/* 1A00 */ nop
/* 1A04 */ lwc1   $f6, 0xC($v0)
/* 1A08 */ lwc1   $f8, 0xC($v1)
/* 1A0C */ mtc1   $zero, $f4
/* 1A10 */ lw     $t9, GOT_sqrtf($gp)
/* 1A14 */ sub.s  $f10, $f6, $f8
/* 1A18 */ swc1   $f4, 0x70($sp)
/* 1A1C */ swc1   $f10, 0x6C($sp)
/* 1A20 */ lwc1   $f8, 0x14($v1)
/* 1A24 */ lwc1   $f6, 0x14($v0)
/* 1A28 */ sub.s  $f10, $f6, $f8
/* 1A2C */ lwc1   $f6, 0x6C($sp)
/* 1A30 */ mul.s  $f8, $f6, $f6
/* 1A34 */ swc1   $f10, 0x74($sp)
/* 1A38 */ mul.s  $f10, $f4, $f4
/* 1A3C */ lwc1   $f4, 0x74($sp)
/* 1A40 */ add.s  $f6, $f8, $f10
/* 1A44 */ mul.s  $f8, $f4, $f4
/* 1A48 */ jalr   $t9
/* 1A4C */ add.s  $f12, $f8, $f6
/* 1A50 */ mtc1   $zero, $f10
/* 1A54 */ lw     $gp, 0x20($sp)
/* 1A58 */ swc1   $f0, 0x68($sp)
/* 1A5C */ c.eq.s $f0, $f10
/* 1A60 */ lwc1   $f18, 0x70($sp)
/* 1A64 */ lwc1   $f4, 0x6C($sp)
/* 1A68 */ bc1tl  .L1A90
/* 1A6C */ lwc1   $f14, 0x84($sp)
/* 1A70 */ lwc1   $f6, 0x74($sp)
/* 1A74 */ div.s  $f8, $f4, $f0
/* 1A78 */ div.s  $f18, $f18, $f0
/* 1A7C */ swc1   $f8, 0x6C($sp)
/* 1A80 */ div.s  $f10, $f6, $f0
/* 1A84 */ swc1   $f18, 0x70($sp)
/* 1A88 */ swc1   $f10, 0x74($sp)
/* 1A8C */ lwc1   $f14, 0x84($sp)
.L1A90:
/* 1A90 */ lwc1   $f16, 0x88($sp)
/* 1A94 */ lwc1   $f0, 0x8C($sp)
/* 1A98 */ mul.s  $f4, $f14, $f14
/* 1A9C */ lwc1   $f18, 0x70($sp)
/* 1AA0 */ mul.s  $f8, $f16, $f16
/* 1AA4 */ add.s  $f6, $f4, $f8
/* 1AA8 */ mul.s  $f10, $f0, $f0
/* 1AAC */ lwc1   $f4, 0x74($sp)
/* 1AB0 */ mul.s  $f8, $f4, $f4
/* 1AB4 */ add.s  $f12, $f10, $f6
/* 1AB8 */ lwc1   $f10, 0x6C($sp)
/* 1ABC */ mul.s  $f6, $f10, $f10
/* 1AC0 */ nop
/* 1AC4 */ mul.s  $f4, $f18, $f18
/* 1AC8 */ add.s  $f10, $f6, $f4
/* 1ACC */ mtc1   $zero, $f6
/* 1AD0 */ add.s  $f2, $f8, $f10
/* 1AD4 */ mul.s  $f12, $f12, $f2
/* 1AD8 */ c.eq.s $f12, $f6
/* 1ADC */ nop
/* 1AE0 */ bc1t   .L1AF8
/* 1AE4 */ nop
/* 1AE8 */ lw     $t9, GOT_sqrtf($gp)
/* 1AEC */ jalr   $t9
/* 1AF0 */ nop
/* 1AF4 */ lw     $gp, 0x20($sp)
.L1AF8:
/* 1AF8 */ lui    $at, 0x3F00
/* 1AFC */ mtc1   $at, $f2
/* 1B00 */ lwc1   $f12, 0x54($sp)
/* 1B04 */ lui    $at, 0x41A0
/* 1B08 */ lwc1   $f4, 0x6C($sp)
/* 1B0C */ c.lt.s $f2, $f12
/* 1B10 */ nop
/* 1B14 */ bc1f   .L1DDC
/* 1B18 */ nop
/* 1B1C */ mtc1   $at, $f0
/* 1B20 */ mtc1   $zero, $f10
/* 1B24 */ lwc1   $f6, 0x74($sp)
/* 1B28 */ mul.s  $f8, $f4, $f0
/* 1B2C */ lw     $at, GOT_ro($gp)
/* 1B30 */ swc1   $f10, 0x48($sp)
/* 1B34 */ mul.s  $f4, $f6, $f0
/* 1B38 */ lwc1   $f10, %lo(ro_24)($at)
/* 1B3C */ lw     $t9, GOT_func_80016110($gp)
/* 1B40 */ swc1   $f8, 0x44($sp)
/* 1B44 */ sub.s  $f8, $f12, $f2
/* 1B48 */ swc1   $f4, 0x4C($sp)
/* 1B4C */ mul.s  $f6, $f8, $f10
/* 1B50 */ trunc.w.s $f4, $f6
/* 1B54 */ mfc1   $a0, $f4
/* 1B58 */ nop
/* 1B5C */ sll    $t1, $a0, 16
/* 1B60 */ jalr   $t9
/* 1B64 */ sra    $a0, $t1, 16
/* 1B68 */ lw     $gp, 0x20($sp)
/* 1B6C */ lw     $at, GOT_data($gp)
/* 1B70 */ lwc1   $f12, %lo(data_1C)($at)
/* 1B74 */ lw     $at, GOT_ro($gp)
/* 1B78 */ sub.s  $f2, $f0, $f12
/* 1B7C */ lwc1   $f8, %lo(ro_28)($at)
/* 1B80 */ c.lt.s $f8, $f2
/* 1B84 */ nop
/* 1B88 */ bc1t   .L1BA8
/* 1B8C */ nop
/* 1B90 */ lw     $at, GOT_ro($gp)
/* 1B94 */ lwc1   $f10, %lo(ro_2C)($at)
/* 1B98 */ c.lt.s $f2, $f10
/* 1B9C */ nop
/* 1BA0 */ bc1f   .L1BB8
/* 1BA4 */ nop
.L1BA8:
/* 1BA8 */ lw     $at, GOT_D_8008C958($gp)
/* 1BAC */ lwc1   $f6, 0x0($at)
/* 1BB0 */ div.s  $f4, $f2, $f6
/* 1BB4 */ add.s  $f12, $f12, $f4
.L1BB8:
/* 1BB8 */ lw     $at, GOT_ro($gp)
/* 1BBC */ swc1   $f12, 0x40($sp)
/* 1BC0 */ lwc1   $f2, %lo(ro_30)($at)
/* 1BC4 */ c.lt.s $f2, $f12
/* 1BC8 */ nop
/* 1BCC */ bc1f   .L1C34
/* 1BD0 */ nop
/* 1BD4 */ lw     $at, GOT_data($gp)
/* 1BD8 */ lwc1   $f0, %lo(data_20)($at)
/* 1BDC */ lui    $at, 0x4080
/* 1BE0 */ mtc1   $at, $f8
/* 1BE4 */ lui    $at, 0x42C8
/* 1BE8 */ c.lt.s $f0, $f8
/* 1BEC */ nop
/* 1BF0 */ bc1fl  .L1C10
/* 1BF4 */ sub.s  $f14, $f12, $f0
/* 1BF8 */ sub.s  $f10, $f12, $f2
/* 1BFC */ mtc1   $at, $f6
/* 1C00 */ nop
/* 1C04 */ div.s  $f4, $f10, $f6
/* 1C08 */ add.s  $f0, $f0, $f4
/* 1C0C */ sub.s  $f14, $f12, $f0
.L1C10:
/* 1C10 */ lw     $at, GOT_data($gp)
/* 1C14 */ c.lt.s $f14, $f2
/* 1C18 */ swc1   $f0, %lo(data_20)($at)
/* 1C1C */ lw     $at, GOT_data($gp)
/* 1C20 */ swc1   $f14, 0x40($sp)
/* 1C24 */ bc1f   .L1C60
/* 1C28 */ swc1   $f12, %lo(data_1C)($at)
/* 1C2C */ b      .L1C60
/* 1C30 */ swc1   $f2, 0x40($sp)
.L1C34:
/* 1C34 */ lw     $at, GOT_data($gp)
/* 1C38 */ sub.s  $f8, $f12, $f2
/* 1C3C */ lwc1   $f0, %lo(data_20)($at)
/* 1C40 */ lui    $at, 0x41A0
/* 1C44 */ mtc1   $at, $f10
/* 1C48 */ lw     $at, GOT_data($gp)
/* 1C4C */ div.s  $f6, $f8, $f10
/* 1C50 */ sub.s  $f0, $f0, $f6
/* 1C54 */ swc1   $f0, %lo(data_20)($at)
/* 1C58 */ lw     $at, GOT_data($gp)
/* 1C5C */ swc1   $f12, %lo(data_1C)($at)
.L1C60:
/* 1C60 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C64 */ or     $a0, $zero, $zero
/* 1C68 */ addiu  $a1, $zero, 0x1E
/* 1C6C */ jalr   $t9
/* 1C70 */ nop
/* 1C74 */ lw     $gp, 0x20($sp)
/* 1C78 */ mtc1   $v0, $f8
/* 1C7C */ lwc1   $f14, 0x40($sp)
/* 1C80 */ lw     $at, GOT_data($gp)
/* 1C84 */ cvt.s.w $f10, $f8
/* 1C88 */ addiu  $a0, $zero, 0xFF
/* 1C8C */ lwc1   $f12, %lo(data_1C)($at)
/* 1C90 */ lw     $at, GOT_ro($gp)
/* 1C94 */ addiu  $a1, $zero, 0xFF
/* 1C98 */ lwc1   $f4, %lo(ro_34)($at)
/* 1C9C */ lw     $at, GOT_ro($gp)
/* 1CA0 */ mul.s  $f6, $f4, $f10
/* 1CA4 */ lwc1   $f8, %lo(ro_38)($at)
/* 1CA8 */ c.lt.s $f8, $f12
/* 1CAC */ add.s  $f14, $f14, $f6
/* 1CB0 */ bc1f   .L1CCC
/* 1CB4 */ nop
/* 1CB8 */ lw     $at, GOT_ro($gp)
/* 1CBC */ lwc1   $f4, %lo(ro_3C)($at)
/* 1CC0 */ lw     $at, GOT_data($gp)
/* 1CC4 */ sub.s  $f12, $f12, $f4
/* 1CC8 */ swc1   $f12, %lo(data_1C)($at)
.L1CCC:
/* 1CCC */ lw     $at, GOT_ro($gp)
/* 1CD0 */ lwc1   $f6, 0x54($sp)
/* 1CD4 */ sh     $zero, 0x3C($sp)
/* 1CD8 */ lwc1   $f10, %lo(ro_40)($at)
/* 1CDC */ lw     $at, GOT_ro($gp)
/* 1CE0 */ sh     $zero, 0x3A($sp)
/* 1CE4 */ mul.s  $f8, $f10, $f6
/* 1CE8 */ lwc1   $f10, 0x68($sp)
/* 1CEC */ lwc1   $f6, %lo(ro_44)($at)
/* 1CF0 */ swc1   $f14, 0x40($sp)
/* 1CF4 */ c.lt.s $f10, $f6
/* 1CF8 */ trunc.w.s $f4, $f8
/* 1CFC */ mfc1   $t9, $f4
/* 1D00 */ bc1f   .L1D20
/* 1D04 */ sh     $t9, 0x38($sp)
/* 1D08 */ lw     $t9, GOT_func_8001EAA4($gp)
/* 1D0C */ mfc1   $a3, $f14
/* 1D10 */ addiu  $a2, $zero, 0x9B
/* 1D14 */ jalr   $t9
/* 1D18 */ swc1   $f14, 0x40($sp)
/* 1D1C */ lw     $gp, 0x20($sp)
.L1D20:
/* 1D20 */ lw     $t6, GOT_D_8008C9C4($gp)
/* 1D24 */ addiu  $t8, $zero, -0x1
/* 1D28 */ sw     $t8, 0x10($sp)
/* 1D2C */ lw     $t6, 0x0($t6)
/* 1D30 */ sw     $zero, 0x14($sp)
/* 1D34 */ lw     $a0, 0x90($sp)
/* 1D38 */ lw     $t0, 0x0($t6)
/* 1D3C */ addiu  $a1, $zero, 0x6D
/* 1D40 */ addiu  $a2, $sp, 0x38
/* 1D44 */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 1D48 */ lui    $a3, 0x1
/* 1D4C */ jalr   $t9
/* 1D50 */ nop
/* 1D54 */ lw     $gp, 0x20($sp)
/* 1D58 */ addiu  $t7, $zero, 0x1
/* 1D5C */ sh     $t7, 0x3C($sp)
/* 1D60 */ lw     $at, GOT_ro($gp)
/* 1D64 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D68 */ or     $a0, $zero, $zero
/* 1D6C */ lwc1   $f14, %lo(ro_48)($at)
/* 1D70 */ addiu  $a1, $zero, 0xA
/* 1D74 */ jalr   $t9
/* 1D78 */ swc1   $f14, 0x40($sp)
/* 1D7C */ lw     $gp, 0x20($sp)
/* 1D80 */ mtc1   $v0, $f4
/* 1D84 */ addiu  $t4, $zero, -0x1
/* 1D88 */ lw     $at, GOT_ro($gp)
/* 1D8C */ cvt.s.w $f10, $f4
/* 1D90 */ lwc1   $f4, 0x40($sp)
/* 1D94 */ lwc1   $f8, %lo(ro_4C)($at)
/* 1D98 */ lw     $t3, GOT_D_8008C9C4($gp)
/* 1D9C */ sw     $t4, 0x10($sp)
/* 1DA0 */ sw     $zero, 0x14($sp)
/* 1DA4 */ mul.s  $f6, $f8, $f10
/* 1DA8 */ lw     $t3, 0x0($t3)
/* 1DAC */ lw     $a0, 0x90($sp)
/* 1DB0 */ addiu  $a1, $zero, 0x6D
/* 1DB4 */ addiu  $a2, $sp, 0x38
/* 1DB8 */ lui    $a3, 0x1
/* 1DBC */ add.s  $f8, $f4, $f6
/* 1DC0 */ swc1   $f8, 0x40($sp)
/* 1DC4 */ lw     $t1, 0x0($t3)
/* 1DC8 */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 1DCC */ jalr   $t9
/* 1DD0 */ nop
/* 1DD4 */ b      .L1F04
/* 1DD8 */ lw     $gp, 0x20($sp)
.L1DDC:
/* 1DDC */ lw     $at, GOT_data($gp)
/* 1DE0 */ mtc1   $zero, $f10
/* 1DE4 */ lwc1   $f12, %lo(data_1C)($at)
/* 1DE8 */ lw     $at, GOT_ro($gp)
/* 1DEC */ sub.s  $f0, $f10, $f12
/* 1DF0 */ lwc1   $f4, %lo(ro_50)($at)
/* 1DF4 */ c.lt.s $f4, $f0
/* 1DF8 */ nop
/* 1DFC */ bc1f   .L1E20
/* 1E00 */ nop
/* 1E04 */ lw     $at, GOT_D_8008C958($gp)
/* 1E08 */ lwc1   $f6, 0x0($at)
/* 1E0C */ lw     $at, GOT_data($gp)
/* 1E10 */ div.s  $f8, $f0, $f6
/* 1E14 */ add.s  $f12, $f12, $f8
/* 1E18 */ b      .L1E50
/* 1E1C */ swc1   $f12, %lo(data_1C)($at)
.L1E20:
/* 1E20 */ lw     $at, GOT_ro($gp)
/* 1E24 */ lwc1   $f10, %lo(ro_54)($at)
/* 1E28 */ c.lt.s $f0, $f10
/* 1E2C */ nop
/* 1E30 */ bc1f   .L1E50
/* 1E34 */ nop
/* 1E38 */ lw     $at, GOT_D_8008C958($gp)
/* 1E3C */ lwc1   $f4, 0x0($at)
/* 1E40 */ lw     $at, GOT_data($gp)
/* 1E44 */ div.s  $f6, $f0, $f4
/* 1E48 */ add.s  $f12, $f12, $f6
/* 1E4C */ swc1   $f12, %lo(data_1C)($at)
.L1E50:
/* 1E50 */ lw     $at, GOT_data($gp)
/* 1E54 */ mtc1   $zero, $f8
/* 1E58 */ lwc1   $f0, %lo(data_20)($at)
/* 1E5C */ c.lt.s $f8, $f0
/* 1E60 */ nop
/* 1E64 */ bc1fl  .L1F08
/* 1E68 */ lw     $ra, 0x24($sp)
/* 1E6C */ lw     $at, GOT_ro($gp)
/* 1E70 */ mtc1   $zero, $f8
/* 1E74 */ lwc1   $f10, %lo(ro_58)($at)
/* 1E78 */ lw     $at, GOT_D_8008C958($gp)
/* 1E7C */ lwc1   $f4, 0x0($at)
/* 1E80 */ lw     $at, GOT_data($gp)
/* 1E84 */ mul.s  $f6, $f10, $f4
/* 1E88 */ sub.s  $f0, $f0, $f6
/* 1E8C */ c.lt.s $f0, $f8
/* 1E90 */ swc1   $f0, %lo(data_20)($at)
/* 1E94 */ bc1fl  .L1F08
/* 1E98 */ lw     $ra, 0x24($sp)
/* 1E9C */ mtc1   $zero, $f0
/* 1EA0 */ lw     $at, GOT_data($gp)
/* 1EA4 */ b      .L1F04
/* 1EA8 */ swc1   $f0, %lo(data_20)($at)
.L1EAC:
/* 1EAC */ lw     $at, GOT_data($gp)
/* 1EB0 */ mtc1   $zero, $f10
/* 1EB4 */ lwc1   $f0, %lo(data_20)($at)
/* 1EB8 */ c.lt.s $f10, $f0
/* 1EBC */ nop
/* 1EC0 */ bc1fl  .L1F08
/* 1EC4 */ lw     $ra, 0x24($sp)
/* 1EC8 */ lw     $at, GOT_ro($gp)
/* 1ECC */ mtc1   $zero, $f10
/* 1ED0 */ lwc1   $f4, %lo(ro_5C)($at)
/* 1ED4 */ lw     $at, GOT_D_8008C958($gp)
/* 1ED8 */ lwc1   $f6, 0x0($at)
/* 1EDC */ lw     $at, GOT_data($gp)
/* 1EE0 */ mul.s  $f8, $f4, $f6
/* 1EE4 */ sub.s  $f0, $f0, $f8
/* 1EE8 */ c.lt.s $f0, $f10
/* 1EEC */ swc1   $f0, %lo(data_20)($at)
/* 1EF0 */ bc1fl  .L1F08
/* 1EF4 */ lw     $ra, 0x24($sp)
/* 1EF8 */ mtc1   $zero, $f0
/* 1EFC */ lw     $at, GOT_data($gp)
/* 1F00 */ swc1   $f0, %lo(data_20)($at)
.L1F04:
/* 1F04 */ lw     $ra, 0x24($sp)
.L1F08:
/* 1F08 */ addiu  $sp, $sp, 0x90
/* 1F0C */ jr     $ra
/* 1F10 */ nop
/* 1F14 */ nop
/* 1F18 */ nop
/* 1F1C */ nop

dll_rodata
ro_0:
    .word 0x3B75C28F  # 0.00375f
ro_4:
    .word 0x3F4CCCCD  # 0.8f
ro_8:
    .word 0x40333333  # 2.8f
ro_C:
    .word 0x3DCCCCCD  # 0.1f
ro_10:
    .word 0x4099999A  # 4.8f
ro_14:
    .word 0x3DCCCCCD  # 0.1f
ro_18:
    .word 0x443B8000  # 750f
ro_1C:
    .word 0x3DCCCCCD  # 0.1f
ro_20:
    .word 0x40333333  # 2.8f
ro_24:
    .word 0x46FFFE00  # 32767f
ro_28:
    .word 0x3DCCCCCD  # 0.1f
ro_2C:
    .word 0xBDCCCCCD  # -0.1f
ro_30:
    .word 0x3E4CCCCD  # 0.2f
ro_34:
    .word 0x3A03126F  # 0.0005f
ro_38:
    .word 0x3D4CCCCD  # 0.05f
ro_3C:
    .word 0x3951B717  # 0.0002f
ro_40:
    .word 0x477FFF00  # 65535f
ro_44:
    .word 0x46428800  # 12450f
ro_48:
    .word 0x3DA3D70A  # 0.08f
ro_4C:
    .word 0x3A03126F  # 0.0005f
ro_50:
    .word 0x3A83126F  # 0.001f
ro_54:
    .word 0xBA83126F  # -0.001f
ro_58:
    .word 0x3C23D70A  # 0.01f
ro_5C:
    .word 0x3C23D70A  # 0.01f

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0xBF800000  # -1f
data_10:
    .word 0x00000000
    .word 0x00000000
    .word 0xBF800000  # -1f
data_1C:
    .word 0x00000000  # 0f
data_20:
    .word 0x00000000  # 0f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x2
bss_2: .space 0x2
bss_4: .space 0x2
bss_6: .space 0x2
bss_8: .space 0x8
