# DLL 30 (id 0x1E): tasktext (names and clues of the current tasks: texts 245 and up)
# text 0x4C0, rodata 0x0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 6, 1, 0
dll_ctor   tasktext_ctor
dll_dtor   tasktext_dtor
dll_export tasktextLoad  # 0
dll_export tasktextAdd  # 1
dll_export tasktextGetCount  # 2
dll_export tasktextGetDone  # 3
dll_export tasktextGetNext  # 4
dll_export tasktextGetPercent  # 5
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import bitTableSet, 0x14
got_import func_80048498, 0x18
got_import gDLL_gameplay, 0x1C
got_import gDLL_gametext, 0x20
dll_gp_relocs
    .word tasktextLoad
    .word tasktextAdd
    .word tasktextGetCount
    .word tasktextGetDone
    .word tasktextGetNext
    .word tasktextGetPercent
dll_data_relocs
dll_got_end

dll_text

glabel tasktext_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel tasktext_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Reads the last five tasks and the next task from the game bits.
# export 0
glabel tasktextLoad
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $s3, 0x24($sp)
/* 0034 */ sw     $s2, 0x20($sp)
/* 0038 */ sw     $s1, 0x1C($sp)
/* 003C */ sw     $s0, 0x18($sp)
/* 0040 */ lw     $s1, GOT_bss($gp)
/* 0044 */ lw     $s3, GOT_bss($gp)
/* 0048 */ or     $s0, $zero, $zero
/* 004C */ addiu  $s2, $zero, 0x5
/* 0050 */ addiu  $s1, $s1, %lo(bss_0)
/* 0054 */ addiu  $s3, $s3, %lo(bss_6)
.L58:
/* 0058 */ lw     $t9, GOT_bitTableGet($gp)
/* 005C */ addiu  $a0, $s0, 0x137
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ andi   $t6, $v0, 0xFF
/* 006C */ lw     $gp, 0x28($sp)
/* 0070 */ beqz   $t6, .L7C
/* 0074 */ sb     $v0, 0x0($s1)
/* 0078 */ sb     $s0, 0x0($s3)
.L7C:
/* 007C */ addiu  $s0, $s0, 0x1
/* 0080 */ bne    $s0, $s2, .L58
/* 0084 */ addiu  $s1, $s1, 0x1
/* 0088 */ lw     $t9, GOT_bitTableGet($gp)
/* 008C */ addiu  $a0, $zero, 0x13C
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $gp, 0x28($sp)
/* 009C */ andi   $t7, $v0, 0xFF
/* 00A0 */ addiu  $t8, $zero, 0x1
/* 00A4 */ lw     $v1, GOT_bss($gp)
/* 00A8 */ addiu  $v1, $v1, %lo(bss_5)
/* 00AC */ bnez   $t7, .LC0
/* 00B0 */ sb     $v0, 0x0($v1)
/* 00B4 */ addiu  $t9, $zero, -0x1
/* 00B8 */ sb     $t8, 0x0($v1)
/* 00BC */ sb     $t9, 0x0($s3)
.LC0:
/* 00C0 */ lw     $ra, 0x2C($sp)
/* 00C4 */ lw     $s0, 0x18($sp)
/* 00C8 */ lw     $s1, 0x1C($sp)
/* 00CC */ lw     $s2, 0x20($sp)
/* 00D0 */ lw     $s3, 0x24($sp)
/* 00D4 */ jr     $ra
/* 00D8 */ addiu  $sp, $sp, 0x30

# Adds a finished task and finds the next one that is not done.
# export 1
glabel tasktextAdd
/* 00DC */ lui    $gp, 0x0
/* 00E0 */ ori    $gp, $gp, 0x0
/* 00E4 */ nop
/* 00E8 */ addiu  $sp, $sp, -0x30
/* 00EC */ sw     $ra, 0x2C($sp)
/* 00F0 */ sw     $gp, 0x28($sp)
/* 00F4 */ sw     $s3, 0x24($sp)
/* 00F8 */ sw     $s2, 0x20($sp)
/* 00FC */ sw     $s1, 0x1C($sp)
/* 0100 */ sw     $s0, 0x18($sp)
/* 0104 */ sw     $a0, 0x30($sp)
/* 0108 */ andi   $a2, $a0, 0xFF
/* 010C */ lw     $s1, GOT_bss($gp)
/* 0110 */ or     $s0, $zero, $zero
/* 0114 */ or     $s3, $a2, $zero
/* 0118 */ addiu  $s1, $s1, %lo(bss_0)
.L11C:
/* 011C */ addu   $t6, $s1, $s0
/* 0120 */ lbu    $t7, 0x0($t6)
/* 0124 */ addiu  $s0, $s0, 0x1
/* 0128 */ sll    $t8, $s0, 16
/* 012C */ beql   $s3, $t7, .L350
/* 0130 */ lw     $ra, 0x2C($sp)
/* 0134 */ sra    $t9, $t8, 16
/* 0138 */ slti   $at, $t9, 0x5
/* 013C */ bnez   $at, .L11C
/* 0140 */ or     $s0, $t9, $zero
/* 0144 */ lw     $v1, GOT_bss($gp)
/* 0148 */ addiu  $at, $zero, 0x4
/* 014C */ or     $s0, $zero, $zero
/* 0150 */ addiu  $v1, $v1, %lo(bss_6)
/* 0154 */ lb     $v0, 0x0($v1)
/* 0158 */ beq    $v0, $at, .L190
/* 015C */ addiu  $t0, $v0, 0x1
/* 0160 */ sb     $t0, 0x0($v1)
/* 0164 */ lb     $v0, 0x0($v1)
/* 0168 */ or     $a1, $a2, $zero
/* 016C */ addu   $t1, $s1, $v0
/* 0170 */ sb     $a2, 0x0($t1)
/* 0174 */ lw     $t9, GOT_bitTableSet($gp)
/* 0178 */ sb     $a2, 0x33($sp)
/* 017C */ addiu  $a0, $v0, 0x137
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ b      .L1E8
/* 018C */ lw     $gp, 0x28($sp)
.L190:
/* 0190 */ addu   $v0, $s1, $s0
/* 0194 */ addiu  $s0, $s0, 0x1
/* 0198 */ sll    $t3, $s0, 16
/* 019C */ lbu    $t2, 0x1($v0)
/* 01A0 */ sra    $s0, $t3, 16
/* 01A4 */ slti   $at, $s0, 0x4
/* 01A8 */ bnez   $at, .L190
/* 01AC */ sb     $t2, 0x0($v0)
/* 01B0 */ sb     $a2, 0x4($s1)
/* 01B4 */ or     $s0, $zero, $zero
/* 01B8 */ sb     $a2, 0x33($sp)
.L1BC:
/* 01BC */ lw     $t9, GOT_bitTableSet($gp)
/* 01C0 */ addu   $t5, $s1, $s0
/* 01C4 */ lbu    $a1, 0x0($t5)
/* 01C8 */ jalr   $t9
/* 01CC */ addiu  $a0, $s0, 0x137
/* 01D0 */ addiu  $s0, $s0, 0x1
/* 01D4 */ sll    $t6, $s0, 16
/* 01D8 */ sra    $s0, $t6, 16
/* 01DC */ slti   $at, $s0, 0x5
/* 01E0 */ bnez   $at, .L1BC
/* 01E4 */ lw     $gp, 0x28($sp)
.L1E8:
/* 01E8 */ bgez   $s3, .L1F8
/* 01EC */ sra    $v0, $s3, 5
/* 01F0 */ addiu  $at, $s3, 0x1F
/* 01F4 */ sra    $v0, $at, 5
.L1F8:
/* 01F8 */ addiu  $v0, $v0, 0x12F
/* 01FC */ lw     $t9, GOT_bitTableGet($gp)
/* 0200 */ sll    $s0, $v0, 16
/* 0204 */ sll    $s2, $v0, 16
/* 0208 */ sra    $t8, $s0, 16
/* 020C */ sra    $a0, $s2, 16
/* 0210 */ or     $s0, $t8, $zero
/* 0214 */ jalr   $t9
/* 0218 */ or     $s2, $a0, $zero
/* 021C */ lw     $gp, 0x28($sp)
/* 0220 */ bgez   $s3, .L234
/* 0224 */ andi   $t0, $s3, 0x1F
/* 0228 */ beqz   $t0, .L234
/* 022C */ nop
/* 0230 */ addiu  $t0, $t0, -0x20
.L234:
/* 0234 */ sll    $t1, $t0, 16
/* 0238 */ lw     $t9, GOT_bitTableSet($gp)
/* 023C */ sra    $t2, $t1, 16
/* 0240 */ addiu  $t3, $zero, 0x1
/* 0244 */ sllv   $t4, $t3, $t2
/* 0248 */ or     $a1, $t4, $v0
/* 024C */ or     $s1, $a1, $zero
/* 0250 */ jalr   $t9
/* 0254 */ or     $a0, $s2, $zero
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ lw     $s2, GOT_bss($gp)
/* 0260 */ addiu  $s2, $s2, %lo(bss_5)
/* 0264 */ lbu    $a1, 0x0($s2)
/* 0268 */ bne    $s3, $a1, .L304
/* 026C */ addiu  $t5, $a1, 0x1
.L270:
/* 0270 */ andi   $a1, $t5, 0xFF
/* 0274 */ or     $v1, $a1, $zero
/* 0278 */ sb     $t5, 0x0($s2)
/* 027C */ bgez   $v1, .L28C
/* 0280 */ sra    $a0, $v1, 5
/* 0284 */ addiu  $at, $v1, 0x1F
/* 0288 */ sra    $a0, $at, 5
.L28C:
/* 028C */ addiu  $a0, $a0, 0x12F
/* 0290 */ sll    $t6, $a0, 16
/* 0294 */ sra    $t7, $t6, 16
/* 0298 */ beq    $t7, $s0, .L2C4
/* 029C */ or     $a0, $t7, $zero
/* 02A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 02A4 */ sll    $s0, $t7, 16
/* 02A8 */ sra    $t8, $s0, 16
/* 02AC */ jalr   $t9
/* 02B0 */ or     $s0, $t8, $zero
/* 02B4 */ lbu    $a1, 0x0($s2)
/* 02B8 */ lw     $gp, 0x28($sp)
/* 02BC */ or     $s1, $v0, $zero
/* 02C0 */ or     $v1, $a1, $zero
.L2C4:
/* 02C4 */ bgez   $v1, .L2D8
/* 02C8 */ andi   $v0, $v1, 0x1F
/* 02CC */ beqz   $v0, .L2D8
/* 02D0 */ nop
/* 02D4 */ addiu  $v0, $v0, -0x20
.L2D8:
/* 02D8 */ sll    $t9, $v0, 16
/* 02DC */ sra    $t0, $t9, 16
/* 02E0 */ srlv   $t1, $s1, $t0
/* 02E4 */ andi   $t3, $t1, 0x1
/* 02E8 */ bnel   $t3, $zero, .L270
/* 02EC */ addiu  $t5, $a1, 0x1
/* 02F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 02F4 */ addiu  $a0, $zero, 0x13C
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $gp, 0x28($sp)
.L304:
/* 0304 */ lbu    $t2, 0x33($sp)
/* 0308 */ bnel   $t2, $zero, .L350
/* 030C */ lw     $ra, 0x2C($sp)
/* 0310 */ lw     $t9, GOT_func_80048498($gp)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $gp, 0x28($sp)
/* 0320 */ or     $a0, $zero, $zero
/* 0324 */ or     $a1, $zero, $zero
/* 0328 */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 032C */ addiu  $a2, $zero, 0x1
/* 0330 */ or     $a3, $v0, $zero
/* 0334 */ lw     $t4, 0x0($t4)
/* 0338 */ lw     $t5, 0x0($t4)
/* 033C */ lw     $t9, 0x1C($t5)  # gDLL_gameplay[6]
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ lw     $ra, 0x2C($sp)
.L350:
/* 0350 */ lw     $s0, 0x18($sp)
/* 0354 */ lw     $s1, 0x1C($sp)
/* 0358 */ lw     $s2, 0x20($sp)
/* 035C */ lw     $s3, 0x24($sp)
/* 0360 */ jr     $ra
/* 0364 */ addiu  $sp, $sp, 0x30

# Number of last tasks.
# export 2
glabel tasktextGetCount
/* 0368 */ lui    $gp, 0x0
/* 036C */ ori    $gp, $gp, 0x0
/* 0370 */ nop
/* 0374 */ lw     $v0, GOT_bss($gp)
/* 0378 */ lb     $v0, %lo(bss_6)($v0)
/* 037C */ addiu  $v0, $v0, 0x1
/* 0380 */ andi   $t6, $v0, 0xFF
/* 0384 */ or     $v0, $t6, $zero
/* 0388 */ jr     $ra
/* 038C */ nop

# Text of one of the last tasks.
# export 3
glabel tasktextGetDone
/* 0390 */ lui    $gp, 0x0
/* 0394 */ ori    $gp, $gp, 0x0
/* 0398 */ nop
/* 039C */ addiu  $sp, $sp, -0x20
/* 03A0 */ sw     $ra, 0x1C($sp)
/* 03A4 */ sw     $gp, 0x18($sp)
/* 03A8 */ sw     $a0, 0x20($sp)
/* 03AC */ andi   $a2, $a0, 0xFF
/* 03B0 */ lw     $t9, GOT_gDLL_gametext($gp)
/* 03B4 */ lw     $t6, GOT_bss($gp)
/* 03B8 */ or     $a1, $zero, $zero
/* 03BC */ lw     $t9, 0x0($t9)
/* 03C0 */ addiu  $t6, $t6, %lo(bss_0)
/* 03C4 */ addu   $t7, $a2, $t6
/* 03C8 */ lw     $t0, 0x0($t9)
/* 03CC */ lbu    $a0, 0x0($t7)
/* 03D0 */ lw     $t9, 0x18($t0)  # gDLL_gametext[5]
/* 03D4 */ addiu  $a0, $a0, 0xF4
/* 03D8 */ andi   $t8, $a0, 0xFFFF
/* 03DC */ jalr   $t9
/* 03E0 */ or     $a0, $t8, $zero
/* 03E4 */ lw     $gp, 0x18($sp)
/* 03E8 */ lw     $ra, 0x1C($sp)
/* 03EC */ addiu  $sp, $sp, 0x20
/* 03F0 */ jr     $ra
/* 03F4 */ nop

# Text of the next task.
# export 4
glabel tasktextGetNext
/* 03F8 */ lui    $gp, 0x0
/* 03FC */ ori    $gp, $gp, 0x0
/* 0400 */ nop
/* 0404 */ addiu  $sp, $sp, -0x20
/* 0408 */ sw     $ra, 0x1C($sp)
/* 040C */ sw     $gp, 0x18($sp)
/* 0410 */ lw     $t7, GOT_gDLL_gametext($gp)
/* 0414 */ lw     $a0, GOT_bss($gp)
/* 0418 */ addiu  $a1, $zero, 0x1
/* 041C */ lw     $t7, 0x0($t7)
/* 0420 */ lbu    $a0, %lo(bss_5)($a0)
/* 0424 */ lw     $t8, 0x0($t7)
/* 0428 */ addiu  $a0, $a0, 0xF4
/* 042C */ andi   $t6, $a0, 0xFFFF
/* 0430 */ lw     $t9, 0x18($t8)  # gDLL_gametext[5]
/* 0434 */ or     $a0, $t6, $zero
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ lw     $gp, 0x18($sp)
/* 0444 */ lw     $ra, 0x1C($sp)
/* 0448 */ addiu  $sp, $sp, 0x20
/* 044C */ jr     $ra
/* 0450 */ nop

# Next task number as a part of 206 in percent.
# export 5
glabel tasktextGetPercent
/* 0454 */ lui    $gp, 0x0
/* 0458 */ ori    $gp, $gp, 0x0
/* 045C */ nop
/* 0460 */ lw     $t6, GOT_bss($gp)
/* 0464 */ lui    $at, 0x4F80
/* 0468 */ lbu    $t6, %lo(bss_5)($t6)
/* 046C */ mtc1   $t6, $f4
/* 0470 */ bgez   $t6, .L484
/* 0474 */ cvt.s.w $f6, $f4
/* 0478 */ mtc1   $at, $f8
/* 047C */ nop
/* 0480 */ add.s  $f6, $f6, $f8
.L484:
/* 0484 */ lui    $at, 0x434E
/* 0488 */ mtc1   $at, $f10
/* 048C */ lui    $at, 0x42C8
/* 0490 */ mtc1   $at, $f16
/* 0494 */ div.s  $f0, $f6, $f10
/* 0498 */ mul.s  $f18, $f0, $f16
/* 049C */ trunc.w.s $f4, $f18
/* 04A0 */ mfc1   $v0, $f4
/* 04A4 */ nop
/* 04A8 */ sll    $t8, $v0, 16
/* 04AC */ sra    $t9, $t8, 16
/* 04B0 */ or     $v0, $t9, $zero
/* 04B4 */ jr     $ra
/* 04B8 */ nop
/* 04BC */ nop

dll_bss
bss_0: .space 0x5
bss_5: .space 0x1
bss_6: .space 0xA
