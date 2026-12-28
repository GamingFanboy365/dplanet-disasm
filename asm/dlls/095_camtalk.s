# DLL 95 (id 0x5F): camtalk (camera mode: side view of the player and a second object)
# text 0x5A0, rodata 0x30, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camtalk_ctor
dll_dtor   camtalk_dtor
dll_export camTalkStart  # 0
dll_export camTalkUpdate  # 1
dll_export camTalkEnd  # 2
dll_export camTalkEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import gDLL_camcontrol, 0x14
got_import mathRnd, 0x18
got_import arctan2f, 0x1C
got_import sqrtf, 0x20
got_import sinCosF_A, 0x24
got_import sinCosF_B, 0x28
got_import mmFree, 0x2C
dll_gp_relocs
    .word camTalkStart
    .word camTalkUpdate
    .word camTalkEnd
dll_data_relocs
dll_got_end

dll_text

glabel camtalk_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camtalk_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Chooses side and distance for a view of two objects.
# export 0
glabel camTalkStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x50
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x50($sp)
/* 0034 */ sw     $a1, 0x54($sp)
/* 0038 */ or     $a3, $a2, $zero
/* 003C */ lw     $t9, GOT_mmAlloc($gp)
/* 0040 */ addiu  $a0, $zero, 0x20
/* 0044 */ addiu  $a1, $zero, 0xF
/* 0048 */ or     $a2, $zero, $zero
/* 004C */ sw     $a3, 0x58($sp)
/* 0050 */ jalr   $t9
/* 0054 */ sw     $zero, 0x20($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $a3, 0x58($sp)
/* 0060 */ lw     $t0, 0x20($sp)
/* 0064 */ lw     $a2, GOT_bss($gp)
/* 0068 */ addiu  $a2, $a2, %lo(bss_0)
/* 006C */ beqz   $a3, .L9C
/* 0070 */ sw     $v0, 0x0($a2)
/* 0074 */ lwc1   $f4, 0x0($a3)
/* 0078 */ swc1   $f4, 0x0($v0)
/* 007C */ lw     $t7, 0x0($a2)
/* 0080 */ lwc1   $f6, 0x4($a3)
/* 0084 */ swc1   $f6, 0x4($t7)
/* 0088 */ lw     $t8, 0x0($a2)
/* 008C */ lwc1   $f8, 0x8($a3)
/* 0090 */ swc1   $f8, 0x8($t8)
/* 0094 */ b      .L11C
/* 0098 */ lbu    $t0, 0xC($a3)
.L9C:
/* 009C */ lw     $t9, GOT_gDLL_camcontrol($gp)
/* 00A0 */ sw     $t0, 0x20($sp)
/* 00A4 */ lw     $t9, 0x0($t9)
/* 00A8 */ lw     $t2, 0x0($t9)
/* 00AC */ lw     $t9, 0x3C($t2)  # gDLL_camcontrol[14]
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $t0, 0x20($sp)
/* 00C0 */ lw     $a2, GOT_bss($gp)
/* 00C4 */ bnez   $v0, .LEC
/* 00C8 */ addiu  $a2, $a2, %lo(bss_0)
/* 00CC */ mtc1   $zero, $f0
/* 00D0 */ lw     $t3, 0x0($a2)
/* 00D4 */ swc1   $f0, 0x0($t3)
/* 00D8 */ lw     $t4, 0x0($a2)
/* 00DC */ swc1   $f0, 0x4($t4)
/* 00E0 */ lw     $t5, 0x0($a2)
/* 00E4 */ b      .L310
/* 00E8 */ swc1   $f0, 0x8($t5)
.LEC:
/* 00EC */ lw     $v1, 0x74($v0)
/* 00F0 */ beql   $v1, $zero, .L314
/* 00F4 */ lw     $ra, 0x1C($sp)
/* 00F8 */ lwc1   $f10, 0x0($v1)
/* 00FC */ lw     $t6, 0x0($a2)
/* 0100 */ swc1   $f10, 0x0($t6)
/* 0104 */ lw     $t7, 0x0($a2)
/* 0108 */ lwc1   $f16, 0x4($v1)
/* 010C */ swc1   $f16, 0x4($t7)
/* 0110 */ lw     $t8, 0x0($a2)
/* 0114 */ lwc1   $f18, 0x8($v1)
/* 0118 */ swc1   $f18, 0x8($t8)
.L11C:
/* 011C */ addiu  $at, $zero, 0x4
/* 0120 */ bne    $t0, $at, .L14C
/* 0124 */ nop
/* 0128 */ lw     $t9, GOT_mathRnd($gp)
/* 012C */ or     $a0, $zero, $zero
/* 0130 */ addiu  $a1, $zero, 0x3
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ or     $t0, $v0, $zero
/* 0144 */ lw     $a2, GOT_bss($gp)
/* 0148 */ addiu  $a2, $a2, %lo(bss_0)
.L14C:
/* 014C */ beqz   $t0, .L180
/* 0150 */ lui    $at, 0x41A0
/* 0154 */ addiu  $at, $zero, 0x1
/* 0158 */ beq    $t0, $at, .L190
/* 015C */ addiu  $at, $zero, 0x2
/* 0160 */ beq    $t0, $at, .L1A4
/* 0164 */ addiu  $at, $zero, 0x3
/* 0168 */ beq    $t0, $at, .L1B8
/* 016C */ lui    $at, 0x41A0
/* 0170 */ mtc1   $at, $f4
/* 0174 */ lw     $t2, 0x0($a2)
/* 0178 */ b      .L1C8
/* 017C */ swc1   $f4, 0x10($t2)
.L180:
/* 0180 */ mtc1   $at, $f6
/* 0184 */ lw     $t9, 0x0($a2)
/* 0188 */ b      .L1C8
/* 018C */ swc1   $f6, 0x10($t9)
.L190:
/* 0190 */ lui    $at, 0x40A0
/* 0194 */ mtc1   $at, $f8
/* 0198 */ lw     $t3, 0x0($a2)
/* 019C */ b      .L1C8
/* 01A0 */ swc1   $f8, 0x10($t3)
.L1A4:
/* 01A4 */ lui    $at, 0x4220
/* 01A8 */ mtc1   $at, $f10
/* 01AC */ lw     $t4, 0x0($a2)
/* 01B0 */ b      .L1C8
/* 01B4 */ swc1   $f10, 0x10($t4)
.L1B8:
/* 01B8 */ lui    $at, 0x3F80
/* 01BC */ mtc1   $at, $f16
/* 01C0 */ lw     $t5, 0x0($a2)
/* 01C4 */ swc1   $f16, 0x10($t5)
.L1C8:
/* 01C8 */ lw     $t6, 0x0($a2)
/* 01CC */ mtc1   $zero, $f0
/* 01D0 */ addiu  $a0, $zero, 0x2000
/* 01D4 */ sw     $t0, 0x1C($t6)
/* 01D8 */ lw     $t7, 0x0($a2)
/* 01DC */ addiu  $a1, $zero, 0x2C00
/* 01E0 */ swc1   $f0, 0x14($t7)
/* 01E4 */ lw     $t9, GOT_mathRnd($gp)
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x18($sp)
/* 01F4 */ lw     $v1, 0x50($sp)
/* 01F8 */ lw     $a2, GOT_bss($gp)
/* 01FC */ addiu  $a2, $a2, %lo(bss_0)
/* 0200 */ lw     $t8, 0x0($a2)
/* 0204 */ sh     $v0, 0x18($t8)
/* 0208 */ lw     $a1, 0x0($a2)
/* 020C */ lw     $t9, GOT_arctan2f($gp)
/* 0210 */ lwc1   $f18, 0xC($v1)
/* 0214 */ lwc1   $f6, 0x14($v1)
/* 0218 */ lwc1   $f4, 0x0($a1)
/* 021C */ lwc1   $f8, 0x8($a1)
/* 0220 */ sub.s  $f12, $f18, $f4
/* 0224 */ jalr   $t9
/* 0228 */ sub.s  $f14, $f6, $f8
/* 022C */ lw     $gp, 0x18($sp)
/* 0230 */ lw     $t2, 0x50($sp)
/* 0234 */ sw     $v0, 0x30($sp)
/* 0238 */ lw     $a2, GOT_bss($gp)
/* 023C */ lw     $v1, 0xA0($t2)
/* 0240 */ lw     $t9, GOT_arctan2f($gp)
/* 0244 */ addiu  $a2, $a2, %lo(bss_0)
/* 0248 */ lw     $a1, 0x0($a2)
/* 024C */ lwc1   $f10, 0xC($v1)
/* 0250 */ lwc1   $f18, 0x14($v1)
/* 0254 */ lwc1   $f16, 0x0($a1)
/* 0258 */ lwc1   $f4, 0x8($a1)
/* 025C */ sub.s  $f12, $f10, $f16
/* 0260 */ jalr   $t9
/* 0264 */ sub.s  $f14, $f18, $f4
/* 0268 */ lw     $gp, 0x18($sp)
/* 026C */ lw     $a3, 0x30($sp)
/* 0270 */ ori    $t1, $zero, 0x8001
/* 0274 */ lw     $a2, GOT_bss($gp)
/* 0278 */ andi   $t9, $a3, 0xFFFF
/* 027C */ or     $a3, $t9, $zero
/* 0280 */ addiu  $a2, $a2, %lo(bss_0)
/* 0284 */ lw     $a1, 0x0($a2)
/* 0288 */ lh     $t0, 0x18($a1)
/* 028C */ addu   $t3, $t0, $v0
/* 0290 */ subu   $a0, $t3, $t9
/* 0294 */ slt    $at, $a0, $t1
/* 0298 */ bnez   $at, .L2AC
/* 029C */ subu   $t4, $v0, $t0
/* 02A0 */ lui    $at, 0xFFFF
/* 02A4 */ ori    $at, $at, 0x1
/* 02A8 */ addu   $a0, $a0, $at
.L2AC:
/* 02AC */ slti   $at, $a0, -0x8000
/* 02B0 */ beqz   $at, .L2C0
/* 02B4 */ subu   $v1, $t4, $a3
/* 02B8 */ ori    $at, $zero, 0xFFFF
/* 02BC */ addu   $a0, $a0, $at
.L2C0:
/* 02C0 */ slt    $at, $v1, $t1
/* 02C4 */ bnez   $at, .L2D8
/* 02C8 */ negu   $t5, $t0
/* 02CC */ lui    $at, 0xFFFF
/* 02D0 */ ori    $at, $at, 0x1
/* 02D4 */ addu   $v1, $v1, $at
.L2D8:
/* 02D8 */ slti   $at, $v1, -0x8000
/* 02DC */ beqz   $at, .L2E8
/* 02E0 */ ori    $at, $zero, 0xFFFF
/* 02E4 */ addu   $v1, $v1, $at
.L2E8:
/* 02E8 */ bgez   $a0, .L2F4
/* 02EC */ nop
/* 02F0 */ negu   $a0, $a0
.L2F4:
/* 02F4 */ bgezl  $v1, .L304
/* 02F8 */ slt    $at, $v1, $a0
/* 02FC */ negu   $v1, $v1
/* 0300 */ slt    $at, $v1, $a0
.L304:
/* 0304 */ beql   $at, $zero, .L314
/* 0308 */ lw     $ra, 0x1C($sp)
/* 030C */ sh     $t5, 0x18($a1)
.L310:
/* 0310 */ lw     $ra, 0x1C($sp)
.L314:
/* 0314 */ addiu  $sp, $sp, 0x50
/* 0318 */ jr     $ra
/* 031C */ nop

# Per frame: view of the player and the locked object from the side.
# export 1
glabel camTalkUpdate
/* 0320 */ lui    $gp, 0x0
/* 0324 */ ori    $gp, $gp, 0x0
/* 0328 */ nop
/* 032C */ addiu  $sp, $sp, -0x70
/* 0330 */ sw     $s1, 0x3C($sp)
/* 0334 */ or     $s1, $a0, $zero
/* 0338 */ sw     $ra, 0x44($sp)
/* 033C */ sw     $gp, 0x40($sp)
/* 0340 */ sw     $s0, 0x38($sp)
/* 0344 */ sdc1   $f26, 0x30($sp)
/* 0348 */ sdc1   $f24, 0x28($sp)
/* 034C */ sdc1   $f22, 0x20($sp)
/* 0350 */ sdc1   $f20, 0x18($sp)
/* 0354 */ lw     $s0, 0xA0($s1)
/* 0358 */ beql   $s0, $zero, .L524
/* 035C */ lw     $ra, 0x44($sp)
/* 0360 */ lw     $v1, GOT_bss($gp)
/* 0364 */ lwc1   $f4, 0xC($s0)
/* 0368 */ lui    $at, 0x41F0
/* 036C */ lw     $v1, %lo(bss_0)($v1)
/* 0370 */ mtc1   $at, $f10
/* 0374 */ lwc1   $f8, 0x10($s0)
/* 0378 */ lwc1   $f6, 0x0($v1)
/* 037C */ lw     $t9, GOT_sqrtf($gp)
/* 0380 */ sub.s  $f20, $f4, $f6
/* 0384 */ lwc1   $f6, 0x4($v1)
/* 0388 */ add.s  $f4, $f8, $f10
/* 038C */ lwc1   $f8, 0x14($s0)
/* 0390 */ lwc1   $f10, 0x8($v1)
/* 0394 */ sw     $v1, 0x60($sp)
/* 0398 */ sub.s  $f26, $f4, $f6
/* 039C */ mul.s  $f4, $f20, $f20
/* 03A0 */ sub.s  $f22, $f8, $f10
/* 03A4 */ mul.s  $f6, $f22, $f22
/* 03A8 */ jalr   $t9
/* 03AC */ add.s  $f12, $f4, $f6
/* 03B0 */ lw     $gp, 0x40($sp)
/* 03B4 */ mov.s  $f12, $f20
/* 03B8 */ mov.s  $f14, $f22
/* 03BC */ lw     $t9, GOT_arctan2f($gp)
/* 03C0 */ swc1   $f0, 0x5C($sp)
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x40($sp)
/* 03D0 */ lui    $at, 0x3F00
/* 03D4 */ mtc1   $at, $f0
/* 03D8 */ lw     $at, GOT_ro($gp)
/* 03DC */ lw     $t8, GOT_bss($gp)
/* 03E0 */ mul.s  $f20, $f20, $f0
/* 03E4 */ lwc1   $f8, %lo(ro_28)($at)
/* 03E8 */ lw     $t8, %lo(bss_0)($t8)
/* 03EC */ sh     $v0, 0x4A($sp)
/* 03F0 */ mul.s  $f26, $f26, $f8
/* 03F4 */ lw     $v1, 0x60($sp)
/* 03F8 */ lh     $t9, 0x18($t8)
/* 03FC */ mul.s  $f22, $f22, $f0
/* 0400 */ lwc1   $f10, 0x0($v1)
/* 0404 */ addu   $a0, $v0, $t9
/* 0408 */ lw     $t9, GOT_sinCosF_A($gp)
/* 040C */ lwc1   $f4, 0x4($v1)
/* 0410 */ lwc1   $f6, 0x8($v1)
/* 0414 */ sll    $t0, $a0, 16
/* 0418 */ sra    $a0, $t0, 16
/* 041C */ add.s  $f20, $f20, $f10
/* 0420 */ add.s  $f26, $f26, $f4
/* 0424 */ jalr   $t9
/* 0428 */ add.s  $f22, $f22, $f6
/* 042C */ lw     $gp, 0x40($sp)
/* 0430 */ lh     $t2, 0x4A($sp)
/* 0434 */ mov.s  $f24, $f0
/* 0438 */ lw     $t3, GOT_bss($gp)
/* 043C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0440 */ lw     $t3, %lo(bss_0)($t3)
/* 0444 */ lh     $t4, 0x18($t3)
/* 0448 */ addu   $a0, $t2, $t4
/* 044C */ sll    $t5, $a0, 16
/* 0450 */ jalr   $t9
/* 0454 */ sra    $a0, $t5, 16
/* 0458 */ lui    $at, 0x41C8
/* 045C */ mtc1   $at, $f18
/* 0460 */ lwc1   $f16, 0x5C($sp)
/* 0464 */ lw     $gp, 0x40($sp)
/* 0468 */ mov.s  $f14, $f0
/* 046C */ c.lt.s $f16, $f18
/* 0470 */ nop
/* 0474 */ bc1f   .L480
/* 0478 */ nop
/* 047C */ mov.s  $f16, $f18
.L480:
/* 0480 */ lw     $t8, GOT_bss($gp)
/* 0484 */ lw     $t8, %lo(bss_0)($t8)
/* 0488 */ lwc1   $f8, 0x10($t8)
/* 048C */ add.s  $f16, $f16, $f8
/* 0490 */ mul.s  $f10, $f24, $f16
/* 0494 */ add.s  $f0, $f10, $f20
/* 0498 */ mul.s  $f8, $f14, $f16
/* 049C */ swc1   $f0, 0xC($s1)
/* 04A0 */ lwc1   $f4, 0x10($s0)
/* 04A4 */ sub.s  $f24, $f0, $f20
/* 04A8 */ add.s  $f6, $f4, $f18
/* 04AC */ mov.s  $f12, $f24
/* 04B0 */ add.s  $f2, $f8, $f22
/* 04B4 */ swc1   $f6, 0x10($s1)
/* 04B8 */ lwc1   $f10, 0x10($s1)
/* 04BC */ swc1   $f2, 0x14($s1)
/* 04C0 */ sub.s  $f14, $f2, $f22
/* 04C4 */ lw     $t9, GOT_arctan2f($gp)
/* 04C8 */ sub.s  $f4, $f10, $f26
/* 04CC */ swc1   $f14, 0x68($sp)
/* 04D0 */ jalr   $t9
/* 04D4 */ swc1   $f4, 0x64($sp)
/* 04D8 */ mul.s  $f6, $f24, $f24
/* 04DC */ lwc1   $f14, 0x68($sp)
/* 04E0 */ lw     $gp, 0x40($sp)
/* 04E4 */ ori    $t7, $zero, 0x8000
/* 04E8 */ mul.s  $f8, $f14, $f14
/* 04EC */ subu   $t9, $t7, $v0
/* 04F0 */ sh     $t9, 0x0($s1)
/* 04F4 */ lw     $t9, GOT_sqrtf($gp)
/* 04F8 */ jalr   $t9
/* 04FC */ add.s  $f12, $f6, $f8
/* 0500 */ lw     $gp, 0x40($sp)
/* 0504 */ lwc1   $f12, 0x64($sp)
/* 0508 */ mov.s  $f14, $f0
/* 050C */ lw     $t9, GOT_arctan2f($gp)
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lw     $gp, 0x40($sp)
/* 051C */ sh     $v0, 0x2($s1)
/* 0520 */ lw     $ra, 0x44($sp)
.L524:
/* 0524 */ ldc1   $f20, 0x18($sp)
/* 0528 */ ldc1   $f22, 0x20($sp)
/* 052C */ ldc1   $f24, 0x28($sp)
/* 0530 */ ldc1   $f26, 0x30($sp)
/* 0534 */ lw     $s0, 0x38($sp)
/* 0538 */ lw     $s1, 0x3C($sp)
/* 053C */ jr     $ra
/* 0540 */ addiu  $sp, $sp, 0x70

# Frees the record.
# export 2
glabel camTalkEnd
/* 0544 */ lui    $gp, 0x0
/* 0548 */ ori    $gp, $gp, 0x0
/* 054C */ nop
/* 0550 */ addiu  $sp, $sp, -0x20
/* 0554 */ sw     $ra, 0x1C($sp)
/* 0558 */ sw     $gp, 0x18($sp)
/* 055C */ sw     $a0, 0x20($sp)
/* 0560 */ lw     $t9, GOT_mmFree($gp)
/* 0564 */ lw     $a0, GOT_bss($gp)
/* 0568 */ jalr   $t9
/* 056C */ lw     $a0, %lo(bss_0)($a0)
/* 0570 */ lw     $gp, 0x18($sp)
/* 0574 */ lw     $ra, 0x1C($sp)
/* 0578 */ addiu  $sp, $sp, 0x20
/* 057C */ jr     $ra
/* 0580 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camTalkEmptySetValues
/* 0584 */ sw     $a0, 0x0($sp)
/* 0588 */ sw     $a1, 0x4($sp)
/* 058C */ jr     $ra
/* 0590 */ nop
/* 0594 */ nop
/* 0598 */ nop
/* 059C */ nop

dll_rodata
ro_0:
    .asciz " no lock "
    .balign 4
    .asciz " No lock Pos"
    .balign 4
    .asciz " ctype %i \n"
    .balign 4
ro_28:
    .word 0x3F3851EC  # 0.72f
    .word 0x00000000

dll_bss
bss_0: .space 0x10
