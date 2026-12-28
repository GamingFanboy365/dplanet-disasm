# DLL 335 (id 0x807E): transporter_old (near copy of KP_Transporter that starts by bit 0xFD, range 400; no object definition uses this DLL)
# text 0xB70, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   transporter_old_ctor
dll_dtor   transporter_old_dtor
dll_export transporter_old_setup  # 0
dll_export transporter_old_control  # 1
dll_export transporter_old_update  # 2
dll_export transporter_old_print  # 3
dll_export transporter_old_free  # 4
dll_export transporter_old_getModelFlags  # 5
dll_export transporter_old_getStateSize  # 6
dll_header_end

dll_got
got_import camEnableShakeOffset, 0x10
got_import objGetPlayer, 0x14
got_import vec3fDistanceXZ, 0x18
got_import dllLoad, 0x1C
got_import D_800B4A5E, 0x20
got_import gDLL_animseq, 0x24
got_import D_80092A78, 0x28
got_import bitTableGet, 0x2C
got_import bitTableSet, 0x30
got_import envFxActionStart, 0x34
got_import mathRnd, 0x38
got_import D_8008C950, 0x3C
got_import camGetView, 0x40
got_import sqrtf, 0x44
got_import gDLL_partfx, 0x48
got_import camSetShake, 0x4C
got_import gDLL_amsfx, 0x50
got_import dllFree, 0x54
got_import D_80092A7C, 0x58
got_import mapWarp, 0x5C
got_import gDLL_expgfx, 0x60
dll_gp_relocs
    .word transporter_old_setup
    .word transporter_old_control
    .word transporter_old_free
dll_data_relocs
dll_got_end

dll_text

glabel transporter_old_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel transporter_old_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel transporter_old_setup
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
/* 0088 */ addiu  $t3, $t3, %lo(transporter_old_emptySeqCallback)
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
glabel transporter_old_control
/* 00BC */ lui    $gp, 0x0
/* 00C0 */ ori    $gp, $gp, 0x0
/* 00C4 */ nop
/* 00C8 */ addiu  $sp, $sp, -0x88
/* 00CC */ sw     $s3, 0x34($sp)
/* 00D0 */ or     $s3, $a0, $zero
/* 00D4 */ sw     $ra, 0x3C($sp)
/* 00D8 */ sw     $gp, 0x38($sp)
/* 00DC */ sw     $s2, 0x30($sp)
/* 00E0 */ sw     $s1, 0x2C($sp)
/* 00E4 */ sw     $s0, 0x28($sp)
/* 00E8 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 00EC */ lw     $t6, 0x4C($s3)
/* 00F0 */ lw     $s2, 0xB8($s3)
/* 00F4 */ jalr   $t9
/* 00F8 */ sw     $t6, 0x4C($sp)
/* 00FC */ lw     $gp, 0x38($sp)
/* 0100 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ beqz   $v0, .LA34
/* 0110 */ lw     $gp, 0x38($sp)
/* 0114 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0118 */ addiu  $a0, $v0, 0x18
/* 011C */ addiu  $a1, $s3, 0x18
/* 0120 */ jalr   $t9
/* 0124 */ sw     $v0, 0x7C($sp)
/* 0128 */ lbu    $t7, 0x25($s2)
/* 012C */ lw     $gp, 0x38($sp)
/* 0130 */ bnel   $t7, $zero, .L38C
/* 0134 */ lbu    $v0, 0x24($s2)
/* 0138 */ lbu    $t8, 0x24($s2)
/* 013C */ lui    $at, 0x43C8
/* 0140 */ bnel   $t8, $zero, .L38C
/* 0144 */ lbu    $v0, 0x24($s2)
/* 0148 */ mtc1   $at, $f4
/* 014C */ nop
/* 0150 */ c.lt.s $f0, $f4
/* 0154 */ nop
/* 0158 */ bc1fl  .L38C
/* 015C */ lbu    $v0, 0x24($s2)
/* 0160 */ lw     $t9, 0x8($s2)
/* 0164 */ bnez   $t9, .L188
/* 0168 */ nop
/* 016C */ lw     $t9, GOT_dllLoad($gp)
/* 0170 */ addiu  $a0, $zero, 0x1024
/* 0174 */ addiu  $a1, $zero, 0x1
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $gp, 0x38($sp)
/* 0184 */ sw     $v0, 0x8($s2)
.L188:
/* 0188 */ lw     $t0, GOT_D_800B4A5E($gp)
/* 018C */ lh     $t0, 0x0($t0)
/* 0190 */ bltz   $t0, .L240
/* 0194 */ nop
/* 0198 */ sb     $zero, 0x25($s2)
/* 019C */ lw     $t1, 0x7C($sp)
/* 01A0 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 01A4 */ addiu  $a0, $zero, 0x1
/* 01A8 */ sb     $zero, 0x36($t1)
/* 01AC */ lw     $t2, 0x0($t2)
/* 01B0 */ or     $a1, $s3, $zero
/* 01B4 */ addiu  $a2, $zero, -0x1
/* 01B8 */ lw     $t3, 0x0($t2)
/* 01BC */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lh     $t4, 0x1C($s2)
/* 01CC */ lw     $gp, 0x38($sp)
/* 01D0 */ sw     $t4, 0xDC($s3)
/* 01D4 */ lw     $t5, 0x0($s2)
/* 01D8 */ bnel   $t5, $zero, .L200
/* 01DC */ lw     $t6, 0x4($s2)
/* 01E0 */ lw     $t9, GOT_dllLoad($gp)
/* 01E4 */ addiu  $a0, $zero, 0x1019
/* 01E8 */ addiu  $a1, $zero, 0x1
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $gp, 0x38($sp)
/* 01F8 */ sw     $v0, 0x0($s2)
/* 01FC */ lw     $t6, 0x4($s2)
.L200:
/* 0200 */ bnez   $t6, .L224
/* 0204 */ nop
/* 0208 */ lw     $t9, GOT_dllLoad($gp)
/* 020C */ addiu  $a0, $zero, 0x101A
/* 0210 */ addiu  $a1, $zero, 0x1
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x38($sp)
/* 0220 */ sw     $v0, 0x4($s2)
.L224:
/* 0224 */ lw     $at, GOT_D_80092A78($gp)
/* 0228 */ addiu  $s0, $zero, 0x1
/* 022C */ sb     $s0, 0x24($s2)
/* 0230 */ addiu  $t7, $zero, 0x2
/* 0234 */ sb     $t7, 0x0($at)
/* 0238 */ b      .L320
/* 023C */ sb     $zero, 0x26($s2)
.L240:
/* 0240 */ lw     $t9, GOT_bitTableGet($gp)
/* 0244 */ addiu  $a0, $zero, 0xFD
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ beqz   $v0, .L320
/* 0254 */ lw     $gp, 0x38($sp)
/* 0258 */ lw     $t9, GOT_bitTableSet($gp)
/* 025C */ addiu  $a0, $zero, 0xFD
/* 0260 */ or     $a1, $zero, $zero
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x38($sp)
/* 0270 */ or     $a0, $s3, $zero
/* 0274 */ or     $a1, $s3, $zero
/* 0278 */ lw     $t9, GOT_envFxActionStart($gp)
/* 027C */ addiu  $a2, $zero, 0xBB
/* 0280 */ or     $a3, $zero, $zero
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x38($sp)
/* 0290 */ or     $a0, $zero, $zero
/* 0294 */ or     $a1, $s3, $zero
/* 0298 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 029C */ addiu  $a2, $zero, -0x1
/* 02A0 */ lw     $t8, 0x0($t8)
/* 02A4 */ lw     $t0, 0x0($t8)
/* 02A8 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ lh     $t1, 0x1C($s2)
/* 02B8 */ lw     $gp, 0x38($sp)
/* 02BC */ addiu  $s0, $zero, 0x1
/* 02C0 */ sb     $s0, 0x25($s2)
/* 02C4 */ sw     $t1, 0xDC($s3)
/* 02C8 */ lw     $t2, 0x0($s2)
/* 02CC */ bnel   $t2, $zero, .L2F4
/* 02D0 */ lw     $t3, 0x4($s2)
/* 02D4 */ lw     $t9, GOT_dllLoad($gp)
/* 02D8 */ addiu  $a0, $zero, 0x1019
/* 02DC */ andi   $a1, $s0, 0xFFFF
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lw     $gp, 0x38($sp)
/* 02EC */ sw     $v0, 0x0($s2)
/* 02F0 */ lw     $t3, 0x4($s2)
.L2F4:
/* 02F4 */ bnel   $t3, $zero, .L31C
/* 02F8 */ sb     $s0, 0x24($s2)
/* 02FC */ lw     $t9, GOT_dllLoad($gp)
/* 0300 */ addiu  $a0, $zero, 0x101A
/* 0304 */ andi   $a1, $s0, 0xFFFF
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x38($sp)
/* 0314 */ sw     $v0, 0x4($s2)
/* 0318 */ sb     $s0, 0x24($s2)
.L31C:
/* 031C */ sb     $s0, 0x26($s2)
.L320:
/* 0320 */ lw     $t9, GOT_mathRnd($gp)
/* 0324 */ or     $a0, $zero, $zero
/* 0328 */ addiu  $a1, $zero, 0x28
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ bnez   $v0, .L388
/* 0338 */ lw     $gp, 0x38($sp)
/* 033C */ lw     $t9, GOT_mathRnd($gp)
/* 0340 */ or     $a0, $zero, $zero
/* 0344 */ addiu  $a1, $zero, 0x5
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ addiu  $t4, $zero, -0x1
/* 0354 */ sw     $t4, 0x10($sp)
/* 0358 */ sw     $zero, 0x14($sp)
/* 035C */ lw     $t5, 0x8($s2)
/* 0360 */ lw     $gp, 0x38($sp)
/* 0364 */ or     $a0, $s3, $zero
/* 0368 */ lw     $t6, 0x0($t5)
/* 036C */ or     $a1, $v0, $zero
/* 0370 */ or     $a2, $zero, $zero
/* 0374 */ lw     $t9, 0x4($t6)
/* 0378 */ addiu  $a3, $zero, 0x1
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ lw     $gp, 0x38($sp)
.L388:
/* 0388 */ lbu    $v0, 0x24($s2)
.L38C:
/* 038C */ beqz   $v0, .L738
/* 0390 */ nop
/* 0394 */ lw     $t7, 0xDC($s3)
/* 0398 */ blez   $t7, .L738
/* 039C */ nop
/* 03A0 */ lw     $t0, GOT_D_8008C950($gp)
/* 03A4 */ lh     $t8, 0x16($s2)
/* 03A8 */ lw     $t3, GOT_D_8008C950($gp)
/* 03AC */ lbu    $t0, 0x0($t0)
/* 03B0 */ lh     $t2, 0x18($s2)
/* 03B4 */ addiu  $t6, $zero, -0x1
/* 03B8 */ subu   $t1, $t8, $t0
/* 03BC */ sh     $t1, 0x16($s2)
/* 03C0 */ lbu    $t3, 0x0($t3)
/* 03C4 */ lh     $t5, 0x16($s2)
/* 03C8 */ subu   $t4, $t2, $t3
/* 03CC */ bgtz   $t5, .L40C
/* 03D0 */ sh     $t4, 0x18($s2)
/* 03D4 */ sw     $t6, 0x10($sp)
/* 03D8 */ sw     $zero, 0x14($sp)
/* 03DC */ lw     $t9, 0x0($s2)
/* 03E0 */ or     $a0, $s3, $zero
/* 03E4 */ or     $a1, $zero, $zero
/* 03E8 */ lw     $t7, 0x0($t9)
/* 03EC */ or     $a2, $zero, $zero
/* 03F0 */ addiu  $a3, $zero, 0x1
/* 03F4 */ lw     $t9, 0x4($t7)
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lh     $t8, 0x10($s2)
/* 0404 */ lw     $gp, 0x38($sp)
/* 0408 */ sh     $t8, 0x16($s2)
.L40C:
/* 040C */ lbu    $t0, 0x25($s2)
/* 0410 */ beqz   $t0, .L460
/* 0414 */ nop
/* 0418 */ lh     $t1, 0x18($s2)
/* 041C */ addiu  $t2, $zero, -0x1
/* 0420 */ bgtz   $t1, .L460
/* 0424 */ nop
/* 0428 */ sw     $t2, 0x10($sp)
/* 042C */ sw     $zero, 0x14($sp)
/* 0430 */ lw     $t3, 0x4($s2)
/* 0434 */ or     $a0, $s3, $zero
/* 0438 */ or     $a1, $zero, $zero
/* 043C */ lw     $t4, 0x0($t3)
/* 0440 */ or     $a2, $zero, $zero
/* 0444 */ addiu  $a3, $zero, 0x1
/* 0448 */ lw     $t9, 0x4($t4)
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lh     $t5, 0x12($s2)
/* 0458 */ lw     $gp, 0x38($sp)
/* 045C */ sh     $t5, 0x18($s2)
.L460:
/* 0460 */ lw     $t9, GOT_camGetView($gp)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lwc1   $f6, 0x18($s3)
/* 0470 */ lwc1   $f8, 0x44($v0)
/* 0474 */ lw     $gp, 0x38($sp)
/* 0478 */ sub.s  $f10, $f6, $f8
/* 047C */ lw     $t9, GOT_sqrtf($gp)
/* 0480 */ swc1   $f10, 0x70($sp)
/* 0484 */ lwc1   $f4, 0x48($v0)
/* 0488 */ lwc1   $f18, 0x1C($s3)
/* 048C */ sub.s  $f6, $f18, $f4
/* 0490 */ lwc1   $f4, 0x70($sp)
/* 0494 */ swc1   $f6, 0x74($sp)
/* 0498 */ lwc1   $f10, 0x4C($v0)
/* 049C */ lwc1   $f8, 0x20($s3)
/* 04A0 */ mul.s  $f6, $f4, $f4
/* 04A4 */ sub.s  $f18, $f8, $f10
/* 04A8 */ lwc1   $f8, 0x74($sp)
/* 04AC */ mul.s  $f10, $f8, $f8
/* 04B0 */ swc1   $f18, 0x78($sp)
/* 04B4 */ lwc1   $f4, 0x78($sp)
/* 04B8 */ mul.s  $f8, $f4, $f4
/* 04BC */ add.s  $f18, $f6, $f10
/* 04C0 */ jalr   $t9
/* 04C4 */ add.s  $f12, $f8, $f18
/* 04C8 */ mtc1   $zero, $f6
/* 04CC */ lw     $gp, 0x38($sp)
/* 04D0 */ lwc1   $f2, 0x70($sp)
/* 04D4 */ c.eq.s $f0, $f6
/* 04D8 */ nop
/* 04DC */ bc1tl  .L51C
/* 04E0 */ lw     $v1, 0x7C($sp)
/* 04E4 */ div.s  $f2, $f2, $f0
/* 04E8 */ lwc1   $f12, 0x74($sp)
/* 04EC */ lwc1   $f14, 0x78($sp)
/* 04F0 */ lui    $at, 0x41A0
/* 04F4 */ mtc1   $at, $f16
/* 04F8 */ div.s  $f12, $f12, $f0
/* 04FC */ mul.s  $f2, $f2, $f16
/* 0500 */ swc1   $f2, 0x70($sp)
/* 0504 */ div.s  $f14, $f14, $f0
/* 0508 */ mul.s  $f12, $f12, $f16
/* 050C */ swc1   $f12, 0x74($sp)
/* 0510 */ mul.s  $f14, $f14, $f16
/* 0514 */ swc1   $f14, 0x78($sp)
/* 0518 */ lw     $v1, 0x7C($sp)
.L51C:
/* 051C */ lui    $at, 0x3F80
/* 0520 */ mtc1   $at, $f0
/* 0524 */ lwc1   $f10, 0x18($v1)
/* 0528 */ swc1   $f10, 0x5C($sp)
/* 052C */ lwc1   $f4, 0x1C($v1)
/* 0530 */ swc1   $f4, 0x60($sp)
/* 0534 */ lwc1   $f8, 0x20($v1)
/* 0538 */ sh     $zero, 0x50($sp)
/* 053C */ sh     $zero, 0x54($sp)
/* 0540 */ sh     $zero, 0x52($sp)
/* 0544 */ swc1   $f0, 0x58($sp)
/* 0548 */ swc1   $f8, 0x64($sp)
/* 054C */ lw     $v0, 0xE0($s3)
/* 0550 */ bgtz   $v0, .L68C
/* 0554 */ nop
/* 0558 */ lbu    $v0, 0x25($s2)
/* 055C */ beqz   $v0, .L604
/* 0560 */ nop
/* 0564 */ lh     $t6, 0x14($s2)
/* 0568 */ or     $s0, $zero, $zero
/* 056C */ blez   $t6, .L5C4
/* 0570 */ nop
/* 0574 */ lw     $s1, GOT_gDLL_partfx($gp)
.L578:
/* 0578 */ lw     $t8, 0x0($s1)
/* 057C */ addiu  $t7, $zero, -0x1
/* 0580 */ sw     $t7, 0x10($sp)
/* 0584 */ sw     $zero, 0x14($sp)
/* 0588 */ lw     $t0, 0x0($t8)
/* 058C */ or     $a0, $s3, $zero
/* 0590 */ addiu  $a1, $zero, 0x79
/* 0594 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0598 */ addiu  $a2, $sp, 0x50
/* 059C */ addiu  $a3, $zero, 0x1
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ lh     $t3, 0x14($s2)
/* 05AC */ addiu  $s0, $s0, 0x1
/* 05B0 */ sll    $t1, $s0, 16
/* 05B4 */ sra    $s0, $t1, 16
/* 05B8 */ slt    $at, $s0, $t3
/* 05BC */ bnez   $at, .L578
/* 05C0 */ lw     $gp, 0x38($sp)
.L5C4:
/* 05C4 */ lw     $t9, GOT_mathRnd($gp)
/* 05C8 */ or     $a0, $zero, $zero
/* 05CC */ addiu  $a1, $zero, 0xA
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $gp, 0x38($sp)
/* 05DC */ mtc1   $v0, $f18
/* 05E0 */ lw     $at, GOT_ro($gp)
/* 05E4 */ cvt.s.w $f6, $f18
/* 05E8 */ lw     $t9, GOT_camSetShake($gp)
/* 05EC */ lwc1   $f10, %lo(ro_4)($at)
/* 05F0 */ mul.s  $f12, $f6, $f10
/* 05F4 */ jalr   $t9
/* 05F8 */ nop
/* 05FC */ b      .L658
/* 0600 */ lw     $gp, 0x38($sp)
.L604:
/* 0604 */ bnel   $v0, $zero, .L65C
/* 0608 */ lwc1   $f6, 0x70($sp)
/* 060C */ lw     $t4, 0xDC($s3)
/* 0610 */ slti   $at, $t4, 0xC8
/* 0614 */ beql   $at, $zero, .L65C
/* 0618 */ lwc1   $f6, 0x70($sp)
/* 061C */ lw     $t9, GOT_mathRnd($gp)
/* 0620 */ or     $a0, $zero, $zero
/* 0624 */ addiu  $a1, $zero, 0xA
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ lw     $gp, 0x38($sp)
/* 0634 */ mtc1   $v0, $f4
/* 0638 */ lw     $at, GOT_ro($gp)
/* 063C */ cvt.s.w $f8, $f4
/* 0640 */ lw     $t9, GOT_camSetShake($gp)
/* 0644 */ lwc1   $f18, %lo(ro_8)($at)
/* 0648 */ mul.s  $f12, $f8, $f18
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lw     $gp, 0x38($sp)
.L658:
/* 0658 */ lwc1   $f6, 0x70($sp)
.L65C:
/* 065C */ lwc1   $f10, 0x18($s3)
/* 0660 */ lwc1   $f8, 0x74($sp)
/* 0664 */ add.s  $f4, $f6, $f10
/* 0668 */ lwc1   $f10, 0x78($sp)
/* 066C */ swc1   $f4, 0x5C($sp)
/* 0670 */ lwc1   $f18, 0x1C($s3)
/* 0674 */ add.s  $f6, $f8, $f18
/* 0678 */ swc1   $f6, 0x60($sp)
/* 067C */ lwc1   $f4, 0x20($s3)
/* 0680 */ add.s  $f8, $f10, $f4
/* 0684 */ b      .L720
/* 0688 */ swc1   $f8, 0x64($sp)
.L68C:
/* 068C */ lw     $t5, GOT_D_8008C950($gp)
/* 0690 */ lbu    $t5, 0x0($t5)
/* 0694 */ subu   $t6, $v0, $t5
/* 0698 */ bgtz   $t6, .L720
/* 069C */ sw     $t6, 0xE0($s3)
/* 06A0 */ lbu    $t8, 0x25($s2)
/* 06A4 */ bnez   $t8, .L720
/* 06A8 */ nop
/* 06AC */ lwc1   $f18, 0x18($v1)
/* 06B0 */ lw     $t9, GOT_camSetShake($gp)
/* 06B4 */ lui    $at, 0x4100
/* 06B8 */ swc1   $f18, 0x5C($sp)
/* 06BC */ lwc1   $f6, 0x1C($v1)
/* 06C0 */ mtc1   $at, $f12
/* 06C4 */ swc1   $f6, 0x60($sp)
/* 06C8 */ lwc1   $f10, 0x20($v1)
/* 06CC */ swc1   $f0, 0x58($sp)
/* 06D0 */ sh     $zero, 0x50($sp)
/* 06D4 */ sh     $zero, 0x54($sp)
/* 06D8 */ sh     $zero, 0x52($sp)
/* 06DC */ jalr   $t9
/* 06E0 */ swc1   $f10, 0x64($sp)
/* 06E4 */ lw     $gp, 0x38($sp)
/* 06E8 */ addiu  $t0, $zero, -0x1
/* 06EC */ sw     $t0, 0x10($sp)
/* 06F0 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 06F4 */ sw     $zero, 0x14($sp)
/* 06F8 */ or     $a0, $s3, $zero
/* 06FC */ lw     $t9, 0x0($s1)
/* 0700 */ addiu  $a1, $zero, 0x75
/* 0704 */ addiu  $a2, $sp, 0x50
/* 0708 */ lw     $t1, 0x0($t9)
/* 070C */ addiu  $a3, $zero, 0x1
/* 0710 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0714 */ jalr   $t9
/* 0718 */ nop
/* 071C */ lw     $gp, 0x38($sp)
.L720:
/* 0720 */ lw     $t3, GOT_D_8008C950($gp)
/* 0724 */ lw     $t2, 0xDC($s3)
/* 0728 */ lbu    $t3, 0x0($t3)
/* 072C */ subu   $t4, $t2, $t3
/* 0730 */ b      .L928
/* 0734 */ sw     $t4, 0xDC($s3)
.L738:
/* 0738 */ beql   $v0, $zero, .L92C
/* 073C */ lh     $v0, 0x22($s2)
/* 0740 */ lw     $t5, 0xDC($s3)
/* 0744 */ lw     $t6, 0x7C($sp)
/* 0748 */ bgtzl  $t5, .L92C
/* 074C */ lh     $v0, 0x22($s2)
/* 0750 */ lwc1   $f4, 0x18($t6)
/* 0754 */ lui    $at, 0x3F80
/* 0758 */ mtc1   $at, $f0
/* 075C */ swc1   $f4, 0x5C($sp)
/* 0760 */ lwc1   $f8, 0x1C($t6)
/* 0764 */ swc1   $f8, 0x60($sp)
/* 0768 */ lwc1   $f18, 0x20($t6)
/* 076C */ sh     $zero, 0x50($sp)
/* 0770 */ sh     $zero, 0x54($sp)
/* 0774 */ sh     $zero, 0x52($sp)
/* 0778 */ swc1   $f0, 0x58($sp)
/* 077C */ swc1   $f18, 0x64($sp)
/* 0780 */ lbu    $t7, 0x25($s2)
/* 0784 */ beqz   $t7, .L830
/* 0788 */ nop
/* 078C */ lw     $t9, GOT_camSetShake($gp)
/* 0790 */ lui    $at, 0x4100
/* 0794 */ mtc1   $at, $f12
/* 0798 */ jalr   $t9
/* 079C */ nop
/* 07A0 */ lw     $gp, 0x38($sp)
/* 07A4 */ addiu  $t8, $zero, -0x1
/* 07A8 */ sw     $t8, 0x10($sp)
/* 07AC */ lw     $s1, GOT_gDLL_partfx($gp)
/* 07B0 */ sw     $zero, 0x14($sp)
/* 07B4 */ or     $a0, $s3, $zero
/* 07B8 */ lw     $t0, 0x0($s1)
/* 07BC */ addiu  $a1, $zero, 0x75
/* 07C0 */ addiu  $a2, $sp, 0x50
/* 07C4 */ lw     $t1, 0x0($t0)
/* 07C8 */ addiu  $a3, $zero, 0x1
/* 07CC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ lw     $gp, 0x38($sp)
/* 07DC */ or     $s0, $zero, $zero
.L7E0:
/* 07E0 */ lw     $t3, 0x0($s1)
/* 07E4 */ addiu  $t2, $zero, -0x1
/* 07E8 */ sw     $t2, 0x10($sp)
/* 07EC */ sw     $zero, 0x14($sp)
/* 07F0 */ lw     $t4, 0x0($t3)
/* 07F4 */ lw     $a0, 0x7C($sp)
/* 07F8 */ addiu  $a1, $zero, 0x77
/* 07FC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0800 */ or     $a2, $zero, $zero
/* 0804 */ or     $a3, $zero, $zero
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ addiu  $s0, $s0, 0x1
/* 0814 */ sll    $t5, $s0, 16
/* 0818 */ sra    $s0, $t5, 16
/* 081C */ slti   $at, $s0, 0x50
/* 0820 */ bnez   $at, .L7E0
/* 0824 */ lw     $gp, 0x38($sp)
/* 0828 */ b      .L8B8
/* 082C */ nop
.L830:
/* 0830 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0834 */ sw     $zero, 0x10($sp)
/* 0838 */ sw     $zero, 0x14($sp)
/* 083C */ lw     $t7, 0x0($t7)
/* 0840 */ sw     $zero, 0x18($sp)
/* 0844 */ or     $a0, $zero, $zero
/* 0848 */ lw     $t8, 0x0($t7)
/* 084C */ addiu  $a1, $zero, 0x9B
/* 0850 */ addiu  $a2, $zero, 0x7F
/* 0854 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0858 */ or     $a3, $zero, $zero
/* 085C */ jalr   $t9
/* 0860 */ nop
/* 0864 */ lw     $gp, 0x38($sp)
/* 0868 */ or     $s0, $zero, $zero
/* 086C */ lw     $s1, GOT_gDLL_partfx($gp)
.L870:
/* 0870 */ lw     $t1, 0x0($s1)
/* 0874 */ addiu  $t0, $zero, -0x1
/* 0878 */ sw     $t0, 0x10($sp)
/* 087C */ sw     $zero, 0x14($sp)
/* 0880 */ lw     $t2, 0x0($t1)
/* 0884 */ or     $a0, $s3, $zero
/* 0888 */ addiu  $a1, $zero, 0x7A
/* 088C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0890 */ or     $a2, $zero, $zero
/* 0894 */ or     $a3, $zero, $zero
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ addiu  $s0, $s0, 0x1
/* 08A4 */ sll    $t3, $s0, 16
/* 08A8 */ sra    $s0, $t3, 16
/* 08AC */ slti   $at, $s0, 0x64
/* 08B0 */ bnez   $at, .L870
/* 08B4 */ lw     $gp, 0x38($sp)
.L8B8:
/* 08B8 */ lw     $t9, GOT_dllFree($gp)
/* 08BC */ lw     $a0, 0x0($s2)
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ lw     $gp, 0x38($sp)
/* 08CC */ sw     $zero, 0x0($s2)
/* 08D0 */ lw     $a0, 0x4($s2)
/* 08D4 */ lw     $t9, GOT_dllFree($gp)
/* 08D8 */ jalr   $t9
/* 08DC */ nop
/* 08E0 */ lw     $gp, 0x38($sp)
/* 08E4 */ sw     $zero, 0x4($s2)
/* 08E8 */ addiu  $t5, $zero, 0x96
/* 08EC */ sw     $zero, 0xDC($s3)
/* 08F0 */ sw     $t5, 0xE0($s3)
/* 08F4 */ lw     $at, GOT_ro($gp)
/* 08F8 */ addiu  $t6, $zero, 0xA
/* 08FC */ addiu  $t7, $zero, 0x2
/* 0900 */ sh     $zero, 0x16($s2)
/* 0904 */ sh     $zero, 0x18($s2)
/* 0908 */ sh     $t6, 0x1A($s2)
/* 090C */ sh     $t7, 0x1E($s2)
/* 0910 */ lwc1   $f6, %lo(ro_C)($at)
/* 0914 */ addiu  $v1, $zero, 0x226
/* 0918 */ sb     $zero, 0x24($s2)
/* 091C */ sh     $v1, 0x20($s2)
/* 0920 */ sh     $v1, 0x22($s2)
/* 0924 */ swc1   $f6, 0xC($s2)
.L928:
/* 0928 */ lh     $v0, 0x22($s2)
.L92C:
/* 092C */ lw     $v1, 0x7C($sp)
/* 0930 */ beql   $v0, $zero, .L98C
/* 0934 */ lh     $v0, 0x20($s2)
/* 0938 */ lbu    $t8, 0x26($s2)
/* 093C */ beql   $t8, $zero, .L98C
/* 0940 */ lh     $v0, 0x20($s2)
/* 0944 */ lw     $t0, GOT_D_8008C950($gp)
/* 0948 */ or     $a0, $s3, $zero
/* 094C */ or     $a1, $s3, $zero
/* 0950 */ lbu    $t0, 0x0($t0)
/* 0954 */ subu   $t1, $v0, $t0
/* 0958 */ sh     $t1, 0x22($s2)
/* 095C */ lh     $t2, 0x22($s2)
/* 0960 */ bgtzl  $t2, .L98C
/* 0964 */ lh     $v0, 0x20($s2)
/* 0968 */ lw     $t9, GOT_envFxActionStart($gp)
/* 096C */ lw     $a2, GOT_D_80092A7C($gp)
/* 0970 */ or     $a3, $zero, $zero
/* 0974 */ jalr   $t9
/* 0978 */ lhu    $a2, 0x2($a2)
/* 097C */ lw     $gp, 0x38($sp)
/* 0980 */ sh     $zero, 0x22($s2)
/* 0984 */ lw     $v1, 0x7C($sp)
/* 0988 */ lh     $v0, 0x20($s2)
.L98C:
/* 098C */ beqz   $v0, .L9E0
/* 0990 */ nop
/* 0994 */ lbu    $t9, 0x26($s2)
/* 0998 */ beqz   $t9, .L9E0
/* 099C */ nop
/* 09A0 */ lw     $t3, GOT_D_8008C950($gp)
/* 09A4 */ lbu    $t3, 0x0($t3)
/* 09A8 */ subu   $t4, $v0, $t3
/* 09AC */ sh     $t4, 0x20($s2)
/* 09B0 */ lh     $t5, 0x20($s2)
/* 09B4 */ bgtz   $t5, .L9E0
/* 09B8 */ nop
/* 09BC */ lw     $t9, GOT_mapWarp($gp)
/* 09C0 */ lw     $t6, 0x4C($sp)
/* 09C4 */ or     $a1, $zero, $zero
/* 09C8 */ jalr   $t9
/* 09CC */ lb     $a0, 0x1A($t6)
/* 09D0 */ lw     $gp, 0x38($sp)
/* 09D4 */ sb     $zero, 0x26($s2)
/* 09D8 */ sh     $zero, 0x20($s2)
/* 09DC */ lw     $v1, 0x7C($sp)
.L9E0:
/* 09E0 */ beqz   $v1, .LA0C
/* 09E4 */ nop
/* 09E8 */ lw     $v0, 0xC8($v1)
/* 09EC */ beqz   $v0, .LA0C
/* 09F0 */ nop
/* 09F4 */ lbu    $t7, 0x36($v1)
/* 09F8 */ slti   $at, $t7, 0xFF
/* 09FC */ beqz   $at, .LA0C
/* 0A00 */ nop
/* 0A04 */ b      .LA28
/* 0A08 */ sb     $zero, 0x36($v0)
.LA0C:
/* 0A0C */ beql   $v1, $zero, .LA2C
/* 0A10 */ lh     $t0, 0x0($s3)
/* 0A14 */ lw     $v0, 0xC8($v1)
/* 0A18 */ addiu  $t8, $zero, 0xFF
/* 0A1C */ beql   $v0, $zero, .LA2C
/* 0A20 */ lh     $t0, 0x0($s3)
/* 0A24 */ sb     $t8, 0x36($v0)
.LA28:
/* 0A28 */ lh     $t0, 0x0($s3)
.LA2C:
/* 0A2C */ addiu  $t1, $t0, 0x3E8
/* 0A30 */ sh     $t1, 0x0($s3)
.LA34:
/* 0A34 */ lw     $ra, 0x3C($sp)
/* 0A38 */ lw     $s0, 0x28($sp)
/* 0A3C */ lw     $s1, 0x2C($sp)
/* 0A40 */ lw     $s2, 0x30($sp)
/* 0A44 */ lw     $s3, 0x34($sp)
/* 0A48 */ jr     $ra
/* 0A4C */ addiu  $sp, $sp, 0x88

# export 2
glabel transporter_old_update
/* 0A50 */ sw     $a0, 0x0($sp)
/* 0A54 */ jr     $ra
/* 0A58 */ nop

# export 3
glabel transporter_old_print
/* 0A5C */ sw     $a0, 0x0($sp)
/* 0A60 */ sw     $a1, 0x4($sp)
/* 0A64 */ sw     $a2, 0x8($sp)
/* 0A68 */ sw     $a3, 0xC($sp)
/* 0A6C */ jr     $ra
/* 0A70 */ nop

# export 4
glabel transporter_old_free
/* 0A74 */ lui    $gp, 0x0
/* 0A78 */ ori    $gp, $gp, 0x0
/* 0A7C */ nop
/* 0A80 */ addiu  $sp, $sp, -0x28
/* 0A84 */ sw     $ra, 0x1C($sp)
/* 0A88 */ sw     $gp, 0x18($sp)
/* 0A8C */ sw     $a1, 0x2C($sp)
/* 0A90 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 0A94 */ lw     $t6, 0xB8($a0)
/* 0A98 */ lw     $t7, 0x0($t7)
/* 0A9C */ sw     $t6, 0x24($sp)
/* 0AA0 */ lw     $t8, 0x0($t7)
/* 0AA4 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 0AA8 */ jalr   $t9
/* 0AAC */ nop
/* 0AB0 */ lw     $t0, 0x24($sp)
/* 0AB4 */ lw     $gp, 0x18($sp)
/* 0AB8 */ lw     $a0, 0x0($t0)
/* 0ABC */ beql   $a0, $zero, .LAD8
/* 0AC0 */ lw     $t1, 0x24($sp)
/* 0AC4 */ lw     $t9, GOT_dllFree($gp)
/* 0AC8 */ jalr   $t9
/* 0ACC */ nop
/* 0AD0 */ lw     $gp, 0x18($sp)
/* 0AD4 */ lw     $t1, 0x24($sp)
.LAD8:
/* 0AD8 */ lw     $a0, 0x4($t1)
/* 0ADC */ beql   $a0, $zero, .LAF8
/* 0AE0 */ lw     $t2, 0x24($sp)
/* 0AE4 */ lw     $t9, GOT_dllFree($gp)
/* 0AE8 */ jalr   $t9
/* 0AEC */ nop
/* 0AF0 */ lw     $gp, 0x18($sp)
/* 0AF4 */ lw     $t2, 0x24($sp)
.LAF8:
/* 0AF8 */ lw     $a0, 0x8($t2)
/* 0AFC */ beql   $a0, $zero, .LB18
/* 0B00 */ lw     $ra, 0x1C($sp)
/* 0B04 */ lw     $t9, GOT_dllFree($gp)
/* 0B08 */ jalr   $t9
/* 0B0C */ nop
/* 0B10 */ lw     $gp, 0x18($sp)
/* 0B14 */ lw     $ra, 0x1C($sp)
.LB18:
/* 0B18 */ addiu  $sp, $sp, 0x28
/* 0B1C */ jr     $ra
/* 0B20 */ nop

# export 5
glabel transporter_old_getModelFlags
/* 0B24 */ sw     $a0, 0x0($sp)
/* 0B28 */ or     $v0, $zero, $zero
/* 0B2C */ jr     $ra
/* 0B30 */ nop

# export 6
glabel transporter_old_getStateSize
/* 0B34 */ sw     $a0, 0x0($sp)
/* 0B38 */ sw     $a1, 0x4($sp)
/* 0B3C */ addiu  $v0, $zero, 0x28
/* 0B40 */ jr     $ra
/* 0B44 */ nop

# sequence callback that does nothing
glabel transporter_old_emptySeqCallback
/* 0B48 */ sw     $a0, 0x0($sp)
/* 0B4C */ sw     $a1, 0x4($sp)
/* 0B50 */ sw     $a2, 0x8($sp)
/* 0B54 */ sw     $a3, 0xC($sp)
/* 0B58 */ or     $v0, $zero, $zero
/* 0B5C */ jr     $ra
/* 0B60 */ nop
/* 0B64 */ nop
/* 0B68 */ nop
/* 0B6C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3D4CCCCD  # 0.05f
ro_C:
    .word 0x3C23D70A  # 0.01f
