# DLL 20 (id 0x14): screen (full-screen pictures from SCREENS.bin: "SCREEN: No out of range")
# text 0x530, rodata 0x20, data 0x0, bss 0x10
.include "dll.inc"

dll_header 3, 1, 0
dll_ctor   screen_ctor
dll_dtor   screen_dtor
dll_export screenLoad  # 0
dll_export screenFree  # 1
dll_export screenDraw  # 2
dll_header_end

dll_got
got_import queueLoadFile, 0x10
got_import mmFree, 0x14
got_import mmAlloc, 0x18
got_import queueReadFilePart, 0x1C
got_import dlSetCombine, 0x20
got_import dlSetOtherMode, 0x24
got_import D_80092A90, 0x28
dll_gp_relocs
    .word screen_ctor
    .word screenLoad
    .word screenFree
    .word screenDraw
dll_data_relocs
dll_got_end

dll_text

glabel screen_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $at, GOT_bss($gp)
/* 0014 */ addiu  $t6, $zero, -0x1
/* 0018 */ sw     $t6, %lo(bss_0)($at)
/* 001C */ lw     $at, GOT_bss($gp)
/* 0020 */ sw     $zero, %lo(bss_C)($at)
/* 0024 */ lw     $at, GOT_bss($gp)
/* 0028 */ sw     $zero, %lo(bss_8)($at)
/* 002C */ lw     $at, GOT_bss($gp)
/* 0030 */ sw     $zero, %lo(bss_4)($at)
/* 0034 */ jr     $ra
/* 0038 */ nop

glabel screen_dtor
/* 003C */ sw     $a0, 0x0($sp)
/* 0040 */ jr     $ra
/* 0044 */ nop

# Loads and unpacks a full-screen picture from SCREENS.bin.
# export 0
glabel screenLoad
/* 0048 */ lui    $gp, 0x0
/* 004C */ ori    $gp, $gp, 0x0
/* 0050 */ nop
/* 0054 */ addiu  $sp, $sp, -0x38
/* 0058 */ sw     $s0, 0x14($sp)
/* 005C */ or     $s0, $a0, $zero
/* 0060 */ sw     $ra, 0x1C($sp)
/* 0064 */ sw     $gp, 0x18($sp)
/* 0068 */ lw     $t6, GOT_bss($gp)
/* 006C */ sw     $zero, 0x34($sp)
/* 0070 */ lw     $t6, %lo(bss_0)($t6)
/* 0074 */ beq    $s0, $t6, .L194
/* 0078 */ nop
/* 007C */ lw     $t9, GOT_queueLoadFile($gp)
/* 0080 */ addiu  $a0, $sp, 0x34
/* 0084 */ addiu  $a1, $zero, 0x19
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $t7, 0x34($sp)
/* 0094 */ addiu  $a0, $zero, -0x1
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ lw     $t8, 0x0($t7)
/* 00A0 */ or     $v1, $zero, $zero
/* 00A4 */ lw     $t0, 0x34($sp)
/* 00A8 */ beq    $a0, $t8, .LC4
/* 00AC */ or     $v0, $t7, $zero
/* 00B0 */ lw     $t9, 0x4($v0)
.LB4:
/* 00B4 */ addiu  $v1, $v1, 0x1
/* 00B8 */ addiu  $v0, $v0, 0x4
/* 00BC */ bnel   $a0, $t9, .LB4
/* 00C0 */ lw     $t9, 0x4($v0)
.LC4:
/* 00C4 */ bltz   $s0, .LD8
/* 00C8 */ addiu  $v1, $v1, -0x1
/* 00CC */ slt    $at, $s0, $v1
/* 00D0 */ bnel   $at, $zero, .LE0
/* 00D4 */ sll    $t1, $s0, 2
.LD8:
/* 00D8 */ or     $s0, $zero, $zero
/* 00DC */ sll    $t1, $s0, 2
.LE0:
/* 00E0 */ addu   $v0, $t0, $t1
/* 00E4 */ lw     $t2, 0x0($v0)
/* 00E8 */ lw     $t5, GOT_bss($gp)
/* 00EC */ sw     $t2, 0x30($sp)
/* 00F0 */ lw     $t3, 0x4($v0)
/* 00F4 */ lw     $t5, %lo(bss_8)($t5)
/* 00F8 */ subu   $a3, $t3, $t2
/* 00FC */ beq    $a3, $t5, .L154
/* 0100 */ nop
/* 0104 */ lw     $a0, GOT_bss($gp)
/* 0108 */ lw     $a0, %lo(bss_C)($a0)
/* 010C */ beqz   $a0, .L12C
/* 0110 */ nop
/* 0114 */ lw     $t9, GOT_mmFree($gp)
/* 0118 */ sw     $a3, 0x2C($sp)
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ lw     $gp, 0x18($sp)
/* 0128 */ lw     $a3, 0x2C($sp)
.L12C:
/* 012C */ lw     $t9, GOT_mmAlloc($gp)
/* 0130 */ or     $a0, $a3, $zero
/* 0134 */ addiu  $a1, $zero, 0x2
/* 0138 */ or     $a2, $zero, $zero
/* 013C */ jalr   $t9
/* 0140 */ sw     $a3, 0x2C($sp)
/* 0144 */ lw     $gp, 0x18($sp)
/* 0148 */ lw     $a3, 0x2C($sp)
/* 014C */ lw     $at, GOT_bss($gp)
/* 0150 */ sw     $v0, %lo(bss_C)($at)
.L154:
/* 0154 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0158 */ lw     $at, GOT_bss($gp)
/* 015C */ lw     $a0, GOT_bss($gp)
/* 0160 */ addiu  $a1, $zero, 0x18
/* 0164 */ lw     $a2, 0x30($sp)
/* 0168 */ sw     $a3, %lo(bss_8)($at)
/* 016C */ jalr   $t9
/* 0170 */ lw     $a0, %lo(bss_C)($a0)
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ lw     $a0, 0x34($sp)
/* 017C */ lw     $t9, GOT_mmFree($gp)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x18($sp)
/* 018C */ lw     $at, GOT_bss($gp)
/* 0190 */ sw     $s0, %lo(bss_0)($at)
.L194:
/* 0194 */ lw     $at, GOT_bss($gp)
/* 0198 */ addiu  $t6, $zero, 0x1
/* 019C */ lw     $ra, 0x1C($sp)
/* 01A0 */ sw     $t6, %lo(bss_4)($at)
/* 01A4 */ lw     $s0, 0x14($sp)
/* 01A8 */ jr     $ra
/* 01AC */ addiu  $sp, $sp, 0x38

# Frees the picture.
# export 1
glabel screenFree
/* 01B0 */ lui    $gp, 0x0
/* 01B4 */ ori    $gp, $gp, 0x0
/* 01B8 */ nop
/* 01BC */ addiu  $sp, $sp, -0x20
/* 01C0 */ sw     $ra, 0x1C($sp)
/* 01C4 */ sw     $gp, 0x18($sp)
/* 01C8 */ lw     $a0, GOT_bss($gp)
/* 01CC */ lw     $a0, %lo(bss_C)($a0)
/* 01D0 */ beql   $a0, $zero, .L210
/* 01D4 */ lw     $ra, 0x1C($sp)
/* 01D8 */ lw     $t9, GOT_mmFree($gp)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x18($sp)
/* 01E8 */ addiu  $t6, $zero, -0x1
/* 01EC */ lw     $at, GOT_bss($gp)
/* 01F0 */ sw     $zero, %lo(bss_C)($at)
/* 01F4 */ lw     $at, GOT_bss($gp)
/* 01F8 */ sw     $t6, %lo(bss_0)($at)
/* 01FC */ lw     $at, GOT_bss($gp)
/* 0200 */ sw     $zero, %lo(bss_8)($at)
/* 0204 */ lw     $at, GOT_bss($gp)
/* 0208 */ sw     $zero, %lo(bss_4)($at)
/* 020C */ lw     $ra, 0x1C($sp)
.L210:
/* 0210 */ addiu  $sp, $sp, 0x20
/* 0214 */ jr     $ra
/* 0218 */ nop

# Draws the picture in strips.
# export 2
glabel screenDraw
/* 021C */ lui    $gp, 0x0
/* 0220 */ ori    $gp, $gp, 0x0
/* 0224 */ nop
/* 0228 */ addiu  $sp, $sp, -0x58
/* 022C */ lw     $v1, GOT_bss($gp)
/* 0230 */ sw     $ra, 0x3C($sp)
/* 0234 */ sw     $fp, 0x38($sp)
/* 0238 */ sw     $gp, 0x34($sp)
/* 023C */ sw     $s7, 0x30($sp)
/* 0240 */ sw     $s6, 0x2C($sp)
/* 0244 */ sw     $s5, 0x28($sp)
/* 0248 */ sw     $s4, 0x24($sp)
/* 024C */ sw     $s3, 0x20($sp)
/* 0250 */ sw     $s2, 0x1C($sp)
/* 0254 */ sw     $s1, 0x18($sp)
/* 0258 */ sw     $s0, 0x14($sp)
/* 025C */ addiu  $v1, $v1, %lo(bss_4)
/* 0260 */ lw     $t6, 0x0($v1)
/* 0264 */ bnez   $t6, .L2B0
/* 0268 */ nop
/* 026C */ lw     $s0, GOT_bss($gp)
/* 0270 */ addiu  $s0, $s0, %lo(bss_C)
/* 0274 */ lw     $a1, 0x0($s0)
/* 0278 */ beql   $a1, $zero, .L4F8
/* 027C */ lw     $ra, 0x3C($sp)
/* 0280 */ lw     $t9, GOT_mmFree($gp)
/* 0284 */ or     $a0, $a1, $zero
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x34($sp)
/* 0294 */ sw     $zero, 0x0($s0)
/* 0298 */ addiu  $t7, $zero, -0x1
/* 029C */ lw     $at, GOT_bss($gp)
/* 02A0 */ sw     $zero, %lo(bss_8)($at)
/* 02A4 */ lw     $at, GOT_bss($gp)
/* 02A8 */ b      .L4F4
/* 02AC */ sw     $t7, %lo(bss_0)($at)
.L2B0:
/* 02B0 */ lw     $s0, GOT_bss($gp)
/* 02B4 */ addiu  $t6, $zero, -0xC07
/* 02B8 */ addiu  $s0, $s0, %lo(bss_C)
/* 02BC */ lw     $a1, 0x0($s0)
/* 02C0 */ beql   $a1, $zero, .L4F8
/* 02C4 */ lw     $ra, 0x3C($sp)
/* 02C8 */ sw     $zero, 0x0($v1)
/* 02CC */ lhu    $t8, 0x2($a1)
/* 02D0 */ lhu    $s1, 0x0($a1)
/* 02D4 */ addiu  $t2, $a1, 0x10
/* 02D8 */ sw     $t8, 0x4C($sp)
/* 02DC */ lw     $v0, 0x0($a0)
/* 02E0 */ lui    $t9, 0xFC13
/* 02E4 */ ori    $t9, $t9, 0x7E26
/* 02E8 */ sw     $t9, 0x0($v0)
/* 02EC */ sw     $t6, 0x4($v0)
/* 02F0 */ lw     $t9, GOT_dlSetCombine($gp)
/* 02F4 */ sw     $a0, 0x58($sp)
/* 02F8 */ sw     $t2, 0x44($sp)
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x34($sp)
/* 0308 */ lw     $a0, 0x58($sp)
/* 030C */ lw     $v0, 0x0($a0)
/* 0310 */ lui    $t7, 0xEF20
/* 0314 */ ori    $t7, $t7, 0xCC0
/* 0318 */ sw     $t7, 0x0($v0)
/* 031C */ sw     $zero, 0x4($v0)
/* 0320 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ sll    $v0, $s1, 1
/* 0330 */ addiu  $t4, $v0, 0x7
/* 0334 */ sra    $t8, $t4, 3
/* 0338 */ andi   $t9, $t8, 0x1FF
/* 033C */ sll    $t6, $t9, 9
/* 0340 */ sll    $t5, $s1, 2
/* 0344 */ andi   $t8, $t5, 0xFFF
/* 0348 */ lui    $at, 0xF510
/* 034C */ or     $t4, $t6, $at
/* 0350 */ sll    $t9, $t8, 12
/* 0354 */ addiu  $s0, $s1, -0x1
/* 0358 */ sll    $t7, $s0, 2
/* 035C */ lui    $at, 0xE400
/* 0360 */ or     $t5, $t9, $at
/* 0364 */ andi   $t8, $t7, 0xFFF
/* 0368 */ sll    $t9, $t8, 12
/* 036C */ lui    $s4, 0x708
/* 0370 */ lw     $gp, 0x34($sp)
/* 0374 */ lw     $a0, 0x58($sp)
/* 0378 */ lw     $t2, 0x44($sp)
/* 037C */ or     $a3, $zero, $zero
/* 0380 */ ori    $s4, $s4, 0x200
/* 0384 */ ori    $s0, $t9, 0x4
/* 0388 */ lui    $s1, 0xFD10
/* 038C */ sll    $ra, $v0, 1
/* 0390 */ addiu  $t3, $v0, -0x1
/* 0394 */ lui    $fp, 0xE700
/* 0398 */ lui    $s7, 0x700
/* 039C */ lui    $s6, 0xF300
/* 03A0 */ lui    $s5, 0xE600
/* 03A4 */ lui    $s3, 0xF510
/* 03A8 */ lui    $s2, 0x8000
/* 03AC */ lw     $v0, 0x0($a0)
.L3B0:
/* 03B0 */ addu   $t8, $t2, $s2
/* 03B4 */ addiu  $t1, $zero, 0x7FF
/* 03B8 */ addiu  $t7, $v0, 0x8
/* 03BC */ sw     $t7, 0x0($a0)
/* 03C0 */ sw     $t8, 0x4($v0)
/* 03C4 */ sw     $s1, 0x0($v0)
/* 03C8 */ lw     $v0, 0x0($a0)
/* 03CC */ addiu  $t9, $v0, 0x8
/* 03D0 */ sw     $t9, 0x0($a0)
/* 03D4 */ sw     $s4, 0x4($v0)
/* 03D8 */ sw     $s3, 0x0($v0)
/* 03DC */ lw     $v0, 0x0($a0)
/* 03E0 */ addiu  $t6, $v0, 0x8
/* 03E4 */ sw     $t6, 0x0($a0)
/* 03E8 */ sw     $zero, 0x4($v0)
/* 03EC */ sw     $s5, 0x0($v0)
/* 03F0 */ lw     $t0, 0x0($a0)
/* 03F4 */ slti   $at, $t3, 0x7FF
/* 03F8 */ addiu  $t7, $t0, 0x8
/* 03FC */ sw     $t7, 0x0($a0)
/* 0400 */ beqz   $at, .L410
/* 0404 */ sw     $s6, 0x0($t0)
/* 0408 */ b      .L410
/* 040C */ or     $t1, $t3, $zero
.L410:
/* 0410 */ andi   $t8, $t1, 0xFFF
/* 0414 */ sll    $t9, $t8, 12
/* 0418 */ or     $t6, $t9, $s7
/* 041C */ sw     $t6, 0x4($t0)
/* 0420 */ lw     $v0, 0x0($a0)
/* 0424 */ addiu  $t7, $v0, 0x8
/* 0428 */ sw     $t7, 0x0($a0)
/* 042C */ sw     $zero, 0x4($v0)
/* 0430 */ sw     $fp, 0x0($v0)
/* 0434 */ lw     $v0, 0x0($a0)
/* 0438 */ lui    $t9, 0x8
/* 043C */ ori    $t9, $t9, 0x200
/* 0440 */ addiu  $t8, $v0, 0x8
/* 0444 */ sw     $t8, 0x0($a0)
/* 0448 */ sw     $t9, 0x4($v0)
/* 044C */ sw     $t4, 0x0($v0)
/* 0450 */ lw     $v0, 0x0($a0)
/* 0454 */ lui    $t7, 0xF200
/* 0458 */ addiu  $t9, $a3, 0x1
/* 045C */ addiu  $t6, $v0, 0x8
/* 0460 */ sw     $t6, 0x0($a0)
/* 0464 */ sw     $s0, 0x4($v0)
/* 0468 */ sw     $t7, 0x0($v0)
/* 046C */ lw     $v0, 0x0($a0)
/* 0470 */ sll    $t6, $t9, 2
/* 0474 */ andi   $t7, $t6, 0xFFF
/* 0478 */ addiu  $t8, $v0, 0x8
/* 047C */ sw     $t8, 0x0($a0)
/* 0480 */ sll    $t9, $a3, 2
/* 0484 */ andi   $t6, $t9, 0xFFF
/* 0488 */ or     $t8, $t5, $t7
/* 048C */ sw     $t8, 0x0($v0)
/* 0490 */ sw     $t6, 0x4($v0)
/* 0494 */ lw     $v0, 0x0($a0)
/* 0498 */ lui    $t8, 0xE100
/* 049C */ lui    $t6, 0xF100
/* 04A0 */ addiu  $t7, $v0, 0x8
/* 04A4 */ sw     $t7, 0x0($a0)
/* 04A8 */ sw     $zero, 0x4($v0)
/* 04AC */ sw     $t8, 0x0($v0)
/* 04B0 */ lw     $v0, 0x0($a0)
/* 04B4 */ lui    $t7, 0x1000
/* 04B8 */ ori    $t7, $t7, 0x400
/* 04BC */ addiu  $t9, $v0, 0x8
/* 04C0 */ sw     $t9, 0x0($a0)
/* 04C4 */ sw     $t7, 0x4($v0)
/* 04C8 */ sw     $t6, 0x0($v0)
/* 04CC */ lw     $t9, GOT_D_80092A90($gp)
/* 04D0 */ addiu  $t8, $zero, 0x1
/* 04D4 */ addiu  $a3, $a3, 0x2
/* 04D8 */ lw     $t9, 0x0($t9)
/* 04DC */ addu   $t2, $t2, $ra
/* 04E0 */ sb     $t8, 0x28($t9)
/* 04E4 */ lw     $t6, 0x4C($sp)
/* 04E8 */ slt    $at, $a3, $t6
/* 04EC */ bnel   $at, $zero, .L3B0
/* 04F0 */ lw     $v0, 0x0($a0)
.L4F4:
/* 04F4 */ lw     $ra, 0x3C($sp)
.L4F8:
/* 04F8 */ lw     $s0, 0x14($sp)
/* 04FC */ lw     $s1, 0x18($sp)
/* 0500 */ lw     $s2, 0x1C($sp)
/* 0504 */ lw     $s3, 0x20($sp)
/* 0508 */ lw     $s4, 0x24($sp)
/* 050C */ lw     $s5, 0x28($sp)
/* 0510 */ lw     $s6, 0x2C($sp)
/* 0514 */ lw     $s7, 0x30($sp)
/* 0518 */ lw     $fp, 0x38($sp)
/* 051C */ jr     $ra
/* 0520 */ addiu  $sp, $sp, 0x58
/* 0524 */ nop
/* 0528 */ nop
/* 052C */ nop

dll_rodata
ro_0:
    .asciz "SCREEN: No out of range!!\n"
    .balign 4
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
