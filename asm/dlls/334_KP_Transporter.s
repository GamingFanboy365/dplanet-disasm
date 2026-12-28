# DLL 334 (id 0x807D): KP_Transporter (objects: KP_Transporter, Transporter)
# text 0xDB0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   KP_Transporter_ctor
dll_dtor   KP_Transporter_dtor
dll_export KP_Transporter_setup  # 0
dll_export KP_Transporter_control  # 1
dll_export KP_Transporter_update  # 2
dll_export KP_Transporter_print  # 3
dll_export KP_Transporter_free  # 4
dll_export KP_Transporter_getModelFlags  # 5
dll_export KP_Transporter_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_animseq, 0x14
got_import bitTableSet, 0x18
got_import camEnableShakeOffset, 0x1C
got_import objGetPlayer, 0x20
got_import vec3fDistanceXZ, 0x24
got_import dllLoad, 0x28
got_import D_800B4A5E, 0x2C
got_import D_80092A78, 0x30
got_import joyMaskButtons, 0x34
got_import envFxActionStart, 0x38
got_import mathRnd, 0x3C
got_import D_8008C950, 0x40
got_import camGetView, 0x44
got_import sqrtf, 0x48
got_import gDLL_partfx, 0x4C
got_import camSetShake, 0x50
got_import D_8008C958, 0x54
got_import gDLL_amsfx, 0x58
got_import dllFree, 0x5C
got_import D_80092A7C, 0x60
got_import mapWarp, 0x64
got_import objUpdateDefPoints, 0x68
got_import gDLL_expgfx, 0x6C
dll_gp_relocs
    .word KP_Transporter_setup
    .word KP_Transporter_control
    .word KP_Transporter_update
    .word KP_Transporter_free
dll_data_relocs
dll_got_end

dll_text

glabel KP_Transporter_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KP_Transporter_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KP_Transporter_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ addiu  $a2, $zero, 0xA
/* 002C */ addiu  $v1, $zero, 0x258
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ sh     $zero, 0x0($a0)
/* 0038 */ lw     $at, GOT_ro($gp)
/* 003C */ addiu  $t6, $zero, 0x190
/* 0040 */ addiu  $t7, $zero, 0x2
/* 0044 */ sw     $zero, 0x0($v0)
/* 0048 */ sw     $zero, 0x4($v0)
/* 004C */ sw     $zero, 0x8($v0)
/* 0050 */ sh     $v1, 0x10($v0)
/* 0054 */ sh     $v1, 0x12($v0)
/* 0058 */ sh     $a2, 0x14($v0)
/* 005C */ sh     $zero, 0x16($v0)
/* 0060 */ sh     $zero, 0x18($v0)
/* 0064 */ sh     $a2, 0x1A($v0)
/* 0068 */ sh     $t6, 0x1C($v0)
/* 006C */ sh     $zero, 0x20($v0)
/* 0070 */ sh     $t7, 0x1E($v0)
/* 0074 */ lwc1   $f4, %lo(ro_0)($at)
/* 0078 */ lw     $t3, GOT_text($gp)
/* 007C */ addiu  $t2, $zero, 0x96
/* 0080 */ swc1   $f4, 0xC($v0)
/* 0084 */ lbu    $t8, 0x18($a1)
/* 0088 */ addiu  $t3, $t3, %lo(KP_Transporter_emptySeqCallback)
/* 008C */ sw     $zero, 0xDC($a0)
/* 0090 */ sll    $t9, $t8, 8
/* 0094 */ mtc1   $t9, $f6
/* 0098 */ sw     $t2, 0xE0($a0)
/* 009C */ sw     $t3, 0xBC($a0)
/* 00A0 */ cvt.s.w $f8, $f6
/* 00A4 */ trunc.w.s $f10, $f8
/* 00A8 */ mfc1   $t1, $f10
/* 00AC */ nop
/* 00B0 */ sh     $t1, 0x0($a0)
/* 00B4 */ jr     $ra
/* 00B8 */ nop

# export 1
glabel KP_Transporter_control
/* 00BC */ lui    $gp, 0x0
/* 00C0 */ ori    $gp, $gp, 0x0
/* 00C4 */ nop
/* 00C8 */ addiu  $sp, $sp, -0x80
/* 00CC */ sw     $s1, 0x28($sp)
/* 00D0 */ or     $s1, $a0, $zero
/* 00D4 */ sw     $ra, 0x34($sp)
/* 00D8 */ sw     $gp, 0x30($sp)
/* 00DC */ sw     $s2, 0x2C($sp)
/* 00E0 */ sw     $s0, 0x24($sp)
/* 00E4 */ lw     $t6, 0x4C($s1)
/* 00E8 */ lw     $s0, 0xB8($s1)
/* 00EC */ sw     $t6, 0x44($sp)
/* 00F0 */ lbu    $t7, 0xAF($s1)
/* 00F4 */ andi   $t8, $t7, 0x4
/* 00F8 */ beqz   $t8, .L15C
/* 00FC */ nop
/* 0100 */ lw     $t9, GOT_bitTableGet($gp)
/* 0104 */ addiu  $a0, $zero, 0x912
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ bnez   $v0, .L15C
/* 0114 */ lw     $gp, 0x30($sp)
/* 0118 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 011C */ addiu  $a0, $zero, 0x2
/* 0120 */ or     $a1, $s1, $zero
/* 0124 */ lw     $t9, 0x0($t9)
/* 0128 */ addiu  $a2, $zero, -0x1
/* 012C */ lw     $t0, 0x0($t9)
/* 0130 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x30($sp)
/* 0140 */ addiu  $a0, $zero, 0x912
/* 0144 */ addiu  $a1, $zero, 0x1
/* 0148 */ lw     $t9, GOT_bitTableSet($gp)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ b      .LBE8
/* 0158 */ lw     $gp, 0x30($sp)
.L15C:
/* 015C */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x30($sp)
/* 016C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x30($sp)
/* 017C */ beqz   $v0, .LBE8
/* 0180 */ or     $s2, $v0, $zero
/* 0184 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0188 */ addiu  $a0, $v0, 0x18
/* 018C */ addiu  $a1, $s1, 0x18
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lbu    $t1, 0x25($s0)
/* 019C */ lw     $gp, 0x30($sp)
/* 01A0 */ bnel   $t1, $zero, .L448
/* 01A4 */ lbu    $v0, 0x24($s0)
/* 01A8 */ lbu    $t2, 0x24($s0)
/* 01AC */ lui    $at, 0x4220
/* 01B0 */ bnel   $t2, $zero, .L448
/* 01B4 */ lbu    $v0, 0x24($s0)
/* 01B8 */ mtc1   $at, $f4
/* 01BC */ nop
/* 01C0 */ c.lt.s $f0, $f4
/* 01C4 */ nop
/* 01C8 */ bc1fl  .L448
/* 01CC */ lbu    $v0, 0x24($s0)
/* 01D0 */ lw     $t3, 0x8($s0)
/* 01D4 */ bnez   $t3, .L1F8
/* 01D8 */ nop
/* 01DC */ lw     $t9, GOT_dllLoad($gp)
/* 01E0 */ addiu  $a0, $zero, 0x1024
/* 01E4 */ addiu  $a1, $zero, 0x1
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x30($sp)
/* 01F4 */ sw     $v0, 0x8($s0)
.L1F8:
/* 01F8 */ lw     $t4, GOT_D_800B4A5E($gp)
/* 01FC */ lw     $t3, 0x44($sp)
/* 0200 */ lh     $t4, 0x0($t4)
/* 0204 */ bltzl  $t4, .L2B4
/* 0208 */ lh     $a0, 0x20($t3)
/* 020C */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0210 */ sb     $zero, 0x25($s0)
/* 0214 */ sb     $zero, 0x36($s2)
/* 0218 */ lw     $t5, 0x0($t5)
/* 021C */ addiu  $a0, $zero, 0x1
/* 0220 */ or     $a1, $s1, $zero
/* 0224 */ lw     $t6, 0x0($t5)
/* 0228 */ addiu  $a2, $zero, -0x1
/* 022C */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lh     $t7, 0x1C($s0)
/* 023C */ lw     $gp, 0x30($sp)
/* 0240 */ sw     $t7, 0xDC($s1)
/* 0244 */ lw     $t8, 0x0($s0)
/* 0248 */ bnel   $t8, $zero, .L270
/* 024C */ lw     $t0, 0x4($s0)
/* 0250 */ lw     $t9, GOT_dllLoad($gp)
/* 0254 */ addiu  $a0, $zero, 0x1019
/* 0258 */ addiu  $a1, $zero, 0x1
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x30($sp)
/* 0268 */ sw     $v0, 0x0($s0)
/* 026C */ lw     $t0, 0x4($s0)
.L270:
/* 0270 */ bnez   $t0, .L294
/* 0274 */ nop
/* 0278 */ lw     $t9, GOT_dllLoad($gp)
/* 027C */ addiu  $a0, $zero, 0x101A
/* 0280 */ addiu  $a1, $zero, 0x1
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x30($sp)
/* 0290 */ sw     $v0, 0x4($s0)
.L294:
/* 0294 */ lw     $at, GOT_D_80092A78($gp)
/* 0298 */ addiu  $t1, $zero, 0x1
/* 029C */ sb     $t1, 0x24($s0)
/* 02A0 */ addiu  $t2, $zero, 0x2
/* 02A4 */ sb     $t2, 0x0($at)
/* 02A8 */ b      .L3B4
/* 02AC */ sb     $zero, 0x26($s0)
/* 02B0 */ lh     $a0, 0x20($t3)
.L2B4:
/* 02B4 */ addiu  $at, $zero, -0x1
/* 02B8 */ beql   $a0, $at, .L2D8
/* 02BC */ lbu    $t4, 0xAF($s1)
/* 02C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ beqz   $v0, .L3B4
/* 02D0 */ lw     $gp, 0x30($sp)
/* 02D4 */ lbu    $t4, 0xAF($s1)
.L2D8:
/* 02D8 */ andi   $t5, $t4, 0x1
/* 02DC */ beql   $t5, $zero, .L3B8
/* 02E0 */ lw     $t4, 0x44($sp)
/* 02E4 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 02E8 */ or     $a0, $zero, $zero
/* 02EC */ ori    $a1, $zero, 0x8000
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x30($sp)
/* 02FC */ or     $a0, $s1, $zero
/* 0300 */ or     $a1, $s1, $zero
/* 0304 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0308 */ addiu  $a2, $zero, 0xBB
/* 030C */ or     $a3, $zero, $zero
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lw     $gp, 0x30($sp)
/* 031C */ or     $a0, $zero, $zero
/* 0320 */ or     $a1, $s1, $zero
/* 0324 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0328 */ addiu  $a2, $zero, -0x1
/* 032C */ lw     $t6, 0x0($t6)
/* 0330 */ lw     $t9, 0x0($t6)
/* 0334 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lh     $t8, 0x1C($s0)
/* 0344 */ lw     $gp, 0x30($sp)
/* 0348 */ addiu  $t7, $zero, 0x1
/* 034C */ sb     $t7, 0x25($s0)
/* 0350 */ sw     $t8, 0xDC($s1)
/* 0354 */ lw     $t0, 0x0($s0)
/* 0358 */ bnel   $t0, $zero, .L380
/* 035C */ lw     $t1, 0x4($s0)
/* 0360 */ lw     $t9, GOT_dllLoad($gp)
/* 0364 */ addiu  $a0, $zero, 0x1019
/* 0368 */ addiu  $a1, $zero, 0x1
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $gp, 0x30($sp)
/* 0378 */ sw     $v0, 0x0($s0)
/* 037C */ lw     $t1, 0x4($s0)
.L380:
/* 0380 */ bnel   $t1, $zero, .L3A8
/* 0384 */ addiu  $t2, $zero, 0x1
/* 0388 */ lw     $t9, GOT_dllLoad($gp)
/* 038C */ addiu  $a0, $zero, 0x101A
/* 0390 */ addiu  $a1, $zero, 0x1
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $gp, 0x30($sp)
/* 03A0 */ sw     $v0, 0x4($s0)
/* 03A4 */ addiu  $t2, $zero, 0x1
.L3A8:
/* 03A8 */ addiu  $t3, $zero, 0x1
/* 03AC */ sb     $t2, 0x24($s0)
/* 03B0 */ sb     $t3, 0x26($s0)
.L3B4:
/* 03B4 */ lw     $t4, 0x44($sp)
.L3B8:
/* 03B8 */ addiu  $at, $zero, -0x1
/* 03BC */ lh     $a0, 0x20($t4)
/* 03C0 */ beq    $a0, $at, .L3DC
/* 03C4 */ nop
/* 03C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ beqz   $v0, .L444
/* 03D8 */ lw     $gp, 0x30($sp)
.L3DC:
/* 03DC */ lw     $t9, GOT_mathRnd($gp)
/* 03E0 */ or     $a0, $zero, $zero
/* 03E4 */ addiu  $a1, $zero, 0x28
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ bnez   $v0, .L444
/* 03F4 */ lw     $gp, 0x30($sp)
/* 03F8 */ lw     $t9, GOT_mathRnd($gp)
/* 03FC */ or     $a0, $zero, $zero
/* 0400 */ addiu  $a1, $zero, 0x5
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ addiu  $t5, $zero, -0x1
/* 0410 */ sw     $t5, 0x10($sp)
/* 0414 */ sw     $zero, 0x14($sp)
/* 0418 */ lw     $t6, 0x8($s0)
/* 041C */ lw     $gp, 0x30($sp)
/* 0420 */ or     $a0, $s1, $zero
/* 0424 */ lw     $t9, 0x0($t6)
/* 0428 */ or     $a1, $v0, $zero
/* 042C */ or     $a2, $zero, $zero
/* 0430 */ lw     $t9, 0x4($t9)
/* 0434 */ addiu  $a3, $zero, 0x1
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ lw     $gp, 0x30($sp)
.L444:
/* 0444 */ lbu    $v0, 0x24($s0)
.L448:
/* 0448 */ beqz   $v0, .L8A8
/* 044C */ nop
/* 0450 */ lw     $t7, 0xDC($s1)
/* 0454 */ blez   $t7, .L8A8
/* 0458 */ nop
/* 045C */ lw     $t0, GOT_D_8008C950($gp)
/* 0460 */ lh     $t8, 0x16($s0)
/* 0464 */ lw     $t3, GOT_D_8008C950($gp)
/* 0468 */ lbu    $t0, 0x0($t0)
/* 046C */ lh     $t2, 0x18($s0)
/* 0470 */ addiu  $t6, $zero, -0x1
/* 0474 */ subu   $t1, $t8, $t0
/* 0478 */ sh     $t1, 0x16($s0)
/* 047C */ lbu    $t3, 0x0($t3)
/* 0480 */ lh     $t5, 0x16($s0)
/* 0484 */ subu   $t4, $t2, $t3
/* 0488 */ bgtz   $t5, .L4C8
/* 048C */ sh     $t4, 0x18($s0)
/* 0490 */ sw     $t6, 0x10($sp)
/* 0494 */ sw     $zero, 0x14($sp)
/* 0498 */ lw     $t9, 0x0($s0)
/* 049C */ or     $a0, $s1, $zero
/* 04A0 */ or     $a1, $zero, $zero
/* 04A4 */ lw     $t7, 0x0($t9)
/* 04A8 */ or     $a2, $zero, $zero
/* 04AC */ addiu  $a3, $zero, 0x1
/* 04B0 */ lw     $t9, 0x4($t7)
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ lh     $t8, 0x10($s0)
/* 04C0 */ lw     $gp, 0x30($sp)
/* 04C4 */ sh     $t8, 0x16($s0)
.L4C8:
/* 04C8 */ lbu    $t0, 0x25($s0)
/* 04CC */ beqz   $t0, .L51C
/* 04D0 */ nop
/* 04D4 */ lh     $t1, 0x18($s0)
/* 04D8 */ addiu  $t2, $zero, -0x1
/* 04DC */ bgtz   $t1, .L51C
/* 04E0 */ nop
/* 04E4 */ sw     $t2, 0x10($sp)
/* 04E8 */ sw     $zero, 0x14($sp)
/* 04EC */ lw     $t3, 0x4($s0)
/* 04F0 */ or     $a0, $s1, $zero
/* 04F4 */ or     $a1, $zero, $zero
/* 04F8 */ lw     $t4, 0x0($t3)
/* 04FC */ or     $a2, $zero, $zero
/* 0500 */ addiu  $a3, $zero, 0x1
/* 0504 */ lw     $t9, 0x4($t4)
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ lh     $t5, 0x12($s0)
/* 0514 */ lw     $gp, 0x30($sp)
/* 0518 */ sh     $t5, 0x18($s0)
.L51C:
/* 051C */ lw     $t9, GOT_camGetView($gp)
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ lwc1   $f6, 0x18($s1)
/* 052C */ lwc1   $f8, 0x44($v0)
/* 0530 */ lw     $gp, 0x30($sp)
/* 0534 */ sub.s  $f10, $f6, $f8
/* 0538 */ lw     $t9, GOT_sqrtf($gp)
/* 053C */ swc1   $f10, 0x68($sp)
/* 0540 */ lwc1   $f4, 0x48($v0)
/* 0544 */ lwc1   $f18, 0x1C($s1)
/* 0548 */ sub.s  $f6, $f18, $f4
/* 054C */ lwc1   $f4, 0x68($sp)
/* 0550 */ swc1   $f6, 0x6C($sp)
/* 0554 */ lwc1   $f10, 0x4C($v0)
/* 0558 */ lwc1   $f8, 0x20($s1)
/* 055C */ mul.s  $f6, $f4, $f4
/* 0560 */ sub.s  $f18, $f8, $f10
/* 0564 */ lwc1   $f8, 0x6C($sp)
/* 0568 */ mul.s  $f10, $f8, $f8
/* 056C */ swc1   $f18, 0x70($sp)
/* 0570 */ lwc1   $f4, 0x70($sp)
/* 0574 */ mul.s  $f8, $f4, $f4
/* 0578 */ add.s  $f18, $f6, $f10
/* 057C */ jalr   $t9
/* 0580 */ add.s  $f12, $f8, $f18
/* 0584 */ mtc1   $zero, $f6
/* 0588 */ lw     $gp, 0x30($sp)
/* 058C */ lwc1   $f2, 0x68($sp)
/* 0590 */ c.eq.s $f0, $f6
/* 0594 */ nop
/* 0598 */ bc1tl  .L5D8
/* 059C */ lwc1   $f10, 0x18($s2)
/* 05A0 */ div.s  $f2, $f2, $f0
/* 05A4 */ lwc1   $f12, 0x6C($sp)
/* 05A8 */ lwc1   $f14, 0x70($sp)
/* 05AC */ lui    $at, 0x41A0
/* 05B0 */ mtc1   $at, $f16
/* 05B4 */ div.s  $f12, $f12, $f0
/* 05B8 */ mul.s  $f2, $f2, $f16
/* 05BC */ swc1   $f2, 0x68($sp)
/* 05C0 */ div.s  $f14, $f14, $f0
/* 05C4 */ mul.s  $f12, $f12, $f16
/* 05C8 */ swc1   $f12, 0x6C($sp)
/* 05CC */ mul.s  $f14, $f14, $f16
/* 05D0 */ swc1   $f14, 0x70($sp)
/* 05D4 */ lwc1   $f10, 0x18($s2)
.L5D8:
/* 05D8 */ lui    $at, 0x3F80
/* 05DC */ mtc1   $at, $f0
/* 05E0 */ swc1   $f10, 0x54($sp)
/* 05E4 */ lwc1   $f4, 0x1C($s2)
/* 05E8 */ swc1   $f4, 0x58($sp)
/* 05EC */ lwc1   $f8, 0x20($s2)
/* 05F0 */ sh     $zero, 0x48($sp)
/* 05F4 */ sh     $zero, 0x4C($sp)
/* 05F8 */ sh     $zero, 0x4A($sp)
/* 05FC */ swc1   $f0, 0x50($sp)
/* 0600 */ swc1   $f8, 0x5C($sp)
/* 0604 */ lw     $v0, 0xE0($s1)
/* 0608 */ bgtz   $v0, .L7C4
/* 060C */ nop
/* 0610 */ lbu    $v0, 0x25($s0)
/* 0614 */ beqz   $v0, .L6C8
/* 0618 */ nop
/* 061C */ lh     $t6, 0x14($s0)
/* 0620 */ or     $v1, $zero, $zero
/* 0624 */ blez   $t6, .L688
/* 0628 */ nop
.L62C:
/* 062C */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0630 */ addiu  $t7, $zero, -0x1
/* 0634 */ sw     $t7, 0x10($sp)
/* 0638 */ lw     $t8, 0x0($t8)
/* 063C */ sw     $zero, 0x14($sp)
/* 0640 */ sh     $v1, 0x7A($sp)
/* 0644 */ lw     $t0, 0x0($t8)
/* 0648 */ or     $a0, $s2, $zero
/* 064C */ addiu  $a1, $zero, 0x79
/* 0650 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0654 */ or     $a2, $zero, $zero
/* 0658 */ addiu  $a3, $zero, 0x4
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lh     $v1, 0x7A($sp)
/* 0668 */ lh     $t3, 0x14($s0)
/* 066C */ lw     $gp, 0x30($sp)
/* 0670 */ addiu  $v1, $v1, 0x1
/* 0674 */ sll    $t1, $v1, 16
/* 0678 */ sra    $v1, $t1, 16
/* 067C */ slt    $at, $v1, $t3
/* 0680 */ bnez   $at, .L62C
/* 0684 */ nop
.L688:
/* 0688 */ lw     $t9, GOT_mathRnd($gp)
/* 068C */ or     $a0, $zero, $zero
/* 0690 */ addiu  $a1, $zero, 0xA
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ lw     $gp, 0x30($sp)
/* 06A0 */ mtc1   $v0, $f18
/* 06A4 */ lw     $at, GOT_ro($gp)
/* 06A8 */ cvt.s.w $f6, $f18
/* 06AC */ lw     $t9, GOT_camSetShake($gp)
/* 06B0 */ lwc1   $f10, %lo(ro_4)($at)
/* 06B4 */ mul.s  $f12, $f6, $f10
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ b      .L71C
/* 06C4 */ lw     $gp, 0x30($sp)
.L6C8:
/* 06C8 */ bnel   $v0, $zero, .L720
/* 06CC */ lwc1   $f6, 0x68($sp)
/* 06D0 */ lw     $t4, 0xDC($s1)
/* 06D4 */ slti   $at, $t4, 0xC8
/* 06D8 */ beql   $at, $zero, .L720
/* 06DC */ lwc1   $f6, 0x68($sp)
/* 06E0 */ lw     $t9, GOT_mathRnd($gp)
/* 06E4 */ or     $a0, $zero, $zero
/* 06E8 */ addiu  $a1, $zero, 0xA
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ lw     $gp, 0x30($sp)
/* 06F8 */ mtc1   $v0, $f4
/* 06FC */ lw     $at, GOT_ro($gp)
/* 0700 */ cvt.s.w $f8, $f4
/* 0704 */ lw     $t9, GOT_camSetShake($gp)
/* 0708 */ lwc1   $f18, %lo(ro_8)($at)
/* 070C */ mul.s  $f12, $f8, $f18
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x30($sp)
.L71C:
/* 071C */ lwc1   $f6, 0x68($sp)
.L720:
/* 0720 */ lwc1   $f10, 0x18($s1)
/* 0724 */ lwc1   $f8, 0x6C($sp)
/* 0728 */ addiu  $at, $zero, 0xA
/* 072C */ add.s  $f4, $f6, $f10
/* 0730 */ lwc1   $f10, 0x70($sp)
/* 0734 */ swc1   $f4, 0x54($sp)
/* 0738 */ lwc1   $f18, 0x1C($s1)
/* 073C */ add.s  $f6, $f8, $f18
/* 0740 */ swc1   $f6, 0x58($sp)
/* 0744 */ lwc1   $f4, 0x20($s1)
/* 0748 */ add.s  $f8, $f10, $f4
/* 074C */ swc1   $f8, 0x5C($sp)
/* 0750 */ lw     $t5, 0xDC($s1)
/* 0754 */ div    $zero, $t5, $at
/* 0758 */ lw     $at, GOT_D_8008C958($gp)
/* 075C */ mfhi   $t6
/* 0760 */ lwc1   $f18, 0x0($at)
/* 0764 */ trunc.w.s $f6, $f18
/* 0768 */ mfc1   $t8, $f6
/* 076C */ nop
/* 0770 */ sll    $t0, $t8, 16
/* 0774 */ sra    $t9, $t0, 16
/* 0778 */ slt    $at, $t6, $t9
/* 077C */ beqz   $at, .L890
/* 0780 */ nop
/* 0784 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0788 */ addiu  $t1, $zero, -0x1
/* 078C */ sw     $t1, 0x10($sp)
/* 0790 */ lw     $t2, 0x0($t2)
/* 0794 */ sw     $zero, 0x14($sp)
/* 0798 */ lui    $a3, 0x20
/* 079C */ lw     $t3, 0x0($t2)
/* 07A0 */ ori    $a3, $a3, 0x1
/* 07A4 */ or     $a0, $s1, $zero
/* 07A8 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 07AC */ addiu  $a1, $zero, 0x78
/* 07B0 */ addiu  $a2, $sp, 0x48
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ b      .L890
/* 07C0 */ lw     $gp, 0x30($sp)
.L7C4:
/* 07C4 */ lw     $t4, GOT_D_8008C950($gp)
/* 07C8 */ lbu    $t4, 0x0($t4)
/* 07CC */ subu   $t5, $v0, $t4
/* 07D0 */ bgtz   $t5, .L890
/* 07D4 */ sw     $t5, 0xE0($s1)
/* 07D8 */ lbu    $t8, 0x25($s0)
/* 07DC */ bnez   $t8, .L890
/* 07E0 */ nop
/* 07E4 */ lwc1   $f10, 0x18($s2)
/* 07E8 */ lw     $t9, GOT_camSetShake($gp)
/* 07EC */ lui    $at, 0x4100
/* 07F0 */ swc1   $f10, 0x54($sp)
/* 07F4 */ lwc1   $f4, 0x1C($s2)
/* 07F8 */ mtc1   $at, $f12
/* 07FC */ swc1   $f4, 0x58($sp)
/* 0800 */ lwc1   $f8, 0x20($s2)
/* 0804 */ swc1   $f0, 0x50($sp)
/* 0808 */ sh     $zero, 0x48($sp)
/* 080C */ sh     $zero, 0x4C($sp)
/* 0810 */ sh     $zero, 0x4A($sp)
/* 0814 */ jalr   $t9
/* 0818 */ swc1   $f8, 0x5C($sp)
/* 081C */ lw     $gp, 0x30($sp)
/* 0820 */ sw     $zero, 0x10($sp)
/* 0824 */ sw     $zero, 0x14($sp)
/* 0828 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 082C */ sw     $zero, 0x18($sp)
/* 0830 */ or     $a0, $zero, $zero
/* 0834 */ lw     $t0, 0x0($t0)
/* 0838 */ addiu  $a1, $zero, 0x43D
/* 083C */ addiu  $a2, $zero, 0x7F
/* 0840 */ lw     $t6, 0x0($t0)
/* 0844 */ or     $a3, $zero, $zero
/* 0848 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lw     $gp, 0x30($sp)
/* 0858 */ addiu  $t1, $zero, -0x1
/* 085C */ sw     $t1, 0x10($sp)
/* 0860 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0864 */ sw     $zero, 0x14($sp)
/* 0868 */ or     $a0, $s1, $zero
/* 086C */ lw     $t2, 0x0($t2)
/* 0870 */ addiu  $a1, $zero, 0x75
/* 0874 */ or     $a2, $zero, $zero
/* 0878 */ lw     $t3, 0x0($t2)
/* 087C */ addiu  $a3, $zero, 0x2
/* 0880 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $gp, 0x30($sp)
.L890:
/* 0890 */ lw     $t5, GOT_D_8008C950($gp)
/* 0894 */ lw     $t4, 0xDC($s1)
/* 0898 */ lbu    $t5, 0x0($t5)
/* 089C */ subu   $t7, $t4, $t5
/* 08A0 */ b      .LAE8
/* 08A4 */ sw     $t7, 0xDC($s1)
.L8A8:
/* 08A8 */ beql   $v0, $zero, .LAEC
/* 08AC */ lh     $v0, 0x22($s0)
/* 08B0 */ lw     $t8, 0xDC($s1)
/* 08B4 */ bgtzl  $t8, .LAEC
/* 08B8 */ lh     $v0, 0x22($s0)
/* 08BC */ lwc1   $f18, 0x18($s2)
/* 08C0 */ lui    $at, 0x3F80
/* 08C4 */ mtc1   $at, $f0
/* 08C8 */ swc1   $f18, 0x54($sp)
/* 08CC */ lwc1   $f6, 0x1C($s2)
/* 08D0 */ swc1   $f6, 0x58($sp)
/* 08D4 */ lwc1   $f10, 0x20($s2)
/* 08D8 */ sh     $zero, 0x48($sp)
/* 08DC */ sh     $zero, 0x4C($sp)
/* 08E0 */ sh     $zero, 0x4A($sp)
/* 08E4 */ swc1   $f0, 0x50($sp)
/* 08E8 */ swc1   $f10, 0x5C($sp)
/* 08EC */ lbu    $t0, 0x25($s0)
/* 08F0 */ beqz   $t0, .L9E4
/* 08F4 */ nop
/* 08F8 */ lw     $t9, GOT_camSetShake($gp)
/* 08FC */ lui    $at, 0x4100
/* 0900 */ mtc1   $at, $f12
/* 0904 */ jalr   $t9
/* 0908 */ nop
/* 090C */ lw     $gp, 0x30($sp)
/* 0910 */ sw     $zero, 0x10($sp)
/* 0914 */ sw     $zero, 0x14($sp)
/* 0918 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 091C */ sw     $zero, 0x18($sp)
/* 0920 */ or     $a0, $zero, $zero
/* 0924 */ lw     $t6, 0x0($t6)
/* 0928 */ addiu  $a1, $zero, 0x43D
/* 092C */ addiu  $a2, $zero, 0x7F
/* 0930 */ lw     $t1, 0x0($t6)
/* 0934 */ or     $a3, $zero, $zero
/* 0938 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 093C */ jalr   $t9
/* 0940 */ nop
/* 0944 */ lw     $gp, 0x30($sp)
/* 0948 */ addiu  $t2, $zero, -0x1
/* 094C */ sw     $t2, 0x10($sp)
/* 0950 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0954 */ sw     $zero, 0x14($sp)
/* 0958 */ or     $a0, $s1, $zero
/* 095C */ lw     $t3, 0x0($t3)
/* 0960 */ addiu  $a1, $zero, 0x75
/* 0964 */ or     $a2, $zero, $zero
/* 0968 */ lw     $t4, 0x0($t3)
/* 096C */ addiu  $a3, $zero, 0x2
/* 0970 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0974 */ jalr   $t9
/* 0978 */ nop
/* 097C */ lw     $gp, 0x30($sp)
/* 0980 */ or     $v1, $zero, $zero
.L984:
/* 0984 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0988 */ addiu  $t5, $zero, -0x1
/* 098C */ sw     $t5, 0x10($sp)
/* 0990 */ lw     $t7, 0x0($t7)
/* 0994 */ sw     $zero, 0x14($sp)
/* 0998 */ sh     $v1, 0x7A($sp)
/* 099C */ lw     $t8, 0x0($t7)
/* 09A0 */ or     $a0, $s2, $zero
/* 09A4 */ addiu  $a1, $zero, 0x77
/* 09A8 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 09AC */ or     $a2, $zero, $zero
/* 09B0 */ or     $a3, $zero, $zero
/* 09B4 */ jalr   $t9
/* 09B8 */ nop
/* 09BC */ lh     $v1, 0x7A($sp)
/* 09C0 */ lw     $gp, 0x30($sp)
/* 09C4 */ addiu  $v1, $v1, 0x1
/* 09C8 */ sll    $t0, $v1, 16
/* 09CC */ sra    $v1, $t0, 16
/* 09D0 */ slti   $at, $v1, 0x50
/* 09D4 */ bnez   $at, .L984
/* 09D8 */ nop
/* 09DC */ b      .LA78
/* 09E0 */ nop
.L9E4:
/* 09E4 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 09E8 */ sw     $zero, 0x10($sp)
/* 09EC */ sw     $zero, 0x14($sp)
/* 09F0 */ lw     $t1, 0x0($t1)
/* 09F4 */ sw     $zero, 0x18($sp)
/* 09F8 */ or     $a0, $zero, $zero
/* 09FC */ lw     $t2, 0x0($t1)
/* 0A00 */ addiu  $a1, $zero, 0x9B
/* 0A04 */ addiu  $a2, $zero, 0x7F
/* 0A08 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0A0C */ or     $a3, $zero, $zero
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ lw     $gp, 0x30($sp)
/* 0A1C */ or     $v1, $zero, $zero
.LA20:
/* 0A20 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0A24 */ addiu  $t3, $zero, -0x1
/* 0A28 */ sw     $t3, 0x10($sp)
/* 0A2C */ lw     $t4, 0x0($t4)
/* 0A30 */ sw     $zero, 0x14($sp)
/* 0A34 */ sh     $v1, 0x7A($sp)
/* 0A38 */ lw     $t5, 0x0($t4)
/* 0A3C */ or     $a0, $s1, $zero
/* 0A40 */ addiu  $a1, $zero, 0x7A
/* 0A44 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0A48 */ or     $a2, $zero, $zero
/* 0A4C */ or     $a3, $zero, $zero
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ lh     $v1, 0x7A($sp)
/* 0A5C */ lw     $gp, 0x30($sp)
/* 0A60 */ addiu  $v1, $v1, 0x1
/* 0A64 */ sll    $t7, $v1, 16
/* 0A68 */ sra    $v1, $t7, 16
/* 0A6C */ slti   $at, $v1, 0x64
/* 0A70 */ bnez   $at, .LA20
/* 0A74 */ nop
.LA78:
/* 0A78 */ lw     $t9, GOT_dllFree($gp)
/* 0A7C */ lw     $a0, 0x0($s0)
/* 0A80 */ jalr   $t9
/* 0A84 */ nop
/* 0A88 */ lw     $gp, 0x30($sp)
/* 0A8C */ sw     $zero, 0x0($s0)
/* 0A90 */ lw     $a0, 0x4($s0)
/* 0A94 */ lw     $t9, GOT_dllFree($gp)
/* 0A98 */ jalr   $t9
/* 0A9C */ nop
/* 0AA0 */ lw     $gp, 0x30($sp)
/* 0AA4 */ sw     $zero, 0x4($s0)
/* 0AA8 */ addiu  $t0, $zero, 0x96
/* 0AAC */ sw     $zero, 0xDC($s1)
/* 0AB0 */ sw     $t0, 0xE0($s1)
/* 0AB4 */ lw     $at, GOT_ro($gp)
/* 0AB8 */ addiu  $t6, $zero, 0xA
/* 0ABC */ addiu  $t1, $zero, 0x2
/* 0AC0 */ sh     $zero, 0x16($s0)
/* 0AC4 */ sh     $zero, 0x18($s0)
/* 0AC8 */ sh     $t6, 0x1A($s0)
/* 0ACC */ sh     $t1, 0x1E($s0)
/* 0AD0 */ lwc1   $f4, %lo(ro_C)($at)
/* 0AD4 */ addiu  $v1, $zero, 0x226
/* 0AD8 */ sb     $zero, 0x24($s0)
/* 0ADC */ sh     $v1, 0x20($s0)
/* 0AE0 */ sh     $v1, 0x22($s0)
/* 0AE4 */ swc1   $f4, 0xC($s0)
.LAE8:
/* 0AE8 */ lh     $v0, 0x22($s0)
.LAEC:
/* 0AEC */ beql   $v0, $zero, .LB44
/* 0AF0 */ lh     $v0, 0x20($s0)
/* 0AF4 */ lbu    $t2, 0x26($s0)
/* 0AF8 */ beql   $t2, $zero, .LB44
/* 0AFC */ lh     $v0, 0x20($s0)
/* 0B00 */ lw     $t3, GOT_D_8008C950($gp)
/* 0B04 */ or     $a0, $s1, $zero
/* 0B08 */ or     $a1, $s1, $zero
/* 0B0C */ lbu    $t3, 0x0($t3)
/* 0B10 */ subu   $t4, $v0, $t3
/* 0B14 */ sh     $t4, 0x22($s0)
/* 0B18 */ lh     $t5, 0x22($s0)
/* 0B1C */ bgtzl  $t5, .LB44
/* 0B20 */ lh     $v0, 0x20($s0)
/* 0B24 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0B28 */ lw     $a2, GOT_D_80092A7C($gp)
/* 0B2C */ or     $a3, $zero, $zero
/* 0B30 */ jalr   $t9
/* 0B34 */ lhu    $a2, 0x2($a2)
/* 0B38 */ lw     $gp, 0x30($sp)
/* 0B3C */ sh     $zero, 0x22($s0)
/* 0B40 */ lh     $v0, 0x20($s0)
.LB44:
/* 0B44 */ beqz   $v0, .LB94
/* 0B48 */ nop
/* 0B4C */ lbu    $t9, 0x26($s0)
/* 0B50 */ beqz   $t9, .LB94
/* 0B54 */ nop
/* 0B58 */ lw     $t7, GOT_D_8008C950($gp)
/* 0B5C */ lbu    $t7, 0x0($t7)
/* 0B60 */ subu   $t8, $v0, $t7
/* 0B64 */ sh     $t8, 0x20($s0)
/* 0B68 */ lh     $t0, 0x20($s0)
/* 0B6C */ bgtz   $t0, .LB94
/* 0B70 */ nop
/* 0B74 */ lw     $t9, GOT_mapWarp($gp)
/* 0B78 */ lw     $t6, 0x44($sp)
/* 0B7C */ or     $a1, $zero, $zero
/* 0B80 */ jalr   $t9
/* 0B84 */ lb     $a0, 0x1A($t6)
/* 0B88 */ lw     $gp, 0x30($sp)
/* 0B8C */ sb     $zero, 0x26($s0)
/* 0B90 */ sh     $zero, 0x20($s0)
.LB94:
/* 0B94 */ beqz   $s2, .LBC0
/* 0B98 */ nop
/* 0B9C */ lw     $v0, 0xC8($s2)
/* 0BA0 */ beqz   $v0, .LBC0
/* 0BA4 */ nop
/* 0BA8 */ lbu    $t1, 0x36($s2)
/* 0BAC */ slti   $at, $t1, 0xFF
/* 0BB0 */ beqz   $at, .LBC0
/* 0BB4 */ nop
/* 0BB8 */ b      .LBDC
/* 0BBC */ sb     $zero, 0x36($v0)
.LBC0:
/* 0BC0 */ beql   $s2, $zero, .LBE0
/* 0BC4 */ lh     $t3, 0x0($s1)
/* 0BC8 */ lw     $v0, 0xC8($s2)
/* 0BCC */ addiu  $t2, $zero, 0xFF
/* 0BD0 */ beql   $v0, $zero, .LBE0
/* 0BD4 */ lh     $t3, 0x0($s1)
/* 0BD8 */ sb     $t2, 0x36($v0)
.LBDC:
/* 0BDC */ lh     $t3, 0x0($s1)
.LBE0:
/* 0BE0 */ addiu  $t4, $t3, 0x3E8
/* 0BE4 */ sh     $t4, 0x0($s1)
.LBE8:
/* 0BE8 */ lw     $ra, 0x34($sp)
/* 0BEC */ lw     $s0, 0x24($sp)
/* 0BF0 */ lw     $s1, 0x28($sp)
/* 0BF4 */ lw     $s2, 0x2C($sp)
/* 0BF8 */ jr     $ra
/* 0BFC */ addiu  $sp, $sp, 0x80

# export 2
glabel KP_Transporter_update
/* 0C00 */ lui    $gp, 0x0
/* 0C04 */ ori    $gp, $gp, 0x0
/* 0C08 */ nop
/* 0C0C */ addiu  $sp, $sp, -0x20
/* 0C10 */ sw     $ra, 0x1C($sp)
/* 0C14 */ sw     $gp, 0x18($sp)
/* 0C18 */ or     $a1, $a0, $zero
/* 0C1C */ lw     $v0, 0x4C($a1)
/* 0C20 */ addiu  $at, $zero, -0x1
/* 0C24 */ lh     $a2, 0x20($v0)
/* 0C28 */ beql   $a2, $at, .LC64
/* 0C2C */ lbu    $t8, 0xAF($a1)
/* 0C30 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C34 */ or     $a0, $a2, $zero
/* 0C38 */ sw     $a1, 0x20($sp)
/* 0C3C */ jalr   $t9
/* 0C40 */ nop
/* 0C44 */ lw     $gp, 0x18($sp)
/* 0C48 */ bnez   $v0, .LC60
/* 0C4C */ lw     $a1, 0x20($sp)
/* 0C50 */ lbu    $t6, 0xAF($a1)
/* 0C54 */ ori    $t7, $t6, 0x8
/* 0C58 */ b      .LC70
/* 0C5C */ sb     $t7, 0xAF($a1)
.LC60:
/* 0C60 */ lbu    $t8, 0xAF($a1)
.LC64:
/* 0C64 */ addiu  $at, $zero, -0x9
/* 0C68 */ and    $t9, $t8, $at
/* 0C6C */ sb     $t9, 0xAF($a1)
.LC70:
/* 0C70 */ lw     $t0, 0x74($a1)
/* 0C74 */ beql   $t0, $zero, .LC94
/* 0C78 */ lw     $ra, 0x1C($sp)
/* 0C7C */ lw     $t9, GOT_objUpdateDefPoints($gp)
/* 0C80 */ or     $a0, $a1, $zero
/* 0C84 */ jalr   $t9
/* 0C88 */ nop
/* 0C8C */ lw     $gp, 0x18($sp)
/* 0C90 */ lw     $ra, 0x1C($sp)
.LC94:
/* 0C94 */ addiu  $sp, $sp, 0x20
/* 0C98 */ jr     $ra
/* 0C9C */ nop

# export 3
glabel KP_Transporter_print
/* 0CA0 */ sw     $a0, 0x0($sp)
/* 0CA4 */ sw     $a1, 0x4($sp)
/* 0CA8 */ sw     $a2, 0x8($sp)
/* 0CAC */ sw     $a3, 0xC($sp)
/* 0CB0 */ jr     $ra
/* 0CB4 */ nop

# export 4
glabel KP_Transporter_free
/* 0CB8 */ lui    $gp, 0x0
/* 0CBC */ ori    $gp, $gp, 0x0
/* 0CC0 */ nop
/* 0CC4 */ addiu  $sp, $sp, -0x28
/* 0CC8 */ sw     $ra, 0x1C($sp)
/* 0CCC */ sw     $gp, 0x18($sp)
/* 0CD0 */ sw     $a1, 0x2C($sp)
/* 0CD4 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 0CD8 */ lw     $t6, 0xB8($a0)
/* 0CDC */ lw     $t7, 0x0($t7)
/* 0CE0 */ sw     $t6, 0x24($sp)
/* 0CE4 */ lw     $t8, 0x0($t7)
/* 0CE8 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 0CEC */ jalr   $t9
/* 0CF0 */ nop
/* 0CF4 */ lw     $t0, 0x24($sp)
/* 0CF8 */ lw     $gp, 0x18($sp)
/* 0CFC */ lw     $a0, 0x0($t0)
/* 0D00 */ beql   $a0, $zero, .LD1C
/* 0D04 */ lw     $t1, 0x24($sp)
/* 0D08 */ lw     $t9, GOT_dllFree($gp)
/* 0D0C */ jalr   $t9
/* 0D10 */ nop
/* 0D14 */ lw     $gp, 0x18($sp)
/* 0D18 */ lw     $t1, 0x24($sp)
.LD1C:
/* 0D1C */ lw     $a0, 0x4($t1)
/* 0D20 */ beql   $a0, $zero, .LD3C
/* 0D24 */ lw     $t2, 0x24($sp)
/* 0D28 */ lw     $t9, GOT_dllFree($gp)
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ lw     $gp, 0x18($sp)
/* 0D38 */ lw     $t2, 0x24($sp)
.LD3C:
/* 0D3C */ lw     $a0, 0x8($t2)
/* 0D40 */ beql   $a0, $zero, .LD5C
/* 0D44 */ lw     $ra, 0x1C($sp)
/* 0D48 */ lw     $t9, GOT_dllFree($gp)
/* 0D4C */ jalr   $t9
/* 0D50 */ nop
/* 0D54 */ lw     $gp, 0x18($sp)
/* 0D58 */ lw     $ra, 0x1C($sp)
.LD5C:
/* 0D5C */ addiu  $sp, $sp, 0x28
/* 0D60 */ jr     $ra
/* 0D64 */ nop

# export 5
glabel KP_Transporter_getModelFlags
/* 0D68 */ sw     $a0, 0x0($sp)
/* 0D6C */ or     $v0, $zero, $zero
/* 0D70 */ jr     $ra
/* 0D74 */ nop

# export 6
glabel KP_Transporter_getStateSize
/* 0D78 */ sw     $a0, 0x0($sp)
/* 0D7C */ sw     $a1, 0x4($sp)
/* 0D80 */ addiu  $v0, $zero, 0x28
/* 0D84 */ jr     $ra
/* 0D88 */ nop

# same code as Fall_Ladders_emptySeqCallback: sequence callback that does nothing
glabel KP_Transporter_emptySeqCallback
/* 0D8C */ sw     $a0, 0x0($sp)
/* 0D90 */ sw     $a1, 0x4($sp)
/* 0D94 */ sw     $a2, 0x8($sp)
/* 0D98 */ sw     $a3, 0xC($sp)
/* 0D9C */ or     $v0, $zero, $zero
/* 0DA0 */ jr     $ra
/* 0DA4 */ nop
/* 0DA8 */ nop
/* 0DAC */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3D4CCCCD  # 0.05f
ro_C:
    .word 0x3C23D70A  # 0.01f
